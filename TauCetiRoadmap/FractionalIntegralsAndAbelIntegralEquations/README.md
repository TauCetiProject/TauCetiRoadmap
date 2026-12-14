# Roadmap: Integral Transforms: Fractional Integrals and Abel Integral Equations

**Summary.** Riemann–Liouville integrals `I^α f(x) = Γ(α)⁻¹ ∫ (x − y)^{α−1} f(y) dy` interpolate
the iterated integrals of calculus, and the equation `I^α f = φ` is Abel's integral equation.
This roadmap builds the calculus of these operators for complex orders `α` with `Re α > 0`, on an
interval with an arbitrary base point, on the half-line from the right (the Weyl integral), in
the quadratic Erdélyi–Kober form, and as the Abel transform of radial functions. It proves:

- for `f ∈ Lᵖ(a, b)` with `1 ≤ p ≤ ∞`, that `I^α_{a+} f` converges absolutely almost everywhere
  and lies in `Lᵖ(a, b)` with Young's constant `(b − a)^{Re α}/(Re α |Γ(α)|)`; the power rule; and
  the semigroup law `I^α I^β = I^{α+β}` almost everywhere, and at every point when
  `Re α + Re β ≥ 1`;
- for the derivative `D^α_{a+} = (d/dx)^{m+1} I^{m+1−α}_{a+}` (`m = ⌊Re α⌋`), the power rule for
  `(x − a)^β` with `Re β > −1`, that it is a left inverse of `I^α_{a+}` on `L¹(a, b)`, that
  `I^α_{a+}` is injective there, and Marchaud's form of `D^α` for `C¹` functions when
  `0 < Re α < 1`;
- for `0 < Re α < 1`, that Abel's equation `I^α_{a+} f = φ` has a solution in `L¹(a, b)` exactly
  when `I^{1−α}_{a+} φ` agrees almost everywhere with an absolutely continuous function vanishing
  at `a`; that for absolutely continuous `φ` the solution is
  `Γ(1 − α)⁻¹ [(x − a)^{−α} φ(a) + ∫_a^x (x − y)^{−α} φ′(y) dy]`; and the composition formula
  `I^α g′ = φ − g(a) (x − a)^{α−1}/Γ(α)` for an absolutely continuous representative `g` of
  `I^{1−α} φ`;
- for the Weyl integral `I^α_− f(x) = Γ(α)⁻¹ ∫_0^∞ t^{α−1} f(x + t) dt`, convergence almost
  everywhere on `(a, ∞)` when `∫_a^∞ |f(y)| y^{Re α − 1} dy < ∞`, the semigroup law, fractional
  integration by parts against `I^α_+`, and the power pair;
- the Mellin multipliers `Γ(1 − α − s)/Γ(1 − s)` of `I^α_+` and `Γ(s)/Γ(s + α)` of `I^α_−`, each
  acting on `mellin f (s + α)`;
- for the Erdélyi–Kober integrals, the substitution identities with the quadratic operators, the
  power pair, the composition law `I^β_{η+α} I^α_η = I^{α+β}_η`, and an operator of every complex
  order that agrees with the integral for `Re α > 0` and inverts `I^α_η` by `I^{−α}_{η+α}`;
- for the Abel transform `A f(x) = 2 ∫_x^∞ f(r) r (r² − x²)^{−1/2} dr`, the identity
  `A = √π I^{1/2}_{−,2}`, the Gaussian and disc pairs, and the inversion
  `f(r) = −(π r)⁻¹ d/dr ∫_r^∞ A f(x) x (x² − r²)^{−1/2} dx` almost everywhere for `r f(r)`
  integrable, with its derivative form for `C¹` data of compact support.

It is a synthesis of several monographs and handbooks (Rubin, Debnath–Bhatta, Sneddon,
Yakubovich–Luchko, Bracewell and the Deans chapter of Poularikas), not a transcription of any
one of them. It extends FractionalCalculusAndMittagLeffler, which owns the real-order calculus
with base point `0` (its §§1.1, 2.1 and 2.2 are the real, base-`0` cases of Layers 1–3 here, and
serve as Checks); it takes the weighted spaces `X_c` and the `X²_c ⋆ X_c` convolution from
MellinTransformOnWeightedSpaces §§1.1 and 4.3; and it consumes Tau Ceti's
real-order Riemann–Liouville and Weyl integrals and its Mellin convolution theorem.
RadonTransform, a roadmap of the same family, builds on the quadratic Weyl integral of Layer 6
and the Abel transform of Layer 7.

## How to read the build

Layer 1 defines the left and right Riemann–Liouville integrals of complex order on an interval
and proves integrability, the power rule and the semigroup law. Layer 2 defines the derivative of
complex order and proves its power rule, the left-inverse property, injectivity and Marchaud's
form. Layer 3 solves Abel's equation. Layer 4 treats the Weyl integral on the half-line, Layer 5
the Mellin transforms of both half-line operators, Layer 6 the Erdélyi–Kober operators and
Layer 7 the Abel transform. Layer 2 uses Layer 1; Layer 3 uses Layers 1 and 2; Layer 4 uses
Layer 1 (for the duality of 4.2); Layer 5 uses Layers 1 and 4 and MellinTransformOnWeightedSpaces
§§1.1 and 4.3; Layer 6 uses Layers 1, 4 and 5; Layer 7 uses Layers 4 and 6. Every bold
headline with a Lean name is stated in `Suggested.lean`; the other headlines are targets of the
same standing, stated in prose.

## Conventions

- **Orders and the Gamma function.** Orders `α`, `β` and Erdélyi–Kober indices `η` are complex.
  `Complex.Gamma` vanishes at `0, −1, −2, …`, so `(Complex.Gamma α)⁻¹` is the reciprocal Gamma
  function `1/Γ`, and the integral operators of order `0, −1, …` are the junk value `0`. Every
  headline about an integral operator assumes `Re α > 0`, except fractional integration by parts
  (4.2), which is Fubini's theorem alone and holds for every complex `α`. Operators of other
  orders are defined separately: the derivative of 2.1 and the Erdélyi–Kober operator of every
  order of 6.2.
- **Data.** Functions are `ℝ → E` for a complex Banach space `E` (complete, so that Bochner
  integrals are not the junk value `0` of an incomplete space); the statements of Layers 3 and
  5 and the scalar pairs are for `ℂ`-valued or real-valued functions. Integrability on an interval
  is `IntegrableOn f (Ioo a b)`, and identities on an interval hold almost everywhere for
  `volume.restrict (Ioo a b)`. Absolute continuity is Mathlib's `AbsolutelyContinuousOnInterval`.
- **Complex parameters.** Rubin §2.1.1, p. 38, assumes real `α` and real-valued `φ` for
  Theorems 2.5 and 2.7 and Definition 2.6; the statements of 2.1 and 3.1 for complex `α` and
  complex-valued data are adaptations, and their routes do not use reality.
- **Powers.** `(x − y)^{α−1}` is `((x - y : ℝ) : ℂ) ^ (α - 1)`, Mathlib's principal power, which
  for a positive base is the power through the real logarithm. Only positive bases enter the
  statements; the values at the diagonal `y = x` sit on a null set.
- **Base point.** `I^α_{a+} f(x)` is an interval integral from `a` to `x` and is used only at
  `x > a`; to the left of `a` it takes values of no meaning, which no statement reads. The right
  integral `I^α_{b−}` is used only at `x < b`.
- **Derivatives** are Mathlib's two-sided `iteratedDeriv`. The derivative of order `α` is
  `riemannLiouvilleDerivFrom α a f = (d/dx)^{m+1} I^{m+1−α}_{a+} f` with `m = ⌊Re α⌋₊`, as in
  Rubin (2.1.8)–(2.1.9), p. 37. For `Re α < 0` it is `(d/dx) I^{1−α}_{a+}`, an integral operator.
- **The Weyl integral** `weylIntegral α f x` is the Bochner integral
  `Γ(α)⁻¹ ∫_0^∞ t^{α−1} f(x + t) dt`; its convergence is an integrability statement, never read
  off from a value.
- **Mellin transforms** are Mathlib's `mellin`, with `MellinConvergent f s` for `f ∈ X_{Re s}`
  and `HasMellin f s m` for convergence with value `m`, as in MellinTransformOnWeightedSpaces §1.1.
  The Mellin convolution `(F ⋆ k)(x) = ∫_0^∞ F(y) k(x/y) dy/y` and its convolution theorem are
  Tau Ceti's (`TauCeti/Analysis/MellinTransform/Convolution.lean`).
- **The Erdélyi–Kober integrals** follow Rubin (2.6.1)–(2.6.2), p. 64 (`η` complex here), and the
  quadratic operators `I^α_{±,2}` follow Rubin (2.6.8)–(2.6.9), p. 65. `D` denotes
  `(2t)⁻¹ d/dt` in Layer 6.
- **The Abel transform** of a radial profile `f` on `(0, ∞)` is
  `euclideanAbelTransform f x = 2 ∫_x^∞ f(r) r (r² − x²)^{−1/2} dr`, the transform `A₃` of Deans
  (8.118c), p. 8-24, and the projection of the radial function `f(|y|)` on `ℝ²` onto a line. The
  name keeps it apart from Tau Ceti's hyperbolic Abel transform in
  `TauCeti/Geometry/Hyperbolic/AbelTransform.lean`.
