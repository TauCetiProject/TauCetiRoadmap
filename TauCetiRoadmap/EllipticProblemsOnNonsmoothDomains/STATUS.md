<!--tauceti-status:v1 {"roadmap":"EllipticProblemsOnNonsmoothDomains","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniform Lipschitz geometry of the approximating domains, the mean-curvature boundary identity, and Kadlec's theorem","state":"partial"},{"id":"Layer 2","remaining":"the Miranda–Talenti estimate on convex domains and strong solutions under Cordes' condition (cordes_strong_solution)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"43af65b68e8d0dabe2e3cc59796d3a9be4e8cc9a4f3f8addcce2e201a880ebb2","roadmap":"EllipticProblemsOnNonsmoothDomains","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: EllipticProblemsOnNonsmoothDomains

This file documents the status of the EllipticProblemsOnNonsmoothDomains roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are partial. Cordes' condition is in place: its algebra, the planar case, and the sharp nonuniqueness example beyond its threshold. Of Layer 1 only the smooth convex inner approximation is proved. Nothing that needs Kadlec's theorem has started, and Layers 3–10 (polygons, Kondratiev's theory, edges, Lamé and Stokes) are untouched.

### Named results

- **Cordes' threshold is sharp** — for `d ≥ 3` and `b > d/(d − 2)`, the uniformly elliptic field `I + b x̂ x̂ᵀ` admits on every ball a nonzero `u ∈ H² ∩ H¹₀` with `a : ∇²u = 0` almost everywhere, so the Dirichlet problem is not unique ([`TauCeti.PDE.exists_radialCoefficient_ne_zero_firstOrder_mem_w1p0Submodule_of_div_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/CordesThreshold.html#TauCeti.PDE.exists_radialCoefficient_ne_zero_firstOrder_mem_w1p0Submodule_of_div_lt)). The witnesses are `|x|^α − R^α` and, for `b = d − 2`, `log|x| − log R`.
- **Cordes' condition in the plane** — a symmetric `2 × 2` matrix with ellipticity constants `λ ≤ Λ` satisfies Cordes' condition with `ε = 2λΛ/(λ² + Λ²)`, and `diag(λ, Λ)` shows this is optimal ([`Matrix.IsSymm.isCordes_fin_two`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.IsSymm.isCordes_fin_two)).
- **The Cordes contraction inequality** — under Cordes' condition with `ε`, and with `γ = tr a/|a|²`, one has `|γa − I|² ≤ 1 − ε`. This is the constant that will make the fixed-point argument for `a : ∇²u = f` a contraction ([`Matrix.frobenius_smul_sub_one_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.frobenius_smul_sub_one_le)).
- **The Hessian energy identity on the whole space** — for compactly supported `C²` functions, `∫|∇²u|² = ∫(Δu)²`, so the constant `1` in Miranda–Talenti cannot be improved ([`ContDiff.integral_sq_hilbertSchmidtNorm_hessianOperator_eq_integral_laplacian_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Laplacian/HessianEnergy.html#ContDiff.integral_sq_hilbertSchmidtNorm_hessianOperator_eq_integral_laplacian_sq)). A version for weak Hessians in `L²` also exists ([`TauCeti.HasWeakFDerivOn.integral_sum_sum_norm_sq_eq_integral_norm_sum_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/WeakDeriv/Divergence/HessianEnergy.html#TauCeti.HasWeakFDerivOn.integral_sum_sum_norm_sq_eq_integral_norm_sum_sq)).
- **Smooth convex inner approximation** — a bounded convex set is exhausted by the sublevel sets `{g < 1}` of smooth convex functions with nonvanishing gradient on `{g = 1}`, each containing the points at distance more than `δ` from the complement ([`Convex.exists_contDiff_convex_inner_approx`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/InnerApprox.html#Convex.exists_contDiff_convex_inner_approx)).

### Notable definitions and infrastructure

- **Cordes' condition** ([`Matrix.IsCordes`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.IsCordes)): `a ≠ 0` and `(tr a)² ≥ (d − 1 + ε)|a|²`. It is stated on matrices, so it can be imposed almost everywhere on a measurable coefficient field.
- **The radial coefficient field** ([`TauCeti.PDE.radialCoefficient`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/RadialCoefficient.html#TauCeti.PDE.radialCoefficient)), `αI + β x̂ x̂ᵀ`. Its ellipticity, measurability and pointwise Cordes criterion are proved, and the same field gives the tree's counterexamples showing that `W^{2,p}` regularity needs VMO coefficients.
- **Weak second derivatives of `|x|^s` and `log|x|`.** Membership in `W^{2,p}` and the weak Hessians are proved ([`TauCeti.Wkp.iteratedGradient_one_ae_eq_of_value_ae_eq_log_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/NormRpow.html#TauCeti.Wkp.iteratedGradient_one_ae_eq_of_value_ae_eq_log_norm)). So is a criterion placing radial functions that vanish at the sphere in `W^{1,p}_0` of the ball.

### Roadmap coverage

**Layer 1** is partial. The first bullet of §1.1, the approximation, is done. Still open: the uniform Lipschitz geometry of the approximating domains, the Dirichlet and Neumann boundary identities with the mean curvature (§1.2), and all three parts of Kadlec's theorem (§1.3). **Layer 2** is partial. In §2.2 the algebra, the planar case and the whole sharpness bullet (pointwise criterion, the Laplacian identity for `|x|^α`, `H²` membership, nonuniqueness) are done, and so is the compact-support identity of §2.1. Still open: the Miranda–Talenti estimate on convex domains and existence and uniqueness of strong solutions under Cordes' condition. **Layers 3–10** are untouched. Searches of the tree for sector singular functions, Kondratiev spaces, operator pencils and Moffatt's exponents found nothing.

## The frontier

- **Uniform geometry of the approximating domains** (§1.1). For `B(x_0, ρ) ⊆ Ω ⊆ B(x_0, R)`, the domains `{g < 1}` should contain `B(x_0, ρ/2)` and be Lipschitz with a constant depending only on `R/ρ`. What remains is to describe the boundary as a radial graph about `x_0`, for which the gauge estimates already proved are the input.
- **The boundary identity** (§1.2). The identity `∫(Δu)² − ∫|∇²u|² = ∫_{∂Ω} 𝓗(∂_ν u)²`, and its Neumann analogue, on smooth bounded domains. It needs GeometricMeasureTheory's divergence theorem.
- **Kadlec's theorem** (§1.3). `‖∇²u‖ ≤ ‖f‖` for the Dirichlet and Neumann problems on convex domains. It needs §1.1–§1.2 and, from PDE and GeneralEllipticBoundaryProblems, the weak problems and regularity on smooth domains.
- **The Miranda–Talenti estimate** (§2.1). Only the reduction to Kadlec's theorem and the uniqueness of weak solutions remains. The whole-space identity is already proved.
- **Strong solutions under Cordes' condition** (`cordes_strong_solution`). This is the Banach fixed-point argument with the contraction constant above. It waits on Kadlec and Miranda–Talenti. In the plane the Cordes hypothesis is now automatic.
