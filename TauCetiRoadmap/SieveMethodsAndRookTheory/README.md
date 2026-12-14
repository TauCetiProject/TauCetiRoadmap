# Roadmap: Sieve methods, rook theory and the involution principle

**Summary.** A sieve counts the objects of a finite set that avoid a list of properties by
counting, with signs, the objects that have at least some of them. This roadmap builds the
classical sieve methods of enumerative combinatorics, following Chapter 2 of Stanley's
*Enumerative Combinatorics*, vol. 1, together with the combinatorics of chessboards that they
were invented for.

The first group of results is inclusion–exclusion for weighted property counts. For a finite set
A of objects, a set S of properties and a weight `w` on A, let `f_=(T)` and `f_≥(T)` be the total
weight of the objects whose set of properties is exactly T, respectively contains T. Then
`f_=(T) = Σ_{Y ⊇ T} (−1)^{#(Y − T)} f_≥(Y)`, and in polynomial form
`Σ_X f_=(X) (y + 1)^{#X} = Σ_Y f_≥(Y) y^{#Y}` over any commutative semiring. When `f_≤(T)`, the
weight of the objects whose properties lie in T, factors along the gaps
`0 = s₀ < s₁ < ⋯ < s_k < s_{k+1} = n` of `T = {s₁, …, s_k} ⊆ {1, …, n}` as
`h · e(s₀, s₁) ⋯ e(s_k, s_{k+1})`, the exact count `f_=(T)` is `h · det [e(s_i, s_{j+1})]`
(Stanley's Proposition 2.2.6). The number of permutations of `{1, …, n}` with descent set exactly S
is the determinant `det [C(n − s_i, s_{j+1} − s_i)]`, and its refinement by inversions is the same
determinant of q-binomial coefficients.

The second group makes the sieve bijective. A sign-reversing involution on a finite signed set
cancels all its non-fixed points in pairs, and the Garsia–Milne involution principle turns two
such involutions and a sign-preserving bijection between their sets into an explicit bijection
between their fixed-point sets. Sieve equivalence turns bijections `X ≃ X̃` and `Y ≃ Ỹ`, for
`Y ⊆ X` and `Ỹ ⊆ X̃` finite, into an explicit bijection `X − Y ≃ X̃ − Ỹ`.

The third group is rook theory. For a board B, a finite set of cells in a product of a set of rows
and a set of columns, `r_k(B)` is the number of ways to place k rooks on B with no two in a row or
a column, and for a board inside an `n × n` square `N_j(B)` is the number of permutations whose
graph meets B in exactly j cells. Then `Σ_j N_j x^j = Σ_k r_k (n − k)! (x − 1)^k`. For the ménage
board this gives Touchard's formula
`M(n) = Σ_k (−1)^k (2n/(2n − k)) C(2n − k, k) (n − k)!` for the number of permutations w of
`{1, …, n}` with `w(i) ≢ i, i + 1 (mod n)` for all i, when `n ≥ 2`. For a Ferrers board with columns of heights
`b₁ ≤ ⋯ ≤ b_m`, `Σ_k r_k (x)_{m−k} = ∏_i (x + b_i − i + 1)`; two Ferrers boards are rook-equivalent
exactly when these factors agree, and the rook-equivalence classes are counted by a product of
multiset coefficients.

The fourth group is Stanley's sieve for unimodal sequences: if `u(n)` is the number of
compositions of n whose parts first weakly increase and then weakly decrease, then
`Σ_n u(n) qⁿ = (Σ_{n ≥ 1} (−1)^{n−1} q^{n(n+1)/2}) ∏_{i ≥ 1} (1 − qⁱ)^{−2}`. The fifth is Stanley's
form of the Lindström–Gessel–Viennot determinant: for lattice paths in `ℕ²` with right and down
steps, a right step at height j weighted `x_j`, the total weight of the nonintersecting families
from `(β_i, γ_i)` to `(α_i, δ_i)` is `det [h_{α_j − β_i}(x_{δ_j}, …, x_{γ_i})]` whenever no other
pairing of sources and sinks admits a nonintersecting family, in particular whenever α, β, γ, δ
are weakly increasing.

The roadmap builds on SymbolicMethodAndCombinatorialClasses, whose subset and binomial inversion
formulas it applies to property counts; on NonintersectingPathsAndLGV, whose abstract
Lindström–Gessel–Viennot lemma it specializes to weighted lattice paths; on MatchingPolynomial,
whose matching numbers are the rook numbers of bipartite boards; and on PermutationStatistics,
which provides descent sets, inversions and q-multinomial coefficients. Ferrers boards are
Mathlib's Young diagrams.

Layer 1 builds inclusion–exclusion for property counts, the symmetric case, the Hessenberg
determinant behind Proposition 2.2.6, and the descent-set determinants. Layer 2 builds
sign-reversing involutions, the involution principle and sieve equivalence. Layer 3 builds rook
and hit numbers, the ménage problem, and Ferrers boards. Layer 4 builds the unimodality predicate,
double partitions and V-partitions, and the generating function of unimodal sequences. Layer 5
builds the weighted right/down grid, the crossing lemma and Stanley's determinant.

## Conventions

- **Properties and weights.** Objects form a finite type `A`; property labels form a type `S`
  with decidable equality; the properties of an object are `P : A → Finset S`. Weights are
  `w : A → G` with `G` an additive commutative monoid, a group wherever a sign appears.
  `f_=(T)`, `f_≥(T)`, `f_≤(T)` are `weightExact P w T`, `weightAtLeast P w T`,
  `weightAtMost P w T` of §1.1. Statements with sums over all subsets of S assume `[Fintype S]`.
- **Coefficients.** Every identity is stated over the most general commutative (semi)ring for
  which it holds, and counts are natural numbers (`Finset.card`, `Fintype.card`, `Set.ncard`).
  No statement is over ℚ: a quotient that Stanley writes, such as `2n/(2n − k) · C(2n − k, k)` or
  `1/(s_{j+1} − s_i)!`, is replaced by an integer form, stated explicitly.
- **Polynomials and series.** Polynomials are Mathlib's `R[X]`, multivariate polynomials
  `MvPolynomial ℕ R`, formal power series `PowerSeries R`; infinite sums and products of series are
  taken in Mathlib's coefficientwise topology `PowerSeries.WithPiTopology`. The falling factorial
  `(x)_i` is Mathlib's `descPochhammer ℤ i`.
- **Binomial coefficients.** `C(a, b)` is `Nat.choose a b`, which is `0` for `b > a`. Where
  Stanley writes `C(a, b)` with `b` a difference that may be negative, and means `0` then, the
  statement says so: the natural-number difference would give `C(a, 0) = 1` instead.
- **Cut sequences.** For `T = {t₁ < ⋯ < t_k}` a finite set of natural numbers and `n ≥ t_k`, the
  cut sequence of `T` in `[0, n]` is `(s₀, …, s_{k+1}) = (0, t₁, …, t_k, n)`, the function
  `cutSeq T n : Fin (k + 2) → ℕ` of §1.3. Determinants indexed by it have rows and columns
  `0, …, k`.
- **Descents.** Descent sets, inversions and the counts `α_n(S)`, `β_n(S)` are those of
  PermutationStatistics: a permutation w of `Fin n` is read as the word `w(0) ⋯ w(n − 1)`, its
  descents are the positions `j` with `j + 1 < n` and `w(j + 1) < w(j)`, and Stanley's descent set
  `D(w) ⊆ {1, …, n − 1}` is their image under `j ↦ j + 1`. Here `S ⊆ {1, …, n − 1}` is read in
  Stanley's indexing.
- **Boards.** A board is `B : Finset (α × β)`, rows in `α` and columns in `β`. A set of cells is
  nonattacking when the two projections are injective on it. The graph of a permutation
  `w : Equiv.Perm α` of a finite type is `{(i, w i)}`, and hit numbers are defined for boards
  `B : Finset (α × α)` with `n = Fintype.card α`. Points on a circle of size m are `Fin m` with
  successor `finRotate m`.
- **Ferrers boards are Young diagrams.** A Ferrers board is the set of cells `μ.cells` of a Mathlib
  `YoungDiagram μ`, rows and columns numbered from `0`, row j of length `μ.rowLen j` (`0` past the
  last row). Stanley draws the Ferrers board of shape `0 ≤ b₁ ≤ ⋯ ≤ b_m` with m columns of heights
  `b_i`; it is the board of the Young diagram with `μ.rowLen j = b_{m−j}` for `j < m`, which has at
  most m nonempty rows, after exchanging rows and columns, and rook numbers are invariant under that
  exchange. So m is any bound for the number of rows `μ.colLen 0`, Stanley's empty columns are the
  rows `j` with `μ.rowLen j = 0`, and Stanley's `s_i = b_i − i + 1` is, for `i = m − j`,
  `s = μ.rowLen j + j + 1 − m`. The staircase `(0, 1, …, m − 1)` is the diagram with
  `μ.rowLen j = m − 1 − j`.
- **Unimodality.** The predicates of §4.1 call the empty list unimodal. Stanley's unimodal
  sequences of weight n are nonempty compositions, so `u(0) = 0`.
- **Partitions.** Partitions are Young diagrams (Mathlib `YoungDiagram`, with
  `YoungDiagram.equivPartition` to `Nat.Partition`); the k-th largest part of μ, zero-indexed and
  `0` past the last part, is `μ.rowLen k`, and the size is `μ.card`. Compositions are Mathlib's
  `Composition n` with parts `Composition.blocks`.
- **Lattice paths.** Paths in `ℕ²` take Stanley's steps `(1, 0)` (right) and `(0, −1)` (down).
  They are the quiver paths of the grid quiver `RightDownGrid` of §5.1, a structure with two
  natural-number coordinates `x`, `y`. A right step from `(i, j)` has weight `X j` in
  `MvPolynomial ℕ R` and a down step weight `1`. Path weights, vertex lists, the path matrix,
  vertex-disjoint families and their total weight `disjointWeight` are those of
  NonintersectingPathsAndLGV (Tau Ceti `TauCeti.Quiver.pathMatrix`,
  `TauCeti.Quiver.IsVertexDisjoint`, `TauCeti.Quiver.disjointWeight`). Source i is `(β_i, γ_i)` and
  sink j is `(α_j, δ_j)`. A family of type σ has its i-th path from source `σ i` to sink i, as in
  that roadmap; Stanley permutes the sinks instead (`B(w(α), β, γ, w(δ))`), which describes the same
  families.

## Layer 1: inclusion–exclusion

### 1.1 Property counts and the sieve formulas

Define, for `P : A → Finset S` and `w : A → G`,

- `weightExact P w T = Σ_{x : P x = T} w x` (`f_=`),
- `weightAtLeast P w T = Σ_{x : T ⊆ P x} w x` (`f_≥`),
- `weightAtMost P w T = Σ_{x : P x ⊆ T} w x` (`f_≤`).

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

*Source:* EC1 §2.1, (2.1)–(2.8), and (2.24)–(2.25) in §2.3; Axiom
`EnumerativeCombinatorics/InclusionExclusion/Basic.lean`.

*Needs:* SymbolicMethodAndCombinatorialClasses §1.1; Mathlib
`Finset.inclusion_exclusion_sum_inf_compl`, `Finset.sum_powerset_neg_one_pow_card`,
`Finset.sum_fiberwise`, `Polynomial.aeval`.

*Suggested form:* `weightExact_eq_sum_superset`, `weightExact_eq_sum_subset`,
`sum_weightExact_mul_X_add_one_pow`, `sum_weightExact_mul_X_pow` and `weightAtLeast_setFamily` in
`Suggested.lean`.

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
  with `m = n − #T`, and in particular `f_=(∅) = Δⁿ b (0)`, with Mathlib's forward difference
  `fwdDiff 1`;
- the inverse of the `(n + 1) × (n + 1)` matrix `[C(j, i)]_{0 ≤ i, j ≤ n}` over any commutative ring
  is `[(−1)^{j − i} C(j, i)]`.

Prove Proposition 2.2.2: let `B_n` and `S_n` be finite types with `#S_n = n` and properties
`P_n : B_n → Finset S_n`, and suppose there is one function `g : ℕ → ℤ` such that for every n and
every `T ⊆ S_n` the number of `x ∈ B_n` lacking at most the properties in T (that is, with
`S_n − T ⊆ P_n x`) is `g(#T)`. Then the number of `x ∈ B_n` with `P_n x = ∅` is `Δⁿ g (0)` for every
n.

Route: (2.3) and (2.4) of §1.1 grouped by `#Y`, with SymbolicMethodAndCombinatorialClasses §1.2
for the passage between the two forms and Mathlib's `fwdDiff_iter_eq_sum_shift` for `Δⁿ`. For
Proposition 2.2.2 apply the second statement to `B_n`, where the number of objects with at least
the properties in a set of size `n − i` is `g(i)`.

*Source:* EC1 §2.1 (symmetric case, (2.9)–(2.10)), Proposition 2.2.2, Examples 2.2.1 and 2.2.3;
Axiom `EnumerativeCombinatorics/InclusionExclusion/Basic.lean`.

*Needs:* §1.1; SymbolicMethodAndCombinatorialClasses §1.2; Mathlib `fwdDiff`,
`fwdDiff_iter_eq_sum_shift`, `Matrix.inv_eq_left_inv`.

*Suggested form:* `weightExact_of_symmetric` and `card_none_eq_fwdDiff_iter` in `Suggested.lean`.

**Checks.**

- Derangements satisfy the hypothesis of Proposition 2.2.2 with `g(i) = i!`, so
  `D(n) = Δⁿ (i ↦ i!) (0)`: `1, 0, 1, 2, 9, 44`, Mathlib's `numDerangements`.
- Permutations of the multiset `{1², 2², …, n²}` with no two equal neighbours, with property i
  "the two i's are adjacent": the symmetric case applies with `b(i) = (n + i)!/2^i`, an integer,
  and gives `h(n) = Σ_i (−1)^{n−i} C(n, i) (n + i)!/2^i = 1, 0, 2, 30, 864` for `n = 0, …, 4`,
  which agrees with direct enumeration. Proposition 2.2.2 does not apply: the number of objects
  lacking at most the properties in T is `(n + #T)!/2^{#T}`, which depends on n.
- `[C(j, i)]_{0 ≤ i, j ≤ 3}` has rows `1 1 1 1`, `0 1 2 3`, `0 0 1 3`, `0 0 0 1`, and its inverse
  has rows `1 −1 1 −1`, `0 1 −2 3`, `0 0 1 −3`, `0 0 0 1`.

### 1.3 Unit Hessenberg determinants and Proposition 2.2.6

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

*Source:* EC1 Proposition 2.2.6 and the discussion before (2.16); Axiom
`EnumerativeCombinatorics/InclusionExclusion/Determinant.lean`.

*Needs:* §1.1; Mathlib `Finset.orderEmbOfFin`, `Matrix.det_apply`, `Matrix.det_succ_row_zero`,
`Matrix.IsUpperHessenberg`.

*Suggested form:* `cutSeq`, `det_unitHessenberg` and `weightExact_eq_mul_det` in
`Suggested.lean`.

**Checks.**

- `k = 0`: `det [f(0, 1)] = f(0, 1)`. `k = 1`: `f(0,1) f(1,2) − f(0,2)`, the terms `Y = {1}` and
  `Y = ∅`.
- A non-unit subdiagonal breaks the expansion: `det [[a, b], [2, c]] = ac − 2b`, while the formula
  gives `ac − b`.
- `T = ∅` in Proposition 2.2.6: the cut sequence is `(0, n)` and both sides are `c · e(0, n)`.

### 1.4 Permutations with a given descent set

Prove, for `S = {s₁ < ⋯ < s_k} ⊆ {1, …, n − 1}` with cut sequence `(s₀, …, s_{k+1})` in `[0, n]`:

- (2.16), with the factorials cleared: `β_n(S) = det [C(s_{j+1}, s_i)]_{0 ≤ i, j ≤ k}`;
- (2.17): `β_n(S) = det [C(n − s_i, s_{j+1} − s_i)]_{0 ≤ i, j ≤ k}`, the entry being `0` when
  `s_{j+1} < s_i`;
- (2.20): `Σ_{D(w) ⊆ S} q^{inv(w)}` is the q-multinomial coefficient
  `[n; s₁ − s₀, s₂ − s₁, …, s_{k+1} − s_k]_q` in `ℤ[q]`, the sum over the permutations w of
  `Fin n`;
- (2.21), in `ℤ[q]`: `β_n(S, q) = Σ_{D(w) = S} q^{inv(w)}` equals `det [[s_{j+1}, s_i]_q]` and
  `det [[n − s_i, s_{j+1} − s_i]_q]`, the q-binomial coefficients of PermutationStatistics §5.1,
  the entry being `0` when `s_{j+1} < s_i`.

Stanley's (2.16) and (2.21) with denominators, `β_n(S) = n! det [1/(s_{j+1} − s_i)!]` over ℚ and
its q-analogue, follow from the first and fourth statements by scaling row i by `s_i!` and column j
by `1/s_{j+1}!`; they are not stated.

Route: Proposition 2.2.6 with `A = Equiv.Perm (Fin n)`, `P w = D(w)` and weight `1` (resp.
`q^{inv(w)}`), so that `f_≤ = α_n` (resp. its q-analogue) and `f_= = β_n`. The multinomial
coefficient `α_n(T) = n!/∏_i (s_{i+1} − s_i)!` of PermutationStatistics §2.1 factors as
`∏_i C(s_{i+1}, s_i)`, which is the hypothesis of Proposition 2.2.6 with `e(i, j) = C(j, i)`, and as
`∏_i C(n − s_i, s_{i+1} − s_i)`, the case `e(i, j) = C(n − i, j − i)` for `i ≤ j` and `0` otherwise;
both satisfy `e(i, i) = 1` and `e(i, j) = 0` for `j < i`.
For (2.20): a permutation w has `D(w) ⊆ S` exactly when `w⁻¹` is a shuffle of the blocks
`[s_i + 1, s_{i+1}]`; standardization identifies the shuffles with the permutations of the multiset
`{1^{s₁ − s₀}, 2^{s₂ − s₁}, …}` preserving inversions, `inv(w) = inv(w⁻¹)` (PermutationStatistics
§1.2), and the inversion generating function of multiset permutations is the q-multinomial
coefficient (PermutationStatistics §5.1). The q-multinomial coefficient factors as products of
q-binomials in the same two ways.

*Source:* EC1 Examples 2.2.4 and 2.2.5, (2.15)–(2.21). Not formalized by Axiom.

*Needs:* §1.3; PermutationStatistics §1.1, §1.2, §2.1, §5.1.

*Suggested form:* `card_descentSet_eq_det_choose` and `card_descentSet_eq_det_choose'` in
`Suggested.lean`.

**Checks.**

- `n = 8`, `S = {1, 5}`: `β_8(S) = 217` (Stanley), with `det [[1, 1, 1], [1, 5, 8], [0, 1, 56]]`
  from `C(s_{j+1}, s_i)` and `det [[8, 56, 1], [1, 35, 1], [0, 1, 1]]` from (2.17), both `217`; and
  `β_8(S, q) = q² + 3q³ + 6q⁴ + 9q⁵ + 13q⁶ + 17q⁷ + 21q⁸ + 23q⁹ + 24q¹⁰ + 23q¹¹ + 21q¹² + 18q¹³
  + 14q¹⁴ + 10q¹⁵ + 7q¹⁶ + 4q¹⁷ + 2q¹⁸ + q¹⁹`.
- For every `n ≤ 6` and every `S ⊆ {1, …, n − 1}`, both determinant forms equal the number of
  permutations of `Fin n` with descent set S, their q-analogues equal `β_n(S, q)`, and (2.20) holds.
- The zero convention matters: for `n = 3`, `S = {1, 2}` (only `w = 321`, so `β = 1`), (2.17) is
  `det [[3, 3, 1], [1, 2, 1], [0, 1, 1]] = 1`; reading `C(n − s_i, s_{j+1} − s_i)` with
  natural-number subtraction puts `C(1, 0) = 1` in place of the `0` and gives `2`.
- `S = ∅`: the identity is the only permutation without descents, and both determinants are
  `1 × 1` with entry `C(n, 0) = C(n − 0, n − 0) = 1`.

### Dependencies

§1.1 uses SymbolicMethodAndCombinatorialClasses §1.1; §1.2 uses §1.1 and
SymbolicMethodAndCombinatorialClasses §1.2; §1.3 uses §1.1; §1.4 uses §1.3 and
PermutationStatistics §§1.1, 1.2, 2.1 and 5.1.

## Layer 2: involutions

### 2.1 Sign-reversing involutions and the combinatorial sieve

Define `IsSignReversingInvolution X Xp τ` for `X Xp : Finset ι` and `τ : ι → ι`: τ maps X into X,
`τ (τ x) = x` on X, for `x ∈ X` with `τ x ≠ x` exactly one of `x`, `τ x` lies in `Xp`, and every
fixed point of τ in X lies in `Xp`. The positive part is `X ∩ Xp`, the negative part `X − Xp`.

Prove:

- weighted cancellation: for `τ` an involution of a finite set X and `f : ι → G` into an additive
  commutative group with `f(τ x) = −f(x)` whenever `τ x ≠ x`,
  `Σ_{x ∈ X} f(x) = Σ_{x ∈ X, τ x = x} f(x)`;
- (2.31): for a sign-reversing involution, `#Fix(τ) = #(X ∩ Xp) − #(X − Xp)`;
- the involution of the combinatorial sieve: for a linear order on a finite S, on the set
  `X = {(x, Y) | Y ⊆ P x}` with positive part `#Y` even, the map
  `(x, Y) ↦ (x, Y Δ {min P x})`, the identity when `P x = ∅` (`toggleMin`), is a sign-reversing
  involution whose fixed points are the `(x, ∅)` with `P x = ∅`;
- Stanley's bijection σ: `M ⊔ N ≃ N'`, where `M = {x | P x = ∅}`,
  `N = {(x, Y) | Y ⊆ P x, #Y odd}`, `N' = {(x, Y) | Y ⊆ P x, #Y even}`, sending `x ∈ M` to `(x, ∅)`
  and `(x, Y) ∈ N` to its image under the involution;
- (2.30): for weights in an additive commutative monoid,
  `f_=(∅) + Σ_{#Y odd} f_≥(Y) = Σ_{#Y even} f_≥(Y)`.

Route: the cancellation is Mathlib's `Finset.sum_involution` applied to the non-fixed points. For
(2.30) sum w over both sides of σ: `Σ_{(x,Y) ∈ N} w x = Σ_{#Y odd} f_≥(Y)` by exchanging the order
of summation, and likewise for `N'`.

*Source:* EC1 §2.6, (2.30)–(2.31); Axiom
`EnumerativeCombinatorics/InclusionExclusion/SignReversingInvolution.lean`.

*Needs:* §1.1; Mathlib `Finset.sum_involution`, `Function.fixedPoints`, `Finset.min'`,
`symmDiff`.

*Suggested form:* `IsSignReversingInvolution`, `IsSignReversingInvolution.card_fixed`,
`sum_eq_sum_fixed_of_involution`, `toggleMin`, `isSignReversingInvolution_toggleMin` and
`weightExact_empty_add_sum_odd` in `Suggested.lean`.

**Checks.**

- `X = {1, 2, 3}`, `τ` swapping 1 and 2 and fixing 3, `Xp = {1, 3}`: `#Fix = 1 = 2 − 1`.
- `S = ∅`: every `P x = ∅`, `N = ∅`, and σ identifies A with `N' = {(x, ∅)}`.
- Toggling `min Y` instead of `min P x` is not an involution: it sends `(x, {i})` to `(x, ∅)`, which
  it fixes.

### 2.2 The involution principle and sieve equivalence

Let `X`, `X'` be finite types with sign-reversing involutions `τ`, `τ'` (positive parts `Xp`,
`Xp'`) and a sign-preserving bijection `f : X ≃ X'` (`f x ∈ Xp' ↔ x ∈ Xp`). Write
`ψ = τ ∘ f⁻¹ ∘ τ' ∘ f`. Define `involutionPrincipleMap τ τ' f`, sending x to `f(ψⁿ x)` for the least
n with `f(ψⁿ x)` fixed by `τ'` (and to `f x` if there is none). Prove that such an n exists for every
`x ∈ Fix τ`, and the involution principle: the map is a bijection from `Fix τ` onto `Fix τ'`
(`Set.BijOn`); provide the resulting `Equiv` (`Set.BijOn.equiv`).

Let `X`, `X'` be types with X finite, `Y ⊆ X`, `Y' ⊆ X'`, `f : X ≃ X'` and `g : Y ≃ Y'`; X and X'
may be the same type. Define the step `s = g⁻¹ ∘ f` where `f x ∈ Y'` and the identity elsewhere
(`sieveStep`), and `sieveEquivalenceMap`, sending x to `f(sⁿ x)` for the least n with
`f(sⁿ x) ∉ Y'`. Prove that for `x ∉ Y` there is exactly one n with `f(s^m x) ∈ Y'` for `m < n` and
`f(sⁿ x) ∉ Y'`, and sieve equivalence: the map is a bijection from `X − Y` onto `X' − Y'`. Prove
(2.34): if `X = X'`, `f = id` and `Y ∩ Y' = ∅`, then the map is `g⁻¹` on `Y'` and the identity on
the rest of `X − Y`.

Route: the graph on `X ⊔ X'` with edges `x — τ x`, `x' — τ' x'` and `x — f x` has maximum degree
two, so its components are paths and cycles; the paths join `Fix τ` to `Fix τ'`, and the iteration
walks along them. Finiteness gives termination: the orbit of x under ψ cannot return to an earlier
point before leaving through a fixed point, by injectivity. Sieve equivalence is the same argument
with `g` in place of the involutions.

*Source:* EC1 §2.6, (2.32)–(2.34) and Example 2.6.1; A. M. Garsia and S. C. Milne (1981); Axiom
`EnumerativeCombinatorics/InclusionExclusion/InvolutionPrinciple.lean`.

*Needs:* §2.1; Mathlib `Nat.find`, `Function.iterate`, `Set.BijOn`, `Set.BijOn.equiv`.

*Suggested form:* `involutionPrincipleMap`, `bijOn_involutionPrincipleMap`, `sieveStep`,
`sieveEquivalenceMap`, `bijOn_sieveEquivalenceMap` and `sieveEquivalenceMap_of_disjoint` in
`Suggested.lean`.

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
- `X = X'`, `τ = τ'`, `f = id`: the map is the identity on `Fix τ`.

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

*Source:* EC1 §2.3; Axiom `EnumerativeCombinatorics/InclusionExclusion/RookPolynomial.lean`.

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

Prove that a nonattacking `C ⊆ α × α` lies in the graph of exactly `(n − #C)!` permutations, and
Theorem 2.3.1: (2.22) `Σ_j N_j x^j = Σ_k r_k(B) (n − k)! (x − 1)^k` in `R[x]` for every commutative
ring R, and (2.23) `N_0 = Σ_k (−1)^k r_k(B) (n − k)!` in ℤ.

Route: (2.24) of §1.1 with `A = Equiv.Perm α`, properties the cells of B, `P w = B ∩ graph(w)` and
weight `1`: `f_≥(C)` is `(n − #C)!` for nonattacking C and `0` otherwise.

*Source:* EC1 Theorem 2.3.1 and Example 2.3.2; Axiom
`EnumerativeCombinatorics/InclusionExclusion/RookPolynomial.lean`.

*Needs:* §§1.1, 3.1; Mathlib `Equiv.Perm`, `Fintype.card_perm`.

*Suggested form:* `hitNumber`, `hitPolynomial` and `hitPolynomial_eq_sum_rookNumber` in
`Suggested.lean`.

**Checks.**

- Stanley's board of §3.1, `n = 4`: `N = 6, 9, 7, 1, 1` and
  `N₄(x) = 4! + 5·3!(x − 1) + 8·2!(x − 1)² + 5·1!(x − 1)³ + (x − 1)⁴ = x⁴ + x³ + 7x² + 9x + 6`.
- The diagonal board: `N_0 = Σ_k (−1)^k C(n, k)(n − k)!` is Mathlib's `numDerangements n`.
- `B = ∅`: `N_0 = n!`, the term `k = 0`.

### 3.3 Consecutive-free subsets and the ménage problem

Define `linearNonconsecutive m k`, the k-subsets of `{0, …, m − 1}` containing no `i` and `i + 1`,
`circularNonconsecutive m k` (`K(m, k)`), the k-subsets T of `Fin m` with
`finRotate m i ∉ T` for `i ∈ T`, and `menageBoard n`, the board
`{(i, i)} ∪ {(i, finRotate n i)}` on `Fin n × Fin n`.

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

*Source:* EC1 Example 2.3.3, Lemma 2.3.4, Corollary 2.3.5; Axiom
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

### 3.4 Ferrers boards

Prove, for a Young diagram μ and any `m ≥ μ.colLen 0`:

- Theorem 2.4.1: `Σ_{k ≤ m} r_k(μ.cells) (x)_{m−k} = ∏_{j < m} (x + μ.rowLen j + j + 1 − m)` in
  `ℤ[x]`;
- Corollary 2.4.2: for the staircase with rows of lengths `m − 1, …, 1, 0`, `r_k = S(m, m − k)` for
  `k ≤ m`, with Mathlib's `Nat.stirlingSecond`; and the bijection behind it: identifying the cell
  `(i, j)` of the staircase with the pair `j < m − 1 − i` of elements of `Fin m`, the map sending a
  nonattacking set C of k cells to the partition of `Fin m` whose blocks are the classes of the
  equivalence relation generated by the pairs of C is a bijection onto the `Finpartition`s of
  `Fin m` with `m − k` parts;
- Corollary 2.4.3: for Young diagrams μ, ν and `m` at least both numbers of rows, `r_k(μ) = r_k(ν)`
  for all k if and only if the multisets `{μ.rowLen j + j | j < m}` and `{ν.rowLen j + j | j < m}`
  are equal.

Route: for `x ∈ ℕ` extend each of the first m rows by x cells on the left; counting the
placements of m rooks, one in each of these rows, from the shortest row up gives the product, and
choosing first the k rooks on the original board gives the sum. Two polynomials over ℤ that agree
at all large natural numbers are equal. Corollary 2.4.2 compares Theorem 2.4.1 (all factors `x`)
with Tau Ceti's `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval` and uses that the
falling factorials `(x)_i` form a basis of `ℤ[x]` (they are monic of degree i). Corollary 2.4.3
is Theorem 2.4.1 and the same basis property.

*Source:* EC1 §2.4, Theorem 2.4.1, Corollaries 2.4.2 and 2.4.3; Axiom
`EnumerativeCombinatorics/InclusionExclusion/FerrersBoard.lean`.

*Needs:* §3.1; Tau Ceti `TauCeti.pow_eq_sum_stirlingSecond_mul_descPochhammer_eval`; Mathlib
`YoungDiagram`, `descPochhammer`, `monic_descPochhammer`, `descPochhammer_natDegree`,
`Nat.stirlingSecond`, `Finpartition`, `Polynomial.eq_of_infinite_eval_eq`.

*Suggested form:* `sum_rookNumber_mul_descPochhammer`, `rookNumber_staircase` and
`rookNumber_eq_iff` in `Suggested.lean`.

**Checks.**

- The single cell, `m = 1`: `(x)_1 + 1 = x + 1`, and the product is `x + 1 + 0 + 1 − 1`.
- The staircase, `m = 3` (rows 2, 1, 0): `r = 1, 3, 1 = S(3,3), S(3,2), S(3,1)`; its only
  nonattacking pair `{(0,1), (1,0)}` corresponds to the pairs `1 < 2` and `0 < 1`, hence to the
  partition `{{0, 1, 2}}` with one block.
- Theorem 2.4.1 holds for every Young diagram with at most 7 cells and every m from its number of
  rows to that number plus 2.
- The square `2 × 2` (rows 2, 2), the rows `3, 1` and the rows `2, 1, 1` have the same rook numbers
  `1, 4, 2`; with `m = 3` their multisets `{rowLen j + j}` are `{2, 3, 2}`, `{3, 2, 2}` and
  `{2, 2, 3}`.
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
`j = m − 1` forced; Stanley's count places the values level by level, each value i in one of the
gaps after the values `i − 1`. Distinct row lengths force the arrangement to rise in unit steps to
its maximum and then weakly decrease, which happens in exactly one way.

*Source:* EC1 Theorem 2.4.4 and Corollary 2.4.5 (the proof of Theorem 2.4.4 is due to P. Leroux);
Axiom `EnumerativeCombinatorics/InclusionExclusion/FerrersBoard.lean`, `ShiftedSequence.lean`,
`ShiftedSequenceCount.lean`.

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

§3.1 uses MatchingPolynomial §1.1; §3.2 uses §§1.1 and 3.1; §3.3 uses §§3.1–3.2; §3.4 uses §3.1;
§3.5 uses §3.4.

## Layer 4: unimodal sequences and V-partitions

### 4.1 Unimodal sequences

Define, for a preorder α:

- `List.IsUnimodal l`: there is a j with `l.take j` weakly increasing and `l.drop j` weakly
  decreasing (Mathlib's `List.SortedLE`, `List.SortedGE`);
- `IsUnimodal f` for `f : ℕ → α`: there is a j with f monotone on `Set.Iic j` and antitone on
  `Set.Ici j`.

Both call constant sequences, and the empty list, unimodal. Prove: for a linear order,
`List.IsUnimodal l` holds exactly when there are no indices `i < j < k` with `l[j] < l[i]` and
`l[j] < l[k]` (no valley); the predicate is preserved by `List.reverse` and by monotone maps of α;
for lists of natural numbers, `List.IsUnimodal l ↔ IsUnimodal (fun i => l.getD i 0)`; a list of
positive elements of a linearly ordered commutative semiring with strict order
(`IsStrictOrderedRing`) that is log-concave, `l[i] · l[i+2] ≤ l[i+1]²`, is unimodal; and the rows of
Pascal's triangle are unimodal.

Route: a valley-free list rises to its first maximum and cannot rise again after it. For
log-concavity, `l[i+1] ≤ l[i]` gives `l[i] · l[i+2] ≤ l[i+1]² ≤ l[i] · l[i+1]`, hence
`l[i+2] ≤ l[i+1]` after cancelling the positive `l[i]`; so the list increases strictly up to its
first non-ascent and weakly decreases after it. For Pascal's rows, Mathlib's
`Nat.choose_le_succ_of_lt_half_left` and Tau Ceti's `Nat.choose_succ_le_of_half_le` give the two
halves directly.

*Source:* EC1 §2.5 (definition of unimodal sequences); Axiom
`EnumerativeCombinatorics/Partition/UnimodalSequence.lean`.

*Needs:* Tau Ceti `Nat.choose_succ_le_of_half_le`; Mathlib `List.SortedLE`, `List.SortedGE`,
`MonotoneOn`, `AntitoneOn`, `IsStrictOrderedRing`, `Nat.choose`,
`Nat.choose_le_succ_of_lt_half_left`.

*Suggested form:* `List.IsUnimodal`, `IsUnimodal`, `List.isUnimodal_iff`,
`List.isUnimodal_iff_getD` and `List.isUnimodal_of_logConcave` in `Suggested.lean`.

**Checks.**

- `[1, 3, 2]` and `[2, 2]` are unimodal; `[2, 1, 2]` is not, the valley at the middle.
- The split form is equivalent to Stanley's `d₁ ≤ ⋯ ≤ d_j ≥ d_{j+1} ≥ ⋯`: for `[1, 2, 3, 1]` the
  split `j = 2` gives `[1, 2]` and `[3, 1]`, and Stanley's peak is at `j = 3`.
- Positivity is needed for log-concavity to imply unimodality: `[1, 0, 0, 1]` is log-concave
  (`1 · 0 ≤ 0²` and `0 · 1 ≤ 0²`) and not unimodal.
- The rows of Pascal's triangle are log-concave, so the last statement covers them.

### 4.2 Double partitions, V-partitions and the sieve

Define:

- `unimodalCompositions n`, the compositions of n whose parts form a nonempty unimodal list;
  `u(n)` is their number, so `u(0) = 0`;
- `doublePartitions n`, the pairs `(μ, ν)` of Young diagrams with `μ.card + ν.card = n`, and
  `d(n)` their number;
- `vPartitions n`, the triples `(c, μ, ν)` with `μ.rowLen 0 ≤ c`, `ν.rowLen 0 ≤ c` and
  `c + μ.card + ν.card = n`, and `v(n)` their number; and for `i ≥ 0` the subset `V^i_n` where
  `c > μ.rowLen 0 > μ.rowLen 1 > ⋯ > μ.rowLen (i − 1)`, so `V^0_n = V_n`;
- the series `θ(q) = Σ_{i ≥ 0} (−1)^i q^{i(i+1)/2}` over a commutative ring
  (`triangularSignSeries`).

The partition series `P(q) = Σ_n p(n) qⁿ` is Mathlib's `Nat.Partition.genFun (fun _ _ => 1)` (the
series `Π_K` of QSeriesPartitionsAndMockModularForms §3.5 is this same term), whose n-th coefficient
is `#(Nat.Partition n)` by `Nat.Partition.coeff_genFun`; the series of partitions with all parts at
most k is `P_k(q) = PowerSeries.mk (fun n => #(Nat.Partition.restricted n (· ≤ k)))`. Neither is
redefined here.

Prove:

- these sets are finite, and `d(n) = Σ_{i + j = n} p(i) p(j)`, that is, (2.29)
  `Σ_n d(n) qⁿ = P(q)²`;
- `P_k(q) · ∏_{i=1}^{k} (1 − qⁱ) = 1`, and (2.26) and its V-analogue:
  `Σ_n u(n) qⁿ = Σ_{k ≥ 1} q^k P_{k−1}(q) P_k(q)` and `Σ_n v(n) qⁿ = Σ_{k ≥ 0} q^k P_k(q)²`;
- the maps `Γ_i : D_{n − C(i,2)} → V^{i−1}_n` for `i ≥ 1` and `n ≥ C(i, 2)`: add `i − 1 − k` to
  row k of μ for `k < i`, obtaining μ'; then `Γ_i(μ, ν)` is `(μ'.rowLen 0, μ' without its first
  row, ν)` if `μ'.rowLen 0 ≥ ν.rowLen 0`, and `(ν.rowLen 0, μ', ν without its first row)`
  otherwise. Prove that `Γ_i` lands in `V^{i−1}_n`, that each element of `V^i_n` has exactly two
  preimages and each element of `V^{i−1}_n − V^i_n` exactly one, and that `V^i_n = ∅` when
  `n < C(i + 1, 2)`;
- the sieve formula `v(n) = Σ_{i ≥ 0, C(i+1,2) ≤ n} (−1)^i d(n − C(i + 1, 2))` and
  Proposition 2.5.1, `Σ_n v(n) qⁿ = θ(q) P(q)²`, over every commutative ring.

Route: the fibre statement gives `#V^{i−1}_n = d(n − C(i, 2)) − #V^i_n`; telescope until
`V^i_n = ∅`. The product `θ P²` has the sieve formula as its coefficients. For (2.26), the
unimodal compositions with largest part k are a partition into parts below k (read backwards)
followed by k and a partition into parts at most k.

