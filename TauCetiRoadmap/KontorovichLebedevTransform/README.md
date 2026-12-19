# Roadmap: Integral Transforms: The Kontorovich–Lebedev Transform

**Summary.** This roadmap develops the Kontorovich–Lebedev transform
`𝓚f(τ) = ∫₀^∞ K_{iτ}(x) f(x) dx`, an index transform: it integrates against the Macdonald
function `K_{iτ}` as a function of its argument and is inverted by an integral over the imaginary
order. For the kernel it proves the shifted contour and the bound
`|K_{iτ}(x)| ≤ e^{−δ|τ|} K_0(x cos δ)` for `0 ≤ δ < π/2`. On the weighted spaces `L_{ν,p}` with
`ν < 1` it proves absolute convergence, exponential decay and smoothness of the transform. It
computes the index integral of the kernel against `cos(wτ)` for complex `w` in a strip,
Macdonald's integrals of products `K_{iτ}(x) K_{iτ}(y)`, the Laplace transform of the kernel and
the factorization of `𝓚` through the Laplace and Fourier cosine transforms, and writes `𝓚` as a
Mellin–Barnes integral. It proves Lebedev's pointwise inversion theorem, inversion in `L_{ν,p}`
through a regularized inverse in closed form, and the Plancherel theorem: `𝓚` is unitary from
`L²((0, ∞), x dx)` onto `L²((0, ∞), (2/π²) τ sinh(πτ) dτ)`. It ends with the transform of the
modified Bessel operator and with the Lebedev–Skalskaya transform, whose kernel is
`Re K_{1/2+iτ}`, and its inversion.

The roadmap is a synthesis of several sources: Yakubovich for the transform on `L_{ν,p}`, the
regularized inversion, the `L²` theory and the Lebedev–Skalskaya transforms; Lebedev for the
pointwise inversion theorem and his expansion; Sneddon for the index integrals of Macdonald type
and the Laplace pairs; and Oberhettinger's tables for the index integrals. The Macdonald function
of complex order, its integrals and its Mellin transform are
[SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)'s, which lists the
Kontorovich–Lebedev transform itself under its *Beyond*; the kernel here is Tau Ceti's Macdonald
function on the positive axis. The cosine inversion theorem of FourierCosineSineAndHankelTransforms
gives the index integrals, the ratio pair of FourierTransformPositivityInversionAndClassicalPairs
gives the Laplace transform of the kernel, and the `L²` Mellin transform of
MellinTransformOnWeightedSpaces gives the Mellin form on `L_{ν,2}`.

## How to read the build

