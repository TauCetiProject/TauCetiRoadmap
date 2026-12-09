# Roadmap: certified Fourier approximation

**Summary.** For a function differentiable on a disk and continuous on its
closure, a boundary bound M yields the uniform Taylor remainder
`M(r/ρ)^N/(1-r/ρ)` on the smaller radius-r disk. Existing alias and residual
theorems then supply geometric sample errors and conditional coefficient
enclosures `δ/(1-η)` when the induced-norm defect satisfies η<1. The new
targets are these quantitative transports and explicit complex/real norm
adapters; exact function-space membership and existence are independent inputs.

## Conventions

Write `e(z) = exp(2π i z)`. The period `w` is positive. For `τ = x + iy`,
`q = e(τ/w)` and `|q| = exp(-2π y/w)`. A real scalar shift is written
`e(α τ/w)`; it is never implemented by selecting a branch of `q^α`.
Nonsemisimple translation expansions with polynomial factors in τ multiplying shifted exponentials require the separate logarithmic-expansion supplier; these scalar real-shift estimates assume the displayed factorization.

Let ρ>0 and assume `DiffContOnCl ℂ H (Metric.ball 0 ρ)`: H is complex
differentiable on the open disk and continuous on its closure. Write
`a_n=iteratedDeriv n H 0/n!`, as in DLMF (1.9.48), and supply M≥0 bounding
|H| on the radius-ρ sphere. Cauchy's formula for derivatives, DLMF
(1.9.31), gives the coefficient estimate; the native
`Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le` yields
`|a_n|≤Mρ^(-n)` after division by the positive factorial. The native
`DiffContOnCl.hasFPowerSeriesOnBall` identifies the Cauchy power series
with H inside the disk. Under the stronger closed-disk differentiability
hypothesis, `DifferentiableOn.hasFPowerSeriesOnBall` supplies the same
identification. A holomorphic neighborhood of the closed disk is a
sufficient stronger hypothesis, not a requirement of this estimate.

For finite complex vectors use `|v|∞ = max_j |v_j|`, with the empty maximum
equal to zero. For complex matrices use the induced row norm
`|A|∞ = max_i Σ_j |A_ij|`. This is distinct from the entrywise maximum norm
and from the Euclidean operator norm.

## Layer 1: period integrals and disk tails

### 1.1 Normalized coefficient bounds

For an interval-integrable complex function `g` on `[0,w]`, set
`c_n = w⁻¹ ∫₀ʷ g(x) e(-nx/w) dx`, for `n ∈ ℤ`. Prove

`|c_n| ≤ w⁻¹ ∫₀ʷ |g(x)| dx`.

An almost-everywhere bound `|g(x)|≤B`, B≥0, gives `|c_n|≤B` through
this L¹ estimate. Identify c_n with `AddCircle.fourierCoeffOn` at endpoints
0,w via `AddCircle.fourierCoeffOn_eq_integral`, retaining the normalization
of DLMF §1.8(i). The L¹ and AE statements are the new adapters.

For a pointwise bound on `(0,w]`, directly consume the already native
`TauCeti.norm_fourierCoeffOn_le`; do not prove it again. A continuous function
on the compact interval admits a finite bound. A proposed rational B still
requires a proof that it bounds the actual function.

*Needs:* Mathlib interval integration and norm-of-integral inequality;
`AddCircle.fourierCoeffOn_eq_integral`; `TauCeti.norm_fourierCoeffOn_le` for
the pointwise specialization.

**Check.** For `g(x)=e(x/w)` with w>0, the negative-exponent convention gives
`c_1=w⁻¹∫₀ʷ1 dx=1`, attaining B=1. Reversing the exponent gives
`w⁻¹∫₀ʷe(2x/w) dx=0`, detecting the sign error.

### 1.2 Uniform geometric truncation

For `H,a,ρ,M` as above and `0 ≤ r < ρ`, put `t = r/ρ`. For every integer
`N ≥ 0` and every `|q| ≤ r`, prove

`|H(q) - Σ_{0≤n<N} a_n q^n| ≤ M t^N/(1-t)`.

Use the convention `t^0 = 1`, including `t = 0`; the bound is deliberately
coarse for `N = 0`. For `N > 0` and `r = 0` the remainder vanishes.
Prove absolute convergence at each point and uniform convergence on `|q| ≤ r`
by the geometric majorant. On every compact subset of `|q| < ρ`, convergence
is normal, meaning that the series of suprema of term norms is summable.
The same argument for `n a_n q^(n-1)` gives normally convergent differentiated
series on a smaller closed disk. For `N ≥ 1`, its remainder after differentiating
the first `N` terms is bounded by
`(M/ρ)[N t^(N-1)/(1-t) + t^N/(1-t)^2]` on `|q| ≤ r`.
Derive this bound from the differentiated geometric majorant, rather than
inferring it from uniform convergence of the undifferentiated series.

