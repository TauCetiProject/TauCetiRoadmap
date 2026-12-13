<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroups","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"homological c_g and conjCores, inner triviality in homology, compatibilities of c_g with res/cor/transfer, quotient action, additivity, permutation modules, discrete comparison","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"a39fce69c4eb7bfb4fbb23aa7d8c15ce67ab948de95baa0554665b2ff995a770","roadmap":"CohomologyOfGroups","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: CohomologyOfGroups

This file documents the status of the CohomologyOfGroups roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is under way, and its cohomological conjugation maps are now mostly in place: c_g, its laws, inner triviality on Tate cohomology, and the combined map `conjRes` with both of its composition laws. The homological side of conjugation, and everything in §§1.2–1.5, has not appeared. The reports so far show no work on Layers 2–8 and cannot rule out earlier work there.

### Named results

- **Inner conjugation is trivial on Tate cohomology.** For a finite group, conjugating by one of its own elements while acting by that element on the coefficients is the identity on Tate cohomology in every degree ([`TauCeti.TateCohomology.map_inner`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Functoriality.html#TauCeti.TateCohomology.map_inner)).
- **Conjugation composes.** Conjugating by h and then by g is conjugating by gh, once g(hHh⁻¹)g⁻¹ is identified with (gh)H(gh)⁻¹, and c_1 is the identity ([`Subgroup.groupCohomologyConj_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#Subgroup.groupCohomologyConj_mul)).
- **`conjRes` depends only on the coset gA.** Replacing g by ga for a ∈ A leaves conjugation-and-restriction unchanged, because the extra inner conjugation acts trivially on Hⁿ(A, M). This is what makes each term of the double coset formula independent of its representative ([`TauCeti.groupCohomology.conjRes_mul_of_mem`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/InnerConjugation.html#TauCeti.groupCohomology.conjRes_mul_of_mem)).
- **`conjRes` composes with restriction.** Following `conjRes` for β by the map along β′ gives `conjRes` for β ∘ β′ ([`TauCeti.groupCohomology.conjRes_comp`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#TauCeti.groupCohomology.conjRes_comp)).

### Notable definitions and infrastructure

- **Conjugation on group cohomology.** [`Subgroup.groupCohomologyConj`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#Subgroup.groupCohomologyConj) is c_g : Hⁿ(H, M) → Hⁿ(gHg⁻¹, M), built with the roadmap's convention. In degree zero it is m ↦ g·m on invariants.
- **Conjugation followed by restriction.** [`TauCeti.groupCohomology.conjRes`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Conjugation.html#TauCeti.groupCohomology.conjRes) is the single compatible-pair map Hⁿ(A, M) → Hⁿ(B, M) along b ↦ g⁻¹β(b)g, for any β : B → G that lands in gAg⁻¹. It is the form in which the double coset formula and the stable element theorem of Layer 7 use conjugation.
- **Coset sums along a tower.** For K ≤ H of finite index, a sum over the cosets of K of an H-invariant orbit map is [H : K] times the sum over the cosets of H ([`Subgroup.sum_out_smul_eq_relIndex_nsmul`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coset/Basic.html#Subgroup.sum_out_smul_eq_relIndex_nsmul)).

### Roadmap coverage

Layer 1 is partial. On the cohomological side of §1.1, these pieces are done:

- c_g, with its identity and composition laws and its degree-zero formula;
- `conjRes`, with its degree-zero formula, its g = 1 case and both composition laws;
- inner triviality on Tate cohomology.

What §1.1 still lacks:

- the homological c_g;
- `conjCores` and its laws;
- inner triviality in homology;
- the compatibilities of c_g with coefficient maps, connecting maps, restriction, corestriction and transfer;
- a stated identification of `conjRes` with c_g when B = gAg⁻¹.

The evidence does not show inner triviality on ordinary cohomology as a standalone statement, though the `conjRes` coset law relies on it. Nothing from §§1.2–1.5 has appeared: the quotient action, additivity, permutation modules, and the comparison of continuous and discrete cohomology. The evidence shows no work on Layers 2–8, from hypercohomology through Tate duality and periodicity. It cannot rule out earlier work there, so those layers are unassessed.

## The frontier

- **Homological conjugation and `conjCores` (§1.1).** Define c_g on Hₙ(H, M) and `conjCores` along b ↦ g⁻¹β(b)g with m ↦ g⁻¹·m. Then prove their composition laws, inner triviality in homology and the degree-zero formula [m] ↦ [g⁻¹·m] on coinvariants.
- **Compatibilities of conjugation (§1.1).** Show that c_g commutes with coefficient maps, connecting maps, restriction, corestriction and transfer, including Tate restriction in every degree. The corestriction compatibility is what moves c_k past corestriction in the double coset formula.
- **The quotient action (§1.2).** Let G/N act on Hⁿ(N, M) and Hₙ(N, M) by qN ↦ c_q, and identify degree zero with Mathlib's quotient-to-invariants and quotient-to-coinvariants functors. This needs inner triviality for ordinary cohomology and homology in usable form.
- **Additivity, permutation modules and discrete continuous cohomology (§§1.3–1.5).** Show that (co)homology commutes with sums and products, prove the orbit decomposition through the projection formula and Shapiro's lemma, and build the comparison Θₙ between continuous cohomology and group cohomology for discrete groups. For finite groups, Θₙ is currently known only to exist.
- **The double coset formula (§7.1).** `conjRes` now supplies the summands `doubleCosetTerm`. The formula still needs the corestriction compatibility of §1.1, the permutation-module work of §1.4 and the Mackey decomposition the roadmap lists as supplied.
