# Roadmap: Volterra convolution equations

**Summary.** A Volterra convolution equation is `x(t) = f(t) + ∫₀ᵗ k(t − s) x(s) ds` for `t ≥ 0`. It
describes a quantity that depends on its own past: the births in a population, the electric field in
a plasma, the stress in a material with memory. For locally integrable `k` and `f` it has one
locally integrable solution, `x = f + r ∗ f`, where the function `r` is the resolvent of `k`. This
roadmap determines the behaviour of `r` and `x` for large `t` from the Laplace transform `k̂` of the
kernel. Its main theorems are the following.

- *The Paley–Wiener criterion.* The resolvent of an integrable kernel is integrable if and only if
  `1 − k̂(z)` is invertible for every `z` with `Re z ≥ 0`. The kernel may take values in a Banach
  algebra, in particular in the matrices. With an exponential weight, the criterion decides at which
  exponential rates the solutions decay or grow.
- *Stability.* If the resolvent is integrable, the solution inherits boundedness and convergence
  from `f`. In finite dimension this property characterizes the integrable kernels with an
  integrable resolvent.
- *Characteristic exponents.* Suppose that `1 − k̂(z)` fails to be invertible at finitely many
  points to the right of the line `Re z = c`, at which its inverse has poles, and at no point of the
  line. If `f(t) = O(e^{ct})`, the solution is a sum of exponentials with these exponents, with
  polynomial coefficients, and of a remainder `O(e^{ct})`. The kernel needs no regularity or decay
  beyond the integrability of `e^{−ct}k(t)`.
- *Nonnegative kernels.* If the kernel is integrable and `∫ k > 1`, one real exponent `α` exceeds
  the real parts of all others with `Re z ≥ 0`. For bounded `f` the solution is `Ce^{αt}` with an
  explicit constant `C`, up to an exponentially smaller error.
- *Integrodifferential equations.* The criterion holds for `x′ = ax + k ∗ x + f`, with
  `z − a − k̂(z)` in place of `1 − k̂(z)`.

Volterra equations with a general continuous or weakly singular kernel on a bounded interval, and
their numerical solution, belong to
[SecondKindIntegralEquations](../SecondKindIntegralEquations/README.md). The renewal equation, in
which the kernel is a probability measure, belongs to
[MarkovChainsAndRenewal](../MarkovChainsAndRenewal/README.md), and its analogue in discrete time to
[StablePopulationTheory](../StablePopulationTheory/README.md). The inversion of Laplace transforms
belongs to
[LaplaceTransformConditionalConvergenceAndAbscissae](../LaplaceTransformConditionalConvergenceAndAbscissae/README.md);
no inversion formula on a vertical line is needed here for the expansion in exponentials.

Layer 1 constructs the resolvent and solves the equation. Layer 2 proves the criterion, first for
the convolution equation on the line and then on the half-line. Layer 3 treats the exponents to the
right of a line. Layer 4 reduces integrodifferential equations to Layers 1 and 2.

## Conventions

- **Spaces.** `A` is a complex Banach algebra with unit and `E` a complex Banach space on which `A`
  acts, with `‖ax‖ ≤ ‖a‖‖x‖`. Examples are `A = E = ℂ`, and `A` the bounded operators on `E`. The
  kernel has values in `A`, and `f` and `x` have values in `E`. In the products `k(t − s)r(s)` the
  order matters.
- **Convolution.** On the half-line `(k ∗ x)(t) = ∫₀ᵗ k(t − s) x(s) ds`, and on the line the
  integral is over `ℝ`. The values of the functions for `t < 0` do not enter on the half-line.
- **Equations.** For locally integrable functions an equation holds for almost all `t > 0`; for
  continuous `f` and `x` it holds for every `t ≥ 0`.
- **Transform.** `k̂(z) = ∫₀^∞ e^{−zt} k(t) dt`, with an absolutely convergent integral; this is Tau
  Ceti's `TauCeti.HasLaplace`. If `e^{−ct}k(t)` is integrable on `(0, ∞)`, then `k̂` is defined and
  continuous for `Re z ≥ c`, holomorphic for `Re z > c`, and tends to zero as `|z| → ∞` there. For a
  function on the line, `â(iω) = ∫_ℝ e^{−iωt} a(t) dt`; in terms of Mathlib's Fourier transform `𝓕`
  this is `𝓕a(ω/2π)`.
- **Sign.** [GLS] writes the equation as `x + k ∗ x = f`. Its kernel and its resolvent are `−k` and
  `−r`, and its condition is on `1 + k̂`. [Pr] has the sign used here.

## Layer 1: the resolvent

### 1.1 The resolvent of a kernel

**Definition** (`IsVolterraResolvent`). A resolvent of `k` is a locally integrable function `r` on
`[0, ∞)` with `r = k + k ∗ r` and `r = k + r ∗ k` almost everywhere ([GLS], Chapter 2, Theorem 3.1,
p. 42, and Definition 3.2, p. 44).

- **Existence** (`exists_isVolterraResolvent`) and **uniqueness** (`IsVolterraResolvent.ae_eq`).
  Every locally integrable kernel has a resolvent, and two resolvents agree almost everywhere
  ([GLS], Chapter 2, Theorem 3.1, p. 42).
- **Exponential factor** (`IsVolterraResolvent.cexp_smul`). For `a ∈ ℂ` the resolvent of
  `e^{at}k(t)` is `e^{at}r(t)` ([GLS], Chapter 2, Lemma 3.3, p. 44).
- **Small kernels** (`IsVolterraResolvent.integral_norm_le`). If `∫₀^∞ ‖k‖ ≤ θ < 1`, then `r` is
  integrable and `∫₀^∞ ‖r‖ ≤ θ/(1 − θ)`. This is the sum of the geometric series in the route below.
- **Positivity** (`IsVolterraResolvent.nonneg`). If `k` is real and `k ≥ 0` almost everywhere, then
  `r ≥ 0` almost everywhere. All terms of the series below are nonnegative.

