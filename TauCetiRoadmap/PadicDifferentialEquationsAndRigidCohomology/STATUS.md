<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RD.0","remaining":"Robba topologies and Frobenius lifts, Kedlaya's rings Gamma, Bezout theory, d/dt on the carriers, dagger algebras, Serre's theorem over R[t] and non-flat base change","state":"partial"},{"id":"Layer RD.1","remaining":"differential modules over annuli, Newton polygons of twisted polynomials, cyclic vectors over F_rho, generic radii and breaks, and all Frobenius-module and slope targets","state":"partial"},{"id":"Layer RD.2","state":"untouched"},{"id":"Layer RD.3","state":"untouched"},{"id":"Layer RD.4","state":"untouched"},{"id":"Layer RD.5","state":"untouched"},{"id":"Layer RD.6","state":"untouched"},{"id":"Layer RD.7","state":"untouched"}],"readme_sha":"37a5e3d3474e203f0bbede25973c2c36edc93d3419b02a5b36831ad7c4b2b156","roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: PadicDifferentialEquationsAndRigidCohomology

This file documents the status of the PadicDifferentialEquationsAndRigidCohomology roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in the two foundational layers. In Layer RD.1, Katz's cyclic-vector theorem (§§RD.1.3–RD.1.5) is complete, and so is most of the twisted-polynomial ring with its cyclic presentations (§RD.1.2). In Layer RD.0, the Robba, bounded Robba and Amice rings exist, and the unimodular-vector and finite-free-resolution algebra (§§RD.0.55–RD.0.56) is done or nearly done. Radii, slopes, Frobenius modules, the analytic topologies and all of Layers RD.2–RD.7 have not begun.

### Named results

- **Katz's cyclic-vector theorem** — over a local ring with `(n−1)!` invertible, Katz's explicit candidate is a cyclic vector ([`isCyclicVector_katzCandidate_of_mem_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.isCyclicVector_katzCandidate_of_mem_maximalIdeal)). In the global form, more than `n(n−1)` translates have cyclic loci covering the spectrum ([`span_det_pow_apply_katzCandidate_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.span_det_pow_apply_katzCandidate_eq_top)).
- **The cyclic presentation of a differential module** — a cyclic vector of rank `n` identifies the module with `R{T}/R{T}P` for a unique monic `P` of degree `n` ([`twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsCyclicVector.twistedQuotientEquiv)). Over a differential field of characteristic zero with nonzero derivation, every finite-dimensional module has such a presentation ([`exists_twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsDifferentialModuleMap.exists_twistedQuotientEquiv)).
- **Horrocks' theorem with Quillen patching** — over an integral domain, an invertible matrix carries a unimodular vector of polynomials with a monic entry to its vector of constant terms ([`unimodularEquiv_C_eval_zero_of_monic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Patching.html#TauCeti.unimodularEquiv_C_eval_zero_of_monic)). This is §RD.0.56(a).
- **Unimodular extension and stably free modules** — a commutative ring has the unimodular extension property exactly when every finite stably free module over it is free ([`hasUnimodularExtension_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Extension.html#TauCeti.hasUnimodularExtension_iff)). This is §RD.0.56(b).
- **`R^bd = R ∩ E`** — an element of the Amice ring comes from the bounded Robba ring exactly when its series converges on some annulus `r < |t| < 1` ([`mem_range_boundedToAmice`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice.html#TauCeti.RobbaRing.mem_range_boundedToAmice)).

### Notable definitions and infrastructure

- **The [Robba ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing)**, built as the union of its annular subalgebras through a general framework of [convolution rings](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/InfiniteSum/ConvolutionRing.html#TauCeti.IsConvolutionRing), together with its bounded subring and the [Amice ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice.html#TauCeti.AmiceRing). Every later differential and Frobenius module lives over these carriers.
- **The ring of [twisted polynomials](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.TwistedPolynomial)** `R{T}`, with `T·a = a·T + a′`, makes a differential module into a left `R{T}`-module. The cyclic-presentation results are proved for general Ore extensions `R[X; σ, δ]`, and the twisted-polynomial version specialises them. The Newton-polygon theory of §§RD.1.9–RD.1.10 will be built on this ring.
- **[Finite free resolutions](https://taucetiproject.org/docs/TauCeti/Algebra/Module/FiniteFreeResolution/Basic.html#TauCeti.Module.HasFiniteFreeResolution)**, with two-out-of-three, Schanuel's lemma, flat base change and the [equivalence with stable freeness](https://taucetiproject.org/docs/TauCeti/Algebra/Module/FiniteFreeResolution/Basic.html#TauCeti.Module.hasFiniteFreeResolution_iff_isStablyFree) for finite projective modules. With §RD.0.56, these form the algebraic half of the rigid-analytic Quillen–Suslin theorem.

### Roadmap coverage

**Layer RD.0 is partial.**
- **Done:** §RD.0.56.
- **Partly done:**
  - §RD.0.1: the carriers exist, but the Amice ring has no valuation-field structure yet.
  - §RD.0.26: only part (c).
  - §RD.0.55: everything except non-flat base change and Serre's theorem over `R[t]`.
- **Not begun:** the topologies, Frobenius lifts, Kedlaya's rings `Γ`, the Bézout theory, the derivation `d/dt` (§RD.0.36) and dagger algebras.

**Layer RD.1 is partial.**
- **Done:** §§RD.1.3–RD.1.5.
- **Partly done:**
  - §RD.1.2: everything except Newton polygons of twisted polynomials and the opposite-ring identification.
  - §RD.1.7: the general differential-field statement exists, but `F_ρ` and annulus fraction fields have not been covered.
- **Not begun:** differential modules over annuli (§RD.1.1), spectral norms, generic radii, breaks, and every Frobenius-module and slope target.

**Layers RD.2 through RD.7 are untouched.**

## The frontier

- **Differential modules over annuli and the Robba ring (§RD.1.1)**: first the derivation `d/dt` has to be put on the RD.0 carriers (§RD.0.36), and then `∇`-modules can be defined over them. Once `F_ρ` and the annulus fraction fields carry `d/dt`, §RD.1.7 should follow directly from the general field presentation.
- **Newton polygons of twisted polynomials (rest of §RD.1.2)**: this needs the lower convex hull of `(−i, v(aᵢ))` over a normed differential field, with its additivity range, plus `F{T}^op` as the twisted ring for `−∂`. It is the entry point to Christol–Dwork (§RD.1.9) and Robba's factorisation (§RD.1.10).
- **Serre's theorem over `R[t]` and non-flat base change (§RD.0.55(c)–(d))**: these are the last pieces of §RD.0.55, and both feed into the rigid Quillen–Suslin proof.
- **Rigid-analytic Quillen–Suslin (§RD.3.27)**: the remaining inputs are analytic: distinguished coordinates (§RD.3.26), Weierstrass preparation and division for restricted power series, and dagger algebras from AdicSpacesPartIV.
- **Topologies on the Robba ring (§RD.0.2)**: this needs Fréchet charts on each annulus ring and the inductive-limit topology on their union, which depend on LocallyAnalyticDistributions Layer 0.
