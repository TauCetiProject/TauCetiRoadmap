# Roadmap: Gibbs specifications with general spins, and pseudolikelihood

**Summary.** This roadmap extends the theory of infinite-volume Gibbs measures from finite spin
spaces to arbitrary measurable spin spaces with an a priori measure, describes the Gibbs
measures of one-dimensional nearest-neighbour models as Markov chains, and proves the large-sample
theory of the two standard estimators for Markov random fields on infinite graphs.

- Gibbsian specifications with an a priori measure: admissible potentials, their Gibbs
  distributions and specifications, and agreement with the finite-spin theory when the a priori
  measure is counting measure. Quasilocal functions and specifications, the quasilocality of the
  specification of a potential with quasilocal Hamiltonians, and the single-site laws of a
  nearest-neighbour potential, which depend only on the neighbours.
- Existence and compactness: the topology of local convergence (convergence of every cylinder
  probability), which is the weak topology for countable discrete spins and in general finer
  (strictly so for real spins).
  Local limits of resampled measures are Gibbs. On a standard Borel spin space with a finite a
  priori measure, the Gibbs measures of an absolutely summable potential form a nonempty convex
  compact set; bounded families of potentials have relatively compact Gibbs sets, and the Gibbs
  correspondence has closed graph.
- Dobrushin's uniqueness theorem for general spins, with existence on standard Borel spaces;
  the oscillation bound on Dobrushin's coefficients and the criterion
  `sup_i ∑_{B ∋ i} (|B| − 1) δ(Φ_B) < 2`, with its high-temperature corollary.
- One dimension: the stationary Markov chain of a positive stochastic matrix, and the
  one-to-one correspondence between positive homogeneous Markov specifications on `ℤ` and such
  matrices, in which the unique Gibbs measure is the chain. The transition matrix is computed
  from the specification through a Perron–Frobenius eigenvector, and the specifications in
  question are the Gibbsian specifications of homogeneous nearest-neighbour potentials.
- Coding and pseudolikelihood: in infinite volume, the spins on an independent set of the graph
  are conditionally independent with the single-site laws. On such a coding set there are a
  conditional weak law, a lower bound for frequencies of neighbourhood configurations and a
  conditional central limit theorem. These give consistency of minimum contrast estimators in
  general, and of the coding and maximum pseudolikelihood estimators in particular, asymptotic
  normality of the coding estimator normalised by the conditional information, and the
  chi-squared limit of the coding likelihood-ratio test.

The nearest roadmaps are these:

- [GibbsMeasuresAndTheIsingModel](../GibbsMeasuresAndTheIsingModel/README.md) owns potentials,
  their Hamiltonians, the finite-spin Gibbs kernel, Dobrushin's coefficient and the finite-spin
  existence, uniqueness and one-dimensional theorems. This roadmap reuses those carriers for
  every spin space, proves the general-spin versions and identifies them with the finite ones,
  and takes the uniqueness half of its one-dimensional theorem from there.
- [DimerModelsAndLozengeTilings](../DimerModelsAndLozengeTilings/README.md) Layer 4 supplies the
  specifications, Gibbs measures and quasilocality on configuration spaces, and the convexity of
  the Gibbs set.
- [MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md) supplies
  convergence in probability, the multivariate Lindeberg–Feller theorem and the chi-squared
  limit of Gaussian quadratic forms that the coding limit theorems use.
- [MarkovRandomFieldsAndAutoModels](../MarkovRandomFieldsAndAutoModels/README.md) owns Markov
  random fields on finite sets of sites, the canonical potential, auto-models, coding sets and the
  pseudolikelihood in finite volume. Layer 5 here is its infinite-volume and asymptotic
  continuation.
- [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) builds the two-sided stationary
  Markov shift of a Markov kernel with an invariant probability. Layer 4 takes the existence of
  the stationary chain of a positive stochastic matrix from it, and adds its uniqueness and its
  identification with the Gibbs measure of a Markov specification.

The roadmap is a synthesis of several texts. The results of Layers 1–4 are in Georgii, *Gibbs
Measures and Phase Transitions* (2nd ed., 2011), Chapters 2–4 and 8; those of Layer 5 in
Gaetan–Guyon, *Spatial Statistics and Modeling* (2010), §5.4 and Appendix C, in Besag (1974),
§6.1, for the coding method, and in van Lieshout, *Theory of Spatial Statistics* (2019), p. 64,
for the pseudolikelihood. The layers follow proof dependency, not the order of any one text.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the other headlines of this README are targets of the same standing, stated in
prose with their locators or proof routes.

Suggested home: `TauCeti/Probability/Gibbs/` for Layers 1–4, next to the carriers of
GibbsMeasuresAndTheIsingModel, and `TauCeti/Statistics/Spatial/Pseudolikelihood.lean` for
Layer 5.

## How to read the build

Layer 1 builds the Gibbsian specification of a potential with an a priori measure; every other
layer uses it. Layer 2 (existence) and Layer 3 (uniqueness) are independent of each other.
Layer 4 uses only the finite-spin case, through Layer 1's agreement theorem and the
one-dimensional uniqueness theorem of GibbsMeasuresAndTheIsingModel 3.2, with the two-sided
Markov shift of ClassicalErgodicTheory 0.3 for the existence of the stationary chain. Layer 5
uses Layers 1 and 3 (for examples where the Gibbs measure is unique) but not Layers 2 and 4; its
subsections are in proof order, 5.3 depending on 5.2 and 5.4 on 5.2–5.3.

Each subsection lists its headlines in bold, with the Lean name of `Suggested.lean` in
parentheses, then the proof route and what it needs, then checks. A *Check* is a computed
fact that a correct formalization must reproduce; a *negative control* is one that a plausible
wrong convention or a dropped hypothesis gets wrong.

## Conventions

- The spin space `E` is an arbitrary measurable space; it carries a topology only because the
  carriers of DimerModelsAndLozengeTilings Layer 4 ask for one, and on the full shift the
  topology plays no role (any topology may be used, for instance the discrete one).
  Configurations are the points of `FullShift Γ I E`, the full shift of
  GibbsMeasuresAndTheIsingModel Layer 1; the group `Γ` acting on the sites `I` matters only for
  invariance statements, and in Layer 4 it is `ℤ` acting by translation. Sites are countable
  wherever a statement says `Countable I`.
- The a priori (single-spin) measure is written `ρ`; Georgii writes `λ`. It is σ-finite and
  nonzero, and finite where a statement says so.
- A potential is `Potential I E` of GibbsMeasuresAndTheIsingModel 2.2: real energies `Φ_B`
  depending only on the spins in `B`, without a measurability field. Measurability and
  boundedness of the energies are hypotheses where they are needed. The Hamiltonian
  `Potential.hamiltonian` sums the energies of all sets meeting `Λ`, the boundary interaction
  included, and the Boltzmann weight is `exp(−H)`.
- Quantities that can be infinite are in `ℝ≥0∞`: partition functions with a general a priori
  measure, oscillations (`Potential.oscENNReal`, `∞` for an unbounded energy), Dobrushin's
  coefficient and the conditional Kullback–Leibler divergences of Layer 5 (Mathlib `klDiv`).
- Total variation is `sup_A |p(A) − q(A)|`, half the `ℓ¹` distance, as in
  GibbsMeasuresAndTheIsingModel 3.1 and Georgii (8.1).
- Ising spins are `Bool` with `true` the spin `−1`, as in GibbsMeasuresAndTheIsingModel.
- In Layer 5, `#{i ∈ D | i ∈ C}` is the number of coding sites in the window `D`, and the
  conditional information is the *sum* of the conditional covariance matrices of the scores
  over those sites, not their average (see the Checks of 5.4).
- The implementation namespace is `TauCeti`; the prototypes in `Suggested.lean` live in
  `TauCetiRoadmap.GibbsSpecificationsGeneralSpinAndPseudolikelihood`.

## Layer 1: Gibbsian specifications with an a priori measure

### 1.1 Admissible potentials and their specifications

- `partitionFunctionWith Φ ρ Λ ω`: the partition function
  `Z_Λ(ω) = ∫ exp(−H_Λ(ζ ω_{Λᶜ})) ρ^Λ(dζ)` in `ℝ≥0∞` (Georgii, (2.7), p. 27).
- `Potential.IsAdmissible Φ ρ`: every energy is measurable, every Hamiltonian series converges,
  and every partition function is finite (Georgii, Definition (2.2), p. 27, with (2.7)).
- `gibbsKernelWith Γ Φ ρ Λ ω`: the Gibbs distribution
  `Z_Λ(ω)⁻¹ ∫ 1_A(ζ ω_{Λᶜ}) exp(−H_Λ(ζ ω_{Λᶜ})) ρ^Λ(dζ)` (Georgii, Definition (2.9), p. 28).
- **Absolutely summable potentials** (`isAdmissible_of_isAbsSummable`): for a finite a priori
  measure, an absolutely summable potential with bounded measurable energies is admissible, and
  its Hamiltonians are quasilocal: for every `ε > 0` there is a finite `Δ` such that `H_Λ` moves
  by at most `ε` between configurations that agree on `Δ` (Georgii, (2.11)–(2.13), pp. 28–29).
- **The Gibbsian specification** (`exists_specification_gibbsKernelWith`): for an admissible
  potential and countable sites there is a specification whose kernels are the Gibbs
  distributions, and its Gibbs measures are the measures satisfying `IsGibbsFamily` for them
  (Georgii, Proposition (2.5), p. 27, and Definition (2.9), p. 28).
- **Agreement with finite spins** (`gibbsKernelWith_count_eq_gibbsKernel`): for a finite spin
  space with counting measure, `gibbsKernelWith` is the `gibbsKernel` of
  GibbsMeasuresAndTheIsingModel 2.2. So every finite-spin theorem of that roadmap applies to the
  specifications here.
