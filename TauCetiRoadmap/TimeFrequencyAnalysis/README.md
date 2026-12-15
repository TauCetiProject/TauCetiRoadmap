# Roadmap: Euclidean time-frequency analysis

**Summary.** The short-time Fourier transform measures how a signal overlaps a translated
and modulated window. For square-integrable signals and windows, these measurements preserve
inner products up to the window pairing. The same data describe operators in two ways.
A square-integrable phase-space symbol determines a unique Hilbert–Schmidt operator by
Weyl quantization. A mask on the measurements gives a localization operator. For a unit
window and a measurable region of finite volume, the latter is a positive contraction
whose trace is the volume. Its trace defect bounds how many eigenvalues lie away from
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

### 1.1 Euclidean time-frequency shifts

Define `shift` as a complex-linear isometry on `H` by evaluating the polarized Schrödinger
representation at additive extension coordinates `(0, −x, ω)`, using the real inner-product pairing
and positive Fourier character. The representative formula `coeFn_shift` gives
`π(x, ω) f(t) = e(t·ω) f(t − x)` almost everywhere. Establish the identity law
`shift_zero_apply`, strong continuity (`continuous_shift`) for
each fixed signal, and the product rule `shift_shift` (Abreu–Gröchenig–Romero, (2.2)).

    π(x, ω) π(y, η) = e(−x·η) π(x + y, ω + η).

*Needs:* Mathlib `Real.fourierChar` and `innerₗ`; Tau Ceti `TauCeti.trivialMulDistribMulAction`, `LinearMap.polarizedSchroedingerLp`, `LinearMap.coeFn_polarizedSchroedingerLp`, `LinearMap.norm_polarizedSchroedingerLp_apply`, and `LinearMap.continuous_polarizedSchroedingerLp_apply`.

Checks. The adapter inherits norm preservation by `(shift z).norm_map`. On ℝ,
`π(1, 0) π(0, ¼) = −i π(1, ¼)`. Reversing the order gives `π(1, ¼)`.

### 1.2 Continuous coefficient, Fourier slice, and covariance

Define `stft` by `V_g f(z) = ⟨π(z)g, f⟩_H`. For fixed signals and windows, prove continuity in the
phase point and the bound `|V_g f(z)| ≤ ‖g‖₂ ‖f‖₂`. By `integrable_mul_conj_comp_sub` and
`stft_eq_fourier`, for every fixed position `x`, the function `t ↦ f(t) conj(g(t − x))` is
integrable and its negative-sign Fourier integral at every frequency `ω` equals `V_g f(x, ω)`. Prove
covariance (`stft_shift`, Abreu–Gröchenig–Romero, (2.1) and the display following (2.4)).

    V_g(π(a, b)f)(x, ω) = e(−a·(ω − b)) V_g f(x − a, ω − b).

*Needs:* §1.1; Mathlib `MeasureTheory.L2.inner_def`, `MeasureTheory.L2.integrable_inner`, and `Real.fourier_eq`.

Checks. At zero, `V_g f(0) = ⟨g, f⟩_H`. Replacing the window by `ig` multiplies the coefficient by
`−i`. On ℝ take the indicator signal of `[0, 1]` and indicator window of `[−1, 0]`. Their
coefficient at `(1, ¼)` is `2(1 − i)/π`.

### 1.3 The L² analysis map and mixed-window Moyal

Prove square integrability of the pointwise coefficient for phase-space volume (`memLp_stft`). For
each window construct a bounded complex-linear map `analysis g`, written `A_g : H → K`, whose value
on each signal agrees almost everywhere with its coefficient (`coeFn_analysis`). Prove mixed-window
Moyal (`integral_inner_stft`).

    ∫ conj(V_h k(z)) V_g f(z) dz = ⟨k, f⟩_H ⟨g, h⟩_H.

By `inner_analysis` the left side is `⟨A_h k, A_g f⟩_K`. In particular `‖A_g f‖₂ = ‖g‖₂ ‖f‖₂`,
normalized windows give linear isometries, and the zero window gives the zero map. See Gröchenig,
Theorem 3.2.1, and Abreu–Gröchenig–Romero, (2.3)–(2.4). In translating (2.3), the window pairing
must be conjugated relative to the signal order because the coefficient is conjugate-linear in its
window.

