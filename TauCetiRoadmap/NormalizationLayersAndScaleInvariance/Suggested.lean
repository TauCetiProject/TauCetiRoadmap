import Mathlib
import TauCeti.Statistics.Samples.EmpiricalMean

/-!
# Normalization layers and scale invariance: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need: the empirical mean and variance of a vector of
`EuclideanSpace ℝ (Fin n)`, the standardization map (batch and layer normalization without their affine part), RMS
normalization, and scale-invariant functions. Every headline theorem of the README is stated
here.
-/

namespace TauCetiRoadmap.NormalizationLayersAndScaleInvariance

open Module

/-! ## Layer 1: the standardization map -/

/-- 1.1 The all-ones vector of `EuclideanSpace ℝ (Fin n)`. -/
noncomputable def ones (n : ℕ) : EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun _ => 1)

/-- 1.1 The empirical mean `μ(x) = (x₁ + ⋯ + xₙ) / n` (zero when `n = 0`): Tau Ceti's
`TauCeti.empiricalMean` of the coordinates of `x`. -/
noncomputable def empiricalMean {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  TauCeti.empiricalMean id (fun i => x i)

/-- 1.1 The empirical (population) variance `σ²(x) = ((x₁ − μ)² + ⋯ + (xₙ − μ)²) / n`. -/
noncomputable def empiricalVariance {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  (∑ i, (x i - empiricalMean x) ^ 2) / n

/-- 1.1 The standardization map `N_ε(x)ᵢ = (xᵢ − μ(x)) / √(σ²(x) + ε)`: batch normalization
over the batch axis and layer normalization over the feature axis, without the learned affine
part. -/
noncomputable def standardize {n : ℕ} (ε : ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun i => (x i - empiricalMean x) / √(empiricalVariance x + ε))

/-- 1.1 RMS normalization `R_ε(x)ᵢ = xᵢ / √(‖x‖² / n + ε)`. -/
noncomputable def rmsNormalize {n : ℕ} (ε : ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun i => x i / √(‖x‖ ^ 2 / n + ε))

/-- 1.2 The derivative of the standardization map wherever `σ²(x) + ε > 0`:
`DN_ε(x) g = s (g − ⟨1, g⟩ 1 / n − ⟨x̂, g⟩ x̂ / n)` with `s = (σ²(x) + ε)^(−1/2)` and
`x̂ = N_ε(x)`. -/
theorem hasFDerivAt_standardize {n : ℕ} (ε : ℝ) (x : EuclideanSpace ℝ (Fin n))
    (hx : 0 < empiricalVariance x + ε) :
    HasFDerivAt (standardize ε)
      ((√(empiricalVariance x + ε))⁻¹ •
        (ContinuousLinearMap.id ℝ (EuclideanSpace ℝ (Fin n))
          - (n : ℝ)⁻¹ • (innerSL ℝ (ones n)).smulRight (ones n)
          - (n : ℝ)⁻¹ • (innerSL ℝ (standardize ε x)).smulRight (standardize ε x))) x := by
  sorry

/-- 1.3 The outputs of the standardization map: they sum to zero, their squared norm is
`n σ² / (σ² + ε)`, and each satisfies Samuelson's bound `x̂ᵢ² ≤ (n − 1) σ² / (σ² + ε)`, with
equality exactly when all the other coordinates of `x` are equal. -/
theorem standardize_sum_norm_sq_samuelson {n : ℕ} (ε : ℝ) (x : EuclideanSpace ℝ (Fin n))
    (hx : 0 < empiricalVariance x + ε) :
    ∑ i, standardize ε x i = 0 ∧
    ‖standardize ε x‖ ^ 2 = n * empiricalVariance x / (empiricalVariance x + ε) ∧
    ∀ i, standardize ε x i ^ 2 ≤ (n - 1) * empiricalVariance x / (empiricalVariance x + ε) ∧
      (standardize ε x i ^ 2 = (n - 1) * empiricalVariance x / (empiricalVariance x + ε) ↔
        ∀ j k, j ≠ i → k ≠ i → x j = x k) := by
  sorry

/-- 1.4 Invariance: for `a > 0` and real `b`, `N_ε(a x + b 1) = N_{ε/a²}(x)` and
`R_ε(a x) = R_{ε/a²}(x)`; in particular `N_0` and `R_0` are invariant under positive scaling,
and `N_0` under positive affine maps. -/
theorem standardize_rmsNormalize_smul {n : ℕ} (ε a b : ℝ) (ha : 0 < a)
    (x : EuclideanSpace ℝ (Fin n)) :
    standardize ε (a • x + b • ones n) = standardize (ε / a ^ 2) x ∧
    rmsNormalize ε (a • x) = rmsNormalize (ε / a ^ 2) x := by
  sorry

/-! ## Layer 2: the Jacobians in projection form -/

/-- 2.1 The Jacobian of the standardization map in projection form: with
`K = span {1, x̂}`, `DN_ε(x) = s (P_{K⊥} + (ε / (σ² + ε)) P_{ℝx̂})`. Its rank is `n − 2` when
`ε = 0` and `n − 1` otherwise (natural-number subtraction). -/
theorem fderiv_standardize_eq_starProjection {n : ℕ} (ε : ℝ) (x : EuclideanSpace ℝ (Fin n))
    (hx : 0 < empiricalVariance x + ε) :
    fderiv ℝ (standardize ε) x =
      (√(empiricalVariance x + ε))⁻¹ •
        ((Submodule.span ℝ {ones n, standardize ε x})ᗮ.starProjection
          + (ε / (empiricalVariance x + ε)) • (ℝ ∙ standardize ε x).starProjection) ∧
    finrank ℝ (LinearMap.range (fderiv ℝ (standardize ε) x).toLinearMap) =
      if ε = 0 then n - 2 else n - 1 := by
  sorry

/-- 2.2 The derivative of RMS normalization wherever `q² = ‖x‖² / n + ε > 0`:
`DR_ε(x) = q⁻¹ (P_{(ℝx)⊥} + (ε / q²) P_{ℝx})`, that is `q⁻¹ (I − x xᵀ / (n q²))`. -/
theorem hasFDerivAt_rmsNormalize {n : ℕ} (ε : ℝ) (x : EuclideanSpace ℝ (Fin n))
    (hx : 0 < ‖x‖ ^ 2 / n + ε) :
    HasFDerivAt (rmsNormalize ε)
      ((√(‖x‖ ^ 2 / n + ε))⁻¹ •
        ((ℝ ∙ x)ᗮ.starProjection + (ε / (‖x‖ ^ 2 / n + ε)) • (ℝ ∙ x).starProjection)) x := by
  sorry

/-- 2.3 The gradient identity behind Santurkar–Tsipras–Ilyas–Madry, Theorem 4.1: for a loss `L`
differentiable at `z = γ N_ε(x) + β 1`, with `g = ∇L(z)`,
`‖∇(L ∘ (γ N_ε + β 1))(x)‖² = γ² / (σ² + ε) · (‖g‖² − ⟨1, g⟩² / n − (2 − ‖x̂‖² / n) ⟨x̂, g⟩² / n)`.
-/
theorem norm_sq_gradient_comp_standardize {n : ℕ} (ε γ β : ℝ)
    (L : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n))
    (hx : 0 < empiricalVariance x + ε)
    (hL : DifferentiableAt ℝ L (γ • standardize ε x + β • ones n)) :
    ‖gradient (fun y => L (γ • standardize ε y + β • ones n)) x‖ ^ 2 =
      γ ^ 2 / (empiricalVariance x + ε) *
        (‖gradient L (γ • standardize ε x + β • ones n)‖ ^ 2
          - (∑ i, gradient L (γ • standardize ε x + β • ones n) i) ^ 2 / n
          - (2 - ‖standardize ε x‖ ^ 2 / n)
              * inner ℝ (standardize ε x) (gradient L (γ • standardize ε x + β • ones n)) ^ 2
              / n) := by
  sorry

/-- 2.4 For `ε > 0` the standardization map is `ε^(−1/2)`-Lipschitz for the Euclidean norm,
with strict inequality for distinct points; for `n ≥ 2` no smaller constant works. -/
theorem lipschitzWith_standardize {n : ℕ} {ε : ℝ} (hε : 0 < ε) :
    LipschitzWith (Real.toNNReal (√ε)⁻¹) (standardize (n := n) ε) ∧
    (∀ x y : EuclideanSpace ℝ (Fin n), x ≠ y →
      dist (standardize ε x) (standardize ε y) < (√ε)⁻¹ * dist x y) ∧
    (2 ≤ n → IsLeast {K : NNReal | LipschitzWith K (standardize (n := n) ε)}
      (Real.toNNReal (√ε)⁻¹)) := by
  sorry

/-- 2.5 For `ε > 0` RMS normalization is `ε^(−1/2)`-Lipschitz for the Euclidean norm, with
strict inequality for distinct points; for `n ≥ 1` no smaller constant works. -/
theorem lipschitzWith_rmsNormalize {n : ℕ} {ε : ℝ} (hε : 0 < ε) :
    LipschitzWith (Real.toNNReal (√ε)⁻¹) (rmsNormalize (n := n) ε) ∧
    (∀ x y : EuclideanSpace ℝ (Fin n), x ≠ y →
      dist (rmsNormalize ε x) (rmsNormalize ε y) < (√ε)⁻¹ * dist x y) ∧
    (1 ≤ n → IsLeast {K : NNReal | LipschitzWith K (rmsNormalize (n := n) ε)}
      (Real.toNNReal (√ε)⁻¹)) := by
  sorry

/-! ## Layer 3: scale-invariant functions and gradient descent -/

/-- 3.1 A real function on a real vector space is scale-invariant when `F (c • w) = F w` for all
`c > 0` and all `w`. -/
def ScaleInvariant {E : Type*} [AddCommGroup E] [Module ℝ E] (F : E → ℝ) : Prop :=
  ∀ c : ℝ, 0 < c → ∀ w, F (c • w) = F w

/-- 3.1 The gradient of a scale-invariant function, at a point where it is differentiable, is
orthogonal to the point, and it is homogeneous of degree `−1` along the ray:
`∇F(c w) = c⁻¹ ∇F(w)` for `c > 0`. -/
theorem ScaleInvariant.inner_gradient_self_eq_zero_and_gradient_smul {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E] {F : E → ℝ}
    (hF : ScaleInvariant F) {w : E} (hw : DifferentiableAt ℝ F w) :
    inner ℝ (gradient F w) w = 0 ∧ ∀ c : ℝ, 0 < c → gradient F (c • w) = c⁻¹ • gradient F w := by
  sorry

/-- 3.2 Gradient descent on a scale-invariant function (Arora–Li–Lyu, Lemma 2.4 and
Theorem 2.5): from `w₀ ≠ 0`, the iterates `w_{t+1} = w_t − η_t ∇F(w_t)` never vanish, their
squared norms grow by `η_t² ‖∇F(w_t)‖² = (η_t² / ‖w_t‖²) ‖∇F(v_t)‖²` with `v_t = w_t / ‖w_t‖`,
and the directions follow projected gradient descent on the unit sphere with step
`η_t / ‖w_t‖²`. -/
theorem ScaleInvariant.gradientDescent {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E] {F : E → ℝ}
    (hF : ScaleInvariant F) (hdiff : ∀ w : E, w ≠ 0 → DifferentiableAt ℝ F w)
    (η : ℕ → ℝ) (w : ℕ → E) (h0 : w 0 ≠ 0)
    (hstep : ∀ t, w (t + 1) = w t - η t • gradient F (w t)) (t : ℕ) :
    w t ≠ 0 ∧
    ‖w (t + 1)‖ ^ 2 = ‖w t‖ ^ 2 + η t ^ 2 * ‖gradient F (w t)‖ ^ 2 ∧
    ‖w (t + 1)‖ ^ 2 =
      ‖w t‖ ^ 2 + η t ^ 2 / ‖w t‖ ^ 2 * ‖gradient F (‖w t‖⁻¹ • w t)‖ ^ 2 ∧
    ‖w (t + 1)‖⁻¹ • w (t + 1) =
      ‖‖w t‖⁻¹ • w t - (η t / ‖w t‖ ^ 2) • gradient F (‖w t‖⁻¹ • w t)‖⁻¹ •
        (‖w t‖⁻¹ • w t - (η t / ‖w t‖ ^ 2) • gradient F (‖w t‖⁻¹ • w t)) := by
  sorry

end TauCetiRoadmap.NormalizationLayersAndScaleInvariance
