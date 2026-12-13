<!--tauceti-status:v1 {"roadmap":"EntropyAndSourceCoding","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"confirming the rest of the 1.1 API, then Shearer's lemma in entropy and counting forms, and Fano's inequality","state":"partial"},{"id":"Layer 2","remaining":"the converse of Kraft's inequality, then the entropy bounds on optimal length, uniquely decodable codes and the binary merge identity","state":"untouched"},{"id":"Layer 3","remaining":"typical sets and the AEP, smallest high-probability sets, and the block source coding theorem","state":"untouched"}],"readme_sha":"a64b73df4e7519e13cecb2afc17c33588c9fc967f775acc0c7f684fefe418c04","roadmap":"EntropyAndSourceCoding","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: EntropyAndSourceCoding

This file documents the status of the EntropyAndSourceCoding roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first milestone has landed: submodularity of the entropy of subfamilies, which opens Layer 1. Shearer's lemma, Fano's inequality, all of Layer 2 (prefix codes and the entropy bounds on optimal length) and all of Layer 3 (memoryless sources and the asymptotic equipartition property) have not begun.

### Named results

**Submodularity of entropy** — for a family of labels into finite types and finite index sets `S`, `T`, the joint labels satisfy `H(X_(S ∪ T)) + H(X_(S ∩ T)) ≤ H(X_S) + H(X_T)` ([`TauCeti.labelEntropy_restrict_union_add_inter_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_restrict_union_add_inter_le)). It is proved under any finite measure, not only a probability measure, and the joint labels are formed by restricting the family to a set of indices rather than through a separate `subLabel` definition (TauCeti#52845).

**Three-label submodularity** — the special case `H(X, Y, Z) + H(Y) ≤ H(X, Y) + H(Y, Z)`, under a finite measure and for `X` and `Z` with measurable fibres, to which the general statement is reduced ([`TauCeti.labelEntropy_pair_pair_add_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_pair_pair_add_le)).

### Notable definitions and infrastructure

**Joint labels over covering index sets** — the entropy of the joint label on a set `R` equals that of the pair of joint labels on two subsets covering `R` ([`TauCeti.labelEntropy_restrict_eq_pair`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_restrict_eq_pair)). This is the relabelling step that turns statements about subfamilies into statements about pairs of labels, the step the roadmap's uncrossing route to Shearer's lemma relies on.

### Roadmap coverage

Layer 1 is partial: the headline inequality of 1.1 is proved, but whether the rest of the 1.1 API (relabelling by an injective map, nonnegativity of conditional entropy, monotonicity in the index set, conditioning reduces entropy, conditional entropy as an average) is available is not established by the evidence here, and 1.2 (Shearer's lemma in both forms) and 1.3 (Fano's inequality) are untouched. Layers 2 and 3 are untouched.

## The frontier

- **Shearer's lemma (1.2)** — both the entropy form `k · H(X) ≤ ∑ⱼ H(X_(Fⱼ))` and the counting form `|T|^k ≤ ∏ⱼ |Tⱼ|` remain. The uncrossing route needs submodularity, now in place, together with monotonicity of entropy in the index set, which still has to be located or proved.
- **The converse of Kraft's inequality (2.1)** — a prefix code with prescribed lengths whenever the Kraft sum is at most `1`. It depends on no other layer and is the gateway to all of Layer 2.
- **Fano's inequality (1.3)** — `H(X | Y) ≤ h(Pₑ) + Pₑ log(|A| − 1)`, needing 1.1 together with the chain rule, the alphabet bound and nonnegativity of mutual information from ProbabilisticAndMetricNumberTheory.
- **Entropy bounds on the optimal expected length (2.2)** — `H(X) ≤ L* log D ≤ H(X) + log D`, with attainment of `L*` and the strict bound when every value has positive probability; waits on 2.1.
- **Typical sets and the asymptotic equipartition property (3.1)** — the counting bound and the probability limit for memoryless sources, from the strong law of large numbers; it needs only the definition of entropy from 1.1 and does not wait on the rest of Layers 1 and 2.
