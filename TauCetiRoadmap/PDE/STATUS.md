<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"c30d925d7d8ab43d4c259bfb5c78ec49edd7468f1d3966f75f9a50ff946ecaff","roadmap":"PDE","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The headline targets of all nine layers are now proved. They run from Sobolev spaces on Lipschitz domains through linear elliptic and parabolic theory to the Strichartz estimates and quasilinear existence. The last narrower statement was the Chiarenza–Frasca–Longo bound, whose constant was uniform in the VMO modulus only for `p ≥ n + 1`. It now holds for every `1 < p < ∞`.

### Named results

- **The global Schauder theory** — on a bounded domain with `C^{2,α}` boundary, solutions of `aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu = f` with Hölder coefficients satisfy [the global `C^{2,α}` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_holderOnWith_iteratedFDeriv_two_closure_of_sum_smul_fderiv_fderiv_add_fderiv_add_mul), and for `c ≤ 0` [the Dirichlet problem is uniquely solvable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/Solvability.html#TauCeti.CkHolderSpaceOn.existsUnique_sub_mem_vanishingOnFrontierSubmodule_and_nonDivergenceOperatorL_eq).
- **The Chiarenza–Frasca–Longo theorem** — on `C^{1,1}` domains with VMO leading coefficients, [the Dirichlet problem is uniquely solvable in `W^{2,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO) in every dimension. The bound [`‖u‖_{W^{2,p}} ≤ C‖f‖_p`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_traceCLM_comp_iteratedGradient_add_mul_eq_of_forall_vmoModulus_le) has a constant that sees the coefficients only through `λ`, `Λ`, the bound on `c` and the VMO modulus, for every `1 < p < ∞`.
- **Meyers' estimate below `2` on `C¹` domains** — on a bounded domain with `C¹` graph boundary, the Laplacian is [`W^{1,q}_0`-regular for every `2 < q < ∞`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Boundary/LaplacianPerturbation/C1GraphBoundary.html#TauCeti.PDE.exists_laplacianW1q0Regular_of_hasC1GraphBoundary). This is the hypothesis that Meyers' well-posedness for `−div(a∇u) = div F` below `p = 2` requires.
- **Parabolic Schauder isomorphisms at every order** — for coefficients in `C^{k+α}_{par}`, the Cauchy problem is [an isomorphism of parabolic Hölder spaces of order `k`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE), and so is the terminal-value problem. Both inverses [depend continuously on the coefficients](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.continuousAt_inverse_terminalDataL_euclidean).
- **The Strichartz estimates for the Schrödinger equation** — for `i∂ₜu + cΔu = G`, the solution at any admissible pair is controlled by the data and by the forcing in the dual of any other admissible pair. This includes the Keel–Tao endpoint for `n ≥ 3` ([`exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le)).

### Notable definitions and infrastructure

- [Lipschitz shears act on `W^{1,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Shear.html#TauCeti.W1p.compShearAlongEquivL) as isomorphisms for every `p`. This is what moves Sobolev functions between a Lipschitz domain and its flattened charts.
- Compactness for VMO coefficients: coefficient fields with a common VMO modulus have [an almost everywhere convergent subsequence](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/VanishingMeanOscillation/Compactness.html#TauCeti.PDE.exists_memVMO_and_subseq_tendsto_ae_of_vmoModulus_le), and strong solutions [pass to weak limits](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/WeakLimit.html#TauCeti.PDE.ae_traceCLM_comp_add_inner_add_mul_eq_of_tendsto_toWeakSpace). Together they made the VMO-uniform constant possible.
- The Sobolev embedding and [Morrey's embedding](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/HolderEmbedding.html#TauCeti.W1p.exists_morreyEmbeddingL_of_restrictL_comp_eq_id) hold on any open set with a bounded extension operator. This frees the embeddings from any particular boundary geometry. On bounded convex domains, Morrey's embedding also comes [with an explicit constant](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Convex.html#TauCeti.W1p.exists_morreyEmbeddingL_of_convex).

### Roadmap coverage

All nine layers are done. Layer 2 includes the John–Nirenberg inequality on Euclidean balls and the Coifman–Rochberg–Weiss commutator theorem for Calderón–Zygmund operators with a standard kernel. Layer 4 runs through the Fredholm alternative and the Dirichlet, mixed and Neumann spectra on Lipschitz domains. Layer 5 is now complete. It includes §5.4's weak Harnack inequality with lower-order terms and §5.7's VMO-uniform constant. Layer 6 includes the coefficient dependence of §6.8, and Layer 9 includes Leray–Schauder existence with the global `C^{2,α}` bootstrap.

## The frontier

- **No README milestone remains open.** The supplied material records no unproved target in any layer. Recent work has gone into sharpness checks and boundary cases rather than new headline theorems.
- **A single-radius Chiarenza–Frasca–Longo constant below `p = n + 1`** — this is optional. For `p ≥ n + 1` the uniform constant depends on the VMO modulus only through one radius where it is small. For `1 < p < n + 1` it depends on the whole modulus. The README asks for no more than that, but the sharper form is not established.
