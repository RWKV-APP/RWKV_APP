#pragma once
// Glitter token probability inspector (Phase A), read-only.
//
// When enabled, Runtime::chat hands every decode step to a Recorder:
//   1. a copy of the raw model logits, taken BEFORE penalties, masks and sampling;
//   2. the logits the sampler actually saw (after penalties and masks), plus
//      the sampler settings, from which the sampling distribution is rebuilt
//      exactly the way NucleusSampler::sample builds it (temperature clamp,
//      top-k, top-p cut, renormalised over the kept tokens).
// Nothing here writes to the runtime's logits, the sampler or its RNG, so the
// sampled tokens are identical with capture on or off. When disabled, the
// runtime pays one relaxed atomic load per chat() call.
//
// Records live in a small in-process ring buffer (one capture per chat()
// call, newest kRingSize kept) and are read through the C functions at the
// end of this file as one little-endian binary blob (format below, mirrored
// by lib/func/session/token_probe.dart).
//
// Residual capture (Phase C-lite, off by default): when a layer is set with
// glitter_probe_set_resid_layer and the capture above is on, the llama.cpp
// backend's cb_eval hands this file a copy of graph node "l_out-<layer>" (the
// residual stream after that block, every row of every prefill ubatch and
// decode step). Runtime::chat announces the tokens it feeds before each eval
// so every row is tied to a token. The callback only reads the node after it
// is computed; it never writes to it, so outputs are identical with capture on
// or off. Rows are kept as IEEE half floats in a separate blob ("GRSD", below).

#include <algorithm>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <deque>
#include <limits>
#include <mutex>
#include <vector>

namespace glitter {
namespace probe {

constexpr uint32_t kMagic = 0x42525047u; // "GPRB"
constexpr uint32_t kFormatVersion = 1;
constexpr int kDefaultTopK = 20;
constexpr int kMaxTopK = 64;
constexpr size_t kRingSize = 4;
constexpr size_t kMaxSteps = 8192;

// Per-step flags.
enum : uint32_t {
    kEmitted = 1u,         // token was appended to the reply
    kStopToken = 2u,       // token completed a stop sequence (not shown in the reply)
    kEndToken = 4u,        // token 0 (end of text); generation stopped
    kGreedy = 8u,          // sampler took the argmax (top_k == 1 or top_p == 0)
    kDevicePath = 16u,     // token chosen on a device sampler; CPU logits not observed (stats are NaN)
    kMasked = 32u,         // thinking-tag / language masks were applied before sampling at this step
    kNotInNucleus = 64u,   // sampled token is outside the rebuilt distribution (would indicate a mismatch)
    kStopSignal = 128u,    // user stop arrived after this token was sampled; it was discarded
};

// Capture flags.
enum : uint32_t {
    kPenaltiesActive = 1u, // presence, frequency and decay all > 0 (NucleusSampler applies penalties only then)
    kTruncated = 2u,       // more than kMaxSteps steps; later steps not recorded
};

// Residual capture flags.
enum : uint32_t {
    kResidTruncated = 1u,  // more than kMaxResidRows rows; later rows not kept
    kResidUnannounced = 2u, // rows arrived that no fed token announced (image chunk, device path)
    kResidBadTensor = 4u,  // the node was not a contiguous F32 tensor, or its width changed
};
constexpr uint32_t kResidMagic = 0x44535247u; // "GRSD"
constexpr uint32_t kResidFormatVersion = 1;
constexpr size_t kMaxResidRows = 4096;

enum Status : int32_t { kInProgress = 0, kCompleted = 1, kStopped = 2, kAborted = 3 };

struct SamplerSettings {
    float temperature = 1.0f;
    int top_k = 0;
    float top_p = 1.0f;
    float presence = 0.0f;
    float frequency = 0.0f;
    float decay = 0.0f;
};

struct Step {
    int32_t token = -1;
    uint32_t flags = 0;
    int32_t raw_rank = -1;      // 1-based rank of the token among raw logits (1 + count strictly greater)
    int32_t post_rank = -1;     // 1-based rank inside the sampling distribution, -1 if outside
    int32_t nucleus_size = 0;   // tokens with non-zero sampling probability
    float raw_logit = NAN;
    float post_logit = NAN;     // logit the sampler saw (after penalties and masks)
    float raw_prob = NAN;       // softmax(raw logits) at the token
    float sampled_prob = NAN;   // probability under the sampling distribution
    float raw_entropy = NAN;    // nats
    float post_entropy = NAN;   // nats
    std::vector<int32_t> raw_ids;
    std::vector<float> raw_probs;
    std::vector<int32_t> post_ids;
    std::vector<float> post_probs;
};

struct Capture {
    uint64_t seq = 0;
    int32_t status = kInProgress;
    int32_t top_k = kDefaultTopK;
    int64_t started_ms = 0;
    int64_t finished_ms = 0;
    int32_t vocab = 0;
    int32_t n_cached = 0;
    uint32_t flags = 0;
    SamplerSettings sampler;
    std::vector<int32_t> input_ids;
    std::vector<int32_t> generated_ids;
    std::vector<Step> steps;

