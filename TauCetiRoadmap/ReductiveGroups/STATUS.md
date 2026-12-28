<!--tauceti-status:v1 {"roadmap":"ReductiveGroups","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 3A","remaining":"Lie algebra of G(ℂ) as the tangent Lie algebra, complex orbits (3A.5f), projective restriction to O(1) sections (3A.6)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 5P","remaining":"comparison of the polynomial exponential with the complex Lie-group exponential of GLₙ(ℂ)","state":"partial"},{"id":"Layer 6","remaining":"G = R(G)·G_der as a central isogeny; Z(G) of multiplicative type for reductive G in characteristic p","state":"partial"},{"id":"Layer 6A","remaining":"complements over non-closed fields, conjugacy of all Levi complements by U(k)","state":"partial"},{"id":"Layer 6B","remaining":"base change of A/H over non-affine k-schemes","state":"partial"},{"id":"Layer 7","remaining":"root groups and root datum of a general reductive group and its Weyl quotient, general Tits system, Z(λ) reductive and P(λ) parabolic","state":"partial"},{"id":"Layer 7C","remaining":"root parameterizations in the given group, rank-one isogenies, commutators there, height filtration and ordered coordinates","state":"partial"},{"id":"Layer 7a","remaining":"Lang adapters for stable parabolics, unipotent radicals and connected centralizers","state":"partial"},{"id":"Layer 7b","state":"untouched"},{"id":"Layer 7c","remaining":"F-stable parabolics not given by a cocharacter over the base field; finite-free permutation-bimodule bases","state":"partial"},{"id":"Layer 7d","remaining":"transporter bijection, restriction-side bimodule equivalence and the Mackey isomorphism; needs Layer 7b","state":"partial"},{"id":"Layer 7e","remaining":"units z_U, z_V via gallery reduction to rank one, and instantiation of Λ[G^F]e_U ≃ Λ[G^F]e_V for F-stable parabolics","state":"partial"},{"id":"Layer 7f","remaining":"finite-reductive application through Layer 7e's common-Levi isomorphism","state":"partial"},{"id":"Layer 7h","state":"untouched"},{"id":"Layer 7i","remaining":"everything beyond GLₙ regular characters: the simple-root quotient, Gelfand–Graev representations, multiplicity one, degenerate versions","state":"partial"},{"id":"Layer 8","remaining":"split reductive data over general nonempty bases with the full root datum; pinnings over disconnected bases","state":"partial"},{"id":"Layer 9","remaining":"free jets beyond 𝔾ₐ, Dist_ℤ = Kostant form, Frobenius and Frobenius kernels beyond 𝔾ₐ, smoothness of SO(q) for general q","state":"partial"},{"id":"Layer 9D","remaining":"isomorphism and existence theorems beyond pinning existence, relative center and derived group, forms, nilradical filtration","state":"partial"},{"id":"Layer 9E","remaining":"Lang–Steinberg theorem for general Steinberg endomorphisms and the extension of Layers 7a–7f's interfaces to G^σ","state":"partial"},{"id":"Layer 10","remaining":"nonvanishing of ∇(λ) for dominant λ, and Δ(λ), for split groups beyond GLₙ and SL₂; the general Steinberg module","state":"partial"},{"id":"Layer 11","remaining":"Artin's theorem π₁(Conf_n(ℂ)) ≅ braid group with the pure-braid and strand comparisons (11A); spectral quotients and Weyl monodromy (11B–11G)","state":"partial"}],"readme_sha":"f0a751d38a5da4daee82600bf9be64658e05608b33f0628430dcf519c69608b5","roadmap":"ReductiveGroups","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: ReductiveGroups

This file documents the status of the ReductiveGroups roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 through 5 are done, from the functor of points through solvable and unipotent groups. Conjugacy of maximal tori now holds in every characteristic. The root datum of a general reductive group has not been constructed. The finite-field Lanes 7b and 7h have not begun.

### Named results

