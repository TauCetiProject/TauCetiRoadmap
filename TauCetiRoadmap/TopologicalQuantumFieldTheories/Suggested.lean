import Mathlib
import TauCeti.CategoryTheory.Groupoid.Mass
import TauCeti.Geometry.Manifold.SmoothEmbedding.Basic
import TauCeti.Geometry.Manifold.Orientation.Basic
import TauCeti.LowDimTopology.Heegaard.FundamentalGroup

/-!
# Topological quantum field theories: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states some of the
roadmap's key definitions and headline theorems against the pinned Mathlib and Tau Ceti, each
theorem with `sorry`; it is a collection of suggested forms, not an exhaustive checklist.

Indexing: `BordObj n` is the type of bundled closed `(n - 1)`-manifolds and `Bord n` the
`n`-dimensional unoriented bordism category, for `n ≥ 1` (`[NeZero n]`). Its category, symmetric
monoidal and rigid structures are geometric constructions (gluing along collars, disjoint union,
bent cylinders) and are left as `sorry` instances: they are targets of Layer 1, not stand-ins.
The oriented category is built the same way with orientations
(`TauCeti.Manifold.Orientation`) on objects and bordisms, and is not repeated here.

The finite gauge theory part is stated at the level of `G`-local systems
(`FundamentalGroupoid X ⥤ SingleObj G`) and Tau Ceti's groupoid mass, where every statement has a
real definition behind it. Unitary TQFTs follow the README's pinned design (§3.1): a
positive-definite conjugate-symmetric sesquilinear form on each `Z(Y)`, carried as data beside the
`ModuleCat` object rather than as an `InnerProductSpace` instance. The classifications in dimensions
one and two, the twisted theories and Theorem B.1 of Calegari–Freedman–Walker are specified in the
README only.
-/

noncomputable section

open CategoryTheory MonoidalCategory Manifold Set
open scoped Manifold ContDiff ComplexOrder

namespace TauCetiRoadmap.TopologicalQuantumFieldTheories

/-! ## Layer 1: bordism categories -/

/-- 1.1 A bundled closed `(n - 1)`-manifold: the objects of the `n`-dimensional bordism category.
The carrier lives in `Type`, in the bundled design of Mathlib's `SingularManifold`. -/
structure BordObj (n : ℕ) where
  /-- The underlying space. -/
  carrier : Type
  [top : TopologicalSpace carrier]
  [charted : ChartedSpace (EuclideanSpace ℝ (Fin (n - 1))) carrier]
  [isManifold : IsManifold (𝓡 (n - 1)) ∞ carrier]
  [compact : CompactSpace carrier]
  [t2 : T2Space carrier]

attribute [instance] BordObj.top BordObj.charted BordObj.isManifold BordObj.compact BordObj.t2

/-- 1.2 A bordism `W : M → N`: a compact `n`-manifold with boundary and two smooth embeddings of
the ends with disjoint ranges covering the boundary, in the shape of Tau Ceti's
`TauCeti.IsHomologyCobordism`. Collars are not part of the data. -/
structure Bordism {n : ℕ} [NeZero n] (M N : BordObj n) where
  /-- The total space. -/
  W : Type
  [top : TopologicalSpace W]
  [charted : ChartedSpace (EuclideanHalfSpace n) W]
  [isManifold : IsManifold (𝓡∂ n) ∞ W]
  [compact : CompactSpace W]
  [t2 : T2Space W]
  /-- The incoming end. -/
  ιIn : TauCeti.SmoothEmbedding (𝓡 (n - 1)) (𝓡∂ n) ∞ M.carrier W
  /-- The outgoing end. -/
  ιOut : TauCeti.SmoothEmbedding (𝓡 (n - 1)) (𝓡∂ n) ∞ N.carrier W
  disjoint_range : Disjoint (range ιIn) (range ιOut)
  range_union_range : range ιIn ∪ range ιOut = (𝓡∂ n).boundary W

/-- 1.4 The `n`-dimensional unoriented bordism category. Its objects are `BordObj n`; its
morphisms are diffeomorphism classes of bordisms relative to the ends. -/
def Bord (n : ℕ) : Type 1 := BordObj n

/-- 1.4 Composition is gluing along collars (GeometricTopology §1.3), identities are cylinders. -/
instance (n : ℕ) [NeZero n] : Category.{1} (Bord n) := sorry

/-- 1.6 Disjoint union. -/
instance (n : ℕ) [NeZero n] : MonoidalCategory (Bord n) := sorry

/-- 1.6 The braiding is the mapping cylinder of the swap of a disjoint union. -/
instance (n : ℕ) [NeZero n] : SymmetricCategory (Bord n) := sorry

