module

public import Mathlib
public import TauCeti.Algebra.Homology.DerivedCategory.Bounded.Basic
public import TauCeti.Algebra.Homology.ModuleCat.Perfect.Basic
public import TauCeti.CategoryTheory.AlmostSplit.Basic
public import TauCeti.CategoryTheory.ObjectProperty.Approximation
public import TauCeti.CategoryTheory.ObjectProperty.Resolving.Basic
public import TauCeti.CategoryTheory.Preadditive.AdditiveClosure.Basic
public import TauCeti.CategoryTheory.Exact.ExtOrthogonal
import TauCeti.RingTheory.Noetherian.LinearMap

/-!
# Tilting theory: target signatures

`README.md` is definitive. These suggested signatures test the design and are not an
exhaustive checklist. The proofs marked `sorry` are roadmap targets.

T0.0a–c test the intrinsic definition, its transport, the ambient description of a
tilting complex and the stalk criterion. T2.1 compares the latter with the finite
module definition. T1.4 tests both ends of an almost split conflation. T2.2–3
test finite coresolutions and the correspondence on additive classes. Use
`ObjectProperty.wakamatsu` and
`ObjectProperty.isRightRejective_iff_forall_exists_isRightApproximation_and_mono`
for T1.3 and T4.1.

T3.0a tests Rickard's criterion and the image of the regular module. T3.0b tests
the existence criterion for bounded derived categories of finite modules.
T3.3 specializes to a module.
The formulas for the implementing bimodule and its inverse in T3.0c and T3.1–3
require the derived bimodule tensor and comparison with ordinary left modules
of DGAInfinity §5.1. T3.0c proves the K-flat tensor criterion for one-sided DG
modules. The right DG module adjunction alone is underived.

T3.0d tests the bounded factorization step once two realizations of the same
tilting pair are given. Constructing its standard factor uses the bimodule
tensor above. The unbounded canonical factor uses the DG endomorphism algebra,
truncation and derived extension of scalars of T3.0a. T3.0e records both twists
and tests the obstruction using different shift structures on the same functor.

T3.4–7 use the bounded cohomology comparison, the Ext classes, both torsion
sequences and the tilted heart. Identifying the inverse cohomology with Tor
as a functor with its outer module action uses the outer action on balanced Tor of
NoncommutativeFlatness §1.1 and the comparison in T3.4.
T0.0e tests the injective model and stalk criterion.
T3.8 transports T3.4–6 by Artin duality. We omit signatures for T3.8 because its
functors and module classes use the derived Artin duality to be constructed in T0.0e.
The Artin signatures take the base ring, algebra and module carriers in one universe.
-/

public section

namespace TauCetiRoadmap.RepresentationTheory.TiltingTheory

open CategoryTheory

universe w v u

variable {C : Type u} [Category.{v} C]

section TiltingObjects

open Limits

variable [HasZeroObject C] [HasShift C ℤ] [Preadditive C]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

/-- T0.0a. Self-orthogonality in every nonzero shift and classical generation.
The predicate makes sense already with the pretriangulated structure. -/
def IsTiltingObject (T : C) : Prop :=
  (∀ n : ℤ, n ≠ 0 → Subsingleton (T ⟶ T⟦n⟧)) ∧
    (ObjectProperty.singleton T).IsClassicalTriangulatedGenerator

/-- T0.0a. Triangle equivalences preserve and reflect tilting objects. -/
theorem isTiltingObject_map_iff [IsTriangulated C]
    {D : Type*} [Category* D] [HasZeroObject D] [HasShift D ℤ] [Preadditive D]
    [∀ n : ℤ, (shiftFunctor D n).Additive] [Pretriangulated D] [IsTriangulated D]
    (e : C ≌ D) [e.functor.CommShift ℤ] [e.functor.IsTriangulated] (T : C) :
    IsTiltingObject (e.functor.obj T) ↔ IsTiltingObject T := by
  sorry

open scoped CategoryTheory.Pretriangulated.Opposite in
/-- T0.0a. The canonical shift on the opposite category reverses degrees. -/
theorem isTiltingObject_op_iff [IsTriangulated C] (T : C) :
    IsTiltingObject (Opposite.op T) ↔ IsTiltingObject T := by
  sorry

