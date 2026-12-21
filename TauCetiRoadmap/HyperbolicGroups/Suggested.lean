module

import Mathlib
import TauCeti.Topology.MetricSpace.Length

/-!
# HyperbolicGroups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib and
Tau Ceti, each theorem with `sorry`; the forms are suggestions.

`IsHyperbolicWith` and `IsHyperbolic` are the definitions of a Mathlib pull request adding the
file `Mathlib/Topology/MetricSpace/Hyperbolic.lean`, where they live in the namespace `Metric`.
The definitions for groups follow a second one (README, References); here the four-point
condition for a word metric is written out in its distance form, because the type synonym
carrying the word metric (CoarseGeometryOfGroupsDictionary §1.4) is not in the pinned libraries.
`IsQuasiGeodesicWith` restates CoarseGeometryOfGroupsDictionary §1.3, the quasi-isometric
embeddings of §§3.2 and 4.2 are given by the two inequalities of
CoarseGeometryOfGroupsDictionary §1.2, and the metrically proper and cobounded action of §4.2 by
the two conditions of CoarseGeometryOfGroupsDictionary §§2.1–2.2. The constants of these
inequalities are written as in the Conventions of the README.

Stated here: the four-point condition (§1.1); slim triangles and the comparison (§2.2); the upper
half-plane (§2.3); the stability of quasi-geodesics (§3.1) and invariance under quasi-isometric
embeddings (§3.2); hyperbolic groups, independence of the generating family and finite groups
(§4.1); quasi-isometry invariance for groups and geometric actions (§4.2); `ℤ`, free groups and
`ℤⁿ` (§4.3); groups acting on the upper half-plane (§4.4); local geodesics (§5.1); locally
geodesic words (§5.2); Dehn presentations and the existence of a finite one, the linear bound on
area, finite presentability and the word problem (§5.3); cyclic subgroups and centralizers
(§§6.1–6.2).

Not stated here, each because it needs an object that is neither in the pinned libraries nor
defined in this file, and that a hypothesis cannot stand for:
* the geometric realization of a graph (§2.1) and the comparison of a word metric with its Cayley
  graph (§3.2): the type `SimpleGraph.Realization` is the construction of §2.1 itself;
* that the presentation `presentationOfNormLE` is a Dehn presentation, and the linear Dehn
  function (§5.3): `dehn` is DehnFunctions §1.2, `Group.IsDehnFunction` and
  `presentationOfNormLE` are DehnFunctions §§3.1–3.2. The existence of a finite Dehn
  presentation and the linear bound on area are stated with `area` and `symmRel` of
  DehnFunctions §1.1 written out.

The other targets of the README need none of these objects and are left to it.
-/

namespace TauCetiRoadmap.HyperbolicGroups

open scoped NNReal

variable {X Y : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y]

/-! ## Layer 1: the four-point condition -/

/-- The four-point condition with constant `δ` (§1.1). -/
def IsHyperbolicWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ w x y z : X,
    min (Metric.gromovProduct w x y) (Metric.gromovProduct w y z) - δ ≤ Metric.gromovProduct w x z

/-- A pseudometric space satisfying the four-point condition for some constant (§1.1). -/
class IsHyperbolic (X : Type*) [PseudoMetricSpace X] : Prop where
  exists_isHyperbolicWith : ∃ δ, IsHyperbolicWith X δ

/-- The four-point condition in terms of distances (§1.1). -/
theorem isHyperbolicWith_iff_dist {δ : ℝ} :
    IsHyperbolicWith X δ ↔ ∀ w x y z : X,
      dist x z + dist w y ≤ max (dist x y + dist w z) (dist y z + dist w x) + 2 * δ := by
  sorry

/-- The four-point condition passes from a quasi-dense subspace to the whole space (§1.1). -/
theorem IsHyperbolicWith.of_isometry_of_quasiDenseRange {δ C : ℝ} {f : X → Y}
    (h : IsHyperbolicWith X δ) (hf : Isometry f) (hC : ∀ y, ∃ x, dist (f x) y ≤ C) :
    IsHyperbolicWith Y (δ + 6 * C) := by
  sorry

