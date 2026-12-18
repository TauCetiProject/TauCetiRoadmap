# Roadmap: Quasipolynomials, linear Diophantine equations and Ehrhart theory

**Summary.** A function `f : ℤ → R` is a quasipolynomial of quasiperiod `N ≥ 1` if there are
polynomials `c_0, …, c_(N−1)` with `f(n) = c_(n mod N)(n)` for every `n`. Quasipolynomials are
exactly the coefficient sequences of rational series `P/Q` with `deg P < deg Q` whose denominator
has only roots of unity as roots, and they count the integer points in the dilates of rational
polytopes. This roadmap builds them, together with the two classical engines that produce them:
the monoid of nonnegative integer solutions of a homogeneous linear system `Φ α = 0`, and the
dilates `nP` of a rational polytope `P`.

The headline theorems are the following.
- *Popoviciu's reciprocity.* If `f : ℤ → K` satisfies the recurrence read off from a polynomial
  `Q` with `Q(0) ≠ 0` for all integers, and `F(x) = ∑_(n ≥ 0) f(n)xⁿ = P/Q`, then
  `∑_(n ≥ 1) f(−n)xⁿ = −F(1/x)` as rational functions.
- *Stanley's denominator theorem.* For an integer matrix `Φ`, the generating function
  `E(x) = ∑ x^α` over the solutions `α ∈ ℕ^m` of `Φ α = 0`, and the same sum `Ē(x)` over the
  solutions with all coordinates positive, are rational with denominator
  `∏ (1 − x^β)`, the product over the completely fundamental solutions β, and this denominator
  is the least one.
- *Stanley's reciprocity theorem.* If `Φ α = 0` has a solution with all coordinates positive,
  then `Ē(x) = (−1)^d E(1/x)`, where `d` is the dimension of the cone of nonnegative real
  solutions.
- *Ehrhart's theorem and Ehrhart reciprocity.* For a nonempty rational polytope `P` of dimension
  `d`, the number `i(P, n)` of integer points of `nP` is a quasipolynomial in `n` whose
  quasiperiod divides the least common denominator of the vertices; its generating function has a
  pole of order exactly `d + 1` at `1`; and the number of integer points in `n` times the relative
  interior of `P` is `(−1)^d i(P, −n)` for `n ≥ 1`. For integral `P` the quasipolynomial is a
  polynomial of degree `d` whose leading coefficient is the volume of `P` relative to the lattice
  of its affine span.
- *Magic squares.* The number `H_n(r)` of `n × n` matrices over `ℕ` with all row and column sums
  `r` is a polynomial in `r` of degree `(n − 1)²` with `H_n(−n − r) = (−1)^(n−1) H_n(r)`, and the
  symmetric ones are counted by a quasipolynomial of quasiperiod two.

The roadmap starts from the one-variable theory of
[ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) and
[SymbolicMethodAndCombinatorialClasses](../SymbolicMethodAndCombinatorialClasses/README.md),
which own rational series, linear recurrences on `ℕ` and their closed forms, and from the rational
series in several variables of
[HadamardProductsAndDFiniteSeries](../HadamardProductsAndDFiniteSeries/README.md). Tau Ceti's
toric library supplies cones with a lattice, their rays and primitive generators, and fans, on
which the triangulations here are built. The inversion `x ↦ 1/x` and the reciprocity bookkeeping
of Layer 1 are used by the P-partition reciprocity of PPartitionsAndBinomialPosets; the
fundamental-parallelepiped enumeration of Layer 5 is used by the vector-partition counting of
[TensorProductCombinatorics](../TensorProductCombinatorics/README.md); and the magic squares of
Layer 8 are used by the line-sum matrices of
[ExponentialStructuresAndPartitionLattice](../ExponentialStructuresAndPartitionLattice/README.md).

Layer 1 builds the involution `x ↦ 1/x` in one and several variables, sequences on `ℤ`
annihilated at the shift, the exceptional set of a rational series, and Popoviciu's reciprocity.
Layer 2 builds quasipolynomials and their generating functions. Layer 3 builds triangulations of
a cone and the Möbius function of their face posets. Layer 4 builds the solution monoid and
solution cone of an integer system and decomposes the monoid along a triangulation. Layer 5
proves the rationality of the generating functions through simplicial monoids and completely
fundamental elements. Layer 6 proves Stanley's reciprocity theorem and its specializations.
Layer 7 builds rational polytopes and proves the theorems of Ehrhart, Macdonald and Stanley on
their integer points. Layer 8 counts magic squares through the Birkhoff polytope.

## Conventions

- **Rings.** `R` is a commutative ring and `K` a field. Each statement carries the hypotheses its
  proof needs (characteristic zero, roots of unity in `K`); identities between generating
  functions are identities of formal power series with denominators cleared, over every
  commutative ring where they hold, and statements in `K(x)` are made only where a quotient is
  the content.
- **Sequences and the shift.** Sequences are functions `ℕ → R` or `ℤ → R`. The shift `S` is
  `LinearMap.funLeft R R (· + 1)` on either, so `(S f)(n) = f(n + 1)`, and "`p` annihilates `f`"
  means `Polynomial.aeval S p f = 0`. On `ℕ` this is Tau Ceti's
  `LinearRecurrence.isSolution_iff_aeval_charPoly_apply` form. Stanley's recurrence (4.2) of a
  polynomial `Q = ∑_(i ≤ d) Q_i xⁱ` with `d = natDegree Q`, namely
  `∑_i Q_i f(n + d − i) = 0` for all `n`, is annihilation by `Polynomial.reflect d Q`, which is
  `Q.reverse` when `Q(0) ≠ 0`.
- **Generating functions in one variable.** The generating function of `f : ℕ → R` is
  `PowerSeries.mk f`; for `f : ℤ → R` it is that of the restriction to `ℕ`, and
  `F̄ = ∑_(n ≥ 1) f(−n)xⁿ` is `negSeries f`, with constant coefficient `0`. Rationality of a
  series is `Sequences.IsRational` of ClassicalArithmeticCompletion §2.26.
- **Rational functions.** `K(x)` is Mathlib's `RatFunc K`, with `RatFunc.intDegree`. Rational
  functions in the variables `σ` are `FractionRing (MvPolynomial σ K)`. The image of `r` under
  the involution of §1.1 is written `r(1/x)`. The Laurent monomial of `γ : σ →₀ ℤ` is `x^γ`.
- **Vectors and their generating functions.** `ι` is a finite type of coordinates. Vectors are
  functions `α : ι → ℕ` (or `ι → ℤ`, `ι → ℚ`, `ι → ℝ`), so that `Matrix.mulVec` applies. The
  generating function of `G ⊆ (ι → ℕ)` is the `MvPowerSeries ι R` whose coefficient at
  `d : ι →₀ ℕ` is `1` if `Finsupp.equivFunOnFinite d ∈ G` and `0` otherwise; `x^γ` is the
  monomial at `Finsupp.equivFunOnFinite.symm γ`. Rationality in several variables is
  `MvPowerSeries.IsRational` of HadamardProductsAndDFiniteSeries §2.3.
- **Cones.** Cones are Mathlib's `PointedCone ℝ V`; faces are `PointedCone.IsFaceOf`; "pointed"
  in Stanley's sense is `ConvexCone.Salient` (Mathlib's `ConvexCone.Pointed` only says `0 ∈ C`).
  The dimension of a cone is `Module.finrank ℝ (Submodule.span ℝ C)`, a ray is a face of
  dimension `1`, and the rays of a cone are Tau Ceti's `TauCeti.Toric.ToricRay`. Cones carry a
  lattice `i : N →+ V` with `TauCeti.Toric.IsIntegralLattice i`; the standard lattice of
  `ι → ℝ` is `(Int.castAddHom ℝ).compLeft ι`, and its lattice points are vectors `ι → ℤ`. A
  toric cone is `TauCeti.Toric.IsToricCone i σ`.
- **Triangulations.** A triangulation of a cone `C` is a Tau Ceti fan `Φ : TauCeti.Toric.Fan i`
  all of whose cones are simplicial (`PointedCone.IsSimplicial`) and whose support
  `TauCeti.Toric.Fan.support` is `C` (§3.2). No separate triangulation structure is introduced.
- **Polytopes.** Polytopes live in `ι → ℝ`. A polytope is Mathlib's `IsPolytope ℝ P`, the convex
  hull of a finite set (Mathlib `Mathlib/Geometry/Convex/Polytope/Basic.lean`, after the pinned
  Mathlib); at the pin the same predicate is stated in the local form `∃ s : Finset _,
  convexHull ℝ s = P`, and the local form is replaced by Mathlib's when it is available. Its
  vertices are `Set.extremePoints ℝ P`, its relative interior is `intrinsicInterior ℝ P`, and its
  dimension is `Module.finrank ℝ (affineSpan ℝ P).direction`, used only for `P ≠ ∅`.
- **Counts.** Counts are `Nat.card` of subtypes, with finiteness proved, not assumed. The counts
  `i(P, n)`, `ī(P, n)`, `H_n(r)` are defined for every `n ≥ 0`.
- **Möbius functions** are Mathlib's `IncidenceAlgebra.mu ℤ`; graded posets follow
  GradedPosetsAndGeometricLattices §1.1 (Mathlib `GradeBoundedOrder ℕ`).

## Layer 1: the involution `x ↦ 1/x` and reciprocity for linear recurrences (EC1 §4.2)

### 1.1 The involution `x ↦ 1/x`

**One variable.** Define `RatFunc.invX : RatFunc K →ₐ[K] RatFunc K` (written `r ↦ r(1/x)`) as
the lift (`RatFunc.liftAlgHom`) of `Polynomial.aeval X⁻¹`, which is injective because `X⁻¹` is
transcendental (`RatFunc.transcendental_X`, `IsAlgebraic.inv_iff`, `transcendental_iff_injective`).
Prove:
- it is an involution, `X(1/x) = X⁻¹`, and it is therefore an algebra automorphism
  (`RatFunc.invXEquiv`);
- for `P ∈ K[x]` with `natDegree P ≤ d`, `P(1/x) = x^(−d) · Polynomial.reflect d P`;
- the degree is not negated in general: if `P(0) ≠ 0` and `Q(0) ≠ 0`, then
  `intDegree((x^k P/Q)(1/x)) = −k` for `k ∈ ℤ`; that is, the degree of `r(1/x)` is minus the
  order of `r` at `0`.

**Rational series as rational functions.** For `f ∈ K⟦x⟧` with `Sequences.IsRational f`, there is
exactly one `r ∈ K(x)` with the same image in `LaurentSeries K` (ClassicalArithmeticCompletion
§2.26); call it the value `hf.ratFunc` of `f`. Prove `hf.ratFunc = P/Q` whenever `f · Q = P` with
`Q ≠ 0`; that the value is additive and multiplicative on rational series and injective; and
EC1 Lemma 4.2.23: if `f` and `g` are rational, `g ≠ 0` and `f = g h`, then `h` is rational, with
value `f.ratFunc / g.ratFunc`. The value of `f` at `1/x` is `(hf.ratFunc)(1/x)`.

**Polynomial reciprocity** (EC1 Lemma 3.15.11). Over every commutative ring `R`, let
`f ∈ R[m]` with `natDegree f ≤ p`. Then `(∑_(m ≥ 0) f(m)xᵐ)(1 − x)^(p+1) = P` for a polynomial
`P` of degree at most `p` (SymbolicMethodAndCombinatorialClasses §2.3 over a field of
characteristic `0`; over `R` by the same coefficient computation, since `Δ^(p+1) f = 0` as a
polynomial identity over `ℤ`), and

