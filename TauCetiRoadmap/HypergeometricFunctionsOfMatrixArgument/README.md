# Roadmap: Special Functions of Matrix Argument: Hypergeometric Functions of Matrix Argument

**Summary.** For real symmetric and complex Hermitian `m × m` matrices, both fields at once with
`θ = 1/2` or `1`, this roadmap builds the hypergeometric function of matrix argument
`pFq(A; B; X) = Σ_κ [A]_κ/[B]_κ · C_κ(X)/|κ|!`, a series of zonal polynomials over all partitions
with at most `m` parts whose coefficients are products of generalized shifted factorials of the
upper parameters `A` divided by those of the lower parameters `B`. It fixes when the lower
parameters are admissible and how the coefficients change when a box is added to a partition. The
series converges absolutely for every self-adjoint `X` when `p ≤ q` and for spectral radius less
than `1` when `p = q + 1`, and its partial sums converge locally uniformly there. A non-terminating
series diverges at every nonzero argument when `p > q + 1` and at spectral radius greater than `1`
when `p = q + 1`; on the sphere of spectral radius `1` convergence depends on the parameters and is
not treated here. The series is stable under bordering the matrix with zeros, so that at rank one it
is the scalar `pFq`. A terminating series is a finite sum at every self-adjoint argument. The
function of two arguments `pFq(A; B; X, Y)` is the compact average of
`pFq(A; B; X^(1/2) k Y kᴴ X^(1/2))`, and the orbital integral `∫_K exp(tr(X k Y kᴴ)) dk` is its
`₀F₀` for all self-adjoint `X` and `Y`. The Laplace transform raises `(p, q)` to `(p + 1, q)`, the
beta transform raises it to `(p + 1, q + 1)`, the two-argument Laplace transform does the same as
the first for the function of two arguments, and upper and lower parameters tending to infinity give
the confluence limits. The terminating Gauss sum `₂F₁(−N, b; c; I) = [c − b]_(N,…,N)/[c]_(N,…,N)`
follows from the beta transform. For complex Hermitian matrices, where the zonal polynomials are
normalized Schur polynomials, `pFq` at a diagonal matrix is a determinant of scalar `pFq`s with
shifted parameters divided by the Vandermonde determinant.

The roadmap is a synthesis of several sources: Muirhead and Constantine for the real series and
its integrals, Gross and Richards and Faraut and Korányi for convergence and the integral
recurrences on symmetric cones, Koev and Edelman for the coefficient update and truncation, and
Forrester for the eigenvalue form and the confluence limits. It consumes the zonal polynomials,
their averaging identity, binomial series and Laplace and beta integrals of
ZonalPolynomialsOfMatrixArgument, and the gamma and beta integrals of the cone of
GammaBetaAndLaplaceIntegralsOnMatrixCones. The eigenvalue forms of the `₀F₀` and `₁F₀` series,
for every Jack parameter, belong to [JackIntegralTransforms](../JackIntegralTransforms/README.md),
and the determinant form of the unitary orbital integral to
[RandomMatrices](../RandomMatrices/README.md) §5.4; the scalar functions are those of
[SpecialFunctionsGeneralizedHypergeometric](../SpecialFunctionsGeneralizedHypergeometric/README.md).

## How to read the build

Layer 1 fixes the parameters: admissibility of the lower parameters, the coefficients and their
update when a box is added, and the scalar degree sums `Σ_(|κ|=k) [a]_κ C_κ(I)`. Layer 2 defines the
series, proves absolute and locally uniform convergence on its region, divergence of a
non-terminating series at nonzero arguments when `p ≥ q + 2` and at spectral radius greater than `1`
when `p = q + 1`, and the grouping by degree, and reduces the rank and the terminating case. Layer 3
defines the function of two arguments, identifies it with the compact average of the one-argument
function, and identifies `₀F₀` of two arguments with the orbital integral of the exponential. Layer
4 proves the Laplace and beta recurrences, the two-argument Laplace recurrence, the confluence
limits and the terminating Gauss sum. Layer 5 is the complex Hermitian case: the alternant form of
the zonal polynomials and the determinant formula.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Field and carrier.** `𝕜` is `ℝ` or `ℂ` through `[RCLike 𝕜]`, `θ = d/2` is `theta 𝕜` with
  `d = finrank ℝ 𝕜`, and `α = 1/θ` is `jackParam 𝕜`. The carrier `Herm 𝕜 m`, the identity `idH`,
  the cone `posCone`, the interval `coneInterval`, the determinant `hdet`, the power `detPow`, the
  pairing `pairing`, the measures `coordVolume` and `invMeasure`, the inverse `hermInv`, the
  exponent `dimDivRank` (`h = 1 + θ(m − 1)`) and the gamma function `coneGamma`, with their
  dependencies `theta`, `coneDim`, `leadingMinor` and `coneGammaVec`, are those of
  GammaBetaAndLaplaceIntegralsOnMatrixCones (its *Conventions*), copied verbatim into
  `Suggested.lean`. `Δ(X)^a` is `detPow X a`, through the real logarithm of `Δ(X)`.
- **Zonal polynomials.** `shapes m k`, `shapesUpTo m k`, the hook products `hookProd` and
  `hookProd'`, the value `zonalAtOne α κ = C_κ(I)`, the generalized shifted factorial
  `shiftedFactorial θ a κ = [a]_κ = ∏ᵢ ∏_(j<κᵢ) (a − θ i + j)` (zero-based `i`), the product
  `sqrtConj X Y = X^(1/2) Y X^(1/2)` and the zonal polynomial `zonal 𝕜 κ X = C_κ(X)`, with their
  dependencies `legLen`, `nextPart`, `minorPower` and `sphericalPoly`, are those of
  ZonalPolynomialsOfMatrixArgument (its *Conventions*), copied verbatim. `C_κ` is normalized by
  `Σ_(|κ|=k) C_κ(X) = (tr X)^k`; for `𝕜 = ℝ` it is James's, Constantine's and Muirhead's `C_κ`.
  Partitions are antitone vectors `κ : Fin m → ℕ` with `|κ| = Σ κᵢ`; `(N^m)` is the rectangular
  partition `(N, …, N)`. `K` is `Matrix.unitaryGroup (Fin m) 𝕜` with `TauCeti.haarProb`, acting by
  `Matrix.UnitaryGroup.selfAdjointConj`.
- **Parameters.** Upper and lower parameters are multisets `A`, `B` of complex numbers, as in
  Mathlib's `Complex.regularizedHGFun`; `p` and `q` are their cardinalities, and `a ::ₘ A` adds a
  parameter. `Admissible θ m B` says that no `b − θ i` with `b ∈ B`, `0 ≤ i < m`, is a
  nonpositive integer. `hgWeight θ A B κ = ∏_(a∈A) [a]_κ / ∏_(b∈B) [b]_κ`. `Terminates A` says that
  some upper parameter is a nonpositive integer `−N`.
- **Series.** `pfqTerm 𝕜 A B κ X = hgWeight θ A B κ · C_κ(X)/|κ|!`, and `pfq 𝕜 A B X` is its sum
  over all partitions with at most `m` parts, a `tsum` over antitone vectors; `partialPFQ 𝕜 N A B X`
  is the sum over `|κ| ≤ N`. `pfqTwo 𝕜 A B X Y` is
  `Σ_κ hgWeight θ A B κ · C_κ(X) C_κ(Y)/(|κ|! C_κ(I))`. Muirhead, Constantine and Gross–Richards
  write `pFq(a₁, …, a_p; b₁, …, b_q; X)`; Faraut and Korányi use spherical polynomials with
  `(n/r)_κ` in the denominator, the same series.
- **Regions.** `SpecBound X r` says `−r I ≤ X ≤ r I`. `PFQRegion A B X` says that the series
  terminates, or `p ≤ q`, or `p = q + 1` and `SpecBound X r` for some `r < 1`.
  `PFQRegion₂ A B X Y` says that the series terminates, or `p ≤ q`, or `p = q + 1` and
  `SpecBound X r`, `SpecBound Y s` with `r s < 1`. Every theorem that evaluates `pfq` or `pfqTwo`
  assumes that the lower parameters are admissible and that the argument lies in its region, so
  that the `tsum` is an absolutely convergent sum and not the junk value of a divergent one. Three
  statements need less, because the terms they discard vanish exactly whatever the value of the
  weight: the terminating and padding statements need no hypothesis, and the rank-one statement
  of 2.3 assumes only that no lower parameter is a nonpositive integer (the one-row weights
  `(b)_k` do not vanish, and every term with two or more rows has the factor
  `C_κ(diag(x, 0, …, 0)) = 0`).
- **Bordering and diagonals.** `padZero X` is `diag(X, 0)` of size `m + 1`.
  `TauCeti.selfAdjointDiagonal x` is the diagonal matrix with real entries `x`.
- **Scalar functions.** `Complex.generalizedHypergeometric A B z` is Tau Ceti's scalar
  `F(A; B; z) = Γ(b₁) ⋯ Γ(b_q) 𝐅(A; B; z)`. When no lower parameter is a nonpositive integer and
  either `p ≤ q`, or `p = q + 1` and `|z| < 1`, it is the sum of `Σ_n (A)_n/(B)_n z^n/n!`: Mathlib's
  coefficient `Complex.regularizedHGFunCoeff` is `(A)_n/(n! ∏ Γ(b + n))`, and
  `Γ(b + n) = (b)_n Γ(b)` off the poles (`Complex.Gamma_add_nat_div_Gamma_eq`); this conversion is
  used in 2.3 and 5.2.
- **Alternants.** `TauCeti.alternant (Fin m) ℝ e` is the polynomial `det(xᵢ^(eⱼ))`; with
  `δⱼ = m − 1 − j` (zero-based `j`), `a_δ(x) = ∏_(i<j) (xᵢ − xⱼ)`.
- **Junk values.** Bochner integrals over the cone and over `0 < U < I` are evaluated only with
  an `Integrable` conjunct; compact averages are integrals of continuous functions against a
  probability measure.
- **Coverage.** `Suggested.lean` states the headlines that carry a Lean name, each with every
  conclusion attached to it here; it is not an exhaustive acceptance test, and the corollaries
  stated in prose are targets of the same standing.

## Layer 1: parameters and coefficients

### 1.1 Admissible lower parameters

