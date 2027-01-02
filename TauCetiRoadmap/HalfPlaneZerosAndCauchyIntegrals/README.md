# Roadmap: Zeros of holomorphic functions in a half-plane and positive values of Cauchy integrals

**Summary.** A function that is holomorphic in a half-plane, continuous up to the boundary line and
convergent at infinity has finitely many zeros there when its limit and its boundary values are not
zero, and their number is the number of turns of the boundary curve about the origin. This is
Nyquist's method for the stability of feedback systems. The roadmap proves the count and the ways in
which it is used: with poles, with polynomial growth, with zeros on the boundary line, as a signed
number of crossings of a ray, and as a function of a parameter, where zeros enter or leave the
half-plane through the line. For a simple zero near the line it bounds the displacement across the
line with a small relative error, also where this displacement is smaller than every power of the
parameter. It first supplies the functions to which the count is applied, the Cauchy integrals of
densities on the line: a Dini condition on the density gives a continuous extension to the closed
half-plane, one derivative more gives a derivative up to the boundary, and Hölder densities give
Hölder functions. It ends with Penrose's criterion. Let `F` be a real function on the line whose
derivative is integrable, satisfies a Dini condition and has finitely many zeros. Then the Cauchy
integral of `F'` takes a positive value in the open half-plane exactly when
`∫ (F(v) − F(w))/(v − w)² dv > 0` at some local minimum `w` of `F`, and the number of solutions at
each level is a number of minima minus a number of maxima. For the Gaussian there are no such
solutions, and a root of the continued equation near the line is located, with its exponentially
small distance from the line. The criterion and this root come from plasma physics, where they
decide which velocity distributions make small electrostatic waves grow and give the rate of Landau
damping.

The nearest roadmaps are [HilbertTransformOnTheLine](../HilbertTransformOnTheLine/README.md), which
has the principal value and the almost everywhere boundary values,
[ConjugateFunctionAndFiniteHilbertTransform][CF] for the circle and the interval, ConformalMapping,
which has the argument principle on Jordan domains, used here for half-discs, and
[TemperedDistributionsHomogeneousAndPrincipalValue][TD], which has the limits of `1/(x ± iε)` as
distributions. Layer 1 concerns Cauchy integrals. Layers 2 to 4 concern general functions on the
half-plane: the argument principle, crossings of a ray, and dependence on a parameter. These two
parts are independent of each other. Layer 5 combines them, for the Cauchy integral of a derivative.

## Conventions

- **Half-planes.** All statements are for the upper half-plane `Im z > 0`. A right half-plane
  `Re s > 0` is carried to it by `z = i s`, which maps the imaginary axis `s = iω`, with `ω`
  decreasing, to the real axis with `z = −ω` increasing. Functions are defined on `ℂ`, and only
  their values for `Im z ≥ 0` matter.
- **Cauchy integral.** `cauchyIntegral g z = ∫ g(t)/(t − z) dt`, without the factor `1/(2πi)`. The
  density has values in a complex Banach space `E` in Layer 1.
- **Hilbert transform.** `H g(x) = π⁻¹ p.v. ∫ g(t)/(x − t) dt`, with the definitions and the sign of
  HilbertTransformOnTheLine §1.1. Thus `p.v. ∫ g(t)/(t − x) dt = −π H g(x)`.
- **Extension.** `cauchyUpper g` is the Cauchy integral for `Im z > 0` and `iπ (g + i H g)` at real
  points, which is `iπ g(x) + p.v. ∫ g(t)/(t − x) dt`. Its values for `Im z < 0` have no meaning.
- **Dini conditions.** `IsDiniOn g U`: `‖g(s) − g(t)‖ ≤ ω(|s − t|)` for `s, t ∈ U` with a monotone
  `ω` for which `ω(s)/s` is integrable on `(0, 1]`. `IsLocallyDiniOn g U`: such a bound holds on a
  neighbourhood of each point of `U`.
- **Half-plane functions.** `IsHalfPlaneFunction f L`: `f` is continuous for `Im z ≥ 0`, holomorphic
  for `Im z > 0`, and `f(z) → L` as `|z| → ∞` in the closed half-plane.
- **Count.** `zeroCount f = Σ_{Im z > 0} ord_z f`, a finite sum over the support, which is the
  number of zeros with multiplicity when they are finitely many. It is `0` by convention when the
  sum has infinite support.
- **Index.** `HasLineIndex φ n`: `φ = exp ∘ l` with `l` continuous on `ℝ` and convergent at both
  ends, and `l(+∞) − l(−∞) = 2πi n`. It is the index about `0` of the closed curve that `φ` traces
  on the line with one point at infinity.

## Layer 1: boundary values of Cauchy integrals

### 1.1 The limit at a point

- **Limit in a cone** (`exists_hasHilbertTransformAt_tendsto_cauchyIntegral`): let `g(t)/(1 + |t|)`
  be integrable and let `(g(t) − g(x))/(t − x)` be integrable near `x`. Then the principal value
  `H g(x)` exists, and for every `a` the Cauchy integral tends to `iπ (g(x) + i H g(x))` as `z → x`
  with `|Re z − x| ≤ a Im z` (the formula is that of Ablowitz–Fokas, Lemma 7.2.1, p. 518, and King,
  (3.164), p. 111, for Hölder densities on curves).
- **From below** (prose): under the same hypotheses, for `z → x` with `|Re z − x| ≤ −a Im z` the
  limit is `−iπ (g(x) − i H g(x))`. This is the first target for `t ↦ g(−t)`, whose Cauchy integral
  at `−z` is `−cauchyIntegral g z`. So the jump is `2πi g(x)` and the sum of the two limits is
  `−2π H g(x)` (Ablowitz–Fokas, (7.2.10), p. 520).

*Proof route.* Split the integral at `|t − x| = 1`. The far part is continuous at `x` by dominated
convergence. In the near part write `g(t) = (g(t) − g(x)) + g(x)`. In the cone
`|t − z| ≥ |t − x|/√(1 + a²)`, so the first term is dominated by an integrable function and tends to
`∫_{|t−x|<1} (g(t) − g(x))/(t − x) dt`. The second is `g(x)` times
`log((x + 1 − z)/(z − x + 1)) + iπ`, which tends to `iπ g(x)`. The truncated principal values have
the same limit without the term `iπ g(x)`, because `1/(t − x)` is odd about `x`.

*Needs:* HilbertTransformOnTheLine §1.1; Mathlib
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

**Checks.**
- `g(t) = 1/(1 + t²)`: the Cauchy integral is `−π/(z + i)`. At `x = 1/2`,
  `H g(x) = x/(1 + x²) = 0.4` and `iπ (0.8 + 0.4 i) = −1.2566371 + 2.5132741 i = −π/(1/2 + i)`.
- `g = 1_{[0,1]}` at `x = 0.3`: the limit is `log(7/3) + iπ = 0.8472979 + 3.1415927 i`.
- Negative control: at the jump `x = 0` of `1_{[0,1]}` the condition fails, and
  `|cauchyIntegral g (iy)|` is `4.8625` at `y = 10⁻²` and `9.3433` at `y = 10⁻⁴`; there is no limit.
- Negative control for the sign: with the kernel `1/(z − t)` the first limit changes sign.

### 1.2 Continuity on the closed half-plane

- **Holomorphy** (`hasDerivAt_cauchyIntegral`): if `g(t)/(1 + |t|)` is integrable, then at every
  `z ∉ ℝ` the Cauchy integral has the derivative `∫ g(t)/(t − z)² dt`.
- **Local extension** (`continuousOn_cauchyUpper`): if `g(t)/(1 + |t|)` is integrable and `g`
  satisfies a Dini condition near each point of `U ⊆ ℝ`, then `cauchyUpper g` is continuous on the
  union of the open upper half-plane and `U`. In particular the convergence to the boundary values
  is uniform on compact subsets of `U`. (Garnett, Ch. III, Theorem 1.3 and Corollary 1.4, pp.
  101–103, for the boundary function on the circle.)
- **Limit at infinity** (`tendsto_cauchyUpper_cobounded`): if `g ∈ Lᵖ`, `1 ≤ p < ∞`, satisfies one
  Dini condition on the whole line, then `cauchyUpper g z → 0` as `|z| → ∞` in the closed
  half-plane.
- **Half-plane functions** (prose): under the hypotheses of the limit at infinity a scalar
  `cauchyUpper g` is an `IsHalfPlaneFunction` with limit `0`.

