<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RD.0","remaining":"Robba LF topology, weak topology and Frobenius lifts, Kedlaya's rings Gamma, Bezout theory, Omega^1 = R dt, dagger algebras, Serre's theorem over R[t]","state":"partial"},{"id":"Layer RD.1","remaining":"differential modules over annuli, Newton polygons of twisted polynomials, cyclic vectors over F_rho, radii and breaks, all Frobenius-module and slope targets","state":"partial"},{"id":"Layer RD.2","state":"untouched"},{"id":"Layer RD.3","state":"untouched"},{"id":"Layer RD.4","state":"untouched"},{"id":"Layer RD.5","state":"untouched"},{"id":"Layer RD.6","state":"untouched"},{"id":"Layer RD.7","state":"untouched"}],"readme_sha":"3ee5977ca2dd29b5feddc07b51c80cf97f2b9bdb5dc3a29ba6e74036e6c86f93","roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: PadicDifferentialEquationsAndRigidCohomology

This file documents the status of the PadicDifferentialEquationsAndRigidCohomology roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in the two foundational layers. In Layer RD.1, Katz's cyclic-vector theorem is complete, and so is most of the theory of twisted polynomials and cyclic presentations. In Layer RD.0, the coefficient carriers are in place, including the Amice field. The open-annulus Fréchet charts, the derivation `d/dt` and the finite-free-resolution and unimodular algebra are done or nearly done. Frobenius lifts, Kedlaya's rings, radii, slopes and all of Layers RD.2–RD.7 have not begun.

### Named results

- **Katz's cyclic-vector theorem** — over a local ring with `(n−1)!` invertible, Katz's explicit candidate is a cyclic vector ([`isCyclicVector_katzCandidate_of_mem_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.isCyclicVector_katzCandidate_of_mem_maximalIdeal)). In the global form, more than `n(n−1)` translates have cyclic loci that cover the spectrum ([`span_det_pow_apply_katzCandidate_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.span_det_pow_apply_katzCandidate_eq_top)).
- **The cyclic presentation of a differential module** — a cyclic vector of rank `n` identifies the module with `R{T}/R{T}P` for a unique monic `P` of degree `n` ([`twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsCyclicVector.twistedQuotientEquiv)). Over a differential field of characteristic zero with nonzero derivation, every finite-dimensional module has one ([`exists_twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsDifferentialModuleMap.exists_twistedQuotientEquiv)).
- **The cokernel of `d/dt` on the Robba ring** — in characteristic zero, a Robba series is a derivative exactly when its `t⁻¹` coefficient vanishes, so `t⁻¹` spans the cokernel ([`exists_derivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.exists_derivative_eq_iff)).
- **Horrocks' theorem with Quillen patching** — over an integral domain, a unimodular vector of polynomials with a monic entry is equivalent to its vector of constant terms ([`unimodularEquiv_C_eval_zero_of_monic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Patching.html#TauCeti.unimodularEquiv_C_eval_zero_of_monic)). A ring has the unimodular extension property exactly when its finite stably free modules are free ([`hasUnimodularExtension_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Extension.html#TauCeti.hasUnimodularExtension_iff)).
- **`R^bd = R ∩ E`** — an element of the Amice ring comes from the bounded Robba ring exactly when its series converges on some annulus `r < |t| < 1` ([`mem_range_boundedToAmice`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Basic.html#TauCeti.RobbaRing.mem_range_boundedToAmice)).

### Notable definitions and infrastructure

- **The [Robba ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing) and its relatives.** These include the bounded and integral subrings and the [Amice ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Basic.html#TauCeti.AmiceRing). Over a discretely valued field the Amice ring is [a field](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Field.html#TauCeti.AmiceRing.isField), with a multiplicative Gauss norm and valuation ring `O_E`.
- **The [open-annulus Fréchet chart](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/OpenAnnulus.html#TauCeti.OpenAnnulusRing) `A(r,1)`** is complete and Hausdorff, and its topology is generated by the compact-window Gauss seminorms. It embeds as the closed subspace of compatible families in the product of the closed-annulus Banach algebras. The Robba ring's inductive-limit topology will be built on these charts.
- **[The derivation `d/dt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.derivative)** is defined on the annular subalgebras and on the Robba, bounded Robba and Amice rings. It comes with the Gauss bound `|f′|_ρ ≤ ρ⁻¹|f|_ρ` and its kernel, the constants. This is what §RD.1.1 needs to define `∇`-modules over these rings.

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
  - §RD.1.2: everything except Newton polygons of twisted polynomials and the opposite-ring identification.
  - §RD.1.7: the field statement exists, but not yet over `F_ρ` or annulus fraction fields.
- **Not begun:** `∇`-modules over annuli (§RD.1.1), spectral norms, radii, breaks and all Frobenius-module and slope targets.

**Layers RD.2–RD.7 are untouched.**

## The frontier

- **Differential modules over annuli and the Robba ring (§RD.1.1)**: `d/dt` now exists on the carriers, so `∇`-modules over them can be defined. Once `F_ρ` and the annulus fraction fields carry `d/dt`, §RD.1.7 should follow directly from the general field presentation.
- **The Robba inductive-limit topology (rest of §RD.0.2)**: the charts `A(r,1)` are in place. What remains is the locally convex inductive limit over them, which depends on LocallyAnalyticDistributions Layer 0, together with charts on general intervals and discs. Continuity of `d/dt` (§RD.0.36) waits on this.
- **Newton polygons of twisted polynomials (rest of §RD.1.2)**: this needs the lower convex hull of `(−i, v(aᵢ))` over a normed differential field, together with `F{T}^op` as the twisted ring for `−∂`. Christol–Dwork (§RD.1.9) and Robba's factorisation (§RD.1.10) start from it.
- **Serre's theorem over `R[t]` and non-flat base change (§RD.0.55(c)–(d))**: these are the last pieces of §RD.0.55, and both feed the rigid Quillen–Suslin proof (§RD.3.27).
- **Frobenius lifts on the integral Amice ring (§§RD.0.3–RD.0.5)**: these need the weak topology on `O_E` first. Every Frobenius-module target in RD.1 waits on them.
