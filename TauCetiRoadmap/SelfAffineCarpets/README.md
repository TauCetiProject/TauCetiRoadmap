# Roadmap: self-affine carpets of Bedford and McMullen

**Summary.** Fix integers `2 ≤ m ≤ n` and a pattern `D`, a nonempty set of cells of the grid that
divides the unit square into `n` columns and `m` rows. The carpet `K` of `D` is the attractor of the
maps `(x, y) ↦ ((x + a)/n, (y + b)/m)`, one for each cell `(a, b)` of `D`: the set of points
`(Σ aᵥ n^(−ν−1), Σ bᵥ m^(−ν−1))` whose digit pairs `(aᵥ, bᵥ)` all lie in `D`. When `m < n` the maps
are affine but not similarities, and carpets are the standard examples of sets whose Hausdorff and
box-counting dimensions differ. Write `r(j)` for the number of cells of `D` in row `j`, `R` for the
number of rows that contain a cell, `#D` for the number of cells, `α = log m / log n`,
`Z = Σⱼ r(j)^α` and `b = log R / log m + log(#D/R) / log n`.

The headline theorems are these.

- *Box-counting dimension.* The upper and lower box-counting dimensions of `K` both equal `b`.
- *McMullen's theorem.* The Hausdorff dimension of `K` is `log Z / log m`. The lower bound comes
  from the measure that gives each cell of row `j` the weight `r(j)^(α−1)/Z`; among all Bernoulli
  measures on the digit sequences it is the only one whose approximate squares have the largest
  exponential rate of decay.
- *When the two dimensions agree.* If `m < n`, the Hausdorff and box-counting dimensions of `K` are
  equal exactly when all nonempty rows of `D` contain the same number of cells; otherwise the
  Hausdorff dimension is the smaller.
- *Infinite measure in the critical dimension.* If `m < n` and the nonempty rows of `D` do not all
  contain the same number of cells, then the Hausdorff measure of `K` in its dimension is infinite,
  and in every countable cover of `K` some piece has infinite measure.

For the McMullen pattern of three cells `(0, 0), (1, 1), (2, 0)` in a grid of three columns and two
rows, the box-counting dimension is `b = 1 + log₃(3/2) ≈ 1.36907` and the Hausdorff dimension is
`log₂(1 + 2^(log₃ 2)) ≈ 1.34968`.

The roadmap builds on Tau Ceti's iterated function systems: the carpet is an attractor in Tau
Ceti's sense, Tau Ceti's coding map identifies the carpet with the set of digit sums, and Tau Ceti's
box-counting dimensions are the ones computed for the carpet. From Mathlib it uses Hausdorff measure
and dimension, countable products of probability measures, Hoeffding's inequality and the
Borel–Cantelli lemma, and from Tau Ceti also the strong law of large numbers on countable products.
FractalGeometry, which treats self-similar sets, supplies the case `m = n` used in Checks.

Layer 1 sets up the carpet and the approximate squares of McMullen, the cells on which all estimates
are made, and counts approximate squares to get the box-counting dimension. Layer 2 proves two mass
distribution estimates along approximate squares, an upper and a lower bound for Hausdorff measure.
Layer 3 computes the exponential rate of decay of the masses of approximate squares under Bernoulli
measures, proves the variational principle that singles out McMullen's measure, and deduces
McMullen's theorem and its comparison with the box-counting dimension. Layer 4 perturbs McMullen's
measure to prove that the Hausdorff measure in the critical dimension is infinite.

## Conventions

- `m` and `n` are natural numbers with `2 ≤ m ≤ n`; the theorems of 3.4, 4.1 and 4.2 assume `m < n`.
  The horizontal base is `n`, the larger one; exchanging the roles of `m` and `n` changes `α` to
  `1/α` and the formulas below are then false in general. `m = 1` is excluded because the maps then
  have ratio `1` in the vertical direction. `α = log m / log n` lies in `(0, 1]`, and `α = 1`
  exactly when `m = n`.
- A pattern is a finite set `D : Finset (Fin n × Fin m)`; the cell `d = (a, b)` lies in column `a`
  and row `b`. `r(j)` is `rowCount D j`, the number of cells of `D` in row `j`; `R` is the number of
  rows `j` with `r(j) ≥ 1`, the cardinality of the image of `D` under the second projection.
  `HasUniformFibres D` says that all rows with `r(j) ≥ 1` have the same `r(j)`; it holds for the
  empty pattern, for a single cell and for patterns with one nonempty row.
- `Z = mcMullenSum n m D = Σⱼ r(j)^α`, summed over all `m` rows; rows with `r(j) = 0` contribute
  `0^α = 0` because `α > 0`. `γ = log Z / log m`. `b = boxDimValue n m D` is
  `log R / log m + log(#D/R) / log n`.
- The plane is `ℝ × ℝ` with Mathlib's product metric, the maximum of the distances of the
  coordinates; diameters and Hausdorff measures refer to it. Hausdorff dimension
  does not depend on the choice: the identity map to the Euclidean plane is a linear isomorphism,
  and Mathlib's `ContinuousLinearEquiv.dimH_image` applies.
- The carpet system `carpetIFS` is the iterated function system, in the sense of Tau Ceti's
  `TauCeti.IFS`, indexed by the cells of `D`, whose map for `d = (a, b)` is `carpetMap n m d`,
  `(x, y) ↦ ((x + a)/n, (y + b)/m)`, with ratio `1/m`. This map is `(1/m)`-Lipschitz for the maximum
  distance because `n ≥ m`; it is a similarity exactly when `m = n`. A carpet is any `K` with
  `(carpetIFS hm hmn D).IsAttractor K`. For an empty pattern there is none, since the union of no
  images is empty; for a nonempty pattern there is exactly one, by Tau Ceti's
  `TauCeti.IFS.existsUnique_isAttractor` (the plane is complete and nonempty).
- Digit sequences are maps `ω : ℕ → D`; the letter `ω ν = (aᵥ, bᵥ)` has row `bᵥ`. The digit map is
  `π ω = (Σ_ν aᵥ n^(−ν−1), Σ_ν bᵥ m^(−ν−1))` (`digitMap`); each coordinate is Mathlib's
  `Real.ofDigits` of the digit sequence. `D` carries the discrete topology and
  σ-algebra, and `ℕ → D` the product ones.
- The horizontal depth is `ℓ(k) = Nat.log n (m^k)`, the largest `ℓ` with `n^ℓ ≤ m^k`; so
  `n^ℓ(k) ≤ m^k < n^(ℓ(k)+1)` and `αk − 1 < ℓ(k) ≤ αk`. It satisfies `ℓ(0) = 0`, `ℓ(k) ≤ k`,
  `ℓ(k + 1) ≤ ℓ(k) + 1` (from `m^(k+1) < n^(ℓ(k)+1) · m ≤ n^(ℓ(k)+2)`) and `ℓ(k) → ∞`; hence `ℓ`
  takes every natural value, and `ℓ(k)/k → α`.
- The approximate square of generation `k` of `ω` is `Q_k(ω) = {ω' : ω' ν = ω ν for ν < ℓ(k), and ω'
  ν has the row of ω ν for ν < k}` (`approxSquare n m D k ω`). The approximate squares of generation
  `k` are the classes of an equivalence relation, so two of them are equal or disjoint; `Q_(k+1)(ω)
  ⊆ Q_k(ω)`; each is a finite intersection of cylinder sets, hence measurable. An approximate square
  of generation `k` is given by its first `ℓ(k)` letters and the rows of the next `k − ℓ(k)`
  letters, and every such datum occurs, so for nonempty `D` there are exactly `#D^ℓ(k) · R^(k−ℓ(k))`
  of them. The image `π(Q_k(ω))` lies in the closed rectangle with lower left corner
  `(Σ_(ν<ℓ) aᵥ n^(−ν−1), Σ_(ν<k) bᵥ m^(−ν−1))`, width `n^(−ℓ(k))` and height `m^(−k)`: the tails of
  the two series lie in `[0, n^(−ℓ)]` and `[0, m^(−k)]` because every digit is at most `n − 1`,
  respectively `m − 1` (Tau Ceti's `Real.sum_ofDigitsTerm_le_ofDigits` and
  `Real.ofDigits_le_sum_ofDigitsTerm_add`). As `m^(−k) ≤ n^(−ℓ(k)) < n · m^(−k)`, this rectangle
  has diameter less than `n · m^(−k)`.