*Proof route* ([GLS], Chapter 2, p. 43). Uniqueness: if `r` and `r′` are resolvents, then
`r = k + r ∗ k = k + r ∗ (r′ − k ∗ r′) = k + (r − r ∗ k) ∗ r′ = k + k ∗ r′ = r′`. Existence: on
`[0, T]` the integral `∫₀ᵀ e^{−at}‖k(t)‖ dt` is less than one for large `a`, by dominated
convergence. For the kernel `e^{−at}k(t)` the series `k + k ∗ k + k ∗ k ∗ k + ⋯` converges in
`L¹(0, T)`, since `‖a ∗ b‖₁ ≤ ‖a‖₁‖b‖₁`, and its sum satisfies both equations. Multiply by `e^{at}`.
By uniqueness the resolvents for different `T` agree. The associativity of the convolution of three
locally integrable functions follows from Mathlib's `MeasureTheory.convolution_assoc`, applied to
their restrictions to `[0, T]`.

*Needs:* Mathlib `MeasureTheory.convolution_assoc`, `MeasureTheory.posConvolution`; Tau Ceti
`MeasureTheory.eLpNorm_convolution_le`.

**Checks.**
- For `k(t) = a e^{−bt}`, `r(t) = a e^{(a−b)t}`.
- Negative control for the sign: with the convention `r + k ∗ r = k` the resolvent of `a e^{−bt}`
  would be `a e^{−(a+b)t}`, which is decreasing for `a, b > 0`; here `r` grows for `a > b > 0`.
- The kernel `(πt)^{−1/2}` is unbounded and locally integrable. Its resolvent is
  `(πt)^{−1/2} + e^t(1 + erf √t)`, with `r̂(z) = 1/(√z − 1)` for `Re z > 1`.
- Equality holds in the bound for small kernels for `k(t) = θe^{−t}` with `0 ≤ θ < 1`, where
  `∫ r = θ/(1 − θ)`.
- Nilpotent values: if `N² = 0` in `A`, the kernel `e^{−t}N` is its own resolvent.

### 1.2 The solution of the equation

- **Solution formula** (`IsVolterraResolvent.ae_eq_add_integral_iff`). Let `k`, `f` and `x` be
  locally integrable. Then `x = f + k ∗ x` almost everywhere if and only if `x = f + r ∗ f` almost
  everywhere ([GLS], Chapter 2, Theorem 3.5, p. 44).
- **Continuous data** (`IsVolterraResolvent.continuousOn_solution`). If `f` is continuous on
  `[0, ∞)`, then so is `f + r ∗ f`, and it is the only continuous function with
  `x(t) = f(t) + (k ∗ x)(t)` for every `t ≥ 0` ([GLS], Chapter 2, Theorem 3.5, p. 44, with `V` the
  continuous functions).
- **Bound for small kernels** (`norm_le_of_integral_norm_le`). Let `‖f(t)‖ ≤ M e^{ct}` and
  `∫₀^∞ e^{−ct}‖k(t)‖ dt ≤ θ < 1`. Then a continuous solution satisfies `‖x(t)‖ ≤ M e^{ct}/(1 − θ)`
  ([MV], the particular case in the proof of Lemma 3.6, pp. 28–29).

*Proof route.* The formula is the computation `x = f + k ∗ x = f + (r − r ∗ k) ∗ x = f + r ∗ f`, and
the converse uses `r = k + k ∗ r` in the same way ([GLS], p. 44). The convolution of a locally
integrable and a continuous function is continuous on `[0, ∞)`; two continuous functions that agree
almost everywhere on `(0, ∞)` agree on `[0, ∞)`. For the bound let `m(T)` be the maximum of
`e^{−ct}‖x(t)‖` on `[0, T]`; the equation gives `m(T) ≤ M + θ m(T)`.

*Needs:* §1.1.

**Checks.**
- `k(t) = 2e^{−t}`, `f(t) = e^{−t}`: `x(t) = e^t`.
- `k(t) = 2e^{−t}`, `f(t) = (1 − 2t)e^{−t}`: `x(t) = e^{−t}`. The solution may decay although the
  resolvent `2e^t` grows.
- The constant `1/(1 − θ)` is best possible: for `k(t) = θe^{−t}` with `0 ≤ θ < 1` and `f = 1`,
  `x(t) → 1/(1 − θ)`.
- Negative control for `θ < 1`: for `k(t) = e^{−t}` and `f = 1`, `x(t) = 1 + t` is unbounded.

## Layer 2: integrable resolvents

### 2.1 The equation on the line

**Definition** (`IsLineResolvent`). A resolvent on the line of `k : ℝ → A` is an integrable function
`r` with `r = k + k ∗ r` and `r = k + r ∗ k` almost everywhere, with the convolution on `ℝ` ([Pr],
(0.41) and (0.42), p. 15).

- **Uniqueness** (`IsLineResolvent.ae_eq`). An integrable kernel has at most one resolvent on the
  line, up to a null set ([Pr], p. 16).
- **Small kernels** (`exists_isLineResolvent_of_integral_norm_le`). If `∫_ℝ ‖k‖ ≤ θ < 1`, then `k`
  has a resolvent `r` on the line with `∫_ℝ ‖r‖ ≤ θ/(1 − θ)`. This is the sum of the geometric
  series of §1.1, which converges in `L¹(ℝ)`.
- **Existence** (`exists_isLineResolvent_iff`). An integrable kernel has a resolvent on the line if
  and only if `1 − k̂(iω)` is invertible for every real `ω` ([Pr], Theorem 0.6, p. 16; [GLS],
  Chapter 2, Theorem 4.3, p. 46, for matrices).

*Proof route* ([Pr], pp. 16–18; [GLS], pp. 50–54). Uniqueness is the computation of §1.1. If `r`
exists, the transforms give `(1 − k̂)(1 + r̂) = (1 + r̂)(1 − k̂) = 1` on the imaginary axis. For the
converse it suffices to find an integrable `r` with `r̂ = k̂(1 − k̂)⁻¹` there; the equations then
follow from the uniqueness of the Fourier transform. This is done locally.