    // Residual capture; resid_layer < 0 when it was off for this call.
    int32_t resid_layer = -1;
    int32_t resid_dim = 0;
    uint32_t resid_flags = 0;
    std::vector<int32_t> resid_tokens; // token announced for each row, in feed order
    std::vector<uint16_t> resid;       // rows x resid_dim, IEEE half, row-major
};

// ---------------------------------------------------------------------------
// Math (pure; unit-tested in test_probe.cpp)
// ---------------------------------------------------------------------------

struct RawStats {
    double log_z = NAN;   // logsumexp
    double entropy = NAN; // nats
};

inline RawStats raw_stats(const float* logits, size_t n) {
    RawStats s;
    if (!logits || n == 0) return s;
    double m = -std::numeric_limits<double>::infinity();
    for (size_t i = 0; i < n; ++i) if (std::isfinite(logits[i]) && logits[i] > m) m = logits[i];
    if (!std::isfinite(m)) return s;
    double z = 0.0, ez = 0.0;
    for (size_t i = 0; i < n; ++i) {
        if (!std::isfinite(logits[i])) continue;
        const double d = (double)logits[i] - m;
        const double e = std::exp(d);
        z += e;
        ez += e * d;
    }
    s.log_z = m + std::log(z);
    s.entropy = std::log(z) - ez / z;
    return s;
}

// 1-based rank: 1 + number of entries strictly greater than logits[token].
inline int32_t rank_of(const float* logits, size_t n, int32_t token) {
    if (!logits || token < 0 || (size_t)token >= n) return -1;
    const float v = logits[token];
    int32_t greater = 0;
    for (size_t i = 0; i < n; ++i) if (logits[i] > v) ++greater;
    return greater + 1;
}

// Indices of the k largest values, ordered by value desc, then index asc.
inline std::vector<int32_t> top_indices(const float* logits, size_t n, size_t k) {
    std::vector<int32_t> idx;
    if (!logits || n == 0 || k == 0) return idx;
    k = std::min(k, n);
    auto better = [logits](int32_t a, int32_t b) {
        const float va = logits[a], vb = logits[b];
        if (va != vb) return va > vb;
        return a < b;
    };
    idx.reserve(k + 1);
    // Bounded heap: front is the worst kept element.
    for (size_t i = 0; i < n; ++i) {
        const int32_t id = (int32_t)i;
        if (idx.size() < k) {
            idx.push_back(id);
            std::push_heap(idx.begin(), idx.end(), better);
        } else if (better(id, idx.front())) {
            std::pop_heap(idx.begin(), idx.end(), better);
            idx.back() = id;
            std::push_heap(idx.begin(), idx.end(), better);
        }
    }
    std::sort(idx.begin(), idx.end(), better);
    return idx;
}

// The distribution NucleusSampler::sample draws from, rebuilt from the same
// logits and settings: temperature clamped to [0.1, 5]; greedy when top_k == 1
// or top_p ~ 0; otherwise softmax over the top_k logits, cut where the float
// cumulative sum first reaches top_p, renormalised over the kept tokens (the
// sampler draws uniform * cumsum). Ties are ordered by token id here; the
// sampler's heap may order exact ties differently, which only matters when a
// tie sits exactly on the top-p boundary.
struct SamplingDist {
    std::vector<int32_t> ids;  // in sampling order (desc)
    std::vector<double> probs; // sums to 1
    std::vector<float> fprobs; // the sampler's own float values (before the renormalisation)
    float fcumsum = 1.0f;      // the sampler's float cumulative sum at the cut
    bool greedy = false;
};

inline SamplingDist sampling_distribution(const float* logits, size_t n, float temperature, int top_k, float top_p) {
    SamplingDist d;
    if (!logits || n == 0) return d;
    temperature = std::clamp(temperature, 0.1f, 5.f);
    if (top_k <= 0 || (size_t)top_k > n) top_k = (int)n;
    if (top_k == 1 || std::fabs(top_p - 0.f) < 1e-4f) {
        // std::max_element keeps the first maximum, like the sampler.
        const int32_t best = (int32_t)(std::max_element(logits, logits + n) - logits);
        d.ids = {best};
        d.probs = {1.0};
        d.fprobs = {1.0f};
        d.greedy = true;
        return d;
    }
    std::vector<int32_t> idx = top_indices(logits, n, (size_t)top_k);
    // Same float arithmetic as NucleusSampler::sample.
    std::vector<float> p(idx.size());
    float sum = 0.0f;
    const float max_logit = logits[idx[0]];
    for (size_t k = 0; k < idx.size(); ++k) {
        p[k] = std::exp((logits[idx[k]] - max_logit) / temperature);
        sum += p[k];
    }
    float cumsum = 0.0f;
    size_t len = idx.size();
    for (size_t k = 0; k < idx.size(); ++k) {
        p[k] /= sum;
        cumsum += p[k];
        if (cumsum >= top_p) {
            len = k + 1;
            break;
        }
    }
    double kept = 0.0;
    for (size_t k = 0; k < len; ++k) kept += p[k];
    d.ids.assign(idx.begin(), idx.begin() + (long)len);
    d.fprobs.assign(p.begin(), p.begin() + (long)len);
    d.fcumsum = cumsum;
    d.probs.resize(len);
    for (size_t k = 0; k < len; ++k) d.probs[k] = kept > 0 ? p[k] / kept : 0.0;
    return d;
}

inline double entropy_of(const std::vector<double>& probs) {
    double h = 0.0;
    for (double q : probs) if (q > 0) h -= q * std::log(q);
    return h;
}

// Fills every statistic of [step] for [token]. [raw] may be null (device path).
inline void fill_step(Step& step, const float* raw, const float* post, size_t n, int32_t token,
                      const SamplerSettings& s, int top_k) {
    step.token = token;
    const size_t k = (size_t)std::clamp(top_k, 1, kMaxTopK);
    step.raw_ids.assign(k, -1);
    step.raw_probs.assign(k, 0.0f);
    step.post_ids.assign(k, -1);
    step.post_probs.assign(k, 0.0f);
    if (raw) {
        const RawStats rs = raw_stats(raw, n);
        step.raw_entropy = (float)rs.entropy;
        if (token >= 0 && (size_t)token < n) {
            step.raw_logit = raw[token];
            step.raw_prob = (float)std::exp((double)raw[token] - rs.log_z);
            step.raw_rank = rank_of(raw, n, token);
        }
        const std::vector<int32_t> top = top_indices(raw, n, k);
        for (size_t i = 0; i < top.size(); ++i) {
            step.raw_ids[i] = top[i];
            step.raw_probs[i] = (float)std::exp((double)raw[top[i]] - rs.log_z);
        }
    }
    if (post) {
        if (token >= 0 && (size_t)token < n) step.post_logit = post[token];
        const SamplingDist d = sampling_distribution(post, n, s.temperature, s.top_k, s.top_p);
        if (d.greedy) step.flags |= kGreedy;
        step.nucleus_size = (int32_t)d.ids.size();
        step.post_entropy = (float)entropy_of(d.probs);
        step.sampled_prob = 0.0f;
        step.post_rank = -1;
        for (size_t i = 0; i < d.ids.size(); ++i) {
            if (d.ids[i] == token) {
                step.sampled_prob = (float)d.probs[i];
                int32_t greater = 0;
                for (size_t j = 0; j < d.ids.size(); ++j) if (d.probs[j] > d.probs[i]) ++greater;
                step.post_rank = greater + 1;
                break;
            }
        }
        if (step.post_rank < 0) step.flags |= kNotInNucleus;
        for (size_t i = 0; i < std::min(k, d.ids.size()); ++i) {
            step.post_ids[i] = d.ids[i];
            step.post_probs[i] = (float)d.probs[i];
        }
    }
}

// ---------------------------------------------------------------------------
// Binary format (little-endian), version 1
//   header (88 bytes):
//     u32 magic "GPRB", u32 version, u64 seq, i32 status, i32 top_k (K),
//     i64 started_ms, i64 finished_ms, i32 vocab, i32 n_input, i32 n_cached,
//     i32 n_generated, i32 n_steps, u32 flags, f32 temperature, i32 sampler_top_k,
//     f32 top_p, f32 presence, f32 frequency, f32 decay
//   i32 input_ids[n_input]          (full tokenized input; first n_cached came from the state cache)
//   i32 generated_ids[n_generated]  (the runtime's response_ids_raw)
//   n_steps x step (44 + 16K bytes):
//     i32 token, u32 flags, i32 raw_rank, i32 post_rank, i32 nucleus_size,
//     f32 raw_logit, f32 post_logit, f32 raw_prob, f32 sampled_prob, f32 raw_entropy, f32 post_entropy,
//     i32 raw_ids[K], f32 raw_probs[K], i32 post_ids[K], f32 post_probs[K]
// ---------------------------------------------------------------------------

constexpr size_t kHeaderBytes = 88;
inline size_t step_bytes(int k) { return 44 + 16 * (size_t)k; }

inline size_t serialized_size(const Capture& c) {
    return kHeaderBytes + 4 * (c.input_ids.size() + c.generated_ids.size()) + c.steps.size() * step_bytes(c.top_k);
}

namespace detail {
template <typename T> inline void put(std::vector<uint8_t>& out, T v) {
    uint8_t b[sizeof(T)];
    std::memcpy(b, &v, sizeof(T));
    out.insert(out.end(), b, b + sizeof(T)); // arm64 and x86 are little-endian
}
}

inline std::vector<uint8_t> serialize(const Capture& c) {
    using detail::put;
    std::vector<uint8_t> out;
    out.reserve(serialized_size(c));
    put<uint32_t>(out, kMagic);
    put<uint32_t>(out, kFormatVersion);
    put<uint64_t>(out, c.seq);
    put<int32_t>(out, c.status);
    put<int32_t>(out, c.top_k);
    put<int64_t>(out, c.started_ms);
    put<int64_t>(out, c.finished_ms);
    put<int32_t>(out, c.vocab);
    put<int32_t>(out, (int32_t)c.input_ids.size());
    put<int32_t>(out, c.n_cached);
    put<int32_t>(out, (int32_t)c.generated_ids.size());
    put<int32_t>(out, (int32_t)c.steps.size());
    put<uint32_t>(out, c.flags);
    put<float>(out, c.sampler.temperature);
    put<int32_t>(out, c.sampler.top_k);
    put<float>(out, c.sampler.top_p);
    put<float>(out, c.sampler.presence);
    put<float>(out, c.sampler.frequency);
    put<float>(out, c.sampler.decay);
    for (int32_t id : c.input_ids) put<int32_t>(out, id);
    for (int32_t id : c.generated_ids) put<int32_t>(out, id);
    const size_t k = (size_t)c.top_k;
    for (const Step& s : c.steps) {
        put<int32_t>(out, s.token);
        put<uint32_t>(out, s.flags);
        put<int32_t>(out, s.raw_rank);
        put<int32_t>(out, s.post_rank);
        put<int32_t>(out, s.nucleus_size);
        put<float>(out, s.raw_logit);
        put<float>(out, s.post_logit);
        put<float>(out, s.raw_prob);
        put<float>(out, s.sampled_prob);
        put<float>(out, s.raw_entropy);
        put<float>(out, s.post_entropy);
        for (size_t i = 0; i < k; ++i) put<int32_t>(out, i < s.raw_ids.size() ? s.raw_ids[i] : -1);
        for (size_t i = 0; i < k; ++i) put<float>(out, i < s.raw_probs.size() ? s.raw_probs[i] : 0.0f);
        for (size_t i = 0; i < k; ++i) put<int32_t>(out, i < s.post_ids.size() ? s.post_ids[i] : -1);
        for (size_t i = 0; i < k; ++i) put<float>(out, i < s.post_probs.size() ? s.post_probs[i] : 0.0f);
    }
    return out;
}

// IEEE 754 binary16, round to nearest even (what numpy's astype(float16) does).
inline uint16_t f32_to_f16(float f) {
    uint32_t x;
    std::memcpy(&x, &f, 4);
    const uint32_t sign = (x >> 16) & 0x8000u;
    uint32_t mant = x & 0x007fffffu;
    const int32_t exp = (int32_t)((x >> 23) & 0xffu);
    if (exp == 0xff) return (uint16_t)(sign | 0x7c00u | (mant ? 0x0200u : 0u)); // inf / nan
    const int32_t e = exp - 127 + 15;
    if (e >= 0x1f) return (uint16_t)(sign | 0x7c00u); // overflow: inf
    if (e <= 0) {
        if (e < -10) return (uint16_t)sign; // below half the smallest subnormal: zero
        mant |= 0x00800000u;
        const uint32_t shift = (uint32_t)(14 - e);
        uint32_t half = mant >> shift;
        const uint32_t rem = mant & ((1u << shift) - 1u);
        const uint32_t mid = 1u << (shift - 1u);
        if (rem > mid || (rem == mid && (half & 1u))) ++half;
        return (uint16_t)(sign | half);
    }
    uint32_t half = sign | ((uint32_t)e << 10) | (mant >> 13);
    const uint32_t rem = mant & 0x1fffu;
    if (rem > 0x1000u || (rem == 0x1000u && (half & 1u))) ++half; // a carry rounds up into the exponent, as it should
    return (uint16_t)half;
}

// ---------------------------------------------------------------------------
// Residual blob (little-endian), version 1
//   header (48 bytes):
//     u32 magic "GRSD", u32 version, u64 seq, i32 layer, i32 dim, i32 n_rows,
//     i32 n_tokens, u32 flags, i32 n_cached, i32 n_input, u32 reserved (0)
//   i32 tokens[n_tokens]         (token fed for each announced row, feed order)
//   u16 rows[n_rows * dim]       (IEEE half, row-major; row i belongs to tokens[i] when i < n_tokens)
// ---------------------------------------------------------------------------

constexpr size_t kResidHeaderBytes = 48;

inline size_t resid_rows(const Capture& c) { return c.resid_dim > 0 ? c.resid.size() / (size_t)c.resid_dim : 0; }

inline size_t resid_serialized_size(const Capture& c) {
    return kResidHeaderBytes + 4 * c.resid_tokens.size() + 2 * c.resid.size();
}

inline std::vector<uint8_t> serialize_resid(const Capture& c) {
    using detail::put;
    std::vector<uint8_t> out;
    out.reserve(resid_serialized_size(c));
    put<uint32_t>(out, kResidMagic);
    put<uint32_t>(out, kResidFormatVersion);
    put<uint64_t>(out, c.seq);
    put<int32_t>(out, c.resid_layer);
    put<int32_t>(out, c.resid_dim);
    put<int32_t>(out, (int32_t)resid_rows(c));
    put<int32_t>(out, (int32_t)c.resid_tokens.size());
    put<uint32_t>(out, c.resid_flags);
    put<int32_t>(out, c.n_cached);
    put<int32_t>(out, (int32_t)c.input_ids.size());
    put<uint32_t>(out, 0u);
    for (int32_t id : c.resid_tokens) put<int32_t>(out, id);
    for (uint16_t h : c.resid) put<uint16_t>(out, h);
    return out;
}

// ---------------------------------------------------------------------------
// Process-wide switch and ring buffer
// ---------------------------------------------------------------------------

inline std::atomic<bool>& enabled_flag() { static std::atomic<bool> v{false}; return v; }
inline std::atomic<int>& top_k_setting() { static std::atomic<int> v{kDefaultTopK}; return v; }

struct Store {
    std::mutex mutex;
    std::deque<Capture> ring;
    uint64_t next_seq = 1;
};
inline Store& store() { static Store s; return s; }

// Block whose output residual is captured; -1 = residual capture off.
inline std::atomic<int>& resid_layer_setting() { static std::atomic<int> v{-1}; return v; }

// The capture the llama.cpp callback writes to. [owner] is the backend that
// runs the armed chat() call; other contexts (another model, an embedding
// model) never match it.
struct ResidSink {
    std::atomic<const void*> owner{nullptr};
    char name[32] = {0};
    uint64_t seq = 0;
};
inline ResidSink& resid_sink() { static ResidSink s; return s; }

inline int64_t now_ms() {
    return std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::system_clock::now().time_since_epoch()).count();
}

inline Capture* find_locked(Store& st, uint64_t seq) {
    for (auto& c : st.ring) if (c.seq == seq) return &c;
    return nullptr;
}

// One per chat() call. Inactive (and free) unless capture was enabled when
// the call started. Finishing is idempotent; the destructor marks an
// unfinished capture as aborted (error returns inside chat()).
class Recorder {
public:
    Recorder() = default;
    Recorder(const Recorder&) = delete;
    Recorder& operator=(const Recorder&) = delete;
    ~Recorder() { finish(kAborted, nullptr); disarm_resid(); }