*Needs:* `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`; Mathlib Cauchy/Taylor identities, norm-of-sum inequalities and geometric-series summation.

### 1.3 Shift and finite principal part

Assume `f(τ) = e(ατ/w) H(e(τ/w))`, with `α ∈ ℝ`, on the strip
`y₀ ≤ Im τ ≤ y₁`, where `0 < y₀ ≤ y₁` and `r = exp(-2πy₀/w) < ρ`.
Put `Cα = exp(max(-2παy₀/w,-2παy₁/w))`. Prove the uniform tail bound
`Cα M (r/ρ)^N/(1-r/ρ)` after the first `N` terms. For `α ≥ 0` this factor
is `exp(-2παy₀/w)`. A finite principal part is supplied exactly and subtracted
before applying the disk estimate; no bound on omitted negative coefficients
is silently assumed. The closed rectangle `0≤Re τ≤w`, `y₀≤Im τ≤y₁` is compact; the modulus of the displayed shifted factor is w-periodic in Re τ, so its bound extends to other real periods; the whole unbounded
upper half-plane is not compact, and negative shifts require a separate bound
there.

The factorization is a hypothesis, or an output consumed from an exact expansion theorem.

*Needs:* §1.2; Mathlib complex exponential modulus identity.

## Layer 2: coefficient extraction from perturbed samples

### 2.1 Geometric alias-error bound for disk series

Take `N >= 1`, `0 < r < rho`, `zeta=e(1/N)` and samples
`g_j=H(r*zeta^j)`, for `0 <= j < N`. Set
`d_k=N^-1 sum_j g_j*zeta^(-j*k)`, with `0 <= k < N`.
Use the period-2pi function `f(x)=H(r*exp(i*x))` and the unit-disc
rescaling `H_r(z)=H(r*z)`. Since r<rho, H_r is holomorphic on the unit
disc and continuous on its closure. The native boundary-coefficient theorems
give `c_n(f)=a_n*r^n` for n>=0 and `c_n(f)=0` for n<0, after the explicit
AddCircle/interval coefficient conversion. Cauchy's estimate and r/rho<1
prove absolute summability of these coefficients.

Consume FastAndNonequispacedFourierTransforms §5.1's owned
`hasSum_sampleDFT_and_norm_sub_le`. Its normalization gives
`sampleDFT N f k=d_k`; with 0<=k<N, every k+ell*N for ell<0 is negative.
The supplied identity and alias-sum error therefore specialize to

`d_k=sum_(ell>=0) a_(k+ell*N)*r^(k+ell*N)`,

`norm(d_k-a_k*r^k) <= sum_(ell>=1) norm(a_(k+ell*N))*r^(k+ell*N)`.

The new target is the geometric estimate of this existing error sum:

`norm(d_k-a_k*r^k) <= M*(r/rho)^(k+N)/(1-(r/rho)^N)`.

Prove it by Cauchy's coefficient bound followed by summing the geometric
sequence with ratio (r/rho)^N<1. Do not reprove the generic alias identity,
alias-sum inequality or DFT orthogonality in this roadmap.

*Needs:* §1.2 and Cauchy's coefficient estimate;
FastAndNonequispacedFourierTransforms §5.1;
TauCeti `DiffContOnCl.fourierCoeffOn_circleMap_eq_of_hasSum` and
`DiffContOnCl.fourierCoeff_comp_toCircle_eq_zero`, including unit-disc
rescaling and AddCircle coefficient conversion;
SamplingAndDiscreteFourierAnalysis Conventions for the unnormalized negative-
exponent DFT and its explicit N⁻¹ transport, and Mathlib `ZMod.dft_apply` for that normalization;
finite integer/natural reindexing and geometric-series summation.

### 2.2 Perturbed samples

If approximate samples satisfy `|g̃_j-g_j| ≤ ε_j`, with `ε_j ≥ 0`, define
`d̃_k` using the same normalized DFT and prove

`|a_k - r^(-k)d̃_k| ≤ r^(-k) [N⁻¹ Σ_j ε_j + M (r/ρ)^(k+N)/(1-(r/ρ)^N)]`.

*Needs:* §2.1; finite norm-of-sum inequalities.

### 2.3 Shifted sample transport