`(∑_(m ≥ 1) f(−m)xᵐ)(1 − x)^(p+1) = (−1)^p · x · Polynomial.reflect p P`.

Over a field this says `∑_(m ≥ 1) f(−m)xᵐ = −F(1/x)` as rational functions, with
`F = ∑_(m ≥ 0) f(m)xᵐ`.

**Several variables.** For a type `σ` of variables define
`invVars : FractionRing (MvPolynomial σ K) →ₐ[K] FractionRing (MvPolynomial σ K)`, `x_i ↦ x_i⁻¹`,
through `IsFractionRing.liftAlgHom`, after proving that `MvPolynomial.aeval (fun i ↦ x_i⁻¹)` is
injective (for `P ≠ 0` and `n` dominating the exponents of `P`, `x^n · P(1/x)` is a nonzero
polynomial). Prove:
- `invVars` is an involution, `invVars (x^γ) = x^(−γ)` for the Laurent monomial `x^γ`,
  `γ : σ →₀ ℤ`, and `invVars (1 − x^β) = −x^(−β)(1 − x^β)` for `β : σ →₀ ℕ`; hence
  `invVars (∏_(k ∈ T)(1 − x^(β_k))) = (−1)^#T · x^(−∑ β_k) · ∏_(k ∈ T)(1 − x^(β_k))`;
- for `σ = Unit` it corresponds to `RatFunc.invX` under the isomorphism of
  `FractionRing (MvPolynomial Unit K)` with `RatFunc K` induced by `MvPolynomial.uniqueAlgEquiv`.

**Rational series in several variables as rational functions.** For
`F` with `MvPowerSeries.IsRational F` (HadamardProductsAndDFiniteSeries §2.3), the quotient
`P/Q` does not depend on the presentation `Q · F = P`, `Q ≠ 0`, since
`MvPolynomial σ K → MvPowerSeries σ K` is injective; call it the value `hF.frac`. Prove that the
value is additive and multiplicative, that the value of a polynomial is itself, and that a
finite family of rational series with pairwise disjoint supports has as value of its sum the sum
of the values. The value of `F` at `1/x` is `invVars hF.frac`.

*Source:* EC1 §4.2, p. 541 (the substitution `x ↦ 1/x`), Lemma 4.2.23, §3.15.3 and Lemma
3.15.11; Axiom `RationalSeries/Reciprocity.lean`, `PPartition/Reciprocity.lean`.

*Needs:* ClassicalArithmeticCompletion §2.26; SymbolicMethodAndCombinatorialClasses §2.3;
HadamardProductsAndDFiniteSeries §§2.1, 2.3; Mathlib `RatFunc.liftAlgHom`,
`RatFunc.transcendental_X`, `RatFunc.intDegree`, `RatFunc.coe_coe`, `Polynomial.reflect`,
`IsFractionRing.liftAlgHom`, `MvPolynomial.uniqueAlgEquiv`, `LaurentSeries`.

*Suggested form:* `invX`, `invX_algebraMap_eq`, `intDegree_invX`,
`Sequences.IsRational.ratFunc`, `negSeries_eval_mul_one_sub_X_pow`, `invVars`,
`invVars_one_sub_monomial`, `MvPowerSeries.IsRational.frac` in `Suggested.lean`.

**Checks.**

- `(1/(1 − x))(1/x) = −x/(1 − x)`: `intDegree` goes from `−1` to `0`, not to `1`, so a "degree
  is negated" lemma is false; `X(1/x) = X⁻¹` has `intDegree −1 = −ord₀(X)`.
- `f(m) = m`, `p = 1`: `P = x`, `∑_(m ≥ 1) f(−m)xᵐ = −x/(1 − x)²`, and
  `(−1)¹ · x · reflect 1 x = −x`. `f(m) = m²`, `p = 2`: `P = x + x²` and
  `(−1)² · x · reflect 2 (x + x²) = x + x²`, as `∑ (−m)² xᵐ = ∑ m² xᵐ`.
- `invVars (1/(1 − x₁x₂)) = −x₁x₂/(1 − x₁x₂)`.
- Non-example: the substitution `x ↦ 1/x` does not act on `K⟦x⟧`: `1/(1 − x)` expands as
  `∑ xⁿ` in `K((x))` and as `−∑_(n ≥ 1) x⁻ⁿ` in `K((x⁻¹))`, and the second is not a Laurent
  series in `x`; the involution is defined on `K(x)` only, and reaches series through their
  values.

### 1.2 Shift-annihilated sequences on `ℕ` and `ℤ`

Over a commutative ring `R`, prove:
- for monic `p`, `p` annihilates `f : ℕ → R` iff `(LinearRecurrence.ofMonic p).IsSolution f`
  (ClassicalArithmeticCompletion §2.27 and Tau Ceti
  `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`);
- restriction from `ℤ` to `ℕ` commutes with the shift, so it maps sequences on `ℤ` annihilated
  by `p` to sequences on `ℕ` annihilated by `p`;
- **unique extension:** if `p.coeff 0` is a unit, restriction is a bijection from the sequences
  on `ℤ` annihilated by `p` onto those on `ℕ` (the values at negative integers are determined
  downwards by solving for the lowest term). For Stanley's recurrence (4.2) of `Q`, the
  hypothesis is that the leading coefficient of `Q` is a unit;
- **exponential polynomials on `ℤ`:** for a finite set `s` of units `θ` and `P : Rˣ → R[X]` with
  `deg P_θ < rootMultiplicity θ p`, the function `n ↦ ∑_(θ ∈ s) P_θ(n) θⁿ` on `ℤ` (`θⁿ` the power
  in `Rˣ`) is annihilated by `p`. Hence, over a field of characteristic `0`, the ℤ-extension of a
  solution of (4.2) of `Q = ∏ (1 − γᵢx)^(dᵢ)` is given on all of `ℤ` by the closed form of
  SymbolicMethodAndCombinatorialClasses §2.2.

*Source:* EC1 §4.2, p. 540; Axiom `RationalSeries/RecurrenceIntExtension.lean`.

*Needs:* ClassicalArithmeticCompletion §2.27; SymbolicMethodAndCombinatorialClasses §2.2; Tau Ceti
`LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `LinearRecurrence.isSolution_eval_mul_pow`;
Mathlib `LinearMap.funLeft`, `Polynomial.aeval`, `Polynomial.reflect`,
`Polynomial.rootMultiplicity`.

*Suggested form:* `existsUnique_int_extension` and `aeval_shiftInt_sum_eval_mul_zpow` in
`Suggested.lean`.

**Checks.**

- The Fibonacci numbers, annihilated by `X² − X − 1` (constant coefficient `−1`), extend uniquely
  to `ℤ`, with `F(−n) = (−1)^(n+1) F(n)`.
- Non-example for the unit hypothesis: `p = X` annihilates `δ₀` on `ℕ` (`δ₀(n + 1) = 0`), but the
  only sequence on `ℤ` annihilated by `X` is `0`, so `δ₀` has no extension.

### 1.3 The exceptional set and minimal recurrences

Over a field `K`, let `Q(0) ≠ 0`, `f : ℕ → K` and `(∑ f(n)xⁿ) · Q = P`.
- **Coefficient recurrence** (4.8): for `Q = 1 + α₁x + ⋯ + α_d x^d` and `P = ∑ βₙxⁿ`,
  `f(n) = −∑_(1 ≤ i ≤ min(n, d)) αᵢ f(n − i) + βₙ` for every `n`.
- **Exceptional correction.** Let `L` be the quotient of `P` by `Q` in `K[x]` (`EuclideanDomain`
  division) and `f₁ = −L`, read as the finitely supported sequence of its coefficients; its
  support is the exceptional set `E_f`. EC1 Prop 4.2.2: for a finitely supported sequence `f₁'` (a polynomial), there is `R` with
  `deg R < deg Q` and `(∑ (f + f₁')(n)xⁿ) · Q = R` iff `f₁' = f₁`; `E_f ≠ ∅` iff
  `deg P ≥ deg Q`; and then (i) `max E_f = deg P − deg Q`; (ii) `max E_f` is the largest `n` at
  which (4.2) fails; (iii) for `K` of characteristic `0` and `Q = ∏ (1 − γᵢx)^(dᵢ)` with distinct
  nonzero `γᵢ`, there are unique polynomials `Pᵢ` with `f(n) = ∑ Pᵢ(n)γᵢⁿ` for all large `n`, and
  `max E_f` is the largest `n` at which this fails.
- **Minimal recurrences** (EC1 Cor 4.2.1). Let `Q(0) = 1` and `deg P < deg Q = d ≥ 1`. Then
  `IsCoprime P Q` iff the minimal polynomial of `f` (ClassicalArithmeticCompletion §2.1) is
  `Q.reverse`, that is, iff `f` satisfies no recurrence
  `f(n + c) + β₁f(n + c − 1) + ⋯ + β_c f(n) = 0` with `c < d`. If moreover `K` has characteristic
  `0` and `Q = ∏ (1 − γᵢx)^(mᵢ)` with distinct nonzero `γᵢ`, these hold iff, in the closed form
  `f(n) = ∑ Pᵢ(n)γᵢⁿ` of SymbolicMethodAndCombinatorialClasses §2.2, `deg Pᵢ = mᵢ − 1` for
  every `i`.

*Source:* EC1 Cor 4.2.1, Prop 4.2.2, (4.8), pp. 539–540; Axiom
`RationalSeries/ExceptionalSet.lean`, `RationalSeries/MinimalRecurrence.lean`.

*Needs:* §1.2; ClassicalArithmeticCompletion §2.1; SymbolicMethodAndCombinatorialClasses
§§2.1–2.2; Tau Ceti `TauCeti.sum_eval_mul_pow_eq_iff`; Mathlib `PowerSeries.coeff_mul`,
`EuclideanDomain.div_add_mod`, `Polynomial.toFinsupp`.

*Suggested form:* `exceptionalCorrection` and
`exists_degree_lt_iff_eq_exceptionalCorrection` in `Suggested.lean`.

**Checks.**

- `(1 + x²)/(1 − x − x²) = 1 + x + 3x² + 4x³ + 7x⁴ + ⋯`: `L = −1`, `E_f = {0}` with `f₁(0) = 1`,
  `max E_f = 0 = 2 − 2`, (4.2) fails exactly at `n = 0` (`f(2) − f(1) − f(0) = 1`), and the
  corrected sequence `2, 1, 3, 4, 7, …` is the Lucas sequence `(2 − x)/(1 − x − x²)`.
- Witness for Cor 4.2.1: `x/(1 − x)²` (`f(n) = n`) is coprime and `f` has minimal polynomial
  `(X − 1)²`, with `P₁ = n` of degree `1 = m₁ − 1`; `(1 − x)/(1 − x)²` is not coprime, `f ≡ 1`
  has minimal polynomial `X − 1`, and `P₁ = 1` has degree `0 < 1`.

### 1.4 Popoviciu's reciprocity

Let `f : ℤ → R` satisfy Stanley's recurrence (4.2) of `Q` on all of `ℤ`, `d = natDegree Q`, and
`(∑_(n ≥ 0) f(n)xⁿ) · Q = P`.
- **Cleared form**, over every commutative ring:
  `negSeries f · reflect d Q = −reflect d P`.
- **EC1 Prop 4.2.3**, over a field with `Q(0) ≠ 0`: both `F = ∑_(n ≥ 0) f(n)xⁿ` and
  `F̄ = negSeries f` are rational, and `F̄.ratFunc = −(F.ratFunc)(1/x)`.
