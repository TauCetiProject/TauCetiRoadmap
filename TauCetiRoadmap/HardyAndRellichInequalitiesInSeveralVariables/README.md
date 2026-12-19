# Roadmap: Hardy and Rellich inequalities in several variables

**Summary.** This roadmap proves the classical inequalities that bound an integral of `|u|^p`
against a singular weight by an integral of the gradient or the Laplacian of `u`, in a
finite-dimensional real inner product space `E` of dimension `n` with Lebesgue measure. Every
function is continuously differentiable (twice for the Rellich inequality); no Sobolev space is
used.

- Hardy's inequality with power weights. For `p ≥ 1` and a real `s`,
  `∫ |u|^p |x|^(s − p) ≤ (p/|n + s − p|)^p ∫ |∇u|^p |x|^s`, both for compactly supported `u` when
  `p < n + s` and for `u` vanishing near the origin when `p > n + s`; `u` may take values in any
  real normed space. For `p > 1`, `n ≥ 1` and nonzero compactly supported `u` the inequality is
  strict, and for `n ≥ 1` the constant cannot be lowered. When `p = n + s` (for instance
  `p = n = 2`) no constant works.
- The ground state substitution. For real `u` supported in a compact subset of `E ∖ {0}`,
  `∫ |∇u|² − ((n − 2)/2)² ∫ u²/|x|² = ∫ |x|^(2 − n) |∇(|x|^((n − 2)/2) u)|²`; together with the
  one-variable Hardy inequality it gives the remainder
  `(1/4) ∫ u²/(|x|² log²(R/|x|))` for `u` supported in the ball of radius `R`.
- Rellich's inequality. For `n ≥ 5` and real compactly supported `u`,
  `(n(n − 4)/4)² ∫ u²/|x|⁴ ≤ ∫ (Δu)²`, with best constant.
- The distance to the boundary. For an open convex set `Ω`, `p > 1` and real `u` whose support
  closure lies in `Ω`, `∫_Ω |u|^p/d^p ≤ (p/(p − 1))^p ∫_Ω |∇u|^p`, where `d` is the distance to
  the complement of `Ω`.

The roadmap is a capstone on
[HardyHilbertAndCarlemanInequalities](../HardyHilbertAndCarlemanInequalities/README.md): the
weighted Hardy inequalities on the half-line of its §2.2 (prefix and tail forms, non-strict and
strict) give Layer 1 ray by ray in polar coordinates, and its inequality for functions and their
derivatives (§2.3) gives the logarithmic remainder of Layer 2 and the one-dimensional step of
Layer 4. It takes up the first item of that roadmap's list of work beyond it.

Layer 1 proves Hardy's inequality and its sharpness by polar coordinates. Layer 2 is the case
`p = 2`: the ground state identity and the logarithmic remainder. Layer 3 derives Rellich's
inequality from Layer 1 by an integration by parts. Layer 4 averages the one-dimensional
inequality over all directions.

[Suggested.lean](Suggested.lean) states every target with `sorry`, against the pinned Mathlib.
Suggested home: `TauCeti/Analysis/Inequalities/Hardy/`.

## Conventions

- **Space and measure.** `E` is a finite-dimensional real inner product space with its Borel
  σ-algebra and the measure `volume` of an inner product space; `n = finrank ℝ E`, cast to `ℝ`
  in exponents and constants. `S` is the unit sphere with the measure `σ = volume.toSphere`, so
  that `∫ G = ∫_S ∫_0^∞ G(rω) r^(n − 1) dr dσ(ω)` for measurable `G ≥ 0` (polar coordinates).
- **Gradient.** `|∇u(x)|` is the operator norm of `fderiv ℝ u x`. For real-valued `u` it is the
  Euclidean length of the gradient. Layer 1 allows `u` with values in a real normed space `F`;
  Layers 2–4 use real-valued `u`, because their identities and averaging arguments need the
  gradient as a vector (for `F`-valued `u` the operator norm is not a sum of squares of partial
  derivatives). The Laplacian is Mathlib's `Laplacian.laplacian`.
- **Integrals.** Inequalities between nonnegative quantities are stated with lower Lebesgue
  integrals in `ℝ≥0∞`, so no integrability hypothesis is needed; `|x|^s` is
  `ENNReal.ofReal (‖x‖ ^ s)` with real `rpow`. The origin is a null set when `n ≥ 1`, so the
  junk value of `‖x‖ ^ s` at `x = 0` does not matter there; for `n = 0` the statements hold for
  the reason given in their Checks. Layer 2 states identities between Bochner integrals of
  continuous compactly supported functions.
