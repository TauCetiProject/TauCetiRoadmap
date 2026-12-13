import Mathlib
import TauCeti.Analysis.Distribution.TemperedDistribution.ChangeOfVariables
import TauCeti.Analysis.Distribution.TemperedDistribution.Regularization
import TauCeti.Analysis.Fourier.Poisson.Lattice
import TauCeti.Analysis.Distribution.TemperedDistribution.LinearEquiv
import TauCeti.Analysis.Complex.PhragmenLindelof.Basic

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
`principalValueInv_apply`, `tendsto_integral_principalValueInv`,
`schwartzConvolution_principalValueInv_apply`, `fourier_principalValueInv`,
`tendsto_integral_div_add_mul_I`, `exists_differentiable_fourier_of_isCompact_dsupport`,
`exists_dsupport_subset_Icc_fourier_eq_iff`, `norm_le_of_hasExponentialTypeLE_of_polynomial`,
`memLp_exp_mul_fourier_iff`, `exists_contDiff_ae_eq_of_dsupport_fourier_subset`,
`hasTemperateGrowth_latticeMeasure`, `diracComb_apply` and `fourier_diracComb`; each has a `sorry`
proof. The definitions `dilationEquiv`, `translate`, `reflect`, `dilate`, `IsHomogeneous`,
`HasExponentialTypeLE`, `ofIntegrableWeighted`, `rieszFun`, `rieszDistribution`,
`principalValueInv`, `latticeMeasure` and `diracComb` are owned here and complete; the first six,
with the temperate-growth lemmas they use, are copied from lean-SFIT (`SFIT/Fourier/Basic/`). The
lemmas `reflect_eq`, `dilate_eq`, `ofIntegrableWeighted_apply` and
`norm_le_mul_exp_of_hasExponentialTypeLE_of_bounded` are proved here, to be moved as they stand;
the first two identify `reflect` and `dilate` with Tau Ceti's pullbacks along linear equivalences,
whose Fourier rules (`TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv` and
`TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul`) the README consumes as the
reflection and dilation rules.

The prose headlines of the README, and why each is prose: the transform of `|x|^{−α}` for
complex `0 < Re α < n` and the value `u₀` (one instance each of `fourier_rieszDistribution` and of
the definition); the residues of `∫ |x|^z φ` (a corollary of `rieszDistribution_apply` and
`differentiable_rieszDistribution_apply` with the poles of `Γ`); the transforms of `sgn`, of the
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

/-- Subtraction of a fixed vector has temperate growth. Copied from
`SFIT/Fourier/Basic/Distribution.lean`. -/
theorem hasTemperateGrowth_sub_const (y : V) : (fun x : V => x - y).HasTemperateGrowth :=
  (ContinuousLinearMap.id ℝ V).hasTemperateGrowth.sub (.const y)

/-- Translation by a fixed vector has temperate growth. Copied from
`SFIT/Fourier/Basic/Distribution.lean`. -/
theorem hasTemperateGrowth_add_const (y : V) : (fun x : V => x + y).HasTemperateGrowth :=
  (ContinuousLinearMap.id ℝ V).hasTemperateGrowth.add (.const y)

/-- Reflection through the origin has temperate growth. Copied from
`SFIT/Fourier/Basic/Distribution.lean`. -/
theorem hasTemperateGrowth_neg : (fun x : V => -x).HasTemperateGrowth :=
  (-ContinuousLinearMap.id ℝ V).hasTemperateGrowth

/-- Scalar dilation has temperate growth, including at scale zero. Copied from
`SFIT/Fourier/Basic/Distribution.lean`. -/
theorem hasTemperateGrowth_const_smul (a : ℝ) : (fun x : V => a • x).HasTemperateGrowth :=
  (a • ContinuousLinearMap.id ℝ V).hasTemperateGrowth