    bool active() const { return _active; }

    void begin(const std::vector<int>& input_ids, size_t n_cached, size_t vocab, const SamplerSettings& s) {
        if (!enabled_flag().load(std::memory_order_relaxed) || vocab == 0) return;
        Capture c;
        c.top_k = std::clamp(top_k_setting().load(std::memory_order_relaxed), 1, kMaxTopK);
        c.started_ms = now_ms();
        c.vocab = (int32_t)vocab;
        c.n_cached = (int32_t)n_cached;
        c.sampler = s;
        if (s.presence > 0 && s.frequency > 0 && s.decay > 0) c.flags |= kPenaltiesActive;
        c.input_ids.assign(input_ids.begin(), input_ids.end());
        c.resid_layer = std::max(-1, resid_layer_setting().load(std::memory_order_relaxed));
        Store& st = store();
        std::lock_guard<std::mutex> lock(st.mutex);
        c.seq = st.next_seq++;
        _seq = c.seq;
        st.ring.push_back(std::move(c));
        while (st.ring.size() > kRingSize) st.ring.pop_front();
        _vocab = vocab;
        _top_k = std::clamp(top_k_setting().load(std::memory_order_relaxed), 1, kMaxTopK);
        _settings = s;
        _raw.resize(vocab);
        _active = true;
    }

