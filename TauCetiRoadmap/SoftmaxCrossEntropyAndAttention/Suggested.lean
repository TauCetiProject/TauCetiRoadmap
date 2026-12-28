import Mathlib

/-!
# Softmax, cross-entropy and attention: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the definitions
they need; every definition has a real body.

Vectors are functions `ι → ℝ` on a finite type, with Mathlib's sup norm; the Euclidean versions
are stated on `EuclideanSpace ℝ ι` through `WithLp.toLp 2` and `WithLp.ofLp`. Matrices of data
(queries, keys, values, token sequences) are functions `Fin N → Fin d → ℝ`, again with the sup
norm over all entries; weight matrices are Mathlib `Matrix` values. Derivatives are Mathlib's
`HasFDerivAt` and `fderiv`.
-/

noncomputable section

open Finset
open scoped NNReal Matrix

namespace TauCetiRoadmap.SoftmaxCrossEntropyAndAttention

/-! ## Layer 1: the softmax map and cross-entropy -/

section Softmax

variable {ι : Type*} [Fintype ι]

/-- 1.1: the softmax map `softmax z i = exp (z i) / Σ_j exp (z j)`. -/
def softmax (z : ι → ℝ) : ι → ℝ :=
  fun i ↦ Real.exp (z i) / ∑ j, Real.exp (z j)

/-- 1.1: the matrix `diag p − p pᵀ`; at `p = softmax z` it is the Jacobian of the softmax map. -/
def softmaxJacobian [DecidableEq ι] (p : ι → ℝ) : Matrix ι ι ℝ :=
  Matrix.diagonal p - Matrix.vecMulVec p p

