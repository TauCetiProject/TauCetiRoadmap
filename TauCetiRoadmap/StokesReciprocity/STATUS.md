<!--tauceti-status:v1 {"roadmap":"StokesReciprocity","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"covariance of derivatives, stress and the Stokes equations under rigid motions x ↦ Ox + c; closure of solutions under constant pressure shifts","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"715f3bb047a61a52c939372b766698b2c212503830ae199daa0265d23bdd7432","roadmap":"StokesReciprocity","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: StokesReciprocity

This file documents the status of the StokesReciprocity roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline theorem is proved on coordinate boxes: the general boundary-work identity, Lorentz reciprocity, work–dissipation, and the boundary-response matrix with its symmetry, positivity, congruence and gauge laws. The stress algebra is complete. The differential layer now has its Laplacian bridge and coordinate-free formulation, but not rigid-motion transport. The bounded-Lipschitz-domain layer has not begun.

### Named results

- **Lorentz reciprocity on a box**: for two incompressible Stokes solutions `(u,p,f)` and `(v,q,g)` with the same real viscosity, `B_Q(v;u,p) + ∫ v·f = B_Q(u;v,q) + ∫ u·g`. With zero body forces the two boundary works are equal. [`boxBoundaryWork_reciprocity`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_reciprocity)
- **The general box work identity**: if `(u,p)` solves the momentum equation and `v` is any `C¹` comparison field, the boundary work plus the body-force work equals `∫ (2μ e(u):e(v) − p div v)`. The field `v` need not satisfy any PDE, and neither field need be incompressible. [`boxBoundaryWork_add_setIntegral_dotProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_add_setIntegral_dotProduct)
- **Work–dissipation on a box**: for an incompressible solution, the boundary work plus the body-force work equals `2μ ∫ e(u):e(u)` for every real `μ`. It is [nonnegative](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_dissipation_nonneg) when `μ ≥ 0`. [`boxBoundaryWork_dissipation`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork_dissipation)
- **The boundary-response matrix**: take a finite family of force-free solutions. The matrix of their mutual boundary works is [symmetric](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_isSymm), [positive semidefinite](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_posSemidef) when `μ ≥ 0`, and [unchanged by constant pressure shifts](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_add_pressure_of_trace_velocityGradient_eq_zero). A linear change of the family turns it into `CᵀRC`. [`boxBoundaryResponse_sum_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/ResponseMatrix.html#TauCeti.Stokes.boxBoundaryResponse_sum_smul)
- **The Laplacian form of the stress divergence**: `Div σ(u,p) = −grad p + μΔu + μ grad(div u)`, stated with Mathlib's gradient and Laplacian. As a corollary, on an [open incompressible set](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/Laplacian.html#TauCeti.Stokes.forall_stressDivergence_stress_add_eq_zero_iff_of_isOpen) the momentum equation is `−grad p + μΔu + f = 0`. [`toLp_stressDivergence_stress`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/Laplacian.html#TauCeti.Stokes.toLp_stressDivergence_stress)

### Notable definitions and infrastructure

- **Box boundary work**: the oriented sum of face integrals of `v·σ(u,p)eᵢ`. Because it is identified with Tau Ceti's box boundary flux, the divergence theorem applies to it directly. It is bilinear and additive over finite families, which is what the congruence law of the response matrix uses. [`boxBoundaryWork`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.html#TauCeti.Stokes.boxBoundaryWork)
- **The pointwise Stokes predicate**: a transparent structure holding exactly the momentum and incompressibility equations at a point. Regularity stays separate, so solutions can be added, scaled and summed under explicit differentiability hypotheses. [`IsStokesSolutionAt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/LocalIdentities.html#TauCeti.Stokes.IsStokesSolutionAt)
- **Coordinate-free stress**: `−pI + μ(Du + Du†)` on a finite-dimensional inner-product space. In every orthonormal basis, the coordinate Stokes equations [hold exactly when the coordinate-free ones do](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/CoordinateFree.html#TauCeti.Stokes.isStokesSolutionAt_equivFunL_comp_iff). It also carries the identity [`(Div σ)·a = div(σa)`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/CoordinateFree.html#TauCeti.Stokes.inner_traceL_fderiv_stressOperator), the form in which Layer 5 is to use the momentum equation. [`stressOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Stokes/CoordinateFree.html#TauCeti.Stokes.stressOperator)

### Roadmap coverage

Layers 1, 3 and 4 are done.

- **Layer 1** has the trace-pairing algebra and orthogonal covariance, including reflections.
- **Layer 3** has the face formula, the one-dimensional endpoint case, bilinearity and total pressure-gauge invariance.
- **Layer 4** has dissipation and its sign, and for the response matrix: symmetry, semidefiniteness, the quadratic-form identity, congruence and gauge invariance.

Layer 2 is partial. It has:

- the local pairing, reciprocal-flux and single-flow identities;
- regularity of stress and flux;
- closure of solutions under linear combinations;
- the Laplacian bridge;
- the coordinate-free stress with agreement in every orthonormal basis.

It lacks covariance under `x ↦ Ox + c` and closure of solutions under constant pressure shifts. Layer 5 is untouched. No worked examples appear in the tree index.

## The frontier

- **Rigid-motion transport**: what remains is covariance of derivatives, stress, traction and the Stokes equations under `x ↦ Ox + c`. It can build on the existing matrix covariance under `A ↦ OAOᵀ`. Together with constant-pressure-shift closure of `IsStokesSolutionAt`, which is also unproved, this would finish Layer 2.
- **The general work identity and reciprocity on Lipschitz domains**: the first targets of Layer 5. The coordinate-free stress and `(Div σ)·a = div(σa)` are ready. The tree index also holds a [divergence theorem on a Lipschitz domain](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/LipschitzDomain/OuterNormal.html#Set.IsLipschitzDomain.setIntegral_trace_fderiv_eq_setIntegral_inner_outerNormal), stated in dimension at least two. Whether its hypotheses match what this layer needs is not established here. The smooth-cutoff localisation to fields that are `C¹` only near the closure belongs to this roadmap.
- **The rest of Layer 5**: dissipation and the response-matrix results on `Ω`, independence of the normal representative, partition additivity, and isometric transport.
- **Worked examples**: the box examples can be done now. These are the forced polynomial flow, which catches sign errors in forced reciprocity, and the two-flow response example with `CᵀRC = μ|Q| diag(4,0)`, which now exercises the congruence law.
