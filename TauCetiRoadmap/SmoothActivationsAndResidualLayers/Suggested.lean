import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.LocallyConvex.AbsConvexOpen
import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Trace
import Mathlib.Probability.CDF
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.RingTheory.Flat.TorsionFree
import Mathlib.RingTheory.SimpleRing.Principal
import TauCeti.Analysis.NeuralNetwork.Robustness.SlopeRestricted

/-!
# Smooth activations and residual layers: target signatures

This file is not the roadmap; the definitive document is `README.md`, and this file is not an
exhaustive checklist. It states the headline theorems of the README against the pinned Mathlib
and Tau Ceti APIs: GELU through Mathlib's Gaussian distribution function, slope restriction
through Tau Ceti's `TauCeti.SlopeRestricted`, determinants and traces of continuous linear maps
of a finite-dimensional real normed space with its operator norm. Every headline is statable at
the pins and stated here. The `sorry` proofs are targets, not completed results.

The definitions `padRead` and `conv2d` are verbatim copies of the definitions of
ConvolutionLayersAdjointsAndSpectra §1.1, which are not in the pinned library; the copies are to
be replaced by those declarations.
-/

namespace TauCetiRoadmap.SmoothActivationsAndResidualLayers

open MeasureTheory ProbabilityTheory Module
open scoped NNReal

/-! ## Layer 1: GELU -/

/-- §1.1 The Gaussian error linear unit `x ↦ x Φ(x)`, with `Φ` the standard Gaussian
distribution function. -/
noncomputable def gelu (x : ℝ) : ℝ :=
  x * cdf (gaussianReal 0 1) x

/-- §1.1 The derivative of GELU is `Φ(x) + x φ(x)`, and the derivative of that function is
`φ(x)(2 − x²)`, with `φ` the standard Gaussian density. -/
theorem hasDerivAt_gelu_and_deriv (x : ℝ) :
    HasDerivAt gelu (cdf (gaussianReal 0 1) x + x * gaussianPDFReal 0 1 x) x ∧
      HasDerivAt (fun y => cdf (gaussianReal 0 1) y + y * gaussianPDFReal 0 1 y)
        (gaussianPDFReal 0 1 x * (2 - x ^ 2)) x := by
  sorry

/-- §1.2 The derivative of GELU has exactly one zero `x₀`, which lies in `(−1, −1/2)`; GELU is
strictly decreasing up to `x₀` and strictly increasing from `x₀`, and `G(x₀) = −x₀² φ(x₀)`. -/
theorem exists_gelu_minimizer :
    ∃ x₀ ∈ Set.Ioo (-1 : ℝ) (-1 / 2),
      cdf (gaussianReal 0 1) x₀ + x₀ * gaussianPDFReal 0 1 x₀ = 0 ∧
        (∀ y, cdf (gaussianReal 0 1) y + y * gaussianPDFReal 0 1 y = 0 → y = x₀) ∧
        StrictAntiOn gelu (Set.Iic x₀) ∧ StrictMonoOn gelu (Set.Ici x₀) ∧
          gelu x₀ = -(x₀ ^ 2 * gaussianPDFReal 0 1 x₀) := by
  sorry

/-- §1.3 The largest slope `L = Φ(√2) + √2 φ(√2)` of GELU. -/
noncomputable def geluSlopeBound : ℝ :=
  cdf (gaussianReal 0 1) √2 + √2 * gaussianPDFReal 0 1 √2

/-- §1.3 GELU is slope-restricted in `[α, β]` exactly when that interval contains `[1 − L, L]`,
and it is `K`-Lipschitz exactly when `L ≤ K`. -/
theorem slopeRestricted_gelu_iff :
    (∀ α β : ℝ, TauCeti.SlopeRestricted α β gelu ↔
        Set.uIcc (1 - geluSlopeBound) geluSlopeBound ⊆ Set.uIcc α β) ∧
      ∀ K : ℝ≥0, LipschitzWith K gelu ↔ geluSlopeBound ≤ K := by
  sorry

