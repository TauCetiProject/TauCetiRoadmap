<!--tauceti-status:v1 {"roadmap":"CountableStructureSpaces","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"fa6f6172b340785edfd92949c41da49db4ed5490e6ef6d7c7543899b43dfd0f2","roadmap":"CountableStructureSpaces","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: CountableStructureSpaces

This file documents the status of the CountableStructureSpaces roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. López–Escobar's theorem holds for relational languages of any cardinality, in its set, action and invariant σ-algebra forms, and all seven layers are done. The newest work fills in the README's examples and negative checks. These show why Layer 4 needs countably many relation symbols, give explicit counting sentences for one unary predicate, and test the numeral axiom of the PC sentence.

### Named results

- **López–Escobar's theorem**: on a countable carrier, a class of codes is Borel (for the product σ-algebra) and isomorphism invariant exactly when it is the model class of one Lω₁ω sentence. No countability assumption on the relation symbols is needed ([`exists_modelsOf_eq_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LopezEscobar.html#TauCeti.RelationalConfiguration.exists_modelsOf_eq_iff); action form [`lopezEscobar_action_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LopezEscobar.html#TauCeti.RelationalConfiguration.lopezEscobar_action_iff)).
- **Invariant analytic separation**: for every language, two disjoint analytic classes, one of them invariant, are separated by an invariant Borel class. The separator comes from a countable sublanguage that already separates them ([`invariant_analytic_separation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Orbit/Separation.html#TauCeti.RelationalConfiguration.invariant_analytic_separation)).
- **Scott's isomorphism theorem on codes**: the orbit of a code under relabelling is the model class of the canonical Scott sentence of its decoded structure ([`orbit_eq_modelsOf_scottSentence`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LevelSentence.html#TauCeti.RelationalConfiguration.orbit_eq_modelsOf_scottSentence)).
- **Borel isomorphism is decided at one countable level**: with countably many relation symbols, isomorphism on a Borel class is Borel exactly when back-and-forth equivalence at some level below ω₁ agrees with it ([`measurableSet_iso_inter_iff_exists_bfLevel`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelIsomorphism.html#TauCeti.RelationalConfiguration.measurableSet_iso_inter_iff_exists_bfLevel)). The countability is necessary. On a countable nonempty carrier, an isomorphism class is Borel exactly when each arity has countably many symbols ([`measurableSet_setOf_isoSetoid_left_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelIsomorphism.html#TauCeti.RelationalConfiguration.measurableSet_setOf_isoSetoid_left_iff)).
- **Undefinability of the coded well-orders**: an analytic set of coded well-orders has bounded order types. So the well-order class is neither analytic nor Borel, and no Lω₁ω sentence has exactly these codes as models ([`not_exists_modelsOf_eq_wellOrderClass`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/WellOrder.html#TauCeti.RelationalConfiguration.not_exists_modelsOf_eq_wellOrderClass)).

### Notable definitions and infrastructure

- **The query code** ([`queryCode`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/QueryCode.html#TauCeti.RelationalConfiguration.queryCode)) is a closed embedding of the coding space into Cantor space. Through it every analytic class of codes gets a tree representation, which feeds the boundedness arguments and the PC sentences.
- **The PC sentence of a tree** ([`pcSentence`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/PCSentence.html#TauCeti.RelationalConfiguration.pcSentence)) uses a relational witness vocabulary whose numeral axiom forces every model to be countable. With countably many symbols it shows that invariant analytic classes are exactly the projective classes ([`analyticSet_iff_exists_pc`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/AnalyticPC.html#TauCeti.RelationalConfiguration.analyticSet_iff_exists_pc)).
- **Measurable sets depend on countably many atoms** ([`exists_countable_mem_iff_of_measurableSet`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Basic.html#TauCeti.RelationalConfiguration.exists_countable_mem_iff_of_measurableSet)), even when there are uncountably many atoms. This is the tool behind every negative result for uncountable languages, which mark where the product σ-algebra and the topology part ways.

### Roadmap coverage

All seven layers are done. Layer 0 has the coding space: the query code, the cardinality bound with its continuum case, [the finite-cylinder basis](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Topology.html#TauCeti.RelationalConfiguration.isTopologicalBasis_setOf_forall_eval) and the graph coding. Layers 1 to 6 cover several things:

- the continuous logic action, stabilizers and analytic saturations;
- satisfaction, with locality, equivariance and measurable graph events;
- bodies, the Kleene–Brouwer order, boundedness and tree representations;
- Scott height and Borel isomorphism;
- every form of López–Escobar;
- the well-order class.

The worked examples and layer checks are in place.

- The one-unary-predicate example has its coding space [identified with Cantor space](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnaryPredicate.html#TauCeti.RelationalConfiguration.unaryPredicateHomeomorph). Its isomorphism classes [correspond to the pairs in ℕ∞ adding up to the size of the carrier](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnaryPredicate.html#TauCeti.RelationalConfiguration.quotientIsoSetoidUnaryPredicateLanguageEquiv), and each is defined by an explicit [“exactly k elements” sentence](https://taucetiproject.org/docs/TauCeti/ModelTheory/Infinitary/Count.html#FirstOrder.Language.Formula.cardEq).
- The Layer 4 checks show that isomorphism, and already the stratum of internal stabilization at 0, fail to be Borel for uncountably many symbols ([`not_measurableSet_setOf_selfStabilizesCompletely_zero`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelIsomorphism.html#TauCeti.RelationalConfiguration.not_measurableSet_setOf_selfStabilizesCompletely_zero)).
- The Layer 5 check shows that ℕ with a copy of ℤ [is a model of no tree's PC sentence](https://taucetiproject.org/docs/TauCeti/Examples/ModelTheory/RelationalConfiguration/PCSentence.html#TauCeti.Examples.PCSentence.not_realize_pcSentence_natSumIntWitness).

## The frontier

- **No roadmap target remains open.** Every layer milestone, worked example and check the README names was found in the library. Further work here would be API polish, not new targets.
- **Downstream use.** The README names CountableModelCounting as the consumer of the separation results and the Scott-height interface built here. That roadmap is where this material is next put to work.
- **Trees upstream.** The README builds its tree targets in Tau Ceti, in the shape of a pending Mathlib proposal, and replaces them with imports when that proposal lands. Opening that upstream pull request is explicitly not a target here.
