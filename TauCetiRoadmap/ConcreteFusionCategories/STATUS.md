<!--tauceti-status:v1 {"roadmap":"ConcreteFusionCategories","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"converse classification of equivalences of Vec_G^ω, FPdim(Vec_G^ω)=|G|, and all of §0.2 (tensor functors along homomorphisms, fibre functor iff [ω]=1)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b1f17d14035f3b8b21ceea5e150afa9217f0ee976f708c51cc80cb0c774e99f3","roadmap":"ConcreteFusionCategories","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: ConcreteFusionCategories

This file documents the status of the ConcreteFusionCategories roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. The pointed categories Vec_G^ω exist as rigid monoidal categories, and they now have gauge equivalences, coboundary detection and transport along group isomorphisms. Layer 0 is still partial: the converse classification, the Frobenius–Perron count and all of §0.2 are missing. Nothing has landed for subgroup algebras, braided pointed categories, Tambara–Yamagami categories or group-theoretical categories.

### Named results

- **Transport along group isomorphisms** — an isomorphism f : G ≃ G′, together with a normalized 2-cochain trivializing the difference between ω and f*ω′, gives a monoidal equivalence Vec^{ω′}_{G′} ≃ Vec^ω_G whose tensorator is multiplication by the cochain on each homogeneous summand ([`equivalenceOfMulEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/Equivalence.html#TauCeti.VecTwisted.equivalenceOfMulEquiv)).
- **Gauge equivalence detects coboundaries** — two normalized 3-cocycles admit a gauge tensorator between their twisted categories exactly when their quotient is a 3-coboundary ([`nonempty_gauge_iff_isMulCoboundary₃`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/Equivalence.html#TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃)). This is the identity-map case of the classification, for functors that are the identity on objects.
- **Monoidal automorphisms of the identity are characters** — the group of monoidal natural automorphisms of the identity functor of Vec^ω_G is isomorphic to the group of characters G → R^× ([`monoidalAutCharacterEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/MonoidalAut.html#TauCeti.VecTwisted.monoidalAutCharacterEquiv)). As a result, relative to a fixed pivotal structure, the pivotal structures are parametrized by characters ([`pivotalCategoryCharacterEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/MonoidalAut.html#TauCeti.VecTwisted.pivotalCategoryCharacterEquiv)).

### Notable definitions and infrastructure

- **Vec_G^ω over a commutative ring** — [`VecTwisted`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted.html#TauCeti.VecTwisted) consists of finitely supported G-graded modules with finite projective components and an ω-twisted associator. It is [rigid](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted.html#TauCeti.VecTwisted.rigidCategory), with duals in inverse degrees. This is the carrier the roadmap consumes, and it is more general than the algebraically closed field the README assumes.
- **Twisted graded objects in any monoidal category** — [`TwistedGradedObject`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/Basic.html#TauCeti.TwistedGradedObject), together with [regrading along additive isomorphisms](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/Comap.html#TauCeti.TwistedGradedObject.comapEquivalence), means that change-of-grading and change-of-cocycle arguments are proved once and then restricted to Vec_G^ω.
- **Monoidal natural isomorphisms between gauges** — a 1-cochain relating two gauge tensorators gives a monoidal natural isomorphism between the gauge functors ([`gaugeNatIso_isMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/Gauge.html#TauCeti.VecTwisted.gaugeNatIso_isMonoidal)). This is the "modulo 1-cochains" half of the cochain classification.

### Roadmap coverage

**Layer 0 is partial.**
- **Done in §0.1:** the carrier, its duals, gauge equivalences, monoidal natural isomorphisms between gauges, and transport along group isomorphisms.
- **Missing from §0.1:** the converse classification for a general isomorphism, and FPdim(Vec_G^ω) = |G|. The tree index has no statement linking `frobeniusPerronDim` to Vec_G^ω.
- **§0.2 has not begun.** The only piece present is the pullback of twisting cocycles along additive homomorphisms ([`TwistingCocycle.comap`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/Comap.html#TauCeti.GradedObject.TwistingCocycle.comap)).

**Layers 1–4 are untouched.** Searches of the tree index for subgroup algebras A(H,ψ), module categories over Vec_G^ω, abelian 3-cocycles, pre-metric groups, Tambara–Yamagami categories and group-theoretical categories found nothing.

## The frontier

- **Converse of the transport theorem** — prove that every monoidal equivalence Vec^{ω′}_{G′} ≃ Vec^ω_G is isomorphic to one of the form above. This needs the δ_g to be identified as the invertible (or simple) objects of Vec^ω_G. The tree records only that δ_g has scalar endomorphisms, and the README points to PivotalSpherical §9.1 for that identification.
- **FPdim(Vec_G^ω) = |G|** — this requires presenting Vec^ω_G over a field as a fusion category to which `TauCeti.frobeniusPerronDim` applies.
- **Tensor and fibre functors of pointed categories (§0.2)** — classify tensor functors along a homomorphism G → G′ by 2-cochains modulo 1-cochains, and prove that a fibre functor exists exactly when [ω] = 1 in H³(G, k^×). The cocycle pullback is in place; the README names CohomologyOfGroups §6.1 and NonsymmetricTannakaReconstruction as suppliers.
- **The subgroup algebras A(H,ψ) (§1.1)** — these open Layers 1 and 4. They require algebra objects in Vec^ω_G built from the twisted associator. Monoid objects in ordinary graded objects can already be assembled from homogeneous data, but the tree index has nothing comparable for the twisted associator.
- **The Tambara–Yamagami construction (§3.1)** — this depends only on finite semisimple presentation APIs and character orthogonality, not on Layers 1–2, so it could start in parallel.
