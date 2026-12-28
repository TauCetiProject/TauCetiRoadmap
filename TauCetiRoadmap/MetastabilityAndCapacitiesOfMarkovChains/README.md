# Roadmap: metastability and capacities of reversible Markov chains

**Summary.** This roadmap develops the potential theory of a reversible Markov chain on a finite
state space between two sets of states, and the quantitative theory of metastability built on it
by Bovier, Eckhoff, Gayrard and Klein. The chain is the random walk of a finite electrical
network, the form every irreducible reversible finite chain takes: the walk steps from `x` to `y`
with probability `c(x, y)/c(x)`, and it is reversible with respect to the weight `c(x)`, which
need not be a probability measure. Time is discrete.

For disjoint sets `A` and `B` of states the main objects are the equilibrium potential
`h_{A,B}(x) = P_x(τ_A < τ_B)`, the escape probabilities `P_x(τ_B < τ_A⁺)`, the capacity
`cap(A, B) = Σ_{x ∈ A} c(x) P_x(τ_B < τ_A⁺)`, the normalized equilibrium measure on `A`, the Green
function of the Dirichlet problem outside `B`, and the principal Dirichlet eigenvalue `λ_B`.
When `A` and `B` are distinct single states of a connected network the capacity is the inverse of
the effective resistance, and the objects are those of the electrical network.

The headline theorems are these, for a connected network.

- *Variational principles.* The capacity is the least Dirichlet energy of a function equal to `1`
  on `A` and `0` on `B`, attained only at `h_{A,B}`, and `1/cap(A, B)` is the least energy of a
  unit flow from `A` to `B`.
- *The mean hitting time formula.* Started from the equilibrium measure, the chain hits `B` in
  mean time `Σ_y c(y) h_{A,B}(y) / cap(A, B)`; for a single starting state this expresses
  `E_x τ_B` through one capacity.
- *The renewal bound.* For `y` outside `A ∪ B`, `h_{A,B}(y) ≤ cap({y}, A)/cap({y}, B)`.
- *Exit times.* If every state outside a set `M` reaches `M` before returning with probability at
  least `b > 0`, as for a set of metastable points, every mean hitting time of `M` is at most the
  number of states outside `M` divided by `b`. For a state `x` outside `B` and a set `U` around `x`,
  explicit two-sided bounds compare `cap({x}, B) E_x τ_B` with the weight of `U`, with errors
  controlled by ratios of capacities that the bounds take as hypotheses.
- *Eigenvalues.* `λ_B max_y E_y τ_B ≥ 1` and `λ_B Σ_y c(y) h_{{x},B}(y)² ≤ cap({x}, B)`, so
  `λ_B E_x τ_B` lies between `E_x τ_B / max_y E_y τ_B` and the ratio of `Σ c h` to `Σ c h²`;
  and a Poincaré inequality bounds the spectral gap of the walk below by `1/max_y E_y τ_z` when
  there are at least two states, while `λ_B/π(B)` bounds it above for nonempty `B` other than the
  whole state space, `π` being the stationary law `c(x)/c_G`.

Tau Ceti's electrical networks supply the network, its walk, the hitting probability
`P_x(τ_A < τ_B)` with its harmonicity, the Dirichlet problem, the Laplacian, the two energies and
the point-to-point principles of Dirichlet and Thomson, which are the two-point cases of Layer 2;
these are the objects of the roadmap ElectricalNetworksAndRandomWalks. Tau Ceti also supplies
the stationary law of the walk, mean hitting times with their linear equations, which are those
of the roadmap HittingAndCoverTimes, and the spectral gap of a chain, that of the roadmap
MarkovChainMixing, which 4.5 bounds. The hitting time identity on networks of
HittingAndCoverTimes is the case `A = {a}`, `B = {z}` of 3.2.

The capacity as energy, Dirichlet's and Thomson's principles between sets, the Green function and
the mean hitting time formula restate, in this roadmap's probabilistic shape, results that two
outside Lean developments prove for their own definitions (named under Scope); the renewal bound
and the theorems of Layer 4 are not proved there.

Layer 1 defines the potential-theoretic objects, Layer 2 proves the variational principles,
Layer 3 the Green function, the mean hitting time formula and the renewal bound, and Layer 4
metastable points, exit times and eigenvalues.

## How to read the build

Layer 1 depends on no other layer. Layer 2 uses Layer 1, Layer 3 uses Layers 1 and 2, and Layer 4
uses Layers 1 to 3. Within a layer the sections are in build order, and every target has a
*Needs:* line, before its Checks, naming what its statement and its route use. `BEGK` is the
paper of Bovier, Eckhoff, Gayrard and Klein and `L` the survey of Landim listed under References.
`Suggested.lean`
states the theorem of every numbered section.

## Conventions

- **Networks and the walk.** The vertex type `V` is finite with decidable equality and a
  σ-algebra in which singletons are measurable. A network `N : TauCeti.ElectricalNetwork V`, its
  weights `c(x) = Σ_y c(x, y)`, its total weight `c_G`, its graph, its walk `N.walk`, its
  Laplacian `diag(c(x)) − (c(x, y))`, its Dirichlet energy
  `D(f) = ½ Σ_x Σ_y c(x, y) (f x − f y)²` and the energy `½ Σ_x Σ_y θ(x, y)²/c(x, y)` of a flow
  are the definitions of Tau Ceti's electrical networks, listed under the supplier contracts.
  Loops are allowed and count once in the weight. A connected network
  (`N.graph.Connected`) has an irreducible walk, and with two or more vertices every weight is
  positive. The walk is reversible with respect to the measure with mass `c(x)` at `x`, which
  only the statements of 4.5 on the spectral gap normalize: there `π(x) = c(x)/c_G` is Tau Ceti's
  `TauCeti.ElectricalNetwork.stationaryMeasure`, a probability measure when `c_G > 0`.
- **Hitting times.** The path law of the walk from `x` is Tau Ceti's
  `markovChainLaw (Measure.dirac x) N.walk`, written `P_x`. On a path, `τ_A` is
  `hittingAfter (fun n ω => ω n) A 0`, the first time `n ≥ 0` in `A`, and `τ_A⁺` is
  `hittingAfter (fun n ω => ω n) A 1`, the first time `n ≥ 1` in `A`; both are `⊤` when there is
  no such time, and `τ_x` stands for `τ_{x}`. Sets of states are finsets, coerced to sets inside
  hitting times. The mean hitting time `E_ν τ_A` is Tau Ceti's
  `ProbabilityTheory.Kernel.meanHittingTime` of the walk, the lower integral of `τ_A` under the
  path law with initial measure `ν`, with values in `[0, ∞]`.
- **Continuous time.** The continuous-time chain that makes the steps of the walk at the times of
  a Poisson process of rate `1` visits the states in the same order as the walk, so it has the
  same hitting probabilities `P_x(τ_A < τ_B)` and the same mean hitting times, each step taking
  mean time `1`. Its escape probabilities differ when the walk has loops: the return time of L,
  (2.1), counts from the first jump, the first change of state, while `τ_A⁺` here counts from the
  first step, which stays at `x` with probability `P(x, x)`. On a connected network with two or
  more states, for disjoint `A`, `B` and `x ∈ A`, the escape probability here is `1 − P(x, x)`
  times that of L; on the two-well network of the Layer 4 Examples, from `0` to `{1}`, it is
  `1/11` here and `1` in continuous time. The capacity of L, (14.1), weights `x` by `π(x) λ(x)`,
  with holding rate `λ(x) = 1 − P(x, x)`, so with invariant measure `c` it is the capacity here.
  No continuous-time statement is a target.
- **Junk values.** Real division by zero is `0`, so ratios of capacities are `0` when the
  denominator vanishes, and the equilibrium measure is `0` when the capacity is. An infimum of an
  empty set of reals is `0`. Each statement says how it treats these cases.

## Layer 1: equilibrium potentials, escape probabilities and capacities

### 1.1 The definitions and first-step analysis

For finsets `A`, `B` the equilibrium potential `h_{A,B}(x) = P_x(τ_A < τ_B)` (L, (14.5)) is
Tau Ceti's hitting probability `TauCeti.ElectricalNetwork.hitBefore` of the two sets. Define, for
finsets `A`, `B` and a state `x`:

- `escapeProb A B x = P_x(τ_B < τ_A⁺)`;
- `capacity A B = Σ_{x ∈ A} c(x) · escapeProb A B x`, written `cap(A, B)` (L, (14.1));
- `equilibriumMeasure A B`, the measure on `V` with mass `c(x) · escapeProb A B x / cap(A, B)` at
  each `x ∈ A` and `0` elsewhere, written `ν_{A,B}`.

On a state of `B` the potential is `0`, and on a state of `A` outside `B` it is `1`. For `x ∈ A`
outside `B` the escape probability is the probability that the walk reaches `B` before it returns
to `A`; on a state of `B` it is `1`.
The equilibrium measure is a probability measure when the capacity is positive, which 2.1 shows
for disjoint nonempty `A` and `B` on a connected network.

Prove `escapeProb_eq_sum`: for `x ∉ B`,
`escapeProb A B x = Σ_y P(x, y) h_{B,A}(y)`, with `P(x, y) = N.walk x {y}` (proved here).

Route: Tau Ceti's `TauCeti.Probability.markovChainLaw_dirac_hittingAfter_one_lt`, applied to the
sets `B` and `A`, says that from any `x` the probability that after time `1` the walk enters `B`
before `A` is `Σ_y P(x, y) h_{B,A}(y)`. A path starting at `x ∉ B` enters `B` first at a time
`≥ 1`, so almost surely `τ_B` equals the first time `n ≥ 1` in `B`, the value `⊤` included, and
that event is `τ_B < τ_A⁺`.

*Needs:* Mathlib `MeasureTheory.hittingAfter`; Tau Ceti `TauCeti.ElectricalNetwork.walk`,
`TauCeti.ElectricalNetwork.hitBefore`, `TauCeti.Probability.markovChainLaw`,
`TauCeti.Probability.markovChainLaw_dirac_hittingAfter_one_lt`.

**Checks.**
- On the triangle with `c(0, 1) = 1`, `c(0, 2) = 2`, `c(1, 2) = 3` and a unit loop at `2`, the
  weights are `3, 4, 6`, `h_{{0},{2}} = (1, 1/4, 0)` and `escapeProb {0} {2} 0 = 11/12`, so
  `cap({0}, {2}) = 11/4`.
- On the same triangle with `A = {0, 1}`, `B = {2}`, the escape probabilities are `2/3` and `3/4`
  and `cap(A, B) = 2 + 3 = 5`, the total conductance from `A` to `B`; `ν_{A,B}` gives `2/5` to `0`
  and `3/5` to `1`.
- The hypothesis `x ∉ B` is needed: at `x ∈ B ∖ A` the escape probability is `1`, since `τ_B = 0`
  and `τ_A⁺ ≥ 1`, while `Σ_y P(x, y) h_{B,A}(y)` can be smaller: on the triangle with `A = {0}`,
  `B = {1}` and `x = 1`, the sum is `P(1, 2) h_{{1},{0}}(2) = 3/4 · h_{{1},{0}}(2) < 1`.

### 1.2 Complementary potentials and the flux

Prove:

- `hitBefore_add_hitBefore`: on a connected network, for disjoint `A`, `B` with `A ∪ B`
  nonempty, `h_{A,B} + h_{B,A} = 1` at every state (L, the identity `h_{B,A} = 1 − h_{A,B}` before
  (14.7));
- `sum_cond_mul_sub_hitBefore`, *the flux*: on a connected network, for disjoint `A`, `B` and
  `x ∈ A`, `Σ_y c(x, y) (h_{A,B}(x) − h_{A,B}(y)) = c(x) · escapeProb A B x`.

