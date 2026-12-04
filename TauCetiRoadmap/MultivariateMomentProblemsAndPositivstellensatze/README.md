# Roadmap: Multivariate moment problems and Positivstellensätze

**Summary.** This roadmap builds the moment problem in several variables and the Archimedean
Positivstellensätze that solve it on compact semi-algebraic sets, together with the truncated
problem and the flat extension theorem. Throughout, `g = (g₁, …, g_k)` are real polynomials in
`d` variables, `K(g) = {x | gⱼ(x) ≥ 0 for all j}`, `Q(g)` is the quadratic module of the
polynomials `σ₀ + σ₁ g₁ + ⋯ + σ_k g_k` with sums of squares `σⱼ`, and `P(g)` is the preprime of
nonnegative combinations of products `g₁^{n₁} ⋯ g_k^{n_k}`.

- Quadratic modules and preprimes of a commutative real algebra: the bounded elements form a
  subalgebra; a quadratic module of `ℝ[x₁, …, x_d]` is Archimedean exactly when it contains
  `N − ∑ xᵢ²` for some `N`; positivity on `Q(g)` is positive semidefiniteness of the moment matrix
  and the localizing matrices of the `gⱼ`.
- Haviland's theorem: for a closed set `K ⊆ ℝ^d`, a linear functional `L` on polynomials is
  integration against a measure carried by `K` exactly when `L(p) ≥ 0` for every `p ≥ 0` on
  `K`; it rests on the representation theorem for positive functionals on adapted spaces of
  continuous functions. Supports of representing measures are read off from the growth of
  moments, from positivity on `Q(g)` for compactly supported measures, and from positivity on an
  ideal.
- The representation theorem of Stone, Kadison, Krivine and Jacobi: for an Archimedean quadratic
  module or preprime `Q` of a commutative real algebra, every element positive under all
  characters nonnegative on `Q` lies in `Q`; an element outside an Archimedean cone containing
  `1` is nonpositive under a pure state, and pure states of `Q` are characters.
- Putinar's Positivstellensatz: if `Q(g)` is Archimedean, every polynomial positive on `K(g)`
  lies in `Q(g)`, and `L` is a `K(g)`-moment functional exactly when `L ≥ 0` on `Q(g)`.
  Handelman's theorem: if some of the `gⱼ` have degree at most one and cut out a nonempty
  compact polyhedron, the others being arbitrary, every polynomial positive on `K(g)` lies in
  `P(g)`, and `L` is a `K(g)`-moment functional exactly when `L(g₁^{n₁} ⋯ g_k^{n_k}) ≥ 0` for
  all exponents. With Archimedean `Q(g)`, a measure `ν`
  on `K(g)` has a bounded density with respect to `μ` exactly when `L_ν ≤ c L_μ` on `Q(g)`.
- Petersen's theorem: for `d ≥ 1`, a measure on `ℝ^d` whose marginals are moment-determinate
  is moment-determinate. In two or more variables a functional positive on every nonzero square
  need not be a moment functional.
- The truncated problem: the Richter–Tchakaloff theorem (at most `dim V` atoms), the truncated
  `K`-moment problem on compact `K` with at most `C(2n + d, d)` atoms, Stochel's theorem passing
  from all truncations to the full problem, ranks of Hankel matrices of atomic functionals with
  nonzero weights, positive functionals of finite rank, the flat extension theorem with its
  positive case due to Curto and Fialkow, and the truncated `K(g)`-moment problem with flat
  data, all in every dimension.

The roadmap is a synthesis of Schmüdgen (*The Moment Problem*, 2017), Chapters 1, 12, 13, 14 and
17, and Lasserre (*Moments, Positive Polynomials and Their Applications*, 2010), Chapters 2 and 3.
The layers are ordered by proof dependency: Layer 1 is algebra of cones, Layer 2 is measure
theory without Positivstellensätze, Layer 3 joins them, and Layers 4 and 5 use only Layers 1
and 2, linear algebra and the suppliers.

The nearest roadmaps and library areas are these.
[NonnegativePolynomialsAndSumsOfSquares](../NonnegativePolynomialsAndSumsOfSquares/README.md)
owns the Gram matrix criterion for sums of squares (its §1.1), Newton polytopes, the Motzkin,
Choi–Lam and Robinson forms (§§3.1–3.3), the negative half of Hilbert's 1888 theorem (§3.4) and
Pólya's theorem on positive forms on the simplex with its consequence for even positive definite
forms (§§4.1–4.2); it excludes the Positivstellensätze, which are owned here, and §4.2 consumes
its §§1.1 and 3.1. The roadmap on Jacobi operators and indeterminate moment problems owns
determinacy in one variable; §4.1 consumes its Riesz density criterion and its Carleman criterion.
[HankelFormsAndRealMomentProblems](../HankelFormsAndRealMomentProblems/README.md) owns the
moment problems of Hamburger, Stieltjes and Hausdorff on `ℝ` and the truncated Hamburger problem,
and leaves Haviland's theorem, the multivariate problem and flat extensions to other roadmaps;
for `d = 1` its §2.1 and §§4.1–4.2 say for moment sequences what the positive cases of §§5.5–5.6
say for functionals, and Layer 5 states its theorems in every dimension by one route.
[ConvexAnalysisAndDuality](../ConvexAnalysisAndDuality/README.md) owns Farkas' lemma (its §1.4),
consumed by §3.4, and Choquet's barycentre theorem (its §6.1), a different theorem from the
representation theorem on adapted spaces of §2.1. Tau Ceti owns the
determinacy of compactly supported measures on `ℝ^d` by their mixed moments.
[RealAlgebraicGeometry](../../Completed/RealAlgebraicGeometry/README.md) covers real closed
fields, sign determination and cylindrical algebraic decomposition, and states no
Positivstellensatz.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the prose corollaries of this README, each one step from a stated theorem, are
targets of the same standing, stated with their locators or proof routes.

Suggested home: `TauCeti/Analysis/MomentProblem/` for Layers 2, 4 and 5 and
`TauCeti/Algebra/Order/Ring/Ordering/` for Layer 1 and §§3.1–3.2.

## How to read the build

Layer 1 sets up quadratic modules, preprimes, the Archimedean property, states and localizing
matrices, over an arbitrary commutative real algebra where the argument allows it. Layer 2 proves
Haviland's theorem from the representation theorem on adapted spaces and the support criteria; it
uses no Positivstellensatz. Layer 3 proves that pure states of an Archimedean quadratic module or
preprime are characters, deduces the representation theorem, and with Haviland's theorem obtains
Putinar's and Handelman's theorems and the bounded density criterion. Layer 4 is determinacy in
several variables and the counterexample to the naive extension of Hamburger's theorem. Layer 5 is
the truncated problem. Each subsection has bold headlines with a Lean name, a locator with its
printed page or a proof route, and a *Needs:* line; each layer ends with **Checks.** and
*Dependencies*.

## Conventions