- **Admissibility** (`admissible_iff_shiftedFactorial_ne_zero`): `Admissible θ m B` holds exactly
  when `[b]_κ ≠ 0` for every `b ∈ B` and every `κ : Fin m → ℕ`, and exactly when `[b]_(N^m) ≠ 0`
  for every `b ∈ B` and every `N` (Muirhead, Definition 7.3.1, p. 258; Gross–Richards,
  Definition 6.1, p. 803; Faraut–Korányi, §XV.1, p. 318).

*Proof route.* The factors of `[b]_κ` are `b − θ i + j` with `j < κᵢ`; every pair `(i, j)` with
`i < m` occurs in the rectangle `(N^m)` for `N > j`, and the rectangle's factors are among those
of every `κ` containing it.

*Needs:* ZonalPolynomialsOfMatrixArgument *Conventions* (`shiftedFactorial`); Mathlib
`Finset.prod_ne_zero_iff`.

**Checks.**
- `θ = 1/2`, `m = 2`, `b = 1/2`: not admissible (`b − θ = 0`); `[1/2]_(1,1) = (1/2)(0) = 0`, and
  `(1, 1)` is the first shape with a zero factor.
- `θ = 1/2`, `m = 1`, `b = 1/2`: admissible, since only `i = 0` counts.
- `θ = 1`, `m = 2`: `b = 1/2` and `b = −1/2` are admissible; `b = 1` is not (`b − θ = 0`), and
  `[1]_(1,1) = 1 · 0 = 0`.
- Negative control: the test `b ∉ {0, −1, −2, …}` alone, the scalar condition, accepts `b = 1/2`
  at `θ = 1/2`, `m = 2`, where `[b]_(1,1) = 0`.

### 1.2 Coefficients and the box update

- **Box update** (`hgWeight_addBox`): for every vector `κ` and row `i`,
  `hgWeight θ A B (κ + eᵢ) = hgWeight θ A B κ · ∏_(a∈A) (a + κᵢ − θ i) / ∏_(b∈B) (b + κᵢ − θ i)`
  (Koev–Edelman, Lemma 3.1, (3.5), p. 837; the shifted factorial is (1.2), p. 834).

The identity holds in the field `ℂ` with no hypothesis: a vanishing denominator makes both sides
`0`. Cancellation of a common parameter, `hgWeight θ (c ::ₘ A) (c ::ₘ B) κ = hgWeight θ A B κ` when
`[c]_κ ≠ 0`, and hence `pFq(c, A; c, B; X) = pFq(A; B; X)` for admissible `c`, is a corollary
stated in prose.

*Proof route.* `[a]_(κ+eᵢ)` has the one extra factor `a − θ i + κᵢ`; take products over `A` and
`B` and divide (`Multiset.prod_map_mul`, `div_mul_div_comm`).

*Needs:* ZonalPolynomialsOfMatrixArgument *Conventions*; Mathlib `Multiset.prod_map_mul`,
`div_mul_div_comm`.

**Checks.**
- `θ = 1/2`, `A = {7/3, −2}`, `B = {5/2}`, `κ = (2, 1, 0)`: `hgWeight = −110/27`; the update gives
  `935/162` at `(2, 2, 0)` and `880/81` at `(2, 1, 1)`, equal to direct evaluation, and `0` at
  `(3, 1, 0)` through the factor `−2 + 2`.
- `m = 1`: the update is the scalar ratio `∏ (a + k)/∏ (b + k)` of Mathlib's
  `Complex.regularizedHGFunCoeff_add_one` without the factor `1/(k + 1)`, which here sits in
  `1/|κ|!`.
- Negative control: `+θ i` in place of `−θ i` gives `[7/3]_(2,2) = 13685/162` instead of
  `6545/162` at `θ = 1/2`.

### 1.3 Scalar degree sums

- **Scalar degree sums** (`sum_shiftedFactorial_zonalAtOne`): for complex `a` and every `k`,
  `Σ_(|κ|=k) [a]_κ C_κ(I) = (m a)_k`.

In prose, as a remark on the size of the truncations of 2.2: the number of partitions of `k` with
at most `m` parts, the cardinality of `shapes m k`, is the coefficient of `z^k` in
`∏_(i=1)^m (1 − z^i)⁻¹` (Koev and Edelman, (4.2), p. 840, sum these counts to count the terms of a
truncation). Transposition of Young diagrams turns "at most `m` parts" into "parts at most `m`",
and the generating function of partitions with restricted parts is Mathlib's
`Nat.Partition.hasProd_powerSeriesMk_card_restricted`.

*Proof route.* Degree sums: ZonalPolynomialsOfMatrixArgument
§5.3 at `X = t I`, `|t| < 1`, gives `Σ_κ [a]_κ C_κ(I) t^|κ|/|κ|! = (1 − t)^(−m a)`; compare the
coefficients of `t^k` with the binomial series of `(1 − t)^(−m a)`
(`Complex.one_add_cpow_hasFPowerSeriesOnBall_zero`); `C_κ(tI) = t^|κ| C_κ(I)` by homogeneity.

*Needs:* ZonalPolynomialsOfMatrixArgument §5.3; Mathlib
`Complex.one_add_cpow_hasFPowerSeriesOnBall_zero`; for the count, `YoungDiagram.transpose` and
`Nat.Partition.hasProd_powerSeriesMk_card_restricted`.

**Checks.**
- Counts (prose remark) for `k ≤ 12`: `m = 2`: `1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7`; `m = 3`:
  `1, 1, 2, 3, 4, 5, 7, 8, 10, 12, 14, 16, 19`; `m = 4` ends with `34`, and `m = 12` gives
  `p(12) = 77`; all equal the series coefficients.
- Degree sums, `a = 7/3`, `m ∈ {2, 3}`, both fields, `k ≤ 6`: equal to `(m a)_k`, exactly.
- Negative control: without the factor `C_κ(I)`, at `k = 3`, `m = 2`, `θ = 1/2`,
  `Σ_(|κ|=3) [a]_κ/3! = 1295/162`, against `(14/3)_3/3! = 2380/81`.

## Layer 2: the series of one argument

### 2.1 Convergence and divergence

- **Absolute convergence** (`summable_norm_pfqTerm`): for admissible `B` and `X` in
  `PFQRegion A B X`, `Σ_κ ‖pfqTerm 𝕜 A B κ X‖ < ∞` (Muirhead, statement after Definition 7.3.1,
  pp. 258–259; Gross–Richards, Theorem 6.3 (1)–(2), p. 804; Faraut–Korányi, Proposition XV.1.1,
  p. 318; Koev–Edelman, p. 834).
- **Locally uniform convergence** (`tendstoLocallyUniformlyOn_partialPFQ`): the set of `X` with
  `PFQRegion A B X` is open, the partial sums `partialPFQ 𝕜 N A B` converge to `pfq 𝕜 A B` locally
  uniformly on it, and `pfq 𝕜 A B` is continuous there.
- **Divergence** (`not_summable_pfqTerm`): if no upper parameter is a nonpositive integer and `B` is
  admissible, the series diverges at every self-adjoint `X ≠ 0` when `p ≥ q + 2`, and at every
  self-adjoint `X` with spectral radius greater than `1` when `p = q + 1`, semidefinite or not
  (Muirhead, p. 259; Gross–Richards, Theorem 6.3 (2)–(3), p. 804, and 6.9, p. 808, where both
  statements for the case `p ≥ q + 2` are printed as `p > q`; the comparison series of 6.9 gives
  `p > q + 1`). For self-adjoint `X`, `¬ SpecBound X 1` says that the spectral radius exceeds `1`.

`PFQRegion` is a region of absolute convergence, not the exact set of convergence: for
`p = q + 1` the series can converge absolutely at spectral radius `1` (at `m = 1`,
`₂F₁(1, 1; 3; 1) = Σ_k 2/((k + 1)(k + 2)) = 2`), and a terminating series converges everywhere.
The sphere of spectral radius `1` is not treated here (*Beyond this roadmap*).

*Proof route.* The route differs from that of Gross–Richards §§6.4–6.11: here the bound of
ZonalPolynomialsOfMatrixArgument §3.3 and the degree sums of 1.3 give the region directly. Reduce to
the eigenvalues `x` by `K`-invariance; `ρ = max |xᵢ|`. §3.3 gives `|C_κ(X)| ≤ C_κ(I) ρ^|κ|`, and
`Σ_(|κ|=k) C_κ(I) = m^k` (trace normalization at `I`). With `c = |a| + 2θ(m − 1)` every factor obeys
`|a − θ i + j| ≤ c − θ i + j`, so `|[a]_κ| ≤ [c]_κ`. Lower parameters are compared with
`[c′]_κ`, `c′ = r + 1`, `r = θ(m − 1)`, factor by factor, using `c′ − θ i + j ≥ 1 + j`. For an
admissible `b` with `|b| ≤ β` and `j ≥ J = ⌈β + r⌉ + 1`, `|b − θ i + j| ≥ j − β − r ≥ 1`, so
`(c′ − θ i + j)/|b − θ i + j| ≤ 1 + (c′ + β + r)/(j − β − r)`, and the product over
`J ≤ j < κᵢ` is at most `C (1 + κᵢ)^(c′+β+r)` (compare `Σ 1/(j − β − r)` with `log(1 + κᵢ)`);
each of the at most `m J` factors with `j < J` is nonzero by admissibility, so their ratios are
bounded by a constant. Hence `[c′]_κ ≤ P(|κ|) |[b]_κ|` with `P(k) = C′ (1 + k)^(m(c′+β+r))`. A
lower bound `|b − θ i + j| ≥ (j + 1)/2` alone would leave a factor `2^|κ|` here. In the same way
each ratio `[c]_κ/[c′]_κ` is at most `(e (1 + |κ|))^(m|c − c′|)`, and
`[c′]_κ ≥ ∏ᵢ κᵢ! ≥ |κ|!/m^|κ|`. Pair each upper parameter with a lower one. For `p ≤ q` the
`q − p` unpaired lower parameters contribute at most `(m^k/k!)^(q−p)`, and the degree-`k` terms sum
to at most `P̃(k) (m^k/k!)^(q−p) (m ρ)^k/k!`, summable for every `ρ`. For `p = q + 1` the unpaired
upper parameter contributes `[c]_κ`, and 1.3 gives
`Σ_(|κ|=k) [c]_κ C_κ(I) ρ^k/k! = (m c)_k ρ^k/k!`, so the degree-`k` terms sum to at most
`P̃(k) (m c)_k ρ^k/k!`, summable for `ρ < 1`; here `P̃` is a polynomial. These bounds are uniform on
`SpecBound X r` for fixed `r`, which gives locally uniform convergence by the Weierstrass test
(`tendstoUniformlyOn_tsum`) and continuity of the limit from the continuity of each `C_κ`.
Openness: `SpecBound X r` for some `r < 1` is the open condition `ρ(X) < 1`. Divergence: the
one-row terms are unbounded. At `a = θ` every `[θ]_κ` with two or more rows has the factor
`θ − θ · 1 + 0 = 0`, so the binomial series of ZonalPolynomialsOfMatrixArgument §5.3 at `t X`
reads `Σ_k d_k t^k = ∏ᵢ (1 − xᵢ t)^(−θ)` with `d_k = (θ)_k C_(k)(X)/k!`, for `|t| ρ < 1`. As real
`t → 1/xᵢ` with `|xᵢ| = ρ > 0`, the right side tends to `+∞` (the factors with `xⱼ = xᵢ` blow up and
the others tend to `1 − xⱼ/xᵢ > 0`). If `|d_k| ≤ C s^k` for all `k` with some `s < ρ`, the left
side would stay below `C/(1 − s/ρ)`; so `|d_k| > s^k` for infinitely many `k`, for every `s < ρ`.
Since no `a ∈ A` and no `b ∈ B` is a nonpositive integer, `|(a)_k/(b)_k| ≥ c k^(−N)` for constants
`c > 0`, `N`, and `[a]_(k) = (a)_k`; so the one-row term
`∏(a)_k/∏(b)_k · d_k/(θ)_k` has modulus at least `c′ k^(−N′) ((k − 1)!)^(p−q−1) s^k` along a
subsequence, which is unbounded for `s > 1` when `p = q + 1` and for every `s > 0` when
`p ≥ q + 2`. The one-row partitions are infinitely many distinct indices, so the family is not
summable.

