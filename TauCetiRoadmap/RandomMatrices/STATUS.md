<!--tauceti-status:v1 {"roadmap":"RandomMatrices","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reassociation of products and repeated extensions, not found stated in Tau Ceti (possibly supplied by Mathlib)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Jacobi Gram-ratio law, general Mehta-Selberg normalisation, tridiagonal beta models, Weyl integration on U(n), Ginibre eigenvalue law via Schur, HCIZ","state":"partial"},{"id":"Layer 6","remaining":"asymptotic freeness jointly with deterministic matrices; Haar-conjugated freeness with Weingarten calculus","state":"partial"},{"id":"Layer 7","remaining":"deformed Wigner limit, almost-sure population-covariance law, sample-covariance spike, nonlinear shrinkage","state":"partial"},{"id":"Layer 8","remaining":"assembling the GUE Tracy-Widom limit, F2 at minus infinity, Airy count laws, GOE Pfaffians/F1/Painleve II, linear-statistics CLT","state":"partial"},{"id":"Layer 9","remaining":"empirical-measure principle under the README's weaker growth condition on V","state":"partial"},{"id":"Layer 10","state":"done"}],"readme_sha":"0df7ee80cda51ff216747f27e586142026be9f16e50fe346f908e3a447816e19","roadmap":"RandomMatrices","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: RandomMatrices

This file documents the status of the RandomMatrices roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four headline laws are proved: the semicircle law, the Marchenko–Pastur law and the circular law. Layers 1–4 and 10 are done. The fourth headline, the GUE Tracy–Widom limit, has all its main ingredients but is not yet assembled. The GUE bulk gap law, the GOE/GUE largest-eigenvalue large deviation principle and the spiked GOE/GUE transition are done. Layers 5–9 remain partial, and so does Layer 0.

### Named results

