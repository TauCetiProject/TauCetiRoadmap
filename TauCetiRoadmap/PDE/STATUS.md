<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"54607b68de76d9fdc89559c282e3ef9fb5e36f0026e300b5ecc34ad3e0ff1b33","roadmap":"PDE","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All nine layers have their headline targets proved. They run from Sobolev spaces on Lipschitz domains, through linear elliptic and parabolic theory, to the Strichartz estimates and quasilinear existence. Current work strengthens finished results with weaker hypotheses, lower-order terms, uniform constants and the README's sharpness checks.

### Named results

- **The global Schauder theory**: on a bounded domain with `C^{2,α}` boundary, solutions of `aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu = f` with Hölder coefficients satisfy [the global `C^{2,α}` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_holderOnWith_iteratedFDeriv_two_closure_of_sum_smul_fderiv_fderiv_add_fderiv_add_mul). For `c ≤ 0`, [the Dirichlet problem is uniquely solvable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/Solvability.html#TauCeti.CkHolderSpaceOn.existsUnique_sub_mem_vanishingOnFrontierSubmodule_and_nonDivergenceOperatorL_eq).
- **The Chiarenza–Frasca–Longo theorem**: on `C^{1,1}` domains with VMO leading coefficients, [the Dirichlet problem is uniquely solvable in `W^{2,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO). The bound `‖u‖_{W^{2,p}} ≤ C‖f‖_p` holds [with a drift, uniformly in the VMO modulus, for every `1 < p < ∞`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_traceCLM_comp_iteratedGradient_add_inner_add_mul_eq_of_forall_vmoModulus_le).
- **Harnack inequalities in both forms**: in divergence form, nonnegative weak solutions satisfy [Moser's Harnack inequality](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Harnack.html#TauCeti.PDE.exists_ae_ae_value_le_mul_value), and supersolutions satisfy [Moser's weak Harnack inequality](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Harnack.html#TauCeti.PDE.exists_ae_setAverage_rpow_rpow_inv_le_mul_value). In non-divergence form, the Aleksandrov–Bakelman–Pucci estimate with lower-order terms leads to [the Krylov–Safonov Harnack inequality for strong solutions](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/KrylovSafonov/Sobolev.html#TauCeti.PDE.exists_preciseRepresentative_le_mul_add_of_abs_sum_mul_iteratedGradient_le). It also gives interior Hölder estimates, and both hold for local strong solutions as well.
- **Parabolic Schauder isomorphisms at every order**: for coefficients in `C^{k+α}_{par}`, the Cauchy problem is [an isomorphism of parabolic Hölder spaces of order `k`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE). So is the terminal-value problem, and the inverses depend continuously on the coefficients.
- **The Strichartz estimates for the Schrödinger equation**: for `i∂ₜu + cΔu = G`, data and forcing control the solution at any admissible pair, with the forcing in the dual of any other admissible pair. This includes [the Keel–Tao endpoint](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le) for `n ≥ 3`.

### Notable definitions and infrastructure

- [Lipschitz shears act on `W^{1,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Shear.html#TauCeti.W1p.compShearAlongEquivL) as isomorphisms for every `p`. This moves Sobolev functions between a Lipschitz domain and its flattened charts.
- [Meyers–Serrin density](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/MeyersSerrin.html#TauCeti.Wkp.dense_contDiffOn_representatives): smooth functions are dense in `W^{k,p}(Ω)` at every order on arbitrary open sets. Classical computations therefore pass to Sobolev classes without boundary hypotheses.
- [Campanato's characterization of Hölder continuity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Campanato.html#TauCeti.MeasureTheory.exists_holderWith_ae_eq_iff_forall_setAverage_norm_sub_le): a function is a.e. `α`-Hölder exactly when its mean oscillation on balls of radius `r` is `O(r^α)`. This is the bridge from integral decay to pointwise regularity.

### Roadmap coverage

All nine layers are done.

- **Layer 1** includes Meyers–Serrin density, Morrey's embedding on any domain with a bounded extension operator, and [Trudinger's exponential integrability](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Trudinger.html#TauCeti.W1p.setLIntegral_exp_abs_value_div_rpow_le). It also has the fundamental theorem of calculus for weak derivatives on an interval, and the half-space trace, whose kernel is `W^{1,p}_0`.
- **Layer 2** has John–Nirenberg, Coifman–Rochberg–Weiss, Calderón–Zygmund in strong type, and Campanato's theorem.
- **Layer 3** has the Newtonian potential theorem in every dimension, with the potential [vanishing at infinity](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/Potential.html#TauCeti.tendsto_newtonianKernel_convolution_cocompact) for `n ≥ 3`. It also has the half-plane Green kernel, Weyl's lemma for locally integrable functions, ABP with lower-order terms, the [strong maximum principle for weak subsolutions with lower-order terms](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Strong.html#TauCeti.PDE.UniformlyEllipticOn.ae_value_eq_of_frequently_sub_lt_lowerOrder), and Perron's method under the exterior sphere condition.
- **Layer 4** solves the Dirichlet problem on Lipschitz domains, with boundary values read through the trace, and has the Dirichlet spectrum and its Rayleigh principle.
- **Layer 5** has De Giorgi–Nash–Moser, including oscillation decay with a drift, and Krylov–Safonov. It also has interior gradient Hölder continuity for `−Δu = −div G`, and the global Hölder estimate provably fails at `q = d/2`.
- **Layer 6** has the [heat semigroup on `Lᵖ`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/Semigroup.html#TauCeti.heatSemigroup), the energy identity in a Gelfand triple, and Evans' time-regularity theorem for coefficients Lipschitz in time.
- **Layers 7 and 8** carry their sharpness checks.
- **Layer 9** has Leray–Schauder existence with the global `C^{2,α}` bootstrap.

## The frontier

- **No README milestone remains open.** The supplied material records no unproved target in any layer.
- **A single-radius Chiarenza–Frasca–Longo constant below `p = n + 1`** (optional): for `p ≥ n + 1`, the uniform constant depends on the VMO modulus at only one radius, where the modulus is small. For `1 < p < n + 1`, the [estimate in the index](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_traceCLM_comp_iteratedGradient_add_inner_add_mul_eq_of_forall_vmoModulus_le) still depends on the whole modulus. The README asks for no more than that.