1. *At a point.* Let `χ` be a Schwartz function whose transform is `1` near `0` and has compact
   support (the inverse transform of a smooth bump function), and `χ_ε(t) = εχ(εt)`. The transform
   of `k_ε(t) = ∫ (χ_ε(t − s) − χ_ε(t)) e^{iω₀(t−s)} k(s) ds` is `k̂(iω) − k̂(iω₀)` for `ω` near
   `ω₀`. Its norm in `L¹` is at most `∫ ‖k(s)‖ ∫ |χ(t − εs) − χ(t)| dt ds`, which tends to zero with
   `ε`, uniformly in `ω₀`, by the continuity of translation in `L¹`. With `B = (1 − k̂(iω₀))⁻¹` one
   has `1 − k̂(iω) = (1 − k̂_ε(iω)B)(1 − k̂(iω₀))` near `ω₀`. If `‖k_ε‖₁‖B‖ < 1`, the kernel `k_εB`
   is small and has a resolvent `m` on the line, so `(1 − k̂)⁻¹ = B(1 + m̂)` near `ω₀`. Hence
   `k̂(1 − k̂)⁻¹` agrees near `ω₀` with the transform of the integrable function `kB + k ∗ (Bm)`.
   The inverse is bounded on the axis, since it is continuous and tends to `1` at infinity, so one
   `ε` serves for all `ω₀`.
2. *At infinity.* `χ_n ∗ k → (∫ χ) k = k` in `L¹` as `n → ∞`, and the transform of `k − χ_n ∗ k`
   agrees with `k̂` for large `|ω|`. For large `n` this kernel is small, and its resolvent `m`
   satisfies `m̂ = k̂(1 − k̂)⁻¹` for large `|ω|`.
3. *Patching.* Multiply by the functions of a finite smooth partition of unity on the axis, all but
   one with compact support. The products with transforms of integrable functions are again such
   transforms.

*Needs:* §1.1; Mathlib `Real.fourier_mul_convolution_eq`, `Real.fourier_smul_convolution_eq`,
`HasCompactSupport.toSchwartzMap`, `SchwartzMap.compCLMOfContinuousLinearEquiv`; Tau Ceti
`MeasureTheory.Integrable.ae_eq_of_fourier_eq`, `MeasureTheory.MemLp.tendsto_eLpNorm_comp_add_sub`,
`MeasureTheory.eLpNorm_convolution_le`.

**Checks.**
- `k(t) = (λ/2)e^{−|t|}` has `k̂(iω) = λ/(1 + ω²)`. For `λ = 3/4` the resolvent is
  `(3/4)e^{−|t|/2}`, with integral `3 = (3/4)/(1 − 3/4)`.
- Equality holds in the bound for small kernels for this kernel, with `θ = 3/4`.
- Negative control: for `λ = 1` the condition fails at `ω = 0` only, and there is no resolvent.
- The kernel `2e^{−t}` for `t > 0`, extended by zero, has the resolvent `−2e^t` for `t < 0` and `0`
  for `t > 0` ([GLS], Chapter 2, Exercise 14, p. 69). It is supported on the other half-line, and it
  is not the resolvent `2e^t` of §1.1.

### 2.2 Transforms that continue to a half-plane

- **Continuation** (`ae_eq_zero_of_transform_eq`). Let `a : ℝ → E` be integrable, and let `φ` be a
  bounded continuous function on `Re z ≥ 0`, holomorphic for `Re z > 0`, with `â(iω) = φ(iω)` for
  all real `ω`. Then `a = 0` almost everywhere on `(−∞, 0)`, and `â(z) = φ(z)` for `Re z ≥ 0`
  ([GLS], Chapter 2, Lemma 5.1, p. 50, for matrices).

*Proof route.* Let `w(t) = te^{−t}` for `t > 0` and `w(t) = 0` for `t ≤ 0`, and `g = w ∗ a`. Then
`g` is continuous and integrable with the transform `φ(iω)/(1 + iω)²`, which is integrable. By
Fourier inversion and Cauchy's theorem on rectangles,
`g(t) = (1/2π) ∫ e^{(X+iω)t} φ(X + iω)(1 + X + iω)⁻² dω` for every `X ≥ 0`. For `t ≤ 0` the right
side tends to zero as `X → ∞`, so `g(t) = 0`. Hence `∫_{−∞}^t (t − s)e^s a(s) ds = 0` for `t ≤ 0`.
This is the second primitive of `e^s a(s)`, so `a = 0` almost everywhere on `(−∞, 0)`. Then `â` is
bounded, continuous and holomorphic in the half-plane too, and `â − φ` vanishes on its boundary, so
it is zero by the Phragmén–Lindelöf principle. The source uses the theorems of Morera and Liouville
instead.

*Needs:* Mathlib `Continuous.fourierInv_fourier_eq`,
`Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`,
`PhragmenLindelof.right_half_plane_of_bounded_on_real`.

**Checks.**
- `a(t) = e^{−t}` for `t > 0` and `0` for `t < 0`: `φ(z) = 1/(z + 1)`.
- Negative control: `a(t) = e^t` for `t < 0` and `0` for `t > 0` has the transform `1/(1 − iω)`. The
  continuation `1/(1 − z)` has a pole at `z = 1`, and `a` does not vanish on `(−∞, 0)`.

### 2.3 The Paley–Wiener criterion

- **The criterion** (`IsVolterraResolvent.integrableOn_iff`). Let `c` be real and let `e^{−ct}k(t)`
  be integrable on `(0, ∞)`. Then `e^{−ct}r(t)` is integrable on `(0, ∞)` if and only if `1 − k̂(z)`
  is invertible for every `z` with `Re z ≥ c` ([Pr], Theorem 0.7, p. 18, for operators and `c = 0`;
  [GLS], Chapter 2, Theorem 4.1, p. 45, and Corollary 4.2, p. 46, for matrices). For matrices the
  condition is `det(1 − k̂(z)) ≠ 0`.
