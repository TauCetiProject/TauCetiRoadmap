# Roadmap: uniform quantifier elimination for real closed fields

**Summary.** Tarski's theorem says that the elementary theory of real closed fields eliminates
quantifiers. In its algebraic form, which is the form in which semialgebraic geometry uses it,
the theorem says this. Take a finite family of polynomials in one unknown `t` whose coefficients
are integer polynomials in parameters `x`, and a sign condition on the family. The set of
parameters at which some `t` realizes the sign condition is described by one Boolean combination
of sign conditions on finitely many integer polynomials in `x`, and the same description works in
every ordered real closed field (Bochnak–Coste–Roy, Theorem 1.4.2). Tau Ceti proves the
projection theorem only over `ℝ`, through cylindrical algebraic decomposition, which uses the
completeness of `ℝ`. Its theorems on definable sets and quantifier-free formulas over an arbitrary
ordered field are conditional on the class `TauCeti.HasSemialgebraicProjections`. This roadmap
proves the elimination uniformly over all ordered real closed fields, by an algebraic route
through Tarski queries, and supplies the instance of `TauCeti.HasSemialgebraicProjections` for
every ordered real closed field. This instance discharges the hypothesis of the conditional
theorems.

The route is algebraic. It differs from the proof of Theorem 2.76 in Basu–Pollack–Roy (pp. 68–69),
which uses trees of signed pseudo-remainder sequences: its key step computes the Tarski queries of a
parametric family from signed subresultant coefficients after a reduction to a monic polynomial. A
sign condition on finitely many univariate polynomials is realized on the line if and only if it is
realized at a root of `C C′`, where `C` is the product of the nonzero members, or near `+∞` or `−∞`
(adapted from Basu–Pollack–Roy, Lemma 2.75, which treats strict sign conditions). The count of roots
of `C C′` at which a sign condition holds is a fixed rational combination of Tarski queries. This is
the Ben-Or–Kozen–Reif sign determination, which Tau Ceti has. Each Tarski query is a
count of permanences minus variations of signed subresultant coefficients. These coefficients are
integer polynomials in the coefficients of the family. They are evaluated after a reduction to a
monic polynomial (Cohen–Mahboubi, §5.2) and a case split on the degrees of the specializations.
These pieces give a predicate `IsUniformlySemialgebraic` on properties of points that are given for
every ordered real closed field at once. The predicate is closed under Boolean operations, under
substitution of integer polynomials and under existential quantification. The roadmap proves:

- the Tarski–Seidenberg theorem over every ordered real closed field, with closures for the order
  topology;
- the transfer principle: a finite system of polynomial sign conditions with coefficients in an
  ordered real closed field `R` is solvable in `R` exactly when it is solvable in a real closed
  field `R′` receiving `R` by a ring homomorphism (Bochnak–Coste–Roy, Proposition 4.1.1, the step
  behind the Artin–Lang homomorphism theorem);
- solvability of integer systems: a system of sign conditions on integer polynomials is solvable
  in one ordered real closed field exactly when it is solvable in every other;
- the extension of semialgebraic sets along homomorphisms of real closed fields, which commutes
  with Boolean operations and projections, transfers inclusions and restricts back to the original
  set.

No target with a Lean name is a first-order statement. Quantifier elimination for the first-order
theory of real closed ordered fields, with completeness and model completeness, is
[K3BlochGroups] §5.8, which owns those statements. This roadmap owns their polynomial and
semialgebraic forms: 4.2 is the polynomial form of quantifier elimination, 5.2 is its corollary
for projections of semialgebraic sets, and 6.1 and 6.2 are the cases of model completeness and of
completeness for existential formulas. Each of the four follows from §5.8 by the route given in
*Scope and ownership*; the routes of the sections are algebraic and do not use it. Section 5.4
records in prose the consequences over a fixed field, which follow from the instance and Tau
Ceti's conditional theorems.

The roadmap builds on [Completed/RealAlgebraicGeometry][rag], whose Tau Ceti declarations supply
sign determination, signed subresultants and the fixed-field theorem on Tarski queries of
parametric families. It feeds [MotivesAndAlgebraicCycles] §7.6a and [AlgebraicTopologyPartII],
which work with semialgebraic sets over an arbitrary real closed field and with their extension
along extensions of real closed fields.

The roadmap has six layers. Layer 1 treats sign conditions on the line. Layer 2 defines uniformly
semialgebraic families. Layer 3 computes Tarski queries of parametric families. Layer 4 is uniform
elimination. Layer 5 is semialgebraic geometry over one ordered real closed field. Layer 6 is
transfer, solvability of integer systems and extension.

## Conventions

- An *ordered real closed field* is `R` with
  `[Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]`; Mathlib's `IsRealClosed` is
  the algebraic notion (every odd-degree polynomial has a root, every element or its negative is a
  square, `−1` is not a sum of squares), and the order is then unique.
- Points of `Rⁿ` are functions `σ → R`. Semialgebraic sets are Tau Ceti's
  `TauCeti.IsSemialgebraic`: the Boolean algebra of sets generated by the zero sets and the
  positivity sets of polynomials with coefficients in `R`. Every such set is described by finitely
  many polynomials and one condition on their signs
  (`TauCeti.IsSemialgebraic.exists_eq_setOf_sign_eval`). Projection closure is the class
  `TauCeti.HasSemialgebraicProjections`.
- Integer polynomials in the parameters are `MvPolynomial σ ℤ`, evaluated at `x : σ → R` by
  `MvPolynomial.aeval`. A *parametric family* is an element of `(MvPolynomial σ ℤ)[X]`, a polynomial
  in one unknown with integer-polynomial coefficients; its specialization at `x` is
  `Polynomial.map` along `MvPolynomial.aeval`. The specialization may drop in degree or vanish.
- Signs are `SignType.sign`. A *sign condition* on a family indexed by `J` is a function
  `J → SignType`. For a polynomial `q` the sign at `+∞` is the sign of its leading coefficient,
  and the sign at `−∞` is the sign of the leading coefficient times `(−1)^deg q`. The zero
  polynomial has degree `0` and sign `0` at both ends.
- The Tarski query `Polynomial.tarskiQuery p q` is the sum of the signs of `q` at the distinct
  roots of `p` in `R`; the zero polynomial has no roots, so its Tarski queries are `0`
  (`Polynomial.tarskiQuery_zero_left`).
- The sampling polynomial `TauCeti.SignDetermination.sampleProduct` of a finite family is the
  product of its nonzero members, so that each nonzero member divides it
  (`TauCeti.SignDetermination.dvd_sampleProduct`).
- Properties uniform in the field are `RealClosedPred σ`: a predicate on `σ → R` for every ordered
  real closed field `R` of a fixed universe. A property given in every universe at once is not a
  Lean term. Statements between fields of different universes are made directly, as in 6.1–6.4.

## Layer 1: sign conditions on the line

### 1.1 Signs near infinity

*Needs:* Tau Ceti `TauCeti.SignDetermination.sampleProduct`,
`TauCeti.SignDetermination.dvd_sampleProduct`, `Polynomial.exists_sign_atTop`,
`Polynomial.exists_sign_atBot`, `Polynomial.sign_eval_const`.

The two statements of this section are API lemmas, proved in `Suggested.lean`.

- **Beyond the largest root** (`sign_eval_eq_sign_leadingCoeff_of_forall_lt`): if `b` lies to the
  right of every root of the sampling polynomial `C`, every member `Q j` of the family has at `b`
  the sign of its leading coefficient.
- **Below the smallest root** (`sign_eval_eq_sign_leadingCoeff_mul_of_forall_gt`): if `b` lies to
  the left of every root of `C`, every `Q j` has at `b` the sign of its leading coefficient times
  `(−1)^deg Q j`.

*Proof route.* A nonzero `Q j` divides `C`, so it has no root beyond the largest root of `C`.
By the intermediate value property of a real closed field (`Polynomial.sign_eval_const`, a
polynomial without roots on an interval has constant sign there) its sign beyond that root is its
sign near `+∞`, which `Polynomial.exists_sign_atTop` identifies with the sign of the leading
coefficient. The zero member has sign `0` everywhere. The case near `−∞` uses
`Polynomial.exists_sign_atBot`.

**Checks.**
- `Q = (X, X − 1)`: `C = X(X − 1)` has roots `0, 1`, and at `b = 2` the signs are `(+, +)`, the
  signs of the leading coefficients.
- For the same family at `b = −1` the signs are `(−, −)`, which is `(−1)^1` times the signs of the
  leading coefficients.
- A family consisting of the zero polynomial and the constant `3`: `C = 3` has no roots, both
  hypotheses hold for every `b`, and the signs are `(0, +)` at every point.
- Negative control: for `Q = (X² − 2)` and `b = 0`, which lies between the roots of `C`, the sign is
  `−`, not the sign `+` of the leading coefficient; the hypothesis on `b` cannot be dropped.

### 1.2 Realizability by Tarski queries

*Needs:* 1.1; Tau Ceti `TauCeti.SignDetermination.exists_mem_signSamples_sign_eq`,
`Polynomial.signSamples`, `TauCeti.SignDetermination.fullInverse`,
`Polynomial.fullInverse_mulVec_tarskiQuery`, `Finset.signCount_pos`,
`Polynomial.tarskiQuery_zero_left`.

