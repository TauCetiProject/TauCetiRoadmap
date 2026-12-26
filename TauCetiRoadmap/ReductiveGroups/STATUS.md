<!--tauceti-status:v1 {"roadmap":"ReductiveGroups","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 3A","remaining":"Lie algebra of G(ℂ) as the tangent Lie algebra, complex orbits, restriction to O(1) sections and remaining worked tests","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"conjugacy of multiplicative-type subgroups into T over k-bar in characteristic p","state":"partial"},{"id":"Layer 5P","remaining":"comparison of the polynomial exponential with the complex Lie-group exponential of GLₙ(ℂ)","state":"partial"},{"id":"Layer 6","remaining":"G = R(G)·G_der as a central isogeny; Z(G) of multiplicative type for reductive G in characteristic p","state":"partial"},{"id":"Layer 6A","remaining":"complements over non-closed fields, conjugacy of all Levi complements by U(k)","state":"partial"},{"id":"Layer 6B","remaining":"base change of A/H over non-affine k-schemes","state":"partial"},{"id":"Layer 7","remaining":"torus conjugacy in characteristic p, general root datum and Weyl quotient, general Tits system, Z(λ) reductive and P(λ) parabolic","state":"partial"},{"id":"Layer 7C","remaining":"root parameterizations in the given group, rank-one isogenies, commutators there, height filtration and ordered coordinates","state":"partial"},{"id":"Layer 7a","remaining":"Lang adapters for stable parabolics, unipotent radicals and connected centralizers","state":"partial"},{"id":"Layer 7b","state":"untouched"},{"id":"Layer 7c","remaining":"F-stable parabolics not given by a cocharacter over the base field; finite-free permutation-bimodule bases","state":"partial"},{"id":"Layer 7d","remaining":"transporter bijection, restriction-side bimodule equivalence and the Mackey isomorphism; needs Layer 7b","state":"partial"},{"id":"Layer 7e","remaining":"units z_U, z_V via gallery reduction to rank one, and instantiation of Λ[G^F]e_U ≃ Λ[G^F]e_V for F-stable parabolics","state":"partial"},{"id":"Layer 7f","remaining":"finite-reductive application through Layer 7e's common-Levi isomorphism","state":"partial"},{"id":"Layer 7h","state":"untouched"},{"id":"Layer 7i","remaining":"everything beyond GLₙ regular characters: the simple-root quotient, Gelfand–Graev representations, multiplicity one, degenerate versions","state":"partial"},{"id":"Layer 8","remaining":"split reductive data over general nonempty bases with the full root datum; pinnings over disconnected bases","state":"partial"},{"id":"Layer 9","remaining":"free jets beyond 𝔾ₐ, Dist_ℤ = Kostant form, Frobenius beyond 𝔾ₐ, smoothness of SO(q), similitude Dickson invariant and GSO(q)","state":"partial"},{"id":"Layer 9D","remaining":"isomorphism and existence theorems beyond pinning existence, relative center and derived group, forms, nilradical filtration","state":"partial"},{"id":"Layer 9E","remaining":"Lang–Steinberg theorem for general Steinberg endomorphisms and the extension of Layers 7a–7f's interfaces to G^σ","state":"partial"},{"id":"Layer 10","remaining":"nonvanishing of ∇(λ) for dominant λ, and Δ(λ), for general split groups; the general Steinberg module","state":"partial"},{"id":"Layer 11","remaining":"Artin's theorem π₁(Conf_n(ℂ)) ≅ braid group with the pure-braid and strand comparisons (11A); spectral quotients and Weyl monodromy (11B–11G)","state":"partial"}],"readme_sha":"3125bd2d3326ebec57c4753d32820cd8a2c654a45f090239fdda0c32fb63ec49","roadmap":"ReductiveGroups","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: ReductiveGroups

This file documents the status of the ReductiveGroups roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 through 4 are done, from the functor of points to tori. Unipotence is now coconnectedness, and vector extensions are classified by `H²`. The root datum of a general reductive group has not been constructed, and finite-field Lanes 7b and 7h have not begun.

### Named results

- **Nagata's theorem.** In characteristic `p > 0`, [a smooth geometrically connected affine group is linearly reductive exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LinearlyReductive/Torus.html#TauCeti.linearlyReductiveCommHopfAlgProperty_iff_torus).
- **Conjugacy of maximal tori and of Borel subgroups.** Over an algebraically closed field of characteristic zero, [any two maximal tori of an affine group of finite type are conjugate by a rational point](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/MaximalTorus.html#TauCeti.HopfIdeal.IsMaximalTorus.exists_conjugate_eq). Over any algebraically closed field, [any two Borel subgroups are conjugate](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/Existence.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.exists_conjugate_eq).
- **Simple representations are determined by their highest weights.** For a smooth connected group over a field, take a cocharacter whose centralizer lies in the torus. Then [two simple representations are isomorphic exactly when their highest weights agree](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/HighestWeight/Simple.html#BialgHom.IsHighestWeight.iff_exists_bijective). For `GLₙ` the classification is complete: [each simple representation is `L(d)` for exactly one dominant weight `d`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/HighestWeight/Classification.html#TauCeti.GeneralLinear.existsUnique_hom_simpleSubcomodule_bijective).
- **Unipotence is coconnectedness.** [An affine group over a field is unipotent exactly when its coordinate Hopf algebra is coconnected](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/Coconnected.html#TauCeti.unipotentCommHopfAlgProperty_iff_isCoconnected), which is Milne's Theorem 14.5.
- **Classification of vector extensions by `H²`.** Fix a linear action. Then [extensions of an affine group by a vector group are isomorphic exactly when their Hochschild classes agree](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/VectorExtension/Classification.html#TauCeti.CommHopfAlgCat.IsShortExact.exists_iso_iff_vectorFactorSetClass_eq). Every class occurs.

### Notable definitions and infrastructure

- **The open cell of a cocharacter.** For a smooth affine group over a field, [multiplication `U(−λ) × Z(λ) × U(λ) → G` is an open immersion](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/BigCell/OpenImmersion.html#BialgHom.isOpenImmersion_specMap_tripleBigCellCoordinateMap).
- **Pinnings.** In characteristic zero, [every split maximal torus of a reductive group and every Borel subgroup containing it belong to a pinning](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Pinning/Existence.html#TauCeti.SplitMaximalTorus.exists_pinning).
- **The Lie group of points.** [The `K`-points of a smooth group scheme form an analytic Lie group](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/Manifold/Group.html#TauCeti.SchemePointTopology.instLieGroupPoints), with étale charts, and over `ℂ` this is a complex Lie group.

### Roadmap coverage

Layers 0, 1, 2, 3 and 4 are done, and Layers 7b and 7h are untouched. All others are partial:

- **Layers 3A, 5, 5P and 6.**
  - 3A has `G(ℂ)` as a Lie group but not the identification of its Lie algebra with the tangent Lie algebra, nor complex orbits.
  - Layer 5 lacks only the conjugacy of multiplicative-type subgroups into a torus in characteristic `p`.
  - 5P has exponential coordinates `U ≅ Lie(U)`, but no comparison with the complex exponential.
  - Layer 6 knows that the radical meets the derived subgroup finitely. It lacks `G = R(G)·G_der` as a central isogeny and a centre of multiplicative type in characteristic `p`.
- **Layers 6A and 6B.** `H²` classification is done. Complements over non-closed fields, conjugacy of all complements by `U(k)`, and 6B's non-affine base change are missing.
- **Layers 7, 7C, 8 and 9D.** These lack:
  - the root datum and Weyl quotient
  - a general Tits system
  - the proofs that `Z(λ)` is reductive and `P(λ)` parabolic
  - split data over general bases
  - 9D's theorems beyond the existence of pinnings
- **Layer 9** has Chevalley commutator formulas in every rank-two case, along with `GPin(q)` and `GSpin(q)` as group schemes. It lacks the distribution and `SO(q)` targets below.
- **Layer 10** is complete for `GLₙ` and `SL₂`. In general, induced modules have simple socles when nonzero, but no `∇(λ)` is known to be nonzero, and there is no `Δ(λ)`. **Layer 11** still needs Artin's theorem and 11B–11G.
- **The finite-field lanes.**
  - 7c is instantiated for dynamic parabolics.
  - 7e lacks its units.
  - 7d and 7f remain abstract.
  - 7i covers only regular characters of `GLₙ`.

## The frontier

- **The root datum of a reductive group.** Root spaces are one-dimensional, and [Weyl elements of a character kernel's centralizer are integral reflections](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SplitTorus/KernelCentralizer/WeylGroup.html#TauCeti.SplitMaximalTorus.existsUnique_reflection_of_mem_centralizerKerWeylGroup). Still to come: coroots, the axioms, and `N(T)/T` as Weyl group.
- **A simple module for each dominant weight.** General induced modules have a simple socle once they are nonzero. What is missing is that they are nonzero for dominant `λ`, and `Δ(λ)`. Both exist only for `GLₙ` and `SL₂`.
- **The Lie algebra of `G(ℂ)`.** The Lie group exists. Identifying its Lie algebra with the tangent Lie algebra would unlock 5P's comparison with the complex exponential.
- **Distributions for Chevalley groups.** Still needed: free jets beyond `𝔾ₐ`, `Dist_ℤ(G)` as the Kostant form, and Frobenius beyond `𝔾ₐ`.
- **The rest of `SO(q)`.** Still needed: smoothness over `R` with reductive fibres, the similitude Dickson invariant, and `GSO(q)`.
