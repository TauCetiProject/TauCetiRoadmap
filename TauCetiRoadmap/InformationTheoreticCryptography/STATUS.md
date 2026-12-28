<!--tauceti-status:v1 {"roadmap":"InformationTheoreticCryptography","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"a749f3e391fed8488ab80bf48835198f45d07be512d03ef225d50b6291c9a758","roadmap":"InformationTheoreticCryptography","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: InformationTheoreticCryptography

This file documents the status of the InformationTheoreticCryptography roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done. Layer 1 covers ciphers, perfect secrecy and Shannon's bound. Layer 2 covers secret sharing, up to the characterization of realizable access structures. Layer 3 covers Shamir's scheme and the schemes of monotone span programs. One small item is left: the bound on the number of parties in Shamir's scheme is not stated for the scheme itself.

### Named results

- **Shamir's threshold scheme** — over a finite field with distinct nonzero evaluation points, the scheme with `t` uniform random coefficients realizes the sets of more than `t` parties ([`realizes_shamirScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/Shamir.html#TauCeti.realizes_shamirScheme)). Privacy is also proved in counted form: every share vector of at most `t` parties comes from exactly `|F|^(t − |T|)` coefficient vectors ([`natCard_setOfPred_sharesOn_shamirScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/Shamir.html#TauCeti.natCard_setOfPred_sharesOn_shamirScheme)).
- **The scheme of a monotone span program** — over a finite field, it realizes the sets the program accepts ([`realizes_mspScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/SpanProgram.html#TauCeti.realizes_mspScheme)). It is in fact correct exactly on the accepted sets and private exactly on the rejected ones ([`isPrivateOn_mspScheme_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/SpanProgram.html#TauCeti.isPrivateOn_mspScheme_iff)).
- **Realizable access structures** — take finitely many parties and at least two secrets. A family of coalitions is realized by a perfectly private scheme exactly when it is closed under supersets and does not contain the empty coalition ([`exists_realizes_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/Realizability.html#TauCeti.DistributionScheme.exists_realizes_iff)).
- **Shannon's bound** — take a cipher with countably many keys that is perfectly secure for a nonzero key law. Its messages inject into the keys of positive mass ([`exists_injective_of_isPerfectlySecure`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.exists_injective_of_isPerfectlySecure)). In entropy form, `H(M) ≤ H(K)` whenever message and ciphertext are independent ([`labelEntropy_le_labelEntropy_of_indepFun`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.labelEntropy_le_labelEntropy_of_indepFun)).
- **Perfect secrecy of the one-time pad** — over a finite additive group, the pad `m ↦ m + k` is perfectly secure for a probability key law exactly when that law is uniform ([`isPerfectlySecure_oneTimePad_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.isPerfectlySecure_oneTimePad_iff)).

### Notable definitions and infrastructure

- **Distribution schemes and realization** ([`DistributionScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing.html#TauCeti.DistributionScheme), [`Realizes`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing.html#TauCeti.DistributionScheme.Realizes)) — a scheme realizes a family when every member recovers the secret almost surely and every other finite set has a share law independent of the secret. Layers 2 and 3 both rest on this one notion.
- **Union and intersection schemes** ([`orScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/UnionInter.html#TauCeti.DistributionScheme.orScheme), [`andScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/UnionInter.html#TauCeti.DistributionScheme.andScheme)) — these realize the union and the intersection of two realized families, the latter for secrets in any finite additive group. Composing them gives every access structure a scheme.
- **Privacy from a law-preserving bijection** ([`isPrivateOn_of_measurePreserving`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing.html#TauCeti.DistributionScheme.isPrivateOn_of_measurePreserving)) — a scheme is private on a set when, for any two secrets, some bijection of the random strings that preserves their law carries one secret's shares to the other's. Span-program privacy is proved this way, by a translation of the random vector.

### Roadmap coverage

**Layer 1** is done: §1.1 (with its counting and events forms), §1.2 (both directions of the independence characterization), §1.3 (the one-time pad), §1.4 (Shannon's bound) and §1.5 (its entropy form). Several of these landed under weaker hypotheses than the roadmap's: countably many keys rather than finitely many, and a nonzero key law rather than a probability measure.

**Layer 2** is done: §2.1 (correctness, privacy, the lemma that a set cannot be both correct and private, relabelling of secrets, privacy as independence), §2.2 (the share-size bound, [`card_le_card_share`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing.html#TauCeti.DistributionScheme.Realizes.card_le_card_share)), §2.3 (unions and intersections) and §2.4 (realizable families).

**Layer 3** is done. In §3.1, the theorem and both reconstruction and counted privacy are proved. The correctness and privacy halves come separately under weaker hypotheses: correctness needs more than `t` distinct points, and privacy needs nonzero points of which at most `t` are distinct. The bound of at most `q − 1` parties is present only as a general lemma, [`Nat.card_lt_card_of_injective_of_notMem`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Finite.html#Nat.card_lt_card_of_injective_of_notMem), which applies to the evaluation points. §3.2 is proved, with the acceptance predicate, the scheme and the realization theorem.

## The frontier

- **The party bound for Shamir's scheme (§3.1)** — the statement that injective nonzero points over a field of `q` elements allow at most `q − 1` parties. It is not stated for Shamir's scheme. It follows at once from the general cardinality lemma above, which is already in the tree.
- **Shamir's scheme as a span program (§3.2, Checks)** — the roadmap notes that Shamir's scheme is the program with rows `(1, α_i, …, α_i^t)`. A search of the tree finds no declaration relating the two schemes. This is a check in the roadmap, not a milestone.
- Beyond these, every target the roadmap names is proved. What it lists as out of scope remains so, including universal hashing, share-size lower bounds beyond §2.2 and computational notions.
