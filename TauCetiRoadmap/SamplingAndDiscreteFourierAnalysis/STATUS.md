<!--tauceti-status:v1 {"roadmap":"SamplingAndDiscreteFourierAnalysis","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the cyclic convolution theorem 𝓕(Φ ⋆ Ψ) = Φ̂ · Ψ̂ on ZMod N (1.2)","state":"partial"},{"id":"Layer 2","remaining":"characteristic polynomial and determinant of circulants (2.2) and the group-algebra embedding (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0f10880b58d8b899762facc556f0e3a769cc547d4666c77e923eae0b14e793fa","roadmap":"SamplingAndDiscreteFourierAnalysis","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SamplingAndDiscreteFourierAnalysis

This file documents the status of the SamplingAndDiscreteFourierAnalysis roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two finite layers have started. Parseval's identity for the discrete Fourier transform is proved, and circulant matrices are diagonalized by the Fourier matrix and identified as the commutant of the cyclic shift. The cyclic convolution theorem, circulant determinants and the group-algebra picture are still open. Nothing has begun on uncertainty principles, convolution systems on `ℤ`, aliasing or sampling.

### Named results

- **Parseval's identity on `ZMod N`** — for the unnormalized transform, `∑ conj(Φ̂) Ψ̂ = N ∑ conj(Φ) Ψ`, with the factor `N` fixed by Mathlib's normalization ([`TauCeti.sum_conj_dft_mul_dft`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Parseval.html#TauCeti.sum_conj_dft_mul_dft)); the norm form `∑ |Φ̂|² = N ∑ |Φ|²` is [`TauCeti.sum_norm_dft_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Parseval.html#TauCeti.sum_norm_dft_sq).
- **Diagonalization of circulant matrices** — the Fourier matrix intertwines the circulant with first column `v` and the diagonal matrix of `v̂` ([`TauCeti.dftMatrix_mul_circulant`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Matrix.html#TauCeti.dftMatrix_mul_circulant)), equivalently `circulant v = F⁻¹ diag(v̂) F` ([`TauCeti.circulant_eq_inv_dftMatrix_mul_diagonal_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Matrix.html#TauCeti.circulant_eq_inv_dftMatrix_mul_diagonal_mul)).
- **The commutant of the cyclic shift** — for `N ≠ 0`, a matrix indexed by `ZMod N` commutes with the shift exactly when it is circulant, so the translation-invariant linear maps are the convolutions ([`Matrix.commute_circulant_single_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Circulant.html#Matrix.commute_circulant_single_iff)). The same holds for a shift by any generator of an additive group ([`Matrix.commute_circulant_single_iff_of_zmultiples_eq_top`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Circulant.html#Matrix.commute_circulant_single_iff_of_zmultiples_eq_top)).

### Notable definitions and infrastructure

- **The discrete Fourier matrix** [`TauCeti.dftMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Matrix.html#TauCeti.dftMatrix) — the matrix of `ZMod.dft` in the standard basis, shown to be a [unit](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Matrix.html#TauCeti.isUnit_dftMatrix). Its invertibility is what the conjugation argument for the characteristic polynomial and determinant (2.2) needs.
- **Translation invariance characterizes circulant matrices** — over any additive group, a matrix is circulant exactly when its entries are unchanged when both indices are translated together ([`Matrix.exists_eq_circulant_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Circulant.html#Matrix.exists_eq_circulant_iff)). The commutant theorem rests on this.

### Roadmap coverage

Layer 1 is partial: Parseval's identity (1.1) is proved, but no declaration stating the cyclic convolution theorem (1.2) appears in the evidence. Layer 2 is partial: the diagonalization (2.1) and the commutant of the shift (2.3) are proved, while the characteristic polynomial and determinant (2.2) and the embedding of the group algebra `ℂ[ℤ/N]` as the circulant matrices (2.4) are open. Layers 3 (uncertainty), 4 (stability of convolution on `ℤ`), 5 (aliasing) and 6 (band-limited functions and the sampling theorem) are untouched.

## The frontier

- **Circulant characteristic polynomial and determinant (2.2)** — `charpoly(circulant v) = ∏ (X − v̂(k))` and `det = ∏ v̂(k)`. All the ingredients have landed: the diagonalization and the invertibility of the Fourier matrix. What remains is the conjugation-invariance step.
- **The cyclic convolution theorem (1.2)** — `𝓕(Φ ⋆ Ψ) = Φ̂ · Ψ̂` pointwise for Mathlib's `addRingConvolution` on `ZMod N`. It is the one missing piece of Layer 1 and a finite computation.
- **Circulant matrices as the group algebra (2.4)** — an injective `ℂ`-algebra homomorphism from `AddMonoidAlgebra ℂ (ZMod N)` onto the circulant matrices, built with `AddMonoidAlgebra.lift`.
- **The Donoho–Stark uncertainty principle (3.1)** — `N ≤ |supp f| · |supp f̂|` for nonzero `f`. Its prerequisite, Parseval's identity, is now available. Tao's prime-modulus bound (3.2) further needs Chebotarev's theorem on minors of the Fourier matrix, which the roadmap says must be proved here.
- **Independent analytic layers (4–6)** — BIBO stability, aliasing and the Whittaker–Shannon theorem do not depend on the finite layers and can start at any time. The sampling theorem draws on the Paley–Wiener spaces of DiracScatteringAndNonlinearFourierTransform.
