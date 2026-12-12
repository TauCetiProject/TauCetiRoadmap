module

import Mathlib.SetTheory.Cardinal.Regular

/-!
# Stefanich rings and the classes of their maps: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti APIs, and no headline theorem of this roadmap is statable
at these pins.

The headline theorems, all for an uncountable regular cardinal κ (`Cardinal.IsRegular`), are:

* lowering the level of affineness: a map of Gestalten that is (n + 1)-affine and n-prim and is a
  section of an (n + 1)-affine map is n-affine, so the diagonal of an (n + 1)-affine map with
  n-prim diagonal is n-affine (README §§3.5, 5.2);
* limits of suave algebras: n-suave algebras over a Stefanich ring are stable under κ-small
  limits, the coalgebra of a limit being the colimit of the coalgebras (README §4.5);
* Gestalten of anima: constant Gestalten of κ-small anima are 0-étale and 1-proper, those of
  κ-small sets are 1-affine, and over the Gestalt of `D(R)` the classifying anima `B^{n+1}(G)` of a
  nonzero finite abelian group G of order invertible in R is 0-proper and not n-affine
  (README §§5.3–5.5);
* the two-level classes: for a κ-presented map of commutative algebras of V-linear κ-compactly
  generated ∞-categories, V stable, the 0-prim, 0-proper, 1-suave, 1-étale, 0-suave and 0-étale
  maps of AnalyticStacks agree with the classes of the corresponding map of Gestalten, 0-suave
  there being 0-suave and 1-étale here (README §6.2).

The pins provide quasicategories (`SSet.Quasicategory`), the quasicategories of anima and of
small quasicategories (`SSet.spaces`, `SSet.catInfty`), symmetric monoidal quasicategories and
their functors (`SSet.SymmetricMonoidal`, `SSet.SymmetricMonoidalFunctor`), small limits and
colimits and κ-filtered colimits in a quasicategory (`SSet.HasLimitsOfSize`,
`SSet.HasColimitsOfSize`, `SSet.HasCardinalFilteredColimits`), regular cardinals and bicategories
with their adjunctions and pseudofunctors (`CategoryTheory.Bicategory.Adjunction`,
`CategoryTheory.Pseudofunctor`). Every headline above is stated about Stefanich rings, which the
pins lack together with everything they are built from:

* κ-compact objects, κ-compactly generated and presentable quasicategories and the quasicategory
  `Pr^L_κ` of them with its tensor product (EnhancedDerivedSheaves §§E0.8, E5:presentability.2;
  PresentableNCategories Layers 0–2);
* the quasicategories `CAlg(C)` and `Mod_A(C)` of commutative algebras and modules in a symmetric
  monoidal quasicategory, and the commutative coalgebras of the opposite symmetric monoidal
  structure (EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.6);
* the tower `nPr`, its embeddings `CAlg(nPr) → CAlg((n+1)Pr)` and their colimit `StRing`, of which
  Gestalten are the opposite (PresentableNCategories Layer 5);
* the homotopy bicategories `h₂^κ M` of an object M of `nPr`, in which the adjoints defining n-prim,
  n-suave and the other classes are taken (PresentableNCategories Layer 7).

The two-level classes need moreover the linear categories `Pr_V = Mod_V(Pr^L_κ)` and `1Aff_V` of
AnalyticStacks §7.3, and the classifying-anima headline the derived quasicategory `D(R)` as a
commutative algebra of `Pr^L_κ`. A statement on the pinned carriers alone would be a stand-in, so
nothing is stated in their place.
-/

namespace TauCetiRoadmap.StefanichRings

end TauCetiRoadmap.StefanichRings
