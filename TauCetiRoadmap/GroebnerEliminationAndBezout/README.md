# Roadmap: Gröbner bases, elimination and Bézout's theorem

**Summary.** This roadmap completes the effective theory of polynomial ideals that Tau Ceti's
Gröbner bases make possible, and proves Bézout's theorem in its affine and its plane projective
form. Its headlines are:

- Buchberger's first criterion over a ring without zero divisors: if the leading monomials of
  `g` and `h` are coprime, `0` is a remainder of `S(g, h)` on division by any set containing `g`
  and `h` (`isRemainder_sPolynomial_zero_of_degree_inf_degree_eq_zero`). Buchberger's criterion
  with `t`-representations below the lcm, for unit leading coefficients over a commutative ring
  (`isGroebnerBasis_span_of_forall_hasRepresentationBelowLcm`), and the second criterion for a
  middle polynomial with unit leading coefficient (`hasRepresentationBelowLcm_of_degree_le_sup`).
- The extension theorem over an algebraically closed field, for an ideal given by any generating
  set: a zero of the first elimination ideal at which the leading coefficient in `x₀` of some
  generator does not vanish extends to a zero of the ideal (`exists_extension`).
- Radical membership over every commutative ring: `f ∈ √I` if and only if `I` and `f y − 1`
  generate the unit ideal in one more variable
  (`mem_radical_iff_map_rename_some_sup_span_eq_top`, proved in `Suggested.lean` from Tau Ceti's
  saturation lemma).
- The geometric meaning of the Hilbert polynomial `P` of a homogeneous ideal `I` of
  `k[x₁, …, xₙ]`, the eventual Hilbert polynomial of [GroebnerGeometry] 4.9 for the graded
  module `k[x] ⧸ I`, taken as any `P ∈ ℚ[X]` whose values are those of the Hilbert function in
  all large degrees: over any field, if `P ≠ 0` then `dim k[x]/I = deg P + 1`
  (`ringKrullDim_quotient_eq_natDegree_hilbertPolynomial_add_one`), and `P = 0` exactly when a
  power of the ideal of the variables lies in `I` (`hilbertPolynomial_eq_zero_iff`). Over an
  algebraically closed field this gives the projective weak Nullstellensatz
  (`projectiveZeroLocus_eq_empty_iff`) and the dimension theorem `dim V(I) = deg P` for nonempty
  `V(I)` (`ringKrullDim_quotient_vanishingIdeal_eq_natDegree_hilbertPolynomial_add_one`).
- Degree bounds independent of the number of generators: Hermann's bound for cofactors of ideal
  membership (`exists_linearCombination_totalDegree_le`), a bound by Dubé's cone decompositions
  for reduced Gröbner bases of homogeneous ideals
  (`totalDegree_le_of_isReducedGroebnerBasis_of_isHomogeneous`) and a doubly exponential bound
  for reduced Gröbner bases of all ideals
  (`exists_totalDegree_le_of_isReducedGroebnerBasis`).
- Bézout's theorem for `n` equations in `n` unknowns over any field: if the leading forms of
  `f₁, …, fₙ` have a finite-dimensional quotient, then `dim k[x]/(f₁, …, fₙ) = ∏ deg fᵢ`
  (`finrank_quotient_eq_prod_totalDegree`).
- Bézout's theorem for plane curves: over an algebraically closed field, two relatively prime
  forms of degrees `m` and `n` in three variables have finitely many projective common zeros, each
  of multiplicity at least one, with multiplicities summing to `m n` (`bezout_plane`); over any
  field they have at most `m n` (`ncard_projectiveZeroLocus_le_mul`). Over any field the
  multiplicity at a point is the length of the quotient of the local ring of a chart by the two
  dehomogenized forms, the length of Tau Ceti's theorems on quotients by two equations
  (`projectivePointMultiplicity_span_pair_eq_length`).

The roadmap builds on [GroebnerGeometry] (Gröbner bases, Buchberger's criterion and elimination,
its Layer 1, and Hilbert polynomials of graded modules, its 4.9), [ZeroDimensionalIdeals] (the
finiteness theorem and the number of points, its 1.1 and 1.2; its multiplicity of a point, 2.1,
and the sum of the multiplicities from 2.3 are consumed in their Tau Ceti form),
[AlgebraicModuliForArithmeticGeometry] (the Hilbert–Serre theorem, its 1.5) and
[ReflectionInvariantTheory] (homogeneous systems of parameters of a polynomial ring are regular
sequences, its 1.2). It also consumes the Hilbert function of [MacaulayHilbertFunctions] (its
Conventions, item 3), the specialization of a resultant into an algebraically closed field of
[PolynomialRemainderSequencesAndResultants] 7.1, Tau Ceti's Hilbert–Serre theorem over a field
and its Hilbert series of quotients by regular sequences of forms, Tau Ceti's standard affine
charts of projective space, and Tau Ceti's lengths of quotients by two equations, with which 6.4
compares the multiplicities.

Layer 1 adds `t`-representations to Tau Ceti's Gröbner bases and proves Buchberger's two
criteria. Layer 2 proves the extension theorem from the specialization of resultants. Layer 3
proves radical membership. Layer 4 relates the Hilbert polynomial to Krull dimension and
projective zero sets. Layer 5 gives the degree bounds. Layer 6 proves Bézout's theorem, from the
Hilbert series of a quotient by a regular sequence of forms, and identifies the multiplicities
of two plane curves with lengths.

## Conventions

- **Polynomials and orders.** Polynomials are Mathlib's `MvPolynomial`. A monomial order `m` is
  Mathlib's `MonomialOrder`, with leading exponent `m.degree`, leading coefficient
  `m.leadingCoeff`, and exponents compared through `MonomialOrder.toSyn`. The S-polynomial is
  Mathlib's `MonomialOrder.sPolynomial`, `lc(h) x^(γ−α) g − lc(g) x^(γ−β) h` for
  `γ = lcm(lm g, lm h)`, without division by leading coefficients
  (`MonomialOrder.sPolynomial_def`). For the zero polynomial `m.degree 0 = 0`.
- **Remainders and Gröbner bases.** These are Tau Ceti's `MonomialOrder.IsRemainder` and
  `MonomialOrder.IsGroebnerBasis`. A remainder `0` of `f` on division by `G` is a standard
  representation `f = ∑ q_b b` with `deg b + deg q_b ≤ deg f`; it does not refer to a division
  procedure, and a polynomial can have several remainders. Reduced bases are Tau Ceti's monic
  `MonomialOrder.IsReducedGroebnerBasis`.
- **Elimination.** The variable to be eliminated is `X 0` of `Fin (n + 1)`; the others are
  `X i.succ`, renamed by `Fin.succ`. The leading coefficient in `X 0` of `f` is
  `(finSuccEquiv K n f).leadingCoeff`, Mathlib's `MvPolynomial.finSuccEquiv`. Radical membership
  adjoins the variable `X none` of `Option σ` through `rename some`, as in Tau Ceti's saturation
  lemmas.
- **Gradings.** Forms of degree `s` are Mathlib's `homogeneousSubmodule`, with Mathlib's graded
  algebra `MvPolynomial.gradedAlgebra`; homogeneous ideals are `Ideal.IsHomogeneous`. The ideal of
  the variables is Mathlib's `MvPolynomial.idealOfVars`.
- **Hilbert functions.** `hilbertFunction I s` is the definition of [MacaulayHilbertFunctions]
  (its Conventions, item 3): the dimension of the image in `k[x₁, …, xₙ] ⧸ I` of the forms of
  degree `s`, through Tau Ceti's `TauCeti.GradedAlgebra.quotientPiece`. `Suggested.lean` carries
  a verbatim copy. It is defined for every ideal and depends only on the forms in `I`; the
  theorems assume `I` homogeneous.
- **Hilbert polynomials.** The Hilbert polynomial is the eventual Hilbert polynomial of
  [GroebnerGeometry] 4.9 for the graded module `k[x] ⧸ I`: the polynomial in `ℚ[X]` whose values
  are those of `hilbertFunction I` in all large degrees. That roadmap defines it in words, and
  `Suggested.lean` has no definition of it: the theorems of Layer 4 are stated for every
  `P : ℚ[X]` with `hilbertFunction I s = P(s)` for all large `s`, so they hold for whichever
  definition 4.9 receives. There is at most one such `P` (4.1), and for a homogeneous ideal
  there is one, by Tau Ceti's Hilbert–Serre theorem over a field
  (`TauCeti.GradedModule.hilbertSerre_field`). Mathlib's `Polynomial.hilbertPoly p d` is the
  polynomial that eventually agrees with the coefficients of `p/(1 − X)^d`.