For shifted functions at `τ_j = wj/N + iy`, first form the exact demodulated
samples `g_j = e(-ατ_j/w) f(τ_j)`, so `r = exp(-2πy/w)`. Transport sample
errors through this multiplier using its explicit modulus. This includes the
height factor: for real α, `|g̃_j-g_j| ≤ exp(2παy/w)|f̃(τ_j)-f(τ_j)|`. The real phase alone does not account for this amplification.

*Needs:* §§1.3, 2.2; Mathlib complex exponential modulus.

## Layer 3: complex norm transport and conditional coordinates

### 3.1 Realification with explicit constants

Use the native `Matrix.realify`. For A=X+iY its existing block matrix is
`Aᴿ=[[X,-Y],[Y,X]]` on the corresponding sum indices. Consume
`Matrix.realify_mul`, `Matrix.realify_one`, `Matrix.realify_add` and
`Matrix.realifyAlgHom`. Their construction and multiplicativity are already
proved. The remaining targets are the full matrix-vector adapter for
`vᴿ=(Re v,Im v)` and the explicit induced-norm comparisons:

`|vᴿ|∞≤|v|∞≤√2|vᴿ|∞`,

`|A|∞≤|Aᴿ|∞=max_i Σ_j(|X_ij|+|Y_ij|)≤√2|A|∞`.

Use finite scalar norm inequalities and the native block formula. The native
`dotProduct_realify_mulVec` is a quadratic-form identity, not this entire
vector adapter. Neither an entrywise maximum nor a Euclidean operator norm
may replace the induced row-sum norm. Empty index types are included.

*Needs:* native `Matrix.realify` and its named algebra laws; Mathlib complex
real/imaginary norm inequalities and finite sums; induced infinity norms.

**Check.** A row with two unit entries has row-sum norm 2, even though its
entrywise maximum is 1.

### 3.2 Perturbation inputs and coefficient enclosure

For a square complex system let an exact vector c satisfy Ac=b. The same
perturbation-and-enclosure statement holds over every normed field and is
stated in that generality in `Suggested.lean`; ℂ is the case used here.
The vector and matrix norms retain their sup and induced row-sum conventions. Supply
exact approximations A₀,b₀,R,c̃ and nonnegative bounds a,β,η₀,δ₀,s in the
complex infinity vector and induced row-sum matrix norms:

`|A-A₀|∞≤a`, `|b-b₀|∞≤β`, `|I-RA₀|∞≤η₀`,
`|R(b₀-A₀c̃)|∞≤δ₀`, `|R|∞≤s`.

Put `η=η₀+sa`, `δ=δ₀+s(β+a|c̃|∞)`. Triangle and product bounds give
`|I-RA|∞≤η` and `|R(b-Ac̃)|∞≤δ` without any contraction assumption.
If additionally η<1, the native
`Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one` gives

`|c-c̃|∞≤δ/(1-η)`.

Equivalently use `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` for the
unique finite-system solution A⁻¹b. Both native theorems apply directly over
ℂ with `open scoped Matrix.Norms.Operator`; this complex disk radius needs
no √2. Rump Theorem 10.2, p.339, is the residual principle cited by
IntervalArithmeticAndVerifiedEnclosures §5.1; its matrix norm must be
compatible with the vector norm.

Alternatively real rational data may enclose A.realify in ordinary real
coordinate norms. That route has its own η_R,δ_R and real/imaginary errors
`δ_R/(1-η_R)`; §3.1 then gives a complex disk radius
`√2 δ_R/(1-η_R)`. These realified and complex certificate data are not
interchangeable. Analytic a,β bounds require Layers 1–2 or independently
proved input enclosures, not a nominal floating-point residual.

Both conclusions transport an already exact equation. Unique solvability
of the finite square system does not prove that its solution is a holomorphic
function with prescribed transformation laws.

*Needs:* native `TauCeti/Analysis/Matrix/ApproximateInverse.lean` and the two
named residual theorems; induced-norm triangle/product inequalities;
§3.1 only for the optional realified route.

**Check.** If η≥1, the strict enclosure hypothesis fails and no enclosure or
singularity conclusion follows. In positive dimension A=0 cannot have actual
defect <1; the empty finite system is a separate trivial case.

### 3.3 Injectivity, dimension, and existence are separate outputs

Let `V` be an independently defined complex vector space of functions, `S`
a linear finite coefficient or sample map, and `u₁,…,u_m ∈ V` an exact family.
If `S : V →ₗ[ℂ] ℂ^d` is injective, consume `FiniteDimensional.of_injective` and `LinearMap.finrank_le_finrank_of_injective` to obtain `FiniteDimensional ℂ V` and `finrank ℂ V≤d`. These are native linear-algebra consequences; the global contraction and family comparison below are the new adapters.
For the family choose m specified linear functionals, for example m selected rows of S; their values on `u₁,…,u_m` form the exact m-by-m matrix. An injective square evaluation matrix proves linear independence
of that family. It does not prove that the family spans `V` unless the
dimension upper bound `finrank ℂ V ≤ m` is independently supplied.

