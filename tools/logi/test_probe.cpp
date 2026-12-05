// Host-side tests for glitter_probe.h, built in CI by build_android.sh against
// the pinned rwkv-mobile sampler.cpp:
//   g++ -std=c++17 -O2 -DHALF_ENABLE_F16C_INTRINSICS=0 -I<rwkv-mobile>/src test_probe.cpp <rwkv-mobile>/src/sampler.cpp
//   ./a.out <golden.bin> [--write-golden]
#include "glitter_probe.h"
#include "sampler.h"

#include <cassert>
#include <cstdio>
#include <fstream>
#include <iterator>
#include <random>
#include <string>

using namespace glitter::probe;

static int failures = 0;
#define CHECK(cond) do { if (!(cond)) { std::fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #cond); ++failures; } } while (0)
static bool near(double a, double b, double tol) { return std::fabs(a - b) <= tol * std::max(1.0, std::fabs(b)); }

static void test_raw_stats() {
    std::vector<float> uniform(1000, 0.25f);
    RawStats s = raw_stats(uniform.data(), uniform.size());
    CHECK(near(s.entropy, std::log(1000.0), 1e-9));
    CHECK(near(s.log_z, 0.25 + std::log(1000.0), 1e-9));

    std::mt19937 rng(7);
    std::normal_distribution<float> nd(0.f, 3.f);
    std::vector<float> l(4096);
    for (auto& v : l) v = nd(rng);
    s = raw_stats(l.data(), l.size());
    long double m = *std::max_element(l.begin(), l.end()), z = 0;
    for (float v : l) z += std::exp((long double)v - m);
    const long double lz = m + std::log(z);
    long double h = 0;
    for (float v : l) { long double p = std::exp((long double)v - lz); h -= p * std::log(p); }
    CHECK(near(s.log_z, (double)lz, 1e-9));
    CHECK(near(s.entropy, (double)h, 1e-7));

    // Masked (-inf) entries carry no mass and do not poison the sums.
    std::vector<float> masked = {1.f, -std::numeric_limits<float>::infinity(), 1.f};
    s = raw_stats(masked.data(), masked.size());
    CHECK(near(s.entropy, std::log(2.0), 1e-12));
}

static void test_rank_and_top() {
    std::vector<float> l = {1.f, 3.f, 3.f, 2.f};
    CHECK(rank_of(l.data(), l.size(), 1) == 1);
    CHECK(rank_of(l.data(), l.size(), 2) == 1);
    CHECK(rank_of(l.data(), l.size(), 3) == 3);
    CHECK(rank_of(l.data(), l.size(), 0) == 4);
    CHECK(rank_of(l.data(), l.size(), 9) == -1);
    auto top = top_indices(l.data(), l.size(), 3);
    CHECK((top == std::vector<int32_t>{1, 2, 3}));
    auto all = top_indices(l.data(), l.size(), 10);
    CHECK((all == std::vector<int32_t>{1, 2, 3, 0}));
}

// The rebuilt distribution must predict NucleusSampler::sample token for
// token when fed the same random draw.
static void test_matches_sampler() {
    std::mt19937 rng(11);
    std::normal_distribution<float> nd(0.f, 2.5f);
    const int n = 3000;
    std::vector<float> logits(n);
    const float temps[] = {0.05f, 0.3f, 1.0f, 1.7f, 6.0f};
    const int topks[] = {0, 1, 5, 50, 500, n + 10};
    const float topps[] = {0.0f, 0.3f, 0.5f, 0.95f, 1.0f};
    int checked = 0, mismatches = 0;
    for (int seed = 1; seed <= 4; ++seed) {
        rwkvmobile::NucleusSampler sampler;
        sampler.set_seed(seed);
        std::minstd_rand0 mirror;
        mirror.seed(seed);
        for (float t : temps) for (int k : topks) for (float p : topps) for (int rep = 0; rep < 3; ++rep) {
            for (auto& v : logits) v = nd(rng);
            if (rep == 2) for (int i = 0; i < n; i += 7) logits[i] = -1e9f; // masked tokens
            rwkvmobile::Tensor1D view = rwkvmobile::Tensor1D::make(logits.data(), rwkvmobile::TensorDType::F32, (size_t)n);
            const std::vector<float> before = logits;
            const SamplingDist d = sampling_distribution(logits.data(), n, t, k, p);
            int predicted;
            if (d.greedy) {
                predicted = d.ids[0];
            } else {
                const float random_value = d.fcumsum * (mirror() - mirror.min()) / (mirror.max() - mirror.min());
                predicted = d.ids[0];
                float cumsum = 0;
                for (size_t i = 0; i < d.ids.size(); ++i) {
                    cumsum += d.fprobs[i];
                    if (cumsum >= random_value) { predicted = d.ids[i]; break; }
                }
            }
            const int actual = sampler.sample(view, n, t, k, p);
            ++checked;
            if (actual != predicted) ++mismatches;
            double total = 0;
            for (double q : d.probs) total += q;
            CHECK(near(total, 1.0, 1e-6));
            CHECK(std::memcmp(before.data(), logits.data(), n * sizeof(float)) == 0);
        }
    }
    std::printf("sampler agreement: %d/%d\n", checked - mismatches, checked);
    CHECK(mismatches == 0);
}

