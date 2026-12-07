<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea","ts":"2026-12-07T03:28:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.8: bounded W^{1,p} composition with Lipschitz shears","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the pure Neumann problem beyond one dimension (§4.5)","state":"partial"},{"id":"Layer 5","remaining":"global C^{2,α} estimate and classical solvability on C^{2,α} domains (§5.6); W^{2,p} existence on C^{1,1} domains for n ≥ 2 (§5.7)","state":"partial"},{"id":"Layer 6","remaining":"F27.5 order-k variable-coefficient isomorphism and estimate, F27.6 above order 0","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","remaining":"§9.3: parameter families with upper semicontinuity; the C^{2,α} bootstrap from the weak solutions of §9.2","state":"partial"}],"readme_sha":"2200ba800f79cf3ab381be8de6fd8ecc72d43368b5d290bdf94866c7613f31cf","roadmap":"PDE","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `268e28a` (2026-12-07T03:28:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3 and 7 are done, and so is Layer 8: the wave Strichartz estimates now reach the endpoint and the `(∞, r)` pairs. Layer 4 lacks only the pure Neumann problem beyond one dimension. Layers 1, 5, 6 and 9 are partial, with named gaps. The largest is linear global Schauder theory on `C^{2,α}` domains.

### Named results

- **The Strichartz estimates for the Schrödinger equation** — for `i∂ₜu + cΔu = G`, the solution at any admissible pair is controlled by the data and by the forcing in the dual of any other admissible pair. This includes the Keel-Tao endpoint for `n ≥ 3` ([`exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le)).
- **The Strichartz estimates for the wave equation** — for every wave-admissible pair with finite `r`, including the `q = 2` endpoint when `n ≥ 4` and the pairs `(∞, r)`, the free wave is bounded in `L^q_t L^r_x` by the `Ḣ^γ × Ḣ^{γ−1}` seminorms of its data ([`exists_eLpNorm_eLpNorm_waveCosPropagator_add_waveSinPropagator_le_eHomogeneousSobolevNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Sobolev/Seminorm.html#TauCeti.exists_eLpNorm_eLpNorm_waveCosPropagator_add_waveSinPropagator_le_eHomogeneousSobolevNorm), https://git.taucetiproject.org/taucetiproject/tauceti/pulls/12888). Besov data handle the case `r = ∞`.
- **De Giorgi's theorem** — weak solutions of divergence-form equations with measurable, uniformly elliptic coefficients are locally Hölder continuous in every dimension ([`exists_holderOnWith_preciseRepresentative`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/HolderContinuity.html#TauCeti.PDE.exists_holderOnWith_preciseRepresentative)).
- **The Krylov-Safonov Harnack inequality** — nonnegative `W^{2,n}` strong solutions of `aⁱʲ∂ᵢⱼu = f` with bounded measurable elliptic coefficients satisfy `sup u ≤ C(inf u + r‖f‖_n)` on half the ball ([`exists_preciseRepresentative_le_mul_add_of_sum_mul_iteratedGradient_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/KrylovSafonov/Sobolev.html#TauCeti.PDE.exists_preciseRepresentative_le_mul_add_of_sum_mul_iteratedGradient_eq)).
- **Meyers' theorem** — with measurable elliptic coefficients, gradients of solutions are integrable slightly beyond `L²` [up to the boundary](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/InverseCoercive/Meyers.html#TauCeti.PDE.IsUniformlyEllipticAE.exists_memLp_gradient_divergence), and the Dirichlet problem is well posed in `W^{1,p}_0` slightly below `2`.

### Notable definitions and infrastructure

- [Domains with `C^{2,α}` boundary](https://taucetiproject.org/docs/TauCeti/Analysis/Holder/C2HolderBoundary/Basic.html#Set.HasC2HolderBoundary) have flattening charts at every boundary point. They are the setting for the global Schauder estimate.
- [The method of continuity with a compact error](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/MethodOfContinuity.html#ContinuousLinearMap.existsUnique_mem_apply_eq_of_compact_estimate_lineMap) turns a uniform a priori estimate along a path of operators into solvability. §5.6 prescribes this route.
- [`W^{1,q}`-regularity of the Laplacian](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Boundary/LaplacianPerturbation.html#TauCeti.PDE.LaplacianW1qRegular) is a domain hypothesis that yields Meyers' estimates on both sides of `2` by perturbation. Any class of domains shown to satisfy it inherits those estimates.

### Roadmap coverage

- **Layers 2, 3 and 7** are done.
- **Layer 8** is done according to the supplied documentation:
  - every Schrödinger estimate of §8.2;
  - the wave estimates of §8.3 at the endpoint and at the `(∞, r)` pairs, with Besov and `Ḣ^γ` data and with retarded forcing;
  - uniqueness of weak solutions and agreement with classical solutions;
  - d'Alembert's formula in one dimension.
- **Layer 4** is done except for §4.5's pure Neumann problem, which is proved only on an interval. Its §4.6 spectra include the [Courant-Fischer min-max principle](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Spectrum/Mixed/MinMax.html#TauCeti.PDE.exists_hilbertBasis_mixedEigenvalue).
- **Layer 1** has §1.1-1.7 and most of §1.8, but bounded `W^{1,p}` composition with Lipschitz shears is not established.
- **Layer 5** has its `W^{1,p}` theory on both sides of `2`, the interior `H^{k+2}` estimate, De Giorgi-Nash-Moser, Krylov-Safonov, and the `W^{2,p}` estimate on `C^{1,1}` domains for VMO coefficients. It lacks two things: the global `C^{2,α}` estimate with classical solvability (§5.6), and `W^{2,p}` existence for `n ≥ 2` (§5.7).
- **Layer 6** has F27.1-F27.4. It lacks the order-`k` variable-coefficient isomorphism of F27.5, and F27.6 exists only at order zero.
- **Layer 9** has existence in every dimension and a global quasilinear `C^{2,α}` estimate. The supplied material does not show §9.3's parameter families.

## The frontier

- **Linear global Schauder theory** (§5.6): the global `C^{2,α}` estimate on a `C^{2,α}` domain, followed by classical solvability via the method of continuity. The flattening charts, flat-boundary regularity and the abstract continuity method are in place.
- **`W^{2,p}` solvability on `C^{1,1}` domains** (§5.7): existence for `n ≥ 2`. The a priori estimate already holds, uniformly in the VMO modulus.
- **The pure Neumann problem in every dimension** (§4.5): solvability exactly when `∫f + ∫h = 0`, with uniqueness up to constants. The Fredholm alternative and the Neumann kernel are both available.
- **Lipschitz shears** (§1.8): bounded composition `W^{1,p}(V) → W^{1,p}(U)` with `∇(u ∘ Φ) = DΦᵀ(∇u ∘ Φ)`. [Linear changes of variables](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/ChangeOfVariables.html#TauCeti.W1p.compContinuousLinearEquivL) are done, but the mollified-shear limit is not.
- **Parabolic estimates at every order** (§6.8, F27.5): the order-`k` isomorphism and estimate for variable coefficients, after which F27.6's spatial weights can be lifted above order zero.