/-- §1.4 If `x₀` is a zero of the derivative of GELU, then `|G(x) − max 0 x| ≤ −G(x₀)`, with
equality exactly at `x = ±x₀`. -/
theorem abs_gelu_sub_relu_le {x₀ : ℝ}
    (h : cdf (gaussianReal 0 1) x₀ + x₀ * gaussianPDFReal 0 1 x₀ = 0) :
    (∀ x, |gelu x - max 0 x| ≤ -gelu x₀) ∧
      ∀ x, |gelu x - max 0 x| = -gelu x₀ ↔ x = x₀ ∨ x = -x₀ := by
  sorry

/-! ## Layer 2: Swish and SiLU -/

/-- §2.1 Swish `x ↦ x σ(βx)` with the logistic sigmoid `σ`; SiLU is `swish 1`. -/
noncomputable def swish (β x : ℝ) : ℝ :=
  x * Real.sigmoid (β * x)

/-- §2.1 For the positive root `t` of `t tanh(t/2) = 2`, SiLU is slope-restricted in `[α, β]`
exactly when that interval contains `[(2 − t)/4, (2 + t)/4]`, and it is `K`-Lipschitz exactly
when `(2 + t)/4 ≤ K`. -/
theorem slopeRestricted_silu_iff :
    ∃ t : ℝ, 0 < t ∧ t * Real.tanh (t / 2) = 2 ∧
      (∀ α β : ℝ, TauCeti.SlopeRestricted α β (swish 1) ↔
          Set.uIcc ((2 - t) / 4) ((2 + t) / 4) ⊆ Set.uIcc α β) ∧
        ∀ K : ℝ≥0, LipschitzWith K (swish 1) ↔ (2 + t) / 4 ≤ K := by
  sorry

/-- §2.2 For `β > 0` and the root `x₀` of `exp x₀ + x₀ + 1 = 0`, the largest value of
`|swish β x − max 0 x|` is `−(1 + x₀)/β`. -/
theorem isGreatest_abs_swish_sub_relu {β x₀ : ℝ} (hβ : 0 < β)
    (h : Real.exp x₀ + x₀ + 1 = 0) :
    IsGreatest (Set.range fun x => |swish β x - max 0 x|) (-(1 + x₀) / β) := by
  sorry

/-! ## Layer 3: residual blocks and their log-determinants -/

section Residual

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- §3.1 The residual block `x ↦ x + F x`. -/
def residual (F : E → E) (x : E) : E :=
  x + F x

/-- §3.1 The stack of residual blocks with branches `g 0, g 1, …`: `resNet g 0 = id` and
block `t` is applied after the first `t` blocks. -/
def resNet (g : ℕ → E → E) : ℕ → E → E
  | 0 => id
  | n + 1 => residual (g n) ∘ resNet g n

/-- §3.1 If each branch `g t`, `t < T`, is differentiable at the point it is applied to, the
stack of `T` blocks has as derivative the product of the maps `1 + Dg_t(x_t)`, the later block
on the left. -/
theorem hasFDerivAt_resNet (g : ℕ → E → E) (T : ℕ) (x : E)
    (hg : ∀ t < T, DifferentiableAt ℝ (g t) (resNet g t x)) :
    HasFDerivAt (resNet g T)
      ((List.range T).reverse.map fun t => 1 + fderiv ℝ (g t) (resNet g t x)).prod x := by
  sorry

/-- §3.2 Every complex root of the characteristic polynomial of `T` has modulus at most the
operator norm of `T`, and `|tr(T^k)| ≤ d ‖T‖^k`. -/
theorem norm_root_charpoly_le_opNorm [FiniteDimensional ℝ E] (T : E →L[ℝ] E) :
    (∀ μ ∈ ((LinearMap.charpoly (T : E →ₗ[ℝ] E)).map (algebraMap ℝ ℂ)).roots, ‖μ‖ ≤ ‖T‖) ∧
      ∀ k : ℕ, |LinearMap.trace ℝ E ((T ^ k : E →L[ℝ] E) : E →ₗ[ℝ] E)| ≤
        finrank ℝ E * ‖T‖ ^ k := by
  sorry

/-- §3.3 For `‖T‖ < 1`, `det(1 + T) > 0` and `log det(1 + T)` is the sum of the series
`Σ (−1)^k tr(T^(k+1))/(k + 1)`. -/
theorem hasSum_log_det_one_add [FiniteDimensional ℝ E] {T : E →L[ℝ] E} (hT : ‖T‖ < 1) :
    0 < (1 + T).det ∧
      HasSum (fun k : ℕ =>
          (-1) ^ k * LinearMap.trace ℝ E ((T ^ (k + 1) : E →L[ℝ] E) : E →ₗ[ℝ] E) / ((k : ℝ) + 1))
        (Real.log (1 + T).det) := by
  sorry

