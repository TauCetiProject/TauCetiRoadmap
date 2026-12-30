<!--tauceti-status:v1 {"roadmap":"StokesReciprocity","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"closure of solutions (IsStokesSolutionAt) under constant pressure shifts","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"response matrix and gauge invariance on Ω, normal-representative independence, partition additivity, isometric transport, dimension one","state":"partial"}],"readme_sha":"715f3bb047a61a52c939372b766698b2c212503830ae199daa0265d23bdd7432","roadmap":"StokesReciprocity","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: StokesReciprocity

This file documents the status of the StokesReciprocity roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline theorem is proved on coordinate boxes. The general work identity, Lorentz reciprocity and work–dissipation now also hold on bounded Lipschitz domains, in dimension at least two. The stress algebra is complete. The differential layer lacks only closure of solutions under constant pressure shifts. On general domains, the response matrix, gauge invariance, partition additivity and isometric transport have not begun.

### Named results

- **Lorentz reciprocity on a bounded Lipschitz domain** — for two incompressible Stokes solutions with the same real viscosity, `B_Ω(v;u,p) + ∫_Ω v·f = B_Ω(u;v,q) + ∫_Ω u·g`, with velocities `C²` and pressures `C¹` near the closure. The [box version](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_reciprocity) is also proved. [`boundaryWork_reciprocity`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/LipschitzDomain.html#TauCeti.Stokes.boundaryWork_reciprocity)
- **The general work identity** — integrating the momentum equation against any comparison field that is `C¹` near the closure gives boundary plus body-force work equal to `∫ (2μ e(u):e(v) − p div v)`. It needs no PDE for `v` and no incompressibility; it holds on boxes and Lipschitz domains. [`boundaryWork_add_setIntegral_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/LipschitzDomain.html#TauCeti.Stokes.boundaryWork_add_setIntegral_inner)
- **Work–dissipation** — for an incompressible solution, boundary plus body-force work equals `2μ ∫ e(u):e(u)` for every real `μ`, and is [nonnegative](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/LipschitzDomain.html#TauCeti.Stokes.boundaryWork_dissipation_nonneg) when `μ ≥ 0`. Proved on boxes and Lipschitz domains. [`boundaryWork_dissipation`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/LipschitzDomain.html#TauCeti.Stokes.boundaryWork_dissipation)
- **The box boundary-response matrix** — the matrix of mutual boundary works of finitely many force-free solutions has four properties:
  - it is [symmetric](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_isSymm);
  - it is [positive semidefinite](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_posSemidef) when `μ ≥ 0`;
  - it is [gauge invariant](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_add_pressure_of_trace_velocityGradient_eq_zero);
  - it transforms to `CᵀRC` under a linear change of the family, by [`boxBoundaryResponse_sum_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_sum_smul).
- **Covariance of the Stokes equations under rigid motions** — transporting velocity, pressure and force along `x ↦ Ox + c` gives a solution exactly when the original is one. The velocity gradient and stress are conjugated by `O`. [`isStokesSolutionAt_rigidMotion_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/RigidMotion.html#TauCeti.Stokes.isStokesSolutionAt_rigidMotion_iff)

### Notable definitions and infrastructure

- **Boundary work on a domain** — `∫_∂Ω v·σ(u,p)ν` against Hausdorff surface measure and the outer normal. Every remaining Layer 5 statement is phrased through it. [`boundaryWork`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/LipschitzDomain.html#TauCeti.Stokes.boundaryWork)
- **The divergence theorem on a bounded Lipschitz domain** — this is the theorem the Layer 5 identities are derived from, rather than from an assumed Gauss–Green formula. It is stated in dimension `n ≥ 2`. [`setIntegral_trace_fderiv_eq_setIntegral_inner_outerNormal_of_isBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/LipschitzDomain/OuterNormal.html#Set.IsLipschitzDomain.setIntegral_trace_fderiv_eq_setIntegral_inner_outerNormal_of_isBounded)
- **Coordinate-free stress** — the stress `−pI + μ(Du + Du†)` on a finite-dimensional inner-product space. In every orthonormal basis it agrees with the coordinate stress, and it is covariant under [linear isometric equivalences](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/RigidMotion.html#LinearIsometryEquiv.stressOperator_rigidMotion). [`stressOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/CoordinateFree.html#TauCeti.Stokes.stressOperator)

### Roadmap coverage

- **Layers 1, 3 and 4 are done.**
- **Layer 2 is partial.** It has:
  - the local identities;
  - the Laplacian bridge;
  - the coordinate-free formulation with basis agreement;
  - rigid-motion covariance, in coordinates and coordinate-free.

  What remains is closure of `IsStokesSolutionAt` under constant pressure shifts. The algebraic shift `σ(u,p+c) = σ(u,p) − cI` is proved.
- **Layer 5 is partial.** It has the general work identity, reciprocity (including the force-free case) and dissipation on bounded Lipschitz domains in dimension at least two. The roadmap asks for every positive dimension. Still missing are:
  - pressure-gauge invariance;
  - the response matrix on `Ω`;
  - independence of the normal representative;
  - identification with the classical normal of a `C¹` domain;
  - partition additivity;
  - isometric transport of boundary work.
- **Worked examples.** None appear in the tree index.

## The frontier

- **Pressure-shift closure of solutions**: show that a solution with its pressure shifted by a constant is again a solution. This finishes Layer 2.
- **Response matrix and gauge invariance on `Ω`**: carry the box response-matrix results to `Ω`, namely symmetry, semidefiniteness, the quadratic-form identity, congruence and gauge invariance. The domain reciprocity and dissipation identities they rest on are now in place.
- **Isometric transport of boundary work**: this is invariance of work and dissipation under `x ↦ Ox + c`, including reflections. The pointwise covariance of stress and traction is ready. What remains is how the outer normal and the surface measure transform under the isometry.
- **Normal representatives and partitions**: show that boundary work is independent of the choice of a.e.-equal normal, identify the normal with the classical one for `C¹` domains, and prove additivity over a finite measurable partition of the frontier.
- **Dimension one and worked examples**: the domain results currently assume dimension at least two, while the roadmap asks for every positive dimension. The box examples, such as the forced polynomial flow and the `CᵀRC = μ|Q| diag(4,0)` family, can be done now.
