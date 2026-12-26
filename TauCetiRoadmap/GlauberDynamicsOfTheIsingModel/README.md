# Roadmap: Glauber dynamics of the Ising model

**Summary.** This roadmap studies the Glauber dynamics (heat-bath dynamics) of the ferromagnetic
Ising model on a finite simple graph `G` with `n` vertices and maximum degree `Δ`. A
configuration gives each vertex a spin `±1`; the Ising law at inverse temperature `β ≥ 0` gives
`σ` a probability proportional to `exp(β Σ σ(v)σ(w))`, the sum running over the edges, with no
external field. The dynamics picks a uniform vertex and redraws its spin from the law conditioned
on all other spins. Distances are total variation distances in `[0, 1]`, `d(t)` is the largest
distance to the Ising law after `t` steps, `t_mix(ε)` the first `t` with `d(t) ≤ ε`, and the
relaxation time `t_rel` is the reciprocal of the absolute spectral gap. The integer part `⌈x⌉₊`
is the least natural number at least `x`, which is `0` for `x ≤ 0`.

The headline theorems are these.

- *Fast mixing at high temperature.* If `β ≥ 0` and `Δ tanh β < 1`, put `c = 1 − Δ tanh β`. Then
  the absolute spectral gap is at least `c/n`, that is `t_rel ≤ n/c`, `d(t) ≤ n (1 − c/n)^t` for
  every `t`, and `t_mix(ε) ≤ ⌈n (log n + log(1/ε))/c⌉₊` for every `ε > 0`. When every degree is
  even the same holds with `c = 1 − (Δ/2) tanh 2β` under `(Δ/2) tanh 2β < 1`. On the complete
  graph at `β = α/n` with `0 ≤ α < 1` this gives `t_mix(ε) ≤ ⌈n (log n + log(1/ε))/(1 − α)⌉₊`.
- *Chen's theorem.* If one step of a Markov chain on a finite metric space contracts the
  transportation distance between any two rows by a factor `θ`, every eigenvalue `λ ≠ 1` of its
  transition matrix has `|λ| ≤ θ`.
- *The cycle and the tree.* On the `n`-cycle, `n ≥ 3`, the relaxation time is exactly
  `n/(1 − tanh 2β)` for every `β ≥ 0`. On the rooted `b`-ary tree of depth `k` with `n` vertices,
  if `β ≥ 0` and `2 tanh β √b < 1` then
  `t_mix(ε) ≤ ⌈(n/(1 − 2 tanh β √b)) ((3/2) log n + log(1/ε))⌉₊`.
- *Exact sampling.* The heat-bath update driven by a uniform vertex and a uniform number in
  `[0, 1]` is monotone for `β ≥ 0`, and the coalescence time `T` of coupling from the past
  satisfies `P(T > t) ≤ 2n² (1 − c/n)^t`.

The roadmap is a bridge. Tau Ceti supplies the Glauber dynamics of an arbitrary law with its
reversibility, mixing times, spectral gaps, path coupling and the comparison of Dirichlet forms
(the material of MarkovChainMixing), Gibbs laws (SimulatedAnnealing), the Ising energy
(QuantumOptimization), Hamming space as a measurable metric space, and transportation distances;
CouplingFromThePast supplies the theorem on monotone updates.

Layer 1 identifies the Glauber dynamics of the Ising law and its monotone update. Layer 2 proves
Chen's theorem and the one-step coupling bound. Layer 3 proves fast mixing at high temperature on
any graph, on the complete graph, and for coupling from the past. Layer 4 treats the cycle, the
tree, and the effect of removing `r` edges, which can increase the spectral gap by at most a factor
`exp(2β(Δ + 2r))`.

## Conventions

- **Graphs and configurations.** `V` is a finite type with decidable equality, `n = Fintype.card V`,
  `G : SimpleGraph V` has decidable adjacency, `Δ = G.maxDegree` and `deg v = G.degree v`. A
  configuration is `x : V → Bool`; its spin at `v` is Tau Ceti's `TauCeti.spin x v`, equal to `−1`
  when `x v` is true and `1` otherwise (the convention of QuantumOptimization 1.1). So the value
  `false` is the spin `+1`. The order on `V → Bool` is the coordinatewise order with
  `false < true`: a larger configuration has more spins `−1`, the least one is all `+1` and the
  greatest all `−1`.
- **Measurability.** `V → Bool` carries any σ-algebra with measurable singletons
  (`[MeasurableSpace (V → Bool)] [MeasurableSingletonClass (V → Bool)]`), as Tau Ceti's
  `MeasureTheory.Measure.glauber` asks; since the type is finite every set is then measurable.
  Where a uniform vertex is drawn, `V` carries such a σ-algebra too.
- **The Ising law.** `isingGibbs G β` is Tau Ceti's Gibbs law `TauCeti.gibbs U β` (the law of
  SimulatedAnnealing 3.1) for Tau Ceti's energy `U = TauCeti.ising (−½ A) 0` (that of
  QuantumOptimization 1.1), where `A = G.adjMatrix ℝ`. The energy `ising` sums
  `J i j · spin x i · spin x j` over ORDERED pairs, so with `J = −½ A` it is
  `U(σ) = −Σ_{{v,w} ∈ E} σ(v)σ(w)`, the energy of (LPW, Section 3.3.5, (3.8)), and
  `isingGibbs G β (σ) ∝ exp(β Σ_{{v,w} ∈ E} σ(v)σ(w))`. The coupling matrix `−A` would count each
  edge twice and give the law at `2β`. There is no external field.
- **Temperature.** `β` is real in the definitions and in 1.2; the theorems about mixing assume
  `β ≥ 0`, the ferromagnetic case, as in (LPW, Section 3.3.5), where `β ≥ 0` is standing. Checks
  below show that the monotonicity of 1.3, the coupling bound of 2.2 and the theorems of Layers 3
  and 4 fail for some `β < 0`.
- **Local field.** `neighbourSum G x v = Σ_{w ∼ v} spin x w` is the quantity `S(σ, v)` of the
  source, and `p(x, v) = (1 + tanh(β S(x, v)))/2`.
- **Chains.** The Glauber dynamics of the Ising law is `(isingGibbs G β).glauber`, Tau Ceti's
  `MeasureTheory.Measure.glauber` (the kernel of MarkovChainMixing 6.1). Distances, mixing times
  and gaps are Tau Ceti's, in the namespace `ProbabilityTheory.Kernel` (those of
  MarkovChainMixing): `κ.tvToStationary π t = ⨆ x, tvDist ((κ ^ t) x) π / 2`, a maximum on a
  finite type, `κ.mixingTime π ε ∈ ℕ∞`, `κ.transitionMatrix`, `κ.absSpectralGap = 1 − λ⋆` with
  `λ⋆` the largest modulus of a complex eigenvalue other than `1` (and `λ⋆ = 0` if there is
  none), and `κ.spectralGap π`, the infimum of the Dirichlet form `κ.dirichletForm π f` over
  `Var_π f`. The relaxation time of the source is `t_rel = 1/γ⋆` (LPW, Section 12.2, p. 163). A
  bound `t_rel ≤ n/c` with `c > 0` is stated as the lower bound `c/n ≤ κ.absSpectralGap`: in Lean
  `0⁻¹ = 0`, so the form `(κ.absSpectralGap)⁻¹ ≤ n/c` would also hold when the gap is `0`.
- **Transportation distance.** On a finite metric space `W₁(μ, ν)` is Tau Ceti's
  `TauCeti.wassersteinEDist 1 μ ν`, the infimum over couplings (`TauCeti.IsCoupling`) of the
  expected distance. Statements about the Ising chain itself avoid putting a metric on
  `V → Bool`: they give a coupling and an expected Hamming distance `hammingDist`. Routes that
  apply path coupling move the chain to a metric space along a measurable bijection: Mathlib's
  Hamming space `Hamming fun _ : V ↦ Bool` in 3.1, and a weighted copy of it in 4.2.
