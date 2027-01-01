<!--tauceti-status:v1 {"roadmap":"EllipticCurvePeriodsAndModularParametrizations","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4 identification with periods of ω; realComponentCount as the number of topological components of E(ℝ)","state":"partial"},{"id":"Layer 2","remaining":"semi-global prefactor and base change of Ω (§2.5), |∫ω∧ω̄| form of the complex period, isogeny lattices and Néron multiplier (§2.7)","state":"partial"},{"id":"Layer 3","remaining":"Hasse–Weil comparison, convex IsContinuation, analytic rank and leading coefficient, regulators, BSD factor, analytic Ш, conjectures over K","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"cd9ef2bc4d4fcda0cdceedc3efb3c9893f352f9303e05bf233a24581561a2196","roadmap":"EllipticCurvePeriodsAndModularParametrizations","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: EllipticCurvePeriodsAndModularParametrizations

This file documents the status of the EllipticCurvePeriodsAndModularParametrizations roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the complex period lattice) is nearly complete. Layer 2's global period is now finished over ℚ, where it is the classical real period of the Néron lattice. Over a general number field it still lacks the semi-global defect, base change and the isogeny comparison. Layer 3 has its convergence input and the Euler product with nonvanishing, but none of its named invariants. Layers 4 and 5 have not begun.

### Named results

- **The global period over ℚ** — for an elliptic curve over ℚ, Ω(E/ℚ) is the real period of a global minimal equation (the LMFDB `real_period`), and equals the number of real components times the least positive real period of the Néron lattice ([`WeierstrassCurve.globalPeriod_eq_minimalRealPeriod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Rat.html#WeierstrassCurve.globalPeriod_eq_minimalRealPeriod), [`WeierstrassCurve.globalPeriod_eq_realComponentCount_mul_leastPositiveRealPeriod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Rat.html#WeierstrassCurve.globalPeriod_eq_realComponentCount_mul_leastPositiveRealPeriod)).
- **Invariance of the global period** — over a number field, Ω(E/K) does not change under a change of variables, because the product of the local periods scales by exactly |N_{K/ℚ}(u)| even though individual periods do not ([`WeierstrassCurve.globalPeriod_smul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Global.html#WeierstrassCurve.globalPeriod_smul), [`WeierstrassCurve.prod_localPeriod_smul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Local.html#WeierstrassCurve.prod_localPeriod_smul)).
- **Minimality detected by the global period** — for an integral equation, Ω(E/K) is at least the product of the local periods, with equality exactly when the equation is globally minimal ([`WeierstrassCurve.globalPeriod_eq_prod_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Global.html#WeierstrassCurve.globalPeriod_eq_prod_iff)). Over ℚ the same test reads off the lattice: the globally minimal equations are those whose period lattice is the Néron lattice ([`WeierstrassCurve.periodLattice_eq_neronLattice_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/NeronLattice.html#WeierstrassCurve.periodLattice_eq_neronLattice_iff)).
- **The real period counts the real components** — for a curve over ℝ, the integral real period 2∫ dx/√Ψ₂Sq(x) equals the number of real components times the least positive real period of the lattice ([`WeierstrassCurve.realPeriod_eq_realComponentCount_mul_leastPositiveRealPeriod`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Integral.html#WeierstrassCurve.realPeriod_eq_realComponentCount_mul_leastPositiveRealPeriod)).
- **The Euler product of the elliptic L-series** — over a number field, L(E, s) = ∏_𝔭 f_𝔭(N𝔭⁻ˢ)⁻¹ on Re s > 3/2, so it does not vanish there ([`WeierstrassCurve.LSeries_eq_tprod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/EulerProduct.html#WeierstrassCurve.LSeries_eq_tprod), [`WeierstrassCurve.LSeries_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/EulerProduct.html#WeierstrassCurve.LSeries_ne_zero)).

### Notable definitions and infrastructure

- **Local and global periods** ([`WeierstrassCurve.localPeriod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Local.html#WeierstrassCurve.localPeriod), [`WeierstrassCurve.globalPeriod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Global.html#WeierstrassCurve.globalPeriod)). The global period corrects the product of the local periods by the twelfth root of |N(Δ)|/N(𝔇_{E/K}). It is the Ω that Layer 3's BSD factor will use.
- **The Néron lattice** of a curve over ℚ ([`WeierstrassCurve.neronLattice`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/NeronLattice.html#WeierstrassCurve.neronLattice)) is the period lattice of the reduced minimal model and an isomorphism invariant. Layer 5's Faltings-height formula will measure its covolume.
- **Euler-product data from local power series** ([`TauCeti.EulerProductData.ofLocalPowerSeries`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticDirichletSeries/EulerProduct/OfLocalPowerSeries.html#TauCeti.EulerProductData.ofLocalPowerSeries)) builds a multiplicative function on ideals from one power series per prime.

### Roadmap coverage

**Layer 1 is partial.** §§1.1–1.3, 1.5 and almost all of §1.6 are done. Two things remain. §1.4, the identification with the periods of ω, has nothing in the index. And `realComponentCount` is still tied to E(ℝ) only algebraically, through its 2-torsion, not as a count of topological components.

**Layer 2 is partial.** §§2.1–2.4 are done, apart from identifying the complex local period with |∫ω∧ω̄|, which waits on the Arakelov roadmap. §2.6 is done. §2.5 has positivity, invariance, the comparison with the product of local periods and the identification over ℚ. It lacks the semi-global prefactor N𝔭^k and the global base-change formula, although local periods have base-change laws. §2.7 has nothing.

**Layer 3 is partial.** §3.1 is done. §3.2 is done except for the comparison with the Hasse–Weil L-function. A general continuation predicate ([`LSeries.IsContinuationOn`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Continuation.html#LSeries.IsContinuationOn)) with finite vanishing order partly serves §3.3. It asks for connected domains, not the convex ones the roadmap requires. §§3.4–3.7 are absent: there is no analytic rank or leading coefficient for a continuation, no normalised regulator, BSD factor over K, analytic order of Ш or conjecture over K.

**Layers 4 and 5 are untouched.** The index has no modular degree, Manin constant, congruence modulus or Faltings height.

## The frontier

- **Analytic rank and leading coefficient (§3.4).** Define both for a continuation and prove them independent of it, and the coefficient real. Nonvanishing on Re s > 3/2 and finite order already exist. Independence needs the convex-domain uniqueness of §3.3.
- **The semi-global prefactor and base change of Ω (§2.5).** This needs the prefactor N𝔭^k from the obstruction exponent of EllipticCurves 4.5a, and the count of real and complex places of L above each place of K.
- **The BSD factor and analytic Ш over K (§§3.5–3.6).** The global period is ready. These also need the normalised regulator and §3.4's leading coefficient.
- **Identification with the periods of ω (§1.4).** This depends on ModularCurvesPartII's normalized-differential contract.
- **Isogenies and lattices (§2.7).** The inclusion αΛ ⊆ Λ′ with index deg ψ and the covolume law are open. The Néron multiplier also needs the Néron mapping property.
