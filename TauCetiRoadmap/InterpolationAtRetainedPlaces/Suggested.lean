module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Interpolation at retained places: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti, the statements of the roadmap that are statable at the pins, each with `sorry`,
together with the two definitions they need. None of the roadmap's headline theorems is statable
at the pins (see below); what is stated here are two auxiliary bounds on the roadmap's own integer
boxes and chunks:

* the counting bound for integer boxes (README 2.7(b), first bound): an injective map from a
  finite nonempty type `α` into `ℤ^I`, `I` finite, whose coordinates differ by less than `e^x`,
  has `log #α ≤ #I · log side(x)` with `side(x) = ⌈e^x⌉` (`side`, `log_card_le_mul_log_side`);
* the separation of granules (README 2.11(a)): for `m > 0`, two integers at distance less than
  `e^b` that are congruent modulo `m` and have the same chunk `⌊n/m⌋` modulo `side(b − log m)`
  are equal (`chunk`, `eq_of_chunk_eq_of_modEq`).

Not statable at the pins:

* the headline theorems: the entropy ceiling of tagged trimmed signals (README 2.9(b)), the spin
  (README 3.13(b)), the discount (README 5.19) and the dial of a wise restriction system, a radial
  view whose rank at a notch is the dimension of the part below it, with the rank of its slices at
  constant fine-length density (README 4.15(b)–(c));
* the masked cap and the coat (README 2.10(b)–(c)), the direct load (README 3.12(d)), the value of
  a letter and the price of a mesh coupon (README 5.18(b), 5.22), the finiteness of the codes of
  bounded volume of a grid (README 6.20(a)) and the product of a small legal family of ores
  (README 6.21(a)).

Each of these is about setups of desks with their flows, entropies, tags and packet estimates
(PressureLawsAndTaggedPackets and its Parts), prisms and their Witt-vector worlds
(PressureLawsAndTaggedPacketsPartIII), kits, stamps, slots and radial views
(RestrictionSpacesOfStations), lattices of a prism (RestrictionSpacesOfStationsPartIV), meshes,
lands and berths (RestrictionSpacesOfStationsPartV), grids, codes and palettes
(SimultaneousFeasibilityOfPrices), length categories at a scale
(HyperfiniteLengthCategoriesPartIII), or registers and ores (GlobalAndLocalRegisters); neither
Mathlib nor Tau Ceti has these carriers at the pins, and this file imports no roadmap's file.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.InterpolationAtRetainedPlaces

/-! ## Layer 2: packet operations and entropy bounds -/

/-- README 2.7: the side `side(x) = ⌈e^x⌉ ∈ ℕ` of the integer box of width `x`, the box `X(x)`
being `{0, …, side(x) − 1} ⊆ ℤ`. It is at least `1` for every real `x`. -/
def side (x : ℝ) : ℕ := ⌈Real.exp x⌉₊

/-- README 2.7(b), first bound: if `I` is finite, `α` is finite and nonempty and `f : α → ℤ^I`
is injective with `|f(a)_i − f(b)_i| < e^x` for all `a`, `b` and `i`, then
`log #α ≤ #I · log side(x)`. Reduction modulo `side(x)` is injective on each coordinate. -/
theorem log_card_le_mul_log_side {I α : Type*} [Fintype I] [Fintype α] [Nonempty α]
    (f : α → I → ℤ) (hf : Function.Injective f) (x : ℝ)
    (hx : ∀ a b i, |((f a i - f b i : ℤ) : ℝ)| < Real.exp x) :
    Real.log (Fintype.card α) ≤ Fintype.card I * Real.log (side x) := by
  sorry

/-- README 2.11(a): the chunk `chunk(m, b, n)` of an integer `n` is `⌊n/m⌋` read in
`ℤ/side(b − log m)`; integer division by `m = 0` gives `0`. -/
def chunk (m : ℕ) (b : ℝ) (n : ℤ) : ZMod (side (b - Real.log m)) :=
  ((n / (m : ℤ) : ℤ) : ZMod (side (b - Real.log m)))

/-- README 2.11(a), separation of granules: for `m > 0`, integers `i` and `j` with
`|i − j| < e^b`, the same chunk and `i ≡ j mod m` are equal. -/
theorem eq_of_chunk_eq_of_modEq {m : ℕ} (hm : 0 < m) {b : ℝ} {i j : ℤ}
    (hdist : |((i - j : ℤ) : ℝ)| < Real.exp b) (hchunk : chunk m b i = chunk m b j)
    (hmod : i ≡ j [ZMOD (m : ℤ)]) : i = j := by
  sorry

end TauCetiRoadmap.InterpolationAtRetainedPlaces
