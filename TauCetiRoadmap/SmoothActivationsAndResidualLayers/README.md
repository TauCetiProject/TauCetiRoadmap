# Roadmap: smooth activations and residual layers

**Summary.** This roadmap studies four building blocks of modern neural networks as exact
mathematics: the smooth activations GELU `G(x) = x Φ(x)` (with `Φ` the standard Gaussian
distribution function) and Swish `S_β(x) = x σ(βx)` (with `σ` the logistic sigmoid; SiLU is
`β = 1`), residual blocks `x ↦ x + g(x)` on a finite-dimensional real normed space, depthwise
separable convolutions, and squeeze-and-excitation blocks. Its headline theorems are these.

- GELU has a unique global minimiser `x₀`, the only zero of `G' = Φ + x φ`, and `x₀` lies in
  `(−1, −1/2)`. With `L = Φ(√2) + √2 φ(√2)`, `G` is slope-restricted in `[1 − L, L]` and in no
  interval not containing it, and `G` is `K`-Lipschitz exactly when `L ≤ K`. The same holds for
  SiLU with the interval `[(2 − t)/4, (2 + t)/4]`, where `t > 0` solves `t tanh(t/2) = 2`.
- If `‖T‖ < 1` for a linear map `T` of a finite-dimensional real normed space of dimension `d`,
  then `det(1 + T) > 0` and `log det(1 + T) = Σ_(k ≥ 1) (−1)^(k+1) tr(T^k)/k`. For a stack of
  residual blocks whose branches are `L_t`-Lipschitz with `L_t < 1`, the log-determinant of the
  Jacobian is the sum of the blocks' log-determinants and lies between `d Σ log(1 − L_t)` and
  `d Σ log(1 + L_t)` (Behrmann et al.).
- A squeeze-and-excitation block over at least two spatial positions is globally Lipschitz if
  and only if its gate is constant, and it is Lipschitz on every ball when the gate is bounded
  and Lipschitz.

Three targets are upstreamed from the book *Verified Deep Learning with Lean 4*, which proves
them as derivative and vector–Jacobian identities: the derivative of GELU (1.1), the derivative
of a residual stack (3.1) and the derivative of a squeeze-and-excitation block (5.1). They are
restated here on Fréchet derivatives. All other targets are new. The roadmap builds on Mathlib's
Gaussian distribution and sigmoid and on Tau Ceti's slope-restricted functions, borrows the
convolution layer of ConvolutionLayersAdjointsAndSpectra, and feeds the Lipschitz certificates
of RobustnessCertificates. Layer 1 treats GELU, Layer 2 Swish, Layer 3 residual blocks and their
log-determinants, Layer 4 depthwise separable kernels and Layer 5 squeeze-and-excitation.

## Conventions

- `Φ = cdf (gaussianReal 0 1)` and `φ = gaussianPDFReal 0 1`, so `φ(x) = e^(−x²/2)/√(2π)`,
  `Φ' = φ` and `Φ(−x) = 1 − Φ(x)`. `gelu x = x Φ(x)`. ReLU is `x ↦ max 0 x`.
- `σ = Real.sigmoid`, `σ(x) = 1/(1 + e^(−x))`, and `swish β x = x σ(βx)` for every real `β`.
  SiLU is `swish 1`. `geluSlopeBound` is the number `L = Φ(√2) + √2 φ(√2)`.
- Slope restriction is Tau Ceti's: `f : ℝ → ℝ` is slope-restricted in `[α, β]` when every
  increment `f a − f b` lies between `α (a − b)` and `β (a − b)`; the bounds need not be ordered,
  and `Set.uIcc α β` denotes the closed interval between `α` and `β`. Lipschitz constants are
  nonnegative reals.
- In Layer 3, `E` is a real normed space, finite-dimensional where determinants, traces or
  characteristic polynomials appear, of dimension `d = finrank ℝ E` (`d = 0` allowed). `‖T‖` is
  the operator norm of `T : E →L[ℝ] E` for the given norm of `E`; nothing assumes a Euclidean
  norm. `det` is the determinant of a continuous linear map, `tr` its trace, `log` the real
  logarithm. `residual g x = x + g x`, `resNet g 0 = id` and
  `resNet g (t + 1) = residual (g t) ∘ resNet g t`, so block `t` acts at `x_t = resNet g t x`.
  Products of maps are compositions, the later block on the left.
- The vector–Jacobian product (reverse-mode gradient) of a map at a point is the transpose of
  its Fréchet derivative for the standard pairing. Every derivative below is stated as a Fréchet
  derivative; its transpose is read off from the formula.
- In Layer 4, arrays are functions on `Fin` indices, images `Fin C → Fin h → Fin w → ℝ` and
  kernels `Fin O → Fin C → Fin kh → Fin kw → ℝ`, and `conv2d s p W` is the convolution layer of
  ConvolutionLayersAdjointsAndSpectra with stride `s` and zero padding `p` (both natural numbers,
  `s = 0` allowed); the output size is fixed by the type of the result.
- In Layer 5, `C` (channels) and `P` (spatial positions) are finite types, a feature map is
  `x : C → P → ℝ` with the sup norm, `gap x c = |P|⁻¹ Σ_p x c p` is global average pooling
  (`0` when `P` is empty, by the convention `0⁻¹ = 0`), a gate is any map
  `g : (C → ℝ) → C → ℝ`, and `seBlock g x c p = g (gap x) c · x c p`.

## Layer 1: GELU

### 1.1 The first two derivatives

For every real `x`, `G` has derivative `G'(x) = Φ(x) + x φ(x)` and `G'` has derivative
`φ(x)(2 − x²)` (`hasDerivAt_gelu_and_deriv`). (Proved here.)

- `G'(−x) = 1 − G'(x)` for every `x`, by the symmetry of `Φ` and the evenness of `φ`.
- `G'(x) → 0` as `x → −∞` and `G'(x) → 1` as `x → +∞`.
- Upstream: the first derivative is `Proofs.hasDerivAt_geluErfScalar` in
  `LeanMlir/Proofs/Architectures/GeluErf.lean` of *Verified Deep Learning with Lean 4*, stated
  for its own `Proofs.gaussPhi` and `Proofs.gaussPdf`; `Proofs.gaussPhi_eq_cdf` identifies the
  first with `Φ`, and the second is `φ` written out as `e^(−x²/2)/√(2π)`. The translation keeps
  the carrier `ℝ` and has no hypotheses. Its vector–Jacobian product for the coordinatewise layer
  (`Proofs.geluErfHasVJP_correct`) multiplies coordinate `i` by `G'(x_i)`, which is the
  derivative of the layer itself, a diagonal map. The second derivative is not there.

