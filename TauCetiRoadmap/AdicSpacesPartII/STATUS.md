<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartII","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R0","remaining":"R0.2 sheafiness, non-adic fibre products, valuative criteria and rest of 1.3.4, closure of proper maps, 1.4.5(ii)–1.4.9, rest of R0.14, Huber's étale classes, R0.9, R0.20, R0.22","state":"partial"},{"id":"Layer R1","remaining":"all but the open-ideal lemma of R1.9: Huber's scheme-adic fibre product, the analytification functor, the rigid-adic comparison, analytic groups","state":"partial"}],"readme_sha":"5a0586d173cf8145bee3dcf1a440759d8b2fd6d11d1ac1a88db06091fe976944","roadmap":"AdicSpacesPartII","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: AdicSpacesPartII

This file documents the status of the AdicSpacesPartII roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer R0 has its ring-level inputs, completed tensor products, the finiteness classes and fibre products in Huber's adic case. It now also has the whole list of topological morphism classes: separated, universally closed, universally specializing, proper and partially proper. Finite morphisms are known to be quasi-compact and quasi-finite. Still missing are Huber's sheafiness theorem for a noetherian ring of definition, non-adic fibre products, the valuative criteria, the remaining closure properties of proper morphisms, and Huber's unramified, smooth and étale classes. Layer R1 has one supporting lemma and none of analytification itself.

### Named results

- **Existence of fibre products in the adic case** (Huber's Proposition 3.7, Wedhorn's Theorem 8.56): if `X → S` is locally of weakly finite type, `Y → S` is adic and `Y` is locally stably sheafy, then `X ×_S Y` exists ([`hasPullback_of_locallyOfWeaklyFiniteType_left`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/WeaklyFiniteType.html#TauCeti.AdicSpace.hasPullback_of_locallyOfWeaklyFiniteType_left)). Its points surject onto compatible pairs of points, which is Huber's Lemma 3.9(i) ([`exists_pullback_point`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/WeaklyFiniteType.html#TauCeti.AdicSpace.exists_pullback_point)).
- **The key step of Huber's Lemma 1.3.4**: a quasi-compact universally specializing morphism is universally closed. The proof uses the fact that quasi-compactness survives base change ([`UniversallySpecializing.universallyClosed`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Universally/Specializing.html#TauCeti.AdicSpace.UniversallySpecializing.universallyClosed)).
- **Huber's theorem on affinoid morphisms**: on complete Hausdorff sheafy Huber pairs, `Spa` is a fully faithful functor into adic spaces ([`spaFunctorCompleteSeparated.fullyFaithful`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Affinoid/Basic.html#TauCeti.AdicSpace.spaFunctorCompleteSeparated.fullyFaithful)).
- **Finite morphisms are quasi-finite**: together with Huber's Lemma 1.5.2 (a)⇒(b), this means every fibre of a finite morphism is finite ([`IsFinite.quasiFinite`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Finite/QuasiFinite.html#TauCeti.AdicSpace.IsFinite.quasiFinite), [`QuasiFinite.finite_preimage_singleton`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/QuasiFinite.html#TauCeti.AdicSpace.QuasiFinite.finite_preimage_singleton)).
- **The space of valuation rings is spectral** (Huber's Lemma 1.3.12), for a qcqs locally affinoid pre-adic space ([`ValuationRing.spectralSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/ValuationRing/Spectral.html#TauCeti.PreAdicSpace.ValuationRing.spectralSpace)).

### Notable definitions and infrastructure

- **The completed tensor product of Huber pairs** ([`Huber.Pair.completedTensor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TensorProduct/Pair.html#TauCeti.Huber.Pair.completedTensor)): every fibre product is built on it.
- **Universally topological classes** ([`universallyTopologically`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Universally/Topologically.html#TauCeti.AdicSpace.universallyTopologically)): this single framework yields universally closed and universally specializing morphisms and universal homeomorphisms, with composition and adic base change proved once for all of them.
- **Proper and partially proper morphisms** ([`IsProper`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Proper.html#TauCeti.AdicSpace.IsProper), [`IsPartiallyProper`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/Proper.html#TauCeti.AdicSpace.IsPartiallyProper)) are defined as infima of morphism properties. Proper maps are closed, and proper maps are partially proper.

### Roadmap coverage

R0.0, R0.1a, R0.1b, R0.1 and R0.3–R0.6 are done. The rest of R0 is partial or untouched:

- **R0.2** lacks the Čech Artin–Rees step and the sheafiness theorem itself.
- **R0.7** has adic fibre products and surjectivity on points. Huber's (1.2.4) is done only in the affinoid case over a Tate ring, and the non-adic case is missing.
- **R0.8** has closed and locally closed immersions and the locally closed diagonal, but not closed subspaces from ideal sheaves.
- **R0.10** has all five classes defined. Separated morphisms are not yet characterised by a closed-embedding diagonal.
- **R0.11** has valuation rings, their centres and Lemma 1.3.12, but not the valuative criteria 1.3.7–1.3.9, the converse half of 1.3.4, or 1.3.13.
- **R0.12** has composition and adic base change for the universal classes. Composition and base change for separated and proper maps, and properness of closed embeddings, are still missing.
- **R0.13** has finite morphisms, Huber's 1.4.3, 1.4.5(iii) and 1.4.8, but not 1.4.5(ii), 1.4.6–1.4.7 or 1.4.9.
- **R0.14** has the definitions, finite fibres and finite implies quasi-finite. Composition, base change and Huber's 1.5.2 equivalences, 1.5.4 and 1.5.5 are missing.
- **R0.15** is done through Huber's 1.6.3 but lacks stalks of differentials.
- **R0.16** has Kedlaya–Liu-style étale and finite étale morphisms, with base change of the latter, but not Huber's chart-level classes.
- **R0.18 and R0.19** are partial; R0.19.12 is done.
- **R0.21** has (i), (ii), the first isomorphism of (iv) and the field-level content of (iii). It lacks the completed isomorphism for `k(x)` and (v).
- **Not found:** R0.9, R0.17, R0.20 and R0.22.

R1 has only the open-ideal lemma of R1.9.

## The frontier

- **The rest of Huber's Lemma 1.3.4 and "finite implies proper" (R0.11, R0.13)**: prove that partially proper plus quasi-compact implies proper. Finite morphisms are already quasi-compact, so Huber's 1.4.5(ii) needs only separatedness and universal specialization.
- **Closure properties (R0.12)**: composition, cancellation and adic base change for separated and proper morphisms, and properness of closed embeddings.
- **Valuative criteria (R0.11)**: Huber's 1.3.7–1.3.9, then 1.3.13.
- **Finiteness and quasi-finiteness (R0.13–R0.14)**: Huber's 1.4.6–1.4.7, for which 1.4.8 is the input, and 1.4.9. Then composition and base change of quasi-finite maps, and 1.5.2–1.5.5.
- **Sheafiness, non-adic products, étale theory and analytification (R0.2, R0.7, R0.16–R0.17, R0.21–R0.22, R1)**:
  - R0.2 needs the Čech Artin–Rees step.
  - R0.21 needs `k(x)⁺/ϖⁿ ≅ k(x)⁺^∧/ϖⁿ`.
  - Huber's étale classes need stalks of continuous differentials.
  - Huber's scheme-adic fibre product has not started.
