# Roadmap: minimal realizations of linear systems

**Summary.** A discrete-time linear system `x(k+1) = A x(k) + B u(k)`, `y(k) = C x(k)` over a
field `K` responds to a unit input pulse with the Markov parameters `C B, C A B, C A² B, …`, a
sequence of `p × m` matrices. Realization theory asks which sequences arise this way, how small
the state space can be, and how to recover a small triple `(A, B, C)` from the sequence. This
roadmap answers these questions over an arbitrary field, for arbitrary finite numbers of inputs
and outputs (possibly none), by way of the block Hankel matrices whose `(i, j)` block is the
`(i + j)`-th Markov parameter. The least dimension of a realization is the McMillan degree.

The headline theorems are these.

- *Realizability.* A Markov sequence has a realization if and only if the ranks of its block
  Hankel matrices are bounded, if and only if it satisfies a linear recursion with scalar
  coefficients, if and only if its generating series is rational; a recursion of order `d` gives
  a controllable realization of dimension `d m` and an observable one of dimension `d p`.
- *The Hankel rank is the McMillan degree.* If `r` is the McMillan degree, every block Hankel
  matrix has rank at most `r`, and every one with at least `r` block rows and at least `r` block
  columns has rank exactly `r`.
- *Ho's construction.* If the sequence has a realization of dimension at most `N`, with `N ≥ 1`,
  and the `N × N` block Hankel matrix of rank `r` is factored as `O R` through `r` columns, then
  exactly one `r × r` matrix `A` satisfies `O A R = H⁺`, the Hankel matrix of the shifted
  sequence, and with the first block column of `R` and the first block row of `O` it is a
  controllable and observable realization.
- *Minimal realizations.* A realization has the least dimension if and only if it is
  controllable and observable, and a controllable and observable realization is related to every
  realization of the same sequence on the same state space `Fin r` by exactly one invertible
  change of coordinates `T` (`T A₁ = A₂ T`, `T B₁ = B₂`, `C₁ = C₂ T`). The uniqueness is a
  consequence of the Tau Ceti library.
- *Kronecker's theorem.* A scalar sequence whose generating series is `P/Q` with `P ≠ 0`, `P`
  and `Q` coprime and `Q(0) ≠ 0` has McMillan degree `max(deg Q, deg P + 1)`, and its Hankel
  matrices of every size `N` at least that degree have exactly that rank.

Layer 3 also proves the partial realization theorem (data `D₀, …, D_{2n−1}` whose
Hankel matrices `H_{n,n}`, `H_{n+1,n}`, `H_{n,n+1}` all have rank `n` begin exactly one sequence
with a realization of dimension `n`), and, with one input or one output, that the least order of
a recursion is the McMillan degree, attained by exactly one recursion, the one given by the
characteristic polynomial of every realization of that dimension. That sequences with realizations
of dimensions `n₁` and `n₂` agree as soon as their first `n₁ + n₂` terms do is recorded there as
a consequence of the Tau Ceti library.

The roadmap uses the controllability and observability of the Tau Ceti library, with its Kalman
rank condition, its invariance under changes of coordinates and its duality, and it builds on
LinearSystemsAndControl, whose Kalman decomposition enters the proof that the Hankel rank is the
McMillan degree. Layer 1 defines realizations, block Hankel matrices and recursions and
proves realizability; Layer 2 proves the rank theorem, Ho's construction and the characterization
of minimal realizations, and records their uniqueness; Layer 3 treats finite data, minimal
recursions and Kronecker's theorem.

## Conventions

- `K` is a field; `m` and `p` are finite types indexing inputs and outputs, possibly empty. A
  Markov sequence is `M : ℕ → Matrix p m K`, indexed from `0`.
- A triple `(A, B, C)` with `A : Matrix n n K`, `B : Matrix n m K`, `C : Matrix p n K` realizes
  `M` when `C * A ^ k * B = M k` for every `k : ℕ`; so `M 0 = C * B`. Sontag indexes the same
  sequence from `1`, with `A_i = C A^{i−1} B`.
- `realizationDims M` is the set of `d : ℕ` for which a triple with state type `Fin d` realizes
  `M`. Any finite state type can be renumbered by `Fintype.equivFin`, so a realization with state
  type `n` puts `Fintype.card n` in this set. The McMillan degree is its least element, when the
  set is nonempty; statements carry `IsLeast (realizationDims M) r` rather than a degree function.
- `blockHankel M s t : Matrix (Fin s × p) (Fin t × m) K` has entry `M (i + j) a b` at
  `((i, a), (j, b))`. For `s = 0` or `t = 0` it is empty, of rank `0`. Ranks are Mathlib's
  `Matrix.rank`.
- `IsRecursion M d α` means `M (k + d) = ∑ j, α j • M (k + j)` for every `k`, with
  `α : Fin d → K`. A recursion of order `0` says `M = 0`. Entrywise this is Mathlib's
  `LinearRecurrence.IsSolution` for the recurrence `⟨d, α⟩`; the matrix form is kept because the
  coefficients are shared by all entries.
- The generating series of `M` is the matrix of power series `∑ₖ M k Xᵏ`; it is rational when
  one polynomial `Q` with `Q.coeff 0 ≠ 0` makes every entry series times `Q` a polynomial. With
  `X` standing for `s⁻¹`, Sontag's generating series `∑_{i ≥ 1} A_i s^{−i}` (Section 6.7) is `X`
  times ours, so the two notions of rationality agree.
- The reachable subspace, controllability, the unobservable subspace and observability are Tau
  Ceti's `Matrix.reachableSubspace`, `Matrix.IsControllable`
  (`TauCeti/LinearAlgebra/Matrix/Control/Reachable.lean`), `Matrix.unobservableSubspace` and
  `Matrix.IsObservable` (`TauCeti/LinearAlgebra/Matrix/Control/Observability.lean`): `(A, B)` is
  controllable when the columns of the matrices `A ^ k * B` span `n → K`, and `(A, C)` is
  observable when `C * A ^ k * x = 0` for every `k` forces `x = 0`. They are the definitions of
  LinearSystemsAndControl 1.1 and 2.1.

## Layer 1: realizations, Hankel matrices, recursions

### 1.1 Definitions

`IsRealization M A B C`; `realizationDims M`; `blockHankel M s t`; `IsRecursion M d α`; all as
in the Conventions.

The factorization behind everything below: if `(A, B, C)` realizes `M`, then
`blockHankel M s t = O_s R_t`, where `O_s` stacks `C, C A, …, C A^{s−1}` and `R_t` places
`B, A B, …, A^{t−1} B` side by side (Sontag, Lemma 6.5.5, p. 285). Hence the rank of every
block Hankel matrix is at most the dimension of every realization (Sontag, Corollary 6.5.6,
p. 285), by `Matrix.rank_mul_le_left` and `Matrix.rank_le_card_width`. Shifting the sequence
inserts `A`: `blockHankel (fun k => M (k + 1)) s t = O_s A R_t` (Sontag, (6.20), p. 285).

### Examples

- The Fibonacci sequence `0, 1, 1, 2, 3, …` (`p = m = 1`) is realized by `A = [[1, 1], [1, 0]]`,
  `B = (0, 1)ᵀ`, `C = (1, 0)` and satisfies the recursion of order `2` with `α = (1, 1)`.
- For `A = 0`, `B = C = I₂` the sequence is `I₂, 0, 0, …`; every block Hankel matrix with at
  least one block row and one block column has rank `2`.

### 1.2 The controllability and observability forms

