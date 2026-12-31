<!--tauceti-status:v1 {"roadmap":"ScatteringDiagrams","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"pullback and stratifications of semilinear families (§1.3); Stokes for general simplices and prisms (§1.4); §1.5 beyond the integral-affine groupoid","state":"partial"},{"id":"Layer 2","remaining":"groupoid-coefficient diagrams and represented path products (§2.1); presentations modulo equivalence as KS classes and degree splitting (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"relativeAbelianCompletion (§3.3); bundled Scat and its truncation and completedMap compatibility (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"coeffMap and ray reindexing (§4.1); principal realization D_n and cylinder diagrams (§4.2); quantum Scat; §0.8 graph correspondences","state":"partial"},{"id":"Layer 5","remaining":"products and naturality of shifted modules (§5.1); decorated broken lines and theta transport (§§5.2–5.6)","state":"partial"},{"id":"Layer 6","remaining":"descent (§6.2), theta covariance (§6.1) and the focus-focus theta functions via broken lines (§6.3)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b1e101e70aa08ea0288d3bc51fbfd3b9a3e5947c3a969fc14984d8a2b6aa9145","roadmap":"ScatteringDiagrams","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: ScatteringDiagrams

This file documents the status of the ScatteringDiagrams roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done, and Layer 3 now has its existence theorem: outgoing completions of full-hyperplane inputs exist and are unique. What Layer 3 still lacks is the relative abelian completion and the bundled *Scat*. Layers 1, 2 and 4–6 are partial. Layer 5 has shifted coefficient modules with their group action but no broken lines. Layer 7 (positivity) has not begun.

### Named results

- **The PBW symmetrization theorem**: over a commutative ℚ-algebra, symmetrization from the symmetric algebra of any Lie algebra to its enveloping algebra is a filtered coalgebra isomorphism, with no freeness or flatness assumed ([`exists_pbwSymmetrizationEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Symmetrization/Equiv.html#TauCeti.UniversalEnvelopingAlgebra.exists_pbwSymmetrizationEquiv)).
- **The Kontsevich–Soibelman reconstruction equivalence**: consistent completed diagrams modulo equivalence are exactly the completed BCH group, by transport from the positive to the negative chamber. The equivalence is compatible with truncation and natural under coefficient change ([`reconstructionEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/KS/Reconstruction/Equiv.html#TauCeti.PositiveDegrees.reconstructionEquiv)).
- **Existence of outgoing completions**: a directed diagram whose walls are full affine hyperplanes extends to a consistent diagram by adjoining countably many outgoing walls ([`exists_outgoingCompletion`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/DirectedDiagram/Completion.html#TauCeti.DirectedDiagram.exists_outgoingCompletion)). Together with [uniqueness](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/DirectedDiagram/Uniqueness.html#TauCeti.DirectedDiagram.outgoingCompletion_unique), this is the affine, order-finite form of the KS and GHKK theorem.
- **The ray-series formula**: for a series `f` with constant term one, `exp(log f(z^n) ∂_c)` multiplies a coefficient of degree `p` by `f(z^n)^{c(ρ p)}`, with integer powers in units for integral normals ([`completedAction_rayElement_logOf_toCompletion`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/TropicalVertex/RaySeries.html#TauCeti.TropicalVertex.completedAction_rayElement_logOf_toCompletion)).
- **Joint-loop generation**: suppose each wall's coorienting functional has the wall's direction as its kernel. Then the crossing word of an admissible loop in a convex open set lies in the normal closure of the words of small meridians around joints, so consistency can be tested on meridians alone ([`crossingWord_mem_normalClosure_jointMeridianWords`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/Path/Crossing/JointMeridian.html#Quiver.Path.crossingWord_mem_normalClosure_jointMeridianWords)).

### Notable definitions and infrastructure

- **The completed BCH group** ([`completedBCHGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/CompletedBCHGroup.html#TauCeti.PositiveDegrees.completedBCHGroup)) supplies every wall label. It is [the group of completed group-like units](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/Completed/BCH.html#TauCeti.UniversalEnvelopingAlgebra.completedBCHGroupLikeEquiv) of the completed enveloping algebra.
- **The polyhedral coboundary** ([`coboundary`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/PolyhedralCochain/Coboundary.html#TauCeti.PolyhedralCochain.coboundary)) satisfies `d∘d = 0`, and the sweep makes the complex exact in positive codimension. This is how the closed obstruction becomes correction walls in the completion argument.
- **The action on shifted coefficients** ([`shiftedCoefficientsAction`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/Shifted/Action.html#TauCeti.PositiveDegrees.shiftedCoefficientsAction)) lets the completed BCH group act on the completed module supported on `p + P`. Wall elements fix coefficients of zero geometric direction. Broken lines will carry their coefficients in these modules.

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial. §§1.1–1.2 are done. §1.3 lacks pullback and compatible stratifications of semilinear families. §1.4's Stokes formula covers only segments against top-dimensional potentials and small triangles at joints and facets. §1.5 has only the integral-affine groupoid.
- **Layer 2** is partial. §§2.2–2.3 are done. §2.1 lacks groupoid-coefficient diagrams and represented path products. §2.4 lacks the identification of presentations modulo equivalence with KS classes, and the splitting into homogeneous degrees.
- **Layer 3** is partial. §§3.1–3.2 look complete, and §3.3 has existence, chamber trivializations and the central step. *relativeAbelianCompletion* was not found in the index. §3.4 has uniqueness but no bundled *Scat*.
- **Layer 4** is partial. §4.1 has functorial pairings and the ray-series formula, but no *coeffMap* and no reindexing of supported rays. §4.2 has skew lattice data, the skew Lie algebra and wall-level cylinder lifting, but no `D_n` and no diagram-level projection comparison. §4.3 lacks only the quantum *Scat*, and §4.4 lacks the §0.8 graph correspondences.
- **Layer 5** is partial. §5.1 has the group action on shifted modules, wall annihilation and the zero-direction component statements. It lacks products, naturality under coordinate changes and the realization as §0.8 graded modules. §§5.2–5.6 have not started.
- **Layer 6** is partial: it has the focus-focus product formula and transport along global coordinate changes, but no descent or theta covariance. **Layer 7** is untouched.

## The frontier

- **The bundled Scat (§3.4)**: existence and uniqueness are both in place, so what remains is to package an outgoing completion up to equivalence. Its order-`k` classes and its compatibility with *completedMap* and coordinate changes are also still to do. The quantum *Scat* of §4.3 waits on it.
- **The relative abelian completion (§3.3)**: extend a fixed consistent diagram by outgoing walls in an abelian ideal, by running the same induction on the defect's components.
- **The rest of §4.1**: coefficient maps along ring maps and monoid characters, and the reindexing of supported rays under pairings.
- **Products and naturality of shifted modules (§5.1)**: these are what decorated broken lines (§5.2) need next.
- **The principal realization (§4.2)**: the action `D_n` and the principal grading dictionary, and then cylinder diagrams with their path products and consistency for the projection comparison.