- **Supports.** "Supported in a compact subset of `E ∖ {0}`" is `HasCompactSupport u` together
  with `0 ∉ tsupport u`. Smooth is `ContDiff ℝ (⊤ : ℕ∞)`.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.HardyAndRellichInequalitiesInSeveralVariables`.

## Layer 1: Hardy's inequality with power weights

### 1.1 The inequality

**Hardy's inequality with power weights** (`hardy_le`): let `p ≥ 1`, `s` real and `u : E → F`
continuously differentiable, and suppose either `p < n + s` and `u` has compact support, or
`p > n + s` and `u` vanishes in a neighbourhood of `0`. Then
`∫ |u|^p |x|^(s − p) ≤ (p/|n + s − p|)^p ∫ |∇u|^p |x|^s`.

For `s = 0` and `p > 1` this is Bazan–Neves, Theorems 2.1 (`1 < p < n`) and 2.2 (`p > n > 1`);
for `p = 2` and `s = −2a` it is their Lemma 3.1 (constant `4/(n − 2 − 2a)²` for
`a < (n − 2)/2`). The weights, the exponent `p = 1`, the case `n = 1` and `F`-valued `u` are
covered by the route below. (Proved here.)

*Route.* If `n = 0` then `E = {0}`: in the first case `s − p > 0`, so the weight `|0|^(s − p)`
is `0` and the left side vanishes; in the second case `u = 0`. Let `n ≥ 1` and use polar
coordinates (`Measure.measurePreserving_homeomorphUnitSphereProd`, with `volumeIoiPow (n − 1)`
the measure `r^(n − 1) dr`). Fix `ω ∈ S`, put `g(r) = |u(rω)|` and `f(r) = |∇u(rω)|`; the
derivative of `r ↦ u(rω)` has norm at most `f(r)`. The two sides become
`∫_0^∞ g^p r^(n − 1 + s − p) dr` and `∫_0^∞ f^p r^(n − 1 + s) dr`; put `ε = (n − 1 + s)/p`, so
that `p(ε − 1) = n − 1 + s − p` and `εp = n − 1 + s`.

- First case. `u(rω) = 0` for large `r`, so `g(r) ≤ ∫_r^∞ f`
  (`norm_image_sub_le_of_norm_deriv_le_segment'`). For `p > 1`, `p < n + s` is `ε > 1 − 1/p`,
  and the tail form `hardy_tail_rpow_weight_le` of HardyHilbertAndCarlemanInequalities §2.2
  bounds `∫ (∫_r^∞ f)^p r^(p(ε − 1)) dr` by `(ε − 1 + 1/p)^(−p) ∫ f^p r^(εp)`, and
  `ε − 1 + 1/p = (n + s − p)/p`. For `p = 1`, Tonelli gives
  `∫_0^∞ (∫_r^∞ f) r^(n + s − 2) dr = (n + s − 1)⁻¹ ∫_0^∞ f(t) t^(n + s − 1) dt` since
  `n + s − 1 > 0`.
- Second case. `u(rω) = 0` for small `r`, so `g(r) ≤ ∫_0^r f`. For `p > 1`, `p > n + s` is
  `ε < 1 − 1/p`, and the prefix form `hardy_rpow_weight_le` of the same section gives the
  constant `(1 − 1/p − ε)^(−p) = (p/(p − n − s))^p`. For `p = 1`, Tonelli gives the constant
  `(1 − n − s)⁻¹`.

Integrate the ray inequalities over `S` (`lintegral_prod`). The maps involved are continuous,
so every integrand is measurable.

*Needs:* HardyHilbertAndCarlemanInequalities §2.2 (`hardy_tail_rpow_weight_le`,
`hardy_rpow_weight_le`); Mathlib's polar coordinates, mean value inequality and Tonelli.

**Checks.**

- `n = 3`, `p = 2`, `s = 0`, `u(x) = (1 − |x|²)³` on the unit ball and `0` outside (a `C²`
  function with `u(0) = 1`): `∫ u²/|x|² = 4096π/3003` and `∫ |∇u|² = 6144π/5005`, so the ratio is
  `10/9`, below the constant `4`.
- The constant at `p = 2`, `s = 0` is `(2/(n − 2))²`, the reciprocal of the classical
  `((n − 2)/2)²`; at `n = 3` it is `4`. With `p = 2`, `s = −2` and `n ≥ 5` it is
  `4/(n − 4)²`, the input of Layer 3.
- Compact support is needed in the first case: `u ≡ 1` has `∇u = 0`, while
  `∫ |x|^(s − p) = ⊤` for `n ≥ 1`.
- Vanishing near `0` is needed in the second case: there `s − p < −n`, and a compactly
  supported `u` that is constant and nonzero near `0` makes the left side `⊤` while the right
  side is finite.

### 1.2 Strictness

**Hardy's inequality is strict** (`hardy_lt`): for `n ≥ 1`, `p > 1`, `u : E → F` continuously
differentiable, compactly supported and not identically zero, and either `p < n + s`, or
`p > n + s` and `u` vanishes near `0`, the inequality of 1.1 is strict. For `p = 2` and `s = 0`
this is Frank, Theorem 1.4 ("the inequality is strict for every `u ≢ 0`"). (Proved here.)

*Route.* The right side is finite: the integrand is bounded and compactly supported, and in the
first case `|x|^s` is integrable near `0` since `s > p − n > −n`. Let `U` be the set of
directions `ω` with `u(rω) ≠ 0` for some `r > 0`; it is open, and nonempty because `u ≠ 0` and
`u` is continuous (if `u(0) ≠ 0`, then `u ≠ 0` at points `x ≠ 0` near `0`). For `ω ∈ U` the ray
function `f` of 1.1 is not almost everywhere zero (otherwise `g ≡ 0` by the bound of 1.1), and
its weighted integral is finite, so the strict forms `hardy_tail_rpow_weight_lt` and
`hardy_rpow_weight_lt` of HardyHilbertAndCarlemanInequalities §2.2 make the ray inequality
strict. `σ(U) > 0` (`Measure.toSphere.instIsOpenPosMeasure`), and
`lintegral_strict_mono_of_ae_le_of_frequently_ae_lt` gives the strict inequality.

