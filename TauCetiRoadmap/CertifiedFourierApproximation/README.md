# Roadmap: certified Fourier approximation

**Summary.** This roadmap builds quantitative estimates for Fourier expansions and transports
finite numerical enclosures to exact coefficients. Its targets are coefficient
bounds, uniform truncation errors, bounds for extracting coefficients from samples,
and conditional error bars for coordinates in a specified finite family. Every
output is a theorem with explicit analytic and algebraic hypotheses.

## Conventions

Write `e(z) = exp(2π i z)`. The period `w` is positive. For `τ = x + iy`,
`q = e(τ/w)` and `|q| = exp(-2π y/w)`. A real scalar shift is written
`e(α τ/w)`; it is never implemented by selecting a branch of `q^α`.
The present scalar estimates do not describe Jordan logarithmic expansions.

For a holomorphic function `H` on a neighborhood of the closed disk of radius
`ρ > 0`, let `a_n = H^(n)(0)/n!` and let `M ≥ 0` satisfy `|H(z)| ≤ M`
on `|z| = ρ`. Cauchy's coefficient estimate gives `|a_n| ≤ M ρ^(-n)`.
We require a neighborhood of the closed disk, rather than merely holomorphy on
the open disk, whenever the boundary integral at radius `ρ` is used.

For finite complex vectors use `|v|∞ = max_j |v_j|`, with the empty maximum
equal to zero. For complex matrices use the induced row norm
`|A|∞ = max_i Σ_j |A_ij|`. This is distinct from the entrywise maximum norm
and from the Euclidean operator norm.

## Layer 1: period integrals and disk tails

### 1.1 Normalized coefficient bounds

For an interval-integrable complex function `g` on `[0,w]`, set
`c_n = w⁻¹ ∫₀ʷ g(x) e(-nx/w) dx`, for `n ∈ ℤ`. Prove

`|c_n| ≤ w⁻¹ ∫₀ʷ |g(x)| dx`.

If `|g(x)| ≤ B` almost everywhere on the interval, with `B ≥ 0`, conclude
`|c_n| ≤ B`. A continuous function on this compact interval admits such a
bound; the theorem does not convert compactness into an executable rational
upper bound. A rational checker input must include a proof of its proposed bound.
Route: the norm-of-integral inequality and `|e(-nx/w)| = 1`; use
`fourierCoeffOn` at endpoints `0,w`, keeping its normalization explicit.

*Needs:* Mathlib interval integration, norm-of-integral inequality, complex exponential modulus; `fourierCoeffOn` on `[0,w]`.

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

*Needs:* Mathlib Cauchy integral formula, Taylor power series, norm-of-sum inequalities and geometric-series summation.

### 1.3 Shift and finite principal part

Assume `f(τ) = e(ατ/w) H(e(τ/w))`, with `α ∈ ℝ`, on the strip
`y₀ ≤ Im τ ≤ y₁`, where `0 < y₀ ≤ y₁` and `r = exp(-2πy₀/w) < ρ`.
Put `Cα = exp(max(-2παy₀/w,-2παy₁/w))`. Prove the uniform tail bound
`Cα M (r/ρ)^N/(1-r/ρ)` after the first `N` terms. For `α ≥ 0` this factor
is `exp(-2παy₀/w)`. A finite principal part is supplied exactly and subtracted
before applying the disk estimate; no bound on omitted negative coefficients
is silently assumed. The real-period slice is compact; the whole unbounded
upper half-plane is not compact, and negative shifts require a separate bound
there.

The factorization is a hypothesis, or an output consumed from an exact expansion theorem.

*Needs:* §1.2; Mathlib complex exponential modulus identity.

## Layer 2: coefficient extraction from perturbed samples

### 2.1 Disk-series aliasing

Take `N ≥ 1`, `0 < r < ρ`, `ζ = e(1/N)` and samples `g_j = H(rζ^j)`,
for `0 ≤ j < N`. Define `d_k = N⁻¹ Σ_j g_j ζ^(-jk)`, for `0 ≤ k < N`.
Prove the absolute-convergence alias identity

`d_k = Σ_{ℓ≥0} a_{k+ℓN} r^(k+ℓN)`.

