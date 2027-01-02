# Roadmap: Euclidean time-frequency analysis

**Summary.** The short-time Fourier transform measures how a signal overlaps a translated
and modulated window. For square-integrable signals and windows, these measurements preserve
inner products up to the window pairing. The same data describe operators in two ways.
A square-integrable phase-space symbol determines a unique Hilbert–Schmidt operator by
Weyl quantization. A bounded or integrable mask on the measurements gives a localization
operator. For the indicator of a measurable region of finite volume, using the same unit
window for analysis and synthesis gives a positive contraction whose trace is the volume. Its trace defect bounds how many eigenvalues lie away from
both zero and one.

Integrability of the transform against a Gaussian defines Feichtinger’s algebra. Changing
to any nonzero window in the algebra gives an equivalent norm. On phase space this supplies
a class of Weyl symbols for which the operator is trace class and the trace is the symbol integral.

For a nonzero window the image is a reproducing kernel space. The magnitudes determine
every signal up to global phase if the window ambiguity function is nonzero on a dense
set. For a Gaussian, Hermite functions diagonalize localization on disks. In the other
direction, a single Hermite eigenfunction forces a bounded nonempty regular open planar
region with connected exterior to be a centered disk. For arbitrary unit windows the
spectral counts on dilates of a measurable finite-volume region recover its volume.
Finite perimeter and a finite first moment of the window spectrogram give boundary-order
error estimates.

How much of the continuous transform can we recover from samples? A lattice
of shifts of a single window allows stable reconstruction only if its fundamental
cell has volume at most one. On the integer lattice in positive dimension,
a box indicator generates an orthonormal basis. A Gaussian cannot give a
frame on that same lattice.
Mixed norms of the transform measure time and frequency decay separately and
allow the same sampling question for distributions.

SpecialFunctionsAffineHeisenbergGroups supplies Hermite matrix elements and Fock coordinates.
GeometricMeasureTheory supplies the finite-perimeter framework.
MetaplecticAutomorphicForms supplies the polarized Schrödinger representation for the shifts.
SchattenClassesAndSchurMultipliers supplies the Hilbert–Schmidt kernel correspondence.
HeisenbergImprimitivity supplies the lattice geometry and Schwartz fundamental identity.

Layer 1 develops the continuous transform and reconstruction. Layer 2 relates ambiguity and
Wigner distributions by symplectic Fourier transform. Layer 3 identifies Weyl symbols with
operators. Layer 4 develops localization directly from Layer 1, with one section connecting
it to Weyl quantization. Layer 5 develops Feichtinger’s algebra and applies it to Layer 3.
Layer 6 characterizes the image and recovers phase. Layer 7 identifies the Gaussian and
Hermite models used for the spectra in Layer 8. Layer 9 starts directly from Layer 4
for eigenvalue counts and recovery of regions by accumulated spectrograms.
Layer 10 extends analysis to distributions and builds modulation spaces.
Layer 11 develops frame operators. Layer 12 characterizes dual windows,
proves density bounds and recovers modulation spaces from lattice coefficients.
Layer 13 uses Fourier series to analyze critical sampling and proves the
Balian–Low obstruction on the line.

## Conventions

Let `E` be a real inner-product space of finite dimension `d` with Euclidean volume.
Write `Z = E × E` with product volume, `H = L²(E, ℂ)` and `K = L²(Z, ℂ)`. Use
`WithLp 2 (E × E)` for the Euclidean structure on phase space and transport along
`WithLp.volume_preserving_toLp`. Write `𝒮` for Schwartz functions, `C₀` for continuous
functions vanishing at infinity and `S¹, S²` for trace-class and Hilbert–Schmidt operators.
All operator spaces act on `H` unless indicated.

Complex inner products are conjugate-linear in the first argument. Write `e(s) = exp(2πis)`,
`t·ω = ⟨t, ω⟩_ℝ`, `π(x, ω) = M_ω T_x`, `T_x f(t) = f(t − x)` and
`M_ω f(t) = e(t·ω) f(t)`. Fourier transforms use `e(−t·ω)`. Convolution uses
`(a ∗ b)(z) = ∫ a(w) b(z − w) dw`. Pointwise formulas for L² classes specify representatives.
A constant `C_d` depends only on the dimension and may vary between estimates.

## Layer 1: The Euclidean L² STFT

