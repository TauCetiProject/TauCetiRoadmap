# Roadmap: Sieve methods, rook theory and the involution principle

**Summary.** A sieve counts the objects of a finite set that avoid a list of properties by
counting, with signs, the objects that have at least some of them. This roadmap builds the
classical sieve methods of enumerative combinatorics (inclusion–exclusion with weights, its
determinantal form, and its bijective form by involutions), together with the combinatorics of
chessboards for which they were invented: rook numbers, hit numbers, the ménage problem and
Ferrers boards.

The first group of results is inclusion–exclusion for weighted property counts. For a finite set
A of objects, a set S of properties and a weight `w` on A, let `f_=(T)` and `f_≥(T)` be the total
weight of the objects whose set of properties is exactly T, respectively contains T. Then
`f_=(T) = Σ_{Y ⊇ T} (−1)^{#(Y − T)} f_≥(Y)`, and in polynomial form
`Σ_X f_=(X) (y + 1)^{#X} = Σ_Y f_≥(Y) y^{#Y}` over any commutative semiring. When `f_≤(T)`, the
weight of the objects whose properties lie in T, factors along the gaps
`0 = s₀ < s₁ < ⋯ < s_k < s_{k+1} = n` of `T = {s₁, …, s_k} ⊆ {1, …, n}` as
`h · e(s₀, s₁) ⋯ e(s_k, s_{k+1})`, the exact count `f_=(T)` is `h · det [e(s_i, s_{j+1})]`.
The number of permutations of `{1, …, n}` with descent set exactly S is the determinant
`det [C(n − s_i, s_{j+1} − s_i)]`, and its refinement by inversions is the same determinant of
q-binomial coefficients `[n − s_i, s_{j+1} − s_i]_q`.

The second group makes the sieve bijective. A sign-reversing involution on a finite signed set
cancels all its non-fixed points in pairs, and the Garsia–Milne involution principle turns two
such involutions and a sign-preserving bijection between their sets into an explicit bijection
between their fixed-point sets. Sieve equivalence turns bijections `X ≃ X̃` and `Y ≃ Ỹ`, for
`Y ⊆ X` and `Ỹ ⊆ X̃` finite, into an explicit bijection `X − Y ≃ X̃ − Ỹ`.

The third group is rook theory. For a board B, a finite set of cells in a product of a set of rows
and a set of columns, `r_k(B)` is the number of ways to place k rooks on B with no two in a row or
a column, and for a board inside an `n × n` square `N_j(B)` is the number of permutations whose
graph meets B in exactly j cells. Marking a k-subset of the hits of a permutation and counting the
marked pairs in two ways gives `Σ_j C(j, k) N_j = r_k (n − k)!`, hence
`Σ_j N_j t^j = Σ_k r_k (n − k)! (t − 1)^k`. For the ménage board this gives Touchard's formula
`M(n) = Σ_k (−1)^k (2n/(2n − k)) C(2n − k, k) (n − k)!` for the number of permutations w of
`{1, …, n}` with `w(i) ≢ i, i + 1 (mod n)` for all i, when `n ≥ 2`. A Ferrers board with column
heights `b₁ ≤ ⋯ ≤ b_m` factors in the falling-factorial basis,
`Σ_k r_k (x)_{m−k} = ∏_i (x + b_i − i + 1)`; two Ferrers boards are rook-equivalent exactly when
these factors agree, and the rook-equivalence classes are counted by a product of multiset
coefficients.

The roadmap builds on SymbolicMethodAndCombinatorialClasses, whose subset and binomial inversion
formulas it applies to property counts; on MatchingPolynomial, whose matching numbers are the rook
numbers of bipartite boards; on WordAndPermutationStatistics, which provides descent sets,
inversions, the descent classes `α_n(S)`, `β_n(S)` and q-multinomial coefficients; and on Tau
Ceti's Gaussian binomial coefficients. It feeds IncidenceAlgebrasAndBinomialPosets, which takes
the inversion-weighted descent-class formulas, and the falling-factorial factorization of Ferrers
boards is the form in which normal ordering in the Weyl algebra uses rook numbers. Ferrers boards
are Mathlib's Young diagrams.

Layer 1 builds inclusion–exclusion for property counts, the symmetric case, the unit Hessenberg
determinant and the determinantal sieve, and the descent-set determinants with their
q-analogues. Layer 2 builds sign-reversing involutions, the involution principle and sieve
equivalence. Layer 3 builds rook and hit numbers, the ménage problem, the Ferrers factorization
and rook equivalence.

## Conventions

- **Properties and weights.** Objects form a finite type `A`; property labels form a type `S`
  with decidable equality; the properties of an object are `P : A → Finset S`. Weights are
  `w : A → G` with `G` an additive commutative monoid, a group wherever a sign appears.
  `f_=(T)`, `f_≥(T)`, `f_≤(T)` are `exactWeight P w T`, `atLeastWeight P w T`,
  `atMostWeight P w T` of §1.1. Statements with sums over all subsets of S assume `[Fintype S]`.
- **Coefficients.** Every identity is stated over the most general commutative (semi)ring for
  which it holds, and counts are natural numbers (`Finset.card`, `Fintype.card`, `Nat.card`,
  `Set.ncard`). No statement is over ℚ: a quotient that Stanley writes, such as
  `2n/(2n − k) · C(2n − k, k)` or `1/(s_{j+1} − s_i)!`, is replaced by an integer form, stated
  explicitly.
- **Polynomials.** Polynomials are Mathlib's `R[X]`. The falling factorial `(x)_i` is Mathlib's
  `descPochhammer ℤ i`. The Gaussian binomial coefficient `[n, k]_q` is Tau Ceti's
  `TauCeti.gaussianBinomial q n k`, for q in any semiring; it is `0` for `k > n`.
- **Binomial coefficients.** `C(a, b)` is `Nat.choose a b`, which is `0` for `b > a`. Where
  Stanley writes `C(a, b)` or `[a, b]_q` with `b` a difference that may be negative, and means `0`
  then, the statement says so: the natural-number difference would give `C(a, 0) = 1` instead.
- **Cut sequences.** For `T = {t₁ < ⋯ < t_k}` a finite set of natural numbers and `n ≥ t_k`, the
  cut sequence of `T` in `[0, n]` is `(s₀, …, s_{k+1}) = (0, t₁, …, t_k, n)`, the function
  `cutSeq T n : Fin (k + 2) → ℕ` of §1.3. Determinants indexed by it have rows and columns
  `0, …, k`.
- **Descents and inversions.** Descent sets, inversions and the counts `α_n(S)`, `β_n(S)` are
  those of WordAndPermutationStatistics: a permutation w of `Fin n` is read as the word
  `w(0) ⋯ w(n − 1)`, its descents are the positions `j` with `j + 1 < n` and `w(j + 1) < w(j)`,
  and Stanley's descent set `D(w) ⊆ {1, …, n − 1}` is their image under `j ↦ j + 1`. Here
  `S ⊆ {1, …, n − 1}` is read in Stanley's indexing. `inv(w)` is the number of elements of Tau
  Ceti's `Finset.inversions w univ`, the pairs `i < j` with `w j < w i`.
- **Signs.** A signed finite set is a `Finset` `X` of a type ι with a sign `ε : ι → ℤˣ`; its
  positive part is `{x ∈ X | ε x = 1}`.
- **Boards.** A board is `B : Finset (α × β)`, rows in `α` and columns in `β`. A set of cells is
  nonattacking when the two projections are injective on it. The graph of a permutation
  `w : Equiv.Perm α` of a finite type is `{(i, w i)}`, and hit numbers are defined for boards
  `B : Finset (α × α)` with `n = Fintype.card α`. Points on a circle of size m are `Fin m` with
  successor `finRotate m`.
