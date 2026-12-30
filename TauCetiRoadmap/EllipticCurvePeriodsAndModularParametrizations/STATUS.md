<!--tauceti-status:v1 {"roadmap":"EllipticCurvePeriodsAndModularParametrizations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4 identification with periods of ω; realComponentCount as the number of topological components of E(ℝ)","state":"partial"},{"id":"Layer 2","remaining":"global period over ℚ and globalPeriod_eq_neronLattice, semi-global defect, base change of Ω, |∫ω∧ω̄| form, isogeny lattices (§2.7)","state":"partial"},{"id":"Layer 3","remaining":"Hasse–Weil comparison, convex IsContinuation, analytic rank and leading coefficient, regulators, BSD factor, analytic Ш, conjectures","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"cd9ef2bc4d4fcda0cdceedc3efb3c9893f352f9303e05bf233a24581561a2196","roadmap":"EllipticCurvePeriodsAndModularParametrizations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: EllipticCurvePeriodsAndModularParametrizations

This file documents the status of the EllipticCurvePeriodsAndModularParametrizations roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the complex period lattice) is nearly complete. Layer 2 now has local periods at every infinite place and an invariant global period, but it lacks the identifications over ℚ and the isogeny comparison. Layer 3 has its convergence input and the Euler product with nonvanishing, but none of its named invariants. Layers 4 and 5 have not begun.

### Named results

- **Invariance of the global period** — under a change of variables, the global period Ω(E/K) of an elliptic equation over a number field does not change, so it is an invariant of the curve; for a globally minimal equation it is the product of the local periods ([`WeierstrassCurve.globalPeriod_smul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Global.html#WeierstrassCurve.globalPeriod_smul), [`WeierstrassCurve.globalPeriod_eq_prod_of_isGlobalMinimal`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Global.html#WeierstrassCurve.globalPeriod_eq_prod_of_isGlobalMinimal)).
- **The product formula for local periods** — a change of variables with scaling factor u multiplies the product of the local periods over all infinite places by |N_{K/ℚ}(u)|, though individual periods change differently ([`WeierstrassCurve.prod_localPeriod_smul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Local.html#WeierstrassCurve.prod_localPeriod_smul)).
- **The Euler product of the elliptic L-series** — over a number field, L(E, s) = ∏_𝔭 f_𝔭(N𝔭⁻ˢ)⁻¹ on Re s > 3/2, so it does not vanish there and is positive for real s ([`WeierstrassCurve.LSeries_eq_tprod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/EulerProduct.html#WeierstrassCurve.LSeries_eq_tprod), [`WeierstrassCurve.LSeries_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/EulerProduct.html#WeierstrassCurve.LSeries_ne_zero)).
- **The real period counts the real components** — for a curve over ℝ, the integral real period 2∫ dx/√Ψ₂Sq(x) equals the number of real components times the least positive real period of the lattice ([`WeierstrassCurve.realPeriod_eq_realComponentCount_mul_leastPositiveRealPeriod`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Integral.html#WeierstrassCurve.realPeriod_eq_realComponentCount_mul_leastPositiveRealPeriod)).
- **Global minimality is read off the lattice** — among integral equations for a curve over ℚ, the globally minimal ones are exactly those whose period lattice is the Néron lattice ([`WeierstrassCurve.periodLattice_eq_neronLattice_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/NeronLattice.html#WeierstrassCurve.periodLattice_eq_neronLattice_iff)).

### Notable definitions and infrastructure

- **Local and global periods** ([`WeierstrassCurve.localPeriod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Local.html#WeierstrassCurve.localPeriod), [`WeierstrassCurve.globalPeriod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Periods/Global.html#WeierstrassCurve.globalPeriod)). At a real place the local period is the component count times the least positive real period, and at a complex place it is twice the covolume. The global period corrects their product by the twelfth root of |N(Δ)|/N(𝔇_{E/K}). This is the Ω that Layer 3's BSD factor will use.
- **The Néron lattice** of a curve over ℚ ([`WeierstrassCurve.neronLattice`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/NeronLattice.html#WeierstrassCurve.neronLattice)) is the period lattice of the reduced minimal model and an isomorphism invariant. Layer 5's Faltings-height formula will measure it.
- **Euler-product data from local power series** ([`TauCeti.EulerProductData.ofLocalPowerSeries`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticDirichletSeries/EulerProduct/OfLocalPowerSeries.html#TauCeti.EulerProductData.ofLocalPowerSeries)) builds a multiplicative function on ideals from one power series per prime. The elliptic L-series became an Euler product this way.

### Roadmap coverage

**Layer 1 is partial.** §§1.1–1.3, 1.5 and almost all of §1.6 are done. Two things remain: §1.4, the identification with periods of ω, which has nothing in the index, and the proof that `realComponentCount` counts the topological components of E(ℝ), so far linked to E(ℝ) only algebraically.

**Layer 2 is partial.** §§2.1–2.4 are done, apart from the identification of the complex local period with |∫ω∧ω̄|, which depends on the Arakelov roadmap. §2.5 has positivity, invariance and the globally minimal case. Its semi-global defect factor, the identification over ℚ with the real period of the reduced minimal model ([`WeierstrassCurve.minimalRealPeriod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/RealPeriod.html#WeierstrassCurve.minimalRealPeriod) exists) and the global base-change formula are absent, although local periods have base-change laws. §2.6 lacks only `globalPeriod_eq_neronLattice`, and §2.7 has nothing.

**Layer 3 is partial.** §3.1 is done. §3.2 is done except the comparison with the Hasse–Weil L-function. A general L-series continuation predicate ([`LSeries.IsContinuationOn`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Continuation.html#LSeries.IsContinuationOn)), with uniqueness and finite vanishing order, partly serves §3.3. It asks for connected domains rather than the roadmap's convex ones. §§3.4–3.7 are absent: there is no analytic rank, leading coefficient, normalised regulator, BSD factor over K, analytic order of Ш or conjecture statement.

**Layers 4 and 5 are untouched.** The index has no modular degree, Manin constant or Faltings height.

## The frontier

- **The global period over ℚ (§§2.5–2.6).** The task is to prove that Ω(E/ℚ) is the real period of the reduced minimal model and equals count × least positive real period of the Néron lattice. The ingredients are all in place.
- **Analytic rank and leading coefficient (§3.4).** Nonvanishing on Re s > 3/2 is now proved, so the finite-order input is available. What remains is to define both for a continuation and prove them independent of it, and the coefficient real.
- **The semi-global prefactor and base change of Ω (§2.5).** This needs the obstruction exponent of EllipticCurves 4.5a and the place-splitting count over L/K.
- **Identification with the periods of ω (§1.4).** This depends on ModularCurvesPartII's normalized-differential contract.
- **Isogenies and lattices (§2.7).** The index statement αΛ ⊆ Λ′ and the covolume law are open. The Néron multiplier also needs the Néron mapping property, which nothing here addresses.
