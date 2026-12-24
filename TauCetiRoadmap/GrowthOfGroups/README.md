# Roadmap: growth of groups

**Summary.** For a group with a finite generating family, the growth function counts the elements
of word length at most `n`, and the growth series is the power series whose `n`-th coefficient is
the number of elements of word length exactly `n`. The growth function depends on the generating
family only up to a rescaling of `n`, so its type (polynomial of a given degree, exponential) is
an invariant of the group, and of its quasi-isometry class. The growth series depends on the
family, and for many groups it is a rational function. This roadmap builds growth functions and
their invariance, growth series with their product formulas, and cone types with the rationality
theorems they give. Its main source is Office Hour 12 of *Office Hours with a Geometric Group
Theorist*.

Write `f ≼ g` for functions `ℕ → ℕ` when `f(n) ≤ C · g(Cn)` for some `C` and all `n`, and `f ≃ g`
when `f ≼ g` and `g ≼ f`. The headline theorems are these.

- *Invariance.* The growth functions of two finite generating families of one group are
  equivalent. Quasi-isometric groups have equivalent growth functions. The growth function of a
  finitely generated subgroup, or of a quotient, is `≼` that of the group.
- *Growth types.* The numbers `β(n)^(1/n)` converge, to a limit `ω ≥ 1`, and `ω > 1` exactly when
  `2ⁿ ≼ β`. The group `ℤ^d` has `β ≃ (n + 1)^d`, and a free group of rank `k ≥ 2` has
  `ω = 2k − 1` for its basis. Hence `ℤ^d` and `ℤ^e` are quasi-isometric only for `d = e`, and
  neither is quasi-isometric to a free group of rank at least two.
- *Growth series.* For the union of generating families, the growth series of a direct product
  is the product `S_G · S_H`, and that of a free product satisfies
  `1/S = 1/S_G + 1/S_H − 1`. The series of `ℤ` is `(1 + z)/(1 − z)`, and that of a free group of
  rank `k` is `(1 + z)/(1 − (2k − 1) z)`.
- *Cone types and rationality.* The cone of an element `g` is the set of `h` with
  `|g h| = |g| + |h|`. A group has finitely many cones if and only if its language of geodesic
  words is regular. The number of words of each length in a regular language has a rational
  generating function; so a group with a regular language of geodesic words containing exactly
  one word for each element has a rational growth series. A hyperbolic group has finitely many
  cones and a rational growth series, for every finite generating family.

Neighbours:
- **Mathlib** supplies word lengths, the growth of powers of a finite set in a group (the folder
  `Mathlib/Geometry/Group/Growth`), and regular languages with the Myhill–Nerode theorem.
- **CoarseGeometryOfGroupsDictionary** supplies the finiteness of balls, the change of
  generators, quasi-isometry of finitely generated groups, slim triangles and hyperbolic groups.
- **ClassicalArithmeticCompletion** owns rational power series (its §2.26), in which rationality
  of growth series is stated.
- **EntropySpeedAndLiouvillePropertyOfRandomWalks** owns the volume growth exponent of a finite
  generating family and proves the limit that defines it (its §3.2); the growth rate here is
  its exponential.
- **KestenAmenabilityAndSpectralRadius** owns the count of words of length `n` that represent the
  identity, and the cogrowth of a free group; this roadmap counts elements, not words.

How to read the build: Layer 1 is growth functions, their invariance and growth types. Layer 2
is growth series. Layer 3 is cones, regular languages and rationality.

## Conventions

- **Generating families** `P : Group.Generators G ι` have finite index type throughout, so that
  balls are finite (CoarseGeometryOfGroupsDictionary §1.4). Word length is Mathlib's
  `P.wordLength`, and the word metric is `d(g, g') = P.wordLength (g⁻¹ * g')`.
- **Quasi-isometries.** Finitely generated groups are quasi-isometric in the sense of
  CoarseGeometryOfGroupsDictionary §1.4: the word metrics of some, equivalently all, finite
  generating families are quasi-isometric. The statements here take a quasi-isometric embedding
  `u` with one constant `c : ℕ`: `d(u g, u g') ≤ c * d(g, g') + c` and
  `d(g, g') ≤ c * d(u g, u g') + c`. An `(L, C)`-quasi-isometric embedding of
  CoarseGeometryOfGroupsDictionary §1.2 satisfies both for every natural number
  `c ≥ max(L, L * C)`, and a map that satisfies both with `c ≥ 1` is a `(c, c)`-quasi-isometric
  embedding. An `(L, C)`-quasi-isometry there and its coarse inverse are
  `(L, 3C)`-quasi-isometric embeddings.