/-- §3.4 For `‖T‖ ≤ L < 1`, the error of the first `n` terms of the log-determinant series is at
most `−d (log(1 − L) + Σ_(k < n) L^(k+1)/(k + 1))`. -/
theorem abs_sum_sub_log_det_le [FiniteDimensional ℝ E] {T : E →L[ℝ] E} {L : ℝ}
    (hTL : ‖T‖ ≤ L) (hL : L < 1) (n : ℕ) :
    |∑ k ∈ Finset.range n,
          (-1) ^ k * LinearMap.trace ℝ E ((T ^ (k + 1) : E →L[ℝ] E) : E →ₗ[ℝ] E) / ((k : ℝ) + 1)
        - Real.log (1 + T).det| ≤
      -(finrank ℝ E * (Real.log (1 - L) + ∑ k ∈ Finset.range n, L ^ (k + 1) / ((k : ℝ) + 1))) := by
  sorry

/-- §3.5 For a stack of `T` residual blocks whose branches are `L_t`-Lipschitz with `L_t < 1`
and differentiable at the points they are applied to, the Jacobian has positive determinant, its
log-determinant is the sum of those of the blocks, and it lies between `d Σ log(1 − L_t)` and
`d Σ log(1 + L_t)`. -/
theorem log_det_fderiv_resNet [FiniteDimensional ℝ E] (g : ℕ → E → E) (L : ℕ → ℝ≥0) (T : ℕ)
    (x : E) (hg : ∀ t < T, LipschitzWith (L t) (g t)) (hL : ∀ t < T, L t < 1)
    (hd : ∀ t < T, DifferentiableAt ℝ (g t) (resNet g t x)) :
    0 < (fderiv ℝ (resNet g T) x).det ∧
      Real.log (fderiv ℝ (resNet g T) x).det =
        ∑ t ∈ Finset.range T, Real.log (1 + fderiv ℝ (g t) (resNet g t x)).det ∧
      finrank ℝ E * ∑ t ∈ Finset.range T, Real.log (1 - L t) ≤
        Real.log (fderiv ℝ (resNet g T) x).det ∧
      Real.log (fderiv ℝ (resNet g T) x).det ≤
        finrank ℝ E * ∑ t ∈ Finset.range T, Real.log (1 + L t) := by
  sorry

end Residual

/-! ## Layer 4: depthwise separable kernels -/

section Separable

variable {O C kh kw h w oh ow : ℕ}

/-- §4.1 Copy of `padRead` of ConvolutionLayersAdjointsAndSpectra §1.1, to be replaced by that
declaration: the value of channel `c` at the integer position `(m, n)`, which is `0` outside
`0 ≤ m < h`, `0 ≤ n < w`. -/
noncomputable def padRead (x : Fin C → Fin h → Fin w → ℝ) (c : Fin C) (m n : ℤ) : ℝ :=
  if hm : 0 ≤ m ∧ m < h then
    if hn : 0 ≤ n ∧ n < w then x c ⟨m.toNat, by omega⟩ ⟨n.toNat, by omega⟩ else 0
  else 0

/-- §4.1 Copy of `conv2d` of ConvolutionLayersAdjointsAndSpectra §1.1, to be replaced by that
declaration: the convolution layer with stride `s` and zero padding `p`, output channel `o` at
`(i, j)` being the sum over `c, a, b` of `W o c a b · x̄ c (s i + a − p) (s j + b − p)`. -/
noncomputable def conv2d (s p : ℕ) (W : Fin O → Fin C → Fin kh → Fin kw → ℝ)
    (x : Fin C → Fin h → Fin w → ℝ) : Fin O → Fin oh → Fin ow → ℝ :=
  fun o i j => ∑ c, ∑ a, ∑ b,
    W o c a b * padRead x c ((s : ℤ) * i + a - p) ((s : ℤ) * j + b - p)

/-- §4.1 The full kernel of the depthwise layer with filters `D`: `D c a b` from channel `c` to
channel `c`, and `0` between different channels. -/
def depthwiseKernel (D : Fin C → Fin kh → Fin kw → ℝ) : Fin C → Fin C → Fin kh → Fin kw → ℝ :=
  fun o c a b => if o = c then D c a b else 0

