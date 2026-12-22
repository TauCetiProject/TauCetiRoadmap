<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"direct integrals, spectral realizations, vector-valued analysis, W asymptotics, cycle integral, V_s, cycle covers, representation foundations","state":"partial"},{"id":"Layer 1","remaining":"normalized induction and all adelic Eisenstein theory; modular §1.16a realization, E_N eigen-equation, Poincaré family","state":"partial"},{"id":"Layer 2","remaining":"eigen-equation for G_{N,s}, continuation §2.24, resolvent kernel §2.19, intertwining operators and Langlands continuation","state":"partial"},{"id":"Layer 3","remaining":"truncation operator Λᵀ, GLₙ cutoff Γ_P of §3.17a, Maass–Selberg relations, wave packets","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"general §6.8 splitting formula, K_{P,f}, normalized J_G, Paley–Wiener, weighted orbital integrals, trace formulas","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"3760cf6b9982d81d13f30b1eccdbd17b6182721cbdb4be5722070341edad7c34","roadmap":"AutomorphicSpectralTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AutomorphicSpectralTheory

This file documents the status of the AutomorphicSpectralTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Arthur's `(G,M)`-family regularization (§6.7) is complete. Pieces of Layers 0, 1, 2, 3 and 6 are in the tree: the Herglotz theorem and Hilbert–Schmidt traces, the modular branch, the combinatorics of truncation, the automorphic kernel and the convergent level-`N` Green function. Direct integrals, adelic Eisenstein series, the truncation operator and the spectral decomposition have not begun.

### Named results

- **Arthur's regularization of `(G,M)`-families**: for smooth members on chambers with simple coroot bases that agree on shared walls, `Σ_P c_P/θ_P` extends smoothly across every wall, uniquely even among continuous functions, and products and face restrictions of families are again families ([`IsCorootFamily.contDiff_regularizedSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Regularization.html#TauCeti.ArthurFamily.IsCorootFamily.contDiff_regularizedSum)).
- **The Langlands combinatorial identity**: the strict root-cone indicator convolved with the signed dual-weight indicator is the identity of the incidence algebra of parabolics. It drives Arthur's recursion (9.1) for the cutoff `Γ′` ([`arthurTau_mul_signedArthurHatTau`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Truncation.html#Module.Basis.arthurTau_mul_signedArthurHatTau)).
- **The automorphic kernel represents right convolution**: for a discrete subgroup `Γ` and compactly supported continuous `f`, right convolution on `Γ\G` is integration against `K_f(x, y) = Σ_γ f(x⁻¹γy)`. The same holds on the norm-one adelic quotient ([`integral_mul_eq_integral_automorphicKernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Kernel.html#Subgroup.integral_mul_eq_integral_automorphicKernel)).
- **Convergence of the automorphic Green function**: for `Re s > 1`, the series `G_{N,s}(z, w) = Σ_{Γ₀(N)/±1} g_s(z, γw)` converges absolutely, and the result is symmetric and `Γ₀(N)`-invariant in each variable. The proof bounds the orbit sum by the real-analytic Eisenstein series ([`summable_norm_pointPairInvariant_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AutomorphicGreen.html#TauCeti.UpperHalfPlane.summable_norm_pointPairInvariant_smul)).
- **The Herglotz representation theorem**: a holomorphic function on the upper half-plane with nonnegative imaginary part is uniquely `a + bz + ∫ ((t − z)⁻¹ − t/(1 + t²)) dν(t)`, with `b ≥ 0` ([`existsUnique_eq_subtractedResolventKernel_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Herglotz/Basic.html#TauCeti.existsUnique_eq_subtractedResolventKernel_add)).

### Notable definitions and infrastructure

- **Arthur's coroot denominator** ([`arthurTheta`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/CorootDenominator.html#Module.Basis.arthurTheta)) is compatible with direct sums through the Haar splitting coefficient. That coefficient is the `d_M^G(L₁, L₂)` of §6.8. [Arthur's inversion identity](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/DenominatorInversion.html#Module.Basis.arthurInvTheta_mul_signedArthurInvHatTheta) inverts the denominator against its signed dual in the incidence algebra.
- **The point-pair invariant** ([`pointPairInvariant`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.html#TauCeti.UpperHalfPlane.pointPairInvariant)) `g_s = −2 Q_{s−1}(cosh d)` is symmetric and isometry-invariant. Off the diagonal it is a Laplace eigenfunction with eigenvalue `s(1 − s)`. It rests on a full theory of the Legendre function `Q_ν`.
- **The orbital measure** ([`orbitalMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/OrbitCutoff/OrbitalIntegral.html#MeasureTheory.Measure.orbitalMeasure)) lives on a conjugacy class, built from a centralizing subgroup. It has the scaling and conjugation-invariance statements of §6.9, and its support is the closure of the class.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: §0.5, §§0.8–0.10, §0.25 and §§0.35–0.38.
  - Whittaker `W` lacks its decaying asymptotics, and §0.29 holds only for natural exponents.
  - I found nothing for direct integrals, spectral realizations, vector-valued analysis, Fredholm continuation, the cycle covers, `V_s` or the representation foundations.
- **Layer 1** is partial, in the modular branch only. The §1.16 Kloosterman sums and Laplacians are present, and `E_N` has its invariance and residue. There is no normalized induction and no adelic Eisenstein series.
- **Layer 2** is partial.
  - §2.25 has its convergent sum, symmetry and invariance, but not the eigen-equation.
  - I found no continuation (§2.24), no resolvent kernel (§2.19) and no intertwining theory.
- **Layer 3** is partial.
  - Done: §3.1.
  - §3.17a has the general `Γ′` but not the `GLₙ` cutoff.
  - There is no truncation operator and there are no Maass–Selberg relations.
- **Layer 6** is partial.
  - Done: §6.7.
  - §6.4 has the kernel but not `K_{P,f}`.
  - §6.8 has its rank-one case and the partial regularization.
  - §6.9 has the abstract orbital measure.
  - Paley–Wiener theory and weighted orbital integrals are absent.
- **Layers 4, 5 and 7** are unassessed. Searches for their headline objects found nothing.

## The frontier

- **Arthur's splitting formula (§6.8)**: prove `(cd)_M = Σ_Q c_M^Q d′_Q` in general. Already in place are the rank-one case, the [partial regularization over a face](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/PartialRegularization.html#TauCeti.ArthurFamily.IsCorootFamily.existsUnique_contDiff_sum_dualFace), the independence of face coefficients from the chamber, and the splitting coefficient.
- **The Green kernel's eigen-equation and continuation (§§2.24–2.25)**: show `Δ G_{N,s} = s(s − 1) G_{N,s}` off the orbit diagonal from the point-pair eigen-equation and locally uniform convergence. Continuation to `s = 1` with residue `κ_N` also needs the resolvent comparison of §2.19.
- **Parabolic kernels (§6.4)**: define `K_{P,f}` by the unipotent integral and Levi sum. These kernels feed the truncated kernels of §6.5.
- **Arthur truncation (§§3.2, 3.17a)**: build the operator `Λᵀ`, and the `GLₙ` cutoff `Γ_P` with `Γ_P = Γ′_P`. The cones and `Γ′` are ready.
- **Normalized orbital integrals (§6.9)**: specialize the orbital measure to `G(F_S)` and add the factor `|D(γ)|^{1/2}`.