- **The transform of the resolvent** (`IsVolterraResolvent.hasLaplace`). In this case
  `r̂(z) = (1 − k̂(z))⁻¹ − 1` for `Re z ≥ c` ([GLS], Chapter 2, (4.1), p. 46).
- **Nonnegative kernels** (`IsVolterraResolvent.integrableOn_iff_of_nonneg`). If `k` is real,
  integrable and `k ≥ 0` almost everywhere, then `r` is integrable if and only if `∫₀^∞ k < 1`. This
  is a corollary.
- **Existence of a rate.** If `e^{−ct}k(t)` is integrable for one `c`, then `e^{−σt}r(t)` is
  integrable for all large `σ` ([GLS], Chapter 2, Lemma 3.4, p. 44), since `k̂(z) → 0` as
  `Re z → ∞`.

*Proof route.* By the exponential factor of §1.1 let `c = 0`. If `r` is integrable, transform the
two equations; the transform of a convolution on the half-line is the product. Conversely let `ρ` be
the resolvent on the line of `k`, extended by zero (§2.1). The function `φ = (1 − k̂)⁻¹ − 1` is
continuous for `Re z ≥ 0` and holomorphic for `Re z > 0`, and it is bounded because `k̂ → 0` at
infinity in the half-plane. On the imaginary axis `φ = ρ̂`. By §2.2, `ρ = 0` almost everywhere on
`(−∞, 0)`, so `ρ` restricted to the half-line is a resolvent of `k`, and `ρ = r` by uniqueness
([Pr], pp. 18–19; [GLS], pp. 49–50). For nonnegative kernels, `|k̂(z)| ≤ ∫ k < 1` for `Re z ≥ 0`; if
`∫ k ≥ 1`, then `k̂` is real and continuous on `[0, ∞)` with limit `0`, and it takes the value `1`.

*Needs:* §§1.1, 2.1, 2.2; Mathlib `MeasureTheory.integral_posConvolution`; Tau Ceti
`TauCeti.HasLaplace`, `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact`.

**Checks.**
- `k(t) = ae^{−bt}` with `a` real and `b > 0`: `1 − k̂(z) = (z + b − a)/(z + b)`, which vanishes
  only at `z = a − b`. The resolvent `ae^{(a−b)t}` is integrable for `a < b`.
- Negative control for the closed half-plane: for `k(t) = e^{−t}`, `1 − k̂(z) = z/(z + 1)` is
  invertible for `Re z > 0`, and `r = 1` is not integrable.
- The norm of the kernel does not decide: for `N² = 0`, `N ≠ 0` and `k(t) = 10e^{−t}N/‖N‖`,
  `∫ ‖k‖ = 10`, `1 − k̂(z)` is invertible for `Re z ≥ 0`, and `r = k` is integrable.
- Negative control for the axis alone: for `k(t) = 2e^{−t}`, `1 − k̂(iω)` is invertible for all real
  `ω`, and `r(t) = 2e^t`; the zero of `1 − k̂` is `z = 1`.
- `k(t) = −w²te^{−gt}` with `w, g > 0`: `1 − k̂(z) = ((z + g)² + w²)/(z + g)²` and
  `r(t) = −we^{−gt} sin(wt)`.

### 2.4 Stability

- **Bounds.** Let `r` be integrable, `ρ = ∫₀^∞ ‖r‖`, and `x = f + r ∗ f`. If `f ∈ L^p(0, ∞)` with
  `1 ≤ p ≤ ∞`, then `‖x‖_p ≤ (1 + ρ)‖f‖_p` ([GLS], Chapter 2, Theorem 4.5, p. 47). This is Young's
  inequality.
- **Limits** (`IsVolterraResolvent.tendsto_solution`). Let `k` and `r` be integrable, let `f` and
  the solution `x` be continuous on `[0, ∞)`, and let `f(t) → l`. Then `x(t) → (1 − ∫₀^∞ k)⁻¹ l`
  ([GLS], Chapter 2, Theorem 4.5, p. 47, for the convergence).
- **Characterization** (`IsVolterraResolvent.integrableOn_iff_forall_tendsto_zero`). Let `V` have
  finite dimension and let `k` be integrable with values in the linear maps of `V`. The resolvent is
  integrable if and only if, for every continuous `f` with `f(t) → 0`, the continuous solution
  satisfies `x(t) → 0` ([GLS], Chapter 2, Theorem 4.5 for the space `BC₀`, p. 47).

*Proof route.* For the limit, `(r ∗ f)(t) = ∫₀ᵗ r(s)f(t − s) ds → (∫ r) l` by dominated convergence,
and `1 + ∫ r = (1 − ∫ k)⁻¹` by §2.3 at `z = 0`. For the converse in the last item, suppose that `r`
is not integrable. By §2.3 and the finite dimension there are `z₀` with `Re z₀ ≥ 0` and `v ≠ 0` with
`k̂(z₀)v = v`. Then `x(t) = e^{z₀t}v` is the solution for `f(t) = ∫_t^∞ e^{z₀(t−s)}k(s)v ds`, which
is continuous with `‖f(t)‖ ≤ ‖v‖∫_t^∞ ‖k‖ → 0`, while `‖x(t)‖ ≥ ‖v‖`. This function is the one in
[GLS], Chapter 2, proof of Theorem 4.5, p. 55.

*Needs:* §§1.2, 2.3; Tau Ceti `MeasureTheory.eLpNorm_convolution_le`.

**Checks.**
- `k(t) = e^{−t}/2`, `f = 1`: `x(t) → 2`, and `x(t) = 2 − e^{−t/2}`.
- Negative control: for `k(t) = e^{−t}` and `f(t) = 1/(1 + t)`, `f(t) → 0` and
  `x(t) = 1/(1 + t) + log(1 + t) → ∞`.

## Layer 3: characteristic exponents

