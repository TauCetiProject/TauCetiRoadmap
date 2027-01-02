module

public import Mathlib.AlgebraicGeometry.Geometrically.Connected
public import Mathlib.AlgebraicGeometry.Morphisms.Immersion
public import TauCeti.AlgebraicGeometry.AbelianVariety.Basic
public import TauCeti.AlgebraicGeometry.Morphisms.Projective.Basic
public import TauCeti.AlgebraicGeometry.Neron.GroupLaw
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.Scaling
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic

/-!
# Néron models and heights: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need.

A *base* is a finite field `k` of characteristic `p` and a scheme `X` with `π : X ⟶ Spec k`
smooth of relative dimension one, projective (Tau Ceti's `IsProjective`) and geometrically
connected; `X` is then integral, and the binder `[IsIntegral X]` that Mathlib's function field
`X.functionField` needs adds no hypothesis. The headline theorems, all stated below:

* covers étale over the torus (README 1.1(d)(i)): every nonempty open `U` of a base contains the
  full preimage of the torus `𝔾_m ⊂ ℙ¹_(𝔽_p)` under a finite flat morphism `X ⟶ ℙ¹_(𝔽_p)` that is
  étale over the torus, `exists_cover_etale_over_torus`;
* places of large degree (README 1.1(d)(ii) and (ii′)): `exists_place_card_residueField_gt` on a
  base, the form in which the formal library states it, and
  `exists_closedPoint_card_residueField_gt` on every scheme of finite type over a finite field, from
  which the first follows (the generic point of a base lies in every nonempty open set and is not
  closed);
* Néron models over a base (README 2.2(b)): clause (2), H-quasi-projectivity given the resolution
  statement `(R₀)_k`, `neronModel_isHQuasiProjective`; clause (3), an abelian scheme over an open
  set containing the generic point, `neronModel_exists_open_abelian`; clause (4), points over
  discrete valuation rings of ramification index one, `neronModel_existsUnique_extend_dvr`;
* identity models (README 2.3(c)): `exists_identityModel`.

Clause (1) of README 2.2(b), existence of the Néron model, is NeronModelsAndSemistableAbelianVarieties
§1.9 over every connected Dedekind scheme, stated there; it is not restated here. A Néron model is
Tau Ceti's marked model `TauCeti.AlgebraicGeometry.Neron.NeronModel` relative to the generic point;
its commutative group law is Tau Ceti's `NeronModel.grpObj`, and the README (2.2(a)) shows that
these are the Néron models of the roadmap's definition.

A roadmap file cannot import another, so three definitions of suppliers are restated here with
their bodies: the H-projective and H-quasi-projective morphisms `IsHProjective` and
`IsHQuasiProjective` (Stacks, Definitions 29.44.1 (2) and 29.41.1 (2)), with `ℙⁿ_S` the product of
`S` with `Proj ℤ[x₀, …, xₙ]`, `ℤ` lifted to the universe of `S`; and the resolution statement
`ResolutionByProjectiveModifications k`, the statement `(R₀)_k` of ResolutionInPositiveCharacteristic
§8.1, in that roadmap's form. The generic point of an integral scheme, with source the spectrum of
the function field, is `genericSpec`.

The definitions of Layer 3 (invariant differentials, the Lie bundle, the Euler characteristic and
the volumes) carry no headline theorem of this roadmap; they and every API statement and Check stay
in the README.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits AlgebraicGeometry
open scoped MonObj Obj

attribute [local instance] MvPolynomial.gradedAlgebra

namespace TauCetiRoadmap.NeronModelsAndHeights

universe u

/-! ## Conventions -/

/-- The generic point `η : Spec K ⟶ X` of an integral scheme `X`, with `K = X.functionField` the
stalk at the generic point: the canonical morphism from the spectrum of the stalk (Mathlib
`AlgebraicGeometry.Scheme.fromSpecStalk`), with its source written as the spectrum of the field
`K`, over which abelian varieties over `K` live. -/
def genericSpec (X : Scheme.{u}) [IsIntegral X] : Spec (.of X.functionField) ⟶ X :=
  X.fromSpecStalk (genericPoint X)

/-- `f : X ⟶ Y` is *H-projective* when, for some `n`, it factors as a closed immersion into
`ℙⁿ_Y = Y × Proj ℤ[x₀, …, xₙ]` followed by the projection (Stacks, Definition 29.44.1 (2),
tag 01W8). -/
def IsHProjective {X Y : Scheme.{u}} (f : X ⟶ Y) : Prop :=
  ∃ (n : ℕ) (i : X ⟶ Y ⨯ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) (ULift.{u} ℤ))),
    IsClosedImmersion i ∧ i ≫ prod.fst = f

