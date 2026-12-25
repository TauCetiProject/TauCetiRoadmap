module

public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Order.PiLex
public import Mathlib.Topology.MetricSpace.Pseudo.Defs

/-!
# Activation of projected products, part IV: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file is its acceptance test
against the pinned Mathlib and Tau Ceti. None of the roadmap's headline theorems is statable at the
pins (the list below says what each lacks); the file states, with `sorry`, the one step of their
proofs that is statable there. The README's API, Checks and worked examples are not restated.

Stated here, a step of the shine theorem and not one of the headline theorems:

* the separation of compact sets of lexicographically positive vectors by a linear form, in every
  dimension (README 3.12(c)): `exists_one_le_linearMap_of_isCompact_lexPos`. It turns the
  lexicographic scores of a dilated prism into the real scores of a stencil (README 3.12(b), (d)
  and 3.13).

The headline theorems, not statable at the pins. Each of these needs carriers that neither pinned
library has:

* *The bank inequality at one engine* (README 2.7(f)): for a hydro engine, a good stencil fitting a
  desk and held symbols of size at most `1`, the quote of the full readout plus the credit is at
  most the quote of the quadratic readout plus the cap. It needs scenes, frames, cells and the
  momentum measure `Λ` (PressureLawsAndTaggedPackets §§1.1 and 1.2), configurations, tapes and
  engines (PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5), tests, implementing tapes and quotes
  over a normed field (README 1.19, after PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3),
  fleets with the condition Wet and their
  payoffs, cages and hydro engines (ActivationOfProjectedProductsPartIII §§2.18 and 3.15), and the
  stencils, desks, readouts and local worlds (README 1.20) of the README built on them.
* *Banks from scenes* (README 2.8(b), (c)): for a scene with modular prices and a number field
  `K`, costs over the scene and `K` with an arena that is a bank at every ring map `K → ℂ_[p]`. It
  needs, besides the carriers above, costs over a scene, means, formulas and the engines `E_r`
  (PressureLawsAndTaggedPacketsPartII §§1.3, 1.4, 2.7, 3.10 and 3.11), modular prices of a scene
  (PressureLawsAndTaggedPacketsPartII §1.13(e)), arenas (PressureLawsAndTaggedPacketsPartIII §1.2)
  and the bank class.
* *The shine theorem* (README 3.13(b), (d)): light with claim `c` gives, on every chart and at
  every beat `b > 0`, a good beacon with credit at least `b·c`. It needs activation problems and
  groupings (ActivationOfProjectedProductsPartII §4.14), sectors, cones, the angular measure and
  charts (PressureLawsAndTaggedPacketsPartIV §5.10), `Λ`, momentum cells, spots, facets, prisms,
  light, stencils and beacons.
* *The radar* (README 4.17, 4.17(f) and 4.18): under the world rules, a bank arena at an embedding
  into `ℂ_[p]` and a good beacon with a coast compare the costs of reading the input bits at their
  depths and the output bits at the beat. It needs worlds, the world rules and the tag rule
  (PressureLawsAndTaggedPackets §§1.5 and 2.1), arenas and banks, beacons, coasts, halos, cabins,
  the predicates Shield and Back and the toll.

The numerical facts on bins (README 3.11(a) and (b)) are statements about real parameters alone
and stay README targets.
-/

public section

namespace TauCetiRoadmap.ActivationOfProjectedProductsPartIV

/-! ## Layer 3: prisms, light and the shine theorem -/

/-- README 3.12(c). For every `n`, every compact set `K` of lexicographically positive vectors of
`ℝⁿ` has a linear form that is at least `1` on `K`. A vector `x : Fin n → ℝ` is lexicographically
positive when its first nonzero coordinate, counted from the index `0`, is positive; this is
`toLex 0 < toLex x` for Mathlib's lexicographic order `Pi.Lex`. For `n = 0` the set is empty. The
route is an induction on the coordinates from the last, each step using the minimum of a positive
continuous function on a compact set. The case `n = 3` is the separation proved in the source
collection's formal library (README 3.12, Locators). -/
theorem exists_one_le_linearMap_of_isCompact_lexPos (n : ℕ) {K : Set (Fin n → ℝ)}
    (hK : IsCompact K) (hpos : ∀ x ∈ K, toLex (0 : Fin n → ℝ) < toLex x) :
    ∃ f : (Fin n → ℝ) →ₗ[ℝ] ℝ, ∀ x ∈ K, 1 ≤ f x := by
  sorry

end TauCetiRoadmap.ActivationOfProjectedProductsPartIV

end
