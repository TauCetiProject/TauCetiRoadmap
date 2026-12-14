<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RD.0","remaining":"Robba LF topology, weak topology and Frobenius lifts, Kedlaya's rings Gamma, Bezout theory, Omega^1 = R dt, dagger algebras, Serre's theorem over R[t]","state":"partial"},{"id":"Layer RD.1","remaining":"differential modules over annuli, Newton polygons of twisted polynomials, cyclic vectors over F_rho, radii and breaks, all Frobenius-module and slope targets","state":"partial"},{"id":"Layer RD.2","state":"untouched"},{"id":"Layer RD.3","state":"untouched"},{"id":"Layer RD.4","state":"untouched"},{"id":"Layer RD.5","state":"untouched"},{"id":"Layer RD.6","state":"untouched"},{"id":"Layer RD.7","state":"untouched"}],"readme_sha":"d25c3a8be5111b74f9c87214c81c20745bddd3ff9596ed03d9b955205ef81369","roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: PadicDifferentialEquationsAndRigidCohomology

This file documents the status of the PadicDifferentialEquationsAndRigidCohomology roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** So far all the work is in the two foundational layers. In Layer RD.1, Katz's cyclic-vector theorem is complete, and twisted polynomials and cyclic presentations are complete except for Newton polygons. In Layer RD.0, the coefficient carriers are in place, including the Amice field. So are the open-annulus Fréchet charts, the derivation `d/dt` and most of the finite-free-resolution and unimodular algebra. Frobenius lifts, Kedlaya's rings, radii and slopes have not begun, and neither has any of Layers RD.2–RD.7.

### Named results

- **Katz's cyclic-vector theorem** — over a local ring with `(n−1)!` invertible, Katz's explicit candidate is a cyclic vector ([`isCyclicVector_katzCandidate_of_mem_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.isCyclicVector_katzCandidate_of_mem_maximalIdeal)). In the global form, more than `n(n−1)` translates have cyclic loci that cover the spectrum ([`span_det_pow_apply_katzCandidate_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.span_det_pow_apply_katzCandidate_eq_top)).
- **The cyclic presentation of a differential module** — a cyclic vector of rank `n` identifies the module with `R{T}/R{T}P` for a unique monic `P` of degree `n` ([`twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsCyclicVector.twistedQuotientEquiv)). Over a differential field of characteristic zero with nonzero derivation, every finite-dimensional module has such a presentation ([`exists_twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsDifferentialModuleMap.exists_twistedQuotientEquiv)).
- **The cokernel of `d/dt` on the Robba ring** — in characteristic zero, a Robba series is a derivative exactly when its `t⁻¹` coefficient vanishes, so `t⁻¹` spans the cokernel ([`exists_derivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.exists_derivative_eq_iff)).
- **Horrocks' theorem with Quillen patching** — over an integral domain, a unimodular vector of polynomials with a monic entry is equivalent to its vector of constant terms ([`unimodularEquiv_C_eval_zero_of_monic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Patching.html#TauCeti.unimodularEquiv_C_eval_zero_of_monic)). A ring has the unimodular extension property exactly when its finite stably free modules are free ([`hasUnimodularExtension_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Extension.html#TauCeti.hasUnimodularExtension_iff)).
- **`R^bd = R ∩ E`** — an element of the Amice ring comes from the bounded Robba ring exactly when its series converges on some annulus `r < |t| < 1` ([`mem_range_boundedToAmice`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Basic.html#TauCeti.RobbaRing.mem_range_boundedToAmice)).

### Notable definitions and infrastructure

- **The [Robba ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing) and its relatives.** These include the bounded and integral subrings and the [Amice ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Basic.html#TauCeti.AmiceRing). Over a discretely valued field the Amice ring is [a field](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Field.html#TauCeti.AmiceRing.isField) with a multiplicative Gauss norm. The [derivation `d/dt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.derivative) is defined on all of them and satisfies the Gauss bound `|f′|_ρ ≤ ρ⁻¹|f|_ρ`.
- **The [open-annulus Fréchet chart](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/OpenAnnulus.html#TauCeti.OpenAnnulusRing) `A(r,1)`** is complete and Hausdorff, with its topology generated by the compact-window Gauss seminorms. It is the projective limit of the closed-annulus Banach algebras, and the Robba ring's inductive-limit topology will be assembled from these charts.
- **[The opposite of the twisted polynomial ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.TwistedPolynomial.opRingEquiv)** is identified with `R{T}` for `−∂` by a map that preserves degrees and monic operators. Robba's factorisation (§RD.1.10) divides in both rings.

### Roadmap coverage

**Layer RD.0 is partial.**
- **Done:** §RD.0.1 and §RD.0.56.
- **Partly done:**
  - §RD.0.2: only the charts on `(r,1)`. The Robba inductive-limit topology and the charts on general intervals and discs are missing.
  - §RD.0.26: only part (c).
  - §RD.0.36: everything except continuity, `Ω¹ = R dt` and the Frobenius chain rule.
  - §RD.0.55: everything except non-flat base change and Serre's theorem over `R[t]`.
- **Not begun:** the weak topology, Frobenius lifts, Kedlaya's rings `Γ`, the Bézout theory and dagger algebras.

**Layer RD.1 is partial.**
- **Done:** §§RD.1.3–RD.1.5.
- **Partly done:**
  - §RD.1.2: everything except Newton polygons of twisted polynomials. The opposite-ring identification is also not yet linked to duals of differential modules.
  - §RD.1.7: the field statement exists, but not yet over `F_ρ` or over annulus fraction fields.
- **Not begun:** `∇`-modules over annuli (§RD.1.1), spectral norms, radii, breaks, and all Frobenius-module and slope targets.

**Layers RD.2–RD.7 are untouched.**

## The frontier

- **Newton polygons of twisted polynomials (rest of §RD.1.2)**: this needs the lower convex hull of `(−i, v(aᵢ))` over a normed differential field, with additivity for slopes below `−log|∂|_F`. Christol–Dwork (§RD.1.9) and Robba's factorisation (§RD.1.10) start from it.
- **Differential modules over annuli and the Robba ring (§RD.1.1)**: `d/dt` exists on the carriers, so `∇`-modules over them can be defined. Once `F_ρ` and the annulus fraction fields carry `d/dt`, §RD.1.7 should follow directly from the general field presentation.
- **The Robba inductive-limit topology (rest of §RD.0.2)**: what remains is the locally convex inductive limit over the charts `A(r,1)`, which depends on LocallyAnalyticDistributions Layer 0, together with charts on general intervals and discs. Continuity of `d/dt` (§RD.0.36) waits on this.
- **Serre's theorem over `R[t]` and non-flat base change (§RD.0.55(c)–(d))**: these are the last pieces of §RD.0.55, and both feed the rigid Quillen–Suslin proof (§RD.3.27).
- **Frobenius lifts on the integral Amice ring (§§RD.0.3–RD.0.5)**: these need the weak topology on `O_E` first. Every Frobenius-module target in RD.1 waits on them.
