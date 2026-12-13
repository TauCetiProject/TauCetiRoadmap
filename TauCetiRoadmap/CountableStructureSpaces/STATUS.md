<!--tauceti-status:v1 {"roadmap":"CountableStructureSpaces","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"fa6f6172b340785edfd92949c41da49db4ed5490e6ef6d7c7543899b43dfd0f2","roadmap":"CountableStructureSpaces","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: CountableStructureSpaces

This file documents the status of the CountableStructureSpaces roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. López–Escobar's theorem holds for relational languages of any cardinality, in its set, action and invariant σ-algebra forms. All seven layers are done, Layer 0 included. Its last items are now in the library: the finite-cylinder basis, the closed range of the graph coding and that coding's decoded-structure lemma.

### Named results

- **López–Escobar's theorem**: on a countable carrier, a class of codes is Borel (for the product σ-algebra) and isomorphism invariant exactly when it is the model class of one Lω₁ω sentence. No countability assumption on the relation symbols is needed ([`exists_modelsOf_eq_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LopezEscobar.html#TauCeti.RelationalConfiguration.exists_modelsOf_eq_iff); action form [`lopezEscobar_action_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LopezEscobar.html#TauCeti.RelationalConfiguration.lopezEscobar_action_iff)).
- **Invariant analytic separation**: for every language, two disjoint analytic classes, one of them invariant, are separated by an invariant Borel class. The separator is found through a countable sublanguage that already separates them ([`invariant_analytic_separation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Orbit/Separation.html#TauCeti.RelationalConfiguration.invariant_analytic_separation)).
- **Scott's isomorphism theorem on codes**: the orbit of a code under relabelling is the model class of the canonical Scott sentence of its decoded structure ([`orbit_eq_modelsOf_scottSentence`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LevelSentence.html#TauCeti.RelationalConfiguration.orbit_eq_modelsOf_scottSentence)).
- **Borel isomorphism is decided at one countable level**: on a Borel class, with countably many relation symbols, isomorphism is Borel exactly when back-and-forth equivalence at some level below ω₁ agrees with it ([`measurableSet_iso_inter_iff_exists_bfLevel`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelIsomorphism.html#TauCeti.RelationalConfiguration.measurableSet_iso_inter_iff_exists_bfLevel)).
- **Undefinability of the coded well-orders**: an analytic set of coded well-orders has bounded order types. So the well-order class is neither analytic nor Borel, and no Lω₁ω sentence has exactly these codes as models ([`not_exists_modelsOf_eq_wellOrderClass`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/WellOrder.html#TauCeti.RelationalConfiguration.not_exists_modelsOf_eq_wellOrderClass)).

### Notable definitions and infrastructure

- **The query code** ([`queryCode`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/QueryCode.html#TauCeti.RelationalConfiguration.queryCode)) is a closed embedding of the coding space into Cantor space. Through it every analytic class of codes gets a tree representation, which feeds the boundedness arguments and the PC sentences.
- **The PC sentence of a tree** ([`pcSentence`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/PCSentence.html#TauCeti.RelationalConfiguration.pcSentence)) uses a relational witness vocabulary whose numeral axiom forces every model to be countable. With countably many symbols it shows that invariant analytic classes are exactly the projective classes ([`analyticSet_iff_exists_pc`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/AnalyticPC.html#TauCeti.RelationalConfiguration.analyticSet_iff_exists_pc)).
- **The forced back-and-forth tree** ([`bfTree`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BFTree.html#TauCeti.RelationalConfiguration.bfTree)) of two codes has a branch exactly when the codes are isomorphic. When the tree is well-founded, its rank bounds every back-and-forth level at which the codes agree, which ties tree ranks to Scott analysis.

### Roadmap coverage

All seven layers are done. Layer 0 is the coding space: the query code, the continuum equality case of the cardinality bound, and the finite cylinders as [a basis of the topology](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Topology.html#TauCeti.RelationalConfiguration.isTopologicalBasis_setOf_forall_eval). It also has the graph coding, with [closed range](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RelationalConfiguration.html#SimpleGraph.isClosed_range_toRelationalConfiguration) and the [decoded-structure lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RelationalConfiguration.html#SimpleGraph.toStructure_toRelationalConfiguration). Layers 1 to 6 cover several things:

- the continuous logic action, stabilizers and analytic saturations;
- satisfaction, with locality, equivariance and measurable graph events;
- bodies, the Kleene–Brouwer order, boundedness and tree representations;
- Scott height and Borel isomorphism;
- every form of López–Escobar;
- the well-order class.

The items the README marks as still to build at its pin all exist, among them the stabilizer lemma and the comparison of Scott heights. The worked examples are in place. The one-unary-predicate example is the newest: its coding space [is Cantor space](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnaryPredicate.html#TauCeti.RelationalConfiguration.unaryPredicateHomeomorph), and isomorphism is classified by the sizes of the predicate and its complement. Every code has Scott height at most ω. The class with finitely many elements in the predicate is a model class but not Gδ.

## The frontier

- **No roadmap target remains open.** Every layer milestone and worked example the README names was found in the library. Further work here would be API polish, not new targets.
- **Downstream use.** The README names CountableModelCounting as the consumer of the separation results and the Scott-height interface built here. That roadmap is where this material is next put to work.
- **Trees upstream.** The README builds its tree targets in Tau Ceti, in the shape of a pending Mathlib proposal, and replaces them with imports when that proposal lands. Opening that upstream pull request is explicitly not a target here.
