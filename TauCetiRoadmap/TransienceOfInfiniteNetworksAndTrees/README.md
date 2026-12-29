# Roadmap: transience of infinite networks and random walks on trees

**Summary.** This roadmap carries the electrical theory of random walks from finite networks to
infinite ones and applies it to trees. A network is a symmetric conductance function on a countable
vertex set such that every vertex has finite weight, the sum of the conductances at it (it may have
infinitely many neighbours), and, for most statements, connected with infinitely many vertices. The
effective resistance `R(a ↔ ∞)` from a vertex to infinity is the supremum of the resistances of the
finite wired networks, in which all vertices outside a finite set are merged into one. The headline
theorems:

- **Exhaustions and Dirichlet's principle.** Along every increasing sequence of finite sets
  covering the vertices, the wired resistances increase to `R(a ↔ ∞)`, and `1/R(a ↔ ∞)` is the
  infimum of the energies of the finitely supported potentials equal to `1` at `a`.
- **The Nash-Williams criterion and the current.** Pairwise disjoint cutsets `Π_k` separating `a`
  from infinity give `R(a ↔ ∞) ≥ ∑_k (∑_{e ∈ Π_k} c(e))⁻¹`. When `R(a ↔ ∞) < ∞` the wired currents
  converge to the unique unit flow from `a` to infinity of least energy, and that energy is
  `R(a ↔ ∞)`.
- **The Green function and T. Lyons's criterion.** The expected number of visits to `x` of the
  walk started at `a` is `c(x) R(a ↔ ∞) P_x(τ_a < ∞)`; so the walk is transient exactly when
  `R(a ↔ ∞) < ∞`, and a transient walk admits a unit flow to infinity of finite energy.
- **Lyons's theorem.** On a locally finite tree, the walk whose conductance on the edge into a
  vertex at depth `n` is `λ^(−n)` is transient for `0 < λ < br T` and recurrent for
  `λ > br T`, where `br T` is the branching number.

The finite theory (Dirichlet, Thomson, Nash-Williams between two vertices, the walk of a finite
network) is pinned in Tau Ceti along the roadmap ElectricalNetworksAndRandomWalks, whose escape
probability formula feeds the Green function here.
The branching number, cutsets and flows on trees come from BranchingNumberAndTreePercolation;
recurrence and transience are the pinned notions for Markov kernels.

Layer 1 is the electrical theory of infinite networks; it defines the walk but proves nothing
about it. Layer 2 links the two. Layer 3 applies both to trees.

## How to read the build

Layer 1 defines the networks, the wired networks, the resistance to infinity, potentials and unit
flows, and states five theorems on them. Layer 2 defines nothing new and states two theorems on the
walk; it uses Layer 1. Layer 3 copies the tree notions of its supplier, defines the vertex type and
the biased network of a tree, and states three theorems; it uses Layers 1 and 2. §3.1 is proved in
`Suggested.lean`, and so is the lemma of §1.1 that a locally finite network has finite weights. The
targets are the nine `sorry` theorems of §§1.2, 1.3, 1.4, 1.5 (Thomson's bound at infinity and the
current), 2.1, 2.2, 3.2 and 3.3.

## Conventions

- **Networks.** `N` is a pinned network `TauCeti.ElectricalNetwork V`: `c(x, y) = c(y, x) ≥ 0` on a
  vertex type `V`, which may be infinite; loops `c(x, x)` are allowed. Two vertices are adjacent
  when they are distinct and `c(x, y) > 0` (the pinned graph of `N`). The weight of a vertex is
  `c(x) = ∑_y c(x, y)`, and `N` has finite weights when this series converges for every `x`
  (Lyons–Peres (2.6), p. 26); a vertex may then have infinitely many neighbours. Where the series
  diverges the weight takes the junk value `0`; finite weights are assumed wherever the weight is
  read. `N` is locally finite when every `c(x, ·)` has finite support; a locally finite network has
  finite weights.
- **The walk.** For countable `V` with singletons measurable, the walk steps from `x` to `y` with
  probability `c(x, y)/c(x)` when `0 < c(x) < ∞` (computed in `[0, ∞]`), and stays at `x`
  otherwise. It is recurrent or transient at `a` in the pinned sense, `τ_a` is the first time
  `n ≥ 0` the path is at `a` (so `P_a(τ_a < ∞) = 1`), and `G(a, x)` is the expected number of
  visits to `x`, counting time `0`, in `[0, ∞]`. Identities between random objects used in the
  routes (the coupling of §2.1) hold almost surely, for all indicated times simultaneously.
- **Wired networks.** For a finite set `S` of vertices, the wired network `G_S^W` has vertex set
  `S ∪ {z}`; it keeps `c(x, y)` for `x, y ∈ S` and joins `x ∈ S` to `z` with conductance
  `∑_{y ∉ S} c(x, y)`. `R_S` is the pinned effective resistance from `a` to `z` in `G_S^W`, and
  `v_S` the pinned voltage of the unit current from `a` to `z`, extended by `0` outside `S`. When
  `a ∉ S` both are `0`; when `G_S^W` is disconnected the pinned resistance is the junk value `0`.
- **Resistance to infinity.** `R(a ↔ ∞) = sup_S R_S ∈ [0, ∞]` over all finite `S`. On a finite or
  disconnected network this is a junk value (two vertices `a — b` with `c = 1` give `1`), so the
  targets of Layer 1 other than Thomson's bound of §1.5 assume `V` infinite and `N` connected;
  Thomson's bound assumes only that `N` has finite weights and `θ` is a unit flow from `a` to
  infinity. On a connected network with finite weights on an infinite type, every `G_S^W` with
  `a ∈ S` is connected and `R(a ↔ ∞) ≥ 1/c(a) > 0`.
- **Energies.** The energy of a potential `f` is `E(f) = ½ ∑_x ∑_y c(x, y)(f(x) − f(y))²` and the
  energy of `θ` is `E(θ) = ½ ∑_x ∑_y θ(x, y)²/c(x, y)`, both in `[0, ∞]`, with terms of zero
  conductance counted `0`. A unit flow from `a` to infinity is `θ(x, y) = −θ(y, x)`, zero where
  `c(x, y) = 0`, with `∑_y |θ(x, y)| < ∞` for every `x` and `∑_y θ(x, y)` equal to `1` at `x = a`
  and `0` at every other `x` (Lyons–Peres p. 38). When `N` has finite weights, `θ` is zero where
  `c(x, y) = 0` and `E(θ) < ∞`, the sums `∑_y |θ(x, y)|` are finite, since
  `(∑_y |θ(x, y)|)² ≤ c(x) ∑_y θ(x, y)²/c(x, y)` (Lyons–Peres (2.15), p. 38).
- **Cutsets of a network.** A set of unordered pairs separates `a` from infinity when every infinite
  path `a = p₀, p₁, …` of distinct vertices with `p_n` adjacent to `p_{n+1}` uses one of its pairs.
  A pair `{x, y}` has conductance `c(x, y)`, and a set `Π` of pairs, finite or infinite, has
  conductance `c(Π) = ∑_{e ∈ Π} c(e) ∈ [0, ∞]`.
- **Trees.** `T` is a pinned locally finite plane tree: vertices are words, the root `[]`, the
  children of `x` are `x ++ [j]` for `1 ≤ j ≤ d(x)`, `|x|` is the length. A non-root vertex `x`
  stands for the edge from its parent. Rays, cutsets, flows, strength and `br T ∈ [0, ∞]` are
  those of BranchingNumberAndTreePercolation (Conventions there): a cutset is a set of non-root
  vertices meeting every ray, the root excluded, and `br T = 0` for a finite tree.
