<!--tauceti-status:v1 {"roadmap":"CountableStructureSpacesPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2 for arbitrary Borel S∞-spaces (needs exists_polishTopology_continuousSMul); exists_equivariant_measurableEmbedding_universal","state":"partial"},{"id":"Layer 5","remaining":"(1) ⇒ (5) for Borel S∞-spaces, blocked on 4.2; conditions (3) and (4) as explicit equivalences","state":"partial"},{"id":"Layer 6","remaining":"6.5: smoothness and bounded Scott heights for one unary predicate, placing E₀ strictly between","state":"partial"}],"readme_sha":"2313ead52f79ef05ecf1924a27b5fdc8cf9280e1f7dc44bdeb8c81bf1e890c5a","roadmap":"CountableStructureSpacesPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: CountableStructureSpacesPartII

This file documents the status of the CountableStructureSpacesPartII roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first Friedman–Stanley theorem is fully proved: graphs, linear orders and trees are Borel complete, and Layers 0–3 are done. Most of Layer 6's consequences are proved too. The Becker–Kechris universal embedding, and the characterisation through S∞-spaces that depends on it, is proved only for continuous actions on Polish spaces. The general case for Borel S∞-spaces is still open.

### Named results

- **Graphs, linear orders and trees are Borel complete (Friedman–Stanley)**: isomorphism on every invariant Borel class of countable structures Borel reduces to isomorphism of [countable graphs](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/GraphClass.html#TauCeti.RelationalConfiguration.borelComplete_graphClass), of [countable linear orders](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnravelOrder.html#TauCeti.RelationalConfiguration.borelComplete_linearOrderClass) and of [countable trees](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/UnravelTree.html#TauCeti.RelationalConfiguration.borelComplete_treeClass). The last two reductions are continuous maps that unravel a graph along finite sequences of rationals.
- **Borel complete isomorphism relations are not Borel**: for any Borel complete class, the set of isomorphic pairs is not measurable ([not_measurableSet_classIso_of_borelComplete](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/NotBorel.html#TauCeti.RelationalConfiguration.not_measurableSet_classIso_of_borelComplete)). It follows that Scott heights in such a class are unbounded below ω₁.
- **E₀ sits below every Borel complete class**: E₀ Borel reduces to its isomorphism relation, which is therefore not smooth and has [exactly continuum many classes](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/EZero.html#TauCeti.RelationalConfiguration.mk_quotient_classIso_of_borelComplete).
- **The Friedman–Stanley obstruction**: a class carrying a rank that is bounded on its analytic subsets, and whose bounded pieces have Borel isomorphism relations, is not Borel complete ([not_borelComplete_of_rank_bounded](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/RankBounded.html#TauCeti.RelationalConfiguration.not_borelComplete_of_rank_bounded)).
- **Becker–Kechris for Polish S∞-spaces**: a class is Borel complete exactly when it receives the orbit relation of every Polish space with a jointly continuous S∞-action ([borelComplete_iff_forall_continuousSMul](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/PermSpace.html#TauCeti.RelationalConfiguration.borelComplete_iff_forall_continuousSMul)). Equivalently, it is Borel complete exactly when [graphs reduce to it](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/GraphClass.html#TauCeti.RelationalConfiguration.borelComplete_iff_graphClass).

### Notable definitions and infrastructure

- [BorelComplete](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BorelComplete.html#TauCeti.RelationalConfiguration.BorelComplete), with its transfer laws. Every completeness theorem above goes through it. A Borel complete class also [absorbs classes with function symbols](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Functional/BorelComplete.html#TauCeti.RelationalConfiguration.BorelComplete.borelReducible_functional), so restricting the definition to relational languages loses nothing.
- The [universal language](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Universal.html#TauCeti.RelationalConfiguration.universalLanguage), with one relation symbol of each arity, and its [equivariant measurable embedding](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/Universal.html#TauCeti.RelationalConfiguration.exists_measurableEmbedding_universalCode) of continuous S∞-spaces. This is the route by which an orbit relation reaches the coding space.
- [The interval lemma](https://taucetiproject.org/docs/TauCeti/ModelTheory/BackAndForth/Interval.html#TauCeti.bfEquiv_iff_forall_cmpCell) for back-and-forth equivalence of linear orders. With it comes the computation that [ω^γ·δ and ω^γ·ε are equivalent at level γ](https://taucetiproject.org/docs/TauCeti/ModelTheory/BackAndForth/WellOrder.html#TauCeti.bfEquiv_omega0_opow_mul), which drives the proof of non-Borelness.

### Roadmap coverage

Layers 0–3 are done:

- **Layer 1:** 1.3 now has Borel model classes of countable theories, agreement of the graph code with reconstruction, and absorption of function-symbol classes.
- **Layer 3:** linear orders, trees and marked cover-graph trees are all Borel complete.

Layers 4, 5 and 6 are partial:

- **Layer 4:** 4.1 is in place. 4.2 is proved for second countable T₃ spaces with a continuous action, but not for arbitrary Borel S∞-spaces, and `exists_equivariant_measurableEmbedding_universal` is not stated.
- **Layer 5:** conditions (1), (2) and the Polish form of (5) are equivalent. For Borel S∞-spaces only (5) ⇒ (1) is proved. Conditions (3) and (4) are not established here as separate statements.
- **Layer 6:** 6.1–6.4 are done. The comparison with the class of one unary predicate in 6.5 is not established here.

## The frontier

- **Universal embedding for Borel S∞-spaces**: realise a Borel S∞-space as a Polish one with a continuous action, then apply the existing embedding. This closes 4.2 and the (1) ⇒ (5) direction of Layer 5. It needs `exists_polishTopology_continuousSMul` from NoncompactQuantumSymmetry Layer 4.
- **The lower part of the reducibility order (6.5)**: show that isomorphism of codes of one unary predicate is smooth with bounded Scott heights, so that E₀ lies strictly between it and the Borel complete relations. The Borel complete side is already proved.
- **The remaining equivalents of Layer 5**: state conditions (3) and (4), reduction from full coding spaces and from arbitrary Borel classes, as explicit equivalences with Borel completeness. Both should follow quickly from the definition and restriction.
