<!--tauceti-status:v1 {"roadmap":"StableReductionPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"dual and reflexivity of the section ideal, universal coefficients, Ext vanishing, Knudsen completion, expansion and the universal-curve equivalence","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d60af8d5858d89da9ec2fc7e26ae3eda0930675dc1b0f8feb1b8657a81ad9a01","roadmap":"StableReductionPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: StableReductionPartII

This file documents the status of the StableReductionPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 2 has begun. There, the polynomial model of a section through a node and the universal exactness of its node-section complex are proved over an arbitrary commutative base. The dual side of the section ideal, Ext vanishing, Knudsen's completion theorem, expansion and the universal curve are not there yet. Layers 0, 1 and 3–7 are untouched.

### Named results

- **Universal exactness of the node-section complex** — on the pointed node ring R = A[X,Y]/(q(X,Y) − q(s,t)), the periodic complex alternating the node-section matrix Φ and its adjugate Ψ stays exact after tensoring over A with any A-module, at Φ ([`exact_rTensor_adjugate_sectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_adjugate_sectionMatrix)) and at Ψ ([`exact_rTensor_sectionMatrix_adjugate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_sectionMatrix_adjugate)), with no Noetherian, unit-discriminant or nontriviality hypothesis on A. This is the first assertion of the roadmap's suggested node-section statement.
- **Universal exactness of the transposed complex** — the same holds for the complex alternating Φᵀ and Ψᵀ ([`exact_rTensor_transpose_adjugate_sectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_transpose_adjugate_sectionMatrix), [`exact_rTensor_transpose_sectionMatrix_adjugate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/MatrixFactorization.html#TauCeti.PointedNodeRing.exact_rTensor_transpose_sectionMatrix_adjugate)); the roadmap asks for both complexes.
- **Universal exactness of a matrix factorization** — if ΨΦ = ΦΨ = F·1 for a nonzerodivisor F of S and S/(F) is flat over A, then the induced complex over S/(F) is exact after tensoring over A with any module ([`Matrix.exact_rTensor_mulVecLin_map_of_mul_eq_smul_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/MatrixFactorization.html#Matrix.exact_rTensor_mulVecLin_map_of_mul_eq_smul_one)). This general engine gives both node results above.
- **The section ideal is an A-direct summand** — the ideal J = (X − s, Y − t) is the kernel of an A-algebra retraction of the free A-module R, so it is projective over A and its inclusion stays injective after tensoring with any A-module, flat or not ([`instProjectiveSectionIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/PointedSection.html#TauCeti.PointedNodeRing.instProjectiveSectionIdeal)).

### Notable definitions and infrastructure

- **The pointed node ring** ([`TauCeti.PointedNodeRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/PointedSection.html#TauCeti.PointedNodeRing)) — realized by adjoining a root of a monic quadratic over A[Y], so it is free over A for every commutative ring A, has a universal property for points with q(x,y) = q(s,t), and has an evaluation at the section whose kernel is J. Every later target in the node algebra is stated on this ring.
- **The node-section matrix** ([`BinaryQuadraticForm.sectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Node/SectionMatrix.html#TauCeti.BinaryQuadraticForm.sectionMatrix)) — defined for an arbitrary binary quadratic form at two points, with the factorization ΦΨ = ΨΦ = (f(x,y) − f(s,t))·1. Its specialization to the pointed node ring gives the periodic complex.

### Roadmap coverage

Layer 2 is partial. Its opening polynomial-model targets are in: the binary quadratic node form, including the first-order coordinate-change identity; the node-section matrix factorization; the pointed section ring; monicity, degree and regularity of its defining polynomial; the kernel of section evaluation; freeness; and the retraction onto the section ideal. The four coefficient universal-exactness statements are in as well. Still missing from Layer 2 are the cokernel presentations of J and its dual, reflexivity, the universal-coefficient Hom comparisons, Ext vanishing, the completion comparisons and Knudsen's completion theorem, expansion, and the universal-curve equivalence. Layers 0, 1, 3, 4, 5, 6 and 7 are untouched.

## The frontier

- **Presentations, reflexivity and universal coefficients for the section ideal** — identify J and its dual J* = Hom_R(J,R) with the cokernels of Ψ and Φ, prove J → J** bijective, and prove the comparison maps J*⊗_A N → Hom_R(J, R⊗_A N) and J⊗_A N → Hom_R(J*, R⊗_A N) bijective for every A-module N. The universal exactness just proved is the main input.
- **Ext vanishing for J and J*** — build the periodic projective resolution and show that J and J* have no positive Ext into R⊗_A N, completing the roadmap's suggested node-section statement.
- **Ile's criterion and Knudsen's completion theorem** — the equivalence between relative stable reflexivity and the universal-coefficient conditions, and its invariance under completion. This needs the completed-coefficient comparisons of Layer 2, none of which has started.
- **Expansion and the universal curve** — expansion at an arbitrary extra section and the coherent equivalence identifying the moduli stack with one more marking as the universal curve; this rests on everything above.
- **Layer 0 finite-stage models** — the entry point of the moduli problem, descending finite diagrams of pointed nodal curves to finite-type stages. It depends on SchemeAndStackFoundations and StableReduction; whether those inputs are available is not established here.
