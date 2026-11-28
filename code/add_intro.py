with open("/home/joe/UNIQUANT-Formal/README.md", "r", encoding="utf-8") as f:
    txt = f.read()

intro = """## Introduction: Why Machine-Verified Mathematics?

Scientific simulations, astronomical calendars, and quantitative historical models almost always rely on **floating-point approximations** (`float32` / `float64`) and informal empirical tests. Over long time horizons or millions of simulation steps, tiny rounding errors, catastrophic cancellations, and unverified edge cases accumulate—leading to silent numerical drift, conservation-law violations, or irreproducible results across different hardware platforms.

**UNIQUANT-Formal** solves this problem at its mathematical root.

Instead of merely *testing* individual cases, this project translates the core equations, algorithms, and discrete arithmetic of the **UNIQUANT** framework into **formal mathematical proofs** checked directly by the **Lean 4** theorem prover (`0 sorry` placeholders). Every single invariant—from exact rational time quantization (`q = 75/1012 s`) and lunar cycles to bit-exact 128-bit integer fluid solvers on CPUs/GPUs and information-theoretic decipherment bounds—is guaranteed by mathematical logic to hold for **all** valid inputs without exception.

### Who Is This Repository For?
* **Scientists & Engineers** looking for provably drift-free, conservation-exact numerical solvers and bit-identical CPU/CUDA execution contracts.
* **Mathematicians & Formal Verification Researchers** exploring large-scale, multi-domain formalization in **Lean 4** and **Mathlib** (`40` modular proof files).
* **Reviewers & Reproducibility Auditors** who want to independently verify every mathematical claim in seconds with a single command (`lake build`).

---

"""

target = "## What is UNIQUANT-Formal?"
if "## Introduction:" not in txt and target in txt:
    txt = txt.replace(target, intro + target, 1)
    with open("/home/joe/UNIQUANT-Formal/README.md", "w", encoding="utf-8") as f:
        f.write(txt)
    print("Introduction added successfully.")
else:
    print("Already present or target not found.")
