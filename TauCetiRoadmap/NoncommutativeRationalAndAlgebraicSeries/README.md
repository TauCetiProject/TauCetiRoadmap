# Roadmap: Rational and algebraic series in noncommuting variables

**Summary.** This roadmap builds the theory of formal series in noncommuting variables: functions
on the words over an alphabet, multiplied by summing over the finitely many ways of cutting a word
in two. Its objects are these series with their units, supports and Hadamard products; the
rational series and the linear representations (weighted automata) that recognize them; the
algebraic series, defined by proper polynomial systems; the commutative images of all of these;
and their specializations at noncommutative Laurent monomials.

The headline theorems are these.

- **Schützenberger's theorem.** Over a commutative ring `R` and a finite alphabet, a series is
  rational, that is, lies in the smallest subalgebra containing the polynomials and closed under
  inverses, exactly when it is recognizable, `⟨f, w⟩ = λ μ(w) γ` for a monoid homomorphism `μ` from
  words to `d × d` matrices over `R`. Rational series are recognizable over every alphabet, and over
  every infinite alphabet and nontrivial `R` the series of all one-letter words is recognizable and
  not rational. A series is a unit exactly when its constant term is a unit, and a linear system
  whose matrix of constant terms is invertible over `R` has rational solutions when its data are
  rational.
- **Algebraic series and languages.** Every proper algebraic system `zᵢ = pᵢ(x, z)` has exactly one
  solution without constant terms, over every commutative semiring. The language of a context-free
  grammar without empty or unit rules is the support of the solution over `ℕ`; when that solution
  has only coefficients `0` and `1` (the grammar is unambiguous), the characteristic series of the
  language is algebraic over every commutative semiring. The words that reduce to the identity in
  a free group of finite rank form such a language.
- **Commutative images.** Over a field `K` and a finite alphabet, the commutative image of a
  rational series is rational, that of an algebraic series is algebraic over `K(x)`, and the
  Hadamard product of a rational and an algebraic series is algebraic.
- **Noncommutative diagonals.** If `S` is a rational series in letters `x_a, y_a` (`a` in a finite
  set) with coefficients in `K(t)`, and the coefficients of the words that reduce to a free-group
  element `u` under `y_a ↦ x_a⁻¹` are summable in `K((t))`, their sum is algebraic over `K(t)`. In
  particular, for a Laurent polynomial `P` in noncommuting variables, `∑ₙ [u] Pⁿ tⁿ` is algebraic.

The series in noncommuting variables are Tau Ceti's word series, whose carrier FreeProbability
specifies. The commutative theory of rational, algebraic and D-finite series, Hadamard products and
diagonals is HadamardProductsAndDFiniteSeries, whose rational series in several variables and
diagonals this roadmap uses; it proves the algebraicity of diagonals of bivariate rational series
directly, and this roadmap only adds a second, noncommutative, representation of those diagonals.
Rationality of a power series in one variable is ClassicalArithmeticCompletion's. Regular
languages and context-free grammars are Mathlib's.

Layer 1 develops series in noncommuting variables: units and the geometric series, polynomials,
supports and Hadamard products, the abelianization, rational series, linear representations and
recognizable series, linear systems with a unit constant matrix, and Schützenberger's theorem with
the comparison of rational supports and regular languages. Layer 2 treats proper algebraic systems,
algebraic series, the grammars and unambiguous languages of systems over `ℕ`, the free-group
identity language, the Jacobian criterion and the algebraicity of abelianizations and of
rational ⊙ algebraic products. Layer 3 specializes series at `1` and at noncommutative Laurent
monomials and proves the theorem on noncommutative diagonals with its corollaries.

## Conventions

- **Coefficients.** `R` is a commutative ring in the statements about inverses, rational and
  recognizable series (§§1.4–1.7, the items on inverses of §§1.3 and 2.2, and §2.7); §1.1 and
  the first item of §1.6 hold
  over every ring, §§1.2–1.3 over every commutative semiring, and the algebraic systems and
  algebraic series of §§2.1–2.4 over every commutative semiring, so that `ℕ` counts derivations.
  `K` is a field where a section says so (§1.4 for the abelianization and one-letter statements,
  the Hankel criterion of §1.5, §§2.5, 2.6 and Layer 3). The ring generality costs nothing: a word
  series is invertible exactly when its constant coefficient is a unit (§1.1), and every linear
  system that a proof solves has a matrix of constant coefficients that is a unit over `R` (§1.6),
  so no division by a non-unit occurs. Over the zero ring every series is `0`; the statements hold
  there, and those that need a nonzero coefficient say `[Nontrivial R]`. Rational series over
  semirings, defined with a star operation in place of the inverse, are not treated.
- **Word series.** A series in noncommuting variables is Tau Ceti's `TauCeti.WordSeries ι R`, a
  function on the free monoid `FreeMonoid ι`. Its product is the convolution over cuts,
  `⟨f g, w⟩ = ∑_{u v = w} ⟨f, u⟩ ⟨g, v⟩`, a sum over the `|w| + 1` factorizations of `w`
  (Tau Ceti's `TauCeti.WordSeries.coeff_mul`, summing over
  `Finset.HasMulAntidiagonal.mulAntidiagonal w`); it never permutes letters. The alphabet `ι` is
  any type; finiteness (`[Finite ι]`) is written where it is used. `⟨f, w⟩` is `coeff w f`,
  `|w| = w.toList.length` is the length of a word, `|w|_a` the number of occurrences of the letter
  `a`, `1` is the empty word, `xᵢ = X i` is the series of the letter `i`, and the constant
  coefficient is `constantCoeff f = ⟨f, 1⟩`. A series is *proper* when its constant coefficient is
  `0`. The inverse is Mathlib's `Ring.inverse`, which is `0` on non-units; every statement about
  inverses holds with this value.
- **Polynomials.** Noncommutative polynomials are Mathlib's free algebra `FreeAlgebra R ι`. The
  coefficient of a word `w` in a polynomial `p` is `(FreeAlgebra.basisFreeMonoid R ι).repr p w`
  (`polyCoeff p w`).
  Polynomials are read as word series through the algebra map `ofFreeAlgebra` of §1.2.
- **Languages and automata.** A language is Mathlib's `Language ι`, a set of `List ι`; words of
  `FreeMonoid ι` and lists are identified by `FreeMonoid.toList` and `FreeMonoid.ofList`. Automata
  that define characteristic series are deterministic (Mathlib's `DFA`), so that each word of the
  language has coefficient `1`: the transition matrices of a nondeterministic automaton count
  accepting runs, which may be several for one word (§1.5, Checks). For the same reason a grammar
  defines a characteristic series only when it is unambiguous (§2.3). The support of a rational or
  algebraic series is named `Language.IsRationalSupport R L` (§1.7) or
  `Language.IsAlgebraicSupport R L` (§2.2); these are Stanley's "rational" and "algebraic" languages
  over `R`, and are never called "regular" or "context-free": in this roadmap those words mean only
  Mathlib's `Language.IsRegular` and `Language.IsContextFree`. Over a finite nontrivial ring the
  rational supports over a finite alphabet are exactly the regular languages, and over `ℚ` they are
  not (§1.7).
- **Series in several variables.** `MvPowerSeries σ R`; rationality of series in several
  variables is `MvPowerSeries.IsRational` of HadamardProductsAndDFiniteSeries §2.3 (over a field,
  `Q F = P` with `Q ≠ 0`), and the diagonal is `MvPowerSeries.diagonal` of its §1.2.
- **Free groups.** For a type `A`, the alphabet of the noncommutative Laurent monomials is
  `A ⊕ A`, with `x_a = Sum.inl a` and `y_a = Sum.inr a`; `toFreeGroup A : FreeMonoid (A ⊕ A) →*
  FreeGroup A` sends `x_a` to `a` and `y_a` to `a⁻¹`. The word `w` *reduces to* `u` when
  `toFreeGroup A w = u`.
- **Pushing coefficients forward.** A series is pushed forward along a monoid homomorphism `φ` out
  of the free monoid by summing its coefficients over each fibre of `φ`. For the content map to
  `ι →₀ ℕ` every fibre is finite (§1.3), and the pushforward is the abelianization; for
  `toFreeGroup A` the fibres are infinite, and the pushforward at `u` is defined only when the
  coefficients on the fibre are summable (§3.2).
- **Laurent series.** `K((t))` is Mathlib's `LaurentSeries K` (`K⸨X⸩`), and `K(t)` is `RatFunc K`,
  embedded in it by Mathlib's `RatFunc.coeToLaurentSeries` (the algebra structure is Mathlib's
  scoped instance `RatFunc.liftAlgebra`). A family of Laurent series is summable when it is a
  `HahnSeries.SummableFamily ℤ K`, and its sum is `hsum`.
