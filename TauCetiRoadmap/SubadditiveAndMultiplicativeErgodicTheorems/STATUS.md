<!--tauceti-status:v1 {"roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Furstenberg–Kesten convergence and extremal exponents (4.2); order, sum and a.e. invariance (4.3); all of 4.4–4.6a","state":"partial"},{"id":"Layer 5","remaining":"the one-sided and two-sided Oseledets theorems (5.2–5.3) and the Lyapunov-regular and coarse Lyapunov theory of 5.4–5.7","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the first-passage time constant (7.2) and the Kesten–Spitzer–Whitman range theorem (7.1)","state":"partial"}],"readme_sha":"38237ff0a5ae08c168ca3771ca2bcda7b8d14a11b3b07ef5921a3f59b75b0463","roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: SubadditiveAndMultiplicativeErgodicTheorems

This file documents the status of the SubadditiveAndMultiplicativeErgodicTheorems roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The additive half is done: Fekete's lemma in `EReal`, Kingman's theorem in its almost-everywhere, `L¹` and ergodic forms, the volume-growth identities of Layer 3, and the Chvátal–Sankoff limit. The multiplicative half has cocycles, slow subspaces and now the definitions of the Lyapunov exponents, but no Furstenberg–Kesten or Oseledets theorem. Random matrix products have not begun.

### Named results

- **Kingman's subadditive ergodic theorem**: for a subadditive process over a measure-preserving map, `f_n / n` converges almost everywhere in `EReal` ([`exists_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/Kingman.html#TauCeti.IsSubadditiveProcess.exists_ae_tendsto)). When `γ > −∞` the limit is integrable and invariant, the convergence also holds in `L¹`, and the limit integrates to `γ` ([`exists_tendsto_integral_abs_sub_and_integral_eq_subadditiveRate`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/Kingman.html#TauCeti.IsSubadditiveProcess.exists_tendsto_integral_abs_sub_and_integral_eq_subadditiveRate)).
- **Kingman's theorem, ergodic case**: for ergodic `T` the limit is the constant `γ`, even when `γ = −∞` ([`ae_tendsto_subadditiveRate_of_ergodic`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/Kingman.html#TauCeti.IsSubadditiveProcess.ae_tendsto_subadditiveRate_of_ergodic)).
- **Fekete's lemma without a lower bound**: for a real subadditive sequence, `u n / n` tends in `EReal` to its infimum, which may be `⊥` ([`tendsto_div_ereal_of_subadditive`](https://taucetiproject.org/docs/TauCeti/Analysis/Subadditive.html#TauCeti.tendsto_div_ereal_of_subadditive)).
- **The Chvátal–Sankoff limit**: for a shift-ergodic law of letter pairs on a countable alphabet, the longest common subsequence satisfies `L_n / n → sup E L_n / n` almost surely ([`tendsto_lcsPrefix_div`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/LongestCommonSubsequence.html#TauCeti.tendsto_lcsPrefix_div)). For i.i.d. words the constant lies between `ν{a}` and `1`.
- **Log-concavity of volume growth**: `‖⋀ᵏB‖ ‖⋀ᵏ⁺²B‖ ≤ ‖⋀ᵏ⁺¹B‖²`, the inequality that will order the Lyapunov exponents ([`wedgeNorm_mul_wedgeNorm_le_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.html#ContinuousLinearMap.wedgeNorm_mul_wedgeNorm_le_sq)).

### Notable definitions and infrastructure

- **Subadditive processes and their growth constant**: almost-everywhere subadditivity with `γ = inf (1/n) ∫ f_n` in `EReal`. These are closed under sums, maxima, Birkhoff sums and truncation, which is how later layers feed Kingman's theorem ([`IsSubadditiveProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/SubadditiveProcess.html#TauCeti.IsSubadditiveProcess)).
- **Linear cocycles and slow subspaces**: `A_n(x) = A(T^{n−1}x) ⋯ A(x)` comes with the cocycle identity. For an invertible generator, `log ‖⋀ᵏ A_n‖` is measurable and subadditive along orbits, so it satisfies the two conditions of a subadditive process. The slow subspaces are monotone and carried onto each other by the generator ([`cocycle`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/Basic.html#TauCeti.cocycle), [`map_slowSubspace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/SlowSubspace.html#TauCeti.map_slowSubspace)).
- **Lyapunov exponents as definitions**: [`lyapunovSum`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/LyapunovExponent.html#TauCeti.lyapunovSum) is the `limUnder` of `(1/n) log ‖⋀ᵏ A_n(x)‖`, and [`lyapunovExponent`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/LyapunovExponent.html#TauCeti.lyapunovExponent) is its increment in `k`. Both come with their values in degree zero, in degree one and beyond the dimension, the telescoping sum, `log |det B|` in top degree for a constant generator, and equality at `x` and `T x` wherever `A x` is invertible.

### Roadmap coverage

- **Layers 1, 2 and 3 are done.**
- **Layer 4 is partial.** §4.1 is done. The README now counts the measurability and orbit subadditivity of `log ‖⋀ᵏ A_n‖` as its subadditivity target. §4.2 has its definitions, but not the convergence theorem or the extremal exponents. §4.3 has none of its targets: order, sum as a conditional expectation, and almost-everywhere invariance with ergodic constancy. The pointwise invariance at points where the generator is invertible is the closest result in the tree. The README has added §§4.4–4.6a (vector and maximal exponents, quasi-periodic and Schrödinger cocycles, acceleration, the subcritical, critical and supercritical regimes), and none of these appears in the tree.
- **Layer 5 is partial.** §5.1 (slow subspaces) is done. The one-sided and two-sided Oseledets theorems and the newly added §§5.4–5.7 (Lyapunov regular points of `ℤ^k × ℝ^ℓ` actions, coarse Lyapunov exponents, spaces and leaves) are not in the tree.
- **Layer 6 is untouched.** No strong irreducibility, convolution along an action, stationary measure, i.i.d. exponents or Furstenberg theorem appears.
- **Layer 7 is partial.** §7.3 is done. §7.2 has passage times with the triangle inequality and translation covariance, but no time constant. §7.1, the range theorem, has nothing.

## The frontier

- **Furstenberg–Kesten for every exterior power** (4.2): prove that `(1/n) log ‖⋀ᵏ A_n‖` converges almost everywhere and in `L¹` to `lyapunovSum`, and identify the extremal exponents. The ingredients are already in the tree: the subadditive process from 4.1, Kingman's theorem, and the definitions. What remains is the integrability bound `|log ‖⋀ᵏ A‖| ≤ k (log⁺ ‖A‖ + log⁺ ‖A⁻¹‖)` and the assembly.
- **Order, invariance and the determinant** (4.3): the order follows from log-concavity once the limits exist. Invariance should follow from the pointwise result already proved. The sum needs Birkhoff's theorem in conditional-expectation form from ProbabilisticAndMetricNumberTheory §4.1.
- **The time constant of first-passage percolation** (7.2): prove the almost-sure limit of `T(0, n e₀)/n`.
- **Kesten–Spitzer–Whitman** (7.1): the range, its subadditivity and both forms of the limit. This also needs Birkhoff's theorem from ProbabilisticAndMetricNumberTheory §4.1.
- **Oseledets' theorem** (5.2–5.3) and then **Layer 6**: both wait on 4.2–4.3.
