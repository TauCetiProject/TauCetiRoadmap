<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.8: bounded W^{1,p} composition with Lipschitz shears","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the pure Neumann problem beyond one dimension (§4.5)","state":"partial"},{"id":"Layer 5","remaining":"global C^{2,α} estimate and solvability, W^{2,p} existence on domains for n ≥ 2, VMO estimates on domains and below p = 2","state":"partial"},{"id":"Layer 6","remaining":"F27.5 order-k variable-coefficient isomorphism and estimate, F27.6 above order 0","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"full wave endpoint (cos/sin and retarded), q = ∞ wave pairs, mixed endpoint retarded Schrödinger estimates","state":"partial"},{"id":"Layer 9","remaining":"global C^{2,α} regularity on C^{2,α} domains (§9.3 bootstrap)","state":"partial"}],"readme_sha":"cb832c194e024b3b0d2af2b8005f552b8afbabfd5b8c10fc23ece9046045d93a","roadmap":"PDE","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3 and 7 are done. Layer 4 lacks only the pure Neumann problem beyond one dimension. The other layers are partial with named gaps, and the largest gap is global Schauder theory on `C^{2,α}` domains, which Layers 5 and 9 both wait on.

### Named results

- **The endpoint Strichartz estimate of Keel and Tao**: in dimension `n ≥ 3`, `‖e^{itΔ}f‖_{L²_t L^{2n/(n−2)}_x} ≲ ‖f‖₂`, with dual and retarded forms, derived from an [abstract endpoint theorem](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Strichartz/Endpoint.html#TauCeti.exists_enorm_integral_adjoint_le_of_endpoint) for dispersive operator families.
- **De Giorgi's theorem**: in every dimension, weak solutions of divergence-form equations with measurable, uniformly elliptic coefficients are locally Hölder continuous ([`exists_holderOnWith_preciseRepresentative`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/HolderContinuity.html#TauCeti.PDE.exists_holderOnWith_preciseRepresentative)).
- **The Krylov-Safonov Harnack inequality**: nonnegative `W^{2,n}` strong solutions of `aⁱʲ∂ᵢⱼu = f` with bounded measurable, uniformly elliptic coefficients satisfy `sup u ≤ C(inf u + r‖f‖_n)` on half the ball ([`exists_preciseRepresentative_le_mul_add_of_sum_mul_iteratedGradient_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/KrylovSafonov/Sobolev.html#TauCeti.PDE.exists_preciseRepresentative_le_mul_add_of_sum_mul_iteratedGradient_eq)).
- **The Courant-Fischer min-max principle for mixed eigenvalues**: for a symmetric energy form that is coercive on `H¹_Γ(Ω)` after a shift, the min-max values carry an [orthonormal eigenbasis of `L²(Ω)`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Spectrum/Mixed/MinMax.html#TauCeti.PDE.exists_hilbertBasis_mixedEigenvalue) and are exactly the spectrum ([`mixedEigenvalue_eq_of_hilbertBasis`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Spectrum/Mixed/MinMax.html#TauCeti.PDE.mixedEigenvalue_eq_of_hilbertBasis)).
- **The Littlewood-Paley inequality on `Lᵖ`**: for `1 < p < ∞`, the square function of the dyadic blocks is [bounded above](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LittlewoodPaley/LpSquareFunction.html#TemperedDistribution.exists_eLpNorm_tsum_enorm_littlewoodPaleyBlockLp_sq_rpow_le) and [below](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LittlewoodPaley/LpSquareFunction.html#TemperedDistribution.exists_eLpNorm_le_mul_eLpNorm_tsum_enorm_littlewoodPaleyBlockLp_sq_rpow) by `‖f‖_p`, and it fails at [`p = 1`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LittlewoodPaley/L1SquareFunction.html#ContDiffBump.not_exists_eLpNorm_one_tsum_enorm_fourierMultiplierCLM_sq_rpow_le).

### Notable definitions and infrastructure

- [Domains with `C^{2,α}` boundary](https://taucetiproject.org/docs/TauCeti/Analysis/Holder/C2HolderBoundary/Basic.html#Set.HasC2HolderBoundary), with [flattening charts](https://taucetiproject.org/docs/TauCeti/Analysis/Holder/C2HolderBoundary/Flattening.html#Set.HasC2HolderBoundary.exists_isChangeOfVariables_halfSpace) at every boundary point, are the setting for the global Schauder estimate.
- [The method of continuity with a compact error](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/MethodOfContinuity.html#ContinuousLinearMap.existsUnique_mem_apply_eq_of_compact_estimate_lineMap) turns a uniform a priori estimate along a segment of operators into solvability. This is the route §5.6 prescribes for classical solvability from the Laplacian.
- [Reifenberg-flat domains](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ReifenbergFlat.html#Set.IsReifenbergFlat) come with corkscrew balls and measure-density bounds, and [every `C¹` domain is one](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ReifenbergFlat.html#Set.HasC1GraphBoundary.exists_isReifenbergFlat). They are the geometry §5.2 names for the global small-BMO gradient estimate.

### Roadmap coverage

- **Layers 2, 3 and 7** are done. Layer 7 now also has [Bernstein's embedding](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/BesovSpace/Embedding.html#TauCeti.BesovSpace.inclusionOfExponentLE) and [independence of the bump function](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/BesovSpace/ChangeOfBump.html#TauCeti.BesovSpace.bumpEquiv).
- **Layer 4** has §4.1-4.4, the mixed problem with the Fredholm alternative, and the mixed and Neumann spectra of §4.6. Of §4.5, the pure Neumann problem is proved only on an interval.
- **Layer 1** has §1.1-1.7 and, in §1.8, admissible boundary parts with the trace characterization. For Lipschitz shears, [Jacobian determinant one](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/GraphFlattening/Volume.html#TauCeti.ae_det_fderiv_shearAlong_eq_one) and the transfer of `Lᵖ` norms are in place. The supplied material does not establish the bounded `W^{1,p}` composition.
- **Layer 5** lacks the global `C^{2,α}` estimate with `C^{2,α}` solvability, and `W^{2,p}` existence on domains for `n ≥ 2`. Below `p = 2`, only the whole-space gradient estimate for small-BMO coefficients is established.
- **Layer 6** has F27.1-F27.4, including the variable-coefficient Cauchy problem in `C_b^{2+α,1+α/2}`. F27.5 lacks the order-`k` variable-coefficient isomorphism, and F27.6 exists only at the base order.
- **Layer 8** lacks the full wave endpoint and the Schrödinger retarded estimates that mix the endpoint pair with another pair.
- **Layer 9** has existence in every dimension, by Leray-Schauder and by Schauder's fixed-point theorem, but lacks the global `C^{2,α}` bootstrap.

## The frontier

- **Global Schauder theory**: the global `C^{2,α}` estimate on a `C^{2,α}` domain, then solvability by the method of continuity, which is now available in abstract form. Flattening charts and `C^{2,α}` regularity up to a flat boundary are in place. Layers 5 and 9 wait on this.
- **The pure Neumann problem in every dimension** (§4.5): solvability exactly when `∫f + ∫h = 0`, and uniqueness up to constants. The Fredholm alternative and the Neumann kernel are both available.
- **Lipschitz shears** (§1.8): bounded composition `W^{1,p}(V) → W^{1,p}(U)` with `∇(u ∘ Φ) = DΦᵀ(∇u ∘ Φ)`. The measure-theoretic half is done.
- **Parabolic F27.5-F27.6**: the order-`k` variable-coefficient isomorphism with its estimate, then the weighted theory at those orders.
- **Below `p = 2`**: the VMO gradient estimates on domains, for which Reifenberg-flat geometry is now defined, and the Hessian estimates for `1 < p < 2`.
