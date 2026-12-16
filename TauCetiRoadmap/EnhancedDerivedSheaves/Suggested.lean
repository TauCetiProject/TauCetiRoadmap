module

public import Mathlib
public import TauCeti.Algebra.Homology.DerivedCategory.KInjective

/-!
# Enhanced derived sheaves: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti APIs, with simple definitions on native
carriers, each with `sorry`.

The statable headlines are the existence of K-injective resolutions of every cochain complex
in a Grothendieck abelian category, which makes `TauCeti.HasKInjectiveResolutions` a global
instance there; the local smallness of the derived category of a Grothendieck abelian category,
which makes `HasDerivedCategory` a global instance in the universe of the Grothendieck abelian
structure; the stability under tensor products of the presheaf maps
inverted by étale sheafification, which makes Mathlib's sheaf tensor product and its symmetry
global instances on étale module sheaves; invertible objects of a monoidal category as the
units of Mathlib's skeleton monoid; the converse of Kunz's theorem; the homological bounds for
perfect algebras (the projective-dimension bound after perfection and the intrinsic Tor bound
twice the Krull dimension); and the telescope, classical-completeness and weak-Serre comparisons
for derived-complete modules.

Design choice made explicit: Mathlib's `DerivedCategory` of a Grothendieck abelian category, in
particular of étale module sheaves `Sheaf X.smallEtaleTopology (ModuleCat.{u} Λ)`, uses the one
instance `IsGrothendieckAbelian.hasDerivedCategory`, whose morphisms lie in the universe of the
Grothendieck abelian structure; no statement assumes `HasDerivedCategory.standard` or a separately
chosen instance.

Results the roadmap consumes from the pinned Tau Ceti are not restated here: the dg nerve with
its quasicategory instance, homotopy category, right mapping spaces and derived-category
comparison for K-injective complexes (`TauCeti.dgNerve`,
`TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`), the simplicial enrichment of a dg
category (`TauCeti.DGSimplicialCategory`), joins, slices, right mapping spaces, cores and
Cartesian edges of simplicial sets, full enhanced subcategories, weakly contractible simplicial
sets, small space models and locally small quasicategories, cardinal-filtered simplicial sets,
the free module sheaves on objects of a site with their representing property, separating family
and flatness, exactness of sections over projective sheaves, quasicompact and quasiseparated
objects of a topos, locally weakly contractible topoi, hypercovers of the terminal object, the
module derived limit and derived Hom, the global-dimension bound for regular rings, Kunz's
theorem, Frobenius-root ideals, Tor independence and the Tor bound of perfect presentations,
saturated valuation modules and the finite freeness of bounded saturated lattices
(`TauCeti.exists_basis_of_isValuationSaturated`), pro-zero towers and pro-isomorphisms, replete
categories, K-flat complexes and their resolutions, the Koszul braiding on complexes of modules,
the K-injective replacement functor built from `TauCeti.HasKInjectiveResolutions` and the
instance of that class for module categories. The README cites each by name.

The following headline families are not statable at the pins:
* Layers E0, 0 and E1: the homotopy-coherent comparison of the dg nerve with the coherent nerve
  of `TauCeti.DGSimplicialCategory`, its stable sign comparison, presentability and the enhanced
  sheaf comparisons lack the map from that coherent nerve to the dg nerve (Higher Algebra,
  Construction 1.3.1.16), cofibre and shift functors on a stable quasicategory with the
  triangulated structure on its homotopy category (Higher Algebra, Theorem 1.1.2.14), a
  presentability predicate for quasicategories and the enhanced ringed-site category D∞(O).
  The functorial K-flat
  replacement of étale module sheaves and the derived tensor product on their derived category
  lack `MonoidalPreadditive` and the Koszul braiding for the étale tensor product on complexes of
  `ModuleCat`-valued étale sheaves and a monoidal structure on Mathlib's `DerivedCategory`; the
  internal Hom of étale module sheaves and the Koszul braiding on their complexes are data, so
  they are not stated with `sorry`.
  Tensor–Hom, Koszul realization, perfect-scheme base change and
  algebraic-space perfect pushforward additionally need enhanced functors and
  quasicoherent/perfect subcategories.
