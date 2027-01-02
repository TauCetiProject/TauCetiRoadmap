# Roadmap: polymer models and the cluster expansion

**Summary.** This roadmap develops abstract polymer models on a finite set of polymers, their
cluster expansion as an identity of formal power series, and the Kotecký–Preiss criterion for its
convergence. A *polymer model* is a finite set of polymers with an incompatibility relation and a
weight for each polymer; its partition function sums, over families of pairwise compatible
polymers, the product of their weights. The *cluster expansion* writes the logarithm of the
partition function as a sum over clusters, that is, over multisets of polymers whose
incompatibility graph is connected, with coefficients given by Ursell functions.

The headline theorems are these.

- *The cluster expansion.* The coefficient of `z^α λ^k` in `log Ξ` is the Ursell function of the
  multiset `α` when `‖α‖ = k`, and is zero otherwise: the Ursell function is the alternating sum
  over the connected spanning subgraphs of the cluster graph of `α`, divided by `∏_γ α_γ!` (2.5).
- *The sign property.* All coefficients of `-log Ξ(-z)` are nonnegative, and they increase with the
  set of polymers (2.3).
- *Penrose's tree-graph inequality.* The alternating sum over the connected spanning subgraphs of a
  finite graph is at most its number of spanning trees in absolute value (2.6).
- *The Kotecký–Preiss criterion* [KP86]. If `∑_{δ ∈ N[γ]} |w_δ| e^{a(δ)} ≤ a(γ)` for every polymer
  `γ`, the clusters incompatible with `γ` have total absolute weight at most `a(γ)`; then the
  partition function at the real weights `w` is positive, and its logarithm is the absolutely
  convergent sum of the cluster terms (3.2, 3.3).
- *An application.* For a finite graph of maximum degree at most `Δ` and real vertex weights with
  `|w_v| ≤ 1/(e(Δ+1))`, the multivariate independence polynomial is positive and its logarithm is
  at most the number of vertices in absolute value (4.2).

**Place in Tau Ceti.** The roadmap builds on Mathlib (formal power series and their
substitution, logarithm and exponential, `PowerSeries.logOf`, `PowerSeries.subst`,
`PowerSeries.exp`; multivariate polynomials; simple graphs) and on Tau Ceti's formal-logarithm API
(`PowerSeries.logOf_mul`, `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_subst_exp`, in
`TauCeti/RingTheory/PowerSeries/Log/Basic.lean`). Polymer models are the common
tool behind low-temperature expansions in statistical mechanics and behind sharp counting results
in combinatorics, such as the asymptotics of the number of independent sets of the hypercube and of
the number of antichains of a product of chains, so the layers here are stated for an arbitrary
finite model.

## How to read the build

- **Layer 1** adds to the formal logarithm of Mathlib and Tau Ceti an explicit coefficient formula
  and the passage from formal to numerical logarithms.
- **Layer 2** defines polymer models, their partition functions and the formal cluster expansion,
  and proves the sign property, the Ursell-function formula and Penrose's inequality.
- **Layer 3** proves the Kotecký–Preiss criterion and its consequences for real weights.
- **Layer 4** applies Layer 3 to the independence polynomial of a graph of bounded degree.

## Conventions

- **Polymers.** `P` is a finite type with decidable equality. A polymer model on `P` is a simple
  graph `incompat` on `P`, whose edges join distinct incompatible polymers, and a size
  `size : P → ℕ` with `0 < size γ` for every `γ`. Every polymer is incompatible with itself; this
  is built into the definitions, which sum over sets, and into the closed neighbourhood
  `N[γ] = {γ} ∪ {δ | incompat.Adj γ δ}`.
- **Formal weights.** The weight of `γ` is the variable `z_γ = MvPolynomial.X γ` of
  `MvPolynomial P ℚ`, and `λ`, the power series variable, counts total size. The partition function
  of `S : Finset P` is `Ξ_S = ∑_{I ⊆ S independent} ∏_{γ ∈ I} z_γ λ^{size γ}`, an element of
  `Polynomial (MvPolynomial P ℚ)`, viewed in `PowerSeries (MvPolynomial P ℚ)` through the coercion
  of polynomials to power series. Families of compatible polymers are the independent sets
  (`SimpleGraph.IsIndepSet`) of `incompat`.
