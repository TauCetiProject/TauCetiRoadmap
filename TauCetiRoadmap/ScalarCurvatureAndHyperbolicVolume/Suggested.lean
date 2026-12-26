import Mathlib
import TauCeti.AlgebraicTopology.Singular.LocalHomology.SimplicialVolume
import TauCeti.Analysis.PDE.Yamabe.Quotient
import TauCeti.Geometry.Manifold.Basic
import TauCeti.Geometry.Manifold.Instances.UniversalCover
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Volume
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Basic
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Total
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Volume
import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Ricci
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic

/-!
# Scalar curvature and hyperbolic volume: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states, against the
pinned Mathlib and Tau Ceti and each with `sorry`, the headline theorems of the README whose
objects exist at the pins, together with the definitions they need, each with a real body.

Seven definitions are stated.

* `lobachevsky`, the Lobachevsky function `Л(θ) = −∫₀^θ log |2 sin t| dt`, and
  `regularIdealTetrahedronVolume`, the volume `v₃ = 3 Л(π/3) = 1.0149…` of the regular ideal
  tetrahedron in `ℍ³` (README, Conventions).
* `minScalarCurvature`, the infimum of the scalar curvature of a smooth metric.
* `perelmanVolume`, Perelman's scale-invariant volume
  `V_R(g) = vol(M, g) · (max(0, −R_min(g)/6))^(3/2)` of a smooth metric on a compact manifold
  (README, Conventions), and `totalVolume`, the total volume of a smooth metric on a compact
  manifold.
* `yamabeConstant`, the Yamabe invariant `Y(M, [g])` of the conformal class of a smooth metric:
  the infimum of Tau Ceti's Yamabe quotient over smooth positive functions (README §6.2).
* `volumeEntropy`, the volume entropy `h(g)` of a smooth metric on a closed manifold: the
  exponential growth rate of the volume of metric balls in the universal cover with the
  pulled-back metric (README §9.1).

The theorems stated are Perelman's inequality `v₃ ‖M‖ ≤ V_R(g)` on a closed connected oriented
three-manifold (README §5.3), its hyperbolic form `vol_hyp(M) ≤ V_R(g)` and the volume
inequality under `R ≥ −6` with its equality case (README §5.4), the absence of metrics of
nonnegative scalar curvature on closed hyperbolic three-manifolds (README §5.4), the bound
`Y(M, [g]) ≤ −6 (v₃ ‖M‖)^(2/3)` on the Yamabe invariant and the value `σ(M) = −6 vol(M)^(2/3)`
for closed hyperbolic `M` (README §6.2), and the Besson–Courtois–Gallot inequality
`h(g)ⁿ vol(M, g) ≥ |deg f| (n − 1)ⁿ vol(N)` with its equality case and its two Ricci forms
(README §9.4).

Not statable at the pins:
* everything about `C⁰` metrics, metrics with corners and their smoothings (README Layers 1–3,
  §5.5): the pins have smooth Riemannian metrics only, and no Riemannian manifolds with corners
  along a hypersurface;
* the relative simplicial volume, relative proportionality and Soma's theorem (README Layer 4):
  Tau Ceti has the relative fundamental class
  (`TauCeti.HomologicalOrientation.fundamentalClassRel`) but its `ℓ¹` seminorm
  (`SSet.homologyL1Seminorm`) is defined on absolute homology only, the hyperbolic volume
  `TauCeti.hypVolume` assumes a compact manifold, and the pins have no geometric decomposition
  whose hyperbolic pieces Soma's theorem sums over;
* the Agol–Storm–Thurston inequality and the Calegari–Freedman–Walker gluing inequality (README
  Layers 7–8): they are stated for doubles of a manifold along its boundary and for manifolds
  glued along a surface, and the pins have neither doubles nor gluings of smooth manifolds;