Tau Ceti's `TauCeti.SignDetermination.fullInverse_mulVec_signSum_pos_iff` characterizes
realizability on the line by the positivity of a count over the sample points of `C`, the two
outer points included. Those counts are sums over a sample set and are not Tarski queries. The
statements here express realizability by Tarski queries of `C C′`, which Layer 3 computes from
the coefficients of a parametric family, and by the signs at `±∞`. The first statement is the
target. The second is derived: `Suggested.lean` proves it from the first, on which it depends.

- **Realizability on the line** (`exists_sign_eval_eq_iff`): a sign condition `τ` on a finite family
  `Q` of polynomials over an ordered real closed field is realized at some point of `R` if and only
  if it is realized at a root of `C C′`, or it is the sign condition of the family at `+∞`, or the
  one at `−∞` (adapted from Basu–Pollack–Roy, Lemma 2.75, p. 67, which treats strict sign conditions
  with `C` the product of all members, and from Cohen–Mahboubi, §6.2.1, formula (6.2), p. 31, a
  conjunction of strict inequalities `Qᵢ > 0`, for which the witness is found at `±∞` or at a root
  of the derivative of the product; neither statement has zero members, equalities or the
  polynomial `C C′`).
- **Tarski-query form** (`exists_sign_eval_eq_iff_tarskiQuery`): in the same statement the root
  clause is the positivity of the `τ`-entry of `TauCeti.SignDetermination.fullInverse` applied
  to the vector of Tarski queries `TaQ(∏ⱼ Qⱼ^{eⱼ}, C C′)`, `e : J → {0, 1, 2}`
  (adapted from Basu–Pollack–Roy, Corollary 2.73, p. 66, and Lemma 2.75, p. 67).

*Proof route.* Tau Ceti's sampling theorem
`TauCeti.SignDetermination.exists_mem_signSamples_sign_eq` says that every sign condition realized
on the line is realized at a sample point of `C`. The sample points `Polynomial.signSamples` of `C`
are the roots of `C`, the roots of `C′` and two outer points, one to the right and one to the left
of every root of `C`. A root of `C` or of `C′` is a root of `C C′`. At the outer points, 1.1 gives
the signs at `±∞`. Conversely a root of `C C′` is a point of `R`, and the outer points realize the
signs at infinity (1.1). For the Tarski-query form, `Polynomial.fullInverse_mulVec_tarskiQuery`
turns the vector of Tarski queries of `C C′` into the vector of counts of its roots by sign
condition, and `Finset.signCount_pos` reads positivity of a count as existence of a root. When
`C C′ = 0`, both the root clause and the Tarski queries are empty or zero
(`Polynomial.tarskiQuery_zero_left`).

**Checks.** Computed by exact real algebraic arithmetic and compared with all realized sign
conditions found by sampling between roots.
- `Q = (X² − 2)`: realized conditions `−, 0, +`; the roots of `C C′ = 2X³ − 4X` give `0` and `−`,
  and `+∞` gives `+`.
- `Q = (X, X − 1)`: five conditions are realized.
- For this family the roots of `C C′` give `(0, −)`, `(+, 0)` and `(+, −)`, the last at the root
  `1/2` of `C′`.
- For this family `(+, +)` comes from `+∞` and `(−, −)` from `−∞`.
- `Q = (0, X)`: `C = X`, `C′ = 1`; the root `0` gives `(0, 0)` and the ends give `(0, ±)`.
- A constant family `Q = (3)`: `C C′ = 0`, the root clause is empty, and `+` comes from `+∞`.
- The Tarski-query counts for `(X² + 1, X³ − X)` are `3, 1, 1` at `(+, 0), (+, +), (+, −)`, and
  zero elsewhere, matching the roots of `C C′`.
- Negative control: without the clauses at infinity, `(+)` for `X² − 2` and `(+, +)`,
  `(−, −)` for `(X, X − 1)` are lost.
- Negative control: with roots of `C` only instead of `C C′`, `(−)` for `X² − 2` and `(+, −)`
  for `(X, X − 1)` are lost.

### Dependencies

1.1 → 1.2.

## Layer 2: uniformly semialgebraic families

### 2.1 The definition

*Needs:* Mathlib `MvPolynomial.aeval`, `SignType.sign`, `IsRealClosed`.

**Definitions** (`RealClosedPred`, `IsUniformlySemialgebraic`): a property `S : RealClosedPred σ`
assigns to every ordered real closed field `R` (in the universe `u`) a predicate on `σ → R`. It is
*uniformly semialgebraic* if there are finitely many integer polynomials `p i` and one condition
`Φ` on their signs such that `S R x ↔ Φ (sign (p i)(x))` for every ordered real closed field `R`
and every `x` (Bochnak–Coste–Roy, §1.4, p. 17, where such a `Φ` is called a Boolean combination
with integer coefficients). Tau Ceti's
`FirstOrder.Language.BoundedFormula.IsQF.exists_realize_iff_sign` gives a description of this
shape for every quantifier-free formula of ordered rings, in every ordered ring; the predicate
here names the property for an arbitrary family of predicates.

The three statements of this section are API lemmas, proved in `Suggested.lean`.

- **Sign conditions** (`isUniformlySemialgebraic_sign`): a condition on the signs of finitely many
  integer polynomials is uniformly semialgebraic.
- **Congruence** (`IsUniformlySemialgebraic.congr`): every property that agrees with a uniformly
  semialgebraic one in every ordered real closed field is uniformly semialgebraic.
- **Constants** (`isUniformlySemialgebraic_const`): a constant property is uniformly
  semialgebraic.

**Checks.**
- `x ≥ 0`, written as `sign x ≠ −1`, is uniformly semialgebraic, and it agrees in every ordered
  real closed field with `∃ t, t² = x` (checked over a grid of rationals with real `t`).
- The solvability of `a t² + b t + c = 0` is uniformly semialgebraic: it is
  `(a ≠ 0 ∧ b² − 4ac ≥ 0) ∨ (a = 0 ∧ b ≠ 0) ∨ a = b = c = 0`, checked on `{−2, …, 2}³`.
- Negative control: the property `∃ n : ℕ, |x| ≤ n` holds at every point of `ℝ`, so over `ℝ` it is
  the semialgebraic set of all points. It is not uniformly semialgebraic. In a non-archimedean
  real closed field an infinite element `t` fails it. A description, holding at every point of
  `ℝ`, would by 6.2, applied to its negation, hold at every point of every ordered real closed
  field, including `t`. Such a field is a real closure of `ℝ(t)`, ordered with `t` infinite, which
  exists by Tau Ceti's theorem on real closures (TauCeti/FieldTheory/RealClosure/Basic.lean); in
  it `n − t < 0` for every `n`.

### 2.2 Operations

*Needs:* 2.1; Tau Ceti `TauCeti.isSemialgebraic_setOf_sign_eval`,
`RingHom.strictMono_of_isRealClosed`; Mathlib `MvPolynomial.comp_aeval_apply`.

The statements of this section that carry a Lean name are API lemmas, proved in
`Suggested.lean`.

- **Boolean combinations** (`IsUniformlySemialgebraic.combine`): uniformly semialgebraic
  properties are closed under any fixed combination of finitely many.
- **Negation, conjunctions and disjunctions**: uniformly semialgebraic properties are closed
  under negation and under binary and finite conjunctions and disjunctions. Each is one
  application of the combination statement and is not stated separately.
- **Substitution** (`IsUniformlySemialgebraic.comp_aeval`): if `S` is uniformly semialgebraic on
  `σ → R`, then so is `y ↦ S (q(y))` on `τ → R` for a family `q` of integer polynomials in the
  variables `τ`. The renaming of variables along a map `g : σ → τ` is the case `q i = X (g i)`.
- **Specialization** (`IsUniformlySemialgebraic.isSemialgebraic`): in a fixed ordered real closed
  field a uniformly semialgebraic property defines a semialgebraic set.
- **Invariance under homomorphisms** (`IsUniformlySemialgebraic.apply_comp_ringHom_iff`): for a
  ring homomorphism `f : R →+* R′` of ordered real closed fields of one universe,
  `S R′ (f ∘ x) ↔ S R x`.

*Proof route.* `IsUniformlySemialgebraic.combine` concatenates the finitely many polynomial lists
and reindexes them; the other combinations are instances. Substitution replaces each `p i` by its
composition `MvPolynomial.aeval q (p i)` with `q` (evaluation of a composite,
`MvPolynomial.comp_aeval_apply`). Specialization is
`TauCeti.isSemialgebraic_setOf_sign_eval`, with the integer polynomials mapped to `R`. For the
invariance, `RingHom.strictMono_of_isRealClosed` makes `f` order preserving, so
`sign (f a) = sign a`, and `f (aeval x p) = aeval (f ∘ x) p` for integer `p`.

**Checks.**
- Combining `x > 0` and `x³ > 0` by the condition that they are equivalent gives the constant
  property "true".
- Substituting `q = (x² + 1)` into `x > 0` gives a property true at every point.
- Negative control: invariance needs a real closed source. The automorphism `√2 ↦ −√2` of the
  ordered field `ℚ(√2) ⊆ ℝ` is a ring homomorphism that changes the sign of `x` at `x = √2`.

### 2.3 Parametric polynomial families

*Needs:* 2.2; Tau Ceti `List.permanencesMinusVariations`,
`List.permanencesMinusVariations_map_sign`.

For a parametric family `P : (MvPolynomial σ ℤ)[X]` and `x`, write `P_x` for its specialization.
The statements of this section are API lemmas, proved in `Suggested.lean`.

