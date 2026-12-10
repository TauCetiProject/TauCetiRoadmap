<!--tauceti-status:v1 {"roadmap":"LaguerreJacobi","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Jacobi product bases exists_hilbertBasis_pi_jacobiMeasure and exists_hilbertBasis_pi_jacobiFunction","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"f79de7e2d92ee011fdfdcd5a37d1625df95a9120488a97654e2607bb9976cf16","roadmap":"LaguerreJacobi","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: LaguerreJacobi

This file documents the status of the LaguerreJacobi roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both one-variable families are complete, from the polynomials through their orthogonality relations to both `L²` Hilbert bases each. The tensor layer has its Laguerre half but not its Jacobi half. Work has not begun on the classical specializations (Legendre, Gegenbauer and the Chebyshev check).

### Named results

- **The Jacobi orthogonality relation** — for `α, β > -1`, `∫₋₁¹ Pₘ^{(α,β)} Pₙ^{(α,β)} (1-x)^α (1+x)^β dx = δₘₙ hₙ`, with `hₙ` a single positive sequence that remains valid at the `0/0` edge `n = 0`, `α + β = -1` ([`Polynomial.integral_jacobi_mul_jacobi_jacobiMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Orthogonality.html#Polynomial.integral_jacobi_mul_jacobi_jacobiMeasure)).
- **The Laguerre orthogonality relation** — for real `α > -1`, `∫₀^∞ Lₘ^{(α)} Lₙ^{(α)} x^α e^{-x} dx = δₘₙ Γ(n+α+1)/n!` ([`Polynomial.integral_laguerre_mul_laguerre_laguerreMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/Orthogonality.html#Polynomial.integral_laguerre_mul_laguerre_laguerreMeasure)).
- **The one-variable Hilbert bases** — for each family, the normalized polynomials form a Hilbert basis of `L²` of the weighted measure, and multiplying them by the square root of the weight gives a Hilbert basis of the unweighted `L²` of the interval: Jacobi ([`Polynomial.exists_hilbertBasis_jacobiMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/HilbertBasis.html#Polynomial.exists_hilbertBasis_jacobiMeasure), [`Polynomial.exists_hilbertBasis_jacobiFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/HilbertBasis.html#Polynomial.exists_hilbertBasis_jacobiFunction)) and Laguerre ([`Polynomial.exists_hilbertBasis_laguerreMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/HilbertBasis.html#Polynomial.exists_hilbertBasis_laguerreMeasure), [`Polynomial.exists_hilbertBasis_laguerreFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/HilbertBasis.html#Polynomial.exists_hilbertBasis_laguerreFunction)).
- **The multivariable Laguerre bases** — products of normalized Laguerre polynomials, or of Laguerre functions, in finitely many variables form Hilbert bases indexed by multi-indices. The parameter may vary from coordinate to coordinate, which is more general than the roadmap's single `α` ([`Polynomial.exists_hilbertBasis_pi_laguerreMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/Pi.html#Polynomial.exists_hilbertBasis_pi_laguerreMeasure), [`Polynomial.exists_hilbertBasis_pi_laguerreFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/Pi.html#Polynomial.exists_hilbertBasis_pi_laguerreFunction)).
- **The Rodrigues formulas** — on `(-1, 1)`, `Pₙ^{(α,β)}` is a fixed multiple of the weight's inverse times the `n`-th derivative of `(1-x)^{n+α}(1+x)^{n+β}`, which is the engine of both orthogonality proofs ([`Polynomial.jacobi_rodrigues`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Rodrigues.html#Polynomial.jacobi_rodrigues); Laguerre: [`Polynomial.laguerre_rodrigues`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/Rodrigues.html#Polynomial.laguerre_rodrigues)).

### Notable definitions and infrastructure

- **The generalized Laguerre and Jacobi polynomials** ([`Polynomial.laguerre`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Laguerre/Basic.html#Polynomial.laguerre), [`Polynomial.jacobi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Basic.html#Polynomial.jacobi)) — explicit sums over any commutative ℚ-algebra, so the algebraic identities, including the three-term recurrences, hold uniformly in the parameters and specialize to `ℝ` and `ℂ`.
- **The Jacobi norm sequence** ([`Polynomial.jacobiNormSq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Orthogonality.html#Polynomial.jacobiNormSq)) — one uniformly positive sequence that is the total mass at `n = 0` and the classical Gamma quotient away from the edge. This is the constant the bridge normalizes by, and the one §6.3 is meant to check against Mathlib's Chebyshev values.
- **The Jacobi measure** ([`Polynomial.jacobiMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Measure.html#Polynomial.jacobiMeasure)) — finite exactly when `α, β > -1`, with total mass `2^{α+β+1} B(α+1, β+1)`. It is built in the shape the `L²` bridge takes, so the Jacobi bases are direct instantiations, and the Gegenbauer and Chebyshev measures will be special cases of it.

### Roadmap coverage

Layers 1 through 4 are done. They cover both polynomial families with their recurrences, reflection and Rodrigues formulas, the two measures, the two orthogonality relations with their norm constants, and all four one-variable Hilbert bases. Layer 5 is partial: the two Laguerre product bases are proved, but the Jacobi pair (`exists_hilbertBasis_pi_jacobiMeasure`, `exists_hilbertBasis_pi_jacobiFunction`) is not. Layer 6 is untouched.

## The frontier

- **The Jacobi tensor bases (Layer 5)** — the two Jacobi product bases with their pins. They mirror the Laguerre pair, and every ingredient now exists.
- **The Chebyshev consistency check (§6.3)** — the scaled identity `Pₙ^{(-1/2,-1/2)} = ((1/2)ₙ/n!) Tₙ`, the identification of the Jacobi measure at `α = β = -1/2` with Mathlib's `measureT`, and the norm comparison `π` versus `π/2`. This is the roadmap's check that the Layer 4 constant is right, and it is now unblocked.
- **Legendre (§6.1)** — the `α = β = 0` case of the Jacobi relation, the transport `shiftedLegendre = (jacobi 0 0 n).comp (1 - 2X)` with that orientation, and the shifted Legendre orthogonality on `[0, 1]`.
- **Gegenbauer (§6.2)** — the definition as its own explicit sum, its degree and leading coefficient, the multiplied-out relation to `jacobi (λ - 1/2) (λ - 1/2)`, and then orthogonality and the basis for `λ > -1/2`, `λ ≠ 0`.
