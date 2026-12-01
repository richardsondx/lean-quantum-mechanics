# lean-quantum-mechanics

[![Lean](https://github.com/richardsondx/lean-quantum-mechanics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-quantum-mechanics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.23.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.23.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Finite-dimensional quantum mechanics in standalone Lean core, with no Mathlib import. It builds a scalar field with conjugation and a sesquilinear inner product. It adds Hermitian observables, unitary operators, discrete unitary evolution, and Born probabilities. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It uses standalone Lean core, with no Mathlib import. It builds on no floor repo. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. |

## Status

Pilot done. Tier 1, 28 Nov 2026, judge verdict v02.

## What Lean has checked

Six theorems, all with no axioms:

- `prob_nonneg` in [lean/QuantumMechanics.lean](lean/QuantumMechanics.lean): Born probabilities are non-negative. Axioms: none.
- `unitary_preserves_normSq` in [lean/QuantumMechanics.lean](lean/QuantumMechanics.lean): unitary evolution preserves the norm squared. Axioms: none.
- `expectation_conj` in [lean/QuantumMechanics.lean](lean/QuantumMechanics.lean): expectation values are self-conjugate. Axioms: none.
- `eigenvalue_weighted_conj` in [lean/QuantumMechanics.lean](lean/QuantumMechanics.lean): eigenvalues are self-conjugate. Axioms: none.
- `eigen_orthogonal_weighted` in [lean/QuantumMechanics.lean](lean/QuantumMechanics.lean): eigenvectors for distinct eigenvalues are orthogonal. Axioms: none.
- `evolve_normSq` in [lean/QuantumMechanics.lean](lean/QuantumMechanics.lean): discrete evolution preserves the norm squared. Axioms: none.

Lean exits 0, no sorry, no admit. Every theorem depends on no axioms.

## What this project covers

- A scalar field with conjugation.
- A sesquilinear inner product.
- Hermitian observables.
- Unitary operators.
- Discrete unitary evolution.
- Born probabilities.

## What this project does not claim

- It does not touch the bottleneck: unbounded operators on L2, and infinite-dimensional spectral theory.
- It does not prove the hydrogen spectrum.
- It does not prove Born rule normalization. It does not prove that probabilities sum to one.
- It does not add a Schrodinger operator, a Born rule, or a unitary evolution API to Mathlib.
- It does not claim any open problem as proved.

Those items stay open. See [GAP-v03.md](GAP-v03.md).

## Next work

- Mathlib integration on Hilbert space.
- Infinite-dimensional spectral theory.
- Unbounded operators and the Stone theorem.
- Hydrogen spectrum.
- Spin and qubit floor.
- Born rule normalization.

Each item needs its own approval and its own run.

## How to build and check it

Baseline: Lean 4.23.0, standalone Lean core, no Mathlib import.

```bash
cd lean
lean QuantumMechanics.lean
```

Exit 0, no sorry. The check log is in the run report. The run report is [final-report.md](final-report.md). The audit is in [audit-v03.md](audit-v03.md). The judge verdict is [judge-verdict-v02.md](judge-verdict-v02.md).

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## How it relates to the other projects

This project is a Tier 1 pilot. It builds on no floor repo. It uses standalone Lean core, with no Mathlib import. The hub index is [physics-in-lean](https://github.com/richardsondx/physics-in-lean).

## Prior work

Mathlib has finite-dimensional spectral theory. It has no QM physics API. Compact and bounded spectral theory is a TODO in Mathlib. PhysLean has a 1D harmonic oscillator, with eigenvalues and completeness proved. PhysLean has hydrogen and position, momentum, and angular momentum operators. It has no general QM floor. This repo builds the missing general layer under those examples. Full detail is in [audit-v03.md](audit-v03.md).

## References

Full detail sits in [GAP-v03.md](GAP-v03.md) and [audit-v03.md](audit-v03.md).

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-quantum-mechanics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-quantum-mechanics: Quantum Mechanics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-quantum-mechanics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