*Proof route.* For the first target differentiate under the integral. For the second, `g` satisfies
a Dini condition near each point of an open set that contains `U`, so let `U` be open. Let `K ⊆ U`
be compact and let `ω` be a modulus valid near `K`. For `x ∈ K` and `0 < η`, `y` small, the
difference of `cauchyIntegral g (x + iy)` and the boundary value at `x` is at most
`4 ∫_0^η ω(s)/s ds` from `|t − x| < η` after subtraction of `g(x)`, plus `‖g(x)‖` times the
deviation of `2 arctan(η/y)` from `π`, plus a term `O_η(y)` from `|t − x| ≥ η`. So the convergence
is uniform on `K`, the boundary function is continuous there, and the two facts give joint
continuity. For the limit at infinity, `g` is uniformly continuous and in `Lᵖ`, so `g → 0` at `±∞`.
The part `|t − x| < η` is at most `2 ∫_0^η ω(s)/s ds + 2 ‖g(x)‖ arctan(η/y)`, whose second term is
small when `|x|` or `y` is large. In the part `|t − x| ≥ η` let `R` be large: the contribution of
`|t| > R` is at most `C_η ‖g 1_{|t|>R}‖_p` by Hölder's inequality, with `C_η = η⁻¹` for `p = 1`, and
that of `|t| ≤ R` tends to `0`.

*Needs:* §1.1; Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`TendstoUniformlyOn.continuousOn`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

**Checks.**
- `g(t) = 1/(1 + t²)`: `−π/(z + i)` is continuous for `Im z ≥ 0`, with limit `0`.
- `g = 1_{[0,1]}` and `U = ℝ ∖ {0, 1}`: `log((1 − z)/(−z))` extends continuously to `U` and to no
  larger subset of the line.
- The Dini condition: on `[−1/e, 1/e]`, with `u(t) = log(e²/|t|)` and the value `0` at `0`, the
  function `u⁻²` satisfies it with the modulus `log(e²/s)⁻²`, since
  `∫_0^{1/e} ds/(s log²(e²/s)) = 1/3`, and `u⁻¹` does not, since `ω(s) ≥ 1/log(e²/s)` for every
  modulus and `∫_0 ds/(s log(e²/s)) = ∞`.
- Negative control for `g ∈ Lᵖ`: let `g` be a sum of bumps of height `1` and width `1`
  at the points `2ⁿ`. Then `g(t)/(1 + |t|)` is integrable and `g` is Lipschitz, but
  `Im cauchyUpper g (2ⁿ) = π`, so there is no limit `0` at infinity; `g` is in no `Lᵖ`, `p < ∞`.
- Negative control for one Dini condition on the whole line: `g(t) = Σ_{n≥1} max(0, 1 − 4ⁿ|t − 2ⁿ|)`
  has `0 ≤ g ≤ 1` and `‖g‖₁ = Σ 4⁻ⁿ = 1/3`, so it is in every `Lᵖ`, and it satisfies a Dini
  condition near each point, but `Im cauchyUpper g (2ⁿ) = π`.
- Negative control for continuity alone: there are continuous densities whose conjugate function is
  unbounded (Garnett, Ch. III §1, p. 101), so the Dini condition cannot be replaced by continuity.

### 1.3 Derivatives and Hölder classes

- **Derivative up to the boundary** (`hasDerivWithinAt_cauchyUpper`): let `g` be differentiable, let
  `g(t)/(1 + |t|)` and `g'(t)/(1 + |t|)` be integrable, and let `g'` satisfy a Dini condition near
  each point. Then at every `z` with `Im z ≥ 0` the function `cauchyUpper g` has the derivative
  `cauchyUpper g' z` within the closed half-plane.
- **Higher derivatives** (prose): if `g` is `n` times differentiable, `g⁽ʲ⁾(t)/(1 + |t|)` is
  integrable for `0 ≤ j ≤ n`, and `g⁽ⁿ⁾` satisfies a Dini condition near each point, then
  `cauchyUpper g` has `n` continuous derivatives up to the boundary, by induction.
- **Local form** (`exists_hasDerivWithinAt_cauchyUpper_of_local`): let `g(t)/(1 + |t|)` be
  integrable, and near a real `x` let `g` be differentiable with a derivative that satisfies a Dini
  condition. Then `H g` has a derivative at `x`, and `cauchyUpper g` has at `x` the derivative
  `iπ (g'(x) + i (H g)'(x))` within the closed half-plane. For real `g` its imaginary part is
  `π g'(x)`.
- **Hölder classes** (`exists_forall_holderOnWith_cauchyUpper`): for `0 < α < 1` there is a constant
  `C` such that, if `g(t)/(1 + |t|)` is integrable and `g` is Hölder continuous of order `α` with
  constant `K`, then `cauchyUpper g` is Hölder continuous of order `α` on the closed half-plane with
  constant `C K` (King, §3.4.1, p. 98, for `H g` on the line, and §6.16, pp. 316–317, with a proof
  for the circle; Garnett, Ch. III §1, p. 102).

*Proof route.* For `Im z > 0` integrate `∫ g(t)/(t − z)² dt` by parts. There are no boundary terms,
because `g/(t − z)`, `g/(t − z)²` and `g'/(t − z)` are integrable. So the derivative is
`cauchyIntegral g'`, which extends continuously by §1.2, and Mathlib's theorem on the extension of a
derivative to the closure of a convex open set gives the claim at boundary points. For the local
form multiply `g` by a smooth function that is `1` near `x` and has its support near `x`; the Cauchy
integral of the rest is holomorphic near `x`, and on the line near `x` it is the extension of the
rest. The derivative along the line gives `(H g)'(x)`. For the Hölder bound use
`∫ (t − z)⁻² dt = 0`: with `x = Re z` and `y = Im z` the derivative is
`∫ (g(t) − g(x))/(t − z)² dt`, at most `K ∫ |t − x|^α/((t − x)² + y²) dt = C_α K y^(α−1)`. Two
points at distance `δ` are joined by going up by `δ`, across, and down, and each piece contributes
at most `C K δ^α`. Continuity gives the boundary points.

*Needs:* §1.2; Mathlib `hasFDerivWithinAt_closure_of_tendsto_fderiv`,
`MeasureTheory.integral_bilinear_hasDerivAt_right_eq_neg_left_of_integrable`.

**Checks.**
- `g(t) = 1/(1 + t²)`: the derivative `π/(z + i)²` is at `z = 0` equal to `−π`, and
  `cauchyUpper g' 0 = ∫ −2/(1 + t²)² dt = −π`.
- Homogeneity: for `λ > 0` and `g_λ(t) = g(λt)` one has `cauchyUpper g_λ z = cauchyUpper g (λz)`,
  and both sides of the Hölder bound scale by `λ^α`.
- Negative control for `α = 1`: for `g(t) = max(0, 1 − |t|)` the real part of
  `cauchyUpper g h − cauchyUpper g 0`, divided by `h`, is `−11.21` at `h = 10⁻²` and `−20.42` at
  `h = 10⁻⁴`; the density is Lipschitz and the extension is not.

### 1.4 Densities with integrable Fourier transform

- **Fourier form** (`cauchyUpper_eq_integral_fourier`): if `g` is continuous and integrable and
  `𝓕 g` is integrable, then for `Im z ≥ 0` `cauchyUpper g z = 2πi ∫_0^∞ e^{2πisz} 𝓕 g(s) ds`.
- **Consequences** (prose): for such `g` the extension is continuous on the closed half-plane and
  tends to `0` at infinity, without a Dini condition; if `s 𝓕 g(s)` is integrable the extension has
  a continuous derivative up to the boundary.

*Proof route.* For `Im z > 0` insert `(t − z)⁻¹ = 2πi ∫_0^∞ e^{2πis(z − t)} ds` and use Fubini's
theorem. At real `x`, the principal value on inverse transforms of integrable functions has the
symbol `−i sign ξ`, and `g + i H g` has the symbol `1 + sign ξ`. Continuity follows by dominated
convergence, and the limit at infinity from the Riemann–Lebesgue lemma along the line and dominated
convergence in `Im z`, after approximation of `𝓕 g` in `L¹` by smooth functions of compact support
in `(0, ∞)`.

*Needs:* HilbertTransformAndLittlewoodPaleyTheory §2.2; Mathlib
`MeasureTheory.Integrable.fourierInv_fourier_eq`, `MeasureTheory.integral_integral_swap`.

**Checks.**
- `g(t) = e^{−πt²}` at `z = 0.3`: both sides are `−1.5667817 + 2.3678599 i`; at `z = 0.3 + 0.2 i`
  both are `−0.9233942 + 1.8160721 i`.
- `g(t) = 1/(1 + t²)`, `𝓕 g(s) = π e^{−2π|s|}`: the right side is `2π² i/(2π − 2πiz) = −π/(z + i)`.
- Negative control: the same integral over the whole line is `2πi g(x)` at real `x`, the jump of
  §1.1 and not the boundary value.

## Layer 2: the argument principle on a half-plane

### 2.1 The index on the line

- **The index as a winding number** (`hasLineIndex_windingNumber`): let `ψ` be a continuous function
  without zeros on the circle `ℝ/ℤ`. Then `φ(x) = ψ(1/2 + π⁻¹ arctan x)` has as its index Tau Ceti's
  `ContinuousMap.windingNumber` of `ψ`.
- **Existence and uniqueness** (`existsUnique_hasLineIndex`): a continuous `φ : ℝ → ℂ` without
  zeros, with the same limit `L ≠ 0` at `+∞` and `−∞`, has exactly one index.
