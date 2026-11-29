import Init

/-!
# lean-quantum-mechanics, pilot floor

This file is Tier 1. It proves real theorems in an abstract
finite-dimensional model. It does not touch the bottleneck.
The bottleneck is unbounded operators on L2 and
infinite-dimensional spectral theory. That work stays open.

Convention, locked here: the inner product is conjugate-linear
in the first argument and linear in the second argument.
`pair (scale a x) y = conj a * pair x y`.
`pair x (scale a y) = a * pair x y`.

This file does not prove Kerr stability. It does not prove
the Yang-Mills mass gap. It does not prove the hydrogen spectrum.
It does not claim a Mathlib Hilbert space result.
It uses standalone Lean core only, no Mathlib import.
Mathlib integration is queued in GAP.md.

Downstream failing example, from Stage 1: a researcher wants
`#check @SchrodingerOperator` in Mathlib. Lean has no such
identifier in Mathlib today. This file does not add it to
Mathlib. It builds the abstract layer that a Mathlib layer
would need to state it.
-/

namespace LeanQM

universe u

/-- Abstract scalars: a field with conjugation and an order. -/
structure Scalars (R : Type u) where
  zero : R
  one : R
  add : R → R → R
  mul : R → R → R
  conj : R → R
  le : R → R → Prop
  add_comm : ∀ a b, add a b = add b a
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  zero_add : ∀ a, add zero a = a
  add_zero : ∀ a, add a zero = a
  mul_comm : ∀ a b, mul a b = mul b a
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  mul_zero : ∀ a, mul a zero = zero
  zero_mul : ∀ a, mul zero a = zero
  mul_add : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  add_mul : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)
  conj_conj : ∀ a, conj (conj a) = a
  conj_add : ∀ a b, conj (add a b) = add (conj a) (conj b)
  conj_mul : ∀ a b, conj (mul a b) = mul (conj a) (conj b)
  conj_zero : conj zero = zero
  conj_one : conj one = one
  le_refl : ∀ a, le a a
  le_trans : ∀ a b c, le a b → le b c → le a c
  conj_mul_self_nonneg : ∀ a, le zero (mul (conj a) a)
  conj_mul_self_eq_zero : ∀ a, mul (conj a) a = zero → a = zero

/-- Abstract vector operations over the scalars. -/
structure Vops (R V : Type u) (s : Scalars R) where
  zero : V
  add : V → V → V
  scale : R → V → V
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  zero_add : ∀ x, add zero x = x
  add_zero : ∀ x, add x zero = x
  scale_add : ∀ a x y, scale a (add x y) = add (scale a x) (scale a y)
  scale_mul : ∀ a b x, scale (s.mul a b) x = scale a (scale b x)
  scale_one : ∀ x, scale s.one x = x
  scale_zero : ∀ a, scale a zero = zero

/-- A sesquilinear form, conjugate-linear in the first argument. -/
structure Form {R V : Type u} (s : Scalars R) (v : Vops R V s) where
  pair : V → V → R
  conj_pair : ∀ x y, s.conj (pair x y) = pair y x
  addL : ∀ x y z, pair (v.add x y) z = s.add (pair x z) (pair y z)
  addR : ∀ x y z, pair x (v.add y z) = s.add (pair x y) (pair x z)
  scaleL : ∀ a x y, pair (v.scale a x) y = s.mul (s.conj a) (pair x y)
  scaleR : ∀ a x y, pair x (v.scale a y) = s.mul a (pair x y)

/-- An inner product: a form with positivity and definiteness. -/
structure Inner {R V : Type u} (s : Scalars R) (v : Vops R V s)
    extends Form s v where
  nonneg : ∀ x, s.le s.zero (pair x x)
  definite : ∀ x, pair x x = s.zero → x = v.zero

/-- The squared norm of a state. -/
def normSq {R V : Type u} {s : Scalars R} {v : Vops R V s}
    (f : Inner s v) (x : V) : R :=
  f.pair x x

/-- The Born probability: the squared modulus of an amplitude. -/
def prob {R V : Type u} {s : Scalars R} {v : Vops R V s}
    (f : Inner s v) (x y : V) : R :=
  s.mul (s.conj (f.pair x y)) (f.pair x y)

/-- A Hermitian observable: linear and symmetric. -/
structure Hermitian {R V : Type u} {s : Scalars R} {v : Vops R V s}
    (f : Form s v) (H : V → V) where
  add : ∀ x y, H (v.add x y) = v.add (H x) (H y)
  scale : ∀ a x, H (v.scale a x) = v.scale a (H x)
  symm : ∀ x y, f.pair (H x) y = f.pair x (H y)

/-- A unitary operator: it preserves the inner product. -/
structure Unitary {R V : Type u} {s : Scalars R} {v : Vops R V s}
    (f : Form s v) (U : V → V) where
  preserve : ∀ x y, f.pair (U x) (U y) = f.pair x y

section Theorems

variable {R V : Type u} {s : Scalars R} {v : Vops R V s} {f : Form s v}

