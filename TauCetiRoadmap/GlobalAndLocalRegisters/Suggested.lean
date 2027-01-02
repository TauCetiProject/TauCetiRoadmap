module

public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Global and local registers: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the README that are statable at the
pins, with the one definition they need.

Stated here (README 1.1, levels of cardinality): the general form of README 1.1(d), for an
infinite cardinal `κ`, in its clauses for dependent sums (`mk_sigma_le_of_aleph0_le`, which
contains the binary sums and products) and for function types
(`mk_arrow_le_two_power_of_aleph0_le`); the level of cardinality of a type, `HasLevel`, written
with the beth numbers; and the case `κ = ℶ_n` of the two clauses, the form the later layers use:
the closure of a level under dependent sums (`HasLevel.sigma`) and the step from level `n` to
level `n + 1` for function types (`HasLevel.arrow`) of README 1.1(b). The clauses of README
1.1(b) and 1.1(d) for lists, multisets, subtypes, images, preimages and sets of subsets, and the
levels of `ℂ_p` in README 1.1(c), follow in one step from Mathlib's cardinal arithmetic and from
Tau Ceti's bound of a second-countable space by `𝔠`; they are README targets only.

Not statable at the pins:

* *The alphabets* (README 1.1(e)): the identity `#Alphabet_n = ℶ_n` needs the alphabets of
  HyperfiniteLengthCategories §1.1(a), which are not in Mathlib or Tau Ceti; `HasLevel` is
  therefore written with `ℶ_n`, the form that README 1.1(e) shows equal to the family's
  `#α ≤ #Alphabet_n`.
* *The levels of `A_inf`* (README 1.1(c), (f)): the ring of two-sided ghost sequences of
  PressureLawsAndTaggedPackets §1.4 is not at the pins.
* *Existence of price readers* (README 1.4): palettes, extras, tables with Blanket, capped
  heights, the tickets, Holds and the inventory contract of SimultaneousFeasibilityOfPrices
  §§1.1–1.7, the tests of PressureLawsAndTaggedPackets §1.6, and the oracle tickets and worlds of
  HyperfiniteLengthCategoriesPartV §1.1 are absent.
* *Evaluation against good worlds* (README 2.6(d), (e)): it lacks inputs (internal frames,
  scales and their residue fields, HyperfiniteLengthCategories Layer 2 and
  HyperfiniteLengthCategoriesPartII §§1.2, 2.6), bounded internal readers and observers with a
  fullness (HyperfiniteLengthCategoriesPartV §§1.2, 1.4).
* *The register signature* (README 3.8): it lacks internal shapes of moderate volume, legality,
  and knobs, coherence and signatures at a scale (HyperfiniteLengthCategories Layer 4,
  HyperfiniteLengthCategoriesPartIII §1.2).

The delivery class of README 5.15 is a definition over all of these carriers; its construction
belongs to GlobalAndLocalRegistersPartV.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.GlobalAndLocalRegisters

universe u v

/-! ## Layer 1: levels of cardinality and price readers -/

/-- README 1.1(d), dependent sums: let `κ` be an infinite cardinal. If the index type `α` and
every fibre `β a` have at most `κ` elements (after lifting to a common universe), so does the
dependent sum `Σ a, β a`; with two-element and constant index families this gives the sums
`α ⊕ β` and products `α × β`. -/
theorem mk_sigma_le_of_aleph0_le {α : Type u} {β : α → Type v} {κ : Cardinal.{max u v}}
    (hκ : Cardinal.aleph0 ≤ κ) (hα : Cardinal.lift.{v} (Cardinal.mk α) ≤ κ)
    (hβ : ∀ a, Cardinal.lift.{u} (Cardinal.mk (β a)) ≤ κ) :
    Cardinal.mk (Σ a, β a) ≤ κ := by
  sorry

/-- README 1.1(d), function types: let `κ` be an infinite cardinal. If `α` and `β` have at most
`κ` elements (after lifting to a common universe), then `α → β` has at most `2 ^ κ` elements. -/
theorem mk_arrow_le_two_power_of_aleph0_le {α : Type u} {β : Type v} {κ : Cardinal.{max u v}}
    (hκ : Cardinal.aleph0 ≤ κ) (hα : Cardinal.lift.{v} (Cardinal.mk α) ≤ κ)
    (hβ : Cardinal.lift.{u} (Cardinal.mk β) ≤ κ) :
    Cardinal.mk (α → β) ≤ 2 ^ κ := by
  sorry

/-- README 1.1: a type `α` has *level of cardinality* `n` when it has at most `ℶ_n` elements,
`ℶ_0 = ℵ₀` and `ℶ_(n+1) = 2^ℶ_n`. By README 1.1(e) this is the family's condition
`#α ≤ #Alphabet_n` for the iterated power sets `Alphabet_n` of `ℕ` (HyperfiniteLengthCategories
§1.1(a)). Level `0` is countability. OAI26lib, EllipticRank/FQ/ShelfSpace.lean (`Space`). -/
def HasLevel (α : Type u) (n : ℕ) : Prop :=
  Cardinal.mk α ≤ Cardinal.beth n

/-- README 1.1(b): if the index type `α` and every fibre `β a` have level `n`, so does the
dependent sum `Σ a, β a`; with two-element and constant index families this gives the sums
`α ⊕ β` and products `α × β`. This is `mk_sigma_le_of_aleph0_le` at `κ = ℶ_n`.
OAI26lib, EllipticRank/FQ/ShelfSpace.lean (`Space.sigma`). -/
theorem HasLevel.sigma {α : Type u} {β : α → Type v} {n : ℕ} (hα : HasLevel α n)
    (hβ : ∀ a, HasLevel (β a) n) : HasLevel (Σ a, β a) n := by
  sorry

/-- README 1.1(b): if `α` and `β` have level `n`, then `α → β` has level `n + 1`. This is
`mk_arrow_le_two_power_of_aleph0_le` at `κ = ℶ_n`, as `2 ^ ℶ_n = ℶ_(n+1)`.
OAI26lib, EllipticRank/FQ/ShelfSpace.lean (`Space.arrow`). -/
theorem HasLevel.arrow {α : Type u} {β : Type v} {n : ℕ} (hα : HasLevel α n)
    (hβ : HasLevel β n) : HasLevel (α → β) (n + 1) := by
  sorry

end TauCetiRoadmap.GlobalAndLocalRegisters
