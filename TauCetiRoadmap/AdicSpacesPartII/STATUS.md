<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartII","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R0","remaining":"sheafiness for noetherian type (R0.2), non-adic fibre products, closed subspaces, properness and valuative criteria, most of R0.14, Huber's étale theory, R0.20, R0.22","state":"partial"},{"id":"Layer R1","remaining":"all but the open-ideal lemma of R1.9: Huber's scheme-adic fibre product, the analytification functor, the rigid-adic comparison, analytic groups","state":"partial"}],"readme_sha":"5a0586d173cf8145bee3dcf1a440759d8b2fd6d11d1ac1a88db06091fe976944","roadmap":"AdicSpacesPartII","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: AdicSpacesPartII

This file documents the status of the AdicSpacesPartII roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer R0 has its ring-level inputs, completed tensor products, the finiteness classes of morphisms, fibre products in Huber's adic case, separated, finite and quasi-finite morphisms, and now universally closed morphisms and integral stalks. Still missing are Huber's sheafiness theorem for a noetherian ring of definition, non-adic fibre products, properness and the valuative criteria, and Huber's unramified, smooth and étale classes. Layer R1 has one supporting lemma and nothing of analytification itself.

### Named results

- **Existence of fibre products in the adic case** (Huber's Proposition 3.7, Wedhorn's Theorem 8.56): if `X → S` is locally of weakly finite type, `Y → S` is adic and `Y` is locally stably sheafy, then `X ×_S Y` exists ([`hasPullback_of_locallyOfWeaklyFiniteType_left`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Pullback/WeaklyFiniteType.html#TauCeti.AdicSpace.hasPullback_of_locallyOfWeaklyFiniteType_left)).
- **Huber's theorem on affinoid morphisms**: on complete Hausdorff sheafy Huber pairs, `Spa` is a fully faithful functor into adic spaces ([`spaFunctorCompleteSeparated.fullyFaithful`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Affinoid/Basic.html#TauCeti.AdicSpace.spaFunctorCompleteSeparated.fullyFaithful)).
- **Huber's Proposition 1.6.3 for continuous differentials**: the first fundamental exact sequence, the conormal sequence for quotient maps, and compatibility with completed base change, all over rings of noetherian type ([`exact_mapBaseChange_mapTower`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Kaehler/ExactSequences.html#TauCeti.Huber.ContinuousKaehlerDifferential.exact_mapBaseChange_mapTower)).
- **Finite fibres of quasi-finite morphisms** (Huber's Lemma 1.5.2, (a) implies (b)): every fibre of a quasi-finite morphism of adic spaces is finite ([`QuasiFinite.finite_preimage_singleton`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/QuasiFinite.html#TauCeti.AdicSpace.QuasiFinite.finite_preimage_singleton)).
- **Integral stalks are the sub-unit germs**: on a locally affinoid pre-adic space, `𝒪⁺_{X,x} = {f : v_x(f) ≤ 1}`, so that `𝒪⁺_{X,x}/𝔪_x ≅ k(x)⁺` and `𝒪⁺_{X,x}/ϖⁿ ≅ k(x)⁺/ϖⁿ` for `ϖ ∈ 𝒪⁺_{X,x}` a unit of `𝒪_{X,x}` ([`plusStalk_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Plus/Stalk.html#TauCeti.PreAdicSpace.plusStalk_eq), [`plusStalkQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Plus/Stalk.html#TauCeti.PreAdicSpace.plusStalkQuotientEquiv)).

### Notable definitions and infrastructure

- **The completed tensor product of Huber pairs** ([`Huber.Pair.completedTensor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TensorProduct/Pair.html#TauCeti.Huber.Pair.completedTensor)): every fibre product is built on it, and it commutes with rational localisation on adic spectra.
- **Locally stably sheafy adic spaces** ([`IsLocallyStablySheafy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/LocallyStablySheafy.html#TauCeti.AdicSpace.IsLocallyStablySheafy)) are the hypothesis under which fibre products exist and separatedness and universal closedness make sense.
- **Universally closed morphisms** ([`UniversallyClosed`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Morphisms/UniversallyClosed.html#TauCeti.AdicSpace.UniversallyClosed)) are defined, with closedness, composition and stability under adic base change. With separatedness, they give two of the three clauses of properness.

### Roadmap coverage

R0.0, R0.1a, R0.1b, R0.1 and R0.3–R0.6 are done. R0.2 is partial: it lacks the Čech Artin–Rees step and the theorem itself. R0.7 has existence and base change in the adic case, but not the non-adic case. R0.8 has closed and locally closed immersions and the locally closed diagonal, but not closed subspaces from ideal sheaves. R0.10 now has separated and universally closed morphisms, but not proper or partially proper ones. R0.11 has valuation rings and centres but no valuative criteria. R0.12 is newly partial, holding only adic base change for universal closedness. R0.13 has finite morphisms and Huber's Lemma 1.4.3, but not 1.4.5–1.4.9. R0.14 has the definitions, finiteness of fibres and the degenerate cases, but not composition, base change or the rest of Huber's 1.5.2–1.5.6. R0.15 is done through Huber's 1.6.3 but lacks stalks of differentials. R0.16 has the lifting predicates for Huber pairs and Kedlaya–Liu-style étale morphisms, but not Huber's chart-level classes. R0.18 and R0.19 are partial; R0.19.12, the universe enlargement for pro-objects, is now done ([`Pro.uliftIndex`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Equivalence.html#TauCeti.Pro.uliftIndex)). R0.21 is newly partial: items (i), (ii) and the first isomorphism of (iv) are in place, but the completed valuation ring `k(x)⁺^∧` and the naturality of (v) are not. Nothing was found for R0.9, R0.17, R0.20 or R0.22. R1 has only the open-ideal lemma of R1.9.

## The frontier

- **Properness (R0.8, R0.10–R0.12)**: define proper morphisms from the separated and universally closed classes now in place. Then come universal closedness of closed immersions, the comparison with universally specializing maps, partial properness and the valuative criteria. Closed subspaces from ideal sheaves are still missing.
- **Huber's sheafiness theorem, noetherian ring of definition (R0.2)**: prove that deep Čech cocycles on the blow-up are coboundaries from a fixed level, then strict exactness of the completed complex, sheafiness and stable sheafiness.
- **Integral stalks modulo ϖⁿ (R0.21) and residue fields along finite maps (R0.22)**: compare `k(x)⁺/ϖⁿ` with the completed `k(x)⁺^∧/ϖⁿ` and prove naturality. R0.22 also needs the quasi-finite fibre criteria of R0.14.
- **The rest of quasi-finiteness (R0.14)**: composition and base change of locally quasi-finite morphisms, finite implies quasi-finite, and the analytic fibre criteria of Huber's 1.5.2.
- **Non-adic fibre products, étale theory and analytification (R0.7, R0.16–R0.17, R1)**: `X ×_S Y` along non-adic maps as an ascending union of affinoids; Huber's unramified, smooth and étale classes, which need stalks of continuous differentials; and Huber's fibre product of a scheme with an adic space, which has not started.