- **The biased network.** For `λ ∈ [0, ∞)`, the network `RW_λ` on the vertices of `T` gives the
  edge between a non-root `x` and its parent conductance `λ^(−|x|)`, other pairs `0`. For `λ = 0`
  every conductance is `0⁻¹ = 0` (the junk inverse), so the walk stays at the root. The value
  `λ = ∞` is not in the range.

## Layer 1: infinite networks and the resistance to infinity

### 1.1 Networks, wired networks and the resistance to infinity

Define `IsLocallyFiniteNetwork`, `vertexWeight`, `walkPMF`, `walk`, `wired`, `wiredVoltage`,
`wiredResistance` and `resistanceToInfty` as in the Conventions. This section has no target.

- The walk is a Markov kernel.
- A locally finite network has finite weights, as the targets of Layers 1 and 2 assume (proved in
  `Suggested.lean`).
- The sums in `vertexWeight` and `wired`, and in the unit flows of §1.5, are sums of series
  (Mathlib's `tsum`), not `finsum`, which is `0` when infinitely many terms are nonzero. On a
  locally finite network the two agree.

*Needs:* Mathlib `PMF.normalize`, `summable_of_hasFiniteSupport`; Tau Ceti
`TauCeti.ElectricalNetwork`, `ProbabilityTheory.Kernel.ofPMF`,
`TauCeti.ElectricalNetwork.effResistance`.

**Checks.**

- Half-line `0, 1, 2, …` with `c(k, k + 1) = 2^k`, `a = 0`: for `S = {0, …, n − 1}` the wired
  resistance is `∑_{k < n} 2^(−k) = 2 − 2^(1−n)`, and `R(0 ↔ ∞) = 2`.
- Two vertices `a — b`, `c = 1`: `S = {a}` gives `1`, and `S = {a, b}` gives the junk `0` (the
  merged vertex is isolated), so `R(a ↔ ∞) = 1`, a junk value with no meaning.
- The star of rays, where `a` has infinitely many neighbours: disjoint rays `x_{k,0}, x_{k,1}, …`
  for `k ≥ 1`, with `c(a, x_{k,0}) = 2^(−k)` and `c(x_{k,j}, x_{k,j+1}) = 2^(j+1−k)`. Here
  `c(a) = 1`, and `S = {a}` gives `R_S = 1`; with `finsum` the edge from `a` to `z` would have
  conductance `0`. The `k`-th ray has resistance `2^k + ∑_{j ≥ 0} 2^(k−j−1) = 2^(k+1)` from `a`, so
  `1/R(a ↔ ∞) = ∑_{k ≥ 1} 2^(−k−1) = 1/2`. For `S = {a} ∪ {x_{k,j} : k ≤ n, j < n}`,
  `1/R_S = (1 − 2^(−n))/(2 − 2^(−n)) + 2^(−n)`, which decreases to `1/2`.

### 1.2 Exhaustions

On a connected network with finite weights on an infinite type, for every vertex `a` and every
increasing sequence `S_n` of finite sets whose union is `V`, the resistances `R_{S_n}` increase in
`n` and tend to `R(a ↔ ∞)` (Lyons–Peres §2.2, p. 26, and Exercise 2.4, p. 27; the exercise is proved
in the route).

- In particular the limit does not depend on the exhaustion, and `R(a ↔ ∞)` is the effective
  resistance to infinity of Lyons–Peres §2.2.

*Needs:* §1.1; Tau Ceti `TauCeti.ElectricalNetwork.isLeast_dirichletEnergy`.

**Checks.**

- ℤ with unit conductances, `a = 0`: `S = [−n, n]` gives `(n + 1)/2` and `S = [−n, 2n]` gives
  `1/(1/(n + 1) + 1/(2n + 1))`; both tend to `∞ = R(0 ↔ ∞)`.
- Half-line of §1.1: `S = {0, 1, 3}` gives `3/2`, the value for `{0, 1}`; vertex `3` is joined
  only to merged vertices and carries no current.
- Negative control for the infinite type: on the two-vertex network of §1.1 the sequence
  `{a}, {a, b}, {a, b}, …` gives `1, 0, 0, …`, neither increasing nor tending to `1`.

Route. Fix finite `S ∋ a`. `G_S^W` is connected: a path in `N` from `x ∈ S` to a vertex outside
`S` exists since `V` is infinite and `N` connected, and its first step out of `S` is an edge to
`z`. For a potential `g` on `S ∪ {z}` with `g(z) = 0`, its wired energy equals `E(f)` for the
extension `f` of `g` by `0`: the pairs `(x, y)` with `x ∈ S`, `y ∉ S` contribute
`∑_{x ∈ S} ∑_{y ∉ S} c(x, y) f(x)²`, which is the energy of the edges to `z`. The pinned Dirichlet
principle then gives `1/R_S = inf {E(f) : f(a) = 1, f = 0 off S}`. Enlarging `S` enlarges the
class, so `R_S` increases with `S`, and the sets with `a ∉ S`, where `R_S = 0`, come first. Every
finite `S` lies in some `S_n`, so `sup_n R_{S_n} = sup_S R_S`, and a monotone sequence tends to its
supremum.

### 1.3 Dirichlet's principle at infinity

On a connected network with finite weights on an infinite type, `1/R(a ↔ ∞)` is the infimum of
`E(f)` over the finitely supported `f` with `f(a) = 1`, in `[0, ∞]` (Lyons–Peres Exercise 2.93, p.
68; proved in the route). Define `potentialEnergy` and prove `inv_resistanceToInfty`.

- The walk is recurrent exactly when this infimum is `0` (by §2.1).

*Needs:* §§1.1–1.2; Mathlib `ENNReal.inv_iSup`.

**Checks.**

- ℤ with unit conductances: the tent `f(k) = max(0, 1 − |k|/n)` has energy `2/n`, so the infimum
  is `0`, matching `R(0 ↔ ∞) = ∞`.
- Half-line of §1.1: `f(k) = 2^(−k)` for `k < n` and `0` beyond has energy `1/2 + 2^(−n)`,
  tending to `1/2 = 1/R(0 ↔ ∞)`.

Route. By the route of §1.2, `1/R_S` is the infimum of `E(f)` over `f` with `f(a) = 1` and support
in `S`, for each finite `S ∋ a`. The inverse of a supremum in `[0, ∞]` is the infimum of the
inverses, and the infimum over `S` of the infima over supports in `S` is the infimum over all
finitely supported `f`.

### 1.4 The Nash-Williams criterion

On a connected network with finite weights on an infinite type, let `Π_k`, indexed by any type, be
pairwise disjoint sets of pairs, finite or infinite, each separating `a` from infinity. Then
`∑_k c(Π_k)⁻¹ ≤ R(a ↔ ∞)` in `[0, ∞]`, with `0⁻¹ = ∞` and `∞⁻¹ = 0` (Lyons–Peres (2.14), p. 37, for
finite cutsets of a locally finite network, and Exercise 2.82, p. 67, in this generality; proved in
the route). Prove `tsum_inv_le_resistanceToInfty`.

- If the left side is infinite, the walk is recurrent (by §2.1).

*Needs:* §§1.1, 1.3; Mathlib `nonempty_sections_of_finite_inverse_system`, `tsum_eq_iSup_sum`.

**Checks.**

- Half-line of §1.1 with `Π_k = {{k, k + 1}}`: the sum is `∑_k 2^(−k) = 2 = R(0 ↔ ∞)`, with
  equality.
- ℤ with unit conductances and `Π_k = {{k, k + 1}, {−k, −k − 1}}`, `k ≥ 0`: each has conductance
  `2`, the sum is `∞`, and the walk is recurrent.
- Negative control for disjointness: the half-line with `Π_1 = Π_2 = Π_3 = {{0, 1}}` gives
  `3 > 2 = R(0 ↔ ∞)`.
- Infinite cutsets: on the star of rays of §1.1, let `Π_0` be the set of the edges at `a`, and
  `Π_j`, for `j ≥ 1`, the set of the edges `{x_{k,j−1}, x_{k,j}}`, `k ≥ 1`. Then
  `c(Π_j) = ∑_{k ≥ 1} 2^(j−k) = 2^j`, and the sum is `∑_{j ≥ 0} 2^(−j) = 2 = R(a ↔ ∞)`, with
  equality.
- An empty cutset: a star with centre `a`, leaves `k ≥ 1` and `c(a, k) = 2^(−k)` has no infinite
  path of distinct vertices, so `Π = ∅` separates `a` from infinity and the left side is `0⁻¹ = ∞`.
  The set `S = {a, 1, …, n}` gives `R_S = 2^n`, so `R(a ↔ ∞) = ∞`.

Route. First, let `Π` separate `a` from infinity and let `ε > 0`. There is a finite set `A ∋ a` such
that the pairs outside `Π` with exactly one vertex in `A` have total conductance at most `ε`. Start
from `L_0 = {a}`. Given a finite set `L_n`, choose for each `x ∈ L_n` a finite set `F(x)` of
vertices `y` adjacent to `x` with `{x, y} ∉ Π`, such that the other `y` of this kind have total
conductance `∑ c(x, y) ≤ 2^(−n−1) ε/|L_n|`; this is possible since `c(x) < ∞`. Let `L_{n+1}` be the
union of the `F(x)`, `x ∈ L_n`, without `L_0 ∪ … ∪ L_n`. If every `L_n` were nonempty, König's
lemma, applied to the finite sets of sequences `x_0 = a, x_1, …, x_n` with
`x_{m+1} ∈ F(x_m) ∩ L_{m+1}`, would give an infinite path of distinct vertices from `a` with no pair
in `Π`, a contradiction. So `L_n = ∅` for some `n`, and `A = L_0 ∪ … ∪ L_{n−1}` is finite and
contains `F(x)` for every `x ∈ A`; the bounds add up to at most `ε`.

Now let `F` be a finite nonempty set of indices with `c(Π_k) < ∞` for `k ∈ F`, let `ε > 0`, and let
`A_k` be the set `A` for `Π_k`. If `c(Π_k) = 0` for some `k`, the indicator function of `A_k` has
energy at most `ε`, for every `ε`, so `R(a ↔ ∞) = ∞` by §1.3. Otherwise let
`r = ∑_{k ∈ F} c(Π_k)⁻¹`, `w_k = c(Π_k)⁻¹/r` and `f = ∑_{k ∈ F} w_k 1_{A_k}`. This function has
finite support and `f(a) = 1`. For a pair `e = {x, y}` let `b_k(e)` be `1` if exactly one of `x, y`
is in `A_k`, and `0` otherwise. Since `e` is in at most one `Π_k` and `∑ w_k = 1`, for every `t > 0`

`(f(x) − f(y))² ≤ (1 + t) ∑_{k : e ∈ Π_k} w_k² + (1 + 1/t) ∑_{k : e ∉ Π_k} w_k b_k(e)`.

Multiply by `c(e)` and sum over the pairs:
`E(f) ≤ (1 + t) ∑_k w_k² c(Π_k) + (1 + 1/t) ε = (1 + t)/r + (1 + 1/t) ε`. By §1.3,
`1/R(a ↔ ∞) ≤ E(f)`. Let `ε → 0` and then `t → 0`: `r ≤ R(a ↔ ∞)`. An index with `c(Π_k) = ∞`
contributes `0`, and so does an empty `F`, so the supremum over `F` gives the theorem.

### 1.5 The current to infinity

Define `IsUnitFlowToInfty` and `flowEnergyToInfty` as in the Conventions.

Thomson's bound at infinity: on a network with finite weights, every unit flow `θ` from `a` to
infinity has `R(a ↔ ∞) ≤ E(θ)` in `[0, ∞]` (Lyons–Peres, proof of Theorem 2.11, p. 39, for connected
networks and flows of finite energy; the restriction to a wired network is written out in the
route). Neither connectivity, nor an infinite type, nor `R(a ↔ ∞) < ∞` is assumed: when
`R(a ↔ ∞) = ∞` the bound says that every unit flow from `a` to infinity has infinite energy, and on
a finite type no unit flow from `a` to infinity exists, since the net outflows of an antisymmetric
function sum to `0`. Prove `resistanceToInfty_le_flowEnergyToInfty`. This section owns the bound on
the pinned networks; the current below, §3.2 and the worked example use it. It was first formalized,
on its own networks, in PaperLib (Prior formalization, §1.5).

On a connected network with finite weights on an infinite type with `R(a ↔ ∞) < ∞`, there is a unit
flow `i` from `a` to infinity with `E(i) = R(a ↔ ∞)`; every unit flow `θ` with `E(θ) ≤ R(a ↔ ∞)`
equals `i`; and along every exhaustion `S_n` as in §1.2,
`c(x, y)(v_{S_n}(x) − v_{S_n}(y)) → i(x, y)` for all `x, y` (Lyons–Peres Proposition 2.12, p. 39,
for the electrical part). Prove `exists_currentToInfty`.

- The voltages `v_{S_n}` increase to a limit `v` with `v(a) = R(a ↔ ∞)`, and `i = c · dv`.

*Needs:* §§1.1–1.2; Mathlib `Finset.sq_sum_div_le_sum_sq_div`, `tsum_eq_iSup_sum`, `tsum_prod`,
`tendsto_finsetSum`, `ENNReal.continuous_ofReal`, `le_of_tendsto'`,
`tendsto_tsum_of_dominated_convergence`; Tau Ceti
`TauCeti.ElectricalNetwork.effResistance_le_flowEnergy`,
`TauCeti.ElectricalNetwork.harmonicAt_voltage`, `TauCeti.ElectricalNetwork.voltage_nonneg`,
`TauCeti.ElectricalNetwork.voltage_le_effResistance`,
`TauCeti.ElectricalNetwork.sum_cond_mul_voltage_sub_eq_one`,
`TauCeti.ElectricalNetwork.exists_mem_le_of_harmonicAt`.

**Checks.**

- Half-line of §1.1: `i(k, k + 1) = 1` for all `k`, `E(i) = ∑_k 2^(−k) = 2`, `v(k) = 2^(1−k)`,
  and each wired current is `1` on every edge of `S = {0, …, n − 1}`, the last into `z`.
- Binary tree with unit conductances, `a` the root: `R = 1`, `i` halves at every vertex and has
  energy `∑_{n ≥ 1} 2^n 4^(−n) = 1`; the unit flow sending `3/4` and `1/4` into the two children of
  the root and halving below has energy `5/4 > 1`.
- Thomson's bound with `R(a ↔ ∞) = ∞`: on ℤ with unit conductances, the unit flow sending `1/2`
  along each edge away from `0` has energy `∑_{k ≥ 0} 2 · (1/2)² = ∞`.
- Star of rays of §1.1: `i` sends `2^(−k)` along the `k`-th ray, and
  `E(i) = ∑_{k ≥ 1} 4^(−k) 2^(k+1) = 2 = R(a ↔ ∞)`.

Route of Thomson's bound (own wiring argument for Lyons–Peres's restriction step in the proof of
Theorem 2.11): for `S ∌ a`, `R_S = 0`. For a unit flow `θ` and finite `S ∋ a`, put
`θ_S(x, y) = θ(x, y)` on `S` and `θ_S(x, z) = ∑_{y ∉ S} θ(x, y)`, a series that converges
absolutely; the node sum of `θ_S` at `x ∈ S` is `∑_y θ(x, y)`, so it is a unit flow from `a` to `z`
in `G_S^W`, and it vanishes where `c(x, z) = 0`, since then `c(x, y) = 0` for all `y ∉ S`. By
Cauchy–Schwarz on finite sets of `y ∉ S` with `c(x, y) > 0`, and in the limit,
`θ_S(x, z)²/c(x, z) ≤ ∑_{y ∉ S} θ(x, y)²/c(x, y)`, so its energy is at most `E(θ)`, and the pinned
Thomson bound (no connectivity needed) gives `R_S ≤ E(θ)`; take the supremum over `S`.

