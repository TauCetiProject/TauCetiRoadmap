<!--tauceti-status:v1 {"roadmap":"InformationTheoreticCryptography","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea","ts":"2026-12-07T03:28:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 perfect security as independence of message and ciphertext, and §1.5 the entropy form H(M) ≤ H(K)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"a749f3e391fed8488ab80bf48835198f45d07be512d03ef225d50b6291c9a758","roadmap":"InformationTheoreticCryptography","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
# Status: InformationTheoreticCryptography

This file documents the status of the InformationTheoreticCryptography roadmap up until `268e28a` (2026-12-07T03:28:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly done. Perfect security, the one-time pad and Shannon's counting bound are all proved, but two parts are still open: the characterization of perfect security by independence and the entropy form of the bound. The secret-sharing layer and the linear-schemes layer have not begun.

### Named results

- **Shannon's bound** — if a cipher with countably many keys is perfectly secure for a nonzero key law, the messages inject into the keys of positive mass ([`exists_injective_of_isPerfectlySecure`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.exists_injective_of_isPerfectlySecure)). This is more general than the roadmap asks, which assumes a probability measure.
- **Shannon's bound, counting form** — for finitely many keys, a perfectly secure cipher has at most as many messages as keys ([`natCard_le_natCard_of_isPerfectlySecure`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.natCard_le_natCard_of_isPerfectlySecure)). A cardinal version covers countably many keys ([`enatCard_le_enatCard_of_isPerfectlySecure`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.enatCard_le_enatCard_of_isPerfectlySecure)).
- **Perfect secrecy of the one-time pad** — over a finite additive group, the pad `m ↦ m + k` is perfectly secure for a probability key law exactly when that law is uniform ([`isPerfectlySecure_oneTimePad_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.isPerfectlySecure_oneTimePad_iff)). Over any additive group, it is perfectly secure exactly when every key has the same mass ([`isPerfectlySecure_oneTimePad_iff_measure_singleton_eq`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.isPerfectlySecure_oneTimePad_iff_measure_singleton_eq)).
- **Perfect security for events** — with countably many keys, the probability that the ciphertext of a message lands in a given set does not depend on the message ([`isPerfectlySecure_iff_forall_set`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.isPerfectlySecure_iff_forall_set)). The roadmap asked for this with finitely many keys.

### Notable definitions and infrastructure

- **Shannon ciphers** ([`ShannonCipher`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher)) — a deterministic encryption map paired with a decryption map that inverts it. This is the object every Layer 1 statement is about.
- **Perfect security for an arbitrary key law** ([`IsPerfectlySecure`](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.IsPerfectlySecure)) — the laws of the ciphertext under any two messages agree. The key law need not be uniform, which is what lets the one-time pad theorem have a converse. Under the uniform law, the definition reduces to [a key count that does not depend on the message](https://taucetiproject.org/docs/TauCeti/InformationTheory/PerfectSecrecy.html#TauCeti.ShannonCipher.isPerfectlySecure_uniformOn_iff).

### Roadmap coverage

In Layer 1, §1.1 (definitions, counting form, events form), §1.3 (the one-time pad) and §1.4 (Shannon's bound) are proved. §1.2 (perfect security as independence of message and ciphertext, in both directions) and §1.5 (the entropy inequality `H(M) ≤ H(K)`) have not landed. So Layer 1 is partial. Layer 2 has nothing yet: distribution schemes, the share-size bound, the union and intersection constructions and the characterization of realizable families are all untouched. Layer 3 (Shamir's scheme and monotone span programs) is also untouched; it depends only on the definitions of §2.1.

## The frontier

- **Perfect security as independence (§1.2)** — both directions remain: perfect security gives independence of message and ciphertext when the key is independent of the message and the message space is finite, and the converse holds when every message has positive probability. The events form already proved is the main step of the route. Everything else comes from Mathlib's independence and `HasLaw`.
- **Distribution schemes (§2.1)** — the definitions of a scheme, correctness on a set, privacy on a set and realizing a family are the gate for all of Layer 2 and Layer 3. Nothing depends on Layer 1, so this can start now.
- **Shannon's bound in entropy form (§1.5)** — `H(Mv) ≤ H(Kv)` when message and ciphertext are independent. It needs the copied `labelEntropy` and the submodularity theorem from EntropyAndSourceCoding §1.1. The material here does not establish whether those have landed.
- **Shamir's threshold scheme (§3.1)** — once §2.1 exists, its supporting tools (Lagrange interpolation and Vandermonde determinants) come from Mathlib, according to the roadmap.
- **Realizable access structures (§2.4)** — the characterization of realizable families (upper sets that do not contain the empty set). It waits on the definitions and the correct-and-private lemma of §2.1, and on the union and intersection schemes of §2.3.
