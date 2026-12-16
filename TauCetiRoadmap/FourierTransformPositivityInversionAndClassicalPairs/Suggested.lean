import Mathlib

/-!
# Fourier transform: positivity, pointwise inversion and classical pairs (target signatures)

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

The Fourier transform is Mathlib's `𝓕`, `𝓕 f ξ = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, on a finite-dimensional
real inner product space `V` with its Lebesgue measure `volume`; `finrank ℝ V` is the dimension
`n`. On `L²` it is Mathlib's `𝓕` on `Lp E 2`.

The headline theorems are `norm_fourierL1ToC0`, `integrable_fourier_of_nonneg`,
`integrable_bochnerRiesz`, `fourier_bochnerRiesz`, `fourier_bochnerRiesz_zero`,
`fourier_exp_neg_two_pi_norm`, `fourier_poissonKernel`, `convolution_poissonKernel`,
`fourier_triangle`, `fourier_sin_div_cosh_add_cos`, `tendsto_eLpNorm_fourier_indicator_ball_sub`,
`tendsto_eLpNorm_fourier_exp_neg_mul_norm_sub`, `sq_integral_norm_sq_le`,
`sq_integral_norm_sq_eq_iff`, `exists_differentiable_fourier_of_hasCompactSupport`,
`ae_eq_zero_of_hasCompactSupport_fourier` and `summable_and_continuous_periodization`; each has a
`sorry` proof. The definitions `fourierL1ToC0` and `bochnerRiesz` are owned here and complete;
`poissonKernel` is a verbatim copy of the definition of RealVariableHarmonicAnalysis (Layer 3,
Conventions). `fourierL1ToC0_apply` and `toBCF_fourierL1ToC0` carry their proofs.

The prose headlines of the README, and why each is prose: uniform continuity of `𝓕 f` (one Mathlib
lemma applied to `fourierL1ToC0`); the same statements for `𝓕⁻` (`𝓕⁻ f w = 𝓕 f (−w)`); inversion
at continuity points under a nonnegative transform (Mathlib's
`MeasureTheory.Integrable.fourierInv_fourier_eq` applied to `integrable_fourier_of_nonneg`); the ball (`fourier_bochnerRiesz` at `a = 0`);
self-duality of `sech(πx)` (one value of a consumed formula). The README also records consumed
results of other roadmaps and of Tau Ceti; they are not targets of this roadmap.
-/

noncomputable section

open MeasureTheory Filter Topology Module Set
open scoped Real FourierTransform InnerProductSpace ComplexOrder ZeroAtInfty
  BoundedContinuousFunction SchwartzMap

namespace TauCetiRoadmap.FourierTransformPositivityInversionAndClassicalPairs

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  [MeasurableSpace V] [BorelSpace V]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-! ## Layer 1: the Fourier transform on `L¹` -/

/-! ### 1.1 The map `L¹ → C₀` -/

