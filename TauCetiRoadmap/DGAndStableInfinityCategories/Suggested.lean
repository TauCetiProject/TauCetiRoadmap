import Mathlib
import TauCeti.CategoryTheory.DG.Twisted.OneSided
import TauCeti.CategoryTheory.DG.Twisted.Pretriangulated
import TauCeti.CategoryTheory.DG.Twisted.QuasiEquivalence
import TauCeti.CategoryTheory.DG.QuasiEquivalence
import TauCeti.CategoryTheory.Enriched.EnrichedCat
import TauCeti.CategoryTheory.DG.FullSubcategory
import TauCeti.CategoryTheory.DG.Functor.Basic
import TauCeti.CategoryTheory.DG.CochainComplex.Basic
import TauCeti.AlgebraicTopology.DGNerve.Functor
import TauCeti.AlgebraicTopology.DGNerve.Quasicategory
import TauCeti.AlgebraicTopology.Quasicategory.Stable
import TauCeti.AlgebraicTopology.Quasicategory.FullyFaithful

/-!
# DG categories and stable ∞-categories: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states, against the pinned Mathlib and Tau Ceti, the headline theorems of the roadmap that are
statable there: the projective model structure on cochain complexes of `k`-modules and its
monoidal properties, and Tabuada's Dwyer–Kan and Morita model structures on the category of small
DG categories, Tau Ceti's `CategoryTheory.EnrichedCat.category` (Layer 1); and the dg-nerve
theorems of Layers 1 and 2, on Tau Ceti's carriers `TauCeti.DGCategory`, `TauCeti.DGTwistedObject`
with its one-sided objects `TauCeti.DGTwistedObject.oneSided`,
`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`, `TauCeti.dgNerve` with
`CategoryTheory.EnrichedFunctor.mapDGNerve`, `SSet.IsStable` and `SSet.IsFullyFaithful`.

Declared here, to make these statable:

* `envelopeEmbedding`: the DG embedding `X ↦ X[0]` of `C` into the twisted objects of the additive
  closure of its shift closure (README §1.4).
* `PretrEnvelope`: the full DG subcategory of one-sided twisted objects, the pretriangulated
  envelope `pretr(C)` of DGAInfinity §5.4, spelled out so that the statements below compile.
* `IsPretriangulated`: every one-sided twisted complex is homotopy equivalent to an object of `C`
  (README §1.4).
* `IsMoritaFibrant`: pretriangulated with idempotent-complete `H⁰` (README §1.5).
* `IsMoritaEquivalence`: the induced functor of idempotent completions of `H⁰(pretr C)` and
  `H⁰(pretr D)` is an equivalence (README Convention 6).

Theorems (README §§1.1–1.5, 2.2, 2.3): the projective model structure exists and is a monoidal
model structure satisfying the monoid axiom; Tabuada's Dwyer–Kan model structure exists, with the
quasi-equivalences as weak equivalences and the stated fibrations, and so does the Morita model
structure, with the Morita equivalences as weak equivalences, the same cofibrations and the Morita
fibrant DG categories as fibrant objects; `IsPretriangulated` is invariant under quasi-equivalence;
the envelope and the DG category of complexes are pretriangulated; quasi-equivalences out of a
pretriangulated DG category are detected on `H⁰`; the dg nerve of a pretriangulated DG category is
stable; a DG functor out of a pretriangulated DG category is a quasi-equivalence exactly when its
dg nerve is fully faithful and essentially surjective.

Not statable at the pins, and nothing is stated in their place:

* The comparison `H⁰(C) ≃ h N_dg(C)` as triangulated categories (§2.2): there is no triangulated
  structure on the homotopy category of a stable quasicategory at the pins.
* `Hk`-module spectra and spectral categories (Layer 4): there is no model structure on symmetric
  spectra at the pins.
* The comparison theorem (Layer 5): there is no ∞-category `Cat^perf_∞` of idempotent-complete
  small stable ∞-categories, and no `Perf(k)`-module structure on one, at the pins.
* The comparison of the Drinfeld quotient with the ∞-categorical Verdier quotient (Layer 6): there
  is no DG quotient at the pins.
* The compatibility statements of Layer 7: there is no `Ind` of a quasicategory at the pins, and
  the t-structure comparisons need the triangulated structure on `h N_dg(C)` named above.
-/

namespace TauCetiRoadmap.DGAndStableInfinityCategories

