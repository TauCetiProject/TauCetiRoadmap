module

import Mathlib.SetTheory.Cardinal.Regular

/-!
# Presentable n-categories: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti APIs, and no headline theorem of this roadmap is statable
at these pins.

The pins provide quasicategories (`SSet.Quasicategory`), their limit and colimit predicates and
cardinal-filtered colimits (`SSet.HasColimitsOfSize`, `SSet.HasCardinalFilteredColimits`), local
smallness (`SSet.IsLocallySmall`), the quasicategories of anima and of small quasicategories
(`SSet.spaces`, `SSet.catInfty`), symmetric monoidal quasicategories and ∞-operads
(`SSet.SymmetricMonoidal`, `SSet.InfinityOperad`), regular cardinals (`Cardinal.IsRegular`) and
bicategories with their adjunctions (`CategoryTheory.Bicategory.Adjunction`). They do not provide:

* κ-compact objects of a quasicategory, κ-accessible and presentable quasicategories, `Ind_κ`, or
  the ∞-categories `PrL` and `PrR` with the tensor product of presentable ∞-categories. These are
  the objects of EnhancedDerivedSheaves (Sections E0.8 and E5:presentability) and
  GeneralizedCohomology (Section 2.11) on which every layer rests, and they are not defined here.
  So the following headlines lack their carriers: that `Pr^L_κ` is κ-compactly generated, that it
  is a commutative algebra in itself for every regular κ and a κ-compact object of itself for
  successor κ (README §§2.1, 2.2, 2.4); Gabriel–Ulmer duality (§1.2).
* The ∞-categories `CAlg(C)` and `Mod_A(C)` of commutative algebras and of modules in a
  symmetric monoidal ∞-category, and the ∞-category `Mod_C(Pr^L_κ)` of linear presentable
  ∞-categories. The pins have maps of ∞-operads (`SSet.InfinityOperad.Hom`) and the ∞-operads of
  associative algebras and of left modules (`TauCeti.Assoc.infinityOperad`,
  `TauCeti.LM.infinityOperad`), so a single algebra or module object can be written, but not the
  ∞-categories they form. The module-category embedding
  `A ↦ Mod_A(C)`, its full faithfulness, colimit preservation and right adjoint `End(1)` (README
  §4.1), and the tower `nPr` with its fully faithful κ-good embeddings `CAlg(nPr) → CAlg((n+1)Pr)`
  (§§5.1–5.2), need them as well as the carriers above.
* The enrichment of a linear presentable ∞-category over its base and the homotopy bicategories
  `h₂M` and `h₂^κM` of an object M of `nPr`, whose 1-cells are the objects of these internal Homs.
  The ambidexterity criterion for a 1-morphism of an object of `nPr`, n ≥ 3, whose unit and counit
  have adjoints in the endomorphism presentable (n−1)-categories (README §8.2), is stated in them.
  A statement in an arbitrary bicategory does not express it: the adjoints of the unit and counit
  live one categorical level higher.
* Colimits in `SSet.catInfty` of a larger universe, in particular over the poset of small regular
  cardinals, and the categories of ∞-categories with u-small colimits in a larger universe. Aoki's
  comparison with Stefanich's presentable n-categories (README §9.2) and the cospan of presentable
  2-categories without a pullback (§9.4) need them as well as the carriers above.
-/

namespace TauCetiRoadmap.PresentableNCategories

end TauCetiRoadmap.PresentableNCategories
