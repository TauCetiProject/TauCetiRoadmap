<!--tauceti-status:v1 {"roadmap":"FourierAnalyticAdditiveCombinatorics","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"6df732255f05085f392d86e5e83716c44a72e2ae58f9b2596e11c39ad26fee28","roadmap":"FourierAnalyticAdditiveCombinatorics","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: FourierAnalyticAdditiveCombinatorics

This file documents the status of the FourierAnalyticAdditiveCombinatorics roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers have their theorems proved: the Fourier-analytic counting of three-term progressions, Meshulam's theorem in `𝔽_pⁿ`, the polynomial method through the Ellenberg–Gijswijt theorem and the `3 · 2.756ⁿ` cap-set bound, and Bogolyubov's lemma in both forms. One auxiliary item is not stated as such: the trinomial-coefficient formula for the monomial count `m(3, n, 2n/3)`. The proved route to the cap-set bound does not need it.

### Named results

- **The Ellenberg–Gijswijt theorem**: over a finite field with `q` elements and `α + β + γ = 0`, a set in a finite vector space whose only solutions of `α a₁ + β a₂ + γ a₃ = 0` are diagonal has at most `3 m(q, n, (q − 1)n/3)` points. Its case `(1, 1, −2)` covers progression-free sets over every finite field ([`Finset.card_le_three_mul_monomialCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/PolynomialMethod.html#Finset.card_le_three_mul_monomialCount)).
- **The cap-set bound**: a subset of `𝔽₃ⁿ` free of nontrivial three-term progressions has at most `3 · 2.756ⁿ` points. It comes from the bound `3 (1 + x + x²)ⁿ / x^(2n/3)`, which holds for every `x > 0` ([`Finset.card_le_three_mul_two_point_seven_five_six_pow_of_threeAPFree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/PolynomialMethod.html#Finset.card_le_three_mul_two_point_seven_five_six_pow_of_threeAPFree)).
- **Meshulam's theorem**: a progression-free subset of `𝔽_pⁿ` satisfies `|A| · n ≤ 6 pⁿ` for every prime `p`. It is also stated for any finite `𝔽_p`-vector space ([`Finset.card_mul_le_six_mul_of_threeAPFree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/Meshulam.html#Finset.card_mul_le_six_mul_of_threeAPFree)).
- **Bogolyubov's lemma over `𝔽_p`**: for nonempty `A` in a finite `𝔽_p`-vector space `V`, the set `A + A − A − A` contains a subspace of codimension `c` with `c |A|² < |V|²`. The version for any finite abelian group, with a Bohr-type set cut out by fewer than `|G|²/|A|²` characters, is [`Finset.exists_bohr_subset_add_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/Bogolyubov.html#Finset.exists_bohr_subset_add_sub) ([`Finset.exists_submodule_subset_add_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/Bogolyubov.html#Finset.exists_submodule_subset_add_sub)).
- **The counting lemma**: if every nontrivial character sum of `A ⊆ G` has modulus at most `M ≥ 0`, then `|A|³ ≤ |G| (N₃(A) + M |A|)`, with no condition on the order of `G`. This is the Fourier input to Meshulam's density increment ([`Finset.card_pow_three_le_card_mul_threeAPCount_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/AP/Three/Fourier.html#Finset.card_pow_three_le_card_mul_threeAPCount_add)).

### Notable definitions and infrastructure

- **The Croot–Lev–Pach rank bound**: for any polynomial `P` over a finite field, the matrix `(a, b) ↦ P(f a + g b)` has rank at most `2 m(q, n, deg P / 2)`. The Croot–Lev–Pach lemma and Ellenberg–Gijswijt are read off this bound ([`TauCeti.cRank_matrix_eval_add_le_two_mul_monomialCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/CrootLevPach.html#TauCeti.cRank_matrix_eval_add_le_two_mul_monomialCount)).
- **Monomial counts**: the number of exponent vectors in `Fin n → Fin q` of total degree at most a real `d`. It is identified with the dimension of the corresponding space of polynomials and has a complement bound, which together turn the rank argument into a size bound ([`monomialCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/MonomialCount/Basic.html#TauCeti.Combinatorics.Additive.Polynomial.monomialCount)).
- **Character sums of a set**: the unnormalised sum `∑_{a ∈ A} ψ(a)`. Parseval's identity, the counting identity, Meshulam's increment and Bogolyubov's lemma are all phrased in it ([`Finset.charSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Fourier/CharSum.html#Finset.charSum)).

### Roadmap coverage

Layer 1 (Parseval's identity, the counting identity, the counting lemma, the large character sum) is done, and so are Layer 2 (the density increment and Meshulam's theorem with constant `6`) and Layer 4 (Bogolyubov's lemma in finite abelian groups and over `𝔽_p`). Layer 3 is done in all of its theorems: the Croot–Lev–Pach lemma (3.2), Ellenberg–Gijswijt (3.3), its progression-free form over every finite field (3.4) and the exponential bound in `𝔽₃ⁿ` (3.5), together with an exponential form for every `q`. Of the properties of monomial counts listed in 3.1, monotonicity, the values at small and large cutoffs and the complement bound are proved. A search of the index finds no statement of the trinomial-coefficient formula for `m(3, n, 2n/3)`. The exponential bound is reached by weighting monomials directly instead.

## The frontier

- **The trinomial formula (3.1)**: express `m(3, n, 2n/3)` as the sum of `n!/(a! b! c!)` over `a + b + c = n` with `b + 2c ≤ 2n/3`. This is the only listed item of the roadmap not found in the index. Nothing depends on it.
- **Beyond the roadmap**: every other stated target is proved. The README explicitly excludes the natural next steps, such as Meshulam's `2|G|/rk(G)` for groups of odd order, quantitative Roth in `ℤ/N`, and Bohr sets as objects. A continuation would need a new roadmap.