    // Lets the llama.cpp eval callback of [owner] (the backend running this
    // chat() call) copy the residual rows into this capture.
    void arm_resid(const void* owner) {
        if (!_active || !owner) return;
        Store& st = store();
        std::lock_guard<std::mutex> lock(st.mutex);
        Capture* c = find_locked(st, _seq);
        if (!c || c->resid_layer < 0) return;
        ResidSink& k = resid_sink();
        std::snprintf(k.name, sizeof(k.name), "l_out-%d", (int)c->resid_layer);
        k.seq = _seq;
        k.owner.store(owner, std::memory_order_release);
        _resid_owner = owner;
    }

    // The tokens the next eval feeds, in order; one residual row each.
    template <typename Ids> void expect_resid(const Ids& ids) {
        if (!_resid_owner) return;
        Store& st = store();
        std::lock_guard<std::mutex> lock(st.mutex);
        Capture* c = find_locked(st, _seq);
        if (!c) return;
        for (const auto id : ids) {
            if (c->resid_tokens.size() >= kMaxResidRows) { c->resid_flags |= kResidTruncated; break; }
            c->resid_tokens.push_back((int32_t)id);
        }
    }
    void expect_resid_one(int id) { expect_resid(std::vector<int>{id}); }

    void disarm_resid() {
        if (!_resid_owner) return;
        const void* expected = _resid_owner;
        resid_sink().owner.compare_exchange_strong(expected, nullptr);
        _resid_owner = nullptr;
    }

