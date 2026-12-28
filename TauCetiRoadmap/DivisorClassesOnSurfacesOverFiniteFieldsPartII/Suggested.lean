module

public import Mathlib.Algebra.DualNumber
public import Mathlib.AlgebraicGeometry.Geometrically.Connected
public import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import TauCeti.AlgebraicGeometry.AbelianVariety.Basic
public import TauCeti.AlgebraicGeometry.Cohomology.LongExactSequence
public import TauCeti.AlgebraicGeometry.Cohomology.Module.Base
public import TauCeti.AlgebraicGeometry.Cohomology.Pullback
public import TauCeti.AlgebraicGeometry.LineBundle.Degree
public import TauCeti.AlgebraicGeometry.LineBundle.Functoriality
public import TauCeti.AlgebraicGeometry.Morphisms.Projective

/-!
# Divisor classes on surfaces over finite fields, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions their
statements need, all with real bodies on native carriers: schemes over `Spec k` are objects of
Mathlib's `Over (Spec k)` with its cartesian monoidal structure (the fibre product over `Spec k`),
commutative group schemes are `GrpObj` with `IsCommMonObj`, line-bundle classes are Tau Ceti's
`LineBundleClass` with its pullback, cohomology is Tau Ceti's `Scheme.Modules.Cohomology`, abelian
varieties are Tau Ceti's `AbelianVariety` and projectivity is Tau Ceti's `IsProjective`.

Headline theorems stated here (README section, Lean name):

* 2.3, `exists_represents` (representability by the identity component of the Picard scheme), on
  the representing predicate `Represents` of 1.2 and its parts `IsAlgebraicallyTrivial`,
  `IsNeutral`, `IsBased` and `IsPrimitive`.
* 2.4 (a), `exists_lieEquiv_cohomology_one` (the Lie algebra of a representing group is
  `H¹(X, O_X)`), on `dualNumberPoint`, `reduction` and `lieScalar` of 1.1; 2.4 (b),
  `exists_lieEquiv_cohomology_one_natural` (these isomorphisms chosen for all representing pairs at
  once, natural in pointed maps), on the pullback `cohomologyOnePullback` on `H¹(O)`.
* 2.5 (c′), `exists_zpow_eq_of_eulerDegree_eq_zero` (divisibility of degree-zero classes on a curve
  over an algebraically closed field); 2.5 (c) is its case of `n` nonzero in `k`.
* 3.6 (a), `exists_abelianQuotient`; 3.6 (b), `exists_comp_eq_zpow_of_isFinite`.
* 3.8 (b), `exists_picVar`, on `pointOver`, `transport` and `baseChangeEndo` of 1.1.
* 3.9 (a), `exists_pointedCurve_finite`; 3.9 (b), `exists_jacobianRetract`; 3.9 (c),
  `exists_picProjector`. 3.7, 3.8 (a) and 3.8 (c) are their cases of an infinite field `k`; in
  particular 3.8 (a), the input the planned DivisorClassesOnSurfacesOverFiniteFieldsPartIII is to
  use, is `exists_jacobianRetract` for infinite `k`.

Every headline theorem of the README is statable at the pins and is stated here.
-/

@[expose] public section

open CategoryTheory Limits MonoidalCategory CartesianMonoidalCategory AlgebraicGeometry
open scoped MonObj

universe u

namespace TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII

open TauCeti.AlgebraicGeometry

noncomputable section

/-! ## Layer 1: Pointed varieties, neutral families and the representing predicate -/

/-- **1.1.** For a ring map `i : k → R`, the scheme `Spec R` as a `k`-scheme through `Spec i`: the
points of a `k`-scheme `G` over `i` are the morphisms from `pointOver i` to `G`. -/
abbrev pointOver {k R : Type u} [Field k] [CommRing R] (i : k →+* R) : Over (Spec (.of k)) :=
  Over.mk (Spec.map (CommRingCat.ofHom i))

