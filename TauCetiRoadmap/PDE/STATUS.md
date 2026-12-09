<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.7 W^{2,p} bound C‖f‖_p with constant uniform in the VMO modulus is proved only for p ≥ n + 1","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"c30d925d7d8ab43d4c259bfb5c78ec49edd7468f1d3966f75f9a50ff946ecaff","roadmap":"PDE","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The headline targets of every layer are proved. This runs from Sobolev spaces on Lipschitz domains through linear elliptic and parabolic theory to the Strichartz estimates and quasilinear existence. One elliptic statement is still narrower than the README asks: the Chiarenza–Frasca–Longo bound `‖u‖_{W^{2,p}} ≤ C‖f‖_p` has a constant that is uniform in the VMO modulus only for `p ≥ n + 1`.

### Named results

- **The global Schauder theory** — on a bounded domain with `C^{2,α}` boundary, solutions of `aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu = f` with Hölder coefficients satisfy [the global `C^{2,α}` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_holderOnWith_iteratedFDeriv_two_closure_of_sum_smul_fderiv_fderiv_add_fderiv_add_mul). For `c ≤ 0`, [the Dirichlet problem is uniquely solvable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/Solvability.html#TauCeti.CkHolderSpaceOn.existsUnique_sub_mem_vanishingOnFrontierSubmodule_and_nonDivergenceOperatorL_eq).
- **The Chiarenza–Frasca–Longo theorem** — on `C^{1,1}` domains with VMO leading coefficients, [the Dirichlet problem is uniquely solvable in `W^{2,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO) in every dimension.
- **Meyers' estimate below `2` on `C¹` domains** — on a bounded domain with `C¹` graph boundary, the Laplacian is [`W^{1,q}_0`-regular for every `2 < q < ∞`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Boundary/LaplacianPerturbation/C1GraphBoundary.html#TauCeti.PDE.exists_laplacianW1q0Regular_of_hasC1GraphBoundary). This is the hypothesis Meyers' well-posedness for `−div(a∇u) = div F` below `p = 2` was waiting for, so the lower range of §5.2 now holds on such domains.
- **Parabolic Schauder isomorphisms at every order** — for coefficients in `C^{k+α}_{par}`, the Cauchy problem is [an isomorphism of parabolic Hölder spaces of order `k`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE), and so is the terminal-value problem. Both inverses [depend continuously on the coefficients in operator norm](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.continuousAt_inverse_terminalDataL_euclidean).
- **The Strichartz estimates for the Schrödinger equation** — for `i∂ₜu + cΔu = G`, the solution at any admissible pair is controlled by the data and by the forcing in the dual of any other admissible pair. This includes the Keel–Tao endpoint for `n ≥ 3` ([`exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le)).

### Notable definitions and infrastructure

- [Lipschitz shears act on `W^{1,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Shear.html#TauCeti.W1p.compShearAlongEquivL) as isomorphisms for every `p`. This is what moves Sobolev functions between a Lipschitz domain and its flattened charts.
- Compactness for VMO coefficients: elliptic coefficient fields with a common VMO modulus have [an almost everywhere convergent subsequence](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/VanishingMeanOscillation/Compactness.html#TauCeti.PDE.exists_memVMO_and_subseq_tendsto_ae_of_vmoModulus_le) whose limit is again in VMO. Strong solutions [pass to weak limits](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/WeakLimit.html#TauCeti.PDE.ae_traceCLM_comp_add_inner_add_mul_eq_of_tendsto_toWeakSpace). These are the inputs a contradiction argument for VMO-uniform estimates needs.
- The Sobolev embedding and [Morrey's embedding](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/HolderEmbedding.html#TauCeti.W1p.exists_morreyEmbeddingL_of_restrictL_comp_eq_id) hold on any open set with a bounded extension operator. This decouples the embeddings from any particular boundary geometry.

### Roadmap coverage

- **Layers 1–4 and 6–9** are done. Layer 2 now has [the John–Nirenberg inequality on Euclidean balls](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/JohnNirenberg.html#TauCeti.exists_measure_lt_norm_sub_setAverage_ball_le_exp_bmoSeminorm) in the form §2.4 states it. Layer 4 runs through the Fredholm alternative, the Dirichlet, mixed and Neumann spectra, and the pure Neumann problem on Lipschitz domains. Layer 6 includes the coefficient dependence of §6.8, and Layer 9 includes Leray–Schauder existence with the global `C^{2,α}` bootstrap.
- **Layer 5** is done except for one uniformity in §5.7. For every `1 < p < ∞`, the global estimate [`‖u‖_{W^{2,p}} ≤ C(‖f‖_p + ‖u‖_p)`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/CurvedBoundary/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_vmoModulus_le_of_lipschitzWith_fderiv_graph) on `C^{1,1}` domains has a constant uniform in the VMO modulus. The README's form without `‖u‖_p` has that uniformity only for `p ≥ n + 1`. The §5.2 lower Meyers range is now unconditional on `C¹` domains.

## The frontier

- **The uniform Chiarenza–Frasca–Longo estimate below `p = n + 1`** (§5.7): what remains is to drop the `‖u‖_p` term from the VMO-uniform `W^{2,p}` estimate when `1 < p < n + 1`, leaving a constant that depends on the coefficients only through `Λ/λ` and the VMO modulus. The compactness, weak-limit and Ehrling inputs for a contradiction argument are in place, but the estimate itself is not established.
