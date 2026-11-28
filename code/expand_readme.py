with open("/home/joe/UNIQUANT-Formal/README.md", "r", encoding="utf-8") as f:
    txt = f.read()

extra = """
---

## Core Philosophy: Integer-First & Exact Scientific Computing

A unifying theme across all 40 modules in **UNIQUANT-Formal** is **exact discrete representation**: instead of approximating continuous physics, calendars, or statistical corpora with lossy floating-point numbers, the underlying algorithms operate on **exact rationals, fixed-point integers, and multi-limb bit representations**.

This design yields three decisive advantages:
* **Hardware Independence:** Integer and rational transitions produce bit-identical trajectories across Python prototypes, C++ CPUs, and CUDA GPUs.
* **Exact Conservation by Construction:** Mass, volume, probability weights, and phase classes satisfy algebraic conservation identities rather than approximate tolerances.
* **Machine-Checkable Contracts:** Every rounding rule, step bound, matrix dominance margin, and hitting-set certificate is verified once and for all by the Lean 4 kernel.

---

## Source-to-Proof Traceability Matrix

Every theorem in `UNIQUANT-Formal` corresponds directly to concrete equations and source files from the author's research codebase:

| Proof Modules | Source Files & Papers | Verified Mathematical & Algorithmic Guarantees |
| :--- | :--- | :--- |
| **`Step01` – `Step03`, `Step10`, `Step14`, `Step17`** | `zyklus23.py`, *UNIQUANT Time & Lunar Papers* | Exact quantum `q = 75/1012 s`, `< 1 q` rounding bound, `529`-yr cycle, lunar parabola on `1,165,824 joe`, `299 = 13 × 23` phase lattice, Base-23 arithmetic |
| **`Step04` – `Step09`, `Step12` – `Step13`, `Step18`** | *Observer Geometry, Reference Triads & Climate Papers* | Apparent acceleration `-2κv²/(1+κr)³`, 3D anchor triad closure, `SO(3)` invariance, Coriolis/centrifugal drift, `23^k` scale ladder, `N_eff` bias, spectral gap collapse |
| **`Step11`, `Step15` – `Step16`** | `uniquant-cli`, `blueprint/index.html` | Standalone verified executable engine (`lake exe uniquant-cli`), trapezoidal depth inversion, interactive dependency blueprint |
| **`Step19`, `Step21`, `Step26` – `Step28`, `Step32`, `Step37`** | `elbe_v5_core.h`, `elbe_v5_cpu.cpp`, `quant_integer_ledger.py`, `quant_integer_solver.py`, `quant_norm_v1.h` | 128/256-bit arithmetic, 16-byte GPU alignment, canonical `invert_volume` bracketing, backlog-free donor ledger, M-matrix `ℓ∞` error bounds, dyadic `K ← 2K`, `NEAREST_EVEN` & `TOWARD_ZERO` |
| **`Step22` – `Step25`, `Step29` – `Step30`, `Step33` – `Step35`, `Step38` – `Step40`** | `quant_native_solver.cpp`, `fit_phase_targets_quant.py`, `quant_integer_training.py`, `quant_integer_diagnostics.py`, `quant_storage_grid.py` | Hydrostatic moments, CFL positivity, cut-cell integrals, Rusanov flux, two-phase sediment balance, Ridge-QP convexity, L1 polytope, squared RMS guards, CUSUM, lag-shift recovery |
| **`Step20`, `Step31`, `Step36`** | *Calibrate Before You Decipher*, `anker_test.py` | Burrows' Delta mean cancellation, `820`-state consonant coding, 365-day Egyptian calendar, 6-test minimal hitting sets (`10×11` matrix), Linear A denominator `120`, Shannon unicity distance |
"""

target = "## Quick Start & Independent Verification"
if "## Source-to-Proof Traceability Matrix" not in txt and target in txt:
    txt = txt.replace(target, extra + "\n" + target, 1)
    with open("/home/joe/UNIQUANT-Formal/README.md", "w", encoding="utf-8") as f:
        f.write(txt)
    print("Traceability matrix and philosophy added.")
else:
    print("Already present or target not found.")