- **Vanishing of coefficients** (`isUniformlySemialgebraic_forall_coeff_eq_zero`): for every set
  `s` of indices, `∀ n ∈ s, coeff n P_x = 0` is uniformly semialgebraic. Its cases `s = univ`
  (`P_x = 0`) and `s = Ioi d` (`deg P_x ≤ d`) are used in Layer 3 in this form.
- **Degree and leading coefficient** (`isUniformlySemialgebraic_natDegree_map_eq`,
  `isUniformlySemialgebraic_sign_leadingCoeff_map`,
  `isUniformlySemialgebraic_sign_leadingCoeff_mul_neg_one_pow_map`): `deg P_x = d`, the sign of
  the leading coefficient of `P_x` (its sign at `+∞`) and its sign at `−∞` are uniformly
  semialgebraic.
- **Sign variations** (`isUniformlySemialgebraic_permanencesMinusVariations`): for a list `l` of
  integer polynomials and `c : ℤ`, the condition that the permanences minus variations of the
  values `l(x)` equal `c` is uniformly semialgebraic.

*Proof route.* Only finitely many coefficients of `P` are nonzero, so the vanishing condition is a
finite conjunction. The degree is `d` exactly when the coefficient of index `d` is nonzero and the
higher ones vanish, or `d = 0` and `P_x = 0`. On the stratum of degree `d` the leading coefficient
is the specialization of the coefficient of index `d`. Permanences minus variations depend only on
the signs of the entries (`List.permanencesMinusVariations_map_sign`).

**Checks.**
- `P = a X² + X`: `deg P_x = 2` for `a ≠ 0` and `1` for `a = 0`.
- For the same `P` the sign at `−∞` is `sign a` for `a ≠ 0` and `−` for `a = 0`.
- `P = a X`: `P_x = 0` exactly at `a = 0`, of degree `0`.
- Negative control: the formal leading coefficient `a` of `a X² + X` vanishes at `a = 0`; using
  it for the sign at `−∞` gives `0` instead of `−` there.

### Dependencies

2.1 → 2.2 → 2.3.

## Layer 3: Tarski queries of parametric families

### 3.1 Reduction to a monic polynomial

*Needs:* Tau Ceti `Polynomial.tarskiQuery_integralNormalization`,
`Polynomial.sign_eval₂_C_pow_mul_scaleRoots`, `Polynomial.reductum`,
`Polynomial.map_reductum_natDegree_map_add_one`,
`Polynomial.natDegree_reductum_natDegree_map_add_one`,
`Polynomial.tarskiQuery_eq_permanencesMinusVariations_signedPsc`, `Polynomial.signedPsc`,
`Polynomial.signedPsc_map_map`; Mathlib `Polynomial.integralNormalization`,
`Polynomial.scaleRoots`.

The two statements of this section are API lemmas, proved in `Suggested.lean`. For `f` the
evaluation of the coefficients at a point of a real closed field, Tau Ceti has both reductions as
private lemmas (TauCeti/Geometry/RealAlgebraic/Semialgebraic/Thom.lean); the statements here are
those for an arbitrary ring homomorphism, and the proofs are the same.

- **Normalization** (`tarskiQuery_map_eq_integralNormalization`): for a ring homomorphism `f` from
  a commutative ring to an ordered field with `P.map f ≠ 0` of degree `d`, the Tarski query of
  `P.map f` against `Q.map f` equals that of the integral normalization of the reductum
  `P_{≤d}` of `P` below `d + 1` against the rescaling of `Q` by `Polynomial.scaleRoots` at `a`,
  times `a^{deg Q}`, where `a` is the leading coefficient of `P_{≤d}`; the rescaling takes at
  `a z` a value of the sign of `Q(z)` (Cohen–Mahboubi, §5.2, pp. 22–23).
- **Monic case** (`tarskiQuery_map_eq_of_monic`): for a monic `P`, a ring homomorphism to an
  ordered real closed field, and the stratum on which the remainder `(P′ Q) mod P` specializes to
  degree `e`, the Tarski query of the specializations is the permanences minus variations of the
  specialized signed principal subresultant coefficients of `P` and that remainder, taken at the
  formal degrees `deg P` and `e`.

*Proof route.* For normalization, the reductum agrees with `P` after specialization
(`Polynomial.map_reductum_natDegree_map_add_one`). Its specialized degree is `d`, so integral
normalization commutes with specialization. `Polynomial.tarskiQuery_integralNormalization`, with the
sign identity `Polynomial.sign_eval₂_C_pow_mul_scaleRoots`, then gives the equality. In the monic
case, division by a monic polynomial commutes with specialization.
`Polynomial.tarskiQuery_eq_permanencesMinusVariations_signedPsc` computes the Tarski query over the
field, at the actual degrees of the specializations. These are the formal degrees `deg P` and `e`,
since `P` is monic and `e` is the specialized degree of the remainder.
`Polynomial.signedPsc_map_map`, which has no degree hypothesis, moves the specialization outside the
subresultant coefficients.

**Checks.**
- `P = 2X − 2`, `Q = X`, with `f` the inclusion of `ℤ` in the real algebraic numbers: the root
  `1` gives Tarski query `+1`. The normalization is `X − 2`, and the rescaling `2X` of `Q` at its
  root `2` gives `+1` again.
- `P = X² − a`: `TaQ(1)` is `2, 1, 0` as `a > 0, a = 0, a < 0`, on a grid of rationals.
- Negative control: the rescaling of `Q` is needed. For `P = 2X − 3` and `Q = X − 2` the root
  `3/2` gives `TaQ = −1`. The normalization is `X − 3`; the rescaling `2X − 8` of `Q` is `−2` at
  its root `3`, giving `−1`, while the unrescaled `Q` is `+1` there.

### 3.2 Uniform Tarski queries

*Needs:* 2.3, 3.1; Tau Ceti `Polynomial.tarskiQuery_mem_Icc_natDegree`.

- **Uniform Tarski queries** (`isUniformlySemialgebraic_tarskiQuery_map_eq`): for parametric
  families `P`, `Q` and `c : ℤ`, the parameters `x` at which `TaQ(Q_x, P_x) = c` form a uniformly
  semialgebraic family.
- **Conditions on several queries** (`isUniformlySemialgebraic_tarskiQuery_map`): any condition
  on finitely many such queries with the same `P` is uniformly semialgebraic. This statement is
  derived: `Suggested.lean` proves it from the first, on which it depends.

Over one ordered real closed field `R`, for families with coefficients in `R`, the second statement
is Tau Ceti's `TauCeti.isSemialgebraic_setOf_tarskiQuery_map_eval`. The statements here add
integer coefficients and one description that holds in every ordered real closed field.

*Proof route.* Split the parameter space into the strata `P_x = 0` (query `0`) and
`deg P_x = d` for `d ≤ deg P` (2.3). On each stratum apply 3.1 to replace `P` by a monic family.
Split further by the specialized degree `e` of the remainder, and express the query by 3.1 as
permanences minus variations of a fixed list of integer polynomials (2.3). A query takes values
in `[−deg P, deg P]` (`Polynomial.tarskiQuery_mem_Icc_natDegree`), so a condition on finitely
many of them is a finite disjunction over their possible values.

**Checks.**
- `TaQ(1, a X² + X)` is `2` for `a ≠ 0` and `1` for `a = 0`.
- `TaQ(X, a X² + X) = −sign a`.
- `TaQ(1, 0 · X) = 0`, the zero stratum.
- Negative control: the formula of the stratum `a ≠ 0` evaluated at `a = 0` would count the
  root `−1/a`, which does not exist; the strata cannot be combined.

### Dependencies

3.1 → 3.2.

## Layer 4: uniform elimination

### 4.1 The Tarski–Seidenberg principle

*Needs:* 1.2, 2.2, 2.3, 3.2.

- **Uniform realizability** (`isUniformlySemialgebraic_exists_sign_eval_map_eq`): for a finite
  parametric family `Q` and a sign condition `τ`, the parameters `x` at which some `t ∈ R`
  realizes `τ` on `Q_x` form a uniformly semialgebraic family (Bochnak–Coste–Roy,
  Theorem 1.4.2, p. 17; Basu–Pollack–Roy, Theorem 2.76, p. 68, and its proof, pp. 68–69; open
  access: Basu 2014, Theorem 2.1, p. 5, over one real closed field).

The stable form, a single description for the set of sign conditions realized on `Q_x` as a
function of `x`, is the finite union over all `τ` of this statement and is not stated
separately.

*Proof route.* The route differs from the proof of Theorem 2.76 in Basu–Pollack–Roy, which uses
signed pseudo-remainder sequences; the key step here is 3.2. By 1.2 applied to `Q_x`, realizability
is the disjunction of three clauses. The clauses at `±∞` are conditions on the signs of leading
coefficients and on degrees (2.3). The root clause is the positivity of a fixed rational combination
of Tarski queries of `C_x C_x′` against products of members of `Q_x` (3.2). Here `C_x` is the
product of the nonzero members of `Q_x`, which on each stratum of the vanishing pattern of `Q_x`
(2.3) is the specialization of a fixed product.