* the drilling bound (README §8.9): `vol(M ∖ γ)` is the hyperbolic volume of a noncompact
  manifold of finite volume, which `TauCeti.hypVolume` (for compact manifolds) does not cover,
  and the pins have no notion of a closed geodesic link with an embedded tube of radius `R`
  (Tau Ceti's normal exponential of a smooth embedding gives the map, not the tube radius).
-/

noncomputable section

open Bundle MeasureTheory
open scoped Manifold ContDiff

namespace TauCetiRoadmap.ScalarCurvatureAndHyperbolicVolume

/-! ## Conventions -/

/-- The **Lobachevsky function** `Л(θ) = −∫₀^θ log |2 sin t| dt` (README, Conventions). -/
def lobachevsky (θ : ℝ) : ℝ :=
  -∫ t in (0 : ℝ)..θ, Real.log |2 * Real.sin t|

/-- The volume `v₃ = 3 Л(π/3) = 1.0149…` of the regular ideal tetrahedron in `ℍ³`
(README, Conventions). -/
def regularIdealTetrahedronVolume : ℝ :=
  3 * lobachevsky (Real.pi / 3)

section Metric

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The infimum `R_min(g)` of the scalar curvature of a smooth metric `g` (README, Conventions).
On a compact manifold it is attained; on an empty manifold it is the junk value of `⨅` over an empty
type, and `perelmanVolume` is then `0` because the volume is. -/
def minScalarCurvature (g : ContMDiffRiemannianMetric I ∞ E (fun x : M ↦ TangentSpace I x)) :
    ℝ :=
  ⨅ x, g.scalarCurvature x

/-- **Perelman's volume** `V_R(g) = vol(M, g) · (max(0, −R_min(g)/6))^(3/2)` of a smooth metric
on a compact manifold (README, Conventions). It is invariant under constant rescaling of `g` in
dimension three, vanishes when `R_min(g) ≥ 0`, and equals `vol(M, g)` when `R_min(g) = −6`. -/
def perelmanVolume [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (g : ContMDiffRiemannianMetric I ∞ E (fun x : M ↦ TangentSpace I x)) : ℝ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI : IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := I) (n := ∞) (F := E) (V := fun x : M ↦ TangentSpace I x)
  TauCeti.riemannianTotalVolume I M *
    (max 0 (-(minScalarCurvature g) / 6)) ^ ((3 : ℝ) / 2)

/-- The total Riemannian volume of a smooth metric `g` on a compact manifold. -/
def totalVolume [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (g : ContMDiffRiemannianMetric I ∞ E (fun x : M ↦ TangentSpace I x)) : ℝ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI : IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := I) (n := ∞) (F := E) (V := fun x : M ↦ TangentSpace I x)
  TauCeti.riemannianTotalVolume I M

/-- The **Yamabe invariant** `Y(M, [g])` of the conformal class of a smooth metric `g` on a
compact manifold: the infimum of the Yamabe quotient `Q_g(u)` (Tau Ceti
`TauCeti.Yamabe.yamabeQuotient`) over smooth positive functions `u` (README §6.2). -/
def yamabeConstant [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (g : ContMDiffRiemannianMetric I ∞ E (fun x : M ↦ TangentSpace I x)) : ℝ :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI : IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := I) (n := ∞) (F := E) (V := fun x : M ↦ TangentSpace I x)
  ⨅ u : {u : M → ℝ // ContMDiff I 𝓘(ℝ, ℝ) ∞ u ∧ ∀ x, 0 < u x},
    TauCeti.Yamabe.yamabeQuotient I u.1

end Metric

/-! ## Layer 5: Perelman's volume inequality -/

section Three

variable {M : Type} [TopologicalSpace M] [T3Space M] [ConnectedSpace M] [CompactSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
  [MeasurableSpace M] [BorelSpace M]

/-- **Perelman's inequality** (README §5.3; Agol–Storm–Thurston, Theorem 3.1): on a closed
connected oriented three-manifold, every smooth metric `g` satisfies `v₃ ‖M‖ ≤ V_R(g)`, where
`‖M‖` is the simplicial volume. -/
theorem simplicialVolume_le_perelmanVolume
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 3)) 3)
    (hn : Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 3)
    (g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)) :
    regularIdealTetrahedronVolume * o.simplicialVolume hn ≤ perelmanVolume g := by
  sorry

