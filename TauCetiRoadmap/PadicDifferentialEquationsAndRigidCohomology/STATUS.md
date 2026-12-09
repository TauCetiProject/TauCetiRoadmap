<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RD.0","remaining":"Robba topologies and Frobenius lifts, Kedlaya's rings Gamma, Bezout theory, dagger algebras, Serre's theorem over R[t] and non-flat base change","state":"partial"},{"id":"Layer RD.1","remaining":"differential modules over annuli, twisted polynomials, generic radii and breaks, and all Frobenius-module and slope targets","state":"partial"},{"id":"Layer RD.2","state":"untouched"},{"id":"Layer RD.3","state":"untouched"},{"id":"Layer RD.4","state":"untouched"},{"id":"Layer RD.5","state":"untouched"},{"id":"Layer RD.6","state":"untouched"},{"id":"Layer RD.7","state":"untouched"}],"readme_sha":"7a354b27b5ea0b60b3b1521e80ff59009da3dfcc28660f489d3bef3dbc4db085","roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PadicDifferentialEquationsAndRigidCohomology

This file documents the status of the PadicDifferentialEquationsAndRigidCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The work so far is at the bottom of the build. In Layer RD.1, Katz's cyclic-vector theorem (§§RD.1.3–RD.1.5) is complete. In Layer RD.0, the Robba, bounded Robba and Amice rings exist with their Gauss norms, and two commutative-algebra targets are done or nearly done: unimodular vectors (§RD.0.56) and finite free resolutions (§RD.0.55). The rest of RD.0 and RD.1 is open, as are the analytic topologies, Frobenius lifts, slopes and differential radii. Nothing has landed for Layers RD.2–RD.7.

### Named results

- **Katz's cyclic-vector theorem, local form**: over a local ring with `(n−1)!` invertible, take a parameter `x` with `x′ = 1` in the maximal ideal. Then Katz's explicit candidate built from any basis is a cyclic vector ([`isCyclicVector_katzCandidate_of_mem_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.isCyclicVector_katzCandidate_of_mem_maximalIdeal)).
- **Katz's cyclic-vector theorem, global form**: take more than `n(n−1)` parameters whose pairwise differences are units. The determinants of the iterates of their candidates generate the unit ideal, so the loci where the candidates are cyclic cover the spectrum ([`span_det_pow_apply_katzCandidate_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.span_det_pow_apply_katzCandidate_eq_top)).
- **Horrocks' theorem with Quillen patching**: over an integral domain, a unimodular vector of polynomials with a monic entry can be carried to its vector of constant terms by an invertible matrix ([`unimodularEquiv_C_eval_zero_of_monic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Patching.html#TauCeti.unimodularEquiv_C_eval_zero_of_monic)). This is §RD.0.56(a).
- **Unimodular extension and stably free modules**: a commutative ring has the unimodular extension property exactly when every finite stably free module over it is free ([`hasUnimodularExtension_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Extension.html#TauCeti.hasUnimodularExtension_iff)). This is §RD.0.56(b), Lang XXI.3.6.
- **`R^bd = R ∩ E`**: an element of the Amice ring comes from the bounded Robba ring exactly when its series converges on some annulus `r < |t| < 1` ([`mem_range_boundedToAmice`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice.html#TauCeti.RobbaRing.mem_range_boundedToAmice)). This is part (c) of §RD.0.26.

### Notable definitions and infrastructure

- **The [Robba ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing)**: the union of its annular subalgebras `A(r,1)`, together with its [bounded subring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing.bounded), its integral subring and the [Amice ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice.html#TauCeti.AmiceRing). It works over a complete ultrametric normed coefficient ring. Its Gauss norm is [submultiplicative](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.laurentGaussNorm_addRingConvolution_le). Every later differential and Frobenius module lives over these carriers.
- **[Convolution rings](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/InfiniteSum/ConvolutionRing.html#TauCeti.IsConvolutionRing)**: a single framework that turns a module of two-sided coefficient families with convergent convolution into a commutative algebra. The Robba ring, the Amice ring and the two-sided restricted series `A⟨X, X⁻¹⟩` are all built through it. The extracted declaration list here is incomplete, so some of its API may be missing from this account.
- **[Finite free resolutions](https://taucetiproject.org/docs/TauCeti/Algebra/Module/FiniteFreeResolution/Basic.html#TauCeti.Module.HasFiniteFreeResolution)**: the resolutions come with two-out-of-three, Schanuel's lemma and flat base change. A finite projective module has one [exactly when it is stably free](https://taucetiproject.org/docs/TauCeti/Algebra/Module/FiniteFreeResolution/Basic.html#TauCeti.Module.hasFiniteFreeResolution_iff_isStablyFree). Together with §RD.0.56, this is the algebraic half of the rigid-analytic Quillen–Suslin theorem.

### Roadmap coverage

Layer RD.0 is partial.
- **Done:** §RD.0.56 entirely.
- **Partly done:**
  - §RD.0.1: the carriers and their convolution products are in place, but not the valuation-field structure on the Amice ring.
  - §RD.0.26: only part (c) has landed.
  - §RD.0.55: parts (a), (b) and the flat half of (c) are done. The non-flat base change in (c) and Serre's theorem over `R[t]` in (d) are missing.
- **Not begun:** the topologies (§§RD.0.2–RD.0.5), Frobenius lifts, Kedlaya's analytic rings `Γ`, the Bézout and closed-ideal theory, and dagger algebras.

Layer RD.1 is partial.
- **Done:** §§RD.1.3–RD.1.5 (Katz's candidate, determinant criterion and theorem), plus the bare notion of a cyclic vector.
- **Not begun:** differential modules over annuli (§RD.1.1), twisted polynomials (§RD.1.2), radii, breaks and every Frobenius-module target.

Layers RD.2 through RD.7 are untouched.

## The frontier

- **Serre's theorem over `R[t]` (§RD.0.55(d)) and non-flat base change (§RD.0.55(c), second case)**: these are the two missing pieces of §RD.0.55. Both feed directly into step 3 of the rigid Quillen–Suslin proof, and the resolution API they need is now in place.
- **Rigid-analytic Quillen–Suslin (§RD.3.27)**: with §RD.0.56 done and §RD.0.55 nearly done, the remaining inputs are analytic. They are distinguished coordinates over a rank-one valued field (§RD.3.26), Weierstrass preparation and division for restricted power series, and dagger algebras from AdicSpacesPartIV.
- **Differential modules over annuli and the Robba ring (§RD.1.1)**: now that the carriers exist, the next step is to put the derivation `d/dt` on them (§RD.0.36) and define `∇`-modules. Katz's theorem then applies to them directly, and with §RD.1.2 it gives the twisted-polynomial presentations needed for radii.
- **Topologies on the Robba ring (§RD.0.2)**: Fréchet charts on each `A(r,1)` and the inductive-limit topology on their union, which need LocallyAnalyticDistributions Layer 0. The submultiplicative Gauss norms are the first ingredient.
- **The rest of §RD.0.26**: `R^int` as a henselian discrete valuation ring with residue field `k((t))`. The roadmap routes this through Kedlaya's analytic rings (§RD.0.25, §RD.0.8), none of which has started.
