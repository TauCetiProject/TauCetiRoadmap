<!--tauceti-status:v1 {"roadmap":"RealSemisimpleLieGroups","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2: Int(𝔤₀) as a Lie group with Lie algebra ad(𝔤₀) carrying LieGroups Layer 9's adjoint CartanInvolution datum","state":"partial"},{"id":"Layer 1","remaining":"§1.2: rank ≥ 2 restricted-root types for su(p,q) and sp(p,q)","state":"partial"},{"id":"Layer 2","remaining":"§2.2 integrated Θ and K; §2.3 G-conjugacy in 𝔞 via W_G and the component condition for real points; §§2.4–2.5","state":"partial"},{"id":"Layer 3","remaining":"only the linear transpose-stable case exists; nonlinear minimal parabolic datum, §3.2 rank-one subgroups and big cell, §3.3 Tits system and cells","state":"partial"},{"id":"Layer 4","remaining":"§4.2 Tits-system parabolics Q_Π' and bijection with subgroups containing P; §§4.3–4.5","state":"partial"},{"id":"Layer 5","remaining":"§5.3 isotropy irreducibility; §5.4 maximal compact subgroups; §5.5 flats; §5.6 beyond proper discontinuity; §§5.7–5.8","state":"partial"}],"readme_sha":"c735a41a4c6e61cbbd803e5244e172f0cf1e4edd747d274f146d2e320ef1b409","roadmap":"RealSemisimpleLieGroups","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: RealSemisimpleLieGroups

This file documents the status of the RealSemisimpleLieGroups roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are done except for the Lie group structure on Int(𝔤₀) and the higher-rank restricted-root tables for 𝔰𝔲(p, q) and 𝔰𝔭(p, q). G/K is now a complete, contractible, nonpositively curved symmetric space with known geodesics and curvature, and Cartan's fixed-point theorem holds for Hadamard manifolds. Layers 2–5 are all partial. Layer 3 has the Bruhat decomposition only for transpose-stable linear groups.

### Named results

