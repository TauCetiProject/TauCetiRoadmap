import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Data.Matrix.Basic

/-!
# ExteriorBosonizationTensorCategories: target signatures

This file contains suggested forms, never an exhaustive checklist; README.md
is definitive. These are actual exterior algebras, linear endomorphisms and
tensor-algebra elements. The four admitted theorems are meaningful targets,
not completed proofs. E(n)'s crossed-product/Hopf construction and the full
R-matrix classification are specified in README, not replaced by a fake carrier.
-/

open scoped TensorProduct

namespace TauCetiRoadmap.ExteriorBosonizationTensorCategories

noncomputable section

universe u v w

/-- The actual exterior algebra used by roadmap 0.1. -/
abbrev Exterior (k : Type u) [Field k] (n : ℕ) := ExteriorAlgebra k (Fin n → k)

/-- Generator actions from roadmap 1.1, with every algebra relation explicit. -/
structure SignedExteriorAction (k : Type u) [Field k] (n : ℕ)
    (V : Type v) [AddCommGroup V] [Module k V] where
  parity : Module.End k V
  odd : Fin n → Module.End k V
  parity_sq : parity * parity = 1
  odd_sq : ∀ i, odd i * odd i = 0
  parity_odd : ∀ i, parity * odd i = -(odd i * parity)
  odd_odd : ∀ i j, odd i * odd j = -(odd j * odd i)

section Actions

variable {k : Type u} [Field k] {n : ℕ}
variable {V : Type v} [AddCommGroup V] [Module k V]
variable {W : Type w} [AddCommGroup W] [Module k W]

/-- The conversion D_i = X_i P, roadmap 1.1. -/
def superOdd (a : SignedExteriorAction k n V) (i : Fin n) : Module.End k V :=
  a.odd i * a.parity

/-- The actual tensor parity, roadmap 1.2. -/
def tensorParity (a : SignedExteriorAction k n V) (b : SignedExteriorAction k n W) :
    Module.End k (V ⊗[k] W) := TensorProduct.map a.parity b.parity

/-- Δx_i = 1⊗x_i + x_i⊗c; roadmap 1.2, [CC] §1.2. -/
def tensorOdd (a : SignedExteriorAction k n V) (b : SignedExteriorAction k n W)
    (i : Fin n) : Module.End k (V ⊗[k] W) :=
  TensorProduct.map LinearMap.id (b.odd i) + TensorProduct.map (a.odd i) b.parity

theorem tensor_relations (a : SignedExteriorAction k n V)
    (b : SignedExteriorAction k n W) :
    tensorParity a b * tensorParity a b = 1 ∧
    (∀ i, tensorOdd a b i * tensorOdd a b i = 0) ∧
    (∀ i, tensorParity a b * tensorOdd a b i =
      -(tensorOdd a b i * tensorParity a b)) ∧
    (∀ i j, tensorOdd a b i * tensorOdd a b j =
      -(tensorOdd a b j * tensorOdd a b i)) := by
  sorry

end Actions

section TensorAlgebra

variable {k : Type u} [Field k] {H : Type v} [Ring H] [Algebra k H] {n : ℕ}

/-- Proof-only relations on an existing algebra, not a substitute E(n) carrier. -/
structure ExteriorSignRelations (c : H) (x : Fin n → H) : Prop where
  c_sq : c * c = 1
  x_sq : ∀ i, x i * x i = 0
  c_x : ∀ i, c * x i = -(x i * c)
  x_x : ∀ i j, x i * x j = -(x j * x i)

/-- [PSV] Tija; order c*x_j is fixed. -/
def elementaryTwist (c : H) (x : Fin n → H) (i j : Fin n) (a : k) : H ⊗[k] H :=
  1 + a • (x i ⊗ₜ[k] (c * x j))

/-- [PSV] TAprod; lexicographic product does not assume a commutative algebra. -/
def twist (c : H) (x : Fin n → H) (A : Matrix (Fin n) (Fin n) k) : H ⊗[k] H :=
  ((List.finRange n).flatMap fun i =>
    (List.finRange n).map fun j => elementaryTwist c x i j (A i j)).prod

/-- The triangular degree-zero R-matrix, roadmap 3.2. -/
noncomputable def signR (c : H) : H ⊗[k] H :=
  (2 : k)⁻¹ • ((1 : H) ⊗ₜ[k] (1 : H) + c ⊗ₜ[k] (1 : H) +
    (1 : H) ⊗ₜ[k] c - c ⊗ₜ[k] c)

/-- R_A = R_0 T_A, [PSV] RARTA, roadmap 3.2. -/
noncomputable def rMatrix (c : H) (x : Fin n → H)
    (A : Matrix (Fin n) (Fin n) k) : H ⊗[k] H := signR c * twist c x A

/-- The ordinary tensor flip, not an inverse or a new braiding. -/
def flipTensor (z : H ⊗[k] H) : H ⊗[k] H := TensorProduct.comm k H H z

theorem twist_mul (c : H) (x : Fin n → H) (h : ExteriorSignRelations c x)
    (A B : Matrix (Fin n) (Fin n) k) :
    twist c x A * twist c x B = twist c x (A + B) := by
  sorry

theorem flipped_rMatrix_mul (h2 : (2 : k) ≠ 0) (c : H) (x : Fin n → H)
    (h : ExteriorSignRelations c x) (A B : Matrix (Fin n) (Fin n) k) :
    flipTensor (rMatrix c x A) * rMatrix c x B = twist c x (B - A.transpose) := by
  sorry

theorem monodromy (h2 : (2 : k) ≠ 0) (c : H) (x : Fin n → H)
    (h : ExteriorSignRelations c x) (A : Matrix (Fin n) (Fin n) k) :
    flipTensor (rMatrix c x A) * rMatrix c x A = twist c x (A - A.transpose) := by
  sorry

end TensorAlgebra

end

end TauCetiRoadmap.ExteriorBosonizationTensorCategories
