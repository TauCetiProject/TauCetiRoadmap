<!--tauceti-status:v1 {"roadmap":"PrimeProductIntervals","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the reciprocal-volume lemma: v ↦ N²/v maps measurable E ⊆ [N/2, ∞) to a set of measure at most 4|E|","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"balanced-product finset, bounds_of_two_scales and bounds_of_global_moment (only the theta moment J(Y,d) is defined)","state":"untouched"}],"readme_sha":"86a3eb8dbc8ddcc074da08600bcc005d7d8bcd438481a38db33212fdd17ab944","roadmap":"PrimeProductIntervals","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: PrimeProductIntervals

This file documents the status of the PrimeProductIntervals roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the incidence bound on how long each prime pair is counted, is done. Layer 1 is done except for the reciprocal-volume lemma for v ↦ N²/v. Layer 3 has not begun: the theta moment it takes as a hypothesis is defined, but neither `bounds_of_two_scales` nor `bounds_of_global_moment` exists yet.

### Named results

- **The exceptional-start estimate** — when 1 ≤ a ≤ b ≤ Y and d ≥ 0, the set E of starts in (a, b] whose theta increment falls below d v/2 satisfies (d a/2)²·|E| ≤ J(Y, d). This is the bound Henriksson applies to each of the two bands ([`sq_mul_measureReal_exceptionalStarts_le_thetaMoment`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/ExceptionalStarts.html#TauCeti.sq_mul_measureReal_exceptionalStarts_le_thetaMoment)).
- **Primes from a theta increment** — if x ≤ B and B > 1, the number of primes in (y, x] is at least (θ(x) − θ(y))/log B ([`theta_sub_theta_div_log_le_card`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/Basic.html#Chebyshev.theta_sub_theta_div_log_le_card)).
- **The per-pair length bound** — with u = 1 + d, the starts at which a pair (p, q) occupies both moving windows form a set of measure at most d·b. Integrating the indicators of any finite family of pairs therefore gives at most d·b times the number of pairs ([`volume_pairStarts_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.volume_pairStarts_le), [`lintegral_sum_indicator_pairStarts_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.lintegral_sum_indicator_pairStarts_le)).
- **Products determine balanced factor pairs** — (p, q) ↦ pq is injective on pairs with p prime and 0 < q ≤ p, so counting pairs in the bands q < √x < p is the same as counting products ([`Nat.injOn_mul_of_prime_of_le`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Prime/Finset.html#Nat.injOn_mul_of_prime_of_le)).

### Notable definitions and infrastructure

- **The theta moment J(Y, d)**: [`thetaMoment`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/ExceptionalStarts.html#TauCeti.thetaMoment) is ∫₁^Y (θ((1+d)v) − θ(v) − d v)² dv. Both headline theorems of Layer 3 state their hypotheses in terms of this quantity, and the Chirre–Hagen inequality bounds it.
- **Exceptional starts and their regularity**: [`exceptionalStarts`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/ExceptionalStarts.html#TauCeti.exceptionalStarts) is a measurable set. The increment v ↦ θ(cv) − θ(v) is measurable, and its squared error is integrable on bounded intervals ([`intervalIntegrable_theta_mul_sub_theta_sub_mul_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/Integrability.html#Chebyshev.intervalIntegrable_theta_mul_sub_theta_sub_mul_sq)). Together these make J(Y, d) a genuine integral that can be restricted to E.
- **The set of starts shared by a prime pair**: [`pairStarts`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeProducts/PairStarts.html#TauCeti.pairStarts) is [a, b] ∩ [p/u, p) ∩ (x/q, ux/q]. It is identified with the starts at which both factors lie in their windows, and it is the object the Layer 3 incidence argument integrates.

### Roadmap coverage

Layer 2 is done. Layer 1 is partial. Items 1 and 2 are done: the sum identity for θ(b) − θ(a), the prime-count lower bound, measurability and square-integrability of the increment, and the exceptional-start estimate. Item 3, the bound |N²/E| ≤ 4|E| for measurable E ⊆ [N/2, ∞), is not in the tree index. Layer 3 is untouched apart from the definition of J(Y, d). There is no balanced-product finset, no two-scale theorem and no global theorem.

## The frontier

- **Reciprocal volume bound (Layer 1, item 3).** Show that v ↦ N²/v sends a measurable subset of [N/2, ∞) to a set of at most four times its measure. This is self-contained one-dimensional change of variables, and the README names the supplier lemma `MeasureTheory.lintegral_image_eq_lintegral_abs_deriv_mul`. It is the last Layer 1 item.
- **Balanced products (Layer 3).** Define the finite set of products pq in (x, x + 384√x (log x)²) with √x/2 < q < √x < p < 3√x, and record their weight via least prime factors. The injectivity lemma above already identifies these products with their factor pairs.
- **Two-scale theorem (Layer 3).** Prove `bounds_of_two_scales`, which assumes J(Y, d) ≤ 3dY²L² at Y = 2N and Y = 2N/3. Apply the exceptional-start estimate on [3N/2, 2N] and [N/2, 2N/3], pull the second band back through t ↦ x/t, and compare with the 2dN-per-pair bound. This gives (14/3)√x products and weight 14/9. It waits only on the reciprocal volume bound and the balanced-product set.
- **Global theorem (Layer 3).** Derive the two-scale hypotheses from the Chirre–Hagen moment inequality for x ≥ 9.6·10³⁷. This is explicit real-number arithmetic once the two-scale theorem exists. The passage from RH to that inequality stays outside the roadmap.
