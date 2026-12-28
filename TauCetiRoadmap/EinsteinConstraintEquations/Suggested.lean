module

public import Mathlib
public import TauCeti.Analysis.PDE.Yamabe.FirstEigenvalue
public import TauCeti.Analysis.PDE.Yamabe.ConformalLaplacian
public import TauCeti.Analysis.Convex.SchauderFixedPoint
public import TauCeti.AlgebraicTopology.Singular.BrouwerFixedPoint
public import TauCeti.Geometry.Manifold.Riemannian.Killing.Basic
public import TauCeti.Geometry.Manifold.Riemannian.AsymptoticallyEuclidean.Flux

/-!
# The Einstein constraint equations: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that its definitions can state, against the pinned
Mathlib and Tau Ceti, with `sorry` proofs and the definitions they need. These are suggested forms;
the README's other statements are targets of the same standing, stated in prose.

Conventions (README, Conventions).
- `n = finrank ℝ E ≥ 3`. On a manifold, `Δ = div grad` is Tau Ceti's `laplaceBeltrami`, `Δ⁺ = −Δ`,
  and `L_g = a_nΔ⁺ + Scal_g` is Tau Ceti's `conformalLaplacian`, with `a_n = 4(n − 1)/(n − 2)`.
- `N₊ = (n + 2)/(n − 2)` and `N₋ = (3n − 2)/(n − 2)` (`expPlus`, `expMinus`); the Lichnerowicz
  operator is `L_gφ − aφ^{−N₋} + bφ^{N₊}` (`lichnerowicz`).
- `λ₁` is Tau Ceti's `firstEigenvalue`, the first eigenvalue of `L_g` on a closed manifold.
- On a Euclidean space `E`, the conformal Killing operator `LX = DX + DXᵀ − (2/n)(div X)·id` is
  `flatConfKilling`, an endomorphism at each point, and the vector Laplacian
  `Δ_L X = ΔX + (1 − 2/n)∇div X` is `flatVectorLaplacian`, with Mathlib's Laplacian
  `Laplacian.laplacian` on inner product spaces.

Stated here: the Euclidean conformal Killing fields and their decay (§2.1); monotone iteration
(§3.1, in full); sub- and supersolutions on closed manifolds (§3.2); uniqueness for the Lichnerowicz
equation (§3.3); Isenberg's classification (§4.2); homogeneous solutions of the flat vector
Laplacian (§5.2); Brill–Lindquist data (§8.3); Euclidean static potentials (§9.1).

Partial forms. These declarations state part of their section; the rest of the section is stated
in the README only.
- §2.1: `flatConfKilling_eq_zero_iff` and `flatConfKilling_eq_zero_of_tendsto_zero` are the last
  bullet without the dimension `(n + 1)(n + 2)/2`; the adjoint, the Weitzenböck formula, covariance
  and ellipticity on manifolds.
- §3.2: `exists_solution_between` is the smooth case, without the least and greatest solutions;
  continuous coefficients.
- §3.3: `lichnerowicz_eq_of_ne_zero` and `lichnerowicz_proportional` are the two bullets for smooth
  `a`, `b` and smooth solutions; continuous coefficients.
- §4.2: `cmc_lichnerowicz_iff` is the classification for smooth `a`; uniqueness is §3.3's
  `lichnerowicz_eq_of_ne_zero` and `lichnerowicz_proportional`.
- §5.2: `flatVectorLaplacian_homogeneous_eq_zero` is the vanishing in the first bullet for real
  degrees and real fields; complex degrees, the exact set of degrees and the weighted isomorphism.
- §8.3: `harmonicOnNhd_brillLindquist` and `tendsto_massFlux_brillLindquist` are the harmonicity and
  the mass at infinity, the latter through Tau Ceti's `TauCeti.normalizedCoordinateFlux`; the ends
  at the points `x_i` and their masses.
- §9.1: `exists_eq_add_inner_of_hessian_eq` is the second bullet; constant scalar curvature and the
  space forms.

Stated in the README only, each for the reason given:
- Layer 1, §2.2, the first two bullets of §2.3, Layer 6, the rest of Layer 7, Layers 10 and 11:
  symmetric 2-tensors on manifolds with their divergence, Lie derivatives of metrics, initial data
  sets and the constraint map are not defined here;