- **Names.** The derivative is `riemannLiouvilleDerivFrom` because
  FractionalCalculusAndMittagLeffler §2.1 owns the real-order derivative with base point `0` under
  the plain name; 2.1 here states how the two agree.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.FractionalIntegralsAndAbelIntegralEquations`.

## Layer 1: Riemann–Liouville integrals on an interval

### 1.1 Definitions, integrability and the bridge to real order

Sources: Rubin (2.1.1)–(2.1.2), p. 35, and the `Lᵖ` boundedness stated before (2.1.3), p. 36;
Debnath–Bhatta (6.2.1), p. 312; Sneddon (3-16-1), p. 207.

**Definitions** (`riemannLiouvilleIntegral`, `riemannLiouvilleIntegralRight`).
`I^α_{a+} f(x) = Γ(α)⁻¹ ∫_a^x (x − y)^{α−1} f(y) dy` and
`I^α_{b−} f(x) = Γ(α)⁻¹ ∫_x^b (y − x)^{α−1} f(y) dy`.

**Bridge** (`riemannLiouvilleIntegral_ofReal_zero_eq_fractionalIntegral`). For real `μ`, every
`f` and `x ≥ 0`, `I^μ_{0+} f(x)` is Tau Ceti's `TauCeti.fractionalIntegral μ f x`.

Route: on `[0, x]` the base `x − y` is nonnegative, so `Complex.ofReal_cpow` turns the complex
power into the real one, and `Complex.Gamma` restricts to the real Gamma function on reals. The
statement is kept as the interface through which FractionalCalculusAndMittagLeffler §§1.1–1.3
and Tau Ceti's `TauCeti.fractionalIntegral_rpow` apply to the operators here.

**Integrability and Young's bound** (`memLp_riemannLiouvilleIntegral`). Let `Re α > 0`,
`1 ≤ p ≤ ∞` and `f ∈ Lᵖ(a, b)`. Then the integral defining `I^α_{a+} f(x)` converges absolutely
for almost every `x ∈ (a, b)`, `I^α_{a+} f ∈ Lᵖ(a, b)`, and
`‖I^α_{a+} f‖_{Lᵖ(a,b)} ≤ (b − a)^{Re α}/(Re α |Γ(α)|) ‖f‖_{Lᵖ(a,b)}`.

Route: `I^α_{a+} f` is the convolution of `f 1_{(a,b)}` with the kernel
`k(t) = t^{α−1} 1_{(0, b−a)}(t)/Γ(α)`, whose `L¹` norm is the constant; Tonelli gives the absolute
convergence and Young's inequality (Tau Ceti, `TauCeti/Analysis/Convolution/Young.lean`) the
bound. At `p = 1`, real `α` and `a = 0`, this is the bound of
FractionalCalculusAndMittagLeffler §1.1 with the constant `T^α/Γ(α + 1)`, the same number.

**Checks.**

- Negative control for the junk value: `riemannLiouvilleIntegral 0 a f = 0` for every `f`,
  because `(Complex.Gamma 0)⁻¹ = 0`; the identity `I^0 = id` of the sources fails, which is why
  every headline assumes `Re α > 0`.
- Negative control for completeness: in an incomplete `E` every Bochner integral is `0`, so
  `riemannLiouvilleIntegral α a f = 0` for all `f` and the left inverse of 2.1 would assert
  `f = 0`; hence the standing hypothesis that `E` is complete.
- The bridge at `μ = 1/2`, `f = 1`, `x = 1.2`: both sides are `2 (1.2/π)^{1/2} = 1.2360774465…`.
- Negative control for `x ≥ 0`: at `x = −1`, `μ = 1/2`, `f = 1` the left side is
  `2i/√π = 1.1283791671… i` (principal power of a negative base), while
  `TauCeti.fractionalIntegral` gives `0` (Mathlib's real power of a negative base `−u` is
  `u^{−1/2} cos(−π/2) = 0`); the two operators differ to the left of the base point.
- Young's constant at `α = 1/2 + 2i` on `(0, 1)`: `1/((1/2) |Γ(1/2 + 2i)|) = 18.4636335724…`. For
  `f_n = n 1_{(0, 1/n)}` (norm `1`) the norms `‖I^α f_n‖_{L¹(0,1)}` are `13.8653…`, `17.1084…`,
  `18.0450…` at `n = 10, 100, 1000`, increasing to the constant.
- Negative control for Young's constant: the constant with `|α|` in place of `Re α`,
  `4.4780889089…`, is exceeded already at `n = 10`.
- `I^α_{b−} 1(x) = (b − x)^α/Γ(α + 1)`: at `α = 0.4 + 0.7i`, `b = 1.5`, `x = 1.1` both sides are
  `0.7874105379… − 0.5975516385…i`.
- Negative control for the side: the left-sided value `(x − a)^α/Γ(α + 1)` at the same data and
  `a = 0.3` is `1.2868088207… − 0.2128941545…i`.
- The right power rule `I^α_{b−} (b − y)^{β−1} = Γ(β)/Γ(α + β) (b − x)^{α+β−1}`: at
  `α = 0.4 + 0.7i`, `β = 0.6 − 0.3i`, `b = 1.5`, `x = 1.1` both sides are
  `1.4029854088… + 0.3782724557…i`.

*Needs:* Mathlib's Fubini–Tonelli and `Complex.ofReal_cpow`; Tau Ceti's
`TauCeti.fractionalIntegral` and Young's inequality.

### 1.2 Power rule and semigroup law

Sources: Rubin Example 2.1, (2.1.4), and Lemma 2.2, (2.1.5), p. 36; Debnath–Bhatta (6.2.6) and
(6.2.8), p. 312.

**Power rule** (`riemannLiouvilleIntegral_sub_cpow`). For `Re α > 0`, `Re β > 0` and `x > a`,
`I^α_{a+} (y − a)^{β−1} = Γ(β)/Γ(α + β) (x − a)^{α+β−1}`.

**Semigroup law almost everywhere**
(`riemannLiouvilleIntegral_riemannLiouvilleIntegral_ae`). For `Re α, Re β > 0` and `f`
integrable on `(a, b)`, `I^α_{a+} I^β_{a+} f = I^{α+β}_{a+} f` almost everywhere on `(a, b)`.

**Semigroup law at every point**
(`riemannLiouvilleIntegral_riemannLiouvilleIntegral_of_one_le`). If moreover
`Re α + Re β ≥ 1`, `x ≥ a` and `f` is integrable on `(a, x)`, the identity holds at `x`.

- Target in prose: the reflection identity `I^α_{a+} f(x) = I^α_{b−} (f(a + b − ·))(a + b − x)`
  (Rubin (2.1.3), p. 36), by the substitution `y ↦ a + b − y`; with it, the right-sided semigroup
  law `I^α_{b−} I^β_{b−} = I^{α+β}_{b−}` almost everywhere on `(a, b)` follows from the left one.
- Target in prose: commutativity `I^α_{a+} I^β_{a+} f = I^β_{a+} I^α_{a+} f` almost everywhere,
  from the semigroup law applied twice (Debnath–Bhatta (6.2.6), p. 312).

Route: substitute `y = a + (x − a) u` and use the Beta integral
(`Complex.Gamma_mul_Gamma_eq_betaIntegral`) for the power rule. For the semigroup law, Fubini on
the triangle `a < t < y < x` and the inner integral
`∫_t^x (x − y)^{α−1} (y − t)^{β−1} dy = B(α, β) (x − t)^{α+β−1}` (Rubin's proof of Lemma 2.2);
Tonelli applied to `|f|` gives the absolute convergence almost everywhere, and at a point `x` the
bound `(x − t)^{Re α + Re β − 1} ≤ (x − a)^{Re α + Re β − 1}` when `Re α + Re β ≥ 1` gives it at
`x`.

**Checks.**

- The power rule at `α = 0.3 + 0.4i`, `β = 0.7 − 0.5i`, `a = 0.2`, `x = 1.2`: both sides are
  `0.8717930427… + 0.4174081562…i`.
- The semigroup law at `α = 0.3 + 0.4i`, `β = 0.5 − 0.2i`, `a = 0.2`, `x = 1.2`,
  `f(t) = e^t cos 3t`: `I^{α+β}_{a+} f(x) = −1.3724904… + 0.3828142…i`, and nested quadrature of
  `I^α I^β f(x)` agrees to six digits.
- The reflection identity at `α = 0.4 + 0.7i`, `a = 0.3`, `b = 1.5`, `x = 1.1`,
  `f(t) = e^t cos 3t`: both sides are `−1.5657257501… + 1.8292061721…i`.
- At real orders and `a = 0` the semigroup law is FractionalCalculusAndMittagLeffler §1.1.
- At real orders and `a = 0` the power rule is Tau Ceti's `TauCeti.fractionalIntegral_rpow`
  (which FractionalCalculusAndMittagLeffler §1.2 consumes):
  `I^μ t^β = Γ(β + 1)/Γ(β + μ + 1) x^{β+μ}` at `μ = 0.3`, `β = −0.4`, `x = 1.2` is
  `1.3683771322…` there and here (with `β` here shifted by one).

*Needs:* 1.1; Mathlib's Fubini–Tonelli and `Complex.Gamma_mul_Gamma_eq_betaIntegral`.

## Layer 2: The Riemann–Liouville derivative of complex order

### 2.1 Definition, power rule, left inverse and injectivity

Sources: Rubin (2.1.6)–(2.1.10), Example 2.3, (2.1.11), and Lemma 2.4, (2.1.12), p. 37, and
Theorem 2.5, (2.1.14), p. 38; Debnath–Bhatta (6.2.24)–(6.2.25), p. 314.

**Definition** (`riemannLiouvilleDerivFrom`). `D^α_{a+} f = (d/dx)^{m+1} I^{m+1−α}_{a+} f` with
`m = ⌊Re α⌋₊`.

**Power rule** (`riemannLiouvilleDerivFrom_sub_cpow`). For every complex `α`, `Re β > −1` and
`x > a`, `D^α_{a+} (y − a)^β = Γ(β + 1)/Γ(β + 1 − α) (x − a)^{β−α}`, with `1/Γ = 0` at the
poles.

**Left inverse** (`riemannLiouvilleDerivFrom_riemannLiouvilleIntegral`). For `Re α > 0` and `f`
integrable on `(a, b)`, `D^α_{a+} I^α_{a+} f = f` almost everywhere on `(a, b)`.

**Injectivity** (`ae_eq_zero_of_riemannLiouvilleIntegral`). For `Re β > 0`, if `u` is integrable
on `(a, b)` and `I^β_{a+} u = 0` almost everywhere on `(a, b)`, then `u = 0` almost everywhere
there.

- Target in prose: the right-sided derivative `D^α_{b−} = (−d/dx)^{m+1} I^{m+1−α}_{b−}` (Rubin
  (2.1.10), p. 37), its power rule for `(b − y)^β` and its left-inverse property, by the
  reflection identity of 1.2.
- Target in prose: at real `α ≥ 0`, base point `0` and `x > 0`, `D^α_{0+} f(x)` is the derivative
  of FractionalCalculusAndMittagLeffler §2.1, by the bridge of 1.1 applied to `I^{m+1−α}` on a
  neighbourhood of `x` in `(0, ∞)`; both use `m = ⌊α⌋₊ + 1` derivatives.

Route: power rule from 1.2 for `I^{m+1−α}` (with `Re(m + 1 − α) > 0`), then `m + 1` derivatives
of `(x − a)^{β+m+1−α}` give the falling factorial `Γ(β + m + 2 − α)/Γ(β + 1 − α)`. Left inverse:
`I^{m+1−α} I^α f = I^{m+1} f` at every point by the everywhere semigroup law of 1.2
(`Re(m + 1) ≥ 1`), then `m + 1` applications of the Lebesgue differentiation theorem
(`IntervalIntegrable.ae_hasDerivAt_integral`). Injectivity: apply `I^{m+1−β}` to get
`I^{m+1} u = 0` almost everywhere, hence everywhere by continuity, and differentiate (Rubin's
Theorem 2.5).

**Checks.**

- The power rule at `α = 0.6 + 0.3i`, `β = 0.4`, `a = 0.2`, `x = 1.2`: both sides are
  `0.8104835460… − 0.2251325426…i` (left side by differentiating `I^{1−α}` numerically).
- Integer order: `D^1_{a+} f = f′`, since `m = 1` and `d²/dx² ∫_a^x f = f′`; at
  `f(t) = e^t cos 3t`, `a = 0.2`, `x = 1.2` both are `1.4303160436…`.
- Negative control for the reciprocal Gamma at poles: `D^{1/2}_{a+} (y − a)^{−1/2} = 0` because
  `I^{1/2}_{a+} (y − a)^{−1/2} = Γ(1/2) = 1.7724538509…` is constant; the power rule gives
  `Γ(1/2)/Γ(0)`, which is `0` only with `1/Γ(0) = 0`.
- Left inverse on powers: `D^α I^α (y − a)^{β−1} = Γ(β)/Γ(α + β) · Γ(α + β)/Γ(β) (x − a)^{β−1}`,
  the composite of the two power rules.
- Negative control for injectivity: `riemannLiouvilleIntegral 0 a u = 0` for every `u`, so the
  hypothesis `Re β > 0` cannot be dropped.

*Needs:* 1.1, 1.2; Mathlib's `iteratedDeriv` and `IntervalIntegrable.ae_hasDerivAt_integral`.

### 2.2 Marchaud's form

Sources: Rubin Remark 2.8, (2.1.17)–(2.1.18), p. 39.

**Marchaud's form** (`riemannLiouvilleDerivFrom_eq_marchaud`). For `0 < Re α < 1`, `φ` of class
`C¹` on `[a, b]` and `x ∈ (a, b)`,
`D^α_{a+} φ(x) = φ(x)/(Γ(1 − α) (x − a)^α) + α/Γ(1 − α) ∫_a^x (φ(x) − φ(y))/(x − y)^{1+α} dy`.

Route, pointwise at every `x ∈ (a, b)`:

1. Write `φ = φ(a) + I^1_{a+} φ′` on `[a, b]` (fundamental theorem of calculus, `φ′` continuous).
2. The power rule and the everywhere semigroup law of 1.2 (`Re((1 − α) + 1) ≥ 1`) give, at every
   point of `[a, b]`, `I^{1−α}_{a+} φ = I^1_{a+} ψ` with
   `ψ(x) = Γ(1 − α)⁻¹ [(x − a)^{−α} φ(a) + ∫_a^x (x − y)^{−α} φ′(y) dy]`, the function that 3.1
   calls `abelSolution α a φ`.
3. `ψ` is continuous on `(a, b)` because `φ′` is continuous on `[a, b]`.
4. The fundamental theorem of calculus gives `D^α_{a+} φ(x) = ψ(x)` at every `x ∈ (a, b)`.
5. Write `φ′(y) dy` as `d[φ(y) − φ(x)]` and integrate by parts on `[a, x − ε]`, letting `ε → 0`
   (Rubin's remark); the boundary term at `x` vanishes because `|φ(x) − φ(y)| ≤ C |x − y|` and
   `Re α < 1`.

**Checks.**

- At `α = 0.4 + 0.3i`, `a = 0`, `x = 0.9`, `φ(t) = e^t cos t + 2`: Marchaud's form, the explicit
  solution of 3.1 and the numerical derivative of `I^{1−α} φ` are all
  `2.7398174924… − 1.1123869272…i`.

*Needs:* 1.2, 2.1.

## Layer 3: Abel's integral equation

### 3.1 Solvability, the explicit solution and the composition formula

Sources: Rubin (2.1.13), Theorem 2.5, (2.1.14), p. 38, Theorem 2.7, (2.1.16), and
Proposition 2.10, (2.1.19), p. 39; Sneddon (3-16-6)–(3-16-10), pp. 208–209; Debnath–Bhatta
(6.4.1)–(6.4.4), p. 318.

**Definition** (`abelSolution`).
`abelSolution α a φ x = Γ(1 − α)⁻¹ [(x − a)^{−α} φ(a) + ∫_a^x (x − y)^{−α} φ′(y) dy]`.

**Solvability** (`exists_riemannLiouvilleIntegral_eq_iff`). For `0 < Re α < 1` and `φ`
integrable on `(a, b)`: there is `f` integrable on `(a, b)` with `I^α_{a+} f = φ` almost
everywhere on `(a, b)` if and only if there is `g` absolutely continuous on `[a, b]` with
`g(a) = 0` and `g = I^{1−α}_{a+} φ` almost everywhere on `(a, b)`.

**Explicit solution** (`integrableOn_abelSolution_and_riemannLiouvilleIntegral`). For
`0 < Re α < 1` and `φ` absolutely continuous on `[a, b]`, `abelSolution α a φ` is integrable on
`(a, b)` and `I^α_{a+} (abelSolution α a φ) = φ` almost everywhere on `(a, b)`.

**Composition formula** (`riemannLiouvilleIntegral_deriv_ae_eq`). For `0 < Re α < 1`, `φ`
integrable on `(a, b)` and `g` absolutely continuous on `[a, b]` with `g = I^{1−α}_{a+} φ` almost
everywhere on `(a, b)`: `I^α_{a+} g′ = φ − g(a) (x − a)^{α−1}/Γ(α)` almost everywhere on `(a, b)`.

- Target in prose: uniqueness, that two integrable solutions of `I^α_{a+} f = φ` agree almost
  everywhere and equal `D^α_{a+} φ` (Rubin Theorem 2.5, p. 38), from injectivity (2.1) and the
  left inverse (2.1).
- Target in prose: the classical form, `∫_a^x f(y) (x − y)^{−1/2} dy = φ(x)` with `φ` absolutely
  continuous has the solution `π^{−1} [φ(a) (x − a)^{−1/2} + ∫_a^x φ′(y) (x − y)^{−1/2} dy]`, the
  case `α = 1/2` of the explicit solution after `Γ(1/2)² = π` (Sneddon (3-16-10), p. 209, with
  `g(a) = 0`; Debnath–Bhatta (6.4.4), p. 318).
- Target in prose: the right-sided equation `I^α_{b−} f = φ` and its solution (Sneddon
  (3-16-11)–(3-16-12), p. 209), by reflection.

Route: Rubin's proofs. Explicit solution: the fundamental theorem of calculus for absolutely
continuous complex functions (Tau Ceti, in
`TauCeti/MeasureTheory/Integral/IntervalIntegral/AbsolutelyContinuousFun.lean`) writes
`φ = φ(a) + I^1 φ′`; the power rule with `β = 1 − α` and the semigroup law turn this into
`φ = I^α [abelSolution α a φ]`. Composition formula: `g = g(a) + I^1 g′`; apply `I^{1−α}` and
`I^α` and use the semigroup law, `I^{1−α} (x − a)^{α−1} = Γ(α)` and injectivity of `I^{1−α}`
(Rubin's proof of Proposition 2.10). Solvability: if `f` solves the equation, `g = I^1 f` is
absolutely continuous, vanishes at `a`, and equals `I^{1−α} φ` by the semigroup law; conversely,
the composition formula with `g(a) = 0` gives `f = g′`. Mathlib's
`AbsolutelyContinuousOnInterval.integral_deriv_eq_sub` is real-valued; the complex form is Tau
Ceti's.

**Checks.**

- At `α = 0.4 + 0.3i`, `a = 0`, `x = 0.9`, `φ(t) = e^t cos t + 2`: quadrature of
  `I^α [abelSolution α a φ](x)` gives `3.5289138…`, and `φ(0.9) = 3.5289138118…`.
- Negative control for the boundary term: without the term `(x − a)^{−α} φ(a)` the same
  quadrature gives `0.5289138…`, which is `φ(x) − φ(a)`.
- For constant `φ = c`, `abelSolution α a φ = c (x − a)^{−α}/Γ(1 − α)` and the power rule of 1.2
  with `β = 1 − α` gives `I^α` of it equal to `c`.
- Negative control for solvability (cf. Rubin Remark 2.9, p. 39): `φ = (x − a)^{α−1}` is
  integrable with `D^α φ = 0`, but `I^{1−α} φ = Γ(α)` is a constant that does not vanish at `a`
  (`Γ(0.4 + 0.3i) = 1.3419819788… − 1.0362830129…i`), so no integrable `f` has `I^α f = φ`.
- The composition formula for the same `φ`, with `g = Γ(α)` and `g′ = 0`, gives
  `0 = φ − Γ(α)(x − a)^{α−1}/Γ(α)`, consistently.
- At real `α` and `a = 0` the composition formula is the correction term of
  FractionalCalculusAndMittagLeffler §2.2.

*Needs:* 1.2, 2.1; Mathlib's `AbsolutelyContinuousOnInterval`; Tau Ceti's fundamental theorem
of calculus for absolutely continuous functions with values in a finite-dimensional space.

## Layer 4: The Weyl integral on the half-line

### 4.1 Definition, convergence and the semigroup law

Sources: Rubin (2.2.2)–(2.2.3), p. 40, (2.2.5), Lemma 2.12, (2.2.6), p. 41, and (2.2.7)–(2.2.8),
p. 42; Debnath–Bhatta Definition 8.5.1, (8.5.1)–(8.5.2), p. 381, and (8.5.7)–(8.5.8), p. 382;
Sneddon (4-2-24), p. 271.

**Definition** (`weylIntegral`). `I^α_− f(x) = Γ(α)⁻¹ ∫_0^∞ t^{α−1} f(x + t) dt`.

**Bridge** (`weylIntegral_ofReal_eq_weylFractionalIntegral`). For real `a`, every `f` and every
`c`, `I^a_− f(c)` is Tau Ceti's `TauCeti.weylFractionalIntegral a f c`.

Route: translate `w = c + t` and use `Complex.ofReal_cpow` for `t > 0`. With the bridge, Tau
Ceti's semigroup law, differentiation, injectivity (`TauCeti.eqOn_of_eqOn_weylFractionalIntegral`)
and surjectivity onto smooth functions (`TauCeti.exists_weylFractionalIntegral_eqOn`) for
continuous data vanishing near `∞` apply to the operator here.

**Convergence** (`ae_integrableOn_weylIntegrand`). Let `Re α > 0`, `a > 0`, and
`∫_a^∞ |f(y)| y^{Re α − 1} dy < ∞`. Then for almost every `x > a` the integral defining
`I^α_− f(x)` converges absolutely.

**Semigroup law** (`weylIntegral_weylIntegral`). For `Re α, Re β > 0`, `f` a.e.-strongly
measurable and `x` with `∫_0^∞ t^{Re α + Re β − 1} |f(x + t)| dt < ∞`,
`I^α_− I^β_− f(x) = I^{α+β}_− f(x)`.

- Target in prose: divergence (Rubin Lemma 2.12, second statement, p. 41): if `f ≥ 0` is locally
  integrable on `[a, ∞)` and `∫_a^∞ f(y) y^{Re α − 1} dy = ∞`, then the lower integral
  `∫⁻_0^∞ t^{Re α − 1} f(x + t) dt` is `∞` at every `x ≥ a`; route: compare
  `(y − x)^{Re α − 1}` with `y^{Re α − 1}` on `y ≥ 2 max(x, 1)`, as in Rubin's proof.
- Target in prose: the inversion `I^α_− f(x) = x^{α−1} I^α_+ f₁(1/x)` with
  `f₁(y) = y^{−α−1} f(1/y)` for `x > 0` (Rubin (2.2.3), p. 40), by the substitution `y ↦ 1/y` in
  both integrals; and composition with powers (Rubin (2.2.9), p. 42), from the semigroup law of
  1.2 through this inversion.

Route: convergence by Tonelli on `(a, b) × (0, ∞)`, which bounds `∫_a^b |I^α_− f|` by a multiple
of `∫_a^∞ |f(y)| y^{Re α − 1} dy` (Rubin's proof); the semigroup law by Fubini and the Beta
integral, as in 1.2, with the hypothesis at `x` as the Tonelli bound.

**Checks.**

- The bridge at `a = 1/2`, `f = e^{−y}`, `c = 0.7`: both sides are `e^{−0.7} = 0.4965853037…`.
- The semigroup law at `α = 0.3 + 0.2i`, `β = 0.6`, `x = 0.7`, `f(y) = (1 + y)^{−3}`: by the power
  pair of 4.2 applied twice, both sides are `Γ(3 − α − β)/2 (1 + x)^{α+β−3}`, that is
  `0.1696233077… + 0.0014557241…i`, and nested quadrature agrees to five digits.
- `I^α_− e^{−y} = e^{−x}` for `Re α > 0` (Rubin Example 2.11, (2.2.4), p. 40).
- Negative control for convergence: for `f(y) = y^{−0.3}` and `α = 0.3 + 0.2i`,
  `∫^∞ y^{−0.3} y^{Re α − 1} dy = ∫^∞ y^{−1} dy` diverges; the truncated integrals
  `∫_0^N t^{−0.7} (0.7 + t)^{−0.3} dt` are `7.889…`, `12.492…`, `17.097…` at `N = 10², 10⁴, 10⁶`,
  growing like `log N`, and `weylIntegral α f x` is the junk value `0`.

*Needs:* 1.2 (for the inversion); Mathlib's Fubini–Tonelli and the Beta integral; Tau Ceti's
`TauCeti.weylFractionalIntegral`.

### 4.2 Fractional integration by parts and pairs

Sources: Rubin (2.2.5), p. 41, and (2.2.10), p. 42; Debnath–Bhatta (8.5.3)–(8.5.4), p. 382, and
(8.5.29), p. 386.

**Fractional integration by parts**
(`integral_mul_riemannLiouvilleIntegral_eq_integral_mul_weylIntegral`). For a.e.-strongly
measurable `f`, `φ` on `(0, ∞)` with `∫∫_{0<y<x} |f(x)| (x − y)^{Re α − 1} |φ(y)| < ∞`,
`∫_0^∞ f I^α_+ φ = ∫_0^∞ φ I^α_− f`.

The identity needs no hypothesis on `α`: under the absolute convergence it is Fubini's theorem
for every complex `α`, and at the poles of `Γ` both sides are `0`.

**Power pair** (`weylIntegral_cpow_neg`). For `0 < Re α < Re μ` and `x > 0`,
`I^α_− y^{−μ} = Γ(μ − α)/Γ(μ) x^{α−μ}`.

- Target in prose: the exponential pair `I^α_− e^{−a y} = a^{−α} e^{−a x}` for `Re a > 0`
  (Debnath–Bhatta (8.5.3), p. 382), by the substitution `t ↦ t/a` and Mathlib's complex Gamma
  integral.
- Target in prose: fractional integration by parts on an interval,
  `∫_a^b g I^α_{a+} f = ∫_a^b f I^α_{b−} g` when the double integral converges absolutely (Rubin
  (2.2.10), p. 42, on the half-line), from the half-line identity above applied to `f` and `g`
  extended by zero and translated to `a = 0`.

Route: Fubini on `{0 < y < x}` for the duality. Power pair: Tau Ceti's complex Beta integral
on `(0, ∞)` (`TauCeti/Analysis/SpecialFunctions/Beta/Complex.lean`) with `b = μ − α`, which is
`∫_0^∞ t^{α−1} (x + t)^{−μ} dt = Γ(α)Γ(μ − α)/Γ(μ) x^{α−μ}`.

**Checks.**

- Duality at `α = 0.6 + 0.3i`, `f = e^{−x}`, `φ = (1 + x)^{−2}`: `I^α_− f = f`, so both sides
  are `∫_0^∞ e^{−x} (1 + x)^{−2} dx = 0.4036526376…`; quadrature of the left side agrees.
- The power pair at `α = 0.3 + 0.2i`, `μ = 1.4 − 0.3i`, `x = 0.7`: both sides are
  `1.4032414834… − 0.0220828323…i`.
- The exponential pair at `α = 0.3 + 0.2i`, `a = 1.2 + 0.5i`, `x = 0.7`: both sides are
  `0.3745445032… − 0.2149027869…i`.
- Negative control for `Re μ > Re α`: at `μ = 0.3` the integral diverges, as in the last Check of
  4.1, while `Γ(μ − α)/Γ(μ) x^{α−μ}` is a finite number.

*Needs:* 1.1, 4.1; Tau Ceti's complex Beta integral on `(0, ∞)`.

## Layer 5: Mellin transforms of fractional integrals

### 5.1 The Mellin multipliers

Sources: Sneddon (4-2-22)–(4-2-25), pp. 270–271; Debnath–Bhatta (8.5.13), p. 383; Rubin (2.2.3),
p. 40.

**Left multiplier** (`hasMellin_riemannLiouvilleIntegral`). For `Re α > 0`,
`Re s + Re α < 1` and `f ∈ X_{Re s + Re α}`, `I^α_+ f ∈ X_{Re s}` and
`mellin (I^α_+ f) s = Γ(1 − α − s)/Γ(1 − s) · mellin f (s + α)`.

**Right multiplier** (`hasMellin_weylIntegral`). For `Re α > 0`, `Re s > 0` and
`f ∈ X_{Re s + Re α}`, `I^α_− f ∈ X_{Re s}` and
`mellin (I^α_− f) s = Γ(s)/Γ(s + α) · mellin f (s + α)`.

- Target in prose: injectivity of `I^α_−` on `X_c` for `c > 0`: if `I^α_− f = I^α_− g` on
  `(0, ∞)` with `f, g ∈ X_{c + Re α}`, then `f = g` almost everywhere, from the right multiplier
  (nonzero on the line) and Tau Ceti's uniqueness of Mellin transforms on one line
  (`TauCeti/Analysis/MellinTransform/Uniqueness.lean`).
- Target in prose: the bound on `X²_c`: for `c > 0` and `f ∈ X²_{c + Re α}`, `x^α f` lies in
  `X²_c` and `I^α_− f = (x^α f) ⋆ k_−` with `k_−(u) = (1 − u)_+^{α−1}/Γ(α)` in
  `X_c`, so the convolution theorem of MellinTransformOnWeightedSpaces §4.3 gives
  `I^α_− f ∈ X²_c` with the multiplier above on the line; Young's inequality for `(0, ∞)` with
  the measure `dx/x` (Tau Ceti's Young inequality, transported by `x = e^u`) gives
  `‖I^α_− f‖_{X²_c} ≤ ‖x^α f‖_{X²_c} ‖k_−‖_{X_c} = B(c, Re α)/|Γ(α)| ‖f‖_{X²_{c+Re α}}`.

Route: following Sneddon and Debnath–Bhatta, `I^α_− f = F ⋆ k_−` (Mellin convolution) with
`F(y) = y^α f(y)` and `k_−` as above; `mellin k_− s = Γ(s)/Γ(s + α)` for `Re s > 0` (Beta
integral), `mellin F s = mellin f (s + α)` (Mathlib's `mellin_cpow_smul`), and Tau Ceti's
convolution theorem under absolute convergence at `Re s` gives the right multiplier. For the
left one, `I^α_+ f = F ⋆ k_+` with `k_+(u) = (u − 1)_+^{α−1}/Γ(α)`, whose transform is
`Γ(1 − α − s)/Γ(1 − s)` for `Re s + Re α < 1`; equivalently, apply the inversion of 4.1 and
Mathlib's `mellin_comp_inv`.

**Checks.**

- Left multiplier at `α = 0.3 + 0.2i`, `s = 0.2 + 0.5i`, `f = e^{−t}` (so
  `mellin f (s + α) = Γ(s + α)`, and `I^α_+ e^{−t} = x^α ₁F₁(1; α + 1; −x)/Γ(α + 1)`): quadrature
  of the transform and `Γ(1 − α − s) Γ(s + α)/Γ(1 − s)` are both
  `0.7012296930… − 0.3010742833…i`.
- Negative control for the side: the right multiplier in place of the left one gives
  `Γ(s) = 0.3832063249… − 1.4154189756…i`.
- Right multiplier at the same `α`, `s` and `f(y) = (1 + y)^{−3}` (so
  `mellin f z = Γ(z) Γ(3 − z)/2` and `I^α_− f = Γ(3 − α)/2 (1 + x)^{α−3}`): both sides are
  `−0.2066471037… − 0.8411729274…i`.
- At `α = 1` the left multiplier is `Γ(−s)/Γ(1 − s) = −1/s`, the integral rule of
  MellinTransformOnWeightedSpaces §2.1 for `x ↦ ∫_0^x f`; at `s = −0.5 + 0.4i` both are
  `1.2195121951… + 0.9756097560…i`.
- `I^α_− e^{−y} = e^{−x}` matches the right multiplier: `Γ(s)/Γ(s + α) · Γ(s + α) = Γ(s)`.

*Needs:* 1.1, 4.1, 4.2; MellinTransformOnWeightedSpaces §§1.1 and 4.3; Mathlib's `mellin`,
`MellinConvergent`, `HasMellin`, `mellin_cpow_smul`, `mellin_comp_inv`; Tau Ceti's Mellin
convolution theorem, uniqueness on one line and Young's inequality.

## Layer 6: Erdélyi–Kober operators

### 6.1 Erdélyi–Kober integrals and the quadratic operators

Sources: Rubin (2.6.1)–(2.6.2), p. 64, (2.6.7)–(2.6.10), p. 65; Yakubovich–Luchko Example 3.1,
(3.90)–(3.92), p. 55, and (3.98), p. 56; Sneddon Problem 5-6, p. 345.

**Definitions** (`erdelyiKoberIntegral`, `erdelyiKoberIntegralRight`,
`riemannLiouvilleIntegralSq`, `weylIntegralSq`).
`I^α_η f(t) = 2 t^{−2α−2η} Γ(α)⁻¹ ∫_0^t (t² − r²)^{α−1} r^{2η+1} f(r) dr`,
`K^α_η f(t) = 2 t^{2η} Γ(α)⁻¹ ∫_t^∞ (r² − t²)^{α−1} r^{−2α−2η+1} f(r) dr`,
`I^α_{+,2} f(t) = 2 Γ(α)⁻¹ ∫_0^t (t² − r²)^{α−1} f(r) r dr` and
`I^α_{−,2} f(t) = 2 Γ(α)⁻¹ ∫_t^∞ (r² − t²)^{α−1} f(r) r dr`.

**Quadratic substitution, left**
(`riemannLiouvilleIntegralSq_eq_riemannLiouvilleIntegral_comp_sqrt`). For `t > 0`,
`I^α_{+,2} f(t) = I^α_{0+} (f ∘ √·)(t²)`.

**Quadratic substitution, right** (`weylIntegralSq_eq_weylIntegral_comp_sqrt`). For `t > 0`,
`I^α_{−,2} f(t) = I^α_− (f ∘ √·)(t²)`.

The two substitutions (Rubin (2.6.10), p. 65) are one change of variables `u = r²` each; they are
kept as the interface that carries Layers 1, 4 and 5 to the quadratic operators and to Layer 7.

**Power pair** (`erdelyiKoberIntegral_cpow`). For `Re α > 0`, `Re(η + λ/2) > −1` and `t > 0`,
`I^α_η r^λ = Γ(η + λ/2 + 1)/Γ(η + λ/2 + 1 + α) t^λ`.

**Composition law** (`erdelyiKoberIntegral_erdelyiKoberIntegral`). For `Re α, Re β > 0`, `f`
continuous with compact support in `(0, ∞)` and `t > 0`,
`I^β_{η+α} I^α_η f(t) = I^{α+β}_η f(t)`.

- Target in prose: the semigroup laws `I^α_{±,2} I^β_{±,2} = I^{α+β}_{±,2}` (Rubin (2.6.12),
  p. 65) on the data where the integrals converge absolutely, from the substitutions and the
  semigroup laws of 1.2 and 4.1.
- Target in prose: the right composition law `K^α_η K^β_{η+α} f = K^{α+β}_η f` for the same `f`;
  route: the inversion `r ↦ 1/r` gives `K^α_η f(1/s) = I^α_{η−1} (f ∘ (·)⁻¹)(s)`, and the left
  operators with indices `η − 1` and `η + α − 1` commute (their Mellin multipliers
  `Γ(1 + η' − s/2)/Γ(1 + η' + α − s/2)`, Yakubovich–Luchko (3.98), p. 56, commute), so the left
  composition law applies.
- Target in prose: the right power pair `K^α_η r^λ = Γ(η − λ/2)/Γ(α + η − λ/2) t^λ` for
  `Re(η − λ/2) > 0`, by the same inversion.

Route: substitute `r = t (1 − v)^{1/2}` to write
`I^α_η f(t) = Γ(α)⁻¹ ∫_0^1 v^{α−1} (1 − v)^η f(t (1 − v)^{1/2}) dv`; the power pair is then a
Beta integral. Composition: Fubini on `0 < ρ < r < t` and the inner integral
`∫_ρ^t (t² − r²)^{β−1} (r² − ρ²)^{α−1} 2r dr = B(α, β) (t² − ρ²)^{α+β−1}`.

**Checks.**

- The left substitution and `I^α_{+,2} f(t) = t^{2α} I^α_0 f(t)` at `α = 0.4 + 0.3i`, `t = 1.3`,
  `f(r) = e^{−r}(1 + r)`: all three are `1.0202895054… + 0.2436721682…i`.
- The right substitution at the same `α`, `t`, `f`: both sides are
  `1.0820210187… + 0.7277720894…i`.
- `I^α_{−,2} e^{−r²} = e^{−t²}`: `0.1845195239…` at `α = 0.4 + 0.3i`, `t = 1.3`.
- Negative control for convergence of `I^α_{−,2}`: `I^α_{−,2} 1` diverges for every `Re α > 0`,
  since the truncations `(R² − t²)^α/Γ(α + 1)` have modulus `(R² − t²)^{Re α}/|Γ(α + 1)|`; at
  `α = 0.6`, `t = 1.3` they are `17.557…`, `281.095…`, `4455.511…` at `R = 10, 100, 1000`, at
  `α = 0.2 + 0.1i` their moduli are `2.7437…`, `17.370…`, `109.60…` at `R = 10, 10³, 10⁵`, and
  `weylIntegralSq α 1 t` is the junk value `0`.
- `I^α_{+,2} 1 = t^{2α}/Γ(α + 1)`: at `α = 0.4 + 0.3i`, `t = 1.3` both are
  `1.4337199085… + 0.2482897516…i`.
- Negative control for the factor `r` in the kernel: without it the same data give
  `1.5948497770… + 0.6190861487…i`.
- The power pair at `α = 0.4 + 0.3i`, `η = 0.2 − 0.1i`, `λ = 0.5 + 0.2i`, `t = 1.3`: both sides
  are `1.1012335260… − 0.0507635284…i`.
- The right power pair at the same `α`, `λ`, `t` and `η = 0.9 + 0.1i`: both sides are
  `1.7025488924… + 0.3322303930…i`.
- Negative control for `Re(η − λ/2) > 0`: at `η = λ = 0` the integrand of `K^α_0 1` behaves
  like `r^{−1}`; the truncated integrals at `R = 10, 10³, 10⁵` have moduli `6.30…`, `17.00…`,
  `27.83…`, growing like `log R`.
- The composition law at `α = 0.4 + 0.3i`, `β = 0.7 − 0.2i`, `η = 0.2 − 0.1i`, `t = 1.7` and the
  bump `f(r) = exp(−1/((r − 1/2)(2 − r)))` on `(1/2, 2)`: both sides are
  `0.0886524317… − 0.0005055376…i`.
- Negative control for the index shift: `I^β_η I^α_η f(t) = 0.1061922884… + 0.0060111639…i` for
  the same data.
- The right composition law for the same data at `t = 0.8`: both sides are
  `0.168864… + 0.007123…i`.
- Rank one of RieszDistributionsAndFractionalIntegralsOnMatrixCones: its Riemann–Liouville
  integral (§2.2) is `I^α_{0+}`, and its Kober integral of the first kind (§2.3) is
  `K⁺_{(u,a)} g(x) = x^{−u−a} Γ(a)⁻¹ ∫_0^x y^u (x − y)^{a−1} g(y) dy`; the substitution `y = r²`
  gives `I^α_η f(t) = K⁺_{(η,α)} (f ∘ √·)(t²)`, and its power rule
  `K⁺_{(u,a)} x^s = Γ(u + s + 1)/Γ(u + s + 1 + a) x^s` at `s = λ/2` is the power pair above.

*Needs:* 1.1, 1.2, 4.1, 5.1 (for the right composition law); Mathlib's Fubini–Tonelli and the
Beta integral.

### 6.2 The Erdélyi–Kober operator of every complex order

Sources: Rubin (2.6.3)–(2.6.5), p. 64, and (2.6.6)–(2.6.7), p. 65; Yakubovich–Luchko (3.99) and
(3.102), p. 56.

**Definition** (`erdelyiKober`).
`erdelyiKober α η f t = t^{−2(α+η)} D^m [t^{2(α+m+η)} I^{α+m}_η f(t)]` with `D = (2t)⁻¹ d/dt` and
`m = ⌊−Re α⌋₊ + 1`, so that `Re(α + m) > 0`.

**Agreement** (`erdelyiKober_eq_erdelyiKoberIntegral`). For `Re α > 0`, `f` smooth with compact
support in `(0, ∞)` and `t > 0`, `erdelyiKober α η f t = I^α_η f(t)`.

**Inverse** (`erdelyiKober_neg_erdelyiKoberIntegral`). For `Re α > 0`, `f` smooth with compact
support in `(0, ∞)` and `t > 0`, `erdelyiKober (−α) (η + α) (I^α_η f) t = f(t)`.

- Target in prose: `erdelyiKober 0 η f = f` and
  `erdelyiKober (−m) η f = t^{−2(η−m)} D^m [t^{2η} f]` for `m ∈ ℕ` (Rubin (2.6.3) and (2.6.5),
  p. 64), from the definition, the power pair of 6.1 at `α = 1` and the fundamental theorem of
  calculus.
- Target in prose: for fixed `η`, `f` and `t > 0`, `α ↦ erdelyiKober α η f t` is entire (Rubin,
  p. 64), since the definition with any `m` with `Re(α + m) > 0` gives the same value and
  `I^{α+m}_η f(t)` is holomorphic in `α` there.

Route: Agreement: `D [t^{2(α+1+η)} I^{α+1}_η f] = t^{2(α+η)} I^α_η f` for `Re α > 0`, by
differentiating `Γ(α + 1)⁻¹ 2 ∫_0^t (t² − r²)^α r^{2η+1} f(r) dr` under the integral sign; more
generally the definition with any `m' ≥ m` gives the same value. Inverse: with `m = ⌊Re α⌋₊ + 1`
the composition law of 6.1 gives `I^{m−α}_{η+α} I^α_η f = I^m_η f`, and
`t^{−2η} D^m [t^{2(m+η)} I^m_η f] = f` by `m` applications of the fundamental theorem of calculus.

