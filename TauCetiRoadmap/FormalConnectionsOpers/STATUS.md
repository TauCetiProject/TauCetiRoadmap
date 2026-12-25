<!--tauceti-status:v1 {"roadmap":"FormalConnectionsOpers","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the ! tensor completion; relative Tate modules, lattices, completed base change and descent (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"Bianchi; principal parts, symbols, Atiyah sequence and Lie–Rinehart PBW; sheaf and torsor versions; analytification on fixed models","state":"partial"},{"id":"Layer 3","remaining":"fpqc sheaf property of LG and module descent over R((t)); Loc_G(D×) and the torsor comparison","state":"partial"},{"id":"Layer 3A","remaining":"surjectivity of the coset comparison; normalizer quotient Y ⋊ W of §3A.3; root bounds and sheaf quotients of §§3A.4–3A.5; §§3A.6–3A.7","state":"partial"},{"id":"Layer 4","remaining":"opers on torsors with sheaf condition; lower dictionary, Chevalley restriction, exponents and Kostant slice; §4.4 oper groupoids and isogenies","state":"partial"},{"id":"Layer 5","remaining":"coordinate action for general G (§5.1); oper identification of Fun Op(D×); PGL_n scalar operators for n ≥ 3 (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"the Frenkel–Zhu oper reduction theorem (§6.1); §§6.3–6.5","state":"partial"},{"id":"Layer 7","remaining":"continuous cotangent algebroids (§7.1); §§7.2–7.5","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d4094462618b99dcdebc19f07aa406104f2542e57aa412336a5ee0f029ce3557","roadmap":"FormalConnectionsOpers","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: FormalConnectionsOpers

This file documents the status of the FormalConnectionsOpers roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core is largely in place: formal loop groups with their exponential and Lie algebra, the gauge groupoid, the flatness criterion, and the `GL_n` side of oper reduction (§6.2). Layer 4 has started with the Drinfeld–Sokolov normal form, and the `PGL₂` model of Layer 5 is done. Every layer is partial except Layer 8, which is untouched.

### Named results

- **The Drinfeld–Sokolov normal form**: for a principal `sl₂` triple `(2ρ^∨, e, f)` of a split semisimple Lie algebra and a derivation of a commutative algebra `B`, each `δ + f + v` with `v ∈ B ⊗ 𝔟` is gauged into `δ + f + B ⊗ ker(ad e)` by the exponential of a unique element of `B ⊗ 𝔫`, naturally in `B` ([`existsUnique_mem_positiveNilradical_expGauge_sub_mem_ker_ad_e`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/DrinfeldSokolov.html#TauCeti.existsUnique_mem_positiveNilradical_expGauge_sub_mem_ker_ad_e)).
- **The congruence exponential**: for a commutative `ℚ`-algebra `R` and `N ≥ 1`, `exp` is a group isomorphism from `tᴺ𝔤_R[[t]]` with the Baker–Campbell–Hausdorff law onto `K_N(R)`, compatible with the finite-jet quotients `K_N/K_M` ([`congruenceLoopExpMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Exponential/BCH.html#TauCeti.HopfAlgebra.congruenceLoopExpMulEquiv)).
- **`GL_n` oper reduction with the lattice estimate**: in characteristic zero, every differential module over a differential field with a nonzero derivation has an oper flag ([`exists_isOperFlag`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/OperFlag.html#TauCeti.exists_isOperFlag)). Over Laurent series, `[∇⁻¹(L) : L] ≤ 0` ([`lengthIndex_comap_nonpos`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Differential/LatticeIndex.html#TauCeti.IsDifferentialModuleMap.lengthIndex_comap_nonpos)).
- **The rank-one classification on the punctured disc**: over an integral domain that is a `ℚ`-algebra, `d + a dt` and `d + a′ dt` are gauge-isomorphic for `𝔾ₘ` exactly when their irregular parts agree and their residues differ by an integer ([`isIsomorphic_gaugeGroupoid_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/MultiplicativeGroup/Gauge.html#TauCeti.MultiplicativeGroup.isIsomorphic_gaugeGroupoid_iff)).
- **The flatness criterion**: when the Kähler differentials are projective, a connection has zero curvature exactly when it preserves brackets of derivations ([`isIntegrable_iff_isFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Integrable.html#TauCeti.ModuleConnection.isIntegrable_iff_isFlat)).

### Notable definitions and infrastructure

- **Opers on the trivial torsor** ([`IsOper`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Oper/Basic.html#Derivation.IsOper)). A connection is an oper when its symbol on the negative simple roots consists of units. The condition is invariant under `T(B)N(B)` when no adjoint weight pairs to `−1` with `2ρ^∨`. For adjoint root data, a unique torus point normalizes the symbol to `1`.
- **The gauge groupoid and its deformation theory** ([`GaugeGroupoid`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/Groupoid.html#Derivation.GaugeGroupoid)). Its isomorphism classes are gauge orbits, and its infinitesimal automorphisms and first-order deformations are `ker ∇_ad` and `coker ∇_ad` ([`deformationEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/Deformation.html#Derivation.deformationEquiv)).
- **`LG` as an ind-affine group with its Lie algebra**. The loop group is the colimit of its affine pole-bounded pieces, independently of the generating family ([`poleBoundedCoconeIsColimit`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/PoleBounded/IndAffine.html#TauCeti.HopfAlgebra.poleBoundedCoconeIsColimit)), and `R((t)) ⊗ 𝔤 ≃ Lie(LG)` respects the coefficientwise bracket ([`tensorLieEquivLoopTangentKer`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/LieAlgebra.html#TauCeti.HopfAlgebra.tensorLieEquivLoopTangentKer)).

### Roadmap coverage

- **Layer 1 is partial.** §1.2 is done. The `!` tensor completion and §1.3 were not found.
- **Layer 2 is partial.** §2.1, the matrix gauge calculus and the flatness criterion are done. §2.2 has the Lie–Rinehart enveloping algebra with its universal property. Principal parts, symbols, the Atiyah sequence, PBW, Bianchi, sheaf and torsor versions and the §2.4 analytification were not found.
- **Layer 3 is partial.** §§3.1 and 3.3 are done. §3.2 lacks the fpqc sheaf property and module descent over `R((t))`. §3.4 lacks `Loc_G(D×)` and the torsor comparison.
- **Layer 3A is partial**, as before: §3A.1 is done; the coset comparison is only injective, `Y ⋊ W` is missing, and §§3A.4–3A.7 are barely begun.
- **Layer 4 is partial.** §§4.1–4.2 hold on the trivial torsor only. §4.3 has the principal triple, regular nilpotents and the normal form, but no lower dictionary, Chevalley restriction, exponents or Kostant slice was found. §4.4 was not found.
- **Layer 5 is partial.** §5.4 is done. §5.2 has its coordinate half, §5.3 only the `n = 2` elimination, and §5.1 only `PGL₂`.
- **Layer 6 is partial.** §6.2 is done; §6.1 and §§6.3–6.5 were not found.
- **Layer 7 is partial.** The algebraic part of §7.1 is done: Poisson brackets, the cotangent Lie–Rinehart algebra ([`Cotangent`](https://taucetiproject.org/docs/TauCeti/RingTheory/Poisson/Cotangent.html#TauCeti.PoissonBracket.Cotangent)) and its functoriality. The continuous version and §§7.2–7.5 were not found.
- **Layer 8 is untouched.**

## The frontier

- **The coordinate action for general `G` (§5.1)**: rescale by `ρ^∨(φ′)` and reapply the Drinfeld–Sokolov gauge; only `PGL₂` is done.
- **Kostant slice and exponents (§4.3)**: still needed are the exponents on `ker(ad e)`, the slice-to-adjoint-quotient isomorphism, the Chevalley restriction adapter and the lower analytic dictionary.
- **Intrinsic opers and their groupoids (§§4.1, 4.4)**: torsors, the sheaf condition, the Drinfeld–Sokolov coefficient functors and central isogenies remain, and need `Loc_G(D×)`.
- **`Loc_G(D×)` and coefficient descent (§§3.2, 3.4)**: the fpqc sheaf property of `LG`, module descent over `R((t))` and the torsor comparison remain. The module part rests on §1.3.
- **The Frenkel–Zhu theorem (§6.1)**: the `GL_n` case is proved. The general case needs Layer 4 and §§6.3–6.5.
