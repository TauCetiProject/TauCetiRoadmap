import Mathlib

/-!
# The von Neumann expanding economy: target signatures

**This file is not the roadmap, and it is not exhaustive.** The definitive document is
`README.md`. The `sorry` proofs are targets, not completed results.

The headlines are the existence of the technological and economic expansion factors (2.1, 2.2)
and of economic solutions at both of them (3.1), the bound on the number of economic expansion
factors (3.2), the uniqueness theorems for irreducible technologies and for technologies with
`A + B > 0` (3.3, 3.4), and the closed Leontief model (4.1).

Suppliers: Tau Ceti `TauCeti.exists_nonneg_sum_smul_eq_zero_and_forall_coeff_add_dual_pos`,
`Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.spectralRadius_eq_of_mulVec_eq_smul`,
`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`;
Mathlib `Matrix.IsIrreducible`, `Matrix.IsIrreducible.transpose`,
`Matrix.spectralRadius_transpose`, `Convexity.StdSimplex`; the roadmap
RegretMinimizationAndEquilibria (its definition `simplex`, copied below, and its minimax
theorem for matrix games).
-/

noncomputable section

open Matrix

namespace TauCetiRoadmap.VonNeumannExpandingEconomy

/-! ## Layer 1: strict complementarity -/

section StrictComplementarity

variable {ι κ K : Type*} [Fintype ι] [Fintype κ] [Field K] [LinearOrder K]
  [IsStrictOrderedRing K]

/-- 1.1 Strict complementarity for a matrix: there are nonnegative `x` and `p` with
`x M ≥ 0` and `M p ≤ 0` such that every row index has `x i > 0` or `(M p) i < 0`, and every
column index has `p j > 0` or `(x M) j > 0`. -/
theorem exists_strictly_complementary (M : Matrix ι κ K) :
    ∃ (x : ι → K) (p : κ → K), 0 ≤ x ∧ 0 ≤ p ∧ 0 ≤ x ᵥ* M ∧ M *ᵥ p ≤ 0 ∧
      (∀ i, 0 < x i - (M *ᵥ p) i) ∧ ∀ j, 0 < p j + (x ᵥ* M) j :=
  sorry

end StrictComplementarity

/-! ## Layer 2: expansion factors -/

section ExpansionFactors

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- 2.1 The growth factors of the technology `(A, B)`: the `α` for which some nonzero
nonnegative intensity vector `x` satisfies `α (x A) ≤ x B` entrywise. -/
def growthFactors (A B : Matrix ι κ ℝ) : Set ℝ :=
  {α | ∃ x : ι → ℝ, 0 ≤ x ∧ x ≠ 0 ∧ α • (x ᵥ* A) ≤ x ᵥ* B}

/-- 2.2 The interest factors of the technology `(A, B)`: the `β` for which some nonzero
nonnegative price vector `p` satisfies `B p ≤ β (A p)` entrywise. -/
def interestFactors (A B : Matrix ι κ ℝ) : Set ℝ :=
  {β | ∃ p : κ → ℝ, 0 ≤ p ∧ p ≠ 0 ∧ B *ᵥ p ≤ β • (A *ᵥ p)}

/-- 2.1 The technological expansion factor exists and is positive: under the conditions of
Kemeny, Morgenstern and Thompson the growth factors have a greatest element, and it is
positive. -/
theorem exists_isGreatest_growthFactors [Nonempty ι] {A B : Matrix ι κ ℝ}
    (hA0 : ∀ i j, 0 ≤ A i j) (hB0 : ∀ i j, 0 ≤ B i j)
    (hA : ∀ i, ∃ j, 0 < A i j) (hB : ∀ j, ∃ i, 0 < B i j) :
    ∃ α₀ : ℝ, 0 < α₀ ∧ IsGreatest (growthFactors A B) α₀ :=
  sorry

