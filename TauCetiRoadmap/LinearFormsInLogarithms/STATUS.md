<!--tauceti-status:v1 {"roadmap":"LinearFormsInLogarithms","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"Schwarz's lemma for Cartesian products (1.6)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the field of the data (3.3), Siegel's lemma with a constant (3.5), and 3.1 under its own name","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"coefficient sizes and Liouville bound (5.2, 5.3), the argument (5.5), parameters (5.6) and Corollary 4.2 (5.7)","state":"partial"},{"id":"Layer 6","remaining":"6.1, 6.2, Hermite-Lindemann (6.3), and the principal-branch and quotient-of-logarithms forms of 6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.1 (not established here), the derivative relation of 8.6, Baker's Lemma 6 (8.7(c)), and 8.8-8.10","state":"partial"}],"readme_sha":"b6271aa412fbb99426f13f9c7e6dacbcd810c221798fead5c76e62a76eb53467","roadmap":"LinearFormsInLogarithms","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: LinearFormsInLogarithms

This file documents the status of the LinearFormsInLogarithms roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analytic foundations are finished: multi-index power series, exponential polynomials and Waldschmidt's auxiliary function (Layers 0, 2 and 4) are done, and the polydisc estimates are done except for Schwarz's lemma for Cartesian products. The Schneider–Lang criterion has its auxiliary function but not its argument, and the `p`-adic Baker layer has most of its tools but not its proof. Baker's theorem over `ℂ` has not begun.

### Named results

- **Waldschmidt's Proposition 4.10, the auxiliary function** — [`exists_ne_zero_int_norm_sum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Transcendental/AuxiliaryFunction.html#TauCeti.exists_ne_zero_int_norm_sum_le): when a counting inequality holds, functions bounded on a polydisc have a combination with integer coefficients, bounded and not all zero, that is very small on a smaller polydisc.
- **The Gelfond–Schneider theorem** — `TauCeti.transcendental_exp_mul`: if `x ≠ 0`, `exp x` is algebraic and `b` is algebraic and irrational, then `exp (b x)` is transcendental. This is the branch-free statement of 6.4, proved by Gelfond's one-variable method rather than from the criterion.
- **The Thue–Siegel lemma** — [`exists_ne_zero_int_vec_norm_le_of_pow_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ThueSiegel.html#TauCeti.ThueSiegel.exists_ne_zero_int_vec_norm_le_of_pow_le): when a pigeonhole count allows, finitely many complex linear forms are simultaneously small at a nonzero integer vector of bounded size.
- **Linear independence of exponential polynomials** — [`eq_zero_of_sum_eval_mul_cexp`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ExpPolynomial/LinearIndependence.html#TauCeti.eq_zero_of_sum_eval_mul_cexp): if `∑ P_w(z) exp(w · z)` vanishes on all of `ℂⁿ` and the frequencies are distinct, every polynomial `P_w` is zero.
- **Truncated Taylor interpolation** — [`norm_sub_partialSum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PowerSeries/TaylorRemainder.html#HasFPowerSeriesOnBall.norm_sub_partialSum_le): a function bounded by `M` on a ball of radius `R` differs from its Taylor polynomial of degree `< T` by at most `(1 + T) M (‖z‖ / R) ^ T`. This is Waldschmidt's Lemma 4.13 in any Banach space, with `1 + T` in place of `1 + √T`.

### Notable definitions and infrastructure

- **Multi-index Taylor coefficients** — [`mvTaylorCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/MultiIndex/TaylorCoeff.html#TauCeti.mvTaylorCoeff) is the coefficient of `(z - x) ^ α`. It now has Waldschmidt's Lemma 4.9 for exponential monomials, so the Schneider–Lang coefficients can be computed in it.
- **The Schneider–Lang auxiliary function** — [`auxiliaryFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Transcendental/SchneiderLang/Auxiliary.html#TauCeti.SchneiderLang.auxiliaryFunction) is the linear map from coefficient vectors to `F_p`. It comes with entireness, its growth bound, Proposition 4.10 applied to it, and a nonzero Taylor coefficient at the origin when the frequencies are distinct.
- **The operator `(D + c) ^ m`** — [`expDerivFactor`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/ExpDerivFactor.html#Polynomial.expDerivFactor) turns derivatives of `Q (X) exp (ψ X)` into polynomial arithmetic with ultrametric coefficient bounds, which is what Baker's `p`-adic auxiliary series is built from.

### Roadmap coverage

Layers 0, 2 and 4 are done. Layer 1 is done except for Schwarz's lemma for Cartesian products (1.6). Layer 3 has sizes (3.2) and the Thue–Siegel lemma (3.4). Liouville's inequality (3.1) is a special case of the 3.2 form but is not established under its own name, and the field of the data (3.3) and Siegel's lemma with a constant (3.5) are not established. Layer 5 is partial: 5.1 is done and 5.4 holds with distinct frequencies as a hypothesis, while 5.2, 5.3 and 5.5–5.7 are absent. Layer 6 is partial only through the branch-free 6.4. Layer 8 has 8.2–8.5 and Baker's Lemmas 2 and 3 from 8.7, along with the evaluation formula of the diagonal series of 8.6. The supplied material does not establish 8.1, and Lemma 6 and 8.8–8.10 are absent. Layer 7 is untouched.

## The frontier

- **Schwarz's lemma for Cartesian products (1.6)** — the bound for `f` vanishing to order `m` on a grid of points. All of its prerequisites (0.5 and 1.1–1.3) are now in place, and the Schneider–Lang argument (5.5) needs it.
- **The field of the data and Siegel's lemma with a constant (3.3, 3.5)** — both need only Mathlib. Baker's Lemma 2 already produces a constant depending only on `K`, but the standalone 3.5 is not established here. Layer 5 needs 3.3, and 8.10 needs both.
- **Sizes of the Schneider–Lang coefficients (5.2, 5.3)** — the algebraicity, size and Liouville bound for Taylor coefficients at `s · y`. With 2.1 and 3.2 done, they wait only on 3.3.
- **The `p`-adic argument (8.7(c), 8.8–8.10)** — Baker's Lemma 6 on the separation of frequencies, the extrapolation induction and the choice of parameters. Everything else they use from the layer is in place apart from 8.1 and the derivative relation of 8.6.
- **The rest of 6.4** — the principal-branch form and the quotient-of-logarithms form should follow from the branch-free theorem without the criterion. Corollaries 6.1–6.3 wait on 5.7.
