<!--tauceti-status:v1 {"roadmap":"GraphsOfSpaces","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.5: π₁(𝔸, T) as a presented group from presentations of the vertex groups and generators of the edge groups","state":"partial"},{"id":"Layer 2","remaining":"§§2.3–2.6: closed embeddings and separation, compactness, connectivity and local properties, standard neighbourhoods, homotopy invariance","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6b7cb55e501a9299c376ea84b282f7625f191f86b276afcac14ff370c8ebe70e","roadmap":"GraphsOfSpaces","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: GraphsOfSpaces

This file documents the status of the GraphsOfSpaces roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is complete apart from presentations: pre-graphs of groups with arbitrary edge homomorphisms, their fundamental group π₁(𝔸, T), and the one-edge and degenerate cases. Layer 2 has its definitions and total space but not the point-set, connectivity or homotopy-invariance results. The van Kampen theorem, the classifying realization, injectivity and asphericity, and the applications (Layers 3–6) have not begun.

### Named results

- **Amalgams without injectivity**: for arbitrary f : C → A and g : C → B, the fundamental group of the segment is the amalgamated product of A and B over C ([`π₁Tree.equivPushoutI`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/Pre/OneEdge.html#TauCeti.PreGraphOfGroups.π₁Tree.equivPushoutI)). This is the algebraic form of gluing along a non-π₁-injective subspace, as in two solid tori glued to S³.
- **Mapping-torus groups as semidirect products**: for an automorphism ψ of G, the loop with edge maps id and ψ has fundamental group G ⋊ ℤ, the generator acting by ψ ([`π₁Tree.equivSemidirectProduct`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/Pre/OneEdge.html#TauCeti.PreGraphOfGroups.π₁Tree.equivSemidirectProduct)).
- **HNN extensions from loops**: for injective f, g : C → G, the loop's fundamental group with empty tree is the HNN extension of G along f and g ([`π₁Tree.equivHNNExtension`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/Pre/OneEdge.html#TauCeti.PreGraphOfGroups.π₁Tree.equivHNNExtension)). In the non-injective case the group stays a generalized HNN presentation, as the roadmap intends.
- **The double mapping cylinder as a pushout**: the total space over a segment is the pushout of one attaching map against the free end of the other's mapping cylinder ([`segmentIsPushout`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GraphOfSpaces/Segment.html#TauCeti.GraphOfSpaces.segmentIsPushout)).

### Notable definitions and infrastructure

- **Pre-graphs of groups and π₁(𝔸, T)**: [`PreGraphOfGroups`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/Pre/Basic.html#TauCeti.PreGraphOfGroups) and [`π₁Tree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/Pre/Presentation.html#TauCeti.PreGraphOfGroups.π₁Tree) are the target groups of the van Kampen theorem. The [comparison](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/Pre/Presentation.html#TauCeti.PreGraphOfGroups.π₁Tree.equivOfGraphOfGroups) with Tau Ceti's injective presentation lets results about graphs of groups transfer.
- **Twisted isomorphisms**: a twisted isomorphism of pre-graphs of groups induces an [isomorphism of fundamental groups](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/Pre/Presentation.html#TauCeti.PreGraphOfGroups.π₁Tree.twistedMapEquiv) at any spanning tree. This is the tool §3.1 needs to compare two basings of one graph of spaces.
- **Graphs of spaces and their total spaces**: [`GraphOfSpaces`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GraphOfSpaces/Basic.html#TauCeti.GraphOfSpaces) and [`TotalSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GraphOfSpaces/TotalSpace.html#TauCeti.GraphOfSpaces.TotalSpace) come with an exact description of which points are identified and a [universal property](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GraphOfSpaces/TotalSpace.html#TauCeti.GraphOfSpaces.TotalSpace.lift). They also have the [continuity criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/GraphOfSpaces/TotalSpace.html#TauCeti.GraphOfSpaces.TotalSpace.continuous_prod_iff) that homotopies on the total space will need.

### Roadmap coverage

**Layer 1 is partial.** §§1.1–1.4 are done: morphisms and twisted morphisms, the comparison with `GraphOfGroups` in both directions, the universal property and functoriality of π₁(𝔸, T), the one-vertex, free and free-product cases, and the one-edge comparisons. §1.5 is missing: nothing in the tree compares π₁(𝔸, T) with a `PresentedGroup` built from presentations of the vertex groups. **Layer 2 is partial.** §2.1 and §2.2 are done, including functoriality of the total space and the segment pushout. §§2.3–2.6 have not begun: closed embeddings and separation, compact subsets over finite subgraphs, path connectedness and local properties, the standard neighbourhoods, and homotopy invariance. **Layers 3, 4, 5 and 6 are untouched.** The index has no basings, no van Kampen isomorphism for graphs of spaces, no classifying realization, no π₁-injectivity or asphericity of total spaces, and no bicollared splittings, gluings or mapping-torus fundamental groups.

## The frontier

- **Point-set topology and connectivity of the total space (§§2.3–2.4)**: closed vertex inclusions, open cylinder interiors, T₁ and Hausdorff total spaces, compact sets over finite subgraphs, and path connectedness and local properties. The identification lemmas already in place are the natural starting point.
- **Standard neighbourhoods (§2.5)**: the open cover by thickened vertex spaces and open cylinders, with its deformation retractions. Both the van Kampen theorem and the Mayer–Vietoris argument for asphericity depend on it.
- **Basings and the induced pre-graph of groups (§§3.1–3.2)**: basings, the edge homomorphisms they induce, crossing paths, and the van Kampen homomorphism as a lift out of π₁(𝔸, T). The algebraic side, including twisted isomorphisms, is ready.
- **The van Kampen theorem (§3.3)**: the isomorphism between π₁(𝔸, T) of the based pre-graph of groups and the fundamental group of the total space. It needs §2.5 and §3.2 first.
- **Presentations (§1.5)**: π₁(𝔸, T) as a presented group built from presentations of the pieces and generators of the edge groups. This is the remaining Layer 1 target, and §6.4 depends on it.