**Checks.**

- Agreement at `α = 0.4 + 0.3i`, `η = 0.2 − 0.1i`, `t = 1.7` and the bump of 6.1: both sides are
  `0.1147331342… + 0.0143506392…i`.
- At `α = 0`: `erdelyiKober 0 η f (1.7) = f(1.7) = 0.0621765240…`.
- At `α = −1`, the definition (`m = 2`) and Rubin's (2.6.5) both give
  `−0.354578… − 0.006217…i`.
- The inverse at `α = 1/2`: `erdelyiKober (−1/2) (η + 1/2) (I^{1/2}_η f) (1.7) = 0.06217652…`,
  which is `f(1.7)`.
- Negative control for the index shift: with `η` in place of `η + 1/2` the same computation
  gives `0.0331267703… − 0.0018287388…i`.

*Needs:* 6.1; Mathlib's `deriv` and differentiation under the integral sign.

## Layer 7: The Abel transform

### 7.1 Definition, the Weyl form and pairs

Sources: Deans in Poularikas (8.115)–(8.118), p. 8-24, §8.10.3, (8.123)–(8.124) and
Examples 8.32–8.33, p. 8-25, and (8.130)–(8.134), pp. 8-28–8-29; Bracewell, "The Abel
transform", pp. 262–265, and Table 12.9, p. 264; Rubin Lemma 4.17, (4.3.4)–(4.3.5), p. 135.

