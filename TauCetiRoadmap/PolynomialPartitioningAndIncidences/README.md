# Roadmap: polynomial partitioning and incidences

**Summary.** This roadmap builds the partitioning of real space by zero sets of polynomials and
uses it to count incidences in the plane. Its objects are the sets where a real polynomial is
positive, negative and zero, polynomials that bisect a measure or a finite set, the sign classes
of a finite family of polynomials, and incidences between a finite set of points and a finite
family of plane curves. Its headline theorems are these.

- The polynomial ham sandwich theorem of Stone and Tukey: fewer than `(n + D choose n)` finite
  Borel measures on `ℝⁿ` are simultaneously bisected by one nonzero polynomial of degree at most
  `D`, in the sense that each of the two open sides carries at most half of each measure; for
  measures that give measure zero to every proper real hypersurface the two sides carry equal
  measure. Finite sets are the case of counting measures.
- The partitioning theorem of Guth and Katz: for a finite Borel measure `μ` on `ℝⁿ`, `n ≥ 1`,
  and every `J ≥ 0` there are `J` nonzero polynomials with sum of degrees at most
  `2 n² 2^(J/n)` such that each of the `2^J` sign classes has measure at most `μ(ℝⁿ) / 2^J`.
  In terms of the degree: for every real `D ≥ 1` there is such a family with sum of degrees at
  most `D` and all classes of measure at most `2 (2n²)ⁿ D⁻ⁿ μ(ℝⁿ)`.
- The incidence theorem for lines and circles: let `Γ` be a family of `n` lines and circles in
  the plane, any two of which meet in at most `s` points and at most `s` of which pass through
  any `k` given points, `k ≥ 2`. Then `m` points and `Γ` have at most
  `C (m^(k/(2k−1)) n^((2k−2)/(2k−1)) + m + n)` incidences, with `C` depending on `k` and `s`
  only. Consequences: a bound for the number of points lying on at least `r` members of such a
  family; at most `C m^(4/3)` pairs at distance one among `m` points of the plane; and at most
  `C (m^(3/5) n^(4/5) + m + n)` incidences between `m` points and `n` circles.

The roadmap takes the ham sandwich theorem for hyperplanes from TopologicalCombinatorics and
applies it after the Veronese embedding. It takes the vanishing of a polynomial along a line from
Tau Ceti's line restriction lemmas, which implement a section of PolynomialMethodInCombinatorics.
It feeds DistinctDistances, which uses the partitioning theorem in `ℝ³` and the incidence
theorem for lines.

Layer 1 defines the sign sets and bisection and proves the polynomial ham sandwich theorem.
Layer 2 defines sign classes, proves the partitioning theorem and bounds the number of classes a
line or a circle meets. Layer 3 defines incidences and degrees of freedom, proves the elementary
bounds and the incidence theorem, and derives its consequences.

## Conventions

- `ℝⁿ` is `Fin n → ℝ` with the product topology and its Borel `σ`-algebra, which is the product
  `σ`-algebra. Polynomials are `MvPolynomial (Fin n) ℝ`; `f(x)` is `MvPolynomial.eval x f` and
  the degree of `f` is `f.totalDegree`, so the zero polynomial has degree `0`.
- A measure on `ℝⁿ` is a `MeasureTheory.Measure (Fin n → ℝ)`; all measures are finite
  (`IsFiniteMeasure`). Measures take values in `ℝ≥0∞`, and an inequality `μ A ≤ μ B / 2` is
  stated as `2 * μ A ≤ μ B`.
- The plane of Layer 3 is `E = EuclideanSpace ℝ (Fin 2)`. A line of `E` is the carrier of an
  `AffineSubspace ℝ E` whose direction has dimension `1`; a circle is `Metric.sphere c r` with
  `r > 0`. A polynomial `f ∈ ℝ[x₁, x₂]` is evaluated at a point of `E` through its coordinate
  function `Fin 2 → ℝ`.
- Counts are natural numbers and are cast to `ℝ` in the bounds; real powers are `Real.rpow`.
- Constants called `C` are positive reals depending only on the parameters named in the
  statement. A statement "there is `C` such that for all …" quantifies `C` first.

## Layer 1: sign sets, bisection and the polynomial ham sandwich theorem

### 1.1 Sign sets and zero sets

For `f ∈ ℝ[x₁, …, xₙ]` define

- `posSet f = {x | 0 < f(x)}`, `negSet f = {x | f(x) < 0}` and `zeroSet f = {x | f(x) = 0}`.

Prove:

- `posSet f` and `negSet f` are open and `zeroSet f` is closed; the three sets are pairwise
  disjoint with union `ℝⁿ`.
- `negSet (−f) = posSet f`; for `c > 0`, `posSet (c • f) = posSet f` and
  `negSet (c • f) = negSet f`; `zeroSet (f * g) = zeroSet f ∪ zeroSet g`.
- `zeroSet f = univ` if and only if `f = 0`.
- If polynomials `f_j` of degree at most `D` converge to `f` coefficientwise, then `f_j → f`
  uniformly on every compact subset of `ℝⁿ`.

*Needs:* Mathlib `MvPolynomial.eval`, `MvPolynomial.totalDegree`, `MvPolynomial.funext`.

**Checks.**
- For `f = x₁ x₂` on `ℝ²`, `zeroSet f` is the union of the two axes, `posSet f` the open first
  and third quadrants and `negSet f` the other two open quadrants.
- For `f = x₁² + x₂²`, `negSet f = ∅` and `zeroSet f = {0}`: a zero set need not separate.