**Checks.**
- `∃ t, t² = x` iff `x ≥ 0`, on a grid of rationals.
- The projection of the circle `x² + t² = 1` is `−1 ≤ x ≤ 1`.
- The projection of `x t = 1` is `x ≠ 0`.
- Negative control: the discriminant test alone `b² − 4ac ≥ 0` declares `t² · 0 + 0 · t + 1 = 0`
  solvable at `(0, 0, 1)`, which it is not; the degenerate strata must be separated.

### 4.2 Projection of uniform families

*Needs:* 2.2, 4.1; Mathlib `MvPolynomial.optionEquivLeft`; Tau Ceti
`MvPolynomial.optionEquivLeft_elim_aeval`.

- **One coordinate** (`IsUniformlySemialgebraic.exists_optionElim`): existential quantification
  over one coordinate preserves uniform semialgebraicity (Bochnak–Coste–Roy, Theorem 1.4.2,
  p. 17; in first-order form, open access: Marker 2000, Theorem 3.5, p. 24).
- **Finitely many coordinates** (`IsUniformlySemialgebraic.exists_sumElim`): existential
  quantification over a finite block of coordinates preserves it.

Universal quantification is the complement of existential quantification of the complement (2.2)
and is not stated separately.

The first statement is the polynomial form of the quantifier elimination of [K3BlochGroups] §5.8
and follows from it by the route in *Scope and ownership*. The route below is algebraic and does
not use that section.

*Proof route.* An integer polynomial in the variables `Option σ`, evaluated at the point with
coordinate `t` at `none` and `x` elsewhere, is its image under `MvPolynomial.optionEquivLeft`,
specialized at `x` and evaluated at `t`: this is Tau Ceti's
`MvPolynomial.optionEquivLeft_elim_aeval` with coefficients in `ℤ` and the point in `R`. By it
the description of `S` in the variables `Option σ` becomes
a sign condition on a parametric family in the unknown `t`. Expand `Φ` as the disjunction over the
sign vectors it accepts, and apply 4.1 to each. A finite block is eliminated one coordinate at a
time, by induction on the cardinality, through the equivalences of `Option` with `Fin`
successors.

**Checks.**
- `∃ t, x = t²` eliminates to `x ≥ 0` (4.1).
- `∃ t u, t² + u² = x` eliminates to `x ≥ 0`.
- `∃ t u, t² + u² + 1 = 0` eliminates to "false".
- Negative control: `∃ n : ℕ, |x| ≤ n`, a quantifier over `ℕ` rather than over the field, is not
  uniformly semialgebraic (2.1), so quantifiers over other types are excluded.

### Dependencies

4.1 → 4.2.

## Layer 5: semialgebraic geometry over a fixed real closed field

### 5.1 Coefficients as variables

*Needs:* Mathlib `MvPolynomial.aeval`, `MvPolynomial.map`.

The two statements of this section are API lemmas, proved in `Suggested.lean`.

- **Integer models** (`MvPolynomial.exists_aeval_X_C_eq`): for every commutative ring `R`, a
  polynomial `p` with coefficients in `R` in the variables `σ` is the image of an integer
  polynomial `p₀` in the variables `σ ⊕ R` under the substitution that sends the variable indexed
  by `i : σ` to `X i` and the variable indexed by `r : R` to the constant `r`. The variable
  indexed by `r` stands for the coefficient `r`.
- **Evaluation** (`MvPolynomial.eval_map_aeval_X_C`): for a ring homomorphism `f : R →+* S` of
  commutative rings and `y : σ → S`, the polynomial with integer model `p₀`, with coefficients
  mapped by `f`, has at `y` the value of `p₀` at `Sum.elim y f`. For `f` the identity, the value
  of `p` at `x : σ → R` is the value of `p₀` at `Sum.elim x id`.

*Proof route.* Replace each monomial `c m` by the monomial `m` times the variable of `c`. Both
statements are inductions on the polynomial.

**Checks.**
- `p = √2 · X₀ + 1` over the real algebraic numbers has `p₀ = Y_{√2} X₀ + Y₁`, or `Y_{√2} X₀ + 1`.
- `p = 0` has `p₀ = 0`.
- For `p₀ = Y_{√2} X₀`, the inclusion `f` of the real algebraic numbers in `ℝ` and `y = π`, both
  sides of the evaluation statement are `√2 · π`.
- Negative control: integer polynomials in `σ` alone cannot represent `√2 · X₀`; the extra
  variables are needed.
- Negative control: over the field with two elements, `X₀² − X₀` takes the value `0` at both
  points, as `p = 0` does, but its image under the substitution is `X₀² − X₀ ≠ 0`, so it is not an
  integer model of `0`. Agreement of the values at the points of `R` does not give the evaluation
  statement over another ring, which is why the first statement is an identity of polynomials.

### 5.2 The projection theorem

*Needs:* 1.2; Tau Ceti `TauCeti.HasSemialgebraicProjections`,
`TauCeti.IsSemialgebraic.exists_eq_setOf_sign_eval`, `TauCeti.isSemialgebraic_setOf_sign_eval`,
`TauCeti.isSemialgebraic_setOf_tarskiQuery_map_eval`,
`TauCeti.isSemialgebraic_setOf_map_eval_eq_zero`,
`TauCeti.isSemialgebraic_setOf_natDegree_map_eval_eq`; Mathlib `MvPolynomial.finSuccEquiv`,
`MvPolynomial.eval_eq_eval_mv_eval'`. The route from [K3BlochGroups] §5.8 needs that section, 5.1
and Tau Ceti `FirstOrder.Language.BoundedFormula.IsQF.exists_realize_iff_sign`,
`FirstOrder.Language.BoundedFormula.exists_isQF_realize_iff_sign`.

- **Tarski–Seidenberg** (`isSemialgebraic_image_tail_of_isRealClosed`): over every ordered real
  closed field the projection of a semialgebraic subset of `Rⁿ⁺¹` that forgets the coordinate
  `0` is semialgebraic (Basu–Pollack–Roy, Theorem 2.76, p. 68; Bochnak–Coste–Roy,
  Theorem 2.2.1, p. 26; Marker, Corollary 3.3.18, p. 98; open access: Marker 2000, p. 21). It is
  a corollary of the quantifier
  elimination of [K3BlochGroups] §5.8, by the first route below.
- **The instance** (`hasSemialgebraicProjections_of_isRealClosed`): every ordered real closed
  field has semialgebraic projections.

Parametric realizability over a fixed field, the semialgebraicity of the set of `x` at which a
family with coefficients in `R` realizes a sign condition at some `t`, is the special case of the
projection theorem for the realization set in `Rⁿ⁺¹` and is not stated separately.

*Route from [K3BlochGroups] §5.8* (Marker, Corollary 3.3.18, p. 98, from Theorem 3.3.15, p. 97).
The projection theorem is the semialgebraic form of quantifier elimination and is not independent
of that section. Describe the set by a sign condition on finitely many polynomials over `R`
(`TauCeti.IsSemialgebraic.exists_eq_setOf_sign_eval`), and these by integer polynomials in the
point and in coefficient variables (5.1). By
`FirstOrder.Language.BoundedFormula.exists_isQF_realize_iff_sign` the sign condition is a
quantifier-free formula of ordered rings with the coefficients as parameters. This formula with
one existential quantifier defines the projection, and by §5.8 it is equivalent in `R` to a
quantifier-free formula. By `FirstOrder.Language.BoundedFormula.IsQF.exists_realize_iff_sign` that
formula is a sign condition on integer polynomials in the remaining coordinates and the
coefficient variables, and it defines a semialgebraic set
(`TauCeti.isSemialgebraic_setOf_sign_eval`). The statement has a Lean name here in its
semialgebraic form because the class `TauCeti.HasSemialgebraicProjections` asks for this form.
The second route proves it from the pinned libraries without first-order logic.

*Proof route.* Describe the set by a sign condition `Φ` on finitely many polynomials over `R`
(`TauCeti.IsSemialgebraic.exists_eq_setOf_sign_eval`). Read each as a polynomial in the coordinate
`0` with coefficients polynomials in the other coordinates (`MvPolynomial.finSuccEquiv`,
`MvPolynomial.eval_eq_eval_mv_eval'`); this gives a parametric family `Q` with coefficients in `R`.
The projection is the finite union, over the sign conditions `τ` that satisfy `Φ`, of the sets of
`x` at which some `t` realizes `τ` on `Q_x`. By 1.2 in its Tarski-query form, applied to `Q_x`,
such a set is given by three clauses. Split the parameters by the set of members of `Q` that
specialize to zero (`TauCeti.isSemialgebraic_setOf_map_eval_eq_zero`) and by the degrees of the
specializations (`TauCeti.isSemialgebraic_setOf_natDegree_map_eval_eq`). On each stratum `C_x` is
the specialization of the product of the members that do not vanish, so the root clause is a
condition on finitely many Tarski queries of one specialized family and is semialgebraic by
`TauCeti.isSemialgebraic_setOf_tarskiQuery_map_eval`. On each stratum the clauses at `±∞` are
conditions on the signs of fixed coefficients (`TauCeti.isSemialgebraic_setOf_sign_eval`).

This route uses Layer 1 and Tau Ceti's fixed-field theorem, not Layers 2–4. The uniform statement
4.2, with 5.1 and the specialization of 2.2, gives the same conclusion with a description by sign
conditions on integer polynomials in the point and the coefficients that does not depend on the
field.

