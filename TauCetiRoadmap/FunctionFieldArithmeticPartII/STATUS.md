<!--tauceti-status:v1 {"roadmap":"FunctionFieldArithmeticPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"framed root coordinates, normalization covers, chart-point groupoids, kernel/cokernel coordinate equivalences, local normalized coordinates (§1.111)","state":"partial"},{"id":"Layer 2","remaining":"root stacks over algebraic stacks, fpqc descent and stackification, algebraicity, coarse space, Deligne–Mumford locus","state":"partial"},{"id":"Layer 3","remaining":"coaction and Hopf structure on the factorial charts, coinvariants of C_A(f), torsor towers, the infinite root stack","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"0b56917774af3dd8bb749e245b9d9aadaf362ef976df3236ba05a9998f35ac2f","roadmap":"FunctionFieldArithmeticPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FunctionFieldArithmeticPartII

This file documents the status of the FunctionFieldArithmeticPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine algebra of finite roots is in place over an arbitrary commutative ring: the μ_n-coaction on A[t]/(tⁿ − f), the sharp comparison criteria and the invariants. The factorial colimit C_A(f) exists with its universal property. Layers 1–3 are each partial, since nothing about framed coordinates, descent, stacks or torsors has landed yet. The geometric class field theory half, Layers 4–10, has not begun.

### Named results

- **The sharp bijectivity criterion for the root action comparison.** The coordinate map B ⊗_A B → A[h]/(hⁿ − 1) ⊗_A B of μ_n × Spec B → Spec B ×_A Spec B, where B = A[t]/(tⁿ − f), is bijective exactly when n = 1 or f is a unit; invertibility of n plays no role ([`rootChartComparison_bijective_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartComparison_bijective_iff)).
- **The sharp injectivity criterion.** The same map is injective exactly when n = 1 or multiplication by f is injective on A, so A = ℤ, n = 2, f = 2 is injective but not surjective ([`rootChartComparison_injective_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartComparison_injective_iff)).
- **Invariants of the affine root chart.** For n ≠ 0, an element of A[t]/(tⁿ − f) is fixed by the coaction exactly when it is a constant from A. This holds even when the characteristic divides n or A has nilpotents ([`rootChartCoaction_eq_includeRight_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartCoaction_eq_includeRight_iff)).
- **The universal property of the factorial root chart.** A system of elements r_i with r_0 = f and r_{i+1}^{i+2} = r_i gives a unique A-algebra map out of C_A(f) = colim A[t]/(t^((i+1)!) − f). Each finite chart embeds into C_A(f), so nilpotents survive ([`factorialRootChart.lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.lift)).
- **Injectivity of the finite rational character map.** The map A[h]/(hⁿ − 1) → A[ℚ/ℤ] with h ↦ e_[1/n] is injective over every commutative ring. It is compatible with the transitions ([`rootChartRatCharacter_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/RootChart.html#TauCeti.RootsOfUnityGroup.rootChartRatCharacter_injective)).

### Notable definitions and infrastructure

- **The root-chart coaction** t ↦ h ⊗ t of the coordinate ring of μ_n on A[t]/(tⁿ − f) ([`rootChartCoaction`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartCoaction)). Its diagonal character coordinates drive both the comparison criteria and the invariant computation.
- **The identification of A[h]/(hⁿ − 1) with the group algebra A[ℤ/n]** ([`RootsOfUnityGroup.rootChartEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/RootChart.html#TauCeti.RootsOfUnityGroup.rootChartEquiv)). It carries the Hopf structure to the polynomial coordinates, and through it the finite charts map to A[ℚ/ℤ].
- **Divisibility transitions** A[t]/(tⁿ − f) → A[t]/(t^N − f) for n ∣ N, sending t to t^(N/n) ([`rootChartTransition`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartTransition)). They are injective and compose, which makes the factorial colimit possible. The existing Kummer covers and standard tame covers now use them.

### Roadmap coverage

- **Layer 1** is partial. The coaction-and-comparison strand is complete: Euclidean reduction of root powers, the coaction with its counit and coassociativity laws, the action comparison, its weighted permutation formula, and the sharp injectivity, surjectivity and bijectivity criteria. Nothing has landed for framed root coordinates, normalization covers, chart-point groupoids, the kernel and cokernel coordinate equivalences, or local normalized affine coordinates for an arbitrary root.
- **Layer 2** is partial. The invariant computation for an affine chart (§§2.2–2.3) is done. Root stacks over algebraic stacks, fpqc descent, stackification, algebraicity, the coarse space and the Deligne–Mumford locus are untouched.
- **Layer 3** is partial. Done so far: the affine divisibility transitions, the finite cyclic and ℚ/ℤ character maps, and the factorial chart colimit with injective insertions and its universal property. Not started: the divisibility colimit, the universal coaction and Hopf structure on the factorial unity-root algebra, coinvariants of C_A(f), torsor towers, the infinite root stack and the fpqc-only Kummer torsor.
- **Layers 4–10** are untouched.

## The frontier

- **Universal coaction on the factorial chart (§3.71).** Extend the finite coactions to C_A(f) through the new universal property. Then prove that its coinvariants are exactly A (§3.163). The finite invariant computation and the injective insertions are the inputs.
- **The Hopf algebra on the factorial unity-root algebra (§§3.91, 3.98, 3.107).** Assemble the finite character maps into a map from U_A to A[ℚ/ℤ], then build the bialgebra and antipode. The finite maps and their compatibility with transitions are in place.
- **The divisibility colimit (§3.32) and its comparison with the factorial colimit (§§3.59, 3.83).** The later coefficient-change and scheme comparisons require it.
- **Framed root coordinates and normalization (rest of Layer 1).** This runs up to local normalized affine coordinates for every root (§1.111). Layer 2's fpqc descent and stackification of affine action charts depend on it.
- **The graded root Picard stack (§4.1).** This opens the class field theory half. The README says that half does not use infinite roots, so it can proceed in parallel.