- Target in prose: absolute summability forces `ρ` to be finite for admissibility, since
  `‖H_Λ‖ ≤ ∑_{i ∈ Λ} ‖Φ‖_i` makes `Z_Λ` comparable to `ρ(E)^{|Λ|}` (Georgii, (2.14), p. 29).

*Proof route.* Measurability of `ω ↦ gibbsKernelWith Γ Φ ρ Λ ω A` for `𝓕_{Λᶜ}`: the integrand is
jointly measurable in `(ζ, ω)` (a countable sum of measurable energies, `I` countable) and
depends on `ω` only off `Λ`; Tonelli gives measurability of the integral, and `Z_Λ > 0` because
`ρ ≠ 0` and the weight is positive. Properness: the kernel is carried by the configurations equal
to `ω` off `Λ`. Consistency is `H_Δ = H_Λ + (terms not involving the spins in Λ)` for `Λ ⊆ Δ`
(Georgii, (2.6), p. 27), with Fubini over `ρ^Δ = ρ^Λ ⊗ ρ^{Δ∖Λ}`. Agreement with finite spins:
`MeasureTheory.Measure.pi` of counting measures on a finite type is counting measure, so the
integral is the finite sum of the finite-spin kernel, and the two partition functions agree through
`ENNReal.ofReal_sum_of_nonneg`. The quasilocal-Hamiltonian clause is the tail estimate
`∑_{B ∩ Λ ≠ ∅, B ⊄ Δ} ‖Φ_B‖ → 0`.

*Needs:* GibbsMeasuresAndTheIsingModel 2.2; DimerModelsAndLozengeTilings 4.5; Mathlib
`MeasureTheory.Measure.pi`, `MeasureTheory.Measure.withDensity`,
`MeasureTheory.Measure.pi_eq`, `ProbabilityTheory.Kernel.IsProper`.

### 1.2 Quasilocality

- `IsQuasilocalFun f`: for every `ε > 0` there is a finite `Δ` such that changing the
  configuration outside `Δ` changes `f` by at most `ε` (Georgii, Definition (2.20), p. 31, and
  Remark (2.21)(1), (2.22), p. 31).
- `Specification.IsUniformlyQuasilocal γ`: every cylinder probability `ω ↦ γ_Λ(C|ω)` is a
  quasilocal function (Georgii, Definition (2.23), p. 32, read on cylinder events; the passage to
  all bounded local functions is uniform approximation by simple local functions).
- **Agreement with continuity** (`isUniformlyQuasilocal_iff_isQuasilocal`): for a finite spin
  space with the discrete topology and σ-algebra, uniform quasilocality is
  the quasilocality `Specification.IsQuasilocal` of DimerModelsAndLozengeTilings 4.5, continuity
  of the cylinder probabilities.
- **Quasilocality of Gibbsian specifications** (`isUniformlyQuasilocal_of_isAdmissible`): the
  Gibbsian specification of an admissible potential whose Hamiltonians are quasilocal is
  uniformly quasilocal (Georgii, Proposition (2.24)(b), p. 32).

*Proof route.* Agreement: on the compact product `E^I` (Tychonoff, for any set of sites) a
continuous function is uniformly continuous for the product uniformity, which is the
quasilocality estimate; conversely a uniform
limit of local (hence continuous) functions is continuous. Quasilocality of the specification:
if `|H_Λ(ω) − H_Λ(η)| ≤ ε` whenever `ω` and `η` agree on `Δ`, the Boltzmann weights at `ζ ω_{Λᶜ}`
and `ζ η_{Λᶜ}` are within a factor `e^{±ε}` uniformly in `ζ`, so numerator and partition function
of `γ_Λ(C|·)` move by at most that factor once `Δ` contains the base of `C`.

*Needs:* 1.1; DimerModelsAndLozengeTilings 4.5; Mathlib
`CompactSpace.uniformContinuous_of_continuous`, `MeasureTheory.measurableCylinders`.

### 1.3 Single-site laws and nearest-neighbour potentials

- `singleSiteDensity Φ ρ i ω y` and `singleSiteLaw Φ ρ i ω`: the density
  `exp(−H_{{i}}(y ω_{−i})) / Z_{{i}}(ω)` of the spin at `i` with respect to `ρ`, and the law it
  defines (Georgii, (2.8), p. 27, at `Λ = {i}`; Gaetan–Guyon, Definition 2.1, pp. 55–56).
- `IsNearestNeighbour Φ G`: the energy of a set that is not a clique of the graph `G` vanishes
  (Georgii, (2.17), p. 30).
- **Single-site marginal** (`map_gibbsKernelWith_singleton`): for an admissible potential, the
  law of the spin at `i` under the Gibbs distribution in `{i}` is the single-site law, a
  probability measure.
- **Locality of the single-site laws** (`singleSiteDensity_eq_of_eqOn_neighborSet`): the
  single-site density of a nearest-neighbour potential depends on the boundary condition only
  through the neighbours of the site. This is the Markov property of
  MarkovRandomFieldsAndAutoModels 1.2 for the single-site laws `γ_{{i}}(·|ω)`.

*Proof route.* The marginal is `MeasureTheory.Measure.map` of the defining integral at `Λ = {i}`,
with `juxt {i} ω ζ = Function.update ω i (ζ i)`. Locality: a clique containing `i` lies in
`{i} ∪ ∂i`, so the family of energies entering `H_{{i}}(y ω_{−i})` is the same for `ω` and `η`,
and so are the series and the partition function. No summability is needed.

*Needs:* 1.1.

**Checks.**

- Zero potential with `ρ` the restriction of Lebesgue measure to `[0, 2]`: `Z_Λ = 2^{|Λ|}`, the
  Gibbs distribution in `Λ` is `(ρ / 2)^Λ` on the configurations equal to `ω` off `Λ`, and the
  single-site density is `1/2` for every `ω`.
- Empty volume: `Z_∅ = 1` (the product measure over no sites is a point mass and `H_∅ = 0`), and
  the Gibbs distribution in `∅` is the point mass at `ω`.
- Scaling `ρ` by `c > 0` multiplies `Z_Λ` by `c^{|Λ|}` and leaves `gibbsKernelWith` and the
  single-site laws unchanged; the single-site density with respect to `cρ` is `1/c` times the one
  with respect to `ρ`.
- Negative control for the finiteness of `ρ` in `isAdmissible_of_isAbsSummable`: for Lebesgue
  measure on `ℝ` and the zero potential, `Z_Λ = ∞` for every nonempty `Λ`, so the zero potential
  is absolutely summable but not admissible.
- One-site potential `Φ_{{i}}(ω) = −h ω_i` on `E = [−1, 1]` with Lebesgue measure: the
  single-site density is `h e^{hy} / (2 sinh h)`, equal to `1.15652` at `y = 1` and `0.15652` at
  `y = −1` for `h = 1`. A sign error in the Boltzmann weight swaps the two values.
- `E = Bool` with counting measure and the one-site potential `−h σ_i` (spin `true = −1`): the
  single-site law gives the spin `+1` mass `e^h / (e^h + e^{−h}) = 0.8808` at `h = 1`, the value
  of the finite-spin kernel in the Checks of GibbsMeasuresAndTheIsingModel 2.2.
- Quasilocal functions: every function of finitely many spins is quasilocal (take `Δ` its base),
  and so is the Hamiltonian `H_Λ` of an absolutely summable potential with bounded energies
  (`isAdmissible_of_isAbsSummable`).
- Negative control for `IsQuasilocalFun`: on `E = {0, 1}`, `I = ℕ`, the tail
  function `f(ω) = limsup_n ω_n` is not quasilocal, since for every finite `Δ` the configurations
  equal to `0` on `Δ` and constant `0` or `1` off `Δ` give the values `0` and `1`.
- The specification of the zero potential is uniformly quasilocal: `γ_Λ(C|ω)` depends on `ω`
  only through the finitely many coordinates of the base of `C` outside `Λ`.
- Negative control for `Specification.IsUniformlyQuasilocal`: Georgii's Example (2.27), p. 34,
  is a specification on `E = {0, 1}`, `I = ℕ` whose Gibbs measures include every Bernoulli
  product measure; its kernels depend on `ω` through a tail function, so it is not uniformly
  quasilocal.
- The Ising potential of GibbsMeasuresAndTheIsingModel is nearest-neighbour for the lattice
  graph, and the zero potential for every graph, the graph without edges included.
- Negative control for nearest-neighbour locality: on `E = [−1, 1]` with Lebesgue measure and
  `J ≠ 0`, the pair potential `−J x_0 x_2` on `ℤ` with the path graph is not nearest-neighbour
  (`{0, 2}` is not a clique), and the single-site density at `0` depends on `x_2`, which is not a
  neighbour.

## Layer 2: existence and compactness

### 2.1 The topology of local convergence

- `localConvergence Γ I E`: the coarsest topology on the probability measures of the full shift
  for which the mass of every cylinder event is continuous (Georgii, Definition (4.2), p. 59).
  It is a topology, not an instance, and statements use it through `@IsCompact` and `@nhds`.
- `gibbsSet γ`: the Gibbs probability measures of a specification.
- **Countable spins** (`localConvergence_eq_of_countable`): for countable sites and a countable
  spin space with the discrete topology and σ-algebra, local convergence is the weak topology of
  Mathlib's `ProbabilityMeasure` (Georgii, Remark (4.3)(3), p. 60).
- Targets in prose: local convergence is Hausdorff, because a probability measure is determined
  by its values on the cylinder algebra (Georgii, Remark (4.3)(1), p. 59); and `μ ↦ ∫ f dμ` is
  continuous for every bounded measurable local function `f` (Georgii, Remark (4.3)(2),
  pp. 59–60).

