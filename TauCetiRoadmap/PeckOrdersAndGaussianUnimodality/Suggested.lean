import Mathlib

/-!
# Peck orders, the sl₂ method and the unimodality of Gaussian coefficients: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file suggests forms for the
roadmap's main definitions and headline theorems against the pinned Mathlib, with `sorry`; it is
not exhaustive, and the README's remaining targets, API lists and Checks are not restated.
Definitions and instances are complete; `sorry` appears only as the proof of a theorem.

Not stated here: the instances `GradeOrder ℕ (α × β)` (additive grade, 3.4) and
`GradeOrder ℕ (Fin (t + 1))` (3.5), which Mathlib does not have, and hence the product theorem
(3.4) and the chain structure (3.5). Likewise the instance `GradeOrder ℕ (YoungBox m n)` is
target 4.1 (its covering law needs the cover description of 4.1); the statements of 4.3–4.4 below
carry a grading by `|λ|` as a hypothesis instead.

Graded orders use `GradeOrder ℕ`. Operators are elements of `Module.End ℚ (α → ℚ)`, and
commutators are written as ring expressions `U * D - D * U`.

The Gaussian polynomial belongs to the roadmap *Arithmetic statistics, Part IV* (§3.2).
`gaussianPolynomial` below is a local stand-in with the same recursion, for stating targets
only; implementations must use that roadmap's definition.
-/

open Finset

namespace TauCetiRoadmap.PeckOrdersAndGaussianUnimodality

section Graded

variable (α : Type*) [PartialOrder α] [Fintype α] [DecidableEq α] [GradeOrder ℕ α]

/-! ## Layer 1: Peck orders -/

