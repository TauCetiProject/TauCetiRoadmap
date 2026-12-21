<!--tauceti-status:v1 {"roadmap":"KloostermanSheavesAndBesselIsocrystals","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"everything; identity (ii) of §11.1 was proved directly, not through the §9.3 comparison","state":"untouched"},{"id":"Layer 10","remaining":"normalized periodic data, §10.2(iii) convergence, unit-root lines, the two Bessel series, maximal-slope Frobenius and the §10.6 comparison","state":"partial"},{"id":"Layer 11","remaining":"§§11.2–11.5: toric slopes, everywhere ordinarity, type A_{2n} monodromy at p = 2, all-prime corollaries","state":"partial"}],"readme_sha":"4ef825d735dbd4479e38653d750e9f6fe7b4887ef7d4fb1d8ef39a60bb90afba","roadmap":"KloostermanSheavesAndBesselIsocrystals","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: KloostermanSheavesAndBesselIsocrystals

This file documents the status of the KloostermanSheavesAndBesselIsocrystals roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finished work sits in two places near the end of the roadmap: all three exponential-sum identities of §11.1, each proved by an elementary argument, and Dwork's congruence with its signed 2-adic refinement in §10.2. Nothing else in Layers 10 and 11 has landed, and nothing in Layers 0 to 9, which contain the coefficient datum, the Kloosterman eigenobjects, the Frenkel–Gross comparison and the Bessel F-isocrystal.

### Named results

- **The odd-characteristic orthogonal identity** — over a finite field of odd characteristic with `q` elements, the quadratic Gauss sum `g` satisfies `g · (U_n(a) − q) = H_{2n+1}(4a)` for every `n ≥ 1` and every unit `a`. This is identity (ii) of §11.1 ([`gaussSum_mul_orthogonalSum_sub_card_eq_quadraticHypergeometricSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OddChar.html#TauCeti.gaussSum_mul_orthogonalSum_sub_card_eq_quadraticHypergeometricSum)).
- **The characteristic-two orthogonal identity** — with the trace character in characteristic two, `U_n(a) − q = Kl_{2n+1}(a)` for every `n ≥ 1`. This is identity (i) of §11.1, and Carlitz's identity is its case `n = 1` ([`orthogonalSum_sub_card_eq_hyperKloosterman`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/CharTwo.html#TauCeti.orthogonalSum_sub_card_eq_hyperKloosterman)).
- **The convolution identity** — in every characteristic and for nontrivial `ψ`, `U_n(a) − q` is the multiplicative convolution of `Kl₂² − q` with the hyper-Kloosterman sums of rank `2n − 2`. This is identity (iii) of §11.1 ([`orthogonalSum_sub_card_eq_sum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OrthogonalSum.html#TauCeti.orthogonalSum_sub_card_eq_sum)).
- **Dwork's congruence** — under Dwork's conditions, every coefficient of `F⁽⁰⁾(x) F⁽¹⁾_{m,s}(x^p) − F⁽⁰⁾_{m,s+1}(x) F⁽¹⁾(x^p)` is divisible by `p^{s+1} B⁽ˢ⁺¹⁾(m)`. This is Theorem 2 of *p-adic cycles* and statement (i) of §10.2 ([`dwork_congruence`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DworkCongruence.html#TauCeti.dwork_congruence)).
- **The signed 2-adic Dwork congruence** — at `p = 2` the congruences on ratios may carry a sign at `s = 1`, and the same difference is then divisible by `2^s B⁽ˢ⁺¹⁾(m)`. This is Xu–Zhu's Theorem A.5(i′) and statement (ii) of §10.2. The Bessel series `F` of §10.4 needs it ([`signed_dwork_congruence`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DworkCongruence.html#TauCeti.signed_dwork_congruence)).

### Notable definitions and infrastructure

- **The quadratic hypergeometric sum `H_N`** — it convolves with hyper-Kloosterman sums, `H_{j+k} = H_j ⋆ Kl_k`. This is how identity (ii) passes from `n = 1` to every `n` ([`quadraticHypergeometricSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/QuadraticHypergeometric.html#TauCeti.quadraticHypergeometricSum)).
- **Dwork's congruence with signs** — one statement covers both congruences of §10.2. It allows any `p > 1` that is a non-zero-divisor and signs `ε_i` with `ε_i^p = 1`, and it recovers the modulus `p^{s+1}` when the first sign is trivial ([`dwork_congruence_of_sign`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DworkCongruence.html#TauCeti.dwork_congruence_of_sign)).
- **Block truncations of a Dwork series** — `F_{m,s}` keeps the coefficients in `[m p^s, (m+1) p^s)`. A block of length `p^{s+1}` splits by residue classes into expanded blocks of length `p^s`, and this splitting is what the induction on block length uses ([`dworkBlock`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DworkCongruence.html#TauCeti.dworkBlock)).

### Roadmap coverage

Layer 11 is partial. §11.1 is done. §§11.2–11.5 have not started: these are the toric slopes, everywhere ordinarity, monodromy of type `A_{2n}` at `p = 2` and the all-prime corollaries. Layer 10 is partial. §10.1 has its block truncations but no normalized periodic data. In §10.2, statements (i) and (ii) are proved and the convergence statement (iii) is open. §§10.3–10.6 have not started: these are the unit-root lines, the two Bessel solution series, Frobenius on the maximal-slope quotient and the comparison itself. Layers 0 to 9 are untouched. Identities (i) and (ii) of §11.1 were proved directly, not through the comparisons of §10.6 and §9.3 that the README derives them from.

## The frontier

- **Convergence of Dwork quotients** (§10.2(iii)) — for a normalized periodic datum, ordinary or signed, `F⁽⁰⁾_{s+1}(x)/F⁽¹⁾_s(x^p)` should converge to a unit-valued function on the locus where the reductions `F⁽ⁱ⁾₁` do not vanish. The congruences it rests on are in place. It still needs the normalized periodic datum of §10.1 and PadicDifferentialEquationsAndRigidCohomology §RD.3.8.
- **The two Bessel solution series** (§10.4) — show that `F` satisfies the signed conditions and `G` the ordinary ones, together with the conditions on their alternating period-two datum, so that the proved congruences apply to them. This is coefficient arithmetic, and it is the most elementary next step in Layer 10. The rest of §10.4, the function `h = F/G`, needs §10.3.
- **Toric hypergeometric slopes** (§11.2) — the most elementary part identifies `S_m(f₂) − S_m(f₁)` with the raw quadratic hypergeometric sum, which can use `H_N`. The slope statements depend on toric Hodge bounds and on §9.1.
- **The normalized coefficient datum** (§0.1) — the scalar normalizations, compatibility of the trace character in towers, and the half-twist checks. Elementary, but its Frobenius conventions depend on PadicDifferentialEquationsAndRigidCohomology §§RD.6.2–RD.6.48.
- **The Kloosterman eigenobjects and `Be_H†`** (Layers 1–4) — blocked upstream. According to `Suggested.lean`, the pinned libraries have no overconvergent F-isocrystals on a curve, no arithmetic or holonomic `D`-modules and no Hecke eigensheaves on `Bun_G`.