*Source:* EC1 §2.5, (2.26)–(2.29) and Proposition 2.5.1; Axiom
`EnumerativeCombinatorics/Partition/DoublePartition.lean`, `UnimodalSequence.lean`.

*Needs:* §4.1; Mathlib `YoungDiagram`, `YoungDiagram.equivPartition`, `Nat.Partition`,
`Nat.Partition.genFun`, `Nat.Partition.coeff_genFun`, `Nat.Partition.restricted`, `Composition`,
`PowerSeries.WithPiTopology`, `Nat.Partition.hasProd_powerSeriesMk_card_restricted`.

*Suggested form:* `unimodalCompositions`, `doublePartitions`, `vPartitions`,
`triangularSignSeries`, `powerSeries_doublePartitions`, `ncard_vPartitions_eq_sum` and
`powerSeries_vPartitions` in `Suggested.lean`.

**Checks.**

- `v(0), …, v(8) = 1, 1, 3, 6, 12, 21, 38, 63, 106`; `v(4) = 12`: one V-partition with root 4, one
  each for `1 3`, `3 1`, `2 1 1`, `1 1 2` and `1 2 1`, two for `2 2` and four for `1 1 1 1`.
- `d(0), …, d(8) = 1, 2, 5, 10, 20, 36, 65, 110, 185`, and the sieve formula gives
  `v(6) = d(6) − d(5) + d(3) − d(0) = 65 − 36 + 10 − 1 = 38`.