    // Copy of the raw logits, before penalties/masks. [get] reads element i as float.
    void copy_raw_f32(const float* data, size_t n) {
        if (!_active || !data) { _have_raw = false; return; }
        n = std::min(n, _vocab);
        std::memcpy(_raw.data(), data, n * sizeof(float));
        _have_raw = n == _vocab;
    }
    template <typename Get> void copy_raw(Get get, size_t n) {
        if (!_active) return;
        n = std::min(n, _vocab);
        for (size_t i = 0; i < n; ++i) _raw[i] = get(i);
        _have_raw = n == _vocab;
    }

    // [post] is what the sampler read; null on a device path.
    void observe(const float* post, int32_t token, bool device_path, bool masked) {
        if (!_active) return;
        Step step;
        if (device_path) {
            step.token = token;
            step.flags |= kDevicePath;
            const size_t k = (size_t)_top_k;
            step.raw_ids.assign(k, -1); step.raw_probs.assign(k, 0.0f);
            step.post_ids.assign(k, -1); step.post_probs.assign(k, 0.0f);
        } else {
            fill_step(step, _have_raw ? _raw.data() : nullptr, post, _vocab, token, _settings, _top_k);
        }
        if (masked) step.flags |= kMasked;
        if (token == 0) step.flags |= kEndToken;
        _have_raw = false;
        Store& st = store();
        std::lock_guard<std::mutex> lock(st.mutex);
        Capture* c = find_locked(st, _seq);
        if (!c) { _active = false; return; } // evicted (capture turned off and on, or ring overrun)
        if (c->steps.size() >= kMaxSteps) { c->flags |= kTruncated; return; }
        c->steps.push_back(std::move(step));
    }

