<!--tauceti-status:v1 {"roadmap":"FormalConnectionsOpers","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the infinitesimal action on λ-forms; the ! tensor completion; relative Tate modules, lattices, completed base change and descent (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"form/vector-field equivalence, principal parts and the Atiyah sequence, the flatness criterion, analytification on fixed models","state":"partial"},{"id":"Layer 3","remaining":"BCH form of exp_N and finite-jet equivalences; ind-affine colimit and module descent over R((t)); bracket on Lie(LG); Loc_G(D×) and the torsor comparison","state":"partial"},{"id":"Layer 3A","remaining":"surjectivity of the coset comparison and its P¹ torsor lane; §3A.3; root bounds and sheaf quotients of §§3A.4–3A.5; §§3A.6–3A.7","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the lattice estimate of §6.2; the Frenkel–Zhu oper reduction theorem; §§6.3–6.5","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d4094462618b99dcdebc19f07aa406104f2542e57aa412336a5ee0f029ce3557","roadmap":"FormalConnectionsOpers","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: FormalConnectionsOpers

This file documents the status of the FormalConnectionsOpers roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several results are proved: the regular horizontal trivialization, the cyclic-vector theorem with its `GL_n` oper-flag form, the congruence exponential, the splitting `Aut(O) = 𝔾ₘ ⋉ Aut⁺(O)`, and the rank-one classification of connections on the punctured disc over integral `ℚ`-algebras. Layers 1, 2, 3, 3A and 6 are partial. Nothing has landed for intrinsic opers, the Drinfeld–Sokolov normal form, the Poisson structure or the isomonodromy groupoid (Layers 4, 5, 7 and 8).

### Named results

- **The rank-one classification on the punctured disc**: over an integral domain that is a `ℚ`-algebra, `d + a dt` and `d + a′ dt` are gauge-isomorphic for `𝔾ₘ` exactly when they have the same irregular part and residues differing by an integer ([`isIsomorphic_gaugeGroupoid_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/MultiplicativeGroup/Gauge.html#TauCeti.MultiplicativeGroup.isIsomorphic_gaugeGroupoid_iff)).
- **Regular connections are determined by their fibre at the origin**: over a `ℚ`-algebra `R`, possibly nonreduced, taking the constant term is a bijection from the gauge transformations in `GL_n(R[[t]])` carrying `d + A dt` to `d + B dt` onto `GL_n(R)` ([`matrixGauge_constantCoeff_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Matrix/Gauge.html#PowerSeries.matrixGauge_constantCoeff_bijective)).
- **`GL_n` oper reduction over a differential field**: in characteristic zero, with a nonzero derivation, every finite-dimensional differential module has an oper flag ([`exists_isOperFlag`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/OperFlag.html#TauCeti.exists_isOperFlag)). The proof rests on the cyclic-vector theorem ([`exists_cyclicVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/CyclicVector.html#TauCeti.exists_cyclicVector)).
- **The congruence exponential**: for a commutative `ℚ`-algebra `R` and `N ≥ 1`, `exp δ = ∑ δⁿ/n!` is a bijection from `tᴺ𝔤_R[[t]]` onto `K_N(R)`, natural in `R` and compatible in `N` ([`congruenceLoopExpEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Exponential.html#TauCeti.HopfAlgebra.congruenceLoopExpEquiv)).
- **The structure of `Aut(O)`**: every formal coordinate is uniquely a homothety followed by a strict coordinate, naturally in the coefficients ([`semidirectProductMulEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Coordinate/SemidirectProduct.html#TauCeti.FormalCoordinate.semidirectProductMulEquiv)). The congruence filtration of `Aut⁺(O)` is central and separated, and its graded pieces are the additive group of `R`.

### Notable definitions and infrastructure

- **The gauge groupoid** ([`GaugeGroupoid`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/Groupoid.html#Derivation.GaugeGroupoid)) is the action groupoid of the gauge action, with base change. Its isomorphism classes are gauge orbits, its automorphisms are stabilizers, and its arrows now satisfy faithfully flat descent ([`gaugeGroupoidHomFaithfullyFlatDescentEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/GaugeGroupoid.html#TauCeti.HopfAlgebra.gaugeGroupoidHomFaithfullyFlatDescentEquiv)).
- **`Lie(LG)` by dual-number points** ([`tensorAddEquivLoopTangentKer`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/LieAlgebra.html#TauCeti.HopfAlgebra.tensorAddEquivLoopTangentKer)): for finite projective cotangent space, `R((t)) ⊗ 𝔤` is identified with the kernel of `LG(R[ε]) → LG(R)`, and differentials of group morphisms are computed the same way.
- **Polynomial loop groups** ([`polynomialLoopGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Polynomial.html#TauCeti.HopfAlgebra.polynomialLoopGroup)): `G(R[t, t⁻¹])` and `G(R[t])`, with an injective comparison of coset spaces into `G(R((t)))/G(R[[t]])`.

### Roadmap coverage

- **Layer 1 is partial.** Relative substitution, the chain rule and residue invariance are in place, and §1.2 now has the group functor `Aut(O)` with its splitting `𝔾ₘ ⋉ Aut⁺(O)`. A search did not find §1.2's infinitesimal action on `λ`-forms. The `!` tensor completion and all of §1.3 have not been established.
- **Layer 2 is partial.** The first main theorem and the matrix gauge calculus are proved. A search found no form/vector-field equivalence, principal parts or Atiyah sequence, flatness criterion, or §2.4 analytification.
- **Layer 3 is partial.** §3.1 lacks only the Baker–Campbell–Hausdorff law for `exp_N` and the finite-jet equivalences. §3.2 has affine pole-bounded pieces, descent for loops and `Lie(LG)` as a module. It lacks the bracket comparison, the colimit presentation and module descent over `R((t))`. §3.3 is done. §3.4 has the gauge groupoid with descent of arrows and the rank-one classification, but not `Loc_G(D×)`, the torsor comparison or the deformation complex.
- **Layer 3A is partial.** §3A.1 is done, and §3A.2 has injectivity of the coset comparison only. The index also holds the formal Iwahori `ev₀⁻¹(B)` in `L⁺G` ([`positiveLoopPreimage`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Preimage.html#TauCeti.HopfAlgebra.positiveLoopPreimage)) and closed transitions between `GL_n` lattice charts, first pieces of §§3A.4–3A.5. No §3A.3 translation lattice, root bounds or sheaf quotients were found.
- **Layer 6 is partial.** §6.2 is done apart from the lattice estimate. §6.1 and §§6.3–6.5 are not established.
- **Layers 4, 5, 7 and 8 are untouched.**

## The frontier

- **`Loc_G(D×)` (§3.4)**: still missing are descent of connections themselves, the stackification, the comparison with torsors carrying a relative connection, and the deformation complex `[𝔤((t)) → 𝔤((t)) dt]`.
- **The bracket on `Lie(LG)` (§3.2)**: the module identification `R((t)) ⊗ 𝔤 ≃ ker(LG(R[ε]) → LG(R))` must be shown to carry the convolution tangent bracket to `[x ⊗ f, y ⊗ g] = [x, y] ⊗ fg`.
- **The full congruence exponential (§3.1)**: `exp_N` must intertwine the Baker–Campbell–Hausdorff law with the group law of `K_N`, and the finite-jet equivalences `K_N/K_M` are still needed.
- **The lattice estimate (§6.2)**: `[∇⁻¹(L) : L] ≤ 0` over `ℂ((t))` would complete §6.2. The general Frenkel–Zhu theorem needs Layer 4's intrinsic opers.
- **Polynomial loop factorization (§3A.2)**: surjectivity of the coset comparison, `formalLoop_eq_polynomial_mul_positive` in `Suggested.lean`. It needs the `ℙ¹` torsor-triviality lane.