end TiltingObjects

/-- T0.0b. The ambient thick closure is the finite-projective perfect subcategory.
Equality includes perfectness of the generator itself. -/
def IsTiltingComplex {A : Type u} [Ring A] [HasDerivedCategory.{v} (ModuleCat.{u} A)]
    (P : DerivedCategory (ModuleCat.{u} A)) : Prop :=
  (∀ n : ℤ, n ≠ 0 → Subsingleton (P ⟶ P⟦n⟧)) ∧
    (ObjectProperty.singleton P).triangEnvelope = TauCeti.DerivedDeRham.IsPerfect A

/-- T0.0b. Inside the thick subcategory of the regular stalk the ambient
criterion agrees with the intrinsic one. -/
theorem isTiltingComplex_iff_isTiltingObject {A : Type u} [Ring A]
    [HasDerivedCategory.{v} (ModuleCat.{u} A)]
    (P : (ObjectProperty.singleton ((DerivedCategory.singleFunctor _ 0).obj
      (ModuleCat.of A A))).triangEnvelope.FullSubcategory) :
    IsTiltingComplex P.obj ↔ IsTiltingObject P := by
  sorry

/-- T0.0c and T0.2. A finite coresolution by summands of finite sums of T. -/
def hasFiniteAddCoresolution [Preadditive C] [Limits.HasFiniteBiproducts C] (T M : C) : Prop :=
  (TauCeti.additiveClosure T).op.hasFiniteResolution (Opposite.op M)

/-- T0.0c. Over a general ring, perfectness of the stalk retains the requirement
of a resolution by finitely generated projectives. -/
theorem tiltingStalk_iff {A : Type u} [Ring A] [HasDerivedCategory.{v} (ModuleCat.{u} A)]
    (T : ModuleCat.{u} A) :
    IsTiltingComplex ((DerivedCategory.singleFunctor _ 0).obj T) ↔
      TauCeti.DerivedDeRham.IsPerfect A ((DerivedCategory.singleFunctor _ 0).obj T) ∧
      (∀ n : ℕ, Subsingleton (Abelian.Ext T T (n + 1))) ∧
      hasFiniteAddCoresolution T (ModuleCat.of A A) := by
  sorry

/-- T0.0c. If the projective dimension is at most d, one may choose
a coresolution of the regular module with at most d steps. -/
theorem exists_short_coresolution_of_tiltingStalk {A : Type u} [Ring A]
    [HasDerivedCategory.{v} (ModuleCat.{u} A)] (T : ModuleCat.{u} A)
    (hT : IsTiltingComplex ((DerivedCategory.singleFunctor _ 0).obj T))
    (d : ℕ) (hd : HasProjectiveDimensionLE T d) :
    ∃ m ≤ d, (TauCeti.additiveClosure T).op.hasFiniteResolutionOfLength m
      (Opposite.op (ModuleCat.of A A)) := by
  sorry

/-- T0.0e. Use an additive generator I of the finite injectives as the reference stalk. -/
def IsCotiltingComplex {A : Type u} [Ring A] [HasDerivedCategory.{v} (ModuleCat.{u} A)]
    (I : ModuleCat.{u} A) (Q : DerivedCategory (ModuleCat.{u} A)) : Prop :=
  (∀ n : ℤ, n ≠ 0 → Subsingleton (Q ⟶ Q⟦n⟧)) ∧
    (ObjectProperty.singleton Q).triangEnvelope =
      (ObjectProperty.singleton ((DerivedCategory.singleFunctor _ 0).obj I)).triangEnvelope

/-- T0.0e. Dual stalk criterion with the additive generator characterized by its summands. -/
theorem cotiltingStalk_iff {R A : Type u} [CommRing R] [IsArtinianRing R] [Ring A]
    [Algebra R A] [Module.Finite R A] [HasDerivedCategory.{v} (ModuleCat.{u} A)]
    (I M : ModuleCat.{u} A)
    (hI : ∀ X : ModuleCat.{u} A, TauCeti.additiveClosure I X ↔
      Module.Finite A X ∧ CategoryTheory.Injective X)
    (hM : Module.Finite A M) :
    IsCotiltingComplex I ((DerivedCategory.singleFunctor _ 0).obj M) ↔
      (∃ d : ℕ, HasInjectiveDimensionLE M d) ∧
      (∀ n : ℕ, Subsingleton (Abelian.Ext M M (n + 1))) ∧
      (TauCeti.additiveClosure M).hasFiniteResolution I := by
  sorry