    void mark_last(uint32_t flag) {
        if (!_active) return;
        Store& st = store();
        std::lock_guard<std::mutex> lock(st.mutex);
        Capture* c = find_locked(st, _seq);
        if (c && !c->steps.empty() && !(c->flags & kTruncated)) c->steps.back().flags |= flag;
    }

    void finish(Status status, const std::vector<int>* generated) {
        disarm_resid();
        if (!_active) return;
        _active = false;
        Store& st = store();
        std::lock_guard<std::mutex> lock(st.mutex);
        Capture* c = find_locked(st, _seq);
        if (!c) return;
        if (generated) c->generated_ids.assign(generated->begin(), generated->end());
        c->status = status;
        c->finished_ms = now_ms();
    }

private:
    bool _active = false;
    bool _have_raw = false;
    uint64_t _seq = 0;
    size_t _vocab = 0;
    int _top_k = kDefaultTopK;
    SamplerSettings _settings;
    std::vector<float> _raw;
    const void* _resid_owner = nullptr;
};

// Called by the llama.cpp eval callback while scheduling: true only for the
// armed backend's "l_out-<layer>" node.
inline bool resid_wants(const void* owner, const char* name) {
    ResidSink& k = resid_sink();
    const void* o = k.owner.load(std::memory_order_acquire);
    return o != nullptr && o == owner && name != nullptr && std::strcmp(name, k.name) == 0;
}

// Copies computed rows (n_rows x dim floats) into the armed capture as half floats.
inline void resid_push(const void* owner, const float* rows, int64_t dim, int64_t n_rows) {
    ResidSink& k = resid_sink();
    Store& st = store();
    std::lock_guard<std::mutex> lock(st.mutex);
    if (owner == nullptr || k.owner.load(std::memory_order_acquire) != owner) return;
    Capture* c = find_locked(st, k.seq);
    if (!c || c->resid_layer < 0) return;
    if (!rows || dim <= 0 || n_rows < 0 || (c->resid_dim != 0 && c->resid_dim != dim)) { c->resid_flags |= kResidBadTensor; return; }
    c->resid_dim = (int32_t)dim;
    for (int64_t r = 0; r < n_rows; ++r) {
        if (resid_rows(*c) >= kMaxResidRows) { c->resid_flags |= kResidTruncated; break; }
        const float* row = rows + r * dim;
        for (int64_t j = 0; j < dim; ++j) c->resid.push_back(f32_to_f16(row[j]));
    }
    if (resid_rows(*c) > c->resid_tokens.size()) c->resid_flags |= kResidUnannounced;
}

// The node could not be read (not contiguous F32).
inline void resid_fail(const void* owner) {
    ResidSink& k = resid_sink();
    Store& st = store();
    std::lock_guard<std::mutex> lock(st.mutex);
    if (owner == nullptr || k.owner.load(std::memory_order_acquire) != owner) return;
    if (Capture* c = find_locked(st, k.seq)) c->resid_flags |= kResidBadTensor;
}

inline void set_config(bool enabled, int top_k) {
    top_k_setting().store(std::clamp(top_k <= 0 ? kDefaultTopK : top_k, 1, kMaxTopK));
    enabled_flag().store(enabled);
    if (!enabled) {
        Store& st = store();
        std::lock_guard<std::mutex> lock(st.mutex);
        // Keep an in-progress capture (its Recorder still points at it); drop finished ones.
        st.ring.erase(std::remove_if(st.ring.begin(), st.ring.end(), [](const Capture& c) { return c.status != kInProgress; }), st.ring.end());
    }
}

inline uint64_t latest_seq() {
    Store& st = store();
    std::lock_guard<std::mutex> lock(st.mutex);
    return st.ring.empty() ? 0 : st.ring.back().seq;
}

// Returns the blob size; copies it when [cap] is large enough; -1 when [seq] is gone.
inline int64_t fetch(uint64_t seq, uint8_t* buf, int64_t cap) {
    Store& st = store();
    std::lock_guard<std::mutex> lock(st.mutex);
    Capture* c = find_locked(st, seq);
    if (!c) return -1;
    const size_t need = serialized_size(*c);
    if (buf && cap >= (int64_t)need) {
        const std::vector<uint8_t> bytes = serialize(*c);
        std::memcpy(buf, bytes.data(), bytes.size());
    }
    return (int64_t)need;
}

inline void set_resid_layer(int layer) { resid_layer_setting().store(layer < 0 ? -1 : layer); }

// Returns the residual blob size; copies it when [cap] is large enough;
// -1 when [seq] is gone, -2 when that capture had residual capture off.
inline int64_t fetch_resid(uint64_t seq, uint8_t* buf, int64_t cap) {
    Store& st = store();
    std::lock_guard<std::mutex> lock(st.mutex);
    Capture* c = find_locked(st, seq);
    if (!c) return -1;
    if (c->resid_layer < 0) return -2;
    const size_t need = resid_serialized_size(*c);
    if (buf && cap >= (int64_t)need) {
        const std::vector<uint8_t> bytes = serialize_resid(*c);
        std::memcpy(buf, bytes.data(), bytes.size());
    }
    return (int64_t)need;
}

} // namespace probe
} // namespace glitter