* Layer E3: relative Kan-extension lifting, representability, adjoints and accessible
  localization lack the supplied coherent functor categories and presentability carriers.
* Layer E2:towers: multiplicative limit filtrations lack coherent stable towers and mapping
  spectra. Layer E2: the slice and cover permanence of `TauCeti.IsReplete` (E2.1) are lemmas
  kept in the README, not headlines; enhanced Postnikov convergence, the Milnor sequence and
  hypercover/h-descent lack D∞(O), sheaves of spaces and the enhanced derived category of a
  simplicial topos.
* Layer E4: sheaf completion and coefficient-system reconstruction lack local enhanced
  completion, completed tensor and coherent coefficient-system categories.
* Layers E5:abstract, E5:presentability and E5:descent: Barr–Beck–Lurie, Ind comparisons,
  dualizability and descendable module descent lack the supplied operadic/module categories,
  higher Ind and presentable-category tensor products. The bar and cobar resolutions of an
  adjunction and their stable layers lack the bar construction, the simplicial object
  `(FG)^{•+1} D` of a quasicategory, and cofibre and shift functors on a stable quasicategory, in
  which the layers `F dⁿ G(D)[n]` are written: the pins have adjunctions of quasicategories only
  in Mathlib's homotopy 2-category `SSet.QCat.bicategory`, where `FG` is a comonad only up to
  homotopy. Colimits and limits inside a quasicategory, which give geometric realizations and
  totalizations, and the stability predicate are Tau Ceti's (`SSet.coslice.IsColimit`,
  `SSet.slice.IsLimit`, `SSet.IsStable`).
* Layers E5:animation and E5:cotangent-export: animation, Frobenius, Witt vectors and cotangent
  comparisons lack animated rings, their modules and their coherent cotangent and power functors.
* Layer E5:spectra-comparison: Eilenberg–Mac Lane module and concrete-spectrum comparisons
  lack spectra, ring spectra and their enhanced module and tower categories.
-/

@[expose] public section

namespace TauCetiRoadmap.EnhancedDerivedSheaves

open CategoryTheory CategoryTheory.Limits Opposite
open scoped ZeroObject

universe u u' v w

/-! ## Layer 0: Ringed-site enhancement and derived functors -/

section GrothendieckAbelian

