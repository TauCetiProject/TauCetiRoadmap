<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"54607b68de76d9fdc89559c282e3ef9fb5e36f0026e300b5ecc34ad3e0ff1b33","roadmap":"PDE","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All nine layers have their headline targets proved. They run from Sobolev spaces on Lipschitz domains, through linear elliptic and parabolic theory, to the Strichartz estimates and quasilinear existence. Current work makes finished results stronger: weaker hypotheses, lower-order terms, constants that depend only on `Λ/λ`, and the README's sharpness checks.

### Named results

- **The global Schauder theory**: on a bounded domain with `C^{2,α}` boundary, solutions of `aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu = f` with Hölder coefficients satisfy [the global `C^{2,α}` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_holderOnWith_iteratedFDeriv_two_closure_of_sum_smul_fderiv_fderiv_add_fderiv_add_mul). For `c ≤ 0`, [the Dirichlet problem is uniquely solvable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/Solvability.html#TauCeti.CkHolderSpaceOn.existsUnique_sub_mem_vanishingOnFrontierSubmodule_and_nonDivergenceOperatorL_eq), and the estimate also holds [normalized by the ellipticity constant](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_abs_le_and_holderOnWith_iteratedFDeriv_two_closure_of_add_fderiv_add_mul_of_nonpos_of_le_mul).
- **The Chiarenza–Frasca–Longo theorem**: on `C^{1,1}` domains with VMO leading coefficients, [the Dirichlet problem is uniquely solvable in `W^{2,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO). The bound `‖u‖_{W^{2,p}} ≤ C‖f‖_p` holds [with a drift, uniformly in the VMO modulus](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_traceCLM_comp_iteratedGradient_add_inner_add_mul_eq_of_forall_vmoModulus_le), for every `1 < p < ∞`.
- **Harnack inequalities in both forms**: in divergence form there are [Moser's Harnack inequality](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Harnack.html#TauCeti.PDE.exists_ae_ae_value_le_mul_value) and his [weak Harnack inequality](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Harnack.html#TauCeti.PDE.exists_ae_setAverage_rpow_rpow_inv_le_mul_value). In non-divergence form, the Aleksandrov–Bakelman–Pucci estimate leads to [the Krylov–Safonov Harnack inequality for strong solutions](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/KrylovSafonov/Sobolev.html#TauCeti.PDE.exists_preciseRepresentative_le_mul_add_of_abs_sum_mul_iteratedGradient_le), and the weak Harnack inequality also holds [on concentric balls](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/KrylovSafonov/WeakHarnack.html#TauCeti.PDE.exists_eLpNorm_ball_le_mul_rpow_mul_add_eLpNorm_posPart_of_wkp).
- **Parabolic Schauder isomorphisms at every order**: for coefficients in `C^{k+α}_{par}`, the Cauchy problem is [an isomorphism of parabolic Hölder spaces of order `k`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE). So is the terminal-value problem. The inverses depend continuously on the coefficients and [commute with spatial translations](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Translation.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE_symm_translate).
- **The Strichartz estimates for the Schrödinger equation**: for `i∂ₜu + cΔu = G`, the data and forcing control the solution at any admissible pair, with the forcing in the dual of any other admissible pair. This includes [the Keel–Tao endpoint](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le) for `n ≥ 3`.

### Notable definitions and infrastructure

- [Meyers–Serrin density](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/MeyersSerrin.html#TauCeti.Wkp.dense_contDiffOn_representatives): smooth functions are dense in `W^{k,p}(Ω)` at every order on arbitrary open sets, so classical computations pass to Sobolev classes without boundary hypotheses.
- [Campanato's characterization of Hölder continuity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Campanato.html#TauCeti.MeasureTheory.exists_holderWith_ae_eq_iff_forall_setAverage_norm_sub_le): a function is a.e. `α`-Hölder exactly when its mean oscillation on balls of radius `r` is `O(r^α)`. This is the bridge from integral decay to pointwise regularity.
- [Calderón–Zygmund operators modulo constants](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/EssentiallyBounded.html#TauCeti.IsApplyModConst): this gives `T f` a meaning, unique up to a constant, for essentially bounded `f` outside `L²`. It is what lets `L^∞ → BMO` be stated on all of `L^∞`.

### Roadmap coverage

All nine layers are done.

- **Layer 1** includes Meyers–Serrin density, Morrey's embedding, [Trudinger's exponential integrability](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Trudinger.html#TauCeti.W1p.setLIntegral_exp_abs_value_div_rpow_le), the fundamental theorem of calculus for weak derivatives, and the half-space trace, whose kernel is `W^{1,p}_0`.
- **Layer 2** has John–Nirenberg, Coifman–Rochberg–Weiss, Calderón–Zygmund in strong type, Campanato's theorem, and [the `L^∞ → BMO` bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/EssentiallyBounded.html#TauCeti.IsApplyModConst.bmoSeminorm_le) for every essentially bounded function.
- **Layer 3** has the Newtonian potential theorem in every dimension, the half-plane Green kernel, Weyl's lemma, ABP with lower-order terms, the strong maximum principle for weak subsolutions, and Perron's method under the exterior sphere condition.
- **Layer 4** solves the Dirichlet problem on Lipschitz domains and has the Dirichlet spectrum with its Rayleigh principle.
- **Layer 5** has De Giorgi–Nash–Moser and Krylov–Safonov. Boundary De Giorgi on flat boundaries allows lower-order terms, and the global Hölder estimate provably fails at `q = d/2`.
- **Layer 6** has the heat semigroup on `Lᵖ`, the Gelfand-triple energy identity, and Evans' interior `L²(H²)` estimate for coefficients Lipschitz in time.
- **Layers 7 and 8** carry their sharpness checks.
- **Layer 9** has Leray–Schauder existence with the global `C^{2,α}` bootstrap.

## The frontier

- **No README milestone remains open.** The supplied material records no unproved target in any layer.
- **A single-radius Chiarenza–Frasca–Longo constant below `p = n + 1`** (optional): for `p ≥ n + 1`, the [Dirichlet a priori estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_traceCLM_comp_iteratedGradient_add_inner_add_mul_eq_of_vmoModulus_le) needs smallness of the VMO modulus at only one radius. For `1 < p < n + 1`, the index still has only the version that depends on the whole modulus. The README asks for no more than that.
