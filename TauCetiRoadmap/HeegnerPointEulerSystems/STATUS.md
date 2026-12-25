<!--tauceti-status:v1 {"roadmap":"HeegnerPointEulerSystems","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"explicit §0.4 kernel; §0.5 exact local ramification; tower-wide §0.6 conjugation; §0.9 for toral orders; §§0.7–0.8 relative CM tower; worked checks","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 8b","state":"untouched"}],"readme_sha":"23094bc6ae064f188bfa35d76f2f5e7e858634fea4f6340410380b747caff1a4","roadmap":"HeegnerPointEulerSystems","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: HeegnerPointEulerSystems

This file documents the status of the HeegnerPointEulerSystems roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in Layer 0, quadratic orders and conductor towers. That layer now has the local and transported toral orders, the idele description of their ideal classes, the conductor-change counts, and the ring class tower with its step degrees, splitting law and dihedral relation. The relative CM tower over a totally real field has not been started. Nothing has landed in Layers 1 through 8b, so none of the four main theorems is close.

### Named results

- **Ideal classes as idele classes** — the finite ideles modulo principal ideles and the completed order's units are the Picard group of a commutative order ([`quotientEquivPic`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Ideles/PicardGroup.html#TauCeti.OrderIdeles.quotientEquivPic)). For the transported toral order, translates modulo E× are classified exactly by their Picard classes ([`toPic_eq_iff_exists_smul_lattice_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Ideles/Orbit.html#TauCeti.OrderIdeles.toPic_eq_iff_exists_smul_lattice_eq)).
- **Degrees in the ring class field tower** — for an imaginary quadratic K of discriminant D and a prime ℓ ∤ c, [K[cℓ] : K[c]] = ℓ − χ_D(ℓ) when c > 1 or D ≠ −3, −4 ([`finrank_ringClassField_intAddMulOrder_mul_of_not_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/ConductorChange.html#TauCeti.ClassFieldTheory.finrank_ringClassField_intAddMulOrder_mul_of_not_dvd)). When ℓ ∣ c the degree is ℓ.
- **The splitting law for ring class fields** — a prime prime to the conductor splits completely in the ring class field exactly when its Picard class is trivial ([`ncard_primesOver_ringClassField_eq_finrank_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Field.html#TauCeti.ClassFieldTheory.ncard_primesOver_ringClassField_eq_finrank_iff)), and the field is unramified outside the conductor.
- **The dihedral relation** — complex conjugation acts on Gal(H/K) by inversion, for the ring class field H of any order in an imaginary quadratic K ([`mul_restrictScalars_mul_inv_eq_of_ringClassField_of_isConj`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Conjugation.html#TauCeti.ClassFieldTheory.mul_restrictScalars_mul_inv_eq_of_ringClassField_of_isConj)).
- **The conductor-change kernel** — extension Pic(O_{cℓ}) → Pic(O_c) is surjective, and its kernel times the unit index has order ℓ − χ_K(ℓ) for a new prime ([`card_ker_mapPic_intAddMulOrder_mul_relIndex_of_not_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Quadratic/ConductorChange.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_ker_mapPic_intAddMulOrder_mul_relIndex_of_not_dvd)) and ℓ for a repeated one.

### Notable definitions and infrastructure

- **The transported global order** E ∩ ∏ᵥ ιᵥ⁻¹(gᵥOᵥgᵥ⁻¹). It is a full order whose completion at each finite place is the prescribed local toral order ([`baseChange_toralOrder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Ideles/Toral.html#TauCeti.OrderIdeles.baseChange_toralOrder)), and its local orders are maximal away from the conductor. The idele description of §0.3 is built on it.
- **Relative reciprocity in the ring class tower.** For orders O ⊆ O′, the Artin map identifies the kernel of Pic O → Pic O′ with Gal(K_O/K_{O′}) ([`kerMapPicArtinEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Tower.html#TauCeti.ClassFieldTheory.kerMapPicArtinEquiv)). This turns every Picard count into a field degree.
- **The trace dual and different** ([`traceDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Different.html#TauCeti.IntegralOrder.traceDual)) of a rank-two order with basis 1, α. The different is principal, generated by 2α − tr α, and the norms of its elements generate the discriminant ideal.

### Roadmap coverage

Layer 0 is partial. §0.1 and §0.2 are done in substance, though most of their worked checks (ℚ₅, ℚ₂, ℤ + 3ℤi) are not formalized. §0.3 is now done in substance. It has the idele-to-ideal map, the isomorphism with Pic(Λ), the version after dividing out base-field ideles over a class-number-one base, and the orbit classification, but its ℚ(√−5) check is not formalized. §0.4 has the size of the kernel but not its explicit residue-unit description. §0.5 is done except the exact local ramification from local unit reciprocity. §0.6 has the inversion relation, but not a conjugation compatible through the whole tower. §0.9 is proved for rank-two orders in general, not for the toral order itself. §0.7 and §0.8 are untouched. Layers 1 through 8b are untouched.

## The frontier

- **Explicit conductor-change kernel (§0.4)** — identify the kernel with (O_c/ℓO_c)^× / ((ℤ/ℓ)^× · image of O_c^×). Its cardinality is already known.
- **Finishing the ring class tower (§§0.5–0.6)** — exact local ramification at primes dividing the conductor, and a choice of complex conjugation compatible along the whole tower.
- **The different of the toral order (§0.9)** — specialise the rank-two different to the local toral order Λ_v, including the split conductor-π check where the generator (π, −π) has norm −π².
- **Relative CM conductor tower (§§0.7–0.8)** — the Pⁿ-conductor tower over a totally real F, with its ℤ_p-rank and eventual step degrees N(P). It needs ClassFieldTheory Layer 12 and HilbertModularVarietiesAndShimuraCurves R18.1.
- **Heegner points (Layer 1)** — the cusp- or Hodge-normalized Jacobian classes and the point family P_c. This rests on imported CM points and Abel–Jacobi maps from GrossZagierAndArithmeticHeights §0a.4, ModularCurvesPartII §17.3 and EffectiveClassNumbers §2.8.
