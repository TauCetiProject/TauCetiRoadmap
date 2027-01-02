<!--tauceti-status:v1 {"roadmap":"DegreeOfRationalApproximation","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"evenness of best rational approximations to even functions and the substitution x ↦ x² (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"Braess's upper bound E_(n+1,n)(|x|) ≤ 6n e^(−π√n + 7) for n ≥ 3 (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"Meinardus's asymptotics E_mn(e^x) on [−1, 1] (§4.2)","state":"partial"},{"id":"Layer 5","remaining":"Schönhage's theorem 1/(12√(n + 3/2)) ≤ 3ⁿ E_0n(e^(−x)) ≤ √2 and the root asymptotics (§5.2)","state":"partial"}],"readme_sha":"f9b8f594985ebf08105a765a6cf4aa5219f9a545a656cdd3b51ffa759c48e29b","roadmap":"DegreeOfRationalApproximation","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: DegreeOfRationalApproximation

This file documents the status of the DegreeOfRationalApproximation roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Newman's theorem for |x| holds on both sides, and on the half-line e^(−x) now has geometric bounds from above and from below. Each of Layers 2–5 still lacks one named target: evenness and the substitution x ↦ x², Braess's exponent π, Meinardus's asymptotics and Schönhage's theorem.

### Named results

- **Newman's theorem for |x|** — the best rational approximation of |x| on [−1, 1] of type (n, n) has root-exponentially small error, between [e^(−π√(n+1))](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/AbsLowerBound.html#TauCeti.exp_neg_pi_sqrt_succ_le_infDist_abs) and Newman's [upper rate](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Newman.html#TauCeti.infDist_abs_rationalSet_self_le). The upper rate comes from Newman's function, which [approximates |x| within 3e^(−√n)](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Newman.html#TauCeti.abs_abs_sub_newmanFun_le).
- **Newman's geometric lower bound for e^(−x)** — with the constant of Blatt and Braess, no rational function of type (m, n) approximates e^(−x) on [0, ∞) better than 54^(−n)/2, whatever m ([half_mul_inv_pow_le_expDecayError](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/RationalDecay/LowerBound.html#TauCeti.half_mul_inv_pow_le_expDecayError)). Together with the (m, 3m) Padé bound below, this pins E_nn(e^(−x)) between two geometric rates.
- **Braess's lemma** — a nonzero real polynomial p of degree at most n ≥ 1 has |x p(−x)/p(x)| > e^(−π√n) somewhere on [e^(−π√n), 1]. This is the engine of the |x| lower bound ([exists_exp_neg_pi_sqrt_lt_abs](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/ReflectionQuotient.html#TauCeti.exists_exp_neg_pi_sqrt_lt_abs)).
- **Perron's integrals and the half-line rates** — scaled by (m + n)!, the Padé remainder of e^z is (−1)ⁿ z^(m+n+1) ∫₀¹ uⁿ (1 − u)ᵐ e^(uz) du ([factorial_mul_exp_mul_eval_padeDen_sub_eval_padeNum](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade/Integral.html#TauCeti.factorial_mul_exp_mul_eval_padeDen_sub_eval_padeNum)). On [0, ∞) it gives the reciprocal Taylor sections within 2^(−n) and the (m, 3m) approximants [within 3^(−3m)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade/HalfLine.html#TauCeti.norm_exp_neg_sub_pade_le).
- **The exact order of Eₙ(|x|)** — 1/(4π) ≤ n Eₙ(|x|) ≤ 2/π for n ≥ 1, the polynomial benchmark that Newman's rate beats ([one_div_four_mul_pi_le_mul_bestApproxError_abs](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Abs.html#TauCeti.one_div_four_mul_pi_le_mul_bestApproxError_abs)).

### Notable definitions and infrastructure

- **de la Vallée Poussin's lower bound for rational approximation.** If f − r alternates in sign at enough points, where r is a pole-free rational function of type (m, n) with defect d, the errors there bound E_mn(f) from below ([le_infDist_rationalSet_of_alternating](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/ValleePoussin.html#TauCeti.le_infDist_rationalSet_of_alternating)). It is the lower-bound half that Meinardus's asymptotics need. An [abstract version](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/ValleePoussin.html#TauCeti.le_infDist_of_alternating) works for any set of approximants.
- **Pole-free rational functions on an interval.** [rationalSet](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Basic.html#TauCeti.rationalSet) lets E_mn(f) be stated as a distance. It accepts quotients that are not in lowest terms, which is how Newman's function and the quotient form x (p(x) − p(−x))/(p(x) + p(−x)) [enter it](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Newman.html#TauCeti.exists_mem_rationalSet_eq_mul_sub_div_add).
- **The error on the half-line.** [expDecayError](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/RationalDecay/Basic.html#TauCeti.expDecayError) is an infimum of pointwise bounds on [0, ∞). Every Layer 5 rate, and the degree reduction E_nn ≤ E_(n−1,n) ≤ 2E_nn, is stated through it.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. §2.1, the alternant lower bound with the defect, is done. §2.2 is open: the tree index has no evenness of best approximations to even functions and no substitution x ↦ x².
- **Layer 3** is done except for §3.4, Braess's E_(n+1,n)(|x|) ≤ 6n e^(−π√n + 7) for n ≥ 3. The lower bound of §3.3 was proved without §2.2.
- **Layer 4** has §4.1 done. §4.2, Meinardus's asymptotics, is open.
- **Layer 5** is done except for Schönhage's theorem in §5.2 and the root asymptotics that follow from it. §5.1, the Taylor-section bound, §5.3 and all of §5.4 are proved.

## The frontier

- **Meinardus's asymptotics (§4.2).** Both of its inputs, Perron's remainder and the rational alternant bound, are now in the tree. What remains is Newman's product u(x) on |z| = 1/2, the shifted Padé point, and the winding-number count that gives an alternant of length m + n + 2.
- **Braess's exponent π (§3.4).** The quotient form and its membership in `rationalSet` are in place. What remains is the knot construction and the estimate |x P(−x)/P(x)| ≤ n e^(−π√n + 4.2).
- **Schönhage's theorem (§5.2).** The theorem 1/(12√(n + 3/2)) ≤ 3ⁿ E_0n(e^(−x)) ≤ √2 is not in the tree. Its inputs are: [Haar-space alternation](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Alternation.html#TauCeti.norm_sub_eq_infDist_iff_equioscillates) and [Laguerre orthogonality](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Laguerre.html#TauCeti.OrthogonalPolynomials.isOrthogonal_laguerre).
- **Evenness and the substitution x ↦ x² (§2.2).** These would carry the |x| bounds over to √x on [0, 1]. They need uniqueness of best rational approximation from ChebyshevSeriesAndRationalApproximation 7.2. This report did not check whether that is in the tree.
