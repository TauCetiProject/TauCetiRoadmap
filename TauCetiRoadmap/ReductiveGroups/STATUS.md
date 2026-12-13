<!--tauceti-status:v1 {"roadmap":"ReductiveGroups","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306","ts":"2026-12-12T13:41:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"transport of rational cohomology, with connecting maps, to rational representations over a field","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"every normal subgroup as a kernel and quotient representability for nonreduced groups","state":"partial"},{"id":"Layer 3A","remaining":"complex-point comparison, restriction to O(1) sections and remaining worked tests","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"coconnectedness of k[G]; full conjugacy of multiplicative-type subgroups into T over k-bar","state":"partial"},{"id":"Layer 5P","remaining":"realization independence, naturality along homomorphisms, field-extension and automorphism compatibility, complex Lie exponential comparison","state":"partial"},{"id":"Layer 6","remaining":"Nagata beyond solvable groups; radical as (Z(G)_red)° over perfect fields; G = R(G)·G_der; Z(G) of multiplicative type in characteristic p","state":"partial"},{"id":"Layer 6A","remaining":"sections along the unipotent filtration, H² classification of vector extensions, complement construction and conjugacy by U(k)","state":"partial"},{"id":"Layer 6B","remaining":"base change of A/H over non-affine k-schemes","state":"partial"},{"id":"Layer 7","remaining":"unconditional torus conjugacy, general root datum and Weyl quotient, completeness of G/B, general Tits system, parabolic Levi theory","state":"partial"},{"id":"Layer 7C","remaining":"additive root parameterizations, rank-one isogenies, commutators, height filtration and ordered coordinates","state":"partial"},{"id":"Layer 7a","remaining":"Lang adapters for stable parabolics, unipotent radicals and connected centralizers","state":"partial"},{"id":"Layer 7b","state":"untouched"},{"id":"Layer 7c","state":"untouched"},{"id":"Layer 7d","state":"untouched"},{"id":"Layer 7e","state":"untouched"},{"id":"Layer 7f","remaining":"Harish-Chandra to permutation-module adapter","state":"partial"},{"id":"Layer 8","remaining":"split reductive data over general nonempty bases retaining the full root datum","state":"partial"},{"id":"Layer 9","remaining":"integral big cell, all-rank integral Kostant basis, low-rank classical isomorphisms, Chevalley vs group Lie algebra comparison, uniform construction","state":"partial"},{"id":"Layer 9D","remaining":"isomorphism and existence theorems, relative center and derived group, forms, nilradical filtration","state":"partial"},{"id":"Layer 9E","state":"untouched"},{"id":"Layer 10","remaining":"induced and Weyl modules for general split groups, dominant-weight classification and indexing of Peter-Weyl summands","state":"partial"},{"id":"Layer 11","remaining":"Artin's theorem for plane configurations and the disc comparison (11A); regular-semisimple spectral quotients and Weyl monodromy (11B–11G)","state":"partial"}],"readme_sha":"b343f83ccda6e4be6000ae5c5771bc3b8cf7b61f2f3bbf37a6dba3de8cf04ef3","roadmap":"ReductiveGroups","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306"}-->
# Status: ReductiveGroups

This file documents the status of the ReductiveGroups roadmap up until `8453fb1` (2026-12-12T13:41:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: the functor-of-points dictionary, the Lie algebra, and tori with diagonalizable groups. Representations and quotients are close to done. Structure theory has Borel conjugacy and the Weyl groups of `GLₙ` and `SLₙ`, but no root datum for a general reductive group. The Levi-complement route, the integral Chevalley constructions, highest weights and Layer 11 are partial. The finite-field representation lanes and Steinberg endomorphisms have not begun.

### Named results

- **The Takeuchi correspondence.** Over a field, normal Hopf ideals and Hopf subalgebras correspond, and normal closed subgroups correspond to quotients. In general [the Galois connection is a coinsertion](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Takeuchi/Coinsertion.html#TauCeti.CommHopfAlgCat.gciKernelHopfIdealCoinvariants). For geometrically reduced groups of finite type it is [an order isomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Takeuchi/GeometricallyReduced.html#TauCeti.CommHopfAlgCat.HopfSubalgebra.orderIsoNormalHopfIdeal).
- **Rational cohomology as derived functors.** For a comodule over a flat bialgebra, [the right derived functors of invariants are Hochschild cohomology](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Derived.html#TauCeti.Comodule.Cohomology.rightDerivedFixedFunctorIso).
- **The algebraic Peter–Weyl theorem over any field.** A linearly reductive coalgebra is [the sum of the `Vᵢ* ⊗ Vᵢ`, balanced over the endomorphism division algebras](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/LinearlyReductive/PeterWeyl.html#TauCeti.Coalgebra.IsLinearlyReductive.balancedPeterWeylEquiv). Over an algebraically closed field this is `⨁ Vᵢ* ⊗ Vᵢ`.
- **Conjugacy of Borel subgroups.** Over an algebraically closed field, any two Borel subgroups of a finite-type affine group are conjugate ([`exists_conjugate_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/Existence.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.exists_conjugate_eq)).
- **The Weyl group of `SL_{r+1}`.** Over every domain, the Weyl quotient `N(R)/T(R)` of the diagonal torus [is the Weyl group of the root datum](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/DiagonalTorus/WeylGroup/Scheme.html#TauCeti.SpecialLinear.diagonalNormalizerPointsQuotientMulEquivWeylGroup), of order `(r+1)!`. The same holds [for `GL_N`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Root/WeylGroup.html#TauCeti.GeneralLinear.diagonalNormalizerPointsQuotientMulEquivWeylGroup).

### Notable definitions and infrastructure

- **The cobar resolution.** [It resolves a comodule by cofree comodules](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Hochschild/Resolution.html#TauCeti.Comodule.cobarResolution), and its invariants are the Hochschild complex. This ties the explicit complex to derived functors.
- **Faithful flatness of Hopf algebra maps.** Over a field, [a morphism of commutative Hopf algebras is faithfully flat exactly when it is injective](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#CommHopfAlgCat.Hom.faithfullyFlat_iff_injective). This is the descent input for Takeuchi, for quotients and for [monomorphisms being closed immersions](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/Monomorphism.html#CommHopfAlgCat.Hom.mono_hopfSpec_map_iff_isClosedImmersion).
- **The integral Chevalley Lie algebra** of a root datum is built from a table of structure constants ([`ChevalleyLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Chevalley/Basic.html#RootPairing.ChevalleyLieAlgebra)).

### Roadmap coverage

Layers 0, 2 and 4 are done.

- **Layer 1** has induction, Frobenius reciprocity on point representations, enough injectives and the derived-functor comparison. What remains is to transport cohomology, with its connecting maps, to rational representations over a field.
- **Layer 3** has monomorphisms as closed immersions, with no reducedness assumption. It has the Takeuchi isomorphism for geometrically reduced groups. Nonreduced normal subgroups, such as `μ_p ⊂ μ_{p²}`, are not yet known to be kernels.
- **Layer 6** lacks the following:
  - the multiplicative-type centre in positive characteristic;
  - `G = R(G)·G_der`;
  - the radical as `(Z(G)_red)°` over a perfect field;
  - Nagata's theorem beyond solvable groups.
- **Layer 7** has the following:
  - Borel conjugacy;
  - torus conjugacy for `GLₙ`, `SLₙ` and `Sp₂ₘ`;
  - Weyl quotients and torus centralizers for `GLₙ` and `SLₙ`;
  - the fact that a cocharacter of a reductive group is central exactly when its dynamic unipotent subgroup is trivial.

  It lacks unconditional torus conjugacy, the root datum of a general reductive group, completeness of `G/B`, the general Tits system and parabolic Levi theory.
- **Layer 10** has Peter–Weyl over every field and binary forms as an induced `SL₂`-module. Modules induced to `GLₙ` from parabolics have simple socle, and polynomial `GLₙ`-modules are characterized by nonnegative weights. It lacks `∇(λ)` and Weyl modules for general split groups, as well as the dominant-weight classification.

Layers 3A, 5, 5P, 6A, 6B, 7C, 7a, 7f, 8, 9, 9D and 11 are partial as before. Layers 7b–7e and 9E are untouched.

## The frontier

- **Quotients by nonreduced normal subgroups.** Show that every normal closed subgroup is the kernel of its coinvariant quotient. This would extend the Takeuchi isomorphism beyond the geometrically reduced case and complete Milne's Theorem 5.14.
- **The root datum of a reductive group.** Construct roots, coroots and the Weyl quotient `N(k)/T(k)` for a general split reductive group. The `GLₙ` and `SLₙ` cases are done. Unconditional maximal-torus conjugacy is the prerequisite.
- **Characteristic-zero Levi complements.** Build regular sections along the unipotent filtration. Then classify vector extensions by `H²`, which is now a derived functor, and construct a complement.
- **The radical and centre over general fields.** Prove that `G = R(G)·G_der` and that the radical is `(Z(G)_red)°` over a perfect field. Show that `Z(G)` is of multiplicative type in positive characteristic.
- **Induced and Weyl modules for split groups.** Extend the `GLₙ` socle result to `∇(λ)` for split reductive groups, then classify simple modules by dominant weights.