/-- The dilation `x ↦ a x` of `V` as a bijection, for `a ≠ 0` (README §1.1). Copied from
`SFIT/Fourier/Basic/Distribution.lean`. -/
def dilationEquiv {a : ℝ} (ha : a ≠ 0) : V ≃ V :=
  (LinearEquiv.smulOfNeZero ℝ V a ha).toEquiv

variable [AddCommGroup F] [Module ℂ F] [TopologicalSpace F] [IsTopologicalAddGroup F]
  [ContinuousConstSMul ℂ F]

variable (F) in
/-- **Translation of tempered distributions** `τ_y u = u(· − y)` (README §1.1), the pullback along
`x ↦ x − y`: `(τ_y u)(φ) = u(φ(· + y))`. Copied from `SFIT/Fourier/Basic/Distribution.lean`. -/
def translate (y : V) : 𝓢'(V, F) →L[ℂ] 𝓢'(V, F) :=
  TemperedDistribution.compCLM F (Equiv.subRight y) (hasTemperateGrowth_sub_const y)
    (hasTemperateGrowth_add_const y)

variable (F) in
/-- **Reflection of tempered distributions** `ũ = u(−·)` (README §1.1), the pullback along
`x ↦ −x`. Copied from `SFIT/Fourier/Basic/Distribution.lean`. -/
def reflect : 𝓢'(V, F) →L[ℂ] 𝓢'(V, F) :=
  TemperedDistribution.compCLM F (Equiv.neg V) hasTemperateGrowth_neg hasTemperateGrowth_neg

variable (F) in
/-- **Dilation of tempered distributions** `u ↦ u(a ·)` for real `a ≠ 0` (README §1.1), the
pullback along `x ↦ a x`: `u(a ·)(φ) = |a|^{−n} u(φ(a⁻¹ ·))`, `n = dim V`. Copied from
`SFIT/Fourier/Basic/Distribution.lean`. -/
def dilate {a : ℝ} (ha : a ≠ 0) : 𝓢'(V, F) →L[ℂ] 𝓢'(V, F) :=
  TemperedDistribution.compCLM F (dilationEquiv ha) (hasTemperateGrowth_const_smul a)
    (hasTemperateGrowth_const_smul a⁻¹)

/-- **Homogeneity of degree `γ`** (README §2.2): `u(a ·) = a^γ u` for every `a > 0`. Copied from
`SFIT/Fourier/Basic/Distribution.lean`. -/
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
Fourier rule is `TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv`. Proved here; to be
moved as it stands. -/
theorem reflect_eq : reflect F = compCLMOfContinuousLinearEquiv F
    (LinearIsometryEquiv.neg ℝ (E := V)).toContinuousLinearEquiv := by
  rw [← compCLM_toEquiv]; rfl

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
/-- `dilate` is Tau Ceti's pullback along the linear equivalence `x ↦ a x` (README §1.2), so its
Fourier rule is `TemperedDistribution.fourier_compCLMOfContinuousLinearEquiv_eq_smul`. Proved here;
to be moved as it stands. -/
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
`ofIntegrableWeighted g k` acts by `φ ↦ ∫ φ(x) g(x) dx`. Proved here; to be moved as it stands. -/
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
`‖F z‖ ≤ C e^{(τ + ε)|z|}` for all `z`. Copied from `SFIT/Fourier/Basic/ExponentialType.lean`. -/
def HasExponentialTypeLE {E : Type*} [NormedAddCommGroup E] (F : ℂ → E) (τ : ℝ) : Prop :=
  ∀ ε > 0, ∃ C : ℝ, ∀ z : ℂ, ‖F z‖ ≤ C * Real.exp ((τ + ε) * ‖z‖)

/-- **The bounded case** (README §4.2): an entire function of exponential type at most `τ` that is
bounded by `C` on `ℝ` satisfies `|F(ζ)| ≤ C e^{τ|Im ζ|}`. This is Tau Ceti's
`TauCeti.PhragmenLindelof.norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp` in the notation of
`HasExponentialTypeLE`. Proved here; to be moved as it stands. -/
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
