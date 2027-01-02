# Roadmap: Integral Transforms: The Z-Transform in One and Two Dimensions

**Summary.** This roadmap builds the Z-transform of discrete-time sequences in the engineering
convention `X(z) = ∑ x(n) z^(−n)`, in one dimension and in two. The bilateral transform of a
sequence `x : ℤ → ℂ` is defined through the predicate `HasZTransform x z w`: `z ≠ 0`, the family
`n ↦ x(n) z^(−n)` is summable, and its sum is `w`. The unilateral transform of a sequence on `ℕ` is
the bilateral transform of its extension by zero. Convergence depends only on `‖z‖`; the full
region of absolute convergence `zROC x` lies between the open annulus
`interior (zROC x) = {z ≠ 0 | R₋ < ‖z‖ < R₊}` and the closed annulus `R₋ ≤ ‖z‖ ≤ R₊` (with both
radii in `ℝ≥0∞`), and for a unilateral transform the interior is the open exterior of a disc. The
transform is holomorphic on `interior (zROC x)`, where it is the Laurent series `∑ x(−k) z^k`. The
roadmap proves the elementary pairs, the operational rules (linearity, shifts, modulation, time
reversal, multiplication by `n`, accumulation, finite differences), the convolution theorem on `ℤ`
and on `ℕ`, and the initial- and final-value theorems. It inverts the transform by Laurent
coefficients on any circle in `zROC x`, deduces uniqueness, inverts transforms with a meromorphic
continuation by residues, and identifies the transform on the unit circle with the Fourier series
of `θ ↦ X(e^{iθ})`, with Parseval's identity on circles in `zROC x`.

For rational transforms it proves the partial-fraction expansion and the inversion of proper causal
and general bilateral rational transforms, the solution of linear constant-coefficient difference
equations, and the transfer function `C (zI − A)⁻¹ B + D` of a state-space system with its poles
and Markov-parameter series. A causal rational filter is bounded-input bounded-output stable
exactly when every uncancelled pole (when `B ≠ 0`, every root of `A` whose multiplicity in `A`
strictly exceeds its multiplicity in `B`) lies in the open unit disc. Building on the Schur–Cohn
reduction of RouthHurwitzAndStablePolynomials §§4.1 and 4.2, the roadmap develops the Jury table
of Jury (1964) §3.9 and proves the explicit criteria in degrees two, three and four.

In two dimensions the transform of `x : ℤ × ℤ → ℂ` is `∑∑ x(n₁, n₂) z₁^(−n₁) z₂^(−n₂)`. Its region
of convergence `zROC2D x` has Reinhardt symmetry and is logarithmically convex; the transform is
holomorphic on `interior (zROC2D x)`, and any holomorphic function on an open product of concentric
annuli has a unique two-variable Laurent expansion. The roadmap proves the two-dimensional
operational rules, the convolution theorem, inversion by the integral over a torus in `zROC2D x`,
uniqueness, and Parseval's identity on the unit torus. For first-quadrant rational filters it
treats quarter-plane recursions and nonessential singularities of the second kind, proves that
bounded-input bounded-output stability is absolute summability of the impulse response, and proves
Shanks' theorem with Huang's face test, the Strintzis–DeCarlo slice test, and
Goodman's distinction between `ℓ¹` (BIBO) and `ℓ²` stability.

Locators are to Oppenheim and Schafer for the one-dimensional theory, Jury (1964) §3.9 for the
stability table, and Poularikas (CRC Handbook, 1999, Chapter 8) together with Jury's 1978 survey
(UCB/ERL M78/7) for the two-dimensional theory; prior formalizations of the
unilateral one-dimensional Z-transform, its operational properties and its uniqueness in HOL Light
appear in Siddique, Mahmoud and Tahar (2014, 2018). It uses the Laurent coefficients and annulus
expansions of Tau Ceti, Tau Ceti's residues and sharp circle residue theorem, the bounded-input
bounded-output criterion of
[SamplingAndDiscreteFourierAnalysis](../SamplingAndDiscreteFourierAnalysis/README.md) §4.1,
complex matrix Schur stability from
[LinearSystemsAndControl](../LinearSystemsAndControl/README.md) §5.6, and the Schur–Cohn reduction
of RouthHurwitzAndStablePolynomials §§4.1 and 4.2.

## Conventions

- **Sign convention.** The Z-transform is `X(z) = ∑ x(n) z^(−n)`, the convention of signal
  processing and control. When its region of convergence is nonempty, the unilateral transform of a
  causal sequence is holomorphic at `∞` in the variable `w = z⁻¹`, with value `x 0` at `w = 0`.
  The probability convention `∑ pₙ zⁿ` is the probability generating function; the relation between
  the two is stated in 1.4.
- **Sequences.** Bilateral sequences are `x : ℤ → ℂ`. The extension by zero `zeroExtend x` of
  `x : ℕ → ℂ` is `x n` for `n ≥ 0` and `0` for `n < 0`, and the unilateral transform of `x` is the
  bilateral transform of `zeroExtend x`. Sequences take values in `ℂ`. The linear and analytic
  statements (transforms, regions of convergence, holomorphy, shifts, contour inversion) hold
  verbatim for values in a complex Banach space; convolution extends with a continuous bilinear
  pairing; Parseval's norm-square identity (3.3, 6.3) extends to a complex Hilbert space.
- **Names.** `HasZTransform x z w` says that `z ≠ 0`, that `n ↦ x n * z ^ (-n)` is summable over
  `ℤ`, and that its sum is `w`. `ZTransformConvergent x z` is `∃ w, HasZTransform x z w`, and
  `zROC x` is the full set of such `z`. The total functions are `bilateralZTransform x z`, the sum
  over `ℤ`, and `unilateralZTransform x z = bilateralZTransform (zeroExtend x) z`. Both equal `0`
  where the family is not summable; at `z = 0` every nonzero-index term vanishes while the `n = 0`
  term uses `0 ^ 0 = 1`, so `bilateralZTransform x 0 = x 0` and `unilateralZTransform x 0 = x 0`.
  Both `HasZTransform` and `ZTransformConvergent` exclude `z = 0`, and no statement uses the total
  functions outside `zROC x`. The bare name `zTransform` is not used. Section 1.4 relates the
  unilateral sequence transform to Tau Ceti's probability generating function
  `TauCeti.Probability.pgf`.
- **Radii.** `innerRadius x` is the reciprocal, in `ℝ≥0∞`, of the radius of convergence
  `FormalMultilinearSeries.radius` of `∑ x(n) wⁿ`, and `outerRadius x` is the radius of
  `∑ x(−m) wᵐ`. The open interior of `zROC x` is
  `interior (zROC x) = {z ≠ 0 | innerRadius x < ‖z‖ < outerRadius x}`, and `zROC x` is contained in
  `{z ≠ 0 | innerRadius x ≤ ‖z‖ ≤ outerRadius x}`. Boundary circles `‖z‖ = innerRadius x` or
  `‖z‖ = outerRadius x` may lie in `zROC x` (for example `x(n) = 1/(n + 1)²` converges at `‖z‖ = 1`),
  so holomorphy and termwise differentiation are stated on `interior (zROC x)`. Radii in `ℝ≥0∞`
  match Mathlib's radius of convergence; `⊤` and `0` describe empty and unbounded regions without
  junk values.
- **The points `0` and `∞`.** The point `z = 0` is excluded from every region of convergence by
  definition. Behaviour at `∞` is described through `w = z⁻¹`.
- **Convolution** is Mathlib's `DiscreteConvolution.addRingConvolution`, written `⋆ᵣ₊`, and its
  existence is `DiscreteConvolution.AddConvolutionExists`.
- **Polynomials.** Schur stability of a complex polynomial (`∀ z, p.IsRoot z → ‖z‖ < 1`), the
  conjugate reciprocal, and the Schur–Cohn reduction are owned by
  RouthHurwitzAndStablePolynomials §§4.1 and 4.2. The Jury table in 4.5 follows Jury (1964) §3.9: polynomials are written
  constant-first, `F(z) = a_0 + a_1 z + ⋯ + a_n z^n` with `a_n > 0`.
- **Two dimensions.** Sequences are `x : ℤ × ℤ → ℂ` and the variables are a pair `z : ℂ × ℂ`.
  `Has2DZTransform x z w` says that `z.1 ≠ 0`, `z.2 ≠ 0`, that
  `(n₁, n₂) ↦ x (n₁, n₂) z₁^(−n₁) z₂^(−n₂)` is summable over `ℤ × ℤ`, and that its sum is `w`;
  `bilateral2DZTransform` is the sum and `zROC2D x` the full region of absolute convergence. A
  first-quadrant sequence is supported on `n₁ ≥ 0`, `n₂ ≥ 0`, and `zeroExtend2D` extends a sequence
  on `ℕ × ℕ` by zero.