`exists_isRealization_of_isRecursion`: if `IsRecursion M d α`, there is a realization with state
type `Fin d × m` that is controllable, and one with state type `Fin d × p` that is observable.

Route (Sontag, Lemma 6.6.4 and Remark 6.6.5, pp. 292–293). Observability form, state type
`Fin d × p`: `A` maps block `i + 1` to block `i` (`A ((i, a), (i + 1, a)) = 1`) and has last block
row `(α 0 • 1, …, α (d−1) • 1)`; `B` has blocks `M 0, …, M (d−1)`; `C` selects block `0`. Then
`C A^i` selects block `i` for `i < d`, so `C A^i x = 0` for all `i < d` forces `x = 0` and `(A, C)`
is observable. By induction on `k`, block `i` of `A^k B` is `M (k + i)`: for `i < d − 1` the shift
moves block `i + 1` up, and for the last block the recursion gives
`∑ j, α j • M (k + j) = M (k + d)`. With `i = 0` this is `C A^k B = M k`. The controllability form
is the observability form of the transposed sequence `k ↦ (M k)ᵀ`, which satisfies the same
recursion, transposed: `(Aᵀ, Cᵀ, Bᵀ)` with state type `Fin d × m` realizes `M`, and it is
controllable by Tau Ceti's duality `Matrix.isObservable_iff_isControllable_transpose`, applied to
the observable pair.

**Checks.**
- For `d = 0` both state types are empty and `M = 0`; the empty triple realizes `M` and is
  controllable and observable.
- For `M k = C₀ A₀^k B₀` with `A₀ = [[1, 1], [0, 2]]`, `B₀ = (0, 1)ᵀ`, `C₀ = I₂` (`p = 2`,
  `m = 1`) and `α = (−2, 3)` from `charpoly A₀ = X² − 3X + 2`, the controllability form of
  dimension `2` reproduces `M 0, …, M 11` exactly, and its matrix `[B, A B]` is `I₂`.

*Needs:* 1.1; Tau Ceti `Matrix.isObservable_iff_isControllable_transpose`; Mathlib
`Matrix.transpose_mul`, `Matrix.transpose_pow`.

### 1.3 Realizability

`tfae_realizable`: for every `M` the following are equivalent: `(realizationDims M).Nonempty`;
the ranks of `blockHankel M N N` for `N : ℕ` are bounded above; `M` satisfies a recursion; the
generating series of `M` is rational. (Sontag, Theorem 28, p. 288; Proposition 6.6.1, p. 290;
Proposition 6.7.1, p. 298.)

Route. *(i) ⇒ (ii):* by 1.1 every rank is at most the dimension of a realization.
*(ii) ⇒ (iii):* each entry sequence `k ↦ M k a b` has scalar Hankel matrices that are
submatrices of `blockHankel M N N` (`Matrix.rank_submatrix_le`), so their ranks are bounded, by
`ρ` say. For a scalar sequence `s` and `L : ℕ`, let `Z_L ⊆ K^{ρ+1}` be the set of `β` with
`∑_{j ≤ ρ} β_j s_{i+j} = 0` for all `i < L`. These are the kernels of the matrices
`(s_{i+j})_{i<L, j≤ρ}`, submatrices of Hankel matrices of rank at most `ρ` with `ρ + 1` columns,
so each `Z_L` is nonzero; they decrease in `L`, so their dimensions are eventually constant and
the chain is eventually constant, equal to a nonzero subspace contained in every `Z_L` (Sontag,
Remark 6.5.12, p. 288, uses the same decreasing chain of kernels of truncated columns). A nonzero
`β` there, with `e` the largest index with `β_e ≠ 0`, gives
`s_{i+e} = −∑_{j<e} (β_j / β_e) s_{i+j}` for all `i`: the polynomial
`q = X^e + ∑_{j<e} (β_j/β_e) X^j` annihilates `s` under the shift. The product of these monic
polynomials over all entries `(a, b)` is monic and annihilates every entry, which is a
recursion of `M` of order its degree. *(iii) ⇒ (i):* 1.2, renumbering `Fin d × m` by
`Fintype.equivFin` (`Matrix.reindex`). *(i) ⇒ (iii):* for a realization on `Fin n`,
Cayley–Hamilton (`Matrix.aeval_self_charpoly`) writes `A^n = −∑_{j<n} c_j A^j` with
`c_j = A.charpoly.coeff j` (the characteristic polynomial is monic of degree `n`,
`Matrix.charpoly_monic`, `Matrix.charpoly_natDegree_eq_dim`); multiplying by `C A^k` on the left
and `B` on the right gives the recursion of order `n` with `α j = −c_j`. *(iii) ⇒ (iv):* for a
recursion of order `d` take `Q = 1 − ∑_{j<d} α_j X^{d−j}`; the coefficient of `X^{k+d}` in
`Q · ∑ M_i X^i` is `M (k + d) − ∑_j α_j M (k + j) = 0`, so every entry of the product is a
polynomial of degree less than `d` (`PowerSeries.coeff_mul`, `Polynomial.coeff_coe`).
*(iv) ⇒ (iii):* let `Q = ∑_{j ≤ q} Q_j X^j` with `Q_0 ≠ 0` and let every entry product have degree
at most `e`. For `k > e` the coefficient of `X^k` gives `∑_{j ≤ q} Q_j M (k − j) = 0`. With
`d = max q (e + 1)`, for every `k ≥ 0` the index `k + d` exceeds `e` and `k + d − j ≥ k` for
`j ≤ q`, so `M (k + d) = −∑_{1 ≤ j ≤ q} (Q_j / Q_0) M (k + d − j)`: a recursion of order `d`.

**Checks.**
- `M = 0`: the empty realization, all ranks `0`, the recursion of order `0`, and `Q = 1`.
- The rational sequence `s_k = 2^{k²}` has no realization over `ℚ`: a recursion of order `d` with
  coefficients `α` gives `|s_k| ≤ c (1 + ∑ |α_j|)^k` for a constant `c`, which `2^{k²}` exceeds.
  Consistently, its `N × N` Hankel determinants are nonzero for `N = 1, …, 5`.

*Needs:* 1.1, 1.2; Mathlib `Matrix.rank_submatrix_le`, `Matrix.rank_mul_le_left`,
`Matrix.rank_le_card_width`, `Matrix.aeval_self_charpoly`, `Matrix.charpoly_monic`,
`Matrix.charpoly_natDegree_eq_dim`, `Matrix.reindex`, `Fintype.equivFin`,
`PowerSeries.coeff_mul`, `Polynomial.coeff_coe`.

### Examples

- The natural numbers `1, 2, 3, …` satisfy `s_{k+2} = 2 s_{k+1} − s_k`; their generating series is
  `1/(1 − X)²`.
- `s = 0, 1, 0, 0, …` satisfies the recursion of order `2` with `α = (0, 0)`; its series is the
  polynomial `X`, with `Q = 1`.

### Dependencies

Layer 1 uses Tau Ceti's controllability, observability and duality, and Mathlib's ranks,
characteristic polynomials and power series. It uses no section of another roadmap.

## Layer 2: the Hankel rank and Ho's construction

### 2.1 The Hankel rank is the McMillan degree

`rank_blockHankel_of_isLeast`: if `IsLeast (realizationDims M) r`, then
`(blockHankel M s t).rank ≤ r` for all `s, t`, and `(blockHankel M s t).rank = r` whenever
`r ≤ s` and `r ≤ t`. (Sontag, Theorem 27 part 2 with Corollaries 6.5.6 and 6.5.7, pp. 285–286.)

