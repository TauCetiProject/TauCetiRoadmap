import Mathlib
import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic

/-!
# Functoriality of colored gl(N) link homology: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is README.md.
This file states, against the pinned Mathlib and Tau Ceti, the statement of the roadmap that is
statable there: the diffeomorphism input of Layer 8. A completed implementation must prove it
using its actual constructions and also meet the README targets.

* Section 8.1: every orientation-preserving diffeomorphism of `ℝ³` is the time-one map of a
  smooth diffeotopy.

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

end TauCetiRoadmap.GlNLinkHomologyFunctoriality