/-- The four-point condition at one base point gives it at all, with twice the constant
(§1.1). -/
theorem isHyperbolicWith_two_mul_of_basepoint {δ : ℝ} (w : X)
    (h : ∀ x y z : X,
      min (Metric.gromovProduct w x y) (Metric.gromovProduct w y z) - δ ≤
        Metric.gromovProduct w x z) :
    IsHyperbolicWith X (2 * δ) := by
  sorry

/-! ## Layer 2: geodesic hyperbolic spaces -/

/-- Geodesic triangles are `δ`-slim: each side is within `δ` of the union of the other two
(§2.2). -/
def HasSlimTrianglesWith (X : Type*) [PseudoMetricSpace X] (δ : ℝ) : Prop :=
  ∀ (x y z : X) (γ₁ γ₂ γ₃ : ℝ → X), TauCeti.IsGeodesicSegment γ₁ x y →
    TauCeti.IsGeodesicSegment γ₂ y z → TauCeti.IsGeodesicSegment γ₃ x z →
    ∀ p ∈ γ₃ '' Set.Icc (0 : ℝ) 1,
      ∃ q ∈ γ₁ '' Set.Icc (0 : ℝ) 1 ∪ γ₂ '' Set.Icc (0 : ℝ) 1, dist p q ≤ δ

/-- Slim triangles give the four-point condition (§2.2). -/
theorem HasSlimTrianglesWith.isHyperbolicWith [TauCeti.IsGeodesicSpace X] {δ : ℝ}
    (h : HasSlimTrianglesWith X δ) : IsHyperbolicWith X (3 * δ) := by
  sorry

/-- The four-point condition gives slim triangles (§2.2). -/
theorem IsHyperbolicWith.hasSlimTrianglesWith {δ : ℝ} (h : IsHyperbolicWith X δ) :
    HasSlimTrianglesWith X (3 * δ) := by
  sorry

/-- A geodesic space is hyperbolic exactly when its geodesic triangles are slim (§2.2). -/
theorem isHyperbolic_iff_exists_hasSlimTrianglesWith [TauCeti.IsGeodesicSpace X] :
    IsHyperbolic X ↔ ∃ δ, HasSlimTrianglesWith X δ := by
  sorry

/-- The upper half-plane is a geodesic space (§2.3). -/
theorem isGeodesicSpace_upperHalfPlane : TauCeti.IsGeodesicSpace UpperHalfPlane := by
  sorry

/-- The upper half-plane is hyperbolic (§2.3). -/
theorem isHyperbolicWith_upperHalfPlane : IsHyperbolicWith UpperHalfPlane (Real.log 24) := by
  sorry

/-! ## Layer 3: stability of quasi-geodesics -/

