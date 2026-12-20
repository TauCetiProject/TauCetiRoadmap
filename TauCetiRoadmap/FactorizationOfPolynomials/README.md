# Roadmap: factorization of polynomials

**Summary.** This roadmap proves the theorems on which the classical algorithms for factoring
polynomials rest: over finite fields, over the integers, and over a simple algebraic extension.
It states what each algorithmic step computes and why the step is correct; running times and
executable implementations are outside it.

Over a perfect field of characteristic `p`, in particular a finite field, `f / gcd(f, f′)` is
`lc(f)` times the product of the monic irreducible factors of `f` whose multiplicity is not
divisible by `p`. The factors with multiplicity divisible by `p` are collected in a polynomial
with derivative `0`, and such a polynomial is a `p`-th power, whose root is found by taking
`p`-th roots of coefficients. This reduces the factorization of any polynomial to that of
squarefree ones.

Over a finite field `𝔽_q` the gcd of a squarefree `f` with any `P` is the product of the monic
irreducible factors of `f` dividing `P`. With `P = X^(q^i) − X` this gives distinct-degree
factorization: the successive gcds are the products of the irreducible factors of each degree.
Berlekamp's method studies the fixed points of the Frobenius `h ↦ h^q` on `𝔽_q[X]/(f)`: they form
a subalgebra whose dimension is the number of distinct monic irreducible factors of `f` (for every
nonzero `f`), every such `h` gives `f = ∏_{c ∈ 𝔽_q} gcd(f, h − c)`, the rank of `Q − I` for the
Petr–Berlekamp matrix `Q` is `deg f` minus that number, and a basis of the subalgebra separates
any two factors. Equal-degree splitting (Cantor and Zassenhaus) uses, for odd `q` and `f` a
product of `r` distinct irreducible factors of degree `d`, the gcd of `f` with
`a^((q^d − 1)/2) − 1`: the `2^r` patterns of factors are equidistributed over the residues `a`
prime to `f`, so a proportion `1 − 2^(1−r)` of them splits `f` properly. In characteristic `2`
the trace polynomial `a + a² + ⋯ + a^(2^(m−1))` takes the place of the power.

Over `ℤ` the quadratic Hensel step lifts a factorization `f ≡ g h` and a Bézout relation
`s g + t h ≡ 1` from modulus `m` to `m²` over any commutative ring, with `h` monic and no bound
on the degrees of `s` and `t`. Hensel's lemma over `ℤ` lifts a factorization `f ≡ g h` modulo
a natural number `p`, with `h` monic and `g`, `h` coprime modulo `p`, to every power of `p`, and
the lift is unique modulo that power, for prime and for composite `p`; it has a form for several
factors.
Zassenhaus's recombination theorem states that, for a prime `p` not dividing `lc(f) disc(f)`,
every divisor of a primitive `f` is, up to sign, the primitive part of the balanced residue
modulo `p^l` of `lc(f)` times a product of lifted factors, once `p^l` exceeds twice the
Landau–Mignotte bound. The Swinnerton-Dyer polynomials show
that the number of subsets to try cannot be bounded by a polynomial in the degree: the `k`-th one
is irreducible over `ℚ` of degree `2^k`, and modulo every prime its irreducible factors have
degree at most `2`.