/-- `f : X ⟶ Y` is *H-quasi-projective* when, for some `n`, it factors as a quasi-compact
immersion into `ℙⁿ_Y` followed by the projection (Stacks, Definition 29.41.1 (2), tag 01VW). -/
def IsHQuasiProjective {X Y : Scheme.{u}} (f : X ⟶ Y) : Prop :=
  ∃ (n : ℕ) (i : X ⟶ Y ⨯ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) (ULift.{u} ℤ))),
    IsImmersion i ∧ QuasiCompact i ∧ i ≫ prod.fst = f

/-- The resolution statement `(R₀)_k` of ResolutionInPositiveCharacteristic §8.1: every integral
scheme `Y` projective over `k` with a nonempty open `U` smooth over `k` receives an H-projective
dominant morphism from an integral scheme smooth over `k` that is an isomorphism over `U`. -/
def ResolutionByProjectiveModifications (k : Type u) [Field k] : Prop :=
  ∀ (Y : Scheme.{u}) [IsIntegral Y] [Y.Over (Spec (.of k))] [Y.IsProjectiveOver k]
    (U : Y.Opens), (U : Set Y).Nonempty → Smooth (U.ι ≫ Y ↘ Spec (.of k)) →
    ∃ (Z : Scheme.{u}) (_ : IsIntegral Z) (f : Z ⟶ Y),
      Smooth (f ≫ Y ↘ Spec (.of k)) ∧ IsHProjective f ∧ IsDominant f ∧ IsIso (f ∣_ U)

/-! ## Layer 1: The projective line over `𝔽_p` and tools on bases -/

/-- **Covers étale over the torus** (README 1.1(d)(i)). For a base `π : X ⟶ Spec k` over a finite
field of characteristic `p` and a nonempty open `U ⊆ X`, there is a finite flat morphism
`f : X ⟶ ℙ¹_(𝔽_p)` (a cover of bases) such that the preimage of the torus `Spec 𝔽_p[T, T⁻¹]` under
`f`, embedded in `X` by the first projection of the fibre product, lies in `U` and contains the
generic point (a window of the base), and the second projection, from that preimage to the torus,
is étale. The route takes Kedlaya's finite projections (PadicDifferentialEquationsAndRigidCohomology
§RD.5.6); `𝔽_p` is lifted to the universe of `X`. -/
theorem exists_cover_etale_over_torus (p : ℕ) [Fact p.Prime] (k : Type u) [Field k] [Finite k]
    [CharP k p] (X : Scheme.{u}) (π : X ⟶ Spec (.of k)) [SmoothOfRelativeDimension 1 π]
    [TauCeti.AlgebraicGeometry.IsProjective π] [GeometricallyConnected π] [IsIntegral X]
    (U : X.Opens) (hU : (U : Set X).Nonempty) :
    ∃ f : X ⟶ TauCeti.AlgebraicGeometry.projectiveLine (ULift.{u} (ZMod p)),
      IsFinite f ∧ Flat f ∧
      Set.range (pullback.fst f
        (TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion (ULift.{u} (ZMod p)))) ⊆ U ∧
      genericPoint X ∈ Set.range (pullback.fst f
        (TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion (ULift.{u} (ZMod p)))) ∧
      Etale (pullback.snd f
        (TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion (ULift.{u} (ZMod p)))) := by
  sorry

/-- **Places of large degree on a base** (README 1.1(d)(ii)). For a base `π : X ⟶ Spec k` over a
finite field of characteristic `p`, every nonempty open `U ⊆ X` and every `n`, some closed point
`v ∈ U` has residue field with more than `pⁿ` elements, that is `deg v > n`. This is the form in
which the formal library states it; it follows from `exists_closedPoint_card_residueField_gt`,
applied to `π`, which is of finite type, and to the generic point of `X`, which lies in `U` and is not
closed, `X` having dimension one. -/
theorem exists_place_card_residueField_gt (p : ℕ) [Fact p.Prime] (k : Type u) [Field k]
    [Finite k] [CharP k p] (X : Scheme.{u}) (π : X ⟶ Spec (.of k))
    [SmoothOfRelativeDimension 1 π] [TauCeti.AlgebraicGeometry.IsProjective π]
    [GeometricallyConnected π] [IsIntegral X] (U : X.Opens) (hU : (U : Set X).Nonempty)
    (n : ℕ) :
    ∃ v ∈ U, IsClosed ({v} : Set X) ∧ p ^ n < Nat.card (X.residueField v) := by
  sorry

