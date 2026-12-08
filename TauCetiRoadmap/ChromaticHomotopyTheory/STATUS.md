<!--tauceti-status:v1 {"roadmap":"ChromaticHomotopyTheory","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the KU Tate spectrum and its T(1)-local vanishing, Hopkins-Lurie norms and semiadditivity (4.2), 4.3-4.4; only ring-level inputs to 4.1-4.2 have landed","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"8496494ec8f416e4b8bc317a89762afb4a61bf6240ca631d4701d2dcef8d7006","roadmap":"ChromaticHomotopyTheory","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ChromaticHomotopyTheory

This file documents the status of the ChromaticHomotopyTheory roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is done, and nothing has been proved about spectra yet. What exists is commutative algebra for two of Layer 4's computations: the ring ℚ_p(ζ_p) expected as π₀ of the raw KU Tate spectrum (4.1), and the free rank p^(hv) of the [m]-series quotient of a height-h formal group, which feeds the dimension count in 4.2. The norms, semiadditivity, the four main theorems, the generalized Serre filtration and the full-level Galois extensions have not begun.

### Named results

- **Rank of the [m]-series quotient** — over a complete local ring whose residue field has characteristic p, if the formal group F reduces to height h, then A⟦X⟧ ⧸ ([m]_F) is free of rank p^(hv), where p^v exactly divides m. At m = p this is the rank p^n behind 4.2's dimension of BC_p ([`finrank_quotient_nsmulSeries_of_height_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Height/Quotient.html#FormalGroup.finrank_quotient_nsmulSeries_of_height_eq)).
- **The finiteness criterion** — the same quotient is finitely generated exactly when the reduction has finite height or p does not divide m ([`finite_quotient_nsmulSeries_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Height/Quotient.html#FormalGroup.finite_quotient_nsmulSeries_iff)).
- **Height and p-power series** — over a field of characteristic p, a formal group of height h has [p^k]_F of order p^(hk) ([`order_nsmulSeries_pow_of_height_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Height/Quotient.html#FormalGroup.order_nsmulSeries_pow_of_height_eq)).
- **The p-adic cyclotomic Tate ring** — inverting X in ℤ_p⟦X⟧ ⧸ ((1+X)^p − 1) gives the field ℚ_p(ζ_p), with X going to ζ_p − 1. This is the target of 4.1's π₀ identification, so far only as a statement about rings ([`awayQuotientEquivCyclotomicField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/CyclotomicAway.html#TauCeti.awayQuotientEquivCyclotomicField)).
- **Its general form over complete rings** — if O is complete for an ideal containing p, then the same localization adjoins a root of Φ_p to O[1/p] ([`awayQuotientEquivAdjoinRootCyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Weierstrass/CyclotomicAway.html#TauCeti.awayQuotientEquivAdjoinRootCyclotomic)).

### Notable definitions and infrastructure

- **Free quotients by Weierstrass preparation.** Over a complete local ring, the quotient by a power series with nonzero reduction is free of rank equal to the order of that reduction ([`finrank_quotient_eq_toNat_order_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Weierstrass/Charpoly.html#PowerSeries.finrank_quotient_eq_toNat_order_map)). This turns order computations for p-series into rank statements.
- **ℚ_p as ℤ_p with p inverted** ([`isLocalization_away_p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FractionField.html#PadicInt.isLocalization_away_p)). With this, "invert p" and "pass to the fraction field" can be used interchangeably in the Tate calculation.
- **Units at cyclotomic roots.** At a root z of Φ_{p^(k+1)}, z − 1 is a unit exactly when p is ([`isUnit_sub_one_iff_of_isRoot_cyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Roots.html#Polynomial.isUnit_sub_one_iff_of_isRoot_cyclotomic)). This is why inverting the Euler class also inverts p.

### Roadmap coverage

Layer 4 is partial, and only on the algebraic side. Two pieces have landed. One is the ring identification of 4.1. The other is the formal-group rank computation that 4.2's BC_p dimension check rests on. The spectral parts are all open. For 4.1 that means the KU Tate spectrum, its Euler-inversion comparison and its T(1)-local vanishing. For 4.2 it means the Hopkins–Lurie norms and cardinalities, the bootstrap theorem and ∞-semiadditivity of Sp_T(n) and K(n)-local E_n-modules. Sections 4.3 and 4.4 have not begun either. Layers 0–2, which check conventions for supplied finite spectra, orientations and nilpotence, are untouched. The new height lemmas are general formal-group algebra, not Layer 1's specific checks. Layer 3 (the generalized Serre spectral sequence) and Layer 5 (TMF[1/N] → TMF(N) as a faithful GL₂(ℤ/Nℤ)-Galois extension) are also untouched.

## The frontier

- **Raw KU Tate spectrum (4.1).** Show that π₀((KU_p^∧)^tC_p) is the ring already built. This needs the completed KU Euler-inversion identification through the inverse Thom tower. Tau Ceti's point-set symmetric spectra do not carry stable homotopy groups, so this step waits on the supplier spectral infrastructure.
- **T(1)-local vanishing of that Tate spectrum.** First establish K(1)-locality of KU_p^∧ from the Adams splitting (BordismFormalGroups F3) and E(n)-locality (F6.5). Then apply telescopic Tate vanishing from GeneralAlgebraicKTheoryPartII §4.24.
- **Dimension of BC_p in K(n)-local E_n-modules.** The rank p^n is now proved algebraically. What remains is to identify E_n^0(BC_p) with E_n^0⟦z⟧ ⧸ [p](z) and to prove the residue-homology dimension lemma. This needs Morava E-theory at every height (gap:all-height-morava-realization in EllipticCohomology).
- **Hopkins–Lurie higher norms (4.2).** Prove the Beck–Chevalley lemma, then build the inductive canonical norms and cardinalities. This rests on Kan extensions from BordismFormalGroups F6.5 and coherent mates from EnhancedDerivedSheaves E3. Every main theorem depends on it.
- **Generalized Serre filtration (Layer 3).** Filter by the preimages of the base's skeleta and keep the full monodromy. This needs the filtered-spectrum spectral sequences and strong convergence of StableHomotopyKTheory §§7.21–7.24.