section RelativeAlmostSplit

variable {A R : Type u} [Ring A] [CommRing R] [IsArtinianRing R]
  [Algebra R A] [Module.Finite R A]

/-- The conflations of the induced exact structure are ambient short exact sequences.
Both almost split properties quantify over morphisms in the full subcategory. -/
def IsRelativeAlmostSplit {P : ObjectProperty (FGModuleCat.{u} A)}
    (S : ShortComplex P.FullSubcategory) : Prop :=
  (S.map P.ι).ShortExact ∧ TauCeti.IsLeftAlmostSplit S.f ∧ TauCeti.IsRightAlmostSplit S.g

include R in
/-- T1.4: non-Ext-projective indecomposables end relative almost split sequences,
and non-Ext-injective indecomposables start them. Ext is computed in ambient modules. -/
theorem exists_relativeAlmostSplit (P : ObjectProperty (FGModuleCat.{u} A))
    [P.IsStableUnderRetracts] [P.IsClosedUnderExtensions]
    (hP : P.IsContravariantlyFinite ∧ P.IsCovariantlyFinite)
    (X : P.FullSubcategory) (hX : Indecomposable X.obj.obj) :
    ((∃ Y : P.FullSubcategory, ¬ Subsingleton (Abelian.Ext X.obj.obj Y.obj.obj 1)) →
      ∃ S : ShortComplex P.FullSubcategory, Nonempty (S.X₃ ≅ X) ∧ IsRelativeAlmostSplit S) ∧
    ((∃ Y : P.FullSubcategory, ¬ Subsingleton (Abelian.Ext Y.obj.obj X.obj.obj 1)) →
      ∃ S : ShortComplex P.FullSubcategory, Nonempty (S.X₁ ≅ X) ∧ IsRelativeAlmostSplit S) := by
  sorry

end RelativeAlmostSplit

section ClassicalTilting

open CategoryTheory.Abelian

variable {A : Type u} [Ring A]

/-- T2.1: finite generation, finite projective dimension, positive self-Ext vanishing,
and the generating coresolution are all explicit. -/
def IsClassicalTilting [IsNoetherianRing A] (T : ModuleCat.{u} A) : Prop :=
  Module.Finite A T ∧
  projectiveDimension T < ⊤ ∧
  (∀ n : ℕ, Subsingleton (Ext T T (n + 1))) ∧
  hasFiniteAddCoresolution T (ModuleCat.of A A)

/-- T2.1. Noetherianity permits the finite-module formulation of the stalk test. -/
theorem isClassicalTilting_iff_stalk [IsNoetherianRing A]
    [HasDerivedCategory.{v} (ModuleCat.{u} A)] (T : ModuleCat.{u} A) :
    IsClassicalTilting T ↔ IsTiltingComplex ((DerivedCategory.singleFunctor _ 0).obj T) := by
  sorry

/-- Perpendiculars here are inside finitely generated modules, with ambient module Ext. -/
def rightPerpFG (P : ObjectProperty (ModuleCat.{u} A)) :
    ObjectProperty (ModuleCat.{u} A) := fun N =>
  Module.Finite A N ∧ P.positiveExtRightOrthogonal N

/-- The left perpendicular in finitely generated modules, in every positive Ext degree. -/
def leftPerpFG (P : ObjectProperty (ModuleCat.{u} A)) :
    ObjectProperty (ModuleCat.{u} A) := fun M =>
  Module.Finite A M ∧ P.positiveExtLeftOrthogonal M

