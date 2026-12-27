<!--tauceti-status:v1 {"roadmap":"VertexOperatorAlgebrasAndTensorCategories","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"simple-VOA class (0.2), full 0.2a comparison, lattice VOA cocycle and vertex operators (0.3c), moonshine (0.3e)","state":"partial"},{"id":"Layer 1","remaining":"admissible and generalized modules, contragredients (1.3), intertwiner composition and vacuum equivalence, logarithmic intertwiners (1.6), P(z) completions (1.7)","state":"partial"},{"id":"Layer 2","remaining":"central conformal class, algebra equivalence A(V)≃A(W), Ω₀ zero-mode action (2.3), higher Zhu algebras A_n (2.4)","state":"partial"},{"id":"Layer 3","remaining":"degree grading on the mode Lie algebra, admissible induction (3.1) and the Zhu correspondence","state":"partial"},{"id":"Layer 4","remaining":"R_V = V/C₂(V) and Li filtration (4.0), C₂-cofinite finiteness (4.1), Zhu realizations (4.2), Hom and fusion finiteness (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"a7d210660d97e2530b6a5c79bd0cb974af725a5464c117bd5a69f75e630078ff","roadmap":"VertexOperatorAlgebrasAndTensorCategories","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: VertexOperatorAlgebrasAndTensorCategories

This file documents the status of the VertexOperatorAlgebrasAndTensorCategories roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Conformal VOAs with Heisenberg and affine examples are in place (most of Layer 0), and Zhu's algebra A(V) now exists as an actual algebra (the core of Layer 2). Modules (Layer 1), the mode Lie algebra (Layer 3) and finite representation theory (Layer 4) are partial. Layer 1 now includes intertwining operators, and Layer 4 has only the finite-length bound that needs no C₂ hypothesis. Genus-one traces, fusion and the tensor-categorical layers (5–10) have not begun.

### Named results

- **Zhu's algebra** — for any integer-graded VOA, V/O(V) with the descended Zhu product is an associative unital algebra, proved for negative weights too, with a universal property for maps into algebras ([`ZhuAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Zhu/Algebra.html#TauCeti.VertexOperatorAlgebraAxioms.ZhuAlgebra)).
- **The Borcherds identity** — in a formal vertex algebra the full three-mode Jacobi identity holds for all states, with explicit finite cutoffs ([`FormalVertexAxioms.borcherds`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Borcherds/Basic.html#TauCeti.FormalVertexAxioms.borcherds)).
- **The conformal Heisenberg VOA** — for a symmetric nondegenerate form on a finite-rank space, the Fock space is a CFT-type VOA of central charge the rank ([`HeisenbergFockSpace.cftTypeVertexOperatorAlgebraAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Heisenberg/VertexAlgebra/Conformal.html#TauCeti.HeisenbergFockSpace.cftTypeVertexOperatorAlgebraAxioms)).
- **The affine VOA at noncritical level** — the affine vacuum module is a CFT-type VOA whose Virasoro modes are the Sugawara action ([`CurrentAlgebra.vacuumCFTTypeVertexOperatorAlgebraAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Vacuum/VertexOperatorAlgebra.html#TauCeti.CurrentAlgebra.vacuumCFTTypeVertexOperatorAlgebraAxioms)).
- **The weight bound on length** — if a finite set of weights meets every simple ordinary module, every chain of stable subspaces of an ordinary module M has length at most the sum of dim M_α over that set ([`DetectsSimpleModules.length_le_sum_finrank`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/WeightDetection.html#TauCeti.VertexOperatorAlgebraAxioms.DetectsSimpleModules.length_le_sum_finrank)). This is the finite weight detector that the forward route of 4.1 asks for.

### Notable definitions and infrastructure

- **Ordinary modules** ([`WeakModule.IsOrdinary`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/Ordinary/Basic.html#TauCeti.FormalVertexAxioms.WeakModule.IsOrdinary)) are weak modules with finite-dimensional L(0)-eigenspaces. Their stable submodules are homogeneous, and the class is closed under quotients, restriction and conformal pullback.
- **Intertwining operators** ([`WeakModule.IntertwiningOperator`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/IntertwiningOperator.html#TauCeti.FormalVertexAxioms.WeakModule.IntertwiningOperator)) have complex-indexed bilinear modes, integer-translate truncation, the L(−1)-derivative law and the full Jacobi identity. They form a vector space, the starting point for 1.6a and fusion.
- **The mode Lie algebra** — the mode-derivative quotient carries the Borcherds bracket, and every weak module's modes represent it ([`ModeQuotient.actionLieHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/ModeQuotient/Lie/Representation.html#TauCeti.FormalVertexAxioms.ModeQuotient.actionLieHom)). This is the carrier for Layer 3's induction.

### Roadmap coverage

- **Layer 0 is partial.** Conformal data, the CFT-type class and the Heisenberg and affine examples are done. Ideals and quotients of vertex algebras now exist, but there is no simple-VOA class (0.2) and no full 0.2a comparison. For the lattice VOA (0.3c), only the charged carrier, Fock space tensored with charge coefficients and carrying charged Heisenberg modes, has been built. The cocycle and the lattice vertex operators are missing, and so is moonshine (0.3e).
- **Layer 1 is partial.** Weak and ordinary modules are done. Intertwiners are defined, but their transport, composition and the vacuum equivalence I(V,A;B) ≃ Hom(A,B) are absent. Admissible and generalized modules, contragredients (1.3), logarithmic intertwiners and P(z) completions (1.7) are also missing.
- **Layer 2 is partial.** All of 2.1–2.1a is done except the descended equivalence A(V) ≃ A(W). For 2.2a, the products, both spans, ideal laws, associativity, unit and algebra structure are done. The central conformal class and the algebra equivalence are not, and nothing exists for the Ω₀ zero-mode action (2.3) or the higher A_n(V) (2.4).
- **Layer 3 is partial.** The mode Lie algebra and its weak-module representation are done, with no degree grading, induction or Zhu correspondence.
- **Layer 4 is partial.** The weight-detector length bound and cyclic spanning of 4.1 are done. R_V = V/C₂(V), the Li filtration and every C₂-cofinite finiteness theorem are missing.
- **Layers 5–10 are untouched.**

## The frontier

- **Finishing Zhu's algebra (2.2a, 2.3a)** — centrality of the conformal class [ω], the algebra equivalence A(V) ≃ A(W) for graded isomorphisms, and the A(V)-action on a bottom L(0)-eigenspace via o(u) = u₍wt u−1₎.
- **Grading and induction (3.0a–3.1)** — give the mode Lie algebra its degree grading wt(v)−m−1 and build universal induction from A(V)-modules. The grading, not Zhu's algebra, is now the blocker.
- **The intertwiner API (1.6a)** — transport along isomorphisms, pre- and postcomposition, and the vacuum-coefficient equivalence I(V,A;B) ≃ Hom_V(A,B).
- **The C₂ algebra (4.0)** — R_V = V/C₂(V) with its Poisson structure needs only a formal vertex algebra. With the existing length bound, it opens the finiteness results of 4.1.
- **Simple VOAs and the lattice VOA (0.2, 0.3c)** — a simple-VOA class, now easy to state through ideals, and the cocycle-twisted vertex operators on the charged Fock carrier.