/-- **The hyperbolic form of Perelman's inequality** (README §5.4): on a closed connected
hyperbolic three-manifold, every smooth metric `g` satisfies `vol_hyp(M) ≤ V_R(g)`. No
orientability is assumed; the README passes to the orientation double cover. -/
theorem hypVolume_le_perelmanVolume (h : TauCeti.IsHyperbolic (I := 𝓡 3) (M := M))
    (g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)) :
    TauCeti.hypVolume (I := 𝓡 3) h ≤ perelmanVolume g := by
  sorry

/-- **Scalar curvature at least `−6` bounds the volume below** (README §5.4): on a closed
connected hyperbolic three-manifold, a smooth metric with scalar curvature at least `−6` has
volume at least the hyperbolic volume, with equality exactly for the metrics of constant
curvature `−1`. -/
theorem hypVolume_le_totalVolume_of_scalarCurvature_ge
    (h : TauCeti.IsHyperbolic (I := 𝓡 3) (M := M))
    (g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (hR : ∀ x, -6 ≤ g.scalarCurvature x) :
    TauCeti.hypVolume (I := 𝓡 3) h ≤ totalVolume g ∧
      (TauCeti.hypVolume (I := 𝓡 3) h = totalVolume g ↔
        g.IsConstantCurvatureTensor (-1)) := by
  sorry

/-- **No nonnegative scalar curvature on hyperbolic manifolds** (README §5.4): a closed
connected hyperbolic three-manifold carries no smooth metric of nonnegative scalar curvature. -/
theorem not_forall_scalarCurvature_nonneg_of_isHyperbolic
    (h : TauCeti.IsHyperbolic (I := 𝓡 3) (M := M))
    (g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)) :
    ¬ ∀ x, 0 ≤ g.scalarCurvature x := by
  sorry

/-! ## Layer 6: scalar curvature and the topology of closed three-manifolds -/

/-- **The Yamabe invariant and simplicial volume** (README §6.2; Anderson, Perelman): on a closed
connected oriented three-manifold with positive simplicial volume, the conformal class of every
smooth metric has Yamabe invariant at most `−6 (v₃ ‖M‖)^(2/3)`. -/
theorem yamabeConstant_le_of_simplicialVolume_pos
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 3)) 3)
    (hn : Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 3)
    (hpos : 0 < o.simplicialVolume hn)
    (g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)) :
    yamabeConstant g ≤
      -6 * (regularIdealTetrahedronVolume * o.simplicialVolume hn) ^ ((2 : ℝ) / 3) := by
  sorry

/-- **The Yamabe invariant of a hyperbolic three-manifold** (README §6.2; Anderson, Perelman): on a
closed connected hyperbolic three-manifold `M`, orientable or not, the Yamabe invariant
`σ(M) = sup_g Y(M, [g])` equals `−6 vol(M)^(2/3)`, and the supremum is attained, by the conformal
class of the hyperbolic metric. -/
theorem isGreatest_range_yamabeConstant_of_isHyperbolic
    (h : TauCeti.IsHyperbolic (I := 𝓡 3) (M := M)) :
    IsGreatest (Set.range (yamabeConstant (I := 𝓡 3) (M := M)))
      (-6 * TauCeti.hypVolume (I := 𝓡 3) h ^ ((2 : ℝ) / 3)) := by
  sorry

end Three

/-! ## Layer 9: volume entropy rigidity -/