/-- **Closed points of large degree** (README 1.1(d)(ii′)). For a scheme `Y` of finite type over a
finite field of characteristic `p`, an open `V ⊆ Y` containing a point that is not closed, and
every `n`, some closed point `y ∈ V` has residue field with more than `pⁿ` elements. -/
theorem exists_closedPoint_card_residueField_gt (p : ℕ) [Fact p.Prime] (F : Type u) [Field F]
    [Finite F] [CharP F p] (Y : Scheme.{u}) (g : Y ⟶ Spec (.of F)) [LocallyOfFiniteType g]
    [QuasiCompact g] (V : Y.Opens) (y₀ : Y) (hy₀ : y₀ ∈ V) (hnc : ¬ IsClosed ({y₀} : Set Y))
    (n : ℕ) :
    ∃ y ∈ V, IsClosed ({y} : Set Y) ∧ p ^ n < Nat.card (Y.residueField y) := by
  sorry

/-! ## Layer 2: Néron models and identity models over a base -/

/-- **H-quasi-projectivity of Néron models** (README 2.2(b)(2)). Given the resolution statement
`(R₀)_k` of ResolutionInPositiveCharacteristic §8.1 for the constant field `k` of a base `X`, every
Néron model of every abelian variety over the function field of `X` is H-quasi-projective over `X`.
-/
theorem neronModel_isHQuasiProjective (k : Type u) [Field k] [Finite k] (X : Scheme.{u})
    (π : X ⟶ Spec (.of k)) [SmoothOfRelativeDimension 1 π]
    [TauCeti.AlgebraicGeometry.IsProjective π] [GeometricallyConnected π] [IsIntegral X]
    (hR : ResolutionByProjectiveModifications k)
    (A : TauCeti.AlgebraicGeometry.AbelianVariety X.functionField)
    (N : TauCeti.AlgebraicGeometry.Neron.NeronModel (genericSpec X) A.toOver) :
    IsHQuasiProjective N.model.hom := by
  sorry

/-- **Abelian reduction over an open set** (README 2.2(b)(3)). For a base `X`, an abelian variety
`A` over its function field and a Néron model `N` of `A`, there is an open `U ⊆ X` containing the
generic point over which `N` is an abelian scheme, H-projective over `U`: the base change of `N` to
`U` is H-projective with geometrically connected fibres (it is smooth, as `N` is). -/
theorem neronModel_exists_open_abelian (k : Type u) [Field k] [Finite k] (X : Scheme.{u})
    (π : X ⟶ Spec (.of k)) [SmoothOfRelativeDimension 1 π]
    [TauCeti.AlgebraicGeometry.IsProjective π] [GeometricallyConnected π] [IsIntegral X]
    (A : TauCeti.AlgebraicGeometry.AbelianVariety X.functionField)
    (N : TauCeti.AlgebraicGeometry.Neron.NeronModel (genericSpec X) A.toOver) :
    ∃ U : X.Opens, genericPoint X ∈ U ∧
      IsHProjective (pullback.snd N.model.hom U.ι) ∧
      GeometricallyConnected (pullback.snd N.model.hom U.ι) := by
  sorry

/-- **Points over discrete valuation rings of ramification index one** (README 2.2(b)(4)). Let `N`
be a Néron model over a base `X`, `v` a closed point, `R` a discrete valuation ring with fraction
field `F`, and `φ : O_(X,v) → R` a ring map under which the maximal ideal of `O_(X,v)` generates the
maximal ideal of `R`. Let `s : Spec R ⟶ X` be `Spec φ` followed by `Spec O_(X,v) ⟶ X`. Every point
of `N` over `F` lying over `s` extends uniquely to a point of `N` over `R` lying over `s`: the map
`N(s) → N(t)` from the `R`-points over `s` to the `F`-points over the induced `t` is bijective. -/
theorem neronModel_existsUnique_extend_dvr (k : Type u) [Field k] [Finite k] (X : Scheme.{u})
    (π : X ⟶ Spec (.of k)) [SmoothOfRelativeDimension 1 π]
    [TauCeti.AlgebraicGeometry.IsProjective π] [GeometricallyConnected π] [IsIntegral X]
    (A : TauCeti.AlgebraicGeometry.AbelianVariety X.functionField)
    (N : TauCeti.AlgebraicGeometry.Neron.NeronModel (genericSpec X) A.toOver)
    (v : X) (hv : IsClosed ({v} : Set X))
    (R : Type u) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (F : Type u) [Field F] [Algebra R F] [IsFractionRing R F]
    (φ : X.presheaf.stalk v →+* R)
    (hφ : (IsLocalRing.maximalIdeal (X.presheaf.stalk v)).map φ = IsLocalRing.maximalIdeal R)
    (g : Spec (.of F) ⟶ N.model.left)
    (hg : g ≫ N.model.hom = Spec.map (CommRingCat.ofHom (algebraMap R F)) ≫
      Spec.map (CommRingCat.ofHom φ) ≫ X.fromSpecStalk v) :
    ∃! f : Spec (.of R) ⟶ N.model.left,
      f ≫ N.model.hom = Spec.map (CommRingCat.ofHom φ) ≫ X.fromSpecStalk v ∧
      Spec.map (CommRingCat.ofHom (algebraMap R F)) ≫ f = g := by
  sorry