- **Rules** (prose): the index of a product is the sum of the indices, that of `1/φ` or of the
  complex conjugate is the negative, a constant has index `0`, and the index is unchanged under a
  continuous deformation of `φ` through such functions that is uniform on the line.

*Proof route.* By `ContinuousMap.exists_eq_fourier_mul_exp` a function `ψ` with the winding number
`n` is `e^{2πins} e^{G(s)}` with `G` continuous on the circle, so `2πi n s + G(s)` at
`s = 1/2 + π⁻¹ arctan x` is a continuous logarithm of `φ`, with the increment `2πi n`. Every `φ` in
the second target is of this form, with `ψ(0) = L`. Two continuous logarithms of `φ` differ by a
constant because `ℝ` is connected. The rules follow from those for the winding number.

*Needs:* Tau Ceti `ContinuousMap.windingNumber`, `ContinuousMap.exists_eq_fourier_mul_exp`.

**Checks.**
- `φ(x) = (x − i)/(x + i)` has index `1`, and its square has index `2`.
- `φ(x) = (x + i)/(x + 2i)` has index `0`.
- Negative control for the limits: `φ(x) = e^{ix}` has a continuous logarithm and no limit at
  infinity, and it has no index.

### 2.2 Zeros and the index

- **The argument principle on the half-plane** (`hasLineIndex_zeroCount`): let `f` be a half-plane
  function with limit `L ≠ 0` and without zeros on the real line. Then `f` has finitely many zeros
  in the open half-plane, and the index of `x ↦ f(x)` is their number with multiplicity (the
  classical form for a closed contour is Conway, Theorem V.3.4, p. 123, and Ablowitz–Fokas, Theorem
  4.4.1, p. 259; the use of the real line closed by a large semicircle is in Nicholson, §6.9, pp.
  97–98, and Stix, §8-11, pp. 194–196).
- **Values** (prose): for `w ≠ L` that is not a value on the real line, the index of `f − w` is the
  number of solutions of `f(z) = w` in the open half-plane.

*Proof route.* The Cayley map `ζ = (z − i)/(z + i)` carries the closed half-plane with the point at
infinity to the closed unit disc. The transported function, with the value `L` at `ζ = 1`, is
continuous on the closed disc, holomorphic inside and without zeros on the circle. Hence its zeros
lie in a disc of radius `ρ < 1`. On a circle of radius `r`, `ρ < r < 1`, the winding number of the
image is the number of zeros. As `r → 1` the image loops converge uniformly and stay away from `0`,
so their index is constant. The multiplicity does not change under the Cayley map, whose derivative
has no zeros. The boundary of the disc from `ζ = 1` counterclockwise is the line from `−∞` to `+∞`,
with `ζ = e^{2πis}` at `x = tan(π(s − 1/2))`.

*Needs:* §2.1; Tau Ceti `TauCeti.Contour.windingNumber_comp_circleMap_eq_card_zeroMultiset`,
`ContinuousMap.coe_windingNumber_eq_contour_windingNumber_unitAddCircle`,
`ContinuousMap.windingNumber_eq_of_norm_sub_lt`, `Analysis/Complex/UpperHalfPlane/Cayley`; Mathlib
`analyticOrderAt_comp_of_deriv_ne_zero`.

**Checks.**
- `f(z) = (z − i)(z − 2i)/(z + i)²`: two zeros, and the index of the boundary curve is `2`.
- `f(z) = (z − i)²/(z + i)²`: one zero of multiplicity two and index `2`.
- Negative control for `L ≠ 0`: `f(z) = (z − i)/(z + i)²` has one zero and limit `0`; its curve ends
  at the origin and has no index.
- Negative control for the behaviour at infinity: `f(z) = e^{iz} − 2 e^{−1}` is continuous on the
  closed half-plane and has the zeros `(1 − log 2) i + 2πk`, `k ∈ ℤ`, infinitely many.

### 2.3 Functions with poles

- **Zeros minus poles** (`hasLineIndex_finsum_meromorphicOrderAt`): let `f` be continuous on the
  closed half-plane and holomorphic on the open one, except at a finite set of points of the open
  half-plane where it is meromorphic. Let `f → L ≠ 0` at infinity and let `f` have no zeros on the
  real line. Then the index of `x ↦ f(x)` is the number of zeros minus the number of poles, with
  multiplicity.
- **Nyquist's criterion** (prose): let `f = 1 + G` be as in the first target, and let `G` have `P`
  poles in the open half-plane, with multiplicity. Then the equation `G(z) = −1` has `P + n`
  solutions there, where `n` is the index of the curve `G(x)` about `−1`.

*Proof route.* Multiply `f` by `Π ((z − p)/(z + i))^{m_p}` over the poles `p` of order `m_p`. The
product extends to a half-plane function with the same limit, §2.2 applies to it, and each factor
has index `1` by §2.2. The rule for products in §2.1 gives the claim.

*Needs:* §§2.1, 2.2; Mathlib `meromorphicOrderAt`.

**Checks.**
- `f(z) = (z − i)/(z − 2i)`: one zero, one pole, index `0`.
- `G(z) = 2i/(z − i)`: `1 + G = (z + i)/(z − i)` has one pole and no zero, and its index is `−1`.
- Negative control: a pole on the real line is excluded; `f(z) = (z − i)/z` has no continuous
  boundary curve at `0`.

### 2.4 Growth, and the logarithmic derivative

- **Polynomial growth** (`tendsto_im_log_sub_im_log`): let `f` be continuous on the closed
  half-plane, holomorphic on the open one, without zeros on the line, and let `f(z)/zⁿ → L ≠ 0` at
  infinity. For a continuous logarithm `l` of `f` on the line, `Im l(R) − Im l(−R) → 2π N − nπ` as
  `R → ∞`, where `N` is the number of zeros of `f` in the open half-plane.
- **Integral form** (`integral_div_eq_zeroCount`): let `f` be as in §2.2, differentiable along the
  line with derivative `f'`, and let `f'/f` be integrable. Then `∫ f'(x)/f(x) dx = 2πi N`
  (Nicholson, (6.119), p. 97; Stix, (65), p. 195).

*Proof route.* The function `f(z)/(z + i)ⁿ` is as in §2.2 with the same zeros. A continuous argument
of `x + i` decreases from `π` to `0`, which gives the term `−nπ`. For the integral form, the
derivative of a continuous logarithm is `f'/f`, and the fundamental theorem of calculus on the line
gives the increment.

*Needs:* §2.2; Mathlib `MeasureTheory.integral_of_hasDerivAt_of_tendsto`.

**Checks.**
- `f(z) = z − i`, `n = 1`: the argument increases by `π = 2π − π`; for `z + i` it changes by `−π`.
- `f(z) = z³ − i` has the zeros `e^{iπ/6}`, `e^{5iπ/6}` and `−i`: the change is `π = 4π − 3π`.
- `f(z) = (z − i)/(z + i)`: `f'/f = 2i/(1 + x²)`, with integral `2πi`.

### 2.5 Comparison of two functions

- **Rouché's theorem on the half-plane** (`zeroCount_eq_of_norm_sub_lt_add`): let `f` and `h` be
  half-plane functions with limits `L` and `M`. If `|f − h| < |f| + |h|` at every real point and
  `|L − M| < |L| + |M|`, then `f` and `h` have the same number of zeros in the open half-plane
  (Conway, Theorem V.3.8, pp. 125–126, for circles).

*Proof route.* The hypotheses exclude zeros on the line and zero limits. The quotient `f/h` on the
line and its limit avoid `(−∞, 0]`, so the principal logarithm is a continuous logarithm with equal
limits, and the index of `f/h` is `0`. Use §§2.1 and 2.2.

*Needs:* §§2.1, 2.2; Mathlib `Complex.slitPlane`.

**Checks.**
- `f(z) = (z − i)/(z + i)` and `h(z) = (z − 2i)/(z + i)`: `|f − h| = 1/√(1 + x²)` and `|f| = 1`, so
  the condition holds, and both have one zero.
- Negative control: `f(z) = (z − i)/(z + i)` and `h = 1` have different counts; at `x = 0` the
  condition reads `2 < 2`.
- Negative control at infinity: for `f(z) = (z − i)/(z + i)` and `h = −1` the strict inequality
  holds at every real `x`, since `f(x)` is never a positive number. At infinity
  `|L − M| = 2 = |L| + |M|`, and the counts are `1` and `0`.

## Layer 3: signed crossings

### 3.1 The index as a number of crossings

- **Crossings of a ray** (`HasLineIndex.two_mul_eq_sum_sign`): let `φ` have index `n` and a limit
  outside `(−∞, 0]`, and let `φ(x)` be in `(−∞, 0]` exactly for `x` in a finite set `S`. Let `l(x)`
  and `r(x)` be the signs of `Im φ` immediately to the left and to the right of `x`. Then
  `2n = Σ_{x∈S} (l(x) − r(x))`.
- **Other rays** (prose): for a ray `e^{iθ}(−∞, 0]` apply this to `e^{−iθ} φ`.

A crossing from above to below counts `1`, one from below to above counts `−1`, and a point where
the curve touches the ray and returns counts `0`.