- **EC1 Cor 4.2.4**, over a field, `Q(0) = 1`, `f ≠ 0`, `P = ∑ βⱼxʲ`: (i) the trailing degree
  `r = natTrailingDegree P` is the least `n ≥ 0` with `f(n) ≠ 0`, and `f(r) = β_r`; (ii)
  `s = natDegree Q − natDegree P` is the least `n ≥ 1` with `f(−n) ≠ 0`, and
  `f(−s) = −α_d⁻¹ β_(d−s)` for the leading coefficient `α_d` of `Q`; (iii) for `ε = ±1`,
  `F = ε x^(r−s) F(1/x)` in `K(x)` iff `f(n) = −ε f(−n + r − s)` for all `n ∈ ℤ`.

By §1.2 the hypothesis on `f` holds for the unique ℤ-extension of any solution on `ℕ` of (4.2)
of `Q` when the leading coefficient of `Q` is a unit, that is, whenever
`deg P < deg Q` and `Q(0) = 1` over a field (SymbolicMethodAndCombinatorialClasses §2.1).

*Source:* EC1 Prop 4.2.3, Cor 4.2.4, pp. 541–542; Axiom `RationalSeries/Reciprocity.lean`,
`RationalSeries/RecurrenceSymmetry.lean`.

*Needs:* §§1.1–1.2; ClassicalArithmeticCompletion §2.26; SymbolicMethodAndCombinatorialClasses
§2.1; Mathlib `Polynomial.reflect`, `Polynomial.natTrailingDegree`, `PowerSeries.coeff_mul`.

*Suggested form:* `negSeries_mul_reflect` and `ratFunc_negSeries` in `Suggested.lean`.

**Checks.**

- `f(n) = n`: `F = x/(1 − x)²`, `F̄ = ∑_(n ≥ 1) (−n)xⁿ = −x/(1 − x)²`, and
  `−F(1/x) = −x/(1 − x)²`.
- `f(n) = C(n + 2, 2)`, `Q = (1 − x)³`, `P = 1`: `r = 0`, `f(−1) = f(−2) = 0`, `f(−3) = 1`, so
  `s = 3`, and `f(−3) = −(−1)⁻¹ · 1`; `F = −x^(−3) F(1/x)`, and correspondingly
  `f(n) = f(−n − 3)`.
- The polynomial reciprocity of §1.1 is the case `Q = (1 − x)^(p+1)`: `reflect (p + 1) Q =
  (−1)^(p+1)(1 − x)^(p+1)` and `reflect (p + 1) P = x · reflect p P` for `deg P ≤ p`.

### Dependencies

ClassicalArithmeticCompletion §§2.1, 2.26, 2.27; SymbolicMethodAndCombinatorialClasses §§2.1–2.3;
HadamardProductsAndDFiniteSeries §§2.1, 2.3; Tau Ceti's linear-recurrence closed forms.

## Layer 2: quasipolynomials (EC1 §4.4)

### 2.1 Quasipolynomials

For a commutative ring `R` and `N ≥ 1` (`[NeZero N]`), define the subalgebra
`quasipolynomials R N` of `ℤ → R` of the functions `g` for which there are constituents
`c : ZMod N → R[X]` with `g n = (c n).eval n` for all `n ∈ ℤ`, the residue of `n` read in
`ZMod N`. A function is a quasipolynomial (`IsQuasipolynomial`) if it lies in
`quasipolynomials R N` for some `N ≥ 1`; on `ℕ`, a quasipolynomial is the restriction of one on
`ℤ`, equivalently a function with constituents evaluated at `n mod N`. Prove:
- `N ∣ M` implies `quasipolynomials R N ≤ quasipolynomials R M`, with constituents pulled back
  along `ZMod.castHom`; hence the quasipolynomials of all quasiperiods form a subalgebra, the
  sum and product of quasiperiods `N` and `M` having quasiperiod `lcm N M`;
- quasiperiod `1` is exactly the polynomial functions;
- the periodic-coefficient form: `g ∈ quasipolynomials R N` iff `g(n) = ∑_(j ≤ e) aⱼ(n) nʲ` with
  each `aⱼ : ℤ → R` periodic of period `N`;
- over a domain of characteristic `0`: the constituents are unique
  (`Polynomial.eq_of_infinite_eval_eq` on each residue class); the restriction to `ℕ` is
  injective on quasipolynomials, so a quasipolynomial on `ℕ` has a unique extension to `ℤ` of the
  same quasiperiod; and the degree, the supremum in `WithBot ℕ` of the degrees of the
  constituents, does not depend on the quasiperiod, is `⊥` exactly for `0`, and is the largest
  `j` for which `aⱼ` is not identically zero in the periodic-coefficient form;
- under a ring homomorphism `R → S` quasipolynomials map to quasipolynomials of the same
  quasiperiod; and `n ↦ g(n + k)`, `n ↦ g(−n)` and `n ↦ g(kn)` (`k ∈ ℤ`) are quasipolynomials
  with quasiperiod `N`.

*Source:* EC1 §4.4, p. 546; Axiom `RationalSeries/Quasipolynomial.lean`.

*Needs:* Mathlib `ZMod`, `ZMod.castHom`, `Subalgebra`, `Polynomial.eq_of_infinite_eval_eq`.

*Suggested form:* `quasipolynomials`, `IsQuasipolynomial`, `quasipolynomials_mono`,
`quasipolynomials.constituent_unique` in `Suggested.lean`.

**Checks.**

- `n ↦ n mod 2` (values in `ℚ`) has quasiperiod `2`, with constituents `0` and `1`, and is not a
  polynomial function.
- `n ↦ ⌊n/2⌋ + 1` has constituents `n/2 + 1` at `0` and `(n + 1)/2` at `1`, degree `1`.
- Non-example: `n ↦ [n is a perfect square]` is not a quasipolynomial: it is bounded, so every
  constituent would be constant and the function periodic.
- Non-example for the index set: with constituents indexed by `ZMod 0 = ℤ` every function would
  qualify, which is why `N ≥ 1` is part of the definition.

### 2.2 Generating functions of quasipolynomials

Over a field `K` of characteristic `0`:
- **The denominator `(1 − x^N)^(d+1)`** (EC1 (4.4.8)): `f : ℕ → K` has quasiperiod `N` and
  degree at most `d` iff `(∑ f(n)xⁿ)(1 − x^N)^(d+1) = P` with `deg P < N(d + 1)`.
- **Products of such denominators:** if `(∑ f(n)xⁿ) · ∏_(j ∈ J)(1 − x^(N_j)) = P` with
  `deg P < ∑ N_j` and all `N_j ≥ 1`, then `f` is a quasipolynomial of quasiperiod
  `lcm_j N_j` and degree at most `#J − 1`.
- **EC1 Prop 4.4.1**, when `X^N − 1` splits in `K`: for `f : ℕ → K` the following are
  equivalent: `f` has quasiperiod `N`; `∑ f(n)xⁿ = P/Q` with `Q(0) ≠ 0`, `deg P < deg Q` and every
  root of `Q` an `N`-th root of unity; `f(n) = ∑_(γ ∈ nthRootsFinset N 1) P_γ(n)γⁿ` for
  polynomials `P_γ`. Moreover, for coprime `P, Q` as in the second condition and `P_γ` as in the
  third, the multiplicity of `γ⁻¹` as a root of `Q` is `0` if `P_γ = 0` and `deg P_γ + 1`
  otherwise.
- **Reciprocity for quasipolynomials:** the extension to `ℤ` of a quasipolynomial of quasiperiod
  `N` and degree at most `d` is annihilated by `(X^N − 1)^(d+1)` on all of `ℤ`; so §1.4 applies,
  and `∑_(n ≥ 1) f(−n)xⁿ = −F(1/x)` with `F = ∑_(n ≥ 0) f(n)xⁿ`.

*Source:* EC1 §4.4, Prop 4.4.1, p. 546; Axiom `RationalSeries/Quasipolynomial.lean`,
`RationalSeries/QuasipolynomialDenominator.lean`.

*Needs:* §§1.2, 1.4, 2.1; SymbolicMethodAndCombinatorialClasses §§2.1–2.2; Tau Ceti
`LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow`, `TauCeti.sum_eval_mul_pow_eq_iff`;
Mathlib `Polynomial.nthRootsFinset`, `Polynomial.rootMultiplicity`, `IsCoprime`.

*Suggested form:* `exists_quasipolynomial_iff` in `Suggested.lean`.

**Checks.**

- `∑ (⌊n/2⌋ + 1)xⁿ = 1/((1 − x)(1 − x²))`, and `⌊n/2⌋ + 1 = n/2 + 3/4 + (−1)ⁿ/4`: the
  constituent at `γ = −1` is the constant `1/4`, of degree `0`, matching the simple root `−1` of
  `(1 − x)(1 − x²)`; the root `1` has multiplicity `2` and `P_1 = n/2 + 3/4` has degree `1`.
- The bound `deg P < N(d + 1)` is needed: `(1 + x²)/(1 − x²)` has coefficients `1, 0, 2, 0, 2, …`,
  which differ from the quasipolynomial `1 + (−1)ⁿ` at `n = 0`.

### Dependencies

Layer 1; SymbolicMethodAndCombinatorialClasses §§2.1–2.2; Tau Ceti's linear-recurrence closed
forms.

## Layer 3: cones and triangulations (EC1 §4.5)

### 3.1 Cones with a lattice

Faces of cones (`PointedCone.IsFaceOf`, `PointedCone.Face`), simplicial cones and their faces
(Tau Ceti `Geometry/Convex/Cone/Face/Simplicial.lean`, `PointedCone.faceOrderIsoSet`), faces of
finitely generated cones as zero sets of nonnegative functionals (Tau Ceti
`PointedCone.IsFaceOf.exists_nonneg_linear_inf_ker`), the rays of a toric cone and their primitive
generators, which span it (Tau Ceti `TauCeti.Toric.primitiveGenerator`,
`TauCeti.Toric.IsToricCone.hull_primitiveGenerator`), and the lattice points of a cone
(Tau Ceti `PointedCone.latticePoints`) are available. Prove the remaining facts the layer uses:
- the standard lattice `(Int.castAddHom ℝ).compLeft ι` of `ι → ℝ` is an integral lattice
  (`TauCeti.Toric.isIntegralLattice_of_basis` with the standard bases);
- a cone `{x : x ≥ 0, A x = 0}` (or more generally `{x : ℓ_k(x) ≥ 0 for all k}`) cut out by
  finitely many functionals with integer coefficients is lattice-rational for the standard
  lattice (Tau Ceti `TauCeti.Toric.IsIntegralLattice.isLatticeRational_iff_exists_dual_image`),
  and toric when it is salient;
- a face of a finite-dimensional cone with the same dimension is the cone itself;
- the boundary `∂C` of a finitely generated cone, defined as the union of its facets (faces of
  dimension `dim C − 1` when `dim C ≥ 1`; the zero cone has none, so `∂0 = ∅`), is the union of
  its proper faces, and a point of `C` lies in `∂C` iff some proper face contains it; the
  complement `C ∖ ∂C` is the relative interior of `C` (`intrinsicInterior ℝ C`);
- a toric cone has finitely many rays, and is simplicial iff its primitive generators are
  linearly independent; its faces are then the cones spanned by subsets of them.

*Source:* EC1 §4.5, pp. 549–550; Axiom `Polyhedral/PointedCone.lean`.

