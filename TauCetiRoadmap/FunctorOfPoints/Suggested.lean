module

public import Mathlib
public import TauCeti.Algebra.Category.CommAlgCat.Fppf

/-!
# The functor of points: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`. This file states headline targets of the roadmap against the pinned Mathlib and
Tau Ceti, each admitted with `sorry`, together with the definitions with real bodies that they
need. An equivalence of categories is stated through the property that characterizes its
essential image, rather than by admitting a data-valued definition.

The affine site is `(CommAlgCat R)ᵒᵖ`; its presheaves have domain `(CommAlgCat R)ᵒᵖᵒᵖ`, so they
are covariant in the test algebra.

Headline targets of the roadmap that are not statable at the pins:

* §3.1: `tangentSpaceEquivDifferentials` and `tangentSpaceEquivZariski` require the `A`-module
  structure on `tangentSpace`, which is itself a target of §3.1;
* §3.2: `formallySmooth_iff_points` requires the scheme-level `FormallySmooth` predicate supplied
  by SchemeAndStackFoundations §4.1;
* §6.3: `moduleEquivQuasicoherent`, and §6.4: `Module.isEquivalence_pullback_of_isLocallyBijective`,
  require the carrier `Module F` of §6.1 and its pullback functor.
-/

public section

namespace TauCetiRoadmap.FunctorOfPoints

open CategoryTheory Opposite AlgebraicGeometry Limits

universe u

/-! ## Layer 0: affine test sites and the points functor -/

variable (R : Type u) [CommRing R]

/-- The Zariski topology on the affine site `(CommAlgCat R)ᵒᵖ`, induced along `algSpec` from
the big Zariski topology on schemes over `Spec R` (§0.1). -/
noncomputable def zariskiTopology : GrothendieckTopology (CommAlgCat.{u} R)ᵒᵖ :=
  (algSpec (CommRingCat.of R)).inducedTopology
    (Scheme.zariskiTopology.over (Spec (CommRingCat.of R)))