- `Γ_1(∅, (1)) = (1, ∅, ∅)` and `Γ_1((1), ∅) = (1, ∅, ∅)`: the V-partition `(1; ∅; ∅) ∈ V^1_1` has
  two preimages.

### 4.3 Unimodal sequences of weight n

Prove Proposition 2.5.2 bijectively: the map from `D_n` to `U_n ⊔ V_n` sending `(μ, ν)` to the
V-partition `(μ.rowLen 0, μ without its first row, ν)` when `μ.rowLen 0 ≥ ν.rowLen 0`, and
otherwise to the composition whose parts are the row lengths of μ in increasing order followed by
those of ν in decreasing order, is a bijection. Hence `u(n) + v(n) = d(n)`,
`Σ_n u(n) qⁿ + Σ_n v(n) qⁿ = P(q)²`, and Corollary 2.5.3:
`Σ_n u(n) qⁿ = (1 − θ(q)) P(q)² = (Σ_{i ≥ 1} (−1)^{i−1} q^{i(i+1)/2}) P(q)²` over every commutative
ring.

Route: the inverse cuts a nonempty unimodal composition just before its first maximal part; the
part before it is weakly increasing with entries below the maximum, so in the second case
`ν.rowLen 0 > μ.rowLen 0`.

*Source:* EC1 Proposition 2.5.2 and Corollary 2.5.3; Axiom
`EnumerativeCombinatorics/Partition/DoublePartitionBijection.lean`.