- **Algebras.** `A` is a commutative ring with an `ℝ`-algebra structure. A quadratic module
  (`IsQuadraticModule`) contains `1` and is closed under addition and under `q ↦ a * a * q`; a
  preprime (`IsPreprime`, Schmüdgen's "semiring") contains the nonnegative scalars and is closed
  under addition and multiplication. Quadratic modules are cones because `c = (√c)²` for `c ≥ 0`.
  `IsArchimedeanCone Q` says that for every `a` some real `c` has `c − a ∈ Q`. Sums of squares
  are Mathlib's `IsSumSq`.
- **Polynomials and points.** Polynomials are `MvPolynomial ι ℝ` with `ι` a finite type,
  `d = Fintype.card ι`, points are `x : ι → ℝ`, and `eval x p` is evaluation. Generators are
  `g : Fin k → MvPolynomial ι ℝ`, with `quadraticModuleOf g`, `preprimeOf g` and
  `basicClosedSet g` for `Q(g)`, `P(g)` and `K(g)`.
- **Moment functionals.** A functional is a linear map `L : MvPolynomial ι ℝ →ₗ[ℝ] ℝ`.
  `IsMomentFunctional K L` says that a measure `μ` with `μ Kᶜ = 0` makes every polynomial
  integrable with `∫ p dμ = L p` (Schmüdgen, Definition 1.2, p. 14). Requiring integrability
  of every polynomial avoids the junk value `0` of the Bochner integral; taking `p = 1` shows
  that `μ` is finite.
- **Truncations.** A truncated functional of degree `2n` is a total functional `L` of which only
  the values on polynomials of total degree at most `2n` enter the statement. The Hankel form in
  degree `n` (`hankelForm`) is `(p, q) ↦ L (p * q)` on `restrictTotalDegree ι ℝ n`, and
  `hankelRank L n` is its rank, the rank of the moment matrix `(L(x^(α+β)))_{|α|, |β| ≤ n}`
  (Schmüdgen, Proposition 17.17, p. 426).
- **Dimension.** Every theorem is stated for every `d ≥ 0`, with two exceptions: Petersen's
  theorem assumes `ι` nonempty (on the one-point space `ℝ^0` an infinite measure has no finite
  moments), and §4.2 assumes `d ≥ 2` (its conclusion fails for `d ≤ 1`). For `d = 0`,
  `MvPolynomial ι ℝ` is `ℝ`, every functional is `L(1)` times evaluation at the one point, every
  Hankel rank is `0` or `1`, and every functional is flat.
- **Errata.** Schmüdgen's Proposition 12.54 (ii), p. 311, reads `[−1, 1]^d`-moment functional
  where `[0, 1]^d` is meant; (i) and (ii) are said to be equivalent "by definition", and (i) is
  the Hausdorff problem on `[0, 1]^d` (checked on the printed page).
  Schmüdgen's §17.7, p. 438, is headed "Proof of Theorem 17.36"; it proves Theorem 17.35, as
  announced on p. 436 and concluded on p. 441.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.MultivariateMomentProblemsAndPositivstellensatze`.

## Layer 1: Quadratic modules, preprimes and the Archimedean property

### 1.1 Bounded elements

**Definitions** (`IsQuadraticModule`, `IsPreprime`, `IsArchimedeanCone`, `boundedElements`):
as in *Conventions*; `boundedElements Q` is the set of `a` with `c − a ∈ Q` and `c + a ∈ Q` for
some real `c` (Schmüdgen, Definitions 12.1 and 12.5, pp. 284 and 286).

- **Bounded elements form a subalgebra** (`exists_subalgebra_eq_boundedElements`): for a
  quadratic module or a preprime `Q`, `boundedElements Q` is the carrier of a unital subalgebra
  (Schmüdgen, Lemma 12.7 (i), p. 287).

*Proof route.* Schmüdgen, Lemmas 12.6 and 12.7, pp. 286–287. For a quadratic module, `a` is
bounded exactly when `λ² − a² ∈ Q` for some `λ > 0`, by
`λ² − a² = ((λ + a)²(λ − a) + (λ − a)²(λ + a))/(2λ)` and `λ ± a = ((λ ± a)² + (λ² − a²))/(2λ)`
(up to rescaling); closure under sums is immediate, squares of bounded elements are bounded, and
`ab = ((a + b)² − (a − b)²)/4` gives products. For a preprime, if `λ₁ ± a` and `λ₂ ± b` lie in
`Q`, the four products give `λ₁λ₂ + ab = ((λ₁ + a)(λ₂ + b) + (λ₁ − a)(λ₂ − b))/2` and
`λ₁λ₂ − ab = ((λ₁ + a)(λ₂ − b) + (λ₁ − a)(λ₂ + b))/2` in `Q` (p. 287).

*Needs:* Mathlib's `Subalgebra`.

### 1.2 Generated modules and the Archimedean criterion

**Definitions** (`quadraticModuleOf`, `preprimeOf`, `basicClosedSet`): `Q(g)`, `P(g)` and
`K(g)` (Schmüdgen, (12.3), (12.4) and Definition 12.42, pp. 284–285 and 307).

- **Archimedean criterion** (`isArchimedeanCone_iff`): a quadratic module `Q` of
  `MvPolynomial ι ℝ` is Archimedean exactly when `N − ∑ xᵢ² ∈ Q` for some `N`, and exactly when
  for each `i` some `Nᵢ − xᵢ² ∈ Q` (Schmüdgen, Corollary 12.8, p. 287).
- **Compactness** (prose): if `Q(g)` is Archimedean then `K(g)` is compact, since
  `N − ∑ xᵢ² ≥ 0` on `K(g)` (Schmüdgen, Corollary 12.9, p. 287, proof p. 288).

*Proof route.* If `Nᵢ − xᵢ² ∈ Q` then `xᵢ` is bounded by the criterion of §1.1, the bounded
elements form a subalgebra containing all variables, hence everything. Conversely, apply the
definition to `∑ xᵢ²` and to `xᵢ²`, and note `N − xᵢ² = (N − ∑ xⱼ²) + ∑_{j ≠ i} xⱼ²`.

*Needs:* §1.1.

### 1.3 States and separation

**Definitions** (`states`, `charactersOn`): states of `Q` are linear functionals with
`φ(1) = 1` and `φ ≥ 0` on `Q`; `charactersOn Q` are the algebra maps `A →ₐ[ℝ] ℝ` nonnegative on
`Q`, Schmüdgen's `K(Q)` (§12.4, p. 299, and (12.10), p. 288). For `A = MvPolynomial ι ℝ` the
characters are the evaluations at points, and `charactersOn (quadraticModuleOf g)` corresponds to
`K(g)` (Schmüdgen, after (12.10), p. 288).

- **Separation** (prose; the weak form of §3.1, proved here because the route of §3.1 starts
  from it): if `Q` is an Archimedean convex cone containing `1` and `a ∉ Q`, some state `φ` of
  `Q` has `φ(a) ≤ 0` (Schmüdgen, Proposition 12.11, p. 288, for quadratic modules).

*Proof route.* The Minkowski gauge `q(b) = inf {λ | λ − b ∈ Q}` is finite by the Archimedean
property and sublinear. If `−1 ∈ Q` then `Q = A`: for any `b` some `c + b ∈ Q`, and `b` is `c + b`
plus `|c|` times `±1`. So `−1 ∉ Q` and `q(±1) = ±1`. Since `a ∉ Q`, `q(−a) ≥ 0`; the functional
`t(−a) ↦ t q(−a)` on the line through `a` is dominated by `q`, and
`exists_extension_of_le_sublinear` extends it to `φ ≤ q` on `A`. Then `φ(1) = 1`, `φ ≥ 0` on `Q`
because `q(−b) ≤ 0` for `b ∈ Q`, and `φ(a) = −q(−a) ≤ 0`.

*Needs:* §1.1; `exists_extension_of_le_sublinear`.

### 1.4 Localizing matrices

**Definition** (`localizingMatrix`): `localizingMatrix L g` is the matrix
`(L(g x^(α+β)))_{α, β}` indexed by exponents `ι →₀ ℕ`; for `g = 1` it is the moment matrix
(Schmüdgen, (12.12), p. 290).

- **Positivity on `Q(g)`** (`nonneg_on_quadraticModuleOf_iff`): `L ≥ 0` on `Q(g)` exactly when
  `L(p²) ≥ 0` and `L(gⱼ p²) ≥ 0` for all `p` and `j`, and exactly when the moment matrix and the
  localizing matrices of all `gⱼ` are positive semidefinite (`Matrix.PosSemidef`, which for an
  infinite index type tests finitely supported vectors) (Schmüdgen, Proposition 12.14, p. 290).

*Proof route.* Linearity of `L` for the first equivalence; for a coefficient vector `v` of `p`,
`L(g p²) = vᵀ (localizingMatrix L g) v` for the second.

*Needs:* §1.2; Mathlib's `Matrix.PosSemidef`.

**Checks.**

- Sanity check for `IsQuadraticModule`: the sums of squares of `ℝ[x]` form a quadratic module.
- Sanity check for `IsQuadraticModule`: `quadraticModuleOf g` is one, since
  `a² (σ₀ + ∑ σⱼ gⱼ) = a²σ₀ + ∑ (a²σⱼ) gⱼ`.
- Negative control for `IsQuadraticModule`: the polynomials with nonnegative coefficients in
  `ℝ[x]` form a preprime that is not a quadratic module: `(x − 1)² · 1 = x² − 2x + 1`.
- Sanity check for `IsPreprime`: the polynomials with nonnegative coefficients form `P(x)`.
- Sanity check for `IsPreprime`: the sums of squares of `ℝ[x]` form a preprime.
- Negative control for `IsPreprime`: `Q(x, y)` in `ℝ[x, y]` is a quadratic module that is not a
  preprime, since `xy ∉ Q(x, y)`: from `xy = σ₀ + σ₁ x + σ₂ y`, setting `y = 0` and comparing
  leading terms of even and odd degree gives `y² | σ₀, σ₁`, likewise `x² | σ₀, σ₂`, and every
  term on the right then has degree at least `3`.
- Agreement of `IsPreprime` with Mathlib: `IsPreprime S` holds exactly when `S` is the carrier of
  a `Subalgebra ℝ≥0 A`, for the `ℝ≥0`-algebra structure that `A` inherits from `ℝ`; the API of
  preprimes is built on that carrier.
- Agreement of `preprimeOf` with Mathlib: `preprimeOf g` is the carrier of
  `Algebra.adjoin ℝ≥0 (Set.range g)`, by `Algebra.adjoin_eq_span`.
- Agreement of the cone hypotheses of §3.1 with Mathlib: a set containing `1` and closed under
  addition and under multiplication by nonnegative reals is the carrier of a `PointedCone ℝ A`
  containing `1`.
- Sanity check for `IsArchimedeanCone`: `Q(1 − x²)` in `ℝ[x]` is Archimedean, by
  `isArchimedeanCone_iff` with `N = 1`.
- Sanity check for `IsArchimedeanCone`: `P(x, 1 − x)` in `ℝ[x]` is Archimedean: `1 − x` and
  `1 + x` lie in it, so `x` is bounded, and the bounded elements form a subalgebra (§1.1).
- Negative control for `IsArchimedeanCone`: the sums of squares of `ℝ[x]` are not Archimedean,
  since `N − x²` is negative for `x² > N` and so is no sum of squares.
- Sanity check for `boundedElements`: in `ℝ[x]` with `Q = Q(1 − x²)`, `x` is bounded, by
  `1 + x = ((1 + x)² + (1 − x²))/2` and `1 − x = ((1 − x)² + (1 − x²))/2`.
- Sanity check of the identity of §1.1: `λ² − a² = ((λ + a)²(λ − a) + (λ − a)²(λ + a))/(2λ)`
  holds identically (symbolic check).
- Negative control for `boundedElements`: in `ℝ[x]` with `Q` the sums of squares, `x` is not
  bounded, since `c − x` is negative at `x = c + 1` and so is no sum of squares.
- Sanity check for `quadraticModuleOf` and `preprimeOf`: the identity
  `1 − x² = ((1 − x)²(1 + x) + (1 + x)²(1 − x))/2` puts `1 − x²` in `P(1 − x, 1 + x)` and in
  `Q(1 − x, 1 + x)`.
- Negative control for `quadraticModuleOf`: `Q(−x²)` is Archimedean (`1 − x² = 1 + (−x²)`), its
  set is `{0}`, and `x ≥ 0` on it, but `x ∉ Q(−x²)`: in `σ₀ − σ₁ x²` the lowest-degree term of a
  nonzero `σ₀` is an even power with positive coefficient. So "nonnegative on `K(g)`" cannot
  replace "positive" in §3.3.
- Sanity check for `basicClosedSet`: `K(1 − x², x) = [0, 1]`.
- Sanity check for `basicClosedSet`: with no generators, `K` is all of `ℝ^d`.
- Negative control for `basicClosedSet`: `K(x, −x) = {0}`; a convention with strict
  inequalities would give the empty set.
- Sanity check for `states`: integration against a probability measure on `[−1, 1]` is a state
  of `Q(1 − x²)`.
- Sanity check for `states`: `(δ₋₁ + δ₁)/2` is a state of the sums of squares in `ℝ[x]` with
  `φ(x²) = 1` and `φ(x)² = 0`, so it is not a character.
- Negative control for `states`: `δ₂` is a character but not a state of `Q(1 − x²)`, since its
  value at `1 − x²` is `−3`.
- Sanity check for `charactersOn`: `charactersOn (quadraticModuleOf g)` consists of the
  evaluations at the points of `K(g)`; for `g = (1 − x²)` they are the points of `[−1, 1]`.
- Sanity check for `charactersOn`: for `Q = A` it is empty, since `χ(−1) = −1`.
- Negative control for `charactersOn`: the evaluation `δ₂` is a character of `ℝ[x]` but not in
  `charactersOn (quadraticModuleOf (1 − x²))`, since its value at `1 − x²` is `−3`.
- Negative control for states versus characters: `(δ₋₁ + δ₁)/2` is a state of the sums of
  squares that is not multiplicative, the midpoint of the characters `δ₋₁` and `δ₁`.
- Sanity check for `localizingMatrix`: for `L = δ_{1/2}` on `ℝ[x]` and `g = 1 − x²`, the
  localizing matrix is `g(1/2) s sᵀ` with `g(1/2) = 3/4 > 0`, positive semidefinite.
- Sanity check for `localizingMatrix`: for Lebesgue measure on `[0, 1]` and `g = 1`, the block
  of degrees at most `2` is the Hilbert matrix `(1/(i + j + 1))`, with least eigenvalue
  `0.00268734` (positive definite).
- Negative control for `localizingMatrix`: for `L = δ₂`, `g(2) = −3`, so the `(0, 0)` entry is
  `−3`; the moment matrix is positive semidefinite but `δ₂` is not carried by `K(g) = [−1, 1]`.

### Dependencies

Mathlib's `Subalgebra`, `IsSumSq`, `Matrix.PosSemidef` and the Hahn–Banach extension
`exists_extension_of_le_sublinear`. No other layer.

## Layer 2: Haviland's theorem and supports of representing measures

### 2.1 Adapted spaces

**Definition** (`IsAdapted`): a subspace `E` of `C(X, ℝ)` is adapted when `E = E₊ − E₊`, every
point has an element of `E₊` positive there, and every `f ∈ E₊` is dominated by some `g ∈ E₊`:
for every `ε > 0`, `|f| ≤ ε |g|` off a compact set (Schmüdgen, Definition 1.5, p. 15).

- **Representation on adapted spaces** (`nonneg_iff_exists_measure_of_isAdapted`): for `X` locally
  compact Hausdorff and `E` adapted, `L : E →ₗ[ℝ] ℝ` is nonnegative on `E₊` exactly when a regular
  Borel measure `μ` makes every `f ∈ E` integrable with `∫ f dμ = L f` (Schmüdgen, Theorem 1.8, p.
  16).

*Proof route.* Schmüdgen, pp. 16–17, with Lemma 1.6 and Proposition 1.7, p. 15. By Lemma 1.6
every compactly supported continuous function is dominated by an element of `E₊`, so the
cone condition of `riesz_extension` holds and `L` extends to a positive functional on
`E + C_c(X)`. Its restriction to `C_c(X)` is a positive functional, represented by the
Riesz–Markov–Kakutani measure (`RealRMK.integral_rieszMeasure`). For `f ∈ E₊` the integral
against `μ` of compactly supported minorants approximates `L f` from below, and domination (iii)
bounds the tail by `ε L g`, so `f` is integrable with `∫ f dμ = L f`.

*Needs:* `riesz_extension`, `RealRMK.integral_rieszMeasure`.

### 2.2 Haviland's theorem

- **Haviland's theorem** (`haviland`): for closed `K ⊆ ℝ^d`, `L` is nonnegative on every
  polynomial nonnegative on `K` exactly when `IsMomentFunctional K L` (Schmüdgen, Theorem 1.12,
  p. 17; Lasserre, Theorem 3.1, p. 53).

*Proof route.* Schmüdgen, p. 18. A polynomial vanishing on `K` has `±p ≥ 0` on `K`, so `L`
factors through restriction to `K`. The restrictions form an adapted subspace of `C(K, ℝ)`:
`p = (p + c(1 + ‖x‖²)^m) − c(1 + ‖x‖²)^m`, the constant `1` is positive everywhere, and
`f ≥ 0` is dominated by `(1 + ‖x‖²)(1 + f)`. Apply §2.1 on the locally compact space `K` and
push the measure forward to `ℝ^d`. The converse is the integral of a nonnegative function.

*Needs:* §2.1.

### 2.3 Supports from moment growth

- **Moment growth** (`measure_compl_eq_zero_iff_integral_pow_le`): for `μ` with every
  polynomial integrable, polynomials `gⱼ` and `cⱼ ≥ 0`, `μ` is carried by
  `{x | |gⱼ(x)| ≤ cⱼ for all j}` exactly when `∫ gⱼ^{2n} dμ ≤ Mⱼ cⱼ^{2n}` for all `n` and some
  `Mⱼ` (Schmüdgen, Proposition 12.15, p. 291).
- **Determinacy of compactly supported measures** (prose): a finite measure carried by a compact
  set is determined among all measures with finite moments by its moments: the other measure
  satisfies the growth bounds of the first with `gⱼ = xⱼ`, so is carried by the same box, and
  `TauCeti.Measure.ext_of_forall_integral_monomial_eq_of_support` applies (Schmüdgen,
  Proposition 12.17, p. 291).

*Proof route.* Schmüdgen, p. 291. The forward direction takes `Mⱼ = μ(ℝ^d)`. Conversely, if
`|gⱼ(t₀)| > cⱼ`, a ball `U` around `t₀` has `|gⱼ| ≥ γ > cⱼ` on `U`, so
`μ(U) γ^{2n} ≤ Mⱼ cⱼ^{2n}` for all `n` forces `μ(U) = 0`; the complement of the closed set is
covered by countably many such balls.

*Needs:* Mathlib's Lebesgue integral; Tau Ceti's compact determinacy for the prose corollary.

### 2.4 Supports in `K(g)` and in zero sets

- **Support in `K(g)`** (`measure_compl_basicClosedSet_eq_zero`): a finite measure carried by a
  compact set whose moment functional is nonnegative on `Q(g)` is carried by `K(g)` (Schmüdgen,
  Proposition 12.18, p. 292).
- **Support in a zero set** (`integral_eq_zero_and_measure_compl_zeroLocus`): if every
  polynomial is integrable and `∫ p dμ ≥ 0` on an ideal `I`, then `∫ p dμ = 0` on `I` and `μ`
  is carried by the zero set of `I` (Schmüdgen, Proposition 12.19, p. 292).

*Proof route.* Schmüdgen, p. 292. For `t₀ ∉ K(g)` with `gⱼ ≤ −δ` on the ball `2U` of radius `2ρ`
around `t₀`, approximate the tent `h(t) = max(2ρ − ‖t − t₀‖, 0)`, which vanishes outside `2U`,
uniformly on a box carrying `μ` by polynomials `pₙ` (Stone–Weierstrass,
`ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`); then
`0 ≤ ∫ gⱼ pₙ² dμ → ∫ gⱼ h² dμ ≤ −δρ² μ(U)`. For an ideal, `±p ∈ I` gives `∫ p dμ = 0`, and
`p² ∈ I` gives `p = 0` almost everywhere; `I` is finitely generated (Hilbert's basis theorem), so
its zero set is the zero set of finitely many generators.

*Needs:* Mathlib's Stone–Weierstrass theorem and Hilbert basis theorem.

**Checks.**

- Sanity check for `IsAdapted`: on `X = ℝ`, the polynomials form an adapted space; `f = x²` is
  dominated by `g = (1 + x²)(1 + x²)`, with `|f|/|g| ≤ 1/(1 + x²) → 0`.
- Sanity check for `IsAdapted`: on compact `X`, `C(X, ℝ)` itself is adapted (domination by `f`
  is trivial off the compact set `X`), and Theorem 1.8 is the Riesz representation theorem
  (Schmüdgen, Proposition 1.9, p. 17).
- Negative control for `IsAdapted`: the bounded continuous functions on `ℝ` are not adapted: the
  constant `1` is dominated by no bounded `g` (`1 ≤ ε |g|` off a compact set fails as `ε → 0`);
  the positive functional "limit at `+∞`" on the subspace of functions with a limit there is
  represented by no measure.
- Sanity check for `IsMomentFunctional`: for `K = ∅` it holds only for `L = 0`, with `μ = 0`;
  Haviland's theorem agrees since every polynomial is nonnegative on `∅`, so `L(±p) ≥ 0`.
- Sanity check for `IsMomentFunctional`: Lebesgue measure on `[0, 1]` gives the
  `[0, 1]`-moment functional with `L(xⁿ) = 1/(n + 1)`.
- Negative control for `IsMomentFunctional`: `δ₂` is not a `[−1, 1]`-moment functional:
  `1 − x² ≥ 0` on `[−1, 1]` and its value is `−3`, against Haviland's theorem.
- Sanity check for §2.3: the uniform probability on `[−1, 1]` has `∫ x^{2n} = 1/(2n + 1) ≤ 1`
  (at `n = 1, 5, 30`: `1/3`, `1/11`, `1/61`), so `M = 1`, `c = 1` works.
- Negative control for §2.3: the standard Gaussian has `∫ x^{2n} = (2n − 1)!!`, and
  `(2n − 1)!!/c^{2n}` is unbounded for every `c`: at `c = 10` it is `6.97 × 10⁻²²` at `n = 60`
  and `6.67 × 10⁻¹⁴` at `n = 100`, and it tends to infinity.

### Dependencies

Layer 1 for `Q(g)` in §2.4; `riesz_extension`, the Riesz–Markov–Kakutani theorem, Stone–
Weierstrass, the Hilbert basis theorem; Tau Ceti's compact determinacy (prose corollary of §2.3).

## Layer 3: The representation theorem and the Archimedean Positivstellensätze

### 3.1 Pure states

- **Pure states separate** (`exists_mem_extremePoints_states_nonpos`): if `Q` is a convex cone
  containing `1` and Archimedean and `a ∉ Q`, some extreme point `φ` of the states of `Q` has
  `φ(a) ≤ 0` (Schmüdgen, Proposition 12.32, p. 299). It adds extremality to the separation of
  §1.3.

*Proof route.* With the gauge `q` of §1.3, every state satisfies `−q(−b) ≤ φ(b) ≤ q(b)`, so the
states form a closed subset of the product `∏_b [−q(−b), q(b)]`, compact by `isCompact_univ_pi`, in
the locally convex space `A → ℝ`. The minimum of the continuous linear map `φ ↦ φ(a)` over the
states is at most `0` by §1.3, the set of minimizers is a compact face, and
`IsCompact.extremePoints_nonempty` gives an extreme point of it, which is extreme in the states
(Schmüdgen, pp. 299–300, argues with the same gauge).

*Needs:* §1.3; `isCompact_univ_pi`, `IsCompact.extremePoints_nonempty`.

### 3.2 The representation theorem

- **Representation theorem** (`mem_of_forall_charactersOn_pos`): for an Archimedean quadratic
  module or preprime `Q`, an element positive under every character nonnegative on `Q` lies in
  `Q` (Schmüdgen, Theorem 12.35, p. 302).

*Proof route.* Schmüdgen, pp. 300–302. Pure states are characters (Proposition 12.33 with
Lemma 12.34, pp. 300–301). For a quadratic module, `4a = (a + 1)² − (a − 1)²` gives `A = Q − Q`,
so it suffices to show `φ(c² b) = φ(c²) φ(b)`. Case `φ(c²) = 0`: with `λ − d² ∈ Q`, the element
`c²(λ − d²)` lies in `Q`, so `0 ≤ φ(c² d²) ≤ λ φ(c²) = 0`, and `A = Q − Q` again gives
`φ(c² b) = 0`. Case `φ(c²) > 0`: choose `λ` with `λ − c² ∈ Q` and `φ(λ − c²) > 0`; then
`φ(c² ·)/φ(c²)` is a state, `φ((λ − c²) ·)` is nonnegative on `Q` by Lemma 12.34 (Taylor
polynomials of `√(1 − t)`), so `φ` is a convex combination of two states and purity gives
`φ(c² b) = φ(c²) φ(b)`. For a preprime, `A = Q − Q` by the Archimedean property and the same two
cases run with `a ∈ Q` in place of `c²`, using `aQ ⊆ Q` instead of Lemma 12.34. Finally, if
`a ∉ Q`, §3.1 gives a pure state with `φ(a) ≤ 0`, which is a character nonnegative on `Q`.

*Needs:* §§1.1, 3.1.

### 3.3 Putinar's Positivstellensatz

- **Putinar's theorem** (`putinar`): if `Q(g)` is Archimedean, every polynomial positive on
  `K(g)` lies in `Q(g)`, and a functional is a `K(g)`-moment functional exactly when it is
  nonnegative on `Q(g)` (Schmüdgen, Theorem 12.36, p. 302; Lasserre, Theorem 2.14, p. 29, and
  Theorem 3.8 (b), p. 63, under Assumption 2.1, p. 29, that some `u ∈ Q(g)` has a compact set
  `{u ≥ 0}`, which the Archimedean property implies with `u = N − ∑ xᵢ²`). It carries a Lean
  name although it combines §3.2 with Haviland's theorem, because it also identifies the
  characters nonnegative on `Q(g)` with `K(g)` and passes from positivity to nonnegativity on
  `K(g)`, and it is the form downstream users cite.
- **The unit ball** (prose): for `g = (1 − ∑ xᵢ²)`, `Q(g)` is Archimedean, so a polynomial
  positive on the closed unit ball is `σ₀ + σ₁(1 − ∑ xᵢ²)`; Schmüdgen's Example 12.31, p. 298, is
  the analogue for the sphere.

*Proof route.* Schmüdgen, p. 302. The characters of `MvPolynomial ι ℝ` are the evaluations at
points (`MvPolynomial.aeval`), and those nonnegative on `Q(g)` are the points of `K(g)`, so the
first part is §3.2. For the second, if `L ≥ 0` on `Q(g)` and `p ≥ 0` on `K(g)`, then
`p + ε ∈ Q(g)` for every `ε > 0`, so `L(p) ≥ −ε L(1)`; Haviland's theorem (§2.2) applies, `K(g)`
being closed. The converse is the integral of a nonnegative function.

*Needs:* §§1.2, 2.2, 3.2.

### 3.4 Handelman's theorem

- **Handelman's theorem** (`handelman`): of the generators `g₁, …, g_k`, let the first `m` have
  degree at most one and cut out a nonempty compact polyhedron, the other `k − m` being arbitrary
  polynomials. Then every polynomial positive on `K(g)` lies in `P(g)`, and `L` is a
  `K(g)`-moment functional exactly when `L(g₁^{n₁} ⋯ g_k^{n_k}) ≥ 0` for all exponents
  (Schmüdgen, Theorems 12.44 and 12.45, p. 308; Lasserre, Theorem 3.10, p. 65,
  states the moment form for a polytope with nonempty interior, which is not needed here). It
  carries a Lean name although it combines §3.2 with Haviland's theorem, because it also proves
  that `P(g)` is Archimedean through Farkas' lemma.
- **Multidimensional Hausdorff problem** (prose): a multisequence `s` on `ℕ^d` is the moment
  sequence of a measure on `[0, 1]^d` exactly when
  `∑_{j ≤ n} (−1)^{|j|} C(n, j) s(m + j) ≥ 0` for all `n, m`; this is the case
  `g = (x₁, 1 − x₁, …, x_d, 1 − x_d)` of the moment form, since the sum is
  `L(x^m (1 − x)^n)` (Schmüdgen, Proposition 12.54, p. 311; see *Errata*). For `d = 1` it is
  owned by HankelFormsAndRealMomentProblems §3.3.

*Proof route.* Schmüdgen, pp. 307–308. Lemma 12.43, p. 307: an affine polynomial `h` nonnegative on
the nonempty polyhedron is a nonnegative combination of `1, g₁, …, g_m`. Write `1, g₁, …, g_m` and
`h` as coefficient vectors in the basis `1, x₁, …, x_d` and apply Farkas' lemma
(ConvexAnalysisAndDuality §1.4); if it gives `y` nonnegative on `1, g₁, …, g_m` with `y(h) < 0`,
then `y(1) > 0` after adding a small multiple of the evaluation at a point of the polyhedron, and
`y/y(1)` is the evaluation at a point of the polyhedron where `h < 0`, a contradiction (Schmüdgen's
argument, p. 307). Applied to `λ ± xᵢ`, it puts every `xᵢ` among the bounded elements of `P(g)`,
which contains `1, g₁, …, g_m` whatever the other generators are, so `P(g)` is Archimedean (§1.1).
The characters nonnegative on `P(g)` are the points of `K(g)`, and §3.2 gives the first part; the
second is §2.2, as in §3.3.

*Needs:* §§1.1, 2.2, 3.2; Farkas' lemma of
[ConvexAnalysisAndDuality](../ConvexAnalysisAndDuality/README.md) §1.4.

### 3.5 Bounded densities

- **Bounded density criterion** (`exists_bounded_density_iff`): if `Q(g)` is Archimedean and
  `μ`, `ν` are finite measures carried by `K(g)`, then `∫ q dν ≤ c ∫ q dμ` on `Q(g)` for some
  `c` exactly when `ν = φ μ` with `φ` measurable and `0 ≤ φ ≤ c'` (Lasserre, Theorem 3.12 (b),
  p. 67, for `N − ‖x‖² ∈ Q(g)`, stated there with `0 ≤ L_ν(f² gⱼ) ≤ κ L_μ(f² gⱼ)` and proved
  only in case (a); there `ν` is a sequence, which the lower bound makes a moment sequence on
  `K(g)`, and here that bound is replaced by the hypothesis that `ν` is a measure carried by
  `K(g)`; Schmüdgen, Corollary 12.29, p. 297, for the preordering of a compact `K(g)`).