Route of the current. Monotone voltages (own argument): for every finite `S ∋ a`, the pinned bounds
on voltages give `0 ≤ v_S ≤ v_S(a) = R_S`. For `S ⊆ S'` containing `a`, let `u = v_{S'} − v_S` on
`S'` and `u(z) = 0`, a function on the vertices of the finite network `G_{S'}^W`. A vertex `x ∈ S`
has the weight `c(x)` in `G_S^W` and in `G_{S'}^W`, and `v_S` is `0` on `S' \ S` and at `z`; so in
`G_{S'}^W` both `v_S` and `v_{S'}` are harmonic at every vertex of `S \ {a}` and send a unit current
out of `a`, the wired networks being connected by the route of §1.2. Hence `u` is harmonic at every
vertex of `S`, and `u ≥ 0` on `B = (S' \ S) ∪ {z}`, where `v_S = 0`. Every `x ∈ S` reaches `z` in
`G_{S'}^W`, so the pinned maximum principle applied to `−u` gives `b ∈ B` with `u(x) ≥ u(b) ≥ 0`,
and `u ≥ 0`. An exhaustion `S_n` exists, since a vertex of finite weight has countably many
neighbours, so that the connected network `N` has countably many vertices. Along it, `v_{S_n}`
increases to `v` with `v(a) = R(a ↔ ∞) < ∞`, and `i = c · dv` is the pointwise limit of the wired
currents. The node conditions, `∑_y c(x, y)(v_S(x) − v_S(y))` equal to `1` at `x = a` and to `0` at
the other `x ∈ S`, pass to the limit by dominated convergence, since `|v_S(x) − v_S(y)| ≤ R(a ↔ ∞)`
and `∑_y c(x, y) < ∞`; the same bound gives `∑_y |i(x, y)| < ∞`. The wired energy of the current
equals its energy in `N`, since `∑_{y ∉ S} (c(x, y) v_S(x))²/c(x, y)` is
`(c(x, z) v_S(x))²/c(x, z)`; it is `R_S ≤ R(a ↔ ∞)`. For a finite set `F` of ordered pairs, the
half-sum of `i(x, y)²/c(x, y)` over `F` is the limit of the same half-sums of the wired currents of
`S_n` (`tendsto_finsetSum`, `ENNReal.continuous_ofReal`), each at most `R_{S_n} ≤ R(a ↔ ∞)`; so it
is at most `R(a ↔ ∞)` (`le_of_tendsto'`); writing the double sum as one sum over ordered pairs
(`tsum_prod`), `tsum_eq_iSup_sum` gives `E(i) ≤ R(a ↔ ∞)`. Thomson's bound gives equality.
Uniqueness: by the parallelogram identity (Lyons–Peres (2.16)),
`E((θ + i)/2) + E((θ − i)/2) = (E(θ) + E(i))/2 ≤ R(a ↔ ∞)`, and `(θ + i)/2` is a unit flow, since
absolutely convergent series can be added; so `E((θ − i)/2) = 0`. For a second exhaustion the
voltages interleave by the monotonicity in `S`, so the limit is the same.

