<!--tauceti-status:v1 {"roadmap":"AdicSpaces","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"421a1540a785dd06a75fbd7c683993d6f096a9876aca846046cd66ac944b3eab","roadmap":"AdicSpaces","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: AdicSpaces

This file documents the status of the AdicSpaces roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer of the roadmap is done. The general theory runs from Huber rings through Tate acyclicity, sheafiness and gluing. The final application, the adic Fargues–Fontaine curve `𝒳 = 𝒴 / φ^ℤ`, is an adic space with no hypotheses left over. Current work strengthens existing milestones rather than adding new ones.

### Named results

- **The adic Fargues–Fontaine curve** — [`𝒪_𝒴` is a sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isSheaf_spaYPresheaf). The projection `𝒴 → 𝒳` is [an open immersion on every wandering Frobenius window](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/PreAdicSpace.html#TauCeti.FarguesFontaine.isOpenImmersion_ofRestrict_comp_quotientPreAdicHom), and each window's completed coordinate ring is [the interval ring `B^I`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Window/Localization.html#TauCeti.WittVector.completionLocRingEquivIntervalRing). The resulting adic space [does not depend on the pseudouniformiser](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Pseudouniformizer.html#TauCeti.FarguesFontaine.spaXAdicSpaceCongr).

- **Strong noetherianness of the interval rings** — this is Kedlaya's Theorem 4.10: for every closed interval of radii, [the interval ring `B^I` is strongly noetherian](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/IntervalRing/StronglyNoetherian.html#TauCeti.WittVector.isStronglyNoetherian_intervalRing), and so it is [stably sheafy](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/IntervalChart.html#TauCeti.WittVector.isStablySheafyRing_intervalRing).

- **Sheafiness of strongly noetherian Tate rings** — this is Wedhorn's Theorem 8.28(b): [every strongly noetherian Tate ring is sheafy](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/StronglyNoetherian.html#TauCeti.Huber.isSheafyRing_of_isStronglyNoetherian). The proof rests on Tate acyclicity in all Čech degrees for rational covers, via Wedhorn's Lemmas 8.33 and 8.34, including that [Laurent covers are acyclic](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/StructurePresheaf/LaurentCover/Cech.html#TauCeti.ValuationSpectrum.quasiIso_cechAugmentation_laurentFamily). The Buzzard–Verberkmoes theorem for stably uniform rings is also proved.

- **Affinoid algebras are topologically of finite type** — a complete ultrametric normed algebra over a nonarchimedean field is [topologically of finite type exactly when it is a quotient of a Tate algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/Affinoid/TopologicallyFiniteType.html#TauCeti.Huber.isTopologicallyFiniteType_algebraMap_iff_isAffinoidAlgebra). So [the adic spectrum of a classical affinoid algebra is an affinoid adic space](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/StronglyNoetherian.html#TauCeti.ValuationSpectrum.isAdic_presentationLimitPreAdicSpace_of_isAffinoidAlgebra).

- **The closed unit disc** — over an algebraically closed complete nonarchimedean field, [every point is one of Wedhorn's five types](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/Classification.html#TauCeti.ValuationSpectrum.exists_eq_classicalPoint_or_discPoint_or_discPointAbove_or_discPointBelow_or_nestedDiscPoint) (Example 7.57), and [the rational subsets are exactly the finite unions of holed discs](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/PolynomialDomain.html#TauCeti.ValuationSpectrum.mem_spaRationalFamily_iff_isHoledDiscUnion). Tate's acyclicity theorem holds for [its standard Laurent cover](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/LaurentCover.html#TauCeti.ValuationSpectrum.quasiIso_cechAugmentation_closedDisc_spaBasicOpen) over any complete nonarchimedean field.

### Notable definitions and infrastructure

- **Adic spaces** — this is [Wedhorn's Definition 8.22](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Adic.html#TauCeti.PreAdicSpace.isAdic). It comes with open and closed immersions, morphisms locally of finite type, and gluing of spaces and morphisms, and [gluing satisfies its universal property among pre-adic spaces](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Gluing.html#TauCeti.PreAdicSpace.isColimitOfIsColimitForgetToPresheafedSpace). These provide the open and closed adic subspaces of Layer 5.

- **A general Čech toolkit** — a Mayer–Vietoris criterion for [exactness of the Čech complex of a two-member cover](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/MayerVietoris.html#TauCeti.CategoryTheory.quasiIso_cechAugmentation_fin_two_iff), together with acyclicity of products and limits of acyclic presheaves. This reduces acyclicity of rational covers to Laurent covers and standard covers by units, the reductions Layer 4 needs.

- **Weighted restricted power series** — Wedhorn's standing hypothesis on the weights is an explicit predicate, [`IsWeightFamily`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/WeightedRestrictedSeries/Weight.html#TauCeti.Huber.IsWeightFamily), and the construction is functorial. Over a Tate ring the completed algebras are [strictly topologically of finite type](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TopologicallyFiniteType/Basic.html#TauCeti.Huber.isStrictlyTopologicallyFiniteType_algebraMap_completion_weightedRestrictedSubring). Rational localisation of a non-Tate Huber ring rests on this construction, which is what Layer 6 needs for `A_inf`.

### Roadmap coverage

All seven layers are done. Layers 0 through 5 give the general theory: boundedness and Tate algebras, valuation spectra, rational localisation, the structure presheaf, Tate acyclicity and gluing. Layer 6 builds the adic Fargues–Fontaine curve with no remaining hypotheses. The most recently recorded work, which landed earlier and was reported late, falls mainly in Layers 4 and 6. It covers the Čech-degree forms of Wedhorn's Lemmas 8.33 and 8.34, the pre-adic projection `𝒴 → 𝒳` and its window charts, and the compatibility of rational localisation with quotients. No layer's state changes.

## The frontier

- **Beyond this roadmap** — no milestone of this roadmap remains open. The README puts non-affinoidness of `𝒳`, vector bundles on the curve, perfectoid spaces, étale theory, completed tensor products and fibre products outside its scope. Further work on the curve belongs to a successor roadmap, which would start from the stably sheafy interval rings and the window charts of `𝒳`.