Route. The bound is 1.1. Let `(A, B, C)` on `Fin r` realize `M`. *It is controllable.* Otherwise
LinearSystemsAndControl 1.6
(`TauCetiRoadmap.LinearSystemsAndControl.exists_kalmanDecomposition`) gives coordinates
`P` in which `P⁻¹ A P = fromBlocks A₁₁ A₁₂ 0 A₂₂` and `P⁻¹ B = fromRows B₁ 0`, with `A₁₁` of size
`r₁` equal to the dimension of the reachable subspace, so `r₁ < r`
(`Submodule.eq_top_of_finrank_eq`). Block triangularity gives
`(P⁻¹ A P)^k (P⁻¹ B) = fromRows (A₁₁^k B₁) 0`, so with `C P = (C₁, C₂)`, `C A^k B = C₁ A₁₁^k B₁` and
`(A₁₁, B₁, C₁)` realizes `M` with `r₁ < r` states, against minimality. *It is observable.* Otherwise
apply the same decomposition to `(Aᵀ, Cᵀ)`, which is not controllable by Tau Ceti's
`Matrix.isObservable_iff_isControllable_transpose`; transposing, `M k = ((M k)ᵀ)ᵀ` is realized
with fewer than `r` states. *Ranks.* Observability gives, by Tau Ceti's
`Matrix.isObservable_iff_injective`, that `x ↦ (C A^i x)_{i<r}` is injective, so `O_s` has
trivial kernel for `s ≥ r` (`Matrix.ker_mulVecLin_eq_bot_iff`); controllability gives, by Tau
Ceti's Kalman rank condition `Matrix.isControllable_iff_rank_ctrbMatrix`, that
`[B, …, A^{r−1} B]` has rank `r`, so `R_t` has rank `r` for `t ≥ r` (its columns contain those of
the controllability matrix and lie in the `r`-dimensional state space). An injective `O_s`
preserves the rank of `R_t` (`LinearMap.finrank_range_of_inj` applied to the range of `R_t`, with
`Matrix.mulVecLin_mul`), so `rank (O_s R_t) = r`.

**Checks.**
- The rank can drop below `r` when `s < r`: `s = 0, 0, 1, 0, 0, …` has `r = 3` (by 3.4, with
  `P = X²`, `Q = 1`) and `blockHankel` of size `1 × 1` is `[0]`, of rank `0`.
- Sixty random triples over each of `ℚ` (entries in `[−2, 2]`), `𝔽₂` and `𝔽₃`, of dimensions
  `0` to `4` with `m, p ∈ {1, 2}`, with `r` read off as the rank of the Hankel matrix with one
  more block row and column than the dimension: for all `s, t` up to the dimension plus `2` the
  exact ranks are at most `r` and equal `r` when `s, t ≥ r`.

*Needs:* 1.1; LinearSystemsAndControl 1.6; Tau Ceti `Matrix.isControllable_iff_rank_ctrbMatrix`,
`Matrix.isObservable_iff_isControllable_transpose`, `Matrix.isObservable_iff_injective`; Mathlib
`Matrix.fromBlocks`, `Matrix.fromRows`, `Submodule.eq_top_of_finrank_eq`,
`Matrix.ker_mulVecLin_eq_bot_iff`, `Matrix.mulVecLin_mul`, `LinearMap.finrank_range_of_inj`,
`Matrix.rank_eq_finrank_range_toLin`, `Matrix.rank_mul_le_left`, `Matrix.rank_le_card_width`.

### 2.2 Ho's construction