Layer 1 is the kernel: its definition, cosine form and equation (1.1), and the shifted contour
with the exponential bound (1.2). Layer 2 is the transform on `L_{ν,p}` (2.1). Layer 3 computes
index integrals and pairs: the cosine index integral in a strip and Lebedev's expansion (3.1),
Macdonald's product integrals (3.2) and the Laplace transform of the kernel with the composition
formula (3.3). Layer 4 is the Mellin form (4.1). Layer 5 is inversion: Lebedev's pointwise theorem
(5.1) and the regularized inverse on `L_{ν,p}` (5.2). Layer 6 is the Plancherel theorem (6.1).
Layer 7 is the modified Bessel operator (7.1). Layer 8 is the Lebedev–Skalskaya transform: the
kernel, absolute convergence and inversion (8.1).

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Kernel.** `besselKIndex τ x = Re K_{iτ}(x)`, where `K_ν(c)` is Tau Ceti's
  `Complex.positiveAxisBesselK`, defined for complex `ν` and real `c` by
  `K_ν(c) = ½ ∫₀^∞ e^{−c(u + u⁻¹)/2} u^{ν−1} du` and `0` for `c ≤ 0`. For `x > 0` and real `τ`,
  `K_{iτ}(x)` is real (1.1), so `besselKIndex τ x` is `K_{iτ}(x)` itself. For `x > 0` Tau Ceti's
  `K_ν(x)` is the Macdonald function `K_ν(x)` of DLMF §10.25 (SpecialFunctionsBessel §5.1, the
  agreement of its `K_ν` with its local copy of AnalyticNumberTheoryPartI's `K_ν`, whose integral
  is Tau Ceti's definition). Orders `0`, `1` and `1/2 + iτ` are written with
  `Complex.positiveAxisBesselK` directly: `K_0(x) = besselKIndex 0 x`, and `K_1`, `K_{1/2}` are the
  real parts of `Complex.positiveAxisBesselK 1 x` and `Complex.positiveAxisBesselK (1/2) x`.
- **Transform.** `kontorovichLebedev f τ = ∫₀^∞ K_{iτ}(x) f(x) dx` for `f : ℝ → E` with `E` a real
  normed space, the normalization of Yakubovich (2.1), p. 40. It is a Bochner integral and is `0`
  where the integrand is not integrable, so every statement carries a hypothesis that makes it
  converge; theorems about it assume `[CompleteSpace E]`. Sneddon (6-2-1), p. 359, and Davies
  (15.14), p. 257, transform in the measure `dx/x`, that is, they use `𝓚[x⁻¹f]`; Lebedev
  (5.14.14), p. 131, uses `𝓚[x^{−1/2} f]`. Their formulas are quoted after this conversion. The
  transform is even in `τ`.
- **Weighted spaces.** `powerMeasure c` is the measure `x^c dx` on `(0, ∞)`, and `f ∈ L_{ν,p}`
  means `MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))`, that is
  `∫₀^∞ |f(x)|^p x^{νp−1} dx < ∞` (Yakubovich (1.19), p. 5), always with real `p ≥ 1`. In
  particular `L_{1,2} = L²((0, ∞), x dx)`, which is `Lp ℂ 2 (powerMeasure 1)`, and `L_{1/2,2}` is
  `L²(0, ∞)`.
- **Plancherel measure.** `kontorovichLebedevWeight` is `(2/π²) τ sinh(πτ) dτ` on `(0, ∞)`.
- **Mellin transform.** Mathlib's `mellin f s = ∫₀^∞ x^{s−1} f(x) dx`, `MellinConvergent f s` its
  absolute convergence, and `mellinInv σ F x = (2π)⁻¹ ∫_ℝ x^{−(σ+iy)} F(σ + iy) dy`.
- **Powers.** On `(0, ∞)` all powers are real powers `x ^ c = e^{c log x}`; complex powers of `2`
  are principal.

## Layer 1: the kernel

### 1.1 Definition, cosine form and equation

- **The kernel** (`besselKIndex`): as in the Conventions.
- **Realness and the cosine form** (prose): for real `τ` and `x > 0`, `K_{iτ}(x)` is real, and
  `K_{iτ}(x) = ∫₀^∞ e^{−x cosh u} cos(τu) du` (DLMF 10.32.9 at `ν = iτ`; Yakubovich (1.98), p. 14;
  Sneddon (6-1-6), p. 354).
- **Evenness and the equation** (prose): `K_{−iτ}(x) = K_{iτ}(x)`, and `y = K_{iτ}` solves
  `x² y″ + x y′ − (x² − τ²) y = 0` on `(0, ∞)` (Sneddon (6-1-7), p. 355).

*Proof route.* Realness and the cosine form: Tau Ceti's
`Complex.positiveAxisBesselK_eq_integral_cosh` at `ν = iτ`, with `cosh(iτu) = cos(τu)` real.
Evenness is `Complex.positiveAxisBesselK_neg`; the equation is `Complex.positiveAxisBesselK_ode` at
`ν = iτ`, `ν² = −τ²`, whose terms are real by
realness and the cosine form differentiated under the integral.

*Needs:* Tau Ceti `TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.lean`;
SpecialFunctionsBessel §5.1.

**Checks.**
- `K_{0}(1) = 0.421024`, by the cosine form and by the library value.
- `K_{i}(1) = 0.289428`, by the cosine form and by the library value.
- `K_{2i}(1/2) = 0.016502`, by the cosine form and by the library value.
- `K_{0.7i}(3) = 0.032341`, by the cosine form and by the library value.
- At each of these four points the cosine form and the library value agree to 20 digits.
- Negative control (real order): `K_1(1) = 0.601907`, not `K_i(1) = 0.289428`; the order is `iτ`,
  not `τ`.
- Junk value: `besselKIndex τ x = 0` for `x ≤ 0` (`Complex.positiveAxisBesselK_of_nonpos`); no
  statement uses it.
- Evenness: `besselKIndex (−1) 1 = besselKIndex 1 1 = 0.289428`.

### 1.2 The shifted contour and exponential decay

- **The shifted contour** (`besselKIndex_eq_integral_shift`): for `x > 0`, real `τ` and
  `0 ≤ δ < π/2`, the function `u ↦ exp(−x cosh(u + iδ) + iτ(u + iδ))` is integrable on `ℝ` and
  `K_{iτ}(x) = ½ ∫_ℝ exp(−x cosh(u + iδ) + iτ(u + iδ)) du` (Yakubovich (1.99), p. 15).
- **Exponential decay in the index** (`abs_besselKIndex_le_exp`): for `x > 0`, real `τ` and
  `0 ≤ δ < π/2`, `|K_{iτ}(x)| ≤ e^{−δ|τ|} K_0(x cos δ)` (Yakubovich (1.100), p. 15).
- **The case `δ = 0`** (prose): `|K_{iτ}(x)| ≤ K_0(x)` (Sneddon (6-2-4), p. 359), also
  `Complex.norm_positiveAxisBesselK_le` at `ν = iτ`.

*Proof route.* By Tau Ceti's `Complex.positiveAxisBesselK_eq_integral`,
`K_{iτ}(x) = ½ ∫_ℝ e^{iτu} e^{−x cosh u} du`. The integrand `e^{−x cosh β + iτβ}` is entire in `β`;
on the rectangle with vertices `±U`, `±U + iδ`, Cauchy's theorem applies, and on the vertical
sides `|e^{−x cosh(±U + it)}| = e^{−x cosh U cos t} ≤ e^{−x cos δ cosh U} → 0`. On the shifted line
`|e^{−x cosh(u+iδ) + iτ(u+iδ)}| = e^{−δτ} e^{−x cos δ cosh u}`, whose integral is
`2 e^{−δτ} K_0(x cos δ)`; this gives integrability and, with evenness for `τ < 0`, the bound.

*Needs:* 1.1; Mathlib `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`.

**Checks.**
- `τ = 1.3`, `x = 0.8`, `δ = 0.9`: both sides are `0.259636`, and the imaginary part of the shifted
  integral vanishes to 28 digits.
- `τ = 1`, `x = 1`, `δ = 1.4`: `|K_i(1)| = 0.289428 ≤ e^{−1.4} K_0(cos 1.4) = 0.470750`; over the
  grid `τ ∈ {0, 1, 3, 6, 10}`, `x ∈ {0.1, 1, 4}`, `δ ∈ {0, 0.5, 1.2, 1.5}` the ratio of the two
  sides is at most `1`, with equality only at `τ = 0`, `δ = 0`.
- Negative control (argument of `K_0`): `e^{−1.4} K_0(1) = 0.103823 < 0.289428`, so the bound fails
  without the factor `cos δ`.
- Negative control (`δ = π/2`): `cos(π/2) = 0` and `K_0(0)` is `0` in Lean, so the bound would give
  `K_{iτ}(x) = 0`; the hypothesis `δ < π/2` is needed.

## Layer 2: the transform on `L_{ν,p}`

### 2.1 Absolute convergence, decay and smoothness

- **The measure and the transform** (`powerMeasure`, `kontorovichLebedev`): as in the Conventions.
- **Absolute convergence** (`integrableOn_kontorovichLebedev_integrand`): for `ν < 1`, `p ≥ 1`
  and `f ∈ L_{ν,p}`, the integrand `K_{iτ}(x) f(x)` is integrable on `(0, ∞)` for every real `τ`
  (Yakubovich, Lemma 2.1, (2.2)–(2.4), p. 40).
- **Exponential decay** (`norm_kontorovichLebedev_le`): for `ν < 1`, `p ≥ 1` and `0 ≤ δ < π/2`
  there is `C` such that for every `f ∈ L_{ν,p}`, `y ↦ K_0(y cos δ) ‖f(y)‖` is integrable with
  integral at most `C ‖f‖_{ν,p}`, and
  `‖𝓚f(τ)‖ ≤ e^{−δ|τ|} ∫₀^∞ K_0(y cos δ) ‖f(y)‖ dy` for every real `τ` (Yakubovich, Lemma 2.3 and
  (2.11), pp. 41–42).
- **Smoothness** (`contDiff_kontorovichLebedev`): for `ν < 1`, `p ≥ 1` and `f ∈ L_{ν,p}`, `𝓚f` is
  `C^∞` on `ℝ` (Yakubovich, Lemma 2.2, (2.7)–(2.10), p. 41).
- **Integrability** (prose): for `ν < 1`, `p ≥ 1`, `f ∈ L_{ν,p}` and `1 ≤ r ≤ ∞`,
  `𝓚f ∈ L^r(0, ∞)` (Yakubovich, Lemma 2.3, p. 41), since by decay and continuity `𝓚f` lies in
  `L^1 ∩ L^∞`.
- **Continuity under the `K_0` condition** (prose): if `f` is measurable and
  `∫₀^∞ K_0(x) ‖f(x)‖ dx < ∞`, then `𝓚f` is continuous and bounded by that integral (Yakubovich,
  Lemma 2.1, p. 40; Sneddon (6-2-5), p. 359).

*Proof route.* With `q = p/(p − 1)`, Hölder's inequality gives
`∫ K_0(y cos δ) |f(y)| dy ≤ ‖f‖_{ν,p} (∫ K_0(y cos δ)^q y^{(1−ν)q−1} dy)^{1/q}`, and the last
integral is finite because `K_0(y) = O(log(1/y))` at `0`, `(1 − ν)q > 0`, and `K_0` decays
exponentially (for `p = 1`, `y^{1−ν} K_0(y cos δ)` is bounded). With 1.2 this gives absolute
convergence and decay. For smoothness, the `k`-th derivative in `τ` of the cosine form is
`∫₀^∞ u^k e^{−x cosh u} cos^{(k)}(τu) du`, bounded by `∫₀^∞ u^k e^{−x cosh u} du`, which is
`O(log^{k+1}(1/x))` at `0` and `O(e^{−x})` at `∞`; the same Hölder estimate and differentiation
under the integral sign apply. Decay gives `𝓚f ∈ L^1 ∩ L^∞`, hence every `L^r`.

*Needs:* 1.1–1.2; SpecialFunctionsBessel §2.2 (`K_0` at `0`); Mathlib
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- `powerMeasure`: the `L_{1/2,1}` norm of `e^{−x}` is `∫₀^∞ e^{−x} x^{−1/2} dx = Γ(1/2) = 1.772454`.
- `powerMeasure`: the squared norm of `e^{−x}` in `L_{1,2} = L²(x dx)` is
  `∫₀^∞ x e^{−2x} dx = 1/4`.
- `powerMeasure`: `powerMeasure 0` is Lebesgue measure on `(0, ∞)`, so `L_{1/p,p} = L^p(0, ∞)`;
  the `L_{1/2,2}` squared norm of `e^{−x}` is `1/2`.
- Negative control (`powerMeasure` exponent): `1_{(0,1)} ∉ L_{0,1}`, since `∫₀¹ x^{−1} dx = ∞`; the
  exponent `νp` in place of `νp − 1` would accept it with norm `1`.
- `kontorovichLebedev`: `𝓚[e^{−x}](τ) = πτ/sinh(πτ)`, `0.409853` at `τ = 0.8`, and
  `𝓚[e^{−2x}](0.8) = π sin(0.8α)/(sinh α sinh(0.8π)) = 0.257095` with `α = arccosh 2` (3.3); both
  agree with quadrature.
- Negative control (Sneddon's measure): `𝓚[x e^{−x}](0.8) = 0.224053`, while Sneddon's transform of
  `x e^{−x}` is `𝓚[e^{−x}](0.8) = 0.409853`.
- Junk value: for `f(x) = 1/x` the integrand is not integrable at `0`, so `𝓚f = 0`; `1/x` lies in
  no `L_{ν,p}` with `ν < 1`, and no statement uses the value.
- Decay at `δ = 0`, `f = e^{−x}`: `|𝓚f(τ)| ≤ ∫₀^∞ K_0(y) e^{−y} dy = 𝓚f(0) = 1`.

## Layer 3: index integrals and exact pairs

### 3.1 The cosine index integral and Lebedev's expansion

- **The cosine index integral** (`integral_cos_mul_besselKIndex`): for `x > 0` and complex `w` with
  `|Im w| < π/2`, `∫₀^∞ cos(wτ) K_{iτ}(x) dτ = (π/2) e^{−x cosh w}`. For real `w = a` this is
  Sneddon (6-1-10), p. 355, and Oberhettinger, Chapter V, table entry 6, p. 244; the strip is
  supplied by the route.
- **The complex shift** (prose): for `x > 0`, real `a` and `|b| < π/2`,
  `∫₀^∞ cos(aτ) cosh(bτ) K_{iτ}(x) dτ = (π/2) e^{−x cos b cosh a} cos(x sin b sinh a)` (Sneddon
  (6-1-25), p. 356) and
  `∫₀^∞ sin(aτ) sinh(bτ) K_{iτ}(x) dτ = (π/2) e^{−x cos b cosh a} sin(x sin b sinh a)` (Sneddon
  (6-1-26), p. 357; Oberhettinger, entries 8–9, p. 244): the real part and minus the imaginary part
  of the cosine index integral at `w = a + ib`. Neither source prints a range for `b`.
- **The sine index integral** (prose): `∫₀^∞ τ sin(aτ) K_{iτ}(x) dτ = (π/2) x sinh a e^{−x cosh a}`
  (Sneddon (6-1-11), p. 355; Oberhettinger, entry 7, p. 244).
- **The plane-wave expansion** (prose): for `|φ| < π/2`,
  `e^{−x cos φ} = (2/π) ∫₀^∞ cosh(φτ) K_{iτ}(x) dτ`, the cosine index integral at `w = iφ`.
- **Lebedev's expansion** (`integral_mul_sinh_mul_besselKIndex`): for `x > 0` and `|θ| < π/2`,
  `∫₀^∞ τ sinh(θτ) K_{iτ}(x) dτ = (π sin θ/2) x e^{−x cos θ}` (Lebedev (5.14.16), p. 131,
  multiplied by `√x`; Lebedev prints no range for the angle).

*Proof route.* The cosine form says that `K_{2πiξ}(x)` is half the cosine transform
`2 ∫₀^∞ g(u) cos(2πuξ) du` of FourierCosineSineAndHankelTransforms §1.1, taken of
`g(u) = e^{−x cosh u}`. Its cosine inversion theorem (§1.2), applied to the integrable smooth
function `u ↦ e^{−x cosh u}` at the point `u = a > 0`, gives the cosine index integral for real
`a > 0` after `τ = 2πξ`; the truncated integrals converge to the integral because
`|K_{iτ}(x)| ≤ e^{−δ|τ|} K_0(x cos δ)` (1.2). Both sides are continuous in real `a`, the left side
by dominated convergence with the same bound, which gives `a = 0`, and both are even in `a`, which
gives `a < 0`. For `|Im w| ≤ b < δ < π/2`, `|cos(wτ) K_{iτ}(x)| ≤ e^{(b−δ)τ} K_0(x cos δ)` by 1.2,
so the left side is holomorphic in `w` on the strip `|Im w| < π/2` (differentiation under the
integral sign), and so is `(π/2) e^{−x cosh w}`; the identity theorem on the connected strip extends
the real case to all `w`. Real and imaginary parts at `w = a + ib` give the complex shift, and
`w = iφ` gives the plane-wave expansion. Differentiation in `a` under the integral, dominated by the
same bound, gives the sine integral, and differentiation of the plane-wave expansion in `φ` gives
Lebedev's expansion.

*Needs:* 1.1–1.2; FourierCosineSineAndHankelTransforms §§1.1–1.2; Mathlib
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- `x = 1.3`, `w = 0`: the cosine index integral is `(π/2) e^{−1.3} = 0.428092`.
- `x = 1.3`, `w = 0.8`: the cosine index integral is `0.276075`.
- `x = 1.3`, `a = 0.8`: the sine index integral is `0.318739`.
- `x = 1.3`, `w = 0.8 + i`: the real part (the `cos·cosh` integral) is `0.346307`.
- `x = 1.3`, `w = 0.8 + i`: minus the imaginary part (the `sin·sinh` integral) is `0.506972`.
- `x = 1.3`, `θ = 0.5`: `(2/(π sin θ)) ∫₀^∞ τ sinh(θτ) K_{iτ}(x) dτ = x e^{−x cos θ} = 0.415408`.
- `x = 1.3`, `w = 1.2i`: `(2/π) ∫₀^∞ cosh(1.2τ) K_{iτ}(1.3) dτ = e^{−1.3 cos 1.2} = 0.624337`.
- Negative control (`cos` for `cosh`): `(π/2) e^{−1.3 cos 0.8} = 0.634996`, not `0.276075`.
- Negative control (angle range): at `θ = π/2`, `τ sinh(πτ/2) K_{iτ}(x)` grows like `τ^{1/2}` times
  an oscillating factor and is not integrable, so the Lean integral is `0`, while the right side
  is `πx/2`; the hypothesis `|θ| < π/2` is needed.

### 3.2 Macdonald's index integrals

- **The product formula** (`besselKIndex_mul_besselKIndex_eq_integral`): for `x, y > 0` and real
  `τ`, `K_{iτ}(x) K_{iτ}(y) = ∫₀^∞ K_0((x² + y² + 2xy cosh ξ)^{1/2}) cos(ξτ) dξ` (Sneddon (6-1-33),
  p. 358).
- **Macdonald's index integral** (`integral_besselKIndex_mul_besselKIndex_mul_cosh`): for
  `x, y > 0` and `|α| < π`, the integrand is integrable and
  `∫₀^∞ K_{iτ}(x) K_{iτ}(y) cosh(ατ) dτ = (π/2) K_0(R)` with `R = (x² + y² + 2xy cos α)^{1/2}`
  (Sneddon (6-1-31), p. 358).
- **The weight `τ sinh(ατ)`** (`integral_mul_sinh_mul_besselKIndex_mul_besselKIndex`): for
  `x, y > 0` and `|α| < π`, `∫₀^∞ τ sinh(ατ) K_{iτ}(x) K_{iτ}(y) dτ = (π x y sin α/2) K_1(R)/R`
  (Sneddon (6-1-32), p. 358; Yakubovich (2.17), p. 43).
- **The case `α = 0`** (prose): `∫₀^∞ K_{iτ}(x) K_{iτ}(y) dτ = (π/2) K_0(x + y)` (Sneddon (6-1-30),
  p. 358).

*Proof route* (Sneddon pp. 357–358). Write `K_{iτ}(y) = ½ ∫_ℝ e^{−y cosh v} e^{iτv} dv` and insert
the cosine index integral of 3.1 for `K_{iτ}(x)`; Fubini, justified by 1.2, gives
`∫₀^∞ K_{iτ}(x) K_{iτ}(y) cos(ξτ) dτ = (π/4) ∫_ℝ e^{−y cosh v − x cosh(v + ξ)} dv`. With
`R cosh v₀ = y + x cosh ξ` and `R sinh v₀ = x sinh ξ`, `y cosh v + x cosh(v + ξ) = R cosh(v + v₀)`,
and the cosine form gives `(π/2) K_0(R)` with `R² = x² + y² + 2xy cosh ξ`. So the cosine transform
of `h(τ) = K_{iτ}(x) K_{iτ}(y)` is `(π/2) K_0(R(ξ))`. Cosine inversion
(FourierCosineSineAndHankelTransforms §1.2), applied to `h`, which is smooth and integrable
(`|h(τ)| ≤ e^{−2δ|τ|} K_0(x cos δ) K_0(y cos δ)` by 1.2), at points `τ > 0`, gives the product
formula for `τ > 0`; the truncated `ξ`-integrals converge to the integral because `K_0(R(ξ))` decays
faster than any exponential in `ξ` (`R ≥ (xy)^{1/2} e^{ξ/2}`). Both sides are continuous in `τ`
(dominated convergence with `K_0(R)` as the bound), which gives `τ = 0`, and even in `τ`, which
gives `τ < 0`. Both sides are holomorphic in `ξ` on `|Im ξ| < π`: the left side by 1.2 with `δ`
close to `π/2`, the right side because `x² + y² + 2xy cos α > 0` for `|α| < π`; `ξ = iα` gives
Macdonald's integral, and differentiation in `α` under the integral gives the `τ sinh(ατ)` form,
with `d K_0(R)/dR = −K_1(R)` (Tau Ceti's derivative of `K_ν` in its argument).

*Needs:* 1.1–1.2, 3.1; FourierCosineSineAndHankelTransforms §1.2.

**Checks.**
- `x = 0.7`, `y = 1.9`, `α = 0`: Macdonald's integral is `0.087019 = (π/2) K_0(2.6)`.
- `x = 0.7`, `y = 1.9`, `α = 1.1`: Macdonald's integral is `0.123777`.
- `x = 0.7`, `y = 1.9`, `α = 2.5`: Macdonald's integral is `0.381126`.
- `x = 0.7`, `y = 1.9`, `α = 1.1`: the `τ sinh(ατ)` form is `0.076420`.
- Product formula at `x = 0.7`, `y = 1.9`, `τ = 1.7`: both sides `0.0090902`.
- Negative control (`cos α` versus `cosh α` in `R`): with `cosh 1.1` in place of `cos 1.1`,
  `(π/2) K_0(R) = 0.059724`, not `0.123777`.

### 3.3 The Laplace transform of the kernel and composition

- **Trigonometric case** (`integral_exp_neg_mul_cos_mul_besselKIndex`): for `0 < |θ| < π` and
  `τ ≠ 0`, `∫₀^∞ e^{−x cos θ} K_{iτ}(x) dx = π sinh(θτ)/(sin θ sinh(πτ))`. An adaptation: the
  hyperbolic case below at `α = iθ`, proved directly by the route.
- **Hyperbolic case** (`integral_exp_neg_mul_cosh_mul_besselKIndex`): for `α ≠ 0` and `τ ≠ 0`,
  `∫₀^∞ e^{−x cosh α} K_{iτ}(x) dx = π sin(ατ)/(sinh α sinh(πτ))` (Sneddon (6-1-34), p. 359).
  Equivalently `𝓛⁻¹[sin(τ arccosh p)/√(p² − 1)](x) = π⁻¹ sinh(πτ) K_{iτ}(x)` (Sneddon (6-1-35),
  p. 359).
- **The limits** (prose): at `τ = 0` the trigonometric case is `θ/sin θ`, and at `θ = 0` it is
  `πτ/sinh(πτ)`, by continuity.
- **Composition with the Laplace transform** (`kontorovichLebedev_eq_integral_cos_laplace`): for
  `ν < 1`, `p ≥ 1`, `f ∈ L_{ν,p}` and real `τ`, the integrals
  `(𝓛f)(cosh u) = ∫₀^∞ e^{−x cosh u} f(x) dx` converge absolutely for every real `u`,
  `u ↦ cos(τu) (𝓛f)(cosh u)` is integrable on `(0, ∞)`, and `𝓚f(τ) = ∫₀^∞ cos(τu) (𝓛f)(cosh u) du`
  (Yakubovich (2.77)–(2.78), p. 54; Sneddon p. 358).

*Proof route.* Composition: insert the cosine form of 1.1; the double integral
`∫∫ e^{−x cosh u} |f(x)| du dx = ∫ K_0(x) |f(x)| dx` is finite by 2.1, so Fubini applies and gives
the three conjuncts. The trigonometric case: insert the cosine form; the integrand
`e^{−x(cosh u + cos θ)} cos(τu)` is dominated by `e^{−x(cosh u + cos θ)}`, whose double integral is
`∫₀^∞ du/(cosh u + cos θ) < ∞` by Tonelli, since `cosh u + cos θ ≥ 1 + cos θ > 0` for `|θ| < π` and
the integrand decays like `2e^{−u}`. Fubini gives `∫₀^∞ cos(τu)/(cosh u + cos θ) du`, for every
`|θ| < π`, without the composition formula. The ratio pair of
FourierTransformPositivityInversionAndClassicalPairs §2.4 at `a = θ/π`, with `u = πx` and `τ = 2ξ`,
gives `∫_ℝ cos(τu) sin θ/(2(cosh u + cos θ)) du = π sinh(θτ)/sinh(πτ)`, and evenness halves the
integral. The hyperbolic case: the left side `∫₀^∞ e^{−xw} K_{iτ}(x) dx` converges absolutely for
`Re w > −1`, since `|K_{iτ}(x)| ≤ K_0(x)` and `K_0(x) ~ (π/(2x))^{1/2} e^{−x}`, and is holomorphic
there as a Laplace integral (Tau Ceti `TauCeti.differentiableOn_of_hasLaplace_re_gt`). The right
side is holomorphic in `w` on `Re w > −1`: `θ ↦ sinh(θτ)/sin θ` is even, so it is a function of
`θ² = (arccos w)²`, and `(arccos w)²` is analytic on `ℂ ∖ (−∞, −1]`. The identity theorem on the
half-plane `Re w > −1` moves the trigonometric case from `w = cos θ ∈ (−1, 1)` to `w = cosh α`,
where `θ = iα`.

*Needs:* 1.1, 2.1; FourierTransformPositivityInversionAndClassicalPairs §2.4; Tau Ceti
`TauCeti/Analysis/LaplaceTransform/Basic.lean`.

**Checks.**
- `τ = 0.9`, `θ = 0.6`: the trigonometric case is `0.374360`, by the formula and by quadrature.
- `τ = 0.9`, `θ = 2.5` (`cos θ < 0`): the trigonometric case is `2.924160`.
- `τ = 0.9`, `α = 0.5`: the hyperbolic case is `0.311388`.
- `τ = 0.9`, `α = 1.7`: the hyperbolic case is `0.140888`.
- Composition at `τ = 1.2` for `f = x^{−1/2} e^{−x}`, with `𝓛f(s) = √π/√(s + 1)`: both sides
  `0.181450`.
- Negative control (`τ = 0`): at `θ = 0.6` the integral is `θ/sin θ = 1.062619`, while the Lean
  right side `π sinh 0/(sin θ sinh 0)` is `0`; the hypothesis `τ ≠ 0` is needed.

## Layer 4: the Mellin form

### 4.1 The Mellin–Barnes integral

- **The Mellin transform of the kernel** (consumed): for `Re s > 0`,
  `∫₀^∞ K_{iτ}(x) x^{s−1} dx = 2^{s−2} Γ((s + iτ)/2) Γ((s − iτ)/2)` (DLMF 10.43.19 at `ν = iτ`,
  owned by SpecialFunctionsBessel §11.4; its integral form is Tau Ceti's
  `Complex.hasMellin_integral_cpow_mul_exp_neg_add_div_Ioi`).
- **The Mellin–Barnes form** (`kontorovichLebedev_eq_mellinInv`): for `ν < 1` and `f ∈ L_{ν,1}`
  (`MellinConvergent f ν`),
  the integrand on the line `Re s = ν` is integrable and
  `𝓚f(τ) = (2πi)⁻¹ ∫_{ν−i∞}^{ν+i∞} 2^{−1−s} Γ((1 − s + iτ)/2) Γ((1 − s − iτ)/2) 𝓜f(s) ds`; in
  Lean, `mellinInv ν` of the integrand at the point `1`. The formula is Yakubovich
  (2.125)–(2.127), p. 63, whose Theorem 2.7 assumes `1 < p ≤ 2`; the case `p = 1` here is an
  adaptation, with the proof route below.
- **The form on `L_{ν,2}`** (prose): for `ν < 1` and `f ∈ L_{ν,2}` the same formula holds, with
  `𝓜f` the `L²` Mellin transform on the line `Re s = ν` (Yakubovich, Theorem 2.7, p. 63, at
  `p = 2`).

*Proof route.* Apply Tau Ceti's Mellin–Parseval formula
`TauCeti.integral_mul_comp_mul_eq_mellinInv` (DLMF 2.5.5) at `x = 1` and `c = 1 − ν`, to `f` and
`h = K_{iτ}`. Its three hypotheses hold:
- convergence: on `Re z = 1 − ν`, `MellinConvergent f (1 − z)` is the hypothesis, and the kernel's
  Mellin integral converges because `Re z > 0` (SpecialFunctionsBessel §11.4);
- vertical integrability: `|𝓜f(1 − z)| ≤ ∫₀^∞ |f(x)| x^{ν−1} dx` is bounded on the line, and the
  kernel's transform `2^{z−2} Γ((z + iτ)/2) Γ((z − iτ)/2)` is integrable on it, decaying like
  `e^{−π|Im z|/2}` times a power (Tau Ceti
  `TauCeti/Analysis/SpecialFunctions/Gamma/Vertical/Basic.lean`);
- continuity of `x ↦ ∫₀^∞ f(t) K_{iτ}(xt) dt` at `1`: for `x ∈ [1/2, 2]` the integrand is
  dominated by `|f(t)| K_0(t/2)` (1.2 and the monotonicity of `K_0`), and
  `K_0(t/2) ≤ C t^{ν−1}` on `(0, ∞)` because `ν < 1`, so dominated convergence applies.

At `x = 1` the left side is `𝓚f(τ)`, and the substitution `s = 1 − z` turns `mellinInv (1 − ν)` of
`𝓜f(1 − z) 𝓜K_{iτ}(z)` into `mellinInv ν` of the stated integrand, with
`𝓜K_{iτ}(1 − s) = 2^{−1−s} Γ((1 − s + iτ)/2) Γ((1 − s − iτ)/2)`; the integrability conjunct is the
vertical integrability after the same substitution. For `L_{ν,2}`, use the `L²` Mellin transform on
`X²_c` (MellinTransformOnWeightedSpaces §4.2, with the unitarity it consumes) at `c = ν`: its
unitarity gives, by polarization, the Parseval identity for `f` and `x ↦ x^{1−2ν} K_{iτ}(x)`, which
lies in `L_{ν,2}` because `ν < 1`.

*Needs:* 1.1–1.2, 2.1; SpecialFunctionsBessel §11.4; MellinTransformOnWeightedSpaces §4.2; Tau Ceti
`TauCeti/Analysis/MellinTransform/Convolution.lean`.

**Checks.**
- `s = 1`, `τ = 0.8`: `∫₀^∞ K_{0.8i}(x) dx = π/(2 cosh(0.4π)) = 0.827128`, by quadrature and from
  `2^{−1} Γ((1 + iτ)/2) Γ((1 − iτ)/2)`; at `s = 0.5 + 0.3i` and `s = 2 − i`, `τ = 1.1`, quadrature
  and the Gamma product agree to 12 digits.
- `f = e^{−x}`, `ν = 1/2`, `τ = 0.8`: the Mellin–Barnes integral is `0.409853 = 𝓚f(0.8)`.
- Negative control (argument of `𝓜f`): with `𝓜f(1 − s)` in place of `𝓜f(s)` the same integral is
  `0.200265`.

## Layer 5: inversion

### 5.1 Lebedev's pointwise inversion theorem

- **Inversion** (`tendsto_kontorovichLebedev_inversion`): let `φ` be piecewise continuous and of
  bounded variation on every compact interval of `(0, ∞)`, integrable against `log(1/x)` on
  `(0, 1/2]` and against `x^{1/2}` on `(1/2, ∞)`. Then at every `x > 0`, with the one-sided limits
  `φ(x−)`, `φ(x+)`, `(2/(π² x)) ∫₀^T τ sinh(πτ) K_{iτ}(x) 𝓚φ(τ) dτ → ½[φ(x−) + φ(x+)]` as
  `T → ∞`. These are Lebedev's hypotheses as printed (Lebedev (5.14.14)–(5.14.15) and footnote 35,
  p. 131, with `f(x) = x^{1/2} φ(x)`); piecewise continuity is read as finitely many
  discontinuities on each compact interval of `(0, ∞)`. The hypotheses `hm`, `hp` of the Lean
  statement only name the one-sided limits, which exist by bounded variation. Sneddon (6-2-11),
  p. 361, states the theorem in his measure `dx/x` under stronger hypotheses.

*Proof route* (after Sneddon pp. 359–361, with the main term separated). Write `θ = log(y/x)` and
`α₀ = |θ|`, so that `cosh α₀ = (x² + y²)/(2xy)`.

1. *Fubini.* `K_0(y) ≤ C log(1/y)` on `(0, 1/2]` and `K_0(y) ≤ C y^{1/2}` on `[1/2, ∞)`, so
   `∫₀^∞ K_0 |φ| < ∞`; with `|K_{iτ}(y)| ≤ K_0(y)` (1.2) and `τ sinh(πτ) |K_{iτ}(x)|` bounded on
   `[0, T]`, Fubini on `[0, T] × (0, ∞)` gives `S_T(x) = ∫₀^∞ φ(y) G_T(x, y) dy`, where
   `S_T(x)` is the truncated integral and
   `G_T(x, y) = (2/(π² x)) ∫₀^T τ sinh(πτ) K_{iτ}(x) K_{iτ}(y) dτ`. The hypotheses also give
   `φ ∈ L¹(0, ∞)`.
2. *The `J_0` identity.* For `y ≠ x`,
   `(2/π) sinh(πτ) K_{iτ}(x) K_{iτ}(y) = ∫_{α₀}^∞ J_0(r) sin(τα) dα` with
   `r = (2xy(cosh α − cosh α₀))^{1/2}` (Sneddon p. 360). Write the product formula of 3.2 as
   `½ ∫_ℝ K_0(R(ξ)) e^{iτξ} dξ`, `R(ξ)² = x² + y² + 2xy cosh ξ`. On the open strips
   `0 < ±Im ξ < π`, `R(ξ)²` avoids `(−∞, 0]`, so `ξ ↦ K_0(R(ξ))` is holomorphic there
   (SpecialFunctionsBessel's `K_0` of complex argument, which agrees with the kernel on `(0, ∞)` by
   its §5.1). Move the line to `Im ξ = ±(π − η)`: the vertical sides vanish because
   `|K_0(z)| ≤ C |z|^{−1/2}` for `|z| ≥ 1`, `Re z ≥ 0` (Hankel's expansion, SpecialFunctionsBessel
   §6.1). Let `η → 0+` by dominated convergence, with `|K_0(z)| ≤ C(1 + |log |z||)` for `|z| ≤ 1`,
   `Re z ≥ 0` (leading behaviour at `0`, SpecialFunctionsBessel §2.2) near the
   logarithmic singularities `ξ = ±α₀ ± iπ`. On `Im ξ = ±π`, `R = (x² + y² − 2xy cosh(Re ξ))^{1/2}`
   is real for `|Re ξ| < α₀`, and those parts cancel in `e^{πτ}(·) − e^{−πτ}(·)`; for
   `|Re ξ| > α₀`, `R = ∓ir` and `K_0(−ir) − K_0(ir) = πi J_0(r)`, from DLMF 10.27.8 and
   `J_0 = (H⁽¹⁾_0 + H⁽²⁾_0)/2` (DLMF 10.4.4; both SpecialFunctionsBessel §1.4).
3. *The main term.* `|J_0(r)| ≤ min(1, C r^{−1/2})` (`|J_0| ≤ 1` from Bessel's integral,
   SpecialFunctionsBessel §5.1; the decay from Hankel's expansion of `J_0`, §6.2) and
   `r ≥ c (xy)^{1/2} e^{α/2}` for `α ≥ α₀ + 1`, so `∫_{α₀}^∞ |J_0(r)| dα < ∞`, and Fubini on
   `[0, T] × [α₀, ∞)` with `∫₀^T τ sin(τα) dτ = −∂_α(sin(αT)/α)` and one integration by parts in `α`
   (with `J_0(r(α₀)) = J_0(0) = 1`) give `π x G_T(x, y) = sin(α₀T)/α₀ + E_T(x, y)`, where
   `E_T(x, y) = ∫_{α₀}^∞ ∂_α[J_0(r)] sin(αT)/α dα` as an improper integral. Under `y = x e^θ` the
   main term contributes `π⁻¹ ∫_ℝ g(θ) sin(Tθ)/θ dθ` with `g(θ) = e^θ φ(x e^θ)`; `g` is integrable
   on `ℝ` because `φ ∈ L¹`, and of bounded variation near `0` because `φ` is near `x`. This is the
   Laplace form of AnalyticNumberTheoryPartIII §7.3 at `c = 0` and `u₀ = 0`, whose truncated
   integral is `∫ g(u) sin(Tu)/(πu) du`; its limit is `½[g(0−) + g(0+)] = ½[φ(x−) + φ(x+)]`.
4. *The remainder.* It remains that `∫₀^∞ φ(y) E_T(x, y) dy → 0`; by dominated convergence this
   follows from a bound `|E_T(x, y)| ≤ C_x (1 + y^{1/2})` for all `T ≥ 1` and all `y`, which
   `φ ∈ L¹` and `h₁` make integrable against `|φ|`, and from `E_T(x, y) → 0` for each `y ≠ x`.
   Both are proved in the variable `r`: since `∂_α[J_0(r)] dα = −J_1(r) dr`,
   `E_T(x, y) = −∫₀^∞ J_1(r) sin(T α(r))/α(r) dr` with `α(r) = arccosh(cosh α₀ + r²/(2xy))`, as an
   improper integral. Split at `r₁ = r(α₀ + 1)`.
   - *First piece, `0 ≤ r ≤ r₁`.* For `y` in a compact neighbourhood of `x` the integrand is
     bounded (`|J_1(r)| ≤ r/2` and `α(r) ≥ c r`), uniformly in `T`. Away from `y = x` it is at most
     `α₀⁻¹ ∫₀^{r₁} |J_1| ≤ C α₀⁻¹ (1 + r₁)^{1/2}`, and `r₁² ≤ e(x² + y²)` because
     `cosh(α₀ + 1) ≤ e cosh α₀` and `2xy cosh α₀ = x² + y²`. This is `O(y^{1/2}/log y)` as
     `y → ∞` and `O(1/log(1/y))` as `y → 0`; the growth `y^{1/2}` is the source of the weight
     `x^{1/2}` on `(1/2, ∞)` in (5.14.15). For fixed `y` the piece tends to `0` by the
     Riemann–Lebesgue lemma, since `α` is a smooth change of variable with `α′ > 0` on `(0, r₁]`.
   - *Second piece, `r ≥ r₁`.* Here `α ≥ 1`. Expand `J_1` by Hankel (SpecialFunctionsBessel
     §6.2, from 10.4.4 and §6.1): the remainder `O(r^{−3/2})` is absolutely integrable, uniformly
     in `y`, and goes to `0` for fixed `y` by the Riemann–Lebesgue lemma. The leading term has
     amplitude `r^{−1/2}/α(r)` and phases `h(r) = r ± T α(r)`, with `α′(r) ≈ 2/r`; the only
     stationary point is `r ≈ 2T`. On the window `[T, 4T]`, where `|h″| ≍ 1/T` and the amplitude is
     `≍ T^{−1/2}/log T`, Tau Ceti's order-`k` van der Corput lemma with `k = 2`
     (`TauCeti.norm_integral_mul_cexp_le_of_le_abs_iteratedDerivWithin`) gives `O(1/log T)`; on
     the rest `|h′|` is bounded below and the amplitude has bounded variation, so the order-1
     lemma (`TauCeti.norm_integral_mul_cexp_le_of_le_abs_deriv`) gives a bound uniform in `T`
     and `y`, tending to `0` for fixed `y` with the window term.

   This step is the analytic core of the theorem: Sneddon asserts the absolute convergence it
   replaces without proof (p. 360). Numerically, `sup_T |E_T(1, y)|` is about `1.03`, `0.71` and
   `0.42` at `y = 10`, `30`, `100`, well inside the bound.

*Needs:* 1.1–1.2, 2.1, 3.2; SpecialFunctionsBessel §§1.4, 2.2, 5.1, 6.1, 6.2;
AnalyticNumberTheoryPartIII §7.3; Tau Ceti `TauCeti/Analysis/Fourier/VanDerCorput.lean`.

**Checks.**
- `φ = e^{−x}` (`𝓚φ = πτ/sinh(πτ)`), `x = 0.4`: `(2/(π² x)) ∫₀^∞ π τ² K_{iτ}(x) dτ` is
  `0.670320 = e^{−0.4}`.
- `φ = e^{−x}`, `x = 1.3`: the same integral is `0.272532 = e^{−1.3}`.
- Negative control (the factor `1/x`): without it the value at `x = 1.3` is `0.354291`, not
  `0.272532`.
- Jump: for `φ = 1_{(0,1)}` at `x = 1` the truncated integrals are `0.438509`, `0.472501`,
  `0.485447`, `0.489025` at `T = 5, 10, 20, 30`, slowly approaching the mean `½` of `φ(1−) = 1`
  and `φ(1+) = 0`.
- Negative control (dropped hypothesis `h₁`): `φ ≡ 1` is continuous, of bounded variation and
  log-integrable at `0`, but `∫_{1/2}^∞ x^{1/2} dx = ∞`. Then `𝓚φ(τ) = π/(2 cosh(πτ/2))`, and the
  truncated integral `(2/(πx)) ∫₀^T τ sinh(πτ/2) K_{iτ}(x) dτ` is Lebedev's expansion at
  `θ = π/2`; at `x = 1` it is `0.610705`, `1.285062`, `1.380089`, `0.133746` at
  `T = 5, 10, 20, 30`, with no limit, not `1`.
- The `J_0` identity at `x = 0.8`, `y = 1.5`, `τ = 1.1`: both sides are `0.509174`.

### 5.2 The regularized inverse on `L_{ν,p}`

- **The regularized inverse** (`kontorovichLebedevRegularizedInverse`): for `0 < ε < π`,
  `(I_ε g)(x) = (2/(π² x^{1−ε})) ∫₀^∞ τ sinh((π − ε)τ) K_{iτ}(x) g(τ) dτ` (Yakubovich (2.14),
  p. 42).
- **The closed form** (`kontorovichLebedevRegularizedInverse_kontorovichLebedev_eq`): for `ν < 1`,
  `p ≥ 1`, `f ∈ L_{ν,p}`, `0 < ε < π` and `x > 0`,
  `(I_ε 𝓚f)(x) = (x^ε sin ε/π) ∫₀^∞ (K_1(R)/R) y f(y) dy`, `R = (x² + y² − 2xy cos ε)^{1/2}`
  (Yakubovich, Theorem 2.1, (2.15), p. 42).
- **Inversion** (`tendsto_kontorovichLebedevRegularizedInverse`): for `0 < ν < 1`, `p ≥ 1` and
  `f ∈ L_{ν,p}`, `I_ε 𝓚f → f` in `L_{ν,p}` and almost everywhere on `(0, ∞)` as `ε → 0+`
  (Yakubovich, Theorem 2.2, (2.18)–(2.19), p. 43).
- **Uniqueness** (prose): for `0 < ν < 1`, `p ≥ 1` and `f ∈ L_{ν,p}`, `𝓚f = 0` implies `f = 0`
  almost everywhere (Yakubovich p. 44).

*Proof route.* The closed form: insert `𝓚f`; by 1.2 with `(π − ε)/2 < δ < π/2` and 2.1 the double
integral converges absolutely, and Fubini with the `τ sinh(ατ)` integral of 3.2 at `α = π − ε`
(`cos α = −cos ε`, `sin α = sin ε`) gives the formula. Inversion (Yakubovich pp. 43–44,
(2.20)–(2.23)): after `y = xt` the closed form is
`(x^{1+ε} sin ε/π) ∫₀^∞ t K_1(x r)/r · f(xt) dt` with `r = (1 + t² − 2t cos ε)^{1/2}`. Since
`z K_1(z) → 1` as `z → 0`, its main part is `∫₀^∞ P_ε(t) f(xt) dt` with the Poisson-type kernel
`P_ε(t) = (sin ε/π) t/(1 + t² − 2t cos ε)`, which concentrates at `t = 1` as `ε → 0+`, and the
remainder tends to `0`; Minkowski's integral inequality in `L_{ν,p}` (where `0 < ν < 1` makes the
weighted masses of `P_ε` converge) gives the norm limit, and a maximal-function bound gives
almost-everywhere convergence.
Uniqueness: `I_ε 0 = 0` and the almost-everywhere limit.

*Needs:* 1.2, 2.1, 3.2; SpecialFunctionsBessel §2.2; Tau Ceti
`TauCeti/MeasureTheory/Integral/MinkowskiIntegral.lean` (Minkowski's integral inequality),
`TauCeti/MeasureTheory/Integral/MaximalFunction.lean` (the maximal function).

**Checks.**
- `kontorovichLebedevRegularizedInverse`: for `f = e^{−x}`, `x = 1.3`, `ε = 1`, the definition and
  the closed form are both `0.076870`.
- `kontorovichLebedevRegularizedInverse`: the same at `ε = 0.3`, both `0.181345`.
- `kontorovichLebedevRegularizedInverse`: the same at `ε = 0.05`, both `0.254305`, approaching
  `e^{−1.3} = 0.272532`.
- At `ε = π` the weight `sinh((π − ε)τ)` vanishes, so `I_π g = 0` for every `g`; the theorems use
  `ε < π`.
- Negative control (angle in `R`): with `cos 2ε` in place of `cos ε` the closed form at `ε = 0.3`,
  `x = 1.3` is `0.059721`, not `0.181345`.

## Layer 6: the transform on `L²((0, ∞), x dx)`

### 6.1 The Plancherel theorem

- **The Plancherel measure** (`kontorovichLebedevWeight`): as in the Conventions.
- **The Plancherel theorem** (`exists_kontorovichLebedev_linearIsometryEquiv`): there is a linear
  isometry `T` of `L²((0, ∞), x dx)` onto `L²((0, ∞), (2/π²) τ sinh(πτ) dτ)` with `T f = 𝓚f`
  almost everywhere whenever `∫₀^∞ K_0(x) ‖f(x)‖ dx < ∞`, and whose inverse is the limit in
  `L²(x dx)` of `(2/(π² x)) ∫_{(0, N]} τ sinh(πτ) K_{iτ}(x) h(τ) dτ` as `N → ∞` (Yakubovich,
  Theorem 2.4, p. 54, with (2.76), p. 53).
- **Parseval and truncations** (prose):
  `∫₀^∞ x f(x) conj(g(x)) dx = (2/π²) ∫₀^∞ τ sinh(πτ) T f(τ) conj(T g(τ)) dτ`
  (`LinearIsometryEquiv.inner_map_map`;
  Yakubovich (2.47)–(2.49), pp. 48–49), and the truncations `∫_{1/N}^N K_{iτ}(x) f(x) dx`
  converge to `T f` in `L²((2/π²) τ sinh(πτ) dτ)`, since each truncation satisfies the `K_0`
  condition and `T` is continuous.
- **The pointwise Parseval relation** (prose): if `g ∈ L¹(K_0(x cos δ) dx)` and
  `h ∈ L¹(τ e^{(π−δ)τ} dτ)` for some `δ ∈ [0, π/2)`, and
  `f(x) = (2/(π² x)) ∫₀^∞ τ sinh(πτ) K_{iτ}(x) h(τ) dτ`, then
  `∫₀^∞ x f(x) conj(g(x)) dx = (2/π²) ∫₀^∞ τ sinh(πτ) h(τ) conj(𝓚g(τ)) dτ`, all integrals
  absolutely convergent (Yakubovich, Lemma 2.4, p. 49).
- **Sneddon's form** (prose):
  `∫₀^∞ x⁻¹ f(x) conj(g(x)) dx = (2/π²) ∫₀^∞ τ sinh(πτ) 𝓚[x⁻¹f](τ) conj(𝓚[x⁻¹g](τ)) dτ`
  (Sneddon (6-4-1), p. 362), by the
  substitution `f ↦ x⁻¹ f`.

*Proof route.* Write `e_θ(x) = e^{−x cos θ}` for `0 < θ < π/2`. By 3.3,
`𝓚e_θ(τ) = π sinh(θτ)/(sin θ sinh(πτ))`, and Lebedev's expansion (3.1) with Fubini (1.2 with
`θ < δ < π/2`) gives
`(2/π²) ∫₀^∞ τ sinh(πτ) 𝓚e_θ 𝓚e_θ' dτ = 1/(cos θ + cos θ')² = ∫₀^∞ x e_θ e_θ' dx`, so `𝓚` is
isometric on the span of the `e_θ`. A function `D` on `(0, ∞)` with `τ e^{aτ} D ∈ L¹` for every
`a < π/2` and `∫₀^∞ τ sinh(θτ) D(τ) dτ = 0` for `0 < θ < π/2` vanishes almost everywhere: the
integral is holomorphic in `θ` on `|Re θ| < π/2`, so it vanishes there, and at `θ = iξ` it says that
the Fourier transform of the odd extension of `τ D(τ)` vanishes (Tau Ceti
`TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`). Density: if `g ∈ L²(x dx)` is orthogonal to
every `e_θ`, the Laplace transform of `x g(x)`, holomorphic on `Re s > 0` (Tau Ceti
`TauCeti/Analysis/LaplaceTransform/Basic.lean`), vanishes on `(0, 1)` and hence on `Re s > 0`, and
`g = 0` by the same Fourier uniqueness on a vertical line. So `𝓚` extends to an isometry `T`.
Surjectivity: an `h ∈ L²(weight)` orthogonal to every `𝓚e_θ` satisfies the hypothesis of the lemma
with `D = h` (Cauchy–Schwarz against the weight), so `h = 0`. Agreement: for `f` with compact
support in `(0, ∞)`, `D = T f − 𝓚f` satisfies the lemma's hypotheses: `∫₀^∞ τ sinh(θτ) T f(τ) dτ`
and `∫₀^∞ τ sinh(θτ) 𝓚f(τ) dτ` are both absolutely convergent integrals equal to
`(π sin θ/2) ∫₀^∞ x e^{−x cos θ} f(x) dx` (for `T f` through its inner product with `𝓚e_θ`, for `𝓚f`
by Fubini and Lebedev's expansion), so `∫₀^∞ τ sinh(θτ) D(τ) dτ = 0`, and `𝓚f` decays like `e^{−δτ}`
for every `δ < π/2` (2.1); the `K_0` condition passes to the limit along truncations by dominated
convergence. The inverse: `T⁻¹ = T*`, and for `h` supported in `(0, N]` Fubini identifies `T* h`
with the truncated integral.

*Needs:* 1.2, 2.1, 3.1, 3.3; Tau Ceti `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`,
`TauCeti/Analysis/LaplaceTransform/Basic.lean`; Mathlib `LinearIsometryEquiv.inner_map_map`.

**Checks.**
- `kontorovichLebedevWeight`: its density at `τ = 1` is `(2/π²) sinh π = 2.340264`.
- For `f = e^{−x}`: `(2/π²) ∫₀^∞ τ sinh(πτ) (πτ/sinh(πτ))² dτ = 1/4 = ∫₀^∞ x e^{−2x} dx`.
- For `f = e^{−x}`, `g = e^{−2x}`: both sides of the Parseval relation are `1/9`, and in Sneddon's
  form with `x e^{−x}`, `x e^{−2x}` both sides are again `1/9`.
- Exponentials: `(2/(sin θ sin θ′)) ∫₀^∞ τ sinh(θτ) sinh(θ′τ)/sinh(πτ) dτ = 1/(cos θ + cos θ′)²`,
  `0.529190` at `(θ, θ′) = (0.4, 1.1)` and `1.903991` at `(1.2, 1.2)`.
- Negative control (weight constant): with `1/π²` in place of `2/π²` the norm of `𝓚[e^{−x}]` is
  `1/8`, not `1/4`.

## Layer 7: the modified Bessel operator

### 7.1 The operational rule

- **The rule** (`kontorovichLebedev_modifiedBesselOperator`): let `f` be twice differentiable on
  `(0, ∞)`, let `K_{iτ}(x) x⁻¹ f(x)` and `K_{iτ}(x)(x f″(x) + f′(x) − x f(x))` be integrable on
  `(0, ∞)`, and let `x[K_{iτ}(x) f′(x) − K_{iτ}′(x) f(x)] → 0` as `x → 0+` and as `x → ∞`. Then
  `𝓚[x f″ + f′ − x f](τ) = −τ² 𝓚[x⁻¹ f](τ)`. An adaptation, with the proof route below: the
  hypotheses are this roadmap's. In Sneddon's measure the rule is `𝓚[x⁻¹ A f] = −τ² 𝓚[x⁻¹ f]` for
  `A f = x² f″ + x f′ − x² f`; Davies §15.5, pp. 258–259, uses it formally (his footnote 5), when
  the wedge problem is transformed by integrating by parts twice against `r K_ν`.

*Proof route.* With `W(x) = x(K_{iτ}(x) f′(x) − K_{iτ}′(x) f(x))`, the equation of 1.1 gives
`W′ = K_{iτ}(x f″ + f′ − x f) + τ² x⁻¹ K_{iτ} f` on `(0, ∞)`. Integrate over `[a, b]` and let
`a → 0+`, `b → ∞`: the boundary hypotheses kill `W(b) − W(a)` and the integrability hypotheses
pass to the limit.

*Needs:* 1.1.

**Checks.**
- `f = x e^{−x}`, `τ = 0.9`: `x f″ + f′ − x f = (1 − 3x) e^{−x}`, and both sides are `−0.271952`.
- Negative control (Sneddon's measure omitted): `𝓚[A f](0.9) = −0.382037`, while
  `−τ² 𝓚[f](0.9) = −0.164077`; the rule holds for `x⁻¹ A f` and `x⁻¹ f`, not for `A f` and `f`.

## Layer 8: the Lebedev–Skalskaya transform

### 8.1 The kernel, the transform and inversion

- **The kernel** (prose): for real `a`, real `τ` and `x > 0`,
  `Re K_{a+iτ}(x) = ∫₀^∞ e^{−x cosh v} cosh(av) cos(τv) dv` and
  `Im K_{a+iτ}(x) = ∫₀^∞ e^{−x cosh v} sinh(av) sin(τv) dv`, and both are at most `K_a(x)` in
  absolute value (Yakubovich (6.5)–(6.7), p. 172): Tau Ceti's cosh form and
  `Complex.norm_positiveAxisBesselK_le`.
- **The transform** (`lebedevSkalskayaRe`): `𝓚^{Re} f(τ) = ∫₀^∞ Re K_{1/2+iτ}(x) f(x) dx`
  (Yakubovich (6.1), p. 171, at `a = 1/2`; (6.74), p. 182).
- **Absolute convergence** (`integrableOn_lebedevSkalskayaRe_integrand`): for `ν < 1/2`, `p ≥ 1`
  and `f ∈ L_{ν,p}`, the integrand is integrable for every real `τ` (Yakubovich, Theorem 6.1,
  p. 175, at `a = 1/2`).
- **The regularized inverse** (`lebedevSkalskayaRegularizedInverse`): for `0 < ε < π/2`,
  `(I^{Re}_ε g)(x) = (4 x^ε/π²) ∫₀^∞ cosh((π − 2ε)τ) Re K_{1/2+iτ}(x) g(τ) dτ` (Yakubovich (6.39),
  p. 177).
- **The closed form** (`lebedevSkalskayaRegularizedInverse_lebedevSkalskayaRe_eq`): for `ν < 1/2`,
  `p ≥ 1`, `f ∈ L_{ν,p}`, `0 < ε < π/2` and `x > 0`, with `R = (x² + y² − 2xy cos 2ε)^{1/2}`,
  `(I^{Re}_ε 𝓚^{Re} f)(x) = (x^ε sin ε/π) ∫₀^∞ (K_0(R) + (x + y) K_1(R)/R) f(y) dy` (Yakubovich,
  Theorem 6.2, (6.40), p. 177).
- **Inversion** (`tendsto_lebedevSkalskayaRegularizedInverse`): for `0 < ν < 1/2`, `p ≥ 1` and
  `f ∈ L_{ν,p}`, `I^{Re}_ε 𝓚^{Re} f → f` in `L_{ν,p}` and almost everywhere on `(0, ∞)` as
  `ε → 0+` (Yakubovich, Theorem 6.3, (6.44)–(6.45), p. 178, who prints `−1 < ν < 1/2`; the norm
  limit fails for `−1 < ν < 0`, and at `ν = 0` for `p = 1`, as the Checks show).
- **The transform with kernel `Im K_{1/2+iτ}`** (prose):
  `𝓚^{Im} f(τ) = ∫₀^∞ Im K_{1/2+iτ}(x) f(x) dx` converges absolutely under the same
  hypotheses, and `f` is recovered by the regularized inverse with `Im K_{1/2+iτ}` in place of
  `Re K_{1/2+iτ}`, in `L_{ν,p}` and almost everywhere for
  `0 < ν < 1/2` (Yakubovich, Remark 6.1, (6.76)–(6.77), p. 182, with the same correction).

*Proof route.* Absolute convergence: `|Re K_{1/2+iτ}(x)| ≤ K_{1/2}(x) = (π/(2x))^{1/2} e^{−x}` and
Hölder's inequality as in 2.1, where `ν < 1/2` makes `x^{1/p−ν−1/2}` locally in `L^q` at `0`. The
closed form (Yakubovich pp. 177–178): the shifted representation of `Re K_{1/2+iτ}` gives
`|Re K_{1/2+iτ}(x)| ≤ e^{−δτ} K_{1/2}(x cos δ)` (Yakubovich (6.10)–(6.11), p. 172), which with
`π/2 − ε < δ < π/2` justifies Fubini; the `τ`-integral is the Lebedev–Skalskaya analogue of
Macdonald's integral, Yakubovich (6.28)–(6.30), p. 175, proved from the representations
(6.8)–(6.9), p. 172, as in 3.2. Inversion, as in 5.2: after `y = xt`, with
`r = (1 + t² − 2t cos 2ε)^{1/2}` and `z K_1(z) ≤ 1`, `z K_0(z) ≤ C`, the kernel is at most
`(x^ε sin ε/π)((1 + t)/r² + C/r)` for `x ≤ 1`, and the exponential decay of `K_0` and `K_1` absorbs
`x^ε` for `x > 1`. The main part `(sin ε/π)(1 + t)/r²` concentrates at `t = 1` with limiting mass
`1`. At infinity both parts are of order `1/t`, so their masses against `t^{−ν}` converge for
`ν > 0` only; with `ν < 1/2`, which the transform needs, this is the stated range. Yakubovich's
bound `|R̂(x, t, ε)| < C`, p. 178, from which the range `−1 < ν` is derived, fails: `R̂` has the
factor `1 + cos 2ε + t sin 2ε`, unbounded in `t`.

*Needs:* 1.1–1.2, 2.1, 3.2, 5.2; SpecialFunctionsBessel §2.2; Tau Ceti
`TauCeti/MeasureTheory/Integral/MinkowskiIntegral.lean`,
`TauCeti/MeasureTheory/Integral/MaximalFunction.lean`.

**Checks.**
- Kernel at `x = 0.9`, `τ = 1.4`: `Re K_{1/2+1.4i}(0.9) = 0.200949` and
  `Im K_{1/2+1.4i}(0.9) = 0.141672` by the library and by the representations, both at most
  `K_{1/2}(0.9) = 0.537123`.
- `lebedevSkalskayaRe`: `𝓚^{Re}[e^{−x}](τ) = π/(2 cosh(πτ))`, `0.466257` at `τ = 0.6`, and
  `𝓚^{Im}[e^{−x}](τ) = πτ/cosh(πτ)`, `0.559509` at `τ = 0.6`; both agree with quadrature.
- Negative control (kernel order): with `K_{iτ}` in place of `Re K_{1/2+iτ}` the transform of
  `e^{−x}` at `τ = 0.6` is `0.585915`.
- `lebedevSkalskayaRegularizedInverse`: for `f = e^{−x}` at `x = 0.9`, definition and closed form
  agree, `0.205646` at `ε = 0.6` and `0.354338` at `ε = 0.1`, approaching `e^{−0.9} = 0.406570`.
- Negative control (weight of the regularized inverse): with `cosh((π − ε)τ)` in place of
  `cosh((π − 2ε)τ)` the value at `ε = 0.6`, `x = 0.9` is `0.268303`, not `0.205646`.
- Negative control (angle in `R`): with `cos ε` in place of `cos 2ε` the closed form at `ε = 0.6`,
  `x = 0.9` is `0.512639`.
- Negative control (`0 < ν`): `f(y) = y 1_{(0,1)}(y)` has norm `∫₀¹ y · y^{−3/2} dy = 2` in
  `L_{−1/2,1}`. At `ε = 0.1` the closed form is `0.032882`, `0.020202`, `0.015499` at
  `x = 10⁻², 10⁻³, 10⁻⁴`, of order `x^ε` as `x → 0`, so `I^{Re}_ε 𝓚^{Re} f ∉ L_{−1/2,1}` for every
  `ε < 1/2`. The same holds in `L_{ν,p}` for `−1 < ν < 0` and every `p ≥ 1`, once `ε ≤ −ν`. At
  `ν = 0`, `p = 1` the same lower bound gives norms of order `sin ε/ε` near `x = 0`, which do not
  tend to `0`.
- At `ν = 0`, `p = 2`, which the theorem does not cover, the same `f` is no counterexample: the norm
  of `I^{Re}_ε 𝓚^{Re} f − f` is `0.2842`, `0.1358`, `0.0969` at `ε = 0.1, 0.02, 0.01`.
- The same `f` in `L_{1/4,1}`: the norm of `I^{Re}_ε 𝓚^{Re} f − f` is `0.3116`, `0.2045`, `0.1069`,
  `0.0626` at `ε = 0.1, 0.05, 0.02, 0.01`, decreasing to `0`.

## Downstream consumers

- MehlerFockAndOtherIndexTransforms uses the kernel with its cosine form (1.1), the bound
  `|K_{iτ}(x)| ≤ K_0(x)` (1.2) and the transform (2.1) for its exponential pairs and for the
  composition of the Mehler–Fock transform with the Hankel transform.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: the kernel `besselKIndex` with its cosine form, shifted contour and exponential bound
(1.1–1.2); the weighted measure, the transform, its absolute convergence, decay, smoothness and
integrability (2.1); the cosine index integral in the strip, its real and imaginary parts, the sine
index integral and Lebedev's expansion (3.1); Macdonald's index integrals and the product formula
(3.2); the Laplace transform of the kernel and the composition formula (3.3); the Mellin–Barnes form
(4.1); Lebedev's inversion theorem (5.1); the regularized inverse, its closed form, inversion in
`L_{ν,p}` and uniqueness (5.2); the Plancherel measure and theorem with the Parseval relations
(6.1); the operational rule (7.1); the Lebedev–Skalskaya transform, its regularized inverse, closed
form and inversion (8.1). The bullets marked *consumed* restate results of other roadmaps in the
form used here; they are not targets.

**Not owned here.**
- The Macdonald function of complex order, its integral representations and its Mellin transform are
  SpecialFunctionsBessel's (§§5.1, 11.4) and Tau Ceti's (the integral form of DLMF 10.43.19 is
  `Complex.hasMellin_integral_cpow_mul_exp_neg_add_div_Ioi`); so are Hankel's expansion and the
  connection formulas used in 5.1 (SpecialFunctionsBessel §§1.4, 6.1). 1.1 records only the
  imaginary-order forms used here. SpecialFunctionsBessel lists the functions of imaginary order
  (DLMF §10.45) and the Kontorovich–Lebedev transform (DLMF 10.43.30–10.43.31; Lebedev
  (5.14.14)–(5.14.15)) under its *Beyond*; this roadmap owns the transform, and of §10.45 only the
  facts about `K_{iτ}` in Layer 1.
- Fourier cosine inversion is FourierCosineSineAndHankelTransforms's (§1.2), and the ratio pair is
  FourierTransformPositivityInversionAndClassicalPairs's (§2.4). The Mellin–Parseval formula and the
  uniqueness of the Fourier transform on `L¹` are Tau Ceti's; the `L²` Mellin transform on `X²_c` is
  MellinTransformOnWeightedSpaces's (§4.2, with the unitarity it consumes), van der Corput's
  estimates are Tau Ceti's, and Dirichlet's pointwise inversion is AnalyticNumberTheoryPartIII's
  (§7.3).
- The Mehler–Fock transform and the index transforms with Legendre, Whittaker and Gauss-function
  kernels are MehlerFockAndOtherIndexTransforms's.

## Exact supplier contracts

### From Mathlib

- `mellin`, `mellinInv`, `MellinConvergent`: the Mellin transform and its inverse (4.1).
- `BoundedVariationOn`: bounded variation (5.1).
- `LinearIsometryEquiv.inner_map_map`: inner products under a unitary map (6.1).
- `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`: Cauchy's theorem on rectangles
  (1.2).
- `hasDerivAt_integral_of_dominated_loc_of_deriv_le`: differentiation under the integral sign
  (2.1, 3.1, 3.2).

### From Tau Ceti

- `Complex.positiveAxisBesselK`, `Complex.positiveAxisBesselK_eq_integral_cosh`,
  `Complex.positiveAxisBesselK_neg`, `Complex.positiveAxisBesselK_ode`,
  `Complex.positiveAxisBesselK_of_nonpos`, `Complex.norm_positiveAxisBesselK_le` and
  `Complex.re_positiveAxisBesselK_ofReal_pos` in
  `TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.lean`: the kernel, its cosine form,
  evenness, equation, bound and positivity (1.1–1.2, 3.2, 8.1), with the full-line form
  `Complex.positiveAxisBesselK_eq_integral` and the derivative in the argument of the same module
  (1.2, 3.2).
- `TauCeti.integral_mul_comp_mul_eq_mellinInv` in
  `TauCeti/Analysis/MellinTransform/Convolution.lean`: the Mellin–Parseval formula DLMF 2.5.5, with
  its convergence, vertical-integrability and continuity hypotheses (4.1).
- `Complex.hasMellin_integral_cpow_mul_exp_neg_add_div_Ioi` in
  `TauCeti/Analysis/SpecialFunctions/MacdonaldIntegral.lean`: the integral form of DLMF 10.43.19
  (4.1, consumed).
- `TauCeti/Analysis/SpecialFunctions/Gamma/Vertical/Basic.lean`: integrability of products of
  Gamma functions on vertical lines (4.1).
- `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean`: uniqueness of the Fourier transform on
  `L¹(ℝ)` (6.1).
- `TauCeti.lintegral_Lp_lintegral_le` in `TauCeti/MeasureTheory/Integral/MinkowskiIntegral.lean`:
  Minkowski's integral inequality (5.2, 8.1).
- `TauCeti/MeasureTheory/Integral/MaximalFunction.lean`: the Hardy–Littlewood maximal function
  (5.2, 8.1).
- `TauCeti.norm_integral_mul_cexp_le_of_le_abs_deriv` and
  `TauCeti.norm_integral_mul_cexp_le_of_le_abs_iteratedDerivWithin` in
  `TauCeti/Analysis/Fourier/VanDerCorput.lean`: van der Corput's estimates of order 1 and of order
  `k ≥ 2`, with an amplitude (5.1).
- `TauCeti.differentiableOn_of_hasLaplace_re_gt` in `TauCeti/Analysis/LaplaceTransform/Basic.lean`:
  holomorphy of absolutely convergent Laplace integrals (3.3, 6.1).

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- §1.4: the connection formulas DLMF 10.27.8 between `K_ν` and `H⁽¹⁾_ν`, `H⁽²⁾_ν` and DLMF 10.4.4,
  `J_ν = (H⁽¹⁾_ν + H⁽²⁾_ν)/2` (5.1).
- §5.1: Bessel's integral (for `|J_0| ≤ 1`), `K_ν` of complex argument and the agreement of its
  `K_ν` with Tau Ceti's on `(0, ∞)` (1.1, 5.1).
- §2.2: the leading behaviour of `K_0` at `0`, for `|K_0(z)| ≤ C(1 + |log |z||)` (2.1, 5.1, 5.2,
  8.1).
- §6.1: Hankel's expansions of `H⁽¹⁾_ν`, `H⁽²⁾_ν` and `K_ν` for large argument (5.1).
- §6.2: the consequences for `J_ν`, used for `J_0` and `J_1` (5.1).
- §11.4: the Mellin transform DLMF 10.43.19 (4.1).

### From [AnalyticNumberTheoryPartIII](../AnalyticNumberTheoryPartIII/README.md)

- §7.3: the Laplace form of pointwise inversion at points of bounded variation, at `c = 0` (5.1).

### From [FourierTransformPositivityInversionAndClassicalPairs][FourierPairs]

- §2.4: the ratio pair, the transform of `sin(πa)/(2(cosh πx + cos πa))` for `|a| < 1` (3.3).

### From FourierCosineSineAndHankelTransforms

- §1.1: the cosine transform in its normalization (3.1).
- §1.2: cosine inversion of integrable functions at points `x > 0` of bounded variation (3.1,
  3.2).

### From [MellinTransformOnWeightedSpaces](../MellinTransformOnWeightedSpaces/README.md)

- §4.2: the `L²` Mellin transform on `X²_c`, with the unitarity it consumes; polarization gives the
  Parseval identity (4.1).

## Beyond this roadmap

- The range of `𝓚` on `L_{ν,p}`: a function is a transform of an `L_{ν,p}` function exactly when it
  lies in some `L^r(0, ∞)` and its regularized inverses converge in `L_{ν,p}` (Yakubovich,
  Theorem 2.3, pp. 44–45), and the analogous range of the Lebedev–Skalskaya transform (Theorem
  6.4, p. 179).
- The Mellin form on `L_{ν,p}` for `1 < p < 2` (Yakubovich, Theorem 2.7, p. 63), which needs the
  Hausdorff–Young theory of the Mellin transform on `L_{ν,p}`.
- The conditional Fourier inversions of the kernel,
  `cos(x sinh a) = (2/π) ∫₀^∞ cosh(πτ/2) K_{iτ}(x) cos(aτ) dτ` and
  `sin(x sinh a) = (2/π) ∫₀^∞ sinh(πτ/2) K_{iτ}(x) sin(aτ) dτ` as improper integrals, the limits
  `b → ±π/2` of the complex shift of 3.1; they need the large-`τ` asymptotics of `K_{iτ}(x)` (DLMF
  §10.45).
- Lebedev's inversion theorem (5.1) without piecewise continuity: the route of 5.1 uses only
  bounded variation near `x` and the integrability hypotheses, but no source states this form.
- The Plancherel theorem of the Lebedev–Skalskaya transforms with kernels `Re K_{1/2+iτ}` and
  `Im K_{1/2+iτ}` (Yakubovich, Theorem 6.8 and (6.117), p. 190, with Theorems 6.5–6.7,
  pp. 184–187).
- The Lebedev–Skalskaya transforms with kernels `Re K_{a+iτ}` and `Im K_{a+iτ}` for `a ≠ 1/2`
  (Yakubovich, Theorem 6.1, p. 175, and (6.26)–(6.27), pp. 174–175).
- The convolution structure of the Kontorovich–Lebedev transform (Yakubovich, Chapter 4) and its
  distributional theory.

## Prior formalization

The Lean project [lean-SFIT](https://github.com/bjbraams/lean-SFIT) (Apache 2.0), commit `33d8c89`,
builds its kernel on lean-DLMF's `K_ν` of complex order and proves without `sorry`, in its
`IndexTransforms` namespace (checked with `#print axioms`):

- 1.1: the cosine form, realness, evenness and the modified Bessel equation of `K_{iτ}`
  (`SFIT/IndexTransforms/Basic/Kernel.lean`).
- 1.2: the shifted contour and the exponential bound (`SFIT/IndexTransforms/KernelTheory.lean`).
- 2.1: the bound by `∫ K_0 |f|` and continuity under the `K_0` condition
  (`SFIT/IndexTransforms/Existence.lean`).
- 4.1: the Mellin transform of `K_{iτ}` (`SFIT/IndexTransforms/Mellin.lean`).
- 7.1: the operational rule (`SFIT/IndexTransforms/Operator.lean`).
- 8.1: the representations of `Re K_{a+iτ}`, `Im K_{a+iτ}` and their bounds by `K_a`
  (`SFIT/IndexTransforms/Basic/Kernel.lean`).

The other targets of Layers 2–8 are stated there with `sorry` and are not credited.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `6f46232b`,
proves without `sorry` the cosh form of `K_ν` for complex order and `Re z > 0`, the Mellin
transform DLMF 10.43.19, the modified Bessel equation for all complex orders, the bound
`|K_ν(z)| ≤ K_{Re ν}(Re z)` (`DLMF/Bessel/KIntegralRep.lean`, `DLMF/Bessel/KMellin.lean`,
`DLMF/Bessel/Basic/SecondKind.lean`, `DLMF/Bessel/ModifiedComparison.lean`), and the Fourier
transform of `sinh(ax)/sinh(πx)`, the ratio pair of 3.3 in its normalization
(`DLMF/AlgebraicAnalytic/Transforms/Tables/HyperbolicSineRatio.lean`); all checked with
`#print axioms`.

## References

The locators refer to these editions; page numbers are printed page numbers.

- B. Davies, *Integral Transforms and Their Applications*, 3rd ed., Springer, 2002.
- N. N. Lebedev, *Special Functions and Their Applications*, Prentice-Hall, 1965.
- F. Oberhettinger, *Tables of Bessel Transforms*, Springer, 1972.
- I. N. Sneddon, *The Use of Integral Transforms*, McGraw-Hill, 1972.
- S. B. Yakubovich, *Index Transforms*, World Scientific, 1996.

[FourierPairs]: ../FourierTransformPositivityInversionAndClassicalPairs/README.md