- **Hyperbolic groups** are those of CoarseGeometryOfGroupsDictionary §4.1: the word metric of
  some finite generating family is Gromov hyperbolic. The four-point inequality with constant `δ`
  is `δ/2`-hyperbolicity in the Gromov-product form of CoarseGeometryOfGroupsDictionary §3.1.
- **Growth function.** `P.growth n` is the number of `g` with `P.wordLength g ≤ n`, and
  `P.sphereGrowth n` the number with `P.wordLength g = n`. Both are natural numbers.
- **Comparison.** `Group.GrowthLE f g` says `f n ≤ C * g (C * n)` for some `C : ℕ` and all `n`.
  This is not the comparison of DehnFunctions §2.1, which has additive terms: here bounded
  functions are not all equivalent to linear ones.
- **Polynomial growth** is compared with `fun n ↦ (n + 1) ^ d`, not with `n ^ d`, so that the
  value at `0` is `1`, as for growth functions.
- **Growth series.** `P.growthSeries` is the power series with integer coefficients
  `P.sphereGrowth n`. It is called *spherical* in the literature; the series of the growth
  function itself is `P.growthSeries * (1 - X)⁻¹`.
- **Rational series.** A power series over a field is rational in the sense of
  ClassicalArithmeticCompletion §2.26, `Sequences.IsRational`: `f * Q = P` for polynomials `P`,
  `Q` with `Q.coeff 0 ≠ 0`. Growth series are mapped to `ℚ⟦X⟧` for these statements.
  `Suggested.lean` carries a copy of the predicate, `IsRational`.
- **Words and languages.** A word is a list in `ι × Bool`, as for `P.wordProd`; a language is
  Mathlib's `Language (ι × Bool)`. A word `l` is geodesic when `P.IsGeodesic l`.
- **Names.** A name in code font that is neither in Mathlib or Tau Ceti nor declared in
  `Suggested.lean` is a proposed name for a target of this roadmap. The dot form of this text
  (`P.growth n`) is the intended one; `Suggested.lean` declares its names inside the roadmap
  namespace, where a name whose first explicit argument has a Mathlib or Tau Ceti type is applied
  as a function (`growth P n`).

## Layer 1: growth functions

### 1.1 The growth function

Define `P.growth n = Nat.card {g // P.wordLength g ≤ n}` and
`P.sphereGrowth n = Nat.card {g // P.wordLength g = n}`. Prove:
- `P.growth 0 = 1`, `P.growth` is monotone, and
  `P.growth n = ∑ k ∈ Finset.range (n + 1), P.sphereGrowth k`;
- submultiplicativity: `P.growth (m + n) ≤ P.growth m * P.growth n` (`growth_add_le`), and
  `P.sphereGrowth (m + n) ≤ P.sphereGrowth m * P.sphereGrowth n`;
- the ball of radius `n` is the `n`-th power, in the sense of Mathlib's pointwise powers of
  finite sets, of the finite set consisting of `1`, the elements `P.val i` and their inverses;
  hence, by Mathlib's `Finset.add_one_le_card_pow`, `n + 1 ≤ P.growth n` for infinite `G`
  (`add_one_le_growth`);
- `G` is finite iff `P.growth` is bounded, iff `P.sphereGrowth n = 0` for some `n`; then
  `P.growth n = Nat.card G` for all large `n`;
- `P.sphereGrowth n ≠ 0` for all `n` when `G` is infinite.

*Needs:* CoarseGeometryOfGroupsDictionary §1.4; Mathlib `Group.Generators.wordLength`,
`Group.Generators.wordLength_mul_le`, `Finset.add_one_le_card_pow`.

**Checks.**

- For `ℤ` with the family `(1)`: `growth n = 2 n + 1` and `sphereGrowth n = 2` for `n ≥ 1`.
- For `ℤ` with the family `(2, 3)`: `sphereGrowth` takes the values `1, 4, 8, 6, 6, 6, …`; the
  elements of length `2` are `±1, ±4, ±5, ±6`.
- For `ℤ/5` with the family `(1)`: `sphereGrowth` is `1, 2, 2, 0, 0, …`.

### 1.2 Comparison and invariance

Define `Group.GrowthLE f g` as in the conventions and `Group.GrowthEquiv f g` as `GrowthLE` in
both directions. Prove that `GrowthLE` is reflexive and transitive, and that `GrowthEquiv` is an
equivalence relation. Prove:
- **generators** (`growthEquiv_growth`): for families `P`, `Q` of one group,
  `GrowthEquiv P.growth Q.growth`;
