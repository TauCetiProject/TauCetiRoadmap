<!--tauceti-status:v1 {"roadmap":"RealSemisimpleLieGroups","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2: Int(𝔤₀) as a Lie group with Lie algebra ad(𝔤₀) carrying LieGroups Layer 9's adjoint CartanInvolution datum","state":"partial"},{"id":"Layer 1","remaining":"§1.2: higher-rank restricted-root types for su(p,q), so(p,q), sp(p,q)","state":"partial"},{"id":"Layer 2","remaining":"§2.1 almost-simple factors; §2.2 integrated Θ and K; §2.3 N_K(𝔞) ⊆ W(Σ) and W_G = W(Σ); §§2.4–2.5 untouched","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.2 Tits-system parabolics Q_Π' and bijection with subgroups containing P; §§4.3–4.5","state":"partial"},{"id":"Layer 5","remaining":"§5.3 curvature, geodesics, Hadamard; §5.4 Cartan fixed point; §5.5 flats; §5.6 beyond proper discontinuity; §5.7","state":"partial"}],"readme_sha":"3a30a5d66f9b4912fc04b1b55165bb0305c4026ed12c07f504b9482c5f4c31f5","roadmap":"RealSemisimpleLieGroups","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: RealSemisimpleLieGroups

This file documents the status of the RealSemisimpleLieGroups roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lie-algebra theory of Layers 0 and 1 is complete apart from the Lie group structure on Int(𝔤₀) and the higher-rank restricted-root tables. The symmetric space G/K exists as a complete Riemannian symmetric space. Layers 2, 4 and 5 are partial, each begun in two or three sections. Layer 3, from minimal parabolic subgroups to the Bruhat decomposition, has not begun.

### Named results

