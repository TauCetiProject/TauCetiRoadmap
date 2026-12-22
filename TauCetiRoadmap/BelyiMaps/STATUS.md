<!--tauceti-status:v1 {"roadmap":"BelyiMaps","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9","ts":"2026-12-16T17:34:19+11:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"label semantics in degrees 6 to 11, behind the transitive-group supplier gap","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the chart description of the punctured neighbourhood of infinity and edge cases (5.1); general monodromy pullbacks and examples (5.3)","state":"partial"},{"id":"Layer 6","remaining":"associated-cover finite-fibre instance, coproducts and edge cases (6.2); naturality of the classifications in maps of covers (6.3)","state":"partial"},{"id":"Layer 7","remaining":"general compactification uniqueness and the assembled embedded-graph bijection","state":"partial"},{"id":"Layer 8","remaining":"carrier equivalences (8.1) and the cyclic order of germs (8.7)","state":"partial"},{"id":"Layer 9","remaining":"fixed-base Hom comparison (9.1C); genus under algebraization, local comparison (9.6), analytification (9.7) and the contract (9.8)","state":"partial"},{"id":"Layer 10","remaining":"finiteness over C in bounded degree, final number-field descent and acceptance examples","state":"partial"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","remaining":"finite-cover comparison and monodromy matching for the geometric group, outer Galois action, peripheral inertia and branch-cycle theorem","state":"partial"},{"id":"Layer 13","remaining":"the pro-l outer Galois action, peripheral-power theorem and dyadic instance; transfer of faithfulness to dessins","state":"partial"},{"id":"Layer 14","remaining":"the 6T6 reference-group certificate and arithmetic comparison of stored embeddings with true Galois orbits","state":"partial"}],"readme_sha":"c340d5e2f5c5d1d3e43e4737840e928854caa9f22da0546e90ece24c42bdfc1a","roadmap":"BelyiMaps","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9"}-->
# Status: BelyiMaps