/-- 2.2 The economic expansion factor exists and is positive: under the conditions of
Kemeny, Morgenstern and Thompson the interest factors have a least element, and it is
positive. -/
theorem exists_isLeast_interestFactors [Nonempty ι] {A B : Matrix ι κ ℝ}
    (hA0 : ∀ i j, 0 ≤ A i j) (hB0 : ∀ i j, 0 ≤ B i j)
    (hA : ∀ i, ∃ j, 0 < A i j) (hB : ∀ j, ∃ i, 0 < B i j) :
    ∃ β₀ : ℝ, 0 < β₀ ∧ IsLeast (interestFactors A B) β₀ :=
  sorry

/-- 2.3 The economic expansion factor is at most the technological one, and the factors that
are both growth and interest factors form the interval between them. -/
theorem le_and_mem_growthFactors_inter_interestFactors_iff {A B : Matrix ι κ ℝ}
    (hA0 : ∀ i j, 0 ≤ A i j) {α₀ β₀ : ℝ} (hα : IsGreatest (growthFactors A B) α₀)
    (hβ : IsLeast (interestFactors A B) β₀) :
    β₀ ≤ α₀ ∧ ∀ γ : ℝ, γ ∈ growthFactors A B ∩ interestFactors A B ↔ γ ∈ Set.Icc β₀ α₀ :=
  sorry

/-- 2.4 The probability simplex on a finite type, as a set of weight vectors: the weights of
Mathlib's `Convexity.StdSimplex`. (Copied verbatim from RegretMinimizationAndEquilibria,
Conventions.) -/
def simplex (ι : Type*) : Set (ι → ℝ) :=
  Set.range fun p : Convexity.StdSimplex ℝ ι ↦ ⇑p.weights

/-- 2.4 The value of the matrix game with payoff `x ⬝ᵥ (M *ᵥ y)` to the maximizing row
player, as the supremum over row strategies of the infimum over column strategies. -/
def gameValue (M : Matrix ι κ ℝ) : ℝ :=
  ⨆ x : simplex ι, ⨅ y : simplex κ, (x : ι → ℝ) ⬝ᵥ (M *ᵥ (y : κ → ℝ))

/-- 2.4 The game form of the expansion factors (Kemeny, Morgenstern and Thompson): `γ` is a
growth factor exactly when the game `B − γ A` has nonnegative value, and an interest factor
exactly when it has nonpositive value. -/
theorem gameValue_nonneg_iff_and_nonpos_iff [Nonempty ι] [Nonempty κ] (A B : Matrix ι κ ℝ)
    (γ : ℝ) :
    (0 ≤ gameValue (B - γ • A) ↔ γ ∈ growthFactors A B) ∧
      (gameValue (B - γ • A) ≤ 0 ↔ γ ∈ interestFactors A B) :=
  sorry

end ExpansionFactors

/-! ## Layer 3: economic solutions -/

section EconomicSolutions

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- 3.1 An economic solution of the technology `(A, B)` at the factor `γ`: nonnegative
intensities `x` and prices `p` with `γ (x A) ≤ x B`, `B p ≤ γ (A p)` and `x B p > 0`. -/
def IsEconomicSolution (A B : Matrix ι κ ℝ) (γ : ℝ) (x : ι → ℝ) (p : κ → ℝ) : Prop :=
  0 ≤ x ∧ 0 ≤ p ∧ γ • (x ᵥ* A) ≤ x ᵥ* B ∧ B *ᵥ p ≤ γ • (A *ᵥ p) ∧ 0 < x ⬝ᵥ (B *ᵥ p)

/-- 3.1 The economic expansion factors: the `γ` at which an economic solution exists. -/
def economicFactors (A B : Matrix ι κ ℝ) : Set ℝ :=
  {γ | ∃ (x : ι → ℝ) (p : κ → ℝ), IsEconomicSolution A B γ x p}