// C entry points, defined in exactly one translation unit (runtime.cpp).
#ifdef GLITTER_PROBE_DEFINE_C_API
#define GLITTER_PROBE_EXPORT extern "C" __attribute__((visibility("default")))
GLITTER_PROBE_EXPORT int glitter_probe_abi_version(void) { return (int)glitter::probe::kFormatVersion; }
GLITTER_PROBE_EXPORT int glitter_probe_set_config(int enabled, int top_k) {
    glitter::probe::set_config(enabled != 0, top_k);
    return 0;
}
GLITTER_PROBE_EXPORT int glitter_probe_get_config(int* enabled, int* top_k) {
    if (enabled) *enabled = glitter::probe::enabled_flag().load() ? 1 : 0;
    if (top_k) *top_k = glitter::probe::top_k_setting().load();
    return 0;
}
GLITTER_PROBE_EXPORT int64_t glitter_probe_latest_seq(void) { return (int64_t)glitter::probe::latest_seq(); }
GLITTER_PROBE_EXPORT int64_t glitter_probe_fetch(int64_t seq, uint8_t* buf, int64_t cap) {
    return glitter::probe::fetch((uint64_t)seq, buf, cap);
}
// Residual capture (Phase C-lite). Layer < 0 turns it off.
GLITTER_PROBE_EXPORT int glitter_probe_resid_version(void) { return (int)glitter::probe::kResidFormatVersion; }
GLITTER_PROBE_EXPORT int glitter_probe_set_resid_layer(int layer) {
    glitter::probe::set_resid_layer(layer);
    return 0;
}
GLITTER_PROBE_EXPORT int glitter_probe_get_resid_layer(void) { return glitter::probe::resid_layer_setting().load(); }
GLITTER_PROBE_EXPORT int64_t glitter_probe_fetch_resid(int64_t seq, uint8_t* buf, int64_t cap) {
    return glitter::probe::fetch_resid((uint64_t)seq, buf, cap);
}
#endif
