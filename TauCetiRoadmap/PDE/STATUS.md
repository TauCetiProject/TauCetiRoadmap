<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.8: bounded W^{1,p} composition with Lipschitz shears","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the pure Neumann problem beyond one dimension (§4.5)","state":"partial"},{"id":"Layer 5","remaining":"global C^{2,α} estimate and classical solvability on C^{2,α} domains (§5.6); W^{2,p} existence on C^{1,1} domains for n ≥ 2 (§5.7)","state":"partial"},{"id":"Layer 6","remaining":"F27.5 order-k variable-coefficient isomorphism and estimate, F27.6 above order 0","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"the full wave endpoint (cos/sin and retarded) and the q = ∞ wave pairs","state":"partial"},{"id":"Layer 9","remaining":"§9.3: parameter families with upper semicontinuity; the C^{2,α} bootstrap from the weak solutions of §9.2","state":"partial"}],"readme_sha":"2200ba800f79cf3ab381be8de6fd8ecc72d43368b5d290bdf94866c7613f31cf","roadmap":"PDE","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3 and 7 are done. Layer 4 lacks only the pure Neumann problem beyond one dimension, and Layer 8's Schrödinger half is complete. The other layers are partial with named gaps. The largest is linear global Schauder theory on `C^{2,α}` domains.

### Named results

