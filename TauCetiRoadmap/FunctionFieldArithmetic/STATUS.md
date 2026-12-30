<!--tauceti-status:v1 {"roadmap":"FunctionFieldArithmetic","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"degree_conventions, exists_divisor_degree_eq_one, divisorClass_picardPoints and rational theta characteristics","state":"untouched"},{"id":"Layer 1","remaining":"riemannRoch_reducedBasis (basis of L(D + r(x)_inf), dimension and sum of invariants) and the CM types of section 1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"surjectivity of the solution pairing, Q_infinity, every cyclic p^n-extension as F(wp^-1 a), infinite-length 3.2, and 3.3","state":"partial"},{"id":"Layer 4","remaining":"torsion for general Lubin-Tate series, independence of f, upper filtration, relative fields K_{x,m}, and sections 4.2-4.11","state":"partial"},{"id":"Layer 5","remaining":"model-point half of pointCount_eq, h classes in every degree (needs Layer 0.2), then sections 5.3-5.8 from zeta_rationality to Chebotarev","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"64450815185a77b52a2d8d692ff8330c24a149c1c9b7e88d0e009b95ffe1cb73","roadmap":"FunctionFieldArithmetic","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: FunctionFieldArithmetic

This file documents the status of the FunctionFieldArithmetic roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four main theorems has been reached: zeta rationality, local class field theory in characteristic `p`, Harder's finiteness theorem and the Feng–Yun–Zhang formula. Four layers are partial. Layer 1 has the two-chart description of `L(D)` and reduced bases. Layer 3 has Hilbert 90, the solution pairing and finite-length reduced representatives. Layer 4 has the Lubin–Tate division fields of a polynomial. Layer 5 has the Euler product, the effective divisor counts by class and the constant-extension point counts. Layers 0, 2, 6 and 7 have not begun.

### Named results

- **The two-chart description of Riemann–Roch spaces** — for `x` transcendental, `L(D)` is the intersection of the inverses of the chart ideals of `D` on the integral closure of `k[x]` and on the functions regular at the poles of `x` ([`riemannRochSpace_eq_inf_twoChartIdeal`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/RiemannRoch/ChartIdeal.html#TauCeti.riemannRochSpace_eq_inf_twoChartIdeal), Hess, Proposition 9).
- **The degree of an Artin–Schreier–Witt extension** — for `Ω/F` Galois, `F(℘⁻¹a)` is cyclic Galois of degree equal to the order of the class of `a` in `Q_n(F)` ([`finrank_adjoin_coeff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ArtinSchreier/Galois.html#TauCeti.aswQuotient.finrank_adjoin_coeff)). The solution pairing into continuous characters is [injective](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ArtinSchreier/Character.html#TauCeti.aswQuotient.continuousCharacter_injective). It rests on [Witt-vector additive Hilbert 90](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/AdditiveHilbert90.html#TruncatedWittVector.exists_map_sub_eq_iff_galoisTrace_eq_zero).
- **Lubin–Tate division fields of a polynomial** — for a primitive root `t` of the `m`-th iterate, `Gal(K(t)/K) ≅ (O/𝔪^m)ˣ` through `a ↦ [a]_f` ([`autAdjoinEquivUnits`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/GaloisGroup.html#TauCeti.IsLubinTatePolynomial.autAdjoinEquivUnits)). The extension is [totally ramified](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Ramification.html#TauCeti.IsLubinTatePolynomial.isTotallyRamified_of_adjoin_eq_top).
- **The Euler product of the zeta series** — `Z_F(T) = ∏_P (1 − T^(deg P))⁻¹` coefficientwise ([`hasProd_zetaSeries`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/Basic.html#TauCeti.hasProd_zetaSeries)). It comes with the recursion `r·A_r = Σ N_i·A_(r−i)`.
- **Effective divisors counted by class** — `(q' − 1)·A_n` is the sum of `q^ℓ(c) − 1` over the classes of degree `n` ([`natCard_algebraicClosure_sub_one_mul_effectiveDivisorCount`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/DivisorClass.html#TauCeti.natCard_algebraicClosure_sub_one_mul_effectiveDivisorCount)). For `n ≥ 2g − 1` this becomes [the class count times `q^(n+1−g) − 1`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/DivisorClass.html#TauCeti.natCard_sub_one_mul_effectiveDivisorCount_of_two_mul_genus_sub_one_le). For an elliptic function field it gives [`h·(q^n − 1)`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/DivisorClass.html#TauCeti.IsEllipticFunctionField.natCard_sub_one_mul_effectiveDivisorCount).

### Notable definitions and infrastructure

- **Reduced bases** ([`ReducedBasis`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/ReducedBasis.html#TauCeti.ReducedBasis)) — a basis `v` of a `k[x]`-lattice with integers `d_i` such that the vectors `x^(d_i)·v_i` form a basis of an `𝒪_∞`-lattice. They [exist](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/ReducedBasis.html#TauCeti.exists_reducedBasis), and their sorted exponents are unique.
- **The Artin–Schreier–Witt groups** ([`aswQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ArtinSchreier/Quotient.html#TauCeti.aswQuotient)) — `Q_n(F) = W_n(F)/℘W_n(F)`: the groups that classify cyclic `p`-power extensions.
- **The zeta series and place counts** ([`zetaSeries`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/Basic.html#TauCeti.zetaSeries)) — the series of effective-divisor counts, with place counts, weighted point counts and Möbius inversion between them. The [dimension of a divisor class](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/RiemannRoch/Principal.html#TauCeti.Divisor.dimClass) lets these counts be grouped by class.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done. In §1.2 the lattice theorem and the uniqueness of exponents are done, but its divisor form, `riemannRoch_reducedBasis`, is missing. §1.3's CM types relative to infinity are missing.

**Layer 3 is partial.** §3.1 has Hilbert 90, part (ii) and injective pairings. It lacks surjectivity onto continuous characters, `Q_∞`, part (i) and part (iv). §3.2 has the [finite-length reduced representatives](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ArtinSchreier/LaurentSeries.html#TauCeti.aswReduced_exists_unique_length) and the transition maps between lengths, but not the infinite-length statement. §3.3 is untouched.

**Layer 4 is partial.** For Lubin–Tate polynomials, §4.1 has the Galois group, total ramification and `π` as a norm. Torsion for general series, independence of `f`, the upper filtration and the relative fields are missing, as are §§4.2–4.11.

**Layer 5 is partial.** §5.1 is done except for half of `pointCount_eq`. The [constant-extension identity `N_n(F·k') = N_{rn}(F)`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Zeta/ConstantExtension.html#TauCeti.pointCount_eq_pointCount_finrank_mul_of_constantCompositum_eq_top) is in place, but the comparison with points of the model is not. §5.2 is done for degrees that some divisor attains. Getting `h` classes in every degree, and hence the form `h·(q^(n+1−g) − 1)`, needs Layer 0.2. §§5.3–5.8 are missing.

**Layers 0, 2, 6 and 7 are untouched.** The tree has no degree-one divisor theorem for finite constant fields.

## The frontier

- **Divisors of degree one (Layer 0.2)** — F. K. Schmidt in divisor form. With it, the existing count of `h` classes in each attained degree covers every degree, and the large-degree formula takes the roadmap's form with `h`.
- **Zeta rationality and the functional equation (§5.3)** — split the class sum at degree `2g − 2` and pair `C` with `W − C`. The class-sum inputs are in place, and the degree-one divisor above is the remaining prerequisite.
- **Surjectivity of the Artin–Schreier–Witt pairing** — every continuous `ℤ/p^n`-character must come from `Q_n(F)`, which also gives part (i).
- **`riemannRoch_reducedBasis`** — apply reduced bases to `(D_fin)⁻¹` and `(D_∞)⁻¹` to get a basis of `L(D + r·(x)_∞)`, then `ℓ(D) = Σ max(0, d_i + 1)`.
- **Infinite-length reduced representatives (§3.2)** — pass to the limit along the new transition maps to get the `Q_∞(k((T)))` statement, then add its valuation and ramification API. The one-pole comparison of §3.3 follows.
