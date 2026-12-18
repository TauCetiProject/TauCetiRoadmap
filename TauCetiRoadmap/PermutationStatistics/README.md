# Roadmap: Permutation statistics, the twelvefold way and q-counting

**Summary.** A word of length n on a linearly ordered alphabet carries statistics read off from
the order of its letters: the descent set, the number of descents, the major index (the sum of the
descent positions, counted from 1), the number of inversions, the left-to-right maxima. A
permutation of `{1, …, n}` is a word with distinct letters, and it carries in addition its cycle
structure and its excedances. This roadmap builds these statistics on words and permutations with
their basic bijections, and the classical enumerative theory of the first chapter of Stanley's
*Enumerative Combinatorics*, except its finite-field section.

The headline theorems are these, for every n.

- *Inversions and the major index.* The inversion table is a bijection from the permutations of
  `{1, …, n}` onto the sequences `(a_1, …, a_n)` with `0 ≤ a_i ≤ n − i`, and the number of
  inversions is the sum of the table. Consequently `Σ_w q^inv(w) = [n]_q!` with
  `[n]_q! = (1)(1 + q)⋯(1 + q + ⋯ + q^(n−1))`. Foata's bijection φ of the symmetric group
  satisfies `maj(w) = inv(φ(w))` and preserves the descent set of the inverse, so
  `Σ_w q^maj(w) = [n]_q!` as well, and each of the pairs (maj, imaj), (inv, imaj), (inv, maj) has
  a symmetric joint distribution, where `imaj(w) = maj(w⁻¹)`.
- *Cycles, records and excedances.* Writing each cycle with its largest element first and the
  cycles in increasing order of their largest elements, then erasing the parentheses, is a
  bijection `w ↦ ŵ` of the symmetric group; the cycles of w correspond to the left-to-right maxima
  of ŵ, and `n − des(ŵ)` is the number of weak excedances `i ≤ w(i)` of w. Hence the number of
  permutations with k left-to-right maxima is the signless Stirling number `c(n, k)`, and the
  number with k excedances is the Eulerian number `A(n, k)`, the number with k descents.
- *Descent classes.* For `S = {s_1 < ⋯ < s_k} ⊆ {1, …, n − 1}` the number of permutations whose
  descent set is contained in S is the multinomial coefficient
  `n! / (s_1! (s_2 − s_1)! ⋯ (n − s_k)!)`. The noncommutative generating polynomial
  `Σ_w u_D(w)` of descent sets, in letters a and b, is `Φ_n(a + b, ab + ba)` for a unique
  polynomial `Φ_n(c, d)`, and `Φ_n` is a sum of `E_n` words in c and d, where `E_n` is the number of
  alternating permutations; in particular no descent class has more than `E_n` elements.
- *Exponential generating functions.* `Σ_n G_n(x) t^n/n! = (x − 1)/(x − e^((x−1)t))`, where
  `G_n(x) = Σ_k A(n, k) x^k` is the Eulerian polynomial; for every `k ≥ 1`, the numbers of
  permutations of `{1, …, kn}` with descent set `{k, 2k, …}` have exponential generating function
  `(Σ_n (−1)^n x^(kn)/(kn)!)^(−1)`.
- *q-multinomials.* For a multiset `M = {1^(a_1), …, m^(a_m)}` with `a_1 + ⋯ + a_m = n`,
  `Σ_w q^inv(w)` over the words with these letters is the q-multinomial coefficient, the unique
  polynomial with `[n]_q! = [n; a_1, …, a_m]_q [a_1]_q! ⋯ [a_m]_q!`.
- *The twelvefold way.* For finite sets N and X with n and x elements, the numbers of orbits of
  all, injective and surjective maps `N → X` under permuting N, permuting X, or both, are the
  binomial, multiset, Stirling-number and partition-number expressions of Stanley's table.

The roadmap also treats increasing trees, the Rothe diagram and 132-avoiding permutations, the
w-compatible functions behind P-partitions, partitions in a box and the classical partition
generating functions, and finite differences of functions on the integers.

Tau Ceti already has the inversions of a map, the Coxeter length of the symmetric group with
`Σ q^ℓ(w) = [n]_q!`, the number of cycles of a permutation, Eulerian numbers and polynomials,
q-factorials and Gaussian binomial coefficients; this roadmap builds on them. It shares the descent
conventions of SymmetricFunctions and RiffleShufflesAndFiniteFieldPolynomials, and supplies the
descent set and standardization of words to the latter. ClassicalArithmeticCompletion supplies the
Eulerian identities and the Euler numbers; SymbolicMethodAndCombinatorialClasses supplies subset
inversion and pattern containment; EulerianPosetsAndCdIndex supplies the uniqueness of the
cd-index; StirlingLahAndBellNumbers and ExponentialFormulaAndLabelledStructures supply the Stirling
numbers and their generating functions.

Layer 0 counts compositions, submultisets, words with given letters and lattice paths, and proves
the convergence criteria for sums and products of power series. Layer 1 defines the descent set,
major index, standardization, inversions, inversion table, code, Rothe diagram, records and
excedances, with the fundamental bijection. Layer 2 treats descent classes, excedances and the
Eulerian generating function, the major index with Foata's bijection, and w-compatible functions.
Layer 3 treats increasing binary trees, increasing trees and 132-avoiding permutations. Layer 4
treats periodic descent sets, flips of increasing trees and the cd-index of the symmetric group.
Layer 5 treats q-multinomial coefficients, partitions in a box and partition generating functions.
Layer 6 treats the twelvefold way and finite differences on the integers.

## Conventions

- **Words.** A word of length n on a linearly ordered type α is a function `w : Fin n → α`;
  positions are `0, …, n − 1`. The letters `w 0, w 1, …` are written in a row, so `1 3 0 2` is the
  word with `w 0 = 1`. The complement of a word is `OrderDual.toDual ∘ w`, the same letters with
  the reversed order, and its reversal is `w ∘ Fin.rev`.
- **Permutations.** `S_n` is `Equiv.Perm (Fin n)`, with `(σ * τ) i = σ (τ i)` and inverse `σ⁻¹`.
  A permutation is read as the word `⇑σ` (one-line notation), and every word statistic applies to
  it through `⇑σ`. Stanley's `[n] = {1, …, n}` corresponds to `Fin n` by `i ↦ i − 1` on letters and
  on positions; the examples are written zero-indexed, so Stanley's `2 4 1 3` is `1 3 0 2` here.
  The complement of σ is `Fin.revPerm * σ` and its reversal `σ * Fin.revPerm`.
- **Descents.** Position `j` is a descent of w when `j + 1 < n` and `w (j + 1) < w j`.
  `descentSet w : Finset ℕ` is the set of descents, zero-indexed, as in SymmetricFunctions and
  RiffleShufflesAndFiniteFieldPolynomials. Stanley's descent set `D(w) ⊆ {1, …, n − 1}` is its image
  under `j ↦ j + 1`, written `descentSubset w`; `des(w) = #(descentSet w)` and
  `maj(w) = Σ_(j ∈ descentSet w) (j + 1) = Σ_(s ∈ descentSubset w) s`. For a permutation,
  `des(⇑σ)` is Tau Ceti's `Equiv.Perm.descentCount σ`. Subsets S of `{1, …, n − 1}` (descent
  classes, characteristic monomials `u_S`) are always read in Stanley's one-indexed way, as
  `Finset ℕ`, and compared with `descentSubset`.
- **Inversions.** An inversion of w is a pair of positions `i < j` with `w j < w i`; the set of
  them is Tau Ceti's `Finset.univ.inversions w`, and `inv(w)` is its cardinality. For a
  permutation `inv(⇑σ)` is the Coxeter length `(TauCeti.permCoxeterSystem n).length σ`
  (`TauCeti.permCoxeterSystem_length_eq_card_inversion`).
- **Cycles.** The number of cycles of a permutation, fixed points included, is Tau Ceti's
  `TauCeti.orbitCount`; `c(n, k)` is Mathlib's `Nat.stirlingFirst n k` and `S(n, k)` is Mathlib's
  `Nat.stirlingSecond n k`.
- **Eulerian numbers.** `A(n, k)` is the unshifted Eulerian number `TauCeti.eulerianNumber n k` of
  ClassicalArithmeticCompletion 2.18, the number of `σ ∈ S_n` with k descents, with `A(0, 0) = 1`,
  and `G_n(x) = Σ_k A(n, k) x^k` is `TauCeti.eulerianPolynomial n` in `ℤ[x]`. Stanley's
  `A_d(x) = Σ_w x^(1 + des(w))` is `x G_d(x)` for `d ≥ 1`, with his convention `A_0(x) = 1`; it is
  never a primary object here.