*Needs:* 1.1; HardyHilbertAndCarlemanInequalities §2.2 (`hardy_tail_rpow_weight_lt`,
`hardy_rpow_weight_lt`); Mathlib's `Measure.toSphere.instIsOpenPosMeasure` and
`lintegral_strict_mono_of_ae_le_of_frequently_ae_lt`.

**Checks.**

- `p > 1` is needed: at `p = 1`, `s = 0`, every radial nonincreasing `u` gives equality. For
  `n = 3` and `u = (1 − |x|²)³` on the unit ball, `∫ |u|/|x| = 4π · 1/8` and
  `(1/(n − 1)) ∫ |∇u| = (1/2) · 4π · ∫_0^1 6r³(1 − r²)² dr = 4π · 1/8`.
- `n ≥ 1` is needed: for `E = {0}` and `p < s` the left side is `0` and the right side is `0`.
- Compact support is needed in the second case: for `n = 1`, `p = 2`, `s = 0` and `u` smooth,
  zero near `0` and equal to `x` for `|x| ≥ 2`, both sides are `⊤`.

### 1.3 Best constant

**The constant is best possible** (`hardy_sharp`): for `n ≥ 1`, `p ≥ 1`, `p ≠ n + s` and every
`c < (p/|n + s − p|)^p` there is a smooth real `u` supported in a compact subset of `E ∖ {0}`
with `c ∫ |∇u|^p |x|^s < ∫ |u|^p |x|^(s − p)`. For `s = 0` and `p > 1` the optimality is stated
in Bazan–Neves, Theorems 2.1 and 2.2, and in Frank, Theorem 1.4, without proof. (Proved here.)

*Route.* Put `a = (n + s − p)/p ≠ 0`. Fix a nonzero real `ψ`, smooth with support in
`[−T, T]`, and put `u_R(x) = |x|^(−a) ψ(log|x| / R)`; it is smooth on `E ∖ {0}`
(`contDiffAt_norm`) and supported in `e^(−RT) ≤ |x| ≤ e^(RT)`. It is radial with
`|∇u_R(x)| = r^(−a − 1) |ψ′(t/R)/R − a ψ(t/R)|`, `r = |x|`, `t = log r`. In polar coordinates
with `t = log r`, and since `−ap + s − p + n = 0`,
`∫ |u_R|^p |x|^(s − p) = σ(S) R ∫ |ψ|^p` and
`∫ |∇u_R|^p |x|^s = σ(S) R ∫ |ψ′(τ)/R − a ψ(τ)|^p dτ`. By dominated convergence the last integral
tends to `|a|^p ∫ |ψ|^p`, so the ratio of the two sides tends to `|a|^(−p)`, which exceeds `c`;
take `R` large.

*Needs:* Mathlib's polar coordinates, `contDiffAt_norm`, dominated convergence.

**Checks.**

- `n = 3`, `p = 2`, `s = 0` (`a = 1/2`), `ψ(t) = (1 − t²)²` on `[−1, 1]`: the ratio of the two
  sides is exactly `4R²/(R² + 12)`, which is `25/7` at `R = 10` and tends to `4`.
- `n ≥ 1` is needed: for `E = {0}` every `u` vanishing near `0` is zero.

### 1.4 The critical exponent

**No inequality when `p = n + s`** (`hardy_critical_unbounded`): for `n ≥ 1`, `p > 0`,
`p = n + s` and every finite `C` there is a smooth real `u` supported in a compact subset of
`E ∖ {0}` with `C ∫ |∇u|^p |x|^s < ∫ |u|^p |x|^(s − p)`. In particular there is no Hardy
inequality `∫ u²/|x|² ≤ C ∫ |∇u|²` in the plane. (Proved here.)

*Route.* The family of 1.3 with `a = 0`: `u_R(x) = ψ(log|x| / R)` gives
`∫ |u_R|^p |x|^(s − p) = σ(S) R ∫ |ψ|^p` and `∫ |∇u_R|^p |x|^s = σ(S) R^(1 − p) ∫ |ψ′|^p`, whose
ratio `R^p ∫ |ψ|^p / ∫ |ψ′|^p` is unbounded.

*Needs:* the computation of 1.3.

**Checks.**

- `n = 3`, `p = 2`, `s = −1`, `ψ(t) = (1 − t²)²`: the ratio is exactly `R²/3`.

### Examples

- `n = 3`, `p = 2`, `s = 0`: `∫ |u|²/|x|² ≤ 4 ∫ |∇u|²` with best constant `4`, strict for
  `u ≠ 0`.
- `n = 4`, `p = 2`, `s = 0`: the constant is `1`; this is the inequality
  `‖b/|x|‖_{L²} ≤ ‖∇b‖_{L²}` for `d = 4`, `p = d/2` named in Downstream consumers.
- `n = 1`, `p = 2`, `s = 0`, `u` vanishing near `0`: `∫ u²/x² ≤ 4 ∫ u′²` on the line, the
  half-line inequality on each side of `0`.

### Dependencies

HardyHilbertAndCarlemanInequalities §2.2; Mathlib's polar coordinates on the sphere, the mean
value inequality, Tonelli, dominated convergence and strict monotonicity of the lower integral.

## Layer 2: The ground state substitution

### 2.1 The ground state identity

**Ground state identity** (`groundState_identity`): for real `u`, continuously differentiable
and supported in a compact subset of `E ∖ {0}`,
`∫ |∇u|² − ((n − 2)/2)² ∫ u²/|x|² = ∫ |x|^(2 − n) |∇(|x|^((n − 2)/2) u)|²`.
This is Frank, Lemma 1.5, with `ω(x) = |x|^(−(n − 2)/2)` and `V(x) = −((n − 2)/2)² |x|^(−2)`,
for which `−Δω + Vω = 0` on `E ∖ {0}` (proof of Theorem 1.4), the case of equality.
(Proved here.)

