# UNIQUANT-Formal: Machine-Verified Mathematics in Lean 4

DOI: `10.5281/zenodo.24570873`

Strukturierte, maschinengeprüfte Formalisierung des UNIQUANT-Gesamtwerks (*J. C. Anders, 2026*). Alle abgeschlossenen Module kompilieren ohne `sorry` unter **Lean 4** und **Mathlib**.

## Masterplan (Steps 01 – 26)

### Phase 1: Verifizierter Kern (Steps 01 – 06)
- [x] **Step 01 (`Step01_TimeCore.lean`)**: Zeitquant `q = 75/1012 s`, Rundungsfehler `< 1 q`, 529-Jahres-Periode, Schrittweite `9/23`.
- [x] **Step 02 (`Step02_LunarAxis.lean`)**: Lunar-Parabel auf `L = 1,165,824 joe`, Schrittschranke `29–30 q`, Lunationsdauer.
- [x] **Step 03 (`Step03_PhaseClasses.lean`)**: `13/23`-Phasengitter (Nenner `299`) & Verschwinden der Mode `cos(2π·299x)`.
- [x] **Step 04 (`Step04_ObserverGeometry.lean`)**: Scheinbeschleunigung `-2κv²/(1+κr)³`, Relativ-Mehrdeutigkeit, Zentralstrahl-Nicht-Eindeutigkeit.
- [x] **Step 05 (`Step05_ReferenceTriad.lean`)**: Orthonormalität `(e₁, e₂, e₃)` & Schließbedingung `T_AB ∘ T_BC ∘ T_CA = id`.
- [x] **Step 06 (`Step06_ResearchBridges.lean`)**: Prädikatentransport, Bit-Schranke `n ≤ b`, Spiegelsymmetrie-Gegenbeispiel & `TargetBridge`.

### Phase 2: Weitere Sätze aus den Papern (Steps 07 – 14)
- [x] **Step 07 (`Step07_DriftAndScale.lean`)**: Rotations-Driftterme (Coriolis/Zentrifugal) & `23^k`-Skalenleiter-Invarianz.
- [x] **Step 08 (`Step08_StationNetworkBias.lean`)**: Trend-Bias & effektive Stichprobengröße `N_eff` in Stationsnetzen.
- [x] **Step 09 (`Step09_SpectralCounterexamples.lean`)**: Gewichtete Normerhaltung `z†Wz` & Spektrallücken-Kollaps `1/n → 0`.
- [x] **Step 10 (`Step10_Base23Arithmetic.lean`)**: Basis-23-Stellenwertsystem & globale Takt-Skalierungsinvarianz.
- [x] **Step 11 (`Step11_LinearFlows.lean`)**: Lineare Strömungs-Kernformeln & Massenerhaltung auf 23er-Zellen.
- [x] **Step 12 (`Step12_DatedRecord.lean`)**: Datierte Ereignis-Kette & Schutz vor Index-Verschiebung.
- [x] **Step 13 (`Step13_ProgramRoadmap.lean`)**: Logische Konsistenz der 5 Programmsäulen.
- [x] **Step 14 (`Step14_NumericalVerification.lean`)**: Exakte Prüf-Zertifikate für `zyklus23.py`.

### Phase 3–5: Ausbau, Multi-Kernel & Ökosystem (Steps 15 – 26)
- [x] **Step 15 (`Step15_VerifiedExecutable.lean`)**: Ausführbares Lean-Programm (`uniquant-cli`)
- [ ] **Steps 16–18**: Ausführbares Lean-Programm, HTML-Blueprint, Optimalitätsbeweise (13/23/299), volle `SO(3)`-Geometrie.
- [ ] **Steps 19–22**: `grind`/`bv_decide`-Automation, KI-Beweissuche, Multi-Kernel-Check (`lake check`), Python-Differential-Testing.
- [ ] **Steps 23–26**: `Mathlib`-Beiträge, Verifizierter Rust/C-Sensorcode, Palomar Registry, ProofWidgets.
