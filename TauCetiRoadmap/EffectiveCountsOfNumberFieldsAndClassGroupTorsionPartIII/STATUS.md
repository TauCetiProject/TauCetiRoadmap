<!--tauceti-status:v1 {"roadmap":"EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 14","remaining":"the sharp bound 14.1 (tame factor (n−1)/n, floored wild term) and the comparisons 14.2 with the second part's, Serre's and the ramified-support bounds","state":"untouched"},{"id":"Layer 15","remaining":"15.2, the count of fields unramified outside m without 𝒮, and 15.3, the comparison of H(N) with A(d, n)","state":"partial"},{"id":"Layer 16","remaining":"the Galois group on embeddings G_K, its identifications (16.1), and the index condition as ind(G_K) ≥ a (16.2)","state":"untouched"},{"id":"Layer 17","remaining":"the propositions of 17.1, Malle's upper bound given 𝒮 (17.2), and the equivalence with the weak Malle upper bound (17.3)","state":"untouched"},{"id":"Layer 18","remaining":"the unconditional cases 18.1–18.6, including the cubic-field count at a fundamental discriminant","state":"untouched"}],"readme_sha":"7ac0f54e4f4f48bb8f469ebbdd7977c7a497e42b125fc49ce54434d10ef57911","roadmap":"EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII

This file documents the status of the EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first section of Layer 15 is done: the size of Tau Ceti's explicit Hermite count is pinned down from both sides, with log₂ H(N) of the order of (log N)³. The rest of Layer 15 has not begun, and neither have Layers 14 and 16–18: the sharp root-discriminant bound, the Galois group on embeddings and the index condition, Malle's upper bound, and the unconditional low-degree cases.

### Named results

- **The size of the explicit Hermite count**: for every natural N, with L = log₂ N, the explicit bound H(N) for the number of number fields of absolute discriminant at most N satisfies 0.32·L³ ≤ log₂ H(N) ≤ 2·(L + 3)³ ([`mul_logb_pow_three_le_logb_hermiteCountBound_and_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Size.html#NumberField.mul_logb_pow_three_le_logb_hermiteCountBound_and_le)). This is the roadmap's §15.1(iii), one of its seven formal headline statements.
- **Two-sided bounds in terms of the degree bound**: the finer estimates (D_N + 1)·D_N·L/2 ≤ log₂ H(N) ≤ (D_N + 1)(D_N(L/2 + D_N + 2) + 3) + log₂ D_N, where D_N is the degree bound of Hermite's theorem ([`mul_logb_le_logb_hermiteCountBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Size.html#NumberField.mul_logb_le_logb_hermiteCountBound), [`logb_hermiteCountBound_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Size.html#NumberField.logb_hermiteCountBound_le)).
- **The degree bound is linear in log N**: D_N lies above 0.8·log₂ N − 1 ([`mul_logb_sub_lt_rankOfDiscrBdd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Size.html#NumberField.hermiteTheorem.mul_logb_sub_lt_rankOfDiscrBdd)) and is at most log₂ N + 1 ([`rankOfDiscrBdd_le_logb_add_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Size.html#NumberField.hermiteTheorem.rankOfDiscrBdd_le_logb_add_one)).
- **Monotonicity of the Hermite count**: H(N) ≤ H(N′) whenever N ≤ N′ ([`monotone_hermiteCountBound_rankOfDiscrBdd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.html#NumberField.monotone_hermiteCountBound_rankOfDiscrBdd)), which follows from the monotonicity of the degree, Minkowski and coefficient bounds separately.

### Notable definitions and infrastructure

- **The explicit Hermite count** H(D, C) ([`hermiteCountBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.html#NumberField.hermiteCountBound)) and the cardinality bound it satisfies were already in the tree. They are the object that §15.1 measures and that §15.2 will evaluate at the discriminant bound N_d(m).

### Roadmap coverage

Layer 15 is partial. §15.1 (i)–(iv) are all proved. §15.2, the count of the fields of degree at most d unramified outside m without 𝒮, and §15.3, the comparison of H(N) with the constants A(d, n), are not in the tree. A search found no `fieldsUnramifiedOutside` or `discrBoundUnramifiedOutside`. Layer 14 is untouched as far as its sharp form goes. The tree has a root-discriminant bound for extensions unramified outside a finite set ([`log_rootDiscr_le_of_isUnramifiedIn_of_not_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RamifiedSupport/RootDiscr.html#TauCeti.NumberField.log_rootDiscr_le_of_isUnramifiedIn_of_not_mem)), but nothing shows it carries the floored wild term and the tame factor (n − 1)/n of §14.1. Layers 16, 17 and 18 are untouched. None of `galoisGroupOnEmbeddings`, `malleIndex`, `MalleCountBound`, `malleCount` or `ncard_cubic_embeddedDiscr_eq_discr` appears in the tree.

## The frontier

- **The sharp root-discriminant bound (§14.1)**: prove the bound with tame term (n − 1)/(n·[K:ℚ])·Σ log N(v) and wild term Σ ⌊log_p n⌋·log p. The route the README gives uses the different-exponent bound and the root-discriminant formula that Tau Ceti already has. It is also the input to §15.2's discriminant bound N_d(m).
- **Fields unramified outside m without 𝒮 (§15.2)**: define U(d, m) and N_d(m), and then combine the form of §14.1 over ℚ with §15.1 to get #U(d, m) ≤ 2^(2·(d·log₂(rad(m)·lcm(1, …, d)) + 3)³). The prerequisite is §14.1.
- **The Hermite count against A(d, n) (§15.3)**: the three comparisons (a)–(c). With §15.1 done, the README's route needs only the tower constants A(d, n), the monotonicity of `Nat.tower` and Mathlib's degree bound in Hermite's theorem.
- **The Galois group on embeddings and the index condition (§§16.1–16.2)**: define G_K as the permutations of Hom(K, A) that automorphisms of A induce, and prove that Ind(a) holds exactly when ind(G_K) ≥ a. Layer 17's Malle bound and its equivalence with the weak Malle upper bound depend on this.
- **Cubic fields of a fundamental discriminant (§18.3)**: the unconditional count 3·(#Cl(ℚ(√D′))[3] − 1)/2. It is independent of 𝒮 and of Layers 16–17.