variable (A : Type u') [Category.{v} A] [Abelian A] [IsGrothendieckAbelian.{w} A]

/-- **K-injective resolutions in a Grothendieck abelian category** (Stacks, Injectives, Theorem
19.12.6, tag 079P; Section 0.2): every cochain complex in a Grothendieck abelian category admits a
quasi-isomorphism into a K-injective complex, the hypothesis `TauCeti.HasKInjectiveResolutions`
under which Tau Ceti builds the K-injective replacement functor and identifies the dg nerve of
K-injective complexes with the derived category. -/
theorem IsGrothendieckAbelian.hasKInjectiveResolutions :
    TauCeti.HasKInjectiveResolutions A := by
  sorry

/-- **K-injective resolutions as a global instance**
(`IsGrothendieckAbelian.instHasKInjectiveResolutions`, Section 0.2): the instance of
`TauCeti.HasKInjectiveResolutions` on every Grothendieck abelian category, under which Tau Ceti's
`TauCeti.kInjectiveReplacement` and `TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`
apply to sheaves of modules `SheafOfModules.{u} O` on every small ringed site (`C : Type u` with
`SmallCategory C`, `J : GrothendieckTopology C`, `O : Sheaf J RingCat.{u}`), which Mathlib makes
Grothendieck abelian. -/
instance IsGrothendieckAbelian.instHasKInjectiveResolutions :
    TauCeti.HasKInjectiveResolutions A :=
  IsGrothendieckAbelian.hasKInjectiveResolutions A

/-- **Small Hom types in the derived category**
(`IsGrothendieckAbelian.locallySmall_localization_quasiIso`, Section 0.1; Stacks 079P): in a
Grothendieck abelian category every complex has a K-injective replacement, so the localization of
cochain complexes at quasi-isomorphisms has `w`-small Hom types, where Mathlib's
`HasDerivedCategory.standard` only gives Hom types in `Type (max u' v)`. -/
theorem IsGrothendieckAbelian.locallySmall_localization_quasiIso :
    LocallySmall.{w} (HomologicalComplex.quasiIso A (ComplexShape.up ℤ)).Localization := by
  sorry

/-- **The derived category of a Grothendieck abelian category**
(`IsGrothendieckAbelian.hasDerivedCategory`, Section 0.1): the global instance, with Hom types in
the universe `w` of the Grothendieck abelian structure. For étale module sheaves over
`X : Scheme.{u}` with coefficients in `Λ : Type u` these are `Type u`. -/
noncomputable instance IsGrothendieckAbelian.hasDerivedCategory : HasDerivedCategory.{w} A :=
  haveI := IsGrothendieckAbelian.locallySmall_localization_quasiIso A
  MorphismProperty.hasLocalizationOfLocallySmall (HomologicalComplex.quasiIso A (ComplexShape.up ℤ))
    (HomologicalComplex.quasiIso A (ComplexShape.up ℤ)).Q

end GrothendieckAbelian

section EtaleTensor

open AlgebraicGeometry

/-- **Local isomorphisms of étale module presheaves are stable under tensor products**
(`Scheme.smallEtaleTopology_W_isMonoidal`, Section 0.2): for a scheme `X` and a commutative
ring `Λ`, the presheaf maps on the small étale site that sheafification inverts are stable
under tensoring with any presheaf of `Λ`-modules on either side. Mathlib's instance
`GrothendieckTopology.W.monoidal` proves this only when the enriched Hom limits indexed by the
site exist in `ModuleCat.{u} Λ`; here the site is `X.Etale : Type (u + 1)`, so the statement is
proved on the `u`-small model of `X.AffineEtale` and transported along
`GrothendieckTopology.W.transport_isMonoidal`. -/
theorem Scheme.smallEtaleTopology_W_isMonoidal (X : Scheme.{u}) (Λ : Type u) [CommRing Λ] :
    (X.smallEtaleTopology.W (A := ModuleCat.{u} Λ)).IsMonoidal := by
  sorry

/-- **The ordinary tensor product of étale module sheaves**
(`Scheme.smallEtaleSheafMonoidalCategory`, Section 0.2): Mathlib's `Sheaf.monoidalCategory`,
the sheafification of the presheaf tensor product with unit the constant sheaf `Λ_X`, under the
stability hypothesis `Scheme.smallEtaleTopology_W_isMonoidal`. -/
noncomputable instance Scheme.smallEtaleSheafMonoidalCategory (X : Scheme.{u}) (Λ : Type u)
    [CommRing Λ] : MonoidalCategory (Sheaf X.smallEtaleTopology (ModuleCat.{u} Λ)) :=
  haveI := Scheme.smallEtaleTopology_W_isMonoidal X Λ
  Sheaf.monoidalCategory _ _

/-- **The symmetry of the étale tensor product** (`Scheme.smallEtaleSheafSymmetricCategory`,
Section 0.2): Mathlib's `Sheaf.symmetricCategory`, the symmetry of `ModuleCat.{u} Λ` carried
through sheafification, on the monoidal structure `Scheme.smallEtaleSheafMonoidalCategory`. -/
noncomputable instance Scheme.smallEtaleSheafSymmetricCategory (X : Scheme.{u}) (Λ : Type u)
    [CommRing Λ] : SymmetricCategory (Sheaf X.smallEtaleTopology (ModuleCat.{u} Λ)) :=
  haveI := Scheme.smallEtaleTopology_W_isMonoidal X Λ
  Sheaf.symmetricCategory _ _

end EtaleTensor

section InvertibleObjects

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- **Invertible objects** (`MonoidalCategory.IsInvertible`, Section 0.3): tensoring with `X` on
the left is an equivalence. Equivalently `X ⊗ Y ≅ 𝟙_ C ≅ Y ⊗ X` for some `Y`, and then tensoring
with `X` on the right is an equivalence too. -/
class MonoidalCategory.IsInvertible (X : C) : Prop where
  isEquivalence_tensorLeft : (MonoidalCategory.tensorLeft X).IsEquivalence

/-- Invertible objects are the units of Mathlib's monoid structure on the skeleton, through whose
group of units Mathlib defines `CommRing.Pic` for semimodules over a commutative semiring
(`MonoidalCategory.isInvertible_iff_isUnit_toSkeleton`, Section 0.3). -/
theorem MonoidalCategory.isInvertible_iff_isUnit_toSkeleton (X : C) :
    MonoidalCategory.IsInvertible X ↔ IsUnit (toSkeleton X) := by
  sorry

end InvertibleObjects

/-! ## Layer E1: Unbounded derived sheaves and presentability -/

section RegularRings

/-- **Kunz's theorem, converse** (`isRegular_of_frobenius_flat`, Section E1.6; BS17 Corollary
11.35): a Noetherian ring of characteristic `p` with flat Frobenius is regular. -/
theorem isRegular_of_frobenius_flat (R : Type u) [CommRing R] (p : ℕ) [Fact p.Prime]
    [CharP R p] [IsNoetherianRing R] (h : (frobenius R p).Flat) : IsRegularRing R := by
  sorry

