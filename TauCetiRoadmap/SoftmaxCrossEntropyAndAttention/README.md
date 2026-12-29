# Roadmap: softmax, cross-entropy and attention

**Summary.** The softmax map sends a score vector `z` to the probability vector with
coordinates `exp(z_i) / Σ_j exp(z_j)`. It is the output layer of a classifier, through the
cross-entropy loss, and the weighting inside the attention layers of transformers. This roadmap
states the analysis of these three maps as theorems about Mathlib's derivatives and norms on
finite-dimensional real spaces: their Jacobians, the structure of those Jacobians, their
Lipschitz constants, and the extremal behaviour of the cross-entropy.

- *The softmax Jacobian.* At every `z` the derivative of softmax is the matrix `diag p − ppᵀ`
  with `p` the softmax of `z`; in dimension at least one its kernel is the line of constant
  vectors, its range is the hyperplane of vectors with coordinate sum zero, and its rank is one
  less than the dimension.
- *The constant 1/2.* The softmax map is 1/2-Lipschitz for the sup norm and for the Euclidean
  norm, and in dimension at least two no smaller constant works for either norm. For the sup
  norm the Jacobian reaches norm 1/2 at an explicit point. For the Euclidean norm it reaches 1/2
  only in dimension two, at the points with equal coordinates; in dimension at least three the
  Jacobian norm stays below 1/2 everywhere and 1/2 is approached only in the limit.
- *Cross-entropy.* For a label vector `y` the cross-entropy `−Σ y_i log softmax(z)_i` has
  gradient `(Σ_j y_j) softmax(z) − y` and is convex when `Σ_j y_j ≥ 0`. For a probability vector
  `y` its minimizers are exactly the scores with `softmax(z) = y`, so it has a minimizer if and
  only if every `y_i` is positive; for a one-hot label on at least two classes it has none.
- *Attention.* Scaled dot-product attention `softmax_row(QKᵀ/√d) V` has an explicit derivative
  in `(Q, K, V)`, and its transpose is given by the backward formulas used in training.
  Self-attention `X ↦ softmax_row(X A Xᵀ) X B` has a derivative whose diagonal blocks contain
  the covariance of the tokens under the attention weights; with at least two tokens and
  nonzero `A` and `B` it is not Lipschitz. Multi-head L2 self-attention with tied query and key
  weights is Lipschitz for the sup norm, with an explicit constant that grows like `log N` in the
  number `N` of tokens.

The roadmap builds on Mathlib's Fréchet derivative, mean value inequality and matrix rank, and
on its Kullback–Leibler function; it borders the roadmaps PolicyGradientMethods (the tabular
softmax policy), StandardDistributions (the multinomial covariance `n(diag p − ppᵀ)`) and
RobustnessCertificates (Lipschitz margins of networks without attention layers), and it treats
the softmax and cross-entropy layers that StatisticalLearningTheory lists among the topics needing
a roadmap of their own.
Layer 1 treats the softmax map and the cross-entropy; Layer 2 treats attention.

## Conventions

- Vectors are functions `ι → ℝ` on a finite type `ι`, with Mathlib's sup norm. The Euclidean
  softmax `softmaxL2` is the same map on `EuclideanSpace ℝ ι`, transported by `WithLp.toLp 2`
  and `WithLp.ofLp`. "Lipschitz" is Mathlib's `LipschitzWith` for the stated norm.
- Data matrices (queries, keys, values, token sequences) are functions `Fin N → Fin d → ℝ`, row
  `i` being token `i`, with the sup norm over all entries. Weight matrices are Mathlib `Matrix`
  values. A norm `‖W‖∞` of a weight matrix is its largest absolute row sum (`maxAbsRowSum`), the
  operator norm of `v ↦ Wv` for the sup norm. It equals Mathlib's `‖W‖₊` for the scoped instance
  `Matrix.linftyOpNormedAddCommGroup` (by `Matrix.linfty_opNNNorm_def`); the definition is kept
  so that no statement depends on a scoped instance, and Mathlib's lemmas for that norm apply
  through this equality.
- Derivatives are Mathlib's `HasFDerivAt` and `fderiv`. The Jacobian of a map on `ι → ℝ` is the
  matrix of its derivative in the coordinate basis; operator norms are those of Mathlib's
  continuous linear maps for the stated norms.
- `log` is `Real.log`, with `log 0 = 0`; `negMulLog t = −t log t`, so that the entropy of a
  probability vector `y` is `Σ_i negMulLog(y_i)` with the convention `0 log 0 = 0`.
- Scores are divided by `√d` with `d` the key dimension. For `d = 0` the sums defining the scores
  are empty, so the scores are `0` whatever the junk value of the division.
- The tabular softmax `softmax θ` of PolicyGradientMethods 3.1 is this softmax applied to each
  row: its value at `(s, a)` is `softmax (θ s) a`.

## Layer 1: the softmax map and cross-entropy

### 1.1 The softmax Jacobian

