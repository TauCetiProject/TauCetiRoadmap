<!--tauceti-status:v1 {"roadmap":"StrongPerfectGraphTheorem","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"induced-path API and closing-up lemma (§1.1), path parity and bipartite graphs Berge (§1.2), perfect graphs are Berge (§1.3), minimal/minimum imperfect (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"d538743a8550985796d32f5c74ae5c18bfcfb0656013aedfde61e0fe8b4f931a","roadmap":"StrongPerfectGraphTheorem","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: StrongPerfectGraphTheorem

This file documents the status of the StrongPerfectGraphTheorem roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has begun at its foundation. Berge graphs are defined, characterised by their holes and shown closed under the operations the proof needs, which covers most of §1.2. The rest of Layer 1 (induced paths, perfect graphs being Berge, minimal and minimum imperfect graphs) is open. The record shows no work yet on Layers 2 to 10, so neither headline theorem has been started.

### Named results

- **The hole characterisation of Berge graphs** — a graph is Berge exactly when every hole of it and of its complement has even length. This is the form in which Berge-ness is used throughout the decomposition argument ([`SimpleGraph.isBerge_iff_forall_isCycle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.isBerge_iff_forall_isCycle)).
- **Induced cycle graphs are holes** — for `n ≥ 3`, an induced copy of the `n`-cycle is the same as an induced cycle of length `n`, which links the roadmap's definition (by forbidden induced cycle graphs) to arguments about walks ([`SimpleGraph.cycleGraph_isIndContained_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Walk/Chord.html#SimpleGraph.cycleGraph_isIndContained_iff)).
- **Berge is a finitary property** — a graph is Berge exactly when all its finite induced subgraphs are. This is why the strong perfect graph theorem can be stated without finiteness ([`SimpleGraph.isBerge_iff_forall_finite_induce`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.isBerge_iff_forall_finite_induce)).

### Notable definitions and infrastructure

- **Berge graphs** ([`SimpleGraph.IsBerge`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.IsBerge)) have the closure properties every later layer relies on. They are stable under [complement](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.IsBerge.compl), [induced containment](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.IsBerge.of_isIndContained) and isomorphism. In a Berge graph, [every induced cycle of length at least four is even](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.IsBerge.even_length_of_isCycle), and [odd cycles on at least five vertices are not Berge](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.not_isBerge_cycleGraph).

### Roadmap coverage

Layer 1 is partial. In §1.1, only the bullet on cycles is done: induced cycle graphs correspond to induced cycles. The `IsInducedPath` API is not in the record. That includes restriction and transport, existence of induced paths, extension, and the closing-up lemmas. §1.2 is done except for the parity lemma for paths and the fact that bipartite graphs are Berge. §1.3 (perfect graphs are Berge) and §1.4 (minimal and minimum imperfect graphs) have not landed. Layers 2 through 10 are untouched. They cover the basic classes and star cutsets, the three decompositions, the Roussel–Rubio lemma, the twelve exclusion steps, and the final assembly. All of them depend on Layer 1.

## The frontier

- **Induced paths and the closing-up lemma (§1.1)** — define induced paths and their interiors, and prove that two induced paths with the right disjointness close up into a hole. Every "this gives an odd hole" argument in Layers 3 to 10 runs through this API.
- **Path parity and bipartite graphs (§1.2)** — the two remaining §1.2 items: in a Berge graph, two paths that close up have lengths of the same parity, and every bipartite graph is Berge. Both rest on the §1.1 closing-up lemma.
- **Perfect graphs are Berge (§1.3)** — combine the chromatic number of odd cycles with the perfect graph theorem from PerfectAndChordalGraphs. This depends on that roadmap's §2.1 and §4.2 being available.
- **Minimal and minimum imperfect graphs (§1.4)** — the definitions and basic facts that every theorem of Layer 3 assumes, including stability under complement and the existence of a minimum imperfect graph whenever some Berge graph is imperfect.
- **Perfection of the basic classes (Layer 2)** — bipartite graphs, line graphs of bipartite graphs (via König's edge-colouring theorem from GraphConnectivityAndFlows), double split graphs and their complements, together with the star cutset lemma.
