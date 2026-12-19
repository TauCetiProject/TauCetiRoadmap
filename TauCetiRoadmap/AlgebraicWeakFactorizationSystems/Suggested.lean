module

/-!
# Algebraic weak factorization systems and their cofibrant generation: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It states no
declaration: none of the roadmap's headline theorems is statable against the pinned Mathlib and
Tau Ceti.

The structure of an algebraic weak factorization system and its accessibility are suggested in
`TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/Suggested.lean` (`AlgebraicWFS`,
`AlgebraicWFS.IsAccessible`), for WeakFactorizationSystems §5.1.1 and §5.2.1, which this roadmap
cites.

Not statable at the pins:

* the Beck theorem in the form of README §3.2.2 and the semantics of README §4.4.2 and §4.4.3. They
  need the double categories `R-𝔸lg` and `L-ℂoalg` of WeakFactorizationSystems §5.1.3, whose
  vertical composition exists only through README §2.3.2 and §3.1.2, and the vertical category of a
  strict double category with its functor to `Arrow C` (README §3.1.1), which Tau Ceti does not have;
* the existence theorem for a small double category of maps (README §7.3.1) and the
  characterization of accessible algebraic weak factorization systems (README §7.3.3). They need the
  same double categories and, in addition, the double category `𝕁⧄` of maps with lifting operations
  against a double category `𝕁` over the squares (README §6.4.1).
-/
