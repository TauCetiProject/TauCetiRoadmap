<!--tauceti-status:v1 {"roadmap":"HeegnerPointEulerSystems","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 comparison with Pic(Λ); §§0.7–0.8 relative CM tower; explicit §0.4 kernel; §0.5 local ramification; tower-wide §0.6 conjugation; §0.9 for toral orders","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 8b","state":"untouched"}],"readme_sha":"23094bc6ae064f188bfa35d76f2f5e7e858634fea4f6340410380b747caff1a4","roadmap":"HeegnerPointEulerSystems","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: HeegnerPointEulerSystems

This file documents the status of the HeegnerPointEulerSystems roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in Layer 0, quadratic orders and conductor towers. That layer now has the local and transported global toral orders, the conductor-change counts, and the ring class tower with its step degrees, splitting law and dihedral structure. The idele-class comparison with Pic(Λ) and the relative CM tower over a totally real field are still missing. Nothing has landed in Layers 1 through 8b, so none of the four main theorems is close.

### Named results

- **Degrees in the ring class field tower** — for an imaginary quadratic K of discriminant D and a prime ℓ ∤ c, [K[cℓ] : K[c]] = ℓ − χ_D(ℓ) when c > 1 or D ≠ −3, −4 ([`finrank_ringClassField_intAddMulOrder_mul_of_not_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/ConductorChange.html#TauCeti.ClassFieldTheory.finrank_ringClassField_intAddMulOrder_mul_of_not_dvd)), and the degree is ℓ when ℓ ∣ c ([`finrank_ringClassField_intAddMulOrder_mul_of_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/ConductorChange.html#TauCeti.ClassFieldTheory.finrank_ringClassField_intAddMulOrder_mul_of_dvd)).
- **The splitting law for ring class fields** — a prime prime to the conductor splits completely in the ring class field exactly when its Picard class is trivial ([`ncard_primesOver_ringClassField_eq_finrank_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Field.html#TauCeti.ClassFieldTheory.ncard_primesOver_ringClassField_eq_finrank_iff)), and the field is unramified outside the conductor ([`isUnramifiedAt_ringClassField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Field.html#TauCeti.ClassFieldTheory.isUnramifiedAt_ringClassField)).
- **The dihedral relation** — complex conjugation acts on Gal(H/K) by inversion, for the ring class field H of any order in an imaginary quadratic K ([`mul_restrictScalars_mul_inv_eq_of_ringClassField_of_isConj`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Conjugation.html#TauCeti.ClassFieldTheory.mul_restrictScalars_mul_inv_eq_of_ringClassField_of_isConj)).
- **The conductor-change kernel** — extension Pic(O_{cℓ}) → Pic(O_c) is surjective, and its kernel times the unit index has order ℓ − χ_K(ℓ) for a new prime ([`card_ker_mapPic_intAddMulOrder_mul_relIndex_of_not_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Quadratic/ConductorChange.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_ker_mapPic_intAddMulOrder_mul_relIndex_of_not_dvd)) and ℓ for a repeated one.
- **The transported global order** — E ∩ ∏ᵥ ιᵥ⁻¹(gᵥOᵥgᵥ⁻¹) is a full order whose completion at each finite place is the prescribed local toral order ([`baseChange_toralOrder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Ideles/Toral.html#TauCeti.OrderIdeles.baseChange_toralOrder)), and the local orders are maximal away from finitely many places ([`eventually_toralOrder_baseChange_eq_integralClosure`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Ideles/Toral.html#TauCeti.OrderIdeles.eventually_toralOrder_baseChange_eq_integralClosure)).

### Notable definitions and infrastructure

- **Relative reciprocity in the ring class tower.** For orders O ⊆ O′, the Artin map identifies the kernel of Pic O → Pic O′ with Gal(K_O/K_{O′}) ([`kerMapPicArtinEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RingClass/Tower.html#TauCeti.ClassFieldTheory.kerMapPicArtinEquiv)). This turns every Picard count into a field degree.
- **The lattice of a finite idele**, I(α) = B ∩ ∏ᵥ αᵥΛᵥ ([`lattice`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Ideles/Basic.html#TauCeti.OrderIdeles.lattice)). Two ideles give the same lattice exactly when they differ by a unit idele, and principal ideles act by left multiplication. This is the map that §0.3 must turn into an isomorphism with Pic(Λ).
- **The trace dual and different** ([`traceDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Different.html#TauCeti.IntegralOrder.traceDual)) of a rank-two order with basis 1, α. The different is principal, generated by 2α − tr α, and the norms of its elements generate the discriminant ideal.

### Roadmap coverage

Layer 0 is partial. §0.1 and §0.2 are done in substance. The local toral order is R + 𝔣𝒪_E for a unique conductor 𝔣 and is maximal almost everywhere, and the transported order has the prescribed localizations and is determined by them. Most of their worked checks (ℚ₅, ℚ₂, ℤ + 3ℤi) are not formalized. §0.3 has the idele lattice and its unit and principal changes, but not the isomorphism with Pic(Λ). §0.4 has the size of the kernel but not its explicit residue-unit description. §0.5 is done except the exact local ramification from local unit reciprocity. §0.6 has the inversion relation, but not a conjugation compatible through the whole tower. §0.9 is proved for rank-two orders in general, not for the toral order itself. §0.7 and §0.8 are untouched. Layers 1 through 8b are untouched.

## The frontier

- **Toral orbit and ideal classes (§0.3)** — show the idele lattices of the transported order are invertible, and identify E×\A_{E,f}×/Λ̂× with Pic(Λ). The map, its unit and principal changes, and the transported order are all in place.
- **Explicit conductor-change kernel (§0.4)** — identify the kernel with (O_c/ℓO_c)^× / ((ℤ/ℓ)^× · image of O_c^×). Its cardinality is already known.
- **Finishing the ring class tower (§§0.5–0.6)** — exact local ramification at primes dividing the conductor, and a choice of complex conjugation compatible along the whole tower.
- **Relative CM conductor tower (§§0.7–0.8)** — the Pⁿ-conductor tower over a totally real F, with its ℤ_p-rank and eventual step degrees N(P). It needs ClassFieldTheory Layer 12 and HilbertModularVarietiesAndShimuraCurves R18.1.
- **Heegner points (Layer 1)** — the cusp- or Hodge-normalized Jacobian classes and the point family P_c. This rests on imported CM points and Abel–Jacobi maps from GrossZagierAndArithmeticHeights §0a.4, ModularCurvesPartII §17.3 and EffectiveClassNumbers §2.8.
