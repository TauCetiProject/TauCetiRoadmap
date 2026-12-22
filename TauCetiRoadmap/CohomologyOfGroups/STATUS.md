<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroups","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"c_g compatibilities (coefficients, connecting maps, restriction, transfer, homological cores); homological quotient action and §1.2 laws; discrete Θₙ (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"hypercohomology, and hyperhomology over general k with its functoriality; check whether the existing group hyperhomology already covers general k","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"doubleCosetTerm and the general double coset formula (normal-subgroup case exists), its homological form, and the stable element theorem","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"9da534b2f72f07b8d933f93bbd38b00a2e00c14e664ee06a829d2309b89408dd","roadmap":"CohomologyOfGroups","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: CohomologyOfGroups

This file documents the status of the CohomologyOfGroups roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is the only layer under way, and most of it is now in place. Additivity (§1.3) and permutation modules with Shapiro's lemma (§1.4) are done. Conjugation (§1.1) has both its cohomological and homological forms, but most of its compatibilities are still missing. The quotient action (§1.2) exists only in cohomology, and the comparison with continuous cohomology (§1.5) has not begun. A search of the tree finds none of the milestones of Layers 2–8.

### Named results

- **The orbit decomposition of permutation (co)homology.** For a G-set X with one chosen point x in each orbit, [Hₙ(G, k[X] ⊗ M) is the direct sum of the Hₙ(G_x, M)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Orbits.html#Rep.groupHomologyOfMulActionTensorEquiv). Dually, [Hⁿ(G, Hom(k[X], M)) is the product of the Hⁿ(G_x, M)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Orbits.html#Rep.groupCohomologyIhomOfMulActionEquiv).
- **Additivity.** For an arbitrary family, [homology commutes with direct sums](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/DirectSums.html#CategoryTheory.Limits.IsColimit.groupHomologyDirectSumEquiv) and [cohomology with products](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Products.html#CategoryTheory.Limits.IsLimit.groupCohomologyPiEquiv), naturally in the family. The product statement accepts any limiting cone, so a finite direct sum is covered too.
- **Shapiro's lemma for induced representations.** For any representation X of a subgroup S, there are isomorphisms [Hₙ(G, Ind X ⊗ M) ≅ Hₙ(S, X ⊗ Res M)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Induced/Tensor.html#TauCeti.groupHomology.indTensorIso) and [Hⁿ(G, Hom(Ind X, M)) ≅ Hⁿ(S, Hom(X, Res M))](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InducedHom.html#TauCeti.groupCohomology.ihomIndIso). Taking X to be a character gives the README's twisted case.
- **Inner automorphisms act trivially.** Conjugation by g together with the action of g is the identity in every degree. This holds on [group cohomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InnerConjugation.html#TauCeti.groupCohomology.map_eq_id_of_inner), on [group homology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/InnerConjugation.html#TauCeti.groupHomology.map_eq_id_of_inner) and, for finite G, on [Tate cohomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Functoriality.html#TauCeti.TateCohomology.map_inner). In particular c_g is the identity for g ∈ H.
- **Corestriction is invariant under conjugation.** For U of finite index, [corestriction from gUg⁻¹ after c_g is corestriction from U](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction/Conjugation.html#Subgroup.groupCohomologyConj_comp_corestriction). This is what moves c_k past corestriction in the double coset formula.

### Notable definitions and infrastructure

- **Conjugation in both theories.** [`Subgroup.groupCohomologyConj`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#Subgroup.groupCohomologyConj) and [`Subgroup.groupHomologyConj`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Conjugation.html#Subgroup.groupHomologyConj) are c_g in the roadmap's convention. Each comes with c_1 = id, c_g ∘ c_h = c_{gh}, and its degree-zero formula.
- **`conjRes` and `conjCores`.** [`conjRes`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#TauCeti.groupCohomology.conjRes) and [`conjCores`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Conjugation.html#TauCeti.groupHomology.conjCores) combine conjugation with restriction and corestriction along any β : B → G. Their composition and coset-independence laws are proved, and both are identified with c_g. They are the maps in which Layer 7 states its terms.
- **The quotient action on cohomology.** [`TauCeti.groupCohomology.quotientConjNormalRepresentation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InnerConjugation.html#TauCeti.groupCohomology.quotientConjNormalRepresentation) makes Hⁿ(N, A) a representation of G ⧸ N whose invariants are the G-invariants.

### Roadmap coverage

Layer 1 is partial. Its sections stand as follows:

- **§1.3 and §1.4:** done.
- **§1.1:** done except for the compatibilities of c_g with coefficient maps, connecting maps, restriction, transfer and homological corestriction. The compatibility with cohomological corestriction is proved.
- **§1.2:** has only the cohomological representation.
- **§1.5:** not begun. The library asserts only that some isomorphism with continuous cohomology exists, and only for finite groups.

Layers 2–8 are untouched. Searches for hypercohomology, the tree sequences, group cup and cap products, Künneth, Hochschild–Serre, Hopf's formula for H₂, the double coset formula, stable elements, Tate duality and periodicity found nothing that realises them. The library does hold several suppliers the README names:

- a group hyperhomology with independence of the resolution and its spectral sequence;
- the vanishing of the homology of free groups in degrees 2 and above;
- the [continuous Mackey formula](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Corestriction/Mackey/AllDegrees.html#TauCeti.ContinuousCohomology.corestriction_mackey) for profinite groups.

## The frontier

- **The rest of §1.1.** Prove that c_g commutes with coefficient maps, connecting maps, restriction, transfer and homological corestriction. The last of these is the homological analogue of the corestriction invariance above, and the homological double coset formula uses it.
- **The double coset formula (§7.1).** Its cohomological ingredients are all present:
  - `conjRes`;
  - corestriction invariance under conjugation;
  - Shapiro's lemma for induced modules;
  - the Mackey decomposition.

  The [normal-subgroup case](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction/Normal.html#TauCeti.groupCohomology.corestriction_comp_map_subtype_eq_sum) is already proved. What remains is `doubleCosetTerm` and the general finite sum, then the homological form.
- **The quotient action, completed (§1.2).** Still needed:
  - the homological representation of G ⧸ N on Hₙ(N, M);
  - the degree-zero identifications with Mathlib's quotient functors;
  - functoriality, connecting maps and naturality in pairs;
  - H¹(N, M) ≅ Hom(N^ab, M) as G ⧸ N-representations.
- **Discrete continuous cohomology (§1.5).** Build the named comparison Θₙ for discrete groups, with its naturality and its agreement with the explicit comparisons in degrees 0, 1 and 2.
- **Hypercohomology (§2.1).** Define group hypercohomology and connect it to the existing hyperhomology. Check first whether that hyperhomology is already stated over an arbitrary ring k, since the README presents it as integral.
