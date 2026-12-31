<!--tauceti-status:v1 {"roadmap":"QuasirandomGraphs","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"733ca28ba621d1ef948c50c7dcd6b074fecba5007edb7aac33ea12379671837b","roadmap":"QuasirandomGraphs","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: QuasirandomGraphs

This file documents the status of the QuasirandomGraphs roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. DISC, DISC′, COUNT, C4, CODEG and EIG are predicates on one finite graph, linked by explicit implications in a closed cycle at every density `p ∈ [0, 1]` with no regularity assumption. The graphon form of C4 and the almost-sure quasirandomness of `G(n, p)` are proved too.

### Named results

- **C4 implies EIG** — if `p − δ ≤ t(K₂, G)` and `t(C₄, G) ≤ p⁴ + δ`, then the largest adjacency eigenvalue is within `(5δ)^(1/4) n` of `pn` and all others are at most `(5δ)^(1/4) n` in absolute value ([`isEig_of_cycleGraph_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Eigenvalue.html#SimpleGraph.isEig_of_cycleGraph_four)). Its converse, `t(C₄, G) ≤ (p + δ)⁴ + δ²` under EIG, is [`homDensityFin_cycleGraph_four_le_of_isEig`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Eigenvalue.html#SimpleGraph.homDensityFin_cycleGraph_four_le_of_isEig).
- **The codegree route** — C4 gives CODEG with tolerance `√(5δ)` ([`isCodeg_of_cycleGraph_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Codegree.html#SimpleGraph.isCodeg_of_cycleGraph_four)), and CODEG gives DISC with tolerance `√(δ + 2√(3δ))` ([`isDisc_of_isCodeg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Codegree.html#SimpleGraph.isDisc_of_isCodeg)), both under the edge-density hypothesis `p − δ ≤ t(K₂, G)`.
- **DISC implies COUNT** — on a nonempty vertex type, DISC with tolerance `δ` puts the homomorphism density of every finite graph `F` within `e(F)δ` of `p^e(F)` ([`IsDisc.abs_homDensityFin_sub_pow_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Counting.html#SimpleGraph.IsDisc.abs_homDensityFin_sub_pow_le)).
- **The 4-cycle forces the constant graphon** — on any probability space, a graphon has `t(C₄, W) = t(K₂, W)⁴` exactly when it is almost everywhere equal to `t(K₂, W)`. This is the equality case of Sidorenko's inequality for `C₄` ([`homDensity_cycleGraph_four_eq_pow_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DenseGraphLimits/Applications.html#TauCeti.DenseGraphLimits.homDensity_cycleGraph_four_eq_pow_iff)).
- **Binomial random graphs are almost surely quasirandom** — for any coupling of the graphs `G(n, p)` on one probability space, with no independence between different `n`, almost surely DISC holds for all large `n` at every positive tolerance ([`ae_eventually_isDisc_of_hasLaw_binomialRandom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Random.html#TauCeti.ae_eventually_isDisc_of_hasLaw_binomialRandom)).

### Notable definitions and infrastructure

- **The quasirandom properties**: [`IsDisc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsDisc), [`IsDiscSelf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsDiscSelf), [`IsCodeg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsCodeg) and [`IsEig`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsEig) take one graph with an explicit density and tolerance, so every implication carries a concrete error term. The sequence form of the source theorem follows by letting the tolerance go to zero.
- **The cycle trace formula**: for `k ≥ 2`, the number of homomorphisms from the `k`-cycle is `∑ λᵢᵏ` ([`card_hom_cycleGraph_eq_sum_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/CycleHom.html#SimpleGraph.card_hom_cycleGraph_eq_sum_pow)). This is what turns 4-cycle densities into eigenvalue bounds in both directions.
- **Almost-sure convergence of sampled densities under any coupling**: for samples from any graphon, homomorphism densities of a fixed pattern converge almost surely to the graphon's density, whatever the joint law of the samples ([`ae_tendsto_homDensityFin_of_hasLaw_sampleGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DenseGraphLimits/Sampling/AlmostSure/Marginals.html#SimpleGraph.ae_tendsto_homDensityFin_of_hasLaw_sampleGraph)). Combined with a sequence form of C4 ⇒ DISC ([`eventually_isDisc_of_tendsto_homDensityFin`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Convergence.html#TauCeti.eventually_isDisc_of_tendsto_homDensityFin)), it gives the random-graph result.

### Roadmap coverage

Every layer is done. Layer 1 holds the definitions, the codegree identities and the complete-graph calibrations. Layer 2 holds DISC′ ⇒ DISC and DISC ⇒ COUNT, and Layer 3 holds C4 ⇒ CODEG ⇒ DISC. Layer 4 holds the trace formula, C4 ⇒ EIG and EIG ⇒ C4. Layer 5 holds C₄-forcing for graphons and the almost-sure DISC for `G(n, p)`. All of these are in the tree under the names the roadmap specifies, except that the random-graph theorem sits in the `TauCeti` namespace rather than `SimpleGraph`.

## The frontier

- **No roadmap milestone remains.** Each of 4.2, 5.1 and 5.2, the targets still open in the previous snapshot, is now in the tree.
- **Out of scope here, open for a successor roadmap**: the README explicitly leaves aside explicit quasirandom families (Cayley graphs, quadratic-residue graphs), the bipartite form of the equivalences, sparse quasirandomness, forcing graphs other than `C₄`, and the Chernoff-sharp discrepancy tail for `G(n, p)`.