*Proof route.* For countable discrete `E` every local function is continuous, so the weak
topology is finer; conversely every bounded uniformly continuous function on the metrizable
product is a uniform limit of local functions, and the portmanteau theorem gives that the weak
topology is induced by those integrals. Hausdorff: `MeasureTheory.ext_of_generate_finite` on the
π-system of cylinder events.

*Needs:* Mathlib `MeasureTheory.ProbabilityMeasure`, `TopologicalSpace.induced`,
`measurableCylinders`, `MeasureTheory.isPiSystem_measurableCylinders`.

### 2.2 Existence and compactness

- **Local limits are Gibbs** (`isGibbs_of_tendsto_bind`): for a uniformly quasilocal
  specification, an exhaustion `Λ_n ↑ I` and probability measures `ν_n`, every local limit of
  `ν_n γ_{Λ_n}` is Gibbs (Georgii, Theorem (4.17), p. 67, along a sequence).
- **Existence and compactness** (`gibbsSet_nonempty_isCompact`): for a standard Borel spin space,
  a finite nonzero a priori measure and an absolutely summable potential with bounded measurable
  energies, the Gibbs measures form a nonempty set, compact for local convergence (Georgii,
  Theorem (4.23)(a), p. 72).
- The Gibbs set is convex, since `μ ↦ μ.bind γ_Λ` is affine (DimerModelsAndLozengeTilings 4.5).
- **Relative compactness** (`isCompact_closure_iUnion_gibbsSet`): for a family of absolutely
  summable potentials whose seminorms `‖Φ_k‖_i = ∑_{B ∋ i} ‖Φ_{k,B}‖` are bounded in `k` for
  every site, the union of the Gibbs sets has compact closure (Georgii, Theorem (4.23)(b), p. 72).
- **Closed graph** (`mem_gibbsSet_of_tendsto`): if `Φ_n → Φ` in every seminorm `‖·‖_i` and Gibbs
  measures `μ_n` of `Φ_n` converge locally to `μ`, then `μ` is Gibbs for `Φ`; no standard Borel
  hypothesis is needed (Georgii, Theorem (4.23)(c), p. 72, along a sequence).

*Proof route.* Theorem (4.17): for a cylinder event `A` and `Λ ⊆ Λ_n`,
`ν_n γ_{Λ_n} γ_Λ(A) = ν_n γ_{Λ_n}(A)`; uniform quasilocality approximates `γ_Λ(A|·)` uniformly
by a bounded local function, whose integrals converge by the continuity target of 2.1. Existence:
the family `γ_Λ(·|ω)` is locally equicontinuous when the energies are bounded and summable, and on
a standard Borel space a locally equicontinuous family has a local cluster point (Georgii,
Corollary (4.13), p. 63, and Theorem (4.22), p. 71); (4.17) makes it Gibbs. Compactness: (b) gives
relative compactness and (c) closedness. Closed graph: `Φ_n → Φ` in the seminorms makes `γ^{Φ_n}`
converge to `γ^Φ` uniformly on cylinder events (Georgii, Proposition (4.19), p. 68), and (4.17)
with varying specifications applies. The general-spin proofs in lean-MSSS and in GibbsMeasure
(see *Prior formalization*) follow this route, the first with ultrafilters in place of nets.

*Needs:* 1.1, 1.2, 2.1; DimerModelsAndLozengeTilings 4.5; Mathlib `StandardBorelSpace`,
`MeasureTheory.Measure.bind`.

**Checks.**

- Negative control for countability in 2.1: on `E = ℝ`, the product measures `δ_{1/n}^{⊗I}`
  converge weakly to `δ_0^{⊗I}` but not locally, since the cylinder event `{x_0 = 0}` has mass `0`
  for every `n` and mass `1` in the limit.
- For finite `E` with counting measure, `gibbsSet_nonempty_isCompact` and
  `gibbsKernelWith_count_eq_gibbsKernel` give the existence theorem of
  GibbsMeasuresAndTheIsingModel 2.1 for absolutely summable potentials.
- Negative control for boundedness: on `E = ℕ` with a finite `ρ` of full support, the one-site
  energies `Φ_{{i}}(ω) = −ω_i^2` are measurable but unbounded; `Z_{{i}} = ∑_n ρ{n} e^{n^2}` is
  infinite for `ρ{n} = 2^{−n−1}`, so the potential is not admissible and the theorem has nothing
  to say.
- For finite `E` with the discrete topology, local convergence is the weak topology, in which
  the probability measures on the full shift form a compact set (DimerModelsAndLozengeTilings
  4.4); so for finite spins every closed set of probability measures is compact, the Gibbs set
  included.
- For the zero potential and a finite nonzero `ρ`, `gibbsSet` is the single product measure
  `(ρ / ρ(E))^{⊗I}`.
- The Gibbs set need not be a point: for `E = Bool` with counting measure and the Ising potential
  in `d = 2` at `h = 0` and large `β`, it has at least two elements (GibbsMeasuresAndTheIsingModel
  5.2).

## Layer 3: Dobrushin's uniqueness theorem for general spins

### 3.1 Dobrushin's theorem

- **At most one Gibbs measure** (`gibbsSet_subsingleton_of_dobrushin`): a uniformly quasilocal
  specification on countable sites with `sup_i ∑_j c_{ij} < 1`, where `c_{ij}` is
  `dobrushinCoeff` of GibbsMeasuresAndTheIsingModel 3.1, has at most one Gibbs probability
  measure (Georgii, Definition (8.6) and Theorem (8.7), p. 142). The diagonal terms vanish:
  `c_{ii} = 0`, because the single-site kernel at `i` is proper and does not see `ω_i`.
- **Existence and uniqueness** (`existsUnique_isGibbs_of_dobrushin_of_standardBorel`): on a
  nonempty standard Borel spin space it has exactly one (Georgii, Theorem (8.7), p. 142).

*Proof route.* Georgii derives (8.7) from the comparison theorem (8.20), p. 152: for Gibbs
measures `μ` of `γ` and `ν` of a second specification `γ'`, and a bounded local `f`,
`|μ(f) − ν(f)| ≤ ∑_{i, j} δ_i(f) D_{ij} ν(b_j)`, where `D = ∑_k C^k`, `b_j` bounds the
distance of the single-site kernels of `γ` and `γ'` at `j`, and `δ_i(f)` is the oscillation
of `f` in the spin at `i`. With `γ' = γ` and `b = 0` this gives uniqueness (Georgii, p. 152). The
finite-spin form is GibbsMeasuresAndTheIsingModel 3.1, whose proof route through the midpoint
form of the single-site contraction applies verbatim with general spins. Existence on a standard
Borel space (Georgii, Theorem (8.23), p. 154, proof pp. 154–155) is not a cluster-point
argument: (8.20) applied to `γ_Λ(·|ω)` and `γ_{Λ'}(·|ω)`, which are Gibbs for the specifications
conditioned on `ω` off `Λ` and `Λ'` (Georgii (8.22)), gives
`sup |γ_Λ(A|ω) − γ_{Λ'}(A|ω)| ≤ ∑_{i ∈ Δ, j ∈ Λ' ∖ Λ} D_{ij}` over the events `A` of the spins in
a finite `Δ`, uniformly in `ω`, for finite `Λ ⊆ Λ'`. The right side tends to `0` along an
exhaustion, so the laws of the spins in `Δ` are Cauchy in total variation, their limits are
consistent, and Tau Ceti's `TauCeti.Measure.exists_isProjectiveLimit_of_countable` gives a
probability measure with these marginals on a standard Borel `E`. Uniform quasilocality passes
the DLR equations to the limit.

*Needs:* 1.2; GibbsMeasuresAndTheIsingModel 3.1 (`dobrushinCoeff`); Tau Ceti
`TauCeti.Measure.exists_isProjectiveLimit_of_countable`; Mathlib `StandardBorelSpace`,
`MeasureTheory.Measure.ext_of_generateFrom_of_iUnion`.

### 3.2 The oscillation criterion

- `Potential.oscENNReal Φ B`: the oscillation `δ(Φ_B) = sup (Φ_B ω − Φ_B η)` in `ℝ≥0∞`
  (Georgii, p. 142, before (8.8), for functions; `∞` for an unbounded energy). For a bounded
  energy it is `Potential.osc` of GibbsMeasuresAndTheIsingModel 3.1, whose real supremum is the
  junk value `0` for an unbounded one.
- **Oscillation bound** (`dobrushinCoeff_gibbsKernelWith_le`): for an admissible potential and
  `i ≠ j`, `c_{ij} ≤ ½ ∑_{B ∋ i, j} δ(Φ_B)` (Georgii, proof of Proposition (8.8), pp. 143–144).
  Only sets containing both `i` and `j` enter, so the self-potential `Φ_{{i}}` does not; the
  case `i = j` is `c_{ii} = 0` of 3.1.
- **Georgii's criterion** (`dobrushin_of_oscillation`): if
  `sup_i ∑_{B ∋ i} (|B| − 1) δ(Φ_B) < 2`, the Gibbsian specification of an admissible potential
  is uniformly quasilocal and satisfies `sup_i ∑_j c_{ij} < 1` (Georgii, Proposition (8.8),
  p. 143).
- **High temperature** (`gibbsSet_subsingleton_smul`): if `β ≥ 0`, `βΦ` is admissible and
  `β · sup_i ∑_{B ∋ i} (|B| − 1) δ(Φ_B) < 2`, then `βΦ` has at most one Gibbs measure. This is
  (8.8) applied to `βΦ`, with `δ(βΦ_B) = β δ(Φ_B)`.