Define `softmax z i = exp(z i) / Σ_j exp(z j)` and `softmaxJacobian p = diag p − ppᵀ`
(`Matrix.diagonal p − Matrix.vecMulVec p p`). Prove (`hasFDerivAt_softmax`) that for every finite
type `ι` and every `z : ι → ℝ`,

    HasFDerivAt softmax (toContinuousLinearMap (toLin' (softmaxJacobian (softmax z)))) z,

that is, `∂ softmax(z)_i / ∂ z_j = p_i (δ_ij − p_j)` with `p = softmax z`. (Gao–Pavel,
Proposition 2, with `λ = 1`; Kim–Papamakarios–Mnih, Appendix A.)

*Route.* Coordinatewise: `z ↦ exp(z i)` and `z ↦ Σ_j exp(z j)` have derivatives
`exp(z i) e_iᵀ` and `Σ_j exp(z j) e_jᵀ` (Mathlib `HasFDerivAt.exp`, `HasFDerivAt.fun_sum`,
`hasFDerivAt_apply`); the denominator is positive when `ι` is nonempty, so the quotient rule
(`HasFDerivAt.mul` with `hasFDerivAt_inv`) gives the row `p_i e_iᵀ − p_i pᵀ`; assemble with
`hasFDerivAt_pi'`. For empty `ι` both sides are the zero map. Tau Ceti's
`TauCeti.Probability.hasFDerivAt_logisticNormalChart_coords` is this computation for the map
`z ↦ (e^{z_j} / (1 + Σ_k e^{z_k}))_j` on the coordinates other than a reference category, and
its proof runs the same way.
*Needs:* Mathlib only.

**Checks.**

- `z = 0` on `Fin 4`: `p = (1/4, 1/4, 1/4, 1/4)`; the diagonal entries are `3/16` and the
  off-diagonal entries `−1/16`.
- One coordinate: `softmax z = 1` for every `z`, and `diag p − ppᵀ = 1 − 1 = 0`.

### 1.2 Kernel, range and rank

Prove (`ker_range_rank_softmaxJacobian`) that for every `z`, with `J = diag p − ppᵀ` and
`p = softmax z`: the kernel of `J` is the span of the constant vector `1`; a vector `v` is in the
range of `J` exactly when `Σ_i v_i = 0`; and the rank of `J` is `card ι − 1` (natural
subtraction, so `0` for `card ι ≤ 1`). (The relation `J1 = 0`: Gao–Pavel, Proposition 2; the
quadratic form `vᵀJv = Σ_i p_i v_i² − (Σ_i p_i v_i)²` is a variance, zero exactly for constant
`v`: Kim–Papamakarios–Mnih, equation (7) and Appendix C, equation (13). Proved here.)

*Route.* `(Jv)_i = p_i (v_i − Σ_j p_j v_j)`. Since every `p_i > 0`, `Jv = 0` exactly when all
`v_i` equal `Σ_j p_j v_j`, that is when `v` is constant (for `card ι ≥ 1`; for empty `ι` both
sides are the zero space). Every `Jv` has coordinate sum `Σ_i p_i v_i − (Σ_i p_i)(Σ_j p_j v_j) =
0`. The rank is the dimension of the range (definition of `Matrix.rank`), which by rank–nullity
(Mathlib `LinearMap.finrank_range_add_finrank_ker`) is `card ι − 1` when `ι` is nonempty; the
hyperplane `Σ_i v_i = 0` has the same dimension and contains the range, so they are equal. For
empty `ι` everything is zero.
*Needs:* Mathlib only.

Positive semidefiniteness of `diag p − ppᵀ` is not restated: it is the covariance matrix of a
categorical trial, and Tau Ceti proves that the multinomial covariance matrix is
`n(diag p − ppᵀ)` and that covariance matrices are positive semidefinite (Scope).

**Checks.**

- `p = (1/6, 1/3, 1/2)` (the softmax of `(log 1, log 2, log 3)`): `J` has rows
  `(5/36, −1/18, −1/12)`, `(−1/18, 2/9, −1/6)`, `(−1/12, −1/6, 1/4)`, each row summing to `0`,
  and rank `2` (exact arithmetic).
- One coordinate: `J = 0`, the kernel is the whole line, which is the span of `1`, the range is
  `{0} = {v | v₀ = 0}`, and the rank is `0 = 1 − 1`.

### 1.3 The Lipschitz constant 1/2

Define `softmaxL2 x = toLp 2 (softmax (ofLp x))` on `EuclideanSpace ℝ ι`. Prove:

- (`norm_fderiv_softmax_le`) For every `x : ι → ℝ` the derivative of `softmax` has operator norm
  at most `1/2` for the sup norm; if `card ι ≥ 2`, then for every `i` it equals `1/2` at the point
  `Pi.single i (log(card ι − 1))`, whose `i`-th coordinate is `log(card ι − 1)` and whose other
  coordinates are `0`. For every `x` in `EuclideanSpace ℝ ι` the derivative of `softmaxL2` has
  operator norm at most `1/2`, with equality if and only if `card ι = 2` and the two coordinates
  of `x` are equal.
- (`lipschitzWith_softmax`) `softmax` is `1/2`-Lipschitz for the sup norm and `softmaxL2` is
  `1/2`-Lipschitz for the Euclidean norm; if `card ι ≥ 2`, then every `K` with which either map
  is `K`-Lipschitz satisfies `K ≥ 1/2`.

(Nair, Theorem 1 and Proposition 2, with `λ = 1`: the constant `1/2` for every `ℓ^p` norm,
attained by the Jacobian for `p = 1` and `p = ∞` at `(ln(n − 1), 0, …, 0)`, and for
`1 < p < ∞` attained only when `n = 2`. Gao–Pavel, Proposition 4, gives the constant `1` for the
Euclidean norm. The characterization of the equality case for the Euclidean norm is proved here.)

*Route, sup norm.* By 1.1, `(Jv)_i = p_i Σ_{j≠i} p_j (v_i − v_j)`, so
`|(Jv)_i| ≤ 2 p_i (1 − p_i) ‖v‖∞ ≤ ‖v‖∞ / 2` (Mathlib `ContinuousLinearMap.opNorm_le_bound`).
At `x = Pi.single i (log(n − 1))` with `n = card ι ≥ 2`, `p_i = 1/2` and `p_j = 1/(2(n − 1))`
for `j ≠ i`; the vector `v` with `v_i = 1` and `v_j = −1` otherwise has `‖v‖∞ = 1` and
`(Jv)_i = 1/2`.

*Route, Euclidean norm.* `J` is symmetric and `vᵀJv = Var_p(v) ≥ 0`, the variance of the
coordinates of `v` under `p`, so the operator norm of `J` is the largest value of `vᵀJv / ‖v‖²`.
With `M` and `m` the largest and smallest coordinates and `μ = Σ p_i v_i`, `Σ p_i (v_i − m)(M −
v_i) ≥ 0` gives `Var_p(v) ≤ (M − μ)(μ − m) ≤ (M − m)²/4`. If `v` is not constant, `M` and `m` are
values at two different coordinates, so `(M − m)² ≤ 2(M² + m²) ≤ 2‖v‖²`, and `Var_p(v) ≤ ‖v‖²/2`;
constant `v` gives `0`. Equality for a nonzero `v` forces `M = −m ≠ 0`, every other coordinate of
`v` to be `0`, `μ = 0`, and `p` to vanish where `v` is not `M` or `m`; since every `p_i > 0`, there
are no other coordinates, so `card ι = 2` and `p = (1/2, 1/2)`, which means the two coordinates of
`x` are equal. Conversely, for `card ι = 2` and equal coordinates, `J` has rows `(1/4, −1/4)` and
`(−1/4, 1/4)` and `J(1, −1) = (1/2)(1, −1)`. The derivative of `softmaxL2` is `J` conjugated by the
continuous linear equivalence `EuclideanSpace.equiv`.

*Route, global.* The bounds on the derivative give the Lipschitz constant `1/2` (Mathlib
`lipschitzWith_of_nnnorm_fderiv_le`). A `K`-Lipschitz map has derivative of norm at most `K`
everywhere (Mathlib `norm_fderiv_le_of_lipschitz`), so `K ≥ 1/2` from the attained value for the
sup norm, and for the Euclidean norm from the points `x_T` with `T` in two coordinates `a ≠ b` and
`0` elsewhere: with `v = e_a − e_b`, `vᵀJv / ‖v‖² = p_a = e^T / (2e^T + card ι − 2) → 1/2` as
`T → ∞`.
*Needs:* 1.1; Mathlib only.

**Checks.**

- `card ι = 1`: `softmax` is constant, hence `0`-Lipschitz; the lower bound needs `card ι ≥ 2`.
- `card ι = 3`, `p = (1/2, 1/4, 1/4)` (the point `(log 2, 0, 0)`): the absolute row sums of `J`
  are `1/2`, `3/8`, `3/8`, so the sup-norm operator norm is `1/2`; the matrix `I/2 − J` has
  positive leading minors, so the Euclidean operator norm is below `1/2` (exact arithmetic).
- `card ι = 2`, `x = (0, 0)`: `J(1, −1) = (1/2, −1/2)`; at `x = (0, 1)` the Euclidean norm of `J`
  is `2 p₀ p₁ = 2e/(1 + e)² < 1/2`.
- Gao–Pavel's constant `1` is not sharp: by this target the best constant is `1/2`.

### 1.4 Cross-entropy: gradient and convexity

Define the cross-entropy `crossEntropy y z = −Σ_i y_i log(softmax z i)` of scores `z` against a
label vector `y : ι → ℝ`. Prove (`hasFDerivAt_crossEntropy_convexOn`) that for every `y` and `z`
the cross-entropy is differentiable in `z` with gradient `(Σ_j y_j) softmax(z) − y`, and that
when `Σ_j y_j ≥ 0` it is a convex function of `z` on all of `ι → ℝ`; a label may have negative
coordinates. (Goodfellow–Bengio–Courville,
§6.2.2.3, equation (6.30): `log softmax(z)_i = z_i − log Σ_j exp(z_j)`; Gao–Pavel,
Proposition 1 and Lemma 4: the softmax is the gradient of `lse(z) = log Σ_j exp(z_j)`, which is
convex. Proved here for general `y`.)

*Route.* By (6.30), `crossEntropy y z = (Σ_j y_j) lse(z) − Σ_i y_i z_i` (for empty `ι` both sides
are `0`). The derivative of `lse` is `softmax` (Mathlib `HasFDerivAt.log` of the positive sum,
with the derivative of the sum from 1.1's route), which gives the gradient. `lse` is convex: for
`0 < t < 1`, Hölder's inequality with exponents `1/t` and `1/(1 − t)` (Mathlib
`Real.inner_le_Lp_mul_Lq`) applied to `e^{t a_i}` and `e^{(1 − t) b_i}` gives
`Σ_i e^{t a_i + (1 − t) b_i} ≤ (Σ_i e^{a_i})^t (Σ_i e^{b_i})^{1 − t}`; take logarithms. A
nonnegative multiple of a convex function minus a linear function is convex.
*Needs:* Mathlib only.

For every `y` the gradients at `z` and `w` differ by `(Σ_j y_j)(softmax z − softmax w)`, so by
1.3 the gradient is `|Σ_j y_j|/2`-Lipschitz for the sup and the Euclidean norm; for a
probability vector `y` the constant is `1/2`.

**Checks.**

- *`Σ_j y_j ≥ 0` is needed for convexity.* For `y = (−1, 0)` the cross-entropy is
  `z₀ − log(e^{z₀} + e^{z₁})`; at `(0, 0)`, `(2, 0)`, `(4, 0)` its values are `−log 2`,
  `2 − log(e² + 1) ≈ −0.127` and `4 − log(e⁴ + 1) ≈ −0.018`, and `−0.127 > (−0.693 − 0.018)/2`.
- A label with a negative coordinate and nonnegative sum, `y = (2, −1)`: the cross-entropy is
  `lse(z) − 2z₀ + z₁`, convex.
- One-hot `y = e_k`: the gradient is `softmax(z) − e_k`, the formula of the book (Scope).
- `y = (1, 1)` (not a probability vector): the gradient at `z = 0` is `2(1/2, 1/2) − (1, 1) = 0`.

### 1.5 Cross-entropy: minimizers

Prove (`isMinOn_crossEntropy_iff`) that for a probability vector `y` (`y ≥ 0`, `Σ_i y_i = 1`):

- a score vector `z` minimizes `crossEntropy y` over all of `ι → ℝ` if and only if
  `softmax z = y`;
- `crossEntropy y` has a minimizer if and only if every `y_i` is positive; in particular it has
  none for a one-hot label on at least two classes.

(Goodfellow–Bengio–Courville, §3.13, pp. 72–73: the cross-entropy is the entropy plus the
Kullback–Leibler divergence, equation (3.51), and the divergence of discrete distributions is
nonnegative and zero exactly for equal distributions; §6.2.1.1, p. 175: the cross-entropy cost of
models that cannot represent a probability of zero or one usually has no minimum. Nair,
Section 1: softmax values never lie on the boundary of the simplex. Proved here.)

*Route.* With `s = softmax z`, `crossEntropy y z = Σ_i negMulLog(y_i) + Σ_i y_i log(y_i / s_i)`:
for `y_i > 0`, `log(y_i / s_i) = log y_i − log s_i`, and terms with `y_i = 0` vanish on both
sides. With `klFun r = r log r + 1 − r` (Mathlib `InformationTheory.klFun`),
`Σ_i y_i log(y_i / s_i) = Σ_i s_i klFun(y_i / s_i)` because `Σ_i s_i (1 − y_i / s_i) = 1 − 1 = 0`;
each term is nonnegative and is zero exactly when `y_i = s_i` (`InformationTheory.klFun_nonneg`,
`InformationTheory.klFun_eq_zero_iff`). So `crossEntropy y z ≥ Σ_i negMulLog(y_i)`, with equality
exactly when `softmax z = y`. The value `Σ_i negMulLog(y_i)` is the infimum: let `k` be the number
of `i` with `y_i = 0` and take `z_i = log y_i` where `y_i > 0` and `z_i = −T` elsewhere; then
`Σ_j exp(z_j) = 1 + k e^{−T}` and `crossEntropy y z − Σ_i negMulLog(y_i) = log(1 + k e^{−T}) → 0`.
Hence `z` is a minimizer exactly when `softmax z = y`. Since every `softmax(z)_i > 0`, this is
impossible when some `y_i = 0`; when every `y_i > 0`, `z = (log y_i)_i` gives `softmax z = y`.
*Needs:* Mathlib only.

The identity of the route and the value of the infimum are not targets. The finite identity
(cross-entropy equals entropy plus divergence) and the lower bound by the entropy are
StatisticalLearningTheory 1.3 (its logarithmic-loss identity), applied with
`q = softmax z`; 1.5 adds the equality case and the non-attainment. In measure-theoretic form, on
a finite type with the uniform reference measure, they are the cases of Tau Ceti's
change-of-reference identity for exponentially tilted measures
(`TauCeti.klDiv_tilted_neg_add_ofReal_neg_log`) and of its
Donsker–Varadhan formula (`TauCeti.klDiv_eq_iSup_integral_sub_log_integral_exp`): `softmax z`
is the uniform probability measure tilted by `z − max_j z_j`, a nonpositive vector with the same
softmax (Scope).

**Checks.**

- One-hot `y = e_0` on three classes and `z = (T, 0, 0)`: the cross-entropy is
  `log(1 + 2e^{−T}) > 0`, tending to `0` as `T → ∞`; there is no minimizer.
- `y = (1/5, 3/10, 1/2)` and `z = (log y_i + 7)_i`: `softmax z = y`, so `z` is a minimizer, and
  the minimum is the entropy `−Σ y_i log y_i`.
- One class: `y = (1)`, `softmax z = (1)` and the cross-entropy is `0` for every `z`, so every `z`
  is a minimizer.
- No class: there is no probability vector, and the statement is empty.

### Examples

- The tabular softmax policy of PolicyGradientMethods 3.1 differentiates through 1.1 row by row:
  `∂π_θ(b | s)/∂θ(s, a) = π_θ(b | s)(δ_ab − π_θ(a | s))`.
- Logistic regression is the case `card ι = 2`: `softmax(z₀, z₁)₁` is the logistic function of
  `z₁ − z₀`, and by 1.3 it is `1/2`-Lipschitz in `(z₀, z₁)` for the sup norm.

### Dependencies

Mathlib only. The book credits and outside credits are in Scope.

## Layer 2: attention

### 2.1 The derivative of attention

Define the scores `attentionScores Q K i j = (Σ_k Q_ik K_jk) / √d` of queries
`Q : Fin N → Fin d → ℝ` against keys `K : Fin M → Fin d → ℝ`, the weights
`attentionProbs Q K i = softmax (attentionScores Q K i)`, and attention
`attention Q K V i c = Σ_j P_ij V_jc` with values `V : Fin M → Fin e → ℝ`. Define the forward
derivative `attentionDeriv Q K V dQ dK dV = P dV + (P ⊙ (dS − rowsum(P ⊙ dS) 1ᵀ)) V` with
`dS = attentionScores dQ K + attentionScores Q dK`, and the backward maps

- `attentionBackScores = P ⊙ (dO Vᵀ − rowsum(P ⊙ dO Vᵀ) 1ᵀ)`,
- `attentionBackQ = attentionBackScores · K / √d`, `attentionBackK = attentionBackScoresᵀ Q / √d`,
- `attentionBackV = Pᵀ dO`.

Prove (`hasFDerivAt_attention`) that `(Q, K, V) ↦ attention Q K V` is differentiable at every
point, that its derivative in the direction `(dQ, dK, dV)` is `attentionDeriv Q K V dQ dK dV`,
and that for every output cotangent `dO : Fin N → Fin e → ℝ`

    Σ_{i,c} attentionDeriv(dQ, dK, dV)_ic dO_ic
      = Σ dQ ⊙ attentionBackQ + Σ dK ⊙ attentionBackK + Σ dV ⊙ attentionBackV,

so the backward maps are the transpose of the derivative. (Vaswani et al., §3.2.1, equation (1),
for the map; the derivative is 1.1 and the chain rule. Proved here.)

*Route.* The scores are bilinear in `(Q, K)` (Mathlib `IsBoundedBilinearMap.hasFDerivAt`), each
row of weights is the softmax of a row of scores (1.1 and the chain rule `HasFDerivAt.comp`), and
`(P, V) ↦ PV` is bilinear; the product rule gives `P dV + dP V` with
`dP_ij = P_ij (dS_ij − Σ_l P_il dS_il)`. The transpose identity is a rearrangement of finite
sums (`Finset.sum_comm`, `Finset.mul_sum`): `Σ_{i,c} (P dV)_ic dO_ic = Σ_{j,c} dV_jc (Pᵀ dO)_jc`,
and `Σ_{i,c} (dP V)_ic dO_ic = Σ_{i,j} dS_ij (attentionBackScores)_ij`, which splits into the
`dQ` and `dK` parts. Compositions of layers then follow from the chain rule; generic
reverse-mode differentiation is not treated here (Scope).
*Needs:* 1.1.

**Checks.**

- `M = 1`: the weights are `1`, attention is `V` repeated in every row, `attentionDeriv` is `dV`
  repeated, and `attentionBackQ = attentionBackK = 0`.
- `d = 0`: the scores are `0`, the weights are uniform, and attention is the mean of the value
  rows; `attentionBackQ` and `attentionBackK` are empty.

### 2.2 Self-attention and the covariance form of its Jacobian

For a bilinear form `A : Matrix (Fin D) (Fin D) ℝ` and a value matrix
`B : Matrix (Fin D) (Fin E) ℝ`, define the weights
`selfAttentionProbs A X i = softmax (j ↦ x_iᵀ A x_j)` of the rows `x_i` of
`X : Fin N → Fin D → ℝ`, self-attention `selfAttention A B X i = Σ_j P_ij x_jᵀ B`, and the
covariance `attentionCovariance A X i = Σ_j P_ij x_j x_jᵀ − x̄_i x̄_iᵀ` with
`x̄_i = Σ_j P_ij x_j`. Prove (`selfAttention_eq_and_fderiv`):

- for weight matrices `W_Q, W_K : Matrix (Fin D) (Fin k) ℝ`,
  `attention (X W_Q) (X W_K) (X B) = selfAttention ((√k)⁻¹ • W_Q W_Kᵀ) B X`;
- `selfAttention A B` is differentiable at every `X`, and its derivative in the direction `H`
  (rows `h_i`) is, in row `i`,

      Σ_j P_ij h_jᵀ B + h_iᵀ A Cov_i B + Σ_j P_ij (x_iᵀ A h_j) (x_j − x̄_i)ᵀ B,

  with `Cov_i = attentionCovariance A X i`.

(Kim–Papamakarios–Mnih, Appendix C, equations (12) and (13), where the softmax argument is
`x_jᵀ A x_i`, so their `A` is the transpose of the `A` here, and the values are `X`. Proved here
for value matrices `B`.)

*Route.* The first clause: `(x_iᵀ W_Q)(x_jᵀ W_K)ᵀ / √k = x_iᵀ ((√k)⁻¹ W_Q W_Kᵀ) x_j`,
including `k = 0`, where both sides are `0`. The second: the derivative of the score
`x_iᵀ A x_j` in the direction `H` is `h_iᵀ A x_j + x_iᵀ A h_j`; by 1.1 the derivative of row `i`
of the output is `Σ_j P_ij h_jᵀ B + Σ_j P_ij (δs_ij)(x_j − x̄_i)ᵀ B` (using `Σ_j P_ij = 1`), and
`Σ_j P_ij x_j (x_j − x̄_i)ᵀ = Cov_i` turns the `h_i` part into `h_iᵀ A Cov_i B`.
*Needs:* 1.1.

**Checks.**

- `N = 1`: `P = 1`, `Cov = 0`, the third term vanishes, and the derivative is `H B`.
- `Cov_i` is the covariance matrix of the rows of `X` under the probability vector `P_i·`; for
  `D = 1` it is the variance `Σ_j P_ij x_j² − x̄_i²`.

### 2.3 Dot-product self-attention is not Lipschitz

Prove (`not_lipschitzWith_selfAttention`) that if `N ≥ 2`, `A ≠ 0` and `B ≠ 0`, then
`selfAttention A B` is not `K`-Lipschitz for any `K`, for the sup norm and hence for every norm,
all norms on `Fin N → Fin D → ℝ` being equivalent. By 2.2 this covers scaled dot-product
self-attention `X ↦ attention (X W_Q) (X W_K) (X W_V)` whenever `W_Q W_Kᵀ ≠ 0` and `W_V ≠ 0`.
(Kim–Papamakarios–Mnih, Theorem 3.1 and Appendix C, for multi-head attention under the standing
assumption that `W_Q`, `W_K`, `W_V`, `W_O` are nonzero; their argument uses that the matrix
playing the role of `A` is nonzero, which nonzero `W_Q` and `W_K` do not guarantee once
`D ≥ 1` and `k ≥ 2` (Check). The hypotheses `A ≠ 0`, `B ≠ 0` and `N ≥ 2` make this explicit;
the route is our own.)

*Route.* The kernels of `A` and of `Bᵀ` are proper subspaces of `ℝ^D`, so some `u` lies in
neither: take `u₁` with `Au₁ ≠ 0` and `u₂` with `Bᵀu₂ ≠ 0`; if neither works alone, `u₁ + u₂`
does. Let `X_r` have rows `x_0 = 0`, `x_1 = r u` and `x_j = 0` for `j ≥ 2`, and let `H` have
row `0` equal to `Au` and the other rows `0`. At `X_r` the weights of row `0` are uniform, since
every score `x_0ᵀ A x_j` is `0`, and `Cov_0 = r² (N − 1)/N² u uᵀ`; by 2.2 row `0` of the
derivative in the direction `H` is `(1/N)(Au)ᵀB + r² (N − 1)/N² ‖Au‖² uᵀB`, whose sup norm
grows like `r²`, while `‖H‖` does not depend on `r`. A `K`-Lipschitz map has derivative of norm
at most `K` everywhere (Mathlib `norm_fderiv_le_of_lipschitz`).
*Needs:* 2.2.

**Checks.**

- *`N ≥ 2` is needed.* For `N = 1`, `selfAttention A B X = x_1ᵀ B`, which is linear.
- *`W_Q W_Kᵀ ≠ 0`, not `W_Q ≠ 0` and `W_K ≠ 0`.* With `D = 1`, `k = 2`, `W_Q = (1, 0)` and
  `W_K = (0, 1)`, the product `W_Q W_Kᵀ` is `0`: the weights are uniform and dot-product
  self-attention is the linear map sending every row to the mean of `x_j W_V`, which is
  Lipschitz. In the same way a multi-head map whose output projection annihilates the values
  (`W_V W_O = 0` with both nonzero) is the zero map.

### 2.4 The Gaussian-weight variance bound

Prove (`sum_softmax_mul_sq_le`, `isGreatest_sum_softmax_mul_sq`) that for points
`y_1, …, y_N` in `EuclideanSpace ℝ (Fin m)`, an index `i` and the weights
`P_j = softmax_j(−‖y_j − y_i‖²)`,

    Σ_j P_j ‖y_j − y_i‖² ≤ c   whenever   N − 1 ≤ c e^{c + 1},

and that for `m ≥ 1` and `c e^{c + 1} = N − 1` the value `c` is the largest value of the
left side over all choices of the points. So the best bound is `φ⁻¹(N − 1)` with
`φ(c) = c e^{c + 1}`, which is at most `log N`. (Kim–Papamakarios–Mnih, Lemma F.2.
Proved here, by a different route.)

*Route.* With `z_j = ‖y_j − y_i‖²` and `z_i = 0`, the claim is
`Σ_{j≠i} (z_j − c) e^{−z_j} ≤ c`. For every real `u`, `u ≤ e^{u − 1}` (Mathlib
`Real.add_one_le_exp`), so `(t − c) e^{−t} = e^{−1−c} (t − c) e^{−(t − c − 1)} ≤ e^{−1−c}`; the
sum is at most `(N − 1) e^{−1−c} ≤ c`. Equality: put `y_i = 0` and every other `y_j` at distance
`√(1 + c)` from it; then the left side is `(N − 1)(1 + c) e^{−1−c} / (1 + (N − 1) e^{−1−c})`,
which is `c` when `(N − 1) e^{−1−c} = c`. Since `i` exists, `N ≥ 1`, and the hypothesis forces
`c ≥ 0`.
*Needs:* Mathlib only.

**Checks.**

- `N = 1`: the sum is `0` and `c = 0`.
- `N = 2`: `φ⁻¹(1) ≈ 0.27846`, attained at distance `√(1.27846)`.
- *`m ≥ 1` is needed for attainment.* For `m = 0` all points coincide and the sum is `0`,
  below `φ⁻¹(N − 1) > 0` for `N ≥ 2`.

### 2.5 L2 self-attention is Lipschitz

For a tied query-key matrix `W : Matrix (Fin D) (Fin m) ℝ` define the L2 weights
`l2AttentionProbs W X i = softmax (j ↦ −‖(x_i − x_j)ᵀ W‖² / √m)`, the head
`l2AttentionHead W X = P X A` with `A = W Wᵀ / √m`, and for `H` heads with matrices `W_Q^h`,
`W_V^h : Matrix (Fin D) (Fin m) ℝ` and an output matrix `W_O : Matrix (Fin H × Fin m) (Fin E) ℝ`
the map `l2MultiHeadAttention X = [f¹(X) W_V¹, …, f^H(X) W_V^H] W_O`, with `f^h` the head of
`W_Q^h`. Prove (`lipschitzWith_l2MultiHeadAttention`) that whenever `N − 1 ≤ c e^{c + 1}`,
`l2MultiHeadAttention` is Lipschitz for the sup norm with constant (for `N ≥ 1` the hypothesis
says `c ≥ φ⁻¹(N − 1)`, with `φ` as in 2.4)

    (4c + 1/√m) ‖W_Oᵀ‖∞ · max_h ‖W_Q^h‖∞ ‖W_Q^hᵀ‖∞ · max_h ‖W_V^hᵀ‖∞.

With `c = φ⁻¹(N − 1)` this is Kim–Papamakarios–Mnih's bound on `Lip_∞`, which grows like
`log N − log log N`. (Kim–Papamakarios–Mnih, Theorem 3.2 and Appendix F.2.1, stated there for
`m = D/H` and `E = D`; the proof uses neither equality.)

*Route.* (Appendix F.2.) By 1.1 and the chain rule, with `Y = X W / m^{1/4}` (rows `y_j`, so
that the weights are `softmax_j(−‖y_j − y_i‖²)`), the derivative of the head is block-wise
`J_ii = 2 A Xᵀ P^{(i)} X A + P_ii A` and
`J_ij = 2 P_ij A (x_j − x̄_i)(x_i − x_j)ᵀ A + P_ij A` for `j ≠ i` (equations (25) and (26)),
where `Xᵀ P^{(i)} X` is the covariance of 2.2 for the weights of row `i`. The sup-norm operator
norm of a block row is at most `Σ_j ‖J_ij‖∞`. With `√A = W / m^{1/4}`,
`A Xᵀ P^{(i)} X A = √A Cov(Y) √Aᵀ`, and `‖Cov(Y)‖∞ ≤ √m Tr Cov(Y) ≤ √m c` by
`|Cov_lk| ≤ σ_l σ_k`, Cauchy–Schwarz over the `m` coordinates, `Tr Cov(Y) ≤ Σ_j P_ij ‖y_j − y_i‖²`
(a variance is at most the second moment about any point) and 2.4 (Lemma F.3);
`Σ_j P_ij ‖(y_j − ȳ)(y_i − y_j)ᵀ‖∞ ≤ √m c` by `‖uvᵀ‖∞ = ‖u‖∞ ‖v‖₁`, Cauchy–Schwarz and 2.4
twice (Lemma F.4); and `Σ_j P_ij ‖A‖∞ = ‖A‖∞ ≤ ‖W‖∞ ‖Wᵀ‖∞ / √m`. Together the head has
derivative of sup-norm operator norm at most `(4c + 1/√m) ‖W‖∞ ‖Wᵀ‖∞` (inequality (33)).
Concatenation takes the maximum over heads, and right multiplication by `W_V^h` and `W_O` costs
`‖W_V^hᵀ‖∞` and `‖W_Oᵀ‖∞`. The mean value inequality (Mathlib
`lipschitzWith_of_nnnorm_fderiv_le`) turns the derivative bound into the Lipschitz bound. For
`N = 0` the domain is a single point; for `m = 0` or `H = 0` the map is `0`.
*Needs:* 1.1, 2.2, 2.4.

**Checks.**

- `N = 1`: the weights are `1`, so the map is linear in the single row `x_1`, and the bound
  with `c = 0` is
  `(1/√m) ‖W_Oᵀ‖∞ max_h ‖W_Q^h‖∞ ‖W_Q^hᵀ‖∞ max_h ‖W_V^hᵀ‖∞`; for `D = E = H = m = 1` and
  `W_Q = W_V = W_O = (1)` the map is `x ↦ x` and the bound is `1`, attained.
- *Tying matters.* Kim–Papamakarios–Mnih, Lemma F.1, show that with separate query and key
  matrices, `W_K ≠ W_Q` and `W_K` of full column rank, the map `X ↦ PX` with the L2 weights
  `P_ij ∝ exp(−‖x_iᵀW_Q − x_jᵀW_K‖² / √m)` has unbounded Jacobian, so it is not Lipschitz; this
  roadmap defines only the tied map.

### Examples

- By 2.3 and 2.5, replacing dot products by squared distances with tied weights turns a
  non-Lipschitz layer into a Lipschitz one; a residual block `x ↦ x + g(x)` with `g` of
  Lipschitz constant below `1` is invertible, which is the use Kim–Papamakarios–Mnih make of 2.5.

### Dependencies

Layer 1 (1.1). Mathlib only otherwise.

## Scope and ownership

StatisticalLearningTheory's list *Beyond this roadmap* names "softmax and cross-entropy layers"
among the deep-learning topics that need a roadmap of their own; this roadmap treats them.
Nothing on softmax, cross-entropy or attention is in the pinned Mathlib. Its neighbours, item by
item:

- PolicyGradientMethods 3.1 defines the tabular softmax policy (row-wise softmax, Conventions) and
  differentiates the value through it; its route uses the entrywise derivative that 1.1 states
  for vectors. It does not treat attention or cross-entropy.
- GaussianComparisonInequalities uses the second derivative `β(diag p − ppᵀ)` of the soft-max
  `β⁻¹ log Σ e^{β x_i}` as a route step.
- Tau Ceti proves the Jacobian `diag p − ppᵀ` and its determinant for the logistic chart in
  coordinates other than a reference category
  (`TauCeti.Probability.hasFDerivAt_logisticNormalChart_coords`,
  `TauCeti.Probability.det_fderiv_logisticNormalChart_coords`); 1.1 is the Jacobian of the full
  map on all coordinates, whose determinant is `0` for nonempty `ι` by 1.2.
- StandardDistributions records the covariance `n(diag p − ppᵀ)` of the multinomial law, which
  Tau Ceti proves (`TauCeti.Probability.covMatrix_map_multinomialToEuclidean_multinomialMeasure`)
  together with the positive semidefiniteness of covariance matrices
  (`TauCeti.posSemidef_covMatrix`); positive semidefiniteness of the softmax Jacobian is that
  fact and is not restated.
- Tau Ceti owns the log-sum-exp shift identity and the bounds `max ≤ log Σ e^{z_i} ≤ max + log n`
  (`TauCeti/Analysis/SpecialFunctions/Log/SumExp/Basic.lean`), the Donsker–Varadhan (Gibbs
  variational) formula for the Kullback–Leibler divergence
  (`TauCeti.klDiv_eq_iSup_integral_sub_log_integral_exp`) and the change of reference to a tilted
  measure (`TauCeti.klDiv_tilted_neg_add_ofReal_neg_log`). On a finite type with the uniform
  reference these give the cross-entropy as entropy plus divergence and its infimum over the
  scores. The finite identity itself, with the lower bound by the entropy, is owned by
  StatisticalLearningTheory 1.3 (its logarithmic-loss identity). Neither is a target
  here; 1.5 states only which scores minimize the cross-entropy. Temperature
  limits of softmax are not treated.
- DiscriminantAnalysisAndLogisticRegression, Layer 3, owns the two-class logistic
  log-likelihood as a function of the parameters (its concavity, score equations and the
  existence of a maximizer) and puts more than two classes out of its scope; 1.4 and 1.5 are
  statements in the scores, for any number of classes.
- RobustnessCertificates excludes attention layers; 2.3 and 2.5 give the Lipschitz facts that a
  certificate for attention would need, and no certificate is stated here.
- FirstOrderOptimization owns gradient methods and their rates for functions with Lipschitz
  gradient; none of them is restated.
- HopfieldNetworks treats the modern Hopfield energy, whose update is a softmax-weighted mean of
  patterns, and puts attention layers out of its scope; ReinforcementLearningConvergence uses
  bounds on the first two derivatives of softmax policy rows along a line;
  EquivariantLayersAndConvolutionalNetworks treats permutation-equivariant linear layers and
  functions of sets, not attention. Attention commutes with permuting the
  queries, and self-attention with permuting the tokens; these are short calculations and are
  not targets here.
- Generic reverse-mode differentiation of programs and its cost are the subject of
  NewtonTypeMethodsAndAlgorithmicDifferentiation (Layers 7–8); 2.1 is a closed-form derivative of
  one layer, not an instance of it.
- StructuredBlockOperators plans, in its Layer 5, row-wise softmax on finite matrices with a
  stability bound under bounded logits, and segment-uniform attention as an instance of its
  block application. This roadmap owns the softmax map, its Jacobian and its Lipschitz constants
  (1.1–1.3; 1.3 gives the global constant `1/2` with no bound on the logits). Block-constant
  structure under row-wise softmax, operation counts and certified approximate attention are
  StructuredBlockOperators', which can take its stability bound from 1.3.

Not treated here: the Euclidean Lipschitz bound of Kim–Papamakarios–Mnih for L2 self-attention
(Theorem 3.2, second part), masking, layer normalization, positional encodings, the multi-head
dot-product Jacobian, temperature limits of softmax, sparse alternatives to softmax, and every
algorithm, program and running time.

**The book.** The base layer of this roadmap, the softmax Jacobian, the cross-entropy gradient
for a one-hot label and the backward maps of attention, is proved, with no `sorry`, in the
Lean 4 project *Verified Deep Learning with Lean 4*
([brettkoonce/lean4-mlir](https://github.com/brettkoonce/lean4-mlir), BSD-3-Clause, commit
855ff2a5), on its own vector type over Mathlib's `fderiv`. Its softmax bounds are local
perturbation bounds (`LeanMlir/Proofs/Float/FloatBridge.lean`,
`Proofs.FloatModel.softmax_perturb`: logits moving by at most `δ` move each softmax output by at
most `e^{2δ} − 1`); it proves no rank, kernel, global Lipschitz constant or extremal statement
about these maps. Credits, by target:

- 1.1: `LeanMlir/Proofs/Architectures/Softmax.lean`, `pdiv_softmax`: the Jacobian entries of
  softmax on `c` classes.
- 1.4: `LeanMlir/Proofs/Architectures/Softmax.lean`, `softmaxCE_grad`: the cross-entropy
  gradient `softmax − onehot` for one class label.
- 2.1: `LeanMlir/Proofs/Architectures/Attention.lean`, `sdpaBackQ_correct`, `sdpaBackK_correct`,
  `sdpaBackV_correct`: the backward maps of attention with `n × d` queries, keys and values.

**Prior formalization.** Other public Lean developments prove special cases of Layer 1 and
facts outside the targets. Each line gives repository, commit, file, declaration and what it
proves.

- [facebookresearch/atlas-lean](https://github.com/facebookresearch/atlas-lean) f99a5a5dc,
  `CSLibExt/MachineLearning/Discriminative/LogisticRegression.lean`, `hasFDerivAt_crossEntropy`
  and `convexOn_crossEntropy`: gradient and convexity of the cross-entropy for one class label
  (1.4 for one-hot `y`).
- atlas-lean f99a5a5dc, `MathlibExt/Analysis/SpecialFunctions/LogSumExp.lean`,
  `Real.hasFDerivAt_logSumExp` and `Real.convexOn_logSumExp`: the gradient and the convexity of
  log-sum-exp (steps of 1.4).
- atlas-lean f99a5a5dc, `CSLibExt/MachineLearning/Attention/Basic.lean`, `attn_perm` and
  `attn_mem_convexHull`: permutation equivariance of single-head self-attention and the
  membership of its rows in the convex hull of the value rows (not targets here).
- [math-proof/lemma](https://github.com/math-proof/lemma) eb705e14d,
  `Lemma/Matrix/Grad_Softmax/eq/SMulSoftmax_Sub_Mul/of/DifferentiableAt.lean`, its declaration
  `main` (the repository names results by file path): the gradient of `softmax ∘ F` for
  differentiable `F` on `EuclideanSpace` (1.1 composed with `F`).
- [or4nge19/SpinGlass](https://github.com/or4nge19/SpinGlass) dc1d382,
  `Common/Mathlib/Analysis/SpecialFunctions/LogSumExp.lean`, `Real.fderiv_softmax_apply`: the
  derivative of softmax on `EuclideanSpace` in directional form (1.1); in the same file,
  `Real.hasFDerivAt_logSumExp`: the gradient of log-sum-exp (a step of 1.4), and
  `Real.norm_fderiv_fderiv_logSumExp_le`: the bound `2` on the operator norm of its Hessian, the
  softmax Jacobian, for the Euclidean norm (1.3 gives `1/2`).
- or4nge19/SpinGlass dc1d382, `Common/Mathlib/Analysis/SpecialFunctions/LogSumExpConvex.lean`,
  `Real.convexOn_log_sum_exp`: the convexity of log-sum-exp on `α → ℝ` (a step of 1.4).

- [cslib-community/cslib-frontier](https://github.com/cslib-community/cslib-frontier) 2fa0fb67,
  `CslibFrontier/GameTheory/PredictionMarket/LMSR.lean`,
  `Cslib.GameTheory.PredictionMarket.hasFDerivAt_lmsrCost` and
  `Cslib.GameTheory.PredictionMarket.convexOn_lmsrCost`: the gradient and the convexity of the
  scaled log-sum-exp `b log Σ e^{q_i / b}` of a prediction market (steps of 1.4), and
  `Cslib.GameTheory.PredictionMarket.lmsrCost_bregmanDivergence_eq`: its Bregman divergence as a
  log-score gap between two softmax vectors.

None of them states 1.2, the constant of 1.3, 1.5 or Layer 2 beyond the facts listed.

## Exact supplier contracts

### From Mathlib

- Derivatives: `HasFDerivAt`, `fderiv`, `HasFDerivAt.exp`, `HasFDerivAt.fun_sum`,
  `HasFDerivAt.mul`, `HasFDerivAt.log`, `hasFDerivAt_inv`, `hasFDerivAt_apply`,
  `hasFDerivAt_pi'`, `HasFDerivAt.comp`, `IsBoundedBilinearMap.hasFDerivAt`.
- Norms and Lipschitz maps: `ContinuousLinearMap.opNorm_le_bound`, `norm_fderiv_le_of_lipschitz`
  (`LipschitzWith C f → ‖fderiv 𝕜 f x₀‖ ≤ C`), `lipschitzWith_of_nnnorm_fderiv_le`
  (`Differentiable 𝕜 f` and `‖fderiv 𝕜 f x‖₊ ≤ C` for all `x` give `LipschitzWith C f`),
  `EuclideanSpace.equiv`, `WithLp.toLp`, `WithLp.ofLp`.
- Matrix norm: `Matrix.linftyOpNormedAddCommGroup` with `Matrix.linfty_opNNNorm_def`
  (`‖A‖₊ = Finset.univ.sup fun i ↦ ∑ j, ‖A i j‖₊`, `Mathlib/Analysis/Matrix/Normed.lean`), the
  norm that `maxAbsRowSum` equals.
- Linear algebra: `Matrix.diagonal`, `Matrix.vecMulVec`, `Matrix.toLin'`, `Matrix.rank`,
  `LinearMap.toContinuousLinearMap`, `LinearMap.finrank_range_add_finrank_ker`.
- Inequalities and functions: `Real.add_one_le_exp`, `Real.inner_le_Lp_mul_Lq` (Hölder for
  finite sums, Hölder-conjugate exponents), `Real.negMulLog`, `InformationTheory.klFun`,
  `InformationTheory.klFun_nonneg` (`0 ≤ x`), `InformationTheory.klFun_eq_zero_iff`
  (`0 ≤ x`: `klFun x = 0 ↔ x = 1`).

### From Tau Ceti

Nothing is used in a route; the declarations named in Scope are cited as boundaries.

## References

- B. Gao and L. Pavel, *On the properties of the softmax function with application in game
  theory and reinforcement learning*, arXiv:1704.00805v4 (2018): Proposition 1 (softmax is the
  gradient of log-sum-exp), Proposition 2 (its Jacobian `λ(diag σ − σσᵀ)`, `J1 = 0`), Lemma 4
  (convexity of log-sum-exp), Proposition 4 (Lipschitz constant `λ`).
- P. Nair, *Softmax is 1/2-Lipschitz: a tight bound across all ℓp norms*, arXiv:2510.23012v1
  (2025): Section 1 (softmax values lie in the open simplex), Lemma 2, Theorem 1, Proposition 2.
- H. Kim, G. Papamakarios and A. Mnih, *The Lipschitz constant of self-attention*, ICML 2021,
  arXiv:2006.04710v2: equation (7), Theorem 3.1, Theorem 3.2; Appendix A, Appendix C (equations
  (12), (13)), Appendix F (Lemmas F.1–F.4, equations (25), (26), inequality (33)).
- I. Goodfellow, Y. Bengio and A. Courville, *Deep Learning*, MIT Press, 2016, online edition at
  deeplearningbook.org: §3.13, equations (3.50) and (3.51), pp. 72–73; §6.2.1.1, p. 175;
  §6.2.2.3, equations (6.29) and (6.30), p. 181.
- A. Vaswani, N. Shazeer, N. Parmar, J. Uszkoreit, L. Jones, A. N. Gomez, Ł. Kaiser and
  I. Polosukhin, *Attention is all you need*, NeurIPS 2017, arXiv:1706.03762v7: §3.2.1,
  equation (1).