/-- `γ` is a `(c, b)`-quasi-geodesic on `[t, t']` (CoarseGeometryOfGroupsDictionary §1.3). -/
def IsQuasiGeodesicWith (c b : ℝ≥0) (γ : ℝ → X) (t t' : ℝ) : Prop :=
  ∀ s ∈ Set.Icc t t', ∀ s' ∈ Set.Icc t t',
    dist (γ s) (γ s') ≤ c * |s - s'| + b ∧ |s - s'| ≤ c * dist (γ s) (γ s') + c * b

/-- **Stability of quasi-geodesics** (§3.1): a quasi-geodesic stays within bounded Hausdorff
distance of a geodesic with the same endpoints. The bound does not depend on the space. -/
theorem HasSlimTrianglesWith.exists_hausdorffDist_le (δ : ℝ) (c b : ℝ≥0) :
    ∃ R : ℝ, ∀ (X : Type*) [PseudoMetricSpace X] [TauCeti.IsGeodesicSpace X],
      HasSlimTrianglesWith X δ → ∀ (γ σ : ℝ → X) (t t' : ℝ), IsQuasiGeodesicWith c b γ t t' →
        TauCeti.IsGeodesicSegment σ (γ t) (γ t') →
        Metric.hausdorffDist (γ '' Set.Icc t t') (σ '' Set.Icc (0 : ℝ) 1) ≤ R := by
  sorry

/-- Slim triangles pass from `Y` to `X` along a `(c, b)`-quasi-isometric embedding `f : X → Y` of
geodesic spaces (§3.2). -/
theorem IsQuasiIsometricEmbedding.exists_hasSlimTrianglesWith [TauCeti.IsGeodesicSpace X]
    [TauCeti.IsGeodesicSpace Y] {c b : ℝ≥0} {δ : ℝ} {f : X → Y}
    (hf : ∀ x x' : X,
      dist (f x) (f x') ≤ c * dist x x' + b ∧ dist x x' ≤ c * dist (f x) (f x') + c * b)
    (hY : HasSlimTrianglesWith Y δ) : ∃ δ', HasSlimTrianglesWith X δ' := by
  sorry

/-! ## Layer 4: hyperbolic groups -/

variable {G ι : Type*} [Group G]

/-- The four-point condition for the word metric of `P`, in distance form (§4.1). -/
def Group.Generators.IsHyperbolicWith (P : Group.Generators G ι) (δ : ℝ) : Prop :=
  ∀ w x y z : G,
    (P.wordLength (x⁻¹ * z) + P.wordLength (w⁻¹ * y) : ℝ) ≤
      max (P.wordLength (x⁻¹ * y) + P.wordLength (w⁻¹ * z) : ℝ)
        (P.wordLength (y⁻¹ * z) + P.wordLength (w⁻¹ * x) : ℝ) + 2 * δ

/-- A hyperbolic group: some finite generating family has a hyperbolic word metric (§4.1). -/
class Group.IsHyperbolic (G : Type*) [Group G] : Prop where
  exists_isHyperbolicWith :
    ∃ (n : ℕ) (P : Group.Generators G (Fin n)) (δ : ℝ), Group.Generators.IsHyperbolicWith P δ

/-- Hyperbolicity does not depend on the finite generating family (§4.1). -/
theorem Group.isHyperbolic_iff [Finite ι] (P : Group.Generators G ι) :
    Group.IsHyperbolic G ↔ ∃ δ, Group.Generators.IsHyperbolicWith P δ := by
  sorry

/-- A finite group is hyperbolic (§4.1). -/
theorem Group.IsHyperbolic.of_finite [Finite G] : Group.IsHyperbolic G := by
  sorry

/-- **Quasi-isometry invariance** (§4.2): hyperbolicity passes along a quasi-isometric embedding
with quasi-dense range between the word metrics of finite generating families. -/
theorem Group.IsHyperbolic.of_quasiIsometric {H κ : Type*} [Group H] [Finite ι] [Finite κ]
    (P : Group.Generators G ι) (Q : Group.Generators H κ) {c b : ℝ≥0} {C : ℝ} {f : G → H}
    (hf : ∀ g g' : G,
      (Q.wordLength ((f g)⁻¹ * f g') : ℝ) ≤ c * P.wordLength (g⁻¹ * g') + b ∧
        (P.wordLength (g⁻¹ * g') : ℝ) ≤ c * Q.wordLength ((f g)⁻¹ * f g') + c * b)
    (hC : ∀ h : H, ∃ g : G, (Q.wordLength ((f g)⁻¹ * h) : ℝ) ≤ C) [Group.IsHyperbolic G] :
    Group.IsHyperbolic H := by
  sorry

open scoped Pointwise in
/-- **Geometric actions** (§4.2): a group acting by isometries, metrically properly and
coboundedly on a nonempty geodesic space is hyperbolic exactly when the space is. -/
theorem Group.isHyperbolic_iff_of_isCoboundedSMul [Nonempty X] [TauCeti.IsGeodesicSpace X]
    [MulAction G X] [IsIsometricSMul G X]
    (hproper : ∀ s : Set X, Bornology.IsBounded s → {g : G | (g • s ∩ s).Nonempty}.Finite)
    (hcobdd : ∃ s : Set X, Bornology.IsBounded s ∧ ⋃ g : G, g • s = Set.univ) :
    Group.IsHyperbolic G ↔ HyperbolicGroups.IsHyperbolic X := by
  sorry

/-- The infinite cyclic group is hyperbolic (§4.3). -/
theorem Group.isHyperbolic_multiplicative_int : Group.IsHyperbolic (Multiplicative ℤ) := by
  sorry

/-- A free group of finite rank is hyperbolic (§4.3). -/
theorem Group.isHyperbolic_freeGroup (α : Type*) [Finite α] :
    Group.IsHyperbolic (FreeGroup α) := by
  sorry

/-- The group `ℤⁿ` is hyperbolic exactly for `n ≤ 1` (§4.3). -/
theorem Group.isHyperbolic_multiplicative_pi_int_iff {n : ℕ} :
    Group.IsHyperbolic (Multiplicative (Fin n → ℤ)) ↔ n ≤ 1 := by
  sorry

/-- A subgroup of `SL(2, ℝ)` acting properly discontinuously on the upper half-plane with compact
orbit space is hyperbolic (§4.4). -/
theorem Group.isHyperbolic_of_properlyDiscontinuousSMul_upperHalfPlane
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ))
    [ProperlyDiscontinuousSMul Γ UpperHalfPlane]
    [CompactSpace (MulAction.orbitRel.Quotient Γ UpperHalfPlane)] : Group.IsHyperbolic Γ := by
  sorry

/-! ## Layer 5: local geodesics and Dehn's algorithm -/

/-- `c` is a `k`-local geodesic on `[a, b]` (§5.1). -/
def IsLocalGeodesic (k : ℝ) (c : ℝ → X) (a b : ℝ) : Prop :=
  ∀ s ∈ Set.Icc a b, ∀ t ∈ Set.Icc a b, |s - t| ≤ k → dist (c s) (c t) = |s - t|

/-- A `k`-local geodesic with `k > 8 * δ` stays within `2 * δ` of every geodesic segment with the
same endpoints (§5.1). -/
theorem IsLocalGeodesic.exists_dist_le [TauCeti.IsGeodesicSpace X] {δ k : ℝ}
    (hX : HasSlimTrianglesWith X δ) (hk : 8 * δ < k) {c σ : ℝ → X} {a b : ℝ}
    (hc : IsLocalGeodesic k c a b) (hσ : TauCeti.IsGeodesicSegment σ (c a) (c b)) :
    ∀ t ∈ Set.Icc a b, ∃ q ∈ σ '' Set.Icc (0 : ℝ) 1, dist (c t) q ≤ 2 * δ := by
  sorry

/-- A `k`-local geodesic on `[a, b]` with `k > 8 * δ` and equal endpoints has `a = b` (§5.1). -/
theorem IsLocalGeodesic.eq_of_apply_eq [TauCeti.IsGeodesicSpace X] {δ k : ℝ}
    (hX : HasSlimTrianglesWith X δ) (hk : 8 * δ < k) {c : ℝ → X} {a b : ℝ} (hab : a ≤ b)
    (hc : IsLocalGeodesic k c a b) (h : c a = c b) : a = b := by
  sorry

/-- In a hyperbolic group, a nonempty word all of whose short subwords are geodesic does not
represent the identity (§5.2). -/
theorem exists_forall_wordProd_ne_one [Group.IsHyperbolic G] [Finite ι]
    (P : Group.Generators G ι) :
    ∃ k : ℕ, ∀ l : List (ι × Bool), l ≠ [] →
      (∀ l' : List (ι × Bool), l' <:+: l → l'.length ≤ k → P.IsGeodesic l') →
      P.wordProd l ≠ 1 := by
  sorry

open scoped Pointwise in
/-- A Dehn presentation (§5.3): every `w ≠ 1` representing the identity has a subword `u` that
a shorter `v` replaces at the cost of one conjugate of a relator or of an inverse relator. -/
def Group.Presentation.IsDehn {α : Type*} [DecidableEq α] (P : Group.Presentation G α) : Prop :=
  ∀ w ∈ P.lift.ker, w ≠ 1 → ∃ x u v y : FreeGroup α, w = x * u * y ∧
    FreeGroup.norm w = FreeGroup.norm x + FreeGroup.norm u + FreeGroup.norm y ∧
    FreeGroup.norm v < FreeGroup.norm u ∧ u * v⁻¹ ∈ Group.conjugatesOfSet (P.rel ∪ P.rel⁻¹)

/-- **Dehn presentations exist** (§5.3): a hyperbolic group has a finite Dehn presentation. -/
theorem Group.IsHyperbolic.exists_isDehn [Group.IsHyperbolic G] :
    ∃ (n : ℕ) (P : Group.Presentation G (Fin n)), P.rel.Finite ∧
      Group.Presentation.IsDehn P := by
  sorry

open scoped Pointwise in
/-- **The linear bound on area** (§5.3): a hyperbolic group has a finite presentation in which
every `w` representing the identity is a product of at most `FreeGroup.norm w` conjugates of
relators and inverse relators. -/
theorem Group.IsHyperbolic.exists_presentation_area_le [Group.IsHyperbolic G] :
    ∃ (n : ℕ) (P : Group.Presentation G (Fin n)), P.rel.Finite ∧
      ∀ w ∈ P.lift.ker, ∃ l : List (FreeGroup (Fin n)), l.length ≤ FreeGroup.norm w ∧
        (∀ x ∈ l, x ∈ Group.conjugatesOfSet (P.rel ∪ P.rel⁻¹)) ∧ l.prod = w := by
  sorry

/-- A hyperbolic group is finitely presented (§5.3). -/
theorem Group.IsHyperbolic.isFinitelyPresented [Group.IsHyperbolic G] :
    Group.IsFinitelyPresented G := by
  sorry

/-- The word problem of a hyperbolic group is decidable, for every finite presentation
(§5.3). -/
theorem Group.IsHyperbolic.computablePred_wordProd_eq_one [Group.IsHyperbolic G] {k : ℕ}
    (P : Group.Presentation G (Fin k)) (hP : P.rel.Finite) :
    ComputablePred fun l : List (Fin k × Bool) ↦ P.wordProd l = 1 := by
  sorry

/-! ## Layer 6: cyclic subgroups and centralizers -/

/-- An element of infinite order generates a quasi-isometrically embedded subgroup (§6.1). -/
theorem exists_mul_abs_le_wordLength_zpow [Group.IsHyperbolic G] [Finite ι]
    (P : Group.Generators G ι) {g : G} (hg : ¬IsOfFinOrder g) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ n : ℤ, ε * |(n : ℝ)| ≤ P.wordLength (g ^ n) := by
  sorry

/-- The centralizer of an element of infinite order is virtually cyclic (§6.2). -/
theorem finiteIndex_zpowers_subgroupOf_centralizer [Group.IsHyperbolic G] {g : G}
    (hg : ¬IsOfFinOrder g) :
    ((Subgroup.zpowers g).subgroupOf (Subgroup.centralizer {g})).FiniteIndex := by
  sorry

/-- A hyperbolic group has no subgroup isomorphic to `ℤ²` (§6.2). -/
theorem not_injective_of_int_prod_int [Group.IsHyperbolic G] (f : Multiplicative (ℤ × ℤ) →* G) :
    ¬Function.Injective f := by
  sorry

end TauCetiRoadmap.HyperbolicGroups