- the positive-kernel bullet of §7.2: the inverse of `a_nΔ⁺ + V` on a closed manifold and its
  integral kernel are not defined here;
- the covariance bullet of §2.3: stating it needs two Riemannian-bundle instances on `M`, the metric
  and its conformal rescaling;
- §3.4, §4.1 and §4.3: the first eigenfunction and seeds are not defined here;
- §5.1, §§5.3–5.6 and §9.3: weighted Sobolev spaces on AE manifolds and the ADM mass of AE
  manifolds are not defined here (Tau Ceti's weighted classes and mass flux are on `ℝⁿ`);
- §9.2: variations of Riemannian metrics and weighted spaces vanishing at `∂Ω` are not defined
  here;
- §§8.1–8.2: conformally flat metrics on manifolds are not defined here; Schwarzschild data is the
  case `N = 1` of `brillLindquist`, and its mass at infinity is Tau Ceti's
  `TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow`.

Suggested home: `TauCeti/Analysis/PDE/EinsteinConstraints/`, with §3.1 in
`TauCeti/Order/` or next to Tau Ceti's fixed-point theorems.

The `#check` lines at the end name the Tau Ceti declarations of the README's contracts and its
Mathlib declarations other than `fderiv`, `Function.iterate` and `InnerProductSpace.HarmonicOnNhd`,
which the statements use directly; all come from the imports.
-/

@[expose] public section

noncomputable section

open Bundle MeasureTheory Set Metric Filter Function TauCeti Module
open scoped ContDiff Topology Manifold RealInnerProductSpace

namespace TauCetiRoadmap.EinsteinConstraintEquations

/-! ### Conventions -/

/-- The exponent `N₊ = (n + 2)/(n − 2)` of the Lichnerowicz equation. -/
def expPlus (n : ℕ) : ℝ := ((n : ℝ) + 2) / ((n : ℝ) - 2)

/-- The exponent `N₋ = (3n − 2)/(n − 2)` of the Lichnerowicz equation. -/
def expMinus (n : ℕ) : ℝ := (3 * (n : ℝ) - 2) / ((n : ℝ) - 2)

/-! ### Euclidean operators: §2.1, §5.2, §8.3, §9.1 -/

section Euclidean

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The divergence `div X = tr DX` of a vector field on a Euclidean space. -/
def flatDiv (X : E → E) (x : E) : ℝ :=
  LinearMap.trace ℝ E (fderiv ℝ X x).toLinearMap

/-- The **conformal Killing operator** on a Euclidean space, `LX = DX + DXᵀ − (2/n)(div X)·id`,
as an endomorphism at each point (README, Conventions and §2.1). -/
def flatConfKilling (X : E → E) (x : E) : E →L[ℝ] E :=
  fderiv ℝ X x + ContinuousLinearMap.adjoint (fderiv ℝ X x) -
    ((2 / (finrank ℝ E : ℝ)) * flatDiv X x) • ContinuousLinearMap.id ℝ E

/-- The **vector Laplacian** `Δ_L X = div(LX) = ΔX + (1 − 2/n)∇div X` on a Euclidean space
(README, §5.2). -/
def flatVectorLaplacian (X : E → E) (x : E) : E :=
  Laplacian.laplacian X x + (1 - 2 / (finrank ℝ E : ℝ)) • gradient (flatDiv X) x

/-- **§2.1, Euclidean conformal Killing fields.** For `n ≥ 3`, a smooth vector field on a Euclidean
space is a conformal Killing field if and only if it is
`a + Ax + cx + 2⟨b, x⟩x − |x|²b` with `A` skew. -/
theorem flatConfKilling_eq_zero_iff (hn : 3 ≤ finrank ℝ E) {X : E → E} (hX : ContDiff ℝ ∞ X) :
    (∀ x, flatConfKilling X x = 0) ↔
      ∃ (a b : E) (A : E →L[ℝ] E) (c : ℝ), ContinuousLinearMap.adjoint A = -A ∧
        ∀ x, X x = a + A x + c • x + (2 * ⟪b, x⟫) • x - ‖x‖ ^ 2 • b := by
  sorry

/-- **§2.1, no decaying Euclidean conformal Killing fields.** A conformal Killing field on a
Euclidean space of dimension `n ≥ 3` that tends to `0` at infinity is zero. -/
theorem flatConfKilling_eq_zero_of_tendsto_zero (hn : 3 ≤ finrank ℝ E) {X : E → E}
    (hX : ContDiff ℝ ∞ X) (hL : ∀ x, flatConfKilling X x = 0)
    (hlim : Tendsto X (cocompact E) (𝓝 0)) : X = 0 := by
  sorry

/-- **§5.2, homogeneous solutions of the flat vector Laplacian.** A vector field, smooth away from
the origin and homogeneous of degree `s` with `2 − n < s < 0`, that solves `Δ_L X = 0` away from
the origin is zero there. -/
theorem flatVectorLaplacian_homogeneous_eq_zero (hn : 3 ≤ finrank ℝ E) {X : E → E} {s : ℝ}
    (hX : ContDiffOn ℝ ∞ X {0}ᶜ) (hhom : ∀ t : ℝ, 0 < t → ∀ x : E, x ≠ 0 → X (t • x) = t ^ s • X x)
    (hs₁ : 2 - (finrank ℝ E : ℝ) < s) (hs₂ : s < 0)
    (hΔ : ∀ x : E, x ≠ 0 → flatVectorLaplacian X x = 0) :
    ∀ x : E, x ≠ 0 → X x = 0 := by
  sorry

/-- The **Brill–Lindquist conformal factor** `1 + Σᵢ mᵢ/(2|x − xᵢ|^{n−2})` (README, §8.3). For
`N = 1` it is the Schwarzschild factor of §8.2. -/
def brillLindquist {N : ℕ} (m : Fin N → ℝ) (c : Fin N → E) (x : E) : ℝ :=
  1 + ∑ i, m i / (2 * ‖x - c i‖ ^ (finrank ℝ E - 2))

/-- **§8.3, Brill–Lindquist data are time-symmetric vacuum data.** The Brill–Lindquist factor is
harmonic away from its poles. -/
theorem harmonicOnNhd_brillLindquist (hn : 3 ≤ finrank ℝ E) {N : ℕ} (m : Fin N → ℝ)
    (c : Fin N → E) :
    InnerProductSpace.HarmonicOnNhd (brillLindquist m c) {x | ∀ i, x ≠ c i} := by
  sorry

/-- **§9.1, Euclidean static potentials.** On a connected open subset of a Euclidean space of
dimension at least `2`, a `C²` function with `Hess N = (ΔN)⟨·, ·⟩` is affine. -/
theorem exists_eq_add_inner_of_hessian_eq (hn : 2 ≤ finrank ℝ E) {U : Set E} (hU : IsOpen U)
    (hUc : IsConnected U) {N : E → ℝ} (hN : ContDiffOn ℝ 2 N U)
    (hstat : ∀ x ∈ U, ∀ v w : E,
      fderiv ℝ (fderiv ℝ N) x v w = Laplacian.laplacian N x * ⟪v, w⟫) :
    ∃ (a : ℝ) (v : E), ∀ x ∈ U, N x = a + ⟪v, x⟫ := by
  sorry

end Euclidean

/-- **§8.3, the mass of Brill–Lindquist data at infinity.** Tau Ceti's normalized coordinate flux
(PositiveMass §0.2's mass) of `φ^{4/(n−2)} e`, `φ` the Brill–Lindquist factor and `e` the
Euclidean metric, tends to `Σᵢ mᵢ`. -/
theorem tendsto_massFlux_brillLindquist {n : ℕ} (hn : 3 ≤ n) {N : ℕ} (m : Fin N → ℝ)
    (c : Fin N → EuclideanSpace ℝ (Fin n)) :
    Tendsto (TauCeti.normalizedCoordinateFlux fun y : EuclideanSpace ℝ (Fin n) ↦ fun i j ↦
        if i = j then brillLindquist m c y ^ (4 / ((n : ℝ) - 2)) else 0)
      atTop (𝓝 (∑ i, m i)) := by
  sorry

/-! ### Layer 3: monotone iteration -/

section Iteration

/-- **§3.1, monotone iteration in an ordered metric space.** Let the order be closed and `T` be
continuous and monotone on `[a, b]`, with `a ≤ T a`, `T b ≤ b` and `T([a, b])` relatively compact.
Then `T` maps `[a, b]` into itself, `Tᵏa` increases and `Tᵏb` decreases, and `T` has a least and a
greatest fixed point in `[a, b]`, the limits of `Tᵏa` and of `Tᵏb`. -/
theorem monotone_iteration {X : Type*} [MetricSpace X] [PartialOrder X] [OrderClosedTopology X]
    {T : X → X} {a b : X} (hab : a ≤ b) (hT : ContinuousOn T (Icc a b))
    (hmono : MonotoneOn T (Icc a b)) (ha : a ≤ T a) (hb : T b ≤ b)
    (hK : IsCompact (closure (T '' Icc a b))) :
    MapsTo T (Icc a b) (Icc a b) ∧ Monotone (fun k ↦ T^[k] a) ∧ Antitone (fun k ↦ T^[k] b) ∧
    ∃ lo hi : X, IsLeast {x | x ∈ Icc a b ∧ T x = x} lo ∧
      IsGreatest {x | x ∈ Icc a b ∧ T x = x} hi ∧
      Tendsto (fun k ↦ T^[k] a) atTop (𝓝 lo) ∧ Tendsto (fun k ↦ T^[k] b) atTop (𝓝 hi) := by
  sorry

end Iteration

/-! ### Layers 3 and 4: the Lichnerowicz equation on closed manifolds -/

section Manifold

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

/-- The **Lichnerowicz operator** `L_gφ − aφ^{−N₋} + bφ^{N₊}` (README, Conventions). -/
def lichnerowicz (a b φ : M → ℝ) (x : M) : ℝ :=
  Yamabe.conformalLaplacian I φ x - a x * φ x ^ (-expMinus (finrank ℝ E)) +
    b x * φ x ^ expPlus (finrank ℝ E)

/-- **§3.2, sub- and supersolutions.** On a closed manifold, if `F` is smooth and `lo ≤ hi` are
smooth with `Δ⁺lo ≤ F(·, lo)` and `Δ⁺hi ≥ F(·, hi)`, then `Δ⁺φ = F(·, φ)` has a smooth solution
with `lo ≤ φ ≤ hi`. -/
theorem exists_solution_between [I.Boundaryless] [CompactSpace M] (F : M → ℝ → ℝ)
    (hF : ContMDiff (I.prod 𝓘(ℝ)) 𝓘(ℝ) ∞ (Function.uncurry F)) {lo hi : M → ℝ}
    (hlo : ContMDiff I 𝓘(ℝ) ∞ lo) (hhi : ContMDiff I 𝓘(ℝ) ∞ hi) (hle : lo ≤ hi)
    (hsub : ∀ x, -Manifold.laplaceBeltrami I lo x ≤ F x (lo x))
    (hsup : ∀ x, F x (hi x) ≤ -Manifold.laplaceBeltrami I hi x) :
    ∃ φ : M → ℝ, ContMDiff I 𝓘(ℝ) ∞ φ ∧ lo ≤ φ ∧ φ ≤ hi ∧
      ∀ x, -Manifold.laplaceBeltrami I φ x = F x (φ x) := by
  sorry

/-- **§3.3, uniqueness.** On a closed connected manifold, with smooth `a, b ≥ 0` not both zero, the
Lichnerowicz equation has at most one positive smooth solution. -/
theorem lichnerowicz_eq_of_ne_zero [I.Boundaryless] [CompactSpace M] [ConnectedSpace M]
    (hn : 3 ≤ finrank ℝ E) {a b φ₁ φ₂ : M → ℝ} (ha : ContMDiff I 𝓘(ℝ) ∞ a)
    (hb : ContMDiff I 𝓘(ℝ) ∞ b) (ha₀ : 0 ≤ a) (hb₀ : 0 ≤ b) (hab : a ≠ 0 ∨ b ≠ 0)
    (hφ₁ : ContMDiff I 𝓘(ℝ) ∞ φ₁) (hφ₂ : ContMDiff I 𝓘(ℝ) ∞ φ₂) (hpos₁ : ∀ x, 0 < φ₁ x)
    (hpos₂ : ∀ x, 0 < φ₂ x) (h₁ : ∀ x, lichnerowicz I a b φ₁ x = 0)
    (h₂ : ∀ x, lichnerowicz I a b φ₂ x = 0) : φ₁ = φ₂ := by
  sorry

/-- **§3.3, the exceptional case.** On a closed connected manifold, two positive smooth solutions of
`L_gφ = 0` are proportional. -/
theorem lichnerowicz_proportional [I.Boundaryless] [CompactSpace M] [ConnectedSpace M]
    (hn : 3 ≤ finrank ℝ E) {φ₁ φ₂ : M → ℝ} (hφ₁ : ContMDiff I 𝓘(ℝ) ∞ φ₁)
    (hφ₂ : ContMDiff I 𝓘(ℝ) ∞ φ₂) (hpos₁ : ∀ x, 0 < φ₁ x) (hpos₂ : ∀ x, 0 < φ₂ x)
    (h₁ : ∀ x, lichnerowicz I 0 0 φ₁ x = 0) (h₂ : ∀ x, lichnerowicz I 0 0 φ₂ x = 0) :
    ∃ c : ℝ, 0 < c ∧ φ₂ = c • φ₁ := by
  sorry

/-- **§4.2, Isenberg's classification.** On a closed connected manifold, with `a ≥ 0` smooth and
`β ≥ 0` constant, the Lichnerowicz equation `L_gφ − aφ^{−N₋} + βφ^{N₊} = 0` has a positive smooth
solution exactly in the cases listed, by the sign of `λ₁(L_g)`. -/
theorem cmc_lichnerowicz_iff [I.Boundaryless] [CompactSpace M] [ConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    (hn : 3 ≤ finrank ℝ E) {a : M → ℝ} (ha : ContMDiff I 𝓘(ℝ) ∞ a) (ha₀ : 0 ≤ a) {β : ℝ}
    (hβ : 0 ≤ β) :
    (∃ φ : M → ℝ, ContMDiff I 𝓘(ℝ) ∞ φ ∧ (∀ x, 0 < φ x) ∧
        ∀ x, lichnerowicz I a (fun _ ↦ β) φ x = 0) ↔
      (0 < Yamabe.firstEigenvalue I M ∧ a ≠ 0) ∨
        (Yamabe.firstEigenvalue I M = 0 ∧ ((a ≠ 0 ∧ 0 < β) ∨ (a = 0 ∧ β = 0))) ∨
        (Yamabe.firstEigenvalue I M < 0 ∧ 0 < β) := by
  sorry

end Manifold

end TauCetiRoadmap.EinsteinConstraintEquations

end

end

#check @TauCeti.Yamabe.conformalLaplacian
#check @TauCeti.Yamabe.conformalCoefficient
#check @TauCeti.Yamabe.scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian
#check @TauCeti.Yamabe.conformalLaplacian_rescale
#check @TauCeti.Yamabe.firstEigenvalue
#check @TauCeti.Yamabe.sign_sInf_weakYamabeQuotient_eq
#check @TauCeti.Manifold.laplaceBeltrami
#check @TauCeti.Manifold.divergence
#check @TauCeti.Manifold.IsKillingField
#check @TauCeti.schauderFixedPoint_closedConvex
#check @TauCeti.schauderFixedPoint_closedConvex_continuousOn
#check @TauCeti.brouwerFixedPoint_compactConvex
#check @TauCeti.normalizedCoordinateFlux
#check @TauCeti.coordinateFluxIntegrand_conformal
#check @TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow
#check @Laplacian.laplacian
#check @IsCoercive.continuousLinearEquivOfBilin
#check @HasStrictFDerivAt.implicitFunctionOfComplemented
#check @ImplicitFunctionData
#check @IsCompact.tendsto_subseq
#check @ContinuousLinearMap.adjoint
#check @gradient
#check @MeasureTheory.eLpNorm_le_eLpNorm_fderiv_of_eq
#check @InnerProductSpace.instLaplacian
#check @IsLeast
#check @IsGreatest
#check @OrderClosedTopology
#check @LinearMap.trace
#check @Real.rpow
