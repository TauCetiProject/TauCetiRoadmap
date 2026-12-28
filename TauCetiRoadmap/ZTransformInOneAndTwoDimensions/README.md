# Roadmap: Integral Transforms: The Z-Transform in One and Two Dimensions

**Summary.** This roadmap builds the Z-transform of discrete-time sequences in the engineering
convention `X(z) = ∑ x(n) z^(−n)`, in one dimension and in two. The bilateral transform of a
sequence `x : ℤ → ℂ` is defined through the predicate `HasZTransform x z w`: `z ≠ 0`, the family
`n ↦ x(n) z^(−n)` is summable, and its sum is `w`. The unilateral transform of a sequence on `ℕ` is
the bilateral transform of its extension by zero. Convergence depends only on `‖z‖`, so the region
of convergence of a bilateral transform is an annulus `R₋ < ‖z‖ < R₊`, with both radii in `ℝ≥0∞`,
and that of a unilateral transform is the exterior of a disc. The transform is holomorphic on its
region of convergence, where it is the Laurent series `∑ x(−k) z^k`. The roadmap proves the
elementary pairs, the operational rules (linearity, shifts, modulation, time reversal,
multiplication by `n`, accumulation, finite differences), the convolution theorem on `ℤ` and on
`ℕ`, and the initial- and final-value theorems. It inverts the transform by Laurent coefficients on
any circle in the region of convergence, deduces uniqueness, inverts rational and meromorphic
transforms by residues, and identifies the transform on the unit circle with the discrete-time
Fourier transform, with Parseval's identity on circles in the region of convergence.

For rational transforms it proves the partial-fraction expansion and the inversion of rational
transforms, the solution of linear constant-coefficient difference equations, and the transfer
function `C (zI − A)⁻¹ B + D` of a state-space system with its poles. A causal rational filter is
bounded-input bounded-output stable exactly when its poles lie in the open unit disc. The roadmap
proves the Schur–Cohn reduction for complex polynomials and derives from it the Jury table, with
the explicit Jury criteria in degrees two, three and four.

In two dimensions the transform of `x : ℤ × ℤ → ℂ` is `∑∑ x(n₁, n₂) z₁^(−n₁) z₂^(−n₂)`. Its region
of convergence is a Reinhardt domain whose image under `(z₁, z₂) ↦ (log ‖z₁‖, log ‖z₂‖)` is convex;
the transform is holomorphic there and is a two-variable Laurent series. The roadmap proves the
two-dimensional operational rules, the convolution theorem, inversion by the integral over a torus
in the region of convergence, uniqueness, and Parseval's identity on the unit torus. For
first-quadrant rational filters it treats quarter-plane recursions and nonessential singularities
of the second kind, proves that bounded-input bounded-output stability is absolute summability of
the impulse response, and proves Shanks' theorem with the refinements of Huang and of Goodman.

The roadmap follows Oppenheim and Schafer for the one-dimensional theory, Jury for the stability
table, and Dudgeon and Mersereau for the two-dimensional theory; prior formalizations of the
unilateral one-dimensional Z-transform, its operational properties and its uniqueness in HOL Light
appear in Siddique, Mahmoud and Tahar (2014, 2018). It uses the Laurent coefficients
and annulus expansions of Tau Ceti, Tau Ceti's residues and the residue theorem on circles, and the
bounded-input bounded-output criterion of
[SamplingAndDiscreteFourierAnalysis](../SamplingAndDiscreteFourierAnalysis/README.md) §4.1.

## Conventions

- **Sign convention.** The Z-transform is `X(z) = ∑ x(n) z^(−n)`, the convention of signal
  processing and control. The unilateral transform of a causal sequence is then holomorphic at
  `∞`. The probability convention `∑ pₙ zⁿ` is the probability generating function; the relation
  between the two is a Check in 1.4.
- **Sequences.** Bilateral sequences are `x : ℤ → ℂ`. The extension by zero `zeroExtend x` of
  `x : ℕ → ℂ` is `x n` for `n ≥ 0` and `0` for `n < 0`, and the unilateral transform of `x` is the
  bilateral transform of `zeroExtend x`. Sequences take values in `ℂ`; the statements that do not
  use residues, roots or polynomials hold verbatim for values in a complex Banach space.
