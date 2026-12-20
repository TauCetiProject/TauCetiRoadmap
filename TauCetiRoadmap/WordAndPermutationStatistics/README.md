# Roadmap: Word and permutation statistics

**Summary.** A word of length n on a linearly ordered alphabet carries statistics read off from
the relative order of its letters: the descent set, the number of descents, the major index (the
sum of the descent positions, counted from 1), the number of inversions and the left-to-right
maxima. A permutation of `{1, …, n}` is a word with distinct letters and carries in addition its
cycles and its excedances. This roadmap builds these statistics with the bijections that relate
them, the enumeration of permutations by descent set, and the tree models of permutations that
explain the alternating permutations and the cd-index of the symmetric group.

The headline theorems are these, for every n.

- *Inversions.* The inversion table is a bijection from the permutations of `{1, …, n}` onto the
  sequences `(a_1, …, a_n)` with `0 ≤ a_i ≤ n − i`, and the number of inversions is the sum of the
  table. For a multiset `M = {1^(a_1), …, m^(a_m)}` with `a_1 + ⋯ + a_m = n`, the sum
  `Σ_w q^inv(w)` over the words with these letters is the q-multinomial coefficient, a polynomial
  with natural coefficients defined without division and satisfying
  `[n]_q! = [n; a_1, …, a_m]_q [a_1]_q! ⋯ [a_m]_q!`; at `q = 1` it is the multinomial coefficient.
- *The major index.* Foata's bijection φ of the words with given letters satisfies
  `maj(w) = inv(φ(w))`, so the major index has the same q-multinomial distribution (MacMahon). On
  permutations φ preserves the descent set of the inverse, so each of the pairs (maj, imaj),
  (inv, imaj), (inv, maj) has a symmetric joint distribution, where `imaj(w) = maj(w⁻¹)`.
- *Cycles, records and excedances.* Writing each cycle with its largest element first and the
  cycles in increasing order of their largest elements, then erasing the parentheses, is a
  bijection `w ↦ ŵ` of the symmetric group; the cycles of w correspond to the left-to-right maxima
  of ŵ, and `n − des(ŵ)` is the number of weak excedances `i ≤ w(i)` of w. Hence the number of
  permutations with k left-to-right maxima is the signless Stirling number `c(n, k)`, the number
  with k excedances is the Eulerian number `A(n, k)`, and
  `Σ_n G_n(x) t^n/n! = (x − 1)/(x − e^((x−1)t))` for the Eulerian polynomials `G_n`.
- *Descent classes.* For `S = {s_1 < ⋯ < s_k} ⊆ {1, …, n − 1}` the number of permutations whose
  descent set is contained in S is the multinomial coefficient
  `n! / (s_1! (s_2 − s_1)! ⋯ (n − s_k)!)`. For every `k ≥ 1` the numbers of permutations of
  `{1, …, kn}` with descent set `{k, 2k, …}` have exponential generating function
  `(Σ_n (−1)^n x^(kn)/(kn)!)^(−1)`.
- *The cd-index of the symmetric group.* The noncommutative generating polynomial `Σ_w u_D(w)` of
  descent sets, in letters a and b, is `Φ_n(a + b, ab + ba)` for a unique polynomial `Φ_n(c, d)`,
  and `Φ_n` is a sum of `E_n` words in c and d, where `E_n` is the number of alternating
  permutations; in particular no descent class has more than `E_n` elements.

The roadmap also treats the Rothe diagram, the permutations avoiding `3 2 1` and `1 3 2` through
Dyck paths and the code, the w-compatible functions behind P-partitions of chains, increasing
binary trees, increasing trees, and the increasing (1,2)-trees counted by the Euler numbers.

Tau Ceti already has the inversions of a map, the Coxeter length of the symmetric group with
`Σ q^ℓ(w) = [n]_q!`, the number of cycles of a permutation, Eulerian numbers and polynomials,
q-factorials and Gaussian binomial coefficients; this roadmap builds the inversion table, the
multiset and major-index sides and the descent-set theory on them. StirlingLahAndBellNumbers
supplies the words with given letters; ClassicalArithmeticCompletion supplies the Euler numbers;
SymbolicMethodAndCombinatorialClasses supplies subset inversion and pattern containment;
EulerianPosetsAndCdIndex supplies the uniqueness of a cd-index. This roadmap supplies the descent
set, standardization, inversions and q-multinomial coefficients of words to
RiffleShufflesAndFiniteFieldPolynomials, SieveMethodsAndRookTheory, MatricesOverFiniteFields,
LabelledPosetsAndRankSelection and TableauEnumeration.

Layer 1 defines the descent statistics, inversions, inversion table and code of words, the
q-multinomial coefficients with the inversions of words with repeated letters, the Rothe diagram,
records and excedances with the fundamental bijection. Layer 2 enumerates permutations by descent
set, by excedances and by major index (Foata's bijection), treats compatible functions, and gives
the exponential generating function of periodic descent classes. Layer 3 treats the avoiders of
`3 2 1` and `1 3 2`. Layer 4 treats increasing binary trees, increasing trees, increasing
(1,2)-trees with flip equivalence, and min-max trees with the cd-index of `S_n`.

## Conventions

- **Words.** A word of length n on a linearly ordered type α is a function `w : Fin n → α`;
  positions are `0, …, n − 1`. The letters `w 0, w 1, …` are written in a row, so `1 3 0 2` is the
  word with `w 0 = 1`. The complement of a word is `OrderDual.toDual ∘ w`, the same letters with
  the reversed order, and its reversal is `w ∘ Fin.rev`. Where a construction is recursive on the
  word (the Foata map, the trees of Layer 4) it is stated on `List α` and transported by
  `List.ofFn`.
- **Permutations.** `S_n` is `Equiv.Perm (Fin n)`, with `(σ * τ) i = σ (τ i)` and inverse `σ⁻¹`.
  A permutation is read as the word `⇑σ` (one-line notation), and every word statistic applies to
  it through `⇑σ`. Stanley's `[n] = {1, …, n}` corresponds to `Fin n` by `i ↦ i − 1` on letters and
  on positions; the examples are written zero-indexed, so Stanley's `2 4 1 3` is `1 3 0 2` here,
  and his patterns `3 2 1`, `1 3 2` are `2 1 0`, `0 2 1`. The complement of σ is
  `Fin.revPerm * σ` and its reversal `σ * Fin.revPerm`.
- **Descents.** Position `j` is a descent of w when `j + 1 < n` and `w (j + 1) < w j`.
  `descentSet w : Finset ℕ` is the set of descents, zero-indexed, as in SymmetricFunctions and
  RiffleShufflesAndFiniteFieldPolynomials. Stanley's descent set `D(w) ⊆ {1, …, n − 1}` is its image
  under `j ↦ j + 1`, written `descentSubset w`; `des(w) = #(descentSet w)` and
  `maj(w) = Σ_(j ∈ descentSet w) (j + 1)`, the shift by one being applied before summing. For a
  permutation, `des(⇑σ)` is Tau Ceti's `Equiv.Perm.descentCount σ`. Subsets S of
  `{1, …, n − 1}` (descent classes, characteristic monomials `u_S`) are always read in Stanley's
  one-indexed way, as `Finset ℕ`, and compared with `descentSubset`.
- **Inversions.** An inversion of w is a pair of positions `i < j` with `w j < w i`, equal letters
  never forming one; the set of them is Tau Ceti's `Finset.univ.inversions w`, and `inv(w)` is its
  cardinality. For a permutation, `inv(⇑σ)` is the Coxeter length
  `(TauCeti.permCoxeterSystem n).length σ` (`TauCeti.permCoxeterSystem_length_eq_card_inversion`).
- **Words with given letters.** A multiset is a Mathlib `Multiset α`. For `M` with
  `Multiset.card M = n`, the words of content M are the `w : Fin n → α` with
  `Multiset.map w Finset.univ.val = M`, the finite set of StirlingLahAndBellNumbers §3.3, which also
  proves that there are `Multiset.countPerms M` of them.
- **Cycles.** The number of cycles of a permutation, fixed points included, is Tau Ceti's
  `TauCeti.orbitCount`; `c(n, k)` is Mathlib's `Nat.stirlingFirst n k`.
- **Eulerian numbers.** `A(n, k)` is the unshifted Eulerian number `TauCeti.eulerianNumber n k`,
  the number of `σ ∈ S_n` with k descents, with `A(0, 0) = 1`, and `G_n(x) = Σ_k A(n, k) x^k` is
  `TauCeti.eulerianPolynomial n` in `ℤ[x]`. Stanley's `A_d(x) = Σ_w x^(1 + des(w))` is `x G_d(x)`
  for `d ≥ 1`, with his convention `A_0(x) = 1`; it is never a primary object here.
- **Euler numbers.** `E_n` is the zigzag number of ClassicalArithmeticCompletion 2.4, which counts
  the alternating permutations (2.29 there). A word is alternating when its descents are exactly
  the even positions `0, 2, 4, … < n − 1` (Stanley's `w_1 > w_2 < w_3 > ⋯`) and reverse alternating
  when they are exactly the odd positions.
- **q-analogues.** For q in a commutative semiring, `[m]_q = 1 + q + ⋯ + q^(m−1)` (so `[0]_q = 0`),
  `[n]_q!` is Tau Ceti's `TauCeti.qFactorial q n`, and the Gaussian binomial coefficient
  `[n k]_q` is Tau Ceti's `TauCeti.gaussianBinomial q n k`, with
  `[n+1 k+1]_q = [n k]_q + q^(k+1) [n k+1]_q`. A q-binomial coefficient proposed for Mathlib
  (`qBinomial`, with `qNat` and `qFactorial`) has the same recursion; the q-multinomial coefficient
  of §1.3 is named and shaped to sit beside it and beside Mathlib's multinomials (`qMultinomial`
  on `List ℕ`, on `Multiset ℕ` and on `α →₀ ℕ`, as `List.multinomial`, `Multiset.multinomial`
  and `Finsupp.multinomial`).
- **Power series.** Formal power series are Mathlib's `PowerSeries`. Every generating-function
  identity is stated as an identity of formal power series, with denominators cleared whenever a
  division would force rational coefficients; exponential generating functions are written
  `Σ_n a_n X^n/n!` over a commutative ℚ-algebra.
- **Noncommutative polynomials.** As in EulerianPosetsAndCdIndex: polynomials in a, b and in c, d
  are `FreeAlgebra ℚ (Fin 2)`, with `a = ι 0`, `b = ι 1`, `c = ι 0`, `d = ι 1`; for
  `S ⊆ {1, …, n − 1}`, `u_S = e_1 ⋯ e_(n−1)` with `e_i = b` for `i ∈ S` and `a` otherwise; the
  substitution θ is the algebra map with `θ(c) = a + b` and `θ(d) = ab + ba`. A cd-word is a
  product of letters c and d, of degree `#c + 2 #d`.
- **Symmetric joint distribution.** Statistics `f, g : S → ℕ` on a finite type have a symmetric
  joint distribution when `#{s | f s = j ∧ g s = k} = #{s | f s = k ∧ g s = j}` for all j and k.
- **Binary trees.** Labelled binary trees are Mathlib's `BinaryTree α` (`nil` and
  `node a l r`). The symmetric-order reading of `node a l r` is the reading of l, then a, then the
  reading of r.