The points `z` at which `1 − k̂(z)` is not invertible are the characteristic exponents of the
equation. In this layer `c` is real and `e^{−ct}k(t)` is integrable on `(0, ∞)`.

### 3.1 The exponents in a half-plane

- **Finiteness** (`finite_setOf_not_isUnit`). Let `V` have finite dimension and let `k` have values
  in the linear maps of `V`. If `1 − k̂(z)` is invertible for `Re z = c`, then there are finitely
  many exponents with `Re z ≥ c` (the argument of [GLS], Chapter 7, p. 192).
- **Poles.** Under these hypotheses `(1 − k̂)⁻¹` has a pole at each of them, and the order of the
  pole is at most the order of the zero of `det(1 − k̂)`. This is Cramer's rule.
- **The scalar case.** If `V = ℂ` and `z` is an exponent with `Re z > c` and `k̂′(z) ≠ 0`, then
  `(1 − k̂)⁻¹` has a simple pole at `z` with the residue `−1/k̂′(z)`.

*Proof route.* The function `det(1 − k̂)` is holomorphic for `Re z > c`, continuous for `Re z ≥ c`,
and tends to `1` at infinity. Its zeros form a bounded set without a limit point on the line
`Re z = c`, where the function is not zero, or in the open half-plane, where they are isolated.

*Needs:* Mathlib `AnalyticOnNhd.eqOn_zero_of_preconnected_of_frequently_eq_zero`; Tau Ceti
`TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact`.

**Checks.**
- `k(t) = 4te^{−t}` and `c = −1/2`: the equation `(z + 1)² = 4` has the solutions `1` and `−3`, and
  the only exponent in the half-plane is `1`, with the residue `−1/k̂′(1) = 1`.
- Negative control for the finite dimension: on `ℓ²(ℕ)` let `k(t)` be `e^{−t}` times the diagonal
  operator with the entries `2 + 1/(n + 1)`. The exponents are the points `1 + 1/(n + 1)` and their
  limit `1`, an infinite set, and `1 − k̂(z)` is invertible for `Re z = 0`.

### 3.2 The expansion of the resolvent

- **Expansion** (`IsVolterraResolvent.integrableOn_sub_sum`). Let `1 − k̂(z)` be invertible for
  `Re z ≥ c` except at the points of a finite set `Z` with `Re z > c`. For `z ∈ Z` let `(1 − k̂)⁻¹`
  have a pole at `z` of order at most `N`, and let `b_{z,j}` be the coefficient of
  `(ζ − z)^{−(j+1)}`, `0 ≤ j < N`. Then `r(t) = ∑_{z∈Z} ∑_j (t^j/j!) e^{zt} b_{z,j} + q(t)`, where
  `e^{−ct}q(t)` is integrable on `(0, ∞)` ([GLS], Chapter 7, Theorem 2.4, pp. 195–196, for
  matrices).
- **The remainder.** The function `q` is the restriction to `(0, ∞)` of `e^{ct}ρ(t)`, where `ρ` is
  the resolvent on the line of `e^{−ct}k(t)`, extended by zero; for `t < 0`,
  `e^{ct}ρ(t) = −∑_{z∈Z} ∑_j (t^j/j!) e^{zt} b_{z,j}` ([GLS], Chapter 7, (2.10), p. 196).

*Proof route.* The source shifts the contour in the inversion integral after mollification; here
§2.2 replaces the inversion. Let `c = 0`, and let `S(t)` be the double sum, for all real `t`. For
`Re z > 0` the function `t^je^{zt}/j!` on `(−∞, 0)` is integrable, and the transform on the
imaginary axis of the function that is `−S` for `t < 0` and `0` for `t > 0` is
`P(ζ) = ∑_{z,j} (ζ − z)^{−(j+1)} b_{z,j}`. The function `φ = (1 − k̂)⁻¹ − 1 − P` has removable
singularities at the points of `Z`. It is continuous and bounded for `Re ζ ≥ 0` and holomorphic for
`Re ζ > 0`. On the imaginary axis it is the transform of `h = ρ + S·1_{(−∞,0)}`. By §2.2, `h = 0`
almost everywhere on `(−∞, 0)`, and `φ` is the Laplace transform of `ρ·1_{(0,∞)}`. For large `Re ζ`,
`φ` is also the Laplace transform of `r − S`, by §2.3 and the transform of `t^je^{zt}`. The Laplace
transform is injective, so `r − S = ρ` almost everywhere on `(0, ∞)`.

*Needs:* §§2.1–2.3; Mathlib `Complex.differentiableOn_update_limUnder_of_bddAbove`; Tau Ceti
`TauCeti.hasLaplace_cexp_mul_pow`, `MeasureTheory.Integrable.ae_eq_of_fourier_eq`.

**Checks.**
- `k(t) = 4te^{−t}`, `c = −1/2`: `r(t) = e^t − e^{−3t}`. The term of the exponent `1` is `e^t`, and
  `e^{t/2}e^{−3t}` is integrable.
- A double pole: `k(t) = (2 − t)e^{−t}`, `c = −1/2`: `(1 − k̂(z))⁻¹ = (z + 1)²/z² = 1 + 2/z + 1/z²`,
  and `r(t) = 2 + t`, with `q = 0`.
- Negative control for a line with an exponent: for `k(t) = e^{−t}` and `c = 0` no set `Z` with
  `Re z > 0` is possible, and `r = 1` is not of the stated form with `Z` empty.

### 3.3 The expansion of the solution

- **Poles of any order** (`exists_norm_sub_sum_le`). Let `Z`, `N` and `b_{z,j}` be as in §3.2. There
  is a constant `C` that depends only on `k` and `c` with the following property. If `f` and the
  solution `x` are continuous on `[0, ∞)` and `‖f(t)‖ ≤ M e^{ct}`, then `x(t)` differs from
  `∑_{z∈Z} ∑_j b_{z,j} ∫₀^∞ ((t − s)^j/j!) e^{z(t−s)} f(s) ds` by at most `C M e^{ct}` for all
  `t ≥ 0` ([GLS], Chapter 7, Theorem 2.5, p. 197, for matrices).
