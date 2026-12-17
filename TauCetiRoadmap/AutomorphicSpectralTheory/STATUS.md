<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheory","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"direct integrals, spectral realizations, vector-valued analysis, W asymptotics, cycle integral, V_s, cycle covers, representation foundations","state":"partial"},{"id":"Layer 1","remaining":"normalized induction and all adelic Eisenstein theory; modular §1.16a realization, E_N eigen-equation, Poincaré family","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"truncation operator Λᵀ, GLₙ cutoff Γ_P of §3.17a, Maass–Selberg relations, wave packets","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"K_{P,f}, wall data from adjacency, §6.8 splitting, normalized J_G, Paley–Wiener, weighted orbital integrals, trace formulas","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"a1235dea20194bfea88b1a54fddbf36037f9adcdf9afeecd9b9a91c13ef280bd","roadmap":"AutomorphicSpectralTheory","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: AutomorphicSpectralTheory

This file documents the status of the AutomorphicSpectralTheory roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four layers have pieces in the tree.
- **Layer 0:** the Herglotz theorem, Hilbert–Schmidt kernels and traces, and the full Legendre and point-pair block.
- **Layer 1:** the modular branch.
- **Layer 3:** the combinatorics of Arthur truncation.
- **Layer 6:** the automorphic kernel, the regularization of `(G,M)`-families and abstract orbital measures.

Direct integrals, Eisenstein continuation, the truncation operator itself and the spectral decomposition have not begun.

### Named results

- **The Herglotz representation theorem**: a holomorphic function on the upper half-plane with nonnegative imaginary part has a unique representation `a + bz + ∫ ((t − z)⁻¹ − t/(1 + t²)) dν(t)`, with `b ≥ 0` and `ν` of finite weighted mass ([`existsUnique_eq_subtractedResolventKernel_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Herglotz/Basic.html#TauCeti.existsUnique_eq_subtractedResolventKernel_add)).
- **The automorphic kernel represents right convolution**: for a discrete subgroup `Γ` and compactly supported continuous `f`, right convolution on `Γ\G` is integration against `K_f(x, y) = Σ_γ f(x⁻¹γy)`. This also holds on the norm-one adelic quotient ([`integral_mul_eq_integral_automorphicKernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Kernel.html#Subgroup.integral_mul_eq_integral_automorphicKernel)).
- **The point-pair invariant is a Laplace eigenfunction**: off the diagonal, `g_s(z, w) = −2 Q_{s−1}(cosh d(z, w))` satisfies `Δ g_s = s(1 − s) g_s` in each variable for `Re s > 0` ([`hyperbolicLaplacian_pointPairInvariant_left`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.html#TauCeti.UpperHalfPlane.hyperbolicLaplacian_pointPairInvariant_left)).
- **Arthur's regularization of `(G,M)`-families**: given compatible wall data, `Σ_P c_P/θ_P` extends to a smooth function across every wall. The extension is unique even among continuous functions, and in rank one its value at zero is `v·(c₊′(0) − c₋′(0))` ([`contDiff_regularizedSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/ArthurFamily.html#TauCeti.ArthurFamily.IsCompatible.contDiff_regularizedSum), [`tendsto_rankOne`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/ArthurFamily.html#TauCeti.ArthurFamily.tendsto_rankOne)).
- **The Langlands combinatorial identity**: the strict root-cone indicator convolved with the signed dual-weight indicator is the identity of the incidence algebra of parabolics. It drives Arthur's recursion (9.1) for `Γ′` ([`arthurTau_mul_signedArthurHatTau`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Truncation.html#Module.Basis.arthurTau_mul_signedArthurHatTau)).

### Notable definitions and infrastructure

- **Arthur's coroot denominator** ([`arthurTheta`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/CorootDenominator.html#Module.Basis.arthurTheta)) is the coroot product divided by the lattice covolume. Through the Haar [splitting coefficient](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Haar/Prod/Splitting.html#Submodule.addHaarSplittingCoeff) it is compatible with direct sums. That splitting coefficient is the `d_M^G(L₁, L₂)` the splitting formula of §6.8 will need.
- **The orbital measure** ([`orbitalMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/OrbitCutoff/OrbitalIntegral.html#MeasureTheory.Measure.orbitalMeasure)) lives on the conjugacy class of `γ` and is built from a centralizing subgroup. It has the scaling, conjugation-invariance and fibre-count statements of §6.9, and its support is the closure of the class.
- **The Legendre function of the second kind** ([`legendreQ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.html#Complex.legendreQ)) comes with its hypergeometric form, Legendre's equation and both endpoint asymptotics.

### Roadmap coverage

**Layer 0** is partial.
- Done: §0.5, §§0.8–0.10, §0.25 and §§0.35–0.38.
- Whittaker `M` and `W` have their equations, but `W` lacks the decaying asymptotics.
- The sine-power integral (§0.29) is proved only for natural exponents.
- I found nothing for direct integrals, spectral realizations, vector-valued analysis, analytic Fredholm theory, the cycle covers, `V_s` or the representation foundations.

**Layer 1** is partial, in the modular branch only. The Kloosterman sums and weight-`k` Laplacians of §1.16 are present. From §1.23, `E_N` has its definition, its invariance and its [residue at `s = 1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/RealAnalytic.html#TauCeti.EisensteinSeries.tendsto_sub_one_mul_realAnalyticEisenstein). I found no normalized induction and no adelic Eisenstein series.

**Layer 3** is partial.
- Done: §3.1 (the cones, `θ`, rank zero, homogeneity and the cancellation identity).
- §3.17a has the general reductive `Γ′`, with compact support and recursion (9.1), but not the `GLₙ` slope-and-prefix cutoff.
- I found no truncation operator `Λᵀ` and no Maass–Selberg relations.

**Layer 6** is partial.
- §6.4 has the kernel but not the parabolic kernels `K_{P,f}`.
- §6.7 has regularization, but only for families equipped with compatible wall data.
- §6.8 has only its splitting coefficient.
- §6.9 has the abstract orbital measure but not `J_G` over `G(F_S)`.
- I found no Paley–Wiener theory on groups and no weighted orbital integrals.

**Layers 2, 4, 5 and 7** are unassessed. Searches for their headline objects found nothing, but they do not cover the smaller sections.

## The frontier

- **From adjacency to regularization (§6.7)**: prove that smooth members agreeing on adjacent coroot walls carry the compatible wall data. The chamber expansion (17.9) and [cancellation across an adjacent wall](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/AdjacentWall.html#Module.Basis.mul_arthurThetaReduced_eq_neg_of_dualFacet_eq) are in place. After that come the product formula and the splitting formula of §6.8.
- **Parabolic kernels (§6.4)**: define `K_{P,f}` by the unipotent integral and the rational Levi sum. They feed the truncated kernel of §6.5.
- **Arthur truncation (§§3.2, 3.17a)**: the operator `Λᵀ` and the `GLₙ` cutoff `Γ_P` with `Γ_P = Γ′_P`. The cones and `Γ′` are ready.
- **Normalized orbital integrals (§6.9)**: specialize the orbital measure to `G(F_S)` with connected centralizers, and add the discriminant factor `|D(γ)|^{1/2}`.
- **Level-`N` Eisenstein series and Green sum (§§1.23, 2.25)**: the coprime-pair form, the eigen-equation for `E_N`, and the convergent `Γ₀(N)`-sum of `−2Q_{s−1}`.
