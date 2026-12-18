import Mathlib
import TauCeti.Topology.MetricSpace.Length
import TauCeti.Topology.MetricSpace.CATZero
import TauCeti.AlgebraicTopology.UniversalCover.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Sectional.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Regularity

/-!
# CAT(0) spaces, Part II: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that can be stated against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the definitions they need; every definition has a real body.

The definitions are the model trigonometry of Layer 1 (`modelDiam`, `modelDistOfAngle`,
`comparisonAngle`), the Alexandrov angle of Layer 2 (`alexandrovAngle`), the CAT(κ) class, the
local notion of curvature at most κ and local isometries of Layer 3 (`IsCATSpace`,
`HasCurvatureLE`, `IsLocalIsometry`), the κ-cone and the spherical join of Layer 5 (`KappaCone`,
`kappaConeDist`, `SphericalJoin`, `sphericalJoinDist`) and the translation length of Layer 10
(`translationLength`). All of them use explicit formulas, so that no model space type is needed to
state comparison.

The following headline theorems of the README are not stated here.

* Bridson's theorem, the link condition, the global criteria of §9.2, Gromov's flag condition and
  the cube complex criterion (Layers 8 and 9): they are statements about M_κ-polyhedral complexes,
  all-right simplicial complexes, cube complexes and their links, the carriers of
  PolyhedralAndCubicalComplexesDictionary, which the pins do not have.
* The universal-cover form of the Cartan–Hadamard theorem (§6.3) and the lift of a local isometry
  to an isometric embedding of universal covers onto a convex subset (§7.1): they need the induced
  length metric of §6.1 on `TauCeti.UniversalCover`, which the pins do not have. The simply
  connected form (`cartan_hadamard`), asphericity and the injectivity on fundamental groups are
  stated.
* The cone topology on the bordification of a complete CAT(0) space, its compactness for proper
  spaces (§12.2) and its comparison with the Gromov boundary (§12.3): they need the visual boundary
  and the Gromov boundary of CoarseGeometryOfGroupsDictionary §3.2, which the pins do not have.
* The gluing theorems and trees of CAT(0) spaces (Layer 13) and Haefliger's developability
  theorem with the developability of groupoids of local isometries (Layer 14): they need glued
  spaces, scwols, complexes of groups and étale groupoids of local isometries, constructions of
  those layers that the pins do not have.
-/

noncomputable section

open Set Metric Filter Topology TauCeti
open scoped ENNReal ContDiff

universe u

namespace TauCetiRoadmap.CATZeroSpacesPartII

/-! ## Layer 1: model trigonometry and comparison triangles -/

/-- 1.1 The diameter `D_κ` of the model plane: `π/√κ` for `κ > 0`, and `∞` otherwise. -/
def modelDiam (κ : ℝ) : ℝ≥0∞ :=
  if 0 < κ then ENNReal.ofReal (Real.pi / Real.sqrt κ) else ⊤

/-- 1.1 The law of cosines in the model plane `M_κ²`: the third side of the triangle with sides
`a, b` enclosing the angle `θ`. Meaningful for `a, b ≥ 0`, `θ ∈ [0, π]` and, when `κ > 0`,
`a + b ≤ D_κ`. -/
def modelDistOfAngle (κ a b θ : ℝ) : ℝ :=
  if κ = 0 then Real.sqrt (a ^ 2 + b ^ 2 - 2 * a * b * Real.cos θ)
  else if 0 < κ then
    Real.arccos (Real.cos (Real.sqrt κ * a) * Real.cos (Real.sqrt κ * b) +
      Real.sin (Real.sqrt κ * a) * Real.sin (Real.sqrt κ * b) * Real.cos θ) / Real.sqrt κ
  else
    Real.arcosh (Real.cosh (Real.sqrt (-κ) * a) * Real.cosh (Real.sqrt (-κ) * b) -
      Real.sinh (Real.sqrt (-κ) * a) * Real.sinh (Real.sqrt (-κ) * b) * Real.cos θ) /
      Real.sqrt (-κ)