/-- 1.7 Every object is dual to itself (in the oriented category, to its reverse), by bent
cylinders. -/
instance (n : ℕ) [NeZero n] : RigidCategory (Bord n) := sorry

/-- 1.7 The trace of an endomorphism in a rigid symmetric monoidal category. In `Bord n` the trace
of `W : Y → Y` is the closed manifold obtained by gluing the two ends of `W`. -/
def catTrace {C : Type*} [Category C] [MonoidalCategory C] [SymmetricCategory C]
    [RigidCategory C] {Y : C} (f : Y ⟶ Y) : 𝟙_ C ⟶ 𝟙_ C :=
  η_ Y Yᘁ ≫ (f ▷ Yᘁ) ≫ (β_ Y Yᘁ).hom ≫ ε_ Y Yᘁ

/-- 1.2 The reversed bordism `W† : N → M`, the same manifold with its ends exchanged. -/
def dagger {n : ℕ} [NeZero n] {M N : Bord n} (W : M ⟶ N) : N ⟶ M := sorry

/-! ## Layer 2: TQFTs -/

/-- 2.1 An `n`-dimensional unoriented TQFT over a field `k`: a symmetric monoidal functor from the
bordism category to `k`-modules. -/
structure TQFT (n : ℕ) [NeZero n] (k : Type) [Field k] where
  /-- The underlying functor. -/
  toFunctor : Bord n ⥤ ModuleCat.{0} k
  [monoidal : toFunctor.Monoidal]
  [braided : toFunctor.Braided]

attribute [instance] TQFT.monoidal TQFT.braided

namespace TQFT

variable {n : ℕ} [NeZero n] {k : Type} [Field k] (Z : TQFT n k)

/-- 2.1 The partition function of a closed `n`-manifold, read as an endomorphism of the unit:
transport `Z(M)` along the unit isomorphism `Z(∅) ≅ k` and evaluate at `1`. -/
def partition (M : 𝟙_ (Bord n) ⟶ 𝟙_ (Bord n)) : k :=
  (CategoryStruct.comp (Functor.Monoidal.εIso Z.toFunctor).hom
    (CategoryStruct.comp (Z.toFunctor.map M) (Functor.Monoidal.εIso Z.toFunctor).inv)).hom (1 : k)

/-- 2.2 The spaces of a TQFT are finite dimensional (Atiyah). -/
theorem finiteDimensional_obj (Y : Bord n) : FiniteDimensional k (Z.toFunctor.obj Y) := sorry

/-- 2.3 The partition function of `Y × S¹`, the trace of the identity of `Y`, is the dimension of
`Z(Y)` (Atiyah). -/
theorem partition_catTrace_id (Y : Bord n) :
    Z.partition (catTrace (𝟙 Y)) = (Module.finrank k (Z.toFunctor.obj Y) : k) := sorry

/-- 2.3 More generally the partition function of the trace of `W : Y → Y` is the trace of `Z(W)`;
for a mapping cylinder this is the partition function of the mapping torus. -/
theorem partition_catTrace (Y : Bord n) (W : Y ⟶ Y) :
    Z.partition (catTrace W) = LinearMap.trace k _ (Z.toFunctor.map W).hom := sorry

end TQFT