**Checks.**
- The projection of the unit circle over the real algebraic numbers is `[−1, 1]`.
- The projection of `{(t, x) | t x = 1}` is `x ≠ 0`.
- Negative control: over `ℚ` the projection of `{(t, x) | t² = x}` is the set of rational
  squares. It is not semialgebraic over `ℚ`: it is infinite and contains the rational points of
  no interval, while the sign of a polynomial is constant between consecutive real roots. The real
  closed hypothesis is used.

### 5.3 Closure

*Needs:* 5.2; Tau Ceti `TauCeti.IsSemialgebraic.preimage_eval`.

- **Closure** (`IsSemialgebraic.closure_of_isRealClosed`): for the order topology on `R` and the
  product topology on `σ → R`, `σ` finite, the closure of a semialgebraic set is semialgebraic
  (Bochnak–Coste–Roy, Proposition 2.2.2, p. 27; Marker, Corollary 3.3.19, p. 98; open access,
  over `ℝ`: Marker 2000, p. 21).

Over `ℝ` with its metric topology, and for finite `σ`, the closure, the interior and the frontier of
a semialgebraic set are semialgebraic by Tau Ceti's `TauCeti.IsSemialgebraic.closure`,
`TauCeti.IsSemialgebraic.interior` and `TauCeti.IsSemialgebraic.frontier`. The target here is the
statement on closures over every ordered real closed field, with the order topology in place of the
metric. The interior and the frontier are complements and differences of closures and are not stated
separately.

*Proof route.* The closure is `{x | ∀ ε > 0, ∃ y ∈ s, Σ (x i − y i)² < ε²}`. The squared Euclidean
distance defines the product order topology for finite `σ`. The quantifiers are eliminated by 5.2,
with the complement for the universal one; the polynomial conditions are pulled back along
polynomial maps by `TauCeti.IsSemialgebraic.preimage_eval`.

**Checks.**
- The closure of `(0, 1)` is `[0, 1]`.
- The closure of `{x | x ≠ 0}` is all of `R`.
- The closure of `{(x, y) | x y = 1, x > 0}` is itself.
- Negative control: closure does not commute with projection. The hyperbola `t x = 1` is
  closed and projects to `x ≠ 0`, whose closure is all of `R`.

### 5.4 Definable sets and quantifier-free formulas

*Needs:* 5.2; Tau Ceti `TauCeti.isSemialgebraic_iff_definable`,
`TauCeti.exists_isQF_realize_iff`, `TauCeti.IsSemialgebraicOn`,
`TauCeti.IsSemialgebraicOn.isSemialgebraic_image`, `TauCeti.OMinimalStructure.semialgebraic`,
`TauCeti.isSemialgebraic_fin_one_iff`,
`FirstOrder.Language.BoundedFormula.IsQF.exists_realize_iff_sign`,
`FirstOrder.Language.BoundedFormula.exists_isQF_realize_iff_sign`.

With the instance of 5.2, Tau Ceti's conditional theorems hold over every ordered real closed field
with a compatible ordered-ring structure. A set is semialgebraic if and only if it is definable
with parameters in the language of ordered rings (`TauCeti.isSemialgebraic_iff_definable`). Every
formula with parameters is equivalent to a quantifier-free one (`TauCeti.exists_isQF_realize_iff`;
Marker, Theorem 3.3.15, p. 97, in the form with parameters). Images of semialgebraic sets under
semialgebraic maps are semialgebraic (`TauCeti.IsSemialgebraicOn.isSemialgebraic_image`;
Basu–Pollack–Roy, Proposition 2.83, p. 71). The semialgebraic sets are the definable sets of an
o-minimal structure, `TauCeti.OMinimalStructure.semialgebraic`, whose one-variable condition is
Tau Ceti's `TauCeti.isSemialgebraic_fin_one_iff` over every ordered real closed field (Marker
2000, Corollary 3.7, p. 25). These are one step each from the instance and carry no Lean name
here.

Uniformity in the field is not part of these statements. Quantifier elimination for the first-order
theory of real closed ordered fields, with one quantifier-free formula for all of them, is
[K3BlochGroups] §5.8 and is not a target here. Its polynomial form is 4.2. Tau Ceti's translations
between quantifier-free formulas of ordered rings and sign conditions on integer polynomials
(`FirstOrder.Language.BoundedFormula.IsQF.exists_realize_iff_sign`,
`FirstOrder.Language.BoundedFormula.exists_isQF_realize_iff_sign`) relate the two forms.

### Dependencies

1.2 → 5.2 → 5.3; 5.2 → 5.4. Section 5.1 is used in 5.2 for the route from [K3BlochGroups] §5.8
and for the comparison with 4.2, and in 6.1 and 6.4.

## Layer 6: transfer, solvability of integer systems and extension

### 6.1 Transfer of polynomial systems

*Needs:* 2.2 (renaming, invariance), 4.2, 5.1; Tau Ceti `RingHom.strictMono_of_isRealClosed`;
Mathlib `IsRealClosed`, `ULift.ringEquiv`.

- **Transfer** (`exists_sign_eval_map_iff`): for a ring homomorphism `f : R →+* R′` of ordered real
  closed fields, possibly in different universes, a sign condition on finitely many polynomials with
  coefficients in `R` in finitely many unknowns is solvable in `R′`, with the coefficients mapped by
  `f`, if and only if it is solvable in `R` (Bochnak–Coste–Roy, Proposition 4.1.1, pp. 83–84; the
  case of existential formulas of Bochnak–Coste–Roy, Proposition 5.2.3, p. 99, and of
  Basu–Pollack–Roy, Theorem 2.80, p. 70; open access, in first-order form for an inclusion of
  real closed fields: Marker 2000, §4, p. 25).
- **Change of universe** (API lemmas `isStrictOrderedRing_ulift`, `isRealClosed_ulift`): `ULift` of
  a strictly ordered field is a strictly ordered ring for the order through `ULift.down`, and
  `ULift` of an ordered real closed field is real closed. Both are proved in `Suggested.lean`.

The full statement of the two first-order sources, that every ordered-field embedding between real
closed fields is elementary, is [K3BlochGroups] §5.8 and is not a target here. The transfer
statement is its case for the formulas saying that a sign condition on finitely many polynomials has
a solution, and it follows from that section by the route in *Scope and ownership*. It is stated
for polynomial systems and ring homomorphisms because 6.3 uses it in that form. For one equation
in one unknown Tau Ceti's `Polynomial.roots_map_of_isRealClosed` says more: the roots of the mapped
polynomial, with multiplicity, are the images of the roots.

The homomorphism form of the Artin–Lang theorem (Bochnak–Coste–Roy, Theorem 4.1.2, p. 84), that an
`R`-algebra of finite type with an `R`-algebra homomorphism to a real closed extension of `R` has
one to `R`, is the case of equations and is not stated separately.

*Proof route.* By 5.1 each polynomial of the system has an integer model in the unknowns and in
coefficient variables indexed by `R`. For an ordered real closed field `K` and `c : R → K`, let
`S K c` say that some `y : κ → K` satisfies the sign condition on the values of the models at
`Sum.elim y c`. By 4.2, for a finite block of coordinates and after a renaming of variables (2.2),
`S` is uniformly semialgebraic. By the evaluation statement of 5.1, `S R id` is the solvability of
the system in `R`, and `S R′ f` is the solvability in `R′` of the system with coefficients mapped
by `f`. Invariance (2.2) for `f` gives `S R′ (f ∘ c) ↔ S R c`, when both fields lie in one
universe; take `c = id`. For different universes, pass to `ULift` of both fields into a common
universe. `ULift` of an ordered real closed field is again one (`isStrictOrderedRing_ulift`,
`isRealClosed_ulift`): the order is defined through `ULift.down`, and squares and roots of
polynomials of odd degree are transported along `ULift.ringEquiv`. Solvability is unchanged along
the same ring isomorphism.

**Checks.**
- `t² = 2` is solvable in the real algebraic numbers and in `ℝ`.
- `t² + 1 = 0` is solvable in neither.
- `x t = 1, x = √2` transfers along the inclusion of the real algebraic numbers in `ℝ`.
- Negative control: the inclusion `ℚ → ℝ` is a homomorphism of ordered fields, but `t² = 2` is
  solvable in `ℝ` and not in `ℚ`; `R` must be real closed.

### 6.2 Solvability of integer systems in any two real closed fields

*Needs:* 4.2; 6.1 (change of universe).

- **Transfer of solvability** (`exists_sign_aeval_iff_of_isRealClosed`): a sign condition on
  finitely many integer polynomials in finitely many unknowns is solvable in one ordered real
  closed field if and only if it is solvable in any other (the case of existential formulas of
  Basu–Pollack–Roy, Theorem 2.81, p. 70; open access, in first-order form: Marker 2000,
  Corollary 3.6, p. 25).

Completeness, the statement that any two real closed ordered fields satisfy the same sentences with
rational constants, is [K3BlochGroups] §5.8 and is not a target here. The statement of this
section is its case for the sentences saying that a sign condition on finitely many integer
polynomials has a solution, and it follows from that section.

*Proof route.* By 4.2 solvability is a uniformly semialgebraic property of the empty tuple of
parameters, decided by signs of integer constants, which are the same in every ordered field.
Different universes are handled by `ULift` as in 6.1.

**Checks.**
- `t² = 2, t > 0` is solvable in the real algebraic numbers and in `ℝ`.
- `t³ − 2 = 0` has a unique solution in each.
- Negative control: the integer system `t² = −1` is unsolvable in every ordered field but
  solvable in `ℂ`; solvability transfers among ordered real closed fields only.