/-- **1.1.** The transport `G(σ) : G(i) → G(i)`, `a ↦ a ∘ Spec σ`, along a ring endomorphism `σ`
of `K` with `σ ∘ i = i`. -/
def transport {k K : Type u} [Field k] [Field K] {i : k →+* K} (σ : K →+* K) (hσ : σ.comp i = i)
    {G : Over (Spec (.of k))} (a : pointOver i ⟶ G) : pointOver i ⟶ G :=
  Over.homMk (U := pointOver i) (V := pointOver i) (Spec.map (CommRingCat.ofHom σ))
    (by
      change Spec.map _ ≫ Spec.map _ = Spec.map _
      rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, hσ]) ≫ a

/-- **1.1.** The endomorphism `id_X × Spec σ` of the base change `X′ = X ×_k Spec K` along a
`K`-point `i` of `Spec k`, for a ring endomorphism `σ` of `K` with `σ ∘ i = i`; `σ` acts on
`Pic X′` by pullback along it. -/
def baseChangeEndo {k K : Type u} [Field k] [Field K] (X : Over (Spec (.of k))) {i : k →+* K}
    (σ : K →+* K) (hσ : σ.comp i = i) :
    pullback X.hom (Spec.map (CommRingCat.ofHom i)) ⟶
      pullback X.hom (Spec.map (CommRingCat.ofHom i)) :=
  pullback.map _ _ _ _ (𝟙 _) (Spec.map (CommRingCat.ofHom σ)) (𝟙 _) (by simp)
    (by rw [Category.comp_id, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hσ])

/-- **1.1.** The dual numbers `Spec k[ε]` as a `k`-scheme. -/
abbrev dualNumberPoint (k : Type u) [Field k] : Over (Spec (.of k)) :=
  pointOver (algebraMap k (DualNumber k))

/-- **1.1.** The reduction `G(k[ε]) → G(k)`, restriction of a `k[ε]`-point to the closed point
`ε = 0`; the Lie algebra of a group scheme `G` is its kernel. -/
def reduction {k : Type u} [Field k] {G : Over (Spec (.of k))} (v : dualNumberPoint k ⟶ G) :
    𝟙_ (Over (Spec (.of k))) ⟶ G :=
  Over.homMk (U := 𝟙_ (Over (Spec (.of k)))) (V := dualNumberPoint k)
    (Spec.map (CommRingCat.ofHom (TrivSqZeroExt.fstHom k k k).toRingHom))
    (by
      change Spec.map _ ≫ Spec.map _ = 𝟙 _
      rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]
      convert Spec.map_id (CommRingCat.of k)
      ext a
      simp) ≫ v

/-- **1.1.** The action of `a ∈ k` on `k[ε]`-points through the `k`-algebra endomorphism
`ε ↦ aε` of `k[ε]`; on the Lie algebra it is multiplication by `a`. -/
def lieScalar {k : Type u} [Field k] {G : Over (Spec (.of k))} (a : k)
    (v : dualNumberPoint k ⟶ G) : dualNumberPoint k ⟶ G :=
  Over.homMk (U := dualNumberPoint k) (V := dualNumberPoint k)
    (Spec.map (CommRingCat.ofHom (TrivSqZeroExt.map (a • LinearMap.id : k →ₗ[k] k)).toRingHom))
    (by
      change Spec.map _ ≫ Spec.map _ = Spec.map _
      rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]
      congr 2
      exact (TrivSqZeroExt.map (a • LinearMap.id : k →ₗ[k] k)).comp_algebraMap) ≫ v

