# Roadmap: branching processes and the phase transition of random graphs

**Summary.** This roadmap derives the phase transition of the binomial random graph `G(n, c/n)`
from Galton–Watson branching processes, and treats percolation on regular trees. A branching
process starts from one individual, and each individual has an independent number of children
with a fixed law `ν` on the natural numbers; its total progeny `T` is the number of individuals
ever born. In `G(n, p)` each of the `n(n − 1)/2` possible edges is present with probability `p`,
independently; the cluster of a vertex is its connected component. The headline theorems:

- **Total progeny.** For every offspring law and every `k ≥ 1`, `k P(T = k)` is the probability
  that `k` independent offspring numbers add up to `k − 1`. It rests on the hitting-time theorem:
  a random walk on the integers with steps at least `−1`, started at `k`, first reaches `0` at
  a time `t ≥ 1` with probability `k/t` times the probability that it is at `0` at time `t`.
- **Subcritical graphs.** If `n p ≤ λ` with `0 < λ < 1`, then for every `t` the largest cluster of
  `G(n, p)` has more than `t` vertices with probability at most `n e^(−t I_λ)`, where
  `I_λ = λ − 1 − log λ`. For `0 < c < 1` the size of the largest cluster of `G(n, c/n)`, divided
  by `log n`, converges in probability to `1/I_c`.
- **The giant component.** Let `c > 1` and let `ζ > 0` solve `1 − ζ = e^(−cζ)`; `ζ` is the
  probability that a branching process with Poisson(`c`) offspring survives. For every `a` in
  `(1/2, 1)` the largest cluster of `G(n, c/n)` differs from `ζ n` by at least `n^a` with
  probability `O(n^(−δ))` for some `δ > 0`, and for some `K` two different clusters with at least
  `K log n` vertices each occur with probability `O(n^(−δ))`.
- **Percolation on trees.** When each edge of the rooted `b`-ary tree is kept with probability
  `p`, independently, the generation sizes of the cluster of the root form a branching process
  with offspring law `Bin(b, p)`, and the cluster is infinite with positive probability exactly
  when `b p > 1`, or `b = 1` and `p = 1`.

The bridge is a set of finite-`n` comparisons: the cluster of a vertex of `G(n, p)` is
dominated by the total progeny of a branching process with offspring law `Bin(n, p)` and, at
level `k`, dominates the one with `Bin(n − k, p)`; large clusters obey a variance bound; and
binomial and Poisson total progenies are explicitly close. The duality principle says that a
branching process with extinction probability `q > 0`, conditioned to die out, has offspring
masses `q^(k − 1) ν{k}`.

The branching process, its extinction probability and their basic theory are those of the roadmap
PopulationDynamics (Layer 1); the binomial random graph is Mathlib's; the tree percolation
measure is built as in the roadmap BernoulliPercolation.

## How to read the build

Layer 1 treats a single branching process: the hitting-time theorem, the law of the total
progeny and the duality principle. Layer 2 compares clusters of `G(n, p)` with branching processes
and proves the variance bound and the binomial–Poisson comparison; it uses Layer 1. Layer 3 is
the subcritical phase and Layer 4 the supercritical phase; both use Layers 1 and 2, and Layer 4
also uses Layer 3. Layer 5, percolation on trees, uses only the definitions of Layer 1 and
PopulationDynamics.

## Conventions

- **Branching processes.** An offspring law is a probability measure `ν` on `ℕ`. The definitions
  `gwKernel`, `IsGaltonWatson` and `extinctionProb` of PopulationDynamics (1.1, 1.2 and 1.4), with
  the Markov kernel instance of `gwKernel ν`, are copied verbatim into `Suggested.lean`:
  `gwKernel ν` sends `n` to the `n`-fold convolution power of `ν` (Tau Ceti's
  `Measure.convolutionPower`), `IsGaltonWatson ν Z μ` says that the path map of `Z : ℕ → Ω → ℕ`
  has under `μ` the law `markovChainLaw (Measure.dirac 1) (gwKernel ν)`, and `extinctionProb ν`
  is the probability under that law that some coordinate is `0`. We write `P_ν` for that path
  law and `ν^{*k}` for `ν.convolutionPower k`.
- **Total progeny.** `totalProgeny x` is `∑' n, (x n : ℕ∞)` for a sequence `x : ℕ → ℕ` of
  generation sizes. In `ℕ∞` a sum is the supremum of its finite partial sums (Mathlib's
  `tsum_eq_iSup_sum`), so `totalProgeny x = ⊤` exactly when infinitely many `x n` are positive,
  and a path that reaches `0` has finite total progeny. Since `0` is absorbing for `gwKernel ν`,
  under `P_ν` almost every path with finite total progeny reaches `0`.
- **Random graphs.** `G(n, p)` is Mathlib's `SimpleGraph.binomialRandom (Fin n) p` with
  `p : unitInterval`, so `0 ≤ p ≤ 1` always; `SimpleGraph.binomialRandom_apply` writes it through
  the product of Bernoulli laws on the pairs of vertices. On `SimpleGraph (Fin n)` every set of
  graphs is measurable. `componentSize G v` is the number of vertices of the connected component
  of `v`, `Nat.card (G.connectedComponentMk v).supp`, and `maxComponentSize G` is its largest
  value over the vertices (`0` when `n = 0`).
- **The sequence `p = c/n`.** `edgeProb c n` is `c / n` clipped to `[0, 1]` by `Set.projIcc`; it
  equals `c / n` for `n ≥ c`, and the limit theorems concern only large `n`. Real division by `0`
  is `0` and `Real.log 0 = Real.log 1 = 0`; these values occur in the statements of Layers 3 and
  4 only for `n ≤ 1`.
- **Rates.** `I_λ = λ − 1 − log λ` is the Cramér rate of the Poisson law of mean `λ` at `1`; it is
  positive for `λ > 0`, `λ ≠ 1`. For `c > 1` the equation `1 − ζ = e^(−cζ)` has exactly one
  solution `ζ > 0`, and it lies in `(0, 1)`: the function `ζ ↦ 1 − ζ − e^(−cζ)` vanishes at `0`,
  has derivative `c − 1 > 0` there, is strictly concave, and is negative for `ζ ≥ 1`. By
  PopulationDynamics 1.4 (`isLeast_extinctionProb`) and Tau Ceti's `pgf_poissonMeasure`
  (generating function `e^(c(s − 1))`), `1 − ζ` is the extinction probability of the Poisson(`c`)
  offspring law, the least fixed point of its generating function in `[0, 1]`.
- **Limit statements.** Every limit theorem names the probability it is about: a `Tendsto` of
  the probabilities of an explicit event of `G(n, c/n)`, or an `IsBigO` of them against `n^(−δ)`
  along `atTop`.
