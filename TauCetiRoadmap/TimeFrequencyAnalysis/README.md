# Roadmap: Euclidean short-time Fourier transform

**Summary.** Construct the short-time Fourier transform (STFT) for arbitrary complex L² signals and windows on finite-dimensional Euclidean spaces. Time-frequency shifts give a continuous coefficient on phase space. Mixed-window orthogonality realizes the coefficient as an L² analysis map, whose Hilbert adjoint gives weak reconstruction. These results supply the continuous transform used in ambiguity functions, localization operators, and Gabor analysis.

The shifts specialize the polarized Schrödinger representation developed for MetaplecticAutomorphicForms. Mathlib supplies Euclidean volume, Fourier theory, and Hilbert adjoints. The layer passes from the shift law to covariance of the continuous coefficient, then uses Plancherel to obtain mixed-window orthogonality and adjoint reconstruction.

## Conventions

Let `E` be a finite-dimensional real inner-product space with its canonical volume. Write `H = L²(E, ℂ)` and `K = L²(E × E, ℂ)`, with product volume on phase space. The coordinate model is `EuclideanSpace ℝ (Fin d)`. Complex inner products are conjugate-linear in the first argument. Write `π(x, ω) = M_ω T_x`, where `T_x f(t) = f(t − x)` and `M_ω f(t) = exp(2πi ⟨t, ω⟩_ℝ) f(t)`.

## Layer 1: The Euclidean L² STFT

### 1.1 Euclidean time-frequency shifts

Define `shift` on `H` by evaluating the polarized Schrödinger representation at additive extension coordinates `(0, −x, ω)`, using the real inner-product pairing and positive Fourier character. The representative formula `coeFn_shift` gives `π(x, ω) f(t) = exp(2πi ⟨t, ω⟩_ℝ) f(t − x)` almost everywhere. Establish the identity law, strong continuity for each fixed signal, and the product rule
`π(x, ω) π(y, η) = exp(−2πi ⟨x, η⟩_ℝ) π(x + y, ω + η)` (Abreu–Gröchenig–Romero, (2.2)).

*Needs:* Mathlib `Real.fourierChar` and `innerₗ`; Tau Ceti `TauCeti.trivialMulDistribMulAction`, `LinearMap.polarizedSchroedingerLp`, `LinearMap.coeFn_polarizedSchroedingerLp`, `LinearMap.norm_polarizedSchroedingerLp_apply`, and `LinearMap.continuous_polarizedSchroedingerLp_apply`.

Checks. The adapter inherits norm preservation (`norm_shift`). On ℝ, `π(1, 0) π(0, ¼) = −i π(1, ¼)`. Reversing the order gives `π(1, ¼)`.

### 1.2 Continuous coefficient, Fourier slice, and covariance

Define `stftValue` by `V_g f(z) = ⟨π(z)g, f⟩_H`. For fixed signals and windows, prove continuity in the phase point and the bound `|V_g f(z)| ≤ ‖g‖₂ ‖f‖₂`. For every fixed position `x`, the function `t ↦ f(t) conj(g(t − x))` is integrable and its negative-sign Fourier integral at every frequency `ω` equals `V_g f(x, ω)`. Prove covariance (`stftValue_shift`):
`V_g(π(a, b)f)(x, ω) = exp(−2πi ⟨a, ω − b⟩_ℝ) V_g f(x − a, ω − b)`. See Abreu–Gröchenig–Romero, (2.1) and the display following (2.4).

*Needs:* §1.1; Mathlib `MeasureTheory.L2.inner_def`, `MeasureTheory.L2.integrable_inner`, and `Real.fourier_eq`.

Checks. At zero, `V_g f(0) = ⟨g, f⟩_H`. Replacing the window by `ig` multiplies the coefficient by `−i`. On ℝ take the indicator signal of `[0, 1]` and indicator window of `[−1, 0]`. Their coefficient at `(1, ¼)` is `2(1 − i)/π`.

### 1.3 The L² analysis map and mixed-window Moyal

Prove square integrability of the pointwise coefficient for phase-space volume (`memLp_stftValue`). For each window construct a bounded complex-linear map `A_g : H → K` whose value on each signal agrees almost everywhere with its coefficient. Prove mixed-window Moyal (`integral_stftValue_mul`):
`∫ conj(V_h k(z)) V_g f(z) dz = ⟨k, f⟩_H ⟨g, h⟩_H`. The left side is `⟨A_h k, A_g f⟩_K`. In particular `‖A_g f‖₂ = ‖g‖₂ ‖f‖₂`, normalized windows give linear isometries, and the zero window gives the zero map. See Gröchenig, Theorem 3.2.1, and Abreu–Gröchenig–Romero, (2.3)–(2.4). In translating (2.3), the window pairing must be conjugated relative to the signal order because the coefficient is conjugate-linear in its window.

For the direct proof, continuity gives measurability of the coefficient. Choose measurable representatives of the signal and window. Applying Tonelli and translation invariance to the squared modulus of their windowed product gives square integrability of that product for **almost every** shift. On those shifts apply the L¹ ∩ L² Plancherel bridge, then bundle the coefficient with `MemLp.toLp`. Mixed-window Moyal follows by cross-Plancherel and Fubini or by polarizing the norm identity in both arguments.

