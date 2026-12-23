# Roadmap: Integral Transforms: The Conjugate Function and the Finite Hilbert Transform

**Summary.** This roadmap develops the two bounded-domain forms of the Hilbert transform: the
conjugate function of a periodic function, a principal value with kernel `cot (π t)` on the circle
`ℝ/ℤ`, and the finite Hilbert transform on the interval `(−1, 1)`. On the circle it proves that
the principal value exists at points of Hölder continuity and almost everywhere for integrable
functions, that it is the limit of the conjugate Poisson integrals, that it acts on Fourier
coefficients by `−i sign m`, and that it is bounded on `Lᵖ` with Pichorides' constant. Between
the two it gives a table of Hilbert transform pairs on the line, from indicators and the sinc
function to the Gaussian with Dawson's integral, Bessel and Struve functions and the exponential
integrals, and the cosine substitution that turns the finite transform into the conjugate
function. On the interval it computes the transforms of Chebyshev and Legendre polynomials,
including Neumann's formula on the cut, and solves the airfoil equation `𝒯 f = g`: Tricomi's
inversion formula with its one-parameter family of solutions, the description of all `Lᵖ`
solutions, the compatibility condition for solutions in `Lᵖ`, `p > 2`, and the Kutta forms in
which the solution is bounded at one end.

The roadmap is a synthesis of several sources: King's first volume for the finite Hilbert
transform, the airfoil equation, the tables of pairs and the periodic transform, and Grafakos for
the conjugate function on the circle and its `Lᵖ` theory. It consumes the principal-value theory
on the line of HilbertTransformOnTheLine;
[HilbertTransformAndLittlewoodPaleyTheory][HTLP] for the periodic multiplier and transference;
[SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md) and
[SpecialFunctionsEiLiErfIncompleteGamma](../SpecialFunctionsEiLiErfIncompleteGamma/README.md) for
the special functions on the right-hand sides; and the boundary Hardy space of the circle, the
Herglotz transform, Dawson's integral and the Bessel and Struve functions of Tau Ceti.

## How to read the build

Layer 1 is the conjugate function on the circle: truncations, the principal value at Hölder
points and on characters (1.1), almost everywhere existence and Abel means (1.2), and the `L²`
and `Lᵖ` theory (1.3). Layer 2 is a table of pairs on the line, elementary (2.1) and
special-function (2.2). Layer 3 is the finite Hilbert transform: definition, existence and the
cosine substitution to the circle (3.1), and the transforms of orthogonal polynomials (3.2).
Layer 4 is the airfoil equation: Tricomi's inversion (4.1) and the Kutta forms (4.2).

Layers 1 and 2 are independent of each other. Layer 3 needs 1.2 for the cosine substitution and
2.1 for the indicator pair; Layer 4 needs 3.2.

## Conventions

- **Circle.** The circle is `AddCircle (1 : ℝ)` with its Haar probability measure
  `AddCircle.haarAddCircle`, the measure of `AddCircle.fourierCoeff` and of Tau Ceti's boundary
  Hardy space (`Fourier/Hardy/Basic`), with the modes `AddCircle.fourier m`, `t ↦ e^{2πimt}`. A
  point `x` and a real `t` combine as `x − (t : AddCircle 1)`.
- **Conjugate function.** `f̃ (x) = p.v. ∫_{−1/2}^{1/2} f (x − t) cot (π t) dt`, the conjugate
  function of Grafakos, Exercise 4.1.5, p. 254. In the angle `s = 2πt` it is
  `(2π)⁻¹ p.v. ∫_{−π}^{π} f (x − s) cot (s/2) ds`, King's (3.285), p. 132, and (6.78), p. 302. It
  sends `cos (2πmt)` to `sin (2πmt)` and `sin (2πmt)` to `−cos (2πmt)` for `m ≥ 1` (King (6.51),
  p. 297, and (6.79), p. 302), and acts on coefficients by `−i sign m` (Grafakos, Definition 4.1.5,
  p. 245). Some sources print the allied series with the opposite sign (King, p. 302).
- **Truncations and junk values.** `circleConjugateTruncated f ε x` integrates over
  `ε < |t| ≤ 1/2`, where `cot (π t)` is bounded, so it is an honest integral for integrable `f`.
  `circleConjugate f x` is the principal value where it exists and `0` where it does not; pointwise
  statements go through `HasCircleConjugateAt`.