Continuity gives measurability of the coefficient. Choose measurable
representatives of the signal and window. Applying Tonelli and translation invariance to the squared
modulus of their windowed product gives square integrability of that product for **almost every**
shift. On those shifts apply the L¹ ∩ L² Plancherel bridge, then bundle the coefficient with
`MemLp.toLp`. Mixed-window Moyal follows by cross-Plancherel and Fubini.

*Needs:* §1.2; Mathlib `MeasureTheory.MemLp.toLp`, `MeasureTheory.MemLp.coeFn_toLp`, `MeasureTheory.L2.inner_def`, and product integration; Tau Ceti `MeasureTheory.Integrable.memLp_fourier_two`, `MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and `MeasureTheory.Integrable.integral_inner_fourier_fourier`.

Checks. With `h = ig`, the right side acquires a factor of `+i` relative to `h = g`. On ℝ take
`f(t) = g(t) = t^(−1/3)` on `(0, 1)` and zero elsewhere. At shift zero the windowed product is integrable
but its squared modulus has divergent integral.

### 1.4 Weak synthesis and reconstruction

Use the Hilbert adjoint of `analysis g` throughout. For every `F ∈ K` and `k ∈ H`, establish `inner_adjoint_analysis`.

    ⟨k, A_g* F⟩_H = ∫ conj(V_g k(z)) F(z) dz.

This gives a weak formulation of the formal adjoint in Abreu–Gröchenig–Romero, §2.3. The scalar
integrand is integrable by Cauchy–Schwarz. Deduce `adjoint_analysis_analysis`, namely
`A_h* A_g f = ⟨g, h⟩_H f`. Division by a nonzero window pairing reconstructs the signal (`inv_inner_smul_adjoint_analysis_analysis`). With the same nonzero
window, the reconstruction factor is `‖g‖₂⁻²`.

*Needs:* §1.3; Mathlib `ContinuousLinearMap.adjoint`, `ContinuousLinearMap.adjoint_inner_right`, and `MeasureTheory.L2.inner_def`.

Checks. A normalized window gives `A_g* A_g = I`. Taking `h = ig` gives `A_h* A_g f = i ‖g‖₂² f`.
Orthogonal windows give zero composition.

## Layer 2: Ambiguity, Wigner and symplectic Fourier transforms

### 2.1 Centered shifts and cross-ambiguity

For `z = (x, ω)` set `D(z) = e(−x·ω/2) π(z)`. Prove unitarity, `D(z)* = D(−z)`
and `D(z) D(y, η) = e((ω·y − x·η)/2) D(x + y, ω + η)`. For `f,g ∈ H` define the
cross-ambiguity function `A(f,g)(z) = ⟨D(z)g, f⟩`. Distinguish this function from
the analysis operator `A_g`. Establish the two formulas

    A(f,g)(x, ω) = e(x·ω/2) V_g f(x, ω)
                 = ∫ f(t + x/2) conj(g(t − x/2)) e(−t·ω) dt.

Prove absolute integrability of each slice, continuity, sesquilinearity (linear in `f`),
`A(g,f)(z) = conj(A(f,g)(−z))`, membership in `K` and the mixed identity
`⟨A(k,h), A(f,g)⟩ = ⟨k,f⟩ ⟨g,h⟩`. See Faulhuber, Definition 3.2, p. 25.

*Needs:* §§1.1–1.3; Mathlib translation invariance of volume.

Checks. `A(f,f)(0) = ‖f‖₂²`. The indicator example in §1.2 gives `A(f,g)(1, ¼) = 2√2/π`.

### 2.2 Cross-Wigner distribution and Schwartz regularity

Define parity `Pg(t) = g(−t)` as an isometric involution of `H`. For `f,g ∈ H` define
the cross-Wigner distribution and prove the change of variables in Faulhuber, Definition
3.5 and Lemma 3.6, p. 31.

    W(f,g)(q,p) = ∫ f(q + t/2) conj(g(q − t/2)) e(−t·p) dt
                = 2^d e(2q·p) V_(Pg) f(2q,2p).

For each `q` prove absolute integrability and independence of representatives. Prove
continuity, sesquilinearity, the bound `2^d ‖f‖₂ ‖g‖₂`, membership in `K`,
`W(g,f) = conj(W(f,g))` and simultaneous covariance

    W(π(z)f, π(z)g)(w) = W(f,g)(w − z).

For Schwartz inputs prove that the STFT, ambiguity function and Wigner distribution
are Schwartz on phase space. Build their two-variable Schwartz products, pull back by
the respective invertible linear changes of variables and Fourier transform the second
variable. Identify these Schwartz functions pointwise with the coefficients above.

*Needs:* §§1.1–1.3, §2.1; Mathlib Schwartz maps and linear change of variables; Tau Ceti `SchwartzMap.partialFourierSndCLE`.

Checks. For even `g`, `W(g,g)(0,0) = 2^d ‖g‖₂²`. For odd `g` the sign reverses.

### 2.3 Symplectic Fourier duality and Wigner orthogonality

Set `σ((x,ω),(y,η)) = ω·y − x·η`. On `L¹(Z)` define

    Fσ a(z) = ∫ a(w) e(−σ(z,w)) dw = â(ω,−x).

Construct the unitary involution on `K`, prove agreement almost everywhere on `L¹ ∩ K`
and prove that Schwartz space is preserved. Translation by `u` gives the multiplier
`e(−σ(z,u))`. Faulhuber, Definition 7.11 and Proposition 7.12, pp. 78–79, writes the
form with the opposite sign and the arguments reversed in the integral.

Prove `Fσ W(f,g) = A(f,g)` and its inverse pointwise for Schwartz inputs by partial
Fourier inversion. Extend by density to identities in `K` for arbitrary `f,g ∈ H`,
using the dilation formula of §2.2 for L² continuity. Deduce

    ⟨W(k,h), W(f,g)⟩_K = ⟨k,f⟩_H ⟨g,h⟩_H.

*Needs:* §§2.1–2.2; Mathlib L² Fourier isometry, inversion and Schwartz density; Tau Ceti L¹/L² Fourier agreement.

Checks. On the line, translating a Schwartz function by `(1,0)` multiplies its
transform at `(0,¼)` by `−i`. Involutivity alone would allow either sign.

## Layer 3: Weyl quantization

### 3.1 The weak Weyl correspondence

For `a ∈ K` construct the unique bounded operator `Op(a)` determined for all `k,f ∈ H` by

    ⟨k, Op(a) f⟩_H = ⟨W(k,f), a⟩_K = ∫ a(z) W(f,k)(z) dz.

Prove absolute integrability, complex linearity in `a`, `‖Op(a)‖ ≤ ‖a‖₂` and
`Op(a)* = Op(conj a)`. For Schwartz symbols identify its action on Schwartz signals
almost everywhere with `f ↦ ∫ K_a(s,t) f(t) dt`, where

    K_a(s,t) = ∫ a((s+t)/2, p) e((s−t)·p) dp.

Prove the kernel is Schwartz and justify the exchanges of integrals. See
Luef–Skrettingland, §2.6.1, p. 7, with the inner-product arguments reversed.

*Needs:* §§2.2–2.3; Mathlib Hilbert space Riesz representation and Fubini; Tau Ceti partial Fourier inversion on Schwartz functions.

### 3.2 Rank-one operators and translations

Write `R(u,v) f = ⟨v,f⟩ u` for Mathlib’s `InnerProductSpace.rankOne ℂ u v`.
Use mixed Wigner orthogonality to prove `Op(W(u,v)) = R(u,v)` for all `u,v ∈ H`.
Prove `Op(T_z a) = π(z) Op(a) π(z)*` for `a ∈ K` using covariance and deduce
`Op(T_z W(u,v)) = R(π(z)u, π(z)v)`. See Luef–Skrettingland, Lemma 3.2, p. 9,
for the translation rule.

*Needs:* §1.1, §§2.2–2.3, §3.1; Mathlib rank-one operators.

Checks. For unit `u`, `Op(W(u,iu)) u = −iu`. Interchanging the windows gives `+iu`.

### 3.3 Hilbert–Schmidt Plancherel theorem

Extend `a ↦ K_a` to a complex-linear isometric equivalence from `K` onto
`L²(E × E, ℂ)` in kernel coordinates. Prove the norm identity by fibrewise Plancherel
and Fubini on Schwartz inputs. The map `(s,t) ↦ ((s+t)/2,s−t)` has absolute determinant
one. Construct the inverse on Schwartz kernels by evaluating at `(q+r/2,q−r/2)` and
Fourier transforming in `r`. Extend both maps by density and prove they are inverses.

Compose with `TauCeti.kernelUnitary` to get a unitary `K ≃ S²(H)`. Prove its underlying
operator is exactly `Op(a)` by §3.1 and continuity. In particular every Hilbert–Schmidt
operator has a unique L² symbol and `‖Op(a)‖_S² = ‖a‖₂`. Compare Luef–Skrettingland,
§2.6.2, pp. 7–8, where the integrated representation uses the symplectic Fourier transform
of the Weyl symbol.

*Needs:* §3.1; Mathlib change of variables, Plancherel and extension by density; Tau Ceti `TauCeti.kernelUnitary` and the continuous inclusion of `S²` into bounded operators.

Checks. The kernel attached to `W(u,v)` is `u(s) conj(v(t))` almost everywhere.

## Layer 4: Localization and concentration

### 4.1 Mixed windows and bounded masks

For arbitrary `g,h ∈ H` use `g` for analysis and `h` for synthesis. For complex
`m ∈ L∞(Z)` construct multiplication `M_m` on `K` with its almost-everywhere formula,
adjoint and norm bound. Define `L_m^{g,h} = A_h* M_m A_g`. Prove for all `k,f ∈ H`

    ⟨k, L_m^{g,h} f⟩ = ∫ m(z) V_g f(z) conj(V_h k(z)) dz,
    ‖L_m^{g,h}‖ ≤ ‖m‖∞ ‖g‖₂ ‖h‖₂.

Prove integrability, linearity in `m,h`, conjugate-linearity in `g`, the adjoint
`L_(conj m)^{h,g}`, and positivity for `g = h` and real nonnegative masks almost
everywhere. See Luef–Skrettingland, §2.7, p. 8, and Abreu–Gröchenig–Romero, (2.14)–(2.15).

*Needs:* §§1.3–1.4; Mathlib `ContinuousLinearMap.holderL` and adjoints.

Checks. The constant mask one gives `⟨g,h⟩ I`, including zero for orthogonal windows.

### 4.2 The Weyl symbol

For Schwartz masks on `Z` and Schwartz windows on `E`, prove

    L_m^{g,h} = Op(m ∗ W(h,g)).

Show that ordinary convolution here is Schwartz. Pair with test signals, justify Fubini
using `‖m‖₁` and Cauchy–Schwarz for the two Wigner factors, and apply the translated
rank-one formula. Obtain equality on all of `H`. Compare Abreu–Gröchenig–Romero, (2.18),
for the same window, and Luef–Skrettingland, Corollary 6.4.1, p. 21, in transformed coordinates.

*Needs:* §2.2, §§3.1–3.2, §4.1; Mathlib Fubini and Schwartz convolution.

Checks. With `h = ig` the symbol is `i (m ∗ W(g,g))`.

### 4.3 Integrable masks, the rank-one integral and trace

For `m ∈ L¹(Z, ℂ)` and `g,h ∈ H` construct a bounded linear map of the mask into
`S¹(H)` by the trace-norm Bochner integral

    L_m^{g,h} = ∫ m(z) R(π(z)h, π(z)g) dz,
    ‖L_m^{g,h}‖_S¹ ≤ ‖m‖₁ ‖g‖₂ ‖h‖₂,
    tr L_m^{g,h} = ⟨g,h⟩ ∫ m(z) dz.

Here `R(u,v) f = ⟨v,f⟩ u`. Establish continuity of the rank-one orbit in trace norm
using `‖R(u,v)‖_S¹ = ‖u‖₂ ‖v‖₂`, then integrability and independence of the mask
representative. Pass the trace and matrix entries through the integral. Prove the weak
formula of §4.1 using the pointwise bound on each STFT, and agreement in bounded
operators for a common representative in `L¹ ∩ L∞`. See Luef–Skrettingland,
Theorem 5.1 and Proposition 5.2, pp. 16–17, and Abreu–Gröchenig–Romero, (2.16).

*Needs:* §§1.1–1.2, §4.1; Mathlib rank-one operators and Bochner integration; Tau Ceti trace-class norm, completeness, inclusion, `ContinuousLinearMap.trace_rankOne` and `TauCeti.traceClassTraceCLM`.

Checks. If `∫ m = 1` and `h = ig` the trace is `i ‖g‖₂²`. A zero window kills the operator.

### 4.4 The Berezin transform

For a unit vector `u ∈ H` and bounded `T` define `B_u T(z) = ⟨π(z)u, T π(z)u⟩`.
Prove continuity, linearity in `T`, the uniform bound `‖T‖` and positivity for positive
operators. For each mask class of §§4.1 and 4.3 prove pointwise

    B_u L_m^{g,h} = m ∗ K,
    K(v) = V_g u(−v) conj(V_h u(−v)).

Prove `K ∈ L¹ ∩ L∞` and `∫ K = ⟨g,h⟩` by Moyal. The reflection follows from
covariance of both factors at the same phase point. See Luef–Skrettingland,
Theorem 5.1, p. 16, for the reflected rank-one operator.

*Needs:* §§1.1–1.3, §4.1, §4.3; Mathlib convolution and Cauchy–Schwarz.

Checks. For `u = g = h`, the kernel is the even probability density `|V_g g|²`.
For `h = ig` it is `i |V_g u(−·)|²`.

### 4.5 Concentration on finite-volume regions

Let `Ω ⊆ Z` be measurable with finite volume and `‖g‖₂ = 1`. For `T = L_{1_Ω}^{g,g}`
prove compactness, `0 ≤ T ≤ I`, `tr T = |Ω|` and

    ⟨f,Tf⟩ = ∫_Ω |V_g f(z)|² dz.

Construct a Hilbert basis of eigenvectors, including a basis of the kernel, with real
eigenvalues `λ_j ∈ [0,1]` repeated according to multiplicity. Prove `Σ_j λ_j = |Ω|`.
For a unit eigenvector, its eigenvalue is exactly the fraction of STFT energy in `Ω`.
Compare Abreu–Gröchenig–Romero, §2.5 and (3.1)–(3.2), pp. 16–18.
The spectral argument uses only measurability and finite volume, so no perimeter or
interior assumption from their ensemble construction enters.

*Needs:* §1.3, §4.1, §4.3; Mathlib indicator integrals; Tau Ceti compactness of trace-class maps, `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector` and `ContinuousLinearMap.trace_eq_tsum_inner_apply`.

Checks. A null region gives the zero operator. Every eigenvalue is at most `min(1, |Ω|)`.

### 4.6 Trace defect and the transition eigenvalues

Under the hypotheses of §4.5 prove that `T²` is trace class. Compose the rank-one integral
with `T` and take the trace to get `tr(T²) = ∫_Ω B_g T(z) dz`. Deduce the identity

    D = Re tr(T − T²) = Σ_j λ_j (1 − λ_j)
      = ∫_{z ∈ Ω} ∫_{w ∈ Z ∖ Ω} |V_g g(w − z)|² dw dz.

For real `0 < δ ≤ 1/2` prove that the following count with multiplicity is finite and satisfies

    #{j | δ ≤ λ_j ≤ 1 − δ} ≤ D / (δ (1 − δ)).

Derive the integral by subtracting the inner integral over `Ω` from the full mass one
in §4.4. Each counted index contributes at least `δ (1 − δ)` to the nonnegative
summable family. This gives the estimate even when the region is unbounded. Compare Abreu–Gröchenig–Romero, *On accumulated
spectrograms*, Lemma 2.1, (21)–(22), p. 9, for the two traces on compact sets.
Here the L¹ construction applies to the whole finite-volume class.

*Needs:* §§4.3–4.5; Mathlib nonnegative sums and integration on complements; Tau Ceti trace-class ideal inequality and diagonal trace formula.

Checks. At `δ = 1/2` the bound reads `multiplicity(1/2) ≤ 4D`. A projection has zero defect.

## Layer 5: Feichtinger’s algebra

### 5.1 The Gaussian norm and completeness

Use the unit Gaussian `γ(t) = 2^(d/4) exp(−π‖t‖²)`. Prove it is Schwartz,
`‖γ‖₂ = 1` and `γ̂ = γ`. Define Feichtinger’s algebra as a space of L² classes,
with its own norm and continuous injective linear map into `H`.

    S₀(E) = {f ∈ H | V_γ f ∈ L¹(Z)},      ‖f‖₀ = ∫ |V_γ f(z)| dz.

Prove the norm axioms, `‖f‖₂ ≤ ‖f‖₀`, completeness and the inclusion of every Schwartz
function. For the estimate use `‖V_γ f‖₂² ≤ ‖V_γ f‖∞ ‖V_γ f‖₁`. For completeness take
the limit in `H` and identify the L¹ coefficient limit by pointwise convergence and
an almost-everywhere convergent subsequence. Use the L² formulation in
Abreu–Gröchenig–Romero, (5.1), p. 22. Compare Faulhuber, Theorem 8.17 and Definition
8.18, pp. 112–114, at `p = q = 1`.

*Needs:* §§1.2–1.3, §2.2; Mathlib `fourier_gaussian_innerProductSpace`, Gaussian integration and L¹ convergence; Tau Ceti `SchwartzMap.gaussian`.

Checks. Completing the square gives `|V_γ γ(x,ω)| = exp(−π(‖x‖² + ‖ω‖²)/2)`,
so `‖γ‖₀ = 2^d`.

### 5.2 Change of window and intrinsic membership

For `f,g,h,u ∈ H` with `⟨g,u⟩ ≠ 0`, test `A_u* A_g f` against `π(z)h`.
Use covariance to prove the pointwise inequality

    |⟨g,u⟩| |V_h f(z)| ≤ (|V_g f| ∗ |V_h u|)(z).

Prove `|V_g f(z)| = |V_f g(−z)|`. For `g ∈ S₀(E)` prove the joint estimate
`‖V_g f‖₁ ≤ ‖g‖₀ ‖f‖₀` for `f ∈ S₀(E)`. For every nonzero such `g` prove that
`V_g f ∈ L¹` characterizes membership of `f ∈ H` and that

    ‖g‖₂² ‖f‖₀ ≤ ‖g‖₀ ‖V_g f‖₁    for f ∈ S₀(E).

For arbitrary nonzero `f,g ∈ H`, prove that `V_g f ∈ L¹` iff both inputs are in `S₀`.
Choose `u = π(w)γ` pairing nontrivially with `g` by Moyal and use `h = γ` above.
Exchange the inputs to obtain membership of the window. Deduce for every `f ∈ H`
that `f ∈ S₀` iff `V_f f ∈ L¹`. See Faulhuber, (8.4), p. 111, Lemma 8.19 and Definition 8.20,
p. 114, and Jakobsen, Propositions 4.5 and 4.10, pp. 17 and 19.

*Needs:* §§1.2–1.4, §5.1; Mathlib L¹ convolution inequality.

Checks. `V_0 f = 0` is integrable for every `f ∈ H`. It puts no restriction on `f`.

### 5.3 Isometries, synthesis and minimality

Prove that time-frequency shifts act isometrically and strongly continuously in the
`S₀` norm. Use §1.2 and continuity of translations and character multiplication on L¹.
Prove conjugation, parity and Fourier invariance with equality of norms. For Fourier
invariance establish `|V_γ f̂(x,ω)| = |V_γ f(−ω,x)|` by Plancherel.

For `g ∈ S₀` construct bounded synthesis `L¹(Z) → S₀(E)` by integrating
`F(z) π(z)g` in the `S₀` norm, with operator norm at most `‖g‖₀`. Identify its
image in `H` with `A_g* F` on `L¹ ∩ K` by testing against all signals. For
`g ≠ 0` deduce reconstruction in `S₀` and density of the linear span of its shifts.

    f = ‖g‖₂⁻² ∫ V_g f(z) π(z)g dz,     f ∈ S₀(E).

For `g = γ` conclude Schwartz density. Prove the following minimality result.
Let a complex Banach space `B` embed continuously and injectively into `H`. If
`0 ≠ g ∈ S₀ ∩ B` and its shift orbit is continuous and bounded in `B`, then
`S₀` embeds continuously into `B` by the same integral. This is a Hilbert-space
version of Faulhuber, Theorem 8.22, p. 115, with explicit orbit hypotheses.

*Needs:* §§1.1–1.4, §§5.1–5.2; Mathlib L² Fourier transform, dominated convergence, translation continuity and Bochner integration.

### 5.4 Continuous representatives and the two products

For `f ∈ S₀` evaluate Gaussian synthesis in `C₀(E)` and in `L¹(E)`. Prove
continuity of the Gaussian orbit in both norms, and identify both integrals with
the original L² class by testing against compactly supported continuous functions.
Obtain the unique continuous representative `f₀` and bounds

    f₀(t) = ∫ V_γ f(z) (π(z)γ)(t) dz,
    ‖f₀‖∞ ≤ ‖γ‖∞ ‖f‖₀,       ‖f₀‖₁ ≤ ‖γ‖₁ ‖f‖₀.

Use this representative for evaluation. Construct convolution by `a ∈ L¹(E)` on
`S₀` by integrating translations, prove agreement with ordinary convolution, and
show `‖a ∗ f‖₀ ≤ ‖a‖₁ ‖f‖₀`. Prove Fourier exchange of convolution and pointwise
multiplication. Deduce commutative associative continuous products on `S₀` with

    max(‖f ∗ h‖₀, ‖f h‖₀) ≤ ‖γ‖₁ ‖f‖₀ ‖h‖₀.

Give the submultiplicative norm `‖γ‖₁ ‖·‖₀` for both Banach algebras. See Jakobsen,
Corollary 4.14 and Lemma 4.17, pp. 21–22.

*Needs:* §§5.1–5.3; Mathlib continuous functions vanishing at infinity, Bochner integration, Fubini and the Fourier convolution theorem; Tau Ceti L¹/L² Fourier agreement.

Checks. In positive dimension the constant one is absent since every member is integrable.

### 5.5 Wiener amalgam and sampling

Fix orthonormal coordinates and put `Q = [0,1]^d`. For continuous `u` set
`N(u) = Σ_{k ∈ ℤ^d} sup_{t ∈ Q+k} |u(t)|`, allowing infinity. For the representatives
from §5.4 prove

    N(f₀) + N((f̂)₀) ≤ C_d ‖f‖₀.

First prove a uniform bound on `N(T_x γ)` by Gaussian decay, reducing `x` modulo
`ℤ^d`. Integrate the bound against `|V_γ f|` and apply Fourier invariance. Deduce
bounded sampling into `ℓ¹(ℤ^d)` on every translate of the integer grid, uniformly
in the translate. See Faulhuber, Definition 8.23 and Proposition 8.25, pp. 116–117.

*Needs:* §§5.3–5.4; Mathlib orthonormal bases, Gaussian summability and Tonelli.

### 5.6 Trace-class Weyl operators

Apply §§5.1–5.4 on the Euclidean phase space. For `a ∈ S₀(Z)` prove

    Op(a) ∈ S¹(H),     ‖Op(a)‖_S¹ ≤ C_d ‖a‖₀,     tr Op(a) = ∫ a(z) dz.

For the estimate see Abreu–Gröchenig–Romero, Proposition 5.1, p. 23. Prove also
the trace formula by the following rank-one computation. Use `Φ = W(γ,γ)` as a
Schwartz synthesis window on `Z` and prove `‖Φ‖₂ = 1`. Denote shifts on `Z` by
`π_Z`. For `x,y,b,c ∈ E` put `m = (x+y)/2` and `n = (b+c)/2`. Prove

    W(π(x,b)γ, π(y,c)γ) = e((x−y)·n) π_Z((m,n),(b−c,y−x)) Φ.

Invert this coordinate change. Every shifted atom quantizes to a phased rank-one
operator of trace norm one. Use the rank-one norm formula to prove trace-norm
continuity. Identify the atom trace with its integral by Fourier inversion in the
momentum variable. Integrate against
`V_Φ a` in trace norm. Compare the result in bounded operators with §3.1 applied to
§5.3, obtaining `‖Op(a)‖_S¹ ≤ ‖V_Φ a‖₁`. Pass the trace and the symbol integral
through synthesis to obtain the last identity.

*Needs:* §§2.2–2.3, §§3.1–3.2, §§5.1–5.4; Mathlib Fourier inversion and Bochner integration; Tau Ceti trace-class norm, completeness, inclusion and trace functional.

Checks. `Op(Φ)` is the orthogonal projection onto the unit Gaussian. Its trace and
`∫ Φ` are both one.

## Worked examples

Use the notation of [Suggested.lean](Suggested.lean) with imports
`TauCeti.Analysis.Fourier.STFT.Moyal` and `Mathlib.MeasureTheory.Function.Holder`.
Open `MeasureTheory` and `TauCeti.TimeFrequencyAnalysis` with scoped `ENNReal` notation.
The mixed reconstruction theorem fixes the order of the windows in localization.

    example (g h f : H) :
        (analysis h).adjoint (analysis g f) = inner ℂ g h • f :=
      adjoint_analysis_analysis g h f

    def localization (g h : H) (m : Lp ℂ ∞ (volume : Measure (E × E))) : H →L[ℂ] H :=
      (analysis h).adjoint ∘L
        (ContinuousLinearMap.lsmul ℂ ℂ : ℂ →L[ℂ] ℂ →L[ℂ] ℂ).holderL volume ∞ 2 2 m ∘L
        analysis g

The following form of §5.2 uses any nonzero reference window with integrable
self-coefficient. Apply the intrinsic criterion first to that window, then use norm
equivalence twice.

    theorem integrable_stft_iff (f g γ : H)
        (hf : f ≠ 0) (hg : g ≠ 0) (hγ : γ ≠ 0) (hself : Integrable (stft γ γ)) :
        Integrable (stft g f) ↔ Integrable (stft γ f) ∧ Integrable (stft γ g) := sorry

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
`MemLp.toLp` with the explicit product measure and `ContinuousLinearMap.adjoint`. Use
`ContinuousLinearMap.holderL` for multiplication by an L∞ mask, `InnerProductSpace.rankOne` for the
elementary operator and `SchwartzMap.convolution_apply` for Schwartz convolution.

### From Tau Ceti’s polarized Schrödinger representation

Use `LinearMap.polarizedSchroedingerLp` and its representative, norm and strong-continuity results
in §1.1. Restrict the group law to the Euclidean slice.

### From Tau Ceti’s L¹/L² Fourier theory

Apply `MeasureTheory.Integrable.memLp_fourier_two`,
`MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and
`MeasureTheory.Integrable.integral_inner_fourier_fourier` on the almost-everywhere set of shifts
where the windowed product is L².

Use `MeasureTheory.Integrable.coeFn_fourier_toLp` to identify Fourier transforms on
the intersection. Use `SchwartzMap.partialFourierSndCLE` and its inverse on the
Euclidean product for the Schwartz slices and `SchwartzMap.gaussian` for the window.

### From Tau Ceti’s operator theory

Use `TauCeti.kernelUnitary` with both measures Euclidean volume and scalars ℂ. Its
first kernel variable is the output variable. Use the normed carrier of the trace-class
operator gauge with its inclusion into bounded maps, the ideal inequality and
`nuclearENorm_rankOne`. The continuous trace `TauCeti.traceClassTraceCLM` agrees with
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