### 6.3 Extension of semialgebraic sets

*Needs:* 6.1; Tau Ceti `TauCeti.IsSemialgebraic.exists_eq_setOf_sign_eval`,
`TauCeti.isSemialgebraic_setOf_sign_eval`, `RingHom.strictMono_of_isRealClosed`; Mathlib
`MvPolynomial.map_map`.

**Definition** (`semialgebraicExtension`): for a ring homomorphism `f : R →+* R′` and
`s ⊆ R^σ`, the extension of `s` is the set of points of `R′^σ` that satisfy, with coefficients
mapped by `f`, some sign condition on finitely many polynomials that describes `s`
(Basu–Pollack–Roy, §2.5.3, p. 72; Bochnak–Coste–Roy, Definition 5.1.2, p. 98). If `s` is not
semialgebraic, no description exists and its extension is empty.

Independence of the description is the target of this section. The other statements are derived:
`Suggested.lean` proves them from it, and they depend on it.

- **Independence of the description** (`semialgebraicExtension_setOf_sign_eval`): the extension of
  the set described by a sign condition is described by the same sign condition with mapped
  coefficients (Bochnak–Coste–Roy, Proposition 5.1.1, p. 97; Basu–Pollack–Roy,
  Proposition 2.87, p. 72).
- **Semialgebraicity** (`isSemialgebraic_semialgebraicExtension`): every extension is
  semialgebraic, by independence and `TauCeti.isSemialgebraic_setOf_sign_eval`.
- **Boolean operations** (`semialgebraicExtension_compl`, `semialgebraicExtension_inter`,
  `semialgebraicExtension_union`): on semialgebraic sets, extension commutes with complements,
  intersections and unions (Bochnak–Coste–Roy, Proposition 5.1.3, p. 98).
- **Inclusions** (`semialgebraicExtension_subset_semialgebraicExtension_iff`): for semialgebraic
  `s`, `t`, the extension of `s` lies in that of `t` if and only if `s ⊆ t` (Bochnak–Coste–Roy,
  Proposition 5.1.4, p. 98, for the direction from `s ⊆ t`; the converse by the trace).
- **Trace** (`preimage_semialgebraicExtension`): the points of `R^σ` whose image lies in the
  extension of a semialgebraic `s` are the points of `s` (Bochnak–Coste–Roy, Remark 5.1.5, p. 98).
- **Composition** (`semialgebraicExtension_comp`): for every set `s`, the extension of `s` along
  `g ∘ f` is the extension along `g` of its extension along `f`. If `s` is not semialgebraic, both
  sides are empty.
- **Finite sets** (`semialgebraicExtension_of_finite`): for finite `σ`, the extension of a finite
  set is its image (Basu–Pollack–Roy, Exercise 2.16, p. 72).

The emptiness criterion, that the extension of a semialgebraic `s` is empty if and only if `s` is
(Bochnak–Coste–Roy, Proposition 5.1.4, p. 98, for the direction from `s = ∅`; the converse by the
trace), is the case `t = ∅` of the inclusion statement and is not stated separately.

*Proof route.* Two descriptions of `s` agree on `R^σ`. Their disagreement is a sign condition on
finitely many polynomials over `R` in the finitely many variables they involve. It is unsolvable
in `R`, hence in `R′` by 6.1, which is independence. The Boolean operations follow from
independence by combining descriptions: the negated sign condition for complements, and the
conjunction of two sign conditions on the union of the two families for intersections. The trace
uses that `f` preserves signs (`RingHom.strictMono_of_isRealClosed`). An inclusion of extensions
restricts to the traces; conversely `s ⊆ t` gives `s = s ∩ t`, and the statement on intersections
applies. Composition is `MvPolynomial.map_map`. A finite set is a finite union of points, each
described by equations `x i = a i`.

**Checks.**
- `{x | x² < 2}`, `{x | (x − √2)(x + √2) < 0}` and `{x | −√2 < x < √2}` describe one subset of
  the real algebraic numbers. All three extensions to `ℝ` agree on test reals including `π/3`,
  `−e/2` and `±√2`.
- `{√2}`, described by `x² − 2 = 0, x > 0`, extends to `{√2}` in `ℝ`.
- The trace of the extension of `{x² < 2}` on algebraic test points is the set itself.
- Negative control (Basu–Pollack–Roy, p. 72): over the real algebraic numbers `[0, 4]` equals
  the set of algebraic points of `[0, π) ∪ (π, 4]`, but its extension to `ℝ` is `[0, 4]`. The
  extension depends on a description over `R`, not on the trace of a set of `ℝ`, and `π` lies in
  it.
- Negative control: for `σ` infinite a single point is not semialgebraic, and the statement on
  finite sets keeps `σ` finite.

### 6.4 Extension and projections

*Needs:* 2.2, 4.2, 5.1, 6.1, 6.3.

- **Projection** (`semialgebraicExtension_image_tail`): extension commutes with the projection
  forgetting the coordinate `0` (Bochnak–Coste–Roy, Proposition 5.2.1, p. 98; Basu–Pollack–Roy,
  Proposition 2.88, p. 73).

The extension of semialgebraic maps is not stated with a Lean name. Its graph extends to a graph
of a semialgebraic map between the extended sets (Bochnak–Coste–Roy, Proposition 5.3.1, p. 100;
Basu–Pollack–Roy, Propositions 2.89–2.90, p. 73). The proof transfers by 6.1 the polynomial
sentences saying that a set is a graph; these are obtained by 4.2 applied to the descriptions.

*Proof route.* Describe `s` by a sign condition `Φ` on polynomials over `R`, and these by integer
models in the coordinates and in coefficient variables indexed by `R` (5.1). By 4.2, after a
renaming of variables (2.2), there are integer polynomials `q k` in the remaining coordinates and
the coefficient variables and a sign condition `Ψ` on them that holds at a point exactly when
some value of the coordinate `0` satisfies `Φ` on the models, in every ordered real closed field
and for every value of the coefficient variables. Over `R`, with the coefficient variables at
`id`, this says that `Ψ` on the polynomials with integer models `q k` describes `Fin.tail '' s`.
By independence (6.3) the extension of `Fin.tail '' s` is described by `Ψ` on the same polynomials
with coefficients mapped by `f`. By the evaluation statement of 5.1 and the equivalence of 4.2
over `R′`, with the coefficient variables at `f`, that set is the projection of the set described
by `Φ` on the mapped polynomials, which is the extension of `s` (6.3). Fields in different
universes are handled by `ULift` as in 6.1.

**Checks.**
- The extension of the projection of the unit circle of the real algebraic numbers is `[−1, 1]`
  in `ℝ`, the projection of the extended circle.
- For the hyperbola `t x = 1` both sides are `x ≠ 0`.
- Negative control: the image of the projection in `ℝ` of the set of algebraic points of the
  circle is `[−1, 1] ∩ ℚ̄`, not `[−1, 1]`; the extension, not the image, commutes with projection.

### Dependencies

4.2 → 6.1; 5.1 → 6.1; 4.2 → 6.2; 6.1 → 6.2; 6.1 → 6.3 → 6.4; 4.2 → 6.4; 5.1 → 6.4.

## Downstream consumers

- [RealAnalyticGeometry] and [Neuromanifolds] consume Tarski–Seidenberg over `ℝ` through the
  instance of `TauCeti.HasSemialgebraicProjections` for `ℝ`; the instance of 5.2 covers every
  ordered real closed field.
- [MotivesAndAlgebraicCycles] §7.6a constructs semialgebraic and equivariant cohomology over every
  real closed field, with extension along real closed field extensions. It takes its
  semialgebraic input from polynomial quantifier elimination, which is Layers 4–6 here.
- [AlgebraicTopologyPartII] works with semialgebraic spaces over an arbitrary real closed field and
  transfer between real closed extensions (6.1, 6.3).

## Scope and ownership

- **[K3BlochGroups] §5.8** (A real detector for the universal torsion class) states quantifier
  elimination for the first-order theory of real closed ordered fields in the language of ordered
  rings, with completeness and model completeness: any two real closed ordered fields satisfy the
  same sentences with rational constants, and every ordered-field embedding between real closed
  fields is elementary. That section owns the first-order statements, and no target with a Lean
  name here is one; 5.4 records in prose the consequences of the instance over a fixed field. This
  roadmap owns the polynomial and semialgebraic forms: uniformly semialgebraic properties and
  their projection (Layers 2–4), the projection theorem and the instance over every ordered real
  closed field (5.2), the transfer of the solvability of sign conditions (6.1, 6.2) and the
  extension of semialgebraic sets (6.3, 6.4). Four targets are forms or corollaries of the
  theorems of §5.8 and are not independent of it. Each follows from that section through Tau
  Ceti's translations between quantifier-free formulas of ordered rings and sign conditions on
  integer polynomials (`FirstOrder.Language.BoundedFormula.IsQF.exists_realize_iff_sign`,
  `FirstOrder.Language.BoundedFormula.exists_isQF_realize_iff_sign`), which hold in every
  linearly ordered commutative ring with a compatible structure of ordered rings:
  - 4.2 is the polynomial form of quantifier elimination. A sign condition on integer polynomials
    is a quantifier-free formula. The formula with one more existential quantifier is equivalent
    in every real closed ordered field to a quantifier-free formula, by §5.8, and that formula is
    a sign condition on integer polynomials.
  - 5.2 is the corollary of quantifier elimination for projections of semialgebraic sets (Marker,
    Corollary 3.3.18, p. 98). Its route from §5.8 is in 5.2.
  - 6.1 is the case of model completeness for the formulas, with parameters in `R`, saying that
    a sign condition on finitely many polynomials has a solution. A ring homomorphism of ordered
    real closed fields preserves the order (`RingHom.strictMono_of_isRealClosed`), so it is an
    ordered-field embedding, and by §5.8 it is elementary.
  - 6.2 is the case of completeness for the sentences saying that a sign condition on finitely
    many integer polynomials has a solution.

  The four are stated with Lean names because the class `TauCeti.HasSemialgebraicProjections`
  and Layer 6 consume them in these forms. The routes given in their sections
  prove them from the pinned libraries by Tarski queries, without first-order logic and without
  real closures; §5.8 proposes a back-and-forth argument through real closures.
