<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RD.0","remaining":"Robba LF topology, weak topology and Frobenius lifts, Kedlaya's rings Gamma, Bezout theory, Omega^1 = R dt, dagger algebras, Serre's theorem over R[t]","state":"partial"},{"id":"Layer RD.1","remaining":"nabla-modules over annuli and R, Newton polygons of twisted polynomials, cyclic vectors over F_rho, radii and breaks, all Frobenius-module and slope targets","state":"partial"},{"id":"Layer RD.2","state":"untouched"},{"id":"Layer RD.3","state":"untouched"},{"id":"Layer RD.4","state":"untouched"},{"id":"Layer RD.5","state":"untouched"},{"id":"Layer RD.6","state":"untouched"},{"id":"Layer RD.7","state":"untouched"}],"readme_sha":"73ee816b3756b3f55c55f19896f49313209ac1ea26711b99d68bd8291597d7f5","roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: PadicDifferentialEquationsAndRigidCohomology

This file documents the status of the PadicDifferentialEquationsAndRigidCohomology roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in the two foundational layers. In Layer RD.1, Katz's cyclic-vector theorem is complete. Twisted polynomials are complete except for Newton polygons, and the general linear algebra of differential modules, up to the Yoneda description of `Ext¹`, is now in place. In Layer RD.0 the coefficient carriers exist, including the Amice field, along with the open-annulus Fréchet charts, the derivation `d/dt`, and most of the finite-free-resolution and unimodular algebra. Frobenius lifts, Kedlaya's rings, radii and slopes have not begun, and neither has anything in Layers RD.2–RD.7.

### Named results

- **Katz's cyclic-vector theorem** — over a local ring with `(n−1)!` invertible, Katz's explicit candidate is a cyclic vector ([`isCyclicVector_katzCandidate_of_mem_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.isCyclicVector_katzCandidate_of_mem_maximalIdeal)).
- **The cyclic presentation of a differential module** — a cyclic vector of rank `n` identifies the module with `R{T}/R{T}P` for a unique monic `P` of degree `n` ([`twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsCyclicVector.twistedQuotientEquiv)), and over a differential field of characteristic zero with nonzero derivation every finite-dimensional module has one ([`exists_twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsDifferentialModuleMap.exists_twistedQuotientEquiv)).
- **Extensions are classified by `H¹` of the internal Hom** — every extension with projective quotient lives on `W × V` with some class `φ`, and two classes give equivalent extensions exactly when they differ by a coboundary of `Hom(V, W)` ([`exists_linearEquiv_extensionMap_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.exists_linearEquiv_extensionMap_iff)). For finite projective `V`, the coboundary can equally be taken in `V^∨ ⊗ W` ([`exists_linearEquiv_extensionMap_iff_mem_range_tensorMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.exists_linearEquiv_extensionMap_iff_mem_range_tensorMap)).
- **The cokernel of `d/dt` on the Robba ring** — in characteristic zero, a Robba series is a derivative exactly when its `t⁻¹` coefficient vanishes, so `t⁻¹` spans the cokernel ([`exists_derivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.exists_derivative_eq_iff)).
- **Horrocks' theorem with Quillen patching** — over an integral domain, a unimodular vector of polynomials with a monic entry is equivalent to its vector of constant terms ([`unimodularEquiv_C_eval_zero_of_monic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Unimodular/Patching.html#TauCeti.unimodularEquiv_C_eval_zero_of_monic)).

### Notable definitions and infrastructure

- **The [Robba ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing) and its relatives.** These include the bounded and integral subrings and the [Amice ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Basic.html#TauCeti.AmiceRing), which over a discretely valued field is a field with a multiplicative Gauss norm. The bounded Robba ring is exactly the Robba series lying in the Amice ring ([`mem_range_boundedToAmice`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Basic.html#TauCeti.RobbaRing.mem_range_boundedToAmice)). The [derivation `d/dt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.derivative) is defined on all of them and satisfies the Gauss bound `|f′|_ρ ≤ ρ⁻¹|f|_ρ`.
- **The [open-annulus Fréchet chart](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/OpenAnnulus.html#TauCeti.OpenAnnulusRing) `A(r,1)`** is complete and Hausdorff, and it is the projective limit of the closed-annulus Banach algebras.
- **Tensor products, duals, internal Hom and base change of differential modules**, over an arbitrary differential ring ([`tensor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.tensor), [`dual`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.dual), [`baseChange`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.baseChange)). Their structure maps are horizontal, and the horizontal elements of the Hom are exactly the morphisms.

### Roadmap coverage

**Layer RD.0 is partial.**
- **Done:** §RD.0.1 and §RD.0.56.
- **Partly done:**
  - §RD.0.2: only the charts on `(r,1)`.
  - §RD.0.26: only part (c).
  - §RD.0.36: everything except continuity, `Ω¹ = R dt` and the Frobenius chain rule.
  - §RD.0.55: everything except non-flat base change and Serre's theorem over `R[t]`.
- **Not begun:** the weak topology, Frobenius lifts, Kedlaya's rings `Γ`, the Bézout theory and dagger algebras.

**Layer RD.1 is partial.**
- **Done:** §§RD.1.3–RD.1.5.
- **Partly done:**
  - §RD.1.1: the general API is in place, namely tensor, dual, Hom, base change, the [horizontal kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/Horizontal.html#TauCeti.IsDifferentialModuleMap.horizontal) and `Ext¹` via `H¹`. The annulus and Robba-ring parts are missing: modules on `A[r,1)` modulo shrinking, freeness and saturation over `R`.
  - §RD.1.2: everything except Newton polygons. The opposite-ring identification also does not yet match duals.
  - §RD.1.7: the field statement exists, but not over `F_ρ` or annulus fraction fields.
- **Not begun:** spectral norms, radii, breaks, and all Frobenius-module and slope targets.

**Layers RD.2–RD.7 are untouched.**

## The frontier

- **Newton polygons of twisted polynomials (rest of §RD.1.2)**: the lower convex hull of `(−i, v(aᵢ))`, with additivity for slopes below `−log|∂|_F`. Christol–Dwork (§RD.1.9) and Robba's factorisation (§RD.1.10) need it.
- **`∇`-modules over annuli and the Robba ring (rest of §RD.1.1)**: the general algebra is done and `d/dt` exists on the carriers. What remains is specialising to these rings, the equivalence with modules on `A[r,1)` modulo shrinking, and the nonsplit unipotent example. Freeness over `R` waits on the Bézout theory (§RD.0.29–RD.0.30).
- **Duals and the opposite ring (§RD.1.2)**: both the dual differential module and `R{T}ᵒᵖ ≅ R{T}` for `−∂` now exist, but the correspondence between them has not been stated.
- **The Robba inductive-limit topology (rest of §RD.0.2)**: this is the locally convex inductive limit over the charts `A(r,1)`, together with charts on general intervals and discs. Continuity of `d/dt` (§RD.0.36) waits on it.
- **Frobenius lifts on the integral Amice ring (§§RD.0.3–RD.0.5)**: these need the weak topology on `O_E` first. Every Frobenius-module target in RD.1 waits on them.