*Needs:* Mathlib `HasDerivAt.mul`, `ProbabilityTheory.gaussianPDFReal`; Tau Ceti
`TauCeti.Probability.hasDerivAt_cdf_gaussianReal`, `TauCeti.Probability.hasDerivAt_gaussianPDFReal`.

**Checks.**
- `G(0) = 0` and `G'(0) = 1/2`.
- `G'(x) + G'(−x) = 1` for every `x`; at `x = 7/10` the two values are `0.97661…` and
  `0.02338…`.

*Proof route.* Product rule with `Φ' = φ`; then `φ'(x) = −x φ(x)` gives
`(Φ + x φ)' = φ + φ − x² φ`.

### 1.2 The unique minimiser

`G'` has exactly one zero `x₀`, it lies in `(−1, −1/2)`, `G` is strictly decreasing on
`(−∞, x₀]` and strictly increasing on `[x₀, ∞)`, and `G(x₀) = −x₀² φ(x₀)`
(`exists_gelu_minimizer`). So `x₀` is the unique global minimiser of `G`. (Proved here.)

*Needs:* §1.1; Mathlib `strictAntiOn_of_deriv_neg`, `strictMonoOn_of_deriv_pos`,
`intermediate_value_Icc`, `ProbabilityTheory.tendsto_cdf_atBot`,
`ProbabilityTheory.tendsto_cdf_atTop`; Tau Ceti `TauCeti.Probability.cdf_gaussianReal_zero_one_neg`,
`TauCeti.Probability.one_sub_cdf_gaussianReal_lt_gaussianPDFReal_div`,
`TauCeti.Probability.gaussianPDFReal_le_self`,
`TauCeti.Probability.tendsto_mul_gaussianPDFReal_cocompact`.

**Checks.**
- `x₀ = −0.7517915246…`: `G'(−0.7518) < 0 < G'(−0.7517)` (50-digit evaluation; the values are
  about `−3.7 · 10⁻⁶` and `3.9 · 10⁻⁵`).
- `G(x₀) = −0.1699712074…`, in `(−0.16998, −0.16997)`.
- `G` is not monotone: `G(−1) = −Φ(−1) = −0.158655…` and `G(−2) = −0.045500…` lie above
  `G(x₀)`, and so does `G(0) = 0`.

*Proof route.* By §1.1, `G'` is strictly decreasing on `(−∞, −√2]`, strictly increasing on
`[−√2, √2]` and strictly decreasing on `[√2, ∞)`. On the first piece it decreases from its
limit `0` (as `Φ → 0` and `x φ(x) → 0` at `−∞`), so it is negative; on the last it decreases to
its limit `1`, so it exceeds `1`. Mills' bound `1 − Φ(t) < φ(t)/t` for `t > 0` gives
`G'(−1) = Φ(−1) − φ(1) = 1 − Φ(1) − φ(1) < 0`. Since
`φ ≤ φ(0)`, `Φ(−1/2) ≥ 1/2 − φ(0)/2` and `G'(−1/2) ≥ 1/2 − φ(0) = 1/2 − 1/√(2π) > 0`. The
intermediate value theorem and strict monotonicity on the middle piece give the unique zero
`x₀ ∈ (−1, −1/2)`, with `G' < 0` before it and `G' > 0` after it. At `x₀`,
`Φ(x₀) = −x₀ φ(x₀)`, so `G(x₀) = −x₀² φ(x₀)`.

### 1.3 The sharp slope interval and Lipschitz constant

With `L = Φ(√2) + √2 φ(√2)`: for all reals `α, β`, `G` is slope-restricted in `[α, β]` if and
only if `Set.uIcc α β` contains `[1 − L, L]`; and for every `K ≥ 0`, `G` is `K`-Lipschitz if and
only if `L ≤ K` (`slopeRestricted_gelu_iff`). (Proved here.)

- `L = G'(√2) = max G'` and `1 − L = G'(−√2) = min G'`; `1 − L < 0 < 1 < L`.
- In particular `G` is slope-restricted in `[1 − L, L]`, an interval that can be fed to the
  LipSDP certificates of RobustnessCertificates §3.2 and §3.3, which accept any activation
  slope-restricted in a given interval `[α, β]` with `α ≤ β`.

*Needs:* §1.1; Mathlib `exists_hasDerivAt_eq_slope`, `strictAntiOn_of_deriv_neg`,
`strictMonoOn_of_deriv_pos`, `ProbabilityTheory.tendsto_cdf_atBot`,
`ProbabilityTheory.tendsto_cdf_atTop`; Tau Ceti `TauCeti.slopeRestricted_iff_slope_mem_uIcc`,
`TauCeti.SlopeRestricted.mono`, `TauCeti.Probability.tendsto_mul_gaussianPDFReal_cocompact`.

**Checks.**
- `L = 1.1289041451…`, in `(1.12890, 1.12891)`, and `1 − L = −0.1289041451…`.
- GELU is not slope-restricted in `[0, 1]` (that interval misses `1 − L < 0`), unlike ReLU and
  `tanh`; nor is it `1`-Lipschitz.

*Proof route.* By §1.1, `G'' = φ(2 − x²)`, so `G'` is strictly decreasing on `(−∞, −√2]`,
strictly increasing on `[−√2, √2]` and strictly decreasing on `[√2, ∞)`; it tends to `0` at `−∞`
and to `1` at `+∞`. Hence `G'` takes values in `[1 − L, 0)` on `(−∞, −√2]`, in `[1 − L, L]` on
`[−√2, √2]` and in `(1, L]` on `[√2, ∞)`, and `G'(−√2) = 1 − G'(√2) = 1 − L` by §1.1.
Every slope of `G` is a value of `G'` (mean value theorem), which gives the restriction in
`[1 − L, L]`; widening is `SlopeRestricted.mono`. Conversely each `G'(c)` is a limit of slopes,
which lie in the closed set `Set.uIcc α β`, so `1 − L` and `L` lie in it. The Lipschitz statement
follows from `|G'| ≤ max(L, L − 1) = L`, with equality at `√2`.

### 1.4 The distance to ReLU

If `G'(x₀) = 0`, then `|G(x) − max 0 x| ≤ −G(x₀)` for every `x`, with equality exactly at
`x = x₀` and `x = −x₀` (`abs_gelu_sub_relu_le`). (Proved here.)

