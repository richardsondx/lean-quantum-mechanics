# Audit v03, Physics in Lean 1, lean-quantum-mechanics

- Date: 2026-11-28
- Version: audit-v03, supersedes audit-v02.md and audit.md.
- Change in v03: Spectrum.lean line numbers corrected a second time. Verifier 2 found v02 lines wrong too. Cause: v02 lines came from a browser-rendered page, not the raw file. Fix cycle 4 fetched the raw file with curl at commit df174a8a32fb9b7661ec4faa48a6a6a6bb4cf0d5, 288 lines, sha256 1df687eb81f093229b76a4bd47f5847b5322c47a6b71de5b749564a7fd6c9adf, and counted lines with grep -n. All numbers in v03 come from that fetch.
- Baseline in the Nov 26, 2026 plan: Lean 4.23.0, Mathlib v4.23.0.
- Version in lean-geometry-pde: lean-toolchain is leanprover/lean4:v4.36.0, lakefile requires mathlib v4.36.0.
- Method: Web sources checked Nov 28, 2026, plus the Nov 26, 2026 PLAN.md, plus the raw Spectrum.lean file fetched Nov 29, 2026. No local Mathlib #check ran in this run. That is a gap, recorded in GAP-v03.md.
- Line numbers below are given only where the source showed them. Items marked "lines not checked" have a file path only.

## Mathlib, present

- Finite-dimensional spectral theory: Mathlib/Analysis/InnerProductSpace/Spectrum.lean, commit df174a8a32fb9b7661ec4faa48a6a6a6bb4cf0d5, 288 lines. The header doc comment is lines 11-47. It covers self-adjoint operators, diagonalization, eigenvectorBasis, and eigenvalues as real numbers. diagonalization is defined at lines 160-161. diagonalization_apply_self_apply is at lines 172-173. eigenvectorBasis is at lines 194-195. eigenvalues is at lines 201-203. eigenvectorBasis_apply_self_apply is at lines 237-239. conj_eigenvalue_eq_self is at lines 73-74. orthogonalFamily_eigenspaces is at lines 80-81. orthogonalComplement_iSup_eigenspaces is at lines 104-105.
- Inner product spaces and Hilbert spaces: Mathlib/Analysis/InnerProductSpace. Cited in the Nov 26, 2026 PLAN.md. Lines not checked.
- Riesz representation and Hahn-Banach: cited in the Nov 26, 2026 PLAN.md. Lines not checked.
- Schwartz functions and tempered distributions: Mathlib/Analysis/Distribution, arXiv 2510.24060, cited in the Nov 26, 2026 PLAN.md. Lines not checked.
- Sobolev spaces, Bessel potential form on flat space: Mathlib/Analysis/Distribution/Sobolev. Cited in the Nov 26, 2026 PLAN.md. Lines not checked.
- Lp spaces and Fourier transform on R^n: cited in the Nov 26, 2026 PLAN.md. Lines not checked.

## Mathlib, absent

- Spectral theory for compact self-adjoint operators and bounded self-adjoint operators: Spectrum.lean TODO, lines 39-41. Status: absent, stated in the file itself.
- A QM physics API: no Schrodinger operator, Born rule, observable, or unitary evolution API in Mathlib was found in the sources checked. Status: absent in the sources checked, not proved absent by a full tree search.
- Unbounded operators on Hilbert space as a Mathlib API: no file was found in the sources checked. PhysLean holds its own Unbounded.lean, outside Mathlib.

## PhysLean, present

- 1D Hilbert space: PhysLean/QuantumMechanics/OneDimension/HilbertSpace/Basic.lean, lines 26-29. HilbertSpace is MeasureTheory.Lp (alpha := R) C 2.
- MemHS predicate: same file, lines 60-61. A function is in the Hilbert space when it is square-integrable.
- mk lift: same file, lines 108-112. It lifts a function with MemHS into HilbertSpace.
- toBra: same file, lines 35-37. Anti-linear map to the dual.
- Schwartz submodule: PhysLean/QuantumMechanics/OneDimension/HilbertSpace/SchwartzSubmodule.lean, lines 31-33. schwartzIncl embeds Schwartz functions.
- Harmonic oscillator structure: PhysLean/QuantumMechanics/OneDimension/HarmonicOscillator/Basic.lean, lines 64-71. Parameters are mass m, frequency omega, and hbar.
- Schrodinger operator for the oscillator: same file, lines 152-153. H is -hbar^2 / 2m nabla^2 + V(x).
- Eigenfunctions: PhysLean/QuantumMechanics/OneDimension/HarmonicOscillator/Eigenfunction.lean, lines 33-35. They use physHermite and Gaussian envelopes.
- Eigenvalues: PhysLean/QuantumMechanics/OneDimension/HarmonicOscillator/TISE.lean, line 27. Eigenvalues are (n + 1/2) hbar omega.
- Completeness: PhysLean/QuantumMechanics/OneDimension/HarmonicOscillator/Completeness.lean, lines 12-23. Eigenfunctions form a complete basis, proved from Plancherel.
- d-dimensional operators: PhysLean/QuantumMechanics/DDimensions/Operators/Position.lean, lines 71-72, positionOperator. Momentum.lean, lines 62-64, momentumOperator. AngularMomentum.lean, lines 58-59, angularMomentumOperator. Unbounded.lean, lines 69-76, unbounded operators.
- Hydrogen atom: PhysLean/QuantumMechanics/DDimensions/Hydrogen/Basic.lean. Lines not checked. A Laplace-Runge-Lenz file also exists in the same directory.
- Quantum information, separate: Lean-QuantumInfo, now part of PhysLib, holds finite-dimensional quantum information, density matrices, channels, and entropy. It is a related floor, not the QM floor in this run.

## PhysLean, absent

- A general QM floor: no abstract state, observable, Born rule, and unitary evolution API independent of the 1D and d-dimensional examples was found.
- Stone theorem and unitary evolution groups: no file was found in the sources checked.
- Hydrogen spectrum proof: not present. Joseph Tooby-Smith wrote on PhysLean Zulip, Feb 18, 2025, that writing the hydrogen solution and proving uniqueness was not yet possible with what Mathlib held then.
- General spin and qubit floor in the QM directory: no file was found in the sources checked. Finite-dimensional QM lives in QuantumInfo instead.

## What this run builds

- An abstract finite-dimensional QM floor in standalone Lean core, with a scalar field, an inner product, Hermitian observables, unitary evolution, and Born probabilities.
- It does not duplicate the PhysLean 1D oscillator or hydrogen files. It builds the missing general layer under them.
- Mathlib integration, infinite-dimensional spectral theory, and unbounded operators stay open. See GAP-v03.md.
