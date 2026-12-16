<!--tauceti-status:v1 {"roadmap":"FunctionFieldArithmeticPartII","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"framed root coordinates, normalization covers, chart-point groupoids, coordinate equivalences, local normalized coordinates (§1.111)","state":"partial"},{"id":"Layer 2","remaining":"root stacks over algebraic stacks, fpqc descent and stackification, algebraicity, coarse space, Deligne–Mumford locus","state":"partial"},{"id":"Layer 3","remaining":"coefficient change, positive-divisibility coaction, convolution points vs coherent roots of unity, fpqc torsor towers and quotient, infinite root stack","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"54991fcb9bf4346df0bcaa4d3f5f676782abe1962d184b8c58a2f2de729544b8","roadmap":"FunctionFieldArithmeticPartII","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: FunctionFieldArithmeticPartII

This file documents the status of the FunctionFieldArithmeticPartII roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine algebra of roots, finite and infinite, works over an arbitrary commutative ring. It covers the μ_n-coaction on A[t]/(tⁿ − f) with its sharp comparison criteria, the factorial and divisibility colimits, and the universal coaction with invariants equal to A. The unity-root algebra C_A(1) is now a cocommutative Hopf algebra isomorphic to A[ℚ/ℤ] as a bialgebra. Layers 1–3 are each partial, because nothing about framed coordinates, coefficient change, descent, torsors or stacks has landed. Layers 4–10, the geometric class field theory half, have not begun.

### Named results

- **The sharp comparison criteria for the finite root action.** The coordinate map B ⊗_A B → A[h]/(hⁿ − 1) ⊗_A B of μ_n × Spec B → Spec B ×_A Spec B, with B = A[t]/(tⁿ − f), is bijective exactly when n = 1 or f is a unit ([`rootChartComparison_bijective_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartComparison_bijective_iff)). It is injective exactly when n = 1 or f is a nonzerodivisor ([`rootChartComparison_injective_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartComparison_injective_iff)).
- **Invariants of the infinite root chart.** An element of the factorial root chart C_A(f) is coinvariant for the rational-character coaction exactly when it is a constant from A, with nilpotents, torsion and f = 0 allowed ([`ratCharacterCoaction_eq_includeRight_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.ratCharacterCoaction_eq_includeRight_iff)). So the invariant subalgebra is A ([`invariantEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.invariantEquiv)).
- **The unity-root Hopf algebra is the group algebra of ℚ/ℤ.** The map C_A(1) → A[ℚ/ℤ] with h_i ↦ e_[1/(i+1)!] is an isomorphism of bialgebras over every commutative ring ([`ratCharacterBialgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.ratCharacterBialgEquiv)), for the cocommutative [Hopf structure](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.hopfAlgebra) with comultiplication h_i ↦ h_i ⊗ h_i and root-inverting antipode.
- **Divisibility and factorial root charts agree.** The colimit of A[t]/(tⁿ − f) over all positive n ordered by divisibility is isomorphic to the factorial colimit, since factorials are cofinal ([`equivFactorialRootChart`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/DivisibilityColimit.html#TauCeti.divisibilityRootChart.equivFactorialRootChart)).
- **The universal property of the factorial root chart.** A compatible system of roots r_i, with r_0 = f and r_{i+1}^{i+2} = r_i, gives a unique A-algebra map out of C_A(f) ([`factorialRootChart.lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.lift)).

### Notable definitions and infrastructure

- **The universal coaction on the factorial chart** u_i ↦ h_i ⊗ u_i of C_A(1) on C_A(f) ([`coaction`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.coaction)). It satisfies the counit and coassociativity laws, and the D(ℚ/ℤ)-quotient will be built from it.
- **The bundled bialgebra on C_A(1)** ([`bialgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.bialgebra)). It makes the convolution monoid of B-points of lim μ_n available, and on those points the [convolution product multiplies root values](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.convMul_apply_root). This is the input for representing coherent roots of unity.
- **The finite root-chart coaction** t ↦ h ⊗ t on A[t]/(tⁿ − f) ([`rootChartCoaction`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartCoaction)), with A[h]/(hⁿ − 1) identified with A[ℤ/n] ([`rootChartEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/RootChart.html#TauCeti.RootsOfUnityGroup.rootChartEquiv)). Its character coordinates drive the comparison criteria and the invariant computations.

### Roadmap coverage

- **Layer 1** is partial. The coaction-and-comparison strand is complete. The tree index has nothing for framed root coordinates, normalization covers, chart-point groupoids, the coordinate equivalences, or local normalized coordinates.
- **Layer 2** is partial. Only the affine invariant computation (§§2.2–2.3) is done. Root stacks over algebraic stacks, fpqc descent, stackification, algebraicity, the coarse space and the Deligne–Mumford locus are untouched.
- **Layer 3** is partial. Its affine-algebra core over a fixed coefficient ring is in place: both colimits and their comparison, the universal coaction, the Hopf algebra C_A(1) with cocommutativity (§§3.87, 3.98, 3.107), the infinite character isomorphism, the convolution formulas on roots (§§3.109–3.110), and infinite invariants. Still missing are coefficient change of the colimits, the coaction over positive divisibilities, the convolution-point comparison with coherent roots of unity, the torsor towers and fpqc quotient, and the infinite root stack.
- **Layers 4–10** are untouched.

## The frontier

- **Convolution points and coherent roots of unity (§§3.88, 3.127, 3.131).** The Hopf structure and the convolution formulas on roots are now available. What remains is the multiplicative equivalence between convolution points of C_A(1) and coherent unit families, and the commutativity it implies.
- **Coefficient change and the positive-divisibility coaction (§§3.79, 3.99, 3.108, 3.116, 3.138).** Transport the coaction, counit, antipode and invariants along A → A′, and across the divisibility–factorial isomorphism.
- **The infinite fpqc torsor and quotient (§§3.29, 3.34, 3.53).** Build the Kummer torsor tower and the affine quotient equivalence. The invariant computation is the key input already in place.
- **Framed root coordinates and normalization (rest of Layer 1, through §1.111).** Layer 2's fpqc descent and affine stackification depend on it.
- **The graded root Picard stack (§4.1).** This opens the class field theory half. That half does not use infinite roots, so it can proceed in parallel.