*Proof route.* Written here, through Putinar's theorem. If `ν = φ μ` with `φ ≤ c`, the inequality
holds because elements of `Q(g)` are nonnegative on `K(g)`. Conversely, `c L_μ − L_ν ≥ 0` on `Q(g)`,
so by §3.3 it is integration against a measure `ρ` on `K(g)`; `K(g)` is compact (§1.2), and the
measures `ν + ρ` and `c μ` (`c ≥ 0` by `q = 1`, or `ν = 0`) have the same moments, so they are equal
by `TauCeti.Measure.ext_of_forall_integral_monomial_eq_of_support`. Then `ν ≤ c μ`, and the
Radon–Nikodym derivative `Measure.rnDeriv` is at most `c` almost everywhere; modify it on a null
set.

*Needs:* §§1.2, 3.3; Tau Ceti's compact determinacy; Mathlib's `Measure.rnDeriv`.

**Checks.**

- Sanity check for `quadraticModuleOf` (Putinar certificate on `[−1, 1]`): with `g = 1 − x²`,
  the identity `3/2 + x = (x + 1)²/2 + 1/2 + (1 − x²)/2` exhibits `3/2 + x > 0` in `Q(g)`
  (symbolic check).
- Sanity check for `preprimeOf` (Handelman certificate on `[0, 1]`): the identity
  `x² − x + 1/2 = (1 − x)²/2 + x²/2` puts `x² − x + 1/2` in `P(x, 1 − x)`.
