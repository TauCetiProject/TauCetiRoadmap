<!--tauceti-status:v1 {"roadmap":"ReductiveGroups","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 3A","remaining":"Lie algebra of G(ℂ) as the tangent Lie algebra, complex orbits (3A.5f), projective restriction to O(1) sections (3A.6)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"conjugacy of multiplicative-type subgroups into T over k-bar in characteristic p","state":"partial"},{"id":"Layer 5P","remaining":"comparison of the polynomial exponential with the complex Lie-group exponential of GLₙ(ℂ)","state":"partial"},{"id":"Layer 6","remaining":"G = R(G)·G_der as a central isogeny; Z(G) of multiplicative type for reductive G in characteristic p","state":"partial"},{"id":"Layer 6A","remaining":"complements over non-closed fields, conjugacy of all Levi complements by U(k)","state":"partial"},{"id":"Layer 6B","remaining":"base change of A/H over non-affine k-schemes","state":"partial"},{"id":"Layer 7","remaining":"torus conjugacy in characteristic p, general root datum and Weyl quotient, general Tits system, Z(λ) reductive and P(λ) parabolic","state":"partial"},{"id":"Layer 7C","remaining":"root parameterizations in the given group, rank-one isogenies, commutators there, height filtration and ordered coordinates","state":"partial"},{"id":"Layer 7a","remaining":"Lang adapters for stable parabolics, unipotent radicals and connected centralizers","state":"partial"},{"id":"Layer 7b","state":"untouched"},{"id":"Layer 7c","remaining":"F-stable parabolics not given by a cocharacter over the base field; finite-free permutation-bimodule bases","state":"partial"},{"id":"Layer 7d","remaining":"transporter bijection, restriction-side bimodule equivalence and the Mackey isomorphism; needs Layer 7b","state":"partial"},{"id":"Layer 7e","remaining":"units z_U, z_V via gallery reduction to rank one, and instantiation of Λ[G^F]e_U ≃ Λ[G^F]e_V for F-stable parabolics","state":"partial"},{"id":"Layer 7f","remaining":"finite-reductive application through Layer 7e's common-Levi isomorphism","state":"partial"},{"id":"Layer 7h","state":"untouched"},{"id":"Layer 7i","remaining":"everything beyond GLₙ regular characters: the simple-root quotient, Gelfand–Graev representations, multiplicity one, degenerate versions","state":"partial"},{"id":"Layer 8","remaining":"split reductive data over general nonempty bases with the full root datum; pinnings over disconnected bases","state":"partial"},{"id":"Layer 9","remaining":"free jets beyond 𝔾ₐ, Dist_ℤ = Kostant form, Frobenius and Frobenius kernels beyond 𝔾ₐ, smoothness of SO(q) for general q","state":"partial"},{"id":"Layer 9D","remaining":"isomorphism and existence theorems beyond pinning existence, relative center and derived group, forms, nilradical filtration","state":"partial"},{"id":"Layer 9E","remaining":"Lang–Steinberg theorem for general Steinberg endomorphisms and the extension of Layers 7a–7f's interfaces to G^σ","state":"partial"},{"id":"Layer 10","remaining":"nonvanishing of ∇(λ) for dominant λ, and Δ(λ), for general split groups; the general Steinberg module","state":"partial"},{"id":"Layer 11","remaining":"Artin's theorem π₁(Conf_n(ℂ)) ≅ braid group with the pure-braid and strand comparisons (11A); spectral quotients and Weyl monodromy (11B–11G)","state":"partial"}],"readme_sha":"3125bd2d3326ebec57c4753d32820cd8a2c654a45f090239fdda0c32fb63ec49","roadmap":"ReductiveGroups","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: ReductiveGroups

This file documents the status of the ReductiveGroups roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 through 4 are done, from the functor of points to tori, and groups of multiplicative type are now classified by Galois modules over every field. The root datum of a general reductive group has not been constructed. The finite-field Lanes 7b and 7h have not begun.

### Named results

- **Classification of groups of multiplicative type** — over any field, perfect or not, [the character functor is an equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/MultiplicativeType/Character/Equivalence.html#TauCeti.MultiplicativeTypeCommHopfAlgCat.characterFunctor_isEquivalence) onto finitely generated abelian groups with a continuous Galois action, with tori matching Galois lattices (Milne, Theorem 12.23).
- **Nagata's theorem** — in characteristic `p > 0`, [a smooth geometrically connected affine group is linearly reductive exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LinearlyReductive/Torus.html#TauCeti.linearlyReductiveCommHopfAlgProperty_iff_torus).
- **Conjugacy of maximal tori and of Borel subgroups** — over an algebraically closed field of characteristic zero, [any two maximal tori are conjugate by a rational point](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/MaximalTorus.html#TauCeti.HopfIdeal.IsMaximalTorus.exists_conjugate_eq). Over any algebraically closed field, [any two Borel subgroups are conjugate](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/Existence.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.exists_conjugate_eq).
- **Highest weights determine simple representations** — for a smooth connected group with a cocharacter whose centralizer lies in the torus, [two simple representations are isomorphic exactly when their highest weights agree](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/HighestWeight/Simple.html#BialgHom.IsHighestWeight.iff_exists_bijective). The full classification is known only for `GLₙ` and `SL₂`.
- **Unipotence is coconnectedness** — [an affine group over a field is unipotent exactly when its coordinate Hopf algebra is coconnected](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/Coconnected.html#TauCeti.unipotentCommHopfAlgProperty_iff_isCoconnected) (Milne, Theorem 14.5).

### Notable definitions and infrastructure

- **The open cell of a cocharacter.** For a smooth affine group over a field, [multiplication `U(−λ) × Z(λ) × U(λ) → G` is an open immersion](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/BigCell/OpenImmersion.html#BialgHom.isOpenImmersion_specMap_tripleBigCellCoordinateMap). It now also gives [the triangular factorization of distributions](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/BigCell/Distributions.html#BialgHom.tripleBigCellDistributionEquiv), the field-level model of what Layer 9 needs over `ℤ`.
- **Pinnings.** In characteristic zero, [every split maximal torus of a reductive group and every Borel subgroup containing it belong to a pinning](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Pinning/Existence.html#TauCeti.SplitMaximalTorus.exists_pinning).
- **`GSO(q)`.** For a flat-locally split form of even rank, [the similitude Dickson invariant](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/QuadraticOrthogonal/Dickson/Similitude/Basic.html#TauCeti.QuadraticSimilitude.dicksonMap) extends `D_q` and has [the group scheme `GSO(q)`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/QuadraticOrthogonal/Dickson/SpecialSimilitude.html#TauCeti.QuadraticSimilitude.dicksonKernelGroupScheme) as its kernel. Smoothness and the structure of the fibres are still open.

### Roadmap coverage

Layers 0, 1, 2, 3 and 4 are done, and Layers 7b and 7h are untouched. All others are partial:

- **Layers 3A, 5, 5P and 6.**
  - 3A has [`G(ℂ)` as an analytic Lie group](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/Manifold/Group.html#TauCeti.SchemePointTopology.instLieGroupPoints) and the orbit examples of §3A.2. It lacks the tangent-Lie-algebra comparison, complex orbits and the `O(1)` restriction maps.
  - Layer 5 lacks only the conjugacy of multiplicative-type subgroups into a torus in characteristic `p`.
  - 5P lacks the comparison with the complex exponential.
  - Layer 6 lacks `G = R(G)·G_der` as a central isogeny and a centre of multiplicative type in characteristic `p`.
- **Layers 6A and 6B.** These lack complements over non-closed fields, `U(k)`-conjugacy of all complements, and 6B's non-affine base change.
- **Layers 7, 7C, 8 and 9D.** These lack:
  - the root datum and Weyl quotient
  - a general Tits system
  - the proofs that `Z(λ)` is reductive and `P(λ)` parabolic
  - split data over general bases
  - 9D's theorems beyond pinning existence
- **Layer 9** has rank-two Chevalley commutators, `GSpin(q)`, `GSO(q)` and `Dist(αₚ)`. It lacks the distribution theory of Chevalley groups and smoothness of `SO(q)`.
- **Layer 10** is complete for `GLₙ` and `SL₂` only. **Layer 11** needs Artin's theorem and 11B–11G.
- **The finite-field lanes.**
  - 7c is instantiated for dynamic parabolics.
  - 7e lacks its units.
  - 7d and 7f remain abstract.
  - 7i covers only regular characters of `GLₙ`.

## The frontier

- **The root datum of a reductive group.** Root spaces are one-dimensional, Weyl elements of a character kernel's centralizer are integral reflections, and [the Weyl group of a torus is that of a root datum](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Normalizer/RootDatum.html#BialgHom.weylGroup_eq_map_weylGroup) once that datum is given. What remains is to construct the coroots and the datum itself.
- **A simple module for each dominant weight.** General induced modules have a simple socle once nonzero. What remains is to show they are nonzero for dominant `λ`, and to construct `Δ(λ)`.
- **Distributions for Chevalley groups.** `𝔾ₐ` and `αₚ` are done, and over a field the big cell factors `Dist(G)`. Still needed: free jets beyond `𝔾ₐ`, `Dist_ℤ(G)` as the Kostant form, and Frobenius and Frobenius kernels beyond `𝔾ₐ`.
- **Smoothness of `SO(q)`.** It is known only for the antidiagonal form when `1/2` and `√−1` are present. The general case needs Conrad's orbit-map argument.
- **The Lie algebra of `G(ℂ)`.** Identifying it with the tangent Lie algebra would unlock 5P's comparison of exponentials and 3A's complex orbits.
