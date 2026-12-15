<!--tauceti-status:v1 {"roadmap":"ChromaticHomotopyTheory","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"KU Tate spectrum and its T(1)-local vanishing, Hopkins-Lurie norms, bootstrap theorem and semiadditivity (4.2), 4.3-4.4; only ring-level inputs to 4.1-4.2 exist","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ff716fd856ae8214115bccdbac36df6fb87342dd3316943de85802001535b234","roadmap":"ChromaticHomotopyTheory","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: ChromaticHomotopyTheory

This file documents the status of the ChromaticHomotopyTheory roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is done, and nothing has been proved about spectra yet. Layer 4 is partial, on its algebraic side only: the ring expected as π₀ of the raw KU Tate spectrum, the formal-group rank behind 4.2's dimension count, and the rational elements of 4.2's bootstrap theorem. The norms, semiadditivity, the four main theorems, the generalized Serre filtration and the full-level Galois extensions have not begun.

### Named results

- **Rank of the [m]-series quotient**: over a complete local ring whose residue field has characteristic p, if the formal group F reduces to height h, then A⟦X⟧ ⧸ ([m]_F) is free of rank p^(hv), where p^v exactly divides m. At m = p this is the rank p^n behind 4.2's dimension of BC_p ([`finrank_quotient_nsmulSeries_of_height_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Height/Quotient.html#FormalGroup.finrank_quotient_nsmulSeries_of_height_eq)).
- **The finiteness criterion**: the same quotient is finitely generated exactly when the reduction has finite height or p does not divide m ([`finite_quotient_nsmulSeries_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Height/Quotient.html#FormalGroup.finite_quotient_nsmulSeries_iff)).
- **The p-adic cyclotomic Tate ring**: inverting X in ℤ_p⟦X⟧ ⧸ ((1+X)^p − 1) gives the field ℚ_p(ζ_p), with X going to ζ_p − 1. It is 4.1's π₀ target, so far only as rings ([`awayQuotientEquivCyclotomicField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/CyclotomicAway.html#TauCeti.awayQuotientEquivCyclotomicField)).
- **Its general form over complete rings**: if O is complete for an ideal containing p, then the same localization adjoins a root of Φ_p to O[1/p] ([`awayQuotientEquivAdjoinRootCyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Weierstrass/CyclotomicAway.html#TauCeti.awayQuotientEquivAdjoinRootCyclotomic)).
- **The criterion for rational elements**: in an additively torsion-free ring, an element is rational exactly when some nonzero integer multiple of it is an integer. It is the working form of the notion in which 4.2's bootstrap theorem states its dimension hypothesis ([`mem_rationalSubring_iff_exists_intCast_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/RationalSubring.html#TauCeti.mem_rationalSubring_iff_exists_intCast_mul)).

### Notable definitions and infrastructure

- **Rational elements and the torsion-free quotient.** The [rational subring](https://taucetiproject.org/docs/TauCeti/RingTheory/RationalSubring.html#TauCeti.rationalSubring) is the image of ℤ[S⁻¹], with S the primes invertible in R. The quotient by the elements of finite additive order vanishes exactly in positive characteristic ([`scalarTorsionIdeal_int_eq_top_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/ScalarTorsion.html#TauCeti.scalarTorsionIdeal_int_eq_top_iff)). Together they express the bootstrap theorem's dimension hypothesis and the roadmap's ℤ/p² example of why it is read in R^tf.
- **Free quotients by Weierstrass preparation.** Over a complete local ring, the quotient by a power series with nonzero reduction is free of rank equal to the order of that reduction ([`finrank_quotient_eq_toNat_order_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Weierstrass/Charpoly.html#PowerSeries.finrank_quotient_eq_toNat_order_map)).
- **Units at cyclotomic roots.** At a root z of Φ_{p^(k+1)}, z − 1 is a unit exactly when p is ([`isUnit_sub_one_iff_of_isRoot_cyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Roots.html#Polynomial.isUnit_sub_one_iff_of_isRoot_cyclotomic)). This is why inverting the Euler class also inverts p.

### Roadmap coverage

Layer 4 is partial, and only on the algebraic side; every spectral part is open. For 4.1 that means the KU Tate spectrum, its Euler-inversion comparison and its T(1)-local vanishing. For 4.2 it means the Hopkins–Lurie norms and cardinalities, the bootstrap theorem itself, the Ravenel–Wilson dimension computation and the ∞-semiadditivity of Sp_T(n) and of K(n)-local E_n-modules. Sections 4.3 and 4.4 have not begun. Layers 0–2 (conventions for supplied finite spectra, orientations and nilpotence) are untouched; a search of the tree finds no Bousfield localization of spectra, Morava K-theory or telescope. Layer 3 is untouched. The tree holds a Serre spectral sequence for singular cohomology, but not Layer 3's version with coefficients in an arbitrary spectrum. Layer 5 (TMF[1/N] → TMF(N) as a faithful GL₂(ℤ/Nℤ)-Galois extension) is untouched.

## The frontier

- **The bootstrap theorem (4.2).** Its hypotheses can now be stated on the ring side. Proving it needs 1-semiadditivity, the semiadditive power operation on π₀End(1) and the canonical norms, none of which exist yet.
- **Raw KU Tate spectrum (4.1).** Show that π₀((KU_p^∧)^tC_p) is the ring already built. This needs the completed KU Euler-inversion identification through the inverse Thom tower. Tau Ceti's point-set symmetric spectra lack stable homotopy groups, so this waits on supplier spectral infrastructure.
- **Dimension of BC_p in K(n)-local E_n-modules.** The rank p^n is proved algebraically. What remains is to identify E_n^0(BC_p) with E_n^0⟦z⟧ ⧸ [p](z) and to prove the residue-homology dimension lemma. This needs Morava E-theory at every height (gap:all-height-morava-realization in EllipticCohomology).
- **Hopkins–Lurie higher norms (4.2).** Prove the Beck–Chevalley lemma, then build the inductive canonical norms and cardinalities. This rests on Kan extensions from BordismFormalGroups F6.5 and coherent mates from EnhancedDerivedSheaves E3.
- **Generalized Serre filtration (Layer 3).** Filter by the preimages of the base's skeleta and keep the full monodromy. This needs the filtered-spectrum spectral sequences and strong convergence of StableHomotopyKTheory §§7.21–7.24.