/-- **Identity models** (README 2.3(c)). For a Néron model `N` of an abelian variety `A` over the
function field of a base `X`, with its commutative group law (Tau Ceti `NeronModel.grpObj`), there
are a commutative group `G` over `X`, smooth, separated and quasi-compact with geometrically
connected fibres, and a homomorphism `i : G ⟶ N` that is an open immersion, such that:

* `G` is H-quasi-projective over `X` whenever `N` is;
* the generic fibre of `G` is `A`: an isomorphism of groups `c : A ≅ η^*G` compatible with `i` and
  the marking of `N` (the cartesian arrow of README 2.3(b));
* finite index: finitely many sections of `N` represent every coset of the image of the sections of
  `G`, so that `G(X) → N(X) = A(K)` is injective with finite cokernel;
* unique extension: for every smooth, separated, quasi-compact commutative group `H` over `X` with
  geometrically connected fibres, every homomorphism `η^*H ⟶ A` is the generic fibre of exactly
  one homomorphism `H ⟶ G`, read through `i` and the marking of `N`;
* lifting: for every morphism `j : T ⟶ X` and every smooth, separated, quasi-compact commutative
  group `H` over `T` with geometrically connected fibres, every isomorphism of groups
  `H ≅ j^*N` factors through `j^*i` by an isomorphism of groups `H ≅ j^*G`. -/
theorem exists_identityModel (k : Type u) [Field k] [Finite k] (X : Scheme.{u})
    (π : X ⟶ Spec (.of k)) [SmoothOfRelativeDimension 1 π]
    [TauCeti.AlgebraicGeometry.IsProjective π] [GeometricallyConnected π] [IsIntegral X]
    (A : TauCeti.AlgebraicGeometry.AbelianVariety X.functionField)
    (N : TauCeti.AlgebraicGeometry.Neron.NeronModel (genericSpec X) A.toOver) :
    ∃ (G : Over X) (_ : GrpObj G) (i : G ⟶ N.model),
      IsCommMonObj G ∧ IsMonHom i ∧ IsOpenImmersion i.left ∧ Smooth G.hom ∧
      IsSeparated G.hom ∧ QuasiCompact G.hom ∧ GeometricallyConnected G.hom ∧
      (IsHQuasiProjective N.model.hom → IsHQuasiProjective G.hom) ∧
      (∃ c : A.toOver ≅ (Over.pullback (genericSpec X)).obj G,
        IsMonHom c.hom ∧ c.hom ≫ (Over.pullback (genericSpec X)).map i = N.genericIso.inv) ∧
      (∃ s : Finset (Over.mk (𝟙 X) ⟶ N.model), ∀ σ : Over.mk (𝟙 X) ⟶ N.model,
        ∃ t ∈ s, ∃ g : Over.mk (𝟙 X) ⟶ G, σ = t * (g ≫ i)) ∧
      (∀ (H : Over X) [GrpObj H] [IsCommMonObj H], Smooth H.hom → IsSeparated H.hom →
        QuasiCompact H.hom → GeometricallyConnected H.hom →
        ∀ f : (Over.pullback (genericSpec X)).obj H ⟶ A.toOver, IsMonHom f →
          ∃! h : H ⟶ G, IsMonHom h ∧
            (Over.pullback (genericSpec X)).map (h ≫ i) ≫ N.genericIso.hom = f) ∧
      (∀ (T : Scheme.{u}) (j : T ⟶ X) (H : Over T) [GrpObj H] [IsCommMonObj H],
        Smooth H.hom → IsSeparated H.hom → QuasiCompact H.hom → GeometricallyConnected H.hom →
        ∀ e : H ≅ (Over.pullback j).obj N.model, IsMonHom e.hom →
          ∃ e' : H ≅ (Over.pullback j).obj G, IsMonHom e'.hom ∧
            e'.hom ≫ (Over.pullback j).map i = e.hom) := by
  sorry

end TauCetiRoadmap.NeronModelsAndHeights