*Needs:* Tau Ceti `TauCeti.Toric.isIntegralLattice_of_basis`,
`TauCeti.Toric.IsIntegralLattice.isLatticeRational_iff_exists_dual_image`,
`TauCeti.Toric.primitiveGenerator`, `TauCeti.Toric.IsToricCone.hull_primitiveGenerator`,
`PointedCone.faceOrderIsoSet`, `PointedCone.IsFaceOf.exists_nonneg_linear_inf_ker`,
`PointedCone.latticePoints`; Mathlib `PointedCone.IsFaceOf`, `PointedCone.IsSimplicial`, `ConvexCone.Salient`,
`intrinsicInterior`.

*Suggested form:* `isIntegralLattice_intCast` in `Suggested.lean`.

**Checks.**

- The quadrant `ℝ²_(≥ 0)` has four faces and two rays; its boundary is the union of the two axes
  and contains the zero cone.
- The cone over the unit square, spanned by `(0,0,1), (1,0,1), (0,1,1), (1,1,1)`, has four rays
  and four facets in dimension three and is not simplicial.
- Non-example: Mathlib's `ConvexCone.Pointed` holds for the half-plane `{x₂ ≥ 0}`, which is not
  pointed in Stanley's sense (not salient).

### 3.2 Triangulations

For a lattice `i` with `TauCeti.Toric.IsIntegralLattice i`, a fan `Φ : TauCeti.Toric.Fan i` is a
triangulation of a cone `C` (`Fan.IsTriangulation Φ C`) if every cone of `Φ` is simplicial and
`Φ.support = C`. Prove, for a triangulation of a toric cone `C`:
- every point of `C` lies in a unique cone of `Φ` minimal for inclusion (its carrier), and it is
  the cone in whose relative interior the point lies; the relative interiors of the cones of `Φ`
  partition `C`;
- `σ ≤ τ` for cones of `Φ` implies `σ.IsFaceOf τ`;
- every cone of `Φ` maximal for inclusion has dimension `dim C` (purity);
- every ray of `C` is a cone of `Φ`.
Prove **EC1 Lemma 4.5.1**: every toric cone `C` has a triangulation whose rays (cones of
dimension `1`) are exactly the rays of `C`. Route: the pulling triangulation; order the rays of
`C`, and triangulate recursively the facets not containing the first ray `ρ`, coning each of
their cones with `ρ`; the faces through `ρ` are triangulated compatibly because the construction
on a face uses the restriction of the same order.

*Source:* EC1 §4.5, pp. 550–551, Lemma 4.5.1; Axiom `Polyhedral/PointedCone.lean`,
`Polyhedral/TriangulationPoset.lean`.

*Needs:* §3.1; Tau Ceti `TauCeti.Toric.Fan`, `TauCeti.Toric.Fan.support`,
`TauCeti.Toric.Fan.inf_mem`, `TauCeti.Toric.Fan.ofCones`, `TauCeti.Toric.Fan.exists_cone_rays_eq`.

*Suggested form:* `Fan.IsTriangulation` and `exists_isTriangulation` in `Suggested.lean`.

**Checks.**

- The cone over the unit square has exactly two triangulations without new rays, one for each
  diagonal; each has `1 + 4 + 5 + 2 = 12` cones.
- Non-example: the four maximal cones of the two triangulations together, with their faces, do
  not form a fan: a maximal cone of one triangulation meets a maximal cone of the other in a
  three-dimensional cone that is a face of neither.

### 3.3 The face poset of a triangulation

For a triangulation `Φ` of a toric cone `C` of dimension `d`, let `Γ̂ = WithTop Φ.cones`, ordered
by inclusion with a top `1̂` adjoined; it is finite, hence locally finite. A cone `σ` of `Φ` is a
boundary cone if `σ ⊆ ∂C`, and an interior cone otherwise. Prove (EC1 Lemma 4.5.2):
- (a) `Γ̂` is graded of rank `d + 1`, with grade `dim σ` on `Φ` and `d + 1` at `1̂`
  (`GradeBoundedOrder ℕ`); every maximal chain has `d + 2` elements;
- (b) `μ(σ, τ) = (−1)^(dim τ − dim σ)` for `σ ≤ τ` in `Φ`, the interval `[σ, τ]` being boolean;
- the Euler relations: `∑_(τ ∈ Φ, σ ≤ τ) (−1)^(dim τ)` is `(−1)^d` for an interior cone `σ` and
  `0` for a boundary cone;
- (c) `μ(σ, 1̂) = (−1)^(d − dim σ + 1)` for an interior cone `σ`;
- (d) `μ(σ, 1̂) = 0` for a boundary cone `σ`.

Route for the Euler relations: fix a vector `q` in the relative interior of `C` off the spans of
all cones of dimension `< d`; for each cone `π ⊇ σ` exactly one maximal cone `τ ⊇ π` meets the
direction `q` modulo the span of `π` when `q ∈ C + span π`, and none otherwise; summing over `π`
with signs gives the relation, and `C + span σ = span C` exactly for interior `σ`.

*Source:* EC1 Lemma 4.5.2, p. 551; Axiom `Polyhedral/TriangulationPoset.lean`.

*Needs:* §3.2; GradedPosetsAndGeometricLattices §1.1; MobiusFunctionsOfLattices §§1.1–1.2; Tau Ceti
`IncidenceAlgebra.mu_map`; Mathlib `IncidenceAlgebra.mu`, `WithTop`, `GradeBoundedOrder`.

*Suggested form:* `mu_coe_coe` in `Suggested.lean`.

**Checks.**

- The quadrant with its four faces: `μ(C, 1̂) = −1 = (−1)^(2 − 2 + 1)`, and the two rays and the
  zero cone are boundary cones with `μ = 0`.
- The square cone with a diagonal (`d = 3`): the diagonal is an interior cone,
  `∑_(τ ⊇ diag) (−1)^(dim τ) = 1 − 2 = −1 = (−1)³` and `μ(diag, 1̂) = 1`; the zero cone is a
  boundary cone, `1 − 4 + 5 − 2 = 0` and `μ(0, 1̂) = 0`.

### Dependencies

Tau Ceti's cones, rays, primitive generators and fans; GradedPosetsAndGeometricLattices §1.1;
MobiusFunctionsOfLattices §§1.1–1.2. No earlier layer.

## Layer 4: linear homogeneous Diophantine systems (EC1 §4.5)

### 4.1 The solution monoid and the solution cone

Let `Φ : Matrix κ ι ℤ` with finite `κ`, `ι`. Define the monoid `E_Φ = {α : ι → ℕ | Φ α = 0}` as
an `AddSubmonoid (ι → ℕ)`, the positive solutions `Ē_Φ = {α ∈ E_Φ | αᵢ > 0 for all i}`, and the
solution cone `C_Φ = {x : ι → ℝ | x ≥ 0, Φ x = 0}` as a `PointedCone ℝ (ι → ℝ)`; `E_Φ` is
positive if `Ē_Φ ≠ ∅`. Prove:
- `C_Φ` is a toric cone for the standard lattice (§3.1; salient because `x ≥ 0` and `−x ≥ 0`
  force `x = 0`), and `E_Φ` is its set of lattice points with nonnegative coordinates:
  `α ∈ E_Φ` iff the image of `α` lies in `C_Φ`;
- `E_Φ` is saturated (`AddSubmonoid.NSMulSaturated`) and finitely generated;
- if `E_Φ` is not positive, some coordinate vanishes on all of `E_Φ`;
- if `E_Φ` is positive, `dim C_Φ = #ι − rank Φ` (rank over `ℚ`), and `∂C_Φ` is the set of points
  of `C_Φ` with a zero coordinate;
- the faces of `C_Φ` correspond to the supports: `F ↦ ⋃_(x ∈ F) supp x` is an order isomorphism
  from the faces of `C_Φ` onto `{supp α | α ∈ E_Φ}` ordered by inclusion;
- **inequalities by slack variables:** for `Ψ : Matrix λ ι ℤ`, the map `(α, γ) ↦ α` is a
  bijection from the solution monoid of the block matrix `[[Φ, 0], [Ψ, −1]]` (columns `ι ⊕ λ`,
  `Matrix.fromBlocks`) onto `{α : ι → ℕ | Φ α = 0, Ψ α ≥ 0}`.
Define the generating function `genFun R G ∈ MvPowerSeries ι R` of `G ⊆ (ι → ℕ)` as in the
Conventions, and write `E(x)`, `Ē(x)` for those of `E_Φ`, `Ē_Φ`.

*Source:* EC1 §4.5, pp. 548–551; Axiom `Polyhedral/SolutionMonoid.lean`.

*Needs:* §3.1; Mathlib `Matrix.mulVec`, `Matrix.rank`, `Matrix.fromBlocks`,
`AddSubmonoid.NSMulSaturated`, `Finsupp.equivFunOnFinite`, `MvPowerSeries`.

*Suggested form:* `solutionMonoid`, `positiveSolutions`, `solutionCone`,
`isToricCone_solutionCone`, `genFun`, `finrank_span_solutionCone` in `Suggested.lean`.

**Checks.**

- `Φ = (1, −1)`: `E = {(a, a)}`, positive, `dim C = 1 = 2 − 1`, `E(x) = 1/(1 − x₁x₂)`.
- `Φ = (1, 1)`: `E = {0}`, not positive, and both coordinates vanish on `E`.
- The empty system on `ι = Fin m`: `C` is the orthant, `E = ℕ^m`, `Ē = (ℕ_(> 0))^m`.

### 4.2 The lattice-point decomposition

For a triangulation `Φ'` of `C_Φ` and a cone `σ` of `Φ'`, let `E_σ` be the vectors of `E_Φ`
whose image lies in `σ` (a submonoid), and `Ē_σ` those lying in no cone of `Φ'` strictly
contained in `σ`. Prove:
- `E_Φ` is the disjoint union of the `Ē_σ`, `σ ∈ Φ'`, and `E_σ` is the disjoint union of the
  `Ē_τ` for `τ ≤ σ` (§3.2);
- if `E_Φ` is positive, `Ē_Φ` is the disjoint union of the `Ē_σ` over the interior cones `σ`;
- the generating function of a finite disjoint union is the sum of the generating functions;
- **EC1 Lemma 4.5.4**, over every commutative ring: (4.17)
  `E(x) = −∑_(σ ∈ Φ') μ(σ, 1̂) E_σ(x)`, and, for `E_Φ` positive, (4.18)
  `Ē(x) = ∑_(σ interior) Ē_σ(x)`.

*Source:* EC1 Lemma 4.5.4, pp. 551–552; Axiom `Polyhedral/TriangulationDecomposition.lean`.

*Needs:* §§3.2–3.3, 4.1; Mathlib `IncidenceAlgebra.sum_Icc_mu_left`.

**Checks.**

- The empty system on `Fin 2` with the four faces of the quadrant: `μ(C, 1̂) = −1` and the other
  three cones are boundary cones, so (4.17) reads `E = E_C` and (4.18) reads `Ē = Ē_C`.
- `Φ = (1, 1, −1, −1)` (`a + b = c + d`): `C_Φ` is the non-simplicial cone with the four rays
  `e_a + e_c, e_a + e_d, e_b + e_c, e_b + e_d`; a triangulation has two maximal cones, and (4.17)
  subtracts the generating function of the lattice points of their common two-dimensional face.

### Dependencies

Layer 3; Mathlib's matrices and power series.

## Layer 5: simplicial monoids and rationality (EC1 §4.5)

### 5.1 Simplicial monoids and fundamental parallelepipeds