- **subgroups** (`growthLE_growth_subgroup`): for a subgroup `H` with a family `Q` and a family
  `P` of `G`, `GrowthLE Q.growth P.growth`;
- **quotients** (`growth_map_le`): for a surjective `f : G →* H`,
  `(P.map f hf).growth n ≤ P.growth n`;
- **quasi-isometry**: if `G` and `H` are quasi-isometric (Conventions), with families `P` of `G`
  and `Q` of `H`, then `GrowthEquiv P.growth Q.growth` (clayMargalit17, Office Hour 12,
  Exercise 2);
- hence a subgroup of finite index has a growth function equivalent to that of the group.

*Proof sketch of the third.* A word `l` has `(P.map f hf).wordProd l = f (P.wordProd l)`, the
letters of `P.map f hf` being the images of those of `P` (Mathlib's
`Group.Generators.map_val`). By Mathlib's `Group.Generators.wordLength_le_iff`, an element `h`
with `(P.map f hf).wordLength h ≤ n` is `(P.map f hf).wordProd l` for a word `l` of length at
most `n`, so `h = f g` for `g = P.wordProd l`, and `P.wordLength g ≤ n`: the ball of radius `n`
of `H` is the image of that of `G`.

*Proof sketch of the last but one.* A `(c, b)`-quasi-isometric embedding `u` of word metrics, in
the form of CoarseGeometryOfGroupsDictionary §1.2, sends the ball of radius `n` into the ball of
radius `c n + b + |u 1|`, and its fibres lie in balls of radius `c b`.

`Suggested.lean` states the quasi-isometry item for one map, with word lengths in place of the
word metric (`growthLE_of_quasiIsometricEmbedding`): if `u : G → H` and `c` satisfy
`Q.wordLength ((u g)⁻¹ * u g') ≤ c * P.wordLength (g⁻¹ * g') + c` and
`P.wordLength (g⁻¹ * g') ≤ c * Q.wordLength ((u g)⁻¹ * u g') + c` for all `g`, `g'`, then
`GrowthLE P.growth Q.growth`. A quasi-isometry and its coarse inverse give both directions
(Conventions).

*Needs:* §1.1; CoarseGeometryOfGroupsDictionary §§1.2, 1.4; QuasiIsometries §5.2; Mathlib
`Group.Generators.map`, `Group.Generators.map_val`, `Group.Generators.wordLength_le_iff`.

**Checks.**

- `fun n ↦ 2 * n + 1` and `fun n ↦ n + 1` are equivalent; `fun n ↦ (n + 1) ^ 2` and
  `fun n ↦ n + 1` are not.
- The constant functions `3` and `5` are equivalent, with `C = 2`; they would not be without the
  factor `C` in front.
- `fun n ↦ 2 ^ n` and `fun n ↦ 3 ^ n` are equivalent.

### 1.3 Growth types and the growth rate

Define, for a finitely generated group `G`:
- `Group.HasPolynomialGrowth G`: for some, equivalently every, finite generating family `P`
  there are `C, d` with `P.growth n ≤ C * (n + 1) ^ d` for all `n`;
- `Group.HasExponentialGrowth G`: for some, equivalently every, `P`,
  `Group.GrowthLE (2 ^ ·) P.growth`;
- `P.growthRate : ℝ`, the limit of `(P.growth n : ℝ) ^ (1 / n : ℝ)`.

The limit is that of EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 in exponential form. That
section proves, for a finite generating family, that `Real.log (P.growth n) / n` tends to the
volume growth exponent `v` of `P`, the infimum of these quotients over `n ≥ 1`; the clause does
not involve the step law of the theorem it stands in, which can be taken to be the point mass
at `1`. Prove the comparison `Real.log P.growthRate = v` (`log_growthRate`), and with it that
the limit defining `P.growthRate` exists (`tendsto_growthRate`); that `1 ≤ P.growthRate`
(`one_le_growthRate`), with `P.growthRate ^ n ≤ P.growth n`, both from the comparison; and that
`1 < P.growthRate` iff `G` has exponential growth (`one_lt_growthRate_iff`).

Prove that both growth types are invariant under quasi-isometry; that polynomial growth passes
to finitely generated subgroups; that a finitely generated group with a subgroup of exponential
growth has exponential growth (`hasExponentialGrowth_of_subgroup`); and that a group does not
have both. In the third of these the group is assumed finitely generated,
the predicate being false of a group with no finite generating family.

