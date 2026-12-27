<!--tauceti-status:v1 {"roadmap":"BelyiMaps","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"label semantics in degrees 6 to 11, behind the transitive-group supplier gap","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the chart description of the punctured neighbourhood of infinity in OnePoint ℂ (5.1)","state":"partial"},{"id":"Layer 6","remaining":"associated-cover finite-fibre instance, coproducts and edge cases (6.2); naturality of the classifications in maps of covers (6.3)","state":"partial"},{"id":"Layer 7","remaining":"general compactification uniqueness and the assembled embedded-graph bijection","state":"partial"},{"id":"Layer 8","remaining":"carrier equivalences (8.1) and the cyclic order of germs (8.7)","state":"partial"},{"id":"Layer 9","remaining":"local comparison beyond the coefficient rings (9.6), analytification (9.7), genus comparison and the contract (9.8)","state":"partial"},{"id":"Layer 10","remaining":"finiteness over C in bounded degree, final descent to Q-bar with the classification corollary, acceptance examples","state":"partial"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","remaining":"finite-cover comparison and monodromy matching for the geometric group, outer Galois action, peripheral inertia and branch-cycle theorem","state":"partial"},{"id":"Layer 13","remaining":"the pro-l outer Galois action, peripheral-power theorem and dyadic instance; transfer of faithfulness to dessins","state":"partial"},{"id":"Layer 14","remaining":"the 6T6 reference-group certificate and arithmetic comparison of stored embeddings with true Galois orbits","state":"partial"}],"readme_sha":"c340d5e2f5c5d1d3e43e4737840e928854caa9f22da0546e90ece24c42bdfc1a","roadmap":"BelyiMaps","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: BelyiMaps

This file documents the status of the BelyiMaps roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite combinatorics (Layers 0 and 2–4) and the theory of fields of moduli and definition (Layer 11) are done. So are analytic Riemann existence, full faithfulness of algebraization, the existence direction of Belyi's theorem, Köck's model descent and the classification of covers of `ℂ ∖ {0, 1}`. Analytification, the finiteness that makes the field of moduli over `ℂ` a number field, and the arithmetic fundamental-group theorems are still open. No layer is untouched.

### Named results