- **Conjugacy of Cartan involutions**: any two Cartan involutions satisfy [θ′ = e^{ad Z} θ e^{−ad Z} with Z ∈ 𝔭_θ](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/Conjugacy.html#LieEquiv.IsCartanInvolution.exists_conj_normedExp_ad_eq). Maximal abelian subspaces of 𝔭 are [conjugate under K_θ](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Conjugacy.html#LieEquiv.IsMaximalAbelianInP.exists_mem_adjointFixedSubgroup_map_eq), so the real rank is well defined.
- **The restricted Weyl group is W(Σ)**: the restricted roots form a [crystallographic, possibly nonreduced root system](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/RootPairing.html#LieEquiv.IsCartanInvolution.exists_restrictedRootPairing). For connected G, the elements of K normalizing 𝔞 [act on it by exactly its Weyl group](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Adjoint/CartanInvolution.html#LieEquiv.IsCartanInvolution.exists_Ad_apply_eq_iff_mem_closure).
- **Decomposition into almost-simple factors**: the connected subgroups whose Lie algebras are the simple ideals are closed, normal and commuting. Their product [covers a connected G](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/AlmostSimpleFactor/Basic.html#TauCeti.Lie.isCoveringMap_almostSimpleFactorNoncommPiCoprod) with central kernel, which is finite when the centre is.
- **The curvature of G/K**: for every G-invariant metric, [R(X, Y)Z = −[[X, Y], Z]](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SymmetricSpace/SymmetricPair/Curvature.html#TauCeti.Lie.IsSymmetricPair.curvatureTensor_tangentEquiv) at the base point and the geodesics through it are t ↦ exp(tY)·o. For the metric of a reductive Cartan datum, [the sectional curvature is nonpositive](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SymmetricSpace/ReductiveCartanDatum.html#TauCeti.Lie.ReductiveCartanDatum.sectionalCurvature_invariantMetric_nonpos), and the Killing metric is Einstein with constant −½.
- **Cartan's fixed-point theorem**: a compact group acting continuously by isometries on a Hadamard manifold [has a fixed point](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hadamard/FixedPoint.html#TauCeti.Manifold.exists_forall_smul_eq_of_sectionalCurvature_nonpos), namely the centre of mass of an orbit.

### Notable definitions and infrastructure

- [The real rank](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RealRank.html#LieAlgebra.realRank) and its [group form](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealRank.html#TauCeti.Lie.groupRealRank). It is additive over simple ideals, computed for the classical families, and [vanishes exactly for compact groups](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealRank.html#TauCeti.Lie.groupRealRank_eq_zero_iff_compactSpace).
- [The adjoint group Int(𝔤₀)](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/AdjointAction/AdjointGroup.html#LieAlgebra.adjointGroup) is the identity component of the automorphism group and the image of Ad. It carries the compact K_θ.
- [The metric of a reductive Cartan datum](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SymmetricSpace/ReductiveCartanDatum.html#TauCeti.Lie.ReductiveCartanDatum.invariantMetric) on G/K. It is the unique G-invariant metric with a given value on 𝔭, it is complete and symmetric, and it specialises to the Killing metric.

### Roadmap coverage

- **Layer 0** is done except for §0.2's Lie group structure on Int(𝔤₀) carrying LieGroups Layer 9's adjoint datum.
- **Layer 1** is done except for §1.2's rank ≥ 2 tables for 𝔰𝔲(p, q) and 𝔰𝔭(p, q). The table for 𝔰𝔬(p, q) is complete.
- **Layer 2** is partial. §2.1 is done. §2.2 has Ad onto Int(𝔤₀), but not the integrated involution Θ or the properties of K. §2.3 has W_G = W(Σ) for connected G, but not "conjugate under G implies conjugate under W_G", and not the component condition for real points. §§2.4–2.5 are untouched.
- **Layer 3** is partial. The tree has [the Bruhat decomposition G = ⊔ PkP](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/SelfAdjoint/Bruhat.html#Subgroup.IsMaximalAbelianSymmetric.exists_mem_doubleCoset_minimalParabolic) over N_K(𝔞)/M for closed transpose-stable linear groups, together with P = M·exp 𝔞·N, G = KP and the conjugacy of minimal parabolics. That is the supplier's linear case. This roadmap's nonlinear minimal parabolic datum, §3.2 and the Tits system of §3.3 are missing.
- **Layer 4** is partial. §4.1 is done. In §4.2 the normalizers N_G(𝔮_J) are closed and self-normalizing with Lie algebra 𝔮_J. Q_{Π′} and §§4.3–4.5 are missing.
- **Layer 5** is partial. §5.1 is done. §5.2 is done except for G/K ≅ Int(𝔤₀)/K_θ and the reductive splitting. §5.3 is done except for isotropy irreducibility and the isometries between data. §5.4 has the Hadamard convexity and Cartan's theorem, but not their consequences for maximal compact subgroups. §5.6 has only proper discontinuity. §§5.5, 5.7 and 5.8 are untouched.

## The frontier

- **Maximal compact subgroups (§5.4)**: apply Cartan's theorem to G/K, which is already [contractible](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealReductive/Quotient.html#TauCeti.Lie.CartanInvolution.instContractibleSpaceQuotient), complete and nonpositively curved. The goals are that every compact subgroup lies in a conjugate of K, that maximal compacts are the conjugates of K, and that θ ↦ K_θ is a bijection.
- **Int(𝔤₀) as a Lie group (§0.2)**: give it Lie algebra ad(𝔤₀) and Layer 9's adjoint datum. This is the prerequisite for the comparison G/K ≅ Int(𝔤₀)/K_θ in §5.2.
- **The global Cartan involution (§2.2), then Layer 3**: integrate θ to Θ and identify K. Then the linear Bruhat decomposition can be transferred to nonlinear groups and packaged as a Tits system.
- **Flats (§5.5)**: [[𝔭, 𝔭], 𝔭] ⊆ 𝔭 is [proved](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/Decomposition.html#LieEquiv.lie_lie_mem_cartanP). What remains is totally geodesic exp(𝔰)·o for Lie triple systems, the maximal flat A·o, and the rank of X.
- **Higher-rank tables (§1.2)**: the types BC_p and C_p for 𝔰𝔲(p, q), and the analogue for 𝔰𝔭(p, q).