- `G(x) − max 0 x = G(−|x|)` for every `x`.

*Needs:* §1.2; Tau Ceti `TauCeti.Probability.cdf_gaussianReal_zero_one_neg`.

**Checks.**
- The bound is `0.1699712074…`, attained at `x = ±0.7517915246…`.
- At `x = 0` the difference is `0`, below the bound.

*Proof route.* For `x ≥ 0`, `G(x) − x = −x(1 − Φ(x)) = −x Φ(−x) = G(−x)`; for `x < 0` the
difference is `G(x)`. `G ≤ 0` on `(−∞, 0]`, and by §1.2 (whose zero of `G'` is unique, hence
the given `x₀`) `G` has on `(−∞, 0]` its unique minimum at `x₀ < 0`. So
`|G(x) − max 0 x| = −G(−|x|) ≤ −G(x₀)`, with equality iff `−|x| = x₀`.

### Examples

GELU at `x₀`, `±√2` and `0` (Checks of 1.2–1.4).

### Dependencies

§1.1 uses Mathlib and Tau Ceti; §1.2 and §1.3 use §1.1; §1.4 uses §1.2.

## Layer 2: Swish and SiLU

### 2.1 The sharp slope interval of SiLU

There is `t > 0` with `t tanh(t/2) = 2` such that, for all reals `α, β`, SiLU is
slope-restricted in `[α, β]` if and only if `Set.uIcc α β` contains `[(2 − t)/4, (2 + t)/4]`,
and for every `K ≥ 0`, SiLU is `K`-Lipschitz if and only if `(2 + t)/4 ≤ K`
(`slopeRestricted_silu_iff`). (Proved here.)
The equation has exactly one positive root, and it lies in `(2, 3)`.

- `S'(x) = σ(x)(1 + x(1 − σ(x)))` and `S''(x) = σ'(x)(2 − x tanh(x/2))` for `S = swish 1`.
- `S'(t) = (2 + t)/4 = max S'` and `S'(−t) = (2 − t)/4 = min S'`.

Elfwing, Uchibe and Doya (§2.2) locate the extrema of `S'` near `±2.4` as the roots of
`z = −log((z − 2)/(z + 2))`, the same equation, without proof.

*Needs:* Mathlib `Real.hasDerivAt_sigmoid`, `exists_hasDerivAt_eq_slope`,
`strictMonoOn_of_deriv_pos`; Tau Ceti `Real.hasDerivAt_tanh`, `Real.one_add_tanh_div_two`,
`TauCeti.slopeRestricted_iff_slope_mem_uIcc`, `TauCeti.SlopeRestricted.mono`.

**Checks.**
- `t = 2.3993572805…`, with `t tanh(t/2) − 2` negative at `2.3993` and positive at `2.3994`.
- `(2 + t)/4 = 1.0998393201…`, in `(1.09983, 1.09984)`; `(2 − t)/4 = −0.0998393201…`.
- `2 tanh 1 < 2 < 3 tanh(3/2)`, since `tanh 1 < 1` and `tanh(3/2) > 2/3` (`e³ > 5`).

*Proof route.* `σ' = σ(1 − σ)`, `σ'' = σ'(1 − 2σ)` and `1 − 2σ(x) = −tanh(x/2)` give the formula
for `S''`. `h(x) = x tanh(x/2)` is even, vanishes at `0` and is strictly increasing on `[0, ∞)`,
so `h = 2` has one positive root `t` and `S'' > 0` exactly on `(−t, t)`. `S'` tends to `0` at
`−∞` and to `1` at `+∞`, so, as in §1.2, `S'` takes values in `[S'(−t), 0)` on `(−∞, −t]`, in
`[S'(−t), S'(t)]` on `[−t, t]` and in `(1, S'(t)]` on `[t, ∞)`. At `t`,
`σ(t) = (t + 2)/(2t)`, so `S'(t) = (t + 2)/4`; `S'(−x) = 1 − S'(x)` gives `S'(−t) = (2 − t)/4`.
The rest is the argument of §1.3, with `|(2 − t)/4| < (2 + t)/4`.

### 2.2 The distance of Swish to ReLU

For `β > 0` and `x₀` the root of `e^(x₀) + x₀ + 1 = 0`, the largest value of
`|swish β x − max 0 x|` over real `x` is `−(1 + x₀)/β`, attained at `x = −x₀/β`
(`isGreatest_abs_swish_sub_relu`). (Proved here.) This sharpens the bound `1/β`.

- `x₀` is the unique global minimiser of SiLU, with minimum `S(x₀) = 1 + x₀`.
- `swish β y = S(β y)/β` and `swish β x − max 0 x = swish β (−|x|)`.

*Needs:* Mathlib `Real.hasDerivAt_sigmoid`, `strictAntiOn_of_deriv_neg`,
`strictMonoOn_of_deriv_pos`.

**Checks.**
- `x₀ = −1.2784645427…`, with `e^x + x + 1` negative at `−1.2785` and positive at `−1.2784`.
- The bound is `0.278464…`, `0.092821…`, `0.027846…` for `β = 1, 3, 10`, each below `1/β`.

*Proof route.* `S'(x) = σ(x)(1 + eˣ + x)/(1 + eˣ)` has the sign of the strictly increasing
`eˣ + x + 1`, which vanishes once, at `x₀ ∈ (−2, −1)`. So `S` decreases on `(−∞, x₀]` and
increases on `[x₀, ∞)`, and `e^(x₀) = −1 − x₀` gives `S(x₀) = x₀ e^(x₀)/(1 + e^(x₀)) = 1 + x₀`.
For `x ≥ 0`, `swish β x − x = −x σ(−βx) = swish β (−x)`. Hence
`|swish β x − max 0 x| = −S(−β|x|)/β ≤ −(1 + x₀)/β`, with equality when `−β|x| = x₀`.

### Examples

SiLU at `±t` and at `x₀` (Checks of 2.1–2.2).

### Dependencies

§2.1 uses Mathlib and Tau Ceti; §2.2 uses Mathlib only. Layer 2 does not use Layer 1.

## Layer 3: residual blocks and their log-determinants

### 3.1 The derivative of a residual stack