- **Logarithm.** `log Ξ_S` is Mathlib's `PowerSeries.logOf` of `Ξ_S`; this is meaningful because the
  constant coefficient of `Ξ_S` is `1`.
- **Multisets of polymers.** A multiset of polymers is `α : P →₀ ℕ`, its total size is
  `‖α‖ = ∑_γ α_γ · size γ`, and `α! = ∏_γ α_γ!`. The *cluster graph* of `α` has `α_γ` vertices for
  each polymer `γ` (vertex type `Σ γ : P, Fin (α γ)`), two distinct vertices being adjacent when
  their polymers are equal or incompatible.
- **Total weight.** For `u : P → ℝ` with `u ≥ 0` and a series `f` with coefficients in
  `MvPolynomial P ℚ`, `V_u(f) = ∑_k f_k(u) ∈ ℝ≥0∞`, the sum of `ENNReal.ofReal` of the coefficients
  evaluated at `u`. Working in `ℝ≥0∞` makes all rearrangements free.

## Layer 1: the formal logarithm

Throughout, `A` is a commutative ring with `[Algebra ℚ A]`, and `f : A⟦X⟧` has constant
coefficient `1`. The logarithm of a product (`PowerSeries.logOf_mul`), the two inverse identities
`(exp A).subst (logOf f) = f` (`PowerSeries.subst_exp_logOf`) and `logOf ((exp A).subst g) = g` for
`g` with constant coefficient `0` (`PowerSeries.logOf_subst_exp`), and the compatibility of `logOf`
with `PowerSeries.map` (`PowerSeries.map_logOf`) are Tau Ceti theorems; see the supplier contracts.

### 1.1 Coefficients

*Needs:* Mathlib's `PowerSeries.coeff_log`.

`coeff k (logOf f) = ∑_{j=1}^{k} (-1)^{j+1}/j · coeff k ((f - 1)^j)`. Only `j ≤ k` contribute because
`(f - 1)^j` has order at least `j`.

*Check:* for `f = 1 + X`, `coeff 2 (logOf f) = -1/2` and `coeff 3 (logOf f) = 1/3`.

### 1.2 From formal to numerical logarithms

*Needs:* 1.1; Tau Ceti's `PowerSeries.subst_exp_logOf`.

If `p : Polynomial ℝ` has `p.coeff 0 = 1` and the coefficients `c_k` of `logOf p` are absolutely
summable, then `0 < p.eval 1` and `Real.log (p.eval 1) = ∑' k, c_k`. Route: `∑_k |c_k| < ∞` makes
`g(x) = ∑_k c_k x^k` continuous on `[0, 1]`. By `PowerSeries.subst_exp_logOf` and absolute
convergence of the double series `∑_j (∑_k c_k x^k)^j / j!`, `exp (g x) = p.eval x` for
`x ∈ [0, 1]`; take `x = 1`.

*Check:* for `p = 1 + X/2` the hypothesis holds and the sum is `log (3/2)`; for `p = 1 - X` it fails,
as it must, since `p.eval 1 = 0`.

## Layer 2: polymer models and the formal cluster expansion

### 2.1 Polymer models and partition functions

*Needs:* nothing earlier.

The structure `PolymerModel P`, the closed neighbourhood `closedNbhd γ = N[γ]`, and the partition
function `partitionFunction S = Ξ_S` of the Conventions. Basic API: `Ξ_∅ = 1`; the constant
coefficient of `Ξ_S` is `1`; the coefficient of `λ^k` in `Ξ_S` is a polynomial in the `z_γ`,
`γ ∈ S`, with no constant term for `k ≥ 1`.

### 2.2 Recursion and products

*Needs:* 2.1.

- *Deletion recursion.* For `γ ∈ S`, `Ξ_S = Ξ_{S \ {γ}} + z_γ λ^{size γ} Ξ_{S \ N[γ]}`.
- *Products.* If `S` and `T` are disjoint and no polymer of `S` is incompatible with a polymer of
  `T`, then `Ξ_{S ∪ T} = Ξ_S Ξ_T` (`partitionFunction_union`).