*Route.* Put `b = (n − 2)/2` and `v = |x|^b u`, so `u = |x|^(−b) v`, both continuously
differentiable and supported away from `0`. On `E ∖ {0}`,
`∇u = |x|^(−b) ∇v − b |x|^(−b − 2) v x`, so
`|∇u|² = |x|^(−2b) |∇v|² − b |x|^(−2b − 2) ⟨x, ∇(v²)⟩ + b² |x|^(−2b − 2) v²`. Integrate by
parts in the directions of an orthonormal basis
(`integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`): the middle term integrates to
`b ∫ v² div(|x|^(−n) x)` because `2b + 2 = n`, and `div(|x|^(−n) x) = 0` on `E ∖ {0}`. Since
`|x|^(−2b) = |x|^(2 − n)` and `|x|^(−2b − 2) v² = u²/|x|²`, the identity follows. For real `u`
the operator norm of `fderiv ℝ u x` is the length of the gradient (`InnerProductSpace.toDual`).

*Needs:* Mathlib's integration by parts for Fréchet derivatives and `InnerProductSpace.toDual`.

**Checks.**

- `n = 3`, `u = cos θ · (r − 1)⁴(2 − r)⁴` in spherical coordinates (`θ` the polar angle,
  supported in `1 ≤ r ≤ 2`): `∫ |∇u|² = 652π/2297295`, `∫ u²/|x|² = 2π/328185`, and the right
  side is `1297π/4594590`, which equals `652π/2297295 − (1/4) · 2π/328185`.
- `n = 2`: both weights are `1`, the constant is `0`, and the identity is `∫ |∇u|² = ∫ |∇u|²`.

### 2.2 A logarithmic remainder

**Hardy's inequality with a logarithmic remainder** (`hardy_log_remainder`): for `R` real and
real `u`, continuously differentiable and supported in a compact subset of `B_R ∖ {0}`, where
`B_R` is the open ball of radius `R` about `0`,
`((n − 2)/2)² ∫ u²/|x|² + (1/4) ∫ u²/(|x|² log²(R/|x|)) ≤ ∫ |∇u|²`. (Proved here.)

*Route.* If `R ≤ 0` then `u = 0`. Let `R > 0`. By 2.1 it suffices to bound
`(1/4) ∫ u²/(|x|² log²(R/|x|))` by `∫ |x|^(2 − n) |∇v|²`, `v = |x|^b u`. The latter is at least
`∫ |x|^(2 − n) (∂_r v)²` with `∂_r v(x) = ⟨∇v(x), x/|x|⟩`. In polar coordinates the two
integrals are `∫_S ∫_0^R r (∂_r v(rω))² dr dσ` and
`∫_S ∫_0^R v(rω)²/(r log²(R/r)) dr dσ`. For fixed `ω` substitute `r = R e^(−t)` and put
`w(t) = v(R e^(−t) ω)`: they become `∫_0^∞ w′(t)² dt` and `∫_0^∞ w(t)²/t² dt`. The function `w`
is continuously differentiable and vanishes for `t` near `0` (the support of `u` lies in a
smaller ball) and for large `t`, so `hardy_deriv_le` of HardyHilbertAndCarlemanInequalities §2.3
at `p = 2` gives `∫ w²/t² ≤ 4 ∫ w′²`. On the support of `u` the logarithm is bounded below by a
positive number, so all integrals are finite.

*Needs:* 2.1; HardyHilbertAndCarlemanInequalities §2.3 (`hardy_deriv_le`); Mathlib's polar
coordinates and change of variables.

**Checks.**

- `n = 2`: the first term vanishes, and the statement is
  `(1/4) ∫ u²/(|x|² log²(R/|x|)) ≤ ∫ |∇u|²` in the punctured disc, a Hardy inequality in the
  dimension where 1.4 shows that `∫ u²/|x|²` alone admits none.

### Examples

- `n = 3`: `(1/4) ∫ u²/|x|² + (1/4) ∫ u²/(|x|² log²(R/|x|)) ≤ ∫ |∇u|²` in `B_R ∖ {0}`.

### Dependencies

Layer 1 is not used. HardyHilbertAndCarlemanInequalities §2.3; Mathlib's integration by parts
and polar coordinates.

## Layer 3: Rellich's inequality

### 3.1 The inequality

**Rellich's inequality** (`rellich_le`): for `n ≥ 5` and real `u`, twice continuously
differentiable with compact support, `(n(n − 4)/4)² ∫ u²/|x|⁴ ≤ ∫ (Δu)²`. For smooth `u` this is
Bazan–Neves, Theorem 4.1, in the form `∫ u²/|x|⁴ ≤ (4/(n(n − 4)))² ∫ |Δu|²`; the route here is
a different one. (Proved here.)

*Route.* Put `k = n(n − 4)/4` and `I = ∫ u²/|x|⁴`.