For maps `g t : E → E` and `T ≥ 0`, if each `g t` with `t < T` is differentiable at `x_t`, then
`resNet g T` has at `x` the derivative `(1 + Dg_(T−1)(x_(T−1))) ⋯ (1 + Dg_0(x_0))`
(`hasFDerivAt_resNet`). (Proved here.) Its transpose is the backward pass
`dy ↦ (1 + Dg_0(x_0))ᵀ ⋯ (1 + Dg_(T−1)(x_(T−1)))ᵀ dy`, the Fréchet form of He et al.,
eq. (5).

- Upstream: `Proofs.residualHasVJP_correct` in `LeanMlir/Proofs/Architectures/Residual.lean`
  proves the backward pass `dx = f.back(dy) + dy` of one block on `Fin n → ℝ`, for `f`
  differentiable everywhere and given with a backward map; compositions are `Proofs.vjpComp` in
  `LeanMlir/Proofs/Foundation/Tensor.lean`. The translation replaces the carrier by any real
  normed space, the Jacobian entries `Proofs.pdiv` by Fréchet derivatives, and global
  differentiability by differentiability at the visited points.

*Needs:* Mathlib `HasFDerivAt.comp`, `HasFDerivAt.add`, `hasFDerivAt_id`.

**Checks.**
- `T = 0`: the derivative of the identity is the empty product `1`.
- `E = ℝ`, `T = 2`, `g 0 x = x²`, `g 1 x = 3x`, `x = 1`: `x_1 = 2`, `resNet g 2 x = 4(x + x²)`,
  derivative `12 = (1 + 3)(1 + 2)`.

*Proof route.* Induction on `T`: the chain rule through `residual (g T)`, whose derivative at
`x_T` is `1 + Dg_T(x_T)`, puts that factor on the left of the product.

### 3.2 Eigenvalues are bounded by the operator norm

For `E` finite-dimensional and `T : E →L[ℝ] E`, every complex root `μ` of the characteristic
polynomial of `T` satisfies `|μ| ≤ ‖T‖`, for the operator norm of any norm on `E`; hence
`|tr(T^k)| ≤ d ‖T‖^k` for every `k ≥ 0` (`norm_root_charpoly_le_opNorm`). (Proved here.)

*Needs:* Mathlib `LinearMap.charpoly`, `LinearMap.charpoly_toMatrix`,
`Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.trace_eq_sum_roots_charpoly`; Tau Ceti
`LinearMap.aroots_charpoly_pow`.

**Checks.**
- `E = ℝ²` with the Euclidean norm and `T` the rotation by `π/4` scaled by `1/2`: the roots are
  `(1 ± i)√2/4`, of modulus `1/2 = ‖T‖`; with the sup norm `‖T‖ = √2/2 > 1/2`.
- `d = 0`: the characteristic polynomial is `1`, without roots, and every trace is `0`.

*Proof route.* For `w = (a, b) ∈ E × E`, read as `a + ib`, put `Re(e^(iθ)w) = cos θ a − sin θ b`
and `N(w) = max_θ ‖Re(e^(iθ)w)‖`. Then `N(w) > 0` for `w ≠ 0` (take `θ = 0` and `θ = π/2`),
`N(λw) = |λ| N(w)` (a shift of `θ`) and `N(Tw) ≤ ‖T‖ N(w)` (`T` commutes with taking real parts).
A root `μ` is an eigenvalue of the complexified matrix of `T`, which gives some `w ≠ 0` with
`Tw = μw`, so `|μ| N(w) ≤ ‖T‖ N(w)`. The characteristic polynomial splits over `ℂ` with roots
`μ_1, …, μ_d`; those of `T^k` are the `μ_i^k` (`LinearMap.aroots_charpoly_pow`), and a trace is
the sum of the characteristic roots, so `tr(T^k) = Σ μ_i^k` and `|tr(T^k)| ≤ d ‖T‖^k`.
For the `ℓ²` and `ℓ∞` norms the bound on the roots is Tau Ceti's
`Matrix.spectralRadius_map_le_l2_opNorm` and its `ℓ∞` companion.

### 3.3 The log-determinant series

For `E` finite-dimensional and `‖T‖ < 1`, `det(1 + T) > 0` and
`log det(1 + T) = Σ_(k ≥ 0) (−1)^k tr(T^(k+1))/(k + 1)`, the series converging
(`hasSum_log_det_one_add`). (Behrmann et al., §3.2, eq. (4), which cites the identity without
proof; proved here.) It extends Tau Ceti's `TauCeti.det_one_add_eq_exp_trace_log`, which needs
the Frobenius norm below `1`, to every operator norm.

- Lemma 6 of Behrmann et al. follows: if `g` is `L`-Lipschitz with `L < 1` and has derivative
  `J` at `x`, then `‖J‖ ≤ L` and the Jacobian `1 + J` of `x + g(x)` has positive determinant.

*Needs:* Mathlib `NormedSpace.log`, `NormedSpace.log_eq_tsum`, `NormedSpace.map_exp`,
`LinearMap.det_toMatrix`, `LinearMap.trace_eq_matrix_trace`; Tau Ceti
`NormedSpace.exp_log_of_norm_sub_one_lt_one`, `Matrix.det_exp`.

**Checks.**
- `T = (9/10) I` on `ℝ³` with the Euclidean norm: `‖T‖ = 9/10` but the Frobenius norm is
  `9√3/10 > 1`, so the pinned lemma does not apply; `log det(1 + T) = 3 log(19/10) = 1.92556…`,
  and the series is `Σ 3 (−1)^k (9/10)^(k+1)/(k + 1)`, the same number.
- `T` with matrix `[[0, 1/2], [0, 0]]` (Euclidean norm `1/2`): `det(1 + T) = 1` and every
  `tr(T^k)` is `0`.
- The hypothesis is needed: `T = −1` on `ℝ` has `‖T‖ = 1` and `det(1 + T) = 0`.

*Proof route.* For `d = 0` everything is `0` or `1`. Otherwise the maps `E →L[ℝ] E` form a
complete normed algebra, and `‖T^n‖ ≤ ‖T‖^n` makes `ℓ = Σ_(n ≥ 1) ((−1)^(n+1)/n) T^n` absolutely
convergent; `ℓ` is `NormedSpace.log (1 + T)` by `NormedSpace.log_eq_tsum`. `exp ℓ = 1 + T` by
`exp_log_of_norm_sub_one_lt_one`. Through the matrix in a basis, a continuous algebra
isomorphism that commutes with `exp`, `Matrix.det_exp` gives `det(exp ℓ) = e^(tr ℓ)`. So
`det(1 + T) = e^(tr ℓ) > 0` and `log det(1 + T) = tr ℓ`, which is the series because the trace is
continuous and linear. No eigenvalues are used.

