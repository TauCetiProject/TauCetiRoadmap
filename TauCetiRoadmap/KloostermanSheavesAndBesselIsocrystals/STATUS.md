<!--tauceti-status:v1 {"roadmap":"KloostermanSheavesAndBesselIsocrystals","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"everything, including the signed 2-adic Dwork congruences and the isocrystal comparison; only its trace identity is known, proved independently","state":"untouched"},{"id":"Layer 11","remaining":"§11.1 identity (ii) in odd characteristic, and §§11.2–11.5: toric slopes, everywhere ordinarity, type A_{2n} monodromy at p = 2, all-prime corollaries","state":"partial"}],"readme_sha":"e8ef1a8d03509631cb5e69eb65e207da141feb407562c363d6b3e909abfa1e1b","roadmap":"KloostermanSheavesAndBesselIsocrystals","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: KloostermanSheavesAndBesselIsocrystals

This file documents the status of the KloostermanSheavesAndBesselIsocrystals roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only finished work is at the arithmetic end of Layer 11. Two of the three §11.1 exponential-sum identities are proved: the characteristic-two orthogonal identity, which includes Carlitz's identity, and the convolution identity. Both have elementary proofs. No work has been recorded toward the coefficient datum, the Kloosterman eigenobjects, the Frenkel–Gross comparison or the Bessel F-isocrystal, which are Layers 0 to 10.

### Named results

- **The characteristic-two orthogonal identity** — over a finite field of characteristic two with `q` elements and the trace character `ψ₀ ∘ Tr`, `U_n(a) − q = Kl_{2n+1}(a)` for every `n ≥ 1` and every unit `a`. This is identity (i) of §11.1, stated for any coefficient domain ([`orthogonalSum_sub_card_eq_hyperKloosterman`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/CharTwo.html#TauCeti.orthogonalSum_sub_card_eq_hyperKloosterman)).
- **Carlitz's identity** — the case `n = 1`: `Kl₂(a)² − q = Kl₃(a)` in characteristic two ([`sq_hyperKloosterman_two_sub_card_eq_hyperKloosterman_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/CharTwo.html#TauCeti.sq_hyperKloosterman_two_sub_card_eq_hyperKloosterman_three)).
- **The convolution identity** — in every characteristic and for nontrivial `ψ`, `U_n(a) − q` is the multiplicative convolution of `Kl₂² − q` with the hyper-Kloosterman sums of rank `2n − 2`. This is identity (iii) of §11.1, the raw-sum form of the normalised Bessel convolution of §9.4 ([`orthogonalSum_sub_card_eq_sum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OrthogonalSum.html#TauCeti.orthogonalSum_sub_card_eq_sum)).
- **Artin–Schreier fibre count** — in characteristic two, `t² + t = s` has `1 + ψ₀(Tr s)` solutions. This is what makes the case `n = 1` elementary ([`natCard_sq_add_self_eq_one_add_apply_trace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/Binary.html#TauCeti.FiniteField.natCard_sq_add_self_eq_one_add_apply_trace)).

### Notable definitions and infrastructure

- **The even orthogonal sum `U_n`** — the roadmap's `orthogonalSum`. The two distinguished variables are separated from the remaining `2n − 2`, which is the form the convolution argument needs ([`orthogonalSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OrthogonalSum.html#TauCeti.orthogonalSum)).
- **Convolution of hyper-Kloosterman sums** — `Kl_{j+k}` is the multiplicative convolution of `Kl_j` and `Kl_k`. Any identity of this kind can therefore be reduced to its lowest rank, and this reduction is what would carry identity (ii) from `n = 1` to every `n` ([`hyperKloosterman_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/Basic.html#TauCeti.hyperKloosterman_add)).
- **Reduction to `n = 1`** — if `U₁(u) − q = Kl₃(u)` holds for every unit `u`, then the identity holds for every `n`. It is stated over any finite field, not only in characteristic two ([`orthogonalSum_sub_card_eq_hyperKloosterman_of_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperKloosterman/OrthogonalSum.html#TauCeti.orthogonalSum_sub_card_eq_hyperKloosterman_of_one)).

### Roadmap coverage

Layer 11 is partial. In §11.1, identities (i) and (iii) are proved, along with the sum `U_n`. Identity (ii) is not, and neither are the definitions of the quadratic hypergeometric sum and the quadratic character that it needs. §§11.2–11.5 are untouched: toric slopes, everywhere ordinarity, monodromy of type `A_{2n}` at `p = 2` and the all-prime corollaries. Layers 0 to 10 are untouched. These are the normalised datum and level models, the coefficient theories and Satake, the eigenobjects, Zhu's comparison, the de Rham–rigid comparison, `Be_H†`, Newton bounds, monodromy, functoriality, the classical and hypergeometric realizations, and the characteristic-two comparison. Identity (i) was proved directly, not as the README's consequence of §10.6. That proof does nothing toward the isocrystal isomorphism itself.

## The frontier

- **Odd-characteristic identity (ii)** — `g · (U_n(a) − q) = H_{2n+1}(4a)` with the quadratic Gauss sum `g`. It needs the quadratic hypergeometric sum, its convolution `H_{2n+1}(4a) = Σ H₃(4u) Kl_{2n−2}(v)`, and the case `n = 1`. The roadmap derives that case from the §9.3 hypergeometric comparison, and no elementary route like the one used in characteristic two has been shown here.
- **Signed 2-adic Dwork congruences** (§10.2) — a congruence between single power-series coefficients over a discrete valuation ring, and the one Layer 10 input already statable against Mathlib (`signed_dwork_congruence` in `Suggested.lean`). Nothing toward it has landed.
- **The normalised coefficient datum** (§0.1) — the scalar normalisations, compatibility of the trace character in towers, and the half-twist checks. This is elementary but depends on PadicDifferentialEquationsAndRigidCohomology §§RD.6.2–RD.6.48 for its Frobenius conventions.
- **Everywhere ordinarity on traces** (§11.3, `orthogonalSum_ordinary`) — this needs the full Layer 8–10 comparisons and the toric slopes of §11.2, so it is far off.
- **The Kloosterman eigenobjects and `Be_H†`** (Layers 1–4) — blocked upstream. Per the README, the pinned libraries have no overconvergent F-isocrystals on a curve, no arithmetic or holonomic `D`-modules and no Hecke eigensheaves on `Bun_G`.
