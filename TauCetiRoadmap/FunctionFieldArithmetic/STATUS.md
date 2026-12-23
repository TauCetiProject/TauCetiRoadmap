<!--tauceti-status:v1 {"roadmap":"FunctionFieldArithmetic","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"degree_conventions, exists_divisor_degree_eq_one, divisorClass_picardPoints and rational theta characteristics","state":"untouched"},{"id":"Layer 1","remaining":"riemannRoch_reducedBasis (bases of L(D + r(x)_inf), dimension and sum of invariants) and the CM types of section 1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"surjectivity of the solution pairing, Q_infinity, every cyclic p^n-extension as F(wp^-1 a), infinite-length 3.2, and 3.3","state":"partial"},{"id":"Layer 4","remaining":"torsion for general Lubin-Tate series, independence of f, upper filtration, relative fields K_{x,m}, and sections 4.2-4.11","state":"partial"},{"id":"Layer 5","remaining":"pointCount_eq, then sections 5.2-5.8 from effective divisor counts in large degree to zeta_rationality and Chebotarev","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"64450815185a77b52a2d8d692ff8330c24a149c1c9b7e88d0e009b95ffe1cb73","roadmap":"FunctionFieldArithmetic","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: FunctionFieldArithmetic

This file documents the status of the FunctionFieldArithmetic roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four main theorems has been reached: zeta rationality, local class field theory in characteristic `p`, Harder's finiteness theorem and the Feng–Yun–Zhang formula. Four layers are partial. In Layer 1 the two-chart description of `L(D)` and reduced bases are done. In Layer 3, Hilbert 90, the solution pairing and finite-length reduced representatives are done. In Layer 4 the Lubin–Tate division fields of a polynomial are done, and in Layer 5 the Euler product of the zeta series. Layers 0, 2, 6 and 7 have not begun.

### Named results

- **The two-chart description of Riemann–Roch spaces** — for `x` transcendental, `L(D)` is the intersection of the inverses of the chart ideals of `D` on the integral closure of `k[x]` and on the functions regular at the poles of `x` ([`riemannRochSpace_eq_inf_twoChartIdeal`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/RiemannRoch/ChartIdeal.html#TauCeti.riemannRochSpace_eq_inf_twoChartIdeal), Hess, Proposition 9).
- **The degree of an Artin–Schreier–Witt extension** — for `Ω/F` Galois, `F(℘⁻¹a)` is cyclic Galois of degree equal to the order of the class of `a` in `Q_n(F)` ([`finrank_adjoin_coeff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ArtinSchreier/Galois.html#TauCeti.aswQuotient.finrank_adjoin_coeff)). The solution pairing into continuous characters is [injective](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ArtinSchreier/Character.html#TauCeti.aswQuotient.continuousCharacter_injective). It rests on [Witt-vector additive Hilbert 90](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/AdditiveHilbert90.html#TruncatedWittVector.exists_map_sub_eq_iff_galoisTrace_eq_zero).
- **Reduced Witt–Laurent representatives at finite length** — over `k((T))` with `k` finite, every class in `Q_n` is uniquely `c·[α] + Σ c_i·[T^(−i)]`, with `c ∈ ℤ/p^n` and finitely many `c_i` at indices prime to `p` ([`aswReduced_exists_unique_length`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ArtinSchreier/LaurentSeries.html#TauCeti.aswReduced_exists_unique_length)).
- **Lubin–Tate division fields of a polynomial** — for a primitive root `t` of the `m`-th iterate, `Gal(K(t)/K) ≅ (O/𝔪^m)ˣ` through `a ↦ [a]_f` ([`autAdjoinEquivUnits`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/GaloisGroup.html#TauCeti.IsLubinTatePolynomial.autAdjoinEquivUnits)). `K(t)/K` is [totally ramified](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Ramification.html#TauCeti.IsLubinTatePolynomial.isTotallyRamified_of_adjoin_eq_top), `t` is a uniformizer, and [`π` is a norm](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Ramification.html#TauCeti.IsLubinTatePolynomial.mem_normGroup_of_adjoin_eq_top).
- **The Euler product of the zeta series** — `Z_F(T) = ∏_P (1 − T^(deg P))⁻¹` coefficientwise ([`hasProd_zetaSeries`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/Basic.html#TauCeti.hasProd_zetaSeries)). It comes with the recursion `r·A_r = Σ N_i·A_(r−i)` and the rational function field's [`1/((1 − T)(1 − qT))`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/RatFunc.html#TauCeti.zetaSeries_ratFunc).

### Notable definitions and infrastructure

- **Reduced bases** ([`ReducedBasis`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/ReducedBasis.html#TauCeti.ReducedBasis)) — a basis `v` of a `k[x]`-lattice with integers `d_i` such that the vectors `x^(d_i)·v_i` form a basis of an `𝒪_∞`-lattice. They [exist](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/ReducedBasis.html#TauCeti.exists_reducedBasis), with unique sorted exponents.
- **The Artin–Schreier–Witt groups** ([`aswQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ArtinSchreier/Quotient.html#TauCeti.aswQuotient)) — `Q_n(F) = W_n(F)/℘W_n(F)`, with truncations, functoriality and both solution pairings: the groups that classify cyclic `p`-power extensions.
- **The zeta series and place counts** ([`zetaSeries`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/Basic.html#TauCeti.zetaSeries)) — the series of effective-divisor counts, together with place counts, weighted point counts and Möbius inversion between them.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done, including the isomorphism with pairs of invertible fractional ideals, the pole and zero shifts and principal divisors. In §1.2 the lattice theorem `exists_reducedBasis` and uniqueness of exponents are done. Its divisor form, `riemannRoch_reducedBasis`, is missing, as are §1.3's CM types.

**Layer 3 is partial.** §3.1 has Hilbert 90, part (ii) and injective pairings at finite length and over `ℤ_p`. It lacks surjectivity onto continuous characters, the group `Q_∞`, part (i) (every cyclic `p^n`-extension arises), part (iv) and localization maps. §3.2 has the finite-length statement but not the infinite-length one or the ramification API. §3.3 is untouched.

**Layer 4 is partial.** For Lubin–Tate polynomials, §4.1 has the Galois group, degree, total ramification, `t` as a uniformizer and `π` as a norm. The formal module of a general series and the comparison isomorphisms `[u]_(f,g)` are in the tree. Still missing are torsion for general series, independence of `f` at the level of fields, the upper filtration and the relative fields `K_{x,m}`. §§4.2–4.11 are untouched.

**Layer 5 is partial**, from work no earlier report recorded. §5.1 is done except `pointCount_eq`, which compares `N_r` with constant extensions and points of the model. §§5.2–5.8 are missing.

**Layers 0, 2, 6 and 7 are untouched.**

## The frontier

- **Surjectivity of the Artin–Schreier–Witt pairing** — every continuous `ℤ/p^n`-character must come from `Q_n(F)`, which also gives part (i). Then define `Q_∞` and prove its `ℤ_p` equivalence.
- **`riemannRoch_reducedBasis`** — apply reduced bases to `(D_fin)⁻¹` and `(D_∞)⁻¹` to get a basis of `L(D + r·(x)_∞)`, then `ℓ(D) = Σ max(0, d_i + 1)` and the sum formula.
- **Infinite-length reduced representatives and one-pole covers (§§3.2–3.3)** — the `Q_∞(k((T)))` statement with its valuation and ramification API, then the comparison of `y^p − y = t^(−m)` with its Witt class.
- **Completing Lubin–Tate torsion** — torsion for general series, transport along `[u]_(f,g)`, the upper ramification filtration and the relative fields. Local existence (§4.2) waits on these.
- **Divisors of degree one (Layer 0)** — F. K. Schmidt in divisor form. Effective divisor counts in large degree (§5.2), and hence zeta rationality, need it.
