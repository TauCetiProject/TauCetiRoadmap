<!--tauceti-status:v1 {"roadmap":"PolynomialInterpolationAndBestApproximation","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bound M/(2ⁿ (n + 1)!) for interpolation at the Chebyshev points (1.3)","state":"partial"},{"id":"Layer 2","remaining":"Chebyshev's alternation theorem (2.3) and uniqueness of the best approximation (second half of 2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"4b8cbcb82f977b3cab835a87967ea75459628e1c25e38faaf9ff73d431eaf442","roadmap":"PolynomialInterpolationAndBestApproximation","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PolynomialInterpolationAndBestApproximation

This file documents the status of the PolynomialInterpolationAndBestApproximation roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two layers that depend on no other layer are both partly done. Layer 1 has Cauchy's interpolation error formula and the node polynomial of the Chebyshev points, but not the error bound at those points. Layer 2 has the error of best approximation, de la Vallée-Poussin's lower bound and the existence of best approximations, but not Chebyshev's alternation theorem or uniqueness. No targets from Layers 3–5 (Lebesgue constants, the inequalities of Bernstein and Markov, Jackson's theorem) appear in the library under the roadmap's names.

### Named results

- **Cauchy's interpolation error formula** — if f is N times continuously differentiable on [a, b] and p interpolates it at N distinct nodes there, then f(x) − p(x) = f⁽ᴺ⁾(ξ)/N! · ∏(x − xᵢ) for some ξ in [a, b] ([`exists_sub_eval_interpolate_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/InterpolationError.html#TauCeti.exists_sub_eval_interpolate_eq)).
- **The node polynomial of the Chebyshev points** — the node polynomial of the n + 1 zeros of T_{n+1} is T_{n+1}/2ⁿ, so its absolute value on [−1, 1] is at most 2⁻ⁿ ([`nodal_chebyshevRoot`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Nodal.html#TauCeti.nodal_chebyshevRoot), [`abs_eval_nodal_chebyshevRoot_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Nodal.html#TauCeti.abs_eval_nodal_chebyshevRoot_le)).
- **De la Vallée-Poussin's lower bound** — if f − p alternates strictly in sign at n + 2 increasing points of [a, b], then the best-approximation error Eₙ(f) is at least the smallest of the values |f(xᵢ) − p(xᵢ)| ([`inf'_abs_le_bestApproxError`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.inf'_abs_le_bestApproxError)).
- **Existence of best uniform approximations** — every continuous f on [a, b] has a polynomial of degree at most n whose distance from f in the uniform norm is exactly Eₙ(f) ([`exists_norm_sub_eq_bestApproxError`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.exists_norm_sub_eq_bestApproxError)).

### Notable definitions and infrastructure

- **The error of best approximation** Eₙ(f) is the uniform distance from f to the space of polynomials of degree at most n on [a, b]. It is [`bestApproxError`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.bestApproxError), built on [`polyDegLE`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/BestApproximation.html#TauCeti.polyDegLE), which the library knows is finite-dimensional. Lebesgue's inequality in Layer 3 and Jackson's theorem in Layer 5 are both stated in terms of it.
- **Nearest points in finite-dimensional subspaces** — over a locally compact field, the distance to a finite-dimensional subspace is attained ([`Submodule.exists_infDist_eq_dist_of_finiteDimensional`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/FiniteDimension/InfDist.html#Submodule.exists_infDist_eq_dist_of_finiteDimensional)). Existence of best approximations follows from it.
- **Sign changes force roots** — a polynomial that alternates strictly in sign at m + 1 increasing points has at least m roots ([`Polynomial.le_card_roots_of_eval_mul_eval_neg`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/IVT.html#Polynomial.le_card_roots_of_eval_mul_eval_neg)). This is the counting step behind de la Vallée-Poussin's bound and the uniqueness argument.

### Roadmap coverage

Layer 1 is partial. The error formula (1.1) and the Chebyshev points with their node polynomial (1.2, [`chebyshevRoot`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Roots.html#TauCeti.chebyshevRoot)) are proved, but the bound M/(2ⁿ (n + 1)!) for interpolation at the Chebyshev points (1.3) is missing. Layer 2 is partial. The definition (2.1), de la Vallée-Poussin's bound (2.2) and the existence half of 2.4 are proved, while the alternation theorem (2.3), the uniqueness half of 2.4 and the worked values such as E₁(x²) = 1/2 are not. Layers 3, 4 and 5 are untouched.

## The frontier

- **Interpolation at the Chebyshev points (1.3)** — both ingredients are in place: Cauchy's formula and the 2⁻ⁿ bound on the node polynomial. Proving `abs_sub_eval_interpolate_chebyshevRoot_le` means instantiating the formula at those nodes and bounding the derivative by M, which closes Layer 1.
- **Chebyshev's alternation theorem (2.3)** — sufficiency follows from de la Vallée-Poussin's bound. Necessity still needs the perturbation argument: split [a, b] using uniform continuity, group the extremal points into runs of equal sign, and subtract a small polynomial with the opposite sign pattern.
- **Uniqueness of the best approximation (2.4)** — existence is done. Uniqueness averages two best approximations and applies the alternation theorem, so it waits on 2.3.
- **Lebesgue functions and Lebesgue's inequality (3.1–3.2)** — the definitions need only Lagrange's basis. The inequality ‖f − p‖ ≤ (1 + Λ) Eₙ(f) is no longer blocked, since Eₙ(f) now exists. The (2/π) log n + 3 bound for the Chebyshev points (3.3) can also use the Chebyshev points from Layer 1.
- **Bernstein, Markov and Jackson (Layers 4–5)** — none of these targets has been started. Layer 4 depends on no other layer, starting with Bernstein's inequality for trigonometric polynomials. Jackson's theorem also needs a modulus of continuity on [a, b]. The library's existing file of that name does not define it.