/-- T2.2, stated as a target in the Artin setting using the full finiteness hypotheses. -/
theorem finiteAddCoresolution_iff_leftPerp_rightPerp
    {R : Type u} [CommRing R] [IsArtinianRing R] [Algebra R A] [Module.Finite R A]
    [IsNoetherianRing A] (T M : ModuleCat.{u} A) (hT : IsClassicalTilting T) :
    hasFiniteAddCoresolution T M ↔
      leftPerpFG (rightPerpFG (TauCeti.additiveClosure T)) M := by
  sorry

/-- T2.3: the double perpendicular gives a bijection from additive tilting classes
to contravariantly finite resolving subcategories of finitely generated modules.
The same bound applies to the tilting module and every object of its image.
The abelian instance on finitely generated modules uses `IsNoetherianRing A`,
which the Artin hypotheses supply by `IsNoetherianRing.of_finite R A`. -/
theorem boundedTiltingCorrespondence
    {R : Type u} [CommRing R] [IsArtinianRing R] [Algebra R A] [Module.Finite R A]
    [IsNoetherianRing A] (n : ℕ) :
    Set.BijOn (fun Q => (leftPerpFG (rightPerpFG Q)).inverseImage (ModuleCat.isFG A).ι)
      {Q | ∃ T : ModuleCat.{u} A, IsClassicalTilting T ∧ HasProjectiveDimensionLE T n ∧
        Q = TauCeti.additiveClosure T}
      {P : ObjectProperty (FGModuleCat.{u} A) | P.IsARResolving ∧ P.IsContravariantlyFinite ∧
        ∀ X, P X → HasProjectiveDimensionLE X.obj n} := by
  sorry

section Rickard

variable {B : Type u} [Ring B]

/-- T3.0a. Existence of a triangle equivalence for arbitrary rings, using left modules. -/
theorem rickard_iff [HasDerivedCategory.{v} (ModuleCat.{u} A)]
    [HasDerivedCategory.{w} (ModuleCat.{u} B)] :
    (∃ e : DerivedCategory (ModuleCat.{u} B) ≌ DerivedCategory (ModuleCat.{u} A),
      ∃ _ : e.functor.CommShift ℤ, e.functor.IsTriangulated) ↔
    ∃ P : DerivedCategory (ModuleCat.{u} A), IsTiltingComplex P ∧
      Nonempty (Bᵐᵒᵖ ≃+* CategoryTheory.End P) := by
  sorry

/-- T3.0a. The forward construction takes the chosen tilting complex as input. -/
theorem exists_equivalence_of_tiltingComplex [HasDerivedCategory.{v} (ModuleCat.{u} A)]
    [HasDerivedCategory.{w} (ModuleCat.{u} B)]
    (P : DerivedCategory (ModuleCat.{u} A)) (hP : IsTiltingComplex P)
    (eB : Bᵐᵒᵖ ≃+* CategoryTheory.End P) :
    ∃ e : DerivedCategory (ModuleCat.{u} B) ≌ DerivedCategory (ModuleCat.{u} A),
      ∃ _ : e.functor.CommShift ℤ, e.functor.IsTriangulated ∧
        ∃ i : e.functor.obj ((DerivedCategory.singleFunctor _ 0).obj (ModuleCat.of B B)) ≅ P,
          ∀ b : Bᵐᵒᵖ, e.functor.map ((DerivedCategory.singleFunctor _ 0).map
            (ModuleCat.ofHom ((LinearMap.id : B →ₗ[B] B).smulRight b.unop))) ≫ i.hom =
              i.hom ≫ (eB b).asHom := by
  sorry

/-- T3.0b. The finite-module version with both rings left Noetherian. -/
theorem boundedRickard_iff [IsNoetherianRing A] [IsNoetherianRing B]
    [HasDerivedCategory.{v} (FGModuleCat.{u} A)]
    [HasDerivedCategory.{w} (FGModuleCat.{u} B)]
    [HasDerivedCategory.{u} (ModuleCat.{u} A)] :
    (∃ e : DerivedCategory.Bounded (FGModuleCat.{u} B) ≌
        DerivedCategory.Bounded (FGModuleCat.{u} A),
      ∃ _ : e.functor.CommShift ℤ, e.functor.IsTriangulated) ↔
    ∃ P : DerivedCategory (ModuleCat.{u} A), IsTiltingComplex P ∧
      Nonempty (Bᵐᵒᵖ ≃+* CategoryTheory.End P) := by
  sorry

