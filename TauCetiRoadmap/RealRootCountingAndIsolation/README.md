# Roadmap: real root counting and isolation

**Summary.** This roadmap counts and isolates the real roots of a univariate polynomial by sign
variations and by quadratic forms. An ordered field is real closed exactly when it has the
intermediate value property for polynomials, and a field is real closed exactly when it is a
maximal real field. Over a real closed field `R`, Descartes' rule of signs is exact up to an even
number: `Var(f)` is the number of positive roots of `f`, counted with multiplicity, plus a
nonnegative even number, and the parity of the number of positive roots is read off the signs of
the lowest and the leading coefficient; over every ordered domain, `Var(f)` is the number of
positive roots when `f` has `deg f` roots. The Budan–Fourier theorem bounds the number of roots
in `(a, b]` by the loss of sign variations of the Fourier sequence `f, f′, …, f⁽ⁿ⁾` between `a`
and `b`; the bound holds over every ordered field, with equality when `f` has `deg f` roots in
it, and over a real closed field the difference is even, also on half-lines.

Hermite's matrix `Her(f, g)`, the matrix of traces of multiplication by `g Xʲ⁺ᵏ` on `K[X]/(f)`,
has the entries `∑ g(α) αʲ⁺ᵏ` over the roots of `f` in an algebraically closed extension, and its
rank is the number of distinct roots there at which `g` does not vanish, in characteristic `0` or
above `deg f`; over a real closed field its inertia counts the
real roots of `f` by the sign of `g` and the pairs of complex conjugate roots, its signature is
the Tarski query `TaQ(g, f)`, and the case `g = 1` decides whether all roots are real and whether
they are distinct and real. The Bézout matrix of `f` and `f′ g % f` is Hermite's matrix congruent
by the Hankel matrix of the coefficients of `f`. On an interval `[a, b]` the number `V_{a,b}(f)`
of sign variations of `(1 + y)ⁿ f((a + by)/(1 + y))`, the variations of the Bernstein
coefficients of `f`, bounds the number of roots in `(a, b)`, with even difference over a real
closed field. The theorem of three circles gives `V_{a,b}(f) = 0` when no root lies in the disc on
the diameter `[a, b]`, and `V_{a,b}(f) = 1` when `f` is squarefree, `f(a) f(b) ≠ 0` and exactly
one root lies in the two circumscribed discs, so bisection terminates for squarefree polynomials
over every archimedean ordered field. Vincent's theorem gives the same for the transforms by the
convergents of a simple continued fraction with partial denominators at least `1`.

The roadmap rests on Mathlib's real closed fields, sign variations with Descartes' inequality,
signatures of quadratic forms, matrix rank, traces, the Bernstein polynomials and continued
fractions, and on Tau Ceti's sign variations of lists of polynomials at points, at infinity and
to either side of a point, one-sided signs, the intermediate value theorem over real closed
fields, the algebraic closure `R[i]`, the existence of real closures, the characteristic roots
of a polynomial in a matrix and the Tarski query. It
takes the Bézout matrix from [HypergeometricMotives] §3.8, names the uniqueness of real closures
of [QuadraticFormInvariantsPartII] §6.0, and places Hermite's univariate form next to the trace
formula and the multivariate trace form of [ZeroDimensionalIdeals] §2.3 and §3.

Layer 1 treats real closed fields. Layer 2 proves Descartes' rule and uses it to compute
matrix signatures. Layer 3 proves the Budan–Fourier theorem, and Layer 4 treats Hermite's
quadratic form. Layer 5 develops Möbius transforms and Bernstein coefficients, Layer 6
proves the theorem of three circles and termination of bisection, and Layer 7 proves
Vincent's theorem.

## Conventions

- **Fields and orders.** An ordered field is a field with `LinearOrder` and `IsStrictOrderedRing`;
  a real closed field adds Mathlib's `IsRealClosed`. `K` is an ordered field where the statement
  needs no more, and `R` is real closed. Archimedean means Mathlib's `Archimedean`.
- **Polynomials.** Degrees are `natDegree`, so the zero polynomial has degree `0`; roots are
  `Polynomial.roots`, counted with multiplicity, with `roots 0 = 0`. Every count of roots in a
  set is a `countP` of the roots multiset, so it counts multiplicity; counts of distinct roots
  use `Multiset.toFinset`.
- **Complex roots.** For a real closed `R`, `R[i]` is Mathlib's `QuadraticAlgebra R (-1) 0` with
  real part `QuadraticAlgebra.re` and imaginary part `QuadraticAlgebra.im`; Tau Ceti's
  `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra` makes it algebraically closed, and the
  complex roots of `f` are the roots of its image there.
- **Sign variations.** `Var` of a list is Mathlib's `List.signVariations` (zeros deleted), and
  `Var(f)` is `Polynomial.signVariations`, the variations of `Polynomial.coeffList`. The
  variations of a list of polynomials at a point, at `+∞`, at `−∞`, immediately to the right and
  immediately to the left of a point are Tau Ceti's `TauCeti.Sturm.signVariationsAt`,
  `TauCeti.Sturm.signVariationsAtTop`, `TauCeti.Sturm.signVariationsAtBot`,
  `TauCeti.Sturm.signVariationsRight` and `TauCeti.Sturm.signVariationsLeft`.
- **Quadratic forms.** A symmetric matrix `M` defines `Matrix.toQuadraticForm'`; its positive and
  negative indices of inertia are Mathlib's `sigPos` and `sigNeg`, and its signature is their
  difference in `ℤ`. The Tarski query is Tau Ceti's `Polynomial.tarskiQuery`,
  `TaQ(g, f) = ∑ sign g(x)` over the distinct roots `x` of `f` in `R`.
- **Bézout matrix.** `bezout` is the definition of [HypergeometricMotives] §3.8, the coefficient
  matrix of `(f(X) g(Y) − f(Y) g(X))/(X − Y)`, of which `Suggested.lean` carries a verbatim copy;
  it agrees with Basu–Pollack–Roy's Bezoutian (Notation 9.3, p. 326).
- **Continued fractions.** A simple continued fraction is Mathlib's `SimpContFract` over the
  field, with head `h = a₀` and partial denominators `a₁, a₂, …`; the numerators `pₘ`,
  denominators `qₘ` and convergents `pₘ/qₘ` are `GenContFract.nums`, `GenContFract.dens` and
  `GenContFract.convs`, with `p₀ = h` and `q₀ = 1`. A terminated continued fraction keeps its last
  convergent.
- **Junk values.** Division by `0` gives `0`. `bernsteinBasis n a a i = 0` for `n ≥ 1`. The
  Möbius transform uses `natDegree f`, so the transform of `0` is `0`.

## Layer 1: real closed fields

### 1.1 The intermediate value property

*Needs:* Mathlib `IsRealClosed`, `IsRealClosed.of_linearOrderedField`,
`IsRealClosed.nonneg_iff_isSquare`; Tau Ceti `Polynomial.exists_root_Ioo_of_mul_neg`.

An ordered field has the *intermediate value property for polynomials* if every polynomial `f`
with `f(a) f(b) < 0`, `a < b`, has a root in `(a, b)`.

- **The characterization** (`isRealClosed_iff_forall_exists_isRoot_Ioo`): an ordered field is
  real closed if and only if it has the intermediate value property for polynomials
  (Basu–Pollack–Roy, Theorem 2.11, a ⇔ c, p. 34).

Prose target: a real closed field has exactly one ordering, whose nonnegative elements are the
squares; this is Mathlib's `IsRealClosed.nonneg_iff_isSquare` for every compatible order.

*Proof route.* The forward direction is Tau Ceti's `Polynomial.exists_root_Ioo_of_mul_neg`. For
the converse, `x² − c` changes sign on `[0, c + 1]` for `c > 0`, and an odd-degree polynomial
changes sign on `[−M, M]` for `M` larger than one plus the sum of the absolute values of its
coefficients divided by the leading one; `IsRealClosed.of_linearOrderedField` concludes
(Basu–Pollack–Roy, proof of Theorem 2.11, pp. 37–39).

**Checks.**
- Over `ℝ` the root of `x² − 2` in `(0, 2)` is `√2`.
- Over `ℝ` the odd-degree `x³ − 2` has the root `∛2`, which is not rational.
- Negative control: `ℚ` fails the property, since `x² − 2` takes the values `−2` and `2` at `0`
  and `2` and has no rational root.

### 1.2 Maximal real fields

*Needs:* Mathlib `IsSemireal`, `IsRealClosed.of_linearOrderedField`; Tau Ceti
`IsSemireal.exists_linearOrder`, `AdjoinRoot.exists_linearOrder`,
`Polynomial.natDegree_le_two_of_irreducible`.

- **Artin–Schreier** (`isRealClosed_iff_isSemireal_and_maximal`): a field `R` is real closed if
  and only if `−1` is not a sum of squares in `R` and every algebraic extension `L` of `R` in the
  same universe in which `−1` is not a sum of squares is `R` itself (Basu–Pollack–Roy,
  Theorem 2.11, a ⇔ d, p. 34; Bochnak–Coste–Roy, Definition 1.2.1 and Theorem 1.2.2, p. 9;
  Prestel–Delzell, Definition 1.2.8, p. 14, and Theorem 1.2.10, pp. 14–15).

*Proof route.* Forward: an algebraic element of `L` has a minimal polynomial of degree at most
`2` by `Polynomial.natDegree_le_two_of_irreducible`, and a degree-`2` one has a root `β` with
`β² = −d²`, `d ≠ 0`, which makes `−1` a square in `L`. Backward: by
`IsSemireal.exists_linearOrder`, `R` is ordered. If `c > 0` is not a square, `R(√c)` is a proper
algebraic extension in which `−1` is not a sum of squares: `−1 = ∑ (xᵢ + yᵢ√c)²` gives
`−1 = ∑ xᵢ² + c ∑ yᵢ²`, whose right side is nonnegative. An irreducible polynomial of odd degree
greater than `1` gives the proper ordered extension of `AdjoinRoot.exists_linearOrder`. Maximality
excludes both, and `IsRealClosed.of_linearOrderedField` concludes. Tau Ceti has the neighbouring
statements `TauCeti.RealClosure.OrderedIntermediateField.isRealClosed_of_isMax` (a maximal ordered
intermediate field of an algebraically closed field is real closed) and
`TauCeti.RealClosure.isRealClosed_iff_isAlgClosed_adjoinRoot`.

**Checks.**
- `ℝ` is maximal real: its only proper algebraic extension `ℂ` has `−1 = i²`.
- `ℚ` is real and not maximal: `ℚ(√2)` is a proper real algebraic extension.
- Negative control: `ℚ(i)` is not real, as `−1 = i²`; and `ℂ` is maximal among algebraic
  extensions but not real, so both conditions are needed.

### Dependencies

Mathlib's real closed and semireal fields; Tau Ceti's intermediate value theorem, orders on
semireal fields and odd extensions, and the algebraic closure `R[i]`.

## Layer 2: Descartes' rule of signs

### 2.1 Parity of sign variations

*Needs:* Mathlib `List.signVariations`; Tau Ceti `List.firstSign`, `List.lastSign`,
`List.signVariations_append`.

- **Parity** (`even_signVariations_iff_firstSign_eq_lastSign`): `Var(l)` is even if and only if
  the first and last nonzero entries of `l` have the same sign, both signs being `0` for a list
  without nonzero entries.

