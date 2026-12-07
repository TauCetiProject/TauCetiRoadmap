<!--tauceti-status:v1 {"roadmap":"CocliquesColouringsAndTheta","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"equality in Wilf's bound: a connected graph has chi = 1 + theta_1 exactly when complete or an odd cycle (2.1)","state":"partial"},{"id":"Layer 3","remaining":"contraction, deletion-contraction, standard chromatic polynomials and coefficient signs","state":"untouched"},{"id":"Layer 4","remaining":"cores of vertex-transitive graphs, the no-homomorphism lemma (4.2) and endomorphism monoids (4.3)","state":"partial"},{"id":"Layer 5","remaining":"rational attainment (5.2), n/alpha at most chi_f at most chi and the vertex-transitive value (5.3), the Kneser characterisation (5.4)","state":"partial"},{"id":"Layer 6","remaining":"theta values of edge-transitive and strongly regular graphs, Haemers' rank bound, vector colourings","state":"untouched"},{"id":"Layer 7","remaining":"least eigenvalue and uniqueness of maximum cocliques (7.1), the core property (7.2), chi_f and theta values (7.3)","state":"partial"}],"readme_sha":"9c8e11658bcf8bd544248809d06c8c670ddc5f31eadf006707b2aaadbae95dfc","roadmap":"CocliquesColouringsAndTheta","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: CocliquesColouringsAndTheta

This file documents the status of the CocliquesColouringsAndTheta roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The weighted coclique bounds and the clique–coclique bound (Layer 1) are done. Homomorphisms and cores, fractional colourings and Kneser graphs have their foundations, and the Graham–Pollak half of Layer 2 is in place. The chromatic polynomial (Layer 3) and theta values, Haemers' bound and vector colourings (Layer 6) have not begun.

### Named results

- **The weighted inertia bound** — the independence number of a graph is at most the number of nonnegative, and at most the number of nonpositive, eigenvalues of any of its weighted adjacency matrices; this is Brouwer–Haemers Theorem 3.5.4 ([`IsWeightedAdjMatrix.indepNum_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Weighted.html#SimpleGraph.IsWeightedAdjMatrix.indepNum_le)).
- **The Graham–Pollak inequality** — a partition of the edges of any graph into complete bipartite graphs has at least as many parts as the graph has positive eigenvalues, and at least as many as it has negative ones ([`IsBicliquePartition.card_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BicliquePartition.html#SimpleGraph.IsBicliquePartition.card_le)).
- **The clique–coclique bound** — a finite vertex-transitive graph has αω ≤ n ([`indepNum_mul_cliqueNum_le_of_isPretransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Clique/CliqueCoclique.html#SimpleGraph.indepNum_mul_cliqueNum_le_of_isPretransitive)).
- **Homomorphic equivalence through cores** — two graphs map homomorphically to each other exactly when their core retracts are isomorphic (Godsil–Royle Lemmas 6.2.2–6.2.3), resting on the existence of a core retract for every finite graph ([`nonempty_hom_and_hom_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Core.html#SimpleGraph.nonempty_hom_and_hom_iff)).
- **Erdős–Ko–Rado for Kneser graphs** — for 2k ≤ v the independence number of K(v, k) is C(v − 1, k − 1), attained by the star of a point ([`indepNum_kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/ErdosKoRado.html#TauCeti.indepNum_kneserGraph)).

### Notable definitions and infrastructure

- **Weighted adjacency matrices** ([`IsWeightedAdjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Weighted.html#SimpleGraph.IsWeightedAdjMatrix)) form a real subspace closed under the operations the bounds need. Coclique bounds can then be stated for any matrix supported on the edges, not only the adjacency matrix.
- **The fractional chromatic number** ([`fractionalChromaticNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional.html#SimpleGraph.fractionalChromaticNumber)) is the infimum over fractional colourings. It already has the singleton upper bound, invariance under isomorphism and [monotonicity under homomorphisms](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional.html#SimpleGraph.fractionalChromaticNumber_mono_of_hom). A bridge to fractional covers points it towards the attainment and duality consumed from AsymptoticSpectra.
- **Cores and core retracts** ([`IsCore`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Core.html#SimpleGraph.IsCore), [`IsCoreRetract`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Core.html#SimpleGraph.IsCoreRetract)) are the objects that the core property of Kneser graphs (7.2) and the vertex-transitive results of 4.2 are stated about.

### Roadmap coverage

Layer 1 is done: all three weighted bounds of 1.1 (inertia, positive semidefinite, ratio) and the clique–coclique bound of 1.2. The 1.2 bound carries a transitive-action hypothesis, and the facts here do not record a standalone counting lemma. Layer 2 is partial: biclique partitions and Graham–Pollak (2.2) are proved, while equality in Wilf's bound (2.1) is not. Layer 4 is partial: 4.1 is done apart from parts of its prose API (odd cycles as cores, cores of bipartite graphs, χ and ω of a core retract); 4.2 and endomorphism monoids (4.3) are untouched. Layer 5 is partial: the definitions and basic API of 5.1 are in place, and rational attainment (5.2), the bounds and vertex-transitive value (5.3) and the Kneser characterisation (5.4) are open. Layer 7 is partial: stars and Erdős–Ko–Rado from 7.1 are proved, but the least eigenvalue, the uniqueness of maximum cocliques, the core property (7.2) and the values of χ_f and ϑ (7.3) are not. Layers 3 and 6 are untouched.

## The frontier

- **Fractional chromatic number of vertex-transitive graphs** — prove n/α ≤ χ_f ≤ χ and χ_f = n/α in the vertex-transitive case (5.3). The covering argument needs the counting lemma of 1.2 in a reusable form.
- **Kneser values of χ_f and ϑ** — with Erdős–Ko–Rado in place, χ_f(K(v, k)) = v/k follows from 5.3. ϑ(K(v, k)) = C(v − 1, k − 1) needs the least eigenvalue of 7.1 (from the Kneser spectrum of GraphSpectra 2.6) and LovaszThetaFunction 4.3.
- **Equality in Wilf's bound** (2.1) — the remaining half of Layer 2. It consumes Wilf's bound and interlacing from SpectralGraphBounds, strict index monotonicity from GraphSpectra 3.4, and the χ = Δ + 1 classification from GraphColouring 2.2.
- **Kneser graphs are cores** (7.2) — the definitions of cores are ready. The proof also needs the uniqueness of maximum cocliques for 2k < v, consumed from AssociationSchemes 5.2.
- **The no-homomorphism lemma and cores of vertex-transitive graphs** (4.2) — these build on the new cores and the 1.2 counting lemma. The no-homomorphism lemma can reuse the existing preimage-of-cocliques lemma.
