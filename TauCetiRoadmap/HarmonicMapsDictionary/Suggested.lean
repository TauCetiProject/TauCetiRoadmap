module

import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Geometry.Manifold.Riemannian.Basic
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Order.LiminfLimsup
import TauCeti.Geometry.Manifold.Riemannian.Boundary.OutwardUnitNormal
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Exponential
import TauCeti.Geometry.Manifold.Riemannian.Laplacian
import TauCeti.Geometry.Manifold.Riemannian.ParametricArea.Basic
import TauCeti.Geometry.Manifold.Riemannian.Sphere.Basic

/-!
# Harmonic maps, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti APIs, the headline theorems of the README's
summary, each with `sorry`, together with the definitions they need, each with a real body. The
README's other targets, API lists and Checks are not restated here.

Headline theorems stated here:

* *Tension and criticality* (README 2.1–2.2): a `C²` map between Riemannian manifolds without
  boundary is critical for the energy under every compactly supported `C²` variation exactly when
  its tension field vanishes (`forall_hasDerivAt_energyOn_iff_tensionField_eq_zero`); for a map into
  the round unit sphere `S^k ⊂ ℝ^(k+1)` the tension field, read in `ℝ^(k+1)`, is
  `Δ_g u + |du|² u` (`mvfderiv_coe_tensionField_sphere`).
* *Area and the Hopf differential* (README 3.1–3.2): if a `C¹` map from `ℂ` into a Riemannian
  manifold has finite energy on a measurable set equal to its area there, its Hopf differential
  vanishes almost everywhere on the set (`ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq`).
  The pointwise identity `J f = √(e² − 4|φ|²)` behind it is a README target, not stated here: it
  is algebra on the pinned Gram-determinant form of the Riemannian Jacobian.
* *The Korevaar–Schoen normalisation* (README 1.2, 7.3): with `c_n = 1/vol(Bⁿ)`, the
  Korevaar–Schoen density of a `C¹` map between Riemannian manifolds, the target read as a metric
  space, is `|du|²` (`tendsto_lintegral_ksApproxDensity`); near a regular point, a continuous map
  into a complete metric space that is energy minimizing for compactly supported perturbations
  (into a complete `ℝ`-tree, a harmonic map) is an isometric embedding of an interval composed
  with a smooth harmonic function `f`, and its density there is `|df|²`
  (`exists_harmonic_factor_of_isRegularPoint`).
* *Free boundary* (README 5.1): a nonconstant map from a compact connected Riemannian manifold
  with boundary into the closed unit ball, with harmonic components, sending the boundary into the
  sphere with normal derivative parallel to the position, meets the sphere exactly on the boundary,
  and there `⟨∂_ν u, u⟩ > 0` and `∂_ν u = ⟨∂_ν u, u⟩ u`
  (`preimage_sphere_eq_boundary_of_freeBoundary`).

Headline clause not statable at the pins:

* *The spectral index of a free-boundary map counts the weighted Steklov eigenvalues
  `σ_j(|∂_ν u|)` below `1`* (README 5.2 (b)). Neither pinned library has Steklov eigenvalues or a
  Dirichlet-to-Neumann operator; they are RiemannianGeometry R5e's. What the clause rests on, that
  the weight `|∂_ν u|` is smooth and positive, is the free-boundary theorem stated here.

Conventions. Riemannian manifolds carry Mathlib's `RiemannianBundle` on their tangent bundles, with
`IsContMDiffRiemannianBundle` (and `IsContinuousRiemannianBundle` where the Riemannian measure
`TauCeti.riemannianVolume` is used); the inner products and norms on tangent spaces are the
fibrewise ones of that class. `ℝ^m` is `EuclideanSpace ℝ (Fin m)`. Energies are lower Lebesgue
integrals in `ℝ≥0∞`.
-/

noncomputable section