*Needs:* 1.3; ZonalPolynomialsOfMatrixArgument §§3.3, 4.2, 5.3; Mathlib
`Summable.of_norm_bounded`, `tendstoUniformlyOn_tsum`, `Matrix.IsHermitian.eigenvalues`.

**Checks.**
- `m = 1`: the region is Mathlib's: `Complex.radius_regularizedHGFunSeries_eq_top` for `p ≤ q`
  and `Complex.radius_regularizedHGFunSeries_eq_one` for `p = q + 1`.
- `SpecBound X r` is `ρ(X) ≤ r`: at `X = diag(0.5, −0.8)` it holds for `r = 0.8` and fails for
  `r = 0.79`.
- Negative control: the one-sided condition `X ≤ r I` accepts `diag(−5, 0)` at `r = 1`;
  `SpecBound` rejects it, since `I + X` is not semidefinite.
- `PFQRegion {0.7, 1.3} {2.1} X` holds at `diag(0.5, −0.8)` and fails at `diag(0.5, −1)` (no
  `r < 1`); with `A = {−2, 1.3}` it holds at every `X` (termination).
- `₂F₁(0.7, 1.3; 2.1; diag(0.8, −0.6))`, `m = 2`: partial sums through `|κ| = 20, 30, 40, 50, 60`
  are `1.4505510, 1.4513263, 1.4513834, 1.4513881, 1.4513885` (`ℝ`) and
  `1.4050203, 1.4056800, 1.4057286, 1.4057325, 1.4057328` (`ℂ`), converging.
- Divergence, `m = 2`, `₂F₁(0.7, 1.3; 2.1; ·)`: the one-row terms at `diag(1.2, 0.3)` grow,
  `0.47, 1.4, 26, 640` at `k = 10, 20, 40, 60` (`ℝ`); at `diag(0.9, 0.5)` they decay,
  `3.5·10⁻², 5.9·10⁻³, 3.4·10⁻⁴, 2.6·10⁻⁵`.
- `p ≥ q + 2`, `₃F₁(0.7, 1.3, 0.4; 2.1; diag(0.1, 0))`: the one-row terms are `2.6·10⁻⁶`,
  `5.7·10⁻⁵`, `6.1·10⁴`, `3.1·10¹⁸` at `k = 10, 20, 40, 60`, in both fields.
- Indefinite arguments, `m = 2`, `₂F₁(0.7, 1.3; 2.1; ·)`, one-row terms at
  `k = 10, 20, 40, 60, 120`: at `diag(1.2, −0.5)` they are `0.33, 1.0, 19, 460, 1.2·10⁷` (`ℝ`) and
  `0.28, 0.86, 16, 390, 1.0·10⁷` (`ℂ`); at `diag(1.1, −1.1)`, where the odd ones vanish,
  `0.23, 0.30, 0.97, 4.2, 600` (`ℝ`) and `0.17, 0.21, 0.69, 3.0, 430` (`ℂ`); at
  `diag(0.9, −0.5)`, inside the region, they decay to `1.2·10⁻⁸` (`ℝ`) and `9.5·10⁻⁹` (`ℂ`).
- `₃F₁(0.7, 1.3, 0.4; 2.1; diag(0.1, −0.1))`: the one-row terms at `k = 40, 60, 120` are
  `8.6·10⁴, 4.4·10¹⁸, 1.1·10⁷⁵` (`ℝ`) and `6.1·10⁴, 3.1·10¹⁸, 7.8·10⁷⁴` (`ℂ`).
- The factor-by-factor comparison: for `m = 2` and `b ∈ {0.25, −1.3 + 0.4i, −2.7}`,
  `log([c′]_κ/|[b]_κ|)/log(1 + |κ|)` at `|κ| = 50, …, 800` stays below the route's exponent
  `m(c′ + β + r)` for one row and for two equal rows, in both fields; the largest values,
  `7.48` against `9.4` (`ℝ`) and `8.20` against `11.4` (`ℂ`), are at `b = −2.7` with two rows of
  length `400`, and tend to `2(c′ − b)`, that is `8.4` and `9.4`. The one-row factor
  `∏_(j<400) (c′ + j)/((j + 1)/2)` of the bound `(j + 1)/2` is `2^400` times `22.6` (`ℝ`) and
  `401` (`ℂ`).
- The one-row generating function `Σ_k (θ)_k C_(k)(x) t^k/k! = ∏ᵢ (1 − xᵢ t)^(−θ)`: at
  `x = (3/7, −2)`, coefficients through `t⁵` agree exactly in both fields.
- Negative control: a series whose upper parameter `1/2` is not a nonpositive integer does not
  terminate even though `[1/2]_κ = 0` for every `κ` with two rows at `θ = 1/2`, `m = 2`:
  `₁F₀(1/2; diag(0.5, −0.3))` sums its one-row terms to `1.24034735`, which is
  `Δ(I − X)^(−1/2)`.

### 2.2 Grouping by degree and elementary values

- **Degree expansion** (`hasSum_degree`): for admissible `B` and `X` in the region,
  `Σ_k Σ_(|κ|=k) pfqTerm 𝕜 A B κ X = pfq 𝕜 A B X`; the degree-`0` group is `1` and the degree-`1`
  group is `(∏ a/∏ b) tr X` (Koev–Edelman, (1.4), p. 834, for the truncation by degree;
  Muirhead, Definition 7.3.1, p. 258).

Consumed in prose: `₀F₀(X) = exp(tr X)` for every self-adjoint `X` and `₁F₀(a; X) = Δ(I − X)^(−a)`
for `−I < X < I` (Muirhead, (3) and (4), p. 259; Gross–Richards, Examples 6.2, pp. 803–804;
Forrester, (13.3)–(13.4), p. 593), which are the exponential expansion of
ZonalPolynomialsOfMatrixArgument §4.2 and its binomial series §5.3 in the notation of this
roadmap; at scalar matrices, `pFq(A; B; tI) = Σ_k t^k Σ_(|κ|=k) hgWeight θ A B κ · C_κ(I)/k!`, so
that `₁F₀(a; tI) = (1 − t)^(−m a)` for `|t| < 1` by 1.3 (Koev–Edelman, Algorithm 4.1, p. 839,
evaluates this case); `pfq 𝕜 A B 0 = 1`; and `pfq` is `K`-invariant.

*Proof route.* Absolute convergence (2.1) allows the regrouping by `|κ|`
(`HasSum.sigma` over the finite sets `shapes m k`). The degree-`0` group is the empty partition,
with `hgWeight = 1`, `C_0 = 1`; the degree-`1` group is `κ = (1, 0, …)` with `[a]_(1) = a`, and
`C_(1)(X) = tr X` by the trace normalization at `k = 1`.

*Needs:* 2.1; ZonalPolynomialsOfMatrixArgument §4.2; Mathlib `HasSum.sigma`.

**Checks.**
- Degree one, `A = {0.7, 1.3}`, `B = {2.1}`, `X = diag(0.8, −0.6)`: `0.0866667` in both fields,
  equal to `0.7 · 1.3/2.1 · 0.2`.
- `₀F₀(diag(0.8, −0.6))` through `|κ| = 60` is `1.22140276`, equal to `e^0.2`, in both fields.
- `₁F₀(0.7; 0.45 I)`, `m = 2`: `2.30936317` in both fields, equal to `(0.55)^(−1.4)`.
- Negative control: `₂F₁(0.7, 1.3; 2.1; 0.45 I)` is `1.64848` (`ℝ`) and `1.67546` (`ℂ`), not the
  product `₂F₁(0.7, 1.3; 2.1; 0.45)² = 1.63453` of scalar functions of the eigenvalues; among
  these functions only `₀F₀` and `₁F₀` factor over the eigenvalues.

### 2.3 Bordering with zeros and rank one

- **Stability of zonal polynomials** (`zonal_padZero`): for a partition `κ` with at most `m + 1`
  parts and self-adjoint `X`, `C_κ(diag(X, 0)) = C_(κ₁,…,κ_m)(X)` when `κ_(m+1) = 0` and `0`
  otherwise.
- **Stability of the series** (`pfq_padZero`): `pfq 𝕜 A B (padZero X) = pfq 𝕜 A B X`, with no
  hypothesis on the parameters.
- **Rank one** (`pfq_rankOne`): if no lower parameter is a nonpositive integer and `p ≤ q`, or
  `p = q + 1` and `|x| < 1`, then `pFq(A; B; diag(x, 0, …, 0))` is the scalar
  `Complex.generalizedHypergeometric A B x` (Muirhead, p. 259, and Forrester, p. 592, for `m = 1`).

