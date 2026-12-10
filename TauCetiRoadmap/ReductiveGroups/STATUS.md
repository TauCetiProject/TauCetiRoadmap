<!--tauceti-status:v1 {"roadmap":"ReductiveGroups","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c","ts":"2026-12-10T06:04:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"derived-functor comparison for rational cohomology; transport of cohomology and induction to rational representations over a field","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"homogeneous quotient representability beyond reduced groups over algebraically closed fields","state":"partial"},{"id":"Layer 3A","remaining":"complex-point comparison, restriction to O(1) sections and remaining worked tests","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"coconnectedness of k[G]; full conjugacy of multiplicative-type subgroups into T over k-bar","state":"partial"},{"id":"Layer 5P","remaining":"realization independence, naturality along homomorphisms, field-extension and automorphism compatibility, complex Lie exponential comparison","state":"partial"},{"id":"Layer 6","remaining":"Nagata beyond solvable groups; radical as (Z(G)_red)° over perfect fields; G = R(G)·G_der; Z(G) of multiplicative type in characteristic p","state":"partial"},{"id":"Layer 6A","remaining":"sections along the unipotent filtration, H² classification of vector extensions, complement construction and conjugacy by U(k)","state":"partial"},{"id":"Layer 6B","remaining":"base change of A/H over non-affine k-schemes","state":"partial"},{"id":"Layer 7","remaining":"unconditional torus conjugacy, root datum, centralizer equals torus, completeness of G/B, Bruhat and general parabolic Levi theory","state":"partial"},{"id":"Layer 7C","remaining":"additive root parameterizations, rank-one isogenies, commutators, height filtration and ordered coordinates","state":"partial"},{"id":"Layer 7a","remaining":"Lang adapters for stable parabolics, unipotent radicals and connected centralizers","state":"partial"},{"id":"Layer 7b","state":"untouched"},{"id":"Layer 7c","state":"untouched"},{"id":"Layer 7d","state":"untouched"},{"id":"Layer 7e","state":"untouched"},{"id":"Layer 7f","remaining":"Harish-Chandra to permutation-module adapter","state":"partial"},{"id":"Layer 8","remaining":"split reductive data over general nonempty bases retaining the full root datum","state":"partial"},{"id":"Layer 9","remaining":"integral big cell, all-rank integral Kostant basis, low-rank classical isomorphisms, Chevalley vs group Lie algebra comparison, uniform construction","state":"partial"},{"id":"Layer 9D","remaining":"isomorphism and existence theorems, relative center and derived group, forms, nilradical filtration","state":"partial"},{"id":"Layer 9E","state":"untouched"},{"id":"Layer 10","remaining":"induced and Weyl modules, dominant-weight classification and indexing of Peter-Weyl summands","state":"partial"},{"id":"Layer 11","remaining":"Artin's theorem for plane configurations and the disc comparison (11A); regular-semisimple spectral quotients and Weyl monodromy (11B–11G)","state":"partial"}],"readme_sha":"59ab55c9bc4a45caaebe38787d091f81421c8f3fa65ce35b9ea55a11ab1f5a5f","roadmap":"ReductiveGroups","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c"}-->
# Status: ReductiveGroups

This file documents the status of the ReductiveGroups roadmap up until `8794d86` (2026-12-10T06:04:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: the functor-of-points dictionary, the Lie algebra, and tori with diagonalizable groups. Unipotent groups have most of their structure theory, Borel subgroups are conjugate over `k̄`, and Matsushima's criterion now covers disconnected subgroups. Structure theory proper, the Levi-complement route, the integral Chevalley constructions, highest weights and Layer 11 are partial. The finite-field representation lanes and Steinberg endomorphisms have not begun.

### Named results

- **Conjugacy of Borel subgroups.** Over an algebraically closed field, any two Borel subgroups of a finite-type affine group are conjugate ([`exists_conjugate_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Borel/Conjugacy/Existence.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.exists_conjugate_eq)).
- **The radical of a reductive group is its reduced connected centre.** This holds over an algebraically closed field, in every characteristic ([`solvableRadicalDefiningIdeal_eq_reducedConnectedCenterDefiningIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Solvable/Radical/Center.html#TauCeti.reductiveCommHopfAlgProperty.solvableRadicalDefiningIdeal_eq_reducedConnectedCenterDefiningIdeal)).
- **Unipotent groups are nilpotent.** A unipotent group has a central normal series whose quotients are subgroups of `𝔾_a`, so its points over every algebra form a nilpotent group. This is Milne's Proposition 14.21 ([`exists_isDescendingCentralSeries`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/CentralSeries.html#TauCeti.unipotentCommHopfAlgProperty.exists_isDescendingCentralSeries)).
- **Matsushima's criterion for disconnected subgroups.** In characteristic zero, take a closed subgroup `N` whose geometric identity component is reductive. Then `G/N` is the spectrum of the invariants `O(G)^N` ([`isIso_fppfHomogeneousQuotientToCoinvariantsPoints_of_reductive_identityComponent`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Coinvariants.html#TauCeti.HopfIdeal.isIso_fppfHomogeneousQuotientToCoinvariantsPoints_of_reductive_identityComponent)).
- **The algebraic Peter–Weyl decomposition.** Over an algebraically closed field, matrix coefficients identify a linearly reductive coalgebra with `⨁ Vᵢ* ⊗ Vᵢ` ([`exists_peterWeylEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/LinearlyReductive/PeterWeyl.html#TauCeti.Coalgebra.IsLinearlyReductive.exists_peterWeylEquiv)).

### Notable definitions and infrastructure

- **Rational cohomology.** The [Hochschild complex](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Hochschild/Complex.html#TauCeti.Comodule.hochschildComplex) of a comodule models rational cohomology. It has long exact sequences, cofree acyclicity and faithfully flat descent of exactness.
- **The Reynolds operator.** For a linearly reductive group, it is [the projection onto the invariants](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/LinearlyReductive/Reynolds.html#TauCeti.Coalgebra.IsLinearlyReductive.reynolds_eq_projection) along the nontrivial simple subcomodules. It is linear over the invariants but not multiplicative.
- **The integral Chevalley Lie algebra** of a root datum is built from a table of structure constants ([`ChevalleyLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Chevalley/Basic.html#RootPairing.ChevalleyLieAlgebra)). In rank one, its Kostant form has an integral ordered basis.

### Roadmap coverage

Layers 0, 2 and 4 are done.

- **Layer 1** has induction read on points, flat base change of induction and the Hochschild tools. It lacks the comparison with derived functors and the transport to rational representations over a field.
- **Layer 5** has Milne's Corollaries 14.12 and 14.18, Proposition 14.21 and `G = R_u(G) ⋊ T` over `k̄`. Its derived-series test for solvability now needs only geometric reducedness. It lacks coconnectedness and full conjugacy of multiplicative-type subgroups into `T`.
- **Layer 6** has the radical over `k̄` and separable base change of both radicals. The centre is of multiplicative type for linearly reductive groups, and so for reductive groups in characteristic zero. It lacks:
  - that statement for reductive groups in positive characteristic;
  - `G = R(G)·G_der`;
  - the radical over a perfect field;
  - Nagata's theorem beyond solvable groups.
- **Layer 6B** has the disconnected Matsushima criterion, the universal property among all schemes, the kernel pair and base change along `k`-algebras. Base change over non-affine `k`-schemes is not established.
- **Layer 7** has Borel conjugacy and normalizer points over `k̄`. It lacks unconditional torus conjugacy, the root datum, and Bruhat and parabolic Levi theory.
- **Layer 9** has explicit root subgroups and the `GSp₂ₘ` exact sequence. It lacks the integral big cell and the all-rank Kostant basis.
- **Layer 10** has Peter–Weyl over `k̄` and highest-weight uniqueness for simple comodules. It lacks Weyl modules and the dominant-weight classification.

Layers 3, 3A, 5P, 6A, 7C, 7a, 7f, 8, 9D and 11 are partial as before. Layers 7b–7e and 9E are untouched.

## The frontier

- **Characteristic-zero Levi complements.** Build regular sections along the unipotent filtration. Next, classify vector extensions by `H²` and construct a complement by induction, with `U(k)` acting transitively on complements.
- **The radical and centre over general fields.** Show that over a perfect field the radical is `(Z(G)_red)°`. Then prove `G = R(G)·G_der` with a central-isogeny multiplication map. Prove that `Z(G)` is of multiplicative type for reductive groups in positive characteristic.
- **Rational cohomology as derived functors.** Identify Hochschild cohomology with the right derived functors of invariants. Then transport it to rational representations over a field.
- **Maximal-torus conjugacy.** Remove the hypothesis that both tori conjugate into one fixed maximal torus. Centralizer-equals-torus, the root datum and the Weyl quotient `N(k)/T(k)` depend on it.
- **The integral big cell and Kostant basis.** Extend the ordered integral basis from rank one to every root datum. Then assemble the ordered root products into `U⁻ × T × U⁺`.
