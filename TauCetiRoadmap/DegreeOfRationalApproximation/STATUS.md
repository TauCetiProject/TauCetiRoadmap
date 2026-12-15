<!--tauceti-status:v1 {"roadmap":"DegreeOfRationalApproximation","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Rivlin's coefficient bound (§1.2); Chebyshev projection error of |x| and the lower bound Eₙ(|x|) ≥ 1/(2π(2n − 1)) (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"alternant lower bound with defect, evenness of best approximations, substitution x ↦ x²; needs rationalSet","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"45d84fff63649ccbd8fc8f77616539a5057fdeace513309d7135ca543e988c28","roadmap":"DegreeOfRationalApproximation","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: DegreeOfRationalApproximation

This file documents the status of the DegreeOfRationalApproximation roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just started. The de la Vallée Poussin mean of §1.1, with its constants 3 and 4, is proved. The rest of Layer 1 (Rivlin's coefficient bound and the order 1/n for |x|) is open, and nothing has landed in Layers 2–5: no rational lower bounds, no Newman's theorem, no Padé or exponential bounds.

### Named results

- **Near-best approximation by the de la Vallée Poussin mean.** For every continuous f on [−1, 1], |f − τ₂ₙ₋₁(f)| ≤ 4Eₙ(f) pointwise. This is the estimate that turns the mean into a lower bound for Eₙ(|x|). See [abs_sub_valleePoussinMean_le](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ValleePoussin.html#TauCeti.abs_sub_valleePoussinMean_le).
- **The bound 3M for the mean.** If |f| ≤ M on [−1, 1], every de la Vallée Poussin mean is bounded by 3M there. This is Rivlin's constant, not the true operator norm 1.4360. See [norm_valleePoussinMean_le](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ValleePoussin.html#TauCeti.norm_valleePoussinMean_le).
- **Reproduction of low-degree polynomials.** For n ≥ 1 the mean fixes every polynomial of degree at most n. See [valleePoussinMean_eval_of_degree_le](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ValleePoussin.html#TauCeti.valleePoussinMean_eval_of_degree_le).

### Notable definitions and infrastructure

- **The de la Vallée Poussin mean.** It averages the Chebyshev projections of degrees n through 2n − 1. It is defined for arbitrary functions, is always continuous and is a polynomial of degree at most 2n − 1, so it can be fed straight into best-approximation errors. See [valleePoussinMean](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ValleePoussin.html#TauCeti.valleePoussinMean).
- **The nonnegative Fejér kernel.** The factor 3 rests on the nonnegativity of the unnormalized Fejér cosine kernel, which is now available on its own. See [Real.fejer_cos_sum_nonneg](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/FejerSum.html#Real.fejer_cos_sum_nonneg).

### Roadmap coverage

Layer 1 is partial: §1.1 is done, in the form of separate theorems for reproduction, the bound 3M and the bound 4Eₙ(f), not as the single combined statement of `Suggested.lean`. Two parts are open. One is Rivlin's coefficient bound (π/4)|aₙ₊₁(f)| ≤ Eₙ(f) of §1.2. The other is §1.3 for |x|: the projection error 2/(π(2⌊n/2⌋ + 1)) and the lower bound Eₙ(|x|) ≥ 1/(2π(2n − 1)). Layers 2 (the alternant lower bound, evenness and the substitution x ↦ x²), 3 (Newman's function, Braess's lemma and the bounds e^(−π√(n+1)) and 6n e^(−π√n + 7)), 4 (Perron's integrals and Meinardus's asymptotics) and 5 (the error on [0, ∞), Schönhage's theorem, the (m, 3m) Padé bound and the bound 54^(−n)/2) are untouched. A search of the tree index finds none of their named targets.

## The frontier

- **The lower bound Eₙ(|x|) ≥ 1/(2π(2n − 1)).** This is the nearest target. With the 4Eₙ bound in place, what remains is to compute the Chebyshev coefficients of |x| and the values sₖ(0) = 2/(π(2⌊k/2⌋ + 1)), then average them at x = 0.
- **Rivlin's coefficient bound and the projection error for |x|.** Both of §1.2 and §1.3 are open. The exact projection error also needs the Chebyshev series of a Lipschitz function to converge to it. A search of the index found no such convergence theorem.
- **The rational-function layer of Layer 2.** The defect is present as [RatFunc.rationalDefect](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/Defect.html#RatFunc.rationalDefect). However, the index has no `rationalSet` or `IsRationalOn`: the pole-free rational functions of type (m, n) through which E_mn is posed. All of Layers 2–4 and the alternant lower bound wait on them, or on the local copies the roadmap prescribes.
- **Braess's lemma (§3.2).** It needs only polynomial roots and logarithmic integrals, not the rational-function setup, so it could be started independently. It is not in the index.
- **Perron's integrals (§4.1).** The Padé polynomials `padeNum` and `padeDen` of e^z are not in the index; only a general power-series Padé construction is. §4.1, and with it the reciprocal Taylor sections, the (m, 3m) bound and Meinardus's asymptotics, waits on them.
