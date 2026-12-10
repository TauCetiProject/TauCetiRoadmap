<!--tauceti-status:v1 {"roadmap":"NBodyProblemAndCentralConfigurations","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"define inertia and angularMomentumSq; prove Lagrange–Jacobi, Sundman's inequality, negative energy of bounded motions, the virial theorem, total collapse","state":"untouched"},{"id":"Layer 3","remaining":"centre of mass and IsCentralConfiguration (D.4), then homothetic and homographic solutions, the variational characterisation, the simplex and Moulton","state":"untouched"},{"id":"Layer 4","remaining":"amended potential and restricted field (D.5), the five equilibria, the Routh criterion, collinear spectra, instability","state":"untouched"}],"readme_sha":"a665d95997daa837f5156d93a5300b08d9d8538d3b1704a35e12f1c5dafa221b","roadmap":"NBodyProblemAndCentralConfigurations","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: NBodyProblemAndCentralConfigurations

This file documents the status of the NBodyProblemAndCentralConfigurations roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: momentum, energy and angular momentum are all proved to be conserved along solutions, for arbitrary real masses in any real inner product space. Layers 2–4 (Sundman's inequality and total collapse, central configurations, Lagrange points) have not begun. Part of the design note is also missing, namely the centre of mass, the moment of inertia and the squared angular momentum.

### Named results

- **Conservation of momentum**: along a solution on an interval the total momentum is constant, and the first moment `Σ mⱼ xⱼ` moves on a line at that velocity, so the centre of mass moves uniformly ([`totalMomentum_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.totalMomentum_eq)).
- **Conservation of energy**: the energy `T − U` of a solution is constant on an interval ([`energy_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.energy_eq)).
- **Conservation of angular momentum**: the angular momentum is constant on an interval, and it is stated as an antisymmetric bilinear form, so the theorem holds in every dimension ([`angularMomentum_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.angularMomentum_eq)).
- **Euler's identity for the force function**: `Σ mⱼ ⟨xⱼ, aⱼ⟩ = −U` for every configuration and about every origin. This is the homogeneity that the Lagrange–Jacobi identity and the central-configuration constant will rest on ([`sum_mul_inner_newtonAccel`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.sum_mul_inner_newtonAccel)).

### Notable definitions and infrastructure

- **Solutions of Newton's equations** on an arbitrary set of times use derivatives within the set and require no collisions at each time. This lets later statements work on `[0, ∞)` and `[t₀, t₁)` ([`IsSolutionOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.IsSolutionOn)). The design note's separate collision-free predicate is folded into this definition rather than given a name of its own.
- **The Newtonian acceleration and force function** follow the design note's conventions, with the `i = j` term vanishing through the junk value. Their derivative relation, that the force on a body is the gradient of `U`, is what made energy conservation go through ([`newtonAccel`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.newtonAccel), [`forceFunction`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.forceFunction)).
- **The derivative of the norm** of a curve or map into a real inner product space, away from the origin, is what lets the inverse distances in `U` be differentiated along a motion ([`HasFDerivAt.norm`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FDeriv/Norm.html#HasFDerivAt.norm)).

### Roadmap coverage

Layer 1 (1.1–1.3) is done. In the design note, D.2 is partial: the acceleration, force function, kinetic energy, energy, total momentum, angular-momentum form and both identities (pairwise cancellation and Euler) are in place, but `centreOfMass`, `inertia` and `angularMomentumSq` are not. D.3 is done. D.4 (central configurations) and D.5 (the restricted problem) are untouched. Layers 2, 3 and 4 are untouched: none of the Lagrange–Jacobi identity, Sundman's inequality, the homothetic solutions, the simplex and Moulton theorems, or the five Lagrange points has landed.

## The frontier

- **The Lagrange–Jacobi identity (2.1)**: define the moment of inertia and show `Ï = 4T − 2U` along a solution. Euler's identity is already proved, so the remaining work is mainly differentiating `I` and the virial `Σ mⱼ ⟨xⱼ, vⱼ⟩`.
- **Sundman's inequality (2.4)**: define `|C|²` basis-free and prove `|C|² + J² ≤ 2IT` for nonnegative masses. This is pure inequality work on an orthonormal basis of a finite-dimensional span and does not depend on 2.1, so it can proceed in parallel.
- **Bounded motions and the virial theorem (2.2, 2.3)**: once 2.1 is in place, both follow from it together with momentum and energy conservation. 2.2 also needs the centre of mass and a barrier comparison, and 2.3 needs the fundamental theorem of calculus.
- **Total collapse (2.5)**: requires 2.1 and 2.4, as well as the README's reduction to the centre-of-mass frame and its repaired monotone-quantity argument.
- **Central configurations and the Lagrange points (Layers 3–4)**: Layer 3 first needs the centre of mass and `IsCentralConfiguration` (D.4). Layer 4 is independent of Layers 1–3 apart from conventions and could start now from the amended potential (D.5). Its instability statements (4.4) wait on LyapunovStabilityOfODEs' instability theorem from an eigenvalue with positive real part.