The reduction algorithm of Lenstra, Lenstra and Lovász terminates because each exchange step
multiplies the potential `D = ∏ᵢ ‖b*ᵢ‖^(2(n−1−i))` by a factor below `3/4`, while `D ≥ 1` for a
basis with integral Gram matrix; every lattice given by a linearly independent family has an
LLL-reduced basis. Applied to the lattice of integer polynomials of degree `< j` divisible modulo
`m` by a lifted factor `u`, it replaces the search through subsets: if `u` divides the irreducible
`g` modulo `m` and `m` is large compared with `‖g‖`, then `g` divides the first vector of every
LLL-reduced basis, and for `j = deg g + 1` that vector is `± g`. Finally, for a simple extension
`L = K[y]/(P)`, the norm of a polynomial over `L` is a resultant, the norm of an irreducible
polynomial is, up to a constant factor, a power of an irreducible polynomial over `K`, and a
polynomial with squarefree norm is factored by taking gcds with the irreducible factors of its
norm (Trager's method); for separable `P` and a separable polynomial, a substitution
`x ↦ x − s α` makes the norm squarefree for all but finitely many `s`.

The neighbours are [ComputationalNumberTheory], which owns Rabin's irreducibility criterion, the
checked factor presentations and the lifting of coprime monic factors modulo prime powers;
[GeometryOfNumbersAndQuadraticArithmetic], which owns the definition of LLL-reduced bases and
their inequalities, consumed here in their Tau Ceti form; [ClassicalArithmeticCompletion], which
owns Mignotte's inequality for irreducible integer factors; [FormalLaurentPuiseux], which owns
the lifting of coprime monic factors over power series rings;
[PolynomialRemainderSequencesAndResultants], which owns the squarefree decomposition and the gcd
with the derivative over every field, of which the squarefree part of 1.0 is the case of a
perfect field (its Layer 4); and [PolynomialsOverFiniteFields], which owns the density of
irreducible polynomials and the order of a polynomial (its Layers 1 and 2).

Layers 1–3 treat finite fields, beginning with the reduction to
squarefree polynomials; Layers 4–5 treat lifting and recombination
over `ℤ`, Layers 6–7 lattice reduction and its use for factoring, and Layer 8 the norm method.
Layers 1–5 and 8 are independent of Layers 6–7.

## Conventions

- **Perfect fields.** In 1.0, `K` is a field with Mathlib's `PerfectField` and `[CharP K p]`;
  `p = 0` is allowed in the two admitted statements, and every finite field is an instance. The
  two proved statements on `p`-th powers are for a commutative ring without zero divisors with
  `[Fact p.Prime]`, `[CharP R p]` and `PerfectRing`, where the `p`-th root of an element is the
  inverse of Mathlib's `frobeniusEquiv`. The quotient `f / g` of polynomials over a field is the
  quotient of the division with remainder, with `f / 0 = 0`, and `gcd 0 0 = 0`.
- **Finite fields.** From 1.1 on in Layer 1 and in Layer 3, `K` is a field with `[Finite K]` and
  `q = Nat.card K`, as in Mathlib's divisibility criterion for `X^(qⁿ) − X`. In Layer 2, `K` is
  a field with `[Fintype K]` and `q = Fintype.card K`: the product over the elements of `K` in
  2.1 needs the instance, and so does Tau Ceti's
  `TauCeti.FiniteField.frobeniusFixedSubalgebra`, the subalgebra of the fixed points of an
  iterate of the Frobenius of a `K`-algebra, used at the first iterate; its membership lemma is
  stated with `Nat.card K`, which is `Fintype.card K`. The Frobenius of a `K`-algebra is
  Mathlib's `FiniteField.frobeniusAlgHom`. Statements about gcds and normalized factors carry
  `[DecidableEq K]`.
- **Proved and derived statements.** Seven statements of `Suggested.lean` are proved there from
  the pinned libraries; they are API and not targets, and are marked "proved" below. Three more
  are derived there from an admitted target; they are not targets either, and are marked
  "derived" below.
- **Factors.** The monic irreducible factors of `f` are the elements of Mathlib's
  `UniqueFactorizationMonoid.normalizedFactors`, a multiset with multiplicities; it is empty for
  `f = 0` and for constants. "Squarefree" is Mathlib's `Squarefree`, which excludes `0`. The gcd
  of polynomials over a field is the monic one, and `gcd 0 f` is the monic associate of `f`.
- **Natural subtraction and division.** `(q^d − 1)/2` is exact for odd `q`. In the count of
  proper splittings `r − 1` is a subtraction in `ℕ`; for `r = 0` both sides are `0`. In the rank
  theorem the two counts are added, not subtracted.
- **Congruences.** For polynomials over a commutative ring `R` and `m ∈ R`, `a ≡ b mod m` is
  written `C m ∣ a − b`. "`u` divides `g` modulo `m`" means `∃ w, C m ∣ g − u * w`, for monic
  `u` and, in 4.4, for any `u`. No quotient ring `R/(m)` appears in the statements over `ℤ`,
  except for the reductions modulo `p`, which are maps to `ZMod p`; in 4.2, `p` is any natural
  number, and `ZMod p` is `ℤ` for `p = 0` and the zero ring for `p = 1`.
- **Norms of integer polynomials.** `‖f‖²` is `∑ᵢ aᵢ²` over the coefficients, an integer;
  inequalities between norms are stated squared, in `ℤ`, where the source has square roots. The
  recombination theorem keeps the real form with `√`.
- **Resultants.** `Polynomial.resultant` of `f` and `g` is the determinant of the Sylvester
  matrix of size `natDegree f + natDegree g`; it is `1` when both are constants, also for
  `f = g = 0`.
- **Lattices.** A lattice is the `ℤ`-span of a family `b : Fin n → E` in a real inner product
  space, indexed from `0`. `b*ᵢ` is `InnerProductSpace.gramSchmidt`, unnormalized, and
  `μ_{ij} = ⟨bᵢ, b*ⱼ⟩/‖b*ⱼ‖²` is Tau Ceti's `InnerProductSpace.lllCoefficient`, which is `0`
  when `b*ⱼ = 0`. Tau Ceti's `InnerProductSpace.IsLLLReduced` includes linear independence and
  uses the Lovász condition with parameter `3/4`; von zur Gathen and Gerhard call "reduced" the
  weaker condition `‖b*ᵢ‖² ≤ 2‖b*ᵢ₊₁‖²`.
- **Simple extensions.** In Layer 8, `K` is any field, `P ∈ K[y]` is monic, and `L` is Mathlib's
  `AdjoinRoot P`, a field when `P` is irreducible, with `α` the class of `y`. The irreducibility
  of `P` is the instance `[Fact (Irreducible P)]` where it is needed.

## Layer 1: the squarefree part, gcds with a squarefree polynomial and distinct-degree factorization

### 1.0 The squarefree part over a perfect field

*Needs:* Mathlib `Polynomial.expand_contract`, `polynomial_expand_eq`,
`PerfectField.separable_of_irreducible`, `UniqueFactorizationMonoid.normalizedFactors`;
[PolynomialRemainderSequencesAndResultants] 4.2 (the gcd with the derivative over every field)
for the squarefree part.

Let `K` be a perfect field of characteristic `p` and `f = lc(f) ∏ g^(e_g)` the factorization of
a nonzero `f ∈ K[X]` into monic irreducible factors. Put `u = gcd(f, f′)` and `v = f / u`.

- **Vanishing derivative** (`Polynomial.derivative_eq_zero_iff_exists_pow_eq`, proved): over a
  commutative ring without zero divisors that is perfect of prime characteristic `p`, `f′ = 0`
  exactly when `f = h^p` for some polynomial `h` (von zur Gathen–Gerhard, (4), p. 397, over
  `𝔽_q`; open account: Shoup, Theorem 20.3, p. 527, for monic `f` over `𝔽_q`).
- **The root** (`Polynomial.map_frobeniusEquiv_symm_contract_pow`, proved): if `f′ = 0`, then
  `f = h^p` for the polynomial `h` whose `i`-th coefficient is the `p`-th root of the
  coefficient of `f` of index `i p` (open account: Shoup, (20.2) in Theorem 20.3, p. 527). It is
  Mathlib's `Polynomial.expand_contract` composed with `polynomial_expand_eq`.
- **The squarefree part** (`Polynomial.div_gcd_derivative_eq_C_mul_prod`): for every `f`, `v` is
  `lc(f)` times the product of the monic irreducible factors `g` of `f` with `p ∤ e_g` (von zur
  Gathen–Gerhard, Exercise 14.27(i), p. 426, for monic `f` over `𝔽_q`; Algorithm 14.19, p. 394, in
  characteristic `0`; open account: Shoup, Theorem 20.4, p. 527, for monic `f` over `𝔽_q`). This is
  the case of a perfect field of [PolynomialRemainderSequencesAndResultants] 4.2, which states over
  every field that, for `f ≠ 0`, `f / gcd(f, f′)` is `lc(f)` times the product of the monic
  irreducible factors `g` with `e_g g′ ≠ 0`. The statement is a target of that roadmap and is
  consumed from it; it has a Lean name here because the two statements below and the reduction are
  built on this form.
- **The `p`-th power part** (`Polynomial.gcd_derivative_div_gcd_pow_eq_prod`): for `f ≠ 0` of
  degree `n`, the quotient `w = u / gcd(u, v^n)` is the product of the `g^(e_g)` over the monic
  irreducible factors `g` of `f` with `p ∣ e_g` (von zur Gathen–Gerhard, Exercise 14.27(ii),
  p. 426).
- **Reduction to squarefree polynomials.** For `f ≠ 0` and `p` prime, `v` is squarefree, `w` has
  derivative `0`, and its `p`-th root `h` is the product of the `g^(e_g / p)` over the factors with
  `p ∣ e_g`, of degree at most `n / p`. So the monic irreducible factors of `f` are those of the
  squarefree `v` together with those of `h`, and repeating the step with `h` in place of `f` ends
  after at most `1 + log n / log p` steps (von zur Gathen–Gerhard, Exercise 14.27(iii), p. 426; open
  account: Shoup, Algorithm SFD and Theorem 20.5, p. 528). A prose corollary of the four statements
  and of unique factorization.

*Route.* The third statement, for `f ≠ 0`, is [PolynomialRemainderSequencesAndResultants] 4.2:
over a perfect field every irreducible `g` is separable, so `g′ ≠ 0`, and `e_g g′ ≠ 0` exactly
when `p ∤ e_g`. For `f = 0` both sides are `0`. The same 4.2 gives the multiplicities in `u`: a
monic irreducible factor `g` of `f` of multiplicity `e` has multiplicity `e − 1` in the monic
`u` when `p ∤ e` and `e` when `p ∣ e`, and no other irreducible polynomial divides `u`. (The
argument there: write `f = g^e a` with `g ∤ a`; by the Leibniz rule
`f′ = e g^(e−1) g′ a + g^e a′`, compare von zur Gathen–Gerhard, (2), p. 394, so `g^(e−1)`
divides `f′`, and `g^e` divides `f′` exactly when `g` divides `e g′ a`.) For the fourth
statement, `gcd(u, v^n)` is the product of the `g^(e_g − 1)` with `p ∤ e_g`, because
`e_g − 1 ≤ n`, and dividing `u` by it leaves the `g^(e_g)` with `p ∣ e_g`.

**Checks.**
- Over `𝔽_2`, `f = X² + 1 = (X + 1)²`: `f′ = 0`, `u = f`, `v = 1`, `w = f`, and the root of `w` is
  `X + 1`.
- Over `𝔽_3`, `f = X³ − 1`: `f′ = 0` and `f = (X − 1)³`.
- Over `𝔽_3`, `f = X⁶ + X³`: `f′ = 0` and `f = (X² + X)³`.
- Over `𝔽_3`, `f = X (X + 1)³`: `f′ = (X + 1)³ = u`, `v = X`, and `w = (X + 1)³` with root
  `X + 1`. The formula `u = ∏ g^(e_g − 1)` of characteristic `0` would give `(X + 1)²`.
- Over `𝔽_3`, `f = 2X² (X + 1)³ (X + 2)⁴`: `v = 2X (X + 2)` and `w = (X + 1)³`.
- Over `𝔽_2`, `f = a b² c² d⁶ e⁸` with `a = X`, `b = X + 1`, `c = X² + X + 1`,
  `d = X³ + X + 1`, `e = X³ + X² + 1`: `v = a`, `w = b² c² d⁶ e⁸` with root `b c d³ e⁴`, and the
  following steps return `b c d`, `1` and `e` (von zur Gathen–Gerhard, Exercise 14.27(iv),
  p. 426).
- A constant, `f = 3` over `𝔽_5`: `u = 1`, `v = 3` and `w = 1`, the empty product.
- `f = 0`: `u = 0` and `v = 0 / 0 = 0`, as the third statement says. The fourth excludes `f = 0`,
  where `w = 0 / gcd(0, 1) = 0` and the empty product is `1`.
- A field that is not perfect: over `𝔽_p(t)`, `f = X^p − t` is irreducible with `f′ = 0`, so
  `u = f` and `v = 1`, not `f`; and `f` is not a `p`-th power, because `t` has no `p`-th root
  (von zur Gathen–Gerhard, p. 397).

### 1.1 Gcds with a squarefree polynomial

*Needs:* Mathlib `UniqueFactorizationMonoid.normalizedFactors`, `Squarefree`,
`Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X`, and, for the number of roots,
`FiniteField.roots_X_pow_card_sub_X`.

- **The gcd formula** (`Polynomial.gcd_eq_prod_filter_normalizedFactors`): for `f` squarefree
  over a field and any `P`, `gcd(P, f)` is the product of the monic irreducible factors of `f`
  that divide `P`.
- **Factors of degree dividing `i`** (`Polynomial.gcd_X_pow_card_pow_sub_X_eq_prod`): for `f`
  squarefree over `𝔽_q` and every `i`, `gcd(X^(q^i) − X, f)` is the product of the monic
  irreducible factors of `f` whose degree divides `i` (von zur Gathen–Gerhard, Theorem 14.2,
  p. 380, for the divisibility; open account: Shoup, Theorem 19.10, p. 513).
- **The number of roots** (`Polynomial.card_roots_toFinset_eq_natDegree_gcd`): for `f ≠ 0`, the
  number of distinct roots of `f` in `𝔽_q` is `deg gcd(X^q − X, f)`.

*Route.* A squarefree `f` is, up to a unit, the product of its distinct normalized factors; an
irreducible factor divides `gcd(P, f)` exactly when it divides `P`, and the gcd is monic and
squarefree. The second statement is the first with Mathlib's divisibility criterion. For the
third, `X^q − X = ∏_{c} (X − c)` is squarefree and its gcd with `f` is the product of the
`X − c` with `f(c) = 0`; here `f` need not be squarefree, because the gcd is taken with a
squarefree polynomial.

**Checks.**
- `q = 2`, `f = X⁴ + X`, `i = 1`: the gcd with `X² − X` is `X (X + 1)`.
- `i = 0`: `X^1 − X = 0`, the gcd is the monic associate of `f`, and every degree divides `0`.
- `f = 2X` over `𝔽_3`, `P = X²`: the gcd is `X`, monic although `f` is not.
- `f = X²` is not squarefree: `gcd(X, X²) = X`, while the product of the factors of `f`
  dividing `X`, taken with multiplicity, is `X²`.
- `f = X² + 1` over `𝔽_3` has no root and `gcd(X³ − X, f) = 1`.
- `f = 0` is excluded from the number of roots: its roots are the empty multiset and
  `gcd(X^q − X, 0)` has degree `q`.

### 1.2 Distinct-degree factorization

*Needs:* 1.1.

Define `Polynomial.distinctDegreeRemainder f` by `f₀ = f` and
`f_{i+1} = fᵢ / gcd(X^(q^(i+1)) − X, fᵢ)`, and `Polynomial.distinctDegreeFactor f i` as
`gcd(X^(q^i) − X, f_{i−1})` (von zur Gathen–Gerhard, Algorithm 14.3, p. 381). The definitions
are meant for a finite `K`; they are written with `Nat.card K` and need no finiteness instance,
and over an infinite field, where `Nat.card K = 0`, they have `1 − X` in place of
`X^(q^(i+1)) − X` and, for `i ≥ 1`, of `X^(q^i) − X`. The four statements below are for a finite
`K`.

- **Remainders** (`Polynomial.distinctDegreeRemainder_eq_prod`): for `f` monic and squarefree
  and every `j`, `fⱼ` is the product of the irreducible factors of `f` of degree `> j`.
- **Factors** (`Polynomial.distinctDegreeFactor_eq_prod`): for `f` monic and squarefree and
  `i ≥ 1`, `gᵢ` is the product of the irreducible factors of `f` of degree `i` (von zur
  Gathen–Gerhard, Theorem 14.4, p. 381; open account: Shoup, §20.4.1, pp. 530–531).
- **Termination** (`Polynomial.distinctDegreeRemainder_eq_one`, derived from the first
  statement): if every irreducible factor has degree `≤ i`, then `fᵢ = 1`.
- **Completeness** (`Polynomial.prod_distinctDegreeFactor`): `∏_{i=1}^{deg f} gᵢ = f`.

*Route.* Induction on `j` with both statements: `fⱼ` is squarefree with factors of degree
`> j`, so by 1.1 its gcd with `X^(q^(j+1)) − X` collects the factors whose degree divides `j + 1`
and exceeds `j`, that is, equals `j + 1`; dividing removes them.

**Checks.**
- `q = 2`, `f = X⁴ + X`: `g₁ = X² + X`, `g₂ = X² + X + 1`, `f₂ = 1`.
- `f = 1`: every `gᵢ` and every `fᵢ` is `1`, and the product over the empty range is `1`.
- `i = 0` is excluded: `g₀ = gcd(0, f) = f`, not the empty product `1`.
- `f = X²` is not squarefree: `g₁ = X`, `f₁ = X`, `g₂ = X`, which is not the product of the
  factors of degree `2`.
- A non-monic `f = 2X` over `𝔽_3`: `f₁ = 2`, not `1`; the factors `gᵢ` are still correct.

### Dependencies

Mathlib finite fields and unique factorization of `K[X]`; for 1.0, Mathlib's perfect rings and
perfect fields and the expansion `X ↦ X^p` of polynomials with its inverse on polynomials in
`X^p`, and [PolynomialRemainderSequencesAndResultants] 4.2 for the squarefree part and the
multiplicities in `gcd(f, f′)`. 1.0 uses neither 1.1 nor 1.2; it reduces a general input to the
squarefree inputs that 1.1, 1.2 and Layers 2–3 assume. The product formula for `X^(qⁿ) − X`
over all monic irreducible polynomials is not used: 1.1 needs only the divisibility criterion.

## Layer 2: Berlekamp's algorithm

### 2.1 Berlekamp's identity

*Needs:* Tau Ceti `TauCeti.FiniteField.prod_X_sub_C_eq_X_pow_card_sub_X`.

- **The product over the constants** (`Polynomial.prod_sub_C_eq_pow_card_sub`, proved): for every
  `h ∈ 𝔽_q[X]`, `∏_{c ∈ 𝔽_q} (h − c) = h^q − h`. It is the factorization
  `∏_{c ∈ 𝔽_q} (X − c) = X^q − X`, Tau Ceti's
  `TauCeti.FiniteField.prod_X_sub_C_eq_X_pow_card_sub_X`, with `h` substituted for `X`.
- **Berlekamp's identity** (`Polynomial.prod_gcd_sub_C_eq`): if `f` is monic and
  `f ∣ h^q − h`, then `f = ∏_{c ∈ 𝔽_q} gcd(f, h − c)` (Lidl–Niederreiter, Theorem 4.1, p. 148;
  open account: Winkler's notes, p. 64, over `𝔽_p` for squarefree `f`).
- **Nontrivial splitting.** If moreover `1 ≤ deg h < deg f`, some `gcd(f, h − c)` is neither `1`
  nor `f` (Lidl–Niederreiter, p. 149, `f`-reducing polynomials). A prose corollary of the
  identity.

*Route.* The `h − c` are pairwise coprime, so the gcd of `f` with their product `h^q − h` is the
product of the gcds, and that gcd is `f`. For the corollary: if every gcd were `1` or `f`,
exactly one would be `f`, so `f ∣ h − c` with `1 ≤ deg(h − c) < deg f`.

**Checks.**
- `q = 2`, `f = X² + X`, `h = X`: `gcd(f, X) · gcd(f, X + 1) = X (X + 1)`.
- `f = X²` over `𝔽_2`, `h = 0`: the gcds are `X²` and `1`; a constant `h` never splits `f`.
- `f = 2X` over `𝔽_3` is not monic: the product of the gcds is `X`, not `f`.
- `f = 1`: every gcd is `1`.

### 2.2 The Berlekamp subalgebra

*Needs:* 2.1; Mathlib `AdjoinRoot`; Tau Ceti `TauCeti.FiniteField.frobeniusFixedSubalgebra`,
`TauCeti.FiniteField.mem_frobeniusFixedSubalgebra`.

The Berlekamp subalgebra of `𝔽_q[X]/(f)` (von zur Gathen–Gerhard, §14.8, p. 401) is the
subalgebra of the fixed points of the Frobenius: Tau Ceti's
`TauCeti.FiniteField.frobeniusFixedSubalgebra` for the `K`-algebra `AdjoinRoot f` and the first
iterate. Its membership lemma `TauCeti.FiniteField.mem_frobeniusFixedSubalgebra` says that `h`
lies in it exactly when `h^q = h`. No definition is made here.

- **Structure** (`Polynomial.mk_mem_frobeniusFixedSubalgebra_iff`): for all `f` and `h`, the
  class of `h` lies in it exactly when for every irreducible `g` and every `e` with `g^e ∣ f`
  there is a constant `c` with `g^e ∣ h − c`.
- **Dimension** (`Polynomial.finrank_frobeniusFixedSubalgebra_adjoinRoot`): for `f ≠ 0`, the
  dimension over `𝔽_q` is the number of distinct monic irreducible factors of `f`
  (Lidl–Niederreiter, pp. 149–150, the `q^k` solutions of (4.3), for squarefree `f`; open
  accounts: Shoup, §20.5, pp. 538–539, and Winkler's notes, p. 64, for squarefree `f`).

*Route.* By the Chinese remainder theorem `𝔽_q[X]/(f)` is the product of the local rings
`𝔽_q[X]/(g^e)` over the prime powers exactly dividing `f`, compatibly with the Frobenius. In a
local ring `A = 𝔽_q[X]/(g^e)` an element with `a^q = a` is a root of `∏_c (X − c)`; the factors
`a − c` are pairwise comaximal, so all but one are units and the remaining one is `0`. Hence the
fixed points in each factor are the constants, which gives the membership criterion and the
dimension. For `f = 0` the criterion reads: `h` is a constant.

**Checks.**
- `q = 2`, `f = X² + X`: all four residues satisfy `h² = h`, dimension `2`.
- `q = 2`, `f = X² + X + 1`: only `0` and `1`, dimension `1`.
- `q = 2`, `f = X²`: only `0` and `1`, dimension `1`, the number of distinct factors; the
  number of factors with multiplicity is `2`.
- `f = 0`: the subalgebra is `𝔽_q`, of dimension `1`, while `0` has no normalized factors; the
  dimension formula excludes `f = 0`.
- A unit `f`: the quotient is the zero ring, of dimension `0`.

### 2.3 The Petr–Berlekamp matrix

*Needs:* 2.2; Mathlib `AdjoinRoot.powerBasis'` and the rank of a matrix.

Define `Polynomial.berlekampMatrix f hf` for monic `f` of degree `n` as the matrix `Q` of the
Frobenius in the basis `1, x, …, x^(n−1)` of `𝔽_q[X]/(f)` (von zur Gathen–Gerhard, §14.8, p. 402).

- **Rank** (`Polynomial.rank_berlekampMatrix_sub_one_add_card`): for `f` monic, the rank of
  `Q − I` plus the number of distinct monic irreducible factors of `f` is `deg f`
  (Lidl–Niederreiter, p. 150, for squarefree `f`; open account: Winkler's notes, Theorem 5.1.2,
  p. 65, for the kernel of `Q − I`).
- **Irreducibility.** A monic squarefree `f` of degree `n ≥ 1` is irreducible exactly when
  `Q − I` has rank `n − 1` (von zur Gathen–Gerhard, (9), p. 402). A prose corollary of the rank
  formula.

*Route.* The kernel of the Frobenius minus the identity is the Berlekamp subalgebra; rank plus
nullity, and 2.2. For the corollary: a squarefree polynomial of positive degree is irreducible
exactly when it has one monic irreducible factor.

**Checks.**
- `q = 2`, `f = X² + X + 1`: `x² = x + 1`, `Q − I` has a single nonzero entry, rank `1`.
- `q = 2`, `f = X² + X`: `Q = I`, rank `0`, two factors.
- `f = 1`: the matrix is empty, rank `0`, no factors.
- `f = X²` over `𝔽_2` is not squarefree: the rank is `1 = n − 1` and `f` is reducible.
- `n = 0` is excluded from the criterion: `f = 1` has rank `0 = 0 − 1` in `ℕ` and is a unit.

### 2.4 Separation of the factors

*Needs:* 2.2.

- **A basis separates the factors** (`Polynomial.exists_basis_separates`): for every `f`, any
  basis of the Berlekamp subalgebra, and distinct monic irreducible factors `g₁ ≠ g₂` of `f`,
  some basis element is congruent to constants `c₁ ≠ c₂` modulo `g₁` and `g₂`
  (Lidl–Niederreiter, p. 151, for monic squarefree `f`; open account: Winkler's notes,
  Lemma 5.1.1, p. 64, for the existence of a separating element).

*Route.* By 2.2 every element of the subalgebra is congruent to a constant modulo each
irreducible factor of `f`, and these constants are arbitrary at distinct factors. The elements
whose constants at `g₁` and `g₂` agree form a proper subspace, so some basis element lies
outside it.

**Checks.**
- `q = 2`, `f = X² + X`, basis `1, x`: `x` is `0` modulo `X` and `1` modulo `X + 1`.
- The basis element `1` separates nothing: its constants are equal.
- `q = 2`, `f = X² (X + 1)`, not squarefree: the subalgebra has the basis `1, x²`, and `x²` is
  `0` modulo `X` and `1` modulo `X + 1`.
- `q = 3`, `f = 2X² + 2X`, not monic: all nine residues are fixed, and in the basis `1, x` the
  element `x` is `0` modulo `X` and `2` modulo `X + 1`.
- `f = X²` over `𝔽_2` has one distinct factor, and `f = 0` has none: nothing to separate.

### Dependencies

Layer 1 is not used. Mathlib `AdjoinRoot`, the Chinese remainder theorem for pairwise coprime
polynomials, and matrices of linear maps; Tau Ceti `TauCeti/FieldTheory/Finite/Frobenius.lean`
and `TauCeti/FieldTheory/Finite/ProdXSubC.lean`.

## Layer 3: equal-degree splitting

### 3.1 The sign of a residue

*Needs:* Mathlib finite fields (the quotient by an irreducible polynomial of degree `d` is a
field with `q^d` elements, whose unit group is cyclic); 1.1 for the prose step.

- **The dichotomy** (`Polynomial.xor_dvd_pow_sub_one_dvd_pow_add_one`): for `q` odd, `g`
  irreducible of degree `d` and `g ∤ a`, with `e = (q^d − 1)/2`, exactly one of `g ∣ a^e − 1`
  and `g ∣ a^e + 1` holds (von zur Gathen–Gerhard, Lemma 14.7, p. 384; open account: Shoup,
  §20.4.2, p. 536).
- The gcd of a squarefree `f` with `a^e − 1` is the product of the irreducible factors `g` of
  `f` with `g ∣ a^e − 1`: the gcd formula of 1.1. A prose step.

**Checks.**
- `q = 3`, `g = X`, `e = 1`: `a = 1` gives `g ∣ a − 1`, `a = 2` gives `g ∣ a + 1`.
- `g ∣ a` is excluded: then `g` divides neither.
- `q = 4`, `g` irreducible of degree `2`, `e = 7`: for `14` of the `15` units `a^7 ≠ 1 = −1`.

### 3.2 Equidistribution and the proportion of proper splittings

*Needs:* 3.1; the gcd formula of 1.1, for the proper splittings; the Chinese remainder theorem.

- **Coprime residues** (`Polynomial.ncard_degree_lt_isCoprime`): for `f` monic and squarefree,
  the number of `a` with `deg a < deg f` that are coprime to `f` is `∏_g (q^(deg g) − 1)` over
  the irreducible factors `g` of `f`.
- **Equidistribution** (`Polynomial.ncard_signs_mul_two_pow`): let `q` be odd, `f` monic and
  squarefree with `r` irreducible factors, all of degree `d`, and `S` a set of polynomials. The
  number of coprime residues `a` for which the factors of `f` dividing `a^((q^d−1)/2) − 1` are
  exactly those in `S`, multiplied by `2^r`, is `(q^d − 1)^r` (von zur Gathen–Gerhard,
  Lemma 14.7 with the Chinese remainder theorem, p. 384; open account: Shoup, §20.4.2,
  pp. 535–536, in the language of random residues).
- **Proper splittings** (`Polynomial.ncard_proper_mul_two_pow`): under the same hypotheses the
  number of coprime residues for which `gcd(a^((q^d−1)/2) − 1, f)` is neither `1` nor `f`,
  multiplied by `2^(r−1)`, is `(2^(r−1) − 1)(q^d − 1)^r`; the proportion is `1 − 2^(1−r)` (von zur
  Gathen–Gerhard, Theorem 14.9, p. 385).

*Route.* The residues coprime to `f` correspond to tuples of nonzero elements of the fields
`𝔽_q[X]/(g)`; in each field half of the nonzero elements have `y^e = 1`. A splitting is
improper exactly for the patterns `S = ∅` and `S =` all factors, because by the gcd formula of
1.1 the gcd is the product of the factors in the pattern.

**Checks.**
- `q = 3`, `f = X (X + 1)`, `d = 1`, `r = 2`: four coprime residues, one for each pattern, two
  proper splittings.
- `r = 1`: no proper splitting, and `2^0 − 1 = 0`.
- `r = 0`, `f = 1`: the only residue is `0`, coprime to `1`, with the empty pattern; the count
  of proper splittings is `0`.
- Only the factors of `f` in `S` matter: for `q = 3`, `f = X (X + 1)`, the sets `{X}` and
  `{X, X + 2}` give the same residue, one of the four.
- Factors of different degrees: `q = 3`, `f = X (X² + 1)`, exponent `4`: the patterns `{X}` and
  `{X, X² + 1}` occur `8` times each and the other two never.

### 3.3 Characteristic two

*Needs:* 3.1 (the field `𝔽_q[X]/(g)`); Mathlib `CharP`.

- **The trace dichotomy** (`Polynomial.xor_dvd_sum_pow_two_pow`): let `K` have characteristic
  `2`, `g` be irreducible with `q^(deg g) = 2^m`, and `T = ∑_{i<m} a^(2^i)`. For every `a`
  exactly one of `g ∣ T` and `g ∣ T + 1` holds (von zur Gathen–Gerhard, Exercise 14.16,
  pp. 423–424; open account: Shoup, §20.4.2, (20.4), p. 532).
- **Equidistribution** (`Polynomial.ncard_trace_pattern_mul_two_pow`): for `f` monic and
  squarefree with `r` irreducible factors, all of degree `d`, `q^d = 2^m`, and a set `S` of
  polynomials, the number of `a` with `deg a < deg f` for which the factors of `f` dividing `T`
  are exactly those in `S`, multiplied by `2^r`, is `q^(deg f)`.

*Route.* On the field with `2^m` elements `T` is the absolute trace, an `𝔽_2`-linear surjection
to `𝔽_2`, since `T² + T = a^(2^m) + a = 0` and `T` has degree `2^(m−1)` as a polynomial in `a`.

**Checks.**
- `q = 2`, `f = X (X + 1)`, `m = 1`, `T = a`: the four residues give the four patterns.
- `q = 4`, `d = 1`, `m = 2`: `T = a + a²`, the trace from `𝔽_4` to `𝔽_2`.
- A wrong length: `q = 2`, `g = X³ + X + 1`, `m = 2`: for `6` of the `8` residues `a + a²` is
  congruent to neither `0` nor `1`.

### Dependencies

1.1 for the gcd; Mathlib finite fields. Layer 2 is not used.

## Layer 4: Hensel lifting of factorizations

### 4.1 The quadratic Hensel step

*Needs:* Mathlib division by monic polynomials.

- **The Hensel step** (`Polynomial.exists_hensel_step`): let `R` be a commutative ring, `m ∈ R`,
  and `f, g, h, s, t ∈ R[X]` with `f ≡ g h` and `s g + t h ≡ 1` modulo `m`, `h` monic and
  `deg f = deg g + deg h`. Then there are
  `g', h', s', t'` with `f ≡ g' h'` and `s' g' + t' h' ≡ 1` modulo `m²`, congruent to
  `g, h, s, t` modulo `m`, with `h'` monic, `deg g' = deg g` and `deg h' = deg h` (von zur
  Gathen–Gerhard, Algorithm 15.10, pp. 445–446, and Theorem 15.11, p. 446, whose input
  specification also has `lc(f)` not a zero divisor modulo `m` and bounds for `deg s` and
  `deg t`).

*Route.* With `e = f − g h`, divide `s e` by `h`: `s e = q h + r`. Put `g* = g + t e + q g` and
`h' = h + r`; then `h'` is monic of degree `deg h` and `f ≡ g* h'` modulo `m²`. Because `h'` is
monic, the coefficient of `g* h'` at `j + deg h` is, modulo `m²`, that of `g*` at `j` when `j` is
the largest index at which `g*` is not `≡ 0`; since `f` has no coefficient above
`deg f = deg g + deg h`, the coefficients of `g*` above `deg g` are divisible by `m²`, and its
coefficient at `deg g` is `≡ lc(f)` modulo `m²`. Let `g'` be `g*` with the coefficients above
`deg g` discarded and, when `f ≠ 0`, the coefficient at `deg g` replaced by `lc(f)`; then
`g' ≡ g*` modulo `m²` and `deg g' = deg g` (for `f = 0` both `g` and `h` are constants). With
`b = s g' + t h' − 1` divide `s b = c h' + d` and put `s' = s − d`, `t' = t − t b − c g'`, so
that `s' g' + t' h' − 1 = −b²`. No condition on `lc(f)` and no bound on `deg s` and `deg t` is
used.

**Checks.**
- `f = X⁴ − 1`, `m = 5`, `g = X³ + 2X² − X − 2`, `h = X − 2`, `s = −2`, `t = 2X² − 2X − 1`: the
  step gives `g' ≡ X³ + 7X² − X − 7`, `h' ≡ X − 7` modulo `25`, and a second step `h'' ≡ X − 182`
  modulo `625`.
- `m = 0`: the hypotheses say `f = g h` and `s g + t h = 1`, and the conclusion is the same.
- `m ∣ lc(f)` is allowed: `f = 2X² + 3X + 2`, `m = 2`, `g = 2X + 1`, `h = X`, `s = 1`, `t = 0`
  give `g' = 2X + 3`, `h' = X + 2`, `s' = 3`, `t' = −4X − 6`, with
  `g' h' = 2X² + 7X + 6 ≡ f` and `s' g' + t' h' = −4X² − 8X − 3 ≡ 1` modulo `4`.
- `m = 1`: every congruence holds; the conclusion keeps `h'` monic of the degree of `h`.
- The naive lift `g + t e`, `h + s e` in the first example has degrees `4` and `2`, not `3`, `1`.

### 4.2 Hensel's lemma over the integers

*Needs:* Mathlib division by monic polynomials; Tau Ceti
`IsCoprime.eq_zero_of_mul_add_mul_eq_zero` for uniqueness; 4.1 for the lift with cofactors.

- **Existence** (`Polynomial.exists_hensel_lift_int`): let `p` be a natural number, prime or
  not, and `f, g, h ∈ ℤ[X]` with `f ≡ g h mod p`, `h` monic, and `g`, `h` coprime modulo `p`.
  For every `k` there are `gₖ, hₖ` with `f ≡ gₖ hₖ mod p^k`, `gₖ ≡ g` and `hₖ ≡ h` modulo `p`,
  `hₖ` monic and `deg hₖ = deg h` (von zur Gathen–Gerhard, Theorem 15.12, p. 447, for `p ≠ 0`
  and `k ≥ 1`, under the input specification of Algorithm 15.10, pp. 445–446, which includes
  `deg f = deg g + deg h` and `lc(f)` not a zero divisor modulo `p`).
- **Uniqueness** (`Polynomial.hensel_lift_int_unique`): for every natural number `p` and
  `g`, `h` coprime modulo `p`, two such lifts, with monic second factors of degree `deg h`, are
  congruent modulo `p^k` (after von zur Gathen–Gerhard, Theorem 15.14, p. 448, which assumes
  equal leading coefficients and degrees for both factors).

The case of monic `f` and monic `g` is [ComputationalNumberTheory] 1.26: for `k ≥ 1`, a monic
`f ∈ ℤ[X]` and a factorization of `f` modulo `p` into coprime monic `g₀`, `h₀`, there is exactly
one pair of monic polynomials over `ZMod (p ^ k)` with product `f` and reductions `g₀`, `h₀`. It
is not used here. Beyond it, 4.2 allows `f` and `g` that are not monic, including the case
`p ∣ lc(f)`, and a modulus `p` that is not prime; where 4.1 applies its route produces the
Bézout cofactors of the lifts.

*Route.* A Bézout relation `s g + t h ≡ 1` modulo `p` exists by coprimality. Induct on `k ≥ 1`:
write `f − gₖ hₖ = p^k e`, let `b` be an integer polynomial of degree `< deg h` congruent
modulo `p` to the remainder of `s e` by `h`; then `h` divides `e − b g` modulo `p`, say
`e − b g ≡ a h`, and `gₖ + p^k a`, `hₖ + p^k b` is a lift modulo `p^(k+1)`. The step uses the
Bézout relation and division by a monic polynomial only, so `p` need not be prime, as in the
source. The statement goes beyond the source: it needs neither `deg f = deg g + deg h` nor a
condition on `lc(f)`, and it admits the trivial cases `p = 0` and `k = 0`. When
`deg f = deg g + deg h`, iterating 4.1 from `m = p` gives lifts modulo `p^(2^i)` with their
cofactors and with `deg gₖ = deg g`, as in the source. Tau Ceti's
`IsCoprime.exists_mem_degreeLT_mul_add_mul_eq` is the correction `a h + b g = e` over a
commutative ring with degree bounds on both `a` and `b`, for `e` of degree below the sum of the
degrees; the step above has no bound on the degree of `e` and bounds `b` only, so it uses
division by `h` instead. For uniqueness, induct on the exponent: if the two lifts agree modulo
`p^j` with `1 ≤ j < k`, write `g₁ − g₂ = p^j A` and `h₁ − h₂ = p^j B` with `deg B < deg h`; then
`h A + g B ≡ 0` modulo `p`, and Tau Ceti's `IsCoprime.eq_zero_of_mul_add_mul_eq_zero`, for the
monic `h` coprime to `g` over `ZMod p`, gives `A ≡ B ≡ 0` modulo `p`. That lemma holds over
every commutative ring, so `p` need not be prime; for `p = 0` the two lifts are equal to `g`,
`h`, and for `p = 1` every congruence holds.

**Checks.**
- `f = X⁴ − 1`, `p = 5`: the root `2` lifts to `7` modulo `25` and `182` modulo `625`.
- `k = 0`: every pair with a monic second factor of degree `deg h` congruent to `g`, `h` modulo
  `p` is a lift modulo `1`.
- `k = 1`: `g`, `h` themselves are a lift.
- Not coprime: `X² = X · X = (X + 2)(X + 2)` modulo `4`, two lifts of `X · X` modulo `2`.
- `p ∣ lc(f)` is allowed: `f = 2X² + X`, `p = 2`, `g = 1`, `h = X` has the lift
  `(2X + 1) · X` modulo every `2^k`, whose first factor has a larger degree than `g`.
- A composite modulus: `p = 6`, `f = X² + 3X + 8`, `g = X + 1`, `h = X + 2`, coprime because
  `h − g = 1`: the lift modulo `36` is `(X + 7)(X − 4)`.
- Uniqueness for a composite modulus: `p = 6`, `k = 2`, `g = X + 1`, `h = X + 2`. The pairs
  `X + a`, `X + b` modulo `36` with `a ≡ 1`, `b ≡ 2` modulo `6` and the product of the lift
  above have `a + b ≡ 3` and `a b ≡ 8` modulo `36`, and `(a, b) = (7, 32)` is the only one of
  the `36`.
- `p = 0`: the hypothesis says `f = g h`, and `g`, `h` is a lift for every `k`.
- `p = 1`: every congruence holds, and `g`, `h` is a lift.

### 4.3 Several factors

*Needs:* 4.2; the truncation step of the route of 4.1.

- **Multifactor lifting** (`Polynomial.exists_hensel_lift_int_prod`): let `p` be prime,
  `p ∤ lc(f)`, and `f ≡ lc(f) ∏ᵢ uᵢ mod p` with the `uᵢ` monic and pairwise coprime modulo `p`,
  over a finite index type. For every `k` there are monic `vᵢ ≡ uᵢ mod p` with
  `deg vᵢ = deg uᵢ` and `f ≡ lc(f) ∏ᵢ vᵢ mod p^k` (von zur Gathen–Gerhard, Algorithm 15.17,
  p. 450, and Theorem 15.18, p. 451; open account: Winkler's notes, Theorem 5.2.2, p. 67, for
  primitive squarefree `f`).

For monic `f`, [ComputationalNumberTheory] 1.26 states the lifting of a finite pairwise coprime
monic factorization over `ZMod (p ^ k)`. 4.3 adds the leading coefficient `lc(f)` prime to `p`,
and for `k ≥ 1` it is one step from 1.26 by rescaling: since `p ∤ lc(f)` and
`deg f = ∑ᵢ deg uᵢ`, there is a monic `F ∈ ℤ[X]` with `lc(f) F ≡ f` modulo `p^k`, obtained from
`f` with the inverse of `lc(f)` modulo `p^k`; then `F ≡ ∏ᵢ uᵢ` modulo `p`, and the pairwise
lifting theorem of 1.26 for `F` gives monic `vᵢ` with `F ≡ ∏ᵢ vᵢ`, hence `f ≡ lc(f) ∏ᵢ vᵢ`,
modulo `p^k`. One proof serves both roadmaps. The route below goes through 4.2 instead and
does not use 1.26.

*Route.* Induction on the number of factors. Since `p ∤ lc(f)` and the `uᵢ` are monic,
`deg f = ∑ᵢ deg uᵢ`. Split off one monic factor `u` by 4.2 from `g = lc(f)` times the product of
the others: `f ≡ gₖ vₖ` modulo `p^k` with `vₖ` monic of degree `deg u`. 4.2 does not control the
degree of `gₖ`; as in the route of 4.1, because `vₖ` is monic the coefficients of `gₖ` above
`deg f − deg u` are divisible by `p^k` and the one at `deg f − deg u` is `≡ lc(f)`, so `gₖ` can
be replaced by a polynomial of that degree with leading coefficient `lc(f)`, congruent to it
modulo `p^k`. This polynomial satisfies the hypotheses for the remaining factors, with the same
leading coefficient, and the induction hypothesis applies to it.

**Checks.**
- The empty family: `f ≡ lc(f) mod p` with `p ∤ lc(f)` forces `f` to be constant, and the
  conclusion holds.
- One factor: `v = f / lc(f)` modulo `p^k`, the inverse of `lc(f)` taken modulo `p^k`.
- `f = X² − 1`, `p = 3`, `u = (X − 1, X + 1)`: `v = u` for every `k`.
- `f = X²`, `u = (X, X)`, `p = 2` is excluded: the factors are not coprime.
- `p ∤ lc(f)` is needed: `f = 2X + 2 ≡ 2 · X` modulo `2`, and no monic `v = X + 2b` has
  `f ≡ 2 v` modulo `4`.

### 4.4 Divisibility modulo `p` and modulo `p^l`

*Needs:* Mathlib `Squarefree` and Bézout's identity for coprime polynomials over a field.

- **Transfer** (`Polynomial.exists_C_pow_dvd_sub_mul_of_dvd`): let `p` be prime, `f ∈ ℤ[X]`
  squarefree modulo `p`, `g ∣ f` in `ℤ[X]`, and `u ∈ ℤ[X]` any polynomial. If `u` divides `f`
  modulo `p^l` and divides `g` modulo `p`, then `u` divides `g` modulo `p^l` (von zur
  Gathen–Gerhard, Corollary 15.15, p. 449, which also assumes `p ∤ lc(f)`, `l ≥ 1`, and `u`
  monic and nonconstant; open account: Lenstra–Lenstra–Lovász, (2.5), p. 526, for `u` monic and
  irreducible modulo `p` with `u²` not dividing `f` modulo `p`).

*Route.* The route differs from the source, which lifts `g ≡ u v` by 4.2 and compares two lifts
by uniqueness, and for that needs `u` monic. Write `f = g q`. Modulo `p`, `u` divides `g`, and
`g q` is squarefree, so `u` and `q` have no common irreducible factor and `s u + t q ≡ 1`
modulo `p` for some `s, t ∈ ℤ[X]`. The `l`-th power of `s u + t q − 1` is divisible by `p^l`,
and expanding it gives `S u + T q ≡ 1` modulo `p^l`. With `f ≡ u w` modulo `p^l`,
`g ≡ g S u + T g q = g S u + T f ≡ u (g S + T w)` modulo `p^l`. No property of `u` is used: the
statement goes beyond the source for `u` not monic, for constant `u`, and for `p ∣ lc(f)`.

**Checks.**
- `f = g = X² − 1`, `p = 3`, `u = X − 1`: trivially.
- `l = 0`: the conclusion holds for every `u`.
- `l = 1`: the conclusion is the second hypothesis.
- `p ∣ lc(f)` is allowed: `f = g = (2X + 1)(X + 1)`, `p = 2`, `u = X + 1`.
- `u` not monic, with `p ∣ lc(u)`: `f = X² − 1`, `g = X − 1`, `p = 3`, `l = 2`,
  `u = 3X² + X − 4 = (3X + 4)(X − 1)`. Since `(3X + 4)(6X + 7) ≡ 1` modulo `9`, `u` divides
  `f` modulo `9`, and `g ≡ u · (6X + 7)` modulo `9`.
- `f = (X − 1)(X − 6)`, `p = 5`, `g = X − 1`, `u = X − 6`: `u` divides `f` modulo `25` and `g`
  modulo `5`, but not `g` modulo `25`; `f` is not squarefree modulo `5`.

### Dependencies

Mathlib polynomial division; Tau Ceti `TauCeti/RingTheory/Polynomial/DegreeLT.lean` for the
uniqueness of a Bézout relation with a degree bound (4.2). No roadmap is consumed: the routes
of 4.2 and 4.3 go through division by monic polynomials and the construction of 4.1.
[ComputationalNumberTheory] 1.26 is their monic case, read over `ZMod (p ^ k)` (see 4.2), and
4.3 follows from it by a rescaling with the inverse of `lc(f)` (see 4.3); 1.26a is its form
over complete discrete valuation rings.
[FormalLaurentPuiseux] 5.2 is the same lifting for the `t`-adic filtration of a power series
ring, for monic factors.
For monic `f` and monic `g` the classes modulo `p^k` of the lifts of 4.2 are the pair of 1.26,
and the uniqueness of 4.2 is its uniqueness read in `ℤ[X]`.

## Layer 5: recombination of lifted factors and the Swinnerton-Dyer polynomials

### 5.1 Balanced residues and the divisor bound

*Needs:* Mathlib `Int.bmod`, `Polynomial.discr`,
`Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff`,
`Polynomial.norm_coeff_le_choose_mul_mahlerMeasure_of_one_le_mahlerMeasure`; Tau Ceti
`Polynomial.separable_map_zmod_iff_not_dvd_discr`.

Define `Polynomial.balancedMod M f` by replacing every coefficient of `f ∈ ℤ[X]` by its
representative in `[−M/2, M/2)`.

- **Coefficients** (`Polynomial.coeff_balancedMod`, proved): the `i`-th coefficient is
  `Int.bmod (f.coeff i) M`.
- **Recovery** (`Polynomial.balancedMod_eq_of_dvd_sub`, proved): if `a ≡ b mod M` and
  `2 |bᵢ| < M` for all `i`, then `balancedMod M a = b`. Tau Ceti's
  `Polynomial.eq_of_map_zmod_eq_of_abs_coeff_le` (`TauCeti/Algebra/Polynomial/Map/ZMod.lean`) is
  the same uniqueness of representatives of absolute value at most `B` modulo `n > 2B`.
- If `p ∤ lc(f) · disc(f)`, then `f` is squarefree modulo `p`: Tau Ceti's separability criterion.
  A prose step.
- **The divisor bound of Landau and Mignotte.** If `f = g q` in `ℤ[X]` with `f ≠ 0`, then every
  coefficient `c` of `g` satisfies `|c| ≤ 2^(deg f) ‖f‖₂`, hence
  `|lc(q) · c| ≤ |lc(f)| · 2^(deg f) ‖f‖₂` (open account: Klüners, Theorem 1, p. 3). A prose step
  from the two Mathlib inequalities for the Mahler measure: Landau's inequality and the binomial
  bound for the coefficients of a factor. Tau Ceti's Gelfond bound
  `Polynomial.prod_supNorm_le_two_pow_mul_supNorm_prod` for the largest coefficients of the factors
  of a complex polynomial gives the same step, since the largest coefficient of a nonzero integer
  polynomial is at least `1` in absolute value.

*Route.* For the bound: the Mahler measure `M(q)` of a nonzero integer polynomial is at least
`1`, so the coefficients of `g` are at most `2^(deg g) M(g q)`, and `M(f) ≤ ‖f‖₂`; `lc(q)`
divides `lc(f)`.

**Checks.**
- `balancedMod 7 (5X + 10) = −2X + 3`.
- `M = 0`: `balancedMod 0 f = f`.
- `M = 1`: `balancedMod 1 f = 0`.
- `M = 2`, `b = X`: `2 · 1 < 2` fails, and `balancedMod 2 X = −X`, since the residues modulo `2`
  are `−1` and `0`.
- `f = X² + 2`, `p = 2`: `disc(f) = −8`, and `f ≡ X²` is not squarefree modulo `2`.

### 5.2 Zassenhaus recombination

*Needs:* 4.4 (or 4.2 with uniqueness), 5.1; Mathlib `Polynomial.primPart` and primitive
polynomials.

- **Recombination** (`Polynomial.exists_finset_associated_primPart_balancedMod`): let `f ∈ ℤ[X]` be
  primitive, `p` a prime with `p ∤ lc(f) · disc(f)`, and `l` such that
  `2 |lc(f)| · 2^(deg f) ‖f‖₂ < p^l`. Let `f ≡ lc(f) ∏ᵢ uᵢ mod p^l` with the `uᵢ` monic and
  irreducible modulo `p`, over a finite index type. Then for every divisor `g` of `f` in `ℤ[X]`
  there is a set `S` of indices such that the primitive part of the balanced residue modulo `p^l` of
  `lc(f) ∏_{i ∈ S} uᵢ` is associated to `g` (von zur Gathen–Gerhard, Algorithm 15.19, p. 453, and
  Theorem 15.20, p. 454; open accounts: Klüners, §2, pp. 2–3, for monic `f`, and Winkler's notes,
  the Berlekamp–Hensel algorithm, p. 69).

*Route.* Write `f = g q`. Modulo `p` the factorization of `f` is unique and squarefree, so the
reduction of `g` is its leading coefficient times `∏_{i ∈ S} uᵢ`; by uniqueness of Hensel lifts
the same holds modulo `p^l`. Then `lc(q) g ≡ lc(f) ∏_{i ∈ S} uᵢ mod p^l`, the coefficients of
`lc(q) g` are below `p^l/2` in absolute value by 5.1, and the balanced residue is `lc(q) g`,
whose primitive part is `± g` because every divisor of a primitive polynomial is primitive. The
hypothesis `p ∤ disc(f)` forces `f` to be squarefree; irreducibility of `g` is not needed.

**Checks.**
- `f = X² − 1`, `p = 3`, `l = 3` (`2 · 4 · √2 < 27`): the subsets give `1`, `X − 1`, `X + 1`,
  `X² − 1`.
- `g = ± 1`: the empty set, the balanced residue of `lc(f)`, of primitive part `1`.
- `f = X² + 2`, `p = 3`, `l = 1`: the bound `2 · 4 · √5 < 3` fails, and the candidates
  `1, X − 1, X + 1, X² − 1` do not contain `f`.
- `f = 2X² + 2` is not primitive: its divisor `2` is not associated to a primitive part.

### 5.3 The Swinnerton-Dyer polynomials

*Needs:* Mathlib `Polynomial.resultant`, `Nat.nth`; Tau Ceti
`TauCeti.Multiquadratic.card_aut_adjoin_sqrt_primes`.

Define `Polynomial.swinnertonDyer k ∈ ℤ[X]` by `S₀ = X` and
`S_{k+1}(x) = Res_y(y² − p_k, S_k(x + y))`, where `p₀ = 2, p₁ = 3, …` are the primes (von zur
Gathen–Gerhard, §15.3, p. 441).

- **Product form** (`Polynomial.map_swinnertonDyer_real`): over `ℝ`,
  `S_k = ∏_ε (X + ∑_{i<k} εᵢ √pᵢ)` over the `2^k` sign patterns.
- **Monic** (`Polynomial.swinnertonDyer_monic`, derived from the product form): `S_k` is monic.
- **Degree** (`Polynomial.natDegree_swinnertonDyer`, derived from the product form): `S_k` has
  degree `2^k`.
- **Irreducibility** (`Polynomial.irreducible_map_swinnertonDyer_rat`): `S_k` is irreducible
  over `ℚ`.
- **Factors modulo `p`**
  (`Polynomial.natDegree_le_two_of_mem_normalizedFactors_swinnertonDyer`): for every prime `p`,
  every irreducible factor of `S_k` modulo `p` has degree at most `2`.
- **Number of factors.** Modulo every prime, `S_k` has at least `2^(k−1)` irreducible factors,
  counted with multiplicity. A prose corollary of the degree and of the bound for the factors
  (open account: Klüners, p. 3, for the polynomials of degree `2^ℓ` with Galois group
  `(ℤ/2)^ℓ`).

*Route.* The resultant with `y² − p_k` is the product over the two roots, which gives the
product form by induction, in any domain containing square roots of the primes. Over `ℚ`, the
field generated by `√p₀, …, √p_{k−1}` has degree `2^k` and its `2^k` automorphisms act by sign
changes (Tau Ceti), so the root `∑ √pᵢ` has `2^k` distinct conjugates. Modulo `p`, the square
roots of the `pᵢ` lie in `𝔽_{p²}`, so `S_k` splits there and its irreducible factors over `𝔽_p`
have degree `≤ 2`; `2^k` is the sum of at most `2` per factor.

**Checks.**
- `S₁ = X² − 2`.
- `S₂ = X⁴ − 10X² + 1`.
- `S₂` modulo `3` is `(X² + 1)²`, two quadratic factors with multiplicity.
- `S₂` modulo `2` is `(X + 1)⁴`: four factors with multiplicity.
- `k = 0`: `S₀ = X`, and `2^(0−1) = 1` in `ℕ`.
- `X⁴ + X + 1` is irreducible modulo `2`: the degree bound is special to these polynomials.

### Dependencies

Layer 4. Tau Ceti `TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean`,
`TauCeti/NumberTheory/Multiquadratic/Prime/GaloisGroup.lean` and, for the alternative route to
the divisor bound, `TauCeti/Analysis/Polynomial/SupNorm/Factor.lean` and
`TauCeti/Analysis/Polynomial/SupNorm/MahlerMeasure.lean` (`‖f‖_∞ ≤ 2^(deg f) M(f)`); Mathlib
Mahler measure.

## Layer 6: the reduction algorithm of Lenstra, Lenstra and Lovász

The definitions of the Gram–Schmidt coefficients and of LLL-reduced families and the inequalities
for reduced bases are those of [GeometryOfNumbersAndQuadraticArithmetic] 5.1.1–5.1.4; Tau Ceti
has them as `InnerProductSpace.lllCoefficient`, `InnerProductSpace.IsLLLReduced` and
`InnerProductSpace.IsLLLReduced.norm_sq_le_two_pow_mul_norm_sq`
(`TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.lean`), and this roadmap uses them in that
form. This layer proves what the algorithm does to a basis (open account: Lenstra–Lenstra–Lovász,
(1.15)–(1.25), pp. 518–522).

### 6.1 Size reduction

*Needs:* Mathlib `InnerProductSpace.gramSchmidt`; Tau Ceti
`InnerProductSpace.gramSchmidt_eq_iff_sub_mem_span_Iio`, `InnerProductSpace.lllCoefficient`.

- **Invariance.** For any family `b`, `j < i` and real `c`, replacing `bᵢ` by `bᵢ + c bⱼ` does
  not change the Gram–Schmidt vectors. A prose step from Tau Ceti's
  `InnerProductSpace.gramSchmidt_eq_iff_sub_mem_span_Iio`
  (`TauCeti/Analysis/InnerProductSpace/GramSchmidt/Unitriangular.lean`): two families have the
  same Gram–Schmidt vectors exactly when each difference `b'ₖ − bₖ` lies in the span of the
  `bₗ` with `l < k`.
- **Size reduction** (`exists_sizeReduced`): for `b` linearly independent there is a linearly
  independent `b'` with the same `ℤ`-span and the same Gram–Schmidt vectors and with
  `|μ'_{ij}| ≤ 1/2` for all `j < i` (von zur Gathen–Gerhard, Algorithm 16.10, step 3, p. 478;
  open account: Lenstra–Lenstra–Lovász, (1.15)–(1.21), pp. 518–520).

*Route.* Reduce `bᵢ` against `b_{i−1}, …, b₀` in this order with nearest integers; by the
invariance the Gram–Schmidt vectors stay the same, and a step with `bⱼ` changes `μ_{il}` only
for `l ≤ j`.

**Checks.**
- `b = ((1, 0), (3/2, 1))`: `μ₁₀ = 3/2`, and `b₁ − 2 b₀ = (−1/2, 1)` has `μ = −1/2`.
- The bound `1/2` is attained and cannot be improved to a strict inequality.
- A non-integer multiple leaves the lattice: `(1, 0), (1/2, 1)` and `(1, 0), (0, 1)` have the
  same Gram–Schmidt vectors and different `ℤ`-spans.

### 6.2 The exchange step and the potential

*Needs:* 6.1; Mathlib `Equiv.swap`, `Matrix.gram`,
`InnerProductSpace.gramSchmidt_orthogonal`; Tau Ceti `Matrix.one_le_det_of_map_eq_gram`,
`TauCeti.norm_gramSchmidt_le_norm`.

Define `lllPotential b = ∏ᵢ ‖b*ᵢ‖^(2(n−1−i))`, the product of the Gram determinants of the
initial segments `b₀, …, b_{k−1}` for `1 ≤ k < n` (von zur Gathen–Gerhard, Lemma 16.15 and the
quantity `D` after Lemma 16.16, p. 483).

- **Other vectors** (`gramSchmidt_comp_swap_of_ne`): exchanging `cⱼ` and `cₖ`, `k = j + 1`,
  changes no Gram–Schmidt vector other than those at `j` and `k` (von zur Gathen–Gerhard,
  Lemma 16.13(i), p. 481; open account: Lenstra–Lenstra–Lovász, (1.22), p. 520).
- **The vector at `j`** (`gramSchmidt_comp_swap_left`): after the exchange the Gram–Schmidt
  vector at `j` is
  `c*_k + μ_{kj} c*_j` (von zur Gathen–Gerhard, the proof of Lemma 16.13(ii), p. 482).
- **The product** (`norm_gramSchmidt_comp_swap_mul`): for every family `c` the product of the
  two norms at `j` and `k` is unchanged.
- **Decrease** (`lllPotential_comp_swap_lt`): if `c` is linearly independent and the Lovász
  condition fails at `(j, k)`, that is, `‖c*_k‖² < (3/4 − μ_{kj}²) ‖c*_j‖²`, then the potential
  of the exchanged family is less than `3/4` times that of `c` (after von zur Gathen–Gerhard,
  Lemma 16.16(ii), p. 483, whose exchange condition is `‖c*_j‖² > 2 ‖c*_k‖²` for a size-reduced
  family; open account: Lenstra–Lenstra–Lovász, (1.23)–(1.25), p. 521).
- **Lower bound** (`one_le_lllPotential`): if `b` is linearly independent and all inner products
  `⟨bᵢ, bⱼ⟩` are integers, then `1 ≤ lllPotential b` (von zur Gathen–Gerhard, p. 483; open
  account: Lenstra–Lenstra–Lovász, p. 522).
- **Upper bound.** For every family `b` the potential is at most `∏ᵢ ‖bᵢ‖^(2(n−1−i))` (von zur
  Gathen–Gerhard, p. 483). A prose step from Tau Ceti's `TauCeti.norm_gramSchmidt_le_norm`,
  `‖b*ᵢ‖ ≤ ‖bᵢ‖` (`TauCeti/Analysis/InnerProductSpace/GramSchmidt/Ortho.lean`), taken factor by
  factor.
- **The number of exchanges.** Size reduction does not change the potential and preserves
  integrality of the Gram matrix, so a run of the algorithm on a basis with integral Gram matrix
  performs at most `log_{4/3} D₀` exchanges, `D₀` the initial potential (von zur Gathen–Gerhard,
  p. 483, after Lemma 16.16; Mignotte–Ştefănescu, Theorem 4.3.5, p. 267). A prose step from the
  decrease, the lower bound and the upper bound.

*Route.* The spans of initial segments other than the one of length `j + 1` are unchanged,
which gives the first two statements. For the third, let `a` and `a'` be the components of `cⱼ`
and `cₖ` orthogonal to the span of the `cᵢ` with `i < j`. In either order the Gram–Schmidt
vectors at `j` and `k` are the first of the two and the component of the second orthogonal to
the first, so the product of their squared norms is the Gram determinant
`‖a‖² ‖a'‖² − ⟨a, a'⟩²` of the pair, which is symmetric. In the potential only the factor at `j`
changes its total weight: with `d` the Gram–Schmidt vector at `j` after the exchange, the
potential is multiplied by `‖d‖²/‖c*_j‖²`, and `‖d‖² = ‖c*_k‖² + μ_{kj}² ‖c*_j‖²` by
orthogonality. For the lower bound, the Gram determinant of an initial segment is the product of
its squared Gram–Schmidt norms, and Tau Ceti's `Matrix.one_le_det_of_map_eq_gram`
(`TauCeti/Analysis/InnerProductSpace/Gram/Integral.lean`) bounds the Gram determinant of a
linearly independent family with integral Gram matrix below by `1`.

**Checks.**
- `n ≤ 1`: the potential is the empty product or `‖b*₀‖⁰`, equal to `1`.
- `n = 2`: the potential is `‖b₀‖²`; for `b = ((2, 0), (1, 1))` the exchange replaces `4` by
  `2`, and the Lovász condition fails: `1 < (3/4 − 1/4) · 4`.
- `n = 3`, `b = ((2, 0, 0), (1, 1, 0), (0, 0, 1))`: the potential is `4² · 1 = 16`; after the
  exchange of `b₀` and `b₁` the squared norms are `2, 2, 1` and the potential is `2² · 2 = 8`,
  less than `(3/4) · 16`.
- A dependent family `c = ((1, 0), (2, 0), (0, 1))`: the squared norms are `1, 0, 1`, after the
  exchange of `c₀` and `c₁` they are `4, 0, 1`, and both products at `(0, 1)` are `0`.
- `b = ((1/2, 0), (0, 1))` has potential `1/4 < 1`: its Gram matrix is not integral.
- For a dependent family some `b*ᵢ` is `0` and the potential can vanish, so no strict decrease
  is possible; the hypothesis of independence is needed.

### 6.3 Existence of reduced bases

*Needs:* 6.1, 6.2.

- **Existence** (`exists_isLLLReduced`): for every linearly independent `b : Fin n → E` there is
  a family `b'` with the same `ℤ`-span that is LLL-reduced (von zur Gathen–Gerhard,
  Theorem 16.11, p. 480, for the algorithm on integral bases; open account:
  Lenstra–Lenstra–Lovász, (1.23), pp. 521–522, for real bases through a lower bound for the
  Gram determinants). The content of this target is that reduction by the steps of 6.1 and 6.2
  reaches a reduced basis.

*Route.* For a basis with integral Gram matrix the potential is at least `1` (6.2), so after at
most `log_{4/3} D₀` exchanges, each followed by size reduction, no Lovász condition fails. For a
real basis the potential need not be at least `1`, and the route relied on is a minimality
argument with the same two steps. Let `M` be the largest `‖b*ᵢ‖`. The size-reduced bases of the
lattice with all Gram–Schmidt norms at most `M` form a finite set, since such a basis has
`‖bₖ‖ ≤ (n + 1) M` and the lattice has finitely many vectors in every ball; the set is not empty
by 6.1. A member that minimizes `(‖b*₀‖, …, ‖b*_{n−1}‖)` lexicographically is LLL-reduced: at a
failing Lovász condition at `(j, j + 1)`, the exchange followed by size reduction (6.2, 6.1)
gives a member of the set with the same Gram–Schmidt vectors before `j` and a smaller norm at
`j`. The potential argument also extends to real bases, given a positive lower bound for the
potential on the bases of a fixed lattice; such a bound follows from Hermite's inequality
([LatticePackingsAndPerfectForms] 1.8, for positive definite real forms) applied to the Gram
forms of the initial segments. That extension is not relied on.

**Checks.**
- `n = 0` and `n = 1`: every linearly independent family is reduced.
- `b = ((1, 0), (0, 1))` is reduced.
- `((2, 0), (1, 1))` is not reduced, and `((1, 1), (1, −1))` is a reduced basis of the same
  lattice.
- A dependent family has no reduced basis of its span of the same length:
  `InnerProductSpace.IsLLLReduced` includes linear independence.

### Dependencies

Mathlib Gram–Schmidt orthogonalization and Gram matrices; Tau Ceti
`TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.lean` (the definitions of
[GeometryOfNumbersAndQuadraticArithmetic] Layer 5), `GramSchmidt/Unitriangular.lean`,
`GramSchmidt/Ortho.lean` and `Gram/Integral.lean` under `TauCeti/Analysis/InnerProductSpace/`.

## Layer 7: factorization by short lattice vectors

### 7.1 Resultants and common factors modulo `m`

*Needs:* Mathlib `Polynomial.resultant`, `Polynomial.exists_mul_add_mul_eq_C_resultant`; Tau
Ceti `OrthonormalBasis.norm_det_le_prod_norm`.

- **Hadamard's bound for the resultant** (`Polynomial.resultant_sq_le`): for `f, g ∈ ℤ[X]`,
  `Res(f, g)² ≤ ‖f‖^(2 deg g) ‖g‖^(2 deg f)`.
- **Common factors** (`Polynomial.not_isCoprime_map_of_dvd_mod`): let `f, g ∈ ℤ[X]`, not both
  constant, `u` monic of positive degree dividing both `f` and `g` modulo `m`, and
  `‖f‖^(2 deg g) ‖g‖^(2 deg f) < m²`. Then `f` and `g` are not coprime in `ℚ[X]` (von zur
  Gathen–Gerhard, Lemma 16.20, p. 487).
- **Short multiples** (`Polynomial.dvd_of_dvd_mod_of_lt`): let `g ∈ ℤ[X]` be irreducible, `u`
  monic of positive degree dividing `g` and `b` modulo `m`, and
  `‖g‖^(2 deg b) ‖b‖^(2 deg g) < m²`. Then `g ∣ b`.

*Route.* The Sylvester matrix has `deg g` columns of norm `‖f‖` and `deg f` columns of norm `‖g‖`;
apply Hadamard's inequality. If `f` and `g` were coprime over `ℚ`, then `Res(f, g) = s f + t g ≠ 0`
with `s, t ∈ ℤ[X]` (Mathlib's `Polynomial.exists_mul_add_mul_eq_C_resultant`); modulo `m` the monic
nonconstant `u` divides the constant `Res(f, g)`, so `m ∣ Res(f, g)` and `m² ≤ Res(f, g)²`. For the
third statement, `g` is primitive and irreducible over `ℚ` by Gauss's lemma when it is not constant,
so a nonconstant common factor is `g`; when `g` and `b` are both constant, `m` divides both and
`g = ± m`; when only `g` is constant, the second statement shows that the hypotheses cannot hold.

**Checks.**
- `Res(2, 3X) = 2`: equality, with the bound `4¹ · 9⁰ = 4` for the square.
- `Res(X, 1) = 1`: equality, with the bound `1⁰ · 1¹ = 1` for the square.
- `Res(X² + 1, X) = 1`, and the bound for the square is `2¹ · 1² = 2`: strict inequality.
- `Res(0, c) = 1` for a constant `c`, and the bound is `1`.
- `f = g = m` satisfy every hypothesis of the second statement except "not both constant", and
  are coprime over `ℚ`.
- `m = 5`, `u = X − 2`, `f = X² + 1`, `g = X − 2`: `‖f‖² ‖g‖⁴ = 50 ≥ 25`, and `f`, `g` are
  coprime.

### 7.2 The factor lattice

*Needs:* Mathlib `Polynomial.degreeLT`.

Define `Polynomial.factorLattice u m j` as the `ℤ`-module of the `b ∈ ℤ[X]` of degree `< j` in
the ideal generated by `u` and `m` (von zur Gathen–Gerhard, (6)–(7), p. 488; open account:
Lenstra–Lenstra–Lovász, (2.6), pp. 526–527, for `m = p^k` and `j = m + 1` there).

- **Membership** (`Polynomial.mem_factorLattice`, proved): `b` belongs to it exactly when
  `deg b < j` and `u` divides `b` modulo `m`.
- **A basis** (`Polynomial.factorLattice_eq_span`): for `u` monic of degree `d ≤ j`, it is the
  `ℤ`-span of the `u X^i` with `i < j − d` and the `m X^i` with `i < d`.

*Route.* Division by the monic `u`: `b = u w + r` with `deg r < d`, and `u` divides `b` modulo
`m` exactly when `m` divides `r`.

**Checks.**
- `u = X − 34967`, `m = 7⁶`, `j = 3`: the basis `u`, `X u`, `7⁶`, and `X² + X + 1` belongs to
  the lattice (von zur Gathen–Gerhard, Example 16.21, p. 488).
- `j = 0`: the zero module.
- `m = 0`: the multiples of `u` of degree `< j`.
- `u = X − 2`, `m = 5`, `j = 3`: `X² + 1` belongs to the lattice and `X² + 2` does not.

### 7.3 The first vector of a reduced basis

*Needs:* 7.1, 7.2; Tau Ceti `InnerProductSpace.IsLLLReduced.norm_sq_le_two_pow_mul_norm_sq`;
Mathlib `EuclideanSpace`; 5.1 and 4.4 for the bounds in terms of `f`.

The short-vector inequality is [GeometryOfNumbersAndQuadraticArithmetic] 5.1.4, consumed in its
Tau Ceti form.

Define `Polynomial.coeffVector j f ∈ ℝ^j` as the vector of the coefficients of `f` of index
`< j`.

- **Divisibility** (`Polynomial.dvd_of_isLLLReduced_factorLattice`): let `u` be monic of positive
  degree, `g ∈ ℤ[X]` irreducible with `deg g < j`, `u` dividing `g` modulo `m`, and
  `b : Fin j → ℤ[X]` a family that spans the factor lattice of `(u, m, j)` over `ℤ` and whose
  coefficient vectors are LLL-reduced. If `2^((j−1) deg g) ‖g‖^(2(j−1+deg g)) < m²`, then
  `g ∣ b₀` (von zur Gathen–Gerhard, Algorithm 16.22, pp. 489–490, and Theorem 16.23, p. 490;
  open account: Lenstra–Lenstra–Lovász, (2.7) and (2.13), pp. 527–528, for the irreducible
  factor `h₀` of `f` there).
- **Recovery of the factor** (`Polynomial.associated_of_isLLLReduced_factorLattice`): with
  `j = deg g + 1` and `2^((deg g)²) ‖g‖^(4 deg g) < m²`, `b₀ = ± g`.
- **Bounds in terms of `f`.** If `g ∣ f` with `f` of degree `n`, then `deg g ≤ n` and
  `‖g‖ ≤ √(n+1) · 2^n ‖f‖` by the divisor bound of 5.1, so the hypothesis follows from a bound
  on `m` in terms of `n` and `‖f‖` alone; with `m = p^l` and `u` a lifted factor, 4.4 gives the
  hypothesis on `u`. Prose steps.

*Route.* `g` belongs to the lattice, so `‖b₀‖² ≤ 2^(j−1) ‖g‖²` by the short-vector inequality,
and `deg b₀ ≤ j − 1`; apply 7.1 to `g` and `b₀`, using `‖g‖ ≥ 1`. For `j = deg g + 1`,
`b₀ = c g` with an integer `c`, and `g = b₀/c` belongs to the lattice, of which `b₀` is a basis
vector, so `c = ± 1`.

**Checks.**
- `coeffVector 3 (X² + X + 1) = (1, 1, 1)`, of squared norm `3`.
- `coeffVector 2 (X² + 1) = (1, 0)`: coefficients of index `≥ j` are dropped, so the map is
  injective only on degree `< j`.
- `coeffVector j 0 = 0`.
- `u = X − 34967`, `m = 7⁶`, `j = 3`, `g = X² + X + 1`: `2⁴ · 3⁴ = 1296 < 7¹²`, and the
  reduction algorithm applied to the basis `(u, X u, 7⁶)` returns a reduced basis whose first
  vector is `X² + X + 1`.
- `m = 2`, `u = X`, `g = X² − 3X − 2`, `j = 3`: the family `(X, X², 2)` is an LLL-reduced basis
  of the factor lattice, `2⁴ · 14⁴ ≥ 4`, so the bound fails, and `g` does not divide `X`.

### Dependencies

4.4 and 5.1 for the prose steps of 7.3; Tau Ceti
`TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.lean` (the short-vector inequality of
[GeometryOfNumbersAndQuadraticArithmetic] 5.1.4) and
`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`. The theorems of 7.3 assume a
reduced basis; its existence is 6.3.

## Layer 8: the norm method over a simple algebraic extension

### 8.1 The norm of a polynomial

*Needs:* Mathlib `AdjoinRoot.modByMonicHom`, `Polynomial.resultant`; Tau Ceti
`AdjoinRoot.norm_mk_eq_resultant`, `AdjoinRoot.norm_mk_eq_prod_eval`.

Define `Polynomial.normLift hP f ∈ K[y][x]` by replacing every coefficient of `f ∈ L[x]` by its
representative of degree `< deg P`, and `Polynomial.adjoinRootNorm hP f ∈ K[x]` as the resultant
with respect to `y` of `P` and the lift (Winkler, §5.4, p. 141; Pohst–Zassenhaus,
Definition (4.6), p. 346, as the product over the conjugates; open account: Winkler's notes,
§5.3, p. 73).

- **The lift** (`Polynomial.eval_map_normLift`, proved): evaluating `y` at `α` in the lift
  returns `f`.
- **Conjugates** (`Polynomial.map_adjoinRootNorm_eq_prod`): if `P` splits in a field `Ω ⊇ K`,
  the norm is the product over the roots `β` of `P` in `Ω`, with multiplicity, of the lift
  evaluated at `y = β`.
- **Multiplicativity** (`Polynomial.adjoinRootNorm_mul`): `N(f g) = N(f) N(g)` (Winkler,
  (5.4.1), p. 141; open account: Winkler's notes, (5.4.1), p. 73).
- **Polynomials over `K`** (`Polynomial.adjoinRootNorm_map`): `N(g) = g^(deg P)` for
  `g ∈ K[x]`.

*Route.* The resultant of a monic `P` with `F` is the product of `F(β)` over the roots of `P`, with
multiplicity (for `P` split into linear factors this is Tau Ceti's `AdjoinRoot.norm_mk_eq_prod_eval`
combined with `AdjoinRoot.norm_mk_eq_resultant`). Multiplicativity holds for every monic `P`: by Tau
Ceti's `AdjoinRoot.norm_mk_eq_resultant` the resultant of `P` and `F` is the norm of the class of
`F` in `K[x][y]/(P)` over `K[x]`, which depends on `F` only modulo `P` and is multiplicative.

**Checks.**
- `P = y² − 2`, `f = x − α`: the lift is `x − y` and `N(f) = x² − 2`.
- `N(1) = 1`.
- `N(0) = 0` when `deg P ≥ 1`.
- `N(α) = −2` for `P = y² − 2`, the field norm.
- `P = y² − 2`, `f = x² − 2`: `N(f) = (x² − 2)²`.
- `P = y² − 1` is reducible: `N(x − α) = (x − 1)(x + 1)`, not a power of an irreducible.
- Repeated roots: for `P = y²` over `𝔽_2` and for `P = y² − t` over `𝔽_2(t)`, whose root `√t`
  is double, `N(x − α)` is `x²` and `x² − t`, the squares of `x − 0` and `x − √t`.

### 8.2 Norms of irreducible polynomials

*Needs:* 8.1; Tau Ceti `AdjoinRoot.norm_mk_eq_resultant`.

- **Divisibility** (`Polynomial.dvd_map_adjoinRootNorm`): for every monic `P`, `f` divides
  `N(f)` in `L[x]`.
- **Powers of irreducibles** (`Polynomial.exists_irreducible_associated_adjoinRootNorm_pow`): for
  `P` irreducible over any field `K` and `f` irreducible in `L[x]`, there are an irreducible
  `G ∈ K[x]` and `k ≥ 1` with `f ∣ G` in `L[x]` and `N(f)` associated to `G^k` (Winkler,
  Theorem 5.4.1, p. 141; Pohst–Zassenhaus, Lemma (4.8), p. 346; open account: Winkler's notes,
  Theorem 5.3.1, p. 74, in characteristic `0`).

*Route.* By Tau Ceti's identification `N(f)` is the norm of `f` for the free `K[x]`-algebra
`L[x] ≅ K[x][y]/(P)`, the determinant of multiplication by `f`, so `f` divides it by the
Cayley–Hamilton theorem; this uses only that `P` is monic. For `P` and `f` irreducible, let `G`
be an irreducible factor of `N(f)` over `K` that `f` divides in `L[x]`; then
`N(f) ∣ N(G) = G^(deg P)`.

**Checks.**
- `P = y² − 2`, `f = x − α`: `G = x² − 2`, `k = 1`.
- `P = y² − 2`, `f = x − 1`: `G = x − 1`, `k = 2`.
- `f = x² − 2` is reducible over `ℚ(√2)` and `N(f) = (x² − 2)²` is still a power: the converse
  fails.
- `P = y²`, not irreducible: `N(x − α) = x² = (x − α)(x + α)`, so `f` still divides its norm.

### 8.3 Squarefree norms after a shift

*Needs:* 8.1; Mathlib's separable polynomials.

- **Shifts** (`Polynomial.finite_setOf_not_squarefree_adjoinRootNorm_comp`): for `P` irreducible
  and separable and `f ∈ L[x]` separable, the set of `s ∈ K` for which the norm of
  `f(x − s α)` is not squarefree is finite (Winkler, Lemma 5.4.3 and Theorem 5.4.5, p. 142, in
  characteristic `0`, where squarefree polynomials are separable; open account: Winkler's notes,
  Lemma 5.3.3 and Theorem 5.3.5, p. 75).

*Route.* In a splitting field the roots of the norm of `f(x − s α)` are the `γ + s β` for `β` a
root of `P` and `γ` a root of the conjugate of `f` belonging to `β`. Two of them with the same
`β` differ, since `f` is separable; two with different `β` coincide for exactly one `s`, since
`P` is separable.

**Checks.**
- `P = y² − 2`, `f = x² − 2`: the norm of `f(x − s α)` is not squarefree exactly for
  `s ∈ {−1, 0, 1}`; for `s = 2` it is `(x² − 18)(x² − 2)`.
- `f = x²` is not separable: the norm of `f(x − s α)` is a square for every `s`.
- Positive characteristic: `K = 𝔽_3(t)`, `P = y² − t`, `f = x² − α`: the discriminant of the
  norm of `f(x − s α)` is a nonzero polynomial of degree `8` in `s`, so the norm is squarefree
  for all but at most `8` values of `s`.
- Over a finite `K` the statement is empty; the method then needs an extension of `K`.

### 8.4 Factorization by gcds

*Needs:* 8.2; from 8.1, the multiplicativity of the norm and the norm of a polynomial over `K`.

- **Factorization** (`Polynomial.associated_prod_gcd_of_squarefree_adjoinRootNorm`): for `P`
  irreducible and `N(f)` squarefree, `f` is associated to the product of the
  `gcd(f, G)` over the monic irreducible factors `G` of `N(f)` (Winkler, Theorem 5.4.2, p. 141;
  Pohst–Zassenhaus, Lemma (4.9), p. 346; open account: Winkler's notes, Theorem 5.3.2, p. 74).
- **Irreducibility** (`Polynomial.irreducible_gcd_of_squarefree_adjoinRootNorm`): under the same
  hypotheses each `gcd(f, G)` is irreducible in `L[x]`.

*Route.* `N(f)` is the product of the norms of the irreducible factors of `f`; each is, up to a
constant factor, a power of an irreducible polynomial by 8.2, and squarefreeness makes these
powers first powers of distinct irreducible polynomials. So `G ↦ gcd(f, G)` matches the factors
of `N(f)` with those of `f`.

**Checks.**
- `P = y² − 2`, `f = x² − 2x − 1 = (x − 1 − α)(x − 1 + α)`: `N(f) = f²` is not squarefree; after
  the shift `s = 1`, `f(x − α) = (x − 1 − 2α)(x − 1)`, of norm `(x² − 2x − 7)(x − 1)²`, still not
  squarefree; `s = 2` gives a squarefree norm.
- `f = x − α`: `N(f) = x² − 2` is irreducible and `gcd(f, x² − 2) = f`.
- `f` a nonzero constant: the norm is a unit, the product is empty, and `f` is associated
  to `1`.
- `f = 0`: `N(f) = 0` is not squarefree, so neither statement applies.

### Dependencies

Mathlib `AdjoinRoot` and resultants; Tau Ceti
`TauCeti/RingTheory/Polynomial/Resultant/AdjoinRoot.lean`. Layers 1–7 are not used.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved (seven are proved there and three are derived there from targets, see
*Conventions*).

Owned here: the `p`-th power part of a polynomial over a perfect field of characteristic `p`
and the reduction to squarefree polynomials through `p`-th roots (1.0); the gcd formula for
squarefree polynomials and distinct-degree factorization with
`Polynomial.distinctDegreeRemainder` and `Polynomial.distinctDegreeFactor` (Layer 1); Berlekamp's
identity, the structure and the dimension of the Frobenius-fixed subalgebra of `𝔽_q[X]/(f)`,
`Polynomial.berlekampMatrix` with the rank theorem and the irreducibility criterion, and
separation by a basis (Layer 2); the theorems of equal-degree splitting for odd `q` and in
characteristic `2` (Layer 3); the quadratic Hensel step with cofactors, Hensel's lemma over `ℤ`
with a monic second factor, its uniqueness, the multifactor form and the transfer of
divisibility (Layer 4); `Polynomial.balancedMod`, Zassenhaus's recombination theorem and
`Polynomial.swinnertonDyer` with its properties (Layer 5); size reduction, the exchange step,
`lllPotential` with its decrease under an exchange and its lower bound, and the existence of
LLL-reduced bases (Layer 6);
Hadamard's bound for the resultant, the common-factor lemma, `Polynomial.factorLattice`,
`Polynomial.coeffVector` and the theorems on the first vector of a reduced basis (Layer 7);
`Polynomial.normLift`, `Polynomial.adjoinRootNorm` and the norm method (Layer 8).

**Not owned here.**
- Rabin's irreducibility criterion is [ComputationalNumberTheory] 0.15, proved in Tau Ceti as
  `Polynomial.rabin_iff_irreducible` (`TauCeti/FieldTheory/Finite/Irreducible/Rabin.lean`), and
  is not used here. The checked factor
  presentations over finite fields and over `ℚ` (1.22–1.25, 1.27–1.28) certify a given
  factorization; this roadmap proves the theorems by which the algorithms find one, and does not
  define presentations or executable procedures.
- [ComputationalNumberTheory] 1.26 is the monic special case of 4.2 and 4.3: for `k ≥ 1`, a
  monic `f ∈ ℤ[X]` and coprime monic factors modulo `p`, exactly one pair of monic lifts over
  `ZMod (p ^ k)`, and lifts of a finite pairwise coprime monic factorization; Hensel
  factorization over complete discrete valuation rings is 1.26a. Neither is consumed: 4.2 and
  4.3 have their own routes, by division by monic polynomials and the construction of 4.1.
  4.3 is also one step from 1.26, by rescaling with the inverse of `lc(f)` modulo `p^k` (see
  4.3). Layer 4 owns the step with cofactors over a general commutative ring, and the lifting
  over `ℤ` when `f` and `g` are not monic, where `p` may divide `lc(f)` and, in 4.2, need not
  be prime.
- [FormalLaurentPuiseux] 5.2 lifts a factorization of a monic polynomial over a power series
  ring `R[[t]]` into coprime monic factors, with uniqueness, along the powers of `t`; Tau Ceti
  proves it in `TauCeti/RingTheory/PowerSeries/Hensel.lean`, and the factorization over a
  Henselian pair as `Ideal.existsUnique_monic_mul_eq`
  (`TauCeti/RingTheory/Henselian/Factorization.lean`). Both are the theorem of 4.2 for another
  filtration and for monic factors; they do not apply to `ℤ` and the powers of `p`, and are not
  consumed. The Bézout relation with degree bounds on which it rests
  is in Tau Ceti (`TauCeti/RingTheory/Polynomial/DegreeLT.lean`); the route of 4.2 uses its
  uniqueness part.
- The subalgebra of the fixed points of an iterate of the Frobenius of an algebra over a finite
  field, with its membership lemma, is in Tau Ceti
  (`TauCeti/FieldTheory/Finite/Frobenius.lean`); Layer 2 owns its structure and dimension for
  `𝔽_q[X]/(f)`.
- The definitions of the Gram–Schmidt coefficients and of LLL-reduced families, the decay of
  the Gram–Schmidt norms and the short-vector inequality are
  [GeometryOfNumbersAndQuadraticArithmetic] 5.1.1–5.1.4, which states properties of reduced
  bases only. Tau Ceti implements them in
  `TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.lean`, and `Suggested.lean` uses the Tau
  Ceti declarations.
  HKZAndSlideReducedBases 2.1 proves the existence of Hermite–Korkine–Zolotarev reduced bases, a
  different and stronger notion of reduction; 6.3 is the existence statement for the notion of
  [GeometryOfNumbersAndQuadraticArithmetic] Layer 5, and its content is that the reduction
  algorithm terminates. [EffectiveDiophantineMethods] 1.2 uses reduced bases for linear forms.
- The characterization of the families with the same Gram–Schmidt vectors (those whose
  differences lie in the spans of the earlier vectors) is Tau Ceti's
  `InnerProductSpace.gramSchmidt_eq_iff_sub_mem_span_Iio`; 6.1 uses, as a prose step, the case
  of one vector changed by a multiple of an earlier one.
- The inequality `‖b*ᵢ‖ ≤ ‖bᵢ‖` between a Gram–Schmidt vector and the vector it comes from is
  Tau Ceti's `TauCeti.norm_gramSchmidt_le_norm`; the upper bound for the potential in 6.2 is a
  prose step from it. The lower bound `1` for the Gram determinant of an integral family is Tau
  Ceti's `Matrix.one_le_det_of_map_eq_gram`, the step of the lower bound in 6.2.
- Mignotte's inequality for irreducible integer factors is [ClassicalArithmeticCompletion] 3.15.
  The divisor bound used in 5.1 and 7.3 is the classical bound of Landau and Mignotte for all
  divisors, a prose step from Mathlib's Mahler measure.
- [PolynomialRemainderSequencesAndResultants] owns the squarefree decomposition
  `f = lc(f) ∏ gᵢ^i` into monic, squarefree, pairwise coprime `gᵢ` with its uniqueness and the
  radical (4.1); the gcd with the derivative over every field, with the squarefree part
  `f / gcd(f, f′)` as `lc(f)` times the product of the monic irreducible factors `g` with
  `e_g g′ ≠ 0`, and its forms `gcd(f, f′) = ∏ gᵢ^(i−1)` and `f / gcd(f, f′) = lc(f) ∏ gᵢ` in
  characteristic `0` or for `deg f` below the characteristic (4.2); Yun's algorithm (4.3); the
  remainders and cofactors of the extended Euclidean algorithm with their degrees (3.1, 3.2);
  and the specialization of resultants at formal degrees (7.1). The squarefree part of 1.0 is
  the case of a perfect field of that 4.2, where `g′ ≠ 0` for every irreducible `g`; it is
  consumed from 4.2 and stated here with a Lean name, as a product over the normalized
  factors, because the rest of 1.0 is built on it. 1.0 owns the `p`-th power part and the
  reduction through `p`-th roots; it does not define the `gᵢ`. No other route here uses that
  roadmap.
- The criterion that a polynomial over a perfect field is squarefree exactly when it is coprime
  to its derivative (von zur Gathen–Gerhard, Corollary 14.25, p. 397) is Mathlib's
  `PerfectField.separable_iff_squarefree`, and is not a target.
- The product formula for `X^(qⁿ) − X` over the monic irreducible polynomials of degree
  dividing `n` is a route step of [CharacterSumsOverFiniteFields] 3.2; Tau Ceti has the
  description of the normalized factors of `X^(qⁿ) − X` as
  `Polynomial.mem_normalizedFactors_X_pow_card_pow_sub_X_iff`
  (`TauCeti/FieldTheory/Finite/Irreducible.lean`), which is not used here. For the number
  `N_q(n)` of monic irreducible polynomials of degree `n`, the bounds
  `qⁿ − 2 q^(n/2) ≤ n N_q(n) ≤ qⁿ` are [FiniteReductiveGroups] 5.1 (for `n ≥ 2` and nonzero
  constant term), and the upper bound for `n ≥ 1` is [SieveMethodsAndPrimePatterns] 0.10. The
  density bound `qⁿ ≤ 2n N_q(n)` and the order of a polynomial are [PolynomialsOverFiniteFields]
  1.1 and 2.1. None of these is used here: this roadmap uses only Mathlib's divisibility
  criterion, Mathlib's roots of `X^q − X` and Tau Ceti's product `∏_{a ∈ 𝔽_q} (X − a) = X^q − X`
  (2.1).

## Exact supplier contracts

### From Mathlib

- `Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X`: an irreducible `f` over `𝔽_q`
  divides `X^(qⁿ) − X` exactly when `deg f ∣ n`, stated with `Nat.card` (1.1).
- `UniqueFactorizationMonoid.normalizedFactors`: the multiset of the monic irreducible factors,
  with multiplicities (Layers 1–3, 5 and 8).
- `Polynomial.expand_contract`: in characteristic `p ≠ 0` without zero divisors, a polynomial
  `f` with `f′ = 0` is `(contract p f)(X^p)` (1.0).
- `polynomial_expand_eq`: over a perfect ring of characteristic exponent `p`, `f(X^p)` is the
  `p`-th power of the polynomial obtained from `f` by applying the inverse of `frobeniusEquiv` to
  the coefficients (1.0).
- `PerfectField.separable_of_irreducible`: an irreducible polynomial over a perfect field is
  separable, that is, coprime to its derivative (1.0).
- `FiniteField.roots_X_pow_card_sub_X`: the roots of `X^q − X` are the elements of `𝔽_q`, each
  once (1.1).
- `FiniteField.frobeniusAlgHom`, `AdjoinRoot.powerBasis'`: the Frobenius of `𝔽_q[X]/(f)` and
  the basis of powers for monic `f` (2.3).
- `Int.bmod`, `Polynomial.primPart`, `Polynomial.discr`: the balanced residue, primitive parts
  and the discriminant (Layer 5).
- `Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff`: Landau's inequality `M(f) ≤ ‖f‖₂` for
  complex polynomials (5.1).
- `Polynomial.norm_coeff_le_choose_mul_mahlerMeasure_of_one_le_mahlerMeasure`: the coefficients
  of a factor `g` of `g h` with `M(h) ≥ 1` are bounded by binomial coefficients times `M(g h)`
  (5.1).
- `Polynomial.resultant`, `Nat.nth`: the resultant with respect to the Sylvester matrix of size
  `natDegree f + natDegree g`, and the enumeration of the primes (5.3, 7.1, 8.1).
- `InnerProductSpace.gramSchmidt`, `InnerProductSpace.gramSchmidt_orthogonal`, `Matrix.gram`,
  `Equiv.swap`: unnormalized Gram–Schmidt orthogonalization, its orthogonality, Gram matrices,
  and the exchange of two vectors (Layer 6).
- `Polynomial.degreeLT`, `EuclideanSpace`: polynomials of degree `< j` and the target of the
  coefficient vector (Layer 7).
- `AdjoinRoot.modByMonicHom`: the representative of degree `< deg P` (Layer 8).

### From Tau Ceti

- `TauCeti.FiniteField.frobeniusFixedSubalgebra` and
  `TauCeti.FiniteField.mem_frobeniusFixedSubalgebra`
  (`TauCeti/FieldTheory/Finite/Frobenius.lean`): for a finite field `K`, a `K`-algebra `A` and
  `n`, the subalgebra of the fixed points of the `n`-th iterate of the Frobenius of `A`, and its
  membership `a ^ (Nat.card K) ^ n = a` (Layer 2, with `n = 1`).
- `TauCeti.FiniteField.prod_X_sub_C_eq_X_pow_card_sub_X`
  (`TauCeti/FieldTheory/Finite/ProdXSubC.lean`): for a finite field `K` with `Fintype K`,
  `∏_{a ∈ K} (X − a) = X^q − X` with `q = Fintype.card K` (2.1, the proof of
  `Polynomial.prod_sub_C_eq_pow_card_sub`).
- `IsCoprime.eq_zero_of_mul_add_mul_eq_zero`
  (`TauCeti/RingTheory/Polynomial/DegreeLT.lean`): over a commutative ring, for `g` monic and
  coprime to `h`, `g b + h a = 0` with `deg a < deg g` forces `a = b = 0` (4.2, uniqueness). Its
  companion `IsCoprime.exists_mem_degreeLT_mul_add_mul_eq` writes every `c` of degree
  `< deg g + deg h` as `g b + h a` with `deg a < deg g` and `deg b < deg h`; the route of 4.2
  names it and does not use it.
- `Polynomial.separable_map_zmod_iff_not_dvd_discr`
  (`TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean`): for `p ∤ lc(f)`, the reduction
  of `f ∈ ℤ[X]` modulo `p` is separable exactly when `p ∤ disc(f)` (5.1, 5.2).
- `Polynomial.prod_supNorm_le_two_pow_mul_supNorm_prod`
  (`TauCeti/Analysis/Polynomial/SupNorm/Factor.lean`): for complex polynomials, the product of
  the largest absolute values of the coefficients of the factors is at most `2^d` times that of
  their product, of degree `d` (5.1, an alternative to the two Mathlib inequalities).
- `TauCeti.Multiquadratic.card_aut_adjoin_sqrt_primes`
  (`TauCeti/NumberTheory/Multiquadratic/Prime/GaloisGroup.lean`): the field generated over `ℚ` by
  the square roots of finitely many distinct primes has `2^k` automorphisms (5.3).
- `InnerProductSpace.lllCoefficient` and `InnerProductSpace.IsLLLReduced`
  (`TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.lean`): the coefficient
  `⟨bᵢ, b*ⱼ⟩/‖b*ⱼ‖²`, and the structure of a linearly independent family `b : Fin n → E` with
  `|μᵢⱼ| ≤ 1/2` for `j < i` and the Lovász condition `(3/4 − μᵢⱼ²) ‖b*ⱼ‖² ≤ ‖b*ᵢ‖²` for
  `j + 1 = i` (Layers 6 and 7; the definitions of [GeometryOfNumbersAndQuadraticArithmetic]
  5.1.1 and 5.1.2).
- `InnerProductSpace.IsLLLReduced.norm_sq_le_two_pow_mul_norm_sq` (same file): for `0 < n`, an
  LLL-reduced `b` and a nonzero `x` in the `ℤ`-span of `b`, `‖b₀‖² ≤ 2^(n−1) ‖x‖²` (7.3;
  [GeometryOfNumbersAndQuadraticArithmetic] 5.1.4).
- `InnerProductSpace.gramSchmidt_eq_iff_sub_mem_span_Iio`
  (`TauCeti/Analysis/InnerProductSpace/GramSchmidt/Unitriangular.lean`): two families have the
  same Gram–Schmidt vectors exactly when each difference `b'ₖ − bₖ` lies in the span of the
  `bₗ` with `l < k` (6.1, the invariance).
- `TauCeti.norm_gramSchmidt_le_norm` (`TauCeti/Analysis/InnerProductSpace/GramSchmidt/Ortho.lean`):
  `‖b*ᵢ‖ ≤ ‖bᵢ‖` (6.2, the upper bound).
- `Matrix.one_le_det_of_map_eq_gram` (`TauCeti/Analysis/InnerProductSpace/Gram/Integral.lean`):
  the Gram determinant of a linearly independent family with integral Gram matrix is at least
  `1` (6.2, the lower bound).
- `OrthonormalBasis.norm_det_le_prod_norm`
  (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`): Hadamard's inequality for the
  determinant of a family in an orthonormal basis (7.1).
- `AdjoinRoot.norm_mk_eq_resultant` (`TauCeti/RingTheory/Polynomial/Resultant/AdjoinRoot.lean`):
  the norm of the class of `p` in `R[X]/(g)`, `g` monic, is the resultant of `g` and `p` (8.1,
  8.2); `AdjoinRoot.norm_mk_eq_prod_eval` (same file), the norm as the product of the values at
  the roots when `g` splits (8.1, the route).

### From roadmaps

- [GeometryOfNumbersAndQuadraticArithmetic] 5.1.1 and 5.1.2: the definitions of the Gram–Schmidt
  coefficients and of LLL-reduced families; 5.1.4: for `n ≥ 1` and an LLL-reduced family `b`,
  every nonzero `x` in its `ℤ`-span satisfies `‖b₀‖² ≤ 2^(n−1) ‖x‖²` (7.3). All three are
  consumed in their Tau Ceti form, listed above.
- [PolynomialRemainderSequencesAndResultants] 4.2: for `f ≠ 0` over any field, a monic
  irreducible factor `g` of `f` of multiplicity `e` has multiplicity `e − 1` in `gcd(f, f′)` if
  `e ≠ 0` in the field and `g` is separable, and multiplicity `e` otherwise; equivalently
  `f / gcd(f, f′)` is `lc(f)` times the product of the monic irreducible factors `g` with
  `e g′ ≠ 0` (1.0).

## Beyond this roadmap

- **Running times**: the expected number of field operations of distinct-degree and equal-degree
  factorization and of Berlekamp's algorithm, the bit complexity of Hensel lifting, and the
  polynomial bound for the algorithm of Lenstra, Lenstra and Lovász, including the bound on the
  size of the intermediate numbers (von zur Gathen–Gerhard, Theorems 14.11, p. 387, and 14.32,
  p. 403; Corollary 16.25, p. 492).
- **The complete squarefree decomposition in characteristic `p`**, the list of the `gᵢ`, by a
  modification of Yun's algorithm (von zur Gathen–Gerhard, Exercise 14.30, p. 426); 1.0 gives
  the squarefree part and the set of irreducible factors.
- **Executable algorithms** with certified output for all three settings.
- **The complete factorization algorithm of Lenstra, Lenstra and Lovász** as a procedure: the
  choice of `p` and `l`, the search over `j`, and the splitting of the remaining factors.
- **Factorization of multivariate polynomials** and Hilbert irreducibility as its tool.
- **Factorization over algebraic number fields by lattice methods** and over function fields.
- **Deterministic factorization over finite fields** under the generalized Riemann hypothesis,
  and the algorithms of Kaltofen–Shoup and of van Hoeij.

## Prior formalization

[lean-POLY](https://github.com/bjbraams/lean-POLY) (Apache-2.0), by the author of this roadmap,
at commit `be3d095`, proves without `sorry` most targets of this roadmap other than those of
1.0, some in other forms, against later Mathlib and Tau Ceti revisions. It is cited as a source,
not as the specification:
- The statements of 1.0 are not formalized there: POLY/Squarefree/Decomposition.lean proves the
  formulas for `gcd(f, f′)` and for `f / gcd(f, f′)` for monic `f` in characteristic `0` or of
  degree below the characteristic, where no multiplicity is divisible by `p`.
- POLY/FactorizationAlgorithms/Basic.lean and DistinctDegree.lean: all of 1.1, 1.2 and the
  product over the constants of 2.1, with the hypotheses stated here.
- POLY/FactorizationAlgorithms/Berlekamp.lean and ChineseRemainder.lean: Berlekamp's identity
  and its nontrivial splitting, the matrix, and the structure theorem for every `f`, for a
  subalgebra defined there as an equalizer. The dimension, the rank formula (as a difference in
  `ℕ`), the irreducibility criterion and the separation by a basis are proved there for monic
  squarefree `f`; the dimension for nonzero `f`, the rank formula for monic `f` and the
  separation for arbitrary `f` are not there.
- POLY/FactorizationAlgorithms/CantorZassenhaus.lean: the dichotomy of 3.1 as stated here, and
  the three counts of 3.2 as cardinalities of finite sets of residues, the patterns being
  finite sets and the two equidistribution counts being expressed through the number of coprime
  residues. The statements in characteristic `2` are not there.
- POLY/FactorizationAlgorithms/Hensel.lean and Recombination.lean: the Hensel step with the
  additional hypothesis that `lc(f)` is not a zero divisor modulo `m`; and, as stated here, the
  lift over `ℤ` for every natural number `p`, its uniqueness for prime `p` only, and the transfer of
  divisibility for any `u`. The multifactor form 4.3 is not there.
- POLY/FactorizationAlgorithms/Zassenhaus.lean: balanced residues, the recombination theorem as
  stated here, and the Swinnerton-Dyer polynomials with the statements of 5.3, the bound for
  the number of factors included, and the product form over any domain containing square roots
  of the primes.
- POLY/FactorizationAlgorithms/LLL.lean and LLLExistence.lean: size reduction, the first two
  exchange formulas of 6.2 and the existence of reduced bases, proved by minimizing over the
  finitely many size-reduced bases with bounded Gram–Schmidt norms and not through the
  potential. The invariance of the product of the two norms, the potential and its
  inequalities, and all of Layer 7, are not there.
- POLY/FactorizationAlgorithms/NormMethod.lean: Layer 8 as stated here, except that the shift
  theorem is proved in characteristic `0` for squarefree `f`.

## References

Each headline restating a source result cites one of the books below. Where an open-access
account covers it, the layers also cite that account as "open account"; those accounts are listed
second, with what each covers.

- R. Lidl and H. Niederreiter, *Finite Fields*, 2nd ed., Encyclopedia of Mathematics and its
  Applications 20, Cambridge University Press, 1997. Used: Theorem 4.1, p. 148; `f`-reducing
  polynomials and (4.3), p. 149; the rank of `B − I`, p. 150; separation of the factors, p. 151.
- M. Mignotte and D. Ştefănescu, *Polynomials: An Algorithmic Approach*, Springer, 1999. Used:
  Theorem 4.3.5, p. 267.
- M. Pohst and H. Zassenhaus, *Algorithmic Algebraic Number Theory*, Cambridge University Press,
  1989. Used: Definition (4.6) and Lemmas (4.8), (4.9), p. 346.
- J. von zur Gathen and J. Gerhard, *Modern Computer Algebra*, 3rd ed., Cambridge University
  Press, 2013. Used: Theorem 14.2, p. 380; Algorithm 14.3 and Theorem 14.4, p. 381; Lemma 14.7,
  p. 384; Theorem 14.9, p. 385; Theorem 14.11, p. 387; (2) and Algorithm 14.19, p. 394; (4),
  Corollary 14.25 and the example over `𝔽_p(y)`, p. 397; §14.8, pp. 401–402; Theorem 14.32,
  p. 403; Exercise 14.16, pp. 423–424; Exercises 14.27 and 14.30, p. 426; §15.3, p. 441;
  Algorithm 15.10, pp. 445–446; Theorem 15.11, p. 446; Theorem 15.12, p. 447; Theorem 15.14, p. 448;
  Corollary 15.15, p. 449; Algorithm 15.17, p. 450; Theorem 15.18, p. 451; Algorithm 15.19,
  p. 453; Theorem 15.20, p. 454; Algorithm 16.10, p. 478; Theorem 16.11, p. 480; Lemma 16.13,
  pp. 481–482; Lemmas 16.15 and 16.16, p. 483; Lemma 16.20, p. 487; (6)–(7) and Example 16.21,
  p. 488; Algorithm 16.22, pp. 489–490; Theorem 16.23, p. 490; Corollary 16.25, p. 492.
- F. Winkler, *Polynomial Algorithms in Computer Algebra*, Springer, 1996. Used: the definition
  of the norm in §5.4, (5.4.1), Theorems 5.4.1 and 5.4.2, p. 141; Lemma 5.4.3 and
  Theorem 5.4.5, p. 142.
- The original papers: E. R. Berlekamp, Factoring polynomials over large finite fields, *Math.
  Comp.* 24 (1970), 713–735; D. G. Cantor and H. Zassenhaus, A new algorithm for factoring
  polynomials over finite fields, *Math. Comp.* 36 (1981), 587–592; B. M. Trager, Algebraic
  factoring and rational function integration, *Proc. SYMSAC '76*, 219–226. Cited for
  attribution; no locator is used.

Open-access accounts:

- V. Shoup, *A Computational Introduction to Number Theory and Algebra*, version 2, 2008, the second
  edition published by Cambridge University Press; the electronic version is free under a Creative
  Commons licence at [shoup.net/ntb][Shoup]. Page numbers are those of that version. Covers Layers
  1–3 over `𝔽_q`: the factorization of `X^(q^ℓ) − X` into the monic irreducibles of degree dividing
  `ℓ`, Theorem 19.10, p. 513 (1.1); `p`-th roots and the squarefree part `f / gcd(f, f′)` for monic
  `f`, Theorems 20.3 and 20.4, p. 527, and Algorithm SFD with Theorem 20.5, p. 528 (1.0);
  distinct-degree factorization, §20.4.1, pp. 530–531 (1.2); equal-degree splitting with the trace
  polynomial for `p = 2`, (20.4), p. 532, and with `a^((q^k − 1)/2) − 1` for odd `p`, (20.5),
  pp. 535–536 (Layer 3); Berlekamp's subalgebra, its dimension and the kernel of
  `α ↦ α^q − α`, §20.5, pp. 538–541 (Layer 2).
- A. K. Lenstra, H. W. Lenstra Jr. and L. Lovász, Factoring polynomials with rational
  coefficients, *Math. Ann.* 261 (1982), 515–534, open at the [Leiden mathematical institute][LLL].
  Covers Layers 6 and 7 and 4.4: reduced bases, (1.4)–(1.5), p. 516; size reduction and the
  exchange step, (1.15)–(1.22), pp. 518–520; termination through the product of the Gram
  determinants, (1.23)–(1.25), pp. 521–522 (6.2, 6.3); the transfer of divisibility from `p` to
  `p^k`, (2.5), p. 526 (4.4); the factor lattice, (2.6), pp. 526–527 (7.2); the first vector of a
  reduced basis, (2.7) and (2.13), pp. 527–528 (7.3).
- J. Klüners, The van Hoeij algorithm for factoring polynomials, survey chapter, author's version
  at [Paderborn][Klueners]. Covers Layer 5: the Zassenhaus algorithm for monic squarefree `f`
  with `p ∤ disc(f)`, Hensel lifting, the coefficient bound (Theorem 1, p. 3) and balanced
  residues, §2, pp. 2–3 (5.1, 5.2); and the polynomials of degree `2^ℓ` with Galois group
  `(ℤ/2)^ℓ` that have at least `n/2` factors modulo every prime, p. 3 (5.3).
- F. Winkler, *Computer Algebra*, lecture notes, chapter 5 "Factorization", RISC Linz, 2012, at
  [RISC][Winkler5] (printed pp. 63–76), an account by the author of the cited book. Covers
  Berlekamp's algorithm over `ℤ_p` (Lemma 5.1.1 and (5.1.2), p. 64; Theorem 5.1.2, p. 65; Layer 2);
  multifactor Hensel lifting (Theorem 5.2.2, p. 67; 4.3) and recombination (the Berlekamp–Hensel
  algorithm, p. 69; 5.2); and the norm method in characteristic `0` (§5.3: the norm and its
  multiplicativity (5.4.1), p. 73; Theorems 5.3.1 and 5.3.2, p. 74; Lemma 5.3.3 and Theorem 5.3.5,
  p. 75; Layer 8).

[Shoup]: https://shoup.net/ntb/ntb-v2.pdf
[LLL]: https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1982f/art.pdf
[Klueners]: https://math.uni-paderborn.de/fileadmin/mathematik/AG-Computeralgebra/Publications-klueners/factor_lll.pdf
[Winkler5]: https://www3.risc.jku.at/education/courses/ws2012/ca/5-factorize.pdf
[ComputationalNumberTheory]: ../ComputationalNumberTheory/README.md
[GeometryOfNumbersAndQuadraticArithmetic]: ../GeometryOfNumbersAndQuadraticArithmetic/README.md
[ClassicalArithmeticCompletion]: ../ClassicalArithmeticCompletion/README.md
[EffectiveDiophantineMethods]: ../EffectiveDiophantineMethods/README.md
[FormalLaurentPuiseux]: ../FormalLaurentPuiseux/README.md
[LatticePackingsAndPerfectForms]: ../LatticePackingsAndPerfectForms/README.md
[CharacterSumsOverFiniteFields]: ../CharacterSumsOverFiniteFields/README.md
[FiniteReductiveGroups]: ../RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md
[SieveMethodsAndPrimePatterns]: ../SieveMethodsAndPrimePatterns/README.md
[PolynomialRemainderSequencesAndResultants]: ../PolynomialRemainderSequencesAndResultants/README.md
[PolynomialsOverFiniteFields]: ../PolynomialsOverFiniteFields/README.md
