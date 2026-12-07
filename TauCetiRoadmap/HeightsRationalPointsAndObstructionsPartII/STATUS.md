<!--tauceti-status:v1 {"roadmap":"HeightsRationalPointsAndObstructionsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"Rémond's Vojta and Mumford inequalities (§§5.4–5.5), the Néron–Tate space (§5.1), and the counting theorems §§5.8–5.11","state":"partial"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 9","remaining":"§9.3 for closed subvarieties via homogeneous ideals, then §§9.1–9.2 and 9.4–9.19","state":"partial"},{"id":"Layer 10","state":"unassessed"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"e4704551a27504ba5901953e26930e79e2b162408e451dccbc61453199106c38","roadmap":"HeightsRationalPointsAndObstructionsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HeightsRationalPointsAndObstructionsPartII

This file documents the status of the HeightsRationalPointsAndObstructionsPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Nothing in the available evidence establishes any of the summits: uniform Bogomolov, uniform Mordell–Lang, geometric Bogomolov over function fields, or the uniform curve bound over global fields. What is established are early, self-contained pieces of two layers. One is the cone-covering and counting skeleton of Rémond's quantitative Vojta method (Layer 5). The other is the linear-algebra core of Xie–Yuan descent (Layer 9). The available evidence covers only recent work, so most other layers cannot yet be assessed.

### Named results

- **Covering by narrow cones** — a real inner product space of dimension n is covered by at most (1 + √(8c))^n cones on which any two vectors satisfy ⟨x, y⟩ ≥ (1 − 1/c)‖x‖‖y‖. This is the cone count in Rémond's bound for points of large height. [`exists_finset_card_le_forall_mul_norm_le_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/NarrowCone.html#TauCeti.exists_finset_card_le_forall_mul_norm_le_inner)
- **The counting argument of Vojta's method** — the abstract count that bounds a family of vectors once no long chain of rapidly growing norms exists inside one cone. The Vojta and Mumford inequalities are left as inputs. [`card_le_of_card_filter_lt_of_not_exists_chain`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/NarrowCone.html#TauCeti.card_le_of_card_filter_lt_of_not_exists_chain)
- **Descent through intersecting fields** — a finite-dimensional subspace of K^ι defined over F and over G is defined over F ⊓ G, and [over the intersection of any family](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/FieldOfDefinition.html#Submodule.isDefinedOver_iInf_iff) of subfields. This is the linear core of Xie–Yuan Lemma 3.4. [`Submodule.IsDefinedOver.inf`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/FieldOfDefinition.html#Submodule.IsDefinedOver.inf)
- **Fulton's push-forward of principal cycles** — under a finite dominant map of integral schemes, pushing forward the principal cycle of a pulled-back rational function multiplies it by the function-field degree (Fulton, Proposition 1.4(b)). [`map_height_div_functionFieldMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicCycle/Principal/Degree.html#AlgebraicGeometry.Scheme.Hom.map_height_div_functionFieldMap)
- **Principal cycles on curves have degree zero** — on a proper integral curve over a field, the degree of a principal cycle vanishes. [`AlgebraicCycle.degree_div`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicCycle/Principal/Degree.html#TauCeti.AlgebraicGeometry.AlgebraicCycle.degree_div)

### Notable definitions and infrastructure

- **Subspaces defined over a subfield** — a subspace of K^ι is defined over F when it is spanned by vectors with coordinates in F. With the fact that [rationality is detected on an information set](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/FieldOfDefinition.html#Submodule.IsDefinedOver.apply_mem_of_isInformationSet), this is the language in which the minimal fields of definition of Layer 9 will be phrased. [`Submodule.IsDefinedOver`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/FieldOfDefinition.html#Submodule.IsDefinedOver)
- **Growth chains from a gap principle** — a purely order-theoretic lemma that extracts a chain of multiplicatively growing weights from a finite set once few elements lie below each threshold. It isolates the combinatorics of Rémond's count from its geometry. [`Finset.exists_fin_chain_mul_le_of_card_filter_lt`](https://taucetiproject.org/docs/TauCeti/Order/Interval/Set/GreedyCover.html#Finset.exists_fin_chain_mul_le_of_card_filter_lt)

### Roadmap coverage

Layers 5 and 9 are partial, and only at their preliminary steps. In Layer 5, the cone covering and chain counting behind §5.8 are in place, but none of Rémond's inequalities (§§5.4–5.5) and none of the section's counting theorems are established. In Layer 9, the subspace form of §9.3 is proved, but not its statement for closed subvarieties, and nothing from §9.1 or §§9.4–9.19 is established here. The principal-cycle degree results are supplier-side intersection theory, not a Layer 0 milestone. The remaining Layers 0–4, 6, 7, 10 and 11 are unassessed: the supplied material records nothing for them, and does not show whether earlier work exists.

## The frontier

- **Rémond's bound for points of large height (§5.8)** — the cone covering and counting argument are ready. What remains is to prove the generalized Vojta and Mumford inequalities (§§5.4–5.5) and to build the Néron–Tate Euclidean space of a finite-rank subgroup (§5.1), then feed them in. The inequalities depend on the parent roadmap's arithmetic Bézout interface.
- **Fields of definition of subvarieties (§9.3)** — the next step is to apply subspace descent to the homogeneous ideal of X in each degree. The minimal fields of definition of §9.5 follow from that and the isogeny-descent results of §§9.1–9.4.
- **Degree of a subvariety (§0.1)** — whether the total degree deg_L Z and its API exist is not established here. The new principal-cycle results are the kind of input that its projection estimates need.
- **The summits** — uniform Bogomolov (§3.5), the new gap principle (§4.8) and uniform Mordell–Lang (§6.7) are not established in the supplied material. Their route runs through the Dimitrov–Gao–Habegger height inequality of Layer 2, which in turn needs the restricted Hilbert schemes of Layer 1.
