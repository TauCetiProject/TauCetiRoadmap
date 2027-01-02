module

public import Mathlib.NumberTheory.NumberField.House

/-!
# Interpolation at retained places, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib and
with `sorry`, the headline theorems of the roadmap that are statable there, with the few definitions
they need.

Stated here is the finiteness that makes a menu finite (README 3.19(a)): for a number field `K`,
finite index types and a real `r`, the families of matrices over `K` whose common clearing price is
below `r` form a finite set (`finite_setOf_commonPrice_lt`). To state it, the file writes out the
sizes and the clearing condition of RestrictionSpacesOfStations §§1.1, 1.2 and 1.20 in that
roadmap's form, because a roadmap's file imports no other roadmap's file: the row-sum size
`rowSumSize`, the logarithmic house `logHouse`, the row height `rowHt`, the clearing condition
`Clears` and the common price `commonPrice`. A matrix over `K` is a Mathlib `Matrix` on finite index
types, the embeddings `K →+* ℂ` are the set `Arch K` of the README, and integrality is
`IsIntegral ℤ`.

The other headline theorems are not statable at the pins, because their carriers are in neither the
pinned Mathlib nor the pinned Tau Ceti:

* the premises (README 2.13: under the world rules and the tag rule, the goal of the obstruction to
  mixing, Hospitality and uniform fees make every soundstage with an internal square root of `−1`
  the snapshot of an internal scenery with the premises of a run) lack internal types, transfer and
  the scales of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII, the dials, stocks,
  theaters, hosts, Hospitality and uniform fees of SimultaneousArithmeticRealization, the goal and
  the veto of ObstructionToMixingPartIII, and the world rules of PressureLawsAndTaggedPackets;
* Retail and the item of least regret (README 3.18), the Retail of the program of codes and the
  choreography of Retail (README 3.19(b)–(c)) lack the SKUs with their stripes, the items and the
  relation Print of SimultaneousArithmeticRealization, and, for the choreography, internal programs;
* the four supplies (README 4.27) lack setups, desks with their entropy and height, tags, Grading,
  Harvest and Packets (PressureLawsAndTaggedPackets), the prism statement
  (PressureLawsAndTaggedPacketsPartIII), the loads, paints and discounts of
  InterpolationAtRetainedPlaces, and the relation Supply of SimultaneousArithmeticRealization;
* the stock at a playhouse (README 5.31, with the stock theorem 5.36), the nil sales (README 5.32)
  and the keys of masks (README 5.34) lack playhouses and adverts, which are internal productions
  read at the scales of HyperfiniteLengthCategoriesPartII, the selection oracle of
  HyperfiniteLengthCategoriesPartV, the berths of RestrictionSpacesOfStationsPartV and the shows of
  SimultaneousArithmeticRealization.

The count of retained places (README 1.2(c)) is the count of embeddings of Mathlib,
`NumberField.Embeddings.card`, taken over a finite set of primes; it is stated in the README only.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.InterpolationAtRetainedPlacesPartII

open NumberField

/-! ## Layer 3: letters, flyers and finite menus -/

/-- The row-sum size `N(A)` of a matrix `A` over a number field `K` (RestrictionSpacesOfStations
§1.20, used in README 3.19(a)): the largest, over the embeddings `σ : K →+* ℂ` and the rows `i`, of
the row sums `Σ_j ‖σ (A i j)‖`, and `0` when there is no row. -/
def rowSumSize {K : Type*} [Field K] [NumberField K] {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m n K) : NNReal :=
  Finset.univ.sup fun p : (K →+* ℂ) × m => ∑ j, ‖p.1 (A p.2 j)‖₊

/-- The logarithmic house `logHouse x = log max(1, H(x))` of an element of a number field, where
`H(x) = max_σ ‖σ x‖` is Mathlib's house (RestrictionSpacesOfStations §1.1; README 3.19(a), and
`house(d)` of README 4.22). -/
def logHouse {K : Type*} [Field K] [NumberField K] (x : K) : ℝ :=
  Real.log (max 1 (house x))

/-- The row height `rowHt A = log max(1, N(A))` of a matrix over a number field, `N` the row-sum
size (RestrictionSpacesOfStations §1.1; README 3.19(a) and 4.22(b)). -/
def rowHt {K : Type*} [Field K] [NumberField K] {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m n K) : ℝ :=
  Real.log (max 1 (rowSumSize A : ℝ))

/-- `b` clears `A` at `r` (RestrictionSpacesOfStations §1.2; README 3.19(a)): `b` is a nonzero
algebraic integer, the matrix `b • A` has algebraic-integer entries, and both `logHouse b` and
`rowHt (b • A)` are at most `r`. -/
def Clears {K : Type*} [Field K] [NumberField K] {m n : Type*} [Fintype m] [Fintype n]
    (b : K) (A : Matrix m n K) (r : ℝ) : Prop :=
  b ≠ 0 ∧ IsIntegral ℤ b ∧ (∀ i j, IsIntegral ℤ (b * A i j)) ∧ logHouse b ≤ r ∧
    rowHt (b • A) ≤ r

/-- The common clearing price `commonPrice(A)` of a family `A` of matrices of one shape over a
number field (RestrictionSpacesOfStations §1.2; README 3.18 and 3.19(a)): the infimum in `ℝ` of the
levels `r` at which one element clears every member of the family. -/
def commonPrice {K : Type*} [Field K] [NumberField K] {α m n : Type*} [Fintype m] [Fintype n]
    (A : α → Matrix m n K) : ℝ :=
  sInf {r : ℝ | ∃ b : K, ∀ a, Clears b (A a) r}

/-- Finite menus (README 3.19(a)): for a number field `K`, finite types `σ`, `ι`, `κ` and a real
`r`, the families `A : σ → Matrix ι κ K` whose common clearing price is below `r` form a finite set.

For `σ` nonempty, one nonzero algebraic integer `b` clears every member at `r`, so `b` and the
entries of every `b • A j` are algebraic integers of `K` all of whose complex conjugates have
absolute value at most `exp r`; these form a finite set (Mathlib
`NumberField.Embeddings.finite_of_norm_le`), and every entry of every `A j` is a quotient of two of
them. Without the clearing condition the set is infinite: over `ℚ`, the `1 × 1` matrices `(2⁻ᵏ)` have
every conjugate of absolute value at most `1`. -/
theorem finite_setOf_commonPrice_lt {K : Type*} [Field K] [NumberField K] {σ ι κ : Type*}
    [Finite σ] [Fintype ι] [Fintype κ] (r : ℝ) :
    {A : σ → Matrix ι κ K | commonPrice A < r}.Finite := by
  sorry

end TauCetiRoadmap.InterpolationAtRetainedPlacesPartII