open CategoryTheory TauCeti HomotopicalAlgebra MonoidalCategory Limits

universe w u

variable (k : Type u) [CommRing k]

/-! ## Layer 1: Model structures on complexes and dg categories -/

/-- **The projective model structure** (README §1.1; Hovey, *Model categories*, Theorem 2.3.11;
Lurie, *Higher Algebra*, Proposition 7.1.2.8): unbounded cochain complexes of `k`-modules carry a
model structure whose weak equivalences are the quasi-isomorphisms and whose fibrations are the
degreewise surjections. -/
theorem exists_projectiveModelStructure :
    ∃ M : ModelCategory (CochainComplex (ModuleCat.{u} k) ℤ),
      @weakEquivalences _ _ M.categoryWithWeakEquivalences =
          HomologicalComplex.quasiIso (ModuleCat.{u} k) (ComplexShape.up ℤ) ∧
        @fibrations _ _ M.categoryWithFibrations =
          fun _ _ f => ∀ n : ℤ, Function.Surjective (f.f n) := by
  sorry

/-- **The projective model structure is monoidal and satisfies the monoid axiom** (README §1.2;
Lurie, *Higher Algebra*, Propositions 7.1.2.11 and 7.1.4.3). For the model structure with
quasi-isomorphisms as weak equivalences and degreewise surjections as fibrations: the
pushout-product of two cofibrations is a cofibration, which is trivial if either one is; the
unit `k[0]` is cofibrant; and transfinite compositions, indexed by well-ordered types in the
universe of `k`, of pushouts of maps `j ▷ Z`, with `j` a trivial cofibration, are
quasi-isomorphisms. -/
theorem projectiveModelStructure_monoidal
    [ModelCategory (CochainComplex (ModuleCat.{u} k) ℤ)]
    (hW : weakEquivalences (CochainComplex (ModuleCat.{u} k) ℤ) =
      HomologicalComplex.quasiIso (ModuleCat.{u} k) (ComplexShape.up ℤ))
    (hF : fibrations (CochainComplex (ModuleCat.{u} k) ℤ) =
      fun _ _ f => ∀ n : ℤ, Function.Surjective (f.f n)) :
    (∀ f g : Arrow (CochainComplex (ModuleCat.{u} k) ℤ),
      cofibrations _ f.hom → cofibrations _ g.hom →
        cofibrations _ ((Arrow.pushoutProduct.obj f).obj g).hom ∧
          (weakEquivalences _ f.hom ∨ weakEquivalences _ g.hom →
            weakEquivalences _ ((Arrow.pushoutProduct.obj f).obj g).hom)) ∧
      cofibrations _ (initial.to (𝟙_ (CochainComplex (ModuleCat.{u} k) ℤ))) ∧
      MorphismProperty.transfiniteCompositions.{u}
          (MorphismProperty.pushouts fun _ _ g =>
            ∃ (A B Z : CochainComplex (ModuleCat.{u} k) ℤ) (j : A ⟶ B),
              trivialCofibrations _ j ∧ Nonempty (Arrow.mk g ≅ Arrow.mk (j ▷ Z))) ≤
        weakEquivalences _ := by
  sorry

/-- **Tabuada's Dwyer–Kan model structure** (README §1.3; Tabuada, C. R. note, Théorème 2.1;
Keller, ICM 2006, Theorem 4.1): small DG categories carry a model structure whose weak
equivalences are the quasi-equivalences and whose fibrations are the DG functors that are
degreewise surjective on every Hom complex and lift isomorphisms of `H⁰`: for `X` in `C` and an
isomorphism `e : F X ≅ Y` in `H⁰(D)` there is an isomorphism `u : X ≅ X'` in `H⁰(C)` with
`F X' = Y` and `H⁰(F) u = e`, stated as an equality of arrows of `H⁰(D)` (which contains the
equality `F X' = Y` of targets). -/
theorem exists_dwyerKanModelStructure :
    ∃ M : ModelCategory (EnrichedCat.{u, u + 1, u} (CochainComplex (ModuleCat.{u} k) ℤ)),
      @weakEquivalences _ _ M.categoryWithWeakEquivalences =
          (fun (C D : EnrichedCat.{u, u + 1, u} (CochainComplex (ModuleCat.{u} k) ℤ))
              (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D) ↦
            F.IsQuasiEquivalence) ∧
        @fibrations _ _ M.categoryWithFibrations =
          (fun (C D : EnrichedCat.{u, u + 1, u} (CochainComplex (ModuleCat.{u} k) ℤ))
              (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D) ↦
            (∀ (X Y : C) (n : ℤ), Function.Surjective ((F.map X Y).f n)) ∧
              ∀ (X : C) (Y : D)
                (e : DGHomotopyCategory.of k (F.obj X) ≅ DGHomotopyCategory.of k Y),
                ∃ (X' : C) (u : DGHomotopyCategory.of k X ≅ DGHomotopyCategory.of k X'),
                  Arrow.mk (F.mapDGHomotopyCategory.map u.hom) = Arrow.mk e.hom) := by
  sorry

