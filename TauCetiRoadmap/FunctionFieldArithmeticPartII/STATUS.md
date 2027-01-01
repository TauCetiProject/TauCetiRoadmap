<!--tauceti-status:v1 {"roadmap":"FunctionFieldArithmeticPartII","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"framed root coordinates, normalization covers, root objects, chart-point groupoids, local normalized coordinates (through §1.113)","state":"partial"},{"id":"Layer 2","remaining":"root stacks over algebraic stacks, fpqc descent and stackification, algebraicity, coarse space, Deligne–Mumford locus","state":"partial"},{"id":"Layer 3","remaining":"commutativity of convolution points, coefficient change, positive-divisibility coaction, fpqc torsor towers and quotient, infinite root stack","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"torsor stack of the root-unit sheaf, §10.15, sheaf-level Hilbert 90 (§10.19), and §10.2 onward","state":"partial"}],"readme_sha":"14c2e737a461266689741ba18fbe429433d9a135d31530e8dfa8fd7f8b975ea7","roadmap":"FunctionFieldArithmeticPartII","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: FunctionFieldArithmeticPartII

This file documents the status of the FunctionFieldArithmeticPartII roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine algebra of roots, finite and infinite, is in place over an arbitrary commutative ring. This includes the Hopf algebra C_A(1) ≅ A[ℚ/ℤ], whose points are the coherent factorial roots of unity. Layers 1–3 are each partial, with no framed coordinates, coefficient change, descent, torsors or stacks. On the class field theory side, Layer 10 now has the étale root-unit sheaf and the unit identity behind local Hilbert 90. Layers 4–9 have not begun.

### Named results

- **The sharp comparison criteria for the finite root action** — with B = A[t]/(tⁿ − f), the coordinate map B ⊗_A B → A[h]/(hⁿ − 1) ⊗_A B of μ_n × Spec B → Spec B ×_A Spec B is bijective exactly when n = 1 or f is a unit ([`rootChartComparison_bijective_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartComparison_bijective_iff)). It is injective exactly when n = 1 or f is a nonzerodivisor ([`rootChartComparison_injective_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Basic.html#TauCeti.rootChartComparison_injective_iff)).
- **Invariants of the infinite root chart** — an element of the factorial root chart C_A(f) is coinvariant for the rational-character coaction exactly when it is a constant from A ([`ratCharacterCoaction_eq_includeRight_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.ratCharacterCoaction_eq_includeRight_iff)), so the invariant subalgebra is A ([`invariantEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.invariantEquiv)).
- **The unity-root Hopf algebra is the group algebra of ℚ/ℤ** — the map C_A(1) → A[ℚ/ℤ] with h_i ↦ e_[1/(i+1)!] is an isomorphism of bialgebras over every commutative ring ([`ratCharacterBialgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/FactorialRootChart.html#TauCeti.factorialRootChart.ratCharacterBialgEquiv)). The Hopf structure is [cocommutative](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.hopfAlgebra).
- **The points of lim μ_n** — for every A-algebra B, A-algebra maps C_A(1) → B correspond, naturally in B, to coherent systems of factorial roots of unity in B ([`algHomEquivFactorialRootsOfUnity`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/Limit.html#TauCeti.factorialRootChart.algHomEquivFactorialRootsOfUnity)). Convolution of points becomes multiplication of systems ([`pointsMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RootsOfUnity/Limit.html#TauCeti.factorialRootChart.pointsMulEquiv)).
- **The universal property of the factorial root chart** — a compatible system of roots r_i, with r_0 = f and r_{i+1}^{i+2} = r_i, gives a unique A-algebra map out of C_A(f) ([`factorialRootChart.lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.lift)).

### Notable definitions and infrastructure

- **The universal coaction on the factorial chart**, u_i ↦ h_i ⊗ u_i of C_A(1) on C_A(f) ([`coaction`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/RootChart/Colimit.html#TauCeti.factorialRootChart.coaction)). The D(ℚ/ℤ)-quotient will be built from it.
- **The étale root-unit sheaf** of a morphism i : R → X, the fibre product of 𝔾_m on X with the direct image of 𝔾_m on R over the n-th power map ([`rootUnitsEtale`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/RootUnits.html#AlgebraicGeometry.Scheme.Hom.rootUnitsEtale)). Its sections are the pairs (u, v) with u|_R = vⁿ, and forgetting v has kernel μ_n along R ([`rootUnitsEtaleKernelIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/RootUnits.html#AlgebraicGeometry.Scheme.Hom.rootUnitsEtaleKernelIso)). At n = 2 it is the band of the root Picard stack.
- **The norm-one quotient identity.** For a ring endomorphism σ, a unit u with σ(u)·u = 1 and w = 1 + u invertible, [w/σ(w) = u](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Involution.html#Units.div_map_eq_of_apply_mul_self_eq_one). This is the branch-point computation of local Hilbert 90 (§10.19).

### Roadmap coverage

- **Layer 1** is partial. The coaction-and-comparison strand is complete. Framed root coordinates, normalization covers, root objects and local normalized coordinates (through §1.113) are absent.
- **Layer 2** is partial. Only the affine invariant computation (§§2.2–2.3) is done; root stacks, descent, algebraicity and the coarse space are untouched.
- **Layer 3** is partial. The affine core over a fixed coefficient ring is in place: both colimits and their agreement, the universal coaction, the Hopf algebra C_A(1), the infinite invariants, and now the point comparison (§§3.6, 3.88, 3.127). The following are missing: the commutativity of convolution points (§3.131), coefficient change, the coaction over positive divisibilities, the torsor towers and fpqc quotient, and the infinite root stack.
- **Layer 10** is partial. The sheaf of §10.1 and its section formula (§10.3) exist, as does the unit identity of §10.19. The torsor stack, the sheaf-level Hilbert 90, §10.15 and every later milestone are absent.
- **Layers 4–9** are untouched.

## The frontier

- **Commutativity of unity-root convolution points (§3.131).** It is immediate from the point comparison; only the statement is missing.
- **Coefficient change and the positive-divisibility coaction (§§3.79, 3.99, 3.108, 3.116, 3.138).** The coaction, counit, antipode and invariants must be carried along A → A′ and across the divisibility–factorial isomorphism.
- **The infinite fpqc Kummer torsor and quotient (§§3.29, 3.34, 3.53).** The torsor tower and the affine quotient equivalence remain; their key inputs are done.
- **The graded root Picard stack (§4.1) and the torsor side of §10.1.** The root-unit sheaf exists, but its torsor stack has not been identified with Pic_X^√R, which needs §4.1.
- **Local Hilbert 90 with root normalization (§10.19).** The ring identity u = w/σw is done. The étale-sheaf statement remains, and it needs the étale-local surjectivity of the root norm (§10.15).
