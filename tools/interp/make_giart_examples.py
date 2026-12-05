"""Builds a compact SAE examples sidecar (.giart-examples) for the phone.

    python3 tools/interp/make_giart_examples.py sae.giart feature_examples.json out.giart-examples [--per-feature 5]

Input: a glitter-interp residual SAE artifact (.giart) and the pipeline's
feature_examples.json (top-activating held-out public-corpus snippets per
feature). Output: gzip-compressed JSON keyed to the artifact by its file
SHA-256, keeping the strongest N snippets per feature. Labels are never
assigned: the snippets are evidence, not names.
"""
import argparse
import gzip
import hashlib
import json
import re

import gguf


def main():
    p = argparse.ArgumentParser()
    p.add_argument("giart")
    p.add_argument("examples")
    p.add_argument("out")
    p.add_argument("--per-feature", type=int, default=5)
    p.add_argument("--max-chars", type=int, default=80, help="per side of the token")
    p.add_argument("--drop", action="append", default=[], help="skip snippets matching this regex (repeatable)")
    a = p.parse_args()

    with open(a.giart, "rb") as f:
        giart_sha = hashlib.sha256(f.read()).hexdigest()
    r = gguf.GGUFReader(a.giart, "r")
    kv = {k: r.fields[k].contents() for k in ("gi.model.weights_sha256", "gi.site", "gi.method")}
    n_latents = int([t for t in r.tensors if t.name == "gi.enc.b"][0].shape[0])
    src = json.load(open(a.examples))
    feats = src["features"]

    def clip_left(s):
        return s if len(s) <= a.max_chars else "…" + s[-a.max_chars:]

    def clip_right(s):
        return s if len(s) <= a.max_chars else s[:a.max_chars] + "…"

    out_feats = []
    for i in range(n_latents):
        f = feats.get(str(i))
        if not f:
            out_feats.append({"f": 0.0, "t": []})
            continue
        drop = [re.compile(d) for d in a.drop]
        ok = [e for e in f.get("top", []) if not any(d.search(e["left"] + e["token"] + e["right"]) for d in drop)]
        top = sorted(ok, key=lambda e: -e["act"])[: a.per_feature]
        out_feats.append({
            "f": round(float(f.get("freq", 0.0)), 7),
            "t": [[round(float(e["act"]), 3), clip_left(e["left"]), e["token"], clip_right(e["right"])] for e in top],
        })
    doc = {
        "format": "glitter-interp-examples",
        "format_version": 1,
        "artifact": {
            "giart_sha256": giart_sha,
            "weights_sha256": kv["gi.model.weights_sha256"],
            "site": kv["gi.site"],
            "method": kv["gi.method"],
            "n_latents": n_latents,
        },
        "note": src.get("note", ""),
        "per_feature": a.per_feature,
        "features": out_feats,
    }
    raw = json.dumps(doc, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
    with open(a.out, "wb") as f:
        f.write(gzip.compress(raw, 9, mtime=0))
    print(f"{a.out}: {n_latents} features, {len(raw)} bytes JSON, giart {giart_sha[:16]}")


if __name__ == "__main__":
    main()