/-- The **volume entropy** `h(g)` of a smooth metric `g` on a closed manifold `M` (README §9.1):
pull `g` back to the universal cover `M̃` of `M` based at `x₀` (Tau Ceti's
`TauCeti.UniversalCover x₀`, whose projection is a local diffeomorphism) and take the upper limit
of `r⁻¹ log vol B̃(x̃₀, r)` as `r → ∞`, for the balls of the Riemannian distance of the lifted metric
about the lift `x̃₀` of `x₀` given by the constant path. Manning's theorem (README §9.1) makes it a
limit, independent of `x₀`. -/
def volumeEntropy
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {M : Type} [TopologicalSpace M] [CompactSpace M] [ChartedSpace E M]
    [IsManifold 𝓘(ℝ, E) ∞ M] (x₀ : M)
    (g : ContMDiffRiemannianMetric 𝓘(ℝ, E) ∞ E (fun x : M ↦ TangentSpace 𝓘(ℝ, E) x)) : ℝ :=
  haveI := (𝓘(ℝ, E)).locallyPathConnectedSpace_of_chartedSpace M
  haveI := (𝓘(ℝ, E)).semilocallySimplyConnectedSpace M
  haveI := ChartedSpace.secondCountable_of_sigmaCompact E M
  letI : RiemannianBundle (fun z : TauCeti.UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, E) z) :=
    ⟨(g.pullback TauCeti.UniversalCover.proj
      (by simpa using TauCeti.UniversalCover.contMDiff_proj (I := 𝓘(ℝ, E)) (n := ∞) x₀)
      (fun z ↦ (TauCeti.UniversalCover.isInvertible_mfderiv_proj (I := 𝓘(ℝ, E)) z).injective)
      ).toRiemannianMetric⟩
  letI : IsContinuousRiemannianBundle E
      (fun z : TauCeti.UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, E) z) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := 𝓘(ℝ, E)) (n := ∞) (F := E)
      (V := fun z : TauCeti.UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, E) z)
  letI : MeasurableSpace (TauCeti.UniversalCover x₀) := borel _
  haveI : BorelSpace (TauCeti.UniversalCover x₀) := ⟨rfl⟩
  Filter.limsup (fun r : ℝ ↦ Real.log ((TauCeti.riemannianVolume 𝓘(ℝ, E)
      (TauCeti.UniversalCover x₀)).real
        {z | Manifold.riemannianEDist 𝓘(ℝ, E)
          (TauCeti.UniversalCover.basepointLift x₀ : TauCeti.UniversalCover x₀) z <
            ENNReal.ofReal r}) / r) Filter.atTop

/-- **The Besson–Courtois–Gallot inequality** (README §9.4; Besson–Courtois–Gallot, for real
hyperbolic targets): let `f : M → N` be a continuous map of degree `d`, `f_*[M] = d [N]`, from a
closed connected oriented `n`-manifold to a closed connected oriented hyperbolic `n`-manifold,
`n ≥ 3`. Every smooth metric `g` on `M` satisfies `h(g)ⁿ vol(M, g) ≥ |d| (n − 1)ⁿ vol(N)`. When
`d ≠ 0`, equality holds exactly when `f` is homotopic to a smooth map `F` with `F^* g_N = c² g`
for a hyperbolic metric `g_N` on `N` and a constant `c > 0`, that is, to a Riemannian covering
`(M, c² g) → (N, g_N)`. -/
theorem volumeEntropy_pow_mul_totalVolume_ge
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {M N : Type}
    [TopologicalSpace M] [T3Space M] [ConnectedSpace M] [CompactSpace M]
    [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M] [MeasurableSpace M] [BorelSpace M]
    [TopologicalSpace N] [T3Space N] [ConnectedSpace N] [CompactSpace N]
    [ChartedSpace E N] [IsManifold 𝓘(ℝ, E) ∞ N] [MeasurableSpace N] [BorelSpace N]
    {n : ℕ} (hn : Module.finrank ℝ E = n) (h3 : 3 ≤ n)
    (oM : TauCeti.HomologicalOrientation M E n) (oN : TauCeti.HomologicalOrientation N E n)
    (hN : TauCeti.IsHyperbolic (I := 𝓘(ℝ, E)) (M := N)) (f : C(M, N)) {d : ℤ}
    (hf : oM.mapFundamentalClass hn f = d • oN.fundamentalClass hn) (x₀ : M)
    (g : ContMDiffRiemannianMetric 𝓘(ℝ, E) ∞ E (fun x : M ↦ TangentSpace 𝓘(ℝ, E) x)) :
    |(d : ℝ)| * ((n : ℝ) - 1) ^ n * TauCeti.hypVolume (I := 𝓘(ℝ, E)) hN ≤
        volumeEntropy x₀ g ^ n * totalVolume g ∧
      (d ≠ 0 →
        (|(d : ℝ)| * ((n : ℝ) - 1) ^ n * TauCeti.hypVolume (I := 𝓘(ℝ, E)) hN =
            volumeEntropy x₀ g ^ n * totalVolume g ↔
          ∃ (gN : TauCeti.HyperbolicMetric (I := 𝓘(ℝ, E)) (M := N)) (c : ℝ) (F : C(M, N)),
            0 < c ∧ F.Homotopic f ∧ ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, E) ∞ F ∧
              ∀ (x : M) (v w : TangentSpace 𝓘(ℝ, E) x),
                gN.metric.toRiemannianMetric.inner (F x) (mfderiv 𝓘(ℝ, E) 𝓘(ℝ, E) F x v)
                    (mfderiv 𝓘(ℝ, E) 𝓘(ℝ, E) F x w) =
                  c ^ 2 * g.toRiemannianMetric.inner x v w)) := by
  sorry