[Tau Ceti’s Euclidean STFT](https://github.com/TauCetiProject/TauCeti/tree/main/TauCeti/Analysis/Fourier/STFT)
implements this layer in `TauCeti.TimeFrequencyAnalysis`. The implementation references
below use that namespace. [Suggested.lean](Suggested.lean) uses the pinned
shifts, STFT, phase-space transforms and Gaussian.

### 1.1 Euclidean time-frequency shifts

Define `shift` as a complex-linear isometry on `H` by evaluating the polarized Schrödinger
representation at additive extension coordinates `(0, −x, ω)`, using the real inner-product pairing
and positive Fourier character. Prove `π(x, ω) f(t) = e(t·ω) f(t − x)` almost
everywhere, `π(0) f = f`, strong continuity for each fixed signal, and the product
rule (Abreu–Gröchenig–Romero, (2.2)).

    π(x, ω) π(y, η) = e(−x·η) π(x + y, ω + η).

Implementation. `TauCeti.TimeFrequencyAnalysis.coeFn_shift`,
`TauCeti.TimeFrequencyAnalysis.shift_zero_apply`,
`TauCeti.TimeFrequencyAnalysis.continuous_shift` and
`TauCeti.TimeFrequencyAnalysis.shift_shift`.

*Needs:* Mathlib `Real.fourierChar` and `innerₗ`; Tau Ceti `TauCeti.trivialMulDistribMulAction`, `LinearMap.polarizedSchroedingerLp`, `LinearMap.coeFn_polarizedSchroedingerLp`, `LinearMap.norm_polarizedSchroedingerLp_apply`, and `LinearMap.continuous_polarizedSchroedingerLp_apply`.

Checks. The adapter inherits norm preservation by `(shift z).norm_map`. On ℝ,
`π(1, 0) π(0, ¼) = −i π(1, ¼)`. Reversing the order gives `π(1, ¼)`.

### 1.2 Continuous coefficient, Fourier slice, and covariance

Define `stft` by `V_g f(z) = ⟨π(z)g, f⟩_H`. For fixed signals and windows, prove continuity in the
phase point and the bound `|V_g f(z)| ≤ ‖g‖₂ ‖f‖₂`. For every fixed position `x`, prove that
the function `t ↦ f(t) conj(g(t − x))` is
integrable and its negative-sign Fourier integral at every frequency `ω` equals `V_g f(x, ω)`. Prove
covariance (`stft_shift`, Abreu–Gröchenig–Romero, (2.1) and the display following (2.4)).

    V_g(π(a, b)f)(x, ω) = e(−a·(ω − b)) V_g f(x − a, ω − b).

Implementation. `TauCeti.TimeFrequencyAnalysis.integrable_mul_conj_comp_sub` and
`TauCeti.TimeFrequencyAnalysis.stft_eq_fourier` give the Fourier slice.

*Needs:* §1.1; Mathlib `MeasureTheory.L2.inner_def`, `MeasureTheory.L2.integrable_inner`, and `Real.fourier_eq`.

Checks. At zero, `V_g f(0) = ⟨g, f⟩_H`. Replacing the window by `ig` multiplies the coefficient by
`−i`. On ℝ take the indicator signal of `[0, 1]` and indicator window of `[−1, 0]`. Their
coefficient at `(1, ¼)` is `2(1 − i)/π`.

### 1.3 The L² analysis map and mixed-window Moyal

Prove square integrability of the pointwise coefficient for phase-space volume (`memLp_stft`). For
each window construct a bounded complex-linear map `analysis g`, written `A_g : H → K`, whose value
on each signal agrees almost everywhere with its coefficient. Prove mixed-window
Moyal (`integral_inner_stft`).

    ∫ conj(V_h k(z)) V_g f(z) dz = ⟨k, f⟩_H ⟨g, h⟩_H.

The left side is `⟨A_h k, A_g f⟩_K`. In particular `‖A_g f‖₂ = ‖g‖₂ ‖f‖₂`,
normalized windows give linear isometries, and the zero window gives the zero map. See Gröchenig,
Theorem 3.2.1, and Abreu–Gröchenig–Romero, (2.3)–(2.4). In translating (2.3), the window pairing
must be conjugated relative to the signal order because the coefficient is conjugate-linear in its
window.

Continuity gives measurability of the coefficient. Choose measurable
representatives of the signal and window. Applying Tonelli and translation invariance to the squared
modulus of their windowed product gives square integrability of that product for **almost every**
shift. On those shifts apply the L¹ ∩ L² Plancherel bridge, then bundle the coefficient with
`MemLp.toLp`. Mixed-window Moyal follows by cross-Plancherel and Fubini.

Implementation. `TauCeti.TimeFrequencyAnalysis.analysis`,
`TauCeti.TimeFrequencyAnalysis.coeFn_analysis` and
`TauCeti.TimeFrequencyAnalysis.inner_analysis`.

*Needs:* §1.2; Mathlib `MeasureTheory.MemLp.toLp`, `MeasureTheory.MemLp.coeFn_toLp`, `MeasureTheory.L2.inner_def`, and product integration; Tau Ceti `MeasureTheory.Integrable.memLp_fourier_two`, `MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and `MeasureTheory.Integrable.integral_inner_fourier_fourier`.

Checks. With `h = ig`, the right side acquires a factor of `+i` relative to `h = g`. On ℝ take
`f(t) = g(t) = t^(−1/3)` on `(0, 1)` and zero elsewhere. At shift zero the windowed product is integrable
but its squared modulus has divergent integral.

### 1.4 Weak synthesis and reconstruction

Use the Hilbert adjoint of `analysis g` throughout. For every `F ∈ K` and `k ∈ H`, prove

    ⟨k, A_g* F⟩_H = ∫ conj(V_g k(z)) F(z) dz.

This gives a weak formulation of the formal adjoint in Abreu–Gröchenig–Romero, §2.3. The scalar
integrand is integrable by Cauchy–Schwarz (`MeasureTheory.L2.integrable_inner`). Deduce
`A_h* A_g f = ⟨g, h⟩_H f`. Division by a nonzero window pairing reconstructs the signal. With the same nonzero window, the
reconstruction factor is `‖g‖₂⁻²`.

Implementation. `TauCeti.TimeFrequencyAnalysis.inner_adjoint_analysis`,
`TauCeti.TimeFrequencyAnalysis.adjoint_analysis_analysis` and
`TauCeti.TimeFrequencyAnalysis.inv_inner_smul_adjoint_analysis_analysis`.

*Needs:* §1.3; Mathlib `ContinuousLinearMap.adjoint`, `ContinuousLinearMap.adjoint_inner_right`, and `MeasureTheory.L2.inner_def`.

Checks. A normalized window gives `A_g* A_g = I`. Taking `h = ig` gives `A_h* A_g f = i ‖g‖₂² f`.
Orthogonal windows give zero composition.

## Layer 2: Ambiguity, Wigner and symplectic Fourier transforms

### 2.1 Centered shifts and cross-ambiguity

Specialize `LinearMap.schroedingerLp` to the Heisenberg extension with the alternating cocycle at additive
coordinates `(0, −x, ω)` with the pairing and character of §1.1. Identify its action
on `H` with `D(z) = e(−x·ω/2) π(z)` for `z = (x, ω)`. Use the representation law
and norm preservation to obtain unitarity, `D(z)* = D(−z)`
and `D(z) D(y, η) = e((ω·y − x·η)/2) D(x + y, ω + η)`. For `f,g ∈ H` define the
cross-ambiguity function `A(f,g)(z) = ⟨D(z)g, f⟩` (`ambiguity`). Distinguish this function from
the analysis operator `A_g`. Establish the two formulas

    A(f,g)(x, ω) = e(x·ω/2) V_g f(x, ω)
                 = ∫ f(t + x/2) conj(g(t − x/2)) e(−t·ω) dt.

Use §1.2 and translation by `x/2` for slice integrability, and the phase factor for
continuity and sesquilinearity (linear in `f`). Prove `A(g,f)(z) = conj(A(f,g)(−z))`.
Since the same phase cancels in the pairing, §1.3 gives membership in `K` (`memLp_ambiguity`) and
`⟨A(k,h), A(f,g)⟩ = ⟨k,f⟩ ⟨g,h⟩`. See Faulhuber, Definition 3.2, p. 25.

Implementation. `TauCeti.TimeFrequencyAnalysis.ambiguity_eq_stft` and
`TauCeti.TimeFrequencyAnalysis.ambiguity_eq_fourier` give the two formulas.

*Needs:* §§1.1–1.3; Mathlib translation invariance of volume; Tau Ceti `LinearMap.schroedingerLp`, `LinearMap.coeFn_schroedingerLp` and `LinearMap.schroedingerLp_eq_polarizedSchroedingerLp`.

Checks. `A(f,f)(0) = ‖f‖₂²`. The indicator example in §1.2 gives `A(f,g)(1, ¼) = 2√2/π`.

### 2.2 Cross-Wigner distribution and Schwartz regularity

Use `TauCeti.negLpₗᵢ ℂ` for the reflection on `H`, written `Pg(t) = g(−t)`. For `f,g ∈ H` define
the cross-Wigner distribution `wigner` and prove the change of variables in Faulhuber, Definition
3.5 and Lemma 3.6, p. 31.

    W(f,g)(q,p) = ∫ f(q + t/2) conj(g(q − t/2)) e(−t·p) dt
                = 2^d e(2q·p) V_(Pg) f(2q,2p).

For each `q` prove absolute integrability and independence of representatives. Prove
continuity, sesquilinearity, the bound `2^d ‖f‖₂ ‖g‖₂`, membership in `K` (`memLp_wigner`),
`W(g,f) = conj(W(f,g))` and simultaneous covariance

    W(π(z)f, π(z)g)(w) = W(f,g)(w − z).

Write `wignerL2` for the resulting class in `K`.
For Schwartz inputs prove that the STFT, ambiguity function and Wigner distribution
are Schwartz on phase space. Start with `SchwartzMap.prodSMul` applied to `f` and
`conj g`. Pull back along `(x,t) ↦ (t,t−x)`, `(x,t) ↦ (t+x/2,t−x/2)` and
`(q,t) ↦ (q+t/2,q−t/2)`, respectively. Apply `SchwartzMap.partialFourierSndCLE`
and identify the results pointwise with the three coefficients.

Implementation. `TauCeti.TimeFrequencyAnalysis.wigner_eq_fourier` and
`TauCeti.TimeFrequencyAnalysis.wigner_eq_stft` give the two formulas.

*Needs:* §§1.1–1.3, §2.1; Mathlib `Measure.measurePreserving_neg`, `SchwartzMap.compCLMOfContinuousLinearEquiv` and linear change of variables; Tau Ceti `TauCeti.negLpₗᵢ`, `Lp.compMeasurePreservingₗᵢEquiv`, `SchwartzMap.prodSMul` and `SchwartzMap.partialFourierSndCLE`.

Checks. For even `g`, `W(g,g)(0,0) = 2^d ‖g‖₂²`. For odd `g` the sign reverses.

### 2.3 Symplectic Fourier duality and Wigner orthogonality

Set `σ((x,ω),(y,η)) = ω·y − x·η` (`sigma`). On `L¹(Z)` define

    Fσ a(z) = ∫ a(w) e(−σ(z,w)) dw = â(ω,−x).

Use `phaseEuclidean` to transport `K` to the Hilbert product. Define
`symplecticFourier` by composing `Lp.fourierTransformₗᵢ` with pullback by the volume-preserving
quarter turn `J(x,ω) = (ω,−x)`. Apply `ContinuousLinearEquiv.fourier_comp` on Schwartz inputs.
Deduce involutivity from `J² = −I` and Fourier inversion, then extend by density.
Identify the L¹ and L² formulas almost everywhere on their common domain
(`coeFn_symplecticFourier`). Restrict
to a Schwartz automorphism and specialize the Fourier translation rule to get the
multiplier `e(−σ(z,u))` for translation by `u`.

Faulhuber, Definition 7.11 and Proposition 7.12, pp. 78–79, writes the
form with the opposite sign and the arguments reversed in the integral.

Prove `Fσ W(f,g) = A(f,g)` and its inverse pointwise for Schwartz inputs by partial
Fourier inversion. Extend by density to identities in `K` for arbitrary `f,g ∈ H`,
using the dilation formula of §2.2 for L² continuity (`symplecticFourier_wignerL2`).
Deduce mixed orthogonality (`inner_wignerL2`).

    ⟨W(k,h), W(f,g)⟩_K = ⟨k,f⟩_H ⟨g,h⟩_H.

Implementation. `TauCeti.TimeFrequencyAnalysis.symplecticFourier_wignerL2` and
`TauCeti.TimeFrequencyAnalysis.inner_wignerL2`.

*Needs:* §§2.1–2.2; Mathlib `Lp.fourierTransformₗᵢ`, Fourier inversion and `SchwartzMap.denseRange_toLpCLM`; Tau Ceti `Lp.compMeasurePreservingₗᵢEquiv`, `Integrable.coeFn_fourier_toLp`, `TauCeti.fourier_comp_sub_const`, `ContinuousLinearEquiv.fourier_comp` and `SchwartzMap.fourier_eq_partialFourierFst_partialFourierSnd`.

Checks. On the line, translating a Schwartz function by `(1,0)` multiplies its
transform at `(0,¼)` by `−i`. Involutivity alone would allow either sign.

## Layer 3: Weyl quantization

### 3.1 The weak Weyl correspondence

For `a ∈ K` bundle `B(f,k) = ⟨a,W(k,f)⟩_K` as a bounded sesquilinear form
using §2.3. Mathlib’s `InnerProductSpace.continuousLinearMapOfBilin` represents it
as `⟨Op(a) f,k⟩`. Conjugating gives the defining equality for all `k,f ∈ H`.

    ⟨k, Op(a) f⟩_H = ⟨W(k,f), a⟩_K = ∫ a(z) W(f,k)(z) dz.

The predicate `IsWeyl` on `a,T` asserts the first equality with `T` in place of `Op(a)`. Establish
existence and uniqueness (`exists_weyl`). Prove absolute integrability, complex linearity in `a`, `‖Op(a)‖ ≤ ‖a‖₂` and
`Op(a)* = Op(conj a)`. For Schwartz symbols identify its action on Schwartz signals
almost everywhere with `f ↦ ∫ K_a(s,t) f(t) dt`, where

    K_a(s,t) = ∫ a((s+t)/2, p) e((s−t)·p) dp.

Obtain this Schwartz kernel from the inverse of `SchwartzMap.partialFourierSndCLE`
followed by the midpoint substitution. Justify the exchanges of integrals and
prove `TauCeti.IsKernelOperatorL2` by density and boundedness. See
Luef–Skrettingland, §2.6.1, p. 7, with the inner-product arguments reversed.

*Needs:* §§2.2–2.3; Mathlib `InnerProductSpace.continuousLinearMapOfBilin_apply`, Fubini and Schwartz density; Tau Ceti `SchwartzMap.partialFourierSndCLE_symm_apply`, `TauCeti.IsKernelOperatorL2` and `TauCeti.isKernelOperatorL2_iff_eq_integralOperatorL2`.

### 3.2 Rank-one operators and translations

Write `R(u,v) f = ⟨v,f⟩ u` for Mathlib’s `InnerProductSpace.rankOne ℂ u v`.
Use mixed Wigner orthogonality to prove `Op(W(u,v)) = R(u,v)` for all `u,v ∈ H`.
For `a ∈ K` use the weak pairing and Wigner covariance to prove
`Op(T_z a) = π(z) Op(a) π(z)*` and deduce
`Op(T_z W(u,v)) = R(π(z)u, π(z)v)`. See Luef–Skrettingland, Lemma 3.2, p. 9,
for the translation rule with an L¹ symbol.

Implementation. `TauCeti.TimeFrequencyAnalysis.weyl_wignerL2`,
`TauCeti.TimeFrequencyAnalysis.weyl_translateLp` and
`TauCeti.TimeFrequencyAnalysis.weyl_translateLp_wignerL2`. The library translation
precomposes with addition, so `T_z` has parameter `−z`.

*Needs:* §1.1, §§2.2–2.3, §3.1; Mathlib `InnerProductSpace.rankOne_apply` and translation invariance of volume.

Checks. For unit `u`, `Op(W(u,iu)) u = −iu`. Interchanging the windows gives `+iu`.

### 3.3 Hilbert–Schmidt Plancherel theorem

Use `Lp.curryEquiv` to view `K` as `L²(E,H)`. Apply the inverse L² Fourier
isometry to each value via `LinearIsometryEquiv.compLpₗᵢ`, then uncurry (`Lp.partialFourierInvSnd`).
Identify this isometry with the inverse partial Fourier integral on Schwartz symbols
using the almost-everywhere slice formulas and `Integrable.coeFn_fourierInv_toLp`.

Prove that `(s,t) ↦ ((s+t)/2,s−t)` and its inverse `(q,r) ↦ (q+r/2,q−r/2)`
preserve product volume. Pullback along the first map after the partial inverse
transform gives an isometric equivalence onto the L² kernels. Check it gives `K_a`
of §3.1 for every Schwartz symbol.

Compose with `TauCeti.kernelUnitary` to get a unitary `K ≃ S²(H)`. Prove its underlying
operator is exactly `Op(a)` by §3.1, uniqueness of kernel operators and Schwartz density.
In particular every Hilbert–Schmidt operator has a unique L² symbol and
`‖Op(a)‖_S² = ‖a‖₂`. Compare Luef–Skrettingland,
§2.6.2, pp. 7–8, where the integrated representation uses the symplectic Fourier transform
of the Weyl symbol.

Implementation. In `TauCeti.TimeFrequencyAnalysis`,
`partialFourierInvSnd_phaseEuclidean_symm_toLp` identifies the partial inverse transform
on Schwartz symbols. The isometric equivalence onto the L² kernels is `weylKernel`, with
formula `coeFn_weylKernel`. By `coeFn_weylKernel_phaseEuclidean_symm_toLp` and
`weylKernelSchwartz_apply` it gives `K_a` on Schwartz symbols. The unitary onto `S²(H)` is
`weylUnitary`. Its operator and kernel are given by `toContinuousLinearMap_weylUnitary` and
`kernel_weylUnitary`, and `existsUnique_isWeyl` gives the unique symbol. The two volume
statements are `TauCeti.MeasureTheory.measurePreserving_midpointDifferenceEquiv` and
`TauCeti.MeasureTheory.measurePreserving_midpointDifferenceEquiv_symm`.

*Needs:* §3.1; Mathlib `Lp.fourierTransformₗᵢ`, change of variables and Schwartz density; Tau Ceti `Lp.partialFourierInvSnd`, `Lp.curryEquiv`, `LinearIsometryEquiv.compLpₗᵢ`, `Integrable.coeFn_fourierInv_toLp`, `Lp.compMeasurePreservingₗᵢEquiv` and `TauCeti.kernelUnitary`.

Checks. The kernel attached to `W(u,v)` is `u(s) conj(v(t))` almost everywhere.

## Layer 4: Localization and concentration

### 4.1 Mixed windows and bounded masks

For arbitrary `g,h ∈ H` use `g` for analysis and `h` for synthesis. For complex
`m ∈ L∞(Z)` take `M_m = Lp.multiplicationOperator m` on `K`. Its action is
multiplication almost everywhere, its adjoint multiplies by `conj m`, and
`‖M_m‖ = ‖m‖∞`. Define `L_m^{g,h} = A_h* M_m A_g` and prove for all `k,f ∈ H`

    ⟨k, L_m^{g,h} f⟩ = ∫ m(z) V_g f(z) conj(V_h k(z)) dz,
    ‖L_m^{g,h}‖ ≤ ‖m‖∞ ‖g‖₂ ‖h‖₂.

The predicate `IsLocalization` on `g,h,m,T` asserts the weak identity with operator `T`. Prove
integrability, linearity in `m,h`, conjugate-linearity in `g`, the adjoint
`L_(conj m)^{h,g}`, and positivity for `g = h` and real nonnegative masks almost
everywhere. See Luef–Skrettingland, §2.7, p. 8, and Abreu–Gröchenig–Romero, (2.14)–(2.15).

Implementation. In `TauCeti.TimeFrequencyAnalysis`, the compression is `localization`.
The identity and the bound are `isLocalization_localization` and `norm_localization_le`, with
integrability in `integrable_mul_stft_mul_conj_stft_of_memLp_top`. Linearity is given by
`localization_add_mask`, `localization_smul_mask`, `localization_add_right` and
`localization_smul_right`, and conjugate-linearity by `localization_add_left` and
`localization_smul_left`. The adjoint is `adjoint_localization` and positivity is
`IsLocalization.isPositive`.

*Needs:* §§1.3–1.4; Mathlib adjoints and Hölder inequality; Tau Ceti `Lp.multiplicationOperator_ae`, `Lp.adjoint_multiplicationOperator` and `Lp.norm_multiplicationOperator`.

Checks. The constant mask one gives `⟨g,h⟩ I`, including zero for orthogonal windows.

### 4.2 The Weyl symbol

For Schwartz masks on `Z` and Schwartz windows on `E`, prove `localization_weyl`.

    L_m^{g,h} = Op(m ∗ W(h,g)).

Take the Schwartz convolution and use `SchwartzMap.convolution_apply` to identify
it with ordinary convolution. Pair with test signals, justify Fubini
using `‖m‖₁` and Cauchy–Schwarz for the two Wigner factors, and apply the translated
rank-one formula. Obtain equality on all of `H`. Compare Abreu–Gröchenig–Romero, (2.18),
for the same window, and Luef–Skrettingland, Corollary 6.4.1, p. 21, in transformed coordinates.

*Needs:* §2.2, §§3.1–3.2, §4.1; Mathlib Fubini and `SchwartzMap.convolution_apply`.

Checks. With `h = ig` the symbol is `i (m ∗ W(g,g))`.

### 4.3 Integrable masks, the rank-one integral and trace

For `m ∈ L¹(Z, ℂ)` and `g,h ∈ H` construct a bounded linear map of the mask into
`S¹(H)` by the trace-norm Bochner integral.

    L_m^{g,h} = ∫ m(z) R(π(z)h, π(z)g) dz,
    ‖L_m^{g,h}‖_S¹ ≤ ‖m‖₁ ‖g‖₂ ‖h‖₂,
    tr L_m^{g,h} = ⟨g,h⟩ ∫ m(z) dz.

Use `R(u,v) = InnerProductSpace.rankOne ℂ u v` with `R(u,v) f = ⟨v,f⟩ u`.
Lift it to the trace-class carrier using `ContinuousLinearMap.nuclearENorm_rankOne`.
From `‖R(u,v)‖_S¹ = ‖u‖₂ ‖v‖₂` and strong continuity of shifts, prove trace-norm
continuity of the orbit. Deduce integrability and independence of the representative.
Pass the continuous trace and matrix entries through the integral. Prove the weak
formula of §4.1 using the pointwise bound on each STFT, and agreement in bounded
operators for a common representative in `L¹ ∩ L∞`. See Luef–Skrettingland,
Theorem 5.1 and Proposition 5.2, pp. 16–17, and Abreu–Gröchenig–Romero, (2.16).

Implementation. In `TauCeti.TimeFrequencyAnalysis`, the map of the mask is `localizationL1`.
Its integral formula for any representative is `localizationL1_eq_integral`. The orbit is
`localizationAtom`, with `toContinuousLinearMap_localizationAtom`, `norm_localizationAtom`,
`continuous_localizationAtom` and `integrable_smul_localizationAtom`. The bound and the trace
are `norm_localizationL1_le` and `trace_localizationL1`. The weak formula is
`isLocalization_localizationL1`, and `localizationL1_eq_localization` gives the agreement
with §4.1.

*Needs:* §§1.1–1.2, §4.1; Mathlib `InnerProductSpace.rankOne` and `ContinuousLinearMap.integral_comp_comm`; Tau Ceti trace-class carrier, `ContinuousLinearMap.nuclearENorm_rankOne`, `ContinuousLinearMap.trace_rankOne` and `TauCeti.traceClassTraceCLM`.

Checks. If `∫ m = 1` and `h = ig` the trace is `i ‖g‖₂²`. A zero window kills the operator.

### 4.4 The Berezin transform

For a unit vector `u ∈ H` and bounded `T` define `B_u T(z) = ⟨π(z)u, T π(z)u⟩`.
Prove continuity, linearity in `T`, the uniform bound `‖T‖` and positivity for positive
operators. For each mask class of §§4.1 and 4.3 prove the pointwise formula.

    B_u L_m^{g,h} = m ∗ κ,
    κ(v) = V_g u(−v) conj(V_h u(−v)).

Use the pointwise bound of §1.2 for `κ ∈ L∞` and §1.3 for `κ ∈ L¹` and
`∫ κ = ⟨g,h⟩`. Establish absolute convergence at every point for either mask
class. The reflection follows from covariance of both factors at the same phase point. See Luef–Skrettingland,
Theorem 5.1, p. 16, for the reflected rank-one operator.

Implementation. In `TauCeti.TimeFrequencyAnalysis`, `berezin` is the transform as a bounded
linear map in `T` into bounded continuous functions, with `berezin_apply`, `norm_berezin_le`
and `berezin_nonneg`. The kernel `κ` is `berezinKernel`, with `memLp_top_berezinKernel`,
`integrable_berezinKernel` and `integral_berezinKernel`. Absolute convergence is
`convolutionExistsAt_berezinKernel` and the pointwise formula is `berezin_localization`.

*Needs:* §§1.1–1.3, §4.1, §4.3; Mathlib convolution and Cauchy–Schwarz.

Checks. For `u = g = h`, the kernel is the even probability density `|V_g g|²`.
For `h = ig` it is `i |V_g u(−·)|²`.

### 4.5 Concentration on finite-volume regions

Let `Ω ⊆ Z` be measurable with finite volume and `‖g‖₂ = 1`. Use
`Lp.multiplicationOperator_linftyIndicator` to express `T = L_{1_Ω}^{g,g}` as
compression of `Lp.indicatorMultiplication` by the isometry `A_g`. Deduce
`0 ≤ T ≤ I` and use §4.3 for trace-class membership, compactness and
`tr T = |Ω|`. Identify the quadratic form for every `f ∈ H`.

    ⟨f,Tf⟩ = ∫_Ω |V_g f(z)|² dz.

Apply the compact self-adjoint spectral theorem to get a Hilbert basis of
eigenvectors including the kernel. Use the quadratic form to identify the
eigenvalues as real numbers `λ_j ∈ [0,1]`, with multiplicity. Specialize the
diagonal trace formula to obtain `Σ_j λ_j = |Ω|`.
For a unit eigenvector, its eigenvalue is exactly the fraction of STFT energy in `Ω`.
Compare Abreu–Gröchenig–Romero, §2.5 and (3.1)–(3.2), pp. 16–18.
The spectral argument uses only measurability and finite volume, so no perimeter or
interior assumption from their ensemble construction enters.

Implementation. In `TauCeti.TimeFrequencyAnalysis`, the operator is `concentration`. Its
compression and weak formulas are `concentration_eq_compression` and
`isLocalization_concentration`. The order bounds are `concentration_nonneg` and
`concentration_le_one`. Use `concentration_mem_traceClass`, `isCompactOperator_concentration`
and `trace_concentration_of_norm_eq_one` for the trace class, compactness and trace, and
`inner_concentration` for the quadratic form. The eigenbasis is
`exists_hilbertBasis_concentration_apply_eq_smul`, with eigenvalues in
`concentration_eigenvalue_mem_Icc`, `hasSum_concentration_eigenvalues` and
`eq_setIntegral_of_concentration_eq_smul`.

*Needs:* §1.3, §4.1, §4.3; Mathlib indicator integrals; Tau Ceti `Lp.multiplicationOperator_linftyIndicator`, `ContinuousLinearMap.isCompactOperator_of_nuclearENorm_ne_top`, `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector` and `ContinuousLinearMap.hasSum_inner_apply_trace`.

Checks. A null region gives the zero operator. Every eigenvalue is at most `min(1, |Ω|)`.

### 4.6 Trace defect and the transition eigenvalues

Use the operator and eigenbasis of §4.5 for both the trace
identity and the count. Under the hypotheses of §4.5 use the ideal inequality to make left composition by
`T` a bounded map on the trace class. Apply it to §4.3 and use
`InnerProductSpace.comp_rankOne` and `ContinuousLinearMap.trace_rankOne` to prove
`tr(T²) = ∫_Ω B_g T(z) dz`. Deduce the identity

    D = Re tr(T − T²) = Σ_j λ_j (1 − λ_j)
      = ∫_{z ∈ Ω} ∫_{w ∈ Z ∖ Ω} |V_g g(w − z)|² dw dz.

For real `0 < δ ≤ 1/2` prove that the following count with multiplicity is finite and satisfies

    #{j | δ ≤ λ_j ≤ 1 − δ} ≤ D / (δ (1 − δ)).

Derive the integral by subtracting the inner integral over `Ω` from the full mass one
in §4.4. Each counted index contributes at least `δ (1 − δ)` to the nonnegative
summable family. Its terms tend to zero along the cofinite filter, so only finitely
many indices qualify. Compare Abreu–Gröchenig–Romero, *On accumulated
spectrograms*, Lemma 2.1, (21)–(22), p. 9, for the two traces on compact sets.
Here the L¹ construction applies to the whole finite-volume class.

Implementation. `TauCeti.TimeFrequencyAnalysis.trace_concentration_sq` gives `tr(T²)`.
`TauCeti.TimeFrequencyAnalysis.concentration_defect` gives the formulas for `D` and the count
on any eigenbasis.

*Needs:* §§4.3–4.5; Mathlib `InnerProductSpace.comp_rankOne`, `Summable.tendsto_cofinite_zero` and integration on complements; Tau Ceti `TauCeti.OperatorIdealFamily.gauge_comp_left_le` and the diagonal trace formula.

Checks. At `δ = 1/2` the bound reads `multiplicity(1/2) ≤ 4D`. A projection has zero defect.

## Layer 5: Feichtinger’s algebra

### 5.1 The Gaussian norm and completeness

Scale `SchwartzMap.gaussian` at parameter `π` by `2^(d/4)` to obtain `unitGaussian`, the window
`γ(t) = 2^(d/4) exp(−π‖t‖²)` in `𝒮(E, ℂ)`. The squared L² norm before scaling
is `2^(−d/2)` by `TauCeti.norm_toLp_gaussian_sq`. Deduce `‖γ‖₂ = 1`. Use
`SchwartzMap.fourier_gaussian_pi` and `SchwartzMap.toLp_fourier_eq` to get
`γ̂ = γ` in `H`.

Define Feichtinger’s algebra as a space of L² classes
with its own norm and continuous injective linear map into `H`.

    S₀(E) = {f ∈ H | V_γ f ∈ L¹(Z)},      ‖f‖₀ = ∫ |V_γ f(z)| dz.

Prove the norm axioms, `‖f‖₂ ≤ ‖f‖₀`, completeness and the inclusion of every Schwartz
function. For the estimate use `‖V_γ f‖₂² ≤ ‖V_γ f‖∞ ‖V_γ f‖₁`. The norm identifies `S₀` isometrically
with its coefficient range in L¹. To prove this range closed, take
the limit in `H` and identify the L¹ coefficient limit by pointwise convergence and
an almost-everywhere convergent subsequence. Use the L² formulation in
Abreu–Gröchenig–Romero, (5.1), p. 22. Compare Faulhuber, Theorem 8.17 and Definition
8.18, pp. 112–114, at `p = q = 1`.

Implementation. `TauCeti.TimeFrequencyAnalysis.FeichtingerAlgebra.range_toL1` and
`TauCeti.TimeFrequencyAnalysis.FeichtingerAlgebra.isClosed_range_toL1` give the closed range.

*Needs:* §§1.2–1.3, §2.2; Mathlib `SchwartzMap.toLp_fourier_eq` and L¹ convergence; Tau Ceti `SchwartzMap.gaussian`, `TauCeti.norm_toLp_gaussian_sq` and `SchwartzMap.fourier_gaussian_pi`.

Checks. Completing the square gives `|V_γ γ(x,ω)| = exp(−π(‖x‖² + ‖ω‖²)/2)`,
so `‖γ‖₀ = 2^d`.

### 5.2 Change of window and intrinsic membership

For `f,g,h,u ∈ H` with `⟨g,u⟩ ≠ 0`, test `A_u* A_g f` against `π(z)h`.
Use covariance to prove the pointwise inequality

    |⟨g,u⟩| |V_h f(z)| ≤ (|V_g f| ∗ |V_h u|)(z).

Justify the convolution at every point by L² Cauchy–Schwarz. Use the symmetry in
§2.1 to get `|V_g f(z)| = |V_f g(−z)|`. Integrate the inequality by Tonelli.
For `g ∈ S₀(E)` prove the joint estimate
`‖V_g f‖₁ ≤ ‖g‖₀ ‖f‖₀` for `f ∈ S₀(E)`. For every nonzero such `g` prove that
`V_g f ∈ L¹` characterizes membership of `f ∈ H` and that

    ‖g‖₂² ‖f‖₀ ≤ ‖g‖₀ ‖V_g f‖₁    for f ∈ S₀(E).

The two bounds for nonzero `g` form `window_bounds`.
For arbitrary nonzero `f,g ∈ H`, prove that `V_g f ∈ L¹` iff both inputs are in `S₀`.
Choose `u = π(w)γ` pairing nontrivially with `g` by Moyal and use `h = γ` above.
Exchange the inputs to obtain membership of the window. Deduce for every `f ∈ H`
that `f ∈ S₀` iff `V_f f ∈ L¹`. See Faulhuber, (8.4), p. 111, Lemma 8.19 and Definition 8.20,
p. 114, with both inputs nonzero in Lemma 8.19, and Jakobsen, Propositions 4.5 and 4.10, pp. 17 and 19.

*Needs:* §§1.2–1.4, §2.1, §5.1; Mathlib `Integrable.integrable_convolution`, Cauchy–Schwarz and Tonelli.

Checks. `V_0 f = 0` is integrable for every `f ∈ H`. It puts no restriction on `f`.

### 5.3 Isometries, synthesis and minimality

Prove that time-frequency shifts act isometrically and strongly continuously in the
`S₀` norm. Apply §1.2, `Measure.continuous_translateLp` at exponent one and
dominated convergence for the phase. The library translates by precomposition with
addition, so `T_x` uses parameter `−x`. Prove conjugation, parity and Fourier
invariance with equality of norms. Combine the L² translation and modulation rules
with Plancherel and the fixed Gaussian to obtain `|V_γ f̂(x,ω)| = |V_γ f(−ω,x)|`.

For `g ∈ S₀` construct bounded synthesis `L¹(Z) → S₀(E)` by integrating
`F(z) π(z)g` in the `S₀` norm, with operator norm at most `‖g‖₀`. Identify its
image in `H` with `A_g* F` on `L¹ ∩ K` by testing against all signals. For
`g ≠ 0` deduce reconstruction in `S₀` and density of the linear span of its shifts.

    f = ‖g‖₂⁻² ∫ V_g f(z) π(z)g dz,     f ∈ S₀(E).

For `g = γ` apply `LinearMap.schroedingerSchwartz_apply` at the coordinates
of §2.1 and remove the centering phase. The dense span thus consists of
Schwartz functions. Prove the following minimality result.
Let a complex Banach space `B` embed continuously and injectively into `H`. If
`0 ≠ g ∈ S₀ ∩ B` and its shift orbit is continuous and bounded in `B`, then
`S₀` embeds continuously into `B` by the same integral. This is a Hilbert-space
version of Faulhuber, Theorem 8.22, p. 115, with explicit orbit hypotheses.

*Needs:* §§1.1–1.4, §§2.1–2.2, §§5.1–5.2; Mathlib Plancherel, dominated convergence and Bochner integration; Tau Ceti `Measure.continuous_translateLp`, `Lp.coeFn_fourier_translateLp`, `Lp.fourier_eq_translateLp_of_ae_eq_fourierChar_smul` and `LinearMap.schroedingerSchwartz_apply`.

### 5.4 Continuous representatives and the two products

Use `SchwartzMap.toZeroAtInftyCLM` and `SchwartzMap.toLpCLM` at exponent one
on the shifted Gaussian windows. Prove the orbit is continuous in both norms,
using uniform decay off compact sets for `C₀` and translation continuity and
dominated convergence for `L¹`. For `f ∈ S₀` integrate these orbits against
`V_γ f`. Identify both integrals with the original L² class by testing against
compactly supported continuous functions.
Obtain the unique continuous representative `f₀` and bounds

    f₀(t) = ∫ V_γ f(z) (π(z)γ)(t) dz,
    ‖f₀‖∞ ≤ ‖γ‖∞ ‖f‖₀,       ‖f₀‖₁ ≤ ‖γ‖₁ ‖f‖₀.

Use this representative for evaluation. Construct convolution by `a ∈ L¹(E)` on
`S₀` by integrating translations, prove agreement with ordinary convolution, and
show `‖a ∗ f‖₀ ≤ ‖a‖₁ ‖f‖₀`. Apply `Real.fourier_mul_convolution_eq` to the L¹
representatives and transport the identity to `S₀` by §§5.1 and 5.3. Deduce
commutative associative continuous products on `S₀` with

    max(‖f ∗ h‖₀, ‖f h‖₀) ≤ ‖γ‖₁ ‖f‖₀ ‖h‖₀.

Give the submultiplicative norm `‖γ‖₁ ‖·‖₀` for both Banach algebras. See Jakobsen,
Corollary 4.14 and Lemma 4.17, pp. 21–22.

*Needs:* §§5.1–5.3; Mathlib `SchwartzMap.toZeroAtInftyCLM`, `SchwartzMap.toLpCLM`, Bochner integration and `Real.fourier_mul_convolution_eq`; Tau Ceti `Integrable.coeFn_fourier_toLp` and `Measure.continuous_translateLp`.

Checks. In positive dimension the constant one is absent since every member is integrable.

### 5.5 Wiener amalgam and sampling

Fix orthonormal coordinates and put `Q = [0,1]^d`. For continuous `u` set
`N(u) = Σ_{k ∈ ℤ^d} sup_{t ∈ Q+k} |u(t)|`, allowing infinity. For the representatives
from §5.4 prove

    N(f₀) + N((f̂)₀) ≤ C_d ‖f‖₀.

To bound `N(T_x γ)` uniformly, reduce `x` modulo the coordinate lattice to `Q`. Apply
`ZLattice.exists_summable_forall_norm_poisson_left_le` to `γ` on a ball containing
`Q − Q`. Its summable majorant bounds every cube supremum after reindexing, uniformly
in `x`. Use §5.4 to integrate this bound against `|V_γ f|` and apply Fourier
invariance. Deduce bounded sampling into `ℓ¹(ℤ^d)` on every translate of the integer grid, uniformly
in the translate. See Faulhuber, Definition 8.23 and Proposition 8.25, pp. 116–117.

*Needs:* §§5.3–5.4; Mathlib orthonormal bases and Tonelli; Tau Ceti `ZLattice.exists_summable_forall_norm_poisson_left_le`.

### 5.6 Trace-class Weyl operators

Apply §§5.1–5.4 on the Euclidean phase space. For `a ∈ S₀(Z)` prove

    Op(a) ∈ S¹(H),     ‖Op(a)‖_S¹ ≤ C_d ‖a‖₀,     tr Op(a) = ∫ a(z) dz.

For the estimate see Abreu–Gröchenig–Romero, Proposition 5.1, p. 23. Prove also
the trace formula by the following rank-one computation. Use `Φ = W(γ,γ)` as a
Schwartz synthesis window on `Z` and prove `‖Φ‖₂ = 1`. Denote shifts on `Z` by
`π_Z`. For `x,y,b,c ∈ E` put `m = (x+y)/2` and `n = (b+c)/2`. Prove

    W(π(x,b)γ, π(y,c)γ) = e((x−y)·n) π_Z((m,n),(b−c,y−x)) Φ.

Invert this coordinate change and apply §3.2. Every shifted atom quantizes to a
phased rank-one operator of trace norm one. For trace-norm continuity use the
rank-one norm formula on differences in each window separately. Identify the atom
trace with its integral by `ContinuousLinearMap.trace_rankOne` and Fourier inversion
in the momentum variable.

By §5.2, `a ∈ S₀(Z)` iff `V_Φ a ∈ L¹` for `a ∈ K`. Under this integrability
hypothesis integrate the operators against `V_Φ a` in trace norm. Compare the
result in bounded operators with §3.1 applied to §5.3, giving
`‖Op(a)‖_S¹ ≤ ‖V_Φ a‖₁` (`weyl_trace`). Apply §5.2 with `C_d = ‖Φ‖₀`. Pass the
trace and the symbol integral through synthesis, using the L¹ embedding of §5.4.

*Needs:* §§2.2–2.3, §§3.1–3.2, §§5.1–5.4; Mathlib Fourier inversion and `ContinuousLinearMap.integral_comp_comm`; Tau Ceti trace-class carrier, `ContinuousLinearMap.nuclearENorm_rankOne`, `ContinuousLinearMap.trace_rankOne` and `TauCeti.traceClassTraceCLM`.

Checks. `Op(Φ)` is the orthogonal projection onto the unit Gaussian. Its trace and
`∫ Φ` are both one.

## Layer 6: The STFT image and phase retrieval

### 6.1 The projection and its reproducing kernel

For nonzero `g ∈ H` write `c = ‖g‖²`. Use the closed range of `A_g` in `K` with the
inherited norm. Show that `A_g / √c` is a unitary onto that range. Each class there
has a unique continuous representative of the form `V_g f`. Give this range the
Mathlib `RKHS` structure on `Z` with values in `ℂ` using those representatives.
Construct the evaluation maps and prove

    P_g = A_g A_g* / c,
    K_g(z,w) = ⟪π(z)g, π(w)g⟫ / c,
    (P_g F)(z) = ∫ K_g(z,w) F(w) dw.

Here `P_g` is the orthogonal projection. The last formula defines its continuous
representative at every `z` for every `F ∈ K`, independently of the chosen input
representative. Prove absolute convergence by Cauchy–Schwarz, and characterize
range membership by this equality almost everywhere with `F` on the left.
For a continuous L² input it holds everywhere exactly on the range.

Identify `RKHS.kernel` with multiplication by `K_g(z,w)`. Show that the kernel is
jointly continuous, Hermitian and positive semidefinite, its columns have dense span,
`F(w) = ⟪K_g(·,w), F⟫` on the range, and
`∫ K_g(z,u) K_g(u,w) du = K_g(z,w)`. In particular, for `z=(x,ω)`, `w=(y,η)`, derive
`K_g(z,w) = e(−y·(ω−η)) V_g g(z−w)/c` from §1.2. Compare Abreu–Gröchenig–Romero, *On accumulated
spectrograms*, (10) and (12), p. 8, for projection and reproduction with a unit
window. The phase printed in (11) would fail the diagonal check `K_g(z,z) = 1`.

*Needs:* §§1.1–1.4; Mathlib `RKHS.eval`, `RKHS.kerFun`, `RKHS.kernel`, closed subspace projections and equality of continuous functions from almost-everywhere equality.

Checks. `K_g(z,z) = 1`. A nonzero scalar multiple of the window gives the same
kernel. For `g = 0` the range and projection are zero.

### 6.2 Mixed spectrograms

For `f,h,g,k ∈ H` prove the product below is in L¹ and L² and establish the
pointwise integral identity `symplecticFourier_mul_stft_conj_stft` for every `z`.

    Fσ(V_g f · conj(V_k h))(z) = A(f,h)(z) conj(A(g,k)(z)).

Use Cauchy–Schwarz and boundedness of the coefficients. The simultaneous shift
of signal and window multiplies `V_k h(w)` by `e(σ(z,w))`. Apply mixed Moyal
with that shifted pair in the conjugated factor. The two centering phases cancel.
Identify the result in `K` as well. Specialize to the spectrogram `|V_g f|²`.
Compare Bartusel, Theorem 2.2.3, pp. 7–8, at ordinary Fourier argument `(ω,−x)`.
The mixed version follows by the same computation.

*Needs:* §§1.1–1.3, §2.1, §2.3.

Checks. At zero the right side is `⟪h,f⟫ ⟪g,k⟫`. Replacing `k` by `ik` multiplies
both sides by `i`.

### 6.3 What the magnitude determines

Define equality up to phase by `h = c • f` for some complex `c` of modulus one,
including the pair of zero signals. Prove this is an equivalence relation. Prove
`ambiguity_self_eq_iff` by passing from equal auto-ambiguities to equal Wigner
classes and hence equal rank-one operators. For nonzero `f` apply the operators to
`f` and compare norms. Handle zero separately. The converse follows by sesquilinearity.

For any window `g`, prove `norm_stft_eq_ae_iff` stating that `|V_g f| = |V_g h|` almost everywhere iff
`A(f,f) = A(h,h)` on `U_g = {z | A(g,g)(z) ≠ 0}`. Use §6.2 and injectivity
in `K` in the reverse direction. Continuity upgrades magnitude equality to every
point. Deduce `phaseRetrieval_of_dense` when `U_g` is dense, then specialize to
the unit Gaussian using its coefficient formula. See Bartusel, Lemma 2.2.2 and
Theorem 2.2.4, pp. 6–9. Density suffices here by continuity.

*Needs:* §6.2, §§2.1–2.3, §3.2, §5.1.

Checks. On the line let `g = u = 𝟙_[0,1]` and `v = 𝟙_[3,4]`. Prove `u+v` and
`u−v` have identical magnitudes at every point but are inequivalent. No translated
window sees both pieces in positive measure. More generally construct such a pair
for every essentially compactly supported window on the line by separating the
two unit intervals by more than the diameter of a compact support.

## Layer 7: Gaussian and Hermite coefficients

### 7.1 Euclidean Fock coordinates

Use an orthonormal basis to work on `E = ℝᵈ`, with `d ≥ 1` and
`ζ = √π (x − iω) ∈ ℂᵈ`. Write `|ζ|² = Σⱼ |ζⱼ|²`. Transport product volume to
`π^(−d) dζ` and prove that the following change of variables is a unitary from
`K` onto L² for `dμ(ζ) = π^(−d) exp(−|ζ|²) dζ`.

    (U F)(ζ) = exp(πi x·ω + |ζ|²/2) F(x,ω).

Use Tau Ceti's `Fock.bargmannSpace` of entire representatives in this weighted
L² space. Write `B` for `Fock.bargmannTransform` with all signs positive. Prove
that the unitary `D f(u) = π^(−d/4) f(−u/√π)` sends `γ` to the Schrödinger
vacuum and intertwines `e(−x·ω/2) π(x,ω)` with the Fock model's Schrödinger
action at `√π (x+iω)`. Deduce `U A_γ = B D` after inclusion and the pointwise formula

    V_γ f(x,ω) = exp(−πi x·ω − |ζ|²/2) (B D f)(ζ).

Use the coefficient identity on the dense precompletion image and continuity of
evaluation for every `ζ`. The reflection in `D` accounts for translation by
`+s` in the supplier. Prove that the result transports under a change of real
orthonormal basis. Compare Abreu–Gröchenig–Romero, *Finite ensembles*, (2.5)–(2.6),
p. 15, reflecting the frequency and scaling the complex coordinate by `√π`.

*Needs:* §6.1, §5.1; SpecialFunctionsAffineHeisenbergGroups §3.4; Tau Ceti `Fock.bargmannTransform`, `Fock.coeFn_schroedingerRep`, `Fock.BargmannSpace.evalCLM`.

Checks. `U V_γ γ = 1`. The modulus squared of the ground-state coefficient is
`exp(−π(‖x‖² + ‖ω‖²))`.

### 7.2 Hermite coefficients and their phases

In dimension one put `h_n = twoPiHermiteFunctionLp ℂ n`. Identify `h₀ = γ`.
For `m,n ≥ 0` define the polynomial in `ζ, conj ζ`

    P_mn(ζ) = √(n!/m!) ζ^(m−n) L_n^(m−n)(|ζ|²)                if m ≥ n,
              √(m!/n!) (−conj ζ)^(n−m) L_m^(n−m)(|ζ|²)       if m < n.

Use the supplier’s generalized Laguerre normalization `L_n^a(0) = binom(n+a,n)`.
Identify `V_{h_n} h_m(x,ω)` with `hermiteMatrixElement m n (−√(2π)x) (−√(2π)ω) 0`
by the normalized change of variables. Deduce

    V_{h_n} h_m(x,ω) = exp(−πi xω − |ζ|²/2) P_mn(ζ),
    |V_{h_n} h_m|² = exp(−|ζ|²) |P_mn(ζ)|²,
    W(h_m,h_n)(x,ω) = 2(−1)^n exp(−2|ζ|²) P_mn(2ζ).

Use the reflection parity of `h_n` and §2.2 for the last identity. Form the
orthonormal basis `h_α = ⊗ⱼ h_{αⱼ}` on `ℝᵈ` by product measure transport.
Prove the three product formulas by Fubini, and deduce that `B D h_α` has
representative `ζ^α/√(α!)`, where `α! = ∏ⱼ αⱼ!`. Compare *Finite ensembles*,
(1.4)–(1.5), p. 3 and (2.7)–(2.9), p. 15.

*Needs:* §§1.2–1.3, §2.2, §7.1; SpecialFunctionsAffineHeisenbergGroups §3.1; Tau Ceti `twoPiHermiteHilbertBasis`, `piHilbertBasis`, `hermiteMatrixElement_eq_integral`.

Checks. `P_10 = ζ`, `P_01 = −conj ζ`, `P_11 = 1 − |ζ|²`. In particular
`W(h₁,h₁)(0,0) = −2`.

### 7.3 Toeplitz compression

For an essentially bounded complex mask `m` define `a(ζ) = m(x,ω)` via §7.1.
On the holomorphic space prove the unitary identity

    (B D) L_m^{γ,γ} (B D)⁻¹ = P M_a | range P,

where `P` is the weighted orthogonal projection onto that space. Show that
`U M_m = M_a U` on the ambient L² spaces. Give the matrix entries
in the basis of §7.2, the norm bound by `‖m‖∞`, the adjoint for the conjugate
mask and positivity for real nonnegative masks.

*Needs:* §4.1, §6.1, §§7.1–7.2.

Checks. The constant mask one gives the identity on the holomorphic space.

### 7.4 True and full polyanalytic spaces

On the complex line define `F_N` by the weighted L² classes having a representative
`Σ_{j<N} conj(ζ)^j Fⱼ(ζ)` with each `Fⱼ` entire. Require integrability of the
sum squared. Prove uniqueness of the continuous representative and of its coefficients
by repeated differentiation with respect to `conj ζ`. Prove `F₀ = 0`,
`F₁ = bargmannSpace`, closedness, and

    F_N = ⨁_{n<N} U(range A_{h_n}),     F_{n+1} ∩ F_nᗮ = U(range A_{h_n}).

For the proof identify the orthonormal basis `P_mn` of weighted L² by transporting
the two-index STFT basis. For each angular frequency `k`, integration over circles
leaves only monomials `ζ^(k+j) conj(ζ)^j` with `j<N` and `k+j≥0`. Show these
span precisely the corresponding finite triangular block of `P_{k+j,j}`. Use
angular orthogonality to exclude coefficients with `n≥N`. Conversely prove that
an L² limit of these finite-level polynomials still has such a representative.
For example, at fixed `n` use the displayed Laguerre formula to bound the squared
sum over `m` of each coefficient of `conj(ζ)^j` uniformly on compact disks,
by a factorial series. Apply Cauchy–Schwarz and locally uniform convergence.
Give the range projection and reproducing kernel at each level by transporting
§6.1. Sum them for `F_N`. Compare Abreu, Theorem 2, pp. 11–12, and
*Finite ensembles*, Appendix A.6, pp. 32–33.

Extend §7.3 to each true level via `U A_{h_n}`, giving the compression
identity, matrix entries in the basis `P_mn` and the same operator bounds.

*Needs:* §6.1, §§7.1–7.3; Tau Ceti `HilbertBasis.stft`; Mathlib holomorphic power series, polar integration and locally uniform convergence of holomorphic functions.

Checks. `P_01` belongs to the true level one and is orthogonal to every entire
monomial. Full order two contains both constants and this level.

## Layer 8: Exact spectra and inverse localization

### 8.1 Radial multipliers

In `ℝᵈ`, `d ≥ 1`, take the Gaussian window and `m(z) = a(π|z|²)` for a bounded
Borel function `a : [0,∞) → ℂ`. Throughout Layers 8 and 9 use the Euclidean norm
`|z| = ‖WithLp.toLp 2 z‖`. For every multi-index `α` of total degree `n` prove

    L_m h_α = λ_n h_α,
    λ_n = (∫₀^∞ a(t) exp(−t) t^(n+d−1) dt) / (n+d−1)!.

Separate the coordinate rotations in §7.3 to kill off-diagonal terms. In the
diagonal terms use polar coordinates in each plane. The independent variables
`tⱼ = |ζⱼ|²` have gamma densities of shapes `αⱼ+1` and rate one under the
squared monomial density. Sum their shapes. Compare Dewage–Ólafsson,
Theorem 2.12 and Corollary 2.15, pp. 6–7, with one radial block.

Give the unitary diagonal form, operator norm `sup_n |λ_n|`, spectrum equal to
the closure of the values, and compactness iff `λ_n → 0`. The eigenspace for a
value is the closed sum of **all** degree blocks attaining it. Count the
dimension of block `n` as `binom(n+d−1,d−1)`.

*Needs:* §§7.2–7.3; Tau Ceti `Probability.map_sum_pi_gammaMeasure` and `lp.spectrum_diagonalCLM`; Mathlib polar coordinates and compactness of norm limits of finite-rank maps.

Checks. `a = 1` gives a single eigenvalue of infinite multiplicity. For
`a(t) = exp(−s t)`, `s > 0`, obtain `(1+s)^(−n−d)`.

### 8.2 Disks, balls and shells

For the ball `B_R` centered at zero, `R > 0`, write `s = πR²`. Prove the
Daubechies formula in every dimension of §8.1.

    λ_n(R) = regularizedGamma (n+d) s
           = 1 − exp(−s) Σ_{j=0}^{n+d−1} s^j/j!.

Here the gamma function is the lower regularized one. Show these values decrease
strictly to zero, identify their exact multiplicities by §8.1, and show zero
belongs to the spectrum but is not an eigenvalue. Sum with multiplicities to
obtain `s^d/d!`. For `0 ≤ r < R` the shell eigenvalues are the differences
`λ_n(R) − λ_n(r)`, with `λ_n(0) = 0`. Treat spherical boundaries by nullity.
For `d = 1` compare Daubechies, §IV.A–B, pp. 608–610. Her squared radius divided
by two becomes `s` in cycles.

*Needs:* §8.1, §4.5; Tau Ceti `Probability.cdf_gammaMeasure_eq`, `regularizedGamma_natCast`; Mathlib volume of Euclidean balls.

Checks. The disk ground state has eigenvalue `1−exp(−s)`. A planar annulus
with `πr² > 1` has a larger degree-one than degree-zero eigenvalue.

### 8.3 Ellipses with the transformed window

In one dimension prove covariance for the area-preserving map and unitary

    S(x,ω) = (x/a, aω + b x/a),      U f(t) = √a e(b t²/2) f(at),

where `a > 0` and `b ∈ ℝ`. Compute `U π(z) U⁻¹ = e(−b(x/a)²/2) π(Sz)`.
For bounded masks and arbitrary windows show that conjugating localization by
`π(u) U` sends the mask to `w ↦ m(S⁻¹(w−u))` and the windows to `Ug, Uh`.
Both phases cancel in the weak pairing. Show every nondegenerate open ellipse
is `u + S B_R` by factoring its positive definite shape matrix after removing
the area scale. Deduce the disk eigenvalues and eigenbasis `π(u) U h_n` for
the window `Uγ`. Compare Daubechies, §V.B, pp. 611–612, using chirps and
dilations to implement the required symplectic maps.

*Needs:* §§1.1–1.2, §4.1, §8.2; Mathlib linear changes of volume and the positive square root of a positive real number.

Checks. Pure translation of the disk leaves the window unchanged. Taking
`b = 0` stretches the axes reciprocally.

### 8.4 Recovering a disk from one Hermite eigenfunction

On the line identify the phase plane with `ℂ` by `w = x−iω`. Let `Ω` be bounded,
nonempty and regular open (`Ω = interior (closure Ω)`), with connected exterior
`ℂ ∖ closure Ω`. For the Gaussian window prove that if **one** `h_m` is an
eigenfunction of the indicator localization, then `Ω` is a disk centered at zero.
Prove the converse by §8.2. Compare Abreu–Dörfler, Theorem 1, p. 3, Proposition 2,
pp. 6–7 and §3.3, pp. 9–10. Use the following explicit boundary hypotheses and
moment argument for literal set equality.

Pair against `h_{m+k}` and conjugate to get `∫_Ω z^k ρ(z) dz = 0` for `k ≥ 1`,
`ρ(z) = |z|^(2m) exp(−π|z|²)`. Prove that these moments suffice. The function

    F(w) = ∫_Ω ρ(z) z/(z−w) dz

is continuous everywhere and holomorphic off the closure by the Cauchy transform
of a bounded compactly supported density. Its series at infinity vanishes.
Use connectedness, the identity theorem and regular openness to extend vanishing
to the complement. Since `F(0) > 0`, the origin lies inside. Choose `w₀ ∈ Ωᶜ` minimizing `|w₀|`.
It lies on the boundary. Subtract the vanishing integral at `w₀` for the inscribed
open disk of radius `|w₀|`, using rotation invariance of its moments. On the
excess `Re(z/(z−w₀)) > 0` away from `w₀`. Openness excludes any excess.

*Needs:* §§7.2–7.3, §8.2; Tau Ceti `continuous_cauchyTransform_of_norm_le` and `differentiableOn_cauchyTransform_compl_tsupport`; Mathlib identity theorem and distance to a closed set.

Checks. Removing the radius `[0,R)` from a disk preserves the operator and
simple connectivity but destroys regular openness. An annulus fails the exterior
hypothesis and has all the Hermite eigenfunctions.

## Layer 9: Spectral asymptotics and accumulated spectrograms

### 9.1 Counting by the trace defect

Use the concentration operator of §4.5 for any unit window `g`, measurable
`Ω` with finite volume `v` and any orthonormal eigenbasis `(e_j)` with eigenvalues
`λ_j`. Write `D = D_g(Ω)` for §4.6's defect. For `0 < t < 1` prove finiteness
of both superlevel counts with multiplicity and

    |#{j | λ_j > t} − v| ≤ D / min(t,1−t).

Prove the same for `≥ t`. Bound the absolute error per term by `λ_j(1−λ_j)`
divided by the appropriate endpoint distance. Use the same argument for the
inclusive transition interval of §4.6. Compare Abreu–Gröchenig–Romero,
*On accumulated spectrograms*, Lemma 3.3, p. 12.

*Needs:* §§4.5–4.6.

Checks. A threshold equal to an eigenvalue distinguishes the two counts by
its multiplicity.

### 9.2 Leakage under dilation

Put `κ(u) = |V_g g(u)|²`. Define `leakage` by the double integral of §4.6
for arbitrary windows, writing `D_g` for this integral. For unit windows it
is the trace defect. For `R > 0` define `RΩ` by scalar multiplication
on both phase coordinates. Prove

    2 D_g(RΩ) / R^(2d) = ∫ κ(u) |Ω △ (Ω + u/R)| du,

where the vertical bars on sets denote volume. Apply Tonelli to the leakage
integral, use equality of the two one-sided differences in volume and scale
back to `Ω`. Use L¹ continuity of translations of the indicator and domination
by `2vκ` to prove the right side tends to zero. Deduce for every fixed
`0 < t < 1` that both counts in §9.1 divided by `R^(2d)` tend to `v`. For
`0 < δ ≤ 1/2` the number in `[δ,1−δ]` divided by the same power tends to zero.
This extends *On accumulated spectrograms*, Proposition 1.1, p. 3, to measurable
finite-volume sets. The limit for leakage alone holds for all windows.

*Needs:* §1.3, §4.6, §9.1; Tau Ceti `MeasureTheory.Measure.continuous_translateLp`; Mathlib Haar scaling and dominated convergence.

Checks. For a unit window in dimension zero the operator is either zero or the identity and the
defect vanishes identically.

### 9.3 Finite perimeter and rates

On the Hilbert product pull the region back by `WithLp.ofLp`. Let `P(Ω)` be
its perimeter in the whole space. Assume finite perimeter and integrability of
`u ↦ |u| κ(u)`, and write `M₁(g) = ∫ |u| κ(u) du`. Derive from the BV translation
bound `|Ω △ (Ω + h)| ≤ |h| P(Ω)` that

    2 D_g(RΩ) ≤ R^(2d−1) P(Ω) M₁(g).

The leakage estimate holds for all windows. For unit windows give the explicit
bounds for both counting errors and the transition
count by §§9.1 and 4.6. Prove that every unit Schwartz window meets the moment
condition by Schwartz decay. Compare *On accumulated spectrograms*, Lemmas 3.2–3.3,
pp. 11–12. Use the Euclidean norm for both the moment and the perimeter.

*Needs:* §9.2, §2.2; Tau Ceti `perimeter_def`, `lintegral_enorm_comp_add_sub_le_mul_totalVariationOn`; Mathlib Schwartz integrability with polynomial weights.

Checks. For a unit Gaussian `κ(u) = exp(−π|u|²)`. For `g = 𝟙_[0,1]` on the line,
the first moment diverges. At each shift `|x| < 1`, use the squared sinc tail
with interval length `1−|x|` and integrate first in frequency.

### 9.4 Accumulated spectrograms

Set `N = ⌈v⌉` and choose a finite set `J` of `N` indices with
`λ_i ≥ λ_j` whenever `i ∈ J`, `j ∉ J`. Prove existence. There are at least
`N` positive entries by the trace and contraction bound, and finite positive
superlevels allow successive maxima. Define

    ρ_J(z) = Σ_{j∈J} |V_g e_j(z)|².

Identify this with the squared norm of the projection of `π(z)g` onto the
selected span. It is independent of the basis of that span. Allow arbitrary
choices inside a tie. Prove continuity, `0 ≤ ρ_J ≤ 1`, `∫ ρ_J = N` and

    D ≤ ‖ρ_J − 𝟙_Ω‖₁ = N − v + 2 Σ_{j∉J} λ_j ≤ N − v + 2D.

The two error integrals are `Σ_{j∈J}(1−λ_j)` and `Σ_{j∉J} λ_j`. These dominate
the corresponding defect terms. For the upper bound prove
`Σ_j λ_j² ≤ Σ_{j∈J} λ_j` using `a = min_{i∈J} λ_i` for `N > 0` and
`v ≤ N`. Indeed

    Σ_{j∉J} λ_j² ≤ a Σ_{j∉J} λ_j ≤ a Σ_{i∈J}(1−λ_i) ≤ Σ_{i∈J} λ_i(1−λ_i).

Treat `N = 0` separately.
See Abreu–Pereira–Romero, (4.5)–(4.7) and (5.1), pp. 10–11.

For `d ≥ 1`, any such choices for `RΩ` give `ρ_{J_R}(R ·) → 𝟙_Ω` in L¹ as
`R → ∞`. Under §9.3 bound this rescaled error by
`R^(−2d) + P(Ω) M₁(g)/R`. Compare *On accumulated spectrograms*, Theorem 1.3,
p. 4, and Abreu–Pereira–Romero, Theorem 1.5, p. 5. The explicit rounding term
allows arbitrary finite perimeter, including perimeter smaller than one.

*Needs:* §§4.5–4.6, §§9.2–9.3; Mathlib Bessel inequality and orthogonal projections.

Checks. A null set selects no vectors. For `0 < v < 1` the error is at least
`1−v` even if the defect is small.

### 9.5 Sharpness on large balls

Let `d ≥ 1`, `n = 2d` and `B_R` be the open Euclidean ball of radius `R` about
zero in phase space. For every unit window prove that the following are
equivalent.

- The first moment `M₁(g)` of §9.3 is finite, meaning `u ↦ |u| κ(u)` is integrable.
- The defect `D_g(B_R)` is bounded by `C R^(n−1)` for all `R ≥ 1`.
- The L¹ error in §9.4 on `B_R` satisfies such a bound uniformly over all
  allowed choices of eigenvectors.

Here the constants may depend on the window and dimension. Deduce necessity
from the unit-ball intersection formula of Acuña Valverde,
[Lemmas 2.1–2.2 and (2.6)–(2.7), pp. 3–4](https://arxiv.org/pdf/1706.09477v4#page=4).
Write `K(h) = |B₁ ∩ (B₁ + h)|` and let `ωₖ` be the unit ball volume in dimension
`k`. For `0 < |h| ≤ 1` put `2s = |h|` in (2.6). Dropping the nonnegative
first term gives

    (K(0) − K(h)) / |h| ≥ ωₙ₋₁ (1 − s²)^((n−1)/2) ≥ cₙ,
    cₙ = ωₙ₋₁ (3/4)^((n−1)/2) > 0.

Prove the bound by slicing parallel to `h`. Over the transverse ball of
radius `√(1 − s²)`, each chord has length at least `2s = |h|` and loses
length `|h|` under translation. Use `√(1 − s²) ≥ √3/2` for the uniform bound.
Since `|B₁ △ (B₁ + h)| = 2(K(0) − K(h))`, restrict §9.2
to `|u| ≤ R` with `h = u/R` to obtain

    D_g(B_R) / R^(n−1) ≥ cₙ ∫_{|u|≤R} |u| κ(u) du.

A uniform bound on the left gives integrability by monotone convergence.
Conversely apply §9.3 to the unit ball. The two inequalities of §9.4
transfer the bounds to and from the accumulated error since the rounding
term is at most one. Continuity and `κ(0) = 1` give a positive lower bound
for the truncated integral for `R ≥ 1`. This yields the two-sided rate
under the moment hypothesis. Compare Abreu–Pereira–Romero, Theorem 1.6,
p. 6 and (5.2), p. 11 for the bounds on balls.

*Needs:* §§9.2–9.4; Tau Ceti `perimeter_ball`; Mathlib orthogonal coordinates, Euclidean ball volumes, Fubini, Haar translation invariance and monotone convergence.

Checks. For a Gaussian the rescaled accumulated error has order `1/R`.
For the interval window of §9.3 no uniform bound of that order holds.

## Layer 10: Distributional analysis and modulation spaces

### 10.1 Analysis and synthesis on tempered distributions

For a tempered distribution `F` use `⟨u,F⟩ = F(conj u)` on Schwartz tests. Define
`π(z)` on Schwartz space by the formula of §1.1 (`shiftSchwartz`) and on distributions by testing
against its adjoint. Prove joint continuity of the Schwartz action and bound every
Schwartz seminorm of `π(z)g` by a finite sum of seminorms of `g` times a polynomial
in `|z|`. For `g ∈ 𝒮(E)` put `V_g F(z) = ⟨π(z)g,F⟩` (`stftDistribution`). Prove continuity
in `z`, polynomial growth, agreement with §1.2 under `Lp.toTemperedDistribution`
(`stftDistribution_toTemperedDistribution`) and the covariance formula of §1.2.

Prove joint continuity of Schwartz analysis into `𝒮(Z)` and of synthesis
`(h,a) ↦ ∫ a(z) π(z)h dz` into `𝒮(E)`. Define the integral pointwise. Differentiate
under the integral, bound each seminorm and identify the L² image. Use
truncation and finite sums converging in every Schwartz seminorm to justify
applying an arbitrary tempered distribution under the integral. Extend synthesis to phase-space distributions by
`⟨u,V_h* D⟩ = ⟨V_h u,D⟩`. For `g,h,u ∈ 𝒮(E)` prove (`integral_stftDistribution`)

    ∫ V_g F(z) conj(V_h u(z)) dz = ⟨g,h⟩_H ⟨u,F⟩.

Prove absolute convergence, first reconstruct Schwartz tests by §1.4 and then
transpose. For nonzero `g`, deduce injectivity and characterize Schwartz inputs
by rapid decay of the coefficient, using the synthesis seminorm estimates.
Compare Faulhuber, Theorems 8.8 and 8.10, pp. 106–108.

*Needs:* §§1.1–1.4, §2.2; Mathlib `TemperedDistribution`, `Lp.toTemperedDistribution`; Tau Ceti `SchwartzMap.conjCLM`, `LinearMap.schroedingerSchwartz_apply`, `centeredShift_toLp` and `stftSchwartz_apply`.

Checks. `V_g δ₀(x,ω) = conj(g(−x))`. Taking `h = ig` multiplies the integral by `i`.

### 10.2 Weighted mixed norms

For `s ≥ 0` put `v_s(z) = (1 + |z|)^s` in the Euclidean phase-space norm (`polyWeight`).
Take a positive measurable weight `m` with `m(z+w) ≤ C m(z) v_s(w)` everywhere (`Moderate`).
Prove submultiplicativity of `v_s`, moderation of `1/m` and upper and lower
bounds by multiples of `v_s` and `1/v_s` respectively. Include `m = 1` and
`m(z) = (1 + |z|)^r` for `|r| ≤ s`.

For `1 ≤ p,q ≤ ∞` construct the Banach space `L_m^{p,q}` of jointly measurable
scalar functions modulo product-a.e. equality with finite norm (`mixedENorm`)

    ‖a‖_{p,q,m} = ‖ω ↦ ‖x ↦ m(x,ω) a(x,ω)‖_p‖_q.

Use essential suprema at infinity. Use Tau Ceti's measurability of the section
norms, including the inner endpoint. Prove agreement with the ordinary
weighted product norm when `p = q`. Prove completeness by
summing absolutely summable series and identify the unweighted space with
`L^q(E; L^p(E))` for finite `p`. For `p = ∞` work with scalar representatives
throughout. Prove mixed Hölder with conjugate exponents and reciprocal weight,
translation bounds by `C v_s`, and the convolution estimate

    ‖b ∗ a‖_{p,q,m} ≤ C ‖b v_s‖₁ ‖a‖_{p,q,m}.

More generally, bound the `L_m^{r,t}` norm of the convolution by
`C ‖b‖_{u,w,v_s} ‖a‖_{p,q,m}` whenever
`1 + 1/r = 1/p + 1/u` and `1 + 1/t = 1/q + 1/w`, with all indices in
`[1,∞]`. Apply scalar Young first in position and then in frequency.
Include a.e. absolute convergence and the corresponding sequence estimates
for counting measure on a product of two lattices. For finite `p,q` prove
density of bounded compactly supported functions by truncation.
Compare the discrete one-exponent estimate in Gröchenig, *Weight functions*, Lemma 5.1, p. 9.

*Needs:* Mathlib `eLpNorm`, product measures, Tonelli, Hölder and Minkowski inequalities, `Lp` and `lp`; Tau Ceti `MeasureTheory.AEStronglyMeasurable.eLpNorm_prod_left`, `TauCeti.eLpNorm_prod_eq_eLpNorm_eLpNorm_left`, `Lp.curryEquiv`, `TauCeti.lintegral_Lp_lintegral_le` and `ContinuousLinearMap.norm_convolutionLpL_apply_apply_le`.

### 10.3 The Gaussian projection and window independence

With `γ` the unit Gaussian of §5.1, define `M_m^{p,q}` as the tempered distributions
with `V_γ F ∈ L_m^{p,q}` (`MemModulation`), normed by `‖V_γ F‖_{p,q,m}`. For Schwartz `g,h`
show that synthesis `V_h*` sends the mixed space continuously into distributions
and that `V_g V_h*` has kernel

    K(z,w) = ⟨π(z)g,π(w)h⟩,      |K(z,w)| = |V_g h(z−w)|.

Use the convolution bound of §10.2. Prove that `V_γ V_γ*` is a bounded projection
onto the Gaussian image, hence that each modulation space is complete. Give
two-sided norm comparisons with every nonzero Schwartz window by reconstructing
once with each window (`memModulation_iff`, `stftDistribution_window_bounds`). Prove by
synthesis that the members of `M_1^{1,1}` and `M_1^{2,2}` are exactly the distributions of
`S₀` and `H` (`memModulation_one_one`, `memModulation_two_two`). Prove that both
identifications are isometric.

Prove the continuous inclusions `𝒮 ⊂ M_m^{p,q} ⊂ 𝒮′` and density of `𝒮` when
both exponents are finite. For the latter synthesize truncations of the coefficient.
Prove `M_m^{p,q} ⊂ M_n^{r,t}` continuously for moderate `n ≤ C′ m`, `p ≤ r`,
`q ≤ t`, by mixed Young estimates against the rapidly decreasing projection
kernel. Bound shifts by `C v_s` and identify the Fourier transform on the diagonal
`p = q` as an isometry to the space with weight `(x,ω) ↦ m(−ω,x)`.
See Faulhuber, Propositions 8.15–8.16 and Theorem 8.17, pp. 110–113,
and Cordero–Nicola, Theorem 2.4 and Corollary 2.5, pp. 5–6.

*Needs:* §§5.1–5.2, §§10.1–10.2; Mathlib Fourier transform on tempered distributions.

Checks. In positive dimension with unit weight the Dirac mass belongs exactly when `q = ∞`.
At `p = q = 2`, `m = 1`, compare the kernel with §6.1 for `g = γ`.

### 10.4 Duality

For conjugate indices `p′,q′` use the continuous pairing

    ⟨G,F⟩ = ∫ conj(V_γ G(z)) V_γ F(z) dz.

Prove absolute convergence (`modulation_pairing_integrable`). Show that the pairing
extends distributional testing and separates points. For finite `p,q`
identify the continuous linear dual of `M_m^{p,q}` conjugate-linearly with
`M_{1/m}^{p′,q′}`, with equivalent norms. Include `p = 1` or `q = 1`. Extend a
functional to the mixed space and represent it there. For the scalar representation,
remove the weight, evaluate on measurable subsets of bounded boxes, prove countable
additivity by dominated convergence and take Radon–Nikodym derivatives. Recover the
mixed dual norm on increasing finite grids by finite-dimensional Hölder duality
and passage to the limit. Apply the transposed Gaussian projection and prove
uniqueness by testing on Schwartz functions. At infinite exponents retain the
pairing without asserting that it exhausts the Banach dual. Compare Cordero–Nicola, Theorem 2.6, p. 6.

*Needs:* §§10.2–10.3; Mathlib scalar Radon–Nikodym and Hahn–Banach.

### 10.5 Weighted windows and sampling

Put `W_s = M_{v_s}^{1,1}` and `W_s′ = M_{1/v_s}^{∞,∞}`. Prove that `W_s ⊂ S₀`,
shifts act norm-continuously on `W_s`, and every space in §10.3 with order `s`
embeds into `W_s′`. For `g ∈ W_s`, `F ∈ W_s′` define the continuous coefficient
`V_g F(z)` by the pairing of §10.4 (`weightedStft`). For `g,h ∈ W_s` and any bounded closed
parallelepiped `D ⊂ Z` with nonempty interior, prove

    ∫ sup_{u ∈ D} |V_g h(z+u)| v_s(z) dz ≤ C_{D,s} ‖g‖_{W_s} ‖h‖_{W_s}.

Reconstruct both windows with `γ` and take local suprema on the middle
Gaussian kernel. Deduce summable weighted samples on any full lattice by
integrating over translated cells. Extend the testing and reconstruction
identities to these windows by continuity. For each nonzero `g ∈ W_s` and
`F ∈ W_s′`, prove that `V_g F ∈ L_m^{p,q}` is equivalent to membership in
`M_m^{p,q}` (`memModulation_iff_weightedStft`), with equivalent norms. Use the two
cross kernels with `γ`.
See Gröchenig, *Weight functions*, Theorem 5.2, p. 10.

*Needs:* §§10.1–10.4; Mathlib `ZSpan.isAddFundamentalDomain`.

### 10.6 Complex interpolation

For a fixed moderate `m`, `0 < θ < 1`, `1 ≤ p₀,p₁,q₀,q₁ < ∞`, prove

    [M_m^{p₀,q₀}, M_m^{p₁,q₁}]_θ = M_m^{p,q}
    1/p = (1−θ)/p₀ + θ/p₁,      1/q = (1−θ)/q₀ + θ/q₁

with equivalent norms in the common distribution space. Remove the common
weight on the coefficient side, apply Bochner interpolation twice, reversing
the strip when needed, and transport by Gaussian analysis and synthesis.

*Needs:* §§10.2–10.3; NoncommutativeIntegration §§2.2–2.3; OperatorsOnBochnerSpaces §3.2.

## Layer 11: Frame operators on a lattice

### 11.1 Analysis, dual families and Riesz sequences

For a countable family `u_i` in a complex Hilbert space `V` and `0 < A ≤ B`,
define the Bessel condition (`HasBesselBound`) by summability and the upper inequality
below. A frame (`HasFrameBounds`) satisfies both inequalities for every `f`.

    A ‖f‖² ≤ Σ_i |⟨u_i,f⟩|² ≤ B ‖f‖².

Prove equivalence of the Bessel bound with bounded analysis `C_u f = (⟨u_i,f⟩)_i` into ℓ² of
norm at most `√B` and with the upper synthesis bound on finite families,

    A Σ_i |a_i|² ≤ ‖Σ_i a_i u_i‖² ≤ B Σ_i |a_i|².

Both synthesis bounds define a Riesz sequence (`HasRieszBounds`). Prove that synthesis then
identifies ℓ² topologically with the closed span, giving a Riesz basis when
the span is dense. In the Bessel case prove `‖C_u‖ ≤ √B`, unconditional norm convergence
of synthesis `D_u a = Σ_i a_i u_i` on ℓ² and `D_u = C_u*` (`exists_frameAnalysis`). Compare with
Tau Ceti's finite maps.

For a frame, prove `A I ≤ S = D_u C_u ≤ B I`, bounded invertibility, the
reciprocal bounds `1/B,1/A` for the canonical dual `S⁻¹ u_i`, and the Parseval
identity for `S^(−1/2) u_i`. For Bessel families characterize duality (`Reconstructs`) by
`D_v C_u = I`, equivalently `D_u C_v = I`. Prove that duality implies frame
bounds. For Bessel bounds `B_u,B_v` take `1/B_v` and `max(B_u,1/B_v)`
for `u`, and likewise for `v`.
Prove that `C_u S⁻¹ D_u` projects orthogonally onto the analysis range and
`C_u S⁻¹ f` gives the least ℓ² norm among representations of `f`.
For Riesz sequences give the corresponding dual in the closed span and the
lower bound supplied by any biorthogonal Bessel family. Compare Faulhuber,
Theorem 6.10, Proposition 6.13, Corollary 6.14 and Lemma 6.16, pp. 65–68.

*Needs:* Mathlib `lp`, `ContinuousLinearMap.adjoint`, orthogonal projections and continuous functional calculus; Tau Ceti `analysisMapCLM`, `synthesisMap`, `frameOperator`.

### 11.2 Gabor systems and the adjoint lattice

For a full lattice `Λ ⊂ Z` with covolume `c`, define the Gabor family
`(π(λ)g)_{λ ∈ Λ}` for `g ∈ H` (`gabor`). Use counting measure on both lattices.
Identify (`adjointPoints`)

    Λ° = {μ | e(σ(λ,μ)) = 1 for all λ ∈ Λ}

with the shifts commuting with every lattice shift, where
`σ((x,ω),(y,η)) = ω·y − x·η`. Transport the lattice data and prove
`(Λ°)° = Λ` and `covol(Λ°) = 1/c`. For full lattices `L_x, L_ω ⊂ E` prove that
`L_x × L_ω` is a full lattice in `Z` with covolume `covol(L_x) covol(L_ω)`. Use the coordinate change
`(x,ω) ↦ (−x, t ↦ e(t·ω))` to the action of HeisenbergImprimitivity.
Check the pullback on shifts, cocycle `e(−x·η)`, commutator and volume,
including the passage from the Hilbert product to product volume.

*Needs:* §1.1, §2.3; HilbertModules/HeisenbergImprimitivity §§1.1–1.3; Mathlib `IsZLattice`, `ZLattice.covolume` and `WithLp.volume_preserving_toLp`.

Checks. In orthonormal coordinates `aℤ^d × bℤ^d`, `a,b > 0`, has covolume
`(ab)^d` and adjoint `b⁻¹ℤ^d × a⁻¹ℤ^d`.

### 11.3 Canonical duals and Bessel windows

Write `C_g` for lattice analysis. For Bessel windows `g,h` prove that

    S_{h,g} f = C_h* C_g f = Σ_{λ ∈ Λ} V_g f(λ) π(λ)h

commutes with each lattice shift by reindexing and cancelling the two phases.
Prove `S_{h,g}* = S_{g,h}`. When `g` generates a frame prove the canonical
dual and canonical Parseval families are generated by `S_{g,g}⁻¹ g` and
`S_{g,g}^(−1/2) g`. Obtain unconditional reconstruction in both window orders
(`exists_canonicalDual`).

Independently, for `g ∈ S₀` prove the Bessel bound `C_Λ ‖g‖₀²` for `g ≠ 0`
and boundedness of `g ↦ C_g` as a conjugate-linear map. Bound the Gram
form on finitely supported coefficients by

    Σ_{λ ∈ Λ} |V_g g(λ)| Σ_{ν ∈ Λ} |a_ν| |a_{ν+λ}| ≤ ‖a‖₂² Σ_{λ ∈ Λ} |V_g g(λ)|.

Use Cauchy–Schwarz on each inner sum. For the outer sum
reconstruct both windows as in §5.3 and bound the lattice sum of the resulting
translated Gaussian uniformly as in §5.5. Include the zero operator for `g = 0`.

*Needs:* §§1.1–1.2, §§5.3–5.5, §§11.1–11.2; Mathlib continuous functional calculus and Cauchy–Schwarz.

### 11.4 Painless expansions on rectangular lattices

In the coordinates of §11.2 let `g` be essentially bounded and supported
up to a null set in a box of side `1/b` parallel to the axes. Prove the
Bessel property and identify the frame operator as multiplication by

    P(t) = b^(−d) Σ_{k ∈ ℤ^d} |g(t−ak)|².

For each translate apply the Fourier basis on the supporting box and sum
using bounded overlap. Deduce the exact frame criterion `ess inf P > 0` and
the dual and tight windows `g/P` and `g/√P` in that case. For `ab < 1`
construct a smooth compactly supported Parseval window by normalizing a bump
positive on a closed cube of side `a` inside the box. For `ab = 1` check
that `b^(d/2)` times the box indicator gives an orthonormal basis.
Compare [Lemvig–Nielsen, §1.1](https://arxiv.org/pdf/1902.04537v1#page=2)
for the one-dimensional construction. The multiplier above uses counting
measure and the unnormalized integral on a box of volume `b^(−d)`.

*Needs:* §§11.1–11.3; Mathlib smooth bump functions, change of variables and `UnitAddTorus.mFourierBasis`.

## Layer 12: Adjoint lattices, density and coefficient spaces

### 12.1 The fundamental identity and Janssen representation

For Schwartz `f,g,h` transport the Euclidean fundamental identity of
HeisenbergImprimitivity with `η = g`, `ξ = f`, `ζ = h`. Reindex `μ ↦ −μ`
in its sum of `⟨g,π(μ)h⟩ π(μ)* f` and cancel the scalar phases to obtain

    Σ_{λ ∈ Λ} V_g f(λ) π(λ)h = (1/c) Σ_{μ ∈ Λ°} V_g h(μ) π(μ)f.

For `g,h ∈ S₀` prove that the right side represents `S_{h,g}` by an
absolutely convergent series in operator norm (`janssen`). Use §10.5 at `s = 0` for
the coefficient sum and §11.3 for continuity in the windows. Pass by density
to all `f ∈ H` with unconditional convergence in `H` on the left.
For `f ∈ S₀` prove absolute convergence of both sides in `S₀`.
Include the four-vector scalar identity obtained by testing against `u ∈ H`.
Compare Faulhuber, Theorem 9.15, p. 127, and Jakobsen–Lemvig, Theorem 6.2, p. 17.

*Needs:* §5.3, §10.5, §§11.2–11.3; HilbertModules/HeisenbergImprimitivity §§2.3–2.4.

### 12.2 Wexler–Raz for Bessel windows

For any two Bessel windows `g,h ∈ H` prove (`wexlerRaz`) that `S_{h,g} = I` exactly when

    V_g h(μ) = c 1_{μ=0}    for every μ ∈ Λ°.

Equivalently the adjoint families scaled by `1/√c` are biorthogonal.
For `f,u ∈ H` periodize `V_g f · conj(V_h u)` over `Λ`. By Cauchy–Schwarz
the sum converges absolutely at every `z`. Prove it equals the continuous
function `⟨u,π(z) S_{h,g} π(z)* f⟩`. Identify the characters of the quotient
as `z ↦ e(σ(z,μ))`. For probability Haar on the quotient the coefficient at
`μ` equals `V_g h(μ) ⟨u,π(μ)f⟩ / c` by unfolding and applying §6.2 at `−μ`.
Deduce both directions by uniqueness and continuity. This route needs no
operator series for rough windows. See Jakobsen–Lemvig, Theorem 6.1, p. 16.

*Needs:* §6.2, §§11.1–11.3; HilbertModules/HeisenbergImprimitivity §1.2; Mathlib integration on fundamental domains and Fourier uniqueness on a torus.

Checks. `⟨g,h⟩ = c` for dual windows. A Parseval window has squared norm `c`.

### 12.3 Duality and density

For `g ∈ H` prove that a Bessel bound `B` on `Λ` is equivalent to the bound
`cB` on `Λ°`. For one direction test the adjoint analysis on `f ∈ S₀`.
Apply §12.1 on `Λ°` with window `f` and signal `g`, reversing shifts in absolute
values. To estimate the result, take the Gram matrices `G_g,G_f` of the two
families on a finite lattice box `J` in basis coordinates. Prove

    tr(G_g G_f) / #J ≤ B tr(G_f) / #J = B ‖f‖²,
    lim tr(G_g G_f) / #J = Σ_{λ ∈ Λ} ⟨g,π(λ)g⟩ V_f f(λ)
                         = (1/c) Σ_{μ ∈ Λ°} |V_g f(μ)|².

Expand by differences. The two cocycles cancel and the overlap fractions of
growing boxes with each fixed translate tend to one. Use absolute summability
from §10.5, then density and finite partial sums. Interchange the lattices
for the converse.

Deduce that frame bounds `A,B` on `Λ` are equivalent to Riesz sequence
bounds `cA,cB` on `Λ°` (`gabor_duality`). Apply §12.2 to the canonical dual and transfer both
upper bounds. Conversely take the canonical biorthogonal dual in the closed
span, prove by shift invariance that it is generated by a single window, and
reverse the argument. Derive `c ≤ 1` for frames (`covolume_le_one_of_frame`) from the
squared norm of the canonical Parseval window and `c ≥ 1` for Riesz sequences by duality.
Prove that a frame at `c = 1` is a Riesz basis and that every Gabor Riesz
basis has `c = 1`. Compare Jakobsen–Lemvig, Theorems 5.1, 5.6–5.7 and
6.4–6.5, pp. 13, 15 and 19–20. Their adjoint measure gives mass `1/c` per point.

*Needs:* §10.5, §§11.1–11.3, §§12.1–12.2; Mathlib finite matrix trace and dominated convergence for series.

### 12.4 Reconstruction in distribution and modulation spaces

For dual Schwartz windows `g,h` on any full lattice prove reconstruction of
Schwartz functions in every Schwartz seminorm using rapid decay and §10.1.
Transpose the reversed expansion. For `F ∈ 𝒮′` and Schwartz `u` prove
(`hasSum_distribution_gabor`)

    ⟨u,F⟩ = Σ_{λ ∈ Λ} V_g F(λ) conj(V_h u(λ))

with absolute convergence. For dual windows `g,h ∈ W_s` and a product lattice
`Λ = L_x × L_ω` prove bounded analysis `M_m^{p,q} → ℓ_m^{p,q}(Λ)` with the
position index inside, and bounded synthesis in the reverse direction. Here
`ℓ_m^{p,q}(Λ)` uses counting measure on `L_x` and `L_ω` (`sampleENorm`).
For `p = q` allow any full lattice with the single weighted sequence norm.
Control coefficient samples by local suprema of `V_g γ` and cell integrals
of `|V_γ F|`, and control synthesis by the reverse estimate with `V_γ h`.
Use §10.2 and §10.5 to sum the estimates.

Prove reconstruction, equivalence of signal and coefficient norms
(`sampleENorm_bounds`, `eLpNorm_sample_bounds`), and the bounded projection
onto the coefficient range. For finite `p,q` require unconditional norm
convergence (`tendsto_mixedENorm_remainder`). For the other cases define
synthesis by testing against `W_s`, prove absolute scalar convergence and
weak-star convergence in `W_s′` (`hasSum_weightedStft`), and obtain the identity
by transposing reconstruction on `W_s`. These results assume a dual pair in the
specified window class. The Bessel bounds of both windows follow from `W_s ⊂ S₀`
and §11.3.
See Gröchenig, *Weight functions*, Theorem 6.11, p. 17, for canonical duals, and
Cordero–Nicola, Theorem 2.7, pp. 6–7, for unit weight and `Λ = αℤ^(2d)`.

*Needs:* §§10.1–10.5, §§11.1–11.4.

Checks. On ℝ take the tent `g(t) = (1 − |t|)₊` and `Λ = ℤ × ½ℤ`. The multiplier of
§11.4 is `P(t) = 2((1−t)² + t²)` on `[0,1]`, so `g` and `g/P` are dual windows. Their
Gaussian coefficients are bounded by multiples of `exp(−c|x|²) (1+|ω|)⁻²` for some `c > 0`.
Both lie in `W_s` for `0 ≤ s < 1` and neither is Schwartz.

## Layer 13: The Zak transform and Balian–Low on the integer lattice

Work in orthonormal coordinates on `ℝ^d` with `d ≥ 1`. The Zak transform `𝒵` uses
integer shifts and Fourier series. The moment obstruction in §13.4 starts directly
from an orthonormal basis.

### 13.1 A unitary on a fundamental cell

Write `D = (0,1]^d` (`unitCell`) with restricted volume (`cellMeasure`). Construct the unique unitary
`𝒵 : H → L²(D × D)` whose slices satisfy, for almost every `x ∈ D` and all `k ∈ ℤ^d`
(`IsZak`, `existsUnique_zak`),

    𝒵f(x, ·) ∈ L²(D),    ∫_D 𝒵f(x,ω) e(−k·ω) dω = f(x−k).

Transfer the torus basis along the measurable equivalence with `D`. Identify
the restricted volumes on the closed and half-open cubes using
`Measure.pi_Ioc_ae_eq_pi_Icc`. Tile by `D−k` and use Parseval in the second
variable. Prove that
`Σ_k f(x−k) e(k·ω)` converges unconditionally in cell L² and in slice L² for
almost every `x`. In the reverse direction prove measurability and square
integrability of the function assembled from the slice coefficients of any cell
input. Extend the transform to a locally L² representative by the first law below.
Prove the following identities almost everywhere for `m,n ∈ ℤ^d`. The second is `zak_shift`.

    𝒵f(x+m,ω+n) = e(m·ω) 𝒵f(x,ω),
    𝒵(π(m,n) f)(x,ω) = e(n·x−m·ω) 𝒵f(x,ω),
    𝒵f(x,ω) = e(x·ω) 𝒵(f̂)(ω,−x).

For the last law compute the `k`-th Fourier coefficient in `x` of
`e(−x·ω) 𝒵f(x,ω)` as `f̂(ω+k)` first on Schwartz inputs, then use L² continuity.
Compare Faulhuber, Definition 9.1, Lemma 9.2, Proposition 9.4 and Theorem 9.5,
pp. 119–122, with the series reindexed by `k ↦ −k`.

*Needs:* §1.1; Mathlib `UnitAddTorus.mFourierBasis`, `UnitAddTorus.hasSum_mFourier_series_L2`, Fubini and Plancherel; Tau Ceti `TauCeti.UnitAddTorus.measurePreserving_coe_measurableEquivPiIoc`.

### 13.2 Exact bounds and duals at critical density

For `g ∈ H` characterize the system `π(m,n) g` on `ℤ^d × ℤ^d` (`intPoint`, `integerGabor`). A positive `B`
is a Bessel bound exactly when `|𝒵g|² ≤ B` almost everywhere. For necessity,
test analysis on inverse images of indicator functions on the cell. For such
inputs the coefficients are the Fourier coefficients of `conj(𝒵g) 𝒵f` even
before boundedness is known. For two Bessel windows prove

    𝒵(Σ_{m,n} V_g f(m,n) π(m,n) h) = conj(𝒵g) 𝒵h 𝒵f.

Thus duality is equivalent to `conj(𝒵g) 𝒵h = 1` almost everywhere. For `0 < A ≤ B`
show that the frame bounds `A,B`, the Riesz sequence bounds `A,B` and
`A ≤ |𝒵g|² ≤ B` almost everywhere are equivalent (`frame_iff_zak`). For the synthesis test use
trigonometric polynomials and density. In this case the system is a Riesz basis,
the optimal bounds are the essential extrema of `|𝒵g|²` and the unique dual
window has transform `1 / conj(𝒵g)`. Prove the orthonormal basis criterion
`|𝒵g| = 1` almost everywhere. See Faulhuber, Theorem 9.6 and Corollary 9.7,
pp. 122–123.

*Needs:* §§11.1–11.2, §13.1.

Checks. The indicator of `D` has constant transform `1` on the cell and therefore
generates an orthonormal basis (`exists_hilbertBasis_unitCell`). Its quasiperiodic
extension jumps across integer translates of the boundary.

### 13.3 The obstruction for continuous Zak transforms

Prove that a continuous function on phase space with the first law of §13.1
has a zero in `[0,1]^(2d)` (`zak_hasZero`). If it never vanishes, restrict to one position and
the matching frequency coordinate. Lift its phase to a continuous real function
in cycles. The position increment over one unit minus the frequency is a constant
integer, as is the frequency increment. Taking the two differences in opposite
orders gives a contradiction.

For continuous `f` with `N(f) < ∞` as in §5.5 prove locally uniform absolute
convergence of the Zak series. For any frame in §13.2, neither `g` nor `ĝ`
admits such a representative. Indeed the Fourier law passes continuity between
the two transforms and the almost-everywhere lower bound holds everywhere for
a continuous representative. Deduce the exclusion of `S₀`, including the Gaussian
(`not_hasFrameBounds_feichtinger`).
See Faulhuber, Theorem 9.9 and Lemma 9.10, pp. 125–126.

*Needs:* §5.5, §§13.1–13.2; Mathlib `Circle.isCoveringMap_exp` and `IsCoveringMap.existsUnique_continuousMap_lifts`.

### 13.4 Balian–Low for an orthonormal basis on the line

If `π(m,n) g`, `m,n ∈ ℤ`, is an orthonormal basis of `L²(ℝ)`, prove (`balianLow`) that
`t ↦ t g(t)` and `ξ ↦ ξ ĝ(ξ)` cannot both belong to L². See Faulhuber,
Theorem 9.8, pp. 123–124.

In this section set `Xg(t) = t g(t)` and `Pg = 𝓕⁻¹(Xĝ)` on their respective L² domains.
Prove symmetry, invariance of each domain under shifts, and the laws
`X π(m,n) = π(m,n) (X+m)` and `P π(m,n) = π(m,n) (P+n)` there. For every
`g` in the intersection prove the weak commutator identity

    ⟪Xg,Pg⟫ − ⟪Pg,Xg⟫ = i ‖g‖² / (2π).

Use the strong derivatives of `T_s g` and `M_s g` at zero, respectively
`−2πi Pg` and `2πi Xg`, by Plancherel and the L² derivative of
modulations applied to `g` and `ĝ`. Compute
`⟪g,(T_s M_s − M_s T_s) g⟫ / s²` both by the shift law and by moving one
difference quotient in each product to the first slot. This only requires first
derivatives. For an orthonormal Gabor basis expand the left side by Parseval.
Symmetry and orthogonality kill the extra scalar terms in the shift laws.
Reindex by `(m,n) ↦ (−m,−n)` to get zero, contradicting `‖g‖ = 1`.

*Needs:* §1.1; Mathlib `HilbertBasis` and Plancherel; Tau Ceti `Lp.hasFDerivAt_fderivModulation_of_ae_eq_fourierChar_inner_smul`.

## Worked examples

For the indicators in §1.2, conjugate-linearity in the shifted window changes
the sign of the centering phase. At `(1, ¼)` this gives

    A(f,g)(1, ¼) = e(⅛) V_g f(1, ¼) = e(⅛) 2(1 − i)/π = 2√2/π.

Take a unit window `g`, synthesis window `h = ig` and the mask `1_Ω` of §4.5.
Since `A_h = −i A_g`, taking the adjoint contributes `+i`. Both the compression
and the rank-one integral therefore give `i L_{1_Ω}^{g,g}`, with trace `i |Ω|`.
For positive volume this operator fails to be self-adjoint. The spectral bounds
of §§4.5–4.6 use the same window for analysis and synthesis.

For a nonzero `γ ∈ H` with `V_γ γ ∈ L¹`, §5.2 first gives `γ ∈ S₀`.
Changing from the Gaussian to `γ` in each membership test gives
`integrable_stft_iff`. For nonzero `f,g ∈ H` it states

    V_g f ∈ L¹  ↔  V_γ f ∈ L¹ and V_γ g ∈ L¹.

## Scope and ownership

[MetaplecticAutomorphicForms](../MetaplecticAutomorphicForms/README.md) §§0.15 and 0.17 supply the
polarized Schrödinger action and its Hilbert model in Tau Ceti.
[OperatorAlgebraDynamics](../OperatorAlgebraDynamics/README.md) D1.CentralTwists owns the general
locally compact abelian family. This roadmap specializes the implemented action to Euclidean shifts.
[HeisenbergImprimitivity](../HilbertModules/HeisenbergImprimitivity/README.md) §§2.2–2.4 cover
Schwartz–Bruhat coefficients, orthogonality, Poisson and lattice identities. Its Euclidean
orthogonality specialization can use §1.3 by comparing coefficients on Schwartz–Bruhat inputs.

[ATLAS](https://github.com/facebookresearch/atlas-lean/issues/26383) has a related [STFT and
modulation-spaces blueprint](https://github.com/facebookresearch/atlas-lean/pull/26547). Independent
prior art includes
[Ambiguity-Zeros](https://github.com/lukasliehr/Ambiguity-Zeros/tree/b06b75df4225917cbda2591a7e82ce81b202ed25)
and
[Schwartz_Gabor_Frames](https://github.com/jaumededios/Schwartz_Gabor_Frames/tree/deb9da1d172738222ae6144a6a3b0b280fcb05be).

[PseudodifferentialOperators](../PseudodifferentialOperators/README.md) develops left
Kohn–Nirenberg quantization with angular frequency. Here the symbol uses the midpoint
and frequency in cycles. [SchattenClassesAndSchurMultipliers](../SchattenClassesAndSchurMultipliers/README.md)
§2.1 covers general Hilbert–Schmidt kernels. Here §3.3 supplies the symbol-to-kernel map.

[SpecialFunctionsAffineHeisenbergGroups](../SpecialFunctionsAffineHeisenbergGroups/README.md)
owns the abstract matrix elements, Bargmann isometry and one-variable Fock normalization.
[QuantumHarmonicOscillator](../QuantumHarmonicOscillator/README.md) owns the oscillator
dynamics. Here §§7.1–7.4 identify concrete coefficient spaces and their compressions.
§8.3 uses only the triangular symplectic action needed for ellipses.
[SemiclassicalAnalysis](../SemiclassicalAnalysis/README.md) treats semiclassical
symbols and energy-level counts. Layer 9 counts the eigenvalues of fixed-window
compressions under spatial and frequency dilation.

Here the discrete theory concerns Euclidean scalar windows. HeisenbergImprimitivity
retains the twisted algebras, module equivalences and smooth finite multiwindow
Parseval frames. Sections 11.2 and 12.1 compare conventions and extend its
Schwartz identity to `S₀`. Mixed-state localization and operator convolutions
belong to [QuantumHarmonicAnalysis](../QuantumHarmonicAnalysis/README.md).

For countable families coordinate the Riesz bounds with the
[ExponentialRieszBasesAndKadec proposal](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3378).
Section 11.1 needs estimates on a sequence in its closed span even when the
family is incomplete. Exponential bases and perturbation results stay there.

## Exact supplier contracts

### From Mathlib

Use `innerₗ` and the canonical volume on finite-dimensional real inner-product spaces, along with
`Real.fourierChar` and `Real.fourier_eq`. The native L² inner-product integral and integrability
statements connect the coefficient to the Fourier slice. For the phase-space map and synthesis, use
`MemLp.toLp` with product volume and `ContinuousLinearMap.adjoint`. The sesquilinear
form representation puts the operator in the first slot. Use
`InnerProductSpace.rankOne ℂ u v` with output vector `u` and test vector `v`.

Use `Lp.fourierTransformₗᵢ` on the Euclidean space and on its Hilbert product.
`SchwartzMap.toLp_fourier_eq` identifies its action on Schwartz functions.
`SchwartzMap.convolution_apply` and `Real.fourier_mul_convolution_eq` identify
the convolutions in §§4.2 and 5.4 with ordinary convolution for volume.

### From Tau Ceti’s Schrödinger representations

Use `LinearMap.polarizedSchroedingerLp` and its representative, norm and strong-continuity results
in §1.1. At the same coordinates `(0,−x,ω)`, `LinearMap.schroedingerLp` contributes
the additional factor `e(−x·ω/2)`. Use `LinearMap.schroedingerLp_eq_polarizedSchroedingerLp`
for the comparison and `LinearMap.schroedingerSchwartz_apply` for the action on
Schwartz inputs. The Layer 1 implementation in `TauCeti.TimeFrequencyAnalysis`
exports `shift`, `stft` and `analysis` through `TauCeti.Analysis.Fourier.STFT.Moyal`.
For §10.1 use `centeredShift_toLp` at the same coordinates and
multiply by `e(x·ω/2)` to recover `π`. Use `stftSchwartz_apply` for the
pointwise identification on Schwartz inputs. For §10.3 use the Gaussian and
`FeichtingerAlgebra.toL2` in `TauCeti.Analysis.Fourier.STFT.Feichtinger`.

### From Tau Ceti’s L¹/L² Fourier theory

Apply `MeasureTheory.Integrable.memLp_fourier_two`,
`MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and
`MeasureTheory.Integrable.integral_inner_fourier_fourier` on the almost-everywhere set of shifts
where the windowed product is L².

Use `Integrable.coeFn_fourier_toLp` and `Integrable.coeFn_fourierInv_toLp` on
`L¹ ∩ L²`. For §3.3 use `Lp.ae_ae_curryₗᵢ_apply` and
`Lp.ae_ae_curryEquiv_symm_apply` to pass between product and iterated L² classes.
The isometry on the values is the inverse Fourier transform on `H`.
For §5.3, `Lp.coeFn_fourier_translateLp` uses the phase `e(h·ω)` for
`f(· + h)`. Modulation by `e(t·v)` gives the frequency translation `ω ↦ ω − v`.

On Schwartz space use `SchwartzMap.prodSMul` on an ordinary product, then pull
back to the Hilbert product for `SchwartzMap.partialFourierSndCLE`. For §5.1
`SchwartzMap.gaussian` takes a parameter with positive real part. The fixed point
and norm formulas apply at `π` before normalization. In §5.5 the lattice estimate
provides one summable bound for all translates in a closed ball.

### From Tau Ceti’s operator theory

Use `TauCeti.kernelUnitary` with both measures Euclidean volume and scalars ℂ.
Its first kernel variable is the output variable. For `M_m` use
`Lp.multiplicationOperator` on scalar L². Product volume is σ-finite, so
`Lp.norm_multiplicationOperator` gives equality. For indicator masks this map
is `Lp.indicatorMultiplication`.

Use the complete carrier of the trace-class operator gauge with its contractive
inclusion `TauCeti.OperatorGauge.Carrier.toContinuousLinearMapL` and the ideal
inequality for left composition. The trace norm of `R(u,v)` follows from
`ContinuousLinearMap.nuclearENorm_rankOne`. The continuous trace `TauCeti.traceClassTraceCLM` agrees with
`ContinuousLinearMap.trace` on this carrier. Use `ContinuousLinearMap.trace_rankOne`
on elementary operators and `ContinuousLinearMap.trace_eq_tsum_inner_apply` on a
Hilbert basis. For a compact self-adjoint operator,
`ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector` supplies the basis.
§4.5 converts the eigenvalues to reals and proves the order bounds.

### From the Heisenberg and Hermite models

Use [SpecialFunctionsAffineHeisenbergGroups](../SpecialFunctionsAffineHeisenbergGroups/README.md)
§3.1 for the matrix elements and §3.4 for the Bargmann correspondence. The finite-dimensional
Fock model belongs to [ThetaKernelsForUnitaryDualPairs](../RiemannHypothesisForDirichletLFunctions/ThetaKernelsForUnitaryDualPairs/README.md)
§3.45. Use the positive sign vector in `TauCeti.Fock`. Pass from
`inner_schroedingerRep_schroedingerEquiv_symm` on the dense image to all inputs
by `denseRange_bargmannL2` and continuity of evaluation. For §7.2 use
`TauCeti.twoPiHermiteFunctionLp` with the Fourier normalization in cycles.
The Fock declarations for §7.1 are in `TauCeti.Analysis.HeisenbergModel.Fock`,
including the `SegalBargmann` and `Schroedinger` modules. For §7.4 use
[`HilbertBasis.stft`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/Fourier/STFT/HilbertBasis.lean)
on the two Hermite bases. The first index is the window, so `HilbertBasis.stft_apply` gives
`A_{h_n} h_m` at `(n,m)`.

### From volume, probability and complex analysis

Use the whole-space perimeter of [GeometricMeasureTheory](../GeometricMeasureTheory/README.md)
Convention 7 in the form `TauCeti.perimeter volume ⊤`. Apply
`TauCeti.lintegral_enorm_comp_add_sub_le_mul_totalVariationOn` to the indicator.
For §§8.1–8.2 identify the shape-rate convention before applying
`TauCeti.Probability.map_sum_pi_gammaMeasure` and `TauCeti.Probability.cdf_gammaMeasure_eq`.
For §8.4 use the Cauchy transform in `TauCeti.Analysis.Complex.Pompeiu.Pointwise`
on the zero extension of `z ρ(z)`, multiplying by `−π` to obtain `F`.

### From interpolation, frames and lattice analysis

For §10.2 use `TauCeti.MeasureTheory.Function.Lp.Iterated` for section norms
and `Lp.curryEquiv` for the finite equal-exponent case. Apply
`TauCeti.lintegral_Lp_lintegral_le` at finite exponents and use the
a.e. bound on sections at infinity. [BochnerSpaces](../BochnerSpaces/README.md)
§§4.1–4.2 treat the general integral inequality and Fubini. The scalar
weighted mixed norms and the comparison for unequal exponents belong here.

For §10.6 use [NoncommutativeIntegration](../NoncommutativeIntegration/README.md)
§§2.2–2.3 for compatible couples and the complex interpolation functor, then
[OperatorsOnBochnerSpaces](../OperatorsOnBochnerSpaces/README.md) §3.2 for
the Bochner-space isometry on simple functions. The common projection and
its transport back to distributions belong here.

For finite index sets in §11.1 transport `lp` to `EuclideanSpace` by matching
coordinates. Use `TauCeti.analysisMapCLM` from `TauCeti.Analysis.InnerProductSpace.Frame.Bounded`
and `TauCeti.synthesisMap`, `TauCeti.frameOperator` from `Frame.Basic`.
The countable construction must recover these maps under that identification.

Use HeisenbergImprimitivity §§1.1–1.3 and 2.3–2.4 for the annihilator,
reciprocal covolume and the Schwartz vector identity in Euclidean coordinates.
For §13.1 use `TauCeti.Analysis.Fourier.Torus.UnitCube` for the measure
comparison and Mathlib's torus basis for the Fourier coefficients.

## References

- Karlheinz Gröchenig, [*Foundations of Time-Frequency Analysis*, Chapter 3](https://doi.org/10.1007/978-1-4612-0003-1_4), 2001, pp. 37–58. Fourier convention and continuous STFT, orthogonality (Theorem 3.2.1), and inversion.
- Luís Daniel Abreu, Karlheinz Gröchenig, and José Luis Romero, [*Harmonic analysis in phase space and finite Weyl–Heisenberg ensembles*](https://arxiv.org/pdf/1704.03042v3). Coefficients, shift composition, orthogonality, localization, the Weyl correspondence and the trace-class estimate.
- Luís Daniel Abreu, Karlheinz Gröchenig and José Luis Romero, [*On accumulated spectrograms*](https://arxiv.org/pdf/1404.7713v2), §2, Proposition 1.1, Theorem 1.3 and Lemmas 3.2–3.3. Projection, traces and spectral estimates for compact regions.
- Markus Faulhuber, [*Time-Frequency Analysis*, lecture notes](https://arxiv.org/pdf/2204.01596v1), Chapters 3 and 6–9. Ambiguity, Wigner, symplectic Fourier transform, Feichtinger’s algebra and Wiener amalgams.
- Franz Luef and Eirik Skrettingland, [*Convolutions for localization operators*](https://arxiv.org/pdf/1705.03253v2), §§2–3 and 5–6. Weyl quantization, mixed windows and Berezin transforms.
- Mads S. Jakobsen, [*On a (no longer) new Segal algebra*](https://arxiv.org/pdf/1608.04566v2), §§4–5. Equivalent norms, embeddings, operations and invariances of Feichtinger’s algebra.
- David Bartusel, [*Injectivity conditions for STFT phase retrieval on ℤ, ℤ_d and ℝᵈ*](https://arxiv.org/pdf/2206.06729v1), §2.2.
- Luís Daniel Abreu, [*Sampling and interpolation in Bargmann–Fock spaces of polyanalytic functions*](https://arxiv.org/pdf/0901.4386v5), Theorem 2.
- Ingrid Daubechies, [*Time-frequency localization operators: a geometric phase space approach*](https://sites.math.duke.edu/~ingrid/publications/ieee34-1988.pdf), §§IV–V.
- Vishwa Dewage and Gestur Ólafsson, [*Toeplitz operators on the Fock space with quasi-radial symbols*](https://arxiv.org/pdf/2107.01465v3), §2.
- Luís Daniel Abreu and Monika Dörfler, [*An inverse problem for localization operators*](https://arxiv.org/pdf/1202.5841v2), §§2–3.
- Luís Daniel Abreu, João Pereira and José Luis Romero, [*Sharp rates of convergence for accumulated spectrograms*](https://arxiv.org/pdf/1704.02266), §§1, 4–5.
- Luis Acuña Valverde, [*On the heat content for the Poisson kernel over the unit ball in the euclidean space*](https://doi.org/10.1112/blms.12384), Bull. Lond. Math. Soc. 52 (2020), 1093–1104. [Preprint, §2](https://arxiv.org/pdf/1706.09477v4#page=3).
- Karlheinz Gröchenig, [*Weight functions in time-frequency analysis*](https://arxiv.org/pdf/math/0611174v1), §§5–6. Moderate weights and Gabor expansions.
- Elena Cordero and Fabio Nicola, [*Kernel theorems for modulation spaces*](https://arxiv.org/pdf/1702.03201v1), §2. Mixed norms, duality and coefficient maps.
- Mads Sielemann Jakobsen and Jakob Lemvig, [*Density and duality theorems for regular Gabor frames*](https://arxiv.org/pdf/1504.05347v1), §§5–6. Wexler–Raz, Bessel duality and frame density.
