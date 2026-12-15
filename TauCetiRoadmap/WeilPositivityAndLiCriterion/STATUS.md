<!--tauceti-status:v1 {"roadmap":"WeilPositivityAndLiCriterion","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the converse of Li's criterion, riemannHypothesis_iff_liCoeff_nonneg (3.2); strict positivity under RH is done","state":"partial"},{"id":"Layer 4","remaining":"the equivalence riemannHypothesis_iff_liGramMatrix_posSemidef (4.2); it follows from 3.2 and the proved diagonal step","state":"partial"},{"id":"Layer 5","remaining":"Weil's criterion in Bombieri's form (5.2), both directions","state":"partial"}],"readme_sha":"c45bf252be046863d21de9f2c56e2a06b1214f0aff1f66b4d612426a24701e6c","roadmap":"WeilPositivityAndLiCriterion","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: WeilPositivityAndLiCriterion

This file documents the status of the WeilPositivityAndLiCriterion roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the zero multiset with its symmetries, and the Bombieri–Lagarias theorem for multisets. Li's coefficients now have their symmetric limit, the derivative formula and the pairing of the test functions. Each of the three criteria for `ζ` has only its Riemann-hypothesis-implies-positivity direction or less. The equivalences themselves have not been assembled, and Weil's criterion has not begun.

### Named results

- **The Bombieri–Lagarias criterion**: take a multiset omitting `1` whose weights `(1 + |Re z|)/(1 + |z|)²` are summable. Then its sums `∑ Re(1 − (z/(z − 1))ⁿ)` converge absolutely, and they are all nonnegative exactly when the multiset lies in `Re z ≤ 1/2`. [`bombieriLagarias`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/BombieriLagarias/Criterion.html#TauCeti.bombieriLagarias)
- **Positivity of the Li coefficients under the Riemann hypothesis**: if the Riemann hypothesis holds, then `λₙ > 0` for every `n ≥ 1`. The proof uses the [infinitude of the zeros](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/InfinitelyManyZeros.html#TauCeti.LFunctions.infinite_support_zetaZeroMult), which is now proved here. [`liCoeff_pos_of_riemannHypothesis`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/GramMatrix.html#TauCeti.LFunctions.liCoeff_pos_of_riemannHypothesis)
- **The pairing of Li's test functions**: `∑_ρ m_ρ Gₙ(ρ) conj Gₖ(1 − conj ρ) = λₙ + λₖ − λ_|n − k|`, absolutely convergent and unconditional. [`tsum_zetaZeroMult_mul_liTestFunction_mul_conj`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Pairing.html#TauCeti.LFunctions.tsum_zetaZeroMult_mul_liTestFunction_mul_conj)
- **Positive definiteness of the Li Gram matrices**: under the Riemann hypothesis every matrix `(λ_(i+1) + λ_(j+1) − λ_|i − j|)` is positive definite. [`liGramMatrix_posDef_of_riemannHypothesis`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/GramMatrix.html#TauCeti.LFunctions.liGramMatrix_posDef_of_riemannHypothesis)
- **Li's derivative formula**: for `n ≥ 1`, `λₙ = (1/(n − 1)!) dⁿ/dsⁿ [s^(n−1) log ξ(s)]` at `s = 1`, with the principal branch. Earlier reports missed it, but it is present, along with the Bombieri–Lagarias arithmetic formula for `λₙ`. [`liCoeff_eq_iteratedDeriv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/DerivativeFormula.html#TauCeti.LFunctions.liCoeff_eq_iteratedDeriv)

### Notable definitions and infrastructure

- **The zero multiplicity** [`zetaZeroMult`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.zetaZeroMult) is the positive part of the divisor of `Λ`. It turns every sum over the zeros into an honest absolutely convergent `tsum`, and the symmetric [`liCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Coefficients.html#TauCeti.LFunctions.liCoeff) is built on it.
- **Weil's form** [`weilForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.weilForm) `W(g, h) = ∑_ρ m_ρ ĝ(ρ) conj ĥ(1 − conj ρ)` is Hermitian and real on the diagonal. It is [summable](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.summable_weilForm) for `C^N` and `C^M` functions with `N + M ≥ 2` and compact support in `(0, ∞)`, which is more than smooth test functions need.
- **Li's kernel** [`liKernel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Kernel.html#TauCeti.LFunctions.liKernel) `gₙ` has Mellin transform `Gₙ` on `Re s > 0`. Its truncations `g_(n,ε)` come with explicit error bounds against `Gₙ`. This is the first half of the converse route for Weil's criterion.

### Roadmap coverage

Layers 1 and 2 are done. Layer 3 is done except for half of 3.2: the coefficients (3.1), the symmetric limit (3.3) and Li's derivative formula (3.4) are proved, and so is strict positivity under the Riemann hypothesis. The equivalence `riemannHypothesis_iff_liCoeff_nonneg` is not in the tree. Layer 4 is partial in the same way. The pairing (4.1) is proved. For 4.2 there are positive definiteness under the Riemann hypothesis and the [diagonal step](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/GramMatrix.html#TauCeti.LFunctions.liCoeff_nonneg_of_posSemidef_liGramMatrix) from semidefiniteness to `λₙ ≥ 0`, but not the equivalence. Layer 5 is partial: Weil's form, its summability and its reality (5.1) are done, and Weil's criterion (5.2) has not begun.

## The frontier

- **Li's criterion (3.2)**: only the converse remains. Apply `bombieriLagarias` to `zetaZeroMult` using [the Bombieri–Lagarias form of `λₙ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Coefficients.html#TauCeti.LFunctions.liCoeff_eq_tsum), reflect by `ρ ↦ 1 − ρ`, and pass through the bridge to `RiemannHypothesis`. Every ingredient is in the tree.
- **The Gram-matrix criterion (4.2)**: once 3.2 lands, the equivalence follows directly from the diagonal step already proved.
- **Weil's criterion, positive direction (5.2)**: nonnegativity under the Riemann hypothesis is termwise, since the terms become `m_ρ |ĝ(ρ)|²`. Strict positivity for `g ≠ 0` also needs Mellin inversion, Jensen's inequality and the zero count of ZerosOfLFunctions 7.4, whose status is not established here.
- **Weil's criterion, converse (5.2)**: show that the self-pairing of the truncated Li kernels tends to `2λₙ`, using the zero-free region of ZerosOfLFunctions 6.2. Then smooth the kernels by Mellin convolution with [delta spikes](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/SmoothCutoff.html#TauCeti.deltaSpike), which are already in the tree. It needs 3.2.