### 2.3 The formal cluster expansion and the sign property

*Needs:* 1.1, 2.2; Tau Ceti's `PowerSeries.logOf_mul`.

`logPartitionFunction S = logOf Ξ_S`, and `signedLog S = F_S`, where `F_S` is `-log Ξ_S` with every
`z_γ` replaced by `-z_γ`. Statements:

- *Support.* The coefficient of `λ^k` in `log Ξ_S` involves only the `z_γ` with `γ ∈ S`, and only
  monomials `z^α` with `‖α‖ = k`. By `PowerSeries.logOf_mul` and the product formula of 2.2, a monomial whose support
  splits into two nonempty mutually compatible parts has coefficient `0`.
- *Sign property.* Every coefficient of every monomial of `F_S` is nonnegative
  (`coeff_signedLog_nonneg`), and `F_S ≤ F_T` coefficientwise for `S ⊆ T` (`coeff_signedLog_mono`).
  This is the hard-core case of the alternating signs of the Mayer coefficients,
  [SS05, Proposition 2.8].
- *Clusters through a polymer.* The monomials of `F_S - F_{S \ N[γ]}` are exactly the monomials of
  `F_S` whose support meets `N[γ]`.

Route for the sign property, by strong induction on `#R`: put `ρ(R', R) = Ξ⁻_{R'} / Ξ⁻_R` for
`R' ⊆ R`, where `Ξ⁻` is `Ξ` at `-z`. The recursion of 2.2 gives
`ρ(R \ {δ}, R) = (1 - x)^{-1}` with `x = z_δ λ^{size δ} ρ(R \ N[δ], R \ {δ})`, and so
`F_R - F_{R \ {δ}} = -log(1 - x) = ∑_{j ≥ 1} x^j / j` by `PowerSeries.logOf_mul`; here `x` is
divisible by `λ`, since `size δ ≥ 1`. By induction `ρ(·, ·)` is a product of
geometric series in series with nonnegative coefficients, so `x` and `F_R - F_{R \ {δ}}` have
nonnegative coefficients. Telescoping over the elements of `T \ S` gives monotonicity, and `F_∅ = 0`
gives nonnegativity.

*Check:* for two incompatible polymers `a`, `b` of size `1`, `Ξ = 1 + (z_a + z_b)λ` and the
coefficient of `λ^2` in `log Ξ` is `-z_a²/2 - z_a z_b - z_b²/2`; for two compatible ones it is
`-z_a²/2 - z_b²/2`.

### 2.4 The Mayer expansion and the exponential formula

*Needs:* 2.1; Tau Ceti's `PowerSeries.subst_exp_logOf`.

Both statements are the hard-core case of the Mayer expansion as derived in [SS05, §2.2]: the
rewriting of the partition function before the exponential formula, and the formula for `log Z`
before Proposition 2.1.

- *Mayer expansion.* `Ξ_univ = ∑_α (z^α λ^{‖α‖} / α!) ∑_{E} (-1)^{#E}`, where `E` runs over all sets
  of edges of the cluster graph of `α`. The inner sum is `∏_{edges} (1 - 1)`, which is `1` when the
  cluster graph has no edges, that is, when `α` is the indicator of an independent set, and `0`
  otherwise.
- *Exponential formula.* In `PowerSeries (MvPolynomial P ℚ)`,
  `∑_α (z^α λ^{‖α‖} / α!) ∑_E (-1)^{#E} = (exp ℚ).subst (∑_{α ≠ 0} (z^α λ^{‖α‖} / α!) ∑_{E connected} (-1)^{#E})`,
  where on the right `E` runs over the sets of edges that form a connected spanning subgraph of the
  cluster graph of `α`. Route: a set of edges of the cluster graph of `α` is the same as a set
  partition of its vertices together with a connected spanning edge set on each block. Grouping the
  blocks by the multisets of polymers they carry, the number of set partitions of the vertices of
  the cluster graph of `α` into blocks carrying `β_1, …, β_m` (an unordered list) is
  `α! / (β_1! ⋯ β_m!)` divided by the product of the factorials of the multiplicities of equal
  `β_i`; this is the coefficient of the corresponding term of `exp`. This is a variant of the
  exponential formula of *The exponential formula and labelled structures* (its 1.1), whose block
  weights depend only on the size of a block; here the weight of a block depends on the polymers it
  carries.

