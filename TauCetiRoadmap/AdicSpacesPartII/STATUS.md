<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R0","remaining":"sheafiness for noetherian type (R0.2), non-adic fibre products, closed subspaces, properness and valuative criteria, most of R0.14, Huber's étale theory, R0.20–R0.22","state":"partial"},{"id":"Layer R1","remaining":"all but the open-ideal lemma of R1.9: Huber's scheme-adic fibre product, the analytification functor, the rigid-adic comparison, analytic groups","state":"partial"}],"readme_sha":"d53507455ce4b33b6806815a105cb605bc60421add3905b89943a8f4fba32841","roadmap":"AdicSpacesPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: AdicSpacesPartII

This file documents the status of the AdicSpacesPartII roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer R0 has its ring-level inputs, completed tensor products, the finiteness classes of morphisms, fibre products in Huber's adic case, separated morphisms, finite morphisms and now the definitions of quasi-finite morphisms. Still missing are Huber's sheafiness theorem for a noetherian ring of definition, non-adic fibre products, properness and the valuative criteria, and Huber's unramified, smooth and étale classes. Layer R1 has one supporting lemma and nothing of analytification itself.

### Named results

- **Existence of fibre products in the adic case** (Huber's Proposition 3.7, Wedhorn's Theorem 8.56): if `X → S` is locally of weakly finite type, `Y → S` is adic and `Y` is locally stably sheafy, then `X ×_S Y` exists, and adicness and the finite-type classes pass to the projections ([`hasPullback_of_locallyOfWeaklyFiniteType_left`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/WeaklyFiniteType.html#TauCeti.AdicSpace.hasPullback_of_locallyOfWeaklyFiniteType_left)).
- **Huber's Proposition 1.6.3 for continuous differentials**: the first fundamental exact sequence, the conormal sequence for quotient maps, and compatibility with completed base change, all over rings of noetherian type ([`exact_mapBaseChange_mapTower`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Kaehler/ExactSequences.html#TauCeti.Huber.ContinuousKaehlerDifferential.exact_mapBaseChange_mapTower)).
- **Finite presentation equals finite type over analytic noetherian bases**: over an analytic, locally noetherian target, a morphism is locally of finite presentation exactly when it is locally of finite type ([`locallyOfFinitePresentation_iff_locallyOfFiniteType_of_isAnalytic`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/FinitePresentation/Comparison.html#TauCeti.AdicSpace.IsLocallyNoetherian.locallyOfFinitePresentation_iff_locallyOfFiniteType_of_isAnalytic)).
- **Huber's theorem on affinoid morphisms**: on complete Hausdorff sheafy Huber pairs, `Spa` is a fully faithful functor into adic spaces ([`spaFunctorCompleteSeparated.fullyFaithful`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Affinoid/Basic.html#TauCeti.AdicSpace.spaFunctorCompleteSeparated.fullyFaithful)).
- **Finite fibres of quasi-finite morphisms** (Huber's Lemma 1.5.2, (a) implies (b)): every fibre of a quasi-finite morphism of adic spaces is finite, with no analyticity hypothesis, because a discrete pro-constructible subset of a spectral space is finite ([`QuasiFinite.finite_preimage_singleton`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/QuasiFinite.html#TauCeti.AdicSpace.QuasiFinite.finite_preimage_singleton)).

### Notable definitions and infrastructure

- **The completed tensor product of Huber pairs** ([`Huber.Pair.completedTensor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TensorProduct/Pair.html#TauCeti.Huber.Pair.completedTensor)): every fibre product is built on it, and it commutes with rational localisation on adic spectra.
- **Locally stably sheafy adic spaces** ([`IsLocallyStablySheafy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/LocallyStablySheafy.html#TauCeti.AdicSpace.IsLocallyStablySheafy)) are the hypothesis under which fibre products exist and separatedness makes sense. They include locally noetherian analytic spaces.
- **Locally quasi-finite morphisms** ([`LocallyQuasiFinite`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/QuasiFinite.html#TauCeti.AdicSpace.LocallyQuasiFinite)), with discrete fibres in the subspace topology of the source, open the way to Huber's fibre and stalk criteria and to "quasi-finite and proper is finite".

### Roadmap coverage

R0.0, R0.1a, R0.1b, R0.1, R0.3, R0.4, R0.5 and R0.6 are done. R0.2 is partial. It has Lemma 2.3, the blow-up and its cohomology annihilator, the filtered Čech complex and sheafiness of discrete pairs, and now graded and pro-zero lemmas of Artin–Rees type. It still lacks the Čech Artin–Rees step, Case I of the sheafiness theorem and stable sheafiness for noetherian type. R0.7 has existence and base-change stability in the adic case, but not the non-adic case. R0.8 has closed and locally closed immersions and the locally closed diagonal, but not closed subspaces from ideal sheaves. R0.10 has only separated morphisms, and R0.11 only valuation rings and centres. R0.13 has finite morphisms and Huber's Lemma 1.4.3, but not 1.4.5–1.4.9. R0.14 is newly partial: it has the definitions, finiteness of fibres and the degenerate cases, but not composition, base change, the remaining fibre criteria or Huber's 1.5.4–1.5.6. R0.15 is done through Huber's 1.6.3, but stalks of differentials are missing. R0.16 has the lifting predicates for Huber pairs. The tree also has Kedlaya–Liu-style étale and finite étale morphisms of analytic spaces, but not Huber's `Unramified`, `Smooth` and `Etale` classes. R0.18 and R0.19 are partial. Nothing was found for R0.9, R0.12, R0.17, R0.20, R0.21 or R0.22. R1 has only the open-ideal lemma of R1.9.

## The frontier

- **Huber's sheafiness theorem, noetherian ring of definition (R0.2)**: prove that deep Čech cocycles on the blow-up are coboundaries from a fixed level, then strict exactness of the completed complex, sheafiness and stable sheafiness for noetherian type.
- **The rest of quasi-finiteness (R0.14)**: composition and base change of locally quasi-finite morphisms, finite implies quasi-finite, and the analytic fibre criteria of Huber's 1.5.2. The stalk criterion and "quasi-finite and proper is finite" wait on stalks and on properness.
- **Fibre products along non-adic maps (R0.7)**: build `X ×_S Y` as an ascending union of affinoids when `Y → S` is not adic, and prove surjectivity on compatible pairs of points.
- **Properness (R0.8, R0.10–R0.12)**: closed subspaces from ideal sheaves, then universally closed, proper and partially proper morphisms and the valuative criteria.
- **Unramified, smooth and étale morphisms, and analytification (R0.16–R0.17, R1)**: Huber's chart-level classes need the lifting predicates already in place plus stalks of continuous differentials. Huber's fibre product of a scheme with an adic space, and the analytification functor, have not started.