`existsUnique_mul_mul_eq_blockHankel_succ`: let `(A₀, B₀, C₀)` with finite state type `n` realize
`M`, let `Fintype.card n ≤ N` and `0 < N`, let `r` be the rank of `blockHankel M N N` and let
`O : Matrix (Fin N × p) (Fin r) K`, `R : Matrix (Fin r) (Fin N × m) K` satisfy
`O * R = blockHankel M N N`. Then exactly one `A : Matrix (Fin r) (Fin r) K` satisfies
`O * A * R = blockHankel (fun k => M (k + 1)) N N`, and for it, with `B` the first block column
`R (·, (0, ·))` and `C` the first block row `O ((0, ·), ·)`, `(A, B, C)` realizes `M` and is
controllable and observable. (De Schutter, Section 3.3.2, p. 11, where it is stated without
proof; Ho and Kalman's construction.)

Route. *Proved here.* `realizationDims M` contains `Fintype.card n` (renumber the state type by
`Fintype.equivFin` and `Matrix.reindex`); let `r'` be its least element (`Nat.sInf_mem`) and
`(A*, B*, C*)` on `Fin r'` a realization. By 2.1, `r = r'`, since
`r' ≤ Fintype.card n ≤ N`. By 1.1, `H = blockHankel M N N` factors as `O*_N R*_N` through `Fin r`,
where `O*_N` stacks the `N` block rows `C* A*^i` and `R*_N` places the `N` blocks `A*^i B*` side by
side. Both factorizations of `H` pass through `Fin r`, whose cardinality is the rank of `H`, so
Tau Ceti's `Matrix.exists_unit_eq_mul_of_rank_factorization` gives a unit `T` with `O = O*_N T`
and `R = T⁻¹ R*_N`, that is `R*_N = T R`. A product of rank `r` through `r` inner columns has
both factors of rank `r` (`Matrix.rank_mul_le_left`, `Matrix.rank_mul_le_right`,
`Matrix.rank_le_card_width`), so `O` is injective (`Matrix.ker_mulVecLin_eq_bot_iff`) and `R` maps
onto `Fin r → K`. By 1.1,
`blockHankel (fun k => M (k + 1)) N N = O*_N A* R*_N = O (T⁻¹ A* T) R`, so `A = T⁻¹ A* T` is a
solution; any two solutions agree because `O` is injective and `R` maps onto `Fin r → K`. The first
block column of `R = T⁻¹ R*_N` is `T⁻¹ B*`, the first block row of `O` is `C* T`, so `(A, B, C)` is
similar to `(A*, B*, C*)` and realizes `M`. Controllability transfers by Tau Ceti's
`Matrix.isControllable_units_conj_iff` (with `G = 1`, `F = 0`), and observability by
`Matrix.isObservable_iff_isControllable_transpose` and the same invariance applied to the
transposed pair.

**Checks.**
- The hypothesis `Fintype.card n ≤ N` is needed: `s = 0, 1, 0, 0, …` is realized on two states
  (`A = [[0, 1], [0, 0]]`, `B = (0, 1)ᵀ`, `C = (1, 0)`), and for `N = 1` the Hankel matrix `[0]`
  has rank `0`; with the factorization through `Fin 0`, the only (empty) `A` gives
  `O A R = 0 ≠ [1] = H⁺`, so no `A` exists (the empty triple realizes `0`, not `s`).
- The rank hypothesis is needed for uniqueness: for `M = 0`, `N = 1`, `p = m = 1`, `r = 1` and
  `O = R = 0`, every `1 × 1` matrix `A` satisfies `O A R = 0`.
- The triples of the Check of 2.1, with `N = max n 1`, `n + 1` and `n + 2`, and the factorization
  from the reduced row echelon form of `H` composed with a random invertible change `O T, T⁻¹ R`:
  solving `O X = H⁺` and then `A R = X` gives an `A` with `O A R = H⁺`, `O` and `R` have rank `r`,
  and `(A, B, C)` reproduces the first `2 n + 6` terms exactly and is controllable and observable,
  in all `381` instances with `r > 0`; when `r = 0` the sequence is zero.

*Needs:* 1.1, 2.1; Tau Ceti `Matrix.exists_unit_eq_mul_of_rank_factorization`,
`Matrix.isControllable_units_conj_iff`, `Matrix.isObservable_iff_isControllable_transpose`; Mathlib
`Fintype.equivFin`, `Matrix.reindex`, `Nat.sInf_mem`, `Matrix.rank_mul_le_left`,
`Matrix.rank_mul_le_right`, `Matrix.rank_le_card_width`, `Matrix.ker_mulVecLin_eq_bot_iff`.

### 2.3 Minimal realizations: controllability, observability and uniqueness

`isLeast_realizationDims_iff`: if `(A, B, C)` on `Fin r` realizes `M`, then
`IsLeast (realizationDims M) r` holds if and only if `(A, B)` is controllable and `(A, C)` is
observable.

`existsUnique_similarity`: if `(A₁, B₁, C₁)` and `(A₂, B₂, C₂)` on `Fin r` both realize `M`
and `(A₁, B₁, C₁)` is controllable and observable, then exactly one
`T : Matrix (Fin r) (Fin r) K` has `IsUnit T.det` and satisfies `T * A₁ = A₂ * T`,
`T * B₁ = B₂` and `C₁ = C₂ * T`. Nothing is assumed of the second triple: it has the same
dimension `r`, which is least by the first theorem, so it is controllable and observable as well.
Two controllable and observable realizations of `M` have the same dimension, since by the first
theorem both dimensions are the least element of `realizationDims M` (`IsLeast.unique`); so the
second theorem covers every pair of controllable and observable realizations with state types
`Fin r₁` and `Fin r₂`. The second theorem is a consequence of Tau Ceti and not a target; proved
in `Suggested.lean`.

(Sontag, Theorem 27 parts 2 and 3, p. 286, and Remark 6.5.10, p. 287, for the uniqueness of `T`.
Part 1 of Theorem 27, Corollary 6.5.4, p. 284, says that a realizable sequence has a
controllable and observable realization; here that is 2.2.)

Order of the arguments: the direction "least ⇒ controllable and observable" rests on 2.1, which
proves its own minimality step through the Kalman decomposition and does not use this section;
the converse uses only 1.1; the proof of the second theorem uses neither.

Route. Notation: for a triple on `Fin r`, `O_r` stacks `C, C A, …, C A^{r−1}` and `R_r` places
`B, A B, …, A^{r−1} B` side by side, as in 1.1, so that `blockHankel M r r = O_r R_r`. The
controllability matrix `Matrix.ctrbMatrix A B` of Tau Ceti has the same columns as `R_r`,
indexed by `Fin (Fintype.card (Fin r)) × m` instead of `Fin r × m` (`Fintype.card_fin`), so the
two have the same rank (`Matrix.rank_submatrix_le` in both directions). Since
`(C A^i)ᵀ = (Aᵀ)^i Cᵀ` (`Matrix.transpose_mul`, `Matrix.transpose_pow`), the same holds for
`O_rᵀ` and `ctrbMatrix Aᵀ Cᵀ`.

*First theorem, ⇒.* By 2.1, `blockHankel M r r` has rank `r`. As `O_r R_r` it has rank at most
`rank R_r` and at most `rank O_r` (`Matrix.rank_mul_le_right`, `Matrix.rank_mul_le_left`), and
`R_r` has `r` rows, `O_r` has `r` columns (`Matrix.rank_le_card_height`,
`Matrix.rank_le_card_width`). So `ctrbMatrix A B` has rank `r = Fintype.card (Fin r)` and `(A, B)`
is controllable by Tau Ceti's `Matrix.isControllable_iff_rank_ctrbMatrix`. Likewise
`ctrbMatrix Aᵀ Cᵀ` has rank `r` (`Matrix.rank_transpose`), so `(Aᵀ, Cᵀ)` is controllable and
`(A, C)` is observable by Tau Ceti's `Matrix.isObservable_iff_isControllable_transpose`.

*First theorem, ⇐.* By `Matrix.isControllable_iff_rank_ctrbMatrix`, `R_r` has rank `r`, the
dimension of `Fin r → K`, so `R_r.mulVecLin` is onto (`Submodule.eq_top_of_finrank_eq`,
`LinearMap.range_eq_top`; `Matrix.rank` is the dimension of the range of `mulVecLin`). By Tau
Ceti's `Matrix.isObservable_iff_injective` the map `x ↦ (C A^i x)_{i<r}` is injective; it is
`O_r.mulVecLin` after identifying `Fin (Fintype.card (Fin r)) → p → K` with `Fin r × p → K`, so
`O_r.mulVecLin` is injective. Hence the range of `(O_r R_r).mulVecLin` is the range of
`O_r.mulVecLin` (`Matrix.mulVecLin_mul`, `LinearMap.range_comp_of_range_eq_top`), of dimension `r`
(`LinearMap.finrank_range_of_inj`): `blockHankel M r r` has rank `r`. Every realization of `M` on
`Fin d` gives `r ≤ d` by the bound of 1.1, and `r ∈ realizationDims M` by hypothesis.

*Second theorem* (the proof in `Suggested.lean`). Let `O_i` be the transpose of
`Matrix.ctrbMatrix A_iᵀ C_iᵀ` (block rows `C_i A_i^k`) and `R_i = Matrix.ctrbMatrix A_i B_i`
(block columns `A_i^l B_i`), for `k, l < r`. The block `(k, l)` of `O_i A_i^j R_i` is
`M (k + j + l)`, so `O₁ A₁^j R₁ = O₂ A₂^j R₂` for every `j`. By Tau Ceti's duality, Kalman rank
condition and `Matrix.rank_eq_card_iff_mulVec_injective`, `O₁` and `R₁ᵀ` are injective, so
`O₁ R₁` has rank `r` (`Matrix.rank_mul_eq_right_of_rank_eq_card`). Tau Ceti's
`Matrix.exists_unit_eq_mul_of_rank_factorization`, applied to the two factorizations with
`j = 0`, gives a unit `g` with `O₂ = O₁ g` and `R₂ = g⁻¹ R₁`; take `T = g⁻¹`. With `j = 1`,
cancelling `O₁` on the left (`Matrix.mul_left_cancel_of_mulVec_injective`) and `R₁` on the right
(the same lemma, transposed) gives `A₁ = g A₂ T`, that is `T A₁ = A₂ T`. The first block column of
`R₂ = T R₁` is `B₂ = T B₁`, and the first block row of `O₂ T = O₁` is `C₂ T = C₁`; for `r = 0`
these are equations between empty matrices. Uniqueness: if `T' A₁ = A₂ T'` and `T' B₁ = B₂`, then
`T' A₁^k = A₂^k T'`, so `T' R₁ = R₂ = T R₁`, and cancelling `R₁` gives `T' = T`.

**Checks.**
- The first theorem fails for a triple that is controllable but not observable: with
  `p = m = 1`, `A = [[0, 0], [1, 0]]`, `B = (1, 0)ᵀ`, `C = (1, 0)` the pair `(A, B)` is
  controllable, `(A, C)` is not observable (`C x = C A x = 0` for `x = (0, 1)ᵀ`), and the triple
  realizes `1, 0, 0, …`, which `(0, 1, 1)` on `Fin 1` also realizes, so `2` is not least.
- Observability of the first triple is needed for existence in the second theorem: on `Fin 1`
  with `p = m = 1`, `(1, 1, 0)` is controllable but not observable, `(0, 1, 0)` is controllable,
  both realize `M = 0`, and `T B₁ = B₂` forces `T = 1`, which fails `T A₁ = A₂ T`. Uniqueness
  fails without the hypotheses on the first triple: over `ℚ`, `(0, 0, 0)` on `Fin 1`, neither
  controllable nor observable, realizes `M = 0`, and with itself as the second triple every
  nonzero `1 × 1` matrix `T` satisfies the three equations.
- With `m` or `p` empty the sequence is `0`, the least dimension is `0`, and a triple on `Fin r` is
  controllable and observable only for `r = 0`; for `r = 0` both theorems hold with the empty
  matrices.
- Exact arithmetic over `ℚ` (entries in `[−2, 2]`), `𝔽₂` and `𝔽₃`, with `m, p ∈ {0, 1, 2}` and
  dimensions `0` to `4`. First theorem: over `𝔽₂`, `600` triples of dimension at most `3`,
  minimality decided by listing the Markov sequences of all triples of dimension at most `2`;
  over `ℚ` and `𝔽₃`, `200` triples each, with the least dimension taken as the rank of the Hankel
  matrix of one more block than the dimension, attained by Ho's construction (2.2); in every case
  least dimension and controllability with observability agree. Second theorem: for `149`
  controllable and observable triples of positive dimension, the linear system for `T` against a
  random similar triple, and against the triple of Ho's construction, has exactly one solution,
  and it is invertible (the given similarity in the first case).

*Needs:* 1.1, 2.1; Tau Ceti `Matrix.ctrbMatrix`, `Matrix.isControllable_iff_rank_ctrbMatrix`,
`Matrix.isObservable_iff_isControllable_transpose`, `Matrix.isObservable_iff_injective`,
`Matrix.rank_eq_card_iff_mulVec_injective`, `Matrix.rank_mul_eq_right_of_rank_eq_card`,
`Matrix.exists_unit_eq_mul_of_rank_factorization`, `Matrix.mul_left_cancel_of_mulVec_injective`;
Mathlib `Fintype.card_fin`, `Matrix.rank_submatrix_le`, `Matrix.transpose_mul`,
`Matrix.transpose_pow`, `Matrix.rank_mul_le_left`, `Matrix.rank_mul_le_right`,
`Matrix.rank_le_card_height`, `Matrix.rank_le_card_width`, `Matrix.rank_transpose`,
`Submodule.eq_top_of_finrank_eq`, `LinearMap.range_eq_top`, `Matrix.mulVecLin_mul`,
`LinearMap.range_comp_of_range_eq_top`, `LinearMap.finrank_range_of_inj`, `IsLeast.unique`.

### Examples

- Fibonacci, `N = 2`: `H = [[0, 1], [1, 1]]`, `H⁺ = [[1, 1], [1, 2]]`; with `O = H`, `R = I₂` the
  construction gives `A = H⁻¹ H⁺ = [[0, 1], [1, 1]]`, `B = (1, 0)ᵀ`, `C = (0, 1)`, and indeed
  `C A^k B` is `0, 1, 1, 2, 3, …`.

### Dependencies

Layer 2 uses Layer 1 and Tau Ceti's Kalman rank condition, invariance under changes of
coordinates and duality; 2.1 also uses LinearSystemsAndControl 1.6. Within the layer, 2.2 and 2.3
use 2.1, and 2.1 uses neither.

## Layer 3: finite data, minimal recursions and Kronecker's theorem

### 3.1 Finitely many Markov parameters determine the sequence

`eq_of_forall_lt_add`: if `n₁ ∈ realizationDims M₁`, `n₂ ∈ realizationDims M₂` and
`M₁ k = M₂ k` for all `k < n₁ + n₂`, then `M₁ = M₂`. (Sontag, Corollaries 6.6.2 and 6.6.3,
p. 291.) This is a consequence of Tau Ceti and not a target: `Suggested.lean` proves it.

Proof. The block-diagonal triple `(diag(A₁, A₂), fromRows B₁ B₂, (C₁, −C₂))` on
`Fin n₁ ⊕ Fin n₂` realizes `M₁ − M₂` (`Matrix.fromBlocks_diagonal_pow`,
`Matrix.fromCols_mul_fromBlocks`, `Matrix.fromCols_mul_fromRows`). For every `v`, the state
`B v` satisfies `C A^k B v = 0` for `k < n₁ + n₂`, the number of states, so it lies in the
unobservable subspace by Tau Ceti's `Matrix.unobservableSubspace_eq_iInf_fin_card` (the
Cayley–Hamilton theorem in the form "the first `n` powers decide"); hence `C A^k B v = 0` for every
`k` (`Matrix.mem_unobservableSubspace`), and `M₁ k − M₂ k = 0` by `Matrix.ext_of_mulVec_single`.