- `u` vanishing near `0`. Integrate by parts against `ρ = |x|^(−2)`
  (`integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable` in the directions of an orthonormal
  basis, with `laplacian_eq_iteratedFDeriv_orthonormalBasis`):
  `∫ (−Δu) u ρ = ∫ |∇u|² ρ − (1/2) ∫ u² Δρ`, and `Δρ = −2(n − 4)|x|^(−4)` on `E ∖ {0}`, so
  `∫ (−Δu) u |x|^(−2) = ∫ |∇u|² |x|^(−2) + (n − 4) I`. By 1.1 with `p = 2`, `s = −2` (first case,
  `2 < n − 2`), `I ≤ (2/(n − 4))² ∫ |∇u|² |x|^(−2)`, hence
  `∫ (−Δu) u |x|^(−2) ≥ ((n − 4)²/4 + n − 4) I = k I`. By Cauchy–Schwarz
  (`integral_mul_le_Lp_mul_Lq_of_nonneg` with `p = q = 2`) the left side is at most
  `(∫ (Δu)²)^(1/2) I^(1/2)`, and `I` is finite, so `k² I ≤ ∫ (Δu)²`.
- General `u`. Let `η` be smooth and radial, equal to `1` on `B_1` and `0` outside `B_2`,
  nonincreasing in `|x|`, and `u_ε = (1 − η(x/ε)) u`. Then
  `Δu_ε = (1 − η(x/ε)) Δu − 2ε⁻¹ ⟨∇η(x/ε), ∇u⟩ − ε⁻² (Δη)(x/ε) u`; the last two terms are
  supported in `B_{2ε}` and bounded by a constant times `ε⁻²`, so their squared integrals are
  `O(ε^(n − 4))`, which tends to `0` for `n ≥ 5`. So `∫ (Δu_ε)² → ∫ (Δu)²`, while
  `∫ u_ε²/|x|⁴ → I` by monotone convergence; apply the first step to `u_ε`.

*Needs:* 1.1; Mathlib's integration by parts, the Laplacian in an orthonormal basis, Hölder's
inequality and monotone convergence.

**Checks.**

- `n = 5`, `u(x) = (1 − |x|²)³` on the unit ball: `∫ u²/|x|⁴ = σ(S) · 1024/3003` and
  `∫ (Δu)² = σ(S) · 512/143`, ratio `21/2`, above `k² = 25/16`.
- `n = 4` gives `k = 0`, and the integral `∫ u²/|x|⁴` diverges when `u(0) ≠ 0`; `n ≥ 5` makes
  `|x|^(−4)` integrable near `0`.

### 3.2 Best constant

**The Rellich constant is best possible** (`rellich_sharp`): for `n ≥ 5` and every
`c > (n(n − 4)/4)²` there is a smooth real `u` supported in a compact subset of `E ∖ {0}` with
`∫ (Δu)² < c ∫ u²/|x|⁴`. The optimality is stated in Bazan–Neves, Theorem 4.1, without proof.
(Proved here.)

*Route.* For radial `u = f(|x|)`, `Δu = f″ + (n − 1) f′/r` on `E ∖ {0}`, from
`laplacian_eq_iteratedFDeriv_orthonormalBasis`. Take `u_R(x) = |x|^(−a) ψ(log|x| / R)` with
`a = (n − 4)/2` and `ψ` as in 1.3, and `φ(t) = ψ(t/R)`. Then
`Δu_R = r^(−a − 2) (φ″ + (n − 2 − 2a) φ′ − a(n − 2 − a) φ)` with `t = log r`, and for this `a`,
`n − 2 − 2a = 2` and `a(n − 2 − a) = k`. Since `r^(−2a − 4) r^(n − 1) = r^(−1)`, polar
coordinates give `∫ (Δu_R)² = σ(S) R ∫ (ψ″/R² + 2ψ′/R − kψ)²` and
`∫ u_R²/|x|⁴ = σ(S) R ∫ ψ²`; the ratio tends to `k² < c`.

*Needs:* Mathlib's Laplacian in an orthonormal basis and polar coordinates; the family of 1.3.

**Checks.**

- The radial formula with `φ` arbitrary, `Δ(r^(−a) φ(log r)) r^(a + 2) =
  φ″ + (n − 2 − 2a) φ′ + (a² − (n − 2) a) φ`, recomputed symbolically from
  `f″ + (n − 1) f′/r`; at `a = (n − 4)/2` the coefficients are `2` and `−n(n − 4)/4`.

### Examples

- `n = 5`: `(25/16) ∫ u²/|x|⁴ ≤ ∫ (Δu)²`; `n = 6`: constant `9`.

### Dependencies

1.1 (with `p = 2`, `s = −2`); Mathlib's integration by parts, Laplacian, Hölder's inequality and
polar coordinates.

## Layer 4: The distance to the boundary of a convex set

### 4.1 Convex domains

**Hardy's inequality for convex domains** (`hardy_convex_le`): for an open convex `Ω ⊆ E`,
`p > 1` and real continuously differentiable `u` with `tsupport u ⊆ Ω`,
`∫_Ω (|u|/d)^p ≤ (p/(p − 1))^p ∫_Ω |∇u|^p`, where `d(x)` is the extended distance from `x` to
`Ωᶜ` (`Metric.infEDist`; it is `⊤` when `Ω = E`, and the left side is then `0`). Davies,
Theorem 2 (`p = 2`, proof by the mean distance of Lemma 1 and a supporting hyperplane) and
Theorem 12 (`1 < p < ∞`, for functions in `W₀^{1,p}(Ω)`). (Proved here.)

*Route.* If `n = 0`, then `Ω` is `∅` or `E`, and the left side is `0`. Let `n ≥ 1` and
`C = (p/(p − 1))^p`. For a unit vector `ν` and `x ∈ Ω` put
`d_ν(x) = inf {|t| : x + tν ∉ Ω} ∈ (0, ⊤]`; `(x, ν) ↦ d_ν(x)` is lower semicontinuous because
`Ωᶜ` is closed, hence measurable.