- A probability vector on `D` is a `p : PMF D`, with `p d` read as a real number. Its row
  distribution is `P(j) = rowMass D p j`, the sum of `p d` over the cells of row `j`. The entropies
  are `H(p) = Σ_d negMulLog (p d)` and `H(P) = Σⱼ negMulLog (P j)`, with Mathlib's
  `negMulLog x = −x log x` (so `negMulLog 0 = 0`). `bernoulliMeasure D p` is the product measure on
  `ℕ → D` with every letter of law `p`; its image under `π` is the self-similar measure of
  FractalGeometry 1.5 with weights `p`, which is not needed below.
- McMullen's weights are `p*(d) = r(row d)^(α−1)/Z`. They sum to `1` because the `r(j)` cells of a
  nonempty row contribute `r(j) · r(j)^(α−1)/Z = r(j)^α/Z`, so `P*(j) = r(j)^α/Z`.
- In `ℝ≥0∞`, `m^(−ks)` is written `((m)⁻¹ ^ k) ^ s`, and `0^0 = 1` for the real power, as in
  Mathlib's Hausdorff measure. `log` is the natural logarithm and `Real.log 0 = 0`.

## Layer 1: Carpets and approximate squares

### 1.1 Definitions

Iterated function systems, attractors and box-counting dimensions are Tau Ceti's: the structure
`TauCeti.IFS`, the predicate `TauCeti.IFS.IsAttractor`, and `TauCeti.upperBoxDim` and
`TauCeti.lowerBoxDim` (built on Mathlib's `Metric.coveringNumber`, the least number of closed balls
of radius `ε` centred in `A` that cover `A`). Define `carpetMap`, `carpetIFS`, `rowCount`,
`HasUniformFibres`, `mcMullenSum` and `boxDimValue` as in the Conventions. The Lipschitz field of
`carpetIFS` is proved in the definition: the first coordinates of the images differ by
`|x − x'|/n ≤ |x − x'|/m` and the second by `|y − y'|/m`.

**Checks.**

- For the McMullen pattern `D = {(0, 0), (1, 1), (2, 0)}`, `n = 3`, `m = 2`: `r(0) = 2`, `r(1) = 1`,
  `R = 2`, `α = log 2 / log 3 ≈ 0.630930`, `Z = 2^α + 1 ≈ 2.548563`, `γ ≈ 1.349684` and
  `b = 1 + log(3/2) / log 3 ≈ 1.369070`.
- The ratio `1/m` is a bound and not the Lipschitz constant of each coordinate: for `m < n` the
  first coordinate is contracted by `1/n`.

*Needs:* Tau Ceti `TauCeti.IFS`, `TauCeti.IFS.IsAttractor`, `TauCeti.upperBoxDim`,
`TauCeti.lowerBoxDim`; Mathlib `LipschitzWith.of_dist_le_mul`, `Prod.dist_eq`,
`Metric.coveringNumber`.

### 1.2 The carpet is the set of digit sums

`eq_range_digitMap`: every carpet `K` equals the image of the digit map `π`. This is a consequence
of Tau Ceti and Mathlib and not a target: `Suggested.lean` proves it.

Proof. Each coordinate of `π` is `Real.ofDigits` of a digit sequence that depends continuously on
`ω`, so `π` is continuous by Mathlib's `Real.continuous_ofDigits`. Splitting off the first digit
(Mathlib's `Real.ofDigits_eq_sum_add_ofDigits` with one term),
`(Σ_ν a_(ν+1) n^(−ν−1) + a₀)/n = Σ_ν aᵥ n^(−ν−1)`, and likewise in the second coordinate, so
`π ω = carpetMap n m (ω 0) (π (σ ω))`, where `σ ω` is the shifted sequence. So `π` is a coding map
of the carpet system (`TauCeti.IFS.isCodingMap_iff`), and Tau Ceti's
`TauCeti.IFS.IsCodingMap.range_eq`, for the finite discrete index type `D`, gives `range π = K`.

**Checks.**

- One cell `D = {(a, b)}`: `K` is the single point `(a/(n − 1), b/(m − 1))`, the fixed point of the
  one map, and `π` is constant with that value.
- All cells: `K = [0, 1]²`, since every pair of digit sequences occurs.

*Needs:* 1.1; Tau Ceti `TauCeti.IFS.isCodingMap_iff`, `TauCeti.IFS.IsCodingMap.range_eq`; Mathlib
`Real.continuous_ofDigits`, `Real.ofDigits_eq_sum_add_ofDigits`.

### 1.3 Covering preimages by approximate squares

Prove `exists_preimage_subset_approxSquare`: if `U ⊆ ℝ × ℝ` has diameter less than `m^(−k)`, there
are at most four approximate squares of generation `k` whose union contains `π⁻¹(U)`.

Route (proved here). Write `ℓ = ℓ(k)`, `w = n^(−ℓ)` and `h = m^(−k)`, so `h ≤ w`. For `ω'` with
`π ω' ∈ U`, the first coordinate of `π ω'` lies in `[iw, (i + 1)w]` (the partial sum of its first
`ℓ` digit terms and the tail bound: Tau Ceti's `Real.sum_ofDigitsTerm_le_ofDigits` and
`Real.ofDigits_le_sum_ofDigitsTerm_add`) with `i = Σ_(ν<ℓ) aᵥ n^(ℓ−ν−1)`,
an integer in `[0, n^ℓ)` whose base-`n` digits are `a₀, …, a_(ℓ−1)`; and the second lies in
`[jh, (j + 1)h]` with `j = Σ_(ν<k) bᵥ m^(k−ν−1)`, whose base-`m` digits are `b₀, …, b_(k−1)`. If two
points of `U` give column indices `i < i'`, their first coordinates differ by at least
`(i' − i − 1) w`, which is less than `w` because `diam U < h ≤ w`; so `i' = i + 1`, and at most two
column indices occur. Likewise at most two row indices occur, since `diam U < h`. The pair `(i, j)`
determines the letters `ω' ν = (aᵥ, bᵥ)` for `ν < ℓ` (here `ℓ ≤ k`) and the rows of `ω' ν` for
`ν < k`, that is, the approximate square `Q_k(ω')`. Choose one `ω'` for each of the at most four
pairs that occur.

**Checks.**

- The strict inequality is needed. For `n = 3`, `m = 2`, `k = 2` (so `ℓ = 1`), all six cells, and
  the segment `U = {1/3} × [1/4, 1/2]` of diameter exactly `1/4 = m^(−2)`, the preimage meets six
  approximate squares: `x = 1/3` has the first letters in column `1` or, with the expansion
  `0, 2, 2, …`, in column `0`; and `y = 1/4` and `y = 1/2` have the row prefixes `(0, 0)`, `(0, 1)`
  and `(1, 0)`.

*Needs:* 1.1; Tau Ceti `Real.sum_ofDigitsTerm_le_ofDigits`, `Real.ofDigits_le_sum_ofDigitsTerm_add`;
Mathlib `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`.

### 1.4 The box-counting dimension of a carpet

Prove `boxDim_carpet`: for every carpet `K`, `lowerBoxDim K` and `upperBoxDim K` both equal `b`, in
the sense of Tau Ceti's `TauCeti.lowerBoxDim` and `TauCeti.upperBoxDim` (Bishop and Peres, Theorem
4.1.1, state it for `n > m` and when every row contains a cell, where
`b = 1 + log(#D/m) / log n`; the general case is their Exercise 4.1, without solution).

Route (proved here). Write `N(ε)` for `coveringNumber ε K`, `ℓ = ℓ(k)` and
`S_k = #D^ℓ · R^(k−ℓ)`, the number of approximate squares of generation `k`; `D` is nonempty because
`K` is an attractor, so `R ≥ 1` and `#D ≥ R`. By 1.2, `K = π(ℕ → D)`.

- *Upper count.* The sets `π(Q)` over the `S_k` approximate squares `Q` of generation `k` cover `K`
  and have diameter less than `n m^(−k)` (Conventions). One point of `K` in each gives a cover in
  the sense of `coveringNumber` at radius `n m^(−k)`, so `N(n m^(−k)) ≤ S_k`.
- *Lower count.* Let `C ⊆ K` be a cover at radius `ε = m^(−k−2)`. A closed ball of radius `ε` has
  diameter at most `2 m^(−k−2) ≤ m^(−k)/2 < m^(−k)`, so by 1.3 its preimage under `π` lies in at
  most four approximate squares of generation `k`. Every approximate square `Q` contains some `ω`,
  and `π ω` lies in the ball of some point of `C`, so `Q` is among the four of that point. Hence
  `S_k ≤ 4 #C`, and `N(m^(−k−2)) ≥ S_k/4`.