- **Tree percolation.** The `b`-ary tree `kAryTree b` lives on the words `List (Fin b)`, with root
  `[]` and children `u ++ [i]`. As in BernoulliPercolation (Conventions and 1.2), the percolation
  measure `treePercolation b p` is the image of Mathlib's `setBer((kAryTree b).edgeSet, p)` under
  `SimpleGraph.fromEdgeSet`, the open cluster of the root is
  `(G.connectedComponentMk []).supp`, and `treeGeneration b n G` counts the words of length `n` in
  it.

## Layer 1: hitting times and the total progeny

### 1.1 The hitting-time theorem

Prove `natCast_mul_measure_firstHit_eq`: let `μ` be a probability measure, let `Y₀, Y₁, …` be
independent, identically distributed integer-valued random variables with `Yᵢ ≥ −1` almost
surely, let `k, t ∈ ℕ` and `S_s = k + Y₀ + ⋯ + Y_{s−1}`. Then, in `ℝ≥0∞`,

    t · P(S_s > 0 for all s < t, and S_t = 0) = k · P(S_t = 0)

(van der Hofstad, Theorem 3.14, p. 98, for every `k ≥ 0` and `t ≥ 1`; the case `k = 1` is due to
Otter, the general case to Kemperman and to Dwass, and the proof below to van der Hofstad and
Keane, all as attributed in van der Hofstad, §3.8). The multiplied form also holds at `t = 0`,
where the divided form `P(first hit at t) = (k/t) P(S_t = 0)` fails.