/-- 1.1 The comparison angle: the angle between the sides `a` and `b`, opposite the side `c`, of
the triangle of `M_κ²` with side lengths `a, b, c`. Meaningful for `a, b > 0` and admissible
`(a, b, c)` (triangle inequalities and perimeter less than `2 D_κ`). -/
def comparisonAngle (κ a b c : ℝ) : ℝ :=
  if κ = 0 then Real.arccos ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * a * b))
  else if 0 < κ then
    Real.arccos ((Real.cos (Real.sqrt κ * c) -
      Real.cos (Real.sqrt κ * a) * Real.cos (Real.sqrt κ * b)) /
      (Real.sin (Real.sqrt κ * a) * Real.sin (Real.sqrt κ * b)))
  else
    Real.arccos ((Real.cosh (Real.sqrt (-κ) * a) * Real.cosh (Real.sqrt (-κ) * b) -
      Real.cosh (Real.sqrt (-κ) * c)) /
      (Real.sinh (Real.sqrt (-κ) * a) * Real.sinh (Real.sqrt (-κ) * b)))

/-! ## Layer 2: Alexandrov angles in metric spaces -/

/-- 2.1 The Alexandrov angle at `p` between two curves issuing from `p` (in practice geodesic
segments from `p`): the upper limit, as `(s, t) → (0⁺, 0⁺)`, of the Euclidean comparison angle of
the triangle `p, γ s, σ t` (BH I.1.12). No curvature hypothesis is involved. -/
def alexandrovAngle {X : Type*} [PseudoMetricSpace X] (p : X) (γ σ : ℝ → X) : ℝ :=
  limsup (fun st : ℝ × ℝ =>
      comparisonAngle 0 (dist p (γ st.1)) (dist p (σ st.2)) (dist (γ st.1) (σ st.2)))
    (𝓝[>] (0 : ℝ) ×ˢ 𝓝[>] (0 : ℝ))

/-- 2.1 The triangle inequality for Alexandrov angles (BH I.1.14). -/
theorem alexandrovAngle_le_add {X : Type*} [PseudoMetricSpace X] {p x y z : X}
    {γ σ ρ : ℝ → X} (hγ : IsGeodesicSegment γ p x) (hσ : IsGeodesicSegment σ p y)
    (hρ : IsGeodesicSegment ρ p z) (hx : dist p x ≠ 0) (hy : dist p y ≠ 0) (hz : dist p z ≠ 0) :
    alexandrovAngle p γ ρ ≤ alexandrovAngle p γ σ + alexandrovAngle p σ ρ := sorry

/-! ## Layer 3: CAT(κ) spaces and spaces of curvature at most κ -/

/-- 3.1 A pseudometric space is CAT(κ) (BH II.1.1) when points at distance less than `D_κ` are
joined by geodesic segments and, for every triangle `x, y, z` of perimeter less than `2 D_κ`, points
on two sides from the common vertex `x` are no farther apart than their comparison points in
`M_κ²`. Completeness is not part of it. -/
class IsCATSpace (κ : ℝ) (X : Type*) [PseudoMetricSpace X] : Prop where
  exists_isGeodesicSegment : ∀ x y : X, edist x y < modelDiam κ →
    ∃ γ : ℝ → X, IsGeodesicSegment γ x y
  dist_le : ∀ ⦃x y z : X⦄, ENNReal.ofReal (dist x y + dist y z + dist z x) < 2 * modelDiam κ →
    ∀ ⦃γ σ : ℝ → X⦄, IsGeodesicSegment γ x y → IsGeodesicSegment σ x z →
    ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      dist (γ s) (σ t) ≤ modelDistOfAngle κ (s * dist x y) (t * dist x z)
        (comparisonAngle κ (dist x y) (dist x z) (dist y z))

/-- 3.1 A pseudometric space has curvature at most `κ` (BH II.1.2) when every point has an open
ball which, with the induced metric, is CAT(κ). -/
def HasCurvatureLE (κ : ℝ) (X : Type*) [PseudoMetricSpace X] : Prop :=
  ∀ x : X, ∃ r > 0, IsCATSpace κ (ball x r)

/-- 3.1 A local isometry: every point has a ball on which the map preserves distances. -/
def IsLocalIsometry {Y X : Type*} [PseudoMetricSpace Y] [PseudoMetricSpace X] (f : Y → X) :
    Prop :=
  ∀ y : Y, ∃ r > 0, ∀ a ∈ ball y r, ∀ b ∈ ball y r, dist (f a) (f b) = dist a b

