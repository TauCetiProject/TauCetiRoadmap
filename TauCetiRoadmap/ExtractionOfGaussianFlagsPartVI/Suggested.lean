module

public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Order.Archimedean.Real.Basic

/-!
# Extraction of Gaussian flags, part VI: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states, against the pinned
Mathlib and with `sorry`, the headline theorem of the roadmap that is statable at the pins,
together with the one definition it needs.

The headline theorems of the roadmap are these three.

* *The extraction theorem for Gaussian flags* (README 5.17): for all scales `G` and `H`, length
  categories `C` at `G` and `E` at `H`, objects `O` of `C` and recipients `P` on `E`, if `O` has
  no port and is equipped for `P`, then `Output(P)`: for every index set of accuracy-moderate size
  and every menu of accuracy-moderate log-size, some object of positive dimension with a predicate
  `ok` satisfying `P` carries a ray certificate at `accuracy`, of radius `certRadius`, all of whose
  cuts are `ok`.
* *The second half* (README 5.16(c)): if `O` has the three fields for `P` (a located cube, exact
  prefix sums of integral flags and a vertical carry into objects satisfying `P`, with
  `ledgerD ≤ G ≤ H`), then `Output(P)`.
* *Rounding averaged over shifted grids* (README 2.5(f)): for an integer `S ≥ 1`, a nondecreasing
  1-Lipschitz `c : ℝ → ℝ` and every real `a`, the mean over `k < S` of
  `(c ⌊a + k/S⌋ - c (ramp S (a + k/S)))²` is at most `(c (⌊a⌋ + 1) - c ⌊a⌋)/S`, which is at
  most `1/S`.

Not statable at the pins: the extraction theorem and the second half, and with them every statement
of Layers 1–5 of the README other than 2.5(f) and 4.18. Their carriers are the hyperfinite universe
that HyperfiniteLengthCategories and its Parts II, III, IV and VI plan: internal types, transfer,
testable types and legal families; scales, the residue field `R_G` of a scale and its residue sums
and averages; length categories at a scale, with the modular lattice of subobjects of an object and
its `R_G`-valued dimension; flags of an object with their distance, pairing and squared hinges; and
the tapes, lanes, menus, sectors and shifted bins built on them. On these rest the definitions of
ExtractionOfGaussianFlags that the two statements are made of (recipients, equipment, the absence of
a port, ray certificates, `Output`, located cubes and the three fields) and the calculus of rays of
ExtractionOfGaussianFlagsPartV. Neither Mathlib nor Tau Ceti has these carriers at the pins:
Mathlib's `Hyperreal`, an ultrapower of `ℝ`, has no internal types, scales, residue fields at a
scale, length categories or flags. The real clause 2.5(f) needs none of them and is stated below.
Nor does README 4.18, the prediction identity for finitely exchangeable families of random variables
on a probability space, which Tau Ceti's finite exchangeability makes statable at the pins; it is no
headline, and the README states it.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ExtractionOfGaussianFlagsPartVI

/-! ## Layer 2: Rounding averaged over grid shifts -/

/-- README 2.5: the soft rounding with `S` steps,
`ramp S x = max ⌊x⌋ (⌊x⌋ + 1 + S·(x - ⌊x⌋ - 1))`. For `S ≥ 1` it equals the floor `⌊x⌋` on
the first `1 - 1/S` of each unit interval and then rises linearly with slope `S`, reaching
`⌊x⌋ + 1` at the next integer; for `S = 1` it is the identity. The formula also accepts `S = 0`,
where it gives `⌊x⌋ + 1` everywhere; the theorem below assumes `1 ≤ S`. -/
def ramp (S : ℕ) (x : ℝ) : ℝ :=
  max (⌊x⌋ : ℝ) (⌊x⌋ + 1 + S * (x - ⌊x⌋ - 1))

/-- README 2.5(f), *rounding averaged over shifted grids*: for an integer `S ≥ 1`, a nondecreasing
`c : ℝ → ℝ` with `c y - c x ≤ y - x` for `x ≤ y`, and every real `a`, the mean over the `S`
equally spaced shifts `a + k/S`, `k < S`, of the squared difference between `c` at the floor and
`c` at the soft rounding `ramp S` is at most `(c (⌊a⌋ + 1) - c ⌊a⌋)/S`; by the Lipschitz bound
this is at most `1/S`. The route: on each shift the squared difference is at most the increment
of `c ∘ ⌊·⌋` from that shift to the next, and these increments telescope. -/
theorem mean_sq_floor_sub_ramp_le (S : ℕ) (hS : 1 ≤ S) (c : ℝ → ℝ) (hc : Monotone c)
    (hlip : ∀ x y : ℝ, x ≤ y → c y - c x ≤ y - x) (a : ℝ) :
    (S : ℝ)⁻¹ * ∑ k ∈ Finset.range S,
        (c (⌊a + (k : ℝ) / S⌋ : ℝ) - c (ramp S (a + (k : ℝ) / S))) ^ 2
        ≤ (c ((⌊a⌋ : ℝ) + 1) - c (⌊a⌋ : ℝ)) / S := by
  sorry

end TauCetiRoadmap.ExtractionOfGaussianFlagsPartVI
