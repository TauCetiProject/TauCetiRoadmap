<!--tauceti-status:v1 {"roadmap":"ProfiniteCohomology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","state":"done"},{"id":"Layer 13","remaining":"double-coset formula over several double cosets, the expansion, and the even-degree norm (milestones 3 to 6) when 2 is not 0","state":"partial"}],"readme_sha":"29a6d6a56b1ab62fc566ec168ae2c5b3d5fd03473653f47fe31423bf1a31e7df","roadmap":"ProfiniteCohomology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ProfiniteCohomology

This file documents the status of the ProfiniteCohomology roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 12 are done. That covers everything from discrete modules and the explicit low-degree theory through Hilbert 90, cohomological dimension and the graded cup product. Layer 13, the Evens norm, is the only partial layer. In characteristic two, every law except the double-coset formula over several double cosets and the expansion now holds. The even-degree norm for rings in which `2 ≠ 0` has not begun.

### Named results

- **Hilbert 90 and the Kummer isomorphism** — continuous `H¹(G_K, (Kˢ)ˣ)` vanishes, so `Kˣ/(Kˣ)ⁿ ≅ H¹(G_K, μₙ)` when `n` is invertible in `K` ([`TauCeti.hilbert90`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Hilbert90.html#TauCeti.hilbert90), [`TauCeti.kummerIso`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Kummer/Basic.html#TauCeti.kummerIso)).
- **The strict-dimension criterion** — NSW (3.3.4): `scd_p G ≤ n` exactly when `cd_p G ≤ n` and the `p`-primary part of `H^{n+1}(U, ℤ)` vanishes for every open `U` ([`strictCohomologicalDimensionLE_iff_forall_openSubgroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/CohomologicalDimension/IntegralCriterion.html#TauCeti.strictCohomologicalDimensionLE_iff_forall_openSubgroup)).
- **Multiplicativity of the Evens norm** — `N(x ⌣ y) = N x ⌣ N y` in every bidegree, for the characteristic-two norm with coefficients in any discrete commutative `G`-ring with `2 = 0` ([`evensNormCharTwo_cup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/CharTwo.html#OpenSubgroup.evensNormCharTwo_cup)).
- **Transitivity of the Evens norm** — `N_V^G = N_U^G ∘ N_V^U` for compact open `V ≤ U` of finite index. It holds for the same general coefficients with `2 = 0` ([`evensNormCharTwo_trans`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/Transitivity.html#OpenSubgroup.evensNormCharTwo_trans)), and at index one the norm is the identity ([`evensNormCharTwo_res_of_index_eq_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/IndexOne.html#OpenSubgroup.evensNormCharTwo_res_of_index_eq_one)).
- **The Bockstein in every degree** — for trivial `ℤ/n` coefficients, the connecting map of `ℤ/n → ℤ/n² → ℤ/n` vanishes exactly on the classes that lift to `ℤ/n²` ([`cyclicBockstein_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Bockstein/AllDegrees.html#TauCeti.cyclicBockstein_eq_zero_iff)).

### Notable definitions and infrastructure

- **The Evens norm in characteristic two** ([`evensNormCharTwo`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/CharTwo.html#OpenSubgroup.evensNormCharTwo)), `Hⁿ(U, A) → H^{ln}(G, A)` for a discrete commutative `G`-ring `A` with `2 = 0`. It pushes the diagonal tensor of a cocycle forward along Evens's twisted multiplication. It [agrees with the `𝔽₂` norm](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Evens/Norm/Comparison.html#OpenSubgroup.evensNormCharTwo_eq_evensNorm) and with the index-two graph-cocycle norm, so there is one norm rather than three.
- **The coefficient-ring action** ([`instModuleOfDiscreteModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/ScalarAction.html#TauCeti.ContinuousCohomology.instModuleOfDiscreteModule)). When a discrete `G`-module `M` is an `R`-module with commuting actions, `Hⁿ(G, M)` is an `R`-module. The following are all `R`-linear for it:
  - restriction, inflation and the maps of compatible pairs;
  - at `R = ℤ`, the action is the `ℤ`-structure.
- **The Koszul-signed tensor differential** ([`signedDifferential`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/PiTensorProduct/SignedDifferential.html#TauCeti.PiTensorProduct.signedDifferential)). On the tensor-induced resolution it [squares to zero](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Induction/SignedResolution.html#Subgroup.smoothTensorInducedGradedResolutionSignedDifferential_sq). The even-degree norm when `2 ≠ 0` needs this sign-correct complex.

### Roadmap coverage

Layers 0 and 4 to 12 are done, as before. Layers 1 to 3 are now done too:

- **Layer 1.** This window closed its coefficient-ring targets: `R`-linearity of compatible-pair maps, restriction and inflation, and agreement at `R = ℤ`.
- **Layer 2.** The cocycle counts of 2.1, which the previous report called missing, are in the tree ([`natCard_of_le_Z1`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/CocycleCount.html#TauCeti.ContCohomology.natCard_of_le_Z1)), with the `B¹`, `Z¹` and `H⁰` equations beside them.
- **Layer 3.** The explicit `H¹` and `H²` carry the [cochain-induced `R`-module structure](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree/Module.html#TauCeti.ContCohomology.H1.instModule). The separate `n`-torsion instances it was meant to replace no longer appear in the index.
- **Layer 13** is partial:
  - **What holds.** The index-two form (13.1) is done. Of 13.2, milestones 1, 2 and 8 hold, and so does milestone 7 for general `A` with `2 = 0`. The characteristic-two norm is natural, multiplicative, normalized, transitive and the identity at index one.
  - **What remains.** The double-coset formula is proved only for a single double coset. The expansion is missing, and milestones 3 to 6 for rings with `2 ≠ 0` have not begun.

## The frontier

- **The double-coset formula over several double cosets** — restricting the norm to a subgroup can now be done one double coset at a time through the Mackey subgroups, for coefficients killed by `2` ([`coeffMap_res_smoothTensorInducedDiagonalClass`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Induction/DoubleCoset/MackeySubgroup.html#TauCeti.coeffMap_res_smoothTensorInducedDiagonalClass)). What remains:
  - identify each orbitwise class as a norm from `K ∩ τUτ⁻¹` of a conjugate of `x`;
  - assemble these as a cup product over `K \ G / U`.
- **The expansion** — `N(1 + χ) = ∑ Nᵢ(χ)` with `N₀ = 1`, `N₁ = cor` and `N_l = N_U^G`. It is open even at `𝔽₂`.
- **The even-degree norm when `2 ≠ 0`** — build milestones 3 to 6 on the signed tensor-induced resolution, then check them against the `𝔽₃` example of 13.2, where the double-coset formula gives `res_U N(a) = a ⌣ a ≠ 0`.