**Definition** (`euclideanAbelTransform`). `A f(x) = 2 ∫_x^∞ f(r) r (r² − x²)^{−1/2} dr`.

**Weyl form** (`euclideanAbelTransform_eq_weylIntegralSq`). For `x > 0`,
`A f(x) = √π I^{1/2}_{−,2} f(x)`.

**Gaussian pair** (`euclideanAbelTransform_gaussian`). For `x > 0`,
`A [e^{−π r²}](x) = e^{−π x²}`.

**Disc pair** (`euclideanAbelTransform_indicator`). For `a ≥ 0` and `x > 0`,
`A [1_{[0,a)}](x) = 2 (a² − x²)^{1/2}`, which is `0` for `x ≥ a` (Mathlib's `Real.sqrt` of a
negative number is `0`).

- Target in prose: convergence, that `A f(x)` converges absolutely for almost every `x > 0` when
  `f` is integrable on `(a, ∞)` for every `a > 0` (Rubin Lemma 2.41, (2.6.11), p. 65, at
  `α = 1/2`), from the convergence of 4.1 through the Weyl form and the right substitution of 6.1.
- Target in prose: the pairs `A [(a² + r²)^{−1}] = π (a² + x²)^{−1/2}`,
  `A [r² e^{−r²}] = (√π/2)(2x² + 1) e^{−x²}` and `A [(1 − r²)^{1/2} 1_{[0,1)}] = (π/2)(1 − x²)`
  for `0 < x < 1` (Deans (8.133), (8.132) and (8.134), pp. 8-28–8-29), each from the Weyl form and
  a Beta integral.