### Dependencies

§1.1 uses the pinned networks and kernels; §1.2 uses §1.1; §§1.3 and 1.5 use §§1.1–1.2; §1.4 uses
§§1.1 and 1.3.

## Layer 2: the random walk

### 2.1 The Green function

On a connected network with finite weights on an infinite type with countable `V`, for all vertices
`a` and `x`, `G(a, x) = c(x) R(a ↔ ∞) P_x(τ_a < ∞)` in `[0, ∞]` (Lyons–Peres Proposition 2.12, p.
39, for transient networks, through Theorem 2.3, p. 27; here also for recurrent ones, where both
sides are `∞`). Prove `tsum_pow_walk_apply_singleton`.

- At `x = a`: `G(a, a) = c(a) R(a ↔ ∞)`, and the probability of never returning to `a` is
  `1/(c(a) R(a ↔ ∞))`, with `1/∞ = 0`.
- The walk is transient at `a` exactly when `R(a ↔ ∞) < ∞` (Lyons–Peres Theorem 2.3).

*Needs:* §§1.1–1.2; ElectricalNetworksAndRandomWalks §3.1; Mathlib
`MeasureTheory.tendsto_measure_iInter_atTop`; Tau Ceti
`ProbabilityTheory.Kernel.tsum_pow_apply_singleton_self`,
`ProbabilityTheory.Kernel.tsum_pow_comp_apply_singleton`.

**Checks.**

- Binary tree with unit conductances, `a` the root: `c(a) = 2`, `R = 1`, so `G(a, a) = 2` and the
  return probability is `1/2`. For a child `x`, `c(x) = 3` and `P_x(τ_a < ∞) = 1/2`, so
  `G(a, x) = 3/2`; the two children together receive `3` visits, which a direct count on levels
  confirms (from level `1` the walk returns to level `1` with probability `2/3`).
- Star of rays of §1.1: `c(a) = 1` and `R = 2`, so `G(a, a) = 2` and the return probability is
  `1/2`. Directly: the walk steps from `a` to some `x_{k,0}`, from which the edge to `a` has
  conductance `2^(−k)` and the rest of the ray has resistance `∑_{j ≥ 0} 2^(k−j−1) = 2^k`, so it
  escapes with probability `1/2`.
- Escape before leaving `S`: on the binary tree with `S` the vertices of depth `< n`, `n ≥ 1`,
  `R_S = ∑_{k = 1}^n 2^(−k) = 1 − 2^(−n)`, so the wired value `1/(c(a) R_S)` is
  `(1/2)/(1 − 2^(−n))` for every `n`; this is the gambler's-ruin probability
  `(1 − r)/(1 − r^n)`, `r = 1/2`, that the level process (up with probability `2/3`) started at
  level `1` reaches level `n` before level `0`.
- ℤ with unit conductances: both sides are `∞`.

Route.

1. Coupling (stated without proof in Lyons–Peres, pp. 26–27; this is the longest step of Layer 2).
   Fix a finite `S ∋ a`. For `x ∈ S` the weight of `x` in `N` equals its weight in `G_S^W`, since
   `c(x, z) = ∑_{y ∉ S} c(x, y)`; so the two walks have the same transition probability from `x` to
   each `y ∈ S`, and the probability of stepping from `x` to the outside of `S` in `N` is that of
   stepping from `x` to `z` in `G_S^W`. Map each path of the walk on `N` to `S ∪ {z}` by sending its
   vertices outside `S` to `z` and freezing it after its first visit to the outside of `S`; stop the
   walk on `G_S^W` at its first visit to `z`. By induction on `n`, for every word
   `a = x₀, x₁, …, x_n` in `S ∪ {z}` the mapped path and the stopped path start with that word with
   the same probability: both are the product of the same transition probabilities up to the first
   `z`, and `1` after it, while a word with a vertex of `S` after a `z` has probability `0` for both
   (the Markov property of the pinned path law at each step). The event of reaching the outside of
   `S` before returning to `a` is a countable disjoint union of such cylinder events, and so is the
   event of reaching `z` before returning to `a`, word for word; so the two events have the same
   probability.
