# Roadmap: network coding and multicast

**Summary.** A source in a directed network sends the same message to several sinks. When
intermediate vertices may combine the symbols they receive instead of only forwarding them, the
rate at which every sink can be served is the smallest number of arrows separating the source
from a single sink. This roadmap formalizes it for finite acyclic networks with parallel
arrows and unit capacities, its algebraic proof through linear codes, the analysis of
randomly chosen codes, and the classical examples in which coding beats routing.

The standing setting is a finite arrow family on a finite vertex type, acyclic in the sense that
some rank on the vertices increases along every arrow, with a source and a finite set of sinks
not containing it. A network code assigns to every arrow a symbol computed from the message; at
every vertex other than the source the outgoing symbols are functions of the incoming ones. A
scalar linear code is given by local coefficients in a field, and its global encoding vectors are
the columns of a transfer matrix.

Headline theorems:

- *Cut-set bound.* In an acyclic network, if a sink decodes a network code with a finite message
  set and a finite alphabet, then the number of messages is at most the alphabet size raised to
  the size of any set of arrows separating the sink from the source (1.1).
- *Linear multicast over every large enough field.* If every sink stays reachable from the source
  after deleting any fewer than `h` arrows, then over every field with at least as many elements
  as there are sinks some scalar linear code carrying `h` symbols is decoded by every sink (3.1).
  Over a finite field with `q` elements, `q` at least the number `d` of sinks, at least the
  fraction `(1 − d/q)^η` of all coefficient choices works, `η` the number of arrows (3.2).
- *Max-flow min-cut theorem for multicast.* Over a finite field with at least as many elements as
  sinks, a network code carrying `h` field symbols to every sink exists, a linear one exists, and
  every sink is joined to the source by `h` arrow-disjoint paths, all three conditions being
  equivalent (3.3).
- *Coding versus routing.* On the butterfly network coding carries two symbols per use, routing
  at most one and a half (4.1, 4.2). On the combination network `C(n, k)`, `k ≤ n`, routing
  carries at most `n/(n − k + 1)` symbols per use, coding carries `k` over every field with
  `n ≤ |F| + 1`, and for `k = 2` that field size is necessary (4.3–4.5).

It builds on Tau Ceti's directed networks (walks, reachability after deleting arrows, Menger's
theorem for arrows) and on Mathlib's determinants and Schwartz–Zippel lemma.

Layer 1 defines network codes and routing schemes and proves the cut-set bound. Layer 2 defines
scalar linear codes through local coefficients and their transfer matrices. Layer 3 proves the
existence theorems. Layer 4 treats the butterfly and combination networks.

## Conventions

- A network is an arrow family `Q : V → V → Type*`. An arrow is an element `a` of the total arrow
  type `Σ x y, Q x y`; its tail is `a.1` and its head `a.2.1`. Parallel arrows are distinct.
- `IsRanked Q`: some `r : V → ℕ` has `r x < r y` whenever there is an arrow `x → y`. For a finite
  vertex type this is acyclicity. Every theorem except those of Layer 4 assumes it; the networks
  of Layer 4 are ranked by construction.
- The source is `s`. A set `F` of arrows separates `t` from `s` when no walk from `s` to `t` avoids
  `F`, that is `¬ReachableWithout F s t` in Tau Ceti's notation. The min-cut hypothesis for a sink
  `t` and a rate `h` is: every set of fewer than `h` arrows leaves `t` reachable from `s`. By
  Menger's theorem it is equivalent to `h` arrow-disjoint `s`–`t` paths.
- A network code with message set `M` and alphabet `A` is a family `φ a : M → A` of arrow
  symbols such that for every arrow `a` whose tail is not `s`, any two messages that agree on all
  arrows entering the tail of `a` agree on `a` (`IsNetworkCode`). A vertex `t` decodes `φ` when
  any two messages that agree on all arrows entering `t` are equal (`Decodes`).
- A scalar linear code of dimension `h` over a commutative ring `R` is a valuation
  `v : CoeffIndex Q h → R` of its local coefficients: a source coefficient for each message
  symbol `i` and arrow `e`, and an arrow-to-arrow coefficient for each pair `(d, e)`. The source
  matrix `B` keeps the source coefficients of arrows leaving `s`; the transfer matrix `K` keeps
  the coefficient `(d, e)` when `d` enters the tail of `e` and that tail is not `s`. The global
  kernel is `G = B (1 − K)⁻¹`, and the symbol on `e` for the message `x : Fin h → R` is the entry
  `e` of `x ᵥ* G` (`linearCode`). Under `IsRanked`, `K` is nilpotent, so `1 − K` is invertible.
