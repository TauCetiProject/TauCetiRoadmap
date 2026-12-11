<!--tauceti-status:v1 {"roadmap":"FormalConnectionsOpers","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the ! tensor completion; Aut(O) = G_m ⋉ Aut⁺(O); relative Tate modules, lattices, completed base change and descent (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"form/vector-field equivalence, differential operators and principal parts, the flatness criterion, analytification on fixed models","state":"partial"},{"id":"Layer 3","remaining":"BCH form of exp_N and finite-jet equivalences; ind-affine colimit and module descent over R((t)); Lie(LG); Loc_G(D×) and the torsor comparison","state":"partial"},{"id":"Layer 3A","remaining":"surjectivity of the coset comparison (polynomial factorization) and its P¹ torsor lane; §§3A.3–3A.7","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the lattice estimate of §6.2; the Frenkel–Zhu oper reduction theorem; §§6.3–6.5","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"a71749f6b4ce721f81a70d40b3d943ff4a498590c3f14f240b6d71fec10f8606","roadmap":"FormalConnectionsOpers","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: FormalConnectionsOpers

This file documents the status of the FormalConnectionsOpers roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Proved so far: the regular horizontal trivialization of pole-free formal connections, the cyclic-vector theorem with its `GL_n` oper-flag form, and the congruence exponential of the positive loop group. Formal and polynomial loop groups and the gauge groupoid are partly built, so Layers 1, 2, 3, 3A and 6 are partial. Nothing has landed for intrinsic opers, the Drinfeld–Sokolov normal form, the Poisson structure or the isomonodromy groupoid (Layers 4, 5, 7 and 8).

### Named results

- **Regular connections are determined by their fibre at the origin**: over a `ℚ`-algebra `R`, possibly nonreduced, taking the constant term is a bijection from the gauge transformations in `GL_n(R[[t]])` carrying `d + A dt` to `d + B dt` onto `GL_n(R)` (`PowerSeries.matrixGauge_constantCoeff_bijective`).
- **`GL_n` oper reduction over a differential field**: in characteristic zero, with a nonzero derivation, every finite-dimensional differential module has an oper flag ([`exists_isOperFlag`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/OperFlag.html#TauCeti.exists_isOperFlag)). Oper flags are exactly the flags of iterates of cyclic vectors, unique up to a unit; the proof rests on the cyclic-vector theorem ([`exists_cyclicVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/CyclicVector.html#TauCeti.exists_cyclicVector)).
- **The congruence exponential**: for a commutative `ℚ`-algebra `R` and `N ≥ 1`, `exp δ = ∑ δⁿ/n!` is a bijection from `tᴺ𝔤_R[[t]]` onto `K_N(R)` ([`congruenceLoopExpEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Exponential.html#TauCeti.HopfAlgebra.congruenceLoopExpEquiv)). It is natural in `R` and compatible in `N`.
- **The positive loop group is affine, presented by jets**: the directed colimit of the jet Hopf algebras has `G(R[[t]])` as its group of points ([`positiveLoopPointsMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Jet.html#TauCeti.HopfAlgebra.positiveLoopPointsMulEquiv)). For `𝔾ₐ` this coordinate ring is a polynomial ring in the arc coefficients.
- **Coefficient descent for loops**: along a faithfully flat `R → S`, loops over `R` are exactly the loops over `S` whose two pullbacks to `S ⊗_R S` agree ([`loopFaithfullyFlatDescentMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Descent.html#TauCeti.HopfAlgebra.loopFaithfullyFlatDescentMulEquiv)).

### Notable definitions and infrastructure

- **The gauge groupoid** ([`GaugeGroupoid`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/Groupoid.html#Derivation.GaugeGroupoid)): the action groupoid of the gauge action [`pointGauge`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge.html#Derivation.pointGauge), with base change. Isomorphism classes are gauge orbits, automorphisms are stabilizers, and infinitesimal automorphisms form `ker ∇_ad`. This is what `Loc_G(D×)` will stackify.
- **Polynomial loop groups** ([`polynomialLoopGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Polynomial.html#TauCeti.HopfAlgebra.polynomialLoopGroup)): `G(R[t, t⁻¹])` and `G(R[t])`, with injective natural maps to formal loops. The coset comparison `G(R[t, t⁻¹])/G(R[t]) → G(R((t)))/G(R[[t]])` is injective, the half of the factorization problem that needs no torsors.
- **Coordinate changes on loop groups** ([`loopSemidirectProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/CoordinateAction/SemidirectProduct.html#TauCeti.HopfAlgebra.loopSemidirectProduct)): the group functor `Aut(O)` acts naturally on `LG` and `L⁺G`, preserving congruence subgroups and pole bounds, and the semidirect products `LG ⋊ Aut(O)` are group functors, as §6.3 requires.

### Roadmap coverage

- **Layer 1 is partial.** Relative substitution, the chain rule, residue invariance and the `Aut(O)` group functor are in place. The `!` tensor completion, the splitting `Aut(O) = 𝔾_m ⋉ Aut⁺(O)` and all of §1.3 have not been established.
- **Layer 2 is partial.** The first main theorem and the matrix gauge calculus are proved, and module connections can be evaluated along derivations. Still missing are the form/vector-field equivalence, differential operators, the flatness criterion and §2.4's analytification.
- **Layer 3 is partial.** §3.1 is done except for the Baker–Campbell–Hausdorff form of `exp_N` and the finite-jet equivalences. §3.2 has the affine pole-bounded pieces and descent for loops, but not the colimit presentation, module descent over `R((t))` or `Lie(LG)`. §3.3 is done, including the infinitesimal gauge action. §3.4 has the gauge groupoid, its base change and its stabilizers, but not `Loc_G(D×)` or the torsor comparison.
- **Layer 3A is partial.** §3A.1 is done, and §3A.2 has injectivity of the coset comparison only. §§3A.3–3A.7 are untouched.
- **Layer 6 is partial.** §6.2 is done apart from the lattice estimate. §6.1 and §§6.3–6.5 are not established.
- **Layers 4, 5, 7 and 8 are untouched.**

## The frontier

- **`Loc_G(D×)` (§3.4)**: the stackification of the gauge groupoid, the comparison with torsors with relative connection, and the deformation complex. It needs §3.2's coefficient descent for connections.
- **The full congruence exponential (§3.1)**: `exp_N` must intertwine the Baker–Campbell–Hausdorff law with the group law of `K_N`, and the finite-jet equivalences `K_N/K_M` are still to come.
- **The lattice estimate (§6.2)**: `[∇⁻¹(L) : L] ≤ 0` over `ℂ((t))`, which would complete §6.2. The general Frenkel–Zhu theorem needs Layer 4's intrinsic opers.
- **Polynomial loop factorization (§3A.2)**: surjectivity of the coset comparison, `formalLoop_eq_polynomial_mul_positive` in `Suggested.lean`. It needs the `ℙ¹` torsor-triviality lane, of which nothing has landed.
- **Ind-affine `LG` and `Lie(LG)` (§3.2)**: the colimit of pole-bounded pieces, its independence of the generators, and descent of finite projective `R((t))`-modules, which needs §1.3. `Lie(LG) = 𝔤((t))` is now within reach through dual-number points.
