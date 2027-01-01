<!--tauceti-status:v1 {"roadmap":"VertexOperatorAlgebrasAndTensorCategories","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"simple-VOA class (0.2), full 0.2a comparison, lattice VOA cocycle and vertex operators (0.3c), moonshine (0.3e)","state":"partial"},{"id":"Layer 1","remaining":"vacuum equivalence I(V,A;B)≃Hom(A,B), transport along VOA isomorphisms, admissible/generalized modules, contragredients (1.3), log intertwiners (1.6), P(z) (1.7)","state":"partial"},{"id":"Layer 2","remaining":"algebra equivalence A(V)≃A(W), Ω₀ zero-mode action (2.3), higher Zhu algebras A_n (2.4)","state":"partial"},{"id":"Layer 3","remaining":"degree-zero map to Zhu, parabolic and admissible induction (3.1), Zhu correspondence (3.2–3.4)","state":"partial"},{"id":"Layer 4","remaining":"graded R_V, C₂-cofiniteness and Heisenberg example, HP₀ (4.0a), Li filtration (4.0c), finiteness theorems (4.1–4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"a7d210660d97e2530b6a5c79bd0cb974af725a5464c117bd5a69f75e630078ff","roadmap":"VertexOperatorAlgebrasAndTensorCategories","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: VertexOperatorAlgebrasAndTensorCategories

This file documents the status of the VertexOperatorAlgebrasAndTensorCategories roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is in place: conformal VOAs, quotients by ideals, and the Heisenberg and affine examples. Zhu's algebra A(V) and the C₂ Poisson algebra R_V both exist as genuine algebras. Modules (Layer 1), Zhu theory (Layer 2), the mode Lie algebra (Layer 3) and finite representation theory (Layer 4) are partial. Genus-one traces, fusion and the tensor-categorical Layers 5–10 have not begun.

### Named results

- **Zhu's algebra** — for any integer-graded VOA, negative weights included, V/O(V) with the descended Zhu product is an associative unital algebra with a universal property for maps into algebras ([`ZhuAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Zhu/Algebra.html#TauCeti.VertexOperatorAlgebraAxioms.ZhuAlgebra)). By Zhu's commutator formula, its conformal class is central ([`ZhuAlgebra.commute_mk_conformalVector`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Zhu/Commutator.html#TauCeti.VertexOperatorAlgebraAxioms.ZhuAlgebra.commute_mk_conformalVector)).
- **Zhu's C₂ Poisson algebra** — for any formal vertex algebra, R_V = V/C₂(V) is a commutative algebra under [a][b] = [a₍₋₁₎b] with Poisson bracket {[a],[b]} = [a₍₀₎b]. Vertex-algebra morphisms induce Poisson homomorphisms ([`CTwoAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/CTwo/Algebra.html#TauCeti.FormalVertexAxioms.CTwoAlgebra), [`CTwoAlgebra.poissonBracket`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/CTwo/Algebra.html#TauCeti.FormalVertexAxioms.CTwoAlgebra.poissonBracket)).
- **The conformal Heisenberg VOA** — for a symmetric nondegenerate form on a finite-rank space, the Fock space is a CFT-type VOA whose central charge is the rank ([`HeisenbergFockSpace.cftTypeVertexOperatorAlgebraAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Heisenberg/VertexAlgebra/Conformal.html#TauCeti.HeisenbergFockSpace.cftTypeVertexOperatorAlgebraAxioms)).
- **The affine VOA at noncritical level** — the affine vacuum module is a CFT-type VOA whose Virasoro modes are the Sugawara action ([`CurrentAlgebra.vacuumCFTTypeVertexOperatorAlgebraAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Vacuum/VertexOperatorAlgebra.html#TauCeti.CurrentAlgebra.vacuumCFTTypeVertexOperatorAlgebraAxioms)).
- **The weight bound on length** — suppose a finite set of weights meets every simple ordinary module. Then chains of stable subspaces of an ordinary module M have length at most the sum of dim M_α over that set ([`DetectsSimpleModules.length_le_sum_finrank`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/WeightDetection.html#TauCeti.VertexOperatorAlgebraAxioms.DetectsSimpleModules.length_le_sum_finrank)).

### Notable definitions and infrastructure

- **Ordinary modules** ([`WeakModule.IsOrdinary`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/Ordinary/Basic.html#TauCeti.FormalVertexAxioms.WeakModule.IsOrdinary)) are weak modules with finite-dimensional L(0)-eigenspaces. Their stable submodules are homogeneous, and modes shift weights by wt(u)−n−1, so negative-degree modes kill a lowest weight space. That is the input the bottom-space action of 2.3a needs.
- **Intertwining operators** ([`WeakModule.IntertwiningOperator`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/IntertwiningOperator.html#TauCeti.FormalVertexAxioms.WeakModule.IntertwiningOperator)) have complex-indexed modes, the L(−1)-derivative law and the full Jacobi identity. They can be pre- and postcomposed along module maps, and the vacuum coefficient I(V,A;B) → Hom(A,B) is injective. Together these are the starting point for fusion.
- **The graded mode Lie algebra**: the mode-derivative quotient carries the Borcherds bracket, every weak module represents it ([`ModeQuotient.actionLieHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/ModeQuotient/Lie/Representation.html#TauCeti.FormalVertexAxioms.ModeQuotient.actionLieHom)), and it is now graded by wt(a)−m−1 as an internal direct sum ([`ModeQuotient.isInternal_degreeSubmodule`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/ModeQuotient/Degree.html#TauCeti.FormalVertexAxioms.ModeQuotient.isInternal_degreeSubmodule)). This is the carrier for Layer 3's induction.

### Roadmap coverage

- **Layer 0 is partial.** Conformal data, the CFT-type class, quotient VOAs and the Heisenberg and affine examples are done. Missing: a simple-VOA class (0.2), the full 0.2a comparison, the lattice VOA's cocycle and vertex operators (0.3c, where only the charged Fock carrier exists) and moonshine (0.3e).
- **Layer 1 is partial.** Weak and ordinary modules and intertwiners with pre- and postcomposition are done. Not yet done: the equivalence I(V,A;B) ≃ Hom(A,B), for which injectivity and the module intertwiner are already in; transport of intertwiners along VOA isomorphisms; admissible and generalized modules; contragredients (1.3); logarithmic intertwiners (1.6); P(z) completions (1.7).
- **Layer 2 is partial.** A(V), with its ideal laws, associativity, unit and central conformal class, is done. Missing: the algebra equivalence A(V) ≃ A(W), the Ω₀ zero-mode action (2.3) and the higher algebras A_n(V) (2.4).
- **Layer 3 is partial.** The mode Lie algebra, its representations and its degree grading are done. The degree-zero map to Zhu's algebra, parabolic induction and the Zhu correspondence (3.1–3.4) are missing.
- **Layer 4 is partial.** R_V and its Poisson structure, C₂(M), the weight-detector length bound and cyclic spanning are done. Missing: the graded specialization of R_V, C₂-cofiniteness and the Heisenberg non-example, HP₀ (4.0a), the Li filtration (4.0c) and every C₂-cofinite finiteness theorem (4.1–4.3).
- **Layers 5–10 are untouched.**

## The frontier

- **The bottom-space action (2.3a)**: define o(u) = u₍wt u−1₎ on a lowest eigenspace M_[h] and descend it to an A(V)-module. The weight-shift and lowering lemmas are already in.
- **The vacuum equivalence (1.6a)**: assemble I(V,A;B) ≃ Hom_V(A,B) from the injective vacuum coefficient and g ↦ g∘Y_A. Then add transport along VOA isomorphisms.
- **The A(V) ≃ A(W) equivalence (2.1a, 2.2a)**: morphisms already preserve Zhu's products. What remains is to descend graded isomorphisms to algebra equivalences of the quotients.
- **Induction (3.0–3.1)**: with the degree grading in place, build the degree-zero map to Zhu's algebra, parabolic induction and the universal admissible module M(U).
- **C₂-cofiniteness (4.0, 4.0c, 4.1)**: express cofiniteness as finiteness of R_V, prove that the Heisenberg VOA fails it, and build the Li filtration. Together with the existing length bound, this opens the finiteness theorems.
