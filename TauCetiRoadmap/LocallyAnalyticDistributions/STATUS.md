<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticDistributions","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"exact categories and completed tensors, Frechet open mapping and three-space results, Hyodo-Kato for Stein curves, strong duality on compact manifolds","state":"partial"},{"id":"Layer 1","remaining":"clopen integrals of x^k, open-disc tail bound, manifold pushforward and multiplication, primitives on LA(Z_p) and the non-splitting theorems","state":"partial"},{"id":"Layer 2","remaining":"D_r = C^r dual, locally polynomial density and wavelets, order zero as bounded measures, Amice-Velu-Vishik, vector order and the critical case","state":"partial"},{"id":"Layer 3","remaining":"component Mellin series beyond bounded measures on Z_p^x, arithmetic branches, the Mellin transform of distributions, pseudo-measure comparison","state":"partial"},{"id":"Layer 4","remaining":"affinoid families: local Fredholm factorisation at rank-one points, affinoid-valued stages, finite-slope Banach complexes, Frechet and Stein presentations","state":"partial"}],"readme_sha":"a439949ee69838bdb912bece02b1b88f421100dde692ec1d3cafe15fe49365d9","roadmap":"LocallyAnalyticDistributions","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: LocallyAnalyticDistributions

This file documents the status of the LocallyAnalyticDistributions roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first main result is proved: the unbounded Amice transform is an isomorphism of Fréchet algebras, and the Amice dictionary on ℤ_p is complete. Layer 2 has the growth criteria for order r and now the space C^r, but not the duality D_r = C^r′ or the Amice–Vélu–Vishik theorem. Layers 3 and 4 hold only special cases and supporting algebra; neither headline theorem is there.

### Named results

- **The Amice transform as an isomorphism of Fréchet algebras.** Locally analytic distributions on ℤ_p, under convolution, are isomorphic as topological algebras to the power series converging on the open unit disc ([`amiceTransformContinuousAlgEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Topology.html#TauCeti.LocallyAnalyticDistribution.amiceTransformContinuousAlgEquiv)).
- **The Fourier formula for clopen restriction.** The transform of the restriction of μ to b + pⁿℤ_p is the average p⁻ⁿ Σ_η η^(−b) A_μ(η(1 + w) − 1) over the pⁿ-th roots of unity. Proved pointwise, assuming a primitive pⁿ-th root of unity in the coefficients ([`evalAt_amiceTransform_restrictResidue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Residue.html#TauCeti.LocallyAnalyticDistribution.evalAt_amiceTransform_restrictResidue)).
- **ψ and support on the units.** ψφ = 1 and μ − φψμ is restriction to ℤ_pˣ, so ψμ = 0 exactly when μ is supported on the units ([`psi_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Psi.html#TauCeti.LocallyAnalyticDistribution.psi_eq_zero_iff)).
- **Colmez's criteria for admissibility.** Growth of order r ≥ 0 is equivalent to the moment bound v_p(bₙ) + rℓ(n) ≥ C, and to the disc-norm and Riemann-sum bounds ([`mem_admissible_iff_norm_coeff_amiceTransform_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Admissible.html#TauCeti.LocallyAnalyticDistribution.mem_admissible_iff_norm_coeff_amiceTransform_le)).
- **Ingleton's nonarchimedean Hahn–Banach theorem.** A continuous linear map from a subspace of an ultrametric seminormed space into a spherically complete space extends with the same norm ([`exists_extension_norm_eq_of_sphericallyComplete`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/HahnBanach/Nonarchimedean.html#ContinuousLinearMap.exists_extension_norm_eq_of_sphericallyComplete)).

### Notable definitions and infrastructure

- **Functions of class C^r** ([`ClassC`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MahlerBasis/ClassC.html#TauCeti.ClassC)) are defined by the decay of weighted Mahler coefficients. Locally analytic functions [embed into C^r](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/ClassC.html#TauCeti.LocallyAnalytic.toClassC), with LA_h → C^r bounded by B·p^(rh), the estimate that connects order r with continuity on C^r.
- **Admissible distributions** ([`admissible`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Admissible.html#TauCeti.LocallyAnalyticDistribution.admissible)) satisfy ‖μ‖_{LA_h} = O(p^(rh)). Orders add under convolution.
- **The projective-limit topology on distributions** ([`topologicalSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Topology.html#TauCeti.LocallyAnalyticDistribution.topologicalSpace)) is complete, and convolution is jointly continuous for it.

### Roadmap coverage

- **Layer 0 is partial.** Hahn–Banach, the distribution topology and Amice's orthonormal basis of LA_h are in. The index has nothing for exact categories and completed tensors, the Fréchet open mapping and three-space results, Hyodo–Kato cohomology of Stein curves, or strong duality on compact manifolds.
- **Layer 1 is partial.** §1.1, all of §1.4 on ℤ_p, division by x on the units, and open-disc evaluation with the radius comparison of §1.2 are in. Missing: the clopen integrals of x^k, the §1.2 tail bound, the manifold constructions of §1.3, and the primitives and non-splitting theorems of §1.5.
- **Layer 2 is partial.** §2.1 has the growth criteria, C^r and LA ⊂ C^r. It lacks D_r = C^r′, differentiation on C^r, locally polynomial density and wavelets, order zero as bounded measures, and the Amice–Vélu–Vishik theorem. §§2.2–2.3 are untouched.
- **Layer 3 is partial, in a special case only.** For bounded measures on ℤ_pˣ, the character integral on each finite-character disc [extends analytically to the open unit disc](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/WeightSpace/Measure.html#AbstractMeasure.exists_analyticOnNhd_weightDisc) and is computed by an Amice series. General G, the arithmetic branches and the Mellin transform of distributions are absent.
- **Layer 4 is partial.** The tree has scalar ingredients: the [Fredholm series on (Pr) modules](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/PrModule/Basic.html#ContinuousLinearMap.charPowerSeries), entire division by monic polynomials, [entire resultants as limits of polynomial ones](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Entire/Resultant.html#Polynomial.tendsto_entireResultant_trunc), and a [finite-slope decomposition](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/RieszColeman/FiniteSlope.html#ContinuousLinearMap.IsPrCompact.exists_isRieszColemanProjection_finiteSlope) over a field. Nothing was found for affinoid families, Banach complexes or Fréchet presentations.

## The frontier

- **Order r as the dual of C^r.** Show that a distribution is r-admissible exactly when it extends continuously to C^r. The uniform bound for LA_h → C^r is in place.
- **Order zero is bounded measures.** Only "bounded measures are 0-admissible" is proved; the converse and the description by additive bounded families of masses remain.
- **Locally polynomial density and the Amice–Vélu–Vishik theorem.** Build the wavelet basis of C^r and prove that locally polynomial functions of degree ≤ [r] are dense. Then prove unique extension from such functions when r < N + 1, with d^(N+1)δ₀ showing that the bound is sharp.
- **Primitives and non-splitting (§1.5).** Prove that d/dx on LA(ℤ_p, K) is surjective with the locally constant functions as kernel, and that it has no continuous section. Non-splitting also needs §0.3's strong duality.
- **The family theorem of Layer 4.** Fredholm factorisation on rational affinoid neighbourhoods of rank-one points, with finite projective slope summands. The scalar theory is present; nothing over an affinoid base was found.