/-- **1.2 (a).** A class `L` on a scheme `Y` over `S` is algebraically trivial if some class `F` on
`Y ×_S T`, for a connected `T` separated and of finite type over `S`, restricts to `L` at one
`S`-point of `T` and to the trivial class at another (KLE05, Definition 5.9, in one step). -/
def IsAlgebraicallyTrivial {S : Scheme.{u}} {Y : Over S} (L : LineBundleClass Y.left) : Prop :=
  ∃ (T : Over S) (_ : IsSeparated T.hom) (_ : LocallyOfFiniteType T.hom) (_ : QuasiCompact T.hom)
    (_ : ConnectedSpace T.left) (F : LineBundleClass (Y ⊗ T).left) (s t : 𝟙_ (Over S) ⟶ T),
    LineBundleClass.pullback (lift (𝟙 Y) (toUnit Y ≫ s)).left F = L ∧
      LineBundleClass.pullback (lift (𝟙 Y) (toUnit Y ≫ t)).left F = 1

/-- **1.2 (a).** A class on `X ×_k T` is neutral if its pullback to `X_K` along every geometric
point `Spec K → T`, `K` algebraically closed, is algebraically trivial over `K`. -/
def IsNeutral {k : Type u} [Field k] {X T : Over (Spec (.of k))}
    (L : LineBundleClass (X ⊗ T).left) : Prop :=
  ∀ (K : Type u) [Field K] [IsAlgClosed K] (t : Spec (.of K) ⟶ T.left),
    IsAlgebraicallyTrivial (Y := (Over.pullback (t ≫ T.hom)).obj X)
      (LineBundleClass.pullback
        (pullback.lift (pullback.fst X.hom (t ≫ T.hom)) (pullback.snd X.hom (t ≫ T.hom) ≫ t)
          (by rw [pullback.condition, Category.assoc]) :
            pullback X.hom (t ≫ T.hom) ⟶ (X ⊗ T).left) L)

/-- **1.2 (a).** A class on `X ×_k T` is based at the rational point `x` if its pullback along
`T → X ×_k T`, `τ ↦ (x, τ)`, is trivial. -/
def IsBased {k : Type u} [Field k] {X T : Over (Spec (.of k))} (x : 𝟙_ (Over (Spec (.of k))) ⟶ X)
    (L : LineBundleClass (X ⊗ T).left) : Prop :=
  LineBundleClass.pullback (lift (toUnit T ≫ x) (𝟙 T)).left L = 1

/-- **1.2 (a).** For a group scheme `B`, a class `Q` on `X ×_k B` is primitive if
`(1 × m)^* Q = (1 × pr₁)^* Q + (1 × pr₂)^* Q` on `X ×_k B ×_k B`, `m` the group law. -/
def IsPrimitive {k : Type u} [Field k] {X B : Over (Spec (.of k))} [GrpObj B]
    (Q : LineBundleClass (X ⊗ B).left) : Prop :=
  LineBundleClass.pullback (X ◁ μ[B]).left Q =
    LineBundleClass.pullback (X ◁ fst B B).left Q * LineBundleClass.pullback (X ◁ snd B B).left Q

/-- **1.2 (b).** The group scheme `D` represents the pointed variety `(X, x)` with family `P`: `P`
is neutral, based and primitive, and every neutral based class on `X ×_k T`, for every `k`-scheme
`T`, is the pullback of `P` along exactly one morphism `T → D`. -/
def Represents {k : Type u} [Field k] (X : Over (Spec (.of k))) (x : 𝟙_ (Over (Spec (.of k))) ⟶ X)
    (D : Over (Spec (.of k))) [GrpObj D] (P : LineBundleClass (X ⊗ D).left) : Prop :=
  IsNeutral P ∧ IsBased x P ∧ IsPrimitive P ∧
    ∀ (T : Over (Spec (.of k))) (L : LineBundleClass (X ⊗ T).left), IsNeutral L → IsBased x L →
      ∃! f : T ⟶ D, LineBundleClass.pullback (X ◁ f).left P = L

/-! ## Layer 2: Picard varieties of pointed varieties -/

