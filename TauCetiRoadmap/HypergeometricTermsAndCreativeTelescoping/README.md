# Roadmap: hypergeometric terms and creative telescoping

**Summary.** A sequence `t : ℕ → K` over a field of characteristic `0` is a hypergeometric term when
`p(k) t(k + 1) = q(k) t(k)` for polynomials `p ≠ 0` and `q`, so that `t(k + 1)/t(k)` is the
rational function `q/p` wherever `p(k) t(k) ≠ 0`. This roadmap builds the algebra of these terms and
the three classical theorems of symbolic summation that rest on it:
- **Gosper's theorem.** Over a field of characteristic `0`, let `t` be a hypergeometric term with
  infinitely many nonzero values. Every hypergeometric `z` with `z(k + 1) − z(k) = t(k)` is
  `y(k) t(k)` at all large `k` for a rational function `y`. Writing
  `t(k + 1)/t(k) = (a(k)/b(k)) c(k + 1)/c(k)` with `gcd(a(X), b(X + h)) = 1` for all `h ∈ ℕ`
  (such a form exists, and with two coprimality conditions more and `b`, `c` monic it is unique),
  such a `z` exists if and only if Gosper's equation `a(X) x(X + 1) − b(X − 1) x(X) = c(X)` has a
  polynomial solution, of degree at most an explicit bound; then
  `z(k) = b(k − 1) x(k) t(k)/c(k)` satisfies `z(k + 1) − z(k) = t(k)` at every `k` with
  `p(k) c(k) c(k + 1) ≠ 0`. Indefinite hypergeometric summation is thereby a finite linear system.
- **Zeilberger's theorem.** For a proper hypergeometric term
  `F(n, k) = P(n, k) ∏ (aᵢn + bᵢk + cᵢ)!/∏ (uᵢn + vᵢk + wᵢ)! · zᵏ` there are polynomials
  `a₀(n), …, a_J(n)`, not all zero, and a rational function `R(n, k)` with the identity of
  rational functions `∑ⱼ aⱼ(n) F(n + j, k)/F(n, k) = R(n, k + 1) F(n, k + 1)/F(n, k) − R(n, k)`.
  The route is Sister Celine's theorem, a nonzero `k`-free operator annihilating `F`. For a
  function `F` with these shift quotients, the value identity
  `∑ⱼ aⱼ(n) F(n + j, k) = G(n, k + 1) − G(n, k)`, `G = RF`, holds at every `(n, k)` off a proper
  algebraic curve `D(n, k) = 0`. At an `n` with `D(n, k) ≠ 0` for every `k`, and more generally
  at an `n` where some `G(n, ·)` satisfies the value identity at every `k ∈ ℤ` (for instance
  after `G` is corrected at the exceptional `k`), finite support of `F(n + j, ·)` and `G(n, ·)`
  gives `∑ⱼ aⱼ(n) f(n + j) = 0` for `f(n) = ∑ₖ F(n, k)`.
- **The Wilf–Zeilberger certification theorem.** If
  `F(n + 1, k) − F(n, k) = G(n, k + 1) − G(n, k)`, `G(n, k) → 0` as `k → ±∞` and `∑ₖ F(n, k)`
  converges, then the sum does not depend on `n`; with Wilf and Zeilberger's companion identity
  for `∑ₙ G(n, k)`.

The rational-function identities that the algorithms produce are tied to the values of the terms
by a specialization theorem: an identity of rational functions in `n, k` holds for the values off
a proper algebraic curve. A summation identity is certified by the value identity at every `k`
for the `n` concerned, which the specialization theorem gives off the curve and which must be
checked at the points on it, together with a finite-support or limit hypothesis.

The roadmap rests on Mathlib's polynomials, coprimality, resultants, rising factorials, fraction
fields and summation filters. The named sums belong to the special-function roadmaps: the
Chu–Vandermonde sum to [SpecialFunctionsHypergeometric][SFH], and the terminating and
non-terminating sums and transformations of [SpecialFunctionsGeneralizedHypergeometric][SFGH],
which proves several of them by WZ pairs and by recurrences of the kind Zeilberger's theorem
provides. This roadmap owns the general principles behind those proof methods and uses the named
sums only as Checks.

## How to read the build

Layer 1 defines hypergeometric terms and gives their basic theory: eventual behaviour, closure
properties, similarity, the standard terms and the solution spaces of first-order recurrences.
Layer 2 treats shifts of polynomials and the Gosper and Gosper–Petkovšek forms of a rational
function: existence, divisibility and uniqueness. Layer 3 is Gosper's algorithm: rationality of
antidifferences, Gosper's equation, soundness and completeness, degree bounds and the decision
theorem. Layer 4 introduces rational functions of two variables, bivariate hypergeometric terms
and proper hypergeometric terms. Layer 5 proves Sister Celine's and Zeilberger's theorems,
specializes rational telescoping identities to values, and derives the recurrence of a definite
sum. Layer 6 is the theory of WZ pairs. Layers 1–3 and 4 are independent, and Layer 5 uses 4.
The definition and the theorems of Layer 6 use no other layer; only its remarks refer to Layer 5.

## Conventions