- **Ferrers boards.** A Ferrers board is given in either of two equivalent ways. By column
  heights: for `b : Fin m → ℕ` weakly increasing, `columnBoard b` is the set of cells `(r, i)`
  with `r < b i`, Stanley's board of shape `(b₁, …, b_m)` with columns indexed from `0`, so that
  Stanley's `s_i = b_i − i + 1` is `b i − i` for the column `i` counted from `0`. As a Young
  diagram: the set of cells `μ.cells` of a Mathlib `YoungDiagram μ`, rows and columns numbered
  from `0`, row j of length `μ.rowLen j` (`0` past the last row). The column board of `b` is the
  Young diagram with `μ.rowLen j = b_{m−1−j}` for `j < m` after exchanging rows and columns, and
  rook numbers are invariant under that exchange. So m is any bound for the number of rows
  `μ.colLen 0`, Stanley's empty columns are the rows `j` with `μ.rowLen j = 0`, and Stanley's `s`
  for the row j is `μ.rowLen j + j + 1 − m`. The staircase `(0, 1, …, m − 1)` is the diagram with
  `μ.rowLen j = m − 1 − j`.

## Layer 1: inclusion–exclusion

### 1.1 Property counts and the sieve formulas

Define, for `P : A → Finset S` and `w : A → G`,

- `exactWeight P w T = Σ_{x : P x = T} w x` (`f_=`),
- `atLeastWeight P w T = Σ_{x : T ⊆ P x} w x` (`f_≥`),
- `atMostWeight P w T = Σ_{x : P x ⊆ T} w x` (`f_≤`).

Prove:

- (2.3) for finite S, `f_≥(T) = Σ_{Y ⊇ T} f_=(Y)`; (2.8), first part, `f_≤(T) = Σ_{Y ⊆ T} f_=(Y)`,
  for any S;
- (2.4) for finite S and G a group, `f_=(T) = Σ_{Y ⊇ T} (−1)^{#(Y − T)} f_≥(Y)`, and its case (2.5)
  `f_=(∅) = Σ_Y (−1)^{#Y} f_≥(Y)`; (2.8), second part, `f_=(T) = Σ_{Y ⊆ T} (−1)^{#(T − Y)} f_≤(Y)`;
- the polynomial forms, for finite S: (2.25) `Σ_X f_=(X) (y + 1)^{#X} = Σ_Y f_≥(Y) y^{#Y}` in `R[y]`
  for weights in any commutative semiring R, and (2.24) `Σ_X f_=(X) x^{#X} = Σ_Y f_≥(Y) (x − 1)^{#Y}`
  in `R[x]` for R a commutative ring;
- the bridge to set families: for `s : S → Finset A` and `P x = {i | x ∈ s i}`,
  `f_≥(T) = Σ_{x ∈ ⋂_{i ∈ T} s i} w x`, the intersection over `T = ∅` being all of A (Mathlib's
  `T.inf s`); and (2.6)–(2.7): with `S_k = Σ_{#T = k} f_≥(T)`, the weight of the objects in no
  `s i` is `Σ_{k ≤ #S} (−1)^k S_k`.

Route: (2.3) and (2.8, first part) regroup the sum by the value of `P x`. The two inversion
formulas are SymbolicMethodAndCombinatorialClasses §1.1 (`Finset.sum_superset_eq_iff`,
`Finset.sum_subset_eq_iff`) applied to them. For (2.25) expand `(y + 1)^{#X}` as
`Σ_{Y ⊆ X} y^{#Y}` and regroup; (2.24) is its image under `y ↦ x − 1`. (2.7) is Mathlib's
`Finset.inclusion_exclusion_sum_inf_compl` grouped by `#T`.

*Source:* EC1 §2.1, (2.1)–(2.8), pp. 223–226, and (2.24)–(2.25), p. 232; Riordan, Ch. 3
<!-- UNVERIFIED: Riordan chapter number for inclusion–exclusion -->; Axiom
`EnumerativeCombinatorics/InclusionExclusion/Basic.lean`.

*Needs:* SymbolicMethodAndCombinatorialClasses §1.1; Mathlib
`Finset.inclusion_exclusion_sum_inf_compl`, `Finset.sum_powerset_neg_one_pow_card`,
`Finset.sum_fiberwise`, `Polynomial.aeval`.

*Suggested form:* `exactWeight`, `atLeastWeight`, `atMostWeight`,
`exactWeight_eq_sum_superset`, `exactWeight_eq_sum_subset`, `sum_exactWeight_mul_X_add_one_pow`,
`sum_exactWeight_mul_X_pow` and `atLeastWeight_setFamily` in `Suggested.lean`.

**Checks.**

- Derangements: for `A = Equiv.Perm (Fin n)`, `P w = {i | w i = i}` and `w ≡ 1`,
  `f_≥(T) = (n − #T)!`, and (2.5) gives `f_=(∅) = Σ_i (−1)^i C(n, i) (n − i)!`, which is Mathlib's
  `numDerangements n`: `1, 0, 1, 2, 9, 44` for `n = 0, …, 5`.
- (2.25) for `n = 3` in the same example: `2 + 3(y + 1) + (y + 1)³ = y³ + 3y² + 6y + 6`, which is
  `Σ_Y (3 − #Y)! y^{#Y} = 6 + 6y + 3y² + y³`.
- Negative control: (2.5) without the signs gives `Σ_Y f_≥(Y) = Σ_x 2^{#P x} w x`, which is `16`
  instead of `D(3) = 2` in the derangement example.

### 1.2 The symmetric case and finite differences

Prove, for finite S with `#S = n`:

- if `f_=(T) = a(n − #T)` for all T, then `f_≥(T) = Σ_{i ≤ m} C(m, i) a(i)` with `m = n − #T`;
- if `f_≥(T) = b(n − #T)` for all T (G a group), then `f_=(T) = Σ_{i ≤ m} (−1)^{m − i} C(m, i) b(i)`
  with `m = n − #T`;
- the inverse of the `(n + 1) × (n + 1)` matrix `[C(j, i)]_{0 ≤ i, j ≤ n}` over any commutative ring
  is `[(−1)^{j − i} C(j, i)]`;
- Proposition 2.2.2, the symmetric case read as a finite difference: if `g : ℕ → ℤ` is such that
  for every `T ⊆ S` the number of `x ∈ A` lacking at most the properties in T (that is, with
  `S − T ⊆ P x`) is `g(#T)`, then the number of `x ∈ A` with `P x = ∅` is `Δⁿ g (0)`, with
  Mathlib's forward difference `fwdDiff 1`.

Stanley states Proposition 2.2.2 for a family `(B_n, S_n)` with one g for all n; the conclusion
at each n uses the hypothesis at that n only, which is the form stated here.

Route: (2.3) and (2.4) of §1.1 grouped by `#Y`, with SymbolicMethodAndCombinatorialClasses §1.2
for the passage between the two forms. For Proposition 2.2.2 the number of objects with at least
the properties in a set of size `n − i` is `g(i)`, so the second statement at `T = ∅` gives
`Σ_i (−1)^{n−i} C(n, i) g(i)`, which is `Δⁿ g (0)` by Mathlib's `fwdDiff_iter_eq_sum_shift`.

*Source:* EC1 §2.1 (symmetric case, (2.9)–(2.10)), Proposition 2.2.2, Examples 2.2.1 and 2.2.3,
pp. 226–228; Riordan, Ch. 3 <!-- UNVERIFIED: Riordan locator for the symmetric case -->; Axiom
`EnumerativeCombinatorics/InclusionExclusion/Basic.lean`.

*Needs:* §1.1; SymbolicMethodAndCombinatorialClasses §1.2; Mathlib `fwdDiff`,
`fwdDiff_iter_eq_sum_shift`, `Matrix.inv_eq_left_inv`.

*Suggested form:* `exactWeight_of_symmetric` and `card_none_eq_fwdDiff_iter` in `Suggested.lean`.

**Checks.**

- Derangements satisfy the hypothesis of Proposition 2.2.2 with `g(i) = i!`, so
  `D(n) = Δⁿ (i ↦ i!) (0)`: `1, 0, 1, 2, 9, 44`, Mathlib's `numDerangements`.