- **Namespace.** Implementations live in the `TauCeti` namespace, with `WordSeries.` names for
  word series. `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.NoncommutativeRationalAndAlgebraicSeries`.

## Layer 1: series in noncommuting variables

### 1.1 Units and the geometric series

`R` is a ring, not necessarily commutative. Prove:

- units (`WordSeries.isUnit_iff_isUnit_constantCoeff`): a word series is a unit exactly when its
  constant coefficient is a unit of `R`; over a division ring, exactly when the constant
  coefficient is nonzero;
- the geometric series (`WordSeries.inverse_one_sub`): for proper `f`,
  `⟨(1 − f)⁻¹, w⟩ = ∑_{n ≤ |w|} ⟨fⁿ, w⟩`, a finite sum since `⟨fⁿ, w⟩ = 0` for `n > |w|`;
- the general inverse: if `c = constantCoeff f` is a unit, then
  `f⁻¹ = (1 − g)⁻¹ c⁻¹` with `g = 1 − c⁻¹ f` proper.

*Source:* EC2 Definition 6.5.1 (2nd ed. p. 211) and §6.5, p. 196; Berstel–Reutenauer 2011, Ch. 1,
pp. 3–28 (2006 version: §I.4 and Exercise I.4.5); Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Inverse.lean`.

*Needs:* Tau Ceti `TauCeti.WordSeries`, `TauCeti.WordSeries.coeff_mul`,
`TauCeti.WordSeries.constantCoeff`, `TauCeti.WordSeries.coeff_pow_eq_zero_of_length_lt`; Mathlib
`Ring.inverse`.

**Checks.**

- `(1 − x_a − x_b)⁻¹` has every coefficient `1`.
- `(1 − x_a)⁻¹ (1 − x_b)⁻¹ = ∑ x_aⁱ x_bʲ` has coefficient `0` at `x_b x_a`, while
  `(1 − x_b)⁻¹ (1 − x_a)⁻¹` has coefficient `1` there: inverses of noncommuting series do not
  commute.
- `x_a` is not a unit, and over `ℤ` neither is `2 + x_a`, whose constant coefficient is nonzero but
  not a unit: the criterion "constant term `≠ 0`" is the division-ring case.

### 1.2 Polynomials, supports and the Hadamard product

`R` is a commutative semiring. Prove:

- polynomials (`WordSeries.ofFreeAlgebra`, `WordSeries.coeff_ofFreeAlgebra`): the `R`-algebra map
  `FreeAlgebra R ι → WordSeries ι R` sending each generator to its letter has coefficients the
  coordinates in the word basis `FreeAlgebra.basisFreeMonoid`; it is injective, and its range is
  the set of series of finite support (`WordSeries.mem_range_ofFreeAlgebra_iff`);
- supports and characteristic series (`WordSeries.support`, `WordSeries.ofLanguage`): the support
  of `f` is the language of the `w.toList` with `⟨f, w⟩ ≠ 0`; the characteristic series of a
  language `L` has coefficient `1` on the words of `L` and `0` elsewhere; over a nontrivial `R`,
  `support (ofLanguage R L) = L` (`WordSeries.support_ofLanguage`); and `ofLanguage R` sends `⊤`
  to `∑_w w`, the empty language to `0` and `{[]}` to `1`;
- the Hadamard product (`WordSeries.hadamard`): `⟨f ⊙ g, w⟩ = ⟨f, w⟩ ⟨g, w⟩`; it is bilinear,
  associative and commutative with identity `∑_w w`, and
  `ofLanguage R L ⊙ ofLanguage R M = ofLanguage R (L ⊓ M)` (`WordSeries.hadamard_ofLanguage`).

*Source:* EC2 Definition 6.5.2(a), Definition 6.6.4(b) and p. 207; Berstel–Reutenauer 2011, Ch. 1
(2006 version: Theorem I.5.3); Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Basic.lean`,
`NoncommutativeSeries/Hadamard.lean`.

*Needs:* Tau Ceti `TauCeti.WordSeries`, `TauCeti.WordSeries.coeff_mul`; Mathlib
`FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`, `Language`, `FreeMonoid.toList`.

**Checks.**

- `ofFreeAlgebra (x_a x_b − x_b x_a)` is nonzero, with coefficients `1` at `ab` and `−1` at `ba`.
- Over `ℤ`, `support (2 • ofLanguage ℤ L) = L`; over `ZMod 2` the series `2 • ofLanguage L` is
  `0` and its support is empty: the support depends on the coefficient ring.
- Over the zero ring, `ofLanguage R L = 0` and its support is empty for every `L`: the
  hypothesis that `R` is nontrivial in the second item is needed.
- Over a one-letter alphabet, the Hadamard product corresponds under Tau Ceti's
  `TauCeti.WordSeries.powerSeriesEquiv` to the Hadamard product of power series of
  HadamardProductsAndDFiniteSeries §1.1.

### 1.3 The abelianization

`R` is a commutative semiring. The content of a word counts the occurrences of each letter, a
monoid homomorphism `FreeMonoid ι →* Multiplicative (ι →₀ ℕ)` (`WordSeries.content`). Prove:

- finite fibres (`WordSeries.ncard_content_fibre`): over every alphabet, finite or not, the words of
  content `n` form a finite set with `Finsupp.multinomial n` elements;
- the abelianization (`WordSeries.abelianize`), whose coefficient at `xⁿ` is the sum of `⟨f, w⟩`
  over the words `w` of content `n`, is an `R`-algebra homomorphism
  `WordSeries ι R →ₐ[R] MvPowerSeries ι R` sending `x_i` to the variable `X i`
  (`exists_algHom_abelianize`);
- on polynomials it is the map `FreeAlgebra R ι → MvPolynomial ι R` sending each generator to its
  variable, followed by the inclusion into power series (`WordSeries.abelianize_ofFreeAlgebra`);