static Capture golden_capture() {
    Capture c;
    c.seq = 7;
    c.status = kCompleted;
    c.top_k = 3;
    c.started_ms = 1764850000000;
    c.finished_ms = 1764850001234;
    c.vocab = 8;
    c.n_cached = 2;
    c.flags = kPenaltiesActive;
    c.sampler = {1.0f, 4, 0.9f, 2.0f, 0.2f, 0.99f};
    c.input_ids = {11, 12, 13, 14};
    c.generated_ids = {1, 3};
    const float raw0[8] = {0.5f, 2.0f, -1.0f, 1.5f, 0.0f, 3.0f, -2.0f, 1.0f};
    const float post0[8] = {0.5f, 2.0f, -1.0f, 1.5f, 0.0f, 0.8f, -2.0f, 1.0f};
    const float raw1[8] = {1.0f, 0.2f, 0.3f, 2.5f, -0.5f, 0.0f, 1.2f, 2.4f};
    Step s0, s1;
    fill_step(s0, raw0, post0, 8, 1, c.sampler, c.top_k);
    s0.flags |= kEmitted;
    fill_step(s1, raw1, raw1, 8, 3, c.sampler, c.top_k);
    s1.flags |= kEmitted | kMasked;
    c.steps = {s0, s1};
    return c;
}

// Ints must match exactly; floats within 1e-5 relative (libm and FMA
// contraction differ between the arm64 machine that wrote the golden and CI).
static bool same_blob(const std::vector<uint8_t>& a, const std::vector<uint8_t>& b, int k) {
    if (a.size() != b.size()) return false;
    auto i32 = [](const std::vector<uint8_t>& v, size_t o) { int32_t x; std::memcpy(&x, v.data() + o, 4); return x; };
    auto f32 = [](const std::vector<uint8_t>& v, size_t o) { float x; std::memcpy(&x, v.data() + o, 4); return x; };
    auto same_f = [](float x, float y) { return (std::isnan(x) && std::isnan(y)) || near(x, y, 1e-5); };
    if (std::memcmp(a.data(), b.data(), kHeaderBytes) != 0) return false;
    int32_t n_input = i32(a, 44), n_gen = i32(a, 52), n_steps = i32(a, 56);
    size_t o = kHeaderBytes;
    for (int32_t i = 0; i < n_input + n_gen; ++i, o += 4) if (i32(a, o) != i32(b, o)) return false;
    for (int32_t s = 0; s < n_steps; ++s) {
        for (int i = 0; i < 5; ++i, o += 4) if (i32(a, o) != i32(b, o)) return false;
        for (int i = 0; i < 6; ++i, o += 4) if (!same_f(f32(a, o), f32(b, o))) return false;
        for (int part = 0; part < 4; ++part) {
            for (int i = 0; i < k; ++i, o += 4) {
                if (part % 2 == 0 ? i32(a, o) != i32(b, o) : !same_f(f32(a, o), f32(b, o))) return false;
            }
        }
    }
    return o == a.size();
}

