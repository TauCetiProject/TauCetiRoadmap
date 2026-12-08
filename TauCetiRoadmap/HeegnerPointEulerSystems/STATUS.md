<!--tauceti-status:v1 {"roadmap":"HeegnerPointEulerSystems","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 transported global order, §0.3 idele-class comparison, §0.5–0.8 ring-class and relative CM towers, §0.9 different; explicit §0.4 kernel","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 8b","state":"untouched"}],"readme_sha":"9d0b19992f3c092c95ab93aed81153fc92fd6ced8a746c2767a45ddb56bc177b","roadmap":"HeegnerPointEulerSystems","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: HeegnerPointEulerSystems

This file documents the status of the HeegnerPointEulerSystems roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun only in Layer 0, the quadratic orders and conductor towers. Its local toral order (§0.1) and the size of the conductor-change kernel (§0.4) are proved. The transported global order, ideal-class comparison, ring-class tower, relative CM tower and different (§§0.2–0.3, 0.5–0.9) have not begun. Nothing has landed in Layers 1 through 8b, so none of the four main theorems is close.

### Named results

- **The conductor-change kernel at a new prime** — for an imaginary quadratic field K, a conductor c and a prime ℓ ∤ c, the kernel of Pic(O_{cℓ}) → Pic(O_c), multiplied by the unit index [O_c^× : O_{cℓ}^×], has order ℓ − χ_K(ℓ) ([`card_ker_mapPic_intAddMulOrder_mul_relIndex_of_not_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Quadratic/ConductorChange.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_ker_mapPic_intAddMulOrder_mul_relIndex_of_not_dvd)). For ℓ ∣ c the same product is ℓ ([`card_ker_mapPic_intAddMulOrder_mul_relIndex_of_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Quadratic/ConductorChange.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_ker_mapPic_intAddMulOrder_mul_relIndex_of_dvd)).
- **Class numbers of an order and an overorder** — for orders O ⊆ O′ of a number field, extension of Picard classes is surjective, so #Pic O = #ker · #Pic O′ ([`card_pic_eq_card_ker_mapPic_ofLE_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Overorder.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_pic_eq_card_ker_mapPic_ofLE_mul)).
- **The toral order is R + 𝔣𝒪_E** — when the integral closure 𝒪_E has an R-basis 1, θ, the toral order ι⁻¹(gOg⁻¹) has this form for exactly one ideal 𝔣, its conductor ([`toSubmodule_toralOrder_eq_one_sup_toralConductor_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Toral.html#Subalgebra.toSubmodule_toralOrder_eq_one_sup_toralConductor_smul)).
- **Toral orders are orders** — over a noetherian domain, the preimage of a conjugated order under an injective embedding is again an order ([`IsOrder.toralOrder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Toral.html#TauCeti.IntegralOrder.IsOrder.toralOrder)), and its conductor is [nonzero](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Toral.html#Subalgebra.toralConductor_ne_bot).
- **Toral orders are stable under conjugation** — if R is integrally closed in its fraction field, quadratic conjugation preserves the toral order ([`star_mem_toralOrder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Toral.html#Subalgebra.star_mem_toralOrder)).

### Notable definitions and infrastructure

- The [toral order](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Toral.html#Subalgebra.toralOrder) and its [conductor](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Toral.html#Subalgebra.toralConductor) are stated for any algebra map into any algebra, not just a quadratic étale algebra over a local ring. The same definitions can serve the global and quaternionic branches later.
- The [rank-two conductor lemma](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Quadratic.html#Submodule.eq_one_sup_colon_smul) says that every module between R and a rank-two order with basis 1, θ has the form R + 𝔣𝒪. This is what produces the conductor ideal in §0.1.
- The conductor-change counts build on the existing [class number formula for the order of conductor f](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Quadratic/OrderOfConductor.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_pic_intAddMulOrder_eq) (Cox, Theorem 7.24), together with [compatibility of Picard extension with the ray-class description](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Overorder.html#TauCeti.GlobalNumberFields.NumberFieldOrder.mapPic_ofLE_comp_rayClassToPic).

### Roadmap coverage

Layer 0 is partial. Most of §0.1 is proved: membership, the existence and uniqueness of the conductor (assuming 𝒪_E has a basis 1, θ), stability under conjugation and the order property. Two pieces are missing: maximality at almost all places for a rational embedding, and most of the listed checks (only the diagonal-torus congruence example is done). In §0.4, surjectivity and both kernel cardinalities are proved, but the kernel is not described explicitly as a residue-unit quotient. Sections 0.2, 0.3 and 0.5–0.9 are untouched. Layers 1 through 8b are untouched.

## The frontier

- **Different of the local toral order (§0.9)** — the trace dual, the different as its inverse, and the identity "norm of the different equals the discriminant". It depends only on §0.1, which is now in place.
- **Transported global order (§0.2)** — intersect the local toral orders over all finite places and show that the result has finite index in O_E and the specified localizations. This first needs the missing §0.1 statement that the order is maximal at almost all places for a rational embedding and an adelic g.
- **Explicit conductor-change kernel (§0.4)** — identify the kernel with (O_c/ℓO_c)^× / ((ℤ/ℓ)^× · image of O_c^×). The cardinalities are already proved.
- **Ring-class tower (§0.5)** — realize every K[c] and its restriction maps, with [K[cℓ] : K[c]] given by the §0.4 count. This is blocked on the ring-class existence theorem from ClassFieldTheory Layer 13.
- **Toral orbit and ideal classes (§0.3)** — map finite ideles to locally principal ideals and identify the double quotient with Pic(Λ). This needs §0.2.