- **Points.** Affine zero sets are Mathlib's `MvPolynomial.zeroLocus`, and `vanishingIdeal` is its
  partner. Projective space is Mathlib's `Projectivization`, `ℙ k (σ → k)`; a point `p` is the line
  `p.submodule` (Mathlib's `Projectivization.submodule`), and a polynomial vanishes at `p` when it
  vanishes on that line, the convention of Tau Ceti's `TauCeti.complexProjectiveZeroLocus`
  (`TauCeti/LinearAlgebra/Projectivization/ZeroLocus.lean`), which no choice of a representative
  enters. The standard affine opens and charts are Tau Ceti's `Projectivization.affineOpen` and
  `Projectivization.affineChart` (`TauCeti/LinearAlgebra/Projectivization/AffineChart.lean`): the
  chart of index `i` sends the point of `v` with `v i ≠ 0` to the ratios `v j / v i` over the other
  indices `j`, in increasing order (`Projectivization.affineChart_mk`). The multiplicity of an
  affine point is Tau Ceti's `MvPolynomial.pointMultiplicity`
  (`TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.lean`), the definition of
  [ZeroDimensionalIdeals] 2.1: the dimension of the local ring of the quotient at the point. It is
  `0` at points that are not zeros, and it is `Module.finrank`, hence `0`, when that local ring is
  infinite-dimensional.
- **Proved statements.** Eleven statements with a Lean name are proved in `Suggested.lean`;
  they are API and not targets: `HasTRepresentation.mono`, `HasTRepresentation.add` and
  `HasTRepresentation.monomial_mul` (1.1), `mem_radical_iff_map_rename_some_sup_span_eq_top`
  (3.1), `isReducedGroebnerBasis_singleton_one_iff` (3.2),
  `hilbertPolynomial_eq_of_eventually_eq` (4.1),
  `projectiveZeroLocus_span_range_eq_complexProjectiveZeroLocus` and
  `mk_mem_projectiveZeroLocus_iff` (4.4), `hilbertFunction_sup_span_singleton_add` (6.1),
  `mem_affineOpen_chartIndex` and `projectivePointMultiplicity_eq_zero_of_notMem` (6.4).
- **Junk values.** `Module.finrank` and `ncard` are `0` for infinite objects, so finiteness
  is always a separate hypothesis or conclusion. The zero polynomial is homogeneous of every
  degree, and `homogeneousComponent (f.totalDegree) f` of `f = 0` is `0`. The theorems allow these
  cases; the Checks record what they give. Mathlib's `Module.length` has values in `ℕ∞` and is
  `⊤` for a module of infinite length, where `Module.finrank` is `0`; the comparison of 6.4
  carries the hypotheses under which both are finite.

**Checks.**
- Mathlib's S-polynomial of `x³ + y` and `z⁴` in grlex is `y z⁴`, with no division by leading
  coefficients.
- `hilbertFunction ⊥ s` for `k[x, y, z, w]` is `1, 4, 10, 20, 35` for `s = 0, …, 4`, that is
  `C(s + 3, 3)`.

## Layer 1: Buchberger's criteria

### 1.1 Representations below a bound

*Needs:* Tau Ceti `MonomialOrder.IsRemainder`; Mathlib `MonomialOrder.degree_mul_le`,
`MonomialOrder.degree_monomial_le`.

**Definitions** (`HasTRepresentation`, `HasRepresentationBelowLcm`). For a set `G`, an exponent
`t` and a polynomial `f`, a `t`-representation of `f` is a finitely supported family `q` on `G`
with `f = ∑ q_b b` and `deg b + deg q_b ≤ t` whenever `q_b ≠ 0` (Becker–Weispfenning, the
definition before Theorem 5.64, p. 219; Cox–Little–O'Shea IVA, §2.9, Definition 5, p. 107, for
the strict form; open access: Eder–Faugère, Definition 2.6, p. 6, standard representations by
monomial multiples over a field). `HasRepresentationBelowLcm m G g₁ g₂` says that `S(g₁, g₂)`
is `0` or has a `t`-representation for some `t < lcm(lm g₁, lm g₂)`.

- **Remainder zero** (`isRemainder_zero_iff_hasTRepresentation`): `0` is a remainder of `f` on
  division by `G` exactly when `f` has a `deg f`-representation (Becker–Weispfenning, the remark
  after the definition of `t`-representations, p. 219: a representation bounded by the head term
  of `f` is a standard representation).
- **Laws** (`HasTRepresentation.add`, `HasTRepresentation.monomial_mul`): `t`-representations
  add; multiplying by the term `c xᵃ` gives an `(a + t)`-representation. Proved API: both are
  proved in `Suggested.lean`.
- **Monotonicity** (`HasTRepresentation.mono`): a `t`-representation is a `t'`-representation
  for `t ≤ t'`. Proved API: this is proved in `Suggested.lean`.

Corollary in prose: `0` has a `t`-representation for every `t`, the empty family.

*Proof route.* The laws and the monotonicity are proved in `Suggested.lean`; they act on the
family `q`: keep it, add the families (a coefficient of a sum has degree at most the larger
degree), or multiply every entry by `c xᵃ` and use `deg(c xᵃ q) ≤ a + deg q`
(`MonomialOrder.degree_mul_le` with `MonomialOrder.degree_monomial_le`), which holds also when
`c` is a zero divisor. For the remainder, Tau Ceti's bound is stated for degrees with a bottom
element, so `b = 0` and `q_b = 0` impose nothing; drop the entry of `b = 0` from a remainder
family. For `f = 0` both sides hold, by the zero family: a family with `deg b + deg q_b ≤ 0`
need not satisfy Tau Ceti's bound for `f = 0`, which forces `q_b b = 0` for every `b`.

**Checks.**
- In `ℚ[x, y]` with lex `x > y`, `x y² − x = x (y² − 1)` is a standard representation by
  `(x y + 1, y² − 1)`, while the division algorithm gives `x y² − x = y (x y + 1) + (−x − y)`
  (Cox–Little–O'Shea IVA, §2.9, p. 105): both `0` and `−x − y` are remainders.
- `HasTRepresentation m G t 0` holds for every `t`, by the empty family.
- Negative control: `y z⁴ = y · z⁴` is a `y z⁴`-representation by `{z⁴}` but not a
  representation below `z⁴`, since `deg(z⁴) + deg(y) = y z⁴ > z⁴`.

### 1.2 Buchberger's criterion with `t`-representations

*Needs:* 1.1; Tau Ceti `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`,
`MonomialOrder.IsGroebnerBasis.isRemainder_sPolynomial_zero`; Mathlib
`MonomialOrder.degree_sPolynomial_lt_sup_degree`.

- **The criterion** (`isGroebnerBasis_span_of_forall_hasRepresentationBelowLcm`): over a
  commutative ring, if the nonzero members of `G` have unit leading coefficients and
  `HasRepresentationBelowLcm m G g₁ g₂` holds for all `g₁, g₂ ∈ G`, then `G` is a Gröbner basis of
  `Ideal.span G` (Becker–Weispfenning, Theorem 5.64, p. 219, over a field, for finite `G` without
  `0`; Cox–Little–O'Shea IVA, §2.9, Theorem 6, p. 108; open access: Eder–Faugère, the text after
  Definition 2.6 and Theorem 2.8, p. 6, over a field and for finite `G`, with reduction to zero in
  the place of representations below the lcm).

Corollary in prose: the converse holds, since for a Gröbner basis `0` is a remainder of every
S-polynomial (Tau Ceti), and a nonzero S-polynomial has degree below the lcm
(`MonomialOrder.degree_sPolynomial_lt_sup_degree`).

*Proof route.* Follow Tau Ceti's proof of
`MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`, which already uses only
representations of `S(g₁, g₂)` strictly below the lcm. For `f ∈ Ideal.span G` take a
representation whose largest exponent `s` is least. If `s > deg f`, the terms of exponent `s`
cancel; after normalizing their leading coefficients they differ by monomial multiples
`x^(s − lcm) S(gᵢ, gⱼ)`, and the hypothesis with 1.1 replaces each by a representation below `s`,
contradicting minimality (Becker–Weispfenning, proof of Theorem 5.64, from p. 220).

**Checks.**
- In `ℚ[x, y, z]` with lex `z > y > x`, `{y − x², z − x³}` has leading monomials `y`, `z`, and
  its S-polynomial has a representation below `y z` by 1.3; it is a Gröbner basis
  (Cox–Little–O'Shea IVA, §2.9, p. 107).
- Constants: for `G = {2, 3}` over `ℚ`, `S(2, 3) = 3 · 2 − 2 · 3 = 0`, so the first disjunct is
  needed: no exponent lies below `lcm = 0`.
- Negative control: in `ℚ[x, y]` with lex, `S(x y − 1, y² − 1) = x − y`, which has no
  representation below `x y²` by `{x y − 1, y² − 1}`, and the set is not a Gröbner basis
  ([GroebnerGeometry] 1.4).

### 1.3 Buchberger's first criterion

*Needs:* 1.1; Mathlib `MonomialOrder.sPolynomial_def`, `MonomialOrder.degree_mul`.

- **The first criterion** (`isRemainder_sPolynomial_zero_of_degree_inf_degree_eq_zero`): over a
  commutative ring without zero divisors, if `lm g` and `lm h` are coprime
  (`m.degree g ⊓ m.degree h = 0`) and `g, h ∈ G`, then `0` is a remainder of `S(g, h)` on
  division by `G` (Becker–Weispfenning, Lemma 5.66, p. 222; Cox–Little–O'Shea IVA, §2.9,
  Proposition 4, p. 106; open access: Eder–Faugère, Lemma 12.1, p. 36, the product criterion;
  all three over a field).

Corollary in prose: over a field, `G` is a Gröbner basis of `Ideal.span G` if and only if `0` is
a remainder of `S(g, h)` for every pair whose leading monomials are not coprime
(Becker–Weispfenning, Theorem 5.68, p. 223); in particular a set whose leading monomials are
pairwise coprime is a Gröbner basis (Cox–Little–O'Shea IVA, §2.9, Exercise 3, p. 109).

*Proof route.* With coprime leading monomials, the lcm is `lm g · lm h`, so
`S(g, h) = lt(h) g − lt(g) h = (g − lt g) h − (h − lt h) g`. Over a ring without zero divisors
the two products have leading exponents `deg(g − lt g) + deg h` and `deg(h − lt h) + deg g`.
These differ: if they were equal, `lm h` would divide `lm(h − lt h) · lm g`, and by coprimality
`lm(h − lt h)`, which is smaller than `lm h`. So no cancellation occurs, `deg S(g, h)` is the
larger of the two, and the identity is a standard representation (Becker–Weispfenning, proof of
Lemma 5.66).

**Checks.**
- In `ℚ[x, y, z]` with grlex, `S(x³ + y, z⁴) = y z⁴ = y · z⁴` has remainder `0` on division by
  `(y z + y, x³ + y, z⁴)`, while the division algorithm in the listed order returns `y`
  (Cox–Little–O'Shea IVA, §2.9, pp. 106–107).
- `g = h`: coprime leading monomials force `lm g = 1`, so `g` is a constant and `S(g, g) = 0`.
- Negative control (zero divisors): over `ℤ/4` with grlex, `g = x + 2y` and `h = 2y + 1` have
  coprime leading monomials `x`, `y`, and `S(g, h) = 2y (x + 2y) − x (2y + 1) = −x` has no
  representation `a g + b h` with constants `a, b`, which the degree bound forces.

### 1.4 Buchberger's second criterion

*Needs:* 1.1.

- **The second criterion** (`hasRepresentationBelowLcm_of_degree_le_sup`): over a commutative
  ring, if `p` has a unit leading coefficient, `lm p` divides `lcm(lm g₁, lm g₂)`, and
  `HasRepresentationBelowLcm m G g₁ p` and `HasRepresentationBelowLcm m G p g₂` hold, then
  `HasRepresentationBelowLcm m G g₁ g₂` holds (Becker–Weispfenning, Proposition 5.70,
  pp. 223–224, over a field; open access: Eder–Faugère, Lemma 12.2, p. 36, the chain criterion
  over a field, with standard representations in the place of representations below the lcm).

*Proof route.* With `a, b, c` the leading coefficients of `g₁, p, g₂` and `s₁, s₂` the monomials
with `s₁ lcm(lm g₁, lm p) = lcm(lm g₁, lm g₂) = s₂ lcm(lm p, lm g₂)` (they exist by the
divisibility, Becker–Weispfenning, Exercise 5.69, p. 223), Mathlib's S-polynomial satisfies
`b S(g₁, g₂) = c s₁ S(g₁, p) + a s₂ S(p, g₂)`. Multiply the two given representations by
`c s₁` and `a s₂` (1.1) and divide by the unit `b`; both bounds become strictly smaller than
`lcm(lm g₁, lm g₂)`.

**Checks.**
- In `ℚ[x, y, z]` with grlex, `g₁ = 2x² + y`, `g₂ = 3y² + z`, `p = 5x y + z` have `a = 2`,
  `b = 5`, `c = 3`, `s₁ = y`, `s₂ = x`, and Mathlib's S-polynomials are
  `S(g₁, g₂) = 3y³ − 2x² z`, `S(g₁, p) = 5y² − 2x z`, `S(p, g₂) = 3y z − 5x z`; both sides of
  `b S(g₁, g₂) = c s₁ S(g₁, p) + a s₂ S(p, g₂)` are `15y³ − 10x² z`.
- If `S(g₁, p) = 0`, the representation of `S(p, g₂)` alone gives the conclusion.
- Negative control: for `g₁ = x² + y`, `g₂ = y² + z`, `p = z³ + x`, `lcm(lm g₁, lm p) = x² z³`
  does not divide `lcm(lm g₁, lm g₂) = x² y²`, and no monomial `s₁` exists.

### Dependencies

Tau Ceti's remainders, Gröbner bases and Buchberger's criterion; Mathlib's S-polynomial.

## Layer 2: resultants and the extension theorem

### 2.1 Specializing a resultant

*Needs:* [PolynomialRemainderSequencesAndResultants] 7.1; Mathlib `Polynomial.resultant`.

This subsection has no target of its own. The specialization of a resultant into an
algebraically closed field is 7.1 of [PolynomialRemainderSequencesAndResultants]: for `f, g` over
a commutative ring `A`, formal degrees `m ≥ deg f` and `n ≥ deg g`, not both `0`, and a ring
homomorphism `φ` from `A` to an algebraically closed field `K`, `φ(Res_{m,n}(f, g)) = 0` if
and only if `φ` kills both the coefficient of `f` at `m` and the coefficient of `g` at `n`, or
the specialized polynomials have a common root in `K` (after Cox–Little–O'Shea IVA, §3.6,
Proposition 6, p. 167, and Corollary 7, p. 168).

Corollary in prose, the form used in 2.2: over an algebraically closed field `K`, for
`f, g ∈ K[x₁, …, xₙ][x₀]` and `a ∈ Kⁿ` with `lc(f)(a) ≠ 0` and `Res(f, g)(a) = 0`, the
specializations `f(x₀, a)` and `g(x₀, a)` have a common root. Here `Res(f, g)` is the resultant
at the actual degrees, Mathlib's `Polynomial.resultant` with its default degrees. This is one
direction of the extension statement for two polynomials that 7.1 of that roadmap states in
prose; it is not a target here.

*Proof route.* Apply 7.1 with `A = K[x₁, …, xₙ]`, `φ` the evaluation at `a`, and `m`, `n` the
degrees of `f`, `g` in `x₀`. These are not both `0`: if they were, the resultant would be `1`,
the determinant of the empty Sylvester matrix, which does not vanish at `a`. The coefficients
at `m` and `n` are the leading coefficients, and that of `f` does not vanish at `a`, so the
first alternative of 7.1 fails and the two specializations have a common root.

**Checks.**
- `f = x₀ y − 1`, `g = x₀ z − 1` in `x₀` over `K[y, z]`: `Res(f, g) = z − y`. In
  characteristic other than `2`, at `a = (2, 2)` it vanishes and `x₀ = 1/2` is a common root; in
  characteristic `2` the point `(2, 2)` is `(0, 0)`, the case of the next Check.
- Negative control: at `a = (0, 0)` the resultant vanishes too, but `lc(f)(a) = lc(g)(a) = 0`,
  the first alternative of 7.1, and `f(x₀, a) = g(x₀, a) = −1` have no root.
- If `f` and `g` have degree `0` in `x₀`, the resultant is `1` and the hypothesis fails.

### 2.2 The extension theorem

*Needs:* 2.1, with [PolynomialRemainderSequencesAndResultants] 7.1; Mathlib
`MvPolynomial.finSuccEquiv`, `Polynomial.exists_mul_add_mul_eq_C_resultant`;
[GroebnerGeometry] 1.7 for the geometric corollary.

- **Extension** (`exists_extension`): let `K` be algebraically closed, `S` any set of polynomials
  in `x₀, x₁, …, xₙ`, and `a ∈ Kⁿ` a common zero of the first elimination ideal
  `(Ideal.span S).comap (rename Fin.succ)`. If the leading coefficient in `x₀` of some `f ∈ S`
  does not vanish at `a`, there is `a₀ ∈ K` with `(a₀, a)` a common zero of `Ideal.span S`
  (Cox–Little–O'Shea IVA, §3.1, Theorem 3, p. 125, over `ℂ`; §3.5, Theorem 3, p. 159, and §3.6,
  Theorem 8, p. 169, over any algebraically closed field, for finitely many generators).

Corollaries in prose: if some `f ∈ S` has a nonzero constant leading coefficient in `x₀`, every
zero of the elimination ideal extends (Cox–Little–O'Shea IVA, §3.1, Corollary 4, p. 126). With
the elimination theorem this gives the geometric extension theorem
`V(I₁) = π(V(I)) ∪ (V(c₁, …, c_s) ∩ V(I₁))` (§3.2, Theorem 2, p. 130).

*Proof route.* The specializations `h(x₀, a)` for `h ∈ Ideal.span S` form an ideal of `K[x₀]`,
generated by one polynomial `f*(x₀, a)` with `f* ∈ Ideal.span S`. Take `f ∈ S` with
`lc(f)(a) ≠ 0`; its degree in `x₀` is positive, since otherwise `f` lies in the elimination ideal
and vanishes at `a`. The resultant `Res(f, f*)` at the actual degrees lies in the elimination
ideal (`Polynomial.exists_mul_add_mul_eq_C_resultant`, whose hypothesis is that the two degrees
are not both `0`), hence vanishes at `a`, and the corollary of 2.1 gives a common root `a₀` of
`f(x₀, a)` and `f*(x₀, a)`; then every `h(x₀, a)` vanishes at `a₀` (Cox–Little–O'Shea IVA,
§3.6, proof of Theorem 8, pp. 169–170). No Gröbner basis and no finiteness of `S` is needed.

**Checks.**
- `S = {x₀ y − 1, x₀ z − 1}`: the first elimination ideal is `(y − z)`; in characteristic
  other than `2`, `(2, 2)` extends to `x₀ = 1/2` (Cox–Little–O'Shea IVA, §3.1, p. 124).
  In characteristic `2` it is the point `(0, 0)` of the next Check.
- Negative control (leading coefficients): `(0, 0)` lies in `V(y − z)`, the leading coefficients
  `y, z` vanish there, and it does not extend.
- Negative control (algebraic closure): over `ℝ`, `S = {x₀² − y, x₀² − z}` has leading
  coefficients `1` and the zero `(−1, −1)` of `(y − z)`, which needs `x₀ = ±i`
  (Cox–Little–O'Shea IVA, §3.1, p. 125).

### Dependencies

[PolynomialRemainderSequencesAndResultants] 7.1; Mathlib's resultants and
`MvPolynomial.finSuccEquiv`; the elimination theorem of [GroebnerGeometry] 1.7 for the geometric
reading.

## Layer 3: radical membership

### 3.1 Rabinowitsch's trick

*Needs:* Tau Ceti `Ideal.mem_comap_rename_some_map_rename_some_sup_span_iff`; Mathlib
`IsLocalization.subsingleton_iff` for the second reading of the route.

- **Radical membership** (`mem_radical_iff_map_rename_some_sup_span_eq_top`): over any
  commutative ring `R` and for any ideal `I` of `R[xᵢ : i ∈ σ]`, `f ∈ √I` if and only if
  `I.map (rename some) ⊔ Ideal.span {rename some f * X none - 1} = ⊤`
  (Cox–Little–O'Shea IVA, §4.2, Proposition 8, pp. 184–185, over a field; open access: Fulton,
  §1.7, proof of Hilbert's Nullstellensatz, pp. 10–11, the step of Rabinowitsch from `1` in the
  auxiliary ideal to a power of `f` in `I`). This is proved in `Suggested.lean`, from Tau Ceti's
  saturation lemma.

Corollary in prose: for a generating set `S`, `f ∈ √(Ideal.span S)` if and only if `1` lies in
the ideal generated by the renamed members of `S` and `f y − 1`, since the image of a span is the
span of the image.

*Proof route.* Tau Ceti's saturation lemma identifies the contraction of the auxiliary ideal
along `rename some` with `{g | ∃ n, fⁿ g ∈ I}`. At `g = 1` this is `∃ n, fⁿ ∈ I`, which is
`f ∈ √I`, and `1` lies in the contraction exactly when the auxiliary ideal is the unit ideal.
Equivalently, the quotient is `A[y]/(f̄ y − 1) ≅ A_f̄` for `A = R[x]/I`
(`IsLocalization.subsingleton_iff`), the zero ring exactly when `f̄` is nilpotent.

**Checks.**
- `x + y ∈ √(x², y³)`: `(x + y)⁴` lies in `(x², y³)`, and the reduced Gröbner basis of
  `(x², y³, 1 − w (x + y))` is `{1}`.
- Over `ℤ/4` with `I = 0` and `f = 2`: `(2w − 1)(−2w − 1) = 1 − 4w² = 1`, so `2w − 1` is a unit,
  and `2 ∈ √0` since `2² = 0`.
- Negative control: `x − 1 ∉ √(x², y³)`; the reduced basis of `(x², y³, 1 − w (x − 1))` for lex
  with `x > y > w` is `{y³, w² + 2w + 1, w + x + 1}`, and for lex with `w > x > y` it is
  `{x², y³, w + x + 1}`; neither is `{1}`.

### 3.2 The Gröbner decision

*Needs:* 3.1; Tau Ceti `MonomialOrder.IsReducedGroebnerBasis`,
`MonomialOrder.existsUnique_isReducedGroebnerBasis`.

- **The unit ideal** (`isReducedGroebnerBasis_singleton_one_iff`): over a nontrivial commutative
  ring, `{1}` is a reduced Gröbner basis of `I` exactly when `I = ⊤`. This is API of Tau Ceti's
  reduced bases and is proved in `Suggested.lean`.

Corollary in prose: over a field, `f ∈ √I` exactly when the reduced Gröbner basis of the
auxiliary ideal of 3.1, for any monomial order on `Option σ`, is `{1}` (Cox–Little–O'Shea IVA,
§4.2, p. 185).

*Proof route.* A Gröbner basis of `I` lies in `I`, so `{1}` forces `1 ∈ I`. Conversely `{1}`
lies in `⊤`, its leading term `1` generates the ideal of leading terms, it is monic and nonzero
in a nontrivial ring, and there is no second member to reduce by. For the corollary, over a
field the reduced basis is unique (`MonomialOrder.existsUnique_isReducedGroebnerBasis`), so it
is `{1}` exactly when the auxiliary ideal is `⊤`, which is 3.1.

**Checks.**
- `I = ⊤`: the reduced basis is `{1}`.
- `I = ⊥`: the reduced basis is `∅`, not `{1}`.
- Negative control: `{1}` is not a Gröbner basis of `(x)`, since it does not lie in `(x)`.
- Over the zero ring the statement fails, since `1 = 0` is not a nonzero member: nontriviality is
  needed.

### Dependencies

Tau Ceti's saturation lemma and reduced Gröbner bases.

## Layer 4: Hilbert polynomials and dimension

### 4.1 Hilbert functions and Hilbert polynomials

*Needs:* the Hilbert function of [MacaulayHilbertFunctions], its Conventions, item 3 (verbatim
copy); [AlgebraicModuliForArithmeticGeometry] 1.5; Tau Ceti
`TauCeti.finrank_homogeneousSubmodule_eq_multichoose`,
`TauCeti.GradedAlgebra.isInternal_quotientPiece`, `TauCeti.GradedModule.hilbertSerre_field`;
Mathlib `Polynomial.hilbertPoly`, `Polynomial.coeff_mul_invOneSubPow_eq_hilbertPoly_eval`.

**The Hilbert polynomial** (that of [GroebnerGeometry] 4.9; no definition here). For a
finitely generated graded module over a standard graded polynomial ring, 4.9 defines the Hilbert
function and the eventual Hilbert polynomial, in words and without a Lean definition. For a
homogeneous ideal `I` of `k[x₁, …, xₙ]` the module is `k[x] ⧸ I`, graded by the images of the
forms of degree `s` (`TauCeti.GradedAlgebra.isInternal_quotientPiece`); its Hilbert function is
`hilbertFunction I`, and its Hilbert polynomial is the polynomial `P ∈ ℚ[X]` with
`hilbertFunction I s = P(s)` for all sufficiently large `s` (Cox–Little–O'Shea IVA, §9.3, the
text after the proof of Proposition 9, p. 493; open access: the Stacks Project, Proposition
10.58.7, Tag 00K1, and Example 10.58.9, Tag 00K2, for finitely generated graded modules over
`k[x₁, …, xₙ]`). `Suggested.lean` does not define it. The
statements of this layer are about every `P ∈ ℚ[X]` with this property, called below *a
Hilbert polynomial of `I`*; by the uniqueness statement there is at most one, so they hold
for any definition of the eventual polynomial of 4.9 and nothing is carried across a chosen
term.

The property is meaningful for every ideal. `hilbertFunction I` depends only on the forms in
`I`, so for an ideal that is not homogeneous a Hilbert polynomial of `I` is the Hilbert
polynomial of the ideal generated by the forms in `I`; this is not an invariant of the ring
`k[x] ⧸ I`. The theorems of this layer other than the uniqueness statement assume `I`
homogeneous.

- **Uniqueness** (`hilbertPolynomial_eq_of_eventually_eq`): for every ideal `I`, two
  polynomials `P, Q ∈ ℚ[X]` with `hilbertFunction I s = P(s) = Q(s)` for all large `s` are
  equal. Proved API: this is proved in `Suggested.lean`.
- **The polynomial ring** (`hilbertPolynomial_bot`): in `n` variables the values of
  `Polynomial.hilbertPoly 1 n` are those of `hilbertFunction ⊥` in all large degrees; that is,
  it is the Hilbert polynomial of `⊥`. It is `0` for `n = 0`.

Corollaries in prose. In `n + 1` variables `hilbertFunction ⊥ s = C(s + n, n)`, and in no
variables it is `1` for `s = 0` and `0` otherwise: the quotient by `⊥` does not change the
forms of degree `s`, whose dimension is Tau Ceti's
`TauCeti.finrank_homogeneousSubmodule_eq_multichoose`
([AlgebraicModuliForArithmeticGeometry] 1.5 states the rank over a Noetherian base). Existence:
for a homogeneous ideal `I` there is a `P ∈ ℚ[X]` whose values are those of
`hilbertFunction I` in all large degrees, of degree less than `n` and with integer values at
the integers. This is Tau Ceti's Hilbert–Serre theorem over a field,
`TauCeti.GradedModule.hilbertSerre_field`
(`TauCeti/Algebra/Module/GradedModule/HilbertSerre.lean`), for the module `k[x] ⧸ I` over
`k[x]`, graded over `ℤ` by the images of the forms of degree `s` for `s ≥ 0` and by `0` in
negative degrees (`TauCeti.GradedAlgebra.isInternal_quotientPiece`); it gives the polynomial and
its degree bound in every number of variables, `n = 0` included, where the polynomial is `0`.

*Proof route.* Uniqueness: two polynomials agreeing at all large integers agree at infinitely
many points. The
polynomial ring: by the first corollary the Hilbert function of `⊥` in `n ≥ 1` variables is
`C(s + n − 1, n − 1)`, the coefficient of `Xˢ` in `1/(1 − X)ⁿ`, and
`Polynomial.coeff_mul_invOneSubPow_eq_hilbertPoly_eval` with `p = 1` identifies
`Polynomial.hilbertPoly 1 n` with these coefficients for large `s`; for `n = 0` the Hilbert
function vanishes for `s ≥ 1` and `Polynomial.hilbertPoly 1 0 = 0`.

**Checks.**
- `hilbertFunction ⊥ s` in four variables is `C(s + 3, 3)`: `1, 4, 10, 20, 35, 56, 84`.
- `⊥` in one variable has Hilbert function `1, 1, 1, …` and Hilbert polynomial `1`; in two
  variables `1, 2, 3, …` and `s + 1`.
- `⊥` in no variables has Hilbert function `1, 0, 0, …` and Hilbert polynomial `0`.
- The twisted cubic `(xz − y², xw − yz, yw − z²)` has Hilbert function `1, 4, 7, 10, …`, equal
  to `3s + 1` from `s = 0` on, and Hilbert polynomial `3s + 1`.
- `⊤` has Hilbert function `0` and Hilbert polynomial `0`.
- The ideal `(x, y)` of the variables of `k[x, y]` has Hilbert function `1, 0, 0, …` and Hilbert
  polynomial `0`.
- Negative control: `hilbertFunction` of `(x²)` in `k[x, y]` is `1, 2, 2, 2, …`, so the Hilbert
  polynomial is `2`; `2s + 1` has the right values only at `s = 0`.
- Negative control (homogeneity): `(x − 1)` in `k[x]` contains no form other than `0`, since a
  multiple `c xˢ` of `x − 1` vanishes at `1`. Its Hilbert function is `1, 1, 1, …` and its
  Hilbert polynomial in the sense above is `1`, the value for `⊥`, while `(x)` gets `0`, although
  `k[x] ⧸ (x − 1)` and `k[x] ⧸ (x)` are both `k`.

### 4.2 Dimension and independent variables

*Needs:* Tau Ceti `AlgebraicIndependent.natCard_le_ringKrullDim`,
`TauCeti.exists_algebraicIndependent_of_le_ringKrullDim`; Mathlib's Krull dimension.

Target in prose, a step of the route of 4.3, read off from Tau Ceti. For a proper ideal `J` of a
polynomial ring `k[x]` in a finite set of variables, the Krull dimension of `k[x] ⧸ J` is the
largest size of a set `T` of variables such that no nonzero member of `J` involves only the
variables in `T` (Cox–Little–O'Shea IVA, §9.5, Corollary 4, p. 509, for `J = I(V)`).

*Proof route.* The classes of the variables in `T` are algebraically independent modulo `J`
exactly when `J ∩ k[x_T] = 0`. Tau Ceti
(`TauCeti/RingTheory/KrullDimension/FiniteType.lean`) gives both bounds: independent elements of
a finitely generated algebra bound its Krull dimension from below
(`AlgebraicIndependent.natCard_le_ringKrullDim`), and if the dimension is at least `d` then `d`
independent elements can be chosen among any generating set
(`TauCeti.exists_algebraicIndependent_of_le_ringKrullDim`), here among the classes of the
variables; an independent family is injective, so these are the classes of `d` distinct
variables.

**Checks.**
- For the twisted cubic the largest such `T` has `2` elements (for example `{x, w}`), and the
  Krull dimension is `2`.
- `J = ⊥`: `T` is all `n` variables.
- Negative control: `J = ⊤` is excluded; there the Krull dimension is `⊥`, while no `T` passes
  the test (`1 ∈ J` involves no variable and is not `0`), and the supremum of the empty family
  is `0`.

### 4.3 The degree of the Hilbert polynomial

*Needs:* 4.1, 4.2; Tau Ceti `MonomialOrder.finrank_map_weightedHomogeneousSubmodule`.

Here `P` is a Hilbert polynomial of a homogeneous ideal `I` (4.1): any `P ∈ ℚ[X]` with
`hilbertFunction I s = P(s)` for all large `s`, which is a hypothesis of both theorems.

- **Degree and dimension** (`ringKrullDim_quotient_eq_natDegree_hilbertPolynomial_add_one`):
  over any field, for a homogeneous ideal `I` with `P ≠ 0`,
  `ringKrullDim (k[x] ⧸ I) = deg P + 1`. This adapts Cox–Little–O'Shea IVA, §9.3, Theorem 11,
  p. 493, which over an algebraically closed field equates the degree of the Hilbert polynomial
  of `I` with that of `I(V(I))` and with the largest dimension of a coordinate subspace in the
  zero set of the leading-term ideal; here Krull dimension replaces the dimension of the zero
  set, and no hypothesis on the field remains. Open access: the Stacks Project, Lemma 10.117.1,
  Tag 00P6, states `dim S = deg P + 1` over any field for a graded algebra `S` generated by
  finitely many elements of degree `1` with `S₀ = k`, with `deg 0 = −1`; for `S = k[x] ⧸ I` with
  `I` homogeneous and proper this is the statement for `P ≠ 0`.
- **The zero polynomial** (`hilbertPolynomial_eq_zero_iff`): for a homogeneous ideal `I`,
  `P = 0` if and only if `idealOfVars ^ r ≤ I` for some `r` (Cox–Little–O'Shea IVA, §9.3,
  Exercise 15(a), p. 497).

Corollary in prose: for `P ≠ 0`, `deg P < n` in `n` variables, since `dim k[x] = n`. (For
`P = 0`, with the degree taken as the natural number `0`, this fails in no variables.) Tau Ceti's
`TauCeti.GradedModule.hilbertSerre_field` gives the bound `degree P < n` in `WithBot ℕ`, which
holds in every case.

*Proof route.* The route is this roadmap's, assembled from the source's steps. By hypothesis
the values of `P` are those of the Hilbert function in all large
degrees. By Tau Ceti's
`MonomialOrder.finrank_map_weightedHomogeneousSubmodule`, for any monomial order,
`hilbertFunction I s` counts the standard monomials of degree `s`, the exponents of degree `s`
outside the monomial ideal `M` of leading terms of `I`. For each set `T` of variables free of
the generators of `M` the monomials in `T` of degree
`s` are standard, so the count is at least `C(s + #T − 1, #T − 1)`; conversely the standard
monomials lie in finitely many translates of coordinate subspaces whose index sets avoid the
generators (Cox–Little–O'Shea IVA, §9.2, Theorem 3, p. 477, and Proposition 8, p. 482). Hence
`deg P + 1` is the largest `#T` with no generator of `M` supported in `T` (the monomial step of
Theorem 11), and when no nonempty `T` exists the count vanishes in large degrees and `P = 0`.
Such a `T` is
independent modulo `I`: a nonzero member of `I` involving only `T` has its leading monomial in
`M` and supported in `T`. Conversely, for `T` independent modulo `I` the monomials of degree `s`
in `T` are linearly independent modulo `I`, so `hilbertFunction I s ≥ C(s + #T − 1, #T − 1)` and
`#T ≤ deg P + 1` (compare §9.5, Corollary 4, p. 509). With 4.2 this gives
`dim k[x] ⧸ I = deg P + 1`. For `P = 0`: the Hilbert
function vanishes in large degrees exactly when every monomial of large degree lies in `I`, that
is, `idealOfVars ^ r ≤ I`.

**Checks.**
- Twisted cubic: `P = 3s + 1` of degree `1`, and `dim k[x, y, z, w]/I = 2`.
- `(x²)` in `k[x, y]`: `P = 2`, degree `0`, and `dim k[x, y]/(x²) = 1`.
- `(x, y, z)²` in `k[x, y, z]`: Hilbert function `1, 3, 0, 0, …`, `P = 0`, and the square of the
  ideal of the variables lies in `I`.
- No variables: `k[x] = k`, `P = 0`, and `idealOfVars = ⊥` lies in every ideal.
- `⊥` in one variable: `P = 1`, of degree `0`, and `dim k[x] = 1`; no power of `(x)` is `⊥`.
- `⊥` in two variables: `P = s + 1`, of degree `1`, and `dim k[x, y] = 2`.
- `⊤`: `P = 0`, and `idealOfVars ^ 0 = ⊤` lies in `I`.
- Negative control (`P ≠ 0`): for `⊥` in no variables `P = 0`, the degree taken as a natural
  number is `0`, and `k` has Krull dimension `0`, not `1`; for `⊤` the Krull dimension of the
  zero ring is `⊥`.
- Negative control (homogeneity): for `(x − 1)` in `k[x]`, the polynomial `P = 1`, of
  degree `0`, has the values of the Hilbert function (4.1), while `k[x] ⧸ (x − 1) = k` has
  Krull dimension `0`, not `1`.

### 4.4 Projective zero sets and the projective Nullstellensatz

*Needs:* 4.3; [ZeroDimensionalIdeals] 1.1 for the affine-cone corollary; Mathlib
`MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`, `Projectivization.submodule`,
`Projectivization.submodule_mk`; Tau Ceti `TauCeti.complexProjectiveZeroLocus`,
`TauCeti.mem_complexProjectiveZeroLocus`, `TauCeti.exists_homogeneous_coordinate_certificate`.

**Definition** (`projectiveZeroLocus`). The projective zero set of an ideal `I` of `k[x]`, in
any set `σ` of variables and over any field: the points `p` of `ℙ k (σ → k)` such that every
member of `I` vanishes at every vector of the line `p.submodule`. This is the definition of
Tau Ceti's `TauCeti.complexProjectiveZeroLocus`, which is stated over `ℂ` for a family of
polynomials in `Fin N` variables; the two agree where both apply.

- **Comparison** (`projectiveZeroLocus_span_range_eq_complexProjectiveZeroLocus`): over `ℂ` the
  projective zero set of the ideal generated by a family `p` is
  `TauCeti.complexProjectiveZeroLocus p`. This is proved in `Suggested.lean`; through it Tau
  Ceti's lemmas on unions, powers, linear pullbacks and chart equations apply over `ℂ`.
- **Representatives** (`mk_mem_projectiveZeroLocus_iff`): for homogeneous `I` and `v ≠ 0`, the
  point of `v` lies in `projectiveZeroLocus I` exactly when `v` is a common zero of `I`. Proved
  API: this is proved in `Suggested.lean`.
- **The projective weak Nullstellensatz** (`projectiveZeroLocus_eq_empty_iff`): over an
  algebraically closed field and in a finite set of variables, for homogeneous `I`, `V(I) = ∅`
  if and only if `idealOfVars ^ r ≤ I` for some `r` (Cox–Little–O'Shea IVA, §8.3, Theorem 8,
  (i) ⇔ (iv), p. 410; open access: Fulton, §4.2, the projective Nullstellensatz, part (1),
  p. 46, in the form that `I` contains all forms of large degree).

Corollaries in prose. Over an algebraically closed field, `V(I) = ∅` if and only if the Hilbert
polynomial is `0` (4.3; Cox–Little–O'Shea IVA, §9.3, Exercise 15(b), p. 497). The affine cone:
over an algebraically closed field and in a finite set of variables, for homogeneous `I`,
`k[x] ⧸ I` is finite-dimensional if and only if `I` has no common zero other than `0`. This is
the finiteness theorem of [ZeroDimensionalIdeals] 1.1 (the quotient is finite-dimensional
exactly when the zero set is finite) with *Representatives*: the zero set of a homogeneous ideal
contains the line of each of its nonzero points, and a line over an infinite field is infinite.

*Proof route.* The line of the point of `v` is spanned by `v`
(`Projectivization.submodule_mk`). A homogeneous `I` contains the homogeneous components of its
members, and a form that vanishes at `v` vanishes at every `c v`. `V(I) = ∅` says that `0` is
the only
common zero in `kⁿ`. Tau Ceti's `TauCeti.exists_homogeneous_coordinate_certificate`
(`TauCeti/RingTheory/MvPolynomial/Homogeneous/ProjectiveNullstellensatz.lean`), applied with
the homogeneous members of `I` as its equations and the empty family of forms, then gives one
exponent `N` with `x_i ^ N ∈ I` for every variable; its proof is the Nullstellensatz
(`MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`). A monomial of degree `r = #σ (N − 1) + 1`
has an exponent at least `N`, so `idealOfVars ^ r ≤ I`. Conversely, if `idealOfVars ^ r ≤ I`
and `v ≠ 0`, some `v i ≠ 0`, and `x_i ^ r ∈ I` does not vanish at `v`.

**Checks.**
- `I = (x, y, z)²`: `V(I) = ∅`, and `k[x, y, z]/I` has dimension `4`.
- `I = (x² + y²)` over `ℂ`: `V(I) = {[1 : i], [1 : −i]}`, and no power of `(x, y)` lies in `I`.
- Negative control: over `ℝ`, `(x² + y²)` has no real projective zero but Hilbert polynomial `2`,
  so the field must be algebraically closed.
- `I = (x − 1)` in `k[x, y]`, not homogeneous: `x − 1` vanishes at `(1, 0)` and at no other
  vector `(c, 0)` of the line, so the point `[1 : 0]` is not in `projectiveZeroLocus I`. Negative
  control: over a field with more than two elements, a definition that evaluates at one chosen
  representative would give an answer depending on the choice.
- No variables: `ℙ` of the zero space is empty, `V(I) = ∅`, and `idealOfVars = ⊥` lies in `I`.

### 4.5 The dimension theorem

*Needs:* 4.3, 4.4; Mathlib `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`.

- **Dimension of a projective set**
  (`ringKrullDim_quotient_vanishingIdeal_eq_natDegree_hilbertPolynomial_add_one`): over an
  algebraically closed field, for homogeneous `I` with `V(I) ≠ ∅` and with `P` a Hilbert
  polynomial of `I` (4.1), the coordinate ring `k[x] ⧸ I(V(I))` of the affine cone
  has Krull dimension `deg P + 1`; that is, `dim V(I) = deg P` (Cox–Little–O'Shea IVA, §9.3,
  Theorem 11, p. 493).

*Proof route.* The vanishing ideal of the affine zero set is `√I`
(`MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`), whose quotient has the Krull dimension of
`k[x] ⧸ I`. By 4.4, `V(I) ≠ ∅` forces `P ≠ 0`, and 4.3 applies.

**Checks.**
- Twisted cubic over `ℂ`: a curve, `deg P = 1`.
- `I = (x²)` in `ℂ[x, y]`: `V(I) = {[0 : 1]}`, `deg P = 0`, and the cone `x = 0` has dimension
  `1`.
- `I = ⊥` in `ℂ[x]`: `V(I)` is the one point of `ℙ⁰`, `P = 1`, and the cone `ℂ` has dimension
  `1`.
- Negative control: for `I = (x, y)²`, `V(I) = ∅` and the hypothesis fails; `P = 0`, whose
  degree taken as a natural number is `0`, and the cone `{0}` has coordinate ring `k`, of Krull
  dimension `0`, not `1`.

### Dependencies

[ZeroDimensionalIdeals] 1.1; [AlgebraicModuliForArithmeticGeometry] 1.5; the Hilbert function of
[MacaulayHilbertFunctions] (its Conventions, item 3); Tau Ceti's graded quotients, Hilbert–Serre
theorem, dimensions of forms, graded standard-monomial bases, transcendence degrees, homogeneous
certificates and projective zero loci; Mathlib's Nullstellensatz, Krull dimension and
`Polynomial.hilbertPoly`.

## Layer 5: degree bounds

### 5.1 Linear systems over polynomial rings

*Needs:* Mathlib `Matrix.mulVec`, `AlgebraicClosure`.

- **Hermann's bound for linear systems** (`exists_mulVec_eq_totalDegree_le`): over a field `F`,
  if `A y = b` is solvable over `F[x₁, …, x_N]`, the entries of `A` have degree at most `d` and
  those of `b` at most `D`, then it has a solution of degree at most
  `D + (#rows + d + 2) ^ (4 ^ N)` (von zur Gathen–Gerhard, §21.7, pp. 616–617, citing Hermann
  for a doubly exponential bound; open access: Aschenbrenner, Theorem 3.4, p. 18, the bound
  `(2 m d)^(2^N)` for `m` rows and entries of `A` and `b` of degree at most `d`, by the same
  induction).

*Proof route.* Hermann's induction on `N`. Over an infinite field: reduce to a system of full
row rank by a nonzero maximal minor; after a generic linear change of coordinates the minor is
monic in `x_N`, and division by it in `x_N` bounds the `x_N`-degree of a solution; comparing
coefficients of powers of `x_N` turns the system into one in `N − 1` variables with more rows and
entries of bounded degree, to which induction applies. The recursion for the bound is
`B(0) = 0` and `B(N + 1) = B(N)` at `m (m d)` rows and degree `d + m d`, plus `(m + 1) d`, which
stays below `(m + d + 2) ^ (4 ^ N)`. Over a finite field, solve over `AlgebraicClosure F` and
map back the coefficients by an `F`-linear retraction of `F → AlgebraicClosure F`, which keeps
degrees.

**Checks.**
- No rows: `A y = b` is vacuous and `y = 0` has degree `0`.
- `N = 0`: the bound is `D + (#rows + d + 2)`; the system is linear over `F`, and a solution of
  degree `0` exists.
- Negative control: without solvability, `x y = 1` over `F[x]` has no solution of any degree.

### 5.2 Hermann's bound for ideal membership

*Needs:* 5.1.

- **Cofactors** (`exists_linearCombination_totalDegree_le`): over a field, if every member of `S`
  has degree at most `d` and `f ∈ Ideal.span S`, then `f = ∑ q_b b` with
  `deg q_b ≤ deg f + (d + 2) ^ (8 ^ n)` for every `b`, whatever the number of members of `S`
  (von zur Gathen–Gerhard, §21.7, pp. 616–617, formula (12); open access: Aschenbrenner, the
  theorem of Hermann in the introduction, p. 1, with a bound depending only on `n` and `d` when
  `f` also has degree at most `d`).

*Proof route.* `f` lies in the ideal of a finite subset `T` of `S`. Then `f = ∑ q_b b`, over
`b ∈ T`, is a solvable system of one equation, and 5.1 with one row, whose bound does not depend
on the number of columns, gives cofactors on `T` of degree at most
`deg f + (1 + d + 2) ^ (4 ^ n)`; put `q_b = 0` for the other members of `S`. The bound is at
most `(d + 2) ^ (8 ^ n)` for `n ≥ 1`, since `d + 3 ≤ (d + 2)²`. For `n = 0` every polynomial
is a constant, the cofactors are constants, and the bound holds without 5.1.

**Checks.**
- `n = 0`: every polynomial is a constant and the cofactors are constants; here
  `(1 + d + 2) ^ (4 ^ 0) = d + 3` exceeds `(d + 2) ^ (8 ^ 0) = d + 2`, so the comparison of
  the two bounds is used only for `n ≥ 1`.
- `S = {x − 1}` and `f = xᵏ − 1`: the cofactor `xᵏ⁻¹ + ⋯ + 1` has degree `deg f − 1`.
- Negative control: the bound depends on `deg f`; for `S = {x}` and `f = xᵏ⁺¹` the cofactor `xᵏ`
  has degree `k`, unbounded in `k`.

### 5.3 Reduced bases of homogeneous ideals

*Needs:* Tau Ceti `MonomialOrder.IsReducedGroebnerBasis.isWeightedHomogeneous`,
`MonomialOrder.IsReducedGroebnerBasis.eq_of_degree_le`,
`MonomialOrder.finrank_map_weightedHomogeneousSubmodule`.

- **Reduced bases of homogeneous ideals**
  (`totalDegree_le_of_isReducedGroebnerBasis_of_isHomogeneous`): over a field, if `S` consists
  of forms of degree at most `d` in `N` variables, every member of the reduced Gröbner basis of
  `Ideal.span S`, for any monomial order, has degree at most `(d + 2) ^ (3 ^ N)`. A published
  bound that implies it is Liang, arXiv:1905.07517v3, Corollary 38, p. 17, in the case of a
  free module of rank one: over a field `K`, the reduced Gröbner basis of a proper ideal of
  `K[x₁, …, xₙ]` generated by forms of maximum degree `D`, for any monomial order, has degree
  at most `2 D^(2^(n−1))`. For `n = N ≥ 1` and `D ≤ d` this is at most `(d + 2) ^ (3 ^ N)`;
  the reduced basis of the unit ideal is `{1}`, and in no variables there is no other nonzero
  ideal. The method
  of cone decompositions is attributed to Dubé, whose paper is cited by title only; Liang's
  introduction, p. 1, records Dubé's bound as `2 (d²/2 + d)^(2^(n−1))` for any term order. Von
  zur Gathen–Gerhard, Notes 21.7, p. 618, name Dubé (1990) among the authors of upper bounds for
  the elements of a reduced Gröbner basis, and §21.7, p. 617, formula (13), gives the
  dimension-dependent bound of Mayr and Ritscher. The statement and the route below are those
  of the prior formalization (see *Prior formalization*), which proves the bound in this form.

The route works with cone families, which are internal to it and are not owned definitions. A
*cone* is a set of monomials `x^h · k[x_i : i ∈ u]`, for an exponent `h` and a set `u` of
variables; only its degree `a = deg h` and its dimension `κ = #u` are kept. It has
`C(z − a + κ − 1, κ − 1)` monomials of degree `z ≥ a` when `κ ≥ 1`, one monomial (of degree
`a`) when `κ = 0`, and none of degree below `a`. A *cone family* is a finite multiset of pairs
`(a, κ)`, and its Hilbert function is the sum of these counts. A family is *`q`-standard* if
every cone of positive dimension has degree at least `q`, and for every such cone `(a, κ)` and
every degree `a'` with `q ≤ a' ≤ a` the family has a cone of degree `a'` and dimension at
least `κ`. It is *`q`-exact up to `b`* if moreover it has exactly one cone of positive
dimension in each degree from `q` to `b − 1`, none of positive dimension in degree `b` or
higher, and no cone of degree above `b`.

Targets in prose, each a step of the route. Write `s_L(z)` for the number of standard
monomials of degree `z` of a homogeneous ideal `L`, for the given monomial order.

- *Counting along a generator.* For a homogeneous ideal `L` and a nonzero form `f` of degree
  `e`, `s_L(z) = s_{L + (f)}(z) + s_{L : f}(z − e)` for `z ≥ e`, and `s_L(z) = s_{L + (f)}(z)`
  for `z < e`. Route: multiplication by `f` identifies `k[x] ⧸ (L : f)`, shifted by `e`, with
  `(L + (f)) ⧸ L`, and the graded pieces of a quotient by a homogeneous ideal have the standard
  monomials as a basis (`MonomialOrder.finrank_map_weightedHomogeneousSubmodule`). The colon
  ideal of a homogeneous ideal by a form is homogeneous.
- *Splitting.* For an upward closed set `U` of exponents in `N` variables there is a
  `0`-standard cone family whose Hilbert function counts the exponents outside `U`, such that
  every minimal exponent of `U` other than `0` has degree at most one more than the degree of a
  cone of the family. Route: split the cone `x^h · k[x_u]` recursively. If it avoids `U`, keep
  it. If `h ∈ U`, discard it. Otherwise choose `s ⊆ u` of largest size such that
  `x^h · k[x_s]` avoids `U`, choose `i ∈ u ∖ s`, and split the cone into `x^h · k[x_{u ∖ i}]`
  and `x_i x^h · k[x_u]`. The first branch has fewer variables and the same `h`; the second
  strictly enlarges the set `{c | h + c ∈ U}`, by the maximality of `s`. So the recursion ends,
  by the ascending chain condition for monomial ideals and induction on the number of
  variables; the kept cones are the family, starting from `h = 0` and all variables.
- *Fans.* The cone `(a, κ)` has the Hilbert function of its fan
  `(a, 0), (a + 1, 1), …, (a + 1, κ)`, which splits `x^h · k[x₁, …, x_κ]` as
  `x^h ⊕ x₁ x^h k[x₁] ⊕ ⋯ ⊕ x_κ x^h k[x₁, …, x_κ]`. Consequently a `q`-standard family can
  be replaced, for every `D ≥ q`, by a `D`-standard family with the same Hilbert function, in
  which every cone of the given family is dominated in degree by a cone of the other; and the
  shift of a `q`-standard family by `e` (adding `e` to every degree) is `(q + e)`-standard.
  Route: fan every cone of positive dimension and degree below `D`, by induction on `D − q`.
- *The exact family of the polynomial ring.* For `q ≥ 1` and every `N` there are `b` with
  `q ≤ b ≤ (q + 1) ^ (2 ^ N)` and a cone family that is `q`-exact up to `b` and has the Hilbert
  function `z ↦ C(z + N − 1, N − 1)` of the polynomial ring in `N` variables (`1, 0, 0, …`
  for `N = 0`). Route: peel off cones by decreasing dimension. At the layer of dimension `κ`
  the part not yet decomposed has the Hilbert function of `T × k[κ variables]` for a finite
  multiset `T` of degrees, all at most the next free degree `b`. Pair the members `t` of `T`
  with the degrees `b, b + 1, …, b + #T − 1` and split off from each a cone of degree `b + i`
  and dimension `κ`; the rest is `T' × k[κ − 1 variables]` with `T'` the union of the intervals
  `[t, b + i)`, so `#T' ≤ #T · b + #T (#T − 1)/2`, and the next free degree `b + #T` is at
  most squared at each layer.
- *Comparison.* If `E` is `q`-exact up to `b` and `P` is `q`-standard with the same Hilbert
  function, every cone of `P` has degree at most `b`. Route: induction on `b − a`, for `a ≥ q`
  the lowest degree in which `P` does not have exactly one cone of positive dimension. Below
  `a` the cones of positive dimension of `P` and `E` are the same, by comparing iterated finite
  differences of the two Hilbert functions degree by degree; by the same comparison a cone of
  positive dimension of one family in degree `a` gives one of the other, so `a ≤ b`, and `P`
  has such a cone in degree `a` exactly when `a < b`. Hence if `a < b`, `P` has several of
  them in degree `a`: fan one of least dimension. This keeps `P` `q`-standard and its Hilbert
  function, does not lower its largest degree, and leaves one cone of positive dimension fewer
  in degree `a`; after finitely many fans there is exactly one, and `a` increases. If `a = b`,
  `P` has no cone of positive dimension in degree `b`, hence none in a higher degree, since it
  is `q`-standard. Then the cones of positive dimension of `P` and `E` are the same, and a cone
  of dimension `0` of `P` of degree above `b` would be counted by the Hilbert function of `P`
  and not by that of `E`.

*Proof route.* The members of a reduced basis are homogeneous
(`MonomialOrder.IsReducedGroebnerBasis.isWeightedHomogeneous`), so the degree of a member `g`
is the degree of its leading exponent, and the leading exponents of the members are the minimal
exponents of the upward closed set `U` of leading exponents of the ideal
(`MonomialOrder.IsReducedGroebnerBasis.eq_of_degree_le`). If the leading exponent is `0` the
degree is `0`; this covers `N = 0`. Otherwise let `N ≥ 1`, put `D = max(d, 1)`, discard `0`
from `S`, and take finitely many generators `f₁, …, f_r ∈ S` of the ideal (Hilbert's basis
theorem), of degrees `eⱼ ≤ D`. Write `Lⱼ = (f₁, …, fⱼ)`. By *Counting along a generator*,
`C(z + N − 1, N − 1) = s_{L_r}(z) + ∑ⱼ s_{Lⱼ₋₁ : fⱼ}(z − eⱼ)`, the `j`-th term being `0` for
`z < eⱼ`. *Splitting* gives a `0`-standard family for the standard monomials of each colon
ideal and of `L_r`; shifting the `j`-th by `eⱼ` and raising all of them to `D` by *Fans* gives
`D`-standard families whose sum is a `D`-standard family with the Hilbert function of the
polynomial ring. By *The exact family* and *Comparison* all its cones have degree at most
`(D + 1) ^ (2 ^ N)`. The cone of the family of `L_r` that *Splitting* attaches to the leading
exponent of `g`, a minimal exponent of `U`, is dominated by one of these, so `g` has degree at
most `(D + 1) ^ (2 ^ N) + 1`, which is at most `(d + 2) ^ (3 ^ N)` for `N ≥ 1`.

**Checks.**
- The fan `(a, 0), (a + 1, 1), …, (a + 1, κ)` has the Hilbert function of the cone `(a, κ)`,
  for all `a < 4`, `κ < 5` and degrees below `12`.
- For `(x², y³)` in `k[x, y]` the standard monomials are six cones of dimension `0`, and with
  the cone `x² · k[x, y]` of `(0 : x²)` and the cones `y³ · k[y]`, `x y³ · k[y]` of
  `((x²) : y³) = (x²)` the counts `1, 2, 3, 4, 5, 6` of the polynomial ring are recovered in
  degrees `0, …, 5`.
- `(max(d, 1) + 1) ^ (2 ^ N) + 1 ≤ (d + 2) ^ (3 ^ N)` holds for `1 ≤ N ≤ 5` and `0 ≤ d < 30`.
  Negative control: for `N = 0` and `d = 0` it reads `3 ≤ 2`, so the case `N = 0` is treated
  separately.
- In `k[x, y, z, w]` with grevlex, the forms `x³ − y z w`, `x y − z²`, `x² z − y² w` of degree at
  most `3` generate an ideal whose reduced basis contains `z⁵ − y⁴ w`, of degree `5 > 3`; the
  bound `5⁸¹` allows it.
- `S = ∅`: the reduced basis is empty.
- Negative control: the degree of the reduced basis is not bounded by `d`, as the Check on
  `z⁵ − y⁴ w` shows.

### 5.4 Reduced bases of all ideals

*Needs:* 5.3; Tau Ceti `TauCeti.dehomogenize`, `TauCeti.exists_isHomogeneous_dehomogenize_eq`,
`TauCeti.coeff_dehomogenize_of_isHomogeneous`, `MonomialOrder.exists_isReducedGroebnerBasis`,
`MonomialOrder.IsReducedGroebnerBasis.eq_of_degree_le`,
`MonomialOrder.IsReducedGroebnerBasis.isWeightedHomogeneous`,
`MonomialOrder.exists_pos_weight_lt`;
Mathlib `Matrix.det_le`.

- **Reduced bases** (`exists_totalDegree_le_of_isReducedGroebnerBasis`): there is an absolute
  constant `c` such that, over every field and for every monomial order, the members of the
  reduced Gröbner basis of an ideal generated by polynomials of degree at most `d` in `n`
  variables have degree at most `(d + 2) ^ (c ^ n)` (von zur Gathen–Gerhard, §21.7, p. 617,
  formula (13), for a bound of this shape that does not depend on the number of generators).
  A published bound that implies the statement with `c = 3` is Liang, arXiv:1905.07517v3,
  Corollary 42, p. 19, in the case of a free module of rank one: the reduced Gröbner basis of
  a proper ideal of `K[x₁, …, xₙ]` generated by polynomials of maximum degree `D`, for any
  monomial order, has degree at most `2 D^(2^n)`, which for `n ≥ 1` and `D ≤ d` is at most
  `(d + 2) ^ (3 ^ n)`. Dubé's bound, as Liang's introduction, p. 1, quotes it for an ideal
  generated by polynomials of degree at most `d`, is `2 (d²/2 + d)^(2^(n−1))`.

Targets in prose, each a step of the route, for a monomial order `m` on `k[x₁, …, xₙ]`.

- *The extended order.* The relation on exponents of `x₀, x₁, …, xₙ` that compares the
  exponents of `x₁, …, xₙ` by `m` and breaks ties by the exponent of `x₀` is a monomial order
  `m'`. For a nonzero form `p`, the leading exponent for `m` of its dehomogenization at `x₀`
  (`TauCeti.dehomogenize`) is the leading exponent of `p` for `m'` with the exponent of `x₀`
  deleted. Route: the monomials of a form of degree `e` are determined by their exponents of
  `x₁, …, xₙ`, so dehomogenization is injective on them and keeps their coefficients
  (`TauCeti.coeff_dehomogenize_of_isHomogeneous`), and `m'` compares two of them as `m`
  compares their images.
- *A Gröbner basis of bounded degree.* Suppose that for `m'` every member of the reduced basis
  of an ideal generated by forms of degree at most `d` in `n + 1` variables has degree at most
  `B`. Then every nonzero `f` of an ideal `I` of `k[x₁, …, xₙ]` generated by a set `S` of
  polynomials of degree at most `d` has a nonzero `g ∈ I` of degree at most `B` whose leading
  monomial divides that of `f`. Route: each `b ∈ S` is the dehomogenization of a form of degree
  `d` (`TauCeti.exists_isHomogeneous_dehomogenize_eq`); let `J` be the ideal these forms
  generate. Writing `f = ∑ q_b b` and homogenizing the cofactors to a common degree shows that
  `f` is the dehomogenization of a nonzero form `H ∈ J`. The reduced basis of `J` for `m'`
  (`MonomialOrder.exists_isReducedGroebnerBasis`) has a member `G` whose leading monomial
  divides that of `H`; `G` is a form, since `J` is generated by forms
  (`MonomialOrder.IsReducedGroebnerBasis.isWeightedHomogeneous`). Its dehomogenization `g` lies
  in `I`, is nonzero and of degree at most `B`, and by *The extended order*, applied to the
  forms `G` and `H`, its leading monomial divides that of `f`.
- *Small weights.* Finitely many strict comparisons `aⱼ < bⱼ` of a monomial order on `n`
  variables, between exponents with entries at most `K`, are realized by one weight with
  integer entries between `1` and `n! (K + 1)ⁿ`. Route: some positive integral weight realizes
  them (`MonomialOrder.exists_pos_weight_lt`). Write the comparisons and the positivity of the
  entries as inequalities `⟨r, w⟩ ≥ 1` with integer rows `r` of entries at most `K + 1` in
  absolute value. From a rational solution move along a direction orthogonal to the tight
  rows until a further row becomes tight; when the tight rows span, `n` independent ones
  determine `w`, and by Cramer's rule `w` is a vector of minors divided by a nonzero integer
  determinant, so multiplying by that determinant gives an integral solution whose entries are
  bounded by `Matrix.det_le`.
- *From a Gröbner basis of bounded degree to the reduced basis.* If every nonzero member of
  `I` has a nonzero `g ∈ I` of degree at most `B` whose leading monomial divides its own, then
  every member of the reduced basis of `I` has degree at most `B + B · (B · n! (B + 1)ⁿ)`.
  Route: each member of the reduced basis has the leading monomial of some `h ∈ I` of degree
  at most `B`, by the minimality of the leading exponents of a reduced basis
  (`MonomialOrder.IsReducedGroebnerBasis.eq_of_degree_le`), and it is obtained
  from `h` by replacing, repeatedly, a non-leading monomial `x^γ x^ν`, with `x^ν` the leading
  monomial of such an `h'`, by the monomials `x^γ x^u` for the non-leading monomials `x^u` of
  `h'`. There are finitely many pairs `(u, ν)`, all of degree at most `B`, and `u < ν` in the
  order, so by *Small weights* there is a weight `w` with positive integer entries at most
  `n! (B + 1)ⁿ` and `w(u) < w(ν)` for all of them. The quantity `deg t + B · w(t)` of a
  monomial `t` does not
  increase in a replacement, since the degree grows by at most `B` and the weight drops by at
  least `1`; it is at most `B + B · (B · n! (B + 1)ⁿ)` on the monomials of `h`, and it bounds
  the degree. The replacements end because the order is a well-order. The result `r` is monic
  with the leading monomial of the member `g`, lies in `I`, and has no other monomial divisible
  by a leading monomial of `I`; so has `g`, and `g − r ∈ I` has no monomial divisible by a
  leading monomial of `I`, hence `g = r`.

*Proof route.* For `n = 0` every polynomial has degree `0`. For `n ≥ 1`, 5.3 in `n + 1`
variables, for the order `m'`, gives `B = (d + 2) ^ (3 ^ (n + 1))` in *A Gröbner basis of
bounded degree*, and *From a Gröbner basis of bounded degree to the reduced basis* gives the
bound `B + B · (B · n! (B + 1)ⁿ) ≤ B ^ (3n + 3)`, which is of the form `(d + 2) ^ (c ^ n)`,
since `3 ^ (n + 1) · (3n + 3) ≤ c ^ n` for `n ≥ 1` once `c ≥ 54`.

**Checks.**
- `n = 0`: the reduced basis is `∅` or `{1}`, of degree `0`.
- `d = 0`: the ideal is `0` or the unit ideal, again of degree `0`.
- Negative control: the doubly exponential form cannot be improved to a single exponential in
  general (Mayr–Meyer; see *Beyond this roadmap*).

### Dependencies

Mathlib's matrices and algebraic closure; Tau Ceti's reduced bases, graded standard-monomial
bases and dehomogenization.

## Layer 6: Bézout's theorem

### 6.1 Quotients by regular sequences of forms

*Needs:* 4.1; Tau Ceti `TauCeti.GradedAlgebra.quotientPiece`,
`TauCeti.GradedAlgebra.gradedAlgebraQuotientPiece`,
`TauCeti.GradedAlgebra.map_quotientPiece_quotientPiece`,
`TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_add`,
`TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_of_lt`,
`TauCeti.GradedAlgebra.mk_finrank_quotientPiece_of_isWeaklyRegular`; Mathlib
`RingTheory.Sequence.IsWeaklyRegular`.

- **One regular form** (`hilbertFunction_sup_span_singleton_add`): if `I` is homogeneous and the
  form `f` of degree `d` is regular on `k[x] ⧸ I`, then
  `hilbertFunction (I ⊔ (f)) (d + s) + hilbertFunction I s = hilbertFunction I (d + s)`.
  Proved API: this is proved in `Suggested.lean`, from Tau Ceti's lemmas below.

The form used in the routes of 6.3 and 6.5 is Tau Ceti's: for a weakly regular sequence of forms
`g₁, …, g_r` of degrees `d₁, …, d_r` in `n` variables, the Hilbert series of `k[x] ⧸ (g)` times
`(1 − X)ⁿ` is `∏ (1 − X^dᵢ)`. This is
`TauCeti.GradedAlgebra.mk_finrank_quotientPiece_of_isWeaklyRegular`
(`TauCeti/RingTheory/GradedAlgebra/HilbertSeries/RegularSequence.lean`), for the grading of
`k[x]` by forms and the list of pairs `(gᵢ, dᵢ)`, with the series of `k[x]` from 4.1; it is not
restated here.

Corollary in prose: below the degree of `f` nothing changes: the Hilbert functions of
`I + (f)` and of `I` agree in the degrees `t < d`, without regularity
(`TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_of_lt`, through the same
identification).

*Proof route.* For homogeneous `I` the images of the forms of degree `s` grade `A = k[x] ⧸ I`
(`TauCeti.GradedAlgebra.gradedAlgebraQuotientPiece`). The third isomorphism theorem
`(k[x] ⧸ I) ⧸ (f̄) ≅ k[x] ⧸ (I + (f))` carries the image of the forms of degree `s` on the left to
that on the right (`TauCeti.GradedAlgebra.map_quotientPiece_quotientPiece`), so the Hilbert
function of `I + (f)` is that of `A ⧸ (f̄)`. Tau Ceti's exact sequence
`0 → A_s → A_(d + s) → (A/(f̄))_(d + s) → 0` of multiplication by the regular element `f̄`
(`TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_add`) gives the identity.

**Checks.**
- `(x², y³)` in `k[x, y]`: Hilbert function `1, 2, 2, 1, 0, …`, and the series times `(1 − X)²`
  is `1 − X² − X³ + X⁵ = (1 − X²)(1 − X³)`.
- A nonzero constant (degree `0`) is regular, the quotient is `0`, and the factor
  `1 − X⁰ = 0` agrees.
- Negative control: `(x², x y)` is not regular; its series times `(1 − X)²` is `1 − 2X² + X³`,
  not `(1 − X²)²`.

### 6.2 Regularity of forms with a finite quotient

*Needs:* [ReflectionInvariantTheory] 1.2; Mathlib `SymmetricAlgebra.equivMvPolynomial`.

This subsection has no target of its own: the regularity of a homogeneous system of parameters
of a polynomial ring over a field is [ReflectionInvariantTheory] 1.2, the case of the trivial
group, where the polynomial ring is free over the subalgebra generated by the parameters.

Corollary in prose, in the terms of this roadmap: `n` forms `g₁, …, gₙ` of positive degree in
`k[x₁, …, xₙ]` whose quotient `k[x] ⧸ (g)` is finite-dimensional form a weakly regular sequence
(Mathlib's `RingTheory.Sequence.IsWeaklyRegular` for `List.ofFn g`).

*Proof route.* Choose forms `η` whose classes are a basis of `k[x] ⧸ (g)`. By induction on the
degree every form is a combination of the `η` with coefficients in `k[g₁, …, gₙ]`: a form `h`
is a combination of `η` plus `∑ aᵢ gᵢ` with forms `aᵢ` of lower degree, since the `gᵢ` have
positive degree. So `k[x]` is a finite module over `k[g]`, and `g` is a homogeneous system of
parameters in the sense of [ReflectionInvariantTheory] 1.2, which is stated for the symmetric
algebra of the dual of a vector space; `SymmetricAlgebra.equivMvPolynomial`, for the dual of
the standard basis of `kⁿ`, carries the statement to `k[x₁, …, xₙ]`. For `n = 0` the sequence
is empty.

**Checks.**
- `(x², y³)` in `k[x, y]`: finite quotient of dimension `6`, and the sequence is regular.
- Negative control (finiteness): `(x, x)` in `k[x, y]` has an infinite quotient and `x` is not
  regular modulo `x`.
- Negative control (positive degrees): `(0, 1)` in `k[x, y]` has quotient `0`, finite, but `0` is
  not regular on `k[x, y]`.

### 6.3 Bézout's theorem for `n` equations

*Needs:* 4.4, 6.1, 6.2; [ZeroDimensionalIdeals] 1.2; Tau Ceti `MvPolynomial.pointMultiplicity`,
`MvPolynomial.finsum_mem_pointMultiplicity_eq_finrank`; Mathlib `card_algHom_le_finrank` through
[ZeroDimensionalIdeals] 1.2.

- **The dimension count** (`finrank_quotient_eq_prod_totalDegree`): over any field, if the
  leading forms `homogeneousComponent (deg fᵢ) fᵢ` of `f₁, …, fₙ ∈ k[x₁, …, xₙ]` generate an
  ideal of finite codimension, then `k[x] ⧸ (f₁, …, fₙ)` is finite-dimensional, of dimension
  `∏ deg fᵢ` (Cox–Little–O'Shea UAG, Chapter 3, Theorem (5.5), p. 115, over `ℂ` for
  `dᵢ ≥ 1` under the hypothesis of no solutions at infinity).

Corollaries in prose. Count with multiplicity: over an algebraically closed field, under the same
hypothesis, the multiplicities `MvPolynomial.pointMultiplicity` of the common zeros sum to
`∏ deg fᵢ`; this is the dimension count with Tau Ceti's
`MvPolynomial.finsum_mem_pointMultiplicity_eq_finrank`, by which the multiplicities of the points of
a finite-dimensional quotient over an algebraically closed field sum to its dimension (the degree
comparison of [ZeroDimensionalIdeals] 2.3). Over an algebraically closed field and for `dᵢ ≥ 1`, the
hypothesis is that the leading forms have no common zero other than `0` (4.4). Over any field
`k ⊆ K`, the system has at most `∏ deg fᵢ` common zeros in `Kⁿ`, by the bound of the number of
points by the dimension that [ZeroDimensionalIdeals] 1.2 reads from Mathlib's
`card_algHom_le_finrank`.

*Proof route.* If some `fᵢ` is a nonzero constant both sides are `0`; otherwise all degrees are
positive, since a zero `fᵢ` gives an infinite quotient. The leading forms `gᵢ` form a regular
sequence (6.2), so by 6.1 the series of `k[x] ⧸ (g)` is `∏ (1 + X + ⋯ + X^(dᵢ − 1))`, of total
dimension `∏ dᵢ`. Choose forms `η` whose classes are a homogeneous basis of `k[x] ⧸ (g)`. Every
polynomial `h` is congruent modulo `(f)` to a combination of `η` by induction on `deg h`: its top
form is a combination of `η` plus `∑ aᵢ gᵢ` with forms `aᵢ`, and subtracting
`∑ aᵢ fᵢ` lowers the degree. They are independent: a relation `∑ cⱼ ηⱼ = ∑ aᵢ fᵢ` with the
`aᵢ fᵢ` of least maximal degree has top forms giving a syzygy of `g`, which by regularity is a
Koszul syzygy, and subtracting it lowers the degree. So `η` is a basis of `k[x] ⧸ (f)`.

**Checks.**
- Circle and ellipse `x² + y² − 1`, `x²/4 + y² − 1`, in characteristic other than `2` and `3`:
  leading forms with finite quotient of dimension `4`, and `dim k[x, y]/(f) = 4 = 2 · 2`; the
  zeros `(0, ±1)` have multiplicity `2` each. In characteristic `3` the two equations are the
  same one and the quotients are infinite-dimensional.
- `(x + x², y)`: dimension `2 = 2 · 1`; `(x² + 1, y)` over `ℝ`: dimension `2`, no real zero.
- `n = 0`: the quotient is `k`, of dimension `1`, the empty product.
- A nonzero constant member: `(1, y²)` gives quotient `0` and product `0 · 2 = 0`.
- Negative control: `x y − 1`, `x y + y − 2` have leading forms `x y`, `x y` with infinite
  quotient; the system has the single zero `(1, 1)` and `dim = 1 ≠ 4`.

### 6.4 Multiplicities at projective points

*Needs:* 4.4; 6.1, through Steps 1 and 2 of the route of 6.5, for the comparison with lengths;
Tau Ceti `MvPolynomial.pointMultiplicity`, `MvPolynomial.pointMultiplicity_def`,
`TauCeti.finrank_eq_length_mul_finrank_residueField`, `Projectivization.affineOpen`,
`Projectivization.exists_mem_affineOpen`, `Projectivization.mk_mem_affineOpen_iff`,
`Projectivization.affineChart`, `Projectivization.affineChart_mk`, `TauCeti.dehomogenize`,
`TauCeti.aeval_dehomogenize`, `TauCeti.eval_dehomogenize_div`; Mathlib `Fin.find`, `Module.length`,
`Module.length_eq_finrank`, `IsLocalRing.length_restrictScalars`, `IsLocalization.AtPrime`,
`IsRelPrime`.

**Definitions** (`chartIndex`, `projectivePointMultiplicity`). The chart index of a point
`p ∈ ℙⁿ` is the first index `i` with `p ∈ Projectivization.affineOpen i` (Mathlib's `Fin.find`;
one exists by `Projectivization.exists_mem_affineOpen`). The multiplicity of `p` for `I` is
`pointMultiplicity` of the dehomogenized ideal `I.map (TauCeti.dehomogenize i)` at the point
`Projectivization.affineChart i p` of Tau Ceti's standard chart, for `i` the chart index
(Fulton, §3.3, Theorem 3, p. 37, for plane curves, `I(P, F ∩ G) = dim O_P/(F, G)`). The affine
coordinates of a point are not a definition of this roadmap: they are Tau Ceti's chart.

- **The chart index** (`mem_affineOpen_chartIndex`): `p` lies in the standard affine open of
  its chart index. This is proved in `Suggested.lean`.
- **Any chart** (`projectivePointMultiplicity_eq`): for homogeneous `I`, `v ≠ 0` and any `i`
  with `v i ≠ 0`, the multiplicity at the point of `v` is `pointMultiplicity` of
  `I.map (TauCeti.dehomogenize i)` at `(v j / v i)`.
- **Any linear chart** (`projectivePointMultiplicity_eq_pointMultiplicity_sup_span`): for
  homogeneous `I`, `v ≠ 0` and a linear form `ℓ` with `ℓ(v) ≠ 0`, the multiplicity at the point
  of `v` is `pointMultiplicity` of `I ⊔ Ideal.span {ℓ - 1}`, an ideal of `k[x₀, …, xₙ]`, at the
  vector `ℓ(v)⁻¹ v`. Fulton, §5.3, proof of Bézout's theorem, p. 57, computes all the
  multiplicities in the chart `Z = 1` after a projective change of coordinates; the linear
  form `ℓ` takes the place of `Z`, and no coordinates are changed.
- **Off the zero set** (`projectivePointMultiplicity_eq_zero_of_notMem`): for homogeneous `I`,
  the multiplicity is `0` at points outside `projectiveZeroLocus I`. Proved API: this is proved
  in `Suggested.lean`.
- **Comparison with lengths** (`projectivePointMultiplicity_span_pair_eq_length`): over any
  field, let `f, g ∈ k[x₀, x₁, x₂]` be relatively prime forms, `v ≠ 0`, `i` an index with
  `v i ≠ 0`, and `R` a localization of `k[x, y]` at the maximal ideal of the chart point
  `(v j / v i)` (Mathlib's `IsLocalization.AtPrime`). Then the multiplicity of the point of `v`
  for the ideal of `f` and `g` is the length over `R`, Mathlib's `Module.length`, of the
  quotient of `R` by the images of `TauCeti.dehomogenize i f` and `TauCeti.dehomogenize i g`;
  the equality is one of elements of `ℕ∞`, whose left side is a natural number, so the length
  is finite. This length is the object of Tau Ceti's theorems on quotients by two equations
  (`TauCeti/RingTheory/Intersection/Basic.lean`). Those theorems are stated for
  `Module.length R (R ⧸ Ideal.span {f, g})` with `f, g` in any commutative ring `R`; they
  define no intersection number of their own and do not localize, so the local ring is given
  to them, and here it is `R`. Among them are `TauCeti.exists_nat_length_quotient_span_pair`
  (the length is finite when the two equations generate an ideal whose radical is the maximal
  ideal of a Noetherian local ring), `TauCeti.length_quotient_span_pair_comm` (symmetry) and
  `TauCeti.ord_eq_length_quotient_span_pair` (the length is the order of vanishing of one
  equation along the other). The field need not be algebraically closed: the chart point has
  coordinates in `k`, so the residue field of `R` is `k`.

*Proof route.* For a coordinate `i`, the substitution `x_i = 1`, which is
`TauCeti.dehomogenize i`, identifies `k[x₀, …, xₙ] ⧸ (I + (x_i − 1))` with the quotient of
`k[x_j : j ≠ i]` by `I.map (TauCeti.dehomogenize i)`, and the point `ℓ(v)⁻¹ v` for `ℓ = x_i`
with the chart point `(v j / v i)` (`TauCeti.aeval_dehomogenize` tracks the evaluation,
`Projectivization.affineChart_mk` the chart, and `Projectivization.mk_mem_affineOpen_iff` says
that the point of `v` lies in the open of `i` exactly when `v i ≠ 0`), so the two local
quotients agree. This reduces
*Any chart* to *Any linear chart* for two coordinates, and the definition to the linear form
`x_i` for the chart index `i`. For two linear forms `u`, `ℓ` not vanishing at `v`, write
`q = u(v)⁻¹ v` and `q' = ℓ(v)⁻¹ v`. The substitution `x ↦ x/ℓ(x)` maps `k[x]` to the local
quotient at `q` of `I + (u − 1)`, where `ℓ` is a unit; it kills `ℓ − 1`, and it kills `I`
because `I` is generated by forms, whose values scale by powers of `ℓ(x)⁻¹`; a polynomial not
vanishing at `q'` goes to a unit. So it induces a map from the local quotient at `q'` of
`I + (ℓ − 1)`, and `x ↦ x/u(x)` induces its inverse. Off the zero set, some form `f ∈ I` with
`f(v) ≠ 0` dehomogenizes to a unit of the local ring of the chart
(`TauCeti.eval_dehomogenize_div`), so the local quotient is `0`.

Comparison with lengths. Write `f_i`, `g_i` for the dehomogenized forms and `a` for the chart
point. The dehomogenized ideal of `(f, g)` is `(f_i, g_i)`, so by *Any chart* the multiplicity
is the dimension over `k` of `M = L ⧸ (f_i, g_i) L`, for `L` the localization of `k[x, y]` at
the maximal ideal of `a` that the definition of `pointMultiplicity` uses. Two localizations at
one prime are isomorphic as algebras over `k[x, y]`, so `R` may take the place of `L` on both
sides. `M` is finite-dimensional: by the first step of this route `k[x, y] ⧸ (f_i, g_i)` is
`k[x₀, x₁, x₂] ⧸ (f, g, x_i − 1)`, which is finite-dimensional by Steps 1 and 2 of the route of
6.5 for the linear form `x_i` (these steps use 6.1 and not 6.4, so there is no cycle), and the
localization of a finite-dimensional algebra at a maximal ideal is a quotient of it. Evaluation
at `a` identifies the residue field `R ⧸ 𝔪` with `k`. For the local `k`-algebra `R`, Tau Ceti's
`TauCeti.finrank_eq_length_mul_finrank_residueField` (`TauCeti/RingTheory/Length.lean`, from
Mathlib's `IsLocalRing.length_restrictScalars`) says that the dimension of `M` over `k` is its
length over `R`, read in `ℕ` by `toNat`, times the degree of the residue field of `R` over `k`,
which is `1`. The length is finite: were it `⊤`, the dimension would be `0`, so `M = 0`, whose
length is `0`. So the length of `M` over `R` is its dimension over `k`.

**Checks.**
- `p = [1 : 2 : 3]` has chart index `0` and chart point `(2, 3)`.
- In characteristic other than `2`, `p = [0 : 2 : 4]` has chart index `1` and chart point
  `(0, 2)`.
- `p = [0 : 0 : 1]` has chart index `2` and chart point `(0, 0)`.
- Negative control: in characteristic other than `3`, the last nonzero coordinate would give
  `[1 : 2 : 3]` the chart index `2` and the chart point `(1/3, 2/3)`.
- For the cubics `f`, `g` of the first Check of 6.5, over `ℚ`, the point `[1 : 1 : 1]` has
  multiplicity `3` in the chart `z = 1`, in the chart `x = 1`, and as a zero of `(f, g, ℓ − 1)` for
  `ℓ = x + y + z` at `(1/3, 1/3, 1/3)`.
- Negative control: `(x, y)` and `p = [1 : 0 : 0]`: `p` is not a zero, and the multiplicity is
  `0`.
- `n = 0`, `I = ⊥`: the one point of `ℙ⁰` has multiplicity `1`, and `(c x₀ − 1)` has the zero
  `1/c` with multiplicity `1`, for every `c ≠ 0`.
- Comparison, a conic and a tangent line: `f = x₁x₂ − x₀²`, `g = x₁` at `[0 : 0 : 1]`, in the
  chart of index `2`, give `y − x²` and `y` at `(0, 0)`. The quotient of the local ring is
  `k[x]/(x²)`, with basis `1, x` and composition series `0 ⊂ (x) ⊂ k[x]/(x²)`: the dimension
  is `2` and the length is `2`.
- Comparison, two lines: `f = x₀`, `g = x₁` at `[0 : 0 : 1]` give `x` and `y`; the quotient is
  `k`, of dimension `1` and length `1`.
- Comparison, a cusp: `f = x₁²x₂ − x₀³` at `[0 : 0 : 1]` gives `y² − x³`. With `g = x₁` the
  quotient is `k[x]/(x³)`, of dimension `3` and length `3`; with `g = x₀` it is `k[y]/(y²)`,
  of dimension `2` and length `2`.
- Comparison, a point off one curve: `f = x₀`, `g = x₁ − x₂` at `[0 : 0 : 1]` give `x` and
  `y − 1`; `y − 1` is a unit of the local ring at `(0, 0)`, the quotient is `0`, and the
  multiplicity and the length are `0`.
- Comparison, the cubics of the first Check of 6.5, over `ℚ`, at `[0 : 0 : 1]`: the quotients
  of the local quotient by the powers `𝔪, 𝔪², 𝔪³, 𝔪⁴, 𝔪⁵` of the maximal ideal have dimensions
  `1, 3, 4, 5, 5`, so the factors of the chain of the `𝔪ʲM` have dimensions `1, 2, 1, 1` over
  the residue field `ℚ`: the dimension is `5` and the length is `5`.
- Comparison, two charts, in characteristic other than `2`: the conic `x₁x₂ − x₀²` and the
  line `x₁ − x₂` at `[1 : 1 : 1]` give dimension `1` and length `1` in the chart of index `0`
  and in the chart of index `2`. In characteristic `2` the line is tangent to the conic at this
  point, and the dimension and the length are `2` in both charts.
- Negative control (a common component): `f = x₀x₂`, `g = x₀x₁` are not relatively prime. At
  `[0 : 0 : 1]` they give `x` and `x y`, the quotient is the local ring of `k[y]` at `0`, which
  is infinite-dimensional and of infinite length: `Module.finrank` gives the multiplicity `0`
  and `Module.length` gives `⊤`.
- Negative control (forms): `f = x₂ − 1`, `g = x₀` are relatively prime and `f` is not a form.
  The point `[0 : 0 : 1]` has chart index `2`, the substitution `x₂ = 1` gives `0` and `x`, and
  again the multiplicity is `0` and the length is `⊤`.
- Negative control (the residue field): in the localization of `ℝ[x, y]` at the maximal ideal
  `(x² + 1, y)`, the quotient by `x² + 1` and `y` is `ℂ`, of length `1` and of dimension `2`
  over `ℝ`. This maximal ideal is not that of a point of `ℙ²(ℝ)`, and the comparison is stated
  for points with coordinates in `k`.

### 6.5 Bézout's theorem for plane curves

*Needs:* 4.4, 6.1, 6.4; [GroebnerGeometry] 1.10; [ZeroDimensionalIdeals] 1.2; Tau Ceti
`MonomialOrder.finrank_map_weightedHomogeneousSubmodule`,
`MvPolynomial.finsum_mem_pointMultiplicity_eq_finrank`, `MvPolynomial.pointMultiplicity_pos_of_mem`;
Mathlib `IsRelPrime`.

- **The bound** (`ncard_projectiveZeroLocus_le_mul`): over any field, two relatively prime forms
  `f, g ∈ k[x, y, z]` of degrees `m, n` have finitely many projective common zeros, at most
  `m n` (Cox–Little–O'Shea IVA, §8.7, Theorem 7, p. 456, over `ℂ`; Fulton, §5.3, Corollary 3,
  p. 58, over an algebraically closed field).
- **Bézout's theorem** (`bezout_plane`): over an algebraically closed field, they have finitely
  many projective common zeros, each of multiplicity at least `1`, and the multiplicities sum to
  `m n` (Fulton, §5.3, Bézout's theorem, p. 57; Cox–Little–O'Shea IVA, §8.7, Theorem 10, p. 459,
  for reduced equations with the resultant multiplicity of Definition 8, p. 458).

Corollaries in prose. For relatively prime forms `f, g` of degrees `m, n` in three variables,
the Hilbert function of `(f, g)` is `m n` in the degrees `d ≥ m + n` (Fulton, §5.3, proof of
Bézout's theorem, Step 1, pp. 57–58). Over any field, two relatively prime polynomials in
`k[x, y]` of degrees `m, n` have at most `m n` common zeros in `K²` for every field `K ⊇ k`.

*Proof route.* The route is Fulton's (§5.3, proof of Bézout's theorem, Steps 1–3, pp. 57–58),
with a linear form `ℓ` in the place of the coordinate `Z`, so that no change of coordinates is
made, and with Fulton's Step 2 replaced by an argument through 4.4; it differs from the
resultant argument of Cox–Little–O'Shea for the bound. Write `Γ = k[x, y, z] ⧸ (f, g)` and
`Γ_d` for the image of the forms of degree `d`.

Step 1, `dim Γ_d = m n` for `d ≥ m + n`. Order the pair so that the first form is not `0` (if
`f = 0`, relative primality makes `g` a nonzero constant). It is regular on the domain
`k[x, y, z]`, and the second is regular modulo it, since in a unique factorization domain a
factor relatively prime to `f` of a multiple of `f` can be cancelled. So the pair is a weakly
regular sequence, and 6.1 gives the series `(1 − X^m)(1 − X^n)/(1 − X)³`, whose coefficients
are `m n` from degree `m + n` on. This dimension does not change under an extension `K ⊇ k` of
the field: it is a number of standard monomials
(`MonomialOrder.finrank_map_weightedHomogeneousSubmodule`), and the standard monomials of an
ideal and of its extension agree ([GroebnerGeometry] 1.10).

Step 2, charts. Let `K ⊇ k` and let `ℓ ≠ 0` be a linear form over `K`. In
`K[x, y, z] ⧸ (f, g, ℓ − 1)` the images of the forms of degree `d` increase with `d`, since
`ℓ h ≡ h`, and exhaust the quotient; each is a quotient of the degree-`d` part of
`K[x, y, z] ⧸ (f, g)`. So the quotient is finite-dimensional, of dimension at most `m n`.

Finiteness and the bound. A common zero in `ℙ²(k)` whose `i`-th coordinate is not `0` gives,
after scaling that coordinate to `1`, a `k`-point of `k[x, y, z] ⧸ (f, g, x_i − 1)`, and by
[ZeroDimensionalIdeals] 1.2 there are at most `m n` of these for each `i`: the common zeros are
finite in number. Let `K` be an algebraic closure of `k`. Since `K` is infinite, some linear
form `ℓ` over `K` vanishes at none of these finitely many points (a product of nonzero linear
forms in the coefficients of `ℓ` is not identically zero). They give distinct `K`-points
`ℓ(v)⁻¹ v` of `K[x, y, z] ⧸ (f, g, ℓ − 1)`, so there are at most `m n` of them.

Bézout. Let `k` be algebraically closed and let `ℓ` be a linear form over `k` vanishing at no
common zero. Then `(f, g, ℓ)` has no projective zero, so by 4.4 it contains a power
`idealOfVars ^ r`: every form of degree `d ≥ r` is `a f + b g + c ℓ` with `c` a form of degree
`d − 1`, that is, multiplication by `ℓ` maps `Γ_(d−1)` onto `Γ_d`. For `d − 1 ≥ m + n` both
have dimension `m n`, so multiplication by `ℓ` is injective on `Γ_e` for all large `e`. If a
form `h` of large degree `d` lies in `(f, g, ℓ − 1)`, say `h = a f + b g + c (ℓ − 1)`, then
comparing homogeneous components gives `c_j ≡ ℓ c_(j−1)` modulo `(f, g)` for `j ≠ d` and
`c_d ≡ ℓ c_(d−1) − h`, so `c_j ≡ 0` for `j < d` and `c_(d+i) ≡ −ℓⁱ h`; since `c` has finitely
many components, `ℓˢ h ∈ (f, g)` for some `s`, and `h ∈ (f, g)` by injectivity. So for large
`d` the map from `Γ_d` to `k[x, y, z] ⧸ (f, g, ℓ − 1)` is injective, its images have dimension
`m n`, increase and exhaust the quotient, and the quotient has dimension exactly `m n`. By Tau
Ceti's `MvPolynomial.finsum_mem_pointMultiplicity_eq_finrank` the multiplicities of its points
sum to `m n`. Its points are the vectors `ℓ(v)⁻¹ v` for the common zeros `[v]`, one for each
(4.4, *Representatives*), and by 6.4 (*Any linear chart*) their multiplicities are the
projective ones. Positivity: at a common zero of a finite-dimensional quotient the multiplicity
is positive (`MvPolynomial.pointMultiplicity_pos_of_mem`).

The affine corollary: the same count with the polynomials of degree at most `d` in the place
of the forms of degree `d`. For relatively prime `f, g ∈ k[x, y]` the relations
`a f + b g = 0` are `a = c g`, `b = −c f`, so the image in `k[x, y] ⧸ (f, g)` of the
polynomials of degree at most `d ≥ m + n` has dimension at most
`C(d + 2, 2) − C(d − m + 2, 2) − C(d − n + 2, 2) + C(d − m − n + 2, 2) = m n`, the quotient has
dimension at most `m n`, and [ZeroDimensionalIdeals] 1.2 bounds the points over `K`.

**Checks.**
- Over `ℚ`, `f = x³ + y³ − 2xyz`, `g = 2x³ − 4x²y + 3xy² + y³ − 2y²z`: no common zero on
  `z = 0`, `dim ℚ[x, y]/(f*, g*) = 9`, and the zeros `[0 : 0 : 1]`, `[1 : 1 : 1]`,
  `[4/7 : −8/7 : 1]` have multiplicities `5, 3, 1` (Cox–Little–O'Shea IVA, §8.7, Example 9,
  pp. 458–459, where the field is `ℂ`). In characteristic `2`, `3` or `7` the zeros or the
  multiplicities are other ones; in characteristic `2` both cubics are multiples of `x + y`.
- For the same cubics over `ℚ` and `ℓ = x + y + z`, which vanishes at none of the three zeros,
  `dim ℚ[x, y, z]/(f, g, ℓ − 1) = 9`, with multiplicities `5, 3, 1`.
- Negative control: for the same cubics over `ℚ`, `ℓ = x − y` vanishes at `[0 : 0 : 1]` and
  `[1 : 1 : 1]`, and `dim ℚ[x, y, z]/(f, g, ℓ − 1) = 1`, not `9`.
- `C(d + 2, 2) − C(d − m + 2, 2) − C(d − n + 2, 2) + C(d − m − n + 2, 2) = m n` for
  `0 ≤ m, n ≤ 6` and `m + n ≤ d < m + n + 6`, with `C(t, 2) = 0` for `t < 2`.
- `f = 0`, `g = 1`: relatively prime, no common zero, and `m · 0 = 0`.
- Negative control: `f = g = x` are not relatively prime, and their common zeros form the line
  `x = 0`.

### Dependencies

Layer 4 (4.1, 4.4), and through 4.4 Tau Ceti's projective zero locus; [GroebnerGeometry] 1.10;
[ZeroDimensionalIdeals] 1.2; [ReflectionInvariantTheory] 1.2; Tau Ceti's multiplicities of
points with their sum, standard affine charts, dehomogenization, graded standard-monomial bases,
Hilbert series of quotients by regular sequences, lengths of quotients by two equations and the
comparison of length and dimension over a local algebra; Mathlib's `Module.length`.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved.

Owned here: `HasTRepresentation`, `HasRepresentationBelowLcm` and Buchberger's criterion with
`t`-representations, the first and the second criterion (Layer 1); the extension theorem for
an ideal given by any generating set (Layer 2); radical membership (Layer 3); the Hilbert
polynomial of the polynomial ring, the degree of the Hilbert polynomial and its vanishing,
`projectiveZeroLocus` with the projective weak Nullstellensatz, and the dimension theorem
(Layer 4); Hermann's bounds and the bounds for reduced Gröbner bases (Layer 5); Bézout's
theorem for `n` equations, `chartIndex` and `projectivePointMultiplicity` with the
multiplicity in any linear chart and its comparison with lengths for two plane curves, and
Bézout's theorem for plane curves (Layer 6). Krull dimension by independent variables (4.2) is
a step of a route, stated in prose with its route; it carries no Lean name. The Hilbert
function modulo one regular form (6.1) is proved API from Tau Ceti's lemmas, and the Hilbert
series of a quotient by a regular sequence of forms (6.1) and the existence of the Hilbert
polynomial with its degree bound (4.1) are Tau Ceti's and are not restated.

**Not owned here.**
- Gröbner bases, remainders, Buchberger's criterion, completion, reduced bases, elimination,
  intersection and saturation are [GroebnerGeometry] 1.1–1.7; the extension theorem of Layer 2 is
  the step after its elimination theorem. Tau Ceti's proof of Buchberger's criterion
  (`TauCeti/RingTheory/MvPolynomial/Groebner/Buchberger.lean`) works with spans of multiples of
  bounded leading exponent that are private to that file; `HasTRepresentation` is a public predicate
  for the same bound, and 1.1 relates it to Tau Ceti's remainders. [GroebnerGeometry] 1.4 states
  Buchberger's criterion in the form with remainder `0` of every S-polynomial, the existence of
  finite Gröbner bases and the termination of S-polynomial completion over a field (Tau Ceti's
  `MonomialOrder.exists_sPolynomialStep_completion`,
  `TauCeti/RingTheory/MvPolynomial/Groebner/SPolynomialCompletion.lean`); it states neither the
  criterion with representations below the lcm (1.2) nor the first and the second criterion (1.3,
  1.4), which Layer 1 adds: they allow pairs to be skipped in the test of 1.4 of that roadmap.
- The specialization of a resultant at formal degrees into an algebraically closed field, with
  the elimination and extension statements for two polynomials as its corollaries, is
  [PolynomialRemainderSequencesAndResultants] 7.1; 2.1 consumes it and has no target. The case of
  two binary forms of the same degree over a field, the vanishing of the resultant exactly at a
  common zero in the projective line over an algebraic closure, is [ArithmeticDynamics] 0.12,
  for the resultant of its 0.4. Layer 2 owns the extension theorem for an ideal with an
  arbitrary generating set (2.2), which neither states.
- The Hilbert function of a graded module, its Hilbert series, and its eventual Hilbert
  polynomial with its existence are [GroebnerGeometry] 4.9 and the Hilbert–Serre theorem of
  [AlgebraicModuliForArithmeticGeometry] 1.5; Tau Ceti proves the existence over a field
  (`TauCeti.GradedModule.hilbertSerre_field`). Layer 4 has no notion of Hilbert polynomial of
  its own: its theorems are about the polynomial of 4.9 for the module `k[x] ⧸ I`, stated
  for every polynomial with its defining property and without a definition; it reads the
  existence from Tau Ceti (4.1) and relates the degree to dimension. 4.9 also asks for the
  comparison of the eventual polynomial with Mathlib's `Polynomial.hilbertPoly`;
  `hilbertPolynomial_bot` (4.1) is that comparison for the module `k[x]`, and no second notion.
  Macaulay's and Gotzmann's theorems on Hilbert functions are [MacaulayHilbertFunctions],
  Layer 3; its definition of the Hilbert function (its Conventions, item 3) is copied here.
  Its 3.5, Gotzmann's representation, states that for every homogeneous ideal `I` there is
  exactly one weakly decreasing list `a₀ ≥ a₁ ≥ ⋯` of natural numbers such that
  `hilbertFunction I d` is the sum of the binomial coefficients `C(d + aᵢ − i, aᵢ)` for all
  large `d`. Each term is a polynomial in `d`, so this is another source for the existence
  statement of 4.1, for quotients of a polynomial ring over a field; the route of 4.1 reads the
  existence from Tau Ceti and does not use it. That roadmap does not relate the degree of the
  polynomial to dimension.
- The rank `C(n + d, n)` of the degree-`d` part of a polynomial ring in `n + 1` variables over a
  Noetherian ring is part of [AlgebraicModuliForArithmeticGeometry] 1.5, and Tau Ceti's
  `TauCeti.finrank_homogeneousSubmodule_eq_multichoose` gives it over a field; the Hilbert
  function of the polynomial ring is a corollary in 4.1, not a target.
- The projective Nullstellensatz for a homogeneous ideal in three variables over an algebraic
  closure is [CanonicalModelsAndGonality] 4.3. It is the case of three variables of 4.4, which
  is stated for any finite set of variables over any algebraically closed field and is kept
  here in that generality. The homogeneous ideal and the Hilbert function of a coordinate model
  of a curve are [CanonicalModelsAndGonality] 2.2, and its Hilbert polynomial and arithmetic
  genus are its 2.3, which reads the eventual polynomial from [GroebnerGeometry], Layer 4.
- The finiteness theorem for zero-dimensional ideals is [ZeroDimensionalIdeals] 1.1; the
  affine-cone form of 4.4 is its reading for a homogeneous ideal and is a corollary in prose.
- The regularity of a homogeneous system of parameters of a polynomial ring over a field is
  [ReflectionInvariantTheory] 1.2 (the case of the trivial group); 6.2 consumes it and only
  restates it for `k[x₁, …, xₙ]`.
- The standard affine opens and charts of projective space, and the projective zero locus of a
  family of complex polynomials with its chart equations, are Tau Ceti's
  (`TauCeti/LinearAlgebra/Projectivization/AffineChart.lean`, `ZeroLocus.lean`). Layer 4 owns
  `projectiveZeroLocus`, the same definition for an ideal over any field, with the comparison
  over `ℂ`; Layer 6 uses the charts and owns only the choice `chartIndex` of a chart. Tau
  Ceti's charted-space structure on a projectivization
  (`TauCeti/Geometry/Manifold/Instances/Projectivization.lean`) takes at each point a chart
  given by choice, and so does `TauCeti.ComplexProjectiveSpace.chartIndex`
  (`TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Basic.lean`) over `ℂ`; `chartIndex`
  here is over any field and is the first chart that contains the point, and by 6.4 the
  multiplicity does not depend on the chart.
- The projective zero locus of a finite family of complex forms as a topological space, with
  its coefficient parameters and incidence varieties, is [AffineMorseLefschetz] 0.1–0.3; its
  carrier is the set that `projectiveZeroLocus` gives over `ℂ` for the ideal of the family.
- The realization of finitely many comparisons of a monomial order by a positive integral
  weight is [GroebnerGeometry] 1.8, proved in Tau Ceti; 5.4 adds the bound on the entries of
  the weight. The invariance of standard monomials under a field extension is
  [GroebnerGeometry] 1.10. The homogenization of [GroebnerGeometry] 4.3 is that of an ideal for
  a weight, in `k[t][x]` with its `t`-saturation; 5.4 homogenizes generators in one more
  variable through Tau Ceti's `TauCeti.dehomogenize` and does not use it, nor Tau Ceti's
  homogenization of an ideal at a coordinate, `Ideal.homogenization`
  (`TauCeti/RingTheory/MvPolynomial/Homogenization.lean`).
- The dimension of the support of a coherent sheaf as the degree of its Hilbert polynomial, for a
  very ample line bundle, is part of [AlgebraicModuliForArithmeticGeometry] 1.5. Layer 4 proves
  the algebraic statement for homogeneous ideals of a polynomial ring over a field, by Krull
  dimension, without schemes.
- Finite-dimensional quotients, the number of points, the multiplicity of a point and
  Stickelberger's theorem are [ZeroDimensionalIdeals] 1.1–2.3. Its multiplicity (2.1) and the sum
  of the multiplicities (the degree comparison of 2.3) are Tau Ceti's
  `MvPolynomial.pointMultiplicity` and `MvPolynomial.finsum_mem_pointMultiplicity_eq_finrank`,
  which Layer 6 consumes; Stickelberger's formula itself is Tau Ceti's
  `MvPolynomial.charpoly_lmul_eq_finprod` and is not used.
- Bézout's inequality for equidimensional closed subschemes of `ℙⁿ_k`, with equality and
  intersection multiplicities for proper intersections, is [SchemeAndStackFoundations] 5.12.
  Layer 6 proves the polynomial forms: `n` affine equations with a finite-codimension hypothesis
  on the leading forms, and two plane curves with multiplicities from affine charts.
- A bound for generic fibres is the finite-fibre target of [ArithmeticStatisticsPartV] 3.28: in
  characteristic zero, for `F = (f₁, …, f_N)` with nonzero Jacobian determinant, the geometric
  fibres of `F` outside a hypersurface are finite, with at most `∏ deg fᵢ` points. The affine
  corollary of 6.3 bounds the common zeros of every system whose leading forms generate an
  ideal of finite codimension, over any field; neither statement gives the other.
- Smooth plane curves and their function fields are [AlgebraicCurves] 10.5, which leaves
  intersection multiplicities and Bézout's theorem outside its scope; 6.5 is stated for forms
  and makes no use of function fields.
- The lengths of quotients of a commutative ring by two equations, with their symmetry, their
  finiteness and positivity in a local ring and their additivity over a product of equations,
  are Tau Ceti's (`TauCeti/RingTheory/Intersection/Basic.lean`), which reads them as local
  intersection numbers of two curves. They are not restated here. 6.4 owns only the comparison:
  for two relatively prime forms in three variables over any field, the multiplicity of a
  projective point is that length in the local ring of a chart.

## Exact supplier contracts

### From Mathlib

- `MonomialOrder.sPolynomial`, `MonomialOrder.sPolynomial_def`,
  `MonomialOrder.degree_sPolynomial_lt_sup_degree`, `MonomialOrder.degree_mul`,
  `MonomialOrder.degree_mul_le`, `MonomialOrder.degree_monomial_le`: S-polynomials and leading
  exponents of products (Layer 1).
- `Polynomial.resultant`, `Polynomial.exists_mul_add_mul_eq_C_resultant`,
  `MvPolynomial.finSuccEquiv`: the resultant, as a combination of the two polynomials, and the
  eliminated variable (Layer 2).
- `IsLocalization.subsingleton_iff`: the zero localization (3.1).
- `MvPolynomial.zeroLocus`, `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`,
  `MvPolynomial.idealOfVars`, `Projectivization.submodule`, `Projectivization.submodule_mk`:
  zero sets, the Nullstellensatz and the line of a projective point (Layers 4, 6).
- `Polynomial.hilbertPoly`, `Polynomial.coeff_mul_invOneSubPow_eq_hilbertPoly_eval`: Hilbert
  polynomials of `p/(1 − X)^d` (4.1).
- `Matrix.mulVec`, `AlgebraicClosure`: linear systems and the reduction to an infinite field
  (5.1); `Matrix.det_le`: the size of a determinant (5.4).
- `RingTheory.Sequence.IsWeaklyRegular` (6.1, 6.2), `SymmetricAlgebra.equivMvPolynomial` (6.2),
  `card_algHom_le_finrank` (6.3), `Fin.find` (6.4), `IsRelPrime` (6.4, 6.5): regular sequences,
  the symmetric algebra of a free module as a polynomial ring, the count of points, the chart
  index, relative primality.
- `Module.length`, `Module.length_eq_finrank`, `IsLocalRing.length_restrictScalars`,
  `IsLocalization.AtPrime`: the length of a module, with values in `ℕ∞`, which over a field is
  the dimension; the length over a local subring as the length times the degree of the residue
  fields; the localizations at a prime ideal (6.4).

### From Tau Ceti

- `MonomialOrder.IsRemainder`, `MonomialOrder.IsGroebnerBasis`,
  `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`,
  `MonomialOrder.IsGroebnerBasis.isRemainder_sPolynomial_zero`
  (`TauCeti/RingTheory/MvPolynomial/Groebner/Basic.lean`, `Buchberger.lean`): remainders and
  Buchberger's criterion over a commutative ring, for unit leading coefficients (Layer 1).
- `MonomialOrder.IsReducedGroebnerBasis`, `MonomialOrder.existsUnique_isReducedGroebnerBasis`,
  `MonomialOrder.exists_isReducedGroebnerBasis`,
  `MonomialOrder.IsReducedGroebnerBasis.eq_of_degree_le`
  (`TauCeti/RingTheory/MvPolynomial/Groebner/Reduced.lean`): reduced monic bases, which exist
  and are unique over a field and have pairwise incomparable leading exponents (3.2, 5.3, 5.4).
- `MonomialOrder.IsReducedGroebnerBasis.isWeightedHomogeneous`,
  `MonomialOrder.finrank_map_weightedHomogeneousSubmodule`
  (`TauCeti/RingTheory/MvPolynomial/Groebner/Homogeneous.lean`): the reduced basis of a
  homogeneous ideal is homogeneous, and the graded pieces of the quotient by a homogeneous
  ideal are counted by the standard monomials (4.3, 5.3, 5.4, 6.5).
- `MonomialOrder.exists_pos_weight_lt` (`TauCeti/Data/Finsupp/MonomialOrder/Weight.lean`):
  finitely many comparisons of a monomial order are realized by a positive integral weight
  (5.4).
- `Ideal.mem_comap_rename_some_map_rename_some_sup_span_iff`
  (`TauCeti/RingTheory/MvPolynomial/Ideal.lean`): saturation by one more variable (3.1).
- `TauCeti.GradedAlgebra.quotientPiece`, `TauCeti.GradedAlgebra.map_quotientPiece_quotientPiece`
  (`TauCeti/RingTheory/GradedAlgebra/Quotient.lean`),
  `TauCeti.GradedAlgebra.isInternal_quotientPiece`,
  `TauCeti.GradedAlgebra.gradedAlgebraQuotientPiece`
  (`TauCeti/RingTheory/GradedAlgebra/Homogeneous/Quotient.lean`),
  `TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_add`,
  `TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_of_lt`
  (`TauCeti/RingTheory/GradedAlgebra/HilbertSeries/RegularElement.lean`) and
  `TauCeti.GradedAlgebra.mk_finrank_quotientPiece_of_isWeaklyRegular`
  (`TauCeti/RingTheory/GradedAlgebra/HilbertSeries/RegularSequence.lean`): the grading of a
  quotient by a homogeneous ideal, the quotient pieces of successive quotients, the dimension
  counts for one homogeneous regular element, and the Hilbert series of a quotient by a
  homogeneous weakly regular sequence (4.1, 6.1, 6.3, 6.5).
- `TauCeti.GradedModule.hilbertSerre_field`
  (`TauCeti/Algebra/Module/GradedModule/HilbertSerre.lean`): over a field, a finitely generated
  `ℤ`-graded module over `k[x₁, …, xₙ]` has graded pieces whose dimensions agree in all large
  degrees with a polynomial in `ℚ[X]` of degree less than `n` with integer values (4.1).
- `TauCeti.exists_homogeneous_coordinate_certificate`
  (`TauCeti/RingTheory/MvPolynomial/Homogeneous/ProjectiveNullstellensatz.lean`): forms without
  a common zero other than `0` over an algebraically closed extension give a common power of each
  variable modulo homogeneous equations (4.4).
- `TauCeti.finrank_homogeneousSubmodule_eq_multichoose`
  (`TauCeti/RingTheory/MvPolynomial/Finrank.lean`): the dimension of the forms of degree `d`
  (4.1).
- `AlgebraicIndependent.natCard_le_ringKrullDim`,
  `TauCeti.exists_algebraicIndependent_of_le_ringKrullDim`
  (`TauCeti/RingTheory/KrullDimension/FiniteType.lean`): a finitely generated algebra over a field
  has Krull dimension at least `d` exactly when it has `d` algebraically independent elements,
  which can be chosen among any generating set (4.2).
- `MvPolynomial.pointMultiplicity`, `MvPolynomial.pointMultiplicity_def`,
  `MvPolynomial.pointMultiplicity_pos_of_mem`,
  `MvPolynomial.finsum_mem_pointMultiplicity_eq_finrank`
  (`TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.lean`): the multiplicity of a point
  of a polynomial ideal, the definition of [ZeroDimensionalIdeals] 2.1, positive at the points of a
  finite-dimensional quotient, with multiplicities summing to the dimension over an algebraically
  closed field (6.3–6.5).
- `TauCeti.finrank_eq_length_mul_finrank_residueField` (`TauCeti/RingTheory/Length.lean`): over a
  local algebra over a field, dimension is length times the degree of the residue field (6.4).
- `TauCeti.dehomogenize`, `TauCeti.aeval_dehomogenize`, `TauCeti.eval_dehomogenize_div`,
  `TauCeti.coeff_dehomogenize_of_isHomogeneous`, `TauCeti.exists_isHomogeneous_dehomogenize_eq`
  (`TauCeti/RingTheory/MvPolynomial/Dehomogenization.lean`): dehomogenization at a coordinate,
  its evaluation, its coefficients on a form, and homogenization to a given degree (5.4, 6.4).
- `Projectivization.affineOpen`, `Projectivization.exists_mem_affineOpen`,
  `Projectivization.mk_mem_affineOpen_iff`, `Projectivization.affineChart`,
  `Projectivization.affineChart_mk`
  (`TauCeti/LinearAlgebra/Projectivization/AffineChart.lean`): the standard affine opens, which
  cover projective space, and the standard charts in homogeneous coordinates (6.4).
- `TauCeti.complexProjectiveZeroLocus`, `TauCeti.mem_complexProjectiveZeroLocus`
  (`TauCeti/LinearAlgebra/Projectivization/ZeroLocus.lean`): the projective zero locus of a
  family of complex polynomials, the convention that `projectiveZeroLocus` follows (4.4).
- `TauCeti.exists_nat_length_quotient_span_pair`, `TauCeti.length_quotient_span_pair_comm`,
  `TauCeti.ord_eq_length_quotient_span_pair` (`TauCeti/RingTheory/Intersection/Basic.lean`):
  theorems on the length of the quotient of a commutative ring by two equations, the length with
  which 6.4 compares the multiplicity (6.4).

### From [GroebnerGeometry]

- 1.1–1.7: the Gröbner-basis theory listed under Tau Ceti above; 1.7, the elimination theorem,
  for the geometric corollary of 2.2.
- 1.8: finite weight realization, through the Tau Ceti lemma above (5.4).
- 1.10: the standard monomials of an ideal and of its extension to a larger field agree (6.5).

### From [ZeroDimensionalIdeals]

- 1.1: a quotient of a polynomial ring is finite-dimensional exactly when its zero set over an
  algebraically closed field is finite (the affine-cone corollary of 4.4).
- 1.2: the bound of the number of points by the dimension, over every extension field (6.3,
  6.5).

### From [AlgebraicModuliForArithmeticGeometry]

- 1.5: the rank of the graded pieces of a polynomial ring and the Hilbert–Serre theorem, which
  state over a Noetherian or Artinian base the two corollaries of 4.1.

### From [ReflectionInvariantTheory]

- 1.2: a homogeneous system of parameters of the polynomial functions on a finite-dimensional
  vector space over a field is a regular sequence, and the polynomial ring is free over the
  subalgebra it generates; the case of the trivial group (6.2).

### From [MacaulayHilbertFunctions]

- Conventions, item 3: `hilbertFunction` (verbatim copy), used in Layers 4 and 6.

### From [PolynomialRemainderSequencesAndResultants]

- 7.1: for polynomials `f, g` over a commutative ring, formal degrees that bound their degrees
  and are not both `0`, and a homomorphism `φ` into an algebraically closed field, the image
  under `φ` of the resultant at the formal degrees vanishes exactly when `φ` kills the two
  coefficients at the formal degrees or the specialized polynomials have a common root (2.1,
  2.2).

## Beyond this roadmap

- **Complexity lower bounds.** The Mayr–Meyer ideals, whose membership certificates and Gröbner
  bases have doubly exponential degree, and the EXPSPACE-completeness of computing reduced
  Gröbner bases (von zur Gathen–Gerhard, §21.7, Theorem 21.40, p. 616).
- **Algorithms.** Buchberger's algorithm with the pair selection of Becker–Weispfenning,
  Theorem 5.71, p. 225, and signature-based algorithms such as F5.
- **Bézout in `ℙⁿ`.** Bézout's theorem for `n` forms in `n + 1` variables with finitely many
  projective common zeros (Cox–Little–O'Shea UAG, Chapter 3, §5, p. 114), and the
  multihomogeneous bounds. The Bernstein–Kushnirenko (BKK) root counts on the torus are
  [BernsteinKushnirenkoRootCounts]; neither roadmap uses the other.
- **Degree of a projective variety.** The leading coefficient of the Hilbert polynomial and its
  geometric meaning.
- **Sharper degree bounds.** The constants of Dubé's paper and of Liang, Corollaries 38 and
  42, pp. 17 and 19 (`2 D^(2^(n−1))` for forms and `2 D^(2^n)` in general), and the
  dimension-dependent bound of Mayr and Ritscher for reduced Gröbner bases (von zur
  Gathen–Gerhard, §21.7, p. 617, formula (13)).

## Prior formalization

- [lean-POLY] (Apache-2.0), by the author of this roadmap, at commit `ee86ee8`, proves without
  `sorry` most of this roadmap in other forms, written to its own statements and cited here as a
  source, not as the specification:
  - POLY/Groebner/FirstCriterion.lean: the first criterion over a field and the pair lemma over
    a ring without zero divisors; the `t`-representations and the second criterion of 1.1–1.4
    are not there.
  - POLY/Groebner/Extension.lean: the extension theorem for an arbitrary generating set and its
    corollary for a constant leading coefficient, through a principal ideal of `K[x₀]`.
  - POLY/Nullstellensatz/RadicalMembership.lean: radical membership over a commutative ring, in
    the form `1 − y f`, and for a generating set.
  - POLY/Groebner/HilbertPolynomial.lean, KrullDimension.lean, MonomialCount.lean and
    MonomialGrowth.lean: its own Hilbert function (the image of the forms of degree `s`), the
    existence and uniqueness of the Hilbert polynomial, the projective weak Nullstellensatz in the
    form `X i ∈ √I`, the vanishing criterion and the dimension theorem over an algebraically
    closed field, and Krull dimension by independent variables. The degree statement over every
    field (4.3) is not there.
  - POLY/Groebner/DegreeBounds.lean, LinearSystem.lean, ConeDecomposition.lean, ConeSplit.lean,
    ExactCone.lean, HilbertFiltration.lean, HomogeneousDegree.lean, ReducedDegree.lean,
    SmallWeight.lean and Homogenize.lean: Hermann's bound for linear systems with the explicit
    bound `D + hermannBound N m d`, where `hermannBound N m d ≤ (m + d + 2) ^ (4 ^ N)`; the
    bounds for ideal membership, for reduced bases of homogeneous ideals and for reduced bases
    of all ideals with an existential constant, witnessed by `8`, `3` and `108`; the cone
    families, the splitting, the exact family of the polynomial ring and the comparison of
    5.3, with the intermediate bound `(D + 1) ^ 2 ^ N + 1` for minimal leading exponents; the
    extended order, the small weights and the passage to the reduced basis of 5.4.
  - POLY/Nullstellensatz/Bezout.lean, HomogeneousSystem.lean and LeadingForm.lean: Bézout's
    theorem for `n` equations over an algebraically closed field, with the leading forms having
    only the trivial common zero, and the count with multiplicity; the form over any field with
    a finite-codimension hypothesis (6.3) is not there.
  - POLY/Nullstellensatz/PlaneBezout.lean, Chart.lean, BezoutCount.lean and CoprimeCurves.lean:
    plane Bézout over an algebraically closed field through a linear form that vanishes at no
    common zero, with a chart multiplicity that keeps all variables and whose chart is chosen
    by choice, with the hypothesis that every common divisor has degree `0`, and with the
    affine bound over any field; the projective bound over any field (6.5) is not there.

## References

Open-access accounts are marked *open access*; each entry names the headlines it supports, and the
headlines cite them beside the books.

- M. Aschenbrenner, Ideal membership in polynomial rings over the integers, open access as
  [arXiv:math/0305172v2][Aschenbrenner] (2003), whose numbering is used. Used: the theorem of
  Hermann in the introduction, p. 1 (degree bound for ideal membership over a field, independent of
  the field); §3, Hermann's method, Theorem 3.2, p. 16, and Theorem 3.4, p. 18 (a solvable system
  `A y = b` over `F[X₁, …, X_N]` with entries of degree at most `d` and `m` rows has a solution of
  degree at most `(2 m d)^(2^N)`). Supports 5.1 and 5.2 (a bound of the same shape with other
  constants).
- T. Becker and V. Weispfenning, *Gröbner Bases: A Computational Approach to Commutative Algebra*,
  Springer GTM 141, 1993. Used: the definition of `t`-representations, the remark after it and
  Theorem 5.64, p. 219; the proof of Theorem 5.64, p. 220; Lemma 5.66, p. 222;
  Theorem 5.68 and Exercise 5.69, p. 223; Proposition 5.70, pp. 223–224; Theorem 5.71, p. 225.
- D. Cox, J. Little and D. O'Shea, *Ideals, Varieties, and Algorithms*, 4th ed., Springer, 2015
  (IVA). Used: §2.9, pp. 105–109 (Proposition 4, p. 106; Definition 5, p. 107; Theorem 6,
  p. 108; Exercise 3, p. 109); §3.1, Theorem 3 and the examples, pp. 124–125, Corollary 4,
  p. 126; §3.2, Theorem 2, p. 130; §3.5, Theorem 3, p. 159; §3.6, Proposition 6, p. 167,
  Corollary 7 and its proof, pp. 168–169, Theorem 8 and its proof, pp. 169–170; §4.2,
  Proposition 8, pp. 184–185; §8.3, Theorem 8, p. 410; §8.7, Theorem 7, pp. 456–457,
  Definition 8 and Example 9, pp. 458–459, Theorem 10, p. 459; §9.2, Theorem 3, p. 477,
  Proposition 8, p. 482; §9.3, the Hilbert polynomial and Theorem 11, p. 493, Exercise 15,
  p. 497;
  §9.5, Corollary 4, p. 509.
- D. Cox, J. Little and D. O'Shea, *Using Algebraic Geometry*, 2nd ed., Springer GTM 185, 2005
  (UAG). Used: Chapter 3, §5, p. 114, and Theorem (5.5), p. 115.
- T. W. Dubé, The structure of polynomial ideals and Gröbner bases, *SIAM J. Comput.* 19 (1990),
  750–773 (attribution of the method of 5.3; cited by title, no locator is used).
- C. Eder and J.-C. Faugère, A survey on signature-based Gröbner basis computations, open access
  as [arXiv:1404.1774v1][EderFaugere] (2014). Used: Definition 2.6, the remark after it and
  Theorem 2.8, p. 6 (standard representations and Buchberger's criterion); §12.1, Lemma 12.1
  (product criterion) and Lemma 12.2 (chain criterion), p. 36; all over a field. Supports 1.1–1.4.
- W. Fulton, *Algebraic Curves*, 2008 edition, which the author made available without charge (Third
  Preface); open access as [the author's free 2008 edition (archived copy of his University of
  Michigan page)][Fulton], dated January 28, 2008. Used: §1.7, Hilbert's Nullstellensatz and its
  proof by Rabinowitsch, pp. 10–11; §3.3, Theorem 3, p. 37; §4.2, the projective Nullstellensatz, p.
  46; §5.3, Bézout's theorem and its proof, Steps 1–3, pp. 57–58, Corollary 3, p. 58. The field of
  the book is algebraically closed from Chapter 2 on (p. 17). Supports 3.1, 4.4, 6.4 and 6.5.
- Y. Liang, Degree bounds for Gröbner bases of modules, open access as
  [arXiv:1905.07517v3][Liang] (2020). Used: the introduction, p. 1 (Dubé's bound); Corollary 38,
  p. 17; Corollary 42, p. 19. Supports 5.3 and 5.4.
- The Stacks Project, open access at [stacks.math.columbia.edu][Stacks], cited by tag. Used:
  Algebra, Proposition 10.58.7, Tag 00K1, and Example 10.58.9, Tag 00K2 (the Hilbert polynomial of
  a finitely generated graded module over `k[X₁, …, X_d]`); Lemma 10.117.1, Tag 00P6
  (`dim S = deg P + 1` for a graded algebra over a field generated in degree `1` with `S₀ = k`).
  Supports 4.1 and 4.3.
- J. von zur Gathen and J. Gerhard, *Modern Computer Algebra*, 3rd ed., Cambridge, 2013. Used:
  §21.7, Theorem 21.40 and formula (12), p. 616, formula (13), p. 617; Notes 21.7, p. 618.

[GroebnerGeometry]: ../GroebnerGeometry/README.md
[ZeroDimensionalIdeals]: ../ZeroDimensionalIdeals/README.md
[AlgebraicModuliForArithmeticGeometry]: ../AlgebraicModuliForArithmeticGeometry/README.md
[SchemeAndStackFoundations]: ../SchemeAndStackFoundations/README.md
[CanonicalModelsAndGonality]: ../CanonicalModelsAndGonality/README.md
[ReflectionInvariantTheory]: ../ReflectionInvariantTheory/README.md
[AffineMorseLefschetz]: ../AffineMorseLefschetz/README.md
[AlgebraicCurves]: ../AlgebraicCurves/README.md
[ArithmeticDynamics]: ../ArithmeticDynamics/README.md
[ArithmeticStatisticsPartV]: ../ArithmeticStatisticsPartV/README.md
[PolynomialRemainderSequencesAndResultants]: ../PolynomialRemainderSequencesAndResultants/README.md
[MacaulayHilbertFunctions]: ../MacaulayHilbertFunctions/README.md
[BernsteinKushnirenkoRootCounts]: ../BernsteinKushnirenkoRootCounts/README.md
[lean-POLY]: https://github.com/bjbraams/lean-POLY
[Aschenbrenner]: https://arxiv.org/abs/math/0305172v2
[EderFaugere]: https://arxiv.org/abs/1404.1774v1
[Fulton]: https://web.archive.org/web/20251003210056/https://dept.math.lsa.umich.edu/~wfulton/CurveBook.pdf
[Liang]: https://arxiv.org/abs/1905.07517v3
[Stacks]: https://stacks.math.columbia.edu