end RegularRings

section PerfectRings

/-- Every module over a perfect quotient of the perfection of a regular ring of
dimension at most `d` has projective dimension at most `d + 1`
(`perfect_projectiveDimension_le`, README E1.6; BS17 proof of Proposition 11.31). -/
theorem perfect_projectiveDimension_le (P₀ R : Type u) [CommRing P₀] [CommRing R]
    (p : ℕ) [Fact p.Prime] [CharP P₀ p] [CharP R p] [PerfectRing R p]
    [IsRegularRing P₀] (d : ℕ) (hd : ringKrullDim P₀ ≤ d)
    [Algebra (PerfectClosure P₀ p) R]
    (hsurj : Function.Surjective (algebraMap (PerfectClosure P₀ p) R))
    (M : ModuleCat.{u} R) : HasProjectiveDimensionLE M (d + 1) := by
  sorry

/-- Every module over a perfect quotient of the perfection of a finite-dimensional regular
ring has Tor dimension at most twice the quotient's Krull dimension
(`perfect_torDimension_le_two_mul_dim`, README E1.6; BS17 Remark 11.33, p. 49).
Here `d₀` bounds the dimension of the regular presentation, while `d` bounds that of `R`. -/
theorem perfect_torDimension_le_two_mul_dim
    (P₀ R : Type u) [CommRing P₀] [CommRing R]
    (p : ℕ) [Fact p.Prime] [CharP P₀ p] [CharP R p]
    [PerfectRing R p] [IsRegularRing P₀]
    (d₀ d : ℕ) (hP : ringKrullDim P₀ ≤ d₀)
    [Algebra (PerfectClosure P₀ p) R]
    (hsurj : Function.Surjective (algebraMap (PerfectClosure P₀ p) R))
    (hR : ringKrullDim R ≤ d) (M N : ModuleCat.{u} R) (i : ℕ) :
    IsZero (((CategoryTheory.Tor (ModuleCat.{u} R) (2 * d + i + 1)).obj M).obj N) := by
  sorry

end PerfectRings

/-! ## Layer E4: Derived completion of sheaves and coefficient reconstruction -/