*Proof route.* Between consecutive points of `S`, and on the two unbounded intervals, `φ` is in the
slit plane, where the principal logarithm is a continuous logarithm. Its imaginary part tends to
`π l(x)` on the left of `x ∈ S` and to `π r(x)` on the right. Glue the logarithms by adding
`iπ(l(x) − r(x))` at each `x`, and compare the two ends, where the principal logarithms have the
same limit.

*Needs:* §2.1; Mathlib `continuousAt_clog`, `Complex.arg_eq_pi_iff`.

**Checks.**
- `φ(x) = (x − i)/(x + i)`, with `Im φ(x) = −2x/(1 + x²)`: one crossing at `0` from above to below,
  `l − r = 2`, index `1`.
- `φ(x) = 1 + (−2 + i x²)/(1 + x⁴)`: `φ(0) = −1` and `Im φ ≥ 0`, so the curve touches the ray at
  `0`, `l = r = 1`, and the index is `0`.
- Negative control for the limit: if the limit is in `(−∞, 0)` the crossing at infinity is not
  counted; `φ(x) = −(x − i)/(x + i)` has index `1`, and it is not negative at any finite `x`.

### 3.2 The count at a real level

- **Levels that are not attained on the line** (`two_mul_zeroCount_sub_eq_sum_sign`): let `f` be a
  half-plane function with limit `L`, let `κ` be a real number with `L ∉ [κ, ∞)` that is not a value
  of `f` on the line, and let the real `x` with `f(x) ∈ (κ, ∞)` form a finite set `S`. With the
  signs `l`, `r` of `Im f` to the left and to the right, twice the number of solutions of `f(z) = κ`
  in the open half-plane is `Σ_{x∈S} (r(x) − l(x))`.
- **Bounds** (prose): the number of solutions is at most the number of `x ∈ S` where `Im f` changes
  from negative to positive; without such `x` there is no solution.

*Proof route.* Apply §§2.2 and 3.1 to `κ − f`, whose limit `κ − L` is not in `(−∞, 0]`.

*Needs:* §§2.2, 3.1.

**Checks.**
- `f(z) = i/(z + i)` has `f(x) = (1 + ix)/(1 + x²)`, which is real only at `x = 0`, where it is `1`,
  with `Im f` changing from negative to positive. For `0 < κ < 1` the count is `1`, and the solution
  is `z = i(1/κ − 1)`. For `κ > 1` it is `0`.
- `f(z) = −i/(z + i)`: `f(0) = −1` is not above any `κ > 0`, and `f(z) = κ` has no solution there.
- Negative control: for `f(z) = 1/(z + i)²` the value at the only real point `0` is `−1`, and for
  `κ > 0` the solutions `z = −i ± κ^{−1/2}` lie in the lower half-plane.

### 3.3 Zeros on the line

- **Removal of real zeros** (`exists_isHalfPlaneFunction_mul_prod_eq`): let `f` be a half-plane
  function with limit `L ≠ 0` whose real zeros lie in a finite set `S`, and for `x ∈ S` let
  `f(z)/(z − x)^{m(x)}` have a nonzero limit as `z → x` in the closed half-plane. Then `f` has
  finitely many zeros in the open half-plane, and there is a half-plane function `h` with limit `L`,
  without zeros on the line and with the same `zeroCount`, for which
  `h(z) Π (z − x)^{m(x)} = f(z) Π (z + i)^{m(x)}`.
- **Half-integer contributions** (prose): the sum of the increments of a continuous argument of `f`
  over the intervals of `ℝ ∖ S` is `2πN + π Σ m(x)`: a zero on the line counts one half.

*Proof route.* Define `h` by the formula off `S`, and at `x ∈ S` by the limit. For the second
statement note that `x' ↦ (x' − x)/(x' + i)` has the argument increment `π` over the two half-lines
together.

*Needs:* §2.2.

**Checks.**
- `f(z) = z(z − i)/(z + i)²`, `S = {0}`, `m = 1`: `h(z) = (z − i)/(z + i)`, with count `1`; the
  increments of the argument of `f` add up to `3π`.
- A zero with a one-sided derivative `c ≠ 0` within the closed half-plane has `m = 1`; no holomorphy
  at the point is needed.
- Negative control for the finiteness: let `B` be the Blaschke product with the zeros `i 2^{−k}`,
  `k ≥ 0`. Then `z B(z)/(z + i)` is a half-plane function with a nonzero limit at infinity and
  infinitely many zeros. Its real zero is `0`, and its quotient by `z^m` has no nonzero limit at `0`
  for any `m`.

## Layer 4: dependence on a parameter

### 4.1 Families without zeros on the line

- **Local constancy** (`eventually_zeroCount_eq`): let `f_t` be half-plane functions that converge
  to `f_{t₀}` uniformly on the closed half-plane as `t → t₀`, and let `f_{t₀}` have no real zeros
  and a nonzero limit at infinity. Then for `t` near `t₀` the function `f_t` has no real zeros and
  the same number of zeros in the open half-plane.
- **Constancy in the value** (`zeroCount_sub_eq_of_isPreconnected`): for a half-plane function `f`
  with limit `L`, the number of solutions of `f(z) = w` is the same for all `w` in a connected set
  that contains neither `L` nor a value of `f` on the line.
- **The image** (prose): if `f` is not constant, the image of the open half-plane is open, and its
  frontier is contained in `f(ℝ) ∪ {L}`.

*Proof route.* On the line and at infinity `|f_{t₀}|` has a positive lower bound `m`. Once
`|f_t − f_{t₀}| < m/2`, §2.5 applies. For the second target the count is locally constant in `w`.
For the third use the open mapping theorem, and compactness of the closed half-plane with infinity.

*Needs:* §2.5; Mathlib `IsPreconnected.constant`, `AnalyticOnNhd.is_constant_or_isOpen`.

**Checks.**
- `f(z) = i/(z + i)`: the boundary curve and the limit `0` form the circle of centre `1/2` and
  radius `1/2`. The count is `1` inside and `0` outside.
- Negative control at infinity: `f_t(z) = (tz − i)/(z + i)` converges uniformly to `f_0` as `t → 0`.
  For `t > 0` it has the zero `i/t`, and `f_0` has none; the limit of `f_0` at infinity is `0`.
- Negative control for connectedness: the values `w = 1/2` and `w = 2` have the counts `1` and `0`
  in the first example.

### 4.2 Zeros that pass through the line

- **Entrance and exit** (`eventually_zeroCount_eq_add_card`): let `f_t`, `t ∈ ℝ`, be half-plane
  functions that converge to `f_{t₀}` uniformly, with a nonzero limit of `f_{t₀}` at infinity, and
  let `W` be the finite set of the real zeros of `f_{t₀}`. At each `x ∈ W` let
  `f_t(z) = c(x)(z − x) + d(x)(t − t₀) + o(|z − x| + |t − t₀|)` for `Im z ≥ 0`, with
  `Im(d(x)/c(x)) ≠ 0`. Then for `t` near `t₀` the count for `f_t` is the count for `f_{t₀}` plus the
  number of `x ∈ W` with `(t − t₀) Im(d(x)/c(x)) < 0`.

*Proof route.* To first order the zero near `x` is `x − (d/c)(t − t₀)`, which is in the open
half-plane exactly under the stated condition. Let `D` be a small half-disc about `x`. On its
diameter `|c(z − x) + d(t − t₀)| ≥ c₁(|z − x| + |t − t₀|)` with `c₁ > 0`, because `z − x` is real
and `Im(d/c) ≠ 0`; on its arc the same holds once `t − t₀` is small against the radius. The
remainder is smaller than this bound, so by Rouché's theorem on `D` the function `f_t` has as many
zeros in `D` as the linear function. For `t = t₀` there are none in `D`. Outside the half-discs
`f_{t₀}` has a positive lower bound near the boundary, and the count does not change there, by
Rouché's theorem on discs about the interior zeros and uniform convergence elsewhere.

*Needs:* §§3.3, 4.1; ConformalMapping §§5.4, 5.5, 5.7; Tau Ceti `TauCeti.rouche_symm`.

**Checks.**
- `f_t(z) = (z − (1 + i)t)/(z + i)`, `t₀ = 0`: `d/c = −(1 + i)`, so the count is `1` for `t > 0` and
  `0` for `t ≤ 0`.
- Negative control for `Im(d/c) ≠ 0`: `f_t(z) = (z − t − it²)/(z + i)` and `(z − t + it²)/(z + i)`
  have the same first-order terms, and their counts for `t ≠ 0` are `1` and `0`.
- Two simple zeros `±1` with `d/c` of opposite signs: one enters when the other leaves, and the
  count is the same on both sides and smaller by one at `t₀`.

### 4.3 The count at every real level