### 2.5 The cluster expansion

*Needs:* 2.3, 2.4; Tau Ceti's `PowerSeries.logOf_subst_exp`.

`ursell α = (α!)⁻¹ ∑_E (-1)^{#E}`, the sum over the sets of edges of the cluster graph of `α` that
form a connected spanning subgraph. [JPS, §2.2, (8)] and [SS05, Proposition 2.1] instead divide by
`|V|!` and sum over sequences of polymers; the two agree after summing over the `|α|! / α!`
orderings of `α`. For two incompatible polymers and `α = z_a² z_b`, each of the three orderings
contributes `2/3!`, for a total of `1 = 2/α!`.

The coefficient of `z^α` in the coefficient of `λ^k` of `log Ξ_univ` is `ursell α` if `‖α‖ = k` and
`0` otherwise (`coeff_logPartitionFunction`). Route: take `logOf` of both sides of the exponential
formula and use `PowerSeries.logOf_subst_exp`. For `α = 0` both sides are `0`, since a graph with no
vertices is not connected in Mathlib's sense.

*Check:* for a path `a – b – c` of polymers of size `1`, the coefficient of `z_a z_b z_c λ^3` is `1`
(the cluster graph is the path itself, with one connected spanning edge set, of size `2`), and the
coefficient of `z_a z_c λ^2` is `0`. For two incompatible polymers, the coefficient of
`z_a² z_b λ^3` is `1`: the cluster graph is a triangle, whose connected spanning edge sets are the
three paths and the triangle, `3 - 1 = 2`, and `α! = 2`.

### 2.6 Penrose's tree-graph inequality

*Needs:* nothing earlier.

For a finite simple graph `G`, `|∑_{E connected spanning} (-1)^{#E}| ≤ #{spanning trees of G}`
(`abs_sum_connected_le_card_trees`) [Pen67]; this is [SS05, Proposition 2.4] with every edge
weight `z_e = -1`. Route: Penrose's partition scheme. Fix a vertex order
and assign to every spanning tree `T` the interval of edge sets `[T, T ∪ R(T)]`, where `R(T)` is the
set of edges of `G` that may be added to `T` without changing the breadth-first tree it determines.
These intervals partition the connected spanning edge sets, and each interval with `R(T) ≠ ∅`
contributes `0` to the alternating sum.

*Check:* for the triangle, the sum is `3 - 1 = 2` and there are `3` spanning trees; for `K_4`, the sum
is `-6` (in absolute value `(4-1)! = 6`) and there are `16` spanning trees.

## Layer 3: convergence

### 3.1 Total weight

*Needs:* 2.3.

`totalWeight u f = V_u(f)` of the Conventions. Basic API for series with nonnegative coefficients
and `u ≥ 0`: `V_u` is additive, multiplicative, and monotone in `u` and in `f`;
`V_u((1 - x)^{-1}) = (1 - V_u(x))^{-1}` and `V_u(-log(1 - x)) = -log(1 - V_u(x))` when `x` has
constant coefficient `0` and `V_u(x) < 1`. The first condition is needed: for `x = z_γ` and
`0 < u_γ < 1` the second holds, but `1 - z_γ` is not a unit of `PowerSeries (MvPolynomial P ℚ)`. In
every use `x` is divisible by `λ`.

### 3.2 The Kotecký–Preiss criterion

*Needs:* 2.3, 3.1.