*Proof route.* Induction on the list after deleting zeros: each variation flips the running sign.

**Checks.**
- `[−2, 0, 3, −1]`: `Var = 2`, first and last signs `−`.
- `[0, 0]`: `Var = 0`, both signs `0`.
- `[1, −1, 2]`: `Var = 2`, first and last signs `+`.
- Negative control: `[1, 0, −2]` has `Var = 1`, first sign `+` and last sign `−`.

### 2.2 Over an ordered domain

*Needs:* Mathlib `Polynomial.signVariations`, `Polynomial.signVariations_eq_eraseLead_add_ite`,
`Polynomial.roots_countP_pos_le_signVariations`, `Polynomial.natTrailingDegree`.

- **Reflection bound** (`signVariations_add_signVariations_comp_neg_X_add_natTrailingDegree_le`):
  `Var(f(x)) + Var(f(−x)) + ord₀ f ≤ deg f`, with `ord₀ f` the multiplicity of the root `0`
  (Mignotte, Chapter 5, §4, subsection 4, pp. 198–199, for `f(0) ≠ 0`).
- **Equality for split polynomials** (`signVariations_eq_countP_pos_of_card_roots_eq_natDegree`):
  if `f` has `deg f` roots counted with multiplicity, then `Var(f)` is the number of positive
  roots (Mignotte, Proposition 5.7, p. 199, for real polynomials all of whose roots are real and
  nonzero).

*Proof route.* For the bound, induct on the number of nonzero coefficients, removing the leading
term (Mathlib's `Polynomial.signVariations_eq_eraseLead_add_ite`). Let `aᵢ` and `aⱼ`, `i < j`, be
the two highest nonzero coefficients. In `f(−x)` they become `(−1)ⁱ aᵢ` and `(−1)ʲ aⱼ`, so the
pair carries a variation in exactly one of `f(x)`, `f(−x)` when `j − i` is odd, and in both or in
neither when `j − i` is even: it contributes at most `j − i`. The gaps between consecutive
nonzero coefficients sum to `deg f − ord₀ f`. Mignotte, pp. 198–199, inducts on the number of
zero coefficients instead. For the equality, the roots split into positive, zero and negative
ones, and `Polynomial.roots_countP_pos_le_signVariations` applied to `f(x)` and `f(−x)` meets the
bound.

**Checks.**
- `x³ − x`: `Var(f(x)) = Var(f(−x)) = 1` and `ord₀ f = 1`, with equality `1 + 1 + 1 = 3`.
- `x² + 1`: `Var(f(x)) = Var(f(−x)) = 0`, and the bound `0 ≤ 2` is strict.
- `x(x − 1)²(x + 2) = x⁴ − 3x² + 2x` is split, with `Var = 2` and the positive root `1` twice.
- `f = 0` and constants: all terms are `0`.
- Negative control: `(x − 1)(x² + 1) = x³ − x² + x − 1` is not split, and `Var = 3` while it
  has one positive root.

### 2.3 Over a real closed field

*Needs:* 2.1; Mathlib `Polynomial.roots_countP_pos_le_signVariations`; Tau Ceti
`Polynomial.exists_root_Ioo_of_mul_neg`,
`Polynomial.sign_eval_eq_neg_sign_eval_iff_odd_rootMultiplicity`.

- **Parity of the positive roots** (`even_countP_pos_roots_iff`): for `f ≠ 0`, the number of
  positive roots is even exactly when the lowest nonzero coefficient and the leading coefficient
  have the same sign.
- **Descartes' rule** (`exists_signVariations_eq_countP_pos_add_two_mul`): `Var(f)` is the number
  of positive roots plus a nonnegative even number (Basu–Pollack–Roy, Theorem 2.33, p. 44;
  Mignotte, Theorem 5.5, p. 197).

Prose targets: `Var(f) = 0` implies no positive root, and `Var(f) = 1` implies exactly one
positive root, which is simple; both follow from `exists_signVariations_eq_countP_pos_add_two_mul`
with Mathlib's `Polynomial.roots_countP_pos_le_signVariations`.

*Proof route.* Divide by `X^{ord₀ f}`; the sign of `f` near `0⁺` is that of the lowest
coefficient and near `+∞` that of the leading one, and the sign changes at the roots of odd
multiplicity, by `Polynomial.sign_eval_eq_neg_sign_eval_iff_odd_rootMultiplicity`, give the parity
of the positive roots; 2.1 gives that of `Var(f)`, and Mathlib's inequality finishes.

**Checks.**
- `x³ − 3x + 1`: `Var = 2` and two positive roots; lowest and leading coefficients `1, 1`.
- `x³ − x − 1`: `Var = 1` and one positive root; lowest and leading coefficients `−1, 1`.
- `−x³ + 2x²`: one positive root, `2`; lowest nonzero and leading coefficients `2, −1`.
- `x² − x + 1`: `Var = 2` and no positive root.
- `f = 0`: `Var = 0` and `roots 0 = 0`; the parity statement assumes `f ≠ 0`.
- Negative control: over `ℚ`, `x² − 2` has `Var = 1` and no positive rational root, so the parity
  needs a real closed field.

### 2.4 Matrix signatures through Descartes

For a symmetric `N × N` matrix `H` over an ordered field `K`, put
`p = Matrix.charpoly H = det(X • 1 − H)`. Prove that over any real closed field `R` extending
the given order on `K`, the positive and negative indices of the quadratic form of the mapped
matrix are respectively `Var(p(X))` and `Var(p(−X))`, and the nullity is
`p.natTrailingDegree`. These formulas include `N = 0`. In particular all three indices are
independent of the choice of ordered real closed extension.

Prove orthogonal diagonalization over `R` as part of this target. For a nonempty symmetric
matrix, take an eigenvector over `R[i]` using algebraic closedness. The identity
`v* H v = λ (v* v)`, where `v*` is conjugate transpose, shows `λ ∈ R`: the left side is fixed
by conjugation and `v* v` is a strictly positive sum of norms. A real or imaginary part of
`v` gives a nonzero real eigenvector. Normalize it by a positive square root, extend it to an
orthonormal basis by Gram–Schmidt, and induct on its invariant orthogonal complement. The
diagonalization splits the characteristic polynomial and gives its inertia by the weighted
sum of squares law. Apply Tau Ceti's
`Polynomial.signVariations_eq_countP_pos_of_card_roots_eq_natDegree` to the split polynomial
and its reflection. The order-preserving embedding preserves the signs of all coefficients,
including zeros.

Give an executable implementation over `K` using exact field operations and decidable
comparisons. Compute the descending list of coefficients `c₀, …, c_N` from `c₀ = 1` and
`k c_k = −∑_{i=1}^k c_(k−i) tr(H^i)` for `1 ≤ k ≤ N`. Identify this recurrence with Tau Ceti's
`Matrix.mul_coeff_charpolyRev_eq_neg_sum`, using that the nonzero integer `k` is invertible
in `K`. Form the reflected coefficient list by multiplying the
entry of degree `j` by `(−1)^j`. Compute variations by ignoring zeros and count the trailing
zeros in the original list. Prove agreement with the formulas above. This is the ordered-field
implementation of Basu–Pollack–Roy, Algorithm 8.18 (signature through Descartes).

*Needs:* Mathlib `Matrix.charpoly`, `Matrix.trace`, `Matrix.toQuadraticForm'`,
`QuadraticForm.sigPos_of_equiv_weightedSumSquares`,
`QuadraticForm.sigNeg_of_equiv_weightedSumSquares`; Tau Ceti
`TauCeti.RealClosure.isAlgClosed_quadraticAlgebra`, `TauCeti.RealClosure.exists_realClosure`,
`Matrix.mul_coeff_charpolyRev_eq_neg_sum`,
`Polynomial.signVariations_eq_countP_pos_of_card_roots_eq_natDegree`.

**Checks.**

- `[[0, 1], [1, 0]]` has polynomial `X² − 1` and indices `(1, 1, 0)`.
- `diag(2, −1, 0, 0)` has polynomial `X⁴ − X³ − 2X²` and indices `(1, 1, 2)`.
- The empty matrix has coefficient list `[1]` and indices `(0, 0, 0)`.

### Dependencies

Mathlib's sign variations and Descartes' inequality; Tau Ceti's first and last signs, the
intermediate value theorem, signs at roots and ordered real closures.

## Layer 3: the Budan–Fourier theorem

### 3.1 The Fourier sequence

*Needs:* Tau Ceti `TauCeti.Sturm.signVariationsAt`, `TauCeti.Sturm.signVariationsAtTop`,
`TauCeti.Sturm.signVariationsAtBot`.

**Definition** (`fourierSequence`): `Der(f) = [f, f′, …, f⁽ⁿ⁾]`, `n = deg f` (Basu–Pollack–Roy,
Notation 2.34, p. 44).

- `fourierSequence_eq_cons`: `Der(f) = f :: Der(f′)` for `deg f ≥ 1` (proved in
  `Suggested.lean`).
- `signVariationsAt_fourierSequence_zero`: the variations of `Der(f)` at `0` are `Var(f)`
  (Basu–Pollack–Roy, proof of Theorem 2.33, p. 45).
- `signVariationsAtTop_fourierSequence`: no variation at `+∞` (ibid.).
- `signVariationsAtBot_fourierSequence`: `deg f` variations at `−∞`.

*Proof route.* `f⁽ⁱ⁾(0) = i! aᵢ`; the leading coefficients of `Der(f)` all have the sign of
`lc f`, and at `−∞` the signs alternate.

**Checks.**
- `Der(x² − x + 1) = [x² − x + 1, 2x − 1, 2]`, with `Var` equal to `2` at `0` and `0` at `1`.
- A constant `c` has `Der(c) = [c]`, and `Der(0) = [0]` with no variation anywhere.
- `Der(x³ − 2x + 1) = [x³ − 2x + 1, 3x² − 2, 6x, 6]` has `3` variations at `−∞`, none at `+∞`
  and `2 = Var(x³ − 2x + 1)` at `0`.
- Negative control: `x² − x + 1` loses two variations on `(0, 1]` with no root there
  (Basu–Pollack–Roy, Example 2.37, p. 47), so the count of 3.3 is not an equality in general.

### 3.2 One-sided variations

*Needs:* 3.1; Tau Ceti `TauCeti.Sturm.signVariationsRight`, `TauCeti.Sturm.signVariationsLeft`,
`Polynomial.derivSignRight`, `Polynomial.derivSignLeft`.

- `signVariationsRight_fourierSequence`: immediately right of `c` the variations of `Der(f)` are
  those at `c` (Basu–Pollack–Roy, Lemma 2.36 b), p. 45).
- `exists_signVariationsLeft_fourierSequence`: immediately left of `c` they exceed those at `c` by
  the multiplicity of `c` plus a nonnegative even number (Basu–Pollack–Roy, Lemma 2.36 a), p. 45).