*Needs:* §§4.1–4.2.

*Suggested form:* `card_unimodal_add_ncard_vPartitions` and `powerSeries_unimodal` in
`Suggested.lean`.

**Checks.**

- `u(1), …, u(8) = 1, 2, 4, 8, 15, 27, 47, 79`, and `u(n) + v(n) = d(n)` for `n ≤ 8`.
- `u(5) = 15`: of the 16 compositions of 5 only `2 1 2` is not unimodal.
- Counting the empty composition as unimodal would give `u(0) = 1` and `u(0) + v(0) = 2 ≠ d(0) = 1`.

### Dependencies

§4.1 uses Mathlib; §§4.2–4.3 use §4.1.

## Layer 5: weighted lattice paths and determinants

### 5.1 The right/down grid

Define the structure `RightDownGrid` of points `⟨x, y⟩` with `x y : ℕ`, the quiver on it with one
arrow `⟨i, j⟩ ⟶ ⟨i + 1, j⟩` (right) and one arrow `⟨i, j + 1⟩ ⟶ ⟨i, j⟩` (down) for all i, j, and
the arrow weights `gridWeight R` in `MvPolynomial ℕ R`, `X j` on the right arrow at height j and `1`
on down arrows, for a commutative semiring R. Define Stanley's
`h(m; γ, δ) = h_m(x_δ, …, x_γ)` (`stanleyH R m γ δ`) for `m ∈ ℤ` and `γ, δ ∈ ℕ`: the complete
homogeneous polynomial `MvPolynomial.hsymm` of degree m on the variables `Icc δ γ`, renamed into
`MvPolynomial ℕ R`, when `m ≥ 0` and `δ ≤ γ`, and `0` otherwise.

