import Mathlib.Analysis.Calculus.Gradient.Basic
import Mathlib.Analysis.LocallyConvex.AbsConvexOpen
import Mathlib.Analysis.Matrix.HermitianFunctionalCalculus
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import TauCeti.Analysis.Matrix.Frobenius
import TauCeti.Geometry.Neuromanifold.MLP.Linear

/-!
# Deep linear networks: target signatures

This file is not the roadmap: `README.md` is, and this file is not an exhaustive checklist. It
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the simple definitions they need; every definition has a real body. Every theorem
target of the README is statable at the pins and is stated here under the README's name.

The network is Tau Ceti's `TauCeti.Neuromanifold.MLPSpec.linear d` of depth `L` with widths
`d 0, …, d L`; a weight tuple `w` has layers `w i`, a `d (i + 1) × d i` matrix, and the end-to-end
matrix is Tau Ceti's weight product `W_L ⋯ W_1` at the last layer. Matrices carry the Frobenius
norm and inner product (`open scoped Matrix.Norms.Frobenius`: Mathlib's norm and Tau Ceti's
`Matrix.frobeniusInnerProductSpace`), so `∇` is the Frobenius gradient; weight tuples carry the
product topology. Fractional powers of positive semidefinite matrices are `cfc (· ^ r)`, Mathlib's
continuous functional calculus with the real power `Real.rpow`, so the zeroth power is the identity.
No definition is copied from another roadmap.
-/

noncomputable section

open Set Matrix TauCeti.Neuromanifold
open scoped Matrix.Norms.Frobenius Gradient

namespace TauCetiRoadmap.DeepLinearNetworks

variable {L : ℕ}

/-! ## Layer 1: local minima for a differentiable loss -/

/-- 1.1 The end-to-end matrix `W_L ⋯ W_1` of a weight tuple of the linear network with widths
`d`: Tau Ceti's weight product at the last layer, read as a `d L × d 0` matrix. -/
def endToEnd (d : Fin (L + 1) → ℕ) (w : (MLPSpec.linear d : MLPSpec ℝ L).Weights) :
    Matrix (Fin (d (Fin.last L))) (Fin (d 0)) ℝ :=
  (MLPSpec.linear d).weightProduct w (Fin.last L)

/-- 1.1 The network loss `w ↦ f (W_L ⋯ W_1)` of a loss `f` on `d L × d 0` matrices. -/
def networkLoss (d : Fin (L + 1) → ℕ) (f : Matrix (Fin (d (Fin.last L))) (Fin (d 0)) ℝ → ℝ)
    (w : (MLPSpec.linear d : MLPSpec ℝ L).Weights) : ℝ :=
  f (endToEnd d w)

/-- 1.1 (Laurent–von Brecht) If every width is at least `min (d 0) (d L)` and the depth is
positive, then at a local minimum of the network loss the gradient of `f` at the end-to-end matrix
vanishes, provided `f` is differentiable there. -/
theorem gradient_eq_zero_of_isLocalMin (d : Fin (L + 1) → ℕ) (hL : L ≠ 0)
    (hd : ∀ i, min (d 0) (d (Fin.last L)) ≤ d i)
    {f : Matrix (Fin (d (Fin.last L))) (Fin (d 0)) ℝ → ℝ}
    {w : (MLPSpec.linear d : MLPSpec ℝ L).Weights}
    (hf : DifferentiableAt ℝ f (endToEnd d w)) (hw : IsLocalMin (networkLoss d f) w) :
    ∇ f (endToEnd d w) = 0 := by
  sorry

/-- 1.2 (Laurent–von Brecht) Differentiability cannot be dropped from 1.1: for the widths
`1, 1, 2` there are a convex Lipschitz loss and a local minimum of its network loss that is not a
global minimum. -/
theorem exists_convexOn_isLocalMin_not_isMinOn :
    ∃ f : Matrix (Fin 2) (Fin 1) ℝ → ℝ, ConvexOn ℝ univ f ∧ (∃ K, LipschitzWith K f) ∧
      ∃ w : (MLPSpec.linear ![1, 1, 2] : MLPSpec ℝ 2).Weights,
        IsLocalMin (networkLoss ![1, 1, 2] f) w ∧ ¬ IsMinOn (networkLoss ![1, 1, 2] f) univ w := by
  sorry