/-- The DG embedding `X ↦ X[0]` of `C` into the twisted objects of the additive closure of the
shift closure of `C`, the composite of the three embeddings of Tau Ceti. It is an isomorphism on
Hom complexes, and its image generates `H⁰(pretr C)` as a triangulated category
(`TauCeti.DGTwistedObject.isLeast_isoClosure_oneSided`). -/
noncomputable abbrev envelopeEmbedding (C : Type w) [DGCategory k C] :
    EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C
      (DGTwistedObject k (DGAdditiveClosure (DGShiftClosure C))) :=
  EnrichedFunctor.comp _
    (EnrichedFunctor.comp _ (DGShiftClosure.ι k) (DGAdditiveClosure.embedding k))
    (DGTwistedObject.embedding k)

/-- The pretriangulated envelope `pretr(C)` (DGAInfinity §5.4): the full DG subcategory of the
twisted objects of the additive closure of the shift closure of `C` on the one-sided ones. -/
abbrev PretrEnvelope (C : Type w) [DGCategory k C] :=
  DGFullSubcategory
    (fun T : DGTwistedObject k (DGAdditiveClosure (DGShiftClosure C)) ↦ T.IsOneSided)

/-- A DG category is **pretriangulated** (Bondal–Kapranov) when every one-sided twisted complex
over it is isomorphic in `H⁰` of the twisted objects to the image `X[0]` of an object `X` of `C`.
Since `envelopeEmbedding` is an isomorphism on Hom complexes, this says that `C ⥤ pretr(C)` is a
quasi-equivalence. -/
def IsPretriangulated (C : Type w) [DGCategory k C] : Prop :=
  ∀ T, DGTwistedObject.oneSided k C T →
    ∃ X : C, Nonempty (DGHomotopyCategory.of k ((envelopeEmbedding k C).obj X) ≅ T)

/-- A DG category is **Morita fibrant** when it is pretriangulated and its homotopy category is
idempotent complete: the fibrant objects of Tabuada's Morita model structure. -/
def IsMoritaFibrant (C : Type w) [DGCategory k C] : Prop :=
  IsPretriangulated k C ∧ IsIdempotentComplete (DGHomotopyCategory k C)

/-- A DG functor `F : C ⥤ D` is a **Morita equivalence** when the functor it induces between the
idempotent completions of the homotopy categories `H⁰(pretr C)` and `H⁰(pretr D)` of the
pretriangulated envelopes is an equivalence (README Convention 6; Keller, ICM 2006, §4.6). -/
def IsMoritaEquivalence {C D : Type w} [DGCategory k C] [DGCategory k D]
    (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D) : Prop :=
  ((Idempotents.functorExtension₂ _ _).obj F.mapOneSided).IsEquivalence

/-- **Tabuada's Morita model structure** (README §1.5; Tabuada, *Invariants additifs*,
Théorème 5.1; Keller, ICM 2006, Theorem 4.10): small DG categories carry a model structure whose
weak equivalences are the Morita equivalences and whose cofibrations are those of the Dwyer–Kan
structure, the DG functors with the left lifting property against the DG functors that are
surjective on objects and surjective quasi-isomorphisms on Hom complexes. Its fibrant objects are
the Morita fibrant DG categories. -/
theorem exists_moritaModelStructure :
    ∃ M : ModelCategory (EnrichedCat.{u, u + 1, u} (CochainComplex (ModuleCat.{u} k) ℤ)),
      @weakEquivalences _ _ M.categoryWithWeakEquivalences =
          (fun (C D : EnrichedCat.{u, u + 1, u} (CochainComplex (ModuleCat.{u} k) ℤ))
              (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D) ↦
            IsMoritaEquivalence k F) ∧
        @cofibrations _ _ M.categoryWithCofibrations =
          MorphismProperty.llp
            (fun (C D : EnrichedCat.{u, u + 1, u} (CochainComplex (ModuleCat.{u} k) ℤ))
                (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D) ↦
              Function.Surjective F.obj ∧
                ∀ X Y : C, QuasiIso (F.map X Y) ∧ ∀ n : ℤ, Function.Surjective ((F.map X Y).f n)) ∧
        ∀ (C T : EnrichedCat.{u, u + 1, u} (CochainComplex (ModuleCat.{u} k) ℤ))
          (hT : IsTerminal T),
          @fibrations _ _ M.categoryWithFibrations C T (hT.from C) ↔ IsMoritaFibrant k C := by
  sorry