/-- 3.1 CAT(0) in the sense of this roadmap is Tau Ceti's CAT(0). -/
theorem isCATSpace_zero_iff {X : Type*} [PseudoMetricSpace X] :
    IsCATSpace 0 X ↔ IsCATZeroSpace X := sorry

/-- 3.2 Angle comparison characterizes CAT(κ) among `D_κ`-geodesic spaces (BH II.1.7). -/
theorem isCATSpace_iff_alexandrovAngle_le {κ : ℝ} {X : Type*} [PseudoMetricSpace X]
    (hgeo : ∀ x y : X, edist x y < modelDiam κ → ∃ γ : ℝ → X, IsGeodesicSegment γ x y) :
    IsCATSpace κ X ↔ ∀ ⦃p x y : X⦄ ⦃γ σ : ℝ → X⦄, IsGeodesicSegment γ p x →
      IsGeodesicSegment σ p y → dist p x ≠ 0 → dist p y ≠ 0 →
      ENNReal.ofReal (dist p x + dist x y + dist y p) < 2 * modelDiam κ →
      alexandrovAngle p γ σ ≤ comparisonAngle κ (dist p x) (dist p y) (dist x y) := sorry

/-- 3.3 A CAT(κ) space is CAT(κ') for every `κ' ≥ κ` (BH II.1.12). -/
theorem IsCATSpace.mono {κ κ' : ℝ} (hκ : κ ≤ κ') {X : Type*} [PseudoMetricSpace X]
    [IsCATSpace κ X] : IsCATSpace κ' X := sorry

/-- 3.3 A CAT(κ) space has curvature at most `κ`. -/
theorem IsCATSpace.hasCurvatureLE {κ : ℝ} {X : Type*} [PseudoMetricSpace X] [IsCATSpace κ X] :
    HasCurvatureLE κ X := sorry

/-- 3.5 For `κ < 0`, a CAT(κ) space is Gromov hyperbolic, with a constant depending only on `κ`
(BH III.H.1.2). -/
theorem IsCATSpace.exists_gromovProduct {κ : ℝ} (hκ : κ < 0) :
    ∃ δ : ℝ, ∀ (X : Type*) [PseudoMetricSpace X] [IsCATSpace κ X], ∀ w x y z : X,
      min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z := sorry

/-! ## Layer 5: cones and spherical joins -/

/-- 5.1 The carrier of the κ-cone over `Y`: the vertex `none` and the points `[r, y]` with
`r > 0`, and `r ≤ D_κ/2` when `κ > 0` (BH I.5.6). -/
def KappaCone (κ : ℝ) (Y : Type*) : Type _ :=
  Option ({r : ℝ // 0 < r ∧ (0 < κ → r ≤ Real.pi / (2 * Real.sqrt κ))} × Y)

/-- 5.1 The κ-cone distance: `d(o, [r, y]) = r` and
`d([r, y], [s, y']) = modelDistOfAngle κ r s (min π (d(y, y')))`. -/
def kappaConeDist (κ : ℝ) {Y : Type*} [PseudoMetricSpace Y] :
    KappaCone κ Y → KappaCone κ Y → ℝ
  | none, none => 0
  | none, some q => q.1.1
  | some p, none => p.1.1
  | some p, some q => modelDistOfAngle κ p.1.1 q.1.1 (min Real.pi (dist p.2 q.2))

/-- 5.1 The κ-cone distance is a metric. -/
theorem exists_metricSpace_kappaCone (κ : ℝ) (Y : Type*) [MetricSpace Y] :
    ∃ m : MetricSpace (KappaCone κ Y), ∀ a b, m.dist a b = kappaConeDist κ a b := sorry

/-- 5.2 The carrier of the spherical join `Y₁ * Y₂` (BH I.5.13): the points `cos α y₁ + sin α y₂`,
recorded as `(α, y₁, y₂)` with `α ∈ [0, π/2]`, where the coordinate `y₁` is absent exactly when
`α = π/2` and the coordinate `y₂` exactly when `α = 0`. -/
def SphericalJoin (Y₁ Y₂ : Type*) : Type _ :=
  {z : ℝ × Option Y₁ × Option Y₂ // z.1 ∈ Icc 0 (Real.pi / 2) ∧
    (z.2.1 = none ↔ z.1 = Real.pi / 2) ∧ (z.2.2 = none ↔ z.1 = 0)}

/-- 5.2 The spherical join distance: `d(z, z') ∈ [0, π]` with
`cos d(z, z') = cos α cos α' cos d(y₁, y₁') + sin α sin α' cos d(y₂, y₂')`, distances in `Y₁` and
`Y₂` truncated at `π`; a term whose coordinate is absent has weight `cos α = 0` or `sin α = 0`. -/
def sphericalJoinDist {Y₁ Y₂ : Type*} [PseudoMetricSpace Y₁] [PseudoMetricSpace Y₂]
    (z z' : SphericalJoin Y₁ Y₂) : ℝ :=
  Real.arccos
    (Real.cos z.1.1 * Real.cos z'.1.1 *
        (match z.1.2.1, z'.1.2.1 with
          | some a, some b => Real.cos (min Real.pi (dist a b))
          | _, _ => 0) +
      Real.sin z.1.1 * Real.sin z'.1.1 *
        (match z.1.2.2, z'.1.2.2 with
          | some a, some b => Real.cos (min Real.pi (dist a b))
          | _, _ => 0))

/-- 5.2 The spherical join distance is a metric. -/
theorem exists_metricSpace_sphericalJoin (Y₁ Y₂ : Type*) [MetricSpace Y₁] [MetricSpace Y₂] :
    ∃ m : MetricSpace (SphericalJoin Y₁ Y₂), ∀ a b, m.dist a b = sphericalJoinDist a b := sorry

/-- 5.3 Berestovskii's theorem (BH II.3.14): the κ-cone over `Y` is CAT(κ) if and only if `Y` is
CAT(1), for every metric structure on the cone whose distance is the cone distance. -/
theorem isCATSpace_kappaCone_iff (κ : ℝ) (Y : Type*) [MetricSpace Y]
    (m : MetricSpace (KappaCone κ Y)) (hm : ∀ a b, m.dist a b = kappaConeDist κ a b) :
    @IsCATSpace κ (KappaCone κ Y) m.toPseudoMetricSpace ↔ IsCATSpace 1 Y := sorry

/-- 5.3 The spherical join of `Y₁` and `Y₂` is CAT(1) if and only if `Y₁` and `Y₂` are (BH II.3.15),
for every metric structure on the join whose distance is the join distance. -/
theorem isCATSpace_join_iff (Y₁ Y₂ : Type*) [MetricSpace Y₁] [MetricSpace Y₂]
    (m : MetricSpace (SphericalJoin Y₁ Y₂)) (hm : ∀ a b, m.dist a b = sphericalJoinDist a b) :
    @IsCATSpace 1 (SphericalJoin Y₁ Y₂) m.toPseudoMetricSpace ↔
      IsCATSpace 1 Y₁ ∧ IsCATSpace 1 Y₂ := sorry

/-! ## Layer 6: the Cartan–Hadamard theorem -/

/-- 6.3 The Cartan–Hadamard theorem, simply connected form (BH II.4.1; AKP, Theorem 9.65): a
complete simply connected length space of curvature at most `κ ≤ 0` is CAT(κ). -/
theorem cartan_hadamard {κ : ℝ} (hκ : κ ≤ 0) {X : Type*} [MetricSpace X] [CompleteSpace X]
    [IsLengthSpace X] [SimplyConnectedSpace X] (h : HasCurvatureLE κ X) : IsCATSpace κ X :=
  sorry

/-- 6.3 A complete length space of curvature at most `0` is aspherical: its universal cover is
contractible (BH II.4.1). -/
theorem HasCurvatureLE.contractibleSpace_universalCover {X : Type*} [MetricSpace X]
    [CompleteSpace X] [IsLengthSpace X] (h : HasCurvatureLE 0 X) (x₀ : X) :
    ContractibleSpace (UniversalCover x₀) := sorry

/-- 6.4 The fundamental group of a complete length space of curvature at most `0` is
torsion-free. -/
theorem HasCurvatureLE.eq_one_of_isOfFinOrder {X : Type*} [MetricSpace X] [CompleteSpace X]
    [IsLengthSpace X] (h : HasCurvatureLE 0 X) (x : X) {g : FundamentalGroup X x}
    (hg : IsOfFinOrder g) : g = 1 := sorry

section Riemannian

open Bundle Manifold

/-- 6.5 A connected Riemannian manifold, with its Riemannian distance, whose sectional curvature is
at most `κ` has curvature at most `κ` (BH II.1A.6). The bound is Tau Ceti's sectional curvature of
the Levi-Civita connection on linearly independent pairs, as in the Rauch comparison theorem. -/
theorem hasCurvatureLE_of_sectionalCurvature_le {E H M : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
    [I.Boundaryless] [MetricSpace M] [SecondCountableTopology M] [ChartedSpace H M]
    [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsRiemannianManifold I M] {κ : ℝ}
    (hK : ∀ (x : M) (u v : TangentSpace I x), LinearIndependent ℝ ![u, v] →
      (CovariantDerivative.leviCivitaConnection I M).sectionalCurvature
        (CovariantDerivative.isMetricCompatible_leviCivitaConnection I) x u v ≤ κ) :
    HasCurvatureLE κ M := sorry

/-- 6.5 Hadamard manifolds: a complete simply connected Riemannian manifold, with its Riemannian
distance, whose sectional curvature is at most `κ ≤ 0` is CAT(κ) (BH II.1A.6 with II.4.1). -/
theorem isCATSpace_of_sectionalCurvature_le {E H M : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
    [I.Boundaryless] [MetricSpace M] [SecondCountableTopology M] [ChartedSpace H M]
    [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsRiemannianManifold I M] [CompleteSpace M] [SimplyConnectedSpace M] {κ : ℝ} (hκ : κ ≤ 0)
    (hK : ∀ (x : M) (u v : TangentSpace I x), LinearIndependent ℝ ![u, v] →
      (CovariantDerivative.leviCivitaConnection I M).sectionalCurvature
        (CovariantDerivative.isMetricCompatible_leviCivitaConnection I) x u v ≤ κ) :
    IsCATSpace κ M := sorry

end Riemannian

/-! ## Layer 7: local isometries and locally convex subspaces -/

/-- 7.1 A local isometry between complete connected length spaces of curvature at most `0` is
injective on fundamental groups (BH II.4.14). -/
theorem IsLocalIsometry.injective_fundamentalGroup_map {Y X : Type*} [MetricSpace Y]
    [MetricSpace X] [CompleteSpace Y] [CompleteSpace X] [IsLengthSpace Y] [IsLengthSpace X]
    [PathConnectedSpace Y] [PathConnectedSpace X] (hY : HasCurvatureLE 0 Y)
    (hX : HasCurvatureLE 0 X) (f : C(Y, X)) (hf : IsLocalIsometry f) (y : Y) :
    Function.Injective (FundamentalGroup.map f y) := sorry

/-! ## Layer 10: isometries of CAT(0) spaces -/

/-- 10.1 The translation length `|g| = inf_x d(x, g x)` of an isometry. -/
def translationLength {X : Type*} [MetricSpace X] (g : X ≃ᵢ X) : ℝ :=
  ⨅ x : X, dist x (g x)

/-- 10.2 A hyperbolic isometry of a complete CAT(0) space (its displacement attains a positive
minimum at `x₀`) has an axis through `x₀`, translated by `|g|` (BH II.6.8). -/
theorem exists_axis {X : Type*} [MetricSpace X] [CompleteSpace X] [IsCATZeroSpace X]
    (g : X ≃ᵢ X) {x₀ : X} (hmin : ∀ x, dist x₀ (g x₀) ≤ dist x (g x))
    (hpos : 0 < translationLength g) :
    ∃ c : ℝ → X, Isometry c ∧ c 0 = x₀ ∧ ∀ t, g (c t) = c (t + translationLength g) := sorry

/-- 10.2 The minimal set `Min(g) = {x : d(x, g x) = |g|}` of a hyperbolic isometry of a complete
CAT(0) space is the isometric image of an `ℓ²` product `Y × ℝ` on which `g` acts as
`(y, t) ↦ (y, t + |g|)` (BH II.6.8). -/
theorem exists_isometry_prod_minSet {X : Type u} [MetricSpace X] [CompleteSpace X]
    [IsCATZeroSpace X] (g : X ≃ᵢ X) {x₀ : X} (hmin : ∀ x, dist x₀ (g x₀) ≤ dist x (g x))
    (hpos : 0 < translationLength g) :
    ∃ (Y : Type u) (_ : MetricSpace Y) (e : WithLp 2 (Y × ℝ) → X), Isometry e ∧
      range e = {x | dist x (g x) = translationLength g} ∧
      ∀ y t, g (e (WithLp.toLp 2 (y, t))) = e (WithLp.toLp 2 (y, t + translationLength g)) :=
  sorry

/-! ## Layer 11: the flat torus theorem and CAT(0) groups -/

/-- 11.1 The flat torus theorem (BH II.7.1), flat form: if `ℤⁿ` acts properly by semisimple
isometries on a complete CAT(0) space, some isometric copy of `ℝⁿ` is invariant and the action on
it is by translations through a lattice. -/
theorem flat_torus {X : Type*} [MetricSpace X] [CompleteSpace X] [IsCATZeroSpace X] (n : ℕ)
    [AddAction (Fin n → ℤ) X] [IsIsometricVAdd (Fin n → ℤ) X]
    (hproper : ∀ x : X, ∃ r > 0,
      {a : Fin n → ℤ | ∃ y ∈ ball x r, a +ᵥ y ∈ ball x r}.Finite)
    (hss : ∀ a : Fin n → ℤ, ∃ x : X, ∀ y : X, dist x (a +ᵥ x) ≤ dist y (a +ᵥ y)) :
    ∃ (F : EuclideanSpace ℝ (Fin n) → X) (τ : (Fin n → ℤ) →+ EuclideanSpace ℝ (Fin n)),
      Isometry F ∧ (∀ a v, a +ᵥ F v = F (v + τ a)) ∧
        LinearIndependent ℝ (fun i : Fin n => τ (Pi.single i 1)) := sorry

/-- 11.2 The solvable subgroup theorem (BH II.7.8, with II.7.5): if `Γ` acts properly and
cocompactly by isometries on a complete CAT(0) space, every virtually solvable subgroup of `Γ` is
finitely generated and virtually abelian. -/
theorem solvable_subgroup {Γ X : Type*} [Group Γ] [MetricSpace X] [CompleteSpace X]
    [IsCATZeroSpace X] [MulAction Γ X] [IsIsometricSMul Γ X]
    (hproper : ∀ x : X, ∃ r > 0, {g : Γ | ∃ y ∈ ball x r, g • y ∈ ball x r}.Finite)
    (hcocpt : ∃ K : Set X, IsCompact K ∧ ∀ x : X, ∃ g : Γ, g • x ∈ K)
    (H : Subgroup Γ) (hH : ∃ S : Subgroup H, S.FiniteIndex ∧ Group.IsSolvable S) :
    H.FG ∧ ∃ A : Subgroup H, A.FiniteIndex ∧ ∀ a ∈ A, ∀ b ∈ A, a * b = b * a := sorry

/-- 11.3 The flat plane theorem (BH III.H.1.5): a proper CAT(0) space whose isometry group acts
cocompactly is Gromov hyperbolic if and only if it contains no isometric copy of the Euclidean
plane. -/
theorem flat_plane {X : Type*} [MetricSpace X] [ProperSpace X] [IsCATZeroSpace X]
    (hcocpt : ∃ K : Set X, IsCompact K ∧ ∀ x : X, ∃ g : X ≃ᵢ X, g x ∈ K) :
    (∃ δ : ℝ, ∀ w x y z : X,
        min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z) ↔
      ¬ ∃ f : EuclideanSpace ℝ (Fin 2) → X, Isometry f := sorry

/-! ## Layer 12: the boundary at infinity -/

/-- 12.1 In a complete CAT(0) space every geodesic ray has exactly one asymptotic ray from each
point (BH II.8.2). -/
theorem existsUnique_ray_asymptotic {X : Type*} [MetricSpace X] [CompleteSpace X]
    [IsCATZeroSpace X] (c : Ici (0 : ℝ) → X) (hc : Isometry c) (x : X) :
    ∃! c' : Ici (0 : ℝ) → X, Isometry c' ∧ c' ⟨0, Set.mem_Ici.2 le_rfl⟩ = x ∧
      BddAbove (range fun t => dist (c t) (c' t)) := sorry

end TauCetiRoadmap.CATZeroSpacesPartII