- Sanity check for the hypothesis of §3.4: `x² − x + 1/2` is positive on `[0, 1]`, with minimum
  `1/4` at `x = 1/2`.
- Negative control for `preprimeOf` and strictness in §3.4: `(x − 1/2)² ≥ 0` on `[0, 1]`
  vanishes at `1/2`; it is not in `P(x, 1 − x)`, because a nonnegative combination of
  `x^a (1 − x)^b` vanishing at an interior point has all coefficients `0`.
- Hausdorff on `[0, 1]²` (prose corollary of §3.4): for the uniform measure, `n = (2, 1)`,
  `m = (1, 0)`, the difference sum is `1/24 = B(2, 3) B(1, 2)`.
- Hausdorff on `[0, 1]²`: for the uniform measure, the minimum of the difference sums over
  `n ≤ (3, 3)` and `m ≤ (2, 2)` is `1/3600 > 0`.
- Negative control for the box in the Hausdorff corollary: `s(m) = 2^{m₁} 0^{m₂}`, the moments of
  `δ_(2, 0)`, gives the difference `s(0) − s(e₁) = 1 − 2 = −1` at `n = (1, 0)`, `m = 0`.
- Sanity check for §3.5: `ν = 2x dx` on `[0, 1]` against Lebesgue measure has density `2x ≤ 2`.
- Negative control for §3.5: `ν = δ_{1/2}` against Lebesgue measure on `[0, 1]`; with
  `pₙ = (1 − 4(x − 1/2)²)^n`, `∫ pₙ² dx / pₙ(1/2)²` is `0.2703`, `0.1945`, `0.1388` at
  `n = 5, 10, 20` and tends to `0`, so no `c` works and no bounded density exists.

