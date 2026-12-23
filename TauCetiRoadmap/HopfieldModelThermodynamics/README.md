# Roadmap: thermodynamics of the Hopfield model with finitely many patterns

**Summary.** This roadmap studies the Hopfield model at positive temperature with a fixed number
`P` of patterns `ξ^1, …, ξ^P ∈ {±1}^N`: at inverse temperature `β` the spins `σ ∈ {±1}^N` have
probability proportional to `exp((β/2N) Σ_μ (Σ_i ξ^μ_i σ_i)²)`. The overlap `m_N ∈ ℝ^P` has
entries `(1/N) Σ_i ξ^μ_i σ_i`; `ν_N` is the law of the column `(ξ^μ_i)_μ` of a uniform site; for
a law `ν` on `{±1}^P`, `Φ_ν(m) = log 2 + Σ_η ν(η) log cosh(β⟪m, η⟫) − β‖m‖²/2`.

Headline theorems:

- *Hubbard–Stratonovich.* For `β ≥ 0`, the Boltzmann machine with these binary visible units and
  `P` standard Gaussian hidden units coupled by `√(β/N) ξ^μ_i` has the Hopfield law as visible
  marginal, Gaussian hidden units given the visible ones, independent visible units given the
  hidden ones, and total weight `(2π)^{P/2} Z_N(β)`, `Z_N` the sum of
  the weights above.
- *Free energy.* For `β ≥ 0` and `N ≥ 1`, `sup Φ_{ν_N} ≤ (1/N) log Z_N`, and `(1/N) log Z_N` is
  at most `max Φ_{ν_N}` over `[−1, 1]^P` plus `P log(N + 1)/N`; if `ν_N → ν`, then
  `(1/N) log Z_N → sup Φ_ν`.
- *Mattis states.* If `Σ_η ν(η)⟪m, η⟫² ≤ λ‖m‖²` for all `m` and `β ≥ 0`, then `Φ_ν` is at most
  the Curie–Weiss pressure at `βλ`, and if `β > 0` and `βλ ≤ 1` its only maximiser is `0`. For
  uniform `ν`, `P ≥ 1` and `β > 1`, the maximisers are exactly the `2P` points `±m*(β) e_μ`, with
  `m*(β)` the Curie–Weiss spontaneous magnetisation.
- *Overlaps.* If `ν_N → ν`, then for every real `β` the overlaps satisfy a large deviation
  principle at speed `N` with an explicit good rate; for `β > 0` its zeros are the maximisers of
  `Φ_ν`, and for every `ε > 0` the probability that `m_N` is at distance `≥ ε` from them is at
  most `e^{−cN}` for some `c > 0` and all large `N`.
- *Glauber dynamics.* If `P ≥ 1`, `ν_N` tends to the uniform law and `β > 1`, then
  `t_mix(1/4) ≥ e^{rN}` for some `r > 0` and all large `N`. For `N ≥ 1` sites, real symmetric
  couplings `J`, real `β` and `c > 0` with `Σ_{i≠v} tanh|β J_iv| ≤ 1 − c` at every site `v`, the
  dynamics of `∝ exp(β Σ_{i<j} J_ij σ_i σ_j)` has `t_mix(ε) ≤ ⌈N(log N + log(1/ε))/c⌉₊` for every
  `ε > 0`; for the Hopfield law, `c = 1 − |β|P` works when `|β|P < 1`.

The roadmap rests on HopfieldNetworks (Hebbian weights), CurieWeissModel (the one-dimensional
problem), LargeDeviations (Gärtner–Ellis and tilting) and MarkovChainMixing (Glauber dynamics,
bottlenecks, couplings). It extends the fast-mixing bounds of GlauberDynamicsOfTheIsingModel to
real couplings.

Layers: 1, the Hubbard–Stratonovich identity; 2, the free energy and the variational problem;
3, large deviations and concentration of the overlaps; 4, slow mixing (from Layers 2–3) and fast
mixing (by a coupling).

## Conventions

- **Configurations and patterns.** Sites form a finite type `ι` with `N = Fintype.card ι`;
  configurations are `x : ι → Bool` with spins `spin x i` (`−1` when `x i` is true; Tau Ceti's
  `TauCeti.spin`, the spin of QuantumOptimization 1.1). Patterns are `ξ : Fin P → ι → Bool`,
  with `ξ^μ_i = spin (ξ μ) i`. Sequences of systems use `ξ : ∀ N : ℕ, Fin P → Fin N → Bool`, the
  `N`-th system on `Fin N`; no relation between the pattern matrices of different `N` is assumed.
- **The law.** `hopfieldLaw ξ β = gibbs (hopfieldEnergy (hebb ξ) 0) (β / N)`, with Tau Ceti's
  `TauCeti.gibbs` (the Gibbs law of SimulatedAnnealing 3.1) and `hopfieldEnergy`, `hebb` of
  HopfieldNetworks 1.1 and 4.1. The Hebbian weights there carry no factor `1/N` and have zero
  diagonal, so `hopfieldEnergy (hebb ξ) 0 x = PN/2 − ½ Σ_μ (Σ_i ξ^μ_i σ_i)²`; the constant `PN/2`
  cancels in `gibbs`, and `hopfieldLaw ξ β {x} ∝ exp(βN‖overlap ξ x‖²/2)`. The partition function
  `hopfieldPartition ξ β = Σ_x exp(βN‖overlap ξ x‖²/2)` includes the self-couplings: for `N ≥ 1`
  the normaliser of the Gibbs weights `exp(−(β/N) hopfieldEnergy)` is `e^{−βP/2}` times it. When
  `N = 0`, `β/N = 0`, both normalisers are `1` (there is one configuration, of energy `0`), and
  the law is the point mass on the empty configuration.
- **Overlaps and column types.** `overlap ξ x ∈ EuclideanSpace ℝ (Fin P)` has entries
  `(1/N) Σ_i ξ^μ_i σ_i` (and is `0` when `N = 0`). The column type of site `i` is
  `η = (ξ μ i)_μ : Fin P → Bool`, with spin vector `spinVec η`; `columnFreq ξ η` is its frequency
  (`0` when `N = 0`). For weights `ν` on column types,
  `overlapCumulant ν t = Σ_η ν(η) log cosh⟪t, spinVec η⟫` and
  `pressureFunctional ν β m = log 2 + overlapCumulant ν (β m) − β‖m‖²/2`. "Uniform column types"
  means `ν = 2^{−P}` on each of the `2^P` types; then `Σ_η ν(η)⟪m, spinVec η⟫² = ‖m‖²`.
- **Gaussian–binary machine.** Hidden vectors are `z : Fin P → ℝ` with Lebesgue measure; the
  machine's density with respect to counting measure times Lebesgue measure is
  `exp(−‖z‖²/2 + Σ_μ z_μ √(β/N) Σ_i ξ^μ_i σ_i)`. This is the model of Barra–Bernacchia–
  Santucci–Contucci after the rescaling `z ↦ √β z` (their hidden variance is `1/β`) and with the
  Hopfield coupling divided by `N`.
- **Curie–Weiss objects.** `freeEnergy`, `pressure` and `spontaneousMagnetization` are Tau Ceti's
  `TauCeti.CurieWeiss.freeEnergy`, `TauCeti.CurieWeiss.pressure` and
  `TauCeti.CurieWeiss.spontaneousMagnetization`, the objects of CurieWeissModel 1.2:
  `pressure β 0 = max over m ∈ [−1, 1] of (βm²/2 + binEntropy((1 + m)/2))`, and `m*(β)` is the
  largest solution in `[0, 1]` of `tanh(βm) = m`.
- **Large deviations.** Principles are Tau Ceti's `TauCeti.Probability.HasLDP` along `atTop` with
  inverse speed `N ↦ (N : ℝ≥0)⁻¹` (speed `N`); good rate functions and the Legendre transform are
  `TauCeti.Probability.IsGoodRateFunction` and `TauCeti.Probability.legendreRate` (LargeDeviations
  1.1 and 4.1 state the same notions). The principle of RandomMatrices 9.1 at speed `a`, in which
  LargeDeviations states its theorems, is `TauCeti.Probability.HasLDP` along `atTop` at the
  inverse speed `n ↦ (a n)⁻¹` whenever every `a n ≥ 0`: the two definitions then have the same
  lower semicontinuity and the same two bounds. Laws of overlaps are measures on
  `EuclideanSpace ℝ (Fin P)` with its Borel σ-algebra.
- **Dynamics.** `π.glauber`, `κ.tvToStationary π` and `κ.mixingTime π` are Tau Ceti's
  `MeasureTheory.Measure.glauber`, `ProbabilityTheory.Kernel.tvToStationary` and
  `ProbabilityTheory.Kernel.mixingTime`, the objects of MarkovChainMixing 6.1, 1.2 and 1.3: the
  non-lazy heat-bath dynamics that resamples a uniform site from its conditional law, total
  variation normalised as `tvDist/2`, and `t_mix(ε)` the least `t` with `d(t) ≤ ε`.

