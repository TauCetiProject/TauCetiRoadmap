<!--tauceti-status:v1 {"roadmap":"LocalFieldsRamificationPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"existence of maximal P-extensions in the algebraic closure and maximal separable P-extensions in the separable closure (Zorn, §0.4)","state":"partial"},{"id":"Layer 1","remaining":"henselization of valuation rings and valued fields (§§1.2–1.3), tensor decomposition (§1.4), finite presentation over domains (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"maximal extensions and complements, splitting equivalences, Kuhlmann–Pank–Roquette (§§3.2–3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"ce8fe42622199535660b30a579aabf7bd9cd209669a245e128b686d9937b0d9c","roadmap":"LocalFieldsRamificationPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: LocalFieldsRamificationPartII

This file documents the status of the LocalFieldsRamificationPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's field theory is in place except one step: proving that maximal `P`-extensions exist. Layers 1 and 3 each have their opening section: normalization and prolongations (§1.1) and sections through pro-`p` kernels (§3.1). Nothing has begun on the henselization, the ramification tower, or anything that depends on them, including the Kuhlmann–Pank–Roquette splitting and Temkin's tameness theorem.

### Named results

- **Sections through pro-`p` kernels** — a continuous surjection of profinite groups with pro-`p` kernel onto a group `G` with `cd_p G ≤ 1` has a continuous homomorphic section (Serre, *Galois Cohomology* I §3.4). It is proved without assuming finite generation, and a relative form for closed subgroups is included ([`exists_continuous_section_of_isProP_ker`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/EmbeddingProblem/Section.html#TauCeti.exists_continuous_section_of_isProP_ker)).
- **Prolongations are the maximal ideals of the normalization** — for an algebraic extension `L/K`, the prolongations of a valuation subring of `K` correspond bijectively to the maximal ideals of its integral closure `B` in `L`, via `𝔪 ↦ B_𝔪`. So there are at most `[L : K]` of them when `L/K` is finite ([`extensionEquivMaximalSpectrum`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Integral/Prufer.html#ValuationSubring.extensionEquivMaximalSpectrum)).
- **The normalization is a Prüfer domain** — an integrally closed domain that is an algebra over a valuation ring, with fraction field algebraic over the base, becomes a valuation ring after localizing at any prime, even though it need not be local itself ([`preValuationRing_atPrime`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Integral/Prufer.html#ValuationSubring.preValuationRing_atPrime)).
- **Kaplansky's criterion** — an integrally closed local domain is a valuation ring if every element of its fraction field is a root of a polynomial over it with a unit coefficient ([`ValuationRing.of_forall_exists_isUnit_coeff_aeval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/Criterion.html#ValuationRing.of_forall_exists_isUnit_coeff_aeval_eq_zero)).
- **Separable `P`-closedness through the perfect closure** — a field is separably `P`-closed exactly when its perfect closure is `P`-closed. This is how the imperfect case of the separable export will be reached ([`isSeparablyPClosed_iff_isPClosed_perfectClosure`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Closed.html#TauCeti.isSeparablyPClosed_iff_isPClosed_perfectClosure)).

### Notable definitions and infrastructure

- **`P`-extensions** ([`IsPExtension`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Basic.html#TauCeti.IsPExtension)) — algebraic extensions in which every finite subextension has degree supported on `P`. They satisfy the tower law in both directions ([`isPExtension_tower_iff`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Basic.html#TauCeti.isPExtension_tower_iff)), which rests on a lemma that descends the degree of a compositum. They are also closed under directed unions, which is what the Zorn argument for maximal `P`-extensions needs.
- **`P`-closed fields** ([`IsPClosed`](https://taucetiproject.org/docs/TauCeti/FieldTheory/PExtension/Closed.html#TauCeti.IsPClosed)) — the hypothesis of the tameness theorem. Maximal `P`-subextensions are `P`-closed, and a `P`-closed field whose characteristic exponent is in `P` is perfect.
- **Split towers** ([`IsTowerSplitting`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/SplitTower.html#IntermediateField.IsTowerSplitting)) — a splitting is a linearly disjoint complement. It is shown to be equivalent to a multiplication isomorphism `E ⊗_K M ≅ L` with the given factor maps, which is the form in which the splitting theorems of Layers 3 and 4 will be stated.

### Roadmap coverage

Layer 0 is done except for §0.4. There, maximal `P`-subextensions and their separable counterparts are known to be `P`-closed and separably `P`-closed, and the perfection statement is proved, but the existence of a maximal `P`-extension containing a given one is not stated. Layer 1 is partial: §1.1 is done, while the henselization of valuation rings and valued fields (§§1.2–1.3), the tensor decomposition (§1.4) and finite presentation over domains (§1.5) are untouched. Layer 3 is partial: §3.1 is done, while §§3.2–3.5, which need Layer 2, are untouched. Layers 2, 4, 5 and 6 are untouched.

## The frontier

- **Maximal `P`-extensions (§0.4)** — what remains is the existence of a maximal `P`-extension inside `Kᵃ`, and of a maximal separable one inside `Kˢ`, containing a given one, by Zorn's lemma. The directed-union law is already proved. This closes Layer 0.
- **Henselization of valuation rings and valued fields (§§1.2–1.3)** — prove that localizations of étale algebras over a valuation ring, taken at points over the closed point, are valuation rings with the same value group. Then build `Kʰ` and its universal property. This rests on Tau Ceti's henselization of pairs and on `henselization_at_prime` from SchemeAndStackFoundations §0.12.
- **Tensor decomposition `L ⊗_K Kʰ ≅ ∏ L_wʰ` (§1.4)** — the normalization input from §1.1 is now available. It still needs §1.3 and the integral base change and coprime product results of SchemeAndStackFoundations §0.13.
- **Finite presentation over domains (§1.5)** — this is independent of the rest of Layer 1, starting from the homogenization of finite-type algebras and finite modules.
- **The ramification tower and six extension classes (Layer 2)** — this waits on the henselization. Its tame part also rests on ClassicalAdicEtaleCohomology §5.3. Layer 5 and §§3.2–3.5 of Layer 3 are blocked on it.
