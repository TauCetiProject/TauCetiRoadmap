<!--tauceti-status:v1 {"roadmap":"SoftmaxCrossEntropyAndAttention","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"}],"readme_sha":"bc14a49435d10968b8040bb368ea275b9de31d87800841b9d087dafff821ce48","roadmap":"SoftmaxCrossEntropyAndAttention","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: SoftmaxCrossEntropyAndAttention

This file documents the status of the SoftmaxCrossEntropyAndAttention roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every numbered target of both layers is proved. Layer 1 covers the softmax Jacobian, the sharp Lipschitz constant 1/2, and the cross-entropy's gradient, convexity and minimizers. Layer 2 runs from the derivative of attention up to the Lipschitz bound for L2 multi-head self-attention, and now also contains an exact Lipschitz criterion for dot-product attention and a sharp, explicit form of the L2 constant. Several README targets are bundled statements. They hold as several separate theorems rather than one.

### Named results

- **The Lipschitz constant of L2 self-attention** — multi-head L2 self-attention with tied query and key weights is Lipschitz for the sup norm (Kim–Papamakarios–Mnih, Theorem 3.2; [`TauCeti.lipschitzWith_l2MultiHeadAttention`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/L2Attention.html#TauCeti.lipschitzWith_l2MultiHeadAttention)). With the sharp choice of parameter, [its constant](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/L2Attention.html#TauCeti.tendsto_l2MultiHeadAttentionBound_sub) is `4A(log N − log log N) + (1/√m − 4)A + o(1)` in the number of tokens `N`.
- **When dot-product self-attention is Lipschitz** — with score form `A` and value matrix `B`, a global Lipschitz constant exists for any norms exactly when there is at most one token, `A = 0` or `B = 0` ([`TauCeti.exists_lipschitzWith_selfAttention_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/SelfAttention.html#TauCeti.exists_lipschitzWith_selfAttention_iff)). With weight matrices, two or more tokens and `W_V ≠ 0`, the condition is `W_Q W_Kᵀ = 0` ([`TauCeti.exists_lipschitzWith_attention_vecMul_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/SelfAttention.html#TauCeti.exists_lipschitzWith_attention_vecMul_iff)).
- **Softmax is 1/2-Lipschitz, sharply** — this holds for the sup norm ([`TauCeti.lipschitzWith_softmax`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Lipschitz.html#TauCeti.lipschitzWith_softmax)) and for the Euclidean norm, and in dimension at least two no smaller constant works. The Euclidean Jacobian reaches 1/2 only in dimension two, at equal coordinates ([`TauCeti.norm_fderiv_softmaxL2_eq_inv_two_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Lipschitz.html#TauCeti.norm_fderiv_softmaxL2_eq_inv_two_iff)).
- **Minimizers of the cross-entropy** — against a probability vector `y`, the scores minimizing the cross-entropy are exactly those with `softmax z = y`, so a minimizer exists only when every `yᵢ > 0` ([`TauCeti.isMinOn_crossEntropy_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/CrossEntropy.html#TauCeti.isMinOn_crossEntropy_iff)).
- **The derivative of attention and its transpose** — scaled dot-product attention is differentiable in `(Q, K, V)` with an explicit derivative, and the backward maps used in training are its transpose ([`TauCeti.sum_attentionDeriv_dotProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Attention.html#TauCeti.sum_attentionDeriv_dotProduct)).

### Notable definitions and infrastructure

- **The sharp Gaussian bound** ([`TauCeti.gaussianWeightBound`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/GaussianWeights.html#TauCeti.gaussianWeightBound)) is the root of `N − 1 = c e^{c+1}`, the least admissible parameter in the second-moment bound. It is shown to be `log N − log log N − 1 + o(1)`, and this turns the L2 attention bound from a family of constants into one explicit function of the token count.
- **The attention covariance** ([`TauCeti.attentionCovariance`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/SelfAttention.html#TauCeti.attentionCovariance)) is the covariance of the tokens under one row of attention weights, and it is positive semidefinite. It puts the derivative of self-attention in covariance form, and the Lipschitz criterion and the L2 bound both go through that form.
- **The cross-entropy** ([`TauCeti.crossEntropy`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/CrossEntropy.html#TauCeti.crossEntropy)) is defined for any real label vector. Its gradient `(Σ yⱼ) softmax z − y` is `|Σ yⱼ|/2`-Lipschitz. It is convex when the label's total mass is nonnegative and, with two or more classes, not convex when it is negative.

### Roadmap coverage

Layer 1 is done. That covers the Jacobian with its kernel, range and rank (1.1–1.2), the constant 1/2 with attainment and sharpness for both norms (1.3), the cross-entropy's gradient and convexity (1.4) and its minimizers (1.5). Layer 2 is done as well: the derivative of attention and its backward maps (2.1), self-attention and its covariance-form derivative (2.2), non-Lipschitzness (2.3, now strengthened to an if-and-only-if), the sharp Gaussian-weight variance bound (2.4, proved in any real normed space) and the sup-norm Lipschitz bound for L2 multi-head attention (2.5). A search of the index still finds no declarations under the bundled names `ker_range_rank_softmaxJacobian`, `hasFDerivAt_crossEntropy_convexOn`, `selfAttention_eq_and_fderiv` and `sum_softmax_mul_sq_le`. Their clauses are proved as separate theorems.

## The frontier

- **Bundled statements (optional)** — if the README's single named statements are wanted, each is a direct conjunction of theorems already present. No mathematics remains.
- **Beyond the roadmap's scope** — the README explicitly leaves out the Euclidean Lipschitz bound for L2 self-attention (Kim–Papamakarios–Mnih, Theorem 3.2, second part), the multi-head dot-product Jacobian, masking and temperature limits. A search of the index found no Euclidean variant of the L2 bound. Any of these would be a new target, not a gap in this one.