open MeasureTheory Metric Set Filter Bundle Manifold TauCeti TauCeti.Manifold
open scoped ENNReal Topology Manifold ContDiff InnerProductSpace

namespace TauCetiRoadmap.HarmonicMapsDictionary

/-! ## Layer 1: energies of maps -/

/-- The **energy density** `e(u)(x) = ½|du_x|²` of a map `u : M → N` between Riemannian manifolds
(README 1.1): half the squared Hilbert–Schmidt norm `Σ_i |du_x(e_i)|²` of the differential over a
`g`-orthonormal basis `(e_i)` of `T_x M`, the norms on `T_(u x) N` being those of the metric of
`N` (KS24 §2; SS26 §2.2). It does not depend on the basis. Where `u` is not differentiable,
`mfderiv` is `0` and so is the density. -/
def energyDensity {E H M E' H' N : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [TopologicalSpace M] [ChartedSpace H M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [NormedAddCommGroup E'] [NormedSpace ℝ E'] [TopologicalSpace H']
    (J : ModelWithCorners ℝ E' H') [TopologicalSpace N] [ChartedSpace H' N]
    [RiemannianBundle (fun y : N ↦ TangentSpace J y)]
    (u : M → N) (x : M) : ℝ :=
  (∑ i, ‖mfderiv I J u x (stdOrthonormalBasis ℝ (TangentSpace I x) i)‖ ^ 2) / 2

/-- The **energy** `E(u; K) = ∫_K e(u) dv_g ∈ [0, ∞]` of a map between Riemannian manifolds on a
set `K` (README 1.1), for the Riemannian measure of the source. -/
def energyOn {E H M E' H' N : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]
    [MeasurableSpace M] [BorelSpace M] [LindelofSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    [NormedAddCommGroup E'] [NormedSpace ℝ E'] [TopologicalSpace H']
    (J : ModelWithCorners ℝ E' H') [TopologicalSpace N] [ChartedSpace H' N]
    [RiemannianBundle (fun y : N ↦ TangentSpace J y)]
    (u : M → N) (K : Set M) : ℝ≥0∞ :=
  ∫⁻ x in K, ENNReal.ofReal (energyDensity I J u x) ∂riemannianVolume I M

/-- The **Korevaar–Schoen constant** `c_n = 1/vol(Bⁿ) = n/ω_(n−1)` (README, Conventions), where
`ω_(n−1) = n vol(Bⁿ)` is the area of the unit sphere `S^(n−1)`. HWZ26 (16) uses `1/ω_(n−1)`
instead, which differs by the factor `n`. -/
def ksConstant (n : ℕ) : ℝ≥0∞ :=
  (volume (ball (0 : EuclideanSpace ℝ (Fin n)) 1))⁻¹

open Classical in
/-- The **approximate energy density** `e_ε(u)(x)` of a map `u` from a Riemannian `n`-manifold
into a metric space (README 1.2): when the closed `ε`-ball of `T_x M` lies in the domain of the
exponential map at `x`, it is `c_n ∫_(S_x) d(u(x), u(exp_x(εθ)))²/ε² dσ_x(θ)` over the unit
sphere `S_x` of `T_x M` with its area measure, here parametrized by the unit sphere of `ℝⁿ` through
an orthonormal basis of `T_x M` (the area measure is invariant under orthogonal maps); otherwise it
is `0` (HWZ26 §5.1, (16), with the constant `c_n`). -/
def ksApproxDensity {E H M X : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [PseudoMetricSpace X] (u : M → X) (ε : ℝ) (x : M) : ℝ≥0∞ :=
  if closedBall (0 : TangentSpace I x) ε ⊆ expDomain I M x then
    ksConstant (Module.finrank ℝ (TangentSpace I x)) *
      ∫⁻ θ : sphere (0 : EuclideanSpace ℝ (Fin (Module.finrank ℝ (TangentSpace I x)))) 1,
        ENNReal.ofReal (dist (u x) (u (riemannianExp I M x
          (ε • (stdOrthonormalBasis ℝ (TangentSpace I x)).repr.symm θ))) ^ 2 / ε ^ 2)
        ∂(volume : Measure (EuclideanSpace ℝ (Fin (Module.finrank ℝ (TangentSpace I x))))).toSphere
  else 0

/-- The **Korevaar–Schoen energy** `E(u; U)` of a map into a metric space on a set `U` (README
1.2): half the supremum, over continuous `φ : M → [0, 1]` with compact support inside `U`, of
`limsup_(ε → 0+) ∫ φ e_ε dv_g`. For `U` open it is the energy of the restriction of `u` to `U`;
`E(u; M)` is half the Korevaar–Schoen mass. -/
def ksEnergyOn {E H M X : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    [MeasurableSpace M] [BorelSpace M] [LindelofSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    [PseudoMetricSpace X] (u : M → X) (U : Set M) : ℝ≥0∞ :=
  (⨆ (φ : M → ℝ) (_ : Continuous φ) (_ : HasCompactSupport φ) (_ : tsupport φ ⊆ U)
      (_ : ∀ x, φ x ∈ Icc (0 : ℝ) 1),
    limsup (fun ε : ℝ ↦ ∫⁻ x, ENNReal.ofReal (φ x) * ksApproxDensity I u ε x
      ∂riemannianVolume I M) (𝓝[>] 0)) / 2

/-- **Membership in `W^(1,2)_loc(M, X)`** for a map into a metric space (README 1.2): `u` is
almost everywhere strongly measurable, `∫_K d(u(x), p)² dv_g < ∞` for every compact `K` and every
`p ∈ X`, and `u` has finite Korevaar–Schoen energy on every relatively compact open set (HWZ26
§5.1). -/
def MemW12Loc {E H M X : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    [MeasurableSpace M] [BorelSpace M] [LindelofSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    [PseudoMetricSpace X] (u : M → X) : Prop :=
  AEStronglyMeasurable u (riemannianVolume I M) ∧
    (∀ K : Set M, IsCompact K → ∀ p : X,
      ∫⁻ x in K, edist (u x) p ^ 2 ∂riemannianVolume I M < ⊤) ∧
    ∀ U : Set M, IsOpen U → IsCompact (closure U) → ksEnergyOn I u U < ⊤

/-- **The Korevaar–Schoen normalisation** (README 1.2). For a `C¹` map `u` from a Riemannian
manifold without boundary into a Riemannian manifold `N` with its Riemannian distance, and every
continuous compactly supported `φ ≥ 0`, `∫ φ e_ε(u) dv_g → ∫ φ |du|² dv_g` as `ε → 0+`: with the
constant `c_n` the Korevaar–Schoen energy density of `u` is `|du|² = 2 e(u)`. With HWZ26's
constant it would be `|du|²/n`. -/
theorem tendsto_lintegral_ksApproxDensity {E H M E' H' N : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [I.Boundaryless] [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I ∞ M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E'] [TopologicalSpace H']
    (J : ModelWithCorners ℝ E' H') [MetricSpace N] [ChartedSpace H' N] [IsManifold J ∞ N]
    [RiemannianBundle (fun y : N ↦ TangentSpace J y)]
    [IsContMDiffRiemannianBundle J ∞ E' (fun y : N ↦ TangentSpace J y)]
    [IsRiemannianManifold J N]
    {u : M → N} (hu : ContMDiff I J 1 u) {φ : M → ℝ} (hφ : Continuous φ)
    (hφs : HasCompactSupport φ) (hφ0 : 0 ≤ φ) :
    Tendsto (fun ε : ℝ ↦ ∫⁻ x, ENNReal.ofReal (φ x) * ksApproxDensity I u ε x
        ∂riemannianVolume I M) (𝓝[>] 0)
      (𝓝 (∫⁻ x, ENNReal.ofReal (φ x * (2 * energyDensity I J u x)) ∂riemannianVolume I M)) := by
  sorry

/-! ## Layer 2: tension field and harmonic maps -/

/-- The **tension field** `τ(u)(x) = Σ_i ∇du(e_i, e_i)` of a map `u : M → N` between Riemannian
manifolds (README 2.1), over a `g`-orthonormal basis `(e_i)` of `T_x M`. The term `∇du(v, v)` is
the covariant acceleration at `t = 0`, for the Levi-Civita connection of `N`, of the curve
`t ↦ u(exp_x(t v))`: the image of a geodesic of `M` has acceleration `∇du(γ′, γ′) + du(∇_γ′ γ′)`,
and the second term vanishes (KS24 (2.1); JLS25 §1). The definition is meant for sources without
boundary; at a boundary point the curves need not be defined on both sides of `0`. -/
def tensionField {E H M E' H' N : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E'] [TopologicalSpace H']
    (J : ModelWithCorners ℝ E' H') [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J ∞ N]
    [RiemannianBundle (fun y : N ↦ TangentSpace J y)]
    [IsContMDiffRiemannianBundle J ∞ E' (fun y : N ↦ TangentSpace J y)]
    (u : M → N) (x : M) : TangentSpace J (u x) :=
  ∑ i, CovariantDerivative.acceleration (CovariantDerivative.leviCivitaConnection J N)
    (fun t : ℝ ↦ u (riemannianExp I M x (t • stdOrthonormalBasis ℝ (TangentSpace I x) i))) 0

/-- **Tension and criticality** (README 2.1–2.2). A `C²` map `u` between Riemannian manifolds
without boundary, the source Hausdorff and second countable, is critical for the energy under
compactly supported variations exactly when its tension field vanishes: for every `C²` family
`Φ : ℝ × M → N` with `Φ(0, ·) = u` and `Φ(t, x) = u(x)` off a compact set `K`, the derivative
of `t ↦ E(Φ(t, ·); K)` at `0` is `0`, if and only if `τ(u) = 0`. The derivative is
`−∫_K ⟨τ(u), ∂_t Φ(0, ·)⟩ dv_g`, the first variation formula. The target must be without
boundary: the unit circle in the flat closed disc has `τ = −u ≠ 0`, but every variation staying
in the disc moves tangentially to the circle at `t = 0`, so the circle is critical. -/
theorem forall_hasDerivAt_energyOn_iff_tensionField_eq_zero {E H M E' H' N : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [I.Boundaryless] [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I ∞ M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E'] [TopologicalSpace H']
    (J : ModelWithCorners ℝ E' H') [J.Boundaryless] [TopologicalSpace N] [ChartedSpace H' N]
    [IsManifold J ∞ N] [RiemannianBundle (fun y : N ↦ TangentSpace J y)]
    [IsContMDiffRiemannianBundle J ∞ E' (fun y : N ↦ TangentSpace J y)]
    {u : M → N} (hu : ContMDiff I J 2 u) :
    (∀ Φ : ℝ × M → N, ContMDiff (𝓘(ℝ, ℝ).prod I) J 2 Φ → (∀ x, Φ (0, x) = u x) →
      ∀ K : Set M, IsCompact K → (∀ t x, x ∉ K → Φ (t, x) = u x) →
        HasDerivAt (fun t : ℝ ↦ (energyOn I J (fun x ↦ Φ (t, x)) K).toReal) 0 0) ↔
      ∀ x, tensionField I J u x = 0 := by
  sorry

/-- **The tension field of a map into the round sphere** (README 2.1). For a `C²` map `u` from a
Hausdorff Riemannian manifold without boundary into the unit sphere `S^k ⊂ ℝ^(k+1)` with its
round metric, the tension field, carried into `ℝ^(k+1)` by the differential of the inclusion, is
`Δ_g u + |du|² u`, where `Δ_g` is the Laplace–Beltrami operator applied to the coordinates of `u`
and `|du|² = 2 e(u)`: the acceleration on the sphere of a curve `c` is the tangential part
`c'' + |c'|² c` of its acceleration in `ℝ^(k+1)`, and the second derivatives of
`t ↦ f(exp_x(t e_i))` at `0` sum to `Δ_g f(x)`. -/
theorem mvfderiv_coe_tensionField_sphere {E H M : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [I.Boundaryless] [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I ∞ M] [T2Space M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)] {k : ℕ}
    {u : M → sphere (0 : EuclideanSpace ℝ (Fin (k + 1))) 1} (hu : ContMDiff I (𝓡 k) 2 u)
    (x : M) :
    mvfderiv (𝓡 k)
        ((↑) : sphere (0 : EuclideanSpace ℝ (Fin (k + 1))) 1 → EuclideanSpace ℝ (Fin (k + 1)))
        (u x) (tensionField I (𝓡 k) u x) =
      WithLp.toLp 2
          (fun i ↦ laplaceBeltrami I (fun y ↦ (u y : EuclideanSpace ℝ (Fin (k + 1))) i) x) +
        (2 * energyDensity I (𝓡 k) u x) • (u x : EuclideanSpace ℝ (Fin (k + 1))) := by
  sorry

/-- A map into a metric space is **energy minimizing for compactly supported perturbations**
(README 2.3): it lies in `W^(1,2)_loc`, and `E(u; U) ≤ E(v; U)` for every relatively compact open
`U` and every `v ∈ W^(1,2)_loc` agreeing with `u` almost everywhere off a compact subset of `U`.
Into Hadamard spaces and complete `ℝ`-trees these are the harmonic maps (HWZ26 §5.1; KS93 §2.2). -/
def IsEnergyMinimizing {E H M X : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    [MeasurableSpace M] [BorelSpace M] [LindelofSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    [PseudoMetricSpace X] (u : M → X) : Prop :=
  MemW12Loc I u ∧ ∀ U : Set M, IsOpen U → IsCompact (closure U) → ∀ v : M → X, MemW12Loc I v →
    ∀ K ⊆ U, IsCompact K → (∀ᵐ x ∂riemannianVolume I M, x ∉ K → v x = u x) →
      ksEnergyOn I u U ≤ ksEnergyOn I v U

/-! ## Layer 3: maps from surfaces -/

/-- The coefficient `φ` of the **Hopf differential** `Φ(f) = φ dz²` of a map `f` from `ℂ` into a
Riemannian manifold (README 3.1): `φ = ¼(|f_x|² − |f_y|² − 2i⟨f_x, f_y⟩)`, the value of `f*h` on
`∂_z = ½(∂_x − i∂_y)` extended complex-bilinearly (PW26 §3.2; SS26 §2.2). -/
def hopfDifferential {E' H' N : Type*}
    [NormedAddCommGroup E'] [NormedSpace ℝ E'] [TopologicalSpace H']
    (J : ModelWithCorners ℝ E' H') [TopologicalSpace N] [ChartedSpace H' N]
    [RiemannianBundle (fun y : N ↦ TangentSpace J y)] (f : ℂ → N) (z : ℂ) : ℂ :=
  (((‖mfderiv 𝓘(ℝ, ℂ) J f z ((1 : ℂ) : TangentSpace 𝓘(ℝ, ℂ) z)‖ ^ 2 -
      ‖mfderiv 𝓘(ℝ, ℂ) J f z (Complex.I : TangentSpace 𝓘(ℝ, ℂ) z)‖ ^ 2 : ℝ) : ℂ) -
    2 * ((⟪mfderiv 𝓘(ℝ, ℂ) J f z ((1 : ℂ) : TangentSpace 𝓘(ℝ, ℂ) z),
      mfderiv 𝓘(ℝ, ℂ) J f z (Complex.I : TangentSpace 𝓘(ℝ, ℂ) z)⟫_ℝ : ℝ) : ℂ) * Complex.I) / 4

/-- **Equality of area and energy forces conformality** (README 3.2). Let `f : ℂ → N` be `C¹` on
an open set `U` containing a measurable set `s`, into a Riemannian manifold with a continuous
metric. If the energy of `f` on `s` is finite and equal to its area on `s`, the Hopf differential
of `f` vanishes almost everywhere on `s`. Finiteness is needed: `(x, y) ↦ (2x, y)` has area and
energy `∞` on `ℂ` and Hopf differential `3/4`. The converse is Tau Ceti's
`TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae`. -/
theorem ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq {E' H' N : Type*}
    [NormedAddCommGroup E'] [NormedSpace ℝ E'] [TopologicalSpace H']
    (J : ModelWithCorners ℝ E' H') [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J 1 N]
    [RiemannianBundle (fun y : N ↦ TangentSpace J y)]
    [IsContinuousRiemannianBundle E' (fun y : N ↦ TangentSpace J y)]
    {f : ℂ → N} {U s : Set ℂ} (hU : IsOpen U) (hf : ContMDiffOn 𝓘(ℝ, ℂ) J 1 f U) (hsU : s ⊆ U)
    (hs : MeasurableSet s) (hE : mapDirichletEnergyOn J f s ≠ ⊤)
    (hA : parametricAreaOn J f s = mapDirichletEnergyOn J f s) :
    ∀ᵐ z ∂volume.restrict s, hopfDifferential J f z = 0 := by
  sorry

/-! ## Layer 5: free boundary and spectral index -/

/-- **Free-boundary maps meet the sphere exactly on the boundary** (README 5.1). Let `M` be a
compact connected Riemannian manifold with boundary, with a `C¹` metric, and `u : M → ℝ^(k+1)` a
smooth map into the closed unit ball whose components are harmonic in the interior, which sends
the boundary into the unit sphere, and whose outward normal derivative `∂_ν u` is parallel to `u`
at every boundary point. If `u` is not constant, then `u⁻¹(S^k) = ∂M`, and at every boundary
point `⟨∂_ν u, u⟩ > 0` and `∂_ν u = ⟨∂_ν u, u⟩ u`, so `|∂_ν u| = ⟨∂_ν u, u⟩` is positive (strong
maximum principle and Hopf boundary lemma for `|u|²`; KS24 Definition 4.17; KS24b §2.4). -/
theorem preimage_sphere_eq_boundary_of_freeBoundary {n k : ℕ} {M : Type*} [TopologicalSpace M]
    [ChartedSpace (EuclideanHalfSpace (n + 1)) M] [IsManifold (𝓡∂ (n + 1)) ∞ M]
    [CompactSpace M] [ConnectedSpace M] [T2Space M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    [IsContMDiffRiemannianBundle (𝓡∂ (n + 1)) 1 (EuclideanSpace ℝ (Fin (n + 1)))
      (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    {u : M → EuclideanSpace ℝ (Fin (k + 1))}
    (hu : ContMDiff (𝓡∂ (n + 1)) 𝓘(ℝ, EuclideanSpace ℝ (Fin (k + 1))) ∞ u)
    (hball : ∀ x, ‖u x‖ ≤ 1)
    (hharm : ∀ i x, x ∈ (𝓡∂ (n + 1)).interior M →
      laplaceBeltrami (𝓡∂ (n + 1)) (fun y ↦ u y i) x = 0)
    (hsphere : ∀ q : (𝓡∂ (n + 1)).boundary M, ‖u q‖ = 1)
    (hpar : ∀ q : (𝓡∂ (n + 1)).boundary M, ∃ c : ℝ,
      mvfderiv (𝓡∂ (n + 1)) u q (outwardUnitNormal q) = c • u q)
    (hnc : ∃ x y, u x ≠ u y) :
    u ⁻¹' sphere 0 1 = (𝓡∂ (n + 1)).boundary M ∧
      ∀ q : (𝓡∂ (n + 1)).boundary M,
        0 < ⟪mvfderiv (𝓡∂ (n + 1)) u q (outwardUnitNormal q), u q⟫_ℝ ∧
        mvfderiv (𝓡∂ (n + 1)) u q (outwardUnitNormal q) =
          ⟪mvfderiv (𝓡∂ (n + 1)) u q (outwardUnitNormal q), u q⟫_ℝ • u q := by
  sorry

/-! ## Layer 7: two-valued forms and maps into ℝ-trees -/

/-- A point `p` is a **regular point** of a map `u` into a metric space (README 7.3) if `u` maps
some neighbourhood of `p` into a geodesic: the image of an isometric embedding of an interval of
`ℝ` (HWZ26 Definition 5.3, with balls). -/
def IsRegularPoint {M T : Type*} [TopologicalSpace M] [PseudoMetricSpace T] (u : M → T)
    (p : M) : Prop :=
  ∃ V ∈ 𝓝 p, ∃ S : Set ℝ, S.OrdConnected ∧ ∃ ι : S → T, Isometry ι ∧ u '' V ⊆ range ι

/-- **Regular points of energy-minimizing maps** (README 7.3). Let `T` be a complete metric space
and `u` a continuous map from a Riemannian manifold without boundary into `T`, energy minimizing
for compactly supported perturbations. Every regular point `p` has an open neighbourhood `V` on
which `u = ι ∘ f` with `ι` an isometric embedding of an interval and `f` smooth and harmonic, and
on `V` the Korevaar–Schoen density of `u` is `|df|²`, with the constant `c_n` (HWZ26 Definition
5.3, §5.3). Neither that `T` is a tree nor that it is complete (the standing hypothesis of README
1.2) is used: a competitor for `f` on a relatively compact open `U` with closure in `V`, clamped
to the compact interval `f(closure U)` and composed with `ι`, is a competitor for `u` with no
larger energy, so `f` is a Sobolev function minimizing the Dirichlet energy, a weak solution of
`Δ_g f = 0`, smooth by interior elliptic regularity in charts (PDE §5.1). For a complete
`ℝ`-tree these maps are the continuous representatives of the harmonic maps, which are locally
Lipschitz (KS93 Theorem 2.4.6). -/
theorem exists_harmonic_factor_of_isRegularPoint {E H M T : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) [I.Boundaryless] [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I ∞ M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    [MetricSpace T] [CompleteSpace T] {u : M → T} (hu : IsEnergyMinimizing I u)
    (huc : Continuous u) {p : M} (hp : IsRegularPoint u p) :
    ∃ V : Set M, IsOpen V ∧ p ∈ V ∧ ∃ (S : Set ℝ) (ι : S → T) (f : M → ℝ),
      S.OrdConnected ∧ Isometry ι ∧ (∀ x ∈ V, ∃ hx : f x ∈ S, u x = ι ⟨f x, hx⟩) ∧
      ContMDiffOn I 𝓘(ℝ) ∞ f V ∧ (∀ x ∈ V, laplaceBeltrami I f x = 0) ∧
      ∀ φ : M → ℝ, Continuous φ → HasCompactSupport φ → tsupport φ ⊆ V → 0 ≤ φ →
        Tendsto (fun ε : ℝ ↦ ∫⁻ x, ENNReal.ofReal (φ x) * ksApproxDensity I u ε x
            ∂riemannianVolume I M) (𝓝[>] 0)
          (𝓝 (∫⁻ x, ENNReal.ofReal (φ x * ‖mgradient I f x‖ ^ 2) ∂riemannianVolume I M)) := by
  sorry

end TauCetiRoadmap.HarmonicMapsDictionary