### 3.4 The truncation error

For `E` finite-dimensional, `‖T‖ ≤ L < 1` and `n ≥ 0`,
`|Σ_(k < n) (−1)^k tr(T^(k+1))/(k + 1) − log det(1 + T)|` is at most
`−d (log(1 − L) + Σ_(k < n) L^(k+1)/(k + 1))`
(`abs_sum_sub_log_det_le`). (Behrmann et al., Theorem 3, proof in Appendix A, eqs. (8)–(9).)

*Needs:* §§3.2–3.3; Mathlib `Real.hasSum_pow_div_log_of_abs_lt_one`.

**Checks.**
- The bound is attained: `T = −(1/2) I` on `ℝ²`, `n = 3`: the partial sum is `−4/3`,
  `log det(1 + T) = 2 log(1/2)`, and both sides equal `−2 log(1/2) − 4/3` (every term of the
  series has the same sign).
- `n = 0`: the bound reads `|log det(1 + T)| ≤ −d log(1 − L)`.

*Proof route.* By §3.3 the error is the tail `Σ_(k ≥ n)` of the series; by §3.2 its terms are at
most `d L^(k+1)/(k + 1)` in absolute value, and `Σ_(k ≥ 0) L^(k+1)/(k + 1) = −log(1 − L)`.

### 3.5 Log-determinants of residual stacks

Let `E` be finite-dimensional, `T ≥ 0`, and for each `t < T` let `g t` be `L_t`-Lipschitz with
`L_t < 1` and differentiable at `x_t`. Then the Jacobian `D` of `resNet g T` at `x` has
`det D > 0`, `log det D = Σ_(t < T) log det(1 + Dg_t(x_t))`, and
`d Σ_(t < T) log(1 − L_t) ≤ log det D ≤ d Σ_(t < T) log(1 + L_t)` (`log_det_fderiv_resNet`).
(Behrmann et al., Lemma 7, proof in Appendix A; there the bound `σ_d(J_F) ≤ 1 − Lip(g)` on the
smallest singular value is a misprint for `≥`. The route below uses eigenvalues instead and
holds for every norm.)

*Needs:* §§3.1–3.3; Mathlib `HasFDerivAt.le_of_lipschitz`, `Matrix.det_eq_prod_roots_charpoly`;
Tau Ceti `LinearMap.aroots_charpoly_aeval`.

**Checks.**
- Both bounds are attained: for one block `g = L · id` (which is `L`-Lipschitz) the Jacobian is
  `(1 + L) · id` with determinant `(1 + L)^d`, the upper bound; `g = −L · id` gives `(1 − L)^d`,
  the lower bound.
- The hypothesis `L_t < 1` cannot be dropped: `g = −id` is `1`-Lipschitz and `det(1 − 1) = 0`,
  so `det D = 0` and the positivity conclusion fails.
- `T = 0`: `D = 1` and all three quantities are `0`.

*Proof route.* By §3.1 and `HasFDerivAt.fderiv`, `D` is the product of the `1 + J_t` with
`J_t = Dg_t(x_t)`, and `‖J_t‖ ≤ L_t` (`HasFDerivAt.le_of_lipschitz`). The determinant is
multiplicative and each factor has positive determinant by §3.3, which gives positivity and
additivity. For one block, the characteristic polynomial of `J` splits over `ℂ` with roots
`λ_1, …, λ_d`; those of `1 + J` are the `1 + λ_i` (`LinearMap.aroots_charpoly_aeval` with the
polynomial `1 + X`), and the determinant is their product, so `det(1 + J) = Π (1 + λ_i)`; being
positive it equals
`Π |1 + λ_i|`, and `0 < 1 − L ≤ |1 + λ_i| ≤ 1 + L` by §3.2. Take logarithms and sum over blocks.

### Examples

The diagonal maps `±L · id` and `(9/10) I` (Checks of 3.3–3.5).

### Dependencies

§3.1 uses Mathlib only; §3.2 and §3.3 use Mathlib and Tau Ceti;
§3.4 uses §§3.2–3.3; §3.5 uses §§3.1–3.3. Layer 3 does not use Layers 1–2.

## Layer 4: depthwise separable kernels

A depthwise kernel `D : Fin C → Fin kh → Fin kw → ℝ` filters each channel separately; as a full
kernel it is `depthwiseKernel D`, equal to `D c a b` when `o = c` and to `0` otherwise. A
pointwise kernel `P : Fin O → Fin C → ℝ` mixes channels; as a full kernel it is the `1 × 1`
kernel `pointwiseKernel P`.

### 4.1 Depthwise followed by pointwise is one convolution

For every stride `s`, padding `p`, sizes, `P`, `D` and image `x`, the pointwise layer (stride
`1`, padding `0`, output the size of its input) applied to `conv2d s p (depthwiseKernel D) x`
equals `conv2d s p W x` with `W o c a b = P o c · D c a b` (`conv2d_pointwise_depthwise`).
(Howard et al., §3.1, eqs. (3)–(5), describe the factorization; proved here.)

- More generally, any `1 × 1` layer with matrix `Q` after `conv2d s p W` is `conv2d s p W'` with
  `W' o' c a b = Σ_o Q o' o · W o c a b`, by the same computation.
- The adjoint of the separable layer is therefore the transposed convolution of
  ConvolutionLayersAdjointsAndSpectra §1.1 for the product kernel.

*Needs:* ConvolutionLayersAdjointsAndSpectra §1.1; Mathlib `Finset.mul_sum`, `Finset.sum_comm`.

**Checks.**
- `C = O = 1`, `kh = kw = 1`, `s = 1`, `p = 0`, `h = w = 1`, `D = 2`, `P = 3`, `x = 5`: both sides
  are `30`.
- The output size is free: with `oh = 0` both sides are the empty array.

*Proof route.* The pointwise layer reads its input at in-range positions `(i, j)`, where
`padRead` returns the entry itself, and its sums over `Fin 1` have one term. The depthwise layer
keeps only `c' = c`. Exchange the finite sums.

### 4.2 Which kernels are separable

A kernel `W : Fin O → Fin C → Fin kh → Fin kw → ℝ` has the form `W o c a b = P o c · D c a b`
for some `P` and `D` if and only if, for every input channel `c`, the `O × (kh · kw)` matrix
`(o, (a, b)) ↦ W o c a b` has rank at most `1` (`exists_separable_iff_rank_le_one`). (Proved
here.) By §4.1 every such kernel gives a layer equal to pointwise after depthwise.