- **Delay variables.** Two-dimensional rational filters are written with polynomials
  `A : MvPolynomial (Fin 2) ℂ` in the delay variables `w₁ = z₁⁻¹`, `w₂ = z₂⁻¹`, so that a
  first-quadrant recursion has denominator `A` with `A(0, 0) ≠ 0`. `delayEval A z` is
  `A(z₁⁻¹, z₂⁻¹)`. For a first-quadrant rational filter `B/A` whose numerator and denominator have
  no common zero in the closed unit bidisc `‖w₁‖ ≤ 1`, `‖w₂‖ ≤ 1`, BIBO stability means that `A`
  has no zero there (equivalently, no zero with `‖z₁‖ ≥ 1` and `‖z₂‖ ≥ 1` in engineering
  variables); when common zeros occur, cancellation must be checked separately.

## Layer 1: definitions, convergence and regions of convergence

### 1.1 The bilateral and unilateral transforms

Define `zeroExtend`, `HasZTransform`, `bilateralZTransform`, `unilateralZTransform`,
`ZTransformConvergent` and `zROC` as in *Conventions* (Oppenheim–Schafer §3.1, Eqs. (3.2) and (3.5), pp. 99–100).
Prove the basic API of the predicate: `bilateralZTransform x z = w` when `HasZTransform x z w`;
uniqueness of the value; `HasZTransform x z w` iff `z ∈ zROC x` and `bilateralZTransform x z = w`;
congruence under equality of sequences; and linearity,
`HasZTransform (a • x + b • y) z (a * u + b * v)` when `HasZTransform x z u` and
`HasZTransform y z v`. Prove `hasZTransform_zeroExtend_iff`: the unilateral transform converges at
`z` iff `z ≠ 0` and `n ↦ x n * z ^ (-(n : ℤ))` is summable over `ℕ`, and then equals that sum.
Prove the splitting of a bilateral transform into its causal and anticausal parts:
`ZTransformConvergent x z` iff `z ≠ 0` and both `n ↦ x n * z^(-n)` over `n ≥ 0` and
`m ↦ x (−m) z^m` over `m ≥ 1` are summable.

*Needs:* Mathlib `Summable`, `tsum_congr`, `Summable.tsum_add`.

**Checks.**
- The conjunct `z ≠ 0` is needed: at `z = 0`, every nonzero-index term vanishes while the `n = 0`
  term is `x 0`, so both restricted families are summable and `bilateralZTransform δ₀ 0 = 1`, yet
  `ZTransformConvergent δ₀ 0` is false.
- `HasZTransform (zeroExtend fun n ↦ 2 ^ n) 3 (3 / (3 - 2))`, and the same sequence does not
  converge at `z = 2`.
- The unilateral transform of `x` at `z` is not the sum of `x n * z ^ n`: for `x = δ₀` the
  transform is `1`, while `∑ x n zⁿ` is also `1`; for `x = δ₁` the transform is `z⁻¹`, while
  `∑ x n zⁿ = z`.

### 1.2 Regions of convergence

Define `innerRadius` and `outerRadius` (Oppenheim–Schafer §§3.1–3.2, pp. 101–115, separating boundary
convergence from the open interior). Prove `zTransformConvergent_iff_norm`: convergence depends
only on `‖z‖`. Prove `interior_zROC_eq`:
`interior (zROC x) = {z ≠ 0 | innerRadius x < ‖z‖₊ ∧ ‖z‖₊ < outerRadius x}` in `ℝ≥0∞`. Prove
`zROC_subset_closedAnnulus`: every `z ∈ zROC x` satisfies `z ≠ 0`, `innerRadius x ≤ ‖z‖₊` and
`‖z‖₊ ≤ outerRadius x`. Prove `interior_zROC_zeroExtend_eq`: the interior of the region of
convergence of a unilateral transform is `{z ≠ 0 | innerRadius (zeroExtend x) < ‖z‖₊}`. Prove the
root formulas `innerRadius x = limsup (‖x n‖₊ ^ (1 / n))` and
`outerRadius x = (limsup (‖x (−m)‖₊ ^ (1 / m)))⁻¹`, and the ratio formulas when the limits exist.
Prove that absolute convergence holds at every point of `zROC x`, and that `zROC x` need not be
open when boundary circles converge.

*Needs:* 1.1; Mathlib `FormalMultilinearSeries.radius`,
`FormalMultilinearSeries.radius_inv_eq_limsup` (Cauchy–Hadamard: `radius⁻¹ = limsup ‖p n‖₊^(1/n)`),
`summable_geometric_of_lt_one`.

**Checks.**
- For `x n = aⁿ` on `n ≥ 0` and `0` otherwise, `innerRadius = ‖a‖₊` and `outerRadius = ⊤`.
- For the causal sequence `x n = 1 / (n + 1)²`, `innerRadius = 1`, `outerRadius = ⊤`,
  `1 ∈ zROC x` (sum `π²/6`), and `interior (zROC x) = {z | 1 < ‖z‖}`. For the two-sided sequence
  `x n = 1 / (|n| + 1)²`, `zROC x = {z | ‖z‖ = 1}` is nonempty while `interior (zROC x) = ∅`.
- For the two-sided sequence `x n = a^|n|` with `0 < ‖a‖ < 1`, `interior (zROC x)` is
  `‖a‖ < ‖z‖ < ‖a‖⁻¹`.
- For `x n = 2ⁿ` on `n ≥ 0` and `3ⁿ` on `n < 0`, `innerRadius = 2` and `outerRadius = 3`, so
  `interior (zROC x)` is `2 < ‖z‖ < 3`; for `x n = 3ⁿ` on `n ≥ 0` and `2ⁿ` on `n < 0`,
  `innerRadius = 3 > 2 = outerRadius` and `zROC x = ∅`.

### 1.3 Holomorphy and the Laurent series

