<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheory","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"direct integrals, spectral realizations, vector-valued analysis, W large-argument asymptotics, cycle integral, V_s, cycle covers, representation foundations","state":"partial"},{"id":"Layer 1","remaining":"normalized induction and adelic Eisenstein theory; §1.16a essential self-adjointness and cusp realization; E_N eigen-equation; Poincaré family","state":"partial"},{"id":"Layer 2","remaining":"continuation of G_{N,s} (§2.24), resolvent kernel §2.19, intertwining operators and Langlands continuation","state":"partial"},{"id":"Layer 3","remaining":"truncation operator Λᵀ, GLₙ cutoff Γ_P of §3.17a, Maass–Selberg relations, wave packets","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"§6.8 weighted-orbital consequences, K_{P,f}, normalized J_G, Paley–Wiener, weighted orbital integrals, multiplicative families, trace formulas","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"37477b6c5e8908bb4b9c5874e858f4b307bd6cc7a17d022ab8ec7bc79114a611","roadmap":"AutomorphicSpectralTheory","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: AutomorphicSpectralTheory

This file documents the status of the AutomorphicSpectralTheory roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Arthur's `(G,M)`-family regularization (§6.7) is complete. The splitting formula of §6.8 is proved in determinant form, but it has not yet been applied to weighted orbital integrals. The modular Green kernel of §2.25 is complete for `Re s > 1` but not continued to `s = 1`. Layers 0–3 are partial. Direct integrals, adelic Eisenstein series, the truncation operator and the spectral decomposition have not begun.

### Named results

- **Arthur's regularization of `(G,M)`-families**: take smooth members on chambers with simple coroot bases that agree on shared walls. Then `Σ_P c_P/θ_P` extends smoothly across every wall, and the extension is unique even among continuous functions ([`IsCorootFamily.contDiff_regularizedSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Regularization.html#TauCeti.ArthurFamily.IsCorootFamily.contDiff_regularizedSum)).
- **Arthur's determinant splitting formula**: after a generic translation, the regularized product `(cd)_M` is a sum over pairs of complementary faces. Each term multiplies partial regularizations, weighted by the Haar determinant `d_M^G(L₁, L₂)` ([`regularizedSum_mul_eq_sum_splittingFaces`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/DeterminantSplitting.html#TauCeti.ArthurFamily.IsCorootFamily.regularizedSum_mul_eq_sum_splittingFaces)).
- **The automorphic kernel represents right convolution**: let `Γ` be a discrete subgroup and `f` compactly supported and continuous. Then right convolution on `Γ\G` is integration against `K_f(x, y) = Σ_γ f(x⁻¹γy)`, and the same holds on the norm-one adelic quotient ([`integral_mul_eq_integral_automorphicKernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Kernel.html#Subgroup.integral_mul_eq_integral_automorphicKernel)).
- **The eigen-equation of the automorphic Green function**: for `Re s > 1`, and away from the orbit diagonal, `Δ G_{N,s} = s(1 − s) G_{N,s}` holds in each variable. This is the roadmap's `Δ_GZ G = s(s − 1) G` ([`hyperbolicLaplacian_automorphicGreen_left`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AutomorphicGreen.html#TauCeti.UpperHalfPlane.hyperbolicLaplacian_automorphicGreen_left)).
- **The Herglotz representation theorem**: a holomorphic function on the upper half-plane with nonnegative imaginary part has a unique representation `a + bz + ∫ ((t − z)⁻¹ − t/(1 + t²)) dν(t)` with `b ≥ 0` ([`existsUnique_eq_subtractedResolventKernel_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Herglotz/Basic.html#TauCeti.existsUnique_eq_subtractedResolventKernel_add)).

### Notable definitions and infrastructure

- **The point-pair invariant** ([`pointPairInvariant`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.html#TauCeti.UpperHalfPlane.pointPairInvariant)) `g_s = −2 Q_{s−1}(cosh d)` is a symmetric, isometry-invariant Laplace eigenfunction. Its orbit sum is the level-`N` [Green function](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AutomorphicGreen.html#TauCeti.UpperHalfPlane.automorphicGreen), which is symmetric, invariant in each variable and absolutely convergent for `Re s > 1`.
- **The hyperbolic Laplacian of `Γ\ℍ`** ([`friedrichsLaplacian`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/FriedrichsLaplacian.html#Subgroup.friedrichsLaplacian)) is the Friedrichs extension from periodized test functions. It is self-adjoint and nonnegative. For finite-index `Γ`, [its kernel is the constants](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/LaplacianKernel.html#Subgroup.ker_friedrichsLaplacian), and the mean-zero subspace reduces it.
- **Arthur's coroot denominator** ([`arthurTheta`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/CorootDenominator.html#Module.Basis.arthurTheta)) comes with the cone indicators of §3.1. Those indicators satisfy the [Langlands combinatorial identity](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Truncation.html#Module.Basis.arthurTau_mul_signedArthurHatTau), which drives Arthur's recursion for the cutoff `Γ′`.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: §0.5, §§0.8–0.10, §0.25 and §§0.35–0.38.
  - Whittaker `W` has its behaviour at the origin but no large-argument asymptotics.
  - I found nothing for direct integrals, spectral realizations, vector-valued analysis, Fredholm continuation, the cycle covers, `V_s` or the representation foundations.
- **Layer 1** is partial, and only in the modular branch.
  - §1.16 is present, and §1.16a has the Friedrichs realization with its kernel and mean-zero reduction.
  - I found no essential self-adjointness, domain identification, cusp Fourier realization or compact resolvent for the cuspidal part.
  - `E_N` has its invariance and residue.
  - There is no normalized induction and no adelic Eisenstein series.
- **Layer 2** is partial. §2.25 is done for `Re s > 1`. I found no continuation (§2.24), no resolvent kernel (§2.19) and no intertwining theory.
- **Layer 3** is partial. §3.1 is done, and §3.17a has `Γ′` but not the `GLₙ` cutoff. There is no truncation operator and there are no Maass–Selberg relations.
- **Layer 6** is partial.
  - §6.7 is done.
  - §6.8 is done for the families but not for their weighted orbital consequences.
  - §6.4 has the kernel but not `K_{P,f}`, and §6.9 has only an abstract orbital measure.
  - Paley–Wiener theory and weighted orbital integrals are absent.
- **Layers 4, 5 and 7** are unassessed; searches for their headline objects found nothing.

## The frontier

- **Continuation of the Green kernel (§2.24)**: continue `G_{N,s}` meromorphically to a neighbourhood of `s = 1`, with a simple pole of residue `κ_N`. This needs the comparison `G_{N,s} = −4πR_{N,s}` with the resolvent kernel.
- **The weight-zero resolvent kernel (§2.19)**: build the kernel of `(Δ_N − s(1 − s))⁻¹` and its continuation in the test-space topology. The self-adjoint operator is now available.
- **Finishing §1.16a**: prove essential self-adjointness, identify the domain, and build the cusp Fourier realization, with a compact resolvent on the cuspidal subspace.
- **Parabolic kernels (§6.4)**: define `K_{P,f}` through the unipotent integral and the Levi sum. The coarse truncated kernels of §6.5 depend on them.
- **Arthur truncation (§§3.2, 3.17a)**: build the operator `Λᵀ` and the `GLₙ` cutoff `Γ_P` with `Γ_P = Γ′_P`. The cones and `Γ′` are ready.
