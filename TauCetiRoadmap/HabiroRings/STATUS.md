<!--tauceti-status:v1 {"roadmap":"HabiroRings","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.6 regular principal derived universality; unit and split examples; level-n quotient equivalences; enhanced mapping-space form of §0.5","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"§2.1 Φ_d presentation, vanishing criterion and tensor comparison; §2.2 Laurent resolution; §§2.4–2.5; spherical and solid §§2.6–2.12","state":"partial"},{"id":"Layer 3","remaining":"§3.2 nerve of the index; §3.5 finite descent for tensor-compatible localizations; §3.6 mapping spaces of prime-edge data","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the relative ring H_{R/A} and its theorems §§5.1–5.7; the GSWZ comparison §5.9","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b8f82811f34a173015da962f434e41079faf8b799acbc0c2df653e62f84129d5","roadmap":"HabiroRings","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: HabiroRings

This file documents the status of the HabiroRings roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ordinary groundwork is in place in four layers: the Layer 0 deformation theory, the completeness conventions of Layer 2, the combinatorial half of Layer 3 and the number-field coefficients of Layer 5. The derived statements, the relative Habiro ring itself and the number-field comparison are open. Layers 1, 4, 6 and 7 have not begun.

### Named results

- **Existence of marked étale lifts**: every étale B/I-algebra D lifts to an étale B-algebra with a specified identification of its reduction with D, for an arbitrary ideal I ([`TauCeti.EtaleDeformation.nonempty`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Basic.html#TauCeti.EtaleDeformation.nonempty)).
- **Rigidity over a nil ideal**: when every element of I is nilpotent, reduction is a bijection from B-algebra maps between two lifts to B/I-algebra maps between their reductions. ([`TauCeti.EtaleDeformation.reduceMapEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Rigidity.html#TauCeti.EtaleDeformation.reduceMapEquiv)).
- **The universal property of the completed lift**: for finitely generated I, maps from the I-adic completion of a lift into any complete separated B-algebra C correspond to maps D → (B/I) ⊗ C. ([`TauCeti.EtaleDeformation.completionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Completion.html#TauCeti.EtaleDeformation.completionHomEquiv)).
- **Cyclotomic intersections**: cyclotomic polynomials whose orders lie in no single prime-power chain generate the unit ideal over every commutative ring ([`TauCeti.span_image_cyclotomic_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Intersection.html#TauCeti.span_image_cyclotomic_eq_top)).
- **Habiro-completeness under change of coefficients**: for any ring map R → R′, an object of D(R′[X]) is Habiro-complete exactly when its restriction to D(R[X]) is. The Laurent analogue also holds, so the polynomial and Laurent conventions define the same complete objects ([`TauCeti.habiroComplete_restrictScalars_mapRingHom_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/RestrictScalars.html#TauCeti.habiroComplete_restrictScalars_mapRingHom_iff), [`TauCeti.habiroComplete_restrictScalars_toLaurent_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/RestrictScalars.html#TauCeti.habiroComplete_restrictScalars_toLaurent_iff)).

### Notable definitions and infrastructure

- **The completed lift.** This is the I-adic completion of a marked étale lift, carrying its own marking ([`TauCeti.EtaleDeformation.completion`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Completion.html#TauCeti.EtaleDeformation.completion)). Unlike the uncompleted lift it does not depend on choices.
- **The prime-chain index.** Its vertices are the singleton divisors of m together with the maximal p-power chains through them ([`TauCeti.CyclotomicIndex.vertices`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.vertices)). The index has [height one](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.height_one), and each consecutive prime step lies in exactly one vertex.
- **Unramified number-field coefficients.** If disc(F) divides Δ, then 𝒪_F[1/Δ] [is étale over ℤ](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Unramified/LocalizationAway.html#NumberField.etale_localization_away_of_discr_dvd), and its [p-adic completion vanishes exactly when p divides Δ](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RingOfIntegers/AdicCompletion.html#NumberField.RingOfIntegers.subsingleton_adicCompletion_away_iff).

### Roadmap coverage

**Layer 0 is partial.** §§0.2–0.3 are done, and §§0.4–0.5 are done for ordinary algebras. Of the §0.1 examples, only a localization marking for an element that is a unit modulo I is present. Still missing are the unit and split deformations, the quotient equivalences at every level n, the enhanced form of §0.5, and §0.6.

**Layer 2 is partial.** Much of §2.1 is in place: q acts invertibly, derived (qᵐ−1)-complete objects are Habiro-complete, complete objects are closed under limits and shifts, and the Laurent comparison and coefficient restriction hold. The content of §2.3 is also present: [completeness is detected on cohomology](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete.html#TauCeti.habiroComplete_iff_isHabiroComplete_homology), with no boundedness assumption. §2.2, §§2.4–2.5 and the spherical and solid §§2.6–2.12 have nothing matching in the index.

**Layer 3 is partial.** §§3.1, 3.3 and 3.4 are done. §3.2 lacks only the nerve. §§3.5–3.6 are untouched.

**Layer 5 is partial.** §5.8 is done, but the relative ring and its theorems (§§5.1–5.7) and the GSWZ comparison (§5.9) are not.

**Layers 1, 4, 6 and 7 are untouched.**

## The frontier

- **The rest of §2.1 and the ordinary Laurent theory.** Several §2.1 pieces remain:
  - the presentation of R_r as the localization at all Φ_d;
  - the criterion that L_H M ≃ 0 exactly for R_r ⊗ A-modules;
  - the comparison of completed tensor products across the two conventions.

  The index has a telescope presentation of the localization over R[X], but not the length-one Laurent free resolution of §2.2. Also missing are the regularity of qᵐ−1 on M[q^{±1}] and the ordinary/derived comparison of §2.4, and coefficient base change of the completed tensor (§2.5).
- **Regular principal derived universality (§0.6).** Show that the completed lift at a regular element f is static, f-regular, and the unique derived f-complete E∞-lift up to contractible choice. This needs DerivedModuleAlgebra §§1.1–1.5 and the enhanced suppliers.
- **The rest of Layer 0's ordinary API.** The unit and split example deformations, and the equivalences W/IⁿW ≃ E/IⁿE at every level n.
- **The nerve of the prime-chain index and descent (§§3.2, 3.5–3.6).** The order on vertices is there ([Krull dimension at most one](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.krullDim_le_one)). What remains is its nerve as a quasicategory, the descent mapping space over prime edges, and the general finite descent theorem, which rests on the enhanced ∞-categorical suppliers.
- **The category of pairs (Layer 1).** Perfectly covered Λ-rings with an étale algebra, on which every later layer is functorial. It needs the Λ-ring and perfect-cover interfaces of QWittVectors, and nothing for perfect covers appears in the index.
