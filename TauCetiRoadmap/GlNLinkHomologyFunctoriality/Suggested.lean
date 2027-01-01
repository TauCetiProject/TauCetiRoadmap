import Mathlib
import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic
import TauCeti.Geometry.Manifold.Instances.Sphere.Basic
import TauCeti.KnotTheory.Cobordism.Basic
import TauCeti.KnotTheory.Slice.Genus
import TauCeti.KnotTheory.SmoothCircle
import TauCeti.KnotTheory.TorusKnot

/-!
# Functoriality of colored gl(N) link homology: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is README.md.
This file states, against the pinned Mathlib and Tau Ceti, the statements of the roadmap that are
statable there: the diffeomorphism input of Layer 8 and the deduction of the Milnor conjecture in
Layer 9. A completed implementation must prove them using its actual constructions and also meet
the README targets.

* Section 8.1: every orientation-preserving diffeomorphism of `ℝ³` is the time-one map of a
  smooth diffeotopy.
* Section 9.3: the Milnor conjecture from any real-valued knot invariant with the slice-torus
  bounds, the form in which every `s_N` gives it.

Layer 0 takes the equivariant ring, its specializations and the circle algebras from Foams §2.11
and the EquivariantGlNLinkHomology roadmap, whose `Suggested.lean` states the specialization
attached to a monic polynomial and the split separable condition; nothing is restated here. The
headline theorems are not statable at the pins, and nothing is stated in their place.

* The DG canopolis of complexes (Section 1.2) and the view from behind (Sections 7.6–7.8) are DG
  multifunctors and a DG involution on twisted objects over the gl(N) foam disk categories; the DG
  vocabulary exists in Tau Ceti, but the disk categories (Foams, Layer 7) do not.
* The normalized Reidemeister equivalences and the movie functor (Layers 3–6) need the colored
  tangle complexes of the EquivariantGlNLinkHomology roadmap, built on the gl(N) foam disk
  categories and monoidal 2-category of the Foams roadmap (its Layers 4 and 7), which are not in
  Tau Ceti at the pin.
* The comparison with ordinary Khovanov homology (Section 7.2) additionally needs the formal
  complexes of diagrams with boundary of KhovanovHomology §3.6 and the equivalence of Bar-Natan
  and gl(2) foam disk categories constructed in Section 7.1.
* Functoriality in `S³` and the sweep-around move (Layer 8) need the category of collared link
  cobordisms of KhovanovHomology §7.1, its movie presentation (§7.5) and the traces and relative
  movie theorem of the KnottedSurfaceMovies roadmap (its §§1.2, 4.2).
* The concordance invariants `s_N`, `s̃_{P,α}`, `s_P^{(m)}`, `ℷ_N` and `S_N` (Layer 9) need the
  filtered complexes of the EquivariantGlNLinkHomology roadmap and the cobordism maps above.
-/

namespace TauCetiRoadmap.GlNLinkHomologyFunctoriality

/-! ## Layer 8: links in abstract balls and spheres -/

open scoped Manifold ContDiff

/-- Section 8.1. Every orientation-preserving smooth diffeomorphism of `ℝ³` is the time-one map
of a smooth diffeotopy. Translate the origin to its image, deform by `f_t(x) = f(tx)/t` to the
derivative at the origin (smooth at `t = 0` by Hadamard's lemma), and join that derivative to the
identity in `GL⁺(3, ℝ)`. This makes the space of charts of an abstract 3-ball path connected. -/
theorem exists_diffeotopy_final_eq
    (f : EuclideanSpace ℝ (Fin 3) ≃ₘ^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin 3)),
      𝓘(ℝ, EuclideanSpace ℝ (Fin 3))⟯ EuclideanSpace ℝ (Fin 3))
    (hf : ∀ x, 0 < (fderiv ℝ f x).det) :
    ∃ Φ : TauCeti.Diffeotopy 𝓘(ℝ, EuclideanSpace ℝ (Fin 3)) ∞ (EuclideanSpace ℝ (Fin 3)),
      Φ.final = f := by
  sorry

/-! ## Layer 9: slice-torus bounds and the Milnor conjecture -/

section SliceTorus

open TauCeti

attribute [local instance] finrank_euclideanSpace_fin_succ_fact

/-- Knots in `S³` (EquivariantGlNLinkHomology, Conventions 7). -/
abbrev Knot : Type :=
  SmoothCircleEmbedding (𝓡 3) (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)

/-- A real-valued knot invariant with the **slice-torus bounds** of README Layer 9: it changes by
at most `2g` along a knot cobordism of genus `g`, vanishes on the unknot, and takes the value
`(p − 1)(q − 1)` on positive torus knots. A knot cobordism is a connected orientable surface whose
orientation need not induce those of the knots (`TauCeti.cobordismDistance` sees only their
images), so the bounds include invariance under reversing the orientation of a knot. Every `s_N`
has these properties (README §§9.2–9.3). -/
structure IsSliceTorusBound (ν : Knot → ℝ) : Prop where
  abs_sub_le : ∀ (K₀ K₁ : Knot) (g : ℕ), cobordismDistance K₀ K₁ ≤ g →
    |ν K₀ - ν K₁| ≤ 2 * g
  unknot : ν unknot = 0
  torusKnot : ∀ (p q : ℤ) (hpq : IsCoprime p q), 1 ≤ p → 1 ≤ q →
    ν (torusKnot p q hpq) = (p - 1) * (q - 1)

/-- **The Milnor conjecture from a slice-torus bound** (README §9.3): if some knot invariant has the
slice-torus bounds, then for coprime `p, q ≥ 2` the torus knot `T(p, q)` has slice genus
`(p − 1)(q − 1)/2`: the lower bound is `ν(T(p, q))/2`, and the upper bound is the genus of the
Seifert surface of the positive braid closure (GeometricTopology §§4.3, 4.11). The roadmap applies
it to `s_N` for every `N ≥ 2`. -/
theorem sliceGenus_torusKnot_of_isSliceTorusBound {ν : Knot → ℝ} (hν : IsSliceTorusBound ν)
    {p q : ℤ} (hp : 2 ≤ p) (hq : 2 ≤ q) (hpq : IsCoprime p q) :
    sliceGenus (torusKnot p q hpq) = (((p - 1) * (q - 1) / 2).toNat : ℕ∞) := by
  sorry

end SliceTorus

end TauCetiRoadmap.GlNLinkHomologyFunctoriality
