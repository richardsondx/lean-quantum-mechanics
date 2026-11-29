# Final report, Physics in Lean 1, lean-quantum-mechanics

- Version: final-report-v01
- Date: 2026-11-28
- Run: handover-physics-in-lean-01-qm-2026-11-28
- Predicate: pred-qm-v01

## Result

- Judge ruled GAP.
- Units U1 to U4 are DONE.
- Unit U5 was GAP at judge time.
- Cause: final-report.md did not exist yet.
- This file fixes that cause.
- Lean core passes fully.
- Audit v03 passes fully.

## Evidence

- Lean exits 0.
- Lean file has no sorry and no admit.
- Six theorems print no axioms.
- The six theorems are prob_nonneg, unitary_preserves_normSq, expectation_conj, eigenvalue_weighted_conj, eigen_orthogonal_weighted, and evolve_normSq.
- Lean file SHA256 is 3b1abd75dab28b3934e4796808d41d792942165babc9e132407b33253a34cdd9.
- Verifier 3 passed all 8 checks.
- Verifier 3 fetched the raw Spectrum.lean file.
- The raw file has 288 lines.
- Its SHA256 is 1df687eb81f093229b76a4bd47f5847b5322c47a6b71de5b749564a7fd6c9adf.
- Judge confirmed the raw fetch.
- Judge confirmed header lines 11-47 and TODO lines 39-41.
- Wall time varied by run: 72 seconds, 96 seconds, and 114 seconds.
- Wall time is not a predicate check.

## Units

- U1, ladder and approval: DONE.
- U2, Lean pilot: DONE.
- U3, verification: DONE.
- U4, judge: DONE.
- U5, gap file and final report: GAP at judge time, now written, judge re-check pending.

## Kit

- Physics in Lean QM formalization kit, draft, workspace/handover-physics-in-lean-01-qm-2026-11-28/kit/.
- The kit holds check.sh with launch, doctor, drive, evidence, and cleanup.
- Reference kit, read only: Lean math formalization kit, draft, workspace/handover/handover-anti-vacuity-2026-11-27/kit/.

## Gaps

- F1, Vops argument: Fixed.
- F2, calc parse: Fixed.
- F3, audit lines, first fix: Fixed, superseded by F4.
- F4, audit lines, second fix: Fixed.
- G1, Mathlib integration: Queued, next QM run.
- G2, infinite-dimensional spectral theory: Queued, next QM run.
- G3, unbounded operators and Stone theorem: Queued, next QM run.
- G4, hydrogen spectrum: Queued, next QM run.
- G5, spin and qubit floor: Queued, next QM run.
- G6, Born rule normalization: Queued, next QM run.
- G7, Navier-Stokes proof claim: Queued, run 5.
- G8, Mathlib version: Queued, coordinator.
- G9, final report judge re-check: Queued, parent. The judge check of U5 needs one more spawn. The Stage 1 cap was 4 spawns. Four spawns ran already. One more spawn needs approval.

## Cost and envelope

- Cost spent: $0.00.
- Cost cap: $2.00.
- Model: Muse Spark only.
- Scope: Local only.
- Outward actions: None ran.
- Fix cycles used: 4 of 5.
- Envelope kept: yes.

## Next step

- Parent approves one more spawn for the U5 judge re-check, or accepts U5 as written.
- Then parent starts run 2, lean-electromagnetism.
- Run 5 must state the forced and unforced Navier-Stokes cases separately.
- Run 5 must not claim a proof.