Let `u, a : P → ℝ` with `u ≥ 0` and `∑_{δ ∈ N[γ]} u_δ e^{a(δ)} ≤ a(γ)` for every `γ`; then
`a ≥ 0` automatically, since the left side is nonnegative. Then
`V_u(F_univ - F_{univ \ N[γ]}) ≤ a(γ)` for every `γ` (`totalWeight_signedLog_sub_le`), and
`V_u(F_univ) ≤ ∑_γ a(γ)` [KP86]. In this form, with weights `u` and the second function `g = 0`,
the criterion is [JPS, Theorem 2.2]. Route: by the same induction as in 2.3, show
`V_u(ρ(R', R)) ≤ exp (∑_{δ ∈ R \ R'} u_δ e^{a(δ)})`; the inductive step uses `e^t ≥ 1 + t` in the form
`1 - t e^{-t} ≥ e^{-t}`. The bound on `V_u(F_univ)` follows from the first statement and the last
item of 2.3, since every monomial of `F_univ` meets some `N[γ]`.

### 3.3 Real weights

*Needs:* 1.2, 2.3.

For `w : P → ℝ`, `partitionFunctionAt w` is `Ξ_univ` at `z = w`, `λ = 1`, and `clusterTerm w k` is
the coefficient of `λ^k` of `log Ξ_univ` at `z = w`. If `V_{|w|}(F_univ) < ∞`, then the partition
function at `w` is positive, `∑_k |clusterTerm w k| < ∞`, and
`Real.log (partitionFunctionAt w) = ∑' k, clusterTerm w k` (`log_partitionFunctionAt_eq_tsum`).
Route: by 2.3 the coefficient of `z^α` in `log Ξ` and in `F` agree up to the sign `(-1)^{|α| + 1}`, so
`|clusterTerm w k|` is at most the coefficient of `λ^k` of `F_univ` at `|w|`; then 1.2.

### 3.4 Tails

*Needs:* 3.1, 3.3.

If `θ : P → ℝ` and every `α` with `‖α‖ ≥ r` has `∑_γ α_γ θ(γ) ≥ c`, then
`∑_{k ≥ r} |clusterTerm w k| ≤ e^{-c} V_{|w| e^θ}(F_univ)`. Route: compare monomial by monomial,
using the sign property.

## Layer 4: the independence polynomial of a graph of bounded degree

### 4.1 The independence polynomial as a polymer model

*Needs:* 2.1.

For a finite simple graph `G` on `V` and `w : V → ℝ`, `independencePolynomial G w` is
`∑_{I independent} ∏_{v ∈ I} w_v`. It is the partition function at `w` and `λ = 1` of the polymer
model on `V` with `incompat = G` and all sizes `1`.

### 4.2 Positivity for small weights

*Needs:* 3.2, 3.3, 4.1.

If every vertex has degree at most `Δ` and `|w_v| ≤ 1/(e(Δ+1))` for every `v`, then
`independencePolynomial G w > 0` and `|log (independencePolynomial G w)| ≤ #V`
(`independencePolynomial_pos`). Route: 3.2 with `u = |w|` and `a = 1`, since
`#N[v] · e / (e(Δ+1)) ≤ 1`; then 3.3, with `V_{|w|}(F) ≤ #V`. For `Δ ≥ 1`, positivity alone also follows
from [SS05, Corollary 5.3], whose radius `Δ^Δ / (Δ+1)^{Δ+1}` is at least `1/(e(Δ+1))`, since
`(1 + 1/Δ)^Δ ≤ e`; for `Δ = 0` the polynomial is `∏_v (1 + w_v)` with `|w_v| ≤ 1/e`.

*Check:* for the cycle `C_5` and `w ≡ -1/(3e)`, the independence polynomial is `0.462…`; for `K_4` and
`w ≡ -1/(4e)`, it is `1 - 1/e = 0.632…`.

## Scope and ownership

In scope: everything in Layers 1–4, for finite sets of polymers.

Outside this roadmap:

- infinite polymer models, infinite-volume limits, and cluster expansions of continuum systems.
  No roadmap owns them: *Infinite-volume Gibbs point processes* (`InfiniteVolumeGibbsPointProcesses`)
  does not treat cluster expansions;
- the Ising model and its Gibbs measures, which belong to *Gibbs measures and the Ising model*
  (`GibbsMeasuresAndTheIsingModel`);
- Shearer's optimal zero-free region of the independence polynomial and the Lovász local lemma;
- graph containers, and the counting of independent sets in the hypercube and of antichains in
  products of chains.

