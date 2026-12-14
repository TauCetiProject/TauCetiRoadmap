<!--tauceti-status:v1 {"roadmap":"AdicSpaces","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"421a1540a785dd06a75fbd7c683993d6f096a9876aca846046cd66ac944b3eab","roadmap":"AdicSpaces","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: AdicSpaces

This file documents the status of the AdicSpaces roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer of the roadmap is done. The general theory runs from Huber rings through Tate acyclicity, sheafiness and gluing. The final application, the adic Fargues–Fontaine curve `𝒳 = 𝒴 / φ^ℤ`, is an adic space and is the quotient of `𝒴` by Frobenius in the category of adic spaces. Recent work strengthens existing milestones rather than adding new ones.

### Named results

- **The adic Fargues–Fontaine curve** — [`𝒪_𝒴` is a sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isSheaf_spaYPresheaf), so [`𝒳` is an adic space](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isAdic_spaXPreAdicSpace) and [the coequalizer of the identity and Frobenius on `𝒴`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isColimitQuotientAdicCofork). Each window's completed coordinate ring is [the interval ring `B^I`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Window/Localization.html#TauCeti.WittVector.completionLocRingEquivIntervalRing), and the curve [does not depend on the pseudouniformiser](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Pseudouniformizer.html#TauCeti.FarguesFontaine.spaXAdicSpaceCongr).

- **Strong noetherianness of the interval rings** — this is Kedlaya's Theorem 4.10: for every closed interval of radii, [the interval ring `B^I` is strongly noetherian](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/IntervalRing/StronglyNoetherian.html#TauCeti.WittVector.isStronglyNoetherian_intervalRing), and so it is [stably sheafy](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/IntervalChart.html#TauCeti.WittVector.isStablySheafyRing_intervalRing). Behind it are Kedlaya's [Hilbert basis theorem for the radius rings `A^r`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/RadiusRing.html#TauCeti.WittVector.RadiusRing.isNoetherianRing_isRestricted_subring) and the presentation of `B^I` in his Lemma 4.9.

- **Sheafiness of strongly noetherian Tate rings** — this is Wedhorn's Theorem 8.28(b): [every strongly noetherian Tate ring is sheafy](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/StronglyNoetherian.html#TauCeti.Huber.isSheafyRing_of_isStronglyNoetherian). The proof goes through Tate acyclicity in all Čech degrees, including that [Laurent covers are acyclic](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/LaurentCover/Cech.html#TauCeti.ValuationSpectrum.quasiIso_cechAugmentation_laurentFamily). The Buzzard–Verberkmoes theorem is also proved: [stably uniform rings are sheafy](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/Rational/StableUniform.html#TauCeti.Huber.isSheafyRing_of_isStablyUniform).

- **Affinoid algebras are topologically of finite type** — a complete ultrametric normed algebra over a nonarchimedean field is [topologically of finite type exactly when it is a quotient of a Tate algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/Affinoid/TopologicallyFiniteType.html#TauCeti.Huber.isTopologicallyFiniteType_algebraMap_iff_isAffinoidAlgebra). Consequently [the adic spectrum of a classical affinoid algebra is an affinoid adic space](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/StronglyNoetherian.html#TauCeti.ValuationSpectrum.isAdic_presentationLimitPreAdicSpace_of_isAffinoidAlgebra).

- **The closed unit disc** — over an algebraically closed complete nonarchimedean field, [every point is one of Wedhorn's five types](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/Classification.html#TauCeti.ValuationSpectrum.exists_eq_classicalPoint_or_discPoint_or_discPointAbove_or_discPointBelow_or_nestedDiscPoint) (Example 7.57), and [the rational subsets are exactly the finite unions of holed discs](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/PolynomialDomain.html#TauCeti.ValuationSpectrum.mem_spaRationalFamily_iff_isHoledDiscUnion). Tate's acyclicity theorem holds for [its standard Laurent cover](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/LaurentCover.html#TauCeti.ValuationSpectrum.quasiIso_cechAugmentation_closedDisc_spaBasicOpen) over any complete nonarchimedean field.

### Notable definitions and infrastructure

- **Adic spaces** — this is [Wedhorn's Definition 8.22](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Adic.html#TauCeti.PreAdicSpace.isAdic). It comes with open and closed immersions, morphisms locally of finite type, and gluing, and [gluing has its universal property among pre-adic spaces](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Gluing.html#TauCeti.PreAdicSpace.isColimitOfIsColimitForgetToPresheafedSpace). Together these give the open and closed adic subspaces of Layer 5.

- **A general Čech toolkit** — a Mayer–Vietoris criterion for [exactness of the Čech complex of a two-member cover](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/MayerVietoris.html#TauCeti.CategoryTheory.quasiIso_cechAugmentation_fin_two_iff), with acyclicity of products, limits and kernels of short exact sequences. It reduces acyclicity of rational covers to Laurent covers and standard covers by units, the reductions Layer 4 needs.

- **Weighted restricted power series** — Wedhorn's standing hypothesis on the weights is an explicit predicate, [`IsWeightFamily`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/WeightedRestrictedSeries/Weight.html#TauCeti.Huber.IsWeightFamily), and the construction is functorial. Rational localisation of a non-Tate Huber ring rests on it, which is what Layer 6 needs for `A_inf`.

### Roadmap coverage

All seven layers are done. Layers 0 through 5 give the general theory: boundedness and Tate algebras, valuation spectra, rational localisation and the structure presheaf, Tate acyclicity, and adic spaces with gluing. Layer 6 builds the adic Fargues–Fontaine curve with no remaining hypotheses. The most recent recorded work landed earlier and was reported late. It falls mainly in Layer 6, where `𝒳` became an object of the category of adic spaces and Kedlaya's interval-ring algebra was filled in, and in Layer 2's description of the points of the closed disc. No layer's state changes.

## The frontier

- **Beyond this roadmap** — no milestone of this roadmap remains open. The README puts non-affinoidness of `𝒳`, vector bundles on the curve, perfectoid spaces, étale theory, completed tensor products and fibre products outside its scope. Further work on the curve belongs to a successor roadmap. It would start from the stably sheafy interval rings and the window charts of `𝒳`.
