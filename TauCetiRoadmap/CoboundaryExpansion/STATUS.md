<!--tauceti-status:v1 {"roadmap":"CoboundaryExpansion","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"0d6cc5f1bd2430fe853f187533725b77e038bf4893b43b946c1fe803d4babf82","roadmap":"CoboundaryExpansion","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: CoboundaryExpansion

This file documents the status of the CoboundaryExpansion roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. The `Sym(3)` constant of the complete complex is `k/3` in the counting, normalized, all-degree and cross-degree conventions, and Kozlov's `𝔽₂` theorem is proved along the way. All nine layers are done, and nothing in this window changes that.

### Named results

- **Beasley's theorem for `Sym(3)`** — for every complete complex on `k ≥ 3` vertices, the `Sym(3)` coboundary constant under the moved-point norm is exactly `k/3` ([`TauCeti.h1_complete_movedNorm_fin_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/Sym3/Complete.html#TauCeti.h1_complete_movedNorm_fin_three)), or `k/(k−2)` once normalized ([`TauCeti.h1Norm_complete_movedNorm_fin_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/Sym3/Complete.html#TauCeti.h1Norm_complete_movedNorm_fin_three)). The roadmap asked only for `k ≥ 4`.
- **The all-degree permutation constant** — the infimum over all degrees `n ≥ 2` is also `k/3` ([`TauCeti.h1Sym_complete`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/Sym3/Complete.html#TauCeti.h1Sym_complete)). On four vertices this is `4/3`, strictly below the `𝔽₂` value `2` ([`TauCeti.h1Sym_complete_fin_four_lt_h1_movedNorm_fin_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/FinFour.html#TauCeti.h1Sym_complete_fin_four_lt_h1_movedNorm_fin_two)).
- **Kozlov's theorem** — the `𝔽₂` coboundary constant of the complete complex is `k/3` whenever `k` is not a power of two, and his staircase graphs are the witnesses ([`TauCeti.h1_complete_movedNorm_fin_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/Staircase.html#TauCeti.h1_complete_movedNorm_fin_two)). As the roadmap intends, nothing is claimed at powers of two.
- **The cross-degree value** — in Chapman and Lubotzky's convention, where the cochain and the gauge may have different degrees, the constant of the complete complex is still `k/3` for `k ≥ 3` ([`TauCeti.h1Err_complete`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/CrossDegree/Constant.html#TauCeti.h1Err_complete)).
- **The star bound** — under any conjugation-invariant norm, every cochain on `K_k` satisfies `k·D(α) ≤ 3·N(α)` ([`TauCeti.card_mul_gaugeDist_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/StarBound.html#TauCeti.card_mul_gaugeDist_le)). This is the lower bound behind every value above, and it also holds in cross-degree form ([`TauCeti.card_mul_gaugeDistErr_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/CrossDegree/CheegerConstant.html#TauCeti.card_mul_gaugeDistErr_le)).

### Notable definitions and infrastructure

- **Group-valued cochains and gauge distance** ([`TauCeti.Cochain`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/Cochain/Basic.html#TauCeti.Cochain)) are invariant under reordering, relabelling, gauges and norm-preserving changes of coefficients. Balanced replication ([`TauCeti.Cochain.gaugeDist_replicate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/Replication.html#TauCeti.Cochain.gaugeDist_replicate)) scales them exactly, so one small witness serves every vertex count.
- **The edge-set bridge** turns a binary cochain into its [support graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/GraphCochain.html#TauCeti.Cochain.supportGraph). Under it, the defect counts odd triangles and cut-minimality becomes gauge distance `2·#E` ([`SimpleGraph.isCutMinimal_iff_gaugeDist_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/GraphCochain.html#SimpleGraph.isCutMinimal_iff_gaugeDist_eq)). Through the parity retraction, the same bound holds against gauges in any permutation group, and that is how Kozlov's witnesses reach `Sym(3)`.
- **The cross-degree gauge distance** ([`TauCeti.Cochain.gaugeDistErr`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/CrossDegree/CheegerConstant.html#TauCeti.Cochain.gaugeDistErr)) is always attained and vanishes exactly on coboundaries. A threshold criterion ([`TauCeti.Cochain.gaugeDistErr_eq_gaugeDist_div_of_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/CrossDegree/Threshold.html#TauCeti.Cochain.gaugeDistErr_eq_gaugeDist_div_of_le)) reduces the cross-degree value to the headline.

### Roadmap coverage

All nine layers are done:

- **Layers 1–5:** the norms and the parity retraction; cochains and gauge distance, with the carrier's round trips through `HypergraphComplex`; the three constants; the star bound with its equality case; and replication.
- **Layer 6:** the seed giving `4/3`, and the replicated seed with defect `8q³` and gauge distance `6q²` ([`TauCeti.Sym3.defect_replicatedSeed`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/Sym3/Complete.html#TauCeti.Sym3.defect_replicatedSeed)). It also has the tabulated witnesses for `k = 5, …, 8`, each attaining the Cheeger constant ([`TauCeti.Sym3.defect_div_gaugeDist_witness8_eq_h1`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CoboundaryExpansion/Sym3/Witness.html#TauCeti.Sym3.defect_div_gaugeDist_witness8_eq_h1)), and the coefficient-subgroup comparison at `k = 4`.
- **Layers 7–9:** the edge-set bridge and Kozlov's theorem; the `Sym(3)`, all-degree and `𝔽₂`-comparison headline statements; and the cross-degree constant.

## The frontier

- **No milestone of the roadmap remains open.** The last one an earlier report named, the explicit Layer 6 witnesses, is in the tree.
- **Kozlov's theorem at powers of two** is deliberately not claimed, and the roadmap does not ask for it. The `Sym(3)` headline covers every `k ≥ 3` without it.
- **Downstream consumers:** the README names Linial–Meshulam random complexes, cosystolic expansion and Chapman–Lubotzky stability as developments that would build on Layers 1–4 and on the `𝔽₂` edge-set dictionary. All of them are outside this roadmap's scope.