- **Conjugacy of maximal tori and of Borel subgroups** — over an algebraically closed field of any characteristic, [any two maximal tori of an affine group of finite type are conjugate by a rational point](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/MaximalTorus.html#TauCeti.HopfIdeal.IsMaximalTorus.exists_conjugate_eq) (Milne, Theorem 17.10). [Any two Borel subgroups are conjugate](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/Existence.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.exists_conjugate_eq). For smooth connected solvable groups, [`G = U ⋊ T`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Solvable/MaximalTorus.html#TauCeti.HopfIdeal.IsMaximalTorus.isIso_productMapOfNormal_unipotentRadical).
- **Classification of groups of multiplicative type** — over any field, perfect or not, [the character functor is an equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/MultiplicativeType/Character/Equivalence.html#TauCeti.MultiplicativeTypeCommHopfAlgCat.characterFunctor_isEquivalence) onto finitely generated abelian groups with a continuous Galois action, (Milne, Theorem 12.23).
- **Nagata's theorem** — in characteristic `p > 0`, [a smooth geometrically connected affine group is linearly reductive exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LinearlyReductive/Torus.html#TauCeti.linearlyReductiveCommHopfAlgProperty_iff_torus).
- **Highest weights determine simple representations** — for a smooth connected group with a cocharacter whose centralizer lies in the torus, [two simple representations are isomorphic exactly when their highest weights agree](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/HighestWeight/Simple.html#BialgHom.IsHighestWeight.iff_exists_bijective). The full classification is known only for `GLₙ` and `SL₂`.
- **Unipotence is coconnectedness** — [an affine group over a field is unipotent exactly when its coordinate Hopf algebra is coconnected](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/Coconnected.html#TauCeti.unipotentCommHopfAlgProperty_iff_isCoconnected) (Milne, Theorem 14.5).

### Notable definitions and infrastructure

- **The open cell of a cocharacter.** For a smooth affine group over a field, [multiplication `U(−λ) × Z(λ) × U(λ) → G` is an open immersion](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/BigCell/OpenImmersion.html#BialgHom.isOpenImmersion_specMap_tripleBigCellCoordinateMap). It also factors the distribution algebra.
- **Weyl modules of `GLₙ` over any commutative ring.** [The Weyl module `Δ(d)`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/HighestWeight/WeylModule.html#TauCeti.GeneralLinear.WeylModule) represents highest weight vectors, and its rank is the Weyl dimension. It also satisfies [the `Hom(Δ(d), ∇(e))` orthogonality](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/HighestWeight/WeylModule/Universal.html#TauCeti.GeneralLinear.WeylModule.finrank_hom_lowerInduced).
- **Root groups and Weyl elements.** Given a system of root groups for a split torus, [the Weyl group of the torus is that of the root datum](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SplitTorus/RootGroups/Weyl.html#TauCeti.SplitMaximalTorus.RootGroups.weylGroup_eq_map_weylGroup), realised by the elements `n_i(u)`. In characteristic zero, [pinnings exist](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Pinning/Existence.html#TauCeti.SplitMaximalTorus.exists_pinning).

### Roadmap coverage

Layers 0 through 5 are done, and Layers 7b and 7h are untouched. All others are partial:

- **Layers 3A, 5P and 6.**
  - 3A has `G(ℂ)` as an analytic Lie group and the orbit examples. It lacks the tangent-Lie-algebra comparison, complex orbits and the `O(1)` restriction maps.
  - 5P lacks the comparison with the complex exponential.
  - Layer 6 lacks `G = R(G)·G_der` as a central isogeny, and a centre of multiplicative type for reductive groups in characteristic `p`.
- **Layers 6A and 6B** lack complements over non-closed fields, `U(k)`-conjugacy of complements, and 6B's non-affine base change.
- **Layers 7, 7C, 8 and 9D.** These lack:
  - the root datum and Weyl quotient, since root groups are still assumed
  - a general Tits system
  - the proofs that `Z(λ)` is reductive and `P(λ)` parabolic
  - split data over general bases
  - 9D's theorems beyond pinning existence
- **Layer 9** has rank-two Chevalley commutators, `GSpin(q)`, `GSO(q)`, `O(q)/SO(q) ≅ ℤ/2ℤ` and `Dist(αₚ)`. It lacks the distribution theory of Chevalley groups and smoothness of `SO(q)`.
- **Layer 10** is complete for `GLₙ`, now with integral Weyl modules, and `SL₂` only. **Layer 11** needs Artin's theorem and 11B–11G.
- **The finite-field lanes.**
  - 7c is instantiated for dynamic parabolics.
  - 7e lacks its units.
  - 7d and 7f remain abstract.
  - 7i covers only regular characters of `GLₙ`.

## The frontier

- **The root datum of a reductive group.** Root spaces are lines, and given root groups the Weyl group is that of the datum. What remains is to construct the root groups and coroots of a general reductive group, and from them the datum.
- **A simple module for each dominant weight.** Induced modules have a simple socle once they are nonzero. For split groups other than `GLₙ` and `SL₂`, it remains to show that `∇(λ)` is nonzero for dominant `λ` and to construct `Δ(λ)`.
- **Distributions for Chevalley groups.** `𝔾ₐ` and `αₚ` are done, and over a field the big cell factors `Dist(G)`. Still needed: free jets beyond `𝔾ₐ`, `Dist_ℤ(G)` as the Kostant form, and Frobenius and Frobenius kernels beyond `𝔾ₐ`.
- **Smoothness of `SO(q)`.** It is known only for the antidiagonal form when `1/2` and `√−1` are present. The general case needs Conrad's orbit-map argument.
- **The Lie algebra of `G(ℂ)`.** Identifying it with the tangent Lie algebra would unlock 5P's exponential comparison and 3A's complex orbits.