- Permutations of the multiset `{1², 2², …, n²}` with no two equal neighbours, with property i
  "the two i's are adjacent": the symmetric case applies with `b(i) = (n + i)!/2^i`, an integer,
  and gives `h(n) = Σ_i (−1)^{n−i} C(n, i) (n + i)!/2^i = 1, 0, 2, 30, 864` for `n = 0, …, 4`,
  which agrees with direct enumeration. Here the number of objects lacking at most the properties
  in T is `(n + #T)!/2^{#T}`, a function of `#T` for each fixed n, so Proposition 2.2.2 applies at
  each n with its own g.
- `[C(j, i)]_{0 ≤ i, j ≤ 3}` has rows `1 1 1 1`, `0 1 2 3`, `0 0 1 3`, `0 0 0 1`, and its inverse
  has rows `1 −1 1 −1`, `0 1 −2 3`, `0 0 1 −3`, `0 0 0 1`.

### 1.3 Unit Hessenberg determinants and the determinantal sieve

Define `cutSeq T n : Fin (#T + 2) → ℕ`, the cut sequence `(0, t₁, …, t_k, n)` of
`T = {t₁ < ⋯ < t_k}` (with Mathlib's `Finset.orderEmbOfFin`).

Prove the expansion of a unit Hessenberg determinant: for a commutative ring R, `k ∈ ℕ` and
`f : ℕ → ℕ → R` with `f(i, i) = 1` for `1 ≤ i ≤ k` and `f(i, j) = 0` for `j < i ≤ k`,

```text
det [f(i, j + 1)]_{0 ≤ i, j ≤ k} = Σ_{Y ⊆ {1, …, k}} (−1)^{k − #Y} f(t₀, t₁) f(t₁, t₂) ⋯ f(t_{#Y}, t_{#Y+1}),
```

with `(t₀, …, t_{#Y+1})` the cut sequence of Y in `[0, k + 1]`. Equivalently, for a matrix M over
`Fin (k + 1)` that is upper Hessenberg in Mathlib's sense (`Matrix.IsUpperHessenberg`) with every
subdiagonal entry `1`, `det M` is the sum over `Y ⊆ {1, …, k}` of `(−1)^{k − #Y}` times the product
of the entries `M(t_l, t_{l+1} − 1)`; state this form too.

Prove Proposition 2.2.6: let `P : A → Finset ℕ` with every `P x ⊆ {1, …, n}`, weights
`w : A → R`, `c ∈ R` and `e : ℕ → ℕ → R` with `e(i, i) = 1` and `e(i, j) = 0` for `j < i`. If
`f_≤(T) = c · e(s₀, s₁) e(s₁, s₂) ⋯ e(s_k, s_{k+1})` for every `T ⊆ {1, …, n}`, with
`(s₀, …, s_{k+1})` the cut sequence of T in `[0, n]`, then
`f_=(T) = c · det [e(s_i, s_{j+1})]_{0 ≤ i, j ≤ k}` for every such T.

Route: expand the determinant along permutations; only those whose cycles are intervals traversed
`i ↦ i + 1 ↦ ⋯ ↦ j ↦ i` survive, by the vanishing below the subdiagonal, and such a permutation is
determined by the set Y of interval starts. For Proposition 2.2.6, (2.8, second part) of §1.1
writes `f_=(T)` as the signed sum of `f_≤(Y)` over `Y ⊆ T`, and the cut sequence of Y is a
subsequence of that of T; apply the expansion to `f(i, j) = e(s_i, s_j)`. When `n ∈ T` the value
`f(k + 1, k) = e(n, n) = 1` is not `0`, but neither the matrix nor the expansion uses it.

*Source:* EC1 Proposition 2.2.6 and the discussion before (2.16), pp. 228–230; Axiom
`EnumerativeCombinatorics/InclusionExclusion/Determinant.lean`.

*Needs:* §1.1; Mathlib `Finset.orderEmbOfFin`, `Matrix.det_apply`, `Matrix.det_succ_row_zero`,
`Matrix.IsUpperHessenberg`.

*Suggested form:* `cutSeq`, `det_unitHessenberg` and `exactWeight_eq_mul_det` in
`Suggested.lean`.

**Checks.**

- `k = 0`: `det [f(0, 1)] = f(0, 1)`. `k = 1`: `f(0,1) f(1,2) − f(0,2)`, the terms `Y = {1}` and
  `Y = ∅`.
- A non-unit subdiagonal breaks the expansion: `det [[a, b], [2, c]] = ac − 2b`, while the formula
  gives `ac − b`.
- `T = ∅` in Proposition 2.2.6: the cut sequence is `(0, n)` and both sides are `c · e(0, n)`.

### 1.4 Permutations with a given descent set

Prove, for `S = {s₁ < ⋯ < s_k} ⊆ {1, …, n − 1}` with cut sequence `(s₀, …, s_{k+1})` in `[0, n]`,
the sums running over the permutations w of `Fin n`:

- (2.16), with the factorials cleared: `β_n(S) = det [C(s_{j+1}, s_i)]_{0 ≤ i, j ≤ k}`;
- (2.17): `β_n(S) = det [C(n − s_i, s_{j+1} − s_i)]_{0 ≤ i, j ≤ k}`, the entry being `0` when
  `s_{j+1} < s_i`;
- (2.20), for q in any commutative semiring: `Σ_{D(w) ⊆ S} q^{inv(w)}` equals the q-multinomial
  coefficient `[n; s₁ − s₀, s₂ − s₁, …, s_{k+1} − s_k]_q` of WordAndPermutationStatistics §1.3, and
  equals both products of Gaussian binomial coefficients `∏_{0 ≤ i ≤ k} [s_{i+1}, s_i]_q` and
  `∏_{0 ≤ i ≤ k} [n − s_i, s_{i+1} − s_i]_q`;
- (2.21), for q in any commutative ring: `β_n(S, q) = Σ_{D(w) = S} q^{inv(w)}` equals
  `det [[s_{j+1}, s_i]_q]_{0 ≤ i, j ≤ k}` and `det [[n − s_i, s_{j+1} − s_i]_q]_{0 ≤ i, j ≤ k}`,
  the entry of the second being `0` when `s_{j+1} < s_i`.

Stanley's (2.16) and (2.21) with denominators, `β_n(S) = n! det [1/(s_{j+1} − s_i)!]` over ℚ and
its q-analogue, follow from the first and fourth statements by scaling row i by `s_i!` and column j
by `1/s_{j+1}!`; they are not stated.

Route: Proposition 2.2.6 (§1.3) with `A = Equiv.Perm (Fin n)`, `P w = D(w)` and weight `1`
(resp. `q^{inv(w)}`), so that `f_≤ = α_n` (resp. its q-analogue) and `f_= = β_n`. The multinomial
coefficient `α_n(T) = n!/∏_i (s_{i+1} − s_i)!` of WordAndPermutationStatistics §2.1 factors as
`∏_i C(s_{i+1}, s_i)`, which is the hypothesis of Proposition 2.2.6 with `e(i, j) = C(j, i)`, and
as `∏_i C(n − s_i, s_{i+1} − s_i)`, the case `e(i, j) = C(n − i, j − i)` for `i ≤ j` and `0`
otherwise; both satisfy `e(i, i) = 1` and `e(i, j) = 0` for `j < i`, and so do their q-analogues
`e(i, j) = [j, i]_q` and `[n − i, j − i]_q` (`TauCeti.gaussianBinomial_self`,
`TauCeti.gaussianBinomial_eq_zero_of_lt`). For (2.20): a permutation w has `D(w) ⊆ S` exactly
when `w⁻¹` is a shuffle of the blocks `[s_i + 1, s_{i+1}]`; standardization identifies the
shuffles with the words of content `{0^{s₁ − s₀}, 1^{s₂ − s₁}, …}` preserving inversions,
`inv(w) = inv(w⁻¹)` (WordAndPermutationStatistics §1.2), and the inversion generating function of
the words of a given content is the q-multinomial coefficient (WordAndPermutationStatistics §1.3),
which factors as either product of Gaussian binomial coefficients by peeling off the first,
respectively the last, block.

*Source:* EC1 Examples 2.2.4 and 2.2.5, (2.15)–(2.21), pp. 228–230; P. A. MacMahon,
*Combinatory Analysis*, vol. 1, p. 190 (the count of permutations by descent set); R. P. Stanley
(1976) for the q-analogue. Not formalized by Axiom.

*Needs:* §1.3; WordAndPermutationStatistics §§1.1, 1.2, 2.1; WordAndPermutationStatistics §1.3;
Tau Ceti `TauCeti.gaussianBinomial`, `TauCeti.gaussianBinomial_self`,
`TauCeti.gaussianBinomial_eq_zero_of_lt`, `TauCeti.gaussianBinomial_one`, `Finset.inversions`.

*Suggested form:* `card_descentSet_eq_det_choose`, `card_descentSet_eq_det_choose'`,
`sum_pow_inv_descentSet_subset_eq_prod`, `sum_pow_inv_descentSet_eq_det` and
`sum_pow_inv_descentSet_eq_det'` in `Suggested.lean`, where `stanleyDescentSet w` stands for the
image under `j ↦ j + 1` of the descent set of WordAndPermutationStatistics §1.1 and the
q-multinomial coefficient is written out as the first product.

**Checks.**

- `n = 8`, `S = {1, 5}`: `β_8(S) = 217` (Stanley), with `det [[1, 1, 1], [1, 5, 8], [0, 1, 56]]`
  from `C(s_{j+1}, s_i)` and `det [[8, 56, 1], [1, 35, 1], [0, 1, 1]]` from (2.17), both `217`; and
  both q-determinants give `β_8(S, q) = q² + 3q³ + 6q⁴ + 9q⁵ + 13q⁶ + 17q⁷ + 21q⁸ + 23q⁹ + 24q¹⁰
  + 23q¹¹ + 21q¹² + 18q¹³ + 14q¹⁴ + 10q¹⁵ + 7q¹⁶ + 4q¹⁷ + 2q¹⁸ + q¹⁹`, whose value at `q = 1` is
  `217`.
- For every `n ≤ 6` and every `S ⊆ {1, …, n − 1}`, as polynomials in q: both q-determinants equal
  `β_n(S, q)` and both products of (2.20) equal `Σ_{D(w) ⊆ S} q^{inv(w)}`; at `q = 1`
  (`TauCeti.gaussianBinomial_one`) these are the binomial statements.
- The zero convention matters: for `n = 3`, `S = {1, 2}` (only `w = 321`, so `β = 1`), (2.17) is
  `det [[3, 3, 1], [1, 2, 1], [0, 1, 1]] = 1`; reading `C(n − s_i, s_{j+1} − s_i)` with
  natural-number subtraction puts `C(1, 0) = 1` in place of the `0` and gives `2`.
- `S = ∅`: the identity is the only permutation without descents, and both determinants are
  `1 × 1` with entry `C(n, 0) = C(n − 0, n − 0) = 1`. At the other extreme,
  `S = {1, …, n − 1}`, the left side of (2.20) is the sum over all permutations and the first
  product is `∏_{i < n} [i + 1, i]_q = [n]_q!` (checked for `n = 4`).

### Dependencies

§1.1 uses SymbolicMethodAndCombinatorialClasses §1.1; §1.2 uses §1.1 and
SymbolicMethodAndCombinatorialClasses §1.2; §1.3 uses §1.1; §1.4 uses §1.3,
WordAndPermutationStatistics §§1.1, 1.2, 2.1 and WordAndPermutationStatistics §1.3.

## Layer 2: involutions

### 2.1 Sign-reversing involutions and the combinatorial sieve

Define `SignReversingInvolution X ε`, for a finite set `X : Finset ι` with signs `ε : ι → ℤˣ`: a
map `τ : ι → ι` (the field `toFun`) with `τ` mapping X into X, `τ (τ x) = x` on X,
`ε (τ x) = −ε x` for `x ∈ X` with `τ x ≠ x`, and `ε x = 1` for every fixed point x of τ in X.

Prove:

- weighted cancellation: for `τ` an involution of a finite set X and `f : ι → G` into an additive
  commutative group with `f(τ x) = −f(x)` whenever `τ x ≠ x`,
  `Σ_{x ∈ X} f(x) = Σ_{x ∈ X, τ x = x} f(x)`;
- (2.31): for a sign-reversing involution, `#Fix(τ) = Σ_{x ∈ X} ε x`, that is, the size of the
  positive part minus that of the negative part;
- the involution of the combinatorial sieve (`sieveInvolution`): for a linear order on a finite S,
  on the set `X = {(x, Y) | Y ⊆ P x}` signed by `(−1)^{#Y}`, the map
  `(x, Y) ↦ (x, Y Δ {min P x})`, the identity when `P x = ∅`, is a sign-reversing involution whose
  fixed points are the `(x, ∅)` with `P x = ∅`;
- Stanley's bijection σ: `M ⊔ N ≃ N'`, where `M = {x | P x = ∅}`,
  `N = {(x, Y) | Y ⊆ P x, #Y odd}`, `N' = {(x, Y) | Y ⊆ P x, #Y even}`, sending `x ∈ M` to `(x, ∅)`
  and `(x, Y) ∈ N` to its image under the involution;
- (2.30): for weights in an additive commutative monoid,
  `f_=(∅) + Σ_{#Y odd} f_≥(Y) = Σ_{#Y even} f_≥(Y)`.

Route: the cancellation is Mathlib's `Finset.sum_involution` applied to the non-fixed points, and
(2.31) is the case `f = ε`. For (2.30) sum w over both sides of σ:
`Σ_{(x,Y) ∈ N} w x = Σ_{#Y odd} f_≥(Y)` by exchanging the order of summation, and likewise for
`N'`.

*Source:* EC1 §2.6, (2.30)–(2.31), pp. 242–243; D. Zeilberger (1984), the involution of the
combinatorial sieve; Axiom `EnumerativeCombinatorics/InclusionExclusion/SignReversingInvolution.lean`.

*Needs:* §1.1; Mathlib `Finset.sum_involution`, `Function.fixedPoints`, `Finset.min'`,
`symmDiff`.

*Suggested form:* `SignReversingInvolution`, `SignReversingInvolution.card_fixed`,
`sum_eq_sum_fixed_of_involution`, `sieveInvolution`, `sieveInvolution_eq_self_iff` and
`exactWeight_empty_add_sum_odd` in `Suggested.lean`.

**Checks.**

- `X = {1, 2, 3}`, `τ` swapping 1 and 2 and fixing 3, `ε = (1, −1, 1)`: `#Fix = 1 = 1 − 1 + 1`.
- `S = ∅`: every `P x = ∅`, `N = ∅`, and σ identifies A with `N' = {(x, ∅)}`.
- Toggling `min Y` instead of `min P x` is not an involution: it sends `(x, {i})` to `(x, ∅)`, which
  it fixes.

### 2.2 The involution principle and sieve equivalence

Define `firstExit φ p a`, for `φ : X' → X'`, a predicate p on X' and `a : X'`: the point `φⁿ a`
for the least n with `p (φⁿ a)`, and `a` if there is none.

Let `X`, `X'` be finite types with sign-reversing involutions `τ`, `τ'` of `univ` (signs `ε`,
`ε'`) and a sign-preserving bijection `f : X ≃ X'` (`ε' (f x) = ε x`). Write
`φ = f ∘ τ ∘ f⁻¹ ∘ τ'`. Prove that for every `x ∈ Fix τ` some `φⁿ (f x)` is fixed by `τ'`, and the
involution principle: `x ↦ firstExit φ (· ∈ Fix τ') (f x)` is a bijection from `Fix τ` onto
`Fix τ'` (`Set.BijOn`); provide the resulting `Equiv` (`Set.BijOn.equiv`). It is Stanley's
`f((τ f⁻¹ τ̃ f)ⁿ x)`, since `f ∘ (τ ∘ f⁻¹ ∘ τ' ∘ f) = φ ∘ f`.

Let `X`, `X'` be types with X finite, `Y ⊆ X`, `Y' ⊆ X'`, `f : X ≃ X'` and `g : Y ≃ Y'`; X and X'
may be the same type. Define the return map `sieveReturn f g : X' → X'`, `y ↦ f (g⁻¹ y)` for
`y ∈ Y'` and the identity elsewhere. Prove that for `x ∉ Y` some iterate of the return map at
`f x` leaves `Y'`, and sieve equivalence: `x ↦ firstExit (sieveReturn f g) (· ∉ Y') (f x)` is a
bijection from `X − Y` onto `X' − Y'`; this is Stanley's `f((g⁻¹ f)ⁿ x)` of (2.33). Prove (2.34):
if `X = X'`, `f = id` and `Y ∩ Y' = ∅`, then the bijection is `g⁻¹` on `Y'` and the identity on
the rest of `X − Y`.

Route: the graph on `X ⊔ X'` with edges `x — τ x`, `x' — τ' x'` and `x — f x` has maximum degree
two, so its components are paths and cycles; the paths join `Fix τ` to `Fix τ'`, and the iteration
walks along them. Finiteness gives termination: the orbit under φ cannot return to an earlier
point before leaving through a fixed point, by injectivity. Sieve equivalence is the same argument
with `g` in place of the involutions.

*Source:* EC1 §2.6, (2.32)–(2.34) and Example 2.6.1, pp. 243–245; A. M. Garsia and S. C. Milne
(1981); B. Gordon (1983) for sieve equivalence; Axiom
`EnumerativeCombinatorics/InclusionExclusion/InvolutionPrinciple.lean`.

*Needs:* §2.1; Mathlib `Nat.find`, `Function.iterate`, `Set.BijOn`, `Set.BijOn.equiv`.

*Suggested form:* `firstExit`, `bijOn_firstExit_involution`, `sieveReturn`,
`bijOn_firstExit_sieveReturn` and `firstExit_sieveReturn_of_disjoint` in `Suggested.lean`.

**Checks.**

- Example 2.6.1, `n = 3`: `X = X' = Equiv.Perm (Fin 3)`, `f = id`, Y the permutations fixing the
  first letter, `Y'` the 3-cycles, and `g(1 a₂ a₃) = (1 a₂ a₃)`. Then, in one-line notation for the
  domain and cycles for the range, `h(213) = (12)(3)`, `h(231) = (1)(2)(3)`, `h(312) = (1)(23)`,
  `h(321) = (13)(2)`, as (2.34) predicts.
- Finiteness is needed for sieve equivalence: `X = X' = ℕ`, `f = id`, `Y = ℕ`, `Y' = ℕ − {0}`,
  `g = succ`; then `X − Y = ∅` and `X' − Y' = {0}`.
- Finiteness is needed for the involution principle: on `ℕ` let τ fix `0` and swap `2k + 1` and
  `2k + 2`, positive part `{0}` and the odd numbers; let `τ'` swap `2k` and `2k + 1`, positive part
  the even numbers. A sign-preserving bijection exists, but `Fix τ = {0}` and `Fix τ' = ∅`.
- `X = X'`, `τ = τ'`, `f = id`: the bijection is the identity on `Fix τ`.

### Dependencies

§2.1 uses §1.1; §2.2 uses §2.1.

## Layer 3: rook theory

### 3.1 Boards and rook numbers

Define, for `B : Finset (α × β)`:

- `IsNonattacking C`: `Set.InjOn Prod.fst C ∧ Set.InjOn Prod.snd C`;
- `rookNumber B k`, the number of nonattacking k-subsets of B;
- `rookPolynomial R B = Σ_{k ≤ #B} r_k(B) X^k` in `R[X]` for a commutative semiring R;
- `boardGraph B`, the simple graph on `α ⊕ β` with an edge between `inl a` and `inr b` for each
  `(a, b) ∈ B` (Mathlib's `SimpleGraph.fromRel`).

Prove: `r_0 = 1`; `r_1 = #B`; `r_k = 0` when k exceeds the number of rows or of columns that B
meets; invariance of every `r_k` under injective relabellings of rows and of columns and under
`Prod.swap`; the bridge `rookNumber B k = (boardGraph B).matchingCount k` with the matching numbers
of MatchingPolynomial §1.1; the cell recurrence: for `c ∈ B`,
`r_{k+1}(B) = r_{k+1}(B − {c}) + r_k(B_c)`, with `B_c` the cells of B in neither the row nor the
column of c; multiplicativity: if `B₁` and `B₂` meet disjoint sets of rows and disjoint sets of
columns, then the rook polynomial of `B₁ ∪ B₂` is the product of theirs; the rectangle:
`r_k(s × t) = C(#s, k) C(#t, k) k!`.

Route: a nonattacking set is a matching of `boardGraph B`, its rows and columns being the matched
vertices; the cell recurrence splits on whether c is used.

*Source:* EC1 §2.3, p. 231; I. Kaplansky and J. Riordan (1946); Riordan, Ch. 7, pp. 163–168
<!-- UNVERIFIED: locator not checked against the text -->; Axiom
`EnumerativeCombinatorics/InclusionExclusion/RookPolynomial.lean`.

*Needs:* MatchingPolynomial §1.1; Tau Ceti `SimpleGraph.matchingCount`; Mathlib
`Finset.powersetCard`, `Set.InjOn`, `SimpleGraph.fromRel`, `SimpleGraph.Subgraph.IsMatching`.

*Suggested form:* `IsNonattacking`, `rookNumber`, `rookPolynomial`, `boardGraph`,
`rookNumber_eq_matchingCount`, `rookNumber_succ_eq`, `rookNumber_product` and
`rookPolynomial_union` in `Suggested.lean`.

**Checks.**

- Stanley's board `{(1,1), (2,2), (3,3), (3,4), (4,4)}`: `r = 1, 5, 8, 5, 1`.
- The diagonal of `Fin n × Fin n`: `r_k = C(n, k)`.
- The rectangle `Fin 2 × Fin 3`: `r = 1, 6, 6`.
- Requiring distinct rows only gives `1` instead of `r_2 = 0` on the column `{(1, 1), (2, 1)}`.

### 3.2 Hit numbers

Define, for a finite type α and `B : Finset (α × α)`, `hitNumber B j`, the number of
`w : Equiv.Perm α` with `#{c ∈ B | w c.1 = c.2} = j`, and `hitPolynomial R B = Σ_{j ≤ n} N_j X^j`.

Prove:

- a nonattacking `C ⊆ α × α` lies in the graph of exactly `(n − #C)!` permutations;
- the marked-hit count: `Σ_j C(j, k) N_j = r_k(B) (n − k)!` in ℕ for every k;
- Theorem 2.3.1: (2.22) `Σ_j N_j x^j = Σ_k r_k(B) (n − k)! (x − 1)^k` in `R[x]` for every
  commutative ring R, and (2.23) `N_0 = Σ_k (−1)^k r_k(B) (n − k)!` in ℤ.

Route: count the pairs `(w, C)` with `C` a k-subset of the hits `B ∩ graph(w)`. Choosing w with j
hits and then C gives `Σ_j C(j, k) N_j`; choosing the nonattacking set C ⊆ B first, in `r_k`
ways, and then a permutation through it, in `(n − k)!` ways, gives `r_k (n − k)!`. Multiply by
`y^k` and sum over k: `Σ_j N_j (y + 1)^j = Σ_k r_k (n − k)! y^k`; substitute `y = x − 1`. The same
identity is (2.24) of §1.1 with `A = Equiv.Perm α`, properties the cells of B,
`P w = B ∩ graph(w)` and weight `1`.

*Source:* EC1 Theorem 2.3.1, first proof, and Example 2.3.2, pp. 231–232; Riordan, Ch. 7–8,
p. 180 <!-- UNVERIFIED: locator not checked against the text -->; I. Kaplansky and
J. Riordan (1946); Axiom `EnumerativeCombinatorics/InclusionExclusion/RookPolynomial.lean`.

*Needs:* §3.1; Mathlib `Equiv.Perm`, `Fintype.card_perm`, `Finset.sum_comm`, `add_pow`.

*Suggested form:* `hitNumber`, `hitPolynomial`, `sum_choose_mul_hitNumber` and
`hitPolynomial_eq_sum_rook_mul_factorial` in `Suggested.lean`.

**Checks.**

- Stanley's board of §3.1, `n = 4`: `N = 6, 9, 7, 1, 1` and
  `N₄(x) = 4! + 5·3!(x − 1) + 8·2!(x − 1)² + 5·1!(x − 1)³ + (x − 1)⁴ = x⁴ + x³ + 7x² + 9x + 6`;
  the marked-hit count at `k = 2` is `C(2,2)·7 + C(3,2)·1 + C(4,2)·1 = 16 = 8 · 2!`.
- The diagonal board: `N_0 = Σ_k (−1)^k C(n, k)(n − k)!` is Mathlib's `numDerangements n`.
- The empty board: every permutation has no hits, `N_0 = n!`, the term `k = 0`.

### 3.3 Consecutive-free subsets and the ménage problem

Define `linearNonconsecutive m k`, the k-subsets of `{0, …, m − 1}` containing no `i` and `i + 1`,
`circularNonconsecutive m k` (`K(m, k)`), the k-subsets T of `Fin m` disjoint from their image
under `finRotate m`, and `menageBoard n`, the cells `(i, j)` of `Fin n × Fin n` with `j = i` or
`j = finRotate n i`.

Prove:

- the linear count `#linearNonconsecutive m k = C(m + 1 − k, k)`, with natural-number subtraction,
  for all m and k;
- Lemma 2.3.4 in the form `(m − k) · #K(m, k) = m · C(m − k, k)`, with natural-number subtraction,
  for all m and k, and `#K(m, k) = C(m − k, k) + C(m − k − 1, k − 1)` for `m ≥ 2` and `k ≥ 1`;
- Example 2.3.3: `r_k(menageBoard n) = #K(2n, k)` for `n ≥ 2`;
- Corollary 2.3.5: for `n ≥ 2`, `N_n(x) = Σ_k #K(2n, k) (n − k)! (x − 1)^k` for the ménage board,
  and Touchard's formula `M(n) = Σ_{k ≤ n} (−1)^k · (2n · C(2n − k, k) / (2n − k)) · (n − k)!`, where
  the quotient is a natural number by Lemma 2.3.4.

Route: Stanley's first proof of Lemma 2.3.4 colours one of the `m − k` remaining points blue and
cuts the circle there, reducing to the linear count; the second splits on whether the point `0`
is chosen. For Example 2.3.3, list the cells of the ménage board around a cycle of length `2n`,
`(0,0), (0,1), (1,1), (1,2), …, (n − 1, 0)`, in which two cells attack exactly when they are
consecutive. Corollary 2.3.5 is §3.2.

*Source:* EC1 Example 2.3.3, Lemma 2.3.4, Corollary 2.3.5, p. 233; J. Touchard (1934); Riordan,
Ch. 7 <!-- UNVERIFIED: Riordan locator for the ménage problem -->; Axiom
`EnumerativeCombinatorics/InclusionExclusion/Menage.lean`.

*Needs:* §§3.1–3.2; Mathlib `finRotate`, `Nat.choose`.

*Suggested form:* `menageBoard`, `circularNonconsecutive`, `sub_mul_card_circularNonconsecutive`,
`rookNumber_menageBoard` and `hitNumber_menageBoard_zero` in `Suggested.lean`.

**Checks.**

- `M(n) = 0, 1, 2, 13, 80` for `n = 2, …, 6`, agreeing with enumeration of permutations.
- `r(menageBoard 4) = 1, 8, 20, 16, 2`; `#K(4, 2) = 2`.
- `n = 1` is excluded: the ménage board of `Fin 1` has one cell, so `r_1 = 1 ≠ #K(2, 1) = 2`, and
  the formula gives `−1` instead of `N_0 = 0`.
- `K(1, 1) = ∅`, since `finRotate 1` fixes the point; this is why the second form of Lemma 2.3.4
  needs `m ≥ 2` (it would give `1`).

### 3.4 The Ferrers factorization

Define `columnBoard b` for `b : Fin m → ℕ`, the cells `(r, i)` of `ℕ × Fin m` with `r < b i`.

Prove:

- Theorem 2.4.1 in the falling-factorial basis, for weakly increasing `b : Fin m → ℕ`:
  `Σ_{k ≤ m} r_k(columnBoard b) (x)_{m−k} = ∏_{i < m} (x + b i − i)` in `ℤ[x]`;
- the same for Young diagrams: for μ and any `m ≥ μ.colLen 0`,
  `Σ_{k ≤ m} r_k(μ.cells) (x)_{m−k} = ∏_{j < m} (x + μ.rowLen j + j + 1 − m)` in `ℤ[x]`;
- Corollary 2.4.2: for the staircase with rows of lengths `m − 1, …, 1, 0`, `r_k = S(m, m − k)` for
  `k ≤ m`, with Mathlib's `Nat.stirlingSecond`; and the bijection behind it: identifying the cell
  `(i, j)` of the staircase with the pair `j < m − 1 − i` of elements of `Fin m`, the map sending a
  nonattacking set C of k cells to the partition of `Fin m` whose blocks are the classes of the
  equivalence relation generated by the pairs of C is a bijection onto the `Finpartition`s of
  `Fin m` with `m − k` parts;
- Corollary 2.4.3: for Young diagrams μ, ν and `m` at least both numbers of rows, `r_k(μ) = r_k(ν)`
  for all k if and only if the multisets `{μ.rowLen j + j | j < m}` and `{ν.rowLen j + j | j < m}`
  are equal.

The column-height form is the one used by normal ordering: a word in the generators `a`, `a†` of
the Weyl algebra determines a Ferrers board by its column heights, and the rook numbers of that
board are the coefficients of the word's normal-ordered expansion (Mansour–Schork). Normal
ordering itself is not part of this roadmap.

Route: for `x ∈ ℕ` add an `x × m` rectangle below the board (heights `b i + x`); counting the
placements of m rooks, one in each column, from the shortest column up gives the product (the
column i has `x + b i` cells, of which `i` are in rows already used), and choosing first the k
rooks on the original board gives the sum. Two polynomials over ℤ that agree at all large natural
numbers are equal. The Young-diagram form is the column-height form after the exchange of rows and
columns of Conventions. Corollary 2.4.2 compares the theorem (all factors `x`) with Tau Ceti's
`TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval` and uses that the falling factorials
`(x)_i` form a basis of `ℤ[x]` (they are monic of degree i). Corollary 2.4.3 is the theorem and
the same basis property.

*Source:* EC1 §2.4, Theorem 2.4.1, Corollaries 2.4.2 and 2.4.3, pp. 235–236; J. R. Goldman,
J. T. Joichi and D. E. White (1975); T. Mansour and M. Schork, p. 39, the rook interpretation of
normal ordering <!-- UNVERIFIED: locator not checked against the text -->; Axiom
`EnumerativeCombinatorics/InclusionExclusion/FerrersBoard.lean`.

*Needs:* §3.1; Tau Ceti `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval`; Mathlib
`YoungDiagram`, `descPochhammer`, `monic_descPochhammer`, `descPochhammer_natDegree`,
`Nat.stirlingSecond`, `Finpartition`, `Polynomial.eq_of_infinite_eval_eq`.

*Suggested form:* `columnBoard`, `sum_rookNumber_mul_descPochhammer_columnBoard`,
`sum_rookNumber_mul_descPochhammer_cells`, `rookNumber_staircase` and `rookNumber_cells_eq_iff` in
`Suggested.lean`.

**Checks.**

- The single cell, `m = 1`: `(x)_1 + 1 = x + 1`, and the product is `x + 1 + 0 + 1 − 1`.
- Column heights `(1, 2, 4)` (Stanley's figure): the rook numbers are `1, 7, 10, 2`, and
  `(x)_3 + 7(x)_2 + 10x + 2 = (x + 1)(x + 1)(x + 2)`, the factors `x + b i − i`.
- The column-height form holds for every weakly increasing `b` with `m ≤ 4` and entries at most
  `4`, as an identity of integers at `x = −3, …, 7`.
- The staircase, `m = 3` (rows 2, 1, 0): `r = 1, 3, 1 = S(3,3), S(3,2), S(3,1)`; its only
  nonattacking pair `{(0,1), (1,0)}` corresponds to the pairs `1 < 2` and `0 < 1`, hence to the
  partition `{{0, 1, 2}}` with one block.
- The square `2 × 2` (rows 2, 2), the rows `3, 1` and the rows `2, 1, 1` have the same rook numbers
  `1, 4, 2`; with `m = 3` their multisets `{rowLen j + j}` are `{2, 3, 2}`, `{3, 2, 2}` and
  `{2, 2, 3}`.
- Monotonicity is needed: the heights `(2, 0)` give the same board as `(0, 2)` up to relabelling,
  rook numbers `1, 2`, but the product `(x + 2)(x − 1)` differs from `(x)_2 + 2x = x(x + 1)`.
- Off Ferrers boards, row lengths do not determine rook numbers: `{(0,0), (1,0)}` and
  `{(0,0), (1,1)}` both have two rows of length one, but `r_2 = 0` and `1`.

### 3.5 Rook-equivalent Ferrers boards

Prove, for a Young diagram μ:

- the set of Young diagrams ν with `r_k(ν) = r_k(μ)` for all k is finite (they have `r_1 = μ.card`
  cells);
- Theorem 2.4.4: for every m with `μ.rowLen j + j + 2 ≤ m` for all `j < μ.colLen 0`, its
  cardinality is `∏_{1 ≤ i ≤ m} ((a_i, a_{i+1}))`, where `a_i` is the number of `j < m` with
  `μ.rowLen j + j + 1 + i = m` and `((a, b)) = Nat.multichoose a b`;
- Corollary 2.4.5: exactly one such ν has pairwise distinct nonzero row lengths.

The condition on m is Stanley's choice of enough empty columns: it makes `s = 0` at the last
index `j = m − 1` and `s < 0` at all other indices, and `a_i` counts the indices with `s = −i`.

Route: by Corollary 2.4.3, ν is determined by the sequence `d_j = ν.rowLen j + j` (`j < m`), which
must be an arrangement of the fixed multiset with `d_{j+1} ≤ d_j + 1` and with the value at
`j = m − 1` forced; the count places the values level by level, each value i in one of the
gaps after the values `i − 1`. Distinct row lengths force the arrangement to rise in unit steps to
its maximum and then weakly decrease, which happens in exactly one way.

*Source:* EC1 Theorem 2.4.4 and Corollary 2.4.5, pp. 236–237; J. R. Goldman, J. T. Joichi and
D. E. White (1975); Axiom `EnumerativeCombinatorics/InclusionExclusion/FerrersBoard.lean`,
`ShiftedSequence.lean`, `ShiftedSequenceCount.lean`.

*Needs:* §3.4; Mathlib `Nat.multichoose`, `Set.ncard`.

*Suggested form:* `ncard_rookEquivalent` and `existsUnique_rookEquivalent_strictAnti` in
`Suggested.lean`.

**Checks.**

- The square `2 × 2`, `m = 5`: `a₁ = 2`, `a₂ = 2`, `a₃ = 0`, so `((2, 2)) = 3` rook-equivalent
  diagrams, the three of §3.4; the one with distinct row lengths has rows `3, 1`.
- The `n × n` square has `3^{n−1}` rook-equivalent diagrams, the one with distinct rows having rows
  `2n − 1, …, 3, 1`: for `n = 3` the 9 diagrams of size 9 with the rook numbers of the square
  include `(5, 3, 1)`.
- The staircase is the only diagram with its rook numbers.
- Theorem 2.4.4, for the three smallest admissible m, and Corollary 2.4.5 hold for every Young
  diagram with at most 8 cells.

### Dependencies

§3.1 uses MatchingPolynomial §1.1; §3.2 uses §3.1; §3.3 uses §§3.1–3.2; §3.4 uses §3.1; §3.5 uses
§3.4.

## Worked examples

- **Stanley's board** `B = {(1,1), (2,2), (3,3), (3,4), (4,4)}`: rook numbers `1, 5, 8, 5, 1`
  (§3.1), hit numbers `6, 9, 7, 1, 1` (§3.2); it is the disjoint union of the diagonal cells
  `(1,1)`, `(2,2)` and the Ferrers-shaped block on rows 3–4 and columns 3–4, so its rook polynomial
  is `(1 + x)² (1 + 3x + x²)` by §3.1, the last factor the rows `2, 1` of §3.4.
- **The square `2 × 2`**: rook numbers `1, 4, 2` by the rectangle formula (§3.1), by the Ferrers
  factorization with `m = 2` (`x(x − 1) + 4x + 2 = (x + 1)(x + 2)`, §3.4), and by the ménage board
  of `Fin 2` (§3.3), which is all of `Fin 2 × Fin 2`: `#K(4, k) = 1, 4, 2`.

## Scope and ownership

This roadmap owns: weighted property counts `f_=`, `f_≥`, `f_≤` with the sieve formulas, their
polynomial forms and the bridge to Mathlib's set-family inclusion–exclusion, the symmetric case and
Proposition 2.2.2, the unit Hessenberg determinant expansion and Proposition 2.2.6, and the
descent-set determinants (2.16)–(2.17) with their q-analogues (2.20)–(2.21) (Layer 1);
sign-reversing involutions, the combinatorial proof of inclusion–exclusion, the involution
principle and sieve equivalence (Layer 2); rook numbers and rook polynomials of boards, hit
numbers with the marked-hit count and Theorem 2.3.1, consecutive-free subsets of a line and a
circle, the ménage problem, the Ferrers factorization in the falling-factorial basis with
Corollaries 2.4.2–2.4.3, and rook equivalence with Theorem 2.4.4 and Corollary 2.4.5 (Layer 3).

Left to named roadmaps: subset and binomial inversion, including Stanley's Theorem 2.1.1 and
(2.9)–(2.10) as inversion formulas, belong to SymbolicMethodAndCombinatorialClasses §§1.1–1.2, and
`n! = Σ C(n, k) D_k` to its §1.3. The derangement numbers, their recurrences (2.13)–(2.14) and the
limit `D(n)/n! → 1/e` are Mathlib's (`numDerangements`, `numDerangements_succ`,
`numDerangements_add_two`, `numDerangements_tendsto_inv_e`); their exponential generating function
belongs to ExponentialFormulaAndLabelledStructures. Matching numbers and the matching polynomial
belong to MatchingPolynomial §1.1. Descent sets, inversions, `α_n(S)`, `β_n(S)` and q-multinomial
coefficients belong to WordAndPermutationStatistics §§1.1, 1.2, 2.1 and 1.3. Truncated
inclusion–exclusion (the Bonferroni inequalities) is in the Tau Ceti library
(`TauCeti/Combinatorics/Enumerative/Bonferroni.lean`). Unimodal sequences, double partitions,
V-partitions and the generating function of unimodal sequences (EC1 §2.5) belong to
PartitionProductsAndShapes. Lattice paths with right and down steps, the crossing lemma, Stanley's
determinant (EC1 Theorem 2.7.1) with the weakly increasing criterion and Example 2.7.2 belong to
NonintersectingPathsAndLGV, with the abstract Lindström–Gessel–Viennot lemma. Jacobi–Trudi
identities are in the Tau Ceti library (`TauCeti.diagramSchurPoly_eq_det_hsymmInt`).

Outside this roadmap: the statement that `D(n)` is the nearest integer to `n!/e`; the rook
polynomials of the k-discordant boards (EC1 §2.3), which Stanley computes by the transfer-matrix
method (Example 4.7.19), the subject of TransferMatrixMethod; normal ordering in the Weyl algebra.

## Exact supplier contracts

### From Mathlib

- **Finite sums and inclusion–exclusion.** `Finset.sum_powerset_neg_one_pow_card`,
  `Finset.inclusion_exclusion_sum_inf_compl`, `Finset.sum_fiberwise`, `Finset.sum_involution`,
  `Finset.sum_comm`, `Finset.powersetCard`, `Finset.orderEmbOfFin`, `Finset.min'`, `symmDiff`,
  `add_pow`.
- **Differences.** `fwdDiff`, `fwdDiff_iter_eq_sum_shift` (`Algebra/Group/ForwardDiff.lean`).
- **Matrices.** `Matrix.det_apply`, `Matrix.det_succ_row_zero`, `Matrix.IsUpperHessenberg`
  (`LinearAlgebra/Matrix/Hessenberg/Defs.lean`), `Matrix.inv_eq_left_inv`.
- **Polynomials.** `Polynomial`, `Polynomial.aeval`, `Polynomial.eq_of_infinite_eval_eq`,
  `descPochhammer`, `monic_descPochhammer`, `descPochhammer_natDegree`.
- **Combinatorics.** `Equiv.Perm`, `Fintype.card_perm`, `finRotate`, `numDerangements`,
  `Nat.choose`, `Nat.multichoose`, `Nat.stirlingSecond`, `Finpartition`, `YoungDiagram` with
  `rowLen`, `colLen`, `cells`, `card`, `transpose`; `SimpleGraph.fromRel`,
  `SimpleGraph.Subgraph.IsMatching`.
- **Iteration and bijections.** `Nat.find`, `Function.iterate`, `Function.fixedPoints`,
  `Set.BijOn`, `Set.BijOn.equiv`.

Mathlib has no rook numbers, no hit numbers and no involution principle at the pin.

### From Tau Ceti

- **Gaussian binomial coefficients** (`RingTheory/Polynomial/GaussianBinomial/Basic.lean`):
  `TauCeti.gaussianBinomial`, `TauCeti.gaussianBinomial_self`,
  `TauCeti.gaussianBinomial_eq_zero_of_lt`, `TauCeti.gaussianBinomial_one`.
- **Inversions** (`Data/Finset/Inversions.lean`): `Finset.inversions`.
- **Matchings** (`Combinatorics/SimpleGraph/Matching/Polynomial.lean`):
  `SimpleGraph.matchingCount`.
- **Stirling numbers** (`RingTheory/Polynomial/Pochhammer.lean`):
  `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval`.

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

Section 1.1 supplies subset inversion in both directions, `Finset.sum_subset_eq_iff` and
`Finset.sum_superset_eq_iff`, for functions on finite subsets with values in an additive
commutative group. Section 1.2 supplies binomial inversion `sum_choose_eq_iff`.

### From TauCetiRoadmap.MatchingPolynomial

Section 1.1 supplies `matchingCount G k`, the number of matchings with k edges of a simple graph,
as `Set.ncard` of the subgraphs `M` with `M.IsMatching` and k edges.

### From TauCetiRoadmap.WordAndPermutationStatistics

Section 1.1 supplies the descent set of a word over a linear order, zero-indexed, with Stanley's
`D(w)` as its image under `j ↦ j + 1`, and the standardization of words. Section 1.2 supplies
inversions of permutations with `inv(w⁻¹) = inv(w)` and their invariance under standardization.
Section 1.3 supplies the q-multinomial coefficients and the inversion generating function of the
words of a given content. Section 2.1 supplies `α_n(S)` and `β_n(S)` for `S ⊆ {1, …, n − 1}`,
with `α_n(S) = Σ_{T ⊆ S} β_n(T)` and the multinomial formula in the cleared forms
`α_n(S) · ∏_i (s_{i+1} − s_i)! = n!` and `α_n(S) = ∏_i C(s_{i+1}, s_i)`.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the corresponding
statements can be read. It is a reading aid: Axiom's definitions are not prescriptive, and several
differ from this roadmap's conventions (Ferrers boards as lists rather than column-height functions
or Young diagrams, signs as a predicate rather than a sign function, statements over ℚ, the
descent-set determinants absent).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1–1.2 | `Definitions.lean` (property counts), `InclusionExclusion/Basic.lean`, `InclusionExclusion/SubsetIntervalSum.lean` |
| 1.3 | `InclusionExclusion/Determinant.lean` |
| 2.1 | `InclusionExclusion/SignReversingInvolution.lean` |
| 2.2 | `InclusionExclusion/InvolutionPrinciple.lean` |
| 3.1–3.2 | `InclusionExclusion/RookPolynomial.lean` |
| 3.3 | `InclusionExclusion/Menage.lean` |
| 3.4–3.5 | `InclusionExclusion/FerrersBoard.lean`, `InclusionExclusion/ShiftedSequence.lean`, `InclusionExclusion/ShiftedSequenceCount.lean` |

## References

Locators in EC1 refer to the second edition; its page numbers are those of the author's version of
15 July 2011 (https://math.mit.edu/~rstan/ec/), whose theorem and equation numbers agree with the
printed second edition.

- R. P. Stanley, *Enumerative Combinatorics*, vol. 1, 2nd ed., Cambridge University Press, 2012.
  §2.1 (Theorem 2.1.1, (2.1)–(2.10)), §2.2 (Examples 2.2.1, 2.2.3–2.2.5, Propositions 2.2.2 and
  2.2.6, (2.11)–(2.21)), §2.3 (Theorem 2.3.1, Examples 2.3.2–2.3.3, Lemma 2.3.4, Corollary 2.3.5,
  (2.22)–(2.25)), §2.4 (Theorems 2.4.1 and 2.4.4, Corollaries 2.4.2, 2.4.3 and 2.4.5), §2.6
  ((2.30)–(2.34), Example 2.6.1).
- J. Riordan, *An Introduction to Combinatorial Analysis*, Wiley, New York, 1958 (reprinted by
  Princeton University Press, 1980, and Dover, 2002). Chapter 3 (inclusion and exclusion),
  Chapters 7–8 (permutations with restricted position: boards, rook and hit polynomials, the
  ménage problem), pp. 163–168 and 180. <!-- UNVERIFIED: chapter 3 and page numbers; chapters 7–8
  as cited in EC1's Notes -->
- J. R. Goldman, J. T. Joichi and D. E. White, *Rook theory I: Rook equivalence of Ferrers boards*,
  Proc. Amer. Math. Soc. 52 (1975), 485–492.
- T. Mansour and M. Schork, *Commutation Relations, Normal Ordering, and Stirling Numbers*, CRC
  Press, Boca Raton, 2016, p. 39. <!-- UNVERIFIED: page -->
- I. Kaplansky and J. Riordan, *The problem of the rooks and its applications*, Duke Math. J. 13
  (1946), 259–268.
- J. Touchard, *Sur un problème de permutations*, C. R. Acad. Sci. Paris 198 (1934), 631–633.
- P. A. MacMahon, *Combinatory Analysis*, vol. 1, Cambridge University Press, 1915, p. 190.
- R. P. Stanley, *Binomial posets, Möbius inversion, and permutation enumeration*, J. Combin.
  Theory Ser. A 20 (1976), 336–356.
- A. M. Garsia and S. C. Milne, *Method for constructing bijections for classical partition
  identities*, Proc. Nat. Acad. Sci. USA 78 (1981), 2026–2028.
- B. Gordon, *Sieve-equivalence and explicit bijections*, J. Combin. Theory Ser. A 34 (1983),
  90–93. <!-- UNVERIFIED: volume and pages -->
- D. Zeilberger, *Garsia and Milne's bijective proof of the inclusion-exclusion principle*,
  Discrete Math. 51 (1984), 109–110. <!-- UNVERIFIED: volume and pages -->
- Axiom Math, *R. Stanley's Enumerative Combinatorics formalized in Lean 4*,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