/-- 1.1 `α` is Peck of total rank `R`: rank-symmetric, rank-unimodal and strongly Sperner. -/
def IsPeck (R : ℕ) : Prop :=
  (∀ x : α, grade ℕ x ≤ R) ∧
  (∀ i ≤ R, #{x : α | grade ℕ x = i} = #{x : α | grade ℕ x = R - i}) ∧
  (∀ i j, i ≤ j → j ≤ R / 2 → #{x : α | grade ℕ x = i} ≤ #{x : α | grade ℕ x = j}) ∧
  (∀ k ≤ R + 1, ∀ s : Finset α, (∀ c ⊆ s, IsChain (· ≤ ·) (c : Set α) → #c ≤ k) →
    #s ≤ ∑ j ∈ Icc 1 k, #{x : α | grade ℕ x = (R + 1 - j) / 2})

/-- 1.2 The Sperner property of Peck orders. This is the case `k = 1` of the strongly Sperner
clause of `IsPeck` (an antichain has no chain of two elements); it is kept as a sanity check that
the index `(R + 1 - j) / 2` picks out the middle level. -/
theorem IsPeck.card_le_of_isAntichain {R : ℕ} (h : IsPeck α R) {s : Finset α}
    (hs : IsAntichain (· ≤ ·) (s : Set α)) :
    #s ≤ #{x : α | grade ℕ x = R / 2} := by
  sorry

/-! ## Layer 2: Stanley's criterion -/

/-- The span of level `i`. -/
def levelSpan (i : ℕ) : Submodule ℚ (α → ℚ) :=
  Submodule.span ℚ (Set.range fun x : {x : α // grade ℕ x = i} => (Pi.single (x : α) (1 : ℚ) : α → ℚ))

/-- `U` is order-raising: `U e_x` is supported on the elements covering `x`. -/
def IsOrderRaising (U : Module.End ℚ (α → ℚ)) : Prop :=
  ∀ x y : α, U (Pi.single x (1 : ℚ)) y ≠ 0 → x ⋖ y

/-- `D` is order-lowering: `D e_x` is supported on the elements covered by `x`. -/
def IsOrderLowering (D : Module.End ℚ (α → ℚ)) : Prop :=
  ∀ x y : α, D (Pi.single x (1 : ℚ)) y ≠ 0 → y ⋖ x

/-- 2.2 Stanley's criterion. -/
theorem isPeck_of_bijOn {U : Module.End ℚ (α → ℚ)} (hU : IsOrderRaising α U) {R : ℕ}
    (hR : ∀ x : α, grade ℕ x ≤ R)
    (h : ∀ i ≤ R / 2, Set.BijOn (U ^ (R - 2 * i)) (levelSpan α i : Set (α → ℚ))
      (levelSpan α (R - i) : Set (α → ℚ))) :
    IsPeck α R := by
  sorry

/-! ## Layer 3: Proctor's sl₂ criterion -/

/-- The diagonal operator `e_x ↦ (2 · grade x − R) e_x`. -/
def gradeOp (R : ℕ) : Module.End ℚ (α → ℚ) where
  toFun v x := (2 * (grade ℕ x : ℚ) - R) * v x
  map_add' := by intros; ext; simp [mul_add]
  map_smul' := by intros; ext; simp [mul_left_comm]

/-- A Proctor structure of total rank `R`. -/
def IsProctorStructure (U D : Module.End ℚ (α → ℚ)) (R : ℕ) : Prop :=
  IsOrderRaising α U ∧ IsOrderLowering α D ∧ U * D - D * U = gradeOp α R

/-- 3.1 The sl₂ relations of a Proctor structure. -/
theorem sl2_relations_of_isProctorStructure {U D : Module.End ℚ (α → ℚ)} {R : ℕ}
    (h : IsProctorStructure α U D R) :
    gradeOp α R * U - U * gradeOp α R = 2 • U ∧
    gradeOp α R * D - D * gradeOp α R = -(2 • D) := by
  sorry

/-- 3.3 Proctor's criterion. No bound `grade ℕ x ≤ R` is assumed: a Proctor structure of total
rank `R` forces it (see 3.3 of the README). -/
theorem isPeck_of_isProctorStructure {U D : Module.End ℚ (α → ℚ)} {R : ℕ}
    (h : IsProctorStructure α U D R) :
    IsPeck α R := by
  sorry

end Graded

/-- 3.2 The bijectivity theorem for sl₂: `e^k` maps the `(−k)`-eigenspace of `h` bijectively onto
its `k`-eigenspace. -/
theorem bijOn_pow_eigenspace {M : Type*} [AddCommGroup M] [Module ℚ M] [FiniteDimensional ℚ M]
    {h e f : Module.End ℚ M} (he : h * e - e * h = 2 • e) (hf : h * f - f * h = -(2 • f))
    (hef : e * f - f * e = h) (k : ℕ) :
    Set.BijOn (e ^ k) (Module.End.eigenspace h (-(k : ℚ)) : Set M)
      (Module.End.eigenspace h (k : ℚ) : Set M) := by
  sorry

/-! ## Layer 4: Young's lattice and Sylvester's theorem -/

/-- Local stand-in for the Gaussian polynomial `[n k] ∈ ℕ[t]` of *Arithmetic statistics,
Part IV*, §3.2 (same recursion). -/
noncomputable def gaussianPolynomial : ℕ → ℕ → Polynomial ℕ
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => gaussianPolynomial n k + Polynomial.X ^ (k + 1) * gaussianPolynomial n (k + 1)

/-- Young's lattice `L(m, n)`: partitions with at most `m` parts, each at most `n`, ordered
pointwise (containment of Young diagrams). An `abbrev`, so the subtype order and decidable
equality are inherited. -/
abbrev YoungBox (m n : ℕ) : Type := {l : Fin m → Fin (n + 1) // Antitone l}

namespace YoungBox

variable {m n : ℕ}

noncomputable instance : Fintype (YoungBox m n) := Fintype.ofFinite _

/-- 4.2 The rank numbers of `L(m, n)` are the coefficients of `[m+n m]`. -/
theorem card_level_eq_coeff (j : ℕ) :
    #{l : YoungBox m n | ∑ r, (l.1 r : ℕ) = j} = (gaussianPolynomial (m + n) m).coeff j := by
  sorry

/-- 4.3 `L(m, n)` carries a Proctor structure of total rank `mn` (explicit operators in the
README). The grading of 4.1 is carried as a hypothesis. -/
theorem exists_isProctorStructure [GradeOrder ℕ (YoungBox m n)]
    (hg : ∀ l : YoungBox m n, grade ℕ l = ∑ r, (l.1 r : ℕ)) :
    ∃ U D : Module.End ℚ (YoungBox m n → ℚ), IsProctorStructure (YoungBox m n) U D (m * n) := by
  sorry

/-- 4.4 `L(m, n)` is Peck. The grading of 4.1 is carried as a hypothesis. -/
theorem isPeck [GradeOrder ℕ (YoungBox m n)]
    (hg : ∀ l : YoungBox m n, grade ℕ l = ∑ r, (l.1 r : ℕ)) : IsPeck (YoungBox m n) (m * n) := by
  sorry

end YoungBox

/-- 4.5 Sylvester's theorem: symmetry of the coefficients of `[n k]`. -/
theorem coeff_gaussianPolynomial_symm {n k j : ℕ} (hk : k ≤ n) (hj : j ≤ k * (n - k)) :
    (gaussianPolynomial n k).coeff j = (gaussianPolynomial n k).coeff (k * (n - k) - j) := by
  sorry

/-- 4.5 Sylvester's theorem: unimodality of the coefficients of `[n k]`. -/
theorem coeff_gaussianPolynomial_mono {n k i j : ℕ} (hk : k ≤ n) (hij : i ≤ j)
    (hj : j ≤ k * (n - k) / 2) :
    (gaussianPolynomial n k).coeff i ≤ (gaussianPolynomial n k).coeff j := by
  sorry

end TauCetiRoadmap.PeckOrdersAndGaussianUnimodality