For a finite family `α : κ → (ι → ℕ)` define the simplicial monoid
`M(α) = {γ | n γ = ∑ c_k α_k for some n ≥ 1, c : κ → ℕ}`, its interior `M̄(α)` (all `c_k ≥ 1`),
and the parallelepipeds `D(α) = {γ | γ = ∑ b_k α_k, 0 ≤ b_k < 1}` and
`D̄(α) = {γ | γ = ∑ b_k α_k, 0 < b_k ≤ 1}` (coefficients in `ℚ`). The family is a family of
quasigenerators of `F ⊆ (ι → ℕ)` if the `α_k` are linearly independent over `ℚ` and `F = M(α)`.
Prove:
- `D(α)` and `D̄(α)` are finite, for every finite family;
- quasigenerators of `F` are unique up to reindexing and positive rational rescaling, and `M̄(α)`
  depends only on `F`;
- **EC1 Lemma 4.5.6:** for a triangulation of `C_Φ` and a cone `σ` of it, `E_σ` is a simplicial
  monoid, any family of nonzero lattice points, one on each ray of `σ`, is a family of
  quasigenerators (for instance the primitive generators), and the interior is `Ē_σ`;
- **EC1 Lemma 4.5.7:** for quasigenerators, `(β, a) ↦ β + ∑ a_k α_k` is a bijection
  `D(α) × (κ → ℕ) ≃ M(α)` and `D̄(α) × (κ → ℕ) ≃ M̄(α)`;
- **EC1 Cor 4.5.8**, over every commutative ring, denominators cleared: (4.24)
  `M(α)(x) · ∏_k (1 − x^(α_k)) = ∑_(β ∈ D(α)) x^β`, and (4.25) the same for `M̄(α)` and `D̄(α)`;
- **EC1 Lemma 4.5.12**, for every finite family (no independence needed):
  `D̄(α) = {∑_k α_k − β | β ∈ D(α)}`.

This section is the fundamental-parallelepiped enumeration of simplicial lattice cones; for a
unimodular family `D(α) = {0}`.

*Source:* EC1 Lemmas 4.5.6, 4.5.7, Cor 4.5.8, Lemma 4.5.12, pp. 553–557; Axiom
`Polyhedral/SimplicialMonoid.lean`.

*Needs:* §§4.1–4.2; Mathlib `LinearIndependent`, `MvPowerSeries`.

*Suggested form:* `simplicialMonoid`, `simplicialInterior`, `parallelepiped`,
`parallelepipedBar`, `genFun_simplicialMonoid_mul_prod`, `parallelepipedBar_eq_image` in
`Suggested.lean`.

**Checks.**

- The unit vectors of `ℕ^ι` are quasigenerators of `ℕ^ι`, with `D = {0}` and `D̄ = {𝟙}`.
- `α = ((1, 1))` in `ℕ²`: `D = {0}` and `M(α)(x) = 1/(1 − x₁x₂)`.
- `α = ((2, 0), (0, 1))`: `M(α) = ℕ²` (rescaling is allowed), `D = {(0,0), (1,0)}`,
  `ℕ²(x)(1 − x₁²)(1 − x₂) = 1 + x₁`, and `D̄ = {(2,1), (1,1)} = (2,1) − D`.
- Non-example: `((1, 0), (1, 0))` is linearly dependent, so it is not a family of quasigenerators,
  although `M` of it is the monoid `ℕ × 0`.

### 5.2 Completely fundamental elements and the denominator theorem

For an additive monoid `M` and `F ⊆ M`, `β` is completely fundamental in `F` if `β ∈ F`,
`β ≠ 0`, and whenever `nβ = a + a'` with `n ≥ 1` and `a, a' ∈ F`, then `a = iβ` and
`a' = (n − i)β` for some `0 ≤ i ≤ n`; `CF(F)` is their set. Prove:
- **EC1 Prop 4.5.10** (with `n > 1`): `CF(E_Φ)` is each of: the `β ∈ E_Φ ∖ 0` of minimal support
  among nonzero elements and not of the form `nβ'` with `n > 1`, `β' ∈ E_Φ`; the `β ∈ E_Φ` lying on
  a ray of `C_Φ` and not of that form; the primitive generators of the rays of `C_Φ`
  (`TauCeti.Toric.primitiveGenerator`, whose coordinates are nonnegative); and
  `⋃_σ CF(E_σ)` for a triangulation of `C_Φ` with the same rays as `C_Φ`;
- `CF(E_Φ)` is finite and spans `span C_Φ`; for quasigenerators of a simplicial monoid `F`,
  `CF(F)` is a family of quasigenerators of which every other family is a positive integer
  rescaling;
- for `γ : ι → ℕ` not of the form `nγ'` with `n > 1`, `1 − x^γ` is irreducible in
  `MvPolynomial ι K`;
- **EC1 Theorem 4.5.11:** with `D(x) = ∏_(β ∈ CF(E_Φ)) (1 − x^β)`, over every commutative ring
  `E(x) · D` and `Ē(x) · D` are polynomials; and over a field `K`, if `Q · E(x)` is a polynomial
  for some nonzero `Q`, then `D ∣ Q`, and likewise for `Ē(x)` when `E_Φ` is positive. In
  particular `E(x)` and `Ē(x)` are rational (`MvPowerSeries.IsRational`).

*Source:* EC1 Prop 4.5.10, Theorem 4.5.11, pp. 555–557; Axiom
`Polyhedral/CompletelyFundamental.lean`.

*Needs:* §§3.2, 4.1–4.2, 5.1; HadamardProductsAndDFiniteSeries §2.3; Tau Ceti
`TauCeti.Toric.primitiveGenerator`; Mathlib `Irreducible`, `UniqueFactorizationMonoid`.

*Suggested form:* `IsCompletelyFundamental`, `finite_completelyFundamental`,
`exists_genFun_solutionMonoid_mul_prod` in `Suggested.lean`.

**Checks.**

- `Φ = (1, −1)`: `CF(E) = {(1, 1)}` and `E(x) = 1/(1 − x₁x₂)`.
- `Φ = (1, 1, −2)` (`a + b = 2c`): `C_Φ` is simplicial with rays through `(2,0,1)` and `(0,2,1)`,
  `CF(E) = {(2,0,1), (0,2,1)}` (not `(1,1,1)`, which is interior), and
  `E(x) = (1 + x₁x₂x₃)/((1 − x₁²x₃)(1 − x₂²x₃))`.
- `Φ = (1, 1, −1, −1)`: `CF(E)` is the four vectors `e_a + e_c, e_a + e_d, e_b + e_c,
  e_b + e_d`, and `E(x) = (1 − x₁x₂x₃x₄)/∏_(β ∈ CF)(1 − x^β)`: the least denominator has four
  factors although `dim C_Φ = 3`.
- Non-example: without `β ≠ 0`, `0` would be completely fundamental and `D` would contain the
  factor `1 − x⁰ = 0`.

### Dependencies

Layers 3–4; HadamardProductsAndDFiniteSeries §2.3; Tau Ceti primitive generators.

## Layer 6: reciprocity for linear Diophantine systems (EC1 §4.5)

### 6.1 Stanley's reciprocity theorem

Over a field `K`, with the values and `invVars` of §1.1:
- **EC1 Lemma 4.5.13:** for quasigenerators `α : κ → (ι → ℕ)`,
  `M̄(α)(x) = (−1)^#κ · M(α)(1/x)` as rational functions; from §5.1 and the product rule of §1.1;
- **EC1 Theorem 4.5.14:** if `E_Φ` is positive and `d = dim C_Φ`, then
  `Ē(x) = (−1)^d E(1/x)`, that is `hĒ.frac = (−1)^d · invVars hE.frac`; route: (4.17), (4.18),
  Lemma 4.5.13 on each `E_σ` and Lemma 4.5.2 (c)–(d);
- **EC1 Cor 4.5.16:** for `E_Φ` positive and `γ : ι → ℤ`, `E(1/x) = (−1)^d x^γ E(x)` iff
  `Ē_Φ = γ + E_Φ` as subsets of `ι → ℤ`.

*Source:* EC1 Lemma 4.5.13, Theorem 4.5.14, Cor 4.5.16, pp. 557–558; Axiom
`Polyhedral/SolutionReciprocity.lean`.

*Needs:* §§1.1, 3.3, 4.2, 5.1–5.2.

*Suggested form:* `frac_positiveSolutions` in `Suggested.lean`.

**Checks.**

- `Φ = (1, −1)`: `Ē = (1,1) + E`, and `Ē(x) = x₁x₂/(1 − x₁x₂) = −E(1/x)`.
- `Φ = (1, 1, −2)`: `Ē = (1,1,1) + E` and `E(1/x) = x₁x₂x₃ E(x)` (`d = 2`).
- `Φ = (1, 1, −1, −1)`: `Ē = 𝟙 + E` (`d = 3`), so `E(1/x) = −x₁x₂x₃x₄ E(x)`.
- The empty system on `Fin m`: `Ē = 𝟙 + ℕ^m` and `(∏ xᵢ)/∏(1 − xᵢ) = (−1)^m ∏ 1/(1 − xᵢ⁻¹)`.

### 6.2 Specializations

For `a : ι → ℤ` let the level of `α` be `L(α) = ∑ aᵢαᵢ` and assume `L(α) > 0` for every nonzero
`α ∈ E_Φ`. Let `g(r)` and `ḡ(r)` count the elements of `E_Φ` and `Ē_Φ` of level `r`, and
`G(λ) = ∑ g(r)λʳ`, `Ḡ(λ) = ∑ ḡ(r)λʳ`. Let `sp_a : MvPolynomial ι K →ₐ[K] RatFunc K` send `xᵢ` to
`λ^(aᵢ)` (an integer power). Prove (EC1 Lemma 4.5.17):
- the hypothesis of the book, that every level set `{α ∈ E_Φ | L(α) = r}` with `r ∈ ℕ` is finite
  and some `r > 0` has a nonempty one, holds iff `L` is positive on `E_Φ ∖ 0` and `E_Φ ≠ 0`; and
  under positivity every level set is finite;
- `sp_a` of the denominator `D` of §5.2 is `∏_(β ∈ CF(E_Φ)) (1 − λ^(L(β)))`, nonzero, with every
  `L(β) ≥ 1`;
- over every commutative ring, `G(λ) · ∏_(β ∈ CF)(1 − λ^(L(β))) = P(λ)` for a polynomial `P`, of
  degree `< ∑ L(β)` when `E_Φ ≠ 0`; likewise `Ḡ(λ) · ∏_(β ∈ CF)(1 − λ^(L(β)))` is a polynomial,
  of degree `≤ ∑ L(β)`; hence `G` and `Ḡ` are rational, with values
  `sp_a(N)/sp_a(D)` for any presentation `N/D` of `E(x)` with `sp_a(D) ≠ 0`;
- the value of `G` has negative degree when `E_Φ ≠ 0`;
- `sp_a(r)(1/λ) = sp_(−a)(r)` for every polynomial `r`;
- for `E_Φ` positive, `Ḡ(λ) = (−1)^d G(1/λ)` as rational functions, and if `Ē_Φ = γ + E_Φ`
  then `G(1/λ) = (−1)^d λ^(L(γ)) G(λ)`.

*Source:* EC1 Lemma 4.5.17, p. 559; Axiom `Polyhedral/SolutionReciprocity.lean`.

*Needs:* §§1.1, 5.2, 6.1; Mathlib `MvPolynomial.aeval`, `RatFunc.intDegree`.

**Checks.**