- Lines. Fix `ν`. Identify `E` with `ν^⊥ × ℝ` by a linear isometry, which preserves `volume`.
  For `y ∈ ν^⊥` the set `{t : y + tν ∈ Ω}` is an open interval `(α, β)` (convexity), and
  `g(t) = u(y + tν)` is continuously differentiable and vanishes near each finite endpoint
  (`tsupport u ⊆ Ω`). On `(α, β)`, `d_ν(y + tν) = min(t − α, β − t)`, a term with an infinite
  endpoint being `∞`. If both endpoints are infinite the line contributes `0`. Otherwise split
  at the midpoint `m`; when only `β` is infinite take `m = β` (the whole line is one half), and
  when only `α` is infinite use the reflection alone. On `(α, m)` apply `hardy_deriv_le`
  (HardyHilbertAndCarlemanInequalities §2.3) to `F(x) = g(α + min(x, m − α))`, which is locally
  absolutely continuous on `(0, ∞)`, tends to `0` at `0⁺`, and has `F′ = g′(α + x)` for
  `x < m − α` and `F′ = 0` for `x > m − α`: its left side is at least
  `∫_α^m |g|^p/(t − α)^p`. On `(m, β)` use the reflection. Summing and integrating over `y`
  (`lintegral_prod`): `∫_Ω |u|^p d_ν^(−p) ≤ C ∫_Ω |⟨∇u, ν⟩|^p`.
- Averaging. For a unit `e`, `A_p = ∫_S |⟨ν, e⟩|^p dσ(ν)` does not depend on `e`, because a
  linear isometry taking `e` to `e′` preserves `volume` (`LinearIsometryEquiv.measurePreserving`)
  and hence `σ`; it is positive and finite. So `∫_S |⟨∇u(x), ν⟩|^p dσ = A_p |∇u(x)|^p`.
- Geometry. Let `x ∈ Ω` with `d(x) < ⊤`. Choose `z ∈ Ωᶜ` with `|x − z| = d(x)`
  (`IsClosed.exists_infDist_eq_dist`) and put `e = (z − x)/d(x)`. The open convex `Ω` does not
  contain `z`, so a continuous linear functional separates them
  (`geometric_hahn_banach_open_point`); since `Ω` contains the ball `B(x, d(x))`, whose closure
  meets `z`, the functional is a positive multiple of `⟨·, e⟩`, and
  `Ω ⊆ {y : ⟨y − x, e⟩ < d(x)}`. Hence `d_ν(x) ≤ d(x)/|⟨ν, e⟩|` when `⟨ν, e⟩ ≠ 0`, that is
  `|⟨ν, e⟩|^p d(x)^(−p) ≤ d_ν(x)^(−p)` for every unit `ν`, and integrating over `S`,
  `A_p d(x)^(−p) ≤ ∫_S d_ν(x)^(−p) dσ`.
- Conclusion. By Tonelli,
  `A_p ∫_Ω |u|^p d^(−p) ≤ ∫_S ∫_Ω |u|^p d_ν^(−p) ≤ C ∫_S ∫_Ω |⟨∇u, ν⟩|^p = C A_p ∫_Ω |∇u|^p`;
  divide by `A_p`.

*Needs:* HardyHilbertAndCarlemanInequalities §2.3 (`hardy_deriv_le`); Mathlib's
`geometric_hahn_banach_open_point`, `IsClosed.exists_infDist_eq_dist`,
`LinearIsometryEquiv.measurePreserving`, Tonelli and the sphere measure.

**Checks.**

- One dimension, `Ω = (0, 1)`, `p = 2`, `u = (t − 1/4)³(3/4 − t)³` on `[1/4, 3/4]`: the left side
  is `1867655/968884224 − 729 log 2/262144 ≈ 5.194 · 10⁻⁸` and the right side
  `4 ∫ u′² = 1/394240 ≈ 2.537 · 10⁻⁶`.
- The averaging constant at `p = 2`: `A_2 = σ(S)/n`; for `n = 3`,
  `(1/2) ∫_0^π cos²θ sin θ dθ = 1/3`.
- Real values are needed for the averaging step: for `F`-valued `u`, `|∇u(x)ν|` need not be
  `|∇u(x)| |⟨ν, e⟩|` for any `e` (a linear isometry `E → F` has `|∇u(x)ν| = 1` for every unit
  `ν`), so `A_p` does not cancel.

### Examples

- The half-space `{x : ⟨x, e⟩ > 0}`: `d(x) = ⟨x, e⟩` and
  `∫ |u|^p/⟨x, e⟩^p ≤ (p/(p − 1))^p ∫ |∇u|^p`; for `p = 2` the constant is `4`.
- A ball of radius `ρ`: `d(x) = ρ − |x|`.

### Dependencies

HardyHilbertAndCarlemanInequalities §2.3; Mathlib's separation theorem, distance to closed sets,
isometry invariance of Lebesgue measure and Tonelli. No other layer.

## Downstream consumers

- [YangMillsConnectionsAndCaloricGauge](../YangMillsConnectionsAndCaloricGauge/README.md) uses
  Hardy's inequality on `ℝ^d`, `‖b/|x|‖_{L^{d/2}} ≤ ‖∇b‖_{L^{d/2}}` with `p = d/2` and
  `p/(d − p) = 1`, and lists it among the sections it requests of PDE; 1.1 with `s = 0` is that
  inequality for compactly supported continuously differentiable functions, with values in a
  normed space.