The stability of the zonal polynomials is a statement about the objects of
ZonalPolynomialsOfMatrixArgument and belongs with its Layer 6, next to the branching rule of its
§6.2 from which it is proved; it is stated here because the stability of the series rests on it
and that roadmap does not state it, as 5.1 does for the alternant form.

*Proof route.* Stability: by `K`-invariance it suffices to take `X` diagonal; by
ZonalPolynomialsOfMatrixArgument §4.1, `C_κ` at a diagonal matrix is a constant times the Jack
polynomial `P_κ` at `α = 1/θ`, and the branching rule of ZonalPolynomialsOfMatrixArgument §6.2
with last variable `0` keeps only the term `μ = κ`, which needs `κ_(m+1) = 0` (interlacing). The
constants `α^k k!/c′_κ(α)` do not depend on the number of variables. Series: the map
`κ ↦ (κ, 0)` is injective from partitions with `m` parts into those with `m + 1` parts, and the
terms outside its range vanish; `Function.Injective.tsum_eq` identifies the two `tsum`s whatever
their summability. Rank one: repeat stability down to `m = 0`, so only one-row partitions
survive, with `C_(k)(diag(x)) = x^k` and `[a]_(k) = (a)_k`; the series is then the scalar series
of Mathlib's `Complex.regularizedHGFunCoeff` times `∏ Γ(b)`, which is Tau Ceti's function in
the stated cases.

*Needs:* ZonalPolynomialsOfMatrixArgument §§4.1, 6.2; Mathlib `Function.Injective.tsum_eq`,
`Complex.regularizedHGFunCoeff`; Tau Ceti `Complex.generalizedHypergeometric`.

**Checks.**
- `C^(3)(x, 0) = C^(2)(x)` for all `|κ| ≤ 6`, `x = (3/7, −2)`, both fields, exactly; at
  `x = (−5/3, 0, 0)` and `|κ| = 4` only `(4)` survives, with value `625/81 = (−5/3)^4`.
- Rank one, `m = 2` and `3`, both fields: `₁F₁(0.7; 2.3; 2.5) = 2.67958258`,
  `₂F₁(0.7, 1.3; 2.1; −0.8) = 0.76533540`, `₀F₁(; 1.6; −3) = −0.04963147`, equal to mpmath's scalar
  values (at `m = 3` the `₂F₁` partial sum through `|κ| = 40` is off by
  `9·10⁻⁷`, the truncation error at `|x| = 0.8`).
- Negative control: at rank two, `₁F₁(0.7; 2.3; diag(2.5, 0.4)) = 2.97785` (`ℝ`), not the scalar
  value `3.28088` at the trace `2.9`.
- Negative control: padding with ones is not stable; `C_(2)(I₃) = 5` and `C_(2)(I₂) = 8/3` at
  `α = 2`.

### 2.4 Termination

- **Terminating series** (`pfq_eq_sum_of_neg_nat`): if `−N ∈ A`, then for every self-adjoint `X`
  and all lower parameters, `pfq 𝕜 A B X` is the finite sum of `pfqTerm 𝕜 A B κ X` over
  `|κ| ≤ m N` (Muirhead, p. 258; Constantine, (25)–(27), p. 1276).

Faraut and Korányi (§XV.1, p. 318) state that the series is finite when every upper parameter
lies in the set of zeros of some `(a)_κ`; for half-integers `a = θ i − N` with `i ≥ 1` the series
does not terminate (the negative control of 2.1), and only `−N ∈ A` gives termination.

*Proof route.* `[−N]_κ` contains the factor `−N + N = 0` (row `0`, column `N`) when `κ₀ > N`; so
`hgWeight θ A B κ = 0` there, whatever `B` is (`0/x = 0` in Lean), and the remaining partitions
have `|κ| ≤ m N`. The `tsum` of a function supported on a finite set is the finite sum
(`tsum_eq_sum`).

*Needs:* Mathlib `tsum_eq_sum`.

**Checks.**
- `₂F₁(−N, 7/3; 17/5; I)`, `m ≤ 3`, `N ≤ 3`, both fields: the finite sum is computed exactly in
  4.5.
- `m = 1`: Tau Ceti's terminating scalar series.
- Negative control: `[−2]_(2,2) = (−2)(−1)(−2.5)(−1.5) ≠ 0` at `θ = 1/2`: rows below the first do
  not terminate by themselves, so the bound is `m N` and not `N`.

## Layer 3: two matrix arguments

### 3.1 The averaging identity for the series

- **Absolute convergence** (`summable_norm_pfqTwo`): for admissible `B` and `(X, Y)` in
  `PFQRegion₂ A B X Y`, the series `pfqTwo 𝕜 A B X Y` converges absolutely.
- **Averaging** (`integral_pfq_sqrtConj`): for admissible `B`, positive semidefinite `X`, every
  self-adjoint `Y` and `(X, Y)` in the region,
  `∫_K pFq(A; B; X^(1/2) k Y kᴴ X^(1/2)) dk = pFq(A; B; X, Y)` (Muirhead, Definition 7.3.2,
  p. 259, and Theorem 7.3.3, p. 260).

In prose: `pFq(A; B; X, Y) = pFq(A; B; Y, X)` and `pFq(A; B; X, I) = pFq(A; B; X)` (Muirhead, (6),
p. 260), from `C_κ(I) = zonalAtOne`.

*Proof route.* Convergence as in 2.1, with `|C_κ(X) C_κ(Y)/C_κ(I)| ≤ C_κ(I) (r s)^|κ|`. Averaging:
the integrand is the absolutely convergent series of 2.1 (the spectral radius of
`X^(1/2) k Y kᴴ X^(1/2)` is at most `r s`); integrate term by term over the probability measure
(`MeasureTheory.integral_tsum_of_summable_integral_norm`) and apply the averaging identity of
ZonalPolynomialsOfMatrixArgument §5.1 to each term.

*Needs:* 2.1; ZonalPolynomialsOfMatrixArgument §§3.3, 5.1; Mathlib
`MeasureTheory.integral_tsum_of_summable_integral_norm`.

**Checks.**
- `m = 2`, exact quadrature over `K` (96 angles for `ℝ`, `96 × 96` Gauss–Legendre and angle nodes
  for `ℂ`), `₁F₁(0.7; 2.3; ·)`: `X = [[2, 1], [1, 2]]`, `Y = diag(1, −2)` (`ℝ`) and
  `X = [[2, 1 + i], [1 − i, 3]]`, `Y = [[1, i], [−i, −2]]` (`ℂ`): average and `pfqTwo` are
  `1.14718195` (`ℝ`) and `2.69422830` (`ℂ`), agreeing to `10⁻¹⁴`.
- `₂F₁(0.7, 1.3; 2.1; ·)` at `X = [[0.5, 0.2], [0.2, 0.4]]`, `Y = diag(1, −0.8)` (`ℝ`,
  `ρ(X) ρ(Y) = 0.656`) and `X = [[0.5, 0.2i], [−0.2i, 0.4]]`, `Y = [[0.6, 0.3], [0.3, −0.7]]` (`ℂ`,
  `ρ(X) ρ(Y) = 0.503`): `1.12848283` and `1.01297093` on both sides.
- `PFQRegion₂` for `₂F₁` holds at these pairs (`r s < 1`) and at `X = 0` for every `Y`; it fails
  for the first pairs, where `ρ(X) ρ(Y)` is `6` and `9.2`, which is why those use `₁F₁`.
- Negative control: `pFq` at the products `xᵢ yᵢ` of the ordered eigenvalues, without the
  average, gives `2.32876` (`ℝ`) and `12.15586` (`ℂ`) for the first pair.

### 3.2 The orbital integral of the exponential

- **Orbital integral** (`integral_exp_pairing_conj`): for all self-adjoint `X` and `Y`,
  `∫_K exp(Re tr(X k Y kᴴ)) dk = ₀F₀(X, Y)`, that is `pfqTwo 𝕜 0 0 X Y` (Muirhead, Theorem 7.3.3,
  p. 260, for `p = q = 0` and positive definite `X`).

In prose: for `𝕜 = ℂ` and eigenvalues `x`, `y` with distinct entries,
`₀F₀(diag(x), diag(y)) = (∏_(j<m) j!) det[exp(xᵢ yⱼ)]/(Δ(x)Δ(y))`, the Harish-Chandra–Itzykson–
Zuber integral of [RandomMatrices](../RandomMatrices/README.md) §5.4 at `t = 1` (Forrester,
Proposition 11.6.1, p. 532); and, for `X`, `Y` diagonal with eigenvalues `x`, `y`, `₀F₀(X, Y)` is
the kernel `J_θ(x, y) = Σ_λ C_λ(x) C_λ(y)/(|λ|! C_λ(1^m))` of
[JackIntegralTransforms](../JackIntegralTransforms/README.md) §1.2 at `k = θ`.

*Proof route.* For positive semidefinite `X`, take `A = B = 0` in 3.1 and use
`₀F₀(Z) = exp(tr Z)` (2.2) with `tr(X^(1/2) k Y kᴴ X^(1/2)) = tr(X k Y kᴴ)`. For general `X`,
expand the exponential and integrate term by term (the series of `exp` converges uniformly on the
compact group): the left side is `Σ_k ∫_K (Re tr(X k Y kᴴ))^k/k! dk`, and the `k`-th term is a
homogeneous polynomial of degree `k` in `X`, as is `Σ_(|κ|=k) C_κ(X) C_κ(Y)/(k! C_κ(I))`. Applying
the semidefinite case to `t X`, `t ≥ 0`, and comparing coefficients of `t^k` shows that the two
polynomials agree on the open cone, hence everywhere (`MvPolynomial.funext_set` on coordinates of
`Herm 𝕜 m`); summing over `k` with 3.1's absolute convergence gives the identity.

*Needs:* 2.2, 3.1; Mathlib `MvPolynomial.funext_set`; Tau Ceti `TauCeti.haarProb`,
`Matrix.UnitaryGroup.selfAdjointConj`.

**Checks.**
- `m = 2`, exact quadrature: `X = diag(1, −2)`, `Y = [[0.5, 0.7], [0.7, 1]]` (`ℝ`); and
  `X = [[1, i], [−i, −2]]`, `Y = [[0.5, 1 − i], [1 + i, 1]]` (`ℂ`): integral and series are
  `1.26933758` (`ℝ`) and `8.08868134` (`ℂ`).