- it preserves constant coefficients, sends series vanishing on the words of length `< n`
  (Tau Ceti's `TauCeti.WordSeries.filtration n`) to series vanishing in total degree `< n`, and,
  over a commutative ring, commutes with `Ring.inverse` (`WordSeries.abelianize_inverse`).

*Source:* EC2 §6.5, p. 197; Salomaa–Soittola, Ch. IV, pp. 118–162; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Abelianization.lean`.

*Needs:* §§1.1, 1.2; Tau Ceti `TauCeti.WordSeries.filtration`; Mathlib `MvPowerSeries`,
`MvPolynomial`, `FreeMonoid.lift`, `finsum`, `Finsupp.multinomial`.

**Checks.**

- `abelianize (x_a x_b − x_b x_a) = 0`: the abelianization is not injective.
- `abelianize ((1 − x_a − x_b)⁻¹) = (1 − X a − X b)⁻¹`, with coefficient `C(i + j, i)` at
  `X aⁱ X bʲ`, the number of words with `i` letters `a` and `j` letters `b`.
- `abelianize (ofLanguage R {aⁿbⁿ : n ≥ 0}) = ∑ (X a X b)ⁿ`, although the language is not regular.

### 1.4 Rational series

`R` is a commutative ring. The rational series (`WordSeries.rationalSubalgebra R ι`) form the
smallest subalgebra of `WordSeries ι R` that contains the polynomials and contains `Ring.inverse f`
for each of its elements `f`; `WordSeries.IsRational f` is membership. Prove:

- generation by the letters (`WordSeries.rationalSubalgebra_eq`): the smallest subalgebra
  containing every `x_i` and closed under `Ring.inverse` is the same;
- finitely many letters (`WordSeries.IsRational.exists_finset`): the words in the support of a
  rational series use letters from one finite set;
- over a field `K`: the abelianization of a rational series is rational in the sense of
  HadamardProductsAndDFiniteSeries §2.3 (`WordSeries.IsRational.abelianize`); and over a
  one-letter alphabet, `f` is rational exactly when the power series corresponding to it under
  `TauCeti.WordSeries.powerSeriesEquiv` is rational in the sense of ClassicalArithmeticCompletion
  §2.26 (`WordSeries.isRational_powerSeriesEquiv_iff`).

*Source:* EC2 Definition 6.5.2(b) and pp. 196–197; Berstel–Reutenauer 2011, Ch. 1 (2006 version:
§I.4); Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Inverse.lean`,
`NoncommutativeSeries/InfiniteAlphabet.lean`.

*Needs:* §§1.1–1.3; HadamardProductsAndDFiniteSeries §2.3; ClassicalArithmeticCompletion §2.26;
Tau Ceti `TauCeti.WordSeries.powerSeriesEquiv`.

**Checks.**

- `(1 − x_a x_b)⁻¹ = ∑ (ab)ⁿ` is rational; for finite `ι`, `∑_w w = (1 − ∑_i x_i)⁻¹` is rational.
- Over an infinite alphabet and nontrivial `R`, `∑_i x_i` uses infinitely many letters and is not
  rational.

### 1.5 Linear representations and recognizable series

A linear representation with a finite type of states `σ` (`WordSeries.LinearRepresentation ι R σ`,
with `[Fintype σ] [DecidableEq σ]`) is a monoid homomorphism `μ : FreeMonoid ι →* Matrix σ σ R`,
a row vector `λ` and a column vector `γ`; its series has `⟨f, w⟩ = λ μ(w) γ` for every word `w`,
the empty word included (`LinearRepresentation.toSeries`). A series is recognizable when it is the
series of some linear representation with `σ : Type` (`WordSeries.IsRecognizable`), as Mathlib's
`Language.IsRegular` quantifies over its state types. Prove, for a commutative ring `R`:

- nonempty words suffice (`WordSeries.isRecognizable_iff_forall_ne_one`): `f` is recognizable
  exactly when some representation agrees with `f` on the nonempty words; in particular `f + c` is
  recognizable exactly when `f` is, for every constant `c`;
- closure: constants, letters, sums, scalar multiples, products (`WordSeries.IsRecognizable.mul`,
  by block upper-triangular matrices, Mathlib `Matrix.fromBlocks`), inverses
  (`WordSeries.IsRecognizable.inverse`) and Hadamard products
  (`WordSeries.IsRecognizable.hadamard`, with state type `σ × τ` and Kronecker products, Mathlib
  `Matrix.kroneckerMap`);
- deterministic automata (`WordSeries.isRecognizable_ofLanguage_of_isRegular`): if a `DFA` with
  finite state type accepts `L`, its transition matrices (the `0`–`1` matrices of the transition
  function), the indicator row of the start state and the indicator column of the accepting states
  are a linear representation of `ofLanguage R L`, over every alphabet;
- the Hankel criterion, over a field `K` (`WordSeries.isRecognizable_iff_finiteDimensional`,
  `WordSeries.exists_linearRepresentation_card_eq_finrank`): with the left quotients
  `⟨u⁻¹ f, v⟩ = ⟨f, u v⟩` (`leftQuotient u f`), `f` is recognizable exactly when the `K`-span of its
  left quotients is finite-dimensional, and then `f` has a representation whose number of states is
  that dimension.

*Source:* EC2 Definition 6.5.3 and the proof of Theorem 6.5.7; Berstel–Reutenauer 2011, Ch. 2, pp.
29–46 (2006 version: Theorem II.1.5); Fliess 1974; Flajolet–Sedgewick, Proposition I.3,
p. 57 (deterministic automata); Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Recognizable.lean`.

*Needs:* §§1.1, 1.2; Mathlib `Matrix`, `Matrix.fromBlocks`, `Matrix.kroneckerMap`,
`FreeMonoid.lift`, `DFA`, `Language.IsRegular`, `Submodule.span`, `FiniteDimensional`,
`Module.finrank`.

**Checks.**

- `∑_w |w|_a w` over the letters `a, b` has the representation `μ(a) = [[1, 1], [0, 1]]`,
  `μ(b) = 1`, `λ = (1, 0)`, `γ = (0, 1)`.
- The Hadamard product of series with representations on `p` and `q` states has one on `p · q`
  states; for `∑_w |w|_a w ⊙ ∑_w |w|_a w = ∑_w |w|_a² w` that is `4` states.
- A nondeterministic automaton over the one letter `a` with two states, both initial and both
  accepting, and the transitions `1 → 1`, `2 → 2`, has transition matrix `μ(a) = 1`, `λ = (1, 1)`,
  `γ = (1, 1)`, and gives the series `∑ 2 aⁿ`: it counts accepting runs, and is not the
  characteristic series `∑ aⁿ` of its language. Determinism is what makes the deterministic-automaton
  item true.
- `f = ofLanguage K {aⁿbⁿ : n ≥ 0}`: the left quotient by `aᵏ` has coefficient `1` at `bᵏ` and `0`
  at every `bʲ`, `j < k`, so the quotients by `1, a, a², …` are linearly independent and `f` is not
  recognizable.

### 1.6 Linear systems with a unit constant matrix

Let `n` be a finite type and `M` an `n × n` matrix of word series; its constant matrix is
`M.map constantCoeff`, a matrix over `R`. Prove:

- over every ring `R` (`WordSeries.isUnit_iff_isUnit_map_constantCoeff`): `M` is a unit of
  `Matrix n n (WordSeries ι R)` exactly when its constant matrix is a unit of `Matrix n n R`; so a
  system `B M = d` (`B ᵥ* M = d`, row vectors of series) with a unit constant matrix has exactly
  one solution `B = d M⁻¹`, for arbitrary `d`. Route: with `M₀` the constant matrix read as
  constant series, `M = M₀ (1 + N)` with `N = M₀⁻¹ (M − M₀)` proper, and `(1 + N)⁻¹ = ∑ (−N)ᵏ`,
  whose entries at a word `w` are finite sums since `Nᵏ` has entries vanishing on words of length
  `< k`;
- over a commutative ring `R` (`WordSeries.isRational_inverse_apply`,
  `WordSeries.isRational_of_vecMul_eq`): if the entries of `M` are rational and its constant matrix
  is a unit, the entries of `M⁻¹` are rational, and so is the solution of `B M = d` for rational
  `d`. Route: multiplying by the scalar matrix `M₀⁻¹` (rational entries) reduces to `M = 1 + N`
  with `N` proper; eliminate the last unknown, whose coefficient `1 + N_nn` has constant
  coefficient `1` and so a rational inverse (§§1.1, 1.4); the remaining system of size `|n| − 1`
  again has the form `1 + N′` with `N′` proper and rational, and induction on `|n|` concludes.

Stanley's Lemma 6.5.6 is the case `M = 1 + C` with `C` proper, over a field. The pivot of every
elimination step is a series with constant coefficient `1`, so no step divides by a non-unit of
`R`, and over the zero ring every statement is trivially true.

*Source:* EC2 Lemma 6.5.6; Berstel–Reutenauer 2011, Ch. 1 (2006 version: Lemma I.4.1); Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Schutzenberger.lean`.

*Needs:* §§1.1, 1.4; Tau Ceti `TauCeti.WordSeries.filtration`; Mathlib `Matrix`, `Matrix.map`,
`Matrix.vecMul`, `Ring.inverse`.

**Checks.**

- Letters `a, b` over `ℤ`, `M = [[x_a, 1], [1, x_b]]`: the constant matrix `[[0, 1], [1, 0]]` is a
  unit although `M` is not of Stanley's form `1 + C`; the solution of `B M = (d₁, d₂)` is
  `B₁ = (d₂ − d₁ x_b)(1 − x_a x_b)⁻¹`, `B₂ = d₁ − B₁ x_a`.
- Over `ℤ`, `M = [[2]]` has constant matrix of nonzero determinant that is not a unit, and
  `B M = 1` has no solution: the hypothesis is that the constant matrix is a unit, not that its
  determinant is nonzero.
- Over the zero ring every matrix is a unit and every series rational; the statements hold.

### 1.7 Schützenberger's theorem

`R` is a commutative ring. Prove:

- rational implies recognizable over every alphabet (`WordSeries.IsRational.isRecognizable`), by
  the closure properties of §1.5;
- recognizable implies rational over a finite alphabet; with the previous item,
  **Schützenberger's theorem** (`WordSeries.isRational_iff_isRecognizable`, `[Finite ι]`). Route:
  for a representation `μ`, let `N` be the proper matrix `∑_x μ(x) x` of polynomials (a finite sum
  because `ι` is finite); the matrix `A` with entries `A_ij = ∑_w μ(w)_ij w`, summed over all words
  including the empty one, satisfies `A (1 − N) = 1`, whose constant matrix is `1`; by §1.6 the
  entries of `A` are rational, and `f = λ A γ`;
- the alphabet hypothesis is needed (`WordSeries.isRecognizable_and_not_isRational_sum_X`): over
  every infinite alphabet and nontrivial `R`, the series `∑_i x_i` of all one-letter words is
  recognizable, by the representation on two states with `μ(x_i) = [[0, 1], [0, 0]]` for every
  `i`, `λ = (1, 0)`, `γ = (0, 1)`, and it is not rational (§1.4);
- corollaries for a finite alphabet: the Hadamard product of rational series is rational
  (`WordSeries.IsRational.hadamard`), and the characteristic series of a regular language is
  rational (`WordSeries.isRational_ofLanguage_of_isRegular`);
- rational supports: define `Language.IsRationalSupport R L`, `L` is the support of a rational
  series over `R`. Over a finite alphabet and nontrivial `R` every regular language is a rational
  support (`Language.isRationalSupport_of_isRegular`); and if `R` is moreover finite, the rational
  supports are exactly the regular languages (`Language.isRationalSupport_iff_isRegular`). Route
  for the converse: for a representation on `σ`, the row vectors `λ μ(w)` lie in the finite set
  `R^σ`, so the automaton with states `R^σ`, start `λ`, transitions `v ↦ v μ(x)` and accepting
  states `{v : v γ ≠ 0}` is a `DFA` accepting the support;
- finiteness of `R` is needed (`isRationalSupport_and_not_isRegular`): over `ℚ` and the two letters
  `a, b`, the language `{w : |w|_a ≠ |w|_b}` (`unequalCounts`) is a rational support and is not
  regular. Route: it is the support of `∑_w (|w|_a − |w|_b) w`, which is recognizable by
  `μ(a) = [[1, 1], [0, 1]]`, `μ(b) = [[1, −1], [0, 1]]`, `λ = (1, 0)`, `γ = (0, 1)`, and its
  complement is not regular.

*Source:* EC2 Theorem 6.5.7 (2nd ed. p. 217) and its proof, Definition 6.6.4(b); Schützenberger
1961; Berstel–Reutenauer 2011, Theorem 1.7.1 and Ch. 3, pp. 47–64, Theorem 3.2.10 (2006 version:
Theorem I.6.1, Proposition III.2.4, Example III.3.1); Salomaa–Soittola, Ch. II, pp. 16–75; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Schutzenberger.lean`,
`NoncommutativeSeries/InfiniteAlphabet.lean`.

*Needs:* §§1.4–1.6; Mathlib `Language.IsRegular`, `DFA`, `Matrix`.

**Checks.**

- Over an infinite alphabet the statement "recognizable implies rational" without `[Finite ι]` is
  false (third item); over the same alphabet the language of the words of length `1` is regular
  (a `DFA` with three states) and its characteristic series is `∑_i x_i`: the corollary
  on regular languages needs a finite alphabet.
- Over `𝔽_p` the representation of the last item gives the support `{w : |w|_a ≢ |w|_b mod p}`,
  which is regular, as the finite-ring item requires. Over the infinite field `𝔽_p(s)` of
  characteristic `p`, `∑_w (s^{|w|_a} − s^{|w|_b}) w` is rational (diagonal representation
  `μ(a) = diag(s, 1)`, `μ(b) = diag(1, s)`, `λ = (1, −1)`, `γ = (1, 1)`) with the non-regular
  support `{w : |w|_a ≠ |w|_b}`: the finiteness of `R`, not its characteristic, is what the item
  uses.
- `ofLanguage R {a}* {b}* = (1 − x_a)⁻¹ (1 − x_b)⁻¹`.
- Over a field, `ofLanguage K {aⁿbⁿ : n ≥ 0}` is not recognizable (§1.5, Checks), hence not
  rational, although its abelianization `∑ (X a X b)ⁿ = (1 − X a X b)⁻¹` is rational: rationality
  of the abelianization does not characterize rational series.

## Layer 2: algebraic series

### 2.1 Proper algebraic systems

`R` is a commutative semiring and `κ` any type of unknowns. A system is a family
`p : κ → FreeAlgebra R (ι ⊕ κ)` of polynomials in the letters and the unknowns `z_j = Sum.inr j`;
it is proper (`WordSeries.IsProperSystem`) when no `pᵢ` has a constant term or a term `c z_j`. For
a family `r` of series, `WordSeries.substSystem r` is the `R`-algebra map sending each letter to
itself and each `z_j` to `r j`. A solution (`WordSeries.IsSolution`) is a family of proper series
with `rᵢ = substSystem r (pᵢ)` for every `i`. Prove (`WordSeries.existsUnique_isSolution`) that
every proper system has exactly one solution. Route: the coefficient of `w` in
`substSystem r (pᵢ)` depends only on the coefficients of the `r j` at words shorter than `w`;
define the solution by induction on `|w|`. No subtraction is used, so the statement holds over
semirings such as `ℕ`.

*Source:* EC2 Definition 6.6.1 (2nd ed. p. 219), Proposition 6.6.3; Salomaa–Soittola, Ch. IV,
pp. 118–162; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/ProperSystem.lean`.

*Needs:* Tau Ceti `TauCeti.WordSeries`, `TauCeti.WordSeries.filtration`; Mathlib
`FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`.

**Checks.**

- One letter `x`, `z = x + z²`: the coefficient of `xⁿ⁺¹` in the solution is `catalan n`.
- Letters `a, b`, `z = ab + azb + abz + azbz`: the solution is the characteristic series of the
  nonempty Dyck words (Mathlib `DyckWord`, `a` an up step); its coefficients at the words of
  lengths `2, 4, 6, 8, 10` sum to `1, 2, 5, 14, 42`.
- `z = z` is not proper, and every proper series solves it; `z = 1 + xz` is not proper, and it has
  no proper solution: both conditions of properness are needed for existence and uniqueness.

### 2.2 Algebraic series and algebraic supports

`R` is a commutative semiring. A series `f` is algebraic (`WordSeries.IsAlgebraicSeries`) when
`f = constantCoeff f + rᵢ` for a component `rᵢ` of the solution of a proper system with finitely
many unknowns (`κ : Type`, `[Finite κ]`). Prove:

- constants, letters and polynomials are algebraic;
- sums (`WordSeries.IsAlgebraicSeries.add`) and products (`WordSeries.IsAlgebraicSeries.mul`) of
  algebraic series are algebraic; over a commutative ring, so are inverses
  (`WordSeries.IsAlgebraicSeries.inverse`), so that the algebraic series form a subalgebra
  of `WordSeries ι R` closed under `Ring.inverse`. Route: for `f = a + z_f` and
  `g = b + z_g`, adjoin an unknown `z` with the equation `z = p_f + p_g` for the sum,
  `z = a p_g + b p_f + z_f z_g` for the product and `z = p_h + p_h z` for `(1 − h)⁻¹ − 1` with `h`
  proper, where `p_f`, `p_g`, `p_h` are the right sides of `z_f`, `z_g`, `z_h`, so that the new
  system stays proper;
- over a commutative ring, rational series are algebraic (`WordSeries.IsRational.isAlgebraicSeries`),
  from the previous item and §1.4;
- the support of an algebraic series uses finitely many letters;
- algebraic supports: define `Language.IsAlgebraicSupport R L`, `L` is the support of an algebraic
  series over `R`; over a commutative ring every rational support is an algebraic support.

Their comparison with Mathlib's context-free languages is §2.3 for supports of systems over `ℕ`,
and is not treated over other coefficient rings.

*Source:* EC2 Definition 6.6.4; Salomaa–Soittola, Ch. IV, pp. 118–162; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/ProperSystem.lean`.

*Needs:* §§1.2, 1.4, 2.1.

**Checks.**

- `ofLanguage R {aⁿbⁿ : n ≥ 1}` is algebraic, with the system `z = ab + azb`; over a field it is
  not rational (§1.5, Checks; §1.7).
- The constant series `c` is algebraic: `0` is the solution of the proper system `z = 0`.

### 2.3 Grammars and unambiguous languages

Let `κ` be a finite type of unknowns and `p` a proper system over `ℕ`. Its grammar
(`WordSeries.systemGrammar p i`) is Mathlib's `ContextFreeGrammar ι` with nonterminals `κ`,
initial nonterminal `i`, and a rule `z_j → m` for each word `m` in letters and unknowns with
nonzero coefficient in `p_j`, the letters read as terminals and the unknowns as nonterminals
(`Symbol.terminal`, `Symbol.nonterminal`); it has no rule with empty right side and none whose
right side is one nonterminal. Let `r` be the solution of `p` over `ℕ` (§2.1). Prove:

- supports are languages (`WordSeries.support_eq_language_systemGrammar`): the support of `rᵢ` is
  the language of `systemGrammar p i`. Route: induction on the length of the word, using that
  every rule lengthens the derived word or replaces a nonterminal by terminals;
- change of coefficients (`WordSeries.natSystemMap`, `WordSeries.isSolution_natSystemMap`): for every
  commutative semiring `R`, the images in `R` of the coefficients of `r` form the solution of the
  system with coefficients read in `R`;
- unambiguous languages (`WordSeries.isAlgebraicSeries_ofLanguage_of_unambiguous`): call the
  component `i` unambiguous when every coefficient of `rᵢ` is `0` or `1`; then `rᵢ` is the
  characteristic series of the language `L` of `systemGrammar p i`, and `ofLanguage R L` is
  algebraic over every commutative semiring `R`; so `L` is an algebraic support over every
  nontrivial `R`.

When every coefficient of `p` is `0` or `1`, `⟨rᵢ, w⟩` is the number of derivation trees of `w`
from `z_i`, and unambiguity is the classical notion; this roadmap uses the coefficient form, which
needs no derivation trees.

*Source:* Chomsky–Schützenberger 1963; Salomaa–Soittola, Ch. IV, pp. 118–162; Flajolet–Sedgewick,
§I.5.4, Proposition I.7, p. 80.

*Needs:* §§1.2, 2.1, 2.2; Mathlib `ContextFreeGrammar`, `ContextFreeGrammar.language`,
`ContextFreeRule`, `Symbol`.

**Checks.**

- The Dyck system of §2.1 is unambiguous: its solution has coefficients `0` and `1` (each nonempty
  Dyck word is `a u b v` in exactly one way with `u`, `v` Dyck words); the language of nonempty
  Dyck words is an algebraic support over every nontrivial `R`.
- One letter `x`, `z = x + z²`: the coefficient of `x³` is `2`, the two derivation trees of `xxx`,
  so the system is ambiguous, although its language `x⁺` is also the language of the unambiguous
  system `z = x + xz`: unambiguity is a property of the system, and the theorem is applied to an
  unambiguous one.

### 2.4 The free-group identity language

For a type `A`, the identity language `Δ_A` (`freeGroupIdentityLanguage A`) is the set of words in
the letters `x_a, y_a` that reduce to `1` in the free group on `A`. Prove that for finite `A` the
characteristic series `ofLanguage R Δ_A` is algebraic over every commutative semiring `R`
(`isAlgebraicSeries_ofLanguage_freeGroupIdentityLanguage`), so `Δ_A` is an algebraic support over
every nontrivial `R`. Route: every word of `Δ_A` factors uniquely into prime words, the nonempty
words of `Δ_A` with no nonempty proper prefix in `Δ_A`. For a letter `ℓ` with inverse letter `ℓ̄`,
a proper prefix of a prime word beginning with `ℓ` reduces to a reduced word beginning with `ℓ`;
hence a prime word beginning with `ℓ` is `ℓ v ℓ̄` with `v ∈ Δ_A` having no prime factor beginning
with `ℓ̄`. With `z` for the nonempty words of `Δ_A` and `N_ℓ` for the nonempty words of `Δ_A` with
no prime factor beginning with `ℓ`, this gives the proper system with `2 |A| + 1` unknowns

`z = ∑_ℓ (ℓ ℓ̄ + ℓ N_ℓ̄ ℓ̄)(1 + z)`, `N_ℓ = ∑_{m ≠ ℓ} (m m̄ + m N_m̄ m̄)(1 + N_ℓ)`,

with coefficients `0` and `1` (expanded); by unique factorization its solution over `ℕ` is the
family of characteristic series of these languages, so it is unambiguous and §2.3 applies.

*Source:* EC2 Example 6.6.8; Berstel 1979, §II.3, Theorem 3.7 (two-sided Dyck language); Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/FreeGroupIdentityLanguage.lean`,
`NoncommutativeSeries/FreeGroupIdentitySeries.lean`.

*Needs:* §§2.2, 2.3; Mathlib `FreeGroup`, `FreeMonoid.lift`.

**Checks.**

- One generator: the words of `Δ` of length `2n` are those with `n` letters `x` and `n` letters
  `y`, `C(2n, n)` of them (`1, 2, 6, 20, 70` for `n ≤ 4`); none has odd length.
- Two generators: the numbers of words of `Δ` of lengths `0, 2, 4, 6, 8` are `1, 4, 28, 232, 2092`
  (closed walks on the `4`-regular tree), and the solution of the system above has these
  coefficient sums at lengths `2, …, 8`, every coefficient being `0` or `1`.
- For infinite `A` and nontrivial `R`, `ofLanguage R Δ_A` uses infinitely many letters, so it is not
  algebraic by §2.2: the finiteness of `A` is needed.

### 2.5 The Jacobian criterion

Let `F` be a field, `L` a field extension of `F`, `n` a finite type, `f : n → MvPolynomial n F` and
`α : n → L` with `fᵢ(α) = 0` for all `i` and `det (∂fᵢ/∂x_j (α)) ≠ 0`. Prove that every `αᵢ` is
separable (so algebraic) over `F` (`isSeparable_of_aeval_eq_zero_of_det_ne_zero`). Route through
Mathlib: let `A = F[x]/(f)` and `g ∈ A` the image of the Jacobian determinant. The naive
presentation of `A` with `n` variables and `n` relations
(`Algebra.PreSubmersivePresentation.naive` with the identity `n → n`, whose Jacobian matrix is
`(∂fⱼ/∂xᵢ)` by `Algebra.PreSubmersivePresentation.jacobiMatrix_naive`) composed with the
presentation of the localization `A_g` with one variable and one relation
(`Algebra.PreSubmersivePresentation.localizationAway`, `Algebra.PreSubmersivePresentation.comp`)
has Jacobian `g · g` (`Algebra.PreSubmersivePresentation.comp_jacobian_eq_jacobian_smul_jacobian`),
a unit of `A_g`; so it is an `Algebra.SubmersivePresentation` of dimension `0`, `A_g` is standard
smooth of relative dimension `0` over `F`
(`Algebra.SubmersivePresentation.isStandardSmoothOfRelativeDimension`) and hence étale
(`Algebra.Etale`, Mathlib's instance for relative dimension `0`); an étale algebra over a field is
a finite product of finite separable field extensions (`Algebra.Etale.iff_exists_algEquiv_prod`);
`α` gives an `F`-algebra map `A_g → L`, since `g(α) ≠ 0`, which factors through one of the factors,
and `αᵢ` is the image of a separable element.

Mathlib states Jacobian conditions only for presentations; no roadmap states this elementwise
form, which is general field theory and is owned here.

*Source:* EC2 Lemma 6.6.9; Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Jacobian.lean`.

*Needs:* Mathlib `MvPolynomial.pderiv`, `MvPolynomial.aeval`, `Matrix.det`, `IsSeparable`,
`Algebra.PreSubmersivePresentation.naive`, `Algebra.PreSubmersivePresentation.jacobiMatrix_naive`,
`Algebra.PreSubmersivePresentation.localizationAway`, `Algebra.PreSubmersivePresentation.comp`,
`Algebra.PreSubmersivePresentation.comp_jacobian_eq_jacobian_smul_jacobian`,
`Algebra.SubmersivePresentation.isStandardSmoothOfRelativeDimension`, `Algebra.Etale`,
`Algebra.Etale.iff_exists_algEquiv_prod`.

**Checks.**

- `n = 1`, `f = Y² − 2` over `ℚ`, `α = √2 ∈ ℝ`: the Jacobian is `2√2 ≠ 0`.
- `n = 1`, `f = 0`: every `α` is a common zero and the Jacobian vanishes; `α = π ∈ ℝ` is not
  algebraic over `ℚ`, so the determinant hypothesis is needed.
- Over `F = 𝔽_p(s)`, `f = Yᵖ − s` has the inseparable root `s^(1/p)`, and its Jacobian `p Yᵖ⁻¹` is
  `0`: the conclusion "separable" is consistent with the hypothesis failing there.

### 2.6 The abelianization of an algebraic series

Let `K` be a field and `ι` finite. Prove (`isAlgebraic_abelianize`) that the abelianization of an
algebraic series is algebraic over `MvPolynomial ι K`; equivalently, by Mathlib's
`IsFractionRing.isAlgebraic_iff`, its image in the fraction field of `MvPowerSeries ι K` is
algebraic over the field of rational functions `K(x)`. Route: abelianize the system to commuting
equations `zᵢ = p̄ᵢ(x, z)` with solution `abelianize ∘ r`; because the system is proper, the matrix
`(δ_ij − ∂p̄ᵢ/∂z_j)` at the solution has determinant with constant coefficient `1`, hence nonzero;
apply §2.5 with `F` the fraction field of `MvPolynomial ι K`, `L` that of `MvPowerSeries ι K` and
`fᵢ = zᵢ − p̄ᵢ`.

*Source:* EC2 Theorem 6.6.10; Salomaa–Soittola, Ch. IV, pp. 118–162; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Jacobian.lean`.

*Needs:* §§1.3, 2.2, 2.5; Mathlib `IsFractionRing.isAlgebraic_iff`, `FractionRing`.

**Checks.**

- One generator: the abelianization of `ofLanguage K Δ` is `∑ C(2n, n) xⁿyⁿ = (1 − 4xy)^(−1/2)`
  (characteristic `0`), a root of `(1 − 4xy) Y² − 1`.
- `z = x + z²`: the abelianization of the solution is a root of `Y² − Y + x`.

### 2.7 Rational times algebraic

Prove (`isAlgebraicSeries_hadamard`) that the Hadamard product of a rational and an algebraic
series is algebraic, over every commutative ring `R` and every alphabet. Route: write the rational
series as `λ μ(w) γ` (§1.7); for the system `zᵢ = pᵢ` of the algebraic series, the matrix system
with unknowns `z_i^(jk)` obtained by replacing each letter `x` by `μ(x) x` and each `zᵢ` by the
matrix `(z_i^(jk))` is proper and has the solution `⟨s_i^(jk), w⟩ = μ(w)_jk ⟨rᵢ, w⟩`; the Hadamard
product is a linear combination of these components and a constant. (Stanley states it over a
field and a finite alphabet.)

*Source:* EC2 Proposition 6.6.12; Salomaa–Soittola, Ch. IV, pp. 118–162; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Hadamard.lean`.

*Needs:* §§1.2, 1.5, 1.7, 2.2; Mathlib `Matrix`.

**Checks.**

- `(∑_w w) ⊙ g = g`.
- One generator, letters `x, y`: `ofLanguage R ({x}* {y}*) ⊙ ofLanguage R Δ = ofLanguage R
  {xⁿyⁿ : n ≥ 0}`, algebraic, and over a field not rational (§1.7, Checks).

## Layer 3: specialization and noncommutative diagonals

### 3.1 Specialization at one

Let `K` be a field and `σ` finite. For `y ∈ MvPowerSeries σ K(t)` and `z ∈ K((t))`, `y(1, …, 1)` is
well defined and equal to `z` (`HasSumAtOne y z`) when the coefficients of `y`, read in `K((t))`,
form a summable family with sum `z`. Prove (`isAlgebraic_of_hasSumAtOne`) that if `y` is algebraic
over `MvPolynomial σ K(t)` and `y(1, …, 1) = z`, then `z` is algebraic over `K(t)`. Stanley's
multivariate Laurent series are the products of a Laurent monomial and such a `y`, and the monomial
does not change the specialization or algebraicity, so his statement is this one. Route: by
induction on the number of variables, setting one variable to `1` at a time; for this the
statement is generalized to coefficients in `K((t))` with the algebraic relation still over
`K(t)[x]`. In one variable `x₁`, the series with summable coefficient family form a subring on
which `x₁ ↦ 1` is a ring homomorphism, and it is a domain; dividing a relation `∑ Pᵢ yⁱ = 0` by the
largest power of `x₁ − 1` dividing all `Pᵢ` leaves one in which some `Pᵢ(1) ≠ 0`. The
proof uses neither algebraic closure of `K` nor characteristic `0`.

*Source:* EC2 Proposition 6.1.12, p. 168; Axiom
`EnumerativeCombinatorics/AlgebraicSeries/EvalOne.lean`.

*Needs:* Mathlib `HahnSeries.SummableFamily`, `HahnSeries.SummableFamily.hsum`,
`RatFunc.coeToLaurentSeries`, `RatFunc.liftAlgebra`, `MvPowerSeries`, `IsAlgebraic`.

**Checks.**

- `y = ∑ x₁ⁿ tⁿ = (1 − t x₁)⁻¹`: `y(1) = (1 − t)⁻¹`.
- `y = (1 − x₁)⁻¹` is algebraic, but its coefficients are all `1` in `K((t))` and are not
  summable: `y(1)` is not defined, and the hypothesis is not automatic.
- `y = ∑ C(2n, n) x₁ⁿ x₂ⁿ t²ⁿ`, a root of `(1 − 4 x₁ x₂ t²) Y² − 1`, specializes to
  `(1 − 4t²)^(−1/2)`, a root of `(1 − 4t²) Y² − 1` (characteristic `0`).

### 3.2 Laurent specialization

Let `A` be a type and `K` a field. For `S ∈ WordSeries (A ⊕ A) K(t)` and `u ∈ FreeGroup A`, the
coefficient `[u] S(X, X⁻¹)` is defined and equal to `z` (`HasLaurentCoeff S u z`) when the
coefficients `⟨S, w⟩` of the words `w` reducing to `u`, read in `K((t))`, form a summable family
with sum `z`. Prove: `toFreeGroup A` is surjective; `z` is unique when it exists; polynomials have
every Laurent coefficient (`exists_hasLaurentCoeff_ofFreeAlgebra`); and multiplying `S` on the left
by a word `v` turns the coefficient at `u` into the coefficient at `toFreeGroup A v * u`.

*Source:* EC2 §6.7, p. 209; Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Diagonal.lean`.

*Needs:* §§1.2, 2.4; Mathlib `FreeGroup`, `HahnSeries.SummableFamily`.

**Checks.**

- One generator, `S = (1 − t (x + y))⁻¹`: the words reducing to `1` have `n` letters `x` and `n`
  letters `y`, coefficient `t²ⁿ`, and `[1] S(X, X⁻¹) = ∑ C(2n, n) t²ⁿ`.
- One generator, `S = (1 − x y)⁻¹` with coefficients in `K ⊆ K(t)`: the words `(xy)ⁿ` reduce to
  `1` and all have coefficient `1`, not summable; `[1] S(X, X⁻¹)` is not defined.

### 3.3 Noncommutative diagonals

Let `A` be finite. Prove (`isAlgebraic_of_hasLaurentCoeff`): if `S ∈ WordSeries (A ⊕ A) K(t)` is
rational and `[u] S(X, X⁻¹)` is defined, then it is algebraic over `K(t)`. Only the given `u`
needs summability; Stanley assumes it for every `u`. Route: by §3.2, reduce to `u = 1` by
multiplying by a word reducing to `u⁻¹`, which keeps `S` rational; `[1] S(X, X⁻¹)` is the sum of
all coefficients of `S ⊙ ofLanguage Δ_A`, which is algebraic (§§2.4, 2.7); the abelianization of
that series is algebraic over `MvPolynomial (A ⊕ A) K(t)` (§2.6) and has the same summable sum of
coefficients; §3.1 concludes.

*Source:* EC2 Theorem 6.7.1 (2nd ed. p. 226); Haiman 1993; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Diagonal.lean`.

*Needs:* §§1.3, 1.4, 2.4, 2.6, 2.7, 3.1, 3.2.

**Checks.**

- For `S = (1 − t (x + y))⁻¹` (one generator), `[1] S(X, X⁻¹) = ∑ C(2n, n) t²ⁿ` is a root of
  `(1 − 4t²) Y² − 1` in characteristic `0`.

### 3.4 Constant terms of powers and commutative diagonals

Let `A` be finite and `K` a field.

- Prove (`isAlgebraic_mk_pow_apply`): for a Laurent polynomial in noncommuting variables
  `P ∈ MonoidAlgebra K (FreeGroup A)` and `u ∈ FreeGroup A`, the series `∑ₙ [u](Pⁿ) tⁿ` is
  algebraic over `K[t]`. Route: lift `P` to a noncommutative polynomial `P̃` in the letters
  `x_a, y_a`; `(1 − t P̃)⁻¹` is rational over `K(t)`, its Laurent coefficient at `u` exists and
  equals `∑ₙ [u](Pⁿ) tⁿ`; apply §3.3, then `IsFractionRing.isAlgebraic_iff` and
  `isAlgebraic_algHom_iff` for the injective `K[t]`-algebra map `K⟦t⟧ → K((t))`.
- Diagonals as noncommutative diagonals (`hasLaurentCoeff_one_diagonal`): let `F ∈ K⟦s, t⟧` with
  `Q F = P` for polynomials with `Q(0, 0) ≠ 0`, let `P̃`, `Q̃` be noncommutative polynomials in two
  letters `s̃, t̃` over `K` whose abelianizations are `P` and `Q`, and let `ψ` send `s̃` to the
  letter `x` and `t̃` to `X · y`, with `X` the variable of `K(X)`, as series over `K(X)` with
  `A = Unit` (`diagonalLift K` on polynomials). Then `F̃ = ψ(P̃) ψ(Q̃)⁻¹` is rational and
  `[1] F̃(x, x⁻¹)` is defined and equals the diagonal `MvPowerSeries.diagonal F` of
  HadamardProductsAndDFiniteSeries §1.2 (`diagonalTwo F` in `Suggested.lean`).

With §3.3 the second item gives a proof through words of the algebraicity of the diagonal of a
bivariate rational series. That theorem is HadamardProductsAndDFiniteSeries §4.2, which proves it
directly over every field and does not depend on this roadmap; here it is not a target.

*Source:* EC2 Corollary 6.7.2 and p. 211; Haiman 1993; Melczer, Proposition 3.7, p. 103 (the commutative diagonal
over `ℚ`, by residues); Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/LaurentPolynomialPowers.lean`,
`NoncommutativeSeries/DiagonalSpecialization.lean`.

*Needs:* §§1.2, 1.3, 1.4, 3.2, 3.3; HadamardProductsAndDFiniteSeries §1.2; Mathlib `MonoidAlgebra`,
`FreeGroup`, `IsFractionRing.isAlgebraic_iff`, `isAlgebraic_algHom_iff`.

**Checks.**

- `A = Unit`, `P = x + x⁻¹`, `u = 1`: `∑ C(2m, m) t²ᵐ = (1 − 4t²)^(−1/2)` in characteristic `0`.
- `A = Fin 2`, `P = x₁ + x₁⁻¹ + x₂ + x₂⁻¹`, `u = 1`: the coefficients `1, 0, 4, 0, 28, 0, 232, 0,
  2092` (§2.4, Checks).
- `F = (1 − s − t)⁻¹` with `Q̃ = 1 − s̃ − t̃`: `F̃ = (1 − x − X y)⁻¹`, and the words with as many
  `x` as `y` contribute `∑ C(2n, n) Xⁿ`, the diagonal of HadamardProductsAndDFiniteSeries §1.2's
  Check.

## Scope and ownership

**Owned here.** Units, the geometric series, the embedding of noncommutative polynomials,
supports, characteristic series and the Hadamard product of word series, the finite fibres of the
content map and the abelianization, rational series, linear representations and recognizable
series with deterministic automata and the Hankel criterion, linear systems with a unit constant
matrix, Schützenberger's theorem and rational supports (Layer 1); proper algebraic systems,
algebraic series and algebraic supports, the grammars and unambiguous languages of systems over
`ℕ`, the free-group identity language, the Jacobian criterion, the algebraicity of abelianizations
and of rational ⊙ algebraic products (Layer 2); specialization at `1`, Laurent specialization,
noncommutative diagonals, constant terms of powers of Laurent polynomials and the representation
of bivariate diagonals as noncommutative diagonals (Layer 3).

**Owned elsewhere and consumed.**

- FreeProbability §5.4 specifies the carrier `TauCeti.WordSeries`: the series, the product over
  cuts, the unit, associativity, the degree filtration, coefficient extensionality and the
  comparison with `PowerSeries`, which the pinned Tau Ceti provides. This roadmap owns everything
  else about word series that it states, and FreeProbability states none of it.
- HadamardProductsAndDFiniteSeries owns the commutative theory: algebraic series in one variable
  with their closure properties, rational ⊙ algebraic in one variable, diagonals and the diagonal
  theorem over every field (its §4.2), rational series in several variables with their normal form
  `Q(0) ≠ 0`, D-finite series and P-recursive sequences. FormalLaurentPuiseux owns Puiseux
  expansions.
- Mathlib owns regular languages, deterministic automata and context-free grammars, which are used
  and not developed, and Catalan numbers and Dyck words, which appear in Checks.

**Outside this roadmap.** Plane trees, bracketings, polygon dissections and their generating
functions (PlaneTreesAndDissections); walks in `ℕ^σ` with a prescribed set of steps and the
transfer-matrix method (TransferMatrixMethod); rational series over semirings with a star
operation and Kleene's theorem; weighted automata beyond the linear representations of §1.5; the
comparison of algebraic supports over rings other than `ℕ` with context-free languages.

Boundary in one sentence: a statement about series in noncommuting variables, their supports,
commutative images and specializations is here; a statement about commutative series is in
HadamardProductsAndDFiniteSeries or FormalLaurentPuiseux, and one about trees or walks is in the
roadmaps named above.

## Exact supplier contracts

### From Mathlib

- Free structures: `FreeMonoid`, `FreeMonoid.lift`, `FreeMonoid.toList`, `FreeMonoid.ofList`,
  `FreeAlgebra`, `FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`, `FreeGroup`, `FreeGroup.of`,
  `MonoidAlgebra`. Used in all layers.
- Languages and automata: `Language`, `Language.IsRegular`, `DFA`, `NFA`, `ContextFreeGrammar`,
  `ContextFreeGrammar.language`, `ContextFreeRule`, `Symbol`, `Language.IsContextFree`. Used in
  §§1.2, 1.5, 1.7, 2.3.
- Linear algebra: `Matrix`, `Matrix.map`, `Matrix.vecMul`, `Matrix.fromBlocks`,
  `Matrix.kroneckerMap`, `Matrix.det`, `Submodule.span`, `FiniteDimensional`, `Module.finrank`.
  Used in §§1.5–1.7, 2.5, 2.7.
- Series: `PowerSeries`, `MvPowerSeries`, `MvPolynomial`, `LaurentSeries`, `RatFunc`,
  `RatFunc.coeToLaurentSeries`, `RatFunc.liftAlgebra`, `HahnSeries.SummableFamily`,
  `HahnSeries.SummableFamily.hsum`. Used in §1.3 and Layer 3.
- Field theory and smooth algebras: `IsAlgebraic`, `IsSeparable`, `IsFractionRing.isAlgebraic_iff`,
  `FractionRing`, `isAlgebraic_algHom_iff`, `MvPolynomial.pderiv`,
  `Algebra.PreSubmersivePresentation.naive`, `Algebra.PreSubmersivePresentation.jacobiMatrix_naive`,
  `Algebra.PreSubmersivePresentation.localizationAway`, `Algebra.PreSubmersivePresentation.comp`,
  `Algebra.PreSubmersivePresentation.comp_jacobian_eq_jacobian_smul_jacobian`,
  `Algebra.SubmersivePresentation.isStandardSmoothOfRelativeDimension`, `Algebra.Etale`,
  `Algebra.Etale.iff_exists_algEquiv_prod`. Used in §§2.5, 2.6, Layer 3.
- Counting: `Finsupp.multinomial`, `catalan`, `DyckWord`, `Ring.inverse`. Used in §§1.1, 1.3 and
  Checks of Layer 2.

### From Tau Ceti

- `TauCeti.WordSeries ι R` (`TauCeti/RingTheory/WordSeries/Basic.lean`): `coeff`, `mk`,
  `monomial`, `X`, `C`, `constantCoeff`, `coeff_mul` (over the instance
  `FreeMonoid.instHasMulAntidiagonal` of `TauCeti/Algebra/FreeMonoid/Antidiagonal.lean`), the
  semiring, ring and algebra structures; `TauCeti.WordSeries.filtration` and
  `TauCeti.WordSeries.coeff_pow_eq_zero_of_length_lt` (`WordSeries/Filtration.lean`);
  `TauCeti.WordSeries.powerSeriesEquiv` (`WordSeries/PowerSeries.lean`). Used in all layers.

### From [FreeProbability](../FreeProbability/README.md)

- §5.4 specifies the word series of the Tau Ceti carrier above; this roadmap consumes the carrier
  from Tau Ceti and needs none of FreeProbability's statements about free cumulants.

### From [HadamardProductsAndDFiniteSeries](../HadamardProductsAndDFiniteSeries/README.md)

- §1.1: the Hadamard product of power series (a Check of §1.2). §1.2: `MvPowerSeries.diagonal`
  (§3.4). §2.3: `MvPowerSeries.IsRational` with its closure properties and the normal form
  `Q(0) ≠ 0` in finitely many variables (§1.4). §4.2, the diagonal theorem, is not needed: §3.4
  names it only in prose.

### From [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md)

- §2.26: `Sequences.IsRational` for one-variable series over a field, with its subring closed under
  inverses (§1.4).

## Provenance

The Axiom formalization proves Stanley's statements of EC2 §§6.5–6.7 and Proposition 6.1.12 over its
own carriers. The table is a reading aid for implementers; Axiom's definitions are not
prescriptive, and several differ from this roadmap's conventions (Axiom has its own noncommutative
series type, states recognizability with `Fin n` states and nonempty words, states the linear
systems of §1.6 only in Stanley's triangular form, works over a field, and has no grammars or
finite-ring statements).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `NoncommutativeSeries/Inverse.lean` |
| 1.2 | `NoncommutativeSeries/Basic.lean`, `NoncommutativeSeries/Hadamard.lean` |
| 1.3 | `NoncommutativeSeries/Abelianization.lean` |
| 1.4 | `NoncommutativeSeries/Inverse.lean`, `NoncommutativeSeries/InfiniteAlphabet.lean` |
| 1.5–1.7 | `NoncommutativeSeries/Recognizable.lean`, `NoncommutativeSeries/Schutzenberger.lean` |
| 2.1, 2.2 | `NoncommutativeSeries/ProperSystem.lean` |
| 2.4 | `NoncommutativeSeries/FreeGroupIdentityLanguage.lean`, `NoncommutativeSeries/FreeGroupIdentitySeries.lean` |
| 2.5, 2.6 | `NoncommutativeSeries/Jacobian.lean` |
| 2.7 | `NoncommutativeSeries/Hadamard.lean` |
| 3.1 | `AlgebraicSeries/EvalOne.lean` |
| 3.2, 3.3 | `NoncommutativeSeries/Diagonal.lean` |
| 3.4 | `NoncommutativeSeries/LaurentPolynomialPowers.lean`, `NoncommutativeSeries/DiagonalSpecialization.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics, Volume 2*, Cambridge University Press, 1999; second
  edition, 2023. Locators without an edition are those of the first edition (1999): Chapter 6,
  §§6.5 (p. 195), 6.6 (p. 202), 6.7 (p. 209), Proposition 6.1.12, Definitions 6.5.1–6.5.3,
  Lemma 6.5.6, Theorem 6.5.7, Definitions 6.6.1, 6.6.4, Proposition 6.6.3, Example 6.6.8,
  Lemma 6.6.9, Theorem 6.6.10, Proposition 6.6.12, Theorem 6.7.1, Corollary 6.7.2; section pages
  are those of the author's online table of contents, and theorem numbers and pages of individual
  results are those of the Axiom formalization's labels, as are the remarks on what the book assumes
  in §§2.7 and 3.3. Second-edition pages, marked "2nd ed.",
  are given for Definition 6.5.1, Theorem 6.5.7, Definition 6.6.1 and Theorem 6.7.1. The
  author's errata lists for both editions contain no correction to §§6.5–6.7 or to
  Proposition 6.1.12.
- J. Berstel and C. Reutenauer, *Noncommutative Rational Series with Applications*, Encyclopedia
  of Mathematics and its Applications 137, Cambridge University Press, 2011: Chapter 1 (Rational
  series, pp. 3–28; Schützenberger's theorem is Theorem 1.7.1), Chapter 2 (Minimization,
  pp. 29–46), Chapter 3 (Series and languages, pp. 47–64; Theorem 3.2.10, supports of series with
  finite image). Locators marked "2006 version" are those of the authors' electronic text *Rational
  Series and Their Languages* (6 November 2006), based on their book of that title, EATCS
  Monographs on Theoretical Computer Science 12, Springer, 1988; its numbering differs from that of
  the 2011 book. It takes coefficients in a semiring and a finite alphabet, and a field for the
  Hankel criterion.
- A. Salomaa and M. Soittola, *Automata-Theoretic Aspects of Formal Power Series*, Texts and
  Monographs in Computer Science, Springer, 1978: Chapter II (Rational series, pp. 16–75), Chapter IV
  (Algebraic series and context-free languages, pp. 118–162).
- M.-P. Schützenberger, *On the definition of a family of automata*, Information and Control 4
  (1961), 245–270.
- N. Chomsky and M.-P. Schützenberger, *The algebraic theory of context-free languages*, in
  P. Braffort and D. Hirschberg (eds.), *Computer Programming and Formal Systems*, North-Holland,
  1963, 118–161.
- M. Haiman, *Non-commutative rational power series and algebraic generating functions*, European
  J. Combin. 14 (1993), 335–339.
- M. Fliess, *Matrices de Hankel*, J. Math. Pures Appl. 53 (1974), 197–222.
- J. Berstel, *Transductions and Context-Free Languages*, Teubner, 1979; §II.3 (Dyck languages),
  located in the author's electronic version of 2009.
- P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge University Press, 2009:
  §I.4 (words and regular languages, pp. 49–57, Propositions I.2 and I.3), §I.5.4 (context-free
  specifications, pp. 79–80, Proposition I.7).
- S. Melczer, *An Invitation to Analytic Combinatorics: From One to Several Variables*, Texts and
  Monographs in Symbolic Computation, Springer, 2021: Proposition 3.7, p. 103 (located in the
  author's submitted manuscript of 2020).
- Axiom Math, R. Stanley's *Enumerative Combinatorics* formalized in Lean 4,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