- **Names.** `HasZTransform x z w` says that `z ≠ 0`, that `n ↦ x n * z ^ (-n)` is summable over
  `ℤ`, and that its sum is `w`. `ZTransformConvergent x z` is `∃ w, HasZTransform x z w`, and
  `zROC x` is the set of such `z`. The total functions are `bilateralZTransform x z`, the sum over
  `ℤ`, and `unilateralZTransform x z = bilateralZTransform (zeroExtend x) z`; both are the junk
  value `0` where the family is not summable and at `z = 0`, and no statement uses them there
  (`HasZTransform.bilateralZTransform_eq` gives the value at a point of convergence). The bare name
  `zTransform` is not used: the open Mathlib pull request
  [#43229](https://github.com/leanprover-community/mathlib4/pull/43229) on probability generating
  functions gives `ProbabilityTheory.zTransform` to the expectation of a character of a random
  variable, which is the probability generating function. If that pull request is merged, the
  names here stay as they are, and 1.4 states the relation between the two.
- **Radii.** `innerRadius x` is the reciprocal, in `ℝ≥0∞`, of the radius of convergence
  `FormalMultilinearSeries.radius` of `∑ x(n) wⁿ`, and `outerRadius x` is the radius of
  `∑ x(−m) wᵐ`. The region of convergence is `{z ≠ 0 | innerRadius x < ‖z‖ < outerRadius x}`.
  Radii in `ℝ≥0∞` match Mathlib's radius of convergence; `⊤` and `0` describe empty and unbounded
  regions without junk values.
- **The points `0` and `∞`.** The point `z = 0` is excluded from every region of convergence by
  definition. Behaviour at `∞` is described through `w = z⁻¹`.
- **Convolution** is Mathlib's `DiscreteConvolution.addRingConvolution`, written `⋆ᵣ₊`, and its
  existence is `DiscreteConvolution.AddConvolutionExists`.
- **Polynomials.** `IsSchurStablePoly p` means that every root of `p : ℂ[X]` has modulus less than
  one. The conjugate reciprocal `conjReciprocal p = (p.map (starRingEnd ℂ)).reverse` has the
  coefficients of `p` conjugated and reversed, and
  `schurCohnReduce p = (conj (lc p) * p − p(0) * conjReciprocal p).divX`.
- **Two dimensions.** Sequences are `x : ℤ × ℤ → ℂ` and the variables are a pair `z : ℂ × ℂ`.
  `Has2DZTransform x z w` says that `z.1 ≠ 0`, `z.2 ≠ 0`, that
  `(n₁, n₂) ↦ x (n₁, n₂) z₁^(−n₁) z₂^(−n₂)` is summable over `ℤ × ℤ`, and that its sum is `w`;
  `bilateral2DZTransform` is the sum and `zROC2D x` the region of convergence. A first-quadrant
  sequence is supported on `n₁ ≥ 0`, `n₂ ≥ 0`, and `zeroExtend2D` extends a sequence on `ℕ × ℕ` by
  zero.
- **Delay variables.** Two-dimensional rational filters are written with polynomials
  `A : MvPolynomial (Fin 2) ℂ` in the delay variables `w₁ = z₁⁻¹`, `w₂ = z₂⁻¹`, so that a
  first-quadrant recursion has denominator `A` with `A(0, 0) ≠ 0`. `delayEval A z` is
  `A(z₁⁻¹, z₂⁻¹)`. In delay variables, stability means that `A` has no zero in the closed unit
  bidisc `‖w₁‖ ≤ 1`, `‖w₂‖ ≤ 1`; in the engineering variables `z` it means no zero with
  `‖z₁‖ ≥ 1` and `‖z₂‖ ≥ 1`.

## Layer 1: definitions, convergence and regions of convergence

### 1.1 The bilateral and unilateral transforms

Define `zeroExtend`, `HasZTransform`, `bilateralZTransform`, `unilateralZTransform`,
`ZTransformConvergent` and `zROC` as in *Conventions*. Prove the API of the predicate: the value
`HasZTransform.bilateralZTransform_eq`; uniqueness of the value; `HasZTransform x z w` iff
`z ∈ zROC x` and `bilateralZTransform x z = w`; congruence under equality of sequences; and
linearity, `HasZTransform (a • x + b • y) z (a * u + b * v)` when `HasZTransform x z u` and
`HasZTransform y z v`. Prove `hasZTransform_zeroExtend_iff`: the unilateral transform converges at
`z` iff `z ≠ 0` and `n ↦ x n * z ^ (-(n : ℤ))` is summable over `ℕ`, and then equals that sum.
Prove the splitting of a bilateral transform into its causal and anticausal parts: the bilateral
transform converges at `z` iff both `n ↦ x n * z^(-n)` over `n ≥ 0` and `m ↦ x (−m) z^m` over
`m ≥ 1` are summable.

*Needs:* Mathlib `Summable`, `tsum_congr`, `Summable.tsum_add`; Tau Ceti
`TauCeti.HasLaplace` (predicate style).

**Checks.**
- The conjunct `z ≠ 0` is needed: at `z = 0` the terms `x n * z ^ (-n)` for `n > 0` are the junk
  value `x n * 0`, since `zpow` of `0` at a negative exponent is `0`. Without the conjunct the zero
  sequence would "converge" at `0`.
- `HasZTransform (zeroExtend fun n ↦ 2 ^ n) 3 (3 / (3 - 2))`, and the same sequence does not
  converge at `z = 2`.
- The unilateral transform of `x` at `z` is not the sum of `x n * z ^ n`: for `x = δ₀` the
  transform is `1`, while `∑ x n zⁿ` is also `1`; for `x = δ₁` the transform is `z⁻¹`, while
  `∑ x n zⁿ = z`.

### 1.2 Regions of convergence

Define `innerRadius` and `outerRadius`. Prove `zTransformConvergent_iff_norm`: convergence depends
only on `‖z‖`. Prove `mem_zROC_iff`: `z ∈ zROC x` iff `z ≠ 0`, `innerRadius x < ‖z‖₊` and
`‖z‖₊ < outerRadius x` in `ℝ≥0∞`. Prove `mem_zROC_zeroExtend_iff`: the region of convergence of a
unilateral transform is `{z ≠ 0 | innerRadius (zeroExtend x) < ‖z‖₊}`. Prove the root formulas
`innerRadius x = limsup (‖x n‖₊ ^ (1 / n))` and `outerRadius x = (limsup (‖x (−m)‖₊ ^ (1 / m)))⁻¹`,
and the ratio formulas when the limits exist. Prove that the region of convergence is open, and
that absolute convergence holds at every point of it.

*Needs:* 1.1; Mathlib `FormalMultilinearSeries.radius`, `FormalMultilinearSeries.radius_eq_liminf`,
`summable_geometric_of_lt_one`.

**Checks.**
- For `x n = aⁿ` on `n ≥ 0` and `0` otherwise, `innerRadius = ‖a‖₊` and `outerRadius = ⊤`.
- For the two-sided sequence `x n = a^|n|` with `0 < ‖a‖ < 1`, the region of convergence is
  `‖a‖ < ‖z‖ < ‖a‖⁻¹`.
- For `x n = 2ⁿ` on `n ≥ 0` and `3^(−n)` on `n < 0`, the region is `2 < ‖z‖ < 3`; for `x n = 3ⁿ`
  on `n ≥ 0` and `2^(−n)` on `n < 0` the region is empty, so `innerRadius ≥ outerRadius` is
  possible.

### 1.3 Holomorphy and the Laurent series

Prove `analyticOnNhd_bilateralZTransform`: the transform is holomorphic on its region of
convergence, and its derivatives are the sums of the termwise derivatives. Prove
`deriv_bilateralZTransform`. Prove `hasLaurentSeriesOnAnnulus_bilateralZTransform`: on a nonempty
region of convergence the transform is the Laurent series with coefficients `a k = x (−k)`, in the
sense of Tau Ceti's `TauCeti.HasLaurentSeriesOnAnnulus`. Prove that the unilateral transform of a
causal sequence extends holomorphically to a neighbourhood of `∞` in the variable `w = z⁻¹`, with
value `x 0` at `w = 0`.

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti.HasLaurentSeriesOnAnnulus`; Mathlib
`Complex.differentiableOn_tsum_of_summable_norm`, `differentiableOn_tsum_of_summable_norm`.

**Checks.**
- The coefficient of `z^k` is `x (−k)`, not `x k`: for `x = δ₁` the transform is `z⁻¹`, whose
  Laurent coefficient of order `−1` is `1`.
- The transform of `δ₀` is `1`, holomorphic on `ℂ \ {0}`.

### 1.4 Elementary pairs and the probability generating function

Prove the pairs, each with its region of convergence: `bilateralZTransform_delta` (`δ₀`, transform
`1`, `z ≠ 0`); the shifted impulse `δ_k`, transform `z^(−k)`; `hasZTransform_geometric`
(`aⁿ u(n)`, transform `z / (z − a)`, `‖a‖ < ‖z‖`); `hasZTransform_unitStep` (`1 < ‖z‖`);
`hasZTransform_natCast_mul_geometric` (`n aⁿ u(n)`, transform `a z / (z − a)²`); the pairs for
`nᵏ aⁿ u(n)`; the pairs for `rⁿ cos(ωn) u(n)` and `rⁿ sin(ωn) u(n)`; and
`hasZTransform_anticausal_geometric` (the anticausal sequence `−aⁿ` for `n ≤ −1`, transform
`z / (z − a)` for `0 < ‖z‖ < ‖a‖`). Prove the relation with probability generating functions: for
`p : ℕ → ℝ` with `∑ p n = 1` and `p n ≥ 0`, and `z ≠ 0`, the unilateral transform of `p` at `z⁻¹`
converges for `‖z‖ ≤ 1` and equals `∑ p n zⁿ`; for a random variable `X` with values in `ℕ`, this
is `TauCeti.Probability.pgf X μ` at real `t`, and it is the transform `ProbabilityTheory.zTransform`
of Mathlib pull request #43229 evaluated at the identity character, `P(z) = X(z⁻¹)`.

*Needs:* 1.1, 1.2, 1.3; Tau Ceti `TauCeti.Probability.pgf`; Mathlib `hasSum_geometric_of_lt_one`,
`Complex.exp_nat_mul`.

**Checks.**
- The causal and anticausal geometric sequences have the same formula `z / (z − a)` on disjoint
  regions: a transform without its region of convergence does not determine the sequence.
- `P(z) = X(z⁻¹)`: for `p = δ₁`, the generating function is `z` and the Z-transform is `z⁻¹`.
- The unit step does not converge at `z = 1`, where the terms are `1`.

## Layer 2: operational rules and convolution

### 2.1 Linearity, shifts, modulation and reversal

Prove linearity as an equivalence of convergence. Prove `hasZTransform_shift`, the bilateral delay
rule, as an equivalence of convergence, and the bilateral advance rule, whose value is
`z^k (X(z) − ∑_{j=1}^{k} x(−j) z^j)` for the advance by `k`. Prove `hasZTransform_advance`, the
unilateral advance rule with the initial terms `x 0, …, x (k − 1)`. Prove `hasZTransform_modulation`
(`aⁿ x n`, with `a ≠ 0`, evaluated at `z / a`), `hasZTransform_reversal` (`x (−n)` evaluated at
`z⁻¹`), scaling of the argument, and conjugation `conj (x n)`.

*Needs:* 1.1, 1.2; Mathlib `Summable.of_norm_bounded`, `Equiv.tsum_eq`, `zpow_add₀`.

**Checks.**
- The unilateral advance of the unit step by `1` has transform `z (z/(z−1) − 1) = 1/(z−1)` times
  `z`, that is `z/(z−1)`, since the advanced step is the step again; the rule without the initial
  term `x 0 = 1` would give `z²/(z−1)`.
- Time reversal of `δ₁` is `δ₋₁`, with transform `z`.

### 2.2 Multiplication by `n`, accumulation and differences

Prove `hasZTransform_intCast_mul`: the transform of `n * x n` is `−z X′(z)` on the region of
convergence, and the iterated form for `nᵏ x n`. Prove `hasZTransform_accumulation` for causal
sequences when `1 < ‖z‖` and `z` is in the region of convergence, and the bilateral form for
sequences with a convergent sum of the partial sums. Prove the rule for the finite difference
`x n − x (n − 1)`.

*Needs:* 1.3, 2.1, 2.3; Mathlib `deriv_zpow`, `HasDerivAt.fun_sum`.

**Checks.**
- Multiplication by `n` applied to the unit step gives `z / (z − 1)²`.
- The accumulation of `δ₀` is the unit step, and `z/(z−1) · 1 = z/(z−1)`.
- The hypothesis `1 < ‖z‖` is needed: the partial sums of `(−1)ⁿ u(n)` are bounded but the
  transform of the sequence converges for `‖z‖ > 1` only.

### 2.3 Convolution

Prove `hasZTransform_addRingConvolution`: if `z` lies in the regions of convergence of `x` and of
`y`, then the convolution `x ⋆ᵣ₊ y` exists at every point, `z` lies in its region of convergence,
and its transform is the product. Prove the causal form on `ℕ`, where the convolution is the finite
sum `∑_{k=0}^{n} x k * y (n − k)`, and the `ℓ¹` case, where absolute summability of both sequences
gives convergence on the unit circle.

*Needs:* 1.1, 1.2; Tau Ceti `DiscreteConvolution.addConvolutionExists_of_memℓp`; Mathlib
`DiscreteConvolution.addRingConvolution`, `Summable.tsum_mul_tsum_of_summable_norm`.

**Checks.**
- `δ_k ⋆ᵣ₊ x` is the shift of `x` by `k`, and the product of transforms is `z^(−k) X(z)`, in
  agreement with 2.1.
- The convolution of `aⁿ u(n)` and `bⁿ u(n)` with `a ≠ b` is `((a^(n+1) − b^(n+1)) / (a − b)) u(n)`.

### 2.4 Initial-value and final-value theorems

Prove `tendsto_unilateralZTransform_cocompact`: if the unilateral transform converges somewhere,
then it tends to `x 0` as `z → ∞`. Prove the iterated form recovering `x k` from the transform
minus its first `k` terms. Prove `tendsto_finalValue`: if `(z − 1) X(z)` extends holomorphically to
a neighbourhood of the closed exterior `1 ≤ ‖z‖`, then `x n → F(1)`; prove the form for rational
transforms whose poles other than a simple pole at `1` lie in `‖z‖ < 1`.

*Needs:* 1.3, 1.4, 2.1; Mathlib `tendsto_tsum_of_dominated_convergence`, `Filter.cocompact`.

**Checks.**
- For the unit step, `(z − 1) z/(z − 1) = z`, and the step tends to `1`.
- For `(−1)ⁿ u(n)`, `(z − 1) z/(z + 1)` has a pole at `−1` on the unit circle, and the sequence
  does not converge: the hypothesis on the poles is needed.

## Layer 3: inversion, uniqueness and the Fourier bridge

### 3.1 Inversion by Laurent coefficients and uniqueness

Prove `eq_circleLaurentCoeff_neg`: for any `r > 0` such that the circle `‖z‖ = r` lies in the
region of convergence, `x n = TauCeti.circleLaurentCoeff (bilateralZTransform x) 0 r (−n)`.
Prove the explicit contour-integral inversion formula `eq_circleIntegral`:
`x n = (2πi)⁻¹ ∮_{‖z‖ = r} X(z) z^(n−1) dz` (written with Mathlib's `circleIntegral`), and note
that the integral is independent of `r` in the region of convergence (and, by Cauchy's theorem,
agrees with the integral over any positively oriented simple closed contour in the region of
convergence winding once around `0`).
Prove `eq_of_bilateralZTransform_eqOn`: two sequences whose transforms agree on one circle in both
regions of convergence are equal, together with the unilateral corollary
`eq_of_unilateralZTransform_eqOn`. Prove that the region of convergence may be replaced by any
circle in it.

*Needs:* 1.3; Tau Ceti `TauCeti.circleLaurentCoeff`, `TauCeti.HasLaurentSeriesOnAnnulus.coeff_unique`;
Mathlib `circleIntegral`.

**Checks.**
- For `X(z) = z/(z − a)` on `‖z‖ = r > ‖a‖`, the coefficient of order `−n` is `aⁿ` for `n ≥ 0` and
  `0` for `n < 0`; on `‖z‖ = r < ‖a‖` it is the anticausal sequence of 1.4.
- The zero transform on a circle gives the zero sequence.

### 3.2 Inversion by residues

Prove `eq_sum_residue`: if the circle `‖z‖ = r` lies in the region of convergence and
`z ↦ X(z) z^(n−1)` is meromorphic on the closed disc of radius `r`, with poles in a finite set `S`
inside the disc, then `x n` is the sum over `s ∈ S` of `TauCeti.Contour.residue` of
`X(z) z^(n−1)` at `s`. Prove the formula for the residue at a pole of order `m`, and the
inversion of causal rational transforms for `n ≥ 0` by residues inside the circle, together with
the residue at infinity for `n < 0`.

*Needs:* 3.1; Tau Ceti `TauCeti.Contour.residue`, `TauCeti.Contour.classicalResidueTheorem_circle`;
Mathlib `circleIntegral`.

**Checks.**
- For `X(z) = z/(z − a)`, `‖a‖ < r`, and `n ≥ 0`, the residue at `a` of `z^n/(z − a)` is `aⁿ`.
- For `n = 0` the integrand is `X(z)/z`. For the unit step, `X(z)/z = 1/(z − 1)` has residue `1`
  at `z = 1` and no pole at `0`, so `x 0 = 1`.

### 3.3 The Fourier bridge and Parseval's identity

Prove `eq_fourierCoeff_comp_toCircle`: if the unit circle lies in the region of convergence, then
`x n` is the `(−n)`-th Fourier coefficient of `θ ↦ X(e^{iθ})` on `AddCircle (2π)`, so that
`X(e^{iθ})` is the discrete-time Fourier transform of `x`. Prove `hasSum_parseval` on a circle of
radius `r` in the region of convergence, and the polarization form for two sequences.

*Needs:* 3.1; Mathlib `fourierCoeff`, `hasSum_sq_fourierCoeff`, `AddCircle.toCircle`.

**Checks.**
- For `x = δ₀`, both sides of Parseval are `1`.
- For `x n = aⁿ u(n)` with `‖a‖ < 1` and `r = 1`, `∑ ‖a‖^(2n) = 1/(1 − ‖a‖²)`.
- The index is `−n`: for `x = δ₁`, `X(e^{iθ}) = e^{−iθ}`, whose Fourier coefficient of order `−1`
  is `1`.

## Layer 4: rational transforms, difference equations and stability

### 4.1 Rational transforms and partial fractions

Prove `exists_hasZTransform_rational`: for polynomials `B`, `A` with `A ≠ 0`, there is a causal
sequence whose unilateral transform is `B(z)/A(z)` on the exterior of the disc through the
outermost root of `A`. Prove the partial-fraction expansion of `B(z)/(z A(z))` or of `B(z)/A(z)`
over the roots of `A`, and the inverse transforms: a simple pole `a` contributes `c aⁿ u(n)`, a
pole of order `m` contributes `c (n choose (m−1)) a^(n−m+1) u(n)`, and complex conjugate poles
contribute `rⁿ cos(ωn)` and `rⁿ sin(ωn)`.

*Needs:* 1.4, 3.2; Tau Ceti `TauCeti.Algebra.Polynomial.PartialFractions`; Mathlib
`Polynomial.roots`, `Polynomial.IsRoot`.

**Checks.**
- `z/((z − 1)(z − 2)) = z/(z − 2) − z/(z − 1)`, so the causal inverse is `(2ⁿ − 1) u(n)`.
- `z/(z − a)²` inverts to `n a^(n−1) u(n)`.

### 4.2 Linear difference equations

Define `SatisfiesRecurrence d a g x`. Prove `unilateralZTransform_recurrence`: the transform of a
solution is rational in the transform of the forcing and the initial data
`x 0, …, x (d − 1)`. Prove existence and uniqueness of the solution for given initial data, its
agreement with Mathlib's `LinearRecurrence.mkSol`, and the closed form of the solution through 4.1.
Prove the impulse response of the recursion and that it is causal.

*Needs:* 2.1, 4.1; Mathlib `LinearRecurrence`, `LinearRecurrence.mkSol`.

**Checks.**
- The Fibonacci recursion `x (n + 2) = x (n + 1) + x n` with `x 0 = 0`, `x 1 = 1` has transform
  `z/(z² − z − 1)`.
- `x (n + 1) = a x n + δ₀ (n + 1)` with `x 0 = 1` gives `aⁿ`.

### 4.3 Transfer functions of state-space systems

For `A : Matrix ι ι ℂ`, `B`, `C`, `D` of compatible sizes with `ι` finite, define the transfer
function `H(z) = C (z • 1 − A)⁻¹ B + D`, a matrix of rational functions. Prove that the entries are
rational with denominator dividing `det (z • 1 − A)`, that the poles are eigenvalues of `A`, and
that `H(z) = D + ∑_{k≥1} C A^(k−1) B z^(−k)` for `‖z‖` larger than the spectral radius of `A`,
where `C A^(k−1) B` are the Markov parameters. Prove that a recursion of 4.2 is realized by its
companion matrix, with the same transfer function.

*Needs:* 4.1, 4.2; Mathlib `Matrix.charmatrix`, `Matrix.charpoly`, `Matrix.inv_def`, `spectrum.spectralRadius`.

**Checks.**
- For `A = (a)`, `B = C = (1)`, `D = 0`, `H(z) = 1/(z − a)`, the transform of `a^(n−1) u(n − 1)`.
- `D` is the value of `H` at `∞`.

### 4.4 Bounded-input bounded-output stability

Define `IsBIBOStable h` as in `Suggested.lean`. Prove that `IsBIBOStable h` iff `n ↦ ‖h n‖` is
summable, by the criterion of SamplingAndDiscreteFourierAnalysis §4.1. Prove
`isBIBOStable_iff_poles_in_unitDisc`: a causal sequence whose transform is `B(z)/A(z)` outside the
disc through the outermost root of `A` is BIBO stable iff every root of `A` that is not cancelled by
`B` lies in `‖z‖ < 1`. Prove that for a state-space realization with no unreachable or
unobservable modes, BIBO stability is equivalent to Schur stability of `A`, in the sense of
`Matrix.IsSchurStable` defined in LinearSystemsAndControl §5.1.

*Needs:* 2.3, 4.1, 4.3, SamplingAndDiscreteFourierAnalysis §4.1, LinearSystemsAndControl §5.1;
Mathlib `summable_geometric_of_lt_one`, `Polynomial.rootMultiplicity`.

**Checks.**
- `z/(z − 1/2)` is stable; `z/(z − 1)` is not, since the unit step is not absolutely summable.
- Cancellation matters: `(z − 2)/((z − 2)(z − 1/2))` is stable although `A` has the root `2`.
- `z/(z + 1)` has a pole on the unit circle and is not stable.

### 4.5 The Schur–Cohn reduction and the Jury table

Define `IsSchurStablePoly`, `conjReciprocal` and `schurCohnReduce` as in *Conventions*. Prove
`isSchurStablePoly_iff_schurCohnReduce` by Rouché's theorem, using Tau Ceti's `TauCeti.rouche_add`.
Define the Jury table of a real polynomial `p = ∑_{k=0}^{n} a_k X^k`, written with the leading
coefficient first: row 1 is `a_n, a_(n−1), …, a_0`, row 2 is row 1 reversed, and the entries of
row `2m + 1` are `b_k = −(1 / r_0) det !![r_0, r_(N−k); r_N, r_k]`, where `r` is row `2m − 1`,
`N` is the index of its last entry, and row `2m + 2` is row `2m + 1` reversed; the table ends
with a row of one entry. Prove the Jury criterion: for `a_n > 0`, `p` is Schur stable iff
`p(1) > 0`, `(−1)ⁿ p(−1) > 0`, `|a_0| < a_n`, and the absolute value of the first entry of each
odd-numbered row `3, 5, …, 2n − 3` is greater than the absolute value of its last entry. Prove
that each step of the Jury table is, up to the positive factor `1 / r_0` and reversal, the
Schur–Cohn reduction of the polynomial whose coefficients are the row, so that the criterion
follows from the iterated Schur–Cohn reduction. Prove `isSchurStablePoly_quadratic_iff`, `isSchurStablePoly_cubic_iff` and
`isSchurStablePoly_quartic_iff`: `X⁴ + a X³ + b X² + c X + d` is Schur stable iff `|d| < 1`,
`1 + a + b + c + d > 0`, `1 − a + b − c + d > 0`, `|b_3| < b_0` for the third row
`(b_0, b_1, b_2, b_3) = (1 − d², a − c d, b(1 − d), c − a d)`, and `|c_2| < c_0` for the fifth row
`(c_0, c_1, c_2)` with `c_0 = b_0² − b_3²` and `c_2 = b_0 b_2 − b_3 b_1`.

*Needs:* 4.4; Tau Ceti `TauCeti.rouche_add`; Mathlib `Polynomial.reverse`, `Polynomial.map`,
`Matrix.det_fin_two`.

**Checks.**
- `X² − 1/4` is Schur stable: `|c| = 1/4 < 1` and `|b| = 0 < 1 + c`.
- `X² − 1` has `|c| = 1`, not `< 1`, and is not Schur stable.
- `X − 2` is not Schur stable, and `|a_0| = 2 > 1 = a_n`.
- The zero polynomial is not Schur stable in the sense of the Jury conditions, since `a_n = 0`.

## Layer 5: the two-dimensional Z-transform

### 5.1 Definitions

Define `Has2DZTransform`, `bilateral2DZTransform`, `zROC2D` and `zeroExtend2D`. Prove the API as in
1.1: the value at a point of convergence, uniqueness of the value, linearity, and the
characterization of the first-quadrant transform as a sum over `ℕ × ℕ`.

*Needs:* 1.1; Mathlib `Summable`, `tsum_prod'`.

**Checks.**
- The two-dimensional impulse `δ₀₀` has transform `1` for `z₁ ≠ 0`, `z₂ ≠ 0`.
- The conjuncts `z.1 ≠ 0` and `z.2 ≠ 0` are needed, as in 1.1.

### 5.2 Reinhardt domains and logarithmic convexity

Prove `mem_zROC2D_iff_norm`: the region of convergence is invariant under
`(z₁, z₂) ↦ (e^{iθ₁} z₁, e^{iθ₂} z₂)`, so it is a Reinhardt domain in `(ℂ \ {0})²`. Prove
`logConvex_zROC2D`: if `z` and `w` lie in the region of convergence, so does every `v` with
`log ‖vᵢ‖ = t log ‖zᵢ‖ + (1 − t) log ‖wᵢ‖`. Prove that the region of convergence of a
first-quadrant sequence is a complete Reinhardt domain in the delay variables, and describe the
regions of separable sequences as products of annuli.

*Needs:* 1.2, 5.1; Mathlib `Real.convexOn_exp`, `NNReal`.

**Checks.**
- For `x (n₁, n₂) = a^n₁ b^n₂` on the first quadrant, the region is `‖a‖ < ‖z₁‖` and `‖b‖ < ‖z₂‖`.
- The set `1 < ‖z₁‖ ‖z₂‖` is log-convex and is the region of convergence of a sequence supported on
  the diagonal `n₁ = n₂ ≥ 0` with value `1`.
- The set `‖z₁‖ < 1` or `‖z₂‖ < 1` is a Reinhardt domain that is not log-convex, so it is not a
  region of convergence.

### 5.3 Holomorphy and the two-variable Laurent expansion

Prove `analyticOnNhd_bilateral2DZTransform`: the transform is holomorphic, as a function of two
complex variables, on its region of convergence. Prove `hasSum_laurent2D`, and that the Laurent
coefficients are unique. Prove the several-variable Laurent expansion on Reinhardt domains for
functions holomorphic there, which no library states, as the tool for uniqueness.

*Needs:* 1.3, 5.2; Tau Ceti `TauCeti.polydisc`, the iterated Cauchy formula of
`TauCeti.Analysis.Complex.CauchyIntegralPolydisc`.

**Checks.**
- The transform of `δ₁₀` is `z₁⁻¹`, holomorphic on `z₁ ≠ 0`.
- Osgood's lemma reduces separate holomorphy to joint holomorphy; the transform is separately
  holomorphic by 1.3 in each variable.

## Layer 6: two-dimensional rules, inversion and Parseval

### 6.1 Linearity, shifts and separable products

Prove `bilateral2DZTransform_separable`, `has2DZTransform_shift`, modulation by `a₁^n₁ a₂^n₂`, and
reversal in each variable.

*Needs:* 2.1, 5.1, 5.2; Mathlib `Summable.mul_of_nonneg`.

**Checks.**
- The product of two unit steps has transform `z₁/(z₁ − 1) · z₂/(z₂ − 1)` for `‖z₁‖ > 1`,
  `‖z₂‖ > 1`.
- A shift by `(1, 0)` multiplies by `z₁⁻¹`.

### 6.2 The two-dimensional convolution theorem

Prove `has2DZTransform_addRingConvolution`, with the existence of the convolution on `ℤ × ℤ`, and
the first-quadrant form.

*Needs:* 2.3, 5.1, 6.1; Mathlib `DiscreteConvolution.addRingConvolution`.

**Checks.**
- Convolution with `δ_(k₁,k₂)` is the shift, in agreement with 6.1.

### 6.3 Inversion, uniqueness and Parseval

Prove `eq_contourIntegral2D`: on a torus `‖z₁‖ = r₁`, `‖z₂‖ = r₂` in the region of convergence,
`x n = (2πi)⁻² ∮∮ X(z₁, z₂) z₁^(n₁−1) z₂^(n₂−1) dz₁ dz₂`. Prove uniqueness. Prove
`hasSum_parseval2D` on the unit torus, and the form on a general torus in the region of
convergence.

*Needs:* 3.1, 3.3, 5.3; Mathlib `torusIntegral`, `circleIntegral`.

**Checks.**
- For `δ₀₀` both sides of the inversion formula are `1`.
- The exponent is `nᵢ − 1`: for `δ₁₀`, `n = (1, 0)`, the integrand is `z₁⁻¹ · z₁^0 · z₂⁻¹`, and
  the residue `1` in each variable gives `x (1, 0) = 1`. With the exponent `nᵢ` instead, the
  integrand would be `z₁⁻² z₂⁻¹`, whose residue is `0`.

## Layer 7: two-dimensional rational transforms and stability

### 7.1 Rational transforms, quarter-plane recursions and nonessential singularities

For polynomials `B`, `A` in the delay variables with `A(0, 0) ≠ 0`, prove that `B/A` is the
transform of a first-quadrant sequence on a neighbourhood of `(∞, ∞)`, obtained from the
expansion of `1/A` as a power series in the delay variables. Define quarter-plane recursions and
prove that their solutions have rational transforms. Define a nonessential singularity of the
second kind: a point where `A` and `B` both vanish and which is not removable. Prove that such a
singularity on the unit torus can coexist with a square-summable impulse response.

*Needs:* 4.1, 5.3, 6.1; Mathlib `MvPolynomial`, `MvPolynomial.eval`.

**Checks.**
- `A = 1 − w₁ − w₂` has `A(0, 0) = 1`, and the impulse response is the binomial sequence
  `(n₁ + n₂ choose n₁)`.
- `A = 1 − (1/2) w₁ − (1/2) w₂` vanishes at `(1, 1)`, on the unit torus.

### 7.2 Bounded-input bounded-output stability: Shanks, Huang and Goodman

Define `Is2DBIBOStable`. Prove `summable_norm_iff_is2DBIBOStable`, the two-dimensional analogue of
SamplingAndDiscreteFourierAnalysis §4.1. Prove `is2DBIBOStable_iff_shanks`: a first-quadrant filter
`B/A` with `A(0, 0) ≠ 0` whose numerator and denominator have no common zero in the closed unit
bidisc is BIBO stable iff `A` has no zero there. Prove that the hypothesis on common zeros is
needed, by Goodman's example of a filter with a nonessential singularity of the second kind on the
torus whose impulse response is square-summable but not absolutely summable. Prove
`huang_criterion` and `goodman_criterion`, in delay variables.

*Needs:* 4.4, 4.5, 6.3, 7.1, SamplingAndDiscreteFourierAnalysis §4.1; Mathlib `MvPolynomial`,
`Summable`.

**Checks.**
- `A = 1 − (1/2) w₁ − (1/2) w₂` vanishes at `(1, 1)`, so the filter is not stable.
- `A = 1 − (1/4) w₁ − (1/4) w₂` has no zero in the closed unit bidisc, and the filter is stable.
- The separable filter with `A = (1 − a w₁)(1 − b w₂)` is stable iff `‖a‖ < 1` and `‖b‖ < 1`.

## Worked examples

- **The unit step and `n = 0`.** `X(z) = z/(z − 1)`, and `X(z)/z = 1/(z − 1)` has a single residue
  `1` at `z = 1`, so `x 0 = 1`. No residue at `0` occurs, because `X(z)/z` is holomorphic at `0`.
- **A rational inverse.** `X(z) = z/((z − 1)(z − 2))` for `‖z‖ > 2` inverts to `(2ⁿ − 1) u(n)`.
- **One formula, two sequences.** `z/(z − a)` is the transform of `aⁿ u(n)` for `‖z‖ > ‖a‖` and of
  the anticausal sequence of 1.4 for `‖z‖ < ‖a‖`.
- **Jury in degree two.** `X² + b X + c` is Schur stable iff `|c| < 1` and `|b| < 1 + c`; for
  `b = 0`, `c = −1/4` both hold, and for `c = 1` the first fails.
- **A stable and an unstable two-dimensional filter.** `1/(1 − (1/4) w₁ − (1/4) w₂)` is stable;
  `1/(1 − (1/2) w₁ − (1/2) w₂)` is not.
- **A nonessential singularity of the second kind.** A filter whose numerator and denominator
  vanish together at a point of the unit torus, with square-summable but not absolutely summable
  impulse response, as in Goodman (1977).

## Downstream consumers

- Discrete-time control and digital filter design use the rational transforms, the stability
  criterion 4.4 and the Jury table 4.5.
- SamplingAndDiscreteFourierAnalysis treats the DFT and convolution on `ℤ`; the Fourier bridge 3.3
  connects its discrete-time Fourier transform with the Z-transform on the unit circle.
- AnalyticCombinatoricsSingularityAnalysis studies coefficient asymptotics of generating
  functions; the relation `P(z) = X(z⁻¹)` of 1.4 translates its statements to the engineering
  convention.
- Image and array processing use the two-dimensional stability tests of 7.2.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: the bilateral and unilateral transforms and their API (1.1), the regions of
convergence and their radii (1.2), holomorphy and the Laurent series (1.3), the elementary pairs
and the relation with probability generating functions (1.4), the operational rules (2.1–2.2), the
convolution theorem (2.3), the initial- and final-value theorems (2.4), inversion by Laurent
coefficients and uniqueness (3.1), inversion by residues (3.2), the Fourier bridge and Parseval
(3.3), rational transforms and partial fractions (4.1), difference equations (4.2), transfer
functions of state-space systems (4.3), BIBO stability of causal rational filters (4.4), the
Schur–Cohn reduction and the Jury table (4.5), the two-dimensional transform, its Reinhardt
regions of convergence and the two-variable Laurent expansion (5.1–5.3), the two-dimensional rules,
inversion and Parseval (6.1–6.3), and two-dimensional rational filters and the stability theorems
of Shanks, Huang and Goodman (7.1–7.2).

**Not owned here.**
- The bounded-input bounded-output criterion on `ℤ` is
  [SamplingAndDiscreteFourierAnalysis](../SamplingAndDiscreteFourierAnalysis/README.md) §4.1, and
  the gain of a stable system is its §4.2. This roadmap uses §4.1 in 4.4 and proves the
  two-dimensional analogue in 7.2.
- Schur stability of matrices is
  [LinearSystemsAndControl](../LinearSystemsAndControl/README.md) §5.1, used in 4.4.
- Rationality of generating series of linear systems is
  [MinimalRealizationsOfLinearSystems](../MinimalRealizationsOfLinearSystems/README.md) §3.4; the
  transfer functions as rational functions and their poles are owned here (4.3).
- Probability generating functions are Tau Ceti's `TauCeti.Probability.pgf`, and the probabilistic
  Z-transform is the subject of Mathlib pull request
  [#43229](https://github.com/leanprover-community/mathlib4/pull/43229); 1.4 states only the
  relation with the sequence transform.
- The Laplace transform is
  [LaplaceTransformConditionalConvergenceAndAbscissae](../LaplaceTransformConditionalConvergenceAndAbscissae/README.md).
  The continuous-time stability tests (Routh–Hurwitz) are outside this roadmap.

## Exact supplier contracts

### From Mathlib

- `Summable`, `tsum`, `Summable.tsum_add`, `Equiv.tsum_eq`: summability over `ℤ` (1.1, 2.1).
- `FormalMultilinearSeries.radius`, `FormalMultilinearSeries.ofScalars`: radii of convergence
  (1.2).
- `hasSum_geometric_of_lt_one`, `summable_geometric_of_lt_one`: geometric series (1.2, 1.4, 4.4).
- `DiscreteConvolution.addRingConvolution`, `DiscreteConvolution.AddConvolutionExists`:
  convolution on `ℤ` and on `ℤ × ℤ` (2.3, 6.2).
- `circleIntegral`: inversion integrals (3.1, 3.2).
- `fourierCoeff`, `hasSum_sq_fourierCoeff`, `AddCircle.toCircle`: Fourier coefficients on
  `AddCircle (2π)` (3.3).
- `Polynomial.reverse`, `Polynomial.map`, `Polynomial.roots`, `Polynomial.rootMultiplicity`:
  polynomials (4.1, 4.4, 4.5).
- `LinearRecurrence`, `LinearRecurrence.mkSol`: linear recurrences (4.2).
- `Matrix.det_smul_sub`, `spectrum.spectralRadius`: state-space transfer functions (4.3).
- `torusIntegral`: integrals over tori (6.3).
- `MvPolynomial`, `MvPolynomial.eval`: polynomials in two variables (7.1, 7.2).

### From Tau Ceti

- `TauCeti.circleLaurentCoeff`: Laurent coefficients on a circle (3.1).
- `TauCeti.HasLaurentSeriesOnAnnulus`, `TauCeti.HasLaurentSeriesOnAnnulus.coeff_unique`: Laurent
  expansions on annuli (1.3, 3.1).
- `TauCeti.Contour.residue`, `TauCeti.Contour.classicalResidueTheorem_circle`: residues (3.2).
- `DiscreteConvolution.addConvolutionExists_of_memℓp`,
  `DiscreteConvolution.enorm_addConvolution_le`: convolution of summable sequences (2.3).
- `TauCeti.rouche_add`: Rouché's theorem (4.5).
- `TauCeti.Probability.pgf`: probability generating functions (1.4).
- `TauCeti.polydisc` and the iterated Cauchy formula on polydiscs: several complex variables
  (5.3).

### From [SamplingAndDiscreteFourierAnalysis](../SamplingAndDiscreteFourierAnalysis/README.md)

- §4.1: `summable_norm_iff_bounded_convolution`, BIBO stability on `ℤ` is absolute summability
  (4.4, and the model for 7.2).

### From [LinearSystemsAndControl](../LinearSystemsAndControl/README.md)

- §5.1: the definition of `Matrix.IsSchurStable` (4.4).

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
  residue inversion, Schur–Cohn/Jury stability, and the two-dimensional theory.

## References

- A. V. Oppenheim and R. W. Schafer, *Discrete-Time Signal Processing*, 3rd ed., Pearson, 2010,
  Chapter 3.
- E. I. Jury, *Theory and Application of the z-Transform Method*, Wiley, 1964.
- E. I. Jury, *Inners and Stability of Dynamic Systems*, Wiley, 1974.
- J. L. Shanks, S. Treitel and J. H. Justice, *Stability and synthesis of two-dimensional
  recursive filters*, IEEE Transactions on Audio and Electroacoustics 20 (1972), 115–128.
- T. S. Huang, *Stability of two-dimensional recursive filters*, IEEE Transactions on Audio and
  Electroacoustics 20 (1972), 158–163.
- D. Goodman, *Some stability properties of two-dimensional linear shift-invariant digital
  filters*, IEEE Transactions on Circuits and Systems 24 (1977), 201–208.
- D. E. Dudgeon and R. M. Mersereau, *Multidimensional Digital Signal Processing*, Prentice-Hall,
  1984.
- E. I. Jury, *Stability of multidimensional scalar and matrix polynomials*, Proceedings of the
  IEEE 66 (1978), 1018–1047.
- U. Siddique, M. Y. Mahmoud and S. Tahar, *On the Formalization of Z-Transform in HOL*, in
  *Interactive Theorem Proving (ITP 2014)*, Lecture Notes in Computer Science 8558, Springer, 2014,
  483–498, [doi:10.1007/978-3-319-08970-6_31](https://doi.org/10.1007/978-3-319-08970-6_31).
- U. Siddique, M. Y. Mahmoud and S. Tahar, *Formal Analysis of Discrete-Time Systems using
  z-Transform*, Journal of Applied Logics — IFCoLog Journal of Logics and their Applications 5(4)
  (2018), 875–906, [PDF](https://www.collegepublications.co.uk/downloads/ifcolog00024.pdf).
