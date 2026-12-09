<!--tauceti-status:v1 {"roadmap":"Foams","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"prefoams with boundary and their category (0.2–0.3), labelled and decorated prefoams (0.5–0.7), nilvalent composition (0.4)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"everything on foams; algebraically, the general circle dual basis (2.11) and the crossing-free comparison for planarity (2.4)","state":"partial"},{"id":"Layer 3","remaining":"local enrichment (3.1), the linear and graded coefficient instances (3.2), higher formal shifts (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1f8c3401727dc432cec86309db2b3553193504d3eca97c640192ae89482bcf7e","roadmap":"Foams","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: Foams

This file documents the status of the Foams roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra under the foam theory is largely in place: Section 0.8 is done, and the content of all three Suggested.lean acceptance tests is proved. The combinatorial side has closed webs, labelled webs, web expressions and a planarity test. No prefoam with boundary exists yet, and so there is no evaluation, foam state space or foam 2-category. Layer 1 and Layers 4–7 are untouched.

### Named results

- **Frobenius reconstruction** — a perfect trace on a finite projective commutative algebra determines exactly one Frobenius coalgebra with that counit ([`existsUnique_frobeniusCoalgebra`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Algebra/Algebra/Frobenius/Coalgebra.html#TauCeti.existsUnique_frobeniusCoalgebra)). This is the Section 0.8 acceptance test, with projectivity in place of freeness.
- **The Khovanov comparison** — on the dual numbers, the coproduct reconstructed from the trace is the chosen Khovanov coproduct ([`Khovanov.frobeniusCoalgebra_sndHom`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Khovanov/Frobenius.html#TauCeti.Khovanov.frobeniusCoalgebra_sndHom)). This is the input KH1 needs.
- **The rectangular Schur basis of the circle algebra** — over Λ_N and any commutative base ring, the dual Jacobi–Trudi classes of the diagrams in the a × (N−a) rectangle form a basis of A_(a,N), with degrees twice their sizes and binomial(N,a) members ([`CircleAlgebra.schurBasis`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/Basis.html#TauCeti.CircleAlgebra.schurBasis)). This is the Section 2.11 acceptance statement in substance.
- **Homogeneous bases of idempotent images** — for a degree-zero idempotent on a finite sum of shifted copies of a positively weighted polynomial ring over a PID, the image has a finite homogeneous basis ([`exists_weightedHomogeneous_basis_range_idempotent`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/IdempotentBasis.html#TauCeti.exists_weightedHomogeneous_basis_range_idempotent)). Since Λ_N is such a ring, this is the Section 2.8 lemma.
- **The small-face lemma** — every compatibly planar web with labels in {1,2} and at least one vertex has a genuine digon or square face, with distinct vertices and edges ([`LabeledClosedWeb.exists_simple_face_of_one_or_two`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/ClosedWeb/SmallFaces.html#TauCeti.LabeledClosedWeb.exists_simple_face_of_one_or_two)). It is the first step towards planar reduction.

### Notable definitions and infrastructure

- **Compatible planarity** ([`ClosedWeb.IsCompatiblyPlanar`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/ClosedWeb/Planar.html#TauCeti.ClosedWeb.IsCompatiblyPlanar)) tests the web's own rotation system, not the abstract graph: every component must have V − E + F = 2. The twisted theta web fails although its graph is planar. It is invariant under isomorphism, reversal, mirroring and disjoint union, as the planar restricted category of Section 2.4 requires.
- **The universal construction** ([`UniversalConstruction.State`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/UniversalConstruction/Basic.html#TauCeti.UniversalConstruction.State)) defines state spaces as fillings modulo the outgoing-test radical, for any linear monoidal category with an evaluation. Under finite identity resolutions, the state functor is strong monoidal and morphisms out of a resolved object are exactly linear maps of states ([`CyclicTrace.reconstructionEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/UniversalConstruction/Reconstruction.html#TauCeti.CyclicTrace.reconstructionEquiv)).
- **Graded coefficient modules** ([`GradedModuleCat.instSymmetricCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/Monoidal.html#TauCeti.GradedModuleCat.instSymmetricCategory)) form a symmetric monoidal category under the tensor product over a graded ring, with the unsigned swap. It is the enriching category Layer 3 asks for.

### Roadmap coverage

**Layer 0** is partial. Sections 0.1 and 0.8 are done, and 0.10 is largely in place: the graded tensor product, strong monoidal extension of scalars, shift comparisons, and the formal-shift closure with its extension property. Much of 0.9 is in place: typed web expressions, closures, a presented diagram category and their finite webs. Sections 0.5 and 0.7 are done for webs (labelling data, labelled webs, the gl(N) data, zero-erasure) but not for prefoams. Section 0.4 has its records and isomorphisms but no composition or presentation. Sections 0.2, 0.3 and 0.6 have not begun. **Layer 1** is untouched. **Layer 2** is partial, only in its foam-independent parts: the abstract machinery of 2.1 and 2.10, the planarity test of 2.4, the lemma of 2.8 and the algebraic half of 2.11. **Layer 3** is partial: 3.1's semistrict monoidal structure is defined with a braid-exponent model, but enrichment, 3.2 and 3.3 have not begun. **Layers 4–7** are untouched.

## The frontier

- **Prefoams with boundary (0.2–0.3)** — facets, seams and singular vertices over a web boundary, then gluing and the category PreFoam. Labelled and decorated prefoams and every evaluation wait on this.
- **The circle Frobenius structure (2.11)** — prove that the ε_σ-dual of s_λ is the signed difference-Schur class of the complementary diagram. The difference-Schur classes are defined, but the duality is proved only for one-labelled circles and for N = 2. The identification with foam circle states waits on Layer 1.
- **Planar reduction (2.4, 2.7)** — prove compatible planarity equivalent to a crossing-free web presentation, and closed under zero-erasure.
- **Enrichment and shifts in Layer 3** — hom-objects in a symmetric monoidal V, the GrMod_𝕜 instance and higher formal shifts. The coefficient category from 0.10 is now available.
- **Robert–Wagner evaluation (1.1)** — evaluation by colourings and its polynomiality. It needs decorated closed prefoams.