- **Fields and sequences.** `K` is a field of characteristic `0` wherever a definition
  quantifies over polynomial relations at natural numbers: `IsHypergeometricTerm`,
  `IsGosperSummable`, `HasShiftQuotients` and `IsHypergeometricTerm₂` carry `[CharZero K]`. In
  characteristic `ℓ > 0` the nonzero polynomial `X^ℓ − X` vanishes at every natural number, so
  every sequence would be a hypergeometric term and Gosper-summable. For the bivariate
  predicates, which ask for relatively prime pairs, the witness is the relatively prime pair
  `n^ℓ − n`, `k^ℓ − k`, which vanishes at every point of `ℕ × ℤ` (4.2). Statements that are true and
  meaningful over every field (shifts of polynomials, Gosper and Gosper–Petkovšek forms and their
  existence, Gosper's operator, the soundness identity, factorial ratios, WZ pairs) are stated
  without it. Sequences are `t : ℕ → K`, and a polynomial `p : K[X]` is evaluated at `k : ℕ`
  as `p.eval (k : K)`. The forward difference is Mathlib's `fwdDiff 1`.
- **Hypergeometric terms** are defined by a polynomial relation for all `k : ℕ`, not by a
  rational function "where defined": `IsHypergeometricTerm t` asks for `p ≠ 0` and `q` with
  `p(k) t(k + 1) = q(k) t(k)` for every `k` (Petkovšek–Wilf–Zeilberger, p. 77). The ratio
  `t(k + 1)/t(k)` is `q/p` wherever `p(k) t(k) ≠ 0`. Finitely many exceptional `k` are absorbed by
  multiplying `p` and `q` by `∏_{j<N} (X − j)` (1.1).
- **Rational functions of one variable** are pairs of polynomials, and identities between them
  are stated with denominators cleared, as identities in `K[X]`. A shift of a polynomial is
  `f.comp (X + C r)`; `f(X + 1)` is `f.comp (X + 1)`. "Shift-coprime" is written out as
  `∀ h : ℕ, IsCoprime a (b.comp (X + C (h : K)))`, and no predicate is introduced for it.
- **Gosper's equation** is `gosperOp a b x = c` with
  `gosperOp a b x = a * x.comp (X + 1) − b.comp (X − 1) * x` (Petkovšek–Wilf–Zeilberger,
  (5.2.6), p. 78). The rational function `q/p` has the Gosper form `(a, b, c)` when
  `q b c = p a c(X + 1)` (that is, `q/p = (a/b) c(X + 1)/c`), `c ≠ 0` and `a`, `b` are
  shift-coprime.
- **Two variables.** Bivariate polynomials are `MvPolynomial (Fin 2) K` with `n = X 0` and
  `k = X 1`; `evalNK n k P` is the value at `(n, k) : ℕ × ℤ`. Rational functions of `n, k` form
  `RatFunc₂ K`, the fraction field of `MvPolynomial (Fin 2) K`; `RatFunc₂.shift s t` sends
  `R(n, k)` to `R(n + s, k + t)` for `s t : ℤ`, and `RatFunc₂.polyN p` is a polynomial in `n`
  alone. Bivariate terms are functions `ℕ → ℤ → K`; `k` ranges over `ℤ` so that finite support
  in `k` and limits at `k → ±∞` both make sense.
- **Proper hypergeometric terms** are given by their data `(P, (aᵢ, bᵢ, cᵢ), (uᵢ, vᵢ, wᵢ), z)`
  with `aᵢ, bᵢ, uᵢ, vᵢ ∈ ℤ` and `P`, `cᵢ`, `wᵢ`, `z` over `K`, and are studied through their shift
  ratios `F(n + s, k + t)/F(n, k)` in `RatFunc₂ K`. Factorials of non-integral arguments do not
  exist over a general field, so a function `F : ℕ → ℤ → K` *realizes* the data when
  `HasShiftQuotients F (shiftRatio 1 0) (shiftRatio 0 1)` (4.2–4.3).
- **Junk values.** Lean's `x / 0 = 0` and `0⁻¹ = 0` are the only junk values used. A statement
  whose right side divides by a polynomial value carries the hypothesis that the value is nonzero
  at the points concerned (3.4, 5.4).
- **Summation.** Convergence over `ℤ` is either unconditional (`Summable`, `tsum`) or that of
  the symmetric partial sums, Mathlib's `SummationFilter.symmetricIcc ℤ`; over `ℕ` it is the
  convergence of the partial sums `∑_{k<N}`. Finite sums over finite support are `finsum`.

## Layer 1: hypergeometric terms

### 1.1 Definition and eventual behaviour

*Needs:* Mathlib `Polynomial.eq_zero_of_infinite_isRoot`.

- **Definition** (`IsHypergeometricTerm`; Petkovšek–Wilf–Zeilberger, p. 77; Kauers–Paule,
  Section 5.2, p. 90, where the shift quotient is a rational function used where defined).
- **Eventual form** (`isHypergeometricTerm_iff_eventually`). `t` is a hypergeometric term if and
  only if `p(k) t(k + 1) = q(k) t(k)` holds for all large `k`, for some `p ≠ 0` and `q`. Route:
  multiply `p` and `q` by `∏_{j<N} (X − j)`, which vanishes at `0, …, N − 1`. Hence a sequence
  eventually equal to a hypergeometric term is one, and every eventually zero sequence is one.
- **Dichotomy** (`IsHypergeometricTerm.eventually_eq_zero_or_eventually_ne_zero`). In
  characteristic `0` a hypergeometric term is eventually zero or eventually nonzero. Route: beyond
  the natural roots of `p` and of `q` (or for all large `k` if `q = 0`, when `t(k + 1) = 0`),
  `t(k + 1) = 0` if and only if `t(k) = 0`.
- **Uniqueness of the shift quotient** (`mul_eq_mul_of_shift_relation`). In characteristic `0`, if
  `t(k) ≠ 0` for infinitely many `k` and both `(p, q)` and `(p', q')` satisfy the relation for all
  `k`, then `p q' = p' q`. Route: `(p q' − p' q)(k) t(k) = 0` for every `k`, and
  `Polynomial.eq_zero_of_infinite_isRoot`.

**Checks.**
- The indicator `t` of `{0}` is a hypergeometric term with `p = X`, `q = 0`: `k t(k + 1) = 0`
  for all `k`.
- `k!` is eventually nonzero (never `0`), one side of the dichotomy.
- `C(n, k)` for fixed `n` is eventually zero (`0` for `k > n`), the other side.
- Negative control for characteristic `0`: over the field with `5` elements every sequence
  satisfies the relation with `p = X⁵ − X` and `q = 0`, which is why the definition requires
  characteristic `0`. Among them `t(k) = k`, which even satisfies `k t(k + 1) = (k + 1) t(k)`,
  vanishes exactly at the multiples of `5`; it is neither eventually zero nor eventually nonzero,
  so the dichotomy fails there.

### 1.2 Closure properties and similarity

*Needs:* 1.1.

- **Products** (`IsHypergeometricTerm.mul`; Kauers–Paule, p. 92): with `(pp', qq')`.
- **Reciprocals** (`IsHypergeometricTerm.inv`; Kauers–Paule, p. 92, for terms without zeros). In
  characteristic `0`, `t⁻¹` is a hypergeometric term for every hypergeometric `t`, with Lean's
  `0⁻¹ = 0`. Route: by the dichotomy, `t` is eventually zero (and so is `t⁻¹`) or eventually
  nonzero, and then `q(k) t(k + 1)⁻¹ = p(k) t(k)⁻¹` with `q ≠ 0`; conclude by 1.1. Scalar
  multiples and quotients follow from `mul` and `inv`.
- **Dilations** (`IsHypergeometricTerm.comp_mul_add`; Kauers–Paule, p. 92). For `u v : ℕ`,
  `k ↦ t(uk + v)` is a hypergeometric term, with `∏_{i<u} p(uX + v + i)` and
  `∏_{i<u} q(uX + v + i)`; for `u = 0` the sequence is constant.
- **Sums and similarity** (`IsHypergeometricTerm.isHypergeometricTerm_add_iff`; Kauers–Paule,
  p. 93). In characteristic `0`, for eventually nonzero hypergeometric `s`, `t`, the sum `s + t`
  is a hypergeometric term if and only if `s` and `t` are similar: `P(k) s(k) = Q(k) t(k)` for
  all `k` with `P, Q ≠ 0`. Route: if `s = (Q/P) t` then `s + t = ((P + Q)/P) t` eventually; if
  `s + t` has shift quotient `r''` and `s`, `t` have `r`, `r'`, then
  `(r − r'') s = (r'' − r') t` eventually, and the three cases `r = r''`, `r' = r''`, neither
  give similarity or a contradiction with eventual nonvanishing (if `r = r' = r''` then `s/t` is
  eventually constant). Exceptional `k` are absorbed as in 1.1.

**Checks.**
- `k ↦ k! + 1` is not a hypergeometric term: `k!` and `1` are eventually nonzero and not
  similar, since `k!` grows faster than every rational function. Directly: a relation
  `p(k)((k + 1)! + 1) = q(k)(k! + 1)` divided by `k!` gives
  `(k + 1)p(k) − q(k) = (q(k) − p(k))/k!`, so `q = (X + 1)p` and then `k p(k) = 0` for large `k`.
- Negative control for the nonvanishing hypotheses of the iff: the indicator `s` of `{0}` and
  `t = 1` have hypergeometric sum `s + t`, but `P(k) s(k) = Q(k)` for all `k ≥ 1` forces `Q = 0`.

### 1.3 Standard terms

*Needs:* Mathlib `Nat.choose_succ_right_eq`, `ascPochhammer_succ_eval`.

Each with explicit `(p, q)`, in characteristic `0`:
- `isHypergeometricTerm_pow`: `zᵏ`, with `(1, z)`;
- `isHypergeometricTerm_eval`: `P(k)` for `P : K[X]`, with `(P, P(X + 1))` (with `(1, 0)` if
  `P = 0`);
- `isHypergeometricTerm_factorial`: `k!`, with `(1, X + 1)`;
- `isHypergeometricTerm_ascPochhammer_eval`: `(a)ₖ`, with `(1, X + a)`, by
  `ascPochhammer_succ_eval`;
- `isHypergeometricTerm_choose`: `C(n, k)` as a function of `k`, with `(X + 1, n − X)`, by
  `Nat.choose_succ_right_eq`.

With 1.2 the terms `∏(aᵢ)ₖ/∏(bⱼ)ₖ · zᵏ/k!` of a generalized hypergeometric series are
hypergeometric terms (Kauers–Paule, p. 96).

**Checks.**
- `(k + 1) C(n, k + 1) = (n − k) C(n, k)` for all `k ∈ ℕ`, including `k ≥ n`, where both sides
  are `0` (checked for `n ≤ 6`, `k < 15`).
- `(1/3)_{k+1} = (1/3 + k) (1/3)ₖ` for `k < 10`.

### 1.4 First-order recurrences

*Needs:* 1.1; Mathlib `LinearMap.pi`.

- **The recurrence operator** (`firstOrderRecurrenceMap`): the `K`-linear map
  `t ↦ (p(k) t(k + 1) − q(k) t(k))ₖ` on `ℕ → K`, so that `IsHypergeometricTerm t` says that `t`
  is in its kernel for some `p ≠ 0`.
- **Dimension bound** (`finrank_ker_firstOrderRecurrenceMap_le`; adapted from Kauers–Paule, p. 94).
  In characteristic `0`, for `p ≠ 0` the kernel is finite-dimensional of dimension at most `s + 1`,
  where `s` is the number of `n ∈ ℕ` with `p(n) = 0`. Route: a solution is determined by `t(0)` and
  the values `t(nᵢ + 1)` after the singularities `nᵢ`.
- **Dimension** (`finrank_ker_firstOrderRecurrenceMap_eq`). If moreover `q(nᵢ) = 0` at every
  natural root `nᵢ` of `p`, the dimension is `s + 1`: those `s + 1` values are free.
  Kauers–Paule, p. 94, impose the recurrence only at the `k` with `p(k) ≠ 0`; under that
  convention the dimension is `s + 1` with no condition on `q`. Here the relation is required at
  every `k`, and at a singularity `nᵢ` it then reads `q(nᵢ) t(nᵢ) = 0`, which can lower the
  dimension. The condition on `q` is sufficient, not necessary.

**Checks.**
- `p = X`, `q = 1`: the recurrence forces `t(0) = 0`, and the kernel has dimension `1 < s + 1 = 2`
  (negative control for the condition on `q`).
- `p = X − 2`, `q = X − 1`: `q(2) ≠ 0`, but `t(2) = q(1) t(1)/p(1) = 0` is forced anyway, and the
  dimension is `2 = s + 1`.
- `p = X`, `q = X`: dimension `2` (on `[0, 40]`).
- `p = X(X − 2)`, `q = X(X − 2)(X + 5)`: dimension `3` (on `[0, 40]`).
- `p = X(X − 2)`, `q = 1`: dimension `1` (on `[0, 40]`).

### Dependencies

Mathlib only.

## Layer 2: Gosper–Petkovšek forms

### 2.1 Shifts of polynomials and Gosper forms

*Needs:* Mathlib `Polynomial.natDegree_comp`, `Polynomial.leadingCoeff_comp`,
`Polynomial.nextCoeff`, `Polynomial.isCoprime_iff_aeval_ne_zero`,
`Polynomial.resultant_eq_zero_iff`.

- **The second coefficient of a shift** (`Polynomial.nextCoeff_comp_X_add_C`). `f(X + r)` has
  the degree and leading coefficient of `f` (Mathlib's `natDegree_comp` and `leadingCoeff_comp`),
  and its `nextCoeff` (Mathlib's `Polynomial.nextCoeff`: the coefficient of `X^{d−1}`,
  `d = deg f`, for `d ≥ 1`, and `0` for constants) is `nextCoeff f + d r lc(f)`.
- **Finitely many bad shifts** (`Polynomial.finite_setOf_not_isCoprime_comp_X_add_C`). In
  characteristic `0`, for `f, g ≠ 0` the set of `h ∈ ℕ` with `gcd(f(X), g(X + h)) ≠ 1` is finite.
  Route: by `Polynomial.isCoprime_iff_aeval_ne_zero` a common factor gives roots `α` of `f` and
  `β` of `g` in a splitting field with `β = α + h`, and each of the finitely many pairs fixes `h`.
  Equivalently (`Polynomial.resultant_eq_zero_iff`) these are the `h` at which the resultant of
  `f(X)` and `g(X + h)` vanishes, the set computed in Step 2.1 of Gosper's algorithm
  (Petkovšek–Wilf–Zeilberger, p. 82).
- **Gosper forms** (`IsGosperForm`; Petkovšek–Wilf–Zeilberger, (5.2.3)–(5.2.4), p. 77) and
  **Gosper–Petkovšek forms** (`IsGosperPetkovsekForm`; Theorem 5.3.1, p. 84): a Gosper form with
  `b`, `c` monic, `gcd(a, c) = 1` and `gcd(b, c(X + 1)) = 1`. Kauers–Paule, p. 101, use the
  equivalent "Gosper form" `p(x + 1)/p(x) · q(x)/r(x + 1)`.

**Checks.**
- `f = X`, `g = X − 3`: the only `h ≤ 50` with `gcd(f, g(X + h)) ≠ 1` is `h = 3`.
- Negative control for characteristic `0`: over the field with `5` elements, `X` and `X + h`
  share a factor for every `h ≡ 0 (mod 5)`, an infinite set.
- Second coefficient: for `f = X³ + 2X² + 5` and `r = 3`, the coefficient of `X²` in `f(X + 3)`
  is `11 = 2 + 3 · 3 · 1`.
- Negative control for the factor `d` in the second coefficient: with `(d − 1) r` in place of
  `d r` the same instance would give `2 + 2 · 3 = 8 ≠ 11`.
- Second coefficient of a constant: for `f = 7` both sides are `0`. With `coeff (d − 1)` in place
  of `nextCoeff` both sides would be the constant term `7` (`d − 1 = 0` in `ℕ`).
- `IsGosperForm (X(X + 1)) (X + 3) 1 X ((X + 1)(X + 2))`: the identity
  `(X + 3) · X · (X + 1)(X + 2) = X(X + 1) · (X + 2)(X + 3)` holds and `1` is shift-coprime to
  everything.
- Negative control for shift-coprimality: `a = X + 3`, `b = X(X + 1)`, `c = 1` satisfy the
  identity for `q/p = (X + 3)/(X(X + 1))`, but `a` and `b(X + h)` share the factor `X + 3` at
  `h = 2` and `h = 3`, so this is not a Gosper form.
- Negative control for `c ≠ 0`: `a = b = 1`, `c = 0` satisfy the identity and shift-coprimality
  for every `p`, `q`.

### 2.2 Existence

*Needs:* 2.1.

- **Theorem** (`exists_isGosperPetkovsekForm`; Petkovšek–Wilf–Zeilberger, Theorem 5.3.1, p. 84,
  stated there in characteristic `0`). Over every field, for `p ≠ 0` the rational function `q/p` has
  a Gosper–Petkovšek form; for `q = 0` it is `(0, 1, 1)`. Route: among the triples with
  `q b c = p a c(X + 1)`, `b`, `c` monic, minimize `deg a + deg b` and then `deg c`. If `a` and
  `b(X + h)` have a common monic irreducible factor `u`, replacing `a`, `b`, `c` by `a/u`,
  `b/u(X − h)`, `c ∏_{j=1}^{h} u(X − j)` keeps the ratio and lowers `deg a + deg b`; a common factor
  of `a` and `c`, or of `b` and `c(X + 1)`, is removed in the same way at the cost of `deg c`. No
  step uses the characteristic. Step 2.2 of Gosper's algorithm (p. 82) constructs the same form by
  successive gcds over the bad shifts in increasing order.

**Checks.**
- Petkovšek–Wilf–Zeilberger, Example 5.3.2, p. 85: `r = (X + 3)/(X(X + 1))` has the
  Gosper–Petkovšek form `a = 1`, `b = X`, `c = (X + 1)(X + 2)`.
- `q/p = (X + 1)/1` (the term `k!`) has the Gosper–Petkovšek form `a = X + 1`, `b = c = 1`.
- Negative control for monicity: `a = X + 1`, `b = 1`, `c = 2` satisfy the identity
  `(X + 1) · 1 · 2 = 1 · (X + 1) · 2` and all coprimality conditions, so they form a Gosper form,
  but not a Gosper–Petkovšek form, since `c` is not monic.

### 2.3 Divisibility and uniqueness

*Needs:* 2.1, 2.2; Mathlib `Polynomial.isCoprime_iff_aeval_ne_zero`.

- **Lemma** (`dvd_of_mul_comp_eq`; Petkovšek–Wilf–Zeilberger, Lemma 5.3.1, p. 84). In
  characteristic `0`, if `c ≠ 0`, `gcd(a, c) = gcd(b, c(X + 1)) = 1`, `A`, `B` are shift-coprime
  and `(a/b) c(X + 1)/c = (A/B) C(X + 1)/C` (with denominators cleared), then `c ∣ C`. The
  source's quotient `c(X + 1)/c` presupposes `c ≠ 0`; the cleared form states it. Route
  (pp. 84–85): with `d = c/gcd(c, C)`, `d ∣ B d(X + 1)` and `d(X + 1) ∣ A d`; iterating,
  `d ∣ B(X)⋯B(X + m − 1) d(X + m)` and `d ∣ A(X − 1)⋯A(X − m) d(X − m)`; for large `m`,
  `d(X ± m)` is coprime to `d` by 2.1, and the two products are coprime, so `d` is a unit.
- **Uniqueness** (`IsGosperPetkovsekForm.unique`; Corollary 5.3.1, p. 85). In characteristic `0`,
  for `p ≠ 0`, two Gosper–Petkovšek forms of `q/p` coincide.
- **Least denominator** (`IsGosperPetkovsekForm.dvd_of_isGosperForm`; Corollary 5.3.2, p. 85).
  In characteristic `0`, for `p ≠ 0`, the `c` of the Gosper–Petkovšek form divides the `C` of every
  Gosper form of `q/p`; so its degree is least.

**Checks.**
- Petkovšek–Wilf–Zeilberger, p. 86, gives for `r = (X + 3)/(X(X + 1))` a family of Gosper forms
  with a parameter `k ≥ 1`; at `k = 4`, `A = X − 4`, `B = X(X − 3)`,
  `C = (X + 1)(X + 2)(X − 4)` is a Gosper form but not a Gosper–Petkovšek form
  (`gcd(A, C) = X − 4`), and `c = (X + 1)(X + 2)` divides `C`.

### Dependencies

Mathlib only.

## Layer 3: Gosper's algorithm

### 3.1 Gosper-summable terms

*Needs:* Layer 1; Mathlib `fwdDiff`, `Finset.sum_range_sub`.

- **Definition** (`IsGosperSummable`; Petkovšek–Wilf–Zeilberger, (5.1.3), p. 76):
  `t = fwdDiff 1 z` for a hypergeometric term `z`. Then `∑_{k<n} t(k) = z(n) − z(0)`
  (`Finset.sum_range_sub`).
- **Eventual form** (`isGosperSummable_iff_eventually`). It suffices that
  `z(k + 1) − z(k) = t(k)` for large `k`. Route: redefine `z` below the threshold `N` by
  `z(k) = z(N) − ∑_{k≤j<N} t(j)`; the new sequence is eventually equal to `z`, hence
  hypergeometric by 1.1.
- **Gosper-summable terms are hypergeometric** (`IsGosperSummable.isHypergeometricTerm`). Route:
  with `p z(k + 1) = q z(k)`, `p(k) t(k) = (q − p)(k) z(k)`; if `q ≠ p` this gives the relation
  `p(X + 1)(q − p)p` against `(q − p)(X + 1) q p`; if `q = p`, then
  `p(k) p(k + 1) t(k + 1) = 0` for all `k`.

**Checks.**
- An eventually zero `t` is Gosper-summable: its partial sums are eventually constant, and
  eventually constant sequences are hypergeometric by 1.1.
- `k · k!` is Gosper-summable with `z(k) = k!` (3.4).
- Negative controls: `k!` and `1/(k + 1)` are hypergeometric but not Gosper-summable. For
  `1/(k + 1)`, `p = X + 2`, `q = X + 1` has the Gosper form `a = X + 1`, `b = X + 2`, `c = 1`, and
  `(X + 1)(x(X + 1) − x) = 1` has no polynomial solution (none of degree `≤ 1`, the bound of 3.5).

### 3.2 Rationality of the antidifference

*Needs:* 3.1; Mathlib `Polynomial.eq_zero_of_infinite_isRoot`.

- **Theorem** (`IsHypergeometricTerm.exists_eval_mul_eq_eval_mul`; Petkovšek–Wilf–Zeilberger,
  (5.2.1), p. 77; Kauers–Paule, Section 5.4, p. 99). In characteristic `0`, if `z` is a
  hypergeometric term, `fwdDiff 1 z = t` and `t(k) ≠ 0` for infinitely many `k`, there are
  `u` and `v ≠ 0` with `v(k) z(k) = u(k) t(k)` for all `k`. Route: from `p z(k + 1) = q z(k)`,
  `(q − p)(k) z(k) = p(k) t(k)`; take `v = q − p`, `u = p`, and `v ≠ 0` since otherwise `p`
  vanishes at the infinitely many `k` with `t(k) ≠ 0`.

**Checks.**
- Negative control for the hypothesis on `t`: the indicator `t` of `{0}` has the hypergeometric
  antidifference `z = 1_{k ≥ 1}` (`k z(k + 1) = k z(k)`), and `v(k) z(k) = u(k) t(k)` for all `k`
  forces `v(k) = 0` for every `k ≥ 1`, so `v = 0`.

### 3.3 Gosper's equation

*Needs:* 2.1, 3.2; Mathlib `Polynomial.taylor_apply`, `Polynomial.isCoprime_iff_aeval_ne_zero`.

- **The operator** (`gosperOp`, with `gosperOp_apply`): `x ↦ a · x(X + 1) − b(X − 1) · x`,
  a `K`-linear map built from Mathlib's `taylor 1`.
- **Rational solutions are polynomials** (`natDegree_eq_zero_of_gosper_eq`;
  Petkovšek–Wilf–Zeilberger, Theorem 5.2.1, p. 78). In characteristic `0`, if `a`, `b` are
  shift-coprime and `x = f/g` with `f`, `g` coprime and `g ≠ 0` solves Gosper's equation, in the
  cleared form `a f(X + 1) g − b(X − 1) f g(X + 1) = c g g(X + 1)`, then `g` is constant. Route
  (p. 78), with roots in a splitting field in place of irreducible factors: if `g` is not
  constant, take `N` largest with `g`, `g(X + N)` sharing a root; then `a` and `b(X + N)` share a
  root.

The reduction (pp. 77–78): a hypergeometric solution `z = y t` of `z(k + 1) − z(k) = t(k)` gives
`r(X) y(X + 1) − y(X) = 1` for the rational `y` of 3.2, and the substitution
`y = b(X − 1) x/c` turns it into Gosper's equation `gosperOp a b x = c` for a Gosper form
`(a, b, c)` of `r`.

### 3.4 Soundness and completeness

*Needs:* 1.2, 1.3, 3.1–3.3.

- **Soundness** (`IsGosperForm.sub_eq`; Petkovšek–Wilf–Zeilberger, p. 79). Let `(a, b, c)` be a
  Gosper form of `q/p`, `p(k) t(k + 1) = q(k) t(k)` for all `k`, and `gosperOp a b x = c`. At every
  `k` with `p(k) ≠ 0`, `c(k) ≠ 0` and `c(k + 1) ≠ 0`, the sequence
  `z(k) = b(k − 1) x(k) t(k)/c(k)` satisfies `z(k + 1) − z(k) = t(k)`, over every field. Route:
  evaluate Gosper's equation at `k` and use `b(k) c(k) t(k + 1) = a(k) c(k + 1) t(k)`.
- **Gosper's theorem** (`IsGosperForm.isGosperSummable_iff`; Petkovšek–Wilf–Zeilberger,
  Section 5.2, pp. 77–79; Kauers–Paule, Section 5.4, pp. 99–101). In characteristic `0`, let
  `p ≠ 0`, let `(a, b, c)` be a Gosper form of `q/p`, let `p(k) t(k + 1) = q(k) t(k)` for all `k`
  and `t(k) ≠ 0` for infinitely many `k`. Then `t` is Gosper-summable if and only if
  `gosperOp a b x = c` for some polynomial `x`. Route: if `x` solves the equation, the `z` of
  the soundness statement is a rational multiple of `t`, hence hypergeometric (1.2, 1.3), and is an
  antidifference for large `k`; conclude by 3.1. Conversely, 3.2 gives `z = (u/v) t`, the
  telescoping equation becomes a polynomial identity in `u`, `v` (it holds at infinitely many
  `k`), `x = c u/(b(X − 1) v)` solves the cleared Gosper equation, and Theorem 5.2.1 (3.3) makes it
  a polynomial.

**Checks.**
- `t(k) = k!` (Example 5.5.1, p. 88): `a = X + 1`, `b = c = 1`; Gosper's equation has no
  polynomial solution of degree `≤ 1`, the bound of 3.5, so `k!` is not Gosper-summable.
- `t(k) = k · k!` (Example 5.5.2, p. 89): `a = X + 1`, `b = 1`, `c = X`, `x = 1`, `z(k) = k!`;
  `∑_{k<6} k · k! = 719 = 6! − 1`.
- `t(k) = (4k + 1) k!/(2k + 1)!` (Example 5.2.1, p. 80): `p = 2(4X + 1)(2X + 3)`, `q = 4X + 5`
  has the Gosper form `a = 1`, `b = 2(2X + 3)`, `c = 4X + 1`.
- Example 5.2.1: Gosper's equation has the solution `x = −1`, and soundness gives
  `z(k) = −2 k!/(2k)!`.
- Example 5.2.1: `z(0), …, z(3) = −2, −1, −1/6, −1/60`.
- Example 5.2.1: `z(k + 1) − z(k) = t(k)` for `k < 12`.
- `t(k) = (−1)ᵏ C(1/2, k)` over `ℚ` (Kauers–Paule, p. 102, with `m = 1/2`): `a = X − 1/2`,
  `b = X + 1`, `c = 1`, `x = −2`, `z(k) = −2k t(k)`; `∑_{k<5} t(k) = 35/128 = z(5) − z(0)`,
  which is `C(−1/2, 4)`.
- Negative control for `c(k + 1) ≠ 0` in the soundness statement: with `t(k) = k − 5`,
  `p = X − 5`, `q = X − 4`, the Gosper form `a = b = 1`, `c = X − 5` and the solution
  `x = (X² − 11X)/2`, at `k = 4` only `c(k + 1) ≠ 0` fails (`p(4) = c(4) = −1`, `c(5) = 0`), and
  with the junk value `z(5) = x(5) t(5)/0 = 0`, `z(5) − z(4) = 14 ≠ t(4) = −1`.
- Negative control for infinitely many nonzero values in Gosper's theorem: the indicator `t` of
  `{0}` satisfies the relation with `p = X`, `q = X(X + 1)`, which has the Gosper form
  `a = X + 1`, `b = c = 1`; `t` is Gosper-summable (`z = 1_{k ≥ 1}`, 3.2), but
  `(X + 1) x(X + 1) − x = 1` has no polynomial solution (none of degree `≤ 1`, the bound).

### 3.5 Degree bounds and the decision theorem

*Needs:* 2.1, 3.3, 3.4; Mathlib `Polynomial.degreeLT`, `Polynomial.nextCoeff`.

- **Case 1** (`natDegree_add_max_of_gosperOp_eq`; Petkovšek–Wilf–Zeilberger, Section 5.4,
  pp. 86–87). If `x ≠ 0`, `gosperOp a b x = c` and `deg a ≠ deg b` or `lc a ≠ lc b`, then
  `deg x + max(deg a, deg b) = deg c` and `c ≠ 0`: the leading terms do not cancel.
- **Case 2** (`natDegree_cases_of_gosperOp_eq`; p. 87). If `x ≠ 0`, `deg a = deg b` and
  `lc a = lc b = λ`, then either `deg x + deg a = deg c + 1` and `c ≠ 0`, or
  `deg x · λ = B − A`, where `A = nextCoeff a` and `B = nextCoeff (b(X − 1))`, the coefficients
  of `X^{deg a − 1}` in `a` and in `b(X − 1)` when `deg a ≥ 1` ((5.4.1)–(5.4.3)), and `0` when
  `deg a = 0`. Route: expand to the second-highest coefficient with 2.1.
- **The bound** (`gosperDegreeBound`, `natDegree_le_gosperDegreeBound`): for `a ≠ 0` in
  characteristic `0`, every solution has degree at most `max(deg c + 1, d₀)`, where `d₀` is the
  natural number with `d₀ λ = B − A` if there is one and `0` otherwise. This coarsens the
  candidate degrees of Step 3.1, p. 88 (`deg c − max(deg a, deg b)`, `deg c − deg a + 1` and
  `(B − A)/λ`).
- **Decision theorem** (`IsGosperForm.isGosperSummable_iff_exists_natDegree_le`). Under the
  hypotheses of Gosper's theorem, `t` is Gosper-summable if and only if Gosper's equation has a
  solution of degree at most `gosperDegreeBound a b c`. Route: 3.4 and the bound; `a ≠ 0` because
  otherwise `b` is a unit, `q = 0` and `t` is eventually zero.

- **The homogeneous equation** (`finrank_ker_gosperOp_le_one`). For `a ≠ 0` in characteristic
  `0`, the kernel of `gosperOp a b` has dimension at most `1`. Route: in Case 1 the kernel is
  `0`, since a nonzero `x` gives `c ≠ 0`; in Case 2 every nonzero element has the degree `d`
  with `d λ = B − A`, and a combination of two of them with the leading terms cancelled has lower
  degree.

In other words, `c` lies in the image under `gosperOp a b` of the finite-dimensional space
`degreeLT K (gosperDegreeBound a b c + 1)`: Gosper-summability is decided by a finite linear
system.

**Checks.**
- Example 5.4.1, p. 88: `a = X`, `b = X + 2`, `c = 1`; the solutions are `x = CX − 1` for all `C`,
  of degrees `0` and `1`, both candidates of Case 2.
- Example 5.4.1: `A = 0`, `B = 1`, `λ = 1`, so `d₀ = 1` and the bound is `max(0 + 1, 1) = 1`.
- Example 5.4.1: the kernel of `gosperOp X (X + 2)` is the span of `X`.
- `a = b = 1`: the kernel of `x ↦ x(X + 1) − x` is the constants.
- Case 1: `gosperOp X² X (X + 1) = X³ + X² + 1`, and `deg x + max(deg a, deg b) = 3 = deg c`.
- Case 2, first alternative: `gosperOp (X + 1) (X + 3) X² = X² + 3X + 1`, and
  `deg x + deg a = 3 = deg c + 1`.
- Case 2, second alternative: `gosperOp (X + 1) (X + 3) X = 1`; here `A = 1`, `B = 2`, `λ = 1`,
  and `deg x · λ = 1 = B − A`; the bound `max(0 + 1, 1) = 1` is attained.
- `gosperOp X (X + 3) (X² + X + 1) = −2`: here `A = 0`, `B = 2`, `λ = 1`, so `d₀ = 2` and
  `gosperDegreeBound X (X + 3) (−2) = max(0 + 1, 2) = 2`, attained by `x`.
- Negative control for the sign convention of `gosperDegreeBound`: with `A − B = −2` in place of
  `B − A` there is no `d₀ ∈ ℕ`, and the bound would be `1 < deg x = 2`.
- The kernel of `gosperOp X (X + 3)` is the span of `X(X + 1)`, of degree `d₀ = 2`.
- Negative control for `a ≠ 0` in the bound: `gosperOp 0 0 = 0`, so every `x` solves the
  equation with `c = 0`.

### Dependencies

Layers 1 and 2.

## Layer 4: bivariate hypergeometric terms

### 4.1 Rational functions of two variables

*Needs:* Mathlib `IsFractionRing.liftAlgHom`, `IsFractionRing.div_surjective`.

- **Vocabulary** (`RatFunc₂`, `RatFunc₂.polyShift`, `RatFunc₂.polyShift_injective`,
  `RatFunc₂.shift`, `RatFunc₂.polyN`, `evalNK`): the fraction field, the shifts of polynomials
  and of rational functions, polynomials in `n` alone, and values at `(n, k) : ℕ × ℤ`.
- **Shifts compose** (`RatFunc₂.shift_shift`, `RatFunc₂.shift_zero_zero`):
  `shift s t ∘ shift s' t' = shift (s + s') (t + t')` and `shift 0 0 = id`; so every shift is an
  automorphism.
- **Invariants of the `k`-shift** (`RatFunc₂.exists_eq_polyN_div_of_shift_eq`). In
  characteristic `0`, a rational function `r` with `r(n, k + 1) = r(n, k)` is `p(n)/q(n)`. Route:
  with `r = f/g`, `f(n, k + i) g(n, k) = f(n, k) g(n, k + i)` for `i ∈ ℕ`; choose `m ∈ ℕ` with
  `g(n, m) ≠ 0`; then `f(n, k) g(n, m) − f(n, m) g(n, k)` vanishes at `k = m, m + 1, …` and hence
  identically.

**Checks.**
- `shift 1 0 (n/k) = (n + 1)/k`.
- `shift 0 0 (n/k) = n/k`.
- `shift 1 2 (shift 3 (−1) R) = shift 4 1 R` for `R = nk/(n + k)`.
- `polyShift 1 0 (nk) = (n + 1)k`.
- `polyShift 2 (−1) (n² + k) = n² + 4n + k + 3`.
- Negative control for the direction of `polyShift`: `polyShift 1 0 n = n + 1`, not `n − 1`.
- `polyShift 0 0 (nk) = nk`.
- `polyN (X² + 1) = n² + 1` is fixed by `shift 0 1`; negative control: `n/k` is not, as
  `n/(k + 1) ≠ n/k`.
- `evalNK 2 (−1) (nk + 1) = −1`.
- `evalNK 0 (−2) (k²) = 4`: negative values of `k` are cast from `ℤ`.
- Negative control for the order of the coordinates: `evalNK 2 (−1) (n − k) = 3`; with `n` and
  `k` swapped it would be `−3`.
- `polyN X = n`, not `k`.
- `polyN (X(X + 1)) = n(n + 1)`: `polyN` is multiplicative.

### 4.2 Bivariate hypergeometric terms

*Needs:* 4.1; Mathlib `IsRelPrime`.

- **Shift quotients** (`HasShiftQuotients`; adapted from Kauers–Paule, p. 93: cleared, with reduced
  representations, and with `k ∈ ℤ` where Kauers–Paule take `n, k ∈ ℕ`). `F : ℕ → ℤ → K` has the
  shift quotients `u, v ∈ RatFunc₂ K` if there are reduced representations `u = P₁/Q₁`, `v = P₂/Q₂`
  (`IsRelPrime P₁ Q₁` and `IsRelPrime P₂ Q₂` in the factorial ring `MvPolynomial (Fin 2) K`) with
  `Q₁(n, k) F(n + 1, k) = P₁(n, k) F(n, k)` and `Q₂(n, k) F(n, k + 1) = P₂(n, k) F(n, k)` at every
  `(n, k)`. `F` is a **bivariate hypergeometric term** (`IsHypergeometricTerm₂`) if it has shift
  quotients. Kauers–Paule ask for `F(n + 1, k) = u(n, k) F(n, k)` wherever `u(n, k)` is defined, and
  likewise for `v`. A reduced representation is unique up to a unit. In characteristic `0`, where
  distinct lattice points are distinct points of `K²`, two relatively prime polynomials in two
  variables have finitely many common zeros, so the cleared relations constrain `F` at all but
  finitely many points; this is a remark, not a target. On the rest of the zero curve of `Q₁` they
  say `F(n, k) = 0`, which Kauers–Paule do not require, and likewise for `Q₂`. Without reducedness a
  common factor of `P₁` and `Q₁` could vanish on a whole line, where the relation reads `0 = 0`
  (Checks).
- **Compatibility** (`HasShiftQuotients.compat`; Kauers–Paule, p. 93). If the nonzero values of
  `F` lie on no algebraic curve (for every `D ≠ 0` some `(n, k)` has `F(n, k) ≠ 0` and
  `D(n, k) ≠ 0`), then `u(n, k + 1) v(n, k) = v(n + 1, k) u(n, k)`. Route: at a point where `F` and
  the four denominators do not vanish, the two paths to `F(n + 1, k + 1)` give the identity, so
  its cleared numerator times the denominators vanishes on the nonzero values of `F`.

**Checks.**
- `F(n, k) = C(n, k)` (zero for `k < 0` or `k > n`) has the shift quotients
  `u = (n + 1)/(n − k + 1)`, `v = (n − k)/(k + 1)`, with the relations at every `(n, k) ∈ ℕ × ℤ`
  (checked for `n ≤ 8`, `−4 ≤ k ≤ 12`).
- These `u`, `v` satisfy the compatibility identity.
- The nonzero values `0 ≤ k ≤ n` of `C(n, k)` lie on no algebraic curve.
- Negative control for `[CharZero K]`: over the field with `ℓ` elements, `P₁ = P₂ = n^ℓ − n`
  and `Q₁ = Q₂ = k^ℓ − k` are relatively prime (products of distinct linear factors in `n` and
  in `k`) and vanish at every point of `ℕ × ℤ`, so without `[CharZero K]` every `F` would have
  the shift quotients `u = v = (n^ℓ − n)/(k^ℓ − k)`.
- Negative control for the density hypothesis of `compat`: `F = 0` has every pair `(u, v)` as
  shift quotients, among them `u = k`, `v = 1`, for which `u(n, k + 1) v = k + 1 ≠ k = v u`.
- `1/(n² + k² + 1)` is a bivariate hypergeometric term that is not proper
  (Petkovšek–Wilf–Zeilberger, p. 65; Kauers–Paule, p. 94).
- Negative control for reducedness: over `ℚ`, `F(n, k) = [n = 0] g(k)` with `g(k) = k! + 1` for
  `k ≥ 0` and `g(k) = 1` for `k < 0` is not a bivariate hypergeometric term. At `n = 0` the second
  relation reads `Q₂(0, k) g(k + 1) = P₂(0, k) g(k)`. A relation
  `T(k) ((k + 1)! + 1) = S(k) (k! + 1)` for all `k ≥ 0` reads `k! ((k + 1) T − S)(k) = (S − T)(k)`,
  so by growth `S = (X + 1) T` and then `X T = 0`: `S = T = 0`. Hence `P₂(0, ·)` and `Q₂(0, ·)`
  vanish, and `n` divides both `P₂` and `Q₂`, against `IsRelPrime P₂ Q₂`.
- Without `IsRelPrime` the same `F`, and every `[n = 0] g(k)`, would qualify with `u = v = 1`
  and `P₁ = Q₁ = P₂ = Q₂ = n`: both relations read `0 = 0`.

### 4.3 Proper hypergeometric terms

*Needs:* 4.1, 4.2; Mathlib `ascPochhammer_succ_eval`.

- **Data** (`ProperHypergeometricTerm`, `ProperHypergeometricTerm.linearForm`;
  Petkovšek–Wilf–Zeilberger, (4.4.1), p. 64; Kauers–Paule, p. 94).
- **Factorial ratios** (`factorialRatio`, `factorialRatio_add`, `factorialRatio_ne_zero`).
  `(ℓ + d)!/ℓ!` is `(ℓ + 1)_d` for `d ≥ 0` and `1/(ℓ + d + 1)_{−d}` for `d < 0`; when `ℓ + m ≠ 0`
  for all `m ∈ ℤ` (as for `ℓ = aᵢn + bᵢk + cᵢ` with `(aᵢ, bᵢ) ≠ (0, 0)` in `RatFunc₂ K` in
  characteristic `0`), `(ℓ + d + e)!/ℓ! = ((ℓ + d)!/ℓ!) ((ℓ + d + e)!/(ℓ + d)!)` and the ratio is
  nonzero.
- **Shift ratios** (`ProperHypergeometricTerm.shiftRatio`, `shiftRatio_add`,
  `shiftRatio_ne_zero`): `F(n + s, k + t)/F(n, k)` in `RatFunc₂ K` for `s, t ∈ ℕ`; the cocycle
  identity `ρ(s + s', t + t') = ρ(s', t')(n + s, k + t) ρ(s, t)` in characteristic `0`; for `P ≠ 0`
  the ratio `ρ(s, t)` is nonzero when `z ≠ 0` or `t = 0`, and `ρ(0, 0) = 1`. For `P = 0` every
  ratio is `0`, and for `z = 0` every `ρ(s, t)` with `t ≥ 1` is `0`. (Petkovšek–Wilf–Zeilberger,
  (4.4.1), take `z` to be an indeterminate.) The cocycle identity
  makes the shift quotients `ρ(1, 0)`, `ρ(0, 1)` compatible.

A function `F : ℕ → ℤ → K` realizes the data when `HasShiftQuotients F (ρ(1, 0)) (ρ(0, 1))`.

**Checks.**
- The data `P = 1`, numerator `(1, 0, 0)`, denominators `(0, 1, 0)`, `(1, −1, 0)`, base `1` (that
  is, `n!/(k!(n − k)!)`) have `ρ(1, 0) = (n + 1)/(n − k + 1)` and `ρ(0, 1) = (n − k)/(k + 1)`, the
  shift quotients of 4.2, so `C(n, k)` realizes them.
- The functions that realize the binomial data are exactly the multiples `c C(n, k)`, `c ∈ K`:
  the second relation at `k = −1` gives `F(n, −1) = 0`, then `F(n, k) = 0` for `k < 0` and for
  `k > n`, and `F(n, k) = C(n, k) F(n, 0)` for `0 ≤ k ≤ n`; the first relation at `k = 0` gives
  `F(n + 1, 0) = F(n, 0)`.
- For the binomial data, `ρ(2, 1) = ρ(1, 1)(n + 1, k) ρ(1, 0)`.
- The data `P = 1`, numerator `(1, 1, 0)`, denominators `(1, 0, 0)`, `(0, 1, 0)`, base `1` (that
  is, `(n + k)!/(n! k!)`) have `ρ(1, 0) = (n + k + 1)/(n + 1)` and `ρ(0, 1) = (n + k + 1)/(k + 1)`,
  and `C(n + k, k)`, zero for `k < 0`, realizes them (checked for `n < 10`, `−14 ≤ k < 12`): the
  denominator `k!` gives the zero at `k = −1`.
- Negative control for "realizes": the data `P = 1`, numerator `(1, 1, 0)`, no denominator,
  base `1` (that is, `(n + k)!`) have `ρ(1, 0) = ρ(0, 1) = n + k + 1`, so a realizing `F` has
  `F(n, k + 1) = (n + k + 1) F(n, k)` and `F(n + 1, k) = (n + k + 1) F(n, k)` on `ℕ × ℤ`. At
  `k = −n − 1` the first gives `F(n, −n) = 0`, hence `F(n, k) = 0` whenever `n + k ≥ 0`. The
  function equal to `(n + k)!` for `n + k ≥ 0` and to `0` elsewhere does not realize the data: at
  `k = −n − 1` the relation reads `1 = 0 · 0`. A numerator factorial whose boundary no
  denominator factorial cancels excludes the classical term.
- `linearForm (1, −1, 0) = n − k`.
- `evalNK 1 (−1) (linearForm (2, 3, 5)) = 2 − 3 + 5 = 4`.
- Negative control for the order of the entries of `linearForm`: `linearForm (1, 0, 0) = n`,
  not `k`.
- Negative control for the sign convention of `factorialRatio`: `(ℓ − 1)!/ℓ! = 1/ℓ`, and
  `factorialRatio ℓ (−1) = 1/ℓ`, not `ℓ`.
- `factorialRatio ℓ 2 = (ℓ + 1)(ℓ + 2)`.
- `factorialRatio ℓ 3 = factorialRatio ℓ (−2) · factorialRatio (ℓ − 2) 5`.
- Negative control for the hypothesis on `ℓ`: at the integer `ℓ = −1`, `factorialRatio (−1) 1`
  is `0`.
- Negative control for `z ≠ 0` in `shiftRatio_ne_zero`: for `P = 1`, no factorials and `z = 0`,
  `ρ(0, 1) = 0` although `P ≠ 0`.

### Dependencies

Mathlib only.

## Layer 5: Sister Celine's theorem and creative telescoping

### 5.1 Sister Celine's theorem

*Needs:* 4.3; Mathlib `MvPolynomial.degreeOf`.

- **Theorem** (`ProperHypergeometricTerm.exists_annihilator`; Petkovšek–Wilf–Zeilberger,
  Theorem 4.4.1, p. 65). In characteristic `0`, let `α` (`nWeight`) and `β`
  (`kWeight`) be the sums of `|aᵢ|, |uᵢ|` and of `|bᵢ|, |vᵢ|`, `I = 2α + 1` and
  `J = deg_k P + 2β(2α + 1)`. There are polynomials `c_{ij}(n)`, `i ≤ I`, `j ≤ J`, not all zero,
  with `∑_{i,j} c_{ij}(n) ρ(j, i) = 0`: the operator `∑ c_{ij}(n) Nʲ Kⁱ` annihilates `F`. Route
  (Section 4.3–4.4): over the box the ratios `ρ(j, i)` have a common denominator, and their
  numerators are polynomials in `k` over `K[n]` of degree at most
  `M = deg_k P + 2(αJ + βI)`; since `(I + 1)(J + 1) > M + 1`, they are linearly dependent over
  `K(n)`. For `P = 0` every `ρ(j, i)` is `0` and `c_{00} = 1` will do.
  Petkovšek–Wilf–Zeilberger state the theorem with backward shifts and the other explicit bounds
  (4.4.3); the bounds here are those of this counting argument.

**Checks.**
- Pascal's rule `C(n + 1, k + 1) − C(n, k + 1) − C(n, k) = 0` on `ℕ × ℤ` is an annihilator of
  `C(n, k)` with `I = J = 1`.
- For the binomial data of 4.3, `nWeight = 2` (from `(1, 0, 0)` and `(1, −1, 0)`).
- For the binomial data of 4.3, `kWeight = 2` (from `(0, 1, 0)` and `(1, −1, 0)`).
- For the binomial data the theorem allows `I = 5`, `J = 20`.
- For data without factorials, `nWeight = kWeight = 0`, so `I = 1` and `J = deg_k P`.
- Negative control for the absolute values in `nWeight`: for `n!/(k − n)!` (numerator
  `(1, 0, 0)`, denominator `(−1, 1, 0)`), `nWeight = 2`, while the signed sum is `0`.
- For `n!/(k − n)!`, `kWeight = 1`.
- Negative control for the absolute values in `kWeight`: with signed coefficients the
  `k`-weight of the binomial data would be `0`, giving `J = 0`; but `ρ(0, 0), …, ρ(0, 5)` are
  linearly independent over `K(n)`, so no annihilator with `J = 0` and `I ≤ 5` exists.

### 5.2 From annihilators to telescopers

*Needs:* 4.1, 4.3, 5.1.

- **Theorem** (`ProperHypergeometricTerm.exists_telescoper_of_annihilator`;
  Petkovšek–Wilf–Zeilberger, proof of Theorem 6.2.1, pp. 107–108). In characteristic `0`, a
  nonzero annihilating operator gives `a₀(n), …, a_J(n)`, not all zero, and `R` with
  `∑ⱼ aⱼ(n) ρ(j, 0) = R(n, k + 1) ρ(0, 1) − R(n, k)`. Route, by induction on the degree in `K`:
  write `L = A(N) + (K − 1) B(N, K)` with `A(N) = L(N, 1)`. If `A ≠ 0`, take `G = −BF`, that is
  `R = −∑ b_{ij}(n) ρ(j, i)`. If `A = 0`, then `L = (K − 1) L'` and `h = L'F/F` satisfies
  `h(n, k + 1) ρ(0, 1) = h`; if `h = 0`, `L'` is an annihilator of lower degree in `K`; otherwise
  `h(n + 1, k) ρ(1, 0)/h` is invariant under the `k`-shift, hence `p(n)/q(n)` by 4.1, and
  `(q(n) N − p(n)) L'` is a nonzero annihilator of lower degree in `K`. For `P = 0`, `a = (1)` and
  `R = 0`.

### 5.3 Zeilberger's theorem

*Needs:* 5.1, 5.2.

- **Theorem** (`ProperHypergeometricTerm.exists_telescoper`; Petkovšek–Wilf–Zeilberger,
  Theorem 6.2.1, p. 107; Kauers–Paule, Theorem 5.1, p. 107). In characteristic `0` every proper
  hypergeometric term has a telescoper: `J`, `a₀(n), …, a_J(n)` not all zero and `R ∈ RatFunc₂ K`
  with `∑ⱼ aⱼ(n) ρ(j, 0) = R(n, k + 1) ρ(0, 1) − R(n, k)`. This is an identity of rational
  functions, the formal quotient of `∑ⱼ aⱼ(n) F(n + j, k) = G(n, k + 1) − G(n, k)`, `G = RF`, by
  `F(n, k)`; its values are the subject of 5.4. Route: 5.1 and 5.2.

### 5.4 Certificates at the values

*Needs:* 4.1, 4.2.

- **Specialization** (`HasShiftQuotients.exists_telescoping`). Let `F` have shift quotients `u`,
  `v`, let `a₀, …, a_J ∈ K[n]` and `R = U/V` with `V ≠ 0`, and suppose
  `∑ⱼ aⱼ(n) ∏_{i<j} u(n + i, k) = R(n, k + 1) v(n, k) − R(n, k)` in `RatFunc₂ K`. Then there is
  `D ≠ 0` such that at every `(n, k)` with `D(n, k) ≠ 0`,
  `∑ⱼ aⱼ(n) F(n + j, k) = G(n, k + 1) − G(n, k)` with `G(n, k) = U(n, k) F(n, k)/V(n, k)`. Route:
  `D` is the product of `V`, `V(n, k + 1)`, `Q₂` and the `Q₁(n + i, k)`, `i < J`; clear these
  denominators in the identity, evaluate, and replace `F(n + j, k)` and `F(n, k + 1)` by the
  shift relations.

For `J = 1`, `a₀ = −1`, `a₁ = 1` this is the certificate check of the WZ method
(Petkovšek–Wilf–Zeilberger, p. 126): a rational `R` with `u − 1 = R(n, k + 1) v − R` makes
`(F, RF)` a WZ pair off the curve `D = 0`.

**Checks.**
- `F = C(n, k)`, `a = (2, −1)`, `R = k/(n − k + 1)`: the rational identity
  `2 − u = R(n, k + 1) v − R` holds, and `2 C(n, k) − C(n + 1, k) = G(n, k + 1) − G(n, k)` with
  `G(n, k) = C(n, k − 1)` at every `(n, k) ∈ ℕ × ℤ`.
- Negative control for `D`: with `G = U F/V` and Lean's `x/0 = 0`, the identity fails exactly at
  the points `k = n` and `k = n + 1` (checked for `n < 8`), where `V(n, k + 1) V(n, k)` vanishes.
  Every `n` has such points, so the specialized `G` never satisfies the hypothesis of 5.5 here;
  the corrected `G(n, k) = C(n, k − 1)` agrees with `U F/V` off `D = 0` and satisfies the identity
  at every `k`.

### 5.5 Recurrences for definite sums

*Needs:* 4.3, 5.3, 5.4 (for the paragraph after the theorem); Mathlib
`Function.HasFiniteSupport`, `finsum_sum_comm`, `finsum_comp_equiv`.

- **Theorem** (`sum_mul_finsum_eq_zero_of_telescoping`; Petkovšek–Wilf–Zeilberger,
  (6.1.3)–(6.1.4), pp. 104–105). Over a commutative ring, if
  `∑ⱼ aⱼ(n) F(n + j, k) = G(n, k + 1) − G(n, k)` for all `k ∈ ℤ` at a given `n`, and
  `F(n + j, ·)` (`j ≤ J`) and `G(n, ·)` have finite support, then `f(m) = ∑ᶠ_k F(m, k)` satisfies
  `∑ⱼ aⱼ(n) f(n + j) = 0`. Route: exchange the finite sums and telescope with `finsum_comp_equiv`.

With 5.3 and 5.4 this gives the recurrence of a definite sum at every `n` where the value identity
holds for every `k ∈ ℤ`: at an `n` with `D(n, k) ≠ 0` for all `k`, the specialized
`G(n, k) = U(n, k) F(n, k)/V(n, k)` qualifies; at the other `n` the identity is a separate
hypothesis, to be verified at the finitely many `k` on the curve (or for a corrected `G`), as in
the Checks below. The finite support of `F(n + j, ·)` and `G(n, ·)` is a hypothesis in either
case. A classical term that does not realize its data, such as `(n + k)!` extended by zero
(Checks of 4.3), is outside 5.4, and the value identity is then verified for it directly at every
`k`; the theorem asks for nothing else.

**Checks.**
- `∑ₖ C(n, k) = 2ⁿ` from `a = (2, −1)` with the corrected `G(n, k) = C(n, k − 1)` of 5.4, which
  satisfies the value identity at every `k ∈ ℤ` and has finite support:
  `2 f(n) − f(n + 1) = 0`.
- Vandermonde: `(n + 1) C(n + 1, k)² − 2(2n + 1) C(n, k)² = G(n, k + 1) − G(n, k)` with
  `G(n, k) = −(3n − 2k + 3) C(n, k − 1)²` on `ℕ × ℤ` (with the opposite sign it fails), so
  `f(n) = ∑ₖ C(n, k)²` satisfies `(n + 1) f(n + 1) = 2(2n + 1) f(n)`; with `f(0) = 1` this gives
  `f(n) = C(2n, n)`, the case `b = −n`, `c = 1` of the Chu–Vandermonde sum of
  [SpecialFunctionsHypergeometric][SFH] 4.2.
- Franel numbers `f(n) = ∑ₖ C(n, k)³ = 1, 2, 10, 56, 346, 2252, …` satisfy the order-`2`
  recurrence `(n + 2)² f(n + 2) = (7n² + 21n + 16) f(n + 1) + 8(n + 1)² f(n)` for `n ≤ 12`.

### Dependencies

Layer 4; Mathlib.

## Layer 6: Wilf–Zeilberger pairs

### 6.1 WZ pairs

*Needs:* none for the definition; 5.3, 5.4 for the remark on telescopers only.

- **Definition** (`IsWZPair`; Petkovšek–Wilf–Zeilberger, (7.1.2), p. 124), for `F G : ℕ → ℤ → E`
  with values in an additive commutative group: `F(n + 1, k) − F(n, k) = G(n, k + 1) − G(n, k)`
  for all `n ∈ ℕ`, `k ∈ ℤ`. WZ pairs form an additive group under pointwise operations. A
  telescoper of 5.3 with `J = 1`, `a₀ = −a₁` gives, after division by `a₁`, the rational identity
  `u − 1 = R(n, k + 1) v − R`; by 5.4 the values satisfy the WZ equation off `D = 0` and where
  `a₁(n) ≠ 0`, and a WZ pair results once `G` satisfies it at the remaining points. The
  certificate `R = G/F` (p. 126) is checked by 5.4.

**Checks.**
- Example 7.1.1, p. 124: `F(n, k) = C(n, k)²/C(2n, n)` and
  `R(n, k) = −k²(3n − 2k + 3)/(2(2n + 1)(n − k + 1)²)`, so that
  `G(n, k) = −(3n − 2k + 3) C(n, k − 1)²/(2(2n + 1) C(2n, n))`: the WZ equation holds on `ℕ × ℤ`
  (`n < 10`, `−3 ≤ k < 14`), and fails without the minus sign.
- `(C(n, k)/2ⁿ, −C(n, k − 1)/2^{n+1})` is a WZ pair on `ℕ × ℤ`.
- Negative control: `(C(n, k), C(n, k − 1))` is not a WZ pair, although `C(n, k − 1)` is the
  certificate `G` of the telescoper `2 C(n, k) − C(n + 1, k)` of 5.4.

### 6.2 The certification theorem

*Needs:* 6.1; 5.5 for the remark on finite support only; Mathlib `SummationFilter.symmetricIcc`,
`SummationFilter.hasSum_symmetricIcc_iff`, `Finset.sum_Ico_eq_sub`, `tendsto_nhds_unique`.

- **Symmetric form** (`IsWZPair.hasSum_symmetricIcc_eq`; Petkovšek–Wilf–Zeilberger,
  Theorem 7.1.1, (7.1.7), p. 127, under (G1), p. 126). In a Hausdorff topological additive
  group, if `G(n, k) → 0` as `k → ±∞` for each `n` and the symmetric partial sums
  `∑_{|k|≤N} F(n, k)` converge to `S(n)`, then `S(n) = S(0)`. Route: the symmetric sum of the WZ
  equation telescopes to `G(n, N + 1) − G(n, −N)`.
- **Unconditional form** (`IsWZPair.tsum_eq`): the same for summable `F(n, ·)`, so
  `∑' k, F(n, k) = ∑' k, F(0, k)`. When `F(n, ·)` and `G(n, ·)` have finite support this is the
  case `J = 1` of 5.5.
- **One-sided form** (`tendsto_sum_range_sub_of_wz`). For `F G : ℕ → ℕ → E` with the WZ equation
  at all `n, k ∈ ℕ`, `G(n, k) → 0` as `k → ∞` and `∑_{k<N} F(n, k) → S(n)`,
  `S(n + 1) − S(n) = −G(n, 0)`. This is the form used for sums over `k ≥ 0` whose boundary term
  at `k = 0` does not vanish.

**Checks.**
- Example 7.1.1: `∑ₖ F(n, k) = 1` for `n ≤ 5`, as the theorem gives from `n = 0`.
- One-sided: on `ℕ × ℕ`, `F(n, k) = C(n, k)/2ⁿ` with `G(n, 0) = 0` and
  `G(n, k) = −C(n, k − 1)/2^{n+1}` for `k ≥ 1` is a WZ pair with `S(n) = 1`.
- One-sided, boundary term: the shifted pair `F'(n, k) = F(n, k + 1)`, `G'(n, k) = G(n, k + 1)`
  has `S'(n) = 1 − 2^{−n}` and `S'(n + 1) − S'(n) = 2^{−n−1} = −G'(n, 0)`.
- Negative control for the boundary term: the conclusion `S'(n + 1) = S'(n)` of the two-sided
  form fails for the shifted pair.

### 6.3 The companion identity

*Needs:* 6.1; Mathlib `Finset.sum_range_sub`, `tendsto_nhds_unique`.

- **Theorem** (`IsWZPair.tendsto_sum_Ico_companion`; Petkovšek–Wilf–Zeilberger,
  Theorem 7.1.1, (7.1.8), p. 127, under (F1) and (G2), p. 126). If `F(n, k) → f(k)` as `n → ∞`
  for each `k`, `∑_{n<N} G(n, k) → g(k)` for each `k` and `g(k) → 0` as `k → −∞`, then
  `∑_{−L≤j<k} (f(j) − F(0, j)) → g(k)` as `L → ∞`: the companion identity
  `∑_{n≥0} G(n, k) = ∑_{j≤k−1} (f(j) − F(0, j))`. Route: summing the WZ equation over `n < N`
  gives `F(N, k) − F(0, k) = ∑_{n<N} (G(n, k + 1) − G(n, k))`, so
  `f(k) − F(0, k) = g(k + 1) − g(k)`; telescope over `−L ≤ j < k`. The hypothesis that
  `∑ₙ G(n, k)` converges, implicit in (G2), is stated.

**Checks.**
- Example 7.1.1: `f(k) = 0` (as `C(n, k)² = O(n^{2k})` and `C(2n, n) ≥ 2ⁿ`), `F(0, j) = [j = 0]`
  and `G(n, k) = 0` for `k ≤ 0`, so the companion identity says `∑_{n≥0} G(n, k) = −1` for
  `k ≥ 1`; numerically (50 digits) the sums for `k = 1, …, 4` are `−1.000…`.

### Dependencies

Mathlib only for the definition and the theorems; Layer 5 for the remarks of 6.1 and 6.2.

## Downstream consumers

- [SpecialFunctionsGeneralizedHypergeometric][SFGH] proves the terminating Dixon, Watson and
  Džrbasjan sums (4.4) by WZ pairs, with a WZ pair as one of two routes to Dougall's terminating
  sum (4.3), Whipple's terminating
  `₇F₆` transformation (4.5) and a coefficient identity of the square of a Gauss function (5.1)
  by recurrences found by Zeilberger's algorithm, and Watson's and Whipple's non-terminating sums
  (6.4) through WZ pairs for a shift of a parameter. It carries out those steps itself and is a
  border (see "Scope and ownership"); it could consume the certification theorems of 6.2, the
  specialization theorem of 5.4 and the recurrence theorem of 5.5, the general statements behind
  those steps.
- Roadmaps on hypergeometric identities in several variables, `q`-analogues and the summation
  algorithms (see "Beyond this roadmap") start from the vocabulary of Layers 1, 4 and 6.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every target above. `Suggested.lean` states the
headlines that carry a Lean name, each with every conclusion the README attaches to it; it is not
an exhaustive acceptance test, and the other targets are of the same standing, stated in prose.
Five API lemmas are proved there: `RatFunc₂.polyShift_injective`, and `gosperOp_apply`,
`isHypergeometricTerm_pow`, `isHypergeometricTerm_factorial` and
`isHypergeometricTerm_ascPochhammer_eval`, which hold by unfolding a definition. The other
declarations with a Lean name are the targets.

Owned here:
- hypergeometric terms of one variable with their eventual behaviour, closure properties,
  similarity, standard terms and first-order recurrence spaces (Layer 1);
- shifts of polynomials, Gosper and Gosper–Petkovšek forms, their existence, divisibility and
  uniqueness (Layer 2);
- Gosper-summability, rationality of antidifferences, Gosper's equation, soundness, completeness,
  degree bounds, the decision theorem and the kernel of Gosper's operator (Layer 3);
- rational functions of two variables with their shifts, bivariate hypergeometric terms,
  compatibility, proper hypergeometric data, factorial ratios and shift ratios (Layer 4);
- Sister Celine's theorem, the passage to telescopers, Zeilberger's theorem, the specialization
  of rational telescoping identities and the recurrence of definite sums (Layer 5);
- WZ pairs, the certification theorem in symmetric, unconditional and one-sided forms, and the
  companion identity (Layer 6).

Not owned here:
- the named sums: Gauss's sum and the Chu–Vandermonde sum
  ([SpecialFunctionsHypergeometric][SFH] 4.2), the Pfaff–Saalschütz, Dougall, Dixon, Watson and
  Džrbasjan sums and the terminating transformations, with their WZ pairs and recurrences
  ([SpecialFunctionsGeneralizedHypergeometric][SFGH] 4.1–4.5), the coefficient identities of its
  5.1 proved by such recurrences, and the non-terminating sums of its Layer 6, with the WZ pairs
  in a parameter of its 6.4. They appear here only in Checks.
- finite telescoping and summation by parts (Mathlib's `Finset.sum_range_sub`), and the closed
  forms of sums of falling powers.
- rational generating functions of sequences with constant-coefficient recurrences
  ([ClassicalArithmeticCompletion][CAC] 2.59), the D-finite power series of Tau Ceti with their
  closure properties, and P-recursive sequences in general, which the roadmap
  HadamardProductsAndDFiniteSeries defines in its 5.1, with their closure properties and their
  equivalence with D-finite series; Layer 5 produces P-recursive sums but proves no closure
  property of P-recursive sequences.

**The boundary in one sentence:** this roadmap owns the general theory of hypergeometric terms
and the existence, decision and certification theorems of Gosper, Zeilberger, Sister Celine and
Wilf–Zeilberger, and no particular hypergeometric identity.

## Exact supplier contracts

### From Mathlib

- Polynomials over a field: `Polynomial.eq_zero_of_infinite_isRoot` (a polynomial over a domain
  with infinitely many roots is `0`; used in 1.1, 3.2), `Polynomial.natDegree_comp` and
  `Polynomial.leadingCoeff_comp` (2.1), `Polynomial.nextCoeff` (2.1, 3.5),
  `Polynomial.isCoprime_iff_aeval_ne_zero` (coprimality as
  the absence of common roots in every domain over `K`; 2.1, 2.3, 3.3),
  `Polynomial.resultant_eq_zero_iff` (2.1), `Polynomial.taylor_apply` (the shift as a linear map;
  3.3), `Polynomial.degreeLT` (3.5).
- Terms: `Nat.choose_succ_right_eq` (`C(n, k + 1)(k + 1) = C(n, k)(n − k)`) and
  `ascPochhammer_succ_eval` (1.3, 4.3).
- Differences and sums: `fwdDiff` (3.1), `Finset.sum_range_sub` (3.1, 6.3),
  `Finset.sum_Ico_eq_sub` (6.2), `Function.HasFiniteSupport`, `finsum_sum_comm`,
  `finsum_comp_equiv` (5.5), `SummationFilter.symmetricIcc` and
  `SummationFilter.hasSum_symmetricIcc_iff` (6.2), `tendsto_nhds_unique` (6.2, 6.3).
- Two variables: `IsFractionRing.liftAlgHom`, `IsFractionRing.div_surjective` (4.1),
  `IsRelPrime` (4.2), `MvPolynomial.degreeOf` (5.1).
- Linear algebra: `LinearMap.pi` (1.4).

### From Tau Ceti

The pinned Tau Ceti has no hypergeometric terms, Gosper forms, telescopers or WZ pairs, and no
target or route here uses a Tau Ceti declaration.

### From [SpecialFunctionsHypergeometric][SFH]

4.2: the Chu–Vandermonde sum `₂F₁(−n, b; c; 1) = (c − b)ₙ/(c)ₙ` for `(c)ₙ ≠ 0`, of which the
closed form `C(2n, n)` in the Vandermonde Check of 5.5 is a case (no route uses it).

## Beyond this roadmap

- **Zeilberger's algorithm.** The parametrized Gosper algorithm over `K(n)` that finds the
  telescoper of 5.3 (Petkovšek–Wilf–Zeilberger, Section 6.3, pp. 108–111; Kauers–Paule,
  Section 5.5, pp. 103–107), and its termination by 5.3.
- **Petkovšek's algorithm Hyper.** Hypergeometric solutions of linear recurrences with polynomial
  coefficients, and with it closed forms of definite sums (Petkovšek–Wilf–Zeilberger,
  Chapter 8).
- **Multivariate and `q`-analogues.** Sister Celine's theorem for proper terms in several
  variables (Petkovšek–Wilf–Zeilberger, Theorem 4.5.1) and `q`-proper hypergeometric terms, with
  `q`-Gosper and `q`-Zeilberger.
- **Spinoffs of the WZ method.** The dual identities and the definite sums made indefinite of
  Petkovšek–Wilf–Zeilberger, Section 7.3, and the discovery of new hypergeometric identities
  (Section 7.4).

## Prior formalization

[lean-COMB][COMB] (Apache-2.0), by the author of this roadmap, at commit 8341dcc, proves without
`sorry` statements behind Layers 3–6, written independently of this design; it is a source, not
the specification:
- COMB/Hypergeometric/Gosper.lean: the definition COMB.IsHypergeometricTerm (the same relation,
  over every field, where this roadmap requires characteristic 0), rationality
  COMB.IsHypergeometricTerm.exists_eval_mul_eq_eval_mul (with the telescoping equation for all k),
  the Gosper–Petkovšek representation COMB.Gosper.exists_representation (for p, q ≠ 0, with the
  ratio written p/q and a ≠ 0 in place of the Gosper-form predicates), soundness
  COMB.Gosper.sub_eq_of_eq (assuming c(k) ≠ 0 for every k), polynomiality
  COMB.Gosper.natDegree_eq_zero_of_eq, completeness COMB.Gosper.exists_polynomial_solution, and the
  weaker degree statement COMB.Gosper.natDegree_le_or_eq (deg x ≤ deg c + 1 or the Case 2b
  equation). It has no Gosper-summability predicate, no iff, no uniqueness and no decision
  theorem.
- COMB/Hypergeometric/ProperHypergeometric.lean, ShiftRatio.lean, ShiftInvariant.lean: the data
  COMB.ProperHypergeometricTerm, factorial ratios, shifts by natural numbers on the fraction field
  (COMB.ProperHypergeometricTerm.shiftFrac), the cocycle
  COMB.ProperHypergeometricTerm.shiftRatio_add and the k-invariant rational functions
  COMB.ProperHypergeometricTerm.exists_eq_polyInN_div_of_shiftFrac_eq.
- COMB/Hypergeometric/SisterCeline.lean: COMB.ProperHypergeometricTerm.exists_annihilator, with
  existentially quantified I and J (the bounds of 5.1 appear in its proof); Telescoper.lean:
  COMB.ProperHypergeometricTerm.exists_telescoper_of_annihilator; Zeilberger.lean:
  COMB.ProperHypergeometricTerm.exists_telescoper (with R = u/v as a pair of polynomials) and
  COMB.sum_mul_finsum_eq_zero_of_telescoping (assuming the relation for all n). It has no bivariate
  hypergeometric terms of functions and no specialization theorem.
- COMB/Hypergeometric/WilfZeilberger.lean: COMB.IsWZPair, COMB.IsWZPair.hasSum_symmetricIcc_eq and
  COMB.IsWZPair.tsum_eq; it has no one-sided form and no companion identity.

No other Lean formalization of Gosper's algorithm, creative telescoping or WZ pairs is known to
the author.

## References

- M. Petkovšek, H. S. Wilf, D. Zeilberger, *A = B*, A K Peters, 1996: (4.4.1), p. 64;
  Theorem 4.4.1, p. 65; Sections 5.1–5.4, pp. 75–88 ((5.1.3), p. 76; p. 77 and (5.2.1); (5.2.6)
  and Theorem 5.2.1, p. 78; p. 79; Example 5.2.1, p. 80; Step 2, p. 82; Theorem 5.3.1 and
  Lemma 5.3.1, p. 84; Corollaries 5.3.1–5.3.2 and Example 5.3.2, p. 85; (5.4.1)–(5.4.3),
  pp. 86–87; Step 3.1 and Examples 5.4.1, 5.5.1, p. 88; Example 5.5.2, p. 89); (6.1.3), p. 104;
  (6.1.4), p. 105; Theorem 6.2.1, pp. 107–108; Example 7.1.1 and (7.1.2), p. 124; (F1), (G1),
  (G2), p. 126; Theorem 7.1.1, p. 127.
- M. Kauers, P. Paule, *The Concrete Tetrahedron*, Texts and Monographs in Symbolic Computation,
  Springer, 2011: Section 5.2, pp. 90–94; Section 5.3, p. 94; p. 96; Section 5.4, pp. 98–103;
  Theorem 5.1, p. 107.

[SFH]: ../SpecialFunctionsHypergeometric/README.md
[SFGH]: ../SpecialFunctionsGeneralizedHypergeometric/README.md
[CAC]: ../ClassicalArithmeticCompletion/README.md
[COMB]: https://github.com/bjbraams/lean-COMB
