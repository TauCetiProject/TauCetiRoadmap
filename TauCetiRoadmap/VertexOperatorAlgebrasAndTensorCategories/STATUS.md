<!--tauceti-status:v1 {"roadmap":"VertexOperatorAlgebrasAndTensorCategories","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"simple-VOA class (0.2), full 0.2a conformal comparison, lattice VOA (0.3c) and moonshine construction (0.3e)","state":"partial"},{"id":"Layer 1","remaining":"admissible and generalized modules, contragredients (1.3), FHL/logarithmic intertwiners (1.6), P(z) completions (1.7)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"degree grading on the mode Lie algebra, admissible induction (3.1) and the Zhu correspondence","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"a7d210660d97e2530b6a5c79bd0cb974af725a5464c117bd5a69f75e630078ff","roadmap":"VertexOperatorAlgebrasAndTensorCategories","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: VertexOperatorAlgebrasAndTensorCategories

This file documents the status of the VertexOperatorAlgebrasAndTensorCategories roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The tree now has conformal vertex operator algebras. That covers the formal foundations, conformal VOA data with the Virasoro relations and an L(0) grading, CFT-type VOAs, and Heisenberg and affine examples, which puts most of Layer 0 in place. Layer 1 is partial: weak and ordinary modules are done, but admissible and generalized modules, contragredients and intertwining operators are not. Layer 3 has the mode Lie algebra but no induction. Zhu algebras, C₂ theory, genus-one traces, fusion and Huang's modular tensor category (Layers 2 and 4–10) are untouched.

### Named results

- **The Borcherds identity** — in a formal vertex algebra, the full three-mode Jacobi identity holds for all states, with explicit finite cutoffs ([`FormalVertexAxioms.borcherds`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Borcherds/Basic.html#TauCeti.FormalVertexAxioms.borcherds)).
- **The conformal Heisenberg VOA** — for a symmetric nondegenerate form on a finite-rank space, the Fock space is a CFT-type VOA. Its conformal vector is the basis-free quadratic Gram state and its central charge is the rank ([`HeisenbergFockSpace.cftTypeVertexOperatorAlgebraAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Heisenberg/VertexAlgebra/Conformal.html#TauCeti.HeisenbergFockSpace.cftTypeVertexOperatorAlgebraAxioms)).
- **The affine VOA at noncritical level** — the affine vacuum module, defined with the Killing form, is a CFT-type VOA. Its Virasoro modes are the Sugawara action and its central charge is the Sugawara value ([`CurrentAlgebra.vacuumCFTTypeVertexOperatorAlgebraAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Vacuum/VertexOperatorAlgebra.html#TauCeti.CurrentAlgebra.vacuumCFTTypeVertexOperatorAlgebraAxioms)).
- **The Heisenberg character** — the dimensions of the Fock weight pieces are the coefficients of the inverse Euler product, counted by colored partitions ([`HeisenbergFockSpace.hasProd_dimensionSeries`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Heisenberg/Fock/Character.html#TauCeti.HeisenbergFockSpace.hasProd_dimensionSeries)).
- **Homogeneity of submodules of ordinary modules** — every stable subspace of an ordinary module is the sum of its intersections with the L(0)-eigenspaces ([`IsOrdinary.iSup_inf_weightSpace_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/Ordinary.html#TauCeti.FormalVertexAxioms.WeakModule.IsOrdinary.iSup_inf_weightSpace_eq)). Consequently quotients and restrictions of ordinary modules stay ordinary, and weight-space dimensions add along short exact sequences.

### Notable definitions and infrastructure

- **Vertex operator algebras** ([`VertexOperatorAlgebraAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/VertexOperatorAlgebra.html#TauCeti.VertexOperatorAlgebraAxioms)) are integer-graded, with finite pieces and a lower bound, and carry a conformal vector. They come with L(−1) = T, the full Virasoro commutator ([`lie_L`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/VertexOperatorAlgebra.html#TauCeti.VertexOperatorAlgebraAxioms.lie_L)), the grading identified with the L(0)-eigenspaces, a CFT-type subclass, and transport along linear equivalences.
- **The mode Lie algebra** — the mode-derivative quotient carries the Borcherds bracket, with skew-symmetry and the Jacobi identity. The actual modes of every weak module form a representation of it ([`ModeQuotient.actionLieHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/ModeQuotient/Lie/Representation.html#TauCeti.FormalVertexAxioms.ModeQuotient.actionLieHom)). This is the carrier that Layer 3's induction needs.
- **Weak and ordinary modules** — weak modules come with morphisms, quotients, restriction, generated stable submodules and pullback. A coefficient dictionary identifies them with exponent-indexed families that obey the integer Jacobi identity and the vacuum law ([`exponentCoefficientsEquivWeakModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Comparison/Jacobi.html#TauCeti.VertexCoefficientComparison.exponentCoefficientsEquivWeakModule)). Ordinary modules ([`WeakModule.IsOrdinary`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Module/Ordinary.html#TauCeti.FormalVertexAxioms.WeakModule.IsOrdinary)) sit on top, and every VOA is an ordinary module over itself.

### Roadmap coverage

Layer 0 is partial. It has conformal VOA data (0.1), the CFT-type class, the Heisenberg and affine conformal examples, and the comparison of Fock modes with the polynomial oscillator model. Still missing:

- a simple-VOA class (0.2);
- the full equivalence with source conformal vertex algebras (0.2a);
- the lattice VOA (0.3c) and the moonshine construction (0.3e).

Layer 1 is partial. Weak modules, restriction, quotients, pullback and the coefficient comparison are done, and so are ordinary modules with homogeneity and the weight-space closure of 1.2b. Admissible modules and grading-restricted generalized modules are missing, and so are contragredients (1.3), FHL and logarithmic intertwiners (1.6) and P(z) completions (1.7). Layer 3 is partial. It has the mode Lie algebra and its weak-module representation, but no degree grading on that algebra and no induction or Zhu correspondence. The tree index has no declarations realising anything in Layers 2 and 4–10: Zhu algebras, R_V = V/C₂(V), graded traces, fusion or P(z)-tensor products, HLZ coherence, or rigidity.

## The frontier

- **Zhu's algebra (2.1–2.2a)** — the residue products * and ∘, O(V) and A(V) = V/O(V) on an integer-graded VOA. This is no longer blocked, since VOAs with weights now exist.
- **Admissible and generalized modules (1.1–1.2)** — admissible modules with an ℕ-level grading and the bottom-recovery theorem for generated submodules, and generalized modules with their generalized L(0)-weight spaces. Generated stable submodules already exist.
- **Grading and induction on the mode Lie algebra (3.0a–3.1)** — give the bracket's degree grading `wt(v)−m−1`, then construct universal admissible induction from A(V)-modules. Induction needs Zhu's algebra.
- **Contragredients (1.3)** — the restricted dual ⊕(M_α)* of an ordinary module with the opposite-coordinate action.
- **The lattice VOA and simple VOAs (0.2, 0.3c)** — a simple-VOA class, and the even-lattice VOA on Fock(H) ⊗ ℂ_ε[L] with cocycle-twisted charge operators. The Heisenberg conformal structure it extends is done.
