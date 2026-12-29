import Mathlib
import TauCeti.Analysis.Distribution.TemperedDistribution.ChangeOfVariables
import TauCeti.Analysis.Distribution.TemperedDistribution.Regularization
import TauCeti.Analysis.Fourier.Poisson.Lattice
import TauCeti.Analysis.Distribution.TemperedDistribution.LinearEquiv
import TauCeti.Analysis.Complex.PhragmenLindelof.Basic
import TauCeti.Analysis.Distribution.SingularSupport
import TauCeti.Analysis.Distribution.TemperedDistribution.TestFunction

/-!
# Tempered distributions: homogeneous distributions, principal value, Paley–Wiener–Schwartz
(target signatures)

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

The Fourier transform is Mathlib's `𝓕`, `𝓕 f ξ = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, on Schwartz space and,
by duality `𝓕 u φ = u (𝓕 φ)`, on Mathlib's tempered distributions `𝓢'(V, F)`, on a
finite-dimensional real inner product space `V` with Lebesgue measure; `finrank ℝ V` is the
dimension `n`. On `L²(ℝ)` it is Mathlib's `𝓕` on `Lp ℂ 2`.

The headline theorems are `fourier_translate`, `fourier_smulLeftCLM_exp_inner`,
`fourier_schwartzConvolution`, `fourier_smulLeftCLM_schwartzMap`,
`isHomogeneous_ofIntegrableWeighted`, `isHomogeneous_fourier_iff`, `isHomogeneous_delta_zero`,
`rieszDistribution_apply`, `differentiable_rieszDistribution_apply`,
`isHomogeneous_rieszDistribution`, `fourier_rieszDistribution`, `rieszDistribution_neg_finrank`,
`integrable_prod_mul_kernel_mul`, `integral_mul_integral_kernel_comm`,
`contDiff_integral_kernel_mul`, `integral_fderiv_mul_integral_kernel`,
`smulLeftCLM_norm_sq_rieszDistribution`, `lineDerivOp_rieszDistribution`,
`laplacian_rieszDistribution`, `sphericalFinitePart_apply`,
`tendsto_integral_sphericalFinitePart`, `dilate_sphericalFinitePart`,
`isHomogeneous_sphericalFinitePart_iff`, `integral_toSphere_fderiv_eq_zero`,
`lineDerivOp_ofIntegrableWeighted_of_homogeneous`, `lineDerivOp_inner_div_norm_pow`,
`fourier_sphericalFinitePart`, `IsHomogeneous.singularSupport_fourier_subset`,
`exists_fourierInv_eq_add_sphericalFinitePart`, `principalValueInv_apply`,
`tendsto_integral_principalValueInv`,
`schwartzConvolution_principalValueInv_apply`, `fourier_principalValueInv`,
`tendsto_integral_div_add_mul_I`, `exists_differentiable_fourier_of_isCompact_dsupport`,
`exists_dsupport_subset_Icc_fourier_eq_iff`, `norm_le_of_hasExponentialTypeLE_of_polynomial`,
`memLp_exp_mul_fourier_iff`, `exists_contDiff_ae_eq_of_dsupport_fourier_subset`,
`hasTemperateGrowth_latticeMeasure`, `diracComb_apply` and `fourier_diracComb`; each has a `sorry`
proof. The definitions `dilationEquiv`, `translate`, `reflect`, `dilate`, `IsHomogeneous`,
`HasExponentialTypeLE`, `ofIntegrableWeighted`, `rieszFun`, `rieszDistribution`,
`sphericalFinitePart`, `sphericalKernel`, `sphericalSymbol`,
`principalValueInv`, `latticeMeasure` and `diracComb` are owned here and complete. The
lemmas `reflect_eq`, `dilate_eq`, `ofIntegrableWeighted_apply` and
`norm_le_mul_exp_of_hasExponentialTypeLE_of_bounded` are proved;
the first two identify `reflect` and `dilate` with Tau Ceti's pullbacks along linear equivalences,
whose Fourier rules (`TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv` and
`TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul`) the README consumes as the
reflection and dilation rules.

The prose headlines of the README, and why each is prose: the transform of `|x|^{−α}` for
complex `0 < Re α < n` and the value `u₀` (one instance each of `fourier_rieszDistribution` and of
the definition); the residues of `∫ |x|^z φ` (a corollary of `rieszDistribution_apply` and
`differentiable_rieszDistribution_apply` with the poles of `Γ`); polynomial and logarithmic
factors (elementary bounds that give the hypotheses of the theorems of §2.4); the powers of the
Laplacian and the logarithm (iteration and the derivative in `z` of
`laplacian_rieszDistribution`); the radius of subtraction, the first pole of `|x|^z` and convolution
with a principal value (corollaries of `sphericalFinitePart_apply` and
`tendsto_integral_sphericalFinitePart`); the second derivatives of the Newtonian kernel and the
projection kernel (`lineDerivOp_inner_div_norm_pow` with constants, and Tau Ceti's weak
derivatives); the homogeneity of the symbol for `∫ Ω = 0` (a property of `log`);
the transforms of `sgn`, of the
Heaviside function and of `(x ± i0)⁻¹` (linear combinations of `fourier_principalValueInv`, the
transforms of `δ₀` and `1`, and the Sokhotski–Plemelj limits); the explicit formula for the entire
extension (a step of the proof of `exists_differentiable_fourier_of_isCompact_dsupport`); the
self-duality of the comb `Ш_ℤ` (the case `L = ℤ` of `fourier_diracComb`). The README also records
consumed results of other roadmaps, of Mathlib and of Tau Ceti; they are not targets of this
roadmap.
-/

noncomputable section

open MeasureTheory Filter Topology Module Set Complex
open scoped Real FourierTransform InnerProductSpace SchwartzMap ContDiff ENNReal

namespace TauCetiRoadmap.TemperedDistributionsHomogeneousAndPrincipalValue

open TemperedDistribution

/-! ## Layer 1: translation, modulation, reflection, dilation, convolution -/

/-! ### 1.1 The operations -/

section Operations

variable {V F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Subtraction of a fixed vector has temperate growth. -/
theorem hasTemperateGrowth_sub_const (y : V) : (fun x : V => x - y).HasTemperateGrowth :=
  (ContinuousLinearMap.id ℝ V).hasTemperateGrowth.sub (.const y)

/-- Translation by a fixed vector has temperate growth. -/
theorem hasTemperateGrowth_add_const (y : V) : (fun x : V => x + y).HasTemperateGrowth :=
  (ContinuousLinearMap.id ℝ V).hasTemperateGrowth.add (.const y)

/-- Reflection through the origin has temperate growth. -/
theorem hasTemperateGrowth_neg : (fun x : V => -x).HasTemperateGrowth :=
  (-ContinuousLinearMap.id ℝ V).hasTemperateGrowth

/-- Scalar dilation has temperate growth, including at scale zero. -/
theorem hasTemperateGrowth_const_smul (a : ℝ) : (fun x : V => a • x).HasTemperateGrowth :=
  (a • ContinuousLinearMap.id ℝ V).hasTemperateGrowth

/-- The dilation `x ↦ a x` of `V` as a bijection, for `a ≠ 0` (README §1.1). -/
def dilationEquiv {a : ℝ} (ha : a ≠ 0) : V ≃ V :=
  (LinearEquiv.smulOfNeZero ℝ V a ha).toEquiv

variable [AddCommGroup F] [Module ℂ F] [TopologicalSpace F] [IsTopologicalAddGroup F]
  [ContinuousConstSMul ℂ F]

variable (F) in
/-- **Translation of tempered distributions** `τ_y u = u(· − y)` (README §1.1), the pullback along
`x ↦ x − y`: `(τ_y u)(φ) = u(φ(· + y))`. -/
def translate (y : V) : 𝓢'(V, F) →L[ℂ] 𝓢'(V, F) :=
  TemperedDistribution.compCLM F (Equiv.subRight y) (hasTemperateGrowth_sub_const y)
    (hasTemperateGrowth_add_const y)

variable (F) in
/-- **Reflection of tempered distributions** `ũ = u(−·)` (README §1.1), the pullback along
`x ↦ −x`. -/
def reflect : 𝓢'(V, F) →L[ℂ] 𝓢'(V, F) :=
  TemperedDistribution.compCLM F (Equiv.neg V) hasTemperateGrowth_neg hasTemperateGrowth_neg

variable (F) in
/-- **Dilation of tempered distributions** `u ↦ u(a ·)` for real `a ≠ 0` (README §1.1), the
pullback along `x ↦ a x`: `u(a ·)(φ) = |a|^{−n} u(φ(a⁻¹ ·))`, `n = dim V`. -/
def dilate {a : ℝ} (ha : a ≠ 0) : 𝓢'(V, F) →L[ℂ] 𝓢'(V, F) :=
  TemperedDistribution.compCLM F (dilationEquiv ha) (hasTemperateGrowth_const_smul a)
    (hasTemperateGrowth_const_smul a⁻¹)

/-- **Homogeneity of degree `γ`** (README §2.2): `u(a ·) = a^γ u` for every `a > 0`. -/
def IsHomogeneous (u : 𝓢'(V, F)) (γ : ℂ) : Prop :=
  ∀ (a : ℝ) (ha : 0 < a), dilate F ha.ne' u = ((a : ℂ) ^ γ) • u

end Operations

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  [MeasurableSpace V] [BorelSpace V]

/-! ### 1.2 The Fourier rules -/

section Rules

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F]

/-- **Translation rule** (README §1.2): `𝓕(τ_y u) = e^{−2πi⟨y, ξ⟩} 𝓕 u`. -/
theorem fourier_translate (y : V) (u : 𝓢'(V, F)) :
    𝓕 (translate F y u) = smulLeftCLM F
      (fun ξ => Complex.exp (-(2 * π * Complex.I * inner ℝ y ξ))) (𝓕 u) := by
  sorry

/-- **Modulation rule** (README §1.2): `𝓕(e^{2πi⟨x, y⟩} u) = τ_y 𝓕 u`. -/
theorem fourier_smulLeftCLM_exp_inner (y : V) (u : 𝓢'(V, F)) :
    𝓕 (smulLeftCLM F (fun x => Complex.exp (2 * π * Complex.I * inner ℝ x y)) u) =
      translate F y (𝓕 u) := by
  sorry

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
/-- `reflect` is Tau Ceti's pullback along the linear isometry `x ↦ −x` (README §1.2), so its
Fourier rule is `TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv`. -/
theorem reflect_eq : reflect F = compCLMOfContinuousLinearEquiv F
    (LinearIsometryEquiv.neg ℝ (E := V)).toContinuousLinearEquiv := by
  rw [← compCLM_toEquiv]; rfl

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
/-- `dilate` is Tau Ceti's pullback along the linear equivalence `x ↦ a x` (README §1.2), so its
Fourier rule is `TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul`. -/
theorem dilate_eq {a : ℝ} (ha : a ≠ 0) : dilate F ha = compCLMOfContinuousLinearEquiv F
    (ContinuousLinearEquiv.smulLeft (Units.mk0 a ha) : V ≃L[ℝ] V) := by
  rw [← compCLM_toEquiv]; rfl

end Rules

/-! ### 1.3 Convolution and product with a Schwartz function -/

/-- **Convolution rule** (README §1.3): the smooth function `g ∗ u`, `x ↦ u(g(x − ·))`, of
temperate growth, has Fourier transform `ĝ û`. -/
theorem fourier_schwartzConvolution (u : 𝓢'(V, ℂ)) (g : 𝓢(V, ℂ)) :
    𝓕 (hasTemperateGrowth_schwartzConvolution u g).toTemperedDistribution =
      smulLeftCLM ℂ ⇑(𝓕 g : 𝓢(V, ℂ)) (𝓕 u) := by
  sorry

/-- **Product rule** (README §1.3): `𝓕(g u) = ĝ ∗ û` for a Schwartz function `g`. -/
theorem fourier_smulLeftCLM_schwartzMap (g : 𝓢(V, ℂ)) (u : 𝓢'(V, ℂ)) :
    𝓕 (smulLeftCLM ℂ ⇑g u) =
      (hasTemperateGrowth_schwartzConvolution (𝓕 u) (𝓕 g)).toTemperedDistribution := by
  sorry

/-! ## Layer 2: homogeneous distributions and the Riesz family -/

/-! ### 2.1 Locally integrable functions of polynomial growth -/

section Weighted

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]

open scoped Classical in
/-- **The tempered distribution of a function integrable against `(1 + |x|²)^{−k}`**
(README §2.1): `φ ↦ ∫ φ(x) g(x) dx`, built as the product of the polynomial `(1 + |x|²)^k` with
the `L¹` distribution of `(1 + |x|²)^{−k} g`. If `(1 + |x|²)^{−k} g` is not integrable the value is
`0`. -/
def ofIntegrableWeighted (g : V → F) (k : ℕ) : 𝓢'(V, F) :=
  if hg : Integrable (fun x => ((1 + ‖x‖ ^ 2) ^ k)⁻¹ • g x) then
    smulLeftCLM F (fun x : V => (((1 + ‖x‖ ^ 2) ^ k : ℝ) : ℂ))
      ((hg.toL1 _ : Lp F 1 (volume : Measure V)) : 𝓢'(V, F))
  else 0

/-- **Pairing** (README §2.1): if `(1 + |x|²)^{−k} g` is integrable, the distribution
`ofIntegrableWeighted g k` acts by `φ ↦ ∫ φ(x) g(x) dx`. -/
theorem ofIntegrableWeighted_apply {g : V → F} {k : ℕ}
    (hg : Integrable (fun x => ((1 + ‖x‖ ^ 2) ^ k)⁻¹ • g x)) (φ : 𝓢(V, ℂ)) :
    ofIntegrableWeighted g k φ = ∫ x, φ x • g x := by
  have hw : (fun x : V => (((1 + ‖x‖ ^ 2) ^ k : ℝ) : ℂ)).HasTemperateGrowth :=
    Complex.hasTemperateGrowth_ofReal.comp
      (((Function.HasTemperateGrowth.const 1).add (Function.hasTemperateGrowth_norm_sq V)).pow k)
  simp only [ofIntegrableWeighted, hg, ↓reduceDIte]
  rw [TemperedDistribution.smulLeftCLM_apply_apply, MeasureTheory.Lp.toTemperedDistribution_apply]
  refine integral_congr_ae ?_
  filter_upwards [hg.coeFn_toL1] with x hx
  rw [SchwartzMap.smulLeftCLM_apply_apply hw, hx]
  have hpos : (0 : ℝ) < (1 + ‖x‖ ^ 2) ^ k := by positivity
  rw [smul_eq_mul, smul_comm, ← Complex.coe_smul, smul_smul]
  congr 1
  have hne : ((((1 + ‖x‖ ^ 2) ^ k : ℝ)) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hpos.ne'
  rw [Complex.ofReal_inv, ← mul_assoc, inv_mul_cancel₀ hne, one_mul]

/-- **Homogeneous functions give homogeneous distributions** (README §2.2): if
`g(a x) = a^γ g(x)` for all `a > 0` and almost every `x`, and `(1 + |x|²)^{−k} g` is
integrable, then `ofIntegrableWeighted g k` is homogeneous of degree `γ`. -/
theorem isHomogeneous_ofIntegrableWeighted {g : V → F} {k : ℕ} {γ : ℂ}
    (hg : Integrable (fun x => ((1 + ‖x‖ ^ 2) ^ k)⁻¹ • g x))
    (hhom : ∀ a : ℝ, 0 < a → ∀ᵐ x ∂volume, g (a • x) = ((a : ℂ) ^ γ) • g x) :
    IsHomogeneous (ofIntegrableWeighted g k) γ := by
  sorry

end Weighted

/-! ### 2.2 Homogeneity and the Fourier transform -/

/-- **Homogeneity under the Fourier transform** (README §2.2): `𝓕 u` is homogeneous of degree
`−n − γ` iff `u` is homogeneous of degree `γ`, `n = dim V`. -/
theorem isHomogeneous_fourier_iff {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F]
    {u : 𝓢'(V, F)} {γ : ℂ} :
    IsHomogeneous (𝓕 u) (-(finrank ℝ V : ℂ) - γ) ↔ IsHomogeneous u γ := by
  sorry

/-- **`δ₀` is homogeneous of degree `−n`** (README §2.2). -/
theorem isHomogeneous_delta_zero : IsHomogeneous (delta (0 : V)) (-(finrank ℝ V : ℂ)) := by
  sorry

/-! ### 2.3 The Riesz family `u_z` -/

variable (V) in
/-- **The Riesz kernel** (README §2.3): `π^{(z+n)/2} Γ((z+n)/2)⁻¹ |x|^z`, `n = dim V`. The power
of the positive real `|x|` is taken through the real logarithm; the value at `x = 0` is irrelevant
(a null set). -/
def rieszFun (z : ℂ) (x : V) : ℂ :=
  (π : ℂ) ^ ((z + finrank ℝ V) / 2) / Complex.Gamma ((z + finrank ℝ V) / 2) * (‖x‖ : ℂ) ^ z

variable (V) in
/-- **The Riesz family of homogeneous distributions** `u_z`, `z ∈ ℂ` (README §2.3). For
`Re z > −n` it is the locally integrable function `rieszFun V z`, of polynomial growth; for
`Re z ≤ −n` it is the Fourier transform of `u_{−n−z}`, whose index has real part `≥ 0`. -/
def rieszDistribution (z : ℂ) : 𝓢'(V, ℂ) :=
  if -(finrank ℝ V : ℝ) < z.re then
    ofIntegrableWeighted (rieszFun V z) (⌈z.re⌉₊ + finrank ℝ V)
  else
    𝓕 (ofIntegrableWeighted (rieszFun V (-(finrank ℝ V : ℂ) - z))
      (⌈(-(finrank ℝ V : ℂ) - z).re⌉₊ + finrank ℝ V))

/-- **The Riesz distribution of a locally integrable index** (README §2.3): for `Re z > −n`,
`u_z(φ) = ∫ φ(x) π^{(z+n)/2} Γ((z+n)/2)⁻¹ |x|^z dx`. -/
theorem rieszDistribution_apply {z : ℂ} (hz : -(finrank ℝ V : ℝ) < z.re) (φ : 𝓢(V, ℂ)) :
    rieszDistribution V z φ = ∫ x, φ x * rieszFun V z x := by
  sorry

/-- **Analytic continuation** (README §2.3): for every Schwartz `φ`, `z ↦ u_z(φ)` is entire. -/
theorem differentiable_rieszDistribution_apply (φ : 𝓢(V, ℂ)) :
    Differentiable ℂ (fun z => rieszDistribution V z φ) := by
  sorry

/-- **Homogeneity of the Riesz family** (README §2.3): `u_z` is homogeneous of degree `z`. -/
theorem isHomogeneous_rieszDistribution (z : ℂ) :
    IsHomogeneous (rieszDistribution V z) z := by
  sorry

/-- **Fourier transform of the Riesz family** (README §2.3): `𝓕 u_z = u_{−n−z}` for every
`z ∈ ℂ`. -/
theorem fourier_rieszDistribution (z : ℂ) :
    𝓕 (rieszDistribution V z) = rieszDistribution V (-(finrank ℝ V : ℂ) - z) := by
  sorry

/-- **The endpoint `z = −n`** (README §2.3): `u_{−n} = π^{n/2} Γ(n/2)⁻¹ δ₀`. -/
theorem rieszDistribution_neg_finrank :
    rieszDistribution V (-(finrank ℝ V : ℂ)) =
      ((π : ℂ) ^ ((finrank ℝ V : ℂ) / 2) / Complex.Gamma ((finrank ℝ V : ℂ) / 2)) •
        delta (0 : V) := by
  sorry

/-! ### 2.4 Integrals against two densities -/

section Paired

variable {𝕜 : Type*} [RCLike 𝕜] {K f g : V → 𝕜} {k : ℕ}

/-- **Absolute convergence** (README §2.4): a kernel integrable against `(1 + |x|²)^{−k}`, a
density bounded by a multiple of `(1 + |x|²)^{−k}` and a density integrable against
`(1 + |x|²)^k` have an absolutely convergent double integral, with the constant `2^k`. -/
theorem integrable_prod_mul_kernel_mul {A : ℝ}
    (hK : Integrable (fun x => ((1 + ‖x‖ ^ 2) ^ k)⁻¹ • K x))
    (hf : AEStronglyMeasurable f) (hfA : ∀ x, ‖f x‖ ≤ A * ((1 + ‖x‖ ^ 2) ^ k)⁻¹)
    (hg : Integrable (fun x => (1 + ‖x‖ ^ 2) ^ k • g x)) :
    Integrable (fun p : V × V => f p.1 * K (p.1 - p.2) * g p.2) (volume.prod volume) ∧
      ∫ p : V × V, ‖f p.1 * K (p.1 - p.2) * g p.2‖ ∂(volume.prod volume) ≤
        2 ^ k * A * (∫ x, ‖((1 + ‖x‖ ^ 2) ^ k)⁻¹ • K x‖) *
          ∫ x, ‖(1 + ‖x‖ ^ 2) ^ k • g x‖ := by
  sorry

/-- **Exchange** (README §2.4): the two densities may be exchanged when the kernel is reflected. -/
theorem integral_mul_integral_kernel_comm {A : ℝ}
    (hK : Integrable (fun x => ((1 + ‖x‖ ^ 2) ^ k)⁻¹ • K x))
    (hf : AEStronglyMeasurable f) (hfA : ∀ x, ‖f x‖ ≤ A * ((1 + ‖x‖ ^ 2) ^ k)⁻¹)
    (hg : Integrable (fun x => (1 + ‖x‖ ^ 2) ^ k • g x)) :
    ∫ x, f x * ∫ y, K (x - y) * g y = ∫ y, g y * ∫ x, K (-(y - x)) * f x := by
  sorry

/-- **Differentiation** (README §2.4): for `f` of class `C¹` bounded with its derivative by a
multiple of `(1 + |x|²)^{−k}`, the derivative of `K ∗ f` falls on `f`. -/
theorem contDiff_integral_kernel_mul {A : ℝ} {f K : V → 𝕜}
    (hK : Integrable (fun x => ((1 + ‖x‖ ^ 2) ^ k)⁻¹ • K x))
    (hf : ContDiff ℝ 1 f) (hfA : ∀ x, ‖f x‖ ≤ A * ((1 + ‖x‖ ^ 2) ^ k)⁻¹)
    (hfA' : ∀ x, ‖fderiv ℝ f x‖ ≤ A * ((1 + ‖x‖ ^ 2) ^ k)⁻¹) :
    ContDiff ℝ 1 (fun x => ∫ y, K (x - y) * f y) ∧
      ∀ x v, fderiv ℝ (fun x => ∫ y, K (x - y) * f y) x v =
        ∫ y, K (x - y) * fderiv ℝ f y v := by
  sorry

/-- **Integration by parts** (README §2.4): a derivative moves from one density to the other, with
the opposite sign, across a kernel that depends only on the difference. -/
theorem integral_fderiv_mul_integral_kernel {A : ℝ} {m : ℕ} {f g K : V → 𝕜}
    (hK : Integrable (fun x => ((1 + ‖x‖ ^ 2) ^ k)⁻¹ • K x))
    (hm : k + (finrank ℝ V : ℝ) / 2 < m) (hf : ContDiff ℝ 1 f) (hg : ContDiff ℝ 1 g)
    (hfA : ∀ x, ‖f x‖ ≤ A * ((1 + ‖x‖ ^ 2) ^ m)⁻¹)
    (hfA' : ∀ x, ‖fderiv ℝ f x‖ ≤ A * ((1 + ‖x‖ ^ 2) ^ m)⁻¹)
    (hgA : ∀ x, ‖g x‖ ≤ A * ((1 + ‖x‖ ^ 2) ^ m)⁻¹)
    (hgA' : ∀ x, ‖fderiv ℝ g x‖ ≤ A * ((1 + ‖x‖ ^ 2) ^ m)⁻¹) (v : V) :
    ∫ x, fderiv ℝ f x v * ∫ y, K (x - y) * g y =
      -∫ x, f x * ∫ y, K (x - y) * fderiv ℝ g y v := by
  sorry

end Paired

/-! ### 2.5 Derivatives of the Riesz family -/

section RieszDerivatives

open scoped LineDeriv Laplacian

/-- **Multiplication by `|x|²`** (README §2.5): `|x|² u_z = (z + n)/(2π) u_{z+2}`. -/
theorem smulLeftCLM_norm_sq_rieszDistribution (z : ℂ) :
    smulLeftCLM ℂ (fun x : V => ((‖x‖ ^ 2 : ℝ) : ℂ)) (rieszDistribution V z) =
      ((z + finrank ℝ V) / (2 * π)) • rieszDistribution V (z + 2) := by
  sorry

/-- **The gradient of the Riesz family** (README §2.5):
`(z + n − 2) ∂_v u_z = 2π z ⟨x, v⟩ u_{z−2}`. -/
theorem lineDerivOp_rieszDistribution (z : ℂ) (v : V) :
    (z + finrank ℝ V - 2) • ∂_{v} (rieszDistribution V z) =
      (2 * π * z) •
        smulLeftCLM ℂ (fun x : V => ((⟪x, v⟫_ℝ : ℝ) : ℂ)) (rieszDistribution V (z - 2)) := by
  sorry

/-- **The Laplacian of the Riesz family** (README §2.5): `Δ u_z = 2π z u_{z−2}`. -/
theorem laplacian_rieszDistribution (z : ℂ) :
    Δ (rieszDistribution V z) = (2 * π * z) • rieszDistribution V (z - 2) := by
  sorry

end RieszDerivatives

/-! ### 2.6 Principal values and finite parts of degree `−n` -/

section Degree

open scoped LineDeriv

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]

/-- **The finite part of `Ω(x/|x|) |x|^{−n}`** (README §2.6), defined as the divergence of the
field `log |x| |x|^{−n} Ω(x/|x|) x`, whose components are integrable against `(1 + |x|²)⁻¹`. Only
the values of `Ω` on the unit sphere matter. If `Ω` has integral `0` over the sphere it is the
principal value. -/
def sphericalFinitePart (Ω : V → F) : 𝓢'(V, F) :=
  ∑ i, ∂_{stdOrthonormalBasis ℝ V i} (ofIntegrableWeighted
    (fun x : V => ((⟪stdOrthonormalBasis ℝ V i, x⟫_ℝ * Real.log ‖x‖ / ‖x‖ ^ finrank ℝ V : ℝ) : ℂ) •
      Ω (‖x‖⁻¹ • x)) 1)

/-- The kernel `Ω(x/|x|) |x|^{−n}` (README §2.6). -/
def sphericalKernel (Ω : V → F) (x : V) : F :=
  (((‖x‖ ^ finrank ℝ V)⁻¹ : ℝ) : ℂ) • Ω (‖x‖⁻¹ • x)

variable {Ω : V → F}
  (hΩ : Integrable (fun θ : Metric.sphere (0 : V) 1 => Ω θ) (volume : Measure V).toSphere)

include hΩ

/-- **The integral form** (README §2.6). -/
theorem sphericalFinitePart_apply (φ : 𝓢(V, ℂ)) :
    sphericalFinitePart Ω φ =
      (∫ x in Metric.ball (0 : V) 1, (φ x - φ 0) • sphericalKernel Ω x) +
        ∫ x in (Metric.ball (0 : V) 1)ᶜ, φ x • sphericalKernel Ω x := by
  sorry

/-- **The truncated integrals** (README §2.6); if `Ω` has integral `0` the logarithm drops out. -/
theorem tendsto_integral_sphericalFinitePart (φ : 𝓢(V, ℂ)) :
    Tendsto (fun ε : ℝ => (∫ x in (Metric.ball (0 : V) ε)ᶜ, φ x • sphericalKernel Ω x) +
        ((Real.log ε : ℂ) * φ 0) •
          ∫ θ : Metric.sphere (0 : V) 1, Ω θ ∂(volume : Measure V).toSphere)
      (𝓝[>] 0) (𝓝 (sphericalFinitePart Ω φ)) := by
  sorry

/-- **The dilation law** (README §2.6): `W(a ·) = a^{−n} (W + log a (∫ Ω) δ₀)` for `a > 0`. -/
theorem dilate_sphericalFinitePart {a : ℝ} (ha : 0 < a) (φ : 𝓢(V, ℂ)) :
    dilate F ha.ne' (sphericalFinitePart Ω) φ =
      ((a : ℂ) ^ (-(finrank ℝ V : ℂ))) • (sphericalFinitePart Ω φ +
        ((Real.log a : ℂ) * φ 0) •
          ∫ θ : Metric.sphere (0 : V) 1, Ω θ ∂(volume : Measure V).toSphere) := by
  sorry

/-- **Homogeneity** (README §2.6): the finite part is homogeneous of degree `−n` exactly when `Ω`
has integral `0` over the sphere. -/
theorem isHomogeneous_sphericalFinitePart_iff :
    IsHomogeneous (sphericalFinitePart Ω) (-(finrank ℝ V : ℂ)) ↔
      ∫ θ : Metric.sphere (0 : V) 1, Ω θ ∂(volume : Measure V).toSphere = 0 := by
  sorry

omit hΩ

/-! ### 2.7 Derivatives of functions of degree `1 − n` -/

/-- **The derivative has mean zero** (README §2.7): the derivatives of a function homogeneous of
degree `1 − n` and `C¹` off the origin have integral `0` over the unit sphere. -/
theorem integral_toSphere_fderiv_eq_zero {K : V → F} (hK : ContDiffOn ℝ 1 K {0}ᶜ)
    (hhom : ∀ a : ℝ, 0 < a → ∀ x ≠ 0, K (a • x) = ((a : ℂ) ^ (1 - (finrank ℝ V : ℂ))) • K x)
    (v : V) :
    ∫ θ : Metric.sphere (0 : V) 1, fderiv ℝ K θ v ∂(volume : Measure V).toSphere = 0 := by
  sorry

/-- **The jump formula** (README §2.7): the distributional derivative of such a function is the
principal value of its classical derivative plus a multiple of `δ₀`. -/
theorem lineDerivOp_ofIntegrableWeighted_of_homogeneous {K : V → F}
    (hK : ContDiffOn ℝ 1 K {0}ᶜ)
    (hhom : ∀ a : ℝ, 0 < a → ∀ x ≠ 0, K (a • x) = ((a : ℂ) ^ (1 - (finrank ℝ V : ℂ))) • K x)
    (v : V) (φ : 𝓢(V, ℂ)) :
    (∂_{v} (ofIntegrableWeighted K 1)) φ =
      sphericalFinitePart (fun x => fderiv ℝ K x v) φ +
        φ 0 • ∫ θ : Metric.sphere (0 : V) 1, ((⟪(θ : V), v⟫_ℝ : ℝ) : ℂ) • K θ
          ∂(volume : Measure V).toSphere := by
  sorry

/-- **Second derivatives of the Newtonian kernel** (README §2.7): in every dimension `n ≥ 1`,
`∂_v (⟨x, w⟩ |x|^{−n})` is the principal value of `(⟨v, w⟩ − n ⟨θ, v⟩⟨θ, w⟩) |x|^{−n}` plus
`ω_n ⟨v, w⟩ δ₀`, `ω_n` the volume of the unit ball. -/
theorem lineDerivOp_inner_div_norm_pow (v w : V) :
    ∂_{v} (ofIntegrableWeighted
        (fun x : V => ((⟪x, w⟫_ℝ / ‖x‖ ^ finrank ℝ V : ℝ) : ℂ)) 1) =
      sphericalFinitePart
          (fun θ : V => ((⟪v, w⟫_ℝ - finrank ℝ V * (⟪θ, v⟫_ℝ * ⟪θ, w⟫_ℝ) : ℝ) : ℂ)) +
        (((volume (Metric.ball (0 : V) 1)).toReal * ⟪v, w⟫_ℝ : ℝ) : ℂ) • delta (0 : V) := by
  sorry

/-! ### 2.8 Fourier transforms of the distributions of degree `−n` -/

variable (Ω) in
/-- The transform of the finite part as a function (README §2.8). -/
def sphericalSymbol (ξ : V) : F :=
  ∫ θ : Metric.sphere (0 : V) 1,
    (-(Real.eulerMascheroniConstant + Real.log (2 * π * |⟪ξ, (θ : V)⟫_ℝ|) : ℝ) -
      (π / 2 * SignType.sign ⟪ξ, (θ : V)⟫_ℝ : ℝ) * I : ℂ) • Ω θ ∂(volume : Measure V).toSphere

include hΩ in
/-- **The transform** (README §2.8): the integral that defines `sphericalSymbol Ω ξ` converges
absolutely for almost every `ξ`, the function `sphericalSymbol Ω` is integrable against
`(1 + |ξ|²)^{−(n+1)}`, and its distribution is `𝓕` of the finite part. -/
theorem fourier_sphericalFinitePart :
    (∀ᵐ ξ : V, Integrable (fun θ : Metric.sphere (0 : V) 1 =>
        ((Real.log |⟪ξ, (θ : V)⟫_ℝ| : ℝ) : ℂ) • Ω θ) (volume : Measure V).toSphere) ∧
      Integrable (fun ξ : V => ((1 + ‖ξ‖ ^ 2) ^ (finrank ℝ V + 1))⁻¹ • sphericalSymbol Ω ξ) ∧
      𝓕 (sphericalFinitePart Ω) =
        ofIntegrableWeighted (sphericalSymbol Ω) (finrank ℝ V + 1) := by
  sorry

/-- **Smoothness of the transform** (README §2.8): the Fourier transform of a homogeneous
distribution that is smooth off the origin is smooth off the origin. -/
theorem IsHomogeneous.singularSupport_fourier_subset {u : 𝓢'(V, ℂ)} {γ : ℂ}
    (hu : IsHomogeneous u γ)
    (hs : (TemperedDistribution.toDistribution ⊤ u).singularSupport ⊆ {0}) :
    (TemperedDistribution.toDistribution ⊤ (𝓕 u)).singularSupport ⊆ {0} := by
  sorry

/-- **Multipliers of degree zero** (README §2.8): the inverse transform of a function homogeneous
of degree `0` and smooth off the origin is its mean over the sphere times `δ₀` plus the principal
value of a smooth `Ω` with integral `0`. -/
theorem exists_fourierInv_eq_add_sphericalFinitePart (hn : 0 < finrank ℝ V) {m : V → ℂ}
    (hm : ContDiffOn ℝ ∞ m {0}ᶜ) (hhom : ∀ a : ℝ, 0 < a → ∀ x, m (a • x) = m x) :
    ∃ Ω : V → ℂ, ContDiffOn ℝ ∞ Ω {0}ᶜ ∧
      ∫ θ : Metric.sphere (0 : V) 1, Ω θ ∂(volume : Measure V).toSphere = 0 ∧
      𝓕⁻ (ofIntegrableWeighted m (finrank ℝ V)) =
        (⨍ θ : Metric.sphere (0 : V) 1, m θ ∂(volume : Measure V).toSphere) • delta (0 : V) +
          sphericalFinitePart Ω := by
  sorry

end Degree

/-! ## Layer 3: the principal value of `1/x` -/

/-! ### 3.1 The distribution `p.v. 1/x` -/

/-- **The principal value `p.v. 1/x`** (README §3.1), defined as the distributional derivative
of `log |x|`; `log |x|` is integrable against `(1 + x²)⁻¹`. -/
def principalValueInv : 𝓢'(ℝ, ℂ) :=
  derivCLM ℂ (ofIntegrableWeighted (fun x : ℝ => ((Real.log |x| : ℝ) : ℂ)) 1)

/-- **Symmetric-difference form** (README §3.1):
`p.v. 1/x (φ) = ∫_0^∞ (φ(x) − φ(−x)) / x dx`. -/
theorem principalValueInv_apply (φ : 𝓢(ℝ, ℂ)) :
    principalValueInv φ = ∫ x in Ioi (0 : ℝ), (φ x - φ (-x)) / x := by
  sorry

/-- **Truncated-integral form** (README §3.1): `∫_{|x| ≥ ε} φ(x)/x dx → p.v. 1/x (φ)` as
`ε → 0⁺`. -/
theorem tendsto_integral_principalValueInv (φ : 𝓢(ℝ, ℂ)) :
    Tendsto (fun ε : ℝ => ∫ x in {x : ℝ | ε ≤ |x|}, φ x / x) (𝓝[>] 0)
      (𝓝 (principalValueInv φ)) := by
  sorry

/-- **Convolution with `p.v. 1/x`** (README §3.1): for a Schwartz `φ`, the function
`p.v. 1/x ∗ φ` of 1.3 is `x ↦ ∫_0^∞ (φ(x − t) − φ(x + t))/t dt`, the limit of the truncated
integrals `∫_{|x−y|≥ε} φ(y)/(x − y) dy`; so the Hilbert transform is `H φ = π⁻¹ (p.v. 1/x ∗ φ)`. -/
theorem schwartzConvolution_principalValueInv_apply (φ : 𝓢(ℝ, ℂ)) (x : ℝ) :
    schwartzConvolution principalValueInv φ x =
        ∫ t in Ioi (0 : ℝ), (φ (x - t) - φ (x + t)) / t ∧
      Tendsto (fun ε : ℝ => ∫ y in {y : ℝ | ε ≤ |x - y|}, φ y / (x - y)) (𝓝[>] 0)
        (𝓝 (schwartzConvolution principalValueInv φ x)) := by
  sorry

/-! ### 3.2 The Fourier transform of `p.v. 1/x` -/

/-- **Fourier transform of the principal value** (README §3.2): `𝓕(p.v. 1/x) = −iπ sgn ξ`. -/
theorem fourier_principalValueInv :
    𝓕 principalValueInv =
      (-(π * Complex.I) : ℂ) • ofIntegrableWeighted (fun x : ℝ => ((Real.sign x : ℝ) : ℂ)) 1 := by
  sorry

/-! ### 3.3 The Sokhotski–Plemelj formulas -/

/-- **Sokhotski–Plemelj** (README §3.3): as `ε → 0⁺`,
`∫ φ(x)/(x + iε) dx → p.v. 1/x (φ) − iπ φ(0)` and `∫ φ(x)/(x − iε) dx → p.v. 1/x (φ) + iπ φ(0)`. -/
theorem tendsto_integral_div_add_mul_I (φ : 𝓢(ℝ, ℂ)) :
    Tendsto (fun ε : ℝ => ∫ x : ℝ, φ x / (x + ε * Complex.I)) (𝓝[>] 0)
        (𝓝 (principalValueInv φ - π * Complex.I * φ 0)) ∧
      Tendsto (fun ε : ℝ => ∫ x : ℝ, φ x / (x - ε * Complex.I)) (𝓝[>] 0)
        (𝓝 (principalValueInv φ + π * Complex.I * φ 0)) := by
  sorry

/-! ## Layer 4: compact support and Paley–Wiener theorems -/

/-! ### 4.1 Compactly supported distributions -/

/-- **The transform of a compactly supported distribution is entire** (README §4.1): if
`supp u` is compact, then `𝓕 u` is the distribution of the restriction to `ℝⁿ` of an entire
function `U` on `ℂⁿ`, of temperate growth on `ℝⁿ`. -/
theorem exists_differentiable_fourier_of_isCompact_dsupport {ι : Type*} [Fintype ι]
    {u : 𝓢'(EuclideanSpace ℝ ι, ℂ)} (hu : IsCompact (Distribution.dsupport u)) :
    ∃ U : (ι → ℂ) → ℂ, Differentiable ℂ U ∧
      ∃ h : (fun ξ : EuclideanSpace ℝ ι => U fun i => (ξ i : ℂ)).HasTemperateGrowth,
        𝓕 u = h.toTemperedDistribution := by
  sorry

/-! ### 4.2 The Paley–Wiener–Schwartz theorem on the line -/

/-- **Exponential type at most `τ`** (README §4.2): for every `ε > 0` there is `C` with
`‖F z‖ ≤ C e^{(τ + ε)|z|}` for all `z`. -/
def HasExponentialTypeLE {E : Type*} [NormedAddCommGroup E] (F : ℂ → E) (τ : ℝ) : Prop :=
  ∀ ε > 0, ∃ C : ℝ, ∀ z : ℂ, ‖F z‖ ≤ C * Real.exp ((τ + ε) * ‖z‖)

/-- **The bounded case** (README §4.2): an entire function of exponential type at most `τ` that is
bounded by `C` on `ℝ` satisfies `|F(ζ)| ≤ C e^{τ|Im ζ|}`. This is Tau Ceti's
`TauCeti.PhragmenLindelof.norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp` in the notation of
`HasExponentialTypeLE`. -/
theorem norm_le_mul_exp_of_hasExponentialTypeLE_of_bounded {τ C : ℝ} {F : ℂ → ℂ}
    (hF : Differentiable ℂ F) (hτ : HasExponentialTypeLE F τ) (hC : ∀ x : ℝ, ‖F x‖ ≤ C) (z : ℂ) :
    ‖F z‖ ≤ C * Real.exp (τ * |z.im|) :=
  TauCeti.PhragmenLindelof.norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp hF hτ hC z

/-- **The Paley–Wiener–Schwartz theorem** (README §4.2): for `R ≥ 0` and `F` entire, `F` restricted
to `ℝ` is the Fourier transform of a tempered distribution supported in `[−R, R]` iff
`|F(ζ)| ≤ C (1 + |ζ|)^N e^{2πR|Im ζ|}` for some `C`, `N`. -/
theorem exists_dsupport_subset_Icc_fourier_eq_iff {R : ℝ} (hR : 0 ≤ R) {F : ℂ → ℂ}
    (hF : Differentiable ℂ F) :
    (∃ u : 𝓢'(ℝ, ℂ), Distribution.dsupport u ⊆ Icc (-R) R ∧
        ∀ φ : 𝓢(ℝ, ℂ), 𝓕 u φ = ∫ x : ℝ, F x * φ x) ↔
      ∃ C N : ℝ, ∀ ζ, ‖F ζ‖ ≤ C * (1 + ‖ζ‖) ^ N * Real.exp (2 * π * R * |ζ.im|) := by
  sorry

/-- **Exponential type and polynomial growth on the line** (README §4.2): an entire function of
exponential type at most `2πR` that grows at most polynomially on `ℝ` satisfies
`|F(ζ)| ≤ C' (1 + |ζ|)^{N'} e^{2πR|Im ζ|}` on `ℂ`. -/
theorem norm_le_of_hasExponentialTypeLE_of_polynomial {R : ℝ} {F : ℂ → ℂ}
    (hF : Differentiable ℂ F) (hτ : HasExponentialTypeLE F (2 * π * R)) {C N : ℝ}
    (hN : ∀ x : ℝ, ‖F x‖ ≤ C * (1 + |x|) ^ N) :
    ∃ C' N' : ℝ, ∀ ζ, ‖F ζ‖ ≤ C' * (1 + ‖ζ‖) ^ N' * Real.exp (2 * π * R * |ζ.im|) := by
  sorry

/-! ### 4.3 The Paley–Wiener theorem for a strip -/

/-- **Paley–Wiener for a strip** (README §4.3): for `f ∈ L²(ℝ)` and `a > 0`, `e^{2πa|ξ|} 𝓕 f(ξ)` is
square integrable iff `f` agrees almost everywhere with the restriction of a function `F`
holomorphic on `|Im z| < a` with `sup_{|y|<a} ‖F(· + iy)‖₂ < ∞`. -/
theorem memLp_exp_mul_fourier_iff (f : Lp ℂ 2 (volume : Measure ℝ)) {a : ℝ} (ha : 0 < a) :
    MemLp (fun ξ => Real.exp (2 * π * a * |ξ|) •
        ((𝓕 f : Lp ℂ 2 (volume : Measure ℝ)) : ℝ → ℂ) ξ) 2 ↔
      ∃ F : ℂ → ℂ, DifferentiableOn ℂ F {z | |z.im| < a} ∧
        (∀ᵐ x : ℝ ∂volume, F x = f x) ∧ ∃ C : ℝ≥0∞, C < ⊤ ∧ ∀ y : ℝ, |y| < a →
          eLpNorm (fun x : ℝ => F (x + y * Complex.I)) 2 volume ≤ C := by
  sorry

/-! ## Layer 5: band-limited functions and the Dirac comb -/

/-! ### 5.1 Bounded functions with compactly supported transform -/

/-- **Smooth representative** (README §5.1): if `f ∈ L^∞(V)` and the support of `𝓕 f` lies in
the closed ball of radius `R`, then `f` agrees almost everywhere with a smooth function. -/
theorem exists_contDiff_ae_eq_of_dsupport_fourier_subset {f : V → ℂ} (hf : MemLp f ⊤) {R : ℝ}
    (hs : Distribution.dsupport
      ⇑(𝓕 ((hf.toLp f : Lp ℂ ⊤ (volume : Measure V)) : 𝓢'(V, ℂ)) : 𝓢'(V, ℂ)) ⊆
      Metric.closedBall 0 R) :
    ∃ g : V → ℂ, ContDiff ℝ ∞ g ∧ f =ᵐ[volume] g := by
  sorry

/-! ### 5.2 The Dirac comb -/

section Comb

variable (L : Submodule ℤ V) [DiscreteTopology L] [IsZLattice ℝ L]

/-- **The counting measure of a lattice** (README §5.2): `∑_{ℓ ∈ L} δ_ℓ`. -/
def latticeMeasure : Measure V :=
  Measure.sum fun ℓ : L => Measure.dirac (ℓ : V)

/-- **The lattice counting measure has temperate growth** (README §5.2): `∑_ℓ (1 + |ℓ|)^{−N}`
converges for some `N`. -/
theorem hasTemperateGrowth_latticeMeasure : (latticeMeasure L).HasTemperateGrowth := by
  sorry

/-- **The Dirac comb** `Ш_L` (README §5.2), the tempered distribution of `latticeMeasure L`. The
temperate-growth instance is `hasTemperateGrowth_latticeMeasure`. -/
def diracComb [(latticeMeasure L).HasTemperateGrowth] : 𝓢'(V, ℂ) :=
  (latticeMeasure L).toTemperedDistribution

/-- **Action of the comb** (README §5.2): `Ш_L(φ) = ∑_{ℓ ∈ L} φ(ℓ)`. -/
theorem diracComb_apply [(latticeMeasure L).HasTemperateGrowth] (φ : 𝓢(V, ℂ)) :
    diracComb L φ = ∑' ℓ : L, φ ℓ := by
  sorry

/-- **Fourier transform of the comb** (README §5.2): `𝓕 Ш_L = covol(L)⁻¹ Ш_{L^∨}`, with `L^∨`
the dual lattice. -/
theorem fourier_diracComb [(latticeMeasure L).HasTemperateGrowth]
    [(latticeMeasure (ZLattice.dual L)).HasTemperateGrowth] :
    𝓕 (diracComb L) = ((ZLattice.covolume L : ℂ)⁻¹) • diracComb (ZLattice.dual L) := by
  sorry

end Comb

/-! ## Suppliers named in the README -/

#check @TemperedDistribution.laplacian_apply_apply
#check @TemperedDistribution.laplacian_eq_fourierMultiplierCLM
#check @Complex.Gamma_add_one
#check @MeasureTheory.integral_integral_swap
#check @hasFDerivAt_integral_of_dominated_of_fderiv_le
#check @integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable
#check @MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd
#check @Real.eulerMascheroniConstant_eq_neg_deriv
#check @Real.hasDerivAt_Gamma_one_half
#check @integral_smul_fderiv_eq_neg_fderiv_smul_of_integrable
#check @Distribution.singularSupport
#check @Distribution.exists_contDiffOn_apply_eq_integral
#check @TemperedDistribution.toDistribution
#check @TemperedDistribution.integral_smul_schwartzConvolution
#check @TemperedDistribution.fderiv_schwartzConvolution_apply
#check @TemperedDistribution.schwartzConvolution_lineDerivOp_left
#check @TemperedDistribution.fourier_apply
#check @TemperedDistribution.fourier_delta_zero
#check @TemperedDistribution.lineDerivOp_fourier_eq
#check @TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv
#check @TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul
#check @TemperedDistribution.compCLM_toEquiv
#check @TemperedDistribution.contDiff_schwartzConvolution
#check @MeasureTheory.Lp.schwartzConvolution_toTemperedDistribution
#check @SchwartzMap.fourier_convolution
#check @ContDiffBump.lowPassSchwartz
#check @TauCeti.PhragmenLindelof.norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp
#check @TemperedDistribution.smulLeftCLM
#check @TemperedDistribution.derivCLM
#check @TemperedDistribution.delta
#check @TemperedDistribution.compCLM
#check @TemperedDistribution.schwartzConvolution
#check @TemperedDistribution.hasTemperateGrowth_schwartzConvolution
#check @MeasureTheory.Lp.toTemperedDistribution
#check @MeasureTheory.Measure.toTemperedDistribution
#check @Function.HasTemperateGrowth.toTemperedDistribution
#check @Distribution.dsupport
#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le
#check @AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
#check @ProbabilityTheory.cauchyPDFReal
#check @MeasureTheory.tendsto_integral_of_dominated_convergence
#check @MeasureTheory.Lp.fourierTransformₗᵢ
#check @Complex.integral_boundary_rect_eq_zero_of_differentiableOn
#check @ZLattice.summable_norm_rpow
#check @MeasureTheory.integral_sum_measure
#check @ZLattice.covolume
#check @ZLattice.dual
#check @SchwartzMap.tsum_eq_tsum_dual_fourier

end TauCetiRoadmap.TemperedDistributionsHomogeneousAndPrincipalValue
