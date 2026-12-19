<!--tauceti-status:v1 {"roadmap":"KloostermanSheavesAndBesselIsocrystals","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"everything; identity (ii) of §11.1 was proved directly, not through the §9.3 comparison","state":"untouched"},{"id":"Layer 10","remaining":"everything, including the signed 2-adic Dwork congruences and the isocrystal comparison; only its trace identity is known, proved independently","state":"untouched"},{"id":"Layer 11","remaining":"§§11.2–11.5: toric slopes, everywhere ordinarity, type A_{2n} monodromy at p = 2, all-prime corollaries","state":"partial"}],"readme_sha":"1df8f5beabeb92b4f203c86907d9148403becb9aa75b825b3998f102ba4a2fae","roadmap":"KloostermanSheavesAndBesselIsocrystals","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: KloostermanSheavesAndBesselIsocrystals

This file documents the status of the KloostermanSheavesAndBesselIsocrystals roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finished work is all in §11.1, the exponential-sum identities at the arithmetic end of Layer 11, and that section is now complete. The characteristic-two, odd-characteristic and convolution identities are all proved, each by an elementary argument. Nothing has landed toward the coefficient datum, the Kloosterman eigenobjects, the Frenkel–Gross comparison or the Bessel F-isocrystal, which make up Layers 0 to 10, and nothing toward the rest of Layer 11.

### Named results

- **The odd-characteristic orthogonal identity** — over a finite field of odd characteristic with `q` elements, the quadratic Gauss sum `g` satisfies `g · (U_n(a) − q) = H_{2n+1}(4a)` for every `n ≥ 1` and every unit `a`. This is identity (ii) of §11.1, proved for any additive character with values in a domain ([`gaussSum_mul_orthogonalSum_sub_card_eq_quadraticHypergeometricSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OddChar.html#TauCeti.gaussSum_mul_orthogonalSum_sub_card_eq_quadraticHypergeometricSum)).
- **Katz's identity** — the case `n = 1` of (ii): `g · (Kl₂(a)² − q) = H₃(4a)`. It is proved directly, not through the §9.3 hypergeometric comparison ([`gaussSum_mul_sq_hyperKloosterman_two_sub_card_eq_quadraticHypergeometricSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OddChar.html#TauCeti.gaussSum_mul_sq_hyperKloosterman_two_sub_card_eq_quadraticHypergeometricSum)).
- **The characteristic-two orthogonal identity** — with the trace character in characteristic two, `U_n(a) − q = Kl_{2n+1}(a)` for every `n ≥ 1`. This is identity (i) of §11.1 ([`orthogonalSum_sub_card_eq_hyperKloosterman`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/CharTwo.html#TauCeti.orthogonalSum_sub_card_eq_hyperKloosterman)).
- **Carlitz's identity** — the case `n = 1` of (i): `Kl₂(a)² − q = Kl₃(a)` in characteristic two ([`sq_hyperKloosterman_two_sub_card_eq_hyperKloosterman_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/CharTwo.html#TauCeti.sq_hyperKloosterman_two_sub_card_eq_hyperKloosterman_three)).
- **The convolution identity** — in every characteristic and for nontrivial `ψ`, `U_n(a) − q` is the multiplicative convolution of `Kl₂² − q` with the hyper-Kloosterman sums of rank `2n − 2`. This is identity (iii) of §11.1 ([`orthogonalSum_sub_card_eq_sum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OrthogonalSum.html#TauCeti.orthogonalSum_sub_card_eq_sum)).

### Notable definitions and infrastructure

- **The even orthogonal sum `U_n`** — it keeps the two distinguished variables apart from the other `2n − 2`, which is the form the convolution argument needs ([`orthogonalSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OrthogonalSum.html#TauCeti.orthogonalSum)).
- **The quadratic hypergeometric sum `H_N`** — `N` trivial upper parameters and the quadratic character as the lower one. It convolves with hyper-Kloosterman sums, `H_{j+k} = H_j ⋆ Kl_k`, and this is how identity (ii) passes from `n = 1` to every `n` ([`quadraticHypergeometricSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/QuadraticHypergeometric.html#TauCeti.quadraticHypergeometricSum), [`quadraticHypergeometricSum_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/QuadraticHypergeometric.html#TauCeti.quadraticHypergeometricSum_add)).
- **Convolution of hyper-Kloosterman sums** — `Kl_{j+k}` is the multiplicative convolution of `Kl_j` and `Kl_k`. Combined with identity (iii), this reduces both orthogonal identities to their lowest rank ([`hyperKloosterman_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/Basic.html#TauCeti.hyperKloosterman_add)).

### Roadmap coverage

Layer 11 is partial. §11.1 is done: identities (i), (ii) and (iii) and the sums they mention are all proved. §§11.2–11.5 are untouched. These are the toric hypergeometric slopes, everywhere ordinarity, monodromy of type `A_{2n}` at `p = 2` and the all-prime corollaries. Layers 0 to 10 are untouched. They cover the normalised datum and level models, the coefficient theories and Satake, the eigenobjects, Zhu's comparison, the de Rham–rigid comparison, `Be_H†`, Newton bounds, monodromy, functoriality, the classical and hypergeometric realizations, and the characteristic-two comparison. The README derives identities (i) and (ii) from §10.6 and §9.3. Here both were proved directly, so they contribute nothing to those comparisons.

## The frontier

- **Toric hypergeometric slopes** (§11.2) — the Newton polyhedron of `f_d`, its nondegeneracy, the degree and the Hodge and Newton slopes of the toric `L`-function, and the identification of `S_m(f₂) − S_m(f₁)` with the raw quadratic hypergeometric sum. The last part is the most elementary and can use the `H_N` now available. The slope statements depend on the gaps for toric exponential-sum Hodge bounds and ordinarity, and on §9.1.
- **Signed 2-adic Dwork congruences** (§10.2) — a congruence between individual power-series coefficients over a discrete valuation ring. It is the one Layer 10 input already statable against Mathlib (`signed_dwork_congruence` in `Suggested.lean`). Nothing toward it has landed.
- **The normalised coefficient datum** (§0.1) — the scalar normalisations, compatibility of the trace character in towers, and the half-twist checks. The material is elementary, but its Frobenius conventions depend on PadicDifferentialEquationsAndRigidCohomology §§RD.6.2–RD.6.48.
- **Everywhere ordinarity on traces** (§11.3, `orthogonalSum_ordinary`) — this needs the full Layer 8–10 comparisons and the toric slopes of §11.2, so it is still far off.
- **The Kloosterman eigenobjects and `Be_H†`** (Layers 1–4) — blocked upstream. According to the README, the pinned libraries have no overconvergent F-isocrystals on a curve, no arithmetic or holonomic `D`-modules and no Hecke eigensheaves on `Bun_G`.
