<!--tauceti-status:v1 {"roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"package log ‖⋀ᵏ A_n‖ as a subadditive process; lyapunovSum, lyapunovExponent, Furstenberg–Kesten and the order, invariance and sum of 4.3","state":"partial"},{"id":"Layer 5","remaining":"the one-sided and two-sided Oseledets theorems and the singular-value characterisation (5.2–5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the first-passage time constant (7.2) and the Kesten–Spitzer–Whitman range theorem (7.1)","state":"partial"}],"readme_sha":"e6affc06aadb6407dd6112049de8a7ca3ad5ac49dc6c9f43ff16a45e4d98c725","roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SubadditiveAndMultiplicativeErgodicTheorems

This file documents the status of the SubadditiveAndMultiplicativeErgodicTheorems roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The additive half of the roadmap is done. Fekete's lemma in `EReal`, Kingman's theorem in its almost-everywhere, `L¹` and ergodic forms, and the volume-growth identities of Layer 3 are all proved, and the Chvátal–Sankoff application is complete. The multiplicative half has only its first definitions, cocycles and slow subspaces. There are no Lyapunov exponents, no Oseledets theorem and no work on random matrix products.

### Named results

- **Kingman's subadditive ergodic theorem**: for a subadditive process over a measure-preserving map, `f_n / n` converges almost everywhere in `EReal` ([`exists_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/Kingman.html#TauCeti.IsSubadditiveProcess.exists_ae_tendsto)). When `γ > −∞` the limit is integrable and invariant, the convergence also holds in `L¹`, and the limit integrates to `γ` ([`exists_tendsto_integral_abs_sub_and_integral_eq_subadditiveRate`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/Kingman.html#TauCeti.IsSubadditiveProcess.exists_tendsto_integral_abs_sub_and_integral_eq_subadditiveRate)).
- **Kingman's theorem, ergodic case**: for ergodic `T` the limit is the constant `γ`, including when `γ = −∞` ([`ae_tendsto_subadditiveRate_of_ergodic`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/Kingman.html#TauCeti.IsSubadditiveProcess.ae_tendsto_subadditiveRate_of_ergodic)).
- **Fekete's lemma without a lower bound**: for a real sequence that is subadditive on positive indices, `u n / n` tends in `EReal` to its infimum, possibly `⊥`. The superadditive form is proved as well ([`tendsto_div_ereal_of_subadditive`](https://taucetiproject.org/docs/TauCeti/Analysis/Subadditive.html#TauCeti.tendsto_div_ereal_of_subadditive)).
- **The Chvátal–Sankoff limit**: for a shift-ergodic law of letter pairs on a countable alphabet, the longest common subsequence satisfies `L_n / n → sup E L_n / n` almost surely ([`tendsto_lcsPrefix_div`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/LongestCommonSubsequence.html#TauCeti.tendsto_lcsPrefix_div)). For i.i.d. words the constant lies between `ν{a}` and `1` ([`lcs_constant_bounds`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/LongestCommonSubsequence.html#TauCeti.lcs_constant_bounds)).
- **Log-concavity of volume growth**: `‖⋀ᵏB‖ ‖⋀ᵏ⁺²B‖ ≤ ‖⋀ᵏ⁺¹B‖²`, which will order the Lyapunov exponents once they exist ([`wedgeNorm_mul_wedgeNorm_le_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.html#ContinuousLinearMap.wedgeNorm_mul_wedgeNorm_le_sq)).

### Notable definitions and infrastructure

- **Subadditive processes and their growth constant**: the almost-everywhere subadditivity condition, with `γ = inf (1/n) ∫ f_n` in `EReal`. They come with closure under sums, maxima, Birkhoff sums and truncation below by `c n`, which is what lets later layers feed Kingman's theorem ([`IsSubadditiveProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/SubadditiveProcess.html#TauCeti.IsSubadditiveProcess), [`subadditiveRate`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/SubadditiveProcess.html#TauCeti.subadditiveRate)).
- **Linear cocycles and slow subspaces**: `A_n(x) = A(T^{n−1}x) ⋯ A(x)` comes with the cocycle identity. For an invertible generator, `log ‖⋀ᵏ A_n‖` is subadditive along orbits. The slow subspaces `V_t(x)` are monotone in `t` and carried onto each other by the generator ([`cocycle`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/Basic.html#TauCeti.cocycle), [`map_slowSubspace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/SlowSubspace.html#TauCeti.map_slowSubspace)).
- **First-passage times on `ℤ^d`**: lattice paths, travel times and the passage time. The passage time satisfies the triangle inequality and translation covariance, the two inputs to its subadditivity ([`passageTime`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/FirstPassage.html#TauCeti.FirstPassage.passageTime)).

### Roadmap coverage

- **Layers 1, 2 and 3 are done.** For Layer 3, the four §3.2 targets are in the tree: degree one, top degree as `|det B|`, log-concavity, and positivity, which is proved for injective maps and so covers invertible ones.
- **Layer 4 is partial.** Cocycles and their identity are in place. The subadditivity of `log ‖⋀ᵏ A_n‖` is proved as an inequality with measurability but not stated as a subadditive process. The exponents of 4.2 and 4.3 have not begun.
- **Layer 5 is partial.** §5.1 (slow subspaces, monotonicity and invariance) is done. The one-sided and two-sided Oseledets theorems are not.
- **Layer 6 is untouched.** No strong irreducibility, i.i.d. exponents or Furstenberg theorem appears in the tree.
- **Layer 7 is partial.** §7.3 (longest common subsequences) is done. §7.2 has the passage time with its triangle inequality and translation covariance, but no time constant. Nothing for the range theorem of §7.1 appears.

## The frontier

- **Log volume growth as a subadditive process** (4.1): combine the existing orbit inequality and measurability into `IsSubadditiveProcess`. With `‖⋀ᵏB‖ ≤ ‖B‖ᵏ` for integrability, this hands the cocycle to Kingman's theorem.
- **Furstenberg–Kesten for every exterior power** (4.2–4.3): define `lyapunovSum` and `lyapunovExponent` and prove the convergence, the extremal exponents, their order, invariance and sum. The sum needs Birkhoff's theorem in conditional-expectation form from ProbabilisticAndMetricNumberTheory §4.1.
- **The time constant of first-passage percolation** (7.2): define `timeConstant`, show that translation by `e₀` preserves the product law, and prove the almost-sure limit of `T(0, n e₀)/n`. The moment condition, other directions and `L¹` convergence come after.
- **Kesten–Spitzer–Whitman** (7.1): `rangeCard`, `noReturn`, subadditivity of the range and both forms of the limit. This also needs Birkhoff's theorem from ProbabilisticAndMetricNumberTheory §4.1.
- **Oseledets' theorem** (5.2–5.3) and then **Layer 6**: both wait on the exponents of Layer 4.