### 1.2 Bisection

Definitions, for `f ∈ ℝ[x₁, …, xₙ]`:

- `Bisects f μ`, for a measure `μ` on `ℝⁿ`: `2 * μ (posSet f) ≤ μ univ` and
  `2 * μ (negSet f) ≤ μ univ`.
- `BisectsFinset f S`, for a finite set `S ⊆ ℝⁿ`: at most `|S| / 2` points of `S` lie in
  `posSet f` and at most `|S| / 2` lie in `negSet f`, that is
  `2 * #{x ∈ S | 0 < f(x)} ≤ #S` and `2 * #{x ∈ S | f(x) < 0} ≤ #S`.

Prove:

- `BisectsFinset f S` if and only if `f` bisects the counting measure `∑_{x ∈ S} δ_x` of `S`.
- If `μ` is finite and `μ (zeroSet f) = 0`, then `Bisects f μ` if and only if
  `μ (posSet f) = μ (negSet f)`.
- If `f` bisects `μ`, so do `−f` and `c • f` for every real `c ≠ 0`; the zero polynomial bisects
  every measure, which is why the theorems below ask for a nonzero polynomial.

*Needs:* §1.1; Mathlib `MeasureTheory.Measure.dirac`, `MeasureTheory.IsFiniteMeasure`.

**Checks.**
- On `ℝ`, `f = x` bisects `δ_{−1} + δ_0 + δ_1`: one point on each open side and `2 · 1 ≤ 3`.
  The two sides need not each hold exactly half.
- On `ℝ`, `f = x` does not bisect `δ_1 + δ_2`, and `f = 2x − 3` does.
- `f = x₁² + x₂² − 1` bisects the Lebesgue measure restricted to the disc of radius `√2`:
  the open unit disc and the annulus `1 < |x|² < 2` both have area `π`.

### 1.3 Measures that vanish on hypersurfaces

Prove `exists_polynomial_measure_posSet_eq_measure_negSet`: let `n, D, m` be natural numbers with
`m < (n + D choose n)` and let `μ₁, …, μ_m` be finite measures on `ℝⁿ` with `μᵢ (zeroSet g) = 0`
for every nonzero polynomial `g` of degree at most `D`. Then there is a nonzero polynomial `f` of
degree at most `D` with `μᵢ (posSet f) = μᵢ (negSet f)` for every `i` (Stone and Tukey; Guth–Katz,
Theorem 4.3, for open sets of finite volume; Kaplan–Matoušek–Sharir, Theorem 2.5 and its proof,
for finite sets in the plane).

Since the zero set of a nonzero polynomial is Lebesgue-null (Tau Ceti's
`MvPolynomial.volume_setOfPred_eval_eq_zero`), the hypothesis holds for every measure absolutely
continuous with respect to Lebesgue measure; state the theorem for such measures as a corollary.

Route. Let `M = (n + D choose n) − 1`, the number of nonconstant monomials of degree at most `D`
(`TauCeti.finrank_restrictTotalDegree`). If `M = 0` there are no measures and `f = 1` works.
Otherwise let `v : ℝⁿ → EuclideanSpace ℝ (Fin M)` be the Veronese map, whose coordinates are the
nonconstant monomials of degree at most `D` in a fixed order; it is continuous. Apply the ham
sandwich theorem to the `M` measures `v_* μᵢ`, with zero measures added when `m < M`. A
hyperplane `{y | ⟨a, y⟩ = b}` with `a ≠ 0` has preimage `zeroSet g` for
`g = ∑_α a_α x^α − b`, a nonzero polynomial of degree at most `D`, so the pushed-forward
measures give measure zero to hyperplanes. The theorem gives `a ≠ 0` and `b` with
`v_* μᵢ {⟨a, y⟩ < b} = v_* μᵢ {b < ⟨a, y⟩}`, and `f = ∑_α a_α x^α − b` has the stated property.

*Needs:* §§1.1–1.2; TopologicalCombinatorics §5.1; Mathlib `MeasureTheory.Measure.map`,
`MvPolynomial.restrictTotalDegree`; Tau Ceti `TauCeti.finrank_restrictTotalDegree`,
`MvPolynomial.volume_setOfPred_eval_eq_zero`.

**Checks.**
- `n = 1`: `D` finite measures without atoms on `ℝ` are bisected by a nonzero polynomial of
  degree at most `D`, since `D < D + 1`. For `D = 1` this is the median of one measure.
- `n = 2`, `D = 1`: two measures, bisected by a line, the ham sandwich theorem in the plane.
  `D = 2`: five measures are bisected by a conic.
- The count cannot be raised to `(n + D choose n)`: on `ℝ` with `D = 1`, the Lebesgue measures of
  `[0, 1]` and `[2, 3]` have no common bisecting point.

### 1.4 Arbitrary finite measures and finite sets

Prove:

- `exists_bisecting_polynomial`: let `m < (n + D choose n)` and let `μ₁, …, μ_m` be finite
  measures on `ℝⁿ`. Then there is a nonzero polynomial `f` of degree at most `D` with
  `Bisects f μᵢ` for every `i`.
- `exists_bisecting_polynomial_finset`: for finite sets `S₁, …, S_m ⊆ ℝⁿ` with
  `m < (n + D choose n)` there is a nonzero polynomial `f` of degree at most `D` with
  `BisectsFinset f Sᵢ` for every `i` (Guth–Katz, Corollary 4.4; Kaplan–Matoušek–Sharir,
  Theorem 2.5).