Prove: between any two points there are finitely many paths, none when `v.x < u.x` or `u.y < v.y`;
every path from u to v visits each level `x − y` between those of u and v exactly once; the path
generating function: the paths from `⟨b, c⟩` to `⟨a, d⟩` have total weight `h(a − b; c, d)`; with
all `x_j = 1` the number of paths is `C(a − b + c − d, a − b)` when `b ≤ a` and `d ≤ c`, and `0`
otherwise; Stanley's (2.36), the total weight of all families with the i-th path from `⟨β_i, γ_i⟩` to
`⟨α_i, δ_i⟩` is `∏_i h(α_i − β_i; γ_i, δ_i)`.

Route: a path from `⟨b, c⟩` to `⟨a, d⟩` is determined by the heights `c ≥ k₁ ≥ ⋯ ≥ k_{a−b} ≥ d` of
its right steps, (2.35), and its weight is `x_{k₁} ⋯ x_{k_{a−b}}`; these monomials are those of
`h_{a−b}` in `x_d, …, x_c`, each once.

*Source:* EC1 §2.7, (2.35)–(2.36); Axiom `EnumerativeCombinatorics/LatticePath/*.lean`.

*Needs:* NonintersectingPathsAndLGV §1.1; Mathlib `Quiver.Path`, `Quiver.Path.weight`,
`Quiver.Path.vertices`, `MvPolynomial.hsymm`, `MvPolynomial.rename`, `finsum`.

