<!--tauceti-status:v1 {"roadmap":"StableReductionPartII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"everything after the numerical tricanonical polynomial: tricanonical Hilbert locus, Isom scheme, quotient presentation and boundary charts","state":"partial"},{"id":"Layer 2","remaining":"section dual J* and its coker Φ presentation, biduality, universal-coefficient Hom maps, Ext vanishing, completion comparisons, Knudsen's theorem, expansion, universal curve","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"0ecda402704ea2a1db78ab79cf41fca6d9aba9793ca2951d5bb1a95278382923","roadmap":"StableReductionPartII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: StableReductionPartII

This file documents the status of the StableReductionPartII roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the polynomial node algebra at the start of Layer 2 is substantially under way. The node-section complex is universally exact over any commutative base, and the section ideal J now has its cokernel presentation, both before and after tensoring with any module. The dual of J, reflexivity, Ext vanishing, Knudsen's completion theorem, expansion and the universal curve are not there yet. Layer 1 has only its numerical opening, and Layers 0 and 3–7 are untouched.

### Named results

- **Universal exactness of the node-section complex** — on the pointed node ring R = A[X,Y]/(q(X,Y) − q(s,t)), the periodic complex alternating the node-section matrix Φ and its adjugate Ψ stays exact after tensoring over A with any A-module, at Φ ([`exact_rTensor_adjugate_sectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_adjugate_sectionMatrix)) and at Ψ ([`exact_rTensor_sectionMatrix_adjugate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_sectionMatrix_adjugate)). The transposed complex behaves the same way ([`exact_rTensor_transpose_adjugate_sectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_transpose_adjugate_sectionMatrix)), and nothing is assumed about A. The proof runs through a general theorem on [matrix factorizations](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/MatrixFactorization.html#Matrix.exact_rTensor_mulVecLin_map_of_mul_eq_smul_one) with flat quotient.
- **The cokernel presentation of the section ideal** — the ordered map R² → J, z ↦ (X − s)z₀ − (Y − t)z₁, is surjective with kernel the image of Ψ, so J ≅ coker Ψ ([`sectionIdealCokernelEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/IdealPresentation.html#TauCeti.PointedNodeRing.sectionIdealCokernelEquiv)).
- **The tensorized cokernel presentation** — for every A-module N, flat or not, J ⊗_A N is the cokernel of Ψ ⊗ N ([`sectionIdealCokernelRTensorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/IdealPresentation.html#TauCeti.PointedNodeRing.sectionIdealCokernelRTensorEquiv)), resting on [tensor exactness of the presentation](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/IdealPresentation.html#TauCeti.PointedNodeRing.exact_rTensor_adjugate_sectionIdealPresentation).
- **The section ideal is an A-direct summand** — J is the kernel of an A-algebra retraction of the free A-module R. So it is projective over A, and its inclusion stays injective after tensoring with any A-module ([`instProjectiveSectionIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/PointedSection.html#TauCeti.PointedNodeRing.instProjectiveSectionIdeal)).

### Notable definitions and infrastructure

- **The pointed node ring** ([`TauCeti.PointedNodeRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/PointedSection.html#TauCeti.PointedNodeRing)) is built by adjoining a root of a monic quadratic over A[Y]. That makes it free over A for every commutative ring A. Every node-algebra target is stated on this ring.
- **The node-section matrix** ([`BinaryQuadraticForm.sectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/SectionMatrix.html#TauCeti.BinaryQuadraticForm.sectionMatrix)) satisfies ΦΨ = ΨΦ = (f(x,y) − f(s,t))·1 for any binary quadratic form, which gives the periodic complex.
- **The tricanonical Hilbert polynomial** ([`tricanonicalHilbertPolynomial`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/TricanonicalPolynomial.html#TauCeti.tricanonicalHilbertPolynomial)) is (g − 1)(6T − 1) over ℤ. Its coefficients and values give the full API Layer 1 asks for.

### Roadmap coverage

Layer 2 is partial. The polynomial model is in: the node form, the node-section matrix factorization, the pointed section ring with its freeness, retraction and section-evaluation kernel, and regularity of both the defining polynomial and the second section coordinate. Also in are the four universal-exactness statements, untensored exactness at Φ and Ψ, and the presentation of J as coker Ψ, both plain and tensored. Still missing from Layer 2 are the dual J* and its presentation as coker Φ, biduality, the universal-coefficient Hom comparisons, Ext vanishing, the completed-coefficient comparisons, Ile's criterion and Knudsen's completion theorem, the three-pointed rational moduli scheme, expansion, and the universal-curve equivalence. Layer 1 is partial: only its numerical first milestone, the tricanonical polynomial, is in the tree. Nothing for the Hilbert locus, the Isom scheme or the quotient presentation is in the tree. A search of the tree found nothing for Layers 0, 3, 4, 5, 6 or 7, so they are untouched.

## The frontier

- **The section dual and its presentation** — construct J* = Hom_R(J,R) with its ordered surjection from R², and identify it with coker Φ, plain and after tensoring. This mirrors the J side, which is now done.
- **Biduality and universal coefficients** — prove J → J** bijective, and prove J* ⊗_A N → Hom_R(J, R ⊗_A N) and J ⊗_A N → Hom_R(J*, R ⊗_A N) bijective for every A-module N. Both presentations are the inputs.
- **Ext vanishing for J and J*** — build the periodic projective resolution and show that neither J nor J* has positive Ext into R ⊗_A N. This completes the roadmap's suggested node-section statement.
- **Ile's criterion and Knudsen's completion theorem** — the equivalence between relative stable reflexivity and the coefficient conditions, and its invariance under completion. This needs the completed-coefficient comparisons of Layer 2, none of which is in the tree.
- **Layer 0 finite-stage models and arbitrary-base genus** — the entry point of the moduli problem. It depends on SchemeAndStackFoundations and StableReduction inputs whose availability is not established here.
