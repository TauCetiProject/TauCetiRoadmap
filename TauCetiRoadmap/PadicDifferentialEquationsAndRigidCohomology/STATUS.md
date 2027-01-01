<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RD.0","remaining":"Robba inductive-limit topology, Frobenius substitution and lifts, Kedlaya's rings Gamma, Bezout theory, Omega^1 = R dt, dagger algebras, Serre over R[t]","state":"partial"},{"id":"Layer RD.1","remaining":"nabla-modules over annuli and R, Christol-Dwork from the Newton polygon, Robba factorisation, radii and breaks, sigma-modules over Robba-type rings","state":"partial"},{"id":"Layer RD.2","remaining":"the logarithmic Robba ring with Frobenius and N, slope filtration, local monodromy, ramification breaks; only RD.2.15 and annulus-level RD.2.29 exist","state":"partial"},{"id":"Layer RD.3","state":"untouched"},{"id":"Layer RD.4","state":"untouched"},{"id":"Layer RD.5","state":"untouched"},{"id":"Layer RD.6","state":"untouched"},{"id":"Layer RD.7","state":"untouched"}],"readme_sha":"a2be6a92eec15be69ffd256bcc75287be561cadbc8e5fe425dda886d87126ff8","roadmap":"PadicDifferentialEquationsAndRigidCohomology","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: PadicDifferentialEquationsAndRigidCohomology

This file documents the status of the PadicDifferentialEquationsAndRigidCohomology roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two foundational layers are partial. Layer RD.1 now has Katz's cyclic-vector theorem, the linear algebra of differential modules up to `Ext¹`, twisted polynomials with their Newton polygons, and the spectral norm with the Christol–Dwork matrix formula. Layer RD.0 has the coefficient rings, their annulus charts and the weak topology on the Amice ring, but no Frobenius lifts. Layer RD.2 has only its residue and antiderivative lemmas, and Layers RD.3–RD.7 have not begun.

### Named results

