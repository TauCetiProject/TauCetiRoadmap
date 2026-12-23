<!--tauceti-status:v1 {"roadmap":"ChromaticHomotopyTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"KU Tate spectrum and T(1)-vanishing; Hopkins-Lurie norms, power operation, bootstrap theorem and semiadditivity (4.2); 4.3-4.4. Only ring-level inputs exist","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"818fb6f768d7e7bfa24f87d7dc5db31d35b36d24fe2085bf8f88d4a5a81fa4f1","roadmap":"ChromaticHomotopyTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ChromaticHomotopyTheory

This file documents the status of the ChromaticHomotopyTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is done, and nothing has been proved about spectra yet. Layer 4 is partial, and only on its algebraic side. That side covers the ring expected as π₀ of the raw KU Tate spectrum, the formal-group rank behind 4.2's dimension count, and now the commutative algebra of rational elements and additive p-derivations that 4.2's bootstrap theorem runs on. The norms, semiadditivity, the four main theorems, the generalized Serre filtration and the full-level Galois extensions have not been begun.

### Named results

- **Rank of the [m]-series quotient**: take a complete local ring A whose residue field has characteristic p, and a formal group F over A that reduces to height h. Then A⟦X⟧ ⧸ ([m]_F) is free of rank p^(hv), where p^v exactly divides m. At m = p this is the rank pⁿ behind 4.2's dimension of BC_p ([`finrank_quotient_nsmulSeries_of_height_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Height/Quotient.html#FormalGroup.finrank_quotient_nsmulSeries_of_height_eq)).
- **The p-adic cyclotomic Tate ring**: inverting X in ℤ_p⟦X⟧ ⧸ ((1+X)^p − 1) gives the field ℚ_p(ζ_p), with X going to ζ_p − 1. This is 4.1's π₀ target, so far only as a ring ([`awayQuotientEquivCyclotomicField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/CyclotomicAway.html#TauCeti.awayQuotientEquivCyclotomicField)).
- **Torsion is nilpotent under a p-derivation**: in a p-local ring with an additive p-derivation, every element of finite additive order is nilpotent. As a result, the map to R^tf detects units ([`isNilpotent_of_mem_scalarTorsionIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/AddPDerivation/PLocal.html#TauCeti.AddPDerivation.isNilpotent_of_mem_scalarTorsionIdeal), [`isUnit_mk_scalarTorsionIdeal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/AddPDerivation/PLocal.html#TauCeti.AddPDerivation.isUnit_mk_scalarTorsionIdeal_iff)).
- **Descent to a rational unit**: in the same setting, some iterate of δ carries any nonzero rational element to a rational unit. This is the algebraic core of the bootstrap theorem's induction ([`exists_isUnit_iterate`](https://taucetiproject.org/docs/TauCeti/RingTheory/AddPDerivation/PLocal.html#TauCeti.AddPDerivation.exists_isUnit_iterate)).
- **Units among rational elements**: in a nonzero p-local ring where p is not invertible, a rational element is a unit exactly when it is nonzero with p-adic valuation zero ([`isUnit_unitDenSubringHom_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/RationalSubring.html#TauCeti.isUnit_unitDenSubringHom_iff)).

### Notable definitions and infrastructure

- **Additive p-derivations.** The [structure](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Basic.html#TauCeti.AddPDerivation) models what the semiadditive power operation on π₀End(1) satisfies. Every δ-ring supplies one, and ℚ has exactly one, t ↦ (t − tᵖ)/p ([`eq_rat`](https://taucetiproject.org/docs/TauCeti/RingTheory/AddPDerivation/Basic.html#TauCeti.AddPDerivation.eq_rat)). Once the power operation exists, the results above apply to it directly.
- **Rational elements and the torsion-free quotient.** The [rational subring](https://taucetiproject.org/docs/TauCeti/RingTheory/RationalSubring.html#TauCeti.rationalSubring) is the image of ℤ[S⁻¹], where S is the set of primes invertible in R. The quotient by elements of finite additive order vanishes exactly in positive characteristic ([`scalarTorsionIdeal_int_eq_top_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/ScalarTorsion.html#TauCeti.scalarTorsionIdeal_int_eq_top_iff)). Together they state the bootstrap theorem's dimension hypothesis.
- **Free quotients by Weierstrass preparation.** Over a complete local ring, the quotient by a power series with nonzero reduction is free of rank equal to the order of that reduction ([`finrank_quotient_eq_toNat_order_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Weierstrass/Charpoly.html#PowerSeries.finrank_quotient_eq_toNat_order_map)).

### Roadmap coverage

Layer 4 is partial, and only its algebra has landed. Every spectral part of 4.1 and 4.2 is open. For 4.1 that is the KU Tate spectrum, its Euler-inversion comparison and its T(1)-local vanishing. For 4.2 it is the Hopkins–Lurie norms and cardinalities, the semiadditive power operation, the bootstrap theorem itself, the Ravenel–Wilson computation, and the ∞-semiadditivity of Sp_T(n) and of K(n)-local E_n-modules. Sections 4.3 and 4.4 have not been begun.

Layers 0–2, 3 and 5 are untouched. A search of the tree finds no Bousfield localization of spectra, Morava K-theory, telescope or semiadditivity. The tree has a Serre spectral sequence for singular cohomology, but not Layer 3's version with coefficients in an arbitrary spectrum.

## The frontier

- **The bootstrap theorem (4.2).** Its hypotheses can be stated on the ring side, and the p-derivation algebra its induction uses is proved. What remains is the spectral half: 1-semiadditivity, the canonical norms and cardinalities, and the semiadditive power operation on π₀End(1) shown to be an additive p-derivation.
- **Hopkins–Lurie higher norms (4.2).** Prove the Beck–Chevalley lemma, then build the inductive canonical norms and cardinalities. This rests on Kan extensions from BordismFormalGroups F6.5 and coherent mates from EnhancedDerivedSheaves E3.
- **Raw KU Tate spectrum (4.1).** Show that π₀((KU_p^∧)^tC_p) is the ring already built, via the completed KU Euler-inversion identification through the inverse Thom tower. Tau Ceti's point-set symmetric spectra have no stable homotopy groups, so this waits on spectral infrastructure from supplier roadmaps.
- **Dimension of BC_p in K(n)-local E_n-modules.** The rank pⁿ is proved algebraically. What remains is to identify E_n^0(BC_p) with E_n^0⟦z⟧ ⧸ [p](z) and to prove the residue-homology dimension lemma. Both need Morava E-theory at every height from EllipticCohomology.
- **Generalized Serre filtration (Layer 3).** Filter by the preimages of the base's skeleta and keep the full monodromy. This needs the filtered-spectrum spectral sequences and strong convergence of StableHomotopyKTheory §§7.21–7.24.