/-- **Besson–Courtois–Gallot, Ricci form** (README §9.4): with `f : M → N` of degree `d` as in
`volumeEntropy_pow_mul_totalVolume_ge`, every smooth metric `g` on `M` with
`Ric(g) ≥ −(n − 1) g` has `vol(M, g) ≥ |d| vol(N)`. -/
theorem abs_mul_hypVolume_le_totalVolume_of_ricci_ge
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {M N : Type}
    [TopologicalSpace M] [T3Space M] [ConnectedSpace M] [CompactSpace M]
    [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M] [MeasurableSpace M] [BorelSpace M]
    [TopologicalSpace N] [T3Space N] [ConnectedSpace N] [CompactSpace N]
    [ChartedSpace E N] [IsManifold 𝓘(ℝ, E) ∞ N] [MeasurableSpace N] [BorelSpace N]
    {n : ℕ} (hn : Module.finrank ℝ E = n) (h3 : 3 ≤ n)
    (oM : TauCeti.HomologicalOrientation M E n) (oN : TauCeti.HomologicalOrientation N E n)
    (hN : TauCeti.IsHyperbolic (I := 𝓘(ℝ, E)) (M := N)) (f : C(M, N)) {d : ℤ}
    (hf : oM.mapFundamentalClass hn f = d • oN.fundamentalClass hn)
    (g : ContMDiffRiemannianMetric 𝓘(ℝ, E) ∞ E (fun x : M ↦ TangentSpace 𝓘(ℝ, E) x))
    (hRic : ∀ (x : M) (v : TangentSpace 𝓘(ℝ, E) x),
      -((n : ℝ) - 1) * g.toRiemannianMetric.inner x v v ≤ g.ricciTensor x v v) :
    |(d : ℝ)| * TauCeti.hypVolume (I := 𝓘(ℝ, E)) hN ≤ totalVolume g := by
  sorry

/-- **Besson–Courtois–Gallot, Ricci form on the hyperbolic manifold itself** (README §9.4): on a
closed connected hyperbolic manifold of dimension `n ≥ 3`, orientable or not, a smooth metric `g`
with `Ric(g) ≥ −(n − 1) g` has volume at least the hyperbolic volume, with equality exactly for the
metrics of constant curvature `−1`. -/
theorem hypVolume_le_totalVolume_of_ricci_ge
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {M : Type} [TopologicalSpace M] [T3Space M] [ConnectedSpace M] [CompactSpace M]
    [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M] [MeasurableSpace M] [BorelSpace M]
    (hdim : 3 ≤ Module.finrank ℝ E)
    (h : TauCeti.IsHyperbolic (I := 𝓘(ℝ, E)) (M := M))
    (g : ContMDiffRiemannianMetric 𝓘(ℝ, E) ∞ E (fun x : M ↦ TangentSpace 𝓘(ℝ, E) x))
    (hRic : ∀ (x : M) (v : TangentSpace 𝓘(ℝ, E) x),
      -((Module.finrank ℝ E : ℝ) - 1) * g.toRiemannianMetric.inner x v v ≤
        g.ricciTensor x v v) :
    TauCeti.hypVolume (I := 𝓘(ℝ, E)) h ≤ totalVolume g ∧
      (TauCeti.hypVolume (I := 𝓘(ℝ, E)) h = totalVolume g ↔
        g.IsConstantCurvatureTensor (-1)) := by
  sorry

end TauCetiRoadmap.ScalarCurvatureAndHyperbolicVolume