- `ℂ`, the same pair: the determinant of RandomMatrices §5.4 with `c₂ = 1` is `8.08868134`.
- Negative control: the determinant formula is special to `ℂ`; at the real pair it gives
  `0.97353`, against the real integral `1.26934`.

## Layer 4: integral transforms and limits

### 4.1 The Laplace recurrence

- **Laplace recurrence** (`laplace_pfq`): let `B` be admissible, `S` in the cone and
  `Re a > θ(m − 1)`. If the series terminates, or `p < q` and `Y` is self-adjoint, or `p = q` and
  either `Y` is positive semidefinite with `S − Y` in the cone or `−Y` is positive semidefinite with
  `S + Y` in the cone, then
  `∫ exp(−tr S X) Δ(X)^a pFq(A; B; X^(1/2) Y X^(1/2)) d_*X` converges absolutely and equals
  `Γ_m(a) Δ(S)^(−a) pFq(a, A; B; S^(−1/2) Y S^(−1/2))` (Muirhead, Theorem 7.3.4, (8), p. 260;
  Gross–Richards, Theorem 6.13, p. 809; Faraut–Korányi, Proposition XV.1.3, p. 319).

*Proof route.* Expand `pFq` and integrate term by term with ZonalPolynomialsOfMatrixArgument
§5.4, which gives `[a]_κ Γ_m(a) Δ(S)^(−a) C_κ(S^(−1/2) Y S^(−1/2))` for the term of `κ`.
Domination for `p < q`: by ZonalPolynomialsOfMatrixArgument §3.3,
`|C_κ(X^(1/2) Y X^(1/2))| ≤ C_κ(I) ρ(X^(1/2) Y X^(1/2))^|κ|`, and
`ρ(X^(1/2) Y X^(1/2)) ≤ ‖Y‖ ρ(X) ≤ ‖Y‖ tr X` for positive semidefinite `X`, with `‖Y‖ = ρ(Y)`, so
`|C_κ(X^(1/2) Y X^(1/2))| ≤ C_κ(I) ‖Y‖^|κ| (tr X)^|κ|`; expanding `(tr X)^k = Σ_(|λ|=k) C_λ(X)`
and applying §5.4 at `Y = I` and real `Re a` gives
`∫ exp(−tr S X) Δ(X)^(Re a) (tr X)^k d_*X ≤ Γ_m(Re a) Δ(S)^(−Re a) (m Re a)_k ‖S⁻¹‖^k` (1.3), so the
term of `κ` is bounded by `|hgWeight| C_κ(I) (m Re a)_k (‖Y‖ ‖S⁻¹‖)^k/k!` up to a constant, and
the bounds of 2.1 for `p < q` make the sum finite. For `p = q` and `εY` positive semidefinite
(`ε = ±1`) the terms `C_κ(X^(1/2) (εY) X^(1/2))` are nonnegative (ZonalPolynomialsOfMatrixArgument
§4.2) and `C_κ(X^(1/2) Y X^(1/2)) = ε^|κ| C_κ(X^(1/2) (εY) X^(1/2))` by homogeneity, so Tonelli and
§5.4 at `Re a` reduce the domination to the absolute convergence (2.1) of a `(p + 1, q)` series at
`S^(−1/2) (εY) S^(−1/2)`, whose spectrum lies in `[0, 1)` because `S − εY` is in the cone. The
terminating case is a finite sum.

*Needs:* 1.3, 2.1, 2.4; ZonalPolynomialsOfMatrixArgument §§3.3, 4.2, 5.4; Mathlib
`MeasureTheory.integral_tsum_of_summable_integral_norm`.

**Checks.**
- `m = 1`: `∫_0^∞ e^(−s x) x^a ₀F₁(; b; x y) dx/x = Γ(a) s^(−a) ₁F₁(a; b; y/s)`.
- `m = 2`, Wishart Monte Carlo (`100000` samples; `S = [[1.5, 0.3], [0.3, 1]]` and `X` Wishart
  with `n = 5` degrees of freedom and covariance `(2S)⁻¹` over `ℝ`, `a = 5/2`;
  `S = [[1.5, 0.3i], [−0.3i, 1]]` and `X` complex Wishart with `n = 3` and covariance `S⁻¹` over
  `ℂ`, `a = 3`), `₀F₁(; 1.7; ·)`, indefinite `Y = [[0.8, 0.2], [0.2, −1.1]]`: the mean of
  `₀F₁(; 1.7; X^(1/2) Y X^(1/2))` is `0.2124 ± 0.0020` against
  `₁F₁(a; 1.7; S^(−1/2) Y S^(−1/2)) = 0.2106` (`ℝ`), and `−0.1021 ± 0.0024` against `−0.1012` (`ℂ`).
- `p = q = 0`, `Y = [[0.6, 0.1], [0.1, 0.3]]` below `S`: `E etr(X Y) = Δ(I − S⁻¹ Y)^(−a)`:
  `8.73 ± 0.06` against `8.829` (`ℝ`, `1.8σ`) and `19.01 ± 0.35` against `18.829` (`ℂ`).
- `p = q = 1`, `−Y = [[0.3, 0.05], [0.05, 0.15]]` positive semidefinite, same `X` and `a`: the
  mean of `₁F₁(0.7; 1.3; X^(1/2) Y X^(1/2))` is `0.64989 ± 0.00037` against
  `₂F₁(a, 0.7; 1.3; S^(−1/2) Y S^(−1/2)) = 0.64963` (`ℝ`) and `0.56177 ± 0.00043` against
  `0.56165` (`ℂ`); `p = q = 0`, `Y = −[[1, 0.2], [0.2, 0.5]]`: `0.10313 ± 0.00034` against
  `Δ(I − S⁻¹ Y)^(−a) = 0.10301` (`ℝ`) and `0.05892 ± 0.00024` against `0.05909` (`ℂ`).
- Negative control: dropping the parameter `a` (the value `₀F₁(; 1.7; S^(−1/2) Y S^(−1/2))`)
  gives `0.5467` (`ℝ`) and `0.5129` (`ℂ`), far outside the errors; in the `−Y` check it gives
  `0.82888` (`ℝ`) and `0.81284` (`ℂ`).

### 4.2 The beta recurrence

- **Beta recurrence** (`beta_pfq`): for admissible `B`, `Re a, Re b > θ(m − 1)` and `Y` in
  `PFQRegion A B Y`, `∫_(0<U<I) Δ(U)^(a−h) Δ(I − U)^(b−h) pFq(A; B; U^(1/2) Y U^(1/2)) dU`
  converges absolutely and equals `Γ_m(a)Γ_m(b)/Γ_m(a + b) · pFq(a, A; a + b, B; Y)`
  (Faraut–Korányi, Proposition XV.1.4, pp. 319–320; Muirhead, Theorem 7.4.2, p. 264, for `₁F₁`
  and `₂F₁`; Gross–Richards, Proposition 6.11 and Example 6.12, pp. 808–809).

*Proof route.* For `0 < U < I`, the spectral radius of `U^(1/2) Y U^(1/2)` is at most that of
`Y`, so the series converges absolutely and uniformly in `U` (2.1); integrate term by term with
the beta integral of ZonalPolynomialsOfMatrixArgument §5.5, whose `[a]_κ/[a + b]_κ` is the new
coefficient. `a + b` is admissible because `Re(a + b) > 2θ(m − 1)`.

*Needs:* 2.1; ZonalPolynomialsOfMatrixArgument §5.5; GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2.

**Checks.**
- `m = 1`: `∫_0^1 u^(a−1) (1 − u)^(b−1) ₁F₁(a₁; b₁; u y) du = B(a, b) ₂F₂(a₁, a; b₁, a + b; y)`.
- `m = 2`, matrix-beta Monte Carlo (`U = (W₁ + W₂)^(−1/2) W₁ (W₁ + W₂)^(−1/2)` with independent
  Wisharts, `a = 2`, `b = 3` in both fields), `₁F₁(0.7; 1.9; ·)`,
  `Y = [[1.5, 0.4], [0.4, −2]]` (`ℝ`), `[[1.5, 0.4i], [−0.4i, −2]]` (`ℂ`): the mean is
  `1.00256 ± 0.00062` against `₂F₂(0.7, a; 1.9, a + b; Y) = 1.00212` (`ℝ`) and
  `1.01395 ± 0.00067` against `1.01319` (`ℂ`).
- Negative control: the lower parameter `b` in place of `a + b` gives `1.05807` (`ℝ`) and
  `1.10948` (`ℂ`).

### 4.3 The two-argument Laplace recurrence

- **Two-argument Laplace recurrence** (`laplace_pfqTwo`): let `B` be admissible, `S` in the cone
  and `Re a > θ(m − 1)`. If the series terminates, or `p < q`, or `p = q` and `−r I ≤ S⁻¹ ≤ r I`,
  `−s I ≤ Y ≤ s I` with `r s < 1`, then
  `∫ exp(−tr S X) Δ(X)^a pFq(A; B; X, Y) d_*X` converges absolutely and equals
  `Γ_m(a) Δ(S)^(−a) pFq(a, A; B; S⁻¹, Y)` (Muirhead, Theorem 7.3.4, (9), p. 260).

*Proof route.* Term by term: ZonalPolynomialsOfMatrixArgument §5.4 at `Y = I` gives
`∫ exp(−tr S X) Δ(X)^a C_κ(X) d_*X = [a]_κ Γ_m(a) Δ(S)^(−a) C_κ(S⁻¹)`; the terms are dominated
by `|hgWeight| [Re a]_κ C_κ(S⁻¹) |C_κ(Y)|/(|κ|! C_κ(I))`, nonnegative factors since `C_κ(X) ≥ 0`
on the cone, and summable by 2.1 for the `(p + 1, q)` series.

*Needs:* 2.1, 3.1; ZonalPolynomialsOfMatrixArgument §§3.3, 4.2, 5.4.

**Checks.**
- `m = 2`, Wishart Monte Carlo as in 4.1, `₀F₁(; 1.7; X, Y)` with `Y = [[0.8, 0.2], [0.2, −1.1]]`:
  the mean is `0.5754 ± 0.0018` against `₁F₁(a; 1.7; S⁻¹, Y) = 0.5740` (`ℝ`) and
  `0.0844 ± 0.0026` against `0.0842` (`ℂ`).
- `Y = I`: 4.3 reduces to 4.1 with `Y = I`.
- Negative control: `S` in place of `S⁻¹` gives `0.3670` (`ℝ`) and `−0.4842` (`ℂ`).

