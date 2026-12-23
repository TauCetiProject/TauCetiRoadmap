<!--tauceti-status:v1 {"roadmap":"PrimeProductIntervals","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"only the theta-increment sum identity exists; prime-count lower bound, increment measurability/L² integrability, exceptional-set bound and reciprocal-volume lemma remain","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"theta moment J(Y,d), balanced-product finset, bounds_of_two_scales and bounds_of_global_moment","state":"untouched"}],"readme_sha":"86a3eb8dbc8ddcc074da08600bcc005d7d8bcd438481a38db33212fdd17ab944","roadmap":"PrimeProductIntervals","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: PrimeProductIntervals

This file documents the status of the PrimeProductIntervals roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the incidence step that bounds how long each prime pair is counted, is done. Layer 1 has only a general identity for theta increments, which was already in the library. The exceptional-start estimate and the reciprocal change of variables have not begun, and neither has Layer 3, so neither headline theorem, `bounds_of_two_scales` or `bounds_of_global_moment`, is close yet.

### Notable definitions and infrastructure

- **The set of starts shared by a prime pair**: [`pairStarts`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.pairStarts) is [a, b] ∩ [p/u, p) ∩ (x/q, ux/q]. [`mem_pairStarts`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.mem_pairStarts) identifies it with the starts t at which p and q both occupy their moving windows (t, ut] and (x/t, ux/t]. It is also proved measurable. This is the object the Layer 3 incidence argument integrates.
- **The per-pair length bound and its integrated form**: with u = 1 + d and d ≥ 0, each pair's set of starts has measure at most d·b ([`volume_pairStarts_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.volume_pairStarts_le)). So the integral over starts of the indicator sum for any finite family of pairs is at most d·b times the size of the family ([`lintegral_sum_indicator_pairStarts_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.lintegral_sum_indicator_pairStarts_le)). This is the upper half of Henriksson's incidence comparison, in which a fixed pair contributes at most 2dN.
- **Products determine balanced factor pairs**: [`Nat.injOn_mul_of_prime_of_le`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Prime/Finset.html#Nat.injOn_mul_of_prime_of_le) says (p, q) ↦ pq is injective on pairs with p prime and 0 < q ≤ p. Since the bands satisfy q < √x < p, counting pairs and counting distinct products agree.

### Roadmap coverage

Layer 2 is done: the start-set identity, the length bound, the integrated bound over a finite family and the injectivity of the product map have all landed (TauCeti#60449). Layer 1 is partial only in a weak sense. The identity writing θ(b) − θ(a) as the sum of log p over primes in (a, b] exists as [`Chebyshev.theta_sub_theta_eq_sum_Ioc`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/Basic.html#Chebyshev.theta_sub_theta_eq_sum_Ioc), and integrability of θ(t) − t is known. The tree index has none of the roadmap's own Layer 1 targets: no prime-count lower bound from the increment, no square-integrability of the increment error, no exceptional-set estimate and no reciprocal-volume lemma. Layer 3 is untouched: there is no theta moment J(Y, d), no balanced-product finset and neither headline theorem.

## The frontier

- **Exceptional-start estimate (Layer 1, item 2).** Prove (d a/2)²·|E| ≤ J(Y, d) for the set E of starts whose theta increment falls below d v/2. This needs J(Y, d) itself, plus measurability of v ↦ θ((1+d)v) − θ(v) and square-integrability of its error on bounded intervals. Only the increment identity is in place.
- **Reciprocal volume bound (Layer 1, item 3).** Show that v ↦ N²/v sends a measurable subset of [N/2, ∞) to a set of at most four times its measure. This is self-contained one-dimensional change of variables, and the README names the supplier lemma `MeasureTheory.lintegral_image_eq_lintegral_abs_deriv_mul`.
- **Primes from the increment (Layer 1, item 1).** Show that dividing θ(b) − θ(a) by log B bounds from below the number of primes in (a, b] when b ≤ B. The sum identity above is the input.
- **Two-scale theorem (Layer 3).** Define the balanced-product finset and prove `bounds_of_two_scales`. This combines the Layer 1 estimates on the bands [3N/2, 2N] and [N/2, 2N/3] with the Layer 2 bound, using 2dN per pair, to get (14/3)√x products and weight 14/9. It is blocked on Layer 1.
- **Global theorem (Layer 3).** Derive the two-scale hypotheses from the Chirre–Hagen moment inequality for x ≥ 9.6·10³⁷. This is explicit real-number arithmetic once the two-scale theorem exists. The passage from RH to that inequality stays outside the roadmap.