Route: the two potentials sum to the probability that `A ∪ B` is ever entered, as the entrance times
of disjoint sets never coincide when finite; on a connected network a nonempty set is entered almost
surely (Tau Ceti's `ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff` gives finite
mean hitting times). For the flux, `h_{A,B}(x) = 1`
(Tau Ceti's boundary value of the hitting probability) and `1 − h_{A,B} = h_{B,A}` on a connected
network when `A` is nonempty, so the left side is
`Σ_y c(x, y) h_{B,A}(y) = c(x) Σ_y P(x, y) h_{B,A}(y)`, which is `c(x) · escapeProb A B x` by 1.1;
at a vertex of weight `0` both sides are `0`.

*Needs:* §1.1; Tau Ceti `TauCeti.ElectricalNetwork.hitBefore_eq_one_of_mem_of_notMem`,
`ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`.

**Checks.**
- On the triangle, `h_{{2},{0}} = (0, 3/4, 1)`, the complement of `h_{{0},{2}} = (1, 1/4, 0)`.
- With `B` empty the flux identity reads `0 = 0`: the potential is `1` everywhere and no path
  enters the empty set.
- Connectivity is needed: on three vertices with no edges, with `A = {0}` and `B = {1}`, both
  potentials are `0` at the vertex `2`, which never moves.

## Layer 2: variational principles for capacities

### 2.1 Capacity as energy

Prove `capacity_eq_dirichletEnergy`: on a connected network, for disjoint nonempty `A`, `B`,
`cap(A, B) = D(h_{A,B})`, where `D(f) = ½ Σ_x Σ_y c(x, y) (f x − f y)²` is the Dirichlet energy;
`cap(A, B) = cap(B, A)`; and `cap(A, B) > 0` (L, (14.6) and (14.7); proved here).

Route: summation by parts. `D(f) = Σ_x f(x) Σ_y c(x, y) (f x − f y)` for every `f`, by the symmetry
of `c`. For `f = h_{A,B}` the inner sum is `0` outside `A ∪ B` by Tau Ceti's
`TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`, `f = 0` on `B`, and on `A` the inner
sum is `c(x) · escapeProb A B x` by 1.2; so `D(h_{A,B}) = cap(A, B)`. Since `D(1 − f) = D(f)` and
`1 − h_{A,B} = h_{B,A}` (1.2), the capacity is symmetric. Positivity: `h_{A,B}` is `1` on `A` and
`0` on `B`, so on a path of `N.graph` from `A` to `B` some edge of positive conductance joins
different values and `D(h_{A,B}) > 0`.

*Needs:* §§1.1, 1.2; Tau Ceti `TauCeti.ElectricalNetwork.dirichletEnergy`,
`TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`.

**Checks.**
- On the triangle, `D(h_{{0},{2}}) = 1 · (3/4)² + 2 · 1² + 3 · (1/4)² = 11/4 = cap({0}, {2})`, and
  `cap({2}, {0}) = 6 · 11/24 = 11/4`.
- Scaling every conductance by `2` doubles every capacity and leaves the potentials and escape
  probabilities unchanged: the capacity is not normalized by the total weight.
- Disjointness is needed: with `A = B = {0}` on the triangle, `h_{A,B} = 0` and `D(h) = 0`, while
  `cap(A, B) = 3 · P_0(0 < τ_0⁺) = 3`.

### 2.2 Dirichlet's principle for sets

Prove `isLeast_dirichletEnergy_capacity`: on a connected network, for disjoint nonempty `A`, `B`,
`cap(A, B)` is the least value of `D(f)` over the `f : V → ℝ` with `f = 1` on `A` and `f = 0` on
`B` (L, (14.11), reversible case of Theorem 14.2; proved here); and
`eq_hitBefore_of_dirichletEnergy_eq`: the only `f` attaining it is `h_{A,B}`.

- When `A = {a}` and `B = {z}` with `a ≠ z`, the admissible functions are those of Tau Ceti's
  Dirichlet principle `TauCeti.ElectricalNetwork.isLeast_dirichletEnergy`, whose least value is
  `1/R(a ↔ z)`, with `R` Tau Ceti's effective resistance; so `cap({a}, {z}) = 1/R(a ↔ z)`, that
  is, `c(a) · escapeProb {a} {z} a = 1/R(a ↔ z)`, the escape probability formula of
  ElectricalNetworksAndRandomWalks 3.1.
- *Monotonicity*: `cap(A, B) ≤ cap(A, B')` when `B ⊆ B'` and `A` is disjoint from `B'`, and
  likewise in the first argument (L, (14.2)), since the admissible set shrinks.
- *Rayleigh*: on a connected network, increasing conductances does not decrease the capacity of
  disjoint nonempty sets, since it does not decrease any Dirichlet energy.

Route: for admissible `f`, `g = f − h_{A,B}` vanishes on `A ∪ B`, where `h_{A,B}` is `1` on
`A` and `0` on `B`, and `h_{A,B}` is harmonic outside `A ∪ B`
(`TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`); so Tau Ceti's
`TauCeti.ElectricalNetwork.dirichletEnergy_eq_add_dirichletEnergy_sub` gives
`D(f) = D(h_{A,B}) + D(g) = cap(A, B) + D(g)` by 2.1. If `D(f) = cap(A, B)` then `D(g) = 0`, so
`g` is constant on the connected network
(`TauCeti.ElectricalNetwork.dirichletEnergy_eq_zero_iff_of_preconnected`), hence `0`.

*Needs:* §§1.1, 2.1; Tau Ceti
`TauCeti.ElectricalNetwork.dirichletEnergy_eq_add_dirichletEnergy_sub`,
`TauCeti.ElectricalNetwork.dirichletEnergy_eq_zero_iff_of_preconnected`,
`TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`,
`TauCeti.ElectricalNetwork.isLeast_dirichletEnergy`, `TauCeti.ElectricalNetwork.effResistance`.

**Checks.**
- On the triangle with `A = {0}`, `B = {2}`, `f = (1, 0, 0)` gives `D(f) = 3 > 11/4` and
  `f = (1, 1/4, 0)` gives `11/4`.
- On the two-well network of the Examples, `cap({0}, {4}) = 1/42`, the inverse of the series
  resistance `1 + 20 + 20 + 1`.
- With `A` and `B` both empty every constant has energy `0 = cap(∅, ∅)`, while `h_{∅,∅} = 0`: the
  minimizer is not unique, and the hypotheses exclude this case.

### 2.3 Thomson's principle for sets

Define `IsUnitFlowBetween A B θ` for `θ : V → V → ℝ`: `θ` is antisymmetric, vanishes where
`c(x, y) = 0`, has `Σ_y θ(x, y) = 0` at every `x ∉ A ∪ B`, and `Σ_{x ∈ A} Σ_y θ(x, y) = 1`. Prove
`isLeast_flowEnergy_capacity`: on a connected network, for disjoint nonempty `A`, `B`,
`1/cap(A, B)` is the least value of the flow energy `½ Σ_x Σ_y θ(x, y)²/c(x, y)` over the unit
flows from `A` to `B` (L, the reversible Thomson principle after (14.11), Theorem 14.3; proved
here); and
`eq_current_of_flowEnergy_eq_one_div_capacity`: the only minimizer is
`θ(x, y) = c(x, y) (h_{A,B}(x) − h_{A,B}(y)) / cap(A, B)`.

When `A = {a}`, `B = {z}` with `a ≠ z`, the unit flows are those of Tau Ceti's
`TauCeti.ElectricalNetwork.IsUnitFlow`, field by field, and Tau Ceti's Thomson principle
`TauCeti.ElectricalNetwork.isLeast_flowEnergy` gives the least energy `R(a ↔ z)`, the inverse of
`cap({a}, {z})` by the bullet of 2.2.

Route: the current `i = c (h x − h y)/cap` is a unit flow by the flux identity of 1.2 and the
harmonicity of `h` outside `A ∪ B` (`TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`),
and its energy
is `D(h)/cap² = 1/cap` by 2.1. For any unit flow `θ`, the difference `θ − i` has divergence `0`
outside `A ∪ B` and total divergence `0` over `A`. Its pairing with `i`,
`½ Σ_x Σ_y (θ − i)(x, y) (h x − h y)/cap = Σ_x h(x) Σ_y (θ − i)(x, y)/cap`, is `0`: the inner sum
vanishes outside `A ∪ B`, `h = 0` on `B`, `h = 1` on `A`, and the sum of the divergences over `A`
is `0`. So the energy of `θ` is `1/cap` plus the energy of `θ − i`, which is positive unless
`θ = i`.

*Needs:* §§1.2, 2.1, 2.2; Tau Ceti `TauCeti.ElectricalNetwork.flowEnergy`,
`TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`,
`TauCeti.ElectricalNetwork.IsUnitFlow`, `TauCeti.ElectricalNetwork.isLeast_flowEnergy`.

**Checks.**
- On the triangle with `A = {0}`, `B = {2}`, the current is `θ(0, 1) = 3/11`, `θ(0, 2) = 8/11`,
  `θ(1, 2) = 3/11`, with energy `9/121 + 32/121 + 3/121 = 4/11`.
- The flow `θ(0, 2) = 1` alone is a unit flow of energy `1/2 > 4/11`.

### Examples

The triangle of 1.1, the two-well network of the Layer 4 Examples, paths with sets at both ends,
and complete graphs with `A` and `B` of several vertices.

### Dependencies

§§2.1–2.3 use Layer 1, §2.2 uses §2.1 and §2.3 uses §§2.1–2.2; the rest is Tau Ceti's electrical
networks.

## Layer 3: the Green function and mean hitting times

### 3.1 The Green function through capacities

Define `dirichletGreen B`, the inverse of the Laplacian with the rows and columns of `B` deleted,
a matrix indexed by the states outside `B`. Prove `dirichletGreen_apply`: on a connected network,
for nonempty `B` and `x`, `y` outside `B`,
`g_B(x, y) = h_{{x},B}(y) / cap({x}, B)` (BEGK, Theorem 3.1, written for `1 − P` and the measure
`Q`; here the Laplacian is `c (1 − P)`; proved here).

- `g_B(x, y) c(y)` is the mean number of visits to `y` before `τ_B` from `x`, and `g_B` is
  symmetric.
- When `B = {z}` and `a ≠ z`, `g_B(·, a) = v` outside `z`, with `v` Tau Ceti's voltage
  `TauCeti.ElectricalNetwork.voltage` of the unit current from `a` to `z`, an entry of the
  inverse of Tau Ceti's grounded Laplacian, the same matrix as `g_{{z}}`; and
  `g_B(a, a) = R(a ↔ z)`.

Route: the column `u = h_{{x},B}` is `0` on `B`, harmonic outside `B ∪ {x}` and `1` at `x`, where
by 1.2 its Laplacian is `c(x) · escapeProb {x} B x = cap({x}, B)`. So the restricted Laplacian
sends `u` to `cap({x}, B)` times the indicator of `x`, and `u / cap({x}, B)` is the column of the
inverse at `x`; the inverse is symmetric because the Laplacian is
(`Matrix.transpose_nonsing_inv`), which gives the statement. The restricted Laplacian is
invertible on a connected network with `B` nonempty by the uniqueness in Tau Ceti's Dirichlet
problem `TauCeti.ElectricalNetwork.existsUnique_harmonic_extension`, and `cap({x}, B) > 0` by
2.1. The harmonicity of `u` is `TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`.
For the visits bullet, the number of visits to `y` before `τ_B` is at most `τ_B`, whose mean is
finite by `ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`, so its mean `n(x)` is a
real number; by the Markov property at time `1` it solves the equations
`n(x) = [x = y] + Σ_w P(x, w) n(w)` outside `B` with `n = 0` on `B`, and multiplied by `c(x)`
these say that the restricted Laplacian sends `n` to `c(y)` times the indicator of `y`.

*Needs:* §§1.1, 1.2, 2.1; Tau Ceti `ProbabilityTheory.Kernel.meanHittingTime`,
`ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`, `TauCeti.ElectricalNetwork.laplacian`,
`TauCeti.ElectricalNetwork.existsUnique_harmonic_extension`,
`TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`,
`TauCeti.ElectricalNetwork.voltage`, `TauCeti.ElectricalNetwork.effResistance`,
`MeasureTheory.Measure.markovChainLaw_map_prefix_shift_iterate_eq_compProd`; Mathlib
`Matrix.mul_nonsing_inv`, `Matrix.transpose_nonsing_inv`, `Matrix.submatrix`.

**Checks.**
- On the triangle with `B = {2}`, `g_B = (4/11, 1/11; 1/11, 3/11)`, and its first column is
  `h_{{0},{2}} / cap({0}, {2}) = (1, 1/4) · 4/11`; the voltage from `0` to `2` is
  `(4/11, 1/11, 0)` and `R(0 ↔ 2) = 4/11`.
- With `B` empty the Laplacian of a connected network is singular, its inverse is the junk
  matrix `0`, and `cap({x}, ∅) = 0`, so both sides are the junk value `0`.

### 3.2 The mean hitting time formula

Prove `meanHittingTime_equilibriumMeasure`: on a connected network, for disjoint nonempty `A`,
`B`, `E_{ν_{A,B}} τ_B = Σ_y c(y) h_{A,B}(y) / cap(A, B)` (proved here; the point case is BEGK,
(3.26)).

- For `A = {x}` with `x ∉ B`, `ν_{A,B}` is the point mass at `x` and
  `E_x τ_B = Σ_y c(y) h_{{x},B}(y) / cap({x}, B)` (BEGK, (3.26)).
- For `A = {a}`, `B = {z}` with `a ≠ z`, `h_{{a},{z}} / cap({a}, {z})` is the voltage `v` of
  the unit current from `a` to `z` by 3.1 and its bullet, and the formula is
  `meanHittingTime_walk_eq_sum` of HittingAndCoverTimes 1.4, `E_a τ_z = Σ_x c(x) v(x)`.
- If `A ∪ B` is every state, `E_{ν_{A,B}} τ_B = c(A) / cap(A, B)`.

Route: by Tau Ceti's `ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`,
`u(y) = E_y τ_B` is finite, `0` on `B`, and solves
`Σ_w c(y, w) (u y − u w) = c(y)` for `y ∉ B`. By 1.2 and Tau Ceti's harmonicity of hitting
probabilities, `h = h_{A,B}` is `0` on `B`, harmonic outside `A ∪ B`, and has
`Σ_w c(y, w) (h y − h w) = c(y) · escapeProb A B y` on `A`. Green's identity for the symmetric
Laplacian, `Σ_y h(y) (L u)(y) = Σ_y u(y) (L h)(y)` with both sides summed over the states outside
`B` where `h` and `u` vanish on `B`, gives
`Σ_{y ∉ B} c(y) h(y) = Σ_{y ∈ A} c(y) escapeProb A B y · u(y)`. Divide by `cap(A, B) > 0` (2.1); the
right side is `E_{ν_{A,B}} τ_B` by the mixture form of the path law (Tau Ceti
`MeasureTheory.Measure.markovChainLaw_eq_comp`), and `h = 0` on `B`.

*Needs:* §§1.1, 1.2, 2.1, 3.1; HittingAndCoverTimes §1.4; Tau Ceti
`ProbabilityTheory.Kernel.meanHittingTime`,
`ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`,
`MeasureTheory.Measure.markovChainLaw_eq_comp`,
`TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero`; Mathlib
`MeasureTheory.lintegral_sum_measure`, `MeasureTheory.lintegral_smul_measure`,
`MeasureTheory.Measure.comp_eq_sum_of_countable`.

**Checks.**
- On the triangle, `E_0 τ_2 = (3 + 4 · 1/4) / (11/4) = 16/11`, and with `A = {2}`, `B = {0}`,
  `E_2 τ_0 = (4 · 3/4 + 6) / (11/4) = 36/11`; the commute time `16/11 + 36/11 = 52/11` is
  `c_G R(0 ↔ 2) = 13 · 4/11`, the identity of ElectricalNetworksAndRandomWalks 3.2.
- On the triangle with `A = {0, 1}`, `B = {2}`, the formula gives `7/5`, and indeed
  `2/5 · 16/11 + 3/5 · 15/11 = 7/5`.
- With `A = {0}`, `B = {1, 2}` on the triangle, `A ∪ B` is every state and `E_0 τ_B = 1 = 3/3`.
- On the two-well network, `E_0 τ_4 = (121/10) / (1/42) = 2541/5`.

### 3.3 The renewal bound

Prove `hitBefore_le_capacity_div`: on a connected network, for finsets `A`, `B` with `B`
nonempty and `y ∉ A ∪ B`, `h_{A,B}(y) ≤ cap({y}, A) / cap({y}, B)` (the renewal argument of
BEGK, Corollary 2.3 at `u = 0`, there for a single state in place of `A`, as used in the proof of
Lemma 2.5, (2.14); proved here).

Route: on the event `τ_A < τ_B`, either `A` is entered before the first return to `y`, or the
walk returns to `y` first and then, by the strong Markov property at the return time (Tau Ceti
`MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate`), starts afresh.
With `p = P_y(τ_A < τ_y⁺)` and `q = P_y(τ_B < τ_y⁺)`, the probability `x = h_{A,B}(y)` satisfies
`x ≤ p + (1 − q) x`, the return being impossible on the event `τ_B < τ_y⁺`; so `q x ≤ p`, and
`q > 0` because `cap({y}, B) > 0` by 2.1. Multiply numerator and denominator by `c(y)`; with
`A` empty, `p = 0`.

*Needs:* §§1.1, 2.1; Tau Ceti
`MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate`.

**Checks.**
- On the two-well network, `h_{{4},{0}}(1) = 1/42 ≤ cap({1}, {4}) / cap({1}, {0}) = (1/41) / 1`.
- `A` may meet `B`, or be empty: then `h_{A,B}(y) = h_{A ∖ B,B}(y)`, and with `A` empty both
  sides are `0`.
- `B` nonempty is needed for the content: with `B` empty, `cap({y}, B) = 0` and the right side is
  the junk value `0`, while `h_{A,∅}(y) = 1` for nonempty `A`.

### Examples

Birth–death chains, where the capacity between two states is the inverse of the series resistance
between them and the mean hitting time of a state is a double sum; the triangle; star graphs with
a heavy centre.

### Dependencies

§§3.1–3.3 use §§1.1 and 2.1, §§3.1–3.2 also §1.2, and §3.2 uses §3.1; §3.2 uses
HittingAndCoverTimes §1.4; Tau Ceti supplies mean hitting times and their linear system, the
Laplacian, the Dirichlet problem, `MeasureTheory.Measure.markovChainLaw_eq_comp` and the strong
Markov property.

## Layer 4: metastable points, exit times and the principal Dirichlet eigenvalue

### 4.1 Metastable points

Define `IsMetastableSet M ε a b` for a finset `M` and reals `ε`, `a`, `b`: `a > 0`, `b > 0`,
`b ≤ 1`, `1/a ≤ ε b`, `P_z(τ_M < τ_z⁺) ≥ b` for every `z ∉ M`, and `P_x(τ_y < τ_x⁺) ≤ 1/a` for
distinct `x`, `y` in `M`. This is BEGK, Definition 1.1, for one chain: there `a`, `b` and `ε`
depend on a parameter `N` and `ε_N → 0`, and a family of networks is metastable when each member
satisfies the definition with constants whose ratio tends to `0`. BEGK ask for (1.2) at every
`z`, with hitting times counted from step one; at `z ∈ M` the probability in (1.2) is `1`, so
their condition at the states of `M` is exactly `b ≤ 1`, which is a field here.

Prove `meanHittingTime_le_card_div`: on a connected network, if `b > 0` and
`P_z(τ_M < τ_z⁺) ≥ b` for every `z ∉ M`, then `E_z τ_M ≤ |V ∖ M| / b` for every state `z`
(proved here, after BEGK, Corollary 3.4). Every
`IsMetastableSet M ε a b` satisfies these hypotheses, by its fields `b_pos` and `recurrence`; its
other fields are not needed. BEGK, Corollary 3.4, (3.20), states `3|Γ_N|/b_N` for metastable
points, with `Γ_N` the state space and the hitting time counted from step one. For `z ∉ M` the two
hitting times agree and the bound here is at most a third of that one; for `z ∈ M` the time here
is `0`, while BEGK's is a return time to `M`, which this statement does not bound.

Route: for `z ∉ M`, by `ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`,
`u = E_· τ_M` vanishes on `M` and the
restricted Laplacian sends it to the weights outside `M`, so
`E_z τ_M = Σ_{y ∉ M} g_M(z, y) c(y)`. By the symmetry of `g_M` and 3.1,
`g_M(z, y) = g_M(y, z) = h_{{y},M}(z) / cap({y}, M)`, and `cap({y}, M) = c(y) P_y(τ_M < τ_y⁺)`.
So `E_z τ_M = Σ_{y ∉ M} h_{{y},M}(z) / P_y(τ_M < τ_y⁺) ≤ Σ_{y ∉ M} 1/b`. For `z ∈ M` both sides
are nonnegative and the left is `0`. If `M` is empty the hypothesis fails at `z`, since
`P_z(τ_∅ < τ_z⁺) = 0 < b`.

*Needs:* §§1.1, 2.1, 3.1; Tau Ceti `ProbabilityTheory.Kernel.meanHittingTime`,
`ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`.

**Checks.**
- On the two-well network, `M = {0, 4}` is metastable with `b = 20/21` (the least of `40/41`,
  `20/21`, `40/41`), `1/a = 1/462` and `ε = 1/440`. The mean hitting times of `M` are
  `(0, 11/10, 21/10, 11/10, 0)`, below `3 · 21/20 = 63/20`.
- The constants `ε` and `a` play no part in the bound; the rareness of transitions between
  metastable points enters 4.2 through the capacities.
- The field `b ≤ 1` is needed for the definition to say anything. On the loopless complete graph
  on `n ≥ 3` vertices with unit conductances, `P_x(τ_y < τ_x⁺) = n/(2(n − 1))` for `x ≠ y`, by
  first-step symmetry, so no two states are rarely connected. Without `b ≤ 1`, `M = V` with
  `a = 1` and `ε = 1/b` would meet every other condition for every `b > 0` (the recurrence
  condition is empty and every escape probability is at most `1`), with `ε` as small as wanted.
  With it, `M = V` forces `1/a ≥ n/(2(n − 1))` and `ε ≥ 1/(a b) ≥ 1/2`.
- `b > 0` is needed: on two states joined by a unit edge, with `M` one of them, `b = 0` satisfies
  the escape condition, `E_z τ_M = 1` from the other state, and the right side is the junk value
  `1/0 = 0`.

### 4.2 Sharp bounds on mean exit times

Prove, on a connected network with `B` nonempty and `x ∉ B`:

- `le_capacity_mul_meanHittingTime`: if `U` is disjoint from `B`, contains `x`, `δ ≥ 0`, and
  `cap({y}, B) ≤ δ cap({y}, {x})` for every `y ∈ U` other than `x`, then
  `(1 − δ) Σ_{y ∈ U} c(y) ≤ cap({x}, B) E_x τ_B`;
- `capacity_mul_meanHittingTime_le`: if `W` is disjoint from `B`, does not contain `x`, and
  `cap({y}, {x}) ≤ δ cap({y}, B)` for every `y ∈ W`, then
  `cap({x}, B) E_x τ_B ≤ Σ_{y ∉ B ∪ W} c(y) + δ Σ_{y ∈ W} c(y)`.

Both are stated in `[0, ∞]` and proved here. They are conditional estimates: each takes its
ratio of capacities `δ` as a hypothesis, and nothing here derives such ratios from
metastability. They are the two estimates used in the proof of BEGK, Theorem 3.5, there with `U`
the valley of `x` and `W` the valleys of the other metastable points; the source bounds the part
on `W` case by case, in its cases (i)–(iv) before (3.41), rather than by one ratio `δ`. The lower
bound is `(1 − δ) c(U)` and, for `U` disjoint from `W`, the upper bound is `c(U) + δ c(W)` plus
the weight of the states outside `U ∪ W ∪ B`. Metastability alone does not make these errors
`O(ε)` relative to `c(U)`: the error of BEGK, (3.25), carries the factor
`R_x |M_N| |Γ_N| / (b_N a_N)`, which grows with the state space, and the last Check below has a
relative error of order `1/n` with `ε = 1/n²`.

Route: by the point bullet of 3.2, `cap({x}, B) E_x τ_B = Σ_y c(y) h_{{x},B}(y)`. Lower bound:
drop the states outside `U`; at `y = x` the potential is `1 ≥ 1 − δ`; at `y ∈ U ∖ {x}`, by 1.2 and
3.3 with the roles of the sets exchanged,
`h_{{x},B}(y) = 1 − h_{B,{x}}(y) ≥ 1 − cap({y}, B)/cap({y}, {x}) ≥ 1 − δ`. Upper bound: `h ≤ 1`
outside `B ∪ W`, `h = 0` on `B`, and on `W`, by 3.3,
`h_{{x},B}(y) ≤ cap({y}, {x}) / cap({y}, B) ≤ δ`.

*Needs:* §§1.2, 3.2, 3.3.

**Checks.**
- On the two-well network with `x = 0`, `B = {4}`, `U = {0, 1}`, `W = {3}`: `δ = 1/41` serves in
  both bounds (`cap({1}, {4}) = cap({3}, {0}) = 1/41`, `cap({1}, {0}) = cap({3}, {4}) = 1`), and
  `482/41 ≤ cap({0}, {4}) E_0 τ_4 = 121/10 ≤ 2496/205`.
- `δ ≥ 0` is needed in the lower bound: on two states joined by a unit edge, with `U = {x}`,
  `cap({x}, B) E_x τ_B = 1 · 1 = 1 = c(x)`, so `(1 − δ) c(x) ≤ 1` fails for every `δ < 0`, while
  the capacity condition is empty.
- With `U = {x}` and `δ = 0` the lower bound is `c(x) ≤ cap({x}, B) E_x τ_B`, the bound from the
  first visit alone.
- The errors are not `O(ε)`: for even `n ≥ 4`, take the path `0, 1, …, n` with unit edges and
  loops making the weights `c(0) = n²`, `c(n) = n⁴`, `c(i) = 3` for `1 ≤ i ≤ n/2` and `c(i) = 2`
  for `n/2 < i < n`. Then `M = {0, n}` is metastable with `a = n³`, `b = 1/n`, `ε = 1/n²`: the
  escape probability from an inner state `i` is `(1/i + 1/(n − i))/c(i) ≥ 4/(3n)`, and from `0`
  and `n` it is `1/n³` and `1/n⁵`. For `x = 0` and `B = {n}`, `h_{{0},{n}}(i) = 1 − i/n`, and
  `cap({0}, {n}) E_0 τ_n = Σ_i c(i) (1 − i/n)` is smaller by `n/8 + 5/4` than the weight
  `n² + 3n/2` of the states `i ≤ n/2`; at `n = 10` these are `225/2` and `115`.

### 4.3 The principal Dirichlet eigenvalue

Define `dirichletEigenvalue B`, written `λ_B`, as the infimum of `D(f)` over the `f` vanishing on
`B` with `Σ_x c(x) f(x)² = 1`. Prove `isLeast_dirichletEigenvalue`: if some state lies outside
`B` and every state outside `B` has positive weight, `λ_B` is the least real `λ` for which some
nonzero `f` vanishing on `B` satisfies `Σ_y c(x, y) (f x − f y) = λ c(x) f(x)` at every `x ∉ B`
(proved here). For the walk, `λ_B` is the least eigenvalue of `1 − P` restricted to the states
outside `B`.

Route: the constraint set is a compact ellipsoid in the coordinates outside `B` (positive
weights), nonempty since a state lies outside `B`, and `D` is continuous, so the infimum is
attained (`IsCompact.exists_isMinOn`). At a minimizer the first variation in a direction `g`
vanishing on `B` gives the eigenvalue equation with `λ = λ_B` (Lagrange multiplier, computed by
hand from `D(f + t g)` and the constraint). Conversely, for any eigenpair,
`D(f) = Σ_{x ∉ B} f(x) Σ_y c(x, y)(f x − f y) = λ Σ_x c(x) f(x)²`, so `λ ≥ λ_B` after
normalizing.

*Needs:* Tau Ceti `TauCeti.ElectricalNetwork.dirichletEnergy`; Mathlib
`IsCompact.exists_isMinOn`.

**Checks.**
- On the triangle with `B = {2}`, the restricted problem is `(3, −1; −1, 4) f = λ diag(3, 4) f`,
  so `12 (1 − λ)² = 1` and `λ_B = 1 − 1/(2√3)`.
- With `B` empty, `λ_B = 0` with the constant eigenfunction.
- With `B` every state the constraint set and the eigenvalue set are empty, and `λ_B` is the junk
  value `0`; the hypothesis that some state lies outside `B` excludes this.

### 4.4 Eigenvalues and mean exit times

Prove `dirichletEigenvalue_bounds`: on a connected network, for nonempty `B` and `x ∉ B`,
`1 ≤ λ_B · max_y E_y τ_B` and `λ_B Σ_y c(y) h_{{x},B}(y)² ≤ cap({x}, B)` (proved here, the
first after BEGK, Lemma 4.2).

- With 3.2, `λ_B E_x τ_B ≤ Σ_y c(y) h_{{x},B}(y) / Σ_y c(y) h_{{x},B}(y)²`, so that
  `E_x τ_B / max_y E_y τ_B ≤ λ_B E_x τ_B ≤ Σ c h / Σ c h²`. When `x` attains the maximum the
  lower end is `1`, and the upper end exceeds `1` by `Σ c h (1 − h) / Σ c h²`, with
  `h = h_{{x},B}`.

Route: the first inequality is BEGK, Lemma 4.2, (4.9): let `f` be an eigenfunction of 4.3 for
`λ_B`, which may be taken nonnegative by the minimizing property (`D(|f|) ≤ D(f)`), and let
`u(y) = E_y τ_B`, which satisfies `L u = c` outside `B`
(`ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`). Then
`Σ_x c(x) f(x) = Σ_x f(x) (L u)(x) = Σ_x u(x) (L f)(x) = λ_B Σ_x c(x) u(x) f(x) ≤
λ_B max u · Σ_x c(x) f(x)`, and `Σ c f > 0`. The second inequality is the Rayleigh quotient of
`h_{{x},B}`, which vanishes on `B`, with `D(h_{{x},B}) = cap({x}, B)` by 2.1.

*Needs:* §§1.1, 2.1, 3.2, 4.3; Tau Ceti `ProbabilityTheory.Kernel.meanHittingTime`,
`ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`.

**Checks.**
- On the triangle with `B = {2}`: `max_y E_y τ_2 = 16/11`, `Σ c h_{{0},{2}}² = 13/4` and
  `cap({0}, {2}) = 11/4`, so `11/16 ≤ λ_B ≤ 11/13`, and `λ_B = 1 − 1/(2√3)` lies between them.
- Equality in both: on the two-well network with `B = {1, 2, 3, 4}`, `λ_B = 1/11`,
  `E_0 τ_B = 11`, `Σ c h² = 11` and `cap({0}, B) = 1`.

### 4.5 A Poincaré inequality from hitting times

Prove `sum_weight_mul_sq_le_meanHittingTime_mul`: on a connected network, for every state `z` and
every `f : V → ℝ`, with `m = Σ_x c(x) f(x) / c_G`,
`Σ_x c(x) (f(x) − m)² ≤ (max_y E_y τ_z) · D(f)` (proved here).

Write `π` for the stationary law `π(x) = c(x)/c_G` and `γ` for the spectral gap of `N.walk` for
`π`, Tau Ceti's `ProbabilityTheory.Kernel.spectralGap`: the infimum of
`dirichletForm κ π f / Var_π f` over the `f` with `Var_π f ≠ 0`, and `0` when there is none. On a
connected network with two or more states, `dirichletForm κ π f = D(f)/c_G` and
`Var_π f = Σ_x c(x)(f(x) − m)²/c_G`. Prove (proved here):

- `one_le_spectralGap_mul_iSup_meanHittingTime`: on a connected network with at least two states,
  `1 ≤ γ · max_y E_y τ_z` for every state `z`, that is, `γ ≥ 1 / max_y E_y τ_z`;
- `spectralGap_mul_le_dirichletEigenvalue`: on a connected network, `γ π(B) ≤ λ_B` for every set
  `B` other than the whole state space, that is, `γ ≤ λ_B / π(B)` when `B` is also nonempty.

Route: since the left side of the Poincaré inequality is the least of `Σ_x c(x)(f(x) − t)²` over
`t`, it is at most `Σ_x c(x) g(x)²` with `g = f − f(z)`, which vanishes at `z`. By the definition
of `λ_{{z}}` in 4.3, `λ_{{z}} Σ_x c(x) g(x)² ≤ D(g)`, and `D(g) = D(f)`. By the first inequality
of 4.4 with `B = {z}`, `λ_{{z}} > 0` and `1/λ_{{z}} ≤ max_y E_y τ_z`. With one state both sides
are `0`.

For the lower bound on `γ`, every weight is positive, so `T = max_y E_y τ_z` is finite
(`ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`) and at least `1`, and the indicator
of `{z}` has nonzero variance. For every `f` with `Var_π f ≠ 0` the Poincaré inequality, divided
by `c_G`, gives `Var_π f ≤ T · dirichletForm κ π f`, so every quotient is at least `1/T`, and
`ProbabilityTheory.Kernel.le_spectralGap` gives `γ ≥ 1/T`. For the upper bound, if `B` is empty
then `π(B) = 0` and `λ_B ≥ 0`, an infimum of energies or the junk value `0`. Otherwise there are
two or more states and every weight is positive. Let `g` vanish on `B` with `Σ_x c(x) g(x)² = 1`;
such `g` exist, a multiple of the indicator of a state outside `B`. By Cauchy–Schwarz over the
states outside `B`, `(Σ_x c(x) g(x))² ≤ c(V ∖ B)`, so
`c_G Var_π g = 1 − (Σ_x c(x) g(x))²/c_G ≥ π(B) > 0`, and
`ProbabilityTheory.Kernel.spectralGap_le_dirichletForm_div_variance` gives
`γ ≤ D(g)/(c_G Var_π g) ≤ D(g)/π(B)`. Taking the infimum over `g` gives `γ π(B) ≤ λ_B`.

*Needs:* §§4.3, 4.4; Tau Ceti `ProbabilityTheory.Kernel.meanHittingTime`,
`ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff`,
`TauCeti.ElectricalNetwork.stationaryMeasure`,
`TauCeti.ElectricalNetwork.stationaryMeasure_singleton`, `ProbabilityTheory.Kernel.dirichletForm`,
`ProbabilityTheory.Kernel.spectralGap`, `ProbabilityTheory.Kernel.le_spectralGap`,
`ProbabilityTheory.Kernel.spectralGap_le_dirichletForm_div_variance`, `TauCeti.variance_fintype`;
Mathlib `ProbabilityTheory.variance`, `le_csInf`.

**Checks.**
- On the triangle with `z = 2` and `f = (1, 0, 0)`: the left side is `30/13`, `D(f) = 3` and
  `max_y E_y τ_2 = 16/11`, so the bound is `48/11`.
- On the triangle `γ = (17 − √3)/12`, the least nonzero root of `72 g² − 204 g + 143`: it is at
  least `11/16 = 1/max_y E_y τ_2`, and with `B = {2}`, `π(B) = 6/13`,
  `γ π(B) = (17 − √3)/26 ≤ λ_B = 1 − 1/(2√3)`.
- On the two-well network `max_y E_y τ_4 = E_0 τ_4 = 2541/5`, the spectral gap of the walk lies
  in `[0.0030, 0.0031]`, above `5/2541`, and `λ_{{4}}/π(4)` lies in `[0.0032, 0.0033]`.
- Two states are needed in the lower bound: with one state `π` is a point mass or `0`, every
  variance is `0`, `γ` is the junk value `0` and `E_z τ_z = 0`, so the product is `0 < 1`.
- Connectivity is needed in the upper bound: on three states with `c(0, 1) = 1` and the state `2`
  isolated, `π = (1/2, 1/2, 0)`, `γ = 2`, and for `B = {0, 1}` no `g` vanishing on `B` has
  `Σ_x c(x) g(x)² = 1`, so `λ_B` is the junk value `0` while `γ π(B) = 2`.

### Examples

The two-well network on `0, 1, 2, 3, 4` with `c(0, 1) = c(3, 4) = 1`,
`c(1, 2) = c(2, 3) = 1/20`, loops `c(0, 0) = 10` and `c(4, 4) = 20`, weights
`11, 21/20, 1/10, 21/20, 21` and `c_G = 171/5`: the wells are `0` and `4`, the saddle is `2`, and
`h_{{0},{4}} = (1, 41/42, 1/2, 1/42, 0)`. The family with `c(1, 2) = c(2, 3) = e` in place of
`1/20`, as `e → 0`: `M = {0, 4}` stays metastable with `ε → 0`, the bounds of 4.2 hold with
`δ → 0`, and for `x = 0`, `B = {4}` both ends of the bullet of 4.4 tend to `1`. Metropolis chains
of an energy landscape.

### Dependencies

§§4.1, 4.2 and 4.4 use Layers 1 to 3 (§4.1 through §§1.1, 2.1 and 3.1, §4.2 through §§1.2, 3.2
and 3.3, §4.4 through §§1.1, 2.1 and 3.2); §4.3 uses only Tau Ceti's Dirichlet energy; §4.4 uses
§4.3 and §4.5 uses §§4.3–4.4; §§4.1, 4.4 and 4.5 use Tau Ceti's mean hitting times and their
linear system, and §4.5 its stationary law and spectral gap.

## Scope and ownership

This roadmap owns, for reversible chains on finite state spaces given as random walks of
networks: equilibrium potentials, escape probabilities, capacities and equilibrium measures
between sets; capacity as energy, Dirichlet's and Thomson's principles between sets; the Green
function of the Dirichlet problem through capacities; the mean hitting time formula from the
equilibrium measure; the renewal bound; metastable points and the bound on their hitting times;
the two-sided bounds on mean exit times; the principal Dirichlet eigenvalue with its bounds by
mean hitting times and capacities; and the Poincaré inequality by hitting times with the bounds
it and `λ_B` give on the spectral gap.

Already in the libraries and therefore not targets: Mathlib's hitting times of processes,
matrices and their inverses, compactness and variance; Tau Ceti's path law with its Markov and
strong Markov properties, its mixture form, the first-step identity for entering one set before
another, mean hitting times with their linear system
(`TauCeti/Probability/MarkovChain/MeanHittingTime/`), the Dirichlet form and the spectral gap of a
kernel (`TauCeti/Probability/MarkovChain/DirichletForm.lean`), and its Green function for a chain
without killing (`TauCeti/Probability/MarkovChain/Visits.lean`), which counts visits and has no
boundary set; and
Tau Ceti's electrical networks (`TauCeti/Combinatorics/ElectricalNetwork/`): networks, the walk,
the hitting probability `P_x(τ_A < τ_B)` between sets with its boundary values and harmonicity,
the Dirichlet problem, the stationary law of the walk, the Laplacian, voltages, effective
resistance, the two energies, the
energy decomposition for functions harmonic outside a set, Dirichlet's and Thomson's principles
between two vertices and Rayleigh's law.

Left to other roadmaps:

- ElectricalNetworksAndRandomWalks is the roadmap of networks and their walks, whose objects and
  two-vertex principles are those of Tau Ceti's electrical networks, used here from Tau Ceti. Its
  escape probability between two vertices (its 3.1) and its commute time identity (its 3.2) are
  its own; this roadmap does not use them, and they appear only as the reading of the bullet of
  2.2 and in a Check of 3.2. Effective resistance between sets is outside its scope and is
  `1/cap` here.
- HittingAndCoverTimes owns mean hitting times, their first-step equations and the hitting time
  identity on networks for a single target; its mean hitting times and their linear system are
  those of Tau Ceti used here, and 3.2 for `A = {a}`, `B = {z}` is its 1.4. Hitting times of sets
  in terms of resistance between sets are outside its scope and are 3.2 here.
- MarkovChainMixing owns the Dirichlet form, the spectral gap and the Poincaré inequality with the
  constant `γ`; its Dirichlet form and spectral gap are those of Tau Ceti used here, and 4.5
  bounds `γ` by hitting times and by `λ_B`, which that roadmap leaves out.
  LogSobolevForMarkovChains and ComparisonOfMarkovChains own other functional inequalities and
  comparisons of gaps; nothing here compares two chains.
- MarkovChainsAndRenewal owns first entrance and return times and the qualitative theory;
  ContinuousTimeMarkovChains owns continuous-time chains, used here only in the Conventions.
- SimulatedAnnealing owns cooling schedules and excludes Hajek's theorem; nothing here varies a
  temperature in time. LargeDeviations lists Freidlin–Wentzell theory beyond its scope; Arrhenius
  and Eyring–Kramers asymptotics are not treated here.

Related Lean developments, credited and not suppliers; neither is a dependency of Tau Ceti, so
the results below that the routes need are stated here as targets, in this roadmap's shape, with
probabilistic definitions over the reals.

- google-deepmind/formal-papers (PaperLib) proves, for its own conductance networks and with the
  effective conductance defined as an infimum of energies, that the potential `P_x(τ_A < τ_B)`
  attains that infimum for disjoint sets
  (`ProbabilityTheory.effectiveConductance_eq_networkEnergy_exitProb`), which is the content of
  2.2; that for a single state `a` the effective conductance is `c(a) P_a(τ_B < τ_a⁺)`
  (`ProbabilityTheory.effectiveConductance_singleton_eq_mul_escape`), which with the previous
  result is 2.1 for `A = {a}`; and, for a killed Green function counting visits,
  `ProbabilityTheory.Kernel.killedGreen_eq_hitBefore_mul_self` and
  `ProbabilityTheory.Kernel.killedGreenENNReal_self_eq_inv_lt`, which together are 3.1 in the
  form of its visits bullet. It also proves the asymptotic exponentiality of metastable exit
  times (`ProbabilityTheory.Kernel.isMetastableSeq_of_return_or_hit_tail`), which is not
  treated here.
- The repository joshlf/pnp proves, for kernels with rational entries, with the equilibrium
  potential and the mean hitting times defined as solutions of linear systems and the capacity
  as a boundary sum, the identity of the capacity with the energy of the potential
  (`PNP.BEGKPotentialCapacityAndHittingCore.dirichletForm_eq_boundaryCapacity`, the algebraic
  content of 2.1), the Dirichlet principle between sets
  (`PNP.BEGKPotentialCapacityAndHittingCore.dirichlet_variational_principle`, of 2.2), the
  Thomson principle (`PNP.BEGKPotentialCapacityAndHittingCore.thomson_lower_bound` and
  `PNP.BEGKPotentialCapacityAndHittingCore.thomson_variational_duality`, of 2.3), and the mean
  hitting time identity from the unnormalized equilibrium measure on a set
  (`PNP.BEGKPotentialCapacityAndHittingCore.begk_equilibrium_measure_hitting_identity`, the
  algebraic content of 3.2) with its point case
  (`PNP.BEGKPotentialCapacityAndHittingCore.begk_mean_hitting_time_identity`).

The renewal bound 3.3 and the theorems of Layer 4 are not proved in either development.

Not treated here: the derivation of the capacity ratios that 4.2 takes as hypotheses from
metastability, and with it the mean exit times of BEGK, Theorem 1.3 (i); the low-lying
eigenvalues and eigenvectors of `1 − P`, BEGK, Theorem 1.3 (ii)–(iii) and Theorem 5.1, with their
Laplace-transform estimates; asymptotic exponentiality of metastable exit times, Theorem 1.3
(iv); the
Berman–Konsowa principle; Dirichlet and Thomson principles for non-reversible chains (Gaudillière
and Landim, Slowik); countable state spaces; diffusions; and Metropolis asymptotics in the
temperature.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Probability/Process/HittingTime.lean`: `MeasureTheory.hittingAfter u s n`, the first
  time `≥ n` at which `u` is in `s`, in `WithTop ι`, and `⊤` if there is none.
- `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`: `Matrix.mul_nonsing_inv`,
  `Matrix.nonsing_inv_apply_not_isUnit`, `Matrix.transpose_nonsing_inv`; `Matrix.submatrix`.
- `Mathlib/Topology/Order/Compact.lean`: `IsCompact.exists_isMinOn`.
- `Mathlib/MeasureTheory/Integral/Lebesgue/Basic.lean`: `MeasureTheory.lintegral_sum_measure`,
  `MeasureTheory.lintegral_smul_measure`.
- `Mathlib/Probability/Kernel/Composition/MeasureComp.lean`:
  `MeasureTheory.Measure.comp_eq_sum_of_countable` (a measure composed with a kernel on a
  countable space is the sum of the kernel's rows weighted by the masses of the measure).
- `Mathlib/Probability/Moments/Variance.lean`: `ProbabilityTheory.variance`.
- `Mathlib/Order/ConditionallyCompleteLattice/Basic.lean`: `le_csInf`.

### From Tau Ceti

- `TauCeti/Probability/Process/MarkovChain.lean`: `TauCeti.Probability.markovChainLaw ν κ`, the
  path law on `ℕ → α` with initial measure `ν` and Markov kernel `κ`, and
  `MeasureTheory.Measure.markovChainLaw_eq_comp` (the path law is the mixture over `ν` of the path
  laws started at fixed states).
- `TauCeti/Probability/MarkovChain/MarkovProperty.lean`:
  `MeasureTheory.Measure.markovChainLaw_map_prefix_shift_iterate_eq_compProd` (the Markov
  property at a fixed time `n`, for a finite initial measure).
- `TauCeti/Probability/MarkovChain/StrongMarkov/Basic.lean`:
  `MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate` (the strong
  Markov property at a stopping time of the natural filtration).
- `TauCeti/Probability/MarkovChain/HitBefore.lean`:
  `TauCeti.Probability.markovChainLaw_dirac_hittingAfter_one_lt` (from any `x`, the probability
  that after time `1` the walk enters `A` before `B` is the one-step average of
  `P_y(τ_A < τ_B)`), used in 1.1.
- `TauCeti/Probability/MarkovChain/MeanHittingTime/Basic.lean`:
  `ProbabilityTheory.Kernel.meanHittingTime κ ν A`, the lower integral of the first entrance time
  `τ_A` under the path law with initial measure `ν`, in `[0, ∞]`; used in the statements of 3.2,
  4.1, 4.2, 4.4 and 4.5.
- `TauCeti/Probability/MarkovChain/MeanHittingTime/LinearSystem.lean`:
  `ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff` (on a finite state space, if `A`
  is reached with positive probability from every state, the mean hitting times of `A` are finite
  and are the unique real solution of `h = 0` on `A`, `h(x) = 1 + Σ_y P(x, y) h(y)` off `A`).
  Used in 1.2, 3.1, 3.2, 4.1, 4.4 and 4.5.
- `TauCeti/Probability/MarkovChain/DirichletForm.lean`: `ProbabilityTheory.Kernel.dirichletForm`,
  `ProbabilityTheory.Kernel.spectralGap`, `ProbabilityTheory.Kernel.le_spectralGap` (a lower bound
  of every quotient bounds `γ` below when some `f` has nonzero variance) and
  `ProbabilityTheory.Kernel.spectralGap_le_dirichletForm_div_variance`; used in 4.5.
- `TauCeti/Probability/Moments/Variance.lean`: `TauCeti.variance_fintype` (the variance on a
  finite space as a finite sum), used in 4.5.
- `TauCeti/Combinatorics/ElectricalNetwork/Basic.lean`: the structure
  `TauCeti.ElectricalNetwork` (a symmetric nonnegative conductance `cond`), and
  `TauCeti.ElectricalNetwork.weight`, `TauCeti.ElectricalNetwork.totalWeight` and
  `TauCeti.ElectricalNetwork.graph` (distinct vertices of positive conductance are adjacent).
- `TauCeti/Combinatorics/ElectricalNetwork/RandomWalk.lean`: `TauCeti.ElectricalNetwork.walk`,
  the Markov kernel stepping from `x` to `y` with probability `c(x, y)/c(x)` and staying put at a
  vertex of weight `0`, with its `IsMarkovKernel` instance; and
  `TauCeti.ElectricalNetwork.stationaryMeasure`, the measure with mass `c(x)/c_G` at `x`, with
  `TauCeti.ElectricalNetwork.stationaryMeasure_singleton`, used in 4.5.
- `TauCeti/Combinatorics/ElectricalNetwork/DirichletProblem.lean`:
  `TauCeti.ElectricalNetwork.existsUnique_harmonic_extension` (if every vertex reaches `B`,
  boundary values on `B` extend uniquely to a function harmonic outside `B`). Used in 3.1.
- `TauCeti/Combinatorics/ElectricalNetwork/HitBefore.lean`: `TauCeti.ElectricalNetwork.hitBefore`,
  the probability `P_x(τ_A < τ_B)` for sets `A`, `B`, with
  `TauCeti.ElectricalNetwork.hitBefore_eq_one_of_mem_of_notMem` (the value `1` on `A ∖ B`) and
  `TauCeti.ElectricalNetwork.sum_cond_mul_hitBefore_sub_eq_zero` (harmonicity outside `A ∪ B`,
  with no connectivity). Used in 1.2, 2.1, 2.2, 2.3, 3.1 and 3.2.
- `TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.lean`:
  `TauCeti.ElectricalNetwork.laplacian`, the matrix `diag(c(x)) − (c(x, y))`;
  `TauCeti.ElectricalNetwork.voltage` and `TauCeti.ElectricalNetwork.effResistance`, cited in the
  bullets of 2.2, 2.3, 3.1 and 3.2.
- `TauCeti/Combinatorics/ElectricalNetwork/Energy.lean`:
  `TauCeti.ElectricalNetwork.dirichletEnergy`,
  `D(f) = (Σ_x Σ_y c(x, y) (f x − f y)²)/2`;
  `TauCeti.ElectricalNetwork.dirichletEnergy_eq_add_dirichletEnergy_sub` (for `u` harmonic outside
  a set and `f = u` on it, `D(f) = D(u) + D(f − u)`, with no connectivity) and
  `TauCeti.ElectricalNetwork.dirichletEnergy_eq_zero_iff_of_preconnected`, used in 2.2; and
  `TauCeti.ElectricalNetwork.isLeast_dirichletEnergy` (on a preconnected network with `a ≠ z`, the
  least energy with `f a = 1`, `f z = 0` is `1/R(a ↔ z)`), used in the bullet of 2.2.
- `TauCeti/Combinatorics/ElectricalNetwork/Flow.lean`: `TauCeti.ElectricalNetwork.flowEnergy`,
  `(Σ_x Σ_y θ(x, y)²/c(x, y))/2`; `TauCeti.ElectricalNetwork.IsUnitFlow` and
  `TauCeti.ElectricalNetwork.isLeast_flowEnergy` (Thomson's principle between two vertices), used
  in the paragraph of 2.3 on two vertices.

### From TauCetiRoadmap.HittingAndCoverTimes

- `meanHittingTime_walk_eq_sum` (its 1.4): the case `A = {a}`, `B = {z}` of 3.2, cited in a
  bullet.

## References

- A. Bovier, M. Eckhoff, V. Gayrard and M. Klein, *Metastability and low lying spectra in
  reversible Markov chains*, Comm. Math. Phys. 228 (2002), 219–255;
  arXiv:math/0007160v1, https://arxiv.org/abs/math/0007160. Numbering as in arXiv v1:
  Definition 1.1 with (1.1)–(1.2), Theorem 1.3, Corollaries 2.3 and 3.4, Lemma 2.5, Theorems 3.1
  and 3.5 with (3.25) and (3.26), Theorem 5.1, and Lemma 4.2 with (4.9).
- C. Landim, *Metastable Markov chains*, Probab. Surveys 16 (2019), 143–227;
  arXiv:1807.04144v1, https://arxiv.org/abs/1807.04144. Numbering as in arXiv v1: Section 14,
  (2.1), (14.1)–(14.7) and (14.11), Theorems 14.2 and 14.3.
