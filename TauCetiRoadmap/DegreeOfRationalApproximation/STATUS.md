<!--tauceti-status:v1 {"roadmap":"DegreeOfRationalApproximation","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the alternant lower bound with defect, evenness of best approximations to even functions and the substitution x ↦ x²","state":"untouched"},{"id":"Layer 3","remaining":"Braess's upper bound E_(n+1,n)(|x|) ≤ 6n e^(−π√n + 7) for n ≥ 3 (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"Meinardus's asymptotics E_mn(e^x) on [−1, 1] (§4.2)","state":"partial"},{"id":"Layer 5","remaining":"Schönhage's theorem for E_0n(e^(−x)) and Newman's lower bound E_nn(e^(−x)) ≥ 54^(−n)/2","state":"partial"}],"readme_sha":"45d84fff63649ccbd8fc8f77616539a5057fdeace513309d7135ca543e988c28","roadmap":"DegreeOfRationalApproximation","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: DegreeOfRationalApproximation

This file documents the status of the DegreeOfRationalApproximation roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Newman's theorem for |x| is now proved on both sides, and Perron's integrals give the exact Padé remainder. From them come two of the half-line rates for e^(−x). The Layer 2 tools (the alternant bound and the substitution x ↦ x²) have not begun. Braess's sharp exponent, Meinardus's asymptotics, Schönhage's theorem and Newman's geometric lower bound are also still open.

### Named results

- **Newman's theorem for |x|** — rational functions of type (n, n) approximate |x| on [−1, 1] with an error that is root-exponentially small, with upper and lower bounds of that kind. Newman's function gives the [upper rate](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Newman.html#TauCeti.infDist_abs_rationalSet_self_le) and [approximates |x| within 3e^(−√n)](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Newman.html#TauCeti.abs_abs_sub_newmanFun_le). The [lower bound e^(−π√(n+1))](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/AbsLowerBound.html#TauCeti.exp_neg_pi_sqrt_succ_le_infDist_abs) also holds in a [type-(m, n) form](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/AbsLowerBound.html#TauCeti.exp_neg_pi_sqrt_max_le_infDist_abs).
- **Braess's lemma** — a nonzero real polynomial p of degree at most n ≥ 1 has |x p(−x)/p(x)| > e^(−π√n) somewhere on [e^(−π√n), 1]. The proof bounds a logarithmic mean and uses ∫₀^∞ log|(1 + t)/(1 − t)| dt/t = π²/2 ([exists_exp_neg_pi_sqrt_lt_abs](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/ReflectionQuotient.html#TauCeti.exists_exp_neg_pi_sqrt_lt_abs)).
- **Perron's integrals with the exact remainder** — scaled by (m + n)!, the Padé polynomials of e^z are Gamma-type integrals ([numerator](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade/Integral.html#TauCeti.factorial_mul_eval_padeNum_eq_integral)). The remainder is e^z q(z) − p(z) = (−1)ⁿ z^(m+n+1) ∫₀¹ uⁿ (1 − u)ᵐ e^(uz) du ([factorial_mul_exp_mul_eval_padeDen_sub_eval_padeNum](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade/Integral.html#TauCeti.factorial_mul_exp_mul_eval_padeDen_sub_eval_padeNum)).
- **Geometric rates for e^(−x) on [0, ∞)** — the reciprocal Taylor sections are [within 2^(−n)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/PartialSums/Reciprocal.html#TauCeti.abs_exp_neg_sub_inv_sum_le). The (m, 3m) Padé approximants are [within 3^(−3m)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade/HalfLine.html#TauCeti.norm_exp_neg_sub_pade_le), so E_nn(e^(−x)) ≤ 3^(−n) whenever 3 divides n.
- **The exact order of Eₙ(|x|)** — 1/(4π) ≤ n Eₙ(|x|) ≤ 2/π for n ≥ 1. This is the polynomial benchmark that Newman's rate beats ([one_div_four_mul_pi_le_mul_bestApproxError_abs](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Abs.html#TauCeti.one_div_four_mul_pi_le_mul_bestApproxError_abs), [mul_bestApproxError_abs_le_two_div_pi](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Abs.html#TauCeti.mul_bestApproxError_abs_le_two_div_pi)).

### Notable definitions and infrastructure

- **Pole-free rational functions on an interval.** [rationalSet](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Basic.html#TauCeti.rationalSet), built on [IsRationalOn](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Basic.html#TauCeti.IsRationalOn), lets E_mn(f) on [a, b] be stated as a distance. It also recognizes quotients of polynomials that are not in lowest terms, which is how Newman's function enters it.
- **The error on the half-line.** [expDecayError](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/RationalDecay.html#TauCeti.expDecayError) is the infimum of pointwise bounds over pole-free rational functions of type (m, n) on [0, ∞). The [degree reduction](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/RationalDecay.html#TauCeti.expDecayError_le_pred_and_le_two_mul) E_nn ≤ E_(n−1,n) ≤ 2E_nn is proved, and all of Layer 5's rates are stated in terms of this infimum.
- **The quotient form x (p(x) − p(−x))/(p(x) + p(−x)).** [exists_mem_rationalSet_eq_mul_sub_div_add](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/Rational/Newman.html#TauCeti.exists_mem_rationalSet_eq_mul_sub_div_add) places this quotient in type (n + 1, n) for any real p of degree at most n. That is the input Braess's knots need.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 3** is done except for §3.4, Braess's E_(n+1,n)(|x|) ≤ 6n e^(−π√n + 7). Its lower bound does not use the evenness results of §2.2.
- **Layer 4** has §4.1 done; §4.2, Meinardus's asymptotics, is open.
- **Layer 5** is partial. Done: §5.1, the Taylor-section half of §5.2, all of §5.3 and the degree reduction of §5.4. Open: Schönhage's theorem and Newman's lower bound 54^(−n)/2.
- **Layer 2** is untouched apart from its inputs: `rationalSet` and the defect [RatFunc.rationalDefect](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/Defect.html#RatFunc.rationalDefect) are in place. The tree index has no rational alternant lower bound, no evenness of best approximations and no substitution x ↦ x².

## The frontier

- **Newman's lower bound E_nn(e^(−x)) ≥ 54^(−n)/2 (§5.4).** It needs only `expDecayError` and the degree reduction, both proved, plus the finite-difference argument of Blatt and Braess.
- **Braess's exponent π (§3.4).** The quotient form and its membership in `rationalSet` are in place. What remains is the knot construction and the estimate |x P(−x)/P(x)| ≤ n e^(−π√n + 4.2).
- **Schönhage's theorem (§5.2).** Its inputs are in the tree: [Haar-space alternation](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Alternation.html#TauCeti.norm_sub_eq_infDist_iff_equioscillates) and [Laguerre orthogonality](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Laguerre.html#TauCeti.OrthogonalPolynomials.isOrthogonal_laguerre). The theorem itself, 1/(12√(n + 3/2)) ≤ 3ⁿ E_0n(e^(−x)) ≤ √2, is not.
- **The rational alternant lower bound (§2.1).** It is a rational analogue of the Haar-space [de la Vallée Poussin bound](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace/Alternation.html#TauCeti.inf'_abs_le_infDist_of_isHaarSpace) with the defect, and Meinardus's asymptotics (§4.2) wait on it.
- **Evenness and the substitution x ↦ x² (§2.2).** These would turn the |x| bounds into bounds for √x on [0, 1]. They need the uniqueness of best rational approximation from ChebyshevSeriesAndRationalApproximation, which was not checked here.
