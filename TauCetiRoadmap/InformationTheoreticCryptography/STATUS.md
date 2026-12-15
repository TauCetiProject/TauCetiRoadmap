<!--tauceti-status:v1 {"roadmap":"InformationTheoreticCryptography","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.1 Shamir's scheme realizes the sets of more than t parties; §3.2 the scheme of a monotone span program realizes the sets it accepts","state":"untouched"}],"readme_sha":"a749f3e391fed8488ab80bf48835198f45d07be512d03ef225d50b6291c9a758","roadmap":"InformationTheoreticCryptography","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: InformationTheoreticCryptography

This file documents the status of the InformationTheoreticCryptography roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (ciphers, perfect secrecy and Shannon's bound) and Layer 2 (secret sharing, up to the characterization of realizable access structures) are done. Layer 3 has not begun: nothing for Shamir's scheme or for monotone span programs is in the tree.

### Named results

- **Realizable access structures** — for finitely many parties and at least two secrets, a family of coalitions is realized by a perfectly private scheme exactly when it is closed under supersets and does not contain the empty coalition ([`exists_realizes_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/Realizability.html#TauCeti.DistributionScheme.exists_realizes_iff)).
- **The share-size bound** — if a scheme realizes a family, `B` is authorized and `B` minus party `j` is not, then the share of `j` takes at least as many values as the secret ([`card_le_card_share`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing.html#TauCeti.DistributionScheme.Realizes.card_le_card_share)). Neither monotonicity nor minimality of `B` is assumed.
- **Shannon's bound** — a cipher with countably many keys that is perfectly secure for a nonzero key law has its messages injected into the keys of positive mass ([`exists_injective_of_isPerfectlySecure`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.exists_injective_of_isPerfectlySecure)). In entropy form, `H(M) ≤ H(K)` whenever message and ciphertext are independent ([`labelEntropy_le_labelEntropy_of_indepFun`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.labelEntropy_le_labelEntropy_of_indepFun)).
- **Perfect security as independence** — for a key independent of the message, perfect security is the independence of message and ciphertext when every message has positive probability ([`isPerfectlySecure_iff_indepFun`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.isPerfectlySecure_iff_indepFun)). The forward direction needs only countably many keys and messages, where the roadmap assumed finitely many ([`indepFun_enc_of_isPerfectlySecure`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.indepFun_enc_of_isPerfectlySecure)).
- **Perfect secrecy of the one-time pad** — over a finite additive group, the pad `m ↦ m + k` is perfectly secure for a probability key law exactly when that law is uniform ([`isPerfectlySecure_oneTimePad_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.isPerfectlySecure_oneTimePad_iff)).

### Notable definitions and infrastructure

- **Distribution schemes and realization** ([`DistributionScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing.html#TauCeti.DistributionScheme), [`Realizes`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing.html#TauCeti.DistributionScheme.Realizes)) — a scheme realizes a family when every member recovers the secret almost surely and every other finite set has a share law independent of the secret. These are the only Layer 2 notions that Layer 3 needs, and they are in place.
- **Union and intersection schemes** ([`orScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/UnionInter.html#TauCeti.DistributionScheme.orScheme), [`andScheme`](https://taucetiproject.org/docs/TauCeti/InformationTheory/SecretSharing/UnionInter.html#TauCeti.DistributionScheme.andScheme)) — they realize the union and the intersection of two realized families, the latter for secrets in any finite additive group. Composing them is how every access structure gets a scheme.
- **Perfect security for an arbitrary key law** ([`IsPerfectlySecure`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.IsPerfectlySecure)) — the ciphertext law does not depend on the message. Since the key law need not be uniform, the one-time pad theorem can have a converse.

### Roadmap coverage

Layer 1 is done. §1.1 (definitions, counting and events forms), §1.2 (independence, both directions), §1.3 (the one-time pad), §1.4 (Shannon's bound) and §1.5 (its entropy form) are all proved. Layer 2 is done. §2.1 (correctness, privacy, the correct-and-private lemma, relabelling of secrets, privacy as independence), §2.2 (the share-size bound), §2.3 (unions and intersections) and §2.4 (realizable families) are all proved. Layer 3 is untouched. A search of the tree finds neither Shamir's polynomial or scheme nor a monotone span program or its scheme.

## The frontier

- **Shamir's threshold scheme (§3.1)** — the scheme with uniform random coefficients over a finite field, and the theorem that with injective nonzero evaluation points it realizes the sets of more than `t` parties. This needs Lagrange reconstruction, privacy in counted form via an invertible Vandermonde block, and the bound of at most `q − 1` parties. According to the roadmap, the interpolation and Vandermonde tools come from Mathlib, and the §2.1 definitions it needs are in place.
- **Monotone span programs (§3.2)** — the acceptance predicate and the scheme `M (s, r)`, and the theorem that the scheme realizes the sets the program accepts. It is independent of §3.1 and also needs only the §2.1 definitions.