- *Size of `S_k`.* `log S_k = ℓ log #D + (k − ℓ) log R = k b log m + (ℓ − αk)(log #D − log R)`,
  because `b log m = log R + α (log #D − log R)`. As `−1 < ℓ − αk ≤ 0` and `#D ≥ R`,
  `(R/#D) m^(kb) ≤ S_k ≤ m^(kb)`.
- *All radii.* `N` is antitone in the radius (`Metric.coveringNumber_anti`). For `0 < ε < n` take
  `k ≥ 1` with `n m^(−k) ≤ ε < n m^(−k+1)`; then `N(ε) ≤ S_k ≤ m^(kb) ≤ (nm/ε)^b`. For
  `0 < ε ≤ m^(−2)` take `k ≥ 0` with `m^(−k−3) < ε ≤ m^(−k−2)`; then
  `N(ε) ≥ S_k/4 ≥ (R/(4 #D)) m^(kb) ≥ (R/(4 #D)) m^(−3b) ε^(−b)`. So `c ε^(−b) ≤ N(ε) ≤ C ε^(−b)`
  for all small `ε > 0`, with constants `0 < c ≤ C < ∞`.
- *Conclusion.* `b ≥ 0`. The bound `N(ε) ≤ C ε^(−b)` for all small `ε > 0`, with `C` finite, gives
  `upperBoxDim K ≤ b` by `TauCeti.upperBoxDim_le_of_eventually_le_mul`. If `lowerBoxDim K < d` for
  some `0 ≤ d < b`, then `N(ε) ≤ ε^(−d)` for arbitrarily small `ε > 0`
  (`TauCeti.frequently_coveringNumber_le_of_lowerBoxDim_lt`), whereas `c ε^(−b) > ε^(−d)` for all
  small `ε`; so `lowerBoxDim K ≥ b`. Finally `lowerBoxDim K ≤ upperBoxDim K`
  (`TauCeti.lowerBoxDim_le_upperBoxDim`).

**Checks.**

- McMullen pattern: `b = log 2/log 2 + log(3/2)/log 3 = 1 + log₃(3/2) ≈ 1.369070`.
- One nonempty row: `D = {(0, 0), (2, 0)}`, `n = 3`, `m = 2`. Then `R = 1` and `b = log 2 / log 3`,
  the dimension of the middle-thirds Cantor set, of which `K` is a copy. The formula
  `1 + log(#D/m) / log n`, valid when every row contains a cell, would give `1`.
- One column `D = {(1, 0), (1, 1)}`, `n = 3`, `m = 2`: `K = {1/2} × [0, 1]` and
  `b = log 2/log 2 + log 1/log 3 = 1`.
- `m = n`: `ℓ(k) = k`, `S_k = #D^k` and `b = log #D / log m`, the Hausdorff dimension that
  FractalGeometry 5.3 gives. All `nm` cells: `b = 1 + log n / log n = 2`. One cell: `S_k = 1`,
  `b = 0`, and `K` is a point.
- On the Lean statement: if `D` is empty, no carpet exists, and `boxDimValue` would contain `log 0`;
  the hypothesis on `K` excludes it.

*Needs:* 1.2, 1.3; Tau Ceti `TauCeti.upperBoxDim_le_of_eventually_le_mul`,
`TauCeti.frequently_coveringNumber_le_of_lowerBoxDim_lt`, `TauCeti.lowerBoxDim_le_upperBoxDim`;
Mathlib `Metric.coveringNumber`, `Metric.coveringNumber_anti`.

### Examples

For the McMullen pattern, `ℓ(1) = 0`, `ℓ(2) = 1`, `ℓ(3) = 1`, `ℓ(4) = 2`, and the approximate
squares of generation `4` number `3² · 2² = 36`; their images lie in rectangles of width `1/9` and
height `1/16`. For `n = 4`, `m = 2`, `ℓ(k) = ⌊k/2⌋` exactly; for the pattern
`D = {(0, 0), (1, 0), (2, 0), (3, 1)}` of that grid, `R = 2`, `#D = 4` and
`b = 1 + log 2 / log 4 = 3/2`.

### Dependencies

Layer 1 uses Tau Ceti's iterated function systems, coding map and box-counting dimensions, and
Mathlib: Lipschitz maps, series, natural logarithms and covering numbers.

## Layer 2: Mass distribution along approximate squares

### 2.1 An upper bound for Hausdorff measure

Prove `hausdorffMeasure_image_le`: let `ν` be a measure on `ℕ → D`, `A ⊆ ℕ → D` and `s ≥ 0`. If
every `ω ∈ A` satisfies `ν(Q_k(ω)) ≥ m^(−ks)` for infinitely many `k`, then
`μH[s](π(A)) ≤ n^s · ν(ℕ → D)`.

Route (proved here, on the pattern of Billingsley's lemma; Bishop and Peres, Lemma 1.4.1, for the
intervals of an integer base on the line). Fix `k₀`. Let `𝒬` be the countable family of approximate
squares `Q_k(ω)` with `ω ∈ A`, `k ≥ k₀` and `ν(Q_k(ω)) ≥ m^(−ks)`; by hypothesis their union
contains `A`. Two members of `𝒬` are nested or disjoint: for `k ≤ k'`, `Q_k'(ω') ⊆ Q_k(ω')`, and
`Q_k(ω')`, `Q_k(ω)` are equal or disjoint. For `Q ∈ 𝒬` and `ω* ∈ Q`, the members of `𝒬` containing
`Q` are among the decreasing sets `Q_k(ω*)`, `k ≥ k₀`, so there is a largest one; the largest
members are pairwise disjoint and cover `A`. For each of them, `M = Q_k(ω)` with `ν(M) ≥ m^(−ks)`,
and `diam π(M) < n m^(−k)` (Conventions), so `(diam π(M))^s ≤ n^s m^(−ks) ≤ n^s ν(M)` (for `s = 0`
both sides are at least `1`). Summing over the disjoint measurable sets `M`, the sets `π(M)` cover
`π(A)`, have diameter at most `n m^(−k₀)` and satisfy `Σ (diam π(M))^s ≤ n^s ν(ℕ → D)`. Letting
`k₀ → ∞` in Mathlib's formula `MeasureTheory.Measure.hausdorffMeasure_apply` gives the bound.

**Checks.**

- `ν` the product measure with all letters uniform on the six cells of the full pattern for `n = 3`,
  `m = 2`, and `s = 2`: an approximate square of generation `k` has mass `6^(−ℓ) 2^(−(k−ℓ))`, which
  is at least `2^(−2k)` because `3^ℓ ≤ 2^k`; the bound reads `μH[2]([0, 1]²) ≤ 9`, and the true
  value is `1` (Lebesgue measure for the maximum distance).
- If `ν` is the zero measure the hypothesis fails for every `ω` (as `m^(−ks) > 0`), so `A` is empty
  and the bound `0` is right.

*Needs:* 1.1; Mathlib `MeasureTheory.Measure.hausdorffMeasure_apply`,
`MeasureTheory.measure_iUnion`.

### 2.2 A lower bound for Hausdorff measure

Prove `measure_le_hausdorffMeasure_image`: let `ν` be a measure on `ℕ → D`, `A ⊆ ℕ → D`, `s ≥ 0` and
`c ≥ 0` a real number. If every `ω ∈ A` satisfies `ν(Q_k(ω)) ≤ c m^(−ks)` for all large `k`, then
`ν(A) ≤ 4 c m^s · μH[s](π(A))`. Neither finiteness of `ν` nor measurability of `A` is assumed;
`ν(A)` is the outer measure.

Route (proved here; the mass distribution principle, of which Tau Ceti's
`MeasureTheory.Measure.measure_le_mul_hausdorffMeasure` is the form for balls, with approximate
squares in place of balls, as in the remark of Bishop and Peres after the proof of Theorem 4.4.2).
For `k₀ ∈ ℕ` let `A_k₀` be the set of `ω ∈ A` with `ν(Q_k(ω)) ≤ c m^(−ks)` for every `k ≥ k₀`.
These sets increase to `A`, so `ν(A) = sup ν(A_k₀)` by `Directed.measure_iUnion`, which holds for
all sets. Fix `k₀` and let `λ` be the image under `π` (continuous, hence measurable) of the
restriction of `ν` to `A_k₀`.