### 4.4 Confluence

- **Upper confluence** (`tendstoLocallyUniformly_pfq_upper`): for admissible `B` and `p ≤ q`,
  `pFq(c, A; B; X/c) → pFq(A; B; X)` as the real `c → ∞`, locally uniformly on all self-adjoint
  `X` (Muirhead, (8)–(9), p. 265, for `₂F₁ → ₁F₁` and `₁F₁ → ₀F₁`; Forrester, (13.5), p. 593).
- **Lower confluence** (`tendstoLocallyUniformlyOn_pfq_lower`): for admissible `B` and
  `p ≤ q + 1`, `pFq(A; c, B; c X) → pFq(A; B; X)` as the real `c → ∞`, locally uniformly on the
  region `PFQRegion A B X`. This is an adaptation of the upper limit to a lower parameter; the
  sources print only upper limits.

*Proof route.* For each `κ`, `[c]_κ/c^|κ| → 1` as `c → ∞`. Upper limit: each factor of
`[c]_κ/c^|κ|` is `1 + (j − θ i)/c`, of modulus at most `1 + j/c₀ = (c₀ + j)/c₀` for
`c ≥ c₀ ≥ θ(m − 1)`, and `c₀ + j ≤ c₀ + θ(m − 1) − θ i + j`, so
`|[c]_κ/c^|κ|| ≤ ∏ᵢ (c₀)_(κᵢ)/c₀^|κ| ≤ [c₀ + θ(m − 1)]_κ/c₀^|κ|`. The terms at `(c, X/c)` are then
dominated by those of the `(p + 1, q)` series with the extra upper parameter `c₀ + θ(m − 1)` at
`X/c₀`, which converges absolutely and uniformly on a compact set once `c₀` exceeds its
spectral radius (2.1). Lower limit: each factor of `c^|κ|/[c]_κ` is at most
`(1 − θ(m − 1)/c₀)⁻¹` for `c ≥ c₀ > θ(m − 1)`, so the terms are dominated by those of
`pFq(A; B; ·)` with an extra factor `λ^|κ|`, `λ` close to `1`, absolutely and uniformly
convergent on compact subsets of the region (2.1). Dominated convergence for series (Tannery's
theorem) gives the locally uniform limits.

*Needs:* 2.1; Mathlib `tendsto_tsum_of_dominated_convergence`.

**Checks.**
- `m = 2`, `X = diag(1.7, −0.9)`, `₂F₁(0.7, c; 1.9; X/c)` at `c = 10, 100, 1000`:
  `1.7302, 1.6429, 1.6353` against `₁F₁(0.7; 1.9; X) = 1.6344` (`ℝ`); `1.8654, 1.7902, 1.7838`
  against `1.7830` (`ℂ`).
- Lower, `X = diag(0.6, −0.5)`, `₁F₁(0.7; c; c X)`: `1.3341, 1.4140, 1.4281` (`ℝ`) and
  `1.3510, 1.4163, 1.4284` (`ℂ`) against `₁F₀(0.7; X) = 1.4298620`.
- `m = 1`: the scalar confluence limits of SpecialFunctionsGeneralizedHypergeometric §2.1.
- Negative control: without the rescaling the limit is not `₁F₁(0.7; 1.9; X)`, since the
  degree-one term `0.7 c tr X/1.9` of `₂F₁(0.7, c; 1.9; X)` is unbounded when `tr X ≠ 0`. At
  `X = diag(0.5, 0.3)` the values at `c = 2, 5, 10` are `2.175, 9.085, 193.8` (`ℝ`) and
  `2.168, 6.596, −53.48` (`ℂ`), against `₁F₁(0.7; 1.9; X) = 1.35543` (`ℝ`) and `1.34250` (`ℂ`); at
  `X = diag(−0.5, −0.3)` they tend to `0`: `0.6121, 0.3217, 0.1384, 0.0477` (`ℝ`) and
  `0.6114, 0.2960, 0.0986, 0.0215` (`ℂ`) at `c = 2, 5, 10, 20`, against `0.75168` and `0.74524`.

### 4.5 The terminating Gauss sum

- **Terminating Gauss sum** (`pfq_neg_nat_at_one`): for every natural `N`, complex `b` and
  admissible `c`, `₂F₁(−N, b; c; I) = [c − b]_(N^m)/[c]_(N^m)` (Forrester, (13.14), p. 594, at
  `a = −N`, in eigenvalue form with `j/α = θ j`; there under the conditions of its Selberg-integral
  derivation, here for every complex `b` and admissible `c`).

This is an identity of rational functions of `b` and `c`; no inequality on the parameters is
needed. 4.2 contains the Euler integral of `₂F₁` on the spectral ball (Muirhead, Theorem 7.4.2,
(5), p. 264); the non-terminating Gauss sum at `I` and the continuation of `₂F₁` beyond the ball
by its Euler integral are GaussAndConfluentFunctionsOfMatrixArgument §2.1 and Layer 1, and are not
used here.

*Proof route.* First let `b` and `c − b` satisfy `Re b, Re(c − b) > θ(m − 1)`. The finite form of
the binomial series (ZonalPolynomialsOfMatrixArgument §5.3) is `₁F₀(−N; U) = Δ(I − U)^N` for
every `U`. Apply 4.2 with `A = {−N}`, `B = ∅`, `a = b`, `b ↦ c − b` and `Y = I`:
`∫_(0<U<I) Δ(U)^(b−h) Δ(I − U)^(c−b+N−h) dU = Γ_m(b)Γ_m(c − b)/Γ_m(c) · ₂F₁(−N, b; c; I)`. The left
side is the beta integral of GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2,
`Γ_m(b)Γ_m(c − b + N)/Γ_m(c + N)`. The one-step gamma recurrence of its §3.1,
`Γ_m(s + 1) = Γ_m(s) ∏_j (s − θ j)` for `s` off the points `θ j`, iterated `N` times by induction
on `N` (valid for `Re s > θ(m − 1)`, where `s + t` avoids every `θ j`), gives
`Γ_m(s + N)/Γ_m(s) = ∏_(t<N) ∏_j (s + t − θ j) = [s]_(N^m)`, the last step re-indexing the double
product as the factors of the rectangular partition (Check below). Hence the identity on the set
`Re b, Re(c − b) > θ(m − 1)`. Multiply by `[c]_(N^m)`: every `[c]_κ` with `κ₀ ≤ N` divides
`[c]_(N^m)` as a polynomial in `c`, so both sides are polynomials in `(b, d)` with `d = c − b`.
They agree on the product `T × T` of the infinite set `T = {n ∈ ℕ : n > θ(m − 1)}`, hence
everywhere (`MvPolynomial.funext_set`). Divide again where `[c]_(N^m) ≠ 0`, which is
admissibility (1.1).

*Needs:* 1.1, 2.4, 4.2; ZonalPolynomialsOfMatrixArgument §5.3;
GammaBetaAndLaplaceIntegralsOnMatrixCones §§3.1 (the one-step gamma recurrence, iterated here),
3.2; Mathlib `MvPolynomial.funext_set`.

**Checks.**
- `b = 7/3`, `c = 17/5`, `m ∈ {1, 2, 3}`, `N ≤ 3` (`N ≤ 2` at `m = 3`), both fields: the finite sum
  equals `[c − b]_(N^m)/[c]_(N^m)` exactly; for example `16/261` (`ℝ`) and `4/459` (`ℂ`) at
  `m = 2`, `N = 1`.
- Outside the beta range, `c = −3/4`, `m = 2`, `N = 2`: `−246605/243` (`ℝ`) and `−239575/729`
  (`ℂ`) on both sides.
- `m = 1`: the Chu–Vandermonde sum `₂F₁(−N, b; c; 1) = (c − b)_N/(c)_N`.
- Iterated gamma recurrence: `Γ_m(s + N)/Γ_m(s)` equals `[s]_(N^m)`: `40.4012345679` at `θ = 1/2`,
  `m = 2`, `s = 7/3`, `N = 2` (exactly `6545/162`), `24.1975308642` at `θ = 1`, and `12403.125` at
  `θ = 1/2`, `m = 3`, `s = 5/2`, `N = 3`; the control `(s)_N^m` without the shifts `−θ j` gives
  `60.4938271605` and `61046.6308594`.
- Negative control: the product `((c − b)_N/(c)_N)^m` of scalar sums gives `256/2601` at `m = 2`,
  `N = 1`, against `16/261` (`ℝ`) and `4/459` (`ℂ`).

## Layer 5: the complex Hermitian case

### 5.1 Schur polynomials in alternant form

ZonalPolynomialsOfMatrixArgument states, in its *Conventions* and the remark after §4.1, that for
`𝕜 = ℂ` the zonal polynomial is the normalized Schur polynomial `C_κ = |κ|! s_κ/H_κ`, with `H_κ`
the hook-length product; this roadmap consumes that remark and does not restate it. The target
here is its alternant form, in the coding of partitions as antitone `κ : Fin m → ℕ` that 5.2 uses:

- **Alternant form** (`zonal_complex_mul_alternant`): for `𝕜 = ℂ`, a partition `κ` and real `x`,
  `H_κ C_κ(diag(x)) a_δ(x) = |κ|! a_(κ+δ)(x)`, where `H_κ = hookProd 1 κ` and
  `a_e = det(xᵢ^(eⱼ))`, `δⱼ = m − 1 − j` (Forrester, Definition 13.1.1, (13.1), p. 592, at
  `α = 1`, for the normalization; the alternant form is a corollary).

It keeps a Lean name because the Schur form of the supplier and Tau Ceti's bialternant formula are
stated for other codings, and 5.2 needs the product with `a_δ` with exponents `κⱼ + m − 1 − j`
indexed by `Fin m`, free of division by `a_δ`. In prose: `C_κ(I) = |κ|! s_κ(1^m)/H_κ` with
`s_κ(1^m) = ∏_(boxes) (m + j − i)/H_κ` by the hook-content formula of
[SymmetricFunctions](../SymmetricFunctions/README.md) §3.2.

*Proof route.* By the supplier's remark, `H_κ C_κ(diag x) = |κ|! s_κ(x)`. Tau Ceti's bialternant
formula (`TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Bialternant.lean`) states
`s_λ a_δ = a_(λ+δ)` for `λ` a `Nat.Partition` with at most `card σ` parts, with exponents given by
its beta numbers and the staircase `j ↦ card σ − 1 − j`. The adapter sends an antitone
`κ : Fin m → ℕ` to the partition of `|κ|` whose parts are the nonzero `κⱼ`; its beta numbers are
`κⱼ + m − 1 − j`, so the two alternants coincide, and evaluation at `x` finishes.

