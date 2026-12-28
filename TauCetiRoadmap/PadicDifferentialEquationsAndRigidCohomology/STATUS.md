<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RD.0","remaining":"Robba inductive-limit and weak topologies, Frobenius lifts and substitution, Kedlaya's rings Gamma, Bezout theory, Omega^1 = R dt, dagger algebras, Serre over R[t]","state":"partial"},{"id":"Layer RD.1","remaining":"nabla-modules over annuli and R, Newton polygons of twisted polynomials, spectral norms, radii and breaks, sigma-modules over Robba-type rings and slopes","state":"partial"},{"id":"Layer RD.2","state":"untouched"},{"id":"Layer RD.3","state":"untouched"},{"id":"Layer RD.4","state":"untouched"},{"id":"Layer RD.5","state":"untouched"},{"id":"Layer RD.6","state":"untouched"},{"id":"Layer RD.7","state":"untouched"}],"readme_sha":"a2be6a92eec15be69ffd256bcc75287be561cadbc8e5fe425dda886d87126ff8","roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: PadicDifferentialEquationsAndRigidCohomology

This file documents the status of the PadicDifferentialEquationsAndRigidCohomology roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in the two foundational layers, and both are partial. In Layer RD.1, Katz's cyclic-vector theorem is complete, and so is the general linear algebra of differential modules up to `Ext¹`. In Layer RD.0 the coefficient carriers are done, and their analytic structure has started: the open-annulus charts, `d/dt`, and a first Frobenius estimate. Frobenius lifts, Kedlaya's rings, radii and slopes have not begun, and nothing has landed in Layers RD.2–RD.7.

### Named results

- **Katz's cyclic-vector theorem** — over a local ring with `(n−1)!` invertible, Katz's explicit candidate is a cyclic vector ([`isCyclicVector_katzCandidate_of_mem_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.isCyclicVector_katzCandidate_of_mem_maximalIdeal)).
- **The cyclic presentation of a differential module** — a cyclic vector of rank `n` identifies the module with `R{T}/R{T}P` for a unique monic `P` of degree `n` ([`twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsCyclicVector.twistedQuotientEquiv)). Over a differential field of characteristic zero with nonzero derivation, every finite-dimensional module has such a presentation ([`exists_twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsDifferentialModuleMap.exists_twistedQuotientEquiv)).
- **Extensions are classified by `H¹` of the internal Hom** — two extension classes give equivalent extensions exactly when they differ by a coboundary of `Hom(V, W)` ([`exists_linearEquiv_extensionMap_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.exists_linearEquiv_extensionMap_iff)).
- **The cokernel of `d/dt` on the Robba ring** — in characteristic zero, a Robba series is a derivative exactly when its `t⁻¹` coefficient vanishes ([`exists_derivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.exists_derivative_eq_iff)).
- **The bounded Robba ring is the integral one with `π` inverted** — inverting a nonzero constant of norm below one turns `R^int` into `R^bd` ([`isLocalizationAway_bounded`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Localization.html#TauCeti.RobbaRing.isLocalizationAway_bounded)) and `O_E` into `E` ([`AmiceRing.isLocalizationAway`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Localization.html#TauCeti.AmiceRing.isLocalizationAway)).

### Notable definitions and infrastructure

- **The [Robba ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing) and its relatives.** These are the bounded and integral subrings and the Amice ring, which over a discretely valued field is a field with a multiplicative Gauss norm. All of them carry [`d/dt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.derivative) with the bound `|f′|_ρ ≤ ρ⁻¹|f|_ρ`.
- **The [open-annulus Fréchet chart](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/OpenAnnulus.html#TauCeti.OpenAnnulusRing) `A(r,1)`.** It is complete and is the projective limit of the closed-annulus Banach algebras.
- **Tensor products, duals, internal Hom and base change of differential modules**, over an arbitrary differential ring ([`tensor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.tensor), [`dual`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.dual)). Their structure maps are horizontal.

### Roadmap coverage

**Layer RD.0 is partial.**
- **Done:** §RD.0.1, now including `R^bd = R^int[1/π]` and `E = O_E[1/π]`, and §RD.0.56, Horrocks' theorem with Quillen patching.
- **Partly done:**
  - §RD.0.2: only the charts on `(r,1)`.
  - §RD.0.26: only part (c).
  - §RD.0.36: everything except continuity, `Ω¹ = R dt` and the Frobenius chain rule.
  - §RD.0.46: only its first step. Near the boundary, a lift `u = t^q + πf` has `|u|_s = s^q` and `|u/t^q − 1|_s < 1` ([`eventually_laurentGaussNorm_eq_zpow_…_of_sub_eq_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Frobenius.html#TauCeti.RobbaRing.eventually_laurentGaussNorm_eq_zpow_and_monomial_mul_sub_one_lt_one_of_sub_eq_smul)). The cyclotomic lift also has a sharp radius criterion.
  - §RD.0.55: everything except non-flat base change and Serre's theorem over `R[t]`.
- **Not begun:** the Robba inductive-limit topology, the weak topology, Frobenius lifts on `O_E`, Kedlaya's rings `Γ`, the Bézout theory and dagger algebras.

**Layer RD.1 is partial.**
- **Done:** §§RD.1.3–RD.1.5.
- **Partly done:**
  - §RD.1.1: the general API is in place. The annulus and Robba-ring parts are missing.
  - §RD.1.2: everything except Newton polygons and matching the opposite ring with duals.
  - §RD.1.7: only the field statement.
  - §RD.1.23: only the README's Witt-vector check. A one-dimensional isocrystal over an algebraically closed field is isomorphic to exactly one standard one ([`existsUnique_nonempty_standardOneDimIsocrystal_equiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/WittVector.html#WittVector.existsUnique_nonempty_standardOneDimIsocrystal_equiv)).
- **Not begun:** spectral norms, radii and breaks, and `σ`-modules over the Robba-type rings together with their slopes.

**Layers RD.2–RD.7 are untouched.**

## The frontier

- **Newton polygons of twisted polynomials (rest of §RD.1.2).** This is the lower convex hull of `(−i, v(aᵢ))`. Christol–Dwork (§RD.1.9) and Robba's factorisation (§RD.1.10) need it.
- **`∇`-modules over annuli and the Robba ring (rest of §RD.1.1).** The algebra is general and `d/dt` exists on every carrier. Combined with the cokernel computation, the nonsplit unipotent example should be a short step. Freeness over `R` waits on the Bézout theory (§§RD.0.29–RD.0.30).
- **Frobenius substitution (rest of §RD.0.46).** The boundary estimate on `u` exists. Still missing are `σ` itself on `R^bd`, `E` and `R` and the norm identity `|σ(f)|_{ρ^{1/q}} = |f|_ρ`. They wait on weak convergence (§RD.0.4) and the Robba inductive-limit topology.
- **The Robba inductive-limit topology (rest of §RD.0.2).** This is the locally convex limit over the charts `A(r,1)`, plus charts on general intervals and discs. Continuity of `d/dt` (§RD.0.36) waits on it.
- **Frobenius modules over the coefficient rings (§§RD.1.21, RD.1.27).** Over a field, the tree already has standard blocks `D(s,r)` with their universal property ([`standardBlockHomEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/StandardBlock.html#TauCeti.FiniteIsocrystal.standardBlockHomEquiv)), as well as the twisted-norm formula for iterating `c·φ`. `σ`-modules over `R^int`, `R^bd`, `R` and `E` are still missing, and they need the Frobenius lifts first.