- **The coefficients.** The term of `z` in this sum is the residue at `ζ = z` of
  `e^{ζt}(1 − k̂(ζ))⁻¹ f̂(ζ)`, which is `e^{zt}` times a polynomial in `t` with coefficients in `E`
  ([GLS], Chapter 7, (2.12) and (2.13), p. 197).
- **Simple poles** (`exists_norm_sub_sum_le_of_simple`). If the poles are simple, with the residue
  `b_z` at `z`, the sum is `∑_{z∈Z} e^{zt} b_z f̂(z)`. This is the case `N = 1`. In the scalar case
  `b_z f̂(z) = −f̂(z)/k̂′(z)`.
- **Solutions without the exponentials.** With `f` as above, `x(t) = O(e^{ct})` if and only if these
  residues vanish for all `z ∈ Z` ([GLS], Chapter 7, (2.14), p. 197).

*Proof route.* With `ρ` and `S` as in §3.2 and `c = 0`, `r(t) = S(t) + ρ(t)` for `t > 0` and
`0 = S(t) + ρ(t)` for `t < 0`. Hence `x(t) = f(t) + ∫₀^∞ S(t − s)f(s) ds + ∫₀^∞ ρ(t − s)f(s) ds`.
The last integral is at most `M‖ρ‖₁`. For `S(t) = ∑ e^{zt}b_z` the second term is
`∑ e^{zt}b_z f̂(z)`; in general expand `(t − s)^j`. The sum over `Z` of exponentials with polynomial
coefficients and `Re z > 0` is bounded for `t ≥ 0` only if all the coefficients are zero.

*Needs:* §§1.2, 3.2.

**Checks.**
- `k(t) = 2e^{−t}`, `c = 0`, `f(t) = e^{−t}`: `(1 − k̂(z))⁻¹ = 1 + 2/(z − 1)`, `b₁ = 2`,
  `f̂(1) = 1/2`, and `x(t) = e^t`.
- For the same kernel and `f(t) = (1 − 2t)e^{−t}`, `f̂(z) = (z − 1)/(z + 1)²` vanishes at `1`, and
  `x(t) = e^{−t}` is bounded.
- A double pole: `k(t) = (2 − t)e^{−t}`, `c = −1/2`, `f(t) = e^{−t}`: the residue at `0` of
  `e^{ζt}(ζ + 1)/ζ²` is `1 + t`, and `x(t) = 1 + t`.
- Negative control for the sign of the residue: for `k(t) = 2e^{−t}`, `−1/k̂′(1) = 2`; with
  `1/k̂′(1)` in its place the first Check would give `x(t) ≈ −e^t`.

### 3.4 Nonnegative kernels

- **The real exponent** (`existsUnique_integral_exp_mul_eq_one`). Let `k` be real, `k ≥ 0` almost
  everywhere, and `1 < ∫₀^∞ e^{−ct}k(t) dt < ∞`. There is exactly one real `α > c` with
  `∫₀^∞ e^{−αt}k(t) dt = 1`, and every other exponent with `Re z ≥ c` has `Re z < α`.
- **Growth of the solution** (`exists_isBigO_sub_exp`). Let also `α > c` be this exponent. There is
  `ε > 0`, which depends only on `k` and `c`, such that for continuous real `f` with
  `|f(t)| ≤ M e^{ct}` the continuous solution satisfies `x(t) = Ce^{αt} + O(e^{(α−ε)t})` as `t → ∞`,
  with `C = ∫₀^∞ e^{−αt}f(t) dt / ∫₀^∞ te^{−αt}k(t) dt`.

The first is proved directly, and the second is a corollary of §3.3. For births in a population,
`k(t)` is the rate at which an individual of age `t` has offspring that is counted, weighted with
survival, and `α` is the rate of growth of the population. The statement in discrete time is in
StablePopulationTheory, Layers 1 and 2.

*Proof route.* The function `σ ↦ ∫ e^{−σt}k(t) dt` is continuous and strictly decreasing on `[c, ∞)`
with limit `0`. If `k̂(z) = 1` with `Re z ≥ α`, then `1 = |k̂(z)| ≤ ∫ e^{−(Re z)t}k(t) dt ≤ 1`, so
`Re z = α`, and `∫ e^{−αt}k(t)(1 − cos(t Im z)) dt = 0`, which gives `Im z = 0` because
`cos(t Im z) < 1` for almost all `t` otherwise. The exponent `α` is simple,
`−k̂′(α) = ∫ te^{−αt}k(t) dt > 0`. The exponents with `Re z ≥ c₁`, for a `c₁` between `c` and `α`,
are finitely many by the argument of §3.1: they form a bounded set without a limit point. Hence
there is `c′` between `c₁` and `α` with no other exponent for `Re z ≥ c′`. Apply §3.3 with `c′`.

*Needs:* §§3.1, 3.3.

**Checks.**
- `k(t) = 2e^{−t}`: `α = 1`, `∫ te^{−t}·2e^{−t} dt = 1/2`, so `C = 2f̂(1)`; for `f(t) = e^{−t}`,
  `C = 1`.
- `k(t) = 4te^{−t}`: `α = 1` and `∫ te^{−t}·4te^{−t} dt = 1`.
- Negative control for a kernel that is a function: if `k` is replaced by the measure `2δ₁`, the
  exponents are `log 2 + 2πin` for all integers `n`, all with the same real part, and the solution
  for `f = 1_{[0,1)}` is `2^{⌊t⌋}`, which is not asymptotic to a multiple of `2^t`.

## Layer 4: integrodifferential equations

### 4.1 The differential resolvent

**Definition** (`IsDifferentialResolvent`). For `a ∈ A` the differential resolvent of `a` and `k` is
a continuous function `u` on `[0, ∞)` with `u(t) = 1 + ∫₀ᵗ (a u + k ∗ u)`; thus `u′ = au + k ∗ u`
for `t > 0` and `u(0) = 1` ([GLS], Chapter 3, Theorem 3.1 and Definition 3.2, p. 81, with the kernel
a measure; here the measure is `−aδ₀ − k(t)dt`).

