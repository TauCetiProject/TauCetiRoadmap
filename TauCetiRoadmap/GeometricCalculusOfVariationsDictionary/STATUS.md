<!--tauceti-status:v1 {"roadmap":"GeometricCalculusOfVariationsDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything but the surface tension σ_W: Almgren–Pitts widths, almost minimizing varifolds, Allen–Cahn energy varifolds, min-max hypersurfaces","state":"partial"},{"id":"Layer 5","remaining":"(p, q)-growth and ellipticity, local minimizers, the vector-valued functional, the non-convex negative-gap example and Maniá's functional","state":"partial"},{"id":"Layer 6","remaining":"stationary and stable points, the Alt–Caffarelli energy and its half-space stationarity theorem","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"5688890db453cb408a6ac63948a54548e8628bd68c82d0ca305f8a09fde314e9","roadmap":"GeometricCalculusOfVariationsDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: GeometricCalculusOfVariationsDictionary

This file documents the status of the GeometricCalculusOfVariationsDictionary roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's four strands have begun. In Layer 5, relaxation and the Lavrentiev gap are done in the scalar case. Layer 6 has its first-variation formula but no notion of stationarity yet. Layer 4 has only the Allen–Cahn surface-tension constant. The Q-valued strand (Layers 1–2), the sweepout layer (Layer 3) and the Möbius energy (Layer 7) have not begun.

### Named results

- **No negative Lavrentiev gap for convex integrands**: for a Carathéodory integrand convex in the gradient, the integral functional is at most its relaxation on all of W^(1,p), for every approximating exponent q ([`integralFunctional_le_relaxedFunctional`](https://taucetiproject.org/docs/TauCeti/Analysis/Variational/Relaxation.html#TauCeti.integralFunctional_le_relaxedFunctional)). Together with the constant-sequence bound, the relaxation then [agrees with the functional](https://taucetiproject.org/docs/TauCeti/Analysis/Variational/Relaxation.html#TauCeti.relaxedFunctional_eq_integralFunctional_of_convex) on W^(1,p) ∩ W^(1,q).
- **Weak lower semicontinuity of convex integral functionals**: a convex Carathéodory integrand gives a weakly lower semicontinuous functional on W^(1,p) ([`lowerSemicontinuous_integralFunctional_comp_toWeakSpace_symm`](https://taucetiproject.org/docs/TauCeti/Analysis/Variational/Relaxation.html#TauCeti.lowerSemicontinuous_integralFunctional_comp_toWeakSpace_symm)). This is the engine of the previous result.
- **The vanishing gap for |z|^r**: for F(z) = ‖z‖^r with r ≥ 1 and q = p, the Lavrentiev gap vanishes identically on W^(1,p) ([`lavrentievGap_norm_rpow_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Variational/Relaxation.html#TauCeti.lavrentievGap_norm_rpow_eq_zero)).
- **The first inner variation of ∫ F(Du)**: for F of class C¹ and u Lipschitz, the energy of u ∘ Ψ_t with Ψ_t(x) = x + tξ(x) is differentiable at t = 0 ([`hasDerivAt_integral_comp_innerVariation`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Variational/InnerVariation.html#TauCeti.hasDerivAt_integral_comp_innerVariation)). A [locally Lipschitz, finite-energy variant](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Variational/InnerVariation.html#TauCeti.hasDerivAt_integral_comp_innerVariation_of_integrableOn) is also proved.

### Notable definitions and infrastructure

- **The relaxed functional and the Lavrentiev gap** ([`relaxedFunctional`](https://taucetiproject.org/docs/TauCeti/Analysis/Variational/Relaxation.html#TauCeti.relaxedFunctional), [`lavrentievGap`](https://taucetiproject.org/docs/TauCeti/Analysis/Variational/Relaxation.html#TauCeti.lavrentievGap)). The relaxation is defined for every integrand and pair of exponents, and the gap is taken in the extended reals, so that it can be negative. Both are monotone in the integrand and the domain, and the relaxation is monotone in the exponent. This is the language De Filippis–Mingione's relaxed minimizers will be stated in.
- **The diffeomorphisms x ↦ x + tξ(x)** of a Lipschitz C^n vector field on a real Banach space, for small t ([`exists_diffeomorph_family_add_smul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Diffeomorph/Perturbation.html#LipschitzWith.exists_diffeomorph_family_add_smul)). With the [chain rule for u ∘ Ψ_t](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Variational/InnerVariation.html#TauCeti.eventually_forall_fderiv_comp_innerVariation), they are what every inner variation is taken along.
- **The Allen–Cahn surface tension** σ_W = ∫√(2W) between the wells ±1 ([`surfaceTension`](https://taucetiproject.org/docs/TauCeti/Analysis/Variational/AllenCahn/SurfaceTension.html#TauCeti.AllenCahn.surfaceTension)), computed for the quartic double well. It is the normalising constant of the energy varifolds in 4.3.

### Roadmap coverage

**Layer 5 is partial.**
- *Done:* 5.1 in the scalar case F = F(x, z) on W^(1,p), the relaxation of 5.5, and the gap of 5.6 with its convex no-negative-gap theorem and the |z|^p check.
- *Missing:* the (p, q)-growth condition (5.2), the (p, q)-ellipticity condition (5.3), local minimizers (5.4), the vector-valued functional with u-dependence, and 5.6's non-convex negative-gap example and Maniá's functional.

**Layer 6 is partial.**
- *Done:* the deformations Ψ_t of 6.1 and 6.2's first-variation formula.
- *Missing:* a named definition of the inner variations, stationary and stable points, and the Alt–Caffarelli energy with its half-space theorem.

**Layer 4 is partial in the thinnest sense.** Only σ_W of 4.3 exists. Almgren–Pitts widths, almost minimizing varifolds, the Allen–Cahn energy varifolds and min-max hypersurfaces are absent.

**Layers 1, 2, 3 and 7 are untouched.** Searches for Q-points, Almgren's metric, ordered sheets, Q-valued Sobolev maps, the frequency function, the 𝐅-metric, sweepouts, the volume spectrum and the Möbius energy found nothing.

## The frontier

- **Growth, ellipticity and local minimizers (5.2–5.4).** These are definitions with computed Checks, such as the double-phase and Marcellini integrands, the harmonic local minimizers and restriction to subdomains. They sit directly on the existing integral functional, and nothing blocks them.
- **The Alt–Caffarelli half-space solution (6.2).** What remains is the energy `altCaffarelliEnergy`, the definitions of stationary and stable points, and the theorem that λx_n⁺ is stationary exactly when λ = Q. The existing first-variation formula needs a C¹ integrand, so it does not apply to the indicator term, and that term needs its own computation.
- **Negative gaps without convexity (5.6 Checks).** The sawtooth example with F(z) = 2z⁴ − 2z² + 1 on (0, 1), which shows that ℒ can be negative under (4, 4)-growth, and Maniá's functional are both still to be done.
- **Q-points and Almgren's metric (1.1).** Starting the independent Layers 1–2 strand needs `qPoint`, `qDist` and the isometry of the Q-points of ℝ onto the ordered cone (`qDist_eq_dist_sortedValues`), all on Mathlib's `Sym`.
- **The Möbius energy (7.1).** This needs the definition on rectifiable Jordan curves, with the round circle's value 4 and a polygon's value ∞. Its prerequisites are GeometricMeasureTheory's arclength and its reparametrisation invariance.