`Suggested.lean` declares `HasExponentialGrowth`, with a family indexed by `Fin n` for some `n`,
and does not declare `Group.HasPolynomialGrowth`, a proposed name. `one_lt_growthRate_iff` has
`Group.GrowthLE (2 ^ ·) P.growth` on its right-hand side, and `log_growthRate` has `v` written
out as `⨅ n : ℕ, Real.log (P.growth (n + 1)) / (n + 1)`.

*Needs:* §§1.1–1.2; CoarseGeometryOfGroupsDictionary §1.4;
EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2; Mathlib `Group.FG`.

**Checks.**

- A finite group has polynomial growth with `d = 0`, and `growthRate = 1`.
- The value of `growthRate` depends on the family: for `FreeGroup (Fin 2)` it is `3` for the
  basis, and larger for the family of all elements of length at most `2`.

### 1.4 Free abelian and free groups

Prove:
- for `Multiplicative (Fin d → ℤ)` with its standard family,
  `(2 * (n / d) + 1) ^ d ≤ growth n ≤ (2 * n + 1) ^ d` (`growth_freeAbelian`; for `d = 0` all
  three are `1`), so that `GrowthEquiv growth (fun n ↦ (n + 1) ^ d)`
  (`growthEquiv_growth_freeAbelian`);
- `Group.GrowthEquiv (fun n ↦ (n + 1) ^ d) (fun n ↦ (n + 1) ^ e)` iff `d = e`
  (`growthEquiv_pow_iff`); hence `Multiplicative (Fin d → ℤ)` and `Multiplicative (Fin e → ℤ)`
  are quasi-isometric iff `d = e`;
- a finitely generated abelian group has polynomial growth;
- for `FreeGroup (Fin k)` with the family `FreeGroup.of`,
  `sphereGrowth n = 2 * k * (2 * k - 1) ^ (n - 1)` for `n ≥ 1` (`sphereGrowth_freeGroup`), and
  `growthRate = 2 * k - 1` for `k ≥ 1` (`growthRate_freeGroup`);
- a finitely generated group with a subgroup isomorphic to `FreeGroup (Fin 2)` has exponential
  growth; so `FreeGroup (Fin k)`, `k ≥ 2`, is quasi-isometric to no `Multiplicative (Fin d → ℤ)`.

In `Suggested.lean` the standard family of `Multiplicative (Fin d → ℤ)` is a family `P` indexed
by `Fin d` with `P.val i = Multiplicative.ofAdd (Pi.single i 1)`, and the basis of the free group
is a family with `P.val = FreeGroup.of`.

The last item, for `d = 1` and `k = 2`, says that `ℤ` and `FreeGroup (Fin 2)` are not
quasi-isometric; a Check of QuasiIsometries §5.4 points to it.

*Needs:* §§1.2–1.3; CoarseGeometryOfGroupsDictionary §1.4; Mathlib `FreeGroup.norm`.

**Checks.**

- For `d = 2`: `sphereGrowth n = 4 n` for `n ≥ 1` and `growth n = 2 n² + 2 n + 1`.
- For `k = 1` the free group is `ℤ`: `sphereGrowth n = 2` for `n ≥ 1`, and `growthRate = 1`.

### Dependencies

CoarseGeometryOfGroupsDictionary §§1.2, 1.4; EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2;
QuasiIsometries §5.2; Mathlib `Finset.add_one_le_card_pow`,
`Group.Generators.wordLength_le_iff`, `Group.Generators.map_val`.

## Layer 2: growth series

### 2.1 The growth series

Define `P.growthSeries : PowerSeries ℤ` with coefficients `P.sphereGrowth n`. Prove:
- its constant coefficient is `1`, so it is a unit of `PowerSeries ℤ`;
- the series with coefficients `P.growth n` is `P.growthSeries * (1 - X)⁻¹`
  (`mk_growth_mul`, stated after multiplication by `1 - X`; clayMargalit17, Office Hour 12,
  Exercise 8);
- `G` is finite iff `P.growthSeries` is a polynomial, and then its value at `1` is `Nat.card G`;
- for infinite `G`, the radius of convergence of the real power series with these coefficients is
  `1 / P.growthRate`, which lies in `(0, 1]` (clayMargalit17, Office Hour 12, Exercise 6).

*Needs:* §§1.1, 1.3; Mathlib `PowerSeries`, `FormalMultilinearSeries.radius`.

**Checks.**

- For `ℤ` with the family `(1)`: `growthSeries * (1 - X) = 1 + X`.
- For `ℤ` with the family `(2, 3)`: `growthSeries * (1 - X) = 1 + 3 X + 4 X² - 2 X³`. The series
  depends on the family.