- `ι = Fin 1`, the empty system, `a = (1)`: `G = 1/(1 − λ)`, `Ḡ = λ/(1 − λ) = −G(1/λ)`; the
  hypotheses hold and `E` is positive. Here `Ḡ · (1 − λ) = λ` has degree `1 = ∑ L(β)`: the strict
  bound of `G` fails for `Ḡ`.
- `Φ = (1, −1)`, `a = (1, 1)`: `g(r) = 1` for even `r`, `0` for odd `r`, `G = 1/(1 − λ²)`, and
  `Ḡ = λ²/(1 − λ²) = −G(1/λ)`.
- Non-example: `a = (1, −1)` for `Φ = (1, −1)` has `L(1, 1) = 0`: every element of `E` has level
  `0`, the level set is infinite, and `sp_a(1 − x₁x₂) = 0`.

### Dependencies

Layers 1, 3–5.

## Layer 7: Ehrhart theory of rational polytopes (EC1 §4.6.2)

### 7.1 Rational polytopes

A polytope `P ⊆ ι → ℝ` is rational (`IsRationalPolytope`) if it is the convex hull of a finite
set of rational points, and integral if it is the convex hull of a finite set of integer points;
the empty set is both. With Mathlib's `IsPolytope` this is `IsPolytope ℝ P` together with
`Set.extremePoints ℝ P ⊆ range (cast)`; the local form is used at the pin. Prove:
- the vertices of `convexHull ℝ s` lie in `s` (Mathlib `extremePoints_convexHull_subset`), are
  finite for finite `s`, and `P = convexHull ℝ (Set.extremePoints ℝ P)` for every polytope (Mathlib
  `closure_convexHull_extremePoints` for compact convex sets); so `P` is rational iff it is a
  polytope with rational vertices, and integral iff its vertices are integral;
- for `P` rational, `P` is a bounded rational polyhedron
  `{x | ⟨δ_k, x⟩ ≤ a_k}` with `δ_k ∈ ℚ^ι`, `a_k ∈ ℚ`, and conversely
  (IntegerHullsAndChvatalGomoryCuts §§1.2–1.3, the rational Minkowski–Weyl theorem);
- the affine span of a nonempty rational polytope is defined over `ℚ`: its direction `W` has a
  basis of integer vectors, and `W ∩ ℤ^ι` is a full lattice in `W`; its integer points form an
  affine lattice when nonempty;
- `den α` for `α : ι → ℚ`, the lcm of the denominators `Rat.den` of the coordinates, is the
  least `q ≥ 1` with `q α ∈ ℤ^ι`.

*Source:* EC1 §4.6.2, pp. 566–567; Axiom `Polyhedral/RationalPolytope.lean`.

*Needs:* IntegerHullsAndChvatalGomoryCuts §§1.2–1.3; Mathlib `convexHull`, `Set.extremePoints`,
`extremePoints_convexHull_subset`, `closure_convexHull_extremePoints`, `affineSpan`,
`intrinsicInterior`, `ZLattice`, `Rat.den`.

*Suggested form:* `IsRationalPolytope`, `IsIntegralPolytope`, `den` in `Suggested.lean`.

**Checks.**

- `[0, 1/2] ⊆ ℝ` has vertices `0` and `1/2`, with `den = 1, 2`.
- `den (1/2, 1/4) = 4`, the lcm of the denominators, not their product `8`.
- Non-example: `[0, √2] ⊆ ℝ` is a polytope that is not rational, since its vertex `√2` is not.

### 7.2 Integer points of dilates and the cone over a polytope

Define `i(P, n)` as the number of integer points of `nP` and `ī(P, n)` as that of
`n · intrinsicInterior ℝ P`, for `n ∈ ℕ`. Prove, for a rational polytope `P`:
- both counts are finite; they are invariant under translation of `P` by an integer vector;
  `i(P, 0) = 1` for `P ≠ ∅`;
- **the cone over `P`:** for `P ≠ ∅` in the nonnegative orthant, the set
  `E_P = {(γ, t) ∈ ℕ^ι × ℕ | γ ∈ tP}` is a submonoid, and for every rational description
  `P = {x | ⟨δ_k, x⟩ ≤ a_k}` it equals `{(γ, t) | ⟨δ_k, γ⟩ ≤ a_k t}` (EC1 Lemma 4.6.6, with the
  hypothesis `P ≠ ∅`). By §4.1 (slack variables) `E_P` is the image of a solution monoid, and its
  span has dimension `dim P + 1`;
- **EC1 Lemma 4.6.7** (with `P ≠ ∅`): `CF(E_P) = {((den α)α, den α) | α a vertex of P}`;
- **the integer system of `P` and its relative interior:** for a nonempty rational polytope `P`
  of dimension `d` there are an integer matrix `Φ` with columns indexed by a finite type `ι'`, a
  coordinate `t₀ ∈ ι'` such that `E_Φ` is positive, `dim C_Φ = d + 1`,
  `i(P, n) = #{α ∈ E_Φ | α_(t₀) = n}` for every `n ≥ 0`, and
  `ī(P, n) = #{α ∈ Ē_Φ | α_(t₀) = n}` for every `n ≥ 1`. Route: translate `P` by an integer
  vector into `{x | xᵢ ≥ 1}`; describe `P` inside its rational affine span by integer equations
  and by the facet inequalities relative to the affine span, one for each facet; homogenize with
  the variable `t₀`, and give each facet inequality a slack variable. A point of `tP`, `t ≥ 1`,
  then has all coordinates positive except possibly slacks, and the slack of a facet is positive
  exactly off that facet, so the positive solutions at level `t` are the integer points of
  `t · intrinsicInterior ℝ P`.

The integer system uses facet inequalities relative to the affine span and a translation off the
coordinate hyperplanes: for the monoid of an arbitrary description of a polytope that is not
full-dimensional, or that meets a coordinate hyperplane, the positive elements are not the integer
points of the dilated relative interior (second Check).

*Source:* EC1 Lemmas 4.6.6, 4.6.7 and the proof of Theorem 4.6.9, pp. 566–568; Axiom
`Polyhedral/RationalPolytope.lean`, `Polyhedral/EhrhartQuasipolynomial.lean`
(`exists_isPositiveMonoid_ehrhartCount_eq_levelCount`).

*Needs:* §§4.1, 5.2, 7.1; Mathlib `intrinsicInterior`, `affineSpan`, `Nat.card`.

*Suggested form:* `ehrhartCount`, `interiorEhrhartCount` in `Suggested.lean`.

**Checks.**

- Non-example for `P ≠ ∅` in Lemmas 4.6.6 and 4.6.7: for the empty polytope
  `{x ∈ ℝ² | x₁ ≤ −1, −x₁ ≤ 0}` the monoid `{(γ, t) | ⟨δ_k, γ⟩ ≤ a_k t}` is
  `{((0, c), 0) | c ∈ ℕ}`, which is not `{(γ, t) | γ ∈ t∅}` and has the completely fundamental
  element `((0, 1), 0)`, while the empty set has no vertex.
- The segment `[0, 1] × {0} ⊆ ℝ²`, described by `x₂ ≤ 0, −x₂ ≤ 0, 0 ≤ x₁ ≤ 1`: in the monoid of
  this description both slacks of `x₂` vanish identically, so its positive part is empty, while
  `ī(P, 2) = 1`; the integer system of the last item has `ī(P, n) = n − 1`.
- `P = [0, 1/2]`: `CF(E_P) = {(0, 1), (1, 2)}` by Lemma 4.6.7.

### 7.3 Ehrhart quasipolynomials and reciprocity

For a nonempty rational polytope `P` of dimension `d` with vertex set `V`, and the Ehrhart series
`F(P, λ) = ∑_(n ≥ 0) i(P, n)λⁿ` (constant term `1`), prove (EC1 Theorem 4.6.8):
- (a) over `ℤ`, `F(P, λ) · ∏_(α ∈ V)(1 − λ^(den α)) = N(λ)` with `deg N < ∑_(α ∈ V) den α`;
- (b) `n ↦ i(P, n)` is the restriction to `ℕ` of a quasipolynomial whose quasiperiod divides
  `lcm_(α ∈ V) den α`, of degree exactly `d`;
- (c) for coprime `N, D ∈ ℚ[λ]` with `D(0) ≠ 0` and `F(P, λ) · D = N`, `λ = 1` is a root of `D`
  of multiplicity exactly `d + 1`;
- (d) every root of `D` in `ℂ` has multiplicity at most `d + 1`.
Prove **EC1 Theorem 4.6.9** (Ehrhart–Macdonald reciprocity): if `q : ℤ → ℚ` is a quasipolynomial
with `q(n) = i(P, n)` for `n ≥ 0`, then `ī(P, n) = (−1)^d q(−n)` for every `n ≥ 1`. Route: the
integer system of §7.2 with the weight `e_(t₀)`, §6.2 for (a), (c) and reciprocity, Lemma 4.6.7
for the denominator, and §2.2 for (b).

*Source:* EC1 Theorems 4.6.8 and 4.6.9, pp. 567–568; Axiom
`Polyhedral/EhrhartQuasipolynomial.lean`.

*Needs:* §§2.1–2.2, 6.2, 7.1–7.2; Mathlib `Polynomial.rootMultiplicity`, `IsCoprime`,
`Polynomial.map`.

*Suggested form:* `exists_ehrhartSeries_mul_prod`, `exists_isQuasipolynomial_ehrhartCount`,
`interiorEhrhartCount_eq` in `Suggested.lean`.

**Checks.**

- The unit square: `i = (n + 1)²`, `ī = (n − 1)² = (−1)² (−n + 1)²`.
- `P = [0, 1/2]`: `i(P, n) = ⌊n/2⌋ + 1 = n/2 + 3/4 + (−1)ⁿ/4`, `F = 1/((1 − λ)(1 − λ²))` with
  `∏_V (1 − λ^(den α)) = (1 − λ)(1 − λ²)`, and `ī(P, n) = ⌈n/2⌉ − 1 = −q(−n)`: `ī(P, 3) = 1`,
  `q(−3) = −1`.
- The pole at `1` has order `d + 1` even when other poles exist: for `[0, 1/2]`, `D = (1 − λ)²(1 + λ)`.

### 7.4 Integral polytopes and relative volume

For a nonempty integral polytope `P` of dimension `d`, prove (EC1 Cor 4.6.11, corrected form):
- (a) there is a polynomial `p ∈ ℚ[n]` of degree exactly `d` with `p(n) = i(P, n)` for all
  `n ≥ 0`;
- (b) `ī(P, n)` is a polynomial in `n ≥ 1` of degree `d`;
- (c) `ī(P, n) = (−1)^d p(−n)` for `n ≥ 1`, that is `i(P, −n) = (−1)^d ī(P, n)`.

**Relative volume.** For a nonempty rational polytope `P` with direction `W` of its affine span,
let `μ_W` be the Haar measure on `W` for which the full lattice `W ∩ ℤ^ι` (§7.1) has covolume
`1`: concretely `Module.Basis.addHaar` of the real basis of `W` given by any `ℤ`-basis of
`W ∩ ℤ^ι` (Mathlib `Module.Basis.ofZLatticeBasis`). Prove that it does not depend on the basis
(two bases differ by a matrix of determinant `±1`), and define the relative volume
`ν(P) = μ_W(P − p₀)` for any `p₀ ∈ P`, independent of `p₀`; for full-dimensional `P` it is the
Lebesgue measure of `P`. Prove **EC1 Prop 4.6.13**: the leading coefficient of the Ehrhart
polynomial of a nonempty integral polytope is `ν(P)` (route: `i(P, n)/nᵈ` is a Riemann sum for
`μ_W` with mesh `1/n` in the lattice `W ∩ ℤ^ι`, translated to `p₀ ∈ ℤ^ι`), and **EC1 Cor
4.6.14**: `ν(P)` is determined by any `d` of the values `i(P, k)` and `ī(P, k)`, `k ≥ 1`; in
uniqueness form, if two nonempty integral polytopes of dimension `d` have equal values on a set of
`d` such indices, their relative volumes agree.