/-- The points functor (§0.2): a scheme `X` over `Spec R` goes to the presheaf
`A ↦ (Spec A ⟶ X over Spec R)` on the affine site. -/
noncomputable def pointsFunctor :
    Over (Spec (CommRingCat.of R)) ⥤ ((CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u) :=
  yoneda ⋙ (Functor.whiskeringLeft _ _ _).obj (algSpec (CommRingCat.of R)).op

variable {R}

/-- A morphism of schemes over `Spec R` is determined by its action on `A`-points (§0.2). -/
theorem pointsFunctor_faithful : (pointsFunctor R).Faithful := by
  sorry

/-- Every natural transformation of points functors comes from a morphism of schemes over
`Spec R` (§0.2). -/
theorem pointsFunctor_full : (pointsFunctor R).Full := by
  sorry

/-! ## Layer 1: open and closed subfunctors -/

/-- A subfunctor `G ⊆ F` is open (§1.2) if at every point `x ∈ F(A)` there is an ideal
`I ⊆ A` such that `F(φ) x ∈ G(B)` exactly when `φ(I)` generates the unit ideal of `B`; that is,
the pullback of `G` along `x` is `D(I)`. -/
def IsOpenSubfunctor {F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u} (G : Subfunctor F) : Prop :=
  ∀ (A : CommAlgCat.{u} R) (x : F.obj (op (op A))), ∃ I : Ideal A,
    ∀ (B : CommAlgCat.{u} R) (φ : A ⟶ B),
      F.map φ.op.op x ∈ G.obj (op (op B)) ↔ Ideal.map φ.hom.toRingHom I = ⊤

/-- A subfunctor `G ⊆ F` is closed (§1.2) if at every point `x ∈ F(A)` there is an ideal
`I ⊆ A` such that `F(φ) x ∈ G(B)` exactly when `φ` kills `I`; that is, the pullback of `G`
along `x` is `V(I)`. -/
def IsClosedSubfunctor {F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u} (G : Subfunctor F) : Prop :=
  ∀ (A : CommAlgCat.{u} R) (x : F.obj (op (op A))), ∃ I : Ideal A,
    ∀ (B : CommAlgCat.{u} R) (φ : A ⟶ B),
      F.map φ.op.op x ∈ G.obj (op (op B)) ↔ ∀ a ∈ I, φ.hom a = 0

/-- A family of subfunctors is Zariski-jointly surjective (§1.3) if every point `x ∈ F(A)`
lies, after restriction to the members of some Zariski cover of `A`, in one of the `U i`. -/
def JointlySurjectiveZariski {F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u} {ι : Type u}
    (U : ι → Subfunctor F) : Prop :=
  ∀ (A : CommAlgCat.{u} R) (x : F.obj (op (op A))),
    Sieve.generate (fun B (φ : B ⟶ op A) => ∃ i, F.map φ.op x ∈ (U i).obj (op B)) ∈
      zariskiTopology R (op A)

/-- A morphism `f : Y ⟶ X` over `Spec R` is an open immersion iff `pointsFunctor f` is, up to
an isomorphism of its source, the inclusion of an open subfunctor (§1.3). The isomorphism must
identify `pointsFunctor f` with the inclusion itself. -/
theorem IsOpenImmersion.iff_pointsFunctor {X Y : Over (Spec (CommRingCat.of R))} (f : Y ⟶ X) :
    IsOpenImmersion f.left ↔
      ∃ G : Subfunctor ((pointsFunctor R).obj X), IsOpenSubfunctor G ∧
        ∃ e : (pointsFunctor R).obj Y ≅ G.toFunctor,
          (pointsFunctor R).map f = e.hom ≫ G.ι := by
  sorry

/-- A morphism `f : Y ⟶ X` over `Spec R` is a closed immersion iff `pointsFunctor f` is, up to
an isomorphism of its source, the inclusion of a closed subfunctor (§1.3). -/
theorem IsClosedImmersion.iff_pointsFunctor {X Y : Over (Spec (CommRingCat.of R))}
    (f : Y ⟶ X) :
    IsClosedImmersion f.left ↔
      ∃ G : Subfunctor ((pointsFunctor R).obj X), IsClosedSubfunctor G ∧
        ∃ e : (pointsFunctor R).obj Y ≅ G.toFunctor,
          (pointsFunctor R).map f = e.hom ≫ G.ι := by
  sorry

/-! ## Layer 2: the front door -/

/-- A presheaf on the affine site is locally representable (§2.1) if it is a Zariski sheaf
with a Zariski-jointly surjective family of open subfunctors, each representable. -/
structure IsLocallyRepresentable (F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u) : Prop where
  isSheaf : Presheaf.IsSheaf (zariskiTopology R) F
  exists_cover : ∃ (ι : Type u) (U : ι → Subfunctor F),
    (∀ i, IsOpenSubfunctor (U i)) ∧ (∀ i, (U i).toFunctor.IsRepresentable) ∧
      JointlySurjectiveZariski U

variable (R) in
/-- The full subcategory of Zariski sheaves on the affine site whose underlying presheaves are
locally representable (§2.1); the target of the front-door equivalence `schemeEquiv`. -/
abbrev LocallyRepresentable :=
  ObjectProperty.FullSubcategory fun F : Sheaf (zariskiTopology R) (Type u) =>
    IsLocallyRepresentable F.obj

/-- The points functor of a scheme over `Spec R` is locally representable (§2.2). -/
theorem pointsFunctor_isLocallyRepresentable (X : Over (Spec (CommRingCat.of R))) :
    IsLocallyRepresentable ((pointsFunctor R).obj X) := by
  sorry

/-- The locally representable presheaves are exactly those isomorphic to the points functor of
a scheme over `Spec R` (§2.2). With `pointsFunctor_full` and `pointsFunctor_faithful` this is
the equivalence `schemeEquiv`. -/
theorem isLocallyRepresentable_iff (F : (CommAlgCat.{u} R)ᵒᵖᵒᵖ ⥤ Type u) :
    IsLocallyRepresentable F ↔
      ∃ X : Over (Spec (CommRingCat.of R)), Nonempty ((pointsFunctor R).obj X ≅ F) := by
  sorry

/-! ## Layer 4: valuative criteria in points form -/

/-- A quasi-compact morphism is universally closed iff its base changes to the affine spaces
`𝔸ⁿ_Y` are closed (§4.2; Stacks Lemma 32.14.2, 05JX). -/
theorem universallyClosed_iff_isClosedMap_affineSpace {X Y : Scheme.{u}} (f : X ⟶ Y)
    [QuasiCompact f] :
    UniversallyClosed f ↔
      ∀ n : ℕ, IsClosedMap (pullback.snd f (𝔸(ULift.{u} (Fin n); Y) ↘ Y)) := by
  sorry

/-- Over a locally Noetherian base, a morphism of finite type is universally closed iff every
valuative square with a discrete valuation ring has a lift (§4.2; Stacks Lemma 32.15.4,
05JY). -/
theorem universallyClosed_iff_dvr {X Y : Scheme.{u}} (f : X ⟶ Y)
    [IsLocallyNoetherian Y] [LocallyOfFiniteType f] [QuasiCompact f] :
    UniversallyClosed f ↔
      ∀ (S : ValuativeCommSq f) [IsDiscreteValuationRing S.R], S.commSq.HasLift := by
  sorry

/-! ## Layer 5: moduli-flavoured representability -/

/-- The Grassmannian functor of rank-`k` projective quotients of a finite module is locally
representable (§5.2). -/
theorem Module.Grassmannian.isLocallyRepresentable (M : Type u) [AddCommGroup M] [Module R M]
    [Module.Finite R M] (k : ℕ) :
    IsLocallyRepresentable
      (unopUnop (CommAlgCat.{u} R) ⋙ Module.Grassmannian.functor (R := R) (M := M) k) := by
  sorry

end TauCetiRoadmap.FunctorOfPoints