- A routing scheme with `ℓ` slots per arrow and `h` message symbols labels every slot of every
  arrow with nothing or with one message symbol; a symbol may leave a vertex other than `s` only
  if it arrives there on some arrow (`IsRoutingScheme`). It routes to `t` when every message
  symbol arrives at `t` (`RoutesTo`). Its rate is `h/ℓ`.
- Counting statements count coefficient valuations, so "fraction" means the uniform probability
  of independent uniform coefficients.

## Layer 1: network codes and the cut-set bound

### 1.1 The cut-set bound

Define `IsRanked`, `IsNetworkCode`, `Decodes`, `IsRoutingScheme`, `RoutesTo` as in the
conventions.

`card_le_pow_card_of_not_reachableWithout`: if `Q` is ranked, `φ` is a network code with source
`s`, finite message set `M` and finite alphabet `A`, `t` decodes `φ`, and the finite set `F` of
arrows separates `t` from `s`, then `|M| ≤ |A| ^ |F|`.

Checks:
- The rank hypothesis is needed. Take vertices `s, u, w, t` and arrows `u → w`, `w → u`,
  `w → t` only, `M = A = Bool`, and every arrow carrying the message itself. This is a network
  code (each tail other than `s` has an incoming arrow carrying the message), `t` decodes it, and
  the empty set separates `t` from `s`; but `|M| = 2 > 1 = |A| ^ 0`.
- With `s = t` no set separates, so the statement is empty there.

*Needs:* `TauCeti.ReachableWithout`; `Fintype.card_le_of_injective`.

(Proved here.) Let `S` be the set of vertices reachable from `s` without `F`; it contains `s`
and not `t`. Fix messages `m, m'` agreeing on every arrow of `F`. Claim: `m` and `m'` agree on
every arrow `a` whose tail `u` is not in `S`. Induct on the rank of `u`. As `u ≠ s`, by the code
property it suffices that they agree on every arrow `e` entering `u`. If `e ∈ F` this is the
hypothesis. Otherwise the tail `w` of `e` is not in `S`, since a walk from `s` to `w` avoiding `F`
followed by `e` would put `u` in `S`; and `w` has smaller rank than `u`, so the induction
hypothesis applies. Now every arrow `e` entering `t` is in `F` or has its tail outside `S` (as
`t ∉ S`), so `m` and `m'` agree on all arrows entering `t`, and `m = m'` because `t` decodes.
Hence `m ↦ (φ e m)_{e ∈ F}` is injective from `M` into `F → A`, and `|M| ≤ |A| ^ |F|`.

### Examples

- The butterfly network of 4.1 with `F` the bottleneck arrow `3 → 4` and the arrow `1 → 5`:
  both sinks decode the code of 4.2 with `M = F²`, `A = F`, and `|F|² ≤ |F|²`.

### Dependencies

Tau Ceti: `ReachableWithout`. Mathlib: `Fintype.card_le_of_injective`.

## Layer 2: linear codes and transfer matrices

Throughout this layer `V` and every `Q x y` are finite with decidable equality.

### 2.1 Linear codes

Define `CoeffIndex Q h`, `sourceMatrix s v`, `transferMatrix s v`, `globalKernel s v` and
`linearCode s v` as in the conventions.

`linearCode_spec`: if `Q` is ranked, then for every source `s` and every valuation `v` over a
field `F`:
- `G = B + G K`, with `G = globalKernel s v`, `B = sourceMatrix s v`, `K = transferMatrix s v`;
- `linearCode s v` is a network code with source `s`;
- for every vertex `t`, `t` decodes `linearCode s v` exactly when the `h × in(t)` submatrix of
  `G` on the arrows entering `t` has rank `h`.

Checks:
- For `h = 0` every vertex decodes (the message set has one element) and every `0 × n` matrix has
  rank `0`.
- For the two-cycle of 1.1 with `h = 1`, source `s`, and both cycle coefficients equal to `1`,
  the matrix `1 − K` has the singular block `[[1, −1], [−1, 1]]` on the two cycle arrows; the rank
  hypothesis excludes this.

