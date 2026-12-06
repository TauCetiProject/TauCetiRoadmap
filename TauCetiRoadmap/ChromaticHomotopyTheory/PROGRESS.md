# Progress log: ChromaticHomotopyTheory

An append-only record of what landed on the ChromaticHomotopyTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"cac1084c0334286abe1280a475ba5decc3dc1b57","prs":[53384],"roadmap":"ChromaticHomotopyTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## ChromaticHomotopyTheory: 2026-12-05 to 2026-12-05 (`cac1084` to `2b41f50`)

The first work on this roadmap is the commutative algebra behind its raw Tate computation in Layer 4.1. Inverting X in ℤ_p⟦X⟧ ⧸ ((1+X)^p − 1) gives the cyclotomic field ℚ_p(ζ_p), with the class of X going to ζ_p − 1 ([`awayQuotientEquivCyclotomicField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/CyclotomicAway.html#TauCeti.awayQuotientEquivCyclotomicField)). This is the ring the roadmap expects as π₀ of the C_p-Tate spectrum of p-complete K-theory. It comes from a more general isomorphism ([`awayQuotientEquivAdjoinRootCyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Weierstrass/CyclotomicAway.html#TauCeti.awayQuotientEquivAdjoinRootCyclotomic)): for any ring O that is complete for an ideal containing p, the same localization adjoins a root of Φ_p to O[1/p] (TauCeti#53384).

The supporting lemmas are about cyclotomic polynomials and p-adic integers. When Φ_n is irreducible, K[X] ⧸ (Φ_n) is the n-th cyclotomic extension ([`adjoinRootCyclotomicEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Irreducible.html#IsPrimitiveRoot.adjoinRootCyclotomicEquiv)), and ℚ_p is the localization of ℤ_p away from p ([`isLocalization_away_p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FractionField.html#PadicInt.isLocalization_away_p)). At a root z of Φ_{p^(k+1)} in any commutative ring, z − 1 divides p, and z − 1 is a unit exactly when p is ([`isUnit_sub_one_iff_of_isRoot_cyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Roots.html#Polynomial.isUnit_sub_one_iff_of_isRoot_cyclotomic)).

No spectra appear yet. The Tate spectrum, the Euler-inversion identification of its π₀ with this ring, and its T(1)-local vanishing are all still open, as are the other layers.