- **Analytic Riemann existence, dessin form**: isomorphism classes of analytic Belyi pairs correspond to connected dessins, and deck groups match dessin automorphisms ([`isoClassEquivConnectedRibbonGraph`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/FilledCover/Dessin/Basic.html#TauCeti.AnalyticBelyiPair.isoClassEquivConnectedRibbonGraph)).
- **Full faithfulness of algebraization**: morphisms of analytic Belyi pairs correspond, in the opposite direction, to `ℂ(t)`-algebra maps of their function fields ([`homEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/BelyiPair/Algebraization.html#TauCeti.AnalyticBelyiPair.homEquivAlgHom)).
- **Belyi's theorem, existence direction**: every function field with exact constants over an algebraic extension of `ℚ` admits a Belyi map ([`exists_isAlgebraicBelyiPair`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Existence.html#TauCeti.IsFunctionField.exists_isAlgebraicBelyiPair)).
- **Köck's descent theorem**: over an algebraically closed field of characteristic zero, every algebraic Belyi pair has a model over an extension of its field of moduli whose degree is bounded by the Belyi degree. Galois pairs have a model over the field of moduli itself ([`exists_relfinrank_le_finrank_and_nonempty_model`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Model/ModuliDescent.html#TauCeti.AlgebraicBelyiPair.exists_relfinrank_le_finrank_and_nonempty_model), [`nonempty_model_fieldOfModuli_of_isGalois`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Model/ModuliDescent.html#TauCeti.AlgebraicBelyiPair.nonempty_model_fieldOfModuli_of_isGalois)).
- **Weil's criterion**: over a Galois extension, possibly infinite, a Belyi pair has a model over the base exactly when it carries a continuous descent datum ([`nonempty_model_iff_exists_isContinuous`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Descent.html#TauCeti.AlgebraicBelyiPair.nonempty_model_iff_exists_isContinuous)).

### Notable definitions and infrastructure

- **Constant extension over a fixed base**: along a regular extension `L/k`, maps over `k(t)` correspond exactly to maps over `L(t)`, so isomorphism classes and automorphism groups survive base change. Degree and ramification at contracting places are preserved as well. This is the input that 10.6 needs ([`constantExtensionAlgHomEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/ConstantExtension/AlgHom.html#TauCeti.constantExtensionAlgHomEquiv)).
- **The degree theorem**: `[M(X) : ℂ(t)] = deg β` for a finite holomorphic map on a compact connected Riemann surface. It is what lets analytic pairs be algebraized ([`finrank_ratFunc_eq_degree`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/FunctionField/PointSeparation.html#TauCeti.RiemannSurface.MeromorphicFunction.finrank_ratFunc_eq_degree)).
- **The analytic local ring at a point**: holomorphic functions localized at a point form a discrete valuation ring with residue field `ℂ`, embedding into `ℂ((s))` by Laurent expansion. The local comparison 9.6 works over these rings ([`isDiscreteValuationRing`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/LocalRing.html#TauCeti.HolomorphicFunctions.isDiscreteValuationRing)).

### Roadmap coverage

Layers **0, 2, 3, 4 and 11 are done**. Every other layer is **partial**:

- **Layer 1** lacks label semantics in degrees 6–11, waiting on a supplier's transitive-group table.
- **Layer 5** has the 5.1 edge cases, including that the [two half-plane pieces are not simply connected](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/PuncturedHalfPlanes.html#TauCeti.ThricePuncturedSphere.not_isSimplyConnected_leftOpen). Monodromy (5.3) is now complete. Only the description of the neighbourhood of `∞` as the image of a chart of `OnePoint ℂ` remains.
- **Layer 6** classifies covers at every level of rigidification. It lacks the associated cover's finite-fibre instance, coproduct and edge cases (6.2), and naturality in maps of covers (6.3).
- **Layer 7** lacks general compactification uniqueness and the assembled embedded-graph bijection.
- **Layer 8** lacks the carrier equivalences (8.1) and the cyclic order of germs (8.7).
- **Layer 9** has the degree theorem, fully faithful algebraization and the Hom comparison of 9.1C. A componentwise 9.1C statement for products of fields was not found. The local comparison (9.6) has only its coefficient rings. Analytification (9.7) and the contract (9.8) have not begun.
- **Layer 10** has 10.1–10.5 and step 5 of 10.7, the model over a finite extension of the field of moduli. It lacks finiteness over `ℂ` in bounded degree, the final descent to `ℚ̄` with the classification corollary, and the acceptance examples.
- **Layers 12–13** have `π₁ᵍᵉᵒ`, the profinite calculus, cyclotomic surjectivity and faithfulness on algebraic classes. They lack the cover comparison, the outer action, and the branch-cycle and peripheral theorems.
- **Layer 14** lacks the `6T6` certificate and arithmetic certificates for Galois orbits.

## The frontier

- **The local comparison (9.6)**: the coefficient rings are in place. Next come finite normalization with the local degree identity, the smooth root covering, and the component maps with exact ramification.
- **Analytification and the contract (9.7–9.8)**: build analytic pairs from algebraic ones. Algebraization is already fully faithful, so this is essential surjectivity.
- **Finiteness and descent to `ℚ̄` (10.6–10.7)**: the 9.1C comparison and Köck's model are both available. What remains is finiteness of degree-`n` classes over `ℂ`, which by the README's route needs 9.8, and then the number-field model and its constant extension to `ℚ̄`.
- **Monodromy for `π₁ᵍᵉᵒ` (12.4–12.6)**: compare finite covers over `ℚ̄` and `ℂ` and match their monodromy, then form the outer Galois action.
- **Closing Layer 6**: naturality of the cover classifications, and the remaining 6.2 statements for the associated cover.