*Proof route.* For `ω, ω'` differing only at `j`, the single-site densities at `i` differ by the
tilt `exp(−D)` with `D(y) = ∑_{B ∋ i, j} (Φ_B(y ω_{−i}) − Φ_B(y ω'_{−i}))`, whose oscillation is at
most `2 ∑_{B ∋ i, j} δ(Φ_B)`; a tilt of oscillation `r` moves total variation by at most
`tanh(r/4) ≤ r/4`. Summing over `j ≠ i` counts each `B ∋ i` once for each of its other `|B| − 1`
sites. Quasilocality: if `ω, η` agree on `Δ ⊇ Λ`,
`|H_Λ(ω) − H_Λ(η)| ≤ ∑ δ(Φ_B)` over the `B` meeting `Λ` and not contained in `Δ`, all of which
have `|B| ≥ 2`, a tail of the convergent series; then 1.2 applies. The self-potential is
unrestricted, as Georgii remarks after (8.8): it enters the criterion with the factor
`|B| − 1 = 0`, and `0 · ∞ = 0` in `ℝ≥0∞`, while admissibility keeps the partition functions
finite when it is unbounded.

*Needs:* 1.1–1.3, 3.1.

**Checks.**

- Continuous spins on `[−1, 1]` with Lebesgue measure and `Φ_{{i, i+1}} = −J x_i x_{i+1}` on `ℤ`
  with `J > 0`: `δ(Φ_{{i,i+1}}) = 2J`, so the bound is `c_{i,i±1} ≤ J`. The exact coefficient,
  a supremum over the two neighbour values and over events, is `0.148885` at `J = 0.3` and
  `0.221278` at `J = 0.45`. The criterion `4J < 2` holds at both, and the exact row sum is below
  `1`.
- Ising in `d = 2` (`E = Bool`, counting measure, spin `true = −1`, `h = 0`): every pair has
  `δ = 2β` and `|B| − 1 = 1`, and each site lies in four pairs, so the criterion reads `8β < 2`,
  that is `β < 0.25`. Dobrushin's condition with the exact coefficient `tanh(2β)/2` (from
  GibbsMeasuresAndTheIsingModel 3.1) holds for `β < ¼ log 3 = 0.27465`, and the bound
  `c_{ij} ≤ tanh(r/4) = tanh β` of the proof route, with `r = 4β`, gives `β < 0.25541`.
- Unbounded self-potential: on `E = ℝ` with `ρ` the standard Gaussian law, `Φ_{{i}}(x) = x²/4`
  and `Φ_{{i,i+1}} = −J tanh(x_i) tanh(x_{i+1})` on `ℤ`, the self-energy has `δ = ∞` and the
  pair energy `δ = 2|J|`. The criterion reads `0 · ∞ + 2 · 2|J| = 4|J| < 2`, that is `|J| < ½`,
  and the potential is admissible: the self-energy alone gives
  `∫ e^{−x²/4} ρ(dx) = √(2/3) = 0.816497`, and the at most `2|Λ|` bonds meeting `Λ` change
  `Z_Λ` by a factor between `e^{−2|J| |Λ|}` and `e^{2|J| |Λ|}`.
- Negative control for the factor `|B| − 1`: with `|B|` in its place the self-energy of the
  previous Check contributes `1 · ∞`, and the criterion fails for every `J`.
- Negative control for `oscENNReal`: with the real `Potential.osc` the unbounded self-energy
  `x²/4` would have oscillation `0`, the junk value of an unbounded real supremum. A criterion
  summing `|B| · osc` would then read `1 · 0 + 2 · 2 · 2|J| = 8|J| < 2` and accept the potential
  of the previous Checks for every `|J| < ¼`, although with `oscENNReal` the same sum is
  `1 · ∞ = ∞` for every `J`.
- Zero potential with a finite nonzero `ρ`: all coefficients vanish, and the unique Gibbs measure
  is `(ρ / ρ(E))^{⊗I}`.
- Negative control for quasilocality in 3.1: Georgii's Example (2.27), p. 34, cited for this
  purpose before (8.6) on p. 142, has `c_{ij} = 0` for all `i, j` and more than one Gibbs
  measure, so the quasilocality hypothesis cannot be dropped.

## Layer 4: one dimension and Markov chains

In this layer `E` is a finite nonempty type with its discrete σ-algebra, the sites are `ℤ`, and
`ChainConfig E` is the full shift `FullShift (Multiplicative ℤ) ℤ E`.

### 4.1 Stationary Markov chains

- `IsStationaryMarkovChain P μ`: there is a stationary probability vector `α` with
  `α P = α` such that every cylinder of consecutive sites has probability
  `α(x_0) P(x_0, x_1) ⋯ P(x_{n−1}, x_n)` (Georgii, (3.3), p. 45).
- **The stationary chain** (`existsUnique_isStationaryMarkovChain`): a stochastic matrix with
  positive entries has exactly one stationary Markov chain on `ℤ` (Georgii, p. 45, with
  Appendix 3.A for `α`).

*Proof route.* `α` is the left Perron eigenvector: Tau Ceti's
`Matrix.exists_mulVec_eq_smul_of_pos` applied to `Pᵀ` gives a positive eigenvector, whose
eigenvalue is `1` because `P` is stochastic, and `Matrix.exists_eq_smul_of_mulVec_eq_smul` gives
uniqueness up to scaling. MarkovChainsAndRenewal 3.2 (on a finite state space every irreducible
chain has exactly one invariant probability) gives the same `α` in kernel form; the Perron form
is used here because 4.2 needs the Perron eigenpair of the matrix `Q`, which is not stochastic,
and the same two Tau Ceti lemmas serve both. Existence is the special case of
ClassicalErgodicTheory 0.3, item 3 (Markov shifts) for the Markov kernel
`κ x = ∑_y P(x, y) δ_y` on the finite set `E` with invariant probability `α`: that item extends
Tau Ceti's one-sided chain law `TauCeti.Probability.markovChainLaw` to a two-sided stationary
law on `ℤ → E` with Tau Ceti's `TauCeti.Measure.exists_isProjectiveLimit_of_countable`. Its
window laws are the prefix laws of the one-sided chain, which
`TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton` computes as the products (3.3),
and `toFullShift` carries it to `ChainConfig E`. Uniqueness: the cylinder events on the windows
`[−n, n]`, `n ∈ ℕ`, together with `∅`, form a π-system (two of them are disjoint or one contains
the other), they generate the product σ-algebra, and (3.3) fixes their probabilities.

*Needs:* ClassicalErgodicTheory 0.3 (item 3); Tau Ceti
`TauCeti.LinearAlgebra.Matrix.PerronFrobenius.Positive`,
`TauCeti.Probability.Process.MarkovChain` (or MarkovChainsAndRenewal 3.2 for `α`).

### 4.2 Markov specifications

- `IsPositiveHomogeneousMarkov γ g`: the single-site kernels are
  `γ_{{i}}(σ_i = y | ω) = g(ω_{i−1}, y, ω_{i+1})` with `g > 0` (Georgii, Definition (3.1),
  pp. 44–45).
- `transitionOfDetermining g a q r`: the matrix `P(x, y) = Q(x, y) r(y) / (q r(x))` with
  `Q(x, y) = g(a, x, y) / g(a, a, y)` (Georgii, (3.7), p. 45).
- **The Gibbs measure is a Markov chain**
  (`existsUnique_isGibbs_of_isPositiveHomogeneousMarkov`): a positive homogeneous Markov
  specification has exactly one Gibbs measure. For every reference state `a` and every positive
  eigenpair `(q, r)` of `Q`, the matrix of (3.7) is stochastic with positive entries and the
  Gibbs measure is its stationary chain (Georgii, Theorem (3.5), (3.6) and (3.7), p. 45; proof
  pp. 47–49). Georgii takes `q` the Perron eigenvalue (Comment (3.8)(2), p. 46); every positive
  eigenvector has that eigenvalue, since pairing `Q r = q' r` with a positive left eigenvector
  `l Q = q l` (Tau Ceti's `Matrix.exists_mulVec_eq_smul_of_pos` for `Qᵀ`) gives
  `q' (l · r) = q (l · r)` with `l · r > 0`.
- **Every positive chain arises** (`exists_isPositiveHomogeneousMarkov_of_stochastic`): every
  stochastic matrix with positive entries comes from a positive homogeneous Markov specification
  with determining function `g(x, y, z) = P(x, y) P(y, z) / P²(x, z)`, whose Gibbs measures are
  exactly the stationary chain (Georgii, Theorem (3.5), p. 45, and (3.11), p. 47).
- **The determining function determines the specification**
  (`eq_of_isPositiveHomogeneousMarkov`): two positive homogeneous Markov specifications with the
  same `g` are equal (Georgii, Comment (3.2), p. 45).
- **Recovery of the matrix** (`transitionOfDetermining_eq`): for a matrix `P` with positive
  entries and the function `g` of (3.11), the choice `q = 1 / P(a, a)` and `r = P(a, ·)` in (3.7)
  returns `P`. So distinct positive stochastic matrices have distinct determining functions, and
  the correspondence `γ ↔ P` is one-to-one (Georgii, proof of (3.5), stage 2), pp. 47–48). The
  identity is algebraic and holds without stochasticity; for a stochastic `P` the pair
  `(1 / P(a, a), P(a, ·))` is moreover a positive eigenpair of `Q`, so the headline above
  applies to it.

*Proof route.* For a positive specification the consistency `γ_Λ γ_{{i}} = γ_Λ` gives
`γ_Λ(ζ) / γ_Λ(ζ') = γ_{{i}}(ζ_i) / γ_{{i}}(ζ'_i)` for `ζ, ζ'` differing at one site of `Λ`;
chaining these ratios along a path in `E^Λ` determines `γ_Λ`, which proves Comment (3.2). With
`Q` as above, `P = Q r / (q r)` is stochastic because `Q r = q r`, and a telescoping computation
shows that `P(x, y) P(y, z) / P²(x, z) = g(x, y, z)`, so `γ` is the specification of the chain:
the conditional law of a stationary chain on `Λ` given the outside is given by (3.6). Uniqueness
of the Gibbs measure: `γ` is the Gibbsian specification of the nearest-neighbour potential
`Φ_{{i, i+1}} = −log P(ω_i, ω_{i+1})` with the one-site term absorbed (Georgii, proof of (3.9),
p. 47), bounded of range `1`, so GibbsMeasuresAndTheIsingModel 3.2 (finite range on `ℤ`) applies
through `gibbsKernelWith_count_eq_gibbsKernel`. Georgii's own uniqueness argument (stage 5),
p. 49) is a second route.