- **Transverse values** (`zeroCount_sub_add_card`): let `f` be a half-plane function with limit `L`.
  If `L` is real let `J = (L, ∞)`, and otherwise let `J = ℝ`. Let `f` take values in `J` on the line
  only at the points of a finite set `W`, on which `f` has real values `P(x)`, and let `f` have at
  each `x ∈ W` a derivative `c(x)` within the closed half-plane with `Im c(x) ≠ 0`. Then for every
  `κ ∈ J` `N(κ) + #{x ∈ W : κ ≤ P(x), Im c(x) < 0} = #{x ∈ W : κ < P(x), Im c(x) > 0}`, where `N(κ)`
  is the number of solutions of `f(z) = κ` in the open half-plane.

The two inequalities differ. At a level `κ = P(x)` the solution is at the real point `x` and is not
counted; it moves into the open half-plane for smaller `κ` if `Im c(x) > 0`, and for larger `κ` if
`Im c(x) < 0`.

*Proof route.* For `κ` different from all `P(x)` this is §3.2, with `Im f` changing sign as
`Im c(x)` prescribes. At `κ₀ = P(x)` apply §4.2 to `f_κ = f − κ`, with `d = −1`: for `κ < κ₀` near
`κ₀`, `N(κ) = N(κ₀) + #{x : P(x) = κ₀, Im c(x) > 0}`, because `Im(−1/c) = Im c/|c|²`.

*Needs:* §§3.2, 4.2.

**Checks.**
- `f(z) = i/(z + i)`: `W = {0}`, `P = 1`, `c = i`. The count is `1` for `κ < 1` and `0` for `κ ≥ 1`;
  with `κ ≤ P` on the right side the count at `κ = 1` would be `1`, but `f(z) = 1` only at `z = 0`.
- Two minima and a maximum with positive values: the last example of §5.2.
- Negative control: the points of `W` with `P(x) ∈ J`, if there are any, cannot all have
  `Im c(x) < 0`, since the count at a level below one of these `P(x)` would be negative.

### 4.4 A crossing on the line gives solutions nearby

- **Local solutions** (`eventually_exists_im_pos_eq_of_crossing`): let `f` be continuous on the
  closed half-disc of radius `r` about a real `x₀`, without its arc, and holomorphic inside. Let
  `f(x₀) = κ₀` be real, with `Im f < 0` immediately to the left of `x₀` and `Im f > 0` immediately
  to the right. Then for every `κ < κ₀` near `κ₀` there is a solution of `f(z) = κ` with `Im z > 0`
  in the half-disc.
- **The other crossing** (prose): if `Im f` changes from positive to negative the solutions exist
  for `κ > κ₀` near `κ₀`; apply the target to `−f`.

No derivative at `x₀` is assumed, so the zero of `Im f` may be of any order.

*Proof route.* The zeros of `f − κ₀` in the open half-disc are isolated, so there is a radius
`ρ < r` for which `f ≠ κ₀` on the arc, and `ρ` can be so small that `x₀` is the only point of the
diameter where `f` is real. For small `ε > 0` the values of `f` on the arc have a distance from `κ₀`
larger than `ε`. The boundary loop of the half-disc then crosses the segment `[κ₀ − ε, κ₀ + ε]`
once, at `x₀`, from below to above. Read this loop `γ` on the line, with its base point on the arc,
and let `φ = (γ − (κ₀ − ε))/(γ − (κ₀ + ε))`. The index of `φ` is the difference of the indices of
`γ` about `κ₀ − ε` and `κ₀ + ε`. The value of `φ` is in `(−∞, 0]` exactly where
`γ ∈ [κ₀ − ε, κ₀ + ε)`, so only at `x₀`, and there `Im φ` changes from positive to negative, since
it has the sign of `−Im γ`. By §3.1 the index of `φ` is `1`, so the index of `γ` about `κ₀ − ε`
exceeds that about `κ₀ + ε` by one. Both indices are numbers of solutions, hence nonnegative, and
the first is at least `1`.

*Needs:* §3.1; ConformalMapping §§5.4–5.7.

**Checks.**
- Negative control: `f(z) = z` at `x₀ = 0` does not satisfy the condition, since `Im f = 0` on the
  line, and `f(z) = κ` has no solution with `Im z > 0` for real `κ`.
- `f(z) = iz`: `Im f(x) = x`, and `iz = κ` has the solution `−iκ`, in the upper half-plane for
  `κ < 0`.
- `f(z) = iz³`: `Im f(x) = x³`. For `κ < 0` the solutions of `iz³ = κ` are `|κ|^{1/3}` times
  `e^{iπ/6}`, `e^{5iπ/6}` and `−i`, two of them in the upper half-plane. For `κ > 0` the only one
  there is `i κ^{1/3}`. The numbers `2` and `1` differ by one.

### 4.5 The displacement of a simple zero

- **Newton's first step** (`exists_unique_zero_norm_sub_newton_le`; `Suggested.lean` has the proof,
  to be moved as it stands): let `A` be a continuous linear equivalence of a Banach space `E` with a
  normed space `F`, and on a closed ball of centre `x` and radius `r` let `A⁻¹ ∘ f` differ from the
  identity by a map with Lipschitz constant `q < 1`. If `‖A⁻¹ f(x)‖ ≤ (1 − q) r`, then `f` has
  exactly one zero `z` in the ball, and `‖z − (x − A⁻¹ f(x))‖ ≤ q/(1 − q) ‖A⁻¹ f(x)‖`.
- **Displacement across the line** (`exists_unique_zero_abs_im_add_le`): let `f` be differentiable
  on the closed disc of radius `r` about a real `x`, with `|f' − a| ≤ q |a|` there, `a ≠ 0`,
  `q < 1`. Let `f(x) = iη` with `η` real and `|η| ≤ (1 − q)|a| r`. Then `f` has exactly one zero `z`
  in the disc, and both `Im z + η Re a/|a|²` and `Re z − x + η Im a/|a|²` are at most
  `q/(1 − q) · |η|/|a|` in absolute value.
- **The side** (prose): if `q/(1 − q) < |Re a|/|a|` and `η ≠ 0`, then `Im z` has the sign of
  `−η Re a`. For `a` nearly real this is the formula `Im z ≈ −Im f(x)/Re f'(x)` of the theory of
  weak damping (Nicholson, (6.42)–(6.43), p. 81).

The bounds are relative to `η`, however small it is. The point `x` must be an exact zero of `Re f`
on the line. An approximate one, with `f(x') = ρ + iη`, gives an error of order `q|ρ|`, which says
nothing about `Im z` when `q|ρ|` is larger than `|η|`.

*Proof route.* The map `z ↦ z − A⁻¹ f(z)` is a contraction of the ball with constant `q`, so it has
one fixed point. Its first iterate from `x` is `x − A⁻¹ f(x)`, and Mathlib's a priori estimate for
the iterates, taken at the first one, is the bound with the factor `q/(1 − q)`. For the second
target the mean value inequality on the disc gives the hypothesis, with `A` the multiplication by
`a`, and `−iη/a` has the real part `−η Im a/|a|²` and the imaginary part `−η Re a/|a|²`.

*Needs:* Mathlib `ContractingWith.apriori_dist_iterate_fixedPoint_le`,
`Convex.norm_image_sub_le_of_norm_hasDerivWithin_le`.

**Checks.**
- `f(z) = z + z² − i/100` at `x = 0`: `a = 1`, `η = −1/100`. With `r = 0.0103` and `q = 0.0206` the
  condition holds. The zero is `0.00010 + 0.01000 i`, and its distance `1.0·10⁻⁴` from `i/100` is
  below the bound `2.1·10⁻⁴`.
- `f(z) = a(z − x) + iη`: `q = 0`, and the zero is `x − iη/a` exactly.
- Negative control for the exact zero of the real part: for `f(z) = z + z² − i 10⁻⁹` and the
  reference point `x' = 10⁻³` the first Newton step has the imaginary part `0.998·10⁻⁹`, but the
  bound of the first target is about `2·10⁻⁶`, larger than `Im z`.
- Negative control for `q < 1`: `f(z) = z² + 1/100` at `x = 0` has `f'(0) = 0` and two zeros.

### 4.6 Families with a small transverse term

- **Asymptotic displacement** (`isEquivalent_zero_sub`): let `f_t` be differentiable on the discs of
  radius `r_t` about the real points `x_t`, with `|f_t' − a_t| ≤ q_t |a_t|` there, `a_t ≠ 0` and
  `q_t → 0`. Let `f_t(x_t) = iη_t` with `η_t` real and `η_t = o(|a_t| r_t)`. Then eventually `f_t`
  has exactly one zero `z_t` in the disc, and `z_t − x_t ∼ −iη_t/a_t`.