Route for the first, extending the argument of Guth–Katz, Corollary 4.4, from finite sets to
finite measures. For `ε > 0` let `μᵢ^ε` be the measure
`A ↦ ∫ vol(A ∩ B(x, ε)) / vol(B(x, ε)) dμᵢ(x)`; it is absolutely continuous with respect to
Lebesgue measure and has the total mass of `μᵢ`. By §1.3 there is a nonzero `f_ε` of degree at
most `D` with `μᵢ^ε (posSet f_ε) = μᵢ^ε (negSet f_ε)`, hence both at most half the total mass,
for all `i`. Scale `f_ε` so that its coefficient vector has Euclidean norm `1`; the unit sphere
of the finite-dimensional space of polynomials of degree at most `D` is compact, so along a
sequence `ε_j → 0` the `f_{ε_j}` converge coefficientwise to some `f` with coefficient norm `1`,
in particular `f ≠ 0`. If `f(x) > 0`, then by the uniform convergence of §1.1 the polynomial
`f_{ε_j}` is positive on `B(x, ε_j)` for all large `j`, so the integrand
`vol(posSet f_{ε_j} ∩ B(x, ε_j)) / vol(B(x, ε_j))` tends to `1` on `posSet f`. Fatou's lemma
gives `μᵢ (posSet f) ≤ liminf μᵢ^{ε_j} (posSet f_{ε_j}) ≤ μᵢ(ℝⁿ) / 2`, and the same for
`negSet`. The second statement is the first for counting measures, by the first statement of
§1.2.

*Needs:* §§1.1–1.3; Mathlib `MeasureTheory.lintegral_liminf_le`, `isCompact_sphere`,
`MeasureTheory.Measure.dirac`.

**Checks.**
- On `ℝ` with `D = 1`, the measure `2δ₀ + δ₁` is bisected by `f = x`: the positive side has mass
  `1 ≤ 3/2` and the negative side mass `0`. No polynomial of degree at most `1` gives the two
  open sides equal mass unless both are `0`, so for measures with atoms the inequality form is
  the correct statement.
- Four points of the plane in convex position are bisected, together with any second finite set,
  by a line (`D = 1`, `m = 2 < 3`).
- For `m = 0` the statement is trivial, with `f = 1`, and it holds for `n = 0` and for `D = 0`,
  where `(n + D choose n) = 1` forces `m = 0`.

### Examples

For `n = 2` and `D = 2` the Veronese map is `(x, y) ↦ (x, y, x², xy, y²)` into `ℝ⁵`, and a
hyperplane of `ℝ⁵` pulls back to a conic. For `n = 3` and `D = 2` it maps into `ℝ⁹`: nine finite
sets in space are bisected by one quadric.

### Dependencies

TopologicalCombinatorics §5.1 for the ham sandwich theorem for hyperplanes; Mathlib's measure
theory and multivariate polynomials; Tau Ceti's dimension of the space of polynomials of bounded
degree and its null zero set of a nonzero polynomial.

## Layer 2: polynomial partitioning

### 2.1 Sign classes

For a family `f = (f₁, …, f_J)` of polynomials in `ℝ[x₁, …, xₙ]`, indexed by `Fin J`, and a sign
vector `σ : Fin J → Bool`, define

- `signClass f σ = {x | ∀ j, 0 < f_j(x) if σ j, and f_j(x) < 0 otherwise}`.

Prove:

- Every sign class is open, and the classes of distinct sign vectors are disjoint.
- The union of the `2^J` classes is the complement of `zeroSet (∏ⱼ f_j)`.
- For a family extended by one polynomial `g`, the two classes over `σ` are
  `signClass f σ ∩ posSet g` and `signClass f σ ∩ negSet g`.
- A preconnected set disjoint from `zeroSet (∏ⱼ f_j)` lies in one sign class.

For `J = 0` the only class is `ℝⁿ` and the empty product is `1`.

*Needs:* §1.1; Mathlib `IsPreconnected.intermediate_value`.

**Checks.**
- `f = (x₁, x₂)` on `ℝ²`: the four classes are the open quadrants and
  `zeroSet (x₁ x₂)` is the union of the axes.
- `f = (x₁, x₁)`: the classes for the sign vectors `(+, −)` and `(−, +)` are empty. Classes may
  be empty, and they need not be connected: for `f = (x₁² − 1)` the class of `+` is
  `{|x₁| > 1}`.

### 2.2 The partitioning theorem

Prove `exists_partitioning_polynomials`: let `n ≥ 1`, let `μ` be a finite measure on `ℝⁿ` and let
`J ≥ 0`. Then there are nonzero polynomials `f₁, …, f_J` with

- `∑ⱼ deg f_j ≤ 2 n² 2^(J/n)`, and
- `2^J * μ (signClass f σ) ≤ μ univ` for every sign vector `σ`

(Guth–Katz, Theorem 4.1, for finite sets with an unspecified constant; Kaplan–Matoušek–Sharir,
Theorem 2.6, in the plane). The corollary `exists_partitioning_polynomials_finset` for a finite
set `S ⊆ ℝⁿ` reads `2^J * #(S ∩ signClass f σ) ≤ #S`.

Route. Induction on `J`. Given `f₁, …, f_J`, apply `exists_bisecting_polynomial` to the `2^J`
restrictions of `μ` to the sign classes, with the least degree `D` for which
`2^J < (n + D choose n)`; the new polynomial halves every class, since by §2.1 it splits each
class into its parts where it is positive and where it is negative. Since
`(n + D choose n) = ∏_{i=1}^{n} (D + i)/i ≥ (1 + D/n)ⁿ`, the degree
`D_{J+1} = ⌊n (2^(J/n) − 1)⌋ + 1 ≤ n 2^(J/n)` suffices. Summing the geometric series and using
`2^(1/n) − 1 ≥ (log 2)/n` gives
`∑_{j=1}^{J} D_j ≤ n (2^(J/n) − 1)/(2^(1/n) − 1) ≤ (n²/log 2) 2^(J/n) ≤ 2 n² 2^(J/n)`.

