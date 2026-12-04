<!--tauceti-status:v1 {"roadmap":"LaguerreJacobi","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"jacobiNormSq and its positivity, the Jacobi orthogonality relation, and the two Jacobi Hilbert bases","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"5c36c448af6aa437b65203dba16617c575de15b14c4d39738a3a895c42a287ba","roadmap":"LaguerreJacobi","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: LaguerreJacobi

This file documents the status of the LaguerreJacobi roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Laguerre family is complete through its orthogonality relation and both `L²` Hilbert bases, and the Jacobi polynomials are fully built as algebraic objects with their Rodrigues formula and measure. The Jacobi orthogonality relation, the Jacobi and tensor bases, and the Legendre, Gegenbauer and Chebyshev specializations have not begun.

### Named results

- **The Laguerre orthogonality relation** — for real `α > -1`, `∫₀^∞ Lₘ^{(α)} Lₙ^{(α)} x^α e^{-x} dx = δₘₙ Γ(n+α+1)/n!` ([`Polynomial.integral_laguerre_mul_laguerre_laguerreMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/Orthogonality.html#Polynomial.integral_laguerre_mul_laguerre_laguerreMeasure)).
- **The Laguerre Hilbert bases** — for `α > -1`, the polynomials `Lₙ^{(α)} / √(Γ(n+α+1)/n!)` form a Hilbert basis of `L²` of the Laguerre measure ([`Polynomial.exists_hilbertBasis_laguerreMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/HilbertBasis.html#Polynomial.exists_hilbertBasis_laguerreMeasure)), and the Laguerre functions one of `L²((0, ∞))` for Lebesgue measure ([`Polynomial.exists_hilbertBasis_laguerreFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/HilbertBasis.html#Polynomial.exists_hilbertBasis_laguerreFunction)).
- **The Jacobi Rodrigues formula** — on `(-1, 1)`, `Pₙ^{(α,β)}` is `(-1)ⁿ/(2ⁿ n!)` times `(1-x)^{-α}(1+x)^{-β}` times the `n`-th derivative of `(1-x)^{n+α}(1+x)^{n+β}`, the identity the Jacobi orthogonality proof will consume ([`Polynomial.jacobi_rodrigues`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Rodrigues.html#Polynomial.jacobi_rodrigues)); the Laguerre analogue is [`Polynomial.laguerre_rodrigues`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/Rodrigues.html#Polynomial.laguerre_rodrigues).
- **The Jacobi three-term recurrence** — the multiplied-out form of DLMF 18.9.2, valid over any commutative ℚ-algebra with no division by parameter-dependent elements ([`Polynomial.jacobi_succ_succ`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Recurrence.html#Polynomial.jacobi_succ_succ)).
- **The total mass of the Jacobi measure** — `2^{α+β+1} B(α+1, β+1)` for `α, β > -1`, with finiteness holding exactly in that range ([`Polynomial.jacobiMeasure_univ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Measure.html#Polynomial.jacobiMeasure_univ), [`Polynomial.isFiniteMeasure_jacobiMeasure_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Measure.html#Polynomial.isFiniteMeasure_jacobiMeasure_iff)).

### Notable definitions and infrastructure

- **The generalized Laguerre and Jacobi polynomials** ([`Polynomial.laguerre`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Laguerre/Basic.html#Polynomial.laguerre), [`Polynomial.jacobi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Jacobi/Basic.html#Polynomial.jacobi)) — explicit sums over any commutative ℚ-algebra, so every algebraic identity holds uniformly in the parameters and specializes to `ℝ` and `ℂ` without restating.
- **The Jacobi measure** ([`Polynomial.jacobiMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Measure.html#Polynomial.jacobiMeasure)) — built in the restricted-then-weighted shape the `L²` bridge takes, and already equipped with its finite exponential moment, so the Jacobi bases will be direct instantiations once the orthogonality relation exists.
- **The Jacobi boundary-term lemma** ([`Polynomial.exists_continuousOn_iteratedDeriv_jacobiWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Rodrigues.html#Polynomial.exists_continuousOn_iteratedDeriv_jacobiWeight)) — the lower derivatives of the Rodrigues weight extend continuously to `[-1, 1]` and vanish at both ends, the analytic step the integration by parts in §4.3 needs.

### Roadmap coverage

Layers 1, 2 and 3 are done: the Laguerre polynomials with their recurrences, Rodrigues formula and special values; the Laguerre measure, exponential moment, orthogonality relation and both bases; and the Jacobi polynomials with degree, reflection symmetry (landed as `jacobi_comp_neg_X` rather than the README's `jacobi_neg_comp`), recurrence, derivative and Rodrigues formula. Layer 4 is partial: §4.1, §4.2 and the boundary-term lemma of §4.3 are proved, but the norm sequence `jacobiNormSq`, the orthogonality relation and the two Jacobi bases are not. Layers 5 and 6 are untouched.

## The frontier

- **The Jacobi orthogonality relation (§4.3)** — define `jacobiNormSq` with its separate `n = 0` branch, prove it positive, and prove the relation; Rodrigues, the boundary terms and the total mass are all in place.
- **The Jacobi Hilbert bases (§4.4)** — two instantiations of the bridge with their pins; blocked only on §4.3, since the real degree lemma and the exponential moment exist.
- **The Laguerre tensor bases (Layer 5)** — the two Laguerre product bases rest only on Layer 2 and can be done now; the Jacobi pair waits on §4.4.
- **The Chebyshev consistency check (§6.3)** — the scaled identity with `Chebyshev.T` and the comparison of the Jacobi measure at `α = β = -1/2` with Mathlib's `measureT` can go now; the norm comparison waits on §4.3.
- **Legendre and Gegenbauer (§6.1, §6.2)** — the transport to Mathlib's shifted Legendre polynomial and the Gegenbauer definition with its Jacobi relation are algebraic and available now; both orthogonality statements need §4.3.