*Needs:* §4.1; Mathlib `Matrix.rank_vecMulVec_le`.

**Checks.**
- Negative control: `O = 2`, `C = 1`, `kh = 2`, `kw = 1` and `W o 0 a 0 = 1` if `o = a`, `0`
  otherwise: the slice is the `2 × 2` identity matrix, of rank `2`. Directly, a factorization
  would need `P₀ D₀ = 1`, `P₀ D₁ = 0` and `P₁ D₁ = 1` (writing `P_o = P o 0`, `D_a = D 0 a 0`); the
  first two force `D₁ = 0`, contradicting the third.
- The slice of `P o 0 = (2, 3)`, `D 0 a 0 = (5, 7)` is `[[10, 14], [15, 21]]`, of rank `1`.

*Proof route.* A product kernel has slices `vecMulVec (P · c) (D c)`, of rank at most `1`.
Conversely, a slice of rank `0` is zero; a slice of rank `1` has its columns in the line spanned
by some `u_c`, column `(a, b)` being `v_c(a, b) u_c`; put `P o c = u_c o` and
`D c a b = v_c(a, b)`. The kernel `depthwiseKernel D` is the case `O = C` with `P` the identity
matrix.

### Examples

The `2 × 2` slices of the Checks of 4.2.

### Dependencies

§4.1 uses ConvolutionLayersAdjointsAndSpectra §1.1; §4.2 uses §4.1. Layer 4 does not use
Layers 1–3.

## Layer 5: squeeze-and-excitation

### 5.1 The derivative

If the gate `g` has derivative `g'` at `gap x`, then `seBlock g` is differentiable at `x` with
derivative `v ↦ ((c, p) ↦ g(gap x) c · v c p + g'(gap v) c · x c p)` (`fderiv_seBlock`).
(Proved here.) Its transpose is the backward pass `dy ↦ g(gap x) ⊙ dy + gapᵀ g'ᵀ (x ⊙ dy)`.

- Upstream: `Proofs.seBlockHasVJP_correct` in `LeanMlir/Proofs/Architectures/SE.lean` proves the
  backward pass `gate(x) ⊙ dy + gate.back(x, x ⊙ dy)` of `x ↦ x ⊙ gate(x)` for a gate
  differentiable everywhere on the flattened tensor; its concrete gate `Proofs.seGate` is
  broadcast after sigmoid, dense, swish, dense and average pooling. Ours is the case
  `gate = broadcast ∘ g ∘ gap`, on `C → P → ℝ`, with differentiability of `g` at one point.

*Needs:* Mathlib `HasFDerivAt.mul`, `HasFDerivAt.comp`, `hasFDerivAt_pi`.

**Checks.**
- Permuting the positions commutes with `seBlock g`, since `gap` is invariant (`gap (x ∘ π) =
  gap x` for a permutation `π` of `P`).
- `g` constant `s`: the derivative is `v ↦ s ⊙ v`, the block being linear.

*Proof route.* `gap` is linear, so it is its own derivative; apply the product rule in each
coordinate `(c, p)` and the chain rule through `gap`.

### 5.2 Global Lipschitz continuity holds only for constant gates

If `P` has at least two elements, `seBlock g` is Lipschitz for some constant if and only if `g`
is constant (`lipschitzWith_seBlock_iff`). (Proved here.) Every factor of the usual block
(average pooling, linear maps, ReLU, sigmoid, multiplication by a bounded gate) is harmless on
its own; the product `g(gap x) ⊙ x` is not. SoftmaxCrossEntropyAndAttention §2.3 proves the
analogous fact for dot-product self-attention.

*Needs:* Mathlib `LipschitzWith.dist_le_mul`.

**Checks.**
- One channel, two positions, `g z = σ(z)`, `z = 0`, `z' = 1`: the inputs `(A, −A)` and
  `(1 + A, 1 − A)` are at sup distance `1`, and the outputs differ in the first coordinate by
  `3.04…`, `23.8…`, `231.7…` for `A = 10, 100, 1000`.
- The hypothesis on `P` is needed: with one position `gap` is the identity, and for one channel
  with `g = σ` the block is SiLU, which is Lipschitz by §2.1 though `g` is not constant.

*Proof route.* A constant gate `s` gives the linear map `x ↦ s ⊙ x`. Otherwise pick `z, z'` and
a channel `c` with `g z c ≠ g z' c`, positions `p₁ ≠ p₂`, and `v c' p = [p = p₁] − [p = p₂]`, so
`gap v = 0`. The inputs `x_A = z + A v` and `x'_A = z' + A v` (with `z` constant along `P`) have
`gap x_A = z`, `gap x'_A = z'` and distance `‖z − z'‖` for every `A`, while the outputs at
`(c, p₁)` differ by `A (g z c − g z' c)` plus a constant.

### 5.3 Lipschitz continuity on balls

If `g` is `K`-Lipschitz and `‖g z‖ ≤ M` for every `z`, then `seBlock g` is `(M + K r)`-Lipschitz
on the closed ball of radius `r` about `0` (`lipschitzOnWith_seBlock`). (Proved here.)

*Needs:* Mathlib `LipschitzWith.dist_le_mul`, `Finset.abs_sum_le_sum_abs`.

**Checks.**
- The standard gate `σ(W₂ max(0, W₁ z))` satisfies `‖g z‖ ≤ 1` and is `‖W₂‖ ‖W₁‖ / 4`-Lipschitz
  in the sup-norm operator norms, since `σ` is `1/4`-Lipschitz and ReLU `1`-Lipschitz.
- `K = 0`: the block is `M`-Lipschitz on every ball, uniformly in `r`.

*Proof route.* `‖gap x − gap y‖ ≤ ‖x − y‖`, since a mean is at most a maximum. Write
`seBlock g x − seBlock g y = g(gap x) ⊙ (x − y) + (g(gap x) − g(gap y)) ⊙ y` and use `‖y‖ ≤ r`.

### Examples

The one-channel, two-position block of the Checks of 5.2.

### Dependencies

§5.1, §5.2 and §5.3 use Mathlib only. Layer 5 does not use Layers 1–4.

## Scope and ownership

- Owned here: the definitions `gelu`, `geluSlopeBound`, `swish`, `residual`, `resNet`,
  `depthwiseKernel`, `pointwiseKernel`, `gap`, `seBlock`, and the targets 1.1–5.3. Targets 1.1,
  3.1 and 5.1 are the upstreamed derivative identities; all others are new.