- For `ℤ/2` with the family `(1)`: `growthSeries = 1 + X`.

### 2.2 Products

For `P : Group.Generators G ι` and `Q : Group.Generators H κ` define the families on `G × H` and
on the free product `Monoid.Coprod G H` indexed by `ι ⊕ κ`. Prove:
- in `G × H`, `wordLength (g, h) = P.wordLength g + Q.wordLength h`, and the growth series is
  `P.growthSeries * Q.growthSeries` (`growthSeries_prod`);
- in `Monoid.Coprod G H`, the word length of an element is the sum of the word lengths of the
  syllables of its normal form, and the growth series `S` satisfies
  `S⁻¹ = P.growthSeries⁻¹ + Q.growthSeries⁻¹ - 1` in `PowerSeries ℤ` (`growthSeries_coprod`)

(clayMargalit17, Office Hour 12, Exercises 4 and 5).

In `Suggested.lean` the family on `G × H` or `Monoid.Coprod G H` is a family `R` with a
hypothesis on `R.val`, and the second formula is cleared of inverses:
`S * (S_G + S_H - S_G * S_H) = S_G * S_H`, for `S_G = P.growthSeries` and `S_H = Q.growthSeries`.

*Needs:* §2.1; Mathlib `Monoid.Coprod`, `Monoid.CoprodI.Word`; Tau Ceti
`Monoid.CoprodI.boolEquivCoprod`, which carries the normal form of the indexed free product to
`Monoid.Coprod`.

**Checks.**

- For `ℤ × ℤ`: `growthSeries * (1 - X) ^ 2 = (1 + X) ^ 2`, with coefficients `1, 4, 8, 12, …`.
- For `Monoid.Coprod (Multiplicative (ZMod 2)) (Multiplicative (ZMod 3))`, with the family `(1)`
  on each factor: `growthSeries * (1 - 2 X²) = (1 + X) (1 + 2 X)`.
- The formula for free products fails with `S⁻¹ = S_G⁻¹ + S_H⁻¹`: for trivial `H` it must give
  `S = S_G`.

### 2.3 First rational growth series

Prove:
- for `FreeGroup (Fin k)` with the family `FreeGroup.of`,
  `growthSeries * (1 - (2 k - 1) X) = 1 + X` (`growthSeries_freeGroup`);
- for `Multiplicative (Fin d → ℤ)` with its standard family,
  `growthSeries * (1 - X) ^ d = (1 + X) ^ d` (`growthSeries_freeAbelian`).

*Needs:* §§1.4, 2.1, 2.2.

**Checks.**

- For `k = 1` and for `d = 1` both formulas give the series of `ℤ`.

### Dependencies

Layer 1; Mathlib `PowerSeries`, `Monoid.Coprod`; Tau Ceti `Monoid.CoprodI.boolEquivCoprod`.

## Layer 3: cones, regular languages and rationality

### 3.1 Cones and the language of geodesics

Define `P.cone g = {h | P.wordLength (g * h) = P.wordLength g + P.wordLength h}` and
`P.geodesicLanguage`, the language of the words `l` with `P.IsGeodesic l`. Prove:
- `1 ∈ P.cone g`, and `P.cone 1 = Set.univ`;
- for a letter `s` (an element `P.val i` or its inverse, different from `1`) with
  `s ∈ P.cone g`: `P.cone (g * s) = {h | s * h ∈ P.cone g ∧ P.wordLength (s * h) =
  P.wordLength h + 1}`;
- for a geodesic word `l` with product `g`, Mathlib's left quotient
  `P.geodesicLanguage.leftQuotient l` is the set of geodesic words with product in `P.cone g`,
  and for a word that is not geodesic it is empty;
- hence `(Set.range P.cone).Finite` iff `P.geodesicLanguage.IsRegular`, by Mathlib's
  Myhill–Nerode theorem (`finite_range_cone_iff`; clayMargalit17, Theorem 12.2).

*Needs:* §1.1; Mathlib `Group.Generators.IsGeodesic`, `Language.leftQuotient`,
`Language.IsRegular`, `Language.isRegular_iff_finite_range_leftQuotient`.

**Checks.**

- For `ℤ` with the family `(1)` there are three cones: `ℤ`, the nonnegative and the nonpositive
  integers.
- For `FreeGroup (Fin k)` with its basis there are `2 k + 1` cones: the whole group, and for each
  letter `s` the set of elements whose reduced word does not begin with `s⁻¹`.
