<!--tauceti-status:v1 {"roadmap":"FunctionFieldArithmeticPartII","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"framed root coordinates, normalization covers, chart-point groupoids, coordinate equivalences, local normalized coordinates (through §1.113)","state":"partial"},{"id":"Layer 2","remaining":"root stacks over algebraic stacks, fpqc descent and stackification, algebraicity, coarse space, Deligne–Mumford locus","state":"partial"},{"id":"Layer 3","remaining":"coefficient change, positive-divisibility coaction, convolution points vs coherent roots of unity, fpqc torsor towers and quotient, infinite root stack","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"every milestone; only the unit identity u = w/σw used in §10.19 exists","state":"untouched"}],"readme_sha":"14c2e737a461266689741ba18fbe429433d9a135d31530e8dfa8fd7f8b975ea7","roadmap":"FunctionFieldArithmeticPartII","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: FunctionFieldArithmeticPartII

This file documents the status of the FunctionFieldArithmeticPartII roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine algebra of roots, finite and infinite, works over an arbitrary commutative ring. It covers the μ_n-coaction on A[t]/(tⁿ − f) with its sharp comparison criteria, the factorial and divisibility colimits, the universal coaction with invariants equal to A, and the unity-root algebra C_A(1) as a cocommutative Hopf algebra isomorphic to A[ℚ/ℤ]. Layers 1–3 are each partial, with no framed coordinates, coefficient change, descent, torsors or stacks. Layers 4–10, the geometric class field theory half, have no milestone proved. The only work there so far is the unit identity behind local Hilbert 90.

### Named results

- **The sharp comparison criteria for the finite root action.** The coordinate map B ⊗_A B → A[h]/(hⁿ − 1) ⊗_A B of μ_n × Spec B → Spec B ×_A Spec B, with B = A[t]/(tⁿ − f), is bijective exactly when n = 1 or f is a unit ([`rootChartComparison_bijective_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartComparison_bijective_iff)). It is injective exactly when n = 1 or f is a nonzerodivisor ([`rootChartComparison_injective_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartComparison_injective_iff)).
- **Invariants of the infinite root chart.** An element of the factorial root chart C_A(f) is coinvariant for the rational-character coaction exactly when it is a constant from A ([`ratCharacterCoaction_eq_includeRight_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.ratCharacterCoaction_eq_includeRight_iff)). So the invariant subalgebra is A ([`invariantEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.invariantEquiv)).
- **The unity-root Hopf algebra is the group algebra of ℚ/ℤ.** The map C_A(1) → A[ℚ/ℤ] with h_i ↦ e_[1/(i+1)!] is an isomorphism of bialgebras over every commutative ring ([`ratCharacterBialgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.ratCharacterBialgEquiv)). The Hopf structure is the cocommutative [one](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.hopfAlgebra) with comultiplication h_i ↦ h_i ⊗ h_i and an antipode that inverts every root.
- **Divisibility and factorial root charts agree.** The divisibility colimit of the A[t]/(tⁿ − f) is isomorphic to the factorial one, since factorials are cofinal ([`equivFactorialRootChart`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/DivisibilityColimit.html#TauCeti.divisibilityRootChart.equivFactorialRootChart)).
- **The universal property of the factorial root chart.** A compatible system of roots r_i, with r_0 = f and r_{i+1}^{i+2} = r_i, gives a unique A-algebra map out of C_A(f) ([`factorialRootChart.lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.lift)).

### Notable definitions and infrastructure

- **The universal coaction on the factorial chart** u_i ↦ h_i ⊗ u_i of C_A(1) on C_A(f) ([`coaction`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.coaction)). The D(ℚ/ℤ)-quotient will be built from it.
- **The bundled bialgebra on C_A(1)** ([`bialgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.bialgebra)). It provides the convolution monoid of B-points of lim μ_n, on which the [convolution product multiplies root values](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.convMul_apply_root).
- **The norm-one quotient identity.** For a ring endomorphism σ, a unit u with σ(u)·u = 1 and w = 1 + u invertible, [w/σ(w) = u](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Involution.html#Units.div_map_eq_of_apply_mul_self_eq_one). It is the branch-point computation of local Hilbert 90 (§10.19).

### Roadmap coverage

- **Layer 1** is partial. The coaction-and-comparison strand is complete. The tree index has nothing for framed root coordinates, normalization covers, chart-point groupoids, the coordinate equivalences, or local normalized coordinates (through §1.113).
- **Layer 2** is partial. Only the affine invariant computation (§§2.2–2.3) is done. Root stacks over algebraic stacks, fpqc descent, stackification, algebraicity, the coarse space and the Deligne–Mumford locus are untouched.
- **Layer 3** is partial. Its affine-algebra core over a fixed coefficient ring is in place. That core comprises both colimits, the universal coaction, the Hopf algebra C_A(1) (§§3.87, 3.98, 3.107), the convolution formulas on roots, and the infinite invariants. Still missing are coefficient change, the coaction over positive divisibilities, the comparison of convolution points with coherent roots of unity, the torsor towers and fpqc quotient, and the infinite root stack.
- **Layers 4–10** have no milestone proved and count as untouched. In Layer 10 only the unit identity used in §10.19 exists. The sheaf-level Hilbert 90 and everything it needs, including §10.15, are absent.

## The frontier

- **Convolution points and coherent roots of unity (§§3.88, 3.127, 3.131).** What remains is the multiplicative equivalence between convolution points of C_A(1) and coherent unit families, and the commutativity it implies.
- **Coefficient change and the positive-divisibility coaction (§§3.79, 3.99, 3.108, 3.116, 3.138).** The coaction, counit, antipode and invariants must be transported along A → A′ and across the divisibility–factorial isomorphism.
- **The infinite fpqc torsor and quotient (§§3.29, 3.34, 3.53).** This means building the Kummer torsor tower and the affine quotient equivalence. The invariant computation, a key input, is already in place.
- **Local Hilbert 90 with root normalization (§10.19).** The ring identity u = w/σw is done. The étale-sheaf statement remains. It needs the étale-local surjectivity of the root norm (§10.15).
- **The graded root Picard stack (§4.1).** This opens the class field theory half, which does not use infinite roots and can proceed in parallel.