- Already in the library: the Gaussian distribution function, its density, derivative and
  symmetry, `erf` (Tau Ceti `TauCeti.Real.erf`), the sigmoid and its derivative, `tanh` and its
  derivative, slope restriction (Tau Ceti `TauCeti.SlopeRestricted`), the coordinatewise layer
  (Tau Ceti `TauCeti.Neuromanifold.activation`), the Frobenius log-determinant identity and the
  `ℓ²` and `ℓ∞` bounds on spectral radii. None is restated.
- Stated by ConvolutionLayersAdjointsAndSpectra: `padRead` and `conv2d` (its §1.1), copied here
  verbatim to state §4.1 and §4.2, and the adjoints and gradients of convolution layers,
  including the input gradient of a depthwise layer. Its scope lists depthwise separable
  convolutions as separate objects as not treated there; Layer 4 treats them.
- Consumer: RobustnessCertificates §3.2 and §3.3 take any activation slope-restricted in
  `[α, β]`, with signed bounds allowed; §1.3 and §2.1 supply the intervals for GELU and SiLU.
- Left to other roadmaps: softmax and attention (SoftmaxCrossEntropyAndAttention), density of
  networks (UniversalApproximation), piecewise-linear networks (ReLUNetworkExpressivity),
  equivariant layers (EquivariantLayersAndConvolutionalNetworks), automatic differentiation in
  general (NewtonTypeMethodsAndAlgorithmicDifferentiation). Normalization layers are not treated
  here.
- Not treated here: the tanh approximation of GELU and hard swish `x · min(max(x + 3, 0), 6)/6`
  and their approximation errors, which no source bounds; parameter and operation counts of
  separable layers; invertibility and the bi-Lipschitz bounds of contractive residual blocks,
  which follow from Mathlib's `ApproximatesLinearOn` and are proved in formal-papers-2023;
  stochastic trace estimators.

**Prior formalization.** *Verified Deep Learning with Lean 4* (repository brettkoonce/lean4-mlir,
BSD-3-Clause, commit 85b59791) proves, without `sorry`, the derivatives and vector–Jacobian
products of GELU (exact and tanh forms), Swish, residual blocks, depthwise convolution and
squeeze-and-excitation blocks on its own `Fin`-indexed tensors, with Jacobian entries
`Proofs.pdiv`. It proves no extremum, Lipschitz, determinant or factorization statement for
these layers. Other credits, one line each:
- google-deepmind/formal-papers, commit 6fbdced1,
  `PaperLib/Analysis/Approximation/ActivationLipschitz.lean`:
  `Real.hasDerivAt_gelu`, `Real.abs_gelu_le`, `Real.not_lipschitzWith_one_gelu`.
- same repository, `PaperLib/Analysis/SpecialFunctions/LogSumExpActivation/Activations.lean`:
  `SpecialActivation.existsUnique_isMinOn_swishSiluFn`,
  `SpecialActivation.swishSiluFn_minimizer_props`
  (the SiLU minimiser), `SpecialActivation.lipschitzWith_six_fifths_swishSiluFn`; and
  `PaperLib/Analysis/Approximation/SiLUActivation.lean`, `Real.lipschitzWith_silu` (constant `3/2`).
- google-deepmind/formal-papers-2025, commit c35046c6, `arxiv/2509.12220`,
  `Papers.arxiv_2509_12220.lipschitzWith_gelu` (constant `3/2`).
- JayPiZimmermann/A-Structural-Approach-to-Explainable-Deep-Learning, commit 0ba1dff7,
  `formalization/HiddenMonotonicity/GELUInflectionBounds.lean` (monotonicity pieces of `G'`) and
  `SwishThreshold.lean` (the root `t` and the value `(2 + t)/4` of `S'` there).
- MarkoKarbevski/skips_fix_gauges, commit b26690d1, `lean/SkipsLean/Absorb/SameWidth.lean`:
  `Skips.gelu_sub_relu` (the identity of §1.4) and a non-sharp bound.
- google-deepmind/formal-papers-2021, commit 44d59df0, `arxiv/2111.10489`:
  `Papers.arxiv_2111_10489.abs_swish_sub_relu_le` (the bound `1/β`).
- lean-dojo/TorchLean, commit f9dff853: `TorchLean.Activation.hasDerivAt_geluTanh`,
  `TorchLean.Op.gelu_backward_eq_adjoint`.
- google-deepmind/formal-papers-2023, commit 07aeb630, `arxiv/2306.01335`,
  `ContractionRegularization.lean`: invertibility and Lipschitz bounds of `x ↦ x − f(x)`.
- openai/math, commit 231fff3d,
  `lean/OAI/Probability/LatticeSurface/Dynamics/JacobianIdentity.lean`,
  and vlad902/dart-lean, commit 25fef3c7, `DartLean/Slop/Rings/R_203/HairyBall.lean`: both prove
  `0 < det(1 + N)` for `‖N‖ < 1`, the positivity part of §3.3.
- CBirkbeck/LeanBridge, commit ac7c6372,
  `LeanBridge/ForMathlib/Analysis/InnerProductSpace/SelfAdjointDetBounds.lean`: the self-adjoint
  case of that positivity.
- todd866/nine-fourths, commit 59de1899, `lean/pulse/Unification/PathProductGeometry.lean`:
  `Unification.PathProductGeometry.isOuterProduct_iff_rank_le_one`, the matrix fact behind §4.2.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.cdf`, `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.gaussianPDFReal`
  (`Mathlib/Probability/Distributions/Gaussian/Real.lean`), `ProbabilityTheory.tendsto_cdf_atBot`,
  `ProbabilityTheory.tendsto_cdf_atTop` (`Mathlib/Probability/CDF.lean`): the objects of Layer 1
  and the limits used in §§1.2–1.3.
- `Real.sigmoid`, `Real.hasDerivAt_sigmoid` (`Mathlib/Analysis/SpecialFunctions/Sigmoid.lean`):
  `σ' = σ(1 − σ)`.
- `strictAntiOn_of_deriv_neg`, `strictMonoOn_of_deriv_pos`, `exists_hasDerivAt_eq_slope`,
  `intermediate_value_Icc`: monotonicity, mean value theorem and intermediate values (§§1.2,
  1.3, 2.1, 2.2).
