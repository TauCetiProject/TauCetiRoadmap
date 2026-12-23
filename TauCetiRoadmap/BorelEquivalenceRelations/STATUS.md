<!--tauceti-status:v1 {"roadmap":"BorelEquivalenceRelations","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"73ecc27eaaa1ede6e2f99d39f0a8e3c1ab31ee7b7de6260ca6ca4f111b36d0a3","roadmap":"BorelEquivalenceRelations","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: BorelEquivalenceRelations

This file documents the status of the BorelEquivalenceRelations roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. Both summits are proved: the G₀ dichotomy, and Silver's theorem in all its listed forms. So are the two theorems that the README and `Suggested.lean` still list as open, the perfect set theorem for analytic sets and the smoothness of closed equivalence relations. The worked examples have counterparts in the source. Nothing within the roadmap's own targets remains.

### Named results

- **The Kechris–Solecki–Todorcevic G₀ dichotomy** ([`SimpleGraph.g0_dichotomy`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/GZeroDichotomy.html#SimpleGraph.g0_dichotomy)) — a simple graph on a Polish space with analytic edge relation has a measurable coloring by ℕ or receives a continuous homomorphism from G₀, and never both. An [oriented form](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/GZeroDichotomy.html#TauCeti.g0_dichotomy_oriented) covers arbitrary analytic relations.
- **Silver's theorem** ([`Setoid.silver_dichotomy`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Silver.html#Setoid.silver_dichotomy)) — a Borel equivalence relation on a Polish space has countably many classes or a continuous Cantor antichain. The library also has the standard Borel, relative and reducibility forms, and the [cardinality form](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Silver.html#Setoid.mk_quotient_le_aleph0_or_eq_continuum) (at most ℵ₀ or exactly 𝔠 classes). All of them are assembled by Miller's [category route](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Silver.html#Setoid.hasCantorAntichainOn_range_of_forall_gSGraph_adj).
- **The perfect set theorem for analytic sets** ([`MeasureTheory.AnalyticSet.exists_nat_bool_injection_of_not_countable`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/PerfectSet.html#MeasureTheory.AnalyticSet.exists_nat_bool_injection_of_not_countable)) — an uncountable analytic subset of a Hausdorff space contains a continuous injective image of Cantor space. It is derived from Silver's theorem. As a consequence, an analytic set has [exactly 𝔠 points if and only if it is uncountable](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/PerfectSet.html#MeasureTheory.AnalyticSet.mk_eq_continuum_iff).
- **Closed equivalence relations are smooth** ([`Setoid.isSmooth_of_isClosed`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/ClosedEquivalence.html#Setoid.isSmooth_of_isClosed)) — on a Polish space, a closed relation has a Borel classification by Cantor space. For the kernel of a continuous map from a Polish space, the number of classes is [exactly 𝔠 if and only if the range is uncountable](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/PerfectSet.html#Setoid.mk_quotient_ker_eq_continuum_iff), which is the general content of worked example 3.
- **E₀ and the Vitali relation are not smooth** ([`TauCeti.not_isSmooth_eZero`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/EZero.html#TauCeti.not_isSmooth_eZero), [`TauCeti.not_isSmooth_vitaliRel`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Vitali.html#TauCeti.not_isSmooth_vitaliRel)) — both follow from generic ergodicity, which is proved in general for [topologically transitive countable group actions](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/GenericErgodicity.html#MulAction.isMeagre_or_mem_residual_of_orbitRel_invariant). The [easy half of Glimm–Effros](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/EZero.html#TauCeti.not_isSmooth_of_borelReducible_eZero) is also proved: anything above E₀ is non-smooth.

### Notable definitions and infrastructure

- **Cantor antichains** ([`Setoid.HasCantorAntichainOn`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Antichain.html#Setoid.HasCantorAntichainOn)) — the witness vocabulary shared by every dichotomy here. On Polish spaces it agrees with perfect antichains and gives exactly 𝔠 classes. This is the interface that CountableModelCounting consumes.
- **Miller's ideals** ([`SetRel.IsSmallFamily`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/SmallFamily/Basic.html#SetRel.IsSmallFamily)) — σ-ideals of families of assignments. Non-smallness survives amalgamation, vertex shrinking and witness extension, which are the moves of the fusion that proves the G₀ dichotomy.
- **Borel reducibility and smoothness** ([`Setoid.BorelReducible`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.BorelReducible)) — smoothness is characterised as [countable separation of the quotient](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.isSmooth_iff_countablySeparated). The closed-relation theorem and both non-smoothness proofs go through this bridge.

### Roadmap coverage

Layers 0 through 5 are all done. Layer 0 covers the Cantor-space, Gδ, analytic-set, Borel-graph and perfect-set infrastructure. Layer 1 covers Kuratowski–Ulam, Mycielski, Baire-measurable maps, and the graphs G_S with Miller's lemma. Layer 2 covers colorings, the Kechris–Solecki–Todorcevic lemma, invariant separation and Miller's ideals. Layer 3 is the G₀ dichotomy. Layer 4 is Silver's theorem in every listed form, completed by the analytic perfect set theorem. Layer 5 covers reducibility, smoothness and E₀, completed by the smoothness of closed relations. The README still describes those two theorems, and worked examples 3, 5 and 8, as missing at the pin. All of them are now in the source.

## The frontier

- **README and `Suggested.lean`** — the two `sorry` statements are now Tau Ceti theorems with the same names. The "missing at the pin" list can be retired.
- **Handover to Mathlib** — Kuratowski–Ulam, the Gδ-subspace theorems and the Borel graph theorem are built here under the names of pending Mathlib proposals. They should give way to Mathlib's declarations when those land.
- **Downstream use** — the Layer 4 interface is ready for CountableModelCounting. The converse half of Glimm–Effros, the coanalytic form of Silver's theorem and Burgess's theorem are assigned to other roadmaps.
