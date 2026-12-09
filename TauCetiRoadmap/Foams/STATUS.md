<!--tauceti-status:v1 {"roadmap":"Foams","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"prefoam isomorphisms and disjoint union (0.2), gluing and PreFoam (0.3), labelled and decorated prefoams (0.5–0.7), nilvalent composition (0.4)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"everything on foams; algebraically, the general circle dual basis (2.11) and the crossing-free comparison for planarity (2.4)","state":"partial"},{"id":"Layer 3","remaining":"local enrichment (3.1), the linear and graded coefficient instances (3.2), higher formal shifts (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1f8c3401727dc432cec86309db2b3553193504d3eca97c640192ae89482bcf7e","roadmap":"Foams","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: Foams

This file documents the status of the Foams roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra under the foam theory is largely in place. Section 0.8 is done, and the content of all three Suggested.lean acceptance tests is proved. The combinatorial side has webs, labels, web expressions, a planarity test and now the record of a prefoam with boundary, but prefoams cannot yet be glued. So there is no evaluation, foam state space or foam 2-category. Layer 1 and Layers 4–7 are untouched.

### Named results

- **Frobenius reconstruction** — a perfect trace on a finite projective commutative algebra determines exactly one Frobenius coalgebra with that counit ([`existsUnique_frobeniusCoalgebra`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Algebra/Algebra/Frobenius/Coalgebra.html#TauCeti.existsUnique_frobeniusCoalgebra)). This is the Section 0.8 acceptance test, with projectivity for freeness.
- **The Khovanov comparison** — on the dual numbers, the coproduct reconstructed from the trace is the chosen Khovanov coproduct ([`Khovanov.frobeniusCoalgebra_sndHom`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Khovanov/Frobenius.html#TauCeti.Khovanov.frobeniusCoalgebra_sndHom)). This is the input KH1 needs.
- **The rectangular Schur basis of the circle algebra** — over Λ_N and any commutative base ring, the dual Jacobi–Trudi classes of the diagrams in the a × (N−a) rectangle form a basis of A_(a,N), with degrees twice their sizes and binomial(N,a) members ([`CircleAlgebra.schurBasis`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/Basis.html#TauCeti.CircleAlgebra.schurBasis)). This is the Section 2.11 acceptance statement in substance.
- **Homogeneous bases of idempotent images** — for a degree-zero idempotent on a finite sum of shifted copies of a positively weighted polynomial ring over a PID, the image has a finite homogeneous basis ([`exists_weightedHomogeneous_basis_range_idempotent`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/IdempotentBasis.html#TauCeti.exists_weightedHomogeneous_basis_range_idempotent)). Since Λ_N is such a ring, this is the Section 2.8 lemma.
- **The small-face lemma** — every compatibly planar web with labels in {1,2} and at least one vertex has a genuine digon or square face ([`LabeledClosedWeb.exists_simple_face_of_one_or_two`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/ClosedWeb/SmallFaces.html#TauCeti.LabeledClosedWeb.exists_simple_face_of_one_or_two)). It is the first step towards planar reduction.

### Notable definitions and infrastructure

- **Prefoams with boundary** ([`FoamWithBoundary`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/FoamWithBoundary/Basic.html#TauCeti.FoamWithBoundary)) record facets with genus and boundary words and seams with three sheets, over a fixed boundary web. Every interior vertex has a tetrahedral link, modelled on the [cone on the tetrahedral web](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/FoamWithBoundary/Basic.html#TauCeti.FoamWithBoundary.cone). Closed prefoams, and so every future evaluation, start here.
- **Compatible planarity** ([`ClosedWeb.IsCompatiblyPlanar`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/ClosedWeb/Planar.html#TauCeti.ClosedWeb.IsCompatiblyPlanar)) tests the web's own rotation system, not the abstract graph: every component must have V − E + F = 2. The twisted theta web fails although its graph is planar.
- **The universal construction** ([`UniversalConstruction.State`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/UniversalConstruction/Basic.html#TauCeti.UniversalConstruction.State)) defines state spaces as fillings modulo the outgoing-test radical, for any linear monoidal category with an evaluation. Under finite identity resolutions the state functor is strong monoidal, and morphisms out of a resolved object are exactly linear maps of states ([`CyclicTrace.reconstructionEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/UniversalConstruction/Reconstruction.html#TauCeti.CyclicTrace.reconstructionEquiv)).

### Roadmap coverage

**Layer 0** is partial. Sections 0.1 and 0.8 are done. Section 0.10 is largely in place, and much of 0.9. Sections 0.5 and 0.7 are done for webs but not for prefoams. Section 0.4 has records and isomorphisms but no composition or presentation. Section 0.2 now has its record, closed prefoams, vertex links and the disk, sphere, annulus and theta examples with their Euler characteristics. It lacks prefoam isomorphisms, disjoint union, boundary restriction and the Robert–Wagner local-link comparison. Sections 0.3 and 0.6 have not begun. **Layer 1** is untouched. **Layer 2** is partial, only in its foam-independent parts: the abstract machinery of 2.1 and 2.10, the planarity test of 2.4, the lemma of 2.8 and the algebraic half of 2.11. **Layer 3** is partial. Section 3.1's semistrict monoidal structure is defined, with structure-preserving maps and 2-cell duals, but enrichment has not begun, and neither have 3.2 and 3.3. **Layers 4–7** are untouched.

## The frontier

- **Finish prefoams with boundary (0.2)** — prefoam isomorphisms, disjoint union, boundary restriction, and the comparison of the tetrahedral links with the Robert–Wagner local models.
- **Gluing and the category PreFoam (0.3)** — cylinders, gluing along whole boundary webs with genus tracked by Euler characteristic, and the symmetric monoidal category on isomorphism classes. Labelled and decorated prefoams, and with them Robert–Wagner evaluation (1.1), wait on this.
- **The circle Frobenius structure (2.11)** — prove that the ε_σ-dual of s_λ is the signed difference-Schur class of the complementary diagram. The duality is proved only for one-labelled circles and for N = 2, and the identification with foam circle states waits on Layer 1.
- **Planar reduction (2.4, 2.7)** — prove compatible planarity equivalent to a crossing-free web presentation, and closed under zero-erasure.
- **Enrichment and shifts in Layer 3** — hom-objects in a symmetric monoidal V, the GrMod_𝕜 instance and higher formal shifts. The coefficient category from 0.10 is available.
