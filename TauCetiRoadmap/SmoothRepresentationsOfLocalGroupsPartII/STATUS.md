<!--tauceti-status:v1 {"roadmap":"SmoothRepresentationsOfLocalGroupsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer SRU.0","remaining":"Hilbert sums, positive-type API, GNS uniqueness and domination, the unitary dual, pure-iff-irreducible, smooth vectors","state":"partial"},{"id":"Layer SRU.1","remaining":"weak containment, integrated form, weak-* compactness, Raikov, Fell topology, corrected Gan-Savin closure and isolated summands","state":"partial"},{"id":"Layer SRU.2","state":"untouched"},{"id":"Layer SRU.3","state":"untouched"},{"id":"Layer SRU.4","state":"untouched"},{"id":"Layer SRU.5","state":"untouched"},{"id":"Layer SRU.6","state":"untouched"},{"id":"Layer SRU.7","state":"untouched"}],"readme_sha":"79ea7f97c01e096e432e00eaf3a49a7f7769fe3d7959c606a2bc3af596da4880","roadmap":"SmoothRepresentationsOfLocalGroupsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SmoothRepresentationsOfLocalGroupsPartII

This file documents the status of the SmoothRepresentationsOfLocalGroupsPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun only in the two analytic layers. SRU.0 has its central existence theorem: the GNS realisation of continuous functions of positive type as coefficients of strongly continuous unitary representations. It also has the notion of topological irreducibility. SRU.1 has Milman's converse to Krein–Milman. Weak containment, the unitary dual, the Fell topology and all of SRU.2–SRU.7 (smooth unitary structures, limits, isolation, the spherical dual) have not begun.

### Named results

- **The GNS characterization of continuous positive-definite functions** — on a group with separately continuous multiplication, φ is continuous and of positive type exactly when φ(g) = ⟪ξ, π(g)ξ⟫ for some strongly continuous unitary representation π on a Hilbert space. This is the existence half of SRU.0.5; uniqueness up to unitary equivalence is not yet proved. ([`continuous_and_posSemidef_inv_mul_iff_exists_isUnitary`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/PositiveDefinite.html#TauCeti.continuous_and_posSemidef_inv_mul_iff_exists_isUnitary))
- **Strong continuity of the GNS representation** — the GNS representation of a positive-definite function is strongly continuous exactly when the function is continuous. ([`continuous_gnsRepresentation_apply_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/PositiveDefinite.html#Matrix.PosSemidef.continuous_gnsRepresentation_apply_iff))
- **Automatic continuity of positive-definite functions** — a positive-definite function that is continuous at the identity is continuous everywhere, because it is a coefficient of continuously varying GNS vectors. ([`continuous_of_continuousAt_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/PositiveDefinite.html#Matrix.PosSemidef.continuous_of_continuousAt_one))
- **Milman's converse to the Krein–Milman theorem** — in a Hausdorff locally convex real space, if the closed convex hull of F is compact, every extreme point of it lies in the closure of F. This is SRU.1.2 as stated. ([`extremePoints_closure_convexHull_subset_closure`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KreinMilman.html#TauCeti.extremePoints_closure_convexHull_subset_closure))
- **Topological versus algebraic irreducibility** — on a Hausdorff finite-dimensional space over a complete nontrivially normed field, the two notions agree. In general, algebraic irreducibility implies topological irreducibility. ([`isTopologicallyIrreducible_iff_isIrreducible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Irreducible.html#ContRepresentation.isTopologicallyIrreducible_iff_isIrreducible))

### Notable definitions and infrastructure

- **Topological irreducibility** ([`ContRepresentation.IsTopologicallyIrreducible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Irreducible.html#ContRepresentation.IsTopologicallyIrreducible)) is the BHV notion: a nonzero carrier with no closed invariant subspaces other than 0 and the whole space. The [dense-span criterion](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Irreducible.html#ContRepresentation.isTopologicallyIrreducible_iff_dense_span) says every nonzero vector is cyclic. That is the fact the unitary dual (SRU.0.6) needs to make the class of a representation independent of the chosen unit vector.
- **Compact convex hulls of finite unions** ([`Finset.isCompact_convexHull_biUnion`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Topology.html#Finset.isCompact_convexHull_biUnion)) is the simplex-times-product compactness step in the proof of Milman's converse. It is reusable wherever closed convex hulls of coefficient sets must be shown compact.

### Roadmap coverage

SRU.0 is partial. Topological irreducibility (part of 0.1) and the existence and continuity half of the GNS construction (0.5) are in place, and the GNS characterization covers the positive-type property of coefficients that 0.4 asks for. Not yet established here: the named predicates for strongly continuous representations and unitary equivalence from 0.1, Hilbert direct sums (0.2), the basic API for functions of positive type (0.3), GNS uniqueness and domination, the unitary dual (0.6), the pure-iff-irreducible theorem (0.7), and smooth vectors and K-type projectors (0.8). SRU.1 is partial: only Milman's converse (1.2) has landed, and weak containment, Raikov's theorem, the Fell topology and the corrected Gan–Savin results are absent. Layers SRU.2 to SRU.7 are untouched.

## The frontier

- **Pure functions of positive type are irreducible (SRU.0.7)** — prove that φ ∈ P₁(G) is extreme exactly when its GNS representation is topologically irreducible. The definition and the continuous GNS representation are ready. The reverse direction still needs the domination argument of BHV Proposition C.5.1, which uses the polar decomposition from OperatorTheory/PolarDecomposition Part B, and Schur's lemma for topologically irreducible unitary representations from NoncompactQuantumSymmetry M0.
- **GNS uniqueness and the unitary dual (SRU.0.5–0.6)** — prove that a cyclic triple with coefficient φ is unitarily equivalent to the GNS triple, then form Ĝ as a quotient of the irreducible part of P₁(G). The cyclicity input already exists in the dense-span criterion.
- **Hilbert direct sums and positive-type API (SRU.0.2–0.4)** — the sum of a family of strongly continuous unitary representations, and the explicit coefficient bounds |φ(g)| ≤ φ(e) and the uniform-continuity estimate. Weak containment is built from these.
- **Weak containment (SRU.1.1)** — the definition with its family form, transitivity, and BHV Lemma F.1.3. Together with Milman's converse, this opens the Gan–Savin closure theorem (SRU.1.9).
- **The spherical parameter calculations (SRU.5)** — the README lets these start from the smooth-representation interfaces without waiting for isolation. Nothing has begun there.