The Weyl form is the definition of `I^{1/2}_{−,2}` with `Γ(1/2) = √π`; like the bridges of 1.1
and 4.1 and the substitutions of 6.1, it is kept as the interface that carries Layers 4 and 6 to
the Abel transform.

Route: the pairs follow
from `A f(x) = 2 ∫_0^∞ f((x² + s²)^{1/2}) ds` (the substitution `r² = x² + s²`): the Gaussian
integral, and `2 ∫_0^{(a²−x²)^{1/2}} ds` for the disc.

**Checks.**

- At `x = 0.6`: `A [e^{−π r²}] = e^{−0.36π} = 0.3227189832…`;
  `A [e^{−r²}] = √π e^{−0.36} = 1.2365990908…`; `A [1_{[0,1)}] = 1.6`.
- `A [(0.64 + r²)^{−1}](0.6) = π (0.64 + 0.36)^{−1/2} = π`;
  `A [(1 − r²)^{1/2} 1_{[0,1)}](0.6) = (π/2)(0.64) = 1.0053096491…`.
- `A [r² e^{−r²}](0.6) = 1.0634752181…`.
- Negative control for the factor `1/2` that Deans (8.132) prints: without it,
  `√π (2x² + 1) e^{−x²}` at `x = 0.6` is `2.1269504362…`.
