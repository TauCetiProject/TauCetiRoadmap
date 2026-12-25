# Roadmap: Markov processes

**Summary.** A time-homogeneous Markov process on a metric space `E` is described by its Markov
semigroup `T(t)f(x) = E_x[f(X_t)]`, by the generator `A` of that semigroup, or by the martingale
problem: `f(X_t) − ∫_0^t g(X_s) ds` is a martingale for every pair `(f, g)` of `A`. This roadmap
builds the theory that connects the three descriptions, with conditions under which each determines
the law of the process, for processes with càdlàg paths in the Skorokhod space `D([0,∞);E)` with
its J1 topology, with Ethier and Kurtz as the main source. The paths take values in a Polish space
and need not be continuous: they may have jumps. The scope therefore goes beyond diffusion
processes, and includes jump diffusions, in particular Lévy processes, as well as
**piecewise-deterministic Markov processes** (PDMPs).

**Kolmogorov equations and non-local operators.** For a Feller semigroup `T` with generator `A`, the
**backward Kolmogorov equation** `∂ₜu = Au` governs observables `u(t, ·) = T(t)f` for `f ∈ D(A)`.
The **forward Kolmogorov equation** `∂ₜμ_t = A^* μ_t`, also called the **Fokker–Planck equation**,
governs the law `μ_t` of `X_t`. Its weak form
`∫ f dμ_t − ∫ f dμ_0 = ∫_0^t ∫ Af dμ_s ds` for `f ∈ D(A)` requires no density for `μ_t`.

On `ℝ^d`, the drift and diffusion terms at `x` involve the gradient and Hessian of `u` at `x`.
A Lévy-type generator with a nonzero jump kernel is a **non-local operator**. Its jump term
samples `u(t, x + y)` at possible jump destinations, so a Dirichlet problem on `U` can require
data outside the closure of `U`.

Headline theorems:

- **Feller processes.** Let `E` be locally compact and separable. Every Feller semigroup on
  `C₀(E)` (strongly continuous, positive, contracting, with conservative generator) is the
  semigroup of a strong Markov process with paths in `D([0,∞);E)`, for every initial law.
  Hille–Yosida: the closure of a linear operator on `C₀(E)` generates a strongly continuous
  positive contraction semigroup iff its domain is dense, it satisfies the positive maximum
  principle and `λ − A` has dense range for some `λ > 0`; the semigroup is Feller iff moreover
  `(1, 0)` is in the closure of the graph for bounded pointwise convergence.
- **Martingale problems.** If the one-dimensional laws of the solutions of a martingale problem are
  determined by the initial law, the solutions are unique and Markov, and, when the functions in
  the domain are continuous, those with paths in `D` are strong Markov if the solution depends
  measurably on the starting point; a martingale problem for a linear operator satisfying the
  positive maximum principle on a dense domain of `C₀(E)` has a solution with paths in `D` of the
  one-point compactification; well-posedness localizes. Adding jumps at a bounded rate preserves
  existence, and it preserves uniqueness for Feller generators and for diffusion operators.
- **Convergence.** If the initial laws converge and the processes stay in compact sets with high
  probability, convergence of generators (or of semigroups, or of martingale problems with a
  unique limit) gives convergence in law of the processes in `D([0,∞);E)`, including Markov
  chains run at speed `n` and processes on state spaces that change with `n`. Diffusion
  approximations and Kurtz's law of large numbers and central limit theorem for density-dependent
  population processes follow.
- **Jump processes and jump diffusions.** Jump processes with bounded and unbounded rates,
  explosion and the minimal process; Lévy-type generators, Courrège's theorem, Feller semigroups
  of Lévy generators, and well-posedness of martingale problems for jump diffusions.
- **Piecewise-deterministic Markov processes** (Davis). The process that follows a flow
  between random jumps, with jumps at a state-dependent rate and forced jumps at the active
  boundary; its strong Markov property, its extended generator with the boundary condition, the
  differential formula, expectations as solutions of the Poisson equation, the Feller property in
  the absence of an active boundary, and stationary laws. Then, without boundary: several jump
  mechanisms, locally bounded rates, comparison of two processes, invariance tested on compactly
  supported functions, and the bouncy particle, zig-zag and randomized Hamiltonian samplers.
- **Long-time behaviour.** Harris's theorem for kernels and semigroups; exponential ergodicity of
  switched flows under bracket conditions at an accessible point; contraction in Wasserstein
  distance; geometric ergodicity of the bouncy particle sampler and exponential ergodicity of the
  zig-zag process.

The roadmap builds mainly on four others. SkorokhodSpace supplies the path space `D([0,∞);E)`, its
Polish J1 topology, relative compactness, tightness and the criterion of Aldous; Tau Ceti's
one-parameter semigroups supply Hille–Yosida, Lumer–Phillips and Trotter–Kato on a Banach space;
StochasticCalculus supplies continuous-time martingales and optional sampling, and states the
diffusion martingale problem (§10.2), which §6.9 identifies with the one defined here;
LevyProcesses supplies the Lévy processes whose semigroups are the model Feller semigroups of
Layer 7. ContinuousTimeMarkovChains and RandomTelegraphProcess are the finite-state models; the
first is the case of a finite `E` of Layer 5 and the second the simplest PDMP of Layer 11.

The layers:

- Layer 1 extends semigroup theory to multivalued operators, cores, positive semigroups on
  `C₀(E)`, approximation on varying spaces and perturbation.
- Layer 2 constructs Markov processes from transition functions and relates the semigroup, its
  full generator and Dynkin's martingales; it identifies Feller semigroups with kernels.
- Layer 3 constructs jump processes with bounded rates.
- Layer 4 constructs Feller processes on `D`, proves the strong Markov property and Dynkin's
  formula, and treats continuity of paths and killing.
- Layer 5 treats unbounded jump rates, explosion and countable state spaces.
- Layer 6 develops the martingale problem: sample paths, uniqueness and the Markov property,
  duality, existence, localization, perturbation and time dependence.
- Layer 7 treats Lévy-type generators and jump diffusions.
- Layer 8 proves the convergence theorems.
- Layer 9 treats stationary laws.
- Layer 10 proves diffusion approximations and the limit theorems for density-dependent
  population processes.
- Layer 11 treats piecewise-deterministic Markov processes.
- Layer 12 treats their convergence to equilibrium.

## Conventions

- **State spaces.** `E` is a metric space with its Borel σ-algebra. Layers 2, 6 and 8–10 take
  `E` complete and separable where they say so; Layers 1.4, 2.4, 4, 5 and 7 take `E` locally
  compact and separable, and `E^Δ = E ∪ {Δ}` is its one-point compactification (Mathlib's
  `OnePoint E`), with `E^Δ = E ⊔ {Δ}` isolated when `E` is compact (EK, p. 165).
- **Time** is `ℝ≥0`. Paths are SkorokhodSpace's `Cadlag E` (`D([0,∞);E)`, the J1 topology of
  SkorokhodSpace §1.2), and continuous paths enter through `Cadlag.ofContinuous`.
- **Function spaces.** `B(E)` is the space of bounded Borel functions `E → ℝ` with the sup norm;
  `C̄(E)` is Mathlib's `E →ᵇ ℝ`; `C₀(E)` is Mathlib's `C₀(E, ℝ)` (`ZeroAtInftyContinuousMap`),
  EK's `Ĉ(E)`. Bounded pointwise convergence (bp-convergence) of `f_n` to `f` means
  `sup_n ‖f_n‖ < ∞` and `f_n(x) → f(x)` for every `x` (EK, p. 111).
- **Operators.** A *multivalued operator* on a real Banach space `L` is a set `A ⊆ L × L`; it is
  *linear* when it is a submodule of `L × L` (EK, p. 20). A single-valued linear operator is
  Mathlib's `LinearPMap` (`L →ₗ.[ℝ] L`), identified with its graph. Generators of strongly
  continuous semigroups are Tau Ceti's `StronglyContinuousSemigroup.generator`, a `LinearPMap`.
  Operators of martingale problems are arbitrary sets `A ⊆ B(E) × B(E)`, not necessarily linear
  (EK, p. 173).
- **Dissipative** means `‖λf − g‖ ≥ λ‖f‖` for all `(f, g) ∈ A` and `λ > 0` (EK, p. 11 and
  p. 21); for a `LinearPMap` this is Tau Ceti's `IsDissipative`.
- **Positive maximum principle.** `A ⊆ C₀(E) × C₀(E)` satisfies it when `f(x₀) = sup f ≥ 0`
  implies `g(x₀) ≤ 0` for `(f, g) ∈ A` (EK, p. 165). `A ⊆ B(E) × B(E)` is *conservative* when
  `(1, 0)` lies in the bp-closure of `A` (EK, p. 166). A *Feller semigroup* is a strongly
  continuous, positive contraction semigroup on `C₀(E)` whose generator is conservative (EK,
  p. 166).
- **Kernels.** Each transition kernel is a Mathlib `ProbabilityTheory.Kernel E E`; a sub-Markov
  kernel has `κ x univ ≤ 1` for every `x`. A *transition semigroup*, or transition function, is a
  family of sub-Markov kernels `P t` with `P 0 = Kernel.id`, `P (s + t) = (P t) ∘ₖ (P s)`,
  measurable in `(t, x)`.
- **Markov semigroups.** A *Markov semigroup* is a conservative transition semigroup:
  `P_t(x, E) = 1` for all `t` and `x`, that is `P_t 1 = 1`. The same name is used for the operators
  `P_t f(x) = ∫ f(y) P_t(x, dy)` on `B(E)`. A Feller semigroup is the restriction to `C₀(E)` of a
  unique Markov semigroup (§2.4). The Markov semigroups of MarkovDiffusionOperators act on `L²(μ)`,
  are symmetric there, and may be only sub-Markov.
- **Processes.** The coordinate process is `X_t(ω) = ω(t)`, with `X_{0−} = X_0`; `F^X_t` is its
  natural filtration and `F_{t+} = ⋂_{s>t} F^X_s`. A *Markov family* on `D` is a Markov kernel
  `x ↦ P_x` from `E` to `Cadlag E` with `P_x(X_0 = x) = 1` and
  `E_x[f(X_{s+t}) | F^X_s] = ∫ f(ω(t)) P_{X_s}(dω)` for all `s, t` and all bounded Borel `f`. It is
  the Markov family *of* a transition semigroup `P` when `X_t` has law `P_t(x, ·)` under `P_x`.
  The one-time laws alone do not suffice: for a single standard Gaussian `Z`, the process
  `x + √t Z` has the one-time laws of Brownian motion and is not Markov with its semigroup.
  Stopping times are Mathlib's `IsStoppingTime` with values in `WithTop ℝ≥0`.
- **Exit times.** For an open `U ⊆ E`, `τ_U = inf {t ≥ 0 : X_t ∉ U or X_{t−} ∉ U}` (EK, (4.6.1),
  p. 216). Looking at left limits matters: the path equal to `t` for `t < 1` and to `0` for
  `t ≥ 1` has `τ_U = 1` for `U = (−1, 1)`, although all its values are in `U`.
- **Martingale problems** (EK, pp. 173–174 and 182). The pairs of `A` are pairs of bounded Borel
  functions. A measurable process `X` *solves the martingale problem for `A`* when
  `f(X_t) − ∫_0^t g(X_s) ds` is a martingale for every `(f, g) ∈ A`, relative to the filtration
  generated by `F^X_t` and the integrals `∫_0^s h(X_u) du`, `s ≤ t`, `h ∈ B(E)`; for a progressive
  `X`, in particular for càdlàg paths, this is `F^X`. It solves it *for `(A, μ)`* when moreover
  `X_0` has law `μ`. A probability measure on `D` solves it when the coordinate process does. The
  problem is *well posed* (in `D`) when for every initial law there is exactly one solution law on
  `D`.
- **PDMPs** follow Davis, §24 (Layer 11): a countable index set `K`, open sets `E⁰_ν ⊆ ℝ^{d(ν)}`
  with locally Lipschitz vector fields, jump rate `λ`, jump kernel `Q`, boundary `Γ*` reached by
  the flow and active boundary `Γ ⊆ Γ*`. A path may have a left limit on `Γ*`, outside the state
  space `E`, so the path space is `D([0,∞);Ē)` for the space `Ē` of §11.1.
  The extended generator is Davis's (14.15): a Borel `f` is in its domain with `𝔄f = h`, `h` Borel,
  when for every `x`, `P_x`-almost surely, `∫_0^t |h(X_s)| ds < ∞` for all `t`, and
  `f(X_t) − f(X_0) − ∫_0^t h(X_s) ds` is a local martingale under `P_x` with almost surely càdlàg
  paths. The function `h` is unique up to the sets in which `X` spends no time, almost surely from
  every starting point (Davis, pp. 32–33).
- **Locators.** EK is Ethier and Kurtz; "EK 4.2.7" is Theorem 2.7 of Chapter 4. Davis numbers
  are his `(26.14)`. "Proved here" means the route given is the whole proof.

## Layer 1: semigroups on function spaces

### 1.1 Multivalued operators and dissipativity

For a multivalued linear operator `A` on a real Banach space `L`, define its domain, range,
closure (the closure of the graph), `λ − A` and the resolvent `(λ − A)⁻¹` as a multivalued
operator. Prove:

- a single-valued dissipative linear operator with dense domain is closable, and its closure is
  dissipative (EK, Lemma 1.2.11, p. 16); if moreover `R(λ − A)` is dense for some `λ > 0`, the
  closure generates a strongly continuous contraction semigroup (EK, Theorem 1.2.12,
  p. 16);
- the generator of a strongly continuous contraction semigroup is maximal among dissipative
  multivalued linear operators (EK, Proposition 1.4.1, p. 21);
- for a dissipative multivalued linear `A` with `R(λ − Ā) ⊇ cl D(A)` for some `λ > 0`, the part
  `A₀ = {(f, g) ∈ Ā : g ∈ cl D(A)}` is single-valued and generates a strongly continuous
  contraction semigroup on `cl D(A)` (EK, Theorem 1.4.3, p. 21).

Route: EK's proofs; the single-valued generation step is Tau Ceti's Lumer–Phillips theorem
`exists_contractionSemigroup_generator_eq_iff` applied on the closed subspace `cl D(A)`.

In `Suggested.lean`: `IsDissipativeRel`.

*Needs:* Tau Ceti `TauCeti.Semigroups.ContractionSemigroup`, `IsDissipative`, `IsMDissipative`,
`exists_contractionSemigroup_generator_eq_iff`; Mathlib `LinearPMap`, `Submodule.prod`.

**Checks.**

- `A = {(0, g) : g ∈ L}` is linear and dissipative (`‖λ·0 − g‖ ≥ 0`) and not single-valued.
- On `L = C([0,1])`, `Af = f'` on `C¹` functions with `f(1) = 0` is dissipative with dense range
  of `λ − A`; `Af = −f'` on the same domain is not dissipative: for `f(x) = 1 − x` and `λ = 3`,
  `‖λf − Af‖ = sup |3(1 − x) − 1| = 2 < 3 = λ‖f‖`.

### 1.2 Cores

Let `A` be the generator of a strongly continuous contraction semigroup `T`. A subspace `D ⊆ D(A)`
is a *core* when the closure of `A|_D` is `A`. Prove: `D` is a core iff `D` is dense and
`R(λ − A|_D)` is dense for some (equivalently every) `λ > 0` (EK, Proposition 1.3.1, p. 17); a
dense subspace of `D(A)` invariant under every `T(t)` is a core (EK, Proposition 1.3.3, p. 17).

Route: EK's proofs, with the resolvent of Tau Ceti's generator API.

*Needs:* §1.1; Tau Ceti `StronglyContinuousSemigroup.generator`.

**Checks.**

- For the translation semigroup on `C₀(ℝ)`, `C_c^∞(ℝ)` is a core of `d/dx` (it is invariant and
  dense in the graph norm).
- Negative control: `{f ∈ C_c^∞ : f'(0) = 0}` is dense in `C₀(ℝ)` but is not a core of `d/dx`
  (its graph closure keeps `f'(0) = 0`).
- Contraction semigroups are needed: for `A = I`, which generates `e^t`, every `λ > 0` other
  than `1` has `R(λ − A) = L`, but `R(1 − A) = {0}`.

### 1.3 Measurable contraction semigroups and the full generator

`B(E)` is a Banach space for the sup norm, and bounded measurable families of elements of `B(E)`
are integrated pointwise: `(∫ f_s ds)(x) = ∫ f_s(x) ds`. Bochner integrals do not suffice, since
`t ↦ f(· + t)` is not essentially separably valued in `B(ℝ)` for `f = 1_{[0,∞)}`.

A *measurable contraction semigroup* on `B(E)` is a semigroup of contractions `T(t)` with
`(t, x) ↦ T(t)f(x)` measurable for every `f` (EK, p. 23). Its *full generator* is
`Â = {(f, g) : T(t)f − f = ∫_0^t T(s)g ds for all t}` (EK, (5.5), p. 23), possibly multivalued.
Prove:

- `Â` is linear and dissipative, and `R(λ − Â) = B(E)` for every `λ > 0` when `T(s)` commutes with
  the Laplace integrals `∫_0^∞ e^{−λt} T(t)h dt` (EK, Proposition 1.5.1, p. 24);
- `Â` contains the generator of the restriction of `T` to the subspace where it is strongly
  continuous;
- if every `T(t)` preserves bounded pointwise convergence of sequences, then `T(s)` commutes with
  the Laplace integrals and `Â` is bp-closed. This hypothesis holds for semigroups of kernels
  (§2.1).

Define the *bp-closure* of `A ⊆ B(E) × B(E)` as the smallest set containing `A` and stable under
bounded pointwise convergence of sequences (EK, p. 111), and prove that the bp-closure of a
linear set is linear.

Route: EK's proof for the first item. Third item: by bp-continuity and the contraction property
`C ↦ T(s)1_C(x)` is a signed measure of total variation at most `1` that represents
`h ↦ T(s)h(x)`; Fubini's theorem gives the commutation, and dominated convergence the closedness.

*Needs:* §1.1; Mathlib `MeasureTheory.integral`.

**Checks.**

- For a semigroup of kernels on `E = {0,1}`, continuous at `t = 0`, the full generator is the rate
  matrix.
- `T(t)f(x) = f(x + t)` on `B(ℝ)` is not strongly continuous, but `(f, f')` is in `Â` for every
  bounded `f` with bounded Lipschitz derivative; `(0, g)` is in `Â` for every `g ∈ B(ℝ)` that
  vanishes almost everywhere.
- Negative control for bp-closedness: on `B(ℕ)` let `Pf` be the constant equal to the limit of `f`
  along a free ultrafilter. Then `P² = P`, `T(t) = e^{−t} I + (1 − e^{−t}) P` is a norm-continuous
  positive contraction semigroup and `Â = {(f, Pf − f)}`. The pairs `(1_{{0,…,n}}, −1_{{0,…,n}})` of
  `Â` converge boundedly and pointwise to `(1, −1)`, which is not in `Â`.

### 1.4 Positive semigroups on `C₀(E)` and Feller generators

Let `E` be locally compact and separable. Prove:

- **Hille–Yosida for positive semigroups** (EK, Theorem 4.2.2, p. 165): a linear `A ⊆ C₀(E) ×
  C₀(E)` has a closure that is single-valued and generates a strongly continuous, positive
  contraction semigroup iff `D(A)` is dense, `A` satisfies the positive maximum principle and
  `R(λ − A)` is dense for some `λ > 0`;
- the generator of such a semigroup satisfies the positive maximum principle and is dissipative
  (EK, Lemma 4.2.1, p. 165; Kolokoltsov, Theorem 3.6.6, p. 121);
- **compactification** (EK, Lemma 4.2.3, p. 166): `T^Δ(t)(a + f) = a + T(t)f` defines a Feller
  semigroup on `C(E^Δ)`;
- hence the closure of `A` generates a Feller semigroup iff moreover `(1, 0)` is in the
  bp-closure of its graph. §2.4 reads this condition on the kernels.

