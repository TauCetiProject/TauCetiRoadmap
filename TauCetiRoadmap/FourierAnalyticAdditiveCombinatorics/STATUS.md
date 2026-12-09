<!--tauceti-status:v1 {"roadmap":"FourierAnalyticAdditiveCombinatorics","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Meshulam's theorem |A| · n ≤ 6 · pⁿ (2.2), by iterating the proved density increment","state":"partial"},{"id":"Layer 3","remaining":"monomial counts, the Croot–Lev–Pach lemma, Ellenberg–Gijswijt and the 𝔽₃ⁿ exponential bound","state":"untouched"},{"id":"Layer 4","remaining":"Bogolyubov's lemma in finite abelian groups (4.1) and in 𝔽_p-vector spaces (4.2)","state":"untouched"}],"readme_sha":"6df732255f05085f392d86e5e83716c44a72e2ae58f9b2596e11c39ad26fee28","roadmap":"FourierAnalyticAdditiveCombinatorics","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: FourierAnalyticAdditiveCombinatorics

This file documents the status of the FourierAnalyticAdditiveCombinatorics roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Fourier-analytic layer on character sums and the count of three-term progressions is done. Meshulam's theorem is half built: the density increment is proved, but the iteration to `|A| ≤ 6 pⁿ / n` is not. The polynomial method (Croot–Lev–Pach and Ellenberg–Gijswijt) and Bogolyubov's lemma have not begun.

### Named results

- **The counting lemma** — if every nontrivial character sum of `A ⊆ G` has modulus at most `M ≥ 0`, then `|A|³ ≤ |G| (N₃(A) + M |A|)`, for every finite abelian group `G` with no condition on its order ([`Finset.card_pow_three_le_card_mul_threeAPCount_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/Fourier.html#Finset.card_pow_three_le_card_mul_threeAPCount_add)).
- **A large character sum for progression-free sets** — in a nontrivial finite abelian group, a set free of nontrivial three-term progressions has a nontrivial character sum of modulus at least `|A|²/|G| − 1` ([`Finset.exists_ne_zero_norm_charSum_ge_of_threeAPFree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/Fourier.html#Finset.exists_ne_zero_norm_charSum_ge_of_threeAPFree)).
- **The hyperplane density increment** — a progression-free set of density `α` in a finite vector space `V` over `𝔽_p` with `2|V| ≤ |A|²` has density at least `α + α²/4` on some hyperplane coset; it is stated for any finite `𝔽_p`-vector space, not just `𝔽_pⁿ` ([`Finset.exists_hyperplane_density_increment`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/DensityIncrement.html#Finset.exists_hyperplane_density_increment)).
- **The counting identity for three-term progressions** — `|G| · N₃(A)` equals the sum over all characters `ψ` of `S_A(ψ)² · ∑_{y ∈ A} ψ(−2y)`, counting trivial progressions too ([`Finset.card_mul_threeAPCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/Fourier.html#Finset.card_mul_threeAPCount)).
- **Parseval's identity for a set** — the squared moduli of the character sums of `A` add up to `|G| · |A|`, and the nontrivial ones to `|G| · |A| − |A|²` ([`Finset.sum_norm_charSum_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/CharSum.html#Finset.sum_norm_charSum_sq)).

### Notable definitions and infrastructure

- **Character sums of a set** — the unnormalized sum `∑_{a ∈ A} ψ(a)`, the object every Fourier statement here is phrased in. It is also what Layer 4 will need for Bogolyubov's lemma ([`Finset.charSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/CharSum.html#Finset.charSum)).
- **The progression count** — the number of triples in `A³` with `x + z = 2y`. It equals `|A|` exactly for progression-free sets, which turns `ThreeAPFree` into an equation the character identity can use ([`Finset.threeAPCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/Fourier.html#Finset.threeAPCount)).
- **The fiber lemma** — a nontrivial character sum along a map to a finite group forces a fiber larger than average by the modulus of the sum divided by the group order. This is the pigeonhole step behind the density increment ([`Finset.exists_card_add_norm_sum_le_card_mul_card_filter`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/Fiber.html#Finset.exists_card_add_norm_sum_le_card_mul_card_filter)).

### Roadmap coverage

Layer 1 is done: Parseval's identity (1.1), the counting identity (1.2), the counting lemma (1.3) and the large character sum (1.4) are all proved. Layer 2 is partial: the density increment (2.1) is proved, and Meshulam's theorem with the constant `6` (2.2) is not. Layers 3 (monomial counts, Croot–Lev–Pach, Ellenberg–Gijswijt, the `3 · 2.756ⁿ` cap-set bound) and 4 (Bogolyubov's lemma in finite abelian groups and over `𝔽_p`) are untouched.

## The frontier

- **Meshulam's theorem (2.2)** — iterate the density increment through hyperplane cosets, transporting progression-freeness to `ker φ` and identifying that with a space of dimension one less, until `|A_i|² < 2 · pⁿ⁻ⁱ`; then turn the step count into `|A| · n ≤ 6 · pⁿ` through the logarithm estimate in the README. The case `p = 2` is separate and trivial. All of its prerequisites have landed.
- **Bogolyubov's lemma in a finite abelian group (4.1)** — the fourfold representation count as a character sum, plus Parseval's identity, which is already proved. No other blocker.
- **Monomial counts (3.1)** — define `m(q, n, d)` and prove monotonicity, the complement bound `qⁿ − m_d ≤ m_((q−1)n−d)` and the trinomial formula for `q = 3`. Layer 3 depends on no other layer and can start at once.
- **The Croot–Lev–Pach lemma (3.2)** — the rank bound `2 m(q, n, d/2)` for the matrix `P(α a + β b)`; it needs 3.1.
- **Bogolyubov's lemma over `𝔽_p` (4.2)** — intersect the kernels of the characters from 4.1 to get a subspace of codimension less than `1/α²` inside `A + A − A − A`; it needs 4.1.
