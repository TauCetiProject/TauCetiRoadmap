<!--tauceti-status:v1 {"roadmap":"CountableStructureSpaces","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"4aaca28fd34504250153533ae82175275d40978d53568bbec1863c200ec5fc71","roadmap":"CountableStructureSpaces","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: CountableStructureSpaces

This file documents the status of the CountableStructureSpaces roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. López–Escobar's theorem holds for relational languages of any cardinality, in its set, action and invariant σ-algebra forms, and all seven layers are done. The newest work turns two of the README's warnings into theorems. One says exactly when the coding space is metrizable. The other says that the well-order class can hold a Cantor family of pairwise non-isomorphic codes. Tree sentences also gained an interpolation theorem.

### Named results

- **López–Escobar's theorem**: on a countable carrier, a class of codes is Borel (for the product σ-algebra) and isomorphism invariant exactly when it is the model class of one Lω₁ω sentence. No countability assumption on the relation symbols is needed ([`exists_modelsOf_eq_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LopezEscobar.html#TauCeti.RelationalConfiguration.exists_modelsOf_eq_iff); action form [`lopezEscobar_action_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LopezEscobar.html#TauCeti.RelationalConfiguration.lopezEscobar_action_iff)).
- **Invariant analytic separation**: for every language, two disjoint analytic classes, one of them invariant, are separated by an invariant Borel class. The separator comes from a countable sublanguage that already separates them ([`invariant_analytic_separation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Orbit/Separation.html#TauCeti.RelationalConfiguration.invariant_analytic_separation)).
- **Scott's isomorphism theorem on codes**: the orbit of a code under relabelling is the model class of the canonical Scott sentence of its decoded structure ([`orbit_eq_modelsOf_scottSentence`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/LevelSentence.html#TauCeti.RelationalConfiguration.orbit_eq_modelsOf_scottSentence)).
- **Borel isomorphism is decided at one countable level**: with countably many relation symbols, isomorphism on a Borel class is Borel exactly when back-and-forth equivalence at some level below ω₁ agrees with it there ([`measurableSet_iso_inter_iff_exists_bfLevel`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelIsomorphism.html#TauCeti.RelationalConfiguration.measurableSet_iso_inter_iff_exists_bfLevel)). The countability is necessary. On a countable nonempty carrier, an isomorphism class is Borel exactly when each arity has countably many symbols ([`measurableSet_setOf_isoSetoid_left_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelIsomorphism.html#TauCeti.RelationalConfiguration.measurableSet_setOf_isoSetoid_left_iff)).
- **Undefinability of the coded well-orders**: an analytic set of coded well-orders has bounded order types. So the well-order class is neither analytic nor Borel, and no Lω₁ω sentence has exactly these codes as models ([`not_exists_modelsOf_eq_wellOrderClass`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/WellOrder.html#TauCeti.RelationalConfiguration.not_exists_modelsOf_eq_wellOrderClass)). Even so, the class is not thin. With one more unary predicate it [contains a Cantor antichain for isomorphism](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/RigidExpansion.html#FirstOrder.Language.Relations.hasCantorAntichainOn_wellOrderClass).

### Notable definitions and infrastructure

- **The query code** ([`queryCode`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/QueryCode.html#TauCeti.RelationalConfiguration.queryCode)) is a closed embedding of the coding space into Cantor space. Through it every analytic class of codes gets a tree representation, which feeds the boundedness arguments and the PC sentences.
- **The PC sentence of a tree** ([`pcSentence`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/PCSentence.html#TauCeti.RelationalConfiguration.pcSentence)) uses a relational witness vocabulary whose numeral axiom forces every model to be countable. With countably many symbols, invariant analytic classes are exactly the projective classes ([`analyticSet_iff_exists_pc`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/AnalyticPC.html#TauCeti.RelationalConfiguration.analyticSet_iff_exists_pc)). Two tree sentences now have an interpolant in the original symbols exactly when their projections share no isomorphic pair ([`exists_interpolant_pcSentence_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/TreeInterpolation.html#TauCeti.RelationalConfiguration.exists_interpolant_pcSentence_iff)).
- **Countably many atoms is the dividing line.** Membership in a measurable set depends on only countably many atoms ([`exists_countable_mem_iff_of_measurableSet`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Basic.html#TauCeti.RelationalConfiguration.exists_countable_mem_iff_of_measurableSet)). The space is [metrizable](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Countability.html#TauCeti.RelationalConfiguration.metrizableSpace_iff_countable_atom), and its product σ-algebra is Borel, exactly when the atoms are countable. Every negative result for uncountable languages rests on this.

### Roadmap coverage

All seven layers are done. Every layer milestone, acceptance check and further check that earlier reports looked for was found in the tree index, including the Layer 3 boundedness theorem for analytic families of trees ([`exists_treeRank_lt_omega_one`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#MeasureTheory.AnalyticSet.exists_treeRank_lt_omega_one)). This covers:

- Layer 0, the coding space: query code, cardinality, cylinder basis and graph coding;
- Layer 1, the continuous logic action;
- Layer 2, Borel satisfaction and Gδ model classes;
- Layer 3, trees and boundedness;
- Layer 4, Scott height and Borel isomorphism;
- Layer 5, López–Escobar;
- Layer 6, separation and the well-order class.

The worked examples are in place: the empty language, one unary predicate, linear orders, graphs and orbits as back-and-forth classes. The README changed since the last report. Its two warnings, that the coding space is not metrizable with uncountably many atoms and that the well-order class holds a Cantor family of non-isomorphic codes, are now proved.

## The frontier

- **No roadmap target remains open.** Further work here would be API polish, not new targets.
- **Downstream use.** The README names CountableModelCounting as the consumer of the separation results and the Scott-height interface built here. Counting statements about the well-order class belong there too. The new Cantor antichain shows that none of them can hold for every language.
- **Trees upstream.** The README builds its tree targets in Tau Ceti, in the shape of a pending Mathlib proposal, and replaces them with imports when that proposal lands. Opening that upstream pull request is explicitly not a target here.