*Needs:* §1.4, §2.1; Mathlib `MeasureTheory.Measure.restrict`, `Nat.choose`, `Real.rpow`,
`Real.add_one_le_exp`.

**Checks.**
- `J = 0`: the empty family, with sum of degrees `0 ≤ 2n²` and the single class `ℝⁿ`.
- `n = 1`, `μ` Lebesgue measure on `[0, 1]`, `J = 2`: `f₁ = x − 1/2` and
  `f₂ = (x − 1/4)(x − 3/4)` give four classes of length `1/4`, with degrees `1 + 2 ≤ 8`.
- In dimension `1` the bound is sharp up to the factor `2`. Let `μ` be Lebesgue measure on
  `[0, 1]`. A family with sum of degrees `D` has at most `D` zeros in all, so at most `D + 1`
  nonempty sign classes. The classes cover `[0, 1]` up to a finite set and each has measure at
  most `2^(−J)`, so all `2^J` of them have measure exactly `2^(−J)` and are nonempty; hence
  `D ≥ 2^J − 1`, against the bound `2 · 2^J` of the theorem.

### 2.3 Partitioning with a prescribed degree

Prove `exists_partitioning_polynomials_of_degree`: let `n ≥ 1`, `μ` a finite measure on `ℝⁿ` and
`D ≥ 1` real. Then there are `J ≥ 0` and nonzero `f₁, …, f_J` with `∑ⱼ deg f_j ≤ D` and
`μ (signClass f σ) ≤ 2 (2n²)ⁿ D⁻ⁿ μ univ` for every `σ` (Guth, lecture notes for 18.S997,
lecture "Polynomial cell decompositions", Theorems 1.1 and 5.1, for finite sets, with an
unspecified constant `C(n)` and with the connected components of the complement of the zero set
of the product in the place of the sign classes; each such component lies in one sign class by
§2.1, so the statement with sign classes is the stronger one).

Route. If `D < 2n²` take `J = 0`; the single class has measure `μ univ ≤ 2 (2n²/D)ⁿ μ univ`.
Otherwise let `J = ⌊n log₂ (D / (2n²))⌋`. Then `2 n² 2^(J/n) ≤ D` and
`2^J > (D/(2n²))ⁿ / 2`, and §2.2 gives the family.

*Needs:* §2.2; Mathlib `Real.logb`, `Nat.floor`.

**Checks.**
- For `n = 2` the bound on the classes is `128 D⁻² μ univ`, and for `n = 3` it is
  `11664 D⁻³ μ univ`.
- For `D = 1` and `n = 1`: `J = 0` and the bound `4 μ univ` holds trivially; the statement has
  content only for `D ≥ 2n² · 2^(1/n)`.

### 2.4 Lines and circles against a zero set

For a line of `ℝⁿ` write `{a + t v | t ∈ ℝ}` with `v ≠ 0`. For `f ∈ ℝ[x₁, …, xₙ]`, a line either
lies in `zeroSet f` or meets it in at most `deg f` points (Kaplan–Matoušek–Sharir, Lemma 2.1, in
the plane): a polynomial that vanishes at more than `deg f` points of a line vanishes on all of
it, by Tau Ceti's `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`. This is not a target.
Prove:

- For a family `f₁, …, f_J`, a line not contained in `zeroSet (∏ⱼ f_j)` meets at most
  `1 + ∑ⱼ deg f_j` sign classes.

In the plane `E`, for `f ∈ ℝ[x₁, x₂]`:

- If `f ≠ 0`, at most `deg f` lines of `E` lie in `zeroSet f` (Kaplan–Matoušek–Sharir,
  Lemma 2.2).
- A circle either lies in `zeroSet f` or meets it in at most `2 deg f` points.
- The circle with centre `c` and radius `r > 0` lies in `zeroSet f` if and only if
  `(x₁ − c₁)² + (x₂ − c₂)² − r²` divides `f`.
- If `f ≠ 0`, at most `deg f / 2` circles lie in `zeroSet f`.
- For a family `f₁, …, f_J` with `D = ∑ⱼ deg f_j`, a circle not contained in `zeroSet (∏ⱼ f_j)`
  meets at most `max 1 (2D)` sign classes.