*Needs:* `IsNilpotent.isUnit_one_sub`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.mul_nonsing_inv`,
`Matrix.vecMul_injective_iff`, `Matrix.rank_eq_finrank_span_row`,
`linearIndependent_iff_card_eq_finrank_span`.

(Proved here.) Let `r` be a rank. If `K d e ≠ 0` then `d` enters the tail of `e`, so the tail of
`d` has smaller rank than the tail of `e`. A nonzero entry of `K ^ m` needs a chain of `m + 1`
arrows whose tails have strictly increasing ranks, hence distinct arrows; so `K ^ m = 0` for `m`
the number of arrows, `K` is nilpotent, `1 − K` is a unit, and `G (1 − K) = B`, which is
`G = B + G K`. For an arrow `a` whose tail `u` is not `s`, column `a` of `B` is zero, so column `a`
of `G` is the combination of the columns `d` of `G` with coefficients `K d a`, nonzero only for
arrows `d` entering `u`. Multiplying by a message `x`, the symbol on `a` is the same combination
of the symbols on the arrows entering `u`; so messages agreeing there agree on `a`. Finally `t`
decodes exactly when `x ↦ x ᵥ* G'` is injective, `G'` the submatrix on the arrows entering `t`,
that is when the `h` rows of `G'` are linearly independent, that is when the row span of `G'`
has dimension `h`, which is its rank.

### 2.2 Koetter–Médard transfer determinants

Define `genericKernel F s`, the global kernel of the valuation sending each coefficient to its
own indeterminate in `MvPolynomial (CoeffIndex Q h) F`.

`det_genericKernel`: if `Q` is ranked and `F` is a field, then
- for every valuation `v` and every `g : Fin h → arrows`, evaluating at `v` the determinant of
  the `h × h` submatrix of `genericKernel F s` on the columns `g` gives the determinant of the
  same submatrix of `globalKernel s v`;
- if `s ≠ t` and every set of fewer than `h` arrows leaves `t` reachable from `s`, then for some
  `g` whose arrows all enter `t` that determinant is a nonzero polynomial.

Checks:
- The hypothesis `s ≠ t` is needed: with `s = t`, `h = 1` and no arrow entering `s`, the min-cut
  hypothesis holds (every vertex reaches itself) but no `g` has its arrows entering `t`.
- For the butterfly network of 4.1 with `h = 2` both sink polynomials are nonzero: over `F₃`,
  12288 of the `3^12` valuations of the twelve coefficients that occur make both minors nonzero:
  the minor at `5` is `±` the product of the coefficients along `0 → 1 → 5` and
  `0 → 2 → 3 → 4 → 5` times the determinant of the two source columns, and symmetrically at `6`,
  so the eight forwarding coefficients must be nonzero (`2^8` choices) and the source columns
  independent (`48` choices).

*Needs:* 2.1; `TauCeti.forall_reachableWithout_iff_exists_paths`; `RingHom.map_det`,
`Matrix.inv_eq_right_inv`.

Locator: Ho et al., Section III, Lemma 1 and Lemma 2, proved in Appendix A (the transfer-matrix
condition is due to Koetter and Médard, as cited there). (Route written out here.)
The first claim: evaluation at `v` is a ring homomorphism; it sends the source and transfer
matrices of the indeterminates to those of `v` entry by entry (the masks are the same), hence
`1 − K_X` to `1 − K_v`. The nilpotence argument of 2.1 works over any commutative ring, so
`det(1 − K_X)` is a unit and `(1 − K_X) (1 − K_X)⁻¹ = 1`; mapping,
`(1 − K_v) · eval((1 − K_X)⁻¹) = 1`, so
`eval((1 − K_X)⁻¹) = (1 − K_v)⁻¹` by `Matrix.inv_eq_right_inv`, and `RingHom.map_det` gives the
claim. The second claim: by Menger's theorem in predicate form there are `h` paths `P₁, …, P_h`
from `s` to `t`, no two sharing an arrow; each has at least one arrow as `s ≠ t`, and none returns
to `s`. Let `v₀` give source coefficient `1` to `(i, first arrow of Pᵢ)`, coefficient `1` to each
pair of consecutive arrows of a path, and `0` elsewhere. Every arrow lies on at most one path and
has at most one predecessor on it, so by `G = B + G K` (2.1) the column of `G_{v₀}` at an arrow of
`Pᵢ` is the unit vector `eᵢ`, by induction along the path. With `g i` the last arrow of `Pᵢ`,
which enters `t`, the submatrix is the identity, its determinant is `1`, and by the first claim
the generic determinant evaluates to `1` at `v₀`, so it is nonzero.

### Examples

- On the butterfly network of 4.1 with `h = 2` and sink `5`, the valuation `v₀` of the paths
  `0 → 1 → 5` and `0 → 2 → 3 → 4 → 5` gives the identity minor on the arrows `1 → 5`, `4 → 5`.

### Dependencies

Layer 1. Tau Ceti: `forall_reachableWithout_iff_exists_paths`. Mathlib: matrices, determinants,
`MvPolynomial.eval`.

## Layer 3: existence of linear multicast codes

Throughout this layer `Q` is ranked, `V` and every `Q x y` are finite, the source is `s`, the
sinks form a finite set `T` with `s ∉ T`, and the min-cut hypothesis for the rate `h` holds at
every sink (in 3.3 it is one of the equivalent conditions).

### 3.1 Linear multicast over every large enough field

`exists_linearCode_decodes`: over every field `F` with `|T| ≤ |F|` (cardinals in `ℕ∞`, so every
infinite field qualifies), some valuation `v` makes every sink decode `linearCode s v`.

Checks:
- For `T = ∅` every valuation works; for `h = 0` likewise.
- The field size cannot be dropped: by 4.5, `C(4, 2)` has the min-cut hypothesis for `h = 2` at
  its six sinks and no solution over `F₂`.

*Needs:* 2.1; `TauCeti.forall_reachableWithout_iff_exists_paths`.

Locator: Sanders, Egner and Tolhuizen, Theorem 1 and Lemma 6 (deterministic case, `|F| ≥ |T|`);
Ho et al., Theorem 1, gives `q > |T|`. (Route written out here.)

Covering lemma: a vector space `W ≠ 0` over `F` is not a union of `n` proper subspaces
`K₁, …, K_n` when `n ≤ |F|`. Take a counterexample with `n` least; then `K₁` is not contained in
the union of the others, so pick `a ∈ K₁` outside `K₂ ∪ … ∪ K_n` and `b ∉ K₁`. The vectors
`b + λ a`, `λ ∈ F`, are not in `K₁`, and each `Kᵢ` with `i ≥ 2` contains at most one of them (two
would put `a` in `Kᵢ`); so `|F| ≤ n − 1`, a contradiction. (For `n = 1` take `b ∉ K₁`.)

Construction: by Menger's theorem fix, for each sink `t`, arrow-disjoint paths `P^t₁, …, P^t_h`
from `s` to `t`. Process the arrows in nondecreasing rank of their tails; the predecessor of an
arrow on any path is processed earlier. Keep for each `t` a frontier `C_t`: one item per path,
initially an imaginary arrow `εᵢ` with vector `eᵢ`, later the last processed arrow of `P^t_i`;
invariant: the vectors of `C_t` form a basis of `F^h`. To process `e`, let `T(e)` be the sinks
whose paths use `e`, and for `t ∈ T(e)` let `p_t` be the predecessor of `e` on that path (an
imaginary arrow if `e` leaves `s`), `x_t` its vector, and `y_t` a nonzero linear form vanishing on
the other `h − 1` vectors of `C_t`; then `y_t(x_t) ≠ 0`. Apply the covering lemma in
`W = span{x_t}` to the proper subspaces `ker y_t ∩ W`, at most `|T| ≤ |F|` of them: some
`u = Σ λ_t x_t` has `y_t(u) ≠ 0` for all `t ∈ T(e)`. Set the coefficients of `e`: if `e` leaves
`s`, its source coefficients are the coordinates of `u`; otherwise the coefficient of `(p_t, e)`
is the sum of the `λ_{t'}` with `p_{t'} = p_t`, and all other coefficients of `e` are `0`. By
`G = B + G K` (2.1) the column of `e` is `u`. Replacing `p_t` by `e` in `C_t` keeps a basis since
`y_t(u) ≠ 0`. Arrows on no path get all coefficients `0`. At the end `C_t` consists of the last
arrows of the paths to `t`, which enter `t`, so the submatrix on the arrows entering `t` has rank
`h` and `t` decodes by 2.1.

### 3.2 Random linear network coding

`card_decodes_ge`: over a finite field with `q ≥ |T|` elements, the number of valuations
`v : CoeffIndex Q h → F` for which every sink decodes is at least
`(1 − |T|/q) ^ η · q ^ N`, where `η` is the number of arrows and `N` the number of coefficients.

Checks:
- For `q = |T|` and at least one arrow the bound is `0`. For `T = ∅` it is `q ^ N`, all valuations.
- The hypothesis `q ≥ |T|` is needed: with `h = 0`, six sinks, two arrows and `q = 2`, every
  valuation works, but the bound is `(1 − 3)^2 · q^N = 4 q^N`.
- Butterfly network of 4.1, `h = 2`, `q = 3`: the success fraction is `4096/177147`, above the
  bound `(1/3)^9 = 1/19683`; over `F₂` it is `3/2048`, above the bound `0`.

*Needs:* 2.1, 2.2; `Matrix.det_fromBlocks₂₂`; `MvPolynomial.schwartz_zippel_totalDegree`.

Locator: Ho et al., Theorem 2 (their `η` counts arrows with random coefficients, at most the
number of arrows here, and the bound decreases in `η`). (Route written out here.)
For each sink `t` take `g_t` from 2.2 and let `D_t` be its nonzero determinant; let
`P = Π_t D_t`, nonzero as `MvPolynomial` over a field is a domain. Group the indeterminates into
blocks, one per arrow `j`: the source coefficients `(i, j)` and the coefficients `(d, j)`. Block
degree: let `E_t` be the square matrix with blocks `[[B, 0], [1 − K, C_t]]`, `C_t` the
`arrows × h` selection of the arrows `g_t`. By `Matrix.det_fromBlocks₂₂` after moving the last
`h` columns to the front, `det E_t = ± det(1 − K) · det(B (1 − K)⁻¹ C_t) = ± D_t`, since
`det(1 − K) = 1` for nilpotent `K`. The indeterminates of block `j` occur only in column `j` of
`E_t`, and the determinant is linear in each column, so every monomial of `D_t` has degree at
most `1` in block `j`, and every monomial of `P` has degree at most `d = |T|` in each block.
Block lemma: a nonzero polynomial whose monomials have degree at most `d ≤ q` in each of `η`
blocks is nonzero at at least `(1 − d/q)^η q^N` points. Induct on `η`; indeterminates in no block
do not occur and contribute the factor `q` each. Write `P = Σ_α X^α P_α` over monomials `X^α` in
the first block, with `P_α` free of it; some `P_α ≠ 0`, and it satisfies the hypothesis on the
remaining `η − 1` blocks. At each of the at least `(1 − d/q)^{η−1} q^{N − N₁}` points of the other
indeterminates where `P_α ≠ 0`, `P` is a nonzero polynomial in the `N₁` indeterminates of the
first block of total degree at most `d`, so by Schwartz–Zippel it vanishes at at most
`(d/q) q^{N₁}` of their values. Multiply. Finally, at a valuation where `P ≠ 0` every `D_t` is
nonzero, so by 2.2 the minor of `globalKernel s v` on `g_t` is nonzero, the submatrix on the
arrows entering `t` has rank `h`, and `t` decodes by 2.1.

### 3.3 Max-flow min-cut theorem for multicast

`multicast_tfae`: over a finite field `F` with `|T| ≤ |F|`, the following are equivalent:
1. some network code `φ : arrows → (Fin h → F) → F` with source `s` is decoded by every sink;
2. some valuation `v` makes every sink decode `linearCode s v`;
3. every sink `t ∈ T` is joined to `s` by `h` paths, no two sharing an arrow.

*Needs:* 1.1, 2.1, 3.1; `TauCeti.forall_reachableWithout_iff_exists_paths`.

Locator: Ahlswede, Cai, Li and Yeung (2000), as stated in Ho et al., Section I, and Sanders,
Egner and Tolhuizen, Section 1. (Route written out here.) (1 ⇒ 3): if some set `C` of fewer than
`h` arrows separated a sink from `s`, 1.1 would give `|F|^h ≤ |F|^{|C|}`, impossible as
`|F| ≥ 2`; so the min-cut hypothesis holds and Menger's theorem in predicate form gives the
paths. (3 ⇒ 2): Menger's theorem gives the min-cut hypothesis and 3.1 the code. (2 ⇒ 1): by 2.1
`linearCode s v` is a network code.

### Examples

- `C(n, k)` with `k ≤ n` (4.3) satisfies the min-cut hypothesis for `h = k` at every sink: the
  `k` paths through the `k` relays of the sink.

### Dependencies

Layers 1 and 2. Tau Ceti: `forall_reachableWithout_iff_exists_paths`. Mathlib:
`Matrix.det_fromBlocks₂₂`, `MvPolynomial.schwartz_zippel_totalDegree`.

## Layer 4: the butterfly and combination networks

### 4.1 Butterfly network, routing

Define `butterflyArrows`, the nine pairs `0 → 1`, `0 → 2`, `1 → 3`, `2 → 3`, `3 → 4`, `1 → 5`,
`4 → 5`, `2 → 6`, `4 → 6` of `Fin 7`, and `butterflyHom x y`, one arrow for each listed pair:
source `0`, relays `1` and `2`, bottleneck `3 → 4`, sinks `5` and `6`.

`butterfly_routing`: every routing scheme of the butterfly network with source `0`, `ℓ` slots
per arrow and `h` symbols that routes to `5` and to `6` has `2h ≤ 3ℓ`; and some routing scheme
with `ℓ = 2` and `h = 3` routes to both.

Checks:
- The largest `h` for `ℓ = 1, 2, 3, 4` is `1, 3, 4, 6`.
- For `ℓ = 1` routing cannot deliver two symbols, while 4.2 delivers two by coding.

*Needs:* nothing beyond the definitions.

(Proved here.) Fix a symbol `i`. The only arrow into `1` is `0 → 1`, into `2` is `0 → 2`, into
`3` are `1 → 3`, `2 → 3`, into `4` is `3 → 4`, into `5` are `1 → 5`, `4 → 5`, into `6` are
`2 → 6`, `4 → 6`. So if `i` is on neither arrow leaving `0`, no arrow carries it and it does not
reach `5`. If `i` is on `0 → 1` but not on `0 → 2`, it reaches `6` only on `4 → 6`, so it is on
`3 → 4`; symmetrically for `0 → 2` alone. A slot carries one symbol, so the symbols on `0 → 1` and
`0 → 2` occupy distinct slots: with `x` the number of symbols on both arrows and `y` the number on
exactly one, `2x + y ≤ 2ℓ` and `y ≤ ℓ` (the bottleneck), and `h = x + y`. Then
`2h = (2x + y) + y ≤ 3ℓ`. Attainment: symbol `0` on `0 → 1`, `0 → 2`, `1 → 5`, `2 → 6`; symbol `1`
on `0 → 1`, `1 → 5`, `1 → 3`, `3 → 4`, `4 → 6`; symbol `2` on `0 → 2`, `2 → 6`, `2 → 3`, `3 → 4`,
`4 → 5`; each arrow uses at most two slots.

### 4.2 Butterfly network, coding

`butterfly_coding`: over every field `F` some valuation of the coefficients of dimension `2`
on the butterfly network makes both `5` and `6` decode.

*Needs:* 2.1.

(Proved here.) Send `x₁` on `0 → 1`, `x₂` on `0 → 2`, forward them on the arrows out of `1` and
`2`, and send `x₁ + x₂` on `3 → 4`, `4 → 5`, `4 → 6`: coefficients `1` on these pairs and `0`
elsewhere. The global vectors entering `5` are `(1, 0)` and `(1, 1)`, entering `6` are `(0, 1)` and
`(1, 1)`; both pairs have rank `2`, so both sinks decode by 2.1.

### 4.3 Combination network, routing

Define `combinationAdj n k` on `Option (Fin n ⊕ Finset (Fin n))`: the source `none` is adjacent
to every relay `some (inl i)`, and the relay `i` to the sink `some (inr S)` for every `S` with
`i ∈ S` and `|S| = k`; nothing else. Define `combinationHom n k`, one arrow for each adjacent
pair. This is the combination network `C(n, k)`.

`combination_routing`: for `k ≤ n`, every routing scheme of `C(n, k)` with source `none`, `ℓ`
slots per arrow and `h` symbols that routes to every sink has `h (n − k + 1) ≤ n ℓ`.

Checks:
- The hypothesis `k ≤ n` is needed: for `k > n` there are no sinks and `h` is unbounded, while
  `n − k + 1 = 1` in `ℕ`.
- The bound is attained in the cases `(n, k, ℓ) = (4, 2, 3), (4, 2, 6), (5, 3, 3), (3, 2, 2)`,
  with `h = 4, 8, 5, 3`.
- For `n = 2k`, coding (4.4) carries `k` symbols per use and routing less than `2`, so the gain
  `(k + 1)/2` is unbounded.

*Needs:* nothing beyond the definitions.

Locator: Sanders, Egner and Tolhuizen, Theorem 9 and its proof (the case `n = 2k`). (Route written
out here.) For a symbol `i` let `Uᵢ` be the set of relays `j` such that `none → j` carries `i`. The
only arrow into relay `j` comes from the source, so only relays in `Uᵢ` can carry `i` onward, and a
sink `S` receives `i` only from a relay of `S ∩ Uᵢ`. Since `k ≤ n`, if the complement of `Uᵢ` had
at least `k` elements, a `k`-subset of it would be a sink missing `i`; so `|Uᵢ| ≥ n − k + 1`. A slot
carries one symbol, so `Σᵢ |Uᵢ| ≤ nℓ`, and `h (n − k + 1) ≤ nℓ`.

### 4.4 Combination network, coding

`combination_coding`: for `k ≤ n` and every field `F` with `n ≤ |F| + 1` (in `ℕ∞`), some
valuation of dimension `k` on `C(n, k)` makes every sink decode.

Checks:
- Over `F₂, F₃, F₅` and every `k ≤ q + 1`, every `k` of the `q + 1` columns `(1, a, …, a^{k−1})`,
  `a ∈ F`, and `(0, …, 0, 1)` are linearly independent.

*Needs:* 2.1; `Matrix.det_vandermonde_ne_zero_iff`.

(Proved here.) For `k = 0` the unique sink is `∅`, which decodes as `h = 0`. For `k ≥ 1` choose
distinct `a₁, …, a_{min(n, |F|)} ∈ F`, columns `cⱼ = (1, aⱼ, …, aⱼ^{k−1})`, and if `n = |F| + 1`
the extra column `c_n = (0, …, 0, 1)`. Any `k` of the `cⱼ` are independent: without `c_n` their
determinant is a Vandermonde determinant on distinct points; with `c_n`, expanding along it leaves
a `(k − 1) × (k − 1)` Vandermonde determinant. Give `none → j` the source coefficients `cⱼ` and
each pair `(none → j, j → S)` the coefficient `1`. The global vectors entering `S` are the `cⱼ`,
`j ∈ S`, a basis, so `S` decodes by 2.1.

### 4.5 Field size lower bound

`le_card_add_one_of_combination_coding`: if some valuation of dimension `2` over a finite field
`F` on `C(n, 2)` makes every sink decode, then `n ≤ |F| + 1`.

Checks:
- The largest number of pairwise independent vectors in `F²` is `q + 1` for `q = 2, 3, 5`.
- `F²` is the union of its `q + 1` lines through `0` but of no `q` of them (`q = 2, 3`), so the
  covering lemma of 3.1 is sharp.

*Needs:* 2.1.

(Proved here.) Let `fⱼ ∈ F²` be the global vector of `none → j`. The arrow `j → S` carries a
multiple of `fⱼ` by `G = B + G K`, its only incoming arrow being `none → j`. Decoding at
`S = {i, j}` needs rank `2` on these two arrows (2.1), so `fᵢ` and `fⱼ` are linearly independent
for `i ≠ j`. Pairwise independent nonzero vectors span distinct lines through `0`, and `F²` has
`(q² − 1)/(q − 1) = q + 1` of them, so `n ≤ q + 1`.

### Examples

- `C(3, 2)` over `F₂`: the vectors `(1, 0)`, `(0, 1)`, `(1, 1)` solve it; `C(4, 2)` has no solution
  over `F₂` and has one over `F₃` (add `(1, 2)`).

### Dependencies

Layer 2. Mathlib: `Matrix.det_vandermonde_ne_zero_iff`.

## Scope and ownership

Already in the libraries, and therefore not targets: Menger's theorem for arrow-disjoint directed
paths, with reachability after deleting arrows and arrow walks (Tau Ceti,
`TauCeti.forall_reachableWithout_iff_exists_paths`); max-flow min-cut for single source and sink
(Tau Ceti, cited by GraphConnectivityAndFlows); the Schwartz–Zippel lemma (Mathlib).

Bordering statements left to others: GraphConnectivityAndFlows names Edmonds' disjoint
arborescences, which give the broadcast case by routing, as outside its scope; it is not treated
here either. BoundsOnCodes states the MDS property of generalized Reed–Solomon codes; 4.4 uses
only the Vandermonde determinant and the doubly extended code with `n = |F| + 1`, which it does
not state. The butterfly network here is the network of Ahlswede, Cai, Li and Yeung, not the
butterfly permutation network. Multiple-unicast and multi-source coding, non-scalar and
convolutional codes, networks with cycles and delays, network error correction, and algorithms
and running times are not treated.

**Prior formalization.** Two public Lean developments touch this roadmap; neither proves a
target here, and nothing is taken from them.

- [coded-sorting-lean](https://github.com/rtyu-1/coded-sorting-lean) by Sirui Liu (MIT, Lean
  4.19.0; read at commit b6028c3), the formalization accompanying Li, Li and Liu,
  arXiv:2610.20079. It concerns undirected multiple-unicast networks with unit capacities shared
  between both directions, in a synchronous bit-level protocol model. In
  `CodedSorting/NetworkCoding/Model/NetworkProtocol.lean` an oriented network is a structure
  `RankedNetwork` with tail and head maps and a rank increasing along every edge, and a binary
  linear multiple-unicast code is given by local linear maps at the vertices; the edge values are
  computed by recursion on the rank and are the unique solution of the local equations
  (`edgeValue_unique`), and a correct code is pipelined over `k` batches with unit edge
  occupancy (`finite_pipeline`). In `CodedSorting/NetworkCoding/Model/NetworkRates.lean` it proves a one-bit-per-step cut bound for
  the cut around a source of degree one (`NetworkCut.recovered_bits_le_steps`,
  `block_bits_le_time`) and defines coding and fractional routing capacities; in
  `NetworkCoding/Theorem32/Theorem.lean` it proves for one concrete network that binary linear
  coding has capacity `1` and fractional routing at most `1 − 33/338432` (`theorem_3_2`). Its
  codes are binary and given by local maps rather than coefficients, and our `IsRanked` is a
  property of an arrow family rather than a structure. It has no multicast, no cut-set
  bound for general cuts, no transfer matrices, no existence or random-coding theorem, and no
  butterfly or combination network.
- [theorem-atlas](https://github.com/FawadHa1der/theorem-atlas) by Fawad Haider (no licence
  file; read at commit 28bb3f0). In
  `MoeDualBiasNetworkCodingAndShamirSharingFrontier.lean` (folder
  `04-bellman-contraction-and-mdp-compression`),
  `butterfly_linear_network_coding_achieves_2bit_multicast` checks that two XOR decoders on
  `Fin 2` recover a pair of bits, and
  `butterfly_store_and_forward_routing_bottleneck_impossibility` that a decoder fed two copies of
  one bit cannot recover two. There is no network, no routing scheme and no rate; 4.1 and 4.2 are
  stated on the network for every field and every number of slots.

The cooperative multicast cost-sharing files of cslib-frontier and atlas-lean
(`MulticastCostSharing`) are about a different subject. cslib-frontier also proves Menger's
theorem for arc-disjoint paths in multidigraphs (`CslibFrontier/Algorithms/Lean/MaxFlow/Menger.lean`)
and basic facts on Edmonds' branchings (`Digraph/Branching.lean`); the routes here use Tau Ceti's
Menger theorem instead.

## Exact supplier contracts

### From Mathlib

- `Fintype.card_le_of_injective` (`Mathlib/Data/Fintype/Card.lean`): an injection between finite
  types gives `card α ≤ card β`.
- `IsNilpotent.isUnit_one_sub` (`Mathlib/RingTheory/Nilpotent/Basic.lean`): in a ring, `1 − r` is
  a unit for nilpotent `r`.
- `Matrix.isUnit_iff_isUnit_det` (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`): a
  square matrix is a unit iff its determinant is.