- **Katz's cyclic-vector theorem** — over a local ring with `(n−1)!` invertible, Katz's explicit candidate is a cyclic vector ([`isCyclicVector_katzCandidate_of_mem_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/KatzCyclicVector.html#TauCeti.isCyclicVector_katzCandidate_of_mem_maximalIdeal)).
- **The Christol–Dwork matrix formula for the spectral norm** — for a nonzero differential module over a complete nonarchimedean field, the spectral norm of `D` is `max(|∂|_{F,sp}, limsup_s |D_s|^{1/s})`, with `D_s` the matrix of `Dˢ` in any basis ([`gelfandRadius_eq_max_limsup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/SpectralNorm.html#TauCeti.IsDifferentialModuleMap.gelfandRadius_eq_max_limsup)).
- **Additivity of Newton slopes of twisted polynomials** — if `v(∂a) ≥ v(a) + κ`, the slopes above `−κ` of a product of Ore polynomials are those of the factors, with multiplicity ([`filter_newtonSlopes_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NewtonPolygon/OreExtension.html#TauCeti.OreExtension.filter_newtonSlopes_mul)). Slopes are negated relative to the README's `(−i, v(aᵢ))` convention.
- **The cyclic presentation of a differential module** — a cyclic vector of rank `n` identifies the module with `R{T}/R{T}P` for a unique monic `P` of degree `n` ([`twistedQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TwistedPolynomial.html#TauCeti.IsCyclicVector.twistedQuotientEquiv)).
- **Extensions are classified by `H¹` of the internal Hom** — two extension classes give equivalent extensions exactly when they differ by a coboundary of `Hom(V, W)` ([`exists_linearEquiv_extensionMap_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.exists_linearEquiv_extensionMap_iff)).

### Notable definitions and infrastructure

- **The [Robba ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing) and its relatives**: the bounded and integral subrings and the Amice ring, all with `d/dt`. They come with `R^bd = R^int[1/π]` and a cokernel of `d/dt` spanned by `t⁻¹` ([`exists_derivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Derivative.html#TauCeti.RobbaRing.exists_derivative_eq_iff)).
- **The [weak topology](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/WeakTopology.html#TauCeti.WeakAmiceRing) on the Amice ring.** It is a complete, Hausdorff ring topology in which Laurent polynomials are dense and `t` is topologically nilpotent. Frobenius substitution needs it to converge.
- **Tensor products, duals, internal Hom and base change of differential modules** over any differential ring ([`tensor`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/TensorHom.html#TauCeti.IsDifferentialModuleMap.tensor)), with horizontal structure maps.

### Roadmap coverage

**Layer RD.0 is partial.**
- **Done:** §RD.0.1; §RD.0.3, the weak topology, including `R^int/πR^int ≅ k((t))` ([`RobbaRing.quotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Reduction.html#TauCeti.RobbaRing.quotientEquiv)); and §RD.0.56.
- **Partly done:** §RD.0.2, where only the open-annulus charts `A(r,1)` exist; §RD.0.26 (c); §RD.0.36, which lacks continuity, `Ω¹ = R dt` and the chain rule; §RD.0.46, where only the boundary estimate for `u = t^q + πf` exists; and §RD.0.55, which lacks non-flat base change and Serre's theorem over `R[t]`.
- **Not begun:** the Robba inductive-limit topology, Frobenius substitution and lifts (§§RD.0.4–RD.0.5), Kedlaya's rings `Γ`, the Bézout theory and dagger algebras. The tree's [extended Robba ring of ramified Witt vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/RobbaRing/Basic.html#TauCeti.RamifiedWittVector.ExtendedRobbaRing) may cover part of §RD.0.54; this is unchecked.

**Layer RD.1 is partial.**
- **Done:** §§RD.1.3–RD.1.5.
- **Partly done:**
  - §RD.1.2: done except matching the opposite ring with duals.
  - §RD.1.8: done except base change to a larger field.
  - §RD.1.1: the general API exists, but not the annulus and Robba-ring parts.
  - §RD.1.7: only the field statement.
  - §RD.1.23: only the Witt-vector check.
- **Not begun:** Christol–Dwork from the Newton polygon (§RD.1.9), Robba's factorisation, radii and breaks, and `σ`-modules over Robba-type rings.

**Layer RD.2 is partial.** The residues and antiderivatives of §RD.2.15 exist for the Robba ring over any complete field of characteristic zero. The logarithmic antiderivatives of §RD.2.29 exist on each annulus ([`derivativeAdjoinLog_surjective`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/LogarithmicPrimitive.html#TauCeti.LaurentOn.derivativeAdjoinLog_surjective)), without the Frobenius and monodromy operator of §RD.2.28. The slope filtration and local monodromy have not begun.

**Layers RD.3–RD.7 are untouched.**

## The frontier

- **Christol–Dwork from the Newton polygon (§RD.1.9).** Both inputs now exist: the matrix formula and slope additivity. What remains is comparing the recursion for `Dˢ` on a cyclic basis with the polygon of `P`. Robba's factorisation (§RD.1.10) follows, via a Hensel lemma.
- **Frobenius substitution (§§RD.0.4–RD.0.5).** The weak topology is in place, along with the uniqueness principle for weakly continuous homomorphisms ([`ringHom_ext`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/WeakTopology.html#TauCeti.WeakAmiceRing.ringHom_ext)). Missing are the convergence of `Σ σ_K(aᵢ)uⁱ`, the lift `σ` itself, and the norm identity of §RD.0.46.
- **Generic radii (§RD.1.11) and the rest of §RD.1.8.** These need scalar extension of the spectral norm and the fields `F_ρ` with `d/dt`, which the index does not show.
- **`∇`-modules over annuli and the Robba ring (rest of §RD.1.1).** Over the Amice field there is already a nonsplit logarithmic extension with an unbounded solution ([`not_hasBoundedSolutions_logDifferential`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/GenericSolution.html#TauCeti.AmiceField.not_hasBoundedSolutions_logDifferential)). The README's Robba-ring example `D e₂ = e₁/t` is still unstated. Freeness over `R` waits on the Bézout theory.
- **The Robba inductive-limit topology (rest of §RD.0.2).** Continuity of `d/dt` waits on this limit of the charts `A(r,1)`.
