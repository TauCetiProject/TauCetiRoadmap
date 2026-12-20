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
  need the double categories `R-𝔸lg` and `L-ℂoalg`, which are defined in WeakFactorizationSystems
  §5.1.3 and are in neither pinned library, and the vertical category of a
  strict double category with its functor to `Arrow C` (README §3.1.1), which Tau Ceti does not have;
* the existence theorem for a small double category of maps (README §7.3.1) and the
  characterization of accessible algebraic weak factorization systems (README §7.3.3). They need the
  same double categories and, in addition, the double category `𝕁⧄` of maps with lifting operations
  against a double category `𝕁` over the squares (README §6.4.1);
* the generation of every algebraic weak factorization system by its double category of coalgebras
  (README §6.5.1), the generating double category on `0, 1, 2, 3` (README §6.4.3) and the example
  showing that small categories of maps do not suffice (README §6.3.1). They need the same carriers:
  `R-𝔸lg`, `𝕁⧄` and the category `(J⧄)₁` of maps with lifting operations against a category `J`
  over the arrows (README §6.1.1).
-/
