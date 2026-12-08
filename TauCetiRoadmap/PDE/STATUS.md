<!--tauceti-status:v1 {"roadmap":"PDE","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.3 scaled C^{1,β} estimate for 1 \u003c q \u003c 2 in one dimension; the VMO-uniform W^{2,p} constant is proved only for p ≥ n + 1","state":"done"},{"id":"Layer 6","remaining":"§6.8 operator-norm continuity of the order-k terminal inverse","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"8fa9a1844ba4b9313b535ae0d465af59ad4c66144c579aa14e46c458f2bd9356","roadmap":"PDE","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: PDE

This file documents the status of the PDE roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The headline targets of every layer are proved. The roadmap runs from Sobolev spaces on Lipschitz domains through linear elliptic and parabolic theory to Strichartz estimates and quasilinear existence. What remains is a few statements that are narrower than the README asks for.

### Named results

- **The global Schauder theory**: on a bounded domain with `C^{2,α}` boundary, solutions of `aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu = f` with Hölder coefficients satisfy [the global `C^{2,α}` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/BoundedDomain.html#TauCeti.PDE.exists_holderOnWith_iteratedFDeriv_two_closure_of_sum_smul_fderiv_fderiv_add_fderiv_add_mul). For `c ≤ 0`, [the Dirichlet problem is uniquely solvable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Schauder/Solvability.html#TauCeti.CkHolderSpaceOn.existsUnique_sub_mem_vanishingOnFrontierSubmodule_and_nonDivergenceOperatorL_eq) by the method of continuity.
- **The Chiarenza-Frasca-Longo theorem**: on `C^{1,1}` domains with VMO leading coefficients, [the Dirichlet problem is uniquely solvable in `W^{2,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO), in every dimension.
- **The pure Neumann problem**: on bounded Lipschitz domains the problem is [solvable exactly when `∫f + ∫h = 0`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Neumann/Solvability.html#TauCeti.PDE.exists_forall_energyFormH1_eq_setIntegral_add_frontierTrace_iff), and the solution is unique up to constants.
- **Parabolic Schauder isomorphisms at every order**: for coefficients in `C^{k+α}_{par}`, the Cauchy problem is [an isomorphism of parabolic Hölder spaces of order `k`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanInitialDataCLE), and so is [the terminal-value problem](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Solvability.html#TauCeti.ParabolicCkHolderSpace.euclideanTerminalDataCLE). No such constant is [uniform in the time horizon](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Holder/Iterated/Horizon.html#TauCeti.ParabolicCkHolderSpace.not_exists_forall_norm_le_parabolicOperatorL).
- **The Strichartz estimates for the Schrödinger equation**: for `i∂ₜu + cΔu = G`, the solution at any admissible pair is controlled by the data and by the forcing in the dual of any other admissible pair. This includes the Keel-Tao endpoint for `n ≥ 3` ([`exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.html#TauCeti.exists_eLpNorm_eLpNorm_phasePropagator_smul_laplacianSymbol_sub_integral_le)).

### Notable definitions and infrastructure

- [Lipschitz shears act on `W^{1,p}`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Shear.html#TauCeti.W1p.compShearAlongEquivL) as isomorphisms for every `p`. This is what moves Sobolev functions between a Lipschitz domain and its flattened charts.
- [`W^{1,q}_0`-regularity of the Laplacian](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Boundary/LaplacianPerturbation.html#TauCeti.PDE.LaplacianW1q0Regular) is a domain hypothesis. Under it, Meyers' estimate below `2` holds for the usual weak solutions, though no concrete class of domains is recorded as satisfying it.
- A family that is bounded in `L¹_loc` and whose VMO moduli share a bound tending to zero is [totally bounded in `L¹_loc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/BoundedMeanOscillation/Compactness.html#TauCeti.totallyBounded_of_setLIntegral_le_of_vmoModulus_le). This makes `W^{2,p}` estimates possible that depend on the coefficients only through their VMO modulus.

### Roadmap coverage

- **Layer 1** is done, including all of §1.8. The endpoint checks are now theorems: the Bessel-potential and Sobolev scales differ at `p = 1` and `p = ∞` on the line, and Rellich compactness fails on [the half-space](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/Examples/HalfSpace.html#TauCeti.W1p.not_isCompactOperator_value_normalHalfSpace).
- **Layers 2, 3, 4 and 7** are done. Layer 3's Aleksandrov–Bakelman–Pucci estimate also has [a trace form](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/AleksandrovBakelmanPucci/Trace.html#TauCeti.PDE.le_add_mul_eLpNorm_negPart_of_le_traceCLM_comp_iteratedGradient_add_mul). Layer 4 is done through the Fredholm alternative and the Dirichlet, mixed and Neumann spectra.
- **Layer 5** is done except for one restriction. The scaled `C^{1,β}` estimate of §5.3 assumes `q ≥ 2`. Since that estimate needs `q > n`, this only excludes `1 < q < 2` in one dimension, where an interval version holds.
- **Layer 6** is done, through the order-`k` isomorphisms and their weighted forms.
- **Layer 8** is done. For the wave equation, the dyadic Duhamel sum is now [the unique weak solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/CauchyProblem.html#ContDiffBump.ae_eq_of_hasSum_setIntegral_smul_inner_of_tendsto_sum_waveDuhamelSolution_block).
- **Layer 9** is done. That includes Leray-Schauder existence, the global `C^{2,α}` bootstrap, and solution sets over compact parameter sets, which are [compact in `C(Ω̄)`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Quasilinear/ParameterFamily.html#TauCeti.PDE.isCompact_biUnion_setOf_exists_forall_energyFormH1_quasilinear_eq) and upper hemicontinuous in the parameter.

## The frontier

- **The order-`k` terminal inverse** (§6.8): it has a difference bound in the coefficients. Unlike the initial-value inverse, it has no theorem stating operator-norm continuity.
- **The scaled `C^{1,β}` estimate for `q < 2`** (§5.3): reaching `1 < q < 2` in one dimension needs either a translation of the interval result or a Campanato argument with bounded `u`.
- **The uniform Chiarenza-Frasca-Longo estimate below `p = n + 1`** (§5.7): §5.7 asks for a constant that depends on the coefficients only through `Λ/λ` and the VMO modulus. That constant is [proved for `p ≥ n + 1`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/Hessian/Dirichlet/VanishingMeanOscillation.html#TauCeti.PDE.exists_norm_le_of_traceCLM_comp_iteratedGradient_add_mul_eq_of_vmoModulus_le). For smaller `p`, the evidence here does not establish it.
- **A concrete domain class for `W^{1,q}_0`-regularity**: Meyers below `2` is conditional on it, and the evidence here records no Lipschitz or smooth domain that satisfies it.
