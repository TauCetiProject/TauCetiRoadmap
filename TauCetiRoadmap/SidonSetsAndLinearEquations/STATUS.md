<!--tauceti-status:v1 {"roadmap":"SidonSetsAndLinearEquations","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Bose's sets (2.2): q residues modulo q² − 1 forming a Sidon set, with the exact count of differences","state":"partial"},{"id":"Layer 3","remaining":"the 2|G|/7 sum-free bound in finite abelian groups (3.3)","state":"partial"},{"id":"Layer 4","remaining":"Behrend's construction for convex equations (4.2)","state":"partial"}],"readme_sha":"7703f5d4229c4efe6a0a313d18a53e21109d5619e587568b28ff1085562de08d","roadmap":"SidonSetsAndLinearEquations","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: SidonSetsAndLinearEquations

This file documents the status of the SidonSetsAndLinearEquations roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is done apart from Bose's sets: Singer's theorem and the asymptotic size of the largest Sidon set are both proved. Layer 3 has Erdős's sum-free theorem but not the `2|G|/7` bound. Layer 4 has Ruzsa's bound and the non-invariant equations but not Behrend's construction for convex equations.

### Named results

- **The size of the largest Sidon set** — the largest Sidon subset of `{1, …, N}` has asymptotically `√N` elements. The upper half is the Erdős–Turán–Lindström bound and the lower half comes from Singer's sets, with an explicit `√N / 2` for every `N` ([`TauCeti.sidonNumber_isEquivalent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/SidonNumber.html#TauCeti.sidonNumber_isEquivalent)).
- **Singer's theorem** — for every finite field with `q` elements, some Sidon set of `q + 1` residues modulo `q² + q + 1` represents every nonzero residue as a difference ([`TauCeti.exists_perfect_difference_set`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Singer.html#TauCeti.exists_perfect_difference_set)).
- **The Erdős–Turán–Lindström bound** — a Sidon set inside `{1, …, N}` has fewer than `√N + N^(1/4) + 1` elements ([`Finset.IsSidon.card_lt_sqrt_add_rpow_add_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/UpperBound.html#Finset.IsSidon.card_lt_sqrt_add_rpow_add_one)).
- **Ruzsa's bound for symmetric equations** — suppose `A ⊆ {1, …, N}` has no solution of `a₁x₁ + ⋯ + a_kx_k = a₁y₁ + ⋯ + a_ky_k` in `2k` distinct elements, with `k ≥ 2` and nonzero coefficients. Then `|A|²` is at most a constant times `N` ([`TauCeti.card_sq_le_of_forall_not_injective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/LinearEquation/Ruzsa.html#TauCeti.card_sq_le_of_forall_not_injective)).
- **Erdős's theorem on sum-free subsets, with the Alon–Kleitman constant** — every nonempty set of `n` nonzero integers contains a sum-free subset `B` with `3|B| ≥ n + 1` ([`TauCeti.exists_isSumFree_card_add_one_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/SumFree/Erdos.html#TauCeti.exists_isSumFree_card_add_one_le)).

### Notable definitions and infrastructure

- **Sidon sets** ([`Finset.IsSidon`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Basic.html#Finset.IsSidon)) are defined in the strong form the roadmap fixes. They come with the difference form and the energy identity. The difference form is what makes Singer's sets perfect difference sets, and it is what Bose's sets will need.
- **The Sidon number** ([`TauCeti.sidonNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/SidonNumber.html#TauCeti.sidonNumber)) is the largest size of a Sidon subset of `{1, …, N}`. It is characterised by attainment and monotonicity. With the [transfer from residues to integers](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/SidonNumber.html#Finset.IsSidon.exists_subset_Icc_card_eq), any Sidon set modulo `m` becomes a lower bound for `sidonNumber m`.
- **The middle third of `ℤ/p` is sum-free** for `p = 3j + 2` ([`TauCeti.isSumFree_image_natCast_Icc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/SumFree/Erdos.html#TauCeti.isSumFree_image_natCast_Icc)). It drives Erdős's theorem, and the same intervals are what the `2|G|/7` bound needs in `ℤ/p`.

### Roadmap coverage

- **Layer 1 (1.1–1.4)** is done.
- **Layer 2** is done except for Bose's sets (2.2), which have no counterpart in the tree. The other three items are proved:
  - The Erdős–Turán set (2.1), whose roadmap statement `erdosTuranSet_spec` is split into three lemmas.
  - Singer's sets and Singer's theorem (2.3), which no earlier report recorded as landed.
  - The explicit and asymptotic size of the largest Sidon set (2.4).
- **Layer 3** is partial. Sum-free sets (3.1) and Erdős's theorem (3.2) are proved, but the `2|G|/7` bound for finite abelian groups (3.3) is not.
- **Layer 4** is partial. Ruzsa's bound (4.1) and the solution-free sets for non-invariant equations (4.3) are proved. Behrend's construction for convex equations (4.2) is not.

## The frontier

- **Sum-free sets in finite abelian groups (3.3)** — show that every finite abelian group with at least two elements has a sum-free subset of at least `2|G|/7` elements. The middle-third lemma covers `p ≡ 2 (mod 3)`. Three pieces remain:
  - the interval for `p ≡ 1 (mod 3)`;
  - the passage to a quotient of prime order;
  - the arithmetic `⌊(p + 1)/3⌋/p ≥ 2/7`.
- **Bose's sets (2.2)** — `q` residues modulo `q² − 1` forming a Sidon set, with the exact count of differences away from the multiples of `q + 1`. This is the degree-two analogue of the Singer construction already in the tree, and it is the only gap left in Layer 2.
- **Behrend's construction for convex equations (4.2)** — a set `A ⊆ {0, …, N − 1}` of size at least `N exp(−3√(2 log 2b)√(log N))` on which `a₁x₁ + ⋯ + a_kx_k = b y` has only trivial solutions. The tree has a three-variable weighted form of the sphere step, [`TauCeti.eq_and_eq_of_add_mul_map_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/NoRelation.html#TauCeti.eq_and_eq_of_add_mul_map_eq), written for another purpose. Two things are still needed: the `k`-variable convexity argument and the choice of parameters behind the stated bound.
