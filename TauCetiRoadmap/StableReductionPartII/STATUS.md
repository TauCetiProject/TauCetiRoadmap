<!--tauceti-status:v1 {"roadmap":"StableReductionPartII","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"everything after the numerical tricanonical polynomial: tricanonical Hilbert locus, Isom scheme, quotient presentation and boundary charts","state":"partial"},{"id":"Layer 2","remaining":"tensorized dual presentation, biduality, universal-coefficient Hom maps, Ext vanishing, completion comparisons, Knudsen's theorem, expansion, universal curve","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"0ecda402704ea2a1db78ab79cf41fca6d9aba9793ca2951d5bb1a95278382923","roadmap":"StableReductionPartII","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: StableReductionPartII

This file documents the status of the StableReductionPartII roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only substantial progress is in the polynomial node algebra at the start of Layer 2. The node-section complex is universally exact, the section ideal J has its cokernel presentation both plain and tensored, and its dual J* now has its untensored presentation. Biduality, the Hom comparisons, Ext vanishing, Knudsen's completion theorem, expansion and the universal curve are not there yet. Layer 1 has only its numerical opening, and Layers 0 and 3–7 are untouched.

### Named results

- **Universal exactness of the node-section complex** — on the pointed node ring R = A[X,Y]/(q(X,Y) − q(s,t)), the periodic complex alternating the node-section matrix Φ and its adjugate Ψ stays exact after tensoring over A with any A-module, at Φ ([`exact_rTensor_adjugate_sectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_adjugate_sectionMatrix)) and at Ψ ([`exact_rTensor_sectionMatrix_adjugate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_sectionMatrix_adjugate)). The transpose behaves the same, and nothing is assumed about A. The proof goes through a general theorem on [matrix factorizations](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/MatrixFactorization.html#Matrix.exact_rTensor_mulVecLin_map_of_mul_eq_smul_one) with flat quotient.
- **The cokernel presentation of the section ideal** — the ordered map R² → J, z ↦ (X − s)z₀ − (Y − t)z₁, identifies J with coker Ψ ([`sectionIdealCokernelEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/IdealPresentation.html#TauCeti.PointedNodeRing.sectionIdealCokernelEquiv)). For every A-module N, flat or not, it also identifies J ⊗_A N with coker(Ψ ⊗ N) ([`sectionIdealCokernelRTensorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/IdealPresentation.html#TauCeti.PointedNodeRing.sectionIdealCokernelRTensorEquiv)).
- **The cokernel presentation of the section dual** — the map z ↦ z₀·incl − z₁·ε from R² onto J* = Hom_R(J,R) has kernel exactly the image of Φ, so J* ≅ coker Φ ([`sectionDualCokernelEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/DualPresentation.html#TauCeti.PointedNodeRing.sectionDualCokernelEquiv)).
- **The section ideal is an A-direct summand** — J is the kernel of an A-algebra retraction of the free A-module R, so it is projective over A and its inclusion stays injective after any tensor product ([`instProjectiveSectionIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/PointedSection.html#TauCeti.PointedNodeRing.instProjectiveSectionIdeal)).

### Notable definitions and infrastructure

- **The pointed node ring** ([`TauCeti.PointedNodeRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/PointedSection.html#TauCeti.PointedNodeRing)) is built by adjoining a root of a monic quadratic over A[Y]. This makes it free over A for every commutative ring A, and every node-algebra target is stated on it.
- **Knudsen's dual generator** ([`sectionDualGenerator`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/DualPresentation.html#TauCeti.PointedNodeRing.sectionDualGenerator)) is the unique R-linear ε on J with (Y − t)ε(j) = bj. It is "multiplication by b/d" without localizing, and it is the second generator of J*. It works because forms on J are [determined by their value on Y − t](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/DualPresentation.html#TauCeti.PointedNodeRing.sectionDual_ext).
- **The tricanonical Hilbert polynomial** ([`tricanonicalHilbertPolynomial`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/TricanonicalPolynomial.html#TauCeti.tricanonicalHilbertPolynomial)) is (g − 1)(6T − 1) over ℤ, with the coefficient and value API Layer 1 asks for.

### Roadmap coverage

Layer 2 is partial. The polynomial model is in: the node form, the node-section matrix factorization, the pointed section ring with its freeness, retraction and section-evaluation kernel, and the regularity facts. Also in are the four universal-exactness statements, untensored exactness at Φ and Ψ, the presentation of J as coker Ψ (plain and tensored), and the presentation of J* as coker Φ (plain only). Still missing from Layer 2 are tensor exactness of the dual presentation and the tensorized dual cokernel, biduality, the universal-coefficient Hom comparisons, Ext vanishing, the completed-coefficient comparisons, Ile's criterion and Knudsen's completion theorem, the three-pointed rational moduli scheme, expansion, and the universal-curve equivalence. Layer 1 is partial: only the tricanonical polynomial is in the tree, with nothing for the Hilbert locus, the Isom scheme or the quotient presentation. A search of the tree found nothing for Layers 0, 3, 4, 5, 6 or 7, so they are untouched.

## The frontier

- **The tensorized dual presentation** — prove the dual presentation stays exact after tensoring with any A-module N, and identify the tensored cokernel of Φ. The J side is already done.
- **Biduality and universal coefficients** — prove J → J** is bijective, and prove J* ⊗_A N → Hom_R(J, R ⊗_A N) and J ⊗_A N → Hom_R(J*, R ⊗_A N) are bijective for every A-module N. Both presentations are now available as inputs.
- **Ext vanishing for J and J*** — build the periodic projective resolutions and show that neither J nor J* has positive Ext into R ⊗_A N. This completes the roadmap's suggested node-section statement.
- **Ile's criterion and Knudsen's completion theorem** — the equivalence of relative stable reflexivity with the coefficient conditions, and its invariance under completion. This needs the completed-coefficient comparisons of Layer 2, none of which is in the tree.
- **Layer 0 and the Layer 1 Hilbert locus** — the finite-stage models and arbitrary-base genus that open the moduli problem, and the tricanonical locus beyond its numerical polynomial. They depend on SchemeAndStackFoundations and StableReduction inputs whose availability is not established here.