- **The imaginary part** (prose): if also `Im a_t = o(|a_t|)`, then `Im z_t ∼ −η_t/Re a_t`.
- **Bounds for `q_t`** (prose): if `|f_t| ≤ M_t` on the disc of radius `2R_t` about `x_t` and
  `r_t ≤ R_t`, then Cauchy's estimate gives `q_t ≤ 2 M_t r_t/(R_t² |a_t|)` with `a_t = f_t'(x_t)`.
  The discs may shrink, as long as `η_t` is small against `|a_t| r_t`.

The real points `x_t` can have an expansion in powers of `t` while `η_t` is smaller than every
power. The two parts of `z_t` are then found separately: the first from the real equation
`Re f_t(x_t) = 0`, the second from the values of `Im f_t` on the line.

*Proof route.* Apply §4.5 for each `t`: the error is at most `q_t/(1 − q_t) · |η_t/a_t|`. For the
Cauchy estimate, `|f_t''| ≤ 2 M_t/R_t²` on the disc of radius `R_t`.

*Needs:* §4.5; Mathlib
`Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`.

**Checks.**
- `f_t(z) = z − t + z² − i e^{−1/t}`, `t → 0⁺`: `x_t = (√(1 + 4t) − 1)/2 = t − t² + O(t³)`, and
  `Im z_t ∼ e^{−1/t}`. The term `−t²` is larger than `Im z_t` for small `t`.
- `η_t = 0` for all `t`: the zero is `x_t` itself.
- Negative control for `η_t = o(|a_t| r_t)`: for `f_t(z) = z − i` and `r_t = 1/2` there is no zero
  in the disc about `x_t = 0`.

## Layer 5: positive values of the Cauchy integral of a derivative

Let `F : ℝ → ℝ` be differentiable, with an integrable derivative that satisfies a Dini condition on
the line (`HasDiniDeriv`). Write `Z(z)` for `cauchyDeriv F`, the Cauchy integral of `F'` extended to
the closed half-plane, and `P(w) = ∫ (F(v) − F(w))/(v − w)² dv` for `invSqDifferenceIntegral F w`.
The integral `P(w)` is used only where `F'(w) = 0`, and there it converges absolutely; elsewhere it
diverges, and no finite part is meant. The question is for which `κ > 0` the equation `Z(z) = κ` has
solutions with `Im z > 0`.

### 5.1 Real values on the line

- **Values** (`cauchyDeriv_ofReal_eq_iff`): for real `w` and `κ`, `Z(w) = κ` exactly when
  `F'(w) = 0` and `P(w) = κ` (Nicholson, (6.125)–(6.131), pp. 100–103).
- **Boundary function** (prose): `Z` is a half-plane function with limit `0`, `Im Z(w) = π F'(w)`,
  and `P(w)` converges absolutely where `F'(w) = 0`.
- **Sign** (prose): `P(w) ≤ 0` at a global maximum of `F`, and `P(w) ≥ 0` at a global minimum.

*Proof route.* §§1.1 and 1.2 for `g = F'`, which is in `L¹`. If `F'(w) = 0` then
`|F(v) − F(w)| ≤ |v − w| ω(|v − w|)`, so the integrand of `P(w)` is integrable near `w`, and it is
integrable at infinity since `F` is bounded. Integrate `F'(v)/(v − w)` by parts on `|v − w| > ε`;
the boundary terms are at most `2ω(ε)` and tend to `0`.

*Needs:* §§1.1, 1.2; Mathlib `intervalIntegral.integral_mul_deriv_eq_deriv_mul`.

**Checks.**
- `F(v) = π⁻¹ γ/((v − a)² + γ²)`: `Z(z) = 1/(z − a + iγ)²`, and `Z(a) = −1/γ² = P(a)`.
- `F(v) = (2π)⁻¹ [γ/((v − a)² + γ²) + γ/((v + a)² + γ²)]`: `P(0) = (a² − γ²)/(a² + γ²)²`, which is
  `3/25` for `a = 2`, `γ = 1`.
- `F(v) = v⁴ e^{−v²}`: `P(0) = ∫ v² e^{−v²} dv = √π/2 = 0.8862269`.
- Negative control: where `F'(w) ≠ 0` the integral `P(w)` does not converge absolutely, and `Z(w)`
  is not real.

### 5.2 The number of solutions

- **Regular levels** (`zeroCount_cauchyDeriv_sub_add_ncard`): let `F'` have finitely many zeros and
  let `κ > 0` be different from `P(w)` at each of them. The number of solutions of `Z(z) = κ` in the
  open half-plane, with multiplicity, is the number of local minima `w` of `F` with `P(w) > κ` minus
  the number of local maxima `w` with `P(w) > κ` (the method is Nicholson, §6.9, pp. 97–105, and
  Stix, §8-11, pp. 193–196).
- **All levels** (`zeroCount_cauchyDeriv_sub_add_ncard_of_ne`): let `F'` have finitely many zeros
  and let `κ > 0`. At each `w` with `F'(w) = 0` and `P(w) = κ` let `F''` exist near `w`, satisfy a
  Dini condition there, and let `F''(w) ≠ 0`. Then the number of solutions is the number of local
  minima with `P(w) > κ` minus the number of local maxima with `P(w) ≥ κ`.

The sets of minima and maxima are finite because the zeros of `F'` are. The first target allows
critical points of any order. A zero of `F'` without a change of sign is neither a minimum nor a
maximum and does not contribute.

*Proof route.* For the first, §3.2: since `F'` has finitely many zeros, `w` is a local minimum
exactly when `F'` changes from negative to positive there. For the second, `Z` has a derivative at
`w` within the closed half-plane by the local form in §1.3, with imaginary part `π F''(w)`; use §4.2
at the level `κ` and the first target at nearby levels.

*Needs:* §§1.3, 3.2, 4.2, 5.1.

**Checks.**
- The second function of §5.1 with `a = 2`, `γ = 1`: a minimum at `0` with `P = 0.12` and maxima at
  `±1.986019` with `P = −0.473607`. The index of the boundary curve of `Z − κ` is `1` for
  `κ = 0.119` and `0` for `κ = 0.121`. For `κ = 0.1` the solution is `z = 0.1166695 i`.
- At `κ = 0.12` the solution is `z = 0`, and the count is `0`.
- A maximum that contributes: add `0.005 π⁻¹ · 0.3/(v² + 0.09)` to that function. There are minima
  at `±0.199479` with `P = 0.103701` and a maximum at `0` with `P = 0.064444`. The count is `1` for
  `κ = 0.06`, `2` for `κ = 0.07` and `0` for `κ = 0.12`.
- Negative control: the number of minima alone would give `2` at `κ = 0.06`.

### 5.3 The criterion

- **Penrose's criterion** (`exists_cauchyDeriv_eq_iff`): let `F'` have finitely many zeros. Then
  `Z(z) = κ` has a solution with `Im z > 0` for some `κ > 0` if and only if `P(w) > 0` at some local
  minimum `w` of `F` (Nicholson, (6.132), pp. 103–104, for a function with two maxima;
  Mouhot–Villani, (2.11), p. 17, for a condition for stability at all critical points, with a remark
  on its sharpness for nondegenerate ones).
- **The range of levels** (`isLUB_setOf_cauchyDeriv_eq`): let `F'` have finitely many zeros. If the
  largest value `M` of `P` at the local minima is positive, then `M` is the least upper bound of the
  levels `κ > 0` with a solution, and it is not such a level.
- **A single positive value** (prose): let `F'` have finitely many zeros. If `P` is positive at
  exactly one critical point of `F`, and this point is a local minimum, then the levels with a
  solution are exactly the numbers in `(0, M)`.

*Proof route.* If `Z(z₀) = κ` with `Im z₀ > 0`, the open mapping theorem gives a solution at nearby
levels different from all `P(w)`, and §5.2 gives a minimum with `P(w) > κ`. Conversely let `M₁` be
the largest value of `P` at the critical points where `F'` changes sign. For `κ > M₁` the count is
`0`. If `P(w) = M₁` at a maximum `w`, §4.4 would give solutions for `κ > M₁`; so `M₁` is attained
only at minima, `M₁ = M` whenever `M > 0`, and §4.4 at such a minimum gives solutions for all
`κ < M` near `M`. A solution at the level `M` would give solutions above `M`.

*Needs:* §§4.4, 5.1, 5.2; Mathlib `AnalyticOnNhd.is_constant_or_isOpen`.

**Checks.**
- The second function of §5.1: `P(0) > 0` exactly for `a > γ`. For `γ/√3 < a ≤ γ` it has a minimum
  at `0` and no solution exists, so two maxima do not suffice; with `a = 0.8`, `γ = 1` one has
  `P(0) = −0.1338489`.
- `F(v) = v⁴ e^{−v²}`: the minimum at `0` is degenerate, `P(0) = 0.8862269`, and the index of the
  boundary curve of `Z − κ` is `1` for `κ = 0.88` and `0` for `κ = 0.89`.
- A minimum with `F(w) = 0 ≤ F` and `F ≠ 0` has `P(w) > 0` (Nicholson, Exercise, p. 104).
- Negative control for finitely many zeros of `F'`: `F(v) = max(0, 1 − v²)²` has an integrable
  Lipschitz derivative. Every `w` with `|w| > 1` is a local minimum and a local maximum, since `F`
  is constant near it, with `P(w) > 0`; for example `P(2) = 0.29997`. As `w → 1` from the right
  `P(w) → P(1) = ∫_{−1}^1 (1 + v)² dv = 8/3`, which is the largest value at the local minima. By
  §5.4 there is no solution at any `κ > 0`. So without finiteness the criterion and the range of
  levels both fail, and in §5.2 infinitely many minima and maxima have `P(w) > κ` for every
  `κ < 8/3`.
