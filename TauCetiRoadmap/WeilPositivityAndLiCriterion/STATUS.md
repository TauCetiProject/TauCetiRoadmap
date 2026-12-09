<!--tauceti-status:v1 {"roadmap":"WeilPositivityAndLiCriterion","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Bombieri–Lagarias criterion for multisets (2.1), including simultaneous Dirichlet approximation","state":"untouched"},{"id":"Layer 3","remaining":"Li's criterion (3.2), the symmetric limit over discs (3.3) and Li's derivative formula (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the pairing identity of Li's test functions (4.1) and the Gram-matrix criterion (4.2); only the test functions are defined","state":"partial"},{"id":"Layer 5","remaining":"Weil's form and its reality (5.1) and Weil's criterion in Bombieri's form (5.2)","state":"untouched"}],"readme_sha":"c45bf252be046863d21de9f2c56e2a06b1214f0aff1f66b4d612426a24701e6c","roadmap":"WeilPositivityAndLiCriterion","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: WeilPositivityAndLiCriterion

This file documents the status of the WeilPositivityAndLiCriterion roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the zero multiset of the completed zeta function, with its symmetries and summability, and the Riemann hypothesis restated on it. The Li coefficients and Li's test functions are defined, but none of the four criteria has been proved. The Bombieri–Lagarias theorem for multisets and Weil's form have not begun.

### Named results

- **The Riemann hypothesis on the zero multiset**: Mathlib's `RiemannHypothesis` holds exactly when every point of positive zero multiplicity has real part `1/2`. This is the only bridge the roadmap uses between the Riemann hypothesis and the zeros. [`riemannHypothesis_iff_forall_re_eq_of_zetaZeroMult_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.riemannHypothesis_iff_forall_re_eq_of_zetaZeroMult_ne_zero)
- **Reflection symmetry of the zeros**: the multiset is invariant under `ρ ↦ 1 − ρ` (the functional equation) and under conjugation, and so under `ρ ↦ 1 − conj ρ`, the reflection in the critical line. [`zetaZeroMult_one_sub_conj`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.zetaZeroMult_one_sub_conj)
- **Confinement to the open critical strip**: every zero counted by the multiset has `0 < Re ρ < 1`, which is stronger than the closed strip the roadmap asks for. [`re_mem_Ioo_of_zetaZeroMult_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.re_mem_Ioo_of_zetaZeroMult_ne_zero)
- **Summability of the zeros with Bombieri–Lagarias weights**: `∑ m(ρ)(1 + |Re ρ|)/(1 + |ρ|)² < ∞`, so the zeros satisfy the hypothesis of the multiset criterion. [`summable_zetaZeroMult_mul_one_add_abs_re_div_one_add_norm_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.summable_zetaZeroMult_mul_one_add_abs_re_div_one_add_norm_sq)
- **The Bombieri–Lagarias form of the Li coefficient**: the symmetric `λₙ` equals `∑_ρ Re(1 − (ρ/(ρ − 1))ⁿ)`, the multiset sum to which Li's criterion will be reduced. [`liCoeff_eq_tsum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Coefficients.html#TauCeti.LFunctions.liCoeff_eq_tsum)

### Notable definitions and infrastructure

- **The zero multiplicity** [`zetaZeroMult`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Multiplicity.html#TauCeti.LFunctions.zetaZeroMult) is the positive part of the divisor of `Λ`. The poles and the trivial zeros get weight zero, so every later sum over zeros can be a plain absolutely convergent `tsum` with no junk contributions.
- **The Li coefficients** [`liCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Coefficients.html#TauCeti.LFunctions.liCoeff) use the symmetric, [absolutely summable](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/Coefficients.html#TauCeti.LFunctions.summable_liCoeff) form. Li's own sum diverges as a `tsum`, and this definition avoids it.
- **Li's test functions** [`liTestFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/TestFunction.html#TauCeti.LFunctions.liTestFunction) `Gₙ(s) = 1 − (1 − 1/s)ⁿ` have their values at `1 − s` and `1 − conj s` computed. These are exactly the inputs the pairing identity of Layer 4 needs.

### Roadmap coverage

Layer 1 (multiplicities and the two symmetries) is done. Layer 3 is partial: 3.1, the coefficients with their summability and reindexing, is proved, but Li's criterion (3.2), the symmetric limit over discs (3.3) and Li's derivative formula (3.4) are not. Layer 4 is partial only in that its test functions are defined. Neither the pairing identity (4.1) nor the Gram-matrix criterion (4.2) has landed. Layer 2, the Bombieri–Lagarias criterion, and Layer 5, Weil's form and criterion, are untouched.

## The frontier

- **The symmetric limit (3.3)**: show that Li's finite disc sums tend to `λₙ`. Everything it uses (finiteness in discs, conjugation symmetry, summability of 3.1) is now in place.
- **The Bombieri–Lagarias criterion (2.1)**: the whole theorem remains, including the simultaneous Dirichlet approximation, which has to be proved here by pigeonhole. It needs only Mathlib, and it is the main gate to Li's criterion.
- **Li's criterion (3.2)**: once 2.1 lands, the converse follows from `liCoeff_eq_tsum` and the symmetries. Strict positivity under the Riemann hypothesis also needs infinitely many zeros, which is ZerosOfLFunctions 7.6; its status is not established here.
- **The pairing of Li's test functions (4.1)**: show `∑_ρ Gₙ(ρ) conj Gₖ(1 − conj ρ) = λₙ + λₖ − λ_|n − k|`. It needs 3.3, and after it the Gram-matrix criterion (4.2) needs 3.2 as well.
- **Li's derivative formula (3.4) and Weil's form (Layer 5)**: these depend on other roadmaps, namely the Hadamard product of ZerosOfLFunctions 5.5–5.6 for 3.4, and the Mellin bounds of Analytic Number Theory Part III 9.1–9.3 for Weil's form.
