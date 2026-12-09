<!--tauceti-status:v1 {"roadmap":"SoftmaxCrossEntropyAndAttention","to_sha":"9f054df51455d7b0a652fe5bf3172a739ebc3668","ts":"2026-12-07T16:53:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 Lipschitz constant 1/2 (sup and Euclidean), 1.4 cross-entropy gradient and convexity, 1.5 cross-entropy minimizers","state":"partial"},{"id":"Layer 2","remaining":"all of 2.1-2.5; 2.1 (derivative of attention) needs only 1.1, which is done","state":"untouched"}],"readme_sha":"bc14a49435d10968b8040bb368ea275b9de31d87800841b9d087dafff821ce48","roadmap":"SoftmaxCrossEntropyAndAttention","to_sha":"9f054df51455d7b0a652fe5bf3172a739ebc3668"}-->
# Status: SoftmaxCrossEntropyAndAttention

This file documents the status of the SoftmaxCrossEntropyAndAttention roadmap up until `9f054df` (2026-12-07T16:53:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The softmax Jacobian is done: its formula, kernel, range and rank (targets 1.1 and 1.2) are proved. The rest of Layer 1 has not been started: the Lipschitz constant 1/2 and the cross-entropy gradient, convexity and minimizers are all still open. Nothing in Layer 2 (attention) has begun.

### Named results

- **The softmax Jacobian** — at every score vector `z`, the derivative of softmax is the matrix `diag p − ppᵀ` with `p = softmax z`, that is `∂pᵢ/∂zⱼ = pᵢ(δᵢⱼ − pⱼ)` ([`TauCeti.hasFDerivAt_softmax`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.hasFDerivAt_softmax)).
- **The kernel of the softmax Jacobian** — it is exactly the line of constant vectors, which is the infinitesimal form of shift invariance ([`TauCeti.ker_toLin'_softmaxJacobian_softmax`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.ker_toLin'_softmaxJacobian_softmax)).
- **The range of the softmax Jacobian** — a vector lies in it if and only if its coordinates sum to zero ([`TauCeti.mem_range_toLin'_softmaxJacobian_softmax_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.mem_range_toLin'_softmaxJacobian_softmax_iff)).
- **The rank of the softmax Jacobian** — it is one less than the number of coordinates ([`TauCeti.rank_softmaxJacobian_softmax`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.rank_softmaxJacobian_softmax)). The kernel, range and rank statements are also proved for any probability vector with no zero coordinate.

### Notable definitions and infrastructure

- **The softmax map** ([`TauCeti.softmax`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.softmax)) comes with positivity, sum one and invariance under adding a constant to every score. Every later target in both layers is stated about this map.
- **The Jacobian matrix** ([`TauCeti.softmaxJacobian`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.softmaxJacobian)) is defined for an arbitrary vector `p`, together with its action `(Jv)ᵢ = pᵢ(vᵢ − ⟨p, v⟩)` ([`TauCeti.softmaxJacobian_mulVec`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.softmaxJacobian_mulVec)). That action is the starting point of both operator-norm routes in 1.3.
- **Soft maximum as softmax** — the normalized weights of the existing soft maximum are now shown to be the softmax of the scaled coordinates ([`TauCeti.softWeight_eq_softmax`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.html#TauCeti.softWeight_eq_softmax)), which ties the new map to the log-sum-exp material already in Tau Ceti.

### Roadmap coverage

Layer 1 is partial. Targets 1.1 and 1.2 are done, though 1.2 is proved as three separate statements rather than the README's single bundled one. Targets 1.3 (the sup-norm and Euclidean Lipschitz constant 1/2 and its sharpness), 1.4 (the cross-entropy gradient and convexity) and 1.5 (the cross-entropy minimizers) are untouched, and the cross-entropy has not yet been defined. Layer 2 is untouched: none of attention, self-attention, the covariance form, non-Lipschitzness, the Gaussian-weight variance bound or L2 multi-head attention has landed.

## The frontier

- **The constant 1/2 for the sup norm (1.3, first half)** — bound the sup-norm operator norm of the Jacobian by 1/2, show it is attained at `Pi.single i (log(card ι − 1))`, and deduce the global Lipschitz constant and its sharpness. This needs only 1.1 and the existing formula for `Jv`.
- **The Euclidean case of 1.3** — define `softmaxL2`, bound the Jacobian's operator norm by 1/2 through the variance bound, characterize equality (dimension two with equal coordinates), and get the lower bound in higher dimensions from a limit.
- **Cross-entropy gradient and convexity (1.4)** — define the cross-entropy, show its gradient is `(Σ yⱼ) softmax z − y`, and prove convexity when `Σ yⱼ ≥ 0` using the convexity of log-sum-exp (via Hölder's inequality).
- **Cross-entropy minimizers (1.5)** — for a probability label, the minimizers are exactly the scores with `softmax z = y`, so a minimizer exists exactly when every `yᵢ > 0`. The route goes through Mathlib's `klFun`, and it depends on 1.4's definition.
- **The derivative of attention (2.1)** — the forward derivative of scaled dot-product attention and the transpose identity for the backward maps. It needs only 1.1, so Layer 2 can start now, alongside the rest of Layer 1.
