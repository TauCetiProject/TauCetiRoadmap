<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusionPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local model data, Hodge and abelian-type predicates, tameness and (NE) conditions, scheme-representative specification","state":"untouched"},{"id":"Layer 1","remaining":"polynomial Schubert-bound closures, their normality and comparisons; needs polynomial BD Grassmannian carriers","state":"untouched"},{"id":"Layer 2","remaining":"§§2.1-2.4 and 2.6; flatness, flat-closure equality and GSp case of §2.5; §2.7 image as closed subscheme and composite with chain and symplectic maps","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"b25abaee2b6affe017176bdb064651996916bc7911a2ff75e45487fe797b5ce1","roadmap":"GeometricSatakeAndFusionPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GeometricSatakeAndFusionPartII

This file documents the status of the GeometricSatakeAndFusionPartII roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is still the only layer with content. Its trace symplectic restriction of scalars (§2.8) is in place at both the form level and the group level. The period-total direct-sum embedding (§2.7) now works for any finite number of factors, and its image is described on points. The GL chain incidence scheme (§2.5) has its generic fibre identified but not its flatness. Nothing else has begun, including the three headline theorems: connected tubes, normality of minuscule local models and centrality of the test function.

### Named results

- **The generic fibre of the chain incidence scheme**: after any base change inverting π, the projection of the standard GL chain incidence scheme to the Grassmannian of its first lattice is an isomorphism. So generically the model is the diagonal Grassmannian ([`TauCeti.AlgebraicGeometry.isIso_pullback_map_standardChainProjection`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/GenericFiber.html#TauCeti.AlgebraicGeometry.isIso_pullback_map_standardChainProjection)).
- **The direct-sum embedding of Grassmannians**: for a finite module M and quotient ranks q_i, taking direct sums gives a closed immersion from the product of the G(q_i, M) into G(Σ q_i, M^n). This is the closed-immersion half of §2.7 ([`TauCeti.AlgebraicGeometry.isClosedImmersion_flagGrassmannianProductPiHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/AffineFlag/DirectSum.html#TauCeti.AlgebraicGeometry.isClosedImmersion_flagGrassmannianProductPiHom)).
- **The image of the direct sum**: a point is a direct sum exactly when its submodule is stable under the coordinate idempotents and has the prescribed rank on each axis at every prime. The same test works over every test algebra ([`Module.Grassmannian.mem_range_piBaseChange_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Grassmannian/Pi.html#Module.Grassmannian.mem_range_piBaseChange_iff)).
- **The restriction-of-scalars similitude embedding**: similitudes of a family of forms with one common multiplier in F× embed into the similitude group of the traced orthogonal sum. This works along any nonzero functional, including a separable trace ([`LinearMap.mem_range_compBilinFormSimilitudeHom_comp_piSimilitudeHom_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.mem_range_compBilinFormSimilitudeHom_comp_piSimilitudeHom_iff)).
- **Trace transfer and separability**: for a finite extension K/F and a nondegenerate K-form on a nonzero space, the traced F-form is nondegenerate exactly when K/F is separable ([`LinearMap.nondegenerate_trace_compBilinForm_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.nondegenerate_trace_compBilinForm_iff)).

### Notable definitions and infrastructure

- **Transition schemes and the chain incidence scheme.** The [transition scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/AffineFlag/Basic.html#TauCeti.AlgebraicGeometry.transitionScheme) is the closed subscheme of a product of Grassmannians cut out by compatibility with prescribed transition maps. Specialised to a standard periodic chain, it gives the [GL chain incidence scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Basic.html#TauCeti.AlgebraicGeometry.standardChainScheme), which the README now cites as the §2.5 carrier and whose flatness is the next theorem.
- **Direct sums of Grassmannian points.** The [direct-sum map on points](https://taucetiproject.org/docs/TauCeti/RingTheory/Grassmannian/Pi.html#Module.Grassmannian.piBaseChange) comes with an inverse on its image that restricts to the axes. Its scheme-level counterpart is the [direct-sum morphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/AffineFlag/DirectSum.html#TauCeti.AlgebraicGeometry.flagGrassmannianProductPiHom), which is unique with its action on points.

### Roadmap coverage

Layer 2 is partial.

- **§2.8** is essentially complete, including the [obstruction for independent multipliers](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.compl₁₂_compBilinForm_pi_piMap_eq_smul_iff_eq_algebraMap). Nondegeneracy on V^r follows from the trace result together with orthogonal sums, but no single theorem states it.
- **§2.7** has the n-factor closed immersion and its image described on points. It still lacks two things: the image as a closed subscheme, and the composite with the chain incidence map and the symplectic embedding.
- **§2.5** has the GL incidence scheme, its universal property, the [period-one check](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Basic.html#TauCeti.AlgebraicGeometry.isIso_transitionSchemeπ_standardChainTransition) and the generic fibre. It lacks flatness, equality with the flat closure, the refinement schemes X_I and the whole GSp version.
- **§§2.1–2.4 and 2.6** have nothing.

Layers 0, 1 and 3–8 are untouched. The tree index holds no local-model data, Hodge or tameness predicates, polynomial closures, weakly normal models, Schubert tangent spans, tubes or nearby cycles.

## The frontier

- **Flatness of the GL chain incidence scheme (§2.5).** What remains is flatness over O_F. By the README's route it comes from a reduced special fibre plus lifting the generic points of its maximal components. Equality with the flat closure then follows from the generic fibre already proved. The reducedness step needs Schubert-splitting inputs that the roadmap records as supplier gaps.
- **Finishing §2.7.** Cut out the idempotent-stable, fixed-rank locus as a closed subscheme and identify it with the image of the direct-sum embedding. Then compose that embedding with the chain incidence map, and, for the polarized total lattice, with the tame symplectic embedding of §2.6.
- **The GSp chain incidence scheme (§2.5).** Add the annihilator conditions to the transition scheme. Then prove that forgetting them is a closed immersion into the GL model, and prove flatness in every residue characteristic.
- **Layer 0 data (§§0.1–0.3).** These are local model data, Hodge and abelian-type predicates, and the tameness and (NE) conditions. They depend largely on carriers that ReductiveGroupsPartII is meant to provide.
- **Everything from Layer 3 on.** This is blocked on the integral local-model v-sheaf from GeometricSatakeAndFusion and on the tube and uniqueness results from DiamondsAndVStacksPartII.