- **Euler numbers.** `E_n` is the zigzag number of ClassicalArithmeticCompletion 2.4, which counts
  the alternating permutations (2.29 there). A word is alternating when its descents are exactly
  the even positions `0, 2, 4, … < n − 1` (Stanley's `w_1 > w_2 < w_3 > ⋯`) and reverse alternating
  when they are exactly the odd positions.
- **q-analogues.** For q in a commutative semiring, `[m]_q = 1 + q + ⋯ + q^(m−1)` (so `[0]_q = 0`),
  `[n]_q!` is Tau Ceti's `TauCeti.qFactorial q n`, and the Gaussian binomial coefficient
  `[n k]_q` is Tau Ceti's `TauCeti.gaussianBinomial q n k` of ArithmeticStatisticsPartIV 3.2, with
  `[n+1 k+1]_q = [n k]_q + q^(k+1) [n k+1]_q`. Mathlib PR #43780 introduces the same q-binomial
  coefficient as `qBinomial` with the same recursion, together with `qNat` and `qFactorial`; the
  q-multinomial coefficient of 5.1 is named and shaped to sit beside it (`qMultinomial`, on
  `Multiset ℕ` and on `α →₀ ℕ`, as Mathlib's `Multiset.multinomial` and `Finsupp.multinomial`).
- **Multisets and words with given letters.** A multiset is a Mathlib `Multiset α`. For `M` with
  `Multiset.card M = n`, the words of content M are the `w : Fin n → α` with
  `Multiset.map w Finset.univ.val = M`; their number is `Multiset.countPerms M`. Stanley's
  `((x n)) = C(x + n − 1, n)` is Mathlib's `Nat.multichoose x n`.
- **Partitions.** A partition of n is a Mathlib `Nat.Partition n`; `ℓ(λ)` is the number of parts,
  `λ'` is `Nat.Partition.conjugate`, `p_k(n)` is the number of partitions of n with exactly k parts
  and `p(j, k, n)` the number with at most k parts, each at most j.
- **Power series.** Formal power series are Mathlib's `PowerSeries`; a statement about convergence
  uses the product topology `PowerSeries.WithPiTopology` over a discrete coefficient ring. Every
  generating-function identity is stated as an identity of formal power series, with denominators
  cleared whenever a division would force rational coefficients. The exponential generating
  function of `a : ℕ → R` over a commutative ℚ-algebra R is ExponentialFormulaAndLabelledStructures'
  `egf a = Σ a_n X^n/n!`.
- **Noncommutative polynomials.** As in EulerianPosetsAndCdIndex: polynomials in a, b and in c, d
  are `FreeAlgebra ℚ (Fin 2)`, with `a = ι 0`, `b = ι 1`, `c = ι 0`, `d = ι 1`; for
  `S ⊆ {1, …, n − 1}`, `u_S = e_1 ⋯ e_(n−1)` with `e_i = b` for `i ∈ S` and `a` otherwise; the
  substitution θ is the algebra map with `θ(c) = a + b` and `θ(d) = ab + ba`. A cd-word is a
  product of letters c and d.
- **Symmetric joint distribution.** Statistics `f, g : S → ℕ` on a finite type have a symmetric
  joint distribution when `#{s | f s = j ∧ g s = k} = #{s | f s = k ∧ g s = j}` for all j and k.
- **Binary trees.** Labelled binary trees are Mathlib's `BinaryTree α` (`nil` and
  `node a l r`). The symmetric-order reading of `node a l r` is the reading of l, then a, then the
  reading of r.

## Layer 0: counting foundations

### 0.1 Convergence of sums and products of power series

Let R be a ring with the discrete topology and give `R⟦X⟧` the product topology
(`PowerSeries.WithPiTopology`). For `F : ℕ → R⟦X⟧`, prove that F is summable if and only if the
orders `(F j).order` tend to `⊤`. Let R moreover be commutative and let `G : ℕ → R⟦X⟧` have all
constant coefficients zero; prove that `j ↦ 1 + G j` is multipliable if and only if the orders of
the `G j` tend to `⊤`. The two sufficiency halves are Mathlib's; the targets are the converses,
which use that R is discrete: a summable family tends to zero, and the factors of a multipliable
family of units with constant coefficient one tend to one.

*Source:* EC1 Props 1.1.8, 1.1.9; Axiom `EnumerativeCombinatorics/PowerSeries/Basic.lean`.

*Needs:* Mathlib `PowerSeries.WithPiTopology.summable_of_tendsto_order_atTop_nhds_top`,
`PowerSeries.WithPiTopology.multipliable_one_add_of_tendsto_order_atTop_nhds_top`,
`PowerSeries.WithPiTopology.tendsto_iff_coeff_tendsto`, `Summable.tendsto_atTop_zero`.

**Checks.**

- Over ℤ, `F j = X^j` is summable and `F j = 1` is not.
- The discreteness is needed: over ℝ with its usual topology the family `F j = (1/2)^j • 1` is
  summable coefficientwise although every order is 0.
- The hypothesis on constant coefficients is needed for the product: with `G 0 = −1` every
  finite product containing the factor `1 + G 0 = 0` vanishes, so the family is multipliable
  whatever the other `G j` are.

### 0.2 Compositions and submultisets

Prove: for `n ≥ 1` and `k ≥ 1` the compositions of n with k parts (Mathlib `Composition n` with
`length = k`) number `C(n − 1, k − 1)`, and sending a composition `(a_1, …, a_k)` to
`{a_1, a_1 + a_2, …, a_1 + ⋯ + a_(k−1)}`, the interior of `Composition.boundaries`, is a bijection
onto the `(k − 1)`-element subsets of `{1, …, n − 1}`; the solutions `x : Fin k → ℕ` of
`x_0 + ⋯ + x_(k−1) ≤ n` number `C(n + k, k)`; a multiset M has exactly
`∏_(a ∈ M.toFinset) (Multiset.count a M + 1)` submultisets.

*Source:* EC1 §1.2; Axiom `EnumerativeCombinatorics/Counting/Composition.lean`,
`EnumerativeCombinatorics/Counting/Multiset.lean`.

*Needs:* Mathlib `Composition`, `Composition.boundaries`, `compositionAsSetEquiv`,
`Finset.card_finsuppAntidiag_nat_eq_choose`, `Multiset.powerset`.

**Checks.**

- `n = 4`, `k = 2`: the compositions `(1, 3)`, `(2, 2)`, `(3, 1)` give `C(3, 1) = 3` and the
  subsets `{1}`, `{2}`, `{3}`.
- The hypotheses are needed: no composition of 0 has one part, while `C(0 − 1, 1 − 1) = C(0, 0) = 1`
  with natural subtraction; and no composition of `n ≥ 1` has zero parts, while
  `C(n − 1, 0 − 1) = C(n − 1, 0) = 1`.
- `M = {0, 0, 1}` has the six submultisets `0, {0}, {0,0}, {1}, {0,1}, {0,0,1}`, and
  `(2 + 1)(1 + 1) = 6`.

### 0.3 Words with given content and lattice paths

For `M : Multiset α` with `Multiset.card M = n`, define the finite set of words of content M
(Conventions) and prove that it has `Multiset.countPerms M` elements. For a finite type S and
`a : ι → ℕ` over a finite type ι with `Σ a = #S`, prove that the maps `f : S → ι` with
`#(f⁻¹(i)) = a i` for every i number `Nat.multinomial univ a`, Stanley's description of the
multinomial coefficient as the number of assignments to categories, and that
`Nat.multinomial univ a = Π_i C(a_i + ⋯ + a_(last), a_i)` over any enumeration of ι.

A lattice path of length L in `ℤ^d` with steps in a set `T ⊆ ℤ^d` is a sequence
`p : Fin (L + 1) → (Fin d → ℤ)` with `p (i + 1) − p i ∈ T` for every `i < L`. Prove that for
`v : Fin d → ℕ` the lattice paths from 0 to v with steps the unit vectors `Pi.single i 1` all have
length `L = Σ_i v_i`, and that there are `Nat.multinomial univ v` of them: reading off the
direction of each step is a bijection onto the words of content `{i^(v_i)}`.

*Source:* EC1 (1.22)–(1.24), Prop 1.2.1; Axiom `EnumerativeCombinatorics/Counting/Multiset.lean`,
`EnumerativeCombinatorics/LatticePath/UnitStep.lean`.

*Needs:* Mathlib `Multiset.countPerms`, `Nat.multinomial`, `Nat.multinomial_spec`,
`Multiset.countPerms_filter_ne`, `Finset.card_powersetCard`.

**Checks.**

- Content `{0, 0, 1}`: the three words `0 0 1`, `0 1 0`, `1 0 0`.
- `v = (1, 1)`: two paths; `v = 0`: one path, of length 0.
- A word of content M exists only for `n = card M`: for `n ≠ card M` the set is empty.

## Layer 1: statistics of words and permutations

### 1.1 Descent statistics of words

Define, for a word `w : Fin n → α` on a linearly ordered type, `descentSet w`,
`descentSubset w` and `majorIndex w` as in the Conventions, and the standardization
`standardize w : Equiv.Perm (Fin n)`: the permutation sending a position j to the rank of the pair
`(w j, j)` in the lexicographic order, so that equal letters are ranked from left to right; it is
the inverse of Mathlib's stable sort `Tuple.sort w`.

Prove:

- `descentSet w ⊆ range (n − 1)` and `descentSubset w ⊆ Icc 1 (n − 1)`;
  `majorIndex w = Σ_(s ∈ descentSubset w) s ≤ C(n, 2)`;
- for `σ ∈ S_n`, `#(descentSet ⇑σ) = σ.descentCount` (Tau Ceti), and `descentSet` of the identity
  is empty;
- standardization: `standardize ⇑σ = σ` for `σ ∈ S_n`; `standardize w` depends only on the
  relative order of the letters (`standardize (f ∘ w) = standardize w` for strictly monotone f);
  `standardize w = σ` if and only if `w ∘ σ⁻¹` is monotone and `σ⁻¹` is stable for w (Mathlib's
  `Tuple.eq_sort_iff`); and `descentSet ⇑(standardize w) = descentSet w`;
- complement and reversal: for an injective word,
  `descentSet (toDual ∘ w) = range (n − 1) \ descentSet w` and
  `descentSet (w ∘ Fin.rev) = {n − 2 − j | j ∈ range (n − 1) \ descentSet w}`; hence
  `majorIndex (toDual ∘ w) = C(n, 2) − majorIndex w`;
- the descent sets of the words of a fixed content M are related to their standardizations:
  standardization is a bijection from the words of content M (0.3) onto the permutations σ with
  `descentSet ⇑σ⁻¹ ⊆ B_M`, where `B_M` is the set of positions `j` such that the `(j + 1)`-st and
  `(j + 2)`-nd smallest letters of M, counted with multiplicity, differ.

*Source:* EC1 §1.4 p. 38 and §1.7; Axiom `EnumerativeCombinatorics/Definitions.lean`.

*Needs:* Tau Ceti `Equiv.Perm.descentCount`; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`,
`IsStable`, `Fin.rev`, `OrderDual.toDual`; §0.3.

**Checks.**

- `w = 1 3 0 2` (Stanley's `2 4 1 3`): `descentSet w = {1}`, `descentSubset w = {2}`,
  `majorIndex w = 2`.
- The shift is pinned: `majorIndex (1 0) = 1`, not 0.
- `standardize (1 1 0) = 1 2 0`, with descent set `{1}` like `1 1 0`. Ranking equal letters from
  right to left would give `2 1 0`, with descent set `{0, 1}`.
- For words of content `{0, 0, 1}`, `B_M = {1}`, and the standardizations of `0 0 1`, `0 1 0`,
  `1 0 0` are `0 1 2`, `0 2 1`, `2 0 1`, whose inverses `0 1 2`, `0 2 1`, `1 2 0` are exactly the
  permutations with descent set inside `{1}`.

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
- `inv(⇑σ⁻¹) = inv(⇑σ)` and `inv(⇑σ) = (TauCeti.permCoxeterSystem n).length σ`;
- `Σ_(σ ∈ S_n) q^inv(⇑σ) = [n]_q!` for q in every commutative semiring;
- `inv(⇑(standardize w)) = inv(w)`; for an injective word, `inv(toDual ∘ w) = C(n, 2) − inv(w)`
  and `inv(w ∘ Fin.rev) = C(n, 2) − inv(w)`.

*Source:* EC1 §1.3 pp. 36–37, Prop 1.3.12, Cor 1.3.13, Prop 1.3.14; Axiom
`EnumerativeCombinatorics/Permutation/Inversion.lean`.

*Needs:* §1.1; Tau Ceti `Finset.inversions`, `Finset.inversions_univ`,
`Equiv.Perm.sum_inversions_inv`, `TauCeti.permCoxeterSystem_length_eq_card_inversion`,
`TauCeti.sum_pow_permCoxeterSystem_length`, `TauCeti.qFactorial`,
`Finset.card_univ_inversions_rev`.

**Checks.**

- `σ = 2 0 1` (Stanley's `3 1 2`): inversion table `(1, 1, 0)`, code `(2, 0, 0)`, `inv = 2`. The
  two differ, so the inverse in `inversionTable σ = lehmerCode ⇑σ⁻¹` matters.
- `T_3` has the 6 elements of `{0, 1, 2} × {0, 1} × {0}`.
- `Σ_(σ ∈ S_3) q^inv = 1 + 2q + 2q² + q³ = (1 + q)(1 + q + q²)`.
- For the word `1 1 0`, `inv = 2`; counting the pair of equal letters as an inversion would give
  3.

### 1.3 The Rothe diagram

For `σ ∈ S_n` define `rotheDiagram σ : Finset (Fin n × Fin n)` as the set of `(i, j)` with
`j < σ i` and `i < σ⁻¹ j`. Prove that row i has `lehmerCode ⇑σ i` elements and column j has
`inversionTable σ j` elements; that the transpose of the diagram of σ is the diagram of `σ⁻¹`;
that `#(rotheDiagram σ) = inv(⇑σ)`; and that `σ ↦ rotheDiagram σ` is injective.

*Source:* EC1 §1.5 pp. 49–50; Axiom `EnumerativeCombinatorics/Permutation/RotheDiagram.lean`.

*Needs:* §1.2.

**Checks.**

- `σ = 2 0 1`: the diagram is `{(0, 0), (0, 1)}`, with row counts `(2, 0, 0)` (the code) and
  column counts `(1, 1, 0)` (the inversion table).
- The identity has the empty diagram, and the reversal `Fin.revPerm` has the `C(n, 2)` cells
  `i + j < n − 1`.

### 1.4 Records, the fundamental bijection and excedances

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
- the sequences `a ∈ T_n` (1.2) with exactly k entries equal to 0 number `c(n, k)`;
- a letter of `⇑σ` sits at a record exactly when its inversion-table entry is 0, so the
  permutations with exactly k records number `c(n, k)`.

*Source:* EC1 Props 1.3.1, 1.3.10, Cor 1.3.11, and p. 40; Axiom
`EnumerativeCombinatorics/Permutation/FundamentalWord.lean`,
`EnumerativeCombinatorics/Permutation/CycleIndicator.lean`,
`EnumerativeCombinatorics/Permutation/StirlingFirst.lean`,
`EnumerativeCombinatorics/Permutation/EulerianNumber.lean`.

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.orbitCount`, `Equiv.Perm.orbitCount_eq_card_parts_partition`;
Mathlib `Nat.stirlingFirst`, `Nat.stirlingFirst_succ_succ`, `Equiv.Perm.cycleOf`.

**Checks.**

- `σ = 1 0 2`, with cycles `(1 0)(2)`: `σ̂ = 1 0 2`, records at positions 0 and 2, and σ has two
  cycles; `wexc(σ) = 2 = 3 − des(1 0 2)`.
- `n = 3`: the numbers of permutations with 1, 2, 3 records are `2, 3, 1 = c(3, ·)`.
- The swap of `Fin 2`: `σ̂ = 1 0`, one descent, and `wexc = 1` since `0 ≤ σ 0 = 1` and
  `1 > σ 1 = 0`.

### Examples

For `σ = 1 3 0 2`: descent set `{1}`, major index 2, inversions `(0, 2), (1, 2), (1, 3)`, code
`(1, 2, 0, 0)`, inversion table `(2, 0, 1, 0)`, records at positions 0 and 1, one cycle
`(3 2 0 1)`, `σ̂ = 3 2 0 1`, `exc(σ) = 2`, `wexc(σ) = 2 = 4 − des(3 2 0 1)`.

### Dependencies

Layer 0 (§0.3 for §1.1); Tau Ceti's inversions, descent count, Coxeter length, q-factorial and
number of cycles; Mathlib's stable sort and Stirling numbers.

## Layer 2: descent classes, excedances, the major index and compatible functions

### 2.1 Descent classes α_n(S) and β_n(S)

For `n : ℕ` and `S : Finset ℕ`, read as a set of positive integers, define
`alphaDescent n S = #{σ ∈ S_n | descentSubset ⇑σ ⊆ S}` and
`betaDescent n S = #{σ ∈ S_n | descentSubset ⇑σ = S}`, Stanley's `α_n(S)` and `β_n(S)`. For a
multiset M on a linearly ordered type with `card M = n`, define `α_M(S)` and `β_M(S)` in the same
way over the words of content M (0.3), and the multiset Eulerian polynomial
`Σ_w x^des(w)` over those words, in `ℕ[x]` (Stanley's `A_M(x)` is x times it).

Prove:

- `α_n(S) = Σ_(T ⊆ S) β_n(T)` and, in ℤ, `β_n(S) = Σ_(T ⊆ S) (−1)^#(S \ T) α_n(T)`, and the same
  for `α_M`, `β_M`;
- `α_n(S) = α_n(S ∩ Icc 1 (n − 1))`, and `β_n(S) = 0` unless `S ⊆ Icc 1 (n − 1)`;
- for a composition c of n with subset S (0.2), `α_n(S)` is the multinomial coefficient of the
  parts of c, `Multiset.multinomial (c.blocks : Multiset ℕ)`; for `S = {s_1 < ⋯ < s_k} ⊆ {1, …, n − 1}` and
  `s_0 = 0`, `s_(k+1) = n`, this is the statement in natural numbers
  `α_n(S) · Π_(i=0)^k (s_(i+1) − s_i)! = n!`, and `α_n(S) = Π_(i=0)^k C(s_(i+1), s_i)`;
- for `S ⊆ Icc 1 (n − 1)`: `β_n(S) = β_n(Icc 1 (n − 1) \ S)` (complement) and
  `β_n(S) = β_n({n − s | s ∈ S})` (reversal composed with complement);
- for a multiset M with `card M = n`, standardization (§1.1) carries the words of content M with
  descent subset S bijectively onto the permutations σ with `descentSubset ⇑σ = S` and
  `descentSet ⇑σ⁻¹ ⊆ B_M`; so `β_M(S)` counts these permutations, and the multiset Eulerian
  polynomial is `Σ x^des(⇑σ)` over the σ with `descentSet ⇑σ⁻¹ ⊆ B_M`. For M with distinct
  letters, `B_M = range (n − 1)` and `α_M`, `β_M` are `α_n`, `β_n`.

*Source:* EC1 §1.4 pp. 38–39 (1.31)–(1.34), Prop 1.4.1, and §1.7 p. 62; Axiom
`EnumerativeCombinatorics/Permutation/DescentSet.lean`,
`EnumerativeCombinatorics/Permutation/MultisetStatistics.lean`.

*Needs:* §1.1, §§0.2–0.3; SymbolicMethodAndCombinatorialClasses §1.1; Mathlib `Composition`,
`Multiset.multinomial`.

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
nontrivial A, so this identity determines F. Route for the first two: by 1.4,
`wexc(σ) = n − des(⇑σ̂)`, so the weak excedances are distributed as `n − des`, and by the symmetry
`A(n, k) = A(n, n − 1 − k)` this is the second statement; the first follows because conjugation by
`Fin.revPerm` is a bijection of `S_n` with `exc(Fin.revPerm * σ * Fin.revPerm) = n − wexc(σ)`.
Route for the third: multiplied by `N!`, the coefficient of `t^N` for `N ≥ 1` is the identity
`(x − 1) G_N = Σ_(j<N) C(N, j) (x − 1)^(N−j) G_j` in `ℤ[x]`. Worpitzky's identity
(ClassicalArithmeticCompletion 2.39(d)) together with `1/(1 − x)^(N+1) = Σ_k C(N + k, N) x^k` gives
`G_N(x) = (1 − x)^(N+1) Σ_(m ≥ 0) (m + 1)^N x^m` in `ℤ⟦x⟧`; substituting this for every `G_j`, the
binomial theorem turns both sides into `(1 − x)^(N+1) Σ_(m ≥ 0) m^N x^m`, up to the factor `x`
moved from the term `j = N`.

*Source:* EC1 Props 1.4.3, 1.4.5; Axiom `EnumerativeCombinatorics/Permutation/EulerianNumber.lean`.

*Needs:* §1.4; Tau Ceti `TauCeti.eulerianNumber`, `TauCeti.eulerianNumber_symm`,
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

The Foata step of a word `γ = c_1 ⋯ c_r` with distinct letters and a letter a not in γ is the
word `F(γ, a)` defined as follows. If `r ≥ 1` and `c_r > a`, cut γ after every letter greater
than a; otherwise cut it after every letter smaller than a. This writes γ as a concatenation of
nonempty compartments (the last one ending at `c_r`); replace each compartment `x_1 ⋯ x_s` by its
cyclic shift `x_s x_1 ⋯ x_(s−1)` and append a. The Foata map is `φ(w) = γ_n` for
`γ_0 = ∅` and `γ_k = F(γ_(k−1), w_k)`. Define it on lists with distinct letters, and on `S_n` as
the permutation whose word is φ of the word of σ. Define `imaj(σ) = maj(⇑σ⁻¹)`.

Prove:

- φ rearranges its argument, `inv(F(γ, a)) = inv(γ) + r` if `r ≥ 1` and `c_r > a`, and
  `inv(F(γ, a)) = inv(γ)` otherwise; the step is injective in γ;
- `maj(w) = inv(φ(w))` for every word with distinct letters;
- φ is a bijection of `S_n`, packaged as an `Equiv.Perm (Fin n) ≃ Equiv.Perm (Fin n)`, and
  `descentSet ⇑(φ σ)⁻¹ = descentSet ⇑σ⁻¹`;
- `Σ_(σ ∈ S_n) q^maj(⇑σ) = [n]_q!` for q in every commutative semiring;
- each of the pairs (maj, imaj), (inv, imaj) and (inv, maj) of statistics on `S_n` has a
  symmetric joint distribution.

*Source:* EC1 §1.4 pp. 41–44, Prop 1.4.6, Thm 1.4.8, Cor 1.4.9; Axiom
`EnumerativeCombinatorics/Permutation/MajorIndex.lean`.

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.qFactorial`; Mathlib `List.ofFn`, `List.Perm`.

**Checks.**

- `n = 3`: maj takes the values 0, 1, 2, 3 with multiplicities `1, 2, 2, 1`; for `n = 4` the
  multiplicities are `1, 3, 5, 6, 5, 3, 1`.
- `φ(2 0 3 1 4) = 2 3 0 1 4`: `maj(2 0 3 1 4) = 1 + 3 = 4 = inv(2 3 0 1 4)`, and both
  permutations have inverse descent set `{1}`.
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

A σ-compatible function is a P-partition of the chain `σ(0) < ⋯ < σ(n − 1)` in the reversed order
(SymmetricFunctions §5.2 treats general P); the statements here are the elementary cases
Stanley uses in Chapter 1, and Lemma 1.4.11 is the description of `Tuple.sort` above.

*Source:* EC1 Def 1.4.10, Lemma 1.4.11, (1.45)–(1.47), (1.50)–(1.51); Axiom
`EnumerativeCombinatorics/Permutation/CompatibleFunction.lean`.

*Needs:* §1.1; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`, `Nat.multichoose`,
`Sym.card_sym_eq_multichoose`, `PowerSeries.invOneSubPow`.

**Checks.**

- `n = m = 2`: of the four functions `Fin 2 → Fin 2`, three are compatible with the identity (`f 0 ≥
  f 1`) and one, `(0, 1)`, with the swap; `multichoose(2, 2) = 3` and `multichoose(1, 2) = 1`.
- The truncation is pinned: for `d ≥ 1` and `m ≤ des(⇑σ)` there is no compatible function and
  `multichoose(0, d) = 0`; at `d = 0` the empty function is compatible and `multichoose(x, 0) = 1`.
- `d = 0`: `(Σ_(m ≥ 1) x^m)(1 − x) = x`.

### Examples

`n = 3`: the descent classes `β_3(∅), β_3({1}), β_3({2}), β_3({1, 2}) = 1, 2, 2, 1`; the
excedance and descent distributions are both `1, 4, 1`, and so is the weak-excedance distribution
shifted by one; the major index and
the inversion number are both distributed as `1, 2, 2, 1`.

### Dependencies

Layer 1 and Layer 0; SymbolicMethodAndCombinatorialClasses §1.1 for §2.1; Tau Ceti's Eulerian
numbers and polynomials and q-factorials; Mathlib's stable sort, compositions, exponential series
and multichoose.

## Layer 3: trees and pattern avoidance

### 3.1 Increasing binary trees

For a list x with distinct letters define the binary tree `T(x) : BinaryTree α` by recursion on
the length: `T(∅) = nil`, and if m is the least letter of x and `x = u m v`, then
`T(x) = node m T(u) T(v)`. A labelled binary tree is increasing when every label is smaller than
the labels of its children; `I_n` is the set of increasing binary trees whose symmetric-order
reading is a list containing each element of `Fin n` exactly once. The child pattern of a label
a in a tree is the pair (a has a left child, a has a right child). With the sentinels `w(−1)` and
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

*Source:* EC1 §1.5 pp. 51–52, Prop 1.5.3; Axiom `EnumerativeCombinatorics/Permutation/IncreasingTree.lean`.

*Needs:* §1.1; ClassicalArithmeticCompletion §§2.4, 2.29; Tau Ceti `TauCeti.eulerianNumber`;
Mathlib `BinaryTree`.

**Checks.**

- `n = 3`: six trees; the complete trees on `Fin 3` are `T(1 0 2)` and `T(2 0 1)`, and `E_3 = 2`.
- The complete trees in `I_1, I_3, I_5, I_7` number `1, 2, 16, 272`.
- `T(1 3 0 2) = node 0 (node 1 nil (node 3 nil nil)) (node 2 nil nil)`: the vertex 1 has only a
  right child, and `des(1 3 0 2) = 1` matches the single vertex 0 with a left child.

### 3.2 Increasing trees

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

*Source:* EC1 §1.5 p. 53, Prop 1.5.5; Axiom `EnumerativeCombinatorics/Permutation/IncreasingTree.lean`.

*Needs:* §1.1, §1.4; Tau Ceti `TauCeti.eulerianNumber`; Mathlib `Nat.stirlingFirst`.

**Checks.**

- `n = 3`: by number of endpoints 1, 2, 3 the trees number `1, 4, 1`; by number of children of the
  root 1, 2, 3 they number `2, 3, 1 = c(3, ·)`.
- `n ≥ 1` is needed for endpoints: `P_0` has one tree, with no endpoint, while `A(0, 0) = 1` would
  ask for one endpoint.

### 3.3 Pattern avoidance through Dyck paths and Rothe diagrams

Pattern containment is SymbolicMethodAndCombinatorialClasses' `Equiv.Perm.ContainsPattern`. For
`σ ∈ S_n` let `m_0 = 0` and `m_i = 1 + max(σ 0, …, σ (i − 1))` for `1 ≤ i ≤ n`, and let `L_σ` be the
list of steps `U^(m_1 − m_0) D U^(m_2 − m_1) D ⋯ U^(m_n − m_(n−1)) D`. Let `Λ_n` be the set of
antitone `λ : Fin n → ℕ` with `λ i ≤ n − 1 − i`, and `|λ| = Σ_i λ i`. Prove:

- `L_σ` is a Dyck word of semilength n (Mathlib `DyckWord`), and `σ ↦ L_σ` is a bijection from
  the permutations avoiding `2 1 0` onto the Dyck words of semilength n; σ avoids `2 1 0` exactly
  when it has no three positions `i < j < k` with `σ i > σ j > σ k`;
- σ avoids `0 2 1` (Stanley's 132) exactly when its Rothe diagram (1.3) is
  `{(i, j) | j < λ i}` for an antitone λ; then `λ ∈ Λ_n`, λ is the code of σ, and the code is a
  bijection from the `0 2 1`-avoiding permutations onto `Λ_n`;
- `#Λ_n = C_n` (Mathlib `catalan n`), and the permutations avoiding `2 1 0` number `C_n`;
- `Σ q^inv(⇑σ)` over the `0 2 1`-avoiding `σ ∈ S_n` equals `Σ_(λ ∈ Λ_n) q^|λ|` in `ℤ[q]`.

*Source:* EC1 §1.5 pp. 48–51, (1.52), Prop 1.5.1; Axiom
`EnumerativeCombinatorics/Permutation/PatternAvoidance.lean`.

*Needs:* §§1.2–1.3; SymbolicMethodAndCombinatorialClasses §6.2; Mathlib `DyckWord`,
`DyckWord.semilength`, `catalan`.

**Checks.**

- `n = 3`: the `0 2 1`-avoiders `0 1 2`, `1 0 2`, `1 2 0`, `2 0 1`, `2 1 0` have
  `inv = 0, 1, 2, 2, 3`, and `Λ_3 = {000, 100, 110, 200, 210}` has sizes `0, 1, 2, 2, 3`: both
  sides are `1 + q + 2q² + q³`.
- `σ = 1 0 2`: `L_σ = U U D D U D`.
- Rothe diagrams are not Young-diagram shaped in general: `0 2 1` has the diagram `{(1, 1)}`.

### Examples

`σ = 2 0 1` gives the tree `node 0 (node 2 nil nil) (node 1 nil nil)`, the increasing tree with
parent function `(0, 1, 0)` read on the vertices `1, 2, 3`, the Dyck word `U U U D D D`, and the
Rothe diagram `{(0, 0), (0, 1)}`, the shape `(2, 0, 0) ∈ Λ_3`.

### Dependencies

Layers 1 and 2; ClassicalArithmeticCompletion §§2.4, 2.29 for §3.1;
SymbolicMethodAndCombinatorialClasses §6.2 for §3.3; Mathlib's binary trees, Dyck words and
Catalan numbers.

## Layer 4: alternating permutations and the cd-index of the symmetric group

### 4.1 Periodic descent sets, (1,2)-trees and flips

Prove, for every `k ≥ 1` and every commutative ℚ-algebra A, in `A⟦x⟧`:

`(Σ_n β_(kn)({k, 2k, 3k, …} ∩ [kn − 1]) x^(kn)/(kn)!) · (Σ_n (−1)^n x^(kn)/(kn)!) = 1`.

For `n ≥ 1`, an increasing (1,2)-tree on n vertices is a parent function in `P_(n−1)` (3.2) in
which every vertex has at most two children; `f(n)` is their number. Prove
`2 f(n + 1) = 2 f(n) + Σ_(k=1)^(n−1) C(n, k) f(k) f(n − k)` for `n ≥ 1`, and `f(n) = E_n`.

The flip of a labelled binary tree at a label a exchanges the left and right subtrees of the vertex
labelled a. Two trees of `I_n` are flip equivalent when one is obtained from the other by a finite
sequence of flips. Prove that forgetting the left–right distinction induces a bijection from the
flip-equivalence classes of `I_n` onto the increasing (1,2)-trees on n vertices, so that for
`n ≥ 1` there are `E_n` classes.

*Source:* EC1 §1.6.1 pp. 55–57, (1.59), Prop 1.6.2; Axiom
`EnumerativeCombinatorics/Permutation/EulerNumber.lean`,
`EnumerativeCombinatorics/Permutation/FlipEquivalence.lean`.

*Needs:* §2.1, §§3.1–3.2; ClassicalArithmeticCompletion §§2.4, 2.29, 2.30.

**Checks.**

- `k = 1`: the identity is `e^x · e^(−x) = 1`, that is, `β_n({1, …, n − 1}) = 1`.
- `k = 2`: `β_(2n)({2, 4, …})` is the number of reverse alternating permutations of `Fin (2n)`,
  `1, 1, 5, 61` for `n = 0, …, 3`, and the series is `sec x` (ClassicalArithmeticCompletion 2.30).
- `k = 3`, `n = 2`: `β_6({3}) = C(6, 3) − 1 = 19`, the coefficient of `x^6/6!` in
  `(1 − x³/3! + x⁶/6! − ⋯)^(−1)`.
- `f(1), …, f(6) = 1, 1, 2, 5, 16, 61`, and so are the numbers of flip classes.

### 4.2 Min-max trees and the cd-index of S_n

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
  the only polynomial with this property, and it is a sum of `E_n` cd-words, so its coefficients
  are natural numbers summing to `E_n`;
- with `ω(S) = {q ∈ [n − 2] | exactly one of q, q + 1 lies in S}` for `S ⊆ [n − 1]`:
  `β_n(S)` is the number of alternating σ such that the zero-indexed positions `i` whose vertex in
  `M(⇑σ)` has two children, read as elements of `[n − 2]`, all lie in `ω(S)`; if `ω(S) ⊊ ω(T)` then `β_n(S) < β_n(T)`; and
  `β_n(S) ≤ E_n`, with equality exactly when S is `{1, 3, 5, …} ∩ [n − 1]` or
  `{2, 4, 6, …} ∩ [n − 1]`.

*Source:* EC1 §1.6.2 pp. 57–61, Thm 1.6.3, Prop 1.6.4, Cor 1.6.5; Axiom
`EnumerativeCombinatorics/Permutation/CDIndex/`.

*Needs:* §1.1, §2.1, §3.1; EulerianPosetsAndCdIndex §3.2; ClassicalArithmeticCompletion §§2.4,
2.29; Mathlib `FreeAlgebra`, `FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`.

**Checks.**

- `Φ_3 = c² + d` and `Φ_4 = c³ + 2cd + 2dc`, the cd-indices of the boolean algebras `B_3`, `B_4`
  in EulerianPosetsAndCdIndex 3.1, with coefficient sums `2 = E_3` and `5 = E_4`.
- `n = 4`: `β_4` takes the values `1, 3, 5, 3, 3, 5, 3, 1` on `∅, {1}, {2}, {3}, {1,2}, {1,3},
  {2,3}, {1,2,3}`; `ω(∅) = ∅ ⊊ ω({1}) = {1} ⊊ ω({2}) = {1, 2}` and `1 < 3 < 5`; the maximum
  `5 = E_4` is reached at `{2}` and `{1, 3}`.
- `n = 3`: `Ψ_3 = aa + 2ab + 2ba + bb = θ(c² + d)`.

### Dependencies

§2.1 and Layer 3; ClassicalArithmeticCompletion §§2.4, 2.29, 2.30; EulerianPosetsAndCdIndex §3.2;
Mathlib's free algebras.

## Layer 5: q-multinomial coefficients and partitions

### 5.1 q-multinomial coefficients and inversions of multiset words

For q in a semiring R define `List.qMultinomial q : List ℕ → R` by `qMultinomial q [] = 1` and
`qMultinomial q (a :: l) = [a + l.sum  a]_q · qMultinomial q l`; define
`Multiset.qMultinomial q m` as `List.qMultinomial q` of the sorted list `m.sort (· ≤ ·)`, and
`Finsupp.qMultinomial q f = Multiset.qMultinomial q (f.support.val.map f)` for `f : α →₀ ℕ`.
Prove:

- `List.qMultinomial q` is invariant under permutation of the list, by the exchange law
  `[a + b + c  a]_q [b + c  b]_q = [a + b + c  b]_q [a + c  a]_q` of Gaussian binomials; hence
  `Multiset.qMultinomial q ↑l = List.qMultinomial q l` and
  `Multiset.qMultinomial q (a ::ₘ m) = [a + m.sum  a]_q · Multiset.qMultinomial q m`, the recursion
  by which Mathlib defines `Multiset.multinomial`;
- `[m.sum]_q! = qMultinomial q m · Π_(a ∈ m) [a]_q!` over a commutative semiring;
- `qMultinomial 1 m = Multiset.multinomial m`, `qMultinomial q {a, b} = [a + b  a]_q`,
  `qMultinomial q (0 ::ₘ m) = qMultinomial q m`, and `qMultinomial q` is compatible with ring
  homomorphisms;
- for a multiset M on a linearly ordered type with `card M = n` and q in a commutative semiring,
  `Σ q^inv(w)` over the words of content M (0.3) is `Finsupp.qMultinomial q M.toFinsupp`;
- in particular the words with j letters 0 and k letters 1 have
  `Σ q^inv(w) = [j + k  j]_q`, which is Tau Ceti's `TauCeti.gaussianBinomial_eq_sum_powersetCard`
  after recording the positions of the letters 0, and the words of content `{0, …, n − 1}` give
  `[n]_q!` (1.2).

Route: split off the first letter class (Stanley's (1.69)): a word of content M is a word in the
smallest letter and "the rest", with inversions between the two kinds, together with a word of the
remaining content, and inversions add.

*Source:* EC1 §1.7 pp. 62–64, (1.66)–(1.70), Prop 1.7.1; Axiom
`EnumerativeCombinatorics/Partition/QBinomial.lean`.

*Needs:* §0.3, §1.2; Tau Ceti `TauCeti.gaussianBinomial`, `TauCeti.gaussianBinomial_succ_succ`,
`TauCeti.gaussianBinomial_symm`, `TauCeti.gaussianBinomial_one`, `TauCeti.qFactorial`,
`TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`,
`TauCeti.gaussianBinomial_eq_sum_powersetCard`; Mathlib `Multiset.multinomial`,
`Multiset.countPerms`.

**Checks.**

- Content `{0, 0, 1, 1}`: `Σ q^inv = 1 + q + 2q² + q³ + q⁴ = [4 2]_q`; content `{0, 0, 1, 2}`:
  `1 + 2q + 3q² + 3q³ + 2q⁴ + q⁵ = [4 2]_q [2 1]_q`.
- Weak inversions do not work: counting pairs `i < j` with `w j ≤ w i` gives `q` for the single word
  `0 0`, not `qMultinomial q {2} = 1`.
- `q = 1` gives `Multiset.countPerms M`, the count of 0.3.

### 5.2 Partition counts

Prove, for all j, k, n:

- `p_(k+1)(n + 1) = p_k(n) + p_(k+1)(n − k)` with natural subtraction, and
  `p(j + 1, k + 1, n) = p(j + 1, k, n) + [n ≥ k + 1] p(j, k + 1, n − k − 1)`;
- the partitions with at most k parts, each at most j, correspond to the words with j letters 0
  and k letters 1, a partition of size m to a word with m inversions (the boundary path of the
  diagram in the `k × j` box), so `p(j, k, m) = #{w | inv(w) = m}` over those words;
- `Σ_(i ≥ 1) (i − 1) λ_i = Σ_(i ≥ 1) C(λ'_i, 2)` for every partition λ, both sides being the sum of
  the row indices of the cells of its diagram;
- the partitions of `m + C(k + 1, 2)` into k distinct parts correspond to the partitions of m into
  at most k parts (subtract `k, k − 1, …, 1` from the parts);
- `(Σ_n p_k(n) q^n) Π_(i=1)^k (1 − q^i) = q^k` in `ℤ⟦q⟧`;
- Euler's recurrence: for `n ≥ 1`, in ℤ,
  `p(n) = Σ_(k ≥ 1) (−1)^(k+1) (p(n − k(3k − 1)/2) + p(n − k(3k + 1)/2))`, where `p(m) = 0` for
  `m < 0`.

*Source:* EC1 §1.7 pp. 65–67 and §1.8, Prop 1.8.3, (1.91); Axiom
`EnumerativeCombinatorics/Partition/Basic.lean`, `EnumerativeCombinatorics/Partition/Restricted.lean`,
`EnumerativeCombinatorics/Partition/Pentagonal.lean`.

*Needs:* §5.1; Tau Ceti `Nat.Partition.boundedPartGenFun_eq_invOfUnit_qPochhammer`; Mathlib
`Nat.Partition`, `Nat.Partition.conjugate`, `YoungDiagram`,
`PowerSeries.WithPiTopology.hasProd_one_sub_X_pow`, `Nat.Partition.hasProd_genFun`, `pentagonal`.

**Checks.**

- `p_2(5) = 2` (`4 + 1`, `3 + 2`) and `p_3(6) = p_2(5) + p_3(3) = 2 + 1 = 3`.
- `λ = (3, 1)`, `λ′ = (2, 1, 1)`: `0·3 + 1·1 = 1 = C(2, 2) + C(1, 2) + C(1, 2)`.
- `p(5) = p(4) + p(3) − p(0) = 5 + 3 − 1 = 7`.
- `p(2, 2, ·) = 1, 1, 2, 1, 1`, the inversion distribution of the six words with two 0s and two 1s.

### 5.3 Partition generating functions

Prove, for every commutative ring R and `a ∈ R`, writing `(y; q)_k = Π_(i<k) (1 − y q^i)` (Tau
Ceti's `TauCeti.qPochhammer y q k`) and taking inverses of power series with constant coefficient
1, the identities in `R⟦q⟧`, each coefficient being a finite sum:

- `Σ_λ a^ℓ(λ) q^|λ| = Σ_(k ≥ 0) a^k q^k / (q; q)_k`;
- `Σ_λ a^ℓ(λ) q^|λ| = Σ_(k ≥ 0) a^k q^(k²) / ((q; q)_k (a q; q)_k)`, the term k counting the
  partitions with Durfee square of side k;
- `Σ_(λ with distinct parts) a^ℓ(λ) q^|λ| = Σ_(k ≥ 0) a^k q^(k(k+1)/2) / (q; q)_k`;

where the left sides are Tau Ceti's `Nat.Partition.partCountGenFun a` and
`Nat.Partition.distinctPartGenFun a`. For subsets `S_i ⊆ ℕ` (`i ≥ 1`), prove over a commutative
ring R with the discrete topology, in `MvPowerSeries ℕ R` with the product topology (the variable
`X i` standing for the part size `i + 1`), that `Π_i Σ_(j ∈ S_(i+1)) (X i)^j` converges to the series
whose coefficient at a finitely supported `c : ℕ →₀ ℕ` is 1 if `c i ∈ S_(i+1)` for every i and 0
otherwise, that is, to the sum over the partitions whose multiplicity of each part size i lies in
`S_i` of `Π_i (X (i − 1))^(m_i(λ))`.

*Source:* EC1 Prop 1.8.1, Prop 1.8.6; Axiom `EnumerativeCombinatorics/Partition/Restricted.lean`,
`EnumerativeCombinatorics/Partition/DurfeeSquare.lean`,
`EnumerativeCombinatorics/Partition/QExponential.lean`.

*Needs:* §5.2; Tau Ceti `Nat.Partition.partCountGenFun`, `Nat.Partition.distinctPartGenFun`,
`Nat.Partition.partCountGenFun_eq_invOfUnit_formalQPochhammerTail`,
`Nat.Partition.distinctPartGenFun_eq_formalQPochhammerTail`,
`Nat.Partition.boundedPartGenFun_eq_invOfUnit_qPochhammer`, `TauCeti.qPochhammer`,
`TauCeti.sigmaPartitionEquivFinsupp`; Mathlib `Nat.Partition.genFun`,
`MvPowerSeries.WithPiTopology.multipliable_one_add_of_tendsto_order_atTop_nhds_top`.

**Checks.**

- `a = 1` in the first identity, coefficient of `q^4`: `p(4) = 5 = 1 + 2 + 1 + 1`, the partitions of
  4 with 1, 2, 3, 4 parts (the term k counts the partitions with exactly k parts).
- The coefficient of `q^4` in the third identity is `a + a²` (the partitions `4` and `3 + 1`).
- Taking `S_i = {0, 1}` for every i in the multivariate identity and then every variable equal to
  `q^(i+1)` gives Euler's product `Π (1 + q^i)`, Mathlib's generating function of partitions into
  distinct parts (Stanley's Cor 1.8.2).

### Examples

The `2 × 2` box: the six words with two 0s and two 1s, the six partitions `∅, 1, 2, 11, 21, 22`,
and `[4 2]_q = 1 + q + 2q² + q³ + q⁴`, read three ways.

### Dependencies

Layers 0 and 1; Tau Ceti's Gaussian binomials, q-factorials, q-Pochhammer symbols and weighted
partition series; Mathlib's partitions, multinomials and pentagonal number theorem.

## Layer 6: the twelvefold way and finite differences

### 6.1 Orbits of functions between finite sets

Let N and X be finite types with n and x elements. The group `(Equiv.Perm N)ᵈᵐᵃ` acts on `N → X`
by precomposition (Mathlib's `DomMulAct` action), `Equiv.Perm X` by postcomposition, and the
product `(Equiv.Perm N)ᵈᵐᵃ × Equiv.Perm X` by `(u, v) • f = v • (u • f)`; define this third action.
Being injective and being surjective are invariant under all three. Prove:

- orbit descriptions: f and g lie in one orbit of `Perm N` exactly when they have the same
  multiset of values, `#f⁻¹(b) = #g⁻¹(b)` for every b; in one orbit of `Perm X` exactly when they
  have the same fibres, `f a = f a' ↔ g a = g a'`; in one orbit of the product exactly when the
  multisets of fibre sizes `{#f⁻¹(b) | b ∈ X}` agree;
- the twelvefold way (entries 4–12; entries 1–3 are Mathlib's `Fintype.card_fun`,
  `Fintype.card_embedding_eq` and StirlingLahAndBellNumbers 3.2): the numbers of orbits of all,
  injective and surjective maps are `multichoose(x, n)`, `C(x, n)` and, for `x ≤ n`,
  `multichoose(x, n − x)` (0 for `x > n`) under `Perm N`; `S(n, 0) + ⋯ + S(n, x)`, `[n ≤ x]` and
  `S(n, x)` under `Perm X`; `p_0(n) + ⋯ + p_x(n)`, `[n ≤ x]` and `p_x(n)` under the product;
- `S(n, n − 2) = C(n, 3) + 3 C(n, 4)` for `n ≥ 2`.

*Source:* EC1 §1.9 pp. 79–83, Twelvefold Way entries 4–12; Axiom
`EnumerativeCombinatorics/Counting/TwelvefoldWay.lean`,
`EnumerativeCombinatorics/Counting/SetPartition.lean`.

*Needs:* §5.2; ExponentialFormulaAndLabelledStructures §2.1; Mathlib `DomMulAct`,
`MulAction.orbitRel`, `Sym.card_sym_eq_multichoose`, `Finset.card_powersetCard`,
`Nat.stirlingSecond`, `Nat.Partition`.

**Checks.**

- `n = 3`, `x = 2`: entries 4–12 are `4, 0, 2, 4, 0, 3, 2, 0, 1`.
- `n = x = 0`: there is one function, the empty one, which is injective and surjective, and every
  entry is 1.
- Entry 6 needs the case split: `multichoose(x, n − x)` with natural subtraction is
  `multichoose(2, 0) = 1` at `n = 1`, `x = 2`, but no map from one point onto two is surjective.
- `S(4, 2) = 7 = C(4, 3) + 3 C(4, 4)`.

### 6.2 Finite differences on the integers

For an additive commutative group G and `f : ℤ → G`, let `Δ` be Mathlib's `fwdDiff 1`. Prove that
`Δ^(d+1) f = 0` exactly when `Δ^d f` is constant; that `Δ_n Ring.choose n (k + 1) = Ring.choose n k`
on ℤ; and, for a field K of characteristic 0 and `f : ℤ → K`, that `f` agrees on ℤ with a
polynomial of degree at most d exactly when `Δ^(d+1) f = 0`.

*Source:* EC1 Prop 1.9.2(a); Axiom `EnumerativeCombinatorics/Counting/FiniteDifference.lean`.

*Needs:* SymbolicMethodAndCombinatorialClasses §2.3; Mathlib `fwdDiff`, `fwdDiff_iter_eq_sum_shift`,
`shift_eq_sum_fwdDiff_iter`, `Ring.choose`, `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`,
`Polynomial.eq_of_infinite_eval_eq`.

**Checks.**

- `f(n) = n²` on ℤ: `Δf(n) = 2n + 1`, `Δ²f = 2`, `Δ³f = 0`.
- `f(n) = 2^n` restricted to `n ≥ 0` and `0` for `n < 0` has `Δ^(d+1) f ≠ 0` for every d.
- `f(n) = Ring.choose n 2 = n(n − 1)/2` is integer-valued on ℤ, with `f(−1) = 1`.

### Dependencies

Layer 5 (§5.2 for `p_k(n)`); ExponentialFormulaAndLabelledStructures §2.1;
SymbolicMethodAndCombinatorialClasses §2.3; Mathlib's group actions, multichoose, Stirling numbers
and forward differences.

## Downstream consumers

- RiffleShufflesAndFiniteFieldPolynomials §1.1 takes `descentSet` and `standardize` from §1.1.
- The P-partition, rank-selection and quasisymmetric-function material of Stanley's Chapters 3
  and 7 (PPartitionsAndBinomialPosets, SymmetricFunctions Layer 5) reads descent sets, major
  indices and inversions of words and permutations from §§1.1–1.2, descent classes `β_n(S)`,
  `β_M(S)` from §2.1, and q-multinomial coefficients from §5.1.

## Scope and ownership

Owned here: compositions, submultisets, words of given content and unit-step lattice paths with
their counts, and the necessity halves of the convergence criteria for sums and products of power
series (Layer 0); the descent set, descent subset, major index and standardization of words, the
code, inversion table, Rothe diagram, records, excedances and the fundamental bijection (Layer 1);
descent classes of permutations and of multiset words, the multiset Eulerian polynomial, the
excedance form of the Eulerian distribution, the exponential generating function of the Eulerian
polynomials, Foata's bijection with its consequences, and compatible functions (Layer 2);
increasing binary trees, increasing trees and the Dyck-path and Rothe-diagram treatments of
`2 1 0`- and `0 2 1`-avoiding permutations (Layer 3); periodic descent sets, (1,2)-trees, flips,
min-max trees and the cd-index of `S_n` (Layer 4); q-multinomial coefficients with Stanley's
Proposition 1.7.1, partition counts in a box and the partition generating functions of Stanley's
§1.8 not listed below (Layer 5); the twelvefold way through group orbits and finite differences on
ℤ (Layer 6).

Taken from elsewhere, not restated:
- Mathlib: formal power series, exponential, substitution and the sufficiency halves of 0.1;
  binomial, multinomial and multichoose numbers with Stanley's (1.16)–(1.24) and the multinomial
  theorem; the number of compositions; the cycle-type count of Proposition 1.3.2
  (`Equiv.Perm.card_of_cycleType`); conjugate partitions, Euler's theorem that distinct and odd
  parts are equinumerous (Proposition 1.8.5), the generating function of `p(n)` and the
  pentagonal number theorem (Proposition 1.8.7); entries 1 and 2 of the twelvefold way;
  `fwdDiff` with (1.97)–(1.99).
- Tau Ceti: inversions of a map, the Coxeter length of `S_n` with `Σ q^ℓ = [n]_q!`, the number of
  cycles, Eulerian numbers and polynomials, q-factorials, Gaussian binomial coefficients with the
  q-binomial theorem and the count of subspaces of a finite vector space (Proposition 1.7.2),
  the bounded and weighted partition series (Stanley's (1.76), (1.84)), and the q-exponential
  series (Stanley's (1.85) and the finite q-exponential).
- ClassicalArithmeticCompletion: the Eulerian identities of 2.39, the Euler numbers 2.4 with
  André's theorem 2.29 and the series `sec x + tan x` 2.30 (Proposition 1.6.1, (1.53)–(1.55)), the
  Gregory–Newton expansion 3.38 and integer-valued polynomials 3.43 and 3.57 (Proposition 1.9.2(b),
  Corollary 1.9.3).
- StirlingLahAndBellNumbers: `c(n, k)` as a count of permutations by cycles with Lemma 1.3.6 (3.1),
  Proposition 1.3.7 (1.2 and 3.1), `S(n, 2)` (2.2), surjections and entry 3 (3.2), orthogonality and
  Stirling inversion (Proposition 1.9.1, 1.4), the ordinary generating function of `S(n, k)` (4.3),
  and, as prose corollaries there, Proposition 1.4.4 (4.5) and Proposition 1.9.2(c) (3.2).
- ExponentialFormulaAndLabelledStructures: exponential generating functions, set partitions
  counted by `S(n, k)` and the Bell numbers (2.1), their generating functions (2.2), and the cycle
  indicator of `S_n` (Stanley's Theorem 1.3.3) with permutations weighted by cycle type (2.4).
- SymbolicMethodAndCombinatorialClasses: subset inversion (1.1), products of exponential
  generating functions (1.2), the polynomial criterion on ℕ (2.3), pattern containment and the
  Catalan count of each pattern of length 3 (6.2).
- FormalLagrangeInversion: formal powers `(1 + F)^λ` and Stanley's Example 1.1.11 (§§1.1–1.2, 2.2).
- PeckOrdersAndGaussianUnimodality 4.2: the coefficients of `[j + k  j]_q` count partitions in a
  box (Proposition 1.7.3); 5.2 gives the word form.
- PartitionFunctionAsymptotics: the Durfee square (2.1) and self-conjugate partitions with
  Proposition 1.8.4 (2.3).
- EulerianPosetsAndCdIndex: existence and uniqueness of the cd-index of an Eulerian poset (3.1,
  3.2); 4.2 proves the existence for `S_n` directly and uses 3.2 for uniqueness.
- RiffleShufflesAndFiniteFieldPolynomials: the generating polynomial of a standardization class
  and the riffle shuffle; SymmetricFunctions §5.2: P-partitions of general posets.

Neighbouring roadmaps: SieveMethodsAndRookTheory §1.4 owns the determinant formulas for `β_n(S)`
and their q-analogues and the identity
`Σ_(descentSubset ⇑σ ⊆ S) q^inv(⇑σ) = [n; s_1 − s_0, …, s_(k+1) − s_k]_q` (Stanley (2.16), (2.17),
(2.20), (2.21)), built on §§1.1, 1.2, 2.1 and 5.1 here, and also owns unimodal sequences;
MatricesOverFiniteFields owns Stanley's §1.10 (counting subspaces, flags and matrices over finite
fields, the q-analogues of permutations);
PPartitionsAndBinomialPosets owns the identification of `β_n(S)` with the flag h-vector of the
boolean algebra (Stanley §3.13) and the P-partition theory of §3.15.

Outside this roadmap: the book's exercises; MacMahon's equidistribution of maj and inv on words
with repeated letters; Schubert polynomials built on the code.

## Exact supplier contracts

### From Mathlib

- **Power series.** `PowerSeries`, `PowerSeries.order`, `PowerSeries.WithPiTopology` with
  `summable_of_tendsto_order_atTop_nhds_top`, `multipliable_one_add_of_tendsto_order_atTop_nhds_top`,
  `tendsto_iff_coeff_tendsto`, `hasProd_one_sub_X_pow` (`RingTheory/PowerSeries/PiTopology.lean`,
  `Combinatorics/Enumerative/Pentagonal/PowerSeries.lean`); `PowerSeries.exp`,
  `PowerSeries.rescale`, `PowerSeries.invOneSubPow`; `MvPowerSeries.WithPiTopology`.
- **Counting.** `Composition`, `Composition.boundaries`, `compositionAsSetEquiv`
  (`Combinatorics/Enumerative/Composition.lean`); `Nat.multinomial`, `Multiset.multinomial`,
  `Multiset.countPerms`, `Finsupp.multinomial` (`Data/Nat/Choose/Multinomial.lean`);
  `Nat.multichoose`, `Sym.card_sym_eq_multichoose`; `Finset.card_finsuppAntidiag_nat_eq_choose`;
  `Nat.stirlingFirst`, `Nat.stirlingSecond` (`Combinatorics/Enumerative/Stirling.lean`); `catalan`,
  `DyckWord`; `Fintype.card_fun`, `Fintype.card_embedding_eq`.
- **Permutations and words.** `Equiv.Perm`, `Fin.revPerm`, `Tuple.sort`, `Tuple.eq_sort_iff`,
  `IsStable` (`Data/Fin/Tuple/Sort.lean`); `Equiv.Perm.cycleOf`, `Equiv.Perm.card_of_cycleType`;
  `BinaryTree` (`Data/Tree/Basic.lean`).
- **Partitions.** `Nat.Partition`, `Nat.Partition.conjugate`, `Nat.Partition.genFun`,
  `Nat.Partition.hasProd_genFun`, `Nat.Partition.card_odds_eq_card_distincts`, `pentagonal`,
  `YoungDiagram`.
- **Actions and algebra.** `DomMulAct`, `MulAction.orbitRel`, `FreeAlgebra`, `FreeAlgebra.lift`,
  `FreeAlgebra.basisFreeMonoid`, `fwdDiff`, `fwdDiff_iter_eq_sum_shift`, `shift_eq_sum_fwdDiff_iter`,
  `Ring.choose`.

### From Tau Ceti

- **Inversions** (`TauCeti/Data/Finset/Inversions.lean`): `Finset.inversions`,
  `Finset.inversions_univ`, `Finset.card_univ_inversions_rev`, `Equiv.Perm.sum_inversions_inv`.
- **Coxeter length** (`TauCeti/GroupTheory/Perm/Coxeter.lean`, `Poincare.lean`):
  `TauCeti.permCoxeterSystem`, `TauCeti.permCoxeterSystem_length_eq_card_inversion`,
  `TauCeti.sum_pow_permCoxeterSystem_length`.
- **Cycles** (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`): `TauCeti.orbitCount`,
  `Equiv.Perm.orbitCount_eq_card_parts_partition`.
- **Eulerian numbers** (`TauCeti/Combinatorics/Enumerative/Eulerian.lean`,
  `TauCeti/RingTheory/Polynomial/Eulerian.lean`): `Equiv.Perm.descentCount`,
  `TauCeti.eulerianNumber`, `TauCeti.eulerianNumber_symm`, `TauCeti.eulerianNumber_succ_succ`,
  `TauCeti.eulerianPolynomial`, `TauCeti.coeff_eulerianPolynomial`.
- **q-analogues** (`TauCeti/Algebra/Ring/QPochhammer/Basic.lean`,
  `TauCeti/RingTheory/Polynomial/GaussianBinomial/`): `TauCeti.qFactorial`, `TauCeti.qPochhammer`,
  `TauCeti.gaussianBinomial`, `TauCeti.gaussianBinomial_succ_succ`, `TauCeti.gaussianBinomial_symm`,
  `TauCeti.gaussianBinomial_one`, `TauCeti.gaussianBinomial_mul_qPochhammer_mul_qPochhammer`,
  `TauCeti.gaussianBinomial_eq_sum_powersetCard`.
- **Partition series** (`TauCeti/Combinatorics/Enumerative/Partition/`):
  `Nat.Partition.boundedPartGenFun_eq_invOfUnit_qPochhammer`, `Nat.Partition.partCountGenFun`,
  `Nat.Partition.distinctPartGenFun`, `Nat.Partition.partCountGenFun_eq_invOfUnit_formalQPochhammerTail`,
  `Nat.Partition.distinctPartGenFun_eq_formalQPochhammerTail`, `TauCeti.sigmaPartitionEquivFinsupp`.

### From TauCetiRoadmap.ClassicalArithmeticCompletion

Section 2.4 supplies the zigzag numbers `E_n` and 2.29 the theorem that `E_n` counts the
alternating and the reverse alternating permutations of `Fin n`; 2.30 supplies
`Σ E_n x^n/n! = sec x + tan x` over every ℚ-algebra.

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

Section 1.1 supplies subset inversion (`Finset.sum_subset_eq_iff`); 2.3 supplies the polynomial
criterion for `f : ℕ → K`; 6.2 supplies `Equiv.Perm.ContainsPattern`.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

Section 3.2 supplies the injectivity of the substitution `c ↦ a + b`, `d ↦ ab + ba` on
`FreeAlgebra ℚ (Fin 2)`, and the Conventions fix the letters and the words `u_S`.

### From TauCetiRoadmap.ExponentialFormulaAndLabelledStructures

Section 2.1 supplies that `S(n, k)` counts the partitions of an n-element set into k blocks.

## Provenance

The following map from sections to the files of the Axiom formalization is a reading aid only;
Axiom's definitions are not prescriptive, and several differ from the conventions above (one-indexed
descent sets, words indexed by a dependent sum, a second Eulerian normalization, a Euler number
defined as a count, matrices instead of permutations of `Fin n`).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 0.1 | `PowerSeries/Basic.lean` |
| 0.2, 0.3 | `Counting/Composition.lean`, `Counting/Multiset.lean`, `LatticePath/UnitStep.lean` |
| 1.1 | `Definitions.lean` (descent set, des, maj) |
| 1.2, 1.3 | `Permutation/Inversion.lean`, `Permutation/RotheDiagram.lean` |
| 1.4 | `Permutation/FundamentalWord.lean`, `Permutation/CycleIndicator.lean`, `Permutation/StirlingFirst.lean` |
| 2.1 | `Permutation/DescentSet.lean`, `Permutation/MultisetStatistics.lean` |
| 2.2 | `Permutation/EulerianNumber.lean` |
| 2.3 | `Permutation/MajorIndex.lean` |
| 2.4 | `Permutation/CompatibleFunction.lean` |
| 3.1, 3.2 | `Permutation/IncreasingTree.lean` |
| 3.3 | `Permutation/PatternAvoidance.lean` |
| 4.1 | `Permutation/EulerNumber.lean`, `Permutation/FlipEquivalence.lean` |
| 4.2 | `Permutation/CDIndex/` |
| 5.1 | `Partition/QBinomial.lean` |
| 5.2, 5.3 | `Partition/Basic.lean`, `Partition/Restricted.lean`, `Partition/DurfeeSquare.lean`, `Partition/QExponential.lean`, `Partition/Pentagonal.lean` |
| 6.1 | `Counting/TwelvefoldWay.lean`, `Counting/SetPartition.lean` |
| 6.2 | `Counting/FiniteDifference.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge University
  Press, 2012. Chapter 1, §§1.1–1.9: Propositions 1.1.8–1.1.9, 1.2.1, 1.3.1, 1.3.10–1.3.14,
  1.4.1, 1.4.3, 1.4.5, 1.4.6, 1.5.1, 1.5.3, 1.5.5, 1.6.2, 1.6.4, 1.7.1, 1.8.1, 1.8.3, 1.8.6,
  1.9.2(a); Theorems 1.4.8, 1.6.3; Corollaries 1.3.11, 1.4.9, 1.6.5; Definition 1.4.10;
  Lemmas 1.4.11, 1.4.12; equations (1.22)–(1.24), (1.31)–(1.34), (1.50)–(1.52), (1.59),
  (1.66)–(1.70), (1.91); the Twelvefold Way.
- D. Foata, *On the Netto inversion number of a sequence*, Proc. Amer. Math. Soc. 19 (1968),
  236–240.
- R. Ehrenborg, M. Readdy, *Coproducts and the cd-index*, J. Algebraic Combin. 8 (1998),
  273–299 (the cd-index of the symmetric group). <!-- UNVERIFIED: the min-max tree proof in EC1
  §1.6.2 is attributed there to Hetyei and Reiner; check the citation against the book's Notes. -->
- Axiom Math, *R. Stanley's Enumerative Combinatorics formalized in Lean 4*,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- Page numbers for EC1 refer to the author's version of 15 July 2011 (https://math.mit.edu/~rstan/ec/),
  whose theorem and equation numbers agree with the printed second edition; page numbers for EC2
  refer to the 1999 printing.
