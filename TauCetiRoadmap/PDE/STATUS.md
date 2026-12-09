<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.7 W^{2,p} constant depending only on Λ/λ and the VMO modulus is proved only for p ≥ n + 1","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"8fa9a1844ba4b9313b535ae0d465af59ad4c66144c579aa14e46c458f2bd9356","roadmap":"PDE","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's headline targets are proved, from Sobolev spaces on Lipschitz domains through linear elliptic and parabolic theory to Strichartz estimates and quasilinear existence. Layer 6 is now complete, including its coefficient dependence. One elliptic statement is narrower than the README asks: the Chiarenza–Frasca–Longo constant is uniform in the VMO modulus only for `p ≥ n + 1`.

### Named results

- **The global Schauder theory** — on a bounded domain with `C^{2,α}` boundary, solutions of `aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu = f` with Hölder coefficients satisfy [the global `C^{2,α}` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_holderOnWith_iteratedFDeriv_two_closure_of_sum_smul_fderiv_fderiv_add_fderiv_add_mul). For `c ≤ 0`, [the Dirichlet problem is uniquely solvable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/Solvability.html#TauCeti.CkHolderSpaceOn.existsUnique_sub_mem_vanishingOnFrontierSubmodule_and_nonDivergenceOperatorL_eq).
- **The Chiarenza–Frasca–Longo theorem** — on `C^{1,1}` domains with VMO leading coefficients, [the Dirichlet problem is uniquely solvable in `W^{2,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO) in every dimension.
- **The pure Neumann problem** — on bounded Lipschitz domains the problem is [solvable exactly when `∫f + ∫h = 0`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Neumann/Solvability.html#TauCeti.PDE.exists_forall_energyFormH1_eq_setIntegral_add_frontierTrace_iff), with the solution unique up to constants.
- **Parabolic Schauder isomorphisms at every order** — for coefficients in `C^{k+α}_{par}`, the Cauchy problem is [an isomorphism of parabolic Hölder spaces of order `k`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE), and so is the terminal-value problem. Both inverses [depend continuously on the coefficients in operator norm](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.continuousAt_inverse_terminalDataL_euclidean).
- **The Strichartz estimates for the Schrödinger equation** — for `i∂ₜu + cΔu = G`, the solution at any admissible pair is controlled by the data and by the forcing in the dual of any other admissible pair, including the Keel–Tao endpoint for `n ≥ 3` ([`exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le)).

### Notable definitions and infrastructure

- [Lipschitz shears act on `W^{1,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Shear.html#TauCeti.W1p.compShearAlongEquivL) as isomorphisms for every `p`. This is what moves Sobolev functions between a Lipschitz domain and its flattened charts.
- [`W^{1,q}_0`-regularity of the Laplacian](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Boundary/LaplacianPerturbation.html#TauCeti.PDE.LaplacianW1q0Regular) is a domain hypothesis under which Meyers' estimate below `2` holds for the usual weak solutions. The only concrete domain recorded against it is a negative one: it [fails on the slit disc](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Boundary/LaplacianPerturbation/SlitDisc.html#TauCeti.PDE.not_laplacianW1q0Regular_comap_slitUnitDiscOpens) for `q ≥ 4`.
- Compactness for VMO coefficients: elliptic coefficient fields with a common VMO modulus have [an almost everywhere convergent subsequence](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/VanishingMeanOscillation/Compactness.html#TauCeti.PDE.exists_memVMO_and_subseq_tendsto_ae_of_vmoModulus_le) whose limit is again in VMO. Strong solutions [pass to weak limits](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/WeakLimit.html#TauCeti.PDE.ae_traceCLM_comp_add_inner_add_mul_eq_of_tendsto_toWeakSpace), and `W^{k,p}(Ω)` is [reflexive](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/Reflexive.html#TauCeti.Wkp.surjective_inclusionInDoubleDual). Together these make it possible to argue by contradiction for estimates that depend on the coefficients only through their VMO modulus.

### Roadmap coverage

- **Layers 1–4 and 7–9** are done. Layer 1 includes the §1.8 endpoint checks, Layer 4 runs through the Fredholm alternative and the Dirichlet, mixed and Neumann spectra, and Layer 9 includes Leray–Schauder existence with the global `C^{2,α}` bootstrap.
- **Layer 6** is done. The operator-norm continuity of the order-`k` terminal inverse, the last open item of §6.8, is now proved.
- **Layer 5** is done except for one uniformity. The §5.3 scaled `C^{1,β}` estimate now has a separate statement on [the line for every `1 ≤ q ≤ ∞`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/DivergenceFormSchauder/Line.html#TauCeti.PDE.exists_holderOnWith_preciseRepresentative_gradient_ball_and_mul_norm_le_of_ae_abs_le_of_one_le), which closes the one-dimensional `1 < q < 2` gap. The §5.7 `W^{2,p}` constant depending only on `Λ/λ` and the VMO modulus is [proved for `p ≥ n + 1`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_traceCLM_comp_iteratedGradient_add_mul_eq_of_vmoModulus_le) only.

## The frontier

- **The uniform Chiarenza–Frasca–Longo estimate below `p = n + 1`** (§5.7): what remains is a constant depending on the coefficients only through `Λ/λ` and the VMO modulus when `1 < p < n + 1`. The compactness and weak-limit lemmas a contradiction argument would use are now in place, but the estimate itself is not established.
- **A concrete domain class for `W^{1,q}_0`-regularity**: Meyers' estimate below `2` is conditional on this hypothesis. No Lipschitz or smooth domain is yet recorded as satisfying it. The slit disc shows it can fail for `q ≥ 4` on non-Lipschitz domains.
