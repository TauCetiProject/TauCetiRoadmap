module

public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.NumberTheory.NumberField.House

/-!
# RestrictionSpacesOfStations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, with the few definitions they need.

Stated here is the headline on sizes and prices (README §§1.1, 1.2 and 1.20): for matrices over a
number field, the row height is subadditive on products and satisfies a sum law with the constant
1; a finite nonempty family of matrices has a common clearing denominator at every level above
its common price; and common prices are subadditive on termwise products. A matrix over `K` is a
Mathlib `Matrix m n K` on finite index types, the embeddings `K →+* ℂ` are the set `Arch K` of the
README, and integrality is `IsIntegral ℤ`.

The other three headline theorems are not statable at the pins, because their carriers are in
neither the pinned Mathlib nor the pinned Tau Ceti:
* the free-bar headline (README §2.9: concavity of the depth of a subobject under a rolling action,
  and the criterion for a free bar at one time) lacks length categories at a scale, the residue
  fields `R_G` of scales and rolling actions with times in `R_G`
  (HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, with README §2.8);
* the height inequality for kernels of decks in a good flow (README §§4.14 and 4.15) lacks flows,
  decks with their entropy, packets and good flows (PressureLawsAndTaggedPackets,
  PressureLawsAndTaggedPacketsPartV and SimultaneousArithmeticRealizationPartII);
* the grading on pairs for every weight and for the height of a gauge (README §5.19) lacks length
  categories at a scale with their weights, and reduction data into a hot length category with a
  rolling action (HyperfiniteLengthCategoriesPartIII, with README §5.17).
-/

@[expose] public section

namespace TauCetiRoadmap.RestrictionSpacesOfStations

open NumberField

/-! ## Layer 1: numbers, fields and parameters -/

/-- The row-sum size `N(A)` of a matrix `A` over a number field `K` (README §1.20): the largest,
over the embeddings `σ : K →+* ℂ` and the rows `i`, of the row sums `Σ_j ‖σ (A i j)‖`, and `0` when
there is no row; it is the largest `ℓ^∞` operator norm of the complex matrices `σ(A)`
(Mathlib `Matrix.linfty_opNorm_def`). -/
noncomputable def rowSumSize {K : Type*} [Field K] [NumberField K] {m n : Type*} [Fintype m]
    [Fintype n] (A : Matrix m n K) : NNReal :=
  Finset.univ.sup fun p : (K →+* ℂ) × m => ∑ j, ‖p.1 (A p.2 j)‖₊

/-- The logarithmic house `logHouse x = log max(1, H(x))` of an element of a number field, where
`H(x) = max_σ ‖σ x‖` is Mathlib's house (README §1.1). -/
noncomputable def logHouse {K : Type*} [Field K] [NumberField K] (x : K) : ℝ :=
  Real.log (max 1 (house x))

/-- The row height `rowHt A = log max(1, N(A))` of a matrix over a number field, `N` the row-sum
size (README §1.1). -/
noncomputable def rowHt {K : Type*} [Field K] [NumberField K] {m n : Type*} [Fintype m]
    [Fintype n] (A : Matrix m n K) : ℝ :=
  Real.log (max 1 (rowSumSize A : ℝ))

/-- `b` clears `A` at `r` (README §1.2): `b` is a nonzero algebraic integer, the matrix `b • A`
has algebraic-integer entries, and both `logHouse b` and `rowHt (b • A)` are at most `r`. -/
def Clears {K : Type*} [Field K] [NumberField K] {m n : Type*} [Fintype m] [Fintype n]
    (b : K) (A : Matrix m n K) (r : ℝ) : Prop :=
  b ≠ 0 ∧ IsIntegral ℤ b ∧ (∀ i j, IsIntegral ℤ (b * A i j)) ∧ logHouse b ≤ r ∧
    rowHt (b • A) ≤ r

/-- The common price of a family of matrices (README §1.2): the infimum in `ℝ` of the levels `r`
at which one element clears every member of the family. -/
noncomputable def commonPrice {K : Type*} [Field K] [NumberField K] {α m n : Type*} [Fintype m]
    [Fintype n] (A : α → Matrix m n K) : ℝ :=
  sInf {r : ℝ | ∃ b : K, ∀ a, Clears b (A a) r}

/-- The product law of the row height (README §1.1(b)):
`rowHt (A * B) ≤ rowHt A + rowHt B` for matrices over a number field on finite index types. -/
theorem rowHt_mul_le {K : Type*} [Field K] [NumberField K] {l m n : Type*} [Fintype l]
    [Fintype m] [Fintype n] (A : Matrix l m K) (B : Matrix m n K) :
    rowHt (A * B) ≤ rowHt A + rowHt B := by
  sorry

/-- The sum law of the row height (README §1.1(b)), with the additive constant `1`:
`rowHt (A + B) ≤ max (rowHt A) (rowHt B) + 1`. -/
theorem rowHt_add_le {K : Type*} [Field K] [NumberField K] {m n : Type*} [Fintype m]
    [Fintype n] (A B : Matrix m n K) :
    rowHt (A + B) ≤ max (rowHt A) (rowHt B) + 1 := by
  sorry

/-- Common clearing denominators (README §1.2(c)): for a finite nonempty family of matrices over a
number field and every `r` above its common price, one element clears every member of the family
at `r`. In particular such a family has a common clearing denominator. -/
theorem exists_clears_of_commonPrice_lt {K : Type*} [Field K] [NumberField K] {α m n : Type*}
    [Finite α] [Nonempty α] [Fintype m] [Fintype n] (A : α → Matrix m n K) {r : ℝ}
    (hr : commonPrice A < r) : ∃ b : K, ∀ a, Clears b (A a) r := by
  sorry

/-- Subadditivity of common prices on termwise products (README §1.2(c)): for finite nonempty
families `A` and `B` of matrices over a number field,
`commonPrice (A * B) ≤ commonPrice A + commonPrice B`, the product taken termwise. -/
theorem commonPrice_mul_le {K : Type*} [Field K] [NumberField K] {α l m n : Type*} [Finite α]
    [Nonempty α] [Fintype l] [Fintype m] [Fintype n] (A : α → Matrix l m K)
    (B : α → Matrix m n K) :
    commonPrice (fun a => A a * B a) ≤ commonPrice A + commonPrice B := by
  sorry

end TauCetiRoadmap.RestrictionSpacesOfStations
