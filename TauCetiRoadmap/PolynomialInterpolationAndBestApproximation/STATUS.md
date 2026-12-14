<!--tauceti-status:v1 {"roadmap":"PolynomialInterpolationAndBestApproximation","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the bound (2/π) log n + 3 on the Lebesgue constant of the Chebyshev points (3.3)","state":"partial"},{"id":"Layer 4","remaining":"Bernstein's inequality for trigonometric polynomials (4.1), then the algebraic Bernstein (4.2) and Markov (4.3) inequalities","state":"untouched"},{"id":"Layer 5","remaining":"Jackson's theorem Eₙ(f) ≤ 6 ω(f, (b − a)/(2n)) (5.2)","state":"partial"}],"readme_sha":"4b8cbcb82f977b3cab835a87967ea75459628e1c25e38faaf9ff73d431eaf442","roadmap":"PolynomialInterpolationAndBestApproximation","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: PolynomialInterpolationAndBestApproximation

This file documents the status of the PolynomialInterpolationAndBestApproximation roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the five layers are done: the interpolation error (Layer 1) and best uniform approximation (Layer 2), including Chebyshev's alternation theorem. Layers 3 and 5 are partial. Each lacks one target: the Lebesgue constant of the Chebyshev points in Layer 3 and Jackson's theorem in Layer 5. Layer 4, the inequalities of Bernstein and Markov, has not begun.

### Named results

- **Chebyshev's alternation theorem** — for a < b, a polynomial p of degree at most n minimises the uniform distance to a continuous f on [a, b] exactly when f − p attains its norm with alternating signs at n + 2 increasing points ([`norm_sub_eq_bestApproxError_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.norm_sub_eq_bestApproxError_iff)). The best approximation is also unique ([`existsUnique_bestApprox`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.existsUnique_bestApprox)).
- **Cauchy's interpolation error formula** — if f is N times continuously differentiable on [a, b] and p interpolates it at N distinct nodes, then f(x) − p(x) = f⁽ᴺ⁾(ξ)/N! · ∏(x − xᵢ) for some ξ in [a, b] ([`exists_sub_eval_interpolate_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/InterpolationError.html#TauCeti.exists_sub_eval_interpolate_eq)).
- **Interpolation at the Chebyshev points** — at the n + 1 zeros of T_{n+1}, the interpolation error on [−1, 1] is at most M/(2ⁿ (n + 1)!) when |f⁽ⁿ⁺¹⁾| ≤ M, and x^{n+1} attains the bound ([`abs_sub_eval_interpolate_chebyshevRoot_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Interpolation.html#TauCeti.abs_sub_eval_interpolate_chebyshevRoot_le)).
- **Lebesgue's inequality** — interpolation at n + 1 or more distinct nodes is within a factor 1 + Λ of the best approximation: ‖f − p‖ ≤ (1 + Λ) Eₙ(f) ([`norm_sub_interpolate_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant.html#TauCeti.norm_sub_interpolate_le)).
- **Popoviciu's estimate** — the Bernstein polynomials of a continuous f on [0, 1] satisfy ‖Bₙ f − f‖ ≤ (3/2) ω(f, 1/√n) ([`norm_bernsteinApproximation_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bernstein.html#TauCeti.norm_bernsteinApproximation_sub_le)).

### Notable definitions and infrastructure

- **The error of best approximation** Eₙ(f) is the uniform distance from f to the polynomials of degree at most n on [a, b] ([`bestApproxError`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.bestApproxError)). Those polynomials are known to form a Haar space ([`isHaarSpace_polyDegLE`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.isHaarSpace_polyDegLE)). Lebesgue's inequality is stated in terms of Eₙ(f), and Jackson's theorem will be too.
- **The Lebesgue constant** Λ is the supremum on [a, b] of the sum of the absolute values of the Lagrange basis polynomials ([`lebesgueConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant.html#TauCeti.lebesgueConstant)). It is identified as the norm of interpolation as an operator on C([a, b]) ([`norm_interpolate_le_and_exists_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/LebesgueConstant.html#TauCeti.norm_interpolate_le_and_exists_eq)).
- **The modulus of continuity** ω(f, δ) is defined on pseudometric spaces ([`modulusOfContinuity`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/ModulusOfContinuity.html#TauCeti.modulusOfContinuity)). It comes with the scaling inequality ω(f, λδ) ≤ (1 + λ) ω(f, δ) on compact convex domains, which is the input Jackson's theorem needs.

### Roadmap coverage

Layers 1 and 2 are done. Every numbered target is proved, from the error formula through interpolation at the Chebyshev points (1.1–1.3), and from Eₙ(f) through de la Vallée-Poussin's bound, the alternation theorem, and existence and uniqueness (2.1–2.4). The worked values in Layer 2's examples, such as E₁(x²) = 1/2, do not appear in the library. Layer 3 is partial: the definitions (3.1) and Lebesgue's inequality (3.2) are proved, but the (2/π) log n + 3 bound for the Chebyshev points (3.3) is not. Layer 5 is partial: the modulus of continuity with its scaling inequality (5.1) and Popoviciu's estimate (5.3) are proved, but Jackson's theorem (5.2) is not. Layer 4 is untouched. The library does have an L² Bernstein inequality for trigonometric polynomials ([`bernstein_fourierPoly`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/Bernstein.html#TauCeti.bernstein_fourierPoly)), but it is not the sup-norm inequality the roadmap asks for.

## The frontier

- **Jackson's theorem (5.2)** — Eₙ(f) ≤ 6 ω(f, (b − a)/(2n)). Both the error of best approximation and the modulus of continuity with its scaling inequality are in place. What remains is the convolution with the nonnegative trigonometric kernel and the transfer back to [a, b] through x = cos θ.
- **The Lebesgue constant of the Chebyshev points (3.3)** — Λ ≤ (2/π) log n + 3 on [−1, 1]. The Lebesgue constant and the Chebyshev points are both defined. What remains is the cotangent estimate of the Lagrange basis in the angle variable and the harmonic-number bound.
- **Bernstein's inequality for trigonometric polynomials (4.1)** — |t′| ≤ n M when |t| ≤ M and t has degree at most n. Neither the roadmap's real trigonometric polynomials (`trigPoly`) nor the zero-counting argument is in the library yet.
- **Bernstein's and Markov's inequalities for algebraic polynomials (4.2–4.3)** — √(1 − x²)|p′(x)| ≤ n M and |p′| ≤ n² M on [−1, 1]. Both wait on 4.1, and Markov's inequality also uses interpolation at the zeros of T n.
- **Worked examples** — E₁(x²) = 1/2, E₀(exp) = sinh 1, and the Lebesgue constants of small sets of nodes. These are checks, not theorems, and none is in the library yet.
