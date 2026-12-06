<!--tauceti-status:v1 {"roadmap":"ChromaticHomotopyTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the KU Tate spectrum and its pi_0 identification, T(1)-local vanishing, higher norms and semiadditivity (4.2), and 4.3-4.4","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"be3b4bec188955869d411198e755155c41bc2a4925d449387cc2b976d2ba9d28","roadmap":"ChromaticHomotopyTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ChromaticHomotopyTheory

This file documents the status of the ChromaticHomotopyTheory roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is done and nothing has yet been proved about spectra. The only work so far is the commutative-algebra step of Layer 4.1: the computation that should give the ring ℚ_p(ζ_p) as π₀ of the raw KU Tate spectrum. The norms, semiadditivity, the four main theorems, the generalized Serre filtration and the full-level Galois extensions have not begun.

### Named results

- **The p-adic cyclotomic Tate ring** — inverting X in ℤ_p⟦X⟧ ⧸ ((1+X)^p − 1) gives the field ℚ_p(ζ_p), with X going to ζ_p − 1. This is the target of Layer 4.1's π₀ identification, but so far only as a statement about rings ([`awayQuotientEquivCyclotomicField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/CyclotomicAway.html#TauCeti.awayQuotientEquivCyclotomicField)).
- **Its general form over complete rings** — if O is complete for an ideal containing p, then inverting X in O⟦X⟧ ⧸ ((1+X)^p − 1) adjoins a root of Φ_p to O[1/p]. This is the Weierstrass-preparation argument from the roadmap's proof route ([`awayQuotientEquivAdjoinRootCyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Weierstrass/CyclotomicAway.html#TauCeti.awayQuotientEquivAdjoinRootCyclotomic)).
- **Cyclotomic extensions as quotients** — when Φ_n is irreducible over K, K[X] ⧸ (Φ_n) is isomorphic to the n-th cyclotomic extension, with the adjoined root sent to a primitive root of unity ([`adjoinRootCyclotomicEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Irreducible.html#IsPrimitiveRoot.adjoinRootCyclotomicEquiv)).

### Notable definitions and infrastructure

- **ℚ_p as ℤ_p with p inverted.** Inverting p in ℤ_p already gives ℚ_p ([`isLocalization_away_p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FractionField.html#PadicInt.isLocalization_away_p)), so "invert p" and "pass to the fraction field" can be used interchangeably in the Tate calculation.
- **Units at cyclotomic roots.** At a root z of Φ_{p^(k+1)} in any commutative ring, z − 1 is a unit exactly when p is ([`isUnit_sub_one_iff_of_isRoot_cyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Roots.html#Polynomial.isUnit_sub_one_iff_of_isRoot_cyclotomic)). This is the reason inverting the Euler class z also inverts p.

### Roadmap coverage

Layer 4 is partial in the weakest sense. Only the algebraic identification in 4.1 has landed. Section 4.1's spectral statements are open: the Tate spectrum of KU_p^∧ with trivial C_p-action, the Euler-inversion comparison, and the T(1)-local vanishing. So are 4.2 (Hopkins–Lurie norms and ∞-semiadditivity of Sp_T(n) and K(n)-local E_n-modules), 4.3 (the sharp connectivity bound m = n+1) and 4.4 (the weak-ring height criterion). Layers 0–2, which pin conventions for the finite spectra, orientations and nilpotence results supplied by other roadmaps, are untouched here. So are Layer 3 (the generalized Serre spectral sequence) and Layer 5 (TMF[1/N] → TMF(N) as a faithful GL₂(ℤ/Nℤ)-Galois extension).

## The frontier

- **Raw KU Tate spectrum (4.1).** Show that π₀((KU_p^∧)^tC_p) is the ring already built. This needs the completed KU Euler-inversion identification through the inverse Thom tower, and the comparison with the uncompleted formula from StableHomotopyKTheoryPartII §7.2. As the README notes, Tau Ceti's point-set symmetric spectra do not carry stable homotopy groups, so this step depends on the supplier spectral infrastructure.
- **T(1)-local vanishing of that Tate spectrum.** First establish that KU_p^∧ is K(1)-local, using the Adams splitting from BordismFormalGroups F3 and E(n)-locality from F6.5. Then apply telescopic Tate vanishing from GeneralAlgebraicKTheoryPartII §4.24.
- **Layers 0–2 convention checks.** These are small worked examples (Spanier–Whitehead duals of S/p, the X+Y+XY law of KU, types of S_(p) and S/p) against the supplier contracts. They can be done as soon as those contracts are available.
- **Generalized Serre filtration (Layer 3).** Filter by the preimages of the base's skeleta and keep the full monodromy. This needs the filtered-spectrum spectral sequences and strong convergence of StableHomotopyKTheory §§7.21–7.24.
- **Hopkins–Lurie higher norms (4.2).** Prove the Beck–Chevalley lemma, then build the inductive canonical norms and cardinalities. This rests on Kan extensions from BordismFormalGroups F6.5 and coherent mates from EnhancedDerivedSheaves E3. Every main theorem depends on it.