/-- 3.1 Existence of economic solutions (Kemeny, Morgenstern and Thompson): the technological
and the economic expansion factors are economic expansion factors, and every economic
expansion factor lies between them. -/
theorem mem_economicFactors_of_isGreatest_of_isLeast {A B : Matrix ι κ ℝ}
    (hA0 : ∀ i j, 0 ≤ A i j) (hB0 : ∀ i j, 0 ≤ B i j) (hB : ∀ j, ∃ i, 0 < B i j) {α₀ β₀ : ℝ}
    (hα : IsGreatest (growthFactors A B) α₀) (hβ : IsLeast (interestFactors A B) β₀) :
    α₀ ∈ economicFactors A B ∧ β₀ ∈ economicFactors A B ∧
      economicFactors A B ⊆ Set.Icc β₀ α₀ :=
  sorry

/-- 3.2 There are finitely many economic expansion factors, at most the smaller of the
number of processes and the number of goods. -/
theorem economicFactors_finite_and_ncard_le {A B : Matrix ι κ ℝ}
    (hA0 : ∀ i j, 0 ≤ A i j) (hB0 : ∀ i j, 0 ≤ B i j) :
    (economicFactors A B).Finite ∧
      (economicFactors A B).ncard ≤ min (Fintype.card ι) (Fintype.card κ) :=
  sorry

/-- 3.3 A set `S` of goods is independent for `(A, B)` if some set `T` of processes uses no
good outside `S` and produces every good of `S`; the technology is irreducible if no nonempty
proper set of goods is independent. -/
def IsIrreducibleTechnology (A B : Matrix ι κ ℝ) : Prop :=
  ∀ S : Set κ, S.Nonempty → S ≠ Set.univ →
    ¬ ∃ T : Set ι, (∀ i ∈ T, ∀ j ∉ S, A i j = 0) ∧ ∀ j ∈ S, ∃ i ∈ T, 0 < B i j

/-- 3.3 For an irreducible technology the technological and the economic expansion factors
coincide, and this common value is the only economic expansion factor. -/
theorem economicFactors_eq_singleton_of_isIrreducibleTechnology
    {A B : Matrix ι κ ℝ} (hA0 : ∀ i j, 0 ≤ A i j) (hB0 : ∀ i j, 0 ≤ B i j)
    (hB : ∀ j, ∃ i, 0 < B i j) (hirr : IsIrreducibleTechnology A B) {α₀ β₀ : ℝ}
    (hα : IsGreatest (growthFactors A B) α₀) (hβ : IsLeast (interestFactors A B) β₀) :
    β₀ = α₀ ∧ economicFactors A B = {α₀} :=
  sorry

/-- 3.4 Von Neumann's uniqueness theorem: if every entry of `A + B` is positive, the
technological and the economic expansion factors coincide, and this common value is the only
economic expansion factor. -/
theorem economicFactors_eq_singleton_of_add_pos {A B : Matrix ι κ ℝ}
    (hA0 : ∀ i j, 0 ≤ A i j) (hB0 : ∀ i j, 0 ≤ B i j) (hB : ∀ j, ∃ i, 0 < B i j)
    (hpos : ∀ i j, 0 < A i j + B i j) {α₀ β₀ : ℝ}
    (hα : IsGreatest (growthFactors A B) α₀) (hβ : IsLeast (interestFactors A B) β₀) :
    β₀ = α₀ ∧ economicFactors A B = {α₀} :=
  sorry

end EconomicSolutions

/-! ## Layer 4: the closed Leontief model -/

section Leontief

variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

/-- 4.1 The closed Leontief model `(A, 1)` with an irreducible input matrix `A` of Perron
root `r`: the technological and the economic expansion factors both equal `r⁻¹`, and `r⁻¹` is
the only economic expansion factor. -/
theorem growthFactors_one_isGreatest_inv_of_isIrreducible {A : Matrix ι ι ℝ}
    (hA : A.IsIrreducible) {r : ℝ}
    (hr : spectralRadius ℂ (A.map (↑) : Matrix ι ι ℂ) = ENNReal.ofReal r) :
    IsGreatest (growthFactors A 1) r⁻¹ ∧ IsLeast (interestFactors A 1) r⁻¹ ∧
      economicFactors A 1 = {r⁻¹} :=
  sorry

end Leontief

end TauCetiRoadmap.VonNeumannExpandingEconomy