### Dependencies

Layers 1 and 2; Farkas' lemma of
[ConvexAnalysisAndDuality](../ConvexAnalysisAndDuality/README.md) §1.4; Mathlib's compactness of
products, Krein–Milman and Radon–Nikodym derivatives; Tau Ceti's compact determinacy.

## Layer 4: Determinacy and positivity in several variables

### 4.1 Petersen's theorem

**Definitions** (`IsMomentDeterminate`, `IsMvMomentDeterminate`): the first is a verbatim local copy
of the one-variable determinacy predicate of the roadmap on Jacobi operators and indeterminate
moment problems (its *Conventions*); the second is its analogue on `ℝ^ι` with the mixed moments
`∫ ∏ xᵢ^{nᵢ} dμ` (the determinacy of Schmüdgen, Theorem 14.6, p. 362).

- **Petersen's theorem** (`isMvMomentDeterminate_of_marginals`): for nonempty `ι`, if every
  marginal `μ ∘ (x ↦ xᵢ)⁻¹` is moment-determinate, `μ` is moment-determinate (Schmüdgen,
  Theorem 14.6, p. 362).
- **Multivariate Carleman criterion** (prose): if every marginal satisfies Carleman's condition
  `∑ₙ (∫ xᵢ^{2n} dμ)^(−1/(2n)) = ∞`, `μ` is moment-determinate (the uniqueness half of
  Schmüdgen, Definition 14.18 and Theorem 14.19, p. 369, there proved through Theorem 14.20):
  Petersen's theorem with the one-variable Carleman criterion of the roadmap on Jacobi operators
  and indeterminate moment problems, §3.5.

*Proof route.* Schmüdgen, p. 362. Moments of the marginals are moments of `μ`, so a measure `ν`
with the moments of `μ` has the same marginals by their determinacy, and every monomial is
integrable by Hölder's inequality. By the roadmap on Jacobi operators, §3.3, determinacy of a
marginal `μᵢ` makes polynomials dense in `L²((1 + x²) μᵢ)`, hence in `L²(μᵢ)`. For Borel sets
`B₁, …, B_d`, telescoping and Hölder bound
`‖∏ 1_{Bᵢ}(xᵢ) − ∏ pᵢ(xᵢ)‖_{L¹}` for `μ` and for `ν` by the `L²(μᵢ)` distances of `1_{Bᵢ}` to
`pᵢ` times the `L²` norms of the other factors, and `∫ ∏ pᵢ(xᵢ)` is the same for `μ` and `ν`.
So `μ` and `ν` agree on boxes, a π-system generating the Borel sets.

*Needs:* the Riesz density criterion of the roadmap on Jacobi operators (§3.3); Mathlib's Hölder
inequality and uniqueness of measures on π-systems.

### 4.2 Positive functionals that are not moment functionals

- **A positive functional with no representing measure** (`exists_pos_sq_not_isMomentFunctional`):
  for `d ≥ 2` some `L` has `L(p²) > 0` for every nonzero `p` and is not a moment functional
  (Schmüdgen, Proposition 13.5, p. 319, for `d = 2`; route written here for all `d ≥ 2`).

*Proof route.* Written here. Schmüdgen's explicit functional `L₂` for `d = 2` (p. 319) extends to
`d > 2` by `p ↦ L₂(p(x₁, x₂, 0, …, 0))`, which is only positive semidefinite on squares, so a route
valid for every `d ≥ 2` is used. Let `M = x₁⁴x₂² + x₁²x₂⁴ − 3x₁²x₂² + 1`, nonnegative by the
arithmetic–geometric mean inequality for `x₁⁴x₂², x₁²x₂⁴, 1`
(`Real.geom_mean_le_arith_mean3_weighted`) and not a sum of squares
([NonnegativePolynomialsAndSumsOfSquares](../NonnegativePolynomialsAndSumsOfSquares/README.md) §3.1;
setting the other variables to `0` reduces `d > 2` to `d = 2`). The sums of squares of polynomials
of degree at most `3` form a cone `Σ₃` in the polynomials of degree at most `6`; it does not contain
`M`, being made of sums of squares, and it is closed: it is the image of the positive semidefinite
matrices of trace one, a compact set not meeting `0`, under the Gram map of
NonnegativePolynomialsAndSumsOfSquares §1.1, multiplied by `[0, ∞)`. Separate `M` from `Σ₃`
(`geometric_hahn_banach_point_closed`): `ℓ ≥ 0` on `Σ₃` and `ℓ(M) < 0`. Let `G` be the moment
functional of the standard Gaussian measure on `ℝ^d` (`Measure.pi` of
`ProbabilityTheory.gaussianReal 0 1`), positive on nonzero squares because a nonzero polynomial
vanishes only on a Lebesgue-null set and the density is positive, with `G(M) = 4`; then
`L₆ = ℓ + δ G` with `0 < δ < −ℓ(M)/4` has `L₆(M) < 0` and `L₆(q²) > 0` for `q ≠ 0` of degree at most
`3`. Extend degree by degree: given a positive definite moment matrix `Hₙ`, put the moments of
degree `2n + 1` equal to `0` and those of degree `2n + 2` equal to `t G(x^γ)`; the added diagonal
block is `t` times a Gaussian Gram matrix of linearly independent monomials, so for large `t` the
Schur complement minus `ε I` is positive semidefinite, and `Matrix.PosDef.fromBlocks₁₁` with the
positive definite `Hₙ` makes `H_{n+1}` positive definite. The resulting `L` is positive on nonzero
squares, and `L(M) < 0` with `M ≥ 0` excludes a representing measure.

*Needs:* the Gram criterion (§1.1) and the Motzkin polynomial (§3.1) of
[NonnegativePolynomialsAndSumsOfSquares](../NonnegativePolynomialsAndSumsOfSquares/README.md);
`geometric_hahn_banach_point_closed`, `Real.geom_mean_le_arith_mean3_weighted`,
`Matrix.PosDef.fromBlocks₁₁`, `ProbabilityTheory.gaussianReal`, `Measure.pi`.

**Checks.**

- Sanity check for `IsMvMomentDeterminate`: a finite measure carried by `[0, 1]²` is determinate,
  by Tau Ceti's compact determinacy with the prose corollary of §2.3.
- Sanity check for `IsMvMomentDeterminate` (Carleman corollary): for the standard Gaussian
  marginal the partial sums of `∑ ((2n − 1)!!)^(−1/(2n))` are `5.4995`, `21.234`, `71.584` at
  `N = 10, 100, 1000`, growing like `√N`, so the product of Gaussians is determinate.
- Negative control for `IsMvMomentDeterminate`: the hypothesis on `ι` in §4.1 is needed, since on
  `ℝ^0` the measure `∞ · δ` makes the monomial `1` non-integrable, though there are no marginals.
- Sanity check for §4.2: `M(1, 1) = 0`, the minimum of `M`.
- Sanity check for §4.2: `G(M) = 3 + 3 − 3 + 1 = 4`, with the Gaussian moments `1, 1, 3` in
  degrees `0, 2, 4`.