section Standardness

open TauCeti.DerivedCategory.Bounded

/-- T3.0d. A pseudo-identity fixes every object and every map between
stalks in any one fixed degree. Its shift comparison is additional data. -/
def IsPseudoIdentity {D : Type*} [Category* D] [Abelian D] [HasDerivedCategory.{v} D]
    (H : DerivedCategory.Bounded D ⥤ DerivedCategory.Bounded D)
    [H.IsEquivalence] [H.CommShift ℤ] [H.IsTriangulated] : Prop :=
  ∃ h : ∀ X, H.obj X = X, ∀ (i : ℤ) (X Y : D)
    (f : (singleFunctor D i).obj X ⟶ (singleFunctor D i).obj Y),
      H.map f ≫ eqToHom (h _) = eqToHom (h _) ≫ f

/-- T3.0d. Compare the given equivalence F with a second realization G of
the same tilting pair. Applying this to the standard realization gives the
pseudo-identity factorization and hence objectwise agreement. -/
theorem factor_of_agreement_on_regular
    [IsNoetherianRing A] [IsNoetherianRing B]
    [HasDerivedCategory.{v} (FGModuleCat.{u} A)]
    [HasDerivedCategory.{w} (FGModuleCat.{u} B)]
    (F G : DerivedCategory.Bounded (FGModuleCat.{u} B) ≌
      DerivedCategory.Bounded (FGModuleCat.{u} A))
    [F.functor.CommShift ℤ] [F.functor.IsTriangulated]
    [G.functor.CommShift ℤ] [G.functor.IsTriangulated]
    (e : F.functor.obj ((singleFunctor _ 0).obj (FGModuleCat.of B B)) ≅
      G.functor.obj ((singleFunctor _ 0).obj (FGModuleCat.of B B)))
    (h : ∀ f : FGModuleCat.of B B ⟶ FGModuleCat.of B B,
      F.functor.map ((singleFunctor _ 0).map f) ≫ e.hom =
        e.hom ≫ G.functor.map ((singleFunctor _ 0).map f)) :
    ∃ H : DerivedCategory.Bounded (FGModuleCat.{u} B) ≌ DerivedCategory.Bounded (FGModuleCat.{u} B),
      ∃ _ : H.functor.CommShift ℤ, ∃ _ : H.functor.IsTriangulated,
        IsPseudoIdentity H.functor ∧
        ∃ η : F.functor ≅ H.functor ⋙ G.functor, NatTrans.CommShift η.hom ℤ := by
  sorry

open scoped Polynomial in
/-- T3.0e. The identity has a second exact shift structure, inequivalent to
the ordinary one. Standard pseudo-identities are triangle-isomorphic to the
ordinary identity, so this gives the obstruction to standardness. -/
theorem truncatedPolynomial_shift_twist (k : Type u) [Field k] (n : ℕ)
    (h : (Nat.card k = 2 ∧ n = 3) ∨ n = 7)
    [HasDerivedCategory.{v} (FGModuleCat.{u}
      (k[X] ⧸ Ideal.span {(Polynomial.X : k[X]) ^ n}))] :
    let I := Ideal.span {(Polynomial.X : k[X]) ^ n}
    let R := k[X] ⧸ I
    let x : R := Ideal.Quotient.mk I Polynomial.X
    let D := DerivedCategory.Bounded (FGModuleCat.{u} R)
    ∃ c : (𝟭 D).CommShift ℤ, (𝟭 D).IsTriangulated ∧
      (∀ X : D, ((𝟭 D).commShiftIso (1 : ℤ)).hom.app X =
        (1 + x ^ (n - 2)) • 𝟙 (X⟦(1 : ℤ)⟧)) ∧
      ¬ ∃ η : 𝟭 D ≅ 𝟭 D, @NatTrans.CommShift _ _ _ _ _ _ η.hom ℤ _ _ _ c
        (Functor.CommShift.id D) := by
  sorry

end Standardness

end Rickard

