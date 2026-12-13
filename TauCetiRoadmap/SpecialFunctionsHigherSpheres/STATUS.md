<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHigherSpheres","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"status of transitivity, double cosets, polar-angle density and the Gel'fand pair not established by the supplied material","state":"unassessed"},{"id":"Layer 2","remaining":"inequivalence and L² decomposition (2.2); uniqueness of the K_η-invariant harmonic and class-one classification (2.3)","state":"partial"},{"id":"Layer 3","remaining":"hypergeometric groundwork landed; named zonalPolynomial theorems of 3.1–3.4 not seen in the supplied material","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"numerical branching count landed; branching harmonics, decomposition, sum form of the dimension and norm constant not seen","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"a7b4fde89dc4f545a5f2b2fb85e116bd6f5d90eff1252a2217f7124307e275d6","roadmap":"SpecialFunctionsHigherSpheres","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SpecialFunctionsHigherSpheres

This file documents the status of the SpecialFunctionsHigherSpheres roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the first report on this roadmap. The supplied material shows that the closed dimension of the spherical harmonics (§2.1) is proved, and that the hypergeometric groundwork for the zonal polynomials of Layer 3 is in place. The supplied material does not show whether any Layer 1 milestone, any named Layer 3 theorem, or anything in Layers 4–6 has landed, so those layers are not assessed here.

### Named results

- **The dimension of the spherical harmonics** — in `n ≥ 3` variables over a field of characteristic zero, the harmonic homogeneous polynomials of degree `l` have dimension `(2l + n - 2)(l + n - 3)!/((n - 2)! l!)`, stated with denominators cleared ([`finrank_harmonicSubmodule_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Harmonic.html#MvPolynomial.finrank_harmonicSubmodule_mul)).
- **The dimension count for one fewer variable** — harmonics of degree `d + 1` in `m + 1` variables are as numerous as the homogeneous polynomials of degrees `d + 1` and `d` in `m` variables, which is the numerical form of the branching count of §5.1 ([`finrank_harmonicSubmodule_succ_eq_multichoose_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Harmonic.html#MvPolynomial.finrank_harmonicSubmodule_succ_eq_multichoose_add)).
- **Polynomial solutions of Gauss's equation** — if `c` is not a nonpositive integer, every polynomial solution of the hypergeometric equation has the hypergeometric coefficients times its constant term. This is the one-free-constant argument behind §2.3 and §3.3 ([`coeff_eq_coeff_zero_mul_of_gaussEquation`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussPolynomial.html#TauCeti.coeff_eq_coeff_zero_mul_of_gaussEquation)).
- **Reflection of the terminating Gauss polynomial** — when `-N + b + 1 = 2c`, the map `X ↦ 1 - X` multiplies `₂F₁(-N, b; c; X)` by `(-1)^N`. The parameters of `ω_{n,l}` satisfy this condition, so this is the parity of the zonal polynomial in polynomial form ([`ordinaryHypergeometricPolynomial_comp_one_sub_X`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussPolynomial.html#TauCeti.ordinaryHypergeometricPolynomial_comp_one_sub_X)).
- **Legendre polynomials as Jacobi polynomials** — `P_n^{(0,0)}(x)` equals Mathlib's shifted Legendre polynomial at `(1 - x)/2`. This is the Jacobi side of the Legendre case `ω_{3,l} = P_l` ([`jacobi_zero_zero_eq_shiftedLegendre_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Legendre.html#Polynomial.jacobi_zero_zero_eq_shiftedLegendre_comp)).

### Notable definitions and infrastructure

- **The terminating hypergeometric polynomial** [`ordinaryHypergeometricPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/GaussPolynomial.html#TauCeti.ordinaryHypergeometricPolynomial), `₂F₁(-N, b; c; X)` as an element of a polynomial ring. It has exact degree `N` under natural nondegeneracy hypotheses and evaluates to the hypergeometric function. The roadmap's `ω_{n,l}` is this polynomial at `N = l`, `b = l + n - 2`, `c = (n - 1)/2`, composed with `(1 - t)/2`.

### Roadmap coverage

Layer 2 is partial: the closed dimension formula of §2.1 is proved, but the inequivalence of the `H_l` and the `L²` decomposition (§2.2) and the uniqueness of the invariant harmonic (§2.3) do not appear in the supplied material. Layer 3's hypergeometric and Legendre groundwork has landed. Whether `zonalPolynomial` and its named properties (value at one, Gegenbauer, Chebyshev and Legendre forms, the differential equation, the zonal harmonic and the Laplace integral) are proved cannot be judged from the supplied material, so Layer 3 is unassessed. Layers 1, 4, 5 and 6 are unassessed: nothing in this window bears on them, apart from the numerical branching count noted above, and there is no earlier report to carry forward.

## The frontier

- **Inequivalence of the `H_l` for `n ≥ 3` (§2.2)** — the roadmap's route is that the closed dimension is strictly increasing in `l`, so the spaces are not even isomorphic. With §2.1 done this is a short step; `n = 2` needs the trace argument.
- **Zonal polynomial identities (§3.1)** — specialise the terminating Gauss polynomial to get the degree and parity of `ω_{n,l}`, and use the Legendre–Jacobi identification for `ω_{3,l} = P_l`. The Gegenbauer form also needs the Jacobi–Gegenbauer relation supplied by LaguerreJacobi §6.2.
- **Branching dimension (§5.1)** — restate the landed count as `dim H_l(ℝ^{m+1}) = ∑_{k ≤ l} dim H_k(ℝᵐ)` by telescoping with the Fischer decomposition. The branching harmonics and norm constant wait on §3.2 and §4.2.
- **Uniqueness of the zonal harmonic (§2.3)** — reduce to the coefficient recurrence of Gauss's equation, where the new uniqueness of polynomial solutions should apply. This needs the zonal harmonic of §3.3.
- **The sphere and its measure (Layer 1)** — transitivity, double cosets, the polar-angle density and the Gel'fand pair underlie all of Layer 4. Their status is not established by the supplied material.
