<!--tauceti-status:v1 {"roadmap":"WeilPositivityAndLiCriterion","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"c45bf252be046863d21de9f2c56e2a06b1214f0aff1f66b4d612426a24701e6c","roadmap":"WeilPositivityAndLiCriterion","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: WeilPositivityAndLiCriterion

This file documents the status of the WeilPositivityAndLiCriterion roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, so the roadmap is complete. The tree now has the zero multiset, the Bombieri–Lagarias theorem, and Li's criterion with Li's derivative formula. It also has the Gram-matrix criterion and Weil's criterion in Bombieri's form, both the nonnegative equivalence and the strict one. As the README intends, none of this proves any case of the Riemann hypothesis: each result is unconditional, an equivalence, or a consequence of the hypothesis.

### Named results

- **Weil's criterion** — the Riemann hypothesis holds if and only if `Re W(g, g) ≥ 0` for every smooth `g` compactly supported in `(0, ∞)`. Under the hypothesis, [`W(g, g) > 0` for every nonzero such `g`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm/Positivity.html#RiemannHypothesis.weilForm_pos), which gives [the strict form of Bombieri's Theorem 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm/Positivity.html#TauCeti.LFunctions.riemannHypothesis_iff_weilForm_pos). [`riemannHypothesis_iff_weilForm_nonneg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/WeilForm.html#TauCeti.LFunctions.riemannHypothesis_iff_weilForm_nonneg)
- **Li's criterion** — the Riemann hypothesis holds if and only if `λₙ ≥ 0` for every `n ≥ 1`, and under it [every `λₙ` is positive](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/GramMatrix.html#TauCeti.LFunctions.liCoeff_pos_of_riemannHypothesis). [`riemannHypothesis_iff_liCoeff_nonneg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Criterion.html#TauCeti.LFunctions.riemannHypothesis_iff_liCoeff_nonneg)
- **The Gram-matrix criterion** — the Riemann hypothesis holds if and only if every matrix `(λ_(i+1) + λ_(j+1) − λ_|i − j|)` is positive semidefinite. Under it, [each of these matrices is positive definite](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/GramMatrix.html#TauCeti.LFunctions.liGramMatrix_posDef_of_riemannHypothesis). [`riemannHypothesis_iff_liGramMatrix_posSemidef`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Criterion.html#TauCeti.LFunctions.riemannHypothesis_iff_liGramMatrix_posSemidef)
- **The Bombieri–Lagarias criterion** — take a multiset omitting `1` whose weights `(1 + |Re z|)/(1 + |z|)²` are summable. It lies in `Re z ≤ 1/2` exactly when its sums `∑ Re(1 − (z/(z − 1))ⁿ)` are all nonnegative. Li's criterion is this theorem applied to the zeros of `ζ`. [`bombieriLagarias`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/BombieriLagarias/Criterion.html#TauCeti.bombieriLagarias)
- **Littlewood's theorem on ordinate gaps** — for every `δ > 0`, every sufficiently large height lies within `δ` of the ordinate of a zero of `ζ`. This is what gives strict positivity a zero at which `ĝ` does not vanish. [`eventually_exists_zetaZeroMult_ne_zero_abs_im_sub_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/OrdinateGaps.html#TauCeti.LFunctions.eventually_exists_zetaZeroMult_ne_zero_abs_im_sub_lt)

### Notable definitions and infrastructure

- **The zero multiplicity** [`zetaZeroMult`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.zetaZeroMult), the positive part of the divisor of `Λ`, turns every sum over the zeros into an absolutely convergent `tsum`. These sums are invariant under reflection in the critical line.
- **Weil's form** [`weilForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.weilForm) `W(g, h) = ∑_ρ m_ρ ĝ(ρ) conj ĥ(1 − conj ρ)` is Hermitian and real on the diagonal. Its [limit under delta-spike smoothing](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.tendsto_weilForm_mellinConv_deltaSpike) is what turns the truncated Li kernels into genuine test functions.
- **Jensen's zero count for functions of exponential type** bounds the zeros of such a function in a disc affinely in the radius. Against the density of the zeros of `ζ`, it forces `ĝ(ρ) ≠ 0` at some zero. [`exists_zeroCount_le_of_exp_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/Counting/Jensen.html#Differentiable.exists_zeroCount_le_of_exp_bound)

### Roadmap coverage

All five layers are done:

- Layer 1 fixes the zero multiset and its two symmetries.
- Layer 2 proves the Bombieri–Lagarias theorem.
- Layer 3 gives the Li coefficients, the symmetric limit over discs, Li's derivative formula and Li's criterion.
- Layer 4 gives the pairing of Li's test functions and the Gram-matrix criterion.
- Layer 5 gives Weil's form with its summability and reality (5.1), and Weil's criterion (5.2). In 5.2 the converse comes by delta-spike smoothing, nonnegativity under the Riemann hypothesis is proved termwise, and strict positivity is proved for nonzero test functions.

Two targets are realised under names other than the README's. `weilForm_pos_of_riemannHypothesis` is [`RiemannHypothesis.weilForm_pos`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm/Positivity.html#RiemannHypothesis.weilForm_pos). `summable_weilForm_and_im_eq_zero` is split into [`summable_weilForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.summable_weilForm) and [`weilForm_self_im`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.weilForm_self_im).

## The frontier

- **Nothing in scope remains.** Every milestone of Layers 1 to 5 is in the tree. Any further work belongs to the successor subjects the README places outside this roadmap.
- **The arithmetic form of Weil's criterion**: the README describes how the explicit formula of ZerosOfLFunctions 8.4 turns `W(g)` into a sum over primes, but it does not restate that form. Stating positivity of the prime side at every `g ⋆ g*` (Bombieri's Theorem 2) would be the natural next step, in whichever roadmap owns the explicit formula.
- **Yoshida's local positivity**: outside this roadmap's scope, but [`exists_pos_forall_re_weilForm_self_pos`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/LocalPositivity.html#TauCeti.LFunctions.exists_pos_forall_re_weilForm_self_pos) is already in the tree. It says Weil's form is positive on nonzero test functions of sufficiently short logarithmic support. This report has not assessed it against a roadmap of its own.
- **Li coefficients beyond `ζ`**: the README lists three successor subjects. These are the arithmetic formula of Bombieri and Lagarias for `λₙ`, the asymptotics of `λₙ`, and Li's criterion for Dedekind zeta functions and automorphic L-functions. Their status is not established here.