**Checks.**
- Sharpness: `A₁ = 1`, `A₂ = 2`, `B = C = 1` (`n₁ = n₂ = 1`) give `1, 1, 1, …` and `1, 2, 4, …`,
  which agree on the first term only; agreement on `n₁ + n₂ − 1 = 1` term does not suffice.
- `450` random pairs of triples over `ℚ`, `𝔽₂` and `𝔽₃` with dimensions `0` to `3` and
  `m, p ∈ {1, 2}`: in the `83` pairs whose first `n₁ + n₂` terms agree, the first `30` terms
  agree.

*Needs:* 1.1; Tau Ceti `Matrix.unobservableSubspace_eq_iInf_fin_card`,
`Matrix.mem_unobservableSubspace`; Mathlib `Matrix.fromBlocks_diagonal_pow`,
`Matrix.fromCols_mul_fromBlocks`, `Matrix.fromCols_mul_fromRows`, `Matrix.ext_of_mulVec_single`.

### 3.2 Partial realization

`existsUnique_of_rank_blockHankel`: if `blockHankel D n n`, `blockHankel D (n + 1) n` and
`blockHankel D n (n + 1)` all have rank `n`, then exactly one `M` satisfies `M k = D k` for all
`k < 2 n` and `n ∈ realizationDims M`. Only `D 0, …, D (2n − 1)` enter. (Sontag, Lemma 6.6.9,
pp. 293–294.)