- **[SaturationAndQuantifierElimination]** owns the general toolkit of quantifier elimination for an
  arbitrary first-order language (its §2.1 and Layer 2). It delegates real semialgebraic geometry
  and has no theory of real closed fields.
- **[Completed/RealAlgebraicGeometry][rag]** owns univariate real algebra (Layer 1), subresultants
  (Layer 2), sign determination and semialgebraic descriptions (Layer 3), and cylindrical algebraic
  decomposition with quantifier elimination over `ℝ` (Layer 6). Its Layer 6 says explicitly that it
  does not assert quantifier elimination over every real closed field. The Tau Ceti declarations it
  produced are consumed here.
- **[ShimuraVarieties] §3.4b** owns o-minimal structures and the semialgebraic o-minimal structure
  over `ℝ`. The description of the semialgebraic subsets of the line over an ordered real closed
  field, as the finite unions of points and open intervals, is Tau Ceti's
  `TauCeti.isSemialgebraic_fin_one_iff`, and the semialgebraic o-minimal structure
  `TauCeti.OMinimalStructure.semialgebraic` is stated under the class
  `TauCeti.HasSemialgebraicProjections`. With the instance of 5.2 it exists over every ordered
  real closed field (5.4, prose); neither is a target here.
- **[MotivesAndAlgebraicCycles] §7.6a** owns the locally semialgebraic spaces of points of
  schemes of finite type over a real closed field, their sheaf theory, and the extension of these
  data along extensions of real closed fields. The extension of a semialgebraic subset of `R^σ`
  along a ring homomorphism of real closed fields (6.3, 6.4) is owned here; no semialgebraic
  space or sheaf is defined here.
- **[AffineMorseLefschetz]** Layer 5 owns the finite triangulation of semialgebraic sets and
  their dimension over `ℝ`, and [AlgebraicTopologyPartII] asks for both over every real closed
  field, compatibly with extensions of real closed fields. Triangulation and dimension are not
  targets here.
- **[RealRootCountingAndIsolation]** §4.3 and **[PolynomialRemainderSequencesAndResultants]** §6.2
  identify, over a real closed field, the Tarski query `TaQ(g, f)` with the signature of Hermite's
  matrix and of the Bézout matrix of `f` and `f′ g % f`. Neither is used: the Tarski queries here
  are computed from Tau Ceti's signed subresultant coefficients (3.1).
- **[QuadraticFormInvariantsPartII] §6.0** owns real closures of ordered fields; real closures are
  not constructed here.
- **[RealSurfacePeriodIndex] §0.5a** owns the Artin–Lang theorem for orderings of function fields.
  Step 3 of its proof has the content of 6.1 and cites [K3BlochGroups] §5.8 for it. The homomorphism
  form for algebras of finite type, with no ordering given, is the case of equations of 6.1.
- **[NonnegativePolynomialsAndSumsOfSquares]** treats nonnegative polynomials and sums of squares
  over `ℝ`; their transfer to other real closed fields would use 6.1.
- **[LogicAndDefinabilityInNumberTheory]** uses the semialgebraic–definable dictionary over `ℝ`;
  5.4 extends its hypothesis to every ordered real closed field.
- **[PadicallyClosedFields]** is the `p`-adic analogue (its Layer 4) and is independent.

## Exact supplier contracts

### From Mathlib

- `IsRealClosed`: real closed fields (all layers).
- `MvPolynomial.aeval`, `MvPolynomial.map`, `MvPolynomial.optionEquivLeft`: evaluation,
  coefficient maps, and the passage between `MvPolynomial (Option σ)` and polynomials over
  `MvPolynomial σ` (Layers 2, 4, 5, 6).
- `MvPolynomial.finSuccEquiv`, `MvPolynomial.eval_eq_eval_mv_eval'`: a polynomial in `n + 1`
  variables as a polynomial in the variable `0` over the polynomials in the others, and its
  evaluation (5.2).
- `MvPolynomial.comp_aeval_apply`, `MvPolynomial.map_map`: substitution of polynomials (2.2) and
  composition of coefficient maps (6.3).
- `ULift.ringEquiv`: the ring isomorphism between `ULift` of a ring and the ring (6.1).
- `Polynomial.integralNormalization`, `Polynomial.scaleRoots`: the reduction to monic
  polynomials (3.1).
- `SignType.sign`, `Fin.tail`: signs and projections.

### From Tau Ceti

- `TauCeti.IsSemialgebraic`, `TauCeti.isSemialgebraic_setOf_sign_eval`,
  `TauCeti.IsSemialgebraic.exists_eq_setOf_sign_eval`, `TauCeti.IsSemialgebraic.preimage_eval`
  (TauCeti/Geometry/RealAlgebraic/Semialgebraic/Basic.lean): semialgebraic sets and their
  sign-condition descriptions (Layers 2, 5, 6).
- `TauCeti.HasSemialgebraicProjections`,
  `TauCeti.isSemialgebraic_iff_definable`, `TauCeti.exists_isQF_realize_iff`
  (TauCeti/Geometry/RealAlgebraic/Semialgebraic/QuantifierElimination.lean): the projection class
  and the conditional theorems discharged by 5.2 (5.2, 5.4).
- `TauCeti.IsSemialgebraicOn` (TauCeti/Geometry/RealAlgebraic/Semialgebraic/Function.lean),
  `TauCeti.IsSemialgebraicOn.isSemialgebraic_image`
  (TauCeti/Geometry/RealAlgebraic/Semialgebraic/Image.lean): semialgebraic maps (5.4).
- `TauCeti.isSemialgebraic_fin_one_iff`, `TauCeti.OMinimalStructure.semialgebraic`
  (TauCeti/Geometry/RealAlgebraic/Semialgebraic/OMinimal.lean): semialgebraic subsets of the line
  over a real closed field and the semialgebraic o-minimal structure under the projection class
  (5.4).
- `MvPolynomial.optionEquivLeft_elim_aeval` (TauCeti/Algebra/MvPolynomial/Equiv.lean): evaluation
  through `MvPolynomial.optionEquivLeft` at a point of an algebra over the coefficient ring (4.2).
- `TauCeti.isSemialgebraic_setOf_map_eval_eq_zero`,
  `TauCeti.isSemialgebraic_setOf_natDegree_map_eval_eq`
  (TauCeti/Geometry/RealAlgebraic/Semialgebraic/RootCount.lean): vanishing and degree strata of a
  parametric family over one field (5.2).
- `TauCeti.isSemialgebraic_setOf_tarskiQuery_map_eval`
  (TauCeti/Geometry/RealAlgebraic/Semialgebraic/Thom.lean): the fixed-field form of 3.2, with
  coefficients in a real closed field (5.2; compared in 3.2).
- `TauCeti.IsSemialgebraic.closure`, `TauCeti.IsSemialgebraic.interior`,
  `TauCeti.IsSemialgebraic.frontier` (TauCeti/Geometry/RealAlgebraic/Semialgebraic/Topology.lean):
  closure, interior and frontier of semialgebraic sets over `ℝ` (compared in 5.3).
- `TauCeti.SignDetermination.sampleProduct`, `TauCeti.SignDetermination.dvd_sampleProduct`,
  `TauCeti.SignDetermination.exists_mem_signSamples_sign_eq`,
  `TauCeti.SignDetermination.fullInverse_mulVec_signSum_pos_iff`
  (TauCeti/Geometry/RealAlgebraic/SignDetermination/WholeLine.lean), `Polynomial.signSamples`
  (TauCeti/Algebra/Polynomial/RealClosed/Sampling.lean): sampling on the line (1.1, 1.2) and the
  sample-count form of realizability (compared in 1.2).
- `TauCeti.SignDetermination.fullInverse`, `Polynomial.fullInverse_mulVec_tarskiQuery`
  (TauCeti/Geometry/RealAlgebraic/SignDetermination/Moments.lean and Roots.lean),
  `Finset.signCount_pos`, `Polynomial.tarskiQuery`, `Polynomial.tarskiQuery_zero_left`,
  `Polynomial.tarskiQuery_mem_Icc_natDegree`, `Polynomial.tarskiQuery_integralNormalization`
  (TauCeti/Geometry/RealAlgebraic/SignDetermination/Defs.lean): Tarski queries and sign
  determination (1.2, 3.1, 3.2).
- `Polynomial.signedPsc`, `Polynomial.signedPsc_map_map`
  (TauCeti/RingTheory/Polynomial/Subresultant/Signed.lean),
  `Polynomial.tarskiQuery_eq_permanencesMinusVariations_signedPsc`
  (TauCeti/RingTheory/Polynomial/Subresultant/CauchyIndex.lean): Tarski queries from signed
  subresultant coefficients (3.1).
