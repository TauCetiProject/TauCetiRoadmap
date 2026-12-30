<!--tauceti-status:v1 {"roadmap":"StructuralRamseyAndTopologicalDynamics","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4: K ∗ LO and reasonable classes, KPT Propositions 5.2–5.3, the Fraïssé class of K_n-free graphs and the Henson characterization","state":"partial"},{"id":"Layer 1","remaining":"flows and minimal subflows (§1.1), inverse limits and Gutman–Li uniqueness, the greatest ambit, unique ergodicity, natural extensions as ℤ-flows","state":"partial"},{"id":"Layer 2","remaining":"EmbeddingRamsey form of §2.2; the K_n-free Nešetřil–Rödl theorem (§2.4); the ordering property (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"§§3.2–3.4: minimality of X* and the ordering property, the universal minimal flow, transfer to the applications","state":"partial"},{"id":"Layer 4","remaining":"Pestov's theorem and all of §§4.2–4.6 except that S∞ is not extremely amenable","state":"partial"}],"readme_sha":"4335d6470ecf08d61ae2afbf0a39e5526c69ed47ef49b6b396d105954aca165e","roadmap":"StructuralRamseyAndTopologicalDynamics","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: StructuralRamseyAndTopologicalDynamics

This file documents the status of the StructuralRamseyAndTopologicalDynamics roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first headline theorem is proved: the Kechris–Pestov–Todorčević correspondence between extreme amenability and the Ramsey property. Layer 0 is done except for order expansions and Henson graphs. Layer 2 has the Nešetřil–Rödl theorem for all finite ordered graphs, but its `K_n`-free form and the ordering property are still to come. Flows, universal minimal flows, unique ergodicity and almost all of the applications have not begun.

### Named results

- **The Kechris–Pestov–Todorčević correspondence.** The automorphism group of an ultrahomogeneous relational structure is extremely amenable exactly when its age has the embedding Ramsey property ([`extremelyAmenable_autGroup_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/ExtremelyAmenable.html#TauCeti.extremelyAmenable_autGroup_iff)). [A variant](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/ExtremelyAmenable.html#TauCeti.extremelyAmenable_autGroup_iff_of_finite) covers any language in which there are only finitely many embeddings between members of the age.
- **The Nešetřil–Rödl theorem for ordered graphs.** For finite ordered graphs `A` and `B` and finitely many colours there is a finite ordered graph `C` such that, however the ordered embeddings of `A` into `C` are coloured, some copy of `B` in `C` has all its copies of `A` in one colour ([`exists_forall_ordEmb_comp_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/OrderedGraph/NesetrilRodl.html#SimpleGraph.exists_forall_ordEmb_comp_eq)). The proof goes through [the partite lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/OrderedGraph/PartiteLemma.html#SimpleGraph.exists_partite_forall_comp_eq).
- **The KPT colouring criterion.** A nonarchimedean group is extremely amenable exactly when, for every open subgroup `V`, every finite colouring of `G ⧸ V` has a monochromatic translate of each finite set ([`extremelyAmenable_iff_forall_openSubgroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ExtremelyAmenable/ColouringCriterion.html#TauCeti.extremelyAmenable_iff_forall_openSubgroup)). It rests on KPT's [approximate fixed points](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/MulAction/ApproximateFixedPoint.html#TauCeti.exists_forall_smul_eq_iff_forall_exists_norm_sub_le).
- **Compactness for ages** (Nguyen Van Thé). For an age, the finite form of the embedding Ramsey property is equivalent to colouring the embeddings into the ambient structure itself ([`embeddingRamsey_age_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/Compactness.html#TauCeti.embeddingRamsey_age_iff)).
- **Ramsey classes are rigid.** The embedding Ramsey property is the copy Ramsey property plus trivial automorphism groups ([`embeddingRamsey_iff`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Ramsey/Basic.html#TauCeti.embeddingRamsey_iff)).

### Notable definitions and infrastructure

- **Extreme amenability** ([`ExtremelyAmenable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ExtremelyAmenable/Basic.html#TauCeti.ExtremelyAmenable)). It [implies amenability](https://taucetiproject.org/docs/TauCeti/GroupTheory/ExtremelyAmenable/Basic.html#TauCeti.ExtremelyAmenable.amenable). It also [does not depend on the universe](https://taucetiproject.org/docs/TauCeti/GroupTheory/ExtremelyAmenable/Universe.html#TauCeti.extremelyAmenable_max_iff) of the test spaces, provided that universe contains the group's own.
- **Cosets as embeddings.** For ultrahomogeneous `M`, the cosets of the pointwise stabiliser of a finite set correspond equivariantly to the embeddings of the substructure it generates ([`quotientFixingSubgroupEquiv`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Fraisse/AutGroup.html#FirstOrder.Language.IsUltrahomogeneous.quotientFixingSubgroupEquiv)).
- **Spaces of orders.** [`BinRel`](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BinRel.html#TauCeti.BinRel) is equivariantly homeomorphic to the order-language configurations, and the linear orders form a closed, compact invariant subset. Orbit closures are [described by finite restrictions](https://taucetiproject.org/docs/TauCeti/ModelTheory/RelationalConfiguration/BinRel.html#TauCeti.BinRel.mem_orbitClosure_iff) (KPT Proposition 7.1), which gives the candidate universal minimal flow `X*`.

### Roadmap coverage

**Layer 0** is partial. §§0.1–0.3 are done. §0.4 has only [the free amalgam of graphs](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FreeAmalgam.html#SimpleGraph.freeAmalgam) and its preservation of `K_n`-freeness. Still missing are `K ∗ LO`, reasonable classes, KPT Propositions 5.2–5.3, the Fraïssé class of `K_n`-free graphs and the Henson characterization.

**Layer 1** is partial. §1.2 is done, including its checks. Nothing was found for §1.1 (flows, minimal subflows), §1.3 (Gutman–Li uniqueness), §1.4 (the greatest ambit), §1.5 beyond extreme amenability implying amenability, or §1.6 (natural extensions as `ℤ`-flows).

**Layer 2** is partial. §§2.1 and 2.3 are done. §2.2 has [the finite Ramsey theorem for order embeddings](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/OrderEmbedding.html#TauCeti.exists_forall_orderEmbedding_trans_eq), but not its reading as `EmbeddingRamsey` for the finite linear orders. §2.4 covers all finite ordered graphs, but not the `K_n`-free class. The ordering property (§2.5) has not begun.

**Layer 3** is partial. §3.1 is done. §§3.2–3.4 (minimality of `X*`, the universal minimal flow, the transfer bridges) have not begun.

**Layer 4** is partial in one point only. [The permutation group of a discrete space with two or more points is not extremely amenable](https://taucetiproject.org/docs/TauCeti/GroupTheory/ExtremelyAmenable/Perm.html#Equiv.Perm.extremelyAmenable_iff_subsingleton), which settles that item of §4.2. Pestov's theorem and everything else remain.

## The frontier

- **Pestov's theorem (§§2.2, 4.1).** Restate the finite Ramsey theorem for order embeddings as `EmbeddingRamsey` for the age of `(ℚ, <)`. Then apply the KPT correspondence on a discrete copy of `ℚ`, using Mathlib's Fraïssé limit of dense linear orders.
- **The `K_n`-free Nešetřil–Rödl theorem (§2.4).** What remains is to add the templates and the template invariant to the partite construction. The clique lemma for free amalgams that this step needs is present. Both §2.4 statements also still need to be phrased as `EmbeddingRamsey` of the corresponding classes.
- **Flows and minimal subflows (§1.1).** This is the definition, Zorn's lemma for minimal subflows, and closure under products and factor maps. The rest of Layer 1 and §§3.2–3.3 wait on this.
- **The ordering property (§2.5).** Prove it by the comparison colouring from Nešetřil–Rödl. It then feeds the minimality of `X*` (§3.2).
- **Order expansions and Henson graphs (§0.4).** Show that `K ∗ LO` has amalgamation from strong amalgamation, and that the finite `K_n`-free graphs form a Fraïssé class. Then give the Henson characterization. The ordered random and Henson graphs of Layer 4 need this.