- For `ℤ × ℤ` with its standard family there are `9` cones, one for each pair of signs in
  `{−, 0, +}`.

### 3.2 Regular languages have rational growth

For a language `L` over a finite alphabet `A` define `L.growthSeries : PowerSeries ℤ` with
coefficients the numbers of words of length `n` in `L`. Prove that if `L` is regular, the image of
`L.growthSeries` in `ℚ⟦X⟧` is rational (`isRational_languageGrowthSeries`). In `Suggested.lean`
the series of `L` is `languageGrowthSeries L`, the name `growthSeries` being that of §2.1.

*Proof sketch.* For a deterministic automaton with state type `σ` accepting `L`, let `M` be the
`σ × σ` matrix whose `(p, q)` entry is the number of letters taking `p` to `q`. The number of
accepted words of length `n` is `u ᵥ* Mⁿ ⬝ᵥ v` for the indicator vectors `u` of the initial state
and `v` of the accepting states, and `∑ Mⁿ Xⁿ = (1 - M X)⁻¹`, whose entries are quotients of
polynomials by `det (1 - M X)`, of constant term `1` (neumannShapiro95, §4, the proof of
Proposition 4.2).

*Needs:* ClassicalArithmeticCompletion §2.26; Mathlib `Language.IsRegular`, `DFA`,
`Matrix.det`, `Matrix.adjugate`.

**Checks.**

- The language of all words over an alphabet of `m` letters has series `(1 - m X)⁻¹`.
- The language `{aⁿ bⁿ}` over two letters is not regular and its series, `(1 - X²)⁻¹`, is
  rational: the converse fails.
- The language of words over `{a, b}` with no two consecutive `a` has series
  `(1 + X)(1 - X - X²)⁻¹`, with Fibonacci coefficients `1, 2, 3, 5, …`.

### 3.3 Geodesic normal forms

Prove: if a regular language `L` is contained in `P.geodesicLanguage` and `P.wordProd` restricts
to a bijection from `L` onto `G`, then `P.growthSeries = L.growthSeries`
(`growthSeries_eq_languageGrowthSeries`, stated without the hypothesis of regularity), and the
image of `P.growthSeries` in `ℚ⟦X⟧` is rational (`isRational_growthSeries_of_isRegular`). Apply
it to:
- free groups with their basis, where `L` is the language of reduced words;
- `Multiplicative (Fin d → ℤ)` with its standard family, where `L` consists of the words
  `a₁^{n₁} ⋯ a_d^{n_d}`, `nᵢ : ℤ`;
- free products `Monoid.Coprod G H` of two groups that satisfy the hypothesis.

*Needs:* §§2.1, 2.2, 3.1, 3.2.

**Checks.**

- A regular language of geodesics that is not a set of normal forms counts words, not elements:
  for `ℤ × ℤ` the language of all geodesic words has `4 · 2ⁿ − 4` words of length `n ≥ 1`, that
  is `1, 4, 12, 28, …`, against `1, 4, 8, 12, …` for the group.

### 3.4 Hyperbolic groups

Prove, for a hyperbolic group `G` (Conventions) and a generating family `P` with finite index
type:
- `(Set.range P.cone).Finite` (`finite_range_cone_of_fourPoint`; calegari13,
  Lemma 3.2.1, after cannon84, Lemma 7.1);
- the language of the geodesic words that are least, in the lexicographic order induced by a
  linear order on `ι × Bool`, among the geodesic words with the same product is regular (calegari13,
  Theorem 3.2.2);
- hence the image of `P.growthSeries` in `ℚ⟦X⟧` is rational
  (`isRational_growthSeries_of_fourPoint`).

`Suggested.lean` states the first and the third with the hypothesis written out: for some `δ`,
the four-point inequality for the distances `P.wordLength (g⁻¹ * h)`, that is, Gromov
hyperbolicity of the word metric of `P` (Conventions). Every finite generating family of a
hyperbolic group satisfies it: the definition asks it of one family, and HyperbolicGroups §4.1
proves that it does not depend on the family.

*Proof sketch.* Let `k = δ + 1`, for `δ` the constant of the four-point inequality. The cone of
`g` is determined by the *`k`-tail* of `g`, the set of `h` with `P.wordLength h ≤ k` and
`P.wordLength (g * h) < P.wordLength g`, and there are finitely many `k`-tails (calegari13,
Lemma 3.2.1, where the `k`-tail is called the `k`-level; cannon84, Lemma 7.1;
bridsonHaefliger99, Chapter III.Γ, Theorem 2.18). The constant enters as follows: for `g ≠ 1`, if
a geodesic word read from `g` leaves the cone of `g` at its last letter, arriving at `y`, then the
point at distance `P.wordLength g - 1` from `1` on a geodesic from `1` to `y` is within `k` of `g`,
by the four-point inequality for these two points, `1` and `y`.