*Suggested form:* `RightDownGrid`, `gridWeight`, `finite_path`, `stanleyH` and
`finsum_path_weight` in `Suggested.lean`.

**Checks.**

- `m = 0` with `γ < δ`: there is no path and the entry is `0`, while
  `hsymm (Icc δ γ) R 0 = 1`; this is why `stanleyH` tests `δ ≤ γ`.
- From `⟨1, 2⟩` to `⟨3, 1⟩`: three paths, of weights `x₂²`, `x₂x₁`, `x₁²`, total `h₂(x₁, x₂)`.
- A path of length zero has weight `1 = h(0; c, c)`.

### 5.2 Crossing paths

Prove the crossing lemma: let P be a path from u to v and Q a path from `u'` to `v'` in the grid,
with `u.x ≤ u'.x`, `u.y ≤ u'.y` (P starts weakly left of and below Q), `v'.x ≤ v.x`, `v'.y ≤ v.y`
(P ends weakly right of and above Q), and with overlapping level ranges,
`u'.x − u'.y ≤ v.x − v.y` and `u.x − u.y ≤ v'.x − v'.y` in ℤ. Then P and Q have a common vertex.

Prove the monotone criterion: if `α, β, γ, δ : Fin n → ℕ` are weakly increasing, then for every
permutation `σ ≠ 1` no family of type σ is vertex-disjoint: no family whose i-th path runs from
`⟨β_{σ i}, γ_{σ i}⟩` to `⟨α_i, δ_i⟩` has pairwise disjoint vertex lists.

Route: every step raises the level `x − y` by one, so each path meets each level of its range in
exactly one point. On the common levels let `e(t)` be the x-coordinate of P minus that of Q; on one
level a larger x means a smaller y. At the first common level `e ≤ 0` and at the last `e ≥ 0`, by
the hypotheses at the start and end points (the crossing step of NonintersectingPathsAndLGV
Layer 2, reflected in `y ↦ −y`), and e changes by at most one from one level to the next, so it
vanishes somewhere. For the criterion, σ has an inversion `i < i'` with `σ i' < σ i`. Take for P
the path from `u = ⟨β_{σ i'}, γ_{σ i'}⟩` to `v = ⟨α_{i'}, δ_{i'}⟩` and for Q the path from
`u' = ⟨β_{σ i}, γ_{σ i}⟩` to `v' = ⟨α_i, δ_i⟩`; monotonicity gives `u ≤ u'` and `v' ≤ v`
coordinatewise. Since both paths exist, `β_{σ i} ≤ α_i`, `δ_i ≤ γ_{σ i}`, `β_{σ i'} ≤ α_{i'}` and
`δ_{i'} ≤ γ_{σ i'}`. Then `β_{σ i} ≤ α_i ≤ α_{i'}` and `δ_{i'} ≤ γ_{σ i'} ≤ γ_{σ i}` give
`u'.x − u'.y ≤ v.x − v.y`, and `β_{σ i'} ≤ β_{σ i} ≤ α_i` and `δ_i ≤ δ_{i'} ≤ γ_{σ i'}` give
`u.x − u.y ≤ v'.x − v'.y`.

*Source:* EC1 Theorem 2.7.1, the parenthetical sufficient condition (stated there with α and β
strictly increasing); Axiom `EnumerativeCombinatorics/LatticePath/CrossingPaths.lean` for a
special case.

*Needs:* §5.1; NonintersectingPathsAndLGV §1.1.

*Suggested form:* `exists_mem_vertices_of_cross` and `not_isVertexDisjoint_of_monotone` in
`Suggested.lean`.

**Checks.**

- The criterion holds for every weakly increasing `α, β, γ, δ` with `n = 2` and values at most 3,
  and with `n = 3` and values at most 2, and every `σ ≠ 1`.
