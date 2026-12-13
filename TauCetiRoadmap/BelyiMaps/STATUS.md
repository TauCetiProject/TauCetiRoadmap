<!--tauceti-status:v1 {"roadmap":"BelyiMaps","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"label semantics in degrees 6 to 11, behind the transitive-group supplier gap","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the chart description of the punctured neighbourhood of infinity (5.1); general monodromy pullbacks and examples (5.3)","state":"partial"},{"id":"Layer 6","remaining":"associated-cover finiteness and functoriality; classification naturality, composite anharmonic pullbacks and the subgroup conjugation relation","state":"partial"},{"id":"Layer 7","remaining":"general compactification uniqueness and the assembled embedded-graph bijection","state":"partial"},{"id":"Layer 8","remaining":"carrier equivalences (8.1) and the cyclic order of germs (8.7)","state":"partial"},{"id":"Layer 9","remaining":"fixed-base Hom comparison (9.1C); genus under algebraization, local comparison (9.6), analytification (9.7) and the contract (9.8)","state":"partial"},{"id":"Layer 10","remaining":"finiteness over C in bounded degree, final number-field descent and acceptance examples","state":"partial"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","remaining":"finite-cover comparison and monodromy matching for the geometric group, outer Galois action, peripheral inertia and branch-cycle theorem","state":"partial"},{"id":"Layer 13","remaining":"the pro-l outer Galois action, peripheral-power theorem and dyadic instance; transfer of faithfulness to dessins","state":"partial"},{"id":"Layer 14","remaining":"the 6T6 reference-group certificate and arithmetic comparison of stored embeddings with true Galois orbits","state":"partial"}],"readme_sha":"bcc3a53b410465ba631263d44fe9dad0ce958cf0b0c52316d6d88f9a35a86753","roadmap":"BelyiMaps","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: BelyiMaps

This file documents the status of the BelyiMaps roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite combinatorics (Layers 0, 2–4) and the theory of fields of moduli and definition (Layer 11) are done. Analytic Riemann existence, the existence direction of Belyi's theorem, Weil's descent criterion and faithfulness on algebraic classes are proved, and algebraization is now a fully faithful functor from analytic to algebraic Belyi pairs. Analytification, the inverse direction, has not started. Descent from `ℂ` and the arithmetic fundamental-group theorems remain partial. No layer is untouched.

### Named results