*Source:* EC1 Cor 4.6.11, Prop 4.6.13, Cor 4.6.14, pp. 569–570; Axiom
`Polyhedral/EhrhartQuasipolynomial.lean`, `Polyhedral/RelativeVolume.lean`.

*Needs:* §§7.1–7.3; SymbolicMethodAndCombinatorialClasses §2.3; Mathlib
`Module.Basis.ofZLatticeBasis`, `Module.Basis.addHaar`, `ZLattice.covolume`,
`MeasureTheory.Measure.addHaar_preimage_linearMap`.

*Suggested form:* `exists_ehrhartPolynomial` in `Suggested.lean`.

**Checks.**

- Corrected statement: for `P = [0, 1]`, `i(P, n) = n + 1` and `ī(P, n) = n − 1`, so
  `i(P, −n) = 1 − n = (−1)¹ ī(P, n)`, while the printed `i(P, n) = (−1)^d ī(P, n)` fails at
  `n = 1` (`2 ≠ 0`).
- The standard triangle `conv{0, e₁, e₂}`: `i = C(n + 2, 2)`, leading coefficient `1/2 = ν`.
- The segment from `(0, 0)` to `(2, 2)`: `i = 2n + 1` and `ν = 2`; the lattice of its line is
  `ℤ(1, 1)`, and the Euclidean length `2√2` is the wrong normalization.

### Dependencies

Layers 2, 4–6; SymbolicMethodAndCombinatorialClasses §2.3; IntegerHullsAndChvatalGomoryCuts
§§1.2–1.3; Mathlib's convex geometry and Haar measures.

## Layer 8: magic squares and the Birkhoff polytope (EC1 §4.6.1)

### 8.1 Magic squares

Let `H_n(r)` count the `n × n` matrices over `ℕ` with every row and column sum `r`, `S_n(r)` the
symmetric ones, and `H̄_n(r)`, `S̄_n(r)` those with all entries positive; let `E_n` and `E^s_n` be
the monoids of all such matrices and of the symmetric ones, over all `r`. Prove:
- the sets counted are finite, and `E_n`, `E^s_n` are submonoids of `Matrix (Fin n) (Fin n) ℕ`;
- `H̄_n(r) = H_n(r − n)` and `S̄_n(r) = S_n(r − n)` for `r ≥ n` (subtract the all-ones matrix),
  and both are `0` for `r < n`;
- a magic square with line sum `r ≥ 1` dominates a permutation matrix entrywise.

*Source:* EC1 §4.6, pp. 561–562; Axiom `Polyhedral/MagicSquare.lean`.

*Needs:* Mathlib `Matrix`, `Equiv.Perm.permMatrix`, `doublyStochastic`,
`exists_eq_sum_perm_of_mem_doublyStochastic`.

*Suggested form:* `magicCount`, `symmetricMagicCount` in `Suggested.lean`.

**Checks.**

- `H_1(r) = 1`, `H_2(r) = r + 1`, `H_3(1) = 6`, `H_3(2) = 21`; `S_2(r) = r + 1`, `S_3(1) = 4`.
- `H̄_2(2) = H_2(0) = 1` (only the all-ones matrix) and `H̄_2(1) = 0`.

### 8.2 The Birkhoff polytope and its symmetric analogue

Let `Ω_n` be Mathlib's `doublyStochastic ℝ (Fin n)`, read in `Fin n × Fin n → ℝ`, and `Σ_n` its
subset of symmetric matrices. Prove:
- `Ω_n` is a nonempty integral polytope with vertices the permutation matrices (Mathlib
  `doublyStochastic_eq_convexHull_permMatrix`, `extremePoints_doublyStochastic`); `dim Ω_n =
  (n − 1)²` for `n ≥ 1`; `x ∈ rΩ_n` iff `x ≥ 0` with all line sums `r`; and its relative interior
  is the set of points of `Ω_n` with all entries positive;
- `Σ_n` is a nonempty rational polytope, the convex hull of the points
  `(P_σ + P_σᵗ)/2`, `σ ∈ S_n`, each of denominator dividing `2`; `dim Σ_n = C(n, 2)`; and its
  relative interior is the set of points of `Σ_n` with all entries positive.

*Source:* EC1 §4.6, p. 571; Axiom `Polyhedral/BirkhoffPolytope.lean`.

*Needs:* §7.1; Mathlib `doublyStochastic`, `doublyStochastic_eq_convexHull_permMatrix`,
`extremePoints_doublyStochastic`, `exists_eq_sum_perm_of_mem_doublyStochastic`,
`Equiv.Perm.permMatrix`, `intrinsicInterior`.

**Checks.**

- `Ω_1 = {(1)}` has dimension `0`, and `Ω_2` is the segment between the two permutation matrices.
- `Σ_3` has the vertex `(P_c + P_cᵗ)/2` for a `3`-cycle `c`, the matrix with `0` on the diagonal
  and `1/2` off it, which is not integral.

### 8.3 Polynomiality and reciprocity of magic-square counts

With the notation of §8.1, prove:
- `i(Ω_n, r) = H_n(r)`, `i(Σ_n, r) = S_n(r)`, and, for `r ≥ 1`, `ī(Ω_n, r) = H̄_n(r)` and
  `ī(Σ_n, r) = S̄_n(r)`;
- **EC1 Lemma 4.6.1:** for `n ≥ 1`, `CF(E_n)` is the set of the `n!` permutation matrices;
- **EC1 Lemma 4.6.3:** `CF(E^s_n) ⊆ {P_σ} ∪ {P_σ + P_σᵗ}`;
- **EC1 Prop 4.6.2:** for `n ≥ 1`, `H_n` is a polynomial in `r` of degree `(n − 1)²`, its
  polynomial vanishes at `−1, −2, …, −(n − 1)`, and `H_n(−n − r) = (−1)^(n−1) H_n(r)` as
  polynomials;
- **EC1 Prop 4.6.4:** for `n ≥ 1`, `S_n(r) = P(r) + (−1)^r Q(r)` with `P, Q ∈ ℚ[r]` unique and
  `deg P = C(n, 2)`; the extension `S(t) = P(t) + (−1)^t Q(t)` to `t ∈ ℤ` vanishes at
  `t = −1, …, −(n − 1)` and satisfies `S(−n − t) = (−1)^C(n,2) S(t)`.
Route: §7.4 for `Ω_n` and §7.3 for `Σ_n`, with the shift `H̄_n(r) = H_n(r − n)` for the zeros
and the symmetry; the quasiperiod `2` of `S_n` from the vertex denominators of `Σ_n`.

*Source:* EC1 Lemmas 4.6.1, 4.6.3, Props 4.6.2, 4.6.4, pp. 561–565; Axiom
`Polyhedral/MagicSquare.lean`, `Polyhedral/BirkhoffPolytope.lean`.

*Needs:* §§2.1, 5.2, 7.2–7.4, 8.1, 8.2.

*Suggested form:* `exists_magicCount_polynomial`, `exists_symmetricMagicCount_eq` in
`Suggested.lean`.

**Checks.**

- `H_3(r) = (r + 1)(r + 2)(r² + 3r + 4)/8`: zeros at `−1, −2`, and `H_3(−3 − r) = H_3(r)`.
- `S_2(r) = r + 1`. `S_3(r) = 1, 4, 11, 23, 42, …` for `r = 0, 1, 2, …`, and
  `S_3(r) = (4r³ + 18r² + 28r + 15 + (−1)^r)/16`: `Q = 1/16 ≠ 0`, so `S_3` is not a polynomial;
  `S(−1) = S(−2) = 0` and `S(−3 − t) = −S(t)`.
- Non-example for `r ≥ 1`: `ī(Ω_1, 0) = 1` while `H̄_1(0) = 0`.
- Non-example for `n ≥ 1` in Lemma 4.6.1: for `n = 0` the only matrix is empty, `CF(E_0) = ∅`,
  but there is one permutation matrix.

### Dependencies

Layers 2, 5, 7; Mathlib's Birkhoff polytope.

## Worked examples

- **The segment `[0, 1/2]` through every layer.** Its cone `E_P = {(γ, t) | 2γ ≤ t}` is the
  image of the solution monoid of `t − 2γ − s = 0` (§§4.1, 7.2), `CF(E_P) = {(0, 1), (1, 2)}`,
  `i(n) = ⌊n/2⌋ + 1` with constituents `n/2 + 1` and `(n + 1)/2` (§2.1), Ehrhart series
  `1/((1 − λ)(1 − λ²))` (§§2.2, 7.3), and `ī(n) = −q(−n)` (§§1.4, 7.3).
- **`a + b = c + d`.** The cone over a square (§3.1) with two triangulations (§3.2), the Möbius
  values `1 − 4 + 5 − 2 = 0` at the zero cone (§3.3), four completely fundamental elements and
  the denominator of degree four (§5.2), and the Gorenstein shift `Ē = 𝟙 + E` (§6.1).
- **Magic squares of size three.** `H_3(r) = C(r + 2, 2) + 3C(r + 3, 4)` is the Ehrhart polynomial
  of `Ω_3`, of degree `4 = (3 − 1)²`, with leading coefficient `1/8 = ν(Ω_3)` (§§7.4, 8.3).

## Downstream consumers

- PPartitionsAndBinomialPosets uses §1.1 (the inversion of variables, the values of rational
  series in several variables, and the polynomial reciprocity of Lemma 3.15.11) for P-partition
  reciprocity.
- TensorProductCombinatorics §1.5 uses §5.1 for the fundamental-parallelepiped enumeration of
  simplicial lattice cones.
- ExponentialStructuresAndPartitionLattice uses §8.1 (magic squares and `H_n(r)`) for its
  matrices with prescribed line sums.

## Scope and ownership

This roadmap owns: the involution `x ↦ 1/x` in one and several variables with the values of
rational series as rational functions and polynomial reciprocity, sequences on `ℤ` annihilated
at the shift, the exceptional set, Cor 4.2.1 and Popoviciu's reciprocity (Layer 1);
quasipolynomials and their generating functions, EC1 §4.4 (Layer 2); triangulations of cones as
simplicial Tau Ceti fans, Lemma 4.5.1 and Lemma 4.5.2 (Layer 3); the solution monoid and cone of
an integer system and Lemma 4.5.4 (Layer 4); simplicial monoids, the fundamental parallelepipeds,
completely fundamental elements and Theorem 4.5.11 (Layer 5); Stanley's reciprocity theorem and
its specializations (Layer 6); rational and integral polytopes with their integer-point counts,
Theorems 4.6.8 and 4.6.9, Cor 4.6.11, relative volume and Prop 4.6.13 (Layer 7); magic squares and
the Birkhoff polytope, EC1 §4.6.1, as a layer of targets rather than worked examples, since its
statements are theorems of the book (Layer 8). That is EC1 Chapter 4 except §4.7 and except what
the next paragraph assigns elsewhere.