Route (Sontag's). From `rank H_{n,n} = rank H_{n+1,n}`, the last block row
`(D n, …, D (2n−1))` of `H_{n+1,n}` is `∑_i C_i · (block row i of H_{n,n})` for `p × p` matrices
`C_0, …, C_{n−1}`, that is `D j = ∑_i C_i D (j − n + i)` for `n ≤ j < 2n`; similarly
`rank H_{n,n} = rank H_{n,n+1}` gives `m × m` matrices `E_i` with `D j = ∑_i D (j − n + i) E_i` for
`n ≤ j < 2n`. Define `M k = D k` for `k < 2n` and `M j = ∑_i C_i M (j − n + i)` for `j ≥ 2n`. By
induction on `j`, substituting the column relation into the row relation, `M j` also equals
`∑_i M (j − n + i) E_i` for all `j ≥ n`. So every block row of the infinite Hankel matrix of `M`
is a combination of the first `n` and every block column of the first `n`, hence every
`blockHankel M s t` has rank at most `rank H_{n,n} = n`, and by 1.3 and 2.1 `M` has a realization
whose dimension is at most `n`; padding with zero states (a block-diagonal triple with a zero
block) gives one of dimension exactly `n`. Uniqueness: two such `M` agree on the first `2n` terms,
so they are equal by 3.1.

**Checks.**
- The rank hypothesis is needed for existence: `D = (0, 1)` with `n = 1`, `p = m = 1`; here
  `blockHankel D 1 1 = [0]` has rank `0`, and no `1 × 1` triple has `C B = 0` and `C A B = 1`.
- `n = 0`: the hypotheses hold trivially and the unique sequence is `M = 0`.
- Random data `D 0, …, D (2n − 1)` over `ℚ`, `𝔽₂` and `𝔽₃` with `n ≤ 3` and `m, p ∈ {1, 2}`,
  `530` instances satisfying the three rank conditions: the extension by the row relation has all
  block Hankel matrices up to `n + 3` block rows and columns of rank at most `n`.

*Needs:* 1.1, 1.3, 2.1, 3.1; Mathlib `Matrix.finrank_span_range_row`,
`Matrix.finrank_span_range_col`, `Matrix.rank_submatrix_le`.

### 3.3 Minimal recursions with one input or one output

`isLeast_isRecursion`: if `Fintype.card m = 1` or `Fintype.card p = 1` and
`IsLeast (realizationDims M) r`, then `r` is the least order of a recursion of `M`, the
recursion of order `r` is unique, and for every realization `(A, B, C)` on `Fin r` it is
`IsRecursion M r (fun j => −(A.charpoly.coeff j))`. (Sontag, Corollary 6.6.6, p. 293.)

Route. Any realization on `Fin r` gives the recursion with `α j = −(A.charpoly.coeff j)` by
Cayley–Hamilton, `Matrix.aeval_self_charpoly` multiplied by `C A^k` on the left and `B` on the
right (written out in the route of 1.3, i ⇒ iii); this proves the last clause and that `r` is an
order. A recursion of order `d` gives, by 1.2, a realization of dimension `d · card m` and one of
dimension `d · card p`; one of them is `d`, so `r ≤ d`. Uniqueness: if `α ≠ β` are both
recursions of order `r`, let `e < r` be the largest index with `α e ≠ β e`; subtracting,
`∑_{j ≤ e} (α j − β j) M (k + j) = 0` for every `k`, and dividing by `α e − β e` gives a
recursion of order `e < r`, a contradiction.

**Checks.**
- The hypothesis on `m` or `p` is needed (Sontag, Exercise 6.6.8): `A = 0`, `B = C = I₂` gives
  `I₂, 0, 0, …`, of McMillan degree `2` (its `1 × 1` block Hankel matrix `I₂` has rank `2`), yet
  `M (k + 1) = 0 • M k` is a recursion of order `1`.
- `p = 2`, `m = 1`, `A = [[1, 1], [0, 2]]`, `B = (0, 1)ᵀ`, `C = I₂`: McMillan degree `2`, and the
  recursion is `M (k + 2) = 3 M (k + 1) − 2 M k` from `X² − 3X + 2`.

*Needs:* 1.2; Mathlib `Matrix.aeval_self_charpoly`, `Matrix.charpoly_monic`,
`Matrix.charpoly_natDegree_eq_dim`, `Matrix.reindex`, `Fintype.equivFin`.

### 3.4 Kronecker's theorem

`isLeast_realizationDims_of_mul_eq`: let `s : ℕ → K` and `P, Q : K[X]` with `P ≠ 0`,
`Q.coeff 0 ≠ 0`, `IsCoprime P Q` and `Q · ∑ s_k X^k = P`. With `d = max (deg Q) (deg P + 1)`
(natural degrees), `d` is the least dimension of a realization of the `1 × 1` sequence
`k ↦ [s k]`, and for every `N ≥ d` its `N × N` Hankel matrix has rank `d`. (Kronecker; Sontag,
Exercise 6.7.3, p. 299, states the case in Sontag's variable without proof.) Writing `z` for
that variable, `z = X⁻¹`, since `s` here is the sequence: the transfer function
`∑ s_k z^{−k−1}` is `X P(X)/Q(X)`, that is `p(z)/q(z)` with `q(z) = z^d Q(z⁻¹)` of degree exactly
`d` (as `Q(0) ≠ 0`) and `p(z) = z^{d−1} P(z⁻¹)` of degree less than `d`. These are coprime: a
common root other than `0` would give a common root of `P` and `Q`, and at `z = 0` they take the
values `Q_d` and `P_{d−1}`, not both zero by the choice of `d`. So `d` is the degree of the reduced
denominator of the strictly proper transfer function, the `n` of Sontag's exercise.

Route. *Proved here.* Upper bound: comparing coefficients of `X^{k+d}` in `Q · ∑ s_i X^i = P`,
for every `k ≥ 0` we have `k + d > deg P`, so `∑_{j ≤ deg Q} Q_j s_{k+d−j} = 0`, and since
`Q_0 ≠ 0` this is a recursion of order `d` (as in 1.3, iv ⇒ iii). By 1.2 with `m = Unit` there
is a realization on `Fin d × Unit`, renumbered to `Fin d`. Lower bound: let `(A, B, C)` on `Fin n`
realize `s` and `χ = A.charpoly`. By Cayley–Hamilton (`Matrix.aeval_self_charpoly`, as in the
route of 1.3, i ⇒ iii) `∑_{j ≤ n} χ_j s_{k+j} = 0` for all `k`, so with
`Q' = Polynomial.reverse χ`, of constant coefficient `1` and degree at most `n`, the product
`Q' · ∑ s_k X^k` is a polynomial `P'` whose coefficients from `X^n` on vanish.
Then `P' Q = Q' Q ∑ s_k X^k = Q' P` as power series, hence as polynomials
(`Polynomial.coeToPowerSeries.ringHom` is injective). `Q` divides `Q' P` and is coprime to `P`,
so `Q ∣ Q'` (`IsCoprime.symm`, `IsCoprime.dvd_of_dvd_mul_left`) and `deg Q ≤ deg Q' ≤ n`
(`Polynomial.natDegree_le_of_dvd`, `Q' ≠ 0`). `P'` is nonzero (else `Q' P = 0` with `Q' ≠ 0`
forces `P = 0`), and `P` divides `P' Q` and is coprime to `Q`, so `P ∣ P'`;
since `P'` is nonzero with no coefficient from `X^n` on, `n ≥ 1` and
`deg P ≤ deg P' ≤ n − 1`. So `d ≤ n`. The rank statement is 2.1.

**Checks.**
- Fibonacci: `P = X`, `Q = 1 − X − X²`, `d = 2`; natural numbers: `P = 1`, `Q = (1 − X)²`, `d = 2`;
  `P = X²`, `Q = 1 + X²` (the sequence `0, 0, 1, 0, −1, 0, 1, …`), `d = 3`;
  `P = 1 + 2X + X³`, `Q = 1 − 3X`, `d = 4`; `P = 3`, `Q = 2 + X`, `d = 1`. In each case the exact
  ranks of the `N × N` Hankel matrices for `N = d, d + 1, d + 2` equal `d`.
- Coprimality is needed: `P = Q = 1 + X` gives `s = 1, 0, 0, …` of McMillan degree `1`, while
  `max (deg Q) (deg P + 1) = 2`.
- `P ≠ 0` is needed: `P = 0`, `Q = 1` are coprime and give `s = 0`, of McMillan degree `0`, while
  the formula gives `1`.

*Needs:* 1.2, 2.1; Mathlib `Matrix.aeval_self_charpoly`, `Matrix.charpoly_monic`,
`Matrix.charpoly_natDegree_eq_dim`, `Polynomial.reverse`, `Polynomial.coeff_reverse`,
`Polynomial.coeff_zero_reverse`, `IsCoprime.symm`,
`Polynomial.coeToPowerSeries.ringHom`, `Polynomial.coeff_coe`, `PowerSeries.coeff_mul`,
`IsCoprime.dvd_of_dvd_mul_left`, `Polynomial.natDegree_le_of_dvd`.

### Examples

- From the data `0, 1, 1, 2` with `n = 2`: `H_{2,2} = [[0, 1], [1, 1]]` has rank `2`, and
  `H_{3,2}`, `H_{2,3}` (which use only these four terms) have rank `2`; the unique extension of 3.2
  is the Fibonacci sequence.

### Dependencies

Layer 3 uses Layers 1 and 2, Tau Ceti's unobservable subspace (3.1), and Mathlib's polynomials
and power series.

## Scope and ownership

Owned here: realizations of Markov sequences and their dimensions, block Hankel matrices and
recursions as objects; realizability (1.3), the controllability and observability forms (1.2), the
equality of Hankel rank and McMillan degree (2.1), Ho's construction (2.2), the characterization of
minimal realizations as the controllable and observable ones (2.3, first theorem), partial
realization (3.2), minimal recursions (3.3) and Kronecker's
theorem (3.4). LinearSystemsAndControl lists realization theory, transfer functions and
minimality among the topics it does not treat; this roadmap takes up realization theory and
minimality, in the Markov-parameter form.

Already in the libraries and used here: Tau Ceti's reachable subspace, controllability,
unobservable subspace and observability (`Matrix.reachableSubspace`, `Matrix.IsControllable`,
`Matrix.unobservableSubspace`, `Matrix.IsObservable`), the Kalman rank condition
(`Matrix.isControllable_iff_rank_ctrbMatrix`), invariance under feedback and changes of
coordinates (`Matrix.isControllable_units_conj_iff`), duality and the injectivity of the
observation map (`Matrix.isObservable_iff_isControllable_transpose`,
`Matrix.isObservable_iff_injective`), and the Cayley–Hamilton reduction of the unobservable
subspace (`Matrix.unobservableSubspace_eq_iInf_fin_card`), from which 3.1 follows, and the
comparison of two factorizations through the rank
(`Matrix.exists_unit_eq_mul_of_rank_factorization`), from which the uniqueness of minimal
realizations (2.3, second theorem) follows. Both are consequences of Tau Ceti and not targets;
`Suggested.lean` proves them. Stated by LinearSystemsAndControl and used here, not
restated: the Kalman decomposition (1.6 there).

Sontag's Theorem 27 is stated here, over an arbitrary field and for arbitrary finite numbers of
inputs and outputs, as 2.3: minimality is controllability with observability (a target), and
controllable and observable realizations are unique up to a unique change of coordinates (a
consequence of Tau Ceti). Its part 1, the
existence of a controllable and observable realization, is 2.2. An outside development proves
the real case with equally many inputs and outputs of the first theorem of 2.3 and of the
existence part of the second (see *Prior formalization*).

Not treated here: transfer functions as rational functions of a complex or real variable and
their poles; the Smith–McMillan form and coprime factorizations; balanced realizations, Hankel
singular values and balanced truncation (ParametricApproximationAndModelReduction §§5.1–5.3);
continuous-time Gramians; realization of noisy data and subspace identification; Hankel matrices
of measures and moment problems (HankelFormsAndRealMomentProblems, whose real `hankelSection` is,
for `p = m = Unit`, a block Hankel matrix of this roadmap after renumbering); the Hankel ranks of
hidden Markov models (HiddenMarkovIdentifiabilityAndGrowthTransforms §4.1).

**Prior formalization.** Two public Lean repositories prove parts of realization theory in other
settings, and some collections prove scalar steps of 1.2 and 1.3; none of the repositories
searched (those below, Mathlib, Tau Ceti, LeanPool, math-proof/lemma, Math-Formalization, cslib,
physlib, formal-conjectures and the lean-CA, lean-CKMA and lean-NASC collections) has block Hankel
ranks of Markov sequences, recursions or rationality as a criterion for realizability, Ho's
construction, partial realization, minimal recursions or Kronecker's theorem.

- [powerlib-personal](https://github.com/lonaparte/powerlib-personal) (lonaparte; no licence file
  in the repository; read at commit 9821952). `theorem/Linear/Realization.lean` treats real
  plants `Plant n p` with `n` states and equally many (`p`) inputs and outputs, with
  LeanForControl's controllability and observability and continuous-time transfer functions. It
  proves, without `sorry`, that two controllable and observable plants with the same feedthrough
  and Markov parameters `C A^k B` are similar (`similar_of_markov_eq`) and that they are similar
  exactly when their transfer functions agree (`similar_iff_transfer_eq`); that every plant has a
  controllable and observable plant with at most as many states and the same Markov parameters
  (`exists_minimal_markov`, `exists_minimal_realization`); and that controllability and
  observability together are minimality (`controllable_observable_iff_minimal`).
  These are the real case, with equally many inputs and outputs, of the first theorem of 2.3
  (minimality there being taken among plants with the same transfer function) and of the
  existence part of the second.
  `theorem/Signal/Prony.lean` proves Prony identifiability for exponential sums with distinct
  modes from a square Hankel system.
- [LeanForControl](https://github.com/AnandGokhale/LeanForControl) (Anand Gokhale; Apache-2.0;
  read at commit 85006f9) proves the Kalman rank conditions, the Hautus tests and the Kalman
  decomposition (`LeanForControl/LinearSystems/KalmanDecomposition/Decomposition.lean`) for
  matrices indexed by `Fin n`.
- The atlas-lean collection (facebookresearch/atlas-lean, commit f99a5a5dc) defines discrete-time
  Markov parameters of operator coefficients (`MathlibExt/ControlTheory/StateSpace/Discrete.lean`,
  `markov`, with the output as a convolution) and proves the common-denominator form of a proper
  rational matrix (`MathlibExt/ControlTheory/Realization/MIMO.lean`, `exists_commonDenom`). For
  scalar sequences it has the companion-matrix description of the solutions of a Mathlib
  `LinearRecurrence` (`MathlibExt/LinearAlgebra/LinearRecurrence/CompanionDynamics.lean`,
  `isSolution_iff_forall_eq_companionMatrix_pow_mulVec`) and the recurrence of a sequence
  `cᵀ Aⁿ x` given by the characteristic polynomial (same file,
  `isSolution_charpolyRecurrence_dotProduct_pow_mulVec`): the scalar cases of the observability
  form in 1.2 and of the Cayley–Hamilton step in 1.3.
- The solved-conjectures collection (1337isnot1337/solved-conjectures, commit 523f5e19) proves,
  without `sorry`, that a real sequence `a` whose series times a polynomial `Q` is a polynomial
  `P` satisfies `∑_{i ≤ deg Q} Q_{deg Q − i} a_{n+i} = 0` for `n > deg P`
  (`lean/Conjectures/VishnyakovaTotalPositivityRational.lean`, `rational_forward_recurrence`), a
  scalar form of 1.3, iv ⇒ iii. LeanPool (commit c948577d,
  `LeanPool/RegtsSevenster/RS/Classical/SymFun/`) proves the converse direction and a coprime
  reduction for one particular complex sequence, and qatlib (commit 1b1363f8,
  `Qatlib/Papers/PolynomialInt15/MainResults/HankelRecurrence.lean`) and powerlib's Prony file
  solve for recurrence coefficients from a nonsingular Hankel system of weighted power sums.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank`, `Matrix.rank_mul_le_left`,
  `Matrix.rank_mul_le_right`, `Matrix.rank_le_card_width`, `Matrix.rank_le_card_height`,
  `Matrix.rank_transpose`, `Matrix.rank_submatrix_le`,
  `Matrix.rank_eq_finrank_range_toLin`, `Matrix.finrank_span_range_row`,
  `Matrix.finrank_span_range_col`.
- `Mathlib/LinearAlgebra/Matrix/ToLin.lean`: `Matrix.mulVecLin`, `Matrix.mulVecLin_mul`,
  `Matrix.ker_mulVecLin_eq_bot_iff` (the kernel is trivial iff `M *ᵥ v = 0` forces `v = 0`);
  `Mathlib/Data/Matrix/Mul.lean`: `Matrix.ext_of_mulVec_single`;
  `Mathlib/Algebra/Module/Submodule/Range.lean`: `LinearMap.range_eq_top`,
  `LinearMap.range_comp_of_range_eq_top`; `Mathlib/Order/Bounds/Basic.lean`: `IsLeast.unique`.
- `Mathlib/LinearAlgebra/Dimension/Finrank.lean`: `LinearMap.finrank_range_of_inj` (an injective
  map has range of the dimension of its domain);
  `Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean`: `Submodule.eq_top_of_finrank_eq`.
- `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`: `Matrix.aeval_self_charpoly`
  (Cayley–Hamilton); `Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean`: `Matrix.charpoly_monic`,
  `Matrix.charpoly_natDegree_eq_dim`.
- `Mathlib/Data/Matrix/Block.lean`: `Matrix.fromBlocks`, `Matrix.fromBlocks_diagonal_pow`;
  `Mathlib/Data/Matrix/ColumnRowPartitioned.lean`: `Matrix.fromRows`,
  `Matrix.fromCols_mul_fromBlocks`, `Matrix.fromCols_mul_fromRows`;
  `Mathlib/LinearAlgebra/Matrix/Defs.lean`: `Matrix.reindex`;
  `Fintype.equivFin`, `Fintype.card_fin`; `Mathlib/Data/Matrix/Mul.lean`: `Matrix.transpose_mul`;
  `Mathlib/Data/Matrix/Basic.lean`: `Matrix.transpose_pow`.
- `Mathlib/Algebra/LinearRecurrence.lean`: `LinearRecurrence`, `LinearRecurrence.IsSolution`
  (the scalar form of a recursion, in the Conventions).
- `Mathlib/RingTheory/PowerSeries/Basic.lean`: `PowerSeries.mk`, `PowerSeries.coeff_mul`,
  `Polynomial.coeff_coe`, `Polynomial.coeToPowerSeries.ringHom`;
  `Mathlib/Algebra/Polynomial/Reverse.lean`: `Polynomial.reverse`, `Polynomial.coeff_reverse`,
  `Polynomial.coeff_zero_reverse`;
  `Polynomial.natDegree_le_of_dvd` (`Mathlib/Algebra/Polynomial/Degree/Domain.lean`, for `p ∣ q`
  with `q ≠ 0`); `IsCoprime.symm`, `IsCoprime.dvd_of_dvd_mul_left`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/Matrix/Control/Reachable.lean`: `Matrix.reachableSubspace`,
  `Matrix.IsControllable` (the reachable subspace is `⊤`), `Matrix.ctrbMatrix` (column `(k, j)` is
  column `j` of `A ^ k * B` for `k < Fintype.card n`), and
  `Matrix.isControllable_iff_rank_ctrbMatrix` (over a field, controllable iff `ctrbMatrix A B`
  has rank `Fintype.card n`), used in 2.1 and 2.3.
- `TauCeti/LinearAlgebra/Matrix/Control/Observability.lean`: `Matrix.unobservableSubspace`,
  `Matrix.IsObservable` (the unobservable subspace is `⊥`); `Matrix.mem_unobservableSubspace`;
  `Matrix.unobservableSubspace_eq_iInf_fin_card` (the kernels of `C * A ^ k` for
  `k < Fintype.card n` already cut out the unobservable subspace, over any commutative semiring),
  used in 3.1; `Matrix.isObservable_iff_injective` (over a commutative ring, observable iff
  `x ↦ (C * A ^ k * x)_{k < Fintype.card n}` is injective) and
  `Matrix.isObservable_iff_isControllable_transpose` (over a field, `(A, C)` observable iff
  `(Aᵀ, Cᵀ)` controllable), used in 1.2, 2.1, 2.2 and 2.3.
- `TauCeti/LinearAlgebra/Matrix/Control/Feedback.lean`: `Matrix.isControllable_units_conj_iff`
  (over a commutative ring, `(P (A + B F) P⁻¹, P B G)` is controllable iff `(A, B)` is, for units
  `P`, `G`), used in 2.2.
- `TauCeti/LinearAlgebra/Matrix/Rank/Factorization.lean`:
  `Matrix.exists_unit_eq_mul_of_rank_factorization` (over a field, two factorizations `L R` and
  `L' R'` of a matrix through an index type whose cardinality is its rank have `L' = L g` and
  `R' = g⁻¹ R` for a unit `g`), used in 2.2 and 2.3.
- `TauCeti/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank_eq_card_iff_mulVec_injective` (rank equal
  to the number of columns iff `mulVec` is injective) and `Matrix.rank_mul_eq_right_of_rank_eq_card`
  (`rank (A B) = rank B` when `A` has rank the number of its columns), used in 2.3.
- `TauCeti/LinearAlgebra/Matrix/Range.lean`: `Matrix.mul_left_cancel_of_mulVec_injective`
  (`L X = L Y` forces `X = Y` when `L.mulVec` is injective), used in 2.3.

Tau Ceti's scalar Hankel matrices `TauCeti.hankelMatrix`
(`TauCeti/LinearAlgebra/Matrix/Hankel.lean`, square, of a sequence `ℕ → R`) are, for
`p = m = Unit`, the square block Hankel matrices of this roadmap after renumbering; its Hankel
operators on the Hardy space (`TauCeti/Analysis/Fourier/Hardy/Hankel/Basic.lean`) and its
positive semidefinite Hankel sequences (`TauCeti/Analysis/Matrix/PosSemidef/Basic.lean`) concern
other objects.

### From TauCetiRoadmap.LinearSystemsAndControl

- 1.6: `TauCetiRoadmap.LinearSystemsAndControl.exists_kalmanDecomposition` (block upper triangular
  form with a controllable leading block of size the dimension of the reachable subspace), used in
  2.1. LinearSystemsAndControl defines controllability exactly as Tau Ceti's
  `Matrix.IsControllable`.

## References

- Eduardo D. Sontag, *Mathematical Control Theory: Deterministic Finite Dimensional Systems*,
  second edition, Texts in Applied Mathematics 6, Springer, 1998; the PDF on the author's web
  site, whose page numbers are those of the book: Sections 6.5–6.7, pp. 283–299.
- Bart De Schutter, "Minimal state-space realization in linear system theory: an overview",
  Journal of Computational and Applied Mathematics 121 (2000) 331–354,
  doi:10.1016/S0377-0427(00)00341-1; locators are to the author's technical report bds:99-07,
  Section 3.3, pp. 8–11.
- Attributions in prose: B. L. Ho and R. E. Kalman (Hankel-matrix realization, 1966), as
  recorded by De Schutter; A. J. Tether and R. E. Kalman (partial realization, around 1970), as
  recorded by De Schutter; L. Kronecker (finite Hankel rank of rational scalar series), as
  recorded by Sontag in the notes to Chapter 6 (Section 6.9, p. 312).
