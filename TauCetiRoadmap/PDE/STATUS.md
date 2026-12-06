<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.8: bounded W^{1,p} composition with Lipschitz shears","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the pure Neumann problem beyond one dimension (§4.5)","state":"partial"},{"id":"Layer 5","remaining":"global C^{2,α} estimate and classical solvability on C^{2,α} domains (§5.6); W^{2,p} existence on C^{1,1} domains for n ≥ 2 (§5.7)","state":"partial"},{"id":"Layer 6","remaining":"F27.5 order-k variable-coefficient isomorphism and estimate, F27.6 above order 0","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"the full wave endpoint (cos/sin and retarded) and the q = ∞ wave pairs","state":"partial"},{"id":"Layer 9","remaining":"§9.3: parameter families with upper semicontinuity; the C^{2,α} bootstrap from the weak solutions of §9.2","state":"partial"}],"readme_sha":"cb832c194e024b3b0d2af2b8005f552b8afbabfd5b8c10fc23ece9046045d93a","roadmap":"PDE","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3 and 7 are done. Layer 4 lacks only the pure Neumann problem beyond one dimension, and Layer 8's Schrödinger half is complete. The rest is partial with named gaps. The largest is linear global Schauder theory on `C^{2,α}` domains.

### Named results

- **The Strichartz estimates for the Schrödinger equation**: for `i∂ₜu + cΔu = G`, the solution is controlled at any admissible pair by the data and the forcing in the dual of any other admissible pair. This includes the Keel-Tao endpoint `(2, 2n/(n−2))` for `n ≥ 3` ([`exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le)), which comes from an [abstract endpoint theorem](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Strichartz/Endpoint.html#TauCeti.exists_enorm_integral_adjoint_le_of_endpoint) for dispersive operator families.
- **De Giorgi's theorem**: weak solutions of divergence-form equations with measurable, uniformly elliptic coefficients are locally Hölder continuous ([`exists_holderOnWith_preciseRepresentative`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/HolderContinuity.html#TauCeti.PDE.exists_holderOnWith_preciseRepresentative)). This holds in every dimension, and now also [with lower-order terms, a datum `f + ∂ᵢFⁱ` and a mass coefficient of either sign](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/LowerOrder/SignChangingMass.html#TauCeti.PDE.exists_holderOnWith_preciseRepresentative_lowerOrder_of_memLp_add_divergence_of_mul_sq_le).
- **The Krylov-Safonov Harnack inequality**: nonnegative `W^{2,n}` strong solutions of `aⁱʲ∂ᵢⱼu = f` with bounded measurable, uniformly elliptic coefficients satisfy `sup u ≤ C(inf u + r‖f‖_n)` on half the ball ([`exists_preciseRepresentative_le_mul_add_of_sum_mul_iteratedGradient_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/KrylovSafonov/Sobolev.html#TauCeti.PDE.exists_preciseRepresentative_le_mul_add_of_sum_mul_iteratedGradient_eq)).
- **Meyers' theorem**: gradients of solutions with inverse-coercive measurable coefficients are integrable slightly beyond `L²`, [up to the boundary](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/InverseCoercive/Meyers.html#TauCeti.PDE.IsUniformlyEllipticAE.exists_memLp_gradient_divergence). The Dirichlet problem is [well posed in `W^{1,p}_0` slightly below `2`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/InverseCoercive/Meyers.html#TauCeti.PDE.IsUniformlyEllipticAE.exists_existsUnique_forall_testFunction_setIntegral_matrixBilinearForm_eq_divergence).
- **The Courant-Fischer min-max principle for mixed eigenvalues**: for a symmetric energy form that is coercive on `H¹_Γ(Ω)` after a shift, the min-max values carry an [orthonormal eigenbasis of `L²(Ω)`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Spectrum/Mixed/MinMax.html#TauCeti.PDE.exists_hilbertBasis_mixedEigenvalue) and are exactly the spectrum.

### Notable definitions and infrastructure

- [Domains with `C^{2,α}` boundary](https://taucetiproject.org/docs/TauCeti/Analysis/Holder/C2HolderBoundary/Basic.html#Set.HasC2HolderBoundary) have [flattening charts](https://taucetiproject.org/docs/TauCeti/Analysis/Holder/C2HolderBoundary/Flattening.html#Set.HasC2HolderBoundary.exists_isChangeOfVariables_halfSpace) at every boundary point. They are the setting of the global Schauder estimate and of the quasilinear `C^{2,α}` estimate.
- [The method of continuity with a compact error](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/MethodOfContinuity.html#ContinuousLinearMap.existsUnique_mem_apply_eq_of_compact_estimate_lineMap) turns a uniform a priori estimate along a segment of operators into solvability. §5.6 prescribes this route.
- [Reifenberg-flat domains](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ReifenbergFlat.html#Set.IsReifenbergFlat) include every `C¹` domain. On them, the Dirichlet problem with small-BMO coefficients is [well posed in `W^{1,p}` for `1 < p ≤ 2`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/VanishingMeanOscillation/LowerRange.html#TauCeti.PDE.existsUnique_forall_energyFormIntegral_eq_divergence_of_isReifenbergFlat), complementing the range above `2`.

### Roadmap coverage

- **Layers 2, 3 and 7** are done. Layer 3 now also has [Perron's method with weak barriers](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Perron/WeakBarrier.html#TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_isWeakBarrier).
- **Layer 4** is done except for §4.5's pure Neumann problem. That problem is proved only on an interval.
- **Layer 1** has §1.1-1.7, including the `W^{1,∞}` trace on Lipschitz domains. Of §1.8 it has admissible boundary parts and the trace characterization. Gradient bounds through a shear hold once the composite is known to be Sobolev, but bounded `W^{1,p}` composition with Lipschitz shears is not established.
- **Layer 5** has its `W^{1,p}` theory on both sides of `2`, De Giorgi-Nash-Moser, Krylov-Safonov, and the `W^{2,p}` estimate on bounded `C^{1,1}` domains for VMO coefficients. It lacks the global `C^{2,α}` estimate with classical solvability (§5.6), and `W^{2,p}` existence on domains for `n ≥ 2`.
- **Layer 6** has F27.1-F27.4. F27.5 lacks the order-`k` variable-coefficient isomorphism, and F27.6 exists only at the base order.
- **Layer 8** has every Schrödinger estimate of §8.2. On the wave side, it lacks the full endpoint (the cos/sin and retarded forms) and the `q = ∞` pairs.
- **Layer 9** has existence in every dimension and a [global `C^{2,α}` estimate for quasilinear equations with boundary values](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Quasilinear/SecondDerivatives/Estimate.html#TauCeti.PDE.exists_sub_mem_vanishingOnFrontierSubmodule_value_ae_eq_extend_and_norm_le_quasilinear). The supplied material does not show §9.3's parameter families, or that the bootstrap runs from the weak solutions of §9.2.

## The frontier

- **Linear global Schauder theory** (§5.6): the global `C^{2,α}` estimate on a `C^{2,α}` domain, then classical solvability by the method of continuity. The flattening charts, flat-boundary regularity and the abstract continuity method are all in place.
- **`W^{2,p}` solvability on `C^{1,1}` domains** (§5.7): existence of the solution for `n ≥ 2`. The a priori estimate already holds, uniformly in the VMO modulus.
- **The pure Neumann problem in every dimension** (§4.5): solvability exactly when `∫f + ∫h = 0`, and uniqueness up to constants. The Fredholm alternative and the Neumann kernel are both available.
- **Lipschitz shears** (§1.8): bounded composition `W^{1,p}(V) → W^{1,p}(U)` with `∇(u ∘ Φ) = DΦᵀ(∇u ∘ Φ)`.
- **The wave endpoint** (§8.3): the full cos/sin and retarded endpoint estimates and the `q = ∞` pairs, now that [Duhamel's `L²` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Duhamel/Basic.html#TauCeti.waveDuhamelSolution) is in place.