open scoped ModuleCat.Algebra in
/-- T3.2: the opposite endomorphism ring of any finite module over an Artin algebra
is Noetherian. This supplies the instance used by the bounded derived category. -/
theorem isNoetherianRing_opEnd (R : Type u) [CommRing R] [IsArtinianRing R]
    [Algebra R A] [Module.Finite R A] (T : FGModuleCat.{u} A) :
    IsNoetherianRing (Module.End A T)ᵐᵒᵖ := by
  change IsNoetherianRing (Module.End A T.obj)ᵐᵒᵖ
  let : Module.Finite A T.obj := T.property
  let : Module.Finite R T.obj := Module.Finite.trans A T.obj
  let : Module.Finite R (Module.End A T.obj) := inferInstance
  exact IsNoetherianRing.of_finite R _

/-- T3.3: the bounded triangle equivalence in the tensor direction carries the regular
left module over the opposite endomorphism ring to the given tilting module.
Use the caller’s derived-category instances. The two Noetherian instances are supplied
by `IsNoetherianRing.of_finite` and `isNoetherianRing_opEnd`. -/
theorem boundedTiltingEquivalence
    {R : Type u} [CommRing R] [IsArtinianRing R] [Algebra R A] [Module.Finite R A]
    (T : FGModuleCat.{u} A) [IsNoetherianRing A] [IsNoetherianRing (Module.End A T)ᵐᵒᵖ]
    [HasDerivedCategory.{v} (FGModuleCat.{u} A)]
    [HasDerivedCategory.{w} (FGModuleCat.{u} (Module.End A T)ᵐᵒᵖ)]
    (hT : IsClassicalTilting T.obj) :
    let B := (Module.End A T)ᵐᵒᵖ
    ∃ e : DerivedCategory.Bounded (FGModuleCat.{u} B) ≌ DerivedCategory.Bounded (FGModuleCat.{u} A),
      ∃ _ : e.functor.CommShift ℤ, e.functor.IsTriangulated ∧
        Nonempty (e.functor.obj ((TauCeti.DerivedCategory.Bounded.singleFunctor _ 0).obj
          (FGModuleCat.of B B)) ≅ (TauCeti.DerivedCategory.Bounded.singleFunctor _ 0).obj T) := by
  sorry

end ClassicalTilting

section Concentration

open Limits TauCeti.DerivedCategory.Bounded

variable {D : Type*} [Category* D] [Abelian C] [Abelian D]
  [HasDerivedCategory.{w} C] [HasDerivedCategory D]

/-- T3.4. Apply the derived functor to stalks and take cohomology in degree i. -/
noncomputable def stalkCohomology
    (F : DerivedCategory.Bounded C ⥤ DerivedCategory.Bounded D) (i : ℤ) : C ⥤ D :=
  singleFunctor C 0 ⋙ F ⋙ DerivedCategory.Bounded.ι ⋙ DerivedCategory.homologyFunctor D i

/-- T3.4. A stalk belongs to this class if its image has cohomology only
in degree i. The zero object is in every class. -/
def concentrationClass (F : DerivedCategory.Bounded C ⥤ DerivedCategory.Bounded D)
    (i : ℤ) : ObjectProperty C := fun X =>
  ∀ j : ℤ, j ≠ i → IsZero ((stalkCohomology F j).obj X)

variable (e : DerivedCategory.Bounded C ≌ DerivedCategory.Bounded D)
  [e.functor.CommShift ℤ] [e.functor.IsTriangulated]

/-- T3.4. The restricted functors are naturally the indicated cohomology
functors in opposite degrees. For derived Hom and derived tensor these are
Miyashita's Ext and Tor functors. -/
theorem concentrationEquivalence (i : ℤ) :
    let P := concentrationClass e.functor i
    let Q := concentrationClass e.inverse (-i)
    ∃ E : P.FullSubcategory ≌ Q.FullSubcategory,
      Nonempty (E.functor ⋙ Q.ι ≅ P.ι ⋙ stalkCohomology e.functor i) ∧
      Nonempty (E.inverse ⋙ P.ι ≅ Q.ι ⋙ stalkCohomology e.inverse (-i)) := by
  sorry

