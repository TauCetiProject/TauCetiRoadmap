<!--tauceti-status:v1 {"roadmap":"EllipticProblemsOnNonsmoothDomains","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth convex inner approximation, the mean-curvature boundary identity, and Kadlec's theorem (Dirichlet, Neumann, Lipschitz coefficients)","state":"untouched"},{"id":"Layer 2","remaining":"Miranda–Talenti, isCordes_of_two, strong solutions under Cordes' condition, and the |x|^α − 1 nonuniqueness example","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"43af65b68e8d0dabe2e3cc59796d3a9be4e8cc9a4f3f8addcce2e201a880ebb2","roadmap":"EllipticProblemsOnNonsmoothDomains","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: EllipticProblemsOnNonsmoothDomains

This file documents the status of the EllipticProblemsOnNonsmoothDomains roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just begun. Of Layer 2, only the matrix algebra of Cordes' condition is proved: the contraction inequality and the algebraic sharpness criterion. No other layer has any milestone in the tree. That includes Kadlec's theorem, the polygon decompositions and Kondratiev's theory.

### Named results

- **The Cordes contraction inequality** — if a matrix `a` satisfies Cordes' condition with `ε` and `γ = tr a/|a|²`, then `|γa − I|² ≤ 1 − ε`. This is the constant that will make the fixed-point argument for `a : ∇²u = f` a contraction ([`Matrix.frobenius_smul_sub_one_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.frobenius_smul_sub_one_le), with the exact identity [`Matrix.frobSq_smul_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.frobSq_smul_sub_one)).
- **The Cordes threshold for `I + b v vᵀ`** — for `d ≥ 3`, `b > −1` and a unit vector `v`, the matrix `I + b v vᵀ` satisfies Cordes' condition for some `ε` exactly when `b < d/(d − 2)` ([`Matrix.isCordes_one_add_proj_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.isCordes_one_add_proj_iff)). This is the pointwise half of the sharpness statement. The half about PDE, the nonuniqueness example, is still open.

### Notable definitions and infrastructure

- **Cordes' condition** ([`Matrix.IsCordes`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.IsCordes)), `a ≠ 0` and `(tr a)² ≥ (d − 1 + ε)|a|²`. It is stated on matrices, so it can be imposed almost everywhere on a measurable coefficient field.
- **The squared Frobenius norm** ([`Matrix.frobSq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.frobSq)). It is identified with the square of the Frobenius norm and with `tr(a aᵀ)`, so the pointwise Cauchy–Schwarz step `|(γa − I) : ∇²w| ≤ |γa − I| |∇²w|` can use the library norm.

### Roadmap coverage

Layer 2 is partial. Within §2.2, the algebra bullet is done and so is the pointwise sharpness criterion. Still open in §2.2: the planar bound `isCordes_of_two`, existence and uniqueness of strong solutions (`cordes_strong_solution`), and the analytic side of sharpness (`laplacian_add_proj_rpow`, `integrableOn_hessian_sq_norm_rpow_iff`). The Miranda–Talenti estimate of §2.1 is open too. Layer 1 (smooth convex approximation, the boundary identity with the mean curvature, Kadlec's theorem) and Layers 3–10 are untouched. Searches of the tree for the suggested names and for the corresponding mathematics found nothing for them: sector singular functions, Kondratiev spaces, operator pencils, vertex exponents, Stokes stream functions and Moffatt's angle.

## The frontier

- **Cordes in the plane** (`isCordes_of_two`). This is pure linear algebra on the two eigenvalues and needs nothing beyond the new API: a symmetric `a` with `λ ≤ a ≤ Λ` satisfies Cordes' condition with `ε = 2λΛ/(λ² + Λ²)`.
- **The sharpness example for `I + b x̂ ⊗ x̂`**. What remains is the Laplacian identity for `|x|^α` against this field and the `H²` integrability of `|x|^α` near `0`. The tree already has the Hessian of `‖x‖^p` ([`TauCeti.iteratedFDeriv_two_norm_rpow_apply`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/NormPow.html#TauCeti.iteratedFDeriv_two_norm_rpow_apply)) and its Laplacian ([`TauCeti.laplacian_norm_rpow_of_ne`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/NormPow.html#TauCeti.laplacian_norm_rpow_of_ne)) to build on.
- **The Hessian identity for compactly supported functions** (`integral_hessian_sq_eq_of_hasCompactSupport`). This is two integrations by parts on the whole space. It is the sharpness half of §2.1 and does not depend on Layer 1.
- **Smooth convex approximation and the boundary identity** (§1.1–§1.2). These are Layer 1's first steps. The identity depends on GeometricMeasureTheory's divergence theorem.
- **Kadlec's theorem** (§1.3). It is the prerequisite for Miranda–Talenti and for strong solutions under Cordes' condition. It also depends on the PDE and GeneralEllipticBoundaryProblems roadmaps for the weak problems and for regularity on smooth domains.