*Needs:* 4.1, 1.1; GibbsMeasuresAndTheIsingModel 3.2.

### 4.3 Homogeneous nearest-neighbour potentials

- `homogeneousPotential φ₁ φ₂`: the potential on `ℤ` with one-site energy `φ₁(ω_i)` on `{i}`,
  bond energy `φ₂(ω_i, ω_{i+1})` on `{i, i + 1}`, and zero otherwise.
- **Markov specifications are Gibbsian** (`exists_isPositiveHomogeneousMarkov_iff`): a
  specification on `ℤ` is positive homogeneous Markov if and only if its kernels are the Gibbs
  kernels of a homogeneous nearest-neighbour potential (Georgii, Corollary (3.9), pp. 46–47).

*Proof route.* One direction is the computation of the single-site kernel of
`homogeneousPotential`, `g(x, y, z) ∝ exp(−φ₁(y) − φ₂(x, y) − φ₂(y, z))`. For the other, 4.2
gives a positive `P`, and `φ₂ = −log P`, `φ₁ = 0` work: the factors `P(ω_{i−1}, ω_i)` outside `Λ`
cancel in the kernel.

*Needs:* 4.2; GibbsMeasuresAndTheIsingModel 2.2.

**Checks.**

- Ising chain (`E = Bool`, spin `true = −1`), `g(x, y, z) ∝ exp(y(h + J x + J z))` with spins
  `±1`, at `(J, h) = (0.7, 0.3)`: in the order `(false, true) = (+1, −1)`,
  `P = [[0.939239, 0.060761], [0.484535, 0.515465]]` for both reference states `a`; the identity
  `P(x, y) P(y, z) / P²(x, z) = g(x, y, z)` holds to `10⁻¹⁶`; the stationary vector is
  `(0.888572, 0.111428)`; and `P` agrees with the transfer-matrix chain of the Ising chain.
- Antiferromagnetic chain `(J, h) = (−1.2, 0.5)`:
  `P = [[0.135551, 0.864449], [0.950134, 0.049866]]`, stationary vector `(0.52361, 0.47639)`.
- `P = [[0.5, 0.3, 0.2], [0.2, 0.6, 0.2], [0.3, 0.3, 0.4]]` on `E = {0, 1, 2}`: its stationary
  vector is `(9/28, 12/28, 7/28)`, and `P` is recovered from
  `g(x, y, z) = P(x, y) P(y, z) / P²(x, z)` by (3.7) to below `10⁻¹⁵` for each reference state
  `a`, the Perron eigenvalue of `Q` being `1 / P(a, a)`, that is `2`, `5/3` and `5/2`.
- Negative control for the eigenvector in (3.7): at `(J, h) = (0.7, 0.3)` with `a = false`,
  `Q / q` without the factor `r(y) / r(x)` has row sums `1.878478` and `0.546811`, so it is not
  stochastic; for the `3 × 3` example with `a = 0`, `Q / q` has row sums `1.5`, `1.02`, `0.72`.
- Negative control for the stationarity clause of `IsStationaryMarkovChain`: for the `3 × 3`
  example and the uniform vector `α = (1/3, 1/3, 1/3)`, the cylinder formula on the window `{1}`
  gives `σ_1 = 1` probability `1/3`, while on the window `{0, 1}`, summed over `σ_0`, it gives
  `(α P)(1) = 0.4`; so no measure satisfies it, and the clause `α P = α` excludes this `α`.
- `homogeneousPotential` with `φ₁(y) = −h σ(y)` and `φ₂(x, y) = −J σ(x) σ(y)` is the Ising chain
  of GibbsMeasuresAndTheIsingModel, whose single-site kernel is the `g` of the first Check.
- `homogeneousPotential` with `φ₁ = 0` and `φ₂ = −log P` for the `3 × 3` example has the
  determining function `g` of (3.11) (Georgii, proof of (3.9), p. 47).

## Layer 5: coding and pseudolikelihood on countable graphs

In this layer `G` is a simple graph on the countable sites, `θ ↦ Φ_θ` a family of
nearest-neighbour admissible potentials indexed by `θ ∈ ℝ^p`, `D_n` the observation windows, and
`μ` a Gibbs measure of `Φ_{θ₀}`; no uniqueness of `μ` is assumed. Local finiteness of `G` is
not needed: the arguments condition on the exterior of finitely many coding sites, and where a
neighbourhood is enumerated (the sites of `C₁` below) its finiteness is part of the hypothesis.
A coding set is an independent set of `G` (`SimpleGraph.IsIndepSet`), as in
MarkovRandomFieldsAndAutoModels 5.1.

### 5.1 Contrasts and the infinite-volume coding lemma

- `pseudoLogLik Φ ρ D θ ω`: the log-pseudolikelihood `∑_{i ∈ D} log π_i(ω_i | ω_{∂i}; θ)` over the
  window `D`, with `π_i` the single-site density of 1.3 (Gaetan–Guyon, §5.4.2, p. 191; van
  Lieshout, p. 64).
- `codingLogLik Φ ρ C D θ ω`: the same sum over the coding sites `C ∩ D` (Besag, §6.1, p. 211;
  Gaetan–Guyon, §5.4.3, p. 198).
- `codingInformation Φ ρ C D θ ω`: the conditional information, the sum over `C ∩ D` of the
  covariance matrices (`TauCeti.covMatrix`) of the scores `∇_θ log π_i(y | ω_{∂i}; θ)` under the
  single-site laws (Gaetan–Guyon, p. 199, summed; see the Checks of 5.4).
- **Coding lemma** (`gibbsKernelWith_eq_map_pi_of_isIndepSet`): for a nearest-neighbour
  admissible potential and a finite independent set `Λ`, the Gibbs distribution in `Λ` is the
  product of the single-site laws: given the exterior, the spins in `Λ` are independent with
  their single-site laws (Besag, §6.1, p. 211; Gaetan–Guyon, p. 194).

*Proof route.* `H_Λ(ζ ω_{Λᶜ}) = ∑_{i ∈ Λ} H_{{i}}(ζ_i ω_{−i}) + (terms free of ζ)`, because a
clique meets an independent set in at most one site; the Boltzmann weight factorises and so does
the partition function. This is the finite-volume coding identity of MarkovRandomFieldsAndAutoModels
5.1 applied to the density of `γ_Λ(·|ω)` with respect to `ρ^Λ`.

*Needs:* 1.1, 1.3; MarkovRandomFieldsAndAutoModels 5.1; Mathlib `MeasureTheory.Measure.pi`.

### 5.2 Limit theorems on a coding set

- **Conditional weak law** (`tendstoInMeasure_codingAverage`): for bounded measurable functions
  `h_i` of the spin at `i` and its neighbours, centred under the single-site laws, the averages
  over `C ∩ D_n` tend to `0` in probability under every Gibbs measure, as soon as
  `#(C ∩ D_n) → ∞`.
- **Frequencies of neighbourhood configurations** (`tendsto_measure_codingFrequency_le`): let the
  sites of `C₁` have pairwise disjoint neighbourhoods, each enumerated by `Fin m`, and let the
  Gibbs distribution of each neighbourhood have density at least `c` with respect to `ρ^m`. Then
  for every measurable `A` and `ε > 0` the frequency over `C₁ ∩ D_n` of neighbourhood
  configurations in `A` is at least `c ρ^m(A) − ε` with probability tending to one. This adapts
  Gaetan–Guyon, Lemma 5.1, p. 194, which states `liminf ≥ (c/2) ρ^m(A)` almost surely.
- **Uniform Lindeberg–Feller** (target in prose): for independent random vectors bounded by `M`,
  centred, with covariance sum `V_n ≥ δ N_n I`, `N_n → ∞`, the normalised sums `V_n^{−1/2} S_n`
  converge to `N(0, I_p)` uniformly over all such arrays; it follows from
  MathematicalStatisticsAsymptotic 1.2 by contradiction along a subsequence, with Lévy's
  continuity theorem.
- **Conditional central limit theorem** (`tendstoInDistribution_codingSum`): for bounded
  measurable vector functions `Y_i` of the spin at `i` and its neighbours, centred under the
  single-site laws, whose conditional covariance sums `V_n` eventually exceed
  `δ #(C ∩ D_n) I` almost surely for some real `δ > 0`,
  `(R_nᵀ)⁻¹ ∑_{i ∈ C ∩ D_n} Y_i → N(0, I_p)` in law under every Gibbs measure, for any
  measurable choice `R_n = sq(V_n)` with `R_nᵀ R_n = V_n`.

*Proof route.* Weak law: condition on the exterior of the finite coding set `C ∩ D_n`; by the
coding lemma and `IsGibbsFamily`, the `h_i` are then independent, centred and bounded by `M`, so
Chebyshev gives a bound `M² / (ε² #(C ∩ D_n))` that is uniform in the boundary condition and
survives integration. Frequencies: enumerate `C₁ ∩ D_n` and let `F_k` be generated by the
neighbourhoods of the earlier sites; by disjointness `F_k` lies in the exterior of the `k`-th
neighbourhood, so `E[1(x_{∂i_k} ∈ A) | F_{k−1}] ≥ c ρ^m(A)`, and the martingale differences have
mean square at most `1/N`. Gaetan–Guyon's proof asserts conditional independence of the
indicators given `x_{∂C₁}`, which conditions on the very variables in question; the martingale
version avoids this and gives the constant `c` in probability. Central limit theorem: given the
exterior of `C ∩ D_n`, `V_n` is fixed and the summands are independent, so the uniform
Lindeberg–Feller target gives conditional characteristic functions converging to that of
`N(0, I_p)` uniformly in the boundary; dominated convergence integrates.