/-- **2.3.** A projective, smooth, geometrically connected variety with a rational point is
represented by a projective, geometrically connected commutative group scheme, the identity
component of its Picard scheme with the restricted universal class (KLE05, Theorem 5.4). -/
theorem exists_represents (k : Type u) [Field k] (X : Over (Spec (.of k))) [IsProjective X.hom]
    [Smooth X.hom] [GeometricallyConnected X.hom] (x : 𝟙_ (Over (Spec (.of k))) ⟶ X) :
    ∃ (D : Over (Spec (.of k))) (_ : GrpObj D) (_ : IsCommMonObj D)
      (P : LineBundleClass (X ⊗ D).left),
      IsProjective D.hom ∧ GeometricallyConnected D.hom ∧ Represents X x D P := by
  sorry

/-- **2.4 (a).** For every variety with a rational point and every group scheme representing it,
the Lie algebra of the group is `H¹(X, O_X)`: an injective additive map from `H¹(X, O_X)` to the
`k[ε]`-points of `D` with image the kernel of the reduction, carrying multiplication by `a ∈ k` to
`lieScalar a` (KLE05, Theorem 5.11, when the Picard scheme exists). It is the value at one
representing pair of the family of `exists_lieEquiv_cohomology_one_natural`. -/
theorem exists_lieEquiv_cohomology_one (k : Type u) [Field k] (X : Over (Spec (.of k)))
    [IsSeparated X.hom] [LocallyOfFiniteType X.hom] [QuasiCompact X.hom]
    (x : 𝟙_ (Over (Spec (.of k))) ⟶ X) (D : Over (Spec (.of k))) [GrpObj D] [IsCommMonObj D]
    (P : LineBundleClass (X ⊗ D).left) (hP : Represents X x D P) :
    ∃ φ : Multiplicative (Scheme.Modules.Cohomology (InvertibleSheaf.trivial X.left).obj 1) →*
        (dualNumberPoint k ⟶ D),
      Function.Injective φ ∧ (∀ v, reduction v = 1 ↔ v ∈ Set.range φ) ∧
        ∀ (a : k) c, φ (Multiplicative.ofAdd (a • c.toAdd)) = lieScalar a (φ c) := by
  sorry

/-- **2.4 (b).** The pullback `u^* : H¹(X, O_X) → H¹(Y, O_Y)` along a morphism of schemes
`u : Y → X`: the pullback map on cohomology to `H¹(Y, u^* O_X)`, followed by the map induced by
the identification `u^* O_X ≅ O_Y`. -/
def cohomologyOnePullback {X Y : Scheme.{u}} (u : Y ⟶ X) :
    Scheme.Modules.Cohomology (InvertibleSheaf.trivial X).obj 1 →+
      Scheme.Modules.Cohomology (InvertibleSheaf.trivial Y).obj 1 :=
  (Scheme.Modules.cohomologyMap (InvertibleSheaf.pullbackTrivialIso u).hom.hom 1).comp
    (u.cohomologyPullback (InvertibleSheaf.trivial X).obj 1)

