<!--tauceti-status:v1 {"roadmap":"FormalConnectionsOpers","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the ! tensor completion; relative Tate modules, lattices, completed base change and descent (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"Bianchi; principal parts and the Atiyah sequence; sheaf and torsor versions; analytification on fixed models","state":"partial"},{"id":"Layer 3","remaining":"BCH form of exp_N and finite-jet equivalences; colimit and module descent over R((t)); bracket on Lie(LG); Loc_G(D×) and the torsor comparison","state":"partial"},{"id":"Layer 3A","remaining":"surjectivity of the coset comparison; normalizer quotient Y ⋊ W of §3A.3; root bounds and sheaf quotients of §§3A.4–3A.5; §§3A.6–3A.7","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the oper identification of Fun Op(D×), completed coefficient modules and universal connection; §§5.1, 5.3–5.4","state":"partial"},{"id":"Layer 6","remaining":"the lattice estimate of §6.2; the Frenkel–Zhu oper reduction theorem; §§6.3–6.5","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d4094462618b99dcdebc19f07aa406104f2542e57aa412336a5ee0f029ce3557","roadmap":"FormalConnectionsOpers","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: FormalConnectionsOpers

This file documents the status of the FormalConnectionsOpers roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic foundations are well advanced: the regular horizontal trivialization, the flatness criterion, `GL_n` oper reduction, the congruence exponential and the rank-one classification are proved. Layers 1, 2, 3, 3A, 5 and 6 are partial. Nothing has landed for intrinsic opers and the Drinfeld–Sokolov normal form (Layer 4), the Poisson structure (Layer 7) or the isomonodromy groupoid (Layer 8).

### Named results

- **The flatness criterion**: when the Kähler differentials are projective, a connection has zero curvature exactly when it preserves brackets of derivations ([`isIntegrable_iff_isFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Integrable.html#TauCeti.ModuleConnection.isIntegrable_iff_isFlat)), via Katz's formula `F_∇(D, E) = [∇_D, ∇_E] − ∇_[D,E]`.
- **The rank-one classification on the punctured disc**: over an integral domain that is a `ℚ`-algebra, `d + a dt` and `d + a′ dt` are gauge-isomorphic for `𝔾ₘ` exactly when they have the same irregular part and their residues differ by an integer ([`isIsomorphic_gaugeGroupoid_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/MultiplicativeGroup/Gauge.html#TauCeti.MultiplicativeGroup.isIsomorphic_gaugeGroupoid_iff)).
- **Regular connections are determined by their fibre at the origin**: over a `ℚ`-algebra `R`, possibly nonreduced, taking the constant term is a bijection from the gauge transformations in `GL_n(R[[t]])` carrying `d + A dt` to `d + B dt` onto `GL_n(R)` ([`matrixGauge_constantCoeff_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Matrix/Gauge.html#PowerSeries.matrixGauge_constantCoeff_bijective)).
- **`GL_n` oper reduction over a differential field**: in characteristic zero, with a nonzero derivation, every finite-dimensional differential module has an oper flag ([`exists_isOperFlag`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/OperFlag.html#TauCeti.exists_isOperFlag)).
- **The congruence exponential**: for a commutative `ℚ`-algebra `R` and `N ≥ 1`, `exp δ = ∑ δⁿ/n!` is a bijection from `tᴺ𝔤_R[[t]]` onto `K_N(R)` ([`congruenceLoopExpEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Exponential.html#TauCeti.HopfAlgebra.congruenceLoopExpEquiv)).

### Notable definitions and infrastructure

- **The gauge groupoid and its deformation theory** ([`GaugeGroupoid`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/Groupoid.html#Derivation.GaugeGroupoid)). Its isomorphism classes are gauge orbits, its automorphisms are stabilizers, and its arrows satisfy faithfully flat descent. Infinitesimal automorphisms of `D + A` form `ker ∇_ad`. First-order deformations up to gauge form `coker ∇_ad`, gauge-invariantly ([`deformationEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/Deformation.html#Derivation.deformationEquiv)).
- **`Aut(O)` and its action on forms**. Every formal coordinate is uniquely a homothety followed by a strict coordinate ([`semidirectProductMulEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Coordinate/SemidirectProduct.html#TauCeti.FormalCoordinate.semidirectProductMulEquiv)). Coordinates pull back `n`-forms on Laurent series as a right action ([`substFormEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Substitution/Form.html#TauCeti.LaurentSeries.substFormEquiv)), with infinitesimal action `ε f′ + λ ε′ f` on forms of every weight.
- **The coordinate algebra of Laurent tuples** ([`continuousCharacterEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/CoordinateAlgebra.html#TauCeti.LaurentCoordinateAlgebra.continuousCharacterEquiv)). `lim_N A_N` is complete and separated, and its continuous characters to a discrete algebra are exactly the tuples of Laurent series.

### Roadmap coverage

- **Layer 1 is partial.** §1.2 is now done: `Aut(O)` with its splitting, the chain rule, residue invariance, and the action on forms with its infinitesimal form. The `!` tensor completion and §1.3 were not found.
- **Layer 2 is partial.** The first main theorem, the matrix gauge calculus and the flatness criterion are proved. The form/vector-field equivalence for finite projective `Ω¹` is also in the index ([`tensorKaehlerEquivDerivationHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/TensorDerivationEquiv.html#TauCeti.KaehlerDifferential.tensorKaehlerEquivDerivationHom)). Bianchi, principal parts, the Atiyah sequence, sheaf and torsor versions and §2.4 analytification were not found.
- **Layer 3 is partial.** §3.3 is done. §3.1 lacks the Baker–Campbell–Hausdorff law for `exp_N` and the finite-jet equivalences `K_N/K_M`. §3.2 has affine pole-bounded pieces, descent for loops and `Lie(LG)` as a module ([`tensorAddEquivLoopTangentKer`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/LieAlgebra.html#TauCeti.HopfAlgebra.tensorAddEquivLoopTangentKer)). It lacks the bracket, the colimit presentation and module descent over `R((t))`. §3.4 lacks `Loc_G(D×)` and the torsor comparison.
- **Layer 3A is partial.** §3A.1 is done. §3A.2 has only injectivity of the coset comparison. §3A.3 has the translation loops `t^λ`, multiplicative in `λ` ([`loopPoint`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Coweight/Basic.html#TauCeti.Cocharacter.loopPoint)), but not the normalizer quotient `Y ⋊ W`. §§3A.4–3A.5 have only first pieces, and §§3A.6–3A.7 were not found.
- **Layer 5 is partial.** The coordinate-algebra part of §5.2 is done for arbitrary Laurent tuples. Its link to opers, the completed coefficient modules and §§5.1, 5.3–5.4 need Layer 4.
- **Layer 6 is partial.** §6.2 is done apart from the lattice estimate. §6.1 and §§6.3–6.5 are not established.
- **Layers 4, 7 and 8 are untouched.**

## The frontier

- **`Loc_G(D×)` (§3.4)**: still to do are descent of connections themselves, the stackification, and the comparison with torsors carrying a relative connection.
- **The bracket on `Lie(LG)` (§3.2)**: show that the identification `R((t)) ⊗ 𝔤 ≃ ker(LG(R[ε]) → LG(R))` carries the tangent bracket to `[x ⊗ f, y ⊗ g] = [x, y] ⊗ fg`.
- **Bianchi and sheaf-level operations (§2.3)**: Bianchi `∇(F_∇) = 0`, vector-bundle sheaves and principal `G`-connections on torsors remain.
- **The full congruence exponential (§3.1)**: `exp_N` must intertwine the Baker–Campbell–Hausdorff law with the group law of `K_N`, and the finite-jet equivalences are still needed.
- **Intrinsic opers (§4.1)**: these block the Drinfeld–Sokolov normal form, the oper reading of `lim_N A_N`, and the general Frenkel–Zhu theorem of Layer 6.