*Needs:* 5.1; MathematicalStatisticsAsymptotic 1.1 (convergence in probability) and 1.2
(the multivariate Lindeberg–Feller theorem); Mathlib `MeasureTheory.charFun`,
`MeasureTheory.TendstoInMeasure`, `MeasureTheory.TendstoInDistribution`,
`ProbabilityTheory.multivariateGaussian`.

### 5.3 Consistency

- **Minimum contrast estimators** (`tendstoInMeasure_of_isMinContrast`): on a compact parameter
  set, let the contrast process `U_n` separate every `α` from `θ₀` asymptotically by a
  continuous contrast function `K ≥ 0` with unique zero `θ₀` (Gaetan–Guyon's subergodicity
  condition (C.1), p. 264), and let its modulus of continuity be small with probability tending
  to one. Then every sequence of minimizers tends to `θ₀` in probability (Gaetan–Guyon,
  Theorem C.1, p. 269, and Corollary C.1, p. 270). Gaetan–Guyon also ask the contrasts
  `α ↦ U_n(α)` to be continuous; given minimizers, the proof below does not use it.
- **The coding estimator** (`tendstoInMeasure_codingEstimator`): under Gaetan–Guyon's
  conditions (C1)–(C3), pp. 193–194, written out in the Lean statement (a coding set `C` with a
  positive density in the windows and a part `C₁` of pairwise disjoint neighbourhoods with a
  positive density in `C`; single-site densities bounded above and below and uniformly
  continuous in the parameter; neighbourhood densities bounded below; a minorant of the
  conditional Kullback–Leibler divergence whose integral is continuous with unique zero `θ₀`),
  every maximizer of the coding log-likelihood is consistent (Gaetan–Guyon, Theorem 5.4, p. 194,
  coding part of the proof, pp. 194–195).
- **The maximum pseudolikelihood estimator** (`tendstoInMeasure_pseudoLikelihoodEstimator`):
  with `C` a colour class of a finite proper colouring of `G` (`SimpleGraph.Coloring`) and the
  density bounds at every site, every maximizer of the pseudolikelihood is consistent
  (Gaetan–Guyon, Theorem 5.4, p. 194).

*Proof route.* Theorem C.1: cover `Θ ∖ B(θ₀, r)` by finitely many balls of radius `1/k`; at their
centres `U_n(α_j) − U_n(θ₀) ≥ K(α_j) − ε` with high probability, the modulus extends the bound to
the balls, and with `ε` and `η_k` below a third of `min K` on `Θ ∖ B(θ₀, r)` no minimizer lies
outside `B(θ₀, r)`. Coding estimator: `U_n(α) = −codingLogLik / #(C ∩ D_n)` and
`U_n(α) − U_n(θ₀) = A_n + B_n`, with `A_n` the centred average of the log-ratios, which tends to
`0` by the conditional weak law (bounded by the density bounds), and `B_n` the average of the
conditional Kullback–Leibler divergences, at least the `C₁`-share times
`∫ m(α, z) F_n(dz)`, which the frequency lemma bounds below by `c ∫ m(α, z) ρ^m(dz) − ε` after
approximating `m(α, ·)` from below by simple functions. The modulus condition follows from the
uniform continuity of the densities and the lower bound `c`. Pseudolikelihood: the
log-pseudolikelihood is the sum of the coding log-likelihoods of the colour classes; the class
`k₀` carries the lower bound and the others contribute nonnegative divergences and averages that
tend to `0`. Gaetan–Guyon's Theorem 5.4 is stated for the conditional pseudolikelihood; the
single-site factor `π_i` of the Lean statement is identified with Gaetan–Guyon's `π_i(x_i | x_{∂i})`
through 1.3, and their `m_i(θ, α; x_{∂i})` is `klDiv` of the single-site laws.

*Needs:* 5.1, 5.2; MathematicalStatisticsAsymptotic 1.1; Mathlib `InformationTheory.klDiv`,
`IsCompact.elim_finite_subcover`, `SimpleGraph.Coloring`.

### 5.4 Asymptotic normality and the coding test

- **Normality of the coding estimator** (`tendstoInDistribution_codingEstimator`): under (N1)
  (three bounded derivatives of the single-site densities in the parameter near `θ₀`, and a
  bounded inverse density) and (N2) (almost surely, the conditional information eventually
  exceeds `#(C ∩ D_n) I₀` for a positive definite `I₀`), a consistent sequence of measurable coding
  estimators satisfies `R_n (θ̂_n − θ₀) → N(0, I_p)` in law, where `R_n = sq(I_n^C(θ₀))` is any
  measurable square root, `R_nᵀ R_n = I_n^C(θ₀)` (Gaetan–Guyon, Theorem 5.6(1), p. 199, with
  (N1)–(N2), p. 199, and the summed information).
- **The coding likelihood-ratio test** (`tendstoInDistribution_codingLikelihoodRatio`): for a
  `C²` sub-model `θ = r(φ)` of dimension `q` with injective derivative at `φ₀` (so `q ≤ p`), under
  (N1) and (N2), with single-site densities continuous in `θ` on `Θ` (the continuity in (C2),
  p. 194, which Theorem 5.6 assumes), and with consistent coding estimators in both models,
  `2 (l_n^C(θ̂_n) − l_n^C(r(φ̂_n))) → χ²_{p−q}` in law (Gaetan–Guyon, Theorem 5.6(2), p. 199;
  Besag, §6.1, pp. 211–212, proposes coding likelihood-ratio tests without a limit law). The
  continuity makes `(θ, ω) ↦ l_n^C(θ)` jointly measurable on `Θ`, so the statistic is
  measurable; (N1) controls the densities only near `θ₀`, and the estimators can leave that
  neighbourhood with positive probability at any given `n`.
- Target in prose: under (C1)–(C3) and (N1)–(N2) together, the coding estimator is consistent by
  5.3 and asymptotically normal by the first headline, which is the full statement of
  Gaetan–Guyon's Theorem 5.6.

*Proof route.* The score `∇ l_n^C(θ₀)` is a sum over `C ∩ D_n` of bounded functions of the spin
and its neighbours, centred under the single-site laws (differentiation under the integral by
(N1)), with conditional covariance sum `I_n^C(θ₀)`; 5.2 gives `(R_nᵀ)⁻¹ ∇ l_n^C(θ₀) → N(0, I_p)`.
A Taylor expansion at `θ₀` on the event that `θ̂_n` is interior, which has probability tending to
one by consistency, gives `θ̂_n − θ₀ = J_n⁻¹ ∇ l_n^C(θ₀)` with `J_n` the observed information at
an intermediate point; the conditional weak law and (N1) give
`J_n − I_n^C(θ₀) = o(#(C ∩ D_n))`, and (N2) controls `I_n^C(θ₀)⁻¹`. Then
`R_n (θ̂_n − θ₀) = (R_nᵀ)⁻¹ ∇ l_n^C(θ₀) + o_P(1)`, since `R_n I_n^{C}(θ₀)⁻¹ = (R_nᵀ)⁻¹`. The
test: the second-order expansion of `l_n^C` around `θ̂_n` and `r(φ̂_n)` writes the statistic as a
quadratic form `Zᵀ (I − Π_n) Z + o_P(1)` in the normalised score `Z = (R_nᵀ)⁻¹ ∇ l_n^C(θ₀)`,
with `Π_n` the orthogonal projection onto `R_n Dr(φ₀)(ℝ^q)`, of rank `q`. `Π_n` is a function of
`I_n^C(θ₀)` and so is random; choose measurably an orthogonal `O_n`, also a function of
`I_n^C(θ₀)`, with `O_n Π_n O_nᵀ` the projection onto the first `q` coordinates. Then `O_n R_n` is
again a measurable square root of `I_n^C(θ₀)`, so the central limit theorem of 5.2 gives
`O_n Z → N(0, I_p)`, and the statistic is the squared norm of the last `p − q` coordinates of
`O_n Z` up to `o_P(1)`; its limit is `χ²_{p−q}` by continuous mapping and the Gaussian quadratic
forms of MathematicalStatisticsAsymptotic 1.3. No matrix square root is needed in the statement
because `sq` is a hypothesis.

*Needs:* 5.2, 5.3; MathematicalStatisticsAsymptotic 1.1–1.3 (1.3 for the quadratic form); Tau
Ceti
`TauCeti.Probability.chiSquaredMeasure`, `TauCeti.covMatrix`; Mathlib `iteratedFDeriv`,
`Matrix.PosDef`.

**Checks.**

- Gaetan–Guyon's identifiability function for the Ising model is the Kullback–Leibler divergence
  of single-site laws: for single-site Ising laws with natural parameters `a` and `b`,
  `klDiv` equals Gaetan–Guyon's `m(a, b)`, `0.308824` at `(0.3, −0.5)`, `0.511641` at
  `(2, 0.1)`, and `0` at `a = b`.
- `codingInformation` on the Ising chain with `θ = (h, J)` and spins `±1`: at a coding site whose
  two neighbours sum to `s`, the single-site law gives the spin `+1` mass `e^a / (2 cosh a)` with
  `a = h + J s`, the score is `(x_i − tanh a) (1, s)`, and its covariance is
  `(1 − tanh² a) [[1, s], [s, s²]]`. At `(h, J) = (0.3, 0.4)` and `s = 2` this is
  `0.359201 · [[1, 2], [2, 4]]`.
