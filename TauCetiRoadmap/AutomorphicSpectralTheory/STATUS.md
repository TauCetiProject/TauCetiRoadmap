<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheory","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"direct integrals, spectral realizations, vector-valued analysis, W large-argument asymptotics, cycle integral, V_s, cycle covers, representation foundations","state":"partial"},{"id":"Layer 1","remaining":"normalized induction and all adelic Eisenstein theory; modular §1.16a realization, E_N eigen-equation, Poincaré family","state":"partial"},{"id":"Layer 2","remaining":"eigen-equation for G_{N,s}, continuation §2.24, resolvent kernel §2.19, intertwining operators and Langlands continuation","state":"partial"},{"id":"Layer 3","remaining":"truncation operator Λᵀ, GLₙ cutoff Γ_P of §3.17a, Maass–Selberg relations, wave packets","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"§6.8 weighted-orbital consequences, K_{P,f}, normalized J_G, Paley–Wiener, weighted orbital integrals, multiplicative families, trace formulas","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"3760cf6b9982d81d13f30b1eccdbd17b6182721cbdb4be5722070341edad7c34","roadmap":"AutomorphicSpectralTheory","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: AutomorphicSpectralTheory

This file documents the status of the AutomorphicSpectralTheory roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Arthur's `(G,M)`-family regularization (§6.7) is complete. The splitting formula of §6.8 is proved in determinant form, though not yet applied to weighted orbital integrals. Layers 0–3 are partial, and direct integrals, adelic Eisenstein series, the truncation operator and the spectral decomposition have not begun.

### Named results

- **Arthur's regularization of `(G,M)`-families** — for smooth members on chambers with simple coroot bases that agree on shared walls, `Σ_P c_P/θ_P` extends smoothly across every wall, uniquely even among continuous functions ([`IsCorootFamily.contDiff_regularizedSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Regularization.html#TauCeti.ArthurFamily.IsCorootFamily.contDiff_regularizedSum)).
- **Arthur's determinant splitting formula** — after a generic translation, the regularized product `(cd)_M` is a sum over pairs of meeting faces with complementary normal spaces. Each term is a product of partial regularizations weighted by the Haar determinant `d_M^G(L₁, L₂)`. For root-pairing chambers it holds at zero and for noncommuting families ([`regularizedSum_mul_eq_sum_splittingFaces`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/DeterminantSplitting.html#TauCeti.ArthurFamily.IsCorootFamily.regularizedSum_mul_eq_sum_splittingFaces), [`exists_coroot_splitting`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/WeylChamber.html#RootPairing.exists_coroot_splitting)).
- **The Langlands combinatorial identity** — the strict root-cone indicator convolved with the signed dual-weight indicator is the identity of the incidence algebra of parabolics. It drives Arthur's recursion (9.1) for `Γ′` ([`arthurTau_mul_signedArthurHatTau`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Truncation.html#Module.Basis.arthurTau_mul_signedArthurHatTau)).
- **The automorphic kernel represents right convolution** — for a discrete subgroup `Γ` and compactly supported continuous `f`, right convolution on `Γ\G` is integration against `K_f(x, y) = Σ_γ f(x⁻¹γy)`. The same holds on the norm-one adelic quotient ([`integral_mul_eq_integral_automorphicKernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Kernel.html#Subgroup.integral_mul_eq_integral_automorphicKernel)).
- **The Herglotz representation theorem** — a holomorphic function on the upper half-plane with nonnegative imaginary part is uniquely `a + bz + ∫ ((t − z)⁻¹ − t/(1 + t²)) dν(t)`, with `b ≥ 0` ([`existsUnique_eq_subtractedResolventKernel_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Herglotz/Basic.html#TauCeti.existsUnique_eq_subtractedResolventKernel_add)).

### Notable definitions and infrastructure

- **Arthur's coroot denominator** ([`arthurTheta`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/CorootDenominator.html#Module.Basis.arthurTheta)) is compatible with direct sums through the Haar splitting coefficient. [Arthur's inversion identity](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/DenominatorInversion.html#Module.Basis.arthurInvTheta_mul_signedArthurInvHatTheta) inverts it against its signed dual in the incidence algebra.
- **The point-pair invariant** ([`pointPairInvariant`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.html#TauCeti.UpperHalfPlane.pointPairInvariant)) `g_s = −2 Q_{s−1}(cosh d)` is symmetric and isometry-invariant, and off the diagonal it is a Laplace eigenfunction with eigenvalue `s(1 − s)`. Its orbit sum, the level-`N` [Green function](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/AutomorphicGreen.html#TauCeti.UpperHalfPlane.automorphicGreen), converges absolutely for `Re s > 1`.
- **The orbital measure** ([`orbitalMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/OrbitCutoff/OrbitalIntegral.html#MeasureTheory.Measure.orbitalMeasure)) lives on a conjugacy class and is built from a centralizing subgroup. It satisfies the scaling and invariance statements of §6.9.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: §0.5, §§0.8–0.10, §0.25 and §§0.35–0.38.
  - Whittaker `W` has its Laplace integrals and its behaviour at the origin, but I found no large-argument asymptotics. §0.29 holds only for natural exponents.
  - I found nothing for direct integrals, spectral realizations, vector-valued analysis, Fredholm continuation, the cycle covers, `V_s` or the representation foundations.
- **Layer 1** is partial, in the modular branch only. The §1.16 Kloosterman sums and Laplacians are present, and `E_N` has its invariance and residue. There is no normalized induction and no adelic Eisenstein series.
- **Layer 2** is partial. §2.25 has its convergent sum, symmetry and invariance, but not the eigen-equation. I found no continuation (§2.24), no resolvent kernel (§2.19) and no intertwining theory.
- **Layer 3** is partial. §3.1 is done, and §3.17a has the general `Γ′` but not the `GLₙ` cutoff. There is no truncation operator and there are no Maass–Selberg relations.
- **Layer 6** is partial.
  - Done: §6.7.
  - §6.8 is done for the families themselves. The weighted orbital and character consequences are missing.
  - §6.4 has the kernel but not `K_{P,f}`, and §6.9 has only the abstract orbital measure.
  - Paley–Wiener theory, weighted orbital integrals and the multiplicative families of §§6.27–6.33 are absent.
- **Layers 4, 5 and 7** are unassessed. Searches for their headline objects found nothing.

## The frontier

- **The Green kernel's eigen-equation and continuation (§§2.24–2.25)**: show `Δ G_{N,s} = s(s − 1) G_{N,s}` off the orbit diagonal. Continuation to `s = 1` with residue `κ_N` also needs the resolvent comparison of §2.19.
- **Parabolic kernels (§6.4)**: define `K_{P,f}` by the unipotent integral and the Levi sum. They feed §6.5.
- **Arthur truncation (§§3.2, 3.17a)**: build the operator `Λᵀ`, and the `GLₙ` cutoff `Γ_P` with `Γ_P = Γ′_P`. The cones and `Γ′` are ready.
- **Normalized orbital integrals (§6.9)**: specialize the orbital measure to `G(F_S)` and add the factor `|D(γ)|^{1/2}`. This is the prerequisite for the weighted orbital integrals of §6.10, which the §6.8 splitting then decomposes.
- **The product formula in Levi form (§6.8)**: state `(cd)_M = Σ_{L} c_M^L d_L` under independence of `c_M^Q` from `Q`. The determinant splitting and the [Levi coefficient sum](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/LeviDescent.html#TauCeti.ArthurFamily.IsCorootFamily.regularizedSum_eq_sum_of_isCorootExpansion) are in place, but I found no theorem in this form.