section DerivedComplete

/-- The elementary point-site telescope criterion (`IsDerivedComplete`, Section E4.1).
For `f ∈ I` the derived limit of `M ←f M ←f ⋯` is the fibre of
`(x_n) ↦ (x_n - f • x_{n+1})` on `ℕ → M`; `M` is derived `I`-complete when this map is
bijective for every `f ∈ I`. -/
def IsDerivedComplete {R : Type u} [CommRing R] (I : Ideal R) (M : Type v) [AddCommGroup M]
    [Module R M] : Prop :=
  ∀ f ∈ I, Function.Bijective (fun x : ℕ → M => fun n => x n - f • x (n + 1))

/-- Telescope completeness agrees with the shifted-localization criterion of
`DerivedDeRham.derivedCompleteness` on `M[0]` (`isDerivedComplete_iff_derivedCompleteness`,
Section E4.1; BS-proet Lemma 3.4.7; Stacks 091P). Both sides are conditions on each `f ∈ I`
separately, so the ideal need not be finitely generated. -/
theorem isDerivedComplete_iff_derivedCompleteness (R : Type u) [CommRing R]
    (I : Ideal R) (M : Type u) [AddCommGroup M] [Module R M] :
    IsDerivedComplete I M ↔ ∀ f ∈ I, ∀ n : ℤ,
      Subsingleton
        (((DerivedCategory.singleFunctor (ModuleCat.{u} R) 0).obj
          (ModuleCat.of R (Localization.Away f)))⟦n⟧ ⟶
          (DerivedCategory.singleFunctor (ModuleCat.{u} R) 0).obj (ModuleCat.of R M)) := by
  sorry

/-- **Classical and derived completeness** (`isAdicComplete_iff_derivedComplete_separated`,
Section E4.3, the case of modules over a commutative ring; Stacks, More on Algebra, Proposition
15.93.5, tag 091T; BS-proet Proposition 3.4.2): for a finitely generated ideal, a module is
classically `I`-adically complete exactly when it is derived `I`-complete and `I`-adically
separated. -/
theorem isAdicComplete_iff_derivedComplete_separated {R : Type u} [CommRing R]
    (I : Ideal R) (hI : I.FG) (M : Type v) [AddCommGroup M] [Module R M] :
    IsAdicComplete I M ↔ IsDerivedComplete I M ∧ IsHausdorff I M := by
  sorry

/-- The derived `I`-complete modules, as a property of objects of `ModuleCat R`
(`derivedCompleteModules`, Section E4.3). -/
def derivedCompleteModules {R : Type u} [CommRing R] (I : Ideal R) :
    ObjectProperty (ModuleCat.{v} R) :=
  fun M => IsDerivedComplete I M

/-- **Derived complete modules form a weak Serre subcategory**
(`derivedCompleteModules_weakSerre`, Section E4.3, the case of modules over a commutative ring;
Stacks, More on Algebra, Lemma 15.93.6(1), tag 091U): for any ideal `I`, the derived
`I`-complete modules contain zero and are closed under kernels and cokernels of maps between
them and under extensions. They are not closed under submodules (`ℤ ⊆ ℤ_[p]`), so they are not
an `ObjectProperty.IsSerreClass`. -/
theorem derivedCompleteModules_weakSerre {R : Type u} [CommRing R] (I : Ideal R) :
    (derivedCompleteModules I : ObjectProperty (ModuleCat.{v} R)).ContainsZero ∧
      (derivedCompleteModules I : ObjectProperty (ModuleCat.{v} R)).IsClosedUnderKernels ∧
      (derivedCompleteModules I : ObjectProperty (ModuleCat.{v} R)).IsClosedUnderCokernels ∧
      (derivedCompleteModules I : ObjectProperty (ModuleCat.{v} R)).IsClosedUnderExtensions := by
  sorry

end DerivedComplete

end TauCetiRoadmap.EnhancedDerivedSheaves