- `Matrix.mul_nonsing_inv`, `Matrix.inv_eq_right_inv`
  (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`):
  over a commutative ring, `A * A⁻¹ = 1` when `det A` is a unit; `A * B = 1` gives `A⁻¹ = B`.
- `Matrix.vecMul_injective_iff` (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`):
  `v ↦ v ᵥ* M`
  is injective iff the rows of `M` are linearly independent.
- `Matrix.rank_eq_finrank_span_row` (`Mathlib/LinearAlgebra/Matrix/Rank.lean`): over a field with
  finitely many rows, the rank is the dimension of the row span.
- `linearIndependent_iff_card_eq_finrank_span`
  (`Mathlib/LinearAlgebra/Dimension/OrzechProperty.lean`):
  a finite family is independent iff its size is the dimension of its span.
- `RingHom.map_det` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`): a ring homomorphism
  commutes with the determinant.
- `Matrix.det_fromBlocks₂₂` (`Mathlib/LinearAlgebra/Matrix/SchurComplement.lean`):
  `det [[A, B], [C, D]] = det D · det (A − B D⁻¹ C)` for invertible `D`.
- `MvPolynomial.schwartz_zippel_totalDegree` (`Mathlib/Algebra/MvPolynomial/SchwartzZippel.lean`):
  over a domain, a nonzero `p` in `n` variables vanishes on at most the fraction
  `totalDegree p / |S|` of `S^n`.
- `Matrix.det_vandermonde_ne_zero_iff` (`Mathlib/LinearAlgebra/Vandermonde.lean`): over a domain
  the Vandermonde determinant is nonzero iff the points are distinct.

### From Tau Ceti

- `TauCeti.ReachableWithout` (`TauCeti/Combinatorics/Network/Walk.lean`): some walk from `s` to `t`
  traverses no arrow of the given set.
- `TauCeti.forall_reachableWithout_iff_exists_paths`
  (`TauCeti/Combinatorics/Network/Menger/Edge.lean`): for finite `V` and finite arrow types,
  `t` stays reachable after deleting any fewer than `k` arrows iff there are `k` paths from `s` to
  `t` with pairwise disjoint arrow lists.

## References

- R. Ahlswede, N. Cai, S.-Y. R. Li, R. W. Yeung, *Network information flow*, IEEE Trans. Inform.
  Theory 46 (2000), 1204–1216. Cited through Ho et al. and Sanders et al.
- T. Ho, M. Médard, R. Koetter, D. R. Karger, M. Effros, J. Shi, B. Leong, *A random linear network
  coding approach to multicast*, IEEE Trans. Inform. Theory 52 (2006), 4413–4430.
- P. Sanders, S. Egner, L. Tolhuizen, *Polynomial time algorithms for network information flow*,
  Proc. 15th ACM Symposium on Parallel Algorithms and Architectures (SPAA 2003), 286–294. The
  journal version is S. Jaggi et al., IEEE Trans. Inform. Theory 51 (2005), 1973–1982.
- R. Koetter, M. Médard, *An algebraic approach to network coding*, IEEE/ACM Trans. Networking 11
  (2003), 782–795. Cited through Ho et al.
- B. Li, Z. Li, S. Liu, *Undirected multiple-unicast network coding and faster external-memory
  integer sorting*, arXiv:2610.20079.