The route is to interchange an absolutely summable series with a finite sum
and apply the existing character orthogonality: the inner average is one when
`n ≡ k (mod N)` and zero otherwise. This is a disk-power-series consumer of
the existing DFT, not a second generic DFT theorem. Therefore

`|d_k - a_k r^k| ≤ M (r/ρ)^(k+N)/(1-(r/ρ)^N)`.

*Needs:* §1.2; SamplingAndDiscreteFourierAnalysis §1.1; Mathlib `ZMod.dft_apply`, `ZMod.dft_dft` and finite-character orthogonality.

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

For `A = X+iY`, define its real block matrix
`Aᴿ = [[X,-Y],[Y,X]]` acting on `vᴿ = (Re v, Im v)`. Prove compatibility
with multiplication and matrix-vector products. With ordinary real coordinate
infinity norms, prove

`|vᴿ|∞ ≤ |v|∞ ≤ √2 |vᴿ|∞`,

`|A|∞ ≤ |Aᴿ|∞ = max_i Σ_j (|X_ij|+|Y_ij|) ≤ √2 |A|∞`.

The right-hand real matrix norm is directly suitable for the real residual
supplier; replacing it with an entrywise bound without the row sum is invalid.
These are finite inequalities from `|Re z|,|Im z| ≤ |z|` and
`|z| ≤ |Re z|+|Im z| ≤ √2|z|`, plus block multiplication. They own the
complex-to-real transport, not a duplicate generic Neumann theorem.

*Needs:* Mathlib finite matrices and complex real/imaginary arithmetic; IntervalArithmeticAndVerifiedEnclosures §5.1 induced infinity norm conventions.

### 3.2 Perturbation inputs and coefficient enclosure

Let `A,b,c̃` be a square realified system of dimension `2m`, and suppose an
**exact** vector `c` satisfies `Ac=b`. Supply rational matrices and vectors
`A₀,b₀,R,c̃`, and proved nonnegative bounds `a,β,η₀,δ₀,s` with

`|A-A₀|∞ ≤ a`, `|b-b₀|∞ ≤ β`, `|I-RA₀|∞ ≤ η₀`,
`|R(b₀-A₀c̃)|∞ ≤ δ₀`, and `|R|∞ ≤ s`.

Set `η = η₀+sa` and `δ = δ₀+s(β+a|c̃|∞)`. When `η < 1`, prove
`|I-RA|∞ ≤ η`, `|R(b-Ac̃)|∞ ≤ δ`. Consume the exact real residual theorem
of IntervalArithmeticAndVerifiedEnclosures §5.1 to conclude

`|c-c̃|∞ ≤ δ/(1-η)`.

For complex coordinates the disk radius is at most `√2 δ/(1-η)`; individual
real and imaginary coordinate intervals have radius `δ/(1-η)`. Rational
certificates may use a proved rational upper bound for `√2`. Rational matrix
arithmetic is exact; the analytic inequalities supplying `a,β` come from
Layers 1–2 and independently verified input enclosures.

The theorem is conditional on `Ac=b`. The square residual test does establish
that the finite system has a unique solution, but does not establish that this
solution parametrizes a holomorphic function in a prescribed function space.

*Needs:* §3.1; finite induced-norm triangle and submultiplicativity inequalities; IntervalArithmeticAndVerifiedEnclosures §5.1.

### 3.3 Injectivity, dimension, and existence are separate outputs

Let `V` be an independently defined complex vector space of functions, `S`
a linear finite coefficient or sample map, and `u₁,…,u_m ∈ V` an exact family.
If `S : V →ₗ[ℂ] ℂ^d` is injective, first infer `FiniteDimensional ℂ V` from the finite-dimensional target, then prove `finrank ℂ V ≤ d`.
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

*Needs:* Mathlib finite-dimensional linear algebra, including finite-dimensionality of an injective domain and rank monotonicity; §3.2 for a certified square family matrix; the stated normed-space and global contraction hypotheses for reconstruction.

## Dependency DAG and checks