- **Library objects and copied definitions.** `Suggested.lean` imports the Tau Ceti modules that
  implement the objects listed under "From Tau Ceti" and states the headlines on them. A roadmap's
  Lean file cannot import another's, so it repeats, byte for byte, the two definitions
  `backwardMap` and `backwardCoalescenceTime` (CouplingFromThePast 1.1 and 2.1), which that
  roadmap owns; Tau Ceti has the first as `TauCeti.Probability.backwardMap`
  (`TauCeti/Probability/MarkovChain/CouplingFromThePast/Composition.lean`) and not the second.
- **Source.** `LPW` is the book of Levin and Peres listed under References, second edition, with
  its printed page numbers.

## Layer 1: the Ising law and its heat-bath dynamics

### 1.1 The Ising law

Define `isingGibbs G β = gibbs (ising (−½ • G.adjMatrix ℝ) 0) β` and
`neighbourSum G x v = Σ_{w ∈ G.neighborFinset v} spin x w`, with the conventions above.

- `isingGibbs G β` is a probability measure giving every configuration positive mass; the mass of
  `σ` is `exp(β Σ_{{v,w} ∈ E} σ(v)σ(w)) / Z(β)`.
- `neighbourSum G x v` does not depend on `x v`, because a simple graph has no loops, and
  `|neighbourSum G x v| ≤ deg v ≤ Δ`, with `neighbourSum G x v ≡ deg v (mod 2)`.

*Needs:* Tau Ceti `TauCeti.gibbs`, `TauCeti.isProbabilityMeasure_gibbs`,
`TauCeti.gibbs_singleton_pos`, `TauCeti.ising`, `TauCeti.spin`; Mathlib `SimpleGraph.adjMatrix`,
`SimpleGraph.neighborFinset`, `SimpleGraph.degree_le_maxDegree`.

**Checks.**

- One edge (`n = 2`): `Z(β) = 2e^β + 2e^{−β}`, and the two spins agree with probability
  `e^β/(e^β + e^{−β})`. At `e^β = 2` this is `Z = 5` and `4/5`. With the coupling matrix `−A` in
  place of `−½ A` the partition function would be `2e^{2β} + 2e^{−2β}`, which is `17/2` at
  `e^β = 2`: the factor `½` is what makes `ising` count each edge once.
- `β = 0`: the law is uniform on the `2^n` configurations.

### 1.2 The heat-bath formula

Prove `glauber_isingGibbs_apply`: for every real `β` and every configuration `x`, the row
`(isingGibbs G β).glauber x` equals `n⁻¹ Σ_v (p(x, v) δ_{x[v ↦ +1]} + (1 − p(x, v)) δ_{x[v ↦ −1]})`
with `p(x, v) = (1 + tanh(β S(x, v)))/2`, where `x[v ↦ +1]` is `Function.update x v false` and
`x[v ↦ −1]` is `Function.update x v true` (LPW, (15.1), p. 215, and the transition matrix printed
after it).

Route: the Ising law gives every configuration positive mass (`TauCeti.gibbs_singleton_pos`), so
the branch of `glauber` with a null conditioning event never occurs. The configurations that agree
with `x` off `v` are the two updates of `x` at `v`; by 1.1 the energy of the update with spin `s`
at `v` is `−s S(x, v)` plus a quantity that does not depend on `s`. So the conditional law gives
the spin `s` the probability `e^{βsS}/(e^{βS} + e^{−βS}) = (1 + s tanh(βS))/2`.

*Needs:* §1.1; Tau Ceti `MeasureTheory.Measure.glauber`, `TauCeti.gibbs`, `TauCeti.gibbs_singleton`,
`TauCeti.gibbs_singleton_pos`, `TauCeti.spin`, `TauCeti.ising`; Mathlib `ProbabilityTheory.cond`,
`Real.tanh_eq`.

**Checks.**

- One edge, `x` with spin `+1` at the other vertex: the probability of `+1` at `v` is
  `(1 + tanh β)/2 = e^β/(e^β + e^{−β})`, the conditional probability of agreement in 1.1.
- `β = 0`: every row is `n⁻¹ Σ_v (½ δ_{x[v ↦ +1]} + ½ δ_{x[v ↦ −1]})` whatever the graph: a
  uniform coordinate is replaced by a uniform bit, which for `V = Fin n` is the kernel
  `hypercubeWalk n` of MarkovChainMixing 5.3.
- The path `0 − 1 − 2` at `e^β = 2`, from the configuration `x` with all spins `+1`: the ends
  have `S = 1` and `p = (1 + tanh β)/2 = 4/5`, the middle has `S = 2` and
  `p = (1 + tanh 2β)/2 = 16/17 = e^{2β}/(e^{2β} + e^{−2β})`. So the row at `x` is `72/85` at `x`,
  `1/15` at each configuration with one end reversed and `1/51` at the configuration with the
  middle reversed; computing the conditional laws of the Ising law directly from its masses gives
  the same four numbers. The formula agrees in the same exact sense on one edge, the cycle on four
  vertices, the triangle, the star with three leaves, the complete graph on four vertices and the
  graph with two vertices and no edge, at `e^β ∈ {1, 3/2, 2, 1/2}`.

### 1.3 The monotone grand coupling