- [MinimalSurfaces](../RiemannianGeometry/MinimalSurfaces/README.md) invokes "the Hardy
  inequality" in a Check for the strict stability of hyperplanes with weight `|X|` when `n ≥ 3`;
  1.1 with `p = 2`, `s = 0` is the inequality meant there.

## Scope and ownership

The roadmap is complete when every target is a theorem of the TauCeti namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: Hardy's inequality with power weights in a finite-dimensional inner product space
for `p ≥ 1` on both sides of the critical exponent, its strictness, its best constant and its
failure at the critical exponent (Layer 1); the ground state identity and the logarithmic
remainder (Layer 2); Rellich's inequality with its best constant (Layer 3); Hardy's inequality
for the distance to the boundary of an open convex set (Layer 4).

**Not owned here.**

- [HardyHilbertAndCarlemanInequalities](../HardyHilbertAndCarlemanInequalities/README.md) owns
  Hardy's inequalities on the half-line and for sequences, with weights, strictness and best
  constants (Layer 2 there), and the inequality for a function and its derivative (§2.3); they
  are consumed here, never restated. Its multilinear and Hilbert-type inequalities are not used.
- [UnboundedOperators](../OperatorTheory/UnboundedOperators/README.md) §4.8 owns the half-line
  inequality `∫ |u′|² ≥ (1/4) ∫ |u/r|²` for `u ∈ C_c^∞(0, ∞)` with its sharpness; the case
  `n = 1`, `p = 2` of 1.1 on each half-line contains it and is not stated separately.
- [QuantumFoundations](../QuantumFoundations/README.md) §4.2 owns the uncertainty relations for
  pairs of operators and the Gaussian minimisers for position and momentum; Heisenberg's
  inequality is not stated here.
- [PDE](../PDE/README.md) owns Sobolev spaces and the extension of inequalities from smooth
  functions to them; the inequalities here are stated for continuously differentiable functions
  and not extended. The Hardy–Littlewood–Sobolev inequality and the Hardy–Littlewood maximal
  function are different subjects.
- Not treated: improved inequalities on bounded domains with a remainder
  `C |Ω|^(−2/n) ∫ u²` (they need symmetrisation and the first zero of a Bessel function), Hardy
  inequalities on non-convex domains, fractional
  Hardy inequalities, the Caffarelli–Kohn–Nirenberg interpolation inequalities, Hardy's
  uncertainty principle for the Fourier transform, and higher-order Rellich inequalities.

**Prior formalization.** Public Lean developments prove special cases or neighbouring
statements in other settings; an implementer may reuse or adapt them. None states Hardy's
inequality in general dimension, its sharpness or critical case, the ground state identity, a
logarithmic remainder, Rellich's inequality or the convex-domain inequality.

- [LiebThirring](https://github.com/scottnarmstrong/LiebThirring) by Scott Armstrong (Apache-2.0,
  read at commit 8bf4656): in three dimensions, for Schwartz functions with values in a real inner
  product space, `∫ |x − c|^(−2) |f|² ≤ 4 Σᵢ ∫ |∂ᵢf|²`
  (`lintegral_coulomb_sq_schwartz_le` in `LiebThirring/Analysis/HardySchwartz.lean`, through a
  regularised form `integral_hardy_regularized_le` in `Analysis/HardyRegularized.lean`), and its
  extension to `L²` with the kinetic energy written on the Fourier side
  (`lintegral_coulomb_sq_le_of_fourier`, `Variational/FormHardy.lean`). This is the case
  `n = 3`, `p = 2`, `s = 0` of 1.1, with the gradient as a sum of squares of partial derivatives;
  its vector-field proof is an alternative route for `p = 2`.
- [BlowupZoo](https://github.com/lean-dojo/BlowupZoo) (lean-dojo, Apache-2.0, commit cf89af1f):
  `NavierStokes/Unforced/CertCell/TailRayBound.lean` proves `∫ |v|²/|y|² ≤ 4 ∫ |∂ᵣv|²` in `ℝ³`
  on sets that meet every ray from the origin in an interval `(a, ∞)`, ray by ray in polar
  coordinates, the method of 1.1.
- [Lean-FunctionSpaces](https://github.com/mario-ullrich/Lean-FunctionSpaces) by Mario Ullrich
  (Apache-2.0, commit d70cfe8): `FunctionSpaces/Domains/Lipschitz/GraphHardy.lean` proves a
  fractional Hardy inequality on domains above Lipschitz graphs, with the height above the graph
  in place of `d`; it is not the inequality of Layer 4.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta, Apache-2.0 with a notice
  restricting use for model training, commit cdbb4b9): Heisenberg's inequality for real and
  complex Schwartz functions on `ℝ` (`MathlibExt/Analysis/Fourier/HeisenbergUncertainty.lean`)
  and a weighted Hardy-type inequality on a fixed annulus in the plane
  (`MathlibExt/Analysis/FunctionalAnalysis/AnnulusWeightedHardyInequality.lean`, adapted from the
  MA-ProofBench benchmark).
- [lean-pool](https://github.com/LeanPool/lean-pool) (LeanPool), in the HighContrastHomogenization
  development of Scott Armstrong, Tuomo Kuusi and Amélie Loher (Apache-2.0): on bounded open
  convex domains between two balls, a boundary-weighted energy of an integrable vector field is
  bounded by a fractional seminorm with an unspecified constant
  (`exists_euclideanBoundaryWeightedCenteredEnergy_le_fracSeminormSq_of_integrable` in
  `Provider/PolynomialHomogenization/IntegrableBoundaryWeightedCenteredHardy.lean`); a
  fractional estimate without sharp constant, not the inequality of Layer 4.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) by Bastiaan Braams proves the discrete
  Hardy inequality (`CKMA/Analysis/Inequalities/Hardy.lean`), the starting point of
  HardyHilbertAndCarlemanInequalities.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`, `Measure.toSphere`,
  `Measure.volumeIoiPow`, `Measure.toSphere.instIsOpenPosMeasure`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`): for an additive Haar measure `μ`,
  `homeomorphUnitSphereProd E` sends `μ` on `E ∖ {0}` to `μ.toSphere × r^(dim E − 1) dr`; the
  sphere measure is positive on nonempty open sets. Used in 1.1–1.4, 2.2, 3.2, 4.1.