## Layer 1: descents, inversions and records of words

### 1.1 Descent statistics of words

Define, for a word `w : Fin n → α` on a linearly ordered type, `descentSet w`,
`descentSubset w` and `majorIndex w` as in the Conventions, and the standardization
`standardize w : Equiv.Perm (Fin n)`: the permutation sending a position j to the rank of the pair
`(w j, j)` in the lexicographic order, so that equal letters are ranked from left to right; it is
the inverse of Mathlib's stable sort `Tuple.sort w`. By Mathlib's `Tuple.eq_sort_iff`,
`standardize w = σ` exactly when `w ∘ σ⁻¹` is monotone and `σ⁻¹` is stable for w.

Prove:

- `descentSet w ⊆ range (n − 1)` and `descentSubset w ⊆ Icc 1 (n − 1)`;
  `majorIndex w ≤ C(n, 2)`;
- for `σ ∈ S_n`, `#(descentSet ⇑σ) = σ.descentCount` (Tau Ceti);
- standardization depends only on the relative order of the letters:
  `standardize (f ∘ w) = standardize w` for strictly monotone f; and
  `descentSet ⇑(standardize w) = descentSet w`;
- complement and reversal: for an injective word,
  `descentSet (toDual ∘ w) = range (n − 1) \ descentSet w` and
  `descentSet (w ∘ Fin.rev) = {n − 2 − j | j ∈ range (n − 1) \ descentSet w}`; hence
  `majorIndex (toDual ∘ w) = C(n, 2) − majorIndex w`.

*Source:* EC1 §1.4 p. 38 and §1.7 p. 64; Foata 1968, p. 236 (the major index of a sequence);
Axiom `EnumerativeCombinatorics/Definitions.lean`.

*Needs:* Tau Ceti `Equiv.Perm.descentCount`; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`,
`IsStable`, `Fin.rev`, `OrderDual.toDual`.

**Checks.**

- `w = 1 3 0 2` (Stanley's `2 4 1 3`): `descentSet w = {1}`, `descentSubset w = {2}`,
  `majorIndex w = 2 = Σ_(s ∈ descentSubset w) s`.
- The shift is pinned: `majorIndex (1 0) = 1`, not 0.
- `standardize ⇑σ = σ` for `σ ∈ S_n`; `standardize (1 1 0) = 1 2 0`, with descent set `{1}` like
  `1 1 0`. Ranking equal letters from right to left would give `2 1 0`, with descent set `{0, 1}`.
- `descentSet` of the identity is empty, and `descentSet ⇑Fin.revPerm = range (n − 1)`.

### 1.2 Inversions, the inversion table and the code

Define, for a word w, its code `lehmerCode w : Fin n → ℕ`, with
`lehmerCode w i = #{j | i < j ∧ w j < w i}`, and for `σ ∈ S_n` its inversion table
`inversionTable σ = lehmerCode ⇑σ⁻¹`, so that `inversionTable σ i` is the number of letters
`j > i` standing to the left of the letter i in `⇑σ`. Let `T_n` be the set of `a : Fin n → ℕ` with
`a i ≤ n − 1 − i` for every i, in bijection with `Π i : Fin n, Fin (n − i)`.

Prove:

- `inv(w) = Σ_i lehmerCode w i` for every word, and `lehmerCode w i ≤ n − 1 − i`;
- the code and the inversion table are bijections from `S_n` onto `T_n`, packaged as
  `Equiv.Perm (Fin n) ≃ Π i : Fin n, Fin (n − i)`, with `inv(⇑σ) = Σ_i inversionTable σ i`;
- `inv(⇑(standardize w)) = inv(w)`; for an injective word, `inv(toDual ∘ w) = C(n, 2) − inv(w)`
  and `inv(w ∘ Fin.rev) = C(n, 2) − inv(w)`.

The identities `inv(⇑σ⁻¹) = inv(⇑σ)` (Tau Ceti's `Equiv.Perm.sum_inversions_inv` with constant
weight 1), `inv(⇑σ) = (TauCeti.permCoxeterSystem n).length σ` and
`Σ_(σ ∈ S_n) q^inv(⇑σ) = [n]_q!` (from `TauCeti.sum_pow_permCoxeterSystem_length` and
`TauCeti.qFactorial_eq_prod_Icc`) are Tau Ceti's and are used, not restated.

*Source:* EC1 §1.3 pp. 36–37, Prop 1.3.12, Prop 1.3.14; Knuth, TAOCP vol. 3, §5.1.1 (inversion
tables) <!-- UNVERIFIED: page numbers in the 2nd edition -->; Aigner pp. 27–29
<!-- UNVERIFIED: locator not checked against the text -->; Axiom
`EnumerativeCombinatorics/Permutation/Inversion.lean`.

*Needs:* §1.1; Tau Ceti `Finset.inversions`, `Finset.inversions_univ`,
`Equiv.Perm.sum_inversions_inv`, `Finset.card_univ_inversions_rev`.

**Checks.**

