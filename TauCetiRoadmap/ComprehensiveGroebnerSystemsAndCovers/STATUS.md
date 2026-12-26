<!--tauceti-status:v1 {"roadmap":"ComprehensiveGroebnerSystemsAndCovers","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1: identify the fibre quotient with κ(p)[x]/Iₚ; coefficient-evaluation formula for parameter rings k[u]","state":"partial"},{"id":"Layer 2","remaining":"§2.3 comprehensive Gröbner basis and its base change; finiteness and constructibility of leading-exponent classes","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"fad41a2753cfd123fde696125dd533c838bcbc7058e393e77d86d5c69145ee78","roadmap":"ComprehensiveGroebnerSystemsAndCovers","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: ComprehensiveGroebnerSystemsAndCovers

This file documents the status of the ComprehensiveGroebnerSystemsAndCovers roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core existence theorem of Layer 2 is proved: over any Noetherian coefficient ring, every polynomial ideal in finitely many variables has a finite disjoint comprehensive Gröbner system. Layer 1 is done except for two small items from §1.1. Layer 2 still lacks the single comprehensive Gröbner basis of §2.3, and Gröbner covers (Layer 3) and finite certificates (Layer 4) have not begun.

### Named results

- **Existence of disjoint comprehensive Gröbner systems** — the prime spectrum of a Noetherian ring `A` splits into finitely many pairwise disjoint basic conditions, each carrying a finite subset of `I ⊆ A[σ]` that specializes to a Gröbner basis of the fibre ideal at every prime of the condition, with constant leading exponents along each branch ([`GroebnerSystemBranch.exists_disjoint_system`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ComprehensiveSystem.html#MonomialOrder.GroebnerSystemBranch.exists_disjoint_system)).
- **Spreading out the generic reduced basis** — over an integral domain, inverting one nonzero element `s` gives an ideal a finite reduced monic Gröbner basis, and `s` times each basis element lies in the image of the ideal ([`exists_isReducedGroebnerBasis_away`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/Localization.html#MonomialOrder.exists_isReducedGroebnerBasis_away)).
- **Gröbner bases at primes and at field-valued points** — a family of candidate sets specializes to Gröbner bases at all primes of prescribed sets exactly when it does so along every map to a field whose kernel lies in the corresponding set ([`forall_isGroebnerBasis_map_residueField_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/Specialization.html#MonomialOrder.forall_isGroebnerBasis_map_residueField_iff)).
- **Finite disjoint refinement of basic conditions** — finitely many conditions V(aᵢ) ∩ D(sᵢ) with finitely generated equations refine to a finite disjoint cover of the spectrum by basic conditions, and each piece lies inside or misses every given condition ([`BasicCondition.exists_disjoint_refinement`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition.exists_disjoint_refinement)).
- **Emptiness criterion** — a basic condition (a, s) is empty exactly when `s` is nilpotent modulo `a`, which is the starting point for the emptiness witnesses of §4.1 ([`BasicCondition.carrier_eq_empty_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition.carrier_eq_empty_iff)).

### Notable definitions and infrastructure

- **Branches of a Gröbner system** ([`GroebnerSystemBranch`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Groebner/ComprehensiveSystem.html#MonomialOrder.GroebnerSystemBranch)) pair a basic condition with a finite subset of `I` that works at every prime of it. Restriction, common refinement and passage to the radical of the equations make systems composable, which §2.3 and the cover constructions of Layer 3 build on.
- **Fibre ideals** ([`Ideal.fiberIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Fiber/Basic.html#Ideal.fiberIdeal)) extend `I` to the residue field κ(p). They come with the span formula, the unit-ideal test across all fibres, and transport of normal forms and reduced bases to field extensions of κ(p).
- **Basic conditions and their coordinate rings** ([`TauCeti.BasicCondition`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition)) give the locally closed sets V(a) ∩ D(s) together with the chart (A/a)[1/s̄]. A field-valued point lies in a condition exactly when it factors through that chart ([`mem_carrier_ker_iff_exists_comp_coefficientMap_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Spectrum/Prime/BasicCondition.html#TauCeti.BasicCondition.mem_carrier_ker_iff_exists_comp_coefficientMap_eq)).

### Roadmap coverage

Layer 1 is partial but close. §1.2 is now done. Most of §1.1 is done too: fibre ideals, factorization through the residue field of the kernel, transport of reduced bases, leading exponents and normal forms, and the reduction to field-valued points. Searching the tree index turned up no identification of the fibre quotient with κ(p)[x]/Iₚ and no coefficient-evaluation formula for parameter rings `k[u]`. Layer 2 is partial: §2.1 and the existence half of §2.2 are done. The tree index has no separate theorem that the leading-exponent classes are finite and constructible, and nothing for the comprehensive Gröbner basis of §2.3 or its base change. Layers 3 and 4 are untouched: the index has no parametric reduced bases, Gröbner covers, homogeneous canonical strata or certificates.

## The frontier

- **A single comprehensive Gröbner basis (§2.3)**: take the union of the polynomial lists of the disjoint system above, show it stays comprehensive when finitely many members of `I` are adjoined, and prove preservation under a change of parameter ring. Everything it needs is now in the tree.
- **Leading-exponent classes (§2.2)**: deduce from the disjoint system that only finitely many leading-exponent sets occur and that each class is constructible. §3.2 needs this finiteness.
- **Certificates for parameter conditions (§4.1)**: identify A[z]/(a, zs − 1) with the chart and prove soundness and existence of emptiness, disjointness and coverage witnesses. It depends only on §1.2, which is complete.
- **Remaining pieces of §1.1**: the quotient identification κ(p)[x]/Iₚ through the existing polynomial quotient base-change equivalence, and the evaluation formula for polynomial parameter rings over a field.
- **Reduced bases with regular coefficients (§3.1)**: define parametric reduced bases on locally closed sets, with gluing and uniqueness, and turn the disjoint system into a disjoint Gröbner cover.
