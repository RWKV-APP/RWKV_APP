"""Writes the small SAE viewer fixtures that test/interp/*_test.dart read.

    python3 test/interp/fixtures/make_interp_fixtures.py

- tiny_model.gguf: a fake 8-wide RWKV-7 header with a few tensors and a
  four-token vocabulary (not a real model; only read by the identity test).
- tiny_sae.giart: a TopK residual SAE (d=8, 16 features, k=4, site l_out-6)
  pinned to tiny_model.gguf's identity. W_enc is F16, the rest F32.
- tiny_sae.giart-examples: its examples sidecar (tools/interp/make_giart_examples.py).
- tiny_reference.json: the model identity as the glitter-interp pipeline
  computes it, and numpy reference encodings (float64) for a few rows.

Needs `gguf` and `numpy`. The identity follows glitter_interp/gguf_rwkv7.py:
weights = sha256 over the raw tensor bytes, arch fingerprint = sha256 of
json.dumps({arch, hparams, n_vocab, tensors}, sort_keys=True), tokenizer =
sha256 over (u32 length + bytes) per token.
"""
import gzip
import hashlib
import json
import os
import subprocess
import sys

import gguf
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
D, N, K = 8, 16, 4


def model():
    path = os.path.join(HERE, "tiny_model.gguf")
    w = gguf.GGUFWriter(path, "rwkv7")
    w.add_block_count(12)
    w.add_embedding_length(D)
    w.add_float32("rwkv7.attention.layer_norm_epsilon", 1e-5)
    w.add_uint32("general.file_type", 1)
    w.add_token_list(["a", "bb", "<|x|>", "\u00e9"])
    rng = np.random.default_rng(1)
    w.add_tensor("token_embd.weight", rng.standard_normal((4, D)).astype(np.float32))
    w.add_tensor("blk.0.ffn_up.weight", rng.standard_normal((D, 2 * D)).astype(np.float16))
    w.add_tensor("output_norm.weight", np.ones(D, dtype=np.float32))
    w.write_header_to_file()
    w.write_kv_data_to_file()
    w.write_tensors_to_file()
    w.close()
    return path


def identity(path):
    r = gguf.GGUFReader(path, "r")
    wh = hashlib.sha256()
    shapes = []
    for t in r.tensors:
        wh.update(memoryview(np.ascontiguousarray(t.data)).cast("B"))
        shapes.append([t.name, [int(s) for s in t.shape], t.tensor_type.name])
    arch = "rwkv7"
    hp = {}
    for k, f in r.fields.items():
        if k.startswith(arch + "."):
            v = f.contents()
            hp[k[len(arch) + 1:]] = v
    tok = r.fields["tokenizer.ggml.tokens"]
    th = hashlib.sha256()
    for idx in tok.data:
        b = bytes(tok.parts[idx])
        th.update(len(b).to_bytes(4, "little"))
        th.update(b)
    fp = {"arch": arch, "hparams": hp, "n_vocab": len(tok.data), "tensors": shapes}
    return {
        "arch": arch,
        "weights_sha256": wh.hexdigest(),
        "arch_fingerprint": hashlib.sha256(json.dumps(fp, sort_keys=True, default=str).encode()).hexdigest(),
        "tokenizer_sha256": th.hexdigest(),
        "file_sha256": hashlib.sha256(open(path, "rb").read()).hexdigest(),
        "n_vocab": len(tok.data),
        "n_layer": 12,
        "n_embd": D,
        "file_type": "F16",
    }