/-- A Born probability is never negative. -/
theorem prob_nonneg (g : Inner s v) (x y : V) :
    s.le s.zero (prob g x y) :=
  s.conj_mul_self_nonneg _

/-- A unitary operator preserves the squared norm. -/
theorem unitary_preserves_normSq {U : V → V} (hU : Unitary f U) (x : V) :
    f.pair (U x) (U x) = f.pair x x :=
  hU.preserve x x

/-- The expectation of a Hermitian observable is conjugation-invariant. -/
theorem expectation_conj {H : V → V} (hH : Hermitian f H) (x : V) :
    s.conj (f.pair x (H x)) = f.pair x (H x) := by
  rw [f.conj_pair, hH.symm]

/-- An eigenvalue is conjugation-invariant in the weighted sense. -/
theorem eigenvalue_weighted_conj {H : V → V} (hH : Hermitian f H)
    {lam : R} {x : V} (hx : H x = v.scale lam x) :
    s.mul (s.conj lam) (f.pair x x) = s.mul lam (f.pair x x) := by
  have h1 : f.pair (H x) x = f.pair x (H x) := hH.symm x x
  rw [hx, f.scaleL, f.scaleR] at h1
  exact h1

/-- Eigenvectors for distinct eigenvalues are orthogonal in the weighted sense. -/
theorem eigen_orthogonal_weighted {H : V → V} (hH : Hermitian f H)
    {lam mu : R} {x y : V} (hx : H x = v.scale lam x)
    (hy : H y = v.scale mu y) :
    s.mul (s.conj lam) (f.pair x y) = s.mul mu (f.pair x y) := by
  have h1 : f.pair (H x) y = f.pair x (H y) := hH.symm x y
  rw [hx, hy, f.scaleL, f.scaleR] at h1
  exact h1

end Theorems

/-- Discrete unitary evolution: apply U once per step. -/
def evolve {V : Type u} (U : V → V) (x : V) : Nat → V
  | 0 => x
  | n + 1 => U (evolve U x n)

/-- Unitary evolution preserves the squared norm at every step. -/
theorem evolve_normSq {R V : Type u} {s : Scalars R} {v : Vops R V s}
    {f : Form s v} {U : V → V} (hU : Unitary f U) (x : V) (n : Nat) :
    f.pair (evolve U x n) (evolve U x n) = f.pair x x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show f.pair (U (evolve U x n)) (U (evolve U x n)) = f.pair x x
    rw [hU.preserve]
    exact ih

section OneDim

variable {R : Type u} (s : Scalars R)

/-- The one-dimensional model: states are scalars, the pair is conj a * b. -/
def oneDimVops : Vops R R s where
  zero := s.zero
  add := s.add
  scale := s.mul
  add_comm := s.add_comm
  add_assoc := s.add_assoc
  zero_add := s.zero_add
  add_zero := s.add_zero
  scale_add := fun a x y => s.mul_add a x y
  scale_mul := fun a b x => s.mul_assoc a b x
  scale_one := fun x => s.one_mul x
  scale_zero := fun a => s.mul_zero a

def oneDimForm : Form s (oneDimVops s) where
  pair := fun a b => s.mul (s.conj a) b
  conj_pair := fun a b =>
    (s.conj_mul (s.conj a) b).trans
      ((congrArg (fun t => s.mul t (s.conj b)) (s.conj_conj a)).trans
        (s.mul_comm a (s.conj b)))
  addL := fun x y z =>
    (congrArg (fun t => s.mul t z) (s.conj_add x y)).trans
      (s.add_mul (s.conj x) (s.conj y) z)
  addR := fun x y z => s.mul_add (s.conj x) y z
  scaleL := fun a x y =>
    (congrArg (fun t => s.mul t y) (s.conj_mul a x)).trans
      (s.mul_assoc (s.conj a) (s.conj x) y)
  scaleR := fun a x y =>
    ((s.mul_assoc (s.conj x) a y).symm.trans
      (congrArg (fun t => s.mul t y) (s.mul_comm (s.conj x) a))).trans
      (s.mul_assoc a (s.conj x) y)

def oneDimInner : Inner s (oneDimVops s) where
  toForm := oneDimForm s
  nonneg := fun x => s.conj_mul_self_nonneg x
  definite := fun x hx => s.conj_mul_self_eq_zero x hx

/-- Compiled example: the one-dimensional norm is non-negative. -/
example (x : R) : s.le s.zero ((oneDimInner s).pair x x) :=
  (oneDimInner s).nonneg x

/-- Compiled example: a one-dimensional Born probability is non-negative. -/
example (x y : R) : s.le s.zero (prob (oneDimInner s) x y) :=
  prob_nonneg (oneDimInner s) x y

end OneDim

#print axioms prob_nonneg
#print axioms unitary_preserves_normSq
#print axioms expectation_conj
#print axioms eigenvalue_weighted_conj
#print axioms eigen_orthogonal_weighted
#print axioms evolve_normSq

end LeanQM
