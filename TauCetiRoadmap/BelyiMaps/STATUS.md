<!--tauceti-status:v1 {"roadmap":"BelyiMaps","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"separation of the sixteen degree-six labels; reference groups and label semantics in degrees 8 to 11","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"associated-cover finite-fibre instance, coproducts and edge cases (6.2); naturality of the classifications in maps of covers (6.3)","state":"partial"},{"id":"Layer 7","remaining":"compactification uniqueness for competitors that are not branched covers; the assembled embedded-graph bijection","state":"partial"},{"id":"Layer 8","remaining":"carrier equivalences (8.1) and the well-defined cyclic order of germs (8.7)","state":"partial"},{"id":"Layer 9","remaining":"local comparison beyond the coefficient rings (9.6), analytification (9.7), genus comparison and the contract (9.8)","state":"partial"},{"id":"Layer 10","remaining":"finiteness over C in bounded degree, final descent to Q-bar with the classification corollary, acceptance examples","state":"partial"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","remaining":"finite-cover comparison and monodromy matching for the geometric group, outer Galois action, peripheral inertia and branch-cycle theorem","state":"partial"},{"id":"Layer 13","remaining":"the pro-l outer Galois action, peripheral-power theorem and dyadic instance; transfer of faithfulness to dessins","state":"partial"},{"id":"Layer 14","remaining":"curve and map fields parsed as algebraic Belyi pairs; orbit certificates comparing stored orbit sizes with true Galois orbits","state":"partial"}],"readme_sha":"c340d5e2f5c5d1d3e43e4737840e928854caa9f22da0546e90ece24c42bdfc1a","roadmap":"BelyiMaps","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: BelyiMaps

This file documents the status of the BelyiMaps roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite combinatorics (Layers 0 and 2–4), the thrice-punctured sphere (Layer 5) and the theory of fields of moduli and definition (Layer 11) are done. So are analytic Riemann existence, fully faithful algebraization, the existence half of Belyi's theorem and Köck's descent. Still open: analytification, the finiteness that makes the field of moduli over `ℂ` a number field, and the arithmetic fundamental-group theorems. No layer is untouched.

### Named results

- **Analytic Riemann existence, dessin form** — isomorphism classes of analytic Belyi pairs correspond to connected dessins, and deck groups match dessin automorphisms ([`isoClassEquivConnectedRibbonGraph`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/FilledCover/Dessin/Basic.html#TauCeti.AnalyticBelyiPair.isoClassEquivConnectedRibbonGraph)).
- **Full faithfulness of algebraization** — morphisms of analytic Belyi pairs correspond, with direction reversed, to `ℂ(t)`-algebra maps of their function fields ([`homEquivAlgHom`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/BelyiPair/Algebraization.html#TauCeti.AnalyticBelyiPair.homEquivAlgHom)).
- **Belyi's theorem, existence direction** — every function field with exact constants over an algebraic extension of `ℚ` admits a Belyi map ([`exists_isAlgebraicBelyiPair`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Existence.html#TauCeti.IsFunctionField.exists_isAlgebraicBelyiPair)).
- **Köck's descent theorem** — over an algebraically closed field of characteristic zero, every algebraic Belyi pair has a model over an extension of its field of moduli of degree at most the Belyi degree ([`exists_relfinrank_le_finrank_and_nonempty_model`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Model/ModuliDescent.html#TauCeti.AlgebraicBelyiPair.exists_relfinrank_le_finrank_and_nonempty_model)).
- **Weil's criterion** — over a Galois extension, possibly infinite, a Belyi pair has a model over the base exactly when it carries a continuous descent datum ([`nonempty_model_iff_exists_isContinuous`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Belyi/Descent.html#TauCeti.AlgebraicBelyiPair.nonempty_model_iff_exists_isContinuous)).

### Notable definitions and infrastructure

- **The degree theorem** — `[M(X) : ℂ(t)] = deg β` for a finite holomorphic map on a compact connected Riemann surface ([`finrank_ratFunc_eq_degree`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/FunctionField/PointSeparation.html#TauCeti.RiemannSurface.MeromorphicFunction.finrank_ratFunc_eq_degree)).
- **Constant extension over a fixed base** — along a regular extension `L/k`, maps over `k(t)` correspond exactly to maps over `L(t)`, so isomorphism classes and automorphism groups survive base change. Finiteness in bounded degree (10.6) consumes it ([`constantExtensionAlgHomEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/ConstantExtension/AlgHom.html#TauCeti.constantExtensionAlgHomEquiv)).
- **The analytic local ring at a point** — holomorphic functions localized at a point form a discrete valuation ring with residue field `ℂ`, embedding into `ℂ((s))` by Laurent expansion. The local comparison 9.6 works over these rings ([`isDiscreteValuationRing`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HolomorphicFunctions/LocalRing.html#TauCeti.HolomorphicFunctions.isDiscreteValuationRing)).

### Roadmap coverage

Layers **0, 2, 3, 4, 5 and 11 are done**. Layer 5's last item, describing each standard punctured neighbourhood through a chart of `OnePoint ℂ` centred at its puncture, is realized by the [extended inverse puncture coordinates](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/SphereCharts.html#TauCeti.ThricePuncturedSphere.Puncture.sphereCoordInv). These are [open embeddings of the plane onto neighbourhoods of the punctures](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ThricePuncturedSphere/SphereCharts.html#TauCeti.ThricePuncturedSphere.Puncture.isOpenEmbedding_sphereCoordInv). Every other layer is **partial**:

- **Layer 1** has reference groups through degree seven, with labels separated in degree seven. It lacks a proof that the sixteen degree-six labels are mutually exclusive, and degrees 8–11 have no reference groups yet.
- **Layer 6** lacks the associated cover's finite-fibre instance, coproduct and edge cases (6.2), and naturality in maps of covers (6.3).
- **Layer 7** has compactification uniqueness among topological branched covers. It lacks uniqueness against an arbitrary competitor and the assembled embedded-graph bijection.
- **Layer 8** has the edge and triangle rotations at all three kinds of point in the filled charts. It lacks the carrier equivalences (8.1) and the cyclic order of germs (8.7).
- **Layer 9** lacks 9.6 beyond its coefficient rings, analytification (9.7) and the contract (9.8).
- **Layer 10** has 10.1–10.5 and the model over a finite extension of the field of moduli. It lacks finiteness over `ℂ` in bounded degree, the final descent to `ℚ̄` with its classification corollary, and the acceptance examples.
- **Layers 12–13** have `π₁ᵍᵉᵒ`, cyclotomic surjectivity and faithfulness on algebraic classes, but not the outer action or the branch-cycle and peripheral theorems.
- **Layer 14** has the record, certification-level and label layers. Its suite includes a [valid `6T6` passport row](https://taucetiproject.org/docs/TauCeti/Combinatorics/PermutationTriple/LMFDB/PassportRecord/EllipticPrimitivization.html#TauCeti.PermutationTriple.LMFDB.isValidAt_genusTwoPassportRecord), whose validity certifies its group label, and the `5T1-5_5_5` rows. It lacks parsed curve and map fields and the orbit certificates for true Galois orbits.

## The frontier

- **The local comparison (9.6)**: finite normalization with the local degree identity, the smooth root covering, and the component maps with exact ramification.
- **Analytification and the contract (9.7–9.8)**: build analytic pairs from algebraic ones. Algebraization is already fully faithful, so this is essential surjectivity.
- **Finiteness and descent to `ℚ̄` (10.6–10.7)**: finiteness of degree-`n` classes over `ℂ`, which on the README's route needs 9.8, then the number-field model and its constant extension to `ℚ̄`.
- **The cyclic order of germs (8.7)**: the rotations hold chart by chart; what remains is a well-defined cyclic order from the holomorphic charts, and with it the embedded graph as the full ribbon graph.
- **Monodromy for `π₁ᵍᵉᵒ` (12.4–12.6)**: compare finite covers over `ℚ̄` and `ℂ` and their monodromy, then form the outer action.
