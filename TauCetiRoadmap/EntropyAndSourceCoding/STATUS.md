<!--tauceti-status:v1 {"roadmap":"EntropyAndSourceCoding","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2 expected and optimal length with entropy bounds, 2.3 uniquely decodable codes, 2.4 binary siblings and merge identity","state":"partial"},{"id":"Layer 3","remaining":"typical sets and the AEP, smallest high-probability sets, and the block source coding theorem","state":"untouched"}],"readme_sha":"a64b73df4e7519e13cecb2afc17c33588c9fc967f775acc0c7f684fefe418c04","roadmap":"EntropyAndSourceCoding","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: EntropyAndSourceCoding

This file documents the status of the EntropyAndSourceCoding roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: submodularity of entropy, Shearer's lemma in both forms and Fano's inequality are all proved. Layer 2 has its first milestone, prefix codes and the converse of Kraft's inequality, but not yet the optimal expected length or anything that depends on it. Layer 3, memoryless sources and the asymptotic equipartition property, has not begun.

### Named results

**Shearer's lemma** — if every coordinate of a finite family of labels lies in at least `k` of the sets `Fⱼ`, then `k · H(X) ≤ ∑ⱼ H(X_(Fⱼ))`, under a probability (or zero) measure ([`TauCeti.mul_labelEntropy_le_sum_labelEntropy_restrict`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy/Shearer.html#TauCeti.mul_labelEntropy_le_sum_labelEntropy_restrict)).

**Shearer's lemma, counting form** — for `k ≥ 1`, a finite set `T` of families satisfies `|T|^k ≤ ∏ⱼ |Tⱼ|`, where `Tⱼ` is the set of restrictions to `Fⱼ` ([`Finset.card_pow_le_prod_card_image_restrict`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy/Shearer.html#Finset.card_pow_le_prod_card_image_restrict)).

**Fano's inequality** — for any estimate `g(Y)` of a finite-valued label `X` with error probability `Pₑ`, `H(X | Y) ≤ h(Pₑ) + Pₑ log(|A| − 1)` ([`TauCeti.condLabelEntropy_le_binEntropy_add_mul_log`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy/Fano.html#TauCeti.condLabelEntropy_le_binEntropy_add_mul_log)).

**The converse of Kraft's inequality** — over a nonempty alphabet with `D` letters, any lengths with `∑ D^(−ℓᵢ) ≤ 1` are the lengths of a prefix code ([`TauCeti.exists_isPrefixCode_length_eq`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/PrefixCode.html#TauCeti.exists_isPrefixCode_length_eq)).

**Submodularity of entropy** — `H(X_(S ∪ T)) + H(X_(S ∩ T)) ≤ H(X_S) + H(X_T)` for the joint labels of finite subfamilies, under any finite measure ([`TauCeti.labelEntropy_restrict_union_add_inter_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_restrict_union_add_inter_le)).

### Notable definitions and infrastructure

**Shearer's inequality for set functions** — any monotone submodular function on finite sets that vanishes at `∅` satisfies the Shearer bound ([`TauCeti.IsSubmodular.nsmul_le_sum_of_le_card_filter_mem`](https://taucetiproject.org/docs/TauCeti/Order/Lattice/Submodular.html#TauCeti.IsSubmodular.nsmul_le_sum_of_le_card_filter_mem)). The entropy form follows once `S ↦ H(X_S)` is known to be submodular and monotone, so the combinatorics is separated from the probability. This replaces the roadmap's suggested uncrossing on entropies.

**Conditional entropy as an average** — `H(X | Y)` is the average, weighted by `μ (Y = b)`, of the entropies of `X` under the conditional measures `μ[· | Y = b]` ([`TauCeti.condLabelEntropy_eq_sum_mul_labelEntropy_cond`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy/Conditional.html#TauCeti.condLabelEntropy_eq_sum_mul_labelEntropy_cond)). It turns unconditional entropy bounds into conditional ones, as in Fano's inequality.

**Prefix codes** — injective families of words whose codeword set is prefix-free in Mathlib's sense ([`TauCeti.IsPrefixCode`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/PrefixCode.html#TauCeti.IsPrefixCode)). Kraft's inequality is restated in this language, and it is the object over which the optimal expected length of 2.2 will be taken.

### Roadmap coverage

Layer 1 is done. 1.1 has submodularity together with its full API: relabelling by an injection, nonnegativity of conditional entropy, monotonicity in the index set, the fact that conditioning on more cannot increase entropy, and the averaging formula. 1.2 has Shearer's lemma in its entropy and counting forms, and 1.3 has Fano's inequality. The statements use restriction of the family to a finite set rather than a separate `subLabel` definition. Layer 2 is partial: 2.1 is done, while 2.2 (the expected and optimal lengths and their entropy bounds), 2.3 (uniquely decodable codes) and 2.4 (binary siblings and the merge identity) are absent from the tree. Layer 3 is untouched; the tree has no typical sets, block labels or block codes.

## The frontier

- **Entropy bounds on the optimal expected length (2.2)** — define the expected length and `L*`, prove that `L*` is attained for `D ≥ 2`, and prove `H(X) ≤ L* log D ≤ H(X) + log D`, with strict inequality when every value has positive probability. The converse of Kraft's inequality it needs is now in place.
- **Uniquely decodable codes do no better (2.3)** — `L* ≤` the expected length of any injective uniquely decodable code. With 2.1 and Mathlib's Kraft–McMillan inequality this is short once 2.2's definitions exist.
- **Typical sets and the asymptotic equipartition property (3.1)** — the counting bound, the probability limit and the eventual lower bound for memoryless sources, from the strong law of large numbers. It needs only the definition of entropy, so it can proceed alongside Layer 2.
- **The binary sibling property and merge identity (2.4)** — the exchange argument and `L*(X) = L*(merged) + μ(X = a) + μ(X = b)`; waits on 2.2.
- **Smallest high-probability sets and block codes (3.2, 3.3)** — 3.2 waits on 3.1, and 3.3 waits on 2.2 and on additivity of entropy for independent labels. That additivity is in the tree as [`TauCeti.labelEntropy_pair_of_indepFun`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_pair_of_indepFun).
