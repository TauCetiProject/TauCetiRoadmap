<!--tauceti-status:v1 {"roadmap":"WeilPositivityAndLiCriterion","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Weil's criterion (5.2): smoothing the truncated Li kernels for the converse, and nonnegativity and strict positivity under RH","state":"partial"}],"readme_sha":"c45bf252be046863d21de9f2c56e2a06b1214f0aff1f66b4d612426a24701e6c","roadmap":"WeilPositivityAndLiCriterion","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: WeilPositivityAndLiCriterion

This file documents the status of the WeilPositivityAndLiCriterion roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the roadmap's five layers are done: the zero multiset, the Bombieri–Lagarias theorem, Li's criterion with Li's derivative formula, and the Gram-matrix criterion. Weil's criterion (Layer 5) is the only headline still missing. Weil's form is defined and its basic properties are proved. On the converse side, the negative value at a truncated Li kernel is proved, but the passage to a smooth test function is not. The positive direction has not begun.

### Named results

- **Li's criterion**: the Riemann hypothesis holds if and only if `λₙ ≥ 0` for every `n ≥ 1`. Under the hypothesis, [every `λₙ` is in fact positive](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/GramMatrix.html#TauCeti.LFunctions.liCoeff_pos_of_riemannHypothesis). [`riemannHypothesis_iff_liCoeff_nonneg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Criterion.html#TauCeti.LFunctions.riemannHypothesis_iff_liCoeff_nonneg)
- **The Gram-matrix criterion**: the Riemann hypothesis holds if and only if every matrix `(λ_(i+1) + λ_(j+1) − λ_|i − j|)` is positive semidefinite. Under the hypothesis, [each of these matrices is positive definite](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/GramMatrix.html#TauCeti.LFunctions.liGramMatrix_posDef_of_riemannHypothesis). [`riemannHypothesis_iff_liGramMatrix_posSemidef`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Criterion.html#TauCeti.LFunctions.riemannHypothesis_iff_liGramMatrix_posSemidef)
- **The Bombieri–Lagarias criterion**: take a multiset omitting `1` whose weights `(1 + |Re z|)/(1 + |z|)²` are summable. Then its sums `∑ Re(1 − (z/(z − 1))ⁿ)` are all nonnegative exactly when it lies in `Re z ≤ 1/2`. Li's criterion is this theorem applied to the zeros of `ζ`. [`bombieriLagarias`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/BombieriLagarias/Criterion.html#TauCeti.bombieriLagarias)
- **Li's derivative formula**: for `n ≥ 1`, `λₙ = (1/(n − 1)!) dⁿ/dsⁿ [s^(n−1) log ξ(s)]` at `s = 1`. [`liCoeff_eq_iteratedDeriv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/DerivativeFormula.html#TauCeti.LFunctions.liCoeff_eq_iteratedDeriv)
- **Weil's form at the truncated Li kernels**: as `ε → 0+`, `W(g_(n,ε), g_(k,ε))` tends to `λₙ + λₖ − λ_|n − k|`. So a negative `λₙ` makes Weil's form negative at `g_(n,ε)` for all small `ε`. [`tendsto_weilForm_indicator_Ioi_liKernel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/WeilForm.html#TauCeti.LFunctions.tendsto_weilForm_indicator_Ioi_liKernel)

### Notable definitions and infrastructure

- **The zero multiplicity** [`zetaZeroMult`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.zetaZeroMult) is the positive part of the divisor of `Λ`. It turns every sum over the zeros into an absolutely convergent `tsum`. The zeros now also have [exponent of convergence at most one](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.summable_zetaZeroMult_mul_norm_inv_rpow). In addition, multiplicity-weighted sums are invariant under reflection in the critical line.
- **Weil's form** [`weilForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.weilForm) `W(g, h) = ∑_ρ m_ρ ĝ(ρ) conj ĥ(1 − conj ρ)` is Hermitian and real on the diagonal. It is [summable](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.summable_weilForm) for `C^N` and `C^M` functions with `N + M ≥ 2` and compact support in `(0, ∞)`.
- **A zero-free region on both sides of the strip**: there is `c > 0` such that every zero satisfies `c / log(|Im ρ| + 3) ≤ Re ρ ≤ 1 − c / log(|Im ρ| + 3)`. This is what controls the truncated Li kernels near `Re s = 0`. [`exists_div_log_le_re_of_zetaZeroMult_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/ZeroFreeRegion.html#TauCeti.LFunctions.exists_div_log_le_re_of_zetaZeroMult_ne_zero)

### Roadmap coverage

Layers 1 to 4 are done: the zero multiset and its symmetries, the Bombieri–Lagarias theorem, the Li coefficients with Li's criterion, the symmetric limit and the derivative formula, and the pairing of Li's test functions with the Gram-matrix criterion. Layer 5 is partial. Weil's form, its summability and its reality (5.1) are done. For 5.2, the tree has no `riemannHypothesis_iff_weilForm_nonneg` and no `weilForm_pos_of_riemannHypothesis`. On the converse route, the limit at the truncated kernels and the resulting negative value are proved, but the kernels have not yet been smoothed into test functions.

## The frontier

- **Weil's criterion, converse (5.2)**: convolve the truncated Li kernel `g_(n,ε)` with the [delta spikes](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/SmoothCutoff.html#TauCeti.deltaSpike) already in the tree. Then use dominated convergence over the zeros to obtain a smooth compactly supported `g` with `Re W(g, g) < 0` whenever some `λₙ < 0`. Li's criterion then gives the converse.
- **Weil's criterion, nonnegativity under the Riemann hypothesis (5.2)**: once every zero has `1 − conj ρ = ρ`, the terms are `m_ρ |ĝ(ρ)|²`, so the argument is termwise. Nothing is needed beyond what is in the tree.
- **Weil's criterion, strict positivity (5.2)**: for `g ≠ 0`, some zero must have `ĝ(ρ) ≠ 0`. This needs Mellin inversion, Jensen's inequality and the lower zero count of ZerosOfLFunctions 7.4, and the status of that count is not established here.
