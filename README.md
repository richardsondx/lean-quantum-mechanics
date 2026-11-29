# lean-quantum-mechanics

Part of **Physics in Lean**, a series of Mathlib libraries for physics. Each library in the series is named `lean-<topic>`. This one is quantum mechanics. The program hub is [physics-in-lean](https://github.com/richardsondx/physics-in-lean) (private).

## Scope, stated plainly

This repo is a **Tier 1 pilot**, not full quantum mechanics.

It builds an abstract finite-dimensional quantum mechanics floor in standalone Lean core, with no Mathlib import: a scalar field with conjugation, a sesquilinear inner product, Hermitian observables, unitary operators, discrete unitary evolution, and Born probabilities.

It proves six theorems, all with no axioms:

- `prob_nonneg`: Born probabilities are non-negative.
- `unitary_preserves_normSq`: unitary evolution preserves the norm squared.
- `expectation_conj`: expectation values are self-conjugate.
- `eigenvalue_weighted_conj`: eigenvalues are self-conjugate.
- `eigen_orthogonal_weighted`: eigenvectors for distinct eigenvalues are orthogonal.
- `evolve_normSq`: discrete evolution preserves the norm squared.

Lean exits 0, no sorry, no admit. Every theorem depends on no axioms.

## What it does not do

- It does not touch the bottleneck: unbounded operators on L2, and infinite-dimensional spectral theory.
- It does not prove the hydrogen spectrum.
- It does not prove Born rule normalization (probabilities summing to one).
- It does not add a Schrodinger operator, a Born rule, or a unitary evolution API to Mathlib.
- It does not claim any open problem as proved.

Those items stay open. See [GAP-v03.md](GAP-v03.md).

## How to check it

Baseline: Lean 4.23.0, standalone Lean core, no Mathlib import.

```bash
cd lean
lean QuantumMechanics.lean
```

Exit 0, no sorry. The check log is in the run report, and the audit is in [audit-v03.md](audit-v03.md).

## What Mathlib and PhysLean already have

Mathlib has finite-dimensional spectral theory, but no QM physics API, and compact and bounded spectral theory is a TODO in Mathlib. PhysLean has a 1D harmonic oscillator (eigenvalues, completeness proved), hydrogen, and position, momentum, and angular momentum operators, but no general QM floor. This repo builds the missing general layer under those examples. Full detail is in [audit-v03.md](audit-v03.md).

## Status

DONE Tier 1, 28 Nov 2026. Judge verdict: [judge-verdict-v02.md](judge-verdict-v02.md). Final report: [final-report.md](final-report.md).

Next QM work, in order: Mathlib integration on Hilbert space, infinite-dimensional spectral theory, unbounded operators and the Stone theorem, hydrogen spectrum, spin and qubit floor, Born rule normalization. Each needs its own approval and its own run.

## License

MIT. See LICENSE.
