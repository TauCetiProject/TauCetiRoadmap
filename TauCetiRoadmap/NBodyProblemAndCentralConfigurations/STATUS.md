<!--tauceti-status:v1 {"roadmap":"NBodyProblemAndCentralConfigurations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"define angularMomentumSq and centreOfMass; prove Sundman's inequality (2.4) and total collapse (2.5)","state":"partial"},{"id":"Layer 3","remaining":"centreOfMass and IsCentralConfiguration (D.4), then homothetic and homographic solutions, the variational characterisation, the simplex and Moulton","state":"untouched"},{"id":"Layer 4","remaining":"amended potential and restricted field (D.5), the five equilibria, the Routh criterion, collinear spectra, instability","state":"untouched"}],"readme_sha":"a665d95997daa837f5156d93a5300b08d9d8538d3b1704a35e12f1c5dafa221b","roadmap":"NBodyProblemAndCentralConfigurations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: NBodyProblemAndCentralConfigurations

This file documents the status of the NBodyProblemAndCentralConfigurations roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the three conservation laws) is done. Layer 2 is partial: the Lagrange–Jacobi identity, negative energy of bounded motions and the virial theorem are proved, but Sundman's inequality and total collapse are not. Layers 3 and 4 (central configurations and the Lagrange points) have not begun.

### Named results

- **The Lagrange–Jacobi identity** — along a solution, the virial `Σ mⱼ ⟨xⱼ − c, vⱼ⟩` about any origin `c` has derivative `2T − U`, for arbitrary real masses. With the derivative `2 Σ mⱼ ⟨xⱼ, vⱼ⟩` of the moment of inertia, this gives `Ï = 4T − 2U` ([`IsSolutionOn.hasDerivWithinAt_sum_mul_inner_sub`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/LagrangeJacobi.html#TauCeti.NBody.IsSolutionOn.hasDerivWithinAt_sum_mul_inner_sub)).
- **Bounded motions have negative energy** — a solution on `[0, ∞)` with total momentum `0` and bounded mutual distances has negative energy. The masses need only be nonnegative with two of them positive, which is weaker than the README's hypothesis that all masses are positive ([`IsSolutionOn.energy_neg_of_bounded`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/LagrangeJacobi.html#TauCeti.NBody.IsSolutionOn.energy_neg_of_bounded)).
- **The virial theorem** — if the virial stays bounded on `[0, ∞)`, the time average of the kinetic energy tends to minus the energy, and the existence of the average is part of the conclusion ([`IsSolutionOn.tendsto_average_kineticEnergy`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Virial.html#TauCeti.NBody.IsSolutionOn.tendsto_average_kineticEnergy)). An iff version characterises the limit by `τ⁻¹ J(τ) → 0` ([`tendsto_average_kineticEnergy_iff`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Virial.html#TauCeti.NBody.IsSolutionOn.tendsto_average_kineticEnergy_iff)).
- **The classical first integrals** — momentum, energy and angular momentum are all conserved on an interval, for arbitrary real masses in any real inner product space. Angular momentum is stated as an antisymmetric bilinear form, so the result holds in every dimension ([`energy_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.energy_eq), [`angularMomentum_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.angularMomentum_eq)).
- **Euler's identity** — `Σ mⱼ ⟨xⱼ − c, aⱼ⟩ = −U` about every origin `c`. This is the homogeneity that drives Lagrange–Jacobi, and it will also give the central-configuration constant ([`sum_mul_inner_sub_newtonAccel`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.sum_mul_inner_sub_newtonAccel)).

### Notable definitions and infrastructure

- **Solutions on a set of times** use derivatives within the set and require the configuration to be collision-free at each time. This is what allows statements on `[0, ∞)` and `[t₀, t₁)` ([`IsSolutionOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.IsSolutionOn)).
- **The moment of inertia** `I = Σ mⱼ ‖xⱼ‖²`, taken about the origin with no factor `½`, together with its derivative along any curve ([`inertia`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.inertia)). It is the quantity that both 2.2 and the planned total-collapse argument control.
- **The integrated Lagrange–Jacobi identity** `∫ₐᵇ T = J(b) − J(a) − (b − a)H` turns the derivative identity into statements about time averages ([`IsSolutionOn.integral_kineticEnergy_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Virial.html#TauCeti.NBody.IsSolutionOn.integral_kineticEnergy_eq)).

### Roadmap coverage

Layer 1 (1.1–1.3) is done. Layer 2 is partial: 2.1, 2.2 and 2.3 are done, while 2.4 (Sundman's inequality) and 2.5 (total collapse) are not. A search of the tree finds no Sundman statement and no squared angular momentum `angularMomentumSq`. In the design note, D.2 now lacks only `centreOfMass` and `angularMomentumSq`, D.3 is done, and D.4 (`IsCentralConfiguration`) and D.5 (the amended potential and restricted field) have not started. Layers 3 and 4 are untouched. The tree has nothing on homothetic or homographic solutions, the simplex or Moulton theorems, or the five Lagrange points.

## The frontier

- **Sundman's inequality (2.4)**: define `|C|²` without a basis and prove `|C|² + J² ≤ 2IT` for nonnegative masses. The README's route, through an orthonormal basis of the span of the positions and velocities, needs nothing beyond what is already in place.
- **Total collapse (2.5)**: requires 2.4, plus the reduction to the centre-of-mass frame (and so a `centreOfMass` definition) and the README's repaired argument with a decreasing quantity. Lagrange–Jacobi and the conservation laws it uses are already available.
- **Central configurations (D.4, then 3.1)**: define the centre of mass and `IsCentralConfiguration`, prove `lam · I_c = U` from Euler's identity, and then construct the homothetic solutions.
- **The restricted problem (D.5, 4.1–4.3)**: this is independent of Layers 1–3 apart from conventions, and could start now from the amended potential. The instability statements of 4.4 wait on LyapunovStabilityOfODEs' instability theorem for an eigenvalue with positive real part.