2. ElectricalNetworksAndRandomWalks §3.1 on `G_S^W` (connected, by the route of §1.2) gives the
   probability `1/(c(a) R_S)` of reaching `z` before returning to `a`, hence, by step 1, of
   reaching the outside of `S` before returning to `a`.
3. For the `n` with `a ∈ S_n`, these events decrease along the exhaustion; their intersection is the
   event of never returning, up to a null set: staying forever in a finite `S_n` without returning
   has probability `0`, since from each vertex of `S_n` a path of at most `|S_n| + 1` steps leaves
   `S_n` or reaches `a`, which the walk follows with probability bounded below. Continuity from
   above and §1.2 give the escape probability `1/(c(a) R(a ↔ ∞))`, and the pinned identity
   `G(a, a) = (1 − return probability)⁻¹` gives `G(a, a) = c(a) R(a ↔ ∞)`.
4. For `x ≠ a`, detailed balance `c(x) pⁿ(x, y) = c(y) pⁿ(y, x)` (induction on `n`) gives
   `c(a) G(a, x) = c(x) G(x, a)`, and the pinned identity `G(x, a) = P_x(τ_a < ∞) G(a, a)`
   concludes; `c(a) > 0` since `a` has a neighbour. When `R(a ↔ ∞) = ∞` the chain is recurrent
   and irreducible, `P_x(τ_a < ∞) > 0`, and both sides are `∞`.

### 2.2 T. Lyons's criterion: transience gives a flow

On a network with finite weights and countable `V` (neither connected nor infinite is assumed), if
the walk is transient at `a`, there is a unit flow from `a` to infinity of finite energy
(Lyons–Peres Theorem 2.11, p. 39, the direction from transience). Prove
`exists_flowEnergyToInfty_lt_top`.

- The converse, transience when such a flow exists, follows from Thomson's bound of §1.5 and §2.1
  applied to the network restricted to the component `K` of `a`, as in the route below. The
  restriction of the flow to `K` is a unit flow of no larger energy: a pair with one vertex in `K`
  and the other outside has zero conductance and carries no flow. And `K` is infinite: on a finite
  `K` the net outflows of the restricted flow sum to `0` by antisymmetry, not to `1`. On connected
  locally finite networks the converse is proved in PaperLib (Scope).

*Needs:* §§1.5, 2.1; Tau Ceti `ProbabilityTheory.Kernel.isRecurrent_iff_tsum_eq_top`,
`ProbabilityTheory.Kernel.isRecurrent_of_finite`.

**Checks.**

- Binary tree with unit conductances: the halving flow of §1.5 has energy `1`.
- A finite connected network: the walk is recurrent, so the hypothesis fails; a flow with unit
  net outflow at `a` and none elsewhere does not exist on a finite type, since the net outflows sum
  to `0`.

Route. Let `K` be the component of `a`. The walk from `a` stays in `K`. If `c(a) = 0` the walk
stays at `a`, and if `K` is finite the walk on `K` is a finite irreducible chain; both are
recurrent, so `K` is infinite and connected. §2.1 on the network restricted to `K` gives
`c(a) R_K(a ↔ ∞) = G(a, a) < ∞`. §1.5 gives the current on `K`; extended by `0`, it is a unit flow
on `N` of the same energy, since pairs leaving `K` have zero conductance.

### Dependencies

§2.1 uses §§1.1–1.2 and ElectricalNetworksAndRandomWalks §3.1; §2.2 uses §§1.5 and 2.1.

## Layer 3: random walks on trees and the branching number

### 3.1 Flows dominated by a summable profile have finite energy

For every flow `θ` on `T`, every `c ≥ 0` on non-root vertices and every `w : ℕ → [0, ∞)` with
`θ(x) ≤ w_{|x|} c(x)` at every non-root vertex, `∑_{x ≠ []} θ(x)²/c(x) ≤ (∑_n w_n) · strength θ` in
`[0, ∞]` (Lyons–Peres Proposition 3.4, p. 81, which states finiteness; the constant is in its
proof). Copy `IsRay`, `IsCutset`, `IsFlow`, `strength` and `branchingNumber` and prove
`tsum_sq_div_le_tsum_mul_strength`. (Proved here.)

- No summability or positivity is assumed: an infinite right side makes the bound empty, and
  `c(x) = 0` forces `θ(x) = 0`.

*Needs:* BranchingNumberAndTreePercolation §§1.1, 1.2, 1.3, 2.1; Tau Ceti
`TauCeti.LocallyFiniteTree.finite_setOf_isVertex_length`,
`TauCeti.LocallyFiniteTree.isVertex_append_singleton`.

**Checks.**

- Binary tree, `c = 1`, `θ(x) = 2^(−|x|)`, `w_0 = 0`, `w_n = 2^(−n)`: the energy is
  `∑_{n ≥ 1} 2^n 4^(−n) = 1` and the bound is `1 · 1`, with equality.
- A finite tree: every flow vanishes at every non-root vertex (its level sums are its strength,
  which is `0`), and both sides are `0`.

Route (proved). The pointwise bound `θ(x)²/c(x) ≤ w_{|x|} θ(x)`, and the level sums
`∑_{|x| = n} θ(x) = strength θ` for `n ≥ 1`, by induction on `n` (the children of the vertices of
length `n` enumerate those of length `n + 1` without repetition). Over a finite set of
vertices, group by length, bound each group by its level and sum `w_n` over the lengths that
occur.

### 3.2 Lyons's theorem: transience below the branching number

For `0 < λ < br T`, the walk of `RW_λ` is transient at the root (Lyons–Peres Theorem 3.5, p. 82;
Lyons 1990). Define `Vertex`, `root` and `biasedNetwork` and prove
`isTransient_of_lt_branchingNumber`.

- The hypothesis `0 < λ` is needed: for `λ = 0` every conductance is `0` and the walk stays at
  the root.
- `br T > 0` forces `T` infinite, so the vertex type is infinite and the network connected and
  locally finite, hence with finite weights.

*Needs:* §§1.1, 1.5, 2.1, 3.1; BranchingNumberAndTreePercolation §2.3; Tau Ceti
`ProbabilityTheory.Kernel.isRecurrent_iff_tsum_eq_top`.

**Checks.**

- Binary tree, `λ = 3/2`: the wired resistances for the depth-`< n` sets are
  `∑_{k = 1}^n (3/4)^k`, tending to `3`; transient.
- The ray (one child everywhere) has `br T = 1`; for `λ = 1/2`, `R = ∑_{n ≥ 1} 2^(−n) = 1`.
- A tree with `br T = ∞`, for example `d(x) = |x| + 2`: transient for every `λ > 0`.

Route. Choose `λ'` with `λ < λ' < br T`. BranchingNumberAndTreePercolation §2.3 gives a flow `θ` of
positive strength with `θ(x) ≤ t^(−|x|) ≤ λ'^(−|x|)` for some `t ≥ λ'`. With `c(x) = λ^(−|x|)` and
`w_n = (λ/λ')^n`, `θ(x) ≤ w_{|x|} c(x)` and `∑ w_n = λ'/(λ' − λ)`, so §3.1 gives `∑ θ²/c < ∞`. The
edge flow `Θ` sending `θ(x)/strength θ` from the parent of `x` to `x` (and its negative back) is a
unit flow from the root to infinity in `RW_λ` of finite energy. Thomson's bound of §1.5 gives
`R(root ↔ ∞) ≤ E(Θ) < ∞`, and §2.1 gives `G(root, root) = c(root) R(root ↔ ∞) < ∞`: transient.