Left to named roadmaps: the rationality predicate of one-variable series, its subring and
inverse (ClassicalArithmeticCompletion §2.26); linearly generated sequences and their minimal
polynomial (§2.1), the recurrence of a monic polynomial (§2.27), the companion matrix (§§2.46,
2.61) and Theorem 4.1.1 over `ℂ` (§2.59) of the same roadmap; Theorem 4.1.1 over rings and
fields of characteristic `0` and Cor 4.3.1 (SymbolicMethodAndCombinatorialClasses §§2.1–2.3);
Hadamard products, Prop 4.2.5 and rational series in several variables
(HadamardProductsAndDFiniteSeries §§1.1, 2.1–2.3); the rational Minkowski–Weyl theorem
(IntegerHullsAndChvatalGomoryCuts §§1.2–1.3); cones, rays, primitive generators and fans (Tau
Ceti's toric library). Simplicial subdivisions with the same rays of a cone complex are
ConeComplexesAndSubdivisions §8.1; §3.2 proves the single-cone statement on Tau Ceti fans. The
Hilbert series of an affine semigroup ring, the count of its elements of degree `n` as lattice
points of `nP`, and the degree of a projective toric variety are GroebnerGeometry §§2.6–2.7,
proved there through the semigroup ring; §7.4 is the Ehrhart theorem for integral polytopes in
`ℝ^ι` with the relative volume normalized in `W ∩ ℤ^ι`. Unimodular
vector-partition functions are TensorProductCombinatorics §1.5, which consumes §5.1. The minimal
Hilbert basis of a pointed cone is IntegerHullsAndChvatalGomoryCuts §1.4, a different set from
the completely fundamental elements of §5.2.

Outside this roadmap: the transfer-matrix method, EC1 §4.7 entirely, which is the roadmap
TransferMatrixMethod; the Ehrhart theory of non-rational polytopes, mixed volumes, the Ehrhart
`h*`-vector inequalities, and the book's exercises.

## Exact supplier contracts

### From Mathlib

- **Rational functions and series.** `RatFunc`, `RatFunc.liftAlgHom`, `RatFunc.transcendental_X`,
  `RatFunc.intDegree`, `RatFunc.coe_coe`, `LaurentSeries`, `HahnSeries.ofPowerSeries`,
  `PowerSeries`, `PowerSeries.mk`, `PowerSeries.coeff_mul`, `MvPowerSeries`, `MvPolynomial`,
  `MvPolynomial.uniqueAlgEquiv`, `FractionRing`, `IsFractionRing.liftAlgHom`,
  `IsAlgebraic.inv_iff`, `transcendental_iff_injective`.
- **Polynomials.** `Polynomial.reflect`, `Polynomial.reverse`, `Polynomial.natTrailingDegree`,
  `Polynomial.rootMultiplicity`, `Polynomial.nthRootsFinset`, `Polynomial.eq_of_infinite_eval_eq`,
  `EuclideanDomain.div_add_mod`, `IsCoprime`.
- **Sequences.** `LinearMap.funLeft`, `Polynomial.aeval`, `LinearRecurrence`, `ZMod`,
  `ZMod.castHom`.
- **Cones and orders.** `PointedCone`, `PointedCone.IsFaceOf`, `PointedCone.Face`,
  `PointedCone.IsSimplicial`, `PointedCone.hull`, `ConvexCone.Salient`, `IncidenceAlgebra.mu`,
  `IncidenceAlgebra.sum_Icc_mu_left`, `GradeBoundedOrder`.
- **Matrices and monoids.** `Matrix.mulVec`, `Matrix.rank`, `Matrix.fromBlocks`,
  `AddSubmonoid.NSMulSaturated`, `Finsupp.equivFunOnFinite`, `Equiv.Perm.permMatrix`,
  `doublyStochastic`, `doublyStochastic_eq_convexHull_permMatrix`,
  `extremePoints_doublyStochastic`, `exists_eq_sum_perm_of_mem_doublyStochastic`.
- **Convex geometry and measure.** `convexHull`, `Set.extremePoints`,
  `extremePoints_convexHull_subset`, `closure_convexHull_extremePoints`, `intrinsicInterior`,
  `affineSpan`, `AffineSubspace.direction`, `ZLattice`, `ZLattice.covolume`,
  `Module.Basis.ofZLatticeBasis`, `Module.Basis.addHaar`; after the pinned Mathlib, `IsPolytope`
  (`Mathlib/Geometry/Convex/Polytope/Basic.lean`), which replaces the local form of the
  Conventions. The open Mathlib refactor of lattice covolumes renames `ZLattice.covolume` to the
  covolume of a full lattice (`Submodule.covolume`); §7.4 is phrased against the covolume of a
  full lattice and follows that name.

### From Tau Ceti

- **Linear recurrences** (`Algebra/LinearRecurrence/`):
  `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `LinearRecurrence.isSolution_eval_mul_pow`,
  `LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow`, `TauCeti.sum_eval_mul_pow_eq_iff`,
  `TauCeti.eq_zero_of_sum_eval_mul_pow_eq_zero`.
- **Cones** (`Geometry/Convex/Cone/`): `PointedCone.faceOrderIsoSet`,
  `PointedCone.IsFaceOf.exists_nonneg_linear_inf_ker`, `PointedCone.latticePoints`.
- **Toric cones and fans** (`Geometry/Toric/Algebraic/`): `TauCeti.Toric.IsIntegralLattice`,
  `TauCeti.Toric.isIntegralLattice_of_basis`,
  `TauCeti.Toric.IsIntegralLattice.isLatticeRational_iff_exists_dual_image`,
  `TauCeti.Toric.IsToricCone`, `TauCeti.Toric.ToricRay`, `TauCeti.Toric.primitiveGenerator`,
  `TauCeti.Toric.IsToricCone.hull_primitiveGenerator`, `TauCeti.Toric.Fan`,
  `TauCeti.Toric.Fan.support`, `TauCeti.Toric.Fan.inf_mem`, `TauCeti.Toric.Fan.ofCones`,
  `TauCeti.Toric.Fan.exists_cone_rays_eq`.
- **Möbius functions** (`Combinatorics/Enumerative/IncidenceAlgebra.lean`):
  `IncidenceAlgebra.mu_map`.

### From TauCetiRoadmap.ClassicalArithmeticCompletion

Section 2.1 supplies the minimal polynomial of a linearly generated sequence and the divisibility
of every generating polynomial by it. Section 2.26 supplies `Sequences.IsRational`, its subring,
its inverse, and the characterization of rational series as the series with the same image in
`LaurentSeries K` as some element of `RatFunc K`. Section 2.27 supplies
`LinearRecurrence.ofMonic`.

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

Section 2.1 supplies, for `Q(0) = 1` over a nontrivial commutative ring, the equivalence of
`Q · ∑ f(n)xⁿ = P` with `deg P < deg Q` and the recurrence `ofMonic Q.reverse`. Section 2.2
supplies the closed form `f(n) = ∑ Pᵢ(n)γᵢⁿ` over a field of characteristic `0`. Section 2.3
supplies the polynomial case, Cor 4.3.1, with `P(1) = d! · lead p`.

### From TauCetiRoadmap.HadamardProductsAndDFiniteSeries

Section 2.1 supplies arbitrary nonzero denominators for one-variable rational series. Section 2.3
supplies `MvPowerSeries.IsRational`, its closure under sums and products, polynomials, and the
comparison with one variable.

### From TauCetiRoadmap.MobiusFunctionsOfLattices

Sections 1.1 and 1.2 supply the invariance of the Möbius function under isomorphisms of
intervals and its product formula, hence `μ(A, B) = (−1)^#(B ∖ A)` in a boolean lattice.

### From TauCetiRoadmap.GradedPosetsAndGeometricLattices

Section 1.1 supplies the convention for graded posets and their rank, through Mathlib's
`GradeBoundedOrder ℕ`, and the length of maximal chains.

### From TauCetiRoadmap.IntegerHullsAndChvatalGomoryCuts

Sections 1.2 and 1.3 supply the rational Minkowski–Weyl theorem: a set is the convex hull of
finitely many rational points plus the cone of finitely many rational vectors iff it is cut out by
finitely many rational inequalities.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the
corresponding book statement can be read. It is a reading aid: Axiom's definitions are not
prescriptive, and several differ from this roadmap's conventions (ℤ-indexed sequences through the
shift, constituents indexed by `ZMod N`, triangulations as Tau Ceti fans, rationality through
`MvPowerSeries.IsRational`, counts through `Nat.card`).

| Section | Axiom files (`EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `RationalSeries/Reciprocity.lean`, `PPartition/Reciprocity.lean` |
| 1.2 | `RationalSeries/RecurrenceIntExtension.lean` |
| 1.3 | `RationalSeries/ExceptionalSet.lean`, `RationalSeries/MinimalRecurrence.lean` |
| 1.4 | `RationalSeries/Reciprocity.lean`, `RationalSeries/RecurrenceSymmetry.lean` |
| 2.1–2.2 | `RationalSeries/Quasipolynomial.lean`, `RationalSeries/QuasipolynomialDenominator.lean` |
| 3.1–3.3 | `Polyhedral/PointedCone.lean`, `Polyhedral/TriangulationPoset.lean` |
| 4.1–4.2 | `Polyhedral/SolutionMonoid.lean`, `Polyhedral/TriangulationDecomposition.lean` |
| 5.1–5.2 | `Polyhedral/SimplicialMonoid.lean`, `Polyhedral/CompletelyFundamental.lean` |
| 6.1–6.2 | `Polyhedral/SolutionReciprocity.lean` |
| 7.1–7.4 | `Polyhedral/RationalPolytope.lean`, `Polyhedral/EhrhartQuasipolynomial.lean`, `Polyhedral/RelativeVolume.lean` |
| 8.1–8.3 | `Polyhedral/MagicSquare.lean`, `Polyhedral/BirkhoffPolytope.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge University Press,
  2012. Chapter 4, §§4.2–4.6: Cor 4.2.1, Props 4.2.2, 4.2.3, Cor 4.2.4, Prop 4.4.1, Lemmas
  4.5.1–4.5.17, Theorems 4.5.11 and 4.5.14, Cor 4.5.16, Lemmas 4.6.1, 4.6.3, 4.6.6, 4.6.7, Props
  4.6.2, 4.6.4, Theorems 4.6.8, 4.6.9, Cor 4.6.11, Prop 4.6.13, Cor 4.6.14; §3.15, Lemma 3.15.11.
  Page numbers follow the blueprint of the Axiom formalization.
  <!-- UNVERIFIED: page numbers match the 15 July 2011 version of EC1 (2nd ed.), which the Axiom blueprint follows; the printed 2012 edition paginates differently (SymbolicMethodAndCombinatorialClasses cites Theorem 4.1.1 at pp. 464–465). -->
- R. P. Stanley's *Enumerative Combinatorics* formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- Page numbers for EC1 refer to the author's version of 15 July 2011 (https://math.mit.edu/~rstan/ec/),
  whose theorem and equation numbers agree with the printed second edition; page numbers for EC2
  refer to the 1999 printing.
- E. Ehrhart, *Sur les polyèdres rationnels homothétiques à n dimensions*, C. R. Acad. Sci. Paris
  254 (1962), 616–618.
- I. G. Macdonald, *Polynomials associated with finite cell-complexes*, J. London Math. Soc. (2) 4
  (1971), 181–192.
- R. P. Stanley, *Combinatorial reciprocity theorems*, Adv. Math. 14 (1974), 194–253.
- M. Beck, S. Robins, *Computing the Continuous Discretely*, 2nd ed., Springer, 2015. Chapters
  3–4 (Ehrhart theory and reciprocity).
