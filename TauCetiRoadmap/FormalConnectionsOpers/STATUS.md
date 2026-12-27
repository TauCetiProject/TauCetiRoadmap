<!--tauceti-status:v1 {"roadmap":"FormalConnectionsOpers","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"relative sheaf form of the ! tensor completion; relative Tate modules, lattices, completed base change and descent (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"symbols, Lie–Rinehart PBW, Bianchi; sheaf and torsor versions; analytification on fixed models (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"module descent over R((t)) and prestack descent (§3.2); Loc_G(D×) and the torsor comparison (§3.4)","state":"partial"},{"id":"Layer 3A","remaining":"surjectivity of the coset comparison; normalizer quotient Y ⋊ W of §3A.3; root bounds and sheaf quotients of §§3A.4–3A.5; §§3A.6–3A.7","state":"partial"},{"id":"Layer 4","remaining":"opers on torsors with sheaf condition; Kostant slice ≅ adjoint quotient, invariant generators, regular locus, lower dictionary; §4.4","state":"partial"},{"id":"Layer 5","remaining":"gluing the coordinate action over curves (§5.1); oper identification of Fun Op(D×) (§5.2); coordinate naturality and √ω for PGL_n (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"the Frenkel–Zhu oper reduction theorem (§6.1); §§6.3–6.5","state":"partial"},{"id":"Layer 7","remaining":"continuous cotangent algebroids (§7.1); moment map and Hamiltonian reduction (§7.2); λ-brackets (§7.3); §§7.4–7.5","state":"partial"},{"id":"Layer 8","remaining":"ind-formal presentation and descent of the isomonodromy groupoid (§8.1); §§8.2–8.4","state":"partial"}],"readme_sha":"d4094462618b99dcdebc19f07aa406104f2542e57aa412336a5ee0f029ce3557","roadmap":"FormalConnectionsOpers","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: FormalConnectionsOpers

This file documents the status of the FormalConnectionsOpers roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core is in place: formal loop groups with their exponential, Lie algebra, ind-affine presentation and fpqc sheaf property; the gauge groupoid; the flatness criterion; and the `GL_n` side of oper reduction. Layer 4 has its normal form and exponents but not the Kostant slice, and opers still live on the trivial torsor only. Every layer is partial, and none is untouched.

### Named results

- **The Drinfeld–Sokolov normal form**: for a principal `sl₂` triple and a closed unipotent `N` with Lie algebra `𝔫`, each `δ + f + v` with `v ∈ B ⊗ 𝔟` is carried into `δ + f + B ⊗ ker(ad e)` by exactly one point of `N(B)`, naturally in `B` ([`existsUnique_…_of_sub_mem_borelSubalgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/DrinfeldSokolov.html#TauCeti.existsUnique_mem_quotientPointsSubgroup_pointGauge_sub_mem_ker_ad_e_of_sub_mem_borelSubalgebra)).
- **Kostant's theorem on root heights**: the number of roots of height `j ≥ 1` is the number of exponents `≥ j`, where the exponents are the `ad ρ^∨`-eigenvalues on `ker(ad e)` ([`natCard_height_eq_countP_exponents`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/Exponents.html#IsSl2Triple.natCard_height_eq_countP_exponents)).
- **The coordinate action on opers**: rescaling by `(φ′)^ρ` and re-gauging gives a right action of formal coordinates on Drinfeld–Sokolov representatives that preserves regular opers ([`operCoordChangeHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Oper/Coordinate.html#IsSl2Triple.operCoordChangeHom)).
- **The Virasoro relations**: in rank one, `{L_m, L_n} = (m − n) L_(m+n) − ½(m³ − m) δ_(m+n,0)` ([`operPoisson_virasoroFunctional_virasoroFunctional`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ProjectiveGeneralLinear/Oper/Poisson.html#TauCeti.ProjectiveGeneralLinear.operPoisson_virasoroFunctional_virasoroFunctional)).
- **The flatness criterion**: with projective Kähler differentials, zero curvature is the same as preserving brackets of derivations ([`isIntegrable_iff_isFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Integrable.html#TauCeti.ModuleConnection.isIntegrable_iff_isFlat)).

### Notable definitions and infrastructure

- **The gauge groupoid and the isomonodromy groupoid of opers** ([`GaugeGroupoid`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Gauge/Groupoid.html#Derivation.GaugeGroupoid), [`OperIsomonodromyGroupoid`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Oper/Isomonodromy.html#Derivation.OperIsomonodromyGroupoid)). The gauge groupoid's deformation theory is `ker`/`coker ∇_ad`, and over a `ℚ`-algebra connections on the disc are equivalent to their fibres at `t = 0`. The isomonodromy groupoid maps fully faithfully to the gauge groupoid, naturally in the coefficients.
- **`LG` as an ind-affine fpqc sheaf** ([`poleBoundedCoconeIsColimit`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/PoleBounded/IndAffine.html#TauCeti.HopfAlgebra.poleBoundedCoconeIsColimit), [`isSheaf_loopGroup_fpqcTopology`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Sheaf.html#TauCeti.HopfAlgebra.isSheaf_loopGroup_fpqcTopology)).
- **The `!` tensor completion** ([`ShriekTensorCompletion`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/LinearTopology/ShriekTensorCompletion/Basic.html#TauCeti.ShriekTensorCompletion)). With its universal property, inverse-limit presentation, symmetry and associativity, it is what the oper function and cotangent constructions need.

### Roadmap coverage

- **Layer 1 is partial.** §1.2 is done, and §1.1 is done except the relative sheaf form of `⊗^!`. No §1.3 Tate modules, lattices or completed descent were found.
- **Layer 2 is partial.** §2.1 and the flatness criterion are done. §2.2 has the Lie–Rinehart enveloping algebra, the Atiyah sequence and the splitting criterion. §2.4 has the regular horizontal trivialization. Still missing: symbols, PBW, Bianchi, the sheaf and torsor versions, and analytification.
- **Layer 3 is partial.** §§3.1 and 3.3 are done, and §3.2 now has the fpqc sheaf property. Still missing: module descent over `R((t))`, `Loc_G(D×)` and the torsor comparison.
- **Layer 3A is partial, as before.** §3A.1 is done. The coset comparison is only injective, `Y ⋊ W` is missing, and §§3A.4–3A.7 have barely begun.
- **Layer 4 is partial.** §§4.1–4.2 hold on the trivial torsor. §4.3 has the principal grading, the exponents and the group-level normal form. Its slice-to-adjoint-quotient isomorphism, invariant generators, regular locus and lower dictionary were not found. §4.4 was not found.
- **Layer 5 is partial.** §5.4 is done. §5.1 is done on representatives but has no gluing over curves. §5.3 is done in a fixed coordinate. §5.2 has only its coordinate half.
- **Layer 6 is partial.** §6.2 is done; §6.1 and §§6.3–6.5 were not found.
- **Layer 7 is partial.** §7.1 is done algebraically. §7.2 has the continuous affine Poisson bracket but no moment map or reduction. §7.3 has Virasoro, KdV and skewness but no λ-brackets. §§7.4–7.5 were not found.
- **Layer 8 is partial, revised from untouched.** §8.1's isomonodromy groupoid of opers exists as a functor of coefficient algebras. For `PGL₂` over a field it is equivalent to the gauge groupoid ([`operGaugeEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ProjectiveGeneralLinear/Oper/Isomonodromy.html#TauCeti.ProjectiveGeneralLinear.operGaugeEquivalence)). Its ind-formal presentation and §§8.2–8.4 were not found.

## The frontier

- **The Kostant slice (§4.3)**: the remaining pieces are the isomorphism of `f + ker(ad e)` with the adjoint quotient, generators of degrees `dᵢ + 1`, the regular locus and the `V^G = V^𝔤` adapter. Chevalley restriction is available ([`lieChevalleyRestrictionDualIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Killing/AdjointQuotient.html#LieSubalgebra.lieChevalleyRestrictionDualIso)).
- **Hamiltonian reduction (§7.2)**: the `N((t))` moment map, freeness on the level `f`, and the reduced Drinfeld–Sokolov bracket on `Fun Op(D×)`.
- **`Loc_G(D×)` and coefficient descent (§§3.2, 3.4)**: the fpqc sheaf property is done. Module descent over `R((t))`, which needs §1.3's Tate descent, and the stackification remain.
- **Intrinsic opers (§§4.1, 4.4, 5.1)**: torsors, the sheaf condition and central isogenies remain, as does gluing the coordinate action over curves. These need `Loc_G(D×)`.
- **The Frenkel–Zhu theorem (§6.1)**: the `GL_n` case is proved. The general case needs Layer 4 and §§6.3–6.5.