- Ties are allowed: `α = (2, 3)`, `β = (1, 1)`, `γ = (2, 3)`, `δ = (0, 1)` is weakly but not
  strictly increasing in β, and no vertex-disjoint family of the transposed type exists.
- Monotonicity of γ matters: for sources `⟨0, 1⟩`, `⟨1, 0⟩` (`β = (0, 1)`, `γ = (1, 0)`) and sinks
  `⟨1, 0⟩`, `⟨2, 0⟩` (`α = (1, 2)`, `δ = (0, 0)`), the family of type the transposition made of the
  path of length zero at `⟨1, 0⟩` and the path `⟨0, 1⟩ → ⟨1, 1⟩ → ⟨2, 1⟩ → ⟨2, 0⟩` is
  vertex-disjoint.

### 5.3 Stanley's determinant

Prove Theorem 2.7.1: for `α, β, γ, δ : Fin n → ℕ` such that for every permutation `σ ≠ 1` no family
of type σ is vertex-disjoint, the total weight `disjointWeight (gridWeight R) a b` of the
vertex-disjoint families from the sources `a i = ⟨β_i, γ_i⟩` to the sinks `b i = ⟨α_i, δ_i⟩` is
`det [h(α_j − β_i; γ_i, δ_j)]_{i,j}` over every commutative ring R; in particular this holds when
α, β, γ, δ are weakly increasing (§5.2).

Prove Example 2.7.2: for `r, s ∈ ℕ` and a finite set `S ⊆ ℕ × ℕ`, the number of paths from
`⟨0, r⟩` to `⟨s, 0⟩` avoiding S is the determinant, with rows and columns indexed by
`Option S`, whose entry for a source u and a sink v is the number of paths from u to v
(`gridPathCount`), the source and sink of `none` being `⟨0, r⟩` and `⟨s, 0⟩` and those of
`some p` both being p.

Route: by §5.1 the path matrix is `[h(α_j − β_i; γ_i, δ_j)]` and every path set is finite, so
NonintersectingPathsAndLGV §1.2 gives `det = Σ_σ sign σ · disjointWeight (a ∘ σ) b`, and only
`σ = 1` contributes. For Example 2.7.2 at `x_j = 1`, a vertex-disjoint family of type 1 is a path
from `⟨0, r⟩` to `⟨s, 0⟩` avoiding S together with the paths of length zero at the points of S. A
family of another type σ is never vertex-disjoint: the cycle of σ through `none` chains paths
whose consecutive members share an endpoint, and a cycle avoiding `none` would need a closed chain
of right/down paths between distinct points.

*Source:* EC1 Theorem 2.7.1 and Example 2.7.2; I. M. Gessel and X. Viennot (1985); Axiom
`EnumerativeCombinatorics/LatticePath/LindstromGesselViennot.lean`.

*Needs:* §§5.1–5.2; NonintersectingPathsAndLGV §1.2; Tau Ceti `TauCeti.Quiver.pathMatrix`,
`TauCeti.Quiver.disjointWeight`, `TauCeti.Quiver.IsVertexDisjoint`.

*Suggested form:* `disjointWeight_eq_det`, `not_isVertexDisjoint_of_monotone`, `gridPathCount` and
`card_path_avoiding_eq_det` in `Suggested.lean`.

**Checks.**

- Stanley's example `α = (2, 3)`, `β = (1, 1)`, `γ = (2, 3)`, `δ = (1, 0)` illustrates the total
  weight, not the theorem: the vertex-disjoint families of type 1 have total weight
  `x₂x₃² + x₁x₃² + x₁x₂x₃`, but δ decreases and the hypothesis fails. The family of type the
  transposition made of `⟨1, 3⟩ → ⟨2, 3⟩ → ⟨2, 2⟩ → ⟨2, 1⟩` and
  `⟨1, 2⟩ → ⟨1, 1⟩ → ⟨1, 0⟩ → ⟨2, 0⟩ → ⟨3, 0⟩` is vertex-disjoint, of weight `x₀²x₃`, and the
  determinant `h(1; 2, 1) h(2; 3, 0) − h(2; 2, 0) h(1; 3, 1)` is
  `x₂x₃² + x₁x₃² + x₁x₂x₃ − x₀²x₃`, as the lemma of NonintersectingPathsAndLGV §1.2 predicts.
- The same data with `δ = (0, 1)` satisfy the hypothesis (§5.2, weakly increasing with a tie in β):
  the six vertex-disjoint families of type 1 have total weight `x₃ e₂(x₀, x₁, x₂, x₃)`, and so does
  `det [[h(1; 2, 0), h(2; 2, 1)], [h(1; 3, 0), h(2; 3, 1)]]`.
- `n = 1`: the theorem is the path generating function of §5.1.
- Example 2.7.2 with `r = s = 2`, `S = {(1, 1)}`: `det [[6, 2], [2, 1]] = 2`, the two paths along
  the boundary of the square.

### Dependencies

§5.1 uses NonintersectingPathsAndLGV §1.1; §5.2 uses §5.1; §5.3 uses §§5.1–5.2 and
NonintersectingPathsAndLGV §1.2.

## Worked examples

- **Stanley's board** `B = {(1,1), (2,2), (3,3), (3,4), (4,4)}`: rook numbers `1, 5, 8, 5, 1`
  (§3.1), hit numbers `6, 9, 7, 1, 1` (§3.2); it is the disjoint union of the diagonal cells
  `(1,1)`, `(2,2)` and the Ferrers-shaped block on rows 3–4 and columns 3–4, so its rook polynomial
  is `(1 + x)² (1 + 3x + x²)` by §3.1, the last factor the rows `2, 1` of §3.4.
- **The square `2 × 2`**: rook numbers `1, 4, 2` by the rectangle formula (§3.1), by Theorem 2.4.1
  with `m = 2` (`x(x − 1) + 4x + 2 = (x + 1)(x + 2)`), and by the ménage board of `Fin 2`
  (§3.3), which is all of `Fin 2 × Fin 2`: `#K(4, k) = 1, 4, 2`.

## Scope and ownership

This roadmap owns: weighted property counts `f_=`, `f_≥`, `f_≤` with the sieve formulas, their
polynomial forms and the bridge to Mathlib's set-family inclusion–exclusion, the symmetric case and
Proposition 2.2.2, the unit Hessenberg determinant expansion and Proposition 2.2.6, and the
descent-set determinants (2.16)–(2.17) and (2.20)–(2.21) (Layer 1); sign-reversing involutions,
the combinatorial proof of inclusion–exclusion, the involution principle and sieve equivalence
(Layer 2); rook numbers and rook polynomials of boards, hit numbers with Theorem 2.3.1,
consecutive-free subsets of a line and a circle, the ménage problem, Ferrers boards with
Theorems 2.4.1 and 2.4.4 and their corollaries (Layer 3); the unimodality predicates for lists and
sequences, double partitions, V-partitions and the generating functions of §2.5 of EC1 (Layer 4);
the weighted right/down grid with its path generating function, the crossing lemma, Stanley's
determinant Theorem 2.7.1 with the monotone criterion, and Example 2.7.2 (Layer 5). That is, EC1
Chapter 2 except the material below.

Left to named roadmaps: subset and binomial inversion, including Stanley's Theorem 2.1.1 and
(2.9)–(2.10) as inversion formulas, belong to SymbolicMethodAndCombinatorialClasses §§1.1–1.2, and
`n! = Σ C(n, k) D_k` to its §1.3. The derangement numbers, their recurrences (2.13)–(2.14) and the
limit `D(n)/n! → 1/e` are Mathlib's (`numDerangements`, `numDerangements_succ`,
`numDerangements_add_two`, `numDerangements_tendsto_inv_e`); their exponential generating function
belongs to ExponentialFormulaAndLabelledStructures. The abstract Lindström–Gessel–Viennot lemma
belongs to NonintersectingPathsAndLGV §1.2, and its unweighted east/north lattice paths and binomial
determinants to that roadmap's Layer 2. Matching numbers and the matching polynomial belong to
MatchingPolynomial §1.1. Descent sets, inversions, `α_n(S)`, `β_n(S)` and q-multinomial
coefficients belong to PermutationStatistics §§1.1, 1.2, 2.1 and 5.1. Truncated inclusion–exclusion
(the Bonferroni inequalities) is in the Tau Ceti library
(`TauCeti/Combinatorics/Enumerative/Bonferroni.lean`). The partition generating function as an
infinite product is Mathlib's (`Nat.Partition.hasProd_genFun`). Unimodality of the rank sizes of a
poset (Peck orders) is stated in PeckOrdersAndGaussianUnimodality with its own field; this
roadmap's predicates are for lists and sequences. Jacobi–Trudi identities are in the Tau Ceti
library (`TauCeti.diagramSchurPoly_eq_det_hsymmInt`), proved without lattice paths.

