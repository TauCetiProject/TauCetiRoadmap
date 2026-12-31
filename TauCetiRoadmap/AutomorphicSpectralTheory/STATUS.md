<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheory","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"direct integrals and spectral realizations, LF/vector-valued analysis (§§0.11–0.15, 0.17), M large-argument growth, cycle integral, V_s, cycle covers","state":"partial"},{"id":"Layer 1","remaining":"normalized induction and adelic Eisenstein theory; essential self-adjointness and cusp realization in §1.16a; E_N eigen-equation; Poincaré family","state":"partial"},{"id":"Layer 2","remaining":"resolvent kernel §2.19, continuation of G_{N,s} to s = 1 (§2.24), intertwining operators and Langlands continuation","state":"partial"},{"id":"Layer 3","remaining":"truncation operator Λᵀ, GLₙ cutoff Γ_P of §3.17a, Maass–Selberg relations, wave packets","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"K_{P,f}, weighted orbital integrals and §6.8 consequences, normalized J_G, Paley–Wiener, trace formulas","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"9676d82d1c330c9b04b274020cbe7e4b7a619b192afb42b6383afe707e4080e6","roadmap":"AutomorphicSpectralTheory","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: AutomorphicSpectralTheory

This file documents the status of the AutomorphicSpectralTheory roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Complete: Arthur's `(G,M)`-family regularization (§6.7) and the analytic Fredholm theorem (§0.16). The splitting formula of §6.8 is proved in determinant form. The modular Green kernel of §2.25 is complete for `Re s > 1`, including its distributional point source, but it is not continued to `s = 1`. Layers 0–3 and 6 are partial. Direct integrals, adelic Eisenstein series, the truncation operator and the spectral decomposition have not begun.

### Named results

- **The analytic Fredholm theorem**: take an analytic family of compact operators near a preconnected set. Either `1 − K(z)` is invertible nowhere, or it is invertible off a discrete set, with a meromorphic inverse whose Laurent coefficients have finite rank. Fredholm-valued families satisfy the same statements ([`forall_not_isUnit_one_sub_or_forall_eventually_isUnit`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/Analytic.html#TauCeti.forall_not_isUnit_one_sub_or_forall_eventually_isUnit)).
- **The point source of the automorphic Green function**: for `Re s > 1`, `(Δ − s(1 − s)) G_{N,s}(z, ·) = −4π Σ_γ δ_{γz}` as distributions on `ℍ`. A version on `Γ₀(N)\ℍ` also holds. Away from the orbit, `G_{N,s}` satisfies the eigen-equation in each variable ([`integral_automorphicGreen_mul_hyperbolicLaplacian_sub`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AutomorphicGreen/PointSource.html#TauCeti.UpperHalfPlane.integral_automorphicGreen_mul_hyperbolicLaplacian_sub)).
- **Arthur's regularization of `(G,M)`-families**: take smooth members on chambers with simple coroot bases that agree on shared walls. Then `Σ_P c_P/θ_P` extends smoothly across every wall, and the extension is unique among continuous functions ([`IsCorootFamily.contDiff_regularizedSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Regularization.html#TauCeti.ArthurFamily.IsCorootFamily.contDiff_regularizedSum)).
- **Arthur's determinant splitting formula**: after a generic translation, the regularized product `(cd)_M` is a sum over pairs of complementary faces. Each term multiplies partial regularizations, weighted by the Haar determinant `d_M^G(L₁, L₂)` ([`regularizedSum_mul_eq_sum_splittingFaces`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/DeterminantSplitting.html#TauCeti.ArthurFamily.IsCorootFamily.regularizedSum_mul_eq_sum_splittingFaces)).
- **The automorphic kernel represents right convolution**: for a discrete subgroup `Γ` and continuous compactly supported `f`, right convolution on `Γ\G` is integration against `K_f(x, y) = Σ_γ f(x⁻¹γy)`. The same holds on the norm-one adelic quotient ([`integral_mul_eq_integral_automorphicKernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Kernel.html#Subgroup.integral_mul_eq_integral_automorphicKernel)).

### Notable definitions and infrastructure

- **The point-pair invariant** `g_s = −2 Q_{s−1}(cosh d)` ([`pointPairInvariant`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair/Basic.html#TauCeti.UpperHalfPlane.pointPairInvariant)) is a fundamental solution of `Δ − s(1 − s)` with a logarithmic diagonal singularity. Its orbit sum is the level-`N` [Green function](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AutomorphicGreen/Basic.html#TauCeti.UpperHalfPlane.automorphicGreen), which is symmetric, invariant in each variable and descends to `Γ₀(N)\ℍ`.
- **The hyperbolic Laplacian of `Γ\ℍ`** ([`friedrichsLaplacian`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/FriedrichsLaplacian.html#Subgroup.friedrichsLaplacian)) is the self-adjoint, nonnegative Friedrichs extension. For finite-index `Γ` its kernel is the constants. Its [positive spectral bottom](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/PositiveSpectralBottom.html#Subgroup.positiveSpectralBottom) on the mean-zero part has a variational characterization.
- **Arthur's coroot denominator** ([`arthurTheta`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/CorootDenominator.html#Module.Basis.arthurTheta)) comes with the cone indicators of §3.1. These satisfy the [Langlands combinatorial identity](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Truncation.html#Module.Basis.arthurTau_mul_signedArthurHatTau), which drives the recursion for Arthur's cutoff `Γ′`.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: §0.5, §§0.8–0.10, §0.16, §§0.25–0.26 and §§0.35–0.38.
  - §§0.27–0.28 are done except for the growing large-argument asymptotic of `M`. The `I_ν` comparison is stated through `₁F₁` rather than through `M`.
  - I found nothing for direct integrals and spectral realizations (§§0.1–0.4, 0.6–0.7), the LF and vector-valued analysis (§§0.11–0.15, 0.17), the cycle covers, the cycle integral or `V_s`.
- **Layer 1** is partial, and only in the modular branch. §1.16a has the Friedrichs realization but no essential self-adjointness, cusp Fourier realization or compact cuspidal resolvent. I found no eigen-equation for `E_N`, no normalized induction and no adelic Eisenstein series.
- **Layer 2** is partial. §2.25 is done for `Re s > 1`. I found no resolvent kernel (§2.19), no continuation (§2.24) and no intertwining theory.
- **Layer 3** is partial. §3.1 is done, and §3.17a has `Γ′` but not the `GLₙ` cutoff. There is no truncation operator and there are no Maass–Selberg relations.
- **Layer 6** is partial. §6.7 is done, and §6.8 is done for the families but not for weighted orbital integrals. §6.4 has the kernel but not `K_{P,f}`, and §6.9 has only an abstract orbital measure. Paley–Wiener theory is absent.
- **Layers 4, 5 and 7** are unassessed.

## The frontier

- **The weight-zero resolvent kernel (§2.19)**: build the kernel of `(Δ_N − s(1 − s))⁻¹` and its continuation in the test-space topology, with finite-rank polar parts. The self-adjoint Laplacian and the analytic Fredholm theorem are available.
- **Continuation of the Green kernel (§2.24)**: continue `G_{N,s}` to a neighbourhood of `s = 1`, with a simple pole of residue `κ_N`. The point source now gives the distributional side of the comparison `G_{N,s} = −4πR_{N,s}`, but the comparison itself waits on §2.19.
- **Finishing §1.16a**: prove essential self-adjointness, identify the domain, and build the cusp Fourier realization with a compact cuspidal resolvent.
- **Parabolic kernels (§6.4)**: define `K_{P,f}` through the unipotent integral and the Levi sum. The truncated kernels of §6.5 depend on them.
- **Arthur truncation (§§3.2, 3.17a)**: build `Λᵀ` and the `GLₙ` cutoff `Γ_P` with `Γ_P = Γ′_P`. The cones and `Γ′` are ready.
