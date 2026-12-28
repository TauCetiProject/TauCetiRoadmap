<!--tauceti-status:v1 {"roadmap":"StructuralRamseyAndTopologicalDynamics","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 cosets versus embeddings; §0.3 BinRel, linearOrders and orbit closures; §0.4 order expansions and Henson graphs","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"compactness for ages (§2.1); finite linear orders, the partite lemma, Nešetřil–Rödl and the ordering property (§§2.2–2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"4335d6470ecf08d61ae2afbf0a39e5526c69ed47ef49b6b396d105954aca165e","roadmap":"StructuralRamseyAndTopologicalDynamics","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: StructuralRamseyAndTopologicalDynamics

This file documents the status of the StructuralRamseyAndTopologicalDynamics roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are started on two sides. Automorphism groups (§0.1) are done. The basic theory of Ramsey classes (§2.1) is done except for compactness. The rest of Layers 0 and 2, all of the topological dynamics of Layer 1, the Kechris–Pestov–Todorčević correspondence and the applications have not begun.

### Named results

- **Ramsey classes are rigid** — a class has the embedding Ramsey property exactly when it has the copy Ramsey property and every member has trivial automorphism group ([`embeddingRamsey_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/Basic.html#TauCeti.embeddingRamsey_iff)). The proof uses three colours and needs no finiteness of `Aut(A)`. It goes through the fact that a fixed-point-free permutation has [a proper 3-colouring](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Cycle/ProperColouring.html#Equiv.Perm.exists_fin_three_apply_ne).
- **Ramsey classes with joint embedding have amalgamation** (Nešetřil; Bodirsky, Theorem 2.13) — [`EmbeddingRamsey.amalgamation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/Basic.html#TauCeti.EmbeddingRamsey.amalgamation). This is the link from Ramsey classes to Fraïssé theory.
- **Automorphism groups are Polish stabilisers** — for a relational language the automorphism group is [the stabiliser of the structure's configuration](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Isomorphism.html#FirstOrder.Language.autGroup_eq_stabilizer) under the logic action. For every language it is closed in `Equiv.Perm M`, and it is [Polish](https://taucetiproject.org/docs/TauCeti/ModelTheory/AutGroup.html#FirstOrder.Language.instPolishSpaceAutGroup) when the structure is countable.

### Notable definitions and infrastructure

- **The embedding and copy Ramsey properties** ([`EmbeddingRamsey`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/Basic.html#TauCeti.EmbeddingRamsey), [`CopyRamsey`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/Basic.html#TauCeti.CopyRamsey)) for classes of bundled `L`-structures, with the embedding form primary as the conventions require. Because they agree on rigid classes ([`CopyRamsey.embeddingRamsey`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/Basic.html#TauCeti.CopyRamsey.embeddingRamsey)), a subset-colouring theorem such as finite Ramsey can be fed straight into the embedding form.
- **The automorphism group** [`autGroup`](https://taucetiproject.org/docs/TauCeti/ModelTheory/AutGroup.html#FirstOrder.Language.autGroup) as a subgroup of `Equiv.Perm M`. For the empty language it is identified with the whole permutation group as a topological group.
- **Open stabiliser bases** — in any group of permutations of a discrete space, the pointwise stabilisers of finite sets form [a neighbourhood basis of the identity](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Perm.html#Subgroup.hasBasis_nhds_one_fixingSubgroup) consisting of open subgroups. This is the input to the KPT colouring criterion (§1.2) and to the uniform-continuity step of §3.3.

### Roadmap coverage

Layer 0 is partial. §0.1 is done. Nothing was found for §0.2 (cosets of pointwise stabilisers versus embeddings), §0.3 (`BinRel`, `linearOrders`, orbit closures, KPT Proposition 7.1) or §0.4 (order expansions, reasonable classes, `K_n`-free graphs and Henson graphs). Tau Ceti's [closedness of the coded linear orders](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/OrderClass.html#TauCeti.RelationalConfiguration.isClosed_linearOrderClass) is available as input for §0.3. Layer 2 is partial. §2.1 is done except for the compactness principle for ages. §§2.2–2.5 (finite linear orders, the partite lemma, Nešetřil–Rödl, the ordering property) have not begun. Layers 1, 3 and 4 are untouched: the index has no flows, extreme amenability, universal minimal flows or group-level unique ergodicity. Tau Ceti's existing `UniquelyErgodic` concerns a single map, and the measure-theoretic natural extension from ClassicalErgodicTheory is there, but not its packaging as a `ℤ`-flow (§1.6).

## The frontier

- **Finite linear orders are a Ramsey class (§2.2).** The [finite hypergraph Ramsey theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Hypergraph.html#TauCeti.exists_hypergraphRamseyProp) is in place. What remains is to read it as the copy Ramsey property of finite linear orders, whose embeddings are determined by their images, and then pass to the embedding form by rigidity. This also unlocks Pestov's theorem once §3.1 exists.
- **Compactness for ages (§2.1).** For the age of a countable structure, the finite form of the Ramsey property is equivalent to the infinite form (Nguyen Van Thé, Proposition 3). It is needed for the (⇒) direction of §3.1.
- **Cosets and embeddings, and spaces of orders (§§0.2–0.3).** For ultrahomogeneous `M`, left cosets of `G_(A)` biject equivariantly with the embeddings `A ↪ M`. Also needed: `BinRel M` as an equivariantly homeomorphic copy of the order-language configurations, `linearOrders M` as a flow, and the finite-restriction description of `X*`.
- **Flows and extreme amenability (§§1.1–1.2).** Define flows and `ExtremelyAmenable`, prove that minimal subflows exist by Zorn's lemma, and prove the KPT colouring criterion. The basis of open subgroups it needs is now present.
- **The partite lemma and Nešetřil–Rödl (§§2.3–2.4).** This is the largest combinatorial step. The [Hales–Jewett theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/HalesJewett.html#Combinatorics.exists_isHJBound) is available. The partite graphs, the Nešetřil–Rödl power and the template invariant all remain.