Outside this roadmap: the statement that `D(n)` is the nearest integer to `n!/e`; the
k-discordant boards and their rook polynomials (EC1 §2.3, through the
transfer-matrix method of Example 4.7.19, which belongs to TransferMatrixMethod); the exercises of
EC1 Chapter 2.

## Exact supplier contracts

### From Mathlib

- **Finite sums and inclusion–exclusion.** `Finset.sum_powerset_neg_one_pow_card`,
  `Finset.inclusion_exclusion_sum_inf_compl`, `Finset.sum_fiberwise`, `Finset.sum_involution`,
  `Finset.powersetCard`, `Finset.orderEmbOfFin`, `Finset.min'`, `symmDiff`.
- **Differences.** `fwdDiff`, `fwdDiff_iter_eq_sum_shift` (`Algebra/Group/ForwardDiff.lean`).
- **Matrices.** `Matrix.det_apply`, `Matrix.det_succ_row_zero`, `Matrix.IsUpperHessenberg`
  (`LinearAlgebra/Matrix/Hessenberg/Defs.lean`), `Matrix.inv_eq_left_inv`.
- **Polynomials and series.** `Polynomial`, `Polynomial.aeval`,
  `Polynomial.eq_of_infinite_eval_eq`, `descPochhammer`, `monic_descPochhammer`,
  `descPochhammer_natDegree`, `MvPolynomial.hsymm`, `MvPolynomial.rename`, `PowerSeries`,
  `PowerSeries.WithPiTopology`, `Nat.Partition.genFun`, `Nat.Partition.coeff_genFun`,
  `Nat.Partition.hasProd_genFun`, `Nat.Partition.restricted`,
  `Nat.Partition.hasProd_powerSeriesMk_card_restricted`.
- **Combinatorics.** `Equiv.Perm`, `finRotate`, `numDerangements`, `Nat.choose`,
  `Nat.choose_le_succ_of_lt_half_left`,
  `Nat.multichoose`, `Nat.stirlingSecond`, `Finpartition`, `Composition`, `Nat.Partition`,
  `YoungDiagram` with `rowLen`, `colLen`, `cells`, `card`, `transpose`, `equivPartition`;
  `List.SortedLE`, `List.SortedGE`; `SimpleGraph.fromRel`, `SimpleGraph.Subgraph.IsMatching`.
- **Iteration and bijections.** `Nat.find`, `Function.iterate`, `Function.fixedPoints`,
  `Set.BijOn`, `Set.BijOn.equiv`.
- **Quiver paths.** `Quiver.Path`, `Quiver.Path.weight`, `Quiver.Path.vertices`, `finsum`.

Mathlib has no rook numbers, no hit numbers, no unimodality predicate for sequences and no
involution principle at the pin; open Mathlib pull requests were searched for rook polynomials and
unimodal sequences without result.

### From Tau Ceti

- **Paths** (`Combinatorics/NonintersectingPaths/Basic.lean`): `TauCeti.Quiver.pathMatrix`,
  `TauCeti.Quiver.IsVertexDisjoint`, `TauCeti.Quiver.disjointWeight`.
- **Binomial rows** (`Data/Nat/Choose/Unimodal.lean`): `Nat.choose_succ_le_of_half_le`.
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

### From TauCetiRoadmap.NonintersectingPathsAndLGV

Section 1.1 supplies the path matrix, vertex-disjoint families and `disjointWeight` for weighted
quivers. Section 1.2 supplies the Lindström–Gessel–Viennot lemma
`det (pathMatrix w a b) = Σ_σ sign σ • disjointWeight w (a ∘ σ) b` when every path set between a
source and a sink is finite.

### From TauCetiRoadmap.PermutationStatistics

Section 1.1 supplies the descent set `descentSet` of a word over a linear order, zero-indexed,
with Stanley's `D(w)` as its image `descentSubset` under `j ↦ j + 1`, and the standardization of
words. Section 1.2 supplies inversions of permutations with `inv(w⁻¹) = inv(w)` and their
invariance under standardization. Section 2.1 supplies `α_n(S)` and `β_n(S)` (`alphaDescent`,
`betaDescent`) for `S ⊆ {1, …, n − 1}`, with `α_n(S) = Σ_{T ⊆ S} β_n(T)` and the multinomial
formula in the cleared forms `α_n(S) · ∏_i (s_{i+1} − s_i)! = n!` and
`α_n(S) = ∏_i C(s_{i+1}, s_i)`. Section 5.1 supplies q-binomial and q-multinomial coefficients and
the inversion generating function of the words of a given content.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the corresponding
statements can be read. It is a reading aid: Axiom's definitions are not prescriptive, and several
differ from this roadmap's conventions (Ferrers boards as lists rather than Young diagrams,
statements over ℚ, the descent-set determinants and Example 2.7.2 absent).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1–1.2 | `Definitions.lean` (property counts), `InclusionExclusion/Basic.lean`, `InclusionExclusion/SubsetIntervalSum.lean` |
| 1.3 | `InclusionExclusion/Determinant.lean` |
| 2.1 | `InclusionExclusion/SignReversingInvolution.lean` |
| 2.2 | `InclusionExclusion/InvolutionPrinciple.lean` |
| 3.1–3.2 | `InclusionExclusion/RookPolynomial.lean` |
| 3.3 | `InclusionExclusion/Menage.lean` |
| 3.4–3.5 | `InclusionExclusion/FerrersBoard.lean`, `InclusionExclusion/ShiftedSequence.lean`, `InclusionExclusion/ShiftedSequenceCount.lean` |
| 4.1–4.3 | `Partition/UnimodalSequence.lean`, `Partition/DoublePartition.lean`, `Partition/DoublePartitionBijection.lean` |
| 5.1–5.3 | `LatticePath/Splice.lean`, `LatticePath/CrossingPaths.lean`, `LatticePath/LindstromGesselViennot.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics*, vol. 1, 2nd ed., Cambridge University Press, 2012.
  Chapter 2: §2.1 (Theorem 2.1.1, (2.1)–(2.10)), §2.2 (Examples 2.2.1, 2.2.3–2.2.5,
  Propositions 2.2.2 and 2.2.6, (2.11)–(2.21)), §2.3 (Theorem 2.3.1, Examples 2.3.2–2.3.3,
  Lemma 2.3.4, Corollary 2.3.5, (2.22)–(2.25)), §2.4 (Theorems 2.4.1 and 2.4.4, Corollaries 2.4.2,
  2.4.3 and 2.4.5), §2.5 (Propositions 2.5.1–2.5.2, Corollary 2.5.3, (2.26)–(2.29)), §2.6
  ((2.30)–(2.34), Example 2.6.1), §2.7 (Theorem 2.7.1, Example 2.7.2, (2.35)–(2.38)).
- Axiom Math, *R. Stanley's Enumerative Combinatorics formalized in Lean 4*,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- Page numbers for EC1 refer to the author's version of 15 July 2011 (https://math.mit.edu/~rstan/ec/),
  whose theorem and equation numbers agree with the printed second edition; page numbers for EC2
  refer to the 1999 printing.
- A. M. Garsia and S. C. Milne, *Method for constructing bijections for classical partition
  identities*, Proc. Nat. Acad. Sci. USA 78 (1981), 2026–2028.
- I. M. Gessel and X. Viennot, *Binomial determinants, paths, and hook length formulae*, Adv. Math.
  58 (1985), 300–321.
- I. Kaplansky and J. Riordan, *The problem of the rooks and its applications*, Duke Math. J. 13
  (1946), 259–268.
- J. R. Goldman, J. T. Joichi and D. E. White, *Rook theory I: Rook equivalence of Ferrers boards*,
  Proc. Amer. Math. Soc. 52 (1975), 485–492.
- J. Touchard, *Sur un problème de permutations*, C. R. Acad. Sci. Paris 198 (1934), 631–633.
