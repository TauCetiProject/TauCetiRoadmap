<!--tauceti-status:v1 {"roadmap":"NBodyProblemAndCentralConfigurations","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"centreOfMass and IsCentralConfiguration (D.4), then homothetic and homographic solutions, the variational characterisation, the simplex and Moulton","state":"untouched"},{"id":"Layer 4","remaining":"amended potential and restricted field (D.5), the five equilibria, the Routh criterion, collinear spectra, instability","state":"untouched"}],"readme_sha":"a665d95997daa837f5156d93a5300b08d9d8538d3b1704a35e12f1c5dafa221b","roadmap":"NBodyProblemAndCentralConfigurations","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: NBodyProblemAndCentralConfigurations

This file documents the status of the NBodyProblemAndCentralConfigurations roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the three conservation laws, Lagrange–Jacobi and its consequences, Sundman's inequality and total collapse are all proved. Layers 3 and 4, on central configurations and the Lagrange points, have not begun.

### Named results

- **Total collapse (Sundman–Weierstrass)** — if a solution on `[t₀, t₁)` has moment of inertia tending to `0`, its angular momentum is `0`. It is proved for nonnegative masses, which is weaker than the README's positive masses, and an example with masses `1, −1` shows that signs cannot be allowed ([`IsSolutionOn.angularMomentum_eq_zero_of_inertia_tendsto_zero`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/TotalCollapse.html#TauCeti.NBody.IsSolutionOn.angularMomentum_eq_zero_of_inertia_tendsto_zero)).
- **Sundman's inequality** — for nonnegative masses, `|C|² + (Σ mⱼ ⟨xⱼ, vⱼ⟩)² ≤ 2IT`. This is the strong form, and the weak form `|C|² ≤ 2IT` is stated as well ([`sundman_inequality`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Sundman.html#TauCeti.NBody.sundman_inequality), [`angularMomentumSq_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Sundman.html#TauCeti.NBody.angularMomentumSq_le)).
- **The Lagrange–Jacobi identity** — along a solution the virial `Σ mⱼ ⟨xⱼ − c, vⱼ⟩` has derivative `2T − U` about any origin, for arbitrary real masses. Together with the derivative of the moment of inertia this gives `Ï = 4T − 2U` ([`IsSolutionOn.hasDerivWithinAt_sum_mul_inner_sub`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/LagrangeJacobi.html#TauCeti.NBody.IsSolutionOn.hasDerivWithinAt_sum_mul_inner_sub)).
- **The virial theorem and negative energy of bounded motions** — a bounded virial makes the time average of the kinetic energy tend to minus the energy, and the existence of the average is part of the conclusion. Bounded motions with zero momentum have negative energy, under nonnegative masses with two of them positive ([`IsSolutionOn.tendsto_average_kineticEnergy`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Virial.html#TauCeti.NBody.IsSolutionOn.tendsto_average_kineticEnergy), [`IsSolutionOn.energy_neg_of_bounded`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/LagrangeJacobi.html#TauCeti.NBody.IsSolutionOn.energy_neg_of_bounded)).
- **The classical first integrals** — momentum, energy and angular momentum (taken as an antisymmetric bilinear form) are conserved on an interval, for arbitrary real masses in any real inner product space ([`energy_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.energy_eq), [`angularMomentum_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.angularMomentum_eq)).

### Notable definitions and infrastructure

- **The squared angular momentum** `|C|²` is defined without a basis, as a double sum of inner products. In finite dimension it is identified with the squared norm of `Σ mⱼ xⱼ ∧ vⱼ`, and in an orthonormal basis with half the sum of squares of the angular-momentum matrix. It is conserved, and it vanishes exactly when the angular momentum form does ([`angularMomentumSq`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Sundman.html#TauCeti.NBody.angularMomentumSq)).
- **Solutions on a set of times** use derivatives within the set and are collision-free at every time. This is what makes statements on `[0, ∞)` and `[t₀, t₁)` possible ([`IsSolutionOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.IsSolutionOn)).
- **Euler's identity** `Σ mⱼ ⟨xⱼ − c, aⱼ⟩ = −U` about every origin drives Lagrange–Jacobi, and it is also what will give the central-configuration constant `lam · I_c = U` ([`sum_mul_inner_sub_newtonAccel`](https://taucetiproject.org/docs/TauCeti/Dynamics/NBody/Basic.html#TauCeti.NBody.sum_mul_inner_sub_newtonAccel)).

### Roadmap coverage

Layer 1 (1.1–1.3) and Layer 2 (2.1–2.5) are done. In the design note, D.1 to D.3 are in place except for `centreOfMass`: a search of the tree finds no centre-of-mass definition for the n-body problem. D.4 (`IsCentralConfiguration`, similarity, normalisation) and D.5 (the amended potential and restricted field) have not started. Layers 3 and 4 are untouched. The tree has nothing on homothetic or homographic solutions, the variational characterisation, the simplex or Moulton theorems, or the five Lagrange points.

## The frontier

- **Central configurations (D.4)**: define `centreOfMass` and `IsCentralConfiguration`, prove closure under similarity, and prove `lam · I_c = U` from Euler's identity, which is already available.
- **Homothetic and homographic solutions (3.1, 3.2)**: these need only D.4. The homothetic construction uses the homogeneity of `newtonAccel`, and its converse uses Euler's identity.
- **The regular simplex and the variational characterisation (3.3, 3.4)**: both need D.4. The variational characterisation also needs the derivative of `‖·‖⁻¹`, which the force-function calculus already uses, and the simplex theorem needs Mathlib's affine independence. Moulton's theorem (3.5) then needs 3.3 and a compactness argument.
- **The restricted problem (D.5, 4.1–4.3)**: this is independent of Layers 1–3 apart from conventions, and can start now from the amended potential. The equilibria come first, then the Routh criterion and the collinear spectra.
- **Instability (4.4)**: this needs 4.2, 4.3 and LyapunovStabilityOfODEs' instability theorem for an eigenvalue with positive real part. Whether that supplier's theorem is in place has not been checked here.
