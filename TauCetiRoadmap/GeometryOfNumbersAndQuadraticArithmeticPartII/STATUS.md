<!--tauceti-status:v1 {"roadmap":"GeometryOfNumbersAndQuadraticArithmeticPartII","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"polarisation, integral Witt injection, the full Ws(k_p;l_p)-valued second residue, and descent of the trace Arf invariant to Wq(k) with Wq(k)=Z/2","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"the dyadic specialisation of 2.1 as one statement; arithmetic fracture, quadratic isometry lifting, complete and henselian rigidity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"identify the 16-element residue kernel with Ws(Z_2), the quadratic image c+4u, and A(Z)=0 (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"e22ca15e350a2cf443560f1ea5cb5dbf74c7d711d26e90fa141fcc5252a6b1e1","roadmap":"GeometryOfNumbersAndQuadraticArithmeticPartII","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: GeometryOfNumbersAndQuadraticArithmeticPartII

This file documents the status of the GeometryOfNumbersAndQuadraticArithmeticPartII roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is the most advanced. The Witt ring of ℚ₂ (§4.1) and the Arf invariant of E₈'s quadratic refinement (§4.2) are done, and §4.3 has its 16-element residue kernel. Several pieces are partial: the finite-field Arf theory of §0.4 lacks its descent to Wq(k), the second residue of §0.3 exists only as rank parity, and §2.1's completion splitting is proved in general form. Polarisation, the integral Witt injection, fracture and rigidity, the obstruction A(R) and the Eisenstein computation have not begun.

### Named results

- **The Witt ring of ℚ₂**: every class is uniquely au+bv+ec with a∈ℤ/8 and b,e∈ℤ/2, for u=⟨1⟩, v=⟨1,−2⟩ and c=⟨1,3⟩ ([`TauCeti.wittRing_padicTwo_coordinates`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Witt/PadicTwo.html#TauCeti.wittRing_padicTwo_coordinates)). Multiplication by c sends this class to ac+4bu ([`TauCeti.wittRing_padicTwo_mul_c`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Witt/PadicTwo.html#TauCeti.wittRing_padicTwo_mul_c)), which gives the corrected ideal (c) and the annihilator of c.
- **The kernel of the residue at 2**: the classes of W(ℚ₂) with residue parity zero are exactly au+ec, a copy of ℤ/8⊕ℤ/2 with 16 elements ([`TauCeti.kerResidueParityPadicTwoEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Witt/PadicTwo.html#TauCeti.kerResidueParityPadicTwoEquiv)).
- **The E₈ refinement has Arf invariant zero**: the half-norm form B(x,x)/2 of E₈, reduced to E₈/2E₈ over 𝔽₂, is nonsingular with Arf invariant 0 and vanishes at 136 of the 256 classes ([`TauCeti.IntegralLattice.arf_reduceModTwo_quadraticForm_typeE₈RootLattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/TypeE/Arf.html#TauCeti.IntegralLattice.arf_reduceModTwo_quadraticForm_typeE₈RootLattice)).
- **Arf classification over finite fields of characteristic two**: two nondegenerate forms have the same absolute-trace Arf invariant exactly when their orthogonal sum has a quadratic Lagrangian. This is the roadmap's `arf_trace_classifies` ([`QuadraticMap.traceArf_eq_traceArf_iff_exists_isTotallyIsotropic_two_mul_finrank_eq_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/FiniteField.html#QuadraticMap.traceArf_eq_traceArf_iff_exists_isTotallyIsotropic_two_mul_finrank_eq_prod)).
- **Decomposition of ideal-adic completions**: for a nonzero ideal I of a Dedekind domain, lim R/Iⁿ is the product of the complete valuation rings at the primes containing I ([`Ideal.adicCompletionAlgEquivPi`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/AdicValuation/IdealCompletion.html#Ideal.adicCompletionAlgEquivPi)).

### Notable definitions and infrastructure

- The [residue parity](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/ResidueParity.html#TauCeti.WittRing.residueParity) gives the v-adic valuation, modulo two, of a Witt class's signed discriminant. It is onto, has finite support, and sends ⟨a⟩ to v(a) mod 2. It is the first usable form of the second residue.
- The [absolute-trace Arf invariant](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/Trace.html#QuadraticMap.traceArf) extends the 𝔽₂ Arf invariant to every finite field of characteristic two. A [base change of quadratic forms on free modules](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/FreeBaseChange.html#QuadraticForm.freeBaseChange), which does not need 2 to be invertible, gives the [extension-degree law](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/BaseChange.html#QuadraticForm.trace_sum_mul_freeBaseChange_eq_finrank_smul).
- [Inverting units modulo I does not change the I-adic completion](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Localization/Basic.html#AdicCompletion.mapₐ_ofId_bijective_of_isLocalization). This is the general form of §2.1's statement that inverting nondyadic primes leaves C unchanged.

### Roadmap coverage

- **Layer 4 is partial.** §4.1 and §4.2 are done. §4.3 has the 16-element kernel of the residue on W(ℚ₂). The identification of that kernel with Ws(ℤ₂), the quadratic image c+4u, and A(ℤ)=0 remain.
- **Layer 0 is partial.** §0.4 has its classification, basis independence, hyperbolic normal form and scalar-extension law, but not the descent to Wq(k) or the isomorphism Wq(k)≃ℤ/2. §0.3 has only its ℤ/2-valued parity form, with finite support and the rank-one formulas. Searching the tree finds no polarisation map on Witt groups and no integral Witt injection, so §§0.1–0.2 are untouched.
- **Layer 2 is partial.** §2.1's decomposition holds for any nonzero ideal, and general forms of several of its API items exist: localization invariance, and the zero completion when 2 is a unit. Nothing in the tree packages them as one statement about (2). §§2.2–2.5, fracture and quadratic rigidity, are untouched.
- **Layers 1, 3 and 5 are untouched.**

## The frontier

- **Ws(ℤ₂) and A(ℤ)=0 (§4.3).** The residue kernel is computed. What remains is an integral symmetric Witt group of ℤ₂ that injects into W(ℚ₂) onto that kernel (§0.2), together with the image c+4u of Wq(ℤ₂), which needs complete quadratic rigidity (§2.4).
- **The full second residue (§0.3).** Upgrade the parity map to ∂ₚ:Ws(K)→Ws(kₚ;lₚ) with its residue line and uniformizer-change rule. Parity loses the unit square class at odd primes (at 3, ∂⟨6⟩=⟨2⟩), and Layer 1 needs the full map.
- **Wq(k)≃ℤ/2 for finite k of characteristic two.** This needs a quadratic Witt carrier in characteristic two. [Witt cancellation over every field](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Nonsingular.html#TauCeti.equivalent_of_equivalent_prod_of_nondegenerate_polarBilin) and Witt decomposition in every characteristic are now in the tree to support it.
- **Polarisation and the integral Witt injection (§§0.1–0.2).** These are the entry point for Layers 1 and 3 and for A(R). The polar pairing of an integral quadratic lattice exists at the level of forms, but no map on Witt groups does.
- **Unramified restriction (§5.3).** The general inputs exist. For a quadratic extension by √a, the [Witt kernel is the ideal generated by ⟨1,−a⟩](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/QuadraticExtension.html#TauCeti.WittRing.ker_baseChange_quadraticExtension), and Scharlau transfer identifies the cokernel with the annihilator of that class. What remains is the specialisation to ℚ₂(√−3), giving kernel (c) and cokernel ann(c), and its use in Layer 5.