Equip `V` with a `NormedAddCommGroup` and `NormedSpace ℂ V`. For linear maps `S : V →ₗ[ℂ] ℂ^d` and `R : ℂ^d →ₗ[ℂ] V`, if `R` satisfies a proved norm estimate
`|v-R(Sv)| ≤ η|v|` on all `v ∈ V`, `0 ≤ η < 1`, prove injectivity of `S`
by applying the inequality to its kernel. This is an elementary cancellation
argument; a finite matrix estimate only on the candidate span is insufficient
for this hypothesis on the whole space.

Existence or membership of `u_j` must come from its exact construction. No
finite Fourier truncation or approximately satisfied transformation equation
certifies membership. To assert a spanning family, supply membership, the
dimension bound, and independence explicitly.

*Needs:* Mathlib finite-dimensional linear algebra, including `FiniteDimensional.of_injective` and `LinearMap.finrank_le_finrank_of_injective`; §3.2 for a certified square family matrix; the stated normed-space and global contraction hypotheses for reconstruction.

## Dependency DAG and checks

Build 1.1 from interval integration, and 1.2 from Cauchy/Taylor and geometric
series. Then `1.2 → 1.3` and `native boundary coefficients + 1.2 + FastAndNonequispacedFourierTransforms §5.1 → 2.1 → 2.2 → 2.3`. Independently
build native-realification norm adapters in 3.1. Native approximate inverse plus perturbation inputs feeds direct-complex 3.2 independently of 3.1; only the realified alternative consumes 3.1.
Layers 1–2 can supply the analytic perturbation inputs to 3.2. Section 3.3
consumes exact linear algebra and a separately proved injectivity hypothesis;
no existence or dimension assertion is fed back into an analytic estimate.

- `H(q)=1/(1-q)`, `ρ=1/2`, `r=1/4`, `M=2`: the geometric tail bound is
  `4·2^(-N)`. The exact tail is `(1/4)^N/(1-1/4)`. Here `H` is analytic on
  a neighborhood of the closed `ρ` disk.
- For `H(q)=q^N`, `N` equispaced samples confuse its constant DFT mode with
  `r^N`; the Layer 2 alias correction records this error. The claim that a
  finite DFT recovers all coefficients exactly fails.
- Consume the exact native level-one `E₄` and `Δ` objects for examples, whose
  first coefficients are `E₄=1+240q+2160q²+…` and `Δ=q-24q²+252q³+…`.
  A proved bound on a chosen `ρ` circle remains required for numerical
  tail estimates. The identity `Δ=η²⁴` must be supplied by the exact eta-product
  theorem before using an eta-product evaluator; numerical agreement is not
  the identity. Other eta powers require their own exact multiplier and weight
  hypotheses and are not assumed to be native integral-weight scalar forms.
- `ModularForm.linearIndepOn_E₄_pow_mul_discriminant_pow` gives independence
  for every integer weight k. Only
  `ModularForm.existsUnique_finsupp_E₄_discriminant` assumes `4∣k` to supply
  the unique expansion of every level-one form of that weight. These native
  examples are independent of the numerical bounds.
- `A₀=I`, R=I, a=η₀=0 gives the residual enclosure directly. If η≥1,
  the strict hypothesis fails; it does not conclude singularity.

- Duplicate candidate columns fail independence. Too few samples or a rank
  deficit cannot certify a spanning family. A nonzero analytic function
  `q^N` sharing the first `N` coefficients with zero is a negative control
  against inferring global equality from finite truncation alone.

## Supplier contracts and scope