/-- 1.1: the derivative of the softmax map at `z` is the matrix `diag p − p pᵀ`, `p = softmax z`. -/
theorem hasFDerivAt_softmax [DecidableEq ι] (z : ι → ℝ) :
    HasFDerivAt (softmax : (ι → ℝ) → ι → ℝ)
      (LinearMap.toContinuousLinearMap (Matrix.toLin' (softmaxJacobian (softmax z)))) z := by
  sorry

/-- 1.2: the softmax Jacobian has kernel the constant vectors, range the vectors with coordinate
sum zero, and rank `card ι − 1`. -/
theorem ker_range_rank_softmaxJacobian [DecidableEq ι] (z : ι → ℝ) :
    LinearMap.ker (Matrix.toLin' (softmaxJacobian (softmax z))) =
        Submodule.span ℝ {fun _ : ι ↦ (1 : ℝ)} ∧
      (∀ v : ι → ℝ,
        v ∈ LinearMap.range (Matrix.toLin' (softmaxJacobian (softmax z))) ↔ ∑ i, v i = 0) ∧
      (softmaxJacobian (softmax z)).rank = Fintype.card ι - 1 := by
  sorry

/-- 1.3: the softmax map on Euclidean space. -/
def softmaxL2 (x : EuclideanSpace ℝ ι) : EuclideanSpace ℝ ι :=
  WithLp.toLp 2 (softmax (WithLp.ofLp x))

/-- 1.3: the operator norm of the softmax Jacobian is at most `1/2` for the sup norm and for the
Euclidean norm. For the sup norm the value `1/2` is attained at `(log (card ι − 1), 0, …, 0)`
when `card ι ≥ 2`; for the Euclidean norm it is attained exactly when `card ι = 2` and the two
coordinates of the point are equal. -/
theorem norm_fderiv_softmax_le [DecidableEq ι] :
    (∀ x : ι → ℝ, ‖fderiv ℝ (softmax : (ι → ℝ) → ι → ℝ) x‖ ≤ 1 / 2) ∧
      (2 ≤ Fintype.card ι → ∀ i : ι,
        ‖fderiv ℝ (softmax : (ι → ℝ) → ι → ℝ)
            (Pi.single i (Real.log ((Fintype.card ι : ℝ) - 1)))‖ = 1 / 2) ∧
      ∀ x : EuclideanSpace ℝ ι,
        ‖fderiv ℝ (softmaxL2 (ι := ι)) x‖ ≤ 1 / 2 ∧
          (‖fderiv ℝ (softmaxL2 (ι := ι)) x‖ = 1 / 2 ↔
            Fintype.card ι = 2 ∧ ∃ i j : ι, i ≠ j ∧ WithLp.ofLp x i = WithLp.ofLp x j) := by
  sorry

/-- 1.3: the softmax map is `1/2`-Lipschitz for the sup norm and for the Euclidean norm, and for
`card ι ≥ 2` no smaller constant works for either norm. -/
theorem lipschitzWith_softmax :
    LipschitzWith (1 / 2) (softmax : (ι → ℝ) → ι → ℝ) ∧
      LipschitzWith (1 / 2) (softmaxL2 (ι := ι)) ∧
      (2 ≤ Fintype.card ι →
        (∀ K : ℝ≥0, LipschitzWith K (softmax : (ι → ℝ) → ι → ℝ) → 1 / 2 ≤ K) ∧
          ∀ K : ℝ≥0, LipschitzWith K (softmaxL2 (ι := ι)) → 1 / 2 ≤ K) := by
  sorry

/-- 1.4: the softmax cross-entropy `−Σ_i y_i log (softmax z)_i` of scores `z` against a label
vector `y`. -/
def crossEntropy (y z : ι → ℝ) : ℝ :=
  -∑ i, y i * Real.log (softmax z i)

/-- 1.4: the gradient of the cross-entropy in the scores is `(Σ_j y_j) softmax z − y`, and when
`Σ_j y_j ≥ 0` the cross-entropy is convex in the scores. -/
theorem hasFDerivAt_crossEntropy_convexOn (y : ι → ℝ) :
    (∀ z : ι → ℝ, HasFDerivAt (crossEntropy y)
      (∑ i, ((∑ j, y j) * softmax z i - y i) • ContinuousLinearMap.proj (R := ℝ) i) z) ∧
      (0 ≤ ∑ j, y j → ConvexOn ℝ Set.univ (crossEntropy y)) := by
  sorry

/-- 1.5: for a probability vector `y`, the scores `z` minimizing the cross-entropy are exactly
those with `softmax z = y`, and a minimizer exists if and only if every `y_i` is positive. -/
theorem isMinOn_crossEntropy_iff (y : ι → ℝ) (hy : 0 ≤ y) (hy1 : ∑ i, y i = 1) :
    (∀ z : ι → ℝ, IsMinOn (crossEntropy y) Set.univ z ↔ softmax z = y) ∧
      ((∃ z : ι → ℝ, IsMinOn (crossEntropy y) Set.univ z) ↔ ∀ i, 0 < y i) := by
  sorry

end Softmax

/-! ## Layer 2: attention -/

section Attention

variable {N M d e : ℕ}

/-- 2.1: the attention scores `S_ij = (Σ_k Q_ik K_jk) / √d` of queries `Q` against keys `K`. -/
def attentionScores (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ) (i : Fin N) (j : Fin M) :
    ℝ :=
  (∑ k, Q i k * K j k) / Real.sqrt d

/-- 2.1: the attention weights, the softmax of each row of scores. -/
def attentionProbs (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ) (i : Fin N) : Fin M → ℝ :=
  softmax (attentionScores Q K i)

/-- 2.1: scaled dot-product attention `softmax_row (Q Kᵀ / √d) V`. -/
def attention (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ) (V : Fin M → Fin e → ℝ) :
    Fin N → Fin e → ℝ :=
  fun i c ↦ ∑ j, attentionProbs Q K i j * V j c

/-- 2.1: the derivative of attention at `(Q, K, V)` in the direction `(dQ, dK, dV)`:
`P dV + (P ⊙ (dS − rowsum (P ⊙ dS))) V` with `dS = (dQ Kᵀ + Q dKᵀ) / √d`. -/
def attentionDeriv (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ) (V : Fin M → Fin e → ℝ)
    (dQ : Fin N → Fin d → ℝ) (dK : Fin M → Fin d → ℝ) (dV : Fin M → Fin e → ℝ) :
    Fin N → Fin e → ℝ :=
  fun i c ↦
    (∑ j, attentionProbs Q K i j * dV j c) +
      ∑ j, attentionProbs Q K i j *
        (attentionScores dQ K i j + attentionScores Q dK i j -
          ∑ l, attentionProbs Q K i l * (attentionScores dQ K i l + attentionScores Q dK i l)) *
        V j c

/-- 2.1: the backward score matrix `P ⊙ (dO Vᵀ − rowsum (P ⊙ dO Vᵀ))`. -/
def attentionBackScores (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ)
    (V : Fin M → Fin e → ℝ) (dO : Fin N → Fin e → ℝ) (i : Fin N) (j : Fin M) : ℝ :=
  attentionProbs Q K i j *
    ((∑ c, dO i c * V j c) - ∑ l, attentionProbs Q K i l * ∑ c, dO i c * V l c)

/-- 2.1: the backward map to the queries, `dS K / √d`. -/
def attentionBackQ (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ) (V : Fin M → Fin e → ℝ)
    (dO : Fin N → Fin e → ℝ) (i : Fin N) (k : Fin d) : ℝ :=
  (∑ j, attentionBackScores Q K V dO i j * K j k) / Real.sqrt d

/-- 2.1: the backward map to the keys, `dSᵀ Q / √d`. -/
def attentionBackK (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ) (V : Fin M → Fin e → ℝ)
    (dO : Fin N → Fin e → ℝ) (j : Fin M) (k : Fin d) : ℝ :=
  (∑ i, attentionBackScores Q K V dO i j * Q i k) / Real.sqrt d

/-- 2.1: the backward map to the values, `Pᵀ dO`. -/
def attentionBackV (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ)
    (dO : Fin N → Fin e → ℝ) (j : Fin M) (c : Fin e) : ℝ :=
  ∑ i, attentionProbs Q K i j * dO i c

/-- 2.1: attention is differentiable, its derivative is `attentionDeriv`, and the backward maps
are its transpose: pairing the derivative with an output cotangent `dO` equals pairing the
direction with `(attentionBackQ, attentionBackK, attentionBackV)`. -/
theorem hasFDerivAt_attention (Q : Fin N → Fin d → ℝ) (K : Fin M → Fin d → ℝ)
    (V : Fin M → Fin e → ℝ) :
    DifferentiableAt ℝ (fun x : (Fin N → Fin d → ℝ) × (Fin M → Fin d → ℝ) ×
        (Fin M → Fin e → ℝ) ↦ attention x.1 x.2.1 x.2.2) (Q, K, V) ∧
      (∀ dQ dK dV, fderiv ℝ (fun x : (Fin N → Fin d → ℝ) × (Fin M → Fin d → ℝ) ×
          (Fin M → Fin e → ℝ) ↦ attention x.1 x.2.1 x.2.2) (Q, K, V) (dQ, dK, dV) =
        attentionDeriv Q K V dQ dK dV) ∧
      ∀ dQ dK dV (dO : Fin N → Fin e → ℝ),
        (∑ i, ∑ c, attentionDeriv Q K V dQ dK dV i c * dO i c) =
          (∑ i, ∑ k, dQ i k * attentionBackQ Q K V dO i k) +
            (∑ j, ∑ k, dK j k * attentionBackK Q K V dO j k) +
            ∑ j, ∑ c, dV j c * attentionBackV Q K dO j c := by
  sorry

variable {D E : ℕ}

/-- 2.2: the weights of dot-product self-attention with bilinear form `A`:
`P_ij = softmax_j (x_iᵀ A x_j)` for the rows `x_i` of `X`. -/
def selfAttentionProbs (A : Matrix (Fin D) (Fin D) ℝ) (X : Fin N → Fin D → ℝ) (i : Fin N) :
    Fin N → ℝ :=
  softmax fun j ↦ ∑ a, ∑ b, X i a * A a b * X j b

/-- 2.2: dot-product self-attention `X ↦ P X B` with bilinear form `A` and value matrix `B`. -/
def selfAttention (A : Matrix (Fin D) (Fin D) ℝ) (B : Matrix (Fin D) (Fin E) ℝ)
    (X : Fin N → Fin D → ℝ) : Fin N → Fin E → ℝ :=
  fun i c ↦ ∑ j, selfAttentionProbs A X i j * ∑ a, X j a * B a c

/-- 2.2: the covariance matrix of the rows of `X` under the weights `P_i·`. -/
def attentionCovariance (A : Matrix (Fin D) (Fin D) ℝ) (X : Fin N → Fin D → ℝ) (i : Fin N) :
    Matrix (Fin D) (Fin D) ℝ :=
  fun a b ↦ (∑ j, selfAttentionProbs A X i j * X j a * X j b) -
    (∑ j, selfAttentionProbs A X i j * X j a) * ∑ j, selfAttentionProbs A X i j * X j b

/-- 2.2: self-attention with query, key and value weights is `selfAttention` with
`A = W_Q W_Kᵀ / √k` and `B = W_V`, and the derivative of `selfAttention A B` at `X` in the
direction `H` is, in row `i`, `Σ_j P_ij h_jᵀ B + h_iᵀ A Cov_i B +
Σ_j P_ij (x_iᵀ A h_j) (x_j − x̄_i)ᵀ B`, with `Cov_i` the covariance of the rows under `P_i·`. -/
theorem selfAttention_eq_and_fderiv {k : ℕ} (WQ WK : Matrix (Fin D) (Fin k) ℝ)
    (A : Matrix (Fin D) (Fin D) ℝ) (B : Matrix (Fin D) (Fin E) ℝ) :
    (∀ X : Fin N → Fin D → ℝ,
      attention (fun i b ↦ ∑ a, X i a * WQ a b) (fun j b ↦ ∑ a, X j a * WK a b)
          (fun j c ↦ ∑ a, X j a * B a c) =
        selfAttention ((Real.sqrt k)⁻¹ • (WQ * WKᵀ)) B X) ∧
      ∀ X H : Fin N → Fin D → ℝ, DifferentiableAt ℝ (selfAttention A B) X ∧
        fderiv ℝ (selfAttention A B) X H = fun i c ↦
          (∑ j, selfAttentionProbs A X i j * ∑ a, H j a * B a c) +
            (∑ a, ∑ b, ∑ a', H i a * A a b * attentionCovariance A X i b a' * B a' c) +
            ∑ j, selfAttentionProbs A X i j * (∑ a, ∑ b, X i a * A a b * H j b) *
              ∑ a', (X j a' - ∑ l, selfAttentionProbs A X i l * X l a') * B a' c := by
  sorry

/-- 2.3: dot-product self-attention on at least two tokens, with nonzero `A` and `B`, is not
Lipschitz. -/
theorem not_lipschitzWith_selfAttention (hN : 2 ≤ N) (A : Matrix (Fin D) (Fin D) ℝ)
    (B : Matrix (Fin D) (Fin E) ℝ) (hA : A ≠ 0) (hB : B ≠ 0) :
    ¬ ∃ K : ℝ≥0, LipschitzWith K (selfAttention (N := N) A B) := by
  sorry

/-- 2.4: for points `y_1, …, y_N` and a fixed index `i`, the softmax weights
`P_j ∝ exp (−‖y_j − y_i‖²)` satisfy `Σ_j P_j ‖y_j − y_i‖² ≤ c` whenever
`N − 1 ≤ c e^(c + 1)`. -/
theorem sum_softmax_mul_sq_le {m : ℕ} (y : Fin N → EuclideanSpace ℝ (Fin m)) (i : Fin N)
    {c : ℝ} (hc : (N : ℝ) - 1 ≤ c * Real.exp (c + 1)) :
    ∑ j, softmax (fun j ↦ -‖y j - y i‖ ^ 2) j * ‖y j - y i‖ ^ 2 ≤ c := by
  sorry

/-- 2.4: the bound is attained when `c e^(c + 1) = N − 1` and `m ≥ 1`. -/
theorem isGreatest_sum_softmax_mul_sq {m : ℕ} (hm : 1 ≤ m) (i : Fin N) {c : ℝ}
    (hc : c * Real.exp (c + 1) = (N : ℝ) - 1) :
    IsGreatest (Set.range fun y : Fin N → EuclideanSpace ℝ (Fin m) ↦
      ∑ j, softmax (fun j ↦ -‖y j - y i‖ ^ 2) j * ‖y j - y i‖ ^ 2) c := by
  sorry

variable {H m : ℕ}

/-- 2.5: the weights of L2 self-attention with tied query and key matrix `W`:
`P_ij = softmax_j (−‖(x_i − x_j)ᵀ W‖² / √m)`. -/
def l2AttentionProbs (W : Matrix (Fin D) (Fin m) ℝ) (X : Fin N → Fin D → ℝ) (i : Fin N) :
    Fin N → ℝ :=
  softmax fun j ↦ -(∑ k, (∑ a, (X i a - X j a) * W a k) ^ 2) / Real.sqrt m

/-- 2.5: one head of L2 self-attention, `X ↦ P X A` with `A = W Wᵀ / √m`. -/
def l2AttentionHead (W : Matrix (Fin D) (Fin m) ℝ) (X : Fin N → Fin D → ℝ) :
    Fin N → Fin D → ℝ :=
  fun i a ↦ ∑ j, l2AttentionProbs W X i j * ∑ b, X j b * ((∑ k, W b k * W a k) / Real.sqrt m)

/-- 2.5: multi-head L2 self-attention `X ↦ [f¹(X) W_V¹, …, f^H(X) W_V^H] W_O`. -/
def l2MultiHeadAttention (WQ WV : Fin H → Matrix (Fin D) (Fin m) ℝ)
    (WO : Matrix (Fin H × Fin m) (Fin E) ℝ) (X : Fin N → Fin D → ℝ) : Fin N → Fin E → ℝ :=
  fun i c ↦ ∑ hk : Fin H × Fin m, (∑ a, l2AttentionHead (WQ hk.1) X i a * WV hk.1 a hk.2) * WO hk c

/-- 2.5: the largest absolute row sum of a matrix, the operator norm for the sup norm. -/
def maxAbsRowSum {p q : Type*} [Fintype p] [Fintype q] (W : Matrix p q ℝ) : ℝ≥0 :=
  Finset.univ.sup fun i ↦ ∑ j, ‖W i j‖₊

/-- 2.5: multi-head L2 self-attention is Lipschitz for the sup norm, with constant
`(4c + 1/√m) ‖W_Oᵀ‖∞ max_h ‖W_Q^h‖∞ ‖W_Q^hᵀ‖∞ max_h ‖W_V^hᵀ‖∞` whenever
`N − 1 ≤ c e^(c + 1)`. -/
theorem lipschitzWith_l2MultiHeadAttention (WQ WV : Fin H → Matrix (Fin D) (Fin m) ℝ)
    (WO : Matrix (Fin H × Fin m) (Fin E) ℝ) {c : ℝ}
    (hc : (N : ℝ) - 1 ≤ c * Real.exp (c + 1)) :
    LipschitzWith
      (Real.toNNReal ((4 * c + 1 / Real.sqrt m) * (maxAbsRowSum WOᵀ : ℝ) *
        ((Finset.univ.sup fun h ↦ maxAbsRowSum (WQ h) * maxAbsRowSum (WQ h)ᵀ : ℝ≥0) : ℝ) *
        ((Finset.univ.sup fun h ↦ maxAbsRowSum (WV h)ᵀ : ℝ≥0) : ℝ)))
      (l2MultiHeadAttention (N := N) WQ WV WO) := by
  sorry

end Attention

end TauCetiRoadmap.SoftmaxCrossEntropyAndAttention