- Negative control for the sign of `κ`: the equation `Z(z) = −κ`, `κ > 0`, is the case of `−F`,
  whose minima are the maxima of `F`, and one maximum gives solutions: for `F = π⁻¹/(1 + v²)`,
  `(z + i)⁻² = −κ` has the solution `i(κ^{−1/2} − 1)` for `κ < 1`.

### 5.4 Unimodal functions and marginals of radial functions

- **No solutions** (`cauchyIntegral_ne_of_mul_sub_nonpos`): if `g : ℝ → ℝ` is integrable and
  `g(v)(v − w₀) ≤ 0` for almost every `v`, then `∫ g(v)/(v − z) dv` is not a positive number for any
  `z` with `Im z > 0`. For `g = F'` this is the case of a function `F` that increases up to `w₀` and
  then decreases. No condition of Dini type and no finiteness is needed (Stix, §8-11, p. 193;
  Nicholson, p. 101, where the result is called Gardner's theorem).
- **Marginals of radial functions** (`antitoneOn_lintegral_marginal`): for a measurable
  `G : ℝ → [0, ∞]` and `n ≥ 2`, `v ↦ ∫_{ℝⁿ} G(v² + |w|²) dw` is nonincreasing on `[0, ∞)`
  (Mouhot–Villani, Remark 2.2, p. 16, with `d = n + 1 ≥ 3` and by differentiation).

So if `F` is a marginal on a line of a nonnegative radial function on `ℝᵈ`, `d ≥ 3`, and `F` is
differentiable with integrable derivative, then `Z(z) = κ` has no solution with `κ > 0` and
`Im z > 0`, whether or not the radial function is decreasing.

*Proof route.* Let `z = x + iy` and let the integral have the real value `κ`. Then
`∫ g(v)/|v − z|² dv = 0`, so `κ = ∫ g(v)(v − x)/|v − z|² dv = ∫ g(v)(v − w₀)/|v − z|² dv ≤ 0`. For
the marginal, polar coordinates in `ℝⁿ` and `s = v² + r²` give
`c_n ∫_{v²}^∞ G(s)(s − v²)^{(n−2)/2} ds` with `c_n > 0`, and for `n ≥ 2` both the domain and the
integrand decrease as `v` increases.

*Needs:* Mathlib `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`.

**Checks.**
- `F(v) = π⁻¹/(1 + v²)`: `Z(z) = (z + i)⁻²`, whose positive values are taken at `z = −i ± κ^{−1/2}`.
- `G = 1_{[1,4]}`, a spherical shell: for `n = 2` the marginal is `3π` for `v ≤ 1` and `π(4 − v²)`
  for `1 ≤ v ≤ 2`.
- Negative control for `n = 1`: with the same `G` the marginal is `2` at `v = 0`, `2.1409` at
  `v = 1/2` and `3.4641` at `v = 1`, which is not decreasing.

### 5.5 The zeros of `d² + 1 + i√π z w(z)` near the line

Let `F(v) = (2π)^{−1/2} e^{−v²/2}` and let `w` be the function `faddeeva`. For `Im u > 0` the
equation `Z(u) = −(1 + i√π z w(z))` holds with `z = u/√2`, and its right side is entire. By §5.4 the
equation `Z(u) = d²` has no solution with `Im u > 0`. The continued equation has solutions below the
line. If `z` is one of them, so is `−z̄`, since `w(−z̄)` is the complex conjugate of `w(z)`. The
target describes a solution with `Re z > 0` that approaches the line as `d → 0`.

- **The root** (`exists_gaussian_root`): there are `d₀, C > 0` such that for `0 < d < d₀` the
  equation `d² + 1 + i√π z w(z) = 0` has exactly one solution `z` with `|√2 d z − 1| ≤ 1/20`. It is
  simple, and `ζ = √2 d z` satisfies `|(Re ζ)² − (1 + 3d²)| ≤ C d⁴` and
  `Im ζ = −√(π/8) d⁻³ e^{−1/(2d²) − 3/2} (1 + θ)` with `|θ| ≤ C d²` (Nicholson, (6.49), p. 81, and
  (6.53), p. 83, without error bounds).
- **Other functions** (prose): if `F` extends to a holomorphic function near a real `x` with
  `Re Z(x) = κ`, then `Z` extends across the line near `x`, and §4.5 applies to `Z − κ` with
  `η = π F'(x)`. The root near `x` is below the line, for small `F'(x) ≠ 0` and `(Re Z)'(x) < 0`,
  when `F'(x) < 0`, and above it when `F'(x) > 0` (Nicholson, (6.51), p. 82, and the discussion on
  p. 83).

In plasma physics `d` is the wavenumber times the Debye length and `ζ` is the frequency divided by
the plasma frequency, and the second formula is the rate of Landau damping.

*Proof route.* Write `f(z) = d² + 1 + i√π z w(z)`. On the line `Im f(x) = √π x e^{−x²}` exactly,
because `Re w(x) = e^{−x²}`. The expansion of `erfc` in a sector gives
`1 + i√π z w(z) = −1/(2z²) − 3/(4z⁴) + O(z⁻⁶)` for `|ph z| ≤ π/4 − δ`, with the corresponding
expansion of the derivative by Cauchy's estimate. The real part has a zero `x_d` on the line near
`1/(√2 d)`, with `2d² x_d² = 1 + 3d² + O(d⁴)`. Apply §4.5 at `x_d` with the radius `1/x_d`, where
`a = f'(x_d) = x_d⁻³ (1 + O(d²))` and `q = O(d²)`: there `|f''| = O(x_d⁻⁴)`. Then
`Im z = −√π x_d⁴ e^{−x_d²}(1 + O(d²))`, and `x_d² = 1/(2d²) + 3/2 + O(d²)`. The change of `Re z` is
exponentially small. Uniqueness and simplicity in the larger disc follow from Rouché's theorem for
`f` and `d² − 1/(2z²)`, in the form for one simple zero.

For other functions move the path of integration, near `x`, into the lower half-plane. For
`Im z > 0` the integral is unchanged, and the new integral is holomorphic near `x`.

*Needs:* §§4.5, 5.1, 5.4; SpecialFunctionsEiLiErfIncompleteGamma §§12.1, 13.1; Tau Ceti
`TauCeti.faddeeva`, `TauCeti.faddeeva_neg_conj`,
`TauCeti.rouche_symm_existsUnique_eq_zero_and_deriv_ne_zero_iff`.

**Checks.**
- `d = 0.1`: `Im ζ = −2.6120778·10⁻²⁰`, which is `0.96855` times the leading term, and
  `((Re ζ)² − 1 − 3d²)/d⁴ = 6.26`. For `d = 0.07` the two numbers are `0.98496` and `6.12`. The
  ratio behaves as `1 − 3d²`.
- The formula of §4.5, `−Im f(x_d)/Re f'(x_d)`, has at `d = 0.2` the relative error `2.6·10⁻⁶`.
- Negative control for the factor `e^{−3/2}`: without it the ratio at `d = 0.07` is `0.2198`. The
  term `3d²` in the square of the real part contributes to the leading order of the imaginary part.
- Negative control for an expansion in powers: at `d = 0.1` the real part of `ζ` found from
  `1 + 3d²` has an error of about `3·10⁻⁴`, more than `10¹⁵` times `|Im ζ|`.

## Downstream consumers

- Linear stability of spatially uniform collisionless plasmas and of self-gravitating systems: a
  wave with the wavenumber `k > 0` and the phase velocity `z` satisfies `Z(z) = k²`, and it grows if
  `Im z > 0`. §§5.2–5.4 decide which wavenumbers have growing waves; with a period `ℓ` only
  `k = 2πm/ℓ` occurs.
- Linear Landau damping: the hypothesis that `1 − k⁻² Z` has no zeros in the closed half-plane is
  decided by §§2.2 and 5.1, and §5.5 has the damping rate for long waves.
- The plasma dispersion function: §§1.1 and 1.3 for the Gaussian density give its values on the real
  axis and its derivatives.
- Feedback systems with transfer functions that are not rational, such as those with delays: §2.3.
- Riemann–Hilbert problems and singular integral equations on the line: Layer 1 gives solutions that
  are continuous up to the line, and §2.1 the index of a coefficient.

## Scope and ownership

**Owned here.** The extension of the Cauchy integral on the line to the closed half-plane, with its
continuity, limit at infinity, derivatives and Hölder bound (Layer 1); the index on the line and the
argument principle for half-plane functions (Layer 2); the crossing formulas (Layer 3); the
dependence on parameters and the displacement of a simple zero across the line (Layer 4); the count
of solutions, the criterion of Penrose and the root of §5.5 (Layer 5).

**Not owned here.**

- The principal value on the line, its existence at Hölder points and almost everywhere, the
  conjugate Poisson integral and the almost everywhere boundary values of Cauchy integrals of `Lᵖ`
  functions are HilbertTransformOnTheLine §§1.1–2.1. For integrable functions, at a point of Hölder
  continuity, the existence of `H g(x)` is proved there, in its §1.1. Here §1.1 has the limit of the
  Cauchy integral at one given point, and with it the existence of `H g(x)`, when `g(t)/(1 + |t|)`
  is integrable and `(g(t) − g(x))/(t − x)` is integrable near `x`.
- The principal value on the circle is ConjugateFunctionAndFiniteHilbertTransform §§1.1–1.2, and the
  finite Hilbert transform is §§3.1–4.2 of that roadmap.
- The limits of `1/(x ± iε)` as tempered distributions are
  [TemperedDistributionsHomogeneousAndPrincipalValue][TD] §3.3. The one-sided limit for a density on
  `(0, ∞)` that is `C¹` near the point is an auxiliary result of SpecialFunctionsAiry §7.6.
- The jump of the Cauchy transform of a distribution is Tau Ceti's
  (`Analysis/Hyperfunction/Plemelj`), and Hyperfunctions develops that theory.
- Hardy spaces of the half-plane and nontangential limits almost everywhere of bounded holomorphic
  functions are DiracScatteringAndNonlinearFourierTransform §§2.3–2.6.
- The Hölder theorem on the disc is Tau Ceti's, for holomorphic functions with Hölder boundary
  values (`Analysis/Complex/BoundaryHolder`) and for Cauchy integrals of Hölder densities on the
  circle, with the derivative along the circle (`Analysis/Complex/UnitDisc/CauchyIntegralHolder`).
  §1.3 is the case of the line, for densities that need not be bounded, with the principal value in
  the boundary function. A global Hölder condition on the line is not carried to one on the circle
  by the Cayley map.
- The winding number of a loop without zeros on `AddCircle`, with its rules, and the argument
  principle and Rouché's theorem on discs are Tau Ceti's. The index of a loop on an interval, its
  comparison with the integral winding number and the argument principle on Jordan domains are
  ConformalMapping §§5.4–5.9, and the argument principle for cycles is §0.1 there and in
  ContourIntegration.
- The Cauchy index of a rational function and Sturm chains are RealAlgebraicGeometry's.
- The functions `erfc` and `w(z)` are Tau Ceti's, and the expansion of `erfc` and Dawson's integral
  are SpecialFunctionsEiLiErfIncompleteGamma's.
- Cauchy integrals of `L²` densities, the Poisson integral with its boundary values at points of
  continuity, nontangential limits and the Cayley maps are Tau Ceti's
  (`Analysis/Complex/UpperHalfPlane`).
- The contraction principle with its estimates for the iterates is Mathlib's. Convergence of
  Newton's method and the Newton–Kantorovich theorem are
  [NewtonAndQuasiNewtonMethods](../NewtonAndQuasiNewtonMethods/README.md) §§1.4, 2.1, 2.2, and
  verified enclosures of zeros are IntervalArithmeticAndVerifiedEnclosures §§6.1–7.1. Tau Ceti's
  `Analysis/Calculus/ApproximatesLinearOn/Basic` gives existence and uniqueness of a zero near an
  approximate one. §4.5 here has the relative error of the first Newton step, and its content is the
  displacement across the line.
- The expansion of the roots of real equations in powers of a parameter is AsymptoticExpansions
  §§2.1–2.3.
- Nonlinear stability and damping are not treated.

## Exact supplier contracts

### From Mathlib

- Dominated convergence, differentiation under the integral, Fubini's theorem, integration by parts
  on the line and `MeasureTheory.integral_of_hasDerivAt_of_tendsto`.
- `hasFDerivWithinAt_closure_of_tendsto_fderiv` for §1.3.
- `analyticOrderNatAt` and `meromorphicOrderAt`, their invariance under a change of variable with
  nonzero derivative, the identity theorem and `AnalyticOnNhd.is_constant_or_isOpen`.
- `ContractingWith.apriori_dist_iterate_fixedPoint_le` for §4.5.

### From Tau Ceti

- `Analysis/Fourier/Winding`: `ContinuousMap.windingNumber` of a loop without zeros, its rules, its
  factorization through the exponential, its stability and its comparison with the integral winding
  number (§§2.1, 2.2).
- `Analysis/Complex/Conformal/ArgumentPrinciple`:
  `TauCeti.Contour.windingNumber_comp_circleMap_eq_card_zeroMultiset`, by which the winding number
  of the image of a circle is the number of zeros inside, with multiplicity (§2.2).
- `Analysis/Complex/Conformal/Rouche`: `TauCeti.rouche_symm` on discs (§4.2) and its form for one
  simple zero (§5.5).
- `Analysis/SpecialFunctions/Erf/Complex`: `erfc` and `TauCeti.faddeeva`, which are entire, and
  `w(−z̄) = conj w(z)` (§5.5).
- `Analysis/Complex/UpperHalfPlane/Cayley`: the maps between the half-plane and the disc (§2.2).

Three results of Tau Ceti are close to parts of Layer 1 and are not used: the boundary values of the
Poisson integral at points of continuity (`Analysis/Complex/UpperHalfPlane/Poisson/Boundary/Value`),
which are the imaginary part of §1.2 for bounded real densities; the holomorphy of the Cauchy
integral of an `L²` density (`Analysis/Complex/UpperHalfPlane/Hardy/Cauchy`); and the Hölder theorem
for Cauchy integrals on the circle (`Analysis/Complex/UnitDisc/CauchyIntegralHolder`), whose proof
is a model for §1.3.

### From [HilbertTransformOnTheLine](../HilbertTransformOnTheLine/README.md)

- §1.1: the definitions `hilbertTruncated`, `HasHilbertTransformAt` and `hilbertTransform`, copied
  in `Suggested.lean`.

### From HilbertTransformAndLittlewoodPaleyTheory

- §2.2: on inverse Fourier transforms of integrable functions the principal value has the symbol
  `−i sign ξ`.

### From SpecialFunctionsEiLiErfIncompleteGamma

- §12.1: the Cauchy integral of the Gaussian for `Im z > 0`.
- §13.1: the expansion of `erfc` for `|ph z| ≤ 3π/4 − δ`.

### From ConformalMapping

- §§5.4–5.6: the index of a loop on an interval, its homotopy invariance, the proximity criterion
  and the orientation of the boundary, used for the boundaries of half-discs in §§4.2 and 4.4.
- §5.7: the argument principle for a function continuous on a closed Jordan domain, used for
  the same half-discs.

## Beyond this roadmap

- The converse of §1.2: necessary conditions on the density for a continuous extension.
- Densities on curves, and the behaviour of Cauchy integrals at the end points of an arc.
- Wiener–Hopf factorization and the solution of Riemann–Hilbert problems on the line.
- Multiplicity higher than one at the moment when a zero passes through the line.
- Infinitely many critical points in Penrose's criterion, which includes functions of compact
  support.
- Series of Cauchy integrals, which occur for waves in a magnetic field.

## Prior formalization

- [lean-plasma](https://github.com/bjbraams/lean-plasma) (B. Braams, Apache 2.0), at commit
  `800389f`, proves without `sorry`, for densities with integrable Fourier transform, the
  representation of §1.4, the continuity, the limit at infinity and the derivative up to the
  boundary (`Alpha/Mathematics/ForMathlib/CauchyIntegralFourier`); the formula of §4.3 under strict
  differentiability at the boundary points, by continuation in the level and without the index
  (`HalfPlaneRootCount` in the same directory); and the second target of §5.2 and the first of §5.3
  for profiles with four integrable derivatives and simple zeros of `F'`
  (`Alpha/Plasma/Waves/PenroseCriterion`, `Alpha/Plasma/Waves/PenroseRootCount`). It also proves the
  scalar case of the first target of §4.5 and the first target of §5.5, by the route given there
  (`Alpha/Mathematics/ForMathlib/QuantitativeZero`,
  `Alpha/Mathematics/SpecialFunctions/PlasmaDispersionRoot`).
- **Tau Ceti** proves the argument principle on circles and for null-homologous curves, the theory
  of the winding number of a loop without zeros, and the distributional jump of the Cauchy
  transform.

## References

- M. J. Ablowitz and A. S. Fokas, *Complex Variables: Introduction and Applications*, 2nd ed.,
  Cambridge University Press, 2003.
- J. B. Conway, *Functions of One Complex Variable I*, 2nd ed., Springer, 1978.
- J. B. Garnett, *Bounded Analytic Functions*, revised 1st ed., Springer, 2007.
- F. W. King, *Hilbert Transforms*, Volume 1, Cambridge University Press, 2009.
- C. Mouhot and C. Villani, *On Landau damping*, arXiv:0904.2760v5; Acta Math. 207 (2011), 29–201.
- D. R. Nicholson, *Introduction to Plasma Theory*, Wiley, 1983.
- T. H. Stix, *Waves in Plasmas*, American Institute of Physics, 1992.

[CF]: ../ConjugateFunctionAndFiniteHilbertTransform/README.md
[TD]: ../TemperedDistributionsHomogeneousAndPrincipalValue/README.md
