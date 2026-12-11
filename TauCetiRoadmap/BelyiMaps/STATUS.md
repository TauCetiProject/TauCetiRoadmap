<!--tauceti-status:v1 {"roadmap":"BelyiMaps","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"label semantics in degrees 6 to 11, behind the transitive-group supplier gap","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the chart description of the punctured neighbourhood of infinity (5.1); general monodromy pullbacks and examples (5.3)","state":"partial"},{"id":"Layer 6","remaining":"associated-cover finiteness and functoriality; classification naturality, composite pullbacks, pointed counts and the subgroup conjugation relation","state":"partial"},{"id":"Layer 7","remaining":"general compactification uniqueness and the assembled embedded-graph bijection","state":"partial"},{"id":"Layer 8","remaining":"carrier equivalences (8.1) and the cyclic order of germs (8.7)","state":"partial"},{"id":"Layer 9","remaining":"fixed-base Hom comparison (9.1C); genus and automorphisms under algebraization, local comparison, analytification and 9.8","state":"partial"},{"id":"Layer 10","remaining":"finiteness over C in bounded degree, final number-field descent and acceptance examples","state":"partial"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","remaining":"finite-cover comparison and monodromy matching for the geometric group, outer Galois action, peripheral inertia and branch-cycle theorem","state":"partial"},{"id":"Layer 13","remaining":"the pro-l outer Galois action, peripheral-power theorem and dyadic instance; transfer of faithfulness to dessins","state":"partial"},{"id":"Layer 14","remaining":"the 6T6 reference-group certificate and arithmetic comparison of stored embeddings with true Galois orbits","state":"partial"}],"readme_sha":"1cc82b7c98de114836099a8c0bc3bf9e382b396ac0f749fc6ef437ca2163d6b4","roadmap":"BelyiMaps","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: BelyiMaps

This file documents the status of the BelyiMaps roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite combinatorics (Layers 0, 2–4) and the theory of fields of moduli and definition (Layer 11) are done. Analytic Riemann existence, the existence direction of Belyi's theorem, Weil's descent criterion and faithfulness on algebraic classes are proved. Analytic pairs now algebraize, but the reverse direction, analytification, has not started. Descent from `ℂ` and the arithmetic fundamental-group theorems remain partial. No layer is untouched.

### Named results

- **Analytic Riemann existence, dessin form** — isomorphism classes of analytic Belyi pairs correspond to connected dessins, with deck groups matching dessin automorphisms ([`isoClassEquivConnectedRibbonGraph`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/FilledCover/Dessin/Basic.html#TauCeti.AnalyticBelyiPair.isoClassEquivConnectedRibbonGraph)).
- **The degree theorem** — for a finite holomorphic map `β` on a compact connected Riemann surface, `[M(X) : ℂ(t)] = deg β`, with no extra hypothesis ([`finrank_ratFunc_eq_degree`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/FunctionField/PointSeparation.html#TauCeti.RiemannSurface.MeromorphicFunction.finrank_ratFunc_eq_degree)).
- **Belyi's theorem, existence direction** — every function field with exact constants over an algebraic extension of `ℚ` admits a Belyi map ([`TauCeti.IsFunctionField.exists_isAlgebraicBelyiPair`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Existence.html#TauCeti.IsFunctionField.exists_isAlgebraicBelyiPair)).
- **Weil's criterion** — over a Galois extension, possibly infinite, a Belyi pair has a model over the base exactly when it carries a continuous descent datum ([`nonempty_model_iff_exists_isContinuous`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Descent.html#TauCeti.AlgebraicBelyiPair.nonempty_model_iff_exists_isContinuous)).
- **Faithfulness of the Galois action** — a faithful automorphism action on an algebraic extension of `ℚ` stays faithful on classes of algebraic Belyi pairs ([`instFaithfulSMul`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Polynomial/Faithfulness.html#TauCeti.AlgebraicBelyiPair.IsoClass.instFaithfulSMul)).

### Notable definitions and infrastructure

- **Points as places** — the points of a compact connected Riemann surface are the places of its function field, with matching ramification indices. This is what lets an analytic pair [algebraize](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/BelyiPair/Algebraization.html#TauCeti.AnalyticBelyiPair.toAlgebraicBelyiPair) ([`placeEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/FunctionField/Place.html#TauCeti.RiemannSurface.MeromorphicFunction.placeEquiv)).
- **Morphisms of analytic Belyi pairs** — holomorphic maps over the sphere, along which degrees multiply and monodromy triples are intertwined. Automorphism groups have order dividing the degree, with equality exactly for regular pairs. This gives 8.4 its functoriality, which the comparison contract of 9.8 will need ([`AnalyticBelyiPair.Hom`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/BelyiPair/Hom.html#TauCeti.AnalyticBelyiPair.Hom)).
- **The three-point Galois group** — `π₁ᵍᵉᵒ` defined field-theoretically as a profinite group, whose finite subextensions are exactly the algebraic Belyi pairs ([`threePointGaloisGroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/FundamentalGroup.html#TauCeti.threePointGaloisGroup)).

### Roadmap coverage

Layers **0, 2, 3, 4 and 11 are done**. Every other layer is **partial**:

- **Layer 1** lacks label semantics in degrees 6–11, which waits on a supplier's transitive-group table.
- **Layers 5–7** lack the chart description of the punctured neighbourhood of `∞`, general monodromy pullbacks, the associated cover's finiteness and functoriality, the rest of 6.3, general compactification uniqueness and the assembled embedded graph.
- **Layer 8** lacks the carrier equivalences (8.1) and the cyclic order of germs (8.7). Its genus reconciliation is done, and 8.4's morphisms and automorphisms are now substantially filled in.
- **Layer 9** has the degree theorem, points as places, algebraization and injective pullback of function fields. It lacks the fixed-base Hom comparison (9.1C), the local comparison, analytification and the comparison contract.
- **Layer 10** lacks finiteness over `ℂ` in bounded degree, the final descent to `ℚ̄` and the acceptance examples.
- **Layers 12–13** have `π₁ᵍᵉᵒ`, the profinite calculus, cyclotomic surjectivity and faithfulness on algebraic classes. They lack the cover comparison, the outer action, and the branch-cycle and peripheral theorems.
- **Layer 14** lacks the `6T6` certificate and arithmetic certificates for Galois orbits.

## The frontier

- **Analytification and the local comparison (9.5–9.8)** — match genus and automorphisms under algebraization, compare punctured-cover components with places, and build the inverse functor. The new morphism theory and pullback of function fields supply the functoriality on the analytic side.
- **Descent from `ℂ` (10.6–10.7)** — prove finiteness in bounded degree, then finish the number-field model. Köck's theorem bounds the degree over the field of moduli, but it does not by itself produce a number field.
- **Monodromy for `π₁ᵍᵉᵒ` (12.4–12.6)** — compare finite covers over `ℚ̄` and `ℂ`, match monodromy groups, then form the outer Galois action.
- **Fixed-base constant extension (9.1C)** — the bijection on maps over `k(t)` for algebraically closed constant fields, which 10.6 consumes.
- **The `6T6` label (1.6, 14.6)** — blocked until the supplier provides the transitive-group table for degrees six to eleven.
