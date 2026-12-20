<!--tauceti-status:v1 {"roadmap":"DelsarteTheoryOfCodesAndDesigns","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"2.1(b) Krawtchouk eigenmatrices, 2.1(c) junta eigenspaces, and 2.2 theta-prime of Hamming graphs via Krawtchouk certificates","state":"partial"},{"id":"Layer 3","remaining":"the Hamming half (orthogonal arrays) cannot have landed; it waits on 2.1(c)","state":"unassessed"},{"id":"Layer 4","remaining":"isCometric_hamming cannot have landed; it waits on 2.1(b)-(c)","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"a03ff5c8ac0ee9db340417f21ba0204a117e7efa8b3086ea487f8609469c55ca","roadmap":"DelsarteTheoryOfCodesAndDesigns","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: DelsarteTheoryOfCodesAndDesigns

This file documents the status of the DelsarteTheoryOfCodesAndDesigns roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Hamming scheme has been built as an association scheme, with its valencies, which opens Layer 2. Its spectral side, the Krawtchouk eigenmatrices and the eigenspaces of few-coordinate functions, has not started. The reports so far do not establish whether anything has landed for Schrijver's theorem, the Johnson-scheme designs, the cometric schemes or the sphere.

### Named results

- **The Hamming scheme `H(n, q)`**: for an alphabet of at least two letters, sorting pairs of words by Hamming distance gives a symmetric association scheme with `n` classes ([`isAssocScheme_hammingRel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.isAssocScheme_hammingRel)). This is part (a) of the roadmap's milestone 2.1. A [sharp form](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.isAssocScheme_hammingRel_iff) shows that the scheme property holds exactly when `q ≥ 2` or the words are empty.
- **Two-point homogeneity of Hamming space**: any two pairs of words at the same Hamming distance are related by a distance-preserving bijection of the words ([`exists_equiv_hammingDist_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Hamming.html#TauCeti.exists_equiv_hammingDist_eq)). This is the symmetry argument that makes the intersection numbers well defined.
- **The Hamming valencies**: the class of words at distance `i` from a fixed word has `C(n, i)(q − 1)^i` members ([`valency_hammingRel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.valency_hammingRel)).

### Notable definitions and infrastructure

- **The Hamming class function** [`hammingRel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.hammingRel) sends two words to their Hamming distance, as a value in `Fin (n + 1)`. Every Hamming result in Layers 2–4 is stated in terms of it.
- **Valencies from neighbour counts**: [`valency_eq_of_forall_card_filter_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.valency_eq_of_forall_card_filter_eq) computes a valency from a constant neighbour count, without assuming the relation is a scheme. Concrete schemes can therefore have their valencies counted before their scheme property is proved.

### Roadmap coverage

Layer 2 is partial: 2.1(a) is done. 2.1(b), the eigenmatrices `P = Q` given by Krawtchouk values, and 2.1(c), the eigenspaces through `juntaSpan`, are not. Neither is 2.2, which identifies `ϑ′` of the Hamming graphs with the Krawtchouk certificate bound. The Hamming parts of Layer 3 (orthogonal arrays) and of Layer 4 (`isCometric_hamming`) also wait on 2.1. The Hamming relation is new in this window, so none of them can have landed earlier. For Layer 1 (Schrijver's theorem), the Johnson halves of Layers 3 and 4, and Layer 5 (the Delsarte–Goethals–Seidel bounds), the supplied material does not establish what, if anything, exists. They are unassessed rather than untouched.

## The frontier

- **Krawtchouk eigenmatrices (2.1(b))**: build the idempotents from the characters `x ↦ ψ(x ⬝ᵥ w)` of `ZMod q`-valued words, and show that `P_ij = Q_ij = K_j(i)` with Tau Ceti's `krawtchouk`. This is the nearest step, and everything else in the Hamming lane depends on it.
- **Eigenspaces as juntas (2.1(c))**: show that the column space of `E_0 + ⋯ + E_t` is the span of functions depending on at most `t` coordinates. This fixes the idempotent order that designs and the cometric property use.
- **Orthogonal arrays are Delsarte designs (3.1, Hamming half)**: once 2.1(c) is in place, the cylinder-indicator argument of the roadmap applies directly.
- **`ϑ′` of the Hamming graphs (2.2)**: this needs Schrijver's theorem 1.1, the duality remark of Layer 1 (ConvexAnalysisAndDuality 5.3) and 2.1(b). Its status depends on Layer 1, which is not assessed here.
- **The Hamming scheme is cometric (4.1)**: this needs 2.1(b)–(c) and the Krein-parameter definition `IsCometric`.