Routes. For lines, the restriction of `f` to the line is a polynomial in `t` of degree at most
`deg f` (Tau Ceti's `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`). The complement
in the line of at most `D` points consists of at most `D + 1` intervals, each preconnected and
disjoint from the zero set of the product, hence inside one class by §2.1. For the number of
lines in `zeroSet f`: fix a point `p` with `f(p) ≠ 0` and lines `ℓ₁, …, ℓ_k` in `zeroSet f`; a
line through `p` parallel to none of them and through none of their pairwise intersections meets
them in `k` distinct points of `zeroSet f` and is not contained in it, so `k ≤ deg f`.

For a circle, substitute the rational parametrization
`t ↦ c + r ((1 − t²)/(1 + t²), 2t/(1 + t²))`, which is a bijection from `ℝ` to the circle
without the point `c − (r, 0)`. The polynomial `g(t) = (1 + t²)^(deg f) f(γ(t))` has degree at
most `2 deg f` and its coefficient of `t^(2 deg f)` is `f(c − (r, 0))`. If `g = 0`, then `f`
vanishes on the whole circle. If `g ≠ 0`, it has at most `2 deg f` roots, and at most
`2 deg f − 1` when `f` vanishes at the omitted point, so the circle meets `zeroSet f` in at most
`2 deg f` points. For divisibility, divide `f` by `q = (x₁ − c₁)² + (x₂ − c₂)² − r²`, monic of
degree `2` in `x₂`: `f = q h + a(x₁) x₂ + b(x₁)`. For each of the infinitely many `x₁` with
`|x₁ − c₁| < r` the circle has two points with that abscissa, so `a(x₁) = b(x₁) = 0` and
`a = b = 0`. The polynomial `q` is irreducible, since a product of two polynomials of degree `1`
vanishes on a union of two lines, which contains at most four points of a circle; polynomials
`q` of distinct circles are not associated; hence the product of the `q` of `k` circles in
`zeroSet f` divides `f` and `2k ≤ deg f` by `MvPolynomial.totalDegree_mul_of_isDomain`. A circle
without `k ≥ 1` of its points consists of `k` open arcs, each preconnected.

*Needs:* §2.1; Mathlib `MvPolynomial.totalDegree_mul_of_isDomain`, `Polynomial.card_roots'`,
`AffineSubspace`, `Metric.sphere`, `UniqueFactorizationMonoid`; Tau Ceti
`MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`,
`MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`.

**Checks.**
- `f = x₁² + x₂² − 1` and the line `x₂ = 0`: two points, `2 ≤ deg f`. The line `x₂ = 2`: none.
- `f = x₁ x₂ (x₁ − x₂)` has degree `3` and its zero set contains exactly three lines.
- `f = x₁` and the unit circle: two points, `2 ≤ 2 deg f`, two arcs, one in each of the two
  classes. The circle of radius `1` around `(3, 0)` misses `zeroSet f` and lies in one class.
  For `D = 0`, for example the empty family, a circle meets one class while `2D = 0`, which is
  why the bound is `max 1 (2D)`.
- `f = (x₁² + x₂² − 1)(x₁² + x₂² − 4)` has degree `4` and contains two circles, `2 = 4/2`.
- A line meets all `D + 1` classes of `f = ((x₁ − 1), …, (x₁ − D))` on the `x₁`-axis.

### Examples

For the `m` points of a `√m × √m` grid in the plane and `J` even, the product of the `2^(J/2) − 1`
vertical and as many horizontal lines between consecutive blocks of columns and rows has degree
`2 · 2^(J/2) − 2` and `2^J` nonempty cells with `m / 2^J` points each, within the bound
`8 · 2^(J/2)` of §2.2.

### Dependencies

Layer 1; Tau Ceti's line restriction lemmas; Mathlib's unique factorization in polynomial rings.

## Layer 3: incidences of points with lines and circles

### 3.1 Incidences and degrees of freedom

For a type `α`, a finite set `P` of points of `α` and a finite set `Γ` of subsets of `α`, define

- `incidences P Γ`, the number of pairs `(p, γ)` with `p ∈ P`, `γ ∈ Γ` and `p ∈ γ`;
- `HasDegreesOfFreedom Γ k s`: any two distinct members of `Γ` have a finite intersection with
  at most `s` points, and for every set `T` of exactly `k` points at most `s` members of `Γ`
  contain `T` (Pach–Sharir's condition as stated in Kaplan–Matoušek–Sharir, Theorem 1.2, with one
  constant `s` in the place of their two).

Prove, for `m = #P`, `n = #Γ` and `Γ` with `HasDegreesOfFreedom Γ k s`:

- The count is the sum over `P` of the number of members through a point, and the sum over `Γ`
  of the number of points on a member; it is additive over a disjoint union of point sets.
- `incidences_le_card_add_mul_sq`: `incidences P Γ ≤ m + s n²`. This uses only the bound on
  pairwise intersections.
- `incidences_le_mul_card_add_mul_pow`: for `k ≥ 1`, `incidences P Γ ≤ (k − 1) n + s m^k`. This
  uses only the bound on members through `k` points
  (both are Kaplan–Matoušek–Sharir, Lemma 4.2, with explicit constants).

Routes. For the first: a point on `d ≥ 2` members satisfies `d ≤ d(d − 1)`, the number of ordered
pairs of distinct members through it, and the total number of such pairs with a common point of
`P` is at most `s n (n − 1)`; the points on at most one member contribute at most `m`. For the
second: a member with `i ≥ k` points of `P` contains `(i choose k) ≥ i/k` sets of `k` points, and
the total number of pairs of a `k`-set of `P` with a member containing it is at most
`s (m choose k) ≤ s m^k / k!`; the members with fewer than `k` points contribute at most
`(k − 1) n`.

Prove also, in the plane `E`, that a finite set `Γ` of distinct lines has
`HasDegreesOfFreedom Γ 2 1`, a finite set of distinct circles of radius `1` has
`HasDegreesOfFreedom Γ 2 2`, and a finite set of distinct circles has `HasDegreesOfFreedom Γ 3 2`.
Two distinct lines meet in at most one point and two distinct circles in at most two, so two
distinct points lie on at most one common line and three distinct points on at most one common
circle. The centres of the unit circles through two distinct points `p` and `q` lie on both of
the two distinct unit circles centred at `p` and at `q`, so there are at most two of them.

*Needs:* Mathlib `Finset.card`, `Finset.powersetCard`, `Nat.choose`, `Finset.sum_comm'`,
`AffineSubspace`, `affineSpan_pair_le_of_mem_of_mem`,
`AffineSubspace.eq_of_direction_eq_of_nonempty_of_le`, `Metric.sphere`,
`EuclideanGeometry.eq_of_mem_sphere_of_mem_sphere_of_finrank_eq_two`.

**Checks.**
- `n` concurrent lines and their common point: `n` incidences, `≤ 1 + n²` and `≤ n + 1`.
- `m` points on one line: `m` incidences, `≤ m + 1` and `≤ 1 + m²`.
- The number `k` of points must suit the family. For `n` distinct parabolas `y = a x² + b x + c`
  through two fixed points with distinct abscissae, two members meet in at most two points, so
  the pairwise condition holds with `s = 2`; but all `n` members contain the two fixed points, so
  `HasDegreesOfFreedom Γ 2 s` fails for every `s < n`. Three distinct points lie on at most one
  member, so the family has `HasDegreesOfFreedom Γ 3 2`: a bound `s` independent of `n` needs
  `k = 3`.

### 3.2 The incidence theorem for lines and circles

Prove `incidences_le_of_hasDegreesOfFreedom`: for all `k ≥ 2` and `s ≥ 1` there is `C` such that
for every finite set `P` of `m` points of the plane `E` and every finite set `Γ` of `n` subsets
of `E`, each a line or a circle, with `HasDegreesOfFreedom Γ k s`,

`incidences P Γ ≤ C (m^(k/(2k−1)) n^((2k−2)/(2k−1)) + m + n)`

(Pach–Sharir; Kaplan–Matoušek–Sharir, Theorem 4.1 and its proof in §4, for families of algebraic
curves of bounded degree. Restricting to lines and circles replaces Bézout's theorem, Theorem 2.4
there, and the bound on the number of connected components of a curve, such as Harnack's theorem
(their Theorem 2.3), that their count of the cells a curve meets tacitly needs, by §2.4).

Route. If `m > n²`, `incidences_le_card_add_mul_sq` gives at most `(1 + s) m`. If `n ≥ m^k`,
`incidences_le_mul_card_add_mul_pow` gives at most `(k − 1 + s) n`. Otherwise
`r = m^(2k/(2k−1)) n^(−2/(2k−1))` satisfies `1 < r ≤ m`. Let `J` be the largest integer with
`2^J ≤ r`, and apply `exists_partitioning_polynomials_finset` to `P` in dimension `2`: the
product `g` of the family has degree `D ≤ 8 · 2^(J/2) ≤ 8 √r` and each sign class contains fewer
than `2m/r` points of `P`. Write `T = m^(k/(2k−1)) n^((2k−2)/(2k−1))`, so that `n √r = T` and
`m^k / r^(k−1) = T`.

- Points off `zeroSet g`. A member of `Γ` meets at most `2D + 1` classes (§2.4) and a member
  inside `zeroSet g` meets none, so the numbers `n_σ` of members meeting the classes sum to at
  most `(2D + 1) n ≤ 17 T`. In the class `σ`, with `m_σ < 2m/r` points,
  `incidences_le_mul_card_add_mul_pow` gives at most `(k − 1) n_σ + s m_σ^k`; summing, at most
  `17 (k − 1) T + s (2m/r)^(k−1) m = (17 (k − 1) + 2^(k−1) s) T`.
- Points on `zeroSet g` and members not contained in it: at most `2D` per member (§2.4), in all
  at most `2 D n ≤ 16 T`.
- Points on `zeroSet g` and members contained in it: there are at most `D + D/2` such members
  (§2.4), so `incidences_le_card_add_mul_sq` gives at most `m + s (3D/2)² ≤ (1 + 144 s) m`,
  using `r ≤ m`.

*Needs:* §2.2, §2.4, §3.1; Mathlib `Real.rpow_natCast`, `Real.rpow_add`.

**Checks.**
- For `k = 2` the main term is `m^(2/3) n^(2/3)`; for `k = 3` it is `m^(3/5) n^(4/5)`.
- For lines, `k = 2` and `s = 1`, the exponent is attained: the `m = 2t³` points
  `{1, …, t} × {1, …, 2t²}` and the `n = t³` lines `y = a x + b` with `1 ≤ a ≤ t`,
  `1 ≤ b ≤ t²` have `t⁴` incidences, while `m^(2/3) n^(2/3) = 2^(2/3) t⁴`.
- The terms `m` and `n` are needed: `m` points on one line give `m` incidences with `n = 1`,
  and `n` lines through one point give `n` incidences with `m = 1`.
- `m = 1`: one point on `n` lines gives `n` incidences, within `C (n^(2/3) + 1 + n)`.

### 3.3 Rich points, unit distances and circles

Prove:

- `card_le_of_forall_rich`: for all `k ≥ 2` and `s ≥ 1` there is `C` such that for every `Γ` as
  in §3.2 with `n` members, every integer `r ≥ 2` and every finite set `P ⊆ E` each of whose
  points lies on at least `r` members of `Γ`,
  `#P ≤ C (n² / r^((2k−1)/(k−1)) + n / r)` (for lines, `k = 2`, this is the Szemerédi–Trotter
  theorem in the form of Guth–Katz, Theorem 1.4).
- `card_unitDistancePairs_le`: there is `C` such that every finite set `P` of `m` points of `E`
  has at most `C m^(4/3)` ordered pairs `(p, q) ∈ P × P` with `dist p q = 1` (Spencer, Szemerédi
  and Trotter, a bound recalled in Kaplan–Matoušek–Sharir, §7; the derivation from the incidence
  theorem through unit circles is proved here). The set of these pairs is `unitDistancePairs P`.
- `incidences_circles_le`: there is `C` such that `m` points and `n` distinct circles of `E`
  have at most `C (m^(3/5) n^(4/5) + m + n)` incidences (Kaplan–Matoušek–Sharir, Theorem 1.2
  with `k = 3`, and their Theorem 4.1 for curves of degree `2` with `k = 3` and at most one curve
  through three points).

Routes. For rich points let `m = #P`, so `r m ≤ incidences P Γ ≤ C₀ (T + m + n)` with `C₀` the
constant of §3.2. If `r ≤ 3C₀`: every point of `P` lies on two members, so
`m ≤ s n² ≤ s (3C₀)^((2k−1)/(k−1)) n² / r^((2k−1)/(k−1))`. If `r > 3C₀`: then `C₀ m < r m / 3`,
so `r m / 3 ≤ C₀ T` or `r m / 3 ≤ C₀ n`; the first gives
`m^((k−1)/(2k−1)) ≤ (3C₀/r) n^((2k−2)/(2k−1))`, that is
`m ≤ (3C₀/r)^((2k−1)/(k−1)) n²`, and the second `m ≤ 3C₀ n / r`. For unit distances take `Γ` the
`m` unit circles centred at the points of `P`: distinct centres give distinct circles, so
`HasDegreesOfFreedom Γ 2 2` by §3.1, and `incidences P Γ` is the number of ordered pairs at
distance `1`. For circles use `HasDegreesOfFreedom Γ 3 2`, also from §3.1.

*Needs:* §3.1, §3.2; Mathlib `Metric.sphere`, `dist`.

**Checks.**
- For lines (`k = 2`) the bound for rich points is `C (n²/r³ + n/r)`. For `r = 2` it is of the
  order of the trivial bound `n²/2` on the number of intersection points.
- The term `n/r` is needed: `n/r` points on a line, each on `r − 1` further lines of its own,
  form a set of `n/r` points on `r` members of a family of fewer than `2n` lines.
- The four vertices of a unit square have `8` ordered pairs at distance `1`; the three vertices
  of an equilateral triangle of side `1` have `6`.
- For `m` points on a line the number of ordered unit pairs is at most `2(m − 1)`, attained by
  `{0, 1, …, m − 1}`.

### Examples

The `m = t²` points of the grid `{1, …, t}²` have `4 t (t − 1)` ordered pairs at distance `1`,
the horizontal and vertical neighbours, of the order of `m`. The `n = 2t` lines `x = a` and
`y = b` with `1 ≤ a, b ≤ t` have `2 t²` incidences with the grid, each point lying on two of
them, within `C (t^(4/3) (2t)^(2/3) + t² + 2t)`.

### Dependencies

§3.2 uses Layer 2. §3.1 uses Mathlib only. §3.3 uses §§3.1–3.2.

## Scope and ownership

This roadmap owns: the sign sets of a real polynomial; bisection of measures and finite sets
by polynomials and the polynomial ham sandwich theorem in both forms; sign classes of a family
of polynomials and the partitioning theorem in `ℝⁿ` for finite measures and finite sets, in the
forms of §2.2 and §2.3; the counts of §2.4 for circles against a zero set and for the sign
classes that a line or a circle meets; incidences
of points with families of sets, degrees of freedom, the two elementary bounds; the incidence
theorem for families of lines and circles with `k` degrees of freedom, the bound for rich
points, the bound `C m^(4/3)` for unit distances and the bound for points and circles.

Already in the libraries and therefore not targets:

- The dimension of the space of polynomials of total degree at most `D`,
  `TauCeti.finrank_restrictTotalDegree`.
- The Lebesgue-null zero set of a nonzero polynomial,
  `MvPolynomial.volume_setOfPred_eval_eq_zero`.
- The vanishing of a polynomial on a line that it meets in more points than its degree,
  `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`, which implements
  PolynomialMethodInCombinatorics, 3.3.

Left to other roadmaps:

- TopologicalCombinatorics owns the Borsuk–Ulam theorem and the ham sandwich theorem for
  hyperplanes, its 5.1, which §1.3 consumes. The polynomial ham sandwich theorem is owned here.
- PolynomialMethodInCombinatorics owns the polynomial method over arbitrary fields: polynomials
  of low degree vanishing on a finite set, Dvir's theorem and joints. Nothing here works over a
  field other than `ℝ`.
- DistinctDistances owns incidences of points and lines in `ℝ³`, the Elekes–Sharir framework and
  the theorem of Guth and Katz on distinct distances; it consumes §§2.2, 2.4, 3.1, 3.2 and 3.3.
- LinesOnSurfacesInThreeSpace owns lines contained in zero sets of polynomials in three
  variables over an infinite field. The two statements of §2.4 about a line are stated in `ℝⁿ`;
  in `ℝ³` the first agrees, over `ℝ`, with the bound of its 1.1 on the points of a line not
  contained in a zero set. The other statements of §2.4 are about the plane; the count of the
  lines of the plane in a zero set is the case of its 1.2 over `ℝ` for a polynomial not involving
  `x₃` and the plane `x₃ = 0`, and §2.4 proves that case in the plane.
- IncidenceGeometryAndTheCrossingLemma owns the crossing lemma and proves through it, with
  explicit constants, the Szemerédi–Trotter theorem for points and lines of `ℝ × ℝ` (its 2.1).
  That theorem is the case of §3.2 in which every member is a line, `k = 2` and `s = 1`; §3.2
  keeps it, with an unspecified constant, as a case of the theorem for lines and circles proved
  by partitioning. The count of incidences of that roadmap (its 2.0) is the count of §3.1 for
  points of `ℝ × ℝ`; §3.1 defines it for finite families of subsets of any type.

Not treated here: incidences with algebraic curves other than lines and circles, which need
bounds for the number of connected components of real curves; partitioning of a finite subset
of a real variety by a polynomial that does not vanish on the variety; bounds of Milnor–Thom
type for the number of connected components of the complement of a zero set; the sum–product
problem; incidences over fields other than `ℝ`; lower bounds for unit distances.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/MvPolynomial/Eval.lean`, `Mathlib/Algebra/MvPolynomial/Degrees.lean`:
  `MvPolynomial.eval`, `MvPolynomial.totalDegree`.
  `Mathlib/Algebra/MvPolynomial/Funext.lean`: `MvPolynomial.funext` (over an infinite domain a
  polynomial is determined by its values).
  `Mathlib/Algebra/MvPolynomial/NoZeroDivisors.lean`: `MvPolynomial.totalDegree_mul_of_isDomain`
  (over a domain the total degree of a product of nonzero polynomials is the sum).
  `MvPolynomial.restrictTotalDegree`.
- `Mathlib/Algebra/Polynomial/Roots.lean`: `Polynomial.card_roots'` (a polynomial has at most
  as many roots as its degree).
