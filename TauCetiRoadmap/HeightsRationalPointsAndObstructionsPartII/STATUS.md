<!--tauceti-status:v1 {"roadmap":"HeightsRationalPointsAndObstructionsPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"§5.1 for the Néron–Tate height itself, the constants and Rémond's Vojta and Mumford inequalities (§§5.2–5.5), and the counting theorems §§5.8–5.11","state":"partial"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 9","remaining":"§9.3 for closed subvarieties via homogeneous ideals, then §§9.1–9.2 and 9.4–9.19","state":"partial"},{"id":"Layer 10","state":"unassessed"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"2687d3fd80a2358b656baf17c90643bef54b0aecdcb725fba8f3d3c37180a0e8","roadmap":"HeightsRationalPointsAndObstructionsPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: HeightsRationalPointsAndObstructionsPartII

This file documents the status of the HeightsRationalPointsAndObstructionsPartII roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summits (uniform Bogomolov, uniform Mordell–Lang, geometric Bogomolov over function fields, the uniform curve bound) is established. What exists are early pieces of two layers: the cone covering, counting skeleton and abstract Euclidean space of Rémond's Vojta method (Layer 5), and the linear-algebra core of Xie–Yuan descent (Layer 9). Most other layers cannot yet be assessed.

### Named results

- **Positive definiteness of Northcott quadratic forms**: a real-valued quadratic map on an abelian group that has only finitely many values below any bound on each finitely generated subgroup extends to a positive definite form on ℝ ⊗ Γ. This is the abstract heart of §5.1. [`QuadraticMap.posDef_liftBaseChange_of_northcott`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/EuclideanModel.html#QuadraticMap.posDef_liftBaseChange_of_northcott)
- **Covering by narrow cones**: a real inner product space of dimension n is covered by at most (1 + √(8c))^n cones, and on each of them any two vectors satisfy ⟨x, y⟩ ≥ (1 − 1/c)‖x‖‖y‖. [`exists_finset_card_le_forall_mul_norm_le_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/NarrowCone.html#TauCeti.exists_finset_card_le_forall_mul_norm_le_inner)
- **The counting argument of Vojta's method**: once no cone contains a long chain of vectors with rapidly growing norms, this abstract count bounds the size of the family. The Vojta and Mumford inequalities are left as inputs. [`card_le_of_card_filter_lt_of_not_exists_chain`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/NarrowCone.html#TauCeti.card_le_of_card_filter_lt_of_not_exists_chain)
- **Descent through intersecting fields**: a finite-dimensional subspace of K^ι defined over F and over G is defined over F ⊓ G, and also [over the intersection of any family](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/FieldOfDefinition.html#Submodule.isDefinedOver_iInf_iff) of subfields. This is the linear core of Xie–Yuan Lemma 3.4. [`Submodule.IsDefinedOver.inf`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/FieldOfDefinition.html#Submodule.IsDefinedOver.inf)
- **Fulton's push-forward of principal cycles**: under a finite dominant map of integral schemes, pushing forward the principal cycle of a pulled-back rational function multiplies it by the degree of the function-field extension (Fulton, Proposition 1.4(b)). [`map_height_div_functionFieldMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicCycle/Principal/Degree.html#AlgebraicGeometry.Scheme.Hom.map_height_div_functionFieldMap)

### Notable definitions and infrastructure

- **The Euclidean model of a quadratic map**: ℝ ⊗ Γ with the inner product coming from Q. Its dimension is the rank of Γ, its kernel from Γ is the torsion, and subgroups embed isometrically; with Q the Néron–Tate height, Rémond's cones live here. [`QuadraticMap.EuclideanModel`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/EuclideanModel.html#QuadraticMap.EuclideanModel)
- **Subspaces defined over a subfield**: a subspace of K^ι is defined over F when vectors with coordinates in F span it. Together with the fact that [rationality is detected on an information set](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/FieldOfDefinition.html#Submodule.IsDefinedOver.apply_mem_of_isInformationSet), this gives the language for the minimal fields of definition of Layer 9. [`Submodule.IsDefinedOver`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/FieldOfDefinition.html#Submodule.IsDefinedOver)
- **Growth chains from a gap principle**: an order-theoretic lemma that extracts a chain of multiplicatively growing weights from a finite set in which few elements lie below each threshold. [`Finset.exists_fin_chain_mul_le_of_card_filter_lt`](https://taucetiproject.org/docs/TauCeti/Order/Interval/Set/GreedyCover.html#Finset.exists_fin_chain_mul_le_of_card_filter_lt)

### Roadmap coverage

Layers 5 and 9 are partial, and only at their preliminary steps. In Layer 5, §5.1 is done for an abstract Northcott quadratic map. Its instantiation with the Néron–Tate height is missing, as is the item about adjoining one point to Γ. The cone covering and chain counting behind §5.8 are in place, but none of §§5.2–5.5 and none of the counting theorems §§5.8–5.11 are established. In Layer 9, the subspace form of §9.3 is proved, but not its statement for closed subvarieties, and nothing from §9.1 or §§9.4–9.19 is established. The principal-cycle results are supporting intersection theory, not a Layer 0 milestone. Layers 0–4, 6, 7, 10 and 11 are unassessed: the supplied material records nothing for them.

## The frontier

- **The Néron–Tate Euclidean space (§5.1)**: apply the Euclidean model to ĥ_L on a finite-rank Γ ⊆ A(ℚ̄). This needs ĥ_L as a quadratic map that is Northcott on finitely generated subgroups, which the roadmap expects from the parent HeightsRationalPointsAndObstructions. The rank-plus-one statement for ⟨Γ, Q⟩ is also open.
- **Rémond's bound for points of large height (§5.8)**: the cones, the counting and now the abstract Euclidean space are ready. What remains is to prove the generalized Vojta and Mumford inequalities (§§5.4–5.5) with the constants c_NT and h₁ of §§5.2–5.3, and to feed them in. The inequalities depend on the parent roadmap's arithmetic Bézout interface.
- **Fields of definition of subvarieties (§9.3)**: apply subspace descent to the homogeneous ideal of X in each degree. The minimal fields of definition of §9.5 then follow with §§9.1–9.4.
- **Degree of a subvariety (§0.1)**: the supplied material does not establish whether the total degree deg_L Z and its API exist.
- **The summits**: uniform Bogomolov (§3.5), the new gap principle (§4.8) and uniform Mordell–Lang (§6.7) are not established. Their route runs through the Dimitrov–Gao–Habegger height inequality of Layer 2, which in turn needs the restricted Hilbert schemes of Layer 1.