*Proof route.* Both one-sided signs of `f⁽ⁱ⁾` are those of its first nonzero derivative at `c`
(Tau Ceti's `Polynomial.derivSignRight`, `Polynomial.derivSignLeft`); a zero block of length `k`
in `Der(f)(c)` contributes `k` or `k + 1` variations on the left, of the parity that keeps the
total difference even.

**Checks.**
- `(x − 1)²(x + 1)` at `1`: `Der(f)(1) = [0, 0, 4, 6]`, with `Var` left `2`, at `1` and right `0`;
  the multiplicity is `2` and the even part `0`.
- `x³ − 3x` at `1`: `Der(f)(1) = [−2, 0, 6, 6]`, with `Var` left, at `1` and right all `1`.
- `x² + 1` at `0`: `Var` left `2`, at `0` equal to `0`, multiplicity `0`, so the even part is `2`.
- `f = 0`: `Der(0) = [0]` with no variation on either side.

### 3.3 Over a real closed field

*Needs:* 3.1, 3.2; Tau Ceti `TauCeti.Sturm.signVariationsAt_const`,
`TauCeti.Sturm.exists_signVariationsRight`, `TauCeti.Sturm.exists_signVariationsLeft`.

- **Budan–Fourier** (`budan_fourier`): for `a ≤ b`, `Var(Der f; a) − Var(Der f; b)` is the number
  of roots in `(a, b]` plus a nonnegative even number (Basu–Pollack–Roy, Theorem 2.35, p. 45;
  Mignotte, Theorem 5.4, p. 196, for `f(a) f(b) ≠ 0`).
- **On half-lines** (`budan_fourier_atTop`, `budan_fourier_atBot`): `Var(Der f; a)` is the number
  of roots in `(a, +∞)` plus a nonnegative even number, the variations at `+∞` being `0` by 3.1;
  and `Var(Der f; −∞) − Var(Der f; b)` is the number of roots in `(−∞, b]` plus a nonnegative even
  number (Basu–Pollack–Roy, Theorem 2.35, p. 45, with infinite ends).

Prose targets: on the whole line, `deg f` minus the number of real roots is even, from
`budan_fourier_atBot` and `signVariationsAtBot_fourierSequence`; a loss of `0` or `1` variations
is the number of roots in `(a, b]`.

Remark. At `a = 0`, `budan_fourier_atTop` with `signVariationsAt_fourierSequence_zero` is
Descartes' rule of 2.3.

*Proof route.* On an interval without roots of the polynomials in `Der(f)` the variations are
constant (`TauCeti.Sturm.signVariationsAt_const`, which rests on the intermediate value theorem
over a real closed field). Near a root `c` of one of them the variations are the one-sided ones
(`TauCeti.Sturm.exists_signVariationsRight`, `TauCeti.Sturm.exists_signVariationsLeft`), and 3.2
gives the jump at `c`; induct on the number of such roots in `(a, b]`. The sources have
`a < b`; for `a = b` the interval `(a, a]` is empty and both sides agree with `k = 0`, here and
in 3.4.

**Checks.**
- `(x − 1)²(x + 2)` loses `2` variations on `(0, 1]` and `3` on `(−3, 1]`, the root counts.
- `x³ − 3x + 1` has `1` variation at `1` and one root in `(1, +∞)`; it has `3` variations at `−∞`
  and `1` at `1`, with two roots in `(−∞, 1]`.
- `(x − 1)(x² + 1)` has `3` variations at `0` and one root in `(0, +∞)`: the even part is `2`.
- `a = b`: the interval `(a, a]` is empty and the loss is `0`.
- `f = 0`: no variation and no root on any interval, as `roots 0 = 0`.
- Negative control: over `ℚ`, `x² − 2` loses `1` variation on `(0, 2]` with no rational root, so
  the parity needs a real closed field.

### 3.4 Over an ordered field

*Needs:* 3.1, 3.3; Tau Ceti `TauCeti.RealClosure.exists_realClosure`.

- **Budan–Fourier inequality** (`countP_roots_Ioc_add_signVariationsAt_le`): over every ordered
  field and for `a ≤ b`, the number of roots in `(a, b]` is at most the loss of variations.
- **On half-lines** (`countP_roots_Ioi_le_signVariationsAt`,
  `countP_roots_Iic_add_signVariationsAt_le`): the number of roots in `(a, +∞)` is at most
  `Var(Der f; a)`, and the number of roots in `(−∞, b]` is at most
  `Var(Der f; −∞) − Var(Der f; b)`.
- **Equality for split polynomials**
  (`signVariationsAt_fourierSequence_eq_of_card_roots_eq_natDegree`): if `f` has `deg f` roots
  in `K` and `a ≤ b`, the loss on `(a, b]` is the number of roots there (Basu–Pollack–Roy,
  Remark 2.38, p. 47).

Prose target: for split `f` the half-line counts are exact as well, from the inequalities and
`signVariationsAtBot_fourierSequence`.

*Proof route.* Tau Ceti's `TauCeti.RealClosure.exists_realClosure` gives a real closed field with
a strictly monotone embedding of `K`. The embedding is injective, so it commutes with the Fourier
sequence, and it keeps the sign of every value, hence the variations at `a`, at `b` and at `±∞`;
the roots of `f` in `K` remain roots with at least their multiplicity, and 3.3 gives the
inequalities. For split `f` the inequalities on `(−∞, a]`, `(a, b]` and `(b, +∞)` sum to `deg f`,
which is the total loss by 3.1.

**Checks.**
- Over `ℚ`, `(x − 1)(x − 2)(x + 3)` is split and loses `2` variations on `(0, 2]`, where it has
  the roots `1` and `2`; it has `2` variations at `0` and two roots in `(0, +∞)`.
- Over `ℚ`, `x² − 2` loses `1` variation on `(0, 2]`, at least the rational count `0`.
- Negative control: `x² + 1` is not split, and loses `2` variations on `(−1, 1]` with no root.

### Dependencies

Tau Ceti's sign variations of polynomial lists and one-sided signs, the intermediate value
theorem and the existence of real closures.

## Layer 4: Hermite's quadratic form

### 4.1 Hermite's matrix and the Horner matrix

*Needs:* Mathlib `Algebra.trace`, `Algebra.trace_eq_matrix_trace`, `Algebra.leftMulMatrix`,
`AdjoinRoot.powerBasis`, `charpoly_leftMulMatrix`, `AdjoinRoot.minpoly_root`,
`Matrix.trace_eq_sum_roots_charpoly`, `Polynomial.divX`; Tau Ceti
`Matrix.det_aeval_eq_prod_roots_charpoly`, `Polynomial.coeff_iterate_divX`.

**Definition** (`hermiteMatrix`): `Her(f, g)` is the `n × n` matrix, `n = deg f`, of traces over
`K` of multiplication by `g Xʲ⁺ᵏ` on `K[X]/(f)` (Basu–Pollack–Roy, §4.3.2, p. 127, and
Proposition 4.53, p. 128).

**Definition** (`hornerMatrix`): the Hankel matrix `(f_{i+a+1})_{i,a<n}`, whose column `a`
holds the coefficients of the Horner polynomial `Hor_{n−1−a}(f)` (Basu–Pollack–Roy, §9.2.1,
p. 334). In the vocabulary of the libraries that polynomial is `Polynomial.divX^[a + 1] f`, by
Tau Ceti's `Polynomial.coeff_iterate_divX`.

- **Entries as power sums** (`algebraMap_hermiteMatrix_apply`): for an algebraically closed
  extension `L` of `K`, the image in `L` of the `(j, k)` entry of `Her(f, g)` is `∑ g(α) αʲ⁺ᵏ`
  over the roots `α` of `f` in `L`, counted with multiplicity, that is `∑ μ(α) g(α) αʲ⁺ᵏ` over
  the distinct roots, with `μ(α)` the multiplicity (Basu–Pollack–Roy, Propositions 4.53–4.55,
  pp. 128–130, for monic `f` over a subfield of a real closed field).
- **Determinant of the Horner matrix** (`det_hornerMatrix`): `det H = (−1)^{n(n−1)/2} lc(f)ⁿ` for
  `H = hornerMatrix f`, `n = deg f`.

*Proof route.* For `deg f = 0` the matrix is empty. Otherwise `K[X]/(f)` has the power basis
`AdjoinRoot.powerBasis`; let `A` be the matrix of multiplication by the root in it
(`Algebra.leftMulMatrix`). The trace of multiplication by `h` is the trace of the matrix `h(A)`
(`Algebra.trace_eq_matrix_trace`), and the characteristic polynomial of `A` is the minimal
polynomial `f/lc(f)` of the root (`charpoly_leftMulMatrix`, `AdjoinRoot.minpoly_root`). Let `B`
be the image of `A` over `L`: its characteristic polynomial is the image of `f/lc(f)`, whose
roots are those of `f` in `L`, and the image of the trace of `h(A)` is the trace of `h(B)`. The
remaining step is a prose target: the trace of `h(B)` is `∑ h(λ)` over the characteristic roots
`λ` of `B`, with multiplicity. For each `t ∈ L`, Tau Ceti's
`Matrix.det_aeval_eq_prod_roots_charpoly` applied to the polynomial `t − h` gives
`det(t − h(B)) = ∏ (t − h(λ))`, so the characteristic polynomial of `h(B)` and `∏ (X − h(λ))`
agree at every point of the infinite field `L` and are equal; Mathlib's
`Matrix.trace_eq_sum_roots_charpoly` then gives the trace. The case `h = g Xʲ⁺ᵏ` is the formula.
The route differs from that of Basu–Pollack–Roy, who split `K[X]/(f)` by the Chinese remainder
theorem (Proposition 4.54, p. 129). [ZeroDimensionalIdeals] §2.3 is the neighbouring statement in
several variables; *Scope* says how the two differ.

For the determinant, `H` vanishes below its antidiagonal, which carries `lc(f)`: reversing the
order of the columns gives a triangular matrix with `lc(f)` on the diagonal, and the reversal of
`n` columns has sign `(−1)^{n(n−1)/2}`.

**Checks.**
- `Her(x² + 1, 1) = [[2, 0], [0, −2]]`, the power sums `2, 0, −2` of `±i`.
- `Her((x − 1)², 1) = [[2, 2], [2, 2]]`, of rank `1`.
- `Her(x³ − x, 1) = [[3, 0, 2], [0, 2, 0], [2, 0, 2]]`, positive definite.
- `Her(x² − 2, x) = [[0, 4], [4, 0]]`, the sums `0, 4, 0` of `αᵐ⁺¹` over `±√2`.
- `Her(2x² − 3x + 1, x² + 1) = [[13/4, 21/8], [21/8, 37/16]]`, the sums of `(α² + 1) αᵐ` over the
  roots `1` and `1/2`: the matrix depends on `f` only through the ideal `(f)`.
- Negative control: the roots are those in an algebraically closed extension, not those in `K`:
  `x² − 2` has no rational root and `Her(x² − 2, 1) = [[2, 0], [0, 4]]` over `ℚ`.
- `hornerMatrix (2x³ − x + 5) = [[−1, 0, 2], [0, 2, 0], [2, 0, 0]]`, of determinant
  `−8 = (−1)³ · 2³`.
- `hornerMatrix (x² − 1) = [[0, 1], [1, 0]]`, of determinant `−1`, and
  `hornerMatrix (3x + 4) = [[3]]`.
- The Horner matrix of a constant is the empty matrix, of determinant `1`, and the constant
  coefficient never enters: `x³` and `x³ + 7` have the same Horner matrix, with `1` on the
  antidiagonal.
- Negative control for the sign: degree `2` gives `−lc(f)²` (`−1` for `x² − 1`), which excludes
  the sign `(−1)ⁿ`, and degree `3` gives `−lc(f)³` (`−8` for `2x³ − x + 5`), which excludes
  `(−1)ⁿ⁻¹`; the Horner matrix of `x⁴` has determinant `1 = (−1)⁶`.
- Negative control: the unshifted Hankel matrix `(f_{i+a})` is a different matrix: for
  `2x² − 3x + 1` it is `[[1, −3], [−3, 2]]`, of determinant `−7`, while
  `hornerMatrix (2x² − 3x + 1) = [[−3, 2], [2, 0]]` has determinant `−4 = −2²`.

### 4.2 Rank

*Needs:* 4.1; Mathlib `Matrix.rank`, `Matrix.vandermonde`, `Matrix.det_vandermonde_ne_zero_iff`;
Tau Ceti `Matrix.rank_map`.

- **Hermite's theorem, rank** (`rank_hermiteMatrix`): if `char K = 0` or `deg f < char K`, the
  rank of `Her(f, g)` is the number of distinct roots `α` of `f` in an algebraically closed
  extension with `g(α) ≠ 0` (Basu–Pollack–Roy, Theorem 4.57, p. 130, over a real closed field).

*Proof route.* Let `α₁, …, α_r` be the distinct roots of `f` in `L`, `V` the `r × n` matrix
`(αᵢʲ)` and `D` the diagonal matrix with entries `μ(αᵢ) g(αᵢ)`. By
`algebraMap_hermiteMatrix_apply` the image of `Her(f, g)` in `L` is `Vᵀ D V`. Since `r ≤ n` and
the `αᵢ` are distinct, the first `r` columns of `V` form a Vandermonde matrix, invertible by
`Matrix.det_vandermonde_ne_zero_iff`, so `V` is surjective and `Vᵀ` injective, and the rank of
`Vᵀ D V` is the rank of `D`, the number of `i` with `μ(αᵢ) g(αᵢ) ≠ 0` in `L`. As
`1 ≤ μ(αᵢ) ≤ deg f`, the hypothesis on the characteristic makes every `μ(αᵢ)` nonzero in `L`, and
the rank of a matrix does not change under a field extension (Tau Ceti's `Matrix.rank_map`). The
same argument gives, in every characteristic `p`, the number of distinct roots `α` with
`g(α) ≠ 0` whose multiplicity is not divisible by `p`. The cited theorem is the case of a real
closed field; the entry formula of 4.1 and this route do not use characteristic `0`.

**Checks.**
- `(x − 1)(x + 2)(x² + 1)`: rank `4` for `g = 1` and `g = x`, rank `3` for `g = x − 1`.
- In characteristic `3`, `x² + x` (degree `2 < 3`) has `Her = [[2, 2], [2, 1]]` of rank `2`, the
  two roots `0, −1`.
- In characteristic `5`, `x²(x + 1)` (degree `3 < 5`) has `Her` of rank `2` for `g = 1` and of
  rank `1` for `g = x`.
- Over `𝔽₅`, for every monic `f` of degree `2`, `3` or `4` and every `g` of degree at most `2`
  the rank is the stated count.
- The hypothesis is sufficient and not necessary: in characteristic `3`, `x³ − x` (degree `3`,
  simple roots `0, 1, 2`) has rank `3`.
- `f = 0` and constants: the matrix is empty, of rank `0`, and there is no root.
- Negative control: in characteristic `2`, `Her(x², 1) = 0` has rank `0` while `x²` has one
  distinct root; in characteristic `3`, `Her(x³, 1) = 0`, and `Her(x³(x + 1), 1)` has rank `1`
  while `x³(x + 1)` has two distinct roots.

### 4.3 Inertia and signature over a real closed field

*Needs:* 4.1, 4.2; Mathlib `sigPos`, `sigNeg`, `Matrix.toQuadraticForm'`,
`QuadraticForm.sigPos_add_sigNeg_add_radical`, `QuadraticForm.sigPos_add_finrank_le_of_nonpos`;
Tau Ceti `Polynomial.tarskiQuery`, `Polynomial.tarskiQuery_eq_sum`,
`TauCeti.RealClosure.isAlgClosed_quadraticAlgebra`.

- **Hermite's theorem, inertia and signature** (`sigPos_sigNeg_hermiteMatrix`):
  `sigPos Her(f, g)` is the number of distinct real roots with `g > 0` plus the number of
  distinct roots `β ∈ R[i]` with `Im β > 0` and `g(β) ≠ 0`, `sigNeg Her(f, g)` is the same with
  `g < 0`, and the signature is `TaQ(g, f)` (Basu–Pollack–Roy, Theorem 4.57, p. 130, and its
  proof, p. 131).
- **Real-rootedness** (`nonneg_hermiteMatrix_one_iff`): all roots of `f` are real exactly
  when `Her(f, 1)` is positive semidefinite (Bochnak–Coste–Roy, Corollary 6.2.7, p. 109).
- **Distinct real roots** (`posDef_hermiteMatrix_one_iff`): `f` has `deg f` distinct real roots
  exactly when `Her(f, 1)` is positive definite (Bochnak–Coste–Roy, Remark 6.2.9, p. 110).

Prose target (Sylvester–Hermite): for `g = 1` the rank is the number of distinct roots in `R[i]`
and the signature the number of distinct real roots (Basu–Pollack–Roy, Theorem 4.58, p. 130;
Bochnak–Coste–Roy, Proposition 6.2.6, p. 109), the case `g = 1` of `rank_hermiteMatrix` and
`sigPos_sigNeg_hermiteMatrix` with Tau Ceti's `Polynomial.tarskiQuery_one_right`.

*Proof route.* Over `R`, write the form as a sum over the distinct roots of `μ(α) g(α) ℓ_α(v)²`
with the linear forms `ℓ_α(v) = ∑ vⱼ αʲ`; a conjugate pair `β, β̄` contributes
`2 μ(β) Re(g(β) ℓ_β(v)²)`, the difference of two real squares. The linear forms are independent
by the Vandermonde determinant, so Sylvester's law of inertia applies
(`QuadraticForm.sigPos_add_finrank_le_of_nonpos` on both sides). PSD and PD follow by counting
the negative and zero indices.

**Checks.**
- `(x − 1)(x + 2)(x² + 1)`: inertia `(3, 1)` for `g = 1`, `(2, 2)` for `g = x` and `(1, 2)` for
  `g = x − 1`; signatures `2`, `0`, `−1` are the Tarski queries.
- `x⁴ + 1`: inertia `(2, 2)` and no real root, although the leading principal minors
  `4, 0, 0, 256` are nonnegative (Bochnak–Coste–Roy, Remark 6.2.9, p. 110).
- `Her(x² − 2, x) = [[0, 4], [4, 0]]` has inertia `(1, 1)`: `x` is positive at `√2` and negative
  at `−√2`, and the Tarski query is `0`.
- `Her(x³ − x, x) = [[0, 2, 0], [2, 0, 2], [0, 2, 0]]` has rank `2` and inertia `(1, 1)`: `x` has
  the signs `−, 0, +` at the roots `−1, 0, 1`.
- `f = 0` and constants: the matrix is empty, both indices are `0`, there is no root, and the
  form is positive semidefinite and positive definite.
- Negative control: `Her(x²(x − 1), 1)` has inertia `(2, 0)` and rank `2 < 3`, so it is positive
  semidefinite but not definite: the roots are real but not distinct.

### 4.4 Hermite and Bézout

*Needs:* 4.1; [HypergeometricMotives] §3.8 (the Bézout matrix, verbatim copy).

- **Congruence** (`bezout_derivative_mul_mod_eq`): the Bézout matrix of `f` and `f′ g % f` at size
  `deg f` is `H Her(f, g) H` with `H = hornerMatrix f` (Basu–Pollack–Roy, Proposition 9.20, p. 337,
  and Remark 9.21, p. 338).

Remark. `H` is invertible, its determinant `(−1)^{n(n−1)/2} lc(f)ⁿ` being nonzero by
`det_hornerMatrix`, so the congruence carries the rank and the indices of inertia of either
matrix to the other.

*Proof route.* For `deg f = 0` both sides are empty matrices. Otherwise let `n = deg f`, let `r`
have degree less than `n`, and let `s₀, s₁, …` be the coefficients of the expansion
`r/f = ∑ₖ sₖ X⁻ᵏ⁻¹` at infinity. The Horner polynomials
`Horₙ₋₁₋ᵢ(f) = ∑ₐ f_{i+a+1} Xᵃ` satisfy `(f(X) − f(Y))/(X − Y) = ∑ᵢ Xⁱ Horₙ₋₁₋ᵢ(f)(Y)`, and
`(f(X) r(Y) − f(Y) r(X))/(X − Y) = ∑ᵢⱼ s_{i+j} Horₙ₋₁₋ᵢ(f)(X) Horₙ₋₁₋ⱼ(f)(Y)`
(Basu–Pollack–Roy, Proposition 9.20, p. 337): the Bézout matrix of `f` and `r` at size `n` is
`H S H` with the Hankel matrix `S = (s_{i+j})`, since column `i` of `H` holds the coefficients of
`Horₙ₋₁₋ᵢ(f)`. For `r = f′ g % f` the quotient `r/f` differs from `f′ g/f` by a polynomial, and
`f′ g/f` has the coefficient `Tr(g Xᵏ)` at `X⁻ᵏ⁻¹` (Basu–Pollack–Roy, Proposition 4.55, p. 129):
over an algebraically closed extension `f′/f = ∑ 1/(X − α)` over the roots with multiplicity,
`g/(X − α)` is a polynomial plus `g(α)/(X − α) = ∑ₖ g(α) αᵏ X⁻ᵏ⁻¹`, and `∑ g(α) αᵏ` is the trace
by 4.1. So `S = Her(f, g)`.

**Checks.**
- The copied `bezout` is the coefficient matrix of `(f(X) g(Y) − f(Y) g(X))/(X − Y)` for
  `f = 2x³ − x + 5`, `g = 3x² + x − 7`.
- `f = 2x² − 3x + 1`, `g = x² + 1` (not monic, `deg g ≥ deg f`): `f′ g % f = (13x − 9)/2`, and
  both sides are `[[7, −9], [−9, 13]]`.
- `f = 3x + 4`, `g = x`: `f′ g % f = −4`, `Her = [[−4/3]]`, and both sides are `[[−12]]`.
- `f = (x − 1)²(x + 3)`, `g = 1`: `Her = [[3, −1, 11], [−1, 11, −25], [11, −25, 83]]` and the
  Bézout matrix of `f` and `f′ % f` is `[[19, −14, −5], [−14, 12, 2], [−5, 2, 3]]`.
- Negative control: without the reduction modulo `f`, for `f = x² − 1`, `g = x²`, the Bézout
  matrix of `f` and `f′ g` is `[[0, 0], [0, 2]]` while `H Her(f, g) H = [[2, 0], [0, 2]]`.
- Negative control: for `f = 2x² − 3x + 1`, `g = 1` the Bézout matrix of `f` and `f′ % f = 4x − 3`
  is `[[5, −6], [−6, 8]] = H Her(f, 1) H` with `Her(f, 1) = [[2, 3/2], [3/2, 5/4]]`, while the
  unshifted Hankel matrix `[[1, −3], [−3, 2]]` in place of `H` gives `[[17/4, 3], [3, 5]]`.

### Dependencies

Mathlib's traces, characteristic polynomials, rank, Vandermonde matrices and signatures; Tau
Ceti's characteristic roots of a polynomial in a matrix, the rank under a homomorphism of
fields, the Tarski query and `R[i]`; [HypergeometricMotives] §3.8 for the Bézout matrix.

## Layer 5: Möbius transforms and Bernstein coefficients

### 5.1 Definitions

*Needs:* Mathlib `Polynomial.homogenize`, `Polynomial.eval_homogenize`, `bernsteinPolynomial`.

**Definition** (`homographicTransform`): the transform of `f` by the Möbius map
`y ↦ (αy + β)/(γy + δ)`, the polynomial `∑ᵢ fᵢ (αy + β)ⁱ (γy + δ)ⁿ⁻ⁱ`, `n = deg f`, over a
commutative ring.

**Definition** (`intervalSignVariations`): `V_{a,b}(f) = Var((1 + y)ⁿ f((a + by)/(1 + y)))`
(Basu–Pollack–Roy, Proposition 10.27, p. 361).

**Definition** (`bernsteinBasis`): `C(n, i) (X − a)ⁱ (b − X)ⁿ⁻ⁱ / (b − a)ⁿ` (Basu–Pollack–Roy,
Notation 10.25, p. 361).

- `eval_homographicTransform`: the value at `x` is `(γx + δ)ⁿ f((αx + β)/(γx + δ))` when
  `γx + δ ≠ 0` (proved in `Suggested.lean`).
- `bernsteinBasis_eq_comp`: for `a ≠ b`, `bernsteinBasis n a b i` is Mathlib's
  `bernsteinPolynomial` of degree `n` and index `i` composed with `(X − a)/(b − a)`; for
  `[0, 1]` it is that polynomial (proved in `Suggested.lean`).
- **Bernstein basis** (`existsUnique_eq_sum_bernsteinBasis`): over an ordered field and for
  `a ≠ b`, every polynomial of degree at most `n` is `∑ᵢ cᵢ` times `bernsteinBasis n a b i`,
  `i ≤ n`, for exactly one family `c₀, …, cₙ`, its Bernstein coefficients of degree `n` on
  `[a, b]` (Basu–Pollack–Roy, Corollary 10.29, p. 362).

*Proof route.* `eval_homographicTransform` is proved by expanding the sum. Alternatively,
`homographicTransform` is the homogenization of `f` at degree `n` (Mathlib's
`Polynomial.homogenize`) evaluated at `(αy + β, γy + δ)`, and `Polynomial.eval_homogenize` gives
its values. For the basis, `bernsteinBasis_eq_comp` and the invertible substitution
`X ↦ (X − a)/(b − a)`, which keeps degrees, reduce to `[0, 1]`; there `C(n, i) Xⁱ (1 − X)ⁿ⁻ⁱ` has
the lowest term `C(n, i) Xⁱ`, and `C(n, i) ≠ 0` in characteristic `0`, so the `n + 1` polynomials
are triangular with respect to `1, X, …, Xⁿ` with nonzero diagonal.

**Checks.**
- For `P = −33x³ + 69x² − 30x + 4` (Basu–Pollack–Roy, Example 10.33, p. 363), the transform on
  `[0, 1]` has coefficients `4, −18, 21, 10`, which are `C(3, i)` times the Bernstein
  coefficients `4, −6, 7, 10`, and `V_{0,1}(P) = 2`.
- `x² − 2` with `(α, β, γ, δ) = (2, 0, 1, 1)` gives `2y² − 4y − 2`, and its value `4` at `3` is
  `4² · ((6/4)² − 2)`.
- `bernsteinBasis 4 0 1 i` equals `bernsteinPolynomial` for `i ≤ 4`.
- `bernsteinBasis 1 1 3 0 = (3 − X)/2`, which is `1 − X` composed with `(X − 1)/2`.
- `p + qX = p (1 − X) + (p + q) X`: the Bernstein coefficients of degree `1` on `[0, 1]` are
  `p` and `p + q`.
- `X` has the Bernstein coefficients `0, 1` of degree `1` and `0, 1/2, 1` of degree `2` on
  `[0, 1]`: the coefficients depend on the degree `n`.
- Negative control: `x − 1` on `[0, 1]` has transform `−1`, so `V_{0,1} = 0` although the root `1`
  is an endpoint; and `bernsteinBasis n a a i = 0` for `n ≥ 1` by the junk value of `/ 0`, so
  the basis statement needs `a ≠ b`.
- Negative control: over a field of characteristic `2`, `bernsteinBasis 2 0 1 1 = 2X(1 − X) = 0`,
  so the basis statement needs characteristic `0`; it is stated over an ordered field.

### 5.2 Descartes on an interval

*Needs:* 5.1, Layer 2.

- **Bernstein coefficients** (`intervalSignVariations_eq_signVariations_of_eq_sum`): for `a ≠ b`,
  `V_{a,b}(f)` is the number of sign variations of the Bernstein coefficients of `f` of degree
  `deg f` on `[a, b]`, which exist and are unique by 5.1 (Basu–Pollack–Roy, Proposition 10.27,
  p. 361).
- **Roots in the interval** (`countP_pos_roots_homographicTransform`): for `a ≤ b`, the positive
  roots of the transform correspond to the roots of `f` in `(a, b)`, with multiplicity
  (Basu–Pollack–Roy, proof of Proposition 10.32, p. 362).
- **Descartes on an interval** (`countP_roots_Ioo_le_intervalSignVariations`,
  `exists_intervalSignVariations_eq_countP_add_two_mul`): for `a ≤ b`, `V_{a,b}(f)` is at least
  the number of roots in `(a, b)` over every ordered field and, over a real closed field, exceeds
  it by a nonnegative even number (Basu–Pollack–Roy, Proposition 10.32, p. 362). Both are derived
  in `Suggested.lean` from `countP_pos_roots_homographicTransform`, with
  `Polynomial.roots_countP_pos_le_signVariations` and with
  `exists_signVariations_eq_countP_pos_add_two_mul`.
- **Change of ring** (`intervalSignVariations_map`): a strictly monotone ring homomorphism of
  linearly ordered commutative rings keeps `V_{a,b}(f)`.

*Proof route.* For the Bernstein form let `n = deg f`. With the exponent `n` kept, the transform
`g ↦ (1 + y)ⁿ g((a + by)/(1 + y))` is additive on the polynomials of degree at most `n`, and it
sends `bernsteinBasis n a b i` to `C(n, i) yⁱ`: `(a + by)/(1 + y) − a = (b − a) y/(1 + y)` and
`b − (a + by)/(1 + y) = (b − a)/(1 + y)`, and the powers of `b − a` cancel against `(b − a)ⁿ`.
So the transform of `f = ∑ᵢ cᵢ` times `bernsteinBasis n a b i` is `∑ᵢ cᵢ C(n, i) yⁱ`, whose
coefficients have the signs of `c₀, …, cₙ`. The cancellation uses `a ≠ b` and no order of `a, b`.
For `a < b`, `y ↦ (a + by)/(1 + y)` is an increasing bijection from `(0, ∞)` onto
`(a, b)`; the multiplicities match because the factor `(1 + y)ⁿ` has no positive root. For `a = b`
the transform is `f(a) (1 + y)ⁿ`, without positive roots, and the interval is empty; the source
has `a < b`. For the change of ring, a strictly monotone homomorphism is injective, so it keeps
the degree and commutes with the transform, and it keeps the sign of every coefficient, as it
sends `0` to `0`.

**Checks.**
- The Bernstein coefficients `2, −1, −3, 4` on `[1, 3]` give `f = x³ − (9/4)x² − 3x + 25/4`,
  whose transform has the coefficients `2, −3, −9, 4`, and `V_{1,3}(f) = 2`.
- The same `f` with `a = 3`, `b = 1` has the Bernstein coefficients `4, −3, −1, 2`; its transform
  has the coefficients `4, −9, −3, 2`, and `V_{3,1}(f) = 2`.
- `x` with `a = 3`, `b = 1` has the Bernstein coefficients `3, 1` and the transform `3 + y`, and
  `V_{3,1} = 0`.
- `(x − 1)(x − 2)²(x − 5)` on `[0, 3]`: the transform has the coefficients `20, −52, 21, 8, −4`,
  so `V = 3`, and it has three positive roots, as `f` has the roots `1, 2, 2` in `(0, 3)`.
- `x² + 1` on `[−2, 2]`: the transform is `5y² − 6y + 5`, `V = 2` and there is no root.
- `a = b`: the transform is `f(a) (1 + y)ⁿ`, so `V_{a,a}(f) = 0`, and the interval is empty.
- Change of ring without a field: over `ℤ`, `x² − 2` on `[0, 2]` has the transform
  `2y² − 4y − 2` and `V = 1`, as over `ℚ`.
- Negative control: the conjugation of `ℚ(√2)` is not monotone; it sends `x − √2` on `[0, 2]`,
  with transform `(2 − √2) y − √2` and `V = 1`, to `x + √2`, with transform `(2 + √2) y + √2` and
  `V = 0`.
- Negative control: `x³ − 3x + 1` with `a = 2`, `b = 0` has a transform with two positive roots,
  and no `x` with `2 < x < 0`, so the order of `a, b` matters for the roots.
- Negative control: over `ℚ`, `x² − 2` on `[0, 2]` has `V = 1` and no rational root there, so the
  parity needs a real closed field.

### Dependencies

Mathlib's homogenization and Bernstein polynomials; Layer 2.

## Layer 6: the theorem of three circles

### 6.1 Normal polynomials and the sector

*Needs:* Layer 2; Tau Ceti `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra`,
`Polynomial.natDegree_le_two_of_irreducible`.

**Definition** (`IsNormal`): positive leading coefficient, nonnegative coefficients with
`aₖ aₖ₊₂ ≤ aₖ₊₁²`, and no zero coefficient between two nonzero ones (Basu–Pollack–Roy, p. 47).

**Definition** (`sector`): `B = {z ∈ R[i] : Re z ≤ 0, (Im z)² ≤ 3 (Re z)²}`, the closed sector of
half-angle `π/3` about the negative real axis (Basu–Pollack–Roy, Proposition 2.40, p. 48).

- `IsNormal.mul`: products of normal polynomials are normal (Basu–Pollack–Roy, Lemma 2.43, p. 48).
- `IsNormal.signVariations_X_sub_C_mul`: `Var((X − x) A) = 1` for normal `A` and `x > 0`
  (Basu–Pollack–Roy, Proposition 2.44, p. 49).
- `signVariations_eq_zero_of_forall_re_nonpos`: no variation when all complex roots have
  nonpositive real part (Basu–Pollack–Roy, Proposition 2.39, p. 47).
- `isNormal_of_forall_mem_sector`: a monic polynomial with all complex roots in `B` is normal
  (Basu–Pollack–Roy, Proposition 2.40, p. 48).
- `signVariations_eq_countP_not_mem_sector`: if at most one complex root lies outside `B`, then
  `Var` is the number of roots outside `B`.

*Proof route.* Factor over `R` into linear and quadratic factors; the factors `X + c`, `c ≥ 0`, and
`X² − 2sX + s² + t²` with the root in `B` are normal; Lemma 2.43 is a computation with the
log-concavity inequalities; for Proposition 2.44 the coefficients of `(X − x) A` change sign once.

**Checks.**
- `X + 2`, `X` and `X² + X + 1` (roots `−1/2 ± (√3/2) i`, on the boundary of `B`) are normal.
- `A = (X + 2)(X² + X + 1) = X³ + 3X² + 3X + 2` is normal, and `(X − 1) A = X⁴ + 2X³ − X − 2`
  has one variation.
- `(X + 1)(X² + 2X + 2) = X³ + 3X² + 4X + 2`, with the roots `−1`, `−1 ± i`, has no variation.
- `(X − 2)(X + 1)(X² + X + 1) = X⁴ − 2X² − 3X − 2` has one root outside `B` and one variation;
  `T = 0` has no variation and no root.
- `−1 ∈ B` and `0 ∈ B`; `i ∉ B`, since `Im² = 1 > 0 = 3 Re²`.
- Negative control: `X² + 1` (an internal zero coefficient), `X − 1` and `X² + X + 2`
  (`2 · 1 > 1²`) are not normal, and `(X − 1/2)(X² − X + 1)` has `3` variations.

### 6.2 Three circles

*Needs:* 6.1, Layer 5.

**Definition** (`diameterDisc`): the closed disc of `R[i]` with diameter `[a, b]`.

**Definition** (`circumscribedDiscs`): the union of the two closed discs of radius `(b − a)/√3`
centred at `(a + b)/2 ± (b − a)/(2√3) i`, bounded by the circles through `a`, `b` and the apex of
an equilateral triangle on `[a, b]`.

- **First part** (`intervalSignVariations_eq_zero_of_diameterDisc`): if no complex root lies in
  the diameter disc, `V_{a,b}(f) = 0` (Basu–Pollack–Roy, Theorem 10.44, p. 371).
- **Second part** (`intervalSignVariations_eq_one_of_circumscribedDiscs`): if `f` is squarefree,
  `f(a) f(b) ≠ 0` and exactly one complex root lies in the circumscribed discs, then
  `V_{a,b}(f) = 1` (Basu–Pollack–Roy, Theorem 10.44, p. 371, whose statement omits the endpoint
  condition).

*Proof route.* Over `R[i]` the transform is `lc(f) ∏ ((b − x) y + (a − x))` over the roots `x` of
`f`, so its roots are the images of the roots `x ≠ b` under the Möbius map `z ↦ (z − a)/(b − z)`.
This map sends the complement of the open diameter disc into the closed half plane `Re ≤ 0` and
the complement of the circumscribed discs into the sector `B`; 6.1 then gives the counts
(Basu–Pollack–Roy, proof of Theorem 10.44, pp. 371–372, with Propositions 2.39, 2.44 and
10.27). The source has `a < b`; the two statements here assume no order of `a, b`, which
goes beyond it. Both discs and `V_{a,b}(f)` are symmetric in `a, b`: exchanging `a` and `b`
reverses the coefficients of the transform, so `a > b` reduces to `a < b`. For `a = b` the discs
are the point `a` and `V_{a,a}(f) = 0` by 5.2: the first part holds, and in the second part a
root in the discs is the root `a`, against `f(a) ≠ 0`.

**Checks.**
- `x² − 4` on `[−1, 1]`: roots `±2` outside the disc, `V = 0`.
- `(x − 1/2)(x² + 100)` on `[0, 1]`: one root in the circumscribed discs, `V = 1`.
- `x² + 1` on `[−2, 2]`, roots `±i` inside the disc: `V = 2`.
- For `[0, 1]`, the point `1/2 + (4/5) i` lies in the circumscribed discs
  (`(4/5 − 1/(2√3))² ≈ 0.261 ≤ 1/3`) and not in the diameter disc (`0.64 > 1/4`).
- For `[0, 1]`, the points `0`, `1` and `1/2 + (1/2) i` lie in both, the apex `1/2 + (√3/2) i`
  lies on the boundary of the circumscribed discs, and `1/2 + i` and `2` lie in neither.
- `x² − 4` with `a = 1`, `b = −1`: `V = 0`, as on `[−1, 1]`.
- `(x − 1/2)(x² + 100)` with `a = 1`, `b = 0`: the transform has the coefficients
  `101/2, 99/2, −50, −50`, those for `[0, 1]` in reverse order, and `V = 1`.
- `a = b = 1/2` for `(x − 1/2)(x² + 100)`: the only point of the discs is the root `1/2`, and the
  endpoint condition fails.
- Negative control: `x − 1` on `[0, 1]` has its root in the circumscribed discs and `V = 0`, so
  the endpoint condition is needed; `(x − 1/2)²` on `[0, 1]` has `V = 2`, so squarefreeness is
  needed.

### 6.3 Short intervals

*Needs:* 6.2.

- **Short intervals** (`intervalSignVariations_eq_countP_of_separated`): if `f` is squarefree,
  `a ≤ b` and `2(b − a)` is less than the distance between any two distinct complex roots, then
  `V_{a,b}(f) ≤ 1` and `V_{a,b}(f)` is the number of roots in `(a, b)` (Basu–Pollack–Roy,
  Remark 10.46, p. 372).

*Proof route.* The two circumscribed discs lie in the disc of radius `b − a` about the midpoint
(their union has diameter `√3 (b − a)`), so at most one root lies in them, and it is real, since
the discs are symmetric under conjugation (Basu–Pollack–Roy, Remark 10.46, p. 372). A root at an
endpoint is removed from the count by the vanishing of an extreme coefficient of the transform,
and 6.2 applies to the remaining factor. For `a = b`, `V_{a,a}(f) = 0` by 5.2 and the interval is
empty; the source has `a < b`.

**Checks.**
- `x² − 2`, whose roots are `2√2 > 2` apart: on `[1, 2]`, `V = 1` and one root; on `[0, 1]`,
  `V = 0` and no root.
- `x(x − 3)`, roots `3 > 2` apart, with a root at an endpoint: on `[0, 1]`, on `[−1, 0]` and on
  `[2, 3]`, `V = 0` and no root in the open interval, so no endpoint condition is needed here.
- `x² + 9` on `[−1, 1]`: the roots are `6 > 4` apart, `V = 0` and there is no root.
- `x² − 2` with `a = b = 1`: the transform is `−(1 + y)²`, `V = 0`, and `(1, 1)` is empty.
- Negative control: `x(x − 1)` on `[−1/2, 3/2]`, where `2(b − a) = 4` exceeds the distance `1`,
  has `V = 2`.

### 6.4 Termination of bisection

*Needs:* 6.3, 5.2; Mathlib `ConditionallyCompleteLinearOrderedField.inducedOrderRingHom`.

- **Descartes' method terminates** (`exists_forall_intervalSignVariations_le_one`): for
  squarefree `f` over an archimedean ordered field and `a < b`, some uniform subdivision of
  `[a, b]` into `2ᴺ` intervals has `V ≤ 1` on every interval (Basu–Pollack–Roy, Remark 10.46,
  p. 372, and Algorithm 10.4 with its correctness proof, pp. 373–374).

Prose target (isolation): for such a subdivision, each open interval of it with `V = 1` contains
exactly one real root of `f`, each open interval with `V = 0` contains none, and the real roots
in `[a, b]` that are not found in this way are points of the subdivision, `a` and `b` included,
at which `f` vanishes; they are found by evaluating `f` at these points (Basu–Pollack–Roy,
Algorithm 10.4, p. 374, which tests the sign of `f` at each midpoint). Here the real roots are
the roots in `ℝ` of the image of `f`. If `[a, b]` contains all real roots, as with Cauchy's bound,
this accounts for every real root. `V` counts roots of the open interval only: `V = 0` does not
exclude a root at an end of the interval.

*Proof route.* The field `K` embeds in `ℝ` by Mathlib's
`ConditionallyCompleteLinearOrderedField.inducedOrderRingHom`, an injective order homomorphism
and therefore strictly monotone. The image of `f` is squarefree, since squarefree and separable
polynomials agree in characteristic `0` and separability is kept by field extensions, and `ℝ` is
real closed and archimedean. Over `ℝ` the minimum distance between distinct complex roots of the
image is positive, the archimedean property of `ℝ` gives `N` with `2(b − a)/2ᴺ` below it, and
6.3 gives `V ≤ 1` on each interval. The ends of the intervals are images of the ends in `K`, so
`intervalSignVariations_map` of 5.2 carries the bound back to `K`. For the prose target, `V` of
an interval of the subdivision is the same over `K` and over `ℝ`, and over `ℝ` it exceeds the
number of roots in the open interval by a nonnegative even number (5.2): `V = 1` leaves exactly
one root and `V = 0` none. A real root in `[a, b]` outside the open intervals is one of their
ends, which lie in `K`.

**Checks.**
- `(x − 1/3)(x − 2/5)(x² + 1)` on `[0, 1]`: `N = 3` is the first level with all `V ≤ 1`.
- `x³ − 2x − 5` on `[−4, 4]`: `N = 2`.
- `x³ − x` on `[−2, 2]` with `N = 1`: `V = 1` on `[−2, 0]` and on `[0, 2]`, with the roots `−1`
  and `1`, and the root `0` is the point of subdivision.
- Negative control: `x` on `[−1, 1]` with `N = 1` has `V = 0` on `[−1, 0]` (transform `−1`) and on
  `[0, 1]` (transform `y`), and no interval with `V = 1`; its root `0` is the point of
  subdivision, so the intervals with `V = 0` are free of roots only as open intervals.
- Negative control: `(x − 1/2)²` has `V = 2` on every interval `[1/2 − h, 1/2 + h]`, so
  squarefreeness is needed.

### Dependencies

Layers 2 and 5; Tau Ceti's `R[i]`; Mathlib's order embedding of an archimedean field into `ℝ`.

## Layer 7: Vincent's theorem

### 7.1 Vincent's theorem

*Needs:* 6.3, Layer 5; Mathlib `SimpContFract`, `GenContFract.nums`, `GenContFract.dens`,
`GenContFract.convs`, `SimpContFract.determinant`, `GenContFract.nums_stable_of_terminated`,
`GenContFract.dens_stable_of_terminated`,
`ConditionallyCompleteLinearOrderedField.inducedOrderRingHom`; Tau Ceti
`List.signVariations_reverse`.

- **Vincent** (`vincent`): let `f` be squarefree over an archimedean ordered field `K` and let
  `c` be a simple continued fraction over `K` all of whose partial denominators are at least `1`,
  with numerators `pₘ` and denominators `qₘ`. For all large `m` the transform
  `(qₘ₊₁y + qₘ)ⁿ f((pₘ₊₁y + pₘ)/(qₘ₊₁y + qₘ))` has at most one sign variation (Mignotte,
  Theorem 5.6, p. 202, and Akritas, Theorem 7.3.8, p. 366, for positive integers as partial
  denominators).
- **Isolation** (`countP_roots_between_convs_le_one`): for all large `m` the open interval
  between the consecutive convergents `pₘ/qₘ` and `pₘ₊₁/qₘ₊₁` contains at most one root of `f`.

Remark. The continued fraction of an element of `K`, Mathlib's `GenContFract.of`, has partial
denominators at least `1` by `GenContFract.of_one_le_get?_partDen`, so both statements apply to
it.

*Proof route.* If `c` terminates, then `pₘ₊₁ = pₘ` and `qₘ₊₁ = qₘ` from some `m` on
(`GenContFract.nums_stable_of_terminated`, `GenContFract.dens_stable_of_terminated`), the
transform is `qₘⁿ f(pₘ/qₘ) (1 + y)ⁿ`, and the interval is empty. Otherwise `q₀ = 1`, `q₁ ≥ 1` and
`qₘ₊₂ ≥ qₘ₊₁ + qₘ`, so `qₘ` grows at least like the Fibonacci numbers, and
`SimpContFract.determinant` gives `|pₘ/qₘ − pₘ₊₁/qₘ₊₁| = 1/(qₘ qₘ₊₁)`, which tends to `0` in an
archimedean field. The substitution `y = (qₘ/qₘ₊₁) t` turns the transform into `qₘⁿ` times the
transform of `f` for the interval with ends `a = pₘ/qₘ` and `b = pₘ₊₁/qₘ₊₁`; a positive factor
and a positive scaling of the variable keep the sign variations, and for `a > b` one has
`V_{a,b}(f) = V_{b,a}(f)`, the coefficients being reversed (`List.signVariations_reverse`). Embed
`K` in `ℝ` as in 6.4: the embedding commutes with the transform and keeps the signs of its
coefficients, the image of `f` is squarefree, and the images of `pₘ, qₘ` satisfy the same
relations. Over `ℝ`, 6.3 gives at most one variation once the interval is shorter than half the
minimum distance between distinct complex roots, and 5.2 gives the isolation, the roots of `f` in
`K` between the convergents being roots of the image. The statements go beyond the cited theorems,
which have positive integers as partial denominators, hence a fraction that does not terminate:
here the partial denominators are elements of `K`, the head term is arbitrary and the fraction
may terminate. The route covers this generality: it uses the partial denominators only through
`q₁ ≥ 1`, `qₘ₊₂ ≥ qₘ₊₁ + qₘ` and the determinant formula, never their integrality, and it does not
use the head term. It also differs from the route of the sources: Mignotte's proof, pp. 202–204,
shows that the roots of the transform other than the image of the limit cluster near `−1` and
concludes by his Lemma 5.1.

**Checks.**
- `[1; 1, 1, …]`: numerators `1, 2, 3, 5, 8, 13`, denominators `1, 1, 2, 3, 5, 8`.
- `[1; 2, 2, …]`: numerators `1, 3, 7, 17, 41`, denominators `1, 2, 5, 12, 29`, and
  `pₘ qₘ₊₁ − qₘ pₘ₊₁ = −1, 1, −1, 1` for `m = 0, …, 3`.
- `x² − x − 1` with `[1; 1, 1, …]`: one variation for `m = 0, …, 9`.
- `x² − 2x − 1` with `[2; 2, 2, …]` and `x³ − 2` with the expansion `[1; 3, 1, 5, 1, 1, 4, …]` of
  `∛2`: one variation for `m = 0, …, 9`.
- `(x − 3/2)(x − 8/5)(x² − x − 1)` with `[1; 1, 1, …]`: the roots strictly between consecutive
  convergents number `3, 2, 2` for `m = 0, 1, 2` and `1` for `m = 3, …, 9`, and so do the
  variations.
- Partial denominators that are not integers: `x² − 2` with head `1` and all partial denominators
  `3/2` (convergents `1, 5/3, 19/13, 77/51`, tending to `3/2`) has `1` variation for `m = 0` and
  none for `m = 1, …, 9`.
- A terminated continued fraction: `x² − 2` with `[1; 2]` has `1` variation for `m = 0` and none
  from `m = 1` on, where the transform is a multiple of `(1 + y)²`.
- Negative control: `(x² − x − 1)²` with `[1; 1, 1, …]` has `2` variations for `m = 0, …, 11`, so
  squarefreeness is needed (McNamee's Theorem 3.3.3, p. 56, omits it).
- Negative control: with head `0` and partial denominators `1/2, 1/4, 1/8, …` the convergents
  `0, 2, 2/9, 66/41, 322/1193, …` do not converge (those of even index stay below `0.29`, those of
  odd index above `1.51`, for `m ≤ 31`), and `(x − 1)(4x − 5)` has `2` variations for
  `m = 0, …, 29`: the partial denominators must be at least `1`.

### Dependencies

Mathlib's continued fractions; Layers 5 and 6.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved.

Owned here: the intermediate value and maximal real characterizations of real closed fields
(Layer 1); the parity of sign variations, the reflection bound, the parity and equality cases of
Descartes' rule and computation of matrix signatures (Layer 2); `fourierSequence` and the
Budan–Fourier theorem over ordered and real closed fields (Layer 3); `hermiteMatrix` with its
entries as power sums, `hornerMatrix` with its
determinant, Hermite's theorem on rank, inertia and signature with its consequences for `g = 1`,
and the congruence with the Bezoutian (Layer 4); `homographicTransform`,
`intervalSignVariations`, `bernsteinBasis` with the basis property, and Descartes' bound on an
interval (Layer 5); `IsNormal`, `sector`, `diameterDisc`, `circumscribedDiscs`, the theorem of
three circles and the termination of bisection (Layer 6); Vincent's theorem (Layer 7).

**Not owned here.**
- Uniqueness of real closures up to unique isomorphism, the extension of order-preserving
  embeddings from a real closure and the counting of orderings of algebraic extensions are
  [QuadraticFormInvariantsPartII] §6.0; Layer 1 does not restate them.
- Existence of real closures, the algebraic closedness of `R[i]`, the intermediate value
  theorem over real closed fields, Sturm's theorem and the Cauchy index are
  [RealAlgebraicGeometry] Layer 1, and the Tarski query belongs to its Layer 3; all are
  implemented in Tau Ceti.
- The characteristic polynomial of multiplication on a finite-dimensional quotient of a
  polynomial ring in several variables over an algebraically closed field, as a product over the
  points with their multiplicities, and the trace formula that follows from it are
  [ZeroDimensionalIdeals] §2.3. The entry formula of 4.1 is the statement in one variable over
  any field: the quotient is `K[X]/(f)`, the sum runs over the roots of `f` in an algebraically
  closed extension, and multiplicity is that of a root. It is proved directly in 4.1 and not
  derived from §2.3: that would need the base change of `K[X]/(f)`, the points of the ideal
  `(f)` as the roots, and point multiplicities as root multiplicities, none of which is stated
  there.
- Tau Ceti's `Polynomial.derivativeSign`, the sign of the `k`-th derivative of a polynomial at a
  point, with Thom's lemma and Thom encodings on the list `f, f′, …, f⁽ⁿ⁾`, belongs to
  [RealAlgebraicGeometry] Layer 1. The variations of `Der(f)` at `c` are those of the list of
  these signs for `k ≤ deg f`; no statement here uses it.
- Hurwitz and Schur stability of polynomials, the Routh–Hurwitz criterion, the Hermite–Biehler
  theorem and the Schur–Cohn test belong to the roadmap RouthHurwitzAndStablePolynomials. Its
  §4.1 defines, for a real polynomial `p = ∑ cₖ Xᵏ` of degree `n`, the
  polynomial `∑ cₖ (X + 1)ᵏ (X − 1)ⁿ⁻ᵏ` and calls it the Möbius transform of `p`. That is
  `homographicTransform p 1 1 1 (-1)` over `ℝ`, the same sum term by term: the definition of 5.1
  is its generalization to four parameters over a commutative ring, under another name, and
  `eval_homographicTransform` gives its values at `x ≠ 1`. No statement or route here uses that
  roadmap.
- The bound of the number of zeros in `(0, 1)` of a real polynomial `∑ₖ cₖ bₙ,ₖ`, with `bₙ,ₖ` the
  Bernstein polynomials of degree `n`, by the sign changes of `c₀, …, cₙ` (Pólya–Schoenberg) is
  §3.2 of the roadmap PositiveOperatorsAndMuntzTheorems. It is Descartes' bound of 5.2 on
  `[0, 1]` in Bernstein form, for every degree `n` at least that of the polynomial. Here 5.2
  bounds the roots by `V_{a,b}(f)` and reads `V_{a,b}(f)` as the variations of the Bernstein
  coefficients of degree `deg f`; the two together give that bound when `n` is the degree of the
  polynomial, then over every ordered field and on every interval, and not for larger `n`. The
  bound in Bernstein form is not a target here.
- The trace form of a zero-dimensional ideal and the count of its real solutions over `ℝ` are
  [ZeroDimensionalIdeals] §3.1–3.2; Layer 4 is the univariate case over every real closed field,
  with Hermite's matrix defined by the trace on `K[X]/(f)`.
- The Bézout matrix, its polynomial identity and determinant are [HypergeometricMotives] §3.8,
  consumed by a verbatim copy.
- A neighbouring subject is the Bézout matrix of two polynomials `f, g` with `deg g ≤ deg f`: its
  rank at size `deg f` is `deg f − deg gcd(f, g)`, and over a real closed field its signature is
  the Cauchy index of `g/f` on the whole line (Basu–Pollack–Roy, Theorem 9.4, p. 327), with the
  Tarski query as the signature for `f` and `f′ g % f` (Corollary 9.8, p. 329). These theorems
  belong to Layer 6 of the roadmap PolynomialRemainderSequencesAndResultants, the rank to its
  §6.1 and the signature with its corollaries to its §6.2. They are not targets here and no
  route here uses them: Layer 4 proves Hermite's theorem by its own route through linear forms,
  and 4.4 is the congruence that relates the two matrices; with 4.4, those theorems give a second
  proof of Hermite's theorem.
- Continued fractions, their convergents and the determinant formula are Mathlib's; Layer 7
  defines none.
- Exact algebraic values with isolating intervals and discs, and disjoint presentations of all
  roots, are [EffectiveDiophantineMethods] §0.2 and [ComputationalNumberTheory] §4.19; Layer 6
  proves the termination of a specific isolation method and does not construct such data.
- Mathlib owns real closed fields, sign variations, Descartes' inequality
  `Polynomial.roots_countP_pos_le_signVariations`, signatures of quadratic forms, the trace and the
  Bernstein polynomials.

## Exact supplier contracts

### From Mathlib

- `IsRealClosed`, `IsRealClosed.of_linearOrderedField`, `IsRealClosed.nonneg_iff_isSquare`,
  `IsSemireal`: real closed and semireal fields (Layer 1).
- `List.signVariations`, `Polynomial.signVariations`, `Polynomial.coeffList`,
  `Polynomial.roots_countP_pos_le_signVariations`, `Polynomial.natTrailingDegree`: sign variations
  and Descartes' inequality over a strictly ordered commutative ring (Layers 2, 5, 6);
  `Polynomial.signVariations_eq_eraseLead_add_ite`: the variations after removing the leading
  term (2.2).
- `sigPos`, `sigNeg`, `Matrix.toQuadraticForm'`, `QuadraticForm.sigPos_add_sigNeg_add_radical`,
  `QuadraticForm.sigPos_add_finrank_le_of_nonpos`, `Matrix.rank`, `Matrix.vandermonde`,
  `Matrix.det_vandermonde_ne_zero_iff`: inertia and rank (Layer 4).
- `Algebra.trace`, `Algebra.trace_eq_matrix_trace`, `Algebra.leftMulMatrix`,
  `AdjoinRoot.powerBasis`: the trace on `K[X]/(f)` as the trace of a matrix in the power basis;
  `charpoly_leftMulMatrix`, `AdjoinRoot.minpoly_root`: the matrix of multiplication by the root
  has the characteristic polynomial `f/lc(f)`; `Matrix.trace_eq_sum_roots_charpoly`: over an
  algebraically closed field the trace is the sum of the characteristic roots (4.1).
- `Polynomial.divX`: the Horner steps of a polynomial (4.1).
- `bernsteinPolynomial`, `Polynomial.homogenize`, `Polynomial.eval_homogenize`: Bernstein
  polynomials on `[0, 1]` and homogenization (Layer 5).
- `ConditionallyCompleteLinearOrderedField.inducedOrderRingHom`: the order embedding of an
  archimedean field into `ℝ` (6.4, 7.1).
- `SimpContFract`, `GenContFract.nums`, `GenContFract.dens`, `GenContFract.convs`: simple
  continued fractions and their convergents; `SimpContFract.determinant`:
  `pₙ qₙ₊₁ − qₙ pₙ₊₁ = (−1)ⁿ⁺¹` when the continued fraction has not terminated at `n`;
  `GenContFract.nums_stable_of_terminated`, `GenContFract.dens_stable_of_terminated`;
  `GenContFract.of_one_le_get?_partDen`: the partial denominators of the continued fraction of an
  element are at least `1` (7.1).

### From Tau Ceti

- `List.firstSign`, `List.lastSign`, `List.signVariations_append`, `List.signVariations_reverse`
  (`TauCeti/Data/List/SignVariations.lean`): first and last signs, and the variations of a
  concatenation and of a reversed list (2.1, 7.1).
- `TauCeti.Sturm.signVariationsAt`, `TauCeti.Sturm.signVariationsAt_const`
  (`TauCeti/Algebra/Polynomial/Sturm/Signs.lean`), `TauCeti.Sturm.signVariationsAtTop`,
  `TauCeti.Sturm.signVariationsAtBot` (`TauCeti/Algebra/Polynomial/Sturm/Infinity.lean`),
  `TauCeti.Sturm.signVariationsRight`, `TauCeti.Sturm.signVariationsLeft`,
  `TauCeti.Sturm.exists_signVariationsRight`, `TauCeti.Sturm.exists_signVariationsLeft`
  (`TauCeti/Algebra/Polynomial/Sturm/OneSided.lean`): sign variations of polynomial lists
  (Layer 3).
- `Polynomial.derivSignRight`, `Polynomial.derivSignLeft`
  (`TauCeti/Algebra/Polynomial/Eval/OneSided.lean`): one-sided signs (3.2).
- `Polynomial.exists_root_Ioo_of_mul_neg` (`TauCeti/FieldTheory/RealClosure/IVT.lean`): the
  intermediate value theorem over a real closed field (1.1, 2.3).
- `Polynomial.sign_eval_eq_neg_sign_eval_iff_odd_rootMultiplicity`
  (`TauCeti/Algebra/Polynomial/RealClosed/Sign.lean`): sign changes at roots (2.3).
- `TauCeti.RealClosure.exists_realClosure` (`TauCeti/FieldTheory/RealClosure/Basic.lean`):
  existence of a real closure with a strictly monotone embedding (3.4).
- `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra`, `Polynomial.natDegree_le_two_of_irreducible`
  (`TauCeti/FieldTheory/RealClosure/AlgebraicClosed.lean`): `R[i]` is algebraically closed, and
  irreducibles have degree at most `2` (1.2, 2.4, Layers 4, 6).
- `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.lean`)
  supplies the trace recurrence for the characteristic polynomial coefficients (2.4).
- `Polynomial.signVariations_eq_countP_pos_of_card_roots_eq_natDegree`
  (`TauCeti/Algebra/Polynomial/RuleOfSigns/Reflection.lean`) supplies the exact Descartes count
  for the split characteristic polynomial and its reflection (2.4).
- `IsSemireal.exists_linearOrder` (`TauCeti/Algebra/Order/Ring/Ordering/Semireal.lean`),
  `AdjoinRoot.exists_linearOrder` (`TauCeti/FieldTheory/RealClosure/OddExtension.lean`): orders on
  semireal fields and on odd-degree extensions (1.2).
- `TauCeti.RealClosure.OrderedIntermediateField.isRealClosed_of_isMax`
  (`TauCeti/FieldTheory/RealClosure/Basic.lean`),
  `TauCeti.RealClosure.isRealClosed_iff_isAlgClosed_adjoinRoot`
  (`TauCeti/FieldTheory/RealClosure/QuadraticExtension.lean`): neighbouring characterizations of
  real closed fields, named in 1.2 and not used by a route.
- `Polynomial.tarskiQuery`, `Polynomial.tarskiQuery_eq_sum`, `Polynomial.tarskiQuery_one_right`
  (`TauCeti/Geometry/RealAlgebraic/SignDetermination/Defs.lean`): the Tarski query (4.3).
- `Matrix.det_aeval_eq_prod_roots_charpoly` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Roots.lean`):
  over an algebraically closed field, `det p(A) = ∏ p(λ)` over the characteristic roots `λ` of
  `A`, with multiplicity (4.1).
- `Matrix.rank_map` (`TauCeti/LinearAlgebra/Matrix/Rank.lean`): a homomorphism of fields keeps
  the rank of a matrix (4.2).
- `Polynomial.coeff_iterate_divX` (`TauCeti/Algebra/Polynomial/DivX.lean`): the coefficients of
  the iterated Horner steps (4.1).
- `Polynomial.derivativeSign` (`TauCeti/Algebra/Polynomial/Thom/Basic.lean`): named in *Scope*
  and not used by a route.

### From [HypergeometricMotives]

- §3.8: the Bézout matrix, as the verbatim copy `bezout` (4.4).

### From [ZeroDimensionalIdeals]

- §2.3 and §3.1–3.2: the trace formula and the trace form in several variables, named in *Scope*
  and not used by a route.

### From [QuadraticFormInvariantsPartII]

- §6.0: uniqueness of real closures, named in *Scope* and not used by a route.

## Beyond this roadmap

- **Quantitative bounds** for Descartes' and Vincent's methods: the bounds of Uspensky and
  Akritas on the number of continued-fraction steps, and the Davenport–Mahler bound on the depth
  of bisection.
- **Sturm–Habicht and subresultant signatures**, which compute Hermite's signature by
  subresultants.
- **Hermite's form for several polynomials and for multiplicities** (Bezoutians of more than two
  polynomials, the Hankel forms of Newton sums for counting roots with sign conditions on
  several `g`).
- **Real-rootedness criteria** beyond Hermite's: interlacing and Pólya frequency sequences.

## Prior formalization

- [lean-POLY](https://github.com/bjbraams/lean-POLY) (Apache-2.0), by the author of this
  roadmap, at commit 41d413c, proves without `sorry` most of Layers 1–7, in part in other forms,
  written to its own statements and against its own pins of Mathlib and Tau Ceti, and cited
  here as a source, not as the specification:
  - POLY/RealRoots/RealClosed.lean: the intermediate value characterization of 1.1, there
    through a predicate HasPolynomialIntermediateValue, and
    isRealClosed_iff_isSemireal_and_maximal, with real closures over an ordered field and their
    uniqueness, which here are consumed.
  - POLY/RealRoots/Descartes.lean: the reflection bound and the equality case of 2.2, Descartes'
    rule of 2.3, fourierSequence with the statements of 3.1 and 3.2, and the Budan–Fourier
    theorem of 3.3 and 3.4 for `a ≤ b` and on half-lines, with the inequalities and the exact
    case over an ordered field. The parity of the sign variations of a list (2.1) and the parity
    criterion by the lowest and the leading coefficient (2.3) are not there, and the variations
    of the Fourier sequence at `−∞` are bounded by `deg f` there, not computed.
  - POLY/RealRoots/Hermite.lean: hermiteMatrix with its entries as power sums for `f ≠ 0`, the
    rank in
    characteristic `0` or above `deg f`, inertia and signature, and the semidefinite and
    definite criteria, in the generality of 4.2 and 4.3; the Horner matrix and the congruence
    with the Bezoutian are not there.
  - POLY/RealRoots/Normal.lean: a variant of normal polynomials (nonnegative coefficients with
    `aᵢ aⱼ₊₁ ≤ aᵢ₊₁ aⱼ` for `i ≤ j`, without the positive leading coefficient), the sector,
    products, and the sign-variation statements of 6.1 with `Var((X − x) A) ≤ 1`.
  - POLY/RealRoots/Isolation.lean: the transform of 5.1 under the name mobiusTransform,
    intervalSignVariations, the roots of the interval transform, Descartes' bound on an
    interval with its parity and the change of ring, the discs, both parts of the theorem of
    three circles, short intervals and termination of bisection, with the hypotheses of 5.2 and
    6.2–6.4, the last by the embedding into `ℝ`; the Bernstein basis and the Bernstein form of
    `V_{a,b}(f)` are not there.
  - POLY/RealRoots/Vincent.lean: vincent and the isolation corollary, for a simple continued
    fraction over the field with partial denominators at least `1`, as in 7.1.

## References

- A. G. Akritas, *Elements of Computer Algebra with Applications*, Wiley, 1989. Used:
  Theorem 7.3.8, p. 366.
- S. Basu, R. Pollack and M.-F. Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., Springer,
  2006; the page numbers are those of the printed volume, which differ from those of the authors'
  posted revision. Used: Theorem 2.11, p. 34, with its proof, pp. 37–39; Theorem 2.33 and Notation
  2.34, p. 44; Theorem 2.35 and Lemma 2.36, p. 45; Example 2.37, Remark 2.38, Proposition 2.39 and
  the definition of normal polynomials, p. 47; Proposition 2.40 and Lemmas 2.41–2.43, p. 48;
  Proposition 2.44, p. 49; §4.3.2, p. 127; Proposition 4.53, p. 128; Propositions 4.54–4.55, p.
  129; Theorems 4.57 and 4.58, p. 130, with the proof of 4.57, p. 131;
  Algorithm 8.18, signature through Descartes; Notation 9.3, p. 326;
  Theorem 9.4, p. 327; Corollary 9.8, p. 329; §9.2.1, p. 334; Proposition 9.20, p. 337; Remark
  9.21, p. 338; Notation 10.25 and Proposition 10.27, p. 361; Corollary 10.29 and Proposition
  10.32, p. 362; Example 10.33, p. 363; Theorem 10.44, p. 371, with its proof, pp. 371–372; Remark
  10.46, p. 372; Algorithm 10.4, pp. 373–374.
- J. Bochnak, M. Coste and M.-F. Roy, *Real Algebraic Geometry*, Springer, 1998. Used:
  Definition 1.2.1 and Theorem 1.2.2, p. 9; Proposition 6.2.6 and Corollary 6.2.7, p. 109;
  Remark 6.2.9, p. 110.
- J. M. McNamee, *Numerical Methods for Roots of Polynomials, Part I*, Elsevier, 2007. Used:
  Theorem 3.3.3, p. 56.
- M. Mignotte, *Mathematics for Computer Algebra*, Springer, 1992; the page numbers are those
  of this English edition. Used: Theorem 5.4, p. 196;
  Theorem 5.5, p. 197; Chapter 5, §4, subsection 4, pp. 198–199; Proposition 5.7, p. 199;
  Theorem 5.6, p. 202, with its proof and Lemma 5.1, pp. 202–204.
- A. Prestel and C. N. Delzell, *Positive Polynomials*, Springer, 2001. Used: Definition 1.2.8,
  p. 14; Theorem 1.2.10, pp. 14–15.

[ComputationalNumberTheory]: ../ComputationalNumberTheory/README.md
[EffectiveDiophantineMethods]: ../EffectiveDiophantineMethods/README.md
[HypergeometricMotives]: ../HypergeometricMotives/README.md
[QuadraticFormInvariantsPartII]: ../QuadraticFormInvariantsPartII/README.md
[RealAlgebraicGeometry]: ../../Completed/RealAlgebraicGeometry/README.md
[ZeroDimensionalIdeals]: ../ZeroDimensionalIdeals/README.md
