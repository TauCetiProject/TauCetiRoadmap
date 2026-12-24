<!--tauceti-status:v1 {"roadmap":"ComprehensiveGroebnerSystemsAndCovers","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 field-valued specialization of ideals and Gröbner bases; membership of a basic condition at a field-valued specialization","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"fad41a2753cfd123fde696125dd533c838bcbc7058e393e77d86d5c69145ee78","roadmap":"ComprehensiveGroebnerSystemsAndCovers","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: ComprehensiveGroebnerSystemsAndCovers

This file documents the status of the ComprehensiveGroebnerSystemsAndCovers roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The basic locally closed conditions of §1.2 are essentially complete, including the finite disjoint refinement that Layer 2 needs. The field-valued specialization of §1.1 has not been established, so Layer 1 is partial. Layers 2–4 (comprehensive systems and bases, Gröbner covers, finite certificates) have not begun.

### Named results

- **Finite disjoint refinement of basic conditions**: finitely many conditions V(aᵢ) ∩ D(sᵢ) with finitely generated equations refine to a finite disjoint cover of the prime spectrum by basic conditions, and each piece lies inside or misses every given condition ([`BasicCondition.exists_disjoint_refinement`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition.exists_disjoint_refinement)).
- **Emptiness criterion**: a basic condition (a, s) is empty exactly when `s` is nilpotent modulo `a`. This is the roadmap's Layer 1 check, and §4.1 will use it as the basis for its emptiness witnesses ([`BasicCondition.carrier_eq_empty_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition.carrier_eq_empty_iff)).
- **The chart is the condition**: the prime spectrum of (A/a)[1/s̄] is homeomorphic to V(a) ∩ D(s), through the map along the coefficient map ([`BasicCondition.primeSpectrumHomeomorph`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition.primeSpectrumHomeomorph)).

### Notable definitions and infrastructure

- **Basic conditions** ([`TauCeti.BasicCondition`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition)) package an ideal of equations and one inequation. The set they cut out is locally closed and unchanged when the equations are replaced by their radical. The intersection formula and the complement formula V(s) ∪ ⋃ D(gᵢ) give the algebra of conditions that Layer 2's systems and Layer 4's coverage certificates are built from.
- **The coordinate ring of a condition** ([`BasicCondition.coordinateRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition.coordinateRing)) has a universal property, is reduced when the equations are radical, and maps to the residue field at each prime of the condition. It is the chart over which Layer 2 will spread out monic bases.

### Roadmap coverage

Layer 1 is partial. §1.2 is done except for membership at a field-valued specialization. §1.1 is open: no result yet specializes polynomial ideals to residue fields, factors a field-valued map through the residue field of its kernel, or reduces the "Gröbner basis at every prime" condition to field-valued specializations. The supplier lemmas it would build on exist for injective coefficient maps and for field extensions, for example [`IsReducedGroebnerBasis.map`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/Map.html#MonomialOrder.IsReducedGroebnerBasis.map) and [`standardMonomials_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/Map.html#MonomialOrder.standardMonomials_map). Searches of the current tree found nothing for Layers 2, 3 and 4: no comprehensive systems or bases, parametric reduced bases, Gröbner covers or certificates.

## The frontier

- **Field-valued specializations and fibre ideals (§1.1)**: prove the functoriality of `MvPolynomial.map` and `Ideal.map`, the factorization of a map into a field through the residue field of its kernel, and transport of reduced bases along the field extension. Then prove that a family specializes to Gröbner bases at all primes exactly when it does so at every field-valued point.
- **Field-valued membership in a basic condition (§1.2)**: define membership through the kernel from §1.1. This is the last missing piece of §1.2.
- **Certificates for parameter conditions (§4.1)**: this needs only §1.2 and the emptiness criterion above. It identifies A[z]/(a, zs − 1) with the chart and proves soundness and existence of emptiness, disjointness and coverage witnesses.
- **Spreading out a monic basis (§2.1)**: lift the reduced basis over Frac B to a chart B[1/s]. Besides §1.2, it needs GroebnerGeometry's monic base change (§1.12).
- **Finite disjoint comprehensive systems (§2.2)**: Noetherian induction on closed subsets, which uses the disjoint refinement above together with §2.1.
