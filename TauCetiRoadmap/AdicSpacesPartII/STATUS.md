<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartII","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R0","remaining":"R0.2 sheafiness, non-adic fibre products, valuative criteria, closure of proper maps, 1.4.5(ii), quasi-finite base change, Huber's étale classes, R0.9, R0.17, R0.20.2, R0.22","state":"partial"},{"id":"Layer R1","remaining":"all but the open-ideal lemma of R1.9: Huber's scheme-adic fibre product, the analytification functor, the rigid-adic comparison, analytic groups","state":"partial"}],"readme_sha":"5a0586d173cf8145bee3dcf1a440759d8b2fd6d11d1ac1a88db06091fe976944","roadmap":"AdicSpacesPartII","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: AdicSpacesPartII

This file documents the status of the AdicSpacesPartII roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer R0 has its ring-level inputs, completed tensor products, the finiteness classes, fibre products in Huber's adic case and the whole list of topological morphism classes, separated through partially proper. It now also has tilde-limits, flat morphisms and the qcqs vocabulary of algebraic topoi. Still missing are Huber's sheafiness theorem for a noetherian ring of definition, non-adic fibre products, the valuative criteria, closure properties of separated and proper maps, and Huber's unramified, smooth and étale classes. Layer R1 has one supporting lemma and none of analytification itself.

### Named results

- **Existence of fibre products in the adic case** (Huber's Proposition 3.7) — if `X → S` is locally of weakly finite type, `Y → S` is adic and `Y` is locally stably sheafy, then `X ×_S Y` exists ([`hasPullback_of_locallyOfWeaklyFiniteType_left`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/WeaklyFiniteType.html#TauCeti.AdicSpace.hasPullback_of_locallyOfWeaklyFiniteType_left)).
- **The key step of Huber's Lemma 1.3.4** — a quasi-compact universally specializing morphism is universally closed ([`UniversallySpecializing.universallyClosed`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Universally/Specializing.html#TauCeti.AdicSpace.UniversallySpecializing.universallyClosed)).
- **Huber's theorem on affinoid morphisms** — on complete Hausdorff sheafy Huber pairs, `Spa` is a fully faithful functor into adic spaces ([`spaFunctorCompleteSeparated.fullyFaithful`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Affinoid/Basic.html#TauCeti.AdicSpace.spaFunctorCompleteSeparated.fullyFaithful)).
- **Finite morphisms are quasi-finite** — so every fibre of a finite morphism is finite ([`IsFinite.quasiFinite`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Finite/QuasiFinite.html#TauCeti.AdicSpace.IsFinite.quasiFinite)).
- **Huber's Lemma 1.5.10** — over a Tate ring, the closure of a rank-one point is the intersection of the rational subsets containing it ([`sInter_spaRationalFamily_eq_closure_singleton`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/MaximalPointClosure.html#TauCeti.ValuationSpectrum.sInter_spaRationalFamily_eq_closure_singleton)).

### Notable definitions and infrastructure

- **The completed tensor product of Huber pairs** ([`Huber.Pair.completedTensor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TensorProduct/Pair.html#TauCeti.Huber.Pair.completedTensor)): every fibre product is built on it.
- **Universally topological classes** ([`universallyTopologically`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Universally/Topologically.html#TauCeti.AdicSpace.universallyTopologically)): one framework gives universally closed and universally specializing morphisms and universal homeomorphisms, with composition and adic base change proved once for all of them.
- **Tilde-limits** ([`IsTildeLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/TildeLimit.html#TauCeti.AdicSpace.IsTildeLimit)): Huber's `X ∼ lim Xᵢ`, with the affinoid criterion.

### Roadmap coverage

R0.0, R0.1a, R0.1b, R0.1 and R0.3–R0.6 are done. The rest of R0 is partial or untouched:

- **R0.2** lacks the Čech Artin–Rees step and the sheafiness theorem itself.
- **R0.7** has adic fibre products and surjectivity on points. Huber's (1.2.4) is done only in the affinoid case over a Tate ring, and the non-adic case is missing.
- **R0.8** lacks closed subspaces from ideal sheaves.
- **R0.10** has all five classes. Separated morphisms are not yet characterised by a closed-embedding diagonal.
- **R0.11** has valuation rings, their centres and Lemma 1.3.12, but not the valuative criteria 1.3.7–1.3.9, the converse half of 1.3.4, or 1.3.13.
- **R0.12** has composition and adic base change for the universal classes only.
- **R0.13** has Huber's 1.4.3, 1.4.5(iii) and 1.4.8, but not 1.4.5(ii), 1.4.6–1.4.7 or 1.4.9.
- **R0.14** has finite fibres, finite implies quasi-finite, and composition. Base change, the 1.5.2 equivalences, 1.5.4 and 1.5.5 are missing.
- **R0.15** is done through Huber's 1.6.3 but lacks stalks of differentials.
- **R0.16** has flat morphisms (composition, open immersions), Kedlaya–Liu-style étale and finite étale morphisms, and the ring-level finite comparison for unramifiedness. Flat base change and Huber's unramified, smooth and étale classes are missing.
- **R0.18** is partial, now with Lemma 1.5.10.
- **R0.19** is partial. R0.19.12 is done. R0.19.9 has the presentation of a spectral space as a limit of finite T₀ quotients ([`asProLimit`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Limits/FiniteQuotients.html#TauCeti.SpectralSpaceCat.asProLimit)), but not the equivalence with the pro-category. R0.19.10 has qcqs objects, quasicompact maps, algebraic topoi and the cover criterion for quasiseparatedness. It lacks stability of quasiseparated maps and their diagonal criterion.
- **R0.20** has the relation and the affinoid criterion. It lacks the completed-direct-limit criterion and base change (R0.20.2).
- **R0.21** has (i), (ii), the first isomorphism of (iv) and the field-level content of (iii), but not the completed isomorphism for `k(x)` or (v).
- **Not found:** R0.9, R0.17 and R0.22.

R1 has only the open-ideal lemma of R1.9.

## The frontier

- **Finite implies proper, and the rest of Lemma 1.3.4 (R0.11, R0.13)**: prove that partially proper plus quasi-compact implies proper. Huber's 1.4.5(ii) then needs only separatedness and universal specialization of finite maps.
- **Closure properties (R0.12, R0.14)**: composition and adic base change for separated and proper morphisms, properness of closed embeddings, and base change of quasi-finite maps.
- **Valuative criteria (R0.11)**: Huber's 1.3.7–1.3.9, then 1.3.13.
- **Tilde-limits (R0.20)**: the completed-direct-limit criterion, then base change along morphisms locally of weakly finite type. Fibre products already exist for that base change.
- **Sheafiness, étale theory and analytification (R0.2, R0.16–R0.17, R0.21–R0.22, R1)**: R0.2 needs the Čech Artin–Rees step. R0.21 needs `k(x)⁺/ϖⁿ ≅ k(x)⁺^∧/ϖⁿ`. Huber's étale classes need stalks of continuous differentials. Huber's scheme-adic fibre product has not started.