## Layer 1: the Gaussian–binary machine

### 1.1 The Hubbard–Stratonovich identity

Define `overlap`, `hopfieldPartition`, `hopfieldLaw`, the hidden means
`hiddenMean ξ β x μ = √(β/N) Σ_i ξ^μ_i σ_i(x)`, the visible fields
`visibleField ξ β z i = √(β/N) Σ_μ z_μ ξ^μ_i`, the density `gaussBinaryWeight`, the normalised
joint law `gaussBinaryLaw`, and the two conditional kernels: `hiddenKernel` (given `x`, independent
Gaussians `N(hiddenMean ξ β x μ, 1)`) and `visibleKernel` (given `z`, independent spins with
`P(σ_i = 1) = (1 + tanh(visibleField ξ β z i))/2`).

Prove `gaussBinaryLaw_hubbardStratonovich`: for `β ≥ 0`,

- the total weight is `∫ gaussBinaryWeight = (2π)^{P/2} hopfieldPartition ξ β`;
- `gaussBinaryLaw ξ β = hopfieldLaw ξ β ⊗ₘ hiddenKernel ξ β`: the visible marginal is the
  Hopfield law and the hidden units given `x` are independent Gaussians of variance `1` around
  `√(βN) m_N(x)`;
- read from the hidden side, the law is its hidden marginal followed by `visibleKernel ξ β`;
- the hidden marginal is the law of `hiddenMean ξ β X + G`, with `X` Hopfield and `G` an
  independent standard Gaussian vector of `ℝ^P`.

(Barra–Bernacchia–Santucci–Contucci, arXiv:1105.2790v3, (2)–(3) p. 3, (4)–(5) p. 4 and the
Gaussian identity (9) with (10)–(11), p. 6, in their normalisation; Bovier–Gayrard,
arXiv:cond-mat/9607103, (5.14), p. 36, for the hidden marginal as the Gaussian smoothing of the
overlap law. Proved here at finite `N` with the stated normalisation, `N = 0` and `P = 0`
included.)

Route.

- For fixed `x`, the `z`-integral factors over `μ` (`MeasureTheory.integral_fintype_prod_eq_prod`,
  with `volume` on `Fin P → ℝ` the product measure); each factor is
  `∫ exp(−t²/2 + a t) dt = √(2π) e^{a²/2}` with `a = hiddenMean ξ β x μ` (Mathlib
  `integral_cexp_quadratic`, or `ProbabilityTheory.mgf_gaussianReal` at the standard Gaussian),
  and `Σ_μ a²/2 = (β/2N) Σ_μ (Σ_i ξ^μ_i σ_i)² = βN‖m_N(x)‖²/2`, which uses `√(β/N)² = β/N`, true
  for `β ≥ 0`. Summing over `x` gives the total weight.
- Completing the square, `gaussBinaryWeight ξ β x z = e^{‖a‖²/2} · exp(−‖z − a‖²/2)`, so the
  joint density is the Hopfield weight of `x` times the Gaussian density around `a`; this is the
  first decomposition, and its first marginal is the Hopfield law since `hiddenKernel` is Markov.
  The Hopfield weight is `hopfieldLaw` by the energy identity of the Conventions.
- Given `z`, the density is proportional to `Π_i exp(σ_i visibleField ξ β z i)`, whose
  normalised factors are `(1 + σ_i tanh(visibleField ξ β z i))/2`; this is the second
  decomposition (Bayes on explicit densities).
- The first decomposition writes the hidden vector as `a(X)` plus an independent standard
  Gaussian vector, which is the convolution in the last clause.

**Checks.**

- `N = 2`, `P = 1`, `ξ^1 = (1, 1)`: the overlaps of the four configurations are `1, 0, 0, −1`,
  so `hopfieldPartition = 2e^β + 2` and the total weight is `√(2π)(2e^β + 2)`. The Hebbian
  weight matrix is `[[0, 1], [1, 0]]` and `hopfieldEnergy` at `σ = (1, 1)` is `−1 = PN/2 − ½·2²`.
- `P = 0`: the hidden space is a point, the total weight is `1 · 2^N` and both sides of the first
  clause are `2^N`; the hidden marginal is the point mass.
- `β ≥ 0` is needed: for `β < 0`, `Real.sqrt (β/N) = 0`, so the machine is the uniform law times
  the Gaussian, while for the example above at `β = −1` the Hopfield law gives the aligned
  configurations mass `e^{−1}/(2e^{−1} + 2) ≠ 1/4`. (The antiferromagnetic case needs an
  imaginary coupling.)
- Conditional law of a visible unit: for `N = 1`, `P = 1`, `ξ^1 = (1)`, the density in `σ` is
  `exp(σ √β z)`, so `P(σ = 1 | z) = e^{√β z}/(e^{√β z} + e^{−√β z}) = (1 + tanh(√β z))/2`; with
  the convention of QuantumOptimization this is the value `false`.

The statement uses `hopfieldEnergy` and `hebb` of HopfieldNetworks, the Gibbs law of
SimulatedAnnealing and the spins of QuantumOptimization (Conventions).

*Needs:* HopfieldNetworks §§1.1, 4.1; SimulatedAnnealing §3.1; QuantumOptimization §1.1; Tau Ceti
`TauCeti.spin`, `TauCeti.ising`, `TauCeti.gibbs`; Mathlib
`MeasureTheory.integral_fintype_prod_eq_prod`, `integral_cexp_quadratic`,
`ProbabilityTheory.gaussianReal`, `MeasureTheory.Measure.pi`, `MeasureTheory.Measure.compProd`,
`ProbabilityTheory.Kernel.ofFunOfCountable`, `ProbabilityTheory.Kernel.withDensity`,
`MeasureTheory.Measure.conv`.

### Examples

- One pattern is the Curie–Weiss model (the Mattis gauge). For `P = 1` and `N ≥ 1`, the bijection
  `x ↦ (i ↦ xor (x i) (ξ 0 i))` of configurations multiplies each spin by `spin (ξ 0) i`, so it maps
  `Σ_i spin x i` to `N m_N`, and it pushes `curieWeiss N β 0` of CurieWeissModel 1.1 to
  `hopfieldLaw ξ β` (both laws are `∝ exp(β M²/2N)` in the respective
  variables). It commutes with single-site resampling, so it conjugates the two Glauber
  dynamics, and `hopfieldPartition ξ β = partitionFunction N β 0`. Hence CurieWeissModel 3.1,
  4.1, 4.2 and 5.1 hold verbatim for the one-pattern Hopfield model; the theorems of Layers 2–4
  are their analogues for every `P`.
- The polynomial identity behind the gauge: for `N = 3`, `Σ_σ q^{(ξ·σ)²} = 2q^9 + 6q` for every
  `ξ ∈ {±1}^3`, the same as for `ξ = (1, 1, 1)`.

### Dependencies

1.1 uses HopfieldNetworks 1.1 and 4.1, SimulatedAnnealing 3.1, QuantumOptimization 1.1; the
Examples use CurieWeissModel 1.1, 3.1, 4.1, 4.2, 5.1.

## Layer 2: the free energy with finitely many patterns

### 2.1 The free-energy sandwich and its limit

Define `columnFreq`, `spinVec`, `overlapCumulant` and `pressureFunctional` as in the
Conventions.

- Prove `pressureFunctional_columnFreq_le_log_div`: for `N ≥ 1`, `β ≥ 0` and every `m ∈ ℝ^P`,
  `Φ_{ν_N}(m) ≤ (1/N) log Z_N(β)`, where `ν_N = columnFreq ξ` and `Z_N = hopfieldPartition ξ β`.
- Prove `exists_log_hopfieldPartition_div_le`: for every real `β` some `m` in the cube
  `[−1, 1]^P` has `(1/N) log Z_N(β) ≤ Φ_{ν_N}(m) + P log(N + 1)/N`.
- Prove `tendsto_log_hopfieldPartition_div`: if `columnFreq (ξ N) η → ν(η)` for every column
  type `η`, then for `β ≥ 0`, `(1/N) log Z_N(β) → sup_m Φ_ν(m)`.

