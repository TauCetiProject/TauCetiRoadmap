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

MetaplecticAutomorphicForms supplies the polarized Schrödinger representation for the shifts.
SchattenClassesAndSchurMultipliers supplies the Hilbert–Schmidt kernel correspondence.
HeisenbergImprimitivity can use continuous orthogonality in its Euclidean specialization.

Layer 1 develops the continuous transform and reconstruction. Layer 2 relates ambiguity and
Wigner distributions by symplectic Fourier transform. Layer 3 identifies Weyl symbols with
operators. Layer 4 develops localization directly from Layer 1, with one section connecting
it to Weyl quantization. Layer 5 develops Feichtinger’s algebra and applies it to Layer 3.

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
below use that namespace. The roadmap pin predates the STFT module, so
[Suggested.lean](Suggested.lean) states the coefficient identities directly on the
polarized representation.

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
integrand is integrable by Cauchy–Schwarz. Deduce
`A_h* A_g f = ⟨g, h⟩_H f`. Division by a nonzero window pairing reconstructs the signal. With the same nonzero window, the
reconstruction factor is `‖g‖₂⁻²`. In `exists_analysis_reconstruction` a single family
realizes the almost-everywhere formula of §1.3, Moyal, weak synthesis and reconstruction.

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

*Needs:* §§1.1–1.3; Mathlib translation invariance of volume; Tau Ceti `LinearMap.schroedingerLp`, `LinearMap.coeFn_schroedingerLp` and `LinearMap.schroedingerLp_eq_polarizedSchroedingerLp`.

Checks. `A(f,f)(0) = ‖f‖₂²`. The indicator example in §1.2 gives `A(f,g)(1, ¼) = 2√2/π`.

### 2.2 Cross-Wigner distribution and Schwartz regularity

Use the pullback by negation on `H` for `parity`, written `Pg(t) = g(−t)`. For `f,g ∈ H` define
the cross-Wigner distribution `wigner` and prove the change of variables in Faulhuber, Definition
3.5 and Lemma 3.6, p. 31.

    W(f,g)(q,p) = ∫ f(q + t/2) conj(g(q − t/2)) e(−t·p) dt
                = 2^d e(2q·p) V_(Pg) f(2q,2p).

The two STFT identities in §§2.1–2.2 form `midpoint_stft`.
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

*Needs:* §§1.1–1.3, §2.1; Mathlib `Measure.measurePreserving_neg`, `SchwartzMap.compCLMOfContinuousLinearEquiv` and linear change of variables; Tau Ceti `Lp.compMeasurePreservingₗᵢEquiv`, `SchwartzMap.prodSMul` and `SchwartzMap.partialFourierSndCLE`.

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
using the dilation formula of §2.2 for L² continuity (`symplecticFourier_wigner`).
Deduce mixed orthogonality (`inner_wignerL2`).

    ⟨W(k,h), W(f,g)⟩_K = ⟨k,f⟩_H ⟨g,h⟩_H.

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
Use mixed Wigner orthogonality to prove `Op(W(u,v)) = R(u,v)` for all `u,v ∈ H`
(`weyl_wignerL2`). For `a ∈ K` use the weak pairing and Wigner covariance to prove
`Op(T_z a) = π(z) Op(a) π(z)*` and deduce
`Op(T_z W(u,v)) = R(π(z)u, π(z)v)`. See Luef–Skrettingland, Lemma 3.2, p. 9,
for the translation rule with an L¹ symbol.

*Needs:* §1.1, §§2.2–2.3, §3.1; Mathlib `InnerProductSpace.rankOne_apply` and translation invariance of volume.

Checks. For unit `u`, `Op(W(u,iu)) u = −iu`. Interchanging the windows gives `+iu`.

### 3.3 Hilbert–Schmidt Plancherel theorem

Use `Lp.curryEquiv` to view `K` as `L²(E,H)`. Apply the inverse L² Fourier
isometry to each value via `LinearIsometryEquiv.compLpₗᵢ`, then uncurry (`inverseFourierSnd`).
Identify this isometry with the inverse partial Fourier integral on Schwartz symbols
using the almost-everywhere slice formulas and `Integrable.coeFn_fourierInv_toLp`.

Prove that `(s,t) ↦ ((s+t)/2,s−t)` and its inverse `(q,r) ↦ (q+r/2,q−r/2)`
preserve product volume. Pullback along the first map after the partial inverse
transform gives an isometric equivalence onto the L² kernels. Check it gives `K_a`
of §3.1 for every Schwartz symbol.

Compose with `TauCeti.kernelUnitary` to get a unitary `K ≃ S²(H)` (`weyl_plancherel`). Prove its underlying
operator is exactly `Op(a)` by §3.1, uniqueness of kernel operators and Schwartz density.
In particular every Hilbert–Schmidt operator has a unique L² symbol and
`‖Op(a)‖_S² = ‖a‖₂`. Compare Luef–Skrettingland,
§2.6.2, pp. 7–8, where the integrated representation uses the symplectic Fourier transform
of the Weyl symbol.

*Needs:* §3.1; Mathlib `Lp.fourierTransformₗᵢ`, change of variables and Schwartz density; Tau Ceti `Lp.curryEquiv`, `LinearIsometryEquiv.compLpₗᵢ`, `Integrable.coeFn_fourierInv_toLp`, `Lp.compMeasurePreservingₗᵢEquiv` and `TauCeti.kernelUnitary`.

Checks. The kernel attached to `W(u,v)` is `u(s) conj(v(t))` almost everywhere.