- **Analytic Riemann existence, dessin form** — isomorphism classes of analytic Belyi pairs correspond to connected dessins, with deck groups matching dessin automorphisms ([`isoClassEquivConnectedRibbonGraph`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/FilledCover/Dessin/Basic.html#TauCeti.AnalyticBelyiPair.isoClassEquivConnectedRibbonGraph)).
- **Full faithfulness of algebraization** — morphisms of analytic Belyi pairs correspond to `ℂ(t)`-algebra maps of their function fields in the opposite direction. So a pair is determined by its function field, and its automorphisms are the field's automorphisms over `ℂ(t)` ([`homEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/BelyiPair/Algebraization.html#TauCeti.AnalyticBelyiPair.homEquivAlgHom)).
- **Belyi's theorem, existence direction** — every function field with exact constants over an algebraic extension of `ℚ` admits a Belyi map ([`TauCeti.IsFunctionField.exists_isAlgebraicBelyiPair`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Existence.html#TauCeti.IsFunctionField.exists_isAlgebraicBelyiPair)).
- **Weil's criterion** — over a Galois extension, possibly infinite, a Belyi pair has a model over the base exactly when it carries a continuous descent datum ([`nonempty_model_iff_exists_isContinuous`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Descent.html#TauCeti.AlgebraicBelyiPair.nonempty_model_iff_exists_isContinuous)).
- **Faithfulness of the Galois action** — a faithful automorphism action on an algebraic extension of `ℚ` stays faithful on classes of algebraic Belyi pairs ([`instFaithfulSMul`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Polynomial/Faithfulness.html#TauCeti.AlgebraicBelyiPair.IsoClass.instFaithfulSMul)).

### Notable definitions and infrastructure

- **The degree theorem** — for a finite holomorphic map `β` on a compact connected Riemann surface, `[M(X) : ℂ(t)] = deg β`. Together with the identification of points with places, it is what lets an analytic pair [algebraize](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/BelyiPair/Algebraization.html#TauCeti.AnalyticBelyiPair.toAlgebraicBelyiPair) ([`finrank_ratFunc_eq_degree`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/FunctionField/PointSeparation.html#TauCeti.RiemannSurface.MeromorphicFunction.finrank_ratFunc_eq_degree)).
- **The point map of a function-field homomorphism** — an algebra map `M(Y) → M(X)` sends each point of `X` to the unique point of `Y` where every function takes the matching value. This map is continuous, and the algebra map is pullback along it. It turns algebraic morphisms back into geometric ones, which is the engine of full faithfulness ([`pointMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/FunctionField/AlgHom.html#TauCeti.RiemannSurface.MeromorphicFunction.pointMap)).
- **The three-point Galois group** — `π₁ᵍᵉᵒ` defined field-theoretically as a profinite group, whose finite subextensions are exactly the algebraic Belyi pairs ([`threePointGaloisGroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/FundamentalGroup.html#TauCeti.threePointGaloisGroup)).

### Roadmap coverage

Layers **0, 2, 3, 4 and 11 are done**. Every other layer is **partial**:

- **Layer 1** lacks label semantics in degrees 6–11, which wait on a supplier's transitive-group table.
- **Layer 5** lacks the chart description of the punctured neighbourhood of `∞` in `OnePoint ℂ` (5.1), and general monodromy pullbacks with their examples (5.3).
- **Layer 6** lacks the associated cover's finiteness and functoriality (6.2). In 6.3 it lacks naturality, the composite anharmonic pullbacks and the subgroup conjugation relation. The pointed counts `13, 71, 461` [are proved](https://taucetiproject.org/docs/TauCeti/Combinatorics/PermutationTriple/ConnectedCount.html#TauCeti.MarkedIsoClass.natCard_five).
- **Layer 7** has its local model, now complete with the [classification of punctured-disc covers by degree](https://taucetiproject.org/docs/TauCeti/Topology/Covering/PuncturedDisc.html#IsCoveringMap.exists_homeomorph_puncturedDiscPow_comp_eq_iff). It lacks general compactification uniqueness and the assembled embedded-graph bijection.
- **Layer 8** lacks the carrier equivalences (8.1) and the cyclic order of germs (8.7).
- **Layer 9** has the degree theorem, points as places, and algebraization with matching automorphism groups. It lacks the fixed-base Hom comparison (9.1C), the genus comparison, the local comparison (9.6), analytification (9.7) and the comparison contract (9.8).
- **Layer 10** lacks finiteness over `ℂ` in bounded degree, the final descent to `ℚ̄` and the acceptance examples.
- **Layers 12–13** have `π₁ᵍᵉᵒ`, the profinite calculus, cyclotomic surjectivity and faithfulness on algebraic classes. They lack the cover comparison, the outer action, and the branch-cycle and peripheral theorems.
- **Layer 14** lacks the `6T6` certificate and arithmetic certificates for Galois orbits.

## The frontier

- **Analytification and the local comparison (9.6–9.8)** — build analytic pairs from algebraic ones and prove the two constructions inverse, then compare genera and state the contract. Full faithfulness is in place, so only essential surjectivity remains for the equivalence.
- **Descent from `ℂ` (10.6–10.7)** — prove finiteness in bounded degree, then finish the number-field model. Köck's theorem bounds the degree over the field of moduli, but it does not by itself produce a number field.
- **Fixed-base constant extension (9.1C)** — the bijection on maps over `k(t)` for algebraically closed constant fields, which 10.6 consumes.
- **Monodromy for `π₁ᵍᵉᵒ` (12.4–12.6)** — compare finite covers over `ℚ̄` and `ℂ`, match monodromy groups, then form the outer Galois action.
- **The `6T6` label (1.6, 14.6)** — blocked until the supplier provides the transitive-group table for degrees six to eleven.