(Bovier–Gayrard, §3.1, (3.1)–(3.2), p. 18, note that for a fixed number of patterns the large
deviations of the tilted overlap laws follow from Varadhan's lemma; their p. 3 recalls that for
random patterns with `P/N → 0` the free energy is that of the Curie–Weiss model. Proved here: the
elementary sandwich below replaces Varadhan's lemma.)

Route.

- Product identity: for `t ∈ ℝ^P`, `Σ_x exp(N⟪t, m_N(x)⟫) = Π_i 2 cosh⟪t, c_i⟫`, where `c_i`
  is the spin vector of the column type of site `i`; so, for `N ≥ 1`,
  `(1/N) log Σ_x exp(βN⟪m, m_N(x)⟫) = log 2 + overlapCumulant ν_N (βm)`.
- Lower bound: `‖a‖²/2 ≥ ⟪m, a⟫ − ‖m‖²/2`, applied to `a = m_N(x)` and multiplied by `βN ≥ 0`,
  gives `Z_N ≥ e^{−βN‖m‖²/2} Σ_x exp(βN⟪m, m_N(x)⟫)`.
- Upper bound: group the configurations by the value `m` of `m_N(x)`; each coordinate lies in
  `{−1, −1 + 2/N, …, 1}`, so there are at most `(N + 1)^P` values, all in the cube. For
  `m_N(x) = m`, `βN‖m‖²/2 = βN⟪m, m_N(x)⟫ − βN‖m‖²/2`, so the group of `m` contributes at most
  `exp(N Φ_{ν_N}(m))`; no sign of `β` is used.
- Limit: `Φ_{ν_N} → Φ_ν` uniformly on bounded sets (finitely many column types, and
  `|log cosh u| ≤ |u|`). For `β > 0`, `Φ_ν` tends to `−∞` at infinity, so it attains its
  supremum, and every maximiser satisfies the stationarity equation
  `m = Σ_η ν(η) spinVec η tanh(β⟪m, spinVec η⟫)`, hence lies in the cube. So
  `sup_{ℝ^P} Φ_ν = max over the cube of Φ_ν`, and both halves of the sandwich converge to it; for
  `β = 0` every term with `N ≥ 1` is `log 2`.

**Checks.**

- `N = 1`, `P = 1`: `Z_1 = 2e^{β/2}`. The lower bound reads
  `log 2 + log cosh(βm) − βm²/2 ≤ log 2 + β/2`, true since `log cosh u ≤ |u|` and
  `β|m| − βm²/2 ≤ β/2`. The upper bound at `m = 1` reads
  `log 2 + β/2 ≤ 2 log 2 + log cosh β − β/2`, that is `e^β ≤ e^β + e^{−β}`.
- `β = 0`, `N ≥ 1`: every side is `log 2`, the upper bound up to the term `P log(N + 1)/N`.
- `N ≥ 1` is needed in the lower bound: on no sites `Z = 1`, so `log Z/N = 0`, while
  `Φ_{ν_0}(0) = log 2` (`ν_0 = 0`). The upper bound holds there with `m = 0`, since
  `Φ_{ν_0}(m) = log 2 − β‖m‖²/2`.
- `β ≥ 0` is needed in the lower bound and in the limit: at `N = 1`, `P = 1`, `β = −1`,
  `(1/N) log Z = log 2 − 1/2 < log 2 = Φ(0)`. For the limit, at `P = 1` and `β = −1` every
  `Φ_ν(m) ≥ log 2 + m²/2` is unbounded, so `⨆ Φ_ν` is the junk value `0`, while
  `‖m_N‖² ≤ 1` gives `(1/N) log Z_N ≥ log 2 − 1/2 > 0` for every `N ≥ 1`.
- `P = 1`: by the Mattis gauge of Layer 1, the limit is `pressure β 0`, in agreement with
  CurieWeissModel 3.1 at `h = 0`.

*Needs:* 1.1 (`overlap`, `hopfieldPartition`); Mathlib `Real.cosh_le_exp_half_sq`,
`IsCompact.exists_isMaxOn`.

### 2.2 The variational problem: the Curie–Weiss bound and the Mattis states

- Prove `pressureFunctional_le_pressure`: let `ν ≥ 0` with `Σ_η ν(η) = 1`, let `λ` satisfy
  `Σ_η ν(η)⟪m, spinVec η⟫² ≤ λ‖m‖²` for all `m` (for instance the largest eigenvalue of the
  uncentred second-moment matrix `Σ_η ν(η) spinVec η spinVec ηᵀ`), and `β ≥ 0`. Then
  `pressureFunctional ν β m ≤ pressure (βλ) 0` for every `m`; and if `0 < β` and `βλ ≤ 1`, then
  `pressureFunctional ν β m < log 2 = pressureFunctional ν β 0` for every `m ≠ 0`.
- Prove `isMaxOn_pressureFunctional_uniform_iff`: for uniform column types, `P ≥ 1` and `β > 1`,
  `sup_m Φ(m) = pressure β 0`, and `m` is a maximiser exactly when `m = ±m*(β) e_μ` for some `μ`
  (`EuclideanSpace.single μ (± spontaneousMagnetization β)`), the `2P` Mattis states.

(Bovier–Gayrard, (6.4) and (6.7), p. 40, the Curie–Weiss function, and Lemma 6.3 with
Proposition 6.4, p. 43, which prove a quantitative form in expectation over i.i.d. symmetric
patterns, the minimum attained only at `±x* e_μ`. Proved here: the concavity route below, for
deterministic column-type laws.)

Route.

- One-dimensional duality: for `b ≥ 0`,
  `log 2 + sup_u (log cosh(bu) − bu²/2) = pressure b 0`, and for `b > 0` the two problems have
  the same maximisers. At `b = 0` the suprema are both `log 2`, but every `u` maximises the
  constant left side, while only `m = 0` maximises `binEntropy((1 + m)/2)`. For `b > 0`: at a
  critical point `tanh(bu) = u`, and for `u = tanh h` one has
  `binEntropy((1 + u)/2) = log(2 cosh h) − hu`, so
  `log 2 + log cosh(bu) − bu²/2 = bu²/2 + binEntropy((1 + u)/2)`. Both sides attain their
  suprema at such points: the left one because it tends to `−∞` and its derivative is
  `b(tanh(bu) − u)`, and `pressure b 0 = −min freeEnergy b`, whose minimisers on `[−1, 1]` solve
  `tanh(bm) = m` by CurieWeissModel 2.1 and 2.2. The maximisers are `0` for `0 < b ≤ 1` and
  `±m*(b)` for `b > 1` by CurieWeissModel 2.1
  (`TauCeti.CurieWeiss.setOf_tanh_mul_eq_self_of_le_one`) and 2.2
  (`TauCeti.CurieWeiss.spontaneousMagnetization_spec`).
- Concavity: for `b ≥ 0`, `g(t) = log cosh(b√t)` is concave and nondecreasing on `[0, ∞)`, and
  strictly concave for `b > 0`, since `g′(t) = b tanh(b√t)/(2√t)` and `tanh y / y` is strictly
  decreasing on `(0, ∞)`.
- Jensen (`ConcaveOn.le_map_sum`), with `b = β`:
  `overlapCumulant ν (βm) = Σ_η ν(η) g(⟪m, spinVec η⟫²)`, which is at most
  `g(Σ_η ν(η)⟪m, spinVec η⟫²) ≤ g(λ‖m‖²) = log cosh(β√λ ‖m‖)`, and
  `log cosh(β√λ ‖m‖) − β‖m‖²/2` is the one-dimensional function at inverse temperature `βλ`
  (substitute `w = ‖m‖/√λ`; for `P ≥ 1` the hypothesis at a coordinate vector `m = e_μ`, where
  `⟪e_μ, spinVec η⟫² = 1` for every `η`, gives `1 ≤ λ`, and for `P = 0` the space is a point,
  `Φ_ν = log 2` and `pressure (βλ) 0 ≥ log 2`, its value at `0`).
  This gives the bound. For `0 < β`, `βλ ≤ 1` and `m ≠ 0`, `log cosh y < y²/2`
  for `y ≠ 0` gives the strict inequality.
- Mattis states: for uniform `ν`, `λ = 1`, so `Φ ≤ pressure β 0`, with equality at `±m* e_μ` by
  the one-dimensional duality (only one term of the sum is nonzero there). Equality at `m`
  requires equality in Jensen for the strictly concave `g` (`StrictConcaveOn.lt_map_sum`), so
  `⟪m, s⟫²` takes one value on all `s ∈ {±1}^P`; flipping `s_μ` changes it by
  `±4 m_μ Σ_{ν≠μ} m_ν s_ν`, which forces at most one nonzero coordinate; then the one-dimensional
  maximisers give `±m* e_μ`.

**Checks.**

- Uniform column types, `P = 2`: `⟪m, s⟫²` takes the values `(m_1 + m_2)²` and `(m_1 − m_2)²`,
  each with probability `½`; its mean is `‖m‖²` (so `λ = 1`) and its variance is `4m_1²m_2²`,
  zero exactly on the coordinate axes.
- A mixed state is strictly worse: at `m = (u, u)`, `Φ(m) = log 2 + ½ log cosh(2βu) − βu²`,
  while the Mattis direction of the same norm gives `log 2 + log cosh(√2 βu) − βu²`; the first is
  smaller when `βu ≠ 0` because `2 cosh 2y − 1 < cosh(2√2 y)` for `y ≠ 0` (Taylor coefficients of
  `y^{2k}/(2k)!`: the constant terms are `2 − 1 = 1` and `1`, those of `y²` are `8` and `8`, and
  `2·4^k < 8^k` for `k ≥ 2`). At `βu = 0` the two values agree.
- `λ` is sharp: for two equal patterns the column types are `(1, 1)` and `(−1, −1)` with any
  weights; then `λ = 2` and `Φ(u, u) = log 2 + log cosh(2βu) − (2β)u²/2`, so
  `sup Φ = pressure (2β) 0`, which exceeds `log 2` for `½ < β ≤ 1`: the high-temperature clause
  needs `βλ ≤ 1`, not `β ≤ 1`.
- `0 < β` is needed for uniqueness: at `β = 0`, `Φ ≡ log 2`. `β ≥ 0` is needed in the bound: for
  `β < 0` and `P ≥ 1`, `Φ_ν(m) ≥ log 2 + |β| ‖m‖²/2` is unbounded.
- In the second theorem `1 < β` is the case with Mattis states: for `0 < β ≤ 1`,
  `spontaneousMagnetization β = 0` and the same statement holds with the single maximiser `0` (the
  first theorem with `λ = 1`), and at `β = 0` it fails, every point being a maximiser.
- `1 ≤ P` is needed in the second theorem: for `P = 0` the space is a point, the maximiser is
  `0`, and there are no Mattis states.

The statements use `pressureFunctional` of 2.1 and the Curie–Weiss pressure and spontaneous
magnetisation of CurieWeissModel 1.2; the route uses the mean-field equation of CurieWeissModel 2.1
and 2.2.

*Needs:* §2.1; CurieWeissModel §§1.2, 2.1, 2.2; Tau Ceti `TauCeti.CurieWeiss.pressure`,
`TauCeti.CurieWeiss.spontaneousMagnetization`,
`TauCeti.CurieWeiss.setOf_tanh_mul_eq_self_of_le_one`,
`TauCeti.CurieWeiss.spontaneousMagnetization_spec`; Mathlib `ConcaveOn.le_map_sum`,
`StrictConcaveOn.lt_map_sum`, `Real.binEntropy`, `Real.cosh_le_exp_half_sq`,
`EuclideanSpace.single`.

### Examples

- Random patterns: if `P ≥ 1`, the columns `c_0, c_1, …` are independent and uniform on
  `{±1}^P` and the `N`-th system uses `c_0, …, c_{N−1}`, then almost surely
  `columnFreq → 2^{−P}` for every type (the strong law, `ProbabilityTheory.strong_law_ae`, for
  the indicators of each type), and 2.1 and 2.2 give `(1/N) log Z_N → pressure β 0` for every
  `β ≥ 0`: the free energy of the Curie–Weiss model. For `P = 0` the partition function is
  `2^N`, so the limit is `log 2`, which is smaller than `pressure β 0` when `β > 1`.
- Mean-field equations: for `β > 0` the maximisers of `Φ_ν` solve
  `m = Σ_η ν(η) spinVec η tanh(β⟪m, spinVec η⟫)`, for `P = 1` the Curie–Weiss equation
  `m = tanh(βm)`. At `β = 0` and `P ≥ 1` every `m` maximises `Φ_ν ≡ log 2` while the right side
  is `0`, so the equation fails at every `m ≠ 0`.

### Dependencies

2.1 uses 1.1; 2.2 uses 2.1 and CurieWeissModel 1.2, 2.1, 2.2.

## Layer 3: large deviations and concentration of the overlaps

### 3.1 The large deviation principle of the overlaps

Define `overlapRate ν β m = Λ_ν*(m) − β‖m‖²/2 + sup_y (β‖y‖²/2 − Λ_ν*(y))`, formed in `EReal`
and returned to `ℝ≥0∞`, where `Λ_ν* = legendreRate Λ_ν` is the Legendre transform of
`Λ_ν = overlapCumulant ν`. Prove `hasLDP_overlap`: if `columnFreq (ξ N) η → ν(η)` for every `η`,
then for every real `β` the laws `(hopfieldLaw (ξ N) β).map (overlap (ξ N))` satisfy
`TauCeti.Probability.HasLDP` along `atTop` at inverse speed `1/N` (speed `N`) with rate
`overlapRate ν β`, and the rate is good.

(Bovier–Gayrard, §3.1, (3.1)–(3.2), p. 18, for fixed `P` with a reference to Varadhan's lemma;
the instance here, with the explicit cumulant and the truncation, is proved here.)

Route.

- Uniform reference: under the uniform law of configurations (`hopfieldLaw (ξ N) 0`), the
  factorisation `Σ_x exp(N⟪t, m_N(x)⟫) = Π_i 2 cosh⟪t, c_i⟫` (the first step of the route of 2.1)
  gives `N^{−1} log ∫ exp(N⟪t, m⟫) = overlapCumulant (columnFreq (ξ N)) t` for `N ≥ 1`, which
  tends to `Λ_ν(t)` for every `t`.
- `Λ_ν` is finite, convex, smooth and continuous on `ℝ^P`, so the hypotheses of
  `TauCetiRoadmap.LargeDeviations.gartnerEllis` (LargeDeviations 5.3) hold: `0` is interior to
  `{Λ_ν < ⊤} = ℝ^P`, `TauCetiRoadmap.LargeDeviations.IsEssentiallySmoothSteep Λ_ν` holds with an
  empty frontier, and `Λ_ν` is lower semicontinuous. So the uniform overlap laws satisfy the
  principle of RandomMatrices 9.1 at speed `N` with the rate `Λ_ν*`, which is good by Tau Ceti's
  `TauCeti.Probability.isGoodRateFunction_legendreRate`. Since `log cosh u ≤ |u|`, `Λ_ν(t)` is at
  most the support function `Σ_η ν(η)|⟪t, spinVec η⟫|` of the compact convex set
  `Z_ν = {Σ_η ν(η) a_η spinVec η | a_η ∈ [−1, 1]}`, so `Λ_ν*` is `⊤` off `Z_ν` (separate a point
  from `Z_ν` by some `t` and scale it), and `Z_ν` lies in the cube.
- The overlaps lie in the cube, where `‖m‖² ≤ P`, and so does `Z_ν`. With the bounded
  continuous function `F(m) = (β/2) min(‖m‖², P)`, the Hopfield overlap law is the tilt
  `(uniform overlap law).tilted (N · F)`, because `hopfieldLaw {x} ∝ exp(βN‖m_N(x)‖²/2)`.
- `TauCetiRoadmap.LargeDeviations.LargeDeviationPrinciple.tilted` (LargeDeviations 2.4) gives
  the principle with rate `Λ_ν* − F + sup(F − Λ_ν*)`. Off `Z_ν` both rates are `⊤`, and on it
  `F = β‖·‖²/2`, so the rate is `overlapRate ν β`. Since `N ≥ 0`, this principle at speed `N`
  is `TauCeti.Probability.HasLDP` at inverse speed `(N : ℝ≥0)⁻¹` (Conventions).
- Goodness: `overlapRate ν β` is lower semicontinuous (it is the rate of a principle) and its
  sublevel sets lie in the compact set `Z_ν`, so they are compact.

**Checks.**

- `P = 1`: for every probability vector `ν`, `Λ_ν(t) = log cosh t` and
  `Λ_ν*(m) = ((1 + m)/2) log(1 + m) + ((1 − m)/2) log(1 − m) = log 2 − binEntropy((1 + m)/2)`
  on `[−1, 1]`; then `overlapRate ν β m = freeEnergy β m + pressure β 0`, the rate function of
  CurieWeissModel 1.2 at `h = 0`, for every real `β`, and `⊤` for `|m| > 1`.
- `β = 0`: the rate is `Λ_ν*`, Cramér's rate for a sum of independent symmetric signs with column
  weights `ν`; it vanishes only at `∇Λ_ν(0) = 0`.
- Truncation: for `β ≠ 0` and `P ≥ 1`, `β‖m‖²/2` is not bounded on `ℝ^P`, and the tilting
  theorem would not apply to it; on the cube it agrees with `F`.

The statement uses the Hopfield law and the overlaps of 1.1 and `overlapCumulant` of 2.1, and the
route the product identity of 2.1, the good rate functions and Legendre transform of
LargeDeviations 1.1 and 4.1, the tilting of LargeDeviations 2.4, the Gärtner–Ellis theorem of
LargeDeviations 5.3 and the principle of RandomMatrices 9.1 in which those two are stated.

*Needs:* §§1.1, 2.1; LargeDeviations §§1.1, 2.4, 4.1, 5.3; RandomMatrices §9.1; Tau Ceti
`TauCeti.Probability.HasLDP`, `TauCeti.Probability.IsGoodRateFunction`,
`TauCeti.Probability.legendreRate`, `TauCeti.Probability.isGoodRateFunction_legendreRate`,
`TauCeti.fenchelConjugate`; Mathlib `MeasureTheory.Measure.tilted`.

### 3.2 The zeros of the rate and concentration

Prove `setOf_overlapRate_eq_zero`: if `columnFreq (ξ N) η → ν(η)` for every `η` and `β > 0`, then

- the zeros of `overlapRate ν β` are exactly the maximisers of `pressureFunctional ν β`;
- for every `ε > 0` there is `c > 0` such that for all large `N` the Hopfield probability that
  `m_N` is at distance at least `ε` from the maximisers of `Φ_ν` is at most `e^{−cN}`.

The limit `ν` is a probability vector, and every probability vector on the column types is such a
limit (give `⌊Nν(η)⌋₊` sites the type `η` for each `η` and the remaining sites one fixed type), so
the first clause holds for every probability vector `ν`.

For uniform column types this is concentration on `{0}` for `0 < β ≤ 1` (2.2, first theorem with
`λ = 1`) and on the `2P` Mattis states for `β > 1` and `P ≥ 1` (2.2, second theorem); for
`P = 1` it is CurieWeissModel 4.1 and 4.2 at the level of exponential rates. (Proved here.)

Route.

- With `J(y) = Λ_ν*(y) − β‖y‖²/2`, `overlapRate ν β m = 0` exactly when `m` minimises `J`.
- Fenchel–Young (Tau Ceti `TauCeti.sub_le_fenchelConjugate`): `Λ_ν(βy) + Λ_ν*(y) ≥ β‖y‖²`, so
  `J(y) ≥ −(Φ_ν(y) − log 2) ≥ −(sup Φ_ν − log 2)`.
- If `m` maximises `Φ_ν` (one exists: `Φ_ν` is continuous and, since `Λ_ν(t) ≤ √P ‖t‖`, tends to
  `−∞` at infinity), stationarity gives `∇Λ_ν(βm) = m`. The convex
  differentiable `Λ_ν` lies above its tangent at `βm`, so `⟪s, m⟫ − Λ_ν(s) ≤ ⟪βm, m⟫ − Λ_ν(βm)`
  for every `s`, and Tau Ceti `TauCeti.fenchelConjugate_le` gives equality in Fenchel–Young at
  `(βm, m)`; hence `J(m) = −(sup Φ_ν − log 2)`: `m` minimises `J`.
  Conversely, a minimiser `m` of `J` has `Φ_ν(m) − log 2 ≥ −J(m) = sup Φ_ν − log 2` by the
  Fenchel–Young inequality, so it maximises `Φ_ν`.
- The set `{m | dist(m, argmax Φ_ν) < ε}` is open and, by the first clause, contains every zero
  of the good rate of 3.1, so Tau Ceti's
  `TauCeti.Probability.HasLDP.exists_eventually_measure_compl_le` gives `c > 0` with overlap-law
  mass at most `exp(−c/(1/N)) = e^{−cN}` on its complement `{m | dist(m, argmax Φ_ν) ≥ ε}` for
  all large `N`; that mass is the Hopfield probability of the preimage under `overlap (ξ N)`.

**Checks.**

- `β > 0` is needed in the first clause: for `P ≥ 1` and `β = 0`, `Φ_ν ≡ log 2` has every point
  as a maximiser, while the rate vanishes only at `0` (3.1, Check).
- `P = 1`, `β = 2`: the zeros of `freeEnergy 2 m + pressure 2 0` on `[−1, 1]` are `±m*(2)`
  (CurieWeissModel 2.2), the maximisers of `log 2 + log cosh(2m) − m²` by the duality of 2.2.

The statement uses `pressureFunctional` of 2.1 and the principle of 3.1; the remarks after it and
the second Check use the duality and the maximisers of 2.2.

*Needs:* §§2.1, 2.2, 3.1; Tau Ceti `TauCeti.sub_le_fenchelConjugate`,
`TauCeti.fenchelConjugate_le`, `TauCeti.Probability.HasLDP.exists_eventually_measure_compl_le`;
Mathlib `Metric.infDist`.

### Examples

- Uniform patterns at `β = 3/2`, `P = 3`: the overlap concentrates exponentially fast near the six
  points `±m*(3/2) e_μ`, and near none of the mixed points such as `m*(e_1 + e_2)/√2`.

### Dependencies

3.1 uses 1.1, 2.1, LargeDeviations 1.1, 2.4, 4.1, 5.3 and RandomMatrices 9.1; 3.2 uses 2.1, 2.2
and 3.1.

## Layer 4: the Glauber dynamics

### 4.1 Slow mixing at low temperature

Prove `exp_le_mixingTime_glauber_hopfieldLaw`: if `P ≥ 1`, `columnFreq (ξ N) η → 2^{−P}` for
every `η` and `β > 1`, there is `r > 0` with `⌈e^{rN}⌉₊ ≤ t_mix(1/4)` for
`(hopfieldLaw (ξ N) β).glauber`, for all large `N`. (LPW, Theorem 15.4(ii), p. 218, and
CurieWeissModel 5.1 for `P = 1`. Proved here for every `P ≥ 1`.)

Route. Let `μ_N` be the Hopfield law and
`U = {m | m_0 > 0 and m_0 > |m_ν| for all ν ≠ 0}`, an open cone, and `A = {x | m_N(x) ∈ U}`.

- `μ_N.glauber` is Markov and `μ_N` is invariant (Tau Ceti
  `MeasureTheory.Measure.isMarkovKernel_glauber`, `MeasureTheory.Measure.invariant_glauber`).
- `μ_N(A) ≤ ½`: the global flip `x ↦ !x` preserves `μ_N` (the weight is even in `σ`) and maps `A`
  onto the disjoint set `{m_N ∈ −U}`.
- `μ_N(A) ≥ e^{−δN}` for every `δ > 0` and large `N`: `U` is an open set containing the Mattis
  state `m* e_0`, a zero of the rate (2.2, 3.2), so the lower bound of 3.1 applies.
- A step of the chain changes one spin, hence each overlap coordinate by at most `2/N`. So
  `Q(A, Aᶜ) ≤ μ_N(m_N ∈ K_N)` with `K_N` the set of points of the closure of `U` within distance
  `2√P/N` of its complement. For large `N`, `K_N ∩ [−1, 1]^P` lies in the compact set `K` of
  points of the cube in the closure of `U` within distance `ρ` of `Uᶜ`, where `ρ` is less than
  the distance `m*/√2` (or `m*` when `P = 1`) from `m* e_0` to `Uᶜ`. The other Mattis
  states are not in the closure of `U`, so `K` has positive distance `ε` from the maximisers and 3.2
  gives
  `μ_N(m_N ∈ K) ≤ e^{−cN}` for large `N`.
- With `δ = c/2`, the bottleneck ratio of `A` is at most `e^{−cN/2}`, and the bottleneck bound
  of MarkovChainMixing 3.1, Tau Ceti's
  `ProbabilityTheory.Kernel.one_sub_mul_bottleneckRatioOf_sub_measureReal_le_tvToStationary`
  (`1 − tΦ(A) − π(A) ≤ d(t)` for `π(A) > 0`), gives `d(t) ≥ ½ − t e^{−cN/2} > ¼` for
  `t < e^{cN/2}/4`; take `r < c/2` and use `ProbabilityTheory.Kernel.mixingTime_le_iff`.

**Checks.**

- `β > 1` is needed: at `β = 0` the Hopfield law is uniform and the chain is the hypercube walk,
  with `t_mix(1/4) ≤ ⌈N log(4N)⌉₊` by the Hebbian clause of 4.2 with `c = 1`.
- `P ≥ 1` is needed: for `P = 0` the law is uniform for every `β`, the same walk.
- The statement is given for uniform column types because the route identifies the maximisers of
  `Φ_ν` only in that case (2.2).

The statement uses the distance to stationarity, the mixing time and the Glauber dynamics of
MarkovChainMixing 1.2, 1.3 and 6.1, and the route its bottleneck bound 3.1.

*Needs:* §§2.2, 3.1, 3.2; MarkovChainMixing §§1.2, 1.3, 3.1, 6.1; Tau Ceti
`ProbabilityTheory.Kernel.tvToStationary`, `ProbabilityTheory.Kernel.mixingTime`,
`ProbabilityTheory.Kernel.mixingTime_le_iff`,
`ProbabilityTheory.Kernel.one_sub_mul_bottleneckRatioOf_sub_measureReal_le_tvToStationary`,
`MeasureTheory.Measure.glauber`, `MeasureTheory.Measure.isMarkovKernel_glauber`,
`MeasureTheory.Measure.invariant_glauber`; Mathlib `Nat.ceil_le`.

### 4.2 Fast mixing under a Dobrushin-type condition

Prove `glauber_gibbs_ising_fastMixing`: on a nonempty set `ι` of `N` sites,

- for real couplings `J : Matrix ι ι ℝ`, real `β`, and `c > 0` with
  `Σ_{i ≠ v} tanh|β (J i v + J v i)/2| ≤ 1 − c` for every site `v`, the Glauber dynamics of
  `gibbs (ising (−½ J) 0) β` satisfies `d(t) ≤ N (1 − c/N)^t` for every `t` and
  `t_mix(ε) ≤ ⌈N(log N + log(1/ε))/c⌉₊` for every `ε > 0`;
- the Hebbian case: for `P` patterns and `|β| P < 1`, the same two bounds hold for
  `(hopfieldLaw ξ β).glauber` with `c = 1 − |β| P`.

(LPW, Theorem 15.1, pp. 215–216, for the Ising model on a graph with `β ≥ 0`, proved there by path
coupling. Proved here for real couplings and every real `β`; the Gibbs law depends on `J` only
through `(J + Jᵀ)/2` off the diagonal, which is the matrix in the condition.)

Route.

- Heat-bath formula: with `K = (J + Jᵀ)/2`, `(gibbs (ising (−½ J) 0) β).glauber x` picks a
  uniform site `v` and sets its spin to `1` with probability
  `(1 + tanh(β Σ_{j≠v} K v j σ_j))/2`: the conditional law of `σ_v` is computed from the Gibbs
  weights, in which the diagonal of `J` is a constant.
- Grand coupling: run two copies with the same site and the same uniform number. For two
  configurations differing only at `w`, the spins at `v ≠ w` disagree afterwards with
  probability `|tanh(a + b) − tanh(a − b)|/2 ≤ tanh|b|` with `b = β K v w`, and site `w` agrees
  afterwards; so the expected Hamming distance is at most `1 − c/N`. By the triangle inequality
  along a path of single flips, the expected distance of any pair contracts by `1 − c/N`.
- The coupling bound of MarkovChainMixing 4.1, Tau Ceti's
  `ProbabilityTheory.Kernel.tvToStationary_le_of_isMarkovCoupling` (an invariant probability
  measure `π`, a Markovian coupling `η` in the sense of `ProbabilityTheory.Kernel.IsMarkovCoupling`
  and `P(X_t ≠ Y_t) ≤ r` from every pair give `d(t) ≤ r`), with
  `P(X_t ≠ Y_t) ≤ E dist(X_t, Y_t) ≤ N(1 − c/N)^t` and the invariance
  `MeasureTheory.Measure.invariant_glauber`, gives the first bound.
- `N(1 − c/N)^t ≤ N e^{−ct/N} ≤ ε` once `t ≥ N(log N + log(1/ε))/c`.
- Hebbian case, from the first clause: `hopfieldLaw ξ β` is
  `gibbs (ising (−½ hebb ξ) 0) (β/N)` (as `−0 = 0`), `hebb ξ` is symmetric and its off-diagonal
  entries have modulus at most `P`; so the sum in the condition at inverse temperature `β/N` is
  at most `(N − 1) tanh(|β| P/N) ≤ |β| P`, and `c = 1 − |β| P` works.

**Checks.**

- `N = 2`, `J 0 1 = J 1 0 = a` with `tanh(βa) = ½` (`e^{2βa} = 3`): `c = ½` and the bound is
  `d(t) ≤ 2(¾)^t`. Iterating the 4 × 4 transition matrix in rational arithmetic gives
  `d(0) = 7/8` and `d(t) = ½(¾)^t` for `t ≥ 1`, so `t_mix(1/4) = 3`, against the bound
  `⌈4 log 8⌉₊ = 9`.
- Graphs: for the adjacency matrix of a graph of maximal degree `Δ` and `β ≥ 0`, the sum in the
  condition is `deg(v) tanh β ≤ Δ tanh β`, and the two bounds are those of
  GlauberDynamicsOfTheIsingModel 3.1
  (`TauCetiRoadmap.GlauberDynamicsOfTheIsingModel.glauber_isingGibbs_fastMixing`).
- One pattern: the Hebbian condition reads `|β| < 1`; for `0 ≤ β < 1` this is the
  high-temperature regime of the complete graph in GlauberDynamicsOfTheIsingModel 3.2, transported
  by the Mattis gauge of Layer 1.
- `P = 0`: the law is uniform, `c = 1`, and the bound `N(1 − 1/N)^t` is the coupon-collector
  bound of the hypercube walk.
- `N ≥ 1` is needed: on no sites the Glauber kernel is `(0 : ℝ≥0∞)⁻¹ • 0 = 0`, the zero kernel, so
  `d(1) = tvDist(0, π)/2 = 1/2` while the bound `N(1 − c/N)^t` is `0`; the condition is vacuous,
  and the Hebbian clause fails in the same way at `β = 0`.

The statement uses `hopfieldLaw` of 1.1 and the distance to stationarity, the mixing time and the
Glauber dynamics of MarkovChainMixing 1.2, 1.3 and 6.1, and the route its coupling bound 4.1.

*Needs:* §1.1; MarkovChainMixing §§1.2, 1.3, 4.1, 6.1; Tau Ceti `TauCeti.ising`, `TauCeti.gibbs`,
`ProbabilityTheory.Kernel.tvToStationary`, `ProbabilityTheory.Kernel.mixingTime`,
`ProbabilityTheory.Kernel.mixingTime_le_iff`, `ProbabilityTheory.Kernel.IsMarkovCoupling`,
`ProbabilityTheory.Kernel.tvToStationary_le_of_isMarkovCoupling`,
`MeasureTheory.Measure.glauber`, `MeasureTheory.Measure.invariant_glauber`; Mathlib `hammingDist`,
`Real.tanh`, `Nat.ceil_le`.

### Examples

- The gap between 4.1 and the Hebbian clause of 4.2: for `P ≥ 1` and uniform patterns mixing is
  exponentially slow for `β > 1` and fast for `|β| P < 1`; that clause bounds every off-diagonal
  Hebbian weight by `P` and leaves `1/P ≤ β ≤ 1` open. The first clause of 4.2 can do better. For
  `P = 2`, group the sites by the product `ξ^1_i ξ^2_i` of their two pattern spins: the
  off-diagonal weight `ξ^1_i ξ^1_j + ξ^2_i ξ^2_j` has modulus `2` within a class and is `0`
  across classes. At inverse temperature `β/N`, the sum in the condition at a site of a class of
  size `k` is `(k − 1) tanh(2|β|/N) ≤ 2|β|(k − 1)/N`. When the column frequencies tend to the
  uniform law both class proportions tend to `½`, so for every `0 ≤ β < 1` the first clause gives
  fast mixing for all large `N` with `c = (1 − β)/2`; `β = 1` is not settled.

### Dependencies

4.1 uses 2.2, 3.1, 3.2 and MarkovChainMixing 1.2, 1.3, 3.1, 6.1, and 4.2 in Checks; 4.2 uses 1.1
and MarkovChainMixing 1.2, 1.3, 4.1, 6.1 and, in Checks, GlauberDynamicsOfTheIsingModel 3.1, 3.2.

## Scope and ownership

This roadmap owns the Hopfield model at positive temperature with a fixed number of patterns: the
Gaussian–binary machine and its Hubbard–Stratonovich identity, the free energy at finite `N` and
in the limit, the variational problem and the Mattis states, the large deviations and the
concentration of the overlaps, and the mixing of the Glauber dynamics of the Hopfield law at low
and at high temperature, together with the fast-mixing bound for real couplings.

Stated by other roadmaps and used here:

- HopfieldNetworks owns the Hopfield energy and the Hebbian weights (1.1, 4.1), which are copied,
  and the retrieval of patterns at zero temperature (4.1–4.2), which is not restated. It notes
  that the stochastic network at inverse temperature `β` is the Glauber dynamics of the Gibbs law
  of the Hopfield energy and does not restate it, and its scope leaves out the
  statistical-mechanics storage capacity of the Hebb rule for random patterns and Boltzmann
  machines.
- CurieWeissModel owns the Curie–Weiss law, its pressure, rate function and spontaneous
  magnetisation (1.2) and the mean-field equation (2.1–2.2); through the Mattis gauge (Examples
  of Layer 1) its thermodynamic limit, concentration and slow mixing (3.1, 4.1, 4.2, 5.1) imply
  the one-pattern cases of the limit in 2.1 (with the duality of 2.2), of the concentration
  clause of 3.2 and of 4.1 here.
- GlauberDynamicsOfTheIsingModel owns the heat-bath formula and the fast-mixing bounds for the
  Ising model on graphs (1.2, 3.1, 3.2); 4.2 extends the bounds of 3.1 to real couplings and
  every real `β`, and recovers them on graphs (Check).
- MarkovChainMixing owns the Glauber dynamics, mixing times, the bottleneck bound and couplings
  (1.2, 1.3, 3.1, 4.1, 6.1); LargeDeviations owns the Gärtner–Ellis theorem and exponential
  tilting (2.4, 5.3), and lists statistical-mechanics applications (the Curie–Weiss model,
  equivalence of ensembles) beyond its scope; 3.1 is an application of that kind.
  RandomMatrices 9.1 owns the definition of the large deviation principle; SimulatedAnnealing
  3.1 owns the Gibbs law and QuantumOptimization 1.1 the spins and the Ising energy.
- Tau Ceti already has the definitions of these roadmaps that the statements use (spins, Ising
  energy, Gibbs law, Glauber dynamics, distance to stationarity, mixing time, the Curie–Weiss
  free energy, pressure and spontaneous magnetisation, large deviation principles, good rate
  functions, the Legendre transform) and the cited mean-field-equation, bottleneck, coupling and
  exponential-decay results; they are used from there (Exact supplier contracts). The
  Gärtner–Ellis theorem and exponential tilting are not in Tau Ceti and are cited from
  LargeDeviations.

Not treated here: an unbounded number of patterns (`P/N → α > 0`), the replica-symmetric
solution and storage capacity, the fluctuations of the overlaps, random patterns beyond the
almost-sure frequencies of the Examples of Layer 2, binary hidden units (Tau Ceti's restricted
Boltzmann machines, `TauCeti.RestrictedBoltzmannMachine.energy`), mean-field
approximations of general graphical models, infinite-volume Gibbs measures, and every algorithm,
program and running time.

The Gaussian identity behind 1.1, for each configuration, and some ingredients of the routes of
Layer 2 are proved, in Talagrand's normalisation, in M. Cipollina's SpinGlass repository
(*Prior formalization* below).

**Prior formalization.**
[SpinGlass](https://github.com/or4nge19/SpinGlass) by Matteo Cipollina (Apache-2.0; main branch
read at commit dc1d382, Lean 4.34.0-rc2) formalizes Talagrand's *Mean Field Models for Spin
Glasses*; its Hopfield files `SpinGlass/Hopfield.lean`, `HopfieldConvolution.lean`,
`Hopfield/Psi.lean`, `HopfieldPsiDeriv.lean` and `HopfieldFixedPoint.lean` follow Talagrand
Vol. I, §4.2–4.3. No Lean file of the repository contains `sorry` or an axiom, and its root
module imports these files. The setting differs from this roadmap's: configurations are
`Fin N → Bool`, there are `M` patterns, its energy (also called hopfieldEnergy there, with `β`
and `N` inside) is `−(βN/2)‖m(σ)‖²`, so that its partition function `Z`, the sum of the Gibbs
weights `exp((βN/2)‖m(σ)‖²)`, is `hopfieldPartition` here, the Gaussian has variance `1/(βN)`
on `Fin M → ℝ` (Talagrand's scaling), and an external field `h` acts along one pattern `k₀`.
Proved there, by section of this roadmap:

- 1.1: for `β ≥ 0` and each configuration, `exp(−H(σ)) = ∫ exp(√(βN)⟪m(σ), z⟫) dγ(z)` with `γ`
  the standard Gaussian (hubbardStratonovich_hopfield, from hubbardStratonovich_stdGaussian;
  hubbardStratonovich_talagrandGaussian in Talagrand's scaling). Summed over `σ`, these Gaussian
  probability integrals give `Z`; the total weight of the first clause, taken against Lebesgue
  measure, is `(2π)^{P/2} Z` (for `P = 1` each Gaussian integral is `1/√(2π)` times the Lebesgue
  integral `∫ exp(−z²/2 + √(βN) m z) dz`). Talagrand's Lemma 4.2.1: the overlap law of the
  Gibbs measure convolved with that Gaussian has Lebesgue density proportional to `exp ψ(z)`,
  `ψ(z) = −(Nβ/2)‖z‖² + Σ_i log cosh(β η_i·z + h)`
  (hopfieldConvolution_overlapImage_talagrandGaussian_eq_withDensity_psi), assuming the pattern
  `k₀` constant (IsConstantPattern). At `h = 0` and for `βN > 0`, the image of that convolution
  under the scaling `z ↦ √(βN) z` is the hidden marginal of the fourth clause, here with its
  density. The joint machine, the two conditional kernels and the decompositions of the second
  and third clauses are not there.
- 2.1, ingredients of the route only: the factorization `Σ_σ exp(Σ_i a_i σ_i) = Π_i 2 cosh a_i`
  (sum_exp_sum_spin, sum_exp_hopfield_linear_eq_two_pow_mul_exp_sum_log_cosh). At `h = 0`,
  `ψ(m)/N = Φ_{ν_N}(m) − log 2`, and for it: a global maximiser for `β > 0`
  (exists_maximizer_hopfieldPsi, from tendsto_hopfieldPsi_cocompact_atBot), a maximiser on the
  cube (exists_isMaxOn_hopfieldPsi_Icc), and the stationarity equation at a local maximum, which
  puts it in the cube (hopfieldPsi_coord_eq_of_isLocalMax, abs_coord_le_one_of_isLocalMax). The
  sandwich and the limit are not there.
- 2.2, ingredients only: a critical point of `ψ` on the axis of `k₀` solves `m = tanh(βm + h)`
  (fixedPoint_tanh_of_hopfieldPsi_critical_on_axis), and the largest solution in `[−1, 1]`
  (hopfield_mStar). The Curie–Weiss bound and the characterisation of the maximisers are not
  there.
- 3.1, 3.2, 4.1 and 4.2 are not there. The index `SpinGlass/Talagrand/MainResults.lean` lists the
  Hopfield localization theorems (Talagrand Vol. I, Theorem 4.3.2; Vol. II, Theorem 10.3.1),
  whose first is a random-pattern analogue of the concentration in 3.2, as outstanding. Older
  branches (e.g. `Refactor`, commit c001b46) record it, unproved, as the `Prop`
  HopfieldLocalizationLumps in `SpinGlass/HopfieldLocalization.lean`, for the annealed overlap
  law under a pattern prior.

Two neighbouring repositories touch Layer 4 qualitatively. HopfieldNet2 (a fork, with
M. Cipollina's additions, of M. Karatarakis's HopfieldNet; commit 2be5b57) proves, for Hopfield
and Boltzmann networks at positive temperature, detailed balance of the Gibbs sampler, and that
the random-scan sampler has the Boltzmann law as its unique stationary law and converges to it
(`NeuralNetwork/NeuralNetwork/Ergodicity.lean`, RSrow_stationary_unique_eq_πBoltzVec;
`ErgodicityR.lean`, distribution_converges_to_stationary). M. Cipollina's
[MCMC](https://github.com/or4nge19/MCMC) (commit 581afc0) proves convergence of finite chains
through the Dobrushin coefficient. Neither has a mixing-time bound. Nothing in this roadmap's
files was taken from these repositories.

## Exact supplier contracts

### From Mathlib

- `integral_cexp_quadratic` (`∫ exp(b x² + c x + d) = (π/−b)^{1/2} exp(d − c²/(4b))` for
  `Re b < 0`); `ProbabilityTheory.gaussianReal` and `ProbabilityTheory.mgf_gaussianReal`
  (`Mathlib/Probability/Distributions/Gaussian/Real.lean`);
  `MeasureTheory.integral_fintype_prod_eq_prod` (integral of a product over `Measure.pi`,
  `Mathlib/MeasureTheory/Integral/Pi.lean`);
  `MeasureTheory.Measure.pi`, `MeasureTheory.Measure.compProd`, `MeasureTheory.Measure.conv`,
  `MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.count`,
  `MeasureTheory.Measure.tilted`; `ProbabilityTheory.Kernel.ofFunOfCountable`,
  `ProbabilityTheory.Kernel.withDensity` (for an s-finite kernel), `ProbabilityTheory.Kernel.const`.
- `ConcaveOn.le_map_sum` and `StrictConcaveOn.lt_map_sum` (Jensen, with strict inequality when two
  points differ and all weights are positive) (`Mathlib/Analysis/Convex/Jensen.lean`);
  `Real.cosh_le_exp_half_sq` (`cosh x ≤ exp(x²/2)`); `Real.tanh`; `Real.binEntropy`;
  `IsCompact.exists_isMaxOn`; `Metric.infDist`; `EuclideanSpace.single`, `WithLp.toLp`.
- `MeasureTheory.tvDist`; `hammingDist` (`Mathlib/InformationTheory/Hamming.lean`); `Nat.ceil_le`;
  `ProbabilityTheory.strong_law_ae` (`Mathlib/Probability/StrongLaw.lean`, Examples).

### From Tau Ceti

- `TauCeti.spin` and `TauCeti.ising`
  (`TauCeti/Combinatorics/Optimization/QuadraticBinary/Basic.lean`), the objects of
  QuantumOptimization 1.1; `TauCeti.gibbs` (`TauCeti/Probability/Distributions/Gibbs/Basic.lean`),
  the Gibbs law `∝ exp(−βU)` of SimulatedAnnealing 3.1 on a finite type.
- `MeasureTheory.Measure.glauber`, `MeasureTheory.Measure.isMarkovKernel_glauber` (an instance:
  a nonempty site set and a finite measure) and `MeasureTheory.Measure.invariant_glauber` (the
  same hypotheses: `π` is invariant) (`TauCeti/Probability/Kernel/Glauber.lean`), the objects of
  MarkovChainMixing 6.1.
- `ProbabilityTheory.Kernel.tvToStationary`, `ProbabilityTheory.Kernel.mixingTime` and
  `ProbabilityTheory.Kernel.mixingTime_le_iff` (finite state space with measurable singletons,
  Markov kernel: `t_mix(ε) ≤ t ↔ d(t) ≤ ε`) (`TauCeti/Probability/MarkovChain/Mixing.lean`),
  MarkovChainMixing 1.2 and 1.3;
  `ProbabilityTheory.Kernel.one_sub_mul_bottleneckRatioOf_sub_measureReal_le_tvToStationary`
  (finite state space with measurable singletons, Markov kernel, invariant probability measure
  `π`, `0 < π(A)`: `1 − t Φ(A) − π(A) ≤ d(t)`) (`TauCeti/Probability/MarkovChain/Bottleneck.lean`),
  MarkovChainMixing 3.1; `ProbabilityTheory.Kernel.IsMarkovCoupling`
  (`TauCeti/Probability/MarkovChain/Coupling/Basic.lean`) and
  `ProbabilityTheory.Kernel.tvToStationary_le_of_isMarkovCoupling` (finite state space with
  measurable singletons, invariant probability measure, a Markovian coupling whose coordinates
  differ at time `t` with probability at most `r` from every pair: `d(t) ≤ r`)
  (`TauCeti/Probability/MarkovChain/Coupling/Mixing.lean`), MarkovChainMixing 4.1.
- `TauCeti.CurieWeiss.freeEnergy`, `TauCeti.CurieWeiss.pressure` and
  `TauCeti.CurieWeiss.spontaneousMagnetization` (`TauCeti/Probability/CurieWeiss/FreeEnergy.lean`),
  CurieWeissModel 1.2; `TauCeti.CurieWeiss.setOf_tanh_mul_eq_self_of_le_one` (`β ≤ 1`: the only
  solution of `tanh(βm) = m` is `0`) and `TauCeti.CurieWeiss.spontaneousMagnetization_spec`
  (`β > 1`: `0 < m* < 1`, solutions `{−m*, 0, m*}`, minimisers of `freeEnergy β` on `[−1, 1]`
  exactly `±m*`) (`TauCeti/Probability/CurieWeiss/MeanFieldEquation.lean`), CurieWeissModel 2.1
  and 2.2.
- `TauCeti.Probability.HasLDP` and `TauCeti.Probability.IsGoodRateFunction`
  (`TauCeti/Probability/LargeDeviations/Basic.lean`);
  `TauCeti.Probability.HasLDP.exists_eventually_measure_compl_le` (a good rate and an open set
  containing every zero of the rate: some `c > 0` has `μ_i(Uᶜ) ≤ exp(−c/ε_i)` eventually)
  (`TauCeti/Probability/LargeDeviations/RateFunction.lean`), in the route of 3.2;
  `TauCeti.Probability.legendreRate` and `TauCeti.Probability.isGoodRateFunction_legendreRate`
  (finite dimension, `0` interior to `{Λ < ⊤}`: the Legendre transform is a good rate)
  (`TauCeti/Probability/LargeDeviations/LegendreRate.lean`), the objects of LargeDeviations 1.1
  and 4.1.
- `TauCeti.fenchelConjugate` (`TauCeti/Analysis/Convex/Conjugate.lean`), inside `legendreRate`;
  `TauCeti.sub_le_fenchelConjugate` (the Fenchel–Young inequality
  `B x y − f x ≤ fenchelConjugate B f y`) and `TauCeti.fenchelConjugate_le` (a bound on every
  term bounds the conjugate), same file, in the route of 3.2.

### From TauCetiRoadmap.LargeDeviations

- 2.4 `TauCetiRoadmap.LargeDeviations.LargeDeviationPrinciple.tilted` (probability measures,
  `OpensMeasurableSpace`, `a → ∞`, `F` bounded continuous: the tilted laws satisfy the principle
  with rate `(I − F + sup(F − I)).toENNReal`).
- 5.3 `TauCetiRoadmap.LargeDeviations.IsEssentiallySmoothSteep` and
  `TauCetiRoadmap.LargeDeviations.gartnerEllis` (finite-dimensional inner product space with
  Borel σ-algebra, probability measures, `a → ∞`, pointwise limit `Λ` of the scaled logarithmic
  moment generating functions, `0` interior to `{Λ < ⊤}`, `Λ` essentially smooth and lower
  semicontinuous: the good rate `legendreRate Λ` and the principle).
- Both are stated for the principle of RandomMatrices 9.1 (`a n`-speed form), which the
  Conventions translate to `TauCeti.Probability.HasLDP`; 1.1 and 4.1 state the good rate
  functions and the Legendre transform that Tau Ceti provides.

### From TauCetiRoadmap.RandomMatrices

- 9.1 the large deviation principle at speed `a`, the form of the LargeDeviations statements
  above.

### From TauCetiRoadmap.CurieWeissModel

- 1.2, 2.1, 2.2: the objects and results listed under Tau Ceti; 1.1, 3.1, 4.1, 4.2, 5.1 in
  Examples and Checks.

### From TauCetiRoadmap.HopfieldNetworks

- 1.1 `hopfieldEnergy` and 4.1 `hebb` (copied); 4.2 retrieval, named in the scope only.

### From TauCetiRoadmap.MarkovChainMixing

- 1.2, 1.3, 3.1, 4.1, 6.1: the objects and results listed under Tau Ceti; 5.3 the hypercube walk
  (named in Checks).

### From TauCetiRoadmap.GlauberDynamicsOfTheIsingModel

- 3.1 `TauCetiRoadmap.GlauberDynamicsOfTheIsingModel.glauber_isingGibbs_fastMixing` and 3.2
  `TauCetiRoadmap.GlauberDynamicsOfTheIsingModel.mixingTime_glauber_isingGibbs_top_le`, in Checks
  only.

### From TauCetiRoadmap.SimulatedAnnealing

- 3.1 the Gibbs law, provided by `TauCeti.gibbs`.

### From TauCetiRoadmap.QuantumOptimization

- 1.1 the spins and the Ising energy, provided by `TauCeti.spin` and `TauCeti.ising`.

## References

- A. Barra, A. Bernacchia, E. Santucci and P. Contucci, *On the equivalence of Hopfield networks
  and Boltzmann machines*, Neural Networks 34 (2012), 1–9, doi:10.1016/j.neunet.2012.06.003;
  arXiv:1105.2790v3, the version read. Used: (2)–(5),
  pp. 3–4; (8)–(11), p. 6.
- A. Bovier and V. Gayrard, *Hopfield models as generalized random mean field models*,
  arXiv:cond-mat/9607103. Used: p. 3; §3.1, (3.1)–(3.2), p. 18; (5.14), p. 36; (6.4), (6.7),
  p. 40; Lemma 6.3 and Proposition 6.4, p. 43 (printed page numbers of the arXiv version).
- D. A. Levin and Y. Peres, with contributions by E. L. Wilmer, *Markov chains and mixing times*,
  second edition, American Mathematical Society, 2017; the edition made available by the authors.
  Used: Theorem 15.1, pp. 215–216; Theorem 15.4, p. 218.
- M. Talagrand, *Mean Field Models for Spin Glasses*, Vols. I and II, Springer, 2011; cited
  second-hand, through the locators of the SpinGlass repository. Used: Vol. I, §4.2–4.3,
  Lemma 4.2.1, Theorem 4.3.2; Vol. II, Theorem 10.3.1.