- **Hilbert transform on the line.** `H f (x) = π⁻¹ p.v. ∫ f (y)/(x − y) dy`. The definitions
  `hilbertTruncated`, `HasHilbertTransformAt`, `hilbertTransform` and `pichoridesConstant` are
  verbatim copies of those of HilbertTransformOnTheLine §§1.1 and 3.1, and `truncatedH` and
  `truncationLimit` are verbatim copies of [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §1.2:
  the truncation over `r.1 < |t| < r.2`, with `r.1 → 0⁺` and `r.2 → ∞` independently. Functions
  without a single principal value at infinity, such as `1` or `cos`, are stated with `truncatedH`.
  Their single truncations `hilbertTruncated` are non-integrable Bochner integrals, hence `0` for
  every `ε`, so `HasHilbertTransformAt 1 0 x` and `HasHilbertTransformAt cos 0 x` are provable:
  the predicate holds with the junk value `0`. This trap is why `truncatedH` is used.
- **Finite Hilbert transform.** `𝒯 f = H (1_{(−1,1)} f)`, King's (11.2), p. 521, with the same
  kernel. Value statements are about `HasHilbertTransformAt` for the restricted function, at points
  of `(−1, 1)`.
- **Polynomials.** Chebyshev polynomials are Mathlib's `Polynomial.Chebyshev.T` and
  `Polynomial.Chebyshev.U` over `ℝ`, indexed by `ℤ`, with `U_{−1} = 0`. The Legendre polynomial
  is `P_n (y) = shiftedLegendre n ((1 − y)/2)`, Mathlib's `Polynomial.shiftedLegendre` mapped to
  `ℝ`; the Ferrers function `𝖰_n` is written out in the statement.
- **Special functions.** `TauCeti.dawson`, `Complex.besselJ`, `Complex.besselY`,
  `Complex.struveH` and `Complex.expIntegralE` (with `E₁ = Complex.expIntegralE 1`); `Ei` is the
  local copy `expIntegralEi` of
  [SpecialFunctionsEiLiErfIncompleteGamma](../SpecialFunctionsEiLiErfIncompleteGamma/README.md)
  §8.2, with its `Ein` of §8.1.
- **Airfoil solutions.** `airfoilSolution C g` and `kuttaSolution C g` contain `1/√(1 − x²)`,
  whose value off `(−1, 1)` is junk; only the restriction to `(−1, 1)` is used, through
  `volume.restrict (Ioo (−1) 1)`.

## Layer 1: the conjugate function on the circle

### 1.1 The principal value and its values on characters

Define `circleConjugateTruncated f ε x`, the predicate `HasCircleConjugateAt f L x` that the
truncations tend to `L` as `ε → 0⁺`, and the conjugate function `circleConjugate f x` (Grafakos,
Definition 4.1.5, p. 245, for smooth `f`, and Exercise 4.1.5, p. 254; King (6.78), p. 302).

- **Hölder points** (`hasCircleConjugateAt_of_holderOnWith`). If `f` is integrable and Hölder
  continuous of positive order near `x`, the principal value exists at `x` and equals
  `∫_0^{1/2} cot (π t) (f (x − t) − f (x + t)) dt` (Grafakos, Exercise 4.1.5, p. 254, for globally
  Hölder `f`). Route: fold `t ↦ −t`; near `0` the odd difference is `O(t^r)` against
  `cot (π t) = O(1/t)`, and away from `0` the kernel is bounded.
- **Characters** (`hasCircleConjugateAt_fourier`). For every `m : ℤ` and every `x`,
  `(e_m)~ (x) = −i sign m · e_m (x)` (King (6.79)–(6.80), p. 302). Route: the truncated integral of
  `e^{−2πimt} cot (π t)` is `−2i ∫_ε^{1/2} sin (2πmt) cot (π t) dt`, and
  `sin (2πmt) cot (π t)` is a trigonometric polynomial (a Dirichlet-type kernel) with integral
  `1/2` over `(0, 1/2)` for `m ≥ 1`.
- Target in prose: for real trigonometric polynomials `f̃` is real, and
  `cos (2πm·) ↦ sin (2πm·)`, `sin (2πm·) ↦ −cos (2πm·)` for `m ≥ 1`, constants ↦ `0`: the
  characters bullet with linearity.

*Needs:* Mathlib's `HolderOnWith` and `AddCircle.fourier`.

**Checks.**

- `circleConjugateTruncated` of `e_1` at `x = 0`, `ε = 0.1` is
  `−2i (1/2 − ε − sin (2πε)/(2π)) = −0.6129021 i`, computed also by quadrature.
- `circleConjugateTruncated` of a constant is `0` for every `ε` (the kernel is odd).
- At `x = 0.17`, `HasCircleConjugateAt` holds for `e_1`, `e_2`, `e_{−3}` with the values
  `−i sign m · e_m (0.17)`, for instance `0.8763067 − 0.4817537 i` for `m = 1`; for `e_0` the
  value is `0`.
- `cos (2π·3t)` has conjugate `sin (2π·3·0.17) = −0.0627905` at `x = 0.17`.
- The square wave `sign (sin 2πt)` has conjugate `(2/π) log |tan (πx)|` off the jumps (King,
  vol. 2, Table 1.13C, (13C.61), p. 532, in the angle `2πt`): `−0.7156734` at `x = 0.1`, both
  by the formula and by the principal value.
- *Negative control (Hölder hypothesis).* At the jump `x = 0` of the square wave the truncations
  are `(2/π) log sin (πε)`: `−2.2030894` at `ε = 10⁻²` and `−5.1347271` at `ε = 10⁻⁴`. No limit
  exists, `HasCircleConjugateAt` fails for every `L`, and `circleConjugate` is the junk value `0`.
- *Negative control (kernel).* The line kernel `1/(πt)` on one period gives
  `−(2/π) Si (π) i = −1.1789797 i` for `e_1` at `0`, not `−i`: the periodic kernel is `cot (π t)`.

### 1.2 Almost everywhere existence and Abel means

Define the conjugate Poisson kernel `circleConjugatePoissonKernel r t`,
`Q_r (t) = 2r sin (2πt)/(1 − 2r cos (2πt) + r²)` (Grafakos, Exercise 4.1.4(a), p. 253; King (3.66),
p. 94, in the angle `2πt`).

- **Almost everywhere existence on `L¹`** (`ae_hasCircleConjugateAt_of_integrable`). For integrable
  `f` the principal value exists almost everywhere. Route: on `|t| ≤ 1/2`,
  `cot (π t) − 1/(π t)` is bounded, so the circle truncations differ from the line truncations of
  the restriction of `f` to an interval of length `2` around `x` by an absolutely convergent
  integral; the line principal value exists almost everywhere on `L¹` (HilbertTransformOnTheLine,
  §1.3).
- **Abel means** (`ae_tendsto_circleConjugatePoisson`). For integrable `f`,
  `∫_{−1/2}^{1/2} Q_r (t) f (x − t) dt → f̃ (x)` almost everywhere as `r → 1⁻` (King, (3.67)–(3.68)
  and the argument after them, p. 94, for the existence of the radial limit; Grafakos, Exercise
  4.1.4(b), p. 253, for smooth `f`). Route: compare `Q_r` with the line conjugate Poisson kernel
  at height `(1 − r)/(2π)` near `t = 0` and apply the almost everywhere limit of the conjugate
  Poisson integral on the line (HilbertTransformOnTheLine, §2.1); away from `0`, `Q_r → cot (π t)`
  uniformly.
- Target in prose: for integrable `f`, `z = r e^{2πix} ↦ (P_r ∗ f)(x) + i (Q_r ∗ f)(x)` is
  holomorphic on the disc (Grafakos, Exercise 4.1.4(c), p. 253). For `0 ≤ r < 1`,
  `P_r (t) + i Q_r (t) = herglotzRieszKernel 0 (r e^{2πit}) 1`, so the function is the integral of
  the Herglotz–Riesz kernel against `f dm`. Split `f` into four nonnegative parts, push each
  measure `f± dm` forward to the unit circle of `ℂ` along `t ↦ e^{2πit}` (Mathlib's
  `AddCircle.toCircle`), and apply the holomorphy of Tau Ceti's Herglotz transform of a finite
  measure on the unit circle (MeasureTheory.Measure.differentiableOn_herglotzTransform in
  `Complex/Herglotz/Basic`), with `w = r e^{2πix}`.

*Needs:* 1.1; HilbertTransformOnTheLine §§1.3, 2.1; Mathlib's `herglotzRieszKernel`; Tau Ceti
`Complex/Herglotz/Basic` (for the prose bullet).

**Checks.**

- `Q_{1/2}(0.1) = 1.3328977`, and the series `2 Σ_{m≥1} r^m sin (2πmt)` at `r = 1/2`, `t = 0.1`,
  summed to 300 terms, gives the same value.
- `Q_{1/2}(1/4) = 0.8` exactly, and `Q_r (−t) = −Q_r (t)`; `∫_{−1/2}^{1/2} Q_r = 0`.
- `Q_r (0.1)` at `r = 0.9, 0.99, 0.999` is `2.9906867`, `3.0768699`, `3.0776755`, tending to
  `cot (0.1π) = 3.0776835` (King (3.67), p. 94).
- Abel mean of `e_2` at `r = 1/2`, `x = 0.17`: `−i r² e_2 (0.17) = 0.2110820 + 0.1339567 i`, by
  quadrature and by the formula.
- *Negative control (sign).* `Q_r ∗ e_1 = −i r e_1`; the kernel with `+i sign m` in its series,
  `−Q_r`, gives `+i r e_1`.

### 1.3 `L²` and `Lᵖ`

- **The multiplier on `L²`** (`fourierCoeff_circleConjugate`). For `f ∈ L²`, `f̃ ∈ L²` and
  `c_m (f̃) = −i sign m · c_m (f)` for all `m` (Grafakos, Definition 4.1.5, p. 245, for smooth `f`,
  and Exercise 4.1.2, p. 253, for the `L²` extension). Route: on trigonometric polynomials by 1.1;
  Tau Ceti's boundary Hardy space (TauCeti.hardySubmodule in `Fourier/Hardy/Basic`) is the closed
  span of the nonnegative modes, and its orthogonal projection `P₊` multiplies coefficients by
  `1_{m ≥ 0}` (TauCeti.fourierCoeff_hardySubmodule_starProjection), so `−i (2P₊ − I − P₀)` is a
  bounded operator on `L²` with the stated coefficients; identify it with the principal value on
  `L²` by density and 1.2.
- **M. Riesz's theorem on the circle**
  (`tendsto_eLpNorm_circleConjugateTruncated_sub`). For `f ∈ Lᵖ`, `1 < p < ∞`, `f̃ ∈ Lᵖ` and the
  truncations converge to `f̃` in `Lᵖ` (Grafakos, Theorem 4.1.7, p. 247, for the bound). Route: the
  periodic Hilbert transform of [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §2.2 at the scalar
  field, which §2.1 there bounds by the line norm, agrees with the principal value on trigonometric
  polynomials; the truncations differ from the periodized line truncations by an operator with a
  bounded kernel, and the line truncations converge in `Lᵖ` (HilbertTransformOnTheLine §1.3).
- **Pichorides' bound on the circle** (`eLpNorm_circleConjugate_le`). For `f ∈ Lᵖ`,
  `1 < p < ∞`, `‖f̃‖_p ≤ A_p ‖f‖_p` with `A_p = pichoridesConstant p` (Pichorides 1972, who proves
  it on the circle; Grafakos, notes to Chapter 5, p. 416). Route: the norm of the periodic
  multiplier equals the line norm ([HilbertTransformAndLittlewoodPaleyTheory][HTLP] §2.1 at the
  scalar field), which is `A_p` (HilbertTransformOnTheLine, §3.1).
- **Sharpness of the constant** (`exists_lt_eLpNorm_circleConjugate`). For `1 < p < ∞` and every
  `C < A_p` there is a real-valued `f ∈ Lᵖ` with `C ‖f‖_p < ‖f̃‖_p`. Route:
  §2.1 of [HilbertTransformAndLittlewoodPaleyTheory][HTLP] bounds the line norm by the circle norm
  on complex mean-zero trigonometric polynomials, and the line norm is `A_p`
  (HilbertTransformOnTheLine, §3.1); the passage to real-valued `f` is §1.1 there (a
  conjugate-symmetric scalar symbol has the same norm on real and on complex inputs), as in
  HilbertTransformOnTheLine §3.1 for the line.
- **Inversion** (`circleConjugate_circleConjugate_ae_eq`). For `f ∈ Lᵖ`, `1 < p < ∞`,
  `(f̃)~ = −f + c₀ (f)` almost everywhere (King (6.81)–(6.82), pp. 302–303). Route: the
  coefficients of the `L²` bullet, then density with Pichorides' bound.
- **Convergence of Fourier series in `Lᵖ`** (`tendsto_eLpNorm_fourierPartialSum_sub`). For
  `f ∈ Lᵖ`, `1 < p < ∞`, the symmetric partial sums `Σ_{|m| ≤ N} c_m (f) e_m` converge to `f` in
  `Lᵖ` (Grafakos, the closing statement of Theorem 4.1.7, p. 247). Route: the equivalence of
  [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §2.2 with the bound above.

*Needs:* 1.1–1.2; Tau Ceti `Fourier/Hardy/Basic`; [HTLP] §§1.1, 2.1–2.2;
HilbertTransformOnTheLine §§1.3, 3.1.

**Checks.**

- `f = cos (2πt) + 3 sin (4πt)`: `f̃ = sin (2πt) − 3 cos (4πt)`, with
  `c_{±1}(f̃) = ∓i/2 = −i sign (±1) · 1/2` and `c_{±2}(f̃) = −3/2`, the stated multiplier applied to
  `c_{±2}(f) = ∓3i/2`.
- At `p = 2`, `A_2 = tan (π/4) = 1`, and `‖f̃‖_2 = ‖f − c₀ (f)‖_2 ≤ ‖f‖_2` by Parseval.
- At `p = 4`, `A_4 = cot (π/8) = 2.4142136`; at `p = 4/3`, `A_{4/3} = tan (3π/8) = 2.4142136`, the
  same value, as duality requires.
- *Negative control (mean).* `f = 1` has `f̃ = 0`, so `(f̃)~ = 0 = −f + c₀ (f)`, while `−f = −1`:
  the inversion needs the mean term `c₀ (f)`.
- *Negative control (one-sided sums).* `f = cos (2πt)` has `c_{±1} (f) = 1/2`; the one-sided sum
  over `0 ≤ m ≤ N` is `e_1/2` for every `N ≥ 1`, which is not `f`, while the symmetric sum is `f`.

## Layer 2: Hilbert transform pairs on the line

### 2.1 Elementary pairs

- **Indicator of an interval** (`hasHilbertTransformAt_indicator_Icc`). For `a < b` and
  `x ∉ {a, b}`, `H 1_{[a,b]} (x) = π⁻¹ log (|x − a|/|x − b|)` (Grafakos, Example 5.1.3, p. 315).
  Route: for `ε` below the distance to the endpoints, the truncation is an elementary integral of
  `1/(x − y)`. Tau Ceti proves the same formula for its `L²` operator almost everywhere off
  `[a, b]` (TauCeti.ae_rieszTransform_indicatorConstLp_eq_log_smul, consumed by
  HilbertTransformOnTheLine §1.4); the statement here is the pointwise principal value at every
  `x ∉ {a, b}`, inside the interval too.
- **The sinc pair** (`hasHilbertTransformAt_sinc`).
  `H [sin (πt)/(πt)] (x) = (1 − cos (πx))/(πx)`, and `0` at `x = 0`. Route: `sinc (πt)` is
  `∫_0^1 cos (πst) ds`; interchange with the doubly truncated integrals of the trigonometric pairs
  below, whose truncations are bounded uniformly in `s` by the Dirichlet integral bound, and
  integrate `sin (πsx)` over `s ∈ [0, 1]`; the outer cutoff disappears because `sinc` is
  square-integrable, so the single truncation converges.
- **Trigonometric pairs** (`tendsto_truncatedH_trig`). For `a > 0`, along `truncationLimit`,
  `truncatedH r cos (a·) x → sin (ax)`, `truncatedH r sin (a·) x → −cos (ax)` and
  `truncatedH r e^{ia·} x → −i e^{iax}` (King (3.110)–(3.114), p. 103). Route: by the addition
  formula the truncated integrals are `sin (ax)` and `−cos (ax)` times
  `(2/π) ∫_{r.1}^{r.2} sin (at)/t dt`, which tends to `1`.
- Target in prose: `H 1 = 0` along `truncationLimit` (the integrand is odd for every `r`). The
  single truncations of `1` and `cos` are non-integrable Bochner integrals, so
  `HasHilbertTransformAt` holds with the junk value `0` (Conventions).
- Target in prose: the rational pairs `H [b/(b² + t²)] = x/(b² + x²)`,
  `H [t/(b² + t²)] = −b/(b² + x²)` for `b > 0`, and `H [(t + iα)⁻¹] = −i sign α (x + iα)⁻¹` for real
  `α ≠ 0`: the Poisson pair of HilbertTransformOnTheLine (§2.1) with its dilation rule (§1.2), and
  the eigenfunction at `n = 0` of §4.2 there with dilation and reflection.

*Needs:* [HTLP] §1.2 (the definitions copied); HilbertTransformOnTheLine, §§1.1–1.2, 2.1, 4.2.

**Checks.**

- `H 1_{[0,1]} (0.3) = π⁻¹ log (0.3/0.7) = −0.2697033` inside the interval and
  `H 1_{[0,1]} (2) = π⁻¹ log 2 = 0.2206356` outside, by the formula and by quadrature.
- `H [sinc] (0.7) = 0.7220111`, `H [sinc] (−1.3) = −0.3887752`, `H [sinc] (2.5) = 0.1273240`, by
  quadrature with an oscillatory tail and by the formula; the transform is odd.
- `a = 2`, `x = 0.3`: the doubly truncated limits are `sin (0.6) = 0.5646425` and
  `−cos (0.6) = −0.8253356`.
- *Negative control (sign).* With the kernel `1/(π (y − x))` the indicator value at `x = 2` is
  `−0.2206356`.

### 2.2 Special-function pairs

- **Gaussian** (`hasHilbertTransformAt_exp_neg_mul_sq`). For `a > 0`,
  `H [e^{−at²}] (x) = (2/√π) F (√a x)` with Dawson's integral `F = TauCeti.dawson` (King (4.148),
  p. 166, and (5.33), p. 257). Route: the odd-difference integral of the Hölder case of
  HilbertTransformOnTheLine (§1.1), and differentiation in `x` under the integral, which gives the
  equation `y' = 2√(a/π) − 2axy` with `y (0) = 0` that `(2/√π) F (√a x)` satisfies.
- **Bessel to Struve** (`hasHilbertTransformAt_rpow_neg_besselJ`). For `Re ν > −1/2`, `a > 0`
  and `x ≠ 0`, `H [|t|^{−ν} J_ν (a|t|)] (x) = sign x |x|^{−ν} 𝐇_ν (a|x|)` (King (9.112), p. 461;
  at `ν = 0`, `H J₀ (a·) = 𝐇₀ (a·)` is King (9.78), p. 454).
- **Struve to Bessel** (`hasHilbertTransformAt_struveH_zero`). For `a > 0` and every `x`,
  `H [𝐇₀ (at)] (x) = −J₀ (ax)` (King (9.108), p. 461). `𝐇₀` is odd and `𝐇₀ = Y₀ + O(1/t)`
  (DLMF 11.6.1), so `𝐇₀ (at)/(x − t) = O(t^{−3/2})` is integrable at infinity.
- **Pairs with `Y_ν`** (`hasHilbertTransformAt_rpow_besselY`). For `−1/2 < Re ν < 1/2`, `a > 0`,
  `x ≠ 0`: `H [|t|^ν Y_ν (a|t|)] (x) = −sign x |x|^ν J_ν (a|x|)` and
  `H [sign t |t|^ν J_ν (a|t|)] (x) = |x|^ν Y_ν (a|x|)` (King (9.106)–(9.107), p. 460).
  Route for the three Bessel bullets: the integral representations of `J_ν`, `Y_ν` and `𝐇_ν` as
  Fourier-type integrals over `(0, 1)` or `(1, ∞)` (King, pp. 453–461), interchanged with the
  doubly truncated trigonometric pairs of 2.1.
- **One-sided exponential** (`hasHilbertTransformAt_indicator_exp_neg`). For `a > 0`,
  `H [e^{−at} 1_{t ≥ 0}] (x) = π⁻¹ e^{−ax} Ei (ax)` for `x > 0` and `−π⁻¹ e^{a|x|} E₁ (a|x|)` for
  `x < 0` (King (5.99)–(5.100), p. 269). Route: substitute `y = x − t`; for `x < 0` the integral is
  absolutely convergent and is `E₁`; for `x > 0` it is the principal value defining `Ei`.
- **One-sided reciprocal** (`hasHilbertTransformAt_indicator_inv_one_add`). For `x > 0`,
  `H [1_{t ≥ 0}/(1 + t)] (x) = log x/(π (1 + x))` (King (5.111), p. 271). Route: partial fractions
  `1/((x − t)(1 + t)) = (1/(1 + x)) (1/(x − t) + 1/(1 + t))`.
- Target in prose: the Kummer form `H [e^{−at²}] (x) = 2 √(a/π) x ₁F₁ (1; 3/2; −ax²)` (King (5.29),
  p. 257): the Gaussian bullet with `F (z) = z ₁F₁ (1; 3/2; −z²)`.

*Needs:* 2.1; HilbertTransformOnTheLine §1.1; Tau Ceti `SpecialFunctions/Dawson`,
`SpecialFunctions/Struve/Basic`, `SpecialFunctions/Bessel/Y`,
`SpecialFunctions/IncompleteGamma/ExpIntegralE`;
[SpecialFunctionsEiLiErfIncompleteGamma](../SpecialFunctionsEiLiErfIncompleteGamma/README.md)
§§8.1–8.2.

**Checks.**

- Gaussian, `a = 2`, `x = 0.7`: `(2/√π) F (√2 · 0.7) = 0.6079683`, equal to
  `2 √(2/π) · 0.7 · ₁F₁ (1; 3/2; −0.98)` and to the principal value by quadrature.
- Bessel to Struve, `a = 1`, `x = 1.3`: `0.6823503` at `ν = 0`, `0.5453951` at `ν = 0.3`,
  `0.7611470` at `ν = −0.25`, by quadrature and by the formula; the values at `x = −1.3` are the
  negatives.
- Struve to Bessel at `x = 1.3`: the principal value `−0.6200860` and `−J₀ (1.3) = −0.6200860`.
- `Y` pairs, `a = 1`, `ν = 0.25`, `x = 1.3`: `−0.7323956` and `0.0444223`; at `x = −0.6`:
  `0.6679012` and `−0.5440220`.
- One-sided exponential, `a = 1.5`: `0.2341309` at `x = 0.8` and `−0.1674102` at `x = −0.8`.
- One-sided reciprocal: `log 2/(3π) = 0.0735452` at `x = 2` and `−0.1470904` at `x = 1/2`.
- *Negative control (pole).* At `x = −1` the transform of the one-sided reciprocal is the
  absolutely convergent `−π⁻¹ ∫_0^∞ (1 + t)⁻² dt = −1/π = −0.3183099`, while the formula
  `log |x|/(π (1 + x))` is `log 1/0`, which Lean evaluates to `0`: the hypothesis `x > 0` excludes
  this point (the partial-fraction route also gives the formula at `x < 0`, `x ≠ −1`, for example
  `−log 2/π = −0.2206356` at `x = −2`).
- *Negative control (sign).* The opposite kernel `1/(π (y − x))` gives `−log 2/(3π) = −0.0735452`
  at `x = 2`.

## Layer 3: the finite Hilbert transform

### 3.1 Definition, existence and the cosine substitution

Define `finiteHilbertTransform f = hilbertTransform (1_{(−1,1)} f)` (King (11.2), p. 521).

- **The cosine substitution** (`finiteHilbertTransform_cos_ae_eq`). For `f` integrable on
  `(−1, 1)` and `F (φ) = f (cos 2πφ) |sin 2πφ|` on the circle,
  `sin (2πθ) · 𝒯 f (cos 2πθ) = −F̃ (θ)` for almost every `θ ∈ (0, 1/2)` (King (11.40)–(11.50),
  pp. 527–529, in the angle `2πθ`). Route: substitute `y = cos 2πφ` in the truncated integrals; the
  identity `sin α/(cos α − cos β) = ½ (cot ((β − α)/2) − cot ((β + α)/2))`, with `F` even, turns the
  interval kernel into `cot (π (θ − φ))`; both principal values exist almost everywhere (3.1 below
  and 1.2), and the truncations match up to terms that vanish with `ε`.
- Target in prose: for `f ∈ L¹ (−1, 1)` the principal value `𝒯 f (x)` exists for almost every
  `x`, and for `f ∈ Lᵖ (−1, 1)`, `1 < p < ∞`, `‖𝒯 f‖_{Lᵖ(−1,1)} ≤ A_p ‖f‖_{Lᵖ(−1,1)}`:
  HilbertTransformOnTheLine, §§1.3 and 3.1, applied to `1_{(−1,1)} f`.
- Target in prose: `𝒯 [1] (x) = π⁻¹ log ((1 + x)/(1 − x))` on `(−1, 1)` (King (11.18), p. 524,
  at `x = cos φ`): 2.1 at `[a, b] = [−1, 1]`.
- Target in prose: `𝒯 [y f] (x) = x 𝒯 f (x) − π⁻¹ ∫_{−1}^{1} f` (King (11.60), p. 530): the moment
  formula of HilbertTransformOnTheLine (§5.2) at `n = 1`.

*Needs:* 1.2; 2.1; HilbertTransformOnTheLine §§1.3, 3.1, 5.2.

**Checks.**

- `𝒯 [1] (0.4) = π⁻¹ log (1.4/0.6) = 0.2697033`, and `𝒯 [1] (0.95) = 1.1661479`, growing
  logarithmically at the end points.
- Cosine substitution at `θ = 0.13`: for `f = 1` both sides are `0.3887198`; for `f (y) = y²` both
  are `−0.1355258`.
- Moment rule with `f = e^y` at `x = 0.4`: both sides `−0.9164667`.
- *Negative control (restriction).* On the whole line the single truncations of the constant `1`
  are non-integrable, so `hilbertTransform 1 0.4` is the junk value `0`, whereas
  `finiteHilbertTransform 1 0.4 = 0.2697033`: the restriction to `(−1, 1)` is part of the
  definition.
- *Negative control (sign).* With the kernel `1/(π (y − x))`, `𝒯 [1] (0.4) = −0.2697033`.

### 3.2 Chebyshev and Legendre polynomials

- **Chebyshev, first relation** (`hasHilbertTransformAt_chebyshevT_div_sqrt`). For `n ≥ 0` and
  `−1 < x < 1`, `𝒯 [T_n (y)/√(1 − y²)] (x) = −U_{n−1} (x)`, with `U_{−1} = 0` (King (11.286),
  p. 567; (11.284) there is the form `−sin nθ/sin θ`). At `n = 0` this is `𝒯 [(1 − y²)^{−1/2}] = 0`
  (King (11.55), p. 530, and (11.17), p. 524, in the cosine form). Route: the cosine substitution
  turns the integral into `p.v. ∫_0^π cos (nφ)/(cos θ − cos φ) dφ`, Glauert's integral
  `−π sin (nθ)/sin θ`.
- **Chebyshev, second relation** (`hasHilbertTransformAt_sqrt_mul_chebyshevU`). For `n ≥ 1` and
  `−1 < x < 1`, `𝒯 [√(1 − y²) U_{n−1} (y)] (x) = T_n (x)` (King (11.288), p. 568); at `n = 1`,
  `𝒯 [√(1 − y²)] = x`. Route: as above, with `sin (nφ) sin φ`.
- **Neumann's formula on the cut** (`hasHilbertTransformAt_mul_legendre`). For a polynomial `p` of
  degree at most `k` and `−1 < x < 1`, `𝒯 [p P_k] (x) = (2/π) p (x) 𝖰_k (x)` with
  `𝖰_k (x) = ½ P_k (x) log ((1 + x)/(1 − x)) − W_{k−1} (x)` and
  `W_{k−1} = Σ_{j=1}^{k} P_{j−1} P_{k−j}/j` (King (11.277), p. 566; at `p = 1`, King (11.269),
  p. 564; `𝖰_k` with `W_{k−1}` is King (11.265)–(11.266), p. 564). Route: `p (y) − p (x)` is
  divisible by `y − x` with quotient of degree `< k`, which is orthogonal to `P_k`, so
  `𝒯 [p P_k] = p 𝒯 [P_k]`; then `𝒯 [P_k]` by induction on Bonnet's recurrence with the moment rule
  of 3.1, matching the recurrence of `𝖰_k`.
- Target in prose: `(π/2) 𝒯 [P_n] = 𝖰_n`, the Ferrers function of the second kind of
  [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md) §7.2; with the cut values of
  §5.3 there, `𝒯 [P_n] (x)` is `π⁻¹` times the sum of the boundary values `Q_n (x ± i0)` of
  Neumann's integral of §8.3 there.

*Needs:* 3.1; [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md) §§5.3, 7.2, 8.3 for
the prose bullet.

**Checks.**

- At `x = 0.4`: `𝒯 [T_n/√(1 − y²)]` is `0, −1, −0.8, 0.36, 0.5104` for `n = 0, 1, 2, 3, 5`, equal
  to `−U_{n−1} (0.4)`; `𝒯 [√(1 − y²) U_{n−1}]` is `0.4, −0.68, −0.944, 0.88384` for
  `n = 1, 2, 3, 5`, equal to `T_n (0.4)`.
- *Negative control (index range).* At `n = 0` the second relation would read
  `𝒯 [0] = T_0 = 1`; the left side is `0`, so `n ≥ 1` is needed.
- At `x = 0.3`: `(π/2) 𝒯 [P_n]` is `0.3095196`, `−0.9071441`, `−0.5629747`, `0.3232754` for
  `n = 0, 1, 2, 3`; the value at `n = 2` is `𝖰_2 (0.3) = −0.5629746555` of
  [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md) §7.2.
- `𝒯 [p P_k] (0.3) = (2/π) p (0.3) 𝖰_k (0.3)`: `−0.1075202` for `(k, p) = (2, y)` and `0.2731013`
  for `(k, p) = (3, 1 + y + y³)`.
- *Negative control (degree).* For `(k, p) = (2, y³)`, with `deg p > k`, the principal value is
  `−0.0945595` while `(2/π) p 𝖰_2 = −0.0096768`.

## Layer 4: the airfoil equation

### 4.1 Tricomi's inversion

Define `airfoilSolution C g x = C/√(1 − x²) − 𝒯 [√(1 − s²) g] (x)/√(1 − x²)` (King (11.63),
p. 531). The equation `𝒯 f = g` on `(−1, 1)` is the airfoil equation; since
`𝒯 [(1 − y²)^{−1/2}] = 0` (3.2), its solutions in `Lᵖ`, `p < 2`, form a one-parameter family.

- **Integrability** (`memLp_airfoilSolution`). For `g ∈ L^q (−1, 1)`, `q > 4/3`, the solution lies
  in `Lᵖ (−1, 1)` for every `1 < p < 4/3`, for every `C` (King (11.64)–(11.69), pp. 531–532).
  Route (King's): write `𝒯 [√(1 − s²) g] = √(1 − x²) 𝒯 g + k (x)/π` with
  `k (x) = ∫ (x + s) g (s)/(√(1 − x²) + √(1 − s²)) ds`; the first term lies in `L^q` by 3.1, and
  `k ∈ L^{p₁}` for `p₁ < 4` by Hölder's inequality; `(1 − x²)^{−1/2} ∈ L^r` for `r < 2`. Each step
  is a norm inequality, so the theorem also gives `‖airfoilSolution 0 h‖_p ≤ K ‖h‖_q` with `K`
  independent of `h ∈ L^q` (a second conjunct).
- **Solution** (`finiteHilbertTransform_airfoilSolution`). For `g ∈ L^q`, `q > 4/3`, and every `C`,
  `𝒯 (airfoilSolution C g) = g` almost everywhere on `(−1, 1)` (King (11.70)–(11.78), pp. 533–534).
  Route: for `q > 2`, Tricomi's identity on the line (HilbertTransformOnTheLine, §5.3) with
  `φ₁ = 1_{(−1,1)} (1 − y²)^{−1/2}` and `φ₂ = 1_{(−1,1)} √(1 − y²) g`, using `𝒯 φ₁ = 0`; for
  `4/3 < q ≤ 2`, density: `h ↦ airfoilSolution 0 h` is linear and, by the bound of the
  integrability bullet, continuous from `L^q` to `Lᵖ`, and `𝒯` is continuous on `Lᵖ` (3.1); pass to
  the limit along an almost everywhere convergent subsequence.
  King's own proof uses the Poincaré–Bertrand formula on the interval (Beyond).
- **All `Lᵖ` solutions, `p > 1`** (`eq_airfoilSolution_of_finiteHilbertTransform_eq`). If
  `f ∈ Lᵖ (−1, 1)`, `p > 1`, and `𝒯 f = g` almost everywhere on `(−1, 1)`, then
  `f = airfoilSolution C g` almost everywhere with `C = π⁻¹ ∫_{−1}^{1} f` (King (11.58)–(11.63),
  pp. 530–531). Route: Tricomi's identity with `φ₁ = 1_{(−1,1)} f` and
  `φ₂ = 1_{(−1,1)} √(1 − y²)`, `𝒯 φ₂ = x` (3.2), and the moment rule of 3.1.
- **Solutions in `Lᵖ`, `p > 2`**
  (`integral_div_sqrt_eq_zero_of_finiteHilbertTransform_eq`). If moreover `p > 2`, then
  `∫_{−1}^{1} g (y)/√(1 − y²) dy = 0` and `f = −√(1 − x²) 𝒯 [g/√(1 − y²)]` almost everywhere
  (King (11.85)–(11.90), p. 535). Route: the skew-symmetry of HilbertTransformOnTheLine (§3.2) with
  `(1 − y²)^{−1/2} ∈ L^{p'}` and `𝒯 [(1 − y²)^{−1/2}] = 0` gives the compatibility condition;
  Tricomi's identity with `φ₂ = 1_{(−1,1)} (1 − y²)^{−1/2}` gives the formula.
- Target in prose: `𝒯` is injective on `Lᵖ (−1, 1)` for `p ≥ 2`, and not injective for `p < 2`,
  where `(1 − y²)^{−1/2}` is a nonzero element of the kernel: from the all-solutions bullet with
  `g = 0`, `f = C (1 − x²)^{−1/2}` lies in `Lᵖ` only for `C = 0` when `p ≥ 2`.

*Needs:* 3.1–3.2; HilbertTransformOnTheLine §§3.2, 5.3.

**Checks.**

- `g = 1`, `C = 0.7`: `airfoilSolution C 1 x = (C − x)/√(1 − x²)`, `0.3273268` at `x = 0.4`; its
  finite transform is `1` at `x = 0.4` and `x = −0.65`, and `π⁻¹ ∫ f = 0.7 = C`.
- `g = s²` and `g = s³ + 1/2`, `C = 0.7`: the finite transform of the solution returns
  `g (0.4) = 0.16` and `0.564`, `g (−0.65) = 0.4225` and `0.225375`, and `π⁻¹ ∫ f = C` in each case.
- Compatibility: `f = √(1 − x²) ∈ L^∞` has `𝒯 f = x`, `∫ y/√(1 − y²) dy = 0`, and
  `−√(1 − x²) 𝒯 [y/√(1 − y²)] = √(1 − x²)` (`0.9165151` at `0.4`).
- *Negative control (`p > 2`).* `f = (1 − x²)^{−1/2}` solves `𝒯 f = 0` and lies in `Lᵖ` for
  `p < 2`, but `f ≠ −√(1 − x²) 𝒯 [0] = 0`: the formula of the `p > 2` bullet fails below `p = 2`.

### 4.2 The Kutta forms

Define `kuttaSolution C g x = C/√(1 − x²) − √((1 + x)/(1 − x)) 𝒯 [√((1 − y)/(1 + y)) g] (x)`
(King (11.94), p. 536).

- **Same family** (`airfoilSolution_ae_eq_kuttaSolution`). For `g ∈ L^q (−1, 1)`, `q > 2`,
  `airfoilSolution C g = kuttaSolution (C + c₄) g` almost everywhere on `(−1, 1)`, with
  `c₄ = π⁻¹ ∫_{−1}^{1} √((1 − y)/(1 + y)) g (y) dy` (King (11.91)–(11.94), pp. 535–536). For
  `q > 2` the weight times `g` is integrable, since `√((1 − y)/(1 + y)) ∈ L^{r}` for `r < 2`.
  Route: the kernel identity
  `√(1 − y²)/(√(1 − x²) (x − y)) = √((1 + x)/(1 − x)) w (y)/(x − y) − w (y)/√(1 − x²)`, with
  `w (y) = √((1 − y)/(1 + y))` (King (11.91), p. 535), integrated against `g`.
- **The Kutta condition** (`tendsto_kuttaSolution_zero`). For `g` Hölder continuous on
  `[−1, 1]` (of order `r > 0`), `kuttaSolution 0 g x → 0` as `x → −1⁺`. This is the form of King's
  Kutta condition (§11.14, (11.357), p. 580), which asks that the circulation density vanish at the
  trailing edge, at the end `x = −1`. The Kutta form is King's (11.94), p. 536; the vanishing
  statement at `−1`, its Hölder hypothesis and the route are our adaptation. In King's chord
  coordinate (11.355), p. 580, the trailing edge is the right end of the chord, where the mirror
  form below applies. Route: write `g = g (−1) + (g − g (−1))`; the constant part contributes
  `−g (−1) √((1 + x)/(1 − x)) → 0`, since `𝒯 [√((1 − y)/(1 + y))] = 1` (3.2 with
  `√((1 − y)/(1 + y)) = (T_0 − T_1)/√(1 − y²)`). The remainder times the weight is
  `O((1 + y)^{r − 1/2})` at `−1`, so its transform is `O((1 + x)^{r − 1/2})` near `−1` for
  `r < 1/2` and `O(|log (1 + x)|)` otherwise (the endpoint behaviour of Cauchy integrals of Hölder
  densities); multiplied by `√(1 + x)` it is `O((1 + x)^{min (r, 1/2)} |log (1 + x)|) → 0`.
- Target in prose: the Kutta constant is unique: for `C ≠ 0`, `kuttaSolution C g` is unbounded
  near `−1`, since `C/√(1 − x²)` is and the rest tends to `0` by the Kutta bullet.
- Target in prose: the mirror Kutta form, bounded at `x = 1`, with `√((1 − x)/(1 + x))` and
  `√((1 + y)/(1 − y))`: the reflection `x ↦ −x`, which changes the sign of `𝒯`.

*Needs:* 3.2; 4.1.

**Checks.**

- `g = 1`: `c₄ = 1`, and `kuttaSolution 1.7 1 0.4 = 1.7/√0.84 − √(1.4/0.6) = 0.3273268`
  `= airfoilSolution 0.7 1 0.4`; at `x = −0.65` both are `1.7764696`.
- `g = e^y`, `C = 0.7`: `c₄ = 0.7009068`, and both forms are `0.8092741` at `x = 0.4` and
  `1.8755673` at `x = −0.65`.
- `kuttaSolution 0 1 x = −√((1 + x)/(1 − x))`: `−0.2294157`, `−0.0708881`, `−0.0070712` at
  `x = −0.9, −0.99, −0.9999`, tending to `0` at `−1`; for `g = e^y` the values at
  `x = −0.9, −0.99, −0.999, −0.9999` are `0.0275891`, `0.0095206`, `0.0030330`, `0.0009598`.
- *Negative control (constant).* `airfoilSolution 0 1 x = −x/√(1 − x²)` is unbounded at `−1`
  (`2.0647416` at `−0.9`, `7.0179239` at `−0.99`): only the constant `C = −c₄` of the airfoil form,
  which is the Kutta constant `0`, gives a solution vanishing at `−1`.

## Downstream consumers

- Thin-airfoil theory and other singular integral equations of the first kind with Cauchy kernel
  on an interval (crack problems, contact problems), through Layer 4.
- Fourier series: the `Lᵖ` convergence of partial sums and the conjugate series, through 1.3.
- Numerical quadrature for Cauchy principal values (Gauss–Chebyshev rules), through 3.2.

## Scope and ownership

**Owned here.** The conjugate function on the circle as a principal value: the definitions
`circleConjugateTruncated`, `HasCircleConjugateAt`, `circleConjugate` and
`circleConjugatePoissonKernel`; the finite Hilbert transform `finiteHilbertTransform`; the airfoil
solutions `airfoilSolution` and `kuttaSolution`; the table of pairs of Layer 2; and all Lean-named
headlines above.

**Consumed, not restated.**

- HilbertTransformOnTheLine: the principal value on the line,
  its truncations and almost everywhere existence (§§1.1, 1.3), the affine rules (§1.2), the
  conjugate Poisson kernel and its pair (§2.1), Pichorides' constant with the bound and its
  sharpness on the line (§3.1), skew-symmetry and inversion (§3.2), the eigenfunctions (§4.2), the
  moment formula (§5.2) and Tricomi's identity (§5.3).
- [HilbertTransformAndLittlewoodPaleyTheory][HTLP]: the equality of the real and complex norms of
  a conjugate-symmetric scalar symbol (§1.1); the doubly truncated kernel and its limit
  (§1.2, copied); transference between line and torus multipliers (§2.1); the periodic Hilbert
  transform as a multiplier, its square `−I + P₀`, and the equivalence of its boundedness with the
  convergence of Fourier partial sums (§2.2).
- [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md): `𝖰_n` with `W_{n−1}` (§7.2),
  the cut values (§5.3) and Neumann's integral off the cut (§8.3).
- [SpecialFunctionsEiLiErfIncompleteGamma](../SpecialFunctionsEiLiErfIncompleteGamma/README.md):
  `E₁` and `Ein` (§8.1) and `Ei` (§8.2), copied.
- Tau Ceti: the boundary Hardy space of the circle and its projection, the Herglotz transform of a
  measure on the circle, Dawson's integral, the Bessel function `Y_ν`, the Struve function and the
  generalized exponential integral.

**Boundaries with neighbouring roadmaps.**

- [OrthogonalPolynomialsOnTheUnitCircle](../OrthogonalPolynomialsOnTheUnitCircle/README.md) works
  with measures on `Circle`, the Herglotz transform and Szegő's theorem (§4.1); it does not define
  the conjugate function, and nothing here depends on it.
- [RealVariableHarmonicAnalysis](../RealVariableHarmonicAnalysis/README.md) owns the
  Calderón–Zygmund theory, the classes `A_p` (§5.1) and the weighted bounds of singular integrals
  with the Hilbert transform as example (§6.2); the circle
  results here are about the principal value, not about weights.
- The identity `H φ = π⁻¹ (p.v. 1/x) ∗ φ` and the distributional principal value belong to
  TemperedDistributionsHomogeneousAndPrincipalValue §3.1.
- The finite Hilbert transform on an interval `(a, b)` is the affine image of the one here and is
  not stated separately.

## Exact supplier contracts

### From Mathlib

- `AddCircle.haarAddCircle`, `AddCircle.fourier`, `AddCircle.fourierCoeff`, `HolderOnWith`,
  `herglotzRieszKernel`, `Real.sinc`, `Polynomial.Chebyshev.T`, `Polynomial.Chebyshev.U`,
  `Polynomial.shiftedLegendre`, `Complex.besselJ`; Hölder's inequality in `eLpNorm` form.

### From Tau Ceti

- `Fourier/Hardy/Basic`: TauCeti.hardySubmodule, the closed span of the nonnegative modes in
  circle `L²`, and TauCeti.fourierCoeff_hardySubmodule_starProjection, the action of its
  orthogonal projection on Fourier coefficients (1.3).
- `Complex/Herglotz/Basic`: MeasureTheory.Measure.differentiableOn_herglotzTransform, the Herglotz
  transform of a finite measure on the unit circle of `ℂ` is holomorphic on the disc (1.2, prose).
- `SpecialFunctions/Dawson`: `TauCeti.dawson` (2.2).
- `SpecialFunctions/Bessel/Y` and `SpecialFunctions/Struve/Basic`: `Complex.besselY` and
  `Complex.struveH` (2.2).
- `SpecialFunctions/IncompleteGamma/ExpIntegralE`: `Complex.expIntegralE` (2.2).

### From [HilbertTransformOnTheLine](../HilbertTransformOnTheLine/README.md)

- §1.1: the definitions copied here; existence of the principal value at Hölder points, as the
  odd-difference integral.
- §1.2: dilation and reflection rules.
- §1.3: for integrable `f` the principal value exists almost everywhere; for `f ∈ Lᵖ`,
  `1 < p < ∞`, it lies in `Lᵖ` and the truncations converge to it in `Lᵖ`.
- §2.1: `H P_y = Q_y`, and the conjugate Poisson integral tends to `H f` almost everywhere.
- §3.1: `‖H f‖_p ≤ A_p ‖f‖_p`, and no smaller constant works for real-valued `f`.
- §3.2: `∫ (H f) g = −∫ f (H g)` for `f ∈ Lᵖ`, `g ∈ L^{p'}`.
- §4.2: the eigenfunctions `(1 + ix)^n/(1 − ix)^{n+1}` with eigenvalues `∓i`.
- §5.2: `H [t f] (x) = x H f (x) − π⁻¹ ∫ f`.
- §5.3: Tricomi's identity for `f ∈ L^{p₁}`, `g ∈ L^{p₂}`, `p₁, p₂ > 1`, `1/p₁ + 1/p₂ < 1`.

### From [HilbertTransformAndLittlewoodPaleyTheory][HTLP]

- §1.1: a conjugate-symmetric scalar symbol has the same multiplier norm on real and on complex
  inputs (1.3).
- §1.2: the definitions `truncatedH` and `truncationLimit`, copied.
- §2.1: at the scalar field, the norm of the periodic Hilbert multiplier on `Lᵖ (𝕋)` equals the
  norm of the Hilbert transform on `Lᵖ (ℝ)`.
- §2.2: the periodic Hilbert transform squares to `−I + P₀`, and its boundedness is equivalent to
  norm convergence of symmetric Fourier partial sums.

### From [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md)

- §7.2: `𝖰_n = ½ P_n log ((1 + x)/(1 − x)) − W_{n−1}` on `(−1, 1)` (DLMF 14.7.2–14.7.3).
- §§5.3, 8.3: the cut values of `Q_n` and Neumann's integral, for the prose bullet of 3.2.

### From [SpecialFunctionsEiLiErfIncompleteGamma][EiLi]

- §§8.1–8.2: the definitions `expIntegralEin` and `expIntegralEi`, copied.

## Beyond this roadmap

- **The Poincaré–Bertrand formula on an interval.** Interchanging two principal-value
  integrations over an interval at the cost of the term `−φ₁ φ₂` in the normalization of `𝒯`,
  King's route to the verification of 4.1 ((11.74), p. 533), needs the theory of iterated
  singular integrals, as does its form on the line, which HilbertTransformOnTheLine also leaves
  beyond its scope; the routes here go through Tricomi's identity on the line instead.
- **Kolmogorov's and Zygmund's theorems.** The weak type `(1, 1)` bound of the conjugate function
  and its integrability for `f ∈ L log L` are not stated. Their line counterparts exist (the weak
  type of HilbertTransformOnTheLine §1.3, and Tau Ceti's
  TauCeti.HasStandardKernel.exists_mul_volume_lt_enorm_le), but
  [HilbertTransformAndLittlewoodPaleyTheory][HTLP] §2.1 transfers only strong-type bounds.
- **Other inversion methods.** Inversion by Fourier series and by the Riemann, Hilbert and
  Riemann–Hilbert problems and Carleman's method (King, §§11.5–11.9, pp. 541–552), and the
  generalized airfoil problem (§11.15, p. 582), are not stated here.
- **Finite Hilbert transforms of `U_n` and of unweighted `T_n`.** King's (11.289)–(11.292),
  p. 568, and (11.293)–(11.295), p. 569, express them as finite sums with logarithmic terms; they
  are not stated here.

## Prior formalization

- **lean-SFIT** (commit `33d8c89`) proves without `sorry`, in `SFIT/Stieltjes/FiniteHilbert.lean`,
  the transform `𝒯 [1]`, the moment rule, almost everywhere existence on `Lᵖ`, `1 ≤ p < ∞`, and the
  cases `𝒯 [(1 − y²)^{−1/2}] = 0` and `𝒯 [√(1 − y²)] = x` of 3.2; in `SFIT/Hilbert/Poles.lean`, the
  indicator pair of 2.1 and the pair `(t + iα)⁻¹`; and in `SFIT/Hilbert/Pairs.lean`, the rational
  pairs of 2.1 and the trigonometric pairs in a symmetric truncation of its own. The `Lᵖ` bound of
  the finite transform and the special-function pairs of 2.2 are stated there with `sorry`.
  `#print axioms` on the credited declarations, against lean-SFIT's existing build, shows only the
  three standard axioms (propext, Classical.choice, Quot.sound). lean-SFIT has no conjugate function
  on the circle and no airfoil theorems.
- **lean-DLMF** (commit `6f46232b`) has the Hilbert transform on the line with the opposite kernel
  and its `Lᵖ` theory (HilbertTransformOnTheLine lists it); it has no conjugate function on the
  circle, no finite Hilbert transform and none of the pairs of Layer 2.

## References

- F. W. King, *Hilbert Transforms*, vol. 1, Cambridge University Press, 2009: Chapters 3–6, 9
  and 11; vol. 2, Cambridge University Press, 2009: Appendix 1, Table 1.13C, p. 532.
- L. Grafakos, *Classical Fourier Analysis*, 3rd ed., Springer, 2014: §§4.1, 5.1 and the notes to
  Chapter 5.
- S. K. Pichorides, On the best values of the constants in the theorems of M. Riesz, Zygmund and
  Kolmogorov, *Studia Math.* **44** (1972), 165–179.

[HTLP]: ../HilbertTransformAndLittlewoodPaleyTheory/README.md
[EiLi]: ../SpecialFunctionsEiLiErfIncompleteGamma/README.md