- **Existence** (`exists_isDifferentialResolvent`). It exists for every locally integrable `k`
  ([GLS], Chapter 3, Theorem 3.1, p. 81).
- **Solution formula** (`IsDifferentialResolvent.solution_iff`). For locally integrable `f` and
  `x₀ ∈ E`, `x = ux₀ + u ∗ f` is continuous on `[0, ∞)`, and it is the only continuous solution of
  `x′ = ax + k ∗ x + f`, `x(0) = x₀`, in the integrated form ([GLS], Chapter 3, Theorem 3.3, p. 81).
  With `f = 0` this gives the uniqueness of `u`.

*Proof route.* Put `e(t) = e^{−t}`. The equation is `x′ + x = (a + 1)x + k ∗ x + f`, and hence it is
equivalent to the Volterra equation `x = K ∗ x + ex₀ + e ∗ f` with the kernel
`K = (a + 1)e + e ∗ k`. If `R` is the resolvent of `K`, then `u = e + R ∗ e`, and §1.2 gives
`x = ex₀ + e ∗ f + R ∗ (ex₀ + e ∗ f) = ux₀ + u ∗ f`.

*Needs:* §§1.1, 1.2.

**Checks.**
- `k = 0`: `u(t) = e^{ta}`.
- `A = ℂ`, `a = 0`, `k(t) = −e^{−t}`: `K(t) = (1 − t)e^{−t}` and
  `u(t) = e^{−t/2}(cos(√3t/2) + sin(√3t/2)/√3)`.
- Negative control: for `a = 0` the resolvent `r` of §1.1 satisfies `r(0) = k(0)` for a continuous
  kernel, while `u(0) = 1`.

### 4.2 Integrability

- **The criterion** (`IsDifferentialResolvent.integrableOn_iff`). Let `k` be integrable on `(0, ∞)`.
  Then `u` is integrable on `(0, ∞)` if and only if `z − a − k̂(z)` is invertible for every `z` with
  `Re z ≥ 0` ([GLS], Chapter 3, Theorem 3.5, p. 83, for matrices).
- **Decay** (`IsDifferentialResolvent.tendsto_zero`). If `k` and `u` are integrable, then `u(t) → 0`
  as `t → ∞`: both `u` and `u′ = au + k ∗ u` are integrable, and the equation for `u′` holds at
  every `t > 0`.
- **Rates.** For real `c` the function `e^{−ct}u(t)` is the differential resolvent of `a − c` and
  `e^{−ct}k(t)`, so the criterion holds with `Re z ≥ c` for `e^{−ct}u(t)`, if `e^{−ct}k(t)` is
  integrable ([GLS], Chapter 3, Corollary 3.6, p. 83, for matrices).

*Proof route.* With `K` and `R` as in §4.1, `1 − K̂(z) = (z − a − k̂(z))/(z + 1)`. If the elements
`z − a − k̂(z)` are invertible, `R` is integrable by §2.3, and so is `u = e + R ∗ e`. Conversely let
`u` be integrable. The transform of `u = e + K ∗ u` is `(1 − K̂(z))û(z) = 1/(z + 1)`, that is
`(z − a − k̂(z))û(z) = 1`. Since `e` is scalar, `R ∗ e = e ∗ R`, and
`u ∗ K = e ∗ (K + R ∗ K) = e ∗ R = u − e`. The transform of `u = e + u ∗ K` is
`û(z)(z − a − k̂(z)) = 1`.

*Needs:* §§2.3, 4.1; Mathlib `MeasureTheory.tendsto_zero_of_hasDerivAt_of_integrableOn_Ioi`.

**Checks.**
- `a = 0`, `k(t) = −e^{−t}`: `z + 1/(z + 1) = (z² + z + 1)/(z + 1)`, with zeros of real part `−1/2`,
  and `u` is integrable.
- Negative control: `a = −1`, `k(t) = e^{−t}`: `z + 1 − 1/(z + 1) = z(z + 2)/(z + 1)` vanishes at
  `0`, and `u(t) = (1 + e^{−2t})/2` tends to `1/2`.

## Worked examples

- **The linearized Vlasov–Poisson equation.** For a plasma near a homogeneous equilibrium, a Fourier
  mode of the density satisfies a Volterra equation with the kernel `k(t) = −w²t·η(t)`, where `η` is
  the Fourier transform of the velocity distribution along the wave vector, at a frequency
  proportional to `t` ([MV], Lemma 3.6, p. 28, states the equation in the abstract form). The
  criterion of §2.3 is the stability of the equilibrium for this mode, and the exponents of Layer 3
  are the frequencies and damping rates of the plasma waves. For the Cauchy distribution
  `η(t) = e^{−gt}` with `g > 0`, the last Check of §2.3 gives the resolvent
  `r(t) = −we^{−gt} sin(wt)`: an oscillation with the plasma frequency `w`, damped at the rate `g`,
  although the equation has no dissipation.
- **A kernel with both signs of the exponents.** For `k(t) = 4te^{−t}` the Checks of §§3.1, 3.2 and
  3.4 determine the exponent, the residue, the resolvent and the growth of the solutions.

## Downstream consumers

- Plasma physics: the initial value problem of the linearized Vlasov–Poisson equation and Landau
  damping (Layers 2 and 3).
- Population dynamics and epidemic models with continuous age: the births with an exponentially
  small error (§3.4).
- Viscoelasticity and equations with memory: decay of solutions with an integrable memory kernel
  (Layer 4).

## Scope and ownership

Owned here: the resolvent of a locally integrable convolution kernel with values in a Banach algebra
and the solution formula; resolvents on the line; the Paley–Wiener criterion with exponential
weights; the characterization of stability; the expansion of the resolvent and of the solution in
characteristic exponents; the rate of convergence for nonnegative kernels that are functions; the
differential resolvent and its integrability.

