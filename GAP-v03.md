# Gap file v03, Physics in Lean 1, lean-quantum-mechanics

- Date: 2026-11-28
- Version: GAP-v03, supersedes GAP-v02.md and GAP.md.
- Change in v03: G2 line number corrected to Spectrum.lean lines 39-41, from the raw curl fetch. Verifier 2 found v02 lines 65-67 wrong.
- Predicate: pred-qm-v01
- Rule: Every gap ends Fixed, Queued, or Accepted, with owner and next step.

## Fixed

- F1, Vops argument: The Lean file used `Vops R V` without its scalar argument. Fix cycle 1 added `s` to every use. Owner: coordinator. Next step: none.
- F2, calc parse: The calc blocks in oneDimForm mis-parsed after addR. Fix cycle 2 replaced them with term-mode proofs. Owner: coordinator. Next step: none.
- F3, Audit line numbers, first fix: Verifier 1 found Spectrum.lean lines 13-35 and 37 wrong in audit.md v01. Fix cycle 3 used a browser-rendered page and wrote audit-v02.md with lines 19-73 and 65-67. Verifier 2 found those wrong too. Owner: coordinator. Next step: none, superseded by F4.
- F4, Audit line numbers, second fix: Verifier 2 found v02 lines wrong. Cause: v02 lines came from a browser-rendered page, not the raw file. Fix cycle 4 fetched the raw file with curl at commit df174a8a32fb9b7661ec4faa48a6a6a6bb4cf0d5, 288 lines, sha256 1df687eb81f093229b76a4bd47f5847b5322c47a6b71de5b749564a7fd6c9adf, and counted lines with grep -n. Audit-v03.md and GAP-v03.md carry the corrected lines. Owner: coordinator. Next step: fresh verifier re-checks v03.

## Queued

- G1, Mathlib integration: No Mathlib file exists for this floor, and no local Mathlib #check ran. The floor is standalone Lean core only. Owner: next QM run. Next step: Build a Mathlib version on Hilbert space, with its own approval.
- G2, Infinite-dimensional spectral theory: Compact and bounded self-adjoint spectral theory is a TODO in Mathlib Spectrum.lean, lines 39-41. Owner: next QM run. Next step: Track the Mathlib TODO, then formalize the compact case.
- G3, Unbounded operators and Stone theorem: No unbounded-operator floor and no unitary evolution group exist in this run. Owner: next QM run. Next step: Formalize unbounded operators on a dense domain, then Stone theorem.
- G4, Hydrogen spectrum: No Schrodinger operator for hydrogen and no spectrum proof exist in this run. Owner: next QM run. Next step: State the hydrogen Schrodinger equation in Mathlib, then prove its spectrum.
- G5, Spin and qubit floor: No general spin or qubit floor exists in the QM directory in this run. QuantumInfo holds finite-dimensional quantum information separately. Owner: next QM run. Next step: Decide whether spin lives in lean-quantum-mechanics or in QuantumInfo, then build it once.
- G6, Born rule normalization: This run proves probabilities are non-negative. It does not prove they sum to one over a complete orthonormal basis. Owner: next QM run. Next step: Add an orthonormal basis and a sum-to-one theorem.
- G7, Navier-Stokes proof claim: The parent note said Navier-Stokes has a proof. The check found the claim contested. OpenAI claimed a forced blowup Sep 8, 2026. An Oct 6, 2026 paper found the Lean proof did not represent a semantically faithful version of the proof. Alpoge and Buckmaster published an unforced blowup Nov 20, 2026, and its correctness is not confirmed yet. Clay announced no prize. Owner: run 5, lean-fluid-dynamics. Next step: Run 5 must state the forced and unforced cases separately, and must not claim a proof.
- G8, Mathlib version: The plan baseline is Lean 4.23.0 and Mathlib v4.23.0. The lean-geometry-pde lakefile uses Mathlib v4.36.0 and toolchain v4.36.0. Owner: coordinator. Next step: Lock one version in the next QM run before any Mathlib code.

## Accepted

- None. No gap was accepted by the user in this run.