Two geodesic words with the same product stay within `δ` of each other, prefix by prefix, by the
same inequality. So whether a geodesic word is least is decided by an automaton whose state,
after a prefix `l`, is the set `D l` of the `h` with `P.wordLength h ≤ k` such that
`P.wordProd l * h` is the product of a word of the length of `l`, less than `l`, that has stayed
within `k` of `l` (epsteinEtAl92, Proposition 2.5.11 and Theorem 3.4.5). The initial state is
empty. A letter `s` with value `a` takes `D l` to the set of the elements of word length at most
`k` of the form `a⁻¹ * h * b`, for `h ∈ D l` and `b` the value of any letter, or `a⁻¹ * b`, for
`b` the value of a letter less than `s`. The words of the language are the geodesic words `l`,
which a finite automaton recognizes by §3.1, with `1 ∉ D l`.

*Needs:* §§3.1–3.3; CoarseGeometryOfGroupsDictionary §§3.1, 3.3, 4.1; HyperbolicGroups §4.1.

**Checks.**

- For `ℤ × ℤ`, not hyperbolic, the conclusion holds too (§§3.1, 3.3): finitely many cones do not
  characterize hyperbolic groups.

### Dependencies

Layers 1–2; ClassicalArithmeticCompletion §2.26; CoarseGeometryOfGroupsDictionary §§3.1, 3.3,
4.1; HyperbolicGroups §4.1; Mathlib `Language`, `DFA`.

## Downstream consumers

- **LamplighterGroups** and **ThompsonGroupF**: exponential growth of their groups (§1.3).
- **RightAngledArtinGroups**: its §4.1 uses the growth series and the product formulas
  (§§2.1, 2.2).
- A statement that would build on §1.3 and is not made here: a group of subexponential growth
  is amenable. It belongs with Følner sets.

## Scope and ownership

- **Owned here.** Growth and spherical growth functions, their comparison and invariance, growth
  types and the growth rate, the growth of `ℤ^d` and of free groups (Layer 1); growth series,
  their product formulas and first examples (Layer 2); cones, the language of geodesics, growth
  series of regular languages, geodesic normal forms, and cones and rational growth of hyperbolic
  groups (Layer 3).
- **Supplied by Mathlib at the pin.** Word length; pointwise powers of finite sets and their
  linear lower bound; power series; languages, automata and the
  Myhill–Nerode theorem; free products.
- **Left to ClassicalArithmeticCompletion.** Rational power series.
- **Left to EntropySpeedAndLiouvillePropertyOfRandomWalks.** The volume growth exponent of a
  finite generating family and the limit that defines it. The growth rate of §1.3 is its
  exponential, and §1.3 proves the comparison.
- **Left to KestenAmenabilityAndSpectralRadius.** Return probabilities, cogrowth and the count of
  words representing the identity (clayMargalit17, Office Hour 12, the fourth question of its
  introduction).
- **Left to CoarseGeometryOfGroupsDictionary.** The word metric with its finite balls and the
  change of generators, quasi-isometries, quasi-isometry of finitely generated groups, slim
  triangles and hyperbolic groups.
- **Left to QuasiIsometries and HyperbolicGroups.** That a subgroup of finite index is
  quasi-isometric to the group (QuasiIsometries §5.2); that hyperbolicity of the word metric does
  not depend on the finite generating family (HyperbolicGroups §4.1).
- **Not in scope.** Gromov's theorem that groups of polynomial growth are virtually nilpotent
  (clayMargalit17, Theorem 12.1), the growth of nilpotent groups, and the dichotomy for solvable
  and linear groups; groups of intermediate growth; context-free languages, unambiguous grammars
  and the algebraicity of their growth series (clayMargalit17, §§12.3–12.4 and Theorem 12.3);
  growth series of Baumslag–Solitar groups; automatic groups; uniform exponential growth; growth
  series that are not rational.

## Exact supplier contracts

### From Mathlib

- `Group.Generators`, `Group.Generators.map`, `Group.Generators.map_val`,
  `Group.Generators.wordLength`, `Group.Generators.wordLength_le_iff`,
  `Group.Generators.wordLength_mul_le`, `Group.Generators.IsGeodesic`, `Group.Generators.wordProd`
  (`Mathlib/GroupTheory/Generators.lean`, `Mathlib/Geometry/Group/WordProd.lean`,
  `Mathlib/Geometry/Group/WordMetric.lean`); `Group.FG` (`Mathlib/GroupTheory/Finiteness.lean`).