## Layer 4: Localization and concentration

### 4.1 Mixed windows and bounded masks

For arbitrary `g,h ∈ H` use `g` for analysis and `h` for synthesis. For complex
`m ∈ L∞(Z)` take `M_m = Lp.multiplicationOperator m` on `K`. Its action is
multiplication almost everywhere, its adjoint multiplies by `conj m`, and
`‖M_m‖ = ‖m‖∞`. Define `L_m^{g,h} = A_h* M_m A_g` and prove for all `k,f ∈ H`

    ⟨k, L_m^{g,h} f⟩ = ∫ m(z) V_g f(z) conj(V_h k(z)) dz,
    ‖L_m^{g,h}‖ ≤ ‖m‖∞ ‖g‖₂ ‖h‖₂.

The predicate `IsLocalization` on `g,h,m,T` asserts the weak identity with operator `T`. The theorem
`localization` gives this identity and the bound for the compression. Prove
integrability, linearity in `m,h`, conjugate-linearity in `g`, the adjoint
`L_(conj m)^{h,g}`, and positivity for `g = h` and real nonnegative masks almost
everywhere. See Luef–Skrettingland, §2.7, p. 8, and Abreu–Gröchenig–Romero, (2.14)–(2.15).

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
`S¹(H)` by the trace-norm Bochner integral in `localization_trace`.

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

*Needs:* §§1.1–1.2, §4.1; Mathlib `InnerProductSpace.rankOne` and `ContinuousLinearMap.integral_comp_comm`; Tau Ceti trace-class carrier, `ContinuousLinearMap.nuclearENorm_rankOne`, `ContinuousLinearMap.trace_rankOne` and `TauCeti.traceClassTraceCLM`.

Checks. If `∫ m = 1` and `h = ig` the trace is `i ‖g‖₂²`. A zero window kills the operator.

### 4.4 The Berezin transform

For a unit vector `u ∈ H` and bounded `T` define `B_u T(z) = ⟨π(z)u, T π(z)u⟩`.
Prove continuity, linearity in `T`, the uniform bound `‖T‖` and positivity for positive
operators. For each mask class of §§4.1 and 4.3 prove the pointwise formula `berezin_localization`.

    B_u L_m^{g,h} = m ∗ κ,
    κ(v) = V_g u(−v) conj(V_h u(−v)).

Use the pointwise bound of §1.2 for `κ ∈ L∞` and §1.3 for `κ ∈ L¹` and
`∫ κ = ⟨g,h⟩`. Establish absolute convergence at every point for either mask
class. The reflection follows from covariance of both factors at the same phase point. See Luef–Skrettingland,
Theorem 5.1, p. 16, for the reflected rank-one operator.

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

*Needs:* §1.3, §4.1, §4.3; Mathlib indicator integrals; Tau Ceti `Lp.multiplicationOperator_linftyIndicator`, `ContinuousLinearMap.isCompactOperator_of_nuclearENorm_ne_top`, `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector` and `ContinuousLinearMap.hasSum_inner_apply_trace`.

Checks. A null region gives the zero operator. Every eigenvalue is at most `min(1, |Ω|)`.

### 4.6 Trace defect and the transition eigenvalues

In `concentration_defect` use the operator and eigenbasis of §4.5 for both the trace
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
with its coefficient range in L¹. To prove this range closed (`closed_stft_range`), take
the limit in `H` and identify the L¹ coefficient limit by pointwise convergence and
an almost-everywhere convergent subsequence. Use the L² formulation in
Abreu–Gröchenig–Romero, (5.1), p. 22. Compare Faulhuber, Theorem 8.17 and Definition
8.18, pp. 112–114, at `p = q = 1`.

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
The scope here is continuous Euclidean analysis, localization with a pair of windows and the
modulation space `M¹ = S₀`. General modulation spaces, lattice frame theory, mixed-state
localization and general operator convolutions are outside this roadmap.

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
The pinned signatures only require the Schrödinger action for these coefficients.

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

## References

- Karlheinz Gröchenig, [*Foundations of Time-Frequency Analysis*, Chapter 3](https://doi.org/10.1007/978-1-4612-0003-1_4), 2001, pp. 37–58. Fourier convention and continuous STFT, orthogonality (Theorem 3.2.1), and inversion.
- Luís Daniel Abreu, Karlheinz Gröchenig, and José Luis Romero, [*Harmonic analysis in phase space and finite Weyl–Heisenberg ensembles*](https://arxiv.org/pdf/1704.03042v3). Coefficients, shift composition, orthogonality, localization, the Weyl correspondence and the trace-class estimate.
- Luís Daniel Abreu, Karlheinz Gröchenig and José Luis Romero, [*On accumulated spectrograms*](https://arxiv.org/pdf/1404.7713v2), Lemma 2.1. Traces for compact regions.
- Markus Faulhuber, [*Time-Frequency Analysis*, lecture notes](https://arxiv.org/pdf/2204.01596v1), Chapters 3, 7 and 8. Ambiguity, Wigner, symplectic Fourier transform, Feichtinger’s algebra and Wiener amalgams.
- Franz Luef and Eirik Skrettingland, [*Convolutions for localization operators*](https://arxiv.org/pdf/1705.03253v2), §§2–3 and 5–6. Weyl quantization, mixed windows and Berezin transforms.
- Mads S. Jakobsen, [*On a (no longer) new Segal algebra*](https://arxiv.org/pdf/1608.04566v2), §§4–5. Equivalent norms, embeddings, operations and invariances of Feichtinger’s algebra.
