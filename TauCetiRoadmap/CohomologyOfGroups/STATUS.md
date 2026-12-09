<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroups","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"homological c_g, inner triviality in ordinary (co)homology, conjRes/conjCores, quotient action, additivity, permutation modules, discrete comparison","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"d68f9c8e2aede7a040f35920cd88cbe51875ab298a594a0872462177d1963287","roadmap":"CohomologyOfGroups","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: CohomologyOfGroups

This file documents the status of the CohomologyOfGroups roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has started. Conjugation on group cohomology is defined, and its basic laws are proved. Its Tate-cohomology counterpart, triviality under inner conjugation, is also proved. This is the first report for the roadmap and it sees only its most recent work. That work touches nothing in Layers 2–8, and this report cannot say whether anything landed there earlier.

### Named results

- **Inner conjugation is trivial on Tate cohomology.** For a finite group, conjugating by one of its own elements and acting by that element on the coefficients induces the identity on Tate cohomology in every degree. This is the Tate case of the inner-triviality statement in §1.1 ([`TauCeti.TateCohomology.map_inner`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Functoriality.html#TauCeti.TateCohomology.map_inner)).
- **Conjugation composes.** For a subgroup H, conjugating first by h and then by g agrees with conjugating by gh, once g(hHh⁻¹)g⁻¹ is identified with (gh)H(gh)⁻¹. Conjugation by 1 is the identity ([`Subgroup.groupCohomologyConj_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#Subgroup.groupCohomologyConj_mul), [`Subgroup.groupCohomologyConj_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#Subgroup.groupCohomologyConj_one)).

### Notable definitions and infrastructure

- **Conjugation on group cohomology.** [`Subgroup.groupCohomologyConj`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#Subgroup.groupCohomologyConj) is the map c_g from Hⁿ(H, M) to Hⁿ(gHg⁻¹, M). It is built as the map induced by pulling back along x ↦ g⁻¹xg together with the action of g on the coefficients, exactly as the roadmap's conventions prescribe. In degree zero it is m ↦ g·m on invariants. This map is what §1.2, the double coset formula and the stable element theorem are all phrased in terms of.
- **Coset sums along a tower.** For subgroups K ≤ H of finite index, a sum over the cosets of K of an H-invariant orbit map is [H : K] times the corresponding sum over the cosets of H ([`Subgroup.sum_out_smul_eq_relIndex_nsmul`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coset/Basic.html#Subgroup.sum_out_smul_eq_relIndex_nsmul)). The same tower rule is proved for the relative norm ([`Representation.relNorm_apply_eq_relIndex_nsmul_relNorm_apply`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RelativeNorm.html#Representation.relNorm_apply_eq_relIndex_nsmul_relNorm_apply)).

### Roadmap coverage

Layer 1 is partial. In §1.1, only these pieces are done: cohomological conjugation with its identity and composition laws and its degree-zero formula, plus inner triviality in Tate cohomology. The rest of §1.1 is missing:

- the homological conjugation map;
- inner triviality for ordinary cohomology and homology;
- the compatibilities with coefficient maps, connecting maps, restriction, corestriction and transfer;
- `conjRes` and `conjCores`.

Nothing from §§1.2–1.5 appears in the evidence: the quotient action, additivity, permutation modules over a G-set, and the comparison of continuous and discrete cohomology. The evidence shows no work on Layers 2–8, from hypercohomology through Tate duality and periodicity, but it cannot rule out earlier work, so those layers are unassessed here.

## The frontier

- **Finish conjugation (§1.1).** What remains:
  - the homological map c_g;
  - inner triviality for g ∈ H on Hⁿ(H, M) and Hₙ(H, M) for an arbitrary group;
  - compatibility with restriction, corestriction, transfer and connecting maps;
  - the composite maps `conjRes` and `conjCores`, with their composition laws.
- **The quotient action (§1.2).** Let G/N act on Hⁿ(N, M) and Hₙ(N, M), and identify the degree-zero case with Mathlib's quotient-to-invariants and quotient-to-coinvariants functors. This needs inner triviality in ordinary cohomology and homology.
- **Additivity and permutation modules (§§1.3–1.4).** Prove that (co)homology commutes with sums and products. Then prove the orbit decomposition Hₙ(G, k[X] ⊗ M) ≅ ⊕ Hₙ(G_x, M) and its cohomological dual, through the projection formula and Shapiro's lemma that the roadmap lists as supplied.
- **Discrete continuous cohomology (§1.5).** Build the comparison isomorphism Θₙ between continuous cohomology and group cohomology for a discrete group with discrete coefficients. At present Tau Ceti has only an existence statement for finite groups, as the README notes.
- **The double coset formula (§7.1).** This is the first downstream payoff of conjugation. It needs `conjRes` from §1.1 and the permutation-module work of §1.4, together with the Mackey decomposition the roadmap lists as supplied.