static void test_golden(const char* path, bool write) {
    const Capture c = golden_capture();
    const std::vector<uint8_t> bytes = serialize(c);
    CHECK(bytes.size() == serialized_size(c));
    CHECK(bytes.size() == kHeaderBytes + 4 * 6 + 2 * step_bytes(3));
    // Step 0: raw softmax rank of token 1 is 2 (token 5 has the top raw logit); after the penalty it ranks 1.
    CHECK(c.steps[0].raw_rank == 2);
    CHECK(c.steps[0].post_rank == 1);
    CHECK(c.steps[0].raw_ids[0] == 5);
    CHECK(c.steps[0].post_ids[0] == 1);
    if (write) {
        std::ofstream(path, std::ios::binary).write((const char*)bytes.data(), (std::streamsize)bytes.size());
        std::printf("wrote %s (%zu bytes)\n", path, bytes.size());
        return;
    }
    std::ifstream in(path, std::ios::binary);
    std::vector<uint8_t> expected((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
    CHECK(same_blob(expected, bytes, c.top_k));
}

static void test_recorder() {
    set_config(false, 20);
    const uint64_t before = latest_seq();
    std::vector<float> logits = {0.1f, 0.4f, 0.2f, -0.3f};
    const std::vector<float> copy = logits;
    {
        Recorder off;
        off.begin({1, 2, 3}, 1, logits.size(), {});
        CHECK(!off.active());
        off.copy_raw_f32(logits.data(), logits.size());
        off.observe(logits.data(), 1, false, false);
        off.finish(kCompleted, nullptr);
    }
    CHECK(latest_seq() == before); // disabled: nothing recorded

    set_config(true, 2);
    SamplerSettings s{1.0f, 0, 1.0f, 0, 0, 0};
    uint64_t seq = 0;
    {
        Recorder on;
        on.begin({1, 2, 3}, 1, logits.size(), s);
        CHECK(on.active());
        seq = latest_seq();
        CHECK(seq > before);
        on.copy_raw_f32(logits.data(), logits.size());
        on.observe(logits.data(), 1, false, false);
        on.mark_last(kEmitted);
        // In-progress captures are readable during generation.
        std::vector<uint8_t> buf((size_t)fetch(seq, nullptr, 0));
        CHECK(fetch(seq, buf.data(), (int64_t)buf.size()) == (int64_t)buf.size());
        int32_t status;
        std::memcpy(&status, buf.data() + 16, 4);
        CHECK(status == kInProgress);
        on.observe(nullptr, 2, true, false); // device path: stats left as NaN
        std::vector<int> gen = {1, 2};
        on.finish(kCompleted, &gen);
    }
    CHECK(std::memcmp(copy.data(), logits.data(), logits.size() * sizeof(float)) == 0); // capture is a pure copy
    const int64_t size = fetch(seq, nullptr, 0);
    CHECK(size == (int64_t)(kHeaderBytes + 4 * 5 + 2 * step_bytes(2)));
    std::vector<uint8_t> buf((size_t)size);
    fetch(seq, buf.data(), size);
    uint32_t magic;
    int32_t status, k;
    std::memcpy(&magic, buf.data(), 4);
    std::memcpy(&status, buf.data() + 16, 4);
    std::memcpy(&k, buf.data() + 20, 4);
    CHECK(magic == kMagic);
    CHECK(status == kCompleted);
    CHECK(k == 2);

    { Recorder aborted; aborted.begin({1}, 0, logits.size(), s); } // error return path
    std::vector<uint8_t> ab((size_t)fetch(latest_seq(), nullptr, 0));
    fetch(latest_seq(), ab.data(), (int64_t)ab.size());
    std::memcpy(&status, ab.data() + 16, 4);
    CHECK(status == kAborted);

    for (int i = 0; i < 6; ++i) { Recorder r; r.begin({1}, 0, logits.size(), s); r.finish(kCompleted, nullptr); }
    CHECK(fetch(seq, nullptr, 0) == -1); // evicted: ring keeps the newest kRingSize
    set_config(false, 20);
    CHECK(latest_seq() == 0); // turning capture off drops finished captures
}

// Residual rows used by the golden blob (also in test/session/fixtures/make_resid_golden.py).
static const float kResidRows[4][4] = {
    {0.1f, -2.5f, 1e-5f, 65504.0f},
    {70000.0f, 3.14159f, -0.0f, 1e-8f},
    {0.33333f, 100.5f, 2049.0f, 6.1e-5f},
    {-1.0f, 0.5f, 2.0f, -1000.25f},
};

static void test_f16() {
    // Bits from numpy's float32 -> float16 conversion (round to nearest even).
    CHECK(f32_to_f16(0.0f) == 0x0000);
    CHECK(f32_to_f16(-0.0f) == 0x8000);
    CHECK(f32_to_f16(1.0f) == 0x3c00);
    CHECK(f32_to_f16(-2.0f) == 0xc000);
    CHECK(f32_to_f16(65504.0f) == 0x7bff);
    CHECK(f32_to_f16(65520.0f) == 0x7c00); // rounds up to inf
    CHECK(f32_to_f16(1e-8f) == 0x0000);
    CHECK(f32_to_f16(5.9604645e-08f) == 0x0001); // smallest subnormal
    CHECK(f32_to_f16(2049.0f) == 0x6800);   // tie to even (2048)
    CHECK(f32_to_f16(2051.0f) == 0x6802);   // tie to even (2052)
    CHECK(f32_to_f16(std::numeric_limits<float>::infinity()) == 0x7c00);
    CHECK((f32_to_f16(std::numeric_limits<float>::quiet_NaN()) & 0x7c00) == 0x7c00);
    CHECK((f32_to_f16(std::numeric_limits<float>::quiet_NaN()) & 0x03ff) != 0);
}

// Byte-compares a residual blob with the golden, ignoring the sequence number (bytes 8..15).
static bool same_resid_blob(std::vector<uint8_t> a, std::vector<uint8_t> b) {
    if (a.size() != b.size() || a.size() < kResidHeaderBytes) return false;
    std::memset(a.data() + 8, 0, 8);
    std::memset(b.data() + 8, 0, 8);
    return a == b;
}

static void test_resid(const std::string& golden_path, bool write) {
    int owner = 0, other = 0;
    set_config(true, 2);
    set_resid_layer(-1);
    {
        // Residual capture off: nothing is asked for and the blob says so.
        Recorder r;
        r.begin({11, 12}, 0, 4, {});
        r.arm_resid(&owner);
        CHECK(!resid_wants(&owner, "l_out-6"));
        r.finish(kCompleted, nullptr);
        CHECK(fetch_resid(latest_seq(), nullptr, 0) == -2);
    }
    set_resid_layer(6);
    uint64_t seq = 0;
    {
        Recorder r;
        r.begin({11, 12, 13, 14}, 1, 4, {});
        CHECK(!resid_wants(&owner, "l_out-6")); // not armed yet
        r.arm_resid(&owner);
        seq = latest_seq();
        CHECK(resid_wants(&owner, "l_out-6"));
        CHECK(!resid_wants(&owner, "l_out-11"));
        CHECK(!resid_wants(&owner, "l_out-60"));
        CHECK(!resid_wants(&other, "l_out-6")); // another context
        CHECK(!resid_wants(&owner, nullptr));
        r.expect_resid(std::vector<int>{12, 13, 14});   // prefill of the uncached tokens
        resid_push(&other, &kResidRows[0][0], 4, 3);    // wrong owner: ignored
        resid_push(&owner, &kResidRows[0][0], 4, 3);
        r.expect_resid_one(2);                           // one decode step
        resid_push(&owner, &kResidRows[3][0], 4, 1);
        std::vector<int> gen = {2, 5};
        r.finish(kCompleted, &gen);
        CHECK(!resid_wants(&owner, "l_out-6")); // disarmed when the call ends
        resid_push(&owner, &kResidRows[0][0], 4, 1);     // after finish: ignored
    }
    std::vector<uint8_t> blob((size_t)fetch_resid(seq, nullptr, 0));
    CHECK(blob.size() == kResidHeaderBytes + 4 * 4 + 2 * 16);
    CHECK(fetch_resid(seq, blob.data(), (int64_t)blob.size()) == (int64_t)blob.size());
    uint32_t magic, flags;
    int32_t layer, dim, rows, ntok;
    std::memcpy(&magic, blob.data(), 4);
    std::memcpy(&layer, blob.data() + 16, 4);
    std::memcpy(&dim, blob.data() + 20, 4);
    std::memcpy(&rows, blob.data() + 24, 4);
    std::memcpy(&ntok, blob.data() + 28, 4);
    std::memcpy(&flags, blob.data() + 32, 4);
    CHECK(magic == kResidMagic);
    CHECK(layer == 6 && dim == 4 && rows == 4 && ntok == 4 && flags == 0);
    if (write) {
        std::ofstream(golden_path, std::ios::binary).write((const char*)blob.data(), (std::streamsize)blob.size());
    } else {
        std::ifstream in(golden_path, std::ios::binary);
        std::vector<uint8_t> expected((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
        CHECK(same_resid_blob(expected, blob));
    }
    {
        // Rows nobody announced (an image chunk) and a width change are flagged.
        Recorder r;
        r.begin({1}, 0, 4, {});
        r.arm_resid(&owner);
        r.expect_resid_one(1);
        resid_push(&owner, &kResidRows[0][0], 4, 2);
        resid_push(&owner, &kResidRows[0][0], 3, 1);
        r.finish(kCompleted, nullptr);
        std::vector<uint8_t> b((size_t)fetch_resid(latest_seq(), nullptr, 0));
        fetch_resid(latest_seq(), b.data(), (int64_t)b.size());
        std::memcpy(&flags, b.data() + 32, 4);
        CHECK(flags == (kResidUnannounced | kResidBadTensor));
    }
    set_resid_layer(-1);
    set_config(false, 20);
}

int main(int argc, char** argv) {
    if (argc < 2) { std::fprintf(stderr, "usage: %s golden.bin [--write-golden]\n", argv[0]); return 2; }
    const bool write = argc > 2 && std::string(argv[2]) == "--write-golden";
    test_raw_stats();
    test_rank_and_top();
    test_matches_sampler();
    test_golden(argv[1], write);
    test_recorder();
    test_f16();
    {
        // The residual golden sits next to the token probe golden.
        std::string g = argv[1];
        const size_t slash = g.find_last_of('/');
        g = (slash == std::string::npos ? std::string() : g.substr(0, slash + 1)) + "resid_golden.bin";
        test_resid(g, write);
    }
    if (failures) { std::fprintf(stderr, "%d failure(s)\n", failures); return 1; }
    std::printf("glitter probe tests passed\n");
    return 0;
}