*Needs:* §1.2; Mathlib `MeasureTheory.MemLp.toLp`, `MeasureTheory.MemLp.coeFn_toLp`, `MeasureTheory.L2.inner_def`, and product integration; Tau Ceti `MeasureTheory.Integrable.memLp_fourier_two`, `MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and `MeasureTheory.Integrable.integral_inner_fourier_fourier`.

Checks. With `h = ig`, the right side acquires a factor of `+i` relative to `h = g`. On ℝ take `f(t) = g(t) = t^(−1/3)` on `(0, 1)` and zero elsewhere. At shift zero the windowed product is integrable but its squared modulus has divergent integral.

### 1.4 Weak synthesis and reconstruction

Use the same analysis family throughout (`exists_analysis_reconstruction`). Its Hilbert adjoint satisfies `⟨k, A_g* F⟩_H = ∫ conj(V_g k(z)) F(z) dz` for every `F ∈ K` and `k ∈ H`. This gives a weak formulation of the formal adjoint in Abreu–Gröchenig–Romero, §2.3. The scalar integrand is integrable by Cauchy–Schwarz. Deduce `A_h* A_g f = ⟨g, h⟩_H f`. Division by a nonzero window pairing reconstructs the signal. With the same nonzero window, the reconstruction factor is `‖g‖₂⁻²`.

*Needs:* §1.3; Mathlib `ContinuousLinearMap.adjoint`, `ContinuousLinearMap.adjoint_inner_right`, and `MeasureTheory.L2.inner_def`.

Checks. A normalized window gives `A_g* A_g = I`. Taking `h = ig` gives `A_h* A_g f = i ‖g‖₂² f`. Orthogonal windows give zero composition.

## Worked examples

For the centered shift, conjugate-linearity gives
`⟨exp(−πi ⟨x, ω⟩_ℝ) π(x, ω)g, f⟩_H = exp(πi ⟨x, ω⟩_ℝ) V_g f(x, ω)`.
The indicator example in §1.2 therefore has centered coefficient `2√2/π` at `(1, ¼)`.

## Scope and ownership

[MetaplecticAutomorphicForms](../MetaplecticAutomorphicForms/README.md) §§0.15 and 0.17 supply the polarized Schrödinger action and its Hilbert model in Tau Ceti. [OperatorAlgebraDynamics](../OperatorAlgebraDynamics/README.md) D1.CentralTwists owns the general locally compact abelian family. This roadmap specializes the implemented action to Euclidean shifts. [HeisenbergImprimitivity](../HilbertModules/HeisenbergImprimitivity/README.md) §§2.2–2.4 cover Schwartz–Bruhat coefficients, orthogonality, Poisson and lattice identities. Its Euclidean orthogonality specialization can use §1.3 by comparing coefficients on Schwartz–Bruhat inputs.

[ATLAS](https://github.com/facebookresearch/atlas-lean/issues/26383) has a related [STFT and modulation-spaces blueprint](https://github.com/facebookresearch/atlas-lean/pull/26547). Independent prior art includes [Ambiguity-Zeros](https://github.com/lukasliehr/Ambiguity-Zeros/tree/b06b75df4225917cbda2591a7e82ce81b202ed25) and [Schwartz_Gabor_Frames](https://github.com/jaumededios/Schwartz_Gabor_Frames/tree/deb9da1d172738222ae6144a6a3b0b280fcb05be). These are reference points, not dependencies. Lattices, frames, Wigner distributions, modulation spaces, and quantum harmonic analysis are outside this roadmap.

## Exact supplier contracts

### From Mathlib

Use `innerₗ` and the canonical volume on finite-dimensional real inner-product spaces, along with `Real.fourierChar` and `Real.fourier_eq`. The native L² inner-product integral and integrability statements connect the coefficient to the Fourier slice. For the phase-space map and synthesis, use `MemLp.toLp` with the explicit product measure and `ContinuousLinearMap.adjoint`.

### From Tau Ceti’s polarized Schrödinger representation

Use `LinearMap.polarizedSchroedingerLp` and its representative, norm and strong-continuity results in §1.1. Use its group law on the Euclidean slice rather than restating the representation or requiring completion of another roadmap milestone.

### From Tau Ceti’s L¹/L² Fourier theory

Use the raw-windowed-product lemmas `MeasureTheory.Integrable.memLp_fourier_two`, `MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and `MeasureTheory.Integrable.integral_inner_fourier_fourier` on the almost-everywhere set of shifts where the windowed product is L².

## References

- Karlheinz Gröchenig, [*Foundations of Time-Frequency Analysis*, Chapter 3](https://doi.org/10.1007/978-1-4612-0003-1_4), 2001, pp. 37–58. Fourier convention and continuous STFT, orthogonality (Theorem 3.2.1), and inversion.
- Luís Daniel Abreu, Karlheinz Gröchenig, and José Luis Romero, [*Harmonic analysis in phase space and finite Weyl–Heisenberg ensembles*, §§2.1 and 2.3](https://arxiv.org/pdf/1704.03042v3). Coefficients, shift composition, orthogonality, covariance, and the formal adjoint.
