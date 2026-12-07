<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.3 scaled C^{1,β} estimate for 1 \u003c q \u003c 2 in one dimension (an interval version holds)","state":"done"},{"id":"Layer 6","remaining":"§6.8 operator-norm continuity of the order-k terminal inverse","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"2200ba800f79cf3ab381be8de6fd8ecc72d43368b5d290bdf94866c7613f31cf","roadmap":"PDE","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's headline targets are proved, from Sobolev spaces on Lipschitz domains through linear elliptic and parabolic theory to Strichartz estimates and quasilinear existence. What remains are a few narrower statements than the README asks for and some README checks that need correcting.

### Named results

- **The global Schauder theory** — on a bounded domain with `C^{2,α}` boundary, solutions of `aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu = f` with Hölder coefficients satisfy [the global `C^{2,α}` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_holderOnWith_iteratedFDeriv_two_closure_of_sum_smul_fderiv_fderiv_add_fderiv_add_mul), and for `c ≤ 0` [the Dirichlet problem is uniquely solvable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/Solvability.html#TauCeti.CkHolderSpaceOn.existsUnique_sub_mem_vanishingOnFrontierSubmodule_and_nonDivergenceOperatorL_eq) by the method of continuity.
- **The Chiarenza-Frasca-Longo theorem** — on `C^{1,1}` domains with VMO leading coefficients, [the Dirichlet problem is uniquely solvable in `W^{2,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO), in every dimension.
- **The pure Neumann problem** — on bounded Lipschitz domains it is [solvable exactly when `∫f + ∫h = 0`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Neumann/Solvability.html#TauCeti.PDE.exists_forall_energyFormH1_eq_setIntegral_add_frontierTrace_iff), with uniqueness up to constants.
- **Parabolic Schauder isomorphisms at every order** — for coefficients in `C^{k+α}_{par}`, the Cauchy problem is [an isomorphism of parabolic Hölder spaces of order `k`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE), and so is [the terminal-value problem](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanTerminalDataCLE).
- **The Strichartz estimates for the Schrödinger equation** — for `i∂ₜu + cΔu = G`, the solution at any admissible pair is controlled by the data and by the forcing in the dual of any other admissible pair, including the Keel-Tao endpoint for `n ≥ 3` ([`exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le)).

### Notable definitions and infrastructure

- [Lipschitz shears act on `W^{1,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Shear.html#TauCeti.W1p.compShearAlongEquivL) as isomorphisms for every `p`. This is what moves Sobolev functions between a Lipschitz domain and its flattened charts.
- [`W^{1,q}_0`-regularity of the Laplacian](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Boundary/LaplacianPerturbation.html#TauCeti.PDE.LaplacianW1q0Regular) is a domain hypothesis under which Meyers' estimate below `2` holds for the usual weak solutions.
- [Hopf's lemma with a flux term inside the divergence](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/DivergenceFormHopf/Flux.html#TauCeti.PDE.exists_pos_mul_le_sub_of_forall_energyFormH1_add_setIntegral_flux_nonneg) covers Rosales' class of weak supersolutions with Hölder coefficients.

### Roadmap coverage

- **Layer 1** is done, including all of §1.8: admissible boundary parts, Lipschitz shears for every `p`, the trace characterisation and Poincaré-Friedrichs.
- **Layers 2, 3, 7 and 8** are done. Layer 3's divergence-form Hopf lemma includes the `bⁱu` term inside the divergence.
- **Layer 4** is done, through the Fredholm alternative, the mixed problem, the pure Neumann problem with boundary flux, and the Dirichlet, mixed and Neumann spectra.
- **Layer 5** is done: De Giorgi-Nash-Moser, Meyers, Krylov-Safonov, the global Schauder theory on `C^{2,α}` domains and `W^{2,p}` solvability on `C^{1,1}` domains. The scaled `C^{1,β}` estimate of §5.3 assumes `q ≥ 2`, which only excludes `1 < q < 2` in one dimension, where an interval version holds.
- **Layer 6** is done: evolution spaces, Galerkin and Lions existence, the heat semigroup, parabolic Hölder spaces, the order-`k` isomorphisms of F27.5 and their weighted forms in F27.6 (for instance [conjugation by a spatial weight at every order](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Weight/Iterated.html#TauCeti.ParabolicCkHolderSpace.exp_mul_parabolicOperatorL_euclideanWeightedCoeff)). Improved regularity covers [non-symmetric, time-dependent coefficients](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/NonsymmetricCoefficient.html#TauCeti.PDE.exists_memLp_hasWeakLineDerivOn_valueL_energyFormH1_of_lipschitzOnWith_of_lipschitz).
- **Layer 9** is done: Leray-Schauder existence, [upper semicontinuity of the solution sets](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Quasilinear/ContinuousFrozenSolution.html#TauCeti.PDE.eventually_setOf_exists_forall_energyFormH1_quasilinear_eq_subset) in the parameter, and [the global `C^{2,α}` bootstrap](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Quasilinear/GlobalSecondDerivatives.html#TauCeti.PDE.exists_sub_mem_w1p0Submodule_forall_energyFormH1_quasilinear_eq_and_value_ae_eq_extend) from the weak solutions.

## The frontier

- **The order-`k` terminal inverse** (§6.8): it has a difference bound in the coefficients, but no theorem stating operator-norm continuity, unlike the initial-value inverse.
- **The scaled `C^{1,β}` estimate for `q < 2`** (§5.3): reaching `1 < q < 2` in one dimension needs either a translation of the interval result or a Campanato argument with bounded `u`.
- **README checks to correct** (§4.3, §5.7): `f = (0, 1)` is not orthogonal to `span(−1, 1)`, and the Hessian of the solution of `Δu = 1_B` in the plane is bounded, so both checks are false as stated. The separate `n ≥ 3` and `n = 2` routes of §5.7 are no longer needed.
