<!--tauceti-status:v1 {"roadmap":"GeometryOfNumbersAndQuadraticArithmeticPartII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"polarisation, integral Witt injection, second residue, and descent of the trace Arf invariant to Wq(k) with Wq(k)=Z/2","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"dyadic specialisation and API of 2.1; arithmetic fracture, quadratic isometry lifting, complete and henselian rigidity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the dyadic integral Witt group Ws(Z_2) and A(Z)=0 (4.3), blocked on the second residue of 0.3","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"e22ca15e350a2cf443560f1ea5cb5dbf74c7d711d26e90fa141fcc5252a6b1e1","roadmap":"GeometryOfNumbersAndQuadraticArithmeticPartII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: GeometryOfNumbersAndQuadraticArithmeticPartII

This file documents the status of the GeometryOfNumbersAndQuadraticArithmeticPartII roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of Layer 4's three explicit computations are done: the Witt ring of ℚ₂ (§4.1) and the Arf invariant of E₈'s quadratic refinement (§4.2). Also done are the finite-field Arf classification and the scalar-extension law of §0.4, apart from their descent to a quadratic Witt group, and §2.1's completion splitting, in general form. Polarisation, the integral Witt injection and the second residue have not begun. The same holds for the characteristic-two tables, fracture and rigidity, the obstruction A(R) and the Eisenstein computation.

### Named results

- **The Witt ring of ℚ₂** — every class is uniquely au+bv+ec with a∈ℤ/8 and b,e∈ℤ/2, for u=⟨1⟩, v=⟨1,−2⟩ and c=⟨1,3⟩ ([`TauCeti.wittRing_padicTwo_coordinates`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Witt/PadicTwo.html#TauCeti.wittRing_padicTwo_coordinates)). Multiplication by c sends this class to ac+4bu ([`TauCeti.wittRing_padicTwo_mul_c`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Witt/PadicTwo.html#TauCeti.wittRing_padicTwo_mul_c)). This gives the corrected ideal (c) and annihilator of c.
- **The E₈ refinement has Arf invariant zero** — the half-norm form B(x,x)/2 of E₈, reduced to a nonsingular form on E₈/2E₈ over 𝔽₂, has Arf invariant 0. It vanishes at 136 of the 256 classes ([`TauCeti.IntegralLattice.arf_reduceModTwo_quadraticForm_typeE₈RootLattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/TypeE/Arf.html#TauCeti.IntegralLattice.arf_reduceModTwo_quadraticForm_typeE₈RootLattice)).
- **Arf classification over finite fields of characteristic two** — two nondegenerate forms have the same absolute-trace Arf invariant exactly when their orthogonal sum has a quadratic Lagrangian. This is the roadmap's `arf_trace_classifies` ([`QuadraticMap.traceArf_eq_traceArf_iff_exists_isTotallyIsotropic_two_mul_finrank_eq_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/FiniteField.html#QuadraticMap.traceArf_eq_traceArf_iff_exists_isTotallyIsotropic_two_mul_finrank_eq_prod)).
- **The extension-degree law** — scalar extension along a free extension multiplies the traced Arf sum by the degree, so x²+xy+y² becomes hyperbolic over 𝔽₄ ([`QuadraticForm.trace_sum_mul_freeBaseChange_eq_finrank_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/BaseChange.html#QuadraticForm.trace_sum_mul_freeBaseChange_eq_finrank_smul)).
- **Decomposition of ideal-adic completions** — for a nonzero ideal I of a Dedekind domain, lim R/Iⁿ is the product of the complete valuation rings at the primes containing I ([`Ideal.adicCompletionAlgEquivPi`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/AdicValuation/IdealCompletion.html#Ideal.adicCompletionAlgEquivPi)).

### Notable definitions and infrastructure

- The [absolute-trace Arf invariant](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/Trace.html#QuadraticMap.traceArf) extends the 𝔽₂ Arf invariant to every finite field of characteristic two. It is additive on orthogonal sums, and a trace Gauss-sum formula computes it.
- [`QuadraticForm.freeBaseChange`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/FreeBaseChange.html#QuadraticForm.freeBaseChange) extends scalars of quadratic forms on free modules without assuming 2 is invertible. This is the dyadic base change that Layers 4 and 5 need.
- The [ℤ/8×ℤ/2×ℤ/2 coordinate equivalence](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Witt/PadicTwo.html#TauCeti.wittRingPadicTwoEquiv) on W(ℚ₂) lets §§4.3 and 5.3 compute in explicit coordinates.

### Roadmap coverage

- **Layer 4 is partial.** §4.1 and §4.2 are done. §4.3 (Ws(ℤ₂) and A(ℤ)=0) remains.
- **Layer 0 is partial.** §0.4 has its classification, basis independence, hyperbolic normal form and scalar-extension law. It lacks descent to Wq(k) and the isomorphism Wq(k)≃ℤ/2. §§0.1–0.3 (polarisation σ, the integral Witt injection and the second residue) are untouched.
- **Layer 2 is partial.** §2.1's decomposition is proved for any nonzero ideal. Its specialisation to (2) and the rest of its stated API are not established here. §§2.2–2.5 (fracture and quadratic rigidity) are untouched.
- **Layers 1, 3 and 5 are untouched.**

## The frontier

- **Wq(k)≃ℤ/2 for finite k of characteristic two** — descend the trace Arf invariant to the quadratic Witt group and prove that it is an additive isomorphism. This needs a characteristic-two quadratic Witt carrier, which the existing field Witt ring does not supply because it requires 2 to be invertible.
- **Polarisation and the integral Witt injection (§§0.1–0.2)** — these are the entry point for Layers 1 and 3 and for the definition of A(R). They also make §4.2's Arf result usable as the statement that Wq(ℤ)→Wq(ℤ₂) is zero.
- **The second residue (§0.3)** — the boundary ∂ₚ:Ws(K)→Ws(kₚ;lₚ) with ∂⟨πu⟩=⟨ū⟩. Searching the tree finds no such map. It is the direct blocker for §4.3 and Layer 1.
- **Ws(ℤ₂) (§4.3)** — identify it as the 16-element kernel of the second residue on W(ℚ₂), and conclude A(ℤ)=0. The coordinates are ready, but this waits on §0.3.
- **Unramified restriction (§5.3)** — the kernel (c) and cokernel ann(c) of W(ℚ₂)→W(ℚ₂(√−3)). §4.1 supplies both groups, and a [Scharlau transfer on Witt rings](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Transfer/Witt/Basic.html#TauCeti.WittRing.scharlauTransfer) with its projection formula exists. The quadratic-extension exact sequence it needs comes from QuadraticFormInvariants.
