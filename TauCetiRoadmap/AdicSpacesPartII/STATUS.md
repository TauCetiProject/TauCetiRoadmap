<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R0","remaining":"R0.2 sheafiness, non-adic fibre products, valuative criteria, composition of proper maps, 1.4.5(ii), quasi-finite base change, Huber's étale classes, R0.9, R0.17, R0.22","state":"partial"},{"id":"Layer R1","remaining":"all but the open-ideal lemma of R1.9: Huber's scheme-adic fibre product, the analytification functor, the rigid-adic comparison, analytic groups","state":"partial"}],"readme_sha":"5a0586d173cf8145bee3dcf1a440759d8b2fd6d11d1ac1a88db06091fe976944","roadmap":"AdicSpacesPartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: AdicSpacesPartII

This file documents the status of the AdicSpacesPartII roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer R0 has its ring-level inputs, completed tensor products, the finiteness classes and fibre products in Huber's adic case. It has the topological morphism classes from separated to partially proper, with Huber's Lemma 1.3.4 complete and adic base change for each of them. It still lacks Huber's sheafiness theorem for a noetherian ring of definition, non-adic fibre products, the valuative criteria, composition of separated and proper maps, and Huber's unramified, smooth and étale classes. Layer R1 has one supporting lemma and none of analytification itself.

### Named results

- **Huber's Lemma 1.3.4** — a morphism of adic spaces is proper exactly when it is partially proper and quasi-compact, with no analyticity hypothesis ([`isProper_iff_isPartiallyProper_and_quasiCompact`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Proper.html#TauCeti.AdicSpace.isProper_iff_isPartiallyProper_and_quasiCompact)).
- **Base change of properness** — the base change of a proper morphism along an adic map from a locally stably sheafy space is proper, and the same holds for separated and partially proper maps ([`IsProper.of_isPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Proper.html#TauCeti.AdicSpace.IsProper.of_isPullback)).
- **Existence of fibre products in the adic case** (Huber's Proposition 3.7) — `X ×_S Y` exists when `X → S` is locally of weakly finite type, `Y → S` is adic and `Y` is locally stably sheafy ([`hasPullback_of_locallyOfWeaklyFiniteType_left`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/WeaklyFiniteType.html#TauCeti.AdicSpace.hasPullback_of_locallyOfWeaklyFiniteType_left)).
- **Huber's theorem on affinoid morphisms** — on complete Hausdorff sheafy Huber pairs, `Spa` is a fully faithful functor into adic spaces ([`spaFunctorCompleteSeparated.fullyFaithful`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Affinoid/Basic.html#TauCeti.AdicSpace.spaFunctorCompleteSeparated.fullyFaithful)).
- **Huber's Lemma 1.5.10** — over a Tate ring, the closure of a rank-one point is the intersection of the rational subsets containing it ([`sInter_spaRationalFamily_eq_closure_singleton`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/MaximalPointClosure.html#TauCeti.ValuationSpectrum.sInter_spaRationalFamily_eq_closure_singleton)).

### Notable definitions and infrastructure

- **The completed tensor product of Huber pairs** ([`Huber.Pair.completedTensor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TensorProduct/Pair.html#TauCeti.Huber.Pair.completedTensor)): every fibre product is built on it.
- **Universally topological classes** ([`universallyTopologically`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Universally/Topologically.html#TauCeti.AdicSpace.universallyTopologically)): one framework for universally closed and universally specializing morphisms and universal homeomorphisms. Composition, adic base change and descent along surjections are proved once for all of them.
- **Tilde-limits** ([`IsTildeLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/TildeLimit.html#TauCeti.AdicSpace.IsTildeLimit)): Huber's `X ∼ lim Xᵢ`, with the affinoid criterion.

### Roadmap coverage

R0.0, R0.1a, R0.1b, R0.1 and R0.3–R0.6 are done. The rest of R0 is partial or untouched:

- **R0.2** now identifies the completed Čech terms with Huber's tensor-product complex (∗). It lacks the Čech Artin–Rees step, exactness and the sheafiness theorem itself.
- **R0.7** has adic fibre products. Huber's (1.2.4) holds only for affinoids over a Tate ring; non-adic fibre products are missing.
- **R0.8** lacks closed subspaces from ideal sheaves.
- **R0.10** has all five classes. Separated morphisms are not yet characterised by a closed-embedding diagonal.
- **R0.11** has valuation rings, their centres, Lemma 1.3.12 and both halves of Lemma 1.3.4. It lacks the valuative criteria 1.3.7–1.3.9 and 1.3.13.
- **R0.12** has adic base change for separated, proper and partially proper maps, and descent of universal closedness and properness along surjections. Composition of separated and proper maps, the cancellation theorem and properness of closed embeddings are missing.
- **R0.13** has Huber's 1.4.3, 1.4.5(iii) and 1.4.8, but not 1.4.5(ii), 1.4.6–1.4.7 or 1.4.9.
- **R0.14** has finite fibres, finite implies quasi-finite, and composition. Base change, the 1.5.2 equivalences, 1.5.4 and 1.5.5 are missing.
- **R0.15** is done through Huber's 1.6.3, without stalks of differentials.
- **R0.16** has flat morphisms, Kedlaya–Liu-style étale and finite étale morphisms, and the ring-level finite comparison for unramifiedness. Flat base change and Huber's unramified, smooth and étale classes are missing.
- **R0.18** and **R0.19** are partial. R0.19.9 lacks the equivalence with the pro-category, and R0.19.10 lacks stability of quasiseparated maps and their diagonal criterion.
- **R0.20** has the affinoid criterion and the valuation-spectrum half of the completed-direct-limit criterion ([`spaCompletedDirectLimitHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/DirectLimit.html#TauCeti.ValuationSpectrum.spaCompletedDirectLimitHomeomorph)). It lacks the adic conclusion and base change (R0.20.2).
- **R0.21** lacks the completed isomorphism for `k(x)` and (v).
- **Not found:** R0.9, R0.17 and R0.22.

R1 has only the open-ideal lemma of R1.9.

## The frontier

- **Composition and cancellation (R0.12)**: composites of separated and proper maps, then the cancellation statement that `g ∘ h` proper and `g` separated give `h` proper.
- **Finite implies proper (R0.12, R0.13)**: properness of closed embeddings, and Huber's 1.4.5(ii). With Lemma 1.3.4 done, this needs only separatedness and universal specialization of finite maps.
- **Valuative criteria (R0.11)**: Huber's 1.3.7–1.3.9, then 1.3.13.
- **Tilde-limits (R0.20)**: complete the completed-direct-limit criterion with density of the stage rings and the sheafy adic conclusion, then base change along morphisms locally of weakly finite type.
- **Sheafiness, étale theory and analytification (R0.2, R0.16–R0.17, R0.21–R0.22, R1)**: R0.2 needs the Čech Artin–Rees step and exactness of the completed complex. Huber's étale classes need stalks of continuous differentials. Huber's scheme-adic fibre product has not started.
