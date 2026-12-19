<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"1d6a8ac64b727b6ae196f7180bc4dad2759c9ebc","ts":"2026-12-18T16:12:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"a9649ee8291937cab18b03fad62ac8cac76692b7a5d0c35b3ed6d2ddb7e120fd","roadmap":"PDE","to_sha":"1d6a8ac64b727b6ae196f7180bc4dad2759c9ebc"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `1d6a8ac` (2026-12-18T16:12:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All nine layers have their headline targets proved. They run from Sobolev spaces on Lipschitz domains, through linear elliptic and parabolic theory, to the Strichartz estimates and quasilinear existence. Current work makes finished results stronger: weaker hypotheses, constants that depend only on `Λ/λ`, and the README's sharpness checks.

### Named results

- **The global Schauder theory**: on a bounded domain with `C^{2,α}` boundary, solutions of `aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu = f` with Hölder coefficients satisfy [the global `C^{2,α}` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_holderOnWith_iteratedFDeriv_two_closure_of_sum_smul_fderiv_fderiv_add_fderiv_add_mul). For `c ≤ 0`, [the Dirichlet problem is uniquely solvable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/Solvability.html#TauCeti.CkHolderSpaceOn.existsUnique_sub_mem_vanishingOnFrontierSubmodule_and_nonDivergenceOperatorL_eq).
- **The Chiarenza–Frasca–Longo theorem**: on `C^{1,1}` domains with VMO leading coefficients, [the Dirichlet problem is uniquely solvable in `W^{2,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO) for every `1 < p < ∞`, with an a priori bound uniform in the VMO modulus.
- **Harnack inequalities in both forms**: in divergence form, [Moser's Harnack inequality](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Harnack.html#TauCeti.PDE.exists_ae_ae_value_le_mul_value) and his weak Harnack inequality; in non-divergence form, the Aleksandrov–Bakelman–Pucci estimate leads to [the Krylov–Safonov Harnack inequality](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/KrylovSafonov/Sobolev.html#TauCeti.PDE.exists_preciseRepresentative_le_mul_add_of_abs_sum_mul_iteratedGradient_le_of_wkpLoc) for strong solutions that lie only locally in `W^{2,n}`.
- **Parabolic Schauder isomorphisms at every order**: for coefficients in `C^{k+α}_{par}`, the Cauchy problem is [an isomorphism of parabolic Hölder spaces of order `k`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE), and so is the terminal-value problem.
- **The Strichartz estimates for the Schrödinger equation**: for `i∂ₜu + cΔu = G`, the data and forcing control the solution at any admissible pair, including [the Keel–Tao endpoint](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le) for `n ≥ 3`.

### Notable definitions and infrastructure

- [Meyers–Serrin density](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/MeyersSerrin.html#TauCeti.Wkp.dense_contDiffOn_representatives): smooth functions are dense in `W^{k,p}(Ω)` at every order on arbitrary open sets, so classical computations pass to Sobolev classes without boundary hypotheses.
- [Campanato's characterization of Hölder continuity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Campanato.html#TauCeti.MeasureTheory.exists_holderWith_ae_eq_iff_forall_setAverage_norm_sub_le): a function is a.e. `α`-Hölder exactly when its mean oscillation on balls of radius `r` is `O(r^α)`. This is the bridge from integral decay to pointwise regularity.
- [The vector-valued Fefferman–Stein inequality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/FeffermanStein.html#TauCeti.lintegral_rpow_tsum_maximalFunction_rpow_le), now for all `1 < p, r < ∞`: this is the maximal bound that Layer 7's square functions consume.

### Roadmap coverage

All nine layers are done.

- **Layer 1** includes Meyers–Serrin density, Morrey's embedding, [Trudinger's exponential integrability](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Trudinger.html#TauCeti.W1p.setLIntegral_exp_abs_value_div_rpow_le) and the half-space trace, whose kernel is `W^{1,p}_0`. Its comparison with the Bessel-potential scale includes the endpoint failures `H^{1,1} ≠ W^{1,1}` and `H^{1,∞} ⊄ W^{1,∞}` on the line.
- **Layer 2** has John–Nirenberg, Calderón–Zygmund in strong type, Campanato's theorem, vector-valued Fefferman–Stein, and [the `L^∞ → BMO` bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/EssentiallyBounded.html#TauCeti.IsApplyModConst.bmoSeminorm_le) for every essentially bounded function.
- **Layer 3** has the Newtonian potential theorem in every dimension, Weyl's lemma, ABP with lower-order terms, the strong maximum principle (including a variable ellipticity function), and Perron's method under the exterior sphere condition.
- **Layer 4** solves the Dirichlet problem on Lipschitz domains, has [Dirichlet's principle](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/DirichletProblem/DirichletPrinciple.html#TauCeti.PDE.existsUnique_w1p0_isMinOn_energyFormH1) for symmetric coercive forms, and has the Dirichlet spectrum with its Rayleigh principle.
- **Layer 5** has De Giorgi–Nash–Moser and Krylov–Safonov, with boundary versions and lower-order terms. The global Hölder estimate's exponent `2 − d/q` is [shown sharp](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/RadialPoisson.html#TauCeti.PDE.exists_memLp_and_mem_w1p0Submodule_forall_energyFormH1_eq_and_not_holderOnWith). Most estimates now also have versions normalized by the ellipticity constant.
- **Layer 6** has the heat semigroup on `Lᵖ`, the Gelfand-triple energy identity, and Evans' interior `L²(H²)` estimate for coefficients Lipschitz in time.
- **Layers 7 and 8** carry their sharpness checks. On the torus, Layer 7 now has [`B^s_{2,2} = H^{s,2}`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Torus/Besov.html#TauCeti.UnitAddTorus.memBesov_two_two_iff_memSobolev) and separability exactly for `q < ∞`.
- **Layer 9** has Leray–Schauder existence with the global `C^{2,α}` bootstrap.

## The frontier

- **No README milestone remains open.** A search of the current declarations finds no unproved target in any layer.
- **A single-radius Chiarenza–Frasca–Longo constant below `p = n + 1`** (optional): for `p ≥ n + 1`, the [Dirichlet a priori estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_traceCLM_comp_iteratedGradient_add_inner_add_mul_eq_of_vmoModulus_le) needs smallness of the VMO modulus at only one radius. For `1 < p < n + 1`, only the version that depends on the whole modulus exists. The README asks for no more than that.