Prove `analyticOnNhd_bilateralZTransform`: the transform is holomorphic on `interior (zROC x)`,
and its derivatives are the sums of the termwise derivatives (Oppenheim–Schafer §3.1, p. 102,
restricted to the interior). Prove `deriv_bilateralZTransform` on `interior (zROC x)`. Prove
`hasLaurentSeriesOnAnnulus_bilateralZTransform`: when `interior (zROC x)` is nonempty, the
transform is the Laurent series with coefficients `a k = x (−k)` on that open annulus, in the sense
of Tau Ceti's `TauCeti.HasLaurentSeriesOnAnnulus`. Prove that when `zROC (zeroExtend x)` is
nonempty, the unilateral transform of a causal sequence extends holomorphically to a neighbourhood
of `∞` in the variable `w = z⁻¹`, with value `x 0` at `w = 0`.

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti.HasLaurentSeriesOnAnnulus`; Mathlib
`Complex.differentiableOn_tsum_of_summable_norm`, `differentiableOn_tsum_of_summable_norm`.

**Checks.**
- The coefficient of `z^k` is `x (−k)`, not `x k`: for `x = δ₁` the transform is `z⁻¹`, whose
  Laurent coefficient of order `−1` is `1`.
- The transform of `δ₀` is `1`, holomorphic on `ℂ \ {0}`.
- Boundary points are excluded from holomorphy: for `x n = 1 / (n + 1)²` (`n ≥ 0`), `bilateralZTransform x`
  is `0` on `0 < ‖z‖ < 1` and `π²/6` at `z = 1`, so it is not continuous at `1 ∈ zROC x`.
- For `x n = n!`, `zROC (zeroExtend x) = ∅` and the total transform is identically `0` away from
  `0`, whereas `x 0 = 1`: nonemptiness of `zROC (zeroExtend x)` is needed for the extension at `∞`.

### 1.4 Elementary pairs and the probability generating function

Prove the pairs, each with its region of convergence (Oppenheim–Schafer §3.1, Table 3.1, p. 110):
`bilateralZTransform_delta` (`δ₀`, transform `1`, `z ≠ 0`); the shifted impulse `δ_k`, transform
`z^(−k)`; `hasZTransform_geometric` (`aⁿ u(n)`, transform `z / (z − a)`, `‖a‖ < ‖z‖`);
`hasZTransform_unitStep` (`1 < ‖z‖`); `hasZTransform_natCast_mul_geometric` (`n aⁿ u(n)`, transform
`a z / (z − a)²`); the pairs for `nᵏ aⁿ u(n)`; the pairs for `rⁿ cos(ωn) u(n)` and
`rⁿ sin(ωn) u(n)`; and `hasZTransform_anticausal_geometric` (the anticausal sequence `−aⁿ` for
`n ≤ −1`, transform `z / (z − a)` for `0 < ‖z‖ < ‖a‖`). Prove the relation with probability
generating functions: for a probability measure `μ` and a measurable `ℕ`-valued random variable `X`
with law `p(n) = (μ (X ⁻¹' {n})).toReal` (so `p n ≥ 0` and `∑ p n = 1`), for `0 < ‖z‖ ≤ 1` the
unilateral transform of `p` at `z⁻¹` converges and equals `∑ p n zⁿ`; for real `t` with
`0 < |t| ≤ 1`, this equals `TauCeti.Probability.pgf X μ t` (`∫ ω, t ^ X ω ∂μ`), so
`P(t) = X(t⁻¹)` in the engineering convention.

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti.Probability.pgf`; Mathlib `hasSum_geometric_of_lt_one`.

**Checks.**
- The causal and anticausal geometric sequences have the same formula `z / (z − a)` on disjoint
  regions: a transform without its region of convergence does not determine the sequence.
- `P(z) = X(z⁻¹)`: for `X ≡ 1` (`p = δ₁`), the generating function at `t = 1/2` is `1/2` and the
  Z-transform at `t⁻¹ = 2` is `2⁻¹ = 1/2`.
- The unit step does not converge at `z = 1`, where the terms are `1`.

## Layer 2: operational rules and convolution

### 2.1 Linearity, shifts, modulation and reversal

Prove linearity on the intersection of the regions of convergence: if `z ∈ zROC x ∩ zROC y`, then
`HasZTransform (a • x + b • y) z (a * bilateralZTransform x z + b * bilateralZTransform y z)`
(Oppenheim–Schafer §3.4.1, pp. 124–125; cancellation can enlarge `zROC (a • x + b • y)` strictly
beyond `zROC x ∩ zROC y`, so any converse requires an additional hypothesis such as convergence of
one summand and a nonzero coefficient for the other). Prove `hasZTransform_shift`, the bilateral
shift rule `Z[x(n − k)](z) = z^(−k) X(z)` for every `k : ℤ` as an equivalence of convergence
(Oppenheim–Schafer §3.4.2, p. 125); in particular the bilateral advance by `k` has transform
`z^k X(z)` with no initial-data correction. Prove `hasZTransform_advance`, the unilateral advance
rule with the initial terms `x 0, …, x (k − 1)` (Oppenheim–Schafer §3.6, p. 136; the advance
rule is the inverse of the delay properties Eqs. (3.75)–(3.76)). Prove
`hasZTransform_modulation` (`aⁿ x n`, with `a ≠ 0`, evaluated at `z / a`; §3.4.3, p. 126),
`hasZTransform_reversal` (`x (−n)` evaluated at `z⁻¹`; §3.4.6, p. 129), scaling of the argument,
and conjugation `conj (x n)` (§3.4.5, p. 129).

*Needs:* 1.1, 1.2; Mathlib `Summable.of_norm_bounded`, `Equiv.tsum_eq`, `zpow_add₀`.

**Checks.**
- Cancellation enlarges the ROC: for `x = u` (unit step) and `y = −u`, neither converges at `z = 1`,
  while `x + y = 0` converges everywhere away from `0`.
- Bilateral advance of `δ₋₁` by `1` is `δ₋₂`, with transform `z² = z · z` (at `z = 2`, value `4`).
- The unilateral advance of the unit step by `1` has transform `z (z/(z−1) − 1) = z/(z−1)`, since
  the advanced step is the step again; the rule without the initial term `x 0 = 1` would give
  `z²/(z−1)`.
- Time reversal of `δ₁` is `δ₋₁`, with transform `z`.

### 2.2 Multiplication by `n`, accumulation and differences

Prove `hasZTransform_intCast_mul`: for `z ∈ interior (zROC x)`, the transform of `n * x n` is
`−z X′(z)`, together with the iterated form for `nᵏ x n` (Oppenheim–Schafer §3.4.4, pp. 127–128,
restricted to the open interior of the ROC). Prove `hasZTransform_accumulation` for causal
sequences when `1 < ‖z‖` and `z ∈ zROC (zeroExtend x)`, and the bilateral form for sequences with
a convergent sum of partial sums. Prove the rule for the finite difference `x n − x (n − 1)`.

*Needs:* 1.3, 2.1; Mathlib `deriv_zpow`, `HasDerivAt.fun_sum`.

**Checks.**
- Multiplication by `n` applied to the unit step gives `z / (z − 1)²` for `1 < ‖z‖`.
- The interior hypothesis is needed: for `x n = 1 / (n + 1)²` (`n ≥ 0`), `1 ∈ zROC x`, but
  `n * x n = n / (n + 1)²` diverges at `z = 1`.
- The accumulation of `δ₀` is the unit step, and `z/(z−1) · 1 = z/(z−1)`.
- The hypothesis `1 < ‖z‖` is needed: `x = δ₀` converges at every `z ≠ 0`, while its accumulation
  is the unit step, which diverges at `z = 1/2`.

### 2.3 Convolution

Prove `hasZTransform_addRingConvolution` (Oppenheim–Schafer §3.4.7, p. 130): if `z` lies in
`zROC x` and `zROC y`, then the convolution `x ⋆ᵣ₊ y` exists at every point, `z` lies in
`zROC (x ⋆ᵣ₊ y)`, and its transform is the product. Prove the causal form on `ℕ`, where the
convolution is the finite sum `∑_{k=0}^{n} x k * y (n − k)`, and the `ℓ¹` case, where absolute
summability of both sequences gives convergence on the unit circle.

*Needs:* 1.1, 1.2; Tau Ceti `DiscreteConvolution.addConvolutionExists_of_memℓp`; Mathlib
`DiscreteConvolution.addRingConvolution`, `tsum_mul_tsum_of_summable_norm`.

**Checks.**
- `δ_k ⋆ᵣ₊ x` is the shift of `x` by `k`, and the product of transforms is `z^(−k) X(z)`, in
  agreement with 2.1.
- The convolution of `aⁿ u(n)` and `bⁿ u(n)` with `a ≠ b` is `((a^(n+1) − b^(n+1)) / (a − b)) u(n)`.

### 2.4 Initial-value and final-value theorems

Prove `tendsto_unilateralZTransform_cocompact` (Oppenheim–Schafer Problem 3.57, p. 151): if
`zROC (zeroExtend x)` is nonempty, then `unilateralZTransform x` tends to `x 0` as `z → ∞`. Prove
the iterated form recovering `x k` from the transform minus its first `k` terms. Prove
`tendsto_finalValue`: if `zROC (zeroExtend x)` is nonempty and `(z − 1) X(z)` extends
holomorphically to a neighbourhood of the closed exterior `1 ≤ ‖z‖`, then `x n → F(1)`; prove the
form for rational transforms whose poles other than a simple pole at `1` lie in `‖z‖ < 1`.

*Needs:* 1.3, 1.4, 2.1; Mathlib `tendsto_tsum_of_dominated_convergence`, `Filter.cocompact`.

**Checks.**
- For the unit step, `(z − 1) z/(z − 1) = z`, and the step tends to `1`.
- For `(−1)ⁿ u(n)`, `(z − 1) z/(z + 1)` has a pole at `−1` on the unit circle, and the sequence
  does not converge: the hypothesis on the poles is needed.
- Nonemptiness of `zROC (zeroExtend x)` is needed in `tendsto_finalValue`: for `x n = n!` and
  `F = 0`, the agreement hypothesis would hold vacuously while `n!` diverges.

## Layer 3: inversion, uniqueness and the Fourier bridge

### 3.1 Inversion by Laurent coefficients and uniqueness

Prove `eq_circleLaurentCoeff_neg`: for any `r > 0` such that the circle `‖z‖ = r` lies in
`zROC x`, `x n = TauCeti.circleLaurentCoeff (bilateralZTransform x) 0 r (−n)`. Prove the explicit
contour-integral inversion formula `eq_circleIntegral` (Oppenheim–Schafer §3.3, Eq. (3.36),
p. 116): `x n = (2πi)⁻¹ ∮_{‖z‖ = r} X(z) z^(n−1) dz` (written with Mathlib's `circleIntegral`),
and note that the integral is independent of `r` in `zROC x` (and, by Cauchy's theorem, agrees with
the integral over any positively oriented simple closed contour in `interior (zROC x)` winding once
around `0`). Prove `eq_of_bilateralZTransform_eqOn`: two sequences whose transforms agree on one
circle in both regions of convergence are equal, together with the unilateral corollary
`eq_of_unilateralZTransform_eqOn`. Prove that the region of convergence may be replaced by any
circle in it.

*Needs:* 1.3; Tau Ceti `TauCeti.circleLaurentCoeff`, `TauCeti.HasLaurentSeriesOnAnnulus.coeff_unique`;
Mathlib `circleIntegral`.

**Checks.**
- For `X(z) = z/(z − a)` on `‖z‖ = r > ‖a‖`, the coefficient of order `−n` is `aⁿ` for `n ≥ 0` and
  `0` for `n < 0`; on `‖z‖ = r < ‖a‖` it is the anticausal sequence of 1.4.
- The zero transform on a circle gives the zero sequence.

### 3.2 Inversion by residues

Prove `eq_sum_residue` (Oppenheim–Schafer §3.3, Eq. (3.36), p. 116, for the underlying contour integral): if the circle `‖z‖ = r` lies in
`zROC x`, `F : ℂ → ℂ` agrees with `bilateralZTransform x` on `‖z‖ = r`, and `z ↦ F(z) z^(n−1)` is
meromorphic on the closed disc of radius `r` with all poles (points where `meromorphicOrderAt` is
strictly negative) in a finite set `S` inside the open disc, then `x n` is the sum over `s ∈ S` of
`TauCeti.Contour.residue` of `F(z) z^(n−1)` at `s`. Prove the formula for the residue at a pole of
order `m`, and the inversion of causal rational transforms for `n ≥ 0` by residues inside the
circle, together with the residue at infinity for `n < 0`.

*Needs:* 3.1; Tau Ceti `TauCeti.Contour.residue`,
`TauCeti.Contour.classicalResidueTheorem_circle_of_meromorphicOrderAt_neg`; Mathlib
`circleIntegral`, `meromorphicOrderAt`.

**Checks.**
- For `X(z) = z/(z − a)`, `‖a‖ < r`, and `n ≥ 0`, taking `F(z) = z/(z − a)` gives residue `aⁿ` at
  `a` (whereas the total `tsum` is `0` on `0 < ‖z‖ ≤ ‖a‖` and not meromorphic across `‖z‖ = ‖a‖`).
- For `n = 0` the integrand is `F(z)/z`. For the unit step, `F(z)/z = 1/(z − 1)` has a single
  pole at `z = 1` with residue `1` and no pole at `0`, so `x 0 = 1`.
- Using `meromorphicOrderAt < 0` rather than `≠ 0` handles the zero sequence (`F = 0`, `S = ∅`,
  order `⊤`) and holomorphic zeros such as `z − 2` (order `1`, `S = ∅`).

### 3.3 The Fourier bridge and Parseval's identity

Prove `eq_fourierCoeff_comp_toCircle` (Oppenheim–Schafer §3.1, p. 100): if the unit
circle lies in `zROC x`, then `x n` is the `(−n)`-th Fourier coefficient of `θ ↦ X(e^{iθ})` on
`AddCircle (2π)`, so that `X(e^{iθ})` is the discrete-time Fourier transform of `x`. Prove
`hasSum_parseval` on a circle of radius `r` in `zROC x`, and the polarization form for two
sequences.

*Needs:* 3.1; Mathlib `fourierCoeff`, `hasSum_sq_fourierCoeff`, `AddCircle.toCircle`.

**Checks.**
- For `x = δ₀`, both sides of Parseval are `1`.
- For `x n = aⁿ u(n)` with `‖a‖ < 1` and `r = 1`, `∑ ‖a‖^(2n) = 1/(1 − ‖a‖²)`.
- The index is `−n`: for `x = δ₁`, `X(e^{iθ}) = e^{−iθ}`, whose Fourier coefficient of order `−1`
  is `1`.

## Layer 4: rational transforms, difference equations and stability

### 4.1 Rational transforms and partial fractions

Prove `exists_hasZTransform_rational`: for proper rational functions `B(z)/A(z)` (`A ≠ 0`,
`B.natDegree ≤ A.natDegree`), there is a causal sequence `x : ℕ → ℂ` whose unilateral transform is
`B(z)/A(z)` on the exterior of the disc through the outermost root of `A`. Prove
`exists_hasZTransform_rational_bilateral`: for any rational function `B(z)/A(z)` (`A ≠ 0`,
possibly improper), Euclidean division `B = Q A + R` yields a sequence `x : ℤ → ℂ` vanishing for
`n < −N` (with `Q` represented by shifted impulses at nonpositive indices) whose bilateral transform
is `B(z)/A(z)` on the same exterior. Prove the partial-fraction expansion of `X(z)/z = B(z)/(z A(z))`
over the roots of `A` (including any polynomial part when `B/A` is improper) and the corresponding
inverse transforms (Oppenheim–Schafer §3.3.2, pp. 117–121): a simple-pole term `c/(z − a)` in
`X(z)/z` contributes `c z/(z − a)` to `X(z)` and `c aⁿ u(n)` to `x(n)`; a pole term `c/(z − a)ᵐ`
(`m ≥ 1`) in `X(z)/z` contributes `c z/(z − a)ᵐ` to `X(z)` and
`c (n choose (m − 1)) a^(n − m + 1) u(n)` (zero for `n < m − 1`); complex conjugate poles
contribute `rⁿ cos(ωn)` and `rⁿ sin(ωn)`. Note that expanding `X(z) = B(z)/A(z)` directly shifts
each causal inverse by one step (`c/(z − a)` in `X(z)` inverts to `c a^(n − 1) u(n − 1)`).

*Needs:* 1.4, 3.2; Tau Ceti `TauCeti.Algebra.Polynomial.PartialFractions`; Mathlib
`Polynomial.roots`, `Polynomial.IsRoot`.

**Checks.**
- Properness is needed for causality: `B = X`, `A = 1` gives `X(z) = z`, which does not tend to a
  finite limit as `z → ∞` and is the bilateral transform of `δ₋₁`.
- `X(z)/z = 1/((z − 1)(z − 2)) = 1/(z − 2) − 1/(z − 1)`, so `X(z) = z/(z − 2) − z/(z − 1)` inverts
  to `(2ⁿ − 1) u(n)`.
- `X(z) = 1/(z − 2)` has `x 0 = 0`, `x 1 = 1`, `x n = 2^(n − 1) u(n − 1)` (not `2ⁿ u(n)`).
- `z/(z − a)²` (`X(z)/z = 1/(z − a)²`) inverts to `n a^(n − 1) u(n)`.

### 4.2 Linear difference equations

Define `SatisfiesRecurrence d a g x` with `a 0 ≠ 0`:
`∑_{j=0}^{d} a_j x(n + d − j) = g(n + d)` for all `n`. Prove `unilateralZTransform_recurrence`
(Oppenheim–Schafer §3.6, pp. 135–137):
`(∑_{j=0}^{d} a_j z^(−j)) X(z) = G(z) − ∑_{j=0}^{d−1} g(j) z^(−j) + ∑_{j=0}^{d−1} ∑_{k=0}^{j} a_k x(j − k) z^(−j)`,
so the transform of a solution is rational in the transform of the forcing and the initial data
`x 0, …, x (d − 1)` (the hypothesis `a 0 ≠ 0` is kept as the natural recurrence setting, though
the algebraic identity itself does not divide by `a 0`). Prove existence and uniqueness of the solution for given initial data
(using `a 0 ≠ 0` to solve for `x (n + d)`), its agreement with Mathlib's `LinearRecurrence.mkSol`,
and the closed form of the solution through 4.1. Prove the impulse response of the recursion and
that it is causal.

*Needs:* 2.1, 4.1; Mathlib `LinearRecurrence`, `LinearRecurrence.mkSol`.

**Checks.**
- The Fibonacci recursion `x (n + 2) = x (n + 1) + x n` with `x 0 = 0`, `x 1 = 1`, `g = 0` has
  transform `z/(z² − z − 1)`.
- `x (n + 1) = a x n + δ₀ (n + 1)` with `x 0 = 1` (`d = 1`, `g = δ₀`) satisfies
  `(1 − a z⁻¹) X(z) = 1 − 1 + 1 = 1`, giving `X(z) = z/(z − a)` and `x n = aⁿ`.
- With `d = 1`, `a 0 = 1`, `a 1 = 0`, `x = 0`, `g = δ₀`, `z = 2`, the subtracted term `g(0) = 1`
  cancels `G(2) = 1`, giving `0 = 0`.

### 4.3 Transfer functions of state-space systems

For `A : Matrix ι ι ℂ`, `B`, `C`, `D` of compatible sizes with `ι` finite, define
`stateSpaceTransfer A B C D z = C (z • 1 − A)⁻¹ B + D`, a matrix of rational functions. Prove
that its entries are rational with denominator dividing `det (z • 1 − A) = A.charpoly.eval z`, that
the poles are eigenvalues of `A`, and prove `stateSpaceTransfer_eq_tsum`: for
`spectralRadius ℂ A < ‖z‖₊`, `stateSpaceTransfer A B C D z = D + ∑' k : ℕ, z^(−(k + 1)) • (C Aᵏ B)`,
where `C Aᵏ B` are the Markov parameters. Prove that a recursion of 4.2 is realized by its
companion matrix, with the same transfer function.

*Needs:* 4.1, 4.2; Mathlib `Matrix.charmatrix`, `Matrix.charpoly`, `Matrix.eval_charpoly`,
`Matrix.inv_def`, `spectralRadius`.

**Checks.**
- For `A = (a)`, `B = C = (1)`, `D = 0`, `H(z) = 1/(z − a)`, the transform of `a^(n − 1) u(n − 1)`.
- `D` is the value of `H` at `∞`.

### 4.4 Bounded-input bounded-output stability

Define `IsBIBOStable h` as in `Suggested.lean`. Prove that `IsBIBOStable h` iff `n ↦ ‖h n‖` is
summable, by the criterion of SamplingAndDiscreteFourierAnalysis §4.1. Prove
`isBIBOStable_iff_poles_in_unitDisc`: a causal sequence whose transform is `B(z)/A(z)` outside the
disc through the outermost root of `A` is BIBO stable iff, when `B ≠ 0`, every root of `A` whose
multiplicity in `A` strictly exceeds its multiplicity in `B` lies in `‖z‖ < 1`. Prove that for a state-space realization `(A, B, C, D)` with `(A, B)` controllable and `(A, C)`
observable in the sense of LinearSystemsAndControl §§1.1 and 2.1 (`IsControllable`,
`IsObservable`), BIBO stability of the realization — meaning `IsBIBOStable` of every entry of the
Markov-parameter sequence of 4.3 — is equivalent to complex Schur stability of `A`, in the sense
of `IsSchurStableComplex` defined in LinearSystemsAndControl §5.6.

*Needs:* 2.3, 4.1, 4.3, SamplingAndDiscreteFourierAnalysis §4.1, LinearSystemsAndControl §§1.1, 2.1 and 5.6;
Mathlib `summable_geometric_of_lt_one`, `Polynomial.rootMultiplicity`, `analyticOrderNatAt`.

**Checks.**
- `z/(z − 1/2)` is stable; `z/(z − 1)` is not, since the unit step is not absolutely summable.
- Zero numerator: for `B = 0`, `A = X − 2`, `x = 0`, the system is BIBO stable even though `A`
  has root `2`.
- Cancellation matters: `(z − 2)/((z − 2)(z − 1/2))` is stable although `A` has the root `2`.
- `z/(z + 1)` has a pole on the unit circle and is not stable.

### 4.5 The Jury stability table

The table form of the unit-circle test is Jury (1964), §3.9, pp. 97–99, eqs. (3.76)–(3.78),
building on Rouché, Cohn and Marden (as Jury names them there). Using `IsSchurStablePoly`,
`conjReciprocal` and `schurCohnReduce` from RouthHurwitzAndStablePolynomials §§4.1 and 4.2, adopt
Jury's constant-first indexing. For a real polynomial of degree `n ≥ 1`,
`F(z) = a_0 + a_1 z + ⋯ + a_n z^n` with `a_n > 0` (eq. (3.76)), the table (3.77) has row 1
`(a_0, a_1, …, a_n)` (columns `z^0, …, z^n`) and row 2 the reverse `(a_n, …, a_0)`. From an odd
row of length `N + 1` with entries `r_0, …, r_N`, the next odd row has length `N` and entries
`b_k = det !![r_0, r_(N−k); r_N, r_k] = r_0 r_k − r_N r_(N−k)` for `0 ≤ k < N` (so
`b_k = det !![a_0, a_(n−k); a_n, a_k]` from row 1), and the following even row is that row
reversed. For `n ≥ 2`, the table ends at row `2n − 3`, which has three entries `(r_0, r_1, r_2)`; the middle
entry `r_1` is not used (p. 99). Optional division of an odd row by its first entry is not part
of (3.77).

Prove that each odd row is, up to global sign and reversing, the coefficient vector of
`schurCohnReduce` applied to the polynomial of the previous odd row, so the absolute-value
comparisons below are the Schur–Cohn conditions. Prove the Jury criterion (3.78): for `n ≥ 1`
and `a_n > 0`, every root of `F` lies in `‖z‖ < 1` iff `F(1) > 0`, `(−1)ⁿ F(−1) > 0`,
`|a_0| < a_n`, and, on each later odd row, `|first| > |last|` (`|b_0| > |b_(n−1)|`,
`|c_0| > |c_(n−2)|`, …, and `|r_0| > |r_2|` on row `2n − 3`). For `n ≥ 2`, there are `n − 1` such first-versus-last inequalities, counting `|a_0| < a_n` (for
`n = 1`, no table rows are formed and `F(1) > 0`, `−F(−1) > 0` already reduce to `|a_0| < a_1`). The root-counting products `P_k` in (3.79)–(3.80) (p. 99,
valid when none of the preceding constraints becomes equal) and the singular cases of Appendix 2
(p. 128) are not targets. Nonzero constants (`n = 0`) are Schur
stable vacuously as a separate base case; `F = 0` is not Schur stable.

Prove `isSchurStablePoly_quadratic_iff`, `isSchurStablePoly_cubic_iff` and
`isSchurStablePoly_quartic_iff` as the cases `n = 2, 3, 4` of (3.77)–(3.78) (the book does not
isolate these coefficient lists). For the monic quartic `X⁴ + a X³ + b X² + c X + d`, row 3 is
`(b_0, b_1, b_2, b_3) = (1 − d², a − c d, b(1 − d), c − a d)` up to the global sign of Jury's
constant-first 2×2 determinants, and row 5 has `c_0 = b_0² − b_3²`, `c_2 = b_0 b_2 − b_3 b_1`;
the tests `|b_3| < |b_0|` and `|c_2| < |c_0|` are `|b_0| > |b_3|` and `|c_0| > |c_2|`.

*Needs:* RouthHurwitzAndStablePolynomials §§4.1 and 4.2; Mathlib `Polynomial.reverse`,
`Polynomial.map`, `Matrix.det_fin_two`.

**Checks.**
- Degree two: `X² − 1/4` is Schur stable (`|c| = 1/4 < 1` and `|b| = 0 < 1 + c`); `X² − 1` has
  `|c| = 1`, not `< 1`, and is not Schur stable. For `n = 2` the table is rows 1–2 only; the
  only first-versus-last inequality is `|a_0| < a_2`.
- Degree one: `X − 2` is not Schur stable, and `|a_0| = 2 > 1 = a_n`.
- Degree three, Jury (1964) eq. (3.81): `F(z) = 3 − 2z − (3/2) z² + z³` has `F(−1) > 0`, so
  `(−1)³ F(−1) > 0` fails and the polynomial is not Schur stable.
- Degree zero: `p = 1` is Schur stable (no roots) even though `|a_0| < a_n` is `1 < 1`; `p = 0`
  is not Schur stable.

## Layer 5: the two-dimensional Z-transform

### 5.1 Definitions

Define `Has2DZTransform`, `bilateral2DZTransform`, `zROC2D` and `zeroExtend2D`
(Poularikas §8.1.1). Prove the API as in
1.1: the value at a point of convergence, uniqueness of the value, linearity, and the
characterization of the first-quadrant transform as a sum over `ℕ × ℕ`.

*Needs:* 1.1; Mathlib `Summable`, `tsum_prod'`.

**Checks.**
- The two-dimensional impulse `δ₀₀` has transform `1` for `z₁ ≠ 0`, `z₂ ≠ 0`.
- The conjuncts `z.1 ≠ 0` and `z.2 ≠ 0` are needed, as in 1.1.

### 5.2 Reinhardt domains and logarithmic convexity

Prove `mem_zROC2D_iff_norm`: `zROC2D x` is invariant under `(z₁, z₂) ↦ (e^{iθ₁} z₁, e^{iθ₂} z₂)`
(Reinhardt symmetry in `(ℂ \ {0})²`), which is the absolute-convergence definition of the ROC in
Poularikas §8.1.3. Prove `logConvex_zROC2D`: if `z` and `w` lie in `zROC2D x`,
so does every `v` with `log ‖vᵢ‖ = t log ‖zᵢ‖ + (1 − t) log ‖wᵢ‖` (Hölder on the absolutely
summable terms; not a named Poularikas theorem). Poularikas §8.1.3 records that if
`(z_{01}, z_{02})` lies in the ROC of a first-quadrant sequence, so does every `(z₁, z₂)` with
`‖z₁‖ ≥ ‖z_{01}‖` and `‖z₂‖ ≥ ‖z_{02}‖`. Prove that for a first-quadrant sequence, the interior in
`ℂ²` of the set where the delay power series `∑ x(n₁, n₂) w₁^n₁ w₂^n₂` converges absolutely is a
complete Reinhardt domain, and that its points with both coordinates nonzero equal the image of
`interior (zROC2D x)` under `(z₁, z₂) ↦ (z₁⁻¹, z₂⁻¹)`. Describe the
regions of separable sequences as products of annuli (Poularikas Table 8.1, item 3). Wedge- and
half-plane supports (Poularikas §§8.1.5–8.1.6, after Dudgeon–Mersereau) are out of scope.

*Needs:* 1.2, 5.1; Mathlib `convexOn_exp`, `NNReal`.

**Checks.**
- For `x (n₁, n₂) = a^n₁ b^n₂` on the first quadrant, `interior (zROC2D x)` is `‖a‖ < ‖z₁‖` and
  `‖b‖ < ‖z₂‖` (Poularikas Example 8.1).
- The set `1 < ‖z₁‖ ‖z₂‖` is log-convex and is `interior (zROC2D x)` for a sequence supported on
  the diagonal `n₁ = n₂ ≥ 0` with value `1` (Poularikas Example 8.2).
- The set `‖z₁‖ < 1` or `‖z₂‖ < 1` is a Reinhardt domain that is not log-convex, so it is not a
  region of convergence.

### 5.3 Holomorphy and the two-variable Laurent expansion

Prove `analyticOnNhd_bilateral2DZTransform`: the transform is holomorphic, as a function of two
complex variables, on `interior (zROC2D x)`. Prove `existsUnique_laurent2D`: every function
holomorphic on an open product of concentric annuli `r₁ < ‖z₁‖ < R₁`, `r₂ < ‖z₂‖ < R₂`
(`0 ≤ rᵢ`, `Rᵢ : ℝ≥0∞` with `rᵢ < Rᵢ`, allowing `Rᵢ = ⊤` for unbounded exteriors) has a unique
convergent two-variable Laurent expansion there, which no library states, and deduce uniqueness of
the coefficients of a 2D Z-transform on `interior (zROC2D x)` (on an unbounded product, by this
statement with `Rᵢ = ⊤`, or equivalently by restriction to every finite sub-annulus).

*Needs:* 1.3, 5.2; Tau Ceti `TauCeti.Analysis.Complex.CauchyIntegralPolydisc`.

**Checks.**
- The transform of `δ₁₀` is `z₁⁻¹`, holomorphic on `z₁ ≠ 0`.
- Boundary points are excluded from holomorphy: putting `x (n₁, 0) = 1 / (n₁ + 1)²` (`n₁ ≥ 0`) and
  `0` for `n₂ ≠ 0` gives `(1, 1) ∈ zROC2D x`, where the total transform is discontinuous.
- Osgood's lemma reduces separate holomorphy to joint holomorphy; the transform is separately
  holomorphic on `interior (zROC2D x)` by 1.3 in each variable.

## Layer 6: two-dimensional rules, inversion and Parseval

### 6.1 Linearity, shifts and separable products

Prove `bilateral2DZTransform_separable`, `has2DZTransform_shift`, modulation by `a₁^n₁ a₂^n₂`, and
reversal in each variable (Poularikas Table 8.1, items 1, 3, 4, 6 and 8).

*Needs:* 2.1, 5.1, 5.2; Mathlib `Summable.mul_of_nonneg`.

**Checks.**
- The product of two unit steps has transform `z₁/(z₁ − 1) · z₂/(z₂ − 1)` for `‖z₁‖ > 1`,
  `‖z₂‖ > 1`.
- A shift by `(1, 0)` multiplies by `z₁⁻¹`.

### 6.2 The two-dimensional convolution theorem

Prove `has2DZTransform_addRingConvolution`, with the existence of the convolution on `ℤ × ℤ`, and
the first-quadrant form (Poularikas Table 8.1, item 2).

*Needs:* 2.3, 5.1, 6.1; Mathlib `DiscreteConvolution.addRingConvolution`.

**Checks.**
- Convolution with `δ_(k₁,k₂)` is the shift, in agreement with 6.1.

### 6.3 Inversion, uniqueness and Parseval

Prove `eq_contourIntegral2D`: on a torus `‖z₁‖ = r₁`, `‖z₂‖ = r₂` in `zROC2D x`,
`x n = (2πi)⁻² ∮∮ X(z₁, z₂) z₁^(n₁−1) z₂^(n₂−1) dz₁ dz₂` (Poularikas §8.3.1). Prove uniqueness.
Prove `hasSum_parseval2D` on the unit torus when it lies in `zROC2D x`, and the form on a general
torus in `zROC2D x` (Poularikas Table 8.1, item 10).

*Needs:* 3.1, 3.3, 5.3; Mathlib `circleIntegral`.

**Checks.**
- For `δ₀₀` both sides of the inversion formula are `1`.
- The exponent is `nᵢ − 1`: for `δ₁₀`, `n = (1, 0)`, the integrand is `z₁⁻¹ · z₁^0 · z₂⁻¹`, and
  the residue `1` in each variable gives `x (1, 0) = 1`. With the exponent `nᵢ` instead, the
  integrand would be `z₁⁻¹ · z₁¹ · z₂⁰ = 1`, whose double contour integral is `0`.

## Layer 7: two-dimensional rational transforms and stability

### 7.1 Rational transforms, quarter-plane recursions and nonessential singularities

For polynomials `B`, `A` in the delay variables with `A(0, 0) ≠ 0`, prove that `B/A` is the
transform of a first-quadrant sequence on a sufficiently large exterior bidisc `‖z₁‖ > R`,
`‖z₂‖ > R`, obtained from the expansion of `1/A` as a power series in the delay variables. Define
first-quadrant quarter-plane constant-coefficient linear recursions
`∑_{k₁=0}^{M₁} ∑_{k₂=0}^{M₂} a_(k₁,k₂) x(n₁ − k₁, n₂ − k₂) = ∑_{j₁=0}^{N₁} ∑_{j₂=0}^{N₂} b_(j₁,j₂) u(n₁ − j₁, n₂ − j₂)`
for `(n₁, n₂) ∈ ℕ × ℕ` with `a_(0,0) ≠ 0`; prove that with zero (or finitely supported) boundary
data outside the first quadrant and finitely supported forcing `u` (or, more generally,
first-quadrant forcing `u` with rational 2D Z-transform), every solution has a rational 2D
Z-transform `(B(w₁, w₂) U(z₁, z₂) + I(w₁, w₂)) / A(w₁, w₂)` on a sufficiently large exterior
bidisc, where `A(0, 0) = a_(0,0) ≠ 0` and `I` is a polynomial determined by the boundary data
(Poularikas §8.4: `H = B/A` for a first-quadrant recursive filter).
Define a nonessential singularity of the second kind: a point where `A` and `B` both vanish and
which is not removable. Prove that such a singularity on the unit torus can coexist with a
square-summable impulse response (Jury 1978, eqs. (13)–(14); not in Poularikas §8.4).

*Needs:* 4.1, 5.3, 6.1; Mathlib `MvPolynomial`, `MvPolynomial.eval`.

**Checks.**
- `A = 1 − w₁ − w₂` has `A(0, 0) = 1`, and the impulse response is the binomial sequence
  `(n₁ + n₂ choose n₁)`.
- `A = 1 − (1/2) w₁ − (1/2) w₂` vanishes at `(1, 1)`, on the unit torus.

### 7.2 Bounded-input bounded-output stability: Shanks, Huang, Strintzis–DeCarlo and Goodman

Layers 5–6 use Poularikas (1999), Chapter 8, §§8.1–8.4 (definition, ROC, operational table,
inversion, system function). The locators in this section are to Jury's 1978 survey (UCB/ERL M78/7,
the technical-report version of the Proceedings of the IEEE article), which writes first-quadrant filters in
the generating-function convention `G(z₁, z₂) = P/Q` with `P = ∑ p(k,ℓ) z₁ᵏ z₂^ℓ` and `Q(0,0) = 1`
(eqs. (8)–(10), memo pp. 11–12). That `Q` is this roadmap's delay polynomial `A`. Poularikas
§§8.5.1.1–8.5.1.4 restates the same tests in the engineering convention `H = 1/A` with zeros
forbidden for `‖zᵢ‖ ≥ 1` (so `wᵢ = zᵢ⁻¹` converts them to this roadmap's `‖wᵢ‖ ≤ 1`). IEEE citations of Huang (1972), Shanks–Treitel–Justice (1972) and Goodman (1977) identify the
original published articles, while the equation locators below are to Jury (1978) UCB/ERL M78/7. Poularikas Thm 8.5.1.1 writes Shanks'
region with `or`; the statement proved here is Jury 1978, eq. (16) (no zeros in the closed unit
bidisc), not that `or`.

Define `Is2DBIBOStable`. Prove `summable_norm_iff_is2DBIBOStable`, the two-dimensional analogue of
SamplingAndDiscreteFourierAnalysis §4.1. Prove `is2DBIBOStable_iff_shanks`: a first-quadrant filter
`h` whose 2D Z-transform equals `B(z₁⁻¹, z₂⁻¹)/A(z₁⁻¹, z₂⁻¹)` on some exterior bidisc `‖z₁‖ > R`,
`‖z₂‖ > R`, with `A(0, 0) ≠ 0` and no common zero of `A` and `B` in the closed unit bidisc, is
BIBO stable iff `A` has no zero there (Jury 1978, eq. (16), memo p. 16, attributing the closed-bidisc
test to Shanks; eq. (12), memo p. 13, is the same statement before cancelling common factors). Show
that the no-common-zero hypothesis is needed (for example `B = A = 1 − w₁`, whose impulse response
`δ₀₀` is BIBO stable while `A(1, w₂) = 0`), and contrast BIBO (`ℓ¹`) stability with `ℓ²` stability
using Goodman (1977), as restated by Jury 1978, eqs. (13)–(14) and Table 1(d), memo pp. 13–15:
`G₂ = (1 − z₁)(1 − z₂)/(2 − z₁ − z₂)` has a nonessential singularity of the second kind at
`(1,1)` and is not BIBO, while square-summability of the impulse response does not imply BIBO.
Prove `huang_criterion`: in delay variables, `A ≠ 0` on the closed unit bidisc iff
`A(w₁, w₂) ≠ 0` for `‖w₁‖ = 1`, `‖w₂‖ ≤ 1` and `A(w₁, 0) ≠ 0` for `‖w₁‖ ≤ 1` (Huang 1972 as
restated by Jury 1978, eq. (17), memo pp. 16–17: `Q(z₁, 0) ≠ 0` for `|z₁| ≤ 1` and
`Q(z₁, z₂) ≠ 0` for `|z₁| = 1`, `|z₂| ≤ 1`; equivalently Poularikas Thm 8.5.1.3 in engineering
variables, taking the 1D slice at infinity, which is the face `w₂ = 0`, not `w₂ = 1`). Prove
`strintzis_decarlo_criterion`: `A ≠ 0` on the closed unit bidisc iff `A` has no zero on the
distinguished boundary `‖w₁‖ = ‖w₂‖ = 1`, `A(w₁, 1) ≠ 0` for `‖w₁‖ ≤ 1`, and `A(1, w₂) ≠ 0`
for `‖w₂‖ ≤ 1` (the case `a = b = 1` of Strintzis and of DeCarlo–Murray–Saeks, Jury 1978,
eqs. (18)–(19), memo pp. 17–18; Poularikas Thm 8.5.1.4). This slice test is not Goodman (1977). The hypothesis `A(0, 0) ≠ 0` in `huang_criterion` and
`strintzis_decarlo_criterion` is kept as the natural filter setting, though both equivalences
continue to hold without it.

*Needs:* 4.4, 6.3, 7.1, SamplingAndDiscreteFourierAnalysis §4.1; Mathlib `MvPolynomial`,
`Summable`.

**Checks.**
- `A = 1 − 2 w₁`, `B = 1` has first-quadrant impulse response `h(n₁, 0) = 2^n₁` (`n₁ ≥ 0`), which
  converges for `‖z₁‖ > 2` (not on `‖z₁‖ > 1`) and is unstable since `A(1/2, 0) = 0`.
- `A = 1 − (1/2) w₁ − (1/2) w₂` vanishes at `(1, 1)`, so the filter is not stable.
- `A = 1 − (1/4) w₁ − (1/4) w₂` has no zero in the closed unit bidisc, and the filter is stable.
- Cancellation: `B = A = 1 − w₁` has impulse response `δ₀₀` (BIBO stable) despite `A(1, w₂) = 0`.
- The separable filter with `A = (1 − a w₁)(1 − b w₂)` is stable iff `‖a‖ < 1` and `‖b‖ < 1`.
- Huang's 1D test is the face `w₂ = 0`: `A = 1 − 2 w₁` has `A(w₁, 0) = 1 − 2 w₁` vanishing at
  `w₁ = 1/2`.
- Goodman (1977) via Jury 1978, eq. (14): `A = 2 − w₁ − w₂`, `B = (1 − w₁)(1 − w₂)` has a
  nonessential singularity of the second kind at `(1,1)` and is not BIBO stable.

## Worked examples

- **The unit step and `n = 0`.** `F(z) = z/(z − 1)` agrees with `unilateralZTransform u` on
  `‖z‖ = 2`, and `F(z)/z = 1/(z − 1)` has a single pole at `z = 1` with residue `1`, so `x 0 = 1`.
  No residue at `0` occurs, because `F(z)/z` is holomorphic at `0`.
- **A rational inverse.** `X(z) = z/((z − 1)(z − 2))` for `‖z‖ > 2` inverts to `(2ⁿ − 1) u(n)`.
- **One formula, two sequences.** `z/(z − a)` is the transform of `aⁿ u(n)` for `‖z‖ > ‖a‖` and of
  the anticausal sequence of 1.4 for `0 < ‖z‖ < ‖a‖`.
- **Jury in degree two.** `X² + b X + c` is Schur stable iff `|c| < 1` and `|b| < 1 + c`; for
  `b = 0`, `c = −1/4` both hold, and for `c = 1` the first fails (n = 2 of (3.78)).
- **A stable and an unstable two-dimensional filter.** `1/(1 − (1/4) w₁ − (1/4) w₂)` is stable;
  `1/(1 − (1/2) w₁ − (1/2) w₂)` is not.
- **A nonessential singularity of the second kind.** A filter whose numerator and denominator
  vanish together at a point of the unit torus, with square-summable but not absolutely summable
  impulse response; Goodman (1977) as in Jury 1978, eqs. (13)–(14).

## Downstream consumers

- Discrete-time control and digital filter design use the rational transforms, the stability
  criterion 4.4 and the Jury table 4.5.
- SamplingAndDiscreteFourierAnalysis treats the DFT and convolution on `ℤ`; the Fourier bridge 3.3
  connects the Z-transform on the unit circle with its convolution theory on `ℤ`.
- AnalyticCombinatoricsSingularityAnalysis studies coefficient asymptotics of generating
  functions; the relation `P(z) = X(z⁻¹)` of 1.4 translates its statements to the engineering
  convention.
- Image and array processing use the two-dimensional stability tests of 7.2.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: the bilateral and unilateral transforms and their API (1.1), the regions of
convergence, their interiors and their radii (1.2), holomorphy and the Laurent series (1.3), the
elementary pairs and the relation with probability generating functions (1.4), the operational
rules (2.1–2.2), the convolution theorem (2.3), the initial- and final-value theorems (2.4),
inversion by Laurent coefficients and uniqueness (3.1), inversion by residues (3.2), the Fourier
bridge and Parseval (3.3), proper and bilateral rational transforms and partial fractions (4.1),
difference equations (4.2), transfer functions of state-space systems (4.3), BIBO stability of
causal rational filters (4.4), the Jury stability table and explicit degree 2–4 criteria (4.5), the
two-dimensional transform, its Reinhardt regions of convergence and the two-variable Laurent
expansion (5.1–5.3), the two-dimensional rules, inversion and Parseval (6.1–6.3), and
two-dimensional rational filters and the stability theorems of Shanks, Huang, Strintzis–DeCarlo
and Goodman (7.1–7.2).

**Not owned here.**
- The bounded-input bounded-output criterion on `ℤ` is
  [SamplingAndDiscreteFourierAnalysis](../SamplingAndDiscreteFourierAnalysis/README.md) §4.1, and
  the gain of a stable system is its §4.2. This roadmap uses §4.1 in 4.4 and proves the
  two-dimensional analogue in 7.2.
- Controllability, observability, and complex matrix Schur stability are
  [LinearSystemsAndControl](../LinearSystemsAndControl/README.md) §§1.1, 2.1, and 5.6
  (`IsControllable`, `IsObservable`, `IsSchurStableComplex`), used in 4.4.
- Schur-stable complex polynomials (`IsSchurStablePoly`), the conjugate reciprocal
  (`conjReciprocal`), and the Schur–Cohn reduction (`schurCohnReduce`,
  `isSchurStablePoly_iff_schurCohnReduce`) are owned by RouthHurwitzAndStablePolynomials
  §§4.1 and 4.2; 4.5 builds the Jury table of Jury (1964) §3.9 on top of them.
- Wedge- and half-plane regions of convergence (Poularikas §§8.1.5–8.1.6, after Dudgeon–Mersereau)
  are not owned here.
- Rationality of generating series of linear systems is
  [MinimalRealizationsOfLinearSystems](../MinimalRealizationsOfLinearSystems/README.md) §3.4; the
  transfer functions as rational functions and their poles are owned here (4.3).
- Probability generating functions are Tau Ceti's `TauCeti.Probability.pgf`
  (`∫ ω, t ^ X ω ∂μ` for `ℕ`-valued `X`); 1.4 states only the relation with the sequence transform.
- The Laplace transform is
  [LaplaceTransformConditionalConvergenceAndAbscissae](../LaplaceTransformConditionalConvergenceAndAbscissae/README.md).
  The continuous-time stability tests (Routh–Hurwitz) are outside this roadmap.

## Exact supplier contracts

### From Mathlib

- `Summable`, `tsum`, `Summable.tsum_add`, `Equiv.tsum_eq`: summability over `ℤ` (1.1, 2.1).
- `FormalMultilinearSeries.radius`, `FormalMultilinearSeries.ofScalars`,
  `FormalMultilinearSeries.radius_inv_eq_limsup`: radii of convergence (1.2).
- `hasSum_geometric_of_lt_one`, `summable_geometric_of_lt_one`: geometric series (1.2, 1.4, 4.4).
- `DiscreteConvolution.addRingConvolution`, `DiscreteConvolution.AddConvolutionExists`:
  convolution on `ℤ` and on `ℤ × ℤ` (2.3, 6.2).
- `circleIntegral`, `meromorphicOrderAt`: inversion integrals and poles (3.1, 3.2, 6.3).
- `fourierCoeff`, `hasSum_sq_fourierCoeff`, `AddCircle.toCircle`: Fourier coefficients on
  `AddCircle (2π)` (3.3).
- `Polynomial.reverse`, `Polynomial.map`, `Polynomial.roots`, `Polynomial.rootMultiplicity`,
  `analyticOrderNatAt`: polynomials and multiplicities (4.1, 4.4, 4.5).
- `LinearRecurrence`, `LinearRecurrence.mkSol`: linear recurrences (4.2).
- `Matrix.eval_charpoly`, `spectralRadius`: state-space transfer functions (4.3).
- `MvPolynomial`, `MvPolynomial.eval`: polynomials in two variables (7.1, 7.2).

### From Tau Ceti

- `TauCeti.circleLaurentCoeff`: Laurent coefficients on a circle (3.1).
- `TauCeti.HasLaurentSeriesOnAnnulus`, `TauCeti.HasLaurentSeriesOnAnnulus.coeff_unique`: Laurent
  expansions on annuli (1.3, 3.1).
- `TauCeti.Contour.residue`,
  `TauCeti.Contour.classicalResidueTheorem_circle_of_meromorphicOrderAt_neg`: residues (3.2).
- `DiscreteConvolution.addConvolutionExists_of_memℓp`,
  `DiscreteConvolution.enorm_addConvolution_le`: convolution of summable sequences (2.3).
- `TauCeti.Probability.pgf`: probability generating functions (1.4).
- `TauCeti.Analysis.Complex.CauchyIntegralPolydisc`: iterated Cauchy formula on polydiscs (5.3).

### From [SamplingAndDiscreteFourierAnalysis](../SamplingAndDiscreteFourierAnalysis/README.md)

- §4.1: `summable_norm_iff_bounded_convolution`, BIBO stability on `ℤ` is absolute summability
  (4.4, and the model for 7.2).

### From [LinearSystemsAndControl](../LinearSystemsAndControl/README.md)

- §1.1, §2.1: `IsControllable` and `IsObservable` (4.4).
- §5.6: `IsSchurStableComplex`, `isSchurStableComplex_iff_spectralRadius_lt_one` and
  `isSchurStable_iff_isSchurStableComplex_map` (4.4).

### From TauCetiRoadmap.RouthHurwitzAndStablePolynomials

- §§4.1 and 4.2: `IsSchurStablePoly`, `conjReciprocal`, `schurCohnReduce`, and
  `isSchurStablePoly_iff_schurCohnReduce` (4.5).

## Prior formalization

- **HOL Light formalization of the unilateral Z-transform** (Siddique, Mahmoud and Tahar,
  [ITP 2014](https://doi.org/10.1007/978-3-319-08970-6_31) and
  [*Journal of Applied Logics* 2018](https://www.collegepublications.co.uk/downloads/ifcolog00024.pdf),
  cited in *References* below): formalizes the one-dimensional unilateral Z-transform on `ℕ → ℂ`
  in HOL Light, proves its operational properties (linearity, time shifting, scaling, complex
  translation, initial-value theorem) and linear constant-coefficient difference equations, and
  proves uniqueness of the unilateral Z-transform on exterior regions of circles, with
  applications to IIR digital filters and a switched-capacitor DC–DC voltage doubler. This roadmap
  covers the full bilateral and unilateral one-dimensional theory in Lean/Mathlib together with
  residue inversion, the Jury stability table, and the two-dimensional theory.

## References

Locators above are to Oppenheim–Schafer Chapter 3, Jury (1964) §3.9, Poularikas Chapter 8, and
Jury UCB/ERL M78/7; the IEEE articles below are the original publications of the two-dimensional
stability tests.

- A. V. Oppenheim and R. W. Schafer, *Discrete-Time Signal Processing*, 3rd ed., Pearson, 2010,
  Chapter 3.
- E. I. Jury, *Theory and Application of the z-Transform Method*, Wiley, 1964, §3.9, pp. 97–99,
  eqs. (3.76)–(3.78).
- A. D. Poularikas (ed.), *The Handbook of Formulas and Tables for Signal Processing*, CRC Press,
  1999, Chapter 8 (Two-Dimensional Z-Transform), §§8.1–8.4 and §§8.5.1.1–8.5.1.4
  (ISBN 0-8493-8579-2).
- E. I. Jury, *Stability of multidimensional scalar and matrix polynomials*, Proceedings of the
  IEEE 66 (1978), 1018–1047; open technical-report copy UCB/ERL M78/7,
  [PDF](https://www2.eecs.berkeley.edu/Pubs/TechRpts/1978/Archive/ERL-m-78-7.pdf)
  (memo page numbers used in §7.2).
- J. L. Shanks, S. Treitel and J. H. Justice, *Stability and synthesis of two-dimensional
  recursive filters*, IEEE Transactions on Audio and Electroacoustics 20 (1972), 115–128,
  [doi:10.1109/TAU.1972.1162358](https://doi.org/10.1109/TAU.1972.1162358).
- T. S. Huang, *Stability of two-dimensional recursive filters*, IEEE Transactions on Audio and
  Electroacoustics 20 (1972), 158–163,
  [doi:10.1109/TAU.1972.1162364](https://doi.org/10.1109/TAU.1972.1162364).
- D. Goodman, *Some stability properties of two-dimensional linear shift-invariant digital
  filters*, IEEE Transactions on Circuits and Systems 24 (1977), 201–208,
  [doi:10.1109/TCS.1977.1084322](https://doi.org/10.1109/TCS.1977.1084322).
- M. G. Strintzis, *Tests of stability of multidimensional filters*, IEEE Transactions on
  Circuits and Systems 24 (1977), 432–437.
- R. A. DeCarlo, J. Murray and R. Saeks, *Multivariable Nyquist theory*, International Journal of
  Control 25 (1977), 657–675.
- U. Siddique, M. Y. Mahmoud and S. Tahar, *On the Formalization of Z-Transform in HOL*, in
  *Interactive Theorem Proving (ITP 2014)*, Lecture Notes in Computer Science 8558, Springer, 2014,
  483–498, [doi:10.1007/978-3-319-08970-6_31](https://doi.org/10.1007/978-3-319-08970-6_31).
- U. Siddique, M. Y. Mahmoud and S. Tahar, *Formal Analysis of Discrete-Time Systems using
  z-Transform*, Journal of Applied Logics — IFCoLog Journal of Logics and their Applications 5(4)
  (2018), 875–906, [PDF](https://www.collegepublications.co.uk/downloads/ifcolog00024.pdf).
