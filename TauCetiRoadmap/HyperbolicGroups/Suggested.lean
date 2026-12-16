module

import Mathlib
import TauCeti.Topology.MetricSpace.Length

/-!
# HyperbolicGroups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib and
Tau Ceti, each theorem with `sorry`; the forms are suggestions.

`IsHyperbolicWith` and `IsHyperbolic` are the definitions of Mathlib pull request #43723, where
they live in the namespace `Metric`. The definitions for groups follow pull request #44339; here
the four-point condition for a word metric is written out in its distance form, because the type
synonym `Group.Generators.WithWordMetric` of QuasiIsometries §3.1 is not in the pinned libraries.
`IsQuasiGeodesicWith` restates QuasiIsometries §2.3.

Stated here: the four-point condition (§1.1); slim triangles and the comparison (§2.2); the upper
half-plane (§2.3); the stability of quasi-geodesics (§3.1); hyperbolic groups and independence of
the generating family (§4.1); locally geodesic words (§5.2); cyclic subgroups and centralizers
(§§6.1–6.2).

Not stated here: the geometric realization of a graph (§2.1), Dehn presentations (§5.3), whose
statement needs DehnFunctions §1.1, and quasi-isometry invariance for groups (§4.2).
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

/-- The upper half-plane is hyperbolic (§2.3). -/
theorem isHyperbolicWith_upperHalfPlane : IsHyperbolicWith UpperHalfPlane (Real.log 24) := by
  sorry

/-! ## Layer 3: stability of quasi-geodesics -/

/-- `γ` is a `(c, b)`-quasi-geodesic on `[t, t']` (QuasiIsometries §2.3). -/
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

/-! ## Layer 5: Dehn's algorithm -/

/-- In a hyperbolic group, a nonempty word all of whose short subwords are geodesic does not
represent the identity (§5.2). -/
theorem exists_forall_wordProd_ne_one [Group.IsHyperbolic G] [Finite ι]
    (P : Group.Generators G ι) :
    ∃ k : ℕ, ∀ l : List (ι × Bool), l ≠ [] →
      (∀ l' : List (ι × Bool), l' <:+: l → l'.length ≤ k → P.IsGeodesic l') →
      P.wordProd l ≠ 1 := by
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