/-- **2.4 (b).** The isomorphisms of 2.4 (a) can be chosen for all varieties with a rational point
and all representing pairs at once, as one family of maps each with the three clauses of 2.4 (a),
so that they are natural in pointed maps: for `(Y, y)` represented by `E` with family `Q`, a
morphism `u : Y → X` with `u(y) = x` and a homomorphism `g : D → E` compatible with `u`, that is
`(1 × g)^* Q = (u × 1)^* P` on `Y ×_k D`, the image of `u^* c` is `g` applied to the image of `c`,
so `Lie(g)` corresponds to `u^*` on `H¹(O)` (KLE05, Theorem 5.11 and its proof, for the units
sequence). -/
theorem exists_lieEquiv_cohomology_one_natural (k : Type u) [Field k] :
    ∃ φ : ∀ (X : Over (Spec (.of k))) [IsSeparated X.hom] [LocallyOfFiniteType X.hom]
        [QuasiCompact X.hom] (x : 𝟙_ (Over (Spec (.of k))) ⟶ X) (D : Over (Spec (.of k)))
        [GrpObj D] [IsCommMonObj D] (P : LineBundleClass (X ⊗ D).left), Represents X x D P →
        (Multiplicative (Scheme.Modules.Cohomology (InvertibleSheaf.trivial X.left).obj 1) →*
          (dualNumberPoint k ⟶ D)),
      (∀ (X : Over (Spec (.of k))) [IsSeparated X.hom] [LocallyOfFiniteType X.hom]
          [QuasiCompact X.hom] (x : 𝟙_ (Over (Spec (.of k))) ⟶ X) (D : Over (Spec (.of k)))
          [GrpObj D] [IsCommMonObj D] (P : LineBundleClass (X ⊗ D).left)
          (hP : Represents X x D P),
          Function.Injective (φ X x D P hP) ∧
            (∀ v, reduction v = 1 ↔ v ∈ Set.range (φ X x D P hP)) ∧
            ∀ (a : k) c, φ X x D P hP (Multiplicative.ofAdd (a • c.toAdd)) =
              lieScalar a (φ X x D P hP c)) ∧
      ∀ (X Y : Over (Spec (.of k))) [IsSeparated X.hom] [LocallyOfFiniteType X.hom]
        [QuasiCompact X.hom] [IsSeparated Y.hom] [LocallyOfFiniteType Y.hom] [QuasiCompact Y.hom]
        (x : 𝟙_ (Over (Spec (.of k))) ⟶ X) (y : 𝟙_ (Over (Spec (.of k))) ⟶ Y)
        (D E : Over (Spec (.of k))) [GrpObj D] [IsCommMonObj D] [GrpObj E] [IsCommMonObj E]
        (P : LineBundleClass (X ⊗ D).left) (Q : LineBundleClass (Y ⊗ E).left)
        (hP : Represents X x D P) (hQ : Represents Y y E Q) (u : Y ⟶ X) (g : D ⟶ E)
        [IsMonHom g], y ≫ u = x →
        LineBundleClass.pullback (Y ◁ g).left Q = LineBundleClass.pullback (u ▷ D).left P →
        ∀ c, φ Y y E Q hQ (Multiplicative.ofAdd (cohomologyOnePullback u.left c.toAdd)) =
          φ X x D P hP c ≫ g := by
  sorry

/-- **2.5 (c′).** On a smooth projective connected curve over an algebraically closed field, every
class of degree zero is divisible by every nonzero integer; 2.5 (c) is the case of `n` nonzero in
`k`. -/
theorem exists_zpow_eq_of_eulerDegree_eq_zero (k : Type u) [Field k] [IsAlgClosed k]
    (X : Over (Spec (.of k))) [IsProjective X.hom] [Smooth X.hom] [ConnectedSpace X.left]
    (hX : topologicalKrullDim X.left = 1) (L : LineBundleClass X.left)
    (hL : LineBundleClass.eulerDegree k L = 0) (n : ℤ) (hn : n ≠ 0) :
    ∃ M : LineBundleClass X.left, M ^ n = L := by
  sorry

/-! ## Layer 3: Abelian quotients, finite curve sections and Jacobian retracts -/

/-- **3.6 (a).** A proper, geometrically connected commutative group scheme over a field is
projective and maps onto an abelian variety by a finite, flat, surjective and universally injective
homomorphism (Brion, Theorem 5.2.2 and its proof, and Proposition 2.9.2). -/
theorem exists_abelianQuotient (k : Type u) [Field k] (D : Over (Spec (.of k))) [GrpObj D]
    [IsCommMonObj D] [IsProper D.hom] [GeometricallyConnected D.hom] :
    IsProjective D.hom ∧
      ∃ (Q : AbelianVariety k) (q : D ⟶ Q.toOver), IsMonHom q ∧ IsFinite q.left ∧ Flat q.left ∧
        Surjective q.left ∧ UniversallyInjective q.left := by
  sorry