- `σ = 2 0 1` (Stanley's `3 1 2`): inversion table `(1, 1, 0)`, code `(2, 0, 0)`, `inv = 2`. The
  two differ, so the inverse in `inversionTable σ = lehmerCode ⇑σ⁻¹` matters.
- `σ = 1 3 0 2`: code `(1, 2, 0, 0)`, inversion table `(2, 0, 1, 0)`, `inv = 3`.
- `T_3` has the 6 elements of `{0, 1, 2} × {0, 1} × {0}`.
- For the word `1 1 0`, `inv = 2`; counting the pair of equal letters as an inversion would give
  3.

### 1.3 q-multinomial coefficients and inversions of multiset words

For q in a semiring R define `List.qMultinomial q : List ℕ → R` by `qMultinomial q [] = 1` and
`qMultinomial q (a :: l) = [a + l.sum  a]_q · qMultinomial q l`; define
`Multiset.qMultinomial q m` as `List.qMultinomial q` of the sorted list `m.sort`, and
`Finsupp.qMultinomial q f = Multiset.qMultinomial q (f.support.val.map f)` for `f : α →₀ ℕ`.
For a multiset M on a linearly ordered type with `card M = n`, let `B_M ⊆ range (n − 1)` be the
set of positions `j` such that the `(j + 1)`-st and `(j + 2)`-nd smallest letters of M, counted
with multiplicity, differ.

Prove:

- `List.qMultinomial q` is invariant under permutation of the list, by the exchange law
  `[a + b + c  a]_q [b + c  b]_q = [a + b + c  b]_q [a + c  a]_q` of Gaussian binomials; hence
  `Multiset.qMultinomial q ↑l = List.qMultinomial q l` and
  `Multiset.qMultinomial q (a ::ₘ m) = [a + m.sum  a]_q · Multiset.qMultinomial q m`, the recursion
  of Mathlib's `Multiset.multinomial_cons`;
- `[m.sum]_q! = qMultinomial q m · Π_(a ∈ m) [a]_q!` over a commutative semiring;
- `qMultinomial 1 m = Multiset.multinomial m`, `qMultinomial q {a, b} = [a + b  a]_q`,
  `qMultinomial q (0 ::ₘ m) = qMultinomial q m`, and `qMultinomial q` commutes with semiring
  homomorphisms;
- standardization (§1.1) restricts to a bijection from the words of content M onto the
  permutations σ with `descentSet ⇑σ⁻¹ ⊆ B_M`, preserving the descent set and the number of
  inversions; for M with distinct letters `B_M = range (n − 1)`;
- for q in a commutative semiring, `Σ q^inv(w)` over the words of content M is
  `Finsupp.qMultinomial q M.toFinsupp` (MacMahon); in particular the words with j letters 0 and
  k letters 1 have `Σ q^inv(w) = [j + k  j]_q`, which is Tau Ceti's
  `TauCeti.gaussianBinomial_eq_sum_powersetCard` after recording the positions of the letters 0.

Route for the last statement: split off the smallest letter class (Stanley's (1.69)): a word of
content M is a word in the smallest letter and "the rest", with inversions between the two kinds,
together with a word of the remaining content, and inversions add. A second route, in `ℕ[q]`
and then by evaluation: by the fourth statement the words of content M correspond to the
inverses of the minimal coset representatives for the parabolic subgroup of the level indices of
the sorted word (Tau Ceti `TauCeti.isMinimalCosetRep_levelParabolicSet_iff`), with inversions
becoming Coxeter lengths, so `CoxeterSystem.sum_pow_length_eq_mul` (Tau Ceti) gives the factorial
form, which determines the sum because `ℕ[q]` is cancellative.

*Source:* EC1 §1.7 pp. 62–64, (1.66)–(1.70), Prop 1.7.1; MacMahon 1916, §1; Aigner p. 40
<!-- UNVERIFIED: locator not checked against the text -->; Axiom
`EnumerativeCombinatorics/Partition/QBinomial.lean`,
`EnumerativeCombinatorics/Permutation/MultisetStatistics.lean`.

*Needs:* §§1.1–1.2; StirlingLahAndBellNumbers §3.3; Tau Ceti `TauCeti.gaussianBinomial`,
`TauCeti.gaussianBinomial_succ_succ`, `TauCeti.gaussianBinomial_symm`,
`TauCeti.gaussianBinomial_one`, `TauCeti.qFactorial`,
`TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`,
`TauCeti.gaussianBinomial_eq_sum_powersetCard`; Mathlib `Multiset.multinomial`,
`Multiset.countPerms`, `Multiset.sort`.

**Checks.**

- Content `{0, 0, 1, 1}`: `Σ q^inv = 1 + q + 2q² + q³ + q⁴ = [4 2]_q`; content `{0, 0, 1, 2}`:
  `1 + 2q + 3q² + 3q³ + 2q⁴ + q⁵ = [4 2]_q [2 1]_q`.
- Weak inversions do not work: counting pairs `i < j` with `w j ≤ w i` gives `q` for the single word
  `0 0`, not `qMultinomial q {2} = 1`.
- `q = 1` gives `Multiset.countPerms M`, the count of StirlingLahAndBellNumbers §3.3.
- For content `{0, 0, 1}`, `B_M = {1}`; the standardizations of `0 0 1`, `0 1 0`, `1 0 0` are
  `0 1 2`, `0 2 1`, `2 0 1`, whose inverses `0 1 2`, `0 2 1`, `1 2 0` are exactly the
  permutations with descent set inside `{1}`.

### 1.4 The Rothe diagram

For `σ ∈ S_n` define `rotheDiagram σ : Finset (Fin n × Fin n)` as the set of cells `(i, σ j)` for
the inversions `(i, j)` of `⇑σ`; equivalently the `(i, c)` with `c < σ i` and `i < σ⁻¹ c`. Prove
that row i has `lehmerCode ⇑σ i` cells and column c has `inversionTable σ c` cells; that the
transpose of the diagram of σ is the diagram of `σ⁻¹`; that `#(rotheDiagram σ) = inv(⇑σ)`; and that
`σ ↦ rotheDiagram σ` is injective.

*Source:* EC1 §1.5 pp. 49–50; Macdonald 1991, Ch. I (the diagram of a permutation)
<!-- UNVERIFIED: chapter and equation numbers -->; Axiom
`EnumerativeCombinatorics/Permutation/RotheDiagram.lean`.

*Needs:* §1.2.

**Checks.**

- `σ = 2 0 1`: the diagram is `{(0, 0), (0, 1)}`, with row counts `(2, 0, 0)` (the code) and
  column counts `(1, 1, 0)` (the inversion table).
- The identity has the empty diagram, and the reversal `Fin.revPerm` has the `C(n, 2)` cells
  `i + c < n − 1`.

### 1.5 Records, the fundamental bijection and excedances

Define, for a word w, `ltrMaxima w : Finset (Fin n)`, the positions i with `w j < w i` for every
`j < i` (the records), and `ltrMinima w`, the positions i with `w i < w j` for every `j < i`. For
`σ ∈ S_n` define the number of excedances `exc(σ) = #{i | i < σ i}` and of weak excedances
`wexc(σ) = #{i | i ≤ σ i}`.

Define the fundamental map `σ ↦ σ̂` on `S_n`: write each cycle of σ, fixed points included, as
`(m, σ m, σ² m, …)` starting from its largest element m, order the cycles by increasing largest
element, concatenate them, and read the result as a word with distinct letters, that is, as a
permutation. Prove:

- `σ ↦ σ̂` is a bijection of `S_n`, packaged as an `Equiv.Perm (Fin n) ≃ Equiv.Perm (Fin n)`; its
  inverse cuts the word of a permutation before each record;
- a position is a record of σ̂ exactly when its letter is the largest element of its cycle in σ,
  so `TauCeti.orbitCount σ = #(ltrMaxima ⇑σ̂)`;
- `n − des(⇑σ̂) = wexc(σ)`;
- the sequences `a ∈ T_n` (§1.2) with exactly k entries equal to 0 number `c(n, k)`;
- a letter of `⇑σ` sits at a record exactly when its inversion-table entry is 0, so the
  permutations with exactly k records number `c(n, k)`.

*Source:* EC1 Props 1.3.1, 1.3.10, Cor 1.3.11, and p. 40; Foata–Schützenberger 1970, Ch. I §3,
Déf. 1.8 and Lemme 1.9, p. 7; Axiom `EnumerativeCombinatorics/Permutation/FundamentalWord.lean`,
`EnumerativeCombinatorics/Permutation/StirlingFirst.lean`.

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.orbitCount`, `Equiv.Perm.orbitCount_eq_card_parts_partition`;
Mathlib `Nat.stirlingFirst`, `Nat.stirlingFirst_succ_succ`, `Equiv.Perm.cycleOf`.

**Checks.**

- `σ = 1 0 2`, with cycles `(1 0)(2)`: `σ̂ = 1 0 2`, records at positions 0 and 2, and σ has two
  cycles; `wexc(σ) = 2 = 3 − des(1 0 2)`.
- `σ = 1 3 0 2`, one cycle `(3 2 0 1)`: `σ̂ = 3 2 0 1`, one record; `exc(σ) = wexc(σ) = 2 =
  4 − des(3 2 0 1)`.
- `n = 3`: the numbers of permutations with 1, 2, 3 records are `2, 3, 1 = c(3, ·)`.

### Dependencies

§1.3 uses StirlingLahAndBellNumbers §3.3 for the words of given content; Tau Ceti's inversions,
descent count, Coxeter length, Gaussian binomials, q-factorials and number of cycles; Mathlib's
stable sort, multinomials and Stirling numbers.

## Layer 2: descent classes and Mahonian statistics

### 2.1 Descent classes α_n(S) and β_n(S)

For `n : ℕ` and `S : Finset ℕ`, read as a set of positive integers, define
`alphaDescent n S = #{σ ∈ S_n | descentSubset ⇑σ ⊆ S}` and
`betaDescent n S = #{σ ∈ S_n | descentSubset ⇑σ = S}`, Stanley's `α_n(S)` and `β_n(S)`. For a
multiset M on a linearly ordered type with `card M = n`, define `α_M(S)` and `β_M(S)` in the same
way over the words of content M, and the multiset Eulerian polynomial `Σ_w x^des(w)` over those
words, in `ℕ[x]` (Stanley's `A_M(x)` is x times it).

Prove:

- `α_n(S) = Σ_(T ⊆ S) β_n(T)` and, in ℤ, `β_n(S) = Σ_(T ⊆ S) (−1)^#(S \ T) α_n(T)`, and the same
  for `α_M`, `β_M`;
- `α_n(S) = α_n(S ∩ Icc 1 (n − 1))`, and `β_n(S) = 0` unless `S ⊆ Icc 1 (n − 1)`;
- the multinomial formula, with the factorials cleared: for a composition c of n (Mathlib
  `Composition n`) whose set of interior boundaries `Composition.boundaries` minus `{0, n}` is S,
  `α_n(S) · (c.blocks.map Nat.factorial).prod = n!`; equivalently, for `S = {s_1 < ⋯ < s_k} ⊆ {1, …, n − 1}`,
  `s_0 = 0` and `s_(k+1) = n`, `α_n(S) · Π_(i=0)^k (s_(i+1) − s_i)! = n!` in ℕ, and
  `α_n(S) = Multiset.multinomial (c.blocks : Multiset ℕ) = Π_(i=0)^k C(s_(i+1), s_i)`;
- for `S ⊆ Icc 1 (n − 1)`: `β_n(S) = β_n(Icc 1 (n − 1) \ S)` (complement) and
  `β_n(S) = β_n({n − s | s ∈ S})` (reversal composed with complement);
- by §1.3, `β_M(S)` is the number of permutations σ with `descentSubset ⇑σ = S` and
  `descentSet ⇑σ⁻¹ ⊆ B_M`, and the multiset Eulerian polynomial is `Σ x^des(⇑σ)` over the σ with
  `descentSet ⇑σ⁻¹ ⊆ B_M`.

*Source:* EC1 §1.4 pp. 38–39 (1.31)–(1.34), Prop 1.4.1, and §1.7 p. 64; Stanley 2010, §1 (third
proof of Theorem 1.1: the case of equal parts) and §6 (β_n(S) and `u_S`); Axiom
`EnumerativeCombinatorics/Permutation/DescentSet.lean`,
`EnumerativeCombinatorics/Permutation/MultisetStatistics.lean`.

*Needs:* §1.1, §1.3; StirlingLahAndBellNumbers §3.3; SymbolicMethodAndCombinatorialClasses §1.1;
Mathlib `Composition`, `Composition.boundaries`, `Multiset.multinomial`.

**Checks.**

- `n = 3`, `S = {1}`: `α = 3` (the permutations `0 1 2`, `1 0 2`, `2 0 1`, whose descent sets lie in
  `{0}`) and `β = 2`. The permutations `0 2 1`, `1 2 0` have descent subset `{2}`; reading S
  zero-indexed would count them instead.
- `n = 4`, `S = {1, 3}`: `α = 4!/(1! 2! 1!) = 12` and `β = 5`.
- `S = ∅`: `α_n = β_n = 1`; `S = Icc 1 (n − 1)`: `α_n = n!` and `β_n = 1`.
- Content `{0, 0, 1}`: the words `0 0 1`, `0 1 0`, `1 0 0` have descent subsets `∅`, `{2}`,
  `{1}`, so `β_M(∅) = β_M({1}) = β_M({2}) = 1` and the multiset Eulerian polynomial is `1 + 2x`.

### 2.2 Excedances and the Eulerian generating function

Prove, for all n and k:

- `#{σ ∈ S_n | exc(σ) = k} = A(n, k)`;
- for `n ≥ 1`, `#{σ ∈ S_n | wexc(σ) = k + 1} = A(n, k)`;
- over every commutative ℚ-algebra A, in `A[x]⟦t⟧`, with `F = Σ_n G_n(x) t^n/n!` (the
  polynomials `G_n` mapped from `ℤ[x]`) and `e^((x−1)t) = Σ_n (x − 1)^n t^n/n!` (Mathlib's
  `PowerSeries.exp` rescaled by `x − 1`):
  `F · (x − e^((x−1)t)) = x − 1`.

The constant coefficient of `x − e^((x−1)t)` is `x − 1`, a non-zero-divisor of `A[x]` for
nontrivial A, so this identity determines F. Route for the first two: by §1.5,
`wexc(σ) = n − des(⇑σ̂)`, so the weak excedances are distributed as `n − des`, and by the symmetry
`A(n, k) = A(n, n − 1 − k)` this is the second statement; the first follows because conjugation by
`Fin.revPerm` is a bijection of `S_n` with `exc(Fin.revPerm * σ * Fin.revPerm) = n − wexc(σ)`.
Route for the third: multiplied by `N!`, the coefficient of `t^N` for `N ≥ 1` is the identity
`(x − 1) G_N = Σ_(j<N) C(N, j) (x − 1)^(N−j) G_j` in `ℤ[x]`. Worpitzky's identity
(`TauCeti.add_one_pow_eq_sum_eulerianNumber_mul_choose`) together with
`1/(1 − x)^(N+1) = Σ_k C(N + k, N) x^k` gives `G_N(x) = (1 − x)^(N+1) Σ_(m ≥ 0) (m + 1)^N x^m` in
`ℤ⟦x⟧`; substituting this for every `G_j`, the binomial theorem turns both sides into
`(1 − x)^(N+1) Σ_(m ≥ 0) m^N x^m`, up to the factor `x` moved from the term `j = N`.

*Source:* EC1 Props 1.4.3, 1.4.5; Foata–Schützenberger 1970, Ch. I §4 (excedances and rises) and
Ch. IV §1, Théorème 4.2, formula (5) <!-- UNVERIFIED: page (p. 32 or 33) -->; Graham–Knuth–
Patashnik §6.2, pp. 267–269 (ascents, turned into descents by complementing the values)
<!-- UNVERIFIED: locator not checked against the text -->; Axiom
`EnumerativeCombinatorics/Permutation/EulerianNumber.lean`.

*Needs:* §1.5; Tau Ceti `TauCeti.eulerianNumber`, `TauCeti.eulerianNumber_symm`,
`TauCeti.add_one_pow_eq_sum_eulerianNumber_mul_choose`, `TauCeti.eulerianPolynomial`,
`TauCeti.coeff_eulerianPolynomial`; Mathlib `PowerSeries.exp`, `PowerSeries.rescale`,
`PowerSeries.invOneSubPow`.

**Checks.**

- `n = 3`: the numbers of permutations with 0, 1, 2 excedances are `1, 4, 1`, and with 1, 2, 3
  weak excedances also `1, 4, 1`.
- `n ≥ 1` is needed for weak excedances: the empty permutation has no weak excedance, while
  `A(0, 0) = 1`. The excedance count holds at `n = 0`, so Stanley's form, which needs `d ≥ 1`
  under his convention `A_0(x) = 1`, becomes unconditional with the unshifted numbers.
- The coefficients of `t^0, t^1, t^2` of F are `1`, `1`, `(1 + x)/2`.
- Stanley's form follows: `E = 1 + x(F − 1) = Σ_d A_d(x) t^d/d!` satisfies
  `E · (1 − x e^((1−x)t)) = 1 − x`.

### 2.3 The major index and Foata's bijection

The Foata step of a list `γ = c_1 ⋯ c_r` over a linearly ordered type and a letter a is the list
`F(γ, a)` defined as follows. If `r ≥ 1` and `c_r > a`, cut γ after every letter greater than a;
otherwise cut it after every letter at most a. This writes γ as a concatenation of nonempty
compartments, the last one ending at `c_r`; replace each compartment `x_1 ⋯ x_s` by its cyclic
shift `x_s x_1 ⋯ x_(s−1)` and append a. The Foata map is `φ(w) = γ_n` for `γ_0 = ∅` and
`γ_k = F(γ_(k−1), w_k)`. Define it on lists, on words of length n through `List.ofFn`, and on
`S_n` as the permutation whose word is φ of the word of σ. Define `imaj(σ) = maj(⇑σ⁻¹)`.

Prove:

- `F(γ, a)` is a rearrangement of `γ ++ [a]`; `inv(F(γ, a)) = inv(γ) + r` if `r ≥ 1` and
  `c_r > a`, and `inv(F(γ, a)) = inv(γ)` otherwise; for fixed a, `γ ↦ F(γ, a)` is injective;
- `maj(w) = inv(φ(w))` for every word w;
- for every multiset M, φ is a bijection of the words of content M; hence
  `Σ q^maj(w) = Σ q^inv(w) = Finsupp.qMultinomial q M.toFinsupp` over those words, for q in a
  commutative semiring;
- on `S_n`, φ is a bijection, packaged as an `Equiv.Perm (Fin n) ≃ Equiv.Perm (Fin n)`, with
  `descentSet ⇑(φ σ)⁻¹ = descentSet ⇑σ⁻¹`, and `Σ_(σ ∈ S_n) q^maj(⇑σ) = [n]_q!`;
- each of the pairs (maj, imaj), (inv, imaj) and (inv, maj) of statistics on `S_n` has a
  symmetric joint distribution.

For distinct letters "at most a" and "smaller than a" agree, and the step is Stanley's; with
repeated letters the case `c_r = a` decides, and "at most a" is the rule under which the last
compartment ends at `c_r`.

*Source:* EC1 §1.4 pp. 41–44, Prop 1.4.6, Thm 1.4.8, Cor 1.4.9; Foata 1968 (the bijection on
rearrangements of a sequence, pp. 236–240); Axiom `EnumerativeCombinatorics/Permutation/MajorIndex.lean`.

*Needs:* §§1.1–1.3; StirlingLahAndBellNumbers §3.3; Tau Ceti `TauCeti.qFactorial`; Mathlib
`List.ofFn`, `List.Perm`.

**Checks.**

- `n = 3`: maj takes the values 0, 1, 2, 3 with multiplicities `1, 2, 2, 1`; for `n = 4` the
  multiplicities are `1, 3, 5, 6, 5, 3, 1`.
- `φ(2 0 3 1 4) = 2 3 0 1 4`: `maj(2 0 3 1 4) = 1 + 3 = 4 = inv(2 3 0 1 4)`, and both
  permutations have inverse descent set `{1}`.
- Repeated letters: `φ(1 0 1 0) = 1 1 0 0`, with `maj(1 0 1 0) = 1 + 3 = 4 = inv(1 1 0 0)`; on the
  words of content `{0, 0, 1, 1}` both maj and inv have distribution `1, 1, 2, 1, 1`.
- The pair (des, inv) is not symmetric on `S_3`: `2 1 0` has `(des, inv) = (2, 3)` and no
  permutation has `(3, 2)`.

### 2.4 Compatible functions

For `σ ∈ S_n` and a linearly ordered type T, a function `f : Fin n → T` is σ-compatible when
`f (σ j) ≥ f (σ (j + 1))` for every `j + 1 < n`, with strict inequality whenever j is a descent of
`⇑σ`. Prove:

- f is σ-compatible exactly when `σ = Tuple.sort (OrderDual.toDual ∘ f)`, that is,
  `σ = (standardize (OrderDual.toDual ∘ f))⁻¹`; in particular every f is σ-compatible for exactly
  one σ, and `(Σ σ ∈ S_n, {f // f is σ-compatible}) ≃ (Fin n → T)` by forgetting σ;
- for `σ ∈ S_d` and `m : ℕ`, the σ-compatible `f : Fin d → Fin m` number
  `Nat.multichoose (m − des(⇑σ)) d`, with natural subtraction;
- in `ℤ⟦x⟧`, `(Σ_(m ≥ 1) #{f : Fin d → Fin m | f σ-compatible} x^m) (1 − x)^(d+1) = x^(1 + des(⇑σ))`;
- in `ℤ⟦q⟧`, with `a_k` the number of σ-compatible `f : Fin n → ℕ` with `Σ_i f i = k`,
  `(Σ_k a_k q^k) Π_(i=1)^n (1 − q^i) = q^maj(⇑σ)`.

A σ-compatible function is a P-partition of the chain `σ(0) < ⋯ < σ(n − 1)` in the reversed order;
LabelledPosetsAndRankSelection and SymmetricFunctions §5.2 treat general P.

*Source:* EC1 Def 1.4.10, Lemma 1.4.11, (1.45)–(1.47), (1.50)–(1.51); Gessel 1984, §1 (P-partitions
of a chain with descents) <!-- UNVERIFIED: section number -->; Axiom
`EnumerativeCombinatorics/Permutation/CompatibleFunction.lean`.

*Needs:* §1.1; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`, `Nat.multichoose`,
`Sym.card_sym_eq_multichoose`, `PowerSeries.invOneSubPow`.

**Checks.**

- `n = m = 2`: of the four functions `Fin 2 → Fin 2`, three are compatible with the identity (`f 0 ≥
  f 1`) and one, `(0, 1)`, with the swap; `multichoose(2, 2) = 3` and `multichoose(1, 2) = 1`.
- The truncation is pinned: for `d ≥ 1` and `m ≤ des(⇑σ)` there is no compatible function and
  `multichoose(0, d) = 0`; at `d = 0` the empty function is compatible and `multichoose(x, 0) = 1`.
- `d = 0`: `(Σ_(m ≥ 1) x^m)(1 − x) = x`.

### 2.5 Periodic descent classes

Prove, for every `k ≥ 1` and every commutative ℚ-algebra A, in `A⟦x⟧`:

`(Σ_n β_(kn)({k, 2k, 3k, …} ∩ [kn − 1]) x^(kn)/(kn)!) · (Σ_n (−1)^n x^(kn)/(kn)!) = 1`.

Route: by §2.1 the permutations of `{1, …, kn}` whose descents lie in `{k, 2k, …}` number
`(kn)!/k!^n`, and subset inversion over the subsets of `{k, 2k, …}` gives the coefficients of the
product.

*Source:* EC1 §1.6.1 pp. 55–56, (1.59); Stanley 2010, §1, equation (1.6) and the
inclusion–exclusion after it; Axiom `EnumerativeCombinatorics/Permutation/EulerNumber.lean`.

*Needs:* §2.1; SymbolicMethodAndCombinatorialClasses §1.1.

**Checks.**

- `k = 1`: the identity is `e^x · e^(−x) = 1`, that is, `β_n({1, …, n − 1}) = 1`.
- `k = 2`: `β_(2n)({2, 4, …})` is the number of reverse alternating permutations of `Fin (2n)`,
  `1, 1, 5, 61` for `n = 0, …, 3`, and the series is `sec x` (ClassicalArithmeticCompletion 2.30).
- `k = 3`, `n = 2`: `β_6({3}) = C(6, 3) − 1 = 19`, the coefficient of `x^6/6!` in
  `(1 − x³/3! + x⁶/6! − ⋯)^(−1)`.

### Examples

`n = 3`: the descent classes `β_3(∅), β_3({1}), β_3({2}), β_3({1, 2}) = 1, 2, 2, 1`; the
excedance and descent distributions are both `1, 4, 1`, and so is the weak-excedance distribution
shifted by one; the major index and the inversion number are both distributed as `1, 2, 2, 1`.

### Dependencies

Layer 1; StirlingLahAndBellNumbers §3.3 for §§2.1 and 2.3; SymbolicMethodAndCombinatorialClasses
§1.1 for §§2.1 and 2.5; Tau Ceti's Eulerian numbers and polynomials and q-factorials; Mathlib's
stable sort, compositions, exponential series and multichoose.

## Layer 3: pattern avoidance

### 3.1 Avoiders of 3 2 1 and 1 3 2

Pattern containment is SymbolicMethodAndCombinatorialClasses' `Equiv.Perm.ContainsPattern`. For
`σ ∈ S_n` let `m_0 = 0` and `m_i = 1 + max(σ 0, …, σ (i − 1))` for `1 ≤ i ≤ n`, and let `L_σ` be the
list of steps `U^(m_1 − m_0) D U^(m_2 − m_1) D ⋯ U^(m_n − m_(n−1)) D`. Let `Λ_n` be the set of
antitone `λ : Fin n → ℕ` with `λ i ≤ n − 1 − i`, and `|λ| = Σ_i λ i`. Prove:

- `L_σ` is a Dyck word of semilength n (Mathlib `DyckWord`), and `σ ↦ L_σ` is a bijection from
  the permutations avoiding `2 1 0` onto the Dyck words of semilength n; σ avoids `2 1 0` exactly
  when it has no three positions `i < j < k` with `σ i > σ j > σ k`;
- σ avoids `0 2 1` (Stanley's 132) exactly when its Rothe diagram (§1.4) is
  `{(i, c) | c < λ i}` for an antitone λ; then `λ ∈ Λ_n`, λ is the code of σ, and the code is a
  bijection from the `0 2 1`-avoiding permutations onto `Λ_n`;
- `#Λ_n = C_n` (Mathlib `catalan n`), and the permutations avoiding `2 1 0` number `C_n`;
- `Σ q^inv(⇑σ)` over the `0 2 1`-avoiding `σ ∈ S_n` equals `Σ_(λ ∈ Λ_n) q^|λ|` in `ℤ[q]`.

*Source:* EC1 §1.5 pp. 48–51, (1.52), Prop 1.5.1; Bóna 2012, Ch. 4 (pattern avoidance, patterns of
length three) <!-- UNVERIFIED: chapter number in the 2nd edition -->; Axiom
`EnumerativeCombinatorics/Permutation/PatternAvoidance.lean`.

*Needs:* §§1.2, 1.4; SymbolicMethodAndCombinatorialClasses §6.2; Mathlib `DyckWord`,
`DyckWord.semilength`, `catalan`.

**Checks.**

- `n = 3`: the `0 2 1`-avoiders `0 1 2`, `1 0 2`, `1 2 0`, `2 0 1`, `2 1 0` have
  `inv = 0, 1, 2, 2, 3`, and `Λ_3 = {000, 100, 110, 200, 210}` has sizes `0, 1, 2, 2, 3`: both
  sides are `1 + q + 2q² + q³`.
- `σ = 1 0 2`: `L_σ = U U D D U D`.
- Rothe diagrams are not Young-diagram shaped in general: `0 2 1` has the diagram `{(1, 1)}`.

### Dependencies

§§1.2 and 1.4; SymbolicMethodAndCombinatorialClasses §6.2; Mathlib's Dyck words and Catalan
numbers.

## Layer 4: increasing trees and the cd-index of the symmetric group

### 4.1 Increasing binary trees

For a list x with distinct letters define the binary tree `T(x) : BinaryTree α` by recursion on
the length: `T(∅) = nil`, and if m is the least letter of x and `x = u m v`, then
`T(x) = node m T(u) T(v)`. A labelled binary tree is increasing when every label is smaller than
the labels of its children; `I_n` is the set of increasing binary trees whose symmetric-order
reading is a list containing each element of `Fin n` exactly once. With the sentinels `w(−1)` and
`w(n)` smaller than every letter, the letter `w i` of a permutation is a double rise, a double
fall, a peak or a valley according as `(w(i−1) < w i, w i < w(i+1))` is (true, true),
(false, false), (true, false) or (false, true).

Prove:

- `σ ↦ T(⇑σ)` is a bijection from `S_n` onto `I_n`, with inverse the symmetric-order reading, and
  `#I_n = n!`;
- in `T(⇑σ)` the letter `σ i` has only a right child, only a left child, two children or none
  according as it is a double rise, a double fall, a valley or a peak;
- the number of vertices of `T(⇑σ)` with a left child is `des(⇑σ)`, so the trees in `I_n` with k
  vertices having a left child number `A(n, k)`;
- the complete trees in `I_(2n+1)` (every vertex has no child or two) number `E_(2n+1)`: they are
  the images of the alternating permutations of `Fin (2n + 1)`.

*Source:* EC1 §1.5 pp. 51–52, Prop 1.5.3; Stanley 2010, §3.1, Theorem 3.1; Axiom
`EnumerativeCombinatorics/Permutation/IncreasingTree.lean`.

*Needs:* §1.1; ClassicalArithmeticCompletion §§2.4, 2.29; Tau Ceti `TauCeti.eulerianNumber`;
Mathlib `BinaryTree`.

**Checks.**

- `n = 3`: six trees; the complete trees on `Fin 3` are `T(1 0 2)` and `T(2 0 1)`, and `E_3 = 2`.
- The complete trees in `I_1, I_3, I_5, I_7` number `1, 2, 16, 272`.
- `T(1 3 0 2) = node 0 (node 1 nil (node 3 nil nil)) (node 2 nil nil)`: the vertex 1 has only a
  right child, and `des(1 3 0 2) = 1` matches the single vertex 0 with a left child.

### 4.2 Increasing trees

An increasing tree on the vertices `0, 1, …, n` with root 0 is given by its parent function
`p : Fin n → Fin (n + 1)` with `p i ≤ i` (the parent of the vertex `i + 1` is `p i`); `P_n` is the
finite set of these. The children of a vertex v are the `i + 1` with `p i = v`, and an endpoint is
a vertex of `{1, …, n}` with no child. For `σ ∈ S_n`, `T′(σ)` is the parent function in which the
parent of the vertex `σ k + 1` is `σ l + 1` for the largest `l < k` with `σ l < σ k`, and 0 if
there is no such l. Prove:

- `#P_n = n!`, and `σ ↦ T′(σ)` is a bijection from `S_n` onto `P_n`;
- the children of the root are the vertices `σ i + 1` for the positions i in `ltrMinima ⇑σ`, so
  the trees in `P_n` whose root has k children number `c(n, k)`;
- for `n ≥ 1` the endpoints of `T′(σ)` are the vertices `σ j + 1` for the descents j and for
  `j = n − 1`, so the trees in `P_n` with `k + 1` endpoints number `A(n, k)`.

*Source:* EC1 §1.5 p. 53, Prop 1.5.5; Bergeron–Flajolet–Salvy 1992, §1 (recursive trees)
<!-- UNVERIFIED: section number -->; Axiom `EnumerativeCombinatorics/Permutation/IncreasingTree.lean`.

*Needs:* §§1.1, 1.5; Tau Ceti `TauCeti.eulerianNumber`; Mathlib `Nat.stirlingFirst`.

**Checks.**

- `n = 3`: by number of endpoints 1, 2, 3 the trees number `1, 4, 1`; by number of children of the
  root 1, 2, 3 they number `2, 3, 1 = c(3, ·)`.
- `n ≥ 1` is needed for endpoints: `P_0` has one tree, with no endpoint, while `A(0, 0) = 1` would
  ask for one endpoint.

### 4.3 Increasing (1,2)-trees and flips

For `n ≥ 1`, an increasing (1,2)-tree on n vertices is a parent function in `P_(n−1)` (§4.2) in
which every vertex has at most two children; `f(n)` is their number. Prove
`2 f(n + 1) = 2 f(n) + Σ_(k=1)^(n−1) C(n, k) f(k) f(n − k)` for `n ≥ 1`, and `f(n) = E_n`.

The flip of a labelled binary tree at a label a exchanges the left and right subtrees of the vertex
labelled a. Two trees of `I_n` are flip equivalent when one is obtained from the other by a finite
sequence of flips. Prove that forgetting the left–right distinction induces a bijection from the
flip-equivalence classes of `I_n` onto the increasing (1,2)-trees on n vertices, so that for
`n ≥ 1` there are `E_n` classes.

*Source:* EC1 §§1.6.1–1.6.2 pp. 54–57, Prop 1.6.2; Stanley 2010, §3.2, Theorem 3.2 and its proof;
Axiom `EnumerativeCombinatorics/Permutation/FlipEquivalence.lean`.

*Needs:* §§4.1–4.2; ClassicalArithmeticCompletion §§2.4, 2.29, 2.30.

**Checks.**

- `f(1), …, f(7) = 1, 1, 2, 5, 16, 61, 272`, and so are the numbers of flip classes.
- The recursion at `n = 3`: `2 f(4) = 2 f(3) + C(3, 1) f(1) f(2) + C(3, 2) f(2) f(1) = 4 + 3 + 3`.

### 4.4 Min-max trees and the cd-index of S_n

For a list x with distinct letters, the min-max tree `M(x) : BinaryTree α` is `nil` for empty x,
and otherwise `node x_j M(x_0 ⋯ x_(j−1)) M(x_(j+1) ⋯)`, where j is the least index with `x_j` the
minimum or the maximum of x. Let `ι(σ)` be the number of vertices of `M(⇑σ)` with at least one
child. For `σ ∈ S_n` and a position i, let R be the set of labels of the vertex `σ i` of `M(⇑σ)`
and of its right subtree, `R = {s_1 < ⋯ < s_m}`, and let κ be the permutation of `Fin n` fixing
the complement of R with `κ(s_1) = s_m` and `κ(s_t) = s_(t−1)` for `t ≥ 2` if `σ i = s_1`, and
`κ(s_m) = s_1` and `κ(s_t) = s_(t+1)` for `t < m` otherwise; put `ψ_i σ = κ * σ`. Two permutations
are M-equivalent when one is obtained from the other by a finite sequence of operators `ψ_i`; `[σ]`
is the class of σ. Let `Φ_σ` be the cd-word `f_0 f_1 ⋯ f_(n−1)` with `f_i = c` if the vertex at
position i of `M(⇑σ)` has a right child and no left child, `f_i = d` if it has both, and
`f_i = 1` otherwise. Let `Ψ_n = Σ_(σ ∈ S_n) u_(descentSubset ⇑σ)`, the ab-index of `S_n`.

Prove:

- `M(⇑(ψ_i σ))` has the shape of `M(⇑σ)`, `ψ_i` is an involution, and the `ψ_i` commute, so
  `#[σ] = 2^ι(σ)`;
- no vertex of a min-max tree has a left child without a right child; if the vertex at position i
  has two children, exactly one of `i − 1` and i is a descent of `⇑σ`, and
  `descentSet ⇑(ψ_i σ) = descentSet ⇑σ ∆ {i − 1, i}`; if it has only a right child,
  `descentSet ⇑(ψ_i σ) = descentSet ⇑σ ∆ {i}`;
- `θ(Φ_σ) = Σ_(τ ∈ [σ]) u_(descentSubset ⇑τ)`;
- every class contains exactly one alternating and exactly one reverse alternating permutation,
  so there are `E_n` classes;
- `Ψ_n = Σ_S β_n(S) u_S`, and `Φ_n = Σ Φ_σ` over the alternating σ satisfies `θ(Φ_n) = Ψ_n`; it is
  the only polynomial with this property, and it is a sum of `E_n` cd-words of degree `n − 1`, so
  its coefficients are natural numbers summing to `E_n`;
- with `ω(S) = {q ∈ [n − 2] | exactly one of q, q + 1 lies in S}` for `S ⊆ [n − 1]`:
  `β_n(S)` is the number of alternating σ such that the zero-indexed positions `i` whose vertex in
  `M(⇑σ)` has two children, read as elements of `[n − 2]`, all lie in `ω(S)`; if `ω(S) ⊊ ω(T)`
  then `β_n(S) < β_n(T)`; and `β_n(S) ≤ E_n`, with equality exactly when S is
  `{1, 3, 5, …} ∩ [n − 1]` or `{2, 4, 6, …} ∩ [n − 1]`.

*Source:* EC1 §1.6.3 pp. 57–61, Thm 1.6.3, Prop 1.6.4, Cor 1.6.5; Stanley 2010, §6, Theorems 6.1
and 6.2 and Proposition 6.4; Hetyei–Reiner 1998; Axiom
`EnumerativeCombinatorics/Permutation/CDIndex/`.

*Needs:* §§2.1, 4.1; EulerianPosetsAndCdIndex §3.2; ClassicalArithmeticCompletion §§2.4,
2.29; Mathlib `FreeAlgebra`, `FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`.

**Checks.**

- `Φ_3 = c² + d` and `Φ_4 = c³ + 2cd + 2dc`, the cd-indices of the boolean algebras `B_3`, `B_4`
  in EulerianPosetsAndCdIndex 3.1, with coefficient sums `2 = E_3` and `5 = E_4`;
  `Φ_5 = c⁴ + 3c²d + 5cdc + 3dc² + 4d²`, with sum `16 = E_5`.
- `Φ_n` has as many terms as there are cd-words of degree `n − 1`, the Fibonacci number `F_n`:
  `1, 1, 2, 3, 5, 8, 13` for `n = 1, …, 7`.
- `n = 4`: `β_4` takes the values `1, 3, 5, 3, 3, 5, 3, 1` on `∅, {1}, {2}, {3}, {1,2}, {1,3},
  {2,3}, {1,2,3}`; `ω(∅) = ∅ ⊊ ω({1}) = {1} ⊊ ω({2}) = {1, 2}` and `1 < 3 < 5`; the maximum
  `5 = E_4` is reached at `{2}` and `{1, 3}`.
- `n = 3`: `Ψ_3 = aa + 2ab + 2ba + bb = θ(c² + d)`.

### Examples

`σ = 2 0 1` gives the binary tree `node 0 (node 2 nil nil) (node 1 nil nil)`, the increasing tree
with parent function `(0, 1, 0)` read on the vertices `1, 2, 3`, the Dyck word `U U U D D D`, and the
Rothe diagram `{(0, 0), (0, 1)}`, the shape `(2, 0, 0) ∈ Λ_3`.

### Dependencies

Layers 1 and 2; ClassicalArithmeticCompletion §§2.4, 2.29, 2.30; EulerianPosetsAndCdIndex §3.2;
Mathlib's binary trees and free algebras.

## Downstream consumers

- RiffleShufflesAndFiniteFieldPolynomials takes `descentSet` and `standardize` from §1.1.
- SieveMethodsAndRookTheory reads descent sets, inversions, `α_n(S)`, `β_n(S)` and q-multinomial
  coefficients from §§1.1–1.3 and 2.1 for its determinant formulas.
- MatricesOverFiniteFields takes the q-multinomial coefficient of §1.3 for its flag counts.
- LabelledPosetsAndRankSelection reads descent sets, major indices and inversions from §§1.1–1.2,
  descent classes `β_n(S)`, `β_M(S)` from §2.1 and q-multinomial coefficients from §1.3.
- TableauEnumeration takes descents and the major index of words from §1.1.
- PartitionProductsAndShapes reads the words with j letters 0 and k letters 1 and their inversions
  from §1.3 for partitions in a box.

## Scope and ownership

Owned here: the descent set, descent subset, major index and standardization of words, inversions
of words with the code, inversion table and Rothe diagram, q-multinomial coefficients with the
inversion distribution of words with repeated letters, records, excedances and the fundamental
bijection (Layer 1); descent classes of permutations and of multiset words, the multiset Eulerian
polynomial, the excedance form of the Eulerian distribution with the exponential generating
function of the Eulerian polynomials, Foata's bijection with MacMahon's equidistribution and the
joint distributions, compatible functions, and periodic descent classes (Layer 2); the
`2 1 0`- and `0 2 1`-avoiders through Dyck paths and Rothe diagrams (Layer 3); increasing binary
trees, increasing trees, (1,2)-trees, flips, min-max trees and the cd-index of `S_n` (Layer 4).

Taken from elsewhere, not restated:
- Tau Ceti: inversions of a map with `inv(σ⁻¹) = inv(σ)`, the Coxeter length of `S_n` with
  `Σ q^ℓ = [n]_q!` and the minimal coset representatives of its parabolic subgroups, the number
  of cycles, Eulerian numbers and polynomials with Worpitzky's identity, q-factorials and Gaussian
  binomial coefficients.
- Mathlib: the stable sort, binomial, multinomial and multichoose numbers, the cycle-type count of
  permutations (`Equiv.Perm.card_of_cycleType`), Stirling numbers, Catalan numbers, Dyck words,
  binary trees, free algebras.
- StirlingLahAndBellNumbers: words of given content with their count, compositions, lattice paths
  and the twelvefold way (§3.3 and the sections after it); `c(n, k)` as a count of permutations by
  cycles (3.1).
- ClassicalArithmeticCompletion: the Euler numbers (2.4) with André's theorem (2.29) and the series
  `sec x + tan x` (2.30); the Eulerian identities (2.39).
- SymbolicMethodAndCombinatorialClasses: subset inversion (1.1), pattern containment and the
  Catalan count of the `231`-avoiders and their symmetry class `132`, `213`, `312` (6.2).
- EulerianPosetsAndCdIndex: existence and uniqueness of the cd-index of an Eulerian poset (3.1,
  3.2); §4.4 proves the existence for `S_n` directly and uses 3.2 for uniqueness.
- ExponentialFormulaAndLabelledStructures: the cycle indicator of `S_n` and permutations weighted
  by cycle type (2.4).

Neighbouring roadmaps: SieveMethodsAndRookTheory owns the determinant formulas for `β_n(S)` and
their q-analogues and the identity `Σ_(descentSubset ⇑σ ⊆ S) q^inv(⇑σ) = [n; s_1 − s_0, …]_q`;
PartitionProductsAndShapes owns partitions in a box and the partition generating functions;
MatricesOverFiniteFields owns subspaces, flags and matrices over finite fields;
LabelledPosetsAndRankSelection owns the flag h-vector of the boolean algebra and P-partitions of
labelled posets; TableauEnumeration owns descents of tableaux. Not treated: Schubert polynomials
built on the code.

## Exact supplier contracts

### From Mathlib

- **Counting.** `Composition`, `Composition.boundaries`, `Composition.blocks`
  (`Combinatorics/Enumerative/Composition.lean`); `Nat.multinomial`, `List.multinomial`,
  `Multiset.multinomial`, `Multiset.multinomial_cons`, `Multiset.countPerms`,
  `Finsupp.multinomial` (`Data/Nat/Choose/Multinomial.lean`); `Nat.multichoose`,
  `Sym.card_sym_eq_multichoose`; `Nat.stirlingFirst`, `Nat.stirlingFirst_succ_succ`
  (`Combinatorics/Enumerative/Stirling.lean`); `catalan`, `DyckWord`, `DyckWord.semilength`.
- **Permutations and words.** `Equiv.Perm`, `Fin.revPerm`, `Tuple.sort`, `Tuple.eq_sort_iff`,
  `IsStable` (`Data/Fin/Tuple/Sort.lean`); `Multiset.sort`; `Equiv.Perm.cycleOf`;
  `BinaryTree` (`Data/Tree/Basic.lean`); `List.ofFn`, `List.Perm`.
- **Series and algebras.** `PowerSeries`, `PowerSeries.exp`, `PowerSeries.rescale`,
  `PowerSeries.invOneSubPow`; `FreeAlgebra`, `FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`.

### From Tau Ceti

- **Inversions** (`TauCeti/Data/Finset/Inversions.lean`): `Finset.inversions`,
  `Finset.inversions_univ`, `Finset.card_univ_inversions_rev`, `Equiv.Perm.sum_inversions_inv`.
- **Coxeter length** (`TauCeti/GroupTheory/Perm/Coxeter.lean`, `Poincare.lean`, `Parabolic.lean`;
  `TauCeti/GroupTheory/Coxeter/Parabolic/Basic.lean`): `TauCeti.permCoxeterSystem`,
  `TauCeti.permCoxeterSystem_length_eq_card_inversion`, `TauCeti.sum_pow_permCoxeterSystem_length`,
  `TauCeti.isMinimalCosetRep_levelParabolicSet_iff`, `CoxeterSystem.sum_pow_length_eq_mul` (Tau Ceti).
- **Cycles** (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`): `TauCeti.orbitCount`,
  `Equiv.Perm.orbitCount_eq_card_parts_partition`.
- **Eulerian numbers** (`TauCeti/Combinatorics/Enumerative/Eulerian.lean`,
  `TauCeti/RingTheory/Polynomial/Eulerian.lean`): `Equiv.Perm.descentCount`,
  `TauCeti.eulerianNumber`, `TauCeti.eulerianNumber_symm`,
  `TauCeti.add_one_pow_eq_sum_eulerianNumber_mul_choose`, `TauCeti.eulerianPolynomial`,
  `TauCeti.coeff_eulerianPolynomial`.
- **q-analogues** (`TauCeti/Algebra/Ring/QPochhammer/Basic.lean`,
  `TauCeti/RingTheory/Polynomial/GaussianBinomial/`): `TauCeti.qFactorial`,
  `TauCeti.qFactorial_eq_prod_Icc`, `TauCeti.gaussianBinomial`,
  `TauCeti.gaussianBinomial_succ_succ`, `TauCeti.gaussianBinomial_symm`,
  `TauCeti.gaussianBinomial_one`, `TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`,
  `TauCeti.gaussianBinomial_eq_sum_powersetCard`.

### From TauCetiRoadmap.StirlingLahAndBellNumbers

Section 3.3 supplies the finite set of words of content M and its cardinality
`Multiset.countPerms M`.

### From TauCetiRoadmap.ClassicalArithmeticCompletion

Section 2.4 supplies the zigzag numbers `E_n` and 2.29 the theorem that `E_n` counts the
alternating and the reverse alternating permutations of `Fin n`; 2.30 supplies
`Σ E_n x^n/n! = sec x + tan x` over every ℚ-algebra.

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

Section 1.1 supplies subset inversion (`Finset.sum_subset_eq_iff`); 6.2 supplies
`Equiv.Perm.ContainsPattern`.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

Section 3.2 supplies the injectivity of the substitution `c ↦ a + b`, `d ↦ ab + ba` on
`FreeAlgebra ℚ (Fin 2)`, and the Conventions fix the letters and the words `u_S`.

## Provenance

The following map from sections to the files of the Axiom formalization is a reading aid only;
Axiom's definitions are not prescriptive, and several differ from the conventions above (one-indexed
descent sets, words indexed by a dependent sum, a second Eulerian normalization, a Euler number
defined as a count, matrices instead of permutations of `Fin n`).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `Definitions.lean` (descent set, des, maj) |
| 1.2, 1.4 | `Permutation/Inversion.lean`, `Permutation/RotheDiagram.lean` |
| 1.3 | `Partition/QBinomial.lean`, `Permutation/MultisetStatistics.lean` |
| 1.5 | `Permutation/FundamentalWord.lean`, `Permutation/CycleIndicator.lean`, `Permutation/StirlingFirst.lean` |
| 2.1 | `Permutation/DescentSet.lean`, `Permutation/MultisetStatistics.lean` |
| 2.2 | `Permutation/EulerianNumber.lean` |
| 2.3 | `Permutation/MajorIndex.lean` |
| 2.4 | `Permutation/CompatibleFunction.lean` |
| 2.5 | `Permutation/EulerNumber.lean` |
| 3.1 | `Permutation/PatternAvoidance.lean` |
| 4.1, 4.2 | `Permutation/IncreasingTree.lean` |
| 4.3 | `Permutation/EulerNumber.lean`, `Permutation/FlipEquivalence.lean` |
| 4.4 | `Permutation/CDIndex/` |

## References

Locators into EC1 refer to the second edition; its page numbers are those of the author's version
of 15 July 2011 (https://math.mit.edu/~rstan/ec/), whose theorem and equation numbers agree with
the printed edition.

- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge Studies in
  Advanced Mathematics 49, Cambridge University Press, 2012. Chapter 1, §§1.3–1.7: Propositions
  1.3.1, 1.3.10, 1.3.12, 1.3.14, 1.4.1, 1.4.3, 1.4.5, 1.4.6, 1.5.1, 1.5.3, 1.5.5, 1.6.2, 1.6.4,
  1.7.1; Theorems 1.4.8, 1.6.3; Corollaries 1.3.11, 1.4.9, 1.6.5; Definition 1.4.10; Lemma 1.4.11;
  equations (1.31)–(1.34), (1.45)–(1.47), (1.50)–(1.52), (1.59), (1.66)–(1.70).
- R. P. Stanley, *A survey of alternating permutations*, in: R. A. Brualdi et al. (eds.),
  *Combinatorics and Graphs*, Contemporary Mathematics 531, American Mathematical Society, 2010,
  pp. 165–196; arXiv:0912.4240. <!-- UNVERIFIED: volume pages; the arXiv text was read --> Cited
  as Stanley 2010: §1 equation (1.6); §3, Theorems 3.1, 3.2; §6, Theorems 6.1, 6.2, Proposition 6.4.
- D. Foata and M.-P. Schützenberger, *Théorie géométrique des polynômes eulériens*, Lecture Notes
  in Mathematics 138, Springer, Berlin, 1970; re-edited as arXiv:math/0508232. Ch. I §3,
  Définition 1.8 and Lemme 1.9; Ch. I §4; Ch. IV §1, Théorème 4.2.
- D. Foata, *On the Netto inversion number of a sequence*, Proc. Amer. Math. Soc. 19 (1968),
  236–240.
- P. A. MacMahon, *Two applications of general theorems in combinatory analysis: (1) to the theory
  of inversions of permutations; (2) to the ascertainment of the numbers of terms in the
  development of a determinant which has amongst its elements an arbitrary number of zeros*,
  Proc. London Math. Soc. (2) 15 (1916), 314–321.
- G. Hetyei and E. Reiner, *Permutation trees and variation statistics*, European J. Combin. 19
  (1998), 847–866.
- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007.
- R. L. Graham, D. E. Knuth and O. Patashnik, *Concrete Mathematics*, second edition,
  Addison-Wesley, 1994. §6.2.
- D. E. Knuth, *The Art of Computer Programming, Volume 3: Sorting and Searching*, second edition,
  Addison-Wesley, 1998. §5.1.1.
- M. Bóna, *Combinatorics of Permutations*, second edition, Discrete Mathematics and its
  Applications, CRC Press, 2012.
- I. M. Gessel, *Multipartite P-partitions and inner products of skew Schur functions*, in:
  *Combinatorics and Algebra*, Contemporary Mathematics 34, American Mathematical Society, 1984,
  pp. 289–317.
- F. Bergeron, P. Flajolet and B. Salvy, *Varieties of increasing trees*, in: CAAP '92, Lecture
  Notes in Computer Science 581, Springer, 1992, pp. 24–48.
- I. G. Macdonald, *Notes on Schubert Polynomials*, Publications du LACIM 6, Université du Québec
  à Montréal, 1991.
- Axiom Math, *R. Stanley's Enumerative Combinatorics formalized in Lean 4*,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
