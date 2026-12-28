<!--tauceti-status:v1 {"roadmap":"FourierAnalyticAdditiveCombinatorics","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"6df732255f05085f392d86e5e83716c44a72e2ae58f9b2596e11c39ad26fee28","roadmap":"FourierAnalyticAdditiveCombinatorics","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: FourierAnalyticAdditiveCombinatorics

This file documents the status of the FourierAnalyticAdditiveCombinatorics roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every theorem in the roadmap is proved, across all four layers. These are the Fourier-analytic count of three-term progressions, Meshulam's theorem in `𝔽_pⁿ`, the polynomial method through the Ellenberg–Gijswijt theorem and the `3 · 2.756ⁿ` cap-set bound, and Bogolyubov's lemma in both forms. The trinomial formula for monomial counts, the one item earlier reports could not find, is now proved as well.

### Named results

- **The Ellenberg–Gijswijt theorem** — over a finite field with `q` elements and `α + β + γ = 0`, a set in a finite vector space whose only solutions of `α a₁ + β a₂ + γ a₃ = 0` are diagonal has at most `3 m(q, n, (q − 1)n/3)` points. Its case `(1, 1, −2)` covers progression-free sets over every finite field ([`Finset.card_le_three_mul_monomialCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/PolynomialMethod.html#Finset.card_le_three_mul_monomialCount)).
- **The cap-set bound** — a subset of a finite `𝔽₃`-vector space of dimension `d` free of nontrivial three-term progressions has at most `3 · 2.756ᵈ` points ([`Finset.card_le_three_mul_two_point_seven_five_six_pow_of_threeAPFree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/PolynomialMethod.html#Finset.card_le_three_mul_two_point_seven_five_six_pow_of_threeAPFree)). It is derived from a form with an explicit base: `3 cᵈ` whenever `(1 + x + x²)³ ≤ c³ x²` for some `x > 0` ([`Finset.card_le_three_mul_pow_of_threeAPFree_of_one_add_add_sq_pow_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/PolynomialMethod.html#Finset.card_le_three_mul_pow_of_threeAPFree_of_one_add_add_sq_pow_le)).
- **Meshulam's theorem** — a progression-free subset of `𝔽_pⁿ` satisfies `|A| · n ≤ 6 pⁿ` for every prime `p`. It is also stated for any finite `𝔽_p`-vector space ([`Finset.card_mul_le_six_mul_of_threeAPFree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/Meshulam.html#Finset.card_mul_le_six_mul_of_threeAPFree)).
- **Bogolyubov's lemma** — in a finite abelian group, fewer than `|G|²/|A|²` characters cut out a Bohr-type set inside `A + A − A − A` ([`Finset.exists_bohr_subset_add_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/Bogolyubov.html#Finset.exists_bohr_subset_add_sub)). Over `𝔽_p`, that sumset contains a subspace of codimension `c` with `c |A|² < |V|²` ([`Finset.exists_submodule_subset_add_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/Bogolyubov.html#Finset.exists_submodule_subset_add_sub)).
- **The counting lemma** — if every nontrivial character sum of `A ⊆ G` has modulus at most `M ≥ 0`, then `|A|³ ≤ |G| (N₃(A) + M |A|)`, with no condition on the order of `G`. This is the Fourier input to Meshulam's density increment ([`Finset.card_pow_three_le_card_mul_threeAPCount_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/Fourier.html#Finset.card_pow_three_le_card_mul_threeAPCount_add)).

### Notable definitions and infrastructure

- **The Croot–Lev–Pach rank bound** — for any polynomial `P` over a finite field, the matrix `(a, b) ↦ P(f a + g b)` has rank at most `2 m(q, n, deg P / 2)`. The Croot–Lev–Pach lemma and the Ellenberg–Gijswijt theorem are both read off it ([`TauCeti.cRank_matrix_eval_add_le_two_mul_monomialCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/CrootLevPach.html#TauCeti.cRank_matrix_eval_add_le_two_mul_monomialCount)).
- **Monomial counts** — `m(q, n, d)` counts the exponent vectors in `Fin n → Fin q` of total degree at most `d` ([`monomialCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/MonomialCount/Basic.html#TauCeti.Combinatorics.Additive.Polynomial.monomialCount)). It is identified with the dimension of a space of polynomials and has a complement bound, and together these turn the rank argument into a size bound. It also has a closed form as a sum of multinomial coefficients, which for `q = 3` is the trinomial sum of the README ([`monomialCount_three_eq_sum_factorial_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/MonomialCount/Multinomial.html#TauCeti.Combinatorics.Additive.Polynomial.monomialCount_three_eq_sum_factorial_div)).
- **Character sums of a set** — the unnormalised sum `∑_{a ∈ A} ψ(a)`. Parseval's identity, the counting identity, Meshulam's increment and Bogolyubov's lemma are all phrased in it ([`Finset.charSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/CharSum.html#Finset.charSum)).

### Roadmap coverage

All four layers are done. Layer 1 covers Parseval's identity, the counting identity, the counting lemma and the large character sum. Layer 2 covers the density increment and Meshulam's theorem with constant `6`. Layer 4 covers Bogolyubov's lemma in finite abelian groups and over `𝔽_p`. Layer 3 is complete in every listed item. In 3.1, the monomial count has its monotonicity, its values at small and large cutoffs, the complement bound and now the trinomial formula, stated for every cutoff `d` and so covering `d = 2n/3`. The layer also has the Croot–Lev–Pach lemma (3.2), the Ellenberg–Gijswijt theorem (3.3), its progression-free form over every finite field (3.4) and the exponential bound in `𝔽₃ⁿ` (3.5), together with an exponential form for every `q`. Of the Layer 3 examples, cap sets of nine and twenty points in `𝔽₃³` and `𝔽₃⁴` and a six-point set in `𝔽₅²` are defined.

## The frontier

- **Beyond the roadmap** — every stated target is proved. The README explicitly excludes the natural next steps, such as Meshulam's `2|G|/rk(G)` for groups of odd order, quantitative Roth in `ℤ/N`, and Bohr sets as objects in their own right. Any continuation would need a new roadmap.
- **Examples** — the index shows the Layer 3 cap sets and the six-point set as definitions, but no documented comparison with the bound, no `𝔽₄` examples and no Layer 4 examples. These illustrate the theorems and are not milestones.