/-! ## Layer 2: the square loss -/

/-- 2.1 The square loss `Q ↦ ½ ‖Q X − Y‖²` (Frobenius) of a `b × a` matrix `Q`, for data `X`
(`a × m`) and targets `Y` (`b × m`), written entrywise. -/
def squareLoss {a b m : ℕ} (X : Matrix (Fin a) (Fin m) ℝ) (Y : Matrix (Fin b) (Fin m) ℝ)
    (Q : Matrix (Fin b) (Fin a) ℝ) : ℝ :=
  (1 / 2) * ∑ i, ∑ t, ((Q * X - Y) i t) ^ 2

/-- 2.1 (Yun–Sra–Jadbabaie) A critical point of the network square loss whose end-to-end matrix
has rank `min (d 0) (d L)` is a global minimum. No hypothesis on the data is needed. -/
theorem isMinOn_of_hasFDerivAt_of_rank_eq (d : Fin (L + 1) → ℕ) {m : ℕ}
    (X : Matrix (Fin (d 0)) (Fin m) ℝ) (Y : Matrix (Fin (d (Fin.last L))) (Fin m) ℝ)
    {w : (MLPSpec.linear d : MLPSpec ℝ L).Weights}
    (hw : HasFDerivAt (networkLoss d (squareLoss X Y)) (0 : _ →L[ℝ] ℝ) w)
    (hr : (endToEnd d w).rank = min (d 0) (d (Fin.last L))) :
    IsMinOn (networkLoss d (squareLoss X Y)) univ w := by
  sorry

/-- 2.2 In positive depth with all widths positive and nonzero data `X`, the network square loss
has no local maximum. -/
theorem not_isLocalMax_networkLoss_squareLoss (d : Fin (L + 1) → ℕ) (hL : L ≠ 0)
    (hd : ∀ i, 1 ≤ d i) {m : ℕ} (X : Matrix (Fin (d 0)) (Fin m) ℝ)
    (Y : Matrix (Fin (d (Fin.last L))) (Fin m) ℝ) (hX : X ≠ 0)
    (w : (MLPSpec.linear d : MLPSpec ℝ L).Weights) :
    ¬ IsLocalMax (networkLoss d (squareLoss X Y)) w := by
  sorry

/-- 2.3 (Yun–Sra–Jadbabaie) If every width is at least `min (d 0) (d L)` and `Y Xᵀ` has rank
`min (d 0) (d L)`, a weight tuple whose end-to-end matrix has smaller rank is not a local minimum
of the network square loss. -/
theorem not_isLocalMin_of_rank_lt (d : Fin (L + 1) → ℕ)
    (hd : ∀ i, min (d 0) (d (Fin.last L)) ≤ d i) {m : ℕ} (X : Matrix (Fin (d 0)) (Fin m) ℝ)
    (Y : Matrix (Fin (d (Fin.last L))) (Fin m) ℝ)
    (hYX : (Y * Xᵀ).rank = min (d 0) (d (Fin.last L)))
    {w : (MLPSpec.linear d : MLPSpec ℝ L).Weights}
    (hr : (endToEnd d w).rank < min (d 0) (d (Fin.last L))) :
    ¬ IsLocalMin (networkLoss d (squareLoss X Y)) w := by
  sorry

/-! ## Layer 3: linear residual networks -/