Define the heat-bath update `isingUpdate G β x (v, u)` for a vertex `v` and `u ∈ [0, 1]`
(Mathlib's `unitInterval`): it sets the spin at `v` to `+1` if `u ≤ p(x, v)` and to `−1`
otherwise, and keeps the other spins. Prove:

- `map_isingUpdate`: if the pair `(v, u)` has the law `ρ`, the product of the uniform law on `V`
  (`Measure.uniformOfFinset univ`) and the Lebesgue measure on `[0, 1]`, then `isingUpdate G β x`
  has law `(isingGibbs G β).glauber x`, for every real `β`. So `isingUpdate G β` is a random
  mapping representation of the Glauber dynamics in the sense of CouplingFromThePast
  (Conventions there): the map is jointly measurable, since every set of configurations is
  measurable and `u ↦ isingUpdate G β x (v, u)` takes two values on two intervals.
- `monotone_isingUpdate`: for `β ≥ 0` and every `(v, u)`, `x ↦ isingUpdate G β x (v, u)` is
  monotone for the order of the Conventions (LPW, Example 22.2, pp. 305–306, and Section 25.2,
  pp. 350–351, where the update is used for coupling from the past).

Route: the first item is 1.2 and `volume {u ∈ [0, 1] | u ≤ p} = p` for `p ∈ [0, 1]`. For the
second, if `x ≤ y` then `y` has spin `−1` wherever `x` has, so `S(y, v) ≤ S(x, v)`, and
`p(y, v) ≤ p(x, v)` because `tanh` is nondecreasing and `β ≥ 0`. Hence the new spin of `y` at `v`
is `−1` whenever that of `x` is, and the other coordinates keep their order. That `tanh` is
nondecreasing follows from `tanh t = 1 − 2/(e^{2t} + 1)`.

*Needs:* §1.2; Mathlib `Measure.uniformOfFinset`, the measure space `unitInterval`, `Monotone`.

**Checks.**

- `β ≥ 0` is needed for monotonicity: on one edge with `β < 0`, the vertex `v` and `u` with
  `p(x, v) < u ≤ p(y, v)`, where `x` is all `+1` and `y` has spin `−1` at the other vertex only,
  the update gives `x` the spin `−1` at `v` and `y` the spin `+1`, so the images are not
  comparable. Such `u` exist since `p(x, v) = (1 + tanh β)/2 < (1 − tanh β)/2 = p(y, v)`.
- `β = 0`: `p = ½` everywhere, and the update is the coupling of the hypercube walk that refreshes
  the same coordinate with the same bit (LPW, Example 13.4, p. 181).

### Examples

- On the complete graph on two vertices at `β = log 2`, `p` is `4/5` next to a `+1` spin and
  `1/5` next to a `−1` spin.

### Dependencies

§1.1 uses Tau Ceti's `TauCeti.gibbs`, `TauCeti.ising` and `TauCeti.spin` only; §1.2 uses §1.1 and
Tau Ceti's `MeasureTheory.Measure.glauber`; §1.3 uses §1.2.

## Layer 2: contraction of the transportation distance

### 2.1 Chen's theorem

Let `S` be a finite metric space (`[Fintype S] [MetricSpace S]`, measurable singletons) and `κ` a
Markov kernel on `S`. Prove `norm_le_of_wassersteinEDist_le`: if `θ ≥ 0` and
`W₁(κ x, κ y) ≤ θ · dist(x, y)` for all `x`, `y`, then every complex eigenvalue `z ≠ 1` of
`κ.transitionMatrix` satisfies `|z| ≤ θ` (LPW, Theorem 13.1, p. 180, proof printed there).

The source assumes `θ < 1`; its proof does not use it, and the statement here is given without
it. Consequently `κ.absSpectralGap ≥ 1 − θ`: the set of moduli in the definition of
`Kernel.absSpectralGap` is finite and bounded by `θ`, and is empty exactly when `1` is the only
eigenvalue, in which case `κ.absSpectralGap = 1` (`Kernel.absSpectralGap_eq_one_of_subset`).

Route (the source's): for a complex function `f` on `S` let `Lip(f)` be the largest ratio
`|f x − f y| / dist(x, y)` over `x ≠ y`. For every coupling `γ` of `κ x` and `κ y`,
`|Pf(x) − Pf(y)| = |∫ (f a − f b) dγ| ≤ Lip(f) ∫ dist dγ`; taking the infimum over couplings,
`Lip(Pf) ≤ θ Lip(f)`. A complex eigenvector `φ` for `z ≠ 1` is not constant, because a constant
vector has eigenvalue `1` for a Markov matrix; so `Lip(φ) > 0` and
`|z| Lip(φ) = Lip(Pφ) ≤ θ Lip(φ)`.

*Needs:* Tau Ceti `Kernel.transitionMatrix`, `Kernel.absSpectralGap` and
`Kernel.absSpectralGap_eq_one_of_subset` (for the consequence), `TauCeti.wassersteinEDist`,
`TauCeti.wassersteinEDist_le`, `TauCeti.IsCoupling`; Mathlib `spectrum`.

**Checks.**

- The hypercube walk of MarkovChainMixing 5.3 with the Hamming metric and the coupling that
  refreshes the same coordinate with the same bit gives `θ = 1 − 1/n`, and its absolute spectral
  gap is `1/n`: the bound is attained (LPW, Example 13.4, p. 181).
- Two points at distance `d`: the kernel with both rows `(½, ½)` has `W₁ = 0` between its rows,
  so `θ = 0`, and its eigenvalues are `1` and `0`; the kernel swapping the two points has
  `W₁(δ_y, δ_x) = d`, so it needs `θ ≥ 1`, and its eigenvalue `−1` shows that `θ` cannot be
  smaller.

### 2.2 The one-step coupling of the Ising heat bath

Let `β ≥ 0`, `x` a configuration, `v` a vertex and `y` the configuration `x` with the spin at `v`
reversed. Prove:

- `exists_isCoupling_integral_hammingDist_le`: there is a coupling `γ` of
  `(isingGibbs G β).glauber x` and `(isingGibbs G β).glauber y` with
  `∫ hammingDist dγ ≤ 1 − (1 − Δ tanh β)/n` (LPW, Theorem 15.1, proof of (i), (15.10)–(15.12),
  pp. 216–217, with Lemma 15.3, p. 216);
- `exists_isCoupling_integral_hammingDist_le_of_even`: if every vertex of `G` has even degree, the
  bound improves to `1 − (1 − (Δ/2) tanh 2β)/n` (LPW, Theorem 15.1, proof of (ii), p. 217).

Route: `γ` is the law of `(isingUpdate G β x (w, U), isingUpdate G β y (w, U))` for a uniform
vertex `w` and an independent uniform `U`, which is a coupling by 1.3. Say `x` has spin `−1` at
`v` (otherwise exchange the roles). If `w = v` both images have the same spin at `v`, since
`S(x, v) = S(y, v)`, and the distance is `0`. If `w` is neither `v` nor a neighbour of `v` the two
updates agree at `w` and the distance stays `1`. If `w ∼ v` the distance is `2` exactly when
`p(x, w) < U ≤ p(y, w)`, an event of probability `p(y, w) − p(x, w)`. With `s = S(y, w) − 1 =
S(x, w) + 1` this difference is `½ φ(s)`, where `φ(t) = tanh(β(t + 1)) − tanh(β(t − 1))`. Hence
`E[distance] ≤ (n − 1)/n + n⁻¹ Σ_{w ∼ v} ½ φ(s_w)`. Lemma 15.3: for `β ≥ 0`, `φ` is even and
nonincreasing on `[0, ∞)`, because `ψ(t) = tanh(βt)` has the even derivative
`β/cosh²(βt)`, nonincreasing on `[0, ∞)`; so `φ ≤ φ(0) = 2 tanh β`, and on odd integers
`φ ≤ φ(1) = tanh 2β`. When every degree is even, `S(x, w)` is even and `s` odd. Since
`deg v ≤ Δ` this gives the two bounds. (For `β = 0`, `φ = 0` and both bounds read `1 − 1/n`.)

*Needs:* §1.2, §1.3; Tau Ceti `TauCeti.IsCoupling`; Mathlib `hammingDist`, `SimpleGraph.maxDegree`,
`SimpleGraph.degree_le_maxDegree`, `Real.tanh_eq`.

**Checks.**

- `β ≥ 0` is needed. On one edge with `e^β = 1/2`, so `tanh β = −3/5`, the rows of a
  configuration and of its flip at either vertex are at total variation distance `1/2`, exactly
  computed for all four configurations; every coupling therefore has expected Hamming distance
  at least `1/2`, while the claimed bound is `1 − (1 + 3/5)/2 = 1/5`.
- Two vertices and no edge: `Δ = 0` and the bound `1/2` is the expected distance of the coupling
  of the hypercube walk.
- On one edge the first bound is attained. At `e^β = 6/5`, `tanh β = 11/61`; for a configuration
  and its flip at one vertex, the other vertex `w` has `s = 0`, so the coupling has expected
  Hamming distance exactly `(1 + tanh β)/2 = 36/61`, the bound. No coupling does better: the
  function `σ ↦ −#{u : σ(u) = −1}` is `1`-Lipschitz for the Hamming distance, and its means under
  the two rows differ by `36/61`; so the transportation distance between the rows is `36/61`.

### Examples

- On the cycle (`Δ = 2`, all degrees even) the first bound needs `tanh β < 1/2`, that is
  `e^{2β} < 3`, while the second, `1 − (1 − tanh 2β)/n`, is below `1` for every `β ≥ 0`.

### Dependencies

§2.1 uses Tau Ceti and Mathlib only. §2.2 uses §1.2 and §1.3.

## Layer 3: fast mixing at high temperature

### 3.1 The Dobrushin regime of the Ising model

Let `V` be nonempty, `β ≥ 0`, and write `π = isingGibbs G β` and `κ = π.glauber`. Prove:

- `glauber_isingGibbs_fastMixing`: if `Δ tanh β < 1` and `c = 1 − Δ tanh β`, then
  `c/n ≤ κ.absSpectralGap` (that is, `t_rel ≤ n/c`), `κ.tvToStationary π t ≤ n (1 − c/n)^t` for
  every `t`, and `κ.mixingTime π ε ≤ ⌈n (log n + log(1/ε))/c⌉₊` for every `ε > 0` (LPW, Theorem
  15.1(i), (15.2)–(15.4), pp. 215–216, proof pp. 216–217);
- `glauber_isingGibbs_fastMixing_of_even`: if every vertex has even degree,
  `(Δ/2) tanh 2β < 1` and `c_e = 1 − (Δ/2) tanh 2β`, the same three bounds hold with `c_e`
  (LPW, Theorem 15.1(ii), (15.5)–(15.7), p. 216, proof p. 217).

Here `n ≥ 1`, so `c/n` is a real division by a positive number. Each item is stated with the
source's hypotheses. The first two bounds would also hold, for trivial reasons, when `c ≤ 0`: the
left side `c/n` of the first is then at most `0 ≤ κ.absSpectralGap`
(`Kernel.absSpectralGap_nonneg`), and the right side of the second is at least `n ≥ 1`. The third
needs `c > 0`: for `c < 0` its right side is `0` for every `ε ≤ n`, and for `c = 0` for every `ε`
(division by `0` included, whose value is `0`), while `t_mix(ε) ≥ 1` whenever `ε < d(0)`.

Route, for the first item (the second is the same with 2.2's second bound). Write
`H = Hamming fun _ : V ↦ Bool` for Mathlib's Hamming space, whose distance is the Hamming distance
(`Hamming.dist_eq_hammingDist`) and whose topology is discrete, with Tau Ceti's discrete
σ-algebra (`Hamming.instMeasurableSpace`), and `e : (V → Bool) ≃ᵐ H` for Tau Ceti's
`MeasurableEquiv.toHamming` (configurations form a finite type with measurable singletons). The
instances that Tau Ceti's path-coupling theorems ask for are then found by Mathlib: `H` is a
pseudometric space (`Hamming.instPseudoMetricSpace`), a Borel space
(`DiscreteMeasurableSpace.toBorelSpace`) and hence `OpensMeasurableSpace`, separable (a countable
discrete space is second countable), a standard Borel space
(`standardBorelSpace_of_discreteMeasurableSpace`) and a `BoundedSpace` (it is finite, hence
compact). Let `η = (κ.map e).comap e.symm`, the chain moved to `H`, so that
`(κ x).map e = η (e x)` for every `x`; it is a Markov kernel (`Measure.isMarkovKernel_glauber`).
Then:

- `Kernel.tvToStationary_eq_of_map_apply` and `Kernel.mixingTime_eq_of_map_apply` identify `d(t)`
  and `t_mix(ε)` of `κ` for `π` with those of `η` for `π.map e`, and `π.map e` is invariant for `η`
  (`Kernel.Invariant.map_of_map_apply`), because `π` is a probability measure invariant for `κ`
  (`TauCeti.isProbabilityMeasure_gibbs`, `Measure.invariant_glauber`);
- the transition matrix of `η` is that of `κ` with rows and columns renamed by `e`, so the two
  have the same characteristic polynomial (`Matrix.charpoly_reindex`), the same complex
  eigenvalues (`Matrix.mem_spectrum_iff_isRoot_charpoly`) and the same absolute spectral gap;
- distinct words of `H` are at distance at least `1` (`Hamming.one_le_dist_of_ne`), a pair at
  distance at least `2` has a third word between them, distinct from both
  (`Hamming.exists_dist_add_dist_eq_of_dist_ne_one`), and the diameter of `H` is at most `n`
  (`Hamming.diam_univ_le_card`).

Put `θ = 1 − c/n`; `0 ≤ θ < 1` because `0 < c ≤ 1 ≤ n`. For `a`, `b` at distance `1`, 2.2, with
its coupling pushed forward by `e` in both coordinates, and `TauCeti.wassersteinEDist_le` give
`W₁(η a, η b) ≤ θ dist(a, b)`; `Kernel.wassersteinEDist_apply_le_mul_edist`, with `E` the pairs at
distance `1`, extends this to all pairs. Then:

- 2.1, applied to `η`, gives `c/n ≤ η.absSpectralGap = κ.absSpectralGap`;
- `Kernel.tvToStationary_le_pow_mul_diam` gives `d(t) ≤ θ^t · diam H ≤ n θ^t`;
- `Kernel.mixingTime_le_ceil_log_diam_sub_log_div`, with `α = c/n` and `θ ≤ e^{−c/n}`
  (`Real.add_one_le_exp`), gives `t_mix(ε) ≤ ⌈n (log (diam H) − log ε)/c⌉₊`, which is at most
  `⌈n (log n + log(1/ε))/c⌉₊` because `log (diam H) ≤ log n` (`Real.log_le_log`; the diameter is
  positive, `H` having two words at distance `n ≥ 1`) and `⌈·⌉₊` is monotone.

*Needs:* §2.1, §2.2; Tau Ceti `Kernel.tvToStationary`, `Kernel.mixingTime`,
`Kernel.absSpectralGap`, `Kernel.absSpectralGap_nonneg`, `Kernel.tvToStationary_eq_of_map_apply`,
`Kernel.mixingTime_eq_of_map_apply`, `Kernel.Invariant.map_of_map_apply`,
`Kernel.wassersteinEDist_apply_le_mul_edist`, `Kernel.tvToStationary_le_pow_mul_diam`,
`Kernel.mixingTime_le_ceil_log_diam_sub_log_div`, `Measure.isMarkovKernel_glauber`,
`Measure.invariant_glauber`, `TauCeti.isProbabilityMeasure_gibbs`, `TauCeti.wassersteinEDist_le`,
`Hamming.instMeasurableSpace`, `MeasurableEquiv.toHamming`, `Hamming.one_le_dist_of_ne`,
`Hamming.exists_dist_add_dist_eq_of_dist_ne_one`, `Hamming.diam_univ_le_card`; Mathlib `Hamming`,
`Hamming.dist_eq_hammingDist`, `DiscreteMeasurableSpace.toBorelSpace`,
`standardBorelSpace_of_discreteMeasurableSpace`, `Matrix.charpoly_reindex`,
`Matrix.mem_spectrum_iff_isRoot_charpoly`, `Real.add_one_le_exp`, `Real.log_le_log`.

**Checks.**

- `β ≥ 0` is needed. On one edge with `e^β = 1/3`, `tanh β = −4/5`, `Δ tanh β < 1` and
  `c = 9/5`; the claimed `d(1) ≤ 2 (1 − 9/10) = 1/5` fails, since `d(1) = 9/20` exactly. The
  absolute spectral gap of this chain is `1/10` (its eigenvalues are `1, 9/10, 1/10, 0`), below
  the claimed `c/n = 9/10`.
- `Δ tanh β < 1` is needed for the third bound. On the path with three vertices (`Δ = 2`) at
  `e^{2β} = 3`, `tanh β = 1/2` and `c = 0`, so the right side is `⌈x/0⌉₊ = 0` for every `ε`. The
  masses of the Ising law are `9/32` for the two constant configurations, `1/32` for the two
  alternating ones and `3/32` for the other four (`Z = 32/3`), so `d(0) = 1 − 1/32 = 31/32` and
  `t_mix(1/2) ≥ 1`.
- `β ≥ 0` is needed for the even-degree form as well: on the cycle on four vertices at
  `e^β = 1/2`, `tanh 2β = −15/17`, so `(Δ/2) tanh 2β < 1` and `c_e = 32/17`; but the staggered
  magnetization `Σ_i (−1)^i σ(i)` is an eigenfunction with eigenvalue `33/34`, so the absolute
  spectral gap is at most `1/34`, below the claimed `c_e/n = 8/17`.
- `β = 0`: `c = 1` and the second bound is `n (1 − 1/n)^t`, the same expression as the bound of
  MarkovChainMixing 5.3 on the separation distance of the hypercube walk, which is the chain here
  (1.2).
- On the path with three vertices, the triangle, the star with three leaves, the cycle and the
  complete graph on four vertices, at the values `e^β ∈ {1, 11/10, 5/4}` (where `Δ tanh β < 1`),
  the transition matrix is rational, every root of its characteristic polynomial other than the
  root `1` lies in `[−(1 − c/n), 1 − c/n]` (counted exactly with Sturm sequences), and
  `d(t) ≤ n (1 − c/n)^t` holds exactly for `t ≤ 5`. The cycle on four vertices satisfies the first
  two even-degree bounds in the same exact sense at `e^β ∈ {2, 3, 5}`, where `Δ tanh β ≥ 1`.

### 3.2 The complete graph

Prove `mixingTime_glauber_isingGibbs_top_le`: on the complete graph `⊤` on a nonempty `V`, at
`β = α/n` with `0 ≤ α < 1`, `t_mix(ε) ≤ ⌈n (log n + log(1/ε))/(1 − α)⌉₊` for every `ε > 0`
(LPW, Theorem 15.4(i), (15.13), p. 218, proof there).

Route: `Δ = n − 1` and `tanh t ≤ t` for `t ≥ 0` (the derivative of `t − tanh t` is
`tanh² t ≥ 0`), so `Δ tanh β = (n − 1) tanh(α/n) ≤ α (n − 1)/n ≤ α < 1`, and 3.1 applies with
`c ≥ 1 − α > 0`. The bound of 3.1 is at most the one stated, because `⌈·⌉₊` is monotone and the
numerator `log n + log(1/ε)`, when positive, is divided by the smaller number `1 − α`.

*Needs:* §3.1; Mathlib `SimpleGraph.maxDegree`.

**Checks.**

- `n = 2`: the inequality used is `tanh(α/2) ≤ α`. At `e^{α/2} = 5/4`, that is
  `α = 2 log(5/4) < 1`, it reads `9/41 ≤ 2 log(5/4)`, and `c = 32/41 ≥ 1 − α`.
- `α = 0` is the hypercube walk, with the bound `⌈n (log n + log(1/ε))⌉₊`.
- `α ≥ 0` is needed: for `n = 2` and `e^β = 1/3`, that is `α = −2 log 3`, the bound at `ε = 1/4`
  is `⌈2 log 8/(1 + 2 log 3)⌉₊ = 2`, while `d(2) = 81/200 > 1/4` exactly.

### 3.3 Exact sampling at high temperature

Let `β ≥ 0`, `ρ` the noise law of 1.3, and `U₀, U₁, …` independent random pairs with law `ρ`
(`iIndepFun U P`, `HasLaw (U i) ρ P`). Prove
`measureReal_lt_backwardCoalescenceTime_isingUpdate_le`: the backward coalescence time `T` of
`isingUpdate G β` (CouplingFromThePast 2.1) satisfies `P(T > t) ≤ 2 n² (1 − c/n)^t` for every `t`,
with `c = 1 − Δ tanh β`. (Proved here.)

Route: if `V` is empty there is one configuration, so `T = 0` and both sides are `0`. Otherwise
`P` is a probability measure, since `P.map (U 0) = ρ` is one, and if `c ≤ 0` the right side is at
least `2n² ≥ 1`. For `c > 0`:

- by 1.3, `isingUpdate G β` is a monotone random mapping representation of `κ`, so
  CouplingFromThePast 3.2 (`measureReal_lt_backwardCoalescenceTime_le_height_mul`) gives
  `P(T > t) ≤ ℓ · d̄(t)`, where `ℓ` is the height of the greatest configuration;
- `ℓ = n`: a strict chain of configurations increases the number of spins `−1` at each step, and
  reversing the spins one at a time gives a chain of length `n`;
- `d̄(t) = κ.tvBetweenStarts t ≤ 2 d(t)` (`Kernel.tvBetweenStarts_le_two_mul_tvToStationary`), and
  `d(t) ≤ n (1 − c/n)^t` by 3.1.

*Needs:* §1.3, §3.1; CouplingFromThePast §1.1 (`backwardMap`), §2.1 (`backwardCoalescenceTime`),
§3.2; Tau Ceti `Kernel.tvBetweenStarts`, `Kernel.tvBetweenStarts_le_two_mul_tvToStationary`;
Mathlib `Order.height`, `iIndepFun`, `HasLaw`.

**Checks.**

- `β ≥ 0` is needed: on one edge with `e^β = 1/3`, a single update changes one spin only, so it
  cannot make the backward composition constant and `P(T > 1) = 1`, while the bound is
  `2 · 4 · (1 − 9/10) = 4/5`.
- One vertex: `Δ = 0`, `c = 1`, the bound is `0` for `t ≥ 1`, and indeed one update sets the spin
  from `u` alone, so `T ≤ 1`.

### Examples

- The cycle on `n` vertices: 3.1 gives `t_mix(ε) ≤ ⌈n (log n + log(1/ε))/(1 − tanh 2β)⌉₊` at every
  `β ≥ 0`, through its even-degree form.

### Dependencies

§3.1 uses §2.1, §2.2 and Tau Ceti; §3.2 uses §3.1; §3.3 uses §1.3, §3.1 and CouplingFromThePast
§1.1, §2.1 and §3.2.

## Layer 4: the cycle, the tree and the removal of edges

### 4.1 The cycle

Prove `absSpectralGap_glauber_isingGibbs_cycleGraph`: for `n ≥ 3` and `β ≥ 0`, the absolute
spectral gap of the Glauber dynamics on Mathlib's `SimpleGraph.cycleGraph n` is exactly
`(1 − tanh 2β)/n`, that is, `t_rel = n/(1 − tanh 2β)` (LPW, Theorem 15.5, (15.15), p. 219, with
the eigenfunction (15.17), proof pp. 219–220). The source states it for `β > 0`; its proof covers
`β = 0` unchanged, and the statement includes it.

Route: every vertex has degree `2`, so `Δ = 2`, `(Δ/2) tanh 2β = tanh 2β < 1`, and the first
bound of 3.1, even-degree form, gives `(1 − tanh 2β)/n ≤ absSpectralGap`.
Conversely, by 1.2 the function `φ_i(σ) = σ(i)` satisfies
`Pφ_i(σ) = (1 − 1/n) σ(i) + n⁻¹ tanh(β (σ(i − 1) + σ(i + 1)))`; on `{−2, 0, 2}` the odd function
`tanh(β ·)` equals `(tanh 2β / 2) ·`, so the magnetization `Φ = Σ_i φ_i` satisfies
`PΦ = (1 − (1 − tanh 2β)/n) Φ`. Since `Φ ≠ 0` and `tanh 2β < 1`, this is a real eigenvalue
`λ ≠ 1` with `λ ≥ 0` of the transition matrix, so `λ ≤ 1 − absSpectralGap`
(`Kernel.abs_le_one_sub_absSpectralGap`), that is `absSpectralGap ≤ (1 − tanh 2β)/n`.

*Needs:* §1.2, §3.1; Tau Ceti `Kernel.transitionMatrix`, `Kernel.absSpectralGap`,
`Kernel.abs_le_one_sub_absSpectralGap`; Mathlib `SimpleGraph.cycleGraph`,
`SimpleGraph.cycleGraph_neighborSet`, `Real.tanh_lt_one`.

**Checks.**

- `n = 3`, `tanh β = 1/2` (that is `e^{2β} = 3`): `tanh 2β = 4/5` and the eigenvalue of `Φ` is
  `14/15`.
- The eigenvalue identity holds exactly, in rational arithmetic, for `n ∈ {3, 4, 5}` at
  `e^β ∈ {1, 2, 3}` (for example `49/51` at `n = 3`, `e^β = 2`), and in each case no other root of
  the characteristic polynomial except `1` has a larger modulus (counted exactly with Sturm
  sequences), so the absolute spectral gap is exactly `(1 − tanh 2β)/n` there.
- `β = 0`: the gap is `1/n`, that of the hypercube walk.
- `β ≥ 0` is needed: on the triangle at `e^β = 1/2`, where `tanh 2β = −15/17`, the formula gives
  `32/51`, while `σ(0) − σ(1)` is an eigenfunction with eigenvalue `83/102`, so the absolute
  spectral gap is at most `19/102`.
- `n ≥ 3` is needed: Mathlib's `cycleGraph 2` is a single edge, where the gap at `e^β = 3` is
  `1/10` while `(1 − tanh 2β)/2 = 1/82`.

### 4.2 The tree

Define `baryTree b k`, the complete rooted `b`-ary tree of depth `k` on the vertices
`0, …, N − 1` with `N = Σ_{d ≤ k} b^d`, numbered level by level: the parent of `j > 0` is
`(j − 1)/b` (integer division), and the children of `i` are `b i + 1, …, b i + b`. The graph is
`SimpleGraph.fromRel` of the parent relation. The depth `|j|` of a vertex, `baryDepth b k j`, is
the least `d` with `j < Σ_{e ≤ d} b^e`: the vertices of depth `d` are those numbered from
`Σ_{e < d} b^e` to `Σ_{e ≤ d} b^e − 1`, and `|j|` is the number of parent steps from `j` to the
root `0`. Prove the facts about the tree that the route uses:

- `baryTree_adj_iff`: two vertices are adjacent exactly when one is the parent of the other,
  `(0 < j ∧ i = (j − 1)/b) ∨ (0 < i ∧ j = (i − 1)/b)` (the relation never holds for `i = j`);
- `baryTree_parent_eq_iff`: `0 < j ∧ (j − 1)/b = i` exactly when `b i + 1 ≤ j ≤ b i + b`, so every
  vertex has at most `b` children (for `b = 0` both sides are false, the tree being the root
  alone);
- `baryDepth_le`: `|j| ≤ k`; `baryDepth_eq_add_one`: for `j > 0` with parent `i`, `|j| = |i| + 1`;
- `pow_le_card_baryTree`: `b^k ≤ N`.

Then prove `mixingTime_glauber_isingGibbs_baryTree_le`: for `β ≥ 0` with `2 tanh β √b < 1` and every
`ε > 0`, the Glauber dynamics on `baryTree b k` satisfies
`t_mix(ε) ≤ ⌈(N/(1 − 2 tanh β √b)) ((3/2) log N + log(1/ε))⌉₊` (LPW, Theorem 15.6, pp. 220–221,
proof p. 221). The source prints the bound without the integer part; with it the statement is
weaker and follows from the proof, which runs through the mixing-time bound of path coupling.

Route (the source's for `b ≥ 2`, where `0 < α < 1`; for `b = 1` the same argument with `α = 1`
and the Hamming distance): put `α = 1/√b ≤ 1` and give the vertex `v` the weight
`α^{|v| − k}`. Since `|v| ≤ k` every weight is at least `1`, and the weights are at most
`α^{−k} = b^{k/2}`. Let `ρ(σ, τ)` be the sum of the weights of the vertices where `σ` and `τ`
differ, a metric on configurations. Put it on a type synonym `W` of the configurations, with the
discrete σ-algebra `⊤`, and move the chain to `W` along the identity, a measurable equivalence
since every set of configurations is measurable, exactly as 3.1 moves it to Hamming space
(`Kernel.tvToStationary_eq_of_map_apply`, `Kernel.mixingTime_eq_of_map_apply`,
`Kernel.Invariant.map_of_map_apply`). The instances of Tau Ceti's path-coupling theorems hold on
`W` as on Hamming space: a finite metric space has the discrete topology
(`Finite.instDiscreteTopology`), so `W` is a Borel space, separable, standard Borel
(`standardBorelSpace_of_discreteMeasurableSpace`) and bounded. Distinct configurations are at
distance at least `1`; two configurations that differ at two or more vertices have a third one
between them, distinct from both (reverse one differing spin), so the pairs differing at one
vertex serve as `E` in `Kernel.wassersteinEDist_apply_le_mul_edist`; and the diameter is
`Σ_v α^{|v| − k} ≤ N b^{k/2} ≤ N^{3/2}` since `b^k ≤ N`. For `σ`, `τ` differing at `v`, the
coupling of 2.2 gives
`E ρ(X, Y) ≤ ρ(σ, τ) (1 − 1/N + (α^{−1} + bα) tanh β / N)`: a failed update at a child of `v`
adds `α ρ(σ, τ)`, at the parent `α^{−1} ρ(σ, τ)`, each failure having probability at most
`tanh β` (the bound `½ φ ≤ tanh β` of 2.2), and choosing `v` itself gives `0` (LPW, (15.19)). With
`α = 1/√b`, `α^{−1} + bα = 2√b`, so the contraction factor is `1 − c_θ/N` with
`c_θ = 1 − 2 tanh β √b > 0`. Then `Kernel.tvToStationary_le_pow_mul_diam` gives
`d(t) ≤ N^{3/2} (1 − c_θ/N)^t`, and `Kernel.mixingTime_le_ceil_log_diam_sub_log_div` with
`α' = c_θ/N` (`1 − c_θ/N ≤ e^{−c_θ/N}`) gives `t_mix(ε) ≤ ⌈N (log (diam W) − log ε)/c_θ⌉₊`, at most
the stated bound since `log (diam W) ≤ (3/2) log N`. For `b = 0` the tree is one vertex,
`c_θ = 1`, and the bound follows from 3.1 with `Δ = 0`.

*Needs:* §1.2, §1.3, §2.2 (its coupling), §3.1 (for `b = 0`); Tau Ceti
`Kernel.tvToStationary_eq_of_map_apply`, `Kernel.mixingTime_eq_of_map_apply`,
`Kernel.Invariant.map_of_map_apply`, `Kernel.wassersteinEDist_apply_le_mul_edist`,
`Kernel.tvToStationary_le_pow_mul_diam`, `Kernel.mixingTime_le_ceil_log_diam_sub_log_div`,
`Measure.isMarkovKernel_glauber`, `Measure.invariant_glauber`, `TauCeti.wassersteinEDist_le`;
Mathlib `SimpleGraph.fromRel`, `Real.sqrt`, `Finite.instDiscreteTopology`,
`DiscreteMeasurableSpace.toBorelSpace`, `standardBorelSpace_of_discreteMeasurableSpace`.

**Checks.**

- `b = 2`, `k = 1`: `N = 3`, the edges are `{0, 1}` and `{0, 2}`, a path with the root in the
  middle; `b = 2`, `k = 2`: `N = 7` with edges `{0,1}, {0,2}, {1,3}, {1,4}, {2,5}, {2,6}`;
  `b = 1`, `k = 3` is the path `0 − 1 − 2 − 3`.
- The weights `α^{|v| − k}` are at least `1`, not at most `1`: the leaves have weight `1` and the
  root `b^{k/2}`. So the hypothesis `1 ≤ dist x y` for `x ≠ y` of
  `Kernel.tvToStationary_le_pow_mul_diam` holds for `ρ` without rescaling.
- The mixing time, computed exactly from the rational transition matrix, is below the bound: on
  `baryTree 2 1` at `e^β = 1, 6/5, 5/4` it is `3, 4, 4` at `ε = 1/4` (bounds `10, 19, 25`) and
  `11, 15, 16` at `ε = 1/100` (bounds `19, 39, 50`); on `baryTree 2 2` at `β = 0`, where the chain
  is the hypercube walk on seven coordinates, it is `10` at `ε = 1/4` (bound `31`).
- `β ≥ 0` is needed: on `baryTree 2 1` at `e^β = 1/3` the hypothesis holds (`tanh β = −4/5`) and
  the bound at `ε = 1/4` is `⌈(3/(1 + (8/5)√2)) ((3/2) log 3 + log 4)⌉₊ = 3`, while the mixing
  time, computed exactly, is `19`.

### 4.3 Removing edges

Let `G' ≤ G` be graphs on `V`, `r` the number of edges of `G` that are not edges of `G'`
(`(G.edgeFinset \ G'.edgeFinset).card`), `Δ` the maximum degree of `G` and `β ≥ 0`. Prove
`spectralGap_glauber_isingGibbs_le_of_le`:
`π'.glauber.spectralGap π' ≤ exp(2β(Δ + 2r)) · π.glauber.spectralGap π`, where `π` and `π'`
are the Ising laws of `G` and `G'` at `β` (LPW, Proposition 15.8, pp. 221–222, proof printed
there, where it is stated as `1/γ ≤ e^{2β(Δ + 2r)}/γ'` and proved in this form).

Route: removing `r` edges changes the exponent `β Σ σσ` by at most `βr`, so
`e^{−2βr} π'(σ) ≤ π(σ) ≤ e^{2βr} π'(σ)`. By 1.2, for configurations `σ ≠ τ` differing at one
vertex, `κ(σ, τ) ≥ n⁻¹ (1 + e^{2βΔ})⁻¹` and `κ'(σ, τ) ≤ n⁻¹ e^{2βΔ} (1 + e^{2βΔ})⁻¹` (the degrees
of `G'` are at most those of `G`); both vanish on other pairs `σ ≠ τ`. Hence
`π'(σ) κ'(σ, τ) ≤ e^{2β(Δ + r)} π(σ) κ(σ, τ)` for `σ ≠ τ`, and since the Dirichlet form ignores
the diagonal, `κ'.dirichletForm π' f ≤ e^{2β(Δ + r)} κ.dirichletForm π f` for every `f`. For
nonempty `V`, `Kernel.spectralGap_le_of_dirichletForm_le`, with the Markov kernel `κ`
(`Measure.isMarkovKernel_glauber`), the probability measure `π` invariant for it
(`Measure.invariant_glauber`) and `π'` a probability measure charging every configuration
(`TauCeti.gibbs_singleton_pos`), gives the claim with the factor
`⨆ σ, π(σ)/π'(σ) ≤ e^{2βr}`. When `V` is empty there is one configuration, every function has
variance `0`, and both gaps are `0`, the infimum of the empty set in the definition of
`Kernel.spectralGap`.

*Needs:* §1.1, §1.2; Tau Ceti `Kernel.dirichletForm`, `Kernel.spectralGap`,
`Kernel.spectralGap_le_of_dirichletForm_le`, `Measure.isMarkovKernel_glauber`,
`Measure.invariant_glauber`, `TauCeti.gibbs_singleton_pos`; Mathlib `SimpleGraph.edgeFinset`.

**Checks.**

- `G' = G`: the claim reads `γ ≤ e^{2βΔ} γ`. With `β < 0` this fails: on one edge with
  `e^β = 1/3` the gap is `1/10` and `e^{2βΔ} γ = 1/90`.
- `G` one edge and `G'` its two vertices with no edge (`Δ = 1`, `r = 1`) at `e^β = 2`: the
  one-edge chain has the eigenvalues `1, 4/5, 1/5, 0`, so `γ = 1/5`; the chain of `G'` is the
  hypercube walk with `γ' = 1/2`; and `1/2 ≤ e^{6β}/5 = 64/5`. At `β = 0` the chains of `G` and
  `G'` are the same hypercube walk and the inequality is an equality.

### Examples

- Removing the two edges at the root of `baryTree 2 1` leaves three isolated vertices, whose
  Glauber dynamics is the hypercube walk with gap `1/3`; so the path on three vertices has
  `γ ≥ e^{−2β(2 + 4)}/3`.

### Dependencies

§4.1 uses §1.2 and §3.1; §4.2 uses §1.2, §1.3, §2.2 and §3.1; §4.3 uses §1.1 and §1.2.

## Scope and ownership

This roadmap owns: the Ising law of a finite simple graph as a Gibbs law of QuantumOptimization's
energy, the heat-bath formula for its Glauber dynamics, the monotone heat-bath update, Chen's
theorem, the one-step coupling bounds, fast mixing in the regime `Δ tanh β < 1` and its
even-degree form, the complete graph at `α < 1`, the coalescence bound for coupling from the past,
the exact relaxation time of the cycle, the tree bound, and the comparison under removal of
edges.

Left to other roadmaps and to the libraries:

- the Glauber dynamics of an arbitrary law on configurations with its Markov property and
  reversibility, mixing times, spectral gaps and their comparison, path coupling, the hypercube
  walk, and the Glauber dynamics for colourings are MarkovChainMixing (1.2, 1.3, 2.1–2.4, 4.2, 5.3,
  6.1, 6.2); Tau Ceti implements all of these except the hypercube walk, and this roadmap uses
  the library's declarations and restates none;
- Gibbs laws of an energy on a finite set and Dobrushin's ergodicity coefficient are
  SimulatedAnnealing (Layers 1 and 3); spins, the Ising energy and quadratic binary optimization
  are QuantumOptimization (1.1); Tau Ceti implements the Gibbs law, the spins and the Ising
  energy used here; the Hopfield energy and its dynamics are not treated here;
- random mapping representations, coalescence times and the theorem on monotone updates are
  CouplingFromThePast (Layers 1–3), whose scope leaves the Ising model as an example, treated
  here;
- the Hammersley–Clifford theorem is GraphicalModelsAndConditionalIndependence (finite state
  spaces) and MarkovRandomFieldsAndAutoModels (countable and continuous ones), whose 3.2 gives
  the conditional law of the auto-logistic model, the kind of formula 1.2 gives here in spins;
  canonical paths and the comparison of chains by path flows are ComparisonOfMarkovChains, and
  log-Sobolev constants are LogSobolevForMarkovChains; none of these is used here;
- infinite-volume Gibbs specifications are DimerModelsAndLozengeTilings (Layer 4), and quantum
  spin systems are OperatorAlgebraDynamics; both are different objects.

Owned by other roadmaps and not treated here: the low-temperature slow mixing on the complete
graph (`α > 1`) and the mean-field free energy are CurieWeissModel (5.1 and 1.2); Dobrushin's
uniqueness criterion, the FKG inequality, the plus and minus states and Peierls' contour argument
are GibbsMeasuresAndTheIsingModel (3.1, 4.1, 4.2 and 5.2); the Griffiths (GKS) inequalities and
the Lee–Yang theorem are ConstructiveFieldTheoryPhi4 (3.1 and 2.1). Not treated here: external
fields; antiferromagnetic couplings (`β < 0`); fast mixing of general spin systems under a
Dobrushin condition; the lower bound for the cycle by Wilson's method; polynomial relaxation on
trees at every temperature; block dynamics and the ladder graph; the square lattice at low
temperature.

## Exact supplier contracts

### From Mathlib

- `SimpleGraph.adjMatrix` (`Mathlib/Combinatorics/SimpleGraph/AdjMatrix.lean`);
  `SimpleGraph.maxDegree`, `SimpleGraph.degree`, `SimpleGraph.degree_le_maxDegree`,
  `SimpleGraph.neighborFinset`, `SimpleGraph.edgeFinset`
  (`Mathlib/Combinatorics/SimpleGraph/Finite.lean`); `SimpleGraph.fromRel`
  (`Mathlib/Combinatorics/SimpleGraph/Basic.lean`), the symmetric irreflexive closure of a
  relation; `SimpleGraph.cycleGraph` and `SimpleGraph.cycleGraph_neighborSet` (for `n + 2`
  vertices the neighbours of `v` are `v − 1` and `v + 1`)
  (`Mathlib/Combinatorics/SimpleGraph/CycleGraph.lean`).
- `hammingDist`, `Hamming` with its metric (`Hamming.instPseudoMetricSpace`, with the discrete
  topology) and `Hamming.dist_eq_hammingDist` (`Mathlib/InformationTheory/Hamming.lean`).
- `Finite.instDiscreteTopology` (a finite T₁ space is discrete)
  (`Mathlib/Topology/Separation/Basic.lean`); `DiscreteMeasurableSpace.toBorelSpace`
  (`Mathlib/MeasureTheory/Constructions/BorelSpace/Basic.lean`);
  `standardBorelSpace_of_discreteMeasurableSpace` (a countable space with every set measurable is
  standard Borel) (`Mathlib/MeasureTheory/Constructions/Polish/Basic.lean`).
- `MeasureTheory.tvDist` (`Mathlib/MeasureTheory/Measure/TotalVariation/Defs.lean`);
  `ProbabilityTheory.cond` (`Mathlib/Probability/ConditionalProbability.lean`).
- `Matrix.charpoly_reindex` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`) and
  `Matrix.mem_spectrum_iff_isRoot_charpoly` (over a field, the spectrum is the set of roots of the
  characteristic polynomial) (`Mathlib/LinearAlgebra/Matrix/Charpoly/Eigs.lean`).
- `Measure.uniformOfFinset` (`Mathlib/Probability/Distributions/Uniform.lean`); the probability
  measure `volume` on `unitInterval` (`Mathlib/MeasureTheory/Constructions/UnitInterval.lean`);
  `ProbabilityTheory.iIndepFun` (`Mathlib/Probability/Independence/Basic.lean`);
  `ProbabilityTheory.HasLaw` (`Mathlib/Probability/HasLaw.lean`).
- `spectrum`; `Order.height` (`Mathlib/Order/KrullDimension.lean`); `Real.tanh`,
  `Real.tanh_eq` (`tanh x = (e^x − e^{−x})/(e^x + e^{−x})`) and `Real.tanh_lt_one`
  (`Mathlib/Analysis/Complex/Trigonometric.lean`); `Real.add_one_le_exp`
  (`Mathlib/Analysis/Complex/Exponential.lean`); `Real.log_le_log`
  (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`).

### From Tau Ceti

- `TauCeti/Combinatorics/Optimization/QuadraticBinary/Basic.lean`: `TauCeti.spin` (`−1` on
  `true`, `1` on `false`) and `TauCeti.ising` (couplings summed over ordered pairs, plus fields),
  the definitions of QuantumOptimization 1.1.
- `TauCeti/Probability/Distributions/Gibbs/Basic.lean`: `TauCeti.gibbs`, the Gibbs law
  `π_β(x) = exp(−β U x)/Σ_y exp(−β U y)` of an energy on a finite set (the definition of
  SimulatedAnnealing 3.1; `TauCeti.gibbs_eq_sum_smul_dirac` writes it as that weighted sum of point
  masses), `TauCeti.isProbabilityMeasure_gibbs` (on a nonempty set), `TauCeti.gibbs_singleton` (the
  mass of a point) and `TauCeti.gibbs_singleton_pos` (every point has positive mass).
- `TauCeti/Probability/Kernel/Glauber.lean`: `MeasureTheory.Measure.glauber` (the kernel of
  MarkovChainMixing 6.1), `Measure.isMarkovKernel_glauber` and `Measure.invariant_glauber` (for
  nonempty `V` and finite `π`).
- `TauCeti/Probability/MarkovChain/Mixing.lean` (MarkovChainMixing 1.2 and 1.3):
  `Kernel.tvToStationary`, `Kernel.tvBetweenStarts`, `Kernel.mixingTime`,
  `Kernel.tvBetweenStarts_le_two_mul_tvToStationary` (`d̄(t) ≤ 2 d(t)` on a finite space, for a
  finite `π`), `Kernel.tvToStationary_eq_of_map_apply` and `Kernel.mixingTime_eq_of_map_apply`
  (for a measurable equivalence `e` with `(κ x).map e = η (e x)`, `d` and `t_mix` of `κ` for `π`
  equal those of `η` for `π.map e`).
- `TauCeti/Probability/Kernel/Invariance.lean`: `Kernel.Invariant.map_of_map_apply` (a measurable
  `f` with `(κ x).map f = η (f x)` sends `κ`-invariant measures to `η`-invariant ones).
- `TauCeti/Probability/Kernel/Matrix/Transition.lean`: `Kernel.transitionMatrix`
  (`κ.transitionMatrix = κ.toMatrix.map (↑)`, MarkovChainMixing 2.1).
- `TauCeti/Probability/MarkovChain/AbsoluteSpectralGap.lean` (MarkovChainMixing 2.2):
  `Kernel.absSpectralGap`, `Kernel.absSpectralGap_nonneg` (for a Markov kernel),
  `Kernel.absSpectralGap_eq_one_of_subset` (`γ⋆ = 1` when `1` is the only possible eigenvalue)
  and `Kernel.abs_le_one_sub_absSpectralGap` (a real eigenvalue `r ≠ 1` has `|r| ≤ 1 − γ⋆`).
- `TauCeti/Probability/MarkovChain/DirichletForm.lean` (MarkovChainMixing 2.4):
  `Kernel.dirichletForm`, `Kernel.spectralGap` and `Kernel.spectralGap_le_of_dirichletForm_le`
  (for a Markov kernel `κ` with an invariant probability `π`, a probability `π'` charging every
  point and `κ'.dirichletForm π' f ≤ a · κ.dirichletForm π f` for all `f`,
  `κ'.spectralGap π' ≤ (⨆ x, π(x)/π'(x)) · a · κ.spectralGap π`).
- `TauCeti/Probability/MarkovChain/PathCoupling.lean` (MarkovChainMixing 4.2):
  `Kernel.wassersteinEDist_apply_le_mul_edist` (on a finite metric space, for a relation `E` such
  that every other pair of distinct points has a point between them distinct from both, a bound
  `W_p(κ x, κ y) ≤ c · edist x y` with `c : ℝ≥0` and `1 ≤ p` on `E` holds for all pairs),
  `Kernel.tvToStationary_le_pow_mul_diam` (on a bounded, separable, standard Borel pseudometric
  space whose open sets are measurable and whose distinct points are at distance at least `1`, a
  Markov kernel with `W₁(κ x, κ y) ≤ c · edist x y` for all pairs and an invariant probability
  `π` have `d(t) ≤ c^t · diam`) and `Kernel.mixingTime_le_ceil_log_diam_sub_log_div` (under the
  same hypotheses, `c ≤ e^{−α}` with `α > 0` and `ε > 0`:
  `t_mix(ε) ≤ ⌈(log diam − log ε)/α⌉₊`).
- `TauCeti/InformationTheory/Hamming.lean`: `Hamming.one_le_dist_of_ne`, `Hamming.diam_univ_le_card`
  and `Hamming.exists_dist_add_dist_eq_of_dist_ne_one` (words at distance other than `0` and `1`
  have a word between them, distinct from both).
- `TauCeti/InformationTheory/Hamming/MeasurableSpace.lean`: `Hamming.instMeasurableSpace` (the
  discrete σ-algebra on Hamming space) and `MeasurableEquiv.toHamming` (words to Hamming space,
  for a countable type of words with measurable singletons).
- `TauCeti/MeasureTheory/OptimalTransport/Coupling.lean`: `TauCeti.IsCoupling`, a measure on the
  product with the two given marginals.
- `TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Basic.lean`: `TauCeti.wassersteinEDist`
  and `TauCeti.wassersteinEDist_le` (the distance is at most the `L^p` norm of the distance under
  any coupling).

### From TauCetiRoadmap.MarkovChainMixing

- 5.3 `hypercubeWalk`, in Checks only.

### From TauCetiRoadmap.CouplingFromThePast

- 1.1 `backwardMap`; 2.1 `backwardCoalescenceTime`; the Conventions (random mapping
  representations: a jointly measurable `f` with `ρ.map (f x) = κ x`); 3.2
  `measureReal_lt_backwardCoalescenceTime_le_height_mul` (for a monotone random mapping
  representation on a finite partial order with least and greatest elements,
  `P(T > t) ≤ ℓ · d̄(t)`, `ℓ` the height of the greatest element).

## References

- D. A. Levin and Y. Peres, with contributions by E. L. Wilmer, *Markov chains and mixing times*,
  second edition, American Mathematical Society, 2017; the edition made available by the authors
  at pages.uoregon.edu/dlevin/MARKOV/. Used: Section 3.3.5; Section 12.2; Theorem 13.1 and
  Example 13.4; Chapter 15, Sections 15.1–15.4, Theorems 15.1, 15.4(i), 15.5, 15.6, Lemma 15.3
  and Proposition 15.8; Example 22.2; Section 25.2. Theorem 13.1 is attributed there to M.-F. Chen
  (1998), path coupling to Bubley and Dyer (1997), and coupling from the past to Propp and Wilson
  (1996).
- M.-F. Chen, *Trilogy of couplings and general formulas for lower bound of spectral gap*, in
  *Probability towards 2000*, Lecture Notes in Statistics 128, Springer, New York, 1998,
  pp. 123–136, doi:10.1007/978-1-4612-2224-8_7.
- R. Bubley and M. Dyer, *Path coupling: a technique for proving rapid mixing in Markov chains*,
  Proceedings of the 38th Annual Symposium on Foundations of Computer Science, IEEE Computer
  Society, 1997, pp. 223–231, doi:10.1109/SFCS.1997.646111.
- J. G. Propp and D. B. Wilson, *Exact sampling with coupled Markov chains and applications to
  statistical mechanics*, Random Structures & Algorithms 9 (1996), no. 1–2, pp. 223–252,
  doi:10.1002/(SICI)1098-2418(199608/09)9:1/2<223::AID-RSA14>3.0.CO;2-O.
