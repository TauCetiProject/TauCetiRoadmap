<!--tauceti-status:v1 {"roadmap":"ShalikaModelsAndPadicLFunctions","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local uniqueness and smooth models, global Shalika period, exterior-square criterion, Friedberg–Jacquet zeta integrals (§0.2), periods (§0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"e9cc26eac376b851ff57d1377d052590ac343edda5248973ad6965bbe814bd07","roadmap":"ShalikaModelsAndPadicLFunctions","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: ShalikaModelsAndPadicLFunctions

This file documents the status of the ShalikaModelsAndPadicLFunctions roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening group theory of §0.1 is in place: the Shalika subgroup, its character and the Shalika functionals of a representation, with their central-character and twisting rules. Everything analytic, automorphic and arithmetic in Layer 0 is still open, and Layers 1 and 2 have not begun.

### Named results

- **The central character of a Shalika-distinguished representation** — if the centre of GL₂ₙ acts through ω and there is a nonzero Shalika functional for (η, ψ), then ω = η^n. This is the compatibility η^n = ω_π that the README needs for the global model ([`ShalikaFunctional.eq_pow_card_of_ne_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Shalika/Functional.html#TauCeti.ShalikaFunctional.eq_pow_card_of_ne_zero)).
- **Twisting Shalika functionals** — a linear functional is a Shalika functional of ρ for (η, ψ) exactly when it is one of ρ ⊗ (μ ∘ det) for (ημ², ψ), because u(X) diag(g, g) has determinant (det g)². This is the source of the character η_v χ_v² recorded in §0.2 ([`ShalikaFunctional.charTwistLinearEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Shalika/Functional.html#TauCeti.ShalikaFunctional.charTwistLinearEquiv)).
- **Shalika functionals on GL₂** — when n = 1, a functional that transforms by ψ under the upper unipotents and by η under the centre is a Shalika functional. This settles the Whittaker half of the §0.1 check, but not its exterior-square half ([`ShalikaFunctional.ofLinearMapOfUnique`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Shalika/Functional.html#TauCeti.ShalikaFunctional.ofLinearMapOfUnique)).
- **The block description of the Shalika subgroup** — an invertible 2n × 2n matrix lies in the Shalika subgroup exactly when it has block form (A B; 0 A). On that form the character is η(det A)ψ(tr(BA⁻¹)) ([`mem_shalikaSubgroup_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Shalika.html#TauCeti.mem_shalikaSubgroup_iff), [`shalikaCharacter_apply`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Shalika.html#TauCeti.shalikaCharacter_apply)).

### Notable definitions and infrastructure

- **The Shalika subgroup as a semidirect product.** [`shalikaEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Shalika.html#TauCeti.shalikaEquiv) identifies Mₙ(R) ⋊ GLₙ(R) with the [Shalika subgroup](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Shalika.html#TauCeti.shalikaSubgroup), with the projection to the diagonal GLₙ given separately. Characters and later integrals over S can therefore be written in the coordinates (X, g) used throughout the sources.
- **The Shalika character and Shalika functionals.** [`shalikaCharacter`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Shalika.html#TauCeti.shalikaCharacter) is the character η(det g)ψ(tr X), and [`ShalikaFunctional`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Shalika/Functional.html#TauCeti.ShalikaFunctional) is the space Hom_S(ρ, η ⊗ ψ). A functional can be built by checking only the generators u(X) and diag(g, g). Both are defined over an arbitrary commutative ring and for any linear representation, with no smoothness or admissibility built in.

### Roadmap coverage

Layer 0 is partial. In §0.1 the subgroup, character, functional spaces, central-character compatibility and the Whittaker side of the n = 1 check are done. The remaining parts of §0.1 are open: matrix-coefficient realisation, local uniqueness, the global Shalika period with its factorisation, and the Jacquet–Shalika exterior-square criterion. A search of the tree finds no Shalika declarations beyond those above. §0.2 is untouched apart from the twisting rule. §0.3 is untouched. Layer 1 (parahoric refinements, automorphic cycles, the ordinary measure) and Layer 2 (finite-slope distributions, families) are untouched. Some general infrastructure they will consume already exists elsewhere in the tree, but it is not Shalika-specific.

## The frontier

- **Smooth Shalika models and local uniqueness.** The functionals exist only algebraically. Next come the smooth local setting over a p-adic field, the realisation by matrix coefficients, and uniqueness (Jacquet–Rallis and Nien for trivial η, Chen–Sun in general).
- **Friedberg–Jacquet local zeta integrals.** Nothing for §0.2 exists yet, including the unramified computation on the spherical vector. The tree's `FriedbergJacquet` namespace concerns the unitary symmetric pair acting on Hom(W₂, W₁), not these integrals. The only local zeta integrals in the tree are Tate's.
- **The global Shalika period and the exterior-square criterion.** These need cusp forms and restricted tensor products from AutomorphicFormsOnReductiveGroups, and the unramified exterior-square Satake factor.
- **The narrow p-power ray class tower (§1.2).** The tree already has the ray class exact sequence for a general modulus ([`range_residueSignRayClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/RayClass/Exact.html#TauCeti.GlobalNumberFields.range_residueSignRayClass)) and the identification of the narrow ray class group with the narrow class group. What remains is the kernel of Cl_F⁺(p^β) → Cl_F⁺ as residue units modulo totally positive units, the limit Γ_p and its unit exact sequence.
- **The U_v operator at the Shalika parahoric (§1.1).** The tree has a commutative Hecke ring for a positive parahoric monoid of block cocharacters ([`mul_comm_heckeRing_positiveParahoricMonoid`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/PositiveParahoric.html#TauCeti.mul_comm_heckeRing_positiveParahoricMonoid)). Its action on the J_v-fixed Shalika model and the opposition condition defining Shalika refinements are not yet established.