Route (van der Hofstad, proof of Theorem 3.14, pp. 98–99). The joint law of `(Y₀, …, Y_{t−1})` is
the `t`-fold product of the step law (Mathlib's `iIndepFun_iff_map_fun_eq_pi_map`), so both sides
depend only on that law. Induction on `t`. At `t = 0` both sides are `0`. At `t = 1` both sides are
`P(Y₀ = −1)` when `k = 1` and `0` otherwise. For `t ≥ 2` both sides vanish when `k = 0` (the
condition at `s = 0` fails). For `k ≥ 1`, condition on `Y₀ = j − 1`: the remaining `t − 1` steps
form the same walk started at `k + j − 1 ≥ 0`, so by the induction hypothesis
`(t − 1) P(first hit at t, Y₀ = j − 1) = (k + j − 1) P(S_t = 0, Y₀ = j − 1)`. Summing over `j`,
`(t − 1) P(first hit at t) = (k − 1) P(S_t = 0) + E[Y₀ + 1 ; S_t = 0]`. The steps are
exchangeable, so
`E[Y₀ + 1 ; S_t = 0] = (1/t) E[Y₀ + ⋯ + Y_{t−1} + t ; S_t = 0] = ((t − k)/t) P(S_t = 0)`,
because on `{S_t = 0}` the steps add up to `−k`. Hence
`(t − 1) P(first hit at t) = ((t − 1)k / t) P(S_t = 0)`, and dividing by `t − 1 ≥ 1` gives the
claim.

**Checks.**

- `k = 0`, `t = 0`: both events are the whole space and the identity reads `0 · 1 = 0 · 1`. The
  divided form would read `1 = 0` there.
- Steps `Yᵢ = ξᵢ − 1` with `ξᵢ` of law `ν = ¼ δ₀ + ¼ δ₁ + ½ δ₂`, `k = 1`, `t = 3`:
  `P(S₃ = 0) = ν^{*3}{2} = 9/64` and the first-hit probability is `3/64`; `3 · 3/64 = 1 · 9/64`.
- Exact enumeration over seven step laws (among them `Yᵢ = −1`, `Yᵢ = 0` and laws with gaps in
  their support), all `k ≤ 4` and `t ≤ 5`, confirms the identity.

*Needs:* Mathlib `iIndepFun`, `IdentDistrib`, `iIndepFun_iff_map_fun_eq_pi_map`, `Measure.pi`,
`MeasureTheory.measurePreserving_piFinSuccAbove`. (van der Hofstad, Theorem 3.14.)

### 1.2 The law of the total progeny

Prove `IsGaltonWatson.natCast_mul_measure_totalProgeny_eq`: for a Galton–Watson process `Z` with
offspring law `ν` and every `k ≥ 1`,

    k · P(totalProgeny Z = k) = ν^{*k}{k − 1}

in `ℝ≥0∞` (van der Hofstad, Theorem 3.13, p. 97; Dwass, as attributed there). The hypothesis
`k ≥ 1` is needed: at `k = 0` the left side is `0` and the right side is `ν^{*0}{0} = 1`.

Route (proved here, at the level of generation sizes). The event `{T = k}` is the disjoint union,
over the finite paths `w₀ = 1, w₁, …, w_m = 0` with `wᵢ > 0` for `i < m` and `∑ wᵢ = k`, of the
cylinders `{Z₀ = w₀, …, Z_m = w_m}`, whose probabilities are `∏ ν^{*wᵢ}{wᵢ₊₁}` by Tau Ceti's
`Measure.markovChainLaw_prefixLaw_singleton` and `IsGaltonWatson`. For the chain started from `j`
individuals write `a_j(k)` for the same sum with `w₀ = j`. Splitting off the first step gives
`a_0(k) = 1[k = 0]` and, for `j ≥ 1`, `a_j(k) = ∑_m ν^{*j}{m} a_m(k − j)` when `j ≤ k` and
`a_j(k) = 0` when `j > k`; these recursions determine `a_j(k)` by induction on `k`. The claim
is `k a_j(k) = j ν^{*k}{k − j}` for `1 ≤ j ≤ k`, which at `j = 1` is the theorem. It holds at
`k = j`, where `a_j(j) = ν^{*j}{0}`. For `j < k` and independent `ξ₁, ξ₂, …` of law `ν`, with
`S_r = ξ₁ + ⋯ + ξ_r`, the induction hypothesis gives
`(k − j) a_j(k) = ∑_{m ≤ k − j} ν^{*j}{m} · m · ν^{*(k−j)}{k − j − m} = E[S_j ; S_k = k − j]`,
and by
exchangeability `E[S_j ; S_k = k − j] = (j/k) E[S_k ; S_k = k − j] = (j/k)(k − j) ν^{*k}{k − j}`
(Tau Ceti's `Measure.convolutionPower_add` identifies `ν^{*k}` with the law of `S_k`). The term
terms with `m > k − j` vanish because `a_m(k − j) = 0`, the term `m = 0` vanishes because
`a_0(k − j) = 0` for `j < k`, and the induction hypothesis is used only for `1 ≤ m ≤ k − j`.

**Checks.**

- `ν = ¼ δ₀ + ¼ δ₁ + ½ δ₂`: `P(T = 1, 2, 3, 4) = 1/4, 1/16, 3/64, 7/256`, computed from the
  generations; for example `3 · 3/64 = ν^{*3}{2} = 9/64`.
- Poisson offspring of mean `c` (Borel's law): `P(T = k) = e^(−ck) (ck)^(k−1) / k!`, since
  `Po(c)^{*k} = Po(kc)` (Mathlib's `poissonMeasure_conv_poissonMeasure`); for `k ≤ 6` the
  generation recursion gives the same polynomials in `c` and `e^(−c)`.
- `Bin(m, p)` offspring: `P(T = k) = (1/k) C(mk, k − 1) p^(k−1) (1 − p)^(mk−k+1)` (Tau Ceti's
  `binomial_conv_binomial`), confirmed exactly for `m ≤ 3`, `k ≤ 7` and four values of `p`.
- `ν = δ₁`: the process never dies out, `T = ⊤`, and both sides vanish for every `k ≥ 1`.
- Exact generation recursions for six offspring laws and `k ≤ 8` confirm the formula.

*Needs:* Tau Ceti `Measure.markovChainLaw_prefixLaw_singleton`, `prefixLaw_singleton_eq_measure`,
`Measure.convolutionPower_add`; Mathlib `Measure.pi`. (Proved here; van der Hofstad, Theorem
3.13.)

### 1.3 The duality principle

Prove `IsGaltonWatson.cond_extinct`: let `Z` be a Galton–Watson process with offspring law `ν` and
extinction probability `q = extinctionProb ν > 0`, and let `ν'` be a probability measure on `ℕ`
with `ν'{k} = q^(k−1) ν{k}` for every `k`. Then `Z` is, under the conditioned measure
`μ[|{∃ n, Z n = 0}]` (Mathlib's `ProbabilityTheory.cond`), a Galton–Watson process with offspring
law `ν'` (van der Hofstad, Theorem 3.7, p. 93; Durrett, Theorem 2.1.8). The masses add up
to `f(q)/q = 1` for the generating function `f` of `ν`, so such a `ν'` exists and is a
probability measure exactly in this situation.

Route (proved here, at the level of generation sizes). By Tau Ceti's
`hasLaw_markovChainLaw_iff_prefixLaw_singleton` it suffices to compute the cylinder
probabilities; the coordinates are almost everywhere measurable for the conditioned measure,
which is absolutely continuous with respect to `μ`. First, the chain started from `j` dies out
with probability `q^j`: the `n`-step kernel satisfies
`(gwKernel ν ^ n) j = ((gwKernel ν ^ n) 1)^{*j}`
(induction on `n`, since `gwKernel ν (a + b) = gwKernel ν a ∗ gwKernel ν b` by
`Measure.convolutionPower_add`), so the probability of being at `0` at time `n` is the `j`-th power
of the one from `1`, and the extinction probability is the increasing limit of these as `n → ∞`,
`0` being absorbing. By the Markov property at time `m`, read off from the cylinder formula,
`P(Z₀ = w₀, …, Z_m = w_m, extinction) = P(Z₀ = w₀, …, Z_m = w_m) q^{w_m}`. Second, convolving the
masses gives `ν'^{*a}{b} = q^(b − a) ν^{*a}{b}`. With `w₀ = 1` the product of these factors
telescopes:
`q^{-1} q^{w_m} ∏ ν^{*wᵢ}{wᵢ₊₁} = q^{w_m − 1} ∏ ν^{*wᵢ}{wᵢ₊₁} = ∏ ν'^{*wᵢ}{wᵢ₊₁}`; with `w₀ ≠ 1`
both sides are `0`.

**Checks.**

- `ν = ¼ δ₀ + ¼ δ₁ + ½ δ₂`: `q = ½`, `ν' = ½ δ₀ + ¼ δ₁ + ¼ δ₂`, and the conditioned and dual
  laws of `(Z₁, Z₂, Z₃)` agree on every path (exact enumeration). The weights `q^k ν{k}`
  without the factor `1/q` add up to `½`.
- Poisson offspring of mean `c > 1`: `ν'` is Poisson of mean `c q`, since `q = e^(c(q − 1))`;
  `c q < 1`, and `c q e^(−cq) = c e^(−c)`, so `I_{cq} = I_c`.
- `ν = δ₁`: `q = 0`, the conditioning event is null and the conditioned measure is `0`, which is
  not a probability measure; the hypothesis `q > 0` excludes it.
- If `q = 1`, then `ν' = ν` and the conditioning changes nothing.

*Needs:* PopulationDynamics 1.4 (`extinctionProb`); Tau Ceti
`hasLaw_markovChainLaw_iff_prefixLaw_singleton`, `Measure.markovChainLaw_prefixLaw_singleton`,
`Measure.convolutionPower_add`; Mathlib `ProbabilityTheory.cond`. (Proved here; van der Hofstad,
Theorem 3.7.)

### Examples

- Geometric offspring `ν{k} = (1 − r) r^k`: `ν^{*k}{k − 1} = C(2k − 2, k − 1) (1 − r)^k r^(k−1)`,
  so `P(T = k) = (1/k) C(2k − 2, k − 1) (1 − r)^k r^(k−1)`, a Catalan number times
  `(1 − r)^k r^(k−1)`.
- Binary splitting `ν = (1 − a) δ₀ + a δ₂` with `½ < a < 1`: `q = (1 − a)/a` and the dual law is
  `a δ₀ + (1 − a) δ₂`, the same family with `a` and `1 − a` exchanged.

### Dependencies

Mathlib's product measures, independence and conditioned measures; Tau Ceti's convolution powers
and the cylinder formula for path laws of chains; PopulationDynamics Layer 1 for the definitions.
Layers 2–4 use 1.1 and 1.2 through the walk form of the progeny tail (route of 2.1), and Layer 4
uses 1.3.

## Layer 2: clusters of `G(n, p)` and branching processes

### 2.1 Domination of a cluster

Prove `binomialRandom_le_componentSize_le`: for every `n`, `p`, vertex `v` and `k`,

    P(componentSize G v ≥ k) ≤ P_{Bin(n, p)}(totalProgeny ≥ k)

with `G` of law `G(n, p)` (van der Hofstad, Theorem 4.2, pp. 120–121).

Route. *The walk form of the progeny tail.* For an offspring law `ν` and `k ≥ 1`,
`P_ν(T ≥ k) = P(1 + x₁ + ⋯ + x_s > s for all s < k)` for independent `xᵢ` of law `ν`: by 1.2
and 1.1 (with `k = 1` and steps `xᵢ − 1`) the two first-passage laws agree at every finite time
`j ≥ 1`, `T ≥ 1`, and
both measures are probability measures, so `P_ν(T ≥ k) = 1 − ∑_{j < k} P_ν(T = j)` equals the same
expression for the walk. *The exploration.* Explore the cluster of `v` one vertex at a time: at
step `i` the active vertex reveals its edges to the `N_{i−1}` vertices not yet seen, so that,
given the past, the number `Xᵢ` of new vertices is `Bin(N_{i−1}, p)`, by the independence of the
edge indicators (`SimpleGraph.binomialRandom_apply`, `ProbabilityTheory.iIndepFun_infinitePi`);
the cluster has at least `k` vertices exactly when `1 + X₁ + ⋯ + X_s > s` for all `s < k`. Adding
independent `Bin(n − N_{i−1}, p)` variables gives independent `Bin(n, p)` variables `Xᵢ^≥ ≥ Xᵢ`
(Tau Ceti's `binomial_conv_binomial`), and the event for the `Xᵢ` is contained in the event for
the `Xᵢ^≥`, which has probability `P_{Bin(n,p)}(T ≥ k)` by the walk form.

**Checks.**

- `k = 0`: both sides are `1`. `p = 0`: the cluster is `{v}`, and `Bin(n, 0) = δ₀` gives `T = 1`;
  both sides are `1` for `k ≤ 1` and `0` for `k ≥ 2`.
- `n = 4`, `p = ½`, `k = 4`: `P(componentSize G v ≥ 4) = 19/32`, while the progeny tails for
  `Bin(3, ½)` and `Bin(2, ½)` are `103/128` and `35/64`: the bound holds with the comparison law
  `Bin(n − 1, p)`, and fails for `Bin(n − 2, p)`.
- Exact enumeration of all graphs for `n ≤ 6` and every `k ≤ n + 2`: the difference of the two
  sides is a polynomial in `p` that is nonnegative on `[0, 1]`.

*Needs:* 1.1, 1.2; Mathlib `SimpleGraph.binomialRandom_apply`, `iIndepFun_infinitePi`; Tau Ceti
`binomial_conv_binomial`, `markovChainLaw`. (van der Hofstad, Theorem 4.2.)

### 2.2 The lower bound on the cluster tail

Prove `le_binomialRandom_le_componentSize`: for every `n`, `p`, `v` and `k`,

    P_{Bin(n − k, p)}(totalProgeny ≥ k) ≤ P(componentSize G v ≥ k)

(van der Hofstad, Theorem 4.3, p. 121, for `1 ≤ k ≤ n`). For `k > n ≥ 1` the subtraction gives
`Bin(0, p) = δ₀`, so `T = 1 < k` and the left side is `0`; for `k = 0` both sides are `1`; for
`n = 0` there is no vertex. So the statement holds for all `k`.

Route (van der Hofstad, proof of Theorem 4.3): with the exploration of 2.1, until the first time
`T_k` at which at most `n − k` vertices are unseen, `N_{i−1} ≥ n − k`, and `Xᵢ` splits as an
independent sum of a `Bin(n − k, p)` variable `Xᵢ^≤` and a `Bin(N_{i−1} − (n − k), p)` variable.
A cluster of at least `k` vertices is reached at or before `T_k ≤ k − 1`, and the event
`1 + X₁^≤ + ⋯ + X_s^≤ > s` for all `s < k` is contained in the event that the cluster has at
least `k` vertices; the walk form of 2.1 computes its probability.

**Checks.**

- `k = n`: the comparison law is `δ₀`, so the left side is `1[n ≤ 1]`; for `n = 1` the cluster is
  `{v}` and both sides are `1`.
- Exact enumeration as in 2.1, for `n ≤ 6` and every `k ≤ n + 2`: the difference of the two sides
  is a polynomial in `p` that is nonnegative on `[0, 1]`.

*Needs:* 1.1, 1.2, 2.1 (the exploration and the walk form); Tau Ceti `binomial_conv_binomial`.
(van der Hofstad, Theorem 4.3.)

### 2.3 The variance of the number of vertices in large clusters

Prove `variance_card_le_componentSize_le`: let `Z_{≥k}(G)` be the number of vertices `w` with
`componentSize G w ≥ k`. For every `n`, `p`, vertex `v` and `k`,

    Var(Z_{≥k}) ≤ n · E[componentSize G v ; componentSize G v ≥ k]

under `G(n, p)` (van der Hofstad, Proposition 4.7, p. 126, for `k ∈ [n]` and `p = λ/n`; the proof
uses no property of `p`, and for `k = 0` and `k > n` the left side is `0`).

Route (van der Hofstad, proof of Proposition 4.7): expand the variance as the sum over pairs
`i, j` of `P(|C(i)| ≥ k, |C(j)| ≥ k) − P(|C(i)| ≥ k) P(|C(j)| ≥ k)`. The pairs with `i` and `j`
in one cluster contribute at most `∑_i E[|C(i)| ; |C(i)| ≥ k] = n E[|C(v)| ; |C(v)| ≥ k]` by
symmetry. For the others, given `|C(i)| = l` and `j ∉ C(i)`, the graph on the remaining `n − l`
vertices is `G(n − l, p)`, and the probability that a vertex of `G(m, p)` has a cluster of at least
`k` vertices increases with `m` (embed `G(m, p)` in `G(m + 1, p)`), so these pairs contribute at
most `0`.

**Checks.**

- `n = 1`: `Z_{≥1} = 1` is constant, and the right side is `1`.
- `p = 1`: the graph is complete, `Z_{≥k}` is constant, and the variance is `0`.
- Exact enumeration of all graphs for `n ≤ 6` and every `k ≤ n + 2`: the right side minus the
  variance is a polynomial in `p` that is nonnegative on `[0, 1]`.

*Needs:* 2.1 (the exploration); Mathlib `SimpleGraph.binomialRandom_apply`, `variance`. (van der
Hofstad, Proposition 4.7.)

### 2.4 Binomial and Poisson total progeny

Prove `abs_binomial_sub_poisson_totalProgeny_le`: for every `n`, `p` and `k`,

    |P_{Bin(n, p)}(T ≥ k) − P_{Po(np)}(T ≥ k)| ≤ n p² · ∑_{s=1}^{k−1} P_{Po(np)}(T ≥ s)

(van der Hofstad, Theorem 3.20, p. 105, with `λ = np` and `λ²/n = np²`; Theorem 2.10, p. 62, for
the coupling). For `k ≤ 1` both tails are `1` and the sum is empty.

Route (van der Hofstad, proof of Theorem 3.20): couple each `Bin(n, p)` offspring number with a
`Po(np)` one, pair by pair independently, so that they differ with probability at most `np²`: the
sum over the `n` coordinates of couplings of `Be(p)` and `Po(p)` that differ with probability
`p (1 − e^(−p)) ≤ p²`, glued by `poissonMeasure_conv_poissonMeasure`. By the walk form of 2.1,
`{T ≥ k}` is decided by the first `k − 1` offspring numbers. If the two events differ, then there
is a first `s < k` at which the pairs differ, and the Poisson walk is positive before `s`; that
event `{T_Po ≥ s}` depends only on the first `s − 1` Poisson numbers and is independent of the
`s`-th pair, which gives `∑_{s<k} P(T_Po ≥ s) · np²` for each of the two one-sided differences.

**Checks.**

- `n = 0`: both offspring laws are `δ₀`, both sides are `0`.
- `n = 1`, `p = 1`, `k = 2`: `Bin(1, 1) = δ₁`, so that process never dies out and its tail is
  `1`; the `Po(1)` tail is `1 − P(T = 1) = 1 − e^(−1)`. The left side is `e^(−1)` and the right side
  is `1 · P_{Po(1)}(T ≥ 1) = 1`.
- Exact binomial tails and Borel tails evaluated to 50 digits confirm the bound for `n ≤ 8`,
  `k ≤ 7` and eight values of `p` in `[0, 1]`, including `0` and `1`.

*Needs:* 2.1 (the walk form); Mathlib `poissonMeasure`, `poissonMeasure_conv_poissonMeasure`,
`ProbabilityTheory.binomial`. (van der Hofstad, Theorems 2.10 and 3.20.)

### Examples

- `n = 3`, `p = ½`, `k = 3`: the cluster of a vertex has all three vertices with probability
  `1/2` (the connected graphs on three vertices), between the progeny tails for `Bin(0, ½)` and
  `Bin(3, ½)`.
- Since `I_λ` is the Poisson rate at `1`, Chernoff's bound for the `Po(λ)` walk of 2.4 gives
  `P_{Po(λ)}(T > t) ≤ e^(−t I_λ)` for `0 < λ < 1`, the Poisson counterpart of 3.1.

### Dependencies

Layer 1 (1.1 and 1.2 through the walk form); Mathlib's binomial random graph and the independence
of its edges, its binomial and Poisson laws; Tau Ceti's sums of binomial laws. Layer 3 uses
every section of this layer, Layer 4 uses 2.1, 2.2 and 2.4.

## Layer 3: the subcritical phase

### 3.1 An explicit bound on the largest cluster

Prove `binomialRandom_lt_maxComponentSize_le`: if `n p ≤ λ` with `0 < λ < 1`, then for every `t`

    P(maxComponentSize G > t) ≤ n e^(−t I_λ),     I_λ = λ − 1 − log λ,

under `G(n, p)` (van der Hofstad, (4.3.10)–(4.3.12), pp. 124–125, for `n p = λ`; Durrett, proof
of Theorem 2.3.1).

Route (proved here from 2.1). By the union bound over the `n` vertices it suffices to show
`P(componentSize G v > t) ≤ e^(−t I_λ)`. By 2.1 with `k = t + 1` and the walk form, this
probability is at most `P(x₁ + ⋯ + x_t ≥ t)` for independent `xᵢ` of law `Bin(n, p)`. For
`θ = −log λ > 0`, Chernoff's bound (Mathlib's `measure_ge_le_exp_mul_mgf`), the product formula
for the moment generating function of independent variables (`iIndepFun.mgf_sum`, with
`iIndepFun_pi`) and Tau Ceti's `mgf_id_map_cast_binomial` give
`P ≤ e^(−θt) (1 − p + p e^θ)^{nt} ≤ e^(−θt + ntp(e^θ − 1)) ≤ e^(−θt + λt(e^θ − 1))`, using
`1 + y ≤ e^y` and `e^θ ≥ 1`; at `e^θ = 1/λ` the exponent is `t log λ + t − λt = −t I_λ`. For
`t = 0` the bound is `n`, which is trivial.

**Checks.**

- `p = 0`: every cluster is a single vertex, the left side is `0` for `t ≥ 1` and `1[n ≥ 1]` for
  `t = 0`.
- `n = 0`: there is no vertex, `maxComponentSize` is `0`, and both sides are `0`.
- The hypothesis `λ > 0` is needed for the meaning of `I_λ`: at `λ = 0`, `Real.log 0 = 0` gives
  `I_0 = −1`, and the right side `n e^t` no longer decays.
- Exact enumeration of all graphs for `n ≤ 6`, seven values of `λ` in `(0, 1)`, a grid of `p`
  with `n p ≤ λ` and every `t ≤ n + 1` confirms the bound (logarithm and exponential evaluated to
  40 digits); equality holds only at `n = 1`, `t = 0`.

*Needs:* 2.1 (with the walk form); Mathlib `measure_ge_le_exp_mul_mgf`, `iIndepFun.mgf_sum`,
`iIndepFun_pi`, `Real.add_one_le_exp`; Tau Ceti `mgf_id_map_cast_binomial`. (Proved here.)

### 3.2 The largest subcritical cluster

Prove `tendsto_maxComponentSize_div_log`: for `0 < c < 1` and every `ε > 0`,

    P(| maxComponentSize G / log n − 1/I_c | > ε) → 0

for `G` of law `G(n, c/n)` (van der Hofstad, Theorems 4.4 and 4.5, p. 123, and the remark after
them; Durrett, Theorem 2.3.1, for the upper half).

Route. The upper half is 3.1 with `λ = c` and `t = ⌊a log n⌋`, `a > 1/I_c`: the bound is
`n^(1 − a I_c + o(1)) → 0`. The lower half (van der Hofstad, §4.3.3, pp. 126–128): for
`a < 1/I_c` and `k = ⌈a log n⌉`, 2.2 and 1.2 give
`E Z_{≥k} = n P(|C(v)| ≥ k) ≥ n^(1 − a I_c − o(1))`,
using the Poisson tail of the Borel law (the Checks of 1.2) and 2.4 to pass from `Bin(n − k, c/n)`
to `Po(c)`; 2.3 and the single-vertex bound `P(|C(v)| > t) ≤ e^(−t I_c)` of the route of 3.1 bound
`Var Z_{≥k}` by `n E[|C(v)| ; |C(v)| ≥ k] = O(n (log n) n^(−aI_c))`;
Chebyshev's inequality then gives `P(Z_{≥k} = 0) → 0`, and `Z_{≥k} > 0` means
`maxComponentSize G ≥ k`.

**Checks.**

- `c = 0`: `G(n, 0)` has only single-vertex clusters, `maxComponentSize G / log n → 0`, while
  `1/I_0 = −1`; the hypothesis `c > 0` is needed.
- `c = ½`: `I_c = log 2 − ½ ≈ 0.1931` and `1/I_c ≈ 5.18`.

*Needs:* 1.2, 2.2, 2.3, 2.4, 3.1; Mathlib's Chebyshev inequality
`meas_ge_le_variance_div_sq`. (van der Hofstad, Theorems 4.4 and 4.5.)

### Examples

- `n = 1000`, `p = 1/2000`, `λ = ½`: 3.1 bounds the probability of a cluster of more than `100`
  vertices by `1000 e^(−100 I_{1/2}) < 10^(−5)`.

### Dependencies

Layers 1 and 2; Mathlib's Chernoff and Chebyshev bounds; Tau Ceti's binomial moment generating
function. Layer 4 uses 3.1.

## Layer 4: the supercritical phase

### 4.1 The giant component

Prove `exists_isBigO_abs_maxComponentSize_sub`: let `c > 1` and `ζ > 0` with `1 − ζ = e^(−cζ)`.
For every `a ∈ (1/2, 1)` there is `δ > 0` such that, for `G` of law `G(n, c/n)`,

    P(| maxComponentSize G − ζ n | ≥ n^a) = O(n^(−δ))

(van der Hofstad, Theorem 4.8, p. 129; Durrett, Theorem 2.3.2, for convergence in probability of
`maxComponentSize G / n`).

Route (van der Hofstad, §4.4, pp. 129–136): with `k_n = K log n` for a large `K`, (i)
`P(|C(v)| ≥ k_n) = ζ + O(k_n/n)` (Proposition 4.9): the upper bound from 2.1 and 2.4 with the
Poisson survival probability `ζ`, the lower bound from 2.2, 2.4 and 3.1 applied to the dual
subcritical process of 1.3; (ii) a second-moment bound for `Z_{≥k_n}` (Proposition 4.10 and
Corollary 4.11, from the exploration of 2.1), so that `|Z_{≥k_n} − ζ n| ≤ n^a` with probability
`1 − O(n^(−δ))`; (iii) for `α < ζ` no cluster has between `k_n` and `α n` vertices with
probability `1 − O(n^(−δ))` (Proposition 4.12 and Corollary 4.13, using that the exploration walk
`S_t` of the cluster of `v`, extended past its first zero by the recursion, satisfies
`S_t + t − 1 ~ Bin(n − 1, 1 − (1 − p)^t)`, Proposition 4.6); (iv) on the intersection of these
events, with `α > ζ/2`, exactly one cluster has at least `k_n` vertices and
`maxComponentSize G = Z_{≥k_n}` (Lemma 4.14).

**Checks.**

- `c = 2`: `ζ ≈ 0.7968`, the root of `1 − ζ = e^(−2ζ)` in `(0, 1)`.
- `ζ = 0` solves the equation for every `c` and is excluded by `ζ > 0`: for `c > 1` the largest
  cluster is not `o(n)`.
- For `c ≤ 1` the equation has no solution `ζ > 0` (concavity of `ζ ↦ 1 − ζ − e^(−cζ)`, whose
  derivative at `0` is `c − 1 ≤ 0`), so the theorem says nothing there.

*Needs:* 1.3, 2.1, 2.2, 2.4, 3.1; PopulationDynamics 1.4 (`isLeast_extinctionProb`); Tau Ceti
`pgf_poissonMeasure`. (van der Hofstad, Theorem 4.8.)

### 4.2 Only one large cluster

Prove `exists_isBigO_two_large_components`: for `c > 1` there are `K > 0` and `δ > 0` such that,
for `G` of law `G(n, c/n)`, the probability that two vertices in different clusters both have
clusters of at least `K log n` vertices is `O(n^(−δ))` (van der Hofstad, Corollary 4.13, p. 135,
and Lemma 4.14 with its proof, p. 136; Durrett, Theorem 2.3.2, in the form "with probability
tending to `1`").

Route: the event of the statement lies in the complement of the event `E_n` of the route of 4.1,
step (iv), whose probability is `1 − O(n^(−δ))` (van der Hofstad, Lemma 4.14).

**Checks.**

- `n = 1`: there is one vertex and the event is empty.
- Two different clusters of size at least `K log n` give `Z_{≥K log n}` at least the sum of their
  sizes; on `E_n` both have more than `α n > ζ n/2` vertices, which contradicts
  `Z_{≥k_n} ≤ ζ n + n^a` for large `n`.

*Needs:* 4.1 (the event `E_n` of its route). (van der Hofstad, Corollary 4.13 and Lemma 4.14.)

### Examples

- `c = 2`: about `0.797 n` vertices lie in the giant cluster; removing them leaves about
  `0.203 n` vertices, and the dual mean `c q = 2 · 0.2032 ≈ 0.406` (the Checks of 1.3) is the
  subcritical parameter that governs the small clusters.

### Dependencies

Layers 1–3; PopulationDynamics 1.4 for the extinction probability of Poisson offspring.

## Layer 5: percolation on the `b`-ary tree

### 5.1 The cluster of the root is a branching process

Define `kAryTree b`, `treePercolation b p` and `treeGeneration b n` as in the Conventions, and
prove `isGaltonWatson_treeGeneration`: for every `b ∈ ℕ` and `p ∈ [0, 1]`,

- the process `n ↦ treeGeneration b n` is, under `treePercolation b p`, a Galton–Watson process
  with offspring law `Bin(b, p)`;
- the open cluster of the root is infinite with probability `1 − extinctionProb (Bin(b, p))`;
- this probability is positive exactly when `b p > 1`, or `b = 1` and `p = 1`

(Lyons–Peres, Chapter 5, §5.2, the paragraph before Proposition 5.9, for `b ≥ 2`; the criterion
from the extinction criterion, Lyons–Peres, Proposition 5.4).

Route (proved here). A word of length `n` is in the open cluster exactly when the `n` edges on its
path to the root are open, so the open words of length `n + 1` are the open children of the open
words of length `n`; the edges from distinct words to their children are disjoint sets of
independent Bernoulli(`p`) indicators (Mathlib's `setBernoulli` is an infinite product of
Bernoulli laws, and `setBernoulli_ae_subset` puts the open edges in the tree), independent of the
edges up to depth `n`, so the cylinder probabilities are those of `gwKernel (Bin(b, p))`
(`binomial_conv_binomial`; Tau Ceti's `hasLaw_markovChainLaw_iff_prefixLaw_singleton`). Each
generation is finite, and a word is reached only through its ancestors, so the cluster is
infinite exactly when every generation is nonempty, that is, when the process does not die out.
For the criterion, PopulationDynamics 1.4 (`extinctionProb_eq_one_iff`) says that the
extinction probability is `1` exactly when the mean is at most `1` and the law is not `δ₁`. The
mean of `Bin(b, p)` is `b p`, and `Bin(b, p) = δ₁` exactly when `b = 1` and `p = 1`; so the
cluster is infinite with positive probability exactly when `b p > 1`, or `b = 1` and `p = 1`. The
value of the extinction probability is the least fixed point of `f(s) = (1 − p + p s)^b` in
`[0, 1]` (Tau Ceti's `pgf_binomial`, PopulationDynamics 1.4 `isLeast_extinctionProb`), as in the
Checks.

**Checks.**

- `b = 0`: the tree is the single vertex `[]`, the cluster is finite, `Bin(0, p) = δ₀` and
  `extinctionProb = 1`. Without the clause `b = 1` in the criterion, `p = 1` would wrongly give
  a positive probability here.
- `b = 1`: the tree is a ray, the cluster is infinite only when every edge is open, which has
  probability `0` for `p < 1` and `1` for `p = 1`.
- `b = 2`, `p = 2/3`: `f(s) = (1/3 + 2s/3)²`, the fixed points are `1/4` and `1`, and the cluster
  is infinite with probability `3/4`.
- Exact enumeration of the edges up to depth `2` for `b ≤ 3` and four values of `p` gives the
  joint law of the first two generations of the Galton–Watson process with offspring `Bin(b, p)`.

*Needs:* PopulationDynamics 1.2 and 1.4 (`IsGaltonWatson`, `extinctionProb`,
`isLeast_extinctionProb`, `extinctionProb_eq_one_iff`); BernoulliPercolation (the shape of the
percolation measure); Mathlib `setBernoulli`, `setBernoulli_ae_subset`,
`SimpleGraph.fromEdgeSet`, `SimpleGraph.fromRel`; Tau Ceti
`hasLaw_markovChainLaw_iff_prefixLaw_singleton`, `binomial_conv_binomial`, `pgf_binomial`.
(Proved here; Lyons–Peres, §5.2 and Proposition 5.4.)

### Examples

- `p_c` of the `b`-ary tree is `1/b` for `b ≥ 2`: below and at `1/b` the cluster is finite
  almost surely, and above it is infinite with positive probability.
- `b = 3`, `p = ½`: `f(s) = ((1 + s)/2)³`, the fixed point in `(0, 1)` is `√5 − 2`, and the cluster
  is infinite with probability `3 − √5`.

### Dependencies

PopulationDynamics Layer 1; Mathlib's Bernoulli random sets; Tau Ceti's binomial generating
function and the cylinder formula for chains. No other layer uses this one.

## Scope and ownership

Owned here: the hitting-time theorem for walks with steps at least `−1` (1.1); the law of the
total progeny of a Galton–Watson process (1.2); the duality principle (1.3); the finite-`n`
comparisons of clusters of `G(n, p)` with branching processes, the variance bound and the
binomial–Poisson comparison of total progenies (Layer 2); the subcritical bound and the
logarithmic size of the largest subcritical cluster (Layer 3); the law of large numbers for the
giant component and the uniqueness of large clusters (Layer 4); percolation on the `b`-ary tree
(Layer 5). The definitions `totalProgeny`, `componentSize`, `maxComponentSize`, `edgeProb`,
`kAryTree`, `treePercolation` and `treeGeneration` are this roadmap's.

Stated elsewhere and used here: the Galton–Watson process, its extinction probability and its
characterisation as the least fixed point of the generating function are PopulationDynamics
(Layer 1, sections 1.1, 1.2 and 1.4), whose definitions are copied verbatim; the extinction of
Poisson offspring as the root of `q = e^(c(q − 1))` is among its Examples. The binomial random
graph `SimpleGraph.binomialRandom` and Bernoulli random sets `setBernoulli` are in Mathlib.
RandomGraphs treats first-order laws of `G(n, p)` for fixed `p` and the Poisson limit of sparse
triangle counts; BernoulliPercolation treats bond percolation on `ℤ^d`, and the tree measure here
has the same shape.

Not treated here: the critical window `p = (1 + θ n^(−1/3))/n`; the central limit theorem for the
giant component; the sharp constant `1/I_c` for the second-largest cluster when `c > 1` (Durrett,
Theorem 2.6.4); the discrete duality principle for the graph with the giant component removed;
connectivity and the threshold `log n / n`; limit theorems for the generation sizes of a single
branching process (Kesten–Stigum, Kolmogorov's estimate, Yaglom's law); percolation on
Galton–Watson trees and on general trees through the branching number (Lyons–Peres, Proposition
5.9 and Theorem 5.15), which need random trees.

Related formal work. Several Lean developments outside the pinned libraries treat parts of this
material, each in its own encoding and, in the files read, without `sorry`:

- facebookresearch/atlas-lean (`MathlibExt/Probability/BranchingProcess/TotalProgeny.lean`)
  proves the hitting-time theorem for `n` steps with values in `ℕ` under the product measure
  `Measure.pi`, as `natCast_mul_measure_firstPassage` (first passage written through a predicate
  `IsFirstPassage` on `Fin n → ℕ`, by the cycle lemma, for any finite step measure), and the Borel
  law for Poisson offspring; its `GaltonWatson.lean` describes the process by the laws of the
  generation sizes and proves the least-fixed-point characterisation of the extinction
  probability. The content of 1.1 coincides with `natCast_mul_measure_firstPassage`; 1.1 is
  stated here for independent identically distributed integer steps on an arbitrary probability
  space.
- T. Hutchcroft's PercLib (tomhutchcroft/perclib) proves, for a Galton–Watson measure on arrays of
  offspring numbers with a `PMF ℕ` offspring law, Dwass's formula
  (`PercLib.Probability.galtonWatsonMeasure_totalProgeny_eq`, and the `k`-ancestor form
  `natCast_mul_galtonWatsonMeasure_totalProgenyFrom`), whose content is that of 1.2; and, for
  bond percolation on the rooted `k`-ary tree with children `b :: u` and `k ≥ 1`, that the root
  cluster is infinite with positive probability exactly when `k p > 1` or `p = 1`
  (`PercLib.Models.law_cluster_nil_infinite_pos_iff`, by the root-reaching recursion), whose
  content is the criterion of 5.1. Its Erdős–Rényi file defines the critical-window edge
  probability only.
- I. Kortchemski's files in LeanPool/lean-pool (`LeanPool/RareSubtreePatterns`) prove Kemperman's
  formula for forests of plane Bienaymé trees (`natCast_mul_forestSizeWeight`), a form of 1.2 for
  `k` ancestors in the coding of trees by Łukasiewicz paths.
- markusdemedeiros/SampLib (`SampLib/Discrete/Laws/GaltonWatson.lean`) treats the total progeny
  of a subcritical Poisson Galton–Watson tree as a sampling law (its total mass and mean).
- Tau Ceti after the pinned version adds a `Probability/GaltonWatson` folder: the generation
  kernel, the process predicate, the moments of the generations, and the criterion for the least
  fixed point of the offspring generating function to be `1`.

No statement of Layers 2–4 (the comparisons with `G(n, p)` and the subcritical and supercritical
theorems) was found in these developments; YaelDillies/cam-combi has an empty file on the giant
component. The definitions here are built on Mathlib's and Tau Ceti's idioms (the generation
kernel of PopulationDynamics, Mathlib's binomial random graph and Bernoulli random sets, words
extended on the right in the tree) and take nothing from these developments.

## Exact supplier contracts

### From Mathlib

- `SimpleGraph.binomialRandom V p`
  (`Mathlib/Probability/Combinatorics/BinomialRandomGraph/Defs.lean`):
  the law `G(V, p)` on `SimpleGraph V` for `p : unitInterval`; `SimpleGraph.binomialRandom_apply`
  (for countable `V`) writes it through `Measure.infinitePi` of Bernoulli laws on `Sym2 V`.
- `ProbabilityTheory.iIndepFun_infinitePi` and `ProbabilityTheory.iIndepFun_pi`
  (`Mathlib/Probability/Independence/InfinitePi.lean`, `.../Independence/Basic.lean`): coordinates
  of products of probability measures are independent; conversely
  `ProbabilityTheory.iIndepFun_iff_map_fun_eq_pi_map` (`.../Independence/Basic.lean`, finitely
  many almost everywhere measurable variables under a probability measure): independence is the
  joint law being the product of the marginals. `ProbabilityTheory.IdentDistrib` for identically
  distributed variables.
- `ProbabilityTheory.setBernoulli u p` with `setBernoulli_ae_subset` for countable `ι`
  (`Mathlib/Probability/Distributions/SetBernoulli.lean`).
- `ProbabilityTheory.binomial n p` (`Mathlib/Probability/Distributions/Binomial.lean`) and
  `ProbabilityTheory.poissonMeasure r` with `poissonMeasure_conv_poissonMeasure`
  (`Mathlib/Probability/Distributions/Poisson/Basic.lean`).
- `measure_ge_le_exp_mul_mgf` (`Mathlib/Probability/Moments/Basic.lean`): for a finite measure,
  `t ≥ 0` and integrable `exp (t X)`, `μ.real {ε ≤ X} ≤ exp (−t ε) · mgf X μ t`;
  `iIndepFun.mgf_sum` for independent measurable variables; `Real.add_one_le_exp`;
  `meas_ge_le_variance_div_sq`.
- `ProbabilityTheory.cond`, `Measure.pi`, `MeasureTheory.measurePreserving_piFinSuccAbove`,
  `Set.projIcc`, `SimpleGraph.fromRel`, `SimpleGraph.fromEdgeSet`,
  `SimpleGraph.ConnectedComponent.supp`, `ProbabilityTheory.variance`, and `tsum_eq_iSup_sum`
  (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`, for complete canonically ordered monoids
  such as `ℕ∞`).

### From Tau Ceti

- `MeasureTheory.Measure.convolutionPower` and `Measure.convolutionPower_add`
  (`TauCeti/MeasureTheory/Group/Convolution/Power.lean`, for s-finite measures).
- `TauCeti.Probability.markovChainLaw` (`TauCeti/Probability/Process/MarkovChain.lean`, for a
  Markov kernel), `Measure.markovChainLaw_prefixLaw_singleton` (s-finite initial law, measurable
  singletons) and `TauCeti.Probability.hasLaw_markovChainLaw_iff_prefixLaw_singleton` (finite
  initial law, countable state space with measurable singletons, almost everywhere measurable
  coordinates), in the same file; `TauCeti.Probability.prefixLaw_singleton_eq_measure`
  (`TauCeti/Probability/Process/PathLaw/Basic.lean`).
- `TauCeti.Probability.binomial_conv_binomial`, `TauCeti.Probability.mgf_id_map_cast_binomial` and
  `TauCeti.Probability.pgf_binomial` (`TauCeti/Probability/Distributions/Binomial/Basic.lean`);
  `TauCeti.Probability.pgf_poissonMeasure` (`TauCeti/Probability/Distributions/Poisson/Basic.lean`).

### From TauCetiRoadmap.PopulationDynamics

- `gwKernel`, its `IsMarkovKernel` instance, `IsGaltonWatson` and `extinctionProb` (1.1, 1.2, 1.4),
  copied verbatim.
- `isLeast_extinctionProb` (1.4): for every probability measure `ν` on `ℕ`, `extinctionProb ν` is
  the least element of `{s ∈ [0, 1] | pgf id ν s = s}`.
- `extinctionProb_eq_one_iff` (1.4): `extinctionProb ν = 1` exactly when `offspringMean ν ≤ 1` and
  `ν {1} ≠ 1`.

## References

- R. van der Hofstad, *Random Graphs and Complex Networks*, Volume 1, Cambridge University Press,
  2017; author's copy at `https://www.win.tue.nl/~rhofstad/NotesRGCN.pdf` (the 2018 PDF), whose
  theorem, equation and page numbers are the locators used here. Chapter 2 (Theorem
  2.10), Chapter 3 (Theorems 3.7, 3.13, 3.14, 3.20; notes in §3.8), Chapter 4 (Theorems 4.2–4.5,
  Propositions 4.7, 4.9, 4.10, 4.12, Theorem 4.8, Corollary 4.13, Lemma 4.14).
- R. Durrett, *Random Graph Dynamics*, Cambridge University Press, 2007; author's copy at
  `https://services.math.duke.edu/~rtd/RGD/RGD.pdf`. Chapter 2 (Theorems 2.1.8, 2.3.1, 2.3.2,
  2.6.4), cited by theorem number.
- R. Lyons and Y. Peres, *Probability on Trees and Networks*, Cambridge University Press, 2016;
  authors' copy at `https://rdlyons.pages.iu.edu/prbtree/book.pdf`. Chapter 5 (Proposition 5.4,
  §5.2).
- R. van der Hofstad and M. Keane, *An elementary proof of the hitting time theorem*, Amer. Math.
  Monthly 115 (2008), no. 8, 753–756, doi:10.1080/00029890.2008.11920588.
- M. Dwass, *The total progeny in a branching process and a related random walk*, J. Appl. Prob.
  6 (1969), no. 3, 682–686, doi:10.2307/3212112.