Siblings: the exponential formula of 2.4 is a variant of 1.1 of *The exponential formula and
labelled structures* (`ExponentialFormulaAndLabelledStructures`), with weights that depend on the
polymers carried by a block rather than on its size only; 2.4 is proved here in that form.

## Exact supplier contracts

### From Mathlib

- `PowerSeries.log`, `PowerSeries.logOf`, `PowerSeries.coeff_log`: Layer 1.
- `PowerSeries.subst`, `PowerSeries.HasSubst`, `PowerSeries.exp`, `PowerSeries.derivative`,
  `PowerSeries.map`, `PowerSeries.coeff`, `PowerSeries.constantCoeff`: Layers 1 and 2.
- `Polynomial.coeToPowerSeries` (the coercion `Polynomial R → PowerSeries R`): Layer 2.
- `MvPolynomial`, `MvPolynomial.X`, `MvPolynomial.aeval`, and coefficients `p.coeff α`: weights.
- `SimpleGraph.IsIndepSet`, `SimpleGraph.fromRel`, `SimpleGraph.fromEdgeSet`,
  `SimpleGraph.edgeFinset`, `SimpleGraph.Connected`, `SimpleGraph.IsTree`, `SimpleGraph.degree`:
  Layers 2 and 4.
- `ENNReal`, `ENNReal.ofReal`, `tsum`, `Summable`, `Real.log`, `Real.exp`: Layer 3.

### From Tau Ceti

All in `TauCeti/RingTheory/PowerSeries/Log/Basic.lean`, for a commutative ring `A` with
`[Algebra ℚ A]`:

- `PowerSeries.logOf_mul`: `logOf (f * g) = logOf f + logOf g` when `f` and `g` have constant
  coefficient `1`. Used in 2.3.
- `PowerSeries.subst_exp_logOf`: `(exp A).subst (logOf f) = f` when `f` has constant coefficient
  `1`. Used in 1.2 and 2.4.
- `PowerSeries.logOf_subst_exp`: `logOf ((exp A).subst g) = g` when `g` has constant coefficient
  `0`. Used in 2.5.
- `PowerSeries.map_logOf`: `map φ (logOf f) = logOf (map φ f)` for a ring homomorphism `φ` between
  `ℚ`-algebras. Used for the substitution `z ↦ -z` in 2.3.

## References

- [KP86] R. Kotecký and D. Preiss, *Cluster expansion for abstract polymer models*, Comm. Math.
  Phys. 103 (1986), 491–498 (cited for 3.2; the form used there is that of [JPS, Theorem 2.2]).
- [Pen67] O. Penrose, *Convergence of fugacity expansions for classical systems*, in: Statistical
  Mechanics: Foundations and Applications (T. A. Bak, ed.), Benjamin, New York, 1967, 101–109
  (cited for 2.6, as stated in [SS05, Proposition 2.4]).
- [JPS] M. Jenssen, J. Park and M. Sarantis, *On the number of antichains in `{0,1,2}^n`*,
  arXiv:2601.07650v1: §2.2 and (8) for polymer models, clusters and Ursell functions (2.5);
  Theorem 2.2 for the Kotecký–Preiss criterion (3.2).
- [SS05] A. D. Scott and A. D. Sokal, *The repulsive lattice gas, the independent-set polynomial,
  and the Lovász local lemma*, J. Stat. Phys. 118 (2005), 1151–1261; arXiv:cond-mat/0309352. The
  locators refer to arXiv v2 (submitted 16 September 2004, dated 8 September 2004 on its title
  page): §2.2 and Proposition 2.1 (Mayer
  expansion, 2.4 and 2.5), Proposition 2.4 (Penrose's bound, 2.6), Proposition 2.8 (signs of the
  Mayer coefficients, 2.3), Corollary 5.3 (zero-free polydisc for the independent-set polynomial,
  4.2).
- S. Friedli and Y. Velenik, *Statistical Mechanics of Lattice Systems*, Cambridge University
  Press, 2017, Chapter 5 (general reference for the cluster expansion).
