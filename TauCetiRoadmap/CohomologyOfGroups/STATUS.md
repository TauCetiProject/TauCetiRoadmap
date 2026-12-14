<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroups","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"homological c_g; compatibilities of c_g with res/cor/transfer/connecting maps; homological and degree-zero quotient action; additivity; permutation modules; discrete Θₙ","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"double coset formula (normal-subgroup case exists) and the stable element theorem","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"9da534b2f72f07b8d933f93bbd38b00a2e00c14e664ee06a829d2309b89408dd","roadmap":"CohomologyOfGroups","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: CohomologyOfGroups

This file documents the status of the CohomologyOfGroups roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. Most of the conjugation package of §1.1 is in place: conjugation on cohomology, `conjRes` and `conjCores` with their laws, and inner triviality in cohomology, homology and Tate cohomology. The quotient action of §1.2 exists on the cohomological side only, and §§1.3–1.5 have barely begun. A search of the tree finds none of the milestones of Layers 2–8.

### Named results

- **Inner automorphisms act trivially.** Conjugating by g ∈ G while acting by g on the coefficients is the identity in every degree, on [group cohomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InnerConjugation.html#TauCeti.groupCohomology.map_eq_id_of_inner), on [group homology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/InnerConjugation.html#TauCeti.groupHomology.map_eq_id_of_inner) (with g⁻¹ acting on the coefficients) and, for finite G, on [Tate cohomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Functoriality.html#TauCeti.TateCohomology.map_inner).
- **Conjugation composes.** c_g ∘ c_h is c_{gh} once g(hHh⁻¹)g⁻¹ is identified with (gh)H(gh)⁻¹, and c_1 is the identity ([`Subgroup.groupCohomologyConj_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#Subgroup.groupCohomologyConj_mul)).
- **`conjRes` depends only on the coset gA.** Replacing g by ga for a ∈ A leaves conjugation-and-restriction unchanged, so each term of the double coset formula is independent of its representative ([`TauCeti.groupCohomology.conjRes_mul_of_mem`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InnerConjugation.html#TauCeti.groupCohomology.conjRes_mul_of_mem)).
- **`conjCores` satisfies the dual laws.** A further change-of-group map composes into β, with no injectivity needed ([`TauCeti.groupHomology.conjCores_comp`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Conjugation.html#TauCeti.groupHomology.conjCores_comp)), and the map depends only on the coset gA ([`TauCeti.groupHomology.conjCores_mul_right`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Conjugation.html#TauCeti.groupHomology.conjCores_mul_right)).
- **A normal subgroup acts trivially on its own cohomology.** For x ∈ N, the conjugation action of x on Hⁿ(N, A) is the identity, so the action of G factors through G ⧸ N ([`TauCeti.groupCohomology.conjNormalMap_eq_id_of_mem`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InnerConjugation.html#TauCeti.groupCohomology.conjNormalMap_eq_id_of_mem)).

### Notable definitions and infrastructure

- **Conjugation on group cohomology.** [`Subgroup.groupCohomologyConj`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#Subgroup.groupCohomologyConj) is c_g : Hⁿ(H, M) → Hⁿ(gHg⁻¹, M) in the roadmap's convention. In degree zero it is m ↦ g·m on invariants.
- **Conjugation combined with restriction and with corestriction.** [`conjRes`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#TauCeti.groupCohomology.conjRes) is Hⁿ(A, M) → Hⁿ(B, M) and [`conjCores`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Conjugation.html#TauCeti.groupHomology.conjCores) is Hₙ(B, M) → Hₙ(A, M). Both run along b ↦ g⁻¹β(b)g for any β : B → G landing in gAg⁻¹. These are the forms in which Layer 7 states the double coset formula and the stable element theorem.
- **The quotient action on cohomology.** [`TauCeti.groupCohomology.quotientConjNormalRepresentation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InnerConjugation.html#TauCeti.groupCohomology.quotientConjNormalRepresentation) makes Hⁿ(N, A) a representation of G ⧸ N. Its invariants are the G-invariants, and on a one-cocycle g acts by n ↦ g·f(g⁻¹ng).

### Roadmap coverage

Layer 1 is partial.

- **§1.1, done:** c_g on cohomology with its laws; `conjRes` and `conjCores` with their composition laws, degree-zero formulas and g = 1 cases; inner triviality in all three theories.
- **§1.1, missing:**
  - a standalone homological c_g;
  - the compatibilities of c_g with coefficient maps, connecting maps, restriction, corestriction and transfer;
  - a stated identification of `conjRes` with c_g when B = gAg⁻¹.
- **§1.2:** only the cohomological quotient representation and its basic laws exist.
- **§1.3:** only a binary case is present, the [cohomology of a biproduct](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Functoriality.html#CategoryTheory.Limits.BinaryBicone.IsBilimit.groupCohomologyProdEquiv).
- **§§1.4–1.5:** nothing has appeared.

Layers 2–8 are untouched. Searches of the tree for hyperhomology, the tree sequences, the group cup and cap products, Künneth, Hochschild–Serre, Hopf's formula, the double coset formula, stable elements, Tate duality and periodicity found no declarations realising them. The library does hold some of the suppliers these layers name, such as inflation–restriction and the vanishing of free-group homology with trivial coefficients.

## The frontier

- **Homological c_g and the compatibilities (§1.1).** Define c_g on Hₙ(H, M) with its composition law and the formula [m] ↦ [g·m] on coinvariants. Then show that c_g commutes with coefficient maps, connecting maps, restriction, corestriction and transfer. The corestriction compatibility is what moves c_k past corestriction in the double coset formula.
- **The quotient action, completed (§1.2).** Still needed:
  - the homological representation of G ⧸ N on Hₙ(N, M);
  - the degree-zero identifications with Mathlib's quotient-to-invariants and quotient-to-coinvariants functors;
  - functoriality and connecting maps;
  - naturality in pairs (G, N);
  - H¹(N, M) ≅ Hom(N^ab, M) as G ⧸ N-representations.

  Inner triviality, the prerequisite, is now available on both sides.
- **Additivity and permutation modules (§§1.3–1.4).** Prove additivity for arbitrary families: homology against direct sums, cohomology against products. Then derive the orbit decomposition of the (co)homology of k[X] ⊗ M through the projection formula and Shapiro's lemma.
- **Discrete continuous cohomology (§1.5).** Build the comparison Θₙ between continuous cohomology and group cohomology for discrete groups, with its naturality and its agreement with the explicit comparisons in degrees 0, 1 and 2.
- **The double coset formula (§7.1).** Its summands now exist in both cohomology and homology. The library already has the case of a normal subgroup ([`TauCeti.groupCohomology.corestriction_comp_map_subtype_eq_sum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction/Normal.html#TauCeti.groupCohomology.corestriction_comp_map_subtype_eq_sum)). The general formula waits on the corestriction compatibility of §1.1 and the permutation-module work of §1.4.