- `List.permanencesMinusVariations`, `List.permanencesMinusVariations_map_sign`
  (TauCeti/Data/List/PermanencesMinusVariations.lean): sign variations (2.3, 3.1).
- `Polynomial.reductum`, `Polynomial.map_reductum_natDegree_map_add_one`,
  `Polynomial.natDegree_reductum_natDegree_map_add_one`
  (TauCeti/RingTheory/Polynomial/Reductum.lean): truncation to the specialized degree (3.1).
- `Polynomial.sign_eval₂_C_pow_mul_scaleRoots` (TauCeti/Algebra/Polynomial/Eval/Sign.lean):
  signs after rescaling (3.1).
- `Polynomial.sign_eval_const` (TauCeti/Algebra/Polynomial/RealClosed/Sign.lean),
  `Polynomial.exists_sign_atTop`, `Polynomial.exists_sign_atBot`
  (TauCeti/Algebra/Polynomial/Eval/Infinity.lean): constant signs between roots and signs at
  infinity (1.1).
- `RingHom.strictMono_of_isRealClosed` (TauCeti/FieldTheory/RealClosure/Hom.lean): ring
  homomorphisms out of a real closed field preserve the order (2.2, 6.1, 6.3).
- `Polynomial.roots_map_of_isRealClosed` (TauCeti/Algebra/Polynomial/RealClosed/Map.lean): a ring
  homomorphism from a real closed field to a formally real domain creates no roots (compared
  in 6.1).
- `FirstOrder.Language.BoundedFormula.IsQF.exists_realize_iff_sign`,
  `FirstOrder.Language.BoundedFormula.exists_isQF_realize_iff_sign`
  (TauCeti/ModelTheory/Algebra/OrderedRing/SignCondition.lean): the translation between
  quantifier-free formulas of ordered rings and sign conditions on integer polynomials, uniform in
  the structure (5.2 and *Scope and ownership*, for the routes from [K3BlochGroups] §5.8; 5.4;
  compared in 2.1).

### From Completed/RealAlgebraicGeometry

[RealAlgebraicGeometry][rag]
Layers 1–3 and 6 produced the Tau Ceti declarations above; nothing further is taken from its
README.

[rag]: ../../Completed/RealAlgebraicGeometry/README.md
[K3BlochGroups]: ../K3BlochGroups/README.md
[SaturationAndQuantifierElimination]: ../SaturationAndQuantifierElimination/README.md
[ShimuraVarieties]: ../ShimuraVarieties/README.md
[QuadraticFormInvariantsPartII]: ../QuadraticFormInvariantsPartII/README.md
[RealSurfacePeriodIndex]: ../RealSurfacePeriodIndex/README.md
[NonnegativePolynomialsAndSumsOfSquares]: ../NonnegativePolynomialsAndSumsOfSquares/README.md
[LogicAndDefinabilityInNumberTheory]: ../LogicAndDefinabilityInNumberTheory/README.md
[PadicallyClosedFields]: ../PadicallyClosedFields/README.md
[RealAnalyticGeometry]: ../RealAnalyticGeometry/README.md
[MotivesAndAlgebraicCycles]: ../MotivesAndAlgebraicCycles/README.md
[AlgebraicTopologyPartII]: ../AlgebraicTopologyPartII/README.md
[Neuromanifolds]: ../Neuromanifolds/README.md
[AffineMorseLefschetz]: ../AffineMorseLefschetz/README.md
[RealRootCountingAndIsolation]: ../RealRootCountingAndIsolation/README.md
[PolynomialRemainderSequencesAndResultants]: ../PolynomialRemainderSequencesAndResultants/README.md

## Beyond this roadmap

- The real Nullstellensatz and the Positivstellensatz over a real closed field, which can use 6.1
  (the route of Bochnak–Coste–Roy, Theorem 4.1.4, p. 84, and Theorem 4.4.2, p. 92). The roadmap
  PositivstellensatzAndHilbertSeventeenth owns them (its Layers 2 and 3) and takes the points it
  needs from the Artin–Lang theorem of [RealSurfacePeriodIndex] §0.5a instead.
- Effective bounds on the size of the elimination: the degrees and number of polynomials in the
  description of 4.1 (Basu–Pollack–Roy, Chapter 14) are not tracked.
- Hardt triviality and the finiteness of topological types over an arbitrary real closed field.
- The real spectrum and the abstract Tarski–Seidenberg principle for constructible sets of
  `Sper A` (Bochnak–Coste–Roy, Chapter 7).

## Prior formalization

- [lean-POLY](https://github.com/bjbraams/lean-POLY), by the author of this roadmap, at commit
  ee86ee8, proves without `sorry` most of Layers 1–6 except 5.3, 6.3 and 6.4, written to its
  own statements and cited as a source, not as the specification:
  - POLY/Semialgebraic/Realizable.lean: realizability on the line and its Tarski-query form
    (1.1, 1.2).
  - POLY/Semialgebraic/Uniform.lean: the uniform predicate and its operations, with renaming of
    variables in place of substitution of integer polynomials, and the degree and sign-variation
    conditions on parametric families (2.1–2.3).
  - POLY/Semialgebraic/UniformTarskiQuery.lean: the reduction to monic polynomials, as private
    lemmas, and uniform Tarski queries (3.1, 3.2).
  - POLY/Semialgebraic/Projection.lean: uniform realizability, projection of uniform families over
    one coordinate, the integer models of coefficients, the projection theorem and the instance
    (4.1, 4.2, 5.1, 5.2).
  - POLY/Semialgebraic/UniformQE.lean: the uniform elimination of first-order formulas of ordered
    rings, transfer of sentences and formulas along ring homomorphisms of real closed fields,
    equality of the sets of true sentences and of solvable integer polynomial systems in any two
    ordered real closed fields (a first-order form of 6.1 and 6.2; the first-order statements belong
    to [K3BlochGroups] §5.8), and the two lemmas on `ULift` of 6.1 as private lemmas.
  - POLY/Semialgebraic/QuantifierElimination.lean: the corollaries of 5.4 over every ordered real
    closed field.

## References

- J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry*, Ergebnisse der Mathematik 36,
  Springer, 1998 (numbers and pages are those of this English edition): §1.4 (Theorem 1.4.2,
  p. 17), Theorem 2.2.1 (p. 26), Proposition 2.2.2 (p. 27), Proposition 4.1.1 (pp. 83–84),
  Theorem 4.1.2 (p. 84), Theorem 4.1.4 (p. 84), Theorem 4.4.2 (p. 92),
  §5.1–5.3 (Propositions 5.1.1–5.1.4, Definition 5.1.2, Remark 5.1.5, pp. 97–98; Propositions
  5.2.1 and 5.2.3, pp. 98–99; Proposition 5.3.1, p. 100).
- S. Basu, R. Pollack, M.-F. Roy, *Algorithms in Real Algebraic Geometry*, second edition,
  Springer, 2006 (numbers and pages are those of the printed second edition): Corollary 2.73
  (p. 66), Lemma 2.75 (p. 67), Theorem 2.76 (pp. 68–69),
  Theorems 2.80–2.81 (p. 70), Proposition 2.83 (p. 71), §2.5.3 with Proposition 2.87 and
  Exercise 2.16 (p. 72), Propositions 2.88–2.90 (p. 73).
- D. Marker, *Model Theory: An Introduction*, Graduate Texts in Mathematics 217, Springer, 2002:
  Theorem 3.3.15 (p. 97), Corollaries 3.3.18–3.3.19 (p. 98).
- C. Cohen, A. Mahboubi, Formal proofs in real algebraic geometry: from ordered fields to
  quantifier elimination, *Logical Methods in Computer Science* 8 (1:02), 2012, open access
  ([journal][cm-lmcs]; also arXiv:1201.3731; pages are those of the journal version): §5.2
  (pp. 22–23), §6.2.1 (p. 31).

Open-access accounts, secondary to the books above, for readers without them:

- D. Marker, Introduction to model theory, in *Model Theory, Algebra, and Geometry*, MSRI
  Publications 39, Cambridge University Press, 2000, pp. 15–35 ([SLMath library][marker-msri]):
  p. 21 (projections over a real closed field, stated; closures over `ℝ`, by a definability
  argument that Theorem 3.5 makes valid over every real closed field; 5.2, 5.3), Theorem 3.5
  (p. 24, quantifier elimination for real closed ordered fields; 4.2), Corollary 3.6 (p. 25,
  completeness; 6.2), Corollary 3.7 (p. 25, definable subsets of the line; 5.4), §4 (pp. 25–26,
  model completeness: an inclusion of real closed fields is elementary; 6.1).
  These are the first-order forms whose polynomial forms are targets here.
- S. Basu, Algorithms in real algebraic geometry: a survey, [arXiv:1409.1534v1][basu-survey],
  2014: §2.1 with Theorem 2.1 (p. 5), the Tarski–Seidenberg theorem over a real closed field, and
  an overview of the algorithmic proofs and of effective quantifier elimination (4.1; *Beyond this
  roadmap*).

[cm-lmcs]: https://lmcs.episciences.org/844
[marker-msri]: https://library.slmath.org/books/Book39/files/marker.pdf
[basu-survey]: https://arxiv.org/abs/1409.1534