- In this model every single-site information has rank one: at `s = 0` it is
  `diag(0.915137, 0)`. So (N2) is a condition on the mixture of neighbour
  configurations over the coding sites, not on any one site.
- Negative control for the summed information: with `N` coding sites, the average of the
  single-site informations, which Gaetan–Guyon's definition of `I_n^C` on p. 199 reads, is
  `I_n^C(θ₀) / N`; its square root is `R_n / √N`, and normalising by it gives covariance
  `I_p / N → 0` in place of `I_p`, so the limit would be the point mass at `0`, not `N(0, I_p)`.
- `pseudoLogLik` and `codingLogLik`: for `E = Bool` with counting measure and the zero potential,
  every single-site density is `1/2`, so `pseudoLogLik` over a window `D` is `−#D · log 2`, the
  log-likelihood of the uniform product law.
- Negative control for `codingLogLik`: in the same model, over `D = {0, 1, 2, 3}` with the even
  sites of `ℤ` as coding set, it is `−2 log 2`, not the `−4 log 2` of `pseudoLogLik`.
- Degenerate sub-model for the coding test: with `q = p`, `r` the identity and the same
  parameter set in both models, the two maxima of `codingLogLik` are equal, the statistic is
  `0`, and `χ²_0` is the point mass at `0`.
- Negative control for the modulus condition of Theorem C.1: on `Θ = [0, 1]` with `θ₀ = 0`,
  `U_n(α) = α − 2·1(|α − a_n| ≤ 1/n)` with `a_n = 1/2 + 2/n` satisfies the separation condition
  with `K(α) = α` at every fixed `α` (the indicator vanishes for `n` large, also at `α = 1/2`),
  but its unique minimizer `a_n − 1/n = 1/2 + 1/n` tends to `1/2`, not to `0`.

## Downstream consumers

No roadmap on main and no open roadmap consumes this one. Gibbs point processes, finite
(FiniteGibbsPointProcesses) or in infinite volume, are built without it.
MarkovRandomFieldsAndAutoModels lists the infinite-graph asymptotics of its coding and
pseudolikelihood estimators under its *Beyond* section; Layer 5 supplies them, with its
auto-models (MarkovRandomFieldsAndAutoModels Layer 3) as examples of nearest-neighbour families.

## Scope and ownership

Completion means:

1. Admissible potentials, their Gibbs distributions and specifications for a general a priori
   measure, agreement with the finite-spin kernel, quasilocality and its agreement with
   continuity, and the single-site laws with their nearest-neighbour locality (Layer 1).
2. The topology of local convergence and its agreement with the weak topology for countable
   spins; local limits are Gibbs; existence and compactness, relative compactness and the closed
   graph (Layer 2).
3. Dobrushin's theorem for general spins with existence on standard Borel spaces; the
   oscillation bound, Georgii's criterion and the high-temperature corollary (Layer 3).
4. The stationary chain of a positive stochastic matrix and the correspondence between positive
   homogeneous Markov specifications and such matrices, with its Gibbsian form (Layer 4).
5. The infinite-volume coding lemma, the conditional weak law, the frequency lemma and the
   conditional central limit theorem on coding sets; consistency of minimum contrast, coding and
   maximum pseudolikelihood estimators; normality of the coding estimator and the coding
   likelihood-ratio test (Layer 5).

Ownership:

- Owned here: every definition and theorem with a Lean name in this README that is not listed as
  a local copy in `Suggested.lean`.
- From GibbsMeasuresAndTheIsingModel (used, not restated): `Potential`, `Potential.hamiltonian`,
  `Potential.supNorm`, `Potential.osc`, `Potential.IsAbsSummable`, `Potential.smul`, `juxt`,
  `partitionFunction`, `gibbsKernel`, `IsGibbsFamily`, `dobrushinCoeff`, `FullShift`,
  `cylinderSets`, `IsExhaustion`; the finite-spin existence, extremal decomposition and
  Dobrushin theorems; the one-dimensional uniqueness theorems of its 3.2; and the Ising model with
  Peierls' argument (its Layers 4–5). The finite-spin theorems are not restated here; Layer 1's
  agreement theorem connects them to the general-spin statements.
- From DimerModelsAndLozengeTilings Layer 4: `Subshift`, `Specification`, `Specification.IsGibbs`,
  `Specification.IsQuasilocal`, the tail σ-algebra and the convexity and face property of the
  Gibbs set.
- From ClassicalErgodicTheory 0.3: the two-sided stationary Markov shift, whose finite-state case
  is the existence half of 4.1; the uniqueness half and the correspondence of 4.2–4.3 are owned
  here.
- From MarkovRandomFieldsAndAutoModels: full conditionals and Markov random fields on finite sets
  of sites (its 1.2), the canonical potential (its 2.1), auto-models (its Layer 3) and the
  finite-volume coding identity and pseudolikelihood (its 5.1). This roadmap does not redefine
  the finite-volume pseudolikelihood; `pseudoLogLik` is its logarithm for the single-site laws of
  a Gibbsian specification.
- Not here, owned by ConstructiveFieldTheoryPhi4: real-valued lattice fields with a single-site
  probability measure on `ℝ` and pair couplings `J_{xy} φ_x φ_y` on a finite set, their
  admissibility (integrability of `exp(cφ²)` for every `c`), partition function and finite-volume
  Gibbs measure, the φ⁴ and Ising single-site measures, correlation inequalities and the
  infinite-volume state as a monotone limit of free-boundary measures. Its admissibility and
  partition function are a different notion and object from `Potential.IsAdmissible` and
  `partitionFunctionWith` here, which are Georgii's for a general potential and boundary
  condition. With `E = ℝ`, its single-site measure as `ρ` and its pair potential on a finite
  site set `V`, its finite-volume measure on `V` is the Gibbs distribution of 1.1 in `Λ = V`.
  This roadmap neither restates nor consumes its results.
- Not here: the extremal decomposition and tail triviality for general spins, the variational
  principle, and the items listed under *Beyond this roadmap*.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure.pi`, `MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.map`,
  `MeasureTheory.Measure.bind`, `MeasureTheory.Measure.count`, `MeasureTheory.measurableCylinders`,
  `MeasureTheory.cylinderEvents`, `StandardBorelSpace`, `MeasureTheory.ProbabilityMeasure` with its
  weak topology, `TopologicalSpace.induced`.
- `ProbabilityTheory.Kernel`, `ProbabilityTheory.IsMarkovKernel`,
  `ProbabilityTheory.Kernel.IsProper`.
- `MeasureTheory.TendstoInMeasure`, `MeasureTheory.TendstoInDistribution` (with
  `IsProbabilityMeasure` instances on both sides), `ProbabilityTheory.multivariateGaussian`,
  `MeasureTheory.charFun`, `InformationTheory.klDiv`.
- `SimpleGraph.IsClique`, `SimpleGraph.IsIndepSet`, `SimpleGraph.neighborSet`,
  `SimpleGraph.Coloring`.
- `Matrix.PosDef`, `Matrix.PosSemidef`, `Matrix.mulVec`, `Matrix.vecMul`, `gradient`,
  `iteratedFDeriv`, `ContDiff`, `ContDiffOn`.

### From Tau Ceti

- `Matrix.exists_mulVec_eq_smul_of_pos` and `Matrix.exists_eq_smul_of_mulVec_eq_smul`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`): a positive matrix has a
  positive eigenvector, unique up to scaling.
- `TauCeti.Measure.exists_isProjectiveLimit_of_countable`
  (`TauCeti/MeasureTheory/Measure/ProjectiveLimit/Countable.lean`): a projective family of
  probability measures on a countable product of standard Borel spaces has a projective limit
  (the construction of ClassicalErgodicTheory 0.3, item 3).
- `TauCeti.Probability.markovChainLaw` and
  `TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton`
  (`TauCeti/Probability/Process/MarkovChain.lean`): the law on `ℕ → S` of the Markov chain with a
  given initial law and kernel, and the product form of its prefix laws.
- `TauCeti.covMatrix` (`TauCeti/Probability/Moments/Covariance/Basic.lean`): the covariance matrix of a
  measure on `EuclideanSpace ℝ ι`.
- `TauCeti.Probability.chiSquaredMeasure` and
  `TauCeti.Probability.isProbabilityMeasure_chiSquaredMeasure`
  (`TauCeti/Probability/Distributions/ChiSquared/Basic.lean`).

### From GibbsMeasuresAndTheIsingModel

- 2.2: `Potential` and its operations, `juxt`, `partitionFunction`, `gibbsKernel`,
  `IsGibbsFamily` (used for every spin space; its definition does not use finiteness), and the
  Gibbsian specification of an absolutely summable finite-spin potential.
- Conventions: `Subshift.univ`, `FullShift`, `toFullShift`; 1.3: `cylinderSets`, `IsExhaustion`.
- 3.1: `dobrushinCoeff`, defined for every spin space, `Potential.osc` and `Potential.smul`.
- 3.2: uniqueness for bounded finite-range potentials on `ℤ`, used in 4.2.
- 5.2: non-uniqueness for the two-dimensional Ising model at large `β`, in a Check of 2.2.

### From DimerModelsAndLozengeTilings

- 4.4–4.5: `Subshift`, `Subshift.exterior`, `Specification`, `Specification.IsGibbs`,
  `Specification.IsQuasilocal`, and the convexity of the Gibbs set.

### From MathematicalStatisticsAsymptotic

- 1.1: convergence in probability and Slutsky's lemma, for the remainders of 5.4.
- 1.2: the multivariate Lindeberg–Feller theorem, under the uniform Lindeberg target of 5.2.
- 1.3: the chi-squared law of a Gaussian quadratic form with a pseudo-inverse, for the coding
  test.