variable (V E) in
/-- **The Fourier transform `L¹(V; E) → C₀(V; E)`** (README §1.1). The value at an `L¹` class is
the Fourier integral of any representative; continuity and the bound `‖𝓕 f‖_∞ ≤ ‖f‖₁` come from
Mathlib's `Real.Lp.fourierTransformCLM`, and vanishing at infinity from the Riemann–Lebesgue lemma
`tendsto_integral_exp_inner_smul_cocompact`. -/
def fourierL1ToC0 : Lp E 1 (volume : Measure V) →L[ℂ] C₀(V, E) :=
  LinearMap.mkContinuous
    { toFun := fun f =>
        { toFun := 𝓕 (f : V → E)
          continuous_toFun := (Real.Lp.fourierTransform f).continuous
          zero_at_infty' := tendsto_integral_exp_inner_smul_cocompact (f : V → E) }
      map_add' f g := ZeroAtInftyContinuousMap.toBCF_injective _ _ <| by
        ext w
        exact congrArg (fun F : V →ᵇ E => F w) ((Real.Lp.fourierTransformCLM V E).map_add f g)
      map_smul' c f := ZeroAtInftyContinuousMap.toBCF_injective _ _ <| by
        ext w
        exact congrArg (fun F : V →ᵇ E => F w)
          ((Real.Lp.fourierTransformCLM V E).map_smul c f) }
    1 fun f => by
      rw [← ZeroAtInftyContinuousMap.norm_toBCF_eq_norm]
      exact (Real.Lp.fourierTransformCLM V E).le_of_opNorm_le
        ((Real.Lp.fourierTransformCLM V E).opNorm_le_bound zero_le_one fun g => by
          rw [one_mul, BoundedContinuousFunction.norm_le (norm_nonneg _)]
          intro w
          rw [Real.Lp.fourierTransformCLM_apply, Real.Lp.fourierTransform_apply]
          refine (Real.norm_fourier_le_integral_norm _ _).trans ?_
          exact (L1.norm_eq_integral_norm g).symm.le) f

omit [CompleteSpace E] in
/-- The value of `fourierL1ToC0` at `w` is the Fourier integral of a representative. -/
theorem fourierL1ToC0_apply (f : Lp E 1 (volume : Measure V)) (w : V) :
    fourierL1ToC0 V E f w = 𝓕 (f : V → E) w :=
  rfl

omit [CompleteSpace E] in
/-- As a bounded continuous function, `fourierL1ToC0 V E f` is Mathlib's
`Real.Lp.fourierTransformCLM V E f`. -/
theorem toBCF_fourierL1ToC0 (f : Lp E 1 (volume : Measure V)) :
    (fourierL1ToC0 V E f).toBCF = Real.Lp.fourierTransformCLM V E f :=
  rfl

/-- **The norm of `L¹ → C₀` is one** for a nontrivial target space (README §1.1). -/
theorem norm_fourierL1ToC0 [Nontrivial E] : ‖fourierL1ToC0 V E‖ = 1 := by
  sorry

#check @ZeroAtInftyContinuousMap.uniformContinuous
#check @Real.norm_fourier_le_integral_norm
#check @Real.fourierInv_eq_fourier_neg

/-! ### 1.2 Nonnegative transforms -/

/-- **A nonnegative transform is integrable** (README §1.2). If `f` is integrable, continuous at
`0`, and `𝓕 f ξ` is a nonnegative real for every `ξ`, then `𝓕 f` is integrable and
`∫ 𝓕 f = f 0`. -/
theorem integrable_fourier_of_nonneg {f : V → ℂ} (hf : Integrable f) (h0 : ContinuousAt f 0)
    (hpos : ∀ ξ, 0 ≤ 𝓕 f ξ) : Integrable (𝓕 f) ∧ ∫ ξ, 𝓕 f ξ = f 0 := by
  sorry

#check @Real.tendsto_integral_gaussian_smul'
#check @VectorFourier.integral_fourierIntegral_smul_eq_flip
#check @MeasureTheory.Integrable.fourierInv_fourier_eq

/-! ## Layer 2: classical pairs -/

/-! ### 2.1 Bochner–Riesz functions -/

/-- **The Bochner–Riesz function** `m_a(x) = (1 − ‖x‖²)^a` on the open unit ball and `0` outside,
for a complex exponent `a` (README §2.1). The base is a positive real on the open ball, so the
complex power is the principal one. For `a = 0` it is the indicator of the open unit ball. -/
def bochnerRiesz (a : ℂ) : V → ℂ :=
  (Metric.ball (0 : V) 1).indicator fun x => ((1 - ‖x‖ ^ 2 : ℝ) : ℂ) ^ a

/-- **Integrability of the Bochner–Riesz function** for `Re a > −1` (README §2.1). -/
theorem integrable_bochnerRiesz {a : ℂ} (ha : -1 < a.re) :
    Integrable (bochnerRiesz (V := V) a) := by
  sorry

/-- **The Bochner–Riesz pair** (README §2.1): for `Re a > −1` and `ξ ≠ 0`,
`𝓕 m_a(ξ) = Γ(a + 1) π^{−a} J_{n/2+a}(2π‖ξ‖) ‖ξ‖^{−n/2−a}`. -/
theorem fourier_bochnerRiesz {a : ℂ} (ha : -1 < a.re) {ξ : V} (hξ : ξ ≠ 0) :
    𝓕 (bochnerRiesz (V := V) a) ξ = Complex.Gamma (a + 1) / (π : ℂ) ^ a *
      Complex.besselJ ((finrank ℝ V : ℂ) / 2 + a) (2 * π * ‖ξ‖) /
        (‖ξ‖ : ℂ) ^ ((finrank ℝ V : ℂ) / 2 + a) := by
  sorry

/-- **The value at the origin** (README §2.1): for `Re a > −1`,
`𝓕 m_a(0) = ∫ m_a = π^{n/2} Γ(a + 1)/Γ(n/2 + a + 1)`. -/
theorem fourier_bochnerRiesz_zero {a : ℂ} (ha : -1 < a.re) :
    𝓕 (bochnerRiesz (V := V) a) 0 = (π : ℂ) ^ ((finrank ℝ V : ℂ) / 2) *
      Complex.Gamma (a + 1) / Complex.Gamma ((finrank ℝ V : ℂ) / 2 + a + 1) := by
  sorry

#check @Complex.betaIntegral
#check @Complex.Gamma_mul_Gamma_eq_betaIntegral

/-! ### 2.2 The exponential and the Poisson kernel -/

/-- **The transform of `e^{−2π‖x‖}`** (README §2.2):
`𝓕(e^{−2π‖·‖})(ξ) = Γ((n+1)/2) π^{−(n+1)/2} (1 + ‖ξ‖²)^{−(n+1)/2}`. -/
theorem fourier_exp_neg_two_pi_norm (ξ : V) :
    𝓕 (fun x : V => (Real.exp (-(2 * π * ‖x‖)) : ℂ)) ξ =
      ((Real.Gamma ((finrank ℝ V + 1) / 2) * π ^ (-((finrank ℝ V + 1 : ℝ) / 2)) *
        (1 + ‖ξ‖ ^ 2) ^ (-((finrank ℝ V + 1 : ℝ) / 2)) : ℝ) : ℂ) := by
  sorry

/-- The **Poisson kernel** `P_t(x) = c_n t (t² + |x|²)^{−(n+1)/2}`, with
`c_n = Γ((n + 1)/2)/π^{(n+1)/2}` so that `∫ P_t = 1` (Conventions). Verbatim copy of the
definition of RealVariableHarmonicAnalysis (Conventions; `Suggested.lean`, Layer 3), which owns
it. -/
def poissonKernel (n : ℕ) (t : ℝ) (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  Real.Gamma (((n : ℝ) + 1) / 2) / Real.pi ^ (((n : ℝ) + 1) / 2) * t /
    (t ^ 2 + ‖x‖ ^ 2) ^ (((n : ℝ) + 1) / 2)

/-- **The transform of the Poisson kernel** (README §2.2): for `t > 0`, `P_t` is integrable on
`ℝⁿ` and `𝓕 P_t(ξ) = e^{−2πt‖ξ‖}`. -/
theorem fourier_poissonKernel {n : ℕ} {t : ℝ} (ht : 0 < t) :
    Integrable (poissonKernel n t) ∧
      ∀ ξ : EuclideanSpace ℝ (Fin n),
        𝓕 (fun x => (poissonKernel n t x : ℂ)) ξ = Real.exp (-(2 * π * t * ‖ξ‖)) := by
  sorry

/-- **The semigroup property** `P_s ⋆ P_t = P_{s+t}` for `s, t > 0` (README §2.2), as an
identity of functions. -/
theorem convolution_poissonKernel {n : ℕ} {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    convolution (poissonKernel n s) (poissonKernel n t) (ContinuousLinearMap.mul ℝ ℝ) volume =
      poissonKernel n (s + t) := by
  sorry

#check @Real.fourier_mul_convolution_eq
#check @fourier_gaussian_innerProductSpace
#check @ProbabilityTheory.cauchyPDFReal

/-! ### 2.3 The triangle -/

/-- **The triangle pair** (README §2.3): `𝓕(max(1 − |x|, 0))(ξ) = sinc(πξ)²`, with
`Real.sinc 0 = 1`. -/
theorem fourier_triangle (ξ : ℝ) :
    𝓕 (fun x : ℝ => ((max (1 - |x|) 0 : ℝ) : ℂ)) ξ = ((Real.sinc (π * ξ) ^ 2 : ℝ) : ℂ) := by
  sorry

/-! ### 2.4 Hyperbolic pairs -/

/-- **The ratio pair** (README §2.4): for `|a| < 1`, the transform of
`sin(πa)/(2(cosh πx + cos πa))` is `sinh(2πaξ)/sinh(2πξ)` for `ξ ≠ 0` and `a` at `ξ = 0`. -/
theorem fourier_sin_div_cosh_add_cos {a : ℝ} (ha : |a| < 1) (ξ : ℝ) :
    𝓕 (fun x : ℝ => ((Real.sin (π * a) /
        (2 * (Real.cosh (π * x) + Real.cos (π * a))) : ℝ) : ℂ)) ξ =
      if ξ = 0 then (a : ℂ) else
        ((Real.sinh (2 * π * a * ξ) / Real.sinh (2 * π * ξ) : ℝ) : ℂ) := by
  sorry

#check @Complex.integral_boundary_rect_eq_zero_of_differentiableOn

/-! ## Layer 3: `L²`, uncertainty and support -/

/-! ### 3.1 Truncation on `L²` -/

section L2

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- **Ball truncation converges in `L²`** (README §3.1): for `f ∈ L²(V; H)`, the Fourier integrals
of the truncations `f · 1_{B(0,N)}` converge in `L²` to the `L²` Fourier transform of `f`. -/
theorem tendsto_eLpNorm_fourier_indicator_ball_sub {f : V → H} (hf : MemLp f 2) :
    Tendsto (fun N : ℝ => eLpNorm (𝓕 ((Metric.ball (0 : V) N).indicator f) -
      ⇑(𝓕 (hf.toLp f) : Lp H 2 (volume : Measure V))) 2 volume) atTop (𝓝 0) := by
  sorry

/-- **Abel damping converges in `L²`** (README §3.1): for `f ∈ L²(V; H)`, the Fourier integrals of
`e^{−ε‖x‖} f` converge in `L²` to the `L²` Fourier transform of `f` as `ε → 0⁺`. -/
theorem tendsto_eLpNorm_fourier_exp_neg_mul_norm_sub {f : V → H} (hf : MemLp f 2) :
    Tendsto (fun ε : ℝ => eLpNorm (𝓕 (fun x => (Real.exp (-(ε * ‖x‖)) : ℂ) • f x) -
      ⇑(𝓕 (hf.toLp f) : Lp H 2 (volume : Measure V))) 2 volume) (𝓝[>] 0) (𝓝 0) := by
  sorry

#check @MeasureTheory.Lp.fourierTransformₗᵢ

end L2

/-! ### 3.2 Heisenberg's inequality -/

/-- **Heisenberg's inequality on `V`** with centres `y` and `z` (README §3.2): for a Schwartz
function `f` and `n = finrank ℝ V ≥ 1`,
`‖f‖₂⁴ ≤ (4π/n)² (∫ ‖x − y‖² |f(x)|² dx) (∫ ‖ξ − z‖² |𝓕 f(ξ)|² dξ)`. -/
theorem sq_integral_norm_sq_le [Nontrivial V] (f : 𝓢(V, ℂ)) (y z : V) :
    (∫ x, ‖f x‖ ^ 2) ^ 2 ≤ (4 * π / finrank ℝ V) ^ 2 *
      (∫ x, ‖x - y‖ ^ 2 * ‖f x‖ ^ 2) * (∫ ξ, ‖ξ - z‖ ^ 2 * ‖𝓕 f ξ‖ ^ 2) := by
  sorry

/-- **The equality case of Heisenberg's inequality** (README §3.2): equality holds exactly for
`f(x) = A e^{2πi⟨x, z⟩} e^{−B‖x − y‖²}` with `A ∈ ℂ` and `B > 0`; `A = 0` gives `f = 0`. -/
theorem sq_integral_norm_sq_eq_iff [Nontrivial V] (f : 𝓢(V, ℂ)) (y z : V) :
    (∫ x, ‖f x‖ ^ 2) ^ 2 = (4 * π / finrank ℝ V) ^ 2 *
      (∫ x, ‖x - y‖ ^ 2 * ‖f x‖ ^ 2) * (∫ ξ, ‖ξ - z‖ ^ 2 * ‖𝓕 f ξ‖ ^ 2) ↔
      ∃ (A : ℂ) (B : ℝ), 0 < B ∧ ∀ x, f x =
        A * Complex.exp (2 * π * Complex.I * ((⟪x, z⟫_ℝ : ℝ) : ℂ)) *
          Complex.exp (((-(B * ‖x - y‖ ^ 2)) : ℝ) : ℂ) := by
  sorry

#check @SchwartzMap.integral_mul_lineDerivOp_right_eq_neg_left
#check @SchwartzMap.fourier_lineDerivOp_eq
#check @SchwartzMap.integral_norm_sq_fourier

/-! ### 3.3 Compact support of `f` and `𝓕 f` -/

/-- **Entire extension** (README §3.3): the transform of an integrable function with compact
support on `ℝⁿ` is the restriction to `ℝⁿ` of an entire function on `ℂⁿ`. -/
theorem exists_differentiable_fourier_of_hasCompactSupport {ι : Type*} [Fintype ι]
    {f : EuclideanSpace ℝ ι → ℂ} (hf : Integrable f) (hc : HasCompactSupport f) :
    ∃ U : (ι → ℂ) → ℂ, Differentiable ℂ U ∧
      ∀ ξ : EuclideanSpace ℝ ι, U (fun i => (ξ i : ℂ)) = 𝓕 f ξ := by
  sorry

/-- **`f` and `𝓕 f` are not both compactly supported** (README §3.3): on a nontrivial `V`, an
integrable `f` such that `f` and `𝓕 f` both have compact support vanishes almost everywhere. -/
theorem ae_eq_zero_of_hasCompactSupport_fourier [Nontrivial V] {f : V → E} (hf : Integrable f)
    (hc : HasCompactSupport f) (hc' : HasCompactSupport (𝓕 f)) : f =ᵐ[volume] 0 := by
  sorry

#check @hasFDerivAt_integral_of_dominated_of_fderiv_le
#check @AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero
#check @ContinuousLinearMap.integral_comp_comm
#check @SeparatingDual.eq_zero_of_forall_dual_eq_zero

/-! ## Layer 4: periodization -/

/-- **Periodization under decay** (README §4.1): if `f` is continuous and
`‖f x‖ ≤ C (1 + ‖x‖)^{−n−δ}` with `δ > 0`, then for every lattice `L` the series
`∑_{ℓ ∈ L} f(v + ℓ)` converges absolutely at every `v` and its sum is continuous in `v`. -/
theorem summable_and_continuous_periodization (L : Submodule ℤ V) [DiscreteTopology L]
    [IsZLattice ℝ L] {f : V → E} (hc : Continuous f) {C δ : ℝ} (hδ : 0 < δ)
    (hf : ∀ x, ‖f x‖ ≤ C * (1 + ‖x‖) ^ (-(finrank ℝ V : ℝ) - δ)) :
    (∀ v : V, Summable fun ℓ : L => ‖f (v + ℓ)‖) ∧
      Continuous fun v : V => ∑' ℓ : L, f (v + ℓ) := by
  sorry

#check @ZLattice.summable_norm_sub_rpow
#check @continuousOn_tsum
#check @ZLattice.covolume
#check @MeasureTheory.QuotientMeasureEqMeasurePreimage
#check @Real.tsum_eq_tsum_fourier_of_rpow_decay_of_summable
#check @Real.tsum_eq_tsum_fourier_of_rpow_decay

end TauCetiRoadmap.FourierTransformPositivityInversionAndClassicalPairs