Route: the positive maximum principle implies dissipativity (apply it to `f` or to `−f`, according
to the sign of `f` at a point where `|f|` is maximal); §1.1 gives generation; positivity of
`(λ − A)⁻¹` from the positive maximum principle (EK, (2.17), p. 166) and the exponential formula
(Tau Ceti's Yosida approximation).

In `Suggested.lean`: `PositiveMaximumPrinciple`, `IsPositiveSemigroup`, `IsFellerSemigroup`,
`exists_positiveSemigroup_of_positiveMaximumPrinciple`.

*Needs:* §§1.1, 1.3; Mathlib `ZeroAtInftyContinuousMap`, `OnePoint`, `BoundedContinuousFunction`.

**Checks.**

- `Af = ½f''` on `C_c^∞(ℝ)` satisfies the positive maximum principle and is conservative.
- `Af = f` (multiplication by `1`) fails the positive maximum principle and is not dissipative:
  for `λ = 1` and `f ≠ 0`, `‖λf − Af‖ = 0 < ‖f‖`; it generates `e^t`, which is not a contraction.
- `Af = ½f'' − f` on `C_c^∞(ℝ)` satisfies the positive maximum principle and is not conservative:
  its closure generates the Brownian semigroup killed at rate `1`. Already on a one-point space,
  `A = −I` satisfies the three conditions of the first item, and `e^{−t}` loses mass.

### 1.5 Approximation on varying spaces

Let `L_n`, `L` be Banach spaces with bounded linear maps `π_n : L → L_n`, `sup_n ‖π_n‖ < ∞`, and
say `f_n ∈ L_n` converges to `f ∈ L` when `‖f_n − π_n f‖ → 0`. The *extended limit* `ex-lim A_n` is
the set of `(f, g)` with `f_n ∈ D(A_n)`, `f_n → f` and `A_n f_n → g` (EK, (4.3), p. 22). Prove
**Trotter–Kurtz** (EK, Theorem 1.6.1, pp. 28–29): for strongly continuous contraction semigroups
`T_n` on `L_n` with generators `A_n` and `T` on `L` with generator `A` and a core `D`, the
following are equivalent: `T_n(t)π_n f → T(t)f` uniformly on bounded intervals for every `f`; the
same convergence for each `t`; `{(f, Af) : f ∈ D} ⊆ ex-lim A_n`. Prove the discrete version (EK,
Theorem 1.6.5, p. 31): for contractions `T_n` on `L_n` and `ε_n > 0`, `ε_n → 0`, with
`A_n = ε_n⁻¹(T_n − I)`, the same equivalence with `T_n^{⌊t/ε_n⌋}` in place of `T_n(t)`.

Route: EK's proofs. With `L_n = L` and `π_n = id` the theorem contains Tau Ceti's Trotter–Kato
theorem `tendstoUniformlyOn_realOperator_apply_of_tendsto_resolvent`, which is the step from
resolvent convergence to semigroup convergence.

*Needs:* §§1.1–1.2; Tau Ceti `tendstoUniformlyOn_realOperator_apply_of_tendsto_resolvent`.

**Checks.**

- Random walk: `L_n = B(n⁻¹ℤ)`, `π_n` the restriction, `A_n f(x) = ½n²(f(x + 1/n) + f(x − 1/n)
  − 2f(x))`; then `(f, ½f'') ∈ ex-lim A_n` for `f ∈ C_c^∞(ℝ)`.
- Discrete version on the fixed space `C₀(ℝ)`: with `T_n f(x) = ½(f(x + 1/n) + f(x − 1/n))` and
  `ε_n = n⁻²`, the same formula `A_n = ε_n⁻¹(T_n − I)` gives `T_n^{⌊n²t⌋} f → T(t)f`, the heat
  semigroup.

### 1.6 Perturbation

Prove: if `A` generates a contraction semigroup and `B` is dissipative with `D(B) ⊇ D(A)` and
`‖Bf‖ ≤ a‖Af‖ + b‖f‖` with `a < 1`, then the closure of `A + B` generates a contraction semigroup
(EK, Theorem 1.7.1, p. 37); in particular a bounded dissipative `B` may be added (`a = 0`).

Route: EK's proof. The bounded case is Tau Ceti's `IsMDissipative.subScalar_vadd`
(`TauCeti/Analysis/Semigroups/Dissipative/Perturbation.lean`): `B + A − ‖B‖ I` is m-dissipative,
so `A + B` generates a semigroup of type `e^{‖B‖t}`. When `B` is dissipative, `A + B` is
dissipative (in the sum, use that `A` is dissipative through every norming functional of `f`, as a
generator is), and the range condition for one large `λ` gives a contraction semigroup.

*Needs:* §§1.1, 1.4; Tau Ceti `IsDissipative`, `IsMDissipative.subScalar_vadd`.

**Checks.**

- On `C₀(ℝ)`, `A = ½ d²/dx²` and `B f(x) = λ(x)(f(x+1) − f(x))` with `λ` continuous, `0 ≤ λ ≤ 1`:
  `B` is bounded on `C₀(ℝ)` and `A + B` satisfies the positive maximum principle and is
  conservative, so it generates a Feller semigroup (§1.4). For a discontinuous `λ` the image of
  `B` is not in `C₀(ℝ)`; §6.7 treats this case through the martingale problem.

### Dependencies

Tau Ceti's one-parameter semigroups (`TauCeti.Analysis.Semigroups`). Within the layer, §§1.2–1.6
use §1.1, §1.5 uses §1.2 and §1.6 uses §1.4.

## Layer 2: transition functions and Markov processes

### 2.1 Transition semigroups

Define `SubMarkovSemigroup E`, a family of sub-Markov kernels `P t : Kernel E E` with
`P 0 = Kernel.id`, `P (s + t) = (P t) ∘ₖ (P s)` and `(t, x) ↦ P t x A` measurable for every
measurable `A`, and its conservative case (`P t x univ = 1`), the Markov semigroups. Define the
cemetery extension to `Option E` (`Δ = none`), Markov, with `Δ` absorbing. Prove the semigroup
property of the induced operators on `B(E)` and that they form a measurable contraction semigroup
(§1.3).

Route: Mathlib's `Kernel.comp`, `Kernel.id`, `Kernel.measurable_coe`. Proved here.

In `Suggested.lean`: `SubMarkovSemigroup`, `SubMarkovSemigroup.IsConservative`.

*Needs:* §1.3; Mathlib `ProbabilityTheory.Kernel`, `Kernel.comp`, `IsMarkovKernel`.

**Checks.**

- The Brownian kernels `P t x = 𝒩(x, t)` (Mathlib's `gaussianReal`) form a Markov semigroup;
  `e^{−t} 𝒩(x, t)` is sub-Markov and not conservative.

### 2.2 Markov processes and their finite-dimensional laws

For a Markov semigroup on a complete separable `E` (a sub-Markov one is first extended to the
cemetery, §2.1) and an initial law `μ`, prove existence and uniqueness of a probability measure on
`ℝ≥0 → E` (product σ-algebra) whose finite-dimensional laws are `μ(dx_0) P_{t_1}(x_0, dx_1) ⋯
P_{t_n − t_{n−1}}(x_{n−1}, dx_n)` (EK, Theorem 4.1.1, p. 157), and the Markov property of the
coordinate process relative to its natural filtration. Prove that a semigroup acting on a
separating set of functions determines the finite-dimensional laws of a Markov process with given
initial law (EK, Proposition 4.1.6, p. 161).

Route: define the laws on finite ordered time sets by the formula, prove their projective
consistency from the semigroup property, then Kolmogorov extension on `ℝ≥0` (Mathlib's
`MeasureTheory.projectiveLimit` and `isProjectiveLimit_projectiveLimit`,
`Mathlib/MeasureTheory/Constructions/KolmogorovExtension.lean`, for Polish factors).

*Needs:* §2.1; Mathlib `MeasureTheory.isProjectiveLimit_projectiveLimit`.

**Checks.**

- For the two-state kernel of rate matrix `[[−1, 1], [1, −1]]` the law at times `0 < s < t`
  started at `0` is `P(X_s = 0, X_t = 0) = ¼(1 + e^{−2s})(1 + e^{−2(t−s)})`.

### 2.3 The full generator and Dynkin's martingales

For a progressive Markov process `X` with transition function `P` and `(f, g)` in the full
generator `Â` of §1.3, prove that `f(X_t) − ∫_0^t g(X_s) ds` is an `F^X`-martingale (EK,
Proposition 4.1.7, p. 162). Conversely, if this holds for a bounded `f` and `g` for every initial
point, then `(f, g) ∈ Â`.

Route: EK's proof, (1.31): Markov property and Fubini. Proved here.

*Needs:* §§1.3, 2.2; Mathlib `MeasureTheory.Martingale`, `MeasureTheory.IsProgressive`.

**Checks.**

- Brownian motion and `f(x) = sin x`, `g = −½ sin`: `sin(B_t) + ½∫_0^t sin(B_s) ds` is a
  martingale. With `g = −sin` it is not: from `B_0 = π/2`,
  `E[sin(B_t) + ∫_0^t sin(B_s) ds] = 2 − e^{−t/2}`. From `B_0 = 0` the mean is constant by symmetry
  and does not detect the error.

### 2.4 Feller kernels and positive operators on `C₀(E)`

Let `E` be locally compact and separable. Prove that a positive contraction `T` of `C₀(E)` is
`T f(x) = ∫ f dκ(x)` for a unique sub-Markov kernel `κ` (Riesz–Markov), and that a strongly
continuous positive contraction semigroup on `C₀(E)` is given by a unique transition semigroup of
sub-Markov kernels, to be named `IsPositiveSemigroup.kernel`. The resolvent of such a semigroup is
given by the kernels `∫_0^∞ e^{−λt} P_t dt`. Prove that the generator is conservative iff `(P_t)`
is a Markov semigroup, that is `P_t(x, E) = 1` for all `t` and `x` (EK, p. 166 and Corollary 4.2.8,
p. 170).

Route: Mathlib's Riesz–Markov–Kakutani theorem (`RealRMK.rieszMeasure`) applied to the restriction
of `f ↦ Tf(x)` to `C_c(E)`; the contraction property bounds the mass by `1`, and density extends
the identity to `C₀(E)`; measurability in `(t, x)` from the strong continuity in `t`, the
continuity in `x` and a monotone class argument; uniqueness from `C₀(E)` being measure-determining.
Armstrong's `PositiveC0Operator*` modules give a complete formalization (see Prior formalization).

*Needs:* §§1.4, 2.1; Mathlib `RealRMK.rieszMeasure`, `ZeroAtInftyContinuousMap`.

**Checks.**

- The heat semigroup on `C₀(ℝ)` is given by the Gaussian kernels.
- The kernel of a positive contraction need not be Markov: `Tf = ½ f` is given by `½ δ_x`. Since
  `1 ∉ C₀(ℝ)`, the mass is read as `sup_n T f_n(x)` for cutoffs `0 ≤ f_n ≤ 1` increasing to `1`.

### Dependencies

Layer 1 (§§1.3, 1.4). Within the layer, §§2.2–2.4 use §2.1, and §2.3 uses §2.2.

## Layer 3: jump processes with bounded rates

### 3.1 The bounded jump generator

Let `μ : Kernel E E` be Markov and `λ ∈ B(E)` nonnegative. Define the bounded generator
`Af(x) = λ(x) ∫ (f(y) − f(x)) μ(x, dy)` on `B(E)` (EK, (2.1), p. 162) and its semigroup
`T(t) = exp(tA)`. With `λ̄ > 0`, `λ̄ ≥ sup λ`, and the Markov kernel
`p(x, ·) = (1 − λ(x)/λ̄) δ_x + (λ(x)/λ̄) μ(x, ·)`, prove `A = λ̄(P − I)` and
`T(t) = Σ_k e^{−λ̄t} (λ̄t)^k / k! P^k` (EK, (2.5)–(2.8), p. 163).

Route: proved here; `exp` is Mathlib's `NormedSpace.exp` on bounded operators.

In `Suggested.lean`: `jumpGenerator`.

*Needs:* §§1.3, 2.1; Mathlib `NormedSpace.exp`.

**Checks.**

- `E = {0, 1}`, `λ ≡ 1`, `μ(x, ·) = δ_{1−x}`: `T(t)` has entries `½(1 ± e^{−2t})`, as
  ContinuousTimeMarkovChains §2.2's `exp(tQ)` for `Q = [[−1, 1], [1, −1]]`.

### 3.2 The process on `D`

Construct the jump process: a Markov chain `Y` with transition kernel `p` and initial law `ν`,
independent of a Poisson process `N` of rate `λ̄`, and `X(t) = Y(N(t))` (EK, (2.4), p. 163); its
paths are piecewise constant with finitely many jumps on bounded intervals, hence in `D`. Here `E`
is a complete separable metric space. Prove that `X` is a Markov process with semigroup `T(t)` of
§3.1, that its law is the same as that of the jump-chain-and-holding-time construction (EK, (2.3),
p. 163, and Problem 4.11.4), with an infinite holding time at points of rate `0`, and that the law
of `X` on `Cadlag E` depends measurably on `ν`; the map `x ↦ P_x` is a Markov family.

Route: the law of `Y` on `ℕ → E` by Mathlib's Ionescu-Tulcea theorem
(`ProbabilityTheory.Kernel.traj`), for a general state space; its product with the law of Tau
Ceti's Poisson process `IsFilteredPoissonProcess`; the finite-dimensional laws by conditioning on
`N`; measurability of the path-valued map from the evaluations (SkorokhodSpace §1.4).

*Needs:* §3.1; SkorokhodSpace §§1.1, 1.4; Mathlib `ProbabilityTheory.Kernel.traj`; Tau Ceti
`IsFilteredPoissonProcess`, `TauCeti.Probability.exists_isFilteredPoissonProcess`.

**Checks.**

- With `μ(x, ·) = δ_{x+1}` on `ℤ` and `λ ≡ 1`, `X` is the Poisson process started at `X(0)`.
- Rejected rings: `p(x, {x}) = 1 − λ(x)(1 − μ(x, {x}))/λ̄`, so `N` counts rings of the clock, not
  jumps of `X`.
- Negative control for uniformization: if `λ(x)(1 − μ(x, {x})) > λ̄` at some `x`, the formula of
  §3.1 gives `p(x, {x}) < 0`.

### Dependencies

Layers 1–2; SkorokhodSpace §§1.1, 1.4.

## Layer 4: Feller processes

### 4.1 Absorption at the point at infinity

Let `E` be locally compact and separable and `T` a strongly continuous positive contraction
semigroup on `C₀(E)`. For a Markov process `X` of `T^Δ` (§1.4) with paths in `D([0,∞);E^Δ)`, let
`τ = inf{t : X(t) = Δ or X(t−) = Δ}`, with `X(0−) = X(0)`. Prove that `X` stays at `Δ` after `τ`,
and that if the generator of `T` is conservative and `X(0) ∈ E` almost surely, then `X` has paths
in `D([0,∞);E)` almost surely (EK, Proposition 4.2.4, p. 167).

Route: EK's proof, through the nonnegative supermartingale `e^{−t} f(X(t))` with
`f = ∫_0^∞ e^{−u} T^Δ(u) g du`, `g > 0` on `E`, `g(Δ) = 0`, and the fact that a nonnegative
right-continuous supermartingale stays at `0` after it first reaches `0` or has a left limit `0`
(EK, Proposition 2.2.15, p. 62), proved here from StochasticCalculus §2.3.

*Needs:* §1.4; SkorokhodSpace §1.1; StochasticCalculus §2.3.

**Checks.**

- Brownian motion killed at rate `1` (`Af = ½f'' − f`) reaches `Δ` at an exponential time and
  stays there.

### 4.2 Convergence of Feller semigroups and existence

Let `E` be locally compact and separable. Prove (EK, Theorem 4.2.5, p. 167): if `X_n` are Markov
processes of Feller semigroups `T_n` with paths in `D`, `T_n(t)f → T(t)f` for every `f ∈ C₀(E)`
uniformly on bounded intervals for a Feller semigroup `T`, and `X_n(0)` converges in law to `ν`,
then there is a Markov process `X` of `T` with initial law `ν` and paths in `D`, and `X_n → X` in
law in `D([0,∞);E)`. Prove the discrete-time version (EK, Theorem 4.2.6, p. 168): for Markov
chains `Y_n` whose transition kernels act on `C₀(E)` by operators `T_n`, and `ε_n > 0`, `ε_n → 0`,
with `T_n^{⌊t/ε_n⌋} f → T(t)f` for every `f ∈ C₀(E)` and `t ≥ 0`, if `Y_n(0)` converges in law to
`ν`, the processes `Y_n(⌊t/ε_n⌋)` converge in law to `X`.

Prove then **existence** (EK, Theorem 4.2.7, p. 169): every Feller semigroup on `C₀(E)` is the
semigroup of a Markov family `x ↦ P_x` on `Cadlag E` (in the sense of the conventions, with the
kernels of §2.4), and `∫ P_x ν(dx)` is the law of a Markov process with paths in `D` and initial
law `ν`; and the converse (EK, Corollary 4.2.8, p. 170): for an operator
satisfying the hypotheses of §1.4, a Markov process with paths in `D([0,∞);E)` exists from every
point iff the generator is conservative.

Route: EK's proofs. Convergence: §1.5 gives `f_n ∈ D(A_n)` with `f_n → f`, `A_n f_n → Af`; the
martingales of §2.3 and SkorokhodSpace §§2.9–2.10, applied to the algebra `ℝ + C₀(E) = C(E^Δ)`
(constants satisfy its hypotheses trivially), give relative compactness in `D([0,∞);E^Δ)`;
finite-dimensional laws converge by induction on the number of times (EK, (2.24)–(2.26)); §4.1
removes `Δ`; SkorokhodSpace §2.6 identifies the limit. Results that ask for a complete metric are
applied with a complete metric compatible with the topology of `E`; this changes neither `D` nor
its topology (SkorokhodSpace §2.9, for the identity maps). In discrete time the sum up to `⌊t/ε_n⌋`
differs from the integral up to `t` by at most `ε_n ‖A_n f_n‖`, which is absorbed in the
approximating process. Existence: the Yosida approximations
`A_n = A(I − n⁻¹A)⁻¹ = n((I − n⁻¹A)⁻¹ − I)` are bounded jump generators (§3.1) with
`(I − n⁻¹A)⁻¹ f(x) = ∫ f dμ_n(x)` for a Markov kernel `μ_n` (§2.4 and conservativeness, EK,
(2.29)–(2.31)); their semigroups converge to `T` (Tau Ceti's Yosida approximation); apply the
convergence theorem to the jump processes of §3.2.

In `Suggested.lean`: `eval`, `coordFiltration`, `IsMarkovFamily`, `exists_fellerProcess`,
`tendsto_fellerProcess`.

*Needs:* §§1.4, 1.5, 2.3, 2.4, 3.2, 4.1; SkorokhodSpace §§2.6, 2.9, 2.10; Tau Ceti
`TauCeti.Semigroups.ContractionSemigroup`.

**Checks.**

- The discrete check of §1.5, with the walk started from a point of `ℝ` independent of `n` and its
  translations acting on `C₀(ℝ)`, gives Donsker's theorem for the simple random walk, in agreement
  with SkorokhodSpace §4.2. Walks on lattices that vary with `n` belong to §8.1.
- Negative control for conservativeness: for `Af = ½f'' − f` the process started at `x` leaves
  `E` at an exponential time; there is no Markov process with paths in `D([0,∞);ℝ)` with this
  semigroup.

### 4.3 The strong Markov property

Prove that the process of §4.2 is strong Markov relative to `F_{t+}`: for every
`F_{t+}`-stopping time `τ`, `s ≥ 0` and `f ∈ B(E)`,
`E[f(X(τ + s)) 1_{τ<∞} | F_{τ+}] = T(s)f(X(τ)) 1_{τ<∞}`, where `X(τ)` and `X(τ + s)` have a fixed
default value on `{τ = ∞}` (EK, Theorem 4.2.7, p. 169, and its proof on p. 170). Prove the path
form: for every bounded Borel `G` on `Cadlag E`,
`E[G(Cadlag.shift τ X) 1_{τ<∞} | F_{τ+}] = E_{X(τ)}[G] 1_{τ<∞}`. Prove Blumenthal's zero–one law:
`F_{0+}` is trivial under every `P_x`. Prove quasi-left-continuity: if `τ_n` are `F_{t+}`-stopping
times increasing to `τ`, then `X(τ_n) → X(τ)` almost surely on `{τ < ∞}`.

Route: EK's proof: discrete stopping times taking countably many values first, then the dyadic
approximations `τ_n ↓ τ` (EK, Proposition 2.1.3), continuity of `T(s)f` for `f ∈ C₀(E)` and
right-continuity of paths; the path form for cylinder functions by induction on the number of
times, then for Borel `G` since the evaluations generate the Borel σ-algebra (SkorokhodSpace §1.4).
Joint measurability of `(t, ω) ↦ ω(t)` is SkorokhodSpace §1.4's `Cadlag.measurable_eval₂`, which
replaces the continuity of `(t, ω) ↦ ω(t)` used for continuous paths. Quasi-left-continuity: for
bounded `τ` let `L = lim X(τ_n) ∈ E`; for `f, g ∈ C₀(E)`, the strong Markov property at `τ_n` gives
`E[f(L) g(X(τ))] = lim_{t↓0} lim_n E[f(X(τ_n)) g(X(τ_n + t))] = lim_{t↓0} E[f(L) T(t)g(L)]
= E[f(L) g(L)]`, so `X(τ) = L` almost surely.

In `Suggested.lean`: `strongMarkov_fellerProcess` (the path form).

*Needs:* §4.2; SkorokhodSpace §§1.4, 1.5; Mathlib `MeasureTheory.IsStoppingTime`,
`MeasureTheory.Filtration`.

**Checks.**

- Poisson process and its first jump time `τ`: `X(τ) = X(0) + 1` and the post-`τ` process is a
  Poisson process started at `X(0) + 1`.
- Quasi-left-continuity fails for `X_t = (x + t) mod 1` on `[0, 1)` (§11.7), which is not Feller:
  with `τ_n = (1 − x − 1/n)⁺`, the left limit at `1 − x` is not in the state space.
- Negative control for the filtration: for `F^X` instead of `F_{t+}`, the hitting time of an open
  set by Brownian motion is in general only an `F_{t+}`-stopping time.

### 4.4 Dynkin's formula and exit times

Let `(X, P_x)` be the process of §4.2 and `U ⊆ E` open, with `τ_U` the exit time of the
conventions. Prove:

- `τ_U` is an `F^X_t`-stopping time, `X_s ∈ U` for `s < τ_U`, and `X(τ_U) ∉ U` almost surely on
  `{τ_U < ∞}`; hence `τ_U = inf{t : X_t ∉ U}` almost surely. `X(τ_U)` need not lie on the boundary
  of `U`;
- **Dynkin's formula** `E_x[f(X(τ))] = f(x) + E_x[∫_0^τ Af(X_s) ds]` for `f ∈ D(A)` and
  `F_{t+}`-stopping times with `E_x τ < ∞`;
- the same formula for a pair `(f, g) ∈ Â` with `f` bounded and continuous, with `g` in place of
  `Af`. For `τ = τ_U` only the values of `g` on `U` enter, but `f` is evaluated at the exit
  position, which may be far from `U`. When the generator is a non-local operator, two functions
  that agree on the closure of `U` can give different values at exit.

Route: if `U = E`, then `τ_U = ∞`. Otherwise `{τ_U ≤ t}` is the event that `inf ρ(X_s, E ∖ U) = 0`
over `s ∈ ([0, t] ∩ ℚ) ∪ {t}`, because the values and left limits of a càdlàg path on `[0, t]` form
a compact set; no completion of the filtration is used. For `X(τ_U) ∉ U`: either `X(τ_U) ∉ U`, or
`X(τ_U−) ∉ U` and the exit times of `{x : ρ(x, E ∖ U) > 1/n}` increase to `τ_U`, so
`X(τ_U) = X(τ_U−)` almost surely by quasi-left-continuity (§4.3). Dynkin's formula: the martingale
of §2.3 is also one for `F_{t+}`, by right-continuity; apply optional sampling for right-continuous
martingales (Tau Ceti's `Martingale.stoppedValue_ae_eq_condExp_of_le_of_ae_isRightContinuous`) at
the bounded times `τ ∧ n`, then `n → ∞` with the bound `‖g‖ τ` for the integral.

*Needs:* §§2.3, 4.3; Tau Ceti
`Martingale.stoppedValue_ae_eq_condExp_of_le_of_ae_isRightContinuous`.

**Checks.**

- For the Poisson process and `U = (−∞, 1/2)`, started at `0`, `X(τ_U) = 1` while the boundary is
  `{1/2}`.
- Brownian motion, `U = (−1, 1)`, `f ∈ C_c^∞(ℝ)` equal to `x²` on a neighbourhood of `[−1, 1]`:
  `E_0 τ_U = 1`, once `E_0 τ_U < ∞` is known, for instance from
  `E_0[τ_U ∧ n] = E_0[X(τ_U ∧ n)²] ≤ 1`.

### 4.5 Continuity of paths

Prove (EK, Proposition 4.2.9, p. 171): if for every `x ∈ E` and `ε > 0`,
`t⁻¹ P_t(x, B(x, ε)ᶜ) → 0` as `t ↓ 0` (EK, (2.35)), then the process of §4.2 has continuous paths
almost surely. Prove the sufficient condition of EK, Remark 4.2.10: for each `x` and `ε` some
`f ∈ D(A)` has `f(x) = ‖f‖`, `sup_{y ∉ B(x, ε)} f(y) < ‖f‖` and `Af(x) = 0`. Prove that then
the law is carried by `Cadlag.ofContinuous '' C(ℝ≥0, E)` and is the law of a continuous Feller
process. Apply to the heat semigroup: Brownian motion is the Feller process of `½Δ`, and its law
is the Wiener measure of StochasticCalculus §1.2.

Route: EK's proof.

*Needs:* §4.2; SkorokhodSpace §1.2 (`Cadlag.isClosedEmbedding_ofContinuous`); StochasticCalculus
§1.2.

**Checks.**

- The heat semigroup on `ℝ^d` satisfies the criterion (`P_t(x, B(x, ε)ᶜ) ≤ 2d e^{−ε²/(2dt)}`, by a
  union bound over the coordinates); the Poisson
  semigroup does not (`t⁻¹ P_t(x, B(x, ½)ᶜ) → 1`).

### 4.6 Killing and lifetime

For an open `U ⊆ E`, define the killed semigroup `P^U_t f(x) = E_x[f(X_t); t < τ_U]` for
`f ∈ B(U)`, and for `f ∈ B(E)` through its restriction to `U`: a sub-Markov transition semigroup on
`U`. Prove the strong Markov property of the killed process (sent to `Δ` at `τ_U`), its resolvent
`E_x ∫_0^{τ_U} e^{−λt} f(X_t) dt`, and, for `f ∈ B(E)` and `x ∈ U`, the identity `P_t f(x) = P^U_t
f(x) + E_x[1_{τ_U ≤ t} P_{t − τ_U} f(X_{τ_U})]`.

Route: `τ_U` is a Borel function of the path (§4.4), so `x ↦ P^U_t f(x)` is Borel because `P_x` is a
kernel; `{τ_U > s + t} = {τ_U > s} ∩ {τ_U ∘ shift_s > t}` and §4.3. Proved here.

*Needs:* §§4.3–4.4.

**Checks.**

- Brownian motion on `U = (0, ∞)`: `P^U_t(x, (0, ∞)) = P(min_{s≤t} B_s > −x) = 2Φ(x/√t) − 1` for
  `t > 0`.

### Dependencies

Layers 1–3; SkorokhodSpace §§1.1–1.5, 2.6, 2.9, 2.10; StochasticCalculus §§1.2, 2.3.

## Layer 5: unbounded rates and countable state spaces

### 5.1 The minimal process and explosion

Let `E` be a complete separable metric space, `λ : E → [0,∞)` measurable and `μ` a Markov kernel.
Construct the jump chain and exponential holding times with rates `λ` (infinite at points of rate
`0`, and then all later jump times are infinite) up to the explosion time `ζ = lim T_k`; the
*minimal process* is sent to the isolated cemetery at `ζ`. Its paths are càdlàg before `ζ`; a left
limit at `ζ` need not exist. Prove that it is a sub-Markov transition semigroup on `E`, the
smallest nonnegative solution of the backward equation, and that `ζ = ∞` almost surely from every
point iff it is conservative.

Prove the **Lyapunov criterion**: let `η : E → [1, ∞)` be measurable with `∫ η(y) μ(x, dy) < ∞` for
every `x`, `λ(x) ∫ (η(y) − η(x)) μ(x, dy) ≤ c η(x)` for a constant `c ≥ 0`, and
`sup {λ(x) : η(x) ≤ n} < ∞` for every `n`. Then there is no explosion. The last condition holds when
`λ` is locally bounded and the sets `{η ≤ n}` are relatively compact, as in EK (proof of Theorem
8.3.1, (3.13)–(3.15), p. 379).

Route: proved here. Let `τ_n` be the first time that `η(X) > n`. Before `τ_n` the rates are bounded,
so `τ_n ≤ ζ`, with `τ_n = ∞` only if `ζ = ∞`; Gronwall gives
`n P_x(τ_n ≤ t) ≤ E_x[η(X_{t ∧ τ_n})] ≤ η(x) e^{ct}`, so `τ_n → ∞` almost surely.

*Needs:* §§2.1, 3.2.

**Checks.**

- Pure birth with rates `λ(i) = (i + 1)²` explodes (`Σ 1/λ(i) < ∞`); with `λ(i) = i + 1` it does
  not (`η(i) = i + 1`, `c = 1`).
- Negative control for the boundedness of `λ` on `{η ≤ n}`: on `ℝ`, jump from `x_k = 1/(k + 1)` to
  `x_{k+1}` at rate `2^k`, with rate `0` elsewhere. Then `η(x) = 1 + |x|` has compact sublevel sets
  and `Aη ≤ 0`, but from `x_0` the mean of `ζ` is `Σ_k 2^{−k} = 2` and the process explodes.

### 5.2 Feller jump generators

Prove EK Theorem 8.3.1 (p. 376): for `E` locally compact, noncompact and separable, continuous
nonnegative `λ`, a weakly continuous jump kernel `μ`, and positive `γ, η ∈ C(E)` with
`1/γ, 1/η ∈ C₀(E)` satisfying EK (3.2)–(3.5), the closure of
`{(f, Af) : f ∈ C₀(E), γf ∈ C̄(E), Af ∈ C₀(E)}` is single-valued and generates a Feller semigroup
on `C₀(E)`, with `C_c(E)` as a core.

Route: EK's proof (pp. 376–379), with §§1.2, 1.4 and the nonexplosion criterion of §5.1.

*Needs:* §§1.2, 1.4, 4.2, 5.1.

**Checks.**

- On `E = ℕ` with `γ(i) = η(i) = i + 1`, the birth–death rates `λ(i)μ(i, {i + 1}) = i + 1` and
  `λ(i)μ(i, {i − 1}) = i` satisfy EK (3.2)–(3.5): `λ(i)/γ(i) = (2i + 1)/(i + 1) ≤ 2`; the jump
  kernel only charges `i ± 1`; in (3.4) the sum is `−(i + 1)/(i + 2) + 1 ≤ 1` for `i ≥ 1` and `−1/2`
  for `i = 0`, where there is no death; in (3.5) it is `1 − i/(i + 1) ≤ 1`.

### 5.3 Countable state spaces

For a countably infinite `E`, enumerated as `ℕ` and with the discrete topology, and a conservative
`Q`-matrix (nonnegative off-diagonal entries, zero row sums), prove EK Corollary 8.3.2 (p. 379):
under EK (3.17)–(3.20) with `γ(i) = η(i) = i + 1`, the closure of `{(f, Qf) : f ∈ C_c(E)}`
generates a Feller semigroup. For finite `E` prove that the semigroup of §5.1 is
ContinuousTimeMarkovChains §2.2's `exp(tQ)` and that the process of §3.2 has the transition
probabilities of that roadmap.

Route: §5.2; the finite case by uniqueness for the Kolmogorov equations (ContinuousTimeMarkovChains
§2.1).

*Needs:* §§5.1–5.2; ContinuousTimeMarkovChains §§2.1–2.2.

**Checks.**

- Birth–death chain on `ℕ` with birth rate `i + 1` and death rate `i`: nonexplosive.

### Dependencies

Layers 2–4; ContinuousTimeMarkovChains (§§2.1–2.2).

## Layer 6: the martingale problem

### 6.1 Definitions and equivalent forms

Define, for `A ⊆ B(E) × B(E)` and a probability `μ` on `E`, `IsMartingaleSolution A μ P` for a
probability measure `P` on `Cadlag E` (and for processes on arbitrary probability spaces, with the
filtration of the conventions), and `WellPosed A`. The definition carries measurability and
boundedness of the pairs of `A`: Lean's integral is `0` on nonintegrable functions, so a definition
for arbitrary functions `E → ℝ` would accept spurious solutions. Prove the equivalent formulations
(EK, Lemma 4.3.2 and Proposition 4.3.3, pp. 174–176): with `f` bounded away from zero,
`f(X_t) exp(−∫_0^t g/f(X_s) ds)` is a martingale; `e^{−λt} f(X_t) + ∫_0^t e^{−λs}(λf − g)(X_s) ds`
is a martingale for some, or every, `λ`; and that a solution for `A` solves the problem for the
linear span and the bp-closure of `A`. Prove (EK, Proposition 4.3.5, p. 178) that if solutions
exist from every point, `A` is dissipative.

Route: EK's proofs.

In `Suggested.lean`: `dynkinProcess`, `IsMartingaleSolution`, `WellPosed`.

*Needs:* §2.3; SkorokhodSpace §1.4; Mathlib `MeasureTheory.Martingale`.

**Checks.**

- `A = {(f, ½f'') : f ∈ C_c^∞(ℝ)}`: Brownian motion solves it; `{(f, f'')}` is solved by
  `√2 B`, so the factor `½` is pinned.
- A deterministic flow `x' = b(x)` solves the problem for `Af = b f'`.

### 6.2 Sample paths

Prove (EK, Theorem 4.3.6, p. 178): let `E` be separable and `A ⊆ C̄(E) × B(E)` such that `D(A)`
separates probability measures and contains a countable family that separates points. Then a
solution `X` such that for all `ε, T > 0` some compact `K` has
`P(X(t) ∈ K for all t ∈ [0, T] ∩ ℚ) > 1 − ε` has a modification with paths in `D([0,∞);E)`; and
(EK, Corollary 4.3.7, p. 179) for `E` locally compact separable and `A ⊆ C₀(E) × B(E)` with dense
domain, every solution has a modification with paths in `D([0,∞);E^Δ)`. Prove EK Theorem 4.3.8 (p.
179): if `E` is an open subset of a metric space `Ê`, `X` solves the problem for `A ⊆ B(Ê) × B(Ê)`
with paths in `D([0,∞);Ê)`, `(1_E, 0)` lies in the bp-closure of `A ∩ (C̄(Ê) × B(Ê))` and
`X(0) ∈ E` almost surely, then `X` has paths in `D([0,∞);E)` almost surely. Prove the variant EK
Proposition 4.3.9 (p. 180): the bp-closure condition may be replaced by pairs `(f_n, g_n)` of
`A ∩ (C̄(Ê) × B(Ê))` with `f_n → 1_E` boundedly and pointwise, `g_n → 0` pointwise and
`inf_{n, x} g_n(x) > −∞`.

Route: EK's proofs, through regularization of the supermartingales of §6.1 on rational times
(StochasticCalculus §2.2) and SkorokhodSpace §1.1.

*Needs:* §6.1; SkorokhodSpace §1.1; StochasticCalculus §2.2.

**Checks.**

- For `A = {(f, 0)}` every constant-in-time random variable solves the problem; its paths are
  constant.

### 6.3 Uniqueness and the Markov property

Prove:

- (EK, Theorem 4.4.1, p. 182) let `E` be separable, `A ⊆ B(E) × B(E)` linear and dissipative, and
  `A' ⊆ A` linear with `cl R(λ − A') = cl D(A') = L` for some `λ > 0`, with `L` separating. Then
  every solution is a Markov process of the semigroup on `L` generated by the closure of `A'`, and
  uniqueness holds;
- (EK, Theorem 4.4.2, p. 184) let `E` be separable and suppose that any two solutions with the same
  initial law have the same one-dimensional laws. Then:
  - (a) two solutions with the same initial law have the same finite-dimensional laws, and every
    solution is Markov;
  - (b) for `A ⊆ C̄(E) × B(E)` and a solution `X` with paths in `D`,
    `E[f(X(τ + t)) | F_τ] = E[f(X(τ + t)) | X(τ)]` for every almost surely finite stopping time `τ`;
  - (c) if moreover solutions `P_x` from every point are given and `x ↦ P_x` is measurable, then
    `E[f(X(τ + t)) | F_τ] = T(t)f(X(τ))` with `T(t)f(x) = E_x f(X_t)`: `X` is strong Markov;
- (EK, Theorem 4.4.6, p. 188) let `E` be complete separable and `A ⊆ C̄(E) × B(E)` contained in the
  bp-closure of a countable subset `A₀ ⊆ A`. If the problem for `A` is well posed in `D`, then
  `x ↦ P_x` is measurable, so it is a Markov family (`Kernel E (Cadlag E)`);
- the countable reduction for differential operators: for `L` of second order on `ℝ^d` with locally
  bounded Borel coefficients, `{(f, Lf) : f ∈ C_c^∞}` is contained in the bp-closure of a countable
  subset.

Route: EK's proofs. For the second item (EK, pp. 184–186), no regular conditional law is needed,
and for a separable `E` the space `Cadlag E` need not be standard Borel: for `F ∈ F_τ`, the shifted
process `X(τ + ·)` solves the problem, with the same initial law, under the two measures of
densities `1_F` and `E[1_F | X(τ)]`, normalized, so its one-dimensional laws agree. In the third
item `Cadlag E` is Polish (SkorokhodSpace §1.2). Countable reduction: for each ball `B_k`, the
functions of `C_c^∞` supported in `B_k` form a separable space for the `C²` norm, and `L` is
continuous from it to `B(ℝ^d)`; take the union of countable dense subsets over `k`.

In `Suggested.lean`: `wellPosed_of_oneDimensional`.

*Needs:* §§1.1, 4.2, 6.1–6.2; SkorokhodSpace §§1.2, 1.4; StochasticCalculus §2.3; Mathlib
`MeasureTheory.condExp`.

**Checks.**

- Non-uniqueness: `Af(x) = 3|x|^{2/3} f'(x)` on `C_c^∞(ℝ)`; from `δ_0`, both the constant path `0`
  and `t ↦ t³` solve it.
- Feller generators: the problem for the generator of a Feller semigroup is well posed, by the
  first item with `A' = A` and §4.2, and so is the problem for its restriction to a core.
- Continuity in (b) and (c): on `E = {−1} ∪ [0, ∞)`, wait at `−1` an exponential time of rate `1`,
  jump to `0` and move at once at unit speed; from `0` stay there, and from `x > 0` move at unit
  speed. The pairs `(1_{−1}, −1_{−1})`, `(1_{0}, 0)` and `(f_k, 1_{−1} − k 1_{x>0} f_k)`, `k ≥ 1`,
  `f_k(x) = 1_{x≥0} e^{−kx}`, determine the one-dimensional laws, but the strong Markov property
  fails at the jump; `1_{0}` is not continuous.

### 6.4 Duality

Define duality (EK, (4.33)–(4.35), pp. 188–189): `(A₁, μ)` and `(A₂, ν)` are dual with respect to
`(f, α, β)` when `E[f(X(t), Y(0)) exp ∫_0^t α(X(s)) ds] = E[f(X(0), Y(t)) exp ∫_0^t β(Y(s)) ds]`
for every `t` and all independent solutions `X` of the problem for `(A₁, μ)` and `Y` for `(A₂, ν)`,
the integrals of `|α(X)|` and `|β(Y)|` on bounded intervals being finite and both expectations
existing. Prove EK Proposition 4.4.7 (p. 189): for `E₁` complete separable, `E₂` separable,
`f ∈ M(E₁ × E₂)`, if `(A₁, μ)` and `(A₂, δ_y)` are dual with respect to `(f, 0, β)` for every
compactly supported `μ` and every `y`, `{f(·, y) : y ∈ E₂}` separates the one-dimensional laws of
the solutions for `A₁`, and the problem for `(A₂, δ_y)` has a solution for every `y`, then
uniqueness holds for the problem for `(A₁, μ)` for every `μ`. Prove the sufficient condition for
duality (EK, Theorem 4.4.11, pp. 192–193), under its integrability hypotheses (EK, (4.50)–(4.51)):
`(f(·, y), g(·, y)) ∈ A₁` for every `y`, `(f(x, ·), h(x, ·)) ∈ A₂` for every `x`, and
`g(x, y) + α(x) f(x, y) = h(x, y) + β(y) f(x, y)`. When `α = β = 0` this reads
`A₁ f(·, y)(x) = A₂ f(x, ·)(y)`. That theorem gives the identity for almost every `t`; prove that
it holds for every `t` when both sides are right-continuous in `t`, for instance for bounded `f`,
continuous in each variable, bounded `α, β` and càdlàg `X, Y`.

Route: EK's proof.

*Needs:* §6.3.

**Checks.**

- Wright–Fisher and Kingman: for `A₁ g(x) = ½ x(1 − x) g''(x)` on `[0, 1]` and the death process
  `A₂ h(n) = ½ n(n − 1)(h(n − 1) − h(n))` on `ℕ`, the function `f(x, n) = xⁿ` gives
  `A₁ f(·, n)(x) = ½ n(n − 1)(x^{n−1} − xⁿ) = A₂ f(x, ·)(n)`; the moments `E[X(t)ⁿ]` are
  determined, and they determine the law on `[0, 1]`.
- The potentials belong to the condition: for constant processes, `f = 1`, `g = h = 0`, `α = 1` and
  `β = 0`, one has `A₁ f = A₂ f`, but the two expectations are `e^t` and `1`.

### 6.5 Existence

Prove (EK, Lemma 4.5.1, p. 196): let `A ⊆ C̄(E) × C̄(E)` and `A_n ⊆ B(E) × B(E)` be such that every
`(f, g) ∈ A` has `(f_n, g_n) ∈ A_n` with `‖f_n − f‖ → 0` and `‖g_n − g‖ → 0`. If `X_n` solves the
problem for `A_n` with paths in `D` and `X_n → X` in law in `D([0,∞);E)`, then `X` solves the
problem for `A`. And (EK, Theorem 4.5.4, p. 199): for `E` locally compact separable and a linear
`A` on `C₀(E)` with dense domain satisfying the positive maximum principle, the problem for
`(A^Δ, ν)`, where `A^Δ f = A((f − f(Δ))|_E)` on `E` and `A^Δ f(Δ) = 0`, has a solution with paths
in `D([0,∞);E^Δ)` for every `ν ∈ P(E^Δ)`. If `A^Δ` satisfies the hypotheses of EK Theorem 4.3.8
(§6.2) with `Ê = E^Δ` and `ν(E) = 1`, the solution has paths in `D([0,∞);E)`; in particular when
`E` is compact and `(1, 0) ∈ A` (EK, Remark 4.5.5). The last clause of the theorem has values of
`A` in `C₀(E)`: for a differential or Lévy-type operator this is a condition on the coefficients
(§7.4).

Route: EK's proof. Lemma 4.5.3 (p. 197): for compact `E` and `A` with dense domain, the positive
maximum principle and `(1, 0) ∈ A`, the operator `n(n − A)⁻¹` is defined on `R(n − A)`, positive and
of norm `1`; by Hahn–Banach and Riesz–Markov each `f ↦ n(n − A)⁻¹ f(x)` extends to a probability
`μ_n(x, ·)`, chosen measurably in `x` by measurable selection (EK, Appendix 10; Tau Ceti's
`IsClosed.exists_measurable_forall_mem`): the pairs `(x, m)` with
`∫ (f − n⁻¹ g) dm = f(x)` for all `(f, g) ∈ A` form a closed subset of `E × P(E)` with nonempty
fibres, and `P(E)` is compact metrizable. The
bounded jump generators `A_n f = n(∫ f dμ_n − f)` (§3.1) converge to `A` on `D(A)`; their jump
processes (§3.2) solve the approximating problems; Lemma 4.5.1 and Remark 4.5.2 pass to the limit,
with relative compactness from SkorokhodSpace §§2.9–2.10.

In `Suggested.lean`: `exists_isMartingaleSolution`.

*Needs:* §§6.1–6.2, 1.4, 3.1–3.2; SkorokhodSpace §§2.6, 2.9, 2.10; Tau Ceti
`IsClosed.exists_measurable_forall_mem`.

**Checks.**

- `Af = ½a(x) f'' + b(x) f'` on `C_c^∞(ℝ)` with `a, b` continuous and bounded, `a ≥ 0`: the theorem
  gives a solution in `D([0,∞);ℝ)`; for `χ ∈ C_c^∞` equal to `1` near `0`, the pairs of
  `χ(·/n)` converge boundedly and pointwise to `(1, 0)`, so §6.2 keeps the paths in `ℝ`.
- Negative control for Lemma 4.5.1 with locally uniform convergence: on `ℕ`, start at `0`, jump to
  `n` at rate `1/n` and stay there. These processes converge in law to the constant path `0`. The
  functions `f_n = n 1_{n}` tend to `0` uniformly on compacts and `A_n f_n = 1_{0}`, but the
  constant path does not solve the problem for the pair `(0, 1_{0})`.

### 6.6 Localization

For an open `U ⊆ E`, a process `X` with paths in `D([0,∞);E)` solves the *stopped martingale
problem* for `(A, ν, U)` when `X_0` has law `ν`, `X = X(· ∧ τ_U)` almost surely, and
`f(X(t)) − ∫_0^{t ∧ τ_U} g(X(s)) ds` is a martingale for every `(f, g) ∈ A`, with `τ_U` the exit
time of the conventions (EK, (6.1)–(6.2), p. 216). Let `A ⊆ C̄(E) × B(E)`. Prove:

- (EK, Theorem 4.6.1, p. 216) for complete separable `E`, if the problem for `A` is well posed in
  `D`, then the stopped problem for `(A, ν, U)` has exactly one solution for every `ν` and `U`;
- **local uniqueness gives global uniqueness** (EK, Theorem 4.6.2, p. 217): for separable `E`, if
  the problem for `(A, ν)` has a solution in `D` for every `ν`, and `E = ⋃_k U_k` with `U_k` open
  and the stopped problem for `(A, ν, U_k)` has at most one solution for all `ν` and `k`, then the
  problem for `(A, ν)` has exactly one solution in `D` for every `ν`;
- **exhaustion** (EK, Theorem 4.6.3, p. 219): for complete separable `E`, open `U_1 ⊆ U_2 ⊆ …` and
  a fixed `ν`, if the stopped problem for `(A, ν, U_k)` has exactly one solution `X_k` for every
  `k`, with exit time `τ_k`, and `P(τ_k ≤ t) → 0` for every `t`, then the problem for `(A, ν)` has
  exactly one solution in `D`.

Route: EK's proofs, with §6.3 and the concatenation of SkorokhodSpace §1.5.

*Needs:* §§6.3, 6.5; SkorokhodSpace §1.5.

**Checks.**

- `Af = ½ f'' + b f'` with `b` locally Lipschitz and `x b(x) ≤ C(1 + x²)`: on `U_k = (−k, k)` the
  first item, for a bounded Lipschitz `b_k` equal to `b` on `U_k`, gives the stopped problems, and
  the growth condition gives `P(τ_k ≤ t) → 0`; well posed by the third item.

### 6.7 Products and bounded jump perturbations

**Products.** For complete separable `E_1, E_2` and `A_i ⊆ B(E_i) × B(E_i)` containing `(1, 0)`,
prove (EK, Theorem 4.10.1, p. 253): if uniqueness holds for the problems for `A_1` and `A_2`, it
holds for `{(f_1 f_2, g_1 f_2 + f_1 g_2) : (f_i, g_i) ∈ A_i}`, and independent initial values give
independent components.

**Bounded jump perturbations.** Let `B f(x) = λ(x) ∫ (f(y) − f(x)) μ(x, dy)` with `λ ≥ 0` bounded
Borel and `μ` a Markov kernel, and `A + B = {(f, g + Bf) : (f, g) ∈ A}`. Let `E` be complete and
separable. Prove:

- existence (EK, Proposition 4.10.2, p. 256): if the problem for `(A, ν)` has a solution in `D` for
  every `ν`, so does the problem for `(A + B, ν)`;
- the problem with a jump counter (EK, Theorem 4.10.3, p. 257): if `A ⊆ C̄(E) × B(E)`, `D(A)` is
  separating and the problem for `A` is well posed in `D` with measurable `x ↦ P_x`, then the
  problem on `E × ℕ` for the pairs with first component `f(x) h(k)`, `(f, g) ∈ A ∪ {(1, 0)}`,
  `h ∈ B(ℕ)`, and second component `g(x) h(k) + λ(x) ∫ (f(y) h(k + 1) − f(x) h(k)) μ(x, dy)` is
  well posed in `D`. Adjoining `(1, 0)` changes neither the solutions for `A` nor those for
  `A + B`; EK's proof uses it, through EK Theorem 4.10.1. If `(X, N)` solves it, then `X` solves
  the problem for `A + B` (EK, Remark 4.10.4). This gives uniqueness for `A + B` only among the
  solutions that arise as such a first component;
- **uniqueness over a Feller generator**: if `E` is locally compact and `A ⊆ C₀(E) × C₀(E)` is
  linear and its closure is the generator of a Feller semigroup `T`, then the problem for `A + B`
  is well posed in `D`.

§7.5 proves uniqueness when `A` is a diffusion operator, by constructing the counter from `X`.

Route: EK proves the first two items by concatenation at the rings of a Poisson clock of
positive rate `λ̄ ≥ sup λ`, accepting a ring at `x` with probability `λ(x)/λ̄`.

For the third item we give a direct proof. Let `m_t` be the law of `X_t` for a solution `X`.
Taking expectations in the martingale problem gives the forward Kolmogorov equation
`∂ₜm_t = (A + B)^* m_t` in weak form,
`m_t f = m_0 f + ∫_0^t m_s(Af + Bf) ds`. This identity extends from `D(A)` to the domain of
the generator of `T`, since `B` is bounded from `C₀(E)` to `B(E)`. Applying it along
`s ↦ T(t − s)f` gives `m_t f = m_0 T(t)f + ∫_0^t m_s(B T(t − s)f) ds`, first for
`f` in the domain, then for `f ∈ C₀(E)`. For two solutions with the same initial law,
`u(t) = sup |m_t f − m'_t f|` over a countable dense subset of the unit ball of `C₀(E)` is the
total variation norm of `m_t − m'_t`, and `u(t) ≤ 2‖λ‖ ∫_0^t u(s) ds`, so `u = 0` by Gronwall. §6.3
concludes; `B(E)`-valued `B` is allowed, so `λ` and `μ` need not be continuous.

In `Suggested.lean`: `wellPosed_add_jumpGenerator`.

*Needs:* §§1.3, 3.2, 4.2, 6.1, 6.3; SkorokhodSpace §1.5.

**Checks.**

- Brownian motion plus jumps of size `±1` at rate `1`: well posed, and the solution is `B_t + S_t`
  for an independent compound Poisson process `S`.
- Negative control for uniqueness over a well-posed `A`: on `{0, 1}²` let `A = 0` on the span of
  `1, x_1, x_2`. Each coordinate of a solution is a `{0, 1}`-valued martingale, hence constant, so
  the problem is well posed. Let `B` flip both bits simultaneously at rate `1`. The chain of `B`
  and the chain flipping the two bits independently, each at rate `1`, both solve the problem for
  `A + B`, since both send `x_i` to `1 − 2x_i`; from `(0, 0)` they give `{x_1 ≠ x_2}` the
  probabilities `0` and `½(1 − e^{−4t})`. Here `D(A)` is not separating and its closure is not a
  Feller generator on `C({0, 1}²)`.
- The pair `(1, 0)` is needed in the counter problem: on a one-point space, `A = {(0, 0)}` is well
  posed and its domain separates the probabilities, but all the pairs `f(x) h(k)`, `f ∈ D(A)`,
  vanish and leave the counter free.

### 6.8 Time-dependent generators

For `A ⊆ B(E) × B(E × [0,∞))`, `X` solves the time-dependent martingale problem when
`f(X(t)) − ∫_0^t g(X(s), s) ds` is a martingale for every `(f, g) ∈ A` (EK, (7.1), p. 221). Prove
(EK, Theorem 4.7.1, p. 221): with `A⁰ = {(fγ, γg + fγ') : (f, g) ∈ A, γ ∈ C_c¹([0,∞))}`, `X` solves
the problem for `A` with respect to a filtration iff the space–time process `(X(t), t)` solves the
problem for `A⁰` with respect to it. Prove that when `(1, 0) ∈ A`, a solution `(X, H)` of the
problem for `A⁰` with paths in `D` and `H(0) = 0` has `H(t) = t` almost surely, so that solutions
for `A` from time `0` correspond to solutions for `A⁰` with initial clock `0`; from initial clock
`r` they correspond to solutions started at time `r`. Through this correspondence uniqueness,
existence and the (time-inhomogeneous) Markov property of §§6.3 and 6.5 transfer. For `g` only
locally bounded in time the statement is unchanged, since `γ` has compact support.

Route: EK's proof; the clock from the pairs `(γ, γ')` of `A⁰`, whose problem is that of the flow of
unit translation.

*Needs:* §§6.1, 6.3, 6.5.

**Checks.**

- For `A(t) f = ½ σ(t)² f''` and `X(0) = x`, the solution is a Gaussian process with mean `x` and
  variance `∫_0^t σ²`.
- Without the initial clock the correspondence fails: `(X(r + t), r + t)` solves the problem for
  `A⁰` and is not of the form `(X(t), t)`.

### 6.9 Diffusion operators and continuous paths

Prove the **continuity criterion**: let `E` be complete and separable, `A ⊆ B(E) × B(E)`, and let
`f, g : E × E → ℝ` be bounded Borel functions such that

- `(f(·, y), g(·, y))` is in the bp-closure of the linear span of `A` for every `y`;
- `y ↦ f(x, y)` and `y ↦ g(x, y)` are continuous for every `x`, and `g(x, x) = 0`;
- `inf {f(x, y) − f(y, y) : x, y ∈ K, ρ(x, y) ≥ ε} > 0` for every compact `K` and `ε > 0`.

Then every solution of the martingale problem for `A` with paths in `D([0,∞);E)` has continuous
paths almost surely. (EK, Chapter 4, Problem 19, p. 265, states a criterion of this kind with the
condition `lim_{y→x} g(x, y) = g(x, x) = 0` for every `x`.)

Let `L f = ½ Σ a_ij ∂_i∂_j f + Σ b_i ∂_i f` on `C_c^∞(ℝ^d)`, with `a` symmetric nonnegative and
`a, b` Borel and locally bounded, possibly time-dependent (§6.8). Prove:

- every solution of the martingale problem for `L` with paths in `D([0,∞);ℝ^d)` has continuous
  paths almost surely. Consequently the laws on `D([0,∞);ℝ^d)` of solutions are the images under
  `Cadlag.ofContinuous` of the solutions on `C([0,∞);ℝ^d)`, and the problem is well posed in `D`
  iff it is well posed on continuous paths. This identifies the martingale problem of
  StochasticCalculus §10.2, stated on continuous paths, with the one of §6.1;
- separately (EK, Proposition 5.3.5, p. 295), under the growth condition
  `|a(t, x)| ≤ K(1 + |x|²)`, `x · b(t, x) ≤ K(1 + |x|²)` (EK, (3.20)), every measurable solution,
  with no assumption on its paths, has a modification with continuous paths.

Route: the criterion, proved here. Fix `T` and a grid `t_i = iT/n` of `[0, T]`. Approximating
`X(t_i)` by `F_{t_i}`-measurable variables with countably many values, the martingale property for
fixed `y` and the continuity in `y` give `Σ_i E[f(X(t_{i+1}), X(t_i)) − f(X(t_i), X(t_i))] = E
∫_0^T g(X(s), X(t_{i(s)})) ds`, with `t_{i(s)}` the last grid time before `s`. Outside the
countably many jump times of the path `X(t_{i(s)}) → X(s)`, so the right side tends to `0` by
dominated convergence. On the left all terms are nonnegative, by the third condition with
`K = {x, y}`, and a jump of size more than `ε` in `(0, T]` contributes in the limit at least the
infimum over the compact closure of the path on `[0, T]`; conclude by Fatou.

For `L`: take `f(x, y) = ψ(x − y) − 1`, `ψ` smooth, positive outside `0`, equal to `|z|⁴` near `0`
and to `1` outside a ball, so that `f(·, y) ∈ C_c^∞`. The derivatives of `ψ` of orders one and two
are bounded, continuous and vanish at `0`, so `g(x, y) = L(ψ(· − y))(x)` is continuous in `y` and
`g(x, x) = 0`. When `a, b` are only locally bounded, run the same proof for the process stopped at
the exit time `τ` of a ball (§6.6), with the factor `1_{s ≤ τ}` in the integral, whose integrand is
then bounded, and let the radius tend to infinity. EK Proposition 5.3.5: the space–time process
solves the problem of §6.8, EK Corollary 4.3.7 (§6.2) gives paths in the compactification, EK
Proposition 4.3.9 (§6.2), with cutoffs `f_n(t, x) = γ(t/n) φ(|x|²/n²)`, `γ` and `φ` smooth,
nonincreasing, compactly supported and equal to `1` near `0`, whose generators are bounded below
under (3.20), keeps them in `[0,∞) × ℝ^d`, and the first item applies.

*Needs:* §§6.1, 6.2, 6.6, 6.8; SkorokhodSpace §1.2 (`Cadlag.isClosedEmbedding_ofContinuous`).

**Checks.**

- Brownian motion: `f(x, y) = |x − y|⁴` near the diagonal gives
  `½ ∂²_x |x − y|⁴ = 6|x − y|²`, which vanishes at `x = y`.
- Negative control: for the Poisson generator `f(x + 1) − f(x)` and any `f` satisfying the third
  condition, `g(y, y) = f(y + 1, y) − f(y, y) > 0`.
- Negative control for continuity in `y`: let `X_t = (t, N_t)` with `N` a Poisson process of rate
  `1`, `f((r, k), (s, l)) = 1 − e^{−(r−s)²} + 1_{k≠l}`, and `g(·, y)` the generator of `X` applied
  to `f(·, y)`, except that `g(y, y)` is set to `0`. For fixed `y` this changes the integrand at
  one time at most, so `X` solves the problem for these pairs, and the third condition holds; but
  `X` jumps. Here `g(x, y) → 1` as `y → x`, `y ≠ x`, with the same integer coordinate.

### Dependencies

Layers 1–4; SkorokhodSpace §§1.1–1.5, 2.6, 2.9, 2.10; StochasticCalculus §§2.2, 2.3.

## Layer 7: Lévy-type generators and jump diffusions

### 7.1 Lévy-type operators

On `ℝ^d`, a *Lévy-type operator* is
`Lf(x) = ½ Σ a_ij(x) ∂_ij f(x) + b(x)·∇f(x) + ∫ (f(x + y) − f(x) − 1_{|y|≤1} y·∇f(x)) ν(x, dy)`
on `C_c²(ℝ^d)`, with `a, b` Borel, `a(x)` symmetric nonnegative, and `ν` a kernel of Lévy measures
(`ν(x, {0}) = 0`, `n(x) := ∫ min(1, |y|²) ν(x, dy) < ∞`). Prove:

- `Lf` is Borel, and locally bounded when `a`, `b` and `n` are locally bounded;
- `Lf ∈ B(ℝ^d)` when `a`, `b` are locally bounded and `n` is bounded;
- `L` satisfies the positive maximum principle;
- `L` is conservative when `a`, `b` and `n` are bounded;
- **countable reduction**: when `a`, `b` are locally bounded and `n` is bounded,
  `{(f, Lf) : f ∈ C_c^∞}` is contained in the bp-closure of a countable subset, so §6.3 gives a
  measurable `x ↦ P_x` when the problem is well posed in `D`.

Route: proved here. Outside the support of `f`, `Lf(x) = ∫ f(x + y) ν(x, dy)`. Conservativeness:
for `χ ∈ C_c^∞` equal to `1` near `0` with `0 ≤ χ ≤ 1`, the functions `L(χ(·/n))` are uniformly
bounded and tend to `0` pointwise, the large jumps by dominated convergence. Countable reduction:
as in §6.3, since `‖Lf‖_∞ ≤ C_k ‖f‖_{C²}` for `f` supported in the ball `B_k`; where `f` and `∇f`
vanish, the small jumps contribute at most `½ ‖∇²f‖_∞ n(x)`.

In `Suggested.lean`: `levyTypeOperator`.

*Needs:* §§1.4, 6.3; LevyProcesses §5.2 (`levyGenerator`).

**Checks.**

- The Poisson generator `Lf(x) = f(x + 1) − f(x)` is the Lévy-type operator with `a = 0`,
  `ν(x, ·) = δ_1` and `b = 1`. The truncation `1_{|y|≤1}` keeps `y = 1`, so `b = 0` would give
  `f(x + 1) − f(x) − f'(x)` instead.
- For the same generator, take `U = (−∞, 1/2)` as in §4.4 and `f ∈ C_c^∞(ℝ)` supported in
  `(1/2, 3/2)` with `f(1) = 1`. Then `f` vanishes on the closure of `U`, yet `Lf(0) = 1`.
- For the Poisson generator, a change of variables in `∫ (Lf) ρ dx` gives
  `L^*ρ(x) = ρ(x − 1) − ρ(x)` for a Lebesgue density `ρ`. In the Fokker–Planck equation the
  gain at `x` comes from `x − 1`.
- Local boundedness of `n` does not give bounded images: on `ℝ`, let `a = b = 0` and let `ν(x, ·)`
  be `1 + |x|` times the law of `V − x`, `V` uniform on `[0, 1]`. For `f = 1` on `[0, 1]`,
  `Lf(x) = 1 + |x|` for large `|x|`.

### 7.2 Courrège's theorem

Prove: a linear operator `L` from `C_c²(ℝ^d)` to the Borel functions satisfying the positive maximum
principle is `Lf(x) = L'f(x) + c(x) f(x)` with `L'` of Lévy type (§7.1) and `c ≤ 0`, with `a`, `b`,
`c` Borel and `ν` a kernel. Continuous images are Courrège's setting (Courrège 1965/66, exposé 2,
for `C_c^∞` and continuous images, with proof; Bony, Courrège and Priouret 1968); the `C_c²` form is
stated without proof as Kolokoltsov, Theorem 3.6.7, p. 121.

Route: for fixed `x`, the positive maximum principle bounds `|Lf(x)|` by a constant times the `C²`
norm of `f` for `f` supported in a fixed ball, and makes `f ↦ Lf(x)` nonnegative on nonnegative
functions vanishing near `x`. This functional extends to `C_c(ℝ^d ∖ {x})` and Riesz–Markov gives a
measure, whose translate by `−x` is `ν(x, ·)`; the moment condition near `x` comes from the action
on `|y − x|² χ(y)`, with `0 ≤ χ ≤ 1` a cutoff equal to `1` near `x`; far from `x`, if `0 ≤ h ≤ 1`
is supported outside the support of `χ`, then `χ + h` is maximal at `x`, so `Lh(x) ≤ −Lχ(x)`, which
bounds the mass. The remainder is supported at `x`, of order two, hence a differential operator,
with a nonnegative second-order part. Measurability in `x`: `ν(x, ·)` is determined by the Borel
functions `x ↦ Lf(x)` for a countable family of tests `f`, used at the points `x` outside their
supports, and `a`, `b`, `c` are then read on coordinate functions times cutoffs.

In `Suggested.lean`: `courrege`.

*Needs:* §7.1; Mathlib `RealRMK.rieszMeasure`.

**Checks.**

- `Lf = −½ f''` fails the positive maximum principle and is not of Lévy type.
- Negative control for Borel images: for `V ⊆ ℝ` not Borel and `z ≠ 0`,
  `Lf(x) = 1_V(x) (f(x + z) − f(x))` satisfies the positive maximum principle, and no kernel
  represents it: with `ψ ∈ C_c^∞` vanishing near `0` and `ψ(z) = 1`, the function
  `x ↦ L(ψ(· − x))(x) = 1_V(x)` would be Borel.

### 7.3 Lévy generators are Feller

Let `C₀^∞(ℝ^d)` be the space of smooth functions all of whose derivatives, of order zero included,
are in `C₀(ℝ^d)`. Prove (EK, Theorem 8.3.4, p. 380): for constant `(a, b, ν)` the closure `G` of
`{(f, Lf) : f ∈ C_c²(ℝ^d)}` is single-valued and generates a Feller semigroup on `C₀(ℝ^d)`, with
`C_c^∞(ℝ^d)` as a core. The semigroup is `T(t)f(x) = ∫ f(x + y) m_t(dy)` for a weakly continuous
convolution semigroup of probability measures `m_t`; for `d = 1`, `m_t` is the law at time `t` of
the Lévy process of triplet `(b, a, ν)` of LevyProcesses §1.4.

Route: not EK's, which uses Stroock's uniqueness (§7.6); proved here in every dimension. Let `ν_n`
be the restriction of `ν` to `{|y| > 1/n}` and `L_n` the operator with `ν_n` in place of `ν`. The
convolution of the Gaussian law of covariance `ta` and mean `t(b − ∫_{1/n<|y|≤1} y ν(dy))` with the
compound Poisson law of intensity `t ν_n` gives a convolution semigroup `T_n` on `C₀(ℝ^d)` with
generator `L_n` on `C₀^∞`. The semigroups `T_n` commute, so
`‖T_n(t)f − T_m(t)f‖ ≤ t ‖L_n f − L_m f‖` for `f ∈ C₀^∞`, and `L_n f → Lf` uniformly since
`∫_{|y|≤1/n} |y|² ν(dy) → 0`. The limit `T(t)` is a strongly continuous positive contraction
semigroup of convolution operators, and passing to the limit in
`T_n(t)f − f = ∫_0^t T_n(s) L_n f ds` shows that its generator is `L` on `C₀^∞`. That space is
dense and invariant under convolution, hence a core (§1.2). For `f ∈ C₀^∞` and cutoffs `χ(·/n)`,
the functions `χ(·/n) f` converge to `f` uniformly with their derivatives of orders one and two, so
`L(χ(·/n) f) → Lf` uniformly by Taylor's formula, and `C_c^∞` is a core. `C_c²` functions are in
the domain by mollification. Conservativeness is §7.1. The identification for `d = 1` is through
the characteristic function.

*Needs:* §§1.2, 1.4, 2.4, 3.1, 7.1; LevyProcesses §1.4.

**Checks.**

- Brownian motion (`a = 1`, `b = 0`, `ν = 0`): the heat semigroup and `G = ½ d²/dx²`.
- The Schwartz space is not invariant: for the Cauchy semigroup on `ℝ` and nonnegative nonzero
  `f ∈ C_c^∞`, `T(t)f(x) ~ t (π x²)⁻¹ ∫ f` as `|x| → ∞`.

### 7.4 Existence for continuous coefficients

Let `L` be a Lévy-type operator (§7.1) with `a`, `b` and `n` bounded and `Lf ∈ C₀(ℝ^d)` for every
`f ∈ C_c^∞(ℝ^d)`. Prove that the martingale problem for `{(f, Lf) : f ∈ C_c^∞}` has a solution with
paths in `D([0,∞);ℝ^d)` for every initial law.

Prove a sufficient condition for `Lf ∈ C₀(ℝ^d)`. Let `θ : ℝ^d → [0, 1]` be continuous with compact
support, equal to `1` near `0`, and
`b_θ(x) = b(x) + ∫ y (θ(y) − 1_{|y|≤1}) ν(x, dy)`, the drift for the truncation `θ`. Suppose that
`a` and `b_θ` are bounded and continuous, that `x ↦ min(1, |y|²) ν(x, dy)` is bounded and continuous
for the weak topology of finite measures on `ℝ^d`, and that `ν(x, K − x) → 0` as `|x| → ∞` for
every compact `K`. Then `Lf ∈ C₀(ℝ^d)` for `f ∈ C_c²(ℝ^d)`.

Route: §6.5 applied to `L` on `C_c^∞`, and the conservativeness of §7.1 with EK Theorem 4.3.8 (§6.2)
to keep the paths in `ℝ^d`. Sufficient condition: the integrand of `L` with truncation `θ`, divided
by `min(1, |y|²)`, is bounded, and continuous in `(x, y)` for `y ≠ 0`; the limit measure does not
charge `0`, so the mapping theorem applies. At infinity, `|Lf(x)| ≤ ‖f‖ ν(x, supp f − x)`.

*Needs:* §§6.2, 6.5, 7.1.

**Checks.**

- Existence without uniqueness: `a = 0`, `ν = 0` and the bounded continuous drift
  `b(x) = 3 min(|x|^{2/3}, 1)`; from `0`, the constant path and the path equal to `t³` for `t ≤ 1`
  and to `1 + 3(t − 1)` afterwards both solve the problem (`(t³)' = 3t² = 3(t³)^{2/3}`).
- Negative control for jumps from infinity: `ν(x, ·)` the law of `V − x`, `V` uniform on `[0, 1]`,
  varies continuously, but `Lf(x) = 1` for large `|x|` when `f = 1` on `[0, 1]`.
- Negative control for small jumps: continuity of `ν(x, ·)` on every `{|y| ≥ ε}` does not suffice.
  Let `r = min(|x|, ½)`, `ν(0, ·) = 0`, and for `x ≠ 0` let `ν(x, ·)` be `r⁻²` times the law of
  `rW`, `W` uniform on `[1, 2]`, with `a = b = 0`. For `f = x²` near `0`, `Lf(x) = E[W²]` for small
  `x ≠ 0`, while `Lf(0) = 0`.

### 7.5 Jump diffusions with bounded jump intensity

Let `a`, `b` be Borel and locally bounded on `ℝ^d`, `a` symmetric nonnegative,
`Af = ½ a : ∇²f + b·∇f` on `C_c^∞`, and suppose that the martingale problem for `A`
(StochasticCalculus §10.2; §6.9 for its reading on `D`) is well posed. Let
`Bf(x) = λ(x) ∫ (f(x + y) − f(x)) μ(x, dy)` with `λ ≥ 0` bounded Borel and `μ` a Markov kernel; the
size of the jumps is not restricted. Prove that the problem for `A + B` is well posed in `D`, with
a measurable family of solutions, and that the process is the diffusion with jumps inserted at the
accepted rings of a Poisson clock of rate `λ̄ ≥ sup λ`, `λ̄ > 0`, a ring at `x` being accepted with
probability `λ(x)/λ̄`.

Route: existence and the description are §6.7; measurability is §6.3. Uniqueness, proved here: one
may assume `μ(x, {0}) = 0`, replacing `λ(x)` by `λ(x)(1 − μ(x, {0}))` and `μ(x, ·)` by its
conditional law on `{y ≠ 0}`, or by a fixed `δ_{y₀}`, `y₀ ≠ 0`, where `μ(x, {0}) = 1`; `B` does not
change (for `d = 0` there is nothing to prove). Let `X` be a solution with paths in `D`.

1. *Compensator of the jumps.* For `φ ∈ C_c^∞(ℝ^d × ℝ^d)` vanishing near the diagonal, `Σ_{s≤t}
   φ(X_{s−}, X_s) − ∫_0^t λ(X_s) ∫ φ(X_s, X_s + y) μ(X_s, dy) ds` is a martingale: apply the grid
   argument of §6.9 to `D_i = φ(X(t_i), X(t_{i+1}))`, where `A(φ(x, ·))(x) = 0`. Here an equality
   is needed, not Fatou's inequality: the martingale property for `φ(x, ·)` and for `φ(x, ·)²`
   gives `|E[D_i | F_{t_i}]| ≤ C(t_{i+1} − t_i)` and `E[D_i² | F_{t_i}] ≤ C(t_{i+1} − t_i)`, so the
   sums `Σ D_i` are bounded in `L²`, hence uniformly integrable; they converge on each path to the
   sum over the jumps, and one passes to the limit against indicators of `F_s`. By monotone limits,
   the number `N_t` of jumps of `X` in `(0, t]` has `E N_t ≤ ‖λ‖ t`, and by a monotone class
   argument the formula extends to bounded Borel `φ` vanishing on the diagonal and to bounded
   integrands left-continuous and adapted in `s`.
2. *`(X, N)` solves the counter problem of §6.7.* On a grid,
   `f(X)h(N)` has increments `h(N(t_i)) (f(X(t_{i+1})) − f(X(t_i)))` and
   `f(X(t_{i+1})) (h(N(t_{i+1})) − h(N(t_i)))`. In the limit the first have compensator
   `h(N)(Af + Bf)(X)` and the second, by 1, `(h(N + 1) − h(N)) λ(X) ∫ f(X + y) μ(X, dy)`; the sum is
   the second component of §6.7's pair.
3. The counter problem is well posed (§6.7; `C_c^∞` is separating; the pair `(1, 0)` is adjoined,
   and step 2 holds for it), so the law of `(X, N)`, hence of `X`, is determined by that of `X_0`.

*Needs:* §§6.3, 6.7, 6.9, 7.1.

**Checks.**

- Ornstein–Uhlenbeck plus Poisson jumps of size `1` at rate `λ`: the stationary mean is `λ/θ` for
  `dX = −θX dt + dB + dN`.
- The locality of `A` is used in step 1: if `A` itself jumps, `N` also counts the jumps of `A`.

### 7.6 Stroock's uniqueness theorem

Prove (Stroock, Theorem 4.3, p. 232; EK, Theorem 8.3.3, pp. 379–380): let `a : [0,∞) × ℝ^d → S_d`
be bounded, continuous and positive-definite-valued, `b : [0,∞) × ℝ^d → ℝ^d` bounded and Borel, and
`μ(t, x, dy)` measures on `ℝ^d ∖ {0}` such that `(t, x) ↦ ∫_Γ |y|²(1 + |y|²)⁻¹ μ(t, x, dy)` is
bounded and continuous for every Borel `Γ ⊆ ℝ^d`. Then the time-dependent martingale problem (§6.8)
for `{(f, Gf) : f ∈ C_c^∞(ℝ^d)}` is well posed, with EK's Lévy generator (EK, (3.21), p. 379)
`Gf(x) = ½ Σ a_ij(t, x) ∂_i∂_j f(x) + Σ b_i(t, x) ∂_i f(x) + ∫ (f(x + y) − f(x) − y·∇f(x)/(1 +
|y|²)) μ(t, x; dy)`. EK's truncation `(1 + |y|²)⁻¹` differs from §7.1's `1_{|y|≤1}` by the drift
`∫ y (1_{|y|≤1} − (1 + |y|²)⁻¹) μ(t, x, dy)`, which is bounded under these hypotheses, so the
theorem holds in either convention.

Route: Stroock's perturbation and localization, with the a priori estimate and the existence for
Borel `b` proved here. Solutions have modifications in `D([0,∞);ℝ^d)` by EK Corollary 4.3.7 and
Theorem 4.3.8 (§6.2), for the space–time process (§6.8). Fix a finite `p > max(d, (d + 2)/2)`, with
conjugate exponent `q`. *Test functions*: adjoin `(1, 0)` first, which fixes the clock (§6.8). The
tests of §6.8 are products `f(x)γ(t)`; finite sums of them, with supports in one compact set,
approximate every function of `C_c^∞([0,∞) × ℝ^d)` with its derivatives of order one in `t` and two
in `x`, and the operators below are bounded for these norms, so the martingale property holds for
all such functions.

1. *Frozen coefficients, small jumps.* Let `π_N` be the projection of `ℝ^d` on the closed ball of
   radius `N`. Replace `a(t, x)` and `μ(t, x, ·)` by their values at `(t ∧ N, π_N(x))`. Then `a` is
   uniformly continuous and uniformly elliptic, and `∫_{|y|≤δ} |y|² μ(t, x, dy) → 0` uniformly as
   `δ → 0`, by Dini's theorem. For `0 < δ ≤ 1` split `G = L + B`, where
   `Bf(x) = ∫_{|y|>δ} (f(x + y) − f(x)) μ(t, x, dy)` has bounded intensity and `Lf = ½ a : ∇²f +
   b'·∇f + ∫_{|y|≤δ} (f(x + y) − f(x) − y·∇f(x)) μ(t, x, dy)` has the bounded Borel drift `b' = b +
   ∫_{|y|≤δ} y |y|² (1 + |y|²)⁻¹ μ(dy) − ∫_{|y|>δ} y (1 + |y|²)⁻¹ μ(dy)`. Steps 2–5 treat `L`, for
   `δ` small depending on `N`.
2. *Parabolic estimates.* For a constant positive definite `A` with heat semigroup `S(t)` of
   `½ A : ∇²`, let `Rf(s, x) = ∫_0^∞ e^{−αt} S(t)f(s + t, ·)(x) dt` on `[0,∞) × ℝ^d`. Prove, with
   constants uniform for `A` in a compact set of positive definite matrices and for `α ≥ 1`,
   `‖Rf‖_∞ ≤ C ‖f‖_p` and `‖∇Rf‖_p ≤ C α^{−1/2} ‖f‖_p` (Hölder and Young), `‖∇²Rf‖_p ≤ C ‖f‖_p`,
   and `‖sup_{y≠0} |Rf(s, x + y) − Rf(s, x) − y·∇Rf(s, x)| / |y|²‖_p ≤ C ‖f‖_p` (Stroock,
   (A.4)–(A.7), pp. 238–243). The kernel of `∇²R` is singular for the parabolic scaling
   `(t, x) ↦ (r²t, rx)`, so the isotropic theorem of PDE §2.3 does not apply as stated: carry out
   its Calderón–Zygmund argument on parabolic cylinders. The last bound follows at each fixed `s`
   from Morrey's inequality for `∇Rf`: for `d < r < p` the supremum is at most
   `C (M(|∇²Rf|^r)(x))^{1/r}`, `M` the maximal function in `x`, bounded on `L^{p/r}`.
3. *A priori estimate for every solution.* Let `X` be càdlàg and adapted, and let `a_s`, `b_s`,
   `μ_s` be progressive, with `|a_s − A| ≤ ε`, `|b_s| ≤ C_0`, `μ_s` carried by `{0 < |y| ≤ 1}` and
   `∫ |y|² μ_s(dy) ≤ ε`, such that for `f ∈ C_c^∞([0,∞) × ℝ^d)` the process `f(t, X_t)` minus the
   integral of `∂_s f + L_s f` is a martingale, `L_s` being the operator of these coefficients at
   `X_s`. Prove `E ∫_0^∞ e^{−αs} |f(s, X_s)| ds ≤ C ‖f‖_p` for `ε ≤ ε_0` and `α ≥ α_0`, where `ε_0`
   depends only on `p`, `d` and the ellipticity of `A`, and `α_0` and `C` also on `C_0`. The order
   matters: `ε_0` fixes `δ` in step 1, and the bound on `b'` depends on `δ`. Let `ρ` be a bounded
   probability density on `ℝ^d`. The measure `m(f) = ∫ ρ(z) E ∫_0^∞ e^{−αs} f(s, X_s + z) ds dz`
   has the density `h(s, x) = e^{−αs} E[ρ(x − X_s)]`, with `‖h‖_∞ ≤ ‖ρ‖_∞` and `‖h‖_1 = 1/α`, so
   `‖m‖_q = ‖h‖_q < ∞`, with a bound that depends on `ρ`; nothing is assumed on the law of `X_s`.
   For `f ∈ C_c^∞` and fixed `z`, the coefficients staying those along the path of `X`, apply the
   martingale property to `(s, x) ↦ e^{−αs} χ(x/k) Rf(s, x + z)`, `χ` a cutoff (`Rf` need not have
   compact support), and let `k → ∞`: the derivatives are bounded and the jump term is at most a
   constant times `|y|²`. Integration against `ρ(z) dz` gives `|m(f)| ≤ ‖Rf‖_∞ + m(½ε |∇²Rf| + C_0
   |∇Rf| + ε sup_{y≠0} |Rf(· + y) − Rf − y·∇Rf| / |y|²)`, `ε` absorbing a dimensional constant. By
   2 this is at most `(C + ½ ‖m‖_q) ‖f‖_p`; since `‖m‖_q` is finite, `‖m‖_q ≤ 2C`, whatever `ρ` is.
   Let `ρ(z) dz → δ_0`, on continuous `f` with compact support: the occupation measure
   `f ↦ E ∫_0^∞ e^{−αs} f(s, X_s) ds` has a density of norm at most `2C` in `L^q`, and the estimate
   holds for every Borel `f`.
4. *Existence for `L`.* When `b'` is continuous, use §7.4 on `ℝ^{d+1}` with the time coordinate,
   for coefficients extended to `t < 0` by their value at `0`. In general let `b^n` be uniformly
   bounded and continuous with `b^n → b'` in `L^p_loc`, and `X^n` solutions with the same initial
   law. Let `ζ_{k+1}` be the first time after `ζ_k` at which `(t, X^n_t)` is at distance at least
   `r` from its value at `ζ_k`, or has a left limit that is. For `r` small, 3 applies from `ζ_k`
   with `A = a(ζ_k, X^n(ζ_k))`, after replacing `X^n_t`, `t ≥ ζ_{k+1}`, by
   `X^n(ζ_{k+1}) + A^{1/2} W_{t − ζ_{k+1}}`, the jump at `ζ_{k+1}` included, `W` a standard
   Brownian motion independent of `X^n`, conditionally on `F_{ζ_k}`: the stopped martingales and
   those of the continuation fit together, and the coefficients are `(A, 0, 0)` from `ζ_{k+1}` on.
   The mean number of `ζ_k ≤ T` is bounded. Let `ψ` be smooth on space–time, `0 ≤ ψ ≤ 1`, equal to
   `0` near the position at `ζ_k` and to `1` at distance at least `r` from it. Then
   `ψ(t, X^n_t) + C(t − ζ_k)`, `C = C(r)`, is a submartingale after `ζ_k`, of conditional mean at
   most `2Ch` at `ζ_k + h`, and the maximal inequality, which sees left limits, gives
   `P(ζ_{k+1} − ζ_k ≤ h | F_{ζ_k}) ≤ C(r) h` after doubling `C(r)`. If `C(r) h ≤ ½`, each duration
   truncated at `h` has conditional mean at least `h/2`, and those begun before `T` add up to at
   most `T + h`. Hence `E ∫_0^T |f(s, X^n_s)| ds ≤ C(T) ‖f‖_p`, uniformly in `n`. The laws of the
   `X^n` are tight: cutoffs at scale `ρ`, with derivatives `O(ρ⁻¹)` and `O(ρ⁻²)`, give compact
   containment in the same way, and SkorokhodSpace §§2.9–2.10 apply, the drifts of smooth tests
   being uniformly bounded. The limits `X` satisfy the same bound; compare `b^n` and `b'` with a
   fixed `b^m` to pass to the limit in `E[H ∫ (b^n·∇f)(s, X^n_s) ds]`, `H` a bounded continuous
   function of the values at finitely many earlier times at which `X` is almost surely continuous.
   §6.5 alone does not suffice, since `b^n → b'` only in `L^p_loc`.
5. *Uniqueness for `L`.* Suppose first that `|a(t, x) − A| ≤ ε` everywhere. Then
   `K = (L − ½ A : ∇²)R` has norm at most `½` on `L^p`, and every solution started at time `s`
   satisfies `E[Rf(s, X_s)] = E ∫_0^∞ e^{−αt} (f − Kf)(s + t, X_{s+t}) dt` for `f ∈ C_c^∞`, hence
   for `f ∈ L^p` by 2 and 3. Since `I − K` is invertible, the law of `X_{s+t}` is determined for
   almost every `t` (test products of functions of time with a countable measure-determining family
   in space), hence for every `t` by right-continuity, and §6.3 gives uniqueness. In general, every
   point of space–time has a closed box on which `|a − A| ≤ ε` for a constant `A`; composing `a`
   with the projection on the box gives a problem of the first kind, well posed by 4. Localization
   (§6.6, first and second items), for the relative interiors of countably many such boxes,
   concludes.
6. *Large jumps.* `B` is put back by §6.7 for existence, and by the counter argument of §7.5 in
   space–time for uniqueness. The operator `L` is not local, so the counter counts the jumps of
   size more than `δ` only: the test functions `φ(x, x')` of §7.5 are compactly supported in
   `{|x' − x| > δ}`, and jumps of size exactly `δ` belong to `L`. The pair `(1, 0)` is adjoined as
   in §7.5. The measurable families that §6.7 asks for, for `L` and then for `G`, come from the
   countable reduction of §7.1 in space–time: the increments are `(0, y)`, the norm of the tests
   includes `‖∂_t f‖_∞`, and the functions of time alone come from `(1, 0)`.
7. *Removal of `N`.* Conclude by the exhaustion of §6.6 with `U_N = {t < N, |x| < N}`. The exit
   times tend to infinity in probability. Write `G` as a part with jumps of size at most `1`,
   compensated, whose coefficients and drift are bounded independently of `N` and `δ`, and the
   jumps of size more than `1`, obtained from the rings of a Poisson clock of constant rate
   `Λ > sup μ(t, x, {|y| > 1})`: a ring at `(t, x)` gives no jump with probability
   `1 − μ(t, x, {|y| > 1})/Λ`, and otherwise a jump of law proportional to `1_{|y|>1} μ(t, x, dy)`,
   so that for `ρ ≥ 1` the jump exceeds `ρ` with probability `μ(t, x, {|y| > ρ})/Λ`. The first part
   is well posed by steps 1–6. Between successive rings, the process leaves the ball of radius `ρ`
   about its position before `T` with probability at most `C T (ρ⁻¹ + ρ⁻²)`, by the maximal
   inequality of step 4. Given `η > 0`, bound the number of rings, take a compact set for the
   initial law, and then alternately enlarge it for the motion between rings and for the jump at
   the next ring, whose size is controlled because `μ(t, x, {|y| > ρ}) → 0` as `ρ → ∞`, uniformly
   for `(t, x)` in a compact set, by Dini's theorem (conditioning on an accepted jump would divide
   by a rate that may tend to `0`). After finitely many steps this gives a compact set that the
   process leaves before `T` with probability at most `η`, uniformly in large `N`.

For diffusions compare Stroock–Varadhan, §7.1 and Theorem 7.2.1 (pp. 174–187).

*Needs:* §§6.2, 6.3, 6.5, 6.6, 6.7, 6.8, 7.1, 7.4, 7.5; SkorokhodSpace §§2.9, 2.10;
StochasticCalculus §§1.2, 2.2, 2.3; PDE §§1.4, 2.3; Tau Ceti `TauCeti.eLpNorm_maximalFunction_le`.

**Checks.**

- For `d = 1`, `a ≡ 1`, `b(x) = sign(x)`, `μ = 0`: well posed although `b` is discontinuous.
- The freezing of step 1 is needed: `a(x) = 1/(1 + x²)` on `ℝ` satisfies the hypotheses and is not
  uniformly elliptic, so no `ε` in step 3 serves for all `x`.
- Positive definiteness is needed: for `d = 1`, `a = 0`, `μ = 0`, uniqueness fails for the bounded
  continuous drift of the first check of §7.4.
- Bounds on `∫ |y|² (1 + |y|²)⁻¹ μ(dy)` alone do not give tightness: the processes with jumps of
  size `n` at rate `1`, started at `0`, satisfy them uniformly, and `P(|X^n_1| ≥ n) = 1 − e^{−1}`.
  Hence the removal of the large jumps in step 1 and the compactness argument of step 7.

### Dependencies

Layers 1, 3, 6; §§2.4, 4.2; SkorokhodSpace §§2.9, 2.10; LevyProcesses §§1.4, 5.2;
StochasticCalculus §§1.2, 2.2, 2.3; PDE §§1.4, 2.3.

## Layer 8: convergence

### 8.1 Feller processes on varying state spaces

Let `E` be locally compact and separable, `T` a Feller semigroup on `C₀(E)`, `E_n` metric spaces,
`η_n : E_n → E` Borel, and `π_n f = f ∘ η_n`. Prove:

- (EK, Theorem 4.2.11, p. 172) let `Y_n` be Markov processes in `E_n` with semigroups `T_n` on
  `B(E_n)` given by transition functions, such that `X_n = η_n(Y_n)` has paths in `D([0,∞);E)`. If
  `‖T_n(t)π_n f − π_n T(t)f‖ → 0` for all `f ∈ C₀(E)` and `t ≥ 0`, and `X_n(0) → ν` in law, then
  `X_n → X` in law in `D([0,∞);E)`, where `X` is the process of `T` with initial law `ν`;
- (EK, Theorem 4.2.12, p. 173) the same for `X_n(t) = η_n(Y_n(⌊t/ε_n⌋))`, with `Y_n` Markov chains
  with transition operators `T_n` on `B(E_n)`, `ε_n > 0`, `ε_n → 0`, and `T_n^{⌊t/ε_n⌋}` in place of
  `T_n(t)`;
- the hypothesis on semigroups follows from convergence of generators on a core of `T` (§1.5) when
  `T_n` is strongly continuous on a closed subspace `L_n ⊆ B(E_n)` containing `π_n(C₀(E))`, and in
  discrete time from convergence of `ε_n⁻¹(T_n − I)` on a core.

Route: EK's proofs, as for §4.2.

*Needs:* §§1.5, 4.2.

**Checks.**

- Moran model: `E_N = {0, 1/N, …, 1}`, `η_N` the inclusion into `[0, 1]`, jumps `x → x ± 1/N` each
  at rate `N² x(1 − x)/2`, which is `0` at the end points (the Moran chain of population `N` run at
  speed `N`). For `f ∈ C³[0, 1]` and `0 < x < 1`, `A_N f(x) = ½N² x(1 − x)(f(x + 1/N) + f(x − 1/N)
  − 2f(x)) = ½ x(1 − x) f''(x) + O(1/N)`, so the chains converge to the Wright–Fisher diffusion,
  whose generator is the closure of `½ x(1 − x) f''` on polynomials (§1.4: polynomials are mapped
  to polynomials of no larger degree, so the range condition holds).
- Negative control for the initial laws: with all generators `0` and `X_n(0) = n mod 2`, there is no
  convergence in law.
- Negative control for the paths of `η_n(Y_n)`: for the translation `Y_n(t) = t` and `η_n = 1_ℚ`,
  `η_n(Y_n)` is not right-continuous.

### 8.2 Convergence of finite-dimensional laws

Let `E` be complete separable and `A ⊆ C̄(E) × C̄(E)` linear, such that the closure of `A`
generates a strongly continuous contraction semigroup on `L = cl D(A)`. Let `X_n` be progressive
`E`-valued processes relative to complete filtrations `G^n_t`, and `X` a Markov process of this
semigroup, with `X_n(0) → X(0)` in law. Let `Â_n` be the set of pairs `(ξ, φ)` of real
`G^n`-progressive processes with `sup_{s≤T} E|ξ(s)| < ∞` and `sup_{s≤T} E|φ(s)| < ∞` for every `T`
and `ξ(t) − ∫_0^t φ(s) ds` a `G^n`-martingale. Let `M ⊆ C̄(E)` be separating, and suppose that
either `L` is separating and `{X_n(t)}` is relatively compact in law for every `t`, or `L` is
convergence determining.

Prove (EK, Theorem 4.8.2, pp. 226–227): the finite-dimensional laws of `X_n` converge to those of
`X` iff for every `(f, g) ∈ A` and `T > 0` there are `(ξ_n, φ_n) ∈ Â_n` with
`sup_n sup_{s≤T} E|ξ_n(s)| < ∞`, `sup_n sup_{s≤T} E|φ_n(s)| < ∞`, and
`E[(ξ_n(t) − f(X_n(t))) Π_i h_i(X_n(t_i))] → 0`, `E[(φ_n(t) − g(X_n(t))) Π_i h_i(X_n(t_i))] → 0`
for all `k ≥ 0`, `0 ≤ t_1 < ⋯ < t_k ≤ t ≤ T` and `h_i ∈ M` (EK, (8.8)–(8.11)). The last two follow
from `E|ξ_n(t) − f(X_n(t))| → 0` and `E|φ_n(t) − g(X_n(t))| → 0` (EK, (8.12)).

Prove (EK, Corollary 4.8.4, p. 230): when `X_n = η_n(Y_n)` with `Y_n` a progressive Markov process
relative to `G^n_t` in a metric space `E_n` and `η_n` Borel, the pairs may be taken of the form
`(f_n(Y_n), g_n(Y_n))` with `(f_n, g_n)` in the full generator (§1.3) of `Y_n`; and the version for
Markov chains (EK, Corollary 4.8.5, p. 230).

Route: EK's proof.

*Needs:* §§1.3, 1.5, 2.3.

**Checks.**

- The continuous-time random walk with generator `A_n` of §1.5 (steps `±1/n`, total rate `n²`): the
  conditions hold for `f ∈ C_c^∞`, with `ξ_n = f(X_n)` and `φ_n = A_n f(X_n)`.
- The same walk with steps at the times `kδ`, `δ = n⁻²`: this pair need not be in `Â_n`. From `0`,
  with `f(x) = x²` near `[−1, 1]`, `f(X_n(t)) − ∫_0^t A_n f(X_n(s)) ds = −t` on `[0, δ)`. Take
  `φ_n = A_n f(X_n)` and `ξ_n(t) = f(X_n(t)) + (t − δ⌊t/δ⌋) φ_n(t)`: then `ξ_n − ∫ φ_n` is the
  martingale of the discrete chain, and `|ξ_n − f(X_n)| ≤ δ ‖A_n f‖_∞`.

### 8.3 Convergence in `D`

In the setting of §8.2, suppose that `X_n` and `X` have paths in `D([0,∞);E)`, that `L` contains an
algebra that separates points, and that the compact containment condition of SkorokhodSpace §2.9
holds. Prove that each of the following gives `X_n → X` in law in `D([0,∞);E)`:

- (EK, Corollary 4.8.6, p. 231) the pairs `(ξ_n, φ_n)` of §8.2 can be chosen with
  `E[sup_{t ∈ [0,T] ∩ ℚ} |ξ_n(t) − f(X_n(t))|] → 0` and `sup_n E[‖φ_n‖_{p,T}] < ∞` for some
  `p ∈ (1, ∞]` (EK, (8.33)–(8.34));
- (EK, Corollary 4.8.7, p. 232) `X_n = η_n(Y_n)` as in §8.2, and for every `(f, g) ∈ A` and `T > 0`
  there are `(f_n, g_n)` in the full generator of `Y_n` and `G_n ⊆ E_n` such that the event
  `{Y_n(t) ∈ G_n for all t ≤ T}` is measurable and has probability tending to `1`,
  `sup_n ‖f_n‖ < ∞`, and `f_n − f ∘ η_n → 0`, `g_n − g ∘ η_n → 0` uniformly on `G_n`;
- the same corollary with semigroups: for every `f ∈ L` and `T > 0` there are such `G_n` with
  `T_n(t)(f ∘ η_n) − (T(t)f) ∘ η_n → 0` uniformly on `G_n` for each `t ≤ T`.

Route: EK's proofs, with SkorokhodSpace §§2.6, 2.9, 2.10. Its §2.10 asks for bounds on all of
`[0,∞)`: stop `ξ_n` at `T` and set `φ_n = 0` after `T`.

*Needs:* §§8.2, 4.2; SkorokhodSpace §§2.6, 2.9, 2.10.

**Checks.**

- The condition `sup_n ‖f_n‖ < ∞` is needed (EK, Remark 4.8.8, p. 232).
- Compact containment and convergence of finite-dimensional laws do not give convergence in `D`: the
  deterministic paths `1_{[1+1/n, 1+2/n)}` take values in `{0, 1}` and their finite-dimensional laws
  converge to those of `0`, but they do not converge in `D([0,∞);ℝ)` (SkorokhodSpace §2.8). Here no
  choice of `(ξ_n, φ_n)` satisfies the first item.

### 8.4 Convergence through martingale problems

Let `E` be complete separable, `A ⊆ C̄(E) × C̄(E)`, `ν ∈ P(E)`, and suppose that the problem for
`(A, ν)` has at most one solution in `D`. Let `X_n` be `G^n_t`-adapted with paths in `D([0,∞);E)`
and `X_n(0) → ν` in law, and let `M ⊆ C̄(E)` be separating and `Â_n` be as in §8.2. Prove:

- (EK, Theorem 4.8.10, pp. 234–235) if `{X_n}` is relatively compact in law in `D`, then `X_n`
  converges in law in `D` to a solution of the problem for `(A, ν)` iff there is a countable
  `Γ ⊆ [0,∞)` such that for every `(f, g) ∈ A` and `T > 0` there are `(ξ_n, φ_n) ∈ Â_n` satisfying
  the four conditions of §8.2, the last two only for times `t_i, t ∉ Γ` (EK, (8.51)–(8.54));
- (EK, Corollary 4.8.15, p. 236) without relative compactness: if compact containment holds, the
  closure of the linear span of `D(A)` contains an algebra that separates points, and the
  `(ξ_n, φ_n)` can moreover be chosen to satisfy (8.33)–(8.34) of §8.3, then `X_n` converges in law
  to the solution, which exists;
- (EK, Corollaries 4.8.16, p. 236, and 4.8.17, p. 237) under the same two assumptions, the second
  condition of §8.3 for processes `X_n = η_n(Y_n)`, or its analogue for Markov chains
  `X_n(t) = η_n(Y_n(⌊α_n t⌋))`, `α_n → ∞`, gives the same conclusion.

Route: EK's proofs: identify the limit points by the martingale identity tested against products of
functions of the past.

*Needs:* §§6.1, 6.3, 8.2, 8.3; SkorokhodSpace §§2.6, 2.9, 2.10.

**Checks.**

- The continuous-time random walk of §8.2 again, through martingale problems:
  `A = {(f, ½ f'') : f ∈ C_c^∞(ℝ)}`, `ξ_n = f(X_n)`, `φ_n = A_n f(X_n)`.

### Dependencies

Layers 1–6; SkorokhodSpace §§2.6, 2.9, 2.10.

## Layer 9: stationary laws

### 9.1 Characterizations

A probability `μ` is *stationary* for a well-posed problem when the solution for `(A, μ)` is a
stationary process. Prove:

- (EK, Lemma 4.9.1, p. 238) if the problem for `A` is well posed, `μ` is stationary iff the solution
  `X` for `(A, μ)` has `X(t)` of law `μ` for every `t`;
- (EK, Proposition 4.9.2, p. 239) if moreover `A` generates a strongly continuous contraction
  semigroup `T` on a closed separating subspace `L ⊆ B(E)` and `D` is a core of `A`, then `μ` is
  stationary iff `∫ T(t)f dμ = ∫ f dμ` for all `f ∈ L` and `t`, iff `∫ Af dμ = 0` for all `f ∈ D`.

Route: EK's proofs.

*Needs:* §§1.2, 6.3.

**Checks.**

- Ornstein–Uhlenbeck `Af = ½f'' − x f'` with core `C_c^∞(ℝ)`: `μ = 𝒩(0, ½)`. The unbounded `f = x²`,
  `Af = 1 − 2x²`, `∫ Af dμ = 0`, is reached from the core by cutoffs and Gaussian moments. Negative
  control: `∫ Af d𝒩(0, 1) = −1`.

### 9.2 Existence

Prove:

- (EK, Theorem 4.9.3, p. 240) suppose that the problem for `A` is well posed and that `A` generates
  a strongly continuous contraction semigroup on a closed separating subspace `L ⊆ C̄(E)`. Then
  weak limits along `t_n → ∞` of the time averages `t_n⁻¹ ∫_0^{t_n} P(X(s) ∈ ·) ds` are stationary.
  The same holds for any Markov semigroup that maps `C̄(E)` to `C̄(E)`; in particular, if `E` is
  compact, a stationary law exists;
- (EK, Lemma 4.9.7, p. 242) for `E` locally compact, noncompact and separable, if
  `φ(X(t)) − ∫_0^t ψ(X(s)) ds` is a supermartingale with `φ ≥ 0`, `ψ ≤ C` Borel and `ψ(x) → −∞` at
  infinity, the time averages for `t ≥ 1` are tight;
- (EK, Theorem 4.9.9, p. 243) for `E` locally compact and separable and a conservative transition
  semigroup that maps `C̄(E)` to `C̄(E)`, if such a supermartingale exists for a measurable Markov
  process `X` of this semigroup with `φ ≥ 0`, `ψ ≤ C` and only `limsup_{x→Δ} ψ(x) < 0`, then a
  stationary law exists; the time averages need not be tight;
- (EK, Theorem 4.9.17, p. 248) for `E` locally compact and separable and a linear `A` on `C₀(E)`
  satisfying the positive maximum principle, with `D(A)` an algebra dense in `C₀(E)`, and a
  probability `μ` on `E`, if `∫ Af dμ = 0` for all `f ∈ D(A)`, then the problem for `(A, μ)` has a
  stationary solution. It has a modification with paths in `D([0,∞);E^Δ)` (§6.2), and in
  `D([0,∞);E)` when `A^Δ` satisfies the hypotheses of EK Theorem 4.3.8.

Route: EK's proofs.

*Needs:* §§6.2, 6.5, 9.1; Mathlib's Prokhorov theorem.

**Checks.**

- Brownian motion on `ℝ` has no stationary law; time averages from `δ_0` are not tight.
- Ornstein–Uhlenbeck: `φ(x) = x²`, `ψ(x) = 1 − 2x²` satisfies the second item.
- Continuity of the semigroup is needed in the first item, even on a compact space: §11.8 has a
  process on `[0, 1]` whose time averages converge to a law that is not stationary.

### Dependencies

Layer 6; §1.2; Mathlib's Prokhorov theorem.

## Layer 10: diffusion approximations and density-dependent processes

### 10.1 The diffusion approximation theorem

Let `a` be continuous, symmetric nonnegative and `b` continuous on `ℝ^d`, such that the martingale
problem for `½ a : ∇² + b·∇` on `C_c^∞` on continuous paths is well posed (StochasticCalculus
§10.2). Let `X_n`, `B_n` be processes with paths in `D([0,∞);ℝ^d)` and `A_n` symmetric
matrix-valued with càdlàg entries and `A_n(t) − A_n(s)` nonnegative for `s ≤ t`, such that
`M_n = X_n − B_n` and `M_n M_nᵀ − A_n` are local martingales for the filtration generated by
`X_n, B_n, A_n`. With `τ_n^r = inf{t : |X_n(t)| ≥ r or |X_n(t−)| ≥ r}`, suppose that for all
`r, T > 0`

- `E[sup_{t ≤ T∧τ_n^r} |X_n(t) − X_n(t−)|²] → 0`, `E[sup_{t ≤ T∧τ_n^r} |B_n(t) − B_n(t−)|²] → 0`,
  `E[sup_{t ≤ T∧τ_n^r} |A_n(t) − A_n(t−)|] → 0`;
- `sup_{t ≤ T∧τ_n^r} |B_n(t) − ∫_0^t b(X_n(s)) ds| → 0` and
  `sup_{t ≤ T∧τ_n^r} |A_n(t) − ∫_0^t a(X_n(s)) ds| → 0` in probability.

Prove (EK, Theorem 7.4.1, pp. 354–355): if `X_n(0) → ν` in law, then `X_n → X` in law in
`D([0,∞);ℝ^d)`, `X` the diffusion started at `ν`.

Prove the Markov chain form (EK, Corollary 7.4.2, p. 355): let `Y_n` be Markov chains on `ℝ^d` with
kernels `p_n`, `X_n(t) = Y_n(⌊nt⌋)`, `b_n(x) = n ∫_{|y−x|≤1} (y − x) p_n(x, dy)` and
`a_n(x) = n ∫_{|y−x|≤1} (y − x)(y − x)ᵀ p_n(x, dy)`. If `X_n(0) → ν` in law and, for all `r, ε > 0`,
`sup_{|x|≤r} |a_n(x) − a(x)| → 0`, `sup_{|x|≤r} |b_n(x) − b(x)| → 0` and
`sup_{|x|≤r} n p_n(x, {y : |y − x| ≥ ε}) → 0`, then `X_n → X`.

Route: EK's proof: relative compactness of the processes stopped at `τ_n^r` as for the martingale
central limit theorem (EK, Theorem 7.1.4), an estimate to prove here for stopped vector-valued
local martingales, since SkorokhodSpace §4.6 is scalar and in discrete time; identification of the
limits by the martingale problem, and §6.6 to remove the stopping.

*Needs:* §§6.6, 6.9, 8.4; SkorokhodSpace §§2.10, 3.5.

**Checks.**

- Simple random walk: `a = 1`, `b = 0`, giving Brownian motion.
- Negative control for the second moments of the jumps: let `X_n` be compound Poisson on `ℝ` with
  jumps `±n` with equal probabilities, at total rate `n⁻²`, `B_n = 0` and `A_n(t) = t`. Then `X_n`
  and `X_n² − A_n` are martingales and the jumps on `[0, T]` vanish with probability at least
  `1 − T/n²`, so they tend to `0` in probability, but the limit is the path `0`, not Brownian
  motion; `E[sup_{t≤T} |X_n(t) − X_n(t−)|²]` tends to `T`.

### 10.2 Density-dependent population processes: law of large numbers

Let `β_l : S → [0, ∞)`, `l ∈ ℤ^d`, be Borel on `S ⊆ ℝ^d`, such that `x ∈ S ∩ n⁻¹ℤ^d` and
`β_l(x) > 0` imply `x + l/n ∈ S`. Let `X_n` be the jump process on `S ∩ n⁻¹ℤ^d` jumping by `l/n` at
rate `n β_l(x)`, and `F(x) = Σ_l l β_l(x)`. Suppose that for every compact `K ⊆ S`

- `Σ_l |l| sup_{x∈K} β_l(x) < ∞` (EK, (2.6), p. 456);
- `F` is Lipschitz on `K`.

Construct all `X_n` from one family of independent Poisson processes `N_l` of rate `1` (EK, (2.3),
p. 455): `X_n(t) = X_n(0) + Σ_l (l/n) N_l(n ∫_0^t β_l(X_n(s)) ds)`, up to the explosion time `ζ_n`,
with `X_n(0)` independent of the `N_l`. Prove (EK, Theorem 11.2.1, p. 456): if `X_n(0) → x_0`
almost surely and `x' = F(x)`, `x(0) = x_0`, has a solution in `S` on `[0,∞)`, then for every `t`,
almost surely, `ζ_n > t` for all large `n` and `sup_{s ≤ t} |X_n(s) − x(s)| → 0`. Here `S` is
locally compact, so that the path `x([0, t])` has a compact neighbourhood in `S`.

Route: EK's proof: the representation by random time changes; the uniform law of large numbers
`sup_{u≤v} |n⁻¹ N_l(nu) − u| → 0` (Tau Ceti's Poisson strong law and monotonicity), summed over
`l ≠ 0`: with `c_l = sup_K β_l`, the centred terms with `|l| > m` are at most
`n⁻¹ Σ_{|l|>m} |l| N_l(n t c_l) + t Σ_{|l|>m} |l| c_l`, whose almost sure limit is
`2t Σ_{|l|>m} |l| c_l` by the strong law for the increments of the weighted sum, and this is small
for large `m`; Gronwall; localization to a compact neighbourhood of the solution, which also
excludes explosion before `t` for large `n`.

*Needs:* §§3.2, 5.1; Tau Ceti `IsFilteredPoissonProcess`,
`ProbabilityTheory.HasIndepIncrements.ae_tendsto_div_of_hasLaw_poissonMeasure`.

**Checks.**

- Pure death on `S = [0, ∞)`, `β_{−1}(x) = x`, `x_0 = 1`: `X_n(t) → e^{−t}`.
- Logistic on `S = [0, ∞)`, `β_1(x) = x`, `β_{−1}(x) = x²`: `x' = x − x²`, only locally Lipschitz.
- Explosion can occur for every `n`: for `S = [0, ∞)`, `β_1(x) = x²`, `X_n(0) = 1/n`, `x_0 = 0`, the
  solution is `x = 0`, but `E ζ_n = Σ_{k≥1} n/k² < ∞`.
- Negative control for the first condition, on `S = ℝ`: for `q ≥ 2` let
  `β_q(1/q) = β_{−q}(1/q) = 1`, all other values being `0`. Then `F = 0`, but from
  `X_n(0) = 1/n → 0` the process waits an exponential time of rate `2n`, jumps by `±1` and stops.

### 10.3 Density-dependent population processes: central limit theorem

In the setting of §10.2, suppose that for every compact `K ⊆ S`, `Σ_l |l|² sup_{x∈K} β_l(x) < ∞`
(EK, (2.23), p. 458), that the `β_l` are continuous and that `F` has a `C¹` extension to a
neighbourhood in `ℝ^d` of `x([0, T])` for every `T`. Since `X_n` may explode, choose compact sets
`K_1 ⊆ K_2 ⊆ …` of `S` whose interiors in `S` cover `S`, and let `X̃_n` be `X_n` stopped at its
first exit `τ_n` from `K_n`, the exit position being kept. Its jump rates are bounded, so its paths
are in `D([0,∞);ℝ^d)`, and by §10.2 the probability that `X̃_n ≠ X_n` somewhere on `[0, T]` tends
to `0` for every `T`. If no `X_n` explodes, the result below holds for `X_n` itself. Prove (EK,
Theorem 11.2.3, p. 458): if `V_n = √n (X̃_n − x)` has `V_n(0) → V_0` with `V_0` deterministic, then
`V_n → V` in law in `D([0,∞);ℝ^d)`, where `V` is the Gaussian process solving
`V(t) = V_0 + U(t) + ∫_0^t ∂F(x(s)) V(s) ds`, `U` a centred continuous Gaussian process with
independent increments and covariance `∫_0^t Σ_l l lᵀ β_l(x(s)) ds`. If `V_n(0)` converges in law
to a random `V_0`, the same equation holds with `V_0` independent of `U`; `V` is then Gaussian only
if `V_0` is.

Route: EK's proof. The centred processes `n^{−1/2}(N_l(nu) − nu)` converge jointly, for finitely
many `l`, to independent Brownian motions (SkorokhodSpace §4.2 at integer times, and the maximum
over unit intervals); compose with the time changes `∫_0^{t∧τ_n} β_l(X_n(s)) ds`, stopped because
the rates of `X_n` are not controlled after `τ_n`, which converge by §10.2 (SkorokhodSpace §3.3);
the sum of the terms with `|l| > m`, stopped at the first exit from a fixed compact neighbourhood
`K` of `x([0, T])` in `S`, which by §10.2 comes after `T` with probability tending to `1`, is a
martingale with orthogonal summands (no common jumps), so Doob's inequality bounds the expected
square of its supremum on `[0, T]` by `4T Σ_{|l|>m} |l|² sup_K β_l`, uniformly in `n`; on
`{τ_n > T}`, whose probability tends to `1`, linearize `F` along `x` and use Gronwall: `V` is a
continuous function of `(V_0, U)`. Since `X_n(0)` is independent of the `N_l`, `V_n(0)` and the
centred processes converge jointly to a product law; for random `V_0`, §10.2 is used along
subsequences on which `X_n(0) → x_0` almost surely.

*Needs:* §10.2; SkorokhodSpace §§2.1, 3.3, 4.2; StochasticCalculus §§2.2, 2.3.

**Checks.**

- Pure death with `x_0 = 1`, `V_0 = 0`: `Var V(t) = e^{−t}(1 − e^{−t})`, the limit of the binomial
  variance.
- Negative control for second moments: constant rates `β_{±q} = q^{−5/2}`, `q ≥ 1`, satisfy the
  conditions of §10.2 with `F = 0`, but `Σ_l l² β_l = ∞`.

### Dependencies

Layers 3, 5, 6, 8; StochasticCalculus §§2.2, 2.3; SkorokhodSpace §§2.1, 2.10, 3.3, 3.5, 4.2.

## Layer 11: piecewise-deterministic Markov processes

### 11.1 Local characteristics

Define `PDMPData` (Davis, §24, pp. 57–62): a countable index set `K`; for each `ν ∈ K` an open
`E⁰_ν ⊆ ℝ^{d(ν)}` and a vector field `𝔛_ν`, locally Lipschitz on an open set containing `E⁰_ν` and
every boundary point that is the limit in finite time, forwards or backwards, of an integral curve
in `E⁰_ν`, with local flow `φ_ν(t, ζ)`; the boundary hitting time `t*(x)`, with the requirement
that the flow does not explode when `t*(x) = ∞`. Write `∂^±E⁰_ν` for the boundary points
`φ_ν(±t, ζ)`, `ζ ∈ E⁰_ν`, `t > 0`, first reached by the flow run forwards (`+`) and backwards
(`−`), and define

- the state space `E = ⨆_ν E_ν`, `E_ν = E⁰_ν ∪ (∂⁻E⁰_ν ∖ ∂⁺E⁰_ν)`: entrance points belong to it,
  exit points do not;
- the boundary `Γ* = ⨆_ν ∂⁺E⁰_ν`;
- the ambient space `Ē = ⨆_ν cl E⁰_ν`, the disjoint union of the closures, which is Polish, with
  `E` and `Γ*` as Borel subsets (Davis, p. 58, for the metric).

The other data are a Borel rate `λ : E → [0,∞)` with `t ↦ λ(φ(t, x))` integrable near `0`, and a
Markov kernel `Q : Kernel (E ∪ Γ*) E` with `Q({x}; x) = 0` for `x ∈ E` with `λ(x) > 0` (Davis asks
it for every `x ∈ E`; where `λ(x) = 0` the kernel is not used, and on a one-point component the
condition could fail). Define the survivor function
`F(t, x) = 1_{t < t*(x)} exp(−∫_0^t λ(φ(s, x)) ds)` (Davis, (24.2), p. 59), the integral being
taken in `[0, ∞]` (Mathlib's `lintegral`) and `exp(−∞) = 0`, and the **active boundary** `Γ ⊆ Γ*`
(Davis, p. 61): the points `z ∈ Γ*` with `F(t−, φ(−t, z)) > 0` for some `t > 0`, that is, those
reached with positive probability before a spontaneous jump. `Q` matters on `E ∪ Γ` only. The
structure `PDMPData` of `Suggested.lean` is the special case of one component `E = ℝ^d` with no
boundary, a globally Lipschitz field and a bounded rate, used in §11.7. The
*standard conditions* (Davis, (24.8), p. 62) add `E_x N_t < ∞` for the number `N_t` of jumps up to
`t` (Davis, (24.4), p. 60). Prove the sufficient condition (Davis, (24.6), p. 60): `λ` bounded and
either `t* ≡ ∞`, or `Q(A_ε; x) = 1` on `Γ*` with `A_ε = {t* ≥ ε}` for some `ε > 0`.

Route: proved here; Mathlib's flows of locally Lipschitz vector fields (`IsIntegralCurve`,
Picard–Lindelöf). Measurability: `t*` is lower semicontinuous on `E⁰_ν`, and `z ∈ ∂⁺E⁰_ν` iff for
some `n` the points `φ(−s, z)`, `0 < s ≤ 1/n`, are in `E⁰_ν`: a countable union over `n` of
countable intersections over `k` of the relatively open conditions that the compact arc `φ(−s, z)`,
`1/k ≤ s ≤ 1/n`, lies in `E⁰_ν` (rational times do not suffice); similarly for `∂⁻E⁰_ν`. For
(24.6): the spontaneous jumps are dominated by a Poisson process `N'` of rate `sup λ`; between two
of them the forced jumps after the first are at least `ε` apart, so there are at most
`N'_t + 1 + t/ε` forced jumps in `[0, t]`.

*Needs:* Mathlib `ProbabilityTheory.Kernel`, `IsIntegralCurve`, `IsPicardLindelof`.

**Checks.**

- Davis (24.5), p. 60: with `λ = 0` and boundary jumps landing ever closer to the boundary, jump
  times accumulate; (24.4) fails.
- Davis (24.7), p. 61: on `[0, 1)` with unit speed and `λ(x) = 1/(1 − x)`, `Γ* = {1}` but the first
  jump is spontaneous almost surely, so `Γ = ∅`.
- The integral in `F` must be allowed to be `∞`: on `E⁰ = (−1, 2)` with unit speed, let
  `λ(x) = 1/(1 − x)` for `x < 1` and `λ = 0` for `x ≥ 1`. From `0` the first jump comes before time
  `1 < t*(0) = 2`, and `F(t, 0) = 0` for `t ≥ 1`; a Bochner integral, equal to `0` for a function
  that is not integrable, would give `F(t, 0) = 1` for `1 ≤ t < 2`.
- The field must be Lipschitz up to the boundary points that are used: `x' = √x` on `(0, ∞)` is
  locally Lipschitz inside and reaches `0` backwards in finite time, but from `0` both `t²/4` and
  the curves that first wait at `0` are integral curves.
- The telegraph process: `K = {±1}`, `E⁰_ν = ℝ`, `𝔛_ν = ν ∂_x`, `λ` constant, `Q` flips `ν`;
  `t* ≡ ∞` and (24.6) holds.

### 11.2 Construction

Construct the PDMP from an i.i.d. sequence of uniform variables on `[0,1]` (the Hilbert cube,
Davis, p. 59): successive jump times by inverting `F(·, x)`, post-jump positions by measurable
sampling from `Q`. Prove that under the standard conditions the process has values in `E` and paths
in `D([0,∞);Ē)`, the left limits being in `E ∪ Γ*`, that the map from the uniform variables to
`Cadlag Ē` is measurable, jointly with the starting point, and that the laws `P_x` form a Markov
kernel from `E` to `Cadlag Ē`, with the Markov property of the conventions, read for bounded Borel
functions on `Ē` that vanish outside `E`. On the null event where the jump times accumulate, the
path is set to a constant. When `t* ≡ ∞`, the left limits are in `E` and the paths are in
`D([0,∞);E)`.

Route: Davis, §24; sampling by Mathlib's
`ProbabilityTheory.Kernel.exists_measurable_map_eq_unitInterval` for the standard Borel space `E`;
path measurability from the evaluations (SkorokhodSpace §1.4); the Markov property at a
deterministic time from the multiplicative property `F(s + t, x) = F(s, x) F(t, φ(s, x))` for
`s < t*(x)`.

*Needs:* §11.1; SkorokhodSpace §§1.1, 1.4; Mathlib
`ProbabilityTheory.Kernel.exists_measurable_map_eq_unitInterval`; RandomTelegraphProcess §2.3.

**Checks.**

- Telegraph process: the position at time `t` has the law of RandomTelegraphProcess §2.3.
- Why the ambient space: on `E = [0, 1)` with unit speed, `λ = 0` and `Q(·; 1) = δ_0`, the path
  `(x + t) mod 1` has left limit `1 ∉ E` at time `1 − x`, so it is not in `D([0,∞);E)`.

### 11.3 The strong Markov property

Let `𝔉_t` be the intersection over the initial laws `m` on `E` of the completions of the natural
filtration of the PDMP by the null sets of `P_m` (Davis, p. 63). Prove (Davis, Theorem (25.3), p.
63, and Theorem (25.5), p. 64): `𝔉_t` is right-continuous, and the PDMP is a homogeneous strong
Markov process: `E_x[f(x_{T+s}) 1_{T<∞} | 𝔉_T] = P_s f(x_T) 1_{T<∞}` for every `𝔉_t`-stopping time
`T`. Prove that `P_t` maps `B(E)` to `B(E)` (Davis, (27.4), p. 76).

Route: Davis's proof. The PDMP up to time `t` is a function of the associated jump process of
positions after jumps and jump counts (Davis, (25.2), p. 63). Prove first, for jump processes on a
Borel space, the description of `𝔉_T` and of stopping times between consecutive jump times: for
each initial law `m`, on `{T_k ≤ T < T_{k+1}}`, `T` is `P_m`-almost surely equal to a Borel function
of `X_0` and of the times and marks of the first `k` jumps (Davis, Appendix A2, for a fixed start).

*Needs:* §11.2.

**Checks.**

- Davis (25.7), p. 66: on `ℝ≥0`, let `x_t = x + t` for `x > 0`, and from `0` wait an exponential
  time `T` before moving at unit speed. The strong Markov property fails at `T` (at time `T` the
  process sits at `0` but moves at once, while from `0` it waits). The PDMP with `K = {1, 2}`,
  `E₁ = {0}`, `E₂ = ℝ≥0`, `λ₁(0) = 1`, `λ₂ = 0` and `Q(·; (1, 0)) = δ_{(2, 0)}` splits `0` into two
  states and is strong Markov.
- The description of stopping times holds only almost surely: for the Poisson process, `{T_1 = 1}`
  is null for every initial law, so it is in `𝔉_0`, and the time equal to `1/3` on it and to `1/2`
  elsewhere is a stopping time; before the first jump it is not a function of `X_0`.

### 11.4 Martingales of marked point processes

For the jump times `T_k` and post-jump positions of a PDMP, define the counting measure `p` on
`ℝ≥0 × E`, the counter `p*` of boundary jumps, and the compensator `p̃(t, A) = ∫_0^t Q(A; x_s)
λ(x_s) ds + ∫_0^t Q(A; x_{s−}) dp*(s)` (Davis, (26.2), p. 66). Fix a starting point `x`. Let `L¹(p)`
be the predictable `g` with `E_x ∫_{[0,t]×E} |g| dp < ∞` for all `t`, and `L¹_loc(p)` those for
which this holds up to each of a sequence of stopping times increasing to infinity; in the next
sections a condition `𝔅f ∈ L¹(p)` or `𝔅f ∈ L¹_loc(p)` is required for every `x`. In this section and
the next two, a local martingale is one under `P_x` (StochasticCalculus §2.4) whose paths are almost
surely càdlàg, and processes are equal when they are indistinguishable. Prove:

- `p(t ∧ T_k, A) − p̃(t ∧ T_k, A)` is a martingale for every `k` and `A` (Davis, (26.6)–(26.7),
  p. 67);
- `L¹(p) = L¹(p̃)` and `L¹_loc(p) = L¹_loc(p̃)`; for `g ∈ L¹_loc(p)`,
  `M^g_t = ∫_{[0,t]×E} g dp − ∫_{[0,t]×E} g dp̃` is well defined, both integrals being finite, and
  is a local martingale, and a martingale for `g ∈ L¹(p)` (Davis, (26.11)–(26.12), p. 69);
- **representation**: every local martingale `M` of `𝔉_t` is `M_t = M_0 + M^g_t`, for all `t`
  almost surely, for some `g ∈ L¹_loc(p)` (Davis, (26.12), p. 69, from Appendix A5).

Route: Davis, Appendix A (A1–A5, pp. 257–277): the single-jump process and its compensator,
then concatenation.

*Needs:* §§11.2–11.3; StochasticCalculus §2.4; Mathlib `MeasureTheory.Martingale`.

**Checks.**

- For the Poisson process (`K = ℕ`, zero vector field, `λ ≡ 1`, `Q(·; i) = δ_{i+1}`):
  `p̃(t, {i + 1}) = ∫_0^t 1_{N_s = i} ds` and `N_t − t` is a martingale.
- The initial term: `M ≡ 1` is a martingale and is not of the form `M^g`, which vanishes at `0`.
- The regularity of the paths: for the Poisson process, `M_t = 1_{T_1 = t}` is adapted and almost
  surely `0` at each fixed time, so it is a martingale; but its paths are not càdlàg, and it is not
  indistinguishable from any `M_0 + M^g`.

### 11.5 The extended generator

For `f : E → ℝ` Borel such that the limit
`f(z) := lim_{t↓0} f(φ(−t, z))` exists for every `z ∈ Γ`, extend `f` to `E ∪ Γ` by these traces.
Prove Davis, Theorem (26.14) (pp. 69–70): under the standard conditions, `f` is in the domain of
the extended generator iff

- for every `x = (ν, ζ)` and every finite `t > 0` with `F(t−, x) > 0`, that is `P_x(T_1 ≥ t) > 0`,
  `s ↦ f(φ_ν(s, ζ))` is absolutely continuous on the closed interval `[0, t]`, with the value at
  `t` given by the trace when `φ_ν(t, ζ) ∈ Γ`;
- **boundary condition**: the trace exists and `f(z) = ∫ f(y) Q(dy; z)` for `z ∈ Γ`;
- `𝔅f(x, s) = f(x) − f(x_{s−})` is in `L¹_loc(p)`;

and then `𝔄f = 𝔛f + λ ∫ (f(y) − f(x)) Q(dy; x)` (Davis, (26.15)), with `𝔛f` the derivative along the
flow, defined almost everywhere on each flow line. Prove that a bounded `f` satisfies the third
condition, and that `f(x_t) − f(x_0) − ∫_0^t 𝔄f(x_s) ds` is a martingale when `𝔅f ∈ L¹(p)`, in
particular for `f` bounded (Davis, (26.16)–(26.17), p. 70, with (24.4)).

Route: Davis's proof (pp. 71–74), through §11.4. Davis prints the first condition on the half-open
interval `[0, s*(x))`, `s*(x) = inf{t : F(t, x) = 0}`, but his proof integrates `𝔛f` up to the
forced jumps (p. 71), and his Definition (31.1), p. 82, has the closed interval.

*Needs:* §§11.3–11.4.

**Checks.**

- Telegraph: `𝔄f(x, ν) = ν ∂_x f(x, ν) + λ(f(x, −ν) − f(x, ν))`.
- Negative control for the boundary condition: on `E⁰ = (0, 1)`, `𝔛 = ∂_x`, `λ = 0` and
  `Q(·; 1) = δ_0` (reset at `1`), `f(x) = x` has `𝔛f = 1` but violates `f(1) = f(0)`, and
  `f(x_t) − t` is not a local martingale.
- Boundedness does not replace the first two conditions: `f = 1_{[1/2, 1)}` in the same example.
- The closed interval in the first condition: in the same example `f(x) = (1 − x) sin(π/(1 − x))` is
  bounded and absolutely continuous on `[0, t]` for every `t < 1`, with trace `f(1) = 0 = f(0)`, but
  has infinite variation on `[0, 1)`, so `𝔛f` is not integrable up to the reset.

### 11.6 The differential formula and expectations

Call *flow-regular* a Borel `f` that satisfies the first condition of §11.5, has traces on `Γ` and
has `𝔅f ∈ L¹_loc(p)`; the boundary condition is not required. For such `f` let `𝔄f` denote the
expression (26.15) and `ℭf(z) = ∫ f dQ(·; z) − f(z)`, `z ∈ Γ`; thus the domain of the extended
generator is `{ℭf = 0}`. Prove the differential formula (Davis, Theorem (31.3), p. 83):
`f(x_t) − f(x_0) = ∫_0^t 𝔄f(x_s) ds + ∫_{[0,t]×E} 𝔅f dq + ∫_0^t ℭf(x_{s−}) dp*(s)`, `q = p − p̃`.

Let `l : E → [0,∞)` and `c : Γ → [0,∞)` be Borel, with `t ↦ l(φ(t, x))` integrable near `0` for
every `x`. Prove:

- (Davis, Theorem (32.2), p. 92) if `V(x) = E_x[∫_0^∞ l(x_t) dt + ∫ c(x_{t−}) dp*(t)]` is bounded,
  then `V` is flow-regular and solves `𝔄V + l = 0` almost everywhere along each flow line (here `l`
  is only Borel, and `𝔄V` is a Borel version), `ℭV + c = 0` on `Γ`;
- (Davis, Theorem (32.10), p. 94) conversely, if a flow-regular `f` with `𝔅f ∈ L¹(p)` solves these
  equations and `E_x f(x_t) → 0` as `t → ∞` for every `x`, then `f = V`;
- (Davis, Proposition (32.25), p. 96) for `α > 0`, `l` and `c` bounded, and either `c = 0`, or `λ`
  bounded and Davis's assumption (31.12), `Q(A_ε; z) = 1` for all `z ∈ Γ` and some `ε > 0` (`A_ε`
  as in §11.1), `V_α(x) = E_x[∫_0^∞ e^{−αt} l(x_t) dt + ∫ e^{−αt} c(x_{t−}) dp*(t)]`
  is the unique bounded flow-regular solution of `𝔄f − αf + l = 0`, `ℭf + c = 0`.

Route: Davis's proofs; the discounted case by killing at rate `α`. The boundary cost is bounded by
Davis, Proposition (31.13), p. 89, which assumes `λ` bounded; (32.25) does not repeat this.

*Needs:* §§11.4–11.5.

**Checks.**

- Telegraph with speed `1`, flip rate `λ` and discount `α > 0`, `l(x, ν) = 1_{ν = +1}`: the
  bounded solution of `αV = 𝔄V + l` does not depend on `x`; `α(V₊ + V₋) = 1` and
  `(α + 2λ)(V₊ − V₋) = 1` give `V₊ = ½(1/α + 1/(α + 2λ))`, which is
  `∫_0^∞ e^{−αt} P(ν_t = +1 | ν_0 = +1) dt` with `P(ν_t = +1 | ν_0 = +1) = ½(1 + e^{−2λt})`.
- The decay condition: constants solve the equations with `l = c = 0`, for which `V = 0`.
- Boundary costs: for the reset process on `[0, 1)` with `l = 0`, `c = 1`,
  `V_α(x) = e^{−α(1−x)}/(1 − e^{−α})`, and `V_α(0) − V_α(1) = −1`, with the trace
  `V_α(1) = 1/(1 − e^{−α})`: `V_α` is not in the domain of the extended generator.
- With `c ≠ 0`, (31.12) without a bound on `λ` does not suffice. On copies of `[0, 1)` indexed by
  `k ≥ 2`, with unit speed, let `a_k = 1/(2k)`; below `1 − a_k` jump to `1 − a_k` at rate `2k`,
  above it do not jump, and at `1` go to `0` in the copy `k + 1`. Then (31.12) holds, and the
  standard conditions hold since a copy takes at least the time `a_k` and at most two jumps. But
  the mean time spent in the copy `k` is at most `1/k`, so for `α = c = 1` and `l = 0` the exit
  from the copy `n` contributes at least `∏_{k=2}^n (1 − 1/k) = 1/n` from `0` in the copy `2`, and
  `V_α = ∞` there.

### 11.7 Feller PDMPs and the martingale problem

Suppose `t* ≡ ∞` and `E = ⨆_ν E⁰_ν`, so that there is no boundary and `E` is locally compact. Prove:

- (Davis, Theorem (27.6), p. 77) if `λ ∈ C̄(E)` and `Q` maps `C̄(E)` to `C̄(E)`, then `P_t` maps
  `C̄(E)` to `C̄(E)`. This is the Feller property in Davis's sense, not that of the conventions;
- if moreover `Φ_t f = f ∘ φ_t` maps `C₀(E)` to itself for every `t`, and `f ↦ λ Qf` maps `C₀(E)` to
  itself, then `P_t` is a Feller semigroup on `C₀(E)`. The first condition holds for a globally
  Lipschitz field on `ℝ^d`, the second when `Q` maps `C₀(E)` to itself;
- **the martingale problem**: let `λ` be bounded Borel and `Q` any Borel kernel. Then `P_x` solves
  the martingale problem for the pairs `(f, 𝔄f)`, `f` bounded and `C¹` on `E` with bounded
  derivative `𝔛f` along the flow. If `Φ_t` maps `C₀(E)` to itself, this problem is well posed in
  `D([0,∞);E)`, already for `f ∈ C_c¹(E)`.

Route: Davis's proof for the first item. Second item: `Φ_t` is a Feller semigroup, strongly
continuous since it is pointwise continuous and contracting on `C₀(E)`; perturb its generator by
the bounded operator `f ↦ λ(Qf − f)` (§1.6). The semigroup obtained is that of the PDMP by the
uniqueness in the third item. Third item: `𝔄f` is bounded, so §11.5 gives a martingale; uniqueness
is §6.7 over the Feller generator of `Φ_t`, once `C_c¹(E)` is shown to be a core. The compactly
supported Lipschitz functions with continuous derivative along the flow form a dense subspace
invariant under `Φ_t` (preimages of compact sets under `φ_t` are compact, since `Φ_t` preserves
`C₀(E)`), hence a core (§1.2). Mollification of such an `f` converges to it in the graph norm:
`𝔛(f ∗ ρ_ε) − (𝔛f) ∗ ρ_ε → 0` uniformly, since the field and `f` are Lipschitz near the support of
`f`.

In `Suggested.lean`: `PDMPData.generator`, `PDMPData.exists_isMartingaleSolution`.

*Needs:* §§1.2, 1.6, 4.2, 6.3, 6.7, 11.5.

**Checks.**

- Davis (27.5), p. 76, negative control: `E = [0, 1)`, `𝔛 = d/dx`, `λ = 0`, `Q(·; 1) = δ_0`, so
  `x_t = (x + t) mod 1`. For `f(x) = x`, `P_{1/2} f(x) = (x + ½) 1_{x < ½} + (x − ½) 1_{x ≥ ½}`,
  discontinuous at `½`: the active boundary is hit and `P_t` does not preserve continuity.
- `C̄(E)` and `C₀(E)` differ: for `x' = −x³` on `ℝ` and `λ = 0`, `φ_t(x) = x/√(1 + 2tx²) → 1/√(2t)`
  as `x → ∞`, so `P_t` preserves `C̄(ℝ)` but not `C₀(ℝ)`.
- Bounded `C¹` functions are not enough in the third item: `f = sin` and the field `x` give
  `𝔛f(x) = x cos x`, unbounded.
- Telegraph process (`t* ≡ ∞`, constant `λ`, `Q` flips the velocity): all three items apply.

### 11.8 Stationary laws

Prove:

- (Davis, Proposition (34.7), pp. 113–114) if the domain of the strong generator of `P_t` on `B(E)`
  is separating, then `μ` is stationary iff the integral of the strong
  generator against `μ` vanishes on it;
- (Davis, Proposition (34.11), p. 115) the bounded functions in the domain of the extended
  generator of a PDMP are separating; if `∫ h dμ = 0` for all pairs `(f, h)` of bounded Borel
  functions with `𝔄f = h` in the sense of the conventions, then `μ` is stationary. Conversely, for
  `μ` stationary and `f` bounded in the domain with `∫ |𝔄f| dμ < ∞`, `∫ 𝔄f dμ = 0`.

For the next items assume Davis's (34.10) (p. 115): `∫_0^t λ(φ(s, x)) ds → ∞` as `t → ∞` when
`t*(x) = ∞`, so that the next jump time is almost surely finite, and `E_m N_t < ∞` for the initial
laws `m` used below (Davis asks this for every `m`). Prove:

- (Davis, Theorems (34.15) and (34.19), pp. 117–118) a stationary `μ` has a finite boundary measure
  `σ` on `Γ` with `E_μ ∫_0^t f(x_{s−}) dp*(s) = t ∫ f dσ`, and `∫ 𝔄f dμ + ∫ ℭf dσ = 0` for `f`
  flow-regular (§11.6) with `𝔅f ∈ L¹(p)` under `P_μ` and `f`, `𝔄f` `μ`-integrable;
- (Davis, Theorem (34.21), pp. 118–119) if `μ` is stationary with `∫ λ dμ < ∞`, then
  `q = ∫ λ dμ + σ(Γ)` is in `(0, ∞)` and
  `π(A) = q⁻¹ (∫ λ(x) Q(A; x) μ(dx) + ∫_Γ Q(A; z) σ(dz))` is stationary for the post-jump chain;
- (Davis, (34.30)–(34.31), p. 123) conversely, if `π` is stationary for the post-jump chain with
  `m = ∫∫_0^{t*(x)} F(t, x) dt π(dx) < ∞`, the mean time between jumps, then
  `μ(A) = m⁻¹ ∫∫_0^{t*(x)} 1_A(φ(t, x)) F(t, x) dt π(dx)` is stationary for the PDMP;
- (Davis, Corollary (34.42), p. 128) if `E` is compact and the post-jump chain is `ϕ`-irreducible
  with `x ↦ p(A, x)` continuous for every Borel `A`, the *chain* has a stationary law; the previous
  item transfers it to the process when `m < ∞`.

Without assumption (34.10): if `E` is compact and `P_t` maps `C(E)` to `C(E)` (§11.7, first item),
the process has a stationary law, by §9.2.

Route: Davis's proofs. Sufficiency in the second item, proved here: for `g` bounded and continuous
and `α > 0`, `f = ∫_0^∞ e^{−αt} P_t g dt` has `𝔄f = αf − g`, so `α ∫ f dμ = ∫ g dμ` for every `α`;
by uniqueness of Laplace transforms and right-continuity of `t ↦ ∫ P_t g dμ`, `μ` is stationary.
For (34.42), Tweedie's drift criterion (Davis, Theorem (34.41), p. 128).

*Needs:* §§9.1–9.2, 11.5–11.7.

**Checks.**

- Telegraph on the circle, as the PDMP on `(ℝ² ∖ {0}) × {±1}` with fields `±Jx`, `J` the rotation by
  `π/2`, and constant flip rate: the uniform law on the unit circle times the uniform law on `{±1}`
  is stationary.
- Compactness alone does not give a stationary law: on `E = [0, 1]` let `x' = ½ − x`, `λ = 1`,
  `Q(·; x) = δ_{(x + ½)/2}` for `x ≠ ½` and `Q(·; ½) = δ_0`. Away from `½` the flow and the jumps
  contract towards `½` without reaching it, and from `½` the first jump leads to `0`; so `x_t → ½`
  almost surely from every point, and a stationary law would be `δ_{½}`, but
  `P_t(½, {½}) = e^{−t}`. Here `Q` is not continuous at `½`.
- M/M/1 queue with arrival rate `λ`, service rate `β`, `ρ = λ/β < 1`: the number of customers (a
  PDMP with zero vector field on `K = ℕ`) has the geometric law `(1 − ρ)ρⁿ`; the workload (Davis,
  (34.27), p. 120) has an atom of mass `1 − ρ` at `0` and the density `ρ(β − λ) e^{−(β−λ)x}` on
  `(0, ∞)`.

### 11.9 Several jump mechanisms

A *jump mechanism* on `E` is a pair `(λ, Q)` of a locally bounded Borel rate `λ : E → [0,∞)` and a
Markov kernel `Q` on `E`; here `Q({x}; x) > 0` is allowed. In this and the following sections there
is no boundary, as in §11.7. For finitely many mechanisms `(λ_i, Q_i)` define the PDMP that, along
the flow, rings the clock `i` at rate `λ_i` and then jumps with `Q_i`, up to the accumulation time
of the rings. Prove:

- **superposition** ([DGM21], Theorem 5): the law of the process depends on the mechanisms only
  through the signed kernel `Σ_i λ_i(x) (Q_i(·; x) − δ_x)`. It is the PDMP of §11.2 for the
  *minimal mechanism*, with rate `λ_m(x) = Σ_i λ_i(x) Q_i(E ∖ {x}; x)` and kernel
  `λ_m(x)⁻¹ Σ_i λ_i(x) Q_i(· ∖ {x}; x)` where `λ_m(x) > 0`, and `δ_x`, or any other law, where
  `λ_m(x) = 0` (§11.1). The accumulation time of the rings is almost surely the explosion time of
  the minimal process: before the latter a path stays in a compact set on each bounded interval, so
  the total rate is bounded along it;
- **uniformization**: if `Σ_i λ_i ≤ Λ` for a constant `Λ > 0`, the process is obtained by running
  the flow between the rings of a Poisson clock of rate `Λ` and by jumping at each ring with the
  kernel `S(·; x) = δ_x + Λ⁻¹ Σ_i λ_i(x)(Q_i(·; x) − δ_x)`.

The number of rings is not a function of the signed kernel: it counts the rings that do not move
the process. The number `N_t` of §11.1 refers to the minimal mechanism.

Route: proved here: a clock of rate `Λ` thinned with state-dependent probabilities (§3.2) gives the
uniformization when the rates are bounded; in general compare the processes up to the exit times of
an exhaustion of `E` by relatively compact open sets, the exit position being kept.

*Needs:* §§3.2, 11.2.

**Checks.**

- A refreshment `(γ, Q)` on `E = {±1}` with `Q` uniform flips the sign at rate `γ/2`.
- Adding `(1, δ_x)` to a mechanism changes the number of rings and not the process.
- Local boundedness is used: for `x' = 1` on `ℝ`, `Q(·; x) = δ_x` and `λ(x) = 1/x` for `x > 0`,
  `λ = 0` elsewhere, there is no first ring after time `0` from `x = 0`.

### 11.10 Locally bounded rates

Let `λ = Σ_i λ_i` be locally bounded. Say that the PDMP is *confined* when for every compact `K` and
`T > 0` there is a compact `K'` that contains every path started in `K` up to `T` (and up to the
accumulation time of the jumps). Prove:

- a confined PDMP does not explode, and `E_x N_t ≤ t sup_{K'} λ < ∞`;
- if a PDMP does not explode, it still does not after a mechanism with bounded rate is added
  ([DGM21], Proposition 9);
- (moments) if the PDMP does not explode, `λ ≤ C V` and `E_x ∫_0^t V(X_s) ds < ∞`, then
  `E_x N_t < ∞`;
- **the martingale problem**: suppose that the PDMP does not explode and that `λ Qf` is bounded for
  every `f ∈ C_c¹(E)`. Then the martingale problem for `{(f, 𝔄f) : f ∈ C_c¹(E)}`,
  `𝔄f = 𝔛f + Σ_i λ_i (Q_i f − f)`, is well posed in `D([0,∞);E)`, and the PDMP solves it.

Route: first item: up to `T` the rings are dominated by a Poisson clock of rate `sup_{K'} λ`. For
the mean, stop at the `k`-th jump and let `k → ∞` by monotone convergence, as in the third item.
Second item: restart at the rings of the added clock, of which there are finitely many before `t`.
Third item: the compensator of §11.4, up to the `k`-th jump, since (24.8) is not assumed. Fourth
item: for a relatively compact open `U`, multiply the field and the rates by a cutoff equal to `1`
near the closure of `U`, and keep the kernels; the new flow moves only points of a compact set, so
it preserves `C₀(E)`, the new rate is bounded, and §11.7 applies. By the first item of §6.6 the
stopped problem for `U` has exactly one solution, the stopped PDMP; a càdlàg path stays in a
compact set up to `T`, so the exhaustion of §6.6 concludes.

*Needs:* §§6.6, 11.4, 11.7, 11.9.

**Checks.**

- Without explosion `E_x N_t` may be infinite: from `a`, after an exponential time of rate `1`, go
  to `(k, 0)` with probability `2^{−k}`, `k ≥ 1`, then alternate between `(k, 0)` and `(k, 1)` at
  rate `2^k`. Every path visits three states, but after a first jump before `t/2` the mean number of
  jumps up to `t` is at least `Σ_k 2^{−k} 2^k t/2 = ∞`. So (24.8) is a hypothesis, not a
  consequence.
- `x' = 1` on `ℝ`, `λ(x) = x²`, `Q(·; x) = δ_0`: unbounded rate, confined.

### 11.11 Comparison of two PDMPs with the same flow

Let two non-explosive PDMPs on `E` have the same flow and mechanisms `(λ, Q)`, `(λ', Q')`. Prove
([DGM21], Theorem 11, in the homogeneous case): if
`|λ(x) Q(A; x) − λ'(x) Q'(A; x)| ≤ g` for every `x` and every Borel `A ∌ x`, then from each starting
point there is a coupling of the two processes that differ somewhere on `[0, t]` with probability
at most `1 − e^{−gt}`. Hence `|P_t f(x) − P'_t f(x)| ≤ 2‖f‖(1 − e^{−gt})` for `f ∈ B(E)`. Prove that
a non-explosive PDMP is the limit of those with rates `λ ∧ M` as `M → ∞`: for each starting point
there are couplings that differ on `[0, t]` with probability tending to `0` (ibid., Proposition 8).

Route: let `m_x = λ(x) Q(· ∖ {x}; x)`, `m'_x` likewise. While together, the two processes make the
same jump at rate and with law given by the measure `m_x ∧ m'_x`, and separate at rate `max((m_x −
m_x ∧ m'_x)(E), (m'_x − m_x ∧ m'_x)(E)) = sup_{A ∌ x} |m_x(A) − m'_x(A)|`; measurability in `x` of
`m_x ∧ m'_x` is that of densities against `m_x + m'_x`. At a separation the smaller excess is
completed by a mass at `x`, so that the two have equal masses and can be normalized and coupled.
After separation they are run independently.

*Needs:* §§11.9–11.10; Mathlib `ProbabilityTheory.Kernel.rnDeriv`.

**Checks.**

- Two Poisson processes of rates `1` and `1 + g`: the probability that they differ on `[0, t]` is
  `1 − e^{−gt}` for the coupling by superposition.
- The maximum, and not the sum, of the two excesses appears: for `m_x = δ_y` and `m'_x = δ_z`,
  `y ≠ z`, the processes separate at rate `1`.

### 11.12 Invariant laws from compactly supported test functions

Let the PDMP of §11.10 be non-explosive and suppose that `λ` and `λ Qf`, `f ∈ C_c¹(E)`, are
continuous and that `λ(x) Q(K; x) → 0` as `x → ∞` for every compact `K` (for several mechanisms, the
same for `Σ_i λ_i Q_i`). Prove:

- **criterion**: a probability `μ` on `E` is stationary iff `∫ 𝔄f dμ = 0` for every `f ∈ C_c¹(E)`.
  It is not claimed that `C_c¹(E)` is a core;
- **refreshment**: let `μ` be stationary for a non-explosive PDMP and `μR = μ` for a Markov kernel
  `R`. Then `μ` is stationary for the PDMP with the mechanism `(γ, R)` added, `γ ≥ 0` constant. No
  continuity of `R` is needed.

Route: proved here. Criterion: under the hypotheses `𝔄` maps `C_c¹(E)` to `C₀(E)` and satisfies the
positive maximum principle, and `C_c¹(E)` is an algebra dense in `C₀(E)`; §9.2 (EK, Theorem 4.9.17)
gives a stationary solution `X` with paths in `D([0,∞);E^Δ)` and one-time law `μ`. It does not
reach `Δ`: for `U` open and relatively compact, let `χ_m ∈ C_c¹(E)`, `0 ≤ χ_m ≤ 1`, be equal to `1`
near the closure of `U` and converge to `1` on `E`, with `χ_m(Δ) = 0`. On `U`,
`𝔄χ_m = λ(Qχ_m − 1) → 0` boundedly, so the martingale property at `t ∧ τ_U` gives, as `m → ∞`,
`P(X_{t ∧ τ_U} ∈ E) = P(X_0 ∈ E) = 1`. So the stopped process is a solution of the stopped problem
in `E`, hence the stopped PDMP started from `μ` (§11.10); along an exhaustion the exit times tend
to infinity in probability for the PDMP, hence for `X`. The converse is the martingale property.
Refreshment: conditionally on the rings of the clock of rate `γ`, the law at time `t` is `μ`
transported by a product of kernels `P_s` and `R`, each of which preserves `μ`.

*Needs:* §§6.2, 6.6, 9.2, 11.9–11.10.

**Checks.**

- The condition at infinity is needed for `𝔄` to map `C_c¹(E)` to `C₀(E)`: on `ℝ` with zero field,
  `λ = 1` and `Q(·; x) = ν` uniform on `[0, 1]`, `𝔄f(x) = 1` for large `x` if `f = 1` on `[0, 1]`.
- Ornstein–Uhlenbeck-like PDMP: `x' = −x` on `ℝ`, jumps `x ↦ x ± 1` with probability `½` at rate
  `1`: a stationary law has characteristic function `exp(∫_0^1 (cos(ξu) − 1) du/u)`.

### 11.13 Smooth functions as a core

Suppose that `φ` is `C¹` in `(t, x)` and that for every compact `K ⊆ E` and `T > 0`

- **compact compatibility** ([DGM21], Definition 16): some compact `K'` contains all the
  trajectories that start in `K`, follow the flow for a total time at most `T` and make finitely
  many jumps, each from `y` to a point of `supp Q(·; y)`;
- **return**: some compact `K''` has `P_t(x, K) = 0` for `x ∉ K''` and `t ≤ T`. This holds when
  paths stay up to `T` within a distance `M_T` of their starting point, for a distance on `E` whose
  closed balls are compact (ibid., Lemma 14).

Suppose also that `λ ∈ C¹(E)` and that `f ↦ λQf` maps `C¹(E)` to itself with
`|∇(λQf)(x)| ≤ Ψ(x) sup {|f(y)| + |∇f(y)| : y ∈ supp Q(·; x)}`, `Ψ` locally bounded. Prove:

- **regularity** (ibid., Theorem 17): `P_t` maps `C¹(E)` to `C¹(E)`, with derivatives bounded on
  compact sets uniformly for `t ≤ T`;
- **core** (ibid., Corollary 19): `P_t` is a Feller semigroup on `C₀(E)` that preserves `C_c¹(E)`,
  and `C_c¹(E)` is a core of its generator;
- **approximation** (a variant of ibid., Theorem 21): the conclusions of the second item, except
  the invariance of `C_c¹(E)`, hold for a non-explosive PDMP with mechanism `(λ, Q)` if for every
  `ε > 0` some mechanism `(λ_ε, Q_ε)` satisfying all the hypotheses above with the same flow has
  `|λ_ε(x) Q_ε(A; x) − λ(x) Q(A; x)| ≤ ε` for all `x` and Borel `A ∌ x`.

Route: ibid., §§8–9: expand `P_t f` according to the number `n` of rings; the `C¹(K)` norm of the
`n`-th term is at most `c Bⁿ/n!`, with `c` and `B` depending on `K`, `T`, `f`, because the ring
times range over a simplex, so the series may be differentiated term by term; a dense subspace of
the domain that is invariant under the semigroup is a core (§1.2); for the approximation, §11.11
gives `‖P_t f − P^ε_t f‖ ≤ 2‖f‖εt`. So for `f ∈ C_c¹(E)` the quotients `(P_t f − f)/t` are within
`2ε‖f‖` of those of `P^ε`, hence Cauchy as `t → 0`: `f` is in the domain, and the generators `A`
and `A_ε` satisfy `‖Af − A_ε f‖ ≤ 2ε‖f‖`. By dissipativity `1 − A` then has dense range on
`C_c¹(E)`, which is therefore a core (ibid., Proposition 27).

*Needs:* §§1.2, 11.10–11.11.

**Checks.**

- The return condition is needed: on `E = (0, 1)` with zero field, `λ = 1` and `Q(·; x) = δ_{1/2}`,
  the other hypotheses hold and displacements are at most `1`, but
  `P_t f(x) = e^{−t} f(x) + (1 − e^{−t}) f(½)` does not tend to `0` as `x → 0` when `f(½) ≠ 0`.
- For `U ∈ C²`, the bouncing rate `(v·∇U(x))₊` of §11.14 is not `C¹`; it is covered by the
  approximation `(r − ε)₊²/(ε + (r − ε)₊)`, `r = v·∇U(x)`, which differs from `r₊` by at most `2ε`
  (ibid., Proposition 23, for velocities in a sphere or a closed ball, with the functions that
  extend to `C¹` functions of `v ∈ ℝ^d`).

### 11.14 Velocity-jump samplers

Let `U ∈ C¹(ℝ^d)` with `Z = ∫ e^{−U} < ∞`, and let `π(dx) = Z⁻¹ e^{−U(x)} dx`. Define the following
PDMPs on `ℝ^d × ℝ^d`, except for the zig-zag process, which lives on `ℝ^d × {±1}^d`, with flow
`φ_t(x, v) = (x + tv, v)` and

- the **bouncy particle sampler** (BPS): rate `(v·∇U(x))₊`, jump `v ↦ R_x v`, the reflection
  `v − 2(v·n)n`, `n = ∇U(x)/|∇U(x)|`, with `R_x v = v` where `∇U(x) = 0`;
- the **zig-zag process**: mechanisms `i = 1, …, d` of rates
  `λ_i(x, v) = (v_i ∂_i U(x))₊ + γ_i(x, v)`, jump `v ↦ F_i v` changing the sign of `v_i`, with
  `γ_i ≥ 0` continuous and `γ_i(x, F_i v) = γ_i(x, v)`;

and, for `∇U` Lipschitz, **randomized Hamiltonian Monte Carlo** (RHMC): the Hamiltonian flow of
`H(x, v) = U(x) + |v|²/2`, with no other jump. To each one adds *refreshment* at a constant rate
`γ ≥ 0`: `v` is replaced by an independent draw from a probability `κ` on the velocities (*full
refreshment*), or is changed by a kernel that preserves `κ`. Prove that the processes do not
explode and that `π ⊗ κ` is stationary when

- BPS: `κ` is invariant under the orthogonal group, for instance a centred isotropic Gaussian law or
  the uniform law on a sphere;
- zig-zag: `κ` is uniform on `{±1}^d`;
- RHMC: `κ` is the standard Gaussian law.

Route: proved here. Without refreshment: a bounce keeps `x` and `|v|`, so BPS and zig-zag are
confined (§11.10) and `Q(K; (x, v)) = 0` for `(x, v)` outside a compact set depending on `K`; `λQf`
is continuous, also at critical points of `U`, where the rate vanishes. The criterion of §11.12
reduces stationarity to an integration by parts: `∫ v·∇_x f dπ = ∫ f v·∇U dπ`, while the jumps
contribute `∫ f(x, v) (λ(x, R_x v) − λ(x, v)) dπ dκ = −∫ f v·∇U dπ dκ`, and for the zig-zag
`λ_i(x, F_i v) − λ_i(x, v) = −v_i ∂_i U(x)`. The zig-zag state space is the disjoint union of `2^d`
copies of `ℝ^d`. For RHMC the flow preserves `π ⊗ κ` by Liouville's theorem
(LangevinAndHamiltonianMonteCarlo §3.4). Then add the refreshment by §11.12: for Gaussian `κ` the
full refreshment does not map `C_c¹` to functions vanishing at infinity, so the criterion is not
applied to the full generator.

*Needs:* §§11.9–11.10, 11.12; LangevinAndHamiltonianMonteCarlo §§3.1, 3.4.

**Checks.**

- `d = 1`, without refreshment: BPS started with `v = ±1` is the zig-zag process with `γ_i = 0`;
  for `U = 0` near a point they move freely there.
- For `U = |x|²/2`, `d = 2` and no refreshment, the angular momentum `x₁v₂ − x₂v₁` of BPS is
  constant, since the bounce reflects `v` along `x`: `π ⊗ κ` is stationary but not the only
  stationary law.
- Without the reflection symmetry of `γ_i` the zig-zag claim fails: for `d = 1`, `U = x²/2` and
  `γ(x, v) = 1_{v = 1}`, the total jump term has the extra part `∫ (f(x, −1) − f(x, 1)) dπ/2`.

### Dependencies

Layers 1, 4, 6, 9; StochasticCalculus §2.4; SkorokhodSpace §§1.1, 1.4; RandomTelegraphProcess §2.3;
LangevinAndHamiltonianMonteCarlo §§3.1, 3.4.

## Layer 12: long-time behaviour of PDMPs

### 12.1 Doeblin's and Harris's theorems

Let `P` be a Markov kernel on a measurable space `E`. Prove:

- **Doeblin**: if `P(x, ·) ≥ α ν` for every `x`, with `α ∈ (0, 1]` and `ν` a probability, then `P`
  has exactly one invariant probability `π`, and `sup_A |μPⁿ(A) − π(A)| ≤ (1 − α)ⁿ` for every
  probability `μ`;
- **Harris** ([HM], Theorem 1.2 under Assumptions 1–2, with Theorem 1.3 for the constants): let
  `V : E → [0,∞)` be measurable with `PV ≤ ρV + C`, `ρ ∈ [0, 1)`, `C ≥ 0`, and `P(x, ·) ≥ α ν` for
  every `x` with `V(x) ≤ R`, for some `α ∈ (0, 1]`, a probability `ν` and some `R > 2C/(1 − ρ)`.
  Then `P` has exactly one invariant probability `π`, `∫ V dπ < ∞`, and there are `c < ∞` and
  `r ∈ [0, 1)` depending only on `ρ, C, α, R` with `|Pⁿf(x) − ∫ f dπ| ≤ c rⁿ (1 + V(x))` for all
  measurable `|f| ≤ 1 + V`.

For a Markov semigroup `(P_t)` on `E`, prove:

- if `P_h` satisfies one of these for some `h > 0`, then `π` is the only invariant probability of
  `(P_t)`, and the convergence holds along all real times, exponentially: in total variation, and
  with the weight `1 + V` when `sup_{s ≤ h} P_s V ≤ c(1 + V)`;
- **drift**: let `(P_t)` be the semigroup of a Markov family on `D`, and `V ≥ 0` a function in the
  domain of the extended generator (§11.5 for a PDMP) with `𝔄V ≤ −εV + C`, `ε > 0`. Then
  `P_t V ≤ e^{−εt} V + (C/ε)(1 − e^{−εt})`. So the Harris hypotheses hold for `P_h` if
  `P_h(x, ·) ≥ α ν` on `{V ≤ R}` for some `R > 2C/ε`; this bound does not depend on `h`, so `R` may
  be fixed before `h` is chosen.

FiniteGibbsPointProcesses §§7.2–7.3 proves the convergence bounds of these two theorems for a
Markov kernel with a given invariant law, on an absorbing set of full measure, under a multistep
minorization: on the absorbing set itself for Doeblin's bound, and on every level set of `V` for
the drift theorem. Here the existence and uniqueness of `π` are conclusions, the minorization is
one-step (at every point for Doeblin, on one sublevel set of `V` for Harris), the constants of
Harris depend only on `ρ, C, α, R`, and the continuous-time and drift statements are added; the
weighted contraction is the same.

Route: Hairer–Mattingly: `P` contracts the weighted total variation distance with weight `1 + βV`
for a suitable `β > 0`; completeness gives `π`. Continuous time: `πP_s` is invariant for `P_h`, so
it is `π`. Drift: `e^{εt}V(X_t)` is a local supermartingale up to the drift `C e^{εt}`; localize
and use Fatou. Cipollina's library `or4nge19/MCMC` proves Doeblin's and Harris's theorems for
kernels in Lean (see Prior formalization).

In `Suggested.lean`: `existsUnique_invariant_of_drift_of_minorization`.

*Needs:* §§2.1, 11.5; StochasticCalculus §2.4; Mathlib `ProbabilityTheory.Kernel.Invariant`,
`MeasureTheory.tvDist`.

**Checks.**

- The minoration on one sublevel set of small level does not suffice: on `E = {0, 1}`, `P = I`,
  `V(x) = x`, `ρ = 0`, `C = 1`: `P(0, ·) ≥ δ_0` on `{V ≤ ½}`, and there are two invariant laws.
- Autoregression `X_{n+1} = ½X_n + ξ_n`, `ξ_n` standard Gaussian, `V = x²`: `ρ = ¼`, `C = 1`.

### 12.2 Switched flows: accessibility, brackets and minorization

Let `I` be a finite set, `F_i`, `i ∈ I`, smooth vector fields on `ℝ^d`, and `M ⊆ ℝ^d` a nonempty
compact set with `φ^i_t(M) ⊆ M` for all `i` and `t ≥ 0`. Let `λ_{ij} : M → [0,∞)`, `i ≠ j`, be
continuous, such that for every `x ∈ M` the graph of the pairs with `λ_{ij}(x) > 0` is strongly
connected. The *switched flow* is the PDMP `(X, J)` on `M × I` that follows `F_i` in the mode `i`
and goes from mode `i` to `j` at rate `λ_{ij}(X)`. It is the restriction of a PDMP of §11.9 on
`ℝ^d × I`, after a smooth cutoff of the fields away from `M` and a continuous extension of the
rates. Let `Λ > sup_M max_i Σ_j λ_{ij}` and let `P̃ = ∫_0^∞ Λ e^{−Λs} K_s S ds`, with `K_s` the
transport along the flow during `s` and `S` the jump kernel of the uniformization of §11.9: the
chain of the positions just after the rings of the clock of rate `Λ`; it is neither the chain of
the true jumps (§11.8) nor a skeleton `P_h`. A *word* at `x` is a finite sequence of modes with
positive durations, and its end point is the composition of the flows. Prove:

- **accessible points**: `p ∈ M` is accessible if every neighbourhood of `p` contains the end point
  of a word started at `x`, for every `x ∈ M`. If `p` is accessible and `W` is a neighbourhood of
  `p`, there are `m` and `c > 0` with `P̃^m((x, i), W × {j}) ≥ c` for all `x ∈ M` and `i, j`; and
  there are times `t_1, …, t_k > 0` and an open cover `O_1, …, O_k` of `M` with
  `P_{t_l}((x, i), W × {j}) ≥ c` for `x ∈ O_l` and all `i, j`;
- **brackets give submersions**: let `𝓕` be the smallest family of fields that contains the `F_i`
  and is stable under `G ↦ [F_i, G]`, and `𝓖` the smallest that contains the `F_i − F_j` and is
  stable in the same way. If `𝓕` spans `ℝ^d` at `x` (*weak bracket condition*), then for every
  `T > 0` some word at `x` of total duration less than `T` has an end point whose derivative in the
  durations is onto `ℝ^d`. If `𝓖` spans `ℝ^d` at `x` (*strong bracket condition*), this derivative
  is onto for variations of the durations with constant sum;
- **minorization**: if the weak bracket condition holds at `x ∈ M`, there are a neighbourhood `W` of
  `x`, an open `O ≠ ∅`, `m` and `c > 0` with `P̃^m((y, i), · × {j}) ≥ c Leb(· ∩ O)` for `y ∈ W ∩ M`
  and all `i, j`. If the strong one holds, there are `W`, `O`, `c` and an interval `[s, s + η]`,
  `η > 0`, with `P_t((y, i), · × {j}) ≥ c Leb(· ∩ O)` for `t` in it, `y ∈ W ∩ M` and all `i, j`.

These are the statements of [BLMZ15], Propositions 3.13–3.14 and Theorems
4.1–4.4 (the bracket conditions are those of Bakhtin and Hurth).

Route: proved here. *Accessibility*: compactness of `M`, continuity of the flows and of the rates;
a word is made admissible by inserting short passages through intermediate modes, and lengthened
with rings that do not change the mode. *Brackets*: choose, among the words at `x` of duration less
than `T` whose end point stays where `𝓕` spans, one whose derivative has maximal rank; let `y` be
its end point and `V` the image. Follow it by a word `Ψ` with small durations and by a last segment
of `F_i`. By maximality the derivative in the last duration is in the image of the others, and
pulling back to `y` gives `(Ψ^*F_i)(y) ∈ V`. Let the durations of `Ψ` tend to `0` and differentiate
in each of them at `0`: `V` contains `[F_{j_1}, […, [F_{j_k}, F_i]]](y)` for all indices, so
`V = ℝ^d`. For the strong condition apply this to the fields `(1, F_i)` of `ℝ × ℝ^d`, whose
brackets are `(0, [F_i, F_j])` and so on: the span of the new family is `ℝ × ℝ^d`, and surjectivity
there is surjectivity onto `ℝ^d` at constant total duration. *Minorization*: make the word
admissible with short inserted passages, which preserves a nonzero minor; select `d` durations by
the inverse function theorem, uniformly for `y` near `x`; the densities of the holding times are
bounded below on a compact box, and the change of variables formula gives the Lebesgue part.

*Needs:* §§11.9–11.10; Tau Ceti `TauCeti.hasDerivAt_pullback_flowOfLipschitz`,
`TauCeti.contDiff_flowOfLipschitz`; Mathlib `VectorField.lieBracket`,
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`.

**Checks.**

- On `ℝ`, `F_0 = −x`, `F_1 = 1 − x`, `M = [0, 1]`: every point of `M` is accessible, and
  `F_1 − F_0 = 1` gives the strong condition everywhere.
- Weak without strong: on `M = {1 ≤ |x| ≤ 2} ⊆ ℝ²` let `F_i(x) = Jx + (i − |x|) x/|x|`,
  `i ∈ {1, 2}`, `J` the rotation by `π/2`, multiplied by a smooth cutoff equal to `1` near `M` and
  to `0` near the origin. `F_1` and `F_2` span `ℝ²` at every point, but `F_1 − F_2` and its
  brackets with the `F_i` are radial: the polar angle of `X_t` is deterministic. Every point of `M`
  is accessible: follow the mode `1` for many turns, then the mode `2` for a suitable time, the
  total duration being fixed by the angle.

### 12.3 Exponential ergodicity of switched flows

In the setting of §12.2 let `p` be an accessible point. Prove ([BLMZ15],
Theorems 4.5 and 4.6):

- if the weak bracket condition holds at `p`, then the uniformized chain `P̃` has exactly one
  invariant probability, and converges to it in total variation at a geometric rate, uniformly in
  the starting point. The process `(X, J)` has exactly one stationary law;
- if the strong bracket condition holds at `p`, then
  `sup_{(x, i)} sup_A |P_t((x, i), A) − π(A)| ≤ c e^{−εt}` with `ε > 0`;
- in both cases the stationary laws are absolutely continuous with respect to the product of
  Lebesgue measure and the counting measure.

Route: proved here from §12.2. Weak: the return to `W × I` in `m` steps and the minorization give
`P̃^{m+m'} ≥ α ν` on all of `M × I`, and §12.1 applies. The map `π̃ ↦ π̃ ∫_0^∞ Λ e^{−Λs} K_s ds` is
a bijection from the invariant laws of `P̃` onto those of `(P_t)`, with inverse `π ↦ πS`: decompose
`μP_t` according to the last ring before `t`. Strong: returning to `W` after the minorization, with
times in an interval of length `η > 0`, and iterating `n` times, gives `P_t((y, i), W × {j}) ≥ c_n`
for `y ∈ W`, `i, j`, and `t` in an interval of length `nη` (shrink `O` to a ball inside one set of
the cover); for `n` large this absorbs the differences of the times `t_l` of the cover, so at one
common time the process is in `W × {j}` with probability bounded below from every point; a last
minorization gives `P_T ≥ α ν`, and §12.1 applies. Absolute continuity: start `P̃` from the
normalized Lebesgue measure of a ball in `M`, in a fixed mode (`M` contains one, since `P̃^m`
charges `O` with a multiple of Lebesgue measure). All its iterates are absolutely continuous,
because flows are diffeomorphisms and changes of mode keep the position, hence so is their limit
`π̃` in total variation, and then `π̃ ∫_0^∞ Λ e^{−Λs} K_s ds`.

*Needs:* §§9.1, 11.9, 12.1–12.2.

**Checks.**

- In the example `F_0 = −x`, `F_1 = 1 − x` of §12.2 with constant rates `λ_{01} = a`, `λ_{10} = b`,
  the stationary law of `X` is the Beta law of parameters `(a, b)`.
- The example on the annulus of §12.2 has exactly one stationary law, with a uniform angle, but
  `P_t` does not converge in total variation.

### 12.4 Contraction in Wasserstein distance

Let `I` be finite and `F_i` locally Lipschitz fields on `ℝ^d`, with
`(x − y)·(F_i(x) − F_i(y)) ≤ −α_i |x − y|²` for all `x, y`, `α_i ∈ ℝ`. Consider the switched flow on
`ℝ^d × I`. Prove:

- **constant rates** (a variant of [BLMZ12], Theorem 1.10): let the mode be an irreducible chain
  with stationary law `ν` and `Σ_i α_i ν_i > 0`. Then for some `κ ∈ (0, 1]` and all `0 < p < κ`:
  moments of order `p` that are finite at time `0` stay bounded in time; there is exactly one
  stationary law, and it has finite moments of every order less than `κ`; from every initial law
  with a finite moment of order `p`, the law of `(X_t, J_t)` converges to it exponentially in the
  `W₁` distance of the metric `|x − x'|^p + 1_{i ≠ i'}`;
- **rates depending on the position** (ibid., Theorem 1.15): let `α_i ≥ α > 0` for every `i`,
  `λ_{ij} ≥ a > 0` for `i ≠ j`, and `Σ_j |λ_{ij}(x) − λ_{ij}(y)| ≤ L|x − y|`. Then there is exactly
  one stationary law, it is carried by `{|x| ≤ max_i |F_i(0)|/α} × I`, and from initial laws carried
  by this set the convergence is exponential in the distance `inf E[|X − X'| + 1_{J ≠ J'}]`.

Route: constant rates, proved here. With the same modes, `|X_t − X'_t| ≤ |X_0 − X'_0| e^{−A_t}`,
`A_t = ∫_0^t α_{J_s} ds`. For some `T`, `min_i E_i A_T > 0`, by convergence of the chain; so
`max_i E_i e^{−pA_T} < 1` for small `p > 0`, and by the Markov property
`E_i e^{−pA_t} ≤ C e^{−ct}`. On a block of length `T` the path started at `x = 0` is bounded by a
constant, by scalar comparison; comparing with it, with the same modes, subadditivity (`p ≤ 1`)
gives `E|X_{(k+1)T}|^p ≤ r E|X_{kT}|^p + C_T`, `r = max_i E_i e^{−pA_T} < 1`, and a bound of the
same form inside a block, with a constant in place of `r`, so a moment finite at time `0` stays
bounded; §9.2 gives a stationary law, and the path from `0` has bounded moments of all orders less
than `κ`. Convergence: replace both processes by those started at `x = 0` with their own modes, at
a cost `C e^{−ct} E|X_0|^p`; couple these two so that the modes meet, at a time with an exponential
tail; after a meeting before `t/2` use the contraction, and otherwise Hölder's inequality with a
moment of order `q ∈ (p, κ)`. Uniqueness without a moment condition: test against bounded Lipschitz
functions from fixed starting points and integrate. Rates depending on the position: while the
modes agree, the positions contract and the modes separate at rate at most `L|X − X'|`, which is
integrable along the contraction, so an attempt fails with probability at most `1 − e^{−LD/α} < 1`,
`D` the diameter of the set, and the duration of a failed attempt, return to a common mode
included, has a small exponential moment; iterate, and use the contraction after the last meeting.

*Needs:* §§9.2, 11.9–11.10; ContinuousTimeMarkovChains §§4.3–4.4; Tau Ceti
`TauCeti.wassersteinEDist`.

**Checks.**

- There is no convergence in total variation in general: on `ℝ²`, `F_i(x) = −(x − i e_1)`,
  `i ∈ {0, 1}`: from a point off the line `ℝe_1` the law of `X_t` is singular to the stationary law
  for every `t`.
- An average contraction suffices for constant rates: on `ℝ`, `F_0 = x`, `F_1 = −3x + 1`, with equal
  rates.

### 12.5 Geometric ergodicity of the bouncy particle sampler

Let `κ ≠ δ_0` be a probability on `ℝ^d` with compact support `Y`, invariant under the orthogonal
group, and `U ∈ C²(ℝ^d)`, `U ≥ 0`, with `∇²U` bounded, `∫ e^{−U/2} < ∞`, `U → ∞` and `|∇U| → ∞` at
infinity. Consider BPS (§11.14) on `ℝ^d × Y`, with full refreshment from `κ` at a constant rate
`γ > 0`. Prove: for some `a ∈ (0, ½)` there are `c, ε > 0` with
`|P_t f(x, v) − ∫ f d(π ⊗ κ)| ≤ c e^{−εt} e^{aU(x)}` for all measurable `|f| ≤ e^{aU}`. This is
[DGM20], Theorem 1 in the case A3, where `κ` is supposed moreover to have a density or to charge a
sphere.

Route: §12.1; both parts are proved here.

1. *Drift.* Let `B = sup_{v∈Y} |v|² sup_x ‖∇²U(x)‖`. By symmetry there are `q > 0` and `δ ∈ (0, 1]`
   with `κ{w : w·n ≤ −q} ≥ δ` for every unit vector `n`. Let `V(x, v) = e^{aU(x)} ϕ(v·∇U(x))`, with
   `ϕ` of class `C¹`, nondecreasing, equal to `1` on `(−∞, −2R]`, to `2 − δ/2` on `[−R, −L]` and to
   `2` on `[0, ∞)`. Choose `L`, then `a`, then `R > L` with `B ‖ϕ'‖ ≤ γδ/8`, `2a ≤ δ/2`,
   `2aL ≤ γδ/8` and `aR ≥ 2γ`. Let `s = v·∇U(x)` and `m = ∫ ϕ(w·∇U(x)) κ(dw)`. If `|∇U(x)| ≥ 2R/q`,
   then `m ≤ 2 − δ` and `e^{−aU} 𝔄V = a s ϕ(s) + ϕ'(s) vᵀ∇²U v + s₊(ϕ(−s) − ϕ(s)) + γ(m − ϕ(s)) ≤
   −γδ/4`: consider `s ≤ −R`, `−R < s ≤ 0`, `0 < s ≤ L` and `s > L`. So `𝔄V ≤ −(γδ/8) V + C`, and
   the sets `{V ≤ r}` are compact.
2. *Minorization.* Let `K` be compact. Take the `d + 1` vertices of a regular simplex centred at
   `0` on a sphere contained in `Y`, and neighbourhoods of them, of positive `κ`-mass, such that
   the convex hull of any `w_0, …, w_d` in them contains a ball `B(0, b)`, `b > 0`. Consider the
   event of exactly `d + 2` refreshments before `T`, the first at a time `u < 1`, the last at
   `T − u'`, `u' < 1`, the velocities `w_0, …, w_d` in these neighbourhoods after the first
   `d + 1`, and no bounce; given the times and velocities, the absence of a bounce has probability
   at least `e^{−C_T T}`, the bounce rate being bounded on the compact set reached. With `z` the
   last velocity and `ℓ_0, …, ℓ_d` the durations of the `w_j`, the final position is
   `x + uv + u'z + (T − u − u')w_0 + Σ_{j≥1} ℓ_j (w_j − w_0)`. It is affine in `(ℓ_1, …, ℓ_d)`,
   with a determinant bounded above, and its image contains a ball of radius `(T − u − u')b` about
   `x + uv + u'z`, hence `B(0, 1)` for `T` large. So `P_T((x, v), ·) ≥ c (Leb|_{B(0,1)} ⊗ κ)` for
   `(x, v) ∈ K`.

*Needs:* §§11.5, 11.10, 11.14, 12.1.

**Checks.**

- `U(x) = |x|²/2` and `κ` uniform on the unit sphere; `U(x) = (1 + |x|²)^{s/2}`, `1 < s ≤ 2`.
- A refreshment kernel that depends on `v` may do: staying at `v` with probability `1 − p` and
  drawing from `κ` with probability `p ∈ (0, 1]` is full refreshment at rate `pγ` (§11.9).
- Invariance of `κ` under the refreshment kernel does not suffice: for `U = |x|²/2`, `d = 2` and
  `κ` uniform on the unit circle, with no refreshment, or with the identity kernel, which preserves
  `κ`, the angular momentum of §11.14 is conserved; from `x = 0` it stays `0`, while it is nonzero
  almost surely under `π ⊗ κ`.

### 12.6 Exponential ergodicity of the zig-zag process

Consider the zig-zag process of §11.14 with bounded `γ_i` (`γ_i = 0` is allowed) and no other
refreshment. Let `U ∈ C³(ℝ^d)` have a nondegenerate local minimum, with `U → ∞`,
`(1 + |∇²U(x)|)/|∇U(x)| → 0` and `|∇U(x)|/U(x) → 0` at infinity. Prove ([BRZ], Theorem 2) that `P_t`
converges to `π ⊗ κ` in total variation exponentially fast from every point, `κ` uniform on
`{±1}^d`.

Route: §12.1. *Drift* (ibid., Lemma 11): `V(x, v) = exp(aU(x) + Σ_i ψ(v_i ∂_i U(x)))`,
`ψ(s) = ½ sign(s) log(1 + b|s|)`, with `b > 0` and `b sup_i ‖γ_i‖ < a < 1`, satisfies
`𝔄V ≤ −εV + C`, with compact sublevel sets. *Accessibility* (ibid., Theorem 4): every state is
reached from every state along a path with positive switching rates; passing through a state with
the opposite velocity makes every coordinate switch at least once. *Minorization* (ibid., Lemma 8):
on such a path the derivatives of the final position in the switching times, at fixed final time,
are `±2e_i` for all `i`, hence span `ℝ^d`; the inverse function argument of §12.2 gives a
minorization that is uniform near the starting point and for final times in an interval, for one
target state `z`, also started from `z`. One time for a compact set `K`: let `ν` be the normalized
Lebesgue measure of a small ball about the position of `z`, in its mode. Then `P_{s_x}(x, ·) ≥ c ν`
with `s_x ≤ M` for `x ∈ K`, and `P_u(y, ·) ≥ c' ν` for `y` in the ball and `u ∈ [a, b]`, `a < b`.
Take `n(b − a) > M` and `T = nb`: entering at the time `s_x` and returning `n` times, each
in the duration `(T − s_x)/n`, gives `P_T(x, ·) ≥ c c'ⁿ ν` for all `x ∈ K`.

*Needs:* §§11.5, 11.10, 11.14, 12.1–12.3.

**Checks.**

- `U(x) = |x|²/2`, and `U(x) = (1 + |x|²)^{s/2}` with `s > 1`.
- A path with no switch: if `∇U = 0` along a half-line of direction `v ∈ {±1}^d` and `γ_i = 0`, the
  process started on it with velocity `v` never switches. The hypotheses at infinity exclude this.

### Dependencies

§2.1; Layers 9 and 11; StochasticCalculus §2.4; ContinuousTimeMarkovChains §§4.3–4.4.

## Downstream consumers

- ContinuousTimeMarkovChains gains the path law of its chains (§§3.2, 5.3).
- LevyProcesses gains the Feller semigroups of Lévy processes (§7.3).
- RandomTelegraphProcess is the model PDMP (§§11.1–11.8).
- Piecewise-deterministic samplers and randomly switched systems: §§11.9–11.14 and Layer 12 give the
  construction, generator, stationary laws and convergence that the papers cited there start from.
- MarkovDiffusionOperators leaves Markov processes, kernels, the Chapman–Kolmogorov equation,
  Feller semigroups and the martingale problem to this roadmap; the model semigroups of its
  roadmap for a roadmap stay there.

## Scope and ownership

Owned here: Layers 1–12 as listed. In particular this roadmap owns multivalued operators and cores
(beyond the single-valued theory of Tau Ceti's one-parameter semigroups), Trotter–Kurtz on varying
spaces, Feller semigroups and Feller processes on `D`, the general martingale problem, jump
processes with bounded and unbounded rates on general state spaces, Lévy-type generators and
Courrège's theorem, convergence of Markov processes through generators, semigroups and martingale
problems, stationary laws of martingale problems, diffusion approximations and density-dependent
population processes, piecewise-deterministic Markov processes, and, beyond the bounds for a
given invariant law of FiniteGibbsPointProcesses §§7.2–7.3, Doeblin's and Harris's theorems with
existence and uniqueness of the invariant law and constants depending only on the drift and the
minorization, their continuous-time forms, and their use for these processes (§12.1 and Layer 12).

Stated elsewhere: the space `D`, its topology, compactness, tightness and Aldous's criterion
(SkorokhodSpace); single-valued C₀-semigroups, Hille–Yosida, Lumer–Phillips and Trotter–Kato (Tau
Ceti); continuous-time martingales, optional sampling, Brownian motion, stochastic integrals, SDEs
and the diffusion martingale problem with its coefficient-specific well-posedness
(StochasticCalculus); Lévy processes (LevyProcesses) and the Lévy–Itô
decomposition of their paths (LevyItoDecomposition); positive self-similar families absorbed at
zero and their time changes by power clocks (PositiveSelfSimilarMarkovProcesses), which need not be
Feller at zero; finite-state chains (ContinuousTimeMarkovChains); discrete-time chains and the
Poisson process (MarkovChainsAndRenewal, Tau Ceti); Calderón–Zygmund estimates (PDE).

Not treated here: Dirichlet forms and symmetric Markov processes (Fukushima–Oshima–Takeda);
potential theory of Markov processes and Ray–Knight compactifications; general (non-Feller)
right processes; general random time changes (EK Chapter 6); branching and genetic models (EK
Chapters 9–10) beyond the examples; random evolutions (EK Chapter 12) and averaging
(EK, Theorem 1.7.6); strong approximation (EK §7.5, §11.3); stochastic differential equations
driven by Poisson random measures; optimal control of PDMPs (Davis, Chapters 4–5); PDMPs with
diffusive motion between jumps.

### Roadmap for a roadmap

Stochastic differential equations with jumps driven by Poisson random measures (Ikeda–Watanabe,
Applebaum) need stochastic integrals of predictable integrands against compensated Poisson random
measures; they would form a roadmap of their own, downstream of StochasticCalculus and of
LevyItoDecomposition, which treats the deterministic integrands given by the jumps of a Lévy
process. Optimal stopping and impulse control of PDMPs (Davis, Chapters 4–5) would
follow Layer 11.

The functional-analytic study of kinetic processes and of samplers built on PDMPs (randomized
Hamiltonian Monte Carlo, the zig-zag process, the bouncy particle sampler) would be another
roadmap, downstream of Layers 9, 11 and 12, which prove convergence in total variation and in
Wasserstein distance only: hypocoercivity in `L²`, convergence in relative entropy under Poincaré
and logarithmic Sobolev inequalities and its obstructions, and the splitting schemes that
discretize these processes, with their bias. KineticHypocoercivity treats the first of these,
hypocoercivity in `L²`, for an abstract kinetic semigroup and the Langevin dynamics, not for PDMPs.

Contributors should not work on these from this roadmap.

## Exact supplier contracts

### From Mathlib

`ProbabilityTheory.Kernel`, `Kernel.comp`, `Kernel.id`, `IsMarkovKernel`, `Kernel.traj`,
`Kernel.exists_measurable_map_eq_unitInterval`, `MeasureTheory.condExp`,
`MeasureTheory.Martingale`, `MeasureTheory.Filtration`, `MeasureTheory.IsStoppingTime`,
`MeasureTheory.hittingAfter`, `MeasureTheory.hittingBtwn`, `MeasureTheory.IsProgressive`,
`ZeroAtInftyContinuousMap`, `BoundedContinuousFunction`, `OnePoint`, `LinearPMap`,
`NormedSpace.exp`, `RealRMK.rieszMeasure`, `MeasureTheory.projectiveLimit`,
`MeasureTheory.isProjectiveLimit_projectiveLimit`, `MeasureTheory.ProbabilityMeasure`,
`MeasureTheory.TendstoInDistribution`, `IsIntegralCurve`, `IsPicardLindelof`,
`ProbabilityTheory.Kernel.rnDeriv`, `ProbabilityTheory.Kernel.Invariant`, `MeasureTheory.tvDist`,
`VectorField.lieBracket`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`, all
present at the pin `9a422c5`.

### From Tau Ceti

At the pin `f98bd9c`: `TauCeti.Semigroups.StronglyContinuousSemigroup`, `ContractionSemigroup`,
`StronglyContinuousSemigroup.generator` (`TauCeti/Analysis/Semigroups/Generator/Basic.lean`),
`IsDissipative`, `IsMDissipative` (`Dissipative/Basic.lean`), `hilleYosida_generation_iff`
(`Generation/HilleYosida/Generation.lean`), `exists_contractionSemigroup_generator_eq_iff`
(`Generation/LumerPhillips.lean`), `tendstoUniformlyOn_realOperator_apply_of_tendsto_resolvent`
(`TrotterKato.lean`); optional stopping
`Martingale.stoppedValue_ae_eq_condExp_of_le_of_ae_isRightContinuous`
(`TauCeti/Probability/Martingale/ContinuousStopping.lean`); the Poisson process is
`IsFilteredPoissonProcess` (`TauCeti/Probability/Process/Poisson/Filtered.lean`), with its
existence `TauCeti.Probability.exists_isFilteredPoissonProcess` (`Poisson/Existence.lean`) and
strong law `ProbabilityTheory.HasIndepIncrements.ae_tendsto_div_of_hasLaw_poissonMeasure`
(`Poisson/StrongLaw.lean`); measurable selection `IsClosed.exists_measurable_forall_mem`
(`TauCeti/MeasureTheory/MeasurableSpace/Selection.lean`); the maximal inequality
`eLpNorm_maximalFunction_le` (`TauCeti/MeasureTheory/Integral/MaximalFunction.lean`); bounded
perturbation `IsMDissipative.subScalar_vadd` (`Dissipative/Perturbation.lean`); flows of Lipschitz
fields `contDiff_flowOfLipschitz` (`TauCeti/Dynamics/Flow/OfLipschitz.lean`) and
`hasDerivAt_pullback_flowOfLipschitz` (`Flow/LieBracket.lean`); `wassersteinEDist`
(`TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Basic.lean`).

### From TauCetiRoadmap.SkorokhodSpace

`Cadlag E` and its J1 topology (§§1.1–1.2), evaluations and measurability (§1.4), shift, stop and
concatenation (§1.5), the mapping theorem (§2.1), convergence from finite-dimensional laws (§2.6),
composition with time changes (§3.3), Donsker's theorem (§4.2),
the functional martingale central limit theorem (§4.6), and four sections added there in the same
change: Kurtz's criterion (§2.8; EK, Theorem 3.8.6(b), p. 138), tightness through test functions
and the one-point compactification (§2.9; EK, Theorem 3.9.1, p. 142, and Corollary 3.9.3, p. 144),
tightness through martingale approximations (§2.10; EK, Theorem 3.9.4, p. 145), and continuous
limits (§3.5; EK, Theorem 3.10.2, p. 148).

### From TauCetiRoadmap.StochasticCalculus

Doob's maximal inequalities and regularization (§2.2), optional sampling (§2.3), local
martingales (§2.4), Wiener measure (§1.2). Its diffusion martingale problem (§10.2) is not
consumed: §6.9 identifies it with the one of §6.1, and §§7.5 and 10.1 take well-posedness as a
hypothesis.

### From TauCetiRoadmap.LevyProcesses

Existence in law (§1.4) and the operator `levyGenerator` (§5.2), both in dimension one.

### From TauCetiRoadmap.ContinuousTimeMarkovChains

Uniqueness for the Kolmogorov equations (§2.1) and `exp(tQ)` (§2.2); the stationary law (§4.3) and
convergence to equilibrium (§4.4).

### From TauCetiRoadmap.LangevinAndHamiltonianMonteCarlo

The Hamiltonian flow and conservation of energy (§3.1) and Liouville's theorem (§3.4).

### From TauCetiRoadmap.RandomTelegraphProcess

The law of the position (§2.3).

### From TauCetiRoadmap.PDE

Morrey's inequality (§1.4) and Calderón–Zygmund theory (§2.3), whose proof is adapted to the
parabolic scaling in §7.6.

## Prior formalization

S. Armstrong's library [MarkovProcess](https://github.com/scottnarmstrong/MarkovProcess)
(Apache-2.0, Lean 4 and Mathlib `v4.35.0`, about 48 000 lines, no `sorry`) formalizes sub-Markov
kernel semigroups, Feller semigroups on `C₀`, the Riesz representation of positive `C₀`
contractions, finite-dimensional and dense-time trajectories, Kolmogorov–Chentsov continuity, the
continuous-path Feller process with its strong Markov property, Dynkin's formula, killing and
lifetimes, Brownian motion and the heat semigroup, for processes with continuous paths. Its layers
are followed here in Layers 1–4: `Semigroup/` (here Tau Ceti and Layer 1), `Kernel/` (§§2.1, 2.4),
`Feller/` (§§1.4, 2.4), `FiniteTime/` and `DenseTime/` (§2.2), `Path/`, `Restart/` and
`Trajectory/` (§§4.3–4.4), `Killed/` and `Lifetime/` (§4.6), `Examples/` (§4.5). The continuity
layer (`Continuity/`) is replaced by the Yosida-approximation route of EK Theorem 4.2.7 (§4.2),
which gives càdlàg paths with no moment hypothesis; arguments using continuity of `(t, ω) ↦ ω(t)`
are replaced by joint measurability (SkorokhodSpace §1.4); exit positions need not lie on the
boundary (§4.4). The library has no martingale problem, no Skorokhod space and no Prokhorov-based
convergence.

M. Cipollina's library [MCMC](https://github.com/or4nge19/MCMC) (Lean 4, aimed at Mathlib) proves
Doeblin's theorem, Harris's theorem under drift and minorization, also for a power of the kernel,
and the Hairer–Mattingly contraction, for Markov kernels on a measurable space
(`MCMC/ToMathlib/Probability/Kernel/Doeblin.lean`, `Harris.lean`, `Contraction.lean`). §12.1 states
the same theorems; its continuous-time part is not there.

## References

- [EK] S. N. Ethier and T. G. Kurtz, *Markov Processes: Characterization and Convergence*, Wiley,
  1986. Zbl 0592.60049; reprinted 2005, ISBN 0-471-76986-X (pbk), Zbl 1089.60005.
- [Davis] M. H. A. Davis, *Markov Models and Optimization*, Monographs on Statistics and
  Applied Probability 49, Chapman & Hall, 1993. ISBN 0-412-31410-X. Zbl 0780.60002.
- [Kolokoltsov] V. N. Kolokoltsov, *Markov Processes, Semigroups and Generators*, de Gruyter Studies
  in Mathematics 38, de Gruyter, 2011. ISBN 978-3-11-025010-7. doi:10.1515/9783110250114.
  Zbl 1220.60003.
- [Courrège] Ph. Courrège, Sur la forme intégro-différentielle des opérateurs de `C_K^∞` dans `C`
  satisfaisant au principe du maximum, Séminaire Brelot–Choquet–Deny (Théorie du potentiel) 10
  (1965/66), exposé 2, 38 pp. Numdam `SBCD_1965-1966__10_1_A2_0`. Zbl 0155.17402.
- [BCP] J.-M. Bony, Ph. Courrège and P. Priouret, Semi-groupes de Feller sur une variété à bord
  compacte et problèmes aux limites intégro-différentiels du second ordre donnant lieu au principe
  du maximum, Ann. Inst. Fourier (Grenoble) 18:2 (1968), 369–521. doi:10.5802/aif.306. Zbl
  0181.11704.
- [Stroock] D. W. Stroock, Diffusion processes associated with Lévy generators, Z. Wahrsch. Verw.
  Gebiete 32 (1975), 209–244. doi:10.1007/BF00532614. Zbl 0292.60122.
- [SV] D. W. Stroock and S. R. S. Varadhan, *Multidimensional Diffusion Processes*, Grundlehren der
  mathematischen Wissenschaften 233, Springer, 1979. Zbl 0426.60069; reprinted in Classics in
  Mathematics, 2006, ISBN 3-540-28998-4, Zbl 1103.60005.
- [Armstrong] S. Armstrong, *MarkovProcess*, Lean 4 library,
  https://github.com/scottnarmstrong/MarkovProcess.
- [BLMZ12] M. Benaïm, S. Le Borgne, F. Malrieu and P.-A. Zitt, Quantitative ergodicity for some
  switched dynamical systems, Electron. Commun. Probab. 17 (2012), no. 56, 14 pp.
  doi:10.1214/ECP.v17-1932. arXiv:1204.1922. Zbl 1347.60118.
- [BLMZ15] M. Benaïm, S. Le Borgne, F. Malrieu and P.-A. Zitt, Qualitative properties of certain
  piecewise deterministic Markov processes, Ann. Inst. H. Poincaré Probab. Statist. 51:3 (2015),
  1040–1075. doi:10.1214/14-AIHP619; erratum ibid. 55:4 (2019), 2168, doi:10.1214/18-AIHP944
  (it corrects the proof of Theorem 3.4, on the support of the law of the paths, not used here).
  arXiv:1204.4143 (numbering of v4). Zbl 1325.60123.
- [BRZ] J. Bierkens, G. O. Roberts and P.-A. Zitt, Ergodicity of the zigzag process, Ann. Appl.
  Probab. 29:4 (2019), 2266–2301. doi:10.1214/18-AAP1453. arXiv:1712.09875. Zbl 1467.60020.
- [DGM20] A. Durmus, A. Guillin and P. Monmarché, Geometric ergodicity of the bouncy particle
  sampler, Ann. Appl. Probab. 30:5 (2020), 2069–2098. doi:10.1214/19-AAP1552. arXiv:1807.05401.
  Zbl 1472.60118.
- [DGM21] A. Durmus, A. Guillin and P. Monmarché, Piecewise deterministic Markov processes and their
  invariant measures, Ann. Inst. H. Poincaré Probab. Statist. 57:3 (2021), 1442–1475.
  doi:10.1214/20-AIHP1125. arXiv:1807.05421 (numbering of v3).
- [HM] M. Hairer and J. C. Mattingly, Yet another look at Harris' ergodic theorem for Markov chains,
  in: Seminar on Stochastic Analysis, Random Fields and Applications VI, Progress in Probability 63,
  Birkhäuser, 2011, 109–117. doi:10.1007/978-3-0348-0021-1_7.
