<!--tauceti-status:v1 {"roadmap":"LinearFormsInLogarithms","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"1.6 as stated: f analytic on a polydisc, Newton-division constants and the 5·3ⁿ r ≤ R form; only the entire-function 18ⁿ form is proved","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the field of the data (3.3), Siegel's lemma with a constant (3.5), and 3.1 under its own name","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"coefficient sizes and Liouville bound (5.2, 5.3), the argument (5.5), parameters (5.6) and Corollary 4.2 (5.7)","state":"partial"},{"id":"Layer 6","remaining":"6.1, 6.2, Hermite-Lindemann (6.3), and the principal-branch and quotient-of-logarithms forms of 6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.1 (not established here), the derivative relation of 8.6, Baker's Lemma 6 (8.7(c)), and 8.8-8.10","state":"partial"}],"readme_sha":"5dac234cccdc3c4e6564daf495dd26b70069859972f14cf008a409f6336a65c0","roadmap":"LinearFormsInLogarithms","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: LinearFormsInLogarithms

This file documents the status of the LinearFormsInLogarithms roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analytic foundations are essentially finished. Multi-index power series, exponential polynomials and Waldschmidt's auxiliary function (Layers 0, 2 and 4) are done. The polydisc estimates now include Schwarz's lemma for Cartesian products, but in Waldschmidt's entire-function form rather than the roadmap's. The Schneider–Lang criterion has its auxiliary function but not its argument, and the `p`-adic Baker layer has most of its tools but not its proof. Baker's theorem over `ℂ` has not begun.

### Named results

- **Waldschmidt's Proposition 4.10, the auxiliary function**: when a counting inequality holds, functions bounded on a polydisc have a combination with integer coefficients, bounded and not all zero, that is very small on a smaller polydisc ([`exists_ne_zero_int_norm_sum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Transcendental/AuxiliaryFunction.html#TauCeti.exists_ne_zero_int_norm_sum_le)).
- **Schwarz's lemma for Cartesian products**: an entire function on `ℂⁿ` whose Taylor coefficients vanish to a given order on a grid `E₁ × ⋯ × Eₙ` of points in the disc of radius `r` is small on that polydisc, by a power of `18ⁿ r / R`, when `18ⁿ r ≤ R` ([`norm_le_pow_mul_of_mvTaylorCoeff_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Transcendental/Baker/TaylorCoeff.html#TauCeti.Baker.norm_le_pow_mul_of_mvTaylorCoeff_eq_zero)). It comes with an extrapolated bound for a single Taylor coefficient after a linear change of variables ([`norm_mvTaylorCoeff_le_of_mvTaylorCoeff_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Transcendental/Baker/TaylorCoeff.html#TauCeti.Baker.norm_mvTaylorCoeff_le_of_mvTaylorCoeff_eq_zero)).
- **The Gelfond–Schneider theorem**: if `x ≠ 0`, `exp x` is algebraic and `b` is algebraic and irrational, then `exp (b x)` is transcendental (`TauCeti.transcendental_exp_mul`). It is the branch-free 6.4, proved by Gelfond's one-variable method.
- **The Thue–Siegel lemma**: when a pigeonhole count allows, finitely many complex linear forms are simultaneously small at a nonzero integer vector of bounded size ([`exists_ne_zero_int_vec_norm_le_of_pow_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ThueSiegel.html#TauCeti.ThueSiegel.exists_ne_zero_int_vec_norm_le_of_pow_le)).
- **Linear independence of exponential polynomials**: if `∑ P_w(z) exp(w · z)` vanishes on all of `ℂⁿ` and the frequencies are distinct, every polynomial `P_w` is zero ([`eq_zero_of_sum_eval_mul_cexp`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ExpPolynomial/LinearIndependence.html#TauCeti.eq_zero_of_sum_eval_mul_cexp)).

### Notable definitions and infrastructure

- **Multi-index Taylor coefficients**: the coefficient of `(z - x) ^ α` ([`mvTaylorCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/MultiIndex/TaylorCoeff.html#TauCeti.mvTaylorCoeff)). It has Waldschmidt's Lemma 4.9 for exponential monomials, and the mixed partial derivative `D^σ f (x)` is `σ!` times it, so vanishing can be stated in either language.
- **The Schneider–Lang auxiliary function**: the linear map from coefficient vectors to `F_p` ([`auxiliaryFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Transcendental/SchneiderLang/Auxiliary.html#TauCeti.SchneiderLang.auxiliaryFunction)). It comes with entireness, a growth bound, Proposition 4.10 applied to it, and a nonzero Taylor coefficient at the origin when the frequencies are distinct.
- **The operator `(D + c) ^ m`**: it turns derivatives of `Q (X) exp (ψ X)` into polynomial arithmetic with ultrametric coefficient bounds, which is what Baker's `p`-adic auxiliary series is built from ([`expDerivFactor`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExpDerivFactor.html#Polynomial.expDerivFactor)).

### Roadmap coverage

Layers 0, 2 and 4 are done. Layer 1 has 1.1–1.5, and 1.6 holds only in Waldschmidt's form, for entire `f` with `18ⁿ r ≤ R`. The roadmap's statement, for `f` analytic on a closed polydisc with the Newton-division constants and the `5 · 3ⁿ r ≤ R` form, is not established. Layer 3 has sizes (3.2) and the Thue–Siegel lemma (3.4). Liouville's inequality (3.1) is a special case of the 3.2 form but is not established under its own name. The field of the data (3.3) and Siegel's lemma with a constant (3.5) are not established. Layer 5 is partial: 5.1 is done and 5.4 holds with distinct frequencies as a hypothesis, while 5.2, 5.3 and 5.5–5.7 are absent. Layer 6 is partial only through the branch-free form of 6.4. Layer 8 has 8.2–8.5, Baker's Lemmas 2 and 3 from 8.7, and the evaluation formula for the diagonal series of 8.6. The supplied material does not establish 8.1. Lemma 6 and 8.8–8.10 are absent. Layer 7 is untouched.

## The frontier

- **1.6 in the roadmap's form**: Schwarz's lemma for `f` analytic on a polydisc, with the `5 · 3ⁿ r ≤ R` constant that 5.5's extrapolation condition is written in. The alternative is to restate 5.5 and 5.6 around the landed `18ⁿ` form. Every prerequisite is in place.
- **The field of the data and Siegel's lemma with a constant (3.3, 3.5)**: both need only Mathlib. Layer 5 needs 3.3; 8.10 needs both.
- **Sizes of the Schneider–Lang coefficients (5.2, 5.3)**: the algebraicity, size and Liouville bound for Taylor coefficients at `s · y`. With 2.1 and 3.2 done, they wait only on 3.3.
- **The `p`-adic argument (8.7(c), 8.8–8.10)**: Baker's Lemma 6 on the separation of frequencies, the extrapolation induction and the choice of parameters. They also need 8.1 and the derivative relation of 8.6.
- **The rest of 6.4**: the principal-branch form and the quotient-of-logarithms form should follow from the branch-free theorem without the criterion. Corollaries 6.1–6.3 wait on 5.7.