def sae(ident):
    rng = np.random.default_rng(7)
    enc_w = (rng.standard_normal((N, D)) * 0.5).astype(np.float16)  # [n, d]
    enc_b = (rng.standard_normal(N) * 0.1).astype(np.float32)
    dec_w = rng.standard_normal((D, N)).astype(np.float32)  # [d, n]
    dec_w /= np.linalg.norm(dec_w, axis=0, keepdims=True)
    dec_b = (rng.standard_normal(D) * 0.05).astype(np.float32)
    mean = (rng.standard_normal(D) * 0.2).astype(np.float32)
    scale = np.array([1.75], dtype=np.float32)
    path = os.path.join(HERE, "tiny_sae.giart")
    w = gguf.GGUFWriter(path, "glitter-interp")
    w.add_uint32("gi.format_version", 1)
    w.add_string("gi.kind", "resid_sae")
    w.add_string("gi.method", f"topk_sae(k={K}, n_latents={N}, unit_norm_decoder)")
    w.add_string("gi.model.arch", ident["arch"])
    w.add_string("gi.model.weights_sha256", ident["weights_sha256"])
    w.add_string("gi.model.file_sha256", ident["file_sha256"])
    w.add_string("gi.model.arch_fingerprint", ident["arch_fingerprint"])
    w.add_string("gi.model.tokenizer_sha256", ident["tokenizer_sha256"])
    w.add_string("gi.model.file_type", ident["file_type"])
    w.add_string("gi.model.label", "tiny_model.gguf")
    w.add_string("gi.site", "l_out-6")
    w.add_array("gi.layers", [6])
    w.add_string("gi.tensor_layout", "row-major; W_enc [n_latents, d]; W_dec [d, n_latents]")
    w.add_string("gi.normalization", "center+scale: x_n = (x - gi.norm.mean) / gi.norm.scale")
    w.add_string("gi.fit.capture_engine", "fixture")
    w.add_string("gi.fit.metrics", json.dumps({"heldout": {"fvu_normalized_space": 0.25}}))
    w.add_tensor("gi.enc.W", enc_w)
    w.add_tensor("gi.enc.b", enc_b)
    w.add_tensor("gi.dec.W", dec_w)
    w.add_tensor("gi.dec.b", dec_b)
    w.add_tensor("gi.norm.mean", mean)
    w.add_tensor("gi.norm.scale", scale)
    w.write_header_to_file()
    w.write_kv_data_to_file()
    w.write_tensors_to_file()
    w.close()
    return path, enc_w.astype(np.float64), enc_b.astype(np.float64), dec_w.astype(np.float64), dec_b.astype(np.float64), mean.astype(np.float64), float(scale[0])


def encode(x, enc_w, enc_b, dec_w, dec_b, mean, scale):
    xn = (x - mean) / scale
    pre = enc_w @ (xn - dec_b) + enc_b
    order = sorted(range(N), key=lambda i: (-pre[i], i))[:K]  # top-k on pre-acts, lower index on ties
    z = np.zeros(N)
    active = []
    for i in order:
        if pre[i] > 0:
            z[i] = pre[i]
            active.append([i, float(pre[i])])
    xhat = dec_w @ z + dec_b
    return xn, active, xhat


def main():
    mpath = model()
    ident = identity(mpath)
    path, enc_w, enc_b, dec_w, dec_b, mean, scale = sae(ident)
    rng = np.random.default_rng(11)
    rows = rng.standard_normal((6, D)) * 2.0
    rows[5] = mean  # a row that sits on the mean
    refs = []
    xns, sse = [], 0.0
    for x in rows:
        xn, active, xhat = encode(x, enc_w, enc_b, dec_w, dec_b, mean, scale)
        err = float(np.sum((xn - xhat) ** 2))
        sse += err
        xns.append(xn)
        refs.append({"x": x.tolist(), "active": active, "xhat": xhat.tolist(), "squared_error": err,
                     "relative_error": err / float(np.sum(xn ** 2)) if np.sum(xn ** 2) > 0 else None})
    xns = np.array(xns)
    sst = float(np.sum((xns - xns.mean(axis=0)) ** 2))
    ref = {
        "model_identity": ident,
        "giart_sha256": hashlib.sha256(open(path, "rb").read()).hexdigest(),
        "rows": refs,
        "drift": {"fvu": sse / sst, "mean_l0": float(np.mean([len(r["active"]) for r in refs]))},
    }
    ex_src = os.path.join(HERE, "tiny_feature_examples.json")
    json.dump({"note": "fixture snippets", "features": {
        "3": {"freq": 0.0125, "top": [{"act": 4.5, "left": "the quick\nbrown", "token": " fox", "right": " jumps"},
                                      {"act": 2.25, "left": "a", "token": " fox", "right": "."}]},
        "9": {"freq": 0.5, "top": [{"act": 1.0, "left": "", "token": "x", "right": ""}]},
    }}, open(ex_src, "w"))
    subprocess.check_call([sys.executable, os.path.join(ROOT, "tools", "interp", "make_giart_examples.py"), path, ex_src,
                           os.path.join(HERE, "tiny_sae.giart-examples")])
    os.remove(ex_src)
    with open(os.path.join(HERE, "tiny_reference.json"), "w") as f:
        json.dump(ref, f, indent=1)
    print("ok", ident["weights_sha256"][:16])


if __name__ == "__main__":
    main()
