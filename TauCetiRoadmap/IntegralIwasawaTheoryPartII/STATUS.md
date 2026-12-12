<!--tauceti-status:v1 {"roadmap":"IntegralIwasawaTheoryPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"χ-components and rank (§0.3), the regulator (§§0.2, 0.4), the cap product (§0.7), the Eisenstein cocycle (§0.6) and the all-prime lower bound (§0.8)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"the Case 2 and 3 algebras and normal forms (§§3.2–3.3, 3.5–3.6) and the Hecke homomorphism onto the Artin algebras (§§3.7–3.10)","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"d21737361940ff672d9f735d65964922dac2c3abcf95c0c42b2ce84265b6e6b4","roadmap":"IntegralIwasawaTheoryPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: IntegralIwasawaTheoryPartII

This file documents the status of the IntegralIwasawaTheoryPartII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have started. Layer 0 has Spiess's edge isomorphism and the homology vanishing it needs (§0.7), and the rational valuation isomorphism on minus parts of `S`-units (the first half of §0.3). Layer 3 has the Case 1 Artin algebra together with its normal form. The regulator, the Eisenstein cocycle, the lower bound, the Case 2 and 3 algebras and Layers 1, 2, 4 and 5 are not visible.

### Named results

- **Spiess's edge isomorphism** — if `S` is normal in `G` and `A` has no positive-degree `S`-homology, coinflation `Hₙ(G, A) → Hₙ(G/S, A_S)` is an isomorphism in every degree, for arbitrary groups and coefficient rings ([`isIso_coinfNatTrans_app_of_isZero_groupHomology_res`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Coinflation.html#TauCeti.groupHomology.isIso_coinfNatTrans_app_of_isZero_groupHomology_res)). Its injectivity form, used by the lower bound, is [also proved](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Coinflation.html#TauCeti.groupHomology.coinfNatTrans_app_hom_injective).
- **Vanishing for flat coefficients** — a representation of a commutative group that is flat over the group ring has no homology in positive degrees ([`isZero_groupHomology_succ_of_flat`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Flat.html#TauCeti.groupHomology.isZero_groupHomology_succ_of_flat)). The projective case holds over any group.
- **The valuation isomorphism on minus parts** — for a CM field, valuation of `S`-units, tensored with a `ℚ`-algebra, is an isomorphism between the `c = −1` parts of the units and of the free module on the primes ([`sUnitsValuationMinusEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SUnitsMinusPart.html#TauCeti.ClassFieldTheory.sUnitsValuationMinusEquiv)).
- **Normal form of the Case 1 Artin algebra** — `W₁` is free of rank `2^r + s − 1` on `π, …, π^s` and the `ε_J` with `J` a proper subset of the indices ([`CaseOneAlgebra.finrank_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GrossStark/ArtinAlgebra/CaseOne.html#TauCeti.GrossStark.CaseOneAlgebra.finrank_eq)).
- **The Case 1 leading line** — when `r ≤ s`, `π^r` has nonzero class in `𝔪^r/𝔪^{r+1}`, which Layer 5's leading-term comparison consumes ([`CaseOneAlgebra.pi_pow_card_notMem_pow_succ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GrossStark/ArtinAlgebra/CaseOne.html#TauCeti.GrossStark.CaseOneAlgebra.pi_pow_card_notMem_pow_succ)).

### Notable definitions and infrastructure

- **The Case 1 Artin algebra** — `R[π, ε_i]/(π^{s+1}, ε_i², πε_i, ∏ε_i − (−1)^{s+1} a π^s)` over a general base ring with a formal parameter `a` ([`CaseOneAlgebra`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GrossStark/ArtinAlgebra/CaseOne.html#TauCeti.GrossStark.CaseOneAlgebra)). Its [universal property](https://taucetiproject.org/docs/TauCeti/NumberTheory/GrossStark/ArtinAlgebra/CaseOne.html#TauCeti.GrossStark.CaseOneAlgebra.lift) is how the Hecke homomorphism of §3.8 will be built.
- **Anti-invariants under a surjection** — when 2 is invertible, a surjection intertwining two involutions, whose kernel is fixed, is bijective on the `−1` eigenspaces ([`End.bijective_restrict_ker_one_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/AntiInvariant.html#TauCeti.End.bijective_restrict_ker_one_add)). It turns "units die in the minus part" into the minus-part isomorphism.
- **Coinvariants of induced modules** — `S`-coinvariants of a module induced from the trivial subgroup of `G` are induced from the trivial subgroup of `G/S` ([`Rep.quotientToCoinvariantsIndBotIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Induction/TrivialSubgroup.html#Rep.quotientToCoinvariantsIndBotIso)), which makes both sides of the edge map computable.

### Roadmap coverage

Layer 0 is partial. In §0.7 the edge isomorphism and the vanishing theorems are done. Flat vanishing is proved only for commutative groups, which covers the application. The cap product is missing. In §0.3 the rational isomorphism of minus parts is done. Missing are `G`-equivariance (not among the landed statements), the χ-components, `dim U_χ = r`, `det O ≠ 0`, and spanning by `R_H`-units. Nothing appears for §§0.1–0.2, 0.4–0.6, 0.8 or 0.9. Layer 3 is partial: §3.1 and §3.4 are done for Case 1, except the `Λ_(1)`-algebra structure. The Case 2 and 3 algebras (§§3.2–3.3, 3.5–3.6) and the Hecke homomorphism (§§3.7–3.10) are absent. Layers 1, 2, 4 and 5 are unassessed: no evidence reaches them.

## The frontier

- **χ-components and rank (rest of §0.3)** — take χ⁻¹-eigenspaces after tensoring with `E`, decompose the permutation module on primes above `p`, and show `dim U_χ = dim X_χ = r` with `det O ≠ 0`. No `p`-adic logarithm is needed.
- **The Case 2 and Case 3 Artin algebras (§§3.2–3.3, 3.5–3.6)** — the algebras with the extra generator `y`, their bases of dimension `2^r + 2s − 2` (the README's corrected count) and `2^r + s + t − 2`, and the leading line of `z = π − y`.
- **The cap product (§0.7)** — the pairing `H^q(U, M^∨) × H_q(U, M) → ℂ_p` on chains, its descent to classes and naturality.
- **The regulator and the lower bound (§§0.2, 0.4, 0.6, 0.8)** — per the target file, blocked at the current pins on the Iwasawa logarithm and the Deligne–Ribet `p`-adic `L`-function.
- **The Hecke homomorphism to `W₁` (§§3.7–3.8)** — waits on Layer 2's cuspidal family and PadicFamilies §5.11.