- **The circular law**: for an i.i.d. complex array with mean zero and `E|ξ|² = 1`, the eigenvalue measures of `Xₙ/√n` converge almost surely to the uniform law on the unit disc ([`circular_law_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/CircularLaw/IID.html#ProbabilityTheory.iIndepFun.circular_law_ae)).
- **Wigner's semicircle law**: for i.i.d. complex upper entries of finite second moment, the spectral measures converge almost surely to the semicircle law ([`wigner_semicircle_ae`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/Wigner/SemicircleLaw.html#TauCeti.Probability.wigner_semicircle_ae)). The [Marchenko–Pastur law](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/SampleCovariance/MarchenkoPastur.html#TauCeti.Probability.marchenkoPastur_ae) is its sample-covariance counterpart.
- **The GUE bulk gap probability**: for `|E| < 2`, the probability that no eigenvalue rescaled by `Nρ_sc(E)` lies in a bounded set `A` tends to the sine-kernel Fredholm determinant on `L²(A)`. Joint count laws converge too ([`tendsto_measureReal_gueMeasure_particleCount_bulk_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/BulkLimit.html#TauCeti.Probability.tendsto_measureReal_gueMeasure_particleCount_bulk_eq_zero)).
- **Large deviations of the largest eigenvalue**: for the GOE and GUE, the top eigenvalue satisfies a principle at speed `n` with rate `J_β`, which is Anderson–Guionnet–Zeitouni Theorem 2.6.6 ([`hasLDP_map_iSup_eigenvalues_gaussianEnsemble`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LargestEigenvalue/Principle.html#TauCeti.Probability.hasLDP_map_iSup_eigenvalues_gaussianEnsemble)). It complements the empirical-measure principle at speed `N²`.
- **The spiked GOE/GUE transition**: after a rank-one perturbation `θuuᴴ`, the top eigenvalue tends to `θ + 1/θ` when `θ > 1` and to `2` otherwise. The eigenvector overlaps tend to `1 − 1/θ²` and to `0` respectively, which is Benaych-Georges–Nadakuditi's theorem ([`ae_tendsto_iSup_eigenvalues_gaussianEnsemble_add_smul_vecMulVec`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/Spike.html#TauCeti.Probability.ae_tendsto_iSup_eigenvalues_gaussianEnsemble_add_smul_vecMulVec)).

### Notable definitions and infrastructure

- **Joint count laws** ([`IsJointCountLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/JointCountLaw.html#TauCeti.IsJointCountLaw)) are Soshnikov's laws on `ℕᵐ`, determined by a Fredholm-determinant generating function. A general [convergence criterion](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/JointCountLaw.html#TauCeti.exists_isJointCountLaw_tendsto) reduces local limits to locally uniform kernel convergence.
- **The Tracy–Widom function** [`F₂`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/TracyWidom.html#TauCeti.tracyWidomTwo) is defined as `det(I − K_Ai)` on `L²(s, ∞)`, and it is continuous with limit `1` at `+∞`. It is the target of the edge limit.
- **Analytic R- and S-transforms of measures** turn free additive and multiplicative convolution into addition and multiplication ([`sTransform_freeMulConv`](https://taucetiproject.org/docs/TauCeti/Probability/FreeProbability/Law/S/Transform.html#MeasureTheory.Measure.sTransform_freeMulConv)). Through Silverstein's equation they give the population-covariance law `MP_y ⊠ ν`.

### Roadmap coverage

Layers 1, 2, 3, 4 and 10 are done. The rest are partial:

- **Layer 0** has the product extensions and the §0.1 checks. No Tau Ceti statement of reassociation or of repeated extension was found; these may come from Mathlib.
- **Layer 5** has the Laguerre beta ensemble, which is determinantal at `β = 2`, and the real Gaussian Gram eigenvalue law. It lacks the Jacobi Gram-ratio law, the general Mehta–Selberg normalisation, tridiagonal models, Weyl integration on `U(n)`, the Ginibre eigenvalue law via Schur, and HCIZ.
- **Layer 6** has analytic transforms, weak continuity and almost-sure Wigner freeness. It lacks freeness jointly with deterministic matrices and Haar-conjugated freeness.
- **Layer 7** has the oracle, the Pastur and Silverstein equations and the GOE/GUE spike theorem. It lacks the deformed Wigner limit, the almost-sure population-covariance law, the sample-covariance spike and nonlinear shrinkage.
- **Layer 8** has the bulk sine-kernel limits and the edge kernel limit. It lacks the Tracy–Widom limit, Airy count laws, GOE Pfaffians with `F₁` and Painlevé II, and the linear-statistics CLT.
- **Layer 9** is done except that §§9.1–9.4 assume a confinement condition stronger than the README's growth condition.

## The frontier

- **GUE Tracy–Widom (§8.4).** The finite-`n` [Fredholm formula for the largest eigenvalue](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LocalScaling.html#TauCeti.Probability.measureReal_gueMeasure_forall_mul_sub_orderedEigenvalues_le_eq_fredholmDet) is proved. So are the edge kernel limit with exponential bounds and the continuity of Fredholm determinants under weighted domination. What remains is to combine them into `P(n^(2/3)(λ_max − 2) ≤ s) → F₂(s)`, and then to prove `F₂ → 0` at `−∞` and the Airy count laws.
- **Population covariance and its spikes (§§7.2–7.3).** The analytic side is done, since `MP_y ⊠ ν` solves Silverstein's equation. What remains is the almost-sure spectral limit of `T^(1/2)XX*T^(1/2)/n`, the sample-covariance spike, and then nonlinear shrinkage (§7.4).
- **Deformed Wigner matrices (§7.1).** The target is `L_{Dₙ+√t Hₙ} → ν ⊞ SC_t`. It needs asymptotic freeness jointly with deterministic matrices, which §6.5 does not yet provide.
- **Haar-conjugated freeness (§6.5).** This needs Weingarten calculus, for which no random-matrix version was found.
- **Exact integration (§§5.3–5.4).** Weyl integration on `U(n)`, the Ginibre eigenvalue density via Schur coordinates, HCIZ and the tridiagonal beta models remain.
