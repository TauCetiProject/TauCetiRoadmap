<!--tauceti-status:v1 {"roadmap":"StokesReciprocity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Laplacian bridge with Mathlib gradient/Laplacian, rigid-motion covariance, coordinate-free stress with basis independence, pressure-shift closure","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"congruence CᵀRC under linear change of family and pressure-gauge compatibility of the response matrix","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"715f3bb047a61a52c939372b766698b2c212503830ae199daa0265d23bdd7432","roadmap":"StokesReciprocity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: StokesReciprocity

This file documents the status of the StokesReciprocity roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** On coordinate boxes, every headline theorem is proved: the general boundary-work identity, Lorentz reciprocity, work–dissipation, and a symmetric, positive semidefinite boundary-response matrix. The stress algebra is complete. The differential layer has its local identities but not its Laplacian bridge, rigid-motion transport or coordinate-free formulation. The response matrix's congruence and gauge laws are missing, and the bounded-Lipschitz-domain layer has not begun.

### Named results

- **Lorentz reciprocity on a box** — for two incompressible Stokes solutions `(u,p,f)` and `(v,q,g)` with the same real viscosity, `B_Q(v;u,p) + ∫ v·f = B_Q(u;v,q) + ∫ u·g`. The force-free specialisation equates the two boundary works. [`boxBoundaryWork_reciprocity`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_reciprocity)
- **The general box work identity** — for a solution of the momentum equation and any `C¹` comparison field `v`, boundary work plus body-force work equals `∫ (2μ e(u):e(v) − p div v)`. It needs no PDE for `v` and no incompressibility. [`boxBoundaryWork_add_setIntegral_dotProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_add_setIntegral_dotProduct)
- **Work–dissipation on a box** — for an incompressible solution that is `C²`/`C¹` on the closed box, boundary work plus body-force work equals `2μ ∫ e(u):e(u)` for every real `μ`, and it is [nonnegative](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_dissipation_nonneg) when `μ ≥ 0`. [`boxBoundaryWork_dissipation`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_dissipation)
- **Symmetry and positivity of the boundary response** — for a finite family of force-free solutions, the matrix of mutual boundary works is [symmetric](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_isSymm) for all real `μ` and [positive semidefinite](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_posSemidef) for `μ ≥ 0`. Its quadratic form `cᵀRc` is the dissipation of `Σ cₐuₐ`. [`dotProduct_boxBoundaryResponse_mulVec`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.dotProduct_boxBoundaryResponse_mulVec)
- **Local reciprocity** — the reciprocal flux `J = σ(u,p)v − σ(v,q)u` of two incompressible solutions satisfies `div J = u·g − v·f` pointwise. The box theorem integrates this identity. [`trace_velocityGradient_reciprocalFlux_of_isStokesSolutionAt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/LocalIdentities.html#TauCeti.Stokes.trace_velocityGradient_reciprocalFlux_of_isStokesSolutionAt)

### Notable definitions and infrastructure

- **Box boundary work** — the oriented sum of face integrals of `v·σ(u,p)eᵢ`. It is identified with Tau Ceti's box boundary flux, so the divergence theorem applies directly, and it carries the integrability lemmas that make it bilinear. [`boxBoundaryWork`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork)
- **The pointwise Stokes predicate** — a transparent structure holding exactly the momentum and incompressibility equations at a point. Regularity stays separate, which lets solutions be added, scaled and summed under explicit differentiability hypotheses. [`IsStokesSolutionAt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/LocalIdentities.html#TauCeti.Stokes.IsStokesSolutionAt)
- **Newtonian stress as matrix algebra** — `σ(A,p) = −pI + 2μ e(A)` on a bare matrix, with the [reciprocal contraction identity](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/Stress.html#TauCeti.Stokes.trace_transpose_newtonianStress_mul_sub) and covariance under `A ↦ OAOᵀ`. The field-level stress and every integrated identity reduce to these facts. [`newtonianStress`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/Stress.html#TauCeti.Stokes.newtonianStress)

### Roadmap coverage

Layers 1 and 3 are done. Layer 1 includes the trace-pairing algebra and orthogonal covariance for any `O` with `OᵀO = 1`, so reflections are covered. Layer 3 includes the face formula, the one-dimensional endpoint case, bilinearity and total pressure-gauge invariance. Layers 2 and 4 are partial. Layer 2 has the local pairing, reciprocal-flux and single-flow identities, regularity of stress and flux, and closure of solutions under linear combinations. Layer 4 has dissipation and the response matrix's symmetry, semidefiniteness and quadratic form. Layer 5 is untouched, and none of the worked examples appear in the material reviewed here.

## The frontier

- **Response-matrix congruence and gauge** — prove that the response of `ũ_b = Σₐ Cₐb uₐ` is `CᵀRC`, and that pressure-gauge changes leave the matrix unchanged. This would complete Layer 4.
- **The Laplacian bridge** — `Div σ(u,p) = −grad p + μΔu + μ grad(div u)` with Mathlib's `gradient` and vector Laplacian on `EuclideanSpace`, including the interchange of second derivatives for `C²` velocities. The corollary rewrites the momentum equation as `−grad p + μΔu + f = 0` on an open incompressible set. Closure under constant pressure shifts is also still to state.
- **Rigid-motion transport and the coordinate-free formulation** — covariance of derivatives, stress and the Stokes equations under `x ↦ Ox + c`, using the existing matrix covariance. The other half is the stress `−pI + μ(Du + Du*)` on a general finite-dimensional inner-product space, with independence of the orthonormal basis. Layer 5 needs this formulation.
- **Bounded Lipschitz domains (Layer 5)** — every headline theorem on `Ω ⊆ WithLp 2 (ℝ × E)`, plus normal-representative independence, partition additivity and isometric transport. This layer depends on the GeometricMeasureTheory §6.2 divergence theorem for Lipschitz domains; whether that supplier is available is not established here. The smooth-cutoff localisation belongs to this roadmap.
- **Worked examples** — the forced polynomial flow, which catches sign errors in the forced reciprocal identity, and the two-flow response example `R = μ|Q|[[1,1],[1,1]]` are box-only and can be done now.