- `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`: `MeasureTheory.lintegral_liminf_le`
  (Fatou's lemma). `MeasureTheory.Measure.map`, `MeasureTheory.Measure.restrict`,
  `MeasureTheory.Measure.dirac`, `MeasureTheory.IsFiniteMeasure`.
- `Mathlib/Topology/Order/IntermediateValue.lean`: `IsPreconnected.intermediate_value`.
  `Mathlib/Topology/MetricSpace/ProperSpace.lean`: `isCompact_sphere`.
- `Mathlib/LinearAlgebra/AffineSpace/AffineSubspace/Defs.lean`: `affineSpan_pair_le_of_mem_of_mem`
  and `AffineSubspace.eq_of_direction_eq_of_nonempty_of_le` (two distinct points lie on at most
  one line). `Mathlib/Geometry/Euclidean/Sphere/Basic.lean`:
  `EuclideanGeometry.eq_of_mem_sphere_of_mem_sphere_of_finrank_eq_two` (two distinct spheres of a
  plane meet in at most two points).
- `AffineSubspace`, `Metric.sphere`, `EuclideanSpace`, `Real.rpow`, `Real.logb`,
  `Real.add_one_le_exp`, `Nat.choose`, `Finset.powersetCard`, `Finset.sum_comm'`,
  `UniqueFactorizationMonoid` for `MvPolynomial` over a field.

### From Tau Ceti

- `TauCeti/RingTheory/MvPolynomial/Finrank.lean`: `TauCeti.finrank_restrictTotalDegree` (the
  space of polynomials of total degree at most `m` in `n` variables has dimension
  `(m + n choose n)`).
- `TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`:
  `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` (a polynomial over a domain that
  vanishes at more points of a line than its total degree restricts to zero on the line) and
  `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`.
- `TauCeti/MeasureTheory/Measure/MvPolynomialZeroLocus.lean`:
  `MvPolynomial.volume_setOfPred_eval_eq_zero` (over a measurable domain whose `volume` is
  σ-finite and has no atoms, in particular over `ℝ` with Lebesgue measure, the zero set of a
  nonzero polynomial in finitely many variables is null).

### From TopologicalCombinatorics

- 5.1, `ham_sandwich`: in a real inner product space of dimension `d ≥ 1`, `d` finite measures
  that give measure zero to every hyperplane are bisected by one hyperplane, with equal masses of
  the two open half-spaces.

## References

- Larry Guth and Nets Hawk Katz, *On the Erdős distinct distances problem in the plane*,
  arXiv:1011.4105, published in Ann. of Math. 181 (2015), 155–190; numbering of the arXiv
  version v3: Theorem 1.4 (the Szemerédi–Trotter theorem for points on many lines), Theorem 4.1
  (the cell decomposition), Theorem 4.3 (the theorem of Stone and Tukey for open sets of finite
  volume), Corollary 4.4 (finite sets).
- Haim Kaplan, Jiří Matoušek and Micha Sharir, *Simple proofs of classical theorems in discrete
  geometry via the Guth–Katz polynomial partitioning technique*, arXiv:1102.5391, published in
  Discrete Comput. Geom. 48 (2012), 499–517; numbering of the arXiv version v1: Theorem 1.2 (the
  theorem of Pach and Sharir), Lemmas 2.1 and 2.2, Theorems 2.3 to 2.6, §4 with Theorem 4.1 and
  Lemma 4.2, and §7 (the unit distance bound).
- Larry Guth, *The polynomial method*, lecture notes for the course 18.S997 at MIT, Fall 2012,
  on the author's page at MIT: the lecture "Polynomial cell decompositions", Theorems 1.1, 2.1,
  2.2 and 5.1.
- A. H. Stone and J. W. Tukey (1942) are named for the polynomial ham sandwich theorem and
  J. Pach and M. Sharir (1998) for the incidence bound with `k` degrees of freedom, as the papers
  of Guth–Katz and Kaplan–Matoušek–Sharir attribute them; J. Spencer, E. Szemerédi and
  W. T. Trotter (1984) are named for the unit distance bound `C m^(4/3)`. No locator into these
  three papers is given.