- *Small sets.* Let `U` have diameter `t ≤ m^(−k₀−1)`. Its closure `Ū` has the same diameter and is
  closed, so `λ(U) ≤ λ(Ū) = ν(A_k₀ ∩ π⁻¹(Ū))`. For every `k ≥ k₀` with `t < m^(−k)`, 1.3 covers
  `π⁻¹(Ū)` by at most four approximate squares `Q` of generation `k`; one that meets `A_k₀` is
  `Q_k(ω)` for some `ω ∈ A_k₀`, and so has `ν(Q) ≤ c m^(−ks)`. Hence `λ(U) ≤ 4 c m^(−ks)`. If
  `t > 0`, take `k ≥ k₀` with `m^(−k−1) ≤ t < m^(−k)`; then `m^(−ks) = m^s m^(−(k+1)s) ≤ m^s t^s`
  and `λ(U) ≤ 4 c m^s t^s`. If `t = 0` the bound `4 c m^(−ks)` holds for all `k ≥ k₀`: for `s > 0`
  it gives `λ(U) = 0`, and for `s = 0` it gives `λ(U) ≤ 4c = 4 c m^0 t^0`.
- *Comparison.* If `c = 0`, every closed square of side `m^(−k₀−1)` is `λ`-null, and countably many
  of them cover the plane, so `λ = 0`. If `c > 0`, Mathlib's
  `MeasureTheory.Measure.le_hausdorffMeasure`, applied to `λ/(4 c m^s)` with `ε = m^(−k₀−1)`, gives
  `λ ≤ 4 c m^s μH[s]`.
- *Conclusion.* `ν(A_k₀)` is the mass of `A_k₀` under the restriction
  (`Measure.restrict_apply_self`), which is at most `λ(π(A_k₀))` by `Measure.le_map_apply`; hence
  `ν(A_k₀) ≤ 4 c m^s μH[s](π(A))`, and the supremum over `k₀` gives the claim.