- `norm_image_sub_le_of_norm_deriv_le_segment'` (`Mathlib/Analysis/Calculus/MeanValue.lean`):
  the mean value inequality on a segment. Used in 1.1.
- `MeasureTheory.lintegral_prod`, `MeasureTheory.lintegral_lintegral_swap`
  (`Mathlib/MeasureTheory/Measure/Prod.lean`): Tonelli. Used in 1.1, 4.1.
- `MeasureTheory.lintegral_strict_mono_of_ae_le_of_frequently_ae_lt`
  (`Mathlib/MeasureTheory/Integral/Lebesgue/Markov.lean`): strict monotonicity of the lower
  integral when the smaller integral is finite. Used in 1.2.
- `contDiffAt_norm` (`Mathlib/Analysis/InnerProductSpace/Calculus.lean`): smoothness of the norm
  away from `0`. Used in 1.3, 3.2.
- `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`
  (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`): `∫ f · ∂_v g = −∫ ∂_v f · g`
  when the three products are integrable and each factor is differentiable on the support of the
  other. Used in 2.1, 3.1.
- `InnerProductSpace.toDual` (`Mathlib/Analysis/InnerProductSpace/Dual.lean`): the Riesz
  isometry, identifying `‖fderiv ℝ u x‖` with the length of the gradient. Used in Layers 2–4.
- `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`
  (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean`): the Laplacian as the sum of second
  derivatives along an orthonormal basis. Used in 3.1, 3.2.
- `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`
  (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`): Hölder's inequality for nonnegative
  functions. Used in 3.1 with `p = q = 2`.
- `geometric_hahn_banach_open_point` (`Mathlib/Analysis/LocallyConvex/Separation.lean`):
  separation of an open convex set from a point outside it. Used in 4.1.
- `IsClosed.exists_infDist_eq_dist` (`Mathlib/Topology/MetricSpace/HausdorffDistance.lean`): a
  nearest point of a nonempty closed set in a proper space. Used in 4.1.
- `LinearIsometryEquiv.measurePreserving`
  (`Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`): linear isometries preserve
  `volume`. Used in 4.1.
- `Metric.infEDist`, `Laplacian.laplacian`, `HasCompactSupport`, `tsupport`: notions in the
  statements.

### From TauCetiRoadmap.HardyHilbertAndCarlemanInequalities

Stated there with `sorry`; cited, not imported.

- §2.2 `hardy_rpow_weight_le` and `hardy_rpow_weight_lt`: for `p > 1`, `ε < 1 − 1/p` and
  `f ≥ 0` a.e.-measurable on `(0, ∞)`,
  `∫ (∫_0^x f)^p x^(p(ε − 1)) dx ≤ (1 − 1/p − ε)^(−p) ∫ f^p x^(εp)`, strict when the right-hand
  integral is finite and nonzero. Used in 1.1, 1.2.
- §2.2 `hardy_tail_rpow_weight_le` and `hardy_tail_rpow_weight_lt`: for `p > 1` and
  `ε > 1 − 1/p`, `∫ (∫_x^∞ f)^p x^(p(ε − 1)) dx ≤ (ε − 1 + 1/p)^(−p) ∫ f^p x^(εp)`, strict
  under the same condition. Used in 1.1, 1.2.
- §2.3 `hardy_deriv_le`: for `p > 1` and `F` absolutely continuous on every `[a, b] ⊂ (0, ∞)`
  with `F(x) → 0` as `x → 0⁺`, `∫_0^∞ (|F|/x)^p ≤ (p/(p − 1))^p ∫_0^∞ |F′|^p`. Used in 2.2, 4.1.

## References

- A. Bazan and W. Neves, *The Hardy and Caffarelli–Kohn–Nirenberg inequalities revisited*,
  arXiv:1007.2005v1 (2010). Used: Theorem 2.1, p. 5; Theorem 2.2, p. 6; Lemma 3.1, p. 8;
  Theorem 4.1, p. 12.
- E. B. Davies, *A review of Hardy inequalities*, arXiv:math/9809159v1 (1998). Used: Lemma 1
  and Theorem 2, pp. 2–3; Theorem 12, p. 7.
- R. L. Frank, *Sobolev inequalities and uncertainty principles in mathematical physics, part I*,
  lecture notes, LMU Munich, 2011 (`www.math.lmu.de/~frank/sobweb1.pdf`). Used: Theorem 1.4 and
  Lemma 1.5 with its proof, pp. 4–5.
