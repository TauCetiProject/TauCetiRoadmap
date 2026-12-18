import Mathlib
import TauCeti.KnotTheory.PDCode.Oriented.Reidemeister.Equivalence

/-!
# Link diagrams, Reidemeister moves and movies: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, and is not
exhaustive.

The carriers are Tau Ceti's: oriented PD-codes `TauCeti.OrientedPDCode` with planarity
`TauCeti.PDCode.IsPlanar` and Reidemeister equivalence `TauCeti.OrientedPDCode.ReidemeisterEquiv`.
The headline stated below is the agreement of the planar move relation with Reidemeister
equivalence (README §1.9).

Three headlines are not statable at the pins, and nothing is stated in their place.

* Plane realizations of PD-codes and their comparison with generic smooth immersions (§2.1): the
  pins have no carrier of realized plane diagrams.
* The relative labelled Reidemeister theorem (§2.6): it relates realized plane diagrams, of §2.1,
  to simultaneous smooth ambient isotopy of `TauCeti.SmoothLinkEmbedding` in `ℝ³`, and needs that
  carrier.
* Movies of plane diagrams and their realization as link cobordisms (§§3.1–3.4): the pins have
  `TauCeti.KnotCobordism` for knots, but no category of collared link cobordisms.
-/

namespace TauCetiRoadmap.LinkDiagrams

open TauCeti

/-- **Reidemeister equivalence preserves planarity.** If two oriented PD-codes are related by a
finite sequence of isomorphisms of codes and Reidemeister moves, then one is planar exactly when
the other is. Every generator of `TauCeti.OrientedPDCode.IsReidemeisterMove` preserves and reflects
planarity (the clasp across faces of one graph component is excluded by its face hypothesis), so a
Reidemeister equivalence between planar codes passes through planar codes only. -/
theorem isPlanar_iff_of_reidemeisterEquiv {n m : ℕ} {D : OrientedPDCode n}
    {D' : OrientedPDCode m} (h : OrientedPDCode.ReidemeisterEquiv D D') :
    D.toPDCode.IsPlanar ↔ D'.toPDCode.IsPlanar := by
  sorry

end TauCetiRoadmap.LinkDiagrams