Boundaries with other roadmaps:

- [SecondKindIntegralEquations](../SecondKindIntegralEquations/README.md) (Layers 6 and 7) owns real
  Volterra equations on `[0, T]` with continuous and weakly singular kernels that need not be of
  convolution type, and their collocation. Layer 1 here concerns convolution kernels that are
  locally integrable, on the half-line.
- [MarkovChainsAndRenewal](../MarkovChainsAndRenewal/README.md) (Layer 6) owns the renewal equation
  with a probability measure as kernel, and the key renewal theorem, which has no rate.
  [StablePopulationTheory](../StablePopulationTheory/README.md) (Layers 1 and 2) owns the equation
  in discrete time, and its Scope leaves out the renewal equation in continuous time.
- [FractionalCalculusAndMittagLeffler](../FractionalCalculusAndMittagLeffler/README.md) (§5.2) owns
  the kernels `λt^{α−1}/Γ(α)` with their resolvents. For `λ ≠ 0` they are not integrable, and §2.3
  applies to them only for `c > 0`.
- [BanachAlgebras](../BanachAlgebras/README.md) (Layers 3 and 7) owns Wiener's theorem for `ℓ¹(ℤ)`,
  the Volterra algebra `L¹([0,1])` with its radical, and the characters of `L¹(G)`, for functions
  with complex values. §2.1 admits values in a noncommutative algebra and has a direct proof.
- [LaplaceTransformConditionalConvergenceAndAbscissae](../LaplaceTransformConditionalConvergenceAndAbscissae/README.md)
  (§4.3) owns the inversion by residues for transforms that continue to the whole plane with
  finitely many singularities. In §3.2 the transform is known in a half-plane only.
- [LinearSystemsAndControl](../LinearSystemsAndControl/README.md) (§5.1) owns the decay of `e^{tA}`
  for a real matrix `A`, the case `k = 0` of Layer 4 for matrices.
- [AsymptoticExpansions](../AsymptoticExpansions/README.md) (§10.1) owns Volterra equations with a
  kernel bounded by a product `P(x)Q(v)`, for error bounds of differential equations. These kernels
  are not of convolution type.

Not treated: kernels that are not of convolution type, kernels that are measures and equations with
delays, weights other than exponentials, exponents on the line `Re z = c`, integrable resolvents of
kernels that are not integrable, nonlinear equations, and methods to count the exponents in a
half-plane.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.convolution_assoc`, `MeasureTheory.posConvolution`,
  `MeasureTheory.integral_posConvolution`: convolutions (Layers 1 and 2).
- `Real.fourier_mul_convolution_eq`, `Real.fourier_smul_convolution_eq`,
  `Continuous.fourierInv_fourier_eq`: the Fourier transform of a convolution, and inversion (§§2.1
  and 2.2); `HasCompactSupport.toSchwartzMap`, `SchwartzMap.compCLMOfContinuousLinearEquiv`: bump
  functions as Schwartz functions, and dilation (§2.1).
- `Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable`,
  `PhragmenLindelof.right_half_plane_of_bounded_on_real`: Cauchy's theorem on a rectangle, and the
  Phragmén–Lindelöf principle (§2.2).
- `AnalyticOnNhd.eqOn_zero_of_preconnected_of_frequently_eq_zero`,
  `Complex.differentiableOn_update_limUnder_of_bddAbove`: isolated zeros and removable singularities
  (Layer 3).
- `MeasureTheory.tendsto_zero_of_hasDerivAt_of_integrableOn_Ioi`: an integrable function with an
  integrable derivative tends to zero (§4.2).

### From Tau Ceti

- `TauCeti.HasLaplace`: the Laplace transform with its convergence (Layers 2–4);
  `TauCeti.hasLaplace_cexp_mul_pow`: the transform of `t^je^{zt}` (§3.2);
  `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact`: the transform of an integrable
  function tends to zero at infinity in the closed half-plane (§§2.3 and 3.1).
- `MeasureTheory.Integrable.ae_eq_of_fourier_eq`: uniqueness of the Fourier transform (§§2.1 and
  3.2); `MeasureTheory.MemLp.tendsto_eLpNorm_comp_add_sub`: continuity of translation (§2.1);
  `MeasureTheory.eLpNorm_convolution_le`: Young's inequality (Layers 1 and 2).

## Prior formalization

[lean-plasma](https://github.com/bjbraams/lean-plasma) (B. Braams, Apache 2.0), at the commit
`800389f`, proves the following cases without `sorry` for complex-valued continuous functions.
Module names are relative to `Alpha/Mathematics/ForMathlib/`.

- Existence and uniqueness for bounded `k` and `f`, and the bound for small kernels (§1.2):
  `VolterraDecay`.
- §3.3 for simple poles and `c ≤ 0`, if `k` and `f` decay exponentially at a rate larger than `−c`
  and `k̂(z) = O(|Im z|⁻²)`, with a constant that may depend on `f`: `VolterraResidues`, with the
  transforms in `HalfLineFourier`. The proof shifts the contour.

J. Bedrossian, *Formalization of Landau damping in the Vlasov–Poisson equations in Lean* (arXiv
2609.16801), solves the Volterra equation of the linearized problem by a fixed point argument for
small kernels; the paper states that the theory with the Laplace transform is not formalized (p. 5).

The targets above are more general, and the statements of these projects are not prescriptive.

## References

- [GLS] G. Gripenberg, S.-O. Londen and O. Staffans, *Volterra Integral and Functional Equations*,
  Encyclopedia of Mathematics and its Applications 34, Cambridge University Press, 1990.
- [MV] C. Mouhot and C. Villani, *On Landau damping*, Acta Mathematica 207 (2011), 29–201. The page
  numbers are those of arXiv 0904.2760v5.
- [Pr] J. Prüss, *Evolutionary Integral Equations and Applications*, Monographs in Mathematics 87,
  Birkhäuser, 1993.