*Needs:* ZonalPolynomialsOfMatrixArgument *Conventions* and §4.1 (the Schur remark); Tau Ceti
`TauCeti.alternant` and the bialternant formula.

**Checks.**
- `m = 3`, `x = (3/7, −2, 5/3)`, all `|κ| ≤ 4`: exact.
- `κ = (2, 1)`, `m = 3`: `H = 3`, `C_(2,1)(I₃) = 16 = 3! · 8/3`, `s_(2,1)(1³) = 8`.
- Negative control: the real zonal polynomial (`α = 2`) fails, `19914752/194481` against
  `14945788/194481` at `κ = (2)`.

### 5.2 The determinant formula

- **Determinant formula** (`pfq_complex_mul_det`): for `𝕜 = ℂ`, lower parameters admissible at
  `θ = theta ℂ = 1` and real `x`, if `p ≤ q`, or `p = q + 1` and every `|xᵢ| < 1`, then
  `det(xᵢ^(m−1−j)) · pFq(A; B; diag(x)) = det(xᵢ^(m−1−j) F(A − j; B − j; xᵢ))`, where `A − j`
  subtracts `j` from every parameter and `F` is `Complex.generalizedHypergeometric`.

At coincident eigenvalues both determinants vanish; dividing by `a_δ(x)`, the continuous
extension gives `pFq` itself, stated in prose.

*Proof route.* Write `lᵢ = κᵢ + m − 1 − i` (zero-based `i`), a strictly decreasing sequence of
naturals; `κ ↦ l` is a bijection from partitions with at most `m` parts onto such sequences. The
formulas used, each a lemma of this section ((b)–(d) were verified in exact arithmetic for
`m ≤ 4`, `|κ| ≤ 6`):

- (a) the term: by 5.1, `C_κ(diag x) a_δ(x)/|κ|! = a_l(x)/H_κ` with `a_l(x) = det(xᵢ^(lⱼ))`;
- (b) the hook formula in shifted coordinates, `H_κ ∏_(i<j) (lᵢ − lⱼ) = ∏ᵢ lᵢ!`. Route: the
  hook-content formula `s_κ(1^m) = ∏_(boxes) (m + j − i)/H_κ` (SymmetricFunctions §3.2), the row
  products `∏_(j<κᵢ) (m + j − i) = lᵢ!/(m − 1 − i)!`, and the Weyl dimension
  `s_κ(1^m) = ∏_(i<j) (lᵢ − lⱼ)/(j − i)`, which is `a_l/a_δ` at `xᵢ = t^(m−1−i)` as `t → 1`: both
  alternants are then Vandermonde determinants in the `t^(lⱼ)` and in the `t^(m−1−j)`;
- (c) the falling-factorial Vandermonde: with `l^(t↓) = l(l − 1)⋯(l − t + 1)`,
  `det(lₖ^((m−1−j)↓)) = ∏_(k<k′) (lₖ − lₖ′)`, by column operations from `Matrix.det_vandermonde`
  (each `l^(t↓)` is monic of degree `t` in `l`);
- (d) the column coefficients: for `n = l − (m − 1 − j) ≥ 0` put
  `w_j(l) = ∏_(a∈A) (a − j)_n/∏_(b∈B) (b − j)_n/n!`, and `w_j(l) = 0` for `n < 0`. Then
  `det_(k,j) w_j(lₖ) = [A]_κ/[B]_κ · ∏_(i<j) (lᵢ − lⱼ)/∏ᵢ lᵢ!`. Route: the denominators are
  nonzero by admissibility at `θ = 1` (1.1). For upper parameters with no `a − j` a nonpositive
  integer, `(a − j)_n = Γ(a − m + 1 + l)/Γ(a − j)` and likewise for `b`
  (`Complex.Gamma_add_nat_div_Gamma_eq`), and `1/n! = l^((m−1−j)↓)/l!`; so `w_j(l)` is a factor
  depending on `l`, times a factor depending on `j`, times `l^((m−1−j)↓)/l!`, and (c) evaluates the
  determinant, with `Γ(a − k + κₖ)/Γ(a − k) = (a − k)_(κₖ)` assembling `[a]_κ = ∏ₖ (a − k)_(κₖ)`.
  Both sides are polynomials in the upper parameters, so the identity extends to all `A`
  (`MvPolynomial.funext_set` on a product of infinite sets avoiding the poles). No step divides by
  an upper-parameter Pochhammer symbol.

Now the `(i, j)` entry of the right side is
`xᵢ^(m−1−j) F(A − j; B − j; xᵢ) = Σ_l w_j(l) xᵢ^l`, by the Conventions' conversion of
`Complex.generalizedHypergeometric` to its unregularized series (the lower parameters `b − j` are
off the poles by admissibility), with `l = n + m − 1 − j`. Truncate at `l < L`: the truncated matrix
is `P Wᵀ` with `P_(i,l) = xᵢ^l` and `W_(j,l) = w_j(l)`, `l ∈ Fin L`, and the Cauchy–Binet formula of
Tau Ceti (`TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`, for a finite index type) gives
`det(P Wᵀ) = Σ_(S ⊆ Fin L, |S| = m) det P_S det W_S`. Listing `S` as `l₀ > ⋯ > l_(m−1)` (the same
order in both minors, so no sign), (d) and (b) give
`det P_S det W_S = a_l(x) [A]_κ/[B]_κ/H_κ = [A]_κ/[B]_κ C_κ(diag x) a_δ(x)/|κ|!` by (a). So the
truncated determinant is `a_δ(x)` times the sum of the terms of `pFq(A; B; diag x)` over the `κ`
with `κ₀ ≤ L − m`. As `L → ∞` the left side tends to the determinant of the limits (continuity of
`det`, convergence of each scalar series in its region,
`Complex.radius_regularizedHGFunSeries_eq_top` and `Complex.radius_regularizedHGFunSeries_eq_one`),
and the right side tends to `a_δ(x) pFq(A; B; diag x)` by absolute convergence
(2.1).

*Needs:* 2.1, 5.1; 1.1; SymmetricFunctions §3.2; Mathlib `Matrix.det_vandermonde`,
`Complex.Gamma_add_nat_div_Gamma_eq`, `MvPolynomial.funext_set`; Tau Ceti's Cauchy–Binet formula
and `Complex.generalizedHypergeometric`.

**Checks.**
- `m = 2`, `x = (0.3, −0.45)`, and `m = 3`, `x = (0.2, 0.5, −0.4)`: both sides agree for
  `(A; B)` in `(;)`, `(0.7;)`, `(0.7; 2.3)`, `(0.7, 1.4; 2.3)`, `(; 2.3)`, `(0.7; 2.3, 3.1)` and
  `(−2; 2.3)`, to `10⁻¹⁵` at `m = 2` and to truncation error `3·10⁻⁹` at `m = 3`.
- `m = 2`, `x = (0.3, −0.45)`, `₁F₁(0.7; 2.3; ·)`: `det(xᵢ^(m−1−j)) · pFq = 0.72794141` on both
  sides (`a_δ(x) = 0.75`, `pFq = 0.97058855`).
- Negative control: unshifted parameters in every column give the right side `0.72319`; the real
  zonal series (`θ = 1/2`) gives the left side `0.72491`.
- Negative control for (d): the unshifted column coefficients `(A)_n/(B)_n/n!` give a different
  determinant in 161 of the cases of that exact verification (`m ≤ 4`, `|κ| ≤ 6`).

## Downstream consumers

- GaussAndConfluentFunctionsOfMatrixArgument uses the degree sums (1.3), the series (2.1–2.3), the
  Laplace and beta recurrences (4.1, 4.2) and the confluence limits (4.4) for Euler integrals,
  Kummer and Pfaff transformations, the Gauss sum at the identity and the radial systems.
- BesselFunctionsOfMatrixArgumentAndHankelTransforms uses the cancellation of a common parameter
  (prose of 1.2), the series with its convergence, `₀F₀ = etr`, rank one and termination
  (2.1–2.4), the orbital integral (3.2), the Laplace and beta recurrences (4.1, 4.2) and the upper
  confluence limit (4.4) for the Bessel functions of matrix argument, the Hankel transform and the
  Laguerre polynomials of matrix argument.
- Matrix-variate distributions and latent roots, a subject outside this roadmap, rest on the
  two-argument functions (3.1), the orbital integral (3.2), the Laplace recurrences (4.1, 4.3) and
  the determinant formula (5.2) for noncentral and latent-root densities.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here.

Owned here: admissibility, the coefficients and their box update, and the scalar degree sums (Layer
1, with the partition counts as a prose remark); the series of one argument with its convergence
region, divergence, locally uniform convergence, degree grouping, bordering, rank-one reduction and
termination (Layer 2); the two-argument series, the averaging identity for the series and the
orbital integral of the exponential as a series (Layer 3); the Laplace, beta and two-argument
Laplace recurrences, the confluence limits and the terminating Gauss sum (Layer 4); the alternant
form of the complex zonal polynomials and the determinant formula (Layer 5).

**Not owned here.**
- The zonal polynomials, their bound, trace normalization, positivity, averaging identity,
  binomial series and Laplace and beta integrals are ZonalPolynomialsOfMatrixArgument; here they
  are consumed. Its exponential expansion and binomial series are `₀F₀` and `₁F₀` in this
  roadmap's notation (2.2).
- The eigenvalue forms for every Jack parameter, including the kernel `J_k(z, x)` (the
  two-argument `₀F₀` in eigenvalue form) and the `₁F₀` binomial series on `Σ|wᵢ| < 1`, are
  JackIntegralTransforms §1.2; at scalar matrices the `₁F₀` value is its `w = t · 1`, and the
  matrix statements of 2.2 and 3.2 are its matrix packaging at `k = θ`.
- The determinant form of the unitary orbital integral (Harish-Chandra–Itzykson–Zuber) is
  RandomMatrices §5.4; 3.2 owns only its identification with the `₀F₀` series, for both fields.
- The Schur form `C_κ = |κ|! s_κ/H_κ` of the complex zonal polynomials is the remark in
  ZonalPolynomialsOfMatrixArgument's *Conventions* and after its §4.1; 5.1 owns only its alternant
  form in the coding of 5.2.
