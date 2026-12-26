import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank

/-!
# ExteriorBosonizationTensorCategories: target signatures

This file contains suggested forms, never an exhaustive checklist; README.md
is definitive. These are actual exterior algebras, linear endomorphisms and
tensor-algebra elements. `E.finrank` and `E.monodromy_central_iff` are headline targets on the
actual presented algebra; admitted statements are specifications, not proofs.
The full R-matrix classification needs the Hopf structure on E(n) and the
R-matrix carrier of HopfBraidingAndDoubles. Categorical pseudosymmetry needs
that structure and the representation-braiding comparison; these carriers
are not in the pinned libraries. They remain targets of README 0.3 and 3.2–3.3.
-/

open scoped TensorProduct

namespace TauCetiRoadmap.ExteriorBosonizationTensorCategories

noncomputable section

universe u v w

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

/-- The actual tensor parity, roadmap 1.2. -/
def tensorParity (a : SignedExteriorAction k n V) (b : SignedExteriorAction k n W) :
    Module.End k (V ⊗[k] W) := TensorProduct.map a.parity b.parity

/-- Δx_i = 1⊗x_i + x_i⊗c; roadmap 1.2, [CC] §1.2. -/
def tensorOdd (a : SignedExteriorAction k n V) (b : SignedExteriorAction k n W)
    (i : Fin n) : Module.End k (V ⊗[k] W) :=
  TensorProduct.map LinearMap.id (b.odd i) + TensorProduct.map (a.odd i) b.parity

/-- The tensor generator actions satisfy all exterior sign relations; roadmap 1.2. -/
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

/-- [PSV] (3.8); order c*x_j is fixed. -/
def elementaryTwist (c : H) (x : Fin n → H) (i j : Fin n) (a : k) : H ⊗[k] H :=
  1 + a • (x i ⊗ₜ[k] (c * x j))

/-- [PSV] (3.9); lexicographic product does not assume a commutative algebra. -/
def twist (c : H) (x : Fin n → H) (A : Matrix (Fin n) (Fin n) k) : H ⊗[k] H :=
  ((List.finRange n).flatMap fun i =>
    (List.finRange n).map fun j => elementaryTwist c x i j (A i j)).prod

/-- The triangular degree-zero R-matrix, roadmap 3.2. -/
noncomputable def signR (c : H) : H ⊗[k] H :=
  (2 : k)⁻¹ • ((1 : H) ⊗ₜ[k] (1 : H) + c ⊗ₜ[k] (1 : H) +
    (1 : H) ⊗ₜ[k] c - c ⊗ₜ[k] c)

/-- R_A = R_0 T_A, [PSV] (3.11), roadmap 3.2. -/
noncomputable def rMatrix (c : H) (x : Fin n → H)
    (A : Matrix (Fin n) (Fin n) k) : H ⊗[k] H := signR c * twist c x A

/-- The ordinary tensor flip, not an inverse or a new braiding. -/
def flipTensor (z : H ⊗[k] H) : H ⊗[k] H := TensorProduct.comm k H H z

/-- T_A T_B = T_(A+B), [PSV] (3.9); roadmap 3.1. -/
theorem twist_mul (c : H) (x : Fin n → H) (h : ExteriorSignRelations c x)
    (A B : Matrix (Fin n) (Fin n) k) :
    twist c x A * twist c x B = twist c x (A + B) := by
  sorry

/-- (R_A)₂₁ R_B = T_(B−Aᵀ), [PSV] (3.12); roadmap 3.2. -/
theorem flipped_rMatrix_mul (h2 : (2 : k) ≠ 0) (c : H) (x : Fin n → H)
    (h : ExteriorSignRelations c x) (A B : Matrix (Fin n) (Fin n) k) :
    flipTensor (rMatrix c x A) * rMatrix c x B = twist c x (B - A.transpose) := by
  sorry

/-- The B = A corollary of `flipped_rMatrix_mul`; roadmap 3.4. -/
theorem monodromy (h2 : (2 : k) ≠ 0) (c : H) (x : Fin n → H)
    (h : ExteriorSignRelations c x) (A : Matrix (Fin n) (Fin n) k) :
    flipTensor (rMatrix c x A) * rMatrix c x A = twist c x (A - A.transpose) := by
  exact flipped_rMatrix_mul h2 c x h A A

end TensorAlgebra

section PresentedAlgebra

/-- The four generating relations of the presented E(n) algebra; roadmap 0.2. -/
inductive ERel (k : Type u) [Field k] (n : ℕ) :
    FreeAlgebra k (Option (Fin n)) → FreeAlgebra k (Option (Fin n)) → Prop
  | c_sq : ERel k n
      (FreeAlgebra.ι k none * FreeAlgebra.ι k none) 1
  | x_sq (i : Fin n) : ERel k n
      (FreeAlgebra.ι k (some i) * FreeAlgebra.ι k (some i)) 0
  | c_x (i : Fin n) : ERel k n
      (FreeAlgebra.ι k none * FreeAlgebra.ι k (some i))
      (-(FreeAlgebra.ι k (some i) * FreeAlgebra.ι k none))
  | x_x (i j : Fin n) : ERel k n
      (FreeAlgebra.ι k (some i) * FreeAlgebra.ι k (some j))
      (-(FreeAlgebra.ι k (some j) * FreeAlgebra.ι k (some i)))

/-- The native ring quotient by the exterior sign relations; roadmap 0.2. -/
abbrev E (k : Type u) [Field k] (n : ℕ) := RingQuot (ERel k n)

/-- The involution generator in the presented E(n) algebra; roadmap 0.2. -/
def E.c (k : Type u) [Field k] (n : ℕ) : E k n :=
  RingQuot.mkAlgHom k (ERel k n) (FreeAlgebra.ι k none)

/-- The exterior generators in the presented E(n) algebra; roadmap 0.2. -/
def E.x (k : Type u) [Field k] (n : ℕ) (i : Fin n) : E k n :=
  RingQuot.mkAlgHom k (ERel k n) (FreeAlgebra.ι k (some i))

/-- The dimension of the actual presented algebra, including rank zero; roadmap 0.2. -/
theorem E.finrank (k : Type u) [Field k] (n : ℕ) :
    Module.finrank k (E k n) = 2 ^ (n + 1) := by
  sorry

/-- Central monodromy on the actual E(n) tensor algebra, [PSV] Proposition 3.15; roadmap 3.4. -/
theorem E.monodromy_central_iff (k : Type u) [Field k] (n : ℕ)
    (h2 : (2 : k) ≠ 0) (A : Matrix (Fin n) (Fin n) k) :
    flipTensor (rMatrix (E.c k n) (E.x k n) A) *
      rMatrix (E.c k n) (E.x k n) A ∈ Subalgebra.center k (E k n ⊗[k] E k n) ↔
      A.transpose = A := by
  sorry

end PresentedAlgebra

end

end TauCetiRoadmap.ExteriorBosonizationTensorCategories
