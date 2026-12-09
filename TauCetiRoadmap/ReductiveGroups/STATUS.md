<!--tauceti-status:v1 {"roadmap":"ReductiveGroups","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"derived-functor comparison for rational cohomology; transport of cohomology and induction to rational representations over a field","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"homogeneous quotient representability beyond reduced groups over algebraically closed fields","state":"partial"},{"id":"Layer 3A","remaining":"complex-point comparison, restriction to O(1) sections and remaining worked tests","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"coconnectedness of k[G], central series with Ga quotients, full conjugacy of multiplicative-type subgroups into T over k-bar","state":"partial"},{"id":"Layer 5P","remaining":"realization independence, field-extension and automorphism compatibility, complex Lie exponential comparison","state":"partial"},{"id":"Layer 6","remaining":"Nagata's theorem beyond solvable groups; radical as (Z(G)_red)° over perfect fields and its descent; G = R(G)·G_der; Z(G) of multiplicative type","state":"partial"},{"id":"Layer 6A","remaining":"sections along the unipotent filtration, H² classification of vector extensions, complement construction and conjugacy by U(k)","state":"partial"},{"id":"Layer 6B","remaining":"disconnected subgroups with reductive identity component, scheme-level universal property, base change over k-schemes","state":"partial"},{"id":"Layer 7","remaining":"unconditional torus conjugacy, root datum, centralizer equals torus, completeness of G/B, Bruhat and general parabolic Levi theory","state":"partial"},{"id":"Layer 7C","remaining":"additive root parameterizations, rank-one isogenies, commutators, height filtration and ordered coordinates","state":"partial"},{"id":"Layer 7a","remaining":"Lang adapters for stable parabolics, unipotent radicals and connected centralizers","state":"partial"},{"id":"Layer 7b","state":"untouched"},{"id":"Layer 7c","state":"untouched"},{"id":"Layer 7d","state":"untouched"},{"id":"Layer 7e","state":"untouched"},{"id":"Layer 7f","remaining":"Harish-Chandra to permutation-module adapter","state":"partial"},{"id":"Layer 8","remaining":"split reductive data over general nonempty bases retaining the full root datum","state":"partial"},{"id":"Layer 9","remaining":"integral big cell, all-rank integral Kostant basis, low-rank classical isomorphisms, Chevalley vs group Lie algebra comparison, uniform construction","state":"partial"},{"id":"Layer 9D","remaining":"isomorphism and existence theorems, relative center and derived group, forms, nilradical filtration","state":"partial"},{"id":"Layer 9E","state":"untouched"},{"id":"Layer 10","remaining":"induced, Weyl and simple modules, dominant-weight classification and indexing of Peter-Weyl summands","state":"partial"},{"id":"Layer 11","remaining":"Artin's theorem for plane configurations and the disc comparison (11A); regular-semisimple spectral quotients and Weyl monodromy (11B–11G)","state":"partial"}],"readme_sha":"365fe284aa480491985a6ac24e0af40eaf485141adcd75f03125f8b1457ae9f3","roadmap":"ReductiveGroups","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ReductiveGroups

This file documents the status of the ReductiveGroups roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: the functor-of-points dictionary, the Lie algebra, and tori with diagonalizable groups. Unipotent and solvable groups have most of their structure theory, and Borel subgroups are conjugate over `k̄`. Structure theory proper, the Levi-complement route, the integral Chevalley constructions, highest weights and Layer 11 are partial. The finite-field representation lanes and Steinberg endomorphisms have not begun.

### Named results

- **Conjugacy of Borel subgroups.** Over an algebraically closed field, any two Borel subgroups of a finite-type affine group are conjugate ([`exists_conjugate_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/Existence.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.exists_conjugate_eq)).
- **The semidirect decomposition `G = R_u(G) ⋊ T`.** For a reduced connected group over `k̄`, multiplication `R_u(G) ⋊ T → G` is an isomorphism for any sufficiently large torus `T` ([`isIso_productMapOfNormal_unipotentRadical_of_torus`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/Radical/Torus/Complement.html#TauCeti.FiniteTypeCommHopfAlgCat.isIso_productMapOfNormal_unipotentRadical_of_torus)).
- **The radical of a reductive group is its reduced connected centre.** Over an algebraically closed field, in every characteristic, the solvable radical of a reductive group is the identity component of its reduced centre ([`solvableRadicalDefiningIdeal_eq_reducedConnectedCenterDefiningIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Solvable/Radical/Center.html#TauCeti.reductiveCommHopfAlgProperty.solvableRadicalDefiningIdeal_eq_reducedConnectedCenterDefiningIdeal)).
- **Splitting of vector extensions.** Suppose a linearly reductive group over a field is extended by a vector group on which it acts linearly. Then the extension splits ([`exists_comp_eq_id_of_linearlyReductive`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/VectorExtension/Splitting.html#TauCeti.CommHopfAlgCat.IsShortExact.exists_comp_eq_id_of_linearlyReductive)), and any two splittings are conjugate by a rational point of the kernel ([`exists_mapDomain_eq_conj_of_linearlyReductive`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/VectorExtension/Splitting.html#TauCeti.CommHopfAlgCat.IsShortExact.exists_mapDomain_eq_conj_of_linearlyReductive)).
- **The algebraic Peter–Weyl decomposition.** Over an algebraically closed field, matrix coefficients identify a linearly reductive coalgebra with `⨁ Vᵢ* ⊗ Vᵢ`, the sum over its simple comodules ([`exists_peterWeylEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/LinearlyReductive/PeterWeyl.html#TauCeti.Coalgebra.IsLinearlyReductive.exists_peterWeylEquiv)).

### Notable definitions and infrastructure

- **Rational cohomology.** The [Hochschild complex](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Hochschild/Complex.html#TauCeti.Comodule.hochschildComplex) of a comodule models rational cohomology. It has long exact sequences, cofree acyclicity, a quasi-isomorphic [normalized subcomplex](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Hochschild/Normalized.html#TauCeti.Comodule.quasiIso_inclusionOfHochschildNormalizedComplex) and faithfully flat descent of exactness, which the Levi-complement layer consumes.
- **The Reynolds operator.** For a linearly reductive group, it is [the projection onto the invariants](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/LinearlyReductive/Reynolds.html#TauCeti.Coalgebra.IsLinearlyReductive.reynolds_eq_projection) along the nontrivial simple subcomodules. It is natural and linear over invariants, but not multiplicative, as Milne §12l asks.
- **The integral Chevalley Lie algebra** of a root datum is built from a table of structure constants ([`ChevalleyLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Chevalley/Basic.html#RootPairing.ChevalleyLieAlgebra)). In rank one, its Kostant form has an integral ordered basis.

### Roadmap coverage

Layers 0, 2 and 4 are done.

- **Layer 1** has the tensor-permutation chain isomorphism and induction for point representations. It still lacks:
  - the comparison with derived functors of invariants;
  - transport of cohomology over a field.
- **Layer 5** now has Milne's Corollary 14.18 alongside Corollary 14.12. It lacks:
  - coconnectedness;
  - the `𝔾ₐ` central series;
  - full conjugacy of multiplicative-type subgroups into `T`.
- **Layer 6** has the Reynolds operator, the radical over `k̄`, and compatibility of both radicals with separable base change. It lacks:
  - Nagata's theorem beyond solvable groups;
  - `G = R(G)·G_der`;
  - the radical over a perfect or arbitrary field.
- **Layer 6A** has vector-extension splitting and conjugacy. It lacks:
  - sections along the unipotent filtration;
  - classification of extensions by `H²`;
  - the complement induction.
- **Layer 7** has Borel conjugacy. It lacks unconditional torus conjugacy, the root datum, and Bruhat and parabolic Levi theory.
- **Layer 9** has explicit root subgroups but lacks the integral big cell and the all-rank Kostant basis.
- **Layer 10** has Peter–Weyl over `k̄` and a simple-head argument, but lacks Weyl modules and the dominant-weight classification.
- **Layer 11** has configuration spaces but lacks Artin's theorem and all spectral and monodromy material.

Layers 3, 3A, 5P, 6B, 7C, 7a, 7f, 8 and 9D are partial as before. Layers 7b–7e and 9E are untouched.

## The frontier

- **Characteristic-zero Levi complements.** Build regular sections along the unipotent filtration. Then classify vector extensions by `H²`, and run the induction that constructs a complement and proves `U(k)` acts transitively on complements. The linearly reductive splitting step is in.
- **The radical over a perfect field.** Show that the radical is `(Z(G)_red)°` over a perfect field, using the new separable base-change results. Then prove `G = R(G)·G_der` with the multiplication map a central isogeny.
- **Rational cohomology as derived functors.** Identify Hochschild cohomology with the right derived functors of invariants, using cofree acyclicity and enough injectives. Then transport it to rational representations over a field.
- **Maximal-torus conjugacy.** Remove the hypothesis that both tori conjugate into one fixed maximal torus. Centralizer-equals-torus and the root datum depend on this.
- **The integral big cell and Kostant basis.** Extend the ordered integral basis from rank one to every root datum. Then assemble the ordered root products into `U⁻ × T × U⁺`.