- `HasFDerivAt.le_of_lipschitz` (`Mathlib/Analysis/Calculus/FDeriv/Basic.lean`): a derivative of
  a `C`-Lipschitz map has norm at most `C` (§§3.3, 3.5).
- `ContinuousLinearMap.det`, `LinearMap.charpoly`, `LinearMap.charpoly_toMatrix`,
  `LinearMap.det_toMatrix`, `LinearMap.trace_eq_matrix_trace`,
  `Matrix.mem_spectrum_iff_isRoot_charpoly` (over a field), `Matrix.det_eq_prod_roots_charpoly`
  and `Matrix.trace_eq_sum_roots_charpoly` (algebraically closed field): §§3.2–3.5.
- `NormedSpace.log`, `NormedSpace.log_eq_tsum`
  (`Mathlib/Analysis/Normed/Algebra/Logarithm.lean`)
  and `NormedSpace.map_exp` (continuous ring homomorphism between complete normed `ℚ`-algebras):
  §3.3.
- `Real.hasSum_pow_div_log_of_abs_lt_one`: `Σ x^(n+1)/(n + 1) = −log(1 − x)` for `|x| < 1` (§3.4).
- `Matrix.rank_vecMulVec_le`: an outer product has rank at most `1` (§4.2).
- `HasFDerivAt.comp`, `HasFDerivAt.add`, `HasFDerivAt.mul`, `hasFDerivAt_id`, `hasFDerivAt_pi`,
  `LipschitzWith.dist_le_mul`, `Finset.mul_sum`, `Finset.sum_comm`, `Finset.abs_sum_le_sum_abs`.

### From Tau Ceti

- `TauCeti.Probability.hasDerivAt_cdf_gaussianReal` and
  `TauCeti.Probability.cdf_gaussianReal_zero_one_neg`
  (`TauCeti/Probability/Distributions/Gaussian/Cdf.lean`): `Φ' = φ` (variance `≠ 0`) and
  `Φ(−x) = 1 − Φ(x)`; in the same file
  `TauCeti.Probability.one_sub_cdf_gaussianReal_lt_gaussianPDFReal_div`, Mills' bound
  `1 − Φ(r) < φ(r)/r` for `r > 0`.
- `TauCeti.Probability.hasDerivAt_gaussianPDFReal`, `TauCeti.Probability.gaussianPDFReal_le_self`
  and `TauCeti.Probability.tendsto_mul_gaussianPDFReal_cocompact`
  (`TauCeti/Probability/Distributions/Gaussian/Basic.lean`): for mean `0` and variance `1`,
  `φ'(x) = −x φ(x)`, `φ ≤ φ(0)` and `x φ(x) → 0` along the cocompact filter.
- `TauCeti.SlopeRestricted`, `TauCeti.slopeRestricted_iff_slope_mem_uIcc`,
  `TauCeti.SlopeRestricted.mono` (`TauCeti/Analysis/NeuralNetwork/Robustness/SlopeRestricted.lean`).
- `Real.hasDerivAt_tanh` and `Real.one_add_tanh_div_two`, `(1 + tanh x)/2 = σ(2x)`
  (`TauCeti/Analysis/SpecialFunctions/Hyperbolic.lean`).
- `LinearMap.aroots_charpoly_pow` and `LinearMap.aroots_charpoly_aeval`
  (`TauCeti/LinearAlgebra/Charpoly/Aeval/Basic.lean`): when the characteristic polynomial splits
  over a domain `S`, the characteristic roots of `f ^ r` and of `p(f)` in `S` are the `α ^ r` and
  the `p(α)` for the roots `α` of `f`, with multiplicity (§§3.2, 3.5).
- `NormedSpace.exp_log_of_norm_sub_one_lt_one`
  (`TauCeti/Analysis/Normed/Algebra/Logarithm/Inverse.lean`): `exp (log x) = x` for
  `‖x − 1‖ < 1` in a complete normed `ℝ`-algebra.
- `Matrix.det_exp` (`TauCeti/Analysis/Normed/Algebra/MatrixExponential.lean`): `det (exp A) =
  exp (tr A)` over an `RCLike` field.
- `Matrix.spectralRadius_map_le_l2_opNorm`
  (`TauCeti/Analysis/Matrix/SpectralRadius/NormBounds.lean`):
  the `ℓ²` case of §3.2.

### From TauCetiRoadmap.ConvolutionLayersAdjointsAndSpectra

- §1.1, the definitions `padRead` and `conv2d`, copied verbatim (binder order included) into
  `Suggested.lean`; the copies are to be replaced by those declarations.

## References

- D. Hendrycks and K. Gimpel, *Gaussian Error Linear Units (GELUs)*,
  [arXiv:1606.08415v5](https://arxiv.org/abs/1606.08415v5), §2.
- S. Elfwing, E. Uchibe and K. Doya, *Sigmoid-weighted linear units for neural network function
  approximation in reinforcement learning*, Neural Networks 107 (2018),
  [arXiv:1702.03118v3](https://arxiv.org/abs/1702.03118v3), §2.2.
- P. Ramachandran, B. Zoph and Q. V. Le, *Searching for activation functions*,
  [arXiv:1710.05941v2](https://arxiv.org/abs/1710.05941v2), §4.
- K. He, X. Zhang, S. Ren and J. Sun, *Identity mappings in deep residual networks*, ECCV 2016,
  [arXiv:1603.05027v3](https://arxiv.org/abs/1603.05027v3), §3, eqs. (3)–(5).
- J. Behrmann, W. Grathwohl, R. T. Q. Chen, D. Duvenaud and J.-H. Jacobsen, *Invertible residual
  networks*, ICML 2019, [arXiv:1811.00995v3](https://arxiv.org/abs/1811.00995v3), §3.2, eq. (4),
  Theorem 3, Lemmas 6 and 7, Appendix A.
- A. G. Howard et al., *MobileNets: efficient convolutional neural networks for mobile vision
  applications*, [arXiv:1704.04861v1](https://arxiv.org/abs/1704.04861v1), §3.1.
- J. Hu, L. Shen, S. Albanie, G. Sun and E. Wu, *Squeeze-and-excitation networks*, IEEE TPAMI 42
  (2020), [arXiv:1709.01507v4](https://arxiv.org/abs/1709.01507v4), §3.1–3.2, eqs. (2)–(4).
- B. Koonce, *Verified Deep Learning with Lean 4*, repository brettkoonce/lean4-mlir
  (BSD-3-Clause), https://github.com/brettkoonce/lean4-mlir.