- The Weyl form at `f(r) = e^{−r²}(1 + r)`, `x = 0.6`: both sides are `2.3188655328…`.
- Bracewell's area relation `∫_ℝ A f(|x|) dx = 2π ∫_0^∞ f(r) r dr` (p. 265): for
  `f = (1 + r²)^{−2}`, `A f(x) = (π/2)(1 + x²)^{−3/2}` and both sides are `π`.
- Convergence without the inversion hypothesis: for `f(r) = r^{−3/2} 1_{r>1}`,
  `A f(x) √x = 2 ∫_0^∞ (1 + s²)^{−3/4} ds = 5.2441151085…` for every `x > 1`, although
  `∫_0^∞ r |f(r)| dr = ∞`; the hypothesis of 7.2 is stronger than convergence.

*Needs:* 4.1, 6.1; Mathlib's Gaussian integral.

### 7.2 Inversion

Sources: Deans in Poularikas (8.119c) and (8.120c) (the latter for transforms vanishing at
infinity), p. 8-24, and Example 8.33, p. 8-25;
Bracewell, pp. 263–264; Rubin Theorem 4.20, (4.3.11)–(4.3.14), p. 136, at `n = 2`.

**Inversion** (`ae_hasDerivAt_euclideanAbelTransform_inversion`). If `r f(r)` is integrable on
`(0, ∞)`, then for almost every `r > 0`
`d/dr ∫_r^∞ x (x² − r²)^{−1/2} A f(x) dx = −π r f(r)`.

