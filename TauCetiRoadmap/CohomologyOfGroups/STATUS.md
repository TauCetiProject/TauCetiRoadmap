<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroups","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"c_g with connecting maps, transfer, homological corestriction and homological coefficient maps; homological quotient action and §1.2 laws; discrete Θₙ (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"group hypercohomology, hyperhomology over general k with its functoriality, the long exact sequences and two spectral sequences","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"only the §4.6 evaluation pairing exists; cochain cup product, connecting-map axioms, identities, diagonal approximations, cap product and §4.7 comparisons","state":"partial"},{"id":"Layer 5","remaining":"Künneth theorem for G × H (§5.1), cohomological cross product (§5.3), Pontryagin ring (§5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"homological double coset formula and the stable element theorem (§7.2)","state":"partial"},{"id":"Layer 8","remaining":"Tate duality (§8.1), periodicity from resolutions (§8.3), periods (§8.4), the periodicity theorem (§8.5)","state":"partial"}],"readme_sha":"9da534b2f72f07b8d933f93bbd38b00a2e00c14e664ee06a829d2309b89408dd","roadmap":"CohomologyOfGroups","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: CohomologyOfGroups

This file documents the status of the CohomologyOfGroups roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly in place. Layers 5, 7 and 8 now each have one complete section: the universal coefficient theorems (§5.2), the cohomological double coset formula (§7.1), and p-groups whose abelian subgroups are cyclic (§8.2). Layer 4 has only its evaluation pairing. Layers 2, 3 and 6 have not begun.

### Named results

- **The double coset formula** — for H of finite index and any K, [restriction to K after corestriction from H](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction/DoubleCoset.html#TauCeti.groupCohomology.corestriction_comp_map_subtype_eq_finsum) is the sum over KsH ∈ K\G/H of cor ∘ c_s ∘ res through K ∩ sHs⁻¹, in every degree. This is the cohomological form only.
- **The universal coefficient theorems** — suppose every k-module has projective dimension at most one and the coefficients are trivial. Then [Hₙ₊₁(G, A) is an extension of Tor₁(Hₙ(G, k), A) by Hₙ₊₁(G, k) ⊗ A](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/UniversalCoefficient.html#groupHomology.universalCoefficientShortComplex_shortExact), and [Hⁿ⁺¹(G, N) is an extension of Hom(Hₙ₊₁(G, k), N) by Ext¹(Hₙ(G, k), N)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/UniversalCoefficient.html#groupCohomology.universalCoefficient_cohomology). Both sequences split, though not naturally.
- **p-groups with cyclic abelian subgroups** — such a finite p-group [is cyclic, or p = 2 and it is generalised quaternion](https://taucetiproject.org/docs/TauCeti/GroupTheory/PGroup/AbelianSubgroup.html#IsPGroup.isCyclic_or_nonempty_mulEquiv_quaternionGroup). The converses are proved as well.
- **The orbit decomposition of permutation (co)homology** — given one point x in each orbit of a G-set X, [Hₙ(G, k[X] ⊗ M) is the direct sum of the Hₙ(G_x, M)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Orbits.html#Rep.groupHomologyOfMulActionTensorEquiv). Dually, [Hⁿ(G, Hom(k[X], M)) is the product of the Hⁿ(G_x, M)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Orbits.html#Rep.groupCohomologyIhomOfMulActionEquiv).
- **Inner automorphisms act trivially** — conjugation by g together with the action of g is the identity on [group cohomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InnerConjugation.html#TauCeti.groupCohomology.map_eq_id_of_inner), on [group homology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/InnerConjugation.html#TauCeti.groupHomology.map_eq_id_of_inner), and on Tate cohomology for finite G.

### Notable definitions and infrastructure

- **`conjRes` and `conjCores`.** [`conjRes`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#TauCeti.groupCohomology.conjRes) and [`conjCores`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Conjugation.html#TauCeti.groupHomology.conjCores) combine conjugation with change of group along any homomorphism. They are the language of Layer 7. `conjRes` is natural in the coefficients and closed under composition, and Shapiro's isomorphism carries it to a coefficient map.
- **The evaluation pairing.** [`Rep.groupCohomologyKronecker`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Kronecker.html#Rep.groupCohomologyKronecker) evaluates Hⁿ(G, Hom(A, N)) on Hₙ(G, A). It is the Kronecker form of §4.6 and the second map of the cohomological universal coefficient sequence. It is bijective in degree zero and for injective N.
- **The Tate cup-and-evaluate pairing.** [`TauCeti.TateCohomology.cupEv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/Evaluation.html#TauCeti.TateCohomology.cupEv) is the pairing in which Tate duality is stated. Its [connecting maps are adjoint up to sign](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/Evaluation.html#TauCeti.TateCohomology.cupEv_δ_left) for sequences split over k, which is the dimension-shifting step of §8.1.

### Roadmap coverage

- **Layer 1 is partial.**
  - §1.3 and §1.4 are done.
  - §1.1 lacks the compatibility of c_g with connecting maps, transfer and homological corestriction, and its homological naturality in the coefficients.
  - §1.2 has only the cohomological quotient representation.
  - §1.5 has not begun.
- **Layer 4 is partial.** Only the evaluation pairing of §4.6 exists. The cochain cup product (§4.1), cap product and comparisons were not found.
- **Layer 5 is partial.** §5.2 is done. The Künneth theorem for G × H (§5.1), the cohomological cross product and the Pontryagin ring are open. Only the [degree-two Künneth equivalence for commutative groups](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Kunneth.html#TauCeti.groupHomology.h2ProdEquiv) exists.
- **Layer 7 is partial.** The cohomological half of §7.1 is done. Its homological form and stable elements (§7.2) are open.
- **Layer 8 is partial.** §8.2 is done. Tate duality, periodicity from resolutions, periods and the periodicity theorem are open.
- **Layers 2, 3 and 6 are untouched.** Searches for group hypercohomology, the tree sequences, Hochschild–Serre and Hopf's formula found nothing.

## The frontier

- **Stable elements (§7.2), cohomological part.** Every ingredient the route names is now present: the double coset formula, [corestriction after restriction as multiplication by the index](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction.html#TauCeti.groupCohomology.map_subtype_id_comp_corestriction), and conjugation invariance. What remains is to define stable classes and prove that restriction identifies Hⁿ(G, M)(p) with them, then the Tate and homological versions.
- **Tate duality (§8.1).** The pairing, the adjointness of connecting maps, and the [vanishing on Hom out of coinduced modules](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Coinduced.html#TauCeti.TateCohomology.isZero_ihom_coindBot) are in place. Still needed: the degree-zero case, the dimension shift to all i ∈ ℤ, and the integral form for free M.
- **The homological double coset formula.** Define `doubleCosetTermHomology` and prove `transfer_comp_cores_eq_finsum`. This needs c_g to commute with transfer and homological corestriction, which are open §1.1 items.
- **The Künneth theorem for products of groups (§5.1).** The [chain-level Künneth sequence](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.html#HomologicalComplex.homologyKunnethShortComplex_shortExact) and its naturality exist. What remains is the Eilenberg–Zilber equivalence C(G; M) ⊗ C(H; N) ≃ C(G × H; M ⊠ N) and the cross product.
- **The cochain cup product (§4.1).** Most of Layer 4 and the comparison §4.7(a), which §8.1 and §8.3 list as a need, wait on it.