/-- 2.5 Monoidal natural transformations between TQFTs are isomorphisms. -/
theorem TQFT.isIso_of_monoidal {n : ℕ} [NeZero n] {k : Type} [Field k] (Z Z' : TQFT n k)
    (α : Z.toFunctor ⟶ Z'.toFunctor) [NatTrans.IsMonoidal α] : IsIso α := sorry

/-! ## Layer 3: unitary TQFTs -/

/-- 3.1 A unitary TQFT over `𝕜 = ℝ` or `ℂ`: a TQFT with a positive-definite conjugate-symmetric
sesquilinear form on every `Z(Y)`, for which `Z(W†)` is adjoint to `Z(W)` and the unit and tensor
structure maps are isometric. -/
structure UnitaryTQFT (n : ℕ) [NeZero n] (𝕜 : Type) [RCLike 𝕜] extends TQFT n 𝕜 where
  /-- The form on `Z(Y)`, conjugate-linear in the first argument. -/
  form : ∀ Y : Bord n, toFunctor.obj Y →ₗ⋆[𝕜] toFunctor.obj Y →ₗ[𝕜] 𝕜
  conj_symm : ∀ (Y : Bord n) (x y : toFunctor.obj Y), form Y y x = star (form Y x y)
  pos : ∀ (Y : Bord n) (x : toFunctor.obj Y), x ≠ 0 → 0 < RCLike.re (form Y x x)
  adjoint : ∀ {M N : Bord n} (W : M ⟶ N) (x : toFunctor.obj M) (y : toFunctor.obj N),
    form N ((toFunctor.map W).hom x) y = form M x ((toFunctor.map (dagger W)).hom y)
  unit : ∀ a b : 𝕜, form (𝟙_ (Bord n)) ((Functor.LaxMonoidal.ε toFunctor).hom a)
    ((Functor.LaxMonoidal.ε toFunctor).hom b) = star a * b
  tensor : ∀ (Y Y' : Bord n) (x y : toFunctor.obj Y) (x' y' : toFunctor.obj Y'),
    form (Y ⊗ Y') ((Functor.LaxMonoidal.μ toFunctor Y Y').hom (x ⊗ₜ[𝕜] x'))
      ((Functor.LaxMonoidal.μ toFunctor Y Y').hom (y ⊗ₜ[𝕜] y')) = form Y x y * form Y' x' y'

/-- 3.2 The Gram matrix of partition functions `Z(A_j ∪_S Ā_i)` of finitely many bordisms
`A_i : ∅ → S` is positive semidefinite. -/
theorem UnitaryTQFT.posSemidef_partition {n : ℕ} [NeZero n] {𝕜 : Type} [RCLike 𝕜]
    (Z : UnitaryTQFT n 𝕜) {S : Bord n} {m : ℕ} (A : Fin m → (𝟙_ (Bord n) ⟶ S)) :
    (Matrix.of fun i j => Z.partition (A j ≫ dagger (A i))).PosSemidef := sorry

/-! ## Layer 7: groupoid cardinality and local systems -/

/-- 7.2 The groupoid of `G`-local systems on `X`. -/
abbrev Loc (G : Type) [Group G] (X : Type) [TopologicalSpace X] : Type :=
  FundamentalGroupoid X ⥤ SingleObj G

/-- 7.2 Restriction of local systems along a continuous map. -/
def Loc.restrict (G : Type) [Group G] {S X : Type} [TopologicalSpace S] [TopologicalSpace X]
    (i : C(S, X)) : Loc G X ⥤ Loc G S :=
  (Functor.whiskeringLeft _ _ _).obj (FundamentalGroupoid.map i)

/-- 7.1 A groupoid is essentially finite when it has finitely many isomorphism classes and finite
automorphism groups; then `TauCeti.groupoidMass` is its groupoid cardinality. -/
def IsEssentiallyFinite (C : Type*) [Category C] : Prop :=
  Finite (Quotient (isIsomorphicSetoid C)) ∧ ∀ x : C, Finite (Aut x)

/-- 7.2 For a path-connected `X`, `|Loc_G(X)| = |Hom(π₁(X, x), G)| / |G|`. -/
theorem groupoidMass_loc (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X]
    [PathConnectedSpace X] (x : X) [Finite (FundamentalGroup X x →* G)] :
    TauCeti.groupoidMass (Loc G X) =
      (Nat.card (FundamentalGroup X x →* G) : ℚ) / Nat.card G := sorry

/-! ## Layer 8: untwisted Dijkgraaf–Witten theory -/

/-- 8.2 The relative partition function: the groupoid cardinality of the strict fibre of the
restriction `Loc_G(X) ⥤ Loc_G(S)` over `a`, that is, extensions of `a` counted with the inverse of
the number of their automorphisms restricting to the identity. -/
def relPartition (G : Type) [Group G] {S X : Type} [TopologicalSpace S] [TopologicalSpace X]
    (i : C(S, X)) (a : Loc G S) : ℚ :=
  TauCeti.groupoidMass ((Loc.restrict G i).Fiber a)

/-- 8.1 The state space of `Y`: real functions on isomorphism classes of `G`-local systems. -/
abbrev StateSpace (G : Type) [Group G] (Y : Type) [TopologicalSpace Y] : Type :=
  Quotient (isIsomorphicSetoid (Loc G Y)) → ℝ

/-- 8.1 The Dijkgraaf–Witten form `⟨χ_α, χ_β⟩ = δ_{αβ} / |Aut α|`. -/
def dwForm (G : Type) [Group G] (Y : Type) [TopologicalSpace Y] (f g : StateSpace G Y) : ℝ :=
  ∑ᶠ α : Quotient (isIsomorphicSetoid (Loc G Y)), f α * g α / Nat.card (Aut α.out)

/-- 8.4 The form is positive definite: the inner product of the real Dijkgraaf–Witten theory. -/
theorem dwForm_self_pos (G : Type) [Group G] [Finite G] (Y : Type) [TopologicalSpace Y]
    (hY : IsEssentiallyFinite (Loc G Y)) (f : StateSpace G Y) (hf : f ≠ 0) :
    0 < dwForm G Y f f := sorry

/-- 8.2 For an injective `i` (an end of a bordism), the relative partition function depends only
on the isomorphism class of the boundary local system: restriction along `i` is an isofibration,
an isomorphism on `S` extending by `1` off the image of `i`. -/
theorem relPartition_eq_of_iso (G : Type) [Group G] {S X : Type} [TopologicalSpace S]
    [TopologicalSpace X] (i : C(S, X)) (hi : Function.Injective i) {a b : Loc G S} (e : a ≅ b) :
    relPartition G i a = relPartition G i b := sorry

/-- 8.3 The gluing formula `Z_G(A ∪_S B) = ⟨Z_G(A), Z_G(B)⟩`, in its open-cover form: for an open
cover by the interiors of `A` and `B` (collar-thickened pieces of a glued manifold, §7.3), the
cardinality of `Loc_G(X)` is the Dijkgraaf–Witten pairing of the relative partition functions of
`A` and `B` along `A ∩ B`. -/
theorem groupoidMass_loc_eq_dwPairing (G : Type) [Group G] [Finite G] {X : Type}
    [TopologicalSpace X] (A B : Set X) (hCover : interior A ∪ interior B = univ)
    (hX : IsEssentiallyFinite (Loc G X)) (hA : IsEssentiallyFinite (Loc G A))
    (hB : IsEssentiallyFinite (Loc G B)) (hAB : IsEssentiallyFinite (Loc G (A ∩ B : Set X))) :
    TauCeti.groupoidMass (Loc G X) =
      ∑ᶠ α : Quotient (isIsomorphicSetoid (Loc G (A ∩ B : Set X))),
        relPartition G (ContinuousMap.inclusion inter_subset_left) α.out *
          relPartition G (ContinuousMap.inclusion inter_subset_right) α.out /
            Nat.card (Aut α.out) := sorry

/-- 8.5 For a space whose fundamental group is free of rank `g` (for example `#_g S¹ × S²`),
`Z_G = |G|^(g - 1)` (Calegari–Freedman–Walker, Lemma B.2). -/
theorem groupoidMass_loc_of_free (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X]
    [PathConnectedSpace X] (x : X) (g : ℕ)
    (e : FundamentalGroup X x ≃* FreeGroup (Fin g)) :
    TauCeti.groupoidMass (Loc G X) = (Nat.card G : ℚ) ^ (g : ℤ) / Nat.card G := sorry

/-! ## Layer 11: applications -/

/-- 11.1 Separation by finite gauge theories: if `γ ∈ π₁(S)` dies in `A` but survives in a
residually finite `π₁(B)`, some finite group separates the relative partition functions. The ends
`i`, `j` are injective, and the local system groupoids are essentially finite, as for compact
manifolds (§7.2). -/
theorem exists_relPartition_ne {S A B : Type} [TopologicalSpace S] [TopologicalSpace A]
    [TopologicalSpace B] (i : C(S, A)) (j : C(S, B)) (hi : Function.Injective i)
    (hj : Function.Injective j)
    (hfin : ∀ (G : Type) [Group G] [Finite G], IsEssentiallyFinite (Loc G S) ∧
      IsEssentiallyFinite (Loc G A) ∧ IsEssentiallyFinite (Loc G B))
    (s : S) (γ : FundamentalGroup S s)
    (hA : FundamentalGroup.map i s γ = 1) (hB : FundamentalGroup.map j s γ ≠ 1)
    [Group.ResiduallyFinite (FundamentalGroup B (j s))] :
    ∃ (G : Type) (_ : Group G) (_ : Finite G) (a : Loc G S),
      relPartition G i a ≠ relPartition G j a := sorry

/-- 11.2 The Heegaard genus bound `Z_G(M) ≤ |G|^g(M) / |G|` for a closed 3-manifold, the exponent
an integer. -/
theorem groupoidMass_loc_le_heegaardGenus {E M : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] (hE : Module.finrank ℝ E = 3)
    [Nonempty (TauCeti.HeegaardSplitting M)] [PathConnectedSpace M] (x : M)
    [Group.FG (FundamentalGroup M x)] (G : Type) [Group G] [Finite G] :
    TauCeti.groupoidMass (Loc G M) ≤
      (Nat.card G : ℚ) ^ (TauCeti.heegaardGenus M : ℤ) / Nat.card G := sorry

end TauCetiRoadmap.TopologicalQuantumFieldTheories