/-- 3.1 The partial gradient of `F` in the coordinate `i` at `w`: the gradient of
`B ↦ F (Function.update w i B)` at `w i`. -/
def partialGradient {ι : Type*} [DecidableEq ι] {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [∀ i, InnerProductSpace ℝ (E i)] [∀ i, CompleteSpace (E i)]
    (F : ((i : ι) → E i) → ℝ) (w : (i : ι) → E i) (i : ι) : E i :=
  ∇ (fun B => F (Function.update w i B)) (w i)

/-- 3.1 The residual product `(I + A_ℓ) ⋯ (I + A_1)` of `n × n` matrices `A_1, …, A_ℓ`, indexed by
`Fin ℓ`; the empty product is the identity. -/
def residualProduct {ℓ n : ℕ} (A : Fin ℓ → Matrix (Fin n) (Fin n) ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  (List.ofFn fun i : Fin ℓ => 1 + A (Fin.rev i)).prod

/-- 3.1 The residual loss `tr (E Σ Eᵀ)` with `E = (I + A_ℓ) ⋯ (I + A_1) − R`. -/
def residualLoss {ℓ n : ℕ} (R S : Matrix (Fin n) (Fin n) ℝ)
    (A : Fin ℓ → Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ((residualProduct A - R) * S * (residualProduct A - R)ᵀ).trace

/-- 3.1 (Hardt–Ma) Gradient domination near the identity: if `Σ − μ I` is positive semidefinite
with `μ ≥ 0`, and every `A_i` has operator norm at most `τ ∈ [0, 1]` (stated as `A_iᵀ A_i ≤ τ² I`),
then `4 ℓ (1 − τ)^(2ℓ − 2) μ · tr (E Σ Eᵀ)` is at most the sum of the squared Frobenius norms of
the partial gradients. -/
theorem mul_residualLoss_le_sum_norm_partialGradient_sq {ℓ n : ℕ}
    (R S : Matrix (Fin n) (Fin n) ℝ) {μ τ : ℝ} (hμ : 0 ≤ μ) (hS : (S - μ • 1).PosSemidef)
    (hτ₀ : 0 ≤ τ) (hτ₁ : τ ≤ 1) (A : Fin ℓ → Matrix (Fin n) (Fin n) ℝ)
    (hA : ∀ i, (τ ^ 2 • 1 - (A i)ᵀ * A i).PosSemidef) :
    4 * ℓ * (1 - τ) ^ (2 * ℓ - 2) * μ * residualLoss R S A ≤
      ∑ i, ‖partialGradient (residualLoss R S) A i‖ ^ 2 := by
  sorry

/-- 3.2 (Hardt–Ma, positive definite case) If `R` is positive definite with
`e^(−γ) I ≤ R ≤ e^γ I` and `γ ≤ ℓ`, then `R = (I + A_ℓ) ⋯ (I + A_1)` for symmetric `A_i` with
`−(3γ/ℓ) I ≤ A_i ≤ (3γ/ℓ) I`. -/
theorem exists_residualProduct_eq_of_posDef {ℓ n : ℕ} (R : Matrix (Fin n) (Fin n) ℝ)
    (hR : R.PosDef) {γ : ℝ} (hγ : γ ≤ ℓ) (hlo : (R - Real.exp (-γ) • 1).PosSemidef)
    (hhi : (Real.exp γ • 1 - R).PosSemidef) :
    ∃ A : Fin ℓ → Matrix (Fin n) (Fin n) ℝ, residualProduct A = R ∧
      ∀ i, (A i).IsHermitian ∧ ((3 * γ / ℓ) • 1 - A i).PosSemidef ∧
        (A i + (3 * γ / ℓ) • 1).PosSemidef := by
  sorry

/-! ## Layer 4: balanced weights and the end-to-end dynamics -/

/-- 4.1 The suffix product `W_L ⋯ W_{i+1}`, a `d L × d i` matrix; at `i = L` it is the identity. -/
def suffixProduct (d : Fin (L + 1) → ℕ)
    (w : (i : Fin L) → Matrix (Fin (d i.succ)) (Fin (d i.castSucc)) ℝ) :
    (i : Fin (L + 1)) → Matrix (Fin (d (Fin.last L))) (Fin (d i)) ℝ :=
  Fin.reverseInduction 1 fun i M => M * w i

/-- 4.1 A weight tuple is balanced when `W_{i+1}ᵀ W_{i+1} = W_i W_iᵀ` for every pair of adjacent
layers. -/
def IsLayerBalanced (d : Fin (L + 1) → ℕ) (w : (MLPSpec.linear d : MLPSpec ℝ L).Weights) :
    Prop :=
  ∀ (i : Fin L) (hi : (i : ℕ) + 1 < L), (w ⟨i + 1, hi⟩)ᵀ * w ⟨i + 1, hi⟩ = w i * (w i)ᵀ

/-- 4.1 For a balanced tuple with end-to-end matrix `W`, the Gram matrices of the partial
products are fractional powers: `(W_i ⋯ W_1)ᵀ (W_i ⋯ W_1) = (Wᵀ W)^(i/L)` and
`(W_L ⋯ W_{i+1}) (W_L ⋯ W_{i+1})ᵀ = (W Wᵀ)^((L − i)/L)`, the zeroth power being the identity. -/
theorem gram_eq_cfc_of_isLayerBalanced (d : Fin (L + 1) → ℕ)
    (w : (MLPSpec.linear d : MLPSpec ℝ L).Weights) (hw : IsLayerBalanced d w)
    (i : Fin (L + 1)) :
    ((MLPSpec.linear d).weightProduct w i)ᵀ * (MLPSpec.linear d).weightProduct w i =
        cfc (fun x : ℝ => x ^ ((i : ℝ) / L)) ((endToEnd d w)ᵀ * endToEnd d w) ∧
      suffixProduct d w i * (suffixProduct d w i)ᵀ =
        cfc (fun x : ℝ => x ^ (((L : ℝ) - i) / L)) (endToEnd d w * (endToEnd d w)ᵀ) := by
  sorry

/-- 4.2 A curve `w` of weight tuples follows the gradient flow of `F` on `I`: at every `t ∈ I`,
each layer has derivative minus the partial gradient of `F` in that layer. -/
def IsGradientFlowOn {ι : Type*} [DecidableEq ι] {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [∀ i, InnerProductSpace ℝ (E i)] [∀ i, CompleteSpace (E i)]
    (F : ((i : ι) → E i) → ℝ) (w : ℝ → (i : ι) → E i) (I : Set ℝ) : Prop :=
  ∀ t ∈ I, ∀ i, HasDerivAt (fun s => w s i) (-partialGradient F (w t) i) t

/-- 4.2 (Arora–Cohen–Hazan) Along a gradient flow of the network loss of a differentiable `f` on
an interval, balanced at one time, the end-to-end matrix `W` has derivative
`−∑_{i < L} (W Wᵀ)^((L − 1 − i)/L) ∇f(W) (Wᵀ W)^(i/L)` at every time of the interval. -/
theorem hasDerivAt_endToEnd_of_isGradientFlowOn (d : Fin (L + 1) → ℕ)
    {f : Matrix (Fin (d (Fin.last L))) (Fin (d 0)) ℝ → ℝ} (hf : Differentiable ℝ f)
    {w : ℝ → (MLPSpec.linear d : MLPSpec ℝ L).Weights} {I : Set ℝ} (hI : I.OrdConnected)
    {t₀ : ℝ} (ht₀ : t₀ ∈ I) (hbal : IsLayerBalanced d (w t₀))
    (hflow : IsGradientFlowOn (networkLoss d f) w I) {t : ℝ} (ht : t ∈ I) :
    HasDerivAt (fun s => endToEnd d (w s))
      (-∑ i : Fin L,
        cfc (fun x : ℝ => x ^ (((L : ℝ) - 1 - i) / L)) (endToEnd d (w t) * (endToEnd d (w t))ᵀ) *
          ∇ f (endToEnd d (w t)) *
          cfc (fun x : ℝ => x ^ ((i : ℝ) / L)) ((endToEnd d (w t))ᵀ * endToEnd d (w t))) t := by
  sorry

end TauCetiRoadmap.DeepLinearNetworks