**Derivative form** (`euclideanAbelTransform_inversion_deriv`). For `f` of class `C¹` with compact
support and `r > 0`, `f(r) = −π⁻¹ ∫_r^∞ (A f)′(x) (x² − r²)^{−1/2} dx`.

Route: Fubini and `∫_r^s x (x² − r²)^{−1/2} (s² − x²)^{−1/2} dx = π/2` give
`∫_r^∞ x (x² − r²)^{−1/2} A f(x) dx = π ∫_r^∞ s f(s) ds`, absolutely convergent under the
hypothesis; the Lebesgue differentiation theorem gives the inversion. This is
`I^{1/2}_{−,2} I^{1/2}_{−,2} = I^1_{−,2}` (6.1) in disguise. Derivative form, with one Fubini and
no differentiation under a moving singularity:

1. The substitution `r² = x² + s²` gives `A f(x) = 2 ∫_0^∞ f((x² + s²)^{1/2}) ds`.
2. Since `f′` is continuous with compact support, differentiation under the integral sign gives
   `(A f)′(x) = 2x ∫_x^∞ f′(ρ) (ρ² − x²)^{−1/2} dρ` for `x > 0`.
3. Insert this; Fubini on the bounded region `r < x < ρ < R` (with `f = 0` beyond `R`) and the
   kernel identity `∫_r^ρ x (x² − r²)^{−1/2} (ρ² − x²)^{−1/2} dx = π/2` give
   `−π⁻¹ ∫_r^∞ (A f)′(x) (x² − r²)^{−1/2} dx = −∫_r^∞ f′ = f(r)`.

The hypotheses of the derivative form are sufficient, not sharp: `f = 1_{[0,1)}` is not `C¹` and
still satisfies the formula at `r = 1/2`.

**Checks.**

- The inversion for `f = (1 + r²)^{−2}` (`r f(r)` integrable), with
  `A f = (π/2)(1 + x²)^{−3/2}`: at `r = 0.7` it returns `f(0.7) = 0.4504301608…`.
- Negative control for the sign: without the minus sign the inversion returns `−0.4504301608…`.
- The derivative form for `f(r) = max(0, 1 − r²)²`, which is `C¹` with compact support and has
  `A f(x) = (16/15)(1 − x²)^{5/2}` on `(0, 1)`: it returns `f(0.05) = 0.99500625`,
  `f(0.5) = 0.5625` and `f(0.9) = 0.0361`.
- Negative control, decay dropped: for `f = (1 + r²)^{−1/2}` the integral defining `A f(1/2)`
  diverges (truncations `10.373…`, `19.583…`, `28.794…` at `R = 10², 10⁴, 10⁶`), so `A f` is the
  junk value `0` and the right side of the derivative form is `0 ≠ f(r)`.
- Negative control, continuity dropped: for `f = (1 − r²)^{−1/2} 1_{[0,1)}`, `A f = π` on `(0, 1)`
  and `0` on `(1, ∞)`, so `(A f)′ = 0` almost everywhere and the right side is `0 ≠ f(r)`; the
  inversion still holds, since `π ∫_r^1 s f(s) ds = π (1 − r²)^{1/2}` (`2.7206990463…` at
  `r = 1/2`) has derivative `−π r f(r)`.

*Needs:* 6.1, 7.1; Mathlib's Fubini–Tonelli, differentiation under the integral sign and
`IntervalIntegrable.ae_hasDerivAt_integral`.

## Downstream consumers

- RadonTransform (§6.1) writes the Radon transform of a radial function on `ℝⁿ`, `n ≥ 2`, as
  `π^{(n−1)/2} I^{(n−1)/2}_{−,2}` with the quadratic Weyl integral of 6.1 (Rubin Lemma 4.17,
  p. 135), and (§6.2) inverts it with the semigroup law of the quadratic Weyl integrals of 6.1 and,
  at `n = 2`, the Abel inversion of 7.2 (Rubin Theorem 4.20, p. 136). The step
  `−D I^m_{−,2} = I^{m−1}_{−,2}` with `D = (2r)⁻¹ d/dr` that inverts the integer orders is
  RadonTransform's own.

## Scope and ownership

The roadmap is complete when every target below is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the Riemann–Liouville integrals of complex order with arbitrary base and end points, the
  derivative of complex order, the explicit Abel solution, the Weyl integral of complex order,
  the Erdélyi–Kober integrals, the quadratic operators, the Erdélyi–Kober operator of every order
  and the Abel transform of radial profiles;
- their integrability, power, semigroup, derivative, Abel-equation, Mellin, composition and
  inversion theorems (Layers 1–7), and the bridges to Tau Ceti's real-order operators.

Not owned here:

- FractionalCalculusAndMittagLeffler owns the real-order calculus with base point `0`: the `L¹`
  bound and semigroup law (§1.1), continuity and the power rule (§1.2), the Laplace rule (§1.3),
  the derivative `D^α` of real order with its power rule and inverse laws (§§2.1–2.2), the
  Caputo derivative, the Mittag-Leffler function and the Abel–Volterra equation of the second kind
  (Layers 3–6 there). The theorems here contain its §§1.1, 2.1 and 2.2 as the case of real `α`
  and `a = 0`; they are stated here for complex orders and arbitrary base points, and the real
  cases enter only as Checks.
- Formalized in Tau Ceti and consumed: the real-order Riemann–Liouville integral with its power
  rule, the real-order Weyl integral with its semigroup law, differentiation, injectivity and
  surjectivity for continuous data vanishing near `∞`, the Mellin convolution theorem and
  uniqueness of Mellin transforms on a line, the complex Beta integral on `(0, ∞)`, Young's
  inequality and the fundamental theorem of calculus for complex absolutely continuous functions
  (see *Exact supplier contracts*).
- The Lean-named theorems here contain special cases that their owners keep:
  `riemannLiouvilleIntegral_sub_cpow` contains Tau Ceti's `TauCeti.fractionalIntegral_rpow` (real
  orders, base point `0`), `weylIntegral_weylIntegral` contains Tau Ceti's
  `TauCeti.weylFractionalIntegral_weylFractionalIntegral` (real orders), and the left multiplier
  `hasMellin_riemannLiouvilleIntegral` at `α = 1` is the integral rule of
  MellinTransformOnWeightedSpaces §2.1, which enters only as a Check of 5.1.
- MellinTransformOnWeightedSpaces owns the spaces `X_c` and `X²_c`, the integral rule and the
  `X²_c ⋆ X_c` convolution theorem (§§1.1, 2.1, 4.3).
- [AsymptoticExpansions](../AsymptoticExpansions/README.md) §9.3 owns the asymptotic expansions of
  `I^μ f(x)` as `x → ∞`.
- [HardyHilbertAndCarlemanInequalities](../HardyHilbertAndCarlemanInequalities/README.md) §2.2 owns
  Hardy's inequality for `x^{−r} I^r f` in `Lᵖ(0, ∞)` with its best constant.
- [SecondKindIntegralEquations](../SecondKindIntegralEquations/README.md) §6.2 owns weakly
  singular Volterra equations of the second kind; Abel's equation here is of the first kind.
- [SpecialFunctionsRankOneSymmetricSpaces](../SpecialFunctionsRankOneSymmetricSpaces/README.md)
  §§1.3 and 4.2 own the Abel transforms of the Jacobi analysis and of hyperbolic space. Its §1.3
  writes the Abel transform of the Jacobi analysis at `β = −1/2` as a Weyl integral of order
  `α + 1/2` in `u = cosh s`, to which the bridge of 4.1 and the theory of Layer 4 apply.
- Tau Ceti's hyperbolic Abel transform (`TauCeti/Geometry/Hyperbolic/AbelTransform.lean`) is a
  different operator from the Abel transform of radial profiles of Layer 7 and is not consumed.