/-- §4.1 The `1 × 1` kernel of the pointwise layer with channel-mixing matrix `P`. -/
def pointwiseKernel (P : Fin O → Fin C → ℝ) : Fin O → Fin C → Fin 1 → Fin 1 → ℝ :=
  fun o c _ _ => P o c

/-- §4.1 The pointwise layer after the depthwise layer is the convolution layer with kernel
`P o c · D c a b`, for every stride, padding and size. -/
theorem conv2d_pointwise_depthwise (s p : ℕ) (P : Fin O → Fin C → ℝ)
    (D : Fin C → Fin kh → Fin kw → ℝ) (x : Fin C → Fin h → Fin w → ℝ) :
    (conv2d 1 0 (pointwiseKernel P)
        (conv2d s p (depthwiseKernel D) x : Fin C → Fin oh → Fin ow → ℝ) :
        Fin O → Fin oh → Fin ow → ℝ) =
      conv2d s p (fun o c a b => P o c * D c a b) x := by
  sorry

/-- §4.2 A kernel is a product `P o c · D c a b` exactly when, for every input channel `c`, its
`O × (kh · kw)` slice has rank at most `1`. -/
theorem exists_separable_iff_rank_le_one (W : Fin O → Fin C → Fin kh → Fin kw → ℝ) :
    (∃ (P : Fin O → Fin C → ℝ) (D : Fin C → Fin kh → Fin kw → ℝ),
        ∀ o c a b, W o c a b = P o c * D c a b) ↔
      ∀ c, (Matrix.of fun (o : Fin O) (ab : Fin kh × Fin kw) => W o c ab.1 ab.2).rank ≤ 1 := by
  sorry

end Separable

/-! ## Layer 5: squeeze-and-excitation -/

section SqueezeExcitation

variable {C P : Type*} [Fintype C] [Fintype P]

/-- §5.1 Global average pooling: the mean of each channel over the positions (`0` when there are
no positions). -/
noncomputable def gap (x : C → P → ℝ) : C → ℝ :=
  fun c => (Fintype.card P : ℝ)⁻¹ * ∑ p, x c p

/-- §5.1 The squeeze-and-excitation block with gate `g`: channel `c` of `x` is scaled by
`g (gap x) c`. -/
noncomputable def seBlock (g : (C → ℝ) → C → ℝ) (x : C → P → ℝ) : C → P → ℝ :=
  fun c p => g (gap x) c * x c p

/-- §5.1 If the gate has derivative `g'` at `gap x`, the block is differentiable at `x` with
derivative `v ↦ g (gap x) ⊙ v + g' (gap v) ⊙ x`. -/
theorem fderiv_seBlock (g : (C → ℝ) → C → ℝ) (g' : (C → ℝ) →L[ℝ] C → ℝ)
    (x : C → P → ℝ) (hg : HasFDerivAt g g' (gap x)) :
    DifferentiableAt ℝ (seBlock g) x ∧
      ∀ v, fderiv ℝ (seBlock g) x v = fun c p => g (gap x) c * v c p + g' (gap v) c * x c p := by
  sorry

/-- §5.2 Over at least two positions, the block is Lipschitz for some constant exactly when the
gate is constant. -/
theorem lipschitzWith_seBlock_iff (g : (C → ℝ) → C → ℝ) (hP : 2 ≤ Fintype.card P) :
    (∃ K, LipschitzWith K (seBlock (P := P) g)) ↔ ∃ s : C → ℝ, ∀ z, g z = s := by
  sorry

/-- §5.3 For a `K`-Lipschitz gate bounded by `M`, the block is `(M + K r)`-Lipschitz on the
closed ball of radius `r` about `0`. -/
theorem lipschitzOnWith_seBlock {g : (C → ℝ) → C → ℝ} {K M r : ℝ≥0} (hg : LipschitzWith K g)
    (hM : ∀ z, ‖g z‖ ≤ M) :
    LipschitzOnWith (M + K * r) (seBlock (P := P) g) (Metric.closedBall 0 r) := by
  sorry

end SqueezeExcitation

end TauCetiRoadmap.SmoothActivationsAndResidualLayers
