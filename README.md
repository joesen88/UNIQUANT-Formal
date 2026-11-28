# UNIQUANT-Formal: Machine-Verified Mathematics in Lean 4

**DOI:** `10.5281/zenodo.24570873`  
**Status:** **40 / 40 Modules Kernel-Verified (`Build completed successfully`, 0 `sorry`)**

Comprehensive formalization and machine-checked verification of the complete **UNIQUANT** framework (*J. C. Anders, 2026*) in **Lean 4** and **Mathlib**. Every theorem compiles without `sorry` and is verified directly by the Lean 4 kernel.

## Verified Modules (`Step01` – `Step40`)

* **Core Time & Lunar Axis (`Steps 01–03`):** Quantum `q = 75/1012 s`, window rounding error `< 1 q`, 529-year anchor cycle, `9/23` phase step, lunar parabola on `L = 1,165,824 joe`, and `13/23` phase lattice (`299` classes).
* **Observer Geometry, Triads & SO(3) (`Steps 04–05, 18`):** Apparent acceleration `-2κv²/(1+κr)³`, relative-motion ambiguity, three-anchor closure `T_AB ∘ T_BC ∘ T_CA = id`, and 3D rotational invariants.
* **Bridges, Scales, Spectral Counterexamples & Base-23 (`Steps 06–10`):** Predicate transport, bit-capacity bounds, Coriolis/centrifugal drift, `23^k` scale ladder, station-network bias `N_eff`, weighted norm conservation `z†Wz`, spectral gap collapse `1/n → 0`, and Base-23 positional arithmetic.
* **Flows, Dated Records, Roadmap & Numerical Certificates (`Steps 11–14, 17`):** Discrete conservation laws, cancellation-free trapezoid inversion, epoch-anchored causal records, 5-pillar soundness, exact rational certificates for `zyklus23.py`, and primality/minimality proofs for `(13, 23, 299)`.
* **Executable Engine & Blueprint (`Steps 15–16`):** Verified CLI executable (`lake exe uniquant-cli`) with formal equivalence proof to real-valued definitions, plus interactive HTML proof blueprint (`blueprint/index.html`).
* **Hydrodynamics V5, Integer Solver & C++/CUDA Kernels (`Steps 19, 21–30, 32–35, 37–40`):** Odd-symmetric trunc division, block-CUSUM recursion, strictly row-dominant tridiagonal M-matrix `ℓ∞` error bounds, dyadic refinement `K ← 2K`, half-tie rounding (`NEAREST_EVEN` & `TOWARD_ZERO`), donor-apportioned volume ledger without backlog, canonical volume bracketing (`invert_volume`), squared RMS guards, cut-cell ramp integrals, 128/256-bit multi-limb arithmetic, 16-byte GPU shared-memory alignment, convex ridge-QP uniqueness, and two-phase sediment conservation.
* **Corpus Calibration & Decipherment Theory (`Steps 20, 31, 36`):** Burrows' Delta mean cancellation, consonant-sequence code space (`820`), ancient Egyptian 365-day calendar & synodic beat formula, minimal 6-test hitting sets for the `10×11` prediction matrix, and Shannon unicity distance.

## Quick Verification

```bash
cd lean4 && lake build
lake exe uniquant-cli 529
```