- Consequently, if `ν(A) ≠ 0` and every `ω ∈ A` satisfies `ν(Q_k(ω)) ≤ m^(−ks)` for all large `k`,
  then `s ≤ dimH π(A)` (Mathlib's `le_dimH_of_hausdorffMeasure_ne_zero`).

**Checks.**

- `c = 0` with `ν(A) > 0` cannot occur: the conclusion would read `ν(A) ≤ 0`. Indeed, `A_k₀` is then
  covered by the finitely many `ν`-null approximate squares of generation `k₀` that meet it.
- The factor `4` cannot be replaced by `1` in the covering step: a set of diameter less than
  `m^(−k)` can meet four approximate squares, for instance a small square centred at the point
  `(1/3, 1/2)` for the full pattern with `n = 3`, `m = 2`, `k = 2`.
- A unit mass at a sequence `ω` with `s > 0`: `ν(Q_k(ω)) = 1` for all `k`, the hypothesis fails for
  every `c`, and accordingly `μH[s]` of a point is `0`.

*Needs:* 1.3; Mathlib
`MeasureTheory.Measure.le_hausdorffMeasure`, `Directed.measure_iUnion`,
`MeasureTheory.Measure.le_map_apply`, `MeasureTheory.Measure.restrict_apply_self`,
`le_dimH_of_hausdorffMeasure_ne_zero`.

### Examples

For the full pattern with `n = m` the approximate squares are the cylinders of the digit sequences,
their images are the grid squares of side `m^(−k)`, and 2.1 and 2.2 are the classical comparison of
Hausdorff measure with mass distributions on grid squares.

### Dependencies

Layer 2 uses Layer 1 (1.3 and the Conventions on approximate squares) and Mathlib's Hausdorff
measure.

## Layer 3: McMullen's theorem

### 3.1 Approximate squares under Bernoulli measures

Define `bernoulliMeasure D p = Measure.infinitePi (fun _ => p.toMeasure)` and `rowMass D p j`. Prove
`tendsto_log_measure_approxSquare`: for every probability vector `p` on `D` and almost every `ω` for
`μ_p = bernoulliMeasure D p`,

`(1/k) log μ_p(Q_k(ω)) → −(α H(p) + (1 − α) H(P))`.

Bishop and Peres, equation (4.2.6), state this for `p` constant on each row, where the limit is
`Σ p log p + (1 − α) Σ p(d) log r(row d)`; the route below covers every `p`.

Route (proved here). `Q_k(ω)` is the set of `ω'` with `ω' ν = ω ν` for `ν < ℓ` and `ω' ν` in the
row of `ω ν` for `ℓ ≤ ν < k`, a product over the coordinates `ν < k`; Mathlib's
`MeasureTheory.Measure.infinitePi_pi` gives
`μ_p(Q_k(ω)) = Π_(ν<ℓ) p(ω ν) · Π_(ℓ≤ν<k) P(bᵥ)`. The set `G` of `ω` with `p(ω ν) > 0` for every `ν`
has full measure (each letter avoids the null set of cells with `p = 0`), and on `G` also
`P(bᵥ) ≥ p(ω ν) > 0`. So for `ω ∈ G`,
`log μ_p(Q_k(ω)) = U_ℓ + W_k − W_ℓ` with `U_j = Σ_(ν<j) log p(ω ν)` and `W_j = Σ_(ν<j) log P(bᵥ)`.
Tau Ceti's `TauCeti.Probability.strong_law_ae_infinitePi`, for the bounded functions
`d ↦ log p(d)` and `d ↦ log P(row d)` on the finite set `D`, gives almost surely
`U_j/j → Σ_d p(d) log p(d) = −H(p)` and `W_j/j → Σ_d p(d) log P(row d) = Σⱼ P(j) log P(j) = −H(P)`.
Since `ℓ(k) → ∞` and `ℓ(k)/k → α`,
`(U_ℓ + W_k − W_ℓ)/k → −αH(p) − H(P) + αH(P)`.

- For `m = n`, `α = 1` and the limit is `−H(p)`: the approximate squares are cylinders.

**Checks.**

- Uniform `p` on the McMullen pattern: `H(p) = log 3`, `P = (2/3, 1/3)`, and the limit is
  `−(α log 3 + (1 − α) H(2/3, 1/3)) ≈ −0.928066`; divided by `−log 2` this is `≈ 1.338916`, less
  than `γ ≈ 1.349684`.
- `p` concentrated on one cell: `H(p) = H(P) = 0`, and indeed `μ_p` is a unit mass at a constant
  sequence whose approximate squares all have mass `1`.

*Needs:* 1.1; Mathlib `MeasureTheory.Measure.infinitePi`, `MeasureTheory.Measure.infinitePi_pi`,
`PMF.toMeasure`, `Real.negMulLog`; Tau Ceti `TauCeti.Probability.strong_law_ae_infinitePi`.

### 3.2 The variational principle

Prove `entropy_le_log_mcMullenSum`: for every probability vector `p` on `D`,
`α H(p) + (1 − α) H(P) ≤ log Z`, with equality exactly when `p(d) = r(row d)^(α−1)/Z` for every cell
`d`. Bishop and Peres maximise the same expression among `p` constant on rows ("Boltzmann's
principle", their Exercise 4.8); the statement here is over all `p`.

Route (proved here). For a row `j` with `P(j) > 0` let `q_j` be the conditional law of `p` on the
`r(j)` cells of row `j`. Expanding `−Σ p log p` with `p(d) = P(j) q_j(d)` gives the chain rule
`H(p) = H(P) + Σ_(P(j)>0) P(j) H(q_j)`. Jensen's inequality for the strictly concave logarithm
(Mathlib `ConcaveOn.le_map_sum`, `strictConcaveOn_log_Ioi`, and for equality
`StrictConcaveOn.map_sum_eq_iff_of_pos`) gives `H(q_j) ≤ log r(j)`, with equality exactly when `q_j`
is uniform on the row. As `α > 0`,
`α H(p) + (1 − α) H(P) = H(P) + α Σ P(j) H(q_j) ≤ Σ_(P(j)>0) P(j) log(r(j)^α / P(j))`. By Jensen
again, with weights `P(j)` and points `r(j)^α / P(j)`, the right side is at most
`log Σ_(P(j)>0) r(j)^α ≤ log Z`, with equality in the first step exactly when `P(j)` is proportional
to `r(j)^α` on the rows with `P(j) > 0`, and in the second exactly when every row with `r(j) ≥ 1`
has `P(j) > 0`. Together: equality holds exactly when `P(j) = r(j)^α / Z` for every nonempty row and
`p` is uniform on each row, that is `p(d) = r(row d)^(α−1)/Z`. For these weights equality holds by
the same computation (Conventions: `P*(j) = r(j)^α/Z`).

**Checks.**

- McMullen pattern: `p*(0, 0) = p*(2, 0) = 2^(α−1)/Z ≈ 0.303811`, `p*(1, 1) = 1/Z ≈ 0.392378`; the
  value is `log Z ≈ 0.935530`, against `≈ 0.928066` for the uniform vector.
- `m = n`: `α = 1`, the inequality is `H(p) ≤ log #D`, and McMullen's weights are uniform.
- One cell: both sides are `0` and the only `p` is the unit mass, which is `1^(α−1)/1`.

*Needs:* 1.1, 3.1 (definitions); Mathlib `ConcaveOn.le_map_sum`, `strictConcaveOn_log_Ioi`,
`StrictConcaveOn.map_sum_eq_iff_of_pos`, `Real.negMulLog`.

### 3.3 McMullen's formula

Prove `dimH_carpet`: every carpet `K` has Hausdorff dimension `γ = log Z / log m` (McMullen 1984,
cited through Bishop and Peres; Bishop and Peres, Theorem 4.2.1, state it for `n > m` and when every
row contains a cell, and their Exercise 4.4 asks for the general case, which the route below covers
with no change).

Route (Bishop and Peres, proof of Theorem 4.2.1, with the integer parts written out). By 1.2, `K =
π(ℕ → D)`. Let `μ = μ_p*` for McMullen's weights.

- *Exact mass.* By the product formula of 3.1 and `P*(j) = r(j)^α/Z`, for every `ω` and `k`,
  `log μ(Q_k(ω)) = −k log Z + α S_k − S_ℓ(k)`, where `S_j = Σ_(ν<j) log r(bᵥ) ≥ 0` (every letter
  lies in a nonempty row): the letters `ν < ℓ` contribute `(α − 1) log r(bᵥ) − log Z` and the
  letters `ℓ ≤ ν < k` contribute `α log r(bᵥ) − log Z`. The integer part `ℓ(k)` enters exactly.
- *Lower bound.* By 3.1 and the equality case of 3.2, `(1/k) log μ(Q_k(ω)) → −log Z` for `μ`-almost
  every `ω`. Given `0 ≤ s < γ`, the set `A` of `ω` with `μ(Q_k(ω)) ≤ m^(−ks)` for all large `k` has
  full measure, and 2.2 with `c = 1` gives `1 ≤ 4 m^s μH[s](K)`. So `μH[s](K) ≠ 0` and `s ≤ dimH K`.
- *The telescoping step (integer parts).* Claim: for every `ε > 0`, `α S_k − S_ℓ(k) ≥ −εk` for
  infinitely many `k`. As `n^ℓ ≤ m^k` exactly when `ℓ ≤ αk`, `ℓ(k) = ⌊αk⌋`, and `S` has increments
  in `[0, log n]`; so the claim is the case `f = S` of the Kenyon–Peres lemma,
  `limsup_k (α f(k) − f(⌊αk⌋))/k ≥ 0` for every `f : ℕ → ℝ` with bounded increments and every
  `α > 0` (proved in google-deepmind/formal-papers as
  `PaperLib.Dynamics.limsup_scaled_sub_floor_nonneg`; see Scope). The case needed, `f = S ≥ 0`, is
  proved here by the following chain. If the claim fails, `S_ℓ(k) > α S_k + εk` for all `k ≥ K₀`.
  Since `ℓ` takes every natural value and `ℓ(k) ≤ k`, choose `k₀ ≥ max(K₀, 1)` and inductively
  `k_(i+1)` with `ℓ(k_(i+1)) = kᵢ`; then `k_(i+1) ≥ kᵢ ≥ K₀`. At `k = k_(i+1)`:
  `S_kᵢ > α S_k(i+1) + ε k_(i+1)`. As `kᵢ = ℓ(k_(i+1)) ≤ α k_(i+1)` and `S_kᵢ ≥ 0`,
  `S_kᵢ / k_(i+1) ≤ α S_kᵢ / kᵢ`; dividing by `α k_(i+1)`, `S_k(i+1) / k_(i+1) < S_kᵢ / kᵢ − ε/α`.
  Hence `S_kⱼ / kⱼ < S_k₀ / k₀ − jε/α`, which is negative for large `j`, contradicting `S ≥ 0`.
  (Bishop and Peres write `αk` for `ℓ(k)` and sum a telescoping series; with the exact chain
  `ℓ(k_(i+1)) = kᵢ` no error term remains.)
- *Upper bound.* Given `s > γ`, put `ε = (s − γ) log m`. By the claim and the exact mass, every `ω`
  has `μ(Q_k(ω)) ≥ Z^(−k) e^(−εk) = m^(−ks)` for infinitely many `k`. By 2.1 with `A` everything,
  `μH[s](K) ≤ n^s < ∞`, so `dimH K ≤ s` (Mathlib's `dimH_le_of_hausdorffMeasure_ne_top`).

**Checks.**

- McMullen pattern: `dimH K = log₂(1 + 2^(log₃ 2)) ≈ 1.349684`, less than `b ≈ 1.369070`.
- `n = 4`, `m = 2`, `D = {(0, 0), (1, 0), (2, 0), (3, 1)}`: `α = 1/2`, `Z = √3 + 1`,
  `dimH K = log₂(1 + √3) ≈ 1.449984`, against `b = 3/2`.
- `m = n`: `Z = #D` and `γ = log #D / log m`, the value FractalGeometry 5.3 gives for the set of
  points whose base-`m` digit pairs lie in `D`; for the Sierpiński carpet (`m = 3`, all cells but
  the centre) both give `log 8 / log 3 ≈ 1.892789`.
- One nonempty row with `t` cells: `Z = t^α` and `γ = log t / log n = b`.
- On the Lean statement: if `D` is empty, no carpet exists, and `mcMullenSum = 0` would give
  `log 0`; the hypothesis on `K` excludes it.

*Needs:* 1.2, 2.1, 2.2, 3.1, 3.2; the Conventions on `ℓ` (it takes every natural value, and
`ℓ(k) ≤ αk`); Mathlib `le_dimH_of_hausdorffMeasure_ne_zero`, `dimH_le_of_hausdorffMeasure_ne_top`.

### 3.4 When the Hausdorff and box-counting dimensions agree

Prove `dimH_eq_upperBoxDim_iff`: if `m < n`, then for every carpet `K`, `dimH K = upperBoxDim K` if
and only if `D` has uniform horizontal fibres (Bishop and Peres, Exercise 4.2, without solution).

Route (proved here). By 3.3 and 1.4 the two sides are `ofReal γ` and `ofReal b`, with `γ, b ≥ 0`
(`Z ≥ 1` because some row is nonempty), so they are equal exactly when
`log Z = b log m = (1 − α) log R + α log #D`. Summing over the `R` nonempty rows (the others
contribute `0`), Jensen's inequality for the strictly concave function `t ↦ t^α` on `[0, ∞)`,
`0 < α < 1` (Mathlib `Real.strictConcaveOn_rpow`), with weights `1/R`, gives
`Z = R · avg r(j)^α ≤ R (#D/R)^α = R^(1−α) #D^α`, with equality exactly when all `r(j)` with
`r(j) ≥ 1` are equal (`StrictConcaveOn.map_sum_eq_iff_of_pos`).

- Consequently, for `m < n` and non-uniform fibres, `dimH K < lowerBoxDim K = upperBoxDim K`.

**Checks.**

- Uniform control: `n = 3`, `m = 2`, `D = {(0, 0), (2, 0), (1, 1), (2, 1)}`, `r = (2, 2)`:
  `γ = log₂(2 · 2^α) = 1 + log 2 / log 3 ≈ 1.630930 = b`.
- McMullen pattern (`r = (2, 1)`): `γ ≈ 1.349684 < b ≈ 1.369070`.
- `m < n` is needed: for `m = n = 3` and the non-uniform `D = {(0, 0), (1, 0), (0, 2)}`,
  `γ = log 3 / log 3 = 1 = b`.

*Needs:* 1.4, 3.3; Mathlib `Real.strictConcaveOn_rpow`, `StrictConcaveOn.map_sum_eq_iff_of_pos`.

### Examples

For the pattern `D = {(0, 0), (1, 0), (2, 0), (3, 1)}` of the `4 × 2` grid (three cells in row `0`,
one in row `1`), `Z = 1 + √3` and `γ = log₂(1 + √3)`; McMullen's weights are `3^(−1/2)/(1 + √3)` on
each cell of row `0` and `1/(1 + √3)` on the cell of row `1`.

### Dependencies

Layer 3 uses Layers 1 and 2, Tau Ceti's strong law on countable products and Mathlib's Jensen
inequalities.

## Layer 4: Infinite Hausdorff measure

### 4.1 A perturbed product measure

Prove `exists_tendsto_mul_measure_approxSquare`: if `m < n` and `D` does not have uniform horizontal
fibres, there are probability vectors `q_ν` on `D`, `ν ∈ ℕ`, such that for almost every `ω` with
respect to the product `λ` of the `q_ν`, `Z^k · λ(Q_k(ω)) → 0` (Bishop and Peres, Theorem 4.4.3 with
the power gauge, after Peres 1994).

Route (Bishop and Peres, proof of Theorem 4.4.3, with Hoeffding's inequality in place of the law of
the iterated logarithm, and the sums written out; only an upper bound on the fluctuations of `log
λ(Q_k(ω))` is used, and Bishop and Peres remark after their (4.4.5) that `O(k^(1−ε))` would
suffice). Let `p = p*`, `u` the uniform vector on `D`, `P`, `U` their row distributions (`U(j) =
r(j)/#D`) and `p_min = min p > 0`.

- *Non-uniformity.* `p ≠ u`: `p(d) = r(row d)^(α−1)/Z` with `α < 1` takes two values because two
  nonempty rows have different `r(j)`. Hence
  `Δ = Σ_d (p(d) − u(d)) log p(d) = (1/(2#D)) Σ_(d,d') (p(d) − p(d'))(log p(d) − log p(d')) > 0`.
  Put `Δ' = Σⱼ (P(j) − U(j)) log P(j)`. From `log p(d) = (α − 1) log r(row d) − log Z`,
  `log P(j) = α log r(j) − log Z` and `Σ (p − u) = 0`, both `Δ/(α − 1)` and `Δ'/α` equal
  `Σ_d (p(d) − u(d)) log r(row d)`, so `α Δ + (1 − α) Δ' = 0`.
- *The measure.* For `0 < δ ≤ 1/2` let `εᵥ = δ / log(ν + 3)`, so `0 < εᵥ < 1/2` decreases to `0`,
  and `q_ν = (1 − εᵥ) p + εᵥ u`, with row distribution `Q_ν = (1 − εᵥ) P + εᵥ U`. Every `q_ν(d)` and
  `Q_ν(j)` (nonempty row) is at least `p_min/2`.
- *Entropy expansion.* `g(ε) = H(p + ε(u − p))` has `g'(0) = −Σ (u − p) log p = Δ` and
  `g''(ε) = −Σ (u − p)²/(p + ε(u − p))`, so `|g''| ≤ C = 4/p_min` for `ε ≤ 1/2` (`Σ (u − p)² ≤ 2`).
  Taylor's theorem gives `H(q_ν) ≥ H(p) + εᵥ Δ − C εᵥ²/2`, and likewise
  `H(Q_ν) ≥ H(P) + εᵥ Δ' − C εᵥ²/2`.
- *Expected log-mass.* By the product formula of 3.1,
  `log λ(Q_k(ω)) = Σ_(ν<ℓ) Xᵥ + Σ_(ℓ≤ν<k) Yᵥ` with `Xᵥ = log q_ν(ω ν)` and `Yᵥ = log Q_ν(bᵥ)`, and
  `E Xᵥ = −H(q_ν)`, `E Yᵥ = −H(Q_ν)`, so the expected value of `−log λ(Q_k(ω))` is
  `T_k = Σ_(ν<ℓ) H(q_ν) + Σ_(ℓ≤ν<k) H(Q_ν)`. With `E(j) = Σ_(ν<j) εᵥ`, the expansion gives
  `T_k ≥ ℓ H(p) + (k − ℓ) H(P) + Δ E(ℓ) + Δ' (E(k) − E(ℓ)) − (C/2) Σ_(ν<k) εᵥ²`, and by
  `Δ' = −α Δ/(1 − α)` the middle terms are `(Δ/(1 − α)) (E(ℓ) − α E(k))`.
  By 3.2, `α H(p) + (1 − α) H(P) = log Z`, so `ℓ H(p) + (k − ℓ) H(P) ≥ k log Z − |H(p) − H(P)|`.
- *The sums of `εᵥ`.* Let `f(t) = 1/log(t + 3)`, positive and decreasing on `[0, ∞)`. Comparing sums
  with integrals, `E(ℓ) ≥ δ ∫₀^ℓ f ≥ δ ∫₀^(αk) f − δ f(0)` (as `αk − ℓ < 1`) and
  `E(k) ≤ δ f(0) + δ ∫₀^k f`, so with `t = αs`,
  `E(ℓ) − α E(k) ≥ δ α ∫₀^k (f(αs) − f(s)) ds − 2δ f(0)`. Here `f(αs) − f(s) ≥ 0`, and for
  `s ≥ s₁ = 3 α^(−1/2)` one has `(s + 3)/(αs + 3) ≥ α^(−1/2)`, hence
  `f(αs) − f(s) ≥ log(1/α) / (2 log²(s + 3))`. So
  `E(ℓ) − α E(k) ≥ δ α log(1/α) (k − s₁) / (2 log²(k + 3)) − 2δ f(0)`. Splitting at `√k`,
  `Σ_(ν<k) εᵥ² ≤ δ² ((√k + 1)/log² 3 + 4k/log² k)`.
- *Choice of `δ`.* With `δ = min(1/2, Δ α log(1/α) / (16 C (1 − α)))`, the last two bullets give a
  constant `c₁ > 0` with `T_k ≥ k log Z + c₁ k / log² k` for all large
  `k`.
- *Fluctuations.* Under `λ` the letters are independent (Mathlib `iIndepFun_infinitePi`), and
  `Xᵥ − E Xᵥ`, `Yᵥ − E Yᵥ` are centred and take values in an interval of length
  `M = log(2/p_min)`, hence sub-Gaussian (`hasSubgaussianMGF_of_mem_Icc`). Hoeffding's inequality
  (`HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`), applied to the variables and to their
  negatives, bounds the probability that `|Σ_(ν<j) (Xᵥ − E Xᵥ)| ≥ j^(3/4)` by
  `2 exp(−2 j^(1/2) / M²)`, a summable sequence, and likewise for `Y`. By the Borel–Cantelli lemma
  (`measure_limsup_atTop_eq_zero`), almost surely both centred partial sums are less than `j^(3/4)`
  in absolute value for all large `j`.
- *Conclusion.* Writing the sum over `ℓ ≤ ν < k` as the difference of the partial sums to `k` and to
  `ℓ`, almost surely, for all large `k`,
  `log λ(Q_k(ω)) + k log Z ≤ −c₁ k / log² k + 3 k^(3/4) + O(1)`, which tends to `−∞`; so
  `Z^k λ(Q_k(ω)) → 0`.

**Checks.**

- McMullen pattern: `Δ ≈ 0.0151048`, `Δ' ≈ −0.0258219`, and `α Δ + (1 − α) Δ' = 0` to the working
  precision.
- The difference `T_k − k log Z` for the McMullen pattern and
  `δ = 1/2` is about `0.58`, `3.73` and `26.8` at `k = 10⁴, 10⁵, 10⁶`, close to `0.005 k / log² k`.
- With uniform fibres `p* = u`, so `Δ = 0` and the perturbation gains nothing.

*Needs:* 3.1 (product formula), 3.2; Mathlib `MeasureTheory.Measure.infinitePi`,
`MeasureTheory.Measure.infinitePi_pi`, `ProbabilityTheory.iIndepFun_infinitePi`,
`ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`,
`ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`,
`MeasureTheory.measure_limsup_atTop_eq_zero`.

### 4.2 The Hausdorff measure in the critical dimension

Prove `hausdorffMeasure_carpet_eq_top`: if `m < n` and `D` does not have uniform horizontal fibres,
then every carpet `K` has `μH[γ](K) = ∞`, and if `K ⊆ ⋃ᵢ Eᵢ` for a sequence of sets `Eᵢ`, then
`μH[γ](Eᵢ) = ∞` for some `i` (Bishop and Peres, Theorem 4.4.1, after Peres 1994).

Route (Bishop and Peres, proof of Theorem 4.4.1, with 2.2 in place of the Rogers–Taylor theorem).
Let `λ` and the full-measure set `G` be given by 4.1; `γ ≥ 0` because `Z ≥ 1`, and `Z^k = m^(kγ)`.
For every real `c > 0`, every `ω ∈ G` satisfies `λ(Q_k(ω)) ≤ c m^(−kγ)` for all large `k`. Given the
cover, `G ⊆ ⋃ᵢ (G ∩ π⁻¹(Eᵢ))` by 1.2, so `λ(G ∩ π⁻¹(Eᵢ)) > 0` for some `i` (countable subadditivity
of the outer measure). By 2.2 with `A = G ∩ π⁻¹(Eᵢ)`,
`0 < λ(A) ≤ 4 c m^γ μH[γ](π(A)) ≤ 4 c m^γ μH[γ](Eᵢ)` for every `c > 0`, so `μH[γ](Eᵢ) = ∞`. The
cover `Eᵢ = K` gives the first claim.

- Consequently, for these patterns and `0 ≤ s`, `μH[s](K)` is `∞` for `s ≤ γ` and `0` for `s > γ`
  (Mathlib's `hausdorffMeasure_of_lt_dimH` and `hausdorffMeasure_of_dimH_lt` with 3.3): no exponent
  gives a positive finite value.

**Checks.**

- McMullen pattern: `μH[1.349684…](K) = ∞`.
- `m < n` is needed: for `m = n = 3` and `D = {(0, 0), (1, 0), (0, 2)}` the maps are similarities of
  ratio `1/3` satisfying the open set condition with the open unit square, so Tau Ceti's
  `TauCeti.IFS.IsAttractor.hausdorffMeasure_le` (as `3 · (1/3) = 1`) and FractalGeometry 4.4 give
  `0 < μH[1](K) ≤ diam K < ∞`.

*Needs:* 1.2, 2.2, 3.3, 4.1; Mathlib `MeasureTheory.measure_iUnion_le`,
`hausdorffMeasure_of_lt_dimH`, `hausdorffMeasure_of_dimH_lt`.

### Examples

For the pattern `D = {(0, 0), (1, 0), (2, 0), (3, 1)}` of the `4 × 2` grid of Layer 3's Examples,
`μH[log₂(1 + √3)](K) = ∞`, while `μH[s](K) = 0` for every `s > log₂(1 + √3)`, in particular for
`s = 3/2`, the box-counting dimension of `K` (1.4).

### Dependencies

Layer 4 uses Layers 1 to 3, Mathlib's sub-Gaussian (Hoeffding) bounds and the Borel–Cantelli
lemma.

## Scope and ownership

This roadmap owns the carpet system of a pattern, its approximate squares and its box-counting
dimension (Layer 1), the two mass distribution estimates along approximate squares in the form of
Hausdorff measure bounds (Layer 2), the decay of approximate squares under Bernoulli measures, the
variational principle, McMullen's formula and its comparison with the box-counting dimension (Layer
3), and the infinite Hausdorff measure in the critical dimension (Layer 4). The identification of
the carpet with the set of digit sums (1.2) is a consequence of Tau Ceti and not a target.

Taken from the libraries and from other roadmaps, and not restated:

- Tau Ceti has iterated function systems and attractors (`TauCeti.IFS`, `TauCeti.IFS.IsAttractor`
  in `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Basic.lean`), the existence and
  uniqueness of the attractor (`TauCeti.IFS.existsUnique_isAttractor`, `Hutchinson.lean` in the same
  folder), the coding map (`TauCeti.IFS.IsCodingMap`, `TauCeti.IFS.IsCodingMap.range_eq`,
  `CodingMap.lean` there), the box-counting dimensions (`TauCeti.upperBoxDim`,
  `TauCeti.lowerBoxDim`, `TauCeti/Topology/MetricSpace/BoxCountingDimension.lean`) and the mass
  distribution principle for balls (`MeasureTheory.Measure.measure_le_mul_hausdorffMeasure`,
  `TauCeti/MeasureTheory/Covering/HausdorffDensity.lean`). Every carpet is an attractor of a
  `TauCeti.IFS`, and 1.4 and 3.4 are stated for Tau Ceti's box-counting dimensions.
- FractalGeometry owns self-similar measures (1.5), the open set condition (4.4) and the dimension
  theory of self-similar sets (Layers 4 and 5). It lists self-affine sets as outside its scope; this
  roadmap takes them up. Its 5.3 is the case `m = n` of 3.3, used as a Check.
- DimensionOfMeasuresAndDigitSets states Billingsley's lemma for the intervals of an integer base on
  the line. The approximate squares of Layer 1 are rectangles of the plane and are not intervals of
  one base, so 2.1 and 2.2 do not follow from it; they are proved here directly.

Already in the libraries and consumed: Hausdorff measure and dimension, covering numbers, countable
products of probability measures and their independence, sub-Gaussian bounds and Hoeffding's
inequality, the Borel–Cantelli lemma, Jensen's inequality with its equality case (Mathlib); the
strong law of large numbers on countable products, iterated function systems, their attractors and
coding maps, and the box-counting dimensions with their comparison lemmas (Tau Ceti).

Not treated:

- Packing dimension and packing measure of carpets (Bishop and Peres, Lemma 4.5.1 and Theorem
  4.5.2): the packing dimension is defined neither in the pinned libraries nor in a roadmap that
  this one builds on. For rectangular systems under the rectangular open set condition,
  lean-fractal-geometry proves that the packing dimension equals the box-counting dimension
  (`fraserROSC_holds`; see the prior formal work below).
- Positive finite Hausdorff measure in the uniform case (Bishop and Peres, Exercise 4.3, attributed
  there to McMullen, without proof).
- The zero-or-infinity dichotomy for general gauge functions (Bishop and Peres, Theorem 4.3.2) and
  the gauge refinement of Theorem 4.4.2: Hausdorff measures are used here for power gauges only, for
  which the dichotomy is the bullet of 4.2.
- Self-affine sets of finite type, the carpets of Lalley–Gatzouras and Barański, and the projection
  theorems for carpets, described in Bishop and Peres, Section 4.5, without proofs.

Prior formal work. Pinned Mathlib and Tau Ceti, the roadmaps on main, and the Lean libraries
atlas-lean, cslib-frontier, lean-pool, physlib, formal-conjectures, PDEAtlas and math-proof/lemma
contain no statement on self-affine carpets. Two public Lean libraries, both without `sorry` in the
files named, prove part of the subject; neither is a dependency of Tau Ceti.

- google-deepmind/formal-papers (commit `73c76b4ba`), file
  `PaperLib/Dynamics/IteratedFunctionSystem/BedfordMcMullen.lean`: the carpet as a coded set
  (`carpetSet`, `carpetSet_eq_biUnion_carpetMap`), symbolic and geometric approximate squares
  (`approxSquareSymbol`, `approxSquare`), the Kenyon–Peres lemma `limsup_scaled_sub_floor_nonneg`,
  whose case of nonnegative functions is the telescoping step that 3.3 proves directly, and the
  approximate-square Billingsley lemmas `ofReal_le_dimH_of_approxSquare_liminf` and
  `dimH_le_ofReal_of_approxSquare_liminf` for `2 ≤ m < n`, whose conclusions are bounds for `dimH`
  only. 2.1 and 2.2 bound Hausdorff measures instead: 4.2 needs the measure bound of 2.2 in the
  critical dimension itself, which no bound on `dimH` gives. The same file computes `dimH` for the
  full `2 × 3` grid and for one cell, not McMullen's formula. In `DiagonalSelfAffine.lean` the same
  library proves the Falconer–Miao upper bound of `dimH` by the affinity dimension for diagonal
  systems, in `FengHu.lean` the Feng–Hu formula `fengHu_diagonalSelfAffine_measure_dim` for the
  dimension of a Bernoulli measure on a diagonal system (assuming almost-everywhere injective coding
  and a given dimension of the vertical projection), and in `DiagonalSliceDim.lean` and
  `DiagonalAssouadSlices.lean` dimensions of slices and an Assouad bound; none of them states
  McMullen's formula or a Hausdorff measure of a carpet. 3.1 is the symbolic counterpart, along
  approximate squares, of the Feng–Hu formula for carpets.
- sascha2718/lean-fractal-geometry (commit `2f3f2589c`): Fraser's formula for the box-counting and
  packing dimensions of rectangular systems under the rectangular open set condition,
  `FractalGeometry.RectangularIFS.fraserROSC_holds` in
  `FractalGeometry/SelfAffine/Rectangular/Fraser.lean`, whose case of Bedford–McMullen systems gives
  the box-counting dimension `b` of 1.4; it is not a dependency of Tau Ceti, so 1.4 is stated here
  as a target, for Tau Ceti's box-counting dimensions and with its own route; the Assouad
  dimension of carpets, `mackay_dimension` in `SelfAffine/BedfordMcMullen.lean` and `carpet_dimA` in
  `FractalGeometry/Probability/GridPercolation/CarpetLowerBound.lean`; and the box-counting
  dimension of random carpets, `gatzourasLalley_boxDimension` in
  `FractalGeometry/Probability/GridPercolation/GatzourasLalley.lean`. Its Hausdorff dimension
  theorems for self-affine sets, Rapaport's `BoxLike.Rapaport.rapaportDiagonalDimension_holds`
  (`dim_H = min{2, affinity dimension}` for diagonal systems whose two axis systems are
  exponentially separated, which fails as soon as two cells share a row or a column, in particular
  for every pattern without uniform fibres) and the Ledrappier–Young formula
  `FractalGeometry.planarFengLedrappierYoung_holds` for measures, do not give McMullen's formula;
  the library states no Hausdorff dimension formula and no Hausdorff measure statement for
  Bedford–McMullen carpets.

## Exact supplier contracts

### From Mathlib

- `Mathlib/MeasureTheory/Measure/Hausdorff.lean`: `MeasureTheory.Measure.hausdorffMeasure` (notation
  `μH[d]`); `hausdorffMeasure_apply` (the supremum over `r > 0` of the infimum of
  `Σ (diam tₙ)^d` over countable covers by sets of diameter at most `r`, empty sets contributing
  `0`); `le_hausdorffMeasure` (if `μ U ≤ (diam U)^d` for every `U` of diameter at most `ε > 0`, then
  `μ ≤ μH[d]`).
- `Mathlib/Topology/MetricSpace/HausdorffDimension.lean`: `dimH`,
  `le_dimH_of_hausdorffMeasure_ne_zero` and `dimH_le_of_hausdorffMeasure_ne_top` (for `d : ℝ≥0`),
  `hausdorffMeasure_of_lt_dimH` and
  `hausdorffMeasure_of_dimH_lt`, `ContinuousLinearEquiv.dimH_image`.
- `Mathlib/Probability/ProductMeasure.lean`: `MeasureTheory.Measure.infinitePi` (product of
  probability measures), `MeasureTheory.Measure.infinitePi_pi` (the mass of a box over a finite set
  of coordinates with measurable sides is the product of the masses).
  `Mathlib/Probability/Independence/InfinitePi.lean`: `ProbabilityTheory.iIndepFun_infinitePi`.
  `Mathlib/Probability/ProbabilityMassFunction/Constructions.lean` and `Basic.lean`: `PMF`,
  `PMF.toMeasure` (a probability measure).
- `Mathlib/Probability/Moments/SubGaussian.lean`: `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`
  (a variable with values in `[a, b]`, centred, is sub-Gaussian with parameter `((b − a)/2)²`) and
  `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` (Hoeffding: for independent
  sub-Gaussian variables with parameters `cᵢ`, the probability that the sum exceeds `ε ≥ 0` is at
  most `exp(−ε²/(2 Σ cᵢ))`).
- `Mathlib/MeasureTheory/OuterMeasure/BorelCantelli.lean`: `measure_limsup_atTop_eq_zero`.
  `Mathlib/MeasureTheory/Measure/Continuity.lean`: `Directed.measure_iUnion` (for a countable
  directed family of arbitrary sets). `MeasureTheory.Measure.le_map_apply` (for `f` a.e.-measurable,
  `μ (f⁻¹ s) ≤ (map f μ) s` for every set `s`), `MeasureTheory.Measure.restrict_apply_self`,
  `MeasureTheory.measure_iUnion_le`.
- `Mathlib/Analysis/Convex/Jensen.lean`: `ConcaveOn.le_map_sum`,
  `StrictConcaveOn.map_sum_eq_iff_of_pos` (equality in Jensen's inequality with positive weights
  exactly when the points are equal). `Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean`:
  `strictConcaveOn_log_Ioi`. `Mathlib/Analysis/Convex/SpecificFunctions/Pow.lean`:
  `Real.strictConcaveOn_rpow` (`x ↦ x^p` on `[0, ∞)` for `0 < p < 1`).
  `Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean`: `Real.negMulLog`.
- `Mathlib/Topology/MetricSpace/CoveringNumbers.lean`: `Metric.coveringNumber` (the least
  cardinality, in `ℕ∞`, of a subset `C ⊆ A` such that every point of `A` is within `ε` of a point of
  `C`) and `Metric.coveringNumber_anti` (antitone in the radius).
- Elementary inputs: `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`
  (`Mathlib/Data/Nat/Log.lean`); `Real.ofDigits`, `Real.continuous_ofDigits` and
  `Real.ofDigits_eq_sum_add_ofDigits` (`Mathlib/Analysis/Real/OfDigits.lean`: the value of a digit
  sequence in base `b`, its continuity, and the split after `n` digits into a finite sum and
  `b^(−n)` times the value of the shifted sequence);
  `LipschitzWith.of_dist_le_mul`, `Prod.dist_eq`.

### From Tau Ceti

- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Basic.lean`: `TauCeti.IFS` (maps `F i`, each
  Lipschitz with a prescribed ratio in `(0, 1)`) and `TauCeti.IFS.IsAttractor` (a nonempty compact
  `K` with `⋃ i, F i '' K = K`).
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Hutchinson.lean`:
  `TauCeti.IFS.existsUnique_isAttractor` (a finite nonempty system on a nonempty complete space has
  exactly one attractor); used in the Conventions.
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/CodingMap.lean`: `TauCeti.IFS.IsCodingMap`,
  `TauCeti.IFS.isCodingMap_iff` (a continuous `π` with `π ω = F (ω 0) (π (σ ω))`) and
  `TauCeti.IFS.IsCodingMap.range_eq` (for a finite discrete index type, the range of a coding map is
  the attractor); used in 1.2.
- `TauCeti/Topology/MetricSpace/BoxCountingDimension.lean`: `TauCeti.upperBoxDim` and
  `TauCeti.lowerBoxDim` (infima of the exponents `d ≥ 0` with `coveringNumber ε A ≤ ε^(−d)` for all
  small, respectively arbitrarily small, `ε > 0`); `TauCeti.upperBoxDim_le_of_eventually_le_mul`
  (`N(ε) ≤ C ε^(−d)` for all small `ε > 0`, with `C ≠ ∞`, gives `upperBoxDim A ≤ d`),
  `TauCeti.frequently_coveringNumber_le_of_lowerBoxDim_lt` and `TauCeti.lowerBoxDim_le_upperBoxDim`;
  used in 1.4.
- `TauCeti/Topology/MetricSpace/IteratedFunctionSystem/DimensionUpperBound.lean`:
  `TauCeti.IFS.IsAttractor.hausdorffMeasure_le` (for a finite system and `Σ rᵢ^s = 1`,
  `μH[s] K ≤ (diam K)^s`); used in a Check of 4.2.
- `TauCeti/Analysis/Real/OfDigits.lean`: `Real.sum_ofDigitsTerm_le_ofDigits` and
  `Real.ofDigits_le_sum_ofDigitsTerm_add` (the value of a digit sequence lies between the sum of its
  first `n` digit terms and that sum plus `b^(−n)`); used in 1.3.
- `TauCeti/Probability/StrongLaw.lean`: `TauCeti.Probability.strong_law_ae_infinitePi` (for a
  probability measure `Q` and a measurable `Q`-integrable `f`, almost every `x` for the countable
  power of `Q` has `(1/n) Σ_(i<n) f(xᵢ) → ∫ f dQ`).

### From TauCetiRoadmap.FractalGeometry

- 4.4: IFS.hausdorffMeasure_pos_of_openSetCondition, used in a Check of 4.2; 5.3:
  dimH_digitRestricted, used in a Check of 3.3.

## References

- Christopher J. Bishop and Yuval Peres, *Fractals in Probability and Analysis*, draft of
  1 December 2015 on the first author's page,
  [book1Dec15.pdf](https://www.math.stonybrook.edu/~bishop/classes/math324.F15/book1Dec15.pdf),
  Chapter 4, pp. 119–134. The numbering used above is that of this draft; the book was published
  by Cambridge University Press in 2017.
- Curt McMullen, *The Hausdorff dimension of general Sierpiński carpets*, Nagoya Mathematical
  Journal 96 (1984), 1–9; and Yuval Peres, *The self-affine carpets of McMullen and Bedford have
  infinite Hausdorff measure*, Mathematical Proceedings of the Cambridge Philosophical Society 116
  (1994), 513–526. Cited through Bishop and Peres, who give their proofs in Chapter 4.
- google-deepmind/formal-papers, commit `73c76b4ba`,
  [BedfordMcMullen.lean](https://github.com/google-deepmind/formal-papers/blob/73c76b4ba5589d4214cc55baeacc7d3984d29c86/PaperLib/Dynamics/IteratedFunctionSystem/BedfordMcMullen.lean)
  (Apache-2.0).
- sascha2718/lean-fractal-geometry, commit `2f3f2589c`,
  [Fraser.lean](https://github.com/sascha2718/lean-fractal-geometry/blob/2f3f2589cf364811ba240b2195a583cd2228f870/FractalGeometry/SelfAffine/Rectangular/Fraser.lean)
  (Apache-2.0).