### 3.3 Lyons's theorem: recurrence above the branching number

For `λ > br T`, the walk of `RW_λ` is recurrent at the root, for every locally finite tree,
finite or infinite (Lyons–Peres Theorem 3.5, p. 82). Prove `isRecurrent_of_branchingNumber_lt`.

- At `λ = br T` both behaviours occur (worked example below).

*Needs:* §§1.4, 2.1, 3.2; BranchingNumberAndTreePercolation §§1.2, 2.1; Tau Ceti
`ProbabilityTheory.Kernel.isRecurrent_of_finite`,
`ProbabilityTheory.Kernel.isRecurrent_iff_tsum_eq_top`.

**Checks.**

- Binary tree, `λ = 3`: the wired resistances `∑_{k = 1}^n (3/2)^k` tend to `∞`; recurrent.
- The comb of BranchingNumberAndTreePercolation §2.6 has `br = 1 < √2 = gr`; for `λ = 6/5` its
  walk is recurrent, so a criterion in terms of growth would be wrong.
- One-vertex tree: `br T = 0` and the walk stays at the root; recurrent for every `λ > 0`.

Route. `λ > br T ≥ 0`. If `T` is finite, the network is connected (`λ > 0`) on a finite type and
the pinned theorem for finite irreducible chains applies; the one-vertex tree has a walk that
stays at the root. If `T` is infinite: `λ` is not among the `t` with `I_T(t) > 0`, so for every
`ε > 0` a cutset `C` has `∑_{x ∈ C} λ^(−|x|) < ε`. BranchingNumberAndTreePercolation §1.2 gives
`N` such that the elements of `C` of length at most `N` form a finite cutset `C'`. The pairs
`{parent of x, x}` for `x ∈ C'` separate the root from infinity, since an infinite path of
distinct vertices from the root in a tree is a ray. §1.4 with this single set gives
`R(root ↔ ∞) ≥ 1/ε`; so `R(root ↔ ∞) = ∞` and §2.1 gives `G(root, root) = ∞`: recurrent.

### Dependencies

§3.1 uses BranchingNumberAndTreePercolation §§1.1–1.3 and 2.1; §3.2 uses §§1.1, 1.5, 2.1, 3.1 and
BranchingNumberAndTreePercolation §2.3; §3.3 uses §§1.4, 2.1, 3.2 and
BranchingNumberAndTreePercolation §§1.2, 2.1.

## Worked examples

**The critical value, both ways** (Lyons–Peres Exercise 3.5, p. 82; derivations our own).

- Binary tree, `λ = 2 = br T`: the edges into depth `n` have conductance `2^(−n)` and there are
  `2^n` of them, so the level cutsets have conductance `1` each, and §1.4 gives
  `R(root ↔ ∞) ≥ ∑ 1 = ∞`: recurrent.
- The tree in which a vertex at depth `n` has `4` children when `n + 1` is a perfect square and
  `2` otherwise has `|T_n| = 2^(n + ⌊√n⌋)` for every `n`: passing from depth `n` to `n + 1`
  multiplies the count by `4` exactly when `n + 1` is a perfect square, which is exactly when
  `⌊√(n + 1)⌋ = ⌊√n⌋ + 1`. It is spherically symmetric with growth `2`, so `br T = 2`
  (BranchingNumberAndTreePercolation §2.4). At `λ = 2` the uniform unit flow `1/|T_n|` on each
  edge into depth `n` has energy
  `∑_{n ≥ 1} |T_n| · |T_n|^(−2) · 2^n = ∑_{n ≥ 1} 2^(−⌊√n⌋) = ∑_{k ≥ 1} (2k + 1) 2^(−k) = 5`; by
  Thomson's bound at infinity of §1.5 (`resistanceToInfty_le_flowEnergyToInfty`),
  `R(root ↔ ∞) ≤ 5`, and by §2.1 the walk is transient.

## Scope and ownership

Owned here: networks with finite weights on infinite vertex types with their walk, wired networks
and the resistance to infinity (§1.1), the exhaustion theorem (§1.2), Dirichlet's principle at
infinity (§1.3), the Nash-Williams criterion for arbitrary disjoint cutsets (§1.4), Thomson's bound
at infinity and the current to infinity (§1.5), the Green function formula (§2.1), the direction of
T. Lyons's criterion from transience (§2.2), the energy bound for dominated flows on trees (§3.1,
proved), the biased networks of trees and Lyons's theorem on transience and recurrence (§§3.2–3.3).
The definitions `IsLocallyFiniteNetwork`, `vertexWeight`, `walkPMF`, `walk`, `wired`,
`wiredVoltage`, `wiredResistance`, `resistanceToInfty`, `potentialEnergy`, `IsUnitFlowToInfty`,
`flowEnergyToInfty`, `Vertex`, `root` and `biasedNetwork` are this roadmap's; `IsRay`, `IsCutset`,
`IsFlow`, `strength` and `branchingNumber` are verbatim copies of BranchingNumberAndTreePercolation
(§§1.1–1.3, 2.1), to be replaced by its declarations. Thomson's bound at infinity (§1.5,
`resistanceToInfty_le_flowEnergyToInfty`) is owned here on the pinned networks; it was first
formalized, on its own networks, in PaperLib (below).

Already in the library: finite networks with their walk, voltages, effective resistance,
Dirichlet and Thomson principles, the Nash-Williams inequality between two vertices and the
minimum principle (Tau Ceti); recurrence and transience of Markov kernels with the identities for
expected visits and the recurrence of finite irreducible chains (Tau Ceti); locally finite plane
trees (Tau Ceti). The escape probability of a finite network is stated by
ElectricalNetworksAndRandomWalks §3.1.