This file documents the status of the BelyiMaps roadmap up until `26520af` (2026-12-16T17:34:19+11:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite combinatorics (Layers 0 and 2–4) and the theory of fields of moduli and definition (Layer 11) are done. The following are proved: analytic Riemann existence, the existence direction of Belyi's theorem, Weil's descent criterion, faithfulness on algebraic classes, full faithfulness of algebraization, and the classification of covers of `ℂ ∖ {0, 1}` at every level of rigidification, now including conjugacy classes of subgroups. Analytification has not started. Descent from `ℂ` and the arithmetic fundamental-group theorems are partial. No layer is untouched.

### Named results

- **Analytic Riemann existence, dessin form**: isomorphism classes of analytic Belyi pairs correspond to connected dessins, and deck groups match dessin automorphisms ([`isoClassEquivConnectedRibbonGraph`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/FilledCover/Dessin/Basic.html#TauCeti.AnalyticBelyiPair.isoClassEquivConnectedRibbonGraph)).
- **Full faithfulness of algebraization**: morphisms of analytic Belyi pairs correspond to `ℂ(t)`-algebra maps of their function fields, in the opposite direction, so a pair is determined by its function field ([`homEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/BelyiPair/Algebraization.html#TauCeti.AnalyticBelyiPair.homEquivAlgHom)).
- **Belyi's theorem, existence direction**: every function field with exact constants over an algebraic extension of `ℚ` admits a Belyi map ([`exists_isAlgebraicBelyiPair`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Existence.html#TauCeti.IsFunctionField.exists_isAlgebraicBelyiPair)).
- **Weil's criterion**: over a Galois extension, possibly infinite, a Belyi pair has a model over the base exactly when it carries a continuous descent datum ([`nonempty_model_iff_exists_isContinuous`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Descent.html#TauCeti.AlgebraicBelyiPair.nonempty_model_iff_exists_isContinuous)).
- **Faithfulness of the Galois action**: a faithful automorphism action on an algebraic extension of `ℚ` remains faithful on classes of algebraic Belyi pairs ([`instFaithfulSMul`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Polynomial/Faithfulness.html#TauCeti.AlgebraicBelyiPair.IsoClass.instFaithfulSMul)).

### Notable definitions and infrastructure

- **The degree theorem**: for a finite holomorphic map `β` on a compact connected Riemann surface, `[M(X) : ℂ(t)] = deg β`. With points identified as places, it lets an analytic pair be algebraized ([`finrank_ratFunc_eq_degree`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/FunctionField/PointSeparation.html#TauCeti.RiemannSurface.MeromorphicFunction.finrank_ratFunc_eq_degree)).
- **The point map of a function-field homomorphism**: an algebra map `M(Y) → M(X)` sends each point of `X` to the unique point of `Y` where every function takes the matching value. It turns algebraic morphisms back into geometric ones ([`pointMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/FunctionField/AlgHom.html#TauCeti.RiemannSurface.MeromorphicFunction.pointMap)).
- **The three-point Galois group**: `π₁ᵍᵉᵒ` is defined field-theoretically as a profinite group, and its finite subextensions are exactly the algebraic Belyi pairs ([`threePointGaloisGroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/FundamentalGroup.html#TauCeti.threePointGaloisGroup)).

### Roadmap coverage

Layers **0, 2, 3, 4 and 11 are done**. Every other layer is **partial**:

- **Layer 1** lacks label semantics in degrees 6–11, which wait on a supplier's transitive-group table.
- **Layer 5** lacks the chart description of the punctured neighbourhood of `∞` in `OnePoint ℂ` and the edge cases of 5.1. It also lacks general monodromy pullbacks and their examples (5.3).
- **Layer 6** now classifies isomorphism classes of connected triples by [conjugacy classes of index-`n` subgroups](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/SubgroupClassification.html#TauCeti.ConnectedIsoClass.subgroupConjClassEquiv) of `π₁(ℂ ∖ {0, 1})`, with conjugacy compared to the supplier's predicate. The tree index also holds the following: the associated-cover [functor](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/ActionCover/Functor.html#TauCeti.UniversalCover.actionCoveringSpaceFunctorIsoInverse) with its natural isomorphism, induction of `π₁`-sets as a [left adjoint to restriction](https://taucetiproject.org/docs/TauCeti/Topology/Covering/BalancedProduct/Induction/Functor.html#TauCeti.BalancedProduct.indResAdjunction), and anharmonic pullback [for all six permutations](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/BranchPointAction/Action.html#TauCeti.ConnectedCoverClass.isoClass_pullbackSelf_anharmonic). What remains is the following: in 6.2, the finite-fibre instance, preservation of coproducts and the empty and non-transitive edge cases; in 6.3, naturality of the classifications in maps of covers.
- **Layer 7** has its local model, including the classification of punctured-disc covers by degree. It lacks general compactification uniqueness and the assembled embedded-graph bijection.
- **Layer 8** lacks the carrier equivalences (8.1) and the cyclic order of germs (8.7).
- **Layer 9** has the degree theorem, points as places, and fully faithful algebraization. It lacks the fixed-base Hom comparison (9.1C), the genus comparison, the local comparison (9.6), analytification (9.7) and the contract (9.8).
- **Layer 10** lacks finiteness over `ℂ` in bounded degree, the final descent to `ℚ̄` and the acceptance examples.
- **Layers 12–13** have `π₁ᵍᵉᵒ`, the profinite calculus, cyclotomic surjectivity and faithfulness on algebraic classes. They lack the cover comparison, the outer action, and the branch-cycle and peripheral theorems.
- **Layer 14** lacks the `6T6` certificate and arithmetic certificates for Galois orbits.

## The frontier

- **Analytification and the local comparison (9.6–9.8)**: build analytic pairs from algebraic ones and prove the two constructions inverse, then compare genera and state the contract. With full faithfulness in place, only essential surjectivity remains.
- **Descent from `ℂ` (10.6–10.7)**: prove finiteness in bounded degree, then finish the number-field model.
- **Fixed-base constant extension (9.1C)**: the bijection on maps over `k(t)` for algebraically closed constant fields, which 10.6 consumes.
- **Monodromy for `π₁ᵍᵉᵒ` (12.4–12.6)**: compare finite covers over `ℚ̄` and over `ℂ`, match their monodromy groups, then form the outer Galois action.
- **Closing Layer 6**: naturality of the cover classifications in maps of covers, and the finite-fibre, coproduct and edge-case statements for the associated cover.
