<!--tauceti-status:v1 {"roadmap":"Regularity","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"d6c5231af3b8f4566225a1172978a6b7dfab42417bf3a89825316ae8e86aab93","roadmap":"Regularity","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: Regularity

This file documents the status of the Regularity roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. The graph tower (Layers 0–4) is complete, and so is the arity-3 tower (Layers 5–9). That includes both of its summits: the strong arity-3 regular approximation theorem, and its composition with induced counting. Nothing the README names as a target is still open. Recent work has added worked examples and tightened supporting lemmas.

### Named results

- **The strong arity-3 regular approximation theorem** — every coloring of the triples of a large enough finite set is within ε|V|³/6 edits of a coloring that is regular over a triadic complex of bounded complexity. The complex has at least t₀ equitable cells and a lower skeleton regular at the scheduled error. The edited coloring is top-regular at the scheduled tolerance and rank over all but an ε-proportion of polyads ([`exists_strong_regular_approximation3`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/Triadic/RegularApproximation.html#TauCeti.Colored3Graph.exists_strong_regular_approximation3)).
- **Regular approximation with induced counting** — every large host has such an approximation, and along it the labelled induced copies of a fixed colored pattern on `k` vertices match the prediction to within `ε|V|^k`. This is the roadmap's endpoint ([`exists_strong_regular_approximation3_counting`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/Triadic/RegularApproximation.html#TauCeti.Colored3Graph.exists_strong_regular_approximation3_counting)).
- **The arity-3 induced counting lemma** — suppose a coloring is close in edit distance to one that is regular over a triadic complex. Then its induced copies of any fixed colored pattern are predicted by cell sizes, pair-color densities and relative top densities ([`abs_inducedCopyCount_sub_expectedInducedCount_le_of_topRegular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/Triadic/InducedCounting.html#TauCeti.Colored3Graph.abs_inducedCopyCount_sub_expectedInducedCount_le_of_topRegular)). A [half-clique coloring](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/Triadic/HalfClique.html#TauCeti.Colored3Graph.lt_inducedCopyCount_clique_sub_expectedInducedCount) shows that top regularity cannot be dropped.
- **Strong graph regularity with induced counting** — from any equipartition there are nested equipartitions: a uniform coarse level, a fine level uniform at a scheduled scale, and a small energy gap between them ([`exists_strong_regular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Regularity/Graph/StrongRegularity.html#SimpleGraph.exists_strong_regular)). Their coarse densities predict induced three-vertex counts ([`inducedGraphCount3_estimate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Regularity/Graph/StrongRegularity.html#SimpleGraph.StrongRegular.inducedGraphCount3_estimate)).
- **Finite Frieze–Kannan weak regularity** — every finite graph has a partition into at most `4^⌈1/ε²⌉` parts whose stepped prediction matches the edge count on every rectangle to within `ε|V|²` ([`frieze_kannan`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Regularity/Graph/FriezeKannan.html#SimpleGraph.frieze_kannan)).

### Notable definitions and infrastructure

- **Strong regular approximations** — [`IsStrongRegularApproximation3`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/Triadic/RegularApproximation.html#TauCeti.Colored3Graph.IsStrongRegularApproximation3) bundles the edit bound, the polyad decomposition, lower-skeleton regularity, top regularity over most polyads and the complexity bound. It is monotone in its parameters and survives [edits of the input](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/Triadic/RegularApproximation.html#TauCeti.Colored3Graph.IsStrongRegularApproximation3.of_approximates3), which is how the approximation theorem and the counting endpoint fit together.
- **Polyad energy and its stability** — [`polyadEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/Polyad/Energy/Basic.html#TauCeti.Colored3Graph.polyadEnergy) is monotone under refinement and [barely changes when a few vertices move or a few pairs are recolored](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/Polyad/Energy/Stability.html#TauCeti.Colored3Graph.abs_polyadEnergy_sub_le_of_repartition). That is what keeps the lower skeleton regular while the triples are regularized.
- **Seeded regularity at the pair level** — the graph lemma [refines a seed equipartition exactly](https://taucetiproject.org/docs/TauCeti/Combinatorics/Regularity/Graph/SeededRegularity.html#SimpleGraph.exists_regular_exact_refining_equipartition), and its pair-color analogue gives [an equitable regular refinement of a seed](https://taucetiproject.org/docs/TauCeti/Combinatorics/Hypergraph/PairColor/SeededRegularization.html#TauCeti.PairColorSystem.exists_refining_equipartition_sum_irregularPairs_le) with a host-independent bound. These are the inputs to both strong regularity theorems.

### Roadmap coverage

**Done:** Layers 0–9. This includes the §8.1 predicate with its monotonicity, edit transfer and component bounds; the §8.2 theorem; and the composed §9.4 endpoint. The checks for Layers 8 and 9 are proved too: the constant coloring, the cubic bound when the schedules are at least one, and the half-clique example. So are the comparisons with dense graph limits: the energy comparison, the [cut-discrepancy/cut-norm identity](https://taucetiproject.org/docs/TauCeti/Combinatorics/Regularity/Graphon/CutDiscrepancy.html#SimpleGraph.cutNorm_finiteGraphGraphon_sub_stepGraphonAvg) and the hom-density alignment. Several of the README's small examples are now checked as worked examples: the triangle energies, the four-cycle cut discrepancies, the hypergraph box density and almost-refinement.

## The frontier

The roadmap has no open targets. What remains lies at or beyond its edge.

- **The acceptance file** — `Suggested.lean` states both headline theorems in `TauCetiRoadmap.Regularity`, and Tau Ceti proves declarations with those names. The supplied material does not show whether the acceptance file has been discharged against them.
- **Remaining README examples** — the worked examples do not include the energy 4/81 of the complete 3-uniform hypergraph on three vertices. This is an illustration, not a milestone.
- **Consumers beyond the endpoint** — Convention 7 of the README excludes induced removal, arithmetic applications and representation theorems for exchangeable arrays. None of these is a target here.