- `Finset.add_one_le_card_pow` (`Mathlib/Geometry/Group/Growth/LinearLowerBound.lean`).
- `PowerSeries`; `FormalMultilinearSeries.radius`.
- `Language`, `Language.leftQuotient`, `Language.isRegular_iff_finite_range_leftQuotient`
  (`Mathlib/Computability/MyhillNerode.lean`); `Language.IsRegular`, `DFA`
  (`Mathlib/Computability/DFA.lean`).
- `Monoid.Coprod`, `Monoid.CoprodI.Word`; `FreeGroup.norm`; `Matrix.det`, `Matrix.adjugate`.

### From Tau Ceti

- `Monoid.CoprodI.boolEquivCoprod` (`TauCeti/GroupTheory/CoprodI.lean`).

### From EntropySpeedAndLiouvillePropertyOfRandomWalks

- §3.2: for a finite generating family `P`, `Real.log (P.growth n) / n` tends to the volume
  growth exponent, the infimum of these quotients over `n ≥ 1`. It is the first clause of
  `avezEntropy_le_walkSpeed_mul_growthExponent`; the growth function of that section counts the
  elements of word length at most `n`, as `P.growth` does. Consumed in §1.3.

### From CoarseGeometryOfGroupsDictionary

- §1.2: `(L, C)`-quasi-isometric embeddings and quasi-isometries, with the translation between
  the two forms.
- §1.4: the word metric; finite closed balls for a finite family; the change of generators,
  which bounds the word length for one family by a multiple of that for a finite one; that a
  homomorphism between groups with finite generating families is Lipschitz; quasi-isometry of
  finitely generated groups, which does not depend on the finite families.
- §3.1: Gromov hyperbolicity and its four-point form.
- §3.3: slim triangles and their comparison with Gromov's inequality.
- §4.1: hyperbolic groups, and the slim triangles of vertex geodesics of a Cayley graph.

### From other roadmaps

- **QuasiIsometries**, §5.2: the inclusion of a subgroup of finite index is a quasi-isometry of
  word metrics.
- **ClassicalArithmeticCompletion**, §2.26: `Sequences.IsRational`.
- **HyperbolicGroups**, §4.1: hyperbolicity of the word metric of a finite generating family does
  not depend on the family.

## References

- **clayMargalit17.** M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group
  Theorist*, Princeton University Press (2017). Office Hour 12 (E. Freden, *Growth of groups*):
  §§12.1–12.2, Theorems 12.1 and 12.2, Exercises 2 and 4–8.
- **bridsonHaefliger99.** M. Bridson and A. Haefliger, *Metric Spaces of Non-Positive Curvature*,
  Springer (1999), Chapter III.Γ, Section 2.
- **calegari13.** D. Calegari, *The ergodic theory of hyperbolic groups*, Contemp. Math. 597
  (2013), 15–52; arXiv:1111.0029v2, whose numbering is used: §3.2, Lemma 3.2.1 and
  Theorem 3.2.2.
- **cannon84.** J. W. Cannon, *The combinatorial structure of cocompact discrete hyperbolic
  groups*, Geom. Dedicata 16 (1984), 123–148: Lemma 7.1, p. 139, a locator taken from
  calegari13, Lemma 3.2.1.
- **epsteinEtAl92.** D. B. A. Epstein, J. W. Cannon, D. F. Holt, S. V. F. Levy, M. S. Paterson
  and W. P. Thurston, *Word Processing in Groups*, Jones and Bartlett (1992), Chapters 2 and 3.
- **neumannShapiro95.** W. D. Neumann and M. Shapiro, *Automatic structures, rational growth, and
  geometrically finite hyperbolic groups*, Invent. Math. 120 (1995), 259–287;
  arXiv:math/9401201v1, whose numbering is used: §4, Proposition 4.2.
- **Existing formalization.** Mathlib's `Mathlib/Geometry/Group/Growth` (Y. Dillies, P. Luo and
  E. Rodriguez): growth of powers of finite sets. google-deepmind/formal-papers (commit
  `6dd67a89b`), `PaperLib/GroupTheory/Growth/Basic.lean`: for finite subsets of a group, growth
  functions and their comparison, growth types, and the criterion of §1.3 that the growth rate
  exceeds `1` exactly for exponential growth.