- Negative control for §4.2: in one variable every functional positive on squares is a moment
  functional (Hamburger's theorem, HankelFormsAndRealMomentProblems §2.2), so `d ≥ 2` is needed.

### Dependencies

Layer 2 for the prose corollary on compact supports; the roadmap on Jacobi operators and
indeterminate moment problems (§§3.3, 3.5);
[NonnegativePolynomialsAndSumsOfSquares](../NonnegativePolynomialsAndSumsOfSquares/README.md)
§§1.1, 3.1; Mathlib's Hahn–Banach separation.

## Layer 5: The truncated moment problem

### 5.1 The Richter–Tchakaloff theorem

- **Richter–Tchakaloff** (`exists_finset_integral_eq_sum`): for a finite-dimensional space `V` of
  `μ`-integrable functions and a measurable set `Y` carrying `μ`, integration on `V` is a positive
  combination of at most `dim V` evaluations at points of `Y` (Schmüdgen, Theorem 1.24, p. 23,
  and Corollary 1.25, p. 24).
- **Tchakaloff's cubature theorem** (prose): for a finite compactly supported measure on `ℝ^d`
  and every `n` there is a positive cubature rule of degree `n` with at most `C(n + d, d)` nodes
  in the support (Schmüdgen, Corollary 1.25, p. 24): take `Y` the support, which carries the
  measure (`MeasureTheory.Measure.measure_compl_support`), and `V` the polynomials of degree at
  most `n`, integrable because the measure is finite and carried by a compact set.

*Proof route.* Schmüdgen, pp. 23–24, applied to the restriction of `μ` to `Y`, by induction on
`m = dim V`. Let `C` be the cone of nonnegative combinations of the evaluations `l_x`, `x ∈ Y`, in
the dual `V*`. Integrals of simple functions put `ℓ(f) = ∫ f dμ` in the closure of `C`. If the
closure has nonempty interior and `ℓ` is interior, `ℓ ∈ C` because a convex set and its closure
have the same interior (`Convex.interior_closure_eq_interior_of_nonempty_interior`). Otherwise
there is `f₀ ≠ 0` in `V` with `f₀ ≥ 0` on `Y` and `∫ f₀ dμ = 0`: if the interior is empty, `C` lies
in a hyperplane (`Convex.interior_nonempty_iff_affineSpan_eq_top`); if `ℓ` is a boundary point,
separate it from the open interior (`geometric_hahn_banach_point_open`). Then `μ` is carried by
`Z = {f₀ = 0}`, and the induction hypothesis for a complement `V₀` of `ℝ f₀`, of dimension
`m − 1`, with `μ` restricted to `Z`, gives `ℓ ∈ C` on `V₀` and hence on `V`, as `f₀ = 0` at the
nodes. Finally the conic Carathéodory reduction, written here: if `ℓ = ∑ λⱼ l_{xⱼ}` with
`λⱼ > 0` and the `l_{xⱼ}` linearly dependent, `∑ βⱼ l_{xⱼ} = 0` with some `βⱼ > 0`, and
`λ − t β` for the largest admissible `t` drops a node; so at most `m` nodes remain.

*Needs:* `Convex.interior_closure_eq_interior_of_nonempty_interior`,
`Convex.interior_nonempty_iff_affineSpan_eq_top`, `geometric_hahn_banach_point_open`;
`MeasureTheory.Measure.measure_compl_support` for the corollary.

### 5.2 The truncated problem on a compact set

- **Truncated `K`-moment problem** (`truncated_compact_iff`): for compact `K`, `L` is
  nonnegative on the polynomials of degree at most `2n` nonnegative on `K` exactly when on those
  polynomials it is a positive combination of at most `C(2n + d, d)` point evaluations in `K`
  (Schmüdgen, Theorems 17.3 and 17.6, pp. 418–419).

*Proof route.* Schmüdgen, pp. 417–419. As in §2.2, `L` factors through restriction to `K`; the
restrictions of polynomials of degree at most `2n` form a finite-dimensional subspace of
`C(K, ℝ)` containing the constants, on which `L` is positive, so the Riesz extension
(`riesz_extension`, with `1` as order unit) and the Riesz–Markov–Kakutani theorem give a
representing measure on `K`. §5.1 with `dim ≤ C(2n + d, d)` gives the atoms. The converse is
immediate.

*Needs:* §5.1; `riesz_extension`, `RealRMK.integral_rieszMeasure`.

### 5.3 Stochel's theorem

- **Stochel's theorem** (prose): for closed `K`, if every truncation of `L` to degree `2n` is
  represented by a measure carried by `K`, then `L` is a `K`-moment functional (Schmüdgen,
  Theorem 17.7, p. 419).

*Proof route.* Written here, through Haviland's theorem instead of the vague limits of
Schmüdgen's proof: if `p ≥ 0` on `K` has degree at most `2n`, the measure for the truncation of
degree `2n` gives `L(p) = ∫ p dμₙ ≥ 0`, so §2.2 applies.

*Needs:* §2.2.

### 5.4 Hankel ranks of atomic functionals

**Definitions** (`hankelForm`, `hankelRank`): see *Conventions* (Schmüdgen, Definition 17.16,
p. 425, and Proposition 17.17, p. 426).

- **Ranks of atomic functionals** (`hankelRank_le_card_and_eq_iff`): in every dimension, if `L` is
  integration against `∑_{x ∈ s} w(x) δ_x` with all `w(x) ≠ 0`, then `hankelRank L n ≤ |s|`,
  with equality exactly when the evaluations at the points of `s` are linearly independent on
  the polynomials of degree at most `n` (Schmüdgen, Proposition 17.21, p. 429).

*Proof route.* Schmüdgen, p. 429: the Hankel form is `∑ w(x) l_x ⊗ l_x`, a sum of `|s|` rank-one
forms; if the `l_x` are independent, choose dual polynomials `p_y` with `p_y(x) = δ_{xy}` to see
that the form has rank `|s|`, and if they are dependent the form factors through a space of
dimension less than `|s|`.

*Needs:* Mathlib's `Module.finrank` and `LinearMap.mk₂`.

### 5.5 Positive functionals of finite rank

- **Finite rank** (`exists_atomic_of_hankelRank_eventually_eq`): in every dimension, if `L(p²) ≥ 0`
  for all `p` and `hankelRank L n = r` for all large `n`, then `L` has exactly one representing
  measure, a positive combination of `r` point masses at the common zeros of the polynomials with
  `L(p²) = 0` (Schmüdgen, Theorem 17.29, p. 433).

*Proof route.* Schmüdgen, pp. 433–434. The quotient of the polynomials by `N_L = {p | L(p²) = 0}`
is an `r`-dimensional inner product space on which multiplication by `xᵢ` gives commuting
symmetric operators (GNS construction); they have a common orthonormal eigenbasis
(`LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute`), whose joint eigenvalues are
`r` points `t_j` with `L(p) = ∑ |⟨1, e_j⟩|² p(t_j)`. Uniqueness: a representing measure `μ` has
`∫ p² dμ = 0` for `p ∈ N_L`, so it is carried by the common zeros, a set of `r` points, and the
weights are fixed by Lagrange interpolation. Nothing in the route uses `d ≥ 1`: for `d = 0` there
are no operators, the quotient has dimension `0` or `1`, and any orthonormal basis is a joint
eigenbasis. For `r = 0`, `L(1) = 0` and the Cauchy–Schwarz inequality `L(p)² ≤ L(1) L(p²)` give
`L = 0`, the zero measure.

*Needs:* §5.4; `LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute`.

### 5.6 The flat extension theorem

- **Flat extension** (`existsUnique_flat_extension`): in every dimension, for `n ≥ 1`, if
  `hankelRank L n = hankelRank L (n − 1)`, exactly one functional agrees with `L` in degree `2n`
  and has rank `hankelRank L n` in every degree `m ≥ n`; it is positive on all squares when
  `L(p²) ≥ 0` for `deg p ≤ n − 1` (Schmüdgen, Theorem 17.35, p. 436, in the case of Theorem
  17.37).
- **Curto–Fialkow** (`existsUnique_atomic_of_flat`): in every dimension, for `n ≥ 1`, if `L(p²) ≥ 0`
  for `deg p ≤ n − 1` and the ranks in degrees `n` and `n − 1` agree, the measures representing `L`
  in degree `2n` are exactly one, a positive combination of `hankelRank L n` point masses
  (Schmüdgen, Theorems 17.36 and 17.37, pp. 436–437; Lasserre, Theorem 3.7, p. 62, in another form:
  a positive semidefinite moment matrix with a positive flat extension one degree up).

*Proof route.* Schmüdgen, §17.7, pp. 438–441 (headed "Proof of Theorem 17.36"; it proves
Theorem 17.35). With `B` the monomials of degree at most `n − 1` and `A` those of degree at most
`n`, flatness gives `A = B + N_L` (Proposition 17.33, p. 435); choose a complement `D ⊆ B` of
`N_L` containing `1` and the projection `π` onto it. Lemma 17.40: if `f ∈ N_L` and `xᵢ f ∈ A`
then `xᵢ f ∈ N_L`. Lemma 17.41: the operators `Xᵢ f = π(xᵢ f)` on `D` commute. Then
`φ(p) = p(X) 1` defines the extension `L'(p) = L(φ(p))` (Lemma 17.42); its kernel `N_{L'}` is the
ideal generated by `N_L` and all its ranks equal `dim D` (Lemma 17.43), it is the only flat
extension (Lemma 17.44), and it is positive when `L(p²) ≥ 0` for `deg p ≤ n − 1`
(Lemma 17.45, through Proposition 17.34, p. 435). For Curto–Fialkow (proof of Theorem 17.36,
p. 436), §5.5 applied to the extension gives `r` atoms at the common zeros `V_L` of `N_L`, and
`|V_L| = r`. A measure representing `L` in degree `2n` has `∫ p² dμ = 0` for `p ∈ N_L`, so it is
carried by `V_L`, and its `r` weights are fixed because the evaluations at the points of `V_L`
are independent (§5.4; Schmüdgen, Proposition 17.27, p. 432). The route uses no lower bound on
`d`; for `d = 0` every polynomial has degree `0` and `L' = L`. Without positivity the extension
need not be positive, even for `d = 1`: `L(1) = −1`, `L(x) = L(x²) = 0` is flat at `n = 1`
(ranks `1` and `1`), and its only flat extension is `−δ₀`, since rank `1` in degree `2` forces
`L'(x³) = L'(x⁴) = 0`.

*Needs:* §§5.4, 5.5.

### 5.7 Flat extensions on `K(g)`

**Definition** (`degreeBound`): `m = max(1, deg g₁, …, deg g_k)` (Schmüdgen, p. 437).

- **Truncated `K(g)`-moment problem** (`exists_atomic_basicClosedSet_iff`): in every dimension,
  with `r = hankelRank L n` and `m = degreeBound g`, `L` in degree `2n` is integration against `r`
  positive point masses in `K(g)` exactly when it extends to degree `2(n + m)` with rank `r` in
  degree `n + m` and with `L'(p²) ≥ 0`, `L'(gⱼ p²) ≥ 0` for `deg p ≤ n` (Schmüdgen,
  Theorem 17.38, p. 437; Lasserre, Theorem 3.11, p. 66, in another form, without extension and
  with the rank condition in degrees `r` and `r − v`).

*Proof route.* Schmüdgen, pp. 437–438. Forward: the extension by the atomic measure has rank at most
`r` and at least `r`. Backward: rank `r` in degree `n + m` with rank at least `r` in between makes
`L'` flat; Proposition 17.34 makes it positive, and §5.6, which holds in every dimension, gives `r`
atoms. Then the independent evaluations of §5.4 give polynomials `p_j` of degree at most `n` with
`p_j(x_i) = δ_{ij}`, so `0 ≤ L'(gₖ p_j²) = m_j gₖ(x_j)` puts the atoms in `K(g)`.

*Needs:* §§5.4, 5.6.

**Checks.**

- Sanity check for §5.1: the two-point Gauss–Legendre rule on `[0, 1]`, nodes
  `1/2 ∓ 1/(2√3) = 0.21132…, 0.78867…` with weights `1/2`, integrates `1, x, x², x³` exactly
  (`1, 1/2, 1/3, 1/4`) with `2 ≤ dim V = 4` nodes.
- Negative control for §5.1: the same rule gives `0.19444…` for `x⁴` against `∫ x⁴ = 0.2`, so
  the rule of `V = ℝ[x]₃` is not one for `ℝ[x]₄`.
- Sanity check for §5.2: the bound `C(2n + 2, 2)` for `d = 2` is `1, 6, 15, 28` at
  `n = 0, 1, 2, 3`.
- Sanity check for `hankelForm`: in degree `0` it is `(c, c') ↦ c c' L(1)` on the constants.
- Sanity check for `hankelForm`: for `L = δ_x` it is `(p, q) ↦ p(x) q(x)`, of rank `1` in every
  degree.
- Negative control for `hankelForm`: the form `(p, q) ↦ L(p) L(q)` has rank at most `1`, while
  the Hankel form of the three triangle atoms below has rank `3` in degree `1`.
- Sanity check for `hankelRank`: atoms `(0, 0), (1, 0), (0, 1)` with weights `1` have ranks
  `1, 3, 3, 3` in degrees `0, …, 3`; the evaluations are independent from degree `1`.
- Sanity check for `hankelRank`: `2 δ_(1, 0)` has rank `1` in every degree.
- Sanity check for `hankelRank` in one variable: `δ₀ + δ₁` on `ℝ` has ranks `1, 2, 2` in degrees
  `0, 1, 2`, equal to `|s| = 2` from degree `1`.
- Negative control for `hankelRank`: the collinear atoms `(0, 0), (1, 0), (2, 0)` have ranks
  `1, 2, 3, 3`: in degree `1` the evaluations are dependent and the rank `2` is less than
  `|s| = 3`.
- Sanity check for `hankelRank`: with weights `1, −1, 1` the collinear atoms have the same ranks
  `1, 2, 3, 3`, as §5.4 allows any nonzero weights.
- Negative control for flatness: the uniform measure on `[0, 1]²` has full ranks `1, 3, 6, 10`
  (the sizes of the moment matrices) in degrees `0, …, 3`, never flat, as for any measure with
  infinite support.
- Sanity check for §5.6: for the triangle atoms the ranks in degrees `2` and `1` agree (`3 = 3`),
  so §5.6 applies at `n = 2` and recovers the three atoms.
- Sanity check for §5.6: for the collinear atoms the ranks in degrees `1` and `2` (`2` and `3`)
  differ, and flatness first holds at `n = 3`.
- Sanity check for `degreeBound`: it is `2` for `(1 − x² − y², x)`.
- Sanity check for `degreeBound`: it is `1` for `(x, y)`.
- Negative control for `degreeBound`: it is `1`, not `0`, for no generators or constant ones; the
  proof of Theorem 17.38 needs `m ≥ 1` (Schmüdgen, p. 437).

### Dependencies

Layer 2 (§2.2) for §5.3; Mathlib's interiors of convex sets, separation from open convex sets, Riesz
extension, the Riesz–Markov–Kakutani theorem and simultaneous diagonalization of commuting symmetric
operators.

## Downstream consumers

- Polynomial optimization (Lasserre's hierarchy of semidefinite relaxations) rests on Putinar's
  theorem (§3.3) for convergence and on a flat extension criterion of the kind of §5.7 for the
  extraction of minimizers (Lasserre, Theorem 3.11, p. 66).
- Cubature formulas of positive weights in several variables are §5.1.
- Determinacy in several variables (§4.1) is used for the method of moments for random vectors.

## Scope and ownership

The roadmap is complete when every target below is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- quadratic modules, preprimes, the Archimedean property, bounded elements, states, localizing
  matrices and the theorems of Layer 1;
- adapted spaces with their representation theorem, Haviland's theorem and the support criteria of
  Layer 2, with determinacy of compactly supported finite measures among all measures with finite
  moments;
- the representation theorem of Stone, Kadison, Krivine and Jacobi, Putinar's and Handelman's
  Positivstellensätze with their moment forms, the multidimensional Hausdorff problem and the
  bounded density criterion (Layer 3);
- moment determinacy on `ℝ^d`, Petersen's theorem, the multivariate Carleman criterion and the
  positive functional without representing measure (Layer 4);
- the Richter–Tchakaloff theorem, the truncated `K`-moment problem on compact sets, Stochel's
  theorem (in prose), Hankel ranks of atomic functionals, positive functionals of finite rank,
  the flat extension theorems and the truncated `K(g)`-moment problem, all in every dimension
  (Layer 5).

**Not owned here.**

- [NonnegativePolynomialsAndSumsOfSquares](../NonnegativePolynomialsAndSumsOfSquares/README.md)
  owns the Gram criterion (§1.1), Newton polytopes (§1.2), Hilbert's positive cases in one
  variable and in degree two (§§2.1–2.2), the Motzkin, Choi–Lam and Robinson forms (§§3.1–3.3),
  the negative half of Hilbert's 1888 theorem (§3.4), Pólya's theorem with the Powers–Reznick
  bound (§4.1; Schmüdgen, Proposition 12.51, p. 310) and its consequence for even positive
  definite forms (§4.2); §4.2 here consumes its §§1.1 and 3.1. None of these is restated.
- The roadmap on Jacobi operators and indeterminate moment problems owns determinacy in one
  variable, the Riesz density criterion and the Carleman criterion, consumed by §4.1; §4.1
  carries a verbatim local copy of its predicate `IsMomentDeterminate`.
- [HankelFormsAndRealMomentProblems](../HankelFormsAndRealMomentProblems/README.md) owns the
  moment problems of Hamburger (§2.2), Stieltjes (§3.1) and Hausdorff (§3.3) on `ℝ` and the
  truncated Hamburger problem (Layer 4), and, in its §1.2, ranks of moment sections of positive
  measures. For `d = 1` its §2.1 and §§4.1–4.2 state, for moment sequences, what the positive
  cases of §5.5 and of the Curto–Fialkow theorem of §5.6 state for functionals on
  `MvPolynomial ι ℝ`; the theorems here are stated in every dimension, by one route that does not
  distinguish `d`, and no one-variable case is a separate target. It owns neither the flat
  extension theorem without positivity, nor ranks of functionals with signed weights (§5.4), nor
  the truncated problem on `K(g)` (§5.7), and nothing of it is consumed.
- [ConvexAnalysisAndDuality](../ConvexAnalysisAndDuality/README.md) owns Farkas' lemma (§1.4),
  consumed by §3.4, the Minkowski–Weyl theorem for polyhedra and the Minkowski–Carathéodory
  theorem, and Choquet's barycentre theorem for compact convex sets (§6.1), which is not the
  representation theorem on adapted spaces of §2.1.
- In the pinned Tau Ceti and consumed: determinacy of a compactly supported finite measure on
  `ℝ^ι` by its mixed moments, `TauCeti.Measure.ext_of_forall_integral_monomial_eq_of_support`.
- In the pinned Tau Ceti and not restated: the orderings and preorderings of fields with the
  Artin–Schreier extension theorem (`TauCeti/Algebra/Order/Ring/Ordering/`) and quantifier
  elimination for semialgebraic sets.
- Mathlib owns sums of squares (`IsSumSq`), preorderings of rings, positive semidefinite matrices,
  the Riesz extension theorem and the Riesz–Markov–Kakutani theorem.
- [RealAlgebraicGeometry](../../Completed/RealAlgebraicGeometry/README.md) owns real closed
  fields and cylindrical algebraic decomposition; nothing passes between it and this roadmap.

## Exact supplier contracts

### From Mathlib

- `riesz_extension` (`Mathlib/Analysis/Convex/Cone/Extension.lean`): a linear map on a subspace,
  nonnegative on a cone `s`, extends to the whole space nonnegative on `s` when every vector plus
  some element of the subspace lies in `s`. Used in §§2.1, 5.2.
- `exists_extension_of_le_sublinear` (`Mathlib/Analysis/Convex/Cone/Extension.lean`): the
  Hahn–Banach extension dominated by a sublinear function. Used in §1.3.
- `RealRMK.integral_rieszMeasure` (`Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean`):
  `∫ f d(rieszMeasure Λ) = Λ f` for a positive functional `Λ` on compactly supported continuous
  functions on a locally compact Hausdorff space. Used in §§2.1, 5.2.
- `isCompact_univ_pi` and `IsCompact.extremePoints_nonempty`
  (`Mathlib/Topology/Compactness/Compact.lean`, `Mathlib/Analysis/Convex/KreinMilman.lean`):
  Tychonoff and Krein–Milman. Used in §3.1.
- `geometric_hahn_banach_point_closed` (`Mathlib/Analysis/LocallyConvex/Separation.lean`):
  separation of a point from a closed convex set. Used in §4.2.
- `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`
  (`Mathlib/Topology/ContinuousMap/StoneWeierstrass.lean`): Stone–Weierstrass. Used in §2.4.
- `Convex.interior_closure_eq_interior_of_nonempty_interior`
  (`Mathlib/Analysis/Convex/Topology.lean`), `Convex.interior_nonempty_iff_affineSpan_eq_top`
  (`Mathlib/Analysis/Normed/Affine/AddTorsorBases.lean`) and `geometric_hahn_banach_point_open`
  (`Mathlib/Analysis/LocallyConvex/Separation.lean`): a convex set with interior points has the
  interior of its closure; in finite dimension a convex set without interior points lies in a
  proper affine subspace; a point outside an open convex set is separated from it. Used in §5.1.
- `Real.geom_mean_le_arith_mean3_weighted` (`Mathlib/Analysis/MeanInequalities.lean`),
  `Matrix.PosDef.fromBlocks₁₁` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`),
  `ProbabilityTheory.gaussianReal` and `Measure.pi`: the weighted AM–GM inequality for three
  numbers, the Schur complement criterion, the Gaussian law and product measures. Used in §4.2.
- `LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute`
  (`Mathlib/Analysis/InnerProductSpace/JointEigenspace.lean`): commuting symmetric operators on a
  finite-dimensional inner product space have a joint eigenspace decomposition. Used in §5.5.
- `MeasureTheory.Measure.measure_compl_support` and `MeasureTheory.Measure.rnDeriv`: the support
  of a measure in a hereditarily Lindelöf space carries it; Radon–Nikodym derivatives. Used in
  §§5.1 (Tchakaloff's corollary) and 3.5.
- `IsSumSq`, `Matrix.PosSemidef`, `MvPolynomial.restrictTotalDegree`: sums of squares, positive
  semidefinite matrices and polynomials of bounded total degree. Used throughout.
- `Subalgebra`, `Module.finrank`, `LinearMap.mk₂`, `MvPolynomial.aeval`: subalgebras, ranks,
  bilinear maps and evaluation of polynomials. Used in §§1.1, 3.3, 5.4.
- `Algebra.adjoin`, `Algebra.adjoin_eq_span` and `PointedCone`: the subalgebra generated by a
  set, as the span of the monoid it generates, and cones closed under nonnegative scalars. Used
  in the Checks of Layer 1 as the carriers of preprimes and of the cones of §3.1.
- Hölder's inequality, uniqueness of finite measures agreeing on a generating π-system, the
  Lebesgue integral of nonnegative functions and Hilbert's basis theorem for multivariate
  polynomials over a field. Used in §§2.3, 2.4, 4.1.

### From Tau Ceti

- `TauCeti.Measure.ext_of_forall_integral_monomial_eq_of_support`
  (`TauCeti/Probability/Moments/CompactDeterminacy.lean`, imported by `Suggested.lean`): two
  finite measures on `ι → ℝ` with null complement of a common compact set and equal mixed
  monomial moments `∫ ∏ xᵢ^{nᵢ}` are equal. Used in §§2.3, 3.5 and the Checks of §4.1.

### From other roadmaps

- [ConvexAnalysisAndDuality](../ConvexAnalysisAndDuality/README.md) §1.4: Farkas' lemma, `A x = b`
  with `x ≥ 0` is solvable exactly when no `y` has `Aᵀ y ≥ 0` and `b ⬝ᵥ y < 0`. Used in §3.4.
- [NonnegativePolynomialsAndSumsOfSquares](../NonnegativePolynomialsAndSumsOfSquares/README.md)
  §1.1: for a finite set `M` of exponents, `f` is a sum of squares of polynomials with exponents
  in `M` exactly when `f = ∑_{α, β ∈ M} Q_{αβ} x^{α+β}` for a positive semidefinite `Q`; §3.1:
  the Motzkin polynomial `x⁴y² + x²y⁴ − 3x²y² + 1` in two variables is not a sum of squares.
  Used in §4.2, with `M` the exponents of degree at most `3`.
- The roadmap on Jacobi operators and indeterminate moment problems
  (JacobiOperatorsAndIndeterminateMomentProblems): the Riesz density criterion
  (§3.3, for a measure `μ` on `ℝ` with all moments finite, determinacy is density of complex
  polynomials in `L²((1 + x²) μ)`) and the Carleman criterion (§3.5, for a measure with all
  moments finite). Used in §4.1. Its one-variable determinacy predicate is the local copy
  `IsMomentDeterminate`.

## Beyond this roadmap

- **Schmüdgen's Positivstellensatz**: for compact `K(g)`, every polynomial positive on `K(g)`
  lies in the preordering `T(g)` (Schmüdgen, Theorems 12.24 and 12.25, p. 295). The step that
  `T(g)` is Archimedean when `K(g)` is compact (Proposition 12.22, p. 294) uses the
  Krivine–Stengle Positivstellensatz (Theorem 12.3, p. 285), which the book cites and does not
  prove; both wait for a roadmap that owns the abstract Positivstellensatz. The Jacobi–Prestel
  criterion for Archimedean quadratic modules (Theorem 12.27, p. 296) is cited there without
  proof as well.
- **Nussbaum's theorem and its consequences**: the existence half of the multivariate Carleman
  theorem (Schmüdgen, Theorem 14.20, p. 369) through self-adjoint extensions of commuting
  symmetric operators, and the theorem that a `Q(g)`-positive functional satisfying the
  multivariate Carleman condition is a determinate moment functional carried by `K(g)`
  (Theorem 14.25, p. 371).
- **The fibre theorem and the properties (MP) and (SMP)** of quadratic modules
  (Schmüdgen, Chapter 13 from Definition 13.6, p. 320).
- **Multivariate orthogonal polynomials**: orthogonal decompositions, matrix three-term relations
  and Christoffel–Darboux formulas in several variables, and the obstruction to Gaussian cubature
  (a minimal cubature rule of degree `2n − 1` needs common zeros of all orthogonal polynomials of
  degree `n`) (Dunkl and Xu, *Orthogonal Polynomials of Several Variables*), and the
  operator-theoretic approach to the representation theorem (Schmüdgen, §12.5).

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0,
  commit f2c08ab): its synopsis file SYNOPSIS48.md lists Haviland's theorem (48.41) and Putinar's
  theorem (48.44) and their neighbours (48.42, 48.43, 48.45, 48.46, 48.70–48.75) without proofs.
  Coverage: 48.41 Haviland (§2.2); 48.42 multivariate Carleman, the uniqueness half (§4.1, prose;
  the existence half is under *Beyond this roadmap*); 48.43 Schmüdgen's Positivstellensatz
  (*Beyond this roadmap*); 48.44 Putinar (§3.3); 48.45 Tchakaloff (§5.1); 48.46 flat moment
  theorem (§§5.6–5.7); 48.74 finite-rank moment functionals (§5.5); 48.75 positivity versus sums
  of squares (§4.2); 48.70, 48.71 and 48.73 are under *Beyond this roadmap*; 48.72 is in the pinned
  Tau Ceti (`TauCeti/Analysis/InnerProductSpace/L2/Pi.lean`).

## References

- J. B. Lasserre, *Moments, Positive Polynomials and Their Applications*, Imperial College Press,
  London, 2010. Used: Assumption 2.1 and Theorem 2.14, p. 29; Theorem 3.1, p. 53; Theorem 3.7,
  p. 62; Theorem 3.8, p. 63; Theorem 3.10, p. 65; Theorem 3.11, p. 66; Theorem 3.12, p. 67.
- K. Schmüdgen, *The Moment Problem*, Graduate Texts in Mathematics 277, Springer, Cham, 2017. Used:
  Definition 1.2, p. 14; Definition 1.5, Lemma 1.6 and Proposition 1.7, p. 15; Theorem 1.8, p. 16,
  proof pp. 16–17; Proposition 1.9 and Theorem 1.12, p. 17, proof p. 18; Theorem 1.24, p. 23, proof
  pp. 23–24; Corollary 1.25, p. 24; Definition 12.1 and (12.3), p. 284; (12.4), p. 285; Theorem
  12.3, p. 285; Definition 12.5 and Lemma 12.6, p. 286; Lemma 12.7 and Corollary 12.8, p. 287;
  Corollary 12.9, p. 287, proof p. 288; Proposition 12.11, p. 288; (12.12) and Proposition 12.14, p.
  290; Propositions 12.15 and 12.17, p. 291; Propositions 12.18 and 12.19, p. 292; Proposition
  12.22, p. 294; Theorems 12.24 and 12.25, p. 295; Theorem 12.27, p. 296; Corollary 12.29, p. 297;
  Example 12.31, p. 298; Proposition 12.32, p. 299; Proposition 12.33 and Lemma 12.34, pp. 300–301;
  Theorems 12.35 and 12.36, p. 302; Definition 12.42 and Lemma 12.43, p. 307; Theorems 12.44 and
  12.45, p. 308; Proposition 12.51, p. 310; Proposition 12.54, p. 311; Proposition 13.5, p. 319;
  Definition 13.6, p. 320; Theorem 14.6, p. 362; Definition 14.18 and Theorems 14.19 and 14.20, p.
  369; Theorem 14.25, p. 371; Theorem 17.3, p. 418; Theorems 17.6 and 17.7, p. 419; Definition
  17.16, p. 425; Proposition 17.17, p. 426; Proposition 17.21, p. 429; Proposition 17.27, p. 432;
  Theorem 17.29, p. 433, proof pp. 433–434; Propositions 17.33 and 17.34, p. 435; Theorems 17.35 and
  17.36, p. 436; Theorems 17.37 and 17.38, p. 437; §17.7, Lemmas 17.40–17.45, pp. 438–441.
