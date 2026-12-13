<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticDistributions","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"exact categories and completed tensors, Frechet open mapping and three-space results, Hyodo-Kato for Stein curves, polydisc charts and strong duality on compact manifolds","state":"partial"},{"id":"Layer 1","remaining":"clopen integrals of x^k, open-disc evaluation and tail bounds, manifold pushforward and multiplication, primitives on LA(Z_p) and the non-splitting theorems","state":"partial"},{"id":"Layer 2","remaining":"C^r functions and D_r = C^r dual, order zero as bounded measures, the Amice-Velu-Vishik theorem, vector order and the critical case","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"d7df68edb9ddf00a0ba306ff75582b4714bb87865ca4761e82bbbe0d86ec3385","roadmap":"LocallyAnalyticDistributions","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: LocallyAnalyticDistributions

This file documents the status of the LocallyAnalyticDistributions roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's first main result is proved: the unbounded Amice transform is an isomorphism of Fréchet algebras. The Amice dictionary of §1.4 is complete on ℤ_p, and Layer 0 has the nonarchimedean Hahn–Banach theorem. Layer 2 has started with the growth definition of admissible distributions, but functions of class C^r and the Amice–Vélu–Vishik theorem are not there. Layers 3 and 4 have not begun.

### Named results

- **The Amice transform as an isomorphism of Fréchet algebras** — locally analytic distributions on ℤ_p, under convolution and with the projective-limit topology, are isomorphic as topological algebras to the power series converging on the open unit disc with their Gauss-norm topology. Coefficients may lie in any complete ultrametric normed ℚ_p-algebra ([`amiceTransformContinuousAlgEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Topology.html#TauCeti.LocallyAnalyticDistribution.amiceTransformContinuousAlgEquiv)).
- **The Fourier formula for clopen restriction** — the Amice transform of the restriction of μ to b + pⁿℤ_p, evaluated at w, is p⁻ⁿ Σ_η η^(−b) A_μ(η(1 + w) − 1) over the pⁿ-th roots of unity η. It is proved pointwise on the open disc, assuming the coefficients contain a primitive pⁿ-th root of unity ([`evalAt_amiceTransform_restrictResidue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Residue.html#TauCeti.LocallyAnalyticDistribution.evalAt_amiceTransform_restrictResidue)).
- **ψ and support on the units** — ψ is a left inverse of φ, φψ is restriction to pℤ_p, and μ − φψμ is restriction to ℤ_pˣ, so ψμ = 0 exactly when μ is supported on the units ([`sub_phi_psi`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Psi.html#TauCeti.LocallyAnalyticDistribution.sub_phi_psi), [`psi_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Psi.html#TauCeti.LocallyAnalyticDistribution.psi_eq_zero_iff)).
- **Colmez's criteria for admissibility** — a distribution has growth of order r ≥ 0 exactly when its moments satisfy v_p(bₙ) + rℓ(n) bounded below, and equivalently by disc-norm and Riemann-sum bounds; log(1 + T) has order exactly one ([`mem_admissible_iff_norm_coeff_amiceTransform_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Admissible.html#TauCeti.LocallyAnalyticDistribution.mem_admissible_iff_norm_coeff_amiceTransform_le), [`derivative_one_mem_admissible_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Admissible.html#TauCeti.LocallyAnalyticDistribution.derivative_one_mem_admissible_iff)).
- **Ingleton's nonarchimedean Hahn–Banach theorem** — a continuous linear map from a subspace of an ultrametric seminormed space into a spherically complete ultrametric space extends with the same operator norm. ([`ContinuousLinearMap.exists_extension_norm_eq_of_sphericallyComplete`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/HahnBanach/Nonarchimedean.html#ContinuousLinearMap.exists_extension_norm_eq_of_sphericallyComplete)).

### Notable definitions and infrastructure

- **The projective-limit topology on distributions** ([`topologicalSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Topology.html#TauCeti.LocallyAnalyticDistribution.topologicalSpace)) is the topology of the stage seminorms. It is complete, and convolution is jointly continuous for it.
- **Admissible distributions** ([`admissible`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Admissible.html#TauCeti.LocallyAnalyticDistribution.admissible)) form the submodule of r-admissible distributions, defined in Pollack–Stevens form by ‖μ‖_{LA_h} = O(p^(rh)). Orders add under convolution, the derivative raises the order by one, and ψ, dilation and residue restriction preserve it.
- **Division by the coordinate on the units** ([`divCoord`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/DivCoord.html#TauCeti.LocallyAnalyticDistribution.divCoord)) makes multiplication by x a topological isomorphism of the distributions supported on ℤ_pˣ. On all distributions, x is surjective, with kernel the line through δ₀.

### Roadmap coverage

- **Layer 0 is partial.** Of its functional analysis, the Hahn–Banach theorem and the distribution topology on ℤ_p are in. Nothing has landed for the exact categories and completed tensors of §0.0, the Fréchet open mapping and three-space results, Hyodo–Kato cohomology of Stein curves, or the polydiscs and compact manifolds of §0.3.
- **Layer 1 is partial.** Done:
  - the topological comparison of §1.1;
  - every entry of §1.4 on ℤ_p, with the twist and Fourier formulas stated pointwise;
  - part (1) of the division-by-x lemma.

  Not done:
  - part (2) of that lemma, the clopen integrals of x^k;
  - most of §1.2: only a radius comparison for open-disc series has landed;
  - the manifold constructions of §1.3: pushforward, external product and multiplication by analytic functions;
  - all of §1.5 beyond primitives of open-disc series.
- **Layer 2 is partial.** In §2.1 only the growth characterisation of order r has landed. C^r, the duality D_r = C^r′, order zero as bounded measures and the Amice–Vélu–Vishik theorem are missing, as are §§2.2–2.3.
- **Layers 3 and 4 are untouched.**

## The frontier

- **Functions of class C^r** — define C^r(ℤ_p, L) by Mahler-coefficient decay and prove density of locally polynomial functions. Then identify the admissible distributions with its dual.
- **Order zero is bounded measures** — only one direction is in: bounded measures are 0-admissible. The converse, and the description by additive bounded families of masses, remain.
- **The Amice–Vélu–Vishik theorem** — unique extension to order r from locally polynomial functions of degree ≤ N when r < N + 1, and sharpness via d^(N+1)δ₀. This needs C^r and its wavelet basis.
- **Primitives and non-splitting (§1.5)** — show that d/dx on LA(ℤ_p, K) is surjective with the locally constant functions as kernel, and that it has no continuous section. The non-split logarithm sequence also needs the strong duality of §0.3.
- **The Fréchet open mapping theorem** — the second Layer 0 theorem stated in Suggested.lean. Nothing toward it appears in the record.