- The hook-content value `s_κ(1^m)` is SymmetricFunctions §3.2.
- The scalar functions `F(A; B; z)`, their regions, confluence limits and terminating sums are
  SpecialFunctionsGeneralizedHypergeometric and Tau Ceti's `Complex.generalizedHypergeometric`;
  here they are consumed for `m = 1` and in 2.3 and 5.2.
- The gamma and beta integrals of the cone are GammaBetaAndLaplaceIntegralsOnMatrixCones.
- The Gauss and confluent functions of matrix argument beyond 4.2 and 4.5 (the continuation of the
  Euler integrals beyond the spectral ball, Kummer, Pfaff and Euler transformations, the Gauss sum
  at `I`, second-kind functions, radial systems) are GaussAndConfluentFunctionsOfMatrixArgument.
  Bessel functions of matrix argument, the Hankel transform on the cone and the Laguerre
  polynomials of matrix argument are BesselFunctionsOfMatrixArgumentAndHankelTransforms.
  Matrix-variate distributions are outside this roadmap.
- Euclidean Jordan algebras and their symmetric cones are
  [EuclideanJordanAlgebras](../EuclideanJordanAlgebras/README.md); the series of
  an abstract symmetric cone are not owned here (see *Beyond*).

## Exact supplier contracts

### From Mathlib

- `Finset.prod_ne_zero_iff`: admissibility (1.1).
- `Multiset.prod_map_mul`, `div_mul_div_comm`: the box update (1.2).
- `Complex.one_add_cpow_hasFPowerSeriesOnBall_zero`: degree sums (1.3); `YoungDiagram.transpose`,
  `Nat.Partition.hasProd_powerSeriesMk_card_restricted`: the partition counts (prose of 1.3).
- `Summable.of_norm_bounded`, `tendstoUniformlyOn_tsum`, `Matrix.IsHermitian.eigenvalues`,
  `Complex.radius_regularizedHGFunSeries_eq_top`, `Complex.radius_regularizedHGFunSeries_eq_one`:
  convergence (2.1).
- `HasSum.sigma`: the degree expansion (2.2).
- `Function.Injective.tsum_eq`, `Complex.regularizedHGFunCoeff`,
  `Complex.regularizedHGFunCoeff_add_one`: bordering and rank one (2.3, 1.2).
- `tsum_eq_sum`: termination (2.4).
- `MeasureTheory.integral_tsum_of_summable_integral_norm`: term-by-term integration (3.1, 4.1).
- `MvPolynomial.funext_set`: extension from the cone (3.2) and polynomial identities in the
  parameters (4.5, 5.2).
- `tendsto_tsum_of_dominated_convergence`: confluence (4.4).
- `Matrix.det_vandermonde`: the falling-factorial Vandermonde determinant (5.2).
- `Complex.Gamma_add_nat_div_Gamma_eq`: `Γ(z + n)/Γ(z) = (z)_n`, for the scalar series in
  unregularized form and the column coefficients (5.2).

### From Tau Ceti

- `TauCeti.haarProb`, `Matrix.UnitaryGroup.selfAdjointConj`, `TauCeti.selfAdjointDiagonal`: the
  compact group, its action and diagonal matrices (Layers 2–5).
- `Complex.generalizedHypergeometric`
  (`TauCeti/Analysis/SpecialFunctions/GeneralizedHypergeometric/Basic.lean`): the scalar function
  (2.3, 5.2).
- `TauCeti.alternant` (`TauCeti/RingTheory/MvPolynomial/Symmetric/Alternant.lean`) and the
  bialternant formula `s_λ a_δ = a_(λ+δ)` for a `Nat.Partition` `λ` with beta-number exponents
  (`TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Bialternant.lean`): alternants and Schur
  polynomials (5.1, through the adapter of 5.1).
- The Cauchy–Binet formula for `det(M Nᵀ)` as a sum over Plücker coordinates
  (`TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`) (5.2).

### From GammaBetaAndLaplaceIntegralsOnMatrixCones

- *Conventions*: the carrier, cone, determinant, powers, pairing, inverse, measures and gamma
  function (verbatim copies).
- §3.1: the one-step recurrence `Γ_m(s + 1) = Γ_m(s) ∏_j (s − θ j)`, iterated in 4.5 to
  `Γ_m(s + N)/Γ_m(s) = [s]_(N^m)`.
- §3.2: the beta integral on `0 < U < I` (4.2, 4.5).

### From ZonalPolynomialsOfMatrixArgument

- *Conventions*: partitions, hooks, `C_κ(I)`, the shifted factorial, `sqrtConj` and the zonal
  polynomials (verbatim copies).
- §3.3: `|Φ_κ(X)| ≤ c^|κ|` for `−cI ≤ X ≤ cI` (2.1, 3.1, 4.3).
- §4.1: identification with Jack polynomials at `α = 1/θ` (2.3), and the remark in
  *Conventions* and after §4.1 that for `𝕜 = ℂ`, `C_κ = |κ|! s_κ/H_κ` (5.1).
- §4.2: trace normalization, positivity on semidefinite matrices and the exponential expansion
  (2.1, 2.2, 4.1, 4.3).
- §5.1: the averaging identity with `X` semidefinite and `Y` self-adjoint (3.1).
- §5.3: the binomial series and its finite form (1.3, 2.1, 2.2, 4.5).
- §5.4: the Laplace integral with a free self-adjoint argument (4.1, 4.3).
- §5.5: the beta integral with a free self-adjoint argument (4.2).
- §6.2: the branching rule for zonal polynomials (2.3).

### From [JackIntegralTransforms](../JackIntegralTransforms/README.md)

- §1.2: the kernel `J_k` and the `₁F₀` series in eigenvalue form (prose of 2.2 and 3.2).

### From [RandomMatrices](../RandomMatrices/README.md)

- §5.4: the Harish-Chandra–Itzykson–Zuber determinant (prose of 3.2).

### From [SymmetricFunctions](../SymmetricFunctions/README.md)

- §3.2: the hook-content formula (prose of 5.1, and the hook formula (b) of 5.2).

### From SpecialFunctionsGeneralizedHypergeometric

The roadmap
[SpecialFunctionsGeneralizedHypergeometric](../SpecialFunctionsGeneralizedHypergeometric/README.md):

- §1.1: coefficients, convergence and terminating series of the scalar function (Checks of 2.1,
  2.4).
- §2.1: the scalar confluence limits (Checks of 4.4).

## Beyond this roadmap

- The Laplace recurrence for `p = q` with an indefinite free argument `Y`, in the region
  `‖S⁻¹‖ < 1`, `‖Y‖ ≤ 1` of Muirhead's Theorem 7.3.4 (p. 260): term-by-term integration there needs
  a bound of `|C_κ(X^(1/2) Y X^(1/2))|` by `‖Y‖^|κ| C_κ(X)`, which no supplier states. 4.1 covers
  semidefinite `Y` with `S − Y` in the cone and semidefinite `−Y` with `S + Y` in the cone.
- Complex symmetric and non-self-adjoint arguments, analytic continuation of `p = q + 1` functions
  beyond the spectral ball, and the behaviour on its boundary (Gross–Richards, Lemma 6.10 and
  Proposition 6.11, p. 808): they need holomorphy in several matrix variables and a tube
  domain theory that no roadmap owns.
- The quaternionic model (`θ = 2`) and a general Jack parameter in matrix form; in eigenvalue form
  the general parameter is JackIntegralTransforms.
- Hypergeometric series on an abstract symmetric cone (Faraut–Korányi, §XV.1) in that generality.
- The cost analysis of the truncation algorithms of Koev and Edelman (Algorithms 4.1 and 4.2),
  which needs a cost model.

## Prior formalization

The Lean project [lean-SFMAT](https://github.com/bjbraams/lean-SFMAT) (Apache 2.0), commit
`5b4696c`, states the targets of this roadmap for real symmetric matrices with admitted proofs.
It proves without `sorry`: in `SFMAT/Basic/Parameters.lean`, hypergeometricCoeff_cons_cons
(cancellation of a common admissible parameter, prose of 1.2) and
hypergeometricCoeff_update_succ (the box update, 1.2); and in `SFMAT/Hypergeometric/Basic.lean`,
pfqTerm_one (the linear term, 2.2).

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `a598bd8b`,
proves in `DLMF/MatrixArgument/`, for real symmetric matrices and without `sorry`:

- `Generalized.lean`: the series matrixHypergeometricPFQ with its value at `0` and orthogonal
  invariance (2.2); absolute convergence for `p ≤ q` and for `p = q + 1` with `‖T‖ < 1`, and
  divergence for `p = q + 1` and for `p > q + 1` (2.1); the terminating finite sum (2.4); the
  reduction at `m = 1` (2.3); the nonvanishing of the shifted factorials of admissible parameters
  (1.1); and the cancellation `₂F₁(a, b; b; T) = ₁F₀(a; T)` (prose of 1.2).
- `GeneralizedConfluence.lean`: the upper and lower confluence limits, pointwise (4.4), and the
  Laplace recurrence at `Y = −I` for `p < q`, and for `p = q` with `S − I` positive definite
  (4.1 in a special case). The same file states the Euler integral (4.2) with `sorry`.

Its identification `₀F₀ = exp tr` depends on the admitted trace normalization. Neither project
proves anything about the complex Hermitian case, the two-argument functions, the beta recurrence,
the terminating Gauss sum or the determinant formula.

## References

The locators refer to these editions; page numbers are printed page numbers.

- A. G. Constantine, Some non-central distribution problems in multivariate analysis, *Annals of
  Mathematical Statistics* 34 (1963), 1270–1285.
- J. Faraut and A. Korányi, *Analysis on Symmetric Cones*, Oxford Mathematical Monographs, Oxford
  University Press, 1994.
- P. J. Forrester, *Log-Gases and Random Matrices*, London Mathematical Society Monographs 34,
  Princeton University Press, 2010.
- K. I. Gross and D. St. P. Richards, Special functions of matrix argument. I: Algebraic
  induction, zonal polynomials, and hypergeometric functions, *Transactions of the American
  Mathematical Society* 301 (1987), 781–811.
- P. Koev and A. Edelman, The efficient evaluation of the hypergeometric function of a matrix
  argument, *Mathematics of Computation* 75 (2006), 833–846.
- R. J. Muirhead, *Aspects of Multivariate Statistical Theory*, Wiley, 1982.