/-- **3.6 (b).** A finite homomorphism `f : D → A` of proper, geometrically connected commutative
group schemes over a field splits up to a nonzero integer: `r ∘ f = n·1_D` for some homomorphism
`r : A → D`. -/
theorem exists_comp_eq_zpow_of_isFinite (k : Type u) [Field k] {D A : Over (Spec (.of k))}
    [GrpObj D] [IsCommMonObj D] [IsProper D.hom] [GeometricallyConnected D.hom]
    [GrpObj A] [IsCommMonObj A] [IsProper A.hom] [GeometricallyConnected A.hom]
    (f : D ⟶ A) [IsMonHom f] [IsFinite f.left] :
    ∃ (n : ℤ) (r : A ⟶ D), n ≠ 0 ∧ IsMonHom r ∧ f ≫ r = 𝟙 D ^ n := by
  sorry

/-- **3.8 (b).** For a projective, smooth, geometrically connected variety with a rational point
there is an abelian variety `A` whose points over every algebraically closed field `K` embed
additively and equivariantly into `Pic X_K`, with a nonzero multiple of every torsion class in the
image. -/
theorem exists_picVar (k : Type u) [Field k] (X : Over (Spec (.of k))) [IsProjective X.hom]
    [Smooth X.hom] [GeometricallyConnected X.hom]
    (hx : Nonempty (𝟙_ (Over (Spec (.of k))) ⟶ X)) :
    ∃ A : AbelianVariety k, ∀ (K : Type u) [Field K] [IsAlgClosed K] (i : k →+* K),
      ∃ (f : (pointOver i ⟶ A.toOver) →*
          LineBundleClass (pullback X.hom (Spec.map (CommRingCat.ofHom i)))) (n : ℤ),
        Function.Injective f ∧ n ≠ 0 ∧
        (∀ (σ : K →+* K) (hσ : σ.comp i = i) (a : pointOver i ⟶ A.toOver),
          f (transport σ hσ a) = LineBundleClass.pullback (baseChangeEndo X σ hσ) (f a)) ∧
        ∀ L : LineBundleClass (pullback X.hom (Spec.map (CommRingCat.ofHom i))), IsOfFinOrder L →
          L ^ n ∈ Set.range f := by
  sorry

/-- **3.9 (a).** Over every field, a projective, smooth, geometrically connected pointed variety
`(X, x)` with a proper representing group `D` has a pointed curve section `u : (C, y) → (X, x)` whose
representing group `E` receives a finite homomorphism `g : D → E` compatible with `u`; 3.7 is the case
of an infinite field. -/
theorem exists_pointedCurve_finite (k : Type u) [Field k] (X : Over (Spec (.of k)))
    [IsProjective X.hom] [Smooth X.hom] [GeometricallyConnected X.hom]
    (x : 𝟙_ (Over (Spec (.of k))) ⟶ X) (D : Over (Spec (.of k))) [GrpObj D] [IsCommMonObj D]
    [IsProper D.hom] (P : LineBundleClass (X ⊗ D).left) (hP : Represents X x D P) :
    ∃ (C : Over (Spec (.of k))) (_ : IsProjective C.hom) (_ : Smooth C.hom)
      (_ : GeometricallyConnected C.hom) (_ : topologicalKrullDim C.left = 1)
      (y : 𝟙_ (Over (Spec (.of k))) ⟶ C) (u : C ⟶ X) (E : Over (Spec (.of k))) (_ : GrpObj E)
      (_ : IsCommMonObj E) (Q : LineBundleClass (C ⊗ E).left) (g : D ⟶ E),
      y ≫ u = x ∧ IsProjective E.hom ∧ GeometricallyConnected E.hom ∧ Represents C y E Q ∧
        IsMonHom g ∧ IsFinite g.left ∧
        LineBundleClass.pullback (C ◁ g).left Q = LineBundleClass.pullback (u ▷ D).left P := by
  sorry