No roadmap consumes this one. Roadmaps on main and the supplier list its subject among what they
leave out: ElectricalNetworksAndRandomWalks (Scope: "Outside the scope: infinite networks,
recurrence and transience, and random walks on lattices"), CoverTimeBoundsByEffectiveResistance
("infinite networks and continuous-time walks"), UniformSpanningTreesAndTransferCurrents
("uniform spanning forests of infinite networks"), BienaymeGaltonWatsonTrees ("random walks on
trees and percolation on trees") and BranchingNumberAndTreePercolation ("the random walk with
conductances t^(−|x|) and its transience below br T (Lyons–Peres Theorem 3.5), which needs
infinite electrical networks"). None of these is a consumer: they exclude the topic.

Not treated here: networks with a vertex of infinite weight; the converse of §2.2 and the recurrence
criterion `C = 0`, proved on connected locally finite networks in PaperLib (below); Pólya's theorem
(RandomWalkFluctuationTheory); Rayleigh monotonicity at infinity and rough isometries (Lyons–Peres
§§2.4, 2.6); random paths and the flows they induce (Lyons–Peres (2.17)); the critical case
`λ = br T` in general; biased walks on Galton–Watson trees (Lyons–Peres Chapter 17); uniform
spanning forests.

Prior formalization. Target by target, what the Lean developments read for this roadmap prove
(google-deepmind/formal-papers, PaperLib, commit `6fbdced1`, directory
`PaperLib/Probability/RandomWalk/`; formal-papers-2022 commit `a21e8204`; formal-papers-2026
commit `704d409a`):

- §§1.2–1.3. PaperLib `Infinite.lean` defines the effective conductance to infinity,
  `effectiveConductanceInf c a`, for every `c : V → V → ℝ≥0` with no hypothesis, as the infimum of
  the energies of finitely supported potentials equal to `1` at `a`. Its wired networks and the
  equality of the wired conductance with the infimum over potentials supported in `S` are private
  lemmas of `NashWilliams.lean`. No public statement there relates the infimum to wired
  resistances or exhaustions; §§1.2–1.3 are new, and §1.3 states, on the pinned networks, the
  infimum that PaperLib takes as its definition.
- §1.4. formal-papers-2026, `arxiv/2609.30648/.../RootedTreeWalk.lean`,
  `effectiveConductanceInf_le_inv_sum_levelCutConductance`: for a simple graph `G` with `G.IsTree`
  and `[G.LocallyFinite]`, a root `o`, conductances `c` with `IsLocallyFiniteConductance c` that are
  positive only on edges of `G`, and `N ≥ 1` with positive level conductances `C_k` (the total
  conductance from level `k` to level `k + 1`) for `k < N`, the conductance to infinity at `o` is at
  most `(∑_{k < N} C_k⁻¹)⁻¹`; the tree is not assumed infinite.
  `isRecurrent_of_not_summable_inv_levelCutConductance` adds `[Infinite V]`, `[Countable V]`, a
  measurable space with measurable singletons and a connected support graph of `c`, and gives
  recurrence at `o` of its walk when `k ↦ C_k⁻¹` is not summable in `ℝ`. New here: all connected
  infinite networks with finite weights, and arbitrary disjoint cutsets. atlas-lean (commit
  `59666f06`) has the inequality for finite multigraphs only.
- §1.5. PaperLib `Infinite.lean`, `inv_le_effectiveConductanceInf_of_isUnitFlowToInf`: for
  `c : V → V → ℝ≥0` with `IsLocallyFiniteConductance c` (symmetric, every `c x` of finite
  support), `flow` with `IsUnitFlowToInf c a flow`, and a real `E` with `0 < E` and
  `flowEnergy c flow ≤ ENNReal.ofReal E`, it gives `E⁻¹ ≤ effectiveConductanceInf c a`. This is
  Thomson's bound at infinity on PaperLib's networks, where it was first formalized; §1.5 owns
  it on the pinned networks and against the wired resistances, with no finiteness of the energy,
  as `resistanceToInfty_le_flowEnergyToInfty`. Not in PaperLib: existence of the current,
  `E(i) = R(a ↔ ∞)`, uniqueness and the limit of wired currents.
- §2.1. PaperLib `NashWilliams.lean`,
  `isRecurrent_infConductanceKernel_iff_effectiveConductanceInf_eq_zero` (and the transient form
  with `> 0`): for a countable type with singletons measurable and at least two points, locally
  finite conductances and a connected support graph, its walk is recurrent at `a` exactly when the
  conductance to infinity is `0`. With §1.3 this is the qualitative content of §2.1 at `x = a` on
  locally finite networks. leobon12/lean-formalizations, `MatedCRTHarmonic/GMS3/Recurrence.lean`
  (copied into nitromannitol/Lattice-Probability), works on connected locally finite multigraphs
  with unit conductances (simple random walk). For a vertex `a` and a finite `U ∋ a`, `effCond` is
  the conductance from `a` to the complement of `U`, defined as `deg(a)` times the probability of
  reaching the complement before returning to `a`; `effCond_eq_energy` proves that it equals the
  energy of the voltage on `U` and its neighbours (the identity of steps 1–2 of the route below for
  unit conductances); and `recurrent_of_tendsto_effRes` proves one direction only: if the
  resistances `effCond⁻¹` from `a` to the complements of finite sets `U_k ∋ a` tend to `∞`, the walk
  is recurrent in that file's own sense (from every vertex it visits every vertex almost surely).
  New here: the formula for `G(a, x)` at every `x`, with value `∞` in the recurrent case.
- §2.2. No outside library proves that transience gives a flow of finite energy. On connected
  locally finite networks the converse is PaperLib's Thomson bound above together with its
  recurrence criterion.
- §3.1. Not found outside.
- §§3.2–3.3. formal-papers-2022, `arxiv/2207.06685/.../MainTheorems.lean`,
  `isTransient_biasedWalkKernel_of_lt_sub_one` and `isRecurrent_biasedWalkKernel_of_sub_one_le`:
  for `d ≥ 2`, the `λ`-biased walk on the `d`-regular tree is transient for `0 < λ < d − 1` and
  recurrent for `λ ≥ d − 1`. formal-papers-2026, `BPVETTransience.lean`,
  `ae_isTransient_bpvetLevelConductance`: almost sure transience of the level-conductance walk on
  the tree of a branching process in varying environment whose offspring numbers are almost surely
  in `{1, …, D}` at every generation, for a fixed `D`, when `c_k > 0` for `k ≥ 1` and
  `∑_{k ≥ 1} 1/(M_k c_k) < ∞`; here `M_k` is the mean size of generation `k`, and `c_k` the
  conductance of the edges from generation `k − 1` to generation `k`. No outside library defines
  the branching number; Lyons's theorem on general trees is new here.
- Worked example: the binary tree at `λ = 2` is covered by the level-cut criterion of
  formal-papers-2026, and the transient tree, with deterministic offspring `2` or `4`, by its
  bounded-offspring theorem.
- Neighbouring developments that state none of the targets here: PaperLib
  `ElectricalNetwork/ExtremalLength.lean` (edge extremal length, `edgeResistanceToInf` from a
  finite set `V₀`, the inverse of the infimum over finite `W ⊇ V₀` of the edge conductances from
  `V₀` to the complement of `W`, each an infimum of energies of admissible edge metrics, extremal
  recurrence and the Liouville property) and `ElectricalNetwork/VertexExtremalLength.lean` (vertex
  extremal length, superadditivity across separating layers
  `sum_vertexExtremalLength_le_of_separating`, VEL-parabolicity);
  nitromannitol/Lattice-Probability (commit `270c5410`), `LatticeProb/Network/` (on locally finite
  simple graphs: Thomson's principle and the Nash-Williams bound over finite vertex sets,
  `thomson_principle` and `nashWilliams`, the bound against the resistance of the walk killed
  outside a finite set for unit conductances, `nashWilliams_le_effRes`, and a bounded voltage on a
  transient graph built from the Green function; no resistance to infinity). The same repository
  also has a copy of the recurrence criterion for unit conductances described under §2.1.

The definitions here are restated in the shape of the pinned finite networks (a structure for
unit flows, sums over ordered pairs halved, wired networks as pinned networks on `Option S`) and
differ from PaperLib's.

## Exact supplier contracts

### From Mathlib

- `PMF.normalize` (`Mathlib/Probability/ProbabilityMassFunction/Constructions.lean`): the
  normalized mass function, for a total that is neither `0` nor `∞`; §1.1.
- `ENNReal.inv_iSup` (`Mathlib/Basic/ENNReal/Inv.lean`): the inverse of a supremum is the infimum
  of the inverses; §1.3.
- `tsum_eq_iSup_sum` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`): in a canonically
  ordered complete lattice such as `[0, ∞]`, a sum is the supremum of its finite partial sums;
  §§1.4, 1.5.
- `tsum_prod` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`): in such a lattice, a sum over a
  product is the iterated sum; §1.5.
- `tendsto_finsetSum` (`Mathlib/Topology/Algebra/Monoid.lean`), `ENNReal.continuous_ofReal`
  (`Mathlib/Topology/Instances/ENNReal/Lemmas.lean`), `le_of_tendsto'`
  (`Mathlib/Topology/Order/OrderClosed.lean`): a finite sum of convergent sequences converges to
  the sum of the limits; `ofReal` is continuous; a limit of terms bounded by `b` is at most `b`;
  §1.5.
- `nonempty_sections_of_finite_inverse_system` (`Mathlib/CategoryTheory/CofilteredSystem.lean`):
  König's lemma, an inverse system of nonempty finite sets over a directed order has a section;
  §1.4.
- `summable_of_hasFiniteSupport` (`Mathlib/Topology/Algebra/InfiniteSum/Basic.lean`): a function of
  finite support is summable; §1.1.
- `tendsto_tsum_of_dominated_convergence` (`Mathlib/Analysis/Normed/Group/Tannery.lean`): the sum of
  a series passes to the limit under a summable bound; §1.5.
- `Finset.sq_sum_div_le_sum_sq_div` (`Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`):
  `(∑ f)²/∑ g ≤ ∑ f²/g` for `g > 0` on the finite set; §1.5.
- `MeasureTheory.tendsto_measure_iInter_atTop` (`Mathlib/MeasureTheory/Measure/Continuity.lean`):
  continuity from above along decreasing null-measurable sets, one of finite measure; §2.1.

### From Tau Ceti

- `TauCeti.ElectricalNetwork`, `TauCeti.ElectricalNetwork.graph`,
  `TauCeti.ElectricalNetwork.edgeCond` (`TauCeti/Combinatorics/ElectricalNetwork/Basic.lean`):
  the networks, their graph (distinct vertices of positive conductance) and the conductance of an
  unordered pair; no finiteness in the structure.
- `TauCeti.ElectricalNetwork.voltage`, `TauCeti.ElectricalNetwork.effResistance`,
  `TauCeti.ElectricalNetwork.harmonicAt_voltage`,
  `TauCeti.ElectricalNetwork.sum_cond_mul_voltage_sub_eq_one`
  (`TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.lean`): for a finite type, the
  voltage of a unit current and the resistance, `0` when disconnected; the voltage is harmonic off
  `{a, z}`; on a preconnected network with `a ≠ z` the voltage sends a unit current out of `a`.
- `TauCeti.ElectricalNetwork.voltage_nonneg`, `TauCeti.ElectricalNetwork.voltage_le_effResistance`
  (`TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.lean`): on a finite network,
  `0 ≤ v(x) ≤ R(a ↔ z)` for the voltage `v` from `a` to `z`, with no hypothesis.
- `TauCeti.ElectricalNetwork.exists_mem_le_of_harmonicAt`
  (`TauCeti/Combinatorics/ElectricalNetwork/Harmonic.lean`): on a finite network, for a set `B`
  and a vertex `x` that reaches some vertex of `B`, a function harmonic at every vertex outside `B`
  reachable from `x` satisfies `f(x) ≤ f(b)` for some `b ∈ B` reachable from `x`. The reachability
  hypothesis is needed: for two isolated vertices `x`, `b`, `B = {b}` and `f = 0` the conclusion
  fails.
- `TauCeti.ElectricalNetwork.isLeast_dirichletEnergy`
  (`TauCeti/Combinatorics/ElectricalNetwork/Energy.lean`): on a preconnected finite network with
  `a ≠ z`, `1/R(a ↔ z)` is the least energy of a potential equal to `1` at `a` and `0` at `z`.
- `TauCeti.ElectricalNetwork.effResistance_le_flowEnergy`
  (`TauCeti/Combinatorics/ElectricalNetwork/Flow.lean`): every unit flow from `a` to `z` has energy
  at least `R(a ↔ z)`, with no connectivity hypothesis.
- `ProbabilityTheory.Kernel.ofPMF` (`TauCeti/Probability/Kernel/PMF.lean`): the kernel of a family
  of mass functions on a countable type with measurable singletons.
- `ProbabilityTheory.Kernel.IsRecurrent`, `ProbabilityTheory.Kernel.IsTransient`,
  `ProbabilityTheory.Kernel.isRecurrent_iff_tsum_eq_top`,
  `ProbabilityTheory.Kernel.isRecurrent_of_finite`
  (`TauCeti/Probability/MarkovChain/Recurrence.lean`): recurrence is `G(x, x) = ∞` for a Markov
  kernel; a Markov kernel on a finite type, irreducible for counting measure, is recurrent.
- `ProbabilityTheory.Kernel.tsum_pow_apply_singleton_self`,
  `ProbabilityTheory.Kernel.tsum_pow_comp_apply_singleton`
  (`TauCeti/Probability/MarkovChain/Visits.lean`) and `TauCeti.Probability.markovChainLaw`
  (`TauCeti/Probability/Process/MarkovChain.lean`): the path law;
  `G(y, y) = (1 − P_y(return to y))⁻¹`, and the expected visits to `y` from an initial law `ν`
  are `P_ν(hit y at a time ≥ 0) · G(y, y)`.
- `TauCeti.LocallyFiniteTree`, `TauCeti.LocallyFiniteTree.finite_setOf_isVertex_length`,
  `TauCeti.LocallyFiniteTree.isVertex_append_singleton`
  (`TauCeti/Combinatorics/Tree/LocallyFinite.lean`): the trees; each level is finite; `u ++ [j]` is
  a vertex exactly when `u` is and `1 ≤ j ≤ d(u)`.

### From TauCetiRoadmap.ElectricalNetworksAndRandomWalks

- §3.1, `TauCetiRoadmap.ElectricalNetworksAndRandomWalks.Network.escapeProb_eq`: on a connected
  finite network, for `a ≠ z`, the walk from `a` reaches `z` before returning to `a` with
  probability `1/(c(a) R(a ↔ z))`. Used in §2.1 on `G_S^W`.

### From TauCetiRoadmap.BranchingNumberAndTreePercolation

- §§1.1–1.3 and 2.1: the definitions `IsRay`, `IsCutset`, `IsFlow`, `strength`, `branchingNumber`,
  copied verbatim.
- §1.2, the level-cutting theorem of cutsets (proved there): for a cutset `C` there is `N` such
  that every vertex of length `N` has a prefix of length between `1` and `N` in `C`. Used in §3.3.
- §2.3, `TauCetiRoadmap.BranchingNumberAndTreePercolation.branchingNumber_eq_sSup_flow`: `br T`
  is the supremum of the `t ∈ [0, ∞)` admitting a flow of positive strength with
  `θ(x) ≤ t^(−|x|)` at every non-root vertex. Used in §3.2.
- §2.4, `TauCetiRoadmap.BranchingNumberAndTreePercolation.branchingNumber_eq_lowerGrowth`
  (worked example), and §2.6,
  `TauCetiRoadmap.BranchingNumberAndTreePercolation.branchingNumber_comb` (a Check of §3.3):
  `br T = gr T` for spherically symmetric trees, and the comb has `br = 1` and `gr = √2`.

## References

- R. Lyons and Y. Peres, *Probability on Trees and Networks*, Cambridge University Press, 2016;
  authors' corrected version at `https://rdlyons.pages.iu.edu/prbtree/book.pdf`. §2.2 ((2.6),
  Theorem 2.3 and Exercise 2.4, pp. 26–27), §2.5 ((2.14), (2.15), Theorem 2.11, Proposition 2.12,
  (2.16), pp. 36–40), Exercises 2.82 (p. 67) and 2.93 (p. 68), §3.2 (Proposition 3.4, Theorem 3.5,
  Exercise 3.5, pp. 81–82), Chapter 17 (from p. 559).
- R. Lyons, *Random walks and percolation on trees*, Ann. Probab. 18 (1990), 931–958; cited
  through Lyons–Peres as the origin of Theorem 3.5.
- T. Lyons, *A simple criterion for transience of a reversible Markov chain*, Ann. Probab. 11
  (1983), 393–402; cited through Lyons–Peres as the origin of Theorem 2.11.
- C. St. J. A. Nash-Williams, *Random walk and electric currents in networks*, Proc. Cambridge
  Philos. Soc. 55 (1959), 181–194; cited through Lyons–Peres as the origin of (2.13) and (2.14).
