# Roadmap: random perceptrons, their free energy and their capacity

**Summary.** A perceptron with `N` inputs stores `M` random patterns `g_1, …, g_M ∈ ℝ^N` when a
single vector `y` satisfies all the linear constraints `N^{−1/2} ⟪g_k, y⟫ ≥ κ`. Here `κ` is the
margin. The patterns have independent standard Gaussian entries, and `y` is either a vertex of the
cube `{−1, 1}^N` (the Ising perceptron) or a point of the sphere of radius `√N` (the spherical
perceptron). Two questions organise the subject. The first is the *capacity*: the largest load
`α = M/N` at which solutions still exist with high probability. The second is the *free energy*:
for a log-potential `f`, the limit of `p_N(f) = N^{−1} log ∫ exp Σ_k f(S_k(y)) dμ_N(y)`, where
`S_k(y) = N^{−1/2} ⟪g_k, y⟫` and `μ_N` is the uniform probability on the configurations. A hard
constraint is the limit of soft potentials `f`, and the free energy then counts solutions.

The headline theorems are these.

- *Counting (Cover, Wendel).* On the sphere at margin `0`, `M` Gaussian patterns admit a solution
  with probability `2^{1−M} Σ_{j<N} binom(M − 1, j)`. So the capacity is `2`: solutions exist with
  high probability when `α < 2`, and with vanishing probability when `α > 2`.
- *Gardner's capacity of the sphere.* For every `κ ≥ 0`, the spherical capacity is
  `α_c(κ) = 1/E((κ − G)₊²)`, by Gordon's comparison inequality and convex duality (Stojnic).
- *Small load (Talagrand).* For a smooth bounded `f` and a small load, the Ising perceptron is
  replica-symmetric. The overlap of two replicas concentrates at the solution `q` of a fixed-point
  equation, `E p_N(f)` equals an explicit functional up to `C/N`, and `p_N(f)` has Gaussian
  fluctuations of order `N^{−1/2}`.
- *Gardner's volume formula (Shcherbina–Tirozzi).* For `κ ≥ 0` and `α < α_c(κ)`, the fraction of
  the sphere that satisfies all the constraints is `e^{N(GD(α, κ) + o(1))}`, with an explicit
  replica-symmetric `GD`.
- *The variational formula for the Ising perceptron.* For every bounded Borel `f` and every
  `α ≥ 0`, `p_N(f)` converges in probability to `inf_q (α V_f(q) + S(q))`. The infimum is over
  nondecreasing paths `q : (0, 1) → [0, 1]`, `V_f` is a Parisi-type recursion for one pattern and
  `S` is the entropy of the cube.
- *The spherical perceptron at every margin.* The same kind of variational formula holds on the
  sphere, and it gives the spherical capacity for negative margins, where the solution space is not
  convex.
- *The capacity of the Ising perceptron.* The capacity has a sharp threshold sequence, which does
  not depend on the law of the disorder within the subgaussian class (Nakajima–Sun). It is at most
  `(1 + log 2)/2 ≈ 0.8466` with high probability (Altschuler–Tikhomirov). Under explicit numerical
  conditions on functions of one and two real variables, it converges to the Krauth–Mézard value
  `α⋆ ≈ 0.8331` (Ding–Sun for the lower bound, Huang for the upper bound).

Several of these results come from unrefereed preprints: the two 2026 OpenAI papers, the 2026
papers of Fu and Sohn and of Aronow and Lopatto, Stojnic's 2013 papers on the Gardner problem, the
capacity bound of Altschuler and Tikhomirov, Nakajima's uniqueness theorem for the Krauth–Mézard
saddle point, Shmalo's verification of the numerical conditions, and the papers of Chen, Issa and
Mourrat, of Ho and of Chen and Mourrat. The References mark every unrefereed source.

The main suppliers are Tau Ceti, for the spins, Gibbs laws, Gaussian integration by parts and
comparison, and the Gaussian concentration inequalities; SherringtonKirkpatrickModel, for the
overlap, the Ghirlanda–Guerra identities, Ruelle cascades and ultrametricity; and
StochasticCalculus, for the stochastic control form of the Parisi functional. Exact supplier
contracts lists every supplier.

The layers follow the headlines.

- Layer 1 defines both models and proves what holds at every size: the law of the fields, the
  first moment of the number of solutions, concentration of the pressure, Gaussian integration by
  parts for replicas, and universality in the disorder.
- Layer 2 counts: Cover's and Wendel's theorems, and Gardner's capacity of the sphere for `κ ≥ 0`.
- Layer 3 is the Ising perceptron at small load, after Talagrand's Chapter 2.
- Layer 4 is the spherical perceptron at positive temperature and Gardner's volume formula, after
  Talagrand's Chapter 3 and Shcherbina–Tirozzi.
- Layer 5 proves the variational formula for the Ising perceptron.
- Layer 6 proves the variational formula for the spherical perceptron and the capacity at
  negative margins.
- Layer 7 is about the capacity of the Ising perceptron without conjectures: the sharp threshold
  sequence, universality, the upper bound `(1 + log 2)/2`, and the hard-constraint form of the
  variational formula.
- Layer 8 builds approximate message passing with its state evolution, and proves that the
  capacity is `α⋆` under the conditions of Ding–Sun and Huang, together with the
  Almeida–Thouless condition that the proof of Ding–Sun also needs.

Layer 1 needs no other layer of this roadmap. Layers 2 and 3 need only Layer 1. Layer 4 needs
Layers 1 and 2, Layer 5 needs Layers 1 and 3, and Layer 6 needs Layers 1, 2, 4 and 5. Layer 7
needs Layers 1, 4 and 5, and Layer 8 needs Layers 1 and 7.

## Conventions

- **Size and load.** `N ≥ 1` is the number of coordinates and `M ≥ 0` the number of patterns.
  An asymptotic statement takes a sequence `M = M_N` with `M_N/N → α`, the load. A statement that
  a source makes for `M = ⌊αN⌋` is stated for such sequences when the two forms agree (§7.1).
  There are `N` coordinates, never `N + 1` as in some of the sources.
- **Configurations.** Both priors live on `E_N = EuclideanSpace ℝ (Fin N)`. An Ising configuration
  is `x : Fin N → Bool`, with spins `σ_i = spin x i` (Tau Ceti `TauCeti.spin`: `−1` when `x i` is
  true and `1` otherwise), embedded as `spinVec x : E_N`. A spherical configuration is a point of
  the sphere of radius `√N` in `E_N`, so both kinds have norm `√N`. The overlap of `y, y' : E_N` is
  `⟪y, y'⟫/N`; on the cube it is the `overlap` of SherringtonKirkpatrickModel §1.1.
- **Patterns and fields.** The patterns are `g : Fin M → Fin N → ℝ`, with the pattern index
  first, independent standard Gaussian entries unless a section says otherwise, and the field of
  pattern `k` at `y` is `S_k(y) = N^{−1/2} Σ_i g_{k,i} y_i`. An infinite sequence of patterns is
  `g : ℕ → Fin N → ℝ`, and `g↾M = fun k : Fin M ↦ g k` is its first `M` rows. `G` and `z` are
  standard Gaussian variables independent of everything else.
- **Prior and pressure.** The prior `μ_N` is the uniform probability measure on the configurations:
  `cubeLaw N` on the cube, `sphereUniform N` on the sphere (§1.1). For a log-potential
  `f : ℝ → ℝ`, the pressure is `p_N(f) = N⁻¹ log ∫ exp Σ_{k<M} f(S_k(y)) dμ_N(y)`, a random
  variable, and `E p_N(f)` is its mean. This is the normalisation of both OpenAI papers. Talagrand
  sums over configurations instead, so his `p_{N,M}(u)` is `log 2 + E p_N(u)` (§1.1).
- **Gibbs law and replicas.** The Gibbs law is the tilt `μ_N.tilted (fun y ↦ Σ_k f(S_k(y)))`
  (Mathlib `MeasureTheory.Measure.tilted`). On the cube it is the image of
  `TauCeti.gibbs (fun x ↦ −Σ_k f(S_k(spinVec x))) 1` (§1.1). `⟨·⟩` is the average under products of
  the Gibbs law, `ν(·) = E⟨·⟩`, replicas are `y¹, y², …`, numbered from `1`, and
  `R_{l,l'}` is the overlap of replicas `l` and `l'`.
- **Constraints and solutions.** A constraint set is a measurable `C ⊆ ℝ`, and pattern `k` is
  satisfied at `y` when `S_k(y) ∈ C`. The half-space constraint of margin `κ ∈ ℝ` is
  `C = Set.Ici κ`, and `κ` in place of `C` means `Set.Ici κ`. Solutions are counted or measured
  (`solutions`, `isingSolutions`, `criticalNumber` in §1.1); no potential takes the value `−∞`. The
  capacity at margin `κ` is the critical number `M_N(κ)`, the largest `M` with a solution.
- **Gaussian tail.** `G` is a standard Gaussian variable, `φ` its density, `Φ` its distribution
  function, `Ψ(x) = P(G ≥ x) = 1 − Φ(x)` its tail and `ℰ = φ/Ψ` the inverse Mills ratio. The
  letters `φ`, `Φ`, `Ψ` and `ℰ` have no other meaning in this roadmap.
- **Constants.** A constant named `C(…)` or `K(…)` depends only on the arguments displayed and is
  chosen before `N`, `M` and the random variables.
- **Translation of the sources.** The tags are those of the References. `T` writes `g_{i,k}` for
  our `g_{k,i}`, sums over configurations, writes Hamiltonians with a minus sign and calls the
  log-potential `u`; Layers 3 and 4 keep `u`. In `T`, Chapter 3, the confinement is `κ` and the
  margin `τ`; here they are `c` and `κ`. `OAI-I` and `OAI-S` index the levels of a step path from
  `0`, one below the cascades of SherringtonKirkpatrickModel Layer 4; Layer 5 states the shift.
  `DS`, `H` and `Na` write `M_N` for the Ising capacity at `κ = 0` (DS) or at general `κ` (H), and
  `Ψ` for the Gaussian tail, as here; `ST` and `AT` write `H` for it. `ST` uses patterns with
  entries `±1`; each result here is stated for Gaussian patterns unless its section says
  otherwise.

## Layer 1: the model and first facts

This layer defines the two perceptrons, their patterns, fields, pressure, Gibbs laws, solution
sets and critical numbers, and proves the facts that hold at every size `N`, every number of
patterns `M` and every log-potential `f`: the law of the fields at fixed configurations, the first
moment of the number of solutions, bounds and concentration of the pressure, Gaussian integration
by parts for replicas, and the comparison of Gaussian patterns with symmetric patterns such as
random signs. Everything here is stated for a fixed `N ≥ 1` unless an asymptotic statement says
otherwise, and every asymptotic statement takes a sequence `M = M_N` with `M_N/N → α`.

Both priors are measures on `E_N = EuclideanSpace ℝ (Fin N)`, so that one definition of the field,
the pressure and the Gibbs law serves for both. The cube enters through the embedding
`x ↦ spinVec x`, whose image lies on the sphere of radius `√N`; so every Ising solution is a
spherical solution, and the spherical capacity of Layer 2 bounds the Ising capacity from above.

### 1.1 Priors, patterns, fields and the pressure

Define, for `N ≥ 1`, `M ≥ 0` and `E_N = EuclideanSpace ℝ (Fin N)`:

- `spinVec x : E_N` for `x : Fin N → Bool`, the vector with coordinates `spin x i` (Tau Ceti
  `TauCeti.spin`: `−1` when `x i` is true, `1` otherwise), and `innerOverlap y y' = ⟪y, y'⟫ / N`
  for `y, y' : E_N`.
- `cubeLaw N`, the image under `spinVec` of the uniform probability
  `ProbabilityTheory.uniformOn Set.univ` on `Fin N → Bool`.
- `sphereUniform N`, the uniform probability on the sphere of radius `√N`: the image under
  `v ↦ √N • v` of the normalised surface measure `(ϑ univ)⁻¹ • ϑ` on the unit sphere, where
  `ϑ = (volume : Measure E_N).toSphere` is Mathlib's `MeasureTheory.Measure.toSphere`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`), the measure on
  `Metric.sphere (0 : E_N) 1` with `ϑ s = N · volume((0, 1) • s)` (generalised
  polar coordinates). `ϑ` is a finite nonzero measure for `N ≥ 1`.
- `patternLaw M N`, the law `Measure.pi (fun _ : Fin M ↦ Measure.pi (fun _ : Fin N ↦
  gaussianReal 0 1))` of the patterns `g : Fin M → Fin N → ℝ`, and `patternSeqLaw N`, the law
  `Measure.infinitePi` of an infinite sequence `g : ℕ → Fin N → ℝ` of such rows.
- `patternField g y k = (√N)⁻¹ Σ_i g k i · y i`, written `S_k(y)`, and
  `energy f g y = Σ_{k < M} f(S_k(y))` for `f : ℝ → ℝ`.
- `pressure μ f g = (1/N) log ∫ exp(energy f g y) dμ(y)` for a prior `μ` (`cubeLaw N` or
  `sphereUniform N`), written `p_N(f)`; `meanPressure μ f M N`, its integral under
  `patternLaw M N`, written `E p_N(f)`.
- `gibbsLaw μ f g = μ.tilted (energy f g)`, Mathlib's exponential tilt
  `MeasureTheory.Measure.tilted`. `⟨·⟩` is the average under its `n`-fold product, `ν(·) = E⟨·⟩`,
  replicas are `y¹, y², …`, `S_k^l = S_k(y^l)` and `R_{l,l'} = innerOverlap y^l y^{l'}`.
- `solutions C g = {y : E_N | ∀ k, S_k(y) ∈ C}` for a measurable constraint set `C ⊆ ℝ`. The
  half-space constraint of margin `κ ∈ ℝ` is `C = Set.Ici κ`; in the text, `κ` in place of `C`
  means `Set.Ici κ`, as in `solutions κ g` or `criticalNumber X κ g`. The Ising solutions
  `isingSolutions C g` are the set of `x` with `spinVec x ∈ solutions C g`; the spherical
  solutions are `Metric.sphere 0 √N ∩ solutions C g`. For `g : ℕ → Fin N → ℝ`, `g↾M` denotes
  the first `M` rows, `fun k : Fin M ↦ g k`.
- `criticalNumber X C g : ℕ∞` for a set `X ⊆ E_N` of configurations, a constraint set `C` and
  `g : ℕ → Fin N → ℝ`: the supremum of the `M` for which `X ∩ solutions C g↾M` is nonempty. The
  Ising critical number is the case `X = Set.range spinVec`, written `M_N(C)`, and the spherical
  one the case `X = Metric.sphere 0 √N`; `M_N` is `M_N(Set.Ici κ)` when `κ` is clear.

Prove:

1. `norm_spinVec`: `‖spinVec x‖ = √N`; and `innerOverlap (spinVec x) (spinVec x') = overlap x x'`,
   the overlap of SherringtonKirkpatrickModel §1.1.
2. `sphereUniform N` is a probability measure carried by `Metric.sphere 0 √N`, and
   `map_stdGaussian_eq_sphereUniform`: it is the law of `√N ‖v‖⁻¹ • v` when `v` has law
   `stdGaussian E_N` (T, Section 2.1, first paragraph, for unit vectors). It is invariant under
   every linear isometry equivalence `E_N ≃ₗᵢ[ℝ] E_N`, and `∫ y_i y_j d(sphereUniform N) = δ_ij`.
3. `hasLaw_patternField`: for finitely many fixed vectors `y¹, …, yⁿ : E_N`, the array
   `(S_k(y^a))_{k < M, a ≤ n}` under `patternLaw M N` is the centred Gaussian vector with covariance
   `δ_{kk'} · innerOverlap y^a y^b`. So the rows `k` are independent, and `S_k(y)` is standard
   Gaussian when `‖y‖ = √N`, in particular for `y = spinVec x` and on the sphere (T, Section 2.1,
   "of order one", made exact). The covariance may be singular, as when `y¹ = y²`.
4. `map_spinVec_gibbs`: on the cube the Gibbs law is Tau Ceti's: the image under `spinVec` of
   `TauCeti.gibbs (fun x ↦ −energy f g (spinVec x)) 1` is `gibbsLaw (cubeLaw N) f g`. With
   Talagrand's counting normalisation (T, (2.11)), `N p_N(f) = log Σ_x exp(energy f g (spinVec x))
   − N log 2`, so T's `p_{N,M}(u)` is `log 2 + E p_N(u)`.
5. Rotation invariance: if every pattern `g_k` is replaced by `O g_k` for a linear isometry
   equivalence `O` of `E_N`, the spherical pressure is unchanged, and so is `patternLaw M N`.
6. `le_criticalNumber_iff`: for nonempty `X` and every `M : ℕ`, `M ≤ criticalNumber X C g` if and
   only if `X ∩ solutions C g↾M` is nonempty, because the solution sets decrease as patterns are
   added. The Ising critical number is at most the spherical one, because `spinVec` maps the cube
   into the sphere (item 1), and both are monotone in `C` for inclusion, so antitone in `κ`.

*Needs:* SherringtonKirkpatrickModel §1.1; Tau Ceti `TauCeti.spin`, `TauCeti.gibbs`,
`TauCeti.gibbs_eq_tilted`; Mathlib `MeasureTheory.Measure.toSphere`,
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`, `ProbabilityTheory.stdGaussian`,
`ProbabilityTheory.stdGaussian_map`, `ProbabilityTheory.map_pi_eq_stdGaussian`,
`ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.uniformOn`,
`ProbabilityTheory.gaussianReal`, `MeasureTheory.Measure.tilted`,
`MeasureTheory.Measure.infinitePi`.

**Checks.**

- `N = 1`: the sphere of radius `1` in `ℝ` is `{−1, 1}`, and `sphereUniform 1` gives each point
  mass `1/2`, so it equals `cubeLaw 1`. A definition with the unnormalised `ϑ` would give total mass
  `ϑ univ = 2`.
- Constant `f = c`: `p_N(c) = (M/N) c` for both priors. With Talagrand's sum over configurations
  instead of the average, `M = 0` would give `log 2` instead of `0` on the cube.
- `‖spinVec x‖² = N`, so `R_{l,l} = 1` on both priors; without the factor `(√N)⁻¹` in the field,
  `S_k(y)` would have variance `N`.
- Item 3 with `y¹ = spinVec x` and `y² = spinVec x'` for `x' = fun i ↦ !x i`: the two fields are
  `S` and `−S`, of covariance `−1 = overlap x x'`.

### 1.2 The first moment of the number of solutions

Write `Ψ(κ) = (gaussianReal 0 1).real (Set.Ici κ)`, the probability that a standard Gaussian is at
least `κ`. Prove, for `N ≥ 1`, `M ≥ 0` and `κ ∈ ℝ`:

1. `measureReal_mem_solutions`: for fixed `y` with `‖y‖ = √N`, `P(y ∈ solutions κ g) = Ψ(κ)^M`.
2. `integral_ncard_isingSolutions`: `E #(isingSolutions κ g) = 2^N Ψ(κ)^M`, and
   `measureReal_isingSolutions_nonempty_le`: `P(isingSolutions κ g ≠ ∅) ≤ 2^N Ψ(κ)^M`
   (T, (2.2) and the paragraph after it, for `κ = 0`, where `2^N Ψ(0)^M = 2^{N−M}`).
3. Define `firstMomentThreshold κ = log 2 / (−log Ψ(κ))`. If `M_N/N → α` with
   `α > firstMomentThreshold κ`, then `P(isingSolutions κ g ≠ ∅) ≤ exp(−N/K)` for all large `N`,
   with `K = 2/((α − firstMomentThreshold κ)(−log Ψ(κ)))`. For `κ = 0`, where the threshold is
   `1`, T, (2.2) and the paragraph after it, says that the solution set is typically empty when
   `α > 1`, without a rate; the exponential rate and the case `κ ≠ 0` are proved here (see the
   route). T, Research Problem 2.1.1, part 1, asks for such a rate above the true threshold.
4. `integral_sphereUniform_solutions`: `E (sphereUniform N)(solutions κ g) = Ψ(κ)^M`; hence, for
   every `t`, the solution set has volume at least `e^{−Nt}` with probability at most
   `e^{Nt} Ψ(κ)^M`. (Proved here.)
5. Penalties select the solutions (T, (2.4)–(2.5)): for `β ≥ 0` and `f_β = −β 1_{(−∞, κ)}`,
   `0 ≤ 2^N exp(N p_N(f_β)) − #(isingSolutions κ g) ≤ (2^N − #(isingSolutions κ g)) e^{−β}`
   for every `g`, on the cube; so `2^N exp(N p_N(f_β)) → #(isingSolutions κ g)` as `β → ∞`.

Route: item 1 is item 3 of §1.1 and `Ψ(κ)` per row. Item 2 sums item 1 over the `2^N`
configurations and uses Markov's inequality. In item 3, eventually `M ≥ (firstMomentThreshold κ +
θ) N` with `θ = (α − firstMomentThreshold κ)/2`, and `2^N Ψ(κ)^M ≤ exp(−θ N (−log Ψ(κ)))`.
Item 4 is Fubini. In item 5, `exp(N p_N(f_β)) = 2^{−N} Σ_x e^{−β V(x)}`, with `V(x)` the number of
violated patterns, a natural number that is `0` exactly on the solutions.

*Needs:* §1.1; Mathlib `ProbabilityTheory.gaussianReal`, `MeasureTheory.integral_prod`.

**Checks.**

- `N = M = 1`, `κ = 0`: the field of `x` is `g · spin x 0`, exactly one of the two configurations
  is a solution unless `g = 0`, and `E # = 1 = 2 · (1/2)`.
- `κ = 0`: `firstMomentThreshold 0 = 1` and `K = 2/((α − 1) log 2)`. At `κ = 1`,
  `Ψ(1) = 0.158655` and `firstMomentThreshold 1 = 0.376501`; at `κ = −1` it is `4.012342`.
- `N ≥ 1` is needed in item 1: for `N = 0` every field is `0` (Lean's `(√0)⁻¹ = 0`), so for
  `κ ≤ 0` the only configuration is a solution with probability `1`, while `Ψ(κ)^M < 1` for
  `M ≥ 1`.
- Item 4 does not locate the spherical capacity: at `κ = 0` the mean volume is `2^{−M}`, while by
  §2.1 a solution exists with probability tending to `1` whenever `M_N/N → α < 2`.

### 1.3 Bounds, concentration and continuity of the pressure

For both priors, `N ≥ 1` and `M ≥ 0`, write `Z_N(f) = ∫ exp(energy f g y) dμ(y)`, so that
`p_N(f) = (1/N) log Z_N(f)`. Prove:

1. `integral_pressure_mem_Icc` (Jensen): if `f` is measurable and `f(G)`, `e^{f(G)}` are
   integrable, then `log Z_N(f)` is integrable and `M E f(G) ≤ E log Z_N(f) ≤ M log E e^{f(G)}`
   (OAI-S, the bounds after Theorem 1, for the sphere; the route below covers both priors). If
   `|f| ≤ K`, then `|p_N(f)| ≤ (M/N) K` for every `g`. (Proved here: the energy lies between
   `−M K` and `M K` at every `y`, and the prior is a probability measure.)
2. `variance_log_partition_le_of_bounded`: let the rows `g_k` be independent with arbitrary laws on
   `Fin N → ℝ`, and let `f` be measurable and bounded. Then
   `Var log Z_N(f) ≤ (M/4)(sup f − inf f)²`. In particular (`variance_pressure_le`), if `f`
   takes values in `[a, b]`, then `Var p_N(f) ≤ M(b − a)²/(4N²) ≤ M ‖f‖∞²/N²`, a quarter of the
   bound `4 M ‖f‖∞²/N²` of OAI-I (8.4) and Lemma 4.10.
3. `variance_log_partition_le_integral_exp_abs`: for Gaussian patterns and measurable `f` with
   `E e^{|f(G)|} < ∞`, `log Z_N(f)` is square integrable and `Var log Z_N(f) ≤ M E e^{|f(G)|}`.
   (Proved here, by the removal of one pattern; see the route.)
4. `measureReal_abs_pressure_sub_ge_le`: for Gaussian patterns and `L`-Lipschitz `f`, `log Z_N(f)`
   is an `L √M`-Lipschitz function of `g` for the Euclidean norm on `Fin M × Fin N → ℝ`, so
   `P(|p_N(f) − E p_N(f)| ≥ t) ≤ 2 exp(−N² t²/(2 M L²))` and `Var p_N(f) ≤ M L²/N²`. (Proved here.)
5. One more pattern: for bounded measurable `f`, `E log Z_{N,M+1}(f) − E log Z_{N,M}(f)` lies in
   `[inf f, sup f]`. Hence for a Poisson number `M̃` of patterns of mean `N α`, independent of the
   patterns, `(1/N)|E log Z_{N,M}(f) − E log Z_{N,M̃}(f)| ≤ ‖f‖∞ (√(α/N) + |α − M/N|)`.
   (Proved here: by the first sentence, `m ↦ E log Z_{N,m}(f)` is `‖f‖∞`-Lipschitz on `ℕ`, and
   `E|M̃ − N α| ≤ (Var M̃)^{1/2} = √(N α)` by the Cauchy–Schwarz inequality. Compare OAI-I,
   Lemma 4.10, third claim, a variance bound for Lipschitz functions of a Poisson count.)
6. `abs_meanPressure_sub_meanPressure_le` (continuity in `f`): if `f` and `f̃` are measurable with
   `|f|, |f̃| ≤ K`, then `|E p_N(f) − E p_N(f̃)| ≤ (M/N) e^{2K} ‖f − f̃‖_{L¹(γ)}`, `γ` the standard
   Gaussian law (OAI-I Lemma 8.1, (8.1)). For independent rows of any law the same holds with
   `‖f − f̃‖_{L¹(γ)}` replaced by `sup_y E|(f − f̃)(S_1(y))|` over the support of the prior.

As consequences, for bounded or Lipschitz `f`, or `E e^{|f(G)|} < ∞`, and `M_N/N → α`,
`p_N(f) − E p_N(f) → 0` in probability, and for Lipschitz `f` almost surely when the patterns of
all sizes are the first `N` coordinates of one infinite array.

Route: item 1 is Jensen's inequality inside `log ∫` for the lower bound and `E log ≤ log E`, with
the fields of fixed `y` independent standard Gaussians (§1.1, item 3), for the upper bound. Items 2,
3 and 5 rest on the removal of one pattern: with `Z^{(k)}` the partition function without pattern
`k` and `⟨·⟩_k` its Gibbs law, `log Z − log Z^{(k)} = log ⟨e^{f(S_k)}⟩_k`. This lies in
`[inf f, sup f]`, and `⟨·⟩_k` does not depend on `g_k`. For item 2 apply Efron–Stein in the rows:
the variance in row `k` of `log Z` equals that of `log Z − log Z^{(k)}`, which lies in an interval
of length `sup f − inf f`. For item 3, `|log ⟨e^{f(S_k)}⟩_k| ≤ log w_k` with
`w_k = ⟨e^{|f(S_k)|}⟩_k ≥ 1` (Cauchy–Schwarz for the lower bound), `(log w)² ≤ w` for `w ≥ 1`, and
`E_k w_k = E e^{|f(G)|}` because `S_k(y)` is standard Gaussian for each fixed `y` of the prior. For
item 4, `|log Z(g) − log Z(g')| ≤ sup_y |energy f g y − energy f g' y| ≤ L Σ_k ‖g_k − g'_k‖
≤ L √M ‖g − g'‖`, since `‖y‖ = √N`; then Gaussian concentration and the Poincaré inequality. For
item 6, replace `f` by `f̃` one pattern at a time: the change of `log Z` is
`log ⟨e^{f̃(S_k)}⟩_k − log ⟨e^{f(S_k)}⟩_k`, at most `e^{2K} ⟨|f − f̃|(S_k)⟩_k` in absolute value,
and its expectation over `g_k` is at most `e^{2K} sup_y E|(f − f̃)(S_k(y))|`.

*Needs:* §1.1; Tau Ceti `TauCeti.Probability.efronStein`,
`TauCeti.Probability.poincareInequality_stdGaussian`,
`MeasureTheory.Measure.PoincareInequality.variance_le_of_lipschitzWith`,
`ProbabilityTheory.HasLaw.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_pi`; Mathlib
`ConvexOn.map_integral_le`, `MeasureTheory.measure_limsup_atTop_eq_zero`.

**Checks.**

- `N = M = 1`, cube, `f(s) = s`: `p_1(f) = log cosh g`, with mean `0.374567` between the Jensen
  bounds `0` and `1/2`, and variance `0.189767`, below the Lipschitz bound `1` and the bound
  `E e^{|G|} = 2.774286` of item 3.
- Constant `f = c`: `log Z = M c`, of variance `0`, which item 2 gives exactly; the bound of
  OAI-I (8.4) gives `4 M c²/N²`.
- Item 5 at `M = 0`: one pattern changes `E log Z` from `0` to
  `E log ∫ e^{f(S_1)} dμ ∈ [E f(G), log E e^{f(G)}] ⊆ [inf f, sup f]`.

### 1.4 Gaussian integration by parts for replicas

Every derivative in Layers 3 and 4 is computed by one identity, a Gaussian integration by parts
for replica averages whose weights are nonlinear functions of Gaussian fields. It generalizes
SherringtonKirkpatrickModel §1.2, where the weight is the exponential of the field itself. The
first part states it for an abstract prior with Gaussian auxiliary spins, as Layer 3 needs; the
second part states the form used for the patterns of the perceptron, for every prior with
exponential moments, as Layers 4 and 5 need.

**The general identity.**

Setting. Let `(X₀, ρ₀)` be a probability space (in Layer 3, the cube of §1.1) and `m, p, J ≥ 0`.
A configuration is `x = (x₀, ξ) ∈ X₀ × ℝ^m`, with prior
`ρ = ρ₀ ⊗ γ_m`, where `γ_m` is the standard Gaussian law on `ℝ^m`. The disorder is a standard
Gaussian vector `G ∈ ℝ^p` and further randomness `ω` independent of `G`. Let `a, b_j : X₀ → ℝ^p`
and `c, d_j : X₀ → ℝ^m` (`j < J`) be bounded and measurable, and define the fields
`v_j(x) = b_j(x₀)·G + d_j(x₀)·ξ` and the test field `v'(x) = a(x₀)·G + c(x₀)·ξ`. Let the energy
`U(ω, x₀, w)` be measurable and differentiable in `w ∈ ℝ^J`, with gradient bounded
by a constant `L` and `|U(ω, x₀, 0)| ≤ B(ω)`, where `E B^k < ∞` for every `k`. The Gibbs
average of `n` replicas is
`⟨F⟩ = Z^(−n) ∫ F(x¹, …, xⁿ) Π_{l ≤ n} exp U(x₀^l, v(x^l)) dρ^{⊗n}`, with
`Z = ∫ exp U(x₀, v(x)) dρ(x)`; for each `ω` this is the normalized tilt of `ρ^{⊗n}`. Put
`Q_j(l, l') = a(x₀^l)·b_j(x₀^{l'})`, plus `c(x₀^l)·d_j(x₀^l)` when `l = l'`.

- Prove `integral_replicaAverage_field_mul_eq`: let `Θ(x₀¹, …, x₀ⁿ, w¹, …, wⁿ)` be bounded,
  measurable, and differentiable in the `w^l ∈ ℝ^J` with bounded derivatives, and let
  `F = Θ(x₀¹, …, x₀ⁿ, v(x¹), …, v(xⁿ))`. For `l ≤ n`,

  `E⟨v'(x^l) F⟩ = Σ_{l' ≤ n} Σ_j E⟨Q_j(l, l') (∂_{l',j} Θ + Θ ∂_j U(x^{l'}))⟩`
  `− n Σ_j E⟨Q_j(l, n + 1) Θ ∂_j U(x^{n+1})⟩`,

  the last average being over `n + 1` replicas (T, (A.17), as used in the proof of Lemma 2.3.2,
  (2.42)–(2.58), and in (2.82)). The last sum is "the term created by the denominator": the average
  over `ξ` inside `Z` moves the dependence of `Z` on the fields to a fresh replica (T, (2.57)).
- Prove `integral_replicaAverage_field_mul_mul_eq`: if moreover `χ : ℝ → ℝ` is continuously
  differentiable with `|χ(τ)| + |χ'(τ)| ≤ A (1 + |τ|)^k`, then `E[⟨v'(x^l) F⟩ χ(log Z)]` is the
  right side above with `χ(log Z)` inside each expectation, plus
  `Σ_j E[⟨Q_j(l, n + 1) Θ ∂_j U(x^{n+1})⟩ χ'(log Z)]` (T, proof of Theorem 2.5.3, terms I and II).
- Prove `replicaAverage_le_exp_mul_of_abs_sub_le`: if two energies `U` and `Ũ` satisfy
  `|U − Ũ| ≤ δ` everywhere, then `⟨F⟩_U ≤ e^{2nδ} ⟨F⟩_Ũ` for every `F ≥ 0` of `n` replicas.

Route: fix `ω`, and replace `ρ₀` by its tilt by `x₀ ↦ U(ω, x₀, 0)`. This divides `Z` by
`∫ e^{U(ω, x₀, 0)} dρ₀(x₀)`, which lies in `[e^{−B(ω)}, e^{B(ω)}]`, leaves every Gibbs average
unchanged, and leaves the weight `exp(U(ω, x₀, w) − U(ω, x₀, 0))`, which lies in
`[e^{−L|w|}, e^{L|w|}]`. Apply the multivariate Gaussian integration by parts to `G`, and to each
`ξ^l` inside `ρ^{⊗n}`, which does not touch `Z`, since `Z` integrates its own copy of `ξ`. The
derivative of `Z^(−n)` is `−n Z^(−n−1)` times the derivative of `Z`, which is an average over one
more replica. With the tilted prior, the weights lie between `e^{−L|v|}` and `e^{L|v|}` with `v`
Gaussian, and their integral against the tilted prior is at least `exp(−L ∫ |v| dρ)` by Jensen's
inequality. So the differentiations under the integral are dominated, and every Gibbs average in
the first identity is bounded by `C e^{C|G|}`, where `C` depends on `L`, `n`, `J` and the bounds on
`a`, `b_j`, `c`, `d_j`, `Θ` and its derivatives, but not on `ω`. This bound is integrable, so the
identity can be integrated over `ω` without any moment of `B`. For the second identity,
`|log Z| ≤ B(ω) + C(1 + |G|)`, and the moments of `B`, with the independence of `ω` and `G`, make
every term integrable. The comparison is immediate from the weights.

**The perceptron form.** Let `μ` be a probability measure on `E_N` with `∫ exp(β ‖y‖) dμ(y) < ∞`
for every `β ≥ 0` (both priors qualify, and so does a Gaussian prior). Let `f ∈ C¹(ℝ)` with `f'`
bounded, and let `h : E_N → ℝ` be measurable with `|h(y)| ≤ D(1 + ‖y‖)`; `h` may depend on
randomness independent of the patterns, the constant `D` too, and the statements then hold
conditionally on it. Let `⟨·⟩` be the average under products of the Gibbs law with density
proportional to `exp(energy f g y + h(y))` with respect to `μ`. For a pattern `k`, a number
`n ≥ 1` of replicas, a bounded `C¹` function `η : ℝⁿ → ℝ` with bounded gradient and a bounded
measurable `ψ` of the replicas and of the patterns other than `k`, prove
`integral_replica_patternField_mul_eq`:

`E⟨S_k^1 η(S_k^1, …, S_k^n) ψ⟩ = E⟨ψ [Σ_{l ≤ n} R_{1,l} ∂_l η`
`+ η (Σ_{l ≤ n} R_{1,l} f'(S_k^l) − n R_{1,n+1} f'(S_k^{n+1}))]⟩`.

(Proved here; T, (A.17), is the Gaussian formula it rests on, used throughout T, Sections
2.2–2.3.) Deduce:

1. `integral_patternField_mul_deriv_eq` (`n = 1`, `η = f'`, for `f ∈ C²` with `f'`, `f''`
   bounded): `E⟨S_k f'(S_k)⟩ = E⟨R_{1,1}(f''(S_k) + f'(S_k)²)⟩ − E⟨R_{1,2} f'(S_k^1) f'(S_k^2)⟩`.
   On both priors `R_{1,1} = 1` (OAI-I, end of the proof of Proposition 6.2 in Section 6.2, the
   identity for a single pattern, for the cube).
2. Summed over `k` and divided by `N`, with `ℬ_N(y, y') = (1/N) Σ_k f'(S_k(y)) f'(S_k(y'))` and
   `𝒞_N(y) = (1/N) Σ_k (f''(S_k(y)) − S_k(y) f'(S_k(y)))` (OAI-I (6.4)–(6.5), where they are
   `B_N` and `C_N`), on both priors: `E⟨𝒞_N(y¹) + ℬ_N(y¹, y¹)⟩ = E⟨R_{1,2} ℬ_N(y¹, y²)⟩` (OAI-I,
   end of the proof of Proposition 6.2 in Section 6.2, the finite-size identity used for (6.14),
   for the cube).

Route: for fixed replicas, `S_k^1 = Σ_i g_{k,i} y¹_i/√N`; apply the Gaussian formula
`E[g_{k,i} F] = E[∂F/∂g_{k,i}]` to `F = ⟨y¹_i η ψ⟩/√N`. The derivative of the product density of
`n` replicas, normalised, is `Σ_{l ≤ n} f'(S_k^l) y^l_i/√N − n ⟨f'(S_k) y_i⟩/√N`, and
`Σ_i y¹_i y^l_i/N = R_{1,l}`. The exponential moments of `μ`, the linear growth of `f` and `h`, and
the bound `Z ≥ exp(∫ (energy + h) dμ)` (Jensen) dominate every term by `C e^{C‖g‖}`, which is
integrable.

*Needs:* §1.1; Tau Ceti
`TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`; Mathlib
`MeasureTheory.Measure.tilted`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`MeasureTheory.integral_prod`.

**Checks.**

- `X₀` a point, `m = 0`, `p = J = 1`, `v = v' = G`, `U(w) = λw`, `n = 1`: the left side is
  `E[G Θ(G)]`. On the right, `Q_0(1, 1) = Q_0(1, 2) = 1`, so it is
  `E[Θ'(G) + λΘ(G)] − λ E[Θ(G)] = E Θ'(G)`, Stein's identity.
- `X₀ = {1, 2}` uniform, `m = 0`, `v(1) = v'(1) = G`, `v(2) = v'(2) = 0`, `U(w) = w`, `Θ = 1`: the
  left side is `E[G e^G/(e^G + 1)]` and the right side is `E[π − π²]` with `π = e^G/(e^G + 1)`,
  the derivative of `π`, as in SherringtonKirkpatrickModel §1.2.
- `f = 0`, `n = 1`, `η = 1`, `h = 0`: the Gibbs law is `μ` and both sides are `0`.
- Cube, `N = M = 1`, `f(s) = t s`, `n = 1`, `η = 1`: the Gibbs law of `σ = ±1` is proportional to
  `e^{t g σ}`, the left side is `E g tanh(t g)`, the right side is `t E(1 − tanh²(t g))`, and the
  two agree by `E g F(g) = E F'(g)`.
- The term `− n R_{1,n+1} f'(S_k^{n+1})` comes from the normalisation of the Gibbs law. On the
  sphere with `f(s) = t s`, `t ≠ 0`, `n = 1` and `η = 1`, the formula gives
  `E⟨S_k⟩ = t (1 − E⟨R_{1,2}⟩)`, and `⟨R_{1,2}⟩ = ‖⟨y⟩‖²/N > 0` because the Gibbs law is a
  nontrivial tilt of `sphereUniform N` in the direction `Σ_k g_k`; omitting the term would give the
  wrong value `t`.

### 1.5 Universality in the disorder

This section is about the cube only. Let the pattern entries `ξ_{k,i}` be independent with a common
law `ϱ` with `∫ s dϱ = 0`, `∫ s² dϱ = 1` and `∫ |s|³ dϱ < ∞`; random signs are the case
`ϱ = (δ_{−1} + δ_1)/2`. Write `p_N^ϱ(f)` for the pressure with these patterns and `p_N(f)` for the
Gaussian one. Prove:

1. `abs_meanPressure_sub_le_lindeberg`: there is an absolute constant `C` such that for every
   `f ∈ C³(ℝ)` with `f'`, `f''`, `f'''` bounded,
   `|E p_N^ϱ(f) − E p_N(f)| ≤ C (‖f'‖∞³ + ‖f'‖∞ ‖f''‖∞ + ‖f'''‖∞)(∫|s|³ dϱ + E|G|³)(M/N) N^{−1/2}`
   (OAI-I, proof of Theorem 8.5, for random signs and `f` smooth with compact support; the general
   `ϱ` and the explicit dependence on `f` are proved here).
2. `tendsto_meanPressure_sub_meanPressure`: if moreover `ϱ` is symmetric, `f` is bounded and
   measurable and its set of discontinuity points has Gaussian measure `0`, and `M_N/N → α`, then
   `E p_N^ϱ(f) − E p_N(f) → 0` and `p_N^ϱ(f) − E p_N(f) → 0` in probability (OAI-I, Theorem 8.5,
   for random signs, where the Gaussian limit is the variational formula of Layer 5).

The hypothesis on the discontinuities cannot be dropped (OAI-I, Remark 8.6): for `f = 1_ℚ`,
bounded and measurable but discontinuous everywhere, the Gaussian fields are irrational almost
surely and `p_N(f) = 0`, while for random signs and `N` a perfect square every field is rational
and `p_N^ϱ(f) = M/N`.

Route: item 1 is the Lindeberg replacement of the `M N` entries one at a time. For `F = p_N` as a
function of one entry `g_{k,i}`, the third derivative is `1/N` times the third derivative of
`log Z`, which is a sum of Gibbs averages and cumulants of `f'(S_k) σ_i/√N`, `f''(S_k)/N` and
`f'''(S_k) σ_i/N^{3/2}`, each of size `N^{−3/2}` times the constant in the bound. So one
replacement costs `C(f) N^{−5/2}` times the third moments, and there are `M N` entries. For item
2, take `f_j` smooth with compact support, `|f_j| ≤ ‖f‖∞` and `f_j → f` in `L¹(γ)`. Item 6 of
§1.3, with `K = ‖f‖∞`, bounds `|E p_N^ϱ(f) − E p_N^ϱ(f_j)|` by `(M/N) e^{2K} E|(f − f_j)(X_N)|`,
where `X_N = N^{−1/2} Σ_i ξ_i` is the field at every configuration (by symmetry of `ϱ`). The
central limit theorem gives `X_N → G` in distribution, and the mapping theorem for maps
continuous almost everywhere gives `E|(f − f_j)(X_N)| → ‖f − f_j‖_{L¹(γ)}`. Item 1 compares the
smooth `f_j`, and item 2 of §1.3 holds for every law of the rows, which gives the convergence in
probability.

The universality of the hard-constraint thresholds of Nakajima and Sun is part of Layer 7; the
spherical perceptron with random signs is not treated, since its fields at fixed configurations
are not asymptotically Gaussian uniformly (for `y = √N e_1` the field is the sign `ξ_{k,1}`).

*Needs:* §1.1, §1.3; RandomMatrices §2.5; Tau Ceti
`MeasureTheory.TendstoInDistribution.comp_of_ae_continuousAt`; Mathlib
`ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum`.

**Checks.**

- `f = 1_ℚ`, `N = 4`: with random signs every field is `(Σ_i ξ_i σ_i)/2 ∈ ℚ`, so
  `p_4^ϱ(f) = M/4` surely; with Gaussian patterns `p_4(f) = 0` almost surely.
- Odd `N` that is not a square: `Σ_i ξ_i σ_i` is an odd integer, so the field is irrational and
  `p_N^ϱ(1_ℚ) = 0`; the two subsequences have the limits `α` and `0` (OAI-I, Remark 8.6).
- Constant `f`: both pressures equal `(M/N) c`, and the bound of item 1 is `0`.

### Examples

- The cube at `κ = 0` (§1.2): `P(isingSolutions 0 g ≠ ∅) ≤ 2^{N−M}`. When the patterns of all
  sizes are the first `N` coordinates of one array, these bounds are summable at
  `M = ⌈(1 + ε) N⌉`, so the Ising critical number satisfies `limsup_N criticalNumber/N ≤ 1` almost
  surely. At `κ = 0` the spherical bound of §2.2 is weaker, because Gardner's capacity `2` exceeds
  the first-moment threshold `1`. For large margins the spherical bound is the better one (§2.2,
  Examples: at `κ = 3`, `0.100002` against `0.104900`).

### Dependencies

This block collects the *Needs:* paragraphs of the layer.

§1.1 needs SherringtonKirkpatrickModel §1.1, with Mathlib and Tau Ceti. §1.2 needs §1.1, with
Mathlib. §1.3 needs §1.1, with Mathlib and Tau Ceti. §1.4 needs §1.1, with Mathlib and Tau Ceti.
§1.5 needs §1.1, §1.3 and RandomMatrices §2.5, with Mathlib and Tau Ceti.

## Layer 2: counting and the spherical capacity at `κ ≥ 0`

This layer computes the capacity of the spherical perceptron for every margin `κ ≥ 0`, and an upper
bound for every margin. At `κ = 0` the answer is exact at every size: the probability that `M`
Gaussian patterns in `ℝ^N` admit a spherical solution is Wendel's binomial sum, a consequence of
Cover's count of the linearly separable dichotomies of points in general position. For `κ > 0` the
capacity is Gardner's `α_c(κ) = 1/E(κ − G)₊²`, obtained from Gordon's min–max comparison of two
Gaussian processes and convex duality. The same comparison gives the upper bound for every `κ`.

### 2.1 Wendel and Cover

Define, for `v : Fin M → E_N` with `N ≥ 1`:

- `InGeneralPosition v`: every family of at most `N` of the vectors is linearly independent
  (`∀ s : Finset (Fin M), s.card ≤ N → LinearIndependent ℝ (fun k : s ↦ v k)`) (Cover, Section I).
- `IsHomSeparable v y` for labels `y : Fin M → Bool`: some `w : E_N` has
  `0 < spin y k · ⟪w, v k⟫` for every `k` (Cover, (4), "homogeneously linearly separable").
- `coverCount M N = 2 Σ_{j < N} (M − 1).choose j`.

Prove:

1. `ncard_isHomSeparable_eq_coverCount` (Cover's function-counting theorem): for `M ≥ 1` and `v` in
   general position, exactly `coverCount M N` of the `2^M` labelings are homogeneously separable
   (Cover, Theorem 1, (5)).
2. In general position, closed and open half-spaces agree: if some `w ≠ 0` has `⟪w, v k⟫ ≥ 0` for
   all `k`, then some `w'` has `⟪w', v k⟫ > 0` for all `k`. (Proved here.)
3. `ae_inGeneralPosition`: under `patternLaw M N` the patterns are in general position almost
   surely.
4. `measureReal_sphereSolutions_zero_nonempty` (Wendel's theorem for Gaussian patterns): for
   `M ≥ 1`, `P(Metric.sphere 0 √N ∩ solutions 0 g ≠ ∅) = coverCount M N / 2^M
   = 2^{1−M} Σ_{j < N} (M − 1).choose j` (Wendel, (1), whose hypotheses are a law invariant under
   the reflection of any subset of the points through the origin and almost sure linear
   independence of every `N` of them; Cover, (20)). The same number is the probability that
   independent uniform labels `y`, independent of `g`, make `(g_k)` homogeneously separable,
   because `(spin y k · g_k)_k` has the law of `(g_k)_k`; and almost surely it is the conditional
   probability of separability given `g`.
5. The spherical critical number at `κ = 0`: `P(criticalNumber (sphere) 0 g = n) =
   2^{−n} (n − 1).choose (N − 1)` for `n ≥ N` and `0` for `n < N`, the law of the number of tosses
   of a fair coin needed for `N` heads; so it is finite almost surely, with mean `2N`. Since
   `P(criticalNumber ≥ 2N) = 1/2 = P(criticalNumber ≤ 2N − 1)`, every point of `[2N − 1, 2N]` is
   a median (Cover, (21)–(22), which names the median `2N`).
6. Capacity `2`: if `M_N/N → α`, then `P(sphere ∩ solutions 0 g ≠ ∅)` tends to `1` for `α < 2` and
   to `0` for `α > 2`, in both cases at an exponential rate in `N`; at `M = 2N` it equals `1/2`
   for every `N` (Cover, Section V). The spherical critical number at `κ = 0` divided by `N`
   tends to `2` almost surely when the patterns of all sizes are the first `N` coordinates of one
   array of law `Measure.infinitePi`.

Route: Cover's recursion `coverCount (M + 1) N = coverCount M N + coverCount M (N − 1)` (Cover,
(10)): a separable labeling of `v_1, …, v_M` extends to both labels of a new point `v_{M+1}`
exactly when it is separable by some `w ⊥ v_{M+1}`, that is, when the projections of the `v_k` to
`v_{M+1}^⊥ ≅ ℝ^{N−1}` are separable; these projections are in general position in `ℝ^{N−1}`
because `v_{M+1}` with any `N − 1` of the `v_k` is independent. The base cases are `M = 1`
(`v_1 ≠ 0`, two labelings) and `N = 1` (points `v_k ≠ 0` on a line, separable exactly by the two
sign patterns of the `v_k`). For item 2, the vectors with `⟪w, v k⟫ = 0` lie in `w^⊥`, so there are
at most `N − 1` of them and they are independent; pick `u` with `⟪u, v k⟫ = 1` on them and take
`w' = w + ε u` for small `ε > 0`. Item 3: given `j < N` patterns, the next one lies in their span
with probability `0`, since `stdGaussian` is absolutely continuous and a proper subspace is
Lebesgue-null. Item 4: on the sphere, `solutions 0 g ≠ ∅` means that the `g_k` lie in a closed
half-space through `0`, hence by item 2 in an open one, which is the separability of the labeling
`y = false`; average item 1 over the uniform labels and use the reflection invariance of the
Gaussian law. Item 5: `{criticalNumber ≥ n}` is the event of item 4 for the first `n` patterns
(§1.1, item 6), and `W(n) − W(n + 1) = 2^{−n} (n − 1).choose (N − 1)` for
`W(n) = 2^{1−n} Σ_{j < N} (n − 1).choose j`. Item 6: `W(M)` is the probability that `M − 1` fair
coins show at most `N − 1` heads; Hoeffding's inequality bounds both tails by `exp(−c N)`, and the
first Borel–Cantelli lemma gives the almost sure statement.

*Needs:* §1.1; Tau Ceti `TauCeti.Probability.stdGaussian_absolutelyContinuous_volume`; Mathlib
`LinearIndependent`, `MeasureTheory.Measure.addHaar_submodule`, `Nat.choose`,
`ProbabilityTheory.measure_sum_ge_le_of_iIndepFun`, `MeasureTheory.measure_limsup_atTop_eq_zero`.

**Checks.**

- Three vectors `(1, 0)`, `(0, 1)`, `(−1, −1)` of `ℝ²`, in general position: `coverCount 3 2 = 6`
  of the `8` labelings are separable; the two constant labelings are not, because the three vectors
  sum to `0`.
- General position is needed: `v_1 = v_2 = (1, 0)` in `ℝ²` admit only the `2` constant labelings,
  while `coverCount 2 2 = 4`.
- `M ≤ N`: `coverCount M N = 2^M`, every labeling of independent vectors is separable, and the
  probability of item 4 is `1`. `M = N + 1`: it is `1 − 2^{−N}`. `M = 2N`: `1/2`.
- `N = 1`: the patterns are real numbers, a spherical solution `y = ±1` exists exactly when they all
  have the same sign, of probability `2^{1−M}`, and the critical number is geometric,
  `P(= n) = 2^{−n}`, of mean `2`.

### 2.2 Gardner's capacity via Gordon's comparison

Write `Λ_M = {λ ∈ ℝ^M | λ ≥ 0 coordinatewise, ‖λ‖ = 1}` for `M ≥ 1`, and
`ψ_M(v) = max_{λ ∈ Λ_M} ⟪λ, v⟫`, which is `‖v₊‖` when `v` has a positive coordinate and
`max_k v_k ≤ 0` otherwise. Prove:

1. `gordon_le_of_threshold` (Gordon's inequality with thresholds): under the hypotheses of Tau
   Ceti `TauCeti.Probability.gordon` on positive semidefinite `S`, `T` on `Fin m × Fin n`, for
   every `τ : Fin m × Fin n → ℝ`, the `N(0, S)`-probability of `{x | ∀ u, ∃ t, τ(u, t) ≤ x(u, t)}`
   is at most its `N(0, T)`-probability; and for `m, n ≥ 1` and every `η : Fin m × Fin n → ℝ`,
   `∫ min_u max_t (x(u, t) + η(u, t)) dN(0, S) ≤ ∫ min_u max_t (x(u, t) + η(u, t)) dN(0, T)`
   (St, Theorems 1 and 2, citing Gordon; Tau Ceti `gordon` and `gordon_integral` are the case of
   a common threshold and `η = 0`).
2. `integral_iInf_iSup_bilinear_le` (Gordon's comparison on spheres): let `𝒦` and `ℒ` be nonempty
   compact subsets of the unit spheres of `ℝⁿ` and `ℝ^m`, `η : 𝒦 × ℒ → ℝ` continuous, and `G`
   (an `m × n` matrix), `z`, `a ∈ ℝ^m` and `h ∈ ℝⁿ` independent with standard Gaussian entries. Then
   `E min_{x ∈ 𝒦} max_{λ ∈ ℒ} (⟪a, λ⟫ + ⟪h, x⟫ + η(x, λ))
   ≤ E min_{x ∈ 𝒦} max_{λ ∈ ℒ} (⟪λ, G x⟫ + z + η(x, λ))` (St, Lemmas 1 and 3, in tail form).
   More precisely, the second min–max stochastically dominates the first: for every real `t`, the
   probability that the first is at least `t` is at most the probability that the second is, so
   `E χ(first) ≤ E χ(second)` for every nondecreasing `χ : ℝ → ℝ` for which both are integrable
   (§6.11 uses this form).
3. Define `gardnerFun κ = ∫ (κ − s)₊² dγ(s)` and `gardnerCapacity κ = 1/gardnerFun κ`. Prove
   `gardnerFun κ = (1 + κ²) Φ(κ) + κ φ(κ)` with `Φ`, `φ` the standard normal distribution function
   and density, `gardnerFun κ + gardnerFun (−κ) = 1 + κ²`, `gardnerFun 0 = 1/2`, and that
   `gardnerFun` is positive, continuous and strictly increasing, with limit `0` at `−∞` (St, (16)).
4. `measureReal_sphereSolutions_nonempty_le` (the upper bound, every margin): for every `κ ∈ ℝ`,
   `N ≥ 1` and `M ≥ 1` with `M gardnerFun κ ≥ 1`, put
   `D = √(M gardnerFun κ − 1) − √N − √(1 + κ²)`. If `D ≥ 0`, then
   `P(sphere ∩ solutions κ g ≠ ∅) ≤ 2 exp(−D²/2)`. So if `M_N/N → α > gardnerCapacity κ`, this
   probability is at most `2 e^{−cN}` for some `c > 0` and all large `N` (St, Lemma 2 for `κ ≥ 0`
   and Section 2.3 for every `κ`, as limits in probability; the explicit bound is proved here).
5. `measureReal_sphereSolutions_empty_le` (the lower bound, positive margin): for `κ > 0`, `N ≥ 1`
   and `M ≥ 1`, put `D' = √(N − 1) − √(M gardnerFun κ)`. If `D' ≥ 0`, then
   `P(sphere ∩ solutions κ g = ∅) ≤ 2 exp(−D'²/2)`. So if `M_N/N → α < gardnerCapacity κ`, this
   probability is at most `2 e^{−cN}` eventually (St, Lemma 4).
6. `tendsto_criticalNumber_sphere` (Gardner's capacity): for every `κ ≥ 0`, when the patterns of
   all sizes are the first `N` coordinates of one array of law `Measure.infinitePi`, the spherical
   critical number divided by `N` tends to `gardnerCapacity κ` almost surely, and so in probability
   (St, (57); Gardner, by the replica method). At `κ = 0` this is item 6 of §2.1.
7. `tendsto_sphere_solutions_nonempty`: for `κ ≥ 0` and `M_N/N → α`,
   `P(sphere ∩ solutions κ g ≠ ∅)` tends to `1` if `α < gardnerCapacity κ` and to `0` if
   `α > gardnerCapacity κ` (items 4 and 5, with §2.1 at `κ = 0`).

St states Lemma 4 for `κ ≥ 0`. Its passage from the ball problem (29) to the sphere problem (9)
holds only for `κ > 0`, as St says before (29): at `κ = 0`, (29) is solved by `x = 0` for every
`H`, so the lemma says nothing about (9) there, and item 5 is stated for `κ > 0` with `κ = 0` taken
from §2.1.

Route: item 1 follows the proof of Tau Ceti's `gordon`, from the Gaussian comparison principle
`integral_le_integral_multivariateGaussian_of_sum_nonneg`, with one smooth cutoff `θ_{u,t}` per
index, nonincreasing, equal to `1` below `τ(u, t) − δ` and to `0` above `τ(u, t)`; the signs of the
mixed derivatives of `∏_u (1 − ∏_t θ_{u,t}(x(u, t)))` do not depend on the thresholds. The
expectation form follows by the layer-cake formula, since `min_u max_t (x + η) ≥ c` is the event
with thresholds `c − η(u, t)`. For item 2, the two families `X(x, λ) = ⟪λ, G x⟫ + z` and
`Y(x, λ) = ⟪a, λ⟫ + ⟪h, x⟫`, rows indexed by `x`, both have variance `2` on unit vectors; within a
row their covariances agree, and across rows `E X X' − E Y Y' = (1 − ⟪λ, λ'⟫)(1 − ⟪x, x'⟫) ≥ 0`. So
item 1 applies on finite subsets of `𝒦 × ℒ`, with `Y` in the role of `S`. Exhaust `ℒ` by finite sets
(the maxima increase to the maximum over `ℒ` by continuity; monotone convergence), then `𝒦` (the
minima decrease; dominated convergence with the bound `‖G‖ + |z| + ‖a‖ + ‖h‖ + sup |η|`). Item 3 is
integration against the Gaussian density.

For item 4, scale `y = √N x`: a spherical solution exists if and only if some unit `x` has
`G x ≥ κ 1`, where `G = g`. Then `Ξ(g) = min_{‖x‖ = 1} max_{λ ∈ Λ_M} ⟪λ, κ 1 − g x⟫ ≤ 0`. By item 2
with `−g` in place of `g` (same law), `η = κ ⟪λ, 1⟫` and `𝒦`, `ℒ` the unit sphere and `Λ_M`,
`E Ξ ≥ E ψ_M(a + κ 1) − E ‖h‖`. Now `ψ_M(v) ≥ ‖v₊‖ − |v_1| 1_{v ≤ 0}`,
`E ‖(a + κ 1)₊‖ ≥ √(M gardnerFun κ − 1)` (its square has mean `M gardnerFun κ`, and it is
`1`-Lipschitz in `a`, so of variance at most `1`), `E |a_1 + κ| 1_{a + κ 1 ≤ 0} ≤ √(1 + κ²)` and
`E ‖h‖ ≤ √N`. So `E Ξ ≥ D`. `Ξ` is `1`-Lipschitz in `g` for the Euclidean norm, since
`|⟪λ, (g − g') x⟫| ≤ ‖g − g'‖`, and Gaussian concentration gives `P(Ξ ≤ 0) ≤ 2 exp(−D²/2)`.

For item 5 let `κ > 0`. Then a unit `x` with `g x ≥ κ 1` exists if and only if some `x` with
`‖x‖ ≤ 1` has `g x ≥ κ 1` (such an `x` is nonzero, and `x/‖x‖` works). The compact convex set
`{g x − κ 1 | ‖x‖ ≤ 1}` either meets the closed convex cone `ℝ^M_{≥0}`, or is strictly separated
from it; a separating functional `λ` is then `≥ 0` and nonzero and satisfies
`‖gᵀ λ‖ < κ ⟪λ, 1⟫`. So the solution set is nonempty as soon as
`Γ(g) = min_{λ ∈ Λ_M} max_{‖x‖ = 1} (⟪λ, g x⟫ − κ ⟪λ, 1⟫) ≥ 0`. Item 2, with rows indexed by
`λ` (apply it to `gᵀ`), gives `E Γ ≥ E ‖h‖ − E ψ_M(κ 1 − a) ≥ √(N − 1) − √(M gardnerFun κ)`,
using `ψ_M(v) ≤ ‖v₊‖` and the Poincaré bound `(E ‖h‖)² ≥ N − 1`. `Γ` is `1`-Lipschitz in `g`.
Item 6 follows from items 4 and 5 (and §2.1 at `κ = 0`), the identity of §1.1, item 6, and the first
Borel–Cantelli lemma, since the bounds are summable in `N`.

*Needs:* §1.1, §2.1; Tau Ceti
`TauCeti.Probability.integral_le_integral_multivariateGaussian_of_sum_nonneg`,
`TauCeti.Probability.gordon`, `TauCeti.Probability.gordon_integral`,
`ProbabilityTheory.HasLaw.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_pi`,
`TauCeti.Probability.poincareInequality_stdGaussian`,
`MeasureTheory.Measure.PoincareInequality.variance_le_of_lipschitzWith`; Mathlib
`geometric_hahn_banach_compact_closed`, `MeasureTheory.Integrable.integral_eq_integral_meas_le`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`, `MeasureTheory.integral_mono`,
`MeasureTheory.measure_limsup_atTop_eq_zero`.

**Checks.**

- `gardnerFun 0 = 1/2` gives `gardnerCapacity 0 = 2`, the capacity of §2.1; at `κ = 0` item 4 is
  sharp to first order, since it gives emptiness exactly above `α = 2`.
- `gardnerFun 1 = 1.924660` and `gardnerCapacity 1 = 0.519572`; `gardnerFun (−1) = 0.075340`, and
  the two add up to `2 = 1 + 1²`. `gardnerCapacity (−1) = 13.273`, only an upper bound (Layer 6).
- `𝒦 = {x}` and `ℒ = {λ}` in item 2: both sides equal `η(x, λ)`.
- Item 2 cannot be reversed: for `m = n = 1`, `𝒦 = ℒ = {−1, 1}` and `η = 0`, the left side is
  `E |a| − E |h| = 0` and the right side is `E min_x |G x| + E z = E |G| = 0.797885`.
- Ball versus sphere: at `κ = 0` the ball problem (St, (29)) is solved by `x = 0`, so item 5
  needs `κ > 0`. St restricts the passage from (9) to (29) to `κ > 0` in the sentence before
  (29), although St, Lemma 4, is stated for `κ ≥ 0`.

### Examples

- Ising capacity from the sphere: `spinVec` maps Ising solutions to spherical ones (§1.1), so item
  4 of §2.2 bounds the Ising critical number by `N gardnerCapacity κ`. For large margins this beats
  the first moment of §1.2: at `κ = 3`, `gardnerCapacity 3 = 0.100002` while
  `firstMomentThreshold 3 = 0.104900`; at `κ = 2` the first moment is better, `0.183218` against
  `0.200231`. Asymptotically `gardnerCapacity κ ~ 1/κ²` and `firstMomentThreshold κ ~ 2 log 2/κ²`.

### Dependencies

This block collects the *Needs:* paragraphs of the layer.

§2.1 needs §1.1, with Mathlib and Tau Ceti. §2.2 needs §1.1 and §2.1, with Mathlib and Tau Ceti.

## Layer 3: the Ising perceptron at small load

This layer follows Chapter 2 of Talagrand's first volume (T, Sections 2.2–2.5). For a smooth bounded
log-potential `u` and a small load `α = M/N`, the replica-symmetric description of the Ising
perceptron is exact. The overlap of two replicas concentrates at the solution `q` of a fixed-point
equation. The mean pressure equals an explicit replica-symmetric functional up to `C/N`. All
moments of the overlap are of the Gaussian order. The pressure has Gaussian fluctuations of order
`N^(−1/2)`. Talagrand's method has three interpolations. A smart path decouples the last spin
(cavity in the spins). A second path replaces the field of the last pattern by a Gaussian (cavity in
the patterns). A third path replaces every pattern field by a Gaussian and every spin by a spin in a
Gaussian external field. In each, the added Gaussian variables are treated as new spins: they are
integrated inside the Gibbs average.

Conventions for this layer.

- The log-potential is written `u`, as in T; it is the `f` of §1.1. Configurations, spins `σ_i`,
  patterns `g_{k,i}`, fields `S_k`, the uniform prior `μ_N`, the random pressure `p_N(u)`, the
  Gibbs law and the replica average `ν` are those of §1.1. The overlap `R_{l,l'}` of replicas `l`
  and `l'` is the `overlap` of SherringtonKirkpatrickModel §1.1. The load is `α = M/N`, except in
  the limit statements, which take a sequence `M = M_N` with `M_N/N → α` and write
  `α_N = M_N/N`. T writes `g_{i,k}` for our `g_{k,i}`.
- T sums over configurations instead of averaging. So T's `p_{N,M}(u)` of (2.11) equals
  `log 2 + E p_N(u)`, and T's functional `F` of (2.74) equals `𝓕 + log 2`, where `𝓕` is the
  functional of §3.4. Neither difference changes a Gibbs law or a derivative.
- The hypothesis (H_D) of T, (2.7): `u`, `u'` and `u''` are differentiable and
  `|u^(j)(x)| ≤ D` for `j = 0, 1, 2, 3` and every real `x`. In Lean this is the pair
  `∀ j < 3, Differentiable ℝ (iteratedDeriv j u)` and `∀ j ≤ 3, ∀ x, |iteratedDeriv j u x| ≤ D`,
  written out in each statement; no predicate is introduced for it.
- Constants. `K(D)` is the threshold of the load condition `α K(D) ≤ 1`. `C(D)`, `C(n, D)`,
  `C(D, k)` and the other constants named `C(…)` are bounds. Each depends only on the displayed
  arguments: never on `N`, `M`, the interpolation parameters `s`, `t`, `v`, or on `u` beyond the
  constant `D` of (H_D). Each statement has its own constants, chosen before `N`, `M` and `u`.
- `z`, `z_k`, `z'_i`, `ξ`, `ξ_k`, `ξ^l` are independent standard Gaussian variables, independent
  of everything else. For `q ∈ [0, 1]` write `θ = √q z + √(1 − q) ξ`, and `E_ξ` for the expectation
  in the variables named `ξ` only. Gaussian variables called spins are integrated inside the Gibbs
  average (T, (2.19)); the other ones are disorder, integrated by `E`.
- For `q ∈ [0, 1]` let `rsRHat u q = E (E_ξ[u'(θ) e^{u(θ)}] / E_ξ[e^{u(θ)}])²` (T, (2.36)). For
  `α ≥ 0`, the replica-symmetric system (RS_α) for `(q, r) ∈ [0, 1] × [0, ∞)` is (T, (2.68))

  `q = E tanh²(z √r)` and `r = α · rsRHat u q`.

  Statements are made for every solution of (RS_α); existence and uniqueness are in §3.3.

### 3.1 The interpolating system and the smart path in the last spin

Fix `N ≥ 1`, `M ≥ 0`, `s ∈ [0, 1]`, `q ∈ [0, 1]`, `r ≥ 0`, and `u` twice differentiable with `u'`
and `u''` bounded.

- Define `perceptronInterpolatingEnergy` (T, (2.76)). The disorder is `g`, `z_k` (`k ≤ M`) and
  `z'_i` (`i ≤ N`); a configuration is `(x, ξ) ∈ {−1, 1}^N × ℝ^M` with prior `μ_N ⊗ γ_M`; and
  `−H_s(x, ξ) = Σ_{k ≤ M} u(S_{k,s}) + √((1 − s) r) Σ_{i ≤ N} z'_i σ_i`, where
  `S_{k,s} = √s S_k(x) + √(1 − s) θ_k` and `θ_k = √q z_k + √(1 − q) ξ_k`. Let `⟨·⟩_s` be the Gibbs
  average, `(μ_N ⊗ γ_M).tilted (−H_s)` and its products, `ν_s = E⟨·⟩_s`, and
  `p_{N,s} = (1/N) log ∫ exp(−H_s) d(μ_N ⊗ γ_M)`, a random variable.
- Prove the endpoints. At `s = 1` the energy does not depend on `ξ`, the law of `x` under `⟨·⟩_1`
  is the Gibbs law of §1.1, so `ν_1(f) = ν(f)` for every `f` of the spins, and `p_{N,1} = p_N(u)`.
  At `s = 0` the system is a product, and
  `p_{N,0} = (1/N) Σ_{i ≤ N} log cosh(√r z'_i) + (1/N) Σ_{k ≤ M} log E_ξ exp u(θ_k)`.
- Prove the symmetries: the law of the system is invariant under permutations of the sites and
  of the patterns (acting on all replicas at once), so `ν_s(f ∘ π) = ν_s(f)` for both kinds of
  permutation `π`.
- Define the smart path (T, (2.15)–(2.16), (2.19), there for `s = 1`). For `t ∈ [0, 1]` and
  `ρ ≥ 0`, add spins `ξ'_k` (`k ≤ M`) and disorder `Y` of law `N(0, ρ)`. Write `ε = σ_N` for the
  last spin and set
  `S_{k,s,t} = √s (N^(−1/2) Σ_{i<N} g_{k,i} σ_i + √(t/N) g_{k,N} ε + √((1 − t)/N) ξ'_k)`
  `+ √(1 − s) θ_k` and
  `−H_{s,t} = Σ_{k ≤ M} u(S_{k,s,t}) + √((1 − s) r) Σ_{i ≤ N} z'_i σ_i + √(1 − t) Y ε`.
  Write `⟨·⟩_t` and `ν_t` (with `s` fixed) for its Gibbs average and replica average, `ε_l` for
  the last spin of replica `l`, and `S^l_M` for the field `S_{M,s,t}` of the last pattern `M` in
  replica `l` (for `M ≥ 1`).
- Prove that `t ↦ ν_t(f)` is continuous on `[0, 1]` for every bounded `f`, and that `ν_1 = ν_s`
  on functions that do not depend on `ξ'`.
- Prove (T, Exercise 2.2.1) that for `f` not depending on `ξ'`, `⟨f⟩_t` is the Gibbs average of
  the same energy with `u` replaced by `u_t`, where
  `exp u_t(w) = E exp u(w + √(s(1 − t)/N) ξ)`.
- Prove the decoupling at `t = 0` (T, Lemma 2.2.2): for `f⁻` a function of the first `N − 1`
  spins of `n` replicas and `I ⊆ {1, …, n}`,
  `ν_0(f⁻ Π_{l ∈ I} ε_l) = E tanh^{|I|}(z √((1 − s) r + ρ)) · ν_0(f⁻)`.
- Prove the derivative (T, Proposition 2.2.3): for `f` a function of the spins of `n` replicas
  and `0 < t < 1`, `ν_t'(f) = s · I + II`, where

  `I = α [Σ_{l<l' ≤ n} ν_t(ε_l ε_{l'} u'(S^l_M) u'(S^{l'}_M) f)`
  `− n Σ_{l ≤ n} ν_t(ε_l ε_{n+1} u'(S^l_M) u'(S^{n+1}_M) f)`
  `+ (n(n + 1)/2) ν_t(ε_{n+1} ε_{n+2} u'(S^{n+1}_M) u'(S^{n+2}_M) f)]`

  and `II` is `−ρ` times the same bracket without `α` and without the factors `u'`.
- Prove (T, Exercise 2.2.4), at `s = 1`: if the spins `ξ'_k` are omitted from `S_{k,1,t}`, the
  derivative gains the term
  `(α/2) (Σ_{l ≤ n} ν_t((u'(S^l_M)² + u''(S^l_M)) f) − n ν_t((u'(S^{n+1}_M)² + u''(S^{n+1}_M)) f))`.

Route: the endpoints and the decoupling are computations with the weights; at `t = 0` the last
spin sees only the field `√((1 − s) r) z'_N + Y`, of variance `(1 − s) r + ρ`. For the derivative,
`d(−H_{s,t})/dt = Σ_k S'_k u'(S_{k,s,t}) − ε Y/(2√(1 − t))` with
`S'_k = (√s/(2√N)) (g_{k,N} ε/√t − ξ'_k/√(1 − t))`. Apply §1.4 to the Gaussian variables
`g_{k,N}`, `Y` and the spins `ξ'_k`, using `E S'^l_k S^l_k = 0`,
`E S'^l_k S^{l'}_k = s ε_l ε_{l'}/(2N)` for `l ≠ l'`, and that different patterns are independent
(T, (2.60)). Each pattern contributes the same amount by the symmetry among patterns, which gives
the factor `α = M/N`. Without the spins `ξ'_k`, `E S'^l_k S^l_k = 1/(2N)`, which creates the
extra term.

*Needs:* §1.1, §1.4; SherringtonKirkpatrickModel §1.1; Mathlib `MeasureTheory.Measure.tilted`,
`ProbabilityTheory.gaussianReal`, `Real.tanh`.

**Checks.**

- `u` constant and `f = ε_1 ε_2` with `n = 2`: then `ν_t(f) = m₂(t) = E tanh²(√((1 − t)ρ) z)` at
  `s = 1`. The formula gives `I = 0` and `II = −ρ(1 − 4m₂ + 3m₄)` with `m₄ = E tanh⁴`. Directly,
  `d/dt E χ(√((1 − t)ρ) z) = −(ρ/2) E χ''` for `χ = tanh²`, and
  `χ'' = 2(1 − tanh²)(1 − 3 tanh²) = 2(1 − 4 tanh² + 3 tanh⁴)`. The two agree.

### 3.2 The cavity in the patterns

Fix `s, t ∈ [0, 1]`, `q ∈ [0, 1]`, `ρ ≥ 0`, `M ≥ 1`, the smart path of §3.1, and `u` with (H_D).
Call a function `f` of `n` replicas admissible if it depends on the spins `σ^l`, on the spins
`ξ_k^l`, `ξ'^l_k` for `k < M`, and on the disorder, but not on the randomness of the last pattern
(`g_{M,·}`, `z_M`, `ξ^l_M`, `ξ'^l_M`) nor on the variables `z`, `ξ^l` below.

- Define `⟨·⟩_∼`, the average of the smart path with the term `u(S_{M,s,t})` removed from the
  energy, the spins `ξ_M` and `ξ'_M` still integrated (T, (2.30)–(2.31)). Prove
  (T, (2.32)): `⟨f⟩_t = ⟨f exp Σ_{l ≤ n} u(S^l_M)⟩_∼ / ⟨exp u(S^1_M)⟩_∼^n`.
- For `v ∈ [0, 1]` let `θ^l = √q z + √(1 − q) ξ^l` with `z` new disorder and `ξ^l` new spins, let
  `S^l_v = √v S^l_M + √(1 − v) θ^l`, and define `ν_{t,v}` by (T, (2.35)):
  `ν_{t,v}(f) = E⟨f exp Σ_{l ≤ n} u(S^l_v)⟩_∼ / ⟨exp u(S^1_v)⟩_∼^n`. Prove `ν_{t,1} = ν_t`.
- Prove (T, Lemma 2.3.1): for admissible `f`, `ν_{t,0}(f) = E⟨f⟩_∼` and
  `ν_{t,0}(u'(S^1_0) u'(S^2_0) f) = rsRHat u q · E⟨f⟩_∼`.
- Prove (T, Lemma 2.3.2): for admissible `f`, `B_v = 1` or `B_v = u'(S^1_v) u'(S^2_v)`,
  `0 < v < 1`, and conjugate exponents `1 < τ₁, τ₂ < ∞`,

  `|d/dv ν_{t,v}(B_v f)| ≤ C(n, D) (ν_{t,v}(|f|^τ₁)^(1/τ₁) ν_{t,v}(|R_{1,2} − q|^τ₂)^(1/τ₂)`
  `+ ν_{t,v}(|f|)/N)`,

  and `|d/dv ν_{t,v}(B_v f)| ≤ C(n, D) ν_{t,v}(|f|)`.
- Prove (T, Lemma 2.3.4, with the constant `e^{4nD}`): `ν_{t,v}(f) ≤ e^{4nD} ν_t(f)` for every
  admissible `f ≥ 0` and every `v`.
- Prove (T, Proposition 2.3.5): for admissible `f` and conjugate `1 < τ₁, τ₂ < ∞`,
  `|ν_t(f u'(S^1_M) u'(S^2_M)) − rsRHat u q · ν_t(f)|` is at most the right side of the bound
  above with `ν_t` in place of `ν_{t,v}`.
- Prove (T, Proposition 2.3.6): if `ρ = s α · rsRHat u q`, then for `f` a function of the spins of
  `n` replicas, `0 < t < 1` and conjugate `1 < τ₁, τ₂ < ∞`,
  `|ν_t'(f)| ≤ α C(n, D) (ν_t(|f|^τ₁)^(1/τ₁) ν_t(|R_{1,2} − q|^τ₂)^(1/τ₂) + ν_t(|f|)/N)`, and
  `|ν_t'(f)| ≤ α C(n, D) ν_t(|f|)`.
- Prove (T, Lemma 2.3.7, for every `n`): under the hypothesis of the previous item, for `f ≥ 0` of
  this kind, `e^{−α C(n, D)} ν_s(f) ≤ ν_t(f) ≤ e^{α C(n, D)} ν_s(f)` for every `t ∈ [0, 1]`; in
  particular `ν_t(f) ≤ 2 ν_s(f)` when `α C(n, D) ≤ log 2`.

Route: differentiate T, (2.35), in `v`. With `S'^l_v = S^l_M/(2√v) − θ^l/(2√(1 − v))`,

`d/dv ν_{t,v}(B_v f) = ν_{t,v}(f S'^1_v u''(S^1_v) u'(S^2_v))`
`+ ν_{t,v}(f S'^2_v u'(S^1_v) u''(S^2_v))`
`+ Σ_{l ≤ n} ν_{t,v}(f B_v S'^l_v u'(S^l_v)) − n ν_{t,v}(f B_v S'^{n+1}_v u'(S^{n+1}_v))`

(the first two terms only when `B_v ≠ 1`). Integrate each term by parts with §1.4, using
`E S'^l_v S^l_v = 0` and `E S'^l_v S^{l'}_v = (s/2)(R^t_{l,l'} − q)` for `l ≠ l'` (T, (2.58), there
for `s = 1`), where `R^t_{l,l'} = (1/N)(Σ_{i<N} σ_i^l σ_i^{l'} + t ε_l ε_{l'})`. Every term then
carries a factor `R^t_{l,l'} − q` and at most four factors bounded by `D`. Bound
`|R^t − R| ≤ 1/N`, use the symmetry among replicas, and apply Hölder's inequality. The comparison
`e^{4nD}` follows from `|u| ≤ D` in T, (2.32) and (2.35), by §1.4. Proposition 2.3.5 integrates the
bound in `v` for both choices of `B_v` and compares with Lemma 2.3.1. In §3.1, `s · I` contains
the terms of Proposition 2.3.5 multiplied by `s α ε_l ε_{l'}`, and `II` the same terms with `−ρ`
and without `u'`; they cancel when `ρ = s α · rsRHat u q`. Lemma 2.3.7 integrates the second
bound in `t` from `t = 1`.

T, (2.41), prints the coefficient `−(n + 1)` for the term of the fresh replica. The derivative of
`Z^(−n)` gives `−n`, as the third Check shows. Only absolute values of the terms enter T, (2.40), so
the bound is unaffected.

*Needs:* §1.4, §3.1; Mathlib `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`,
`norm_le_gronwallBound_of_norm_deriv_right_le`.

**Checks.**

- `u` constant: `rsRHat u q = 0`, and `ν_{t,v}` does not depend on `v`.
- `u(w) = λw` (outside (H_D), but the integrals are finite): `E_ξ[u' e^u]/E_ξ[e^u] = λ`, so
  `rsRHat u q = λ²` for every `q`.
- `f = 1` and `B_v = 1`: `ν_{t,v}(1) = 1` for every `v`, so the derivative is `0`. By the symmetry
  among replicas every term `ν_{t,v}(S'^l_v u'(S^l_v))` is the same number `a`, and the formula
  gives `(n − c) a` when the fresh-replica coefficient is `−c`. So `c = n`.

### 3.3 The replica-symmetric fixed point and the overlap

Assume (H_D).

- Prove that `0 ≤ rsRHat u q ≤ D²` and `|rsRHat u q − rsRHat u q'| ≤ C(D) |q − q'|` for
  `q, q' ∈ [0, 1]`, and that `r ↦ E tanh²(z √r)` is nondecreasing and `1`-Lipschitz on `[0, ∞)`,
  with `E tanh²(z √r) ≤ min(r, 1)` (T, proof of Theorem 2.4.1).
- Prove `existsUnique_rsFixedPoint`: for `0 ≤ α ≤ 1/K(D)` the system (RS_α) has exactly one
  solution `(q(α), r(α))` (T, Theorem 2.4.1). It satisfies `q(α) ≤ r(α) ≤ α D²`.
- Prove `lipschitzWith_rsFixedPoint`: on `[0, 1/K(D)]` the map `α ↦ (q(α), r(α))` is Lipschitz
  with constant `C(D)`. (Proved here, by the implicit contraction: write `q(α) = ψ_α(q(α))` with
  `ψ_α(q) = E tanh²(z √(α · rsRHat u q))`; `ψ_α` is a `1/2`-contraction, and
  `|ψ_α(q) − ψ_{α'}(q)| ≤ D² |α − α'|` by the first item, so
  `|q(α) − q(α')| ≤ 2 D² |α − α'|`; the bound for `r(α) = α · rsRHat u q(α)` then follows from
  the Lipschitz bound for `rsRHat`. T uses the differentiability in `α` before (2.89) without
  proof.)
- Prove `perceptron_overlap_sub_sq_le` (T, Theorem 2.4.1, (2.69); for `s < 1`, T, (2.80), which T
  leaves to the reader): if `α = M/N` satisfies `α K(D) ≤ 1` and `(q, r)` solves (RS_α), then
  `ν_s((R_{1,2} − q)²) ≤ 2/N` for every `s ∈ [0, 1]` and every `N ≥ 1`. At `s = 1`:
  `ν((R_{1,2} − q)²) ≤ 2/N`.

Route: the map `q ↦ E tanh²(z √(α · rsRHat u q))` sends `[0, 1]` to itself and is
`α C(D)`-Lipschitz, a contraction for `α C(D) ≤ 1/2`. The Lipschitz bound for `rsRHat` comes from
differentiating in `q` for `0 < q < 1` and integrating by parts in `z` and `ξ`, which removes the
factors `1/√q` and `1/√(1 − q)`. The derivative in `r` of `E χ(z √r)` is `E χ''(z √r)/2`, by
Gaussian integration by parts. For the overlap, by symmetry among the sites,
`ν_s((R_{1,2} − q)²) = ν_s(f)` with `f = (ε_1 ε_2 − q)(R_{1,2} − q)`. Run the smart path of §3.1
with `ρ = s r`. At `t = 0` the last spin sees a field of variance `r`, and with
`q = E tanh²(z √r)` the decoupling gives `ν_0(f) = (1 − q²)/N`. By §3.2 with `τ₁ = τ₂ = 2`,
`|f| ≤ 2|R_{1,2} − q|` and `|f| ≤ 4`,
`|ν_t'(f)| ≤ α C(D) (4 ν_s((R_{1,2} − q)²) + 4/N)`; so
`ν_s(f) ≤ (1 − q²)/N + α C(D)(4 ν_s((R_{1,2} − q)²) + 4/N)`, and `α C(D) ≤ 1/16` gives
`ν_s((R_{1,2} − q)²) ≤ 2/N`.

*Needs:* §3.1, §3.2; Tau Ceti `TauCeti.Probability.integral_mul_eq_integral_deriv_gaussianReal`;
Mathlib `ContractingWith.fixedPoint`, `ProbabilityTheory.gaussianReal`, `Real.tanh`.

**Checks.**

- `u` constant: `q = r = 0`, the Gibbs law is uniform, and `ν((R_{1,2})²) = 1/N` exactly.
- `u(w) = λw` (outside (H_D)): `Σ_k u(S_k) = λ √α Σ_i w_i σ_i` with `w_i = M^(−1/2) Σ_k g_{k,i}`
  independent standard Gaussians, so the Gibbs law is a product with means `tanh(λ √α w_i)`.
  Then `q = E tanh²(λ √α z)` and `r = α λ²` solve (RS_α), and `ν((R_{1,2} − q)²) = (1 − q²)/N`.

### 3.4 The replica-symmetric pressure

Assume (H_D). Define `isingRSFunctional u α r q`, written `𝓕(α, r, q)`, for `α, r ≥ 0` and
`q ∈ [0, 1]` (T, (2.74), minus `log 2`):

`𝓕(α, r, q) = −r(1 − q)/2 + E log cosh(z √r) + α E log E_ξ exp u(θ)`.

For `0 ≤ α ≤ 1/K(D)` write `RS(α) = 𝓕(α, r(α), q(α))` at the solution of §3.3. Let
`𝒞_s = (1/N) Σ_{k ≤ M} u'(S^1_{k,s}) u'(S^2_{k,s})`, with the fields of §3.1 in replicas 1 and 2.

- Prove (T, (2.81)–(2.83)): for every `q ∈ [0, 1]` and `r ≥ 0`, `s ↦ E p_{N,s}` is continuous on
  `[0, 1]` and differentiable on `(0, 1)`, with
  `d/ds E p_{N,s} = −r(1 − q)/2 − (1/2) ν_s((R_{1,2} − q)(𝒞_s − r))`, and
  `E p_{N,0} = 𝓕(α, r, q) + r(1 − q)/2`. Hence
  `E p_N(u) − 𝓕(α, r, q) = −(1/2) ∫_0^1 ν_s((R_{1,2} − q)(𝒞_s − r)) ds`.
- Prove (T, Lemma 2.4.3): if `α = M/N`, `α K(D) ≤ 1` and `(q, r)` solves (RS_α), then
  `ν_s((𝒞_s − r)²) ≤ α C(D)/N` for every `s ∈ [0, 1]`.
- Prove `exists_abs_integral_pressure_sub_isingRSFunctional_le` (T, Theorem 2.4.2): under the
  same hypotheses, `|E p_N(u) − 𝓕(α, r, q)| ≤ C(D)/N`.
- Prove (T, Lemma 2.4.4): for `r > 0`, `∂𝓕/∂r = (q − E tanh²(z √r))/2`, and for `0 < q < 1`,
  `∂𝓕/∂q = (r − α · rsRHat u q)/2`. Both extend continuously to `r ≥ 0` and `q ∈ [0, 1]`. So the
  pair `(q, r)` solves (RS_α) exactly when both extended partial derivatives vanish there.
- Prove (T, (2.89)): for `α, α'` in `[0, 1/K(D)]`,
  `|RS(α') − RS(α) − (α' − α) E log E_ξ exp u(θ_α)| ≤ C(D)(α' − α)²`, where `θ_α` uses `q(α)`. In
  particular `RS` is differentiable with `RS'(α) = E log E_ξ exp u(θ_α)`, and `|RS'| ≤ D`.
- Prove: if `α_N = M_N/N → α` with `α K(D) < 1`, then
  `|E p_N(u) − RS(α)| ≤ C(D)/N + D |α_N − α|` for large `N`, and `E p_N(u) → RS(α)`.
- Prove the increment identities of the second proof (T, (2.90)–(2.92)). Write `p_{N,M}(u)` for
  the pressure with `M` patterns and `⟨·⟩` for its Gibbs average. Then
  `N(E p_{N,M+1}(u) − E p_{N,M}(u)) = E log⟨exp u(S_{M+1})⟩`. If `α = M/N` satisfies
  `α K(D) ≤ 1` and `q = q(α)`, then
  `|N(E p_{N,M+1}(u) − E p_{N,M}(u)) − E log E_ξ exp u(θ) + (1/2) rsRHat u q · ν(R_{1,2} − q)|`
  `≤ C(D)/N`, so the increment is `E log E_ξ exp u(θ)` up to `C(D)/√N`.

Route (first proof of T, Theorem 2.4.2): the derivative is §1.4 applied to all the Gaussian
variables at once. Integrating by parts in `z'_i` gives `(r/2)(1 − ν_s(R_{1,2}))`. For the pattern
terms, `E S'^l_{k,s} S^l_{k,s} = 0` and `E S'^l_{k,s} S^{l'}_{k,s} = (R_{l,l'} − q)/2`, where
`S'_{k,s} = S_k/(2√s) − θ_k/(2√(1 − s))`; only the term created by the denominator survives, which
gives `−(1/2) ν_s((R_{1,2} − q) 𝒞_s)`. Regroup. At `s = 0` the spins decouple. For the rate, the
Cauchy–Schwarz inequality, §3.3 and Lemma 2.4.3 bound the integrand by
`(2/N)^(1/2) (α C(D)/N)^(1/2)`. Lemma 2.4.3: by the symmetry among patterns
`ν_s((𝒞_s − r)²) = ν_s((α u'(S^1_{M,s}) u'(S^2_{M,s}) − r)(𝒞_s − r))`; replace `𝒞_s` by `𝒞_s⁻`,
the sum without the last pattern, at a cost `α C(D)/N`; apply Proposition 2.3.5 of §3.2 at `t = 1`
with `f = 𝒞_s⁻ − r`; and close with `2√(ab) ≤ a + b` and §3.3. Lemma 2.4.4 is Gaussian
integration by parts in `z` and `ξ`. The envelope estimate is the second-order Taylor formula for
`𝓕` at `(α, r(α), q(α))`, where the partial derivatives in `r` and `q` vanish, with the Lipschitz
bound of §3.3 on `α ↦ (q(α), r(α))`. The increment identity: the partition functions satisfy
`Z_{N,M+1} = Z_{N,M} ⟨exp u(S_{M+1})⟩`. Interpolate `S_v = √v S_{M+1} + √(1 − v) θ` in
`J(v) = E log E_ξ ⟨exp u(S_v)⟩`; by §1.4,
`J'(v) = −(1/2) E⟨(R_{1,2} − q) u'(S^1_v) u'(S^2_v) e^{u(S^1_v) + u(S^2_v)}⟩ /`
`E_ξ⟨e^{u(S^1_v) + u(S^2_v)}⟩`, `J'(0) = −(1/2) rsRHat u q · ν(R_{1,2} − q)`, and a second
integration by parts gives `|J''| ≤ C(D) ν((R_{1,2} − q)²)`. Then use §3.3.

T, (2.88), prints `α/2` for the coefficient `α`, and `E(θ'z) = 1/√q` for `1/(2√q)`, where
`θ' = ∂θ/∂q = z/(2√q) − ξ/(2√(1 − q))`. The two misprints cancel, and the formula for `∂𝓕/∂q` is
correct.

The rate `C(D)/N²` for the increment (T, (2.93)) requires `|ν(R_{1,2} − q)| ≤ C(D)/N`, which T
proves in the second volume; it is not a target of this roadmap.

*Needs:* §1.4, §§3.1–3.3; Tau Ceti
`TauCeti.Probability.integral_mul_eq_integral_deriv_gaussianReal`; Mathlib
`MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `exists_hasDerivAt_eq_slope`.

**Checks.**

- `u = c` constant: `q = r = 0`, `E p_N(u) = α c = 𝓕(α, 0, 0)` exactly, and `RS'(α) = c`.
- `u(w) = λw` (outside (H_D)): `E log E_ξ exp(λθ) = λ²(1 − q)/2`, so
  `𝓕(α, αλ², q) = E log cosh(λ √α z)` for every `q`, which is `E p_N(u)` exactly (§3.3). This agrees
  with `∂𝓕/∂q = (r − α λ²)/2 = 0`. Also
  `RS'(α) = (λ/(2√α)) E[z tanh(λ √α z)] = (λ²/2)(1 − q(α)) = E log E_ξ exp(λθ_α)`.

### 3.5 Higher moments of the overlap and of the pattern term

Assume (H_D), `α = M/N`, `α K(D) ≤ 1`, and `(q, r)` the solution of (RS_α). All statements hold
for every `s ∈ [0, 1]`; at `s = 1` they are those of T, and for `s < 1` T takes them for granted
in the proof of Theorem 2.5.3.

- Prove `perceptron_overlap_sub_pow_le` (T, Theorem 2.5.1, (2.94)): for every `k ≥ 0`,
  `ν_s((R_{1,2} − q)^(2k)) ≤ (64k/N)^k`.
- Prove `perceptron_exp_overlap_sub_sq_le`: for `0 ≤ c ≤ 1/200`,
  `ν_s(exp(c N (R_{1,2} − q)²)) ≤ 8`.
- Prove `perceptron_patternTerm_sub_pow_le` (T, Theorem 2.5.2, (2.99)): for every `k ≥ 1`,
  `ν_s((𝒞_s − r)^(2k)) ≤ (α k C(D)/N)^k`.

Route: induction on `k`, as for the Sherrington–Kirkpatrick model (T, Proposition 1.6.7). For the
overlap let `A_n = (1/N) Σ_{n ≤ i ≤ N} (σ_i^1 σ_i^2 − q)` and prove `ν_s(A_n^(2k)) ≤ (64k/N)^k`
for all `n`. By symmetry among sites `ν_s(A_n^(2k+2)) = ((N − n + 1)/N) ν_s(f)` with
`f = (ε_1 ε_2 − q) A_n^(2k+1)`. Bound `ν_0(f)` by the decoupling and
`|x^(2k+1) − y^(2k+1)| ≤ (2k + 1)|x − y|(x^(2k) + y^(2k))` (T, (2.97)), and `ν_t'(f)` by §3.2 with
`τ₁ = (2k + 2)/(2k + 1)`, `τ₂ = 2k + 2` and `x^(1/τ₁) y^(1/τ₂) ≤ x + y`. With `α C(D) ≤ 1/4` this
gives (T, (2.98)) `ν_s(A_n^(2k+2)) ≤ (1/4)(ν_s(A_n^(2k+2)) + ν_s((R_{1,2} − q)^(2k+2))) + X/2`,
with `X = (64(k + 1)/N)^(k+1)`, since `(2k + 1)/(4(k + 1)) + 1/(32(k + 1)) ≤ 1/2`. Take `n = 1`
first, then general `n`. The exponential moment: expand, use `k^k/k! ≤ e^k`, and
`64 e/200 ≤ 7/8`. The pattern term: the same induction on
`𝒞_n = (1/M) Σ_{n ≤ j ≤ M} (u'(S^1_j) u'(S^2_j) − rsRHat u q)` (T's `C_n`) with the cavity in the
patterns (T, (2.100)–(2.106)), the base case `k = 1` being Lemma 2.4.3 of §3.4.

*Needs:* §§3.1–3.4; Mathlib `abs_pow_sub_pow_le`, `Real.young_inequality_of_nonneg`,
`MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

**Checks.**

- `k = 0`: both sides of the first bound are `1`.
- `u` constant: `q = 0` and `N R_{1,2}` is a sum of `N` independent signs. So
  `ν(R_{1,2}²) = 1/N ≤ 64/N`, `ν(R_{1,2}⁴) = (3N² − 2N)/N⁴ ≤ (128/N)²`, and
  `ν(exp(c N R_{1,2}²)) ≤ (1 − 2c)^(−1/2) ≤ 8` because the signs are sub-Gaussian.

### 3.6 Fluctuations of the pressure

- Prove `abs_integral_sum_pow_sub_le`: for every `k ≥ 1` there is `C(k)` such that, if
  `X_1, …, X_n` are independent and centred with `E|X_i|^k ≤ A`, then
  `|E(Σ_i X_i)^k − a(k) (Σ_i E X_i²)^(k/2)| ≤ C(k) A n^((k−1)/2)`, where `a(k) = E z^k` (so the
  main term is `0` for odd `k`).
- Prove `abs_integral_perceptronPressure_sub_pow_sub_le` (T, Theorem 2.5.3, corrected). Assume
  (H_D), `α = M/N`, `α K(D) ≤ 1`, and `(q, r)` the solution of (RS_α). Let
  `v_X = Var log cosh(z √r)`, `v_Y = Var_z log E_ξ exp u(θ)`, and `b = v_X + α v_Y − q r`. For every
  `k ≥ 1` there is `C(D, k)` such that

  `|E(p_N(u) − 𝓕(α, r, q))^k − a(k) b^⌊k/2⌋ N^(−k/2)| ≤ C(D, k) N^(−(k+1)/2)`,

  and `b ≥ 0`. (For odd `k` the main term is `0`, since `a(k) = 0`.)
- Prove `tendsto_perceptronPressure_gaussianReal`: if `M_N/N → α` with `α K(D) < 1`, and `q_N`,
  `r_N` solve (RS_{α_N}) for `α_N = M_N/N`, then `√N (p_N(u) − 𝓕(α_N, r_N, q_N))` converges in
  distribution to `N(0, b(α))`, where `b(α)` is `b` at the solution of (RS_α).

T, Theorem 2.5.3, prints `b = v_X − q r`, and writes `p_{N,M}(u)`, its name (2.11) for the
expected pressure, for the random pressure. At `s = 0` of §3.1 the random pressure is
`(1/N) Σ_{i ≤ N} log cosh(√r z'_i) + (1/N) Σ_{k ≤ M} log E_ξ exp u(θ_k)`, whose variance is
`(v_X + α v_Y)/N`, and T's induction starts from this value. So the variance is
`(v_X + α v_Y − q r)/N`; the second Check confirms it on an exactly solvable case.

Route (T, proof of Theorem 2.5.3): let `V(s) = p_{N,s} − E p_{N,0} + s r(1 − q)/2`, the centred
pressure of §3.1 at parameters `(q, r)`, `b(s) = v_X + α v_Y − q r s`, and `m_k(s) = E V(s)^k`.
By the second identity of §1.4, `m_k'(s)` is the sum of three terms (T, (2.108)): two contain
`(R_{1,2} − q)(𝒞_s − r)` and `V(s)^(k−1)` or `V(s)^(k−2)/N`, and the third is
`−(q r/(2N)) k(k − 1) E V(s)^(k−2)`. Hölder's inequality and §3.5 bound the first two by
`C(D, k) (E|V(s)|^k)^((k−1)/k)/N` and `C(D, k) (E|V(s)|^k)^((k−2)/k)/N²`. For even `k`, Young's
inequality gives `m_k' ≤ C(D, k)(m_k + N^(−k/2))`; with `m_k(0) ≤ C(D, k) N^(−k/2)` (the first
target), Grönwall's inequality gives `E V(s)^k ≤ C(D, k) N^(−k/2)` for all `k`. Then the first
two terms are `O(N^(−(k+1)/2))`, and
`m_k'(s) = (b'(s)/N)(k(k − 1)/2) E V(s)^(k−2) + O(N^(−(k+1)/2))`. Induction on `k`, with
`a(k) = (k − 1) a(k − 2)`, gives `E V(s)^k = a(k) b(s)^⌊k/2⌋ N^(−k/2) + O(N^(−(k+1)/2))`; at `s = 0`
this is the first target, with `n = N + M` variables. At `s = 1`, `V(1) = p_N(u) − 𝓕(α, r, q)`.
For `b ≥ 0`: the case `k = 2` at `(jN, jM)`, `j → ∞`, gives `b ≥ 0` for rational `α`, and `b` is
continuous in `α`. The convergence in distribution follows by the method of moments, since `b(α_N)`
tends to `b(α)` by §3.3.

*Needs:* §1.4, §3.1, §§3.3–3.5; Tau Ceti `TauCeti.Probability.isMomentDeterminate_gaussianReal`,
`MeasureTheory.ProbabilityMeasure.tendsto_of_tendsto_integral_pow_of_isMomentDeterminate`,
`TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal`; Mathlib
`norm_le_gronwallBound_of_norm_deriv_right_le`, `Real.young_inequality_of_nonneg`.

**Checks.**

- `u = c` constant: `p_N(u) = α c` is not random, `r = q = 0`, and `b = 0`.
- `u(w) = λw` (outside (H_D), but every step of the proof applies): `p_N(u) = (1/N) Σ_i log
  cosh(λ √α w_i)` with independent standard Gaussians `w_i` (§3.3), whose variance is `v_X/N`. Here
  `r = α λ²`, `log E_ξ exp(λθ) = λ √q z + λ²(1 − q)/2` so `v_Y = λ² q`, and `α v_Y = q r`. So
  `b = v_X`, the exact variance; T's printed value `v_X − q r` is smaller by `q r > 0` when
  `λ ≠ 0`.

### 3.7 Decorrelation of the spins

- Prove `exists_integral_sq_integral_prod_spin_sub_le_of_sitePerm`: for every `n` there is
  `C₁(n)`, with `C₁(0) = C₁(1) = 0`, such that the following holds. Let `ω ↦ G_ω` be a random
  probability measure on `{−1, 1}^N`, measurable in `ω`, whose law is invariant under every
  permutation of the sites. Write `⟨·⟩` for the average under `G_ω` and its products and
  `ν = E⟨·⟩`. Then for every `q ∈ [−1, 1]` and every set `S` of `n` sites,
  `E(⟨Π_{i∈S} σ_i⟩ − Π_{i∈S} ⟨σ_i⟩)² ≤ C₁(n) ν((R_{1,2} − q)²)` (T, Proposition 1.4.14, whose
  proof uses only the symmetry among sites). One can take `C₁(p + 1) = 8p(p + 1)^(p+1) + 2C₁(p)`.
- Prove `perceptron_integral_sq_integral_prod_spin_sub_le`: under (H_D), `α = M/N` and
  `α K(D) ≤ 1`, the Gibbs law of the perceptron satisfies
  `E(⟨Π_{i∈S} σ_i⟩ − Π_{i∈S} ⟨σ_i⟩)² ≤ 2 C₁(|S|)/N`. If `G_{N,n}` is the law of
  `(σ_1, …, σ_n)` under the Gibbs law and `μ_n` the product law with the same means, then
  `E(Σ_η |G_{N,n}{η} − μ_n{η}|)² ≤ C₂(n)/N`, with `C₂(n)` depending on `n` only.

Route: as in SherringtonKirkpatrickModel §2.5, which proves the bound for its models by this
argument. By induction on `n` it is enough to bound `E⟨σ_{i_1} ⋯ σ_{i_{n−1}} σ̇_{i_n}⟩²`, where
`σ̇ = σ − ⟨σ⟩`. By the symmetry among sites this does not depend on the distinct sites chosen, so
it is at most `N^n/(N(N − 1) ⋯ (N − n + 1))` times the sum over all `n`-tuples, which is a replica
average of `R_{1,2}^(n−1)` times a centred overlap. Replace `R_{1,2}^(n−1)` by
`R_{1,2}^(n−1) − q^(n−1)` and use Jensen's inequality. For the perceptron, permuting the columns of
`g` preserves its law, so the Gibbs law is site-symmetric, and §3.3 gives the rate. The second bound
expands both laws on `{−1, 1}^n` in products of spins.

*Needs:* §1.1, §3.3; SherringtonKirkpatrickModel §1.1; Mathlib
`MeasureTheory.measurePreserving_piCongrLeft`.

**Checks.**

- `|S| = 1`: both sides vanish, matching `C₁(1) = 0`.
- `u` constant: the Gibbs law is a product, and the left sides vanish.

### Examples

- `u = c` constant: no constraint acts. The Gibbs law is uniform, `q = r = 0`,
  `p_N(u) = 𝓕(α, 0, 0) = α c`, and `ν((R_{1,2})²) = 1/N`.
- `u(w) = λw` lies outside (H_D) but is exactly solvable: the Gibbs law is a product law in the
  random field `λ √α w_i`, `p_N(u) = (1/N) Σ_i log cosh(λ √α w_i)`, `r = α λ²`,
  `q = E tanh²(λ √α z)`, and `𝓕(α, r, q) = E p_N(u)` for every `N`. It fixes the variance of
  §3.6.
- `u(w) = −β(1 − tanh w)/2` with `β ≥ 0`, a smooth penalty for `S_k < 0`, satisfies (H_D) with
  `D = β`, because `|tanh'| ≤ 1`, `|tanh''| ≤ 1` and `|tanh'''| ≤ 2`. The results hold for
  `α ≤ 1/K(β)`, a load that tends to `0` as `β → ∞`.

### Dependencies

This block collects the *Needs:* paragraphs of the layer.

§3.1 needs §1.1, §1.4 and SherringtonKirkpatrickModel §1.1, with Mathlib. §3.2 needs §1.4 and §3.1,
with Mathlib. §3.3 needs §3.1 and §3.2, with Mathlib and Tau Ceti. §3.4 needs §1.4 and §§3.1–3.3,
with Mathlib and Tau Ceti. §3.5 needs §§3.1–3.4, with Mathlib. §3.6 needs §1.4, §3.1 and §§3.3–3.5,
with Mathlib and Tau Ceti. §3.7 needs §1.1, §3.3 and SherringtonKirkpatrickModel §1.1, with Mathlib.

## Layer 4: the spherical perceptron at positive temperature

This layer computes the volume of the set of points of the sphere of radius `√N` that satisfy `M`
random linear constraints with margin `κ ≥ 0`. This is Gardner's volume formula, proved by
Shcherbina and Tirozzi (ST, Theorem 3). The route goes through a model on all of `ℝ^N` in which the
constraints are smoothed and a Gaussian confinement makes the Gibbs measure strongly log-concave:
the Shcherbina–Tirozzi model of Talagrand's first volume (T, Chapter 3). Strong log-concavity gives
concentration of the overlaps with no high-temperature condition (§§4.1–4.2). The cavity method then
gives the replica-symmetric equations (§4.3). For hard constraints the replica-symmetric functional
(T, (3.121)) has exactly one critical point when the load is below `2` (§4.4), and this critical
point computes the free energy of the smoothed model as the smoothing vanishes (§4.5). Two further
steps are not in T, Volume I. The first removes the smoothing at fixed `N`, uniformly in `N` (§4.6,
after ST). The second passes from Gaussian confinement in `ℝ^N` to the sphere by a Legendre
transform in the confinement (§4.7, after ST, Corollary 1). §4.7 ends with the statement at `κ = 0`
used by Layer 7: the Gardner–Derrida formula of Altschuler–Tikhomirov (AT, Theorem 3).

**Translation of the sources.** `T` writes the Hamiltonian (T, (3.1)) as
`−H(σ) = Σ_{k≤M} u(N^{−1/2} Σ_{i≤N} g_{i,k} σ_i) + h Σ_i g_i σ_i − κ‖σ‖²`. In this layer:

- the confinement `κ > 0` of T is `c > 0`, because `κ` is the margin in this roadmap;
- T's margin `τ ≥ 0` (T, Section 3.3) is `κ ≥ 0`;
- T's patterns `g_{i,k}` are `g_{k,i}`, pattern index first, and T's field variables `g_i` are
  `y_i`;
- in ST, the margin `k` is `κ`, the confinement `z/2` is `c`, the function `H` is the Gaussian
  tail `Ψ`, and the patterns `ξ^{(µ)}` with `±1` entries are replaced by Gaussian patterns (see
  §4.6);
- in AT, the matrix `A` has the patterns as rows, and `{Aσ > 0}` has the same Lebesgue measure
  as `{Aσ ≥ 0}` almost surely, since each boundary hyperplane is Lebesgue-null.

T's overlap `R_{l,l'} = σ^l · σ^{l'}/N` on `ℝ^N` restricts to the spherical overlap of this
roadmap on the sphere. `Ψ(x) = P(G ≥ x)` is the standard Gaussian tail. `K` is a constant that
depends only on the parameters named in the statement (in §§4.2–4.3, only on `c₀`, `h₀`, `D`).

The whole-space model uses Lebesgue measure on `ℝ^N` as reference measure, as in T, and not
the uniform probability `μ_N` of the pressure `p_N`. With `c = 1/2` the two are related by
`(1/N) log ∫ exp(−H) dσ = (1/N) log ∫ exp(Σ_k u(S_k) + h Σ_i y_i σ_i) dγ_N + ½ log(2π)`,
where `γ_N` is the standard Gaussian law on `ℝ^N`.

### 4.1 Convexity tools: Maurey's inequality and log-concave marginals

Prove Maurey's concentration inequality for strongly log-concave laws (T, Theorem 3.1.4), in
the generality that allows a hard wall. Let `N ≥ 1`, let `C ⊆ ℝ^N` be convex and measurable
with positive Lebesgue measure, let `c > 0`, and let `H : C → ℝ` satisfy
`½(H(x) + H(y)) − H((x + y)/2) ≥ c ‖(x − y)/2‖²` for `x, y ∈ C` (T, (3.4)), with `exp(−H)`
integrable on `C`. Let `μ` be the probability on `C` with density proportional to `exp(−H)`.
(T allows `H = +∞`; this is the same statement with `C = {H < ∞}`, as T says after the proof.)

- `integral_exp_infDist_sq_le_inv`: for every set `B ⊆ ℝ^N` with `μ(B) > 0` (outer measure
  when `B` is not measurable), `∫ exp((c/2) d(x, B)²) dμ(x) ≤ 1/μ(B)` (T, (3.14)).
- `integral_exp_sq_sub_integral_le_four`: if `f` is `A`-Lipschitz on `C` with `A > 0`, then
  `∫ exp((c/(8A²)) (f − ∫ f dμ)²) dμ ≤ 4` (T, (3.16)).
- `integral_sub_integral_pow_le_of_lipschitz`: under the same hypothesis,
  `∫ (f − ∫ f dμ)^{2k} dμ ≤ 4 (8kA²/c)^k` for every `k ≥ 1` (T, (3.17)).

Route. Apply the Prékopa–Leindler inequality with `s = 1/2` to
`U = exp((c/2) d(·, B)² − H)`, `V = 1_B exp(−H)` and `W = exp(−H)`. The midpoint gap and
`d((x + y)/2, B) ≤ ‖x − y‖/2` for `y ∈ B` give the pointwise hypothesis (T, proof of Theorem
3.1.4). Then (3.16) follows from (3.14) with `B` a sublevel set of `f` at a median, and (3.17)
from (3.16). A function that is Lipschitz on `C` extends to `ℝ^N` with the same constant, so
the statements only need the Lipschitz property on `C`.

Prove the two one-dimensional lemmas of T, Section 3.2.

- `integral_sq_sub_mul_exp_le` (T, Lemma 3.2.2): let `a > 0` and let `w : ℝ → ℝ` be
  differentiable, with `a(x − x₀)² ≤ −w′(x)(x − x₀)` for all `x`. Then `exp w` and
  `(x − x₀)² exp w` are integrable, and `a ∫ (x − x₀)² exp w ≤ ∫ exp w`. T assumes `w″ ≤ −a`
  and `w′(x₀) = 0`, which imply the hypothesis.
- `variance_tilted_gaussianReal_le_one` (T, (3.71)–(3.73)): if `v : ℝ → ℝ` is concave, the
  standard Gaussian law tilted by `exp v` has variance at most `1`. Equivalently,
  `E((G² − 1) e^{v(G)})/E e^{v(G)} ≤ (E(G e^{v(G)})/E e^{v(G)})²`.

Prove the law of one coordinate under a confined log-concave measure,
`logConcave_lastCoordinate` (T, Lemma 3.2.5). Let `T₀ ≤ 0` be concave on `ℝ^N`, let `c, c′ > 0`,
let `a ∈ ℝ^N`, let `C ⊆ ℝ^N` be convex and measurable, and let `Q` have density proportional to
`1_C(σ) exp(T₀(σ) − c‖σ‖² − c′σ_N² + Σ_i a_i σ_i)`. Write `σ = (ρ, ε)` with `ε = σ_N`. Then the
function `ε ↦ ∫_{ρ : (ρ,ε) ∈ C} exp(T₀(σ) − c Σ_{i<N} σ_i² + Σ_{i<N} a_i σ_i) dρ`, with values
in `[0, ∞]`, is log-concave in the sense of Tau Ceti's `TauCeti.LogConcave`. The law of `σ_N`
under `Q` has density proportional to this function times `exp(−(c + c′)ε² + a_N ε)`. Stating
log-concavity with values in `[0, ∞]` avoids `log 0` on the boundary of the projection of `C`.

*Needs:* Tau Ceti `TauCeti.hasPrekopaLeindler_volume`, `TauCeti.LogConcave`,
`TauCeti.LogConcave.lintegral_prod_right`, `TauCeti.LogConcave.setLIntegral_prod_right`; Mathlib
`MeasureTheory.Measure.tilted`, `isProbabilityMeasure_tilted`, `LipschitzOnWith.extend_real`,
`Metric.infDist`, `ProbabilityTheory.gaussianReal`.

**Checks.**
- `H(x) = c‖x‖²` on `C = ℝ^N` has equality in the midpoint gap, and `μ` is the centred Gaussian
  law with covariance `(2c)^{−1} I`. For `f(x) = x₁` (`A = 1`) and `k = 1`, (3.17) gives
  `Var x₁ = 1/(2c) ≤ 32/c`.
- `B = ℝ^N` gives equality in (3.14): both sides equal `1`.
- `v = 0` gives variance `1` in the second lemma, and `v(x) = −x²/2` gives `1/2`.
- In the first lemma, `w(x) = −a x²/2` gives `a ∫ x² e^w = a · √(2π/a) /a = ∫ e^w`: equality.

### 4.2 The Shcherbina–Tirozzi model and the concentration of the overlaps

Define, for `N ≥ 1`, `M ≥ 0`, `u : ℝ → ℝ`, `c > 0`, `h ∈ ℝ`, patterns `g : Fin M → Fin N → ℝ`
and field variables `y : Fin N → ℝ`, the Hamiltonian `stHamiltonian` on
`EuclideanSpace ℝ (Fin N)`,

    H(σ) = −Σ_{k<M} u(S_k(σ)) − h Σ_i y_i σ_i + c‖σ‖²,   S_k(σ) = N^{−1/2} Σ_i g_{k,i} σ_i,

its partition function `stPartitionFunction` `Z = ∫ exp(−H(σ)) dσ` (Lebesgue measure), its Gibbs
law `stGibbs` (Lebesgue measure tilted by `−H`), and `stFreeEnergy`
`p_{N,M} = E (1/N) log Z`, with `g` and `y` independent standard Gaussian arrays (T, (3.1),
(3.5), (3.131)). Define `stRadius`, `B* = N + (Σ_{k,i} g_{k,i}²)^{1/2} + Σ_i y_i²` (T, (3.27)).

The standing hypotheses, numbered as in T, are:

- (3.2) `u ≤ 0` and `u` is concave;
- (3.6) `u(x) ≥ −D(1 + |x|)` for all `x`;
- (3.7) `u` is differentiable and `|u′| ≤ D`, and `u′` is `D`-Lipschitz (T writes
  `|u″| ≤ D`; only the Lipschitz bound on `u′` is used);
- (3.25) `c ≥ c₀ > 0`, `0 ≤ h ≤ h₀`, `M ≤ 10N`.

Under (3.2) the Hamiltonian satisfies the midpoint gap of §4.1 with constant `c` (T, (3.4)).
Under (3.2) and (3.6), `0 < Z < ∞` for every `g, y`. The law of the model is unchanged when
`(h, y)` is replaced by `(−h, −y)`, so the sign condition on `h` is no restriction.

Prove:

- `stGibbs_exp_norm_sq_le` (T, Lemmas 3.1.5–3.1.6 and Corollary 3.1.7): under `u ≤ 0` (part
  of (3.2)), (3.6) and (3.25), `⟨exp((c/2)‖σ‖²)⟩ ≤ exp(K B*)`, and hence
  `⟨‖σ‖^{2k}⟩ ≤ (K B*)^k` for `k ≤ 4N` (T, Corollary 3.1.9). The hypothesis `u ≤ 0` is a
  standing assumption of T, used in Lemma 3.1.5, and it cannot be dropped: `u(x) = x²`
  satisfies (3.6), but `Z = ∞` once `‖g‖²_op/N > c`.
- `stRadius_moments` (T, Lemma 3.1.10 and (3.33)): if `M ≤ 10N`, then `E exp(B*/4) ≤ exp(4N)`
  and `E (B*)^k ≤ (40N)^k` for `k ≤ N`. T writes `exp(LN)` and `(KN)^k`; the explicit
  constants are proved here. The first display of (3.33), with coefficient `1/(8N)` of
  `Σ_{k,i} g_{k,i}²`, and `−log(1 − t) ≤ 4t/3` for `t ≤ 1/4` give
  `log E exp(B*/4) ≤ 3N/8 + M/6 + (N/2) log 2 < 2.4N`. Then T, (3.29), gives
  `E (B*/4)^k ≤ 2^k(k^k + (2.4N)^k) ≤ 2(4.8N)^k`, so `E (B*)^k ≤ 2(19.2N)^k ≤ (40N)^k`.
- `stGibbs_overlap_thermal` (T, Theorem 3.1.11 and Proposition 3.1.12): under (3.2), (3.6) and
  (3.25), for `l, l′ ∈ {1, 2}` and `k ≤ N`,
  `⟨(R_{l,l′} − ⟨R_{l,l′}⟩)^{2k}⟩ ≤ (K k B*/N²)^k`, and hence
  `ν((R_{l,l′} − ⟨R_{l,l′}⟩)^{2k}) ≤ (Kk/N)^k`.
- `stOverlap_concentration` (T, Theorem 3.1.1 = Theorem 3.1.18, (3.8)–(3.9)): under (3.2),
  (3.6), (3.7) and (3.25), for `1 ≤ k ≤ N/4`,
  `ν((R_{1,1} − ν(R_{1,1}))^{2k}) ≤ (Kk/N)^k` and `ν((R_{1,2} − ν(R_{1,2}))^{2k}) ≤ (Kk/N)^k`.

Route. The thermal bound applies §4.1 to the Gibbs law: `R_{1,2}` is split into
`(σ¹ · σ² − σ¹ · b)/N + (σ¹ · b − ‖b‖²)/N` with `b = ⟨σ⟩`, two linear functions, and `R_{1,1}` is
truncated at radius `(B*)^{1/2}` (T, (3.34)–(3.43)). The disorder bound views `⟨R_{1,1}⟩` and
`⟨R_{1,2}⟩` as functions of the standard Gaussian vector `(g, y)`. Their gradient has squared norm
at most `K/N` on the convex set `{B* ≤ LN, ‖g‖²_op ≤ LN}`, for a numerical constant `L` (T, Lemmas
3.1.13–3.1.15 and Proposition 3.1.16). For `L` large this set has Gaussian measure at least
`1 − Le^{−N}` (T, (3.54)), by Markov's inequality with `stRadius_moments` and by the norm bound of
RandomMatrices §2.4. Apply §4.1 to the standard Gaussian law conditioned on it (T, Proposition
3.1.17).

*Needs:* §4.1; RandomMatrices §2.4; Tau Ceti `TauCeti.Probability.hasPrekopaLeindler_stdGaussian`;
Mathlib `ProbabilityTheory.stdGaussian`.

**Checks.**
- `M = 0`, `h = 0`: the Gibbs law is `N(0, (2c)^{−1} I)`, `R_{1,1} = ‖σ‖²/N` has mean `1/(2c)`
  and variance `1/(2c²N)`, of order `1/N` as (3.8) says.
- `M = 0`: `Z = (π/c)^{N/2} exp((h²/(4c)) Σ_i y_i²)` (T, proof of Theorem 3.3.2).
- With `c = 0` the measure is not finite for `M = 0`: strong convexity is needed.

### 4.3 The cavity path and the replica-symmetric equations

Strengthen (3.7) to the standing hypothesis of T, Section 3.2:

- (3.95) `u` is four times differentiable and `|u^{(j)}| ≤ D` for `1 ≤ j ≤ 4`.

Define `stRSParams`. For `0 ≤ q < ρ` and `θ = z√q + ξ√(ρ − q)`, with `z, ξ` independent
standard Gaussians and `E_ξ` the average in `ξ` only, set (T, (3.67)–(3.69), where `r⋆` and `r̄⋆`
are called `Ψ` and `Ψ̄`)

    r⋆(q, ρ) = α E (E_ξ(u′(θ) e^{u(θ)}) / E_ξ e^{u(θ)})²,
    r̄⋆(q, ρ) = α E (E_ξ((u″(θ) + u′(θ)²) e^{u(θ)}) / E_ξ e^{u(θ)}).

The replica-symmetric equations `stRSEquations` for `(q, ρ, r, r̄)` are `r = r⋆(q, ρ)`,
`r̄ = r̄⋆(q, ρ)` and, with `a = 2c + r − r̄`,

    ρ = 1/a + (r + h²)/a²,   q = (r + h²)/a²     (T, (3.76)–(3.77)).

Define the quenched overlaps `q_{N,M} = ν(R_{1,2})` and `ρ_{N,M} = ν(R_{1,1})` (T, (3.59)), and
the cavity interpolation `ν_t`, `0 ≤ t ≤ 1`. It is the Gibbs average for the Hamiltonian of T,
(3.61): the last spin enters the patterns with factor `√t`, and it receives a Gaussian field
`√(1 − t) Y` with `E Y² = r` and the extra term `−(1 − t)(r − r̄)σ_N²/2`.

Prove:

- `stRSParams_rbar_le` (T, Lemma 3.2.3): `r̄⋆(q, ρ) ≤ r⋆(q, ρ)` for `u` concave and twice
  differentiable. No upper bound on `u` is needed. Hence `a ≥ 2c > 0`.
- `stCavity_hasDerivAt` (T, Proposition 3.2.1): for `f` measurable of polynomial growth on
  `(ℝ^N)^n` and `0 < t < 1`, `ν_t′(f)` is the sum of the five terms I–V of T, Proposition
  3.2.1. All `M` constraints are kept in the sum.
- `stCavity_endpoint` (T, Proposition 3.2.4): `ν₀(ε₁²) = 1/a + (r + h²)/a²` and
  `ν₀(ε₁ε₂) = (r + h²)/a²` with `a = 2c + r − r̄`, where `ε_l = σ_N^l`.
- `stRSEquations_approx` (T, Proposition 3.2.12, with Proposition 3.2.4): under (3.2), (3.6),
  (3.95) and (3.25), with `α = M/N`, `r = r⋆(q_{N,M}, ρ_{N,M})`, `r̄ = r̄⋆(q_{N,M}, ρ_{N,M})` and
  `a = 2c + r − r̄`, the two equations (3.76)–(3.77) hold for `(q_{N,M}, ρ_{N,M})` with error at
  most `K/√N`.
- `stRSEquations_sharp` (T, Theorem 3.2.14): the same with error at most `K/N`.
- `exists_stRSEquations_solution` (T, the paragraph after Proposition 3.2.12): for
  `0 ≤ α ≤ 10`, `c > 0`, `h ∈ ℝ` and `u` satisfying (3.2), (3.6) and (3.95), the
  replica-symmetric equations have a solution with `0 ≤ q < ρ`.

Route. Proposition 3.2.1 is Gaussian integration by parts in the patterns of the last spin and
in `Y` (§1.4), with differentiation under the Gibbs average. Proposition 3.2.12 bounds each term
of Proposition 3.2.1 with §4.2 applied uniformly to the interpolated measures `ν_t`. The
interpolated Gibbs law is again strongly log-concave. Its last coordinate is controlled by
`logConcave_lastCoordinate` and `integral_sq_sub_mul_exp_le` (T, Lemmas 3.2.6–3.2.11). For
Theorem 3.2.14 the sketch in T needs three repairs. A second-order expansion in the cavity
parameter `v` applies up to six derivatives to the thermal weight, so smooth the weight and
use a weighted Taylor bound. Prove the estimates for `c` in a bounded interval and rescale
the spins to reach every `c ≥ c₀`. Track four replicas of the last spin. The existence
statement takes a subsequential limit of `(q_{N,M}, ρ_{N,M})` along `M = ⌊αN⌋`, which is
bounded by §4.2, and passes to the limit in the approximate equations.

*Needs:* §1.4, §4.1, §4.2; Tau Ceti
`TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`; Mathlib
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- `α = 0`: `r = r̄ = 0`, so `ρ − q = 1/(2c)` and `q = h²/(4c²)`. These are the variance and the
  squared mean of a coordinate of `N(h y_i/(2c), 1/(2c))` averaged over `y_i`.
- `u = 0`: `r⋆ = r̄⋆ = 0` for every `α`, and the equations reduce to the `α = 0` case.
- `u(x) = −x²/2` is concave but violates (3.6) and (3.95)'s first-derivative bound; the
  Gaussian computation still gives `r⋆ − r̄⋆ = α/(1 + ρ − q) ≥ 0`, as Lemma 3.2.3 predicts.

### 4.4 The hard-wall replica-symmetric functional

Fix the margin `κ ≥ 0`. Define `hardRSFunctional`, for `α ≥ 0`, `c > 0`, `h ∈ ℝ` and
`0 ≤ q < ρ` (T, (3.121)),

    F(q, ρ) = α E log Ψ((κ − z√q)/√(ρ − q)) + q/(2(ρ − q)) + ½ log(ρ − q) − cρ
              + (h²/2)(ρ − q).

It is the function of T, (3.116), for `exp u = 1_{[κ,∞)}`. The Gaussian hazard rate of T,
(3.132), is the inverse Mills ratio `ℰ = φ/Ψ` of the Conventions, and `ℰ = −(log Ψ)′`.

Prove:

- `hardRS_saddle` (T, Proposition 3.3.11 and Corollary 3.3.12): in the variables
  `x = q/(ρ − q) > 0` and `ρ > 0`, the function `F̃(x, ρ) = F(q, ρ)` of T, (3.149), satisfies
  `∂²F̃/∂ρ² < 0`, and `∂/∂x(((x + 1)/x) ∂F̃/∂x) > 0` when `(α, h) ≠ (0, 0)`. Hence for fixed `ρ`
  the function `q ↦ F(q, ρ)` has at most one critical point, which is its minimum. T's proof
  shows `≤ 0` and `≥ 0`; the strict inequalities are proved here. In T's formula for
  `2∂²F̃/∂ρ²` the term `−1/ρ²` is negative. In (3.156) the first term is nonnegative, the
  middle term is `(α/x²) E(ℰ(W)²(1 + W² − Wℰ(W)))`, positive when `α > 0` by the strict form
  of (3.136) below, and the last term is positive when `h ≠ 0`. For `α = h = 0` the second
  expression is identically `0` by (3.152).
- `existsUnique_hardRS_critical` (T, Theorem 3.3.1): for `0 ≤ α < 2`, `c > 0`, `h ∈ ℝ` and `κ ≥ 0`
  there is exactly one pair `(q₀, ρ₀)` with `0 ≤ q₀ < ρ₀` and `∂F/∂q(q₀, ρ₀) = 0 = ∂F/∂ρ(q₀, ρ₀)`,
  the derivative in `q` being the right derivative when `q₀ = 0`. Two further facts are not in T and
  are proved here: the case `q₀ = 0` occurs only for `α = h = 0`, and the pair is continuous in
  `(α, c, h)` on `[0, 2) × (0, ∞) × ℝ`. For the first, Gaussian integration by parts and
  `ℰ′ = ℰ² − vℰ` give the right derivative `∂F/∂q(0, ρ) = −αℰ(κ/√ρ)²/(2ρ) − h²/2`, which is negative
  unless `α = h = 0`; for `α = h = 0`, `∂F/∂q = q/(2(ρ − q)²)`. For the second, the hard pair is a
  limit of soft solutions (Route), so it obeys the bounds of `stRS_apriori_bounds`, which are
  uniform on compact subsets of `[0, 2) × (0, ∞) × ℝ`. Along converging parameters, a subsequence of
  the hard pairs therefore converges, its limit is a critical pair at the limiting parameters, and
  uniqueness identifies it.
- `hardRSValue`, `RS₀(α) = F(q₀, ρ₀)` (T, (3.123)), and `hardRSValue_eq_iSup_iInf`:
  `RS₀(α) = sup_{ρ>0} inf_{0≤q<ρ} F(q, ρ)`, by the saddle structure of the first item.
- `hasDerivAt_hardRSValue` (T, Lemma 3.3.6): `d RS₀/dα = E log Ψ((κ − z√q₀)/√(ρ₀ − q₀))`.
- `stRS_apriori_bounds` (T, Proposition 3.3.3, corrected): let `0 < c₀ ≤ c₁`, `α₀ < 2` and
  `h₀ ≥ 0`. There is `C`, depending only on `c₀, c₁, α₀, h₀, κ`, such that for every
  `0 ≤ α ≤ α₀`, `c₀ ≤ c ≤ c₁`, `|h| ≤ h₀` and every concave `u ≤ 0`, twice differentiable with
  bounded `u′, u″` and `u = 0` on `[κ, ∞)`, every solution of the replica-symmetric equations of
  §4.3 satisfies `0 ≤ q < ρ`, `q, ρ ≤ C` and `1/(ρ − q) ≤ C`.
- `stRS_near_hard` (T, Corollary 3.3.4): given moreover `ε > 0`, there is `ε′ > 0` such that if
  also `exp u(κ − ε′) ≤ ε′`, every such solution satisfies `|q − q₀| ≤ ε` and `|ρ − ρ₀| ≤ ε`,
  where `(q₀, ρ₀)` is the hard critical pair at `(α, c, h)`. Here `ε′` depends only on
  `(κ, α₀, c₀, c₁, h₀, ε)`, not on `u`.
- `stRS_near_hard_approx`: the same conclusion, with `2ε` in place of `ε`, for approximate
  solutions. (Proved here.) Fix one `u` as in `stRS_near_hard`, with `|u′|, |u″| ≤ D`, and
  fix `B > 0`. There is `η > 0`, depending on `u`, `B` and the parameters above, with the
  following property for every `(α, c, h)` in the ranges above. If `0 ≤ q < ρ ≤ B` satisfy
  the two equations (3.76)–(3.77), with `r = r⋆(q, ρ)`, `r̄ = r̄⋆(q, ρ)` and `a = 2c + r − r̄`,
  up to an error at most `η`, then `|q − q₀| ≤ 2ε` and `|ρ − ρ₀| ≤ 2ε`. Argument: since
  `0 ≤ r⋆ ≤ αD²` and `|r̄⋆| ≤ α(D + D²)`, `a` stays bounded, so `ρ − q ≥ 1/a − 2η` stays
  bounded below for small `η`. If the claim failed for every `η`, approximate solutions with
  errors `η_n → 0` would have a subsequence converging, together with their parameters. Since
  `r⋆` and `r̄⋆` are continuous in `(α, q, ρ)` by dominated convergence, the limit is an exact
  solution, so it lies within `ε` of the hard pair at the limiting parameters by
  `stRS_near_hard`. The hard pair is continuous in `(α, c, h)`, which contradicts the
  distance `2ε` along the sequence.

The Gaussian-tail facts used are: `ℰ(v) ≥ v`, `ℰ′ = ℰ² − vℰ ≥ 0`, `vℰ(v) ≤ 1 + v²`
(T, Lemma 3.3.7). The last inequality is strict for every `v`. (Proved here.) T's proof writes
`(1 + v²)√(2π) Ψ(v) − v e^{−v²/2}` as `∫_v^∞ (t − v)² e^{−t²/2} dt`, which is positive. In
addition, prove `sq_ratio_le_of_nondecreasing` (T, Lemma 3.3.8): for
`u ≤ 0` nondecreasing with `u = 0` on `[κ, ∞)`, and `Y = (κ − z√q)/√(ρ − q)`, the square of
`E_ξ(ξ e^{u(θ)})/E_ξ e^{u(θ)}` is at most `Y² + L` when `Y ≥ 0` and at most `L` when `Y ≤ 0`,
with `L` universal. T assumes `u` concave; the proof uses only monotonicity. Also prove
`limit_sq_mul_indicator` (T, Lemma 3.3.9): `E((z − b)² 1{z ≤ b}) → 1/2` as `b → 0`. This is
where the condition `α < 2` comes from.

Route. The a priori bounds follow T, (3.145)–(3.148): `1/(ρ − q) = 2c − α E v″(z√q)` with
`v(x) = log E_ξ exp u(x + ξ√(ρ − q))` (T, Lemma 3.3.10). Cauchy–Schwarz with `E(z² 1{z ≤ 0}) = 1/2`
gives `1/(ρ − q) ≤ 2c + √(α/2)/(ρ − q)`, and Lemmas 3.3.8–3.3.9 bound `q`. Uniqueness follows T,
(3.149)–(3.152) (Lemma 3.3.13). Existence for `α < 2` comes from the a priori bounds (with `u` a
smoothing of the hard wall, `smoothHardWall`, built from Mathlib's `Real.smoothTransition` composed
with a concave profile) and a compactness argument. The corollary is T's compactness argument, which
needs the existence and uniqueness of the hard critical pair and its continuity in `(α, c, h)`.
`hasDerivAt_hardRSValue` is the envelope theorem at a critical point. T's "obvious by (3.122)" also
needs differentiability of the critical branch in `α`, obtained from the implicit function theorem
and the strict saddle inequalities.

*Needs:* §4.1, §4.3; Tau Ceti `TauCeti.Probability.gaussianHazard`,
`TauCeti.Probability.hasDerivAt_gaussianHazard`, `TauCeti.Probability.gaussianHazard_mul_sub_pos`,
`TauCeti.Probability.gaussianHazard_mul_sub_lt_one`, `TauCeti.Probability.strictAnti_millsRatio`,
`TauCeti.Probability.strictConvexOn_millsRatio`; Mathlib `Real.smoothTransition`,
`HasStrictFDerivAt.implicitFunction`, `IsCompact.exists_isMinOn`.

**Checks.**
- `α = 0`: `ρ₀ − q₀ = 1/(2c)`, `q₀ = h²/(4c²)`, and `RS₀(0) = ½ log(1/(2c)) − ½ + h²/(4c)`
  (T, proof of Theorem 3.3.2).
- The printed form of Proposition 3.3.3 (lower bound `c ≥ c₀` only) is false for the bound on
  `1/(ρ − q)`: for `u = 0` one has `r = r̄ = 0` and `1/(ρ − q) = 2c`, which is unbounded in `c`.
- `κ = 0`, `h = 0`: with `q′ = q/ρ`, `F(q, ρ) = GD(α, 0, q′) + ½ log ρ − cρ`, where `GD` is the
  Gardner–Derrida functional of §4.7. So `ρ₀ = 1/(2c)` and
  `RS₀(α) + ½ log(2eπ) = ½ log(π/c) + GD(α)`. Numerically, at `α = 0.847` this gives `0.571920`
  for `c = 1/4` and `−0.121227` for `c = 1` by solving the critical equations directly, equal
  to `½ log(π/c) − 0.693592` to `10^{−11}`.

### 4.5 The free energy of the smoothed model

Prove `stFreeEnergy_near_hardRSValue` (T, Theorem 3.3.2). Fix `κ ≥ 0`, `α₀ < 2`,
`0 < c₀ ≤ c₁`, `h₀ ≥ 0` and `ε > 0`. There is `ε′ > 0`, depending only on
`(κ, α₀, c₀, c₁, h₀, ε)`, with the following property. Let `u ≤ 0` be concave, with `u = 0` on
`[κ, ∞)` (T, (3.124)) and `exp u(κ − ε′) ≤ ε′` (T, (3.125)), and let `u` be four times
differentiable with `u^{(j)}` bounded for `1 ≤ j ≤ 4` (T, (3.126)), by some bound that is not
prescribed. Such a `u` satisfies (3.2), (3.6) and (3.95) for some `D`. Then there is `N₀`,
depending also on `u`, such that for `N ≥ N₀`, `M/N ≤ α₀`, `c₀ ≤ c ≤ c₁` and `0 ≤ h ≤ h₀`,

    |p_{N,M} − (RS₀(M/N) + ½ log(2eπ))| ≤ ε,

where `p_{N,M}` is the free energy of §4.2 for this `u` and `RS₀` is that of §4.4 at `(c, h)`.

Also prove:

- `stFreeEnergy_increment` (T, Lemma 3.3.5 and the identity before it): `N(p_{N,M} − p_{N,M−1})`
  is `E log ⟨exp u(S_M)⟩∼`, the average under the Gibbs law with `M − 1` patterns. Under (3.7)
  it differs from `E log E_ξ exp u(z√q_{N,M} + ξ√(ρ_{N,M} − q_{N,M}))` by at most `K/√N`.
- `stFreeEnergy_load_zero`: `p_{N,0} = ½ log(π/c) + h²/(4c)` (T, proof of Theorem 3.3.2).

Route. T's proof: the base case `M = 0` matches `RS₀(0) + ½ log(2eπ)` (§4.4, Checks). Each
increment is approximated in four steps. Lemma 3.3.5 compares the increment with
`E log E_ξ exp u(θ)` at the quenched overlaps. These overlaps nearly solve the replica-symmetric
equations by `stRSEquations_approx`, with error `K/√N` uniformly in `M/N ≤ α₀`, where `K`
depends on `u` through `D`. They are bounded by a constant `B` depending on `u`
(`stGibbs_exp_norm_sq_le` and `stRadius_moments`). So once `K/√N ≤ η`, with the `η` of
`stRS_near_hard_approx` for this `u` and `B`, they lie within `2ε` of `(q₀, ρ₀)`; this fixes
`N₀`. Finally (3.124)–(3.125) replace `exp u` by `1_{[κ,∞)}` up to `ε`. Summing
the increments against `hasDerivAt_hardRSValue` gives the claim. The resulting statement is the
`ε`-form above; T's double limit (3.128) is the statement that `ε′ → 0` forces the error to
`0`. The inner limit `N → ∞` at fixed `u` is not claimed to exist.

*Needs:* §§4.2–4.4.

**Checks.**
- `α₀` cannot be raised to `2` in the statement: for `κ = 0` and `h = 0` the value
  `RS₀(α) + ½ log(2eπ) = ½ log(π/c) + GD(α)` tends to `−∞` as `α → 2` (§4.7, Checks).
- `M = 0`: both sides equal `½ log(π/c) + h²/(4c)` exactly.

### 4.6 Removing the smoothing: the hard wall in ℝ^N

Define, for `κ ≥ 0` and patterns `g`, the closed convex polyhedron
`hardWallSet g κ = {σ ∈ ℝ^N : S_k(σ) ≥ κ for all k < M}`, the hard-wall volume
`hardWallVolume`, `W_c(g, κ) = ∫_{hardWallSet g κ} exp(−c‖σ‖²) dσ`, and, for a truncation level
`A > 0`, `hardWallFreeEnergy`, `(1/N) log max(W_c(g, κ), e^{−AN})`. The maximum makes the
logarithm finite when the volume vanishes. The volume does vanish with positive probability
when `M > N`.

Prove `hardWallFreeEnergy_tendsto`. Let `κ ≥ 0`, `c > 0`, `0 ≤ α < 2`, and `M = M_N` with
`M_N/N → α`, with standard Gaussian patterns. There is `A₀`, depending on `(α, κ, c)`, such
that for every `A ≥ A₀`,

    E hardWallFreeEnergy → RS₀(α) + ½ log(2eπ)   and   Var hardWallFreeEnergy → 0,

where `RS₀` is that of §4.4 at margin `κ`, confinement `c` and `h = 0`. In particular
`hardWallFreeEnergy` converges in probability to this constant.

The proof needs two intermediate targets.

- `hardWall_telescoping` (ST, (3.55)–(3.57)): for `0 ≤ m ≤ M`, let `Z^{(m)}` be the partition
  function with the first `m` constraints hard (restriction to `S_k ≥ κ`) and the others soft
  (`exp u(S_k)`). Then `log Z^{(0)} − log Z^{(M)} = Σ_{m=1}^{M} Δ^{(m)}`. Here
  `Δ^{(m)} = log ⟨exp u(S_m)⟩_m − log ⟨1{S_m ≥ κ}⟩_m`, and `⟨·⟩_m` is the Gibbs average with
  constraints `1, …, m − 1` hard, `m + 1, …, M` soft and constraint `m` absent. For `u` as in
  §4.5, `1_{[κ,∞)} ≤ exp u ≤ 1_{[κ−ε′,∞)} + ε′`. Hence, with `T_m(x) = ⟨1{S_m ≥ x}⟩_m`,
  `0 ≤ Δ^{(m)} ≤ log((T_m(κ − ε′) + ε′)/T_m(κ))`.
- `freshField_estimates` (ST, Lemma 4, (3.58)–(3.59)): assume `‖g‖_op ≤ (√α + 2)√N` and
  `(1/N)⟨‖σ − ⟨σ⟩_m‖²⟩_m ≥ D₀²` for some `D₀ > 0`. Then there are `C₁, C₂, C₃`, independent of
  `N, m, ε′`, such that the following holds with probability at least `1 − K₁N^{−3/2}` over
  pattern `m`, provided `|⟨S_m⟩_m| ≤ log N`:
  `T_m(κ + 2ε′) ≥ C₁ exp(−C₂⟨S_m⟩_m²)` and `T_m(κ − 2ε′) − T_m(κ + 2ε′) ≤ C₃ ε′`. Pattern `m`
  is independent of `⟨·⟩_m`.

Route. Follow ST, proof of Theorem 3, with the soft potential `u` of §4.5 in place of ST's
`log Ψ((κ − x)/√ε)`. The upper bound needs only the monotonicity: `exp u ≥ 1_{[κ,∞)}` gives
`W_c ≤ Z^{(0)}`, and §4.5 bounds `E (1/N) log Z^{(0)}`. The lower bound averages the telescoping
identity. `freshField_estimates` gives `E Δ^{(m)} ≤ K ε′^λ` for a `λ > 0`. On the exceptional
events, `|Δ^{(m)}| ≤ AN` by the truncation (ST, (3.65)–(3.67)). The hypothesis on the thermal
variance holds when the partition function of `⟨·⟩_m` exceeds `e^{−AN}`. Otherwise most of the
Gibbs mass would lie in a ball of radius `2D₀√N`, and the partition function would be at most
`(K D₀)^N` (ST, Remark 7). The bound on `‖g‖_op` holds with probability at least `1 − 2e^{−N/4}`
for `N` large. (Proved here.) `‖g‖_op` is the maximum of `⟪ω, g ω′⟫` over two unit spheres.
Add an independent standard Gaussian `γ` to it, so that `⟪ω, g ω′⟫ + γ` and `⟪ω, ζ⟫ + ⟪ω′, ζ′⟫`
(`ζ`, `ζ′` independent standard Gaussian vectors) both have variance `2`. On finite subsets of the
spheres the one-row case of Tau Ceti `gordon_integral` (the Sudakov–Fernique inequality) compares
their maxima; taking the supremum over finite subsets gives `E ‖g‖_op ≤ √M + √N`. The operator
norm is `1`-Lipschitz in the entries, so Gaussian concentration gives
`P(‖g‖_op ≥ √M + √N + t) ≤ 2e^{−t²/2}`; take `t = √N/√2` and `N` so large that
`√M ≤ (√α + 1 − 1/√2)√N`. An exponentially small probability is all the argument uses.

The proof of `freshField_estimates` follows ST, Section 4. The function
`s(U, x) = (1/N) log vol{σ ∈ Ω : ℋ(σ) ≤ NU, S_m(σ) = x}`, with `Ω` the hard part of the domain
and `ℋ` the convex energy, is concave in `(U, x)` (ST, Theorem 1). This is Brunn's principle
for the convex set `{(σ, U) : σ ∈ Ω, ℋ(σ) ≤ NU}`. From this, ST, Proposition 5 gives the tail
and window bounds. ST, Proposition 6 says the fresh field is close to Gaussian: the cumulant
generating function of `√N(S_m − ⟨S_m⟩_m)` is `ϑ²⟨‖σ − ⟨σ⟩_m‖²⟩_m/(2N)` up to `O(ϑ^{16}/N²)`
in mean fourth power, for `|ϑ| ≤ log N`. ST prove Proposition 6 for `±1` patterns with an
approximate integration by parts. For Gaussian patterns, the exact Gaussian integration by parts
of §1.4 replaces it, and the moment bounds used are those of §4.1 for linear functions. The
variance part `Var → 0` is ST, (3.60)–(3.63): apply Efron–Stein over the patterns. Removing
pattern `m` changes `N · hardWallFreeEnergy` by `−log T_m(κ)`, truncated at `AN`. Its second
moment is bounded by `K(1 + ⟨S_m⟩²)` off an event of probability `O(N^{−3/2})`, so the variance
is `O(N^{−1/2})`.

*Needs:* §1.4, §§4.1–4.5; Tau Ceti `TauCeti.Probability.efronStein`,
`Convex.logConcave_measure_preimage_prodMk`, `TauCeti.LogConcave.lintegral_prod_right`,
`TauCeti.Probability.gordon_integral`,
`TauCeti.Probability.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_stdGaussian`.

**Checks.**
- `M = 0`: `W_c = (π/c)^{N/2}`, and the limit `½ log(π/c) = RS₀(0) + ½ log(2eπ)` at `h = 0`.
- `κ = 0`: `hardWallSet g 0` is a cone, so `W_c(g, 0)` scales as `c^{−N/2}` exactly, matching
  `RS₀(α) + ½ log(2eπ) = ½ log(π/c) + GD(α)` (§4.4, Checks).
- `M > N`, `κ = 0`: with probability `P(Bin(M − 1, 1/2) ≥ N) > 0` no open half-space contains
  all the patterns (Wendel's theorem, §2.1). Then the cone has empty interior, `W_c = 0`, and the
  truncation is needed.

### 4.7 Gardner's volume formula on the sphere

For `κ ≥ 0` and patterns `g`, write `V_N(g, κ) = sphereUniform N (solutions κ g)` (§1.1) for the
fraction of the sphere of radius `√N` that satisfies all constraints. For `A > 0` define
`sphericalFreeEntropy κ A g`, written `F_N^A`, as `(1/N) log max(V_N(g, κ), e^{−AN})`.

Define the Gardner–Derrida functional `gardnerDerridaFunctional` and the Gardner formula
`gardnerFormula`, for `α ≥ 0` and `0 ≤ q < 1` (ST, (1.7); AT, (2)):

    GD(α, κ, q) = α E log Ψ((κ − z√q)/√(1 − q)) + q/(2(1 − q)) + ½ log(1 − q),
    GD(α, κ) = inf_{0 ≤ q < 1} GD(α, κ, q),

and write `GD(α) = GD(α, 0)`. Since `z` is symmetric, `Ψ((κ − z√q)/√(1 − q))` has the law of
`H((κ + u√q)/√(1 − q))` in ST's and AT's notation. The capacity `α_c(κ) = 1/E((κ − G)₊²)` is
that of §2.2.

Prove:

- `sphereUniform_solutions_eq_hardWallVolume` (the case `κ = 0`): for every `N ≥ 1`, `g` and
  `c > 0`, `W_c(g, 0) = (π/c)^{N/2} · V_N(g, 0)`. In particular
  `hardWallFreeEnergy` at `c = π` equals `F_N^A` exactly.
- `gardnerFormula_eq_iInf_hardRSValue`: for `κ ≥ 0` and `0 ≤ α < α_c(κ)`,
  `GD(α, κ) = inf_{c>0} (RS₀(α; c, h = 0, κ) + c)` and the infimum is attained, at the `c` for
  which `ρ₀ = 1`. For `α ≥ α_c(κ)`, `GD(α, κ, q) → −∞` as `q → 1`, so the infimum is `−∞`;
  the real-valued `gardnerFormula` is used only for `α < α_c(κ)`.
- `tendsto_sphericalFreeEntropy` (ST, Theorem 3, for Gaussian patterns): let `κ ≥ 0`,
  `0 ≤ α < α_c(κ)`, and `M_N/N → α`. There is `A₀`, depending on `(α, κ)`, such that for every
  `A ≥ A₀`, `E F_N^A → GD(α, κ)` and `Var F_N^A → 0`.
- `gardnerDerrida_tendsto` (AT, Theorem 3, the case `κ = 0`, attributed there to Shcherbina and
  Tirozzi): let `M_N/N → α`.
  - If `α < 2`: for every `A ≥ A₀(α)`, `Var F_N^A → 0` and `E F_N^A → GD(α)`. Moreover, for
    every `ε > 0`,
    `P(e^{N(GD(α)−ε)} ≤ V_N(g, 0) ≤ e^{N(GD(α)+ε)}) → 1`.
  - If `α > 2`: `P(V_N(g, 0) > 0) → 0`, so `F_N^A = −A` with probability
    tending to `1`.

Route. For `κ = 0` everything follows from §4.6 at `c = π`. The cone identity is polar
coordinates: a cone meets each sphere centred at `0` in the same fraction, and
`∫ exp(−c‖σ‖²) dσ = (π/c)^{N/2}`. The value is `RS₀ + ½ log(2eπ) = GD(α)` (§4.4, Checks).
`GD(α)` is the value at the unique critical point, because `GD(α, 0, q) → +∞` as `q → 1` when
`α < 2` and its right derivative at `q = 0` is negative when `α > 0` (§4.4,
`existsUnique_hardRS_critical`). The statement in probability follows from `E` and `Var`,
since `GD(α) > −A` for `A ≥ A₀`. The case `α > 2` is Wendel's theorem (§2.1).

For `κ > 0` the route is ST, Corollary 1 and (3.68). Let `V(r) = vol(hardWallSet g κ ∩ B(0, r))`.
Since `hardWallSet g κ` is convex, `V^{1/N}` is concave in `r` (Brunn–Minkowski).
`r ↦ V(r)` is nondecreasing, so `b_N(t) = (1/N) log V(√(Nt))` is concave in `t`. Integration
by parts gives `W_c = ∫ cN e^{−cNt} V(√(Nt)) dt`, so `(1/N) log W_c = sup_t (b_N(t) − ct)`
up to `O(log N/N)` (ST, (2.9)). Fenchel–Moreau duality then gives
`b_N(1) = inf_c ((1/N) log W_c + c)` up to the same error. This holds uniformly for `c` in a
compact interval containing the minimizer, which ST, Proposition 4 bounds for `α < α_c(κ)`.
The ball and the sphere give the same limit for `κ ≥ 0`. With `β_N(κ)` the volume fraction of
the ball of radius `√N`, monotonicity in the margin gives
`(1 − (1 − δ)^N) V_N(g, κ/(1 − δ)) ≤ β_N(κ) ≤
V_N(g, κ)`. The limit is continuous in `κ`. Then §4.6 identifies
`lim (1/N) log W_c`. Expectations pass through the infimum because `c ↦ (1/N) log W_c` is
convex, so a finite grid of `c` and the concentration of §4.6 suffice.
`gardnerFormula_eq_iInf_hardRSValue` is the same Legendre duality in the limit. By
`hardRSValue_eq_iSup_iInf`, `RS₀(c) = sup_ρ (χ(ρ) − cρ)` with
`χ(ρ) = inf_q (F(q, ρ) + cρ)`, which does not depend on `c`, is concave, and satisfies
`χ(1) = GD(α, κ)`.

*Needs:* §1.1, §2.1, §2.2, §4.4, §4.6; Tau Ceti `TauCeti.hasPrekopaLeindler_volume`,
`Convex.logConcave_measure_preimage_prodMk`; Mathlib `MeasureTheory.Measure.toSphere`,
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`,
`ProbabilityTheory.gaussianReal`.

**Checks.**
- `E log Ψ(z) = −1`: integrate by parts. So `GD(α, 0, 1/2) = −α + ½(1 + log ½)`, and
  `GD(0.847, 0, 1/2) = −0.693574`.
- `GD(α, 0, 0) = −α log 2`, the first-moment value: each constraint halves the sphere.
- `α = 0`: `GD(0, κ, q) = q/(2(1 − q)) + ½ log(1 − q)` is increasing, so `GD(0, κ) = 0`.
- Numerically, `GD(0.5) = −0.377670` at `q = 0.3074`, `GD(0.847) = −0.693592` at `q = 0.5041`,
  `GD(1) = −0.855821` at `q = 0.5853`, `GD(1.5) = −1.589208`, `GD(1.9) = −3.146724`. So
  `GD(0.847) + log 2 = −0.000445`.
- `α_c(0) = 2`, `α_c(0.5) = 0.961205`, `α_c(1) = 0.519572`. As `q → 1`,
  `GD(α, κ, q) = (1 − α E(κ − z)₊²)/(2(1 − q)) + O(log(1/(1 − q)))`, which tends to `+∞`
  exactly when `α < α_c(κ)`. At `α = α_c(0.5)` the values at `1 − q = 10^{−3}, 10^{−5}` are
  `−6.32` and `−10.13`, and at `(α, κ) = (2, 0)` they are `−7.25` and `−11.80`.
- At `(α, κ) = (0.5, 0.5)`, `GD = −0.756743` at `q = 0.5918`. Minimizing `RS₀(0.5; c, 0, 0.5)
  + c` over `c` gives the same value at `c = 0.78543`, where `ρ₀ = 1` and `q₀ = 0.5918`. At
  `(0.3, 1)` both give `−0.758221`.

### Dependencies

This block collects the *Needs:* paragraphs of the layer.

§4.1 needs only Mathlib and Tau Ceti. §4.2 needs §4.1 and RandomMatrices §2.4, with Mathlib and Tau
Ceti. §4.3 needs §1.4, §4.1 and §4.2, with Mathlib and Tau Ceti. §4.4 needs §4.1 and §4.3, with
Mathlib and Tau Ceti. §4.5 needs §§4.2–4.4. §4.6 needs §1.4 and §§4.1–4.5, with Tau Ceti. §4.7 needs
§1.1, §2.1, §2.2, §4.4 and §4.6, with Mathlib and Tau Ceti.

## Layer 5: the variational formula for the Ising perceptron

This layer proves the formula of OAI-I for the pressure of the Ising perceptron at every load:
for every bounded Borel `f`, every `α ≥ 0` and every sequence `M_N` with `M_N/N → α`,

`lim_N E p_N(f) = P_f(α) = inf_q (α V_f(q) + S(q))`, and `p_N(f) → P_f(α)` in probability

(OAI-I, Theorem 2.3, for `α > 0` and `M_N = ⌊αN⌋`). The infimum is over the nondecreasing paths
`q : (0, 1) → [0, 1]`. `V_f` is a Parisi-type recursion for one pattern (§5.2), and the Ising
entropy `S` is the supremum of a field recursion `ℓ` against `q` (§5.4). The layer also proves the
extension to activations with `E|f(G)| + E e^{f(G)} < ∞` and to patterns with random signs (OAI-I,
Theorems 8.3 and 8.5). OAI-I is an unrefereed preprint; see References.

The sections §§5.1–5.6 study the functional, and §5.7 collects finite-size estimates. The sections
§§5.8–5.12 state tools about arrays, cascades and perturbations that SherringtonKirkpatrickModel
does not state in the form needed here. The sections §5.13 and §5.14 prove the upper bound by
Guerra's interpolation in a model enriched by a cascade, at contact points in the sense of Mourrat.
The sections §§5.15–5.19 prove the lower bound by a cavity computation in which two patterns are
restored. The sections §§5.20–5.22 prove the theorem and its extensions.

Notation for the layer.

- A *step path* has a partition `0 = ζ_0 < ζ_1 < ⋯ < ζ_k = 1` with `k ≥ 1`, weights
  `w_i = ζ_{i+1} − ζ_i`, and values `q_0 ≤ q_1 ≤ ⋯ ≤ q_{k−1}`; it is the function with the value
  `q_i` on `[ζ_i, ζ_{i+1})`. These are the indices of OAI-I. The law of `q(ω)`, for `ω` uniform on
  `(0, 1)`, is `Σ_i w_i δ_{q_i}`.
- For `k ≥ 2`, *the cascade of the partition* is the Ruelle cascade of SherringtonKirkpatrickModel
  §4.3 with `r = k − 1` levels and parameters `ζ^SK_p = ζ_{p+1}` for `0 ≤ p ≤ k − 2`; its leaf
  weights are `v_γ`, and `γ ∧ η` is the `commonDepth` of two leaves, a number in `{0, …, k − 1}`.
  By SherringtonKirkpatrickModel §4.4, `P(γ¹ ∧ γ² = i) = w_i` for `0 ≤ i ≤ k − 1`. For `k = 1`
  the cascade is a single leaf of weight `1`, and `γ ∧ γ = 0`.
- `G`, `G'`, `ε` are standard Gaussian variables independent of everything else. `E_G` integrates
  `G` only. A function `U : ℝ → ℝ` has *linear growth* if `|U(x)| ≤ a + b|x|` for constants `a, b`.

### 5.1 The log-mean-exponential and one Gaussian step

Define `logMeanExp t Y`, written `Λ_t Y`, for a real random variable `Y` on a probability space
and `t ∈ ℝ`: it is `(1/t) log E e^{tY}`, that is `cgf Y t / t`, for `t ≠ 0`, and `E Y` for `t = 0`
(OAI-I, (2.3), for `0 ≤ t ≤ 1`). Let `Y`, `Y'` have `E e^{c|Y|} < ∞` for every `c`.

- `E Y ≤ Λ_t Y ≤ Λ_{t'} Y` for `0 ≤ t ≤ t'`, and `Λ_t Y ≤ ess sup Y`.
- `Λ_t (Y + c) = Λ_t Y + c`; `Y ≤ Y'` implies `Λ_t Y ≤ Λ_t Y'`; and
  `|Λ_t Y − Λ_t Y'| ≤ ess sup |Y − Y'|`.
- For `t ≥ 0`, `Y ↦ Λ_t Y` is convex.
- If `Y_ε` depends differentiably on a parameter `ε` and `∂_ε Y_ε` is dominated by a variable with
  all exponential moments, then `∂_ε Λ_t Y_ε` is the mean of `∂_ε Y_ε` under the law of density
  `e^{tY_ε}/E e^{tY_ε}` (OAI-I, (3.2)).

For a measurable `U` of linear growth, `s ≥ 0` and `t ∈ ℝ`, define `gaussianStep s t U`, written
`Γ_{s,t} U`, by `Γ_{s,t} U(x) = Λ_t U(x + √s G)` (OAI-I, (2.3)), and its tilted kernel
`K(x, dy) = exp{t (U(y) − Γ_{s,t} U(x))} N(x, s)(dy)` (OAI-I, (3.1)).

- `Γ_{s,t} U` is measurable of linear growth with the same `b`, `Γ_{0,t} U = U`, and
  `Γ_{s,t} Γ_{s',t} = Γ_{s+s',t}`. For `s > 0` it is infinitely differentiable.
- If `U` is `C¹` with `U'` bounded, then `(Γ_{s,t} U)' = K U'` and `|(Γ_{s,t} U)'| ≤ sup |U'|`. If
  `U` is `C²` with `U'` and `U''` bounded, then
  `∂_s Γ_{s,t} U = ½ ((Γ_{s,t} U)'' + t ((Γ_{s,t} U)')²) = ½ K(U'' + t (U')²)` (OAI-I, (3.2)–(3.3)).
- For `t ≥ 0`: if `U` is even, so is `Γ_{s,t} U`; if `U` is convex, so is `Γ_{s,t} U`.

Route: `cgf Y` is convex with `cgf Y 0 = 0`, so `t ↦ cgf Y t / t` is nondecreasing; at `t = 0` it
is continuous with value `E Y`. Convexity in `Y`, and convexity of the step, are Hölder's
inequality. The derivatives are differentiation under the integral. For `t > 0`, `e^{t Γ_{s,t} U}`
is `E e^{tU(x + √s G)}`, which solves the heat equation in `(s, x)`; this gives `∂_s`. The semigroup
property is the convolution of Gaussian laws.

*Needs:* Mathlib `ProbabilityTheory.cgf`, `ProbabilityTheory.mgf_gaussianReal`,
`ProbabilityTheory.gaussianReal_conv_gaussianReal`, `MeasureTheory.Measure.tilted`,
`ConvexOn.slope_mono`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`; Tau Ceti `TauCeti.convexOn_cgf`.

**Checks.**

- `Λ_t (x + δG) = x + tδ²/2`, since `E e^{t(x + δG)} = e^{tx + t²δ²/2}`.
- `Γ_{s,1}(log cosh)(x) = log cosh x + s/2`, since `E cosh(x + √s G) = e^{s/2} cosh x`.
- For a fair sign `Y = ±1`, `Λ_0 Y = 0 < Λ_1 Y = log cosh 1 ≈ 0.4338`: the weight matters.

### 5.2 The recursion along a step path

Define `StepPath`, the step paths of the Notation, and, for a measurable terminal function `U` of
linear growth, a step path `q` with `q_0 ≥ 0` and a total variance `T ≥ q_{k−1}`, the recursion
`stepRecursion U T q`: put `q_{−1} = 0` and `q_k = T`, let `U_k = U` and
`U_{i−1} = Γ_{q_i − q_{i−1}, ζ_i} U_i` for `i = k, k − 1, …, 0`, and return `U_{−1}(0)` (OAI-I,
Definition 2.1, (2.4), for `T = 1`). The first step, `i = 0`, has weight `ζ_0 = 0` and is a Gaussian
mean. Define

- `patternFunctional f q = stepRecursion f 1 q`, written `V_f(q)`, for step paths with values in
  `[0, 1]` (OAI-I, (2.4));
- `isingFieldFunctional h`, written `ℓ(h)`, for a step path `h` with `h_0 ≥ 0`: put `h_{−1} = 0`,
  `U_{k−1}(x) = log cosh x − h_{k−1}/2` and `U_{i−1} = Γ_{h_i − h_{i−1}, ζ_i} U_i` for
  `i = k − 1, …, 0`, and `ℓ(h) = U_{−1}(0)` (OAI-I, (2.5)).

Prove:

- The values are finite, and they depend only on the law `Σ_i w_i δ_{q_i}` of `q(ω)`: adding a
  partition point inside an interval, or merging two neighbouring intervals with equal values,
  does not change them (OAI-I, after (2.7)).
- `ℓ(h) = stepRecursion (log cosh − T/2) T h` for every `T ≥ h_{k−1}`. (Proved here.)
- If `|U − U'| ≤ c`, the two recursions differ by at most `c`; `U ↦ stepRecursion U T q` is
  monotone and convex; and `E U(√T G) ≤ stepRecursion U T q ≤ log E e^{U(√T G)}`. In particular
  `|V_f(q)| ≤ sup |f|` for bounded `f`.
- The *tilted chain*: let `K_i` be the kernel of the step `i`, `Z_{−1} = 0` and `Z_i` sampled from
  `K_i(Z_{i−1}, ·)`. Its law has the density `exp(U(Z_k) − Σ_{i<k} w_i U_i(Z_i))` with respect to
  the Gaussian walk with independent increments of variances `q_i − q_{i−1}`, whose last point is
  `N(0, T)` (OAI-I, (8.3)).
- If `U` is `C¹` with `U'` bounded, then `U_i'(Z_i)` is a martingale, since `K_i U_i' = U_{i−1}'`.
  So `ρ_i = E U_i'(Z_i)²` is nondecreasing in `i` and at most `sup |U'|²` (OAI-I, proof of
  Lemma 3.1).

Route: a step of variance `0` is the identity, which gives the independence of the partition. For
the field functional, the step of variance `T − h_{k−1}` and weight `ζ_k = 1` maps
`log cosh − T/2` to `log cosh − h_{k−1}/2`, by the second Check of §5.1. The density telescopes:
`Σ_{i ≤ k} ζ_i (U_i(Z_i) − U_{i−1}(Z_{i−1}))` equals `U(Z_k) − Σ_{i<k} w_i U_i(Z_i)` because
`ζ_0 = 0` and `ζ_k = 1`.

*Needs:* §5.1; Mathlib `MeasureTheory.Measure.tilted`, `ProbabilityTheory.gaussianReal`.

**Checks.**

- Constant paths: `V_f(r) = E_G log E_{G'} exp f(√r G + √(1 − r) G')` and
  `ℓ(H) = E log cosh(√H G) − H/2` (OAI-I, (2.6)–(2.7)). So `V_f(0) = log E e^{f(G)}`,
  `V_f(1) = E f(G)` and `ℓ(0) = 0`.
- Linear activation `f(s) = ts`: each step adds `ζ_i t² (q_i − q_{i−1})/2`, and
  `Σ_{i ≤ k} ζ_i (q_i − q_{i−1}) = 1 − Σ_{i<k} w_i q_i`, so `V_f(q) = (t²/2)(1 − ∫_0^1 q)`
  (OAI-I, Section 8.4). Here `U_i' = t` and `ρ_i = t²` for every `i`.
- `f = c` constant: `V_f(q) = c` for every `q`.

### 5.3 First variations, continuity and the order of the tails

Fix a partition. For a step path `q` write `ρ_i(q)` for the numbers of §5.2. For a step field `h`
the numbers `ρ_i(h)` of the field recursion define the path `fieldOverlapPath h`, written `ρ_h`,
with the value `ρ_i(h)` on `[ζ_i, ζ_{i+1})` (OAI-I, (3.6)).

Prove (OAI-I, Lemma 3.1 and Proposition 3.2):

- First variation: let `U` be `C²` with `U'` and `U''` bounded, and let `q + a q̇`, `a ∈ [0, 1]`,
  be a segment of step paths on the partition with values in `[0, T]`. Then
  `d/da stepRecursion U T (q + a q̇) = −½ Σ_{i<k} w_i q̇_i ρ_i(q + a q̇)`, one-sided at the ends.
  The same formula holds for `ℓ` with `ρ_i(h)` (OAI-I, (3.4)–(3.5); OAI-I assumes `f` smooth with
  compact support).
- `0 ≤ ρ_h ≤ 1`, `ρ_h` is nondecreasing, and it does not change under subdivision.
- Continuity: for `f` with Lipschitz constant `D` and step paths with any partitions,
  `|V_f(p) − V_f(q)| ≤ ½ D² ∫_0^1 |p − q|` (OAI-I, (3.7), with `D = sup |f'|`), and
  `|ℓ(h') − ℓ(h)| ≤ ½ ∫_0^1 |h' − h|` (OAI-I, (3.8)). For `f` measurable of linear growth and
  fixed `T`, `stepRecursion f T` is uniformly continuous for the `L¹(0, 1)` distance on the step
  paths with values in `[0, T]`. (Proved here.)
- Tail order: if `∫_s^1 p ≥ ∫_s^1 q` for every `s ∈ [0, 1]`, then `V_f(p) ≤ V_f(q)` for every
  measurable `f` of linear growth, and `ℓ(p) ≤ ℓ(q)` (OAI-I, (3.9), for `f` smooth with compact
  support).
- Dependence on `f` (OAI-I, Lemma 8.1, (8.2)): if `f` and `f̃` are bounded Borel with
  `|f|, |f̃| ≤ K`, then `|V_f(q) − V_f̃(q)| ≤ e^{2K} E|f(G) − f̃(G)|` for every step path `q`.
- Approximation of `f` (proved here): let `T > 0`. If `f_n → f` almost everywhere, all measurable
  with `|f_n(x)| ≤ C(1 + |x|)`, then `stepRecursion f_n T → stepRecursion f T` uniformly over the
  step paths with values in `[0, T]`. (At `T = 0` the only such path is `0`, the recursion is
  `f_n(0)`, and convergence almost everywhere says nothing at the point `0`.)

Route: moving `q_i` lengthens the step that ends at level `i` and shortens the step that leaves it.
By the heat identity of §5.1 the two contributions at level `i` are `½(U_i'' + ζ_i (U_i')²)` and
`−½(U_i'' + ζ_{i+1} (U_i')²)`; their sum `−½ w_i (U_i')²` is carried to the root by the kernels.
At the top field level the subtraction `−h_{k−1}/2` gives
`½((log cosh)'' + ζ_{k−1} tanh² − 1) = −½ (1 − ζ_{k−1}) tanh²`, the same formula. Zero increments
are reached by continuity. Integrating with `|U_i'| ≤ D` gives the Lipschitz bounds. For the tail
order put `a_i = w_i (p_i − q_i)` and `A_j = Σ_{i ≥ j} a_i = ∫_{ζ_j}^1 (p − q) ≥ 0`; for
`0 ≤ c_0 ≤ c_1 ≤ ⋯`, `Σ_i a_i c_i = c_0 A_0 + Σ_{j ≥ 1} (c_j − c_{j−1}) A_j ≥ 0` (OAI-I, (3.10)),
and with `c_i = ρ_i` the derivative along the segment is nonpositive. For `(8.2)`, differentiate
along `(1 − u) f + u f̃`: the derivative is the mean of `(f̃ − f)(Z_k)` under the tilted chain,
whose density is at most `e^{2K}` by §5.2, and `Z_k` is standard Gaussian without the tilt. For the
approximation of `f`, every functional `Ξ` that is convex in `f` with
`E f(√T G) ≤ Ξ(f) ≤ log E e^{f(√T G)}` satisfies
`Ξ(f) − Ξ(f̃) ≤ s (log E e^{f̃ + (f − f̃)/s} − E f̃)` at `√T G` for `0 < s ≤ 1`; dominated
convergence makes the right side small uniformly in `Ξ`. The statements for measurable `f` follow
from the smooth case by this approximation.

*Needs:* §§5.1–5.2; Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- Linear activation `f(s) = ts`: the formula gives `d/da V_f = −(t²/2) Σ_i w_i q̇_i`, the
  derivative of `(t²/2)(1 − ∫ q)`, and the Lipschitz bound `½ t² ∫|p − q|` is an equality when
  `p ≥ q`.
- Constant fields: `d/dH ℓ(H) = −½ E tanh²(√H G)`, since
  `d/dH E log cosh(√H G) = ½ E(1 − tanh²(√H G))`.
- The tail order agrees with Jensen's inequality:
  `V_f(1) = E f(G) ≤ V_f(q) ≤ log E e^{f(G)} = V_f(0)`.

### 5.4 The functionals on monotone paths and the variational value

Define `OverlapPath`, the nondecreasing functions `q : (0, 1) → [0, 1]`; a bounded field is a
nondecreasing `h : (0, 1) → [0, T]` for some `T`. For `f` measurable of linear growth define, on
these paths, `patternFunctionalPath f q`, written `V_f(q)`, as the infimum of `V_f(p)` over the step
paths `p ≤ q` on `(0, 1)`, and
`ℓ(h)` in the same way. Define (OAI-I, Definition 2.2 and (2.9))

- `isingEntropy q`, written `S(q)`, the supremum in `EReal` of `ℓ(h) + ½ ∫_0^1 h q` over the step
  fields `h` with `h_0 ≥ 0`;
- `perceptronParisiValue f α`, written `P_f(α)`, the infimum of `α V_f(q) + S(q)` over
  `OverlapPath`, for `α ≥ 0`.

Prove (OAI-I, Proposition 3.2, Corollary 3.3, (2.10); the formula by an infimum is proved here):

- At step paths the new `V_f` and `ℓ` are the old ones. If step paths `p_n → q` in `L¹(0, 1)`, then
  `V_f(p_n) → V_f(q)`; so `V_f` is the unique extension with this continuity, and it depends only
  on `q` almost everywhere. The bounds and the tail order of §5.3, and `(8.2)`, hold for all paths.
  `E f(G) ≤ V_f(q) ≤ log E e^{f(G)}`. The same statements hold for `ℓ` on bounded fields, and
  `ℓ ≤ 0`.
- `S(q) ≥ 0`, `S(0) = 0`, and `S(q) ≤ S(q')` if `q ≤ q'`. `S(q)` is also the supremum over all
  bounded fields.
- For `α ≥ 0`, `P_f(α)` is a real number with `α E f(G) ≤ P_f(α) ≤ α log E e^{f(G)}`; for bounded
  `f`, `−α sup|f| ≤ P_f(α)` (OAI-I, (2.10)). `P_f(α)` is also the infimum over step paths, and the
  infimum over step paths with `q_{k−1} < 1` (OAI-I, (3.11)).

Route: for `n ≥ 1` let `p` and `p'` be the step paths on the partition into `n` equal intervals
with the values `q(i/n)` and `q((i + 1)/n)` (with `q(0) = 0` and `q(1) = 1`); then `p ≤ q ≤ p'`
and `∫ (p' − p) ≤ 1/n`, and the tail order gives `V_f(p') ≤ V_f(q) ≤ V_f(p)`. `ℓ ≤ 0`: integrate
the first variation along `a ↦ a h`; `ℓ(0) = 0`. `S ≥ 0` takes `h = 0`; `S(0) = 0` uses `ℓ ≤ 0`;
monotonicity uses `h ≥ 0`. The bounds on `P_f(α)` take `q = 0` above and `S ≥ 0`,
`V_f ≥ E f(G)` below. For `(3.11)`, if `S(q) < ∞` and `0 < c < 1`, the path `c q` is below `1`,
`S(c q) ≤ S(q)` and `V_f(c q) → V_f(q)` as `c → 1`. (OAI-I truncates `q` on a uniform partition
instead.)

*Needs:* §§5.2–5.3; Mathlib `EReal`.

**Checks.**

- `S(1) = ∞`: `ℓ(H) + H/2 = E log cosh(√H G) ≥ √H E|G| − log 2`, which tends to `∞`.
- `f = c`: `V_f = c`, so `P_f(α) = αc + inf S = αc`, the value of `p_N(f) = M_N c/N` in the limit.

### 5.5 Concavity of the field functional

Prove (OAI-I, Lemma 3.4 and Theorem 3.5):

- Order in the absolute value: let `U` be even and measurable with `E e^{tU(x + √s G)} < ∞` for all
  `x`, with `s, t ≥ 0`, and let `K` be the tilted kernel of §5.1. If `A` is even and nondecreasing
  in `|x|`, and `K A` is finite, then `K A` is even and nondecreasing in `|x|`; the same holds with
  "nonincreasing". (OAI-I also assumes `U` convex and `A` bounded; the proof uses neither.)
- Every `U_i` of the field recursion is even and convex; `m_i = U_i'` is odd and nonnegative on
  `[0, ∞)`, and `m_i²` is even and nondecreasing in `|x|`.
- Signs: `ρ_i(h)` is nonincreasing in `h_j` for every `j > i` (OAI-I, (3.13)), and nondecreasing
  when the same `a ≥ 0` is added to all values of `h` (OAI-I, (3.16)).
- `isingFieldFunctional_concave`: `ℓ` is concave on the step fields of a partition, and on bounded
  fields; for step fields `h` and `h'`,

  `ℓ(h') ≤ ℓ(h) − ½ ∫_0^1 (h' − h) ρ_h`  (OAI-I, (3.12)).

- Entropy identity: `S(ρ_h) = ℓ(h) + ½ ∫_0^1 h ρ_h` for every step field `h` (OAI-I, after
  Theorem 3.5).

Route (OAI-I): for `x ≥ 0` the law of `|y|` under `K(x, ·)` has a density proportional to
`e^{−y²/(2s)} cosh(xy/s) e^{tU(y)}` on `[0, ∞)`; for `x' ≥ x` the ratio of densities is
nondecreasing, because `x ↦ x tanh(xy/s)` is, and two functions of `|y|` with the same monotonicity
have nonnegative covariance. Concavity: on the open cone `0 < h_0 < ⋯ < h_{k−1}` the matrix
`A_ij = w_i ∂_{h_j} ρ_i = −2 ∂_{h_i} ∂_{h_j} ℓ` is symmetric. For `j > i`,
`∂_{h_j} U_i = −(w_j/2) K_{i+1} ⋯ K_j m_j²` (OAI-I, (3.14)) is even and nonincreasing in `|x|`, so
the direct derivative `2 m_i (∂_{h_j} U_i)'` of the test `m_i²` is `≤ 0`, and each kernel
contributes `ζ_l Cov_{K_l}(H_l, ∂_{h_j} U_l) ≤ 0` (OAI-I, (3.15)), where
`H_l = K_{l+1} ⋯ K_i m_i²` (with `H_i = m_i²`) is the test to which `K_l` is applied in
`ρ_i = K_0 ⋯ K_i m_i²(0)`; it is even and nondecreasing in `|x|`. Adding `a` to all values only
lengthens the first, untilted step, and a Gaussian coupling gives row sums `≥ 0`. Then
`vᵀ A v = Σ_i (Σ_j A_ij) v_i² + Σ_{i<j} (−A_ij)(v_i − v_j)² ≥ 0` (OAI-I, (3.17)). The closed cone
follows from `h_i + ε(i + 1)` and continuity; bounded fields from §5.4. The supporting inequality
is concavity plus the first variation at `h`; adding `½ ∫ h' ρ_h` to it gives the entropy
identity.

The two sign properties are first-order statements: the first says that `ℓ` is supermodular for the
coordinatewise order on the values, the second that a common shift does not decrease the `ρ_i`. With
the notation of Chen, Issa and Mourrat, `ℓ(h) = −ψ°(h/2)`, so the concavity is also (CIM,
Propositions 2.2 and 2.4), and (Ho, Theorem 1.8) proves it through the time-changed Parisi equation.
The concavity is along linear interpolation of paths, not of their laws.

*Needs:* §§5.1–5.4.

**Checks.**

- `k = 1`: `ℓ(H) = E log cosh(√H G) − H/2` has derivative `−½ E tanh²(√H G)`, which is
  nonincreasing in `H`; the supporting inequality is the tangent-line inequality.
- Constant paths: for `0 ≤ c < 1` let `H ≥ 0` solve `E tanh²(√H G) = c`. Then
  `S(c) = E log cosh(√H G) − H(1 − c)/2`; at `c = 0`, `H = 0` and `S(0) = 0`.
- Evenness of `U` is needed: for `U(y) = ay` with `a ≠ 0`, `t = 1` and `A(y) = y²`,
  `K A(x) = (x + as)² + s`, which is not even.

### 5.6 Constant paths and the replica-symmetric functional

Talagrand's replica-symmetric functional for the perceptron, minus `log 2`, is
`isingRSFunctional u α r q` of §3.4, written `𝓕(α, r, q)`:
`𝓕(α, r, q) = −r(1 − q)/2 + E log cosh(z√r) + α E log E_ξ exp u(θ)` with
`θ = √q z + √(1 − q) ξ` (T, the right side of (2.74), written out before (2.87)). The definition
does not use the hypothesis (H_D) of Layer 3, and for measurable `u` of linear growth all its
integrals are finite. Talagrand's pressure sums over configurations and has `M = αN` exactly:
`p_{N,M}(u) = log 2 + E p_N(u)` with `M_N = M`.

Prove `isingRSFunctional_eq` and `perceptronParisiValue_le_isingRSFunctional`: for `α ≥ 0`,
`0 ≤ q ≤ 1`, `r ≥ 0` and `u` measurable of linear growth,

`𝓕(α, r, q) = α V_u(q) + ℓ(r) + ½ r q`,

and if `q = E tanh²(z√r)`, then `𝓕(α, r, q) = α V_u(q) + S(q) ≥ P_u(α)`. (Proved here.)

Prove `perceptronParisiValue_linear`: for `f(s) = ts` and `H = αt²`,
`P_f(α) = E log cosh(√H G)` (OAI-I, Section 8.4).

Route: the identity is §5.2 for constant paths. When `q = E tanh²(z√r)`, the constant field `r`
has `ρ_r = q`, and the entropy identity of §5.5 gives `S(q) = ℓ(r) + ½ r q`. For the linear
activation, the field `h = H` is a trial in `S`, so for every `q`,
`α V_f(q) + S(q) ≥ (H/2)(1 − ∫ q) + ℓ(H) + (H/2) ∫ q = H/2 + ℓ(H)`; at the constant path
`q = E tanh²(√H G)` the entropy identity gives equality.

*Needs:* §3.4, §5.2, §§5.4–5.5.

**Checks.**

- The linear activation directly: `∫ exp(Σ_k t S_k(x)) dμ_N(x) = Π_i cosh(t N^{−1/2} Σ_k g_{k,i})`,
  a product of independent factors with Gaussian arguments of variance `t² M_N/N → H`; so
  `E p_N → E log cosh(√H G)`, the value above.
- `u = c`: `𝓕(α, 0, 0) = αc = P_u(α)`, and `q = 0 = E tanh²(0)`.

### 5.7 Finite-size estimates for the perceptron

Let `N ≥ 1`, `M ≥ 0` and `Z_{N,M}(f) = ∫ exp(Σ_{k<M} f(S_k(x))) dμ_N(x)`. Write
`p_{N,M}(f) = (1/N) log Z_{N,M}(f)` for the pressure `p_N(f)` of §1.1 with `M` patterns, and let
`⟨·⟩_M` be the Gibbs law with `M` patterns.

The bounds on the number of patterns and on the dependence on `f` are §1.3, items 1, 5 and 6
(item 6 is OAI-I, Lemma 8.1, (8.1)). For bounded `f` they give
`|E p_{N,M}(f) − E p_{N,M′}(f)| ≤ sup |f| · |M − M′|/N` and, for `t ≥ 0` and `K` Poisson of mean
`Nt` independent of the patterns, `|E p_{N,K}(f) − E p_{N,M}(f)| ≤ sup |f| (√(t/N) + |t − M/N|)`.
OAI-I uses the case of bounded `f` in the proofs of Lemma 5.2 and Proposition 5.1.

Prove:

- One more pattern: for each `x`, `S_M(x)` is a standard Gaussian variable independent of the first
  `M` patterns, and `log Z_{N,M+1} − log Z_{N,M} = log⟨e^{f(S_M(x))}⟩_M`. If
  `E|f(G)| + E e^{f(G)} < ∞`, its mean lies in `[E f(G), log E e^{f(G)}]`. (Proved here.)
- Poisson differentiation: for bounded `f`, `t ≥ 0` and `K` Poisson of mean `Nt` independent of the
  patterns, `d/dt E log Z_{N,K} = N E(log Z_{N,K+1} − log Z_{N,K})`.
- Poisson variance (OAI-I, Lemma 4.10): if `|a(m + 1) − a(m)| ≤ c` for all `m ∈ ℕ` and `K` is
  Poisson of mean `λ`, then `Var a(K) ≤ c² λ`.

Route: the mean of the increment is bounded below by Jensen's inequality for `log`, applied to
`⟨·⟩_M` (`log⟨e^Y⟩ ≥ ⟨Y⟩`), and above by Jensen for the expectation over the new pattern. Poisson
differentiation is `d/dt P(K = m) = N(P(K = m − 1) − P(K = m))`. The Poisson variance uses an
independent copy `K'`: `Var a(K) = ½ E(a(K) − a(K'))² ≤ ½ c² E(K − K')² = c² λ`.

*Needs:* §1.1, §1.3; Mathlib `ProbabilityTheory.poissonMeasure`,
`ProbabilityTheory.poissonMeasure_conv_poissonMeasure`; Tau Ceti
`TauCeti.Probability.variance_of_hasLaw_map_cast_poissonMeasure`.

**Checks.**

- `f = c`: every increment is exactly `c`, and both bounds of the first item are equalities.
- `N = 1`, `M = 1`: `Z = ½(e^{f(g)} + e^{f(−g)})` and `E log Z ≥ E f(G)` by Jensen.
- `a(m) = m`: `Var K = λ`, so the Poisson variance bound is sharp.

### 5.8 Joint Ghirlanda–Guerra identities and synchronization

Define `JointGhirlandaGuerra ρ` for a law `ρ` of arrays `(B_{l,m})_{l,m ≥ 1}` with entries in `ℝ^d`:
for every `n ≥ 1`, every bounded measurable `F` of the entries `B_{l,m}`, `l ≠ m ≤ n`, and every
bounded measurable `ψ` on `ℝ^d`,

`E F ψ(B_{1,n+1}) = (1/n) E F · E ψ(B_{1,2}) + (1/n) Σ_{l=2}^n E F ψ(B_{1,l})`

(OAI-I, Definition 4.1, (4.2)). For `d = 1` it is `GhirlandaGuerra` of SherringtonKirkpatrickModel
§3.5.

Prove, for jointly exchangeable laws with entries in a compact set:

- Continuous `F` and `ψ` suffice; the identities pass to weak limits of the laws of finite blocks;
  and the image of the array under a measurable map `χ : ℝ^d → ℝ^{d'}`, applied entry by entry,
  satisfies them (OAI-I, after (4.2)). In particular each coordinate of the array, and the sum of
  two coordinates, satisfies the scalar identities.
- Positivity and ultrametricity (OAI-I, Theorem 4.2): if `B` is a bounded symmetric Gram array
  with constant diagonal `D ≥ 0` that satisfies the scalar identities, then almost surely
  `B_{l,m} ≥ 0` and `B_{1,2} ≥ min(B_{1,3}, B_{2,3})` for distinct indices.
- `law_eq_quantile_of_not_cross`: if `ν` is a law on `ℝ²` such that two independent samples `(r, t)`
  and `(r', t')` almost surely do not cross (the event `r < r', t' < t` is null), then `ν` is the
  law of `(p(ω), p'(ω))` with `p`, `p'` the quantile functions of its marginals and `ω` uniform.
- Synchronization (OAI-I, Lemma 5.6, after Panchenko 2015): let `(R, T)` be a jointly exchangeable
  array of pairs, where `R` and `T` are Gram arrays with constant diagonals and the pair satisfies
  the joint identities. Then `(R_{1,2}, T_{1,2})` has the law of `(p(ω), p'(ω))` with `p` and `p'`
  the quantile functions of `R_{1,2}` and `T_{1,2}`.

Route: by SherringtonKirkpatrickModel §3.2, off the diagonal `B` is the Gram array of a random
measure on vectors of norm at most `√D`; scale it into the unit ball and apply
SherringtonKirkpatrickModel §5.1 and §5.4. (OAI-I proves this directly by duplication, (4.4)–(4.7).)
For the coupling, with `A = {r ≤ x}` and `A' = {t ≤ y}`, a point of `A \ A'` and a point of
`A' \ A` cross, so `ν(A ∩ A') = min(ν(A), ν(A'))`, which is the value for `(p(ω), p'(ω))`. For
synchronization, `R`, `T` and `R + T` are Gram arrays with constant diagonals that satisfy the
scalar identities, so all three are ultrametric. If `R_{1,2} < R_{1,3}` and `T_{1,3} < T_{1,2}`,
then `R_{2,3} = R_{1,2}` and `T_{2,3} = T_{1,3}`, and `(R + T)_{2,3}` is smaller than both other
entries of `R + T`, which contradicts ultrametricity. The identity with `n = 2` gives
`law((R_{1,2}, T_{1,2}), (R_{1,3}, T_{1,3})) ≥ ½ ν ⊗ ν`, so independent samples do not cross.

*Needs:* SherringtonKirkpatrickModel §3.2, §3.5, §5.1, §5.4; Tau Ceti
`TauCeti.Probability.JointlyExchangeable`; Mathlib `MeasureTheory.ext_of_generate_finite`,
`Matrix.PosSemidef`.

**Checks.**

- Two independent random measures, each uniform on an orthonormal sequence with weights `PD(ζ)`,
  give arrays `R` and `T` that each satisfy the identities (SherringtonKirkpatrickModel §4.5); the
  pairs `(1, 0)` and `(0, 1)` both have positive probability and cross, so the pair array does not
  satisfy the joint identities.
- `R = T`: the samples lie on the diagonal and never cross, and `p = p'`.

### 5.9 Quantile paths and cascade laws of arrays

Define `quantilePath μ` for a probability measure `μ` on `[0, 1]`:
`p(u) = inf{r : μ([0, r]) ≥ u}`. Prove: `p` is nondecreasing, `p(ω)` has law `μ` for `ω` uniform
on `(0, 1)`, `p` is the unique such nondecreasing function up to null sets, and `μ_n → μ` weakly if
and only if `p_n → p` in `L¹(0, 1)`, with `∫|p_n − p| = W_1(μ_n, μ)`.

Define `cascadeArrayLaw ζ b D` for a partition, levels `0 ≤ b_0 ≤ ⋯ ≤ b_{k−1} ≤ D`: the law of
the array with `B_{l,m} = b_{γ^l ∧ γ^m}` for `l ≠ m` and `B_{l,l} = D`, where the `γ^l` are
sampled independently from the cascade of the partition. Off the diagonal it is `cascadeOverlapLaw`
of SherringtonKirkpatrickModel §4.4.

Prove (OAI-I, Lemmas 4.3–4.5):

- `cascadeArrayLaw ζ b D` is the law of a Gram array; it is nonnegative and ultrametric, satisfies
  the identities, and its two-replica law is `Σ_i w_i δ_{b_i}`.
- Quantization: let `B` be nonnegative and ultrametric off the diagonal, with constant diagonal `D`
  and entries at most `D`, and let `χ` be nonnegative, nondecreasing, with finitely many values, all
  in `[0, D]`. Applying `χ` off the diagonal and keeping the diagonal `D` gives a Gram array. If `B`
  satisfies the identities, the new array has the law `cascadeArrayLaw` with the values of `χ` as
  levels and their probabilities as weights. For finitely many nondecreasing `a_j` with
  `0 ≤ a_j ≤ D_j`, there are finite ordered bins of `r` that approximate `r` and every `a_j(r)`
  within `ε` and depend on `r` only (OAI-I, Lemma 4.4, (4.14)).
- The law of a nonnegative ultrametric array in `[0, D]` with diagonal `D` that satisfies the
  identities is determined by its two-replica law; it exists for every law on `[0, D]`; and if the
  quantile paths converge in `L¹`, the laws of finite blocks converge weakly (OAI-I, Lemma 4.5).

Route: for values `c_0 < ⋯ < c_s` of `χ` the new matrix is
`c_0 11ᵀ + Σ_{j ≥ 1} (c_j − c_{j−1}) A_j + (D − c_s) I` (OAI-I, (4.14)), where `A_j` indicates
that two indices lie in the same class of the relation `χ(B_{l,m}) ≥ c_j`; ultrametricity makes it
an equivalence relation, so `A_j` is positive semidefinite. The identification of laws scales `D`
to `1` and uses SherringtonKirkpatrickModel §4.5 and §5.5; existence and continuity are
SherringtonKirkpatrickModel §5.6.

*Needs:* §5.8; SherringtonKirkpatrickModel §§4.3–4.5, §§5.5–5.6; Mathlib `ProbabilityTheory.cdf`,
`MeasureTheory.ProbabilityMeasure`, `Matrix.PosSemidef`.

**Checks.**

- The quantile path of `Σ_i w_i δ_{b_i}` is the step path with values `b_i` on `[ζ_i, ζ_{i+1})`.
- `k = 2`, `b = (0, 1)`, `D = 1`: `P(B_{1,2} = 1) = w_1 = 1 − ζ_1`, the second moment of
  `PD(ζ_1)`.
- Ultrametricity is needed: for the unit vectors `e_1`, `(e_1 + e_2)/√2`, `e_2` and
  `χ = 1{r ≥ 1/2}`, the new matrix has rows `(1, 1, 0)`, `(1, 1, 1)`, `(0, 1, 1)` and
  determinant `−1`.

### 5.10 Marked cascades and the cascade form of the recursions

Let `k ≥ 2` and take the cascade of a partition, with unnormalized total `T_c = Σ_γ u_γ` and
normalized weights `v_γ`. Marks: root data, and, given the marked path of a vertex, independent
marks on its children from a kernel that depends on that path and its depth only.

Prove (OAI-I, Lemma 4.6):

- Recursion: let `X_{k−1}` be a function of the marked path of a leaf and
  `X_{i−1} = ζ_i^{−1} log E_i e^{ζ_i X_i}` for `i = k − 1, …, 1`, where `E_i` integrates the mark of
  level `i` given the path above it (OAI-I, (4.15)). If these are finite, then
  `Z = Σ_γ v_γ e^{X_{k−1}(γ)}` satisfies `E[log Z | root] = X_0` and
  `E[(log Z − X_0)² | root] ≤ 4 E(log T_c)²` (OAI-I, (4.16)), and `E(log T_c)² < ∞` (OAI-I,
  Lemma 4.3).
- Tilted law: after reweighting by `e^{X_{k−1}}`, the normalized weights and the marks have the law
  of an ordinary cascade, independent of the root data, with marks drawn from the kernels of density
  `e^{ζ_i (X_i − X_{i−1})}` with respect to the original ones (OAI-I, (4.17)). So the law of the
  common depths of sampled leaves is unchanged; and if the marks have independent components and
  `X_{k−1}` is the sum of functions of the separate components, the tilted kernels of the components
  are independent.
- Hierarchical fields: for `0 ≤ b_0 ≤ ⋯ ≤ b_{k−1}`, the field `y(γ)`, sum of a root Gaussian of
  variance `b_0` and independent Gaussians of variances `b_i − b_{i−1}` at the vertices of depth
  `i` on the path to `γ`, has covariance `b_{γ ∧ η}`. With a new residual `√(D − b_{k−1}) ε` at each
  replica visit, the covariance array is `cascadeArrayLaw ζ b D` (OAI-I, (4.19)).
- Cascade form of the recursions: for a step path `q` with values in `[0, 1]`, `f` measurable of
  linear growth, and `y` with levels `q_i`,
  `E log Σ_γ v_γ E_ε exp f(y(γ) + √(1 − q_{k−1}) ε) = V_f(q)`; for a step field `h`, `N ≥ 1` and
  independent copies `ϑ_1, …, ϑ_N` of the field with levels `h_i`,
  `E log Σ_γ v_γ Π_{i ≤ N} cosh ϑ_i(γ) − N h_{k−1}/2 = N ℓ(h)` (OAI-I, proofs of Lemma 4.8 and
  of (5.4)).
- Finite leaves: for finite sets `L_n` of leaves that increase to all leaves,
  `E(−log Σ_{γ ∈ L_n} v_γ) → 0`; so `E log Σ_{γ ∈ L_n} v_γ e^{X(γ)} → E log Σ_γ v_γ e^{X(γ)}` for
  bounded `X`.

Route: for marks given by uniform variables the recursion is the theorem of
SherringtonKirkpatrickModel §4.3; a kernel is the image of a uniform variable under a measurable
map of the path. For the tilted law, multiply each edge point of depth `i` by `e^{X_i − X_{i−1}}`,
whose conditional moment of order `ζ_i` is `1`; by the marking invariance of
SherringtonKirkpatrickModel §4.2, applied from the last level up, the intensity is unchanged and the
mark kernel is tilted. The telescoping product gives `Z = e^{X_0} T_c^*/T_c` (OAI-I, (4.18)), where
`T_c^*` has the law of `T_c` given the root, and `(a − b)² ≤ 2a² + 2b²`. For the cascade form, the
residual integral gives the top step of weight `1`, the cascade levels give the steps of weights
`ζ_{k−1}, …, ζ_1`, and the root mean the step of weight `0`. The `N` coordinates are independent
components, so `X_0` is `N` times the one-coordinate value. For finite leaves, `−log Σ_{L_n} v_γ`
decreases to `0` and is integrable for the first `n` with `L_n ≠ ∅`.

*Needs:* §5.2, §5.9; SherringtonKirkpatrickModel §§4.2–4.4; Mathlib `ProbabilityTheory.Kernel`,
`MeasureTheory.Measure.infinitePi`.

**Checks.**

- `X_{k−1} = c` constant: `Z = e^c` and `X_0 = c`.
- Linear activation: the cascade form gives `(t²/2)(1 − ∫ q)`, as in §5.2.
- `h = 0`: the left side of the field identity is `0 = N ℓ(0)`.
- Two visits to the same leaf have covariance `b_{k−1}`, not `D`: a residual attached to the leaf
  instead of the visit would give `D` (OAI-I, after (4.19)).

### 5.11 Fresh Gaussian fields through array limits

Let `P_N` be random probability measures on countable sets `Σ_N`, with bounded observables
`O_N(x, x')` in a Euclidean space and positive semidefinite covariance kernels
`C_N(x, x') ∈ ℝ^{d×d}` that are functions of the data of `P_N`. Given these data, let `g_N` be a
centred Gaussian field on `Σ_N` with values in `ℝ^d` and covariance `C_N`. Suppose the laws of the
finite blocks of the array `(O_N(x^l, x^{l'}), C_N(x^l, x^{l'}))_{l,l'}`, for replicas `x^l` under
`E P_N^{⊗∞}`, converge weakly.

Prove (OAI-I, Lemma 4.7): the following converge, with limits that depend only on the limit law
of the array:

- `E⟨F⟩` for bounded continuous `F` of the entries of the array and of `g_N(x^l)`, `l ≤ n`;
- the same after reweighting by `A(g_N(x), O_N(x, x))`, for continuous `A` with
  `0 < c ≤ A ≤ C`, that is `E[⟨A⟩^{−n} ⟨F Π_{l ≤ n} A_l⟩]`;
- `E log⟨A⟩`.

No nondegeneracy is assumed: the limit covariance matrices may be singular. The three statements
also hold with spin variables: for each replica `l` let `τ^l` be an independent copy of a random
variable with finitely many values, independent of everything else (the cavity spins of §5.17 are
an example), and let `F` and `A` depend also on the `τ^l`.

Prove `freshFieldLimit_eq_lim_cascade` (OAI-I, Lemma 4.7, last part). Assume in addition:

- given the data of `P_N`, the components `g_N^1, …, g_N^d` of `g_N` are independent, so `C_N` is
  diagonal with entries `C_N^j`;
- one coordinate of `O_N` is a scalar array `R_N` with `R_N(x, x) = 1`, whose limit array `R` is
  positive semidefinite and satisfies the scalar identities of §5.8; let `μ` be the law of
  `R_{1,2}`;
- every other coordinate of the limit observable array is almost surely constant;
- there are constants `D_j ≥ 0` and nondecreasing `a_j : [0, 1] → [0, D_j]`, `j ≤ d`, such that
  almost surely the limit covariances are `C^j_{l,l'} = a_j(R_{l,l'})` for `l ≠ l'` and
  `C^j_{l,l} = D_j`.

For `m ≥ 1` take bins as in §5.9: intervals `I_{m,0} < ⋯ < I_{m,k−1}` that cover `[0, 1]` with
`μ(I_{m,i}) > 0`, `k = k_m`, and nondecreasing values `p̄_{m,i} ∈ [0, 1]` and
`h̄_{j,m,i} ∈ [0, D_j]` with `|r − p̄_{m,i}| ≤ 1/m` and `|a_j(r) − h̄_{j,m,i}| ≤ 1/m` for
`r ∈ I_{m,i}` outside a `μ`-null set. The *`m`-th cascade system* has the leaves of the cascade of
the partition with weights `w_i = μ(I_{m,i})` as configurations, with base probability
`Σ_γ v_γ δ_γ`. Its overlap of two visits `γ^l`, `γ^{l'}` is `p̄_{m, γ^l ∧ γ^{l'}}` for `l ≠ l'` and
`1` for `l = l'`. Its field component `j` at visit `l` is
`y_j(γ^l) + (D_j − h̄_{j,m,k−1})^{1/2} ε_{j,l}`, where `y_j` is the hierarchical field of §5.10 with
levels `h̄_{j,m,i}`, the `y_j` are independent, and each visit has its own residuals `ε_{j,l}` and
spins `τ^l`. Its other observables take their constant limit values. Then each of the three
limits above equals the limit as `m → ∞` of the same quantity for the `m`-th cascade system.

Prove `tendsto_freshPattern` (OAI-I, Lemma 4.8): if the overlap arrays `R(x^l, x^{l'})` of `P_N`
converge to a law with diagonal `1` that satisfies the identities, `p` is the quantile path of its
law off the diagonal, and `g_N` has covariance `R`, then `E log⟨e^{f(g_N(x))}⟩ → V_f(p)` for every
measurable `f` of linear growth. (OAI-I states it for bounded continuous `f`; the general case is
proved here.)

Route: the Gaussian law of `n` replicas is a continuous function of its covariance matrix, also on
the boundary of the positive semidefinite cone. On `[c, C]` approximate `z^{−n}` and `log z`
uniformly by polynomials; `⟨A⟩^j` is an average over `j` more replicas. For the fresh pattern,
`freshFieldLimit_eq_lim_cascade`, with the single component `a(r) = r`, `D = 1`, reduces the limit
to cascades, where §5.10 gives `V_f` of the rounded path; §5.4 gives continuity in the path. For
`freshFieldLimit_eq_lim_cascade`: by §5.8 the array `R` is nonnegative and ultrametric. Replacing
`R_{l,l'}` and `a_j(R_{l,l'})` off the diagonal by their bin values moves every entry by at most
`1/m`, so the laws of finite blocks converge as `m → ∞`, and by the quantization of §5.9 the binned
array has the law of the arrays of the `m`-th cascade system, whose fields have these covariances by
§5.10. Gaussian continuity and the polynomial argument apply to these laws as well. For measurable
`f`, both sides move by at most `ε` when `f` is replaced by a bounded Lipschitz `f_n` close to it
almost everywhere, uniformly in `N` and the path, by the approximation of §5.3 and the same
convexity argument for the left side, where each `g_N(x)` is standard Gaussian.

*Needs:* §§5.3–5.4, §§5.8–5.10; SherringtonKirkpatrickModel §3.4; Tau Ceti
`TauCeti.Probability.continuous_multivariateGaussian`; Mathlib `polynomialFunctions_closure_eq_top`,
`ProbabilityTheory.multivariateGaussian`.

**Checks.**

- `P_N = δ_x`: `R ≡ 1`, `p = 1`, and both sides are `E f(G) = V_f(1)`.
- `P_N` uniform on `n_N → ∞` configurations whose overlaps tend to `0`: `p = 0`, and
  `(1/n_N) Σ_i e^{f(g_N(x_i))} → E e^{f(G)}` gives `log E e^{f(G)} = V_f(0)`.

### 5.12 Overlap identities at a contact point

Let `H` be a random function on a countable set `Σ` with `Σ_σ e^{H(σ)} < ∞` almost surely and
`E|log Σ_σ e^{H(σ)}| < ∞`, and let `g_j`, `j ≥ 1`, be independent centred Gaussian fields on `Σ`,
independent of `H`, with covariances `C_j` and `C_j(σ, σ) = 1`. Let `b_j ≥ 0` with `Σ_j b_j < ∞`,
and for bounded `y ∈ ℝ^ℕ` let `𝒫(y)` be the logarithm of the partition function of
`H + Σ_j b_j y_j g_j`.

Prove `abs_ghirlandaGuerraDefect_le` (the estimate in the proof of OAI-I, Lemma 5.5, (5.13)–(5.19),
after Mourrat 2021, Section 4, (4.19)–(4.28); the abstract form is proved here): fix `y`, an index
`p` with `b_p > 0`, `y_p > 0`, and `η > 0`. If `E|𝒫 − E 𝒫| ≤ v` at `y − η e_p`, `y` and `y + η e_p`,
and

`E 𝒫(y + η e_p) + E 𝒫(y − η e_p) − 2 E 𝒫(y) ≤ c`,

then for every measurable function `Θ` of `n` replicas `(σ¹, …, σⁿ)` with `|Θ| ≤ 1`, which may
depend on `H` but not on the fields `g_j`, and every `k ≤ n`,

`|E⟨Θ (Σ_{l ≤ n, l ≠ k} C_p(σ^k, σ^l) − n C_p(σ^k, σ^{n+1}))⟩ + E⟨Θ⟩ E⟨C_p(σ^1, σ^2)⟩|`
`≤ (log 2 + c + 3v)/(η y_p b_p²)`.

The left side is `n` times the defect of the identity of §5.8 for `ψ` with covariance `C_p`.

Route: let `m = E⟨g_p⟩`. For a fixed sample, `η b_p ⟨|g_p − m|⟩` is at most `log 2` plus the larger
of `log⟨e^{± η b_p (g_p − m)}⟩`, which are increments of `𝒫` minus `± η b_p m`. `E 𝒫` is convex in
`y_p` with derivative `b_p m`, so the mean of these increments is at most `c + 3v`. Gaussian
integration by parts for `E⟨Θ (g_p(σ^k) − m)⟩`, in which `Θ` contributes no term because it does
not depend on the fields, shows that `y_p b_p` times the left side is at most `E⟨|g_p − m|⟩`.

*Needs:* SherringtonKirkpatrickModel §1.2; Mathlib `ConvexOn.slope_mono`.

**Checks.**

- `n = 1`, `Θ = 1`: the left side is `|−E⟨C_p(σ^1, σ^2)⟩ + E⟨C_p(σ^1, σ^2)⟩| = 0`.
- The scales of §5.14: `𝒫` is `N` times a pressure, `b_p = √N N^{−1/16} 2^{−p}`, `v ≤ C√N`,
  `c ≤ 2 · 2^{−p} N η²` from the penalty of §5.14, and `η = N^{−1/4}`. Both `N η²/(η N^{7/8})` and
  `N^{1/2}/(η N^{7/8})` are `N^{−1/8}`.

### 5.13 The enriched model

Fix a step path `q` with `q_{k−1} < 1` and `S(q) < ∞`, a bounded measurable `f`, `α ≥ 0` and
`H > 0`. The configurations are pairs `(x, γ)` of a spin configuration and a leaf of the cascade of
the partition, with reference weights `μ_N ⊗ v`. Besides the overlap `R`
(SherringtonKirkpatrickModel §1.1) put `T(γ, η) = (γ ∧ η + 1)/k`, which has diagonal `1`. The
parameters are `t ∈ [0, α]`, a field path `0 ≤ h_0 ≤ ⋯ ≤ h_{k−1} ≤ H` on the partition of `q`,
and `u ∈ [1, 2]^ℕ`. The energy is

`Σ_{a<K} f(S_a(x)) + Σ_{i ≤ N} ϑ_i(γ) σ_i − N h_{k−1}/2 + √N e_N Σ_{j ≥ 1} 2^{−j} u_j Y_j(x, γ)`,

where `K` is Poisson of mean `Nt`, the `ϑ_i` are independent copies of the hierarchical field of
§5.10 with levels `h_i`, `j ↦ (p_j, d_j)` enumerates the pairs of integers `p, d ≥ 0` with
`p + d ≥ 1`, the `Y_j` are independent centred Gaussian fields of covariance `R^{p_j} T^{d_j}`,
`e_N = N^{−1/16}`, and everything is independent. Define `enrichedPressure`, the random
`P_N(t, h, u) = (1/N) log Σ_γ v_γ ∫ exp(energy) dμ_N`, and `F_N = −E P_N` (OAI-I, (5.2)–(5.3)).
A field `Y_j` is built from independent copies of the field of covariance `R^{p_j}` of
SherringtonKirkpatrickModel §1.1, one at each vertex of the path to `γ`, with the increments of
`((i + 1)/k)^{d_j}` as variances.

OAI-I uses `T(γ, η) = γ ∧ η/k`, whose diagonal `(k − 1)/k` vanishes for `k = 1`, and only the
indices `j ≤ N`. The diagonal `1` lets §5.12 apply as stated. Each power of OAI-I's overlap is a
linear combination of powers of `T`, and conversely, so the identities for the two families of
covariances are equivalent.

Prove (OAI-I, (5.4), (5.5) and Lemmas 5.2–5.4):

- At `t = 0` and without the perturbation, `E P_N = ℓ(h)` (OAI-I, (5.4)).
- `E⟨1{γ¹ ∧ γ² = i}⟩ = w_i` for all `N` and all parameters (OAI-I, (5.5)).
- Removing the perturbation changes `E P_N` by at most `4 e_N²/3`, uniformly in the parameters.
- `Var P_N(t, h, u) ≤ C_H/N` on the parameter box, with `C_H` depending on `H`, the partition, `α`
  and `f` (OAI-I, Lemma 5.2).
- `F_N` is continuous on the box. Its right derivative in `h` along a nonnegative nondecreasing
  `λ` on the partition is `½ E⟨R_{1,2} λ_{γ¹ ∧ γ²}⟩` (OAI-I, (5.7)), and for `t > 0`,
  `∂_t F_N = −E log⟨exp f(S(x))⟩` for an independent pattern `S` (OAI-I, (5.8)).
- `ℓ(h) ≤ √h_0 E|G| + Σ_{i=1}^{k−1} log 2/ζ_i − ½ Σ_{i<k} w_i h_i` for every step field (OAI-I,
  Lemma 5.4, (5.10)).

Route: at a leaf, integrating the spins gives `Π_i cosh ϑ_i(γ)`, and §5.10 gives `ℓ(h)`. For
`(5.5)`, apply the tilted law of §5.10 to the whole spin integral at each leaf, given the patterns,
`K` and the root variables. The perturbation has covariance at most `N e_N² Σ_j 4^{−j} 4`, and
SherringtonKirkpatrickModel §1.3 compares. For the variance, given the patterns, `K` and the root
Gaussian variables, §5.10 bounds the conditional second moment around the root value `X_0` by a
constant; `X_0` is a `C√(HN)`-Lipschitz function of the root Gaussian variables, changes by at most
`2 sup|f|` when one pattern is replaced, and its conditional mean given `K` changes by at most
`sup|f|` from `K` to `K + 1`; the Gaussian Poincaré inequality, the Efron–Stein inequality and the
Poisson variance of §5.7 give `Var(N P_N) ≤ C_H N`. The derivatives are
SherringtonKirkpatrickModel §1.2–§1.3, where the diagonal term cancels the subtraction
`−N λ_{k−1}/2`, and Poisson differentiation (§5.7). For `(5.10)` use `log cosh x ≤ |x|` and
`Γ_{s,d}(|·| + c)(x) ≤ |x| + c + ds/2 + (log 2)/d` for `d > 0`.

*Needs:* §1.1, §5.2, §5.7, §5.10; SherringtonKirkpatrickModel §§1.1–1.3; Tau Ceti
`TauCeti.Probability.poincareInequality_stdGaussian`,
`MeasureTheory.Measure.PoincareInequality.variance_le_of_lipschitzWith`,
`TauCeti.Probability.efronStein`; Mathlib `ProbabilityTheory.poissonMeasure`.

**Checks.**

- `k = 1`: one leaf, `T ≡ 1`, `ϑ_i = √h_0 g_i`, and the first item reads
  `E log cosh(√h_0 G) − h_0/2 = ℓ(h_0)`.
- `k = 1`, `t = 0`, no perturbation, `λ = 1`: the spins are independent with means `tanh ϑ_i`, so
  `½ E⟨R_{1,2}⟩ = ½ E tanh²(√h_0 G) = −ℓ'(h_0)`, in agreement with §5.3.
- `k = 1`: `(5.10)` reads `ℓ(H) ≤ √H E|G| − H/2`, which is `log cosh x ≤ |x|`.

### 5.14 The upper bound

Prove `limsup_pressure_le` (OAI-I, Proposition 5.1): for every bounded measurable `f`, every
`α ≥ 0`, every sequence `M_N` with `M_N/N → α` and every `q ∈ OverlapPath`,

`limsup_N E p_N(f) ≤ α V_f(q) + S(q)`, so `limsup_N E p_N(f) ≤ P_f(α)`.

(OAI-I states it for `f` smooth with compact support, `α > 0` and `M_N = ⌊αN⌋`.)

Route (OAI-I, Section 5.2): by §5.4 it suffices to take a step path with `q_{k−1} < 1` and
`S(q) < ∞`; by §5.7, replace the `M_N` patterns by a Poisson number of mean `Nα`. Suppose
`E p_N ≥ α V_f(q) + S(q) + η` for infinitely many `N`, and choose `δ > 0` with `αδ < η/4`.
Minimize

`J_N(t, h, u) = F_N − ½ Σ_{i<k} w_i q_i h_i + S(q) + t (V_f(q) + δ) + Σ_{j ≤ N} 2^{−j} (u_j − 3/2)²`

over the box of §5.13, with `u_j ∈ [1, 2]` free for `j ≤ N` and `u_j = 3/2` for `j > N` (OAI-I,
(5.9)). A minimizer exists by continuity. At `t = 0`, `J_N ≥ −C e_N²` because
`S(q) ≥ ℓ(h) + ½ ∫ h q`; at `(α, 0, 3/2)`, `J_N ≤ −3η/4 + o(1)`. So `t_N > 0`. By `(5.10)`,
`J_N ≥ ½ w_{k−1} (1 − q_{k−1}) H − √H E|G| − C` when `h_{k−1} = H`, so for large fixed `H` the
minimizer has `h_{k−1} < H`; this uses `q_{k−1} < 1`. The derivative of `F_N` in `u_j` is
`O(e_N² 4^{−j})` by SherringtonKirkpatrickModel §1.2, against `2^{−j}` for the penalty at the faces,
so `|u_{N,j} − 3/2| = O(e_N² 2^{−j})`. Then §5.12, with `𝒫 = N P_N`, `v ≤ C√N` from §5.13 and
`η = N^{−1/4}`, gives the identities for every covariance `R^p T^d` up to `O(N^{−1/8})`. Along a
subsequence the arrays `(R, T)` converge (SherringtonKirkpatrickModel §3.4), and the limit satisfies
the joint identities of §5.8: powers suffice for bounded entries. By synchronization (§5.8) and
`(5.5)`, given `γ¹ ∧ γ² = i` the limit of `R_{1,2}` has the law of `p(ω)` with `ω` uniform on
`(ζ_i, ζ_{i+1})`, where `p` is the quantile path of `R_{1,2}`. The right derivative of `J_N` in `h`
along `λ ≥ 0` nondecreasing is `≥ 0`; in the limit `∫ p λ ≥ ∫ q λ` (OAI-I, (5.20)). With
`λ = 1{i ≥ j}` this is `∫_{ζ_j}^1 p ≥ ∫_{ζ_j}^1 q` for all `j`; the tail of `p` is concave and the
tail of `q` is affine on each interval, so `∫_s^1 p ≥ ∫_s^1 q` for all `s`, and §5.4 gives
`V_f(p) ≤ V_f(q)` (OAI-I, (5.21)). Finally `t_N > 0` makes the left derivative of `J_N` in `t` at
the minimizer `≤ 0`, while by §5.13 and §5.11, applied to the spin marginal, it tends to
`−V_f(p) + V_f(q) + δ ≥ δ`.

*Needs:* §5.4, §5.7, §5.8, §§5.11–5.13; SherringtonKirkpatrickModel §1.2, §3.4; Mathlib
`IsCompact.exists_isMinOn`.

**Checks.**

- `q = 0`: `S(0) = 0` and `V_f(0) = log E e^{f(G)}`; the bound is `α log E e^{f(G)}`, the annealed
  bound of §5.7.
- `q ≡ 1`: `S(1) = ∞` and the bound is empty.

### 5.15 Good perturbation parameters

In §§5.15–5.19, `f` is smooth with compact support, `α > 0` and `M_N = ⌊αN⌋`, as in OAI-I,
Sections 6–7. Let `Y_j`, `j ≥ 1`, be independent centred Gaussian fields on the configurations with
covariances `R^j`, `s_N = N^{3/8}`, `v ∈ [1, 2]^ℕ`, and add `s_N Σ_{j ≥ 1} 2^{−j} v_j Y_j(x)` to the
energy: this is the perturbation of SherringtonKirkpatrickModel §6.3 with `x = v` and `s = s_N`. Let
`Z_N^v` be the partition function, `π` the product of the uniform laws on `[1, 2]`, and
`F_N = ∫ E log Z_N^v π(dv)` (OAI-I, (6.1)–(6.2), where the sum stops at `j = N`). The *omitted
system* deletes the last two patterns and keeps the perturbation.

Prove (OAI-I, (6.3) and Lemma 6.1):

- `|E log Z_N^v − N E p_N| ≤ 4 s_N²/3` for every `v`.
- `exists_goodParameters`: there are measurable `𝒢_N ⊆ [1, 2]^ℕ` with `π(𝒢_N) → 1` such that, for
  every choice `v(N) ∈ 𝒢_N`, every subsequential limit of the overlap arrays of the omitted system
  satisfies the identities of SherringtonKirkpatrickModel §3.5.
- Selection: if `D_{j,N}` are integrable functions on probability spaces `(X_N, π_N)`, for `j` in a
  countable set, with `∫|D_{j,N}| dπ_N → 0` for each `j`, there are measurable `𝒢_N` with
  `π_N(𝒢_N) → 1` such that `D_{j,N}(x_N) → 0` for every `j` and every choice `x_N ∈ 𝒢_N`.
  (Proved here.)

Route: for the first item, the perturbation has covariance at most `s_N² Σ_j 4^{−j} 4 = 4 s_N²/3`
in absolute value, and SherringtonKirkpatrickModel §1.3 compares. For the omitted system,
`E|𝒫 − E 𝒫| ≤ (3 s_N² + 4 M_N sup|f|²)^{1/2} ≤ C√N`: the Gaussian part is
SherringtonKirkpatrickModel §6.3, and replacing one pattern changes `𝒫` by at most `2 sup|f|`. Since
`√N ≤ 4^{−p} s_N²` for large `N`, SherringtonKirkpatrickModel §6.4 gives `E_v Δ(f, n, p) → 0` for
every test. For the selection, let `E_N = Σ_j c_j min(1, |D_{j,N}|)` with `c_j > 0` summable and
`𝒢_N = {E_N ≤ ε_N}` with `ε_N = (∫ E_N dπ_N)^{1/2}` (or `1/N` if this is `0`); Markov's
inequality gives `π_N(𝒢_N) ≥ 1 − ε_N`. Take the `D_{j,N}` to be the defects of the identities for
monomials and powers; these tests suffice by SherringtonKirkpatrickModel §3.5.

*Needs:* §1.3; SherringtonKirkpatrickModel §1.3, §§3.4–3.5, §§6.3–6.4; Mathlib
`MeasureTheory.mul_meas_ge_le_integral_of_nonneg`.

**Checks.**

- The exponents: `s_N²/N = N^{−1/4} → 0`, and the bound of SherringtonKirkpatrickModel §6.4 is
  `(2^p/n)(2/s_N + 48 √(C√N)/s_N)`, of order `N^{1/4 − 3/8} = N^{−1/8}`.

### 5.16 Restoring two patterns

With the perturbation of §5.15, define (OAI-I, (6.4)–(6.5))

`B_N(x, x') = (1/N) Σ_{a<M_N} f'(S_a(x)) f'(S_a(x'))`,
`C_N(x) = (1/N) Σ_{a<M_N} (f''(S_a(x)) − S_a(x) f'(S_a(x)))`.

Prove:

- `restored_covariance` (OAI-I, Proposition 6.2): let `v(N) ∈ 𝒢_N` along a subsequence, and pass to
  a further subsequence on which the overlap arrays of the omitted system converge and the arrays
  `(R_{l,m}, B_N(x^l, x^m), C_N(x^l))` of the full system converge. Let `μ` be the limit law of
  `R_{1,2}` for the omitted system. Then the full system has the same limit overlap array, and there
  are constants `a_d`, `c` and a nondecreasing function `a` on a `μ`-full subset of `[0, 1]` such
  that almost surely `B_{l,m} = a(R_{l,m})` for `l ≠ m`, `B_{l,l} = a_d`, `C_l = c`,
  `0 ≤ a ≤ a_d ≤ α sup|f'|²` (OAI-I, (6.13)), and `c + a_d = ∫ r a(r) μ(dr)` (OAI-I, (6.14)).
- The finite identity: `E⟨C_N(x) + B_N(x, x)⟩ = E⟨R_{1,2} B_N(x¹, x²)⟩` for every `N` and `v`
  (OAI-I, proof of Proposition 6.2).
- `helly_selection`: a sequence of nondecreasing functions on an interval with values in `[0, c]`
  has a subsequence that converges at every point. (Proved here.)

Route (OAI-I): the full Gibbs law is the omitted one reweighted by `exp(f(b_1) + f(b_2))`, where
`b_1`, `b_2` are the two restored fields, fresh Gaussian fields of covariance `R` and variance `1`;
the factor is bounded above and below, so §5.11 computes all limits. Rounding the omitted overlap to
finitely many levels (§5.9) gives cascades, on which the tilt by the two rows keeps the law of the
common depths (§5.10); so the overlap law is unchanged. By exchangeability of the patterns,
`E⟨B_N(x¹, x²) F⟩` and `E⟨B_N(x¹, x²)² F⟩`, for bounded continuous `F` of the overlaps, are
`(M_N/N)` and `(M_N/N)²` times means over one and over two restored patterns, up to `O(1/N)`. On a
cascade, the tilted conditional mean of `f'(b_1(x¹)) f'(b_1(x²))` given the common depth `i` is
`d_i = E M_i²`, where `M_i` is the martingale of conditional means of `f'` along the tilted marks;
so `d_i` is nondecreasing and at most the one-visit mean of `f'²`, and by independence of the two
restored components the conditional second moment of the product of the two pair observables is
`d_i²`. So the conditional variance of `B_{1,2}` given `R_{1,2}` vanishes in the limit, and
`a = α d`. The same argument makes `B_{l,l}` and `C_l` constant. Helly's theorem and a diagonal
choice at the countably many atoms of `μ` give `d` as a `μ`-almost everywhere limit of the rounded
`d_m`. `(6.14)` is the limit of the finite identity, which is Gaussian integration by parts in the
entries of each pattern (§1.4): `E⟨S_a f'(S_a)⟩ = E⟨f''(S_a)⟩ + E⟨f'(S_a)²⟩ − E⟨R_{1,2}
f'(S_a(x¹)) f'(S_a(x²))⟩`.

*Needs:* §1.4, §§5.9–5.11, §5.15; Mathlib `Monotone.countable_not_continuousAt`.

**Checks.**

- Linear activation `f(s) = ts` (the algebra of the identity, outside the hypotheses):
  `B_N = t² M_N/N`, so `a = a_d = αt²`, and `C_N(x) = −(1/N) Σ_i σ_i h_i` with
  `h_i = t N^{−1/2} Σ_a g_{a,i}`. The spins are independent with means `tanh h_i`, and
  `E h tanh h = H(1 − E tanh² h)` for `h` of variance `H = αt²`; so `c = −H(1 − E R_{1,2})` and
  `c + a_d = H E R_{1,2} = ∫ r a(r) μ(dr)`.

### 5.17 The cavity comparison

Fix `L ≥ 1`. A configuration of `N + L` spins is `(x, τ)`, with `τ ∈ {−1, 1}^L` the cavity spins and
prior `μ_N ⊗ μ_L`. Each pattern of the larger system is `(g_a, y_a)` with `y_a ∈ ℝ^L`, and its field
is `λ_N S_a(x) + y_a · τ/√(N + L)` with `λ_N = √(N/(N + L))`. Let `d = M_{N+L} − M_N`,
`Δ_{N,L}(v) = E log Z_{N+L}^v − E log Z_N^v` (OAI-I, (7.1)),
`Y(x) = N^{−1/2} Σ_{a<M_N} f'(S_a(x)) y_a ∈ ℝ^L`, and (OAI-I, (7.4))

`W(x, τ) = exp(τ · Y(x) + L C_N(x)/2 + Σ_{M_N ≤ a < M_N + d} f(S_a(x)))`,

where the last `d` fields are fresh patterns. Let `G_0` be the perturbed Gibbs law of size `N` times
the uniform law of `τ`.

Prove `cavity_comparison` (OAI-I, Lemma 7.1):

- There is `c_L > 0` with `G_0(W) ≥ c_L` for all large `N`.
- `Δ_{N,L}(v) = E log G_0(W) + o(1)` uniformly in `v` (OAI-I, (7.7)).
- The Gibbs averages of the larger system of bounded tests of finitely many replicas are those of
  `W dG_0/G_0(W)` up to `o(1)` times the bound of the test; this holds for continuous functions of
  the overlap `R⁺_{1,2}` of the larger system and for their products with `τ¹_1 τ²_1`, and `R⁺` may
  be replaced by `R` inside continuous tests.
- `Δ_{N,L}(v) ≥ −C_L` uniformly in `v` for large `N`.

Route: `|R⁺ − R| ≤ 2L/N`, so the perturbations of the two sizes have covariances that differ by
`O(L N^{−1/4})`, and SherringtonKirkpatrickModel §1.3 compares (OAI-I, (7.2)). Expand `f` to second
order in the scale `λ_N` and in the translation `y_a · τ/√(N + L)`, with Taylor's theorem; summed
over the `M_N` rows the remainders are `O_L(N^{−1/2})` in mean, uniformly in the configuration. The
mean quadratic term and the scale term give `L C_N/2`; the rest of the quadratic term is
`Q = (1/2N) Σ_a f''(S_a(x)) ((y_a · τ)² − L)` (OAI-I, (7.5)), with `E_y Q² ≤ C_L/N` and
`E_y e^{t|Q|} ≤ C_{L,t}` (OAI-I, (7.9)). Then `G_0(W) = G_N(e^{A} Π_i cosh Y_i(x)) ≥ e^{−C_L}`,
where `A` is the bounded part, and `Q` is removed by Jensen's inequality, `log s ≤ s − 1` and
`|P(Y/m) − 1| ≤ 2 P|Y − 1|` (OAI-I, (7.11)–(7.12)).

*Needs:* §§5.15–5.16; SherringtonKirkpatrickModel §1.3; Mathlib `taylor_mean_remainder_lagrange`,
`ProbabilityTheory.mgf_gaussianReal`.

**Checks.**

- Linear activation, as an algebra check: the Taylor expansion has no remainder, `Q = 0`, and the
  scale term is `−t(1 − λ_N) Σ_a S_a(x) = L C_N(x)/2 + O(L²/N) Σ_a |S_a(x)|/N`.

### 5.18 The cavity limit and the entropy dual

Take `v(N) ∈ 𝒢_N` along a subsequence, pass to a further subsequence as in §5.16 on which also
`d = M_{N+L} − M_N` is constant, let `p` be the quantile path of `μ`, and `h(u) = a(p(u))`, a
bounded nonnegative nondecreasing path (OAI-I, (7.13)).

Prove (OAI-I, (7.15) and Proposition 7.2):

`lim_N Δ_{N,L}(v(N)) = L (ℓ(h) + ½ ∫_0^1 p h) + d V_f(p)`, and `S(p) = ℓ(h) + ½ ∫_0^1 p h`.

Route (OAI-I, Sections 7.2–7.3): clip the linear field, `W_D = exp([τ · Y]_D + A)`; the clipped
factor is bounded above and below, `G_0(W_D) ≥ c_L`, and `sup E e^{|X|} 1{|X| > D} → 0` over centred
Gaussian `X` with `Var X ≤ C` gives `sup_{N,v} E G_0|W − W_D| → 0` (OAI-I, (7.14)). By
`freshFieldLimit_eq_lim_cascade` (§5.11) the limits are computed on cascades, with covariances
`a(R_{l,m})` off the diagonal and `a_d` on it for each coordinate of the linear field, `R` with
diagonal `1` for each new pattern, and `C_N → c`. Bin `(r, a(r))` jointly into finite ordered steps
`(p̄_m, h̄_m)` that do not split the intervals where `p` is constant (§5.9). On the cascade the
residual of the linear field contributes `L (a_d − h̄_{m,top})/2`, the cavity spins
`L (ℓ(h̄_m) + h̄_{m,top}/2)`, each new pattern `V_f(p̄_m)`, and the bulk `L c/2`; so the limit is
`L (ℓ(h̄_m) + (c + a_d)/2) + d V_f(p̄_m)`, and `(6.14)` with continuity in the path (§5.4) gives the
first formula. For the second, on the cascade the conditional mean of `τ¹_1 τ²_1` given the common
depth `i` is `ρ_i(h̄_m)`. Permuting the `N + L` coordinates gives
`E⟨D_0(R⁺_{1,2}) τ¹_1 τ²_1⟩ = E⟨D_0(R⁺_{1,2}) R⁺_{1,2}⟩` for continuous `D_0` (OAI-I, (7.17)), and
in the limit `∫ D_0(p̄_m) ρ_{h̄_m} → ∫ D_0(p) p` (OAI-I, (7.18)). Along a subsequence `ρ_{h̄_m} → ρ`
in `L¹` (Helly, §5.16), so `∫ D_0(p)(ρ − p) = 0` for every continuous `D_0`, that is
`E[ρ − p | p] = 0`; `ρ` is measurable for the σ-algebra generated by `p`, because the bins are
functions of `p`; so `ρ = p` almost everywhere (OAI-I, (7.19)). The supporting inequality of §5.5 at
`h̄_m`, in the limit, gives `ℓ(h') + ½ ∫ h' p ≤ ℓ(h) + ½ ∫ h p` for every step field `h'`, and
approximating `h` by step fields gives the reverse inequality.

*Needs:* §§5.3–5.5, §§5.9–5.11, §§5.16–5.17.

**Checks.**

- Linear activation, formally: `a ≡ αt² = H` gives `h ≡ H`, and `ρ_H = E tanh²(√H G)`; the identity
  `ρ = p` says that the overlap is `E tanh²(√H G)`, the overlap of independent spins with fields of
  variance `H` (§5.16, Check).

### 5.19 The lower bound for smooth activations

Prove `liminf_pressure_ge` (OAI-I, Proposition 7.3): for `f` smooth with compact support, `α > 0`
and `M_N = ⌊αN⌋`, `liminf_N E p_N(f) ≥ P_f(α)`.

Route (OAI-I, Section 7.4): by §5.18, on every subsequence of §5.16,
`lim Δ_{N,L} = L (S(p) + α V_f(p)) + (d − αL) V_f(p) ≥ L P_f(α) − sup|f|`, since
`|V_f(p)| ≤ sup|f|` and `|d − αL| ≤ 1`. Because the starting good sequence was arbitrary,
`liminf_N inf_{v ∈ 𝒢_N} Δ_{N,L}(v) ≥ L P_f(α) − sup|f|` (OAI-I, (7.20)). With the lower bound of
§5.17 off `𝒢_N`, and `∫ Δ_{N,L}(v) π(dv) = F_{N+L} − F_N` (the same law `π` in both sizes),
`liminf_N (F_{N+L} − F_N) ≥ L P_f(α) − sup|f|`. Summing along each residue class mod `L` gives
`liminf F_N/N ≥ P_f(α) − sup|f|/L`; let `L → ∞` and use the first item of §5.15.

*Needs:* §5.4, §§5.15–5.18.

### 5.20 The variational formula for bounded activations

Prove `tendsto_pressure` (OAI-I, Theorem 2.3 and Proposition 8.2): for every bounded Borel `f`,
every `α ≥ 0` and every sequence `M_N` with `M_N/N → α`,

`E p_N(f) → P_f(α)` and `p_N(f) → P_f(α)` in probability.

(OAI-I states it for `α > 0` and `M_N = ⌊αN⌋`; `α = 0` is the bound `|E p_N| ≤ sup|f| M_N/N`,
since `P_f(0) = 0`.)

Route: the upper bound is §5.14. For the lower bound take `f_j` smooth with compact support,
`|f_j| ≤ K = sup|f|`, and `E|f_j(G) − f(G)| → 0`, by truncation, approximation on intervals and
mollification. By §5.7 and §5.4, `|E p_N(f) − E p_N(f_j)|` and `|P_f(α) − P_{f_j}(α)|` are at most
`(α + o(1)) e^{2K} E|f(G) − f_j(G)|`; apply §5.19 to `f_j` with `⌊αN⌋` patterns, then pass to `M_N`
patterns with the one-pattern bound of §5.7. Convergence in probability follows from
`Var p_N(f) ≤ 4 M_N sup|f|²/N²` (§1.3; OAI-I, (8.4)) and Chebyshev's inequality.

*Needs:* §1.3, §5.4, §5.7, §5.14, §5.19; Mathlib `ProbabilityTheory.meas_ge_le_variance_div_sq`.

Fu and Sohn prove a variational formula of the same kind by another route (FS, Theorem 1.1), for the
Ising and spherical perceptrons with independent random potentials `u_θ` that are `L`-Lipschitz with
`∫ |u_θ(0)| dν(θ) < ∞`, and `M/N → α`, with convergence in `L¹` (in `L²` and almost surely under
stronger hypotheses). The formula is written with a Parisi partial differential equation. The proof
combines Guerra's interpolation for the upper bound with an Aizenman–Sims–Starr scheme for the lower
bound, with joint identities and synchronization (FS, Section 6.3). For a deterministic Lipschitz
`f`, the hypothesis `(8.5)` of §5.21 holds. FS is an unrefereed preprint, and this roadmap does not
use it.

### 5.21 Integrable activations

Let `f` be Borel with `E|f(G)| + E e^{f(G)} < ∞` (OAI-I, (8.5)), and
`f_{J,K} = min(K, max(−J, f))`.

Prove `tendsto_pressure_of_integrable` (OAI-I, Theorem 8.3):

- `V_f = lim_{J→∞} lim_{K→∞} V_{f_{J,K}}` exists uniformly on `OverlapPath` (OAI-I, (8.6)), is
  continuous for the `L¹` distance, and on step paths equals the finite cascade value
  `E log Σ_γ v_γ E_ε exp f(y(γ) + √(1 − q_{k−1}) ε)` of §5.10. For `f` of linear growth it is the
  `V_f` of §5.4. `E f(G) ≤ V_f ≤ log E e^{f(G)}`.
- With this `V_f`, `P_f(α)` is finite with `α E f(G) ≤ P_f(α) ≤ α log E e^{f(G)}`, and for every
  `α ≥ 0` and `M_N/N → α`, `E p_N(f) → P_f(α)` and `p_N(f) → P_f(α)` in probability. (OAI-I has
  `M_N = ⌊αN⌋`; general `M_N` follows from the first item of §5.7.)

Prove `pressure_quartic_tendsto_top` (OAI-I, Remark 8.4): for `f(s) = s⁴` and `M_N ≥ 1`,
`p_N(f) → ∞` in probability.

Route (OAI-I, Section 8.2): let the base law `P` of one fresh pattern be the Gibbs law with that
pattern removed, or the cascade with its residual, and `t` the value of `f` at the fresh field; then
`E_P F(t) = E F(f(G))` for every nonnegative Borel `F` (OAI-I, (8.7)). With `t_J = max(t, −J)` and
`r = (−J − t)₊`, `0 ≤ log P(e^{t_J}) − log P(e^t) ≤ P(r)`, by Jensen's inequality under the
`e^{t_J}` tilt and the nonpositive covariance of a nondecreasing and a nonincreasing function of `t`
(OAI-I, (8.8)); and `0 ≤ log P(e^{t_J}) − log P(e^{min(t_J, K)}) ≤ e^J P((e^t − e^K)₊)` (OAI-I,
(8.9)). With `ε_{J,K} = E(−J − f(G))₊ + e^J E(e^{f(G)} − e^K)₊`, replacing one pattern at a time
gives `E|p_N(f) − p_N(f_{J,K})| ≤ (M_N/N) ε_{J,K}` (OAI-I, (8.10)), and the same for the cascade
gives `sup_q |V_f(q) − V_{f_{J,K}}(q)| ≤ ε_{J,K}` (OAI-I, (8.11)). Apply §5.20 to `f_{J,K}` and let
`N → ∞`, then `K → ∞`, then `J → ∞`; Markov's inequality gives convergence in probability. For
`s⁴`, the configuration with `σ_i` the sign of the `i`-th entry of the first pattern has
`μ_N`-weight `2^{−N}` and `S_1 = N^{−1/2} Σ_i |g_{1,i}| ≈ √(2N/π)`, and `f ≥ 0`; so
`p_N ≥ S_1⁴/N − log 2 → ∞`.

*Needs:* §§5.3–5.4, §5.7, §5.10, §5.20.

**Checks.**

- Linear activation: `(8.5)` holds, and the value `E log cosh(√H G)` of §5.6 agrees with the direct
  computation there.
- `f(s) = s⁴` violates `(8.5)`: `E e^{G⁴} = ∞`.

### 5.22 Random-sign patterns

Prove `tendsto_pressure_randomSigns` (OAI-I, Theorem 8.5): if the pattern entries are independent
uniform signs, `f` is bounded Borel and its set of discontinuity points is Lebesgue-null, then for
every `α ≥ 0` and `M_N/N → α`, `E p_N(f) → P_f(α)` and `p_N(f) → P_f(α)` in probability, with
`P_f(α)` the Gaussian value of §5.20. Along the way prove:

- Replacement: for `f` smooth with compact support, the expected pressures with sign and with
  Gaussian entries differ by at most `C_f (M_N/N) N^{−1/2}`.
- `(8.12)`: for bounded Borel `f` and `f̃` with `|f|, |f̃| ≤ K`,
  `|E p_N(f) − E p_N(f̃)| ≤ (M_N/N) e^{2K} E|f(X_N) − f̃(X_N)|` with sign entries, where
  `X_N = N^{−1/2} Σ_{i ≤ N} ε_i` for independent uniform signs `ε_i`.
- A bounded function that is continuous outside a null set of the limit law passes to the limit
  under weak convergence.

Prove `pressure_indicator_rat_randomSigns` (OAI-I, Remark 8.6): for `f = 1_ℚ` and
`M_N/N → α > 0`, with sign entries `p_N = M_N/N` when `N` is a perfect square and `p_N = 0` when
`N` is odd and not a square; with Gaussian entries `p_N = 0` almost surely, and `P_f(α) = 0`. So
the hypothesis on the discontinuities cannot be dropped.

Route: the replacement is the Lindeberg principle in the form of (Chatterjee 2006, Theorem 1.1):
replace one entry at a time; the first two moments of a sign and of `G` agree, and the third
derivative of `p_N` in one entry is at most `C_f N^{−5/2}`, since each derivative of a field brings
`σ_i/√N` and the pressure has the factor `1/N`; there are `M_N N` entries. `(8.12)` is the argument
for §1.3, item 6, cited in §5.7, where the fresh field now has the law of `X_N`. By the central
limit theorem `X_N → G` in law, so `E|f(X_N) − f_j(X_N)| → E|f(G) − f_j(G)|`. In probability:
replacing one pattern changes `log Z` by at most `2 sup|f|` for any law of the patterns, and the
Efron–Stein inequality gives the bound of §5.20. For `1_ℚ`: with signs every field is an integer
over `√N`; for odd `N` the integer is odd, hence nonzero, and `√N` is irrational unless `N` is a
square. With Gaussian entries the finitely many fields are irrational almost surely, and `f = 0`
almost everywhere gives `V_f = 0`.

*Needs:* §5.7, §5.20; Mathlib `taylor_mean_remainder_lagrange`,
`ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum`,
`MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto`; Tau Ceti
`TauCeti.Probability.efronStein`.

**Checks.**

- For even `N` that is not a square the fields can vanish: with `N = 2` and `ε = (1, −1)` the
  field is `0 ∈ ℚ`. So Remark 8.6 needs odd `N` for the value `0`.

### Examples

- Small load. Let `u` satisfy (H_D) of Layer 3 and `α K(D) < 1`, and let `(q, r)` solve
  `q = E tanh²(z√r)`, `r = α E(E_ξ u'(θ) e^{u(θ)}/E_ξ e^{u(θ)})²` (T, (2.68)). Talagrand's
  Theorem 2.4.2, in the form of §3.4, gives `lim_N E p_N(u) = 𝓕(α, r, q)`; with §5.6 and §5.20,
  `P_u(α) = α V_u(q) + S(q)`: the infimum is attained at the constant path `q`.
- The linear activation `f(s) = ts` (§5.6, §5.21): `P_f(α) = E log cosh(√(αt²) G)`, attained at the
  constant path `E tanh²(√(αt²) G)`.
- `f = 1_ℚ` (§5.22): the Gaussian value is `0`, while with sign patterns the limit points of
  `p_N` include `0` and `α`, so `p_N` does not converge when `α > 0`.

### Dependencies

This block collects the *Needs:* paragraphs of the layer.

§5.1 needs only Mathlib and Tau Ceti. §5.2 needs §5.1, with Mathlib. §5.3 needs §§5.1–5.2, with
Mathlib. §5.4 needs §§5.2–5.3, with Mathlib. §5.5 needs §§5.1–5.4. §5.6 needs §3.4, §5.2 and
§§5.4–5.5. §5.7 needs §1.1 and §1.3, with Mathlib and Tau Ceti. §5.8 needs
SherringtonKirkpatrickModel §3.2, §3.5, §5.1, §5.4, with Mathlib and Tau Ceti. §5.9 needs §5.8 and
SherringtonKirkpatrickModel §§4.3–4.5, §§5.5–5.6, with Mathlib. §5.10 needs §5.2, §5.9 and
SherringtonKirkpatrickModel §§4.2–4.4, with Mathlib. §5.11 needs §§5.3–5.4, §§5.8–5.10 and
SherringtonKirkpatrickModel §3.4, with Mathlib and Tau Ceti. §5.12 needs SherringtonKirkpatrickModel
§1.2, with Mathlib. §5.13 needs §1.1, §5.2, §5.7, §5.10 and SherringtonKirkpatrickModel §§1.1–1.3,
with Mathlib and Tau Ceti. §5.14 needs §5.4, §5.7, §5.8, §§5.11–5.13 and SherringtonKirkpatrickModel
§1.2, §3.4, with Mathlib. §5.15 needs §1.3 and SherringtonKirkpatrickModel §1.3, §§3.4–3.5,
§§6.3–6.4, with Mathlib. §5.16 needs §1.4, §§5.9–5.11 and §5.15, with Mathlib. §5.17 needs
§§5.15–5.16 and SherringtonKirkpatrickModel §1.3, with Mathlib. §5.18 needs §§5.3–5.5, §§5.9–5.11
and §§5.16–5.17. §5.19 needs §5.4 and §§5.15–5.18. §5.20 needs §1.3, §5.4, §5.7, §5.14 and §5.19,
with Mathlib. §5.21 needs §§5.3–5.4, §5.7, §5.10 and §5.20. §5.22 needs §5.7 and §5.20, with Mathlib
and Tau Ceti.

## Layer 6: the spherical perceptron at every load and every margin

This layer proves the variational formula for the pressure of the spherical perceptron at every
load: for every bounded Borel `f`, every `α ≥ 0` and every sequence `M_N` with `M_N/N → α`,

`lim_N E p_N(f) = P_f^sph(α) = inf_q (α V_f(q) + S(q))`, and `p_N(f) → P_f^sph(α)` in probability

(OAI-S, Theorem 1). Here `V_f` is the pattern functional of Layer 5, the same as for the Ising
perceptron, and `S` is the Crisanti–Sommers entropy of the sphere (§6.3). From the formula the layer
derives the exponential volume of the set of spherical solutions at every margin `κ ∈ ℝ` and the
capacity `α_c^S(κ)` at every margin (FS, Theorems 1.7 and 1.9). For `κ ≥ 0` these recover the
capacity of Layer 2 and Gardner's volume formula of Layer 4. For `κ < 0` the solution set is not
convex, and the replica-symmetric predictions fail: the capacity is of order `log|κ|/Φ(κ)` and not
Gardner's `κ²/(2Φ(κ))` (MZZ, Theorems 4.1–4.2), and at loads slightly above `2` the largest
achievable margin lies below Gardner's prediction by at least a constant times `(α − 2)³` (AL,
Theorem 1.4; AL, Corollary 1.6, gives the exact order `(α − 2)³` using AL, Part II). OAI-S, FS and
AL are unrefereed preprints; MZZ is refereed (see References).

The proof of the formula follows OAI-S, which is the spherical twin of OAI-I. Everything that does
not see the prior is taken from Layer 5: the pattern functional and its tail order, the cascades
and their marked recursions, the joint Ghirlanda–Guerra identities, synchronization, the fresh
pattern, the contact-point estimate, the enriched model of the upper bound, the good perturbation
parameters and the restoration of two patterns. What is new on the sphere is the entropy `S` and its
dual, the spherical linear-field formula (§§6.3–6.4), which replace the Ising entropy and the Ising
field functional; the cavity coordinates of the sphere (§6.1); and a tangential integration by
parts that identifies the field received by new coordinates (§6.7). The passage to hard constraints
follows FS, Section 8, but with bounded soft constraints, so that the bounded formula of §6.8
suffices, and with Šidák's inequality (§6.2).

Notation for the layer.

- `μ_N = sphereUniform N`, the uniform probability on the sphere of radius `√N` in
  `E_N = EuclideanSpace ℝ (Fin N)`; `S_k(x)`, `R(x, y) = ⟪x, y⟫/N`, `p_N(f)`, `solutions C g`,
  `g↾M` and `criticalNumber X C g` are those of Layer 1 §1.1, with the prior `μ_N` and
  `X = Metric.sphere 0 √N`. `⟨·⟩` is the Gibbs average and `E` the expectation in the patterns and
  all other randomness.
- Step paths, partitions `0 = ζ_0 < ⋯ < ζ_k = 1`, weights `w_i = ζ_{i+1} − ζ_i`, the cascade of a
  partition, `OverlapPath`, `stepRecursion` and `V_f(q) = patternFunctional f q` are those of
  Layer 5 (its Notation, §5.2 and §5.4). `Γ_{s,t}` is the Gaussian step of Layer 5 §5.1.
- `Ψ(x) = P(G ≥ x)` is the Gaussian tail of Layer 1; `φ` and `Φ` are the standard normal density
  and distribution function, so `Ψ(x) = Φ(−x)`. `m(κ) = gardnerFun κ = E(κ − G)₊²` and
  `gardnerCapacity κ = 1/m(κ)` are those of Layer 2 §2.2; `κ_RS(α)` is the unique solution of
  `α m(κ) = 1`.
- In this layer `S` is the spherical entropy of §6.3, not `isingEntropy` of Layer 5.
- `f_{β,κ}(s) = −β min((κ − s)₊, 1)` for `β ≥ 0` and `κ ∈ ℝ`: a bounded continuous soft
  constraint, equal to `0` on `[κ, ∞)`, which decreases to `log 1_{[κ,∞)}` as `β → ∞`.
- `V_N(g, κ) = μ_N(solutions (Set.Ici κ) g)` (as in §4.7) and
  `Ent_N(κ) = (1/N) log V_N(g, κ) ∈ [−∞, 0]`, with `log 0 = −∞`.

### 6.1 Spherical integration and Gaussian differentiation

Prove, for `N ≥ 1`:

1. `stdGaussian_polar`: if `X` has law `stdGaussian E_N`, then `‖X‖` and `X/‖X‖` are independent,
   `‖X‖` has the chi law with `N` degrees of freedom, and `√N X/‖X‖` has law `μ_N`. For `N ≥ 2`,
   `E‖X‖ = (N − 1) E‖X‖^{−1}`. (Layer 1 §1.1 gives the law of `√N X/‖X‖`.)
2. `hasPDF_inner_sphereUniform`: for `N ≥ 2` and a unit vector `e`, the law of `⟪x, e⟫/√N` under
   `μ_N` has the density `c_N (1 − t²)^{(N−3)/2}` on `(−1, 1)`, with
   `c_N = Γ(N/2)/(√π Γ((N − 1)/2))`, and `1/π ≤ c_N ≤ √N`. Hence `sphereUniform_cap_le`: for
   `N ≥ 3`, `0 < ρ ≤ 1` and `x_0` on the sphere, `μ_N{x : ‖x − x_0‖ ≤ ρ √N} ≤ √N ρ^{N−1}`.
   (FS, proof of Proposition 8.6, uses a bound of this kind with an unspecified constant.)
3. `sphereUniform_cavity` (the cavity coordinates; OAI-S, Section 7.1): let `L ≥ 1`, identify
   `E_{N+L}` with `E_N × ℝ^L` and write `x = (u, z)`. Under `μ_{N+L}`, `u ≠ 0` almost surely;
   `y = √N u/‖u‖` has law `μ_N` and is independent of `z`; `z` has the density proportional to
   `(1 − ‖z‖²/(N + L))₊^{(N−2)/2}` on `ℝ^L`; and `u = √((N + L)/N) ρ_z y` with
   `ρ_z = (1 − ‖z‖²/(N + L))^{1/2}`. For a pattern `(g', g'')` of `N + L` independent standard
   Gaussian entries, the field of `x` is `ρ_z N^{−1/2} ⟪g', y⟫ + ⟪g'', z⟫/√(N + L)`. Moreover
   `E‖z‖² = L`; as `N → ∞` with `L` fixed, the law of `z` converges in total variation to
   `N(0, I_L)`, so `P(L ≤ ‖z‖² ≤ L + 1) → p_L = P(χ²_L ∈ [L, L + 1])`; and `(log p_L)/L → 0`.
   (OAI-S states the independence and the limit; the density and the rest are proved here.)
4. `integral_tangential_sphereUniform` (OAI-S, Section 6.3): for `F` continuously differentiable on
   a neighbourhood of the sphere and `y ∈ E_N`,

   `∫ ⟪y − R(x, y) x, ∇F(x)⟫ dμ_N(x) = ((N − 1)/N) ∫ ⟪y, x⟫ F(x) dμ_N(x)`.

5. `hasDerivAt_integral_log_integral_exp_gaussian` (Gaussian differentiation; OAI-S, (4)): let
   `ρ` be a finite nonzero measure on a measurable space `X`, let `a_0 : X → ℝ^{n_0}` and
   `a_1 : X → ℝ^{n_1}` be bounded measurable, `ξ_0`, `ξ_1` independent standard Gaussian vectors,
   `G_j(x) = ⟪a_j(x), ξ_j⟫` with covariance `K_j(x, x') = ⟪a_j(x), a_j(x')⟫`, and
   `G_s = √(1 − s) G_0 + √s G_1`. Then `s ↦ E log ∫ e^{G_s} dρ` is continuous on `[0, 1]`,
   differentiable on `(0, 1)` with one-sided derivatives at the ends, and

   `d/ds E log ∫ e^{G_s} dρ = ½ E⟨(K_1 − K_0)(x¹, x¹) − (K_1 − K_0)(x¹, x²)⟩_s`,

   where `⟨·⟩_s` averages over replicas `x¹, x²` drawn from the probability with density
   proportional to `e^{G_s}` with respect to `ρ`. The same holds when `ρ` is random and independent
   of `ξ_0`, `ξ_1`, and `E |log ρ(X)| < ∞`.

Route: item 1 is Mathlib's polar decomposition of Lebesgue measure, under which the standard
Gaussian density factors into a radial part and the normalised surface measure; the ratio of chi
moments is `E‖X‖/E‖X‖^{−1} = 2Γ((N + 1)/2)/Γ((N − 1)/2) = N − 1`. For item 2, the density follows
from item 1 and the Beta law of `X_1²/‖X‖²`; the bounds on `c_N` are Gautschi's inequality
`Γ(s + ½)/Γ(s) ≤ √s` and monotonicity in `N`. The cap is `{t ≥ 1 − ρ²/2}`, on which
`1 − t² ≤ 2(1 − t) ≤ ρ²`, an interval of length `ρ²/2`. For item 3, write
`x = √(N + L) X/‖X‖` with `X = (X', X'')` standard Gaussian: `X'/‖X'‖` is independent of
`(‖X'‖, X'')`, and `‖z‖²/(N + L) = ‖X''‖²/(‖X'‖² + ‖X''‖²)` has the Beta law with parameters
`L/2` and `N/2`, which gives the density. `E‖z‖² = L` because `E x_i² = 1` for each coordinate.
The density converges pointwise to the Gaussian one, and Scheffé's lemma gives total variation;
`p_L ≥ c/√L` by the chi-square density near its mean. For item 4, apply Gaussian integration by
parts to the function `w ↦ F(√N w/‖w‖)`, homogeneous of degree `0`: its gradient at `w` is
`√N/‖w‖` times the tangential projection of `∇F`; then separate radius and direction by item 1 and
use the ratio of chi moments. For item 5, everything is a finite-dimensional Gaussian integral:
differentiate under the integral sign, apply Gaussian integration by parts in `ξ_0` and `ξ_1`, and
dominate every term by `C exp(C(‖ξ_0‖ + ‖ξ_1‖))` using the bounds on `a_j` and Jensen's inequality
`∫ e^{G} dρ ≥ ρ(X) exp(∫ G dρ/ρ(X))`.

*Needs:* §1.1; Tau Ceti `TauCeti.Probability.chiMeasure`,
`TauCeti.Probability.stdGaussian_map_norm`,
`TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`; Mathlib
`MeasureTheory.Measure.toSphere`,
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`,
`MeasureTheory.Measure.volumeIoiPow`, `ProbabilityTheory.stdGaussian`, `Real.Gamma`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**

- `N = 3`: `c_3 = 1/2`, so a coordinate is uniform on `[−1, 1]` (Archimedes) and the cap has
  measure exactly `ρ²/4`, below the bound `√3 ρ²`.
- Item 4 with `F(x) = ⟪y, x⟫`: the left side is `‖y‖² − ‖y‖²/N`, since `∫ ⟪y, x⟫² dμ_N = ‖y‖²`;
  the right side is `((N − 1)/N) ‖y‖²`.
- Item 3 with `N = 1`, `L = 1`: `x` is uniform on the circle of radius `√2`, the exponent is `−½`,
  and `z` has the arcsine density `∝ (2 − z²)^{−1/2}` on `(−√2, √2)`, with `E z² = 1`. With `N = 2`
  the exponent is `0` and `z` is uniform on the ball of radius `√(2 + L)`; for `L = 1` this is
  Archimedes' hat-box theorem, and `E z² = 3/3 = 1`.
- `p_1 = 0.160011`, `p_10 = 0.082975`, `p_100 = 0.027999`, of order `L^{−1/2}`.
- Item 5 with `ρ` a point mass: `E log e^{G_s} = 0` for every `s`, and the right side vanishes.

### 6.2 Šidák's inequality

Prove `sidak_inequality`: let `X` be a centred Gaussian vector in `ℝⁿ` with any covariance, possibly
singular, and `c_1, …, c_n ≥ 0`. Then

`P(|X_i| ≤ c_i for all i) ≥ Π_i P(|X_i| ≤ c_i)`

(Sid, Corollary 1, p. 628; used in FS, proof of Proposition 8.9).

Route: first for a nonsingular covariance. By induction on `n` it suffices to show
`P(|X_1| ≤ c_1, Y ∈ B) ≥ P(|X_1| ≤ c_1) P(Y ∈ B)` for `Y = (X_2, …, X_n)` and the symmetric convex
box `B`. Write `Y = a X_1 + W` with `W` Gaussian and independent of `X_1`, and
`h(t) = P(a t + W ∈ B)`. Then `h` is even, because `W` and `−W` have the same law and `B = −B`; and
`h` is log-concave, by Prékopa's theorem applied to `(t, w) ↦ 1_B(a t + w) p_W(w)`, with `p_W` the
density of `W`. An even log-concave function is nonincreasing on `[0, ∞)`. So `1{|X_1| ≤ c_1}` and
`h(X_1)` are both nonincreasing functions of `|X_1|`, and two such functions of one variable have
nonnegative covariance: `Cov(u(T), v(T)) = ½ E[(u(T) − u(T'))(v(T) − v(T'))] ≥ 0` for an independent
copy `T'`. For a singular covariance, first drop the coordinates with `Var X_i = 0`: then `X_i = 0`
almost surely, so their events hold surely on both sides. If some remaining coordinate has
`c_i = 0`, both sides are `0`. Otherwise every remaining `c_i` is positive and every remaining
`Var X_i` is positive; apply the result to `X + εZ` with `Z` standard Gaussian and let `ε → 0`,
using that each boundary `{|X_i| = c_i}` is null.

*Needs:* Tau Ceti `TauCeti.LogConcave`, `TauCeti.LogConcave.lintegral_prod_right`; Mathlib
`ProbabilityTheory.multivariateGaussian`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- `n = 2`, unit variances, correlation `½`, `c_1 = c_2 = 1`: the left side is `0.497972` and the
  right side is `0.682689² = 0.466065`.
- One-sided events fail: for `X_2 = −X_1` standard, `P(X_1 ≤ 0, X_2 ≤ 0) = P(X_1 = 0) = 0`, while
  `P(X_1 ≤ 0) P(X_2 ≤ 0) = 1/4`. Symmetry of the slabs is used in the evenness of `h`.
- Independent coordinates give equality.

### 6.3 The Crisanti–Sommers entropy

For `q ∈ OverlapPath` define `sphericalTail q t`, written `D_q(t)`, and `sphericalEntropy q`,
written `S(q)` (OAI-S, Theorem 1 and Section 2; FS, the spherical cost `A_S`; the name is after
CS):

`D_q(t) = 1 − t − ∫_0^1 (q(u) − t)₊ du`, `S(q) = ½ ∫_0^1 (1/D_q(t) − 1/(1 − t)) dt ∈ [0, ∞]`,

the integral being the Lebesgue integral of a nonnegative function, with `1/0 = ∞`. Equivalently
`D_q(t) = ∫_t^1 ϑ_q(s) ds`, where `ϑ_q(s) = Leb{u : q(u) ≤ s}` is the distribution function of the
law of `q(υ)`, `υ` uniform on `(0, 1)`. Write `A_q(r) = ∫_0^r D_q(t)^{−2} dt` for `0 ≤ r < 1`.

Prove:

1. `0 ≤ D_q(t) ≤ 1 − t`, with equality for `t ≥ ess sup q`; `S` depends only on `q` almost
   everywhere; `S(0) = 0`; `q ≤ q'` almost everywhere implies `S(q) ≤ S(q')`; and if `q = 1` on a
   set of positive measure, then `S(q) = ∞`.
2. `sphericalEntropy_step` (OAI-S, proof of Proposition 4): for a step path with `q_{k−1} < 1`, put
   `D_i = D_q(q_i)`. Then `D_{i−1} − D_i = ζ_i (q_i − q_{i−1})` for `1 ≤ i < k`,
   `D_{k−1} = 1 − q_{k−1}`, and

   `2 S(q) = q_0/D_0 + Σ_{1 ≤ i < k} (1/ζ_i) log(D_{i−1}/D_i) + log D_{k−1}`.

   The function `(q_0, …, q_{k−1}) ↦ S(q)` is differentiable on the open ordered set, with
   `∂S/∂q_i = (w_i/2) A_q(q_i)`. For the constant path `x ∈ [0, 1)`,
   `S(x) = ½ (x/(1 − x) + log(1 − x))` (FS, (132)).
3. If `q ≤ q̂ < 1` almost everywhere, then `S(q) = ½ (∫_0^{q̂} D_q(t)^{−1} dt + log(1 − q̂))`, the
   entropy of Tal06, (1.11) (OAI-S, Section 4).
4. `convexOn_sphericalEntropy`: `S` is convex on `OverlapPath` and lower semicontinuous for the
   distance of `L¹(0, 1)` (CM, Section 7.2, for convexity).
5. Approximation (OAI-S, Section 3, "Finite-step approximation"): for every `q`, the step paths
   `q^{(j)}` obtained by rounding `q` down to the dyadic grid of mesh `2^{−j}` on both axes and
   truncating at `1 − 2^{−j}` have top value below `1`, increase to `q` almost everywhere, and
   satisfy `S(q^{(j)}) ↑ S(q)`, including when `S(q) = ∞`.
6. `sphericalEntropy_ge` (FS, (135)): put `λ_q = ∫_0^1 (1 − q(u)) du`. If `S(q) < ∞`, then
   `λ_q > 0`, `2 S(q) ≥ 1/λ_q − 1 + log λ_q`, and `1/λ_q ≤ 4 (1 + S(q))`. The first inequality
   is an equality for constant paths.

Route: in item 1, `(q(u) − t)₊ ≤ (1 − t) 1{q(u) > t}`, and if `q = 1` on a set of measure `a > 0`,
then `D_q(t) ≤ (1 − a)(1 − t)`, so the integrand is at least `(a/(1 − a))/(1 − t)`, which is not
integrable. In item 2, `D_q` is affine with slope `−ζ_i` on `[q_{i−1}, q_i]`, constant on
`[0, q_0]`, and equal to `1 − t` above `q_{k−1}`; integrate `1/D_q` piece by piece. For item 4,
`q ↦ D_q(t)` is concave because `(q − t)₊` is convex in `q`, and `x ↦ 1/x` is convex and
nonincreasing on `(0, ∞]`; and `|D_q(t) − D_{q'}(t)| ≤ ‖q − q'‖₁`, so Fatou's lemma gives lower
semicontinuity. In item 5, `D_{q^{(j)}}` decreases to `D_q`, and monotone convergence applies. In
item 6, `D_q(t) = ∫_t^1 ϑ_q ≤ ∫_0^1 ϑ_q = λ_q` and `D_q(t) ≤ 1 − t`, so
`2S(q) ≥ ∫_0^{1−λ_q} (1/λ_q − 1/(1 − t)) dt = 1/λ_q − 1 + log λ_q`, the integrand being nonnegative
on `[1 − λ_q, 1]`; and `x ≤ 4 + 2(x − 1 − log x)` for every `x > 0`. If `λ_q = 0`, then `q = 1`
almost everywhere and item 1 gives `S(q) = ∞`.

*Needs:* §5.4, §5.9; Mathlib `MeasureTheory.lintegral_iSup`, `MeasureTheory.lintegral_liminf_le`.

**Checks.**

- `S(½) = ½(1 − log 2) = 0.153426`, and `(1 − x) S(x) → ½` as `x → 1`.
- At a constant path `dS/dx = ½ x/(1 − x)² = ½ A_x(x)`, since `D_x(t) = 1 − x` on `[0, x]`.
- Two levels, `w = (½, ½)`, `q = (0, ½)`: `D_1 = ½`, `D_0 = ¾`, and
  `2S = 2 log(3/2) + log(1/2) = 0.117783`. Here `λ_q = ¾` and `1/λ_q − 1 + log λ_q = 0.045651`.
- The term `−1/(1 − t)` is needed: without it the integral is infinite already at `q = 0`.

### 6.4 The spherical linear-field formula

For a partition with `k ≥ 1` intervals, a step field `h` with `0 ≤ h_0 ≤ ⋯ ≤ h_{k−1}` and `n ≥ 1`,
let `z(γ) ∈ E_n` have independent coordinates, each a hierarchical field of Layer 5 §5.10 with
levels `2h_0, …, 2h_{k−1}` on the cascade of the partition. Define `sphericalFieldPressure`
(OAI-S, Section 4):

`l_n(h) = (1/n) E log Σ_γ v_γ ∫ exp(⟪z(γ), x⟫ − n h_{k−1}) dμ_n(x)`.

Prove:

1. `l_n(h)` is finite and does not change when the partition is refined. For step fields `h` and
   `h'`, `|l_n(h) − l_n(h')| ≤ ∫_0^1 |h − h'|`; so `l_n` extends to the bounded nondecreasing
   `h : (0, 1) → [0, ∞)`, with the same bound.
2. `tendsto_sphericalFieldPressure` (OAI-S, Proposition 4, (6)): for a fixed partition, uniformly
   for `h` in compact sets,

   `l_n(h) → min {S(q) − Σ_i w_i h_i q_i : q step on the partition, 0 ≤ q_0 ≤ ⋯ ≤ q_{k−1} < 1}`.

   The minimum is attained, and every minimizer satisfies `2h_i = A_q(q_i)` for all `i` (OAI-S,
   (7)).
3. `sphericalFieldPressure_stationary` (OAI-S, Proposition 4, (8)): for `0 ≤ B < 1`,

   `sup_q |l_n(A_q ∘ q/2) − S(q) + ½ ∫_0^1 (A_q ∘ q) q| → 0`,

   the supremum being over the nondecreasing `q` with `0 ≤ q ≤ B` almost everywhere.

Route (OAI-S, proof of Proposition 4). Item 1: Gaussian differentiation (§6.1, item 5) along the
segment from `h` to `h'` gives the derivative `−E⟨R_{1,2} d_{γ¹∧γ²}⟩` in the direction `d = h' − h`,
and the common depth of two leaves has law `(w_i)` (SherringtonKirkpatrickModel §4.4).
Item 2, the minimum: extend the objective to `q_{k−1} ≤ 1`; it is lower semicontinuous, infinite at
`q_{k−1} = 1` by §6.3, item 1, and finite at `q = 0`, so it attains its minimum with `q_{k−1} < 1`.
The direction `d_i = h_i − A_q(q_i)/2` is admissible at a minimizer and the derivative along it is
`−Σ_i w_i d_i²`, so `d = 0`.

Item 2, the value at a stationary pair. Let `q` and `h` satisfy `2h_i = A_q(q_i)` with
`q_{k−1} < 1`. Replace the sphere by Gaussian weights: for `b > 0` put
`K_n(b) = Σ_γ v_γ ∫_{ℝⁿ} exp(⟪z(γ), x⟫ − b‖x‖²/2) dx/(2π)^{n/2}`. The cascade recursion of
Layer 5 §5.10 is explicit: with `b_{k−1} = b` and `b_{i−1} = b_i − 2ζ_i (h_i − h_{i−1})`, as long
as all `b_i > 0`,

`(1/n) E log K_n(b) = C(b) = −½ log b + Σ_{1 ≤ i < k} (1/(2ζ_i)) log(b_i/b_{i−1}) + h_0/b_0`.

At `b* = 1/D_{k−1}` stationarity gives `b_i = 1/D_i`, then `C(b*) = S(q)` by §6.3, item 2, and
`−2C'(b*) = 1`. The function `b ↦ (1/n) E log K_n(b)` is convex with derivative
`−½ E⟨‖x‖²/n⟩`, so under the canonical measure at `b*` the variable `‖x‖²/n` concentrates at `1`.
Polar coordinates (§6.1, item 1) write `K_n(b)` as an integral over `v = ‖x‖²/n` against
`ρ_{n,b}(dv) = ((n/2)^{n/2}/Γ(n/2)) v^{n/2−1} e^{−bnv/2} dv` of the spherical integrals at radius
`√(nv)`, and Stirling's formula gives
`(1/n) log ρ_{n,b}([1 − ε, 1 + ε]) = (1 − b)/2 + O(ε) + o(1)`. Since `‖z(γ)‖ = O(√n)`, the
spherical integrals at radius `√(nv)` and `√n` differ by a factor `e^{O(nε)}`. Hence
`l_n(h) → S(q) + (b* − 1)/2 − h_{k−1}`, and stationarity gives
`(b* − 1)/2 − h_{k−1} = −Σ_i w_i h_i q_i`. At a minimizer this is (6). For item 3, the same
computation is uniform over the step `q ≤ B` because `A_q(B) ≤ B/(1 − B)²` bounds the fields;
general `q` follow from item 1 and the approximation of §6.3, item 5.

*Needs:* §6.1, §6.3, §5.10; SherringtonKirkpatrickModel §§4.3–4.4; Mathlib
`ProbabilityTheory.gaussianReal`, `Real.Gamma`, `Stirling.stirlingSeq`, `ConvexOn.slope_mono`.

**Checks.**

- One level, `h_0 = H = 1`: stationarity `2H = q/(1 − q)²` gives `q = ½`, and the limit is
  `S(½) − ½ = ½ log ½ = −0.346574`. Directly, `‖z‖ ≈ √(2Hn)`, so
  `(1/n) log ∫ e^{⟪z, x⟫} dμ_n → sup_u (√(2H) u + ½ log(1 − u²))`, attained at `u = 1/√2`, with
  value `1 + ½ log ½`; subtracting `H = 1` gives the same number.
- One level, check of `(b* − 1)/2 − h_0 = −h_0 q`: with `D_0 = 1 − q` and `2h_0 = q/(1 − q)²`, both
  sides equal `−q²/(2(1 − q)²)`.
- `h = 0`: `l_n(0) = 0 = min_q S(q)`, attained at `q = 0`.

### 6.5 The control representation of the pattern value

Let `B` be a standard Brownian motion on a filtered probability space satisfying the usual
conditions. For a measurable nondecreasing `ϑ : [0, 1] → [0, 1]` let `𝒱_ϑ` be the progressively
measurable processes `v` with `E ∫_0^1 ϑ(t) v_t² dt < ∞`, and for bounded measurable `f` define
`controlValue f ϑ` (OAI-S, Theorem 1):

`sup_{v ∈ 𝒱_ϑ} E[f(B_1 + ∫_0^1 ϑ(t) v_t dt) − ½ ∫_0^1 ϑ(t) v_t² dt]`.

Let `q_ϑ` be the quantile path (Layer 5 §5.9) of the probability `μ_ϑ` on `[0, 1]` with
`μ_ϑ([0, t]) = ϑ(t+)` for `t < 1`, the remaining mass sitting at `1`. Prove
`controlValue_eq_patternFunctional`: for every bounded continuous `f`,
`controlValue f ϑ = V_f(q_ϑ)`, and for `f` with Lipschitz constant `L` the supremum may be
restricted to `|v| ≤ L` (OAI-S, Section 3 and Section 8). With this, the formula of §6.8 for
`f = βf₀` with `f₀` bounded continuous is the statement of OAI-S, Theorem 1, where the entropy is
written through `ϑ` (`D_q(t) = ∫_t^1 ϑ`).

Route (OAI-S, Section 3): first a step `ϑ` and `f` smooth with compact support. On the interval
`[q_{i−1}, q_i]`, where `ϑ = ζ_i`, put `U(t, x) = Γ_{q_i − t, ζ_i} U_i(x)` with the `U_i` of the
recursion of Layer 5 §5.2. The heat identity of Layer 5 §5.1 gives
`∂_t U + ½ ∂_xx U + (ϑ/2)(∂_x U)² = 0` with `U(1, ·) = f`, and the spatial derivatives of `U` are
bounded. For `X_t = B_t + ∫_0^t ϑ v`, Itô's formula on each interval and completion of the square
give `E[f(X_1) − ½ ∫ ϑ v²] = U_{−1}(0) − ½ E ∫ ϑ (v_t − ∂_x U(t, X_t))² dt`. So every control gives
at most `V_f(q_ϑ) = U_{−1}(0)`, and the feedback `v_t = ∂_x U(t, X_t)` attains it; its equation has
a bounded Lipschitz drift and a strong solution. For a Lipschitz `f`, clipping `v` to `[−L, L]`
changes the reward by at most `L ∫ ϑ |v − clip v|` and saves at least as much cost, so the control
value satisfies `|value(ϑ) − value(ϑ')| ≤ (3/2) L² ‖ϑ − ϑ'‖₁`; the recursion is continuous by Layer
5 §5.3, and `‖ϑ − ϑ'‖₁ = ‖q_ϑ − q_{ϑ'}‖₁`; step `ϑ` are dense. For bounded continuous `f`, take
smooth compactly supported `f_j → f` uniformly on compact sets with `|f_j|, |f| ≤ K`. Controls with
cost `½ E ∫ ϑ v²` above `2K` do worse than `v = 0`. On the other controls,
`(∫ ϑ v)² ≤ (∫ ϑ)(∫ ϑ v²)` and `∫ ϑ ≤ 1` give `E(∫ ϑ v)² ≤ 4K`, so `E X_1² ≤ 2 + 2 · 4K = 2 + 8K`,
and the control values converge uniformly in `ϑ`; the recursion values converge by Layer 5 §5.3.

*Needs:* §§5.1–5.4, §5.9; StochasticCalculus §1.1, §3.3, §5.1, §9.1; Mathlib
`ProbabilityTheory.IsBrownianReal`.

**Checks.**

- `ϑ = 1` (all overlap at `0`, `q_ϑ = 0`): the value is `log E e^{f(G)} = V_f(0)`, the
  Boué–Dupuis formula (BD).
- `ϑ = 0` (`q_ϑ = 1`): controls have no effect, and the value is `E f(G) = V_f(1)`.
- Linear `f(s) = ts`, outside the bounded class: the pointwise optimal control is `v = t`, with
  value `(t²/2) ∫_0^1 ϑ = (t²/2)(1 − ∫_0^1 q_ϑ)`, the value of Layer 5 §5.2 for linear `f`.

### 6.6 The upper bound

Prove `limsup_meanPressure_sphere_le` (OAI-S, Section 5): for bounded measurable `f`, `α ≥ 0` and
`M_N/N → α`, `limsup_N E p_N(f) ≤ α V_f(q) + S(q)` for every `q ∈ OverlapPath`, so
`limsup_N E p_N(f) ≤ P_f^sph(α)` (the infimum is defined in §6.8).

First prove that Layer 5 §5.11 (fresh Gaussian fields through array limits) and §5.12 (overlap
identities at a contact point) hold with the countable configuration sets replaced by the product
of the leaves of a cascade and the sphere of radius `√N`, with reference measure `v_γ ⊗ μ_N`, when
every Gaussian field involved is a finite linear combination of Gaussian variables as in §6.1,
item 5. The pattern fields, the fields `⟪z(γ), x⟫` of §6.4 and the perturbation fields `Y_j` of
Layer 5 §5.13 (Gaussian tensors contracted with `x`) are of this kind.

Route: the argument of Layer 5 §§5.13–5.14 (OAI-S, Section 5, after Mourrat), with three changes.
(a) In the enriched model of §5.13 the Ising field term is replaced by `⟪z(γ), x⟫ − N h_{k−1}`, the
field of §6.4 (levels `2h_i`), and the reference measure is `μ_N ⊗ v`. The derivative of
`F_N = −E P_N` in a nonnegative nondecreasing direction `d` of `h` is `E⟨R_{1,2} d_{γ¹∧γ²}⟩`
(OAI-S, (10)), by §6.1, item 5. The functional to minimize is that of §5.14 with
`−Σ_i w_i q_i h_i` in place of `−½ Σ_i w_i q_i h_i` (OAI-S, (12)). (b) At `t = 0` the model is the
field model of §6.4, whose limit (§6.4, item 2) is at least `Σ_i w_i q_i h_i − S(q)` up to `o(1)`,
so the functional is at least `−o(1)` there. (c) The field cap: §6.4, item 2, at the trial `q + η`
with `q_{k−1} + η < 1` gives `F_N ≥ Σ_i w_i (q_i + η) h_i − S(q + η) − α sup|f| − o(1)`, which
excludes the face `h_{k−1} = H` for `H` large. The rest of §5.14 is unchanged: concentration
`E|P_N − E P_N|² ≤ C/N` (OAI-S, (9)); a contact minimum and the identities of §5.12;
synchronization of `(R, T)` (§5.8); the tail inequality `∫_s^1 p ≥ ∫_s^1 q`; the order of the
tails (§5.3), which gives `V_f(p) ≤ V_f(q)`; and the fresh pattern (§5.11), which turns the time
derivative into `−V_f(p) + V_f(q) + δ ≥ δ`, a contradiction. Step trials with `q_{k−1} < 1`
suffice by §6.3, item 5, and Layer 5 §5.4.

*Needs:* §6.1, §§6.3–6.4, §1.3, §§5.3–5.4, §§5.7–5.14; SherringtonKirkpatrickModel §3.4.

**Checks.**

- `f = c`: `E p_N(f) = (M_N/N) c → αc`, and the right side at `q = 0` is `αc`.
- `α = 0` (`M_N = o(N)`): `|p_N(f)| ≤ (M_N/N) sup|f| → 0 = S(0)`.

### 6.7 The bulk covariances and the spherical overlap equation

Fix `f` smooth with compact support, `α > 0` and `M_N = ⌊αN⌋`, and add to the energy the
perturbation `s_N Σ_{p ≥ 1} 2^{−p} v_p Y_p(x)` of Layer 5 §5.15 (`s_N = N^{3/8}`, `v ∈ [1, 2]^ℕ`,
`Y_p` of covariance `R^p`; OAI-S, (15)), now on the sphere. The *full system* has all `M_N`
patterns; the *omitted system* omits the last two. Let `B_N(x, x')` and `C_N(x)` be as in Layer 5
§5.16 (OAI-S, (16)).

Prove:

1. Good parameters (OAI-S, Section 6.1): the statement `exists_goodParameters` of Layer 5 §5.15
   holds on the sphere.
2. `sphericalBulkLimit` (OAI-S, Proposition 5): the statement `restored_covariance` of Layer 5
   §5.16 holds on the sphere: for `v(N)` good, along any subsequence on which the omitted overlap
   array and the full arrays `(R_{l,j}, B_N(x^l, x^j), C_N(x^l))` converge in law, with `μ` the
   off-diagonal two-replica law of the omitted limit and `q` its quantile path, the full and omitted
   limiting overlap arrays have the same law, and there are constants `a_d`, `c` and a
   nondecreasing `a ≥ 0` such that almost surely

   `B_{l,j} = a(R_{l,j})` for `l ≠ j`, `B_{l,l} = a_d`, `C_l = c`, `0 ≤ a ≤ a_d ≤ α sup|f'|²`,

   and `c + a_d = ∫ r a(r) μ(dr)`.
3. `sphericalBulkLimit_eq_A`: moreover `a(r) = A_q(r)` for `μ`-almost every `r`, and the support of
   `μ` lies in `[0, B*]` with `B* = α sup|f'|²/(1 + α sup|f'|²) < 1` (OAI-S, (18)).

Route. Items 1 and 2: the proofs of Layer 5 §§5.15–5.16 use the prior only through bounded spins
(`R_{l,l} = 1`), the pattern integration by parts of Layer 1 §1.4 (which holds for any prior with
exponential moments) and the model-free tools of Layer 5 §§5.8–5.11; on the sphere the Gaussian
integrations by parts are those of §6.1, item 5. Item 3 is new. The tangential integration by parts
of §6.1, item 4, in the variable `x¹` with `y = x²` and the test `G(R_{1,2})`, followed by Gaussian
integration by parts in the patterns, gives in the limit, for `μ`-almost every `r` (OAI-S, (20)),

`r = a(r)(1 − r²) − 2 E[a(R_{1,3})(R_{2,3} − r R_{1,3}) | R_{1,2} = r]`;

the perturbation contributes `O(s_N²/N) = o(1)`. By the Ghirlanda–Guerra identities and
ultrametricity, `R_{1,3}` and `R_{2,3}` given `R_{1,2} = r` have the law `(μ + δ_r)/2`, with
`R_{2,3} = R_{1,3}` when `R_{1,3} < r` and `R_{2,3} = r` when `R_{1,3} > r`. This turns the
identity into (OAI-S, (21))

`a(r) D_q(r) = U(r) = r (1 + ∫ (1 − s) a(s) μ(ds)) − ∫ (r − s)₊ a(s) μ(ds)`.

Since `U(1) = 1` and `D_q(1) = 0`, the support of `μ` stays below `1`. In the sense of measures,
`D_q'' = −μ` and `U'' = −a μ`, so `d(U' D_q − U D_q') = (U − a D_q) μ = 0`, atoms included. Above
the support `D_q(r) = 1 − r` and `U` is affine with `U(1) = 1`, so `U' D_q − U D_q' = 1`, and
`(U/D_q)' = D_q^{−2}` with `U(0) = 0` gives `a = U/D_q = A_q`. Finally `A_q(r) ≥ r/(1 − r)` and
`a ≤ α sup|f'|²` give the support bound.

*Needs:* §6.1, §1.4, §§5.8–5.11, §§5.15–5.16; SherringtonKirkpatrickModel §3.5, §5.4.

**Checks.**

- `μ = δ_q`: then `D_q(q) = 1 − q` and `U(q) = q + q(1 − q) a`, and (21) reads
  `a (1 − q)² = q`, that is `a = q/(1 − q)² = A_q(q)`.
- Linear `f(s) = ts`, outside the class: `B_N = t² M_N/N → α t²`, so `a = α t²`, and the
  replica-symmetric `q` solves `q/(1 − q)² = α t²`, the stationarity of §6.4 with `2h = α t²`.
- At `μ = δ_q`, `q/(1 − q)² ≤ α sup|f'|²` implies `q/(1 − q) ≤ α sup|f'|²`, that is `q ≤ B*`.

### 6.8 The cavity lower bound and the variational formula

Define `sphericalParisiValue f α`, written `P_f^sph(α)`, the infimum of `α V_f(q) + S(q)` over
`OverlapPath`, for bounded Borel `f` and `α ≥ 0`.

Prove:

1. `α E f(G) ≤ P_f^sph(α) ≤ α log E e^{f(G)}`; `P_c^sph(α) = α c` for a constant `c`;
   `α ↦ P_f^sph(α)` is concave; `|P_f^sph(α) − P_g^sph(α)| ≤ α e^{2K} E|f(G) − g(G)|` for
   `|f|, |g| ≤ K`; and `P_f^sph(α)` is also the infimum over the step paths with `q_{k−1} < 1`.
2. `liminf_meanPressure_sphere_ge` (OAI-S, Section 7): for `f` smooth with compact support, `α > 0`
   and `M_N = ⌊αN⌋`, `liminf_N E p_N(f) ≥ P_f^sph(α)`.
3. `tendsto_meanPressure_sphere` and `tendsto_pressure_sphere` (OAI-S, Theorem 1): for every
   bounded Borel `f`, `α ≥ 0` and `M_N/N → α`, `E p_N(f) → P_f^sph(α)` and
   `p_N(f) → P_f^sph(α)` in probability. (OAI-S assumes `f = βf₀` with `f₀` bounded continuous,
   `α, β > 0` and `M_N = ⌊αN⌋`; bounded Borel `f` and general `M_N` are proved here, as in Layer 5
   §5.20. FS, Theorem 1.1, proves the formula for Lipschitz random potentials.)

Route. Item 1: the bounds take `q = 0` and use `S ≥ 0` and `V_f ≥ E f(G)` (Layer 5 §5.4);
concavity holds because an infimum of affine functions is concave; the dependence on `f` is
Layer 5 §5.3 (OAI-I, (8.2)); step paths suffice by §6.3, item 5, and the continuity of Layer 5
§5.4.

Item 2 (OAI-S, Sections 7.1–7.3; the spherical counterpart of Layer 5 §§5.17–5.19): compare the
perturbed models in dimensions `N + L` and `N` at the same `v`. In cavity coordinates (§6.1,
item 3), restrict to the shell `L ≤ ‖z‖² ≤ L + 1` and expand `f(ρ_z b + ⟪y, z⟫/√(N + L))` to
second order (OAI-S, (22)). The quadratic term `Q` is dropped by Jensen's inequality at cost
`o(1)`, and replacing `‖z‖² C_N/2` by `L C_N/2` costs a constant `C_0`. This bounds the increment
below by `log ν_{N,L}(shell) − C_0 − o(1)` plus the expected log Gibbs average of
`e^{L C_N/2 + Σ_{new} f(b_a)} ∫ e^{⟪z, Y(x)⟫} dσ_L(z)` with `Y(x) = N^{−1/2} Σ_a f'(b_a(x)) y_a`
(OAI-S, (23)). The spherical factor is capped at `Λ` and uncapped at cost
`e^{2C_L + 2L α sup|f'|²}/Λ`. By §6.7, Layer 5 §§5.9–5.11, the limit is
`L(c + a_d)/2 + l_L(h) + d V_f(q)` with `h = A_q ∘ q/2` and `d = M_{N+L} − M_N` (OAI-S, (24)).
Since `(c + a_d)/2 = ∫ q h` and the support of `μ` lies below `B*`, §6.4, item 3, bounds this below
by `L(S(q) + α V_f(q) − ε_L) − sup|f|` with `ε_L → 0` (OAI-S, (25)). Average over `v`, telescope
over the residues modulo `L` as in Layer 5 §5.19, use `(log p_L)/L → 0` (§6.1, item 3) and let
`L → ∞`.

Item 3: §6.6 and item 2. Pass from smooth compactly supported `f` to bounded Borel `f`, and from
`⌊αN⌋` to `M_N` patterns, exactly as in the route of Layer 5 §5.20, with Layer 1 §1.3 (continuity
of the mean pressure in `f` and the variance bound, both valid on the sphere) and Layer 5 §5.7.

*Needs:* §6.1, §6.4, §§6.6–6.7, §1.3, §§5.3–5.4, §5.7, §§5.9–5.11, §§5.19–5.20.

**Checks.**

- Linear `f(s) = ts`, outside the bounded class: `Σ_k t S_k(x) = ⟪z, x⟫` with
  `z = t N^{−1/2} Σ_k g_k`, of covariance `(t² M_N/N) I`, so by §6.4
  `E p_N → h + min_q (S(q) − h q)` with `2h = α t²`. By Layer 5 §5.2,
  `α V_f(q) = h(1 − ∫ q)`, and `inf_q (α V_f(q) + S(q))` is the same number. At `α t² = 2` both
  equal `1 + ½ log ½ = 0.653426`.
- `f = c`: both sides are `αc`.
- Without the `−1/(1 − t)` in `S`, the formula would give `+∞`.

### 6.9 Hard constraints: the volume of the solution set at every margin

Define

- `hardPatternValue κ q`, written `V^hard_κ(q)`, the decreasing limit of `V_{f_{β,κ}}(q)` as
  `β → ∞`, in `[−∞, 0]`;
- `hardSphericalValue α κ`, written `P_∞(α, κ)`, the infimum of `S(q) + α V^hard_κ(q)` over the
  `q ∈ OverlapPath` with `S(q) < ∞`, in `[−∞, 0]` (FS, before Theorem 1.7, with `C = [κ, ∞)`).
  The convention `0 · (−∞) = 0` is used at `α = 0`, since `V^hard_κ(q)` can be `−∞` on a path
  with `S(q) < ∞` whose top value is `1`; FS set `P_∞(0, κ) = 0` in the same way.

Prove:

1. For a step path with `q_{k−1} < 1`, `V^hard_κ(q)` is finite and equals the recursion started at
   level `k − 1` from `U_{k−1}(x) = log Ψ((κ − x)/√(1 − q_{k−1}))`, followed by
   `U_{i−1} = Γ_{q_i − q_{i−1}, ζ_i} U_i` for `i = k − 1, …, 0` (AL, (1.5)). For a constant path
   `x ∈ [0, 1)`, `V^hard_κ(x) = E log Ψ((κ − √x G)/√(1 − x))` (FS, (133)). Always
   `V^hard_κ(q) ≤ V^hard_κ(0) = log Ψ(κ)`, and `V^hard_κ(q)` is nonincreasing in `κ`.
2. `tendsto_hardSphericalValue` (FS, (16)): `P^sph_{f_{β,κ}}(α) ↓ P_∞(α, κ)` as `β → ∞`.
   `P_∞(α, κ)` is also the infimum over the step paths with `q_{k−1} < 1`; it is nonincreasing in
   `α` and in `κ`, `P_∞(0, κ) = 0`, and `P_∞(α, κ) ≤ α log Ψ(κ)`.
3. `tendsto_log_sphereVolume` (FS, Theorem 1.7, (17)): let `α > 0` and `M_N/N → α`. If
   `P_∞(α, κ) > −∞`, then `Ent_N(κ) → P_∞(α, κ)` in probability. If `P_∞(α, κ) = −∞`, then
   `P(Ent_N(κ) > −A) → 0` for every `A`.

Route. Item 1: `Γ_{s,t}` is monotone and commutes with decreasing limits (monotone convergence for
the exponential moments when `t > 0`, and for the negative parts when `t = 0`); the last step of the
recursion, of weight `ζ_k = 1` and variance `1 − q_{k−1}`, maps the indicator to the Gaussian
probability. Finiteness follows from `U_{k−1}(x) ≥ −C(1 + x²)`, with `y = (κ − x)/√(1 − q_{k−1})`:
for `y ≤ 1` use `Ψ(y) ≥ Ψ(1)`, and for `y ≥ 1` use the Mills lower bound
`Ψ(y) ≥ y φ(y)/(1 + y²) ≥ φ(y)/(2y)`. The bound by `log Ψ(κ)` is the tail order of Layer 5 §5.3.
Item 2: two infima commute; for step paths the hard value is upper semicontinuous in `L¹` as a
decreasing limit of continuous functions, and §6.3, item 5, approximates with `S(q^{(j)}) ↑ S(q)`.

Item 3 follows FS, Section 8.4.2, with the bounded potentials `f_{β,κ}` in place of FS's
`−β (κ − s)₊`. Upper bound: `1{s ≥ κ} ≤ e^{f_{β,κ}(s)}`, so `Ent_N(κ) ≤ p_N(f_{β,κ})`, which
converges to `P^sph_{f_{β,κ}}(α)` by §6.8; then let `β → ∞`. Lower bound when `P_∞ > −∞`: replace
the soft constraints by hard ones one pattern at a time (soft–hard hybrids `Z_n`). For one fresh
pattern and a probability `ν` on the sphere with `sup_{x_0} ν{‖x − x_0‖ ≤ ρ√N} ≤ e^{−ζN}`, FS's
single-constraint claim ((124)–(125)) bounds the expected loss
`log(∫ e^{f_β(S(x))} dν/ν{S ≥ κ}) ∧ b N` by `ω(β) + A N e^{−cN}` with `ω(β) → 0`. Its proof
samples `K ≈ e^w/4` points from `ν`, which are pairwise `ρ√N`-separated with high probability,
uses Sudakov's minoration and Gaussian concentration for the maximum of the field over them, and
uses only `0 ≤ e^{f_β} ≤ 1`, `e^{f_β} = 1` on `[κ, ∞)` and `E[e^{f_β(G)} 1{G < κ}] → 0`. The
spread hypothesis holds for the hybrid measures whose density with respect to `μ_N` is at most
`e^{c_1 N}`, by §6.1, item 2. Telescope with logarithms floored at `−c_1 N` (FS, (129)) and use
Markov's inequality; the hypothesis `P(p_N(f_{β,κ}) < −c_0) → 0` of FS, (122), holds for
`c_0 > −P_∞` by §6.8, since `P^sph_{f_{β,κ}} ≥ P_∞`. When `P_∞ = −∞`, choose `β` with
`P^sph_{f_{β,κ}}(α) < −A − 1` and use the upper bound.

*Needs:* §6.1, §6.3, §6.8, §1.1, §§5.1–5.4; Tau Ceti `Matrix.PosSemidef.sudakov_minoration`,
`TauCeti.Probability.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_stdGaussian`,
`TauCeti.Probability.mul_gaussianPDFReal_le_one_add_sq_mul_one_sub_cdf`; Mathlib
`MeasureTheory.lintegral_iSup`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- The path `q = 0` gives `P_∞(α, κ) ≤ α log Ψ(κ) = lim (1/N) log E V_N(g, κ)`, the first-moment
  value of Layer 1 §1.2: `−α log 2 = −0.693147 α` at `κ = 0` (`GD(α, 0, 0)` of Layer 4 §4.7) and
  `−0.172754 α` at `κ = −1`.
- `f_{β,κ}` is bounded and continuous, so §6.8 applies; FS's `−β(κ − s)₊` is unbounded below and
  needs FS, Theorem 1.1, instead. Both decrease to `log 1_{[κ,∞)}`, and item 1 shows that they
  give the same hard values on step paths.
- `κ → −∞`: `log Ψ(κ) → 0`, consistent with the whole sphere being feasible at margin `−∞`.

### 6.10 The capacity at every margin

Define `sphericalCapacity κ`, written `α_c^S(κ)`, the supremum of the `α ≥ 0` with
`P_∞(α, κ) > −∞` (FS, before Theorem 1.9).

Prove:

1. (FS, Lemma 8.7) The set of `α` with `P_∞(α, κ) > −∞` is an interval containing `0`. As
   `x → 1`, `(1 − x) S(x) → ½` and `(1 − x) V^hard_κ(x) → −m(κ)/2` along constant paths; hence
   `α_c^S(κ) ≤ 1/m(κ) = gardnerCapacity κ`.
2. `hardPatternValue_shift` (FS, (136)): for a step path with `q_{k−1} < 1`, `λ_q = ∫_0^1 (1 − q)`,
   `δ ≥ 0` and `ε > 0`, `−V^hard_{κ+δ}(q) ≤ −(1 + ε) V^hard_κ(q) + (1 + 1/ε) δ²/(2λ_q)`.
3. `hardSphericalValue_eq_bot_of_gt` (FS, Proposition 8.8): if `α > α_c^S(κ)`, there is `δ > 0`
   with `P_∞(α, κ − δ) = −∞`.
4. `logVolume_ge_of_feasible` (FS, Proposition 8.9): let `M_N/N → α ∈ (0, ∞)`, `κ ∈ ℝ` and
   `δ > 0`. There is `C` such that `P(V_N(g, κ) > 0 and Ent_N(κ − δ) < −C) → 0`.
5. `tendsto_prob_feasible_sphere` (FS, Theorem 1.9): let `κ ∈ ℝ`, `α > 0` with `α ≠ α_c^S(κ)`,
   and `M_N/N → α`. Then `P(V_N(g, κ) > 0) → 1` if `α < α_c^S(κ)` and `→ 0` if `α > α_c^S(κ)`.
   When the patterns of all sizes are the first rows of one array of law `patternSeqLaw N`,
   `criticalNumber X (Set.Ici κ) g` is finite almost surely and, divided by `N`, converges to
   `α_c^S(κ)` in probability (FS, (23)).
6. `sphericalCapacity_eq_gardnerCapacity`: `α_c^S(κ) = 1/m(κ)` for `κ ≥ 0`;
   `2 ≤ α_c^S(κ) ≤ 1/m(κ)` for `κ < 0`; and `α_c^S` is nonincreasing. (Proved here.)
7. `hardSphericalValue_eq_gardnerFormula`: for `κ ≥ 0` and `0 < α < 1/m(κ)`,
   `P_∞(α, κ) = GD(α, κ)`, the Gardner formula of Layer 4 §4.7; that is, the infimum over all
   paths equals the infimum over constant paths. (Proved here.)

Route. Item 1: FS's proof; the limits follow from §6.3, item 2, item 1 of §6.9, and dominated
convergence with the Mills bounds; downward closure holds because `V^hard ≤ 0`.

Item 2 (proved here without stochastic calculus; FS prove it from the control representation). By
the Donsker–Varadhan formula, each step `Γ_{s,t}` with `t > 0` is a supremum over laws `Q` of the
increment of `E_Q[·] − (1/t) KL(Q | N(0, s))`, so for bounded `f`, `V_f(q)` is the supremum, over
adapted laws of the walk `(Z_0, …, Z_k)` whose root increment is `N(0, q_0)`, of
`E f(Z_k) − Σ_{1 ≤ i ≤ k} (1/ζ_i) K_i`, where `K_i` is the mean conditional relative entropy of the
`i`-th increment (variance `s_i = q_i − q_{i−1}`, `q_k = 1`). Shift the `i`-th increment by the
constant `c_i = ζ_i s_i δ/λ_q`; then `Σ_i c_i = δ` because `Σ_i ζ_i s_i = λ_q`, and
`f_{β,κ+δ}(Z_k + δ) = f_{β,κ}(Z_k)`. The extra cost of increment `i` is
`(1/ζ_i)(c_i b_i/s_i + c_i²/(2s_i))`, with `b_i` its mean under `Q`, which totals
`(δ/λ_q) Σ_i b_i + δ²/(2λ_q)`. Since `K_i ≥ b_i²/(2 s_i)`, Cauchy–Schwarz and Young's inequality
give `(δ/λ_q) |Σ_i b_i| ≤ ε Σ_i K_i/ζ_i + δ²/(2ελ_q)`. With `f ≤ 0`, `E_Q f ≥ (1 + ε) E_Q f`, and
taking the supremum gives the bound for `f_{β,κ}`; let `β → ∞`.

Item 3 (FS): choose `α_c^S(κ) < α_0 < α` and `δ` with `α_0((1 + δ)/α + 2δ(1 + δ)) < 1`. If
`P_∞(α, κ − δ) ≥ −C_0`, then `−V^hard_{κ−δ} ≤ (S + C_0)/α` on step paths with top below `1`;
item 2 from `κ − δ` to `κ` with `ε = δ` and §6.3, item 6, give
`−V^hard_κ ≤ ((1 + δ)/α + 2δ(1 + δ)) S + C_δ`, so `S + α_0 V^hard_κ` is bounded below and
`P_∞(α_0, κ) > −∞`, against the choice of `α_0`.

Item 4 (FS): with probability tending to `1`, `M_N ≤ ᾱN` and every `‖g_k‖ ≤ 2√N`; the rest is
deterministic. Let `W` be `N(0, I_N/N)`. By §6.2, `P(max_k |⟪g_k, W⟫| ≤ L) ≥ P(|G| ≤ L/2)^{M_N}`,
and `P(‖W‖ > 2) ≤ e^{−c_0 N}`; fix `L` with `κ_L = −ᾱ log P(|G| ≤ L/2) < c_0/2`. For a feasible
unit vector `s` and `r = min(¼, δ/(2(L + 2|κ| + 1)))`, the point `Y = s + rW` satisfies
`⟪g_k, Y/‖Y‖⟫ ≥ κ − δ` on that event, which has probability at least `½ e^{−κ_L N}`. The cone `A`
of solutions at margin `κ − δ` has `N(0, r² I/N)(A) = V_N(g, κ − δ)` by isotropy, and with
`E_P[(dQ_s/dP)²] = e^{N/r²}` for `P = N(0, r² I/N)` and `Q_s = N(s, r² I/N)`, Cauchy–Schwarz
gives `V_N(g, κ − δ) ≥ e^{−N/r²} Q_s(A)² ≥ ¼ e^{−N(r^{−2} + 2κ_L)}`.

Item 5 (FS): below `α_c^S(κ)`, `P_∞` is finite and §6.9, item 3, gives `Ent_N(κ) > −∞` with
probability tending to `1`. Above, item 3 gives `δ` with `P_∞(α, κ − δ) = −∞`; §6.9, item 3, at
`κ − δ` and item 4 give `P(V_N(g, κ) > 0) → 0`. For finiteness of the critical number at fixed
`N`, cover the unit sphere by finitely many caps; an infinite i.i.d. sequence of rows almost surely
contains, for each cap, a row violating the margin on the whole cap. Monotonicity in the number of
rows gives the convergence in probability.

Item 6: if `κ ≥ 0` and `α < 1/m(κ)`, choose `κ' > κ` with `α < 1/m(κ')`; Layer 2 §2.2 gives
feasibility at `κ' > 0` with probability tending to `1`, item 4 gives `Ent_N(κ) ≥ −C` with
probability tending to `1`, and §6.9, item 3, forces `P_∞(α, κ) > −∞`. If `κ < 0` and `α < 2`,
solutions at margin `0` exist with probability tending to `1` (Layer 2 §2.1) and the same argument
at `κ' = 0` applies. Item 7: Layer 4 §4.7 gives the limit `GD(α, κ)` of the mean of the truncated
log-volume `sphericalFreeEntropy`, `max(Ent_N(κ), −A)` for `A` large; §6.9, item 3, and item 6 give
`Ent_N(κ) → P_∞(α, κ) > −∞` in probability; for `A` large the two limits agree.

*Needs:* §6.2, §6.3, §6.9, §1.1, §2.1, §2.2, §4.7, §5.2; Tau Ceti
`TauCeti.ofReal_integral_sub_log_integral_exp_le_klDiv`,
`TauCeti.Probability.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_stdGaussian`; Mathlib
`InformationTheory.klDiv`, `MeasureTheory.Measure.tilted`, `ProbabilityTheory.multivariateGaussian`.

**Checks.**

- `α_c^S(0) = 2`, `α_c^S(0.5) = 0.961205` and `α_c^S(1) = 0.519572` (Layer 2 §2.2). At `κ = −1`,
  item 6 gives `2 ≤ α_c^S(−1) ≤ 13.273200`, and at `κ = −2` it gives `2 ≤ α_c^S(−2) ≤ 173.348`.
- At `κ = 0.3`, `m(κ)/2 = 0.39397`, and `−(1 − x) V^hard_κ(x)` equals `0.4867`, `0.4088` and
  `0.3961` at `x = 0.9`, `0.99`, `0.999`.
- In item 2 the quadratic cost totals
  `Σ_i (1/ζ_i) c_i²/(2 s_i) = Σ_i ζ_i s_i δ²/(2λ_q²) = δ²/(2λ_q)`; for a constant path `x` this is
  `δ²/(2(1 − x))`, the cost of moving the mean of `N(0, 1 − x)` by `δ`.
- In item 4, `⟪g_k, W⟫` has variance `‖g_k‖²/N ≤ 4`, which is why the factor is `P(|G| ≤ L/2)`.

### 6.11 Negative margins: the bounds of Montanari, Zhong and Zhou

For `κ < 0` define (MZZ, Section 4):

- `mzzConstant κ`, written `c*(κ)`, the unique positive solution `c` of
  `c (1 − Φ(κ + c)) = φ(κ + c)` (MZZ, Definition 1; existence and uniqueness, Lemma 1(a));
- for `α > 0` and `q ∈ (−1, 1)`,
  `Θ_α(q) = −log E_q[exp(−c*(G_1 + G_2)) 1{G_1 ≥ κ, G_2 ≥ κ}] − (1/(2α)) log(1 − q²)`, where
  `(G_1, G_2)` are standard Gaussians with correlation `q` (MZZ, (14), where it is called `Ψ`);
- `mzzLower κ`, written `δ_lb(κ)`, the supremum of the `α > 0` for which `Θ_α` has a unique
  minimizer at `q = 0` and `Θ_α''(0) > 0` (MZZ, (15));
- `ψ_κ(t) = E exp(−t (κ − G)₊²)` for `t ≥ 0`, and `mzzUpper κ`, written `δ_ub(κ)`, the infimum of
  the `α > 0` for which some `c > 0` satisfies, for every `t > 0`,
  `1/(√(c² + 4) + c) + (1/c) log((√(c² + 4) + c)/2) < 1/(4t) − (α/c) log ψ_κ(ct)` (MZZ,
  (17)–(18)).

Prove, for `κ < 0` and `M_N/N → α`:

1. `tendsto_feasible_of_lt_mzzLower` (MZZ, Theorem 4.1): if `α < δ_lb(κ)`, then
   `P(V_N(g, κ) > 0) → 1`. Moreover `δ_lb(κ) Φ(κ)/log|κ| → 1` as `κ → −∞`.
2. `tendsto_infeasible_of_gt_mzzUpper` (MZZ, Theorem 4.2): if `α > δ_ub(κ)`, then
   `P(V_N(g, κ) > 0) → 0`. Moreover `δ_ub(κ) Φ(κ)/log|κ| → 1` as `κ → −∞`.
3. Consequences: `δ_lb(κ) ≤ α_c^S(κ) ≤ δ_ub(κ)` and `α_c^S(κ) Φ(κ)/log|κ| → 1` as `κ → −∞`.
   Since `1/m(κ) = (1 + o(1)) κ²/(2Φ(κ))` (MZZ, (13)), there is `κ_1 < 0` such that
   `α_c^S(κ) < 1/m(κ)` for every `κ < κ_1`: Gardner's capacity formula is false at very negative
   margins. Without §6.10 the refereed statement is: for `κ < κ_1` and `δ_ub(κ) < α < 1/m(κ)`, no
   spherical solution exists with probability tending to `1`, although `α` is below Gardner's
   prediction.

Route. Item 1 (MZZ, Section 7.1 and Appendix A.1): the second moment method for the weighted volume
`Z = ∫ Π_k e^{−c* S_k(x)} 1{S_k(x) ≥ κ} dμ_N(x)` (MZZ, (50)). `E Z²` is an integral over the overlap
`q` of two independent uniform points, whose density is `c_N (1 − q²)^{(N−3)/2}` (§6.1, item 2).
With `M = αN` patterns the integrand is
`exp(N(½ log(1 − q²) + α log E_q[·]) + o(N)) = exp(−Nα Θ_α(q) + o(N))`, while
`(E Z)² = (E_0[·])^M = exp(−Nα Θ_α(0))`, so `E Z²/(E Z)²` has exponential rate `−α(Θ_α(q) − Θ_α(0))`
at overlap `q`. So when `q = 0` is the unique nondegenerate minimizer, Laplace's method gives
`liminf (E Z)²/E Z² > 0`, and the Paley–Zygmund inequality bounds `P(Z > 0)` below. MZZ then upgrade
this to probability tending to `1` by a Gaussian concentration argument. (Within this roadmap the
upgrade also follows from §6.10, items 4–5, at the cost of an arbitrarily small loss in the margin.)
The asymptotics come from explicit Gaussian estimates (MZZ, Lemma 1 and Appendix A.1). Item 2 (MZZ,
Section 7.2 and Appendix A.2; the first part is St2, Theorem 4, there with a numerical comparison):
feasibility is `ξ ≤ 0` for `ξ = min_{‖u‖=1} max_{λ ≥ 0, ‖λ‖=1} N^{−1/2} ⟪λ, κ1 − g u⟫`. Gordon's
comparison in the form of Layer 2 §2.2 for nondecreasing functions of the min–max gives
`E e^{−c(ξ + z/√N)} ≤ E e^{−c ξ^lin}` with `ξ^lin = N^{−1/2}(‖(κ1 − h)₊‖ − ‖g'‖)` on the event
`min_k h_k ≤ κ`, `h` and `g'` independent standard Gaussian vectors (MZZ, (53)–(55)); Markov's
inequality `P(ξ ≤ 0) ≤ E e^{−cξ}` and the independence of `h` and `g'` reduce the bound to `ψ_κ` and
a chi integral, optimized over `c`. Item 3: items 1–2 and §6.10, item 5; the asymptotics of `m` are
the Mills ratio expansion.

*Needs:* §6.1, §6.10, §1.1, §2.2; Tau Ceti
`TauCeti.Probability.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_stdGaussian`,
`TauCeti.Probability.one_sub_cdf_gaussianReal_lt_gaussianPDFReal_div`; Mathlib
`ProbabilityTheory.gaussianReal`.

**Checks.**

- `c*(κ)` is exactly the value that makes `q = 0` a critical point of `Θ_α`: the derivative at
  `q = 0` of `E_q[F(G_1) F(G_2)]` is `(E[G F(G)])²` (Mehler), and for `F(x) = e^{−cx} 1{x ≥ κ}`,
  `E[G F(G)] = e^{c²/2}(φ(κ + c) − c(1 − Φ(κ + c)))`, which vanishes exactly at `c = c*(κ)`.
- At `κ = −3`: `log|κ|/Φ(κ) = 813.85`, while Gardner's `1/m(−3) = 4915.57` and
  `κ²/(2Φ(κ)) = 3333.59`. The ratio of Gardner's prediction to the true order is about
  `κ²/(2 log|κ|)`, which tends to `∞`.

### 6.12 The critical margin at fixed load

For `M ≥ 1` define `maxMargin g`, written `κ_N`, the maximum over the sphere of radius `√N` of
`min_{k < M} S_k(x)`, attained by compactness; and, for `α > 0`, `criticalMargin α`, written
`κ_c(α)`, the supremum of the `κ ∈ ℝ` with `P_∞(α, κ) > −∞` (AL, (1.6), after El Alaoui and
Sellke as cited there).

Prove:

1. For `κ' < κ`, `{κ_N ≥ κ} ⊆ {V_N(g, κ') > 0} ⊆ {κ_N ≥ κ'}`.
2. `−∞ < κ_c(α) ≤ κ_RS(α)`; `P_∞(α, ·)` is finite on `(−∞, κ_c(α))` and `−∞` on `(κ_c(α), ∞)`
   (AL, Theorem 1.3(ii)–(iii)). AL, Theorem 1.3(iii), also gives `P_∞(α, κ_c(α)) = −∞`, and
   concavity and continuity of `P_∞(α, ·)` on `(−∞, κ_c(α))`. This item leaves out the value at
   the point `κ_c(α)` and these regularity properties; no target of this layer uses them.
3. `tendsto_maxMargin`: `κ_N → κ_c(α)` in probability, for every `α > 0` and `M_N/N → α` (AL,
   Theorem 1.2(ii), for `α > 2`; proved here for every `α > 0`).
4. `κ_c(α) = κ_RS(α) > 0` for `0 < α < 2` (proved here; AL, Theorem 1.2, covers only
   `α > 2`), and `κ_c(α) < 0` for `α > 2` (AL, Theorems 1.2 and 1.3(ii)).
5. `criticalMargin_le_sub_cube` (AL, Theorem 1.4): there are numerical constants `ε_0 > 0` and
   `c > 0` such that `κ_c(2 + ε) ≤ κ_RS(2 + ε) − c ε³` for `0 < ε < ε_0`. With item 3, for
   `α = 2 + ε`, `P(κ_N ≥ κ_RS(α) − c ε³/2) → 0` (AL, Corollary 1.5): just above load `2`,
   Gardner's formula for the largest margin is false.
6. `hardSphericalValue_eq_rs_of_le` (AL, Theorem 1.3(v)): for every `α > 0` there is
   `κ_0(α) < κ_c(α)` such that `P_∞(α, κ) = inf_{0 ≤ x < 1}(S(x) + α V^hard_κ(x))` for
   `κ ≤ κ_0(α)`; for `α ≤ 1` this holds for every `κ < κ_c(α)`.

Route. Item 1: `x ↦ min_k S_k(x)` is continuous; if `κ_N ≥ κ > κ'`, the point attaining the
maximum has a neighbourhood on the sphere where all fields exceed `κ'`. Item 2: the upper bound is
§6.10, item 1, since `α m(κ) > 1` for `κ > κ_RS(α)`. For the lower bound choose `κ` with
`δ_lb(κ) > α` (§6.11, item 1); then feasibility at `κ` with probability tending to `1` and §6.10,
item 4, give `P_∞(α, κ − δ) > −∞` through §6.9, item 3. Monotonicity in `κ` (§6.9, item 2) gives the
rest. Item 3: for `θ < κ_c(α)`, `P_∞(α, θ) > −∞`, and §6.9, item 3, gives `V_N(g, θ) > 0` with
probability tending to `1`. For `θ > θ'' > κ_c(α)`, `P_∞(α, θ'') = −∞`, so
`P(Ent_N(θ'') ≥ −C) → 0` for every `C`, and §6.10, item 4, with `δ = θ − θ''` gives
`P(V_N(g, θ) > 0) → 0`. Item 1 converts both into statements about `κ_N`. Item 4: for `α < 2`,
`α m(0) = α/2 < 1`, so `κ_RS(α) > 0`. For `0 ≤ κ < κ_RS(α)`, `α m(κ) < 1`, so
`α < 1/m(κ) = α_c^S(κ)` by §6.10, item 6; since the loads with `P_∞(·, κ) > −∞` form an
interval containing `0` (§6.10, item 1), `P_∞(α, κ) > −∞`. Hence `κ_c(α) ≥ κ_RS(α)`, and item 2
gives equality. For `α > 2 = α_c^S(0)`, §6.10, item 3, gives `δ > 0` with `P_∞(α, −δ) = −∞`,
so `κ_c(α) ≤ −δ < 0`.

Item 5 (AL, Chapter 7). In our notation, for `0 < τ ≤ ½` (AL's `ℓ`) and small `δ > 0` put
`Q = 1 − δ`, `p = Q(1 − τ)` and `a = δ/(Qτ)`, and let `q` be the step path with the value `p` on
`[0, a)` and `Q` on `[a, 1)`. With `𝓔(z) = log E exp(−(z + G)₋²/2)`,
`Y_τ(k) = (√(1 − τ) G − k)/√τ` and `J_τ(k) = ατ E 𝓔(Y_τ(k)) + (1 − τ)/4 + (τ log 2)/2`
(AL, (7.4)–(7.5)), the bound
`log Ψ(t) ≤ −t₊²/2`, monotonicity and homogeneity of the Gaussian steps, and §6.3, item 3, give
`S(q) + α V^hard_κ(q) ≤ (Q/δ) J_τ(κ/√Q) + ½ log δ` (AL, Lemma 7.2). So `J_τ(k) < 0` implies
`κ_c(α) ≤ k`. AL, Lemma 7.3, gives
`|J_τ(k) − (1 − α m(k))/4 + (τ d/2)(α Φ(k) − 1)| ≤ C_J τ^{3/2}` for `0 < α ≤ 3`, `|k| ≤ 1`, with
`d = log 2 − ½ > 0`, and AL, Lemma 7.1, gives `α Φ(κ_RS) − 1 ≥ c_Φ ε` with
`c_Φ = m_1(−½)/(4φ(0))`, `m_1(k) = E(k − G)₊`. Take `τ = t ε²` with `t = (d c_Φ/(4 C_J))²` and
`k = κ_RS − c ε³` with `c = t d c_Φ/8`; then `J_τ(k) ≤ −t d c_Φ ε³/8 < 0` for `ε` small.

Item 6 is AL, Theorem 1.3(v), proved there as Corollary 6.9 from an exact value identity (AL,
Lemma 6.2) and a slope bound (AL, Lemma 6.4); this layer takes AL's route.

*Needs:* §6.3, §§6.9–6.11, §2.2.

**Checks.**

- `κ_RS(2 + ε) = −(√(2π)/8) ε + O(ε²)` (AL, (7.3)): at `ε = 0.01`, `κ_RS = −0.0031238` against
  `−0.0031333`. Also `κ_RS(3) = −0.243697` and `κ_RS(4) = −0.405234`.
- `τ → 0` in `J_τ`: `J_0(k) = (1 − α m(k))/4`, which is negative exactly when `k > κ_RS(α)`; the
  replica-symmetric bound `κ_c ≤ κ_RS` is the case `τ = 0`.
- `α = 1`: `κ_RS(1)` solves `m(κ) = 1`, and `κ_c(1) = κ_RS(1) > 0` by item 4.

### Examples

- At load `α = 1.5` and margin `0`, `Ent_N(0) → GD(1.5) = −1.589208`, the Gardner–Derrida value of
  Layer 4 §4.7, and this is also `P_∞(1.5, 0)` (§6.10, item 7). At load `2.5` the volume at margin
  `0` is `0` with probability tending to `1`, the largest margin converges to `κ_c(2.5) < 0`, and
  the solution sets at margins `κ < κ_c(2.5)` have the exponential volume `P_∞(2.5, κ)`.

### Dependencies

This block collects the *Needs:* paragraphs of the layer.

§6.1 needs §1.1, with Mathlib and Tau Ceti. §6.2 needs only Mathlib and Tau Ceti. §6.3 needs §5.4
and §5.9, with Mathlib. §6.4 needs §6.1, §6.3, §5.10 and SherringtonKirkpatrickModel §§4.3–4.4, with
Mathlib. §6.5 needs §§5.1–5.4, §5.9 and StochasticCalculus §1.1, §3.3, §5.1, §9.1, with Mathlib.
§6.6 needs §6.1, §§6.3–6.4, §1.3, §§5.3–5.4, §§5.7–5.14 and SherringtonKirkpatrickModel §3.4. §6.7
needs §6.1, §1.4, §§5.8–5.11, §§5.15–5.16 and SherringtonKirkpatrickModel §3.5, §5.4. §6.8 needs
§6.1, §6.4, §§6.6–6.7, §1.3, §§5.3–5.4, §5.7, §§5.9–5.11 and §§5.19–5.20. §6.9 needs §6.1, §6.3,
§6.8, §1.1 and §§5.1–5.4, with Mathlib and Tau Ceti. §6.10 needs §6.2, §6.3, §6.9, §1.1, §2.1, §2.2,
§4.7 and §5.2, with Mathlib and Tau Ceti. §6.11 needs §6.1, §6.10, §1.1 and §2.2, with Mathlib and
Tau Ceti. §6.12 needs §6.3, §§6.9–6.11 and §2.2.

## Layer 7: the capacity of the Ising perceptron, thresholds and bounds

This layer is about the largest number of random constraints that a point of the cube
`{−1, 1}^N` can satisfy simultaneously. Talagrand posed the problem of computing it, with the
exponential rate of the number of solutions below it, as Research Problem 2.1.1 (T, Section 2.1).
The layer proves the facts about the capacity that need no conjecture: the "add one constraint"
estimate, which says that a large set of configurations rarely loses almost all of its mass when
one Gaussian constraint is added (Tal99; NS Theorems 1.2–1.5); the concentration of the
truncated logarithm of the number of solutions and the existence of a sharp threshold sequence
(NS Theorems 1.7 and 1.9); universality of that sequence with respect to the disorder (NS
Theorem 1.11); the unconditional bound `M_N/N ≤ (1 + log 2)/2 ≈ 0.8466` with high
probability, which follows from the spherical Gardner formula of Layer 4 by a rotation argument
(Altschuler–Tikhomirov); and the variational description of the entropy and of the capacity
obtained by hardening the soft potentials of Layer 5 (FS Theorems 1.7–1.8). Positivity of the
variational capacity uses the Gardner formula at small density, which rests on approximate
message passing, and is therefore proved in Layer 8 (§8.9).

A different proof of the sharp threshold for Bernoulli disorder, by Hatami's pseudo-junta theorem
from Boolean analysis, is due to Xu (X, Theorem 1.1). This layer follows NS instead: NS uses only
Gaussian comparison (Sudakov's minoration and the Borell–TIS inequality), a weak multivariate
central limit theorem and Lindeberg replacement, and it covers every subgaussian disorder.

Throughout the layer, `N ≥ 1`, configurations are `x : Fin N → Bool` with spins
`σ_i = spin x i` (Tau Ceti `TauCeti.spin`), and the field of a pattern `g_k : Fin N → ℝ` is
`S_k(x) = N^{−1/2} Σ_i g_{k,i} σ_i`. A *constraint set* is a measurable `C ⊆ ℝ`; pattern `k` is
satisfied at `x` when `S_k(x) ∈ C`. The half-space constraint of margin `κ` is `C = [κ, ∞)`.
Counts of solutions are cardinalities, never values of a potential equal to `−∞`.

### 7.1 Solution sets and the capacity

- The solution sets `isingSolutions C g↾M` and the Ising critical number
  `M_N(C) = criticalNumber (Set.range spinVec) C g` are those of §1.1, for an infinite sequence
  of rows `g : ℕ → Fin N → ℝ`. With `C = [κ, ∞)` the critical number is the capacity `M_N(κ)` of
  DS and H. §1.1 proves that it is at least `M` exactly when the solution set at `M` is nonempty.
- For i.i.d. rows whose fields `S_k(x)` have law `ρ` for each fixed `x`, and `π = ρ(C) < 1`:
  `P(M_N(C) ≥ m) ≤ 2^N π^m` for every `m` (`measure_le_criticalNumber_le`), so the
  capacity is finite almost surely (`criticalNumber_lt_top_ae`) (FS, Section 8.5.1, proof of (22)).
- Translation between loads: for `α > 0`, `P(M_N ≥ αN)` equals the probability that
  `isingSolutions C g↾⌈αN⌉` is nonempty. Write `p_N(a) = P(isingSolutions C g↾⌊aN⌋ ≠ ∅)`,
  which is nonincreasing in `a`. If `M_N/N → α`, then for every `ε > 0` and all large `N`,
  both `M_N` and `⌊αN⌋` lie between `⌊(α − ε)N⌋` and `⌊(α + ε)N⌋`, so by monotonicity in `M`
  both probabilities lie between `p_N(α + ε)` and `p_N(α − ε)`. Hence the sequences `M_N` and
  `⌊αN⌋` give the same limit `L` of `P(isingSolutions C g↾M_N ≠ ∅)` whenever
  `lim_{ε↓0} liminf_N p_N(α + ε) = lim_{ε↓0} limsup_N p_N(α − ε) = L`
  (`tendsto_solutionSet_nonempty_of_load`). This lets the layer state results with
  `M_N/N → α` even where a source uses `⌊αN⌋`.

*Needs:* §1.1, §1.2; Tau Ceti `TauCeti.spin`; Mathlib `ProbabilityTheory.iIndepFun`.

**Checks.**

- `N = 1`, `C = [0, ∞)`, Gaussian rows: `isingSolutions C g↾M` is nonempty exactly when the `M`
  numbers `g_{k,1}`, `k < M`, all have the same sign, so its probability is `2^{1−M}` for
  `M ≥ 1`, and `P(M_1 ≥ m) = 2^{1−m}`; the bound `2^N π^m` with `π = 1/2` gives `2^{1−m}`, so it
  is attained here.
- Negative control: with `C = ℝ` every configuration solves every constraint, `π = 1` and the
  capacity is `⊤`; the hypothesis `π < 1` is needed for finiteness.

### 7.2 Adding one Gaussian constraint to a spread-out measure

The basic estimate is a statement about one Gaussian vector `g ∈ ℝ^N` and a probability measure `ν`
on the sphere `{y ∈ ℝ^N : ‖y‖ = √N}`, which contains the cube. Write
`X_g(y) = N^{−1/2} ⟨g, y⟩` and `p_ν(g) = ν{y : X_g(y) ∈ C}`.

- **Single-constraint estimate** (`measure_constraintMass_le_exp`): let `C` be measurable with
  `[θ, ∞) ⊆ C` for some real `θ`, and let `ρ, ζ > 0`. There are constants `b, c, A, w₀ > 0` and
  `N₀`, depending only on `(ρ, ζ, θ)`, such that for `N ≥ N₀` and every `ν` with
  `sup_{y₀} ν{y : ‖y − y₀‖ ≤ ρ√N} ≤ e^{−ζN}` (the *spread condition*), and every
  `w ∈ [w₀, bN]`, `P_g(p_ν(g) ≤ e^{−w}) ≤ A e^{−cw} + A e^{−cN}` (FS, Proposition 8.6, the
  single-constraint claim, (123)–(124)). The same holds conditionally when `ν` is random,
  independent of `g`, and satisfies the spread condition almost surely.
  Route (the source's proof): draw `K = ⌊e^w/4⌋` independent samples `y^1, …, y^K` from `ν`. By
  the spread condition and a union bound, some pair is within `ρ√N` with probability at most
  `K² e^{−ζN}`. For a pairwise separated sample, the centred Gaussian vector `(X_g(y^i))_i` has
  unit variances and increments at least `ρ²`, so Sudakov's minoration gives
  `E max_i X_g(y^i) ≥ ρ √(log K)/156`, and the lower-tail Borell–TIS inequality gives
  `P(max_i X_g(y^i) < θ) ≤ e^{−cw}` once `w ≥ w₀`. On the event `p_ν(g) ≤ e^{−w}` all samples
  miss `C` with conditional probability `(1 − p_ν(g))^K ≥ 3/4`, and a point outside `C` lies below
  `θ`. Comparing the two estimates of the probability that all samples miss `C` gives the claim.
- **Large sets of the cube** (`add_one_constraint_halfSpace_gaussian`): for `δ > 0` small and
  `κ ∈ ℝ` there is `C_δ`, depending only on `κ` and `δ`, such that for every `S ⊆ {−1, 1}^N`
  with `|S| ≥ e^{δN}`, `P(|{x ∈ S : S_g(x) ≥ κ}| < e^{−w} |S|) ≤ exp(−w/C_δ)` for
  `C_δ ≤ w ≤ N/C_δ` (NS, Theorem 1.2; Tal99, Proposition 2.3, for Bernoulli disorder).
  Route: apply the single-constraint estimate to the uniform law on `S`. A ball of radius `ρ√N`
  contains at most `exp(N h(ρ²/4) + o(N))` points of the cube, with `h` the binary entropy
  (FS, Section 8.4.2, the cube case of the spread estimate), so the spread condition holds with
  `ζ = δ/2` once `h(ρ²/4) < δ/2`; the term `A e^{−cN}` is absorbed because `w ≤ N/C_δ`.

*Needs:* §7.1; Tau Ceti `Matrix.PosSemidef.sudakov_minoration`,
`TauCeti.Probability.hasSubgaussianMGF_sup'_sub_integral_multivariateGaussian`,
`TauCeti.Probability.borell_tis_finite`; Mathlib `ProbabilityTheory.HasSubgaussianMGF.neg`,
`ProbabilityTheory.multivariateGaussian`.

**Checks.**

- `S = {x}` a single configuration fails the hypothesis `|S| ≥ e^{δN}`, and the conclusion fails:
  `P(no point of S survives) = P(S_g(x) < κ) = Φ(κ)`, which does not decay in `w`.
- For `S` the whole cube and `κ = 0`, the surviving fraction is `≥ 1/2` for every `g`, because
  `S_g(−x) = −S_g(x)`; the event in the estimate is empty once `e^{−w} ≤ 1/2`.

### 7.3 Lindeberg replacement for low-dimensional projections

- **Lindeberg replacement for projections** (`abs_integral_comp_sum_sub_le_lindeberg`): for
  `Σ ∈ {−1, 1}^{p×N}`, `F : ℝ^p → ℝ` bounded with derivatives up to order three bounded by
  `C_F`, `g` standard Gaussian and `ξ` with i.i.d. coordinates of mean `0`, variance `1` and
  finite third moment, `|E F(Σξ/√N) − E F(Σg/√N)| ≤ p C_F (E|ξ_1|³ + E|g_1|³)/N^{1/2}` (NS,
  Lemma 4.2); its extension to bounded continuous `F` (Lemma 4.3, a limit statement) and to
  products of bounded piecewise continuous functions of the coordinates (Corollary 4.4).

*Needs:* RandomMatrices §2.5.

**Checks.**

- Lemma 4.2 with `p = 1`, `Σ = (1, …, 1)` and `F` smooth with bounded derivatives is the classical
  Lindeberg bound `O(N^{−1/2})` for the central limit theorem of `Σ_i ξ_i/√N`.
- The finite third moment cannot be dropped from the Lindeberg bound as stated: the right side
  is infinite otherwise.

### 7.4 Adding one constraint under subgaussian disorder

The disorder in this section is a random vector `ξ ∈ ℝ^N` with i.i.d. coordinates of mean `0`,
variance `1`, and `E e^{λξ_i} ≤ e^{λ²v/2}` for all real `λ` (NS, Assumption 1.1, where the
variance proxy `v` is written `ν`), so `v ≥ 1`.
This includes Gaussian and Bernoulli (`±1`) disorder.

- **Concentration of a maximum** (`concentration_sup_linear_subgaussian`): for `S ⊆ {−1, 1}^N`
  and `f(ξ) = max_{σ ∈ S} ⟨ξ, σ⟩/√N`,
  `P(|f(ξ) − E f(ξ)| ≥ u) ≤ exp(−min{u²N/(4A²), N^{1/2}u/(2A)})` with `A` depending only on
  `v` (NS, Lemma 2.8). Route: the Doob martingale of `f` along the coordinates has increments that
  are `N^{−1/2}`-Lipschitz functions of one subgaussian coordinate, hence conditionally
  subgaussian; then the Azuma–Hoeffding inequality.
- **Block separation** (`exists_separated_on_blocks`): NS, Definition 3.1 (`ε`-separation on a
  block `I` of size `K`: `|⟨σ_I, τ_I⟩|/K ≤ 1 − ε`) and Proposition 3.2: if `|S| ≥ e^{8Nδ}`,
  `ψ₂(8ε) ≤ δ` (NS, Definition 2.4), `γ ≤ δ/(2 log 2)` and `C₁/γ ≤ L ≤ Nδ/C₁`, then for the
  partition of `[N]` into `L` consecutive blocks of size `K = N/L` there are `J⋆ ⊆ [L]` of size
  `Lγ` and `Ω ⊆ S` with `|Ω| ≥ e^{Nδ/L}` whose distinct elements are `ε`-separated on every block
  of `J⋆`. (NS writes `|J⋆| = Nγ`, which is impossible when `Nγ > L` since `J⋆ ⊆ [L]`; the
  proof of NS, Proposition 3.8, uses `Lγ`.)
- **Half-space, general disorder** (`add_one_constraint_halfSpace_subgaussian`): NS, Theorem 1.3:
  the conclusion of `add_one_constraint_halfSpace_gaussian` holds for `ξ` in place of `g`, for
  `C_δ ≤ w ≤ N^{1/2}/C_δ`, with `C_δ` depending only on `κ`, `v` and `δ`. Route: NS, Section 3.2,
  Propositions 3.7 and 3.8: on a separated family, the block sums over the final `Lγ` blocks are
  compared with Gaussian ones by the bounded-dimensional central limit estimate of §7.3
  (NS, Corollary 4.4), and the Gaussian estimates of §7.2 are applied to the comparison.
- **Intervals** (`add_one_constraint_interval_gaussian`, `add_one_constraint_interval_subgaussian`):
  for `−∞ < a < b < ∞`, NS, Theorem 1.4 (Gaussian, `C_δ ≤ w ≤ N^{1/2}/C_δ`) and Theorem 1.5
  (Assumption 1.1, `C_δ ≤ w ≤ N^{1/3}/C_δ`), with the event `S_ξ(x) ∈ [a, b]` in place of
  `S_ξ(x) ≥ κ` and `C_δ` depending on `a, b, δ` (and `v`). Route: NS, Section 3.3, Lemmas 3.9–3.10
  and Proposition 3.11: the walk `M_k(σ) = N^{−1/2} Σ_{j ≤ k} ⟨ξ_{I_j}, σ_{I_j}⟩` is steered into
  `[a, b]` over the last blocks by repeated half-space estimates.

*Needs:* §7.2, §7.3; RandomMatrices §2.1; Mathlib
`ProbabilityTheory.measure_sum_ge_le_of_hasCondSubgaussianMGF`,
`ProbabilityTheory.HasSubgaussianMGF`.

**Checks.**

- For Bernoulli disorder `ξ_i = ±1`, `E e^{λξ_i} = cosh λ ≤ e^{λ²/2}`, so `v = 1` is allowed.
- Negative control for the separation notion: the set `{σ : σ_i = 1 for i ≤ N(1 − 8δ/log 2)}`
  of NS (after Definition 3.1) has `|S| ≥ e^{8Nδ}` but no two of its elements are separated on a
  block contained in the frozen coordinates, which is why `J⋆` can only be a small fraction of the
  blocks.

### 7.5 Concentration and the sharp threshold sequence

NS state these results for an abstract model `Z_M = Σ_x Π_{k<M} Θ_k(x)`, where the `Θ_k` are
random functions on the cube with values in `[0, 1]`, adapted to a filtration `(𝔉_k)` (NS, (1.4)).

- `perceptronAddOneConstraint`: NS, Assumption 1.6 (for every small `δ > 0`, on the event
  `Z_M ≥ e^{Nδ}`, `P(Z_{M+1}/Z_M ≤ e^{−w} | 𝔉_M) ≤ f_δ(w)` for `C_δ ≤ w ≤ w_max`, with
  `∫_{C_δ}^{w_max} 2w f_δ(w) dw ≤ C_{δ,2}`), and the stronger Assumption 5.1 (NS, Section 5).
- **Concentration** (`tendsto_truncLog_sub_integral`): under Assumption 1.6 with `M ≤ C N`
  and `f_δ(w_max)` tending to `0` faster than every power of `N`, for every `δ > 0`,
  `N^{−1}|log_{Nδ} Z − E log_{Nδ} Z| → 0` in probability, where
  `log_{Nδ} Z = max{log Z, Nδ}` (NS, Theorem 1.7, via Proposition 5.5, which bounds
  `P(|log_{Nδ} Z − E log_{Nδ} Z| ≥ 2Nt)` by `(M log 2/t) f_δ(w_max) + M C_{δ,2}/(Nt)²`). The
  printed statement of Theorem 1.7 omits the factor `N^{−1}`, and without it the statement is
  false: in the abstract model take `Θ_k ≡ Y_k` with `Y_k` i.i.d. uniform on `[1/2, 1]`; for
  `M = αN` with `α < 1 − δ/log 2` the truncation is inactive and
  `Var(log_{Nδ} Z) = M Var(log Y_1)`, of order `N`.
- **Sharp threshold sequence** (`exists_sharp_threshold_sequence`): if the `Θ_k` are
  `{0, 1}`-valued and satisfy Assumption 1.6 and NS, Assumption 1.8
  (`E(Θ_{k+1} | 𝔉_k) ≤ e^{−c}` almost surely), there is a sequence `α_N` bounded above and away
  from `0` such that for every `ε > 0`, `P(Z_{⌊(α_N − ε)N⌋} > 0) → 1` and
  `P(Z_{⌊(α_N + ε)N⌋} > 0) → 0` (NS, Theorem 1.9, via Proposition 5.8).
- **Perceptron case** (`exists_sharp_threshold_sequence_perceptron`): for rows satisfying
  NS, Assumption 1.1 and a constraint set `C ⊇ [a, b]` (`a < b`) whose indicator is not almost
  everywhere `1`, `isingSolutions C g↾M` has a sharp threshold sequence (NS, Corollary 1.10);
  the half-space case `C = [κ, ∞)` is covered by §7.2 and §7.4 for every `κ`.

*Needs:* §1.3, §7.1, §7.2, §7.4; Mathlib `MeasureTheory.condExp`.

**Checks.**

- The truncation at `Nδ` is needed: without it `E log Z = −∞` as soon as `P(Z = 0) > 0`, which
  holds for every `M ≥ 1` at `κ = 0` and `N = 1` (probability `1 − 2^{1−M}`, §7.1).
- Assumption 1.8 holds for the half-space with `e^{−c} = Ψ(κ) = P(G ≥ κ)`, the probability that
  one Gaussian field is at least `κ`, and fails for `C = ℝ`, where no threshold exists.

### 7.6 Universality with respect to the disorder

- **Universality of the truncated free energy** (`tendsto_truncLog_universality`): for `C` a
  finite union of intervals, so that `1_C` is `{0, 1}`-valued and piecewise continuous, and
  disorder `ξ` with i.i.d. entries of mean `0`, variance `1` and finite third moment,
  `N^{−1}|E log_{Nδ} Z(g) − E log_{Nδ} Z(ξ)| → 0` for every small `δ > 0`, with `Z` the
  number of solutions (NS, Theorem 4.1). Route: NS, Proposition 4.5 (positive temperature: `log U`
  bounded, by Corollary 4.4 applied to a replica expansion) and Proposition 4.6 (transfer to zero
  temperature as the penalty tends to infinity, using Assumption 5.1).
- **Universality of the threshold** (`sharp_threshold_universality`): for `C` as above, not `ℝ`
  and not of measure zero, and `ξ` satisfying NS, Assumption 1.1, the Gaussian and the
  `ξ`-perceptron have a common sharp threshold sequence `α_N`, and for every `ε > 0` and
  `M ≤ (α_N − ε)N`, `N^{−1}|log |isingSolutions C g↾M| − log |isingSolutions C ξ↾M||` tends
  to `0` in probability (NS, Theorem 1.11, made precise as in its proof, p. 34).
  In particular (`tendsto_capacity_div_of_gaussian`), if `M_N(C) / N → α⋆` in
  probability for Gaussian rows, the same holds for rows satisfying Assumption 1.1.

*Needs:* §1.5, §7.3, §7.5.

**Checks.**

- Subgaussian coordinates have finite third moments, so the free-energy statement applies under
  NS, Assumption 1.1.
- Universality is asymptotic only: for `N = 1` and `C = [1/2, ∞)`, Bernoulli rows give
  `P(isingSolutions C ξ↾M ≠ ∅) = 2^{1−M}`, while Gaussian rows give `2Ψ(1/2)^M`, with
  `Ψ(1/2) ≈ 0.3085 < 1/2`.

### 7.7 An unconditional upper bound: `M_N/N ≤ (1 + log 2)/2`

The spherical Gardner formula of §4.7 (`gardnerDerrida_tendsto`, at `κ = 0` and `α < 2`) says
that for every truncation level `T ≥ A₀(α)` (the level is written `A` in §4.7), the truncated free
energy `F_N^T = N^{−1} log max(μ_N{y : S_k(y) ≥ 0 for all k < M}, e^{−TN})`, with `μ_N` the
uniform probability on the sphere of radius `√N`, has `Var F_N^T → 0` and `E F_N^T → GD(α)`,
where `GD(α) = inf_{q ∈ [0,1)} GD(α, 0, q)` and
`GD(α, 0, q) = α E log Ψ(G √q/√(1 − q)) + q/(2(1 − q)) + (1/2) log(1 − q)`, `Ψ(x) = P(G ≥ x)`
(§4.7 for this truncated form; AT, (2), for `GD`; AT, Theorem 3, truncates the logarithm at
`−N²` instead of `−TN`). This section turns it into a bound on the Ising capacity by a rotation
argument (AT, Section 1.2).

- **The trial value at `q = 1/2`** (`gardnerDerrida_half`): `E log Ψ(G) = −1`, hence
  `GD(α, 0, 1/2) = (1/2)(1 + log (1/2)) − α` and `GD(α) ≤ (1/2)(1 − log 2) − α` (AT, proof of
  Proposition 1). Route: `Ψ(G)` is uniform on `[0, 1]`, and `∫_0^1 log u du = −1`. In particular
  `GD(α) < −log 2` for every `α > α_AT := (1 + log 2)/2 ≈ 0.846574`
  (`gardnerDerrida_lt_neg_log_two`).
- **Rotation decoupling** (`measure_constraint_and_invariant_eq`): let the rows of
  `A ∈ ℝ^{M×N}` be i.i.d. standard Gaussian, let `σ ∈ ℝ^N` with `‖σ‖ = √N`, and let `B` be a
  Borel set of matrices with `A ∈ B ↔ AO ∈ B` for every orthogonal `O`. Then
  `P(Aσ ≥ 0 entrywise, A ∈ B) = E[1_B(A) μ_N{y : Ay ≥ 0 entrywise}]` (AT, (3) and the display
  after it). Route: with `y` uniform on the sphere and independent of `A`, let `H_y` be the
  reflection exchanging `σ` and `y` (the identity when `y = σ`). It is a measurable function of
  `y`, and `AH_y` is independent of `y` with the law of `A`, by invariance of the standard
  Gaussian under linear isometries. Hence
  `P(Aσ ≥ 0, A ∈ B) = P(AH_yσ ≥ 0, AH_y ∈ B) = P(Ay ≥ 0, A ∈ B)`. No Haar measure on the
  orthogonal group is needed.
- **The bound** (`tendsto_measure_isingSolutions_nonempty_of_gt`): for Gaussian rows,
  `κ = 0` and every `α > (1 + log 2)/2`, `P(isingSolutions 0 g↾⌊αN⌋ ≠ ∅) → 0`; hence
  `P(criticalNumber [0, ∞) g ≥ αN) → 0` (AT, Theorem 2, which states it for `α = 0.847`).
  Route: it suffices to treat `α < 2`, by monotonicity in `M`. Let
  `η = −log 2 − GD(α) > 0` and take the truncation level `T ≥ A₀(α)` with `T > log 2 + η`, so
  that §4.7 applies and `GD(α) > −T`. The event `B = {F_N^T < −log 2 − η/2}` is invariant under
  `A ↦ AO`, since `μ_N` is rotation invariant.
  By Markov's inequality and rotation decoupling, with `Z` the number of solutions,
  `P(Z ≥ 1, A ∈ B) ≤ Σ_σ E[1_B(A) μ_N{Ay ≥ 0}] ≤ 2^N e^{N(−log 2 − η/2)} = e^{−Nη/2}`, because
  `μ_N{Ay ≥ 0} ≤ e^{N F_N^T}`. And `P(A ∉ B) → 0` by Chebyshev's inequality, since
  `Var F_N^T → 0` and `E F_N^T → GD(α) = −log 2 − η`.

*Needs:* §1.1, §1.2, §4.7, §7.1; Mathlib `ProbabilityTheory.stdGaussian_map`,
`MeasureTheory.Measure.toSphere`, `Real.log_two_lt_d9`.

**Checks.**

- `GD(0.847, 0, 1/2) = −0.847 + 0.5 − 0.3465736… = −0.6935736…` and `−log 2 = −0.6931472…`, so
  `GD(0.847, 0, 1/2) + log 2 = −0.0004264…`. AT's printed bound `GD(0.847) < −log 2 − 0.002`
  (AT, Proposition 1) is false: its right side is `−0.6951472…`, while the minimum over `q`
  computed in the next item is `GD(0.847) ≈ −0.693592`. The theorem survives, because the proof
  needs only `GD(α) < −log 2`, which the closed form above gives.
- Numerically the minimum over `q` at `α = 0.847` is attained near `q = 0.5041`, with
  `GD(0.847) + log 2 ≈ −0.000445`, and `GD(α) = −log 2` at `α ≈ 0.846557`; the trial value
  `q = 1/2` loses only `≈ 2 × 10^{−5}` in the threshold.
- The first moment alone (§1.2) gives only `M_N/N ≤ 1 + o(1)`: `E|Z| = 2^{N−M}`.

### 7.8 Hardening soft potentials: the variational entropy and capacity

This section derives the hard-constraint results of FS, Sections 8.4.2 and 8.5.1, from the
variational formula of Layer 5. The constraint set `C` is closed and *tail-accessible*:
`[θ_C, ∞) ⊆ C` for some real `θ_C` (FS, Section 1.4). The soft potential is `u_{β,C}(x) = −β d_C(x)`
with `d_C` the distance to `C`; it is `β`-Lipschitz, nonpositive and satisfies
`E|u_{β,C}(G)| < ∞` and `E e^{u_{β,C}(G)} ≤ 1`, so the integrable form of the Layer 5 formula
applies to it.

- `isingSolutionEntropy C g M = N^{−1} log μ_N(isingSolutions C g↾M)` with `log 0 = −∞`, where `μ_N`
  is the uniform probability on the cube; the counting entropy is `log 2 + isingSolutionEntropy`.
- **Monotonicity in the potential** (`variationalChannel_mono`): the pattern term `V_f(q)` of the
  Layer 5 formula is nondecreasing in `f` for the pointwise order, for every overlap path `q`.
  Hence `V_{∞,C}(q) = lim_{β→∞} V_{u_{β,C}}(q)` exists in `[−∞, 0]` as a decreasing limit, and
  `V_{∞,C}(q) ≤ log π_C` with `π_C = P(G ∈ C)` (FS, (131)).
- `hardVariational C α = inf_q {S(q) + α V_{∞,C}(q)}` (the hard value `P_{I,∞,C}(α)` of FS,
  Section 1.4, in the notation of Layer 5), and
  `isingVariationalCapacity C = sup{α ≥ 0 : log 2 + hardVariational C α > 0}`, equal to
  `inf_q (log 2 + S(q))/(−V_{∞,C}(q))` over paths with `S(q) < ∞` (FS, (20)).
- **Hardening of the variational value** (`tendsto_variational_hardening`): for every `α`,
  `inf_q {S(q) + α V_{u_{β,C}}(q)}` decreases to `hardVariational C α` as `β → ∞` (FS,
  Theorem 1.7, (16)).
- **Sequential hardening** (`tendsto_softPressure_sub_entropy`): if `M_N ≤ ᾱN` and, for some
  `c₀ < log 2` and every `β`, `P(p_N(u_{β,C}) < −c₀) → 0`, then for every `ε > 0`,
  `lim_{β→∞} limsup_N P(p_N(u_{β,C}) − isingSolutionEntropy C g M_N > ε) = 0` (FS, Proposition 8.6).
  Route: the source's telescoping over soft–hard hybrids `Z_m`, the single-constraint estimate of
  §7.2 applied conditionally to the measure `ν_m` with row `m` deleted, which satisfies the spread
  condition when `Ẑ_m ≥ e^{−c₁N}` (its atoms are at most `e^{−(log 2 − c₁)N}`), and logarithms
  floored at `−c₁N`.
- **Entropy** (`tendsto_isingSolutionEntropy`): if `M_N/N → α > 0` and
  `hardVariational C α > −log 2`, then `isingSolutionEntropy C g M_N → hardVariational C α` in
  probability; if `hardVariational C α < −log 2`, then
  `limsup N^{−1} log P(isingSolutions C g↾M_N ≠ ∅) < 0` (FS, Theorem 1.7, (17)–(18)).
- **Capacity** (`isingVariationalCapacity_le`, `tendsto_satisfiable_of_lt_variationalCapacity`,
  `tendsto_criticalNumber_div_variationalCapacity`): `isingVariationalCapacity C ≤
  log 2/(−log π_C)`; for `0 < α < isingVariationalCapacity C` the solution set at `M_N` is
  nonempty with probability tending to `1` and its counting entropy tends to
  `log 2 + hardVariational C α > 0`; for `α > isingVariationalCapacity C` its probability of
  being nonempty decays exponentially; and `M_N(C) / N → isingVariationalCapacity C`
  in probability (FS, Theorem 1.8, (19) upper bound, (20)–(22)). Positivity
  `0 < isingVariationalCapacity C`, the lower bound in FS (19), is §8.9.

*Needs:* §1.1, §1.3, §5.20, §5.21, §7.1, §7.2; Tau Ceti
`TauCeti.Probability.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_stdGaussian`.

**Checks.**

- The path `q ≡ 0` has `S(0) = 0` and `V_{u_{β,C}}(0) = log E e^{−β d_C(G)} → log π_C`, which
  gives `isingVariationalCapacity C ≤ log 2/(−log π_C)`; for `C = [0, ∞)` this is the first moment
  bound `1`.
- Closedness is used: `C = [0, ∞) ∪ ℚ` is tail-accessible and dense, so `d_C ≡ 0`,
  `u_{β,C} ≡ 0` and the soft variational capacity is infinite, while `P(G ∈ C) = 1/2` and the
  first moment bound `M_N/N ≤ 1 + o(1)` holds for the hard constraints.
- Tail-accessibility is used: for the square-wave set `C = ⋃_j [(2j + 1)δ, (2j + 2)δ]`, which
  contains no half-line, the single-constraint estimate is unavailable and the hardening theorem
  does not apply (FS, end of Section 8.5.1).

### Dependencies

This block collects the *Needs:* paragraphs of the layer.

§7.1 needs §1.1 and §1.2, with Mathlib and Tau Ceti. §7.2 needs §7.1, with Mathlib and Tau Ceti.
§7.3 needs RandomMatrices §2.5. §7.4 needs §7.2, §7.3 and RandomMatrices §2.1, with Mathlib. §7.5
needs §1.3, §7.1, §7.2 and §7.4, with Mathlib. §7.6 needs §1.5, §7.3 and §7.5. §7.7 needs §1.1,
§1.2, §4.7 and §7.1, with Mathlib. §7.8 needs §1.1, §1.3, §5.20, §5.21, §7.1 and §7.2, with Tau
Ceti.

## Layer 8: approximate message passing and the Krauth–Mézard threshold

Krauth and Mézard predicted that the capacity of the Ising perceptron at margin `κ` is the root
`α⋆(κ)` of an explicit replica-symmetric entropy, approximately `0.8331` at `κ = 0` (KM89). This
layer builds the tools that reduce that prediction to two explicit inequalities about functions
of one and two real variables, and proves the reduction. The tools are approximate message
passing (AMP) for rectangular Gaussian matrices with its state evolution, proved by Bolthausen's
conditioning method; a Kac–Rice upper bound for nondegenerate critical points; and an
integro-local limit theorem for triangular arrays. No other roadmap supplies AMP or state
evolution, so they are targets here, at the generality that Ding–Sun, Bolthausen–Nakajima–Sun–Xu
and Huang need.

Ding and Sun proved that, under their Condition 1.2, the capacity exceeds `(α⋆ − ε)N` with
probability bounded away from zero (DS, Theorem 1.1); combined with the sharp threshold sequence
of §7.5 this holds with high probability. Their proof also needs the Almeida–Thouless condition,
which §8.10 adds as a hypothesis. Huang proved that, under his Condition 1.3, the capacity is
below `(α⋆ + ε)N` with high probability (H, Theorem 1.2). All five numerical conditions of §8.18
(the contraction, Almeida–Thouless and spectral conditions, and the conditions of Ding–Sun and
Huang) are stated here as hypotheses on explicitly defined functions. Shmalo reports a
verification of both by interval arithmetic (Sh, Theorem 1.1); that verification is not a target.

Sums over configurations in this layer are counts, so the Krauth–Mézard entropy below includes
`log 2`: it is the exponential rate of the number of solutions, not of their `μ_N`-mass.

### 8.1 The Krauth–Mézard functions

Let `G` be standard Gaussian, `φ` its density, `Ψ(x) = P(G ≥ x)` and `ℰ(x) = φ(x)/Ψ(x)` the
inverse Mills ratio, which is Tau Ceti's `TauCeti.Probability.gaussianHazard`.

- `kmF κ q x = (1 − q)^{−1/2} ℰ((κ − x)/(1 − q)^{1/2})` for `q ∈ [0, 1)` (DS, (2); H writes
  `F_{1−q}`, H, footnote 4).
- `kmP ψ = E th(√ψ G)²` for `ψ ≥ 0`; `kmR κ q α = α E (kmF κ q (√q G))²` (DS, (3)).
- `kmEntropy κ α q ψ = −ψ(1 − q)/2 + E log(2 ch(√ψ G)) + α E log Ψ((κ − √q G)/√(1 − q))`
  (DS, (4); Na, (4)).
- **Derivatives** (`hasDerivAt_kmEntropy_ψ`, `hasDerivAt_kmEntropy_q`):
  `∂_ψ kmEntropy = (q − kmP ψ)/2` and `∂_q kmEntropy = (ψ − kmR κ q α)/2`, so the solutions of
  the fixed-point system `q = kmP ψ`, `ψ = kmR κ q α` (DS, (5); Na, (1)) are exactly the critical
  points of `kmEntropy κ α` in `(q, ψ)`. Route: Gaussian integration by parts (§1.4) for the
  first, which gives `∂_ψ E log(2 ch(√ψ G)) = E[1 − th(√ψ G)²]/2 = (1 − kmP ψ)/2`; for the
  second, differentiate under the integral and use `ℰ' = ℰ(ℰ − x)` and Gaussian integration by
  parts in `G`.
- `kmAnnealed κ α = log 2 + α log Ψ(κ)`, the value at `q = ψ = 0`: the exponential rate of the
  first moment of the number of solutions (§1.2).

*Needs:* §1.4; Tau Ceti `TauCeti.Probability.gaussianHazard`,
`TauCeti.Probability.hasDerivAt_gaussianHazard`,
`TauCeti.Probability.strictConcaveOn_log_one_sub_cdf_gaussianReal`.

**Checks.**

- At `q = ψ = 0` and `κ = 0`, `kmEntropy = log 2 − α log 2`, which vanishes at `α = 1`, the
  first moment threshold. With the sign of the last term reversed it would be
  `log 2 + α log 2 > 0` for every `α`, which is why the sign printed in H, (14), is a misprint.
- `kmP` is strictly increasing with `kmP 0 = 0` and `kmP ψ < 1` (Na, Lemma 6).
- `ℰ'(x) ∈ (0, 1)` for every real `x` (H, Lemma 4.21(b)); hence `kmF κ q` is decreasing and
  `(1 − q)^{−1}`-Lipschitz.

### 8.2 Uniqueness of the saddle point and the threshold `α⋆`

- **Uniqueness** (`existsUnique_km_fixedPoint`): for `κ ≥ 0` and `0 < α < α_GD(κ)`, with
  `α_GD(κ) = gardnerDerridaCapacity κ = 2/(π E(κ − G)₊²)` (the replica-symmetric capacity of
  Gardner and Derrida, not the
  spherical capacity `α_c(κ)` of §2.2), the system `q = kmP ψ`, `ψ = kmR κ q α` has a unique
  solution `(q_α, ψ_α) ∈ [0, 1) × [0, ∞)`, written `kmFixedPoint κ α`, and it has none for
  `α ≥ α_GD(κ)` (Na, Theorem 1).
  Route (Na, Section 3): with `A(r) = r(1 − kmP r)²` strictly increasing onto `[0, 2/π)`
  (Na, Lemma 7) and `B(q) = (1 − q) E ℰ((κ − √q G)/√(1 − q))²` strictly decreasing (Na, Theorem 12,
  proved in Na, Section 4, via Lemmas 13–15), the system is equivalent to the single equation
  `A(r) = α B(kmP r)`. At `κ = 0`, `α_GD(0) = 4/π`.
- **Endpoint behaviour** (`tendsto_km_fixedPoint`, `tendsto_kmEntropy_fixedPoint_atBot`): as
  `α ↑ α_GD(κ)`, `q_α → 1` and `ψ_α → ∞` (Na, Theorem 2), and
  `kmEntropy κ α q_α ψ_α → −∞` (Na, Theorem 3, stated for `κ ≥ 0`).
- **Monotonicity** (`strictAntiOn_kmFixedEntropy`): the entropy at the fixed point,
  `kmFixedEntropy κ α`, written `G⋆(α) = kmEntropy κ α q_α ψ_α`, is continuous and strictly
  decreasing on `(0, α_GD(κ))`, with `G⋆(α) → log 2` as `α ↓ 0`.
  Route: the function `f(r) = A(r) − α B(kmP r)` has `f'(r) ≥ A'(r) > 0` for `r > 0` (Na,
  proof of Lemma 7, `A = I²/(2π)` with `I' > 0`), so the implicit function theorem makes
  `α ↦ (q_α, ψ_α)` continuously differentiable; by §8.1 the partial derivatives in `q` and `ψ`
  vanish at the fixed point, so `G⋆'(α) = E log Ψ((κ − √q_α G)/√(1 − q_α)) < 0`. (Proved here.)
  The argument is not written in Na. DS prove the monotonicity on a small interval around `α⋆(0)`
  by a computer-assisted check (DS, Proposition 1.3, proved in DS, Section 7, with the constants
  (153)); H assumes it on such an interval (H, Condition 3.1).
- `krauthMezardThreshold κ` (`α⋆(κ)`), for `κ ≥ 0`: the unique root of `G⋆` in `(0, α_GD(κ))`.
  It equals the `α⋆` of DS, Proposition 1.3, and of H, Condition 3.1, whenever those are defined,
  by uniqueness of the fixed point.
- `almeidaThoulessValue κ α`, written `AT(κ, α)`, for `κ ≥ 0` and `0 < α < α_GD(κ)`:
  `AT(κ, α) = α E[th'(√ψ_α G)²] E[(kmF κ q_α)'(√q_α G)²]`, the Almeida–Thouless quantity at the
  fixed point of load `α` (H, Condition 3.3, at `α = α⋆`). It is the slope at `q_α` of the
  correlation map of §8.5.
- **The Almeida–Thouless quantity near `α⋆`** (`exists_almeidaThoulessValue_lt_one`): `AT(κ, ·)`
  is continuous on `(0, α_GD(κ))`; hence if `AT(κ, α⋆(κ)) < 1`, there are
  `0 < α_− < α⋆(κ) < α_+ ≤ α_GD(κ)` with `AT(κ, α) < 1` for every `α ∈ (α_−, α_+)`. (Proved
  here.) Route: `α ↦ (q_α, ψ_α)` is continuous by the monotonicity item above. The integrands
  `th'(√ψ G)²` and `(kmF κ q)'(√q G)²` are continuous in `(q, ψ)` and bounded by `1` and by
  `(1 − q)^{−2}` respectively (Checks of §8.1), so dominated convergence makes both expectations
  continuous on `[0, 1) × [0, ∞)`. At `κ = 0`, `AT(0, α⋆(0)) ≤ 0.5446` (H, Claim B.7).
- The numerical hypotheses used below, each a named `Prop`:
  `KMContraction κ`: there are `0 < α_lb < α⋆(κ) < α_ub` and `q_lb < q_ub` in `(0, 1)` such that
  for `α ∈ (α_lb, α_ub)`, `q_α ∈ (q_lb, q_ub)` and
  `sup_{q ∈ (q_lb, q_ub)} d/dq kmP(kmR κ q α) < 1` (DS, (5); H, Condition 3.1).
  `AlmeidaThouless κ`: `AT(κ, α⋆(κ)) < 1`, that is,
  `α⋆ E[th'(√ψ₀ G)²] E[(kmF κ q₀)'(√q₀ G)²] < 1` at `(q₀, ψ₀) = (q_{α⋆}, ψ_{α⋆})`
  (H, Condition 3.3). It concerns the load `α⋆` only; the previous item extends it to the
  interval `(α_−, α_+)`.
  `HuangSpectral κ`: H, Condition 3.4, verbatim: with
  `m(z) = E[(z + ch²(√ψ₀ G))^{−1}]` on `(−1, ∞)`,
  `f̂₀(x) = ℰ'(u)/((1 − q₀)(1 − ℰ'(u)))` at `u = (κ − x)/√(1 − q₀)`,
  `d₀ = α⋆ E[(kmF κ q₀)'(√q₀ G)]` and
  `λ(z) = z − α⋆ E[f̂₀(√q₀ G)/(1 + m(z) f̂₀(√q₀ G))] − d₀`, one has `inf_{z > −1} λ(z) < 0`.
  H, Lemma 3.5 (`exists_min_huangLambda`) shows the infimum is attained at the unique
  `z₀ = θ^{−1}(1/α⋆)`, where `λ' = 1 − α⋆ θ` and `θ` is continuous, strictly decreasing, from
  `+∞` to `0`.

*Needs:* §8.1; Mathlib `ImplicitFunctionData`, `HasStrictFDerivAt.to_localInverse`.

**Checks.**

- `α_GD(0) = 2/(π · E(G₊²)) = 2/(π/2) = 4/π ≈ 1.273`, the Gardner–Derrida replica-symmetric value,
  which exceeds the first moment bound `1`. The fixed point exists for every `α < 4/π`, but `G⋆`
  is already negative at `α = 1`, so `α⋆(0) < 1`. The enclosure
  `α⋆ ∈ (0.833078599, 0.833078600)` is DS, Proposition 1.3 and (153), computer-assisted, and is
  re-certified in interval arithmetic by Sh, Section 3; this roadmap does not prove it.
- `E(κ − G)₊² = (κ² + 1)Ψ(−κ) + κφ(κ)` (Na, display before Theorem 1); at `κ = 0` it is `1/2`.

### 8.3 Gaussian matrices conditioned on linear observations

- **The conditioning lemma** (`condDistrib_gaussianMatrix_linearObs`): let `W ∈ ℝ^{M×N}` have
  i.i.d. standard Gaussian entries, `Q ∈ ℝ^{N×t}` and `P ∈ ℝ^{M×s}` deterministic of full column
  rank. Given `(WQ, WᵀP) = (Y, X)`, the conditional law of `W` is the law of
  `W̄(Y, X) + Π⊥_P W̃ Π⊥_Q`, where `W̃` is an independent copy, `Π⊥` are orthogonal projections
  onto the orthogonal complements of the column spaces, and the conditional mean is
  `W̄(Y, X) = Y(QᵀQ)^{−1}Qᵀ + P(PᵀP)^{−1}Xᵀ − P(PᵀP)^{−1}PᵀY(QᵀQ)^{−1}Qᵀ` (BM11, Lemma 11 and
  (3.30); Bol14, Lemma 5.1 is the symmetric version). Route:
  `W − Π⊥_P W Π⊥_Q = Π_P W + Π⊥_P W Π_Q` is an affine function of `(WᵀP, WQ)`, and the residual
  `Π⊥_P W Π⊥_Q` is uncorrelated with `WQ` and `WᵀP` because `Π⊥_Q Q = 0` and `Π⊥_P P = 0`;
  Tau Ceti's residual form of Gaussian conditioning then gives independence and the conditional
  law.

*Needs:* Tau Ceti `ProbabilityTheory.HasGaussianLaw.indepFun_sub_affineMap`,
`ProbabilityTheory.HasGaussianLaw.condDistrib_ae_eq_multivariateGaussian`,
`TauCeti.Probability.condDistrib_multivariateGaussian`.

**Checks.**

- `t = 1`, `s = 0`, `Q = e₁`: conditioning on the first column leaves the other columns
  independent standard Gaussian, and the formula gives `W̄ = Y e₁ᵀ` and `W̃ Π⊥_Q`, which is `W̃`
  with the first column zeroed.
- `W̄(Y, X)` is consistent: `W̄(Y, X) Q = Y` and `W̄(Y, X)ᵀ P = X` exactly when `PᵀY = XᵀQ`, the
  compatibility that `(WQ, WᵀP)` satisfies identically.

### 8.4 Approximate message passing and state evolution

The matrix is `W ∈ ℝ^{M×N}` with i.i.d. standard Gaussian entries and `M/N → α ∈ (0, ∞)`.
Side information is a pair `u ∈ ℝ^{N×L}`, `v ∈ ℝ^{M×L}` independent of `W`, whose row empirical
laws converge in probability, with their second moments, to laws `π_U` and `π_V` on `ℝ^L`.

- `ampIterate`: for Lipschitz functions `f_k, g_k : ℝ × ℝ^L → ℝ` (applied row by row), an
  initial `m¹ = f₁(ḣ¹, u)` with `ḣ¹` independent of `W` (or `m¹` a function of `u` alone),
  and `n⁰ = 0`, the recursion `ĥ^k = W m^k/√N − b_k n^{k−1}`, `n^k = g_k(ĥ^k, v)`,
  `ḣ^{k+1} = Wᵀ n^k/√N − d_k m^k`, `m^{k+1} = f_{k+1}(ḣ^{k+1}, u)`, with Onsager coefficients
  either empirical, `b_k = N^{−1} Σ_i ∂₁f_k(ḣ^k_i, u_i)` and
  `d_k = N^{−1} Σ_a ∂₁g_k(ĥ^k_a, v_a)`, or deterministic, equal to their state-evolution limits.
  This is the recursion (3.3) of BM11 after the rescaling `A = W/√M`, and the perceptron
  iteration of DS, (16)–(17), BNSX, (1.17), and H, (17).
- `ampStateEvolution`: the covariance arrays `Σ̂_{jl} = E[f_j(Ḣ^j, U) f_l(Ḣ^l, U)]` and
  `Σ̇_{j+1,l+1} = α E[g_j(Ĥ^j, V) g_l(Ĥ^l, V)]`, defined recursively: `Ḣ^1` has the limiting
  law of the initialization, `(Ĥ^1, …, Ĥ^k)` is centred Gaussian with covariance `Σ̂`,
  independent of `V ∼ π_V`, and `(Ḣ^2, …, Ḣ^{k+1})` is centred Gaussian with covariance `Σ̇`,
  independent of `(U, Ḣ^1)` (BM11, (3.5), extended to all pairs of times as in BM11,
  Lemma 1(b)).
- **State evolution** (`tendsto_amp_pseudoLipschitz`): for every fixed `k` and every
  pseudo-Lipschitz `ψ` of order `2`,
  `N^{−1} Σ_i ψ(u_i, ḣ^1_i, …, ḣ^k_i) → E ψ(U, Ḣ^1, …, Ḣ^k)` and
  `M^{−1} Σ_a ψ(v_a, ĥ^1_a, …, ĥ^k_a) → E ψ(V, Ĥ^1, …, Ĥ^k)` in probability; also the Gram
  matrices converge, `N^{−1}⟨m^j, m^l⟩ → Σ̂_{jl}` and `M^{−1}⟨n^j, n^l⟩ → Σ̇_{j+1,l+1}/α`
  (equivalently `N^{−1}⟨n^j, n^l⟩ → Σ̇_{j+1,l+1}`), and the empirical Onsager coefficients
  converge to the deterministic ones (BM11, Theorem 2 and Lemma 1(b), (c); Bol14, Theorem 2.1
  for the symmetric case; JM13, Theorem 1 for vector side information). BM11 prove almost sure
  convergence; convergence in probability is what the consumers use.
- **Nondegeneracy** (`amp_gram_nondegenerate`): if each `f_k(·, u)` and `g_k(·, v)` is
  nonconstant on a set of positive `π`-mass, the limiting Gram matrices of
  `(m¹, …, m^k)` and of `(n¹, …, n^k)` are nonsingular (BM11, Lemma 1(g)).
- **Conditional law given the iterates** (`condDistrib_gaussianMatrix_ampFiltration`): let
  `𝔉_k` be the σ-field generated by `u, v` and the products `W m^j`, `Wᵀ n^l` for `j ≤ k`,
  `l < k`. The conditional law of `W` given `𝔉_k` is that of `W̄_k + Π⊥_{N_k} W̃ Π⊥_{M_k}`, with
  `M_k = (m¹ ⋯ m^k)`, `N_k = (n¹ ⋯ n^{k−1})` and the conditional mean `W̄_k` given by §8.3
  (BM11, Lemma 11; DS, (23)–(25); BNSX, (1.19)).
  Route: BM11, Sections 3.6–3.9, the induction `B_t`, `H_{t+1}` over Lemma 1(a)–(g): by §8.3,
  `ĥ^{k}` given `𝔉` is a deterministic combination of earlier iterates plus
  `Π⊥ W̃ m^k_⊥/√N`, whose coordinates are asymptotically Gaussian and independent of the past;
  the Onsager term cancels the deterministic combination up to `o(√N)` in norm.

*Needs:* §8.3; Tau Ceti
`TauCeti.Probability.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_stdGaussian`; Mathlib
`ProbabilityTheory.multivariateGaussian`, `MeasureTheory.TendstoInMeasure`.

**Checks.**

- One step with `f₁ ≡ 1` and `g₁ = id`: `ĥ¹ = W1/√N` has i.i.d. `N(0, 1)` coordinates, matching
  `Σ̂_{11} = E f₁² = 1`, and `b₁ = 0` because `f₁` is constant.
- The Onsager term is needed: with `m¹ = 1` and `g₁ = id`, `N^{−1}⟨WᵀW1/N, 1⟩ = ‖W1‖²/N²`
  tends to `α`, so without correction `ḣ²` has empirical mean `α` instead of the
  state-evolution value `0`; with `d₁ = M/N` the mean is `‖W1‖²/N² − M/N → 0`.
- Normalization against DS: with `f_k = th` and `g_k = kmF 0 q⋆`, `Σ̂_{kk} = E th(Ḣ)² = kmP ψ`
  and, with `Ĥ ∼ N(0, q)`, `Σ̇_{kk} = α E kmF(Ĥ)² = α E kmF(√q G)² = kmR 0 q α`, the
  fixed-point system of §8.1.

### 8.5 Convergence of the perceptron AMP to the fixed point

- **Iterates converge** (`tendsto_perceptronAMP_cauchy`): fix `κ ≥ 0` and `α ∈ (0, α_GD(κ))`
  with `AT(κ, α) < 1`, the Almeida–Thouless condition at the load `α` being run (§8.2). Under
  `AlmeidaThouless κ` this holds for every `α ∈ (α_−, α_+)` (§8.2). For the perceptron AMP
  (`f_k = th`, `g_k = kmF κ q_α`, `m¹ = √q_α 1`), `lim_{k→∞} limsup_N ‖m^k − m^{k−1}‖²/N = 0`
  and `lim_{k→∞} limsup_N ‖n^k − n^{k−1}‖²/N = 0` in probability, and the overlaps
  `⟨m^j, m^k⟩/N` tend to `q_α` as `j, k → ∞` (DS, Remark 2.2(a) and (53); H, (2) and
  Proposition 5.2; BNSX, Proposition 2.5 for small `α`). Route: by §8.4 the limits are the state
  evolution values. The diagonal recursion `q_{k+1} = kmP(kmR κ q_k α)` starts at the fixed point.
  The correlation map `𝒞`, which sends the limiting overlap `c` of two consecutive `m`-iterates
  to the next one, is the composition of `c ↦ α E[f(X) f(Y)]` for `f = kmF κ q_α` and of
  `c ↦ E[f(X) f(Y)]` for `f = th`, with `(X, Y)` centred Gaussian of equal variances (`q_α` and
  `ψ_α` respectively) and covariance `c`. For such maps,
  `d/dc E[f(X) f(Y)] = E[f'(X) f'(Y)]` (Gaussian interpolation, §1.4), and
  `E[h(X) h(Y)] ≥ 0` for `c ≥ 0` because it is the Gaussian mean of the square of a Mehler
  average of `h`. So `𝒞` is increasing and convex on `[0, q_α]`, fixes `q_α`, and has slope there
  `𝒞'(q_α) = AT(κ, α) < 1`. Convexity gives
  `𝒞(c) − c ≥ (1 − 𝒞'(q_α))(q_α − c) > 0` for `c < q_α`, so the correlations increase to `q_α`.

*Needs:* §1.4, §8.2, §8.4; Tau Ceti `TauCeti.Probability.mehler`.

**Checks.**

- Without `AT(κ, α) < 1` the argument fails: if the slope at `q_α` exceeded `1`, the convex
  map `𝒞` would have a second fixed point below `q_α` and the correlations would stop there.
- The diagonal condition alone does not control the correlations: `KMContraction` bounds
  `d/dq kmP(kmR κ q α)`, which involves `kmP'(ψ) = E[(1 − th²)(1 − 3th²)]`, while the
  correlation slope involves `E[(1 − th²)²]`.

### 8.6 Planted AMP

H, Sections 4.3 and 5.2, run AMP under the planted law, the law of `W` conditioned on the gradient
of a perturbed TAP free energy vanishing at a given point `(m, n)`.

- **Planted state evolution** (`tendsto_plantedAMP_pseudoLipschitz`): under the planted law of H,
  Definition 4.3 (described in §8.14), the perturbed AMP iterates (H, (20)–(21)) satisfy the
  conclusions of §8.4 with the planted state evolution of H, Proposition 5.3, uniformly over
  `(m, n) ∈ 𝒮_{ε,υ}` (H, Proposition 5.3, via the auxiliary AMP (47) and Propositions 5.4–5.5;
  H, Appendix A, Proposition A.1). Route: by H, Lemmas 4.16–4.17, the planted law is the
  unconditioned law of `W` shifted by a rank-two perturbation and conditioned through §8.3; the
  auxiliary AMP with side information `(m, n, ġ, ĝ)` is an instance of §8.4.

*Needs:* §8.3, §8.4.

**Checks.**

- With `ε = 0` and no planting, Proposition 5.3 reduces to the state evolution of §8.4 for the
  TAP-AMP of H, (17), with `b₀ = 1 − q₀` and `d₀ = α⋆ E[(kmF κ q₀)'(√q₀ G)]`.

### 8.7 Counting critical points: a Kac–Rice upper bound and the conditioning lemma

GaussianFieldsSupremaAndExcursions §5.4 requires a jointly Gaussian gradient and Hessian. The
gradient of Huang's perturbed TAP free energy is not jointly Gaussian in the disorder, so this
section proves the forms that need only a density bound.

- **Upper bound for nondegenerate zeros** (`lintegral_ncard_nondegenerate_zeros_le`): let
  `T ⊆ ℝ^n` be compact, `F` a random map with `C¹` paths on a neighbourhood of `T`, `g` a random
  mark with continuous paths in a topological space, `B` an open set of marks and `W ≥ 0` a
  random weight. Let `N⁰` count the interior points `t` of `T` with `F t = 0`,
  `det DF(t) ≠ 0` and `g t ∈ B`. Suppose a kernel `q t v ≥ 0` satisfies
  `E[W χ(F t) |det DF(t)| 1_B(g t)] = ∫ χ(v) q t v dv` for all measurable `χ ≥ 0` and almost
  every `t ∈ T`, and `v ↦ ∫_T q t v dt` is continuous at `0`. Then
  `E[W N⁰] ≤ ∫_T q t 0 dt`. No almost-sure regularity of the zero set is assumed. Route:
  pathwise, Kac's counting identity in its area-formula form gives
  `∫_{B(0,ε)} #{t ∈ T : F t = v, g t ∈ B} dv = ∫_T 1_{B(0,ε)}(F t) 1_B(g t) |det DF(t)| dt`;
  each nondegenerate interior zero with mark in the open set `B` persists, by the inverse function
  theorem, as a zero of `F − v` with the same properties for all small `v`, so
  `N⁰ ≤ liminf_{ε→0} |B(0,ε)|^{−1} ∫_{B(0,ε)} #{…} dv` (for `N⁰ = ∞` apply this to finite
  subfamilies). Multiply by `W`, use Fatou's lemma, Tonelli and the kernel identity, and let
  `ε → 0` by continuity.
- **Unique critical point near an approximate one** (`existsUnique_critical_of_saddle`): H,
  Lemma 4.11 (and Lemma 4.10 for the partial minimization): for `f : ℝ^N × ℝ^M → ℝ` twice
  differentiable (applied in §8.14 to the perturbed TAP free energy `f = F^ε_TAP`) and
  `(m₀, n₀)` with (C1) `‖∇f(m₀, n₀)‖ ≤ υ₀√N`, (C2) `‖∇²f‖_op ≤ C_reg` on
  `U = B((m₀, n₀), r₀√N)`, (C3) `∇²_{n,n}f ≽ η I_M` everywhere, (C4) `∇²_⋄f ≼ −η I_N` on `U`,
  where `∇²_⋄` is the Schur complement and `r₀ = 2η^{−1}(1 + C_reg η^{−1})² υ₀`, there is a
  unique critical point in `U`, and `∇f` maps a neighbourhood of it bijectively onto a ball
  around `0`.
- **The conditioning lemma** (`measure_eq_integral_kacRice_of_unique_critical`): H, Lemma 4.12:
  under the event `𝒱₀` that (C1)–(C4) hold with `‖m₀‖², ‖n₀‖² ≤ DN`, if the density of
  `∇f(m, n)` is bounded near `0` and continuous there uniformly in `(m, n)`, then for every event
  `𝒱 ⊆ 𝒱₀`,
  `P(𝒱) = ∫ E[|det ∇²f(m, n)| 1{𝒱 ∩ {(m, n) ∈ U}} | ∇f(m, n) = 0] p_{∇f(m,n)}(0) d(m, n)`.
  In the kernel form above this reads `P(𝒱) = ∫ q_{1_{𝒱 ∩ {· ∈ U}}}(m, n; 0)`. Route: on `𝒱₀`,
  the area formula on the injectivity neighbourhood gives
  `1 = |B(0, ι)|^{−1} ∫_U |det ∇²f| 1{‖∇f‖ ≤ ι}`; take expectations and let `ι → 0` by
  dominated convergence, using `|det ∇²f| ≤ C_reg^{N+M}` on `𝒱₀`.

*Needs:* GaussianFieldsSupremaAndExcursions §5.3; Tau Ceti
`LipschitzWith.lintegral_normDet_fderiv_mul_eq_lintegral_tsum`,
`TauCeti.integral_bump_eq_ncard_levelSet`; Mathlib `HasStrictFDerivAt.to_localInverse`,
`MeasureTheory.lintegral_liminf_le`.

**Checks.**

- `F(t) = t² − v₀` on `T = [−2, 2]` with `v₀` uniform on `[1/2, 1]`, `W = 1`, no marks: `N⁰ = 2`
  almost surely, `q t v = |2t| p_{v₀}(t² − v)`, and `∫_T q t 0 dt = 2 ∫ p_{v₀} = 2`, so the bound
  is attained.
- A case outside the hypotheses: the deterministic map `F(t) = t³` on `T = [−1, 1]` has the
  single zero `0`, which is degenerate (`DF(0) = 0`), so `N⁰ = 0`. The law of `F t` is a point
  mass for each `t`, so no kernel `q` with the required identity exists and the theorem says
  nothing here; it never counts degenerate zeros.

### 8.8 An integro-local limit theorem for triangular arrays

- **Stone's integro-local theorem for bounded independent vectors** (`integroLocal_triangular`):
  let `y_1, …, y_n` be independent random vectors in `ℝ^d`, `d` fixed, with `‖y_i‖ ≤ C` almost
  surely, `S = Σ_i (y_i − E y_i)` with covariance `Σ_n`, and suppose
  (I) `λ_min(Σ_n) ≫ log det Σ_n ≫ 1`; (II) `λ_max(Cov y_i) ≤ C`;
  (IV) for every fixed `γ ∈ (0, 1)`, `sup_{γ ≤ |s| ≤ 1/γ} |E e^{i⟨S, s⟩}| = o((det Σ_n)^{−1/2})`.
  Then for every fixed box `Δ`, uniformly in `x ∈ ℝ^d`,
  `P(S ∈ x + Δ) = vol(Δ) p_{Σ_n}(x) + o((det Σ_n)^{−1/2})`, with `p_{Σ_n}` the centred Gaussian
  density of covariance `Σ_n` (Bor16, Theorem 3.1, in the form used by DS, proof of
  Proposition 6.1, conditions I–IV and (120); condition III of DS is the boundedness assumed
  here). Route: Esseen smoothing with a compactly supported kernel, Fourier inversion, the
  low-frequency Taylor expansion of the characteristic function, (IV) on moderate frequencies.

*Needs:* Mathlib `MeasureTheory.charFun`, `MeasureTheory.Measure.ext_of_charFun`,
`VectorFourier.fourierIntegral`.

**Checks.**

- `d = 1`, `y_i = ±1` symmetric: (IV) fails (`|E e^{isS}| = 1` at `s = π`), and so does the
  conclusion, since `S` takes values in `n + 2ℤ`: an interval `x + [0, 1/2)` contains a point of
  `n + 2ℤ` only for a set of `x` of density `1/4`, so `P(S ∈ x + [0, 1/2)) = 0` for `3/4` of the
  `x`, while the Gaussian approximation is positive for every `x`.

### 8.9 The Gardner formula at small density

Here `U : ℝ → [0, 1]` is measurable and the partition function is
`Z(U) = Σ_x Π_{k<M} U(S_k(x))` (a count when `U` is an indicator).

- `bnsxAssumption U`: BNSX, Assumption 1 (`E[G U(G)] ≠ 0`) and Assumption 2
  (`(K₂)'(U) < ∞`, the supremum over `x ∈ ℝ` and `2/5 ≤ c ≤ 7/3` of
  `E[(G − G')² U(x + cG) U(x + cG')]/E[U(x + cG) U(x + cG')]`). Assumption 2 holds if `U` is
  bounded away from `0`, compactly supported, or log-concave (`bnsxAssumption_of_logConcave` and
  companions; BNSX, Proposition 1.4); in particular for `U = 1_{[θ, ∞)}`.
- `bnsxRS U α`: the replica-symmetric value (BNSX, (1.8)) at the unique solution of (1.5) in
  `[0, 1/25] × [0, ∞)` (BNSX, Proposition 1.1), with `L_q(x) = log E U(x + √(1 − q) G)` and
  `F_q = L_q'`.
- **The Gardner formula** (`tendsto_log_partition_bnsxRS`): under `bnsxAssumption U` there is
  `α′(U) > 0` such that for `M/N → α ≤ α′(U)`, `N^{−1} log Z(U) → bnsxRS U α` in probability
  (BNSX, Theorem 1.2). Route: BNSX, Theorems 1.5–1.6 (first and second moments conditional on
  the AMP filtration (1.19), via §8.4 and the local limit estimates of BNSX, Section 6,
  Proposition 6.1) and Propositions 1.7–1.10 (concentration of the truncated logarithm through the
  near-isotropic Gaussian bound BNSX, Proposition 7.1, and smoothing `U_η(x) = E U(x + ηG)`).
- **Positivity of the variational capacity** (`isingVariationalCapacity_pos`): for a closed
  tail-accessible `C ⊇ [θ, ∞)`, `isingVariationalCapacity C > 0` (FS, (19), lower bound).
  Route (FS, Section 8.5.1): `bnsxRS 1_{[θ,∞)} α → log 2` as `α ↓ 0` (BNSX, (1.7)), so at some
  `α₀ > 0` the half-space solution set is nonempty with high probability; every such solution
  solves the `C`-constraints, and §7.8 forces the variational capacity to be at least `α₀`.

*Needs:* §7.5, §7.8, §8.3, §8.4, §8.8; Tau Ceti
`TauCeti.one_sub_sq_mul_sq_integral_le_integral_sq_mul_measureReal_lt`.

**Checks.**

- If `E[G U(G)] = 0`, then `q = ψ = 0` solves (1.5) and `bnsxRS` is the annealed value
  `log 2 + α log E U(G)` (BNSX, Remark 1.3, (1.10)); BNSX exclude this case because a plain
  second moment suffices there.
- For `U = 1_{[θ,∞)}`, `E[G U(G)] = φ(θ) ≠ 0`, so Assumption 1 holds for every `θ`.

### 8.10 Ding–Sun: the TAP-restricted partition function

DS work at `κ = 0` with Gaussian disorder. They split the `M × N_all` matrix as `(W Ŵ)` with
`N_all = N + N̂` (DS, (12), where `W` and `Ŵ` are written `E` and `Ê`), and they choose the
split with `N̂/N = α̂(δ) ≤ δ/exp(δ^{−2/3})` (DS, Proposition 2.3). Throughout §§8.10–8.13,
`KMContraction 0` and `AlmeidaThouless 0` are assumed, and `J_DS = (α_lb, α_ub) ∩ (α_−, α_+)`,
with the intervals of §8.2 at `κ = 0`; it is an open interval containing `α⋆(0)`, and the
perceptron AMP converges at every load in it (§8.5).

**Remark (added hypothesis).** DS, Theorem 1.1 assumes only their Condition 1.2, together with
their Proposition 1.3, which gives `KMContraction 0`. Their proof uses the convergence of the AMP
iterates as the number `t` of iterations tends to infinity (DS, Remark 2.2(a) and (53), in the
proof of Lemma 2.9), which they deduce from BM11 and Bol14. Those papers prove state evolution
for a fixed number of iterations only (§8.4). Convergence as `t → ∞` needs the correlation map of
§8.5 to contract at the fixed point, and its slope there is the Almeida–Thouless quantity
`AT(0, α)`. DS's condition (5), which they call "essentially the Almeida–Thouless (AT)
condition" (DS, after Proposition 1.3), bounds a different quantity, the slope of the diagonal
map `q ↦ kmP(kmR 0 q α)` (Checks of §8.5). This roadmap therefore adds `AlmeidaThouless 0` to
Condition 1.2. It is H, Condition 3.3, which H assumes for the same purpose: by H, Remark 3.7,
Condition 3.3 "ensures that the AMP iterates converge". It is a condition at `α⋆(0)` only, and
§8.2 extends it to the loads of `J_DS` by continuity. The addition costs nothing at `κ = 0`,
since H, Claim B.7 certifies `AT(0, α⋆(0)) ≤ 0.5446`. Whether DS's condition (5) alone
suffices is not settled here.

- **A good start for the extra columns** (`dingSun_exists_extra_columns`): DS, Proposition 2.3:
  for `α ∈ J_DS`, small `δ > 0` and `t ≥ t(δ)`, with probability at least `1/10` there is
  `Ĵ ∈ {−1, 1}^{N̂}` such that `(Wm + ŴĴ)/N^{1/2} ≥ κ + 2δ^{1/2}` coordinatewise, where
  `m = m^{(t)}` is the `t`-th AMP iterate on `W` (DS, (18)). Route: DS, Section 2.4: Lemma 2.9,
  which uses the convergence of the AMP iterates (§8.5), Corollary 2.10, and the Kim–Roche argument
  adapted (KR98).
- **The TAP inversion** (`dingSun_tap_inverse`): DS, Lemma 2.4: for `y > κ` and `q ∈ [0, 1)`
  there is a unique `h` with `h + (1 − q) kmF κ q h = y`. DS state it at `q = q•`, the empirical
  overlap `q_t = ‖m^{(t)}‖²/N` of the `t`-th AMP iterate (DS, after (17)); the proof uses only
  properties of `ℰ` (DS, Lemma 10.1), so it holds for every `q`.
- **The truncated count** (`dingSunTruncatedCount`): the variable `Z_{δ,t,ε}` of DS, (31), the
  number of `J` in the restriction set `H` (DS, Definition 2.6, via the decomposition (27)) that
  satisfy the profile truncation `S_{J,δ,t,ε}` (DS, Definition 2.7), with the perturbation
  `κ^Δ` uniform on `[0, δ/exp(δ^{−2})]^M` (DS, (20)); it satisfies `0 ≤ Z_{δ,t,ε} ≤ Z`.
- `dingSunField`: the σ-field `𝔉 = 𝔉_{M,N,δ,t}` of DS, (23), generated by the AMP data and
  `κ^Δ` (written `ℱ` in DS).

*Needs:* §8.1, §8.2, §8.4, §8.5.

**Checks.**

- `Z_{δ,t,ε} ≤ Z` pathwise, so any lower bound on `P(Z_{δ,t,ε} > 0)` bounds `P(Z > 0)`.

### 8.11 Ding–Sun: the conditional first moment

- **First moment** (`dingSun_conditional_first_moment`): for every `α ∈ J_DS`,
  `liminf_{δ↓0} liminf_{t↑∞} liminf_{N} P(N^{−1} log E(Z_{δ,t,ε} | 𝔉) ≥ G⋆(α) − η) > 0`, where
  `η = η_{M,N,δ,t,ε}` is an error term with
  `limsup_{δ↓0} limsup_{t↑∞} limsup_{ε↓0} limsup_{N, M/N→α} |η| = 0` (DS, (8)). This is DS,
  Theorem 1.4, (9), which is stated there for every `α ∈ (α_lb, α_ub)`; the restriction to
  `J_DS` comes from the added hypothesis of §8.10. Route: DS, Sections 3 (change of measure,
  Proposition 3.2), 4 (probabilities given the row constraints, Propositions 4.1–4.2,
  Corollaries 4.3–4.4) and 6 (volume of the slices, Proposition 6.1 via §8.8, Propositions
  6.2 and 6.4, Lemma 6.3), which identify the rates
  `H⋆ = −ψ(1 − q) + E log(2 ch(√ψ G))` (DS, (34)) and
  `P⋆ = ψ(1 − q)/2 + α E log Ψ((κ − √q G)/√(1 − q))` (DS, (35)) at `(q⋆, ψ⋆)`, with
  `G⋆ = H⋆ + P⋆`.

*Needs:* §8.4, §8.5, §8.8, §8.10.

**Checks.**

- `H⋆ + P⋆ = kmEntropy 0 α q⋆ ψ⋆`: the terms `−ψ(1 − q)` and `ψ(1 − q)/2` combine to
  `−ψ(1 − q)/2`.

### 8.12 Ding–Sun: the second moment and Condition 1.2

All functions below are evaluated at `κ = 0`, `α = α⋆`, `q = q⋆ = q_{α⋆}`, `ψ = ψ⋆ = ψ_{α⋆}`
(DS, (36)–(48)); `m = th H`.

- `dingSunPair H D`: the law on `{−1, 1}²` with matrix
  `(1/4)[[(1 + m)² + D, 1 − m² − D], [1 − m² − D, (1 − m)² + D]]` (DS, (36)), and
  `dingSunPairEntropy H D`, written `Γ(H, D)`, its Shannon entropy.
- `dingSunD H A = (A² − 1)(1 − m²)²/((A² + m² − A²m²)^{1/2} + 1)²` for `A ≥ 0` (DS, (37));
  equivalently `(1 − m²)(Δ − 1)/(Δ + 1)` with `Δ = (A² + m² − A²m²)^{1/2}`.
- `dingSunL A = E[dingSunD (√ψ G) A]/(1 − q)` (DS, (38)), strictly increasing on `[0, ∞)` from
  `dingSunL 0 = λ_min = −E[(1 − |th(√ψ G)|)²]/(1 − q) ∈ (−1, 0)` towards `1` as `A → ∞` (DS, (39)
  and Lemma 6.3); `A(λ)` is its inverse, from `[λ_min, 1)` to `[0, ∞)`.
- `dingSunH λ = −2H⋆ + E Γ(√ψ G, dingSunD (√ψ G) (A(λ)))` (DS, (40)).
- With `ξ_{q,z} = (κ − √q z)/√(1 − q)` (DS, (42)) and `p_ξ(x) = φ(x) 1{x ≥ ξ}/Ψ(ξ)` (DS, (2)),
  `dingSunI s λ = α E_z ∫ log Ψ((ξ_{q,z} − λν)/(1 − λ²)^{1/2} − ℰ(ξ_{q,z}) s/(ψ(1 − q))^{1/2})
  p_{ξ_{q,z}}(ν) dν` (DS, (43)).
- `dingSunP λ = −P⋆ + ψ(1 − q)(1 − λ)/(2(1 + λ)) + dingSunI 0 λ` (DS, (44)).
- `dingSunB λ s = s²/2 − (ψ(1 − q))^{1/2} s ((1 − λ)/(1 + λ))^{1/2} + dingSunI s λ −
  dingSunI 0 λ` and `dingSunA λ = inf_s dingSunB λ s` (DS, (45)).
- `dingSunRate λ = dingSunH λ + dingSunP λ + dingSunA λ` on `[λ_min, 1)`, the function `S⋆` of
  DS, (48).
- **Facts** (`dingSunRate_zero`, `dingSunA_nonpos`, `tendsto_deriv_dingSunRate_one`):
  `dingSunH 0 = 0`, `dingSunP 0 = 0`, `dingSunA ≤ 0` with `dingSunA 0 = dingSunA' 0 = 0`
  (convexity in `s` of `dingSunB`, DS, Lemma 5.7, and the fixed-point relation (3)); hence
  `S⋆(0) = 0`; `S⋆(λ) → 0` and `S⋆'(λ) → +∞` as `λ ↑ 1` (DS, proof of Theorem 1.4, Section 7);
  `dingSunH' λ = −(1 − q⋆) log A(λ)/2`.
- `DingSunCondition`: `S⋆(λ) < 0` for every `λ ∈ [λ_min, 1) ∖ {0}`, and `S⋆''(0) < 0` (DS,
  Condition 1.2, in the form of the journal version as reported by Sh, Sections 2 and 4; the arXiv
  version states only the first clause). The journal version has a third clause,
  `lim_{λ↑1} S⋆'(λ) > 0` (Sh, Sections 2 and 4). It is omitted here because it holds
  unconditionally: DS prove `S⋆'(λ) → +∞` as `λ ↑ 1` (the Facts above).
- **Second moment** (`dingSun_conditional_second_moment`): under `KMContraction 0`,
  `AlmeidaThouless 0` and `DingSunCondition` there is `α₁ ∈ J_DS` with `α₁ < α⋆` such that
  for `α ∈ (α₁, α⋆)`,
  `E(Z_{δ,t,ε}² | 𝔉) ≤ C {E(Z_{δ,t,ε} | 𝔉)}² + exp(2N G⋆(α) − N/C) + exp(N G⋆(α) + N η')`.
  Here `C = C(M, N, δ, t, ε) > 0` is `𝔉`-measurable and stochastically bounded as `N → ∞` with
  `M/N → α`, and `η' = η'_{M,N,δ,t,ε}` is a second error term with the property of `η` in §8.11
  (DS, Theorem 1.4, (10), where `C` is written `cst`, `η'` is written `ή`, and `α₁` is taken in
  `(α_lb, α⋆)`). Route: DS, Sections 5 (admissibility, Propositions 5.1 and 5.8, Lemmas 5.2–5.7,
  Corollaries 5.3 and 5.6), 6 (Proposition 6.4 for the pair counts), 7 (Lemmas 7.1, 7.3,
  Corollary 7.2) and the bound (47) on the pair rate by `2G⋆ + S⋆`.

*Needs:* §8.1, §8.2, §8.11; Tau Ceti `TauCeti.Probability.gaussianHazard`.

**Checks.**

- `dingSunD H 1 = 0`, so `A = 1` gives the product law of two independent spins with mean `m`,
  and `dingSunL 1 = 0`: `λ = 0` is the independent pair.
- As `A → ∞`, `dingSunD → 1 − m²`, the off-diagonal entries of `dingSunPair` vanish, and
  `dingSunL → E[1 − th²(√ψ G)]/(1 − q) = 1` by `q = kmP ψ`: `λ = 1` is the diagonal pair.
- At `A = 0`, `dingSunD = −(1 − |m|)²`, matching `λ_min` in (39).

### 8.13 Ding–Sun: the lower bound

- **DS lower bound** (`liminf_measure_criticalNumber_ge`): for Gaussian rows, `κ = 0`, under
  `KMContraction 0`, `AlmeidaThouless 0` (the added hypothesis of §8.10) and
  `DingSunCondition`, for every `α < α⋆(0)`,
  `liminf_N P(M_N(0)/N ≥ α) > 0` (DS, Theorem 1.1). Route: DS, proof of Theorem 1.1 from
  Theorem 1.4: conditional Paley–Zygmund for `Z_{δ,t,ε}` given `𝔉`, with (9) and (10), for
  `α ∈ (α₁, α⋆)`, and monotonicity in `α` below `α₁`.
- **With high probability** (`tendsto_measure_criticalNumber_ge`): under the same hypotheses,
  `P(M_N(0)/N ≥ α) → 1` for every `α < α⋆(0)`. Route: §7.5 (a sharp threshold sequence
  `α_N`): a probability bounded away from `0` at load `α` forces `α ≤ α_N + ε` eventually, hence
  probability tending to `1` at every load below `α − 2ε`.

*Needs:* §7.5, §8.11, §8.12; Tau Ceti
`TauCeti.one_sub_sq_mul_sq_integral_le_integral_sq_mul_measureReal_lt`.

**Checks.**

- The upgrade to high probability uses only the existence of a sharp threshold sequence, not its
  value.

### 8.14 Huang: the perturbed TAP free energy and the planted reduction

H works at general `κ`, at `M = ⌊α⋆N⌋`, with auxiliary Gaussian disorder `(ġ, ĝ)`.

- `huangTAP ε`: the perturbed TAP free energy `F^ε_TAP(m, n)` of H, (24) (written `ℱ^ε_TAP`
  in H), built from the
  perturbed functions `th_ε(x) = th x + εx` and `F_{ε,ϱ}`, `F^{ε,ϱ}` (H, (18)–(19)), the
  perturbed fixed point `(q_ε, ψ_ε)` (H, Proposition 4.1, Lemma 4.2), and the perturbed AMP
  (H, (20)–(23)).
- `huangPlanted ε m n`: the planted law (H, Definition 4.3), the law of `(W, ġ, ĝ)` conditioned on
  `∇F^ε_TAP(m, n) = 0`; and the sets `𝒯_{ε,υ}`, `𝒮_{ε,υ}` of H, (26)–(27), images of products of
  Wasserstein balls.
- **Structure** (`huangTAP_strongly_convex`, `huangTAP_hessian_bound`): strong convexity in `n`
  (H, Proposition 4.6) and the Hessian bound `C_reg` (H, Proposition 4.7); the properties
  (a)–(d) of H, Proposition 4.8 for the late AMP iterates; the bounded continuous density of
  `∇F^ε_TAP` (H, Lemma 4.14, proved in H, Section 4.7); the planted conditional law (H, Lemmas
  4.16–4.17, Corollary 4.18, Fact 4.20).
- **Planted reduction** (`huang_planted_reduction`): for every `(W, ġ, ĝ)`-measurable event `𝒱`
  and `ε, υ > 0` there is `C(ε, υ)` with
  `P(𝒱) ≤ C sup_{(m,n) ∈ 𝒮_{ε,υ}} P^{m,n}_{ε,Pl}(𝒱)^{1/2} + o_N(1)` (H, Lemma 3.8). Route: H,
  Lemmas 4.13 (a critical point in `𝒮_{ε,υ}` exists with high probability, by §8.7 and
  Proposition 4.8) and 4.15 (`E|Crt_υ| ≤ 1 + o(1)`, by the conditioning lemma of §8.7 and the
  determinant estimate of §8.15), then the upper bound of §8.7 with Cauchy–Schwarz.

*Needs:* §8.2, §8.4, §8.6, §8.7.

**Checks.**

- With `ε = 0`, `th_ε = th` and the TAP equations of H, (16), are the fixed points of the AMP map
  of §8.5.

### 8.15 Huang: local concavity and the determinant

- **Local concavity via Gordon's inequality** (`huangTAP_locally_concave`): under
  `HuangSpectral κ`, with high probability `∇²_⋄F^ε_TAP ≼ −C_spec I_N` on a ball of radius
  `r₀√N` around a late AMP iterate (H, Proposition 4.8(d), proved in H, Section 6: Lemmas 6.1, 6.3,
  6.4, 6.6, Proposition 6.7 bounding `λ_max(A₁ + WᵀA₂W/N)` by Gordon's comparison conditional on the
  AMP iterates (Lemmas 6.8–6.9), Propositions 6.13–6.14; planted versions Propositions
  6.16–6.20). Route of Proposition 6.7: condition on the AMP σ-field by §8.4, write the
  remaining randomness as `Π⊥ W̃ Π⊥`, and apply Gordon's min–max inequality to the quadratic form;
  the bound reduces to the scalar function `λ(z)` of `HuangSpectral` (H, Lemma 3.5).
- **Determinant concentration** (`integral_log_abs_det_concentration`): H, Lemma 4.9 via
  Lemmas 6.21–6.23: `|det ∇²_⋄F^ε_TAP| = |det X|` for the matrix `X` of H, (76); with high
  probability `X` has no eigenvalue in `[−τ, τ]` (Lemma 6.22); and `tr f(X)` with
  `f = log max(|·|, τ)` is a Lipschitz function of the Gaussian disorder, so it concentrates with
  tail `2e^{−t²/(8L²)}` (H, Lemma 6.23, quoting GZ00, Lemma 1.2(b)). Route for Lemma 6.23: the
  Hoffman–Wielandt inequality makes `X ↦ tr f(X)` Lipschitz in Frobenius norm when `f` is
  Lipschitz; Gaussian concentration for Lipschitz functions finishes.

*Needs:* §8.4, §8.14; Tau Ceti `TauCeti.Probability.gordon`, `TauCeti.Probability.gordon_integral`,
`Matrix.IsHermitian.sum_sq_eigenvalues₀_sub_le_frobenius_norm_sub_sq`,
`TauCeti.Probability.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_stdGaussian`.

**Checks.**

- For `f` `L`-Lipschitz on `ℝ` and Hermitian `X, Y` of size `n`,
  `|tr f(X) − tr f(Y)| ≤ L √n ‖X − Y‖_F`, by Cauchy–Schwarz and Hoffman–Wielandt.
- Negative control: `f = log |·|` is not Lipschitz near `0`, which is why H truncates at `τ` and
  separately excludes eigenvalues in `[−τ, τ]` (Lemma 6.22).

### 8.16 Huang: the planted first moment and Condition 1.3

All quantities below are at `α = α⋆(κ)`, `(q₀, ψ₀) = (q_{α⋆}, ψ_{α⋆})`. Let `Ḣ ∼ N(0, ψ₀)` and
`Ĥ ∼ N(0, q₀)` (on separate spaces), `m̂ = th Ḣ`, `n̂ = kmF κ q₀ Ĥ`, and `ℋ` the binary entropy.

- `huangEnt Λ = E ℋ((1 + Λ(Ḣ))/2)` for measurable `Λ : ℝ → [−1, 1]` (H, (6)).
- `huangRate Λ s = s²ψ₀/2 + huangEnt Λ + α⋆ E log Ψ(V_s)` for `s ≥ 0`, with
  `V_s = (κ − (E[m̂Λ(Ḣ)]/q₀) Ĥ − (E[ḢΛ(Ḣ)]/ψ₀) n̂)/(1 − E[m̂Λ(Ḣ)]²/q₀)^{1/2} + s n̂` (H, (7)).
- `huangRate₂ λ₁ λ₂ = inf_{s ≥ 0} huangRate (Λ_{λ₁,λ₂}) s` with
  `Λ_{λ₁,λ₂}(x) = th(λ₁x + λ₂ th x)` (H, (8)), an infimum in the extended reals.
- `HuangCondition κ`: `huangRate₂ λ₁ λ₂ ≤ 0` for all real `λ₁, λ₂` (H, Condition 1.3).
- **Facts** (`huangRate₂_one_zero`): the supremum of `huangRate₂` is attained, and at
  `(λ₁, λ₂) = (1, 0)` the value is `0` with zero gradient (H, Lemma 2.5).
- **Planted first moment** (`huang_planted_first_moment`): under `HuangCondition κ` (and
  `KMContraction κ`, `AlmeidaThouless κ`, `HuangSpectral κ`), for every `δ > 0` there are
  `ε, υ > 0` with `sup_{(m,n) ∈ 𝒮_{ε,υ}} E^{m,n}_{ε,Pl}[Z_N(W)] ≤ e^{δN}` (H, Proposition 3.9).
  Route: H, Section 7, Propositions 7.1, 7.5, 7.9, 7.11, 7.16 and Lemmas 7.2–7.4, 7.6–7.8, 7.10,
  7.12–7.15, 7.17, with the local analysis of H, Section 7.5, near `(1, 0)`.

*Needs:* §8.1, §8.2, §8.6, §8.14.

**Checks.**

- `huangEnt` of `Λ ≡ 0` is `log 2` and of `Λ = ±1` is `0`.
- `Λ_{1,0} = th`, the profile of the TAP magnetizations themselves.
- For `κ ≥ 0`, `huangRate₂ 0 0 = −∞`: for `Λ ≡ 0`, `V_s = κ + s n̂` with `n̂ > 0`, and
  `log Ψ(x) = −x²/2 − log x + O(1)` as `x → ∞`. The terms in `s²` cancel because
  `ψ₀ = α⋆ E n̂²`, and what remains is at most `−α⋆ E log(s n̂) + O(1)`, which tends to `−∞`.

### 8.17 Huang: the upper bound

- **Few solutions at `α⋆`** (`measure_partition_le_exp`): under the hypotheses of §8.16,
  `P(Z_N(W) ≤ e^{δN}) → 1` for every `δ > 0`, with `M = ⌊α⋆N⌋` (H, Proposition 3.10). Route:
  Markov's inequality inside the planted reduction of §8.14 and Proposition 3.9.
- **Upper bound** (`tendsto_measure_criticalNumber_ge_zero`): for every `κ ≥ 0` (the range where
  §8.2 defines `α⋆(κ)` unconditionally), under `KMContraction κ`, `AlmeidaThouless κ`,
  `HuangSpectral κ` and `HuangCondition κ`, for every `α > α⋆(κ)`,
  `P(M_N(κ)/N ≥ α) → 0` (H, Theorem 3.6; Theorem 1.2 at `κ = 0`). Route (H, Section 3.3): add
  `(α − α⋆)N` independent rows; each configuration survives them with probability
  `Ψ(κ)^{(α−α⋆)N}`, which beats `e^{δN}` for `δ < (α − α⋆) log(1/Ψ(κ))/2`. H's proof of
  Theorem 3.6 writes `Φ(κ)` in both places where this probability `Ψ(κ)` occurs. `Φ` is not
  defined in H, and with the usual meaning, the Gaussian distribution function, the identity
  `P(⟨g, x⟩/√N ≥ κ) = Φ(κ)` would be false for `κ ≠ 0`: at `κ = 1` the left side is
  `Ψ(1) ≈ 0.1587`, while `Φ(1) ≈ 0.8413`. The roadmap uses `Ψ(κ)`.

*Needs:* §7.1, §8.14, §8.15, §8.16.

**Checks.**

- For `κ = 0`, `Ψ(0) = 1/2`, and the admissible `δ` is `(α − α⋆)(log 2)/2`.

### 8.18 The capacity at zero margin

- **The capacity theorem, conditional** (`tendsto_criticalNumber_div_krauthMezard`): assume
  `KMContraction 0`, `AlmeidaThouless 0`, `HuangSpectral 0`, `DingSunCondition` and
  `HuangCondition 0`. For Gaussian rows, `M_N(0)/N → α⋆(0)` in probability. The same holds for
  rows with i.i.d. entries of mean `0`, variance `1` and subgaussian moment generating function
  (NS, Assumption 1.1), in particular for Bernoulli `±1` rows (Sh, Theorem 1.1, which combines
  DS, Theorem 1.1, H, Theorem 1.2 and NS, Theorems 1.9 and 1.11). Route: §8.13 and §8.17 give the
  two tails for Gaussian rows; §7.6 transfers the limit.
- **Identification of the variational capacity** (`isingVariationalCapacity_eq_krauthMezard`):
  under the same hypotheses, `isingVariationalCapacity [0, ∞) = α⋆(0)`. Route: both are limits
  in probability of `M_N(0)/N` (§7.8 and the previous item).

*Needs:* §7.6, §7.8, §8.13, §8.17.

**Checks.**

- The five hypotheses are explicit inequalities about functions of at most two real variables
  and Gaussian integrals. At `κ = 0` all of them have interval-arithmetic certificates, which
  this roadmap does not reproduce. `KMContraction 0` is DS, Proposition 1.3, whose rectangle
  Sh, Section 3 re-certifies. `DingSunCondition` is certified by Sh, Section 4, and
  `HuangCondition 0` by Sh, Sections 5–6. `AlmeidaThouless 0` and `HuangSpectral 0`
  (H, Conditions 3.3 and 3.4) are certified by H, Appendix B (Claims B.7 and B.8), as Sh,
  Section 7 records.

### Dependencies

This block collects the *Needs:* paragraphs of the layer.

§8.1 needs §1.4, with Tau Ceti. §8.2 needs §8.1, with Mathlib. §8.3 needs only Tau Ceti. §8.4 needs
§8.3, with Mathlib and Tau Ceti. §8.5 needs §1.4, §8.2 and §8.4, with Tau Ceti. §8.6 needs §8.3 and
§8.4. §8.7 needs GaussianFieldsSupremaAndExcursions §5.3, with Mathlib and Tau Ceti. §8.8 needs only
Mathlib. §8.9 needs §7.5, §7.8, §8.3, §8.4 and §8.8, with Tau Ceti. §8.10 needs §8.1, §8.2, §8.4 and
§8.5. §8.11 needs §8.4, §8.5, §8.8 and §8.10. §8.12 needs §8.1, §8.2 and §8.11, with Tau Ceti. §8.13
needs §7.5, §8.11 and §8.12, with Tau Ceti. §8.14 needs §8.2, §8.4, §8.6 and §8.7. §8.15 needs §8.4
and §8.14, with Tau Ceti. §8.16 needs §8.1, §8.2, §8.6 and §8.14. §8.17 needs §7.1, §8.14, §8.15 and
§8.16. §8.18 needs §7.6, §7.8, §8.13 and §8.17.

## Corrections to the sources

Every target above uses the corrected statement. Each entry gives the evidence.

- T, (2.41), prints the coefficient `−(n + 1)` for the term of the fresh replica; differentiating
  `Z^{−n}` gives `−n`. Only absolute values enter T, (2.40), so the bound there stands (§3.2).
- T, (2.88), prints `α/2` for the coefficient `α` and `E(θ′z) = 1/√q` for `1/(2√q)`, where
  `θ′ = z/(2√q) − ξ/(2√(1 − q))`. The two misprints cancel (§3.4).
- T, Theorem 2.5.3, gives the variance of the free-energy fluctuations as `v_X − qr`; it is
  `v_X + α v_Y − qr`. For `u(w) = λw` the pressure is `N⁻¹ Σ_i log cosh(λ√α w_i)`, whose variance
  is exactly `v_X/N`, while `α v_Y = qr` (§3.6).
- T, Section 2.4, uses the differentiability of `α ↦ (q(α), r(α))` without proof; Theorem 2.4.1
  gives only existence and uniqueness. §3.3 proves the needed Lipschitz bound.
- T, Proposition 3.3.3, as printed with the lower bound `c ≥ c₀` only, fails for the bound on
  `1/(ρ − q)`: for `u = 0`, `1/(ρ − q) = 2c`, unbounded in `c` (§4.4).
- T, Section 2.1, says that the binary and spherical perceptrons return in "Chapter 8 and
  Chapter 9 respectively" of Volume II; Volume II treats the sphere in Chapter 8 and the cube in
  Chapter 9.
- AT, Proposition 1, claims `GD(0.847) < −log 2 − 0.002`. Since `E log Ψ(G) = −1`,
  `GD(0.847, 1/2) + log 2 = −0.0004264…`, and the minimum over `q` gives
  `GD(0.847) + log 2 = −0.000445`, so the claimed margin `0.002` fails. The theorem survives with
  the true margin, and §7.7 states the bound `α > (1 + log 2)/2`.
- H, (14), prints the last term as `−α E log Ψ(…)`; it is `+α E log Ψ(…)`, as in H, (7), DS, (4),
  and Na, (4). At `q = ψ = 0`, `κ = 0` the printed sign gives `log 2 + α log 2 > 0` for every `α`
  instead of the annealed entropy `(1 − α) log 2` (§8.1).
- H, proof of Theorem 3.6, writes `Φ(κ)` where the probability `Ψ(κ) = P(G ≥ κ)` is meant; at
  `κ = 1`, `Ψ(1) ≈ 0.1587` and `Φ(1) ≈ 0.8413` (§8.17).
- DS, Theorem 1.1, assumes only Condition 1.2, but its proof uses the convergence of the
  approximate message passing iterates (DS, Remark 2.2(a) and (53)), which needs the
  Almeida–Thouless condition at the load being run (H adds it as Condition 3.3). §8.10 adds
  `AlmeidaThouless 0` to the hypotheses of the lower bound.
- NS, Theorem 1.7, as printed without the factor `N⁻¹`, is false: in the abstract model take
  `Θ_k ≡ Y_k` with `Y_k` independent and uniform on `[1/2, 1]`; for `M = αN` with
  `α < 1 − δ/log 2` the truncation is inactive and `Var(log_{Nδ} Z) = M Var(log Y_1)`, of order
  `N`. NS, Proposition 5.5, proves the normalized form, which §7.5 states.
- NS, Proposition 3.2, writes `|J⋆| = Nγ`; since `J⋆ ⊆ [L]` this is impossible when `Nγ > L`, and
  the proof of NS, Proposition 3.8, uses `Lγ` (§7.4).
- St2, Theorems 2 and 4, describe the pattern matrix as having "`{−1, 1}` i.i.d. standard normal
  components"; the proofs use Gaussian entries through Gordon's comparison, so "`{−1, 1}`" is a
  misprint.
- AL, Theorem 1.2(ii), is stated for `α > 2`; the conclusion `κ_N → κ_c(α)` holds for every
  `α > 0` (§6.12).

## Scope and ownership

This roadmap owns:

- random perceptrons on the cube and on the sphere, with Gaussian patterns, and with subgaussian or
  random-sign patterns where a section says so: their pressure, Gibbs laws, solution sets and
  critical numbers;
- Cover's function-counting theorem and Wendel's theorem, which ThresholdFunctionsAndMargins
  leaves out of its scope;
- Gordon's comparison inequality with a threshold for each index and a shift, in the form that
  Gardner's capacity needs (§2.2);
- the replica-symmetric theory of the Ising perceptron at small load, the Shcherbina–Tirozzi model
  and Gardner's volume formula;
- the variational formulas for the free energy of the Ising and spherical perceptrons, the
  Crisanti–Sommers entropy of the sphere, and the tools on arrays and cascades that they need
  beyond SherringtonKirkpatrickModel (§§5.8–5.12);
- the spherical capacity and the volume of the solution set at every margin, including negative
  margins, and Šidák's inequality for Gaussian vectors (§6.2), which no other roadmap states;
- the capacity of the Ising perceptron: the sharp threshold sequence, universality, the bound of
  Altschuler–Tikhomirov, and the conditional theorems of Ding–Sun and Huang;
- approximate message passing for rectangular Gaussian matrices with its state evolution, the
  Kac–Rice upper bound for nondegenerate zeros, and the integro-local limit theorem for triangular
  arrays, at the generality that Layer 8 needs. No other roadmap supplies them.

Left to other roadmaps and to the libraries:

- spins and the overlap of Ising configurations are SherringtonKirkpatrickModel §1.1, and Gibbs
  laws of an energy on a finite set are Tau Ceti's `TauCeti.gibbs`;
- the Gaussian comparison principle is Tau Ceti's
  `integral_le_integral_multivariateGaussian_of_sum_nonneg`, and Gordon's inequality with one
  common threshold, in tail and expectation form, is Tau Ceti's `gordon` and `gordon_integral`
  (GaussianComparisonInequalities §§3.1–3.2);
- the Efron–Stein, Poincaré and logarithmic Sobolev inequalities, the Mills ratio and the Gaussian
  hazard rate, Sudakov's minoration and the Borell–TIS inequality are Tau Ceti's; sub-exponential
  inequalities, nets of rectangular matrices and Lindeberg replacement are RandomMatrices (§2.1,
  §§2.4–2.5);
- Kac's counting formula is Tau Ceti's, and the Kac–Rice upper bound
  `lintegral_encard_levelSet_le` is GaussianFieldsSupremaAndExcursions §5.3; the Gaussian Kac–Rice
  formula of GaussianFieldsSupremaAndExcursions §5.4 needs a jointly Gaussian gradient and
  Hessian, which §8.7 does not have;
- Brownian motion, the stochastic integral, Itô's formula and stochastic differential equations
  are StochasticCalculus (§1.1, §3.3, §5.1, §9.1);
- exchangeable Gram arrays, the Ghirlanda–Guerra identities, Ruelle cascades, ultrametricity and
  the perturbation of the Hamiltonian are SherringtonKirkpatrickModel (Layers 3–6);
- the perceptron algorithm and Novikoff's mistake bound are OnlineLearningAndLittlestoneDimension;
  single threshold functions and margins are ThresholdFunctionsAndMargins; the Hopfield model is
  HopfieldModelThermodynamics; local limit theorems for sums of independent identically
  distributed variables are LocalLimitTheorems.

Not treated here:

- the symmetric binary perceptron, with constraints `|S_k| ≤ κ`: its capacity, sharp threshold,
  frozen solutions and the logarithmic fluctuations of its partition function (Aubin–Perkins–
  Zdeborová; Perkins–Xu; Abbe–Li–Sly; Sah–Sawhney; Altschuler);
- algorithms that find solutions, and the overlap gap property;
- teacher–student perceptrons and generalized linear models;
- the computer-assisted verification of the numerical conditions of Ding–Sun and Huang (Shmalo).
  Layer 8 states the conditions as hypotheses;
- the Thouless–Anderson–Palmer description of the Gibbs measure at small load (T, Research
  Problem 2.5.6);
- the Hamilton–Jacobi formulation of perceptron free energies (Chen–Mourrat);
- the Shcherbina–Tirozzi model with Gaussian spins at every load (Talagrand's Research Problem
  3.1.2, answered by FS, Theorem 1.4), which needs the variational formula for unbounded
  Lipschitz potentials (FS, Theorem 1.1);
- the isostatic jamming and full replica symmetry breaking of the negative spherical perceptron
  beyond §6.12 (AL, Part I);
- patterns with `±1` entries, except where a section proves universality;
- the replica method of the physics literature, which is not used.

### Related formal work

The public repository
[anhhuyalex/LML](https://github.com/anhhuyalex/LML/tree/9a4e143adaf57ef0eef5719085739f50d35cf318)
(Apache-2.0; revision `9a4e143ada`, Lean 4 with Mathlib) contains proofs of much of Layers 1, 3, 4
and 5, under `LeanMachineLearning/SpinGlasses` and `LeanMachineLearning/ForMathlib`. It can serve
as a guide to proofs and as a source of code. Its definitions differ from those above: it uses
`N + 1` spins, the counting measure on the cube, and Talagrand's signs.

- `SpinGlasses/Talagrand/Perceptron` covers Talagrand's Chapter 2: §§1.1–1.3 for the cube (the
  fields of fixed configurations, the first moment at `κ = 0`, the exponential penalty and the
  bounds on the pressure) and §§3.1–3.7. The integration by parts of §1.4 is in
  `ForMathlib/Probability/Gibbs/Gaussian` and `ForMathlib/Probability/Gibbs/Replica*.lean`, and
  the decorrelation of §3.7 in `SpinGlasses/Talagrand/SpinDecorrelation`. The convergence in
  distribution of §3.6 is not formalized there; the bounds on the moments are.
- `SpinGlasses/Talagrand/ShcherbinaTirozzi`, with
  `ForMathlib/Analysis/Convex/PrekopaLeindler.lean`,
  `ForMathlib/Analysis/Convex/LogConcaveMarginal.lean` and
  `ForMathlib/Probability/Moments/LogConcave/Concentration.lean`, covers §§4.1–4.5. §4.6 and §4.7 go
  beyond Talagrand's first volume and are not formalized there.
- `SpinGlasses/Perceptron/ParisiFormula`, with `SpinGlasses/Panchenko/ParisiFormula` and
  `ForMathlib/Probability/Exchangeable`, covers §§5.1–5.15, the upper bound of §5.20, the
  integration by parts of §5.16 without OAI-I, Proposition 6.2, and the finite-size estimates of
  §1.3. §§5.17–5.19, §5.21 and §5.22 are not formalized there.
- Layers 2, 6, 7 and 8 have no counterpart there, except the first moment of §1.2.

The repository
[openai/math](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2)
(Apache-2.0; revision `25d68c071b`) holds the two OpenAI manuscripts cited as OAI-I and OAI-S, and
Lean code that its scope document `lean/docs/222.md` describes. It states and proves the
variational formula of OAI-S, Theorem 1, for bounded continuous potentials (module
`OAI.Probability.Perceptron.Main`, against the statement
`lean/ComparatorChallenges/PerceptronFreeEnergy.lean`), and OAI-S, Proposition 4
(`OAI.SphericalPerceptron.spherical_linear_field_formula`), which are §6.8 and §6.4 here. For the
Ising perceptron it formalizes only the finiteness of the variational value
(`lean/ComparatorChallenges/IsingFiniteness.lean`), part of §5.4. Its statements use `N + 1`
coordinates and `⌊α(N + 1)⌋` patterns. It is cited as a source of code, not as a check of these
targets.
## Exact supplier contracts

### From Mathlib

- Gaussian laws: `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.stdGaussian`,
  `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.map_pi_eq_stdGaussian` and
  `ProbabilityTheory.stdGaussian_map` (the standard Gaussian law on `EuclideanSpace ℝ (Fin N)` is
  the product law and is invariant under linear isometries),
  `ProbabilityTheory.gaussianReal_conv_gaussianReal`, `ProbabilityTheory.mgf_gaussianReal`,
  `ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum` (the central limit theorem).
- The sphere: `MeasureTheory.Measure.toSphere`, `MeasureTheory.Measure.volumeIoiPow` and
  `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` (polar coordinates); together
  with `Real.Gamma` and `Stirling.stirlingSeq` for the normalising constants.
- Laws and measures: `ProbabilityTheory.uniformOn`, `MeasureTheory.Measure.infinitePi`,
  `MeasureTheory.Measure.tilted` and `isProbabilityMeasure_tilted`, `ProbabilityTheory.Kernel`,
  `MeasureTheory.ProbabilityMeasure` with
  `MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto` (the portmanteau
  theorem), `MeasureTheory.ext_of_generate_finite`, `MeasureTheory.charFun` and
  `MeasureTheory.Measure.ext_of_charFun`, `VectorFourier.fourierIntegral`,
  `ProbabilityTheory.poissonMeasure` and `ProbabilityTheory.poissonMeasure_conv_poissonMeasure`,
  `ProbabilityTheory.cdf`, `ProbabilityTheory.cgf`, `InformationTheory.klDiv`,
  `MeasureTheory.Measure.addHaar_submodule` (a proper subspace is Lebesgue-null).
- Independence and concentration: `ProbabilityTheory.iIndepFun`,
  `ProbabilityTheory.measure_sum_ge_le_of_iIndepFun` (Hoeffding),
  `ProbabilityTheory.HasSubgaussianMGF` and `ProbabilityTheory.HasSubgaussianMGF.neg`,
  `ProbabilityTheory.measure_sum_ge_le_of_hasCondSubgaussianMGF` (Azuma–Hoeffding),
  `ProbabilityTheory.meas_ge_le_variance_div_sq` (Chebyshev),
  `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (Markov), `MeasureTheory.condExp`,
  `MeasureTheory.TendstoInMeasure`, `MeasureTheory.measure_limsup_atTop_eq_zero` (the first
  Borel–Cantelli lemma), `ProbabilityTheory.IsBrownianReal`.
- Integration: `MeasureTheory.integral_mono`, `MeasureTheory.integral_prod`,
  `MeasureTheory.Integrable.integral_eq_integral_meas_le` (the layer-cake formula),
  `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg` (Hölder),
  `MeasureTheory.tendsto_integral_of_dominated_convergence`, `MeasureTheory.lintegral_iSup`
  (monotone convergence), `MeasureTheory.lintegral_liminf_le` (Fatou),
  `MeasureTheory.measurePreserving_piCongrLeft`,
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (differentiation under the integral).
- Convexity and real analysis: `ConvexOn.map_integral_le` (Jensen), `ConvexOn.slope_mono`,
  `geometric_hahn_banach_compact_closed`, `IsCompact.exists_isMinOn`,
  `ContractingWith.fixedPoint`, `HasStrictFDerivAt.implicitFunction`, `ImplicitFunctionData` and
  `HasStrictFDerivAt.to_localInverse` (the implicit and inverse function theorems),
  `LipschitzOnWith.extend_real` (McShane extension), `Metric.infDist`,
  `Monotone.countable_not_continuousAt`, `exists_hasDerivAt_eq_slope` (the mean value theorem),
  `taylor_mean_remainder_lagrange`, `norm_le_gronwallBound_of_norm_deriv_right_le` (Grönwall),
  `polynomialFunctions_closure_eq_top` (Weierstrass), `Real.young_inequality_of_nonneg`,
  `abs_pow_sub_pow_le`, `Real.smoothTransition`, `Real.tanh`, `Real.log_two_lt_d9`, `EReal`.
- Linear algebra and counting: `LinearIndependent`, `Matrix.PosSemidef`, `Nat.choose`.

### From Tau Ceti

- `TauCeti.spin` (`TauCeti/Combinatorics/Optimization/QuadraticBinary/Basic.lean`): `−1` on `true`,
  `1` on `false`.
- `TauCeti.gibbs` and `TauCeti.gibbs_eq_tilted`
  (`TauCeti/Probability/Distributions/Gibbs/Basic.lean`): `gibbs U β` has mass proportional to
  `exp(−β U x)` and is a tilted measure; the Gibbs law of §1.1 on the cube is the image of
  `gibbs (−energy) 1`.
- Gaussian integration by parts:
  `TauCeti.Probability.integral_mul_eq_integral_deriv_gaussianReal` and
  `TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/IntegrationByParts/`); the moments
  `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal` and
  `TauCeti.Probability.isMomentDeterminate_gaussianReal`
  (`TauCeti/Probability/Distributions/Gaussian/Moments.lean`), with
  `MeasureTheory.ProbabilityMeasure.tendsto_of_tendsto_integral_pow_of_isMomentDeterminate`
  (`TauCeti/Probability/Moments/WeakConvergence.lean`); `TauCeti.Probability.mehler`.
- Gaussian conditioning: `TauCeti.Probability.condDistrib_multivariateGaussian`,
  `ProbabilityTheory.HasGaussianLaw.condDistrib_ae_eq_multivariateGaussian` and
  `ProbabilityTheory.HasGaussianLaw.indepFun_sub_affineMap`
  (`TauCeti/Probability/Distributions/Gaussian/Conditional/`);
  `TauCeti.Probability.continuous_multivariateGaussian`;
  `TauCeti.Probability.stdGaussian_absolutelyContinuous_volume`.
- Gaussian tails: `TauCeti.Probability.gaussianHazard`,
  `TauCeti.Probability.hasDerivAt_gaussianHazard`, `TauCeti.Probability.gaussianHazard_mul_sub_pos`
  and `TauCeti.Probability.gaussianHazard_mul_sub_lt_one` (the derivative `λ(λ − x)` of the hazard
  rate lies in `(0, 1)`), `TauCeti.Probability.strictAnti_millsRatio`,
  `TauCeti.Probability.strictConvexOn_millsRatio` and
  `TauCeti.Probability.strictConcaveOn_log_one_sub_cdf_gaussianReal`
  (`TauCeti/Probability/Distributions/Gaussian/MillsRatio.lean`);
  `TauCeti.Probability.mul_gaussianPDFReal_le_one_add_sq_mul_one_sub_cdf` and
  `TauCeti.Probability.one_sub_cdf_gaussianReal_lt_gaussianPDFReal_div`, the two Mills bounds
  (`TauCeti/Probability/Distributions/Gaussian/Cdf.lean`).
- The chi law: `TauCeti.Probability.chiMeasure` and `TauCeti.Probability.stdGaussian_map_norm`
  (`TauCeti/Probability/Distributions/Chi/`): the norm of a standard Gaussian vector.
- Concentration: `TauCeti.Probability.poincareInequality_stdGaussian`,
  `MeasureTheory.Measure.PoincareInequality.variance_le_of_lipschitzWith`,
  `TauCeti.Probability.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_stdGaussian` and
  `ProbabilityTheory.HasLaw.measureReal_abs_sub_integral_ge_le_of_lipschitzWith_pi` (a
  `K`-Lipschitz function of a standard Gaussian vector deviates from its mean by `t` with
  probability at most `2 exp(−t²/(2K²))`) (`TauCeti/Probability/Concentration/Poincare/`);
  `TauCeti.Probability.efronStein` (`TauCeti/Probability/Concentration/EfronStein.lean`);
  `TauCeti.one_sub_sq_mul_sq_integral_le_integral_sq_mul_measureReal_lt` (Paley–Zygmund).
- Gaussian comparison: `TauCeti.Probability.integral_le_integral_multivariateGaussian_of_sum_nonneg`
  (`TauCeti/Probability/Distributions/Gaussian/Interpolation.lean`): for positive semidefinite
  `S`, `T` and a `C²` function `F` with bounded second derivative, if
  `Σ_{i,j} (S − T)_{ij} ∂_i∂_j F ≥ 0` everywhere, then `∫ F dN(0, T) ≤ ∫ F dN(0, S)`.
- Suprema of Gaussian fields: `TauCeti.Probability.gordon` and
  `TauCeti.Probability.gordon_integral` (`TauCeti/Probability/Distributions/Gaussian/Gordon.lean`);
  `TauCeti.Probability.borell_tis_finite` and
  `TauCeti.Probability.hasSubgaussianMGF_sup'_sub_integral_multivariateGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/BorellTIS.lean`);
  `Matrix.PosSemidef.sudakov_minoration`.
- Log-concavity: `TauCeti.LogConcave`, `TauCeti.hasPrekopaLeindler_volume`,
  `TauCeti.LogConcave.lintegral_prod_right`, `TauCeti.LogConcave.setLIntegral_prod_right` and
  `Convex.logConcave_measure_preimage_prodMk` (Prékopa's theorem: marginals of log-concave functions
  are log-concave) (`TauCeti/MeasureTheory/Integral/PrekopaLeindler/Basic.lean`);
  `TauCeti.Probability.hasPrekopaLeindler_stdGaussian`.
- `TauCeti.convexOn_cgf` (`TauCeti/Probability/Moments/Convex.lean`);
  `TauCeti.ofReal_integral_sub_log_integral_exp_le_klDiv`, the Donsker–Varadhan inequality
  (`TauCeti/InformationTheory/KullbackLeibler/Variational.lean`).
- The area formula: `LipschitzWith.lintegral_normDet_fderiv_mul_eq_lintegral_tsum` and
  `TauCeti.integral_bump_eq_ncard_levelSet` (`TauCeti/MeasureTheory/Function/AreaFormula/`).
- `Matrix.IsHermitian.sum_sq_eigenvalues₀_sub_le_frobenius_norm_sub_sq`, the Hoffman–Wielandt
  inequality (`TauCeti/Analysis/Matrix/HoffmanWielandt.lean`).
- `MeasureTheory.TendstoInDistribution.comp_of_ae_continuousAt`, the continuous mapping theorem;
  `TauCeti.Probability.variance_of_hasLaw_map_cast_poissonMeasure`;
  `TauCeti.Probability.JointlyExchangeable`.

### From TauCetiRoadmap.SherringtonKirkpatrickModel

- §1.1, the overlap of two configurations of the cube; §1.2, Gaussian integration by parts for
  replicas; §1.3, interpolation and comparison.
- §3.2, the Dovbysh–Sudakov representation; §3.4, compactness and asymptotic Gibbs measures; §3.5,
  the Ghirlanda–Guerra identities.
- §4.2, marking a Poisson process and the Bolthausen–Sznitman invariance; §§4.3–4.5, Ruelle
  probability cascades, the overlap of two leaves and the identities for cascades.
- §5.1, positivity and the self-overlap; §5.4, ultrametricity; §§5.5–5.6, the law of one overlap
  determines the array, with existence and continuity.
- §§6.3–6.4, the perturbation and the identities on average over it.

### From TauCetiRoadmap.RandomMatrices

- §2.1, scalar inequalities and sub-exponential variables.
- §2.4, nets and the norms of rectangular Gaussian matrices.
- §2.5, Gaussian integration by parts and Lindeberg replacement.

### From TauCetiRoadmap.GaussianFieldsSupremaAndExcursions

- §5.3, Kac's counting formula and the Kac–Rice upper bound `lintegral_encard_levelSet_le` for
  the expected number of level points of a random field with a density.

### From TauCetiRoadmap.StochasticCalculus

- §1.1, the construction of Brownian motion; §3.3, the stochastic integral as a process; §5.1,
  Itô's formula; §9.1, strong solutions of stochastic differential equations.
## References

Sources are cited by tag and by their numbered statements. **Unrefereed preprint** marks a source
that has not been through peer review; such a source is cited for its statements and proofs, and
each target taken from it is proved here, not assumed.

- **T**: M. Talagrand, *Mean Field Models for Spin Glasses. Volume I: Basic Examples*, Ergebnisse
  der Mathematik und ihrer Grenzgebiete (3) 54, Springer, 2011, doi:10.1007/978-3-642-15202-3.
  Used: Chapter 2 (Sections 2.1–2.5, Research Problem 2.1.1), Chapter 3 (Sections 3.1–3.3),
  Appendix (A.17).
- **OAI-I**: OpenAI, *The free energy of the Ising random perceptron*, manuscript dated
  24 September 2026, in the repository github.com/openai/math, folder
  `preprints/The-free-energy-of-the-Ising-random-perceptron-September-24-2026/`. **Unrefereed
  preprint**, not on arXiv; the repository calls its manuscripts raw research data. Used:
  Sections 2–8, in particular Theorem 2.3, Proposition 5.1, Proposition 6.2, Theorems 8.3 and 8.5.
- **OAI-S**: OpenAI, *The free energy of the spherical random perceptron*, manuscript dated
  24 September 2026, same repository. **Unrefereed preprint.** Used: Theorem 1, Lemmas 1–3,
  Propositions 4–5, Sections 2–8 (the control representation of Section 3, the entropy formula of
  Section 4, the upper bound of Section 5, the overlap equation of Section 6, the cavity lower
  bound of Section 7, the extension to bounded continuous data of Section 8).
- **FS**: Y. Fu and J. Sohn, *Parisi formula for Ising and spherical perceptrons*,
  hexagon:2610.00154v1 (7 October 2026), https://hexagonmath.org/2610.00154v1. **Unrefereed
  preprint**, described by its authors as primarily AI-generated. Used: Theorems 1.1, 1.4, 1.7–1.9
  with (16)–(18) and (23), Section 6.3, Sections 8.4–8.5 (Propositions 8.6, 8.8 and 8.9, Lemma 8.7,
  (122)–(137)).
- **St**: M. Stojnic, *Another look at the Gardner problem*, arXiv:1306.3979 (17 June 2013).
  **Unrefereed preprint.** Used: (6)–(10), Theorems 1–2, Lemmas 1–4, Section 2.3.
- **ST**: M. Shcherbina and B. Tirozzi, Rigorous solution of the Gardner problem, *Comm. Math.
  Phys.* 234(3) (2003), 383–422; arXiv:math-ph/0112003. Used: (1.5)–(1.7), Theorems 1–3,
  Corollary 1, Lemma 4, Propositions 4–6. Its patterns have entries `±1`.
- **AT**: D. J. Altschuler and K. Tikhomirov, *A note on the capacity of the binary perceptron*,
  arXiv:2401.15092v1 (22 January 2024). **Unrefereed preprint.** Used: Theorems 2–3, (1)–(3),
  Proposition 1, which 7.7 replaces by a corrected computation.
- **Cover**: T. M. Cover, Geometrical and statistical properties of systems of linear inequalities
  with applications in pattern recognition, *IEEE Trans. Electronic Computers* EC-14(3) (1965),
  326–334. Used: Theorem 1, (20)–(22), Section V.
- **Wendel**: J. G. Wendel, A problem in geometric probability, *Math. Scand.* 11 (1962),
  109–111, doi:10.7146/math.scand.a-10655. Used: (1) and its proof.
- **Gordon**: Y. Gordon, Some inequalities for Gaussian processes and applications, *Israel J.
  Math.* 50 (1985), 265–289. The comparison inequality of 2.2, as St states it.
- **Gardner**: E. Gardner, The space of interactions in neural network models, *J. Phys. A* 21
  (1988), 257–270. The capacity `1/E((κ − G)₊²)`, derived by the replica method.
- **KM89**: W. Krauth and M. Mézard, Storage capacity of memory networks with binary couplings,
  *J. Phys. France* 50(20) (1989), 3057–3066. The prediction `α⋆`.
- **Tal99**: M. Talagrand, Self-averaging and the space of interactions in neural networks,
  *Random Structures Algorithms* 14(3) (1999), 199–213. Used: Proposition 2.3.
- **KR98**: J. H. Kim and J. R. Roche, Covering cubes by random half cubes, with applications to
  binary neural networks, *J. Comput. System Sci.* 56(2) (1998), 223–252.
- **X**: C. Xu, Sharp threshold for the Ising perceptron model, *Ann. Probab.* 49(5) (2021),
  2399–2415, doi:10.1214/21-AOP1511. Used: Theorem 1.1, for comparison.
- **NS**: S. Nakajima and N. Sun, Sharp threshold sequence and universality for Ising perceptron
  models, *Proceedings of SODA 2023*, 638–674, doi:10.1137/1.9781611977554.ch28; arXiv:2204.03469.
  Used: Sections 1–5, in particular Theorems 1.2–1.5, 1.7, 1.9, 1.11, Corollary 1.10, Theorem 4.1.
- **BNSX**: E. Bolthausen, S. Nakajima, N. Sun and C. Xu, Gardner formula for Ising perceptron
  models at small densities, *Proceedings of COLT 2022*, PMLR 178, 1787–1911; arXiv:2111.02855.
  Used: Proposition 1.1, Theorem 1.2, Proposition 1.4, Sections 6–7.
- **DS**: J. Ding and N. Sun, Capacity lower bound for the Ising perceptron, *Probab. Theory
  Related Fields* 193 (2025), 627–715, doi:10.1007/s00440-025-01364-x; extended abstract in
  *Proceedings of STOC 2019*, 816–827; arXiv:1809.07742. Used: Theorem 1.1, Condition 1.2,
  Proposition 1.3, Sections 2–7.
- **H**: B. Huang, Capacity threshold for the Ising perceptron, *Proceedings of FOCS 2024*,
  1126–1136, doi:10.1109/FOCS61266.2024.00074; arXiv:2404.18902. Used: Theorem 1.2, Condition 1.3,
  Conditions 3.1, 3.3, 3.4, Theorem 3.6, Sections 4–7, Appendices A–B.
- **Na**: S. Nakajima, Uniqueness of RS saddle point for Ising perceptron, arXiv:2512.23195v1
  (29 December 2025). **Unrefereed preprint.** Used: Theorems 1–3 and their proofs.
- **Sh**: Y. Shmalo, The storage capacity of the Ising perceptron: verification of the numerical
  conditions, arXiv:2607.11010v1 (13 July 2026). **Unrefereed preprint**, computer-assisted.
  Cited for the status of the conditions of DS and H, not as a target.
- **BM11**: M. Bayati and A. Montanari, The dynamics of message passing on dense graphs, with
  applications to compressed sensing, *IEEE Trans. Inform. Theory* 57(2) (2011), 764–785;
  arXiv:1001.3448. Used: Section 3, Theorem 2 and Lemma 1.
- **Bol14**: E. Bolthausen, An iterative construction of solutions of the TAP equations for the
  Sherrington–Kirkpatrick model, *Comm. Math. Phys.* 325(1) (2014), 333–366,
  doi:10.1007/s00220-013-1862-3. The conditioning method of 8.3–8.4.
- **JM13**: A. Javanmard and A. Montanari, State evolution for general approximate message passing
  algorithms, with applications to spatial coupling, *Inf. Inference* 2(2) (2013), 115–144.
- **GZ00**: A. Guionnet and O. Zeitouni, Concentration of the spectral measure for large matrices,
  *Electron. Comm. Probab.* 5 (2000), 119–136.
- **Bor16**: A. A. Borovkov, Refinement and generalization of the integro-local Stone theorem for
  sums of random vectors, *Teor. Veroyatn. Primen.* 61(4) (2016), 659–685. Stated in 8.8 in the
  form DS use.
- **Chatterjee 2006**: S. Chatterjee, A generalization of the Lindeberg principle, *Ann. Probab.*
  34(6) (2006), 2061–2076. Used: Theorem 1.1.
- **Mourrat 2021**: J.-C. Mourrat, Nonconvex interactions in mean-field spin glasses, *Probab.
  Math. Phys.* 2(2) (2021), 281–339; arXiv:2004.01679. Used: Section 4.
- **Panchenko 2015**: D. Panchenko, The free energy in a multi-species Sherrington–Kirkpatrick
  model, *Ann. Probab.* 43(6) (2015), 3494–3513. Synchronization.
- **CIM**: H.-B. Chen, V. Issa and J.-C. Mourrat, Free energy of non-convex multi-species spin
  glasses with centered Ising spins, arXiv:2606.16636. **Unrefereed preprint.** Used:
  Propositions 2.2 and 2.4.
- **Ho**: F.-H. Ho, A concavity theorem for the Parisi PDE, arXiv:2606.15432. **Unrefereed
  preprint.** Used: Theorem 1.8.
- **AL**: P. M. Aronow and P. Lopatto, *The negative spherical perceptron: capacity, isostatic
  jamming, and full replica symmetry breaking*, hexagon:2610.00019v1 (2 October 2026),
  https://hexagonmath.org/2610.00019v1, CC BY 4.0. **Unrefereed preprint**, labelled "Primarily
  AI-generated text" by its authors. Used: Section 1.1, (1.4)–(1.8); Theorems 1.1–1.4 and
  Corollary 1.5; Chapter 7, Lemmas 7.1–7.3 and (7.1)–(7.8).
- **MZZ**: A. Montanari, Y. Zhong and K. Zhou, Tractability from overparametrization: the example
  of the negative perceptron, *Probab. Theory Related Fields* 188 (2024), 805–910;
  arXiv:2110.15824v3, whose numbering is used here (version 2 numbers the same results
  Theorems 3.1–3.2). Used: Section 4, (13)–(18), Theorems 4.1–4.2; Section 7, (49)–(55).
- **St2**: M. Stojnic, *Negative spherical perceptron*, arXiv:1306.3980 (June 2013).
  **Unrefereed preprint.** Used: Theorems 2 and 4.
- **CM**: H.-B. Chen and J.-C. Mourrat, On Hamilton–Jacobi equations and perceptron models,
  arXiv:2611.20870. **Unrefereed preprint.** Used: Section 7.2 (the spherical entropy, its
  convexity and lower semicontinuity).
- **Tal06**: M. Talagrand, Free energy of the spherical mean field model, *Probab. Theory Related
  Fields* 134 (2006), 339–382. Used: (1.11), as quoted in OAI-S, Section 4.
- **Sid**: Z. Šidák, Rectangular confidence regions for the means of multivariate normal
  distributions, *J. Amer. Statist. Assoc.* 62 (1967), 626–633, doi:10.1080/01621459.1967.10482935.
  Used: Corollary 1, p. 628, as cited in FS, reference [33].
- **BD**: M. Boué and P. Dupuis, A variational representation for certain functionals of Brownian
  motion, *Ann. Probab.* 26 (1998), 1641–1659, doi:10.1214/aop/1022855876. Used: Theorem 3.1,
  the variational formula for `log E e^{F(W)}`, as cited in OAI-S, reference [4].
- **CS**: A. Crisanti and H.-J. Sommers, The spherical p-spin interaction spin glass model: the
  statics, *Z. Phys. B* 87 (1992), 341–354, doi:10.1007/BF01309287. The source of the entropy's
  name, as cited in OAI-S, reference [6].

Works named in the Scope as not treated here:

- B. Aubin, W. Perkins and L. Zdeborová, Storage capacity in symmetric binary perceptrons,
  *J. Phys. A* 52 (2019), 294003, doi:10.1088/1751-8121/ab227a.
- W. Perkins and C. Xu, Frozen 1-RSB structure of the symmetric Ising perceptron,
  arXiv:2102.05163.
- E. Abbe, S. Li and A. Sly, Proof of the contiguity conjecture and lognormal limit for the
  symmetric perceptron, arXiv:2102.13069.
- A. Sah and M. Sawhney, Distribution of the threshold for the symmetric perceptron,
  arXiv:2301.10701.
- D. J. Altschuler, Critical window of the symmetric perceptron, arXiv:2205.02319.
- D. Gamarnik, E. C. Kızıldağ, W. Perkins and C. Xu, Algorithms and barriers in the symmetric
  binary perceptron model, arXiv:2203.15667.