- Its consistency and normality theorems for M-estimators (its 4.3, 5.1, 5.2, 5.5) are for
  i.i.d. samples or for criteria converging uniformly to a deterministic limit, and are not used:
  the coding contrasts of 5.3 need not converge, and Theorem C.1 asks only the one-sided
  separation (C.1).

### From MarkovChainsAndRenewal

- 3.2: the unique invariant probability of an irreducible chain on a finite state space, an
  alternative source of the stationary vector of 4.1.

### From MathematicalStatisticsFoundations

- 8.1: the chi-squared law of `k` degrees of freedom is a probability measure, as a local
  instance copied in `Suggested.lean`.

### From ClassicalErgodicTheory

- 0.3, item 3: the two-sided stationary Markov shift on `ℤ → S` of a Markov kernel on a
  countable `S` with an invariant probability, whose finite-dimensional laws are the stationary
  laws of the one-sided chain; with `S = E` finite it is the existence half of 4.1.

### From MarkovRandomFieldsAndAutoModels

- 1.2: the Markov property of full conditionals, which 1.3 matches for the finite-volume laws.
- 2.1: the canonical potential, through which a positive Markov random field on a finite window
  is the Gibbs distribution of a nearest-neighbour potential.
- 5.1: coding sets, the coding identity in finite volume, and the pseudolikelihood.
- Layer 3: auto-models, as examples for Layer 5.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Onsager's solution**: `β_c(2) = ½ log(1 + √2)` for the two-dimensional Ising model and the
  exact spontaneous magnetization, with the transfer-matrix or combinatorial proof.
- **Sharpness of the constant 2** in Georgii's criterion: Georgii's remark on p. 144 shows it
  through the Ising model on a tree, using the phase transition of his Chapter 16, (16.27).
- **Normality of the maximum pseudolikelihood estimator**: under ergodicity and mixing, the
  sandwich covariance of Comets–Janzura (Gaetan–Guyon, Theorem 5.5, p. 196), which needs a
  central limit theorem for mixing random fields.
- **Central limit theorems for mixing random fields** and the Monte Carlo estimation of the
  information matrix (Gaetan–Guyon, Appendix B, and comment 1 after Theorem 5.6, p. 199).
- **One dimension with infinite state space** and non-nearest-neighbour chains: the Markov-chain
  description of one-dimensional Gibbs measures beyond finite `E` and range `1`.
- **Existence without summability**, through Dobrushin's existence theorem with a compactness
  condition on the single-site kernels (Gaetan–Guyon, p. 56).
- **Extremal decomposition and tail triviality for general spins**, the general-spin form of
  GibbsMeasuresAndTheIsingModel Layer 1.

## Prior formalization

[lean-MSSS](https://github.com/bjbraams/lean-MSSS) (Apache-2.0, commit 6826ba2), by the author
of this roadmap, proves without `sorry`, for potentials given as families of functions on
`S → E` and a finite a priori measure, the following targets or variants of them:

- 2.2: MSSS.gibbsSet_nonempty_convex_compact (`MSSS/Lattice/Gibbs/Existence.lean`): for a
  standard Borel spin space, a finite nonzero a priori measure and an absolutely summable
  potential, the Gibbs kernels form a specification and the Gibbs set is nonempty, convex and
  ultrafilter-compact for local convergence.
- 3.1–3.2: MSSS.gibbsSet_subsingleton_of_dobrushin, MSSS.existsUnique_gibbs_of_dobrushin and
  MSSS.gibbsSet_subsingleton_of_oscillation (`MSSS/Lattice/Gibbs/Dobrushin.lean`); the last
  assumes absolute summability and a finite a priori measure, where 3.2 assumes admissibility.
- 4.2: MSSS.transition_injective (`MSSS/Lattice/Gibbs.lean`): distinct positive stochastic
  matrices have distinct determining functions.
- 5.1: the finite-volume coding identity MSSS.setConditional_codingSet
  (`MSSS/Lattice/MarkovField.lean`), which MarkovRandomFieldsAndAutoModels 5.1 states.

The one-dimensional existence and uniqueness and its converse are stated in
`MSSS/Lattice/Gibbs.lean` with `sorry`. The asymptotics of Layer 5, the topology results of 2.1
and the agreement theorems of Layer 1 are not in lean-MSSS. lean-MSSS states its theorems on
`S → E` without the subshift carriers. The map is not prescriptive.

[GibbsMeasure](https://github.com/or4nge19/GibbsMeasure) by M. Cipollina (Apache-2.0, commit
5700da9, pinned to Lean 4.34.1 and its own Mathlib revision), which GibbsMeasuresAndTheIsingModel
cites for the finite-spin theory, formalizes Georgii's book on `S → E` for a general measurable
spin space `E`, with its own specifications and an a priori measure. No file under its
`GibbsMeasure/` directory contains `sorry` or an axiom. It proves the following targets of
Layers 1–4, or variants of them, mostly for countable `S`; the Georgii numbers are those of its
docstrings.

- 1.1: the Gibbsian specification of an admissible potential over a σ-finite nonzero a priori
  measure (gibbsSpecificationOfSigmaFiniteAdmissible, Georgii (2.9); admissibility is
  IsSigmaFiniteLambdaAdmissible in `GibbsMeasure/Specification.lean`), and admissibility of an
  absolutely summable potential for every finite nonzero a priori measure
  (isSigmaFiniteLambdaAdmissible_boltzmannFactor), both in
  `GibbsMeasure/Potential/FiniteReference.lean`.
- 1.2: quasilocal functions in the `ε`–`Δ` form used here (IsQuasilocalFun,
  `GibbsMeasure/Specification/QuasilocalAlgebra.lean`, Georgii (2.22)), and the quasilocality of
  the Gibbsian specification of an admissible potential with quasilocal Hamiltonians
  (isQuasilocal_gibbsSpecificationOfSigmaFiniteAdmissible, Georgii (2.24)(b)). Its quasilocality
  of a specification is Georgii's (2.23), on all quasilocal functions.
- 1.3: nearest-neighbour potentials (IsNearestNeighbour,
  `GibbsMeasure/Potential/NearestNeighbour.lean`, Georgii (2.17)).
- 2.1: the topology of local convergence (WithLocalConvergence,
  `GibbsMeasure/Topology/LocalConvergence.lean`, Georgii (4.2)) and its Hausdorff property
  (Georgii (4.3)(1)), and for countable sites and finite `E` its metrizability and compactness
  (`GibbsMeasure/Topology/Metrizable.lean`, Georgii (4.3)(3) and (4.11)(2)). Its agreement with
  the weak topology is not proved there.
- 2.2: local limits of a quasilocal specification are Gibbs (limitGibbs_subset_GP,
  `GibbsMeasure/Specification/LocalLimits.lean`, Georgii (4.17)); for an absolutely summable
  potential over an a priori probability measure on a standard Borel space, nonemptiness and
  compactness of the Gibbs set (GP_gibbsSpecification_nonempty,
  isCompact_setOf_mem_GP_gibbsSpecification) and relative compactness of the Gibbs sets of a
  bounded family (isCompact_closure_iUnion_setOf_mem_GP), in
  `GibbsMeasure/Potential/Existence.lean`, Georgii (4.23)(a)–(b); and the closed graph
  (BSpace.isClosed_graph_GP, `GibbsMeasure/Potential/Space.lean`, Georgii (4.23)(c)). Versions
  for a finite nonzero a priori measure are in `GibbsMeasure/Potential/FiniteReference.lean`.
- 3.1: Dobrushin's interdependence coefficient with the half total variation (interdep,
  `GibbsMeasure/Specification/Dobrushin.lean`, Georgii (8.5)), and existence and uniqueness
  under Dobrushin's condition on a nonempty standard Borel space
  (existsUnique_mem_GP_of_isDobrushin_of_standardBorel,
  `GibbsMeasure/Specification/DobrushinUniqueness.lean`, Georgii (8.7)); the comparison theorem
  (comparison, Georgii (8.20)) in the same file; and the construction of (8.23)
  (exists_mem_GP_forall_tendsto_of_isDobrushin,
  `GibbsMeasure/Specification/DobrushinComparison.lean`).
- 3.2: the oscillation bound and Georgii's criterion over a σ-finite a priori measure for an
  admissible potential, at inverse temperature `β`
  (interdep_gibbsSpecificationOfSigmaFiniteAdmissible_le,
  isDobrushin_gibbsSpecificationOfSigmaFiniteAdmissible,
  `GibbsMeasure/Specification/Dobrushin.lean`, Georgii (8.8)).
- Layer 4, for finite `E`, in `GibbsMeasure/Model/MarkovChain.lean`: positive homogeneous Markov
  specifications (IsPositiveHomogeneousMarkov, Georgii (3.1)), the matrix of (3.7) through the
  Perron root and vector (matrixOfDetFun), Theorem (3.5) as one statement (georgii_3_5) and
  Corollary (3.9) (isPositiveHomogeneousMarkov_iff_exists_homogeneousNNSpecification).

GibbsMeasure has nothing on coding sets, pseudolikelihood or estimation, so Layer 5 is not
there. Its configurations are functions `S → E` rather than points of the full shift, its
potentials carry an inverse temperature, and several of its Layer 2 statements take an a priori
probability measure where this roadmap takes a finite one; the targets here are stated for
their own objects, and the citations let an implementer reuse or adapt that work.

## References

- H.-O. Georgii, *Gibbs Measures and Phase Transitions*, 2nd ed., de Gruyter Studies in
  Mathematics 9, de Gruyter, 2011.
- C. Gaetan and X. Guyon, *Spatial Statistics and Modeling*, Springer Series in Statistics,
  Springer, 2010.
- J. Besag, Spatial interaction and the statistical analysis of lattice systems, *Journal of the
  Royal Statistical Society, Series B* 36 (1974), 192–236.
- M. N. M. van Lieshout, *Theory of Spatial Statistics: A Concise Introduction*, CRC Press, 2019.