Build 1.1 from interval integration, and 1.2 from Cauchy/Taylor and geometric
series. Then `1.2 → 1.3` and `1.2 + existing DFT → Layer 2`. Independently
build `3.1 → 3.2`, with the existing real residual theorem entering only 3.2.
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
  A source-checked bound on a chosen `ρ` circle remains required for numerical
  tail estimates. The identity `Δ=η²⁴` must be supplied by the exact eta-product
  theorem before using an eta-product evaluator; numerical agreement is not
  the identity. Other eta powers require their own exact multiplier and weight
  hypotheses and are not assumed to be native integral-weight scalar forms.
- The inspected Tau Ceti `LevelOne/E4Discriminant.lean` declares
  `linearIndepOn_E₄_pow_mul_discriminant_pow` and
  `existsUnique_finsupp_E₄_discriminant` for fixed weight `k` with `4 ∣ k`.
  These are exact supplied membership/spanning examples, not conclusions of
  this checker and not a general theorem about arbitrary weights.
- `A₀=I`, `R=I`, `a=0`, `η₀=0`: 3.2 gives the residual error directly.
  `A=0` cannot pass a genuine `|I-RA| < 1` certificate. If `η ≥ 1`, the
  checker yields **no certificate**; it does not conclude singularity.
- Duplicate candidate columns fail independence. Too few samples or a rank
  deficit cannot certify a spanning family. A nonzero analytic function
  `q^N` sharing the first `N` coefficients with zero is a negative control
  against inferring global equality from finite truncation alone.

## Supplier contracts and scope

| Supplier | Exact contract consumed here | Boundary |
| --- | --- | --- |
| Mathlib `Analysis/Fourier/AddCircle.lean`, as recorded in SamplingAndDiscreteFourierAnalysis's supplier contracts | `fourierCoeffOn`, the normalized period integral; Fourier series convergence in `L²` | `L²` convergence alone gives neither pointwise nor uniform tail bounds |
| Mathlib `Analysis/Fourier/ZMod.lean`, as recorded in that same roadmap | `ZMod.dft_apply`, `ZMod.dft_dft`, with the negative-exponent unnormalized DFT | Generic DFT inversion/orthogonality remains with its existing owner |
| SamplingAndDiscreteFourierAnalysis, Conventions and Layer 1 | The DFT convention and finite Fourier identities | Its real-line aliasing Layer 5 is not the disk-series sample extraction estimate below |
| IntervalArithmeticAndVerifiedEnclosures §5.1 | For square real matrices in an induced norm, `|I-RA| < 1` implies invertibility and `|A⁻¹b-c̃| ≤ |R(b-Ac̃)|/(1-|I-RA|)` | Generic residual, Neumann, interval arithmetic and interval-family existence theorems remain there |
| QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | Bundled automorphic carriers and the fixed-cusp expansion conventions | No automorphic carrier or logarithmic Fourier decomposition is redefined here |
| ModularFormsPartII §7.3 | Its specified semisimple vector-valued carrier, allowing zero and nonspanning values | Carrier membership and spanning are independent of numerical estimates |

This roadmap owns the quantitative disk-tail, disk-series alias-error, complex realification, and conditional coordinate transport statements above. Generic DFT, interval arithmetic and residual-invertibility theorems remain with their supplier roadmaps.

## References

- [NIST DLMF §1.8](https://dlmf.nist.gov/1.8), Fourier series, for normalized
  coefficient conventions; [§1.9](https://dlmf.nist.gov/1.9), Cauchy's integral
  formula and Taylor expansions, for the coefficient estimate. The geometric
  remainder, finite alias bound, and perturbation formulas are the explicit
  elementary deductions specified above, not quotations of stronger theorems.
- Mathlib analytic and complex-norm interfaces:
  [`Analysis/Complex/CauchyIntegral.lean`](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Analysis/Complex/CauchyIntegral.lean)
  declares `DifferentiableOn.hasFPowerSeriesOnBall` and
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
  inspected native `E4Discriminant.lean`, for the exact level-one example.
- The inspected native Mathlib `RamanujanFormula.lean` imports the native
  derivative and level-one dimension APIs and declares
  `normalizedDerivOfComplex_E₄`; no analytic sampling theorem is inferred
  from that differential identity.