- **Conjugacy of Cartan involutions** — any two Cartan involutions satisfy [θ′ = e^{ad Z} θ e^{−ad Z} with Z ∈ 𝔭_θ](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/Conjugacy.html#LieEquiv.IsCartanInvolution.exists_conj_normedExp_ad_eq), and they are [conjugate under the adjoint group Int(𝔤₀)](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/AdjointGroup.html#LieEquiv.IsCartanInvolution.exists_mem_adjointGroup_conj_eq).
- **Conjugacy of maximal abelian subspaces and independence of the real rank** — any two maximal abelian subspaces of 𝔭 are [conjugate under the compact group K_θ](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Conjugacy.html#LieEquiv.IsMaximalAbelianInP.exists_mem_adjointFixedSubgroup_map_eq). So every maximal abelian subspace, for every θ, [has dimension the real rank](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/RealRank.html#LieEquiv.IsMaximalAbelianInP.finrank_eq_realRank).
- **The restricted root system** — the restricted roots form a [crystallographic, possibly nonreduced root system](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/RootPairing.html#LieEquiv.IsCartanInvolution.exists_restrictedRootPairing). Its Weyl group acts simply transitively on positive systems and is [realized inside K_θ](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/WeylGroup.html#LieEquiv.IsCartanInvolution.exists_mem_adjointFixedSubgroup_apply_eq_of_mem_closure).
- **Real rank zero means compact** — a connected Lie group with semisimple Lie algebra [has real rank 0 exactly when it is compact](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealRank.html#TauCeti.Lie.groupRealRank_eq_zero_iff_compactSpace), whatever its centre.
- **G/K is a Riemannian symmetric space** — for a Lie group with semisimple Lie algebra and a Cartan involution datum, [G/K with its Killing metric is a Riemannian symmetric space](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SymmetricSpace/Killing.html#TauCeti.Lie.CartanInvolution.isRiemannianSymmetricSpace_killingMetric). The metric is complete and is the unique G-invariant metric with that value at the base point, and the space is [diffeomorphic to 𝔭](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealReductive/Quotient.html#TauCeti.Lie.CartanInvolution.expDiffeomorph).

### Notable definitions and infrastructure

- [The real rank](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RealRank.html#LieAlgebra.realRank) and its [group form](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealRank.html#TauCeti.Lie.groupRealRank). The real rank is additive over simple ideals, equals the rank of the restricted root system and is bounded by the complex rank. It is computed for every classical family in the README, and it underlies no compact factors and higher rank.
- [The adjoint group Int(𝔤₀)](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/AdjointAction/AdjointGroup.html#LieAlgebra.adjointGroup), generated by the e^{ad X} inside the topological group of automorphisms. It is [the identity component](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/AutomorphismGroup.html#LieAlgebra.adjointGroup_eq_connectedComponentOfOne) and is [the image of Ad](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Adjoint/AdjointGroup.html#TauCeti.Lie.range_Ad_eq_adjointGroup) for connected G. It carries K_θ and the group-level conjugacy theorems.
- [Symmetric pairs](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/SymmetricPair.html#TauCeti.Lie.IsSymmetricPair) on top of [Riemannian symmetric spaces](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SymmetricSpace/Basic.html#TauCeti.IsRiemannianSymmetricSpace). For a symmetric pair, every G-invariant metric on G/K is symmetric.

### Roadmap coverage

- **Layer 0** is done except one item. Int(𝔤₀) is not yet a Lie group carrying LieGroups Layer 9's adjoint `CartanInvolution` datum, and the Lie algebra of K_θ is known only through one-parameter groups.
- **Layer 1** is done except for the restricted-root types of 𝔰𝔲(p, q), 𝔰𝔬(p, q) and 𝔰𝔭(p, q) in rank ≥ 2. Iwasawa data built from a Cartan involution [now exist](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealReductive/Iwasawa/Positive.html#TauCeti.Lie.CartanInvolution.positiveIwasawaData), and multiplicities [count complexified roots](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Multiplicity.html#Submodule.finrank_restrictedRootSpace_eq_card).
- **Layer 2** is partial. §2.1 lacks only the almost-simple factor subgroups. In §2.2, Ad is onto Int(𝔤₀), but the integrated involution Θ and the properties of K are missing. In §2.3, W(Σ) is realized in K_θ, but the converse and W_G = W(Σ) are missing. §§2.4–2.5 are untouched.
- **Layer 3** is untouched.
- **Layer 4** is partial. §4.1 is done. In §4.2, the normalizers N_G(𝔮_J) are closed and self-normalizing, have Lie algebra 𝔮_J, and depend injectively on J. The Tits-system parabolics Q_{Π'} and §§4.3–4.5 are missing.
- **Layer 5** is partial. §5.1 is done. §5.2 is done except for the comparison G/K ≅ Int(𝔤₀)/K_θ and the reductive splitting. §5.3 has the metric, its uniqueness, symmetry and completeness, but not curvature, geodesics or the Hadamard property. §5.6 has only proper discontinuity. §§5.4, 5.5 and 5.7 are untouched.

## The frontier

- **Int(𝔤₀) as a Lie group (§0.2)**: make the closed subgroup Int(𝔤₀) a Lie group with Lie algebra ad(𝔤₀), and give it Layer 9's adjoint datum. This would put X_{𝔤₀} = Int(𝔤₀)/K_θ of §5.2 within reach.
- **Curvature and geodesics of G/K (§5.3)**: prove that the curves t ↦ exp(tY)·o are geodesics, that R(Y, Z)W = −[[Y, Z], W] at the base point, and that the curvature is nonpositive. That would make G/K a Hadamard manifold, which Cartan's fixed-point theorem (§5.4) needs.
- **The restricted Weyl group of G (§2.3)**: show that the restriction to 𝔞 of every element of N_K(𝔞) lies in W(Σ).
- **Almost-simple factors (§2.1)**: build the connected subgroups G_i with Lie algebras the simple ideals, and prove they are closed, normal and commuting and that their product is G.
- **Higher-rank restricted-root tables (§1.2)**: the types BC_p and C_p for 𝔰𝔲(p, q), and the analogues for 𝔰𝔬(p, q) and 𝔰𝔭(p, q).