- **The Strichartz estimates for the Schrödinger equation** — for `i∂ₜu + cΔu = G`, the solution at any admissible pair is controlled by the data and by the forcing in the dual of any other admissible pair. This includes the Keel-Tao endpoint for `n ≥ 3` ([`exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le)). The excluded planar pair `(2, ∞)` is [refuted](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/ExcludedPair.html#TauCeti.not_exists_enorm_integral_schrodingerPropagator_neg_le_of_finrank_eq_two).
- **De Giorgi's theorem** — weak solutions of divergence-form equations with measurable, uniformly elliptic coefficients are locally Hölder continuous in every dimension ([`exists_holderOnWith_preciseRepresentative`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/HolderContinuity.html#TauCeti.PDE.exists_holderOnWith_preciseRepresentative)). It also holds [with lower-order terms and a mass coefficient of either sign](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/LowerOrder/SignChangingMass.html#TauCeti.PDE.exists_holderOnWith_preciseRepresentative_lowerOrder_of_memLp_add_divergence_of_mul_sq_le).
- **The Krylov-Safonov Harnack inequality** — nonnegative `W^{2,n}` strong solutions of `aⁱʲ∂ᵢⱼu = f` with bounded measurable elliptic coefficients satisfy `sup u ≤ C(inf u + r‖f‖_n)` on half the ball ([`exists_preciseRepresentative_le_mul_add_of_sum_mul_iteratedGradient_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/KrylovSafonov/Sobolev.html#TauCeti.PDE.exists_preciseRepresentative_le_mul_add_of_sum_mul_iteratedGradient_eq)).
- **Meyers' theorem** — with inverse-coercive measurable coefficients, gradients of solutions are integrable slightly beyond `L²` [up to the boundary](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/InverseCoercive/Meyers.html#TauCeti.PDE.IsUniformlyEllipticAE.exists_memLp_gradient_divergence), and the Dirichlet problem is well posed in `W^{1,p}_0` slightly below `2`.
- **The Courant-Fischer min-max principle for mixed eigenvalues** — the min-max values of a symmetric form that is coercive after a shift come with an [orthonormal eigenbasis of `L²(Ω)`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Spectrum/Mixed/MinMax.html#TauCeti.PDE.exists_hilbertBasis_mixedEigenvalue). For `−Δ` on a bounded Lipschitz domain, each eigenvalue's multiplicity [is the number of times it occurs in the sequence](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Spectrum/Mixed/Multiplicity.html#TauCeti.PDE.finrank_eigenspace_mixedSolutionOperator_laplacian_of_isLipschitzDomain).

### Notable definitions and infrastructure

- [Domains with `C^{2,α}` boundary](https://taucetiproject.org/docs/TauCeti/Analysis/Holder/C2HolderBoundary/Basic.html#Set.HasC2HolderBoundary) have flattening charts at every boundary point. They are the setting for the global Schauder estimate and the quasilinear `C^{2,α}` estimate.
- [The method of continuity with a compact error](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/MethodOfContinuity.html#ContinuousLinearMap.existsUnique_mem_apply_eq_of_compact_estimate_lineMap) turns a uniform a priori estimate along a path of operators into solvability. §5.6 prescribes this route.
- [Rapidly decreasing families of symbols](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ParametricInversion.html#TauCeti.IsRapidlyDecreasingFamily) allow differentiation under an inverse Fourier integral, jointly in time and space. They already make the forced wave solution [a classical `C²` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Classical/Forced.html#TauCeti.contDiff_uncurry_waveForcedSolution), which is what the comparison with classical solutions in §8.3 needs.

### Roadmap coverage

- **Layers 2, 3 and 7** are done. Layer 7's homogeneous scale is now backed by the theorem that [tempered distributions with spectrum at the origin are exactly the polynomials](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TemperedDistribution/Polynomial.html#TemperedDistribution.isVanishingOn_fourier_compl_zero_iff_mem_polynomialFunctions).
- **Layer 4** is done except for §4.5's pure Neumann problem, which is proved only on an interval. §4.6 now has multiplicities, plus the interval's Neumann and mixed eigenvalues by min-max, which strictly interlace with the Dirichlet eigenvalues.
- **Layer 1** has §1.1-1.7. In §1.8 it has admissible boundary parts, the trace characterization, dilation scaling of the Poincaré-Friedrichs constant, and the [rooms-and-passages](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/Examples/RoomsAndPassages.html#TauCeti.roomsAndPassages) counterexample. Bounded `W^{1,p}` composition with Lipschitz shears is not established.
- **Layer 5** has its `W^{1,p}` theory on both sides of `2`, De Giorgi-Nash-Moser, Krylov-Safonov, and the `W^{2,p}` estimate on bounded `C^{1,1}` domains for VMO coefficients. It lacks the global `C^{2,α}` estimate with classical solvability (§5.6), and it lacks `W^{2,p}` existence on domains for `n ≥ 2`.
- **Layer 6** has F27.1-F27.4, now including the translation covariance of §6.6. F27.5 lacks the order-`k` variable-coefficient isomorphism, and F27.6 exists only at the base order.
- **Layer 8** has every Schrödinger estimate of §8.2. On the wave side, it lacks the full endpoint (the cos/sin and retarded forms) and the `q = ∞` pairs.
- **Layer 9** has existence in every dimension and a global quasilinear `C^{2,α}` estimate with boundary values. The supplied material does not show §9.3's parameter families, or that the bootstrap starts from the weak solutions of §9.2.

## The frontier

- **Linear global Schauder theory** (§5.6): the global `C^{2,α}` estimate on a `C^{2,α}` domain, followed by classical solvability via the method of continuity. The flattening charts, flat-boundary regularity and the abstract continuity method are all in place.
- **`W^{2,p}` solvability on `C^{1,1}` domains** (§5.7): existence for `n ≥ 2`. The a priori estimate already holds, uniformly in the VMO modulus.
- **The pure Neumann problem in every dimension** (§4.5): solvability exactly when `∫f + ∫h = 0`, with uniqueness up to constants. The Fredholm alternative and the Neumann kernel are both available.
- **Lipschitz shears** (§1.8): bounded composition `W^{1,p}(V) → W^{1,p}(U)` with `∇(u ∘ Φ) = DΦᵀ(∇u ∘ Φ)`. [Linear changes of variables](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/ChangeOfVariables.html#TauCeti.W1p.compContinuousLinearEquivL) are done, but the mollified-shear limit is not.
- **The wave endpoint** (§8.3): the full cos/sin and retarded endpoint estimates, and the `q = ∞` pairs.