- RieszDistributionsAndFractionalIntegralsOnMatrixCones owns the Riemann–Liouville and Kober
  integrals on the cone of positive definite matrices (§§2.2–2.3); their rank-one cases enter
  only as a Check of 6.1.
- [RieszPotentialTheory](../RieszPotentialTheory/README.md) §§1.1–1.2 owns the Riesz potentials
  on `ℝⁿ`, their kernels and the composition law `k_α ∗ k_β = k_{α+β}`, on Tau Ceti's Riesz
  potential.
- TemperedDistributionsHomogeneousAndPrincipalValue owns the homogeneous distributions
  `|x|^{−α}` on `ℝⁿ` (§2.3) and the principal value `p.v. 1/x` (§3.1).
- RadonTransform owns the Radon transform of radial functions on `ℝⁿ`, `n ≥ 2`, its Weyl form
  and the radial inversion (§§6.1–6.2); at `n = 2` that transform is the Abel transform of
  Layer 7, which is owned here and consumed there.

## Exact supplier contracts

### From Mathlib

- `mellin`, `MellinConvergent`, `HasMellin`; `AbsolutelyContinuousOnInterval`.
- `Complex.Gamma_mul_Gamma_eq_betaIntegral` (the Beta integral),
  `IntervalIntegrable.ae_hasDerivAt_integral` (Lebesgue differentiation), `Complex.ofReal_cpow`.
- By name in routes: Fubini–Tonelli, `mellin_cpow_smul`, `mellin_comp_inv`.

### From Tau Ceti

- `TauCeti.fractionalIntegral` (`Γ(μ)⁻¹ ∫_0^x (x − t)^{μ−1} g(t) dt`, real order, real normed
  spaces) and `TauCeti.fractionalIntegral_rpow` (the power rule for `μ > 0`,
  `β > −1`, `x > 0`).
- `TauCeti.weylFractionalIntegral` (`Γ(a)⁻¹ ∫_c^∞ (w − c)^{a−1} g(w) dw`),
  `TauCeti.weylFractionalIntegral_weylFractionalIntegral` (semigroup law for `g` continuous on
  `[c₀, ∞)` and zero right of `M`), `TauCeti.eqOn_of_eqOn_weylFractionalIntegral` (injectivity)
  and `TauCeti.exists_weylFractionalIntegral_eqOn` (surjectivity onto smooth functions).
- By path, used only in routes (not imported by `Suggested.lean`):
  - `TauCeti/Analysis/MellinTransform/Convolution.lean`: the Mellin convolution and the
    convolution theorem under absolute convergence at `Re s` (5.1);
  - `TauCeti/Analysis/MellinTransform/Uniqueness.lean`: uniqueness of Mellin transforms on one
    vertical line (the injectivity target of 5.1);
  - `TauCeti/Analysis/SpecialFunctions/Beta/Complex.lean`: the complex Beta integral
    `∫_0^∞ t^{a−1} (x + t)^{−(a+b)} dt = Γ(a)Γ(b)/Γ(a + b) x^{−b}` for `Re a, Re b > 0`, `x > 0`
    (4.2);
  - `TauCeti/Analysis/Convolution/Young.lean`: Young's inequality `‖f ⋆ g‖_p ≤ ‖f‖₁ ‖g‖_p` for
    `1 ≤ p ≤ ∞` and an s-finite right-invariant measure on an additive group (1.1, and the
    `X²_c` bound of 5.1 on `(0, ∞)` with `dx/x`);
  - `TauCeti/MeasureTheory/Integral/IntervalIntegral/AbsolutelyContinuousFun.lean`: the
    fundamental theorem of calculus for absolutely continuous functions with values in a
    finite-dimensional space (3.1).

### From FractionalCalculusAndMittagLeffler

- §1.1: the `L¹` bound and the semigroup law of `TauCeti.fractionalIntegral` for real orders,
  almost everywhere and at every point when `μ + ν ≥ 1` (Checks of 1.1–1.2).
- §2.1: the derivative of real order `α ≥ 0` with base point `0`, `D^m I^{m−α}` with
  `m = ⌊α⌋₊ + 1` (compared with 2.1 here).
- §2.2: the correction term `I^α D^α f = f − g(0) x^{α−1}/Γ(α)` for real `0 < α < 1` and
  real-valued `f` (Check of 3.1).

### From MellinTransformOnWeightedSpaces

- §1.1: the spaces `X_c` and the weighted norm.
- §2.1: the integral rule `mellin (∫_0^x f) s = −mellin f (s + 1)/s` for `Re s < 0`, named in
  a Check of 5.1 only; no route uses it.
- §4.3: the convolution theorem for `f ∈ X²_c` and `g ∈ X_c` (the `X²_c` target of 5.1).

## Beyond this roadmap

- Hadamard (Mellin) fractional integrals and derivatives,
  `Γ(α)⁻¹ ∫_0^x (log(x/u))^{α−1} f(u) du/u`, and their domains and Mellin–Sobolev theory
  (Bardaro–Butzer–Mantellini–Schmeisser, Chapter 9).
- The Weyl fractional derivative and the Weyl integral on the whole line with its Fourier
  multiplier `(iξ)^{−α}` (Debnath–Bhatta Definition 8.5.2, p. 383, and Example 8.5.1, p. 385).
- Fractional derivatives on the half-line, Marchaud's derivative there (Rubin §2.4, pp. 53–60),
  and wavelet-type representations through decreasing fractional integrals (Rubin §2.3).
- Weighted norm estimates for `I^α_±` on `(0, ∞)` (Rubin §2.2.1, p. 43), the `Lᵖ` convergence
  range of Corollary 2.14, p. 42, and the regularization and analytic continuation of `I^α_±` in
  `α` (Rubin §2.5, p. 61).
- Erdélyi–Kober operators with a general power `t^β` in place of `t²`, and the
  Mellin-multiplier description of their ranges (Yakubovich–Luchko §3.3).

## Prior formalization

- **lean-SFIT** (commit `33d8c89`, module paths under `SFIT/FractionalIntegral/`; proved without
  `sorry` except where said): the definitions in
  `Basic/RiemannLiouville.lean`, `Basic/ErdelyiKober.lean` and `Basic/AbelTransform.lean` (there
  the derivative and the Abel transform carry the plain names); 1.1 absolute convergence and
  the `L¹` bound in `Semigroup.lean`; 1.2 in `Semigroup.lean` (power rule, both semigroup laws) and
  `RiemannLiouville.lean` (right semigroup law); 2.1 in `RiemannLiouville.lean` (power rule, left
  inverse) and `Injectivity.lean`; 3.1 in `Abel.lean` and `AbsolutelyContinuous.lean`; 4.1–4.2 in
  `WeylConvergence.lean` (convergence and divergence, real order) and `Weyl.lean` (semigroup law,
  inversion, duality, exponential and power pairs); 5.1 in `LaplaceMellin.lean`; 6.1 in
  `ErdelyiKober.lean` (substitutions, power pair, both composition laws); 7.1 pairs and the Weyl
  form in `AbelTransform.lean`. Stated with `sorry` there: the `Lᵖ` bounds for `p > 1`, Marchaud's
  form, the entire continuation in `α`, the convergence of the Abel transform and both inversion
  formulas. lean-SFIT has no counterpart of the operator of every order of 6.2 (it states the
  continuation as an existence statement).
- **lean-DLMF** (commit `6f46232b`, `DLMF/AlgebraicAnalytic/Summability/`, multiplicative and
  `ℂ`-valued): the base-`0` and base-`a` Riemann–Liouville integrals, the upper integral and the
  Weyl integral in `Basic.lean`; the power rule at base `0`, the semigroup law for integrable and
  for continuous data, the almost-everywhere semigroup law on `[a, b]` and left/right duality in
  `FubiniFractional.lean` and `Fractional.lean`; the half-derivative identity
  `D^{1/2} D^{1/2} I^1 = D` almost everywhere and the derivative of complex order with its
  iterated-derivative form in `Fractional.lean`.

## References

- B. Rubin, *Introduction to Radon Transforms: With Elements of Fractional Calculus and Harmonic
  Analysis*, 2nd ed., Encyclopedia of Mathematics and its Applications 191, Cambridge University
  Press, 2027. Chapter 2 (§§2.1, 2.2, 2.6) and §4.3.
- L. Debnath, D. Bhatta, *Integral Transforms and Their Applications*, 3rd ed., CRC Press, 2014.
  Chapter 6 and §8.5.
- I. N. Sneddon, *The Use of Integral Transforms*, McGraw-Hill, 1972. §§3-16, 4-2 and 5-7, and
  Problem 5-6.
- S. B. Yakubovich, Yu. F. Luchko, *The Hypergeometric Approach to Integral Transforms and
  Convolutions*, Kluwer, 1994. §3.3.
- R. N. Bracewell, *The Fourier Transform and Its Applications*, 2nd ed., McGraw-Hill, 1978.
  Chapter 12, "The Abel transform".
- S. R. Deans, Radon and Abel transforms, in A. D. Poularikas (ed.), *The Transforms and
  Applications Handbook*, 3rd ed., CRC Press, 2010. Chapter 8, §§8.10–8.11.
- C. Bardaro, P. L. Butzer, I. Mantellini, G. Schmeisser, *Mellin Analysis, Transform Theory, and
  Applications*, Birkhäuser, 2025. Chapter 9.