/-- **3.9 (b).** Jacobian retracts over every field: for every abelian variety `A` over `k` there
are a projective, smooth, geometrically connected pointed curve `C` and `n ≠ 0` such that, for every
field `K` and `K`-point `i` of `Spec k`, additive maps `A(i) → Pic C′ → A(i)`, equivariant for every
endomorphism `σ` of `K` with `σ ∘ i = i`, compose to multiplication by `n`; 3.8 (a) is the case of an
infinite field. -/
theorem exists_jacobianRetract (k : Type u) [Field k] (A : AbelianVariety k) :
    ∃ (C : Over (Spec (.of k))) (_ : IsProjective C.hom) (_ : Smooth C.hom)
      (_ : GeometricallyConnected C.hom) (_ : topologicalKrullDim C.left = 1)
      (_ : 𝟙_ (Over (Spec (.of k))) ⟶ C) (n : ℤ), n ≠ 0 ∧
      ∀ (K : Type u) [Field K] (i : k →+* K),
        ∃ (f : (pointOver i ⟶ A.toOver) →*
            LineBundleClass (pullback C.hom (Spec.map (CommRingCat.ofHom i))))
          (g : LineBundleClass (pullback C.hom (Spec.map (CommRingCat.ofHom i))) →*
            (pointOver i ⟶ A.toOver)),
          (∀ (σ : K →+* K) (hσ : σ.comp i = i) (a : pointOver i ⟶ A.toOver),
            f (transport σ hσ a) = LineBundleClass.pullback (baseChangeEndo C σ hσ) (f a)) ∧
          (∀ (σ : K →+* K) (hσ : σ.comp i = i)
            (L : LineBundleClass (pullback C.hom (Spec.map (CommRingCat.ofHom i)))),
            g (LineBundleClass.pullback (baseChangeEndo C σ hσ) L) = transport σ hσ (g L)) ∧
          ∀ a, g (f a) = a ^ n := by
  sorry

/-- **3.9 (c).** Projectors over every field: for a projective, smooth, geometrically connected
variety `X` with a rational point `x` there is a pointed curve `u : (C, p) → (X, x)` such that, over
every algebraically closed field `K`, an additive equivariant `f : Pic C′ → Pic X′` and `n ≠ 0` satisfy
`f(u′^* L) = n·L` for every torsion class `L` on `X′`; 3.8 (c) is the case of an infinite field. -/
theorem exists_picProjector (k : Type u) [Field k] (X : Over (Spec (.of k))) [IsProjective X.hom]
    [Smooth X.hom] [GeometricallyConnected X.hom] (x : 𝟙_ (Over (Spec (.of k))) ⟶ X) :
    ∃ (C : Over (Spec (.of k))) (_ : IsProjective C.hom) (_ : Smooth C.hom)
      (_ : GeometricallyConnected C.hom) (_ : topologicalKrullDim C.left = 1)
      (p : 𝟙_ (Over (Spec (.of k))) ⟶ C) (u : C ⟶ X), p ≫ u = x ∧
      ∀ (K : Type u) [Field K] [IsAlgClosed K] (i : k →+* K),
        ∃ (f : LineBundleClass (pullback C.hom (Spec.map (CommRingCat.ofHom i))) →*
            LineBundleClass (pullback X.hom (Spec.map (CommRingCat.ofHom i)))) (n : ℤ), n ≠ 0 ∧
          (∀ (σ : K →+* K) (hσ : σ.comp i = i)
            (L : LineBundleClass (pullback C.hom (Spec.map (CommRingCat.ofHom i)))),
            f (LineBundleClass.pullback (baseChangeEndo C σ hσ) L) =
              LineBundleClass.pullback (baseChangeEndo X σ hσ) (f L)) ∧
          ∀ L : LineBundleClass (pullback X.hom (Spec.map (CommRingCat.ofHom i))), IsOfFinOrder L →
            f (LineBundleClass.pullback
              (pullback.map _ _ _ _ u.left (𝟙 _) (𝟙 _) (by simp) (by simp)) L) = L ^ n := by
  sorry

end

end TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII
