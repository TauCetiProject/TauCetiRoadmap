<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticDistributions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Frechet open mapping, exact categories and completed tensors, Hyodo-Kato for Stein curves, polydisc charts and strong duality on compact manifolds","state":"partial"},{"id":"Layer 1","remaining":"clopen-restriction Fourier formula, character twists, psi, open-disc series, general pushforward and multiplication, primitives and non-splitting","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"d7df68edb9ddf00a0ba306ff75582b4714bb87865ca4761e82bbbe0d86ec3385","roadmap":"LocallyAnalyticDistributions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: LocallyAnalyticDistributions

This file documents the status of the LocallyAnalyticDistributions roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first real progress is in Layers 0 and 1. In Layer 0 the nonarchimedean Hahn–Banach theorem is proved. In Layer 1 the Amice dictionary for multiplication by x, the transpose derivative and dilation is in place on ℤ_p. Neither layer is close to complete. Nothing has landed for Layers 2–4: growth and order, Mellin transforms and Fredholm families.

### Named results

- **Ingleton's nonarchimedean Hahn–Banach theorem**: a continuous linear map from a subspace of an ultrametric seminormed space into a spherically complete ultrametric space extends to the whole space with the same operator norm. This is more general than the scalar-valued statement the roadmap asks for ([`ContinuousLinearMap.exists_extension_norm_eq_of_sphericallyComplete`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/HahnBanach/Nonarchimedean.html#ContinuousLinearMap.exists_extension_norm_eq_of_sphericallyComplete)). It also has a version for locally convex spaces whose topology comes from nonarchimedean seminorms ([`WithSeminorms.exists_extension_of_isNonarchimedean`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/HahnBanach/Nonarchimedean.html#WithSeminorms.exists_extension_of_isNonarchimedean)). Over a spherically complete field the continuous dual separates points ([`TauCeti.separatingDual_of_sphericallyComplete`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/HahnBanach/Nonarchimedean.html#TauCeti.separatingDual_of_sphericallyComplete)).
- **The Amice transform of the transpose derivative**: with (dμ)(f) = μ(f′), the Amice transform of dμ is log(1 + T) times that of μ, so d is injective on distributions ([`amiceTransform_derivative`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Derivative.html#TauCeti.LocallyAnalyticDistribution.amiceTransform_derivative)).
- **The Amice transform of coordinate multiplication**: multiplying a distribution by x acts on its Amice transform as ∂ = (1 + T) d/dT ([`amiceTransform_mulCoord`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/MulCoord.html#TauCeti.LocallyAnalyticDistribution.amiceTransform_mulCoord)).
- **Dilation and Frobenius under Amice**: pushforward along x ↦ ax substitutes (1 + T)^a − 1 into the Amice transform, and for a = p this is φ ([`amiceTransform_mapMulLeft`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Dilation.html#TauCeti.LocallyAnalyticDistribution.amiceTransform_mapMulLeft), [`amiceTransform_phi`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Dilation.html#TauCeti.LocallyAnalyticDistribution.amiceTransform_phi)).
- **The Leibniz rule for distributions**: x(dμ) = μ + d(xμ) ([`mulCoord_derivative`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/MulCoord.html#TauCeti.LocallyAnalyticDistribution.mulCoord_derivative)).

### Notable definitions and infrastructure

- **The derivative of locally analytic functions** ([`LocallyAnalytic.derivative`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/LocallyAnalytic/Derivative.html#TauCeti.LocallyAnalytic.derivative)) is built as a bounded operator on each stage LA_h. A quadratic Taylor-remainder bound shows that it differentiates the underlying function. It is the starting point for the primitives and non-splitting results of §1.5.
- **Transposes of stagewise operators** ([`LocallyAnalyticDistribution.dualMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Dual.html#TauCeti.LocallyAnalyticDistribution.dualMap)) turn any endomorphism of LA(ℤ_p, K) that maps each stage continuously into some stage into an operator on distributions, with stage-seminorm bounds. Derivative, coordinate multiplication and dilation are all transported this way.
- **Restriction to residue classes** ([`LocallyAnalyticDistribution.restrictResidue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Residue.html#TauCeti.LocallyAnalyticDistribution.restrictResidue)) restricts a distribution to a class a + pⁿℤ_p. The restrictions to the classes mod pⁿ are orthogonal idempotents summing to the identity, and on measures they agree with ordinary restriction. This is what ψ and the clopen Fourier formula need.

### Roadmap coverage

Layer 0 is partial. Of its §0.2 functional analysis, only the Hahn–Banach theorem and its corollaries are in. Stage-level machinery for LA_h on ℤ_p is in place (re-expansion between levels, residue-class projections). The record shows no work on:

- the exact-category and tensor constructions of §0.0
- the Fréchet open mapping theorem and the three-space results
- Hyodo–Kato cohomology of Stein curves
- polydisc charts and strong duality on compact manifolds

Layer 1 is partial. Of §1.4, the coordinate-multiplication, transpose-derivative, and dilation/φ entries are done. The rest of §1.4 has not landed: character twists, the clopen-restriction Fourier formula, ψ and unit-supported division. The Fréchet topological comparison of §1.1 is also missing, as are the open-disc series of §1.2, general pushforward, convolution and multiplication of §1.3, and the primitives and non-splitting theorems of §1.5. Layers 2, 3 and 4 are untouched.

## The frontier

- **The Fourier formula for clopen restriction**: restriction to b + pⁿℤ_p exists, but its Amice transform, the average over p^n-th roots of unity, is not yet proved. It needs the additive character twist A(z^x μ)(T) = A(μ)(z(1 + T) − 1), which is also missing.
- **ψ and support on units**: define ψ as restriction to pℤ_p followed by pushforward along x ↦ x/p, then prove ψφ = 1 and that μ − φψμ is the restriction to ℤ_p^×. Restriction and φ are now available.
- **Primitives and the kernel of d/dx**: the derivative exists on LA(ℤ_p, K). What remains is to show that it is surjective with the locally constant functions as kernel, and then that no continuous section exists (§1.5).
- **The Fréchet open mapping theorem**: the second Layer 0 theorem named in Suggested.lean. Nothing toward it appears in the record.
- **Functions of class C^r and distributions of order r**: the entry point of Layer 2 and the prerequisite for the Amice–Vélu–Vishik theorem. Not begun.