/-- T3.5. The amplitude of the equivalence from a two-term tilting
complex gives the torsion pairs, with the order reversed on the other side. -/
theorem torsionTheories_of_twoTerm
    (h : ∀ (X : C) (i : ℤ), i ≠ 0 → i ≠ 1 → IsZero ((stalkCohomology e.functor i).obj X)) :
    let T := concentrationClass e.functor 0
    let F := concentrationClass e.functor 1
    let U := concentrationClass e.inverse (-1)
    let V := concentrationClass e.inverse 0
    Abelian.TorsionTheory T F ∧ Abelian.TorsionTheory U V ∧
      (∀ M : C, ∃ S : ShortComplex C, S.X₂ = M ∧ S.ShortExact ∧ T S.X₁ ∧ F S.X₃) ∧
      (∀ N : D, ∃ S : ShortComplex D, S.X₂ = N ∧ S.ShortExact ∧ U S.X₁ ∧ V S.X₃) := by
  sorry

/-- T3.7. The transported heart is the HRS tilt with the torsion-free
class shifted by one. -/
theorem mem_tiltedHeart_iff
    (h : ∀ (X : C) (i : ℤ), i ≠ 0 → i ≠ 1 → IsZero ((stalkCohomology e.functor i).obj X))
    (K : DerivedCategory.Bounded C) :
    (singleFunctor D 0 ⋙ e.inverse).essImage K ↔
      (∀ j : ℤ, j ≠ -1 → j ≠ 0 → IsZero ((DerivedCategory.homologyFunctor C j).obj K.obj)) ∧
      concentrationClass e.functor 1 ((DerivedCategory.homologyFunctor C (-1)).obj K.obj) ∧
      concentrationClass e.functor 0 ((DerivedCategory.homologyFunctor C 0).obj K.obj) := by
  sorry

end Concentration

section Miyashita

variable {A : Type u} [Ring A] [IsNoetherianRing A]

/-- T3.4. Degree-zero Ext is included in the vanishing test when i is positive. -/
def miyashitaExtClass (T : FGModuleCat.{u} A) (i : ℕ) : ObjectProperty (FGModuleCat.{u} A) :=
  fun M => ∀ j : ℕ, j ≠ i → Subsingleton (Abelian.Ext T.obj M.obj j)

open TauCeti.DerivedCategory.Bounded in
/-- T3.4. For the equivalence sending the regular stalk to T, the inverse
concentration classes agree with the Ext classes, including degree zero. -/
theorem concentrationClass_eq_miyashitaExtClass
    {B : Type u} [Ring B] [IsNoetherianRing B]
    [HasDerivedCategory.{v} (FGModuleCat.{u} A)]
    [HasDerivedCategory.{w} (FGModuleCat.{u} B)]
    (T : FGModuleCat.{u} A)
    (e : DerivedCategory.Bounded (FGModuleCat.{u} B) ≌ DerivedCategory.Bounded (FGModuleCat.{u} A))
    [e.functor.CommShift ℤ] [e.functor.IsTriangulated]
    (hT : e.functor.obj ((singleFunctor _ 0).obj (FGModuleCat.of B B)) ≅ (singleFunctor _ 0).obj T)
    (i : ℕ) : concentrationClass e.inverse (i : ℤ) = miyashitaExtClass T i := by
  sorry

/-- T3.6. Over a left Noetherian ring the Brenner–Butler source torsion pair
and its decomposing short exact sequences restrict to finitely generated modules. -/
theorem brennerButler_torsion
    (T : FGModuleCat.{u} A) (hT : IsClassicalTilting T.obj)
    (hd : HasProjectiveDimensionLE T.obj 1) :
    Abelian.TorsionTheory (miyashitaExtClass T 0) (miyashitaExtClass T 1) ∧
    ∀ M : FGModuleCat.{u} A, ∃ S : ShortComplex (FGModuleCat.{u} A), S.X₂ = M ∧
      S.ShortExact ∧ miyashitaExtClass T 0 S.X₁ ∧ miyashitaExtClass T 1 S.X₃ := by
  sorry

end Miyashita

end TauCetiRoadmap.RepresentationTheory.TiltingTheory
