<!--tauceti-status:v1 {"roadmap":"DiagrammaticCoherence","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"pivotal, braided-pivotal and ribbon syntax, congruences and interpretations; rigid presentations by extra equations and rigid substitution","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"compatibility of normalization comparisons with evaluation, coevaluation and mates; planar winding diagrams; the rigid coherence theorem","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"300929cd373dad96ab32a443936e53a9456267fd9d49736a28f1fa2eba323fce","roadmap":"DiagrammaticCoherence","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: DiagrammaticCoherence

This file documents the status of the DiagrammaticCoherence roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the algebraic floor, has substantial content. Its monoidal row is complete, and the rigid and braided rows now have free categories, but the pivotal, braided-pivotal and ribbon rows have no syntax. Layer 4 has object-level winding normalization with categorical comparisons. Nothing geometric exists, and no coherence theorem from Layers 2–8 has begun.

### Named results

- **The universal property of the free rigid monoidal category** — for a duality signature, interpretations in a rigid target and strong monoidal functors out of the free rigid category form equivalent groupoids: [`equivCoreMonoidalFunctor`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Free/DualitySignature/Interpretation.html#TauCeti.DualitySignature.Interpretation.equivCoreMonoidalFunctor).
- **The universal property of the free monoidal category on a tensor signature** — the same groupoid equivalence for coupons of arbitrary arity and non-strict targets: [`equivCoreMonoidalFunctor`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Free/TensorSignature/Interpretation.html#TauCeti.TensorSignature.Interpretation.equivCoreMonoidalFunctor).
- **The free braided category is not symmetric** — the double crossing of two generators is not the identity, detected by a weighted exponent sum of crossings and coupons: [`braiding_comp_braiding_ne_id`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Free/TensorSignature/Braided/ExponentSum.html#TauCeti.TensorSignature.FreeBraided.braiding_comp_braiding_ne_id).
- **Twist-preserving and pivotal-preserving braided functors are equivalent** — for braided rigid categories with compatible pivotal and balanced structures, the two functor categories and their groupoids are equivalent, compatibly with forgetting and whiskering. Layer 7 uses this §0.3 comparison: [`braidedPivotalBalancedFunctorEquivOfEq`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Functor/Groupoid.html#TauCeti.braidedPivotalBalancedFunctorEquivOfEq).
- **Functor-level Drinfeld compatibility** — a strong braided functor between rigid braided categories sends the Drinfeld isomorphism u_X to u_{F X} along the bidual comparison κ_X: [`map_drinfeldIso_hom_comp_mapDoubleRightDualIso_hom`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Functor/Basic.html#CategoryTheory.Functor.map_drinfeldIso_hom_comp_mapDoubleRightDualIso_hom).

### Notable definitions and infrastructure

- **The free braided category on a tensor signature** [`FreeBraided`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Free/TensorSignature/Braided/Basic.html#TauCeti.TensorSignature.FreeBraided) and its [quotient by extra typed equations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Presentation/Braided.html#TauCeti.TensorSignature.PresentedBraided). An interpretation descends exactly when the free lift respects the equations, and substitutions compose and descend. This is the algebraic side that Layer 3's spatial diagrams must be compared against.
- **Winding words and their evaluation**: [`normalizeIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Diagram/RigidObject/Evaluation.html#TauCeti.RigidObject.normalizeIso) identifies the evaluation of a formal rigid object with that of its winding word, where letters at level n become [integer iterated duals](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Rigid/IteratedDual.html#TauCeti.iteratedDual), with no parity reduction.
- **The bidual comparison** [`mapDoubleRightDualIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Rigid/Functor.html#CategoryTheory.Functor.mapDoubleRightDualIso), built by the roadmap's formula κ_X = δ_{X*} ≫ ((δ_X)*)⁻¹, natural and compatible with composites and monoidal natural isomorphisms.

### Roadmap coverage

Layer 0 is partial. The monoidal row covers §§0.1–0.3: substitution has its unit and associativity laws, presentations and the groupoid universal property are in place, and §0.3's Drinfeld and twist–pivotal comparisons are complete. The rigid row has a free category with its groupoid universal property, but no presentations by extra equations or morphism substitution have been established. The braided row has its free category, presentations, substitution and a descent criterion. Whether it also has a groupoid-form universal property is not established here. The pivotal, braided-pivotal and ribbon rows have no syntax. Layer 4 is partial: §4.1's object normalization now has categorical comparison isomorphisms, but their compatibility with evaluation, coevaluation and mates, the planar winding diagrams and the coherence theorem are missing. The algebraic sides of Layers 2 and 3, the free monoidal and free braided categories, live in Layer 0, but neither layer has a planar or spatial diagram category, so both count as untouched. Layers 1 and 5–8 are untouched.

## The frontier

- **Rigid comparison maps on morphisms** — prove that [`normalizeIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Diagram/RigidObject/Evaluation.html#TauCeti.RigidObject.normalizeIso) respects evaluation, coevaluation, mates and substitution, and compare it with Mathlib's dual functors, as §4.1 asks.
- **Rigid presentations and substitution** — quotients of the free rigid category by typed extra equations and substitution of rigid expressions into coupons, matching what the braided row now has.
- **Braided groupoid universal property** — the descent criterion exists. An equivalence between interpretations and strong braided functors, like the one the monoidal and rigid rows have, is not established here.
- **Pivotal, braided-pivotal and ribbon syntax** — free categories with ℤ/2 dual levels, whose comparisons come from the chosen pivotal structure. These need PivotalSpherical's pivotal and ribbon structures.
- **Finite progressive planar diagrams (§1.1)** — the first geometric carrier, which every coherence theorem from Joyal–Street onward to Shum needs. It depends on the relative geometric suppliers from GeometricTopology and KhovanovHomology.
