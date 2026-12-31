<!--tauceti-status:v1 {"roadmap":"HabiroRings","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"E∞ contractible form of §0.6; unit and split examples; level-n quotient equivalences; enhanced mapping-space form of §0.5","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"§2.1 vanishing criterion L_H M ≃ 0; symmetric monoidality in §2.5; spherical and solid §§2.6–2.12","state":"partial"},{"id":"Layer 3","remaining":"§3.2 nerve of the index; §3.5 finite descent for tensor-compatible localizations; §3.6 mapping spaces of prime-edge data","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the relative ring H_{R/A} and its theorems §§5.1–5.7; the GSWZ comparison §5.9","state":"partial"},{"id":"Layer 6","remaining":"§6.1 scalar extension; transported K₃ lines §§6.2, 6.4, 6.6–6.7; §6.3 for H_{R/A}","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b8f82811f34a173015da962f434e41079faf8b799acbc0c2df653e62f84129d5","roadmap":"HabiroRings","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: HabiroRings

This file documents the status of the HabiroRings roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ordinary deformation theory of Layer 0 is done through §0.5, with §0.6 in its ordinary form. Layer 2's ordinary theory is done through §2.4. Layers 3, 5 and 6 have isolated pieces. The relative Habiro ring H_{R/A} has not been built, so everything resting on it is open, and Layers 1, 4 and 7 have not begun.

### Named results

- **Existence of marked étale lifts** — every étale B/I-algebra D lifts to an étale B-algebra with a specified identification of its reduction with D, for any ideal I ([`TauCeti.EtaleDeformation.nonempty`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Basic.html#TauCeti.EtaleDeformation.nonempty)).
- **Uniqueness of the completed lift at a regular element** — for a nonzerodivisor f, the (f)-adically completed lift is the only commutative algebra that is derived f-complete with derived reduction D, up to a unique marked isomorphism ([`TauCeti.EtaleDeformation.existsUnique_completion_algEquiv_of_derivedComplete`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Regular.html#TauCeti.EtaleDeformation.existsUnique_completion_algEquiv_of_derivedComplete)).
- **The free resolution of the rational localization** — R[q, q⁻¹] with every 1 − qᵐ inverted has a length-one free resolution with augmentation eₙ ↦ 1/Pₙ ([`TauCeti.LaurentLocalization.free_resolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Localization/Laurent.html#TauCeti.LaurentLocalization.free_resolution)).
- **Ordinary and derived Habiro completion agree on coefficient modules** — for any module M, the derived Habiro completion of M[q, q⁻¹] is the ordinary completion placed in degree zero, naturally in M ([`TauCeti.CycloCompletionModule.laurentIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module/Derived.html#TauCeti.CycloCompletionModule.laurentIso)).
- **Cyclotomic intersections** — cyclotomic polynomials whose orders lie in no single prime-power chain generate the unit ideal over every commutative ring ([`TauCeti.span_image_cyclotomic_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Intersection.html#TauCeti.span_image_cyclotomic_eq_top)).

### Notable definitions and infrastructure

- **Completed base change.** The base change of a derived complete object along a ring map is followed by derived completion. It is [left adjoint to restriction](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/CompletedBaseChange.html#TauCeti.completedBaseChangeAtAdj). Along R[X] → R[T, T⁻¹] it gives [an equivalence of the two complete categories](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/Laurent.html#TauCeti.habiroCompleteEquivalenceLaurent), so the polynomial and Laurent conventions are interchangeable.
- **The prime-chain index.** Its vertices are the singleton divisors of m together with the maximal p-power chains through them ([`TauCeti.CyclotomicIndex.vertices`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.vertices)). The index has height one.
- **The q − 1 completion map on the arithmetic Habiro ring.** For R étale over ℤ, the order-one component [c : H_R → R⟦X⟧](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/HabiroRing/OrderOne.html#TauCeti.arithmeticHabiroRing.taylorOne) identifies H_R/(q − 1) with R and the (q − 1)-adic completion with R⟦X⟧. It [is not injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/HabiroRing/OrderOne.html#TauCeti.arithmeticHabiroRing.not_injective_taylorOne) once a prime is invertible in R. This is the GSWZ-side ring, not H_{R/A}.

### Roadmap coverage

**Layer 0 is partial.** §§0.2–0.5 are done for ordinary algebras. §0.6 is done in ordinary form: the completed lift is f-regular, has derived reduction D, and is unique among ordinary commutative algebras. Still missing are the E∞ statement with a contractible comparison space, the unit and split example deformations, the level-n equivalences, and the enhanced form of §0.5.

**Layer 2 is partial.** §§2.2–2.4 are done. §2.1 is done apart from the criterion that L_H M ≃ 0 exactly for R_r ⊗ A-modules and the spherical restriction clause. §2.5 has the completed base-change adjunction, composites and unit, but not its symmetric monoidality. Nothing in the index matches the spherical and solid §§2.6–2.12.

**Layers 3, 5 and 6 are partial.** In Layer 3, §§3.1, 3.3 and 3.4 are done, §3.2 lacks only the nerve, and §§3.5–3.6 are untouched. In Layer 5 only §5.8 is done. In Layer 6, the §6.5 lemma that [a finite projective R⟦X⟧-module with fibre R is free of rank one](https://taucetiproject.org/docs/TauCeti/RingTheory/PicardGroup/PowerSeries.html#PowerSeries.nonempty_linearEquiv_of_quotient_smul_top) is proved. The §6.3 map exists only for the arithmetic ring.

**Layers 1, 4 and 7 are untouched.**

## The frontier

- **The rest of Layer 2's ordinary theory.** Two pieces remain: the vanishing criterion L_H M ≃ 0 ⇔ M is an R_r ⊗ A-module (§2.1), and symmetric monoidality of completed coefficient base change for the completed tensor (§2.5).
- **The rest of Layer 0's ordinary API.** The unit and split example deformations, and the equivalences W/IⁿW ≃ E/IⁿE at every level n.
- **Regular principal derived universality (§0.6), enhanced form.** What remains is uniqueness among derived f-complete E∞-B-algebras up to contractible choice. This needs DerivedModuleAlgebra §§1.1–1.5 and the enhanced suppliers.
- **The category of pairs and the relative ring (Layer 1, §5.1).** Layer 1 needs perfectly covered Λ-rings with an étale algebra, and nothing for perfect covers appears in the index. Until H_{R/A} exists, the Taylor equalizer, the GSWZ comparison κ and the transfer of the order-one results to H_{R/ℤ} stay blocked.
- **The nerve of the prime-chain index and descent (§§3.2, 3.5–3.6).** The order on vertices has [Krull dimension at most one](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.krullDim_le_one). The nerve as a quasicategory, the prime-edge mapping spaces and finite descent rest on the enhanced ∞-categorical suppliers.