| Supplier | Exact contract consumed here | Boundary |
| --- | --- | --- |
| Mathlib `Analysis/Fourier/AddCircle.lean`, as recorded in SamplingAndDiscreteFourierAnalysis's supplier contracts | `AddCircle.fourierCoeffOn`, the normalized period integral; Fourier series convergence in `L²` | `L²` convergence alone gives neither pointwise nor uniform tail bounds |
| Mathlib `Analysis/Fourier/ZMod.lean`, as recorded in that same roadmap | `ZMod.dft_apply`, with the negative-exponent unnormalized DFT | Generic DFT inversion/orthogonality remains with its existing owner |
| SamplingAndDiscreteFourierAnalysis, Conventions | Negative-exponent native DFT convention and the explicit N⁻¹ normalization | Parseval/inversion is not a prerequisite of the geometric alias bound |
| FastAndNonequispacedFourierTransforms §5.1 | Owned alias identity and alias-sum error for continuous 2π-periodic functions with absolutely summable coefficients | Only the Cauchy/geometric error specialization is new here; the supplier is an existing roadmap target |
| TauCeti `Analysis/Complex/PowerSeries/FourierCoeff.lean` | Native unit-disc coefficient identity and negative-frequency vanishing | Exact rescaling and AddCircle coefficient conversion precede the alias supplier |
| TauCeti FourierCoeffOn, Matrix/Realify and Matrix/ApproximateInverse | Native pointwise coefficient bound, realification algebra and induced-norm residual-inverse theorems; `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` is the square NormedField statement, while `Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one` permits a SeminormedRing | New targets only transport their analytic/numerical inputs and norms |
| IntervalArithmeticAndVerifiedEnclosures §5.1 | Residual bounds for `A,R : E →L[ℝ] E` on a finite-dimensional real normed space in the induced operator norm, and the matrix specialization in the largest absolute row-sum norm: a defect below one gives invertibility and the corresponding residual error bound | Generic residual, Neumann, interval arithmetic and interval-family theorems retain that owner; normed-field matrix generality is supplied by the native Tau Ceti declaration named in §3.2 |
| QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | Consumer context: sources for independently supplied §1.3 factorization; not prerequisites of this scalar estimate | No automorphic carrier or logarithmic Fourier decomposition is redefined here |
| ModularFormsPartII §7.3 | Consumer context: independently established semisimple carrier; not a prerequisite of this scalar estimate | Carrier membership and spanning are independent of numerical estimates |

This roadmap owns quantitative disk tails, the geometric disk-series alias bound, finite complex norm/matrix-vector transport and conditional coordinate estimates. Alias identities remain with FastAndNonequispacedFourierTransforms §5.1; realification and its algebra laws remain native. Generic DFT, interval arithmetic and residual-invertibility theorems remain with their supplier roadmaps.

## References

- [NIST DLMF §1.8](https://dlmf.nist.gov/1.8), Fourier series, for normalized
  coefficient conventions; [§1.9](https://dlmf.nist.gov/1.9), Cauchy's integral
  formula and Taylor expansions, for the coefficient estimate. The geometric
  remainder, finite alias bound, and perturbation formulas are the explicit
  elementary deductions specified above, not quotations of stronger theorems.
- Mathlib analytic and complex-norm interfaces:
  [`Analysis/Complex/CauchyIntegral.lean`](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Analysis/Complex/CauchyIntegral.lean)
  declares `DiffContOnCl.hasFPowerSeriesOnBall`, the stronger closed-disk
  `DifferentiableOn.hasFPowerSeriesOnBall`, and
  `DifferentiableOn.circleIntegral_one_div_sub_center_pow_smul`, providing the
  Taylor/circle-integral route for 1.2;
  [`Analysis/Complex/Norm.lean`](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Analysis/Complex/Norm.lean)
  declares `Complex.abs_re_le_norm`, `Complex.abs_im_le_norm`,
  `Complex.norm_le_abs_re_add_abs_im`, and `Complex.norm_le_sqrt_two_mul_max`,
  providing scalar ingredients for 3.1.
- S. M. Rump, *Verification methods: rigorous results using floating-point
  arithmetic*, Acta Numerica 19 (2010), Theorem 10.2, p. 339, as cited and
  specified by IntervalArithmeticAndVerifiedEnclosures §5.1. Consume that
  roadmap's induced-norm contract rather than duplicating its proof target.
- J.-P. Serre, *A Course in Arithmetic*, Chapter VII §3.2, as cited by the
  native `E4Discriminant.lean`, for the exact level-one example.
- The native Mathlib `RamanujanFormula.lean` imports the native
  derivative and level-one dimension APIs and declares
  `Derivative.normalizedDerivOfComplex_E₄`; no analytic sampling theorem is inferred
  from that differential identity.


The four headline targets are stated in `Suggested.lean` on native carriers,
with `sorry` placeholders. They are specifications to implement, not newly proved theorems.

Native source interfaces:

- [Native Fourier coefficient bounds](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Fourier/FourierCoeffOn.lean),
  [disk boundary coefficients](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Complex/PowerSeries/FourierCoeff.lean),
  [realification](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/LinearAlgebra/Matrix/Realify.lean),
  [approximate inverse](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Matrix/ApproximateInverse.lean).
- [Cauchy derivative bound](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Analysis/Complex/Liouville.lean).