variable {k}

/-- Being pretriangulated is invariant under quasi-equivalence, in both directions: a
quasi-equivalence induces an equivalence `H⁰(pretr C) ≌ H⁰(pretr D)` that is compatible with the
embeddings `X ↦ X[0]` up to isomorphism. -/
theorem isPretriangulated_iff_of_isQuasiEquivalence {C D : Type w} [DGCategory k C]
    [DGCategory k D] (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D)
    (hF : F.IsQuasiEquivalence) : IsPretriangulated k C ↔ IsPretriangulated k D := by
  sorry

/-- The pretriangulated envelope is pretriangulated: a one-sided twisted complex of one-sided
twisted complexes totalizes to a one-sided twisted complex. -/
theorem isPretriangulated_pretrEnvelope (C : Type w) [DGCategory k C] :
    IsPretriangulated k (PretrEnvelope k C) := by
  sorry

/-- The DG category of cochain complexes of `k`-modules is pretriangulated, with shifts and mapping
cones as the twisted complexes' totalizations. -/
theorem isPretriangulated_cochainComplex :
    IsPretriangulated k (CochainComplex (ModuleCat.{u} k) ℤ) := by
  sorry

/-- A DG functor `F : C ⥤ D` out of a pretriangulated DG category `C` that induces an equivalence
of homotopy categories is a quasi-equivalence: `Hⁿ Hom(X, Y) ≅ H⁰ Hom(X, y)` for an object `y` of
`C` homotopy equivalent to the shift `Y[n]`, and `F` carries `y` to an object homotopy equivalent
to `(F Y)[n]`; nothing is asked of `D`. The converse holds for all DG categories
(`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapDGHomotopyCategory`). -/
theorem isQuasiEquivalence_of_isEquivalence_mapDGHomotopyCategory {C D : Type w}
    [DGCategory k C] [DGCategory k D]
    (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D)
    (hC : IsPretriangulated k C) [F.mapDGHomotopyCategory.IsEquivalence] :
    F.IsQuasiEquivalence := by
  sorry

/-! ## Layer 2: The dg nerve of pretriangulated dg categories -/

/-- **The dg nerve of a pretriangulated DG category is stable** (Faonte, Theorem 4.3.1, for the
strict notion and his big dg nerve, which his Proposition 3.3.2 identifies with the dg nerve up to
equivalence; README §2.2 transfers it along `C ⥤ pretr(C)`). -/
theorem isStable_dgNerve (C : Type w) [DGCategory k C] (hC : IsPretriangulated k C) :
    (dgNerve k C).IsStable := by
  sorry

/-- **The dg nerve detects quasi-equivalences out of a pretriangulated DG category**: `F` is a
quasi-equivalence exactly when `N_dg(F)` is fully faithful and essentially surjective on homotopy
categories. Without the hypothesis on `C` this fails for `k ≠ 0`: the inclusion of `k` into
`k ⊕ kε` with `ε` in cohomological degree `1` and `d = 0` is not a quasi-equivalence, but its dg
nerve is an isomorphism (README §2.3, Checks). -/
theorem isQuasiEquivalence_iff_mapDGNerve {C D : Type w} [DGCategory k C] [DGCategory k D]
    (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D)
    (hC : IsPretriangulated k C) :
    F.IsQuasiEquivalence ↔
      SSet.IsFullyFaithful F.mapDGNerve ∧ (SSet.mapHomotopyCategory F.mapDGNerve).EssSurj := by
  sorry

end TauCetiRoadmap.DGAndStableInfinityCategories
