# Roadmap: the general theory of processes

**Summary.** The general theory of processes, in the sense of Dellacherie and Meyer, studies a
filtered probability space through random times and through σ-algebras on time × Ω. This roadmap
develops it on a general time set: a conditionally complete linear order with a least element,
whose order topology is Polish. One statement then covers discrete time ℕ, continuous time
[0, ∞), compact intervals and finite sets. On ℕ the theorems reduce to classical discrete-time
facts, such as the Doob decomposition and the discrete compensator `Σ E[ΔA_k | 𝓕_{k−1}]`, which
serve as checks. Paths are càdlàg. A left limit is the value at the predecessor whenever a time
has one, and continuity is stated as the absence of jumps, which makes the same definitions
correct on discrete and on continuous time.

The roadmap builds stochastic intervals, the optional and predictable σ-algebras, and simple
processes with their elementary integral. It then builds predictable times, announcing sequences
and accessible and totally inaccessible times, followed by martingales and quasimartingales with
their càdlàg modifications, localization, local martingales and processes of class D. It ends
with increasing processes and processes of finite variation, their Stieltjes integrals,
predictable and optional projections, and compensators. Its headline theorems:

- *Section theorems.* Let A be an optional set and ε > 0. There is a stopping time whose graph
  lies in A and which is finite on all of the projection of A except a set of probability at
  most ε. The same holds for predictable sets and predictable times. Hence two optional
  (predictable) processes that agree at every stopping (predictable) time are indistinguishable.
  This holds for every filtration and every finite measure.
- *Predictable times.* A random time τ is predictable when the interval [[τ, ∞[[ is a predictable
  set. Under the usual conditions and for a finite measure, a stopping time is predictable exactly
  when it is announced by a sequence of stopping times; on ℕ, the times `min(τ − 1, n)` announce τ.
  Every stopping time splits into an accessible and a totally inaccessible part. Under the usual
  conditions, the jump set of a càdlàg adapted process is the disjoint union of the graphs of
  countably many stopping times, each accessible or totally inaccessible; it is covered by the
  disjoint graphs of countably many predictable and totally inaccessible times, and for a
  predictable process it is the disjoint union of the graphs of countably many predictable times.
- *Doob–Meyer decomposition.* Assume the usual conditions and a finite measure. A càdlàg real
  submartingale of class DL is the sum of a càdlàg martingale and a predictable càdlàg
  nondecreasing process that vanishes at the initial time. A càdlàg local submartingale is
  likewise the sum of a local martingale and such a process. Both decompositions are unique up to
  indistinguishability.
- *Projections and martingales at predictable times.* Assume the usual conditions and a finite
  measure. Bounded measurable real processes have predictable and optional projections, unique up
  to indistinguishability. For a càdlàg martingale M and a time t, the predictable projection of
  `M 1_{[0, t]}` is `M₋ 1_{[0, t]}`, where `M₋` is the left-limit process. The jump of a càdlàg
  martingale at a predictable time τ has conditional mean 0 given `𝓕_{τ−}` when τ is bounded or the
  supremum of the martingale is integrable, and a predictable càdlàg martingale has no jumps.
- *Compensators.* Assume the usual conditions and a finite measure. Let A be an adapted process of
  locally integrable variation with values in a Banach space with the Radon–Nikodym property. It
  has a predictable compensator A^p of locally integrable variation such that A^p vanishes at the
  initial time and A − A^p is a local martingale; A^p is unique up to indistinguishability. For
  real increasing A, the compensator is the dual predictable projection, characterized by
  E∫H dA = E∫H dA^p for all nonnegative predictable H. The jump of A^p at a predictable time τ is
  `E[ΔA_τ | 𝓕_{τ−}]` when `ΔA_τ` is integrable, and A^p does not jump at totally inaccessible times.
- *Local martingales.* Assume the usual conditions and a finite measure. For every ε > 0, a càdlàg
  adapted local martingale with values in a Banach space with the Radon–Nikodym property is N + A,
  where N is a locally square-integrable martingale with jumps at most ε and A is a local
  martingale of finite variation.

**Existing Lean code.** Almost all of this roadmap is already formalized in the Lean project
[brownian-motion](https://github.com/RemyDegenne/brownian-motion) (Apache 2.0), with the
conventions and definitions specified here. **Take code from it.** Code from the files written by
Rémy Degenne alone may be copied and adapted without asking. Credit it in a `## Provenance`
section of the module docstring. The section
[Implementation provenance: brownian-motion](#implementation-provenance-brownian-motion) lists the
files for every section, says which may be copied, and gives the attribution to use.

Mathlib supplies filtrations, stopping times, the predictable σ-algebra, local properties and
càdlàg functions. Tau Ceti supplies the début theorem, the optional σ-algebra, Doob's
inequalities, class D and the discrete Doob decomposition; Layer 0 and the sections that build the
corresponding general tools restate at the general index the Tau Ceti material proved only for
time [0, ∞) or a densely ordered time set.
[BochnerSpaces](../BochnerSpaces/README.md) supplies the Radon–Nikodym property, and
[BanachValuedMartingales](../BanachValuedMartingales/README.md) the convergence of Banach-valued
martingales in discrete time. This roadmap feeds
[SemimartingaleIntegration](../SemimartingaleIntegration/README.md), which builds the stochastic
integral against semimartingales and Itô's formula on the same time sets. It also feeds
[StochasticCalculus](../StochasticCalculus/README.md), whose general sections are the time-[0, ∞)
case of this roadmap, and [PointProcessLikelihood](../PointProcessLikelihood/README.md), whose
compensators of counting processes are dual predictable projections.

Layer 0 fixes the time sets: countable dense sets and finite meshes, left limits and jumps with
the predecessor convention, and Stieltjes measures with atoms at the gaps of the order. It also
restates foundational Tau Ceti material at the general index. Layer 1 treats random times and
σ-algebras on time × Ω: stochastic intervals, the predictable and optional σ-algebras, the strict
past `𝓕_{τ−}`, predictable times and announcing sequences, analytic sets and capacities, the section
theorems, accessible and totally inaccessible times, the exhaustion of jumps, and simple processes
with their elementary integral. Layer 2 develops martingales on a general time set: optional
sampling, martingales in spaces with the Radon–Nikodym property, uniform integrability,
quasimartingales and càdlàg modifications, localization, local martingales, and classes D and DL.
Layer 3 proves the Doob–Meyer decomposition, from Komlós lemmas to the local version. Layer 4
builds the pathwise Stieltjes integral, processes of finite variation, the projections,
compensators in real and Banach spaces with their jumps, and the decomposition of local
martingales.

## Conventions

- **Time index.** `ι` carries
  `[ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι] [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]`;
  such an `ι` is called *an index of the conventions*. There is no `DenselyOrdered`, `NoMaxOrder` or
  `OrderTop` assumption, so ℕ, ℝ≥0, compact intervals of ℝ and `Fin n` are all covered. A statement
  that holds with fewer assumptions (a linear order with a least element, say) is made with fewer.
  The Checks test statements on ℕ, where they reduce to discrete-time facts, and on ℝ≥0 wherever
  this tells a definition apart from a plausible wrong one. Random times take values in `WithTop ι`,
  as in Mathlib's `MeasureTheory.IsStoppingTime`, with `⊤` playing the role of +∞.
- **Probability space and filtration.** `(Ω, mΩ)` carries a measure `P`, assumed finite
  (`[IsFiniteMeasure P]`) where a statement needs it, and a filtration `𝓕 : Filtration ι mΩ`
  (Mathlib `MeasureTheory.Filtration`). The usual conditions are Mathlib's
  `[𝓕.IsRightContinuous] [𝓕.IsComplete P]`. They are assumed only where a statement says so. On ℕ,
  right-continuity is automatic. The Checks and the illustrative examples are on probability spaces
  unless they say otherwise.
- **Processes.** A process is `X : ι → Ω → E`. Path properties hold for every `ω`, for instance
  `∀ ω, IsCadlag (X · ω)` (Mathlib `IsCadlag`). Identities between processes hold up to
  indistinguishability (Mathlib `ProbabilityTheory.Indistinguishable`), unless a statement says
  "for every ω". Measurability is expressed with Mathlib's `StronglyAdapted`,
  `IsStronglyProgressive` and `IsStronglyPredictable`. Values need no second countability or Borel
  structure.
- **Left limits and jumps.** The left value `X_{t−}` is the value at the predecessor when `t`
  covers some `s`, and the topological left limit otherwise; at the least element,
  `X_{⊥−} = X_⊥`. The jump is `ΔX = X − X₋` (`Function.jump`, notation `Δ`, §0.2). On ℕ,
  `X_{n−} = X_{n−1}`.
- **Continuity.** A process "without jumps" satisfies `ΔX = 0`. This replaces continuity of paths
  everywhere, because on ℕ (discrete topology) every path is continuous.
- **Announcing sequences.** A sequence `(τ_n)` announces `τ` when it is monotone, `τ_n ≤ τ`,
  `τ_n < τ` on `{⊥ < τ}`, and `f(τ_n) → f(τ−)` for every path `f` with left limits (§1.5). On ℕ,
  `τ_n = min(τ − 1, n)` announces `τ`; strict convergence `τ_n ↑ τ` is impossible there.
- **Values.** Real values where the theory is order-based: submartingales, Doob–Meyer, increasing
  processes. Real Banach spaces elsewhere, with the Radon–Nikodym property (BochnerSpaces §7.2)
  where limits or densities of vector measures appear. Separability is assumed only where a
  statement needs it.
- **Integrals start after ⊥.** Stieltjes integrals and elementary integrals run over `]⊥, t]`: they
  vanish at `⊥`, and the integrand at `⊥` plays no role. Doléans measures do not charge
  `{⊥} × Ω`.
- **Names.** Definitions are named as in this roadmap (`IsPredictableTime`, `IsAnnouncingSequence`,
  `compensator`, `doleansMeasureOfMono`, …), in the namespaces `MeasureTheory` and
  `ProbabilityTheory`. Where Mathlib or Tau Ceti already has a notion, its name is used. The Lean
  names in the target lists are proposed names; only the declarations of `Suggested.lean` and of
  the pinned Mathlib and Tau Ceti exist.

## Layer 0: Time sets, paths and Stieltjes measures

Layer 0 contains the deterministic and measure-theoretic tools that let every statement of the
following layers hold at once on an index of the conventions: ℕ, ℝ≥0, closed intervals and finite
chains. Such an index can have gaps (a time `t` covering a time `s`) and points isolated from one
side. At those points right-continuity says nothing, Mathlib's topological left limit is the value
itself, and Mathlib's Stieltjes measures (at Tau Ceti's Mathlib pin) require a densely ordered
index. The layer provides a countable dense set of times which contains the isolated points, the
rounding of stopping times up to finite sets of times, jumps with the predecessor convention,
Stieltjes measures with atoms at the gaps, and the restatement at the general index of the Tau Ceti
process material that assumes time `ℝ≥0` or a densely ordered index but needs nothing beyond these
tools.

### 0.1 Time sets

A right-continuous path on an index of the conventions is determined by its values on a dense set
only if that set contains the points isolated from the right: a top element, and every time which
has a successor. This section fixes one countable dense set of times containing all the points
isolated from either side, finite sets of times increasing to it, and the rounding of a random time
up to a finite set of times. Rounding a stopping time up along these finite sets gives stopping
times with finite range decreasing to it, at every index of the conventions; this is the input of
optional sampling at arbitrary stopping times (§2.1) and replaces the dyadic rounding, which only
exists on `ℝ≥0`.

**Definitions.**

- `denseCountable T`: a countable dense subset of a second-countable topological space `T`, chosen
  once and for all.
- `denseSet ι`: the union of `denseCountable ι`, of the points `t` isolated from the right
  (`𝓝[>] t = ⊥`) and of the points isolated from the left (`𝓝[<] t = ⊥`). In a linear order with
  the order topology, a point is isolated from the right iff it is a top element or has a successor,
  and isolated from the left iff it is a bottom element or has a predecessor. On ℕ, `denseSet ℕ` is
  all of ℕ.
- `denseFinset ι n` (for `ι` with a bottom element): the image of `{0, …, n − 1}` under an
  enumeration of the countable set `denseSet ι` (Mathlib's `Set.enumerateCountable`, with default
  value `⊥`). `mesh ι n` (for `ι` with a top and a bottom element) is `denseFinset ι n` with `⊥`
  and `⊤` added.
- `Finset.ceil D t`, for a finite set `D` of times and `t : WithTop ι`: the least element of `D`
  which is at least `t`, and `⊤` if there is none. For a random time `τ`, `D.ceil ∘ τ` rounds `τ` up
  to `D`.
- `DiscreteApproxSequence 𝓕 τ μ`: a sequence of stopping times `τₙ`, each with countable range,
  nonincreasing in `n`, with `τ ≤ τₙ` everywhere and `τₙ → τ` `μ`-almost surely.
- `Approximable 𝓕 μ`: the Prop-valued class saying that every stopping time of `𝓕` has a discrete
  approximation sequence; `IsStoppingTime.discreteApproxSequence` chooses one.
- `IsStoppingTime.denseCeilApproxSequence`: the discrete approximation sequence
  `τₙ = (denseFinset ι n).ceil ∘ τ` of a stopping time `τ`, which converges to `τ` everywhere.

**Targets.**

1. `denseSet ι` is countable and dense, and contains `⊥`, `⊤` and every point isolated from the
   right or from the left, for `ι` a second-countable linear order with the order topology
   (`denseSet_countable`, `denseSet_dense`, `mem_denseSet_of_nhdsGT_eq_bot`,
   `mem_denseSet_of_nhdsLT_eq_bot`, `bot_mem_denseSet`, `top_mem_denseSet`). Between two times
   `a < b` there is `d ∈ denseSet ι` with `a ≤ d < b`, and one with `a < d ≤ b`; the first also for
   `a < b` in `WithTop ι` (`exists_mem_denseSet_Ico`, `exists_mem_denseSet_Ioc`,
   `exists_mem_denseSet_coe_Ico`).
2. Two right-continuous functions with values in a Hausdorff space which agree on a dense set
   containing the points isolated from the right are equal; a right-continuous function with values
   in an order-closed preorder which is monotone on such a set is monotone
   (`Dense.eq_of_isRightContinuous`, `Dense.monotone_of_isRightContinuous`,
   `eq_of_forall_mem_denseSet`). Points not isolated from the right are limits from the right of
   points of any dense set (`Dense.comap_val_nhdsWithin_Ioi_neBot`,
   `Dense.exists_mem_of_mem_nhdsGT`, and the left versions).
3. Monotone convergence on a dense set. Let `F i` be eventually monotone functions into a
   conditionally complete linear order with the order topology, converging along a nontrivial filter
   to `f` at every point of a dense set `D`. If `D` contains the points isolated from the right and
   `⊥`, then `limsup F i a ≤ f a` wherever `f` is right-continuous at `a`; dually
   `f a ≤ liminf F i a` where `f` is left-continuous (with `⊤ ∈ D` and the left-isolated points),
   `F i a → f a` where `f` is continuous (bounded index), and `leftLim f a ≤ liminf F i a` where `f`
   has a left limit (`limsup_le_of_eventually_monotone_of_tendsto_on_dense`,
   `le_liminf_of_eventually_monotone_of_tendsto_on_dense`,
   `tendsto_of_eventually_monotone_of_tendsto_on_dense`,
   `leftLim_le_liminf_of_eventually_monotone_of_tendsto_on_dense`).
4. The finite sets `denseFinset ι n` and `mesh ι n` increase with `n`, `mesh ι n` contains `⊥`
   and `⊤`, and every point of `denseSet ι` belongs to them for `n` large (`denseFinset_mono`,
   `eventually_mem_denseFinset`, `mesh_mono`, `bot_mem_mesh`, `top_mem_mesh`,
   `eventually_mem_mesh`).
5. The ceiling `D.ceil` is monotone in `t`, antitone in `D`, at least `t`, equal to `t` on `D`,
   has finite range, and takes a value of `D` as soon as some point of `D` is at least `t`
   (`le_ceil`, `ceil_le`, `ceil_le_coe_iff`, `ceil_coe_of_mem`, `ceil_mono`,
   `ceil_le_ceil_of_subset`, `finite_range_ceil`, `finite_range_ceil_comp`, `ceil_ne_top`,
   `untopA_ceil_mem`, `untopA_ceil_le`, `le_untopA_ceil`, `coe_untopA_ceil`). If every point of
   `denseSet ι` eventually belongs to `D n`, then `(D n).ceil t → t` for every `t : WithTop ι`, and
   `((D n).ceil t).untopA → t` from the right for `t : ι` (`Finset.tendsto_ceil`,
   `Finset.tendsto_untopA_ceil`).
6. For every filtration on a linearly ordered index and every stopping time `τ`, `D.ceil ∘ τ` is a
   stopping time (`IsStoppingTime.ceil`).
7. A second-countable linear order with the order topology and a bottom element is approximable,
   for every filtration and every measure (`approximable_of_secondCountableTopology`, built from
   `IsStoppingTime.denseCeilApproxSequence`).
8. Operations on discrete approximation sequences: constants (`discreteApproxSequence_const`), the
   minimum with a constant bound of a time bounded by that constant (`discreteApproxSequence_of`,
   `discreteApproxSequence_of_le`), the minimum of approximations of `τ` and `σ` approximates
   `τ ⊓ σ` (`DiscreteApproxSequence.inf`), and the approximations of a fixed `τ` form a
   meet-semilattice (`DiscreteApproxSequence.inf'`). For a process with right-continuous paths,
   `X_{τₙ} → X_τ` almost surely along any discrete approximation sequence
   (`tendsto_stoppedValue_discreteApproxSequence`).
9. Suprema before a stopping time. For a right-continuous `f : ι → ℝ≥0∞`, the supremum of `f` over
   the times `t < s` equals its supremum over the times of `denseSet ι` before `s`; hence for a
   process with right-continuous paths and measurable values and a stopping time `τ`,
   `ω ↦ sup_{t < τ ω} f t ω` is measurable, and almost everywhere measurable if the paths are only
   almost surely right-continuous (`iSup_coe_lt_eq_iSup_denseSet`, `measurable_iSup_denseSet_lt`,
   `measurable_iSup_lt`, `aemeasurable_iSup_lt`).

**Route.** The set of points isolated from the right (or from the left) of a second-countable
linear order is countable (Mathlib's `countable_setOfPred_isolated_right` and its left version).
For target 2, a point `a` not in `D` is not isolated from the right, so `f a` is the limit of `f` at
points of `D` decreasing to `a`. For target 5, if every point of `denseSet ι` eventually lies in
`D n`, then for `v > t` there is a point of `denseSet ι` in `[t, v)` (target 1), which eventually
lies in `D n` and bounds `(D n).ceil t` by `v`; at `t = ⊤` the ceiling is `⊤`. Target 6:
`{D.ceil ∘ τ ≤ u} = {τ ≤ v}` for `v` the largest point of `D` below `u` (or the empty set).

*Needs:* Mathlib `IsStoppingTime`, `IsRightContinuous`, `Set.enumerateCountable`,
`TopologicalSpace.exists_countable_dense`, `countable_setOfPred_isolated_right`, `stoppedValue`.

**Checks.**

- On ℕ, `denseSet ℕ = Set.univ` and `denseFinset ℕ n` contains `{0, …, k}` for `n` large; the
  approximation `(denseFinset ℕ n).ceil ∘ τ` is eventually equal to `τ` at every `ω` with `τ ω`
  finite.
- Non-example for the choice of `denseSet`: on `ι = [0, 1]`, the right-continuous paths `0` and
  `1_{t = 1}` agree on the dense set `[0, 1)`, which misses the top element; `denseSet [0, 1]`
  contains `1`.
- `Approximable 𝓕 P` holds for every filtration indexed by ℕ, by `ℝ≥0` and by a closed interval of
  ℝ, by the single instance of target 7.

### 0.2 Left limits and jumps of paths

The left limit of a path at a time `t` is, in this roadmap, the value at the predecessor when `t`
covers some `s`, the topological left limit otherwise, and the value at `⊥` when `t = ⊥`; the jump
is the difference between the value and this left limit. With Mathlib's topological
`Function.leftLim` alone every path on ℕ would have no jumps, since every point of ℕ is isolated
from the left. This section defines the jump with the predecessor convention and gives its algebra,
bounds and limits, the finiteness of large jumps of càdlàg paths, and limits along a subset of
times, which serve to build càdlàg modifications from values on a countable dense set (§2.4).

**Definitions.**

- `Function.jump f t`, notation `Δ f t`, for `f : T → E` with `T` a conditionally complete linear
  order and `E` a topological additive group: `f t - f s` if `t` covers `s` (`s ⋖ t`), and
  `f t - Function.leftLim f t` otherwise. In particular `Δ f ⊥ = 0`. The left value of `f` at `t`
  is `f t - Δ f t`.
- `Function.leftLimWithin f s a`, for a set `s` of times: the limit of `f` at `a` along
  `Iio a ∩ s` if that filter is nontrivial and the limit exists, and `f a` otherwise;
  `Function.rightLimWithin f s a` is the same along `Ioi a ∩ s`.
- `leftJumpSet f = {t | Function.leftLim f t ≠ f t}`, and for an entourage `v` of a uniform space,
  `largeLeftJumpSet f v = {t | (f t, Function.leftLim f t) ∉ v}`.

**Targets.**

1. Basic API: `jump_of_covBy`, `jump_of_not_covBy`, `jump_of_nhdsLT_ne_bot`, `jump_of_isBot`,
   `jump_bot`, `jump_const`, `jump_zero`, `jump_nat` (`Δ f n = f n - f (n - 1)` on ℕ),
   `leftLim_bot` (`Function.leftLim f ⊥ = f ⊥` when `T` has a bottom element),
   `isBot_or_nhdsLT_neBot_of_not_covBy`, `leftLim_add_jump_of_not_covBy`,
   `leftLim_add_jump_of_ne_bot`. The jump at `t` only depends on `f` on `Iic t` (`jump_congr`,
   `leftLim_congr`).
2. Jumps and continuity: at a time which is not isolated from the left, a function continuous from
   the left has no jump; a function with a left limit at `t` and no jump at `t` is continuous from
   the left at `t`; a function vanishing at `⊥` and before `t`, with no jump at `t`, vanishes at `t`
   (`jump_eq_zero_of_tendsto`, `ContinuousWithinAt.jump_eq_zero`, `ContinuousAt.jump_eq_zero`,
   `continuousWithinAt_Iic_of_jump_eq_zero`, `eq_zero_of_jump_eq_zero`).
3. Algebra, for functions with left limits at `t`: the jump is additive and commutes with
   continuous linear maps (`jump_add`, `jump_sub`, `jump_neg`, `jump_finsetSum`,
   `ContinuousLinearMap.jump_comp`), `Δ (g ∘ f) t = g (f t) - g (f t - Δ f t)` for continuous `g`
   (`jump_comp_of_continuous`), and the jump of `s ↦ f (min a s)` at `t` is `Δ f t` if `t ≤ a` and
   `0` otherwise (`jump_comp_min`, with `exists_tendsto_nhdsLT_comp_min`).
4. Bounds and limits: `‖Δ g t‖ ≤ 2 C` if `‖g‖ ≤ C` on `Iic t`, the extended-norm version with the
   supremum, and the bound of the left value by the supremum of the norm (`norm_jump_le`,
   `eNorm_jump_le`, `enorm_sub_jump_le_iSup`). A uniform limit of functions with left limits and no
   jump at `t` has no jump at `t`, and the jumps of functions converging uniformly on `Iic t`
   converge (`jump_eq_zero_of_tendstoUniformly`, `tendsto_jump_of_tendstoUniformlyOn`). A limit of
   càdlàg functions into a Banach space, uniformly on every `Iic t`, is càdlàg
   (`isCadlag_of_tendstoUniformlyOn_Iic`).
5. Monotone real functions have nonnegative jumps, their left value dominates the earlier values,
   and a uniform gap below `a` bounds the jump at `a` from below (`jump_nonneg_of_monotone`,
   `le_sub_jump_of_monotone`, `le_jump_of_forall_lt`).
6. Large jumps of càdlàg paths (values in a seminormed group, jump `Δ`). The jumps of a càdlàg path
   at times different from `t` and close to `t` are smaller than any `ε > 0`; hence the set of
   times where `‖Δ f s‖ ≥ ε` has no accumulation point and is finite on every compact set, in
   particular on every `Iic b` (`norm_jump_le_of_forall_mem_Ico`, `eventually_nhdsLT_norm_jump_lt`,
   `eventually_nhdsGT_norm_jump_lt`, `IsCadlag.eventually_nhdsNE_norm_jump_lt`,
   `IsCadlag.not_accPt_setOf_le_norm_jump`, `IsCadlag.finite_setOf_le_norm_jump_inter`,
   `IsCadlag.finite_setOf_le_norm_jump_inter_Iic`).
7. Topological left jumps of càdlàg paths with values in a uniform space, on any linear order with
   the order topology: `leftJumpSet f` is the set of discontinuity points, `largeLeftJumpSet f v`
   has no accumulation point, and is finite on a compact index (`IsCadlag.leftJumpSet_eq_discontinuitySet`,
   `IsCadlag.not_accPt_largeLeftJumpSet`, `IsCadlag.finite_largeLeftJumpSet`).
8. Càdlàg API: composition of a right-continuous (càdlàg) function with a monotone continuous map
   is right-continuous (càdlàg) (`IsRightContinuous.comp_of_monotone_of_continuous`,
   `IsCadlag.comp_of_monotone_of_continuous`); `IsCadlag.neg` (and `inv`), `IsCadlag.norm`,
   `IsCadlag.norm_sq`.
9. Limits within a set: characterizations (`leftLimWithin_eq_of_tendsto`,
   `leftLimWithin_eq_of_eq_bot`, `leftLimWithin_eq_of_nhdsLT_eq_bot`,
   `leftLimWithin_eq_of_not_tendsto`, `leftLimWithin_eq_of_isBot`,
   `ContinuousWithinAt.leftLimWithin_eq`, `tendsto_leftLimWithin_of_tendsto`,
   `mapClusterPt_leftLimWithin`), regularity of the regularized function
   (`continuousWithinAt_leftLimWithin_Iic`, and `continuousWithinAt_leftLimWithin_Iic_of_dense`:
   continuity from the left along the whole of `Iic a` when `s` is dense and contains the points
   isolated from the left near `a`), idempotence (`leftLimWithin_leftLimWithin`,
   `leftLimWithin_rightLimWithin`), accumulation of dense sets
   (`nhdsWithin_Iio_inter_neBot_of_nhdsLT_neBot`), and the right versions of all of these. On a
   densely ordered index without extremal elements: limits at `atTop` and `atBot` pass to the
   regularized functions, and continuity at `x` of a monotone function is the equality of its left
   and right limits within a dense set (`tendsto_leftLimWithin_atTop_of_tendsto`,
   `tendsto_rightLimWithin_atTop_of_tendsto`, `tendsto_rightLimWithin_atBot_of_tendsto`,
   `tendsto_leftLimWithin_atBot_of_tendsto`, `Monotone.continuousAt_iff_leftLimWithin_eq_rightLimWithin`).
10. Monotone and antitone functions into a conditionally complete linear order: the limit within
    `s` from the left is `sSup (f '' Iio x)` when the filter is nontrivial, the regularized
    functions are monotone and interlace with `f`, and continuity within `s` from either side or
    within `s` is the equality of the corresponding limits (`Monotone.leftLimWithin_eq_sSup`,
    `Monotone.rightLimWithin_eq_sInf`, `Monotone.leftLimWithin`, `Monotone.rightLimWithin`,
    `Monotone.leftLimWithin_le_rightLimWithin`, `Monotone.continuousWithinAt_Iio_iff_leftLimWithin_eq`,
    `Monotone.continuousWithinAt_iff_leftLimWithin_eq_rightLimWithin`, and the `Antitone` versions).

**Route.** Target 6: for a càdlàg `f` and `ε > 0`, the left limit at `t` and the right-continuity
at `t` give `δ`-neighbourhoods on both sides on which `f` oscillates by less than `ε / 2`; on such a
one-sided neighbourhood every jump `Δ f s` is the limit of differences of values (or a difference of
two values across a gap) and is smaller than `ε`. A compact set covered by finitely many such
neighbourhoods meets only finitely many large jumps. Target 7 is the same argument with entourages.

*Needs:* Mathlib `Function.leftLim`, `Function.rightLim`, `IsCadlag`, `IsRightContinuous`, `CovBy`,
`limUnder`, `AccPt`.

**Checks.**

- On ℕ, `Δ f n = f n - f (n - 1)` (`jump_nat`) and `Δ f 0 = 0`; on `ℝ≥0`,
  `Δ f t = f t - Function.leftLim f t` for `t > 0`.
- Non-example: the difference `f t - Function.leftLim f t` vanishes at every `t` for every
  `f : ℕ → ℝ`, since `𝓝[<] t = ⊥` on ℕ; so it is not the jump of this roadmap.
- For a càdlàg path on ℕ, the set of jumps of norm at least `ε` meets every `Iic b` in a finite set
  (trivially, `Iic b` being finite); on `ℝ≥0`, target 7 is Tau Ceti's
  `IsCadlag.finite_setOf_dist_leftLim_gt` with entourages in place of distances.

### 0.3 Stieltjes measures without density

At Tau Ceti's Mathlib pin, Mathlib's Stieltjes measure `StieltjesFunction.measure` and its vector
version `BoundedVariationOn.vectorMeasure` assume a densely ordered index, so they do not exist on
ℕ or on a finite chain, and every Tau Ceti statement built on them assumes `DenselyOrdered`. This
section builds both measures on an index of the conventions, with atoms at the gaps: the mass of
`{t}` is `f t - f s` when `t` covers `s`. The construction is Mathlib's; only the proof that the
outer measure of `(a, b]` is `f b - f a` changes. Every Stieltjes measure of this roadmap (the
Stieltjes integral of Layer 4, the Doléans measures of Layer 3) is one of these.

**Definitions.**

- `TauCeti.StieltjesFunction.measure f`, for `f : StieltjesFunction ι` with `ι` a linear order with
  the order topology, compact closed intervals, second countable and with its Borel σ-algebra (no
  density): the measure obtained, as in Mathlib's `StieltjesFunction.measure`, by trimming the outer
  measure `StieltjesFunction.outer f` (the infimum of `∑ (f bᵢ - f aᵢ)` over covers by intervals
  `(aᵢ, bᵢ]`) and taking its Carathéodory measure. It is the generalization of Mathlib's
  `StieltjesFunction.measure` to indices which are not densely ordered.
- `stieltjesMeasureOfMono f`, for `f : ι → ℝ`: `TauCeti.StieltjesFunction.measure` of `f` if `f`
  is monotone and right-continuous, and `0` otherwise. It takes no proof argument.
- `BoundedVariationOn.stieltjesMeasure hf`, for `hf : BoundedVariationOn f univ` and `f` with
  values in a complete normed additive group `E`: the sum of the vector measure `m` with
  `m (Ioc u v) = Function.rightLim f v - Function.rightLim f u`, `m botSet = 0` and
  `‖m s‖ₑ ≤ μ s` for `μ` the Stieltjes measure of the variation function of `Function.rightLim f`,
  and of the Dirac mass at the bottom element `x` (if `ι` has one) with weight
  `Function.rightLim f x - f x`.

**Targets.**

1. Outer measure without density: for every `f : StieltjesFunction ι`,
   `StieltjesFunction.outer f (Ioc a b) = ofReal (f b - f a)` and the outer measure is equal to its
   trim (`TauCeti.StieltjesFunction.outer_Ioc`, `TauCeti.StieltjesFunction.outer_trim`), through
   two covering lemmas: if `(a, b]` is covered by finitely many sets `Uᵢ ⊆ (cᵢ, dᵢ]`, then
   `f b - f a ≤ ∑ (f dᵢ - f cᵢ)`; and the same with a countable family when `(a, b]` lies in a
   compact set covered by the open sets `Uᵢ`
   (`TauCeti.StieltjesFunction.length_subadditive_Ioc_of_finset`,
   `TauCeti.StieltjesFunction.length_subadditive_Ioc_of_isCompact`).
2. API of `TauCeti.StieltjesFunction.measure`, all without density: `measure_Ioc`
   (`μ (a, b] = ofReal (f b - f a)`), `measure_botSet` (no mass at a bottom element),
   `measure_singleton_of_covBy` (`μ {b} = ofReal (f b - f a)` if `a ⋖ b`),
   `measure_singleton_of_forall_not_covBy` (`μ {a} = ofReal (f a - Function.leftLim f a)` if `a`
   has no predecessor), uniqueness `eq_measure_of_measure_Ioc` (a measure with these masses on the
   intervals `(a, b]`, `a < b`, and no mass on `botSet` is the Stieltjes measure), `measure_add`,
   `measure_smul`, `measure_const`, `measure_zero`, `measure_Iic` and `measure_Ioi` (through the
   limits of `f` at `atBot` and `atTop`), `measure_univ`, local finiteness, finiteness and the
   probability case, `eq_of_measure_of_tendsto_atBot`, `eq_of_measure_of_eq` (all in the namespace
   `TauCeti.StieltjesFunction`, with the names of the corresponding Mathlib lemmas).
3. API of `stieltjesMeasureOfMono`: for monotone right-continuous `f`, it is the measure of the
   Stieltjes function `f` (`stieltjesMeasureOfMono_eq`), gives mass `f b - f a` to `(a, b]`, mass
   `f b - f ⊥` to `Iic b`, mass `f ⊤ - f a` to `Ioi a` and `f ⊤ - f ⊥` to the whole index when it is
   bounded, and is then finite (`stieltjesMeasureOfMono_Ioc`, `stieltjesMeasureOfMono_Iic`,
   `stieltjesMeasureOfMono_Ioi`, `stieltjesMeasureOfMono_univ`); it never charges the bottom element
   (`stieltjesMeasureOfMono_botSet`, `stieltjesMeasureOfMono_singleton_bot`,
   `Iic_ae_eq_Ioc_bot_stieltjesMeasureOfMono`); it is locally finite, `0` for constants and for
   functions which are not monotone and right-continuous, additive, positively homogeneous and
   invariant under subtracting a constant (`stieltjesMeasureOfMono_of_not`,
   `stieltjesMeasureOfMono_const`, `stieltjesMeasureOfMono_add`,
   `stieltjesMeasureOfMono_const_mul`, `stieltjesMeasureOfMono_sub_const`).
4. API of `BoundedVariationOn.stieltjesMeasure`, without density: mass
   `Function.rightLim f b - Function.rightLim f a` on `(a, b]` (`stieltjesMeasure_Ioc`); masses of
   points: `Function.rightLim f a - f a` at a bottom element,
   `Function.rightLim f b - Function.rightLim f a` at `b` if `a ⋖ b`, and
   `Function.rightLim f a - Function.leftLim f a` at a point with no predecessor which is not a
   bottom element (`stieltjesMeasure_singleton_of_isBot`, `stieltjesMeasure_singleton_of_covBy`,
   `stieltjesMeasure_singleton_of_forall_not_covBy`); its variation is a finite measure whose value
   on `(a, b]` is the variation of `Function.rightLim f` on `[a, b]` (not on `(a, b]`), and whose
   restriction to the complement of `botSet` is the Stieltjes measure of the variation function of
   `Function.rightLim f` (`variation_stieltjesMeasure_Ioc`,
   `variation_stieltjesMeasure_restrict_compl_botSet`).
5. Vector measures on the index (values in a normed group, `ι` second countable with its Borel
   σ-algebra): two vector measures which agree on all intervals `(a, b]` and on `botSet` are equal
   (`VectorMeasure.ext_of_Ioc`); for a vector measure `ν` with finite variation, the distribution
   function `x ↦ ν (Iic x)` is right-continuous, tends to `ν (Iio a)` from the left of `a`, and has
   variation on `[a, b]` at most the variation of `ν` on `(a, b]`
   (`VectorMeasure.continuousWithinAt_Ioi_apply_Iic`, `VectorMeasure.tendsto_apply_Iic_nhdsLT`,
   `VectorMeasure.eVariationOn_apply_Iic_Icc_le`, `VectorMeasure.eVariationOn_apply_Iic_le`,
   `VectorMeasure.apply_Iic_sub_apply_Iic`, `VectorMeasure.apply_Iio_sub_apply_Iic`).
6. Vector measures with density (any measurable space, `B : E →L[ℝ] F →L[ℝ] G`): the variation of
   `μ.withDensity v B` is at most `‖B‖₊` times the measure with density `‖v‖ₑ` against the variation
   of `μ`, is absolutely continuous with respect to it and finite for integrable `v`; a function `g`
   with `‖g‖ ‖v‖` integrable against the variation of `μ` is integrable against `μ.withDensity v B`;
   and the integral is associative: if `B₁ x (B₂ y z) = B₄ (B₃ x y) z`, then
   `∫ B₁(w, d(μ.withDensity v B₂)) = ∫ B₄(B₃ (w, v), dμ)`
   (`VectorMeasure.variation_withDensity_le_smul`,
   `VectorMeasure.variation_withDensity_absolutelyContinuous`,
   `VectorMeasure.isFiniteMeasure_variation_withDensity`,
   `VectorMeasure.integrable_withDensity_of_integrable_norm_mul`,
   `VectorMeasure.integral_withDensity_eq_integral`). Also `‖ν s‖ ≤ (ν.variation s).toReal` and
   `μ.restrict s = μ` when the variation vanishes off `s` (`norm_apply_le_toReal_variation`,
   `VectorMeasure.restrict_eq_self_of_variation_compl`).
7. **Restatement of Tau Ceti's Stieltjes material without `DenselyOrdered`.** The following
   declarations are restated on an index which is a linear order with the order topology, compact
   closed intervals, second countable and Borel, with `TauCeti.StieltjesFunction.measure` in place
   of `StieltjesFunction.measure` and `BoundedVariationOn.stieltjesMeasure` in place of
   `BoundedVariationOn.vectorMeasure`; the statements on a densely ordered index become instances.
   - `MeasureTheory.Adapted.measurable_restrict_measure_Ioc`,
     `IsProgressive.adapted_setLIntegral_measure_stieltjesFunction`,
     `IsStronglyProgressive.setIntegral_stieltjesFunction`,
     `StronglyAdapted.stronglyMeasurable_vectorMeasureIcc_apply`,
     `MeasureTheory.Adapted.measurable_vectorMeasureIcc_apply`.
   - `BoundedVariationOn.vectorMeasureIcc` (the finite-horizon measure, now the restriction to
     `(a, b]` of `stieltjesMeasure` of the constant extension) and its whole API
     (`vectorMeasureIcc_Ioc`, `vectorMeasureIcc_restrict`, `vectorMeasureIcc_singleton_left`,
     `vectorMeasureIcc_univ`, `vectorMeasureIcc_Iic`, `eq_vectorMeasureIcc_iff`,
     `vectorMeasureIcc_restrict_Ioc`, `variation_vectorMeasureIcc_Ioc`,
     `vectorMeasureIcc_eq_vectorMeasure_IccExtend`, `vectorMeasureIcc_self`,
     `vectorMeasureIcc_congr`, `vectorMeasureIcc_eq_toSignedMeasure_sub`,
     `stronglyMeasurable_vectorMeasureIcc_apply`, `measurable_vectorMeasureIcc_apply`); in
     `vectorMeasureIcc_singleton` the atom at `x ∈ (a, b]` becomes the jump `Δ f x` of §0.2.
   - `StieltjesFunction.vectorMeasure_eq_toSignedMeasure` (the vector Stieltjes measure of a
     Stieltjes function of bounded variation is its Stieltjes measure as a signed measure).
   - `BoundedVariationOn.variation_vectorMeasure_singleton_eq_zero_of_continuousAt`,
     `BoundedVariationOn.nullSingletonClass_variation_vectorMeasure` and
     `BoundedVariationOn.continuousOn_Icc_primitive_Ioc_vectorMeasure`, with the hypothesis that
     `Function.rightLim g` has no jump (`Δ = 0`) at the points considered in place of continuity,
     and with the conclusion that the primitive has no jump on `[a, b]` in the last one.
   - `BoundedVariationOn.setIntegral_Ioc_vectorMeasureIcc_eq_sub` (integration by parts on a
     finite horizon), for right-continuous paths of bounded variation without jumps on `(a, b]`.

**Route.** Targets 1–2 follow Mathlib's construction with one change in the proof of
`outer_Ioc`. Let `(a, b]` be covered by sets `sᵢ`, each covered by an interval `(pᵢ, qᵢ]` with
`f qᵢ - f pᵢ` close to the length of `sᵢ`. First choose `a'` and a compact `K` with
`(a', b] ⊆ K ⊆ (a, b]` and `f a' - f a` small: if `a` has a successor `u`, then `(a, b] = [u, b]`
is compact and `a' = a`; otherwise right-continuity at `a` gives `a' > a` and `K = [a', b]`. Then
choose open sets `Uᵢ ⊇ K ∩ sᵢ` inside intervals of nearly the same length: if `qᵢ` is a top element
or has a successor `r`, then `(pᵢ, qᵢ]` is itself open (equal to `(pᵢ, r)` in the second case);
otherwise right-continuity at `qᵢ` enlarges it to an open `(pᵢ, q)`. Compactness of `K` reduces to
finitely many `Uᵢ`, and finite subadditivity is proved by induction on the finite family: `b` lies
in some `Uᵢ ⊆ (cᵢ, dᵢ]`, and the other sets cover `(a, cᵢ]`. The atom at `b` with `a ⋖ b` is the
mass of `(a, b] = {b}`; at a point `a` without predecessor which is not a bottom element, `{a}` is
the decreasing intersection of intervals `(uₙ, a]` with `uₙ ↑ a` strictly, which gives
`f a - Function.leftLim f a`. Uniqueness compares the masses of `[a, b] = {a} ∪ (a, b]`, the
masses of `{a}` being computed in each of the three cases (bottom, predecessor, limit point);
`measure_add`, `measure_smul` and `measure_const` follow from uniqueness. Local finiteness: a point
`b` has finite mass since `b ∈ (d, b]` for `d < b`. The formulas expressed with
`Function.leftLim` (`measure_singleton`, `measure_Icc`, `measure_Ioo`, `measure_Ico`,
`measure_Iio`, `measure_Ici`) are false without density and are not part of the target. Target 4:
the additive content `(u, v] ↦ Function.rightLim f v - Function.rightLim f u` on the semiring of
intervals `(u, v]` is dominated by the Stieltjes measure (target 2) of the variation function of
`Function.rightLim f`, which is monotone and right-continuous; Mathlib's extension of a dominated
additive content gives `m`. The variation of the sum equals that dominating measure plus the
weighted Dirac mass, by comparing both on intervals (`VectorMeasure.ext_of_Ioc`). The restatements
of target 7 keep their proofs, with the measures of targets 2 and 4 and the uniqueness lemmas.

*Needs:* §0.2; Mathlib `StieltjesFunction`, `StieltjesFunction.outer`, `StieltjesFunction.length`,
`StieltjesFunction.measure`, `botSet`, `Iotop`, `BoundedVariationOn`,
`BoundedVariationOn.stieltjesFunctionRightLim`, `BoundedVariationOn.vectorMeasure`, `eVariationOn`,
`MeasureTheory.VectorMeasure`, `MeasureTheory.VectorMeasure.variation`,
`MeasureTheory.VectorMeasure.withDensity`; Tau Ceti
`TauCeti.MeasureTheory.VectorMeasure.FiniteHorizon`,
`TauCeti.MeasureTheory.VectorMeasure.BoundedVariation`,
`TauCeti.MeasureTheory.VectorMeasure.StieltjesProduct`,
`TauCeti.Probability.Process.Stieltjes.Basic`, `TauCeti.Probability.Process.Stieltjes.Integral`,
`TauCeti.Probability.Process.Stieltjes.VectorMeasure`.

**Checks.**

- On ℕ and for monotone `f`, `stieltjesMeasureOfMono f {n + 1} = ofReal (f (n + 1) - f n)` and
  `stieltjesMeasureOfMono f {0} = 0`: the measure is `∑ₙ (f (n + 1) - f n) δ_{n + 1}`.
- Non-example: the density formula `μ {a} = ofReal (f a - Function.leftLim f a)` would give the
  zero measure for every `f` on ℕ.
- On a densely ordered index, `TauCeti.StieltjesFunction.measure f` is Mathlib's
  `StieltjesFunction.measure f`, and `BoundedVariationOn.stieltjesMeasure hf` is Mathlib's
  `BoundedVariationOn.vectorMeasure hf` (`stieltjesMeasure_eq_vectorMeasure`).
- On ℕ, the variation of `hf.stieltjesMeasure` on `(n, n + 1] = {n + 1}` is
  `‖f (n + 1) - f n‖`, the variation of `f` on `[n, n + 1]`, while the variation of `f` on
  `(n, n + 1]` is `0`.

### 0.4 Restating Tau Ceti's processes at the general index

Several Tau Ceti files on processes, and a few Mathlib lemmas on stopping times and localization,
assume time `ℝ≥0`, or `DenselyOrdered` and `NoMaxOrder`, although their content is general theory
which only needs §§0.1–0.3. This section restates them on an index of the conventions. Each target
names the declarations it replaces; the statements on `ℝ≥0` (or on a densely ordered index) become
instances of the general ones, with no compatibility aliases. Tau Ceti statements which need
predictable times are restated in §§1.2–1.5, and those on martingales, localization of martingales
and Stieltjes integrals of processes in Layers 2–4.

**Targets.**

1. Infima of stopping times. For `ι` a conditionally complete linear order with a bottom element,
   the order topology and first countable, a right-continuous filtration and a countable family of
   stopping times, the infimum is a stopping time (`IsStoppingTime.biInf'`, `IsStoppingTime.iInf'`).
   These replace, at the general index, Mathlib's `IsStoppingTime.biInf` and `IsStoppingTime.iInf`,
   which assume `DenselyOrdered ι` and `NoMaxOrder ι`. Supporting lemma: if `i` is isolated from the
   right, an infimum in `WithTop ι` is at most `i` iff one of its terms is
   (`WithTop.biInf_le_coe_iff_of_nhdsGT_eq_bot`).
2. Localization at the general index. The following hold for `ι` a conditionally complete linear
   order with a bottom element and the order topology, a right-continuous filtration, with first
   countability for the first two and second countability and an s-finite measure for the others:
   the decreasing envelope `inf_{j ≥ i} τ j` of a pre-localizing sequence is a localizing sequence
   (`IsPreLocalizingSequence.isLocalizingSequence_biInf'`); a stable property holding along a
   pre-localizing sequence holds locally (`IsStable.locally_of_isPreLocalizingSequence'`); diagonal
   extraction `τ n ⊓ σ n (n_k)` of localizing sequences
   (`IsLocalizingSequence.isPrelocalizingSequence_inf_extraction'`); for a stable property,
   `Locally (Locally p) ↔ Locally p`, and the two induction principles
   (`IsStable.locally_locally_iff'`, `IsStable.locally_induction'`, `IsStable.locally_induction₂'`).
   These replace Mathlib's `IsPreLocalizingSequence.isLocalizingSequence_biInf`,
   `IsStable.locally_of_isPreLocalizingSequence`,
   `IsLocalizingSequence.isPrelocalizingSequence_inf_extraction`, `IsStable.locally_locally_iff`,
   `IsStable.locally_induction` and `IsStable.locally_induction₂` (which assume `DenselyOrdered`,
   `NoMaxOrder` and, for the last four, a finite measure) in every Tau Ceti development.
3. Progressive and optional σ-algebras. Restate on an index of the conventions
   `MeasureTheory.Filtration.progressive_le_prod` (progressive sets are product-measurable),
   `MeasureTheory.IsProgressive.measurable` (a progressive process is jointly measurable),
   `MeasureTheory.Filtration.optional_le_progressive` (optional sets are progressive),
   `MeasureTheory.Filtration.optional_le_prod`, and `MeasureTheory.IsProgressive.ae_eq_prod_of_ae_eq`
   (with an s-finite measure on `ι` in place of a measure on `ℝ≥0`).
4. Approximation of stopping times from above. Restate on an index of the conventions
   `MeasureTheory.IsStoppingTime.aemeasurable_stoppedValue` (a process with measurable values,
   almost surely right-continuous at the finite stopped time, has an almost everywhere measurable
   value at a stopping time, for any filtration and any measure) and
   `measure_inter_stoppedValue_preimage_eq_mul` (a fixed conditional law of discrete-valued
   variables `U s` given `𝓕 s` passes to stopping times on `{τ < ∞}`). Replace
   `tendsto_stoppedValue_dyadicCeilTime` and `tendsto_stoppedProcess_dyadicCeilTime` by the
   convergence of `X_{τₙ}` and of `X^{τₙ}_t` along any discrete approximation sequence of §0.1, at
   every `ω` where `τₙ → τ` and the path is right-continuous at the limit time (§0.1, target 8 is
   the almost sure form for right-continuous paths). The dyadic rounding `TauCeti.dyadicCeilTime`,
   its arithmetic lemmas and `aemeasurable_stoppedValue_add_const_sub_stoppedValue` (which adds
   times) stay as tools on `ℝ≥0`.
5. Hitting times. Restate on an index of the conventions, with no density and no assumption on the
   filtration: `Adapted.isStoppingTime_hittingAfter_of_isClopen_of_isRightContinuous` (the first
   entrance after `a` into a clopen set of an adapted process with right-continuous paths is a
   stopping time). Replace `hittingAfter_eq_iInf_of_isOpen_of_isCofinal` and
   `hittingAfter_eq_iInf_of_isOpen` by one statement: the first entrance after `a` of a
   right-continuous path into an open set is the infimum of the sampling times `d k ≥ a` with
   `X (d k) ∈ U`, for any family `d` with dense range containing every point isolated from the
   right. Restate `exists_measurable_eq_hittingAfter_of_isOpen`,
   `measurable_hittingAfter_of_isOpen_of_isRightContinuous` and
   `aemeasurable_hittingAfter_of_isOpen_of_isRightContinuous` on an index of the conventions,
   sampling along `denseSet ι`.
6. Monotone paths. Restate `ae_monotone_of_ae_le_of_isRightContinuous` on a second-countable linear
   order with the order topology (no density): a process which is almost surely nondecreasing
   between each pair of times and has almost surely right-continuous paths has almost surely
   monotone paths.
7. Uniform limits of adapted processes. Restate the three theorems of Tau Ceti's
   `TauCeti.Probability.Process.UniformLimit` (`exists_stronglyAdapted_tendstoUniformlyOn_of_summable`,
   `exists_continuous_stronglyAdapted_version_of_summable`,
   `exists_stronglyAdapted_tendsto_uniformlyInMeasure_of_cauchy`, time `ℝ≥0` with integer horizons
   and continuous paths) on an index of the conventions, with horizons `[⊥, t_k]` along a
   nondecreasing sequence `t_k` that is eventually above every time, and with càdlàg paths in place
   of continuous ones. Let `X^n` be strongly adapted processes with almost surely càdlàg paths
   such that, on each horizon, `sup_{s ≤ t_k} ‖X^{n+1}_s − X^n_s‖ > ε_n` has probabilities summable
   in `n`, for summable deterministic `ε_n`. Then there is a strongly adapted process `X` with
   almost surely càdlàg paths such that, outside one null set, `X^n → X` uniformly on every
   horizon. `X` has no jumps when the `X^n` have none, and `X_t` is a version of any prescribed
   limit in measure of `X^n_t`. On a finite measure space, a sequence that is uniformly Cauchy in
   probability on every horizon has a subsequence with summable errors. Its selected limit is the
   uniform-in-probability limit of the whole sequence.
8. Countable-range level localizers. Restate the two theorems of Tau Ceti's
   `TauCeti.Probability.Process.CountableLevelLocalizer`
   (`MeasureTheory.StronglyAdapted.exists_countable_range_isStoppingTime_between_level_hits`,
   `MeasureTheory.StronglyAdapted.exists_isLocalizingSequence_countable_range_level`, time `ℝ≥0`
   and almost surely continuous paths) on an index of the conventions, for an s-finite measure and
   a filtration with no usual conditions, with paths almost surely càdlàg without jumps (§0.2) in
   place of continuous ones. Let `X` be a strongly adapted real process with such paths. For
   `C > 0` there is a stopping time with countable range which lies, almost surely, between the
   first time at which `X ≥ C/2` and the first time at which `X ≥ C`. There is a localizing
   sequence `(ρ_n)` of stopping times with countable ranges, nondecreasing in `n` for every `ω`,
   such that almost surely, for every `n`, `ρ_n` lies between the first times at which
   `|X − X_⊥|` reaches `(n + 1)/2` and `n + 1`, and `|X^{ρ_n}_t − X_⊥| ≤ n + 1` for every `t`.
   These first hitting times need not be stopping times on such a filtration.

**Route.** Target 1: by Mathlib's `isStoppingTime_of_measurableSet_lt_of_isRightContinuous'`, it
suffices that `{inf τ < i} ∈ 𝓕 i` for every `i` (its complement is `⋂ {i ≤ τ n}`), and that
`{inf τ = i} ∈ 𝓕 i` when `i` is isolated from the right. In that case `i` is a top element (all the
`τ n` exceeding `i` are `⊤`) or has a successor `j` (all the `τ n` exceeding `i` are at least `j`),
so the infimum is at most `i` iff some `τ n` is, and
`{inf τ = i} = {inf τ < i}ᶜ ∩ ⋃ {τ n ≤ i}`. Target 2: the first two statements are Mathlib's proofs
with target 1. For the extraction, pass first to the finite measure `P.toFinite`, which has the
same null sets, so that localizing sequences are the same. If `ι` has no greatest element, use
Mathlib's argument. If `ι` has a greatest element, `⊤` is isolated in `WithTop ι`, the events
`{σ n k < ⊤}` decrease in `k` to a null set, so `k_n` can be chosen with
`P (σ n k_n < ⊤) ≤ 2⁻ⁿ`, and by the Borel–Cantelli lemma `σ n k_n = ⊤` for `n` large almost surely.
`locally_locally_iff'` then follows Mathlib's proof with the extraction and
`locally_of_isPreLocalizingSequence'`, and the induction principles are corollaries. Target 3: an
index of the conventions has a nondecreasing sequence of times which is eventually above every time
(a sequence tending to `atTop`, or the top element), so Tau Ceti's `progressive_le_prod_of_cover`
applies; `optional_le_progressive` follows from Tau Ceti's general
`Adapted.isProgressive_of_isRightContinuous`. Target 4: use
`IsStoppingTime.denseCeilApproxSequence` and Tau Ceti's general `tendsto_stoppedValue_of_tendsto_of_le`
in place of the dyadic rounding; for the stopped process apply it to `min t τ` and to the rounding
of `min t τ`. Target 5: if the clopen set `s` is hit at time `u ∈ [a, t)`, it is hit at every time
of a right neighbourhood of `u`, which contains a point of `denseSet ι` before `t` (or `u` itself
is isolated from the right and belongs to `denseSet ι`); since `s` is closed and the path
right-continuous, the hitting time is attained when finite, so
`{τ ≤ t} = {a ≤ t, X t ∈ s} ∪ ⋃_{d ∈ denseSet ι, a ≤ d < t} {X d ∈ s}`, a countable union. The
sampling formula has the same proof. Target 6: almost surely the path is nondecreasing on the
countable set `denseSet ι`, then on `ι` by `Dense.monotone_of_isRightContinuous`. Target 7:
Tau Ceti's proof (Borel–Cantelli, uniform convergence of the telescoping series, and
`StronglyMeasurable.limUnder` for an adapted choice at each time) carries over. A uniform limit of
càdlàg paths is càdlàg, and has no jumps when the paths have none (§0.2). Target 8: Tau Ceti's
proof (first hits of the levels `θ_j ↑ C` along finite grids, which are stopping times with finite
range, summable misses, and an attained infimum) carries over with the finite sets
`denseFinset ι k` of §0.1 in place of the dyadic grids. A path without jumps attains its first hit
of a closed level, since its value there is its left value; the first hits of the levels `θ_j`
increase to that of `C`; and right continuity keeps the path above `θ_j` on a right neighbourhood
of the hit of `C`, which contains points of `denseSet ι` unless the hit is isolated from the right
and thus itself in `denseSet ι`.

*Needs:* §0.1, §0.2; Mathlib `IsStoppingTime`, `isStoppingTime_of_measurableSet_lt_of_isRightContinuous'`,
`IsStoppingTime.biInf`, `IsStoppingTime.iInf`, `IsPreLocalizingSequence`, `IsLocalizingSequence`,
`Locally`, `IsStable`, `Function.hittingAfter`, `stoppedValue`, `stoppedProcess`; Tau Ceti
`TauCeti.Probability.Process.Filtration.Progressive`,
`TauCeti.Probability.Process.Filtration.Optional`, `TauCeti.Probability.Process.Progressive`,
`TauCeti.Probability.Process.StoppingApproximation`, `TauCeti.Probability.Process.Restart`,
`TauCeti.Probability.Process.HittingTime`, `TauCeti.Probability.Process.HittingTime.Countable`,
`TauCeti.Probability.Process.MonotoneAE`, `TauCeti.Probability.Process.UniformLimit`,
`TauCeti.Probability.Process.CountableLevelLocalizer`.

**Checks.**

- On ℕ, `IsStoppingTime.iInf'` applies (Mathlib's `IsStoppingTime.iInf` does not: ℕ is not densely
  ordered), and so do the localization statements of target 2.
- On `ℝ≥0`, the dyadic roundings `TauCeti.dyadicCeilTime n ∘ τ` of a stopping time form a discrete
  approximation sequence of §0.1.
- Non-example for target 5: on `[0, 1]`, a right-continuous path entering an open set only at time
  `1` is not detected by sampling along the dense set `[0, 1)`; `denseSet [0, 1]` contains `1`.

## Layer 1: Optional and predictable times and σ-algebras

Layer 1 is the general theory of random times and of σ-algebras on `ι × Ω`: stochastic intervals,
the predictable and optional σ-algebras, the σ-algebra `𝓕_{τ−}` and predictable times, announcing
sequences, analytic sets and capacities, measurable sections and the optional and predictable
section theorems, foretellability of predictable times, the decomposition of stopping times into
accessible and totally inaccessible parts, and the exhaustion of the jumps of càdlàg processes by
stopping times. Most of it holds for an arbitrary filtration. The section theorems need a finite
measure but no usual conditions; the début theorem and the results built on it (foretellability,
exhaustion of jumps) use the usual conditions.

### 1.1 Stopped processes and stochastic intervals

Stochastic intervals are the subsets of `ι × Ω` cut out by two random times; the time coordinate is
a genuine time in `ι`, never `⊤`. The process `1_{τ > ⊥} X^τ`, which Mathlib uses to define local
properties, gets a name, `stopIndicator`. This section also gives the measurability of values at
stopping times that the following sections need, and the jumps of stopped processes.

**Definitions.**

- For random times `σ τ : Ω → WithTop ι`: `stochIcc σ τ = {(t, ω) | σ ω ≤ t ≤ τ ω}` (`[[σ, τ]]`),
  `stochIco σ τ` (`[[σ, τ[[`, with `t < τ ω`), `stochIoc σ τ` (`]]σ, τ]]`), `stochIoo σ τ`
  (`]]σ, τ[[`), and the graph `stochGraph σ = {(t, ω) | t = σ ω}` (`[[σ]]`).
- `stopIndicator τ X`: the process `stoppedProcess (fun i ↦ {ω | ⊥ < τ ω}.indicator (X i)) τ`,
  that is `1_{τ > ⊥} X^τ`.
- `Filtration.stoppedValue' X τ 𝓕 P`: the value of `X` at `τ`, with the limit process
  `𝓕.limitProcess X P` (Mathlib) on `{τ = ⊤}`.

**Targets.**

1. Stochastic intervals: `[[σ]] = [[σ, σ]]`; `[[τ, ∞[[ = {τ ≤ t}` and `]]τ, ∞[[ = {τ < t}`; each of
   `[[σ, τ[[`, `[[σ, τ]]`, `]]σ, τ]]`, `]]σ, τ[[` and `[[τ]]` is a difference of two of the
   intervals `[[ρ, ∞[[` and `]]ρ, ∞[[` (`stochGraph_eq_stochIcc`, `stochIco_top_eq`,
   `stochIoo_top_eq`, `stochIco_eq_diff`, `stochIcc_eq_diff`, `stochIoc_eq_diff`,
   `stochIoo_eq_diff`, `stochGraph_eq_diff`); intersections of intervals `[[σ, τ[[`
   (`stochIco_inter_stochIco`); projections on `Ω`: of `[[τ]]` is `{τ ≠ ⊤}`, of `[[τ]] ∩ B` is
   `{ω | τ ω < ∞, (τ ω, ω) ∈ B}`, of `[[σ]] ∩ [[τ]]` is `{σ = τ < ∞}`
   (`snd_image_stochGraph`, `snd_image_stochGraph_inter`,
   `snd_image_stochGraph_inter_stochGraph`, `snd_image_stochGraph_inter_of_subset`); and the graph
   of the restriction `τ_A` (equal to `τ` on `A`, `⊤` elsewhere) is `[[τ]] ∩ (ι × A)`
   (`stochGraph_piecewise_top`).
2. Stopping times: the supremum of countably many stopping times is a stopping time, for any
   filtration (`IsStoppingTime.iSup`); `{τ < ∞} ∈ 𝓕_τ` (`IsStoppingTime.measurableSet_lt_top`). The
   restriction of a stopping time to an event of `𝓕_τ` is Tau Ceti's
   `IsStoppingTime.piecewise_top`.
3. Stopped processes: values on `{τ = ⊤}` and at `τ ω = t`
   (`stoppedProcess_of_eq_top`, `stoppedProcess_of_eq_coe`), stability under indistinguishability
   (`stoppedProcess_congr`, as Tau Ceti's `Indistinguishable.stoppedProcess`), compatibility with
   indicators of sums and differences (`stoppedProcess_indicator_add`, `stoppedProcess_indicator_sub`),
   monotone and right-continuous paths stay so
   (`Monotone.stoppedProcess_indicator`, `IsRightContinuous.stoppedProcess`), and
   `stoppedProcess_min_eq_stoppedProcess`. Tau Ceti's `IsCadlag.stoppedProcess` and
   `Continuous.stoppedProcess` cover càdlàg and continuous paths.
4. API of `stopIndicator`: explicit value, dependence only on `τ ω` and on the path up to `t`, value
   before `τ`, `stopIndicator ⊤ X = X`,
   `stopIndicator σ (stopIndicator τ X) = stopIndicator (σ ⊓ τ) X`, value at `⊥`, commutation with
   indicators of events, with constant processes `X ⊥`, with pointwise maps `g` such that `g 0 = 0`
   and with pointwise operations `f` such that `f 0 0 = 0`, additivity, and the bounds of its norm
   by the supremum of the norm of the path, before `τ` (`stopIndicator_apply`,
   `stopIndicator_apply_congr`, `stopIndicator_apply_of_lt`, `stopIndicator_top`,
   `stopIndicator_stopIndicator`, `stopIndicator_bot_apply`, `stopIndicator_bot`,
   `stopIndicator_indicator`, `stopIndicator_const_bot`, `stopIndicator_comp`,
   `stopIndicator_comp₂`, `stopIndicator_add`, `stopIndicator_sub`, `enorm_stopIndicator_le_iSup`,
   `enorm_stopIndicator_le_biSup`).
5. Values at stopping times: `stoppedValue` is additive (`stoppedValue.add`, `.neg`, `.sub`); a
   strongly progressive process with right-continuous paths, with values in a pseudometrizable
   space, has an `𝓕_τ`-strongly measurable value at a stopping time `τ`, and so has
   `Filtration.stoppedValue'` (`stronglyMeasurable_stoppedValue`,
   `Filtration.stronglyMeasurable_stoppedValue'`), with the API of `stoppedValue'`
   (`stoppedValue'_of_eq_top`, `stoppedValue'_of_ne_top`, `stoppedValue'_of_eq_coe`,
   `stoppedValue'_eq_stoppedValue`, `stoppedValue'_eq_stoppedValue_min_const`,
   `stoppedValue'_congr`).
6. Sampling along a random time: if for every `m`-measurable `B ⊆ ι × Ω` the set
   `{ω | τ ω < ∞, (τ ω, ω) ∈ B}` is `m'`-measurable, then for every `m`-strongly measurable
   `f : ι × Ω → E` the function equal to `f (τ ω, ω)` on `{τ < ∞}` and to `0` elsewhere is
   `m'`-strongly measurable (`stronglyMeasurable_indicator_comp_of_measurableSet`).
7. Jumps of stopped processes (`ι` conditionally complete with the order topology, values in a
   normed group, jump `Δ` of §0.2): for every random time `τ`, the jump of `X^τ` at `t` is
   `ΔX_t` if `t ≤ τ` and `0` otherwise (`jump_stoppedProcess`), and the jump of
   `1_{τ > ⊥} X^τ` at `t` is `ΔX_t` on `{⊥ < τ, t ≤ τ}` and `0` elsewhere (`jump_stopIndicator`).

**Route.** Target 5: Mathlib's `measurable_stoppedValue` gives measurability for the Borel
σ-algebra of `E`, and strong measurability follows since the values of a process with
right-continuous paths and strongly measurable values lie in a separable set (the union of the
ranges along the countable set `denseSet ι` of §0.1 is dense in it). On `{τ = ⊤}` the limit process
is `𝓕_τ`-measurable since `{τ = ⊤} ∩ {τ ≤ t} = ∅`. Target 6 is the monotone class argument from
measurable sets to simple functions and their limits. Target 7 is §0.2, target 3 (`jump_comp_min`)
applied to the path at `a = τ ω` when `τ ω < ∞`.

*Needs:* §0.1, §0.2; Mathlib `stoppedProcess`, `stoppedValue`, `IsStoppingTime.measurableSpace`,
`measurable_stoppedValue`, `IsStronglyProgressive`, `Filtration.limitProcess`, `Indistinguishable`;
Tau Ceti `TauCeti.Probability.Process.Stopping`.

**Checks.**

- `[[τ]] = [[τ, ∞[[ \ ]]τ, ∞[[` and, for constant times, `[[s, t[[ = [s, t) × Ω`.
- `stopIndicator τ X` is the process of Mathlib's definition of `Locally`: `Locally p 𝓕 X P` holds
  iff `p (stopIndicator (τ n) X)` for a localizing sequence `τ`.

### 1.2 The predictable σ-algebra

The predictable σ-algebra `𝒫` is Mathlib's `Filtration.predictable`, generated by the sets
`{⊥} × A` with `A ∈ 𝓕_⊥` and `(s, ∞) × A` with `A ∈ 𝓕_s`; predictable processes are Mathlib's
`IsStronglyPredictable`. Tau Ceti already proves its generation by the elementary sets
(`Filtration.elementarySets`, `predictable_eq_generateFrom_elementarySets`), the predictability of
the stochastic intervals `]]σ, τ]]`, `]]τ, ∞[[` and `[[⊥, τ]]` of stopping times
(`IsStoppingTime.measurableSet_predictable_Ioc`, `measurableSet_predictable_lt`,
`measurableSet_predictable_ge`), and part of the algebra of predictable processes. This section adds
the rest, and the left-limit process `X₋` with the predecessor convention, which is predictable
for every adapted process with left limits at every index of the conventions. That last statement
replaces "left-continuous adapted processes are predictable", which is false on ℕ.

**Definitions.**

- `leftStep s t`, for a finite set of times `s` and a time `t`: the largest point of `insert ⊥ s`
  strictly below `t`, and `⊥` if `t = ⊥`.
- `leftLimProcess X` (notation `X₋`), for a process with values in a normed group on a conditionally
  complete linear order with a bottom element: `X₋ t ω = X t ω - Δ (X · ω) t`. It is `X s ω` at a
  time `t` covering `s`, the left limit of the path at any other time `t ≠ ⊥`, and `X ⊥ ω` at `⊥`.

**Targets.**

1. Algebra of predictable processes: constants, inverse, division, scalar multiplication by a
   constant and by a predictable scalar process, images by continuous maps, multiplication by the
   indicator of an `𝓕_⊥`-measurable event, processes constant in time with an `𝓕_⊥`-measurable
   value (`isStronglyPredictable_const`, `IsStronglyPredictable.inv`, `IsStronglyPredictable.div'`,
   `IsStronglyPredictable.const_smul`, `IsStronglyPredictable.smul`,
   `IsStronglyPredictable.continuous_comp`, `IsStronglyPredictable.indicator_of_bot`,
   `isStronglyPredictable_const_bot`), and the sets `univ × A`, `Iic i × A` for `A ∈ 𝓕_⊥`
   (`measurableSet_predictable_univ_prod`, `measurableSet_predictable_Iic_prod`). Tau Ceti's
   `IsStronglyPredictable.add`, `mul`, `inv₀`, `const_mul` cover the rest.
2. Truncations: `V 1_{‖V‖ ≤ c}` is predictable, and there are predictable processes equal to `V` or
   to `0` at each point, bounded by `n` and by `‖V‖`, converging pointwise to `V`
   (`IsStronglyPredictable.ite_norm_le`, `IsStronglyPredictable.ite_abs_le`,
   `IsStronglyPredictable.exists_seq_tendsto_norm_le`).
3. Stopping: for a stopping time `τ`, `(t, ω) ↦ (t ⊓ τ ω, ω)` is measurable from `𝒫` to `𝒫`, hence a
   predictable process stopped at `τ` is predictable, on any linear order with a bottom element
   (`IsStoppingTime.measurable_predictable_stopped`, `IsStronglyPredictable.stoppedProcess`).
4. Generators: Tau Ceti's elementary sets `Filtration.elementarySets` form a semiring of sets
   (`Filtration.isSetSemiring_predictableRectangles`), and the generators of `𝒫` form a π-system
   (`Filtration.isPiSystem_predictable_generators`).
5. Step processes: for a finite set `s`, `t ↦ X (leftStep s t)` is predictable for every strongly
   adapted `X` with values in a pseudometrizable space
   (`StronglyAdapted.isStronglyPredictable_comp_leftStep`), with the API of `leftStep`
   (`leftStep_bot`, `leftStep_lt`, `le_leftStep`, `leftStep_mono`, `leftStep_insert_of_lt`,
   `leftStep_insert_of_forall_lt`).
6. The left-limit process: `leftLimProcess_apply`, `leftLimProcess_add_jump`,
   `leftLimProcess_of_covBy`, `leftLimProcess_of_not_covBy`, `leftLimProcess_bot`,
   `tendsto_leftLimProcess_of_not_covBy`, `leftLimProcess_nat` (`X₋ n = X (n - 1)` on ℕ). For a
   function with a left limit at `t`, its values at the left steps `leftStep (denseFinset ι n) t`
   converge to its left value `f t - Δ f t` (`tendsto_leftStep_denseFinset`,
   `tendsto_comp_leftStep_denseFinset`). **The left-limit process of a strongly adapted process
   whose paths have left limits is predictable**, on every second-countable index of the
   conventions (`StronglyAdapted.isStronglyPredictable_leftLimProcess`,
   `StronglyAdapted.isStronglyPredictable_leftLimProcess_of_isCadlag`).
7. **Restatement of Tau Ceti's left-continuous predictability.** Replace
   `StronglyAdapted.isStronglyPredictable_of_isLeftContinuous` and
   `StronglyAdapted.isStronglyPredictable_of_continuous` (time `ℝ≥0`) by: on an index of the
   conventions, a strongly adapted process with values in a pseudometrizable space whose paths are
   continuous from the left at every time and equal at every time `t` to their value at `s` when
   `t` covers `s` is predictable. For values in a normed group, this hypothesis says that the paths
   have left limits and no jumps, and the process is its own left-limit process. Replace
   `StronglyAdapted.exists_isStronglyPredictable_indist_of_ae_isLeftContinuous` and
   `StronglyAdapted.exists_isStronglyPredictable_indist_of_ae_continuous` by: on an index of the
   conventions, with values in a completely metrizable space, a strongly adapted process whose paths
   almost surely satisfy this hypothesis has a predictable indistinguishable version, on the same
   filtration. On `ℝ≥0` no time covers another, so the current statements are instances.

**Route.** Target 3: the preimages of the generators are `{⊥} × A ∪ univ × (A ∩ {τ = ⊥})` and
`(i, ∞) × (A ∩ {i < τ})`. Target 5, by induction on the largest element of `s`: approximate each
`X t` by simple functions; adding a time `t` larger than all elements of `s` changes the step
process only on `(t, ∞) × Ω`, where it equals `X t`, which is predictable on that set. Target 6: at
a time `t` covering `s`, the point `s` is isolated from the right, hence in `denseSet ι`, and
`leftStep (denseFinset ι n) t = s` for `n` large; at any other time `t ≠ ⊥`, the left steps
increase to `t` strictly from the left, since `denseSet ι` is dense; so `X₋` is the pointwise limit
of the predictable step processes of target 5. Target 7: for the almost sure version, take the
pointwise limit of the step processes where it exists (a measurable choice, using complete
metrizability) and `0` elsewhere; it is predictable and equal to `X` on the paths satisfying the
hypothesis, at which the left steps of target 6 give values converging to `X t`.

*Needs:* §§0.1–0.2; Mathlib `Filtration.predictable`, `IsStronglyPredictable`, `IsSetSemiring`,
`IsPiSystem`, `StronglyMeasurable.approx`; Tau Ceti `TauCeti.Probability.Process.Predictable.Basic`,
`TauCeti.Probability.Process.StochasticInterval`.

**Checks.**

- On ℕ, `leftLimProcess X n = X (n - 1)`, and the left-limit process of every adapted process is
  predictable (every path on ℕ is càdlàg).
- Non-example: on ℕ every path is left-continuous for the discrete topology, but an adapted process
  `X` is predictable only if each `X (n + 1)` is `𝓕 n`-measurable; the hypothesis of target 7 is
  "no jumps", which on ℕ forces `X` to be constant in time.

### 1.3 The strict past of a random time and predictable times

A predictable time is a random time `τ` whose stochastic interval `[[τ, ∞[[` is predictable. This
is the definition of He–Wang–Yan and Métivier; for a stopping time, under the usual conditions and
for a finite measure, it is equivalent to the existence of an announcing sequence (§§1.5, 1.9),
which is the definition used by Tau Ceti on `ℝ≥0`. The σ-algebra `𝓕_{τ−}` of events strictly
before `τ` is defined for any random time. This section gives their basic theory (Métivier
4.10–4.12 and 5.1–5.5) and replaces Tau Ceti's predictable times on `ℝ≥0`.

**Definitions.**

- `leftMeasurableSpace 𝓕 τ` (`𝓕_{τ−}`), for any random time `τ`: the σ-algebra generated by `𝓕 ⊥`
  and the events `A ∩ {t < τ}` with `A ∈ 𝓕 t`.
- `IsPredictableTime 𝓕 τ`: `[[τ, ∞[[ = stochIco τ ⊤` is a predictable set.

**Targets.**

1. `𝓕_{τ−}`: generation (`leftMeasurableSpace_eq_generateFrom`, `measurableSet_leftMeasurableSpace_of_bot`,
   `measurableSet_leftMeasurableSpace_inter_lt_const`, `leftMeasurableSpace_le_of`);
   `𝓕_{τ−} ⊆ 𝓕_τ` and `⊆ mΩ` for a stopping time; `𝓕_{σ−} ⊆ 𝓕_{τ−}` for a stopping time `σ ≤ τ`;
   `𝓕 s ⊆ 𝓕_{t−}` for constants `s < t`; `τ` is `𝓕_{τ−}`-measurable; `A ∩ {σ < τ} ∈ 𝓕_{τ−}` for a
   stopping time `σ` and `A ∈ 𝓕_σ`, in particular `{σ < τ} ∈ 𝓕_{τ−}`; on a second-countable
   index, `{⊥ < σ, τ ≤ σ} ∈ 𝓕_{τ−}` for a stopping time `σ`
   (`IsStoppingTime.leftMeasurableSpace_le`, `IsStoppingTime.leftMeasurableSpace_le_ambient`,
   `leftMeasurableSpace_mono`, `le_leftMeasurableSpace_const`, `measurable_leftMeasurableSpace`,
   `IsStoppingTime.measurableSet_leftMeasurableSpace_inter_lt`,
   `IsStoppingTime.measurableSet_leftMeasurableSpace_lt`,
   `IsStoppingTime.measurableSet_leftMeasurableSpace_bot_lt_le`) (Métivier 5.1–5.3).
2. Predictable sets at random times: for a predictable set `B` and any random time `τ`,
   `{τ < ∞, (τ ω, ω) ∈ B} ∈ 𝓕_{τ−}`; the value at `τ` of a predictable process, on `{τ < ∞}`, is
   `𝓕_{τ−}`-strongly measurable (`measurableSet_leftMeasurableSpace_snd_stochGraph_inter`,
   `IsStronglyPredictable.stronglyMeasurable_indicator_stoppedValue_left`) (Métivier 5.5).
3. Predictable times are stopping times; constants (first-countable index), minima, maxima and
   countable suprema of predictable times are predictable (`IsPredictableTime.isStoppingTime`,
   `IsPredictableTime.const`, `IsPredictableTime.min`, `IsPredictableTime.max`,
   `IsPredictableTime.iSup`) (Métivier 4.10–4.12).
4. For predictable `σ` and any random time `τ`: `{σ ≤ τ} ∈ 𝓕_{τ−}` and `{σ = τ} ∈ 𝓕_{τ−}`; for
   predictable `σ, τ`, `{σ < τ} ∈ 𝓕_{σ−}` (`IsPredictableTime.measurableSet_leftMeasurableSpace_le`,
   `IsPredictableTime.measurableSet_leftMeasurableSpace_eq`,
   `IsPredictableTime.measurableSet_leftMeasurableSpace_lt`).
5. Restrictions: for predictable `τ` and `A ∈ 𝓕_{τ−}`, `[[τ, ∞[[ ∩ (ι × A)` is predictable and the
   restriction `τ_A` is predictable; the restriction of `σ` to `{σ < τ}` is predictable for
   predictable `σ, τ`; for `s < t` and `A ∈ 𝓕 s` the time equal to `t` on `A` and `⊤` elsewhere is
   predictable, and so is the time equal to `⊥` on `A ∈ 𝓕 ⊥`
   (`IsPredictableTime.measurableSet_predictable_stochIco_inter`, `IsPredictableTime.piecewise_top`,
   `IsPredictableTime.restrict_lt`, `IsPredictableTime.const_piecewise_top`,
   `IsPredictableTime.bot_piecewise_top`).
6. Stochastic intervals: `[[σ, τ[[` for predictable `σ, τ`, `[[τ]]` for predictable `τ`,
   `[[σ, τ]]` for predictable `σ` and stopping `τ`, `]]σ, τ[[` for stopping `σ` and predictable `τ`
   are predictable; a stopping time is predictable iff its graph is a predictable set
   (`IsPredictableTime.measurableSet_predictable_stochIco`,
   `IsPredictableTime.measurableSet_predictable_stochGraph`,
   `IsPredictableTime.measurableSet_predictable_stochIcc`,
   `IsPredictableTime.measurableSet_predictable_stochIoo`,
   `isPredictableTime_iff_measurableSet_stochGraph`).
7. **Replacement of Tau Ceti's predictable times.** `TauCeti.IsPredictableTime` (time `ℝ≥0`, defined
   by the existence of an announcing sequence) is replaced by `IsPredictableTime` above, on an index
   of the conventions. Its API is restated for the new definition at the general index:
   `IsPredictableTime.isStoppingTime`, `.min`, `.max`, `.zero` (the constant `⊥`), `.top`, `.const`,
   `.iSup`, `.finsetInf`, `.finsetSup`, `.piecewise` (pasting two predictable times along an event of
   `𝓕 ⊥`), `measurableSet_predictable_le` (`[[τ, ∞[[` is predictable, which is now the definition),
   `measurableSet_predictable_gt`, `measurableSet_predictable_eq`, `measurableSet_predictable_Icc`,
   `measurableSet_predictable_Ico`, and `IsStoppingTime.measurableSet_predictable_Ioo`. The notion
   of having an announcing sequence keeps a separate name, `HasAnnouncingSequence` (§1.5).

**Route.** Target 1: `A ∩ {t < τ} ∈ 𝓕_τ` since `{t < τ} ∩ {τ ≤ u}` is empty for `u ≤ t` and in `𝓕 u`
otherwise. Target 2: for the generators of `𝒫`, `{τ < ∞, (τ, ω) ∈ (s, ∞) × A} = A ∩ {s < τ}` minus
`{τ = ⊤}`, which is in `𝓕_{τ−}` (`{τ = ⊤} = ⋂ₙ {tₙ < τ}` along a cofinal sequence), and the class of
such `B` is a σ-algebra; then §1.1, target 6. Target 3: constants: if `t` is a limit of strictly
smaller times `uₙ`, `[t, ∞) × Ω = ⋂ (uₙ, ∞) × Ω`; if `t` covers `s`, it is `(s, ∞) × Ω`; if `t` is
minimal, it is the whole space. Minima and maxima: `[[σ ∧ τ, ∞[[` and `[[σ ∨ τ, ∞[[` are the union
and the intersection; suprema: intersection. Target 5: `[[τ_A, ∞[[ = [[τ, ∞[[ ∩ (ι × A)`, and the
class of `A` with this set predictable contains `𝓕 ⊥` and the generators `A ∩ {t < τ}`
(`[[τ, ∞[[ ∩ (t, ∞) × A`), and is a σ-algebra relative to `[[τ, ∞[[`. Target 6:
`[[τ]] = [[τ, ∞[[ \ ]]τ, ∞[[`, and conversely `[[τ, ∞[[ = [[τ]] ∪ ]]τ, ∞[[`.

*Needs:* §§1.1–1.2; Mathlib `IsStoppingTime.measurableSpace`, `Filtration.predictable`,
`IsStronglyPredictable`; Tau Ceti `TauCeti.Probability.Process.StochasticInterval`,
`TauCeti.Probability.Process.Predictable.StoppingTime`.

**Checks.**

- On ℕ, a random time `τ` is predictable iff `{τ = 0} ∈ 𝓕 0` and `{τ ≤ n + 1} ∈ 𝓕 n` for every
  `n`; the constant `n + 1` is predictable and `𝓕_{(n + 1)−} = 𝓕 n` (`le_leftMeasurableSpace_const`
  for one inclusion).
- Non-example: on a probability space with an event `A`, `0 < P A < 1`, let `𝓕 t` be trivial for
  `t < 1` and `σ(A)` for `t ≥ 1` (index `ℝ≥0`). The stopping time `τ` equal to `1` on `A` and `2`
  on `Aᶜ` is not predictable: the section at time `1` of the predictable set `[[τ]]` would be `A`,
  and by target 2 (for the constant time `1`) it would belong to `𝓕_{1−}`, which is trivial.

### 1.4 The optional σ-algebra

The optional σ-algebra `𝒪` is Tau Ceti's `Filtration.optional`, the σ-algebra generated by the
adapted real càdlàg processes. At an index of the conventions it equals the σ-algebra generated by
the intervals `[[τ, ∞[[` of stopping times (Tau Ceti's `optional_eq_rayMeasurableSpace`, for an
arbitrary filtration), which is the definition of He–Wang–Yan and the one used in the proofs of this
roadmap, and the σ-algebra generated by the intervals `[[σ, τ[[` (`optional_eq_generateFrom_Ico`).
Tau Ceti also proves that adapted càdlàg processes are optional
(`StronglyAdapted.stronglyMeasurable_optional_of_isCadlag`), that `𝒫 ⊆ 𝒪`
(`predictable_le_optional`), and that `[[σ, τ[[`, `[[τ]]`, `[t, ∞) × A` and `(t, ∞) × A` are
optional. This section adds optional processes, the remaining stochastic intervals, and the
measurability of optional processes at stopping times (Métivier 3.3 and 5.5).

**Definitions.**

- `IsStronglyOptional 𝓕 X`: the map `(t, ω) ↦ X t ω` is strongly measurable for `𝒪`.

**Targets.**

1. The intervals `[[σ, τ]]`, `]]σ, τ]]`, `]]σ, τ[[` and `]]τ, ∞[[` of stopping times are optional
   (`measurableSet_optional_stochIcc`, `measurableSet_optional_stochIoc`,
   `measurableSet_optional_stochIoo`, `measurableSet_optional_stochIoo_top`).
2. Predictable sets and processes are optional (`MeasurableSet.optional_of_predictable`,
   `IsStronglyPredictable.isStronglyOptional`).
3. Optional processes are strongly progressive (`IsStronglyOptional.isStronglyProgressive`,
   Métivier 3.3), through the measurability of the inclusion of `Iic t × Ω`, with the product of
   the Borel σ-algebra and `𝓕 t`, into `(ι × Ω, 𝒪)` (`measurable_inclusion_optional`). That
   optional sets are progressive and product-measurable is §0.4, target 3.
4. Values at stopping times: for an optional set `B` and a stopping time `τ`,
   `{τ < ∞, (τ ω, ω) ∈ B} ∈ 𝓕_τ`; the value at `τ` of an optional process, on `{τ < ∞}`, is
   `𝓕_τ`-strongly measurable (`IsStoppingTime.measurableSet_snd_stochGraph_inter`,
   `IsStronglyOptional.stronglyMeasurable_indicator_stoppedValue`) (Métivier 5.5).

**Route.** Target 1: by §1.1, each interval is a difference of intervals `[[ρ, ∞[[` and
`]]ρ, ∞[[`, and `]]ρ, ∞[[ = ⋃_{u ∈ denseSet ι} [[ρ, ∞[[ ∩ [u, ∞) × {ρ < u}` (every `t > ρ ω` is above
a point of `denseSet ι` in `(ρ ω, t]`). Target 3: on the generators, the trace of `[[τ, ∞[[` on
`Iic t × Ω` is `{(s, ω) | τ ω ≤ s}` with `s ≤ t`, measurable for the product with `𝓕 t`. Target 4:
for the generators `[[σ, ∞[[`, the set is `{σ ≤ τ < ∞} ∈ 𝓕_τ`; the class of good `B` is a
σ-algebra; then §1.1, target 6.

*Needs:* §0.1, §0.4, §§1.1–1.2; Mathlib `IsStronglyProgressive`, `IsStoppingTime.measurableSpace`;
Tau Ceti `TauCeti.Probability.Process.Filtration.Optional`,
`TauCeti.Probability.Process.Filtration.Ray`.

**Checks.**

- On ℕ, `𝒪` is generated by the sets `{n} × A` with `A ∈ 𝓕 n`, and a process is optional iff it is
  adapted.
- The graph of a stopping time is optional but, in general, not predictable (the example of §1.3).

### 1.5 Announcing sequences

A sequence of stopping times announces `τ` (He–Wang–Yan IV §2) if it increases to `τ` from strictly
below, in the sense
that every path with left limits, evaluated along the sequence, converges to its left value at `τ`
with the predecessor convention of §0.2. On ℕ strict convergence `τₙ ↑ τ` with `τₙ < τ` is
impossible, and the natural announcing sequence of a predictable time `τ` is `min(τ − 1, n)`
(a constant sequence cannot announce `τ = ∞`). This section
defines announcing sequences at every index of the conventions, characterizes them by the order,
proves that an announced stopping time is predictable, and replaces Tau Ceti's announcing sequences
on `ℝ≥0`.

**Definitions.**

- `Announces u t`, for `u : ℕ → WithTop ι` and `t : WithTop ι`: `u` is nondecreasing, `u n ≤ t`,
  `u n < t` when `⊥ < t`, and: if `t = s` is finite, for every real path `f` with left limits
  everywhere, `f (u n) → f s - Δ f s`; if `t = ⊤`, every time is eventually below `u n`.
- `IsAnnouncingSequence 𝓕 σ τ`: every `σ n` is a stopping time and `σ · ω` announces `τ ω` for every
  `ω`.
- `HasAnnouncingSequence 𝓕 τ`: there is a sequence of stopping times announcing `τ`
  (`∃ σ, IsAnnouncingSequence 𝓕 σ τ`).

**Targets.**

1. Order characterization: `u` announces `t` iff it is nondecreasing, `u n ≤ t`, `u n < t` when
   `⊥ < t`, and every time `v < t` is eventually below `u n` (`announces_iff`). Consequences:
   `t ≤ s` iff `t ≤ ⊥` or `u n < s` for all `n` (`Announces.le_coe_iff`); along an announcing
   sequence of `s`, every path with values in a normed group having a left limit at `s` converges
   to its left value `f s - Δ f s` (`Announces.tendsto_sub_jump`).
2. Operations: the constant `⊥` announces `⊥`; minima and maxima of announcing sequences announce
   the minima and maxima; if `u_i` announces `t_i` for every `i`, the diagonal maxima
   `n ↦ max_{i ≤ n} u_i(n)` announce `sup_i t_i` (the pointwise supremum `sup_i u_i(n)` need not: on
   ℕ, `u_i(n) = i + n` announces `∞` for every `i`, while `sup_i u_i(n) = ∞`); every `t : WithTop ι`
   has an announcing sequence of times (`announces_bot`, `Announces.min`, `Announces.max`,
   `announces_iSup`, `Announces.lt_of_lt`, `Announces.const_max`, `exists_announces`).
3. **A stopping time with an announcing sequence of stopping times is predictable**
   (`IsAnnouncingSequence.isPredictableTime`); for a filtration complete for `P`, a stopping time
   almost surely announced by stopping times is predictable (`isPredictableTime_of_ae_announces`).
4. On ℕ, `min (t - 1) n` announces `t`, and every predictable time `τ` is announced by the stopping
   times `min (τ - 1) n`, with no assumption on the filtration (`announces_min_sub_one_nat`,
   `IsPredictableTime.isAnnouncingSequence_nat`).
5. **Replacement of Tau Ceti's announcing sequences.** `TauCeti.IsAnnouncingSequence` (time `ℝ≥0`:
   stopping times, nondecreasing, converging to `τ`, strictly below `τ` on `{τ > 0}`) is replaced by
   `IsAnnouncingSequence`, and the predicate "`τ` has an announcing sequence", which Tau Ceti calls
   `TauCeti.IsPredictableTime`, by `HasAnnouncingSequence`. Their API is restated at the general
   index: `IsAnnouncingSequence.isPredictableTime` (target 3, with the hypothesis that `τ` is a
   stopping time), `.le`, `.ne_top`, `.min`, `.max`, `.iSup`, `.piecewise` (pasting along an event
   of `𝓕 ⊥`), and the announcing sequences of constants (replacing
   `NNReal.isAnnouncingSequence_const`, `IsAnnouncingSequence.zero`, `IsAnnouncingSequence.top`).
   On a densely ordered index, `IsAnnouncingSequence.iSup_eq` is restated as `sup_n σ n ω = τ ω`
   wherever `τ ω ≠ ⊤` (it fails at `τ = ⊤` when the index has a last time: on `[0, 1]`, `σ n = 1`
   announces `τ = ⊤`), and `IsAnnouncingSequence.isStoppingTime_limit` (an announced time is a
   stopping time) is restated on a densely ordered index with at least two points (on the
   one-point index `[0, 0]`, the constant sequence `⊥` announces the time equal to `⊥` on one point
   and to `⊤` on another, which need not be a stopping time). Both fail on ℕ.

**Route.** Target 1: testing the definition on the path `1_{[v, ∞)}`, whose left value at `s > v`
is `1`, shows that `v ≤ u n` eventually; conversely, if every `v < s` is eventually below `u n`, the
times `u n` eventually lie in any left neighbourhood of `s` (or equal the predecessor of `s`, or `⊥`
if `s = ⊥`), where the path is close to its left value. Target 3: by target 1,
`[[τ, ∞[[ = ({⊥} × {τ = ⊥}) ∪ ⋂ₙ ]]σ n, ∞[[`, and `{τ = ⊥} ∈ 𝓕 ⊥` since `τ` is a stopping
time; each `]]σ n, ∞[[` is predictable (Tau Ceti's
`IsStoppingTime.measurableSet_predictable_lt`). The almost sure version modifies the sequence on a
null set, whose subsets belong to `𝓕 ⊥` by completeness.

*Needs:* §0.1, §0.2, §1.3; Mathlib `Function.leftLim`, `IsStoppingTime`, `Filtration.IsComplete`;
Tau Ceti `TauCeti.Probability.Process.Predictable.StoppingTime`,
`TauCeti.Probability.Process.StochasticInterval`.

**Checks.**

- On ℕ, the constant sequence `0` announces `1`; no sequence `u n < 1` converges to `1` in
  `WithTop ℕ`: the convergence definition used by Tau Ceti on `ℝ≥0` would make the predictable
  time `1` unannounceable on ℕ.
- On `ℝ≥0`, `HasAnnouncingSequence 𝓕 τ` holds iff there are stopping times `σ n`, nondecreasing in
  `n`, with `σ n ω → τ ω` in `WithTop ℝ≥0` and `σ n ω < τ ω` whenever `0 < τ ω`: the definition of
  the replaced `TauCeti.IsPredictableTime`. (By target 1, both say that `σ n ω` is nondecreasing,
  bounded by `τ ω`, strictly below `τ ω` when `0 < τ ω`, and eventually above every `v < τ ω`.)
- On ℕ, a random time announced by stopping times need not be a stopping time: a time `τ` with
  values in `{0, 1}` and `{τ = 0} ∉ 𝓕 0` is announced by the stopping times `σ n = 0`; hence the
  stopping-time hypothesis of target 3. On a densely ordered index with at least two points this
  hypothesis is automatic (target 5).

### 1.6 Analytic sets and Choquet capacities

The measurable section theorem (§1.7), on which the section theorems rest, needs analytic sets and
capacities relative to an abstract paving: subsets of `Ω × ℝ≥0` built from measurable sets of `Ω`
and compact sets of times, with no topology on `Ω` (He–Wang–Yan, Chapter 1). Tau Ceti has the
topological theory: Choquet capacities on Hausdorff spaces and the approximation of analytic sets by
compact sets (`TauCeti.IsChoquetCapacity`, `IsChoquetCapacity.analyticSet_eq_biSup_isCompact`),
universal measurability of analytic sets (`MeasureTheory.AnalyticSet.nullMeasurableSet`), products
of analytic sets (`MeasureTheory.AnalyticSet.prod`) and measurable projection
(`MeasurableSet.nullMeasurableSet_image_snd`). These suffice for the début theorem but not for
sections over an abstract `Ω`. This section builds the paving theory and connects it with the
topological one.

**Definitions.**

- `prodSigmaDelta p q`, for pavings `p` of `𝓧` and `q` of `𝓚`: the countable intersections of
  countable unions of products `A × K` with `A ∈ p`, `K ∈ q`.
- `IsPavingAnalyticFor p 𝓚 s`: there is a compact system `q` of `𝓚` (Mathlib's `IsCompactSystem`)
  and `t ∈ prodSigmaDelta p q` with `s` the projection of `t`; `IsPavingAnalytic p s`: this holds
  for some `𝓚 : Type`.
- `IsMeasurableAnalyticFor 𝓚 s`: `s` is the projection of a measurable subset of `𝓧 × 𝓚`;
  `IsMeasurableAnalytic s`: the same with `𝓚 = ℝ`.
- `Capacity p`: a set function `m : Set 𝓧 → ℝ≥0∞` which is monotone, continuous along increasing
  sequences of sets, and continuous along decreasing sequences of sets of `p`.
  `Measure.capacity μ` is the capacity of a finite measure for the paving of measurable sets;
  `Capacity.compFst m hq` is `s ↦ m (projection of s)` on `𝓧 × 𝓚`, a capacity for the finite unions
  of products `A × K` with `A ∈ p` and `K` in a compact system `q`.
- `IsCapacitable m s`: `m s` is the supremum of `m t` over the sets `t ⊆ s` which are countable
  intersections of sets of `p`.

**Targets.**

1. Compact systems: finite sets form a compact system; compact systems on the fibres of a sigma
   type over a finite type, images by maps for which the sets are saturated; the projection of a
   decreasing sequence of finite unions of products `A × K` with `K` in a compact system commutes
   with the intersection (`isCompactSystem_finite`, `IsCompactSystem.univ_sigma`,
   `IsCompactSystem.image`, `IsCompactSystem.fst_image_iInter`).
2. Analytic sets for a paving (He–Wang–Yan 1.25–1.32): the auxiliary space can be taken to be
   `ℕ → ℕ` (`IsPavingAnalyticFor.isPavingAnalyticFor_nat_nat`); analytic sets are stable under
   countable unions and intersections (`IsPavingAnalytic.iUnion`, `IsPavingAnalytic.iInter`,
   Theorem 1.26) and products (Theorem 1.27); the projection of an analytic set for `p × q`, `q` a
   compact system, is analytic for `p` (`IsPavingAnalytic.fst`, Theorem 1.28); a set analytic for
   the paving of analytic sets is analytic (`isPavingAnalytic_isPavingAnalytic_iff`, Theorem 1.29);
   traces (Theorem 1.30); if the complements of the sets of `p` are analytic, the σ-algebra
   generated by `p` consists of analytic sets (`isPavingAnalytic_of_measurableSet_generateFrom`,
   Theorem 1.31); a measurable subset of `𝓧 × ι` is analytic for the product of the measurable sets
   and the closed intervals, and its projection is analytic for the measurable sets
   (`isPavingAnalytic_image2_prod_measurableSet_Icc_iff`,
   `isPavingAnalytic_fst_of_image2_prod_measurableSet_Icc`, `MeasurableSet.isPavingAnalytic_fst`,
   Theorem 1.32).
3. Polish spaces: the intersections of the cylinders of `Π n, E n` with a closed set form a compact
   system; in a Hausdorff space a (topologically) analytic set is analytic for the paving of closed
   sets, and a set analytic for a paving of analytic sets is analytic; in a Polish space, a set is
   Mathlib's `MeasureTheory.AnalyticSet` iff it is analytic for the paving of closed sets
   (`PiNat.isCompactSystem_cylinder_inter`, `AnalyticSet.isPavingAnalytic_isClosed`,
   `IsPavingAnalytic.analyticSet`, `analyticSet_iff_isPavingAnalytic_isClosed`).
4. Capacities: API (`Capacity.mono`, `capacity_iUnion`, `capacity_iInter`); a finite measure is a
   capacity (`Measure.capacity`), and `m ∘ projection` is a capacity for the product paving
   (`Capacity.compFst`, Bichteler A.5.8, He–Wang–Yan 1.35); if `p` is closed under binary unions
   and intersections, countable intersections of countable unions of sets of `p` are capacitable
   (`isCapacitable_of_mem_countableInfClosure_countableSupClosure`, He–Wang–Yan 1.34), and
   capacitability passes to projections (`IsCapacitable.fst`, `fst_image_mem_countableInfClosure`).
5. **Choquet's capacitability theorem**: if `p` contains `∅` and is closed under binary unions and
   intersections, every set analytic for `p` is capacitable for every capacity for `p`
   (`IsPavingAnalytic.isCapacitable`, `IsPavingAnalyticFor.isCapacitable`).
6. Universal measurability: for a finite measure, the capacitable sets are the null-measurable sets
   (`Measure.isCapacitable_capacity_iff`); a set analytic for the paving of measurable sets, or
   measurably analytic, is null-measurable for every s-finite measure; the projection on `𝓧` of
   such a subset of `𝓧 × ι` (`ι` a second-countable linear order with compact closed intervals),
   and of a measurably analytic subset of `𝓧 × 𝓨` with `𝓨` standard Borel, is null-measurable
   (`IsPavingAnalytic.nullMeasurableSet`, `IsMeasurableAnalytic.nullMeasurableSet`,
   `IsPavingAnalytic.nullMeasurableSet_fst`, `IsPavingAnalytic.nullMeasurableSet_snd`,
   `IsMeasurableAnalytic.nullMeasurableSet_fst`, `IsMeasurableAnalytic.nullMeasurableSet_snd`).
   The measurable projection theorem for measurable sets is Tau Ceti's
   `MeasurableSet.nullMeasurableSet_image_snd`.

**Route.** Choquet's theorem (He–Wang–Yan 1.34–1.35): write `s` as the projection of
`t ∈ prodSigmaDelta p q`; `t` is capacitable for `m.compFst` by target 4 (an iterative choice of
finite unions, using continuity along increasing sequences, then continuity along decreasing
sequences of the paving); its approximating countable intersection of finite unions of products
projects onto a countable intersection of sets of `p` (target 1). Target 3, first direction: write
an analytic set as the range of a continuous `f : (ℕ → ℕ) → X`; its graph is the intersection over
`n` of the unions of `closure (f '' C) × C` over cylinders `C` of length `n`. Converse: for
`s = π(⋂ₙ ⋃ₘ Aₙₘ × Kₙₘ)`, the sequences `σ` with `⋂ₙ K_{n σ(n)} ≠ ∅` form a closed set of `ℕ → ℕ`, and
`s` is the projection of `⋂ₙ ⋃ₘ Aₙₘ × {σ ∈ S | σ n = m}`.

*Needs:* Mathlib `IsCompactSystem`, `MeasureTheory.AnalyticSet`, `countableInfClosure`,
`countableSupClosure`, `supClosure`, `StandardBorelSpace`, `NullMeasurableSet`, `PiNat.cylinder`;
Tau Ceti `TauCeti.MeasureTheory.Constructions.Polish.Capacitability`,
`TauCeti.MeasureTheory.Constructions.Polish.Analytic`,
`TauCeti.MeasureTheory.MeasurableSpace.Analytic`,
`TauCeti.MeasureTheory.MeasurableSpace.Projection`.

**Checks.**

- For a finite measure `μ`, the capacitable sets of `Measure.capacity μ` are exactly the
  `μ`-null-measurable sets.
- A set function `I` with `TauCeti.IsChoquetCapacity I` is a `Capacity` for the paving of closed
  sets. On a Polish space and for an analytic set `s`, `I s` is then both the supremum of `I` over
  the countable intersections of closed subsets of `s` (targets 3 and 5) and its supremum over the
  compact subsets of `s` (Tau Ceti's `IsChoquetCapacity.analyticSet_eq_biSup_isCompact`).

### 1.7 The début theorem and measurable sections

The début of a set `E ⊆ ι × Ω` is the first time of its section over `ω`. Tau Ceti proves the début
theorem: under the usual conditions the début of a progressive set is a stopping time
(`TauCeti.debut`, `isStoppingTime_debut`, `measurableSet_debut_lt`, Dellacherie–Meyer IV.50). This
section adds the universal measurability of the début of an analytic set, hitting times of
progressive processes, and the measurable section theorem: a measurable subset of `𝓨 × Ω`, with `𝓨`
standard Borel, has a measurable section defined almost everywhere on its projection.

**Definitions.** The début is Tau Ceti's `TauCeti.debut E ω`, the infimum in `WithTop ι` of the
section of `E` over `ω` (`⊤` if it is empty). The début after a time `n` is the début of
`E ∩ (Ici n × Ω)`. Progressive sets are the measurable sets of Tau Ceti's
`Filtration.progressive`.

**Targets.**

1. Débuts of analytic sets: if `E ⊆ ι × Ω` is analytic for the paving of measurable sets of
   `ι × Ω` (`ι` a second-countable conditionally complete linear order with its Borel σ-algebra),
   then `{debut E < s}` is null-measurable and the début is null-measurable for every s-finite
   measure (`IsPavingAnalytic.nullMeasurableSet_debut_lt`, `IsPavingAnalytic.nullMeasurable_debut`).
   When the section is closed, finite, or has `t` isolated from the right, the début is attained
   (`debut_mem_of_isClosed`, `debut_mem_set_of_finite`, `debut_eq_iff_of_nhdsGT_eq_bot`).
2. Progressive sets: traces on `Iio t × Ω`, `Ico s t × Ω` and `Icc s t × Ω` are measurable for the
   product with `𝓕 t`, sections at `t` are `𝓕 t`-measurable, intersections of progressive sets are
   progressive, and `{X ∈ s}` is progressive for a strongly progressive `X` and a measurable `s`
   (`ProgMeasurableSet.measurableSet_inter_Iio`, `ProgMeasurableSet.measurableSet_inter_Ico`,
   `ProgMeasurableSet.measurableSet_inter_Icc`, `ProgMeasurableSet.measurableSet_preimage_prodMk`,
   `ProgMeasurableSet.inter`, `MeasurableSet.progMeasurableSet_preimage`).
3. Hitting times: under the usual conditions for an s-finite measure, on an index of the
   conventions, the first entrance after `n` of a strongly progressive process into a measurable set
   is a stopping time, and so are Mathlib's `leastGE X r` and `leastGT X r`
   (`IsStronglyProgressive.isStoppingTime_hittingAfter`, `IsStronglyProgressive.isStoppingTime_leastGE`,
   `IsStronglyProgressive.isStoppingTime_leastGT`).
4. **Measurable section theorem.** Let `s ⊆ 𝓨 × Ω` be analytic for the paving of measurable sets
   (for instance measurable, or measurably analytic), `𝓨` a nonempty standard Borel space and `μ` an
   s-finite measure on `Ω`. There are a measurable `τ : Ω → 𝓨` and a measurable `A ⊆ Ω`, `μ`-almost
   everywhere equal to the projection of `s`, with `(τ ω, ω) ∈ s` for `ω ∈ A`
   (`IsPavingAnalytic.exists_measurable_section_left`, `_right`,
   `IsMeasurableAnalytic.exists_measurable_section_left`, `_right`,
   `MeasurableSet.exists_measurable_section_left`, `_right`). For `𝓨 = ℝ≥0` the section is a
   measurable `τ : Ω → WithTop ℝ≥0` with graph in `s` where finite and finite almost everywhere on
   the projection (`IsPavingAnalytic.exists_measurable_section_left_nnreal`, `_right_nnreal`, and
   the `MeasurableSet` versions).

**Route.** Target 1: `{debut E < s} = π(E ∩ (Iio s × Ω))`, analytic, with null-measurable projection
(§1.6, target 6); the début is determined by these sets for `s` in the countable `denseSet ι`.
Target 3: the hitting time is the début of the progressive set `{(t, ω) | n ≤ t, X t ω ∈ s}`; then
Tau Ceti's début theorem. Target 4 for `ℝ≥0`: with the capacity
`I = (μ.capacity).compFst` on `Ω × ℝ≥0` for the paving of measurable sets times compact intervals,
`I t = μ(projection of t)`; by Choquet's theorem (§1.6) the part of `s` over a set of measure close
to that of the projection contains a countable intersection of finite unions of products, whose
sections are compact, so its début is attained and null-measurable (target 1): a null-measurable
section on a set of at least half the remaining measure. Iterate on the part of `s` over the set
where the sections built so far are `⊤`, and take the infimum of the sequence; finally replace it by
a measurable version. For a standard Borel `𝓨`, embed `𝓨` measurably into `ℝ≥0` and apply the
`ℝ≥0` case to the image.

*Needs:* §0.1, §1.6; Mathlib `Function.hittingAfter`, `MeasureTheory.leastGE`,
`MeasureTheory.leastGT`, `IsStronglyProgressive`, `Filtration.IsComplete`,
`Filtration.IsRightContinuous`, `StandardBorelSpace`, `MeasurableEmbedding`; Tau Ceti
`TauCeti.Probability.Process.Debut`, `TauCeti.Probability.Process.Filtration.Progressive`.

**Checks.**

- On ℕ, the début of a progressive (that is, adapted) set is a stopping time for every filtration:
  the infimum is attained, and `{debut E ≤ n} = ⋃_{k ≤ n} {ω | (k, ω) ∈ E}`.
- Non-example: the conclusion `A =ᵐ[μ] π(s)` cannot be strengthened to `A = π(s)`: the projection
  of a Borel subset of `[0, 1] × [0, 1]` need not be Borel.

### 1.8 Section theorems

The optional (resp. predictable) section theorem: for an optional (resp. predictable) set `A` and
`ε > 0` there is a stopping (resp. predictable) time `τ` whose graph lies in `A` and with
`P(π(A)) ≤ P(τ < ∞) + ε`, where `π(A)` is the projection of `A` on `Ω`. They hold on an arbitrary
filtration with a finite measure, without the usual conditions, and both are instances of one
abstract section theorem for a class of random times with suitable stability properties
(He–Wang–Yan 4.5–4.8, Métivier 6.7). The main consequence: optional (resp.
predictable) processes which agree almost surely at every finite stopping (resp. predictable) time
are indistinguishable.

**Definitions.**

- `IsPreSectionClass V`, for a set `V` of random times: every `τ ∈ V` is measurable; `V` contains
  the constants `⊥` and `⊤`; it is stable under binary minimum and maximum, under countable
  suprema, and under the restriction of `σ` to `{σ < τ}` for `σ, τ ∈ V`.
- `IsSectionClass V`: `IsPreSectionClass V`, and moreover the restriction of `τ ∈ V` to the
  projection of `[[τ]] ∩ B` belongs to `V` for every set `B` of the σ-algebra generated by the
  intervals `[[σ, τ[[` with `σ, τ ∈ V`.

**Targets.**

1. Inner approximation: if a set algebra `𝒞` generates the σ-algebra and `μ` is finite, every
   measurable `A` contains a countable intersection `B` of elements of `𝒞` with `μ (A \ B) ≤ ε`
   (`IsSetAlgebra.exists_sInter_subset_measure_sdiff_le`, with `IsSetAlgebra.exists_sInter_eq_union`
   and `IsSetAlgebra.exists_sInter_eq_biUnion_range`).
2. Essential supremum: a nonempty set of measurable random times stable under countable suprema has
   an element almost surely larger than all its elements, for a finite measure
   (`exists_forall_ae_le_of_iSup_mem`).
3. For a pre-section class, the σ-algebra generated by its intervals `[[σ, τ[[` is contained in the
   product σ-algebra (`IsPreSectionClass.generateFrom_le_prod`, `IsSectionClass.generateFrom_le_prod`).
4. **Abstract section theorem** (index of the conventions, finite measure): for a section class `V`
   and `A` in the σ-algebra generated by its intervals `[[σ, τ[[`, and `ε > 0`, there is `T ∈ V` with
   `[[T]] ⊆ A` and `P(π(A)) ≤ P(T < ∞) + ε` (`IsSectionClass.exists_section`); for a pre-section
   class, the same holds if `V` is stable under the restrictions to sets `B` of that σ-algebra which
   almost surely contain the graph (`IsPreSectionClass.exists_section`).
5. Stopping times form a section class (`isSectionClass_isStoppingTime`; their intervals `[[σ, τ[[`
   generate `𝒪` by Tau Ceti's `optional_eq_generateFrom_Ico`); predictable times form a section
   class, and their intervals `[[σ, τ[[` generate `𝒫` (`isSectionClass_isPredictableTime`,
   `generateFrom_stochIco_eq_predictable`).
6. **Optional and predictable section theorems** (`exists_isStoppingTime_section`,
   `exists_isPredictableTime_section`).
7. Consequences: a set of the σ-algebra of a section class which meets the graph of every element of
   the class in an evanescent set is evanescent; for optional sets and stopping times, and for
   predictable sets and predictable times (`IsSectionClass.measure_snd_image_eq_zero`,
   `measure_snd_image_eq_zero_of_isStoppingTime`, `measure_snd_image_eq_zero_of_isPredictableTime`).
   Two processes with values in a metrizable space, measurable for that σ-algebra, which agree
   almost surely at every element of the class on `{τ < ∞}`, are indistinguishable; in particular
   two optional processes which agree at every stopping time, and two predictable processes which
   agree at every predictable time (`IsSectionClass.indistinguishable_of_stoppedValue`,
   `IsStronglyOptional.indistinguishable_of_stoppedValue`,
   `IsStronglyPredictable.indistinguishable_of_stoppedValue`, with
   `indistinguishable_of_measure_snd_image_eq_zero` and
   `measure_snd_image_stochGraph_inter_ne_eq_zero`).

**Route** (He–Wang–Yan 4.5–4.8). By the measurable section theorem (§1.7, `𝓨 = ι`), there are a
measurable `τ₀ : Ω → ι` and a measurable `A₀`, almost surely equal to `π(A)`, with
`(τ₀ ω, ω) ∈ A` on `A₀`. The image `μ` of `P` restricted to `A₀` by `ω ↦ (τ₀ ω, ω)` is a finite
measure on the σ-algebra generated by the intervals of `V`, which is generated by the set algebra of
finite unions of intervals `[[σ, τ[[` (stable under intersection by the stability of `V` under
`min`, `max` and restrictions to `{σ < τ}`). By target 1, `A` contains a countable intersection `B`
of such finite unions with `μ (A \ B) ≤ ε`. For such a `B`, there is `T ∈ V` below the début of `B`
whose graph is almost surely contained in `B`: instead of an essential supremum over `V`, maximize
the strictly monotone functional `U ↦ ∑_d w_d P(d < U)` over a countable set of points `d` with
positive weights `w_d`, among the elements of `V` below the début of `B`; the stability of `V`
under `max` and countable suprema gives a maximizer. Restricting `T` to the event where its graph
meets `B` gives the section, by the last property of a section class. None of the steps uses the
usual conditions or the completeness of the measure. Target 7: apply target 6 to
`{X ≠ Y}`, which is optional (resp. predictable).

*Needs:* §1.1, §§1.3–1.4, §1.7; Mathlib `IsSetAlgebra`, `MeasurableSpace.generateFrom`,
`Indistinguishable`, `stoppedValue`.

**Checks.**

- Non-example: on `ℝ≥0`, let `T` be a random time with a continuous law, `𝓕` the natural filtration
  of `1_{[[T, ∞[[}`, `X = 0` and `Y = 1_{[[T]]}`. Then `X t = Y t` almost surely for every
  deterministic `t`, but `X` and `Y` differ at the stopping time `T` and are not indistinguishable:
  agreement at fixed times does not suffice in target 7.
- On ℕ, the optional section theorem holds with `ε = 0`: the début of an optional set is a stopping
  time whose graph is in the set.

### 1.9 Foretellability of predictable times

A stopping time is foretellable if a sequence of stopping times announces it almost surely. For a
complete filtration foretellable times are predictable (§1.5). This section proves the converse
for a right-continuous filtration and a finite measure, through the abstract section theorem of
§1.8 applied to the class of foretellable times (He–Wang–Yan Lemma 4.15 and Theorem 4.16), and
deduces that under the usual conditions, for a finite measure, every predictable time has an
announcing sequence of stopping times (at every `ω`), so that the predictable times are exactly the
stopping times with an announcing sequence.

**Definitions.**

- `IsForetellable 𝓕 τ P`: `τ` is a stopping time, and there are stopping times `σ n` such that
  `σ · ω` announces `τ ω` for `P`-almost every `ω`.

**Targets.**

1. API: a stopping time with an announcing sequence is foretellable; a stopping time almost surely
   equal to a foretellable time is foretellable; a foretellable time has an announcing sequence
   nondecreasing at every `ω`; minima, maxima and countable suprema of foretellable times are
   foretellable; the constants `⊥`, `⊤`, the times equal to `d` on `A ∈ 𝓕 s` (`s < d`) or to `⊥` on
   `A ∈ 𝓕 ⊥` and `⊤` elsewhere, and the restriction to `A ∈ 𝓕 ⊥` of a foretellable time are
   foretellable (`IsAnnouncingSequence.isForetellable`, `IsForetellable.congr_ae`,
   `IsForetellable.exists_monotone`, `IsForetellable.min`, `IsForetellable.max`,
   `IsForetellable.iSup`, `isForetellable_const_bot`, `isForetellable_const_top`,
   `isForetellable_piecewise_coe_top`, `isForetellable_piecewise_bot_top`,
   `IsForetellable.piecewise_top_of_bot`).
2. Stationary decreasing limits (right-continuous filtration, finite measure): a stopping time
   almost surely equal to the minimum of countably many foretellable times, attained, is foretellable
   (`isForetellable_of_forall_le_of_exists_eq`); for foretellable `σ, τ`, the restriction of `σ` to
   `{σ < τ}` is foretellable (`IsForetellable.restrict_lt`).
3. For a complete filtration, foretellable times are predictable (`IsForetellable.isPredictableTime`).
4. The foretellable times form a pre-section class (§1.8), their intervals `[[σ, τ[[` generate a
   σ-algebra containing `𝒫` and contained in `𝒪` (`isPreSectionClass_isForetellable`,
   `predictable_le_generateFrom_isForetellable`, `generateFrom_isForetellable_le_optional`).
5. **Predictable times are foretellable** (right-continuous filtration, finite measure, index of the
   conventions) (`IsPredictableTime.isForetellable`). **Under the usual conditions, for a finite
   measure, every predictable time has an announcing sequence of stopping times**, and a stopping
   time is predictable iff it is
   foretellable iff it has an announcing sequence (`IsPredictableTime.exists_isAnnouncingSequence`,
   `isPredictableTime_iff_isForetellable`, `isPredictableTime_iff_exists_isAnnouncingSequence`).
   With §1.5, this completes the replacement of Tau Ceti's announced predictable times: under the
   usual conditions `IsPredictableTime 𝓕 τ ↔ HasAnnouncingSequence 𝓕 τ` for stopping times.

**Route** (He–Wang–Yan 4.15–4.16, with two changes for a general index). Target 2: choose
announcing sequences `σ n` of the times `T n`, and subsequences `m n k` such that the event that
`σ n (m n k)` is below a point `e j < T n` of `denseSet ι`, for some `j ≤ k`, has probability at most
`2^{-(n + k)}`; by the Borel–Cantelli lemma, `k ↦ inf_n σ n (m n k)` almost surely announces `τ`
(this replaces the distance `|e^{-s} - e^{-t}|` of `[0, ∞]` used in the reference; the infimum is a
stopping time by `IsStoppingTime.iInf'`, §0.4). For `restrict_lt`, first restrict `σ` to `{⊥ < σ}`,
which is in `𝓕 ⊥` (on a discrete index an announcing sequence of `τ` may stay at `⊥`); then the
restrictions of `σ` to `{σ ≤ ρ m}`, for `ρ` announcing `τ`, are foretellable and their minimum is
almost surely attained and equal to the restriction to `{σ < τ}`. Target 4: `𝒫` is generated by the
intervals of the constant times and of the times `d` on `A ∈ 𝓕 s`, `s < d`, which are foretellable.
Target 5: apply the pre-section theorem of §1.8 to `[[τ]]` with errors `2^{-k}`, in the σ-algebra
generated by foretellable intervals (which contains `[[τ]]` by target 4). The restriction hypothesis
of the pre-section theorem holds: for `B` in that σ-algebra (contained in `𝒪`) almost surely
containing the graph of a foretellable `T`, the restriction of `T` to the projection of `[[T]] ∩ B`
is a stopping time (§1.4, target 4) almost surely equal to `T`, hence foretellable. This gives
foretellable `S k` with graphs in `[[τ]]`; their infimum is almost surely `τ` and attained, so `τ` is foretellable by target 2.
Under completeness, change the announcing sequence on the exceptional null set (any announcing
sequence of times there, §1.5) to get an everywhere announcing sequence.

*Needs:* §0.1, §0.4, §1.4, §1.5, §1.8; Mathlib `Filtration.IsRightContinuous`,
`Filtration.IsComplete`, `MeasureTheory.measure_limsup_atTop_eq_zero`.

**Checks.**

- On ℕ, every predictable time has the announcing sequence `min (τ - 1) n` for every filtration and
  without a measure (§1.5, target 4); target 5 applies on ℕ and on `ℝ≥0` with the same statement.
- On `ℝ≥0` under the usual conditions, a stopping time is predictable iff it satisfies the
  definition of the replaced `TauCeti.IsPredictableTime`.

### 1.10 Accessible and totally inaccessible times

A stopping time is accessible if its graph is covered by the graphs of countably many predictable
times, and totally inaccessible if it meets the graph of every predictable time on an evanescent set.
Every stopping time splits, uniquely up to null sets, into an accessible part and a totally
inaccessible part (He–Wang–Yan IV §3, Métivier 7.3).

**Definitions.**

- `IsAccessibleTime 𝓕 τ`: `τ` is a stopping time and `[[τ]] ⊆ ⋃ₙ [[σ n]]` for some predictable
  times `σ n`.
- `IsTotallyInaccessibleTime 𝓕 τ P`: `τ` is a stopping time and `P {τ = σ < ∞} = 0` for every
  predictable time `σ`.

**Targets.**

1. Disjoint covers: a sequence of predictable times can be replaced by predictable times with
   pairwise disjoint graphs and the same union of graphs; the graph of an accessible time is covered
   by disjoint graphs of predictable times; predictable times are accessible
   (`exists_isPredictableTime_pairwise_disjoint_stochGraph`, `IsAccessibleTime.exists_pairwise_disjoint`,
   `IsPredictableTime.isAccessibleTime`).
2. The graph of a totally inaccessible time meets the graph of a predictable or accessible time in an
   evanescent set; a time both accessible and totally inaccessible is almost surely infinite; a
   stopping time whose graph lies in that of a totally inaccessible time is totally inaccessible
   (`IsTotallyInaccessibleTime.measure_snd_image_inter_stochGraph_eq_zero`,
   `IsTotallyInaccessibleTime.measure_snd_image_inter_eq_zero`,
   `IsTotallyInaccessibleTime.measure_ne_top_eq_zero_of_isAccessibleTime`,
   `IsTotallyInaccessibleTime.of_stochGraph_subset`).
3. **Decomposition**: for a stopping time `τ` and a finite measure, there is `A ∈ 𝓕_τ`,
   `A ⊆ {τ < ∞}`, with `τ_A` accessible and `τ_{Aᶜ}` totally inaccessible
   (`IsStoppingTime.exists_isAccessibleTime_isTotallyInaccessibleTime`); it is unique: two such
   events agree almost surely on `{τ < ∞}` (`measure_symmDiff_inter_eq_zero_of_isAccessibleTime`).
4. Countably many stopping times with disjoint graphs can be replaced by stopping times, each
   accessible or totally inaccessible, with disjoint graphs and the same union of graphs
   (`exists_accessible_or_totallyInaccessible_of_pairwise_disjoint`).

**Route.** Target 1: restrict the `n`-th time to the event where it differs from all the previous
ones; this event is in `𝓕_{σ n −}` by §1.3, target 4, so the restriction is predictable. Target 3:
let `S` be the set of the values `P(⋃ₙ {τ = σ n < ∞})` over sequences of predictable times; take a
sequence of families whose values tend to `sup S`, merge them into one countable family, and let `B`
be the union of the events `{τ = σ < ∞}` over it. Then `τ_B` is accessible, and if some predictable
`π` met `τ_{Bᶜ}` with positive probability, adding `π` to the family would exceed `sup S`.
Uniqueness: the accessible part of one decomposition meets the totally inaccessible part of the
other in a null set (target 2). Target 4: split each `T n` by target 3.

*Needs:* §1.1, §1.3; Mathlib `IsStoppingTime.measurableSpace`.

**Checks.**

- On ℕ every stopping time is accessible: its graph lies in the union of the graphs of the
  constant (predictable) times `n`; so there is no totally inaccessible time on ℕ except the times
  that are almost surely infinite.
- The stopping time of the non-example of §1.3 is accessible (its graph lies in the graphs of the
  constants `1` and `2`) but not predictable.

### 1.11 Exhausting the jumps of a càdlàg process

The jumps of a càdlàg adapted process are exhausted by the graphs of countably many stopping times
with disjoint graphs, each of which can be chosen accessible or totally inaccessible; for a
predictable càdlàg process they can be chosen predictable (Métivier 7.6–7.7, Jacod–Shiryaev I.1.32).
The tool is the sequence of successive débuts of a thin set, whose sections are finite on bounded
intervals. The jumps use the predecessor convention of §0.2, so on ℕ the exhaustion is by the
constant times.

**Definitions.**

- `nthDebut E n`, for `E ⊆ ι × Ω`: `nthDebut E 0` is the début of `E`, and `nthDebut E (n + 1)` is
  the début of `E ∩ ]]nthDebut E n, ∞[[`. When the sections of `E` are finite on bounded intervals,
  `nthDebut E n ω` is the `n`-th point of the section over `ω`, or `⊤`.

**Targets.**

1. A set of times whose intersections with every `Iic b` are finite has a least element when
   nonempty; the début is then attained (`Set.exists_isLeast_of_finite_inter_Iic`,
   `debut_bot_eq_of_isLeast`, `mem_of_debut_bot_eq`).
2. Successive débuts, for `E` with sections finite on bounded intervals: they are nondecreasing,
   strictly increasing while finite, belong to `E` when finite, exhaust `E`, and have pairwise
   disjoint graphs whose union is `E` (`nthDebut_succ_eq_top`, `mem_of_nthDebut_eq`,
   `nthDebut_lt_succ`, `nthDebut_le_succ`, `monotone_nthDebut`, `nthDebut_lt_of_lt`,
   `exists_nthDebut_eq`, `stochGraph_nthDebut_subset`, `pairwise_disjoint_stochGraph_nthDebut`,
   `iUnion_stochGraph_nthDebut`; for countably many disjoint sets,
   `pairwise_disjoint_stochGraph_nthDebut_prod`, `iUnion_stochGraph_nthDebut_prod`).
3. Under the usual conditions (s-finite measure): the successive débuts of a progressive set are
   stopping times; the début of a predictable set with sections finite on bounded intervals, and
   all its successive débuts, are predictable times (`isStoppingTime_nthDebut`,
   `stochGraph_debut_bot_eq`, `isPredictableTime_debut_bot`, `isPredictableTime_nthDebut`)
   (Métivier 4.16). Optional and predictable sets are progressive (§0.4, target 3; §1.4,
   target 2), so these apply to them.
4. **Exhaustion of thin sets**: under the usual conditions, a countable union of disjoint
   progressive (resp. predictable) sets with sections finite on bounded intervals is the disjoint
   union of the graphs of countably many stopping (resp. predictable) times
   (`exists_isStoppingTime_iUnion_eq`, `exists_isPredictableTime_iUnion_eq`).
5. The jump process `(t, ω) ↦ Δ (X · ω) t` of a strongly adapted càdlàg process is strongly
   progressive, and that of a strongly predictable process with left limits is predictable
   (`StronglyAdapted.isStronglyProgressive_jump`, `IsStronglyPredictable.isStronglyPredictable_jump`).
6. **Exhaustion of jumps** (usual conditions; values in a normed group): the jump set
   `{(t, ω) | Δ (X · ω) t ≠ 0}` of a strongly adapted càdlàg process is the disjoint union of the
   graphs of countably many stopping times (`exists_isStoppingTime_jumpSet_eq`, s-finite measure),
   which can be chosen each accessible or totally inaccessible
   (`exists_isStoppingTime_jumpSet_eq_of_accessible`, finite measure); it is covered by the disjoint
   graphs of countably many predictable times and of countably many totally inaccessible times whose
   graphs lie in the jump set (`exists_isPredictableTime_isTotallyInaccessibleTime_jumpSet`,
   Métivier 7.6); for a strongly predictable càdlàg process, the jump set is the disjoint union of the
   graphs of countably many predictable times (`exists_isPredictableTime_jumpSet_eq`, Métivier 7.7).
7. For a stopping time `T` and an `𝓕_T`-strongly measurable `ξ`, the process equal to `ξ` on
   `[[T]]` and to `0` elsewhere is optional (`isStronglyOptional_indicator_stochGraph`).

**Route.** Target 3, predictable case: the graph of the début is
`E ∩ (]]debut E, ∞[[)ᶜ`, a predictable set, so the début is predictable by
`isPredictableTime_iff_measurableSet_stochGraph` (§1.3). Target 6: partition the nonzero jumps by
the classes `{x ≠ 0, ⌊‖x‖⁻¹⌋ = k}` (norm in `((k + 1)⁻¹, k⁻¹]`); the corresponding subsets of the
jump set are progressive (target 5) and have sections finite on bounded intervals (§0.2, target
6); apply target 4. For the accessible version split each time by §1.10, target 4; for the covering
version, cover each accessible time by disjoint predictable graphs (§1.10, target 1) and make all the
graphs disjoint. Target 7: the preimage of a Borel set `U` is the graph of the restriction of `T` to
`{ξ ∈ U}`, union possibly the complement of `[[T]]`, both optional by §1.4.

*Needs:* §0.2, §0.4, §§1.2–1.4, §1.7, §1.10; Mathlib `IsStronglyProgressive`,
`Filtration.IsComplete`, `Filtration.IsRightContinuous`; Tau Ceti `TauCeti.Probability.Process.Debut`,
`TauCeti.Probability.Process.Filtration.Optional`.

**Checks.**

- On ℕ, the jumps of an adapted process are exhausted by the times equal to `n` on
  `{X n ≠ X (n - 1)}` and `⊤` elsewhere, which are accessible.
- Non-example (the jump set is not in general a union of predictable graphs): if `A ∈ 𝓕 1` is not in
  `𝓕_{1−}`, the adapted càdlàg process `1_A 1_{[1, ∞)}` jumps exactly on `{1} × A`, the graph of an
  accessible time which is not predictable; only the covering of target 6 holds with predictable
  times.
- Tau Ceti's `StronglyAdapted.stronglyMeasurable_optional_of_isCadlag` (adapted càdlàg processes
  are optional, on any filtration) is consistent with target 7: under the usual conditions
  `X = X₋ + ∑ₙ ΔX_{T n} 1_{[[T n]]}`, with `X₋` predictable (§1.2) and each term optional.

### 1.12 Simple processes and the elementary integral

Simple processes are the integrands of the elementary integral, and the generators of the
predictable σ-algebra. They take values in any real normed space `E`, with heights that are
strongly measurable rather than measurable, so that operator-valued integrands
(`E = L(F, G)`, which is not separable) are covered. A simple process is a *presentation*: the data
of finitely many rectangles and heights, not a process. Distinct presentations may define the same
process, and the algebraic operations act on the data. Most facts about simple processes are pure
algebra on presentations and need no measure. This section is the only place where simple
processes and the elementary integral are defined: the stochastic integrals of
SemimartingaleIntegration extend this one, and SemimartingaleIntegration §1.1 replaces Tau Ceti's
real, grid-based elementary integrands by simple processes.

**Definitions.**

- An *elementary predictable set* (`ElementaryPredictableSet 𝓕`) is the data of a set
  `B₀ ∈ 𝓕_⊥` (`setBot`), a finite set `I ⊆ ι × ι` of pairs `(s, t)` with `s ≤ t`, and for each
  `p = (s, t) ∈ I` a set `B_p ∈ 𝓕_s` (`set`), such that the rectangles `(s, t] × B_p`, `p ∈ I`,
  are pairwise disjoint. The set it describes (`ElementaryPredictableSet.toSet`, a coercion to
  `Set (ι × Ω)`) is `{⊥} × B₀ ∪ ⋃_{p ∈ I} (s_p, t_p] × B_p`. Special cases: the empty set
  (`ElementaryPredictableSet.empty`), `{⊥} × B₀` (`singletonBotProd`) and `(s, t] × B`
  (`IocProd`, which is empty when `t < s`).
- A *simple process* (`SimpleProcess E 𝓕`) is a structure with the following fields:
  - `valueBot : Ω → E`, the value at `⊥`, strongly measurable for `𝓕_⊥` and bounded by a constant;
  - `value : ι × ι →₀ (Ω → E)`, a finitely supported map from pairs of times to random variables,
    such that every `(s, t)` in its support satisfies `s ≤ t`, `value (s, t)` is strongly
    measurable for `𝓕_s`, and the heights are bounded by one constant, uniformly over the support
    and over `ω`.

  The process it defines (`SimpleProcess.toFun`, a coercion to `ι → Ω → E`) is
  `V_t(ω) = 1_{t = ⊥} valueBot(ω) + Σ_{(s, t') ∈ support} 1_{(s, t']}(t) value(s, t')(ω)`. The
  intervals of the support may overlap: on an overlap the heights add. Zero, negation, addition,
  subtraction and multiplication by a real scalar act componentwise on `valueBot` and on `value`
  (addition of finitely supported maps), which makes `SimpleProcess E 𝓕` a real vector space and
  the coercion to processes a linear map; this map is not injective. A simple process is called
  nonnegative (for `E = ℝ`) when `valueBot ≥ 0` and every height is `≥ 0`, a condition on the data.
- `SimpleProcess.ofNat W n` (index `ℕ`): the simple process with value `W 0` at `0` and height
  `W (k + 1)` on `(k, k + 1]` for `k < n`, for a sequence `W` with `W 0 ∈ 𝓕_0`, `W (k + 1) ∈ 𝓕_k`
  and `‖W k‖ ≤ C`.
- `SimpleProcess.ofGridSeq τ n a`: the simple process with value `0` at `⊥` and height `a j` on
  `(τ j, τ (j + 1)]` for `j < n`, for a nondecreasing grid `τ 0 ≤ … ≤ τ n` and heights `a j`
  bounded and strongly measurable for `𝓕_{τ j}`. (Repeated pairs `(τ j, τ (j + 1))` add their
  heights; empty intervals contribute nothing.)
- The *elementary integral* (`SimpleProcess.integral B V X`, notation `V ●[B] X`) of a simple
  process `V` with values in `E` against a process `X : ι → Ω → F`, for a continuous bilinear map
  `B : E →L[ℝ] F →L[ℝ] G` between real normed spaces, is
  `(V ●[B] X)_t(ω) = Σ_{(s, t') ∈ support} B(value(s, t')(ω), X_{t' ∧ t}(ω) − X_{s ∧ t}(ω))`.
  The value at `⊥` plays no role and the integral vanishes at `⊥`. Two special cases have their own
  notation: `V ●L X` (`SimpleProcess.integralEval`) for `V` with values in `E →L[ℝ] F` and `B` the
  evaluation, and `V ● X` for real `V` and `X` with `B` the multiplication.
- `SimpleProcess.map L V` (image by a continuous linear map `L`, applied to `valueBot` and to every
  height), `SimpleProcess.map₂ B V W` (the pointwise image of two simple processes by a continuous
  bilinear map: value `B(V_⊥, W_⊥)` at `⊥` and height `B(v, w)` on `(s ∨ s', t ∧ t']` for every
  pair of intervals `(s, t]`, `(s', t']` of `V` and `W` that meet), and `SimpleProcess.comp V W`
  (the case of composition of operator-valued simple processes).
- `ElementaryPredictableSet.indicator S e`: the simple process `1_S e`, with value
  `1_{B₀} e` at `⊥` and height `1_{B_p} e` on the interval of `p ∈ I`.
- `SimpleProcess.endTime W`: the largest right endpoint of the intervals of `W`.
  `SimpleProcess.restrictIoi W s hS`, for `S ∈ 𝓕_s`: the simple process `1_{(s, ∞) × S} W`, built
  as `map₂` of the scalar multiplication applied to `1_{(s, max s (endTime W)] × S}` and `W`.

**Targets.**

1. *Algebra.* `SimpleProcess E 𝓕` is a real vector space; the coercion to processes is additive and
   homogeneous (`SimpleProcess.coe_add`, `coe_sub`, `coe_neg`, `coe_smul`, `coe_zero`); the process
   of a simple process is bounded uniformly in `(t, ω)` (`SimpleProcess.coe_bounded`); every height
   `value p` is strongly measurable for `𝓕_{p.1}`, also off the support
   (`SimpleProcess.stronglyMeasurable_value`).
2. *Bilinearity of the integral.* `V ●[B] X` is linear in `V` and in `X`
   (`SimpleProcess.integral_add_left`, `integral_smul_left`, `integral_add_right`,
   `integral_smul_right` and the versions for `neg`, `sub`, `zero`); it vanishes at `⊥`
   (`integral_bot`) and when `X` is constant in time (`integral_const_right`); it is the finite sum
   `Σ_p B(value p, X_{p.2 ∧ t} − X_{p.1 ∧ t})` (`integral_apply_eq_sum`).
3. *Pathwise dependence.* `(V ●[B] X)_t(ω)` depends only on the path `s ↦ X_s(ω)` on `[⊥, t]`
   (`integral_apply_congr`, `integral_apply_congr_Iic`), does not see an additive term constant in
   time (`integral_apply_sub_const`), and is continuous in `X` for the pointwise convergence of
   paths (`tendsto_integral_apply`).
4. *Stopping.* For every random time `τ : Ω → WithTop ι` (no stopping-time hypothesis),
   `(V ●[B] X)^τ = V ●[B] X^τ` (`stoppedProcess_integral`) and
   `V ●[B] (1_{τ > ⊥} X^τ) = 1_{τ > ⊥} (V ●[B] X)^τ` (`integral_stopIndicator`).
5. *Measurability.* If every `X_t` is strongly measurable, so is every `(V ●[B] X)_t`
   (`stronglyMeasurable_integral`); if `X` is strongly adapted, so is `V ●[B] X`
   (`stronglyAdapted_integral`); if `X` has right-continuous paths (index with the order topology),
   so does `V ●[B] X` (`isRightContinuous_integral`).
6. *Images and associativity.* `⇑(map L V) = L ∘ ⇑V` and `map L V ●[B] X = V ●[B ∘ L] X`
   (`coe_map`, `integral_map`); `⇑(map₂ B V W)_t = B(V_t, W_t)` (`coe_map₂`), and `map₂` is
   symmetric up to `B.flip` (`map₂_swap`). **Associativity**: if `B₁(x, B₂(y, z)) = B₄(B₃(x, y), z)`
   for all `x, y, z`, then `V ●[B₁] (W ●[B₂] X) = map₂ B₃ V W ●[B₄] X` (`integral_assoc`); for
   operator-valued simple processes, `V ●L (W ●L X) = comp V W ●L X` (`integralEval_assoc`).
7. *Indicators.* `⇑(S.indicator e)` is the indicator of the set of `S` times `e`
   (`ElementaryPredictableSet.coe_indicator`), with the explicit integral
   `(1_S e ●[B] X)_t = Σ_{p ∈ I} 1_{B_p} B(e, X_{p.2 ∧ t} − X_{p.1 ∧ t})`
   (`integral_indicator_apply`); for real `X` with integrable values,
   `E[(1_S c ● X)_t] = Σ_{p ∈ I} ∫_{B_p} c (X_{p.2 ∧ t} − X_{p.1 ∧ t}) dP`
   (`integrable_integral_real`, `integral_integral_indicator`, `integral_integral_indicator_one`).
8. *Restriction.* `W` vanishes after `endTime W` and its integral is constant from `endTime W` on
   (`apply_eq_zero_of_endTime_lt`, `integral_min_of_endTime_le`);
   `(1_{(s, ∞) × S} W)_t = 1_{ω ∈ S, s < t} W_t` (`restrictIoi_apply`) and
   `(1_{(s, ∞) × S} W ●[B] X)_t = 1_S ((W ●[B] X)_t − (W ●[B] X)_{t ∧ s})` (`integral_restrictIoi`).
   These need `ι` conditionally complete.
9. *Normal form.* If no endpoint of an interval of `V` lies in the open interval `(u', u)`, then
   `V` is constant on `(u', u]` (`SimpleProcess.apply_eq_of_mem_Ioc`), `V_u` is strongly measurable
   for `𝓕_{u'}` when `u' < u` (`stronglyMeasurable_apply_of_notMem_Ioo`), and
   `(V ●[B] X)_u − (V ●[B] X)_{u'} = B(V_u, X_u − X_{u'})`
   (`integral_apply_sub_integral_apply`). Consequently, if `u₀ < u₁ < … < u_m` are the endpoints of
   the intervals of `V`, the simple process with value `V_⊥` at `⊥` and height `V_{u_k}` on
   `(u_{k−1}, u_k]` has the same process as `V` and pairwise disjoint intervals (the *disjoint
   normal form*), and the elementary integral depends only on the process: if `⇑V = ⇑W` then
   `V ●[B] X = W ●[B] X` for every `X`.
10. *Predictability.* The set of an elementary predictable set is predictable
    (`ElementaryPredictableSet.measurableSet_predictable`); every simple process is strongly
    predictable (`SimpleProcess.isStronglyPredictable`). If `atTop` is countably generated on `ι`
    (true for every index of the conventions: a countable dense set is cofinal), the elementary
    predictable sets generate the predictable σ-algebra (`generateFrom_eq_predictable`), and for a
    nontrivial `E` with a Borel σ-algebra in which points are measurable, the σ-algebra generated by
    all simple processes `(t, ω) ↦ V_t(ω)` is the predictable σ-algebra
    (`SimpleProcess.iSup_comap_eq_predictable`).
11. *Grid constructors.* On `ℕ`, `(ofNat W n ●[B] X)_i = Σ_{k < n, k < i} B(W_{k+1}, X_{k+1} − X_k)`
    (`integral_ofNat_apply`; real forms `integral_real_ofNat`, `integral_real_ofNat_apply`,
    `integral_real_ofNat_apply_self`). For `ofGridSeq`: `⇑(ofGridSeq τ n a)` is Tau Ceti's
    `TauCeti.Finance.simpleHolding τ n a` and `ofGridSeq τ n a ● X` is
    `TauCeti.Finance.simpleGains τ n a X`.

**Route.** Target 6: expand both sides as double sums over the intervals `p` of `V` and `q` of `W`;
each term is `B₄(B₃(v, w), ·)` applied to the increment of `X` over the intersection
`(p.1 ∨ q.1, p.2 ∧ q.2]` when the intervals meet, and to `0` otherwise. Target 10: a predictable
rectangle `(t, ∞) × B` is the countable union of the `(t, u_n] × B` along a sequence `u_n → ∞`;
for the σ-algebra generated by simple processes, an elementary predictable set `S` is the preimage
of `{e}` under `1_S e` for `e ≠ 0`. Target 9: on `(u', u]` every interval of `V` either contains
`(u', u]` or is disjoint from it.

*Needs:* §1.1, §1.2; Mathlib `MeasureTheory.Filtration.predictable`,
`MeasureTheory.IsStronglyPredictable`,
`MeasureTheory.measurableSpace_le_predictable_of_measurableSet`, `MeasureTheory.stoppedProcess`,
`Finsupp`; Tau Ceti `TauCeti.Probability.Finance.SimpleStrategy.Basic`.

**Checks.**

- On `ℝ≥0`, the presentations `V = 1_{(0, 1]} + 1_{(1, 2]}` and `W = 1_{(0, 2]}` (real heights
  `1`) are different elements of `SimpleProcess ℝ 𝓕` with the same process, and
  `(V ● X)_t = (W ● X)_t = X_{t ∧ 2} − X_0`: the coercion is not injective, the integral is
  well defined on processes (target 9).
- On `ℝ≥0`, `V = 2 · 1_{(1, 3]}` has `(V ● X)_t = 2 (X_{t ∧ 3} − X_{t ∧ 1})`: at `t = 1` the process
  is `0` and the integral is `0`; a closed-interval convention `[1, 3]` would give the process the
  value `2` at `t = 1`. A right-endpoint measurability convention (height `𝓕_3`-measurable) would
  admit the bounded `V = sign(B_3 − B_1) 1_{(1, 3]}` for a Brownian motion `B`, whose "integral"
  `|B_3 − B_1|` has mean `2/√π`, not `0`: measurability at the left endpoint is what makes the
  elementary integral of a martingale a martingale (SemimartingaleIntegration §1.1).
- On `ℕ`, `ofNat W n ● X` at time `i` is the discrete martingale transform
  `Σ_{k < min n i} W_{k+1} (X_{k+1} − X_k)` (target 11, `integral_real_ofNat_apply`).
- On `ℕ`, for stopping times `σ` and `τ ≤ n`, the stochastic interval `]]σ, τ]]` is the set of the
  elementary predictable set `⋃_{i < n} (i, i + 1] × {σ ≤ i < τ}`
  (`stochIoc.exists_elementaryPredictableSet`).

## Layer 2: Martingales on a general time set

This layer develops continuous-time martingale theory on an index of the conventions: optional
sampling and Doob's inequalities, martingales with values in a Banach space with the
Radon–Nikodym property, uniform integrability and closed martingales, quasimartingales and the
càdlàg modifications of real quasimartingales and of Banach-valued martingales, localization,
local martingales and locally square-integrable martingales, and the classes D and DL. No
statement assumes a densely ordered index or the absence of a last time, so every target
specializes to `ℕ`, where most of them are classical discrete-time facts, as well as to `ℝ≥0` and
to closed intervals. The tools from Layers 0–1 are the discrete approximations of stopping times
from above (§0.1), left limits and jumps (§0.2), stopped processes and `1_{τ > ⊥} X^τ` (§1.1),
predictable processes (§1.2) and the début theorem (§1.7). Several Tau Ceti martingale files prove
results of this layer for time `ℝ≥0` only, or assume a densely ordered index; the section that
builds the general tool restates each of them at the general index and names the declarations it
replaces. Tau Ceti's general martingale library (Doob's maximal and `Lᵖ` inequalities,
countable-range optional sampling, classes D and DL, localization on raw filtrations, local
martingales in the form `Locally (fun Y ↦ Martingale Y 𝓕 P)`) is used as it is.

### 2.1 Optional sampling and maximal inequalities

On an index of the conventions every stopping time is the decreasing limit of stopping times with
countable range (§0.1), and optional sampling at countable-range stopping times is Mathlib's and
Tau Ceti's. This section passes to the limit: for right-continuous martingales with values in a
real Banach space by uniform integrability of the approximating values, and for right-continuous
real submartingales by a truncation argument. Tau Ceti proves optional sampling for
right-continuous martingales on `ℝ≥0` only (through dyadic ceilings), and no submartingale version
at all; the general statements below replace it. Doob's maximal and `Lᵖ` inequalities on a finite
horizon `[⊥, T]` are Tau Ceti's (`TauCeti.Probability.Martingale.MaximalInequality.Lp`, already at
the general index); the
section adds their forms over all times, the pathwise upcrossing tools used in §2.4, and basic
operations on martingales. Banach-valued martingales enter the submartingale results through their
norms.

Throughout, `ι` is a linear order with a least element `⊥`, second countable for its order
topology (every index of the conventions is), `P` is finite, `E` is a real Banach space.

**Targets.**

1. *Discrete approximation.* Let `X` be an `E`-valued martingale, `τ` a stopping time bounded by
   `t`, and `(τ_n)` a discrete approximation of `τ` from above (§0.1), truncated at `t`. Then
   `X_{τ_n} = E[X_t | 𝓕_{τ_n}]` a.s., the family `(X_{τ_n})_n` is uniformly integrable, and if the
   paths of `X` are almost surely right-continuous, `X_{τ_n} → X_τ` almost surely (§0.4, target 4)
   and in `L¹`; if
   moreover `X_t ∈ Lᵖ` for some `1 ≤ p < ∞`, the convergence holds in `Lᵖ`
   (`stoppedValue_ae_eq_condExp_discreteApproxSequence_of`,
   `uniformIntegrable_stoppedValue_discreteApproxSequence`,
   `tendsto_eLpNorm_stoppedValue_of_discreteApproxSequence`; the `Lᵖ` case by Vitali's theorem,
   since `‖X_{τ_n}‖^p ≤ E[‖X_t‖^p | 𝓕_{τ_n}]`). These replace Tau Ceti's
   `Martingale.stoppedProcess_dyadicCeilTime_ae_eq_condExp` and
   `Martingale.tendsto_eLpNorm_stoppedProcess_dyadicCeilTime`.
2. *Optional sampling for martingales* (He–Wang–Yan, Chapter II). Let `X` be an `E`-valued
   martingale which is strongly progressive with almost surely right-continuous paths (an adapted
   process with right-continuous paths is strongly progressive). For stopping times `σ, τ` with
   `τ ≤ n`: `X_τ = E[X_n | 𝓕_τ]` a.s. (`Martingale.stoppedValue_ae_eq_condExp_of_le_const'`),
   `X_{τ ∧ σ} = E[X_τ | 𝓕_σ]` a.s. (`Martingale.stoppedValue_min_ae_eq_condExp'`), and
   `E[X_τ | 𝓕_t] = X^τ_t` a.s. (`Martingale.condExp_stoppedValue_ae_eq_stoppedProcess`). For every
   stopping time `τ`, the stopped process `X^τ` and the process `1_{τ > ⊥} X^τ` are martingales
   (`Martingale.stoppedProcess`, `Martingale.stoppedProcess_indicator`). Without any
   progressivity, almost sure right continuity alone gives `E[X^τ_t] = E[X_⊥]` for every `t`.
   These statements replace Tau Ceti's
   `Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_ae_isRightContinuous`,
   `Martingale.stoppedValue_ae_eq_condExp_of_le_of_ae_isRightContinuous`,
   `Martingale.stoppedProcess_of_ae_isRightContinuous`,
   `Martingale.stoppedProcess_indicator_of_ae_isRightContinuous`,
   `Martingale.stoppedProcess_of_isRightContinuous`,
   `Martingale.integral_stoppedProcess_eq_of_ae_isRightContinuous` and
   `Martingale.integral_stoppedProcess_eq_zero_of_ae_isRightContinuous` (time `ℝ≥0`); the variants
   of these for continuous paths (`Martingale.stoppedProcess_of_continuous`,
   `Martingale.integral_stoppedProcess_eq_of_ae_continuous`,
   `Martingale.integral_stoppedProcess_eq_zero_of_ae_continuous`) are removed, as special cases.
3. *Real submartingales at bounded stopping times.* Let `X` be a real submartingale and `τ ≤ k` a
   stopping time. If `τ` has countable range, or if the paths of `X` are right-continuous, then
   `X_τ` is integrable and `E|X_τ| ≤ 2 E[X_k⁺] − E[X_⊥]`
   (`Submartingale.integrable_stoppedValue_of_countable_range`,
   `Submartingale.integral_abs_stoppedValue_le_of_countable_range`,
   `Submartingale.integrable_stoppedValue_of_approximable`,
   `Submartingale.integral_abs_stoppedValue_le_of_approximable`). For `τ` with values in a finite
   set, `E[X_⊥] ≤ E[X_τ]` (`Submartingale.integral_bot_le_integral_stoppedValue_of_mem_finset`),
   and for countable range `E[(X_τ)⁺] ≤ E[X_k⁺]`
   (`Submartingale.lintegral_ofReal_stoppedValue_le_of_countable_range`).
4. *Uniform integrability below.* The values of a real submartingale bounded from below by a
   constant at stopping times with countable range bounded by `t` are uniformly integrable
   (`Submartingale.uniformIntegrable_stoppedValue_of_countable_range`). The lower bound cannot be
   removed (Checks).
5. *Optional sampling for real submartingales.* Let `X` be a real submartingale with
   right-continuous paths and `τ ≤ t` a stopping time. For `C ∈ 𝓕_s` with `s ≤ τ` on `C`,
   `∫_C X_s ≤ ∫_C X_τ` (`Submartingale.setIntegral_le_setIntegral_stoppedValue`); for
   `C ∈ 𝓕_τ`, `∫_C X_τ ≤ ∫_C X_t` (`Submartingale.setIntegral_stoppedValue_le_setIntegral`); for
   stopping times `σ, τ` with `τ` almost surely bounded, `X_{τ ∧ σ} ≤ E[X_τ | 𝓕_σ]` a.s.
   (`Submartingale.setIntegral_stoppedValue_min_le`,
   `Submartingale.stoppedValue_min_ae_le_condExp`). The stopped process `X^τ` and the process
   `1_{τ > ⊥} X^τ` are submartingales for every stopping time `τ`
   (`Submartingale.stoppedProcess_of_approximable`, `Submartingale.stoppedProcess_indicator`).
6. *Ordered Banach spaces in discrete time.* On `ℕ`, for a submartingale with values in a
   separable ordered real Banach space (closed order, ordered module), a σ-finite filtration and
   stopping times `σ, τ` with `τ` almost surely bounded: `X_{τ ∧ σ} ≤ E[X_τ | 𝓕_σ]` a.s.
   (`Submartingale.stoppedValue_min_ae_le_condExp_nat`), and the reverse inequality for
   supermartingales (`Supermartingale.condExp_ae_le_stoppedValue_min_nat`).
7. *Banach values through the norm.* The norm of a nonnegative submartingale with values in a
   Banach lattice (solid norm) is a real submartingale (`Submartingale.norm_of_nonneg`); if its
   paths are right-continuous, `‖X_T‖ ≤ E[‖X_t‖ | 𝓕_T]` a.s. for every stopping time `T`
   almost surely bounded by `t` (`Submartingale.norm_stoppedValue_ae_le_condExp`, target 5 for
   `‖X‖`). For a Banach-valued martingale, `‖X‖` is a submartingale (Tau Ceti
   `Martingale.norm`).
8. *Doob's inequalities over all times.* For a nonnegative real submartingale `Y` with
   right-continuous paths and `p > 1`,
   `E[(sup_t Y_t)^p] ≤ (p/(p−1))^p sup_t E[Y_t^p]` (`lintegral_iSup_ofReal_rpow_le`), and for an
   `E`-valued martingale `X` with right-continuous paths,
   `E[(sup_t ‖X_t‖)^p] ≤ (p/(p−1))^p sup_t E[‖X_t‖^p]` (`integral_iSup_norm_rpow_le`), both in
   `ℝ≥0∞`. The suprema over `t ≤ T`, and over all `t`, of a family of measurable functions with
   right-continuous paths are measurable (`measurable_biSup_Iic_of_rightContinuous`,
   `measurable_iSup_of_rightContinuous`).
9. *Pathwise upcrossings* (discrete time, for Mathlib's `upperCrossingTime`,
   `lowerCrossingTime`, `upcrossingStrat`, `upcrossingsBefore`). The crossing times and the number
   of upcrossings of `[a, b]` depend only on the events `{f ≤ a}` and `{b ≤ f}`
   (`upperCrossingTime_congr`, `lowerCrossingTime_congr`, `upcrossingStrat_congr`,
   `upcrossingsBefore_congr`); the upcrossing strategy takes the values `0` and `1`
   (`upcrossingStrat_eq_zero_or_one`); for `a < b`,
   `(b − a) U_N(a, b) ≤ Σ_{k<N} C_k (f_{k+1} − f_k) + (a − f_N)⁺` with no assumption on `f_N`
   (`mul_upcrossingsBefore_le_sum_add_posPart`); `m ≤ U_N(a, b)` iff there are `2m` increasing
   times below `N` at which `f` is alternately `≤ a` and `≥ b`
   (`le_upcrossingsBefore_of_alternating`, `exists_alternating_of_le_upcrossingsBefore`); and
   reaching the levels, rather than crossing them strictly, adds an upcrossing
   (`upcrossingsBefore_lt_of_exists_upcrossing'`).
10. *Operations.* For a continuous convex `φ : E → ℝ` and a martingale `X` with `φ(X_t)`
    integrable, `φ(X)` is a submartingale (`Martingale.submartingale_convex_comp`, from Mathlib's
    `ConvexOn.map_condExp_le`); likewise for a nondecreasing continuous convex `φ` and a
    submartingale (`Submartingale.monotone_convex_comp`). An adapted integrable real process with
    nondecreasing paths is a submartingale (`submartingale_of_monotone`). For `G ∈ 𝓕_⊥`,
    `1_G X` is a submartingale when `X` is (`Submartingale.indicator`; the martingale case is Tau
    Ceti's `Martingale.indicator`). If `A − B` is a martingale, `A_j − A_i` and `B_j − B_i` have
    the same integral on every `F ∈ 𝓕_i` (`Martingale.setIntegral_sub_eq`).

**Route.** Target 2: by target 1 and the countable-range theorem (Mathlib
`Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_countable_range`, Tau Ceti
`CountableStopping`), `X_{τ_n ∧ σ_n} = E[X_{τ_n} | 𝓕_{σ_n}]`; the `L¹` limit of the left side is
`X_{τ ∧ σ}`, and conditioning on `𝓕_σ ⊆ 𝓕_{σ_n}` gives the identity; `X_τ` is
`𝓕_τ`-measurable by strong progressivity. The stopped process is adapted and its martingale
identity is the case of the two stopping times `t ∧ τ` and `s`. Target 3: for finite range, induction
on the range gives `E[X_⊥] ≤ E[X_τ]` and `E[(X_τ)⁺] ≤ E[X_k⁺]`, hence the `L¹` bound; for countable
range, approximate `τ` by the times `ρ_m` equal to `τ` where `τ` lies in the first `m` values and
to `k` elsewhere (stopping times by `IsStoppingTime.piecewise_preimage_const_of_countable_range`,
`IsStoppingTime.exists_seq_mem_finset_of_countable_range`) and use Fatou; for right-continuous
paths, approximate from above (§0.1) and use Fatou again. Target 4: `X_ρ` is dominated by the
values at `ρ` of the martingale `E[|X_t| + |c| | 𝓕_·]` minus `c`, whose values at countable-range
times are uniformly integrable (Tau Ceti `CountableStopping`). Target 5: first finite range (the
discrete theorem), then countable range by dominated convergence along `ρ_m`, then for `X`
bounded below by target 4 and the discrete approximation from above, and finally in general by
the truncations `X ∨ (−m)` (submartingales bounded below) and monotone convergence in `m`; the
conditional form follows from the set-integral forms, and the stopped process from the conditional
form at `s` and `t ∧ τ`. Target 8: monotone convergence along a cofinal sequence in Tau Ceti's
finite-horizon inequalities.

*Needs:* §0.1, §0.4, §1.1; Mathlib
`Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_countable_range`,
`Submartingale.stoppedProcess`, `upcrossingsBefore`, `upcrossingStrat`, `ConvexOn.map_condExp_le`,
`UniformIntegrable`; Tau Ceti `TauCeti.Probability.Martingale.Basic`,
`TauCeti.Probability.Martingale.CountableStopping`,
`TauCeti.Probability.Martingale.OptionalSampling`,
`TauCeti.Probability.Martingale.MaximalInequality.Basic`,
`TauCeti.Probability.Martingale.MaximalInequality.Lp`, `TauCeti.Probability.Martingale.LpLimit`,
`TauCeti.MeasureTheory.Function.ConditionalExpectation.UniformIntegrable`.

**Checks.**

- On `ℕ` the discrete approximation of `τ` may be taken constant equal to `τ`, and targets 2 and
  5 are the countable-range theorems.
- Right continuity cannot be dropped from target 2. Let `U` be uniform on `[0, 1]`, `𝓕_t = σ(U)`
  for all `t ∈ ℝ≥0` and `X_t = 1_{t = U}`. Each `X_t` vanishes a.s., so `X` is a martingale, but
  its paths are not right-continuous at `U`, and the process stopped at the stopping time `U` is
  `1_{U ≤ t}`, whose expectation `min t 1` is not constant.
- The lower bound in target 4 cannot be dropped. On the index `ℕ ∪ {∞}` (an index of the
  conventions with a last time), with Lebesgue measure on `[0, 1]`, let
  `X_j = −2^j 1_{[0, 2^{−j})}` for `j ∈ ℕ`, `X_∞ = 0`, and let `𝓕` be the natural filtration.
  `X` is a submartingale with right-continuous paths, the constant times `j ≤ ∞` are bounded
  stopping times, and `E|X_j| = 1` while `X_j → 0` a.s.: the family `(X_j)` is bounded in `L¹`,
  as target 3 requires, but not uniformly integrable.

### 2.2 Martingales in spaces with the Radon–Nikodym property

A Banach-valued martingale bounded in `L¹` need not converge, and a uniformly integrable one need
not be closed: both hold exactly when the space has the Radon–Nikodym property. This section fixes
the notion, adds the instances used by Hilbert-valued martingales and products, and proves that
uniformly integrable martingales indexed by any directed set are closed.

**Definition.** The Radon–Nikodym property of a real normed space `E` is Tau Ceti's
`TauCeti.HasRNP E` (BochnerSpaces §7.2): every `E`-valued vector measure of finite variation on
`[0, 1]` whose variation is absolutely continuous with respect to Lebesgue measure has a
Bochner-integrable density. By BochnerSpaces §7.5 (`TauCeti.hasRNP_iff_finite_measures`,
`TauCeti.HasRNP.hasRNPWith`) it is equivalent to the same property for every finite, or every
σ-finite, measure on a measurable space in any universe, and it implies completeness
(`TauCeti.HasRNP.completeSpace`). It is used as an explicit hypothesis `(hE : TauCeti.HasRNP E)`.
Statements about Hilbert-valued processes need no such hypothesis: they obtain it from target 1.

**Targets.**

1. *Hilbert spaces.* A complete real or complex inner product space `H` is reflexive: the
   canonical map `NormedSpace.inclusionInDoubleDual` is onto (Riesz representation). Hence
   `TauCeti.HasRNP H`, by Tau Ceti's `hasRNP_of_surjective_inclusionInDoubleDual`
   (`InnerProductSpace.isReflexive`, `InnerProductSpace.hasRNP`).
2. *Products and embeddings.* If `E` and `F` have the Radon–Nikodym property, so do `E × F`,
   `WithLp p (E × F)` and, for a finite family, `Π i, G i` and `PiLp p G` (`p ≥ 1`); a Banach space
   which embeds into a space with the property by a continuous linear map bounded below has it
   (`HasRNP.prod`, `.withLpProd`, `.pi`, `.piLp`, `.of_antilipschitzWith`).
   `ℝ`, `ℂ` (Tau Ceti `hasRNP_rclike`), finite-dimensional spaces (`HasRNP.of_finiteDimensional`),
   reflexive spaces (`hasRNP_of_surjective_inclusionInDoubleDual`), closed subspaces
   (`HasRNP.submodule`), continuous linear equivalences (`ContinuousLinearEquiv.hasRNP_iff`) and
   separable determination (`hasRNP_iff_forall_isSeparable`) are Tau Ceti's.
3. *Dominated vector measures.* Let `E` have the Radon–Nikodym property, `μ` a finite measure on
   a measurable space in any universe, and `ν` an `E`-valued vector measure with `‖ν(s)‖ ≤ μ(s)`
   for every measurable `s`. Then `ν = μ.withDensityᵥ f` for a strongly measurable `f` with
   `‖f(ω)‖ ≤ 1` for every `ω` (`HasRNP.exists_withDensityᵥ_eq_of_forall_enorm_le`).
4. *Closed martingales* (Diestel–Uhl, *Vector measures*). Let `ι` be a nonempty directed preorder, `P`
   finite, `E` a Banach space with the Radon–Nikodym property and `X` a uniformly integrable
   `E`-valued martingale. There is an integrable `Z`, strongly measurable for `⨆_i 𝓕_i`, with
   `X_i = E[Z | 𝓕_i]` a.s. for every `i`
   (`Martingale.exists_ae_eq_condExp_of_uniformIntegrable`).

**Route.** Target 1: the Riesz map `H → H*` is a conjugate-linear isometric bijection, so every
functional on `H*` is evaluation at a point. Target 3: Tau Ceti's density `g` satisfies
`‖∫_s g dμ‖ ≤ μ(s)` for every `s`; testing against a countable family of norming functionals of the
separable closed span of the range of `g` gives `‖g‖ ≤ 1` a.e., and `g` is changed on a null set.
Target 4: after trimming, `𝓕_∞ = ⨆_i 𝓕_i` is the whole σ-algebra. For `s ∈ 𝓕_i` the integral
`∫_s X_j` does not depend on `j ≥ i`; the sets of `⋃_i 𝓕_i` approximate every set of `𝓕_∞` in
measure, so uniform integrability makes `(∫_s X_i)_i` Cauchy for every measurable `s`. The limits
`ν(s)` form a vector measure (countable additivity from uniform integrability) of variation at most
`sup_i E‖X_i‖`, absolutely continuous with respect to `P`; a density `Z` of `ν` (Radon–Nikodym
property) closes `X`. On an index with a countable cofinal sequence, the case of a sequence is
BanachValuedMartingales §4.3, and the tower property gives the general case.

Lévy's upward theorem for Banach-valued integrable functions, `E[g | 𝓕_n] → E[g | ⨆_n 𝓕_n]` in
`L¹`, and in `Lᵖ` for `g ∈ Lᵖ`, `1 ≤ p < ∞`, is Tau Ceti's `MemLp.tendsto_eLpNorm_condExp`
(BanachValuedMartingales §4.1); §2.3 uses it in `L¹` along cofinal sequences.

*Needs:* BochnerSpaces §7.2, §7.5; BanachValuedMartingales §4.1, §4.3; Mathlib
`NormedSpace.inclusionInDoubleDual`, `InnerProductSpace.toDual`, `MeasureTheory.VectorMeasure`,
`MeasureTheory.Measure.withDensityᵥ`, `UniformIntegrable`; Tau Ceti
`TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.Basic`,
`TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.Universal`,
`TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.Reflexive`,
`TauCeti.Probability.Martingale.Convergence`,
`TauCeti.Probability.Martingale.Convergence.RadonNikodym`.

**Checks.**

- Target 4 fails without the Radon–Nikodym property. On `[0, 1]` with Lebesgue measure and the
  dyadic filtration, let `X_n(ω) = 2^n 1_{I_n(ω)} ∈ L¹([0, 1])`, with `I_n(ω)` the dyadic interval
  of length `2^{−n}` containing `ω`. Then `X` is an `L¹([0, 1])`-valued martingale with
  `‖X_n(ω)‖ = 1`, hence uniformly integrable, but `‖X_{n+1}(ω) − X_n(ω)‖ = 1` for all `n, ω`, so
  `X` converges nowhere and is not closed (a closed martingale converges in `L¹` by Lévy's upward
  theorem).
- For `ι = ℕ` and `E = ℝ`, target 4 is Mathlib's closure of uniformly integrable martingales by
  their limit (`Submartingale.tendsto_eLpNorm_one_limitProcess`,
  `Martingale.ae_eq_condExp_limitProcess`).

### 2.3 Uniform integrability

This section collects the uniform integrability API used throughout the theory and the
convergence of closed and of uniformly integrable martingales on an index of the conventions:
almost sure convergence of the paths, the limit `X_∞` (Mathlib's `Filtration.limitProcess`), and
optional sampling at stopping times which may take the value `⊤`, where the stopped value is
`X_∞` (`Filtration.stoppedValue'`, §1.1).

**Targets.**

1. *Algebra of uniform integrability.* Sums, differences and negatives of uniformly integrable
   families (`p ≥ 1`) are uniformly integrable (`UniformIntegrable.add`, `.sub`, `.neg`); a family
   is uniformly integrable iff the family of norms is, the converse for families whose members are
   a.e. strongly measurable (`UniformIntegrable.norm`, `uniformIntegrable_iff_norm`); reindexing
   preserves it (`UniformIntegrable.comp`); a uniformly integrable family is bounded in `Lᵖ`
   (`UniformIntegrable.exists_eLpNorm_le`), and a uniformly integrable family in the
   measure-theoretic sense bounded in `Lᵖ` is uniformly integrable
   (`UnifIntegrable.toUniformIntegrable`).
2. *Domination.* A family of a.e. strongly measurable functions each of which is dominated a.e. by a
   member of a uniformly integrable family is uniformly integrable
   (`uniformIntegrable_of_dominated`); so is a family dominated by one function of `Lᵖ`,
   `1 ≤ p < ∞` (`uniformIntegrable_of_dominated_singleton`; for `p = ∞` the constant `1` on `[0, 1]`
   is a counterexample), or by one `ℝ≥0∞`-valued function of finite integral
   (`uniformIntegrable_of_dominated_enorm_singleton`); and, for `P` finite, a real family bounded
   below by a constant and bounded above by conditional expectations `E[g | 𝓜_i]` of one integrable
   `g` (`uniformIntegrable_of_le_condExp`).
3. *Tails.* On a finite measure space, for a family of a.e. strongly measurable functions (and,
   for the integral forms, of integrable functions), uniform integrability in `L¹` is equivalent to
   `sup_k E[‖X_k‖ 1_{‖X_k‖ > c}] → 0` as `c → ∞`, with strict or non-strict inequalities, in
   `eLpNorm` or integral form, and for nonnegative families with `X_k` in place of `‖X_k‖`
   (`uniformIntegrable_iff'`, `uniformIntegrable_iff_tendsto_iSup_eLpNorm_indicator_norm`,
   `uniformIntegrable_iff_tendsto_nnReal_iSup_setIntegral_norm`,
   `uniformIntegrable_iff_tendsto_nnReal_iSup_setIntegral_of_nonneg`).
4. *Conditional expectations.* For a uniformly integrable family `(X_i)` with values in a Banach
   space and any family of sub-σ-algebras `(𝓜_k)`, the doubly indexed family `E[X_i | 𝓜_k]` is
   uniformly integrable (`UniformIntegrable.condExp'`, `UniformIntegrable.condExp`); for one
   integrable function this is Tau Ceti's `MemLp.uniformIntegrable_condExp`.
5. *Vitali for set integrals.* For `P` finite, if a uniformly integrable sequence converges a.e. to
   `g`, its
   integrals over every set converge to that of `g` (`UniformIntegrable.tendsto_setIntegral`).
6. *Countable time sets.* For `ι` countable, the values of a martingale at stopping times bounded by
   `n` are uniformly integrable (`Martingale.uniformIntegrable_stoppedValue`), and on a first
   countable index the same holds for countable-range stopping times bounded by `n`
   (`Martingale.uniformIntegrable_stoppedValue_of_countable_range`,
   `Martingale.integrable_stoppedValue_of_countable_range`). On `ℕ`, the values of a real
   submartingale at stopping times bounded by `n` are uniformly integrable
   (`Submartingale.uniformIntegrable_stoppedValue`); this fails on `ℕ ∪ {∞}` (§2.1, Checks).
7. *Convergence of closed martingales.* Let `X` be a martingale with values in a Banach space,
   with right-continuous paths, closed by an integrable `Z` which is a.e. strongly measurable for
   `⨆_t 𝓕_t` (`X_t = E[Z | 𝓕_t]`). Then `X_t → Z` almost surely as `t → ⊤`
   (`Martingale.ae_tendsto_of_ae_eq_condExp`). No Radon–Nikodym property is needed.
8. *Uniformly integrable martingales.* Let `X` be a uniformly integrable right-continuous martingale
   with values in a Banach space with the Radon–Nikodym property. Then `X` converges almost surely
   to `X_∞ = 𝓕.limitProcess X P`, which is integrable, closes `X` (`E[X_∞ | 𝓕_t] = X_t`), and
   satisfies `sup_t ‖X_t‖_p ≤ ‖X_∞‖_p` for `p ≥ 1` (`Martingale.exists_tendsto_of_uniformIntegrable`,
   `Martingale.ae_tendsto_limitProcess`, `Martingale.integrable_limitProcess`,
   `Martingale.condExp_limitProcess_ae_eq`, `iSup_eLpNorm_le_eLpNorm_limitProcess`). The limit is
   additive (`Martingale.limitProcess_add`, `Martingale.limitProcess_sub`), and the limit of the
   stopped process `X^τ` is the value `X_τ` with `X_⊤ = X_∞` (`Filtration.limitProcess_stoppedProcess`).
9. *Optional sampling at infinity.* Under the hypotheses of target 8, for every stopping time `τ`,
   possibly infinite, `X_τ` (with `X_⊤ = X_∞`) is integrable and equals `E[X_∞ | 𝓕_τ]` a.s.
   (`Martingale.integrable_stoppedValue'`, `Martingale.condExp_limitProcess_ae_eq_stoppedValue'`).

**Route.** Target 7: by Lévy's upward theorem along a cofinal sequence (§2.2), `X_s → Z` in `L¹`;
Doob's maximal inequality (Tau Ceti) applied to the martingale `X_· − X_s` on `[s, ⊤)`, closed by
`Z − X_s`, gives `P(∃ i ≥ s, ‖X_i − X_s‖ ≥ ε) ≤ E‖Z − X_s‖ / ε`, so the oscillation after `s`
tends to `0` in probability, and the paths converge a.s. Target 8: §2.2 target 4 closes `X`, and
target 7 applies. Target 9: for `τ` bounded, §2.1 target 2 at `τ ≤ t` and the tower property; in
general, apply this to `τ ∧ t_n` along a cofinal sequence and pass to the limit, using target 4 for
uniform integrability and target 8 on `{τ = ⊤}`. Target 6 on `ℕ`: the Doob decomposition
`X = M + A` gives `|X_ρ| ≤ |M_ρ| + A_n` with `A` nondecreasing, and `M_ρ = E[M_n | 𝓕_ρ]`.

*Needs:* §1.1, §§2.1–2.2; Mathlib `UniformIntegrable`, `UnifIntegrable`,
`MeasureTheory.Filtration.limitProcess`, `Integrable.uniformIntegrable_condExp_filtration`,
`MeasureTheory.predictablePart`, `MeasureTheory.martingalePart`; Tau Ceti
`TauCeti.MeasureTheory.Function.UniformIntegrable`,
`TauCeti.MeasureTheory.Function.ConditionalExpectation.UniformIntegrable`,
`TauCeti.Probability.Martingale.Convergence`,
`TauCeti.Probability.Martingale.MaximalInequality.Basic`.

**Checks.**

- The uniform integrability in target 8 cannot be dropped. With the dyadic filtration on
  `[0, 1]`, `ξ_n = 2^n 1_{[0, 2^{−n})}` is a nonnegative martingale (indexed by `ℕ`) converging to
  `0` almost surely with `E[ξ_n] = 1`: its limit does not close it.
- On an index with a last time `T`, every martingale is closed by `X_T`, uniformly integrable
  (target 4), and target 9 is §2.1 target 2.

### 2.4 Quasimartingales and càdlàg modifications

Quasimartingales are the adapted integrable processes whose conditional drifts have bounded total
mean variation (He–Wang–Yan, Chapter VIII §2; Métivier §§8–9; Rao 1969). For real processes this
bound gives upcrossing and maximal inequalities along every finite set of times, hence regular
paths along every countable set of times, and the right limits along a countable dense set form a
càdlàg process. That process is a modification of `X` except at countably many times, at every
time for a martingale on a right-continuous filtration, and at the times of right continuity of
`t ↦ E[X_t]` for a submartingale. For martingales with values in a Banach space `E`, not separable
and without the Radon–Nikodym property, the paths along a countable set are almost surely totally
bounded, and the real theory applied to the distances `‖X − e‖` gives a càdlàg modification as
well. This section also restates the Tau Ceti files on martingales with regular paths that are
proved for time `ℝ≥0` or for a densely ordered index. Rao's decomposition and the theorem that
quasimartingales are semimartingales belong to SemimartingaleIntegration Layer 6.

Throughout, `ι` is a linear order with a least element, second countable for its order topology,
and `P` is finite.

**Definitions.**

- *Quasimartingale* (`IsQuasimartingale 𝓕 X P`). A process `X` with values in a real normed space
  `F` is a quasimartingale if it is strongly adapted, `X_t` is integrable for every `t`, and for
  every `t` the expectations `E[(V ●L X)_t]` of the elementary integrals (§1.12) of the simple
  processes `V` with values in the dual `F* = F →L[ℝ] ℝ` and `‖V_s(ω)‖ ≤ 1` for all `s`, `ω` are
  bounded above. On a grid `s_0 ≤ s_1 ≤ … ≤ s_n ≤ t` with `𝓕_{s_k}`-strongly measurable heights
  `V_k`, the integral at `t` is `Σ_{k<n} V_k(X_{s_{k+1}} − X_{s_k})`; every simple process has such a
  presentation (§1.12, normal form), so the condition is a bound on these sums, uniform over all
  grids in `[⊥, t]` and all such heights.
- *Variation bound* (`variationBound X 𝓕 P t`, real `X`): the supremum of `E[(1_S ● X)_t]` over the
  elementary predictable sets `S` (§1.12), that is, of `E[Σ_{k<n} 1_{A_k}(X_{s_{k+1}} − X_{s_k})]`
  over grids `s_0 ≤ … ≤ s_n ≤ t` and sets `A_k ∈ 𝓕_{s_k}`.
- *Alternation events* (real `X`, finite `F ⊆ ι`, `a < b`, `m ∈ ℕ`): `altSet X F a b m` is the set
  of `ω` for which there are `2m` strictly increasing times in `F` at which `X(ω)` is alternately
  `≤ a` (even places) and `≥ b` (odd places); for `T ⊆ ι` and `t ∈ ι`,
  `infiniteAlt T t X a b = ⋂_m ⋃_{F ⊆ T ∩ [⊥, t] finite} altSet X F a b m`.
- *Regularity set* (`regularitySet T X d`, real `X`, `T ⊆ ι`): the set of `ω` such that
  `ω ∉ infiniteAlt T d X q r` for all rationals `q < r`, and `|X_s(ω)| ≤ M + 1` for some `M ∈ ℕ`
  and all `s ∈ T ∩ [⊥, d]`.
- *Regularity family* (`IsRegularityFamily T X R`, `X` with values in a topological space,
  `R : ι → Set Ω`): `R` is antitone, and for `ω ∈ R_d` the path `X(ω)` restricted to `T` has a
  limit at every `x < d` from the right (along `T ∩ (x, ∞)`) and at every `x ≤ d` from the left
  (along `T ∩ (−∞, x)`). `regularitySetRight T R d` is the union of the `R_s` over `s ∈ T` with
  `s > d` and over `s ≥ d` isolated on the right (`𝓝[>] s = ⊥`).
- *Regularity times* (`regularityTimes ι`): the union of the countable dense set
  `denseCountable ι` (§0.1) and of the times isolated on the right (the times with a successor and
  the last time, if any). It is countable and dense.
- *Right-continuous and càdlàg modifications along a regularity family* (`rightContModifOf R X`,
  `cadlagModifOf R X`, `X` with values in a normed group): `rightContModifOf R X t ω` is the right
  limit of `X(ω)` at `t` along `regularityTimes ι` (`Function.rightLimWithin`, §0.2; it is `X_t(ω)`
  at a time isolated on the right) if `ω ∈ regularitySetRight (regularityTimes ι) R t`, and `0`
  otherwise. `cadlagModifOf R X t ω` is `rightContModifOf R X t ω` if `ω` belongs to these sets for
  every `t`, and `0` otherwise.
- *Real quasimartingales*: `rightContModifReal X` and `cadlagModifReal X` are these processes for
  `R = regularitySet (regularityTimes ι) X`.
- *Banach-valued martingales*: `denseValues T X` is a countable set whose closure contains the
  values `X_t(ω)`, `t ∈ T` (empty if there is none); `vectorRegularitySet T X d` is the set of `ω`
  such that the values `X_t`, `t ∈ T`, lie in the closure of `denseValues T X`, `ω` belongs to the
  regularity set of the real process `‖X − e‖` for every `e ∈ denseValues T X`, and
  `{X_s(ω) : s ∈ T ∩ [⊥, d]}` is totally bounded. `rightContModif X` and `cadlagModif X` are the
  processes for `R = vectorRegularitySet (regularityTimes ι) X`.

**Targets.**

1. *Real indicator form* (`isQuasimartingale_iff_integral_indicator_le`,
   `IsQuasimartingale.of_integral_indicator_le`, `IsQuasimartingale.exists_integral_indicator_le`).
   A real process is a quasimartingale iff it is adapted, integrable, and `variationBound X 𝓕 P t`
   is finite for every `t`, that is, the expectations `E[Σ 1_{A_k}(X_{s_{k+1}} − X_{s_k})]` are
   bounded above. Real martingales and submartingales are quasimartingales
   (`Martingale.isQuasimartingale`, `Submartingale.isQuasimartingale`), with
   `E[Σ 1_{A_k}(X_{s_{k+1}} − X_{s_k})] = 0` for a martingale and `≤ E[X_t] − E[X_⊥]` for a
   submartingale (`Martingale.integral_elementaryPredictableSet_indicator_eq_zero`,
   `Submartingale.integral_elementaryPredictableSet_indicator_le`).
2. *Upcrossing and maximal inequalities* (real `X`, adapted, integrable, `C` an upper bound for
   `E[Σ 1_{A_k}(X_{s_{k+1}} − X_{s_k})]` over grids in `[⊥, t]`). For a finite `F ⊆ [⊥, t]` and
   `a < b`, the number `U` of upcrossings of `[a, b]` by `X` along `F` satisfies
   `(b − a) E[U] ≤ C + E[(a − X_t)⁺]` (`mul_integral_upcrossingsBefore_finIdx_le`), hence
   `P(altSet X F a b m) ≤ (C + E[(a − X_t)⁺]) / ((b − a) m)` (`measureReal_altSet_le`); and
   `P(∃ s ∈ F, |X_s| > λ) ≤ 2(C + E|X_t − X_⊥| + E|X_⊥| + E|X_t|) / λ`
   (`measureReal_exists_abs_lt_le`). Both bounds are independent of `F`.
3. *Regularity along countable sets.* For a real quasimartingale `X` and a countable `T`: almost
   surely there are no infinitely many alternations along `T ∩ [⊥, d]` for any `d` and rationals
   `q < r`, and the path is bounded on `T ∩ [⊥, d]` (`measure_infiniteAlt`, `measure_all_infiniteAlt'`,
   `measure_exists_abs_gt_le`, `ae_exists_bound'`); hence `ω ∈ regularitySet T X d` almost surely,
   simultaneously for `d` in a countable set (`ae_mem_regularitySet`, `ae_mem_all_regularitySet`).
   The events `altSet`, `infiniteAlt` and `regularitySet T X d` are `𝓕_d`-measurable
   (`measurableSet_regularitySet`), and `regularitySet T X` is a regularity family along `T`
   (`isRegularityFamily_regularitySet`).
4. *Pathwise regularization.* For any regularity family `R` along `regularityTimes ι` of a process
   with values in a normed group (any regular space for the path statements): every path of
   `rightContModifOf R X` is right-continuous, with left limits wherever `ω` lies in the
   regularity sets (`continuousWithinAt_rightContModifOf`, `tendsto_rightContModifOf_leftLimWithin`),
   and every path of `cadlagModifOf R X` is càdlàg (`isCadlag_cadlagModifOf`), for every `ω`.
5. *Measurability.* If `X` is strongly adapted and `R_d ∈ 𝓕_d`, then `rightContModifOf R X` is
   strongly measurable at each time, and strongly adapted when `𝓕` is right-continuous
   (`stronglyMeasurable_rightContModifOf`, `stronglyAdapted_rightContModifOf`); if moreover a.s.
   `ω` lies in all the sets `regularitySetRight (regularityTimes ι) R t`, `cadlagModifOf R X` is
   a.s. equal to `rightContModifOf R X` at all times simultaneously, and strongly adapted under the
   usual conditions (`cadlagModifOf_ae_eq_rightContModifOf`, `stronglyAdapted_cadlagModifOf`).
6. *Modification criteria.* Under the same almost sure condition: at a time isolated on the right
   (in particular at a last time), `rightContModifOf R X t = X_t` a.s.
   (`rightContModifOf_ae_eq_of_nhdsGT_eq_bot`); at a time where `X_s → X_t` in probability as
   `s ↓ t`, the same holds (`rightContModifOf_ae_eq_of_tendstoInMeasure`); for a martingale with
   values in a Banach space and a right-continuous filtration, it holds at every `t`
   (`Martingale.rightContModifOf_ae_eq`).
7. *Real quasimartingales.* For a real quasimartingale `X`: `cadlagModifReal X` has càdlàg paths
   (`isCadlag_cadlagModifReal`) and is strongly adapted under the usual conditions
   (`stronglyAdapted_cadlagModifReal`); `cadlagModifReal X t = X_t` a.s. for all `t` outside a
   countable set (`countable_not_cadlagModifReal_ae_eq`, `countable_not_rightContModifReal_ae_eq`),
   at every time isolated on the right, and at every time where `X` is right-continuous in
   probability (`cadlagModifReal_ae_eq_of_tendstoInMeasure`). For a real submartingale and a
   right-continuous filtration, with no condition on `s ↦ E[X_s]`, `rightContModifReal X` is
   integrable and a submartingale, and so is `cadlagModifReal X` under the usual conditions
   (`Submartingale.integrable_rightContModifReal`, `Submartingale.submartingale_rightContModifReal`,
   `Submartingale.submartingale_cadlagModifReal`); moreover `cadlagModifReal X t = X_t` a.s. at
   every `t` at which `s ↦ E[X_s]` is right-continuous (`Submartingale.rightContModifReal_ae_eq`,
   `Submartingale.cadlagModifReal_ae_eq`).
8. *Banach-valued martingales.* Let `X` be a martingale with values in a Banach space `E`.
   Almost surely the path of `X` along a countable `T ∩ [⊥, d]` is totally bounded
   (`ae_totallyBounded_image`), with the maximal inequality
   `P(∃ s ∈ T ∩ [⊥, d], ‖N_s‖ > ε) ≤ 8 E‖N_d‖ / ε` for martingales `N` (`measure_exists_norm_gt_le`);
   `vectorRegularitySet` is a regularity family which holds a.s.
   (`isRegularityFamily_vectorRegularitySet`, `Martingale.ae_mem_regularitySetRight_vectorRegularitySet`).
   Hence `cadlagModif X` has càdlàg paths (`isCadlag_cadlagModif`), is a modification of `X` when
   `𝓕` is right-continuous (`Martingale.rightContModif_ae_eq`, `Martingale.cadlagModif_ae_eq`), and
   is a martingale with càdlàg paths under the usual conditions (`Martingale.martingale_cadlagModif`).
   Neither separability of `E` nor the Radon–Nikodym property is needed.
9. *Right-continuous hull of the filtration.* A martingale with values in a Banach space whose
   paths are, at each deterministic time `s`, almost surely right-continuous at `s`, is a martingale
   for the right-continuous hull `𝓕₊` (Mathlib `Filtration.rightCont`). This replaces Tau Ceti's
   `Martingale.rightCont` (real values, densely ordered index).
10. *Uniform approximation.* Let `(t_k)` be a nondecreasing sequence of times and `M^n`
    martingales with values in a Banach space with almost surely right-continuous paths, Cauchy in
    `L¹` at each `t_k`. There is a strictly increasing `φ` with
    `P(∃ t ≤ t_n, ‖M^{φ(n+1)}_t − M^{φ(n)}_t‖ > 2^{−n}) ≤ 2^{−n}` for every `n` (outer measure). This
    replaces Tau Ceti's `exists_strictMono_summable_uniform_errors` (time `ℝ≥0`, integer horizons).
11. *Limits of martingales with regular paths.* Let `1 ≤ p ≤ ∞` and `M^n` martingales with values in
    a Banach space, with almost surely càdlàg paths, such that `(M^n_t)_n` is Cauchy in `Lᵖ` for
    every `t`. There is a martingale `Y`, strongly adapted with almost surely càdlàg paths, such
    that `M^n_t → Y_t` in `Lᵖ` for every `t`, `sup_{s ≤ t} ‖M^n_s − Y_s‖ → 0` in probability for
    every `t`, and a subsequence converges uniformly on every `[⊥, t]` almost surely. If moreover
    the `M^n` almost surely have no jumps, neither has `Y`, and `Y` can be taken predictable. This
    replaces Tau Ceti's `exists_continuous_martingale_of_cauchySeq_Lp` (time `ℝ≥0`, continuous
    paths).
12. *Zeros of nonnegative martingales.* Let `M` be a real martingale and `T` a time with
    `M_T ≥ 0` a.s., such that almost every path is right-continuous on `[⊥, T]`. Then almost
    surely, `M_T > 0` implies that `M_t ≥ c` for all `t ≤ T`, for some constant `c > 0` depending on
    `ω`; in particular `M_t > 0` for every `t ≤ T`. These replace Tau Ceti's
    `Martingale.ae_terminal_pos_imp_forall_pos`, `Martingale.ae_forall_pos_of_terminal_pos`,
    `Martingale.ae_terminal_pos_imp_exists_pos_forall_le` and
    `Martingale.ae_exists_pos_forall_le_of_terminal_pos` (time `ℝ≥0`, continuous paths).

**Route.** Target 1: for `‖V_k‖ ≤ 1` real,
`E[V_k(X_{s_{k+1}} − X_{s_k})] ≤ E|E[X_{s_{k+1}} − X_{s_k} | 𝓕_{s_k}]|`, and after adding `⊥` and
`t` to the grid, `Σ_k E|E[Δ_k X | 𝓕_{s_k}]| = 2 E[Σ_k 1_{A_k} Δ_k X] − E[X_t − X_⊥]` for
`A_k = {E[Δ_k X | 𝓕_{s_k}] > 0}`. For a submartingale, induction on the finite set of intervals
bounds `E[Σ_p 1_{A_p}(X_{b_p ∧ t} − X_{a_p ∧ t})]` by `E[X_t] − E[X_⊥]`
(`Submartingale.sum_setIntegral_sub_le_aux`).

Target 2: enumerate `F` increasingly (`finIdx F t`, extended by `t`). The upcrossing strategy of
the enumerated sequence is a `{0, 1}`-valued adapted weight, and §2.1 target 9 gives
`(b − a) U ≤ Σ_k C_k(X_{k+1} − X_k) + (a − X_t)⁺` pathwise; integrate. For the maximal inequality,
the weights `1_{max_{j ≤ k} X_j ≤ λ}` telescope to `X` at the first time above `λ` minus `X` at the
first grid time (`sum_indicator_mul_sub_eq_stopped`); their expectation is at most `C`, and the
complementary weights `1 − W` give the lower bound
`E[Σ W_k(X_{k+1} − X_k)] ≥ −(C + E|X_{s_n} − X_{s_0}|)` (`integral_sum_weight_increments_mem_Icc`),
which yields `λ P(∃ k ≤ n, X_k > λ) ≤ C + E|X_{s_0}| + E|X_{s_n}|` (`mul_measureReal_exists_lt_le`);
apply it to `X` and `−X`.

Target 3: the alternation events along an increasing family of finite sets increase; by target 2
their probabilities are bounded by `K/m` uniformly in the finite set, so `infiniteAlt` is null; a
countable union over rationals and over the countably many `d` concludes. Measurability holds
because `T` is countable.

Targets 4–6: on `R_d` the path along `T` has one-sided limits before `d`
(`IsRegularityFamily`); the right limit along a dense `T` of a function with such limits is
right-continuous and has left limits (`tendsto_rightLim_nhdsLT`, `tendsto_rightLim_comp_of_gt`,
`continuousWithinAt_rightLimWithin`); `T` contains the times isolated on the right, where the right
limit is the value itself. Measurability: the right limit at `t` is a limit along a sequence
`w_n ↓ t` in `T`, measurable for `𝓕_{w_n}` for all `n`, hence for `𝓕_t` when `𝓕` is
right-continuous and `t` is not isolated on the right (`stronglyMeasurable_of_forall_gt`); the
càdlàg version differs from it on a null set, which is in every `𝓕_t` when `𝓕` is complete.
Martingale criterion: for `t` not isolated on the right choose `w_n ↓ t` in `T` with
`X_{w_n} → rightContModifOf R X t` a.s. (`exists_seq_tendsto_rightContModifOf`); then
`X_{w_n} = E[X_u | 𝓕_{w_n}] → E[X_u | ⋂_n 𝓕_{w_n}] = E[X_u | 𝓕_t] = X_t` in `L¹` by Lévy's downward
theorem (Tau Ceti `tendsto_eLpNorm_condExp_iInf`) and right continuity of `𝓕`; the limits agree.
Convergence in probability: the a.s. limit along `w_n` and the limit in probability coincide.

Target 7: by target 3 the sets `regularitySet` hold a.s. and form a regularity family; targets 4–6
apply. Countable exceptional set (`exists_seq_gt_tendsto_of_not_countable`): if uncountably many `t`
had `P(|X^+_t − X_t| > 1/n) > 1/n` for one `n`, some sequence `u_k` of them decreases to a point
`p`; along the countable set `T ∪ {u_k}`, both `X_{u_k}` and `X^+_{u_k}` converge a.s. to the right
limit at `p`, so their difference tends to `0` a.s., a contradiction. Submartingales: for `w_n ↓ t`
with `w_n ≤ u` and a constant `c`, the truncations `X_{w_n} ∨ c` lie between `c` and
`E[X_u ∨ c | 𝓕_{w_n}]`, hence are uniformly integrable (§2.3 target 2), and converge a.s. to
`X^+_t ∨ c`. For `A ∈ 𝓕_t` the submartingale `X ∨ c` gives
`∫_A X_t ∨ c ≤ ∫_A X_{w_n} ∨ c → ∫_A X^+_t ∨ c`, and `X^+_t` is `𝓕_t`-measurable when `𝓕` is
right-continuous; letting `c → −∞`, `X_t ≤ X^+_t` a.s. Right continuity of `s ↦ E[X_s]` at `t` and
the same limits give `E[X^+_t] ≤ E[X_t]`, hence `X^+_t = X_t` a.s. The submartingale property of
`X^+` follows from the same limits of set integrals
(`Submartingale.exists_seq_tendsto_setIntegral_sup_rightContModifReal`).

Target 8: approximate `X_d` in `L¹` within `δ` by a simple function `ξ`; the conditional
expectations of `ξ` lie in the compact convex hull of its finite range
(`exists_isCompact_condExp_mem`), and the martingale `N_t = E[X_d − ξ | 𝓕_t]` is uniformly small
on `T ∩ [⊥, d]` with high probability by the maximal inequality for the real submartingale `‖N‖`
(target 2); so the path is within `1/(k+1)` of a compact set, for every `k`, almost surely. The
real submartingales `‖X − e‖`, `e ∈ denseValues T X`, are quasimartingales, and target 3 applies to
them. On `vectorRegularitySet`, a cluster point of the path along `T` toward `x` exists by
compactness, and convergence of `‖X − e‖` for `e` in a set whose closure contains the compact pins
it down (`exists_tendsto_of_tendsto_norm_sub`). Targets 4–6 conclude.

Target 9: for `s` not isolated on the right, choose `s_n ↓ s`; `M_{s_n} = E[M_t | 𝓕_{s_n}]` for
`s_n ≤ t` converges in `L¹` to `E[M_t | 𝓕_{s+}]` by Lévy's downward theorem, and a.s. to `M_s` by
right continuity, so `M_s = E[M_t | 𝓕_{s+}]`; at a time isolated on the right, `𝓕_{s+} = 𝓕_s`
(Mathlib `Filtration.rightCont_eq_of_nhdsGT_eq_bot`). Target 10: Tau Ceti's maximal inequality
`Martingale.mul_measure_exists_le_norm_lt_le` on `[⊥, t_n]` applied to `M^m − M^{m'}`, and a choice
of `φ(n)` making `E‖M^m_{t_n} − M^{m'}_{t_n}‖ ≤ 4^{−n}` for `m, m' ≥ φ(n)`. Target 11: fixed-time
`Lᵖ` completion (Tau Ceti `exists_martingale_of_cauchySeq_Lp`), target 10 and Borel–Cantelli give a
subsequence converging uniformly on every `[⊥, t_n]` almost surely; the limit is selected adapted
(the uniform-limit selection of §0.4, target 7), its paths are a.s. càdlàg (uniform limits of càdlàg
paths are càdlàg, §0.2), and have no jumps if the approximants have none; it is a martingale by the
fixed-time `Lᵖ` convergence. For approximants without jumps, run the same selection on predictable
versions of the approximants, built from their left-limit processes (§1.2) and indistinguishable
from them: the selected limit is predictable. Target 12: the route uses neither the début nor the
usual conditions, so it holds on every linear order of this section, where the début of a set of
times need not exist. Let `D_k` be the increasing finite grids of §0.1 restricted to `[⊥, T]`, with
`T` added. Fix `n ≥ 1` and `k`, and let `H_{n,k}` be the event that `M_s ≤ 1/n` for some `s ∈ D_k`.
Split `H_{n,k}` according to the first such grid time `s`: each piece `B` belongs to `𝓕_s`, so
`∫_B M_T = ∫_B M_s ≤ P(B)/n` by the martingale property, and summing over the pieces,
`E[M_T 1_{H_{n,k}}] ≤ P(Ω)/n`. The events `H_{n,k}` increase in `k` to `H_n`, so
`E[M_T 1_{H_n}] ≤ P(Ω)/n`, and the `H_n` decrease in `n`. Since `M_T ≥ 0`, `M_T = 0` almost surely
on `⋂_n H_n`. Off `⋂_n H_n`, some `n` has `M_s > 1/n` at every point of `⋃_k D_k`, a set dense in
`[⊥, T]` that contains the times isolated on the right (§0.1); on the almost sure event where the
path is right-continuous on `[⊥, T]`, this gives `M_t ≥ 1/n` for every `t ≤ T`.

*Needs:* §0.1, §0.2, §0.4, §1.2, §1.12, §§2.1–2.3; Mathlib `Filtration.rightCont`,
`Filtration.IsRightContinuous`, `Filtration.IsComplete`, `Filtration.rightCont_eq_of_nhdsGT_eq_bot`,
`IsCadlag`, `TendstoInMeasure`, `upcrossingsBefore`; Tau Ceti
`TauCeti.Probability.Martingale.Convergence`,
`TauCeti.Probability.Martingale.MaximalInequality.Basic`, `TauCeti.Probability.Martingale.LpLimit`,
`TauCeti.Probability.Martingale.NullAugmentation`.

**Checks.**

- On `ℕ` every time is isolated on the right, `regularityTimes ℕ = ℕ`, and the modifications are the
  process itself on the regularity sets: `rightContModifOf R X n = X_n` a.s. for every `n`.
- The real indicator form tells quasimartingales apart from processes of bounded mean
  *pathwise* variation: on `ℕ`, a martingale with `E|X_{n+1} − X_n| = 1` for all `n` has
  unbounded `Σ_{k<n} E|X_{k+1} − X_k|` but `variationBound X 𝓕 P n = 0`.
- Right continuity of `t ↦ E[X_t]` is needed in target 7: on `ℝ≥0`, the deterministic
  nondecreasing process `X_t = 1_{t > 1}` is a submartingale for every filtration, `t ↦ E[X_t]` is
  not right-continuous at `1`, and `cadlagModifReal X 1 = 1 ≠ 0 = X_1`.

### 2.5 Localization

A property `p` of processes holds *locally* for `X` (Mathlib's `Locally p 𝓕 X P`) when there is a
localizing sequence `(τ_n)` (Mathlib's `IsLocalizingSequence`: stopping times, almost surely
nondecreasing and tending to `⊤`) such that each process `1_{τ_n > ⊥} X^{τ_n}` (`stopIndicator`,
§1.1) has `p`; `p` is *stable* (Mathlib's `IsStable`) when `X ↦ 1_{τ > ⊥} X^τ` preserves it for
every stopping time `τ`. A pre-localizing sequence (`IsPreLocalizingSequence`) is only required to
tend to `⊤` almost surely. The indicator `1_{τ > ⊥}` makes processes whose initial value is not
integrable localizable. This section develops the localization calculus on an index of the
conventions: the restatements through `stopIndicator`, everywhere-monotone localizing sequences, the
passage between almost sure path properties and local ones, separation and gluing of processes along
times tending to `⊤`, and the localizing sequence of level crossings. The general-index versions of
Mathlib's localization lemmas that assume `DenselyOrdered` and `NoMaxOrder`
(`IsPreLocalizingSequence.isLocalizingSequence_biInf`,
`IsStable.locally_of_isPreLocalizingSequence`,
`IsLocalizingSequence.isPrelocalizingSequence_inf_extraction`, `IsStable.locally_locally_iff`,
`IsStable.locally_induction`, `IsStable.locally_induction₂`) are §0.4's; Tau Ceti's
`TauCeti.Probability.Process.LocalProperty` is general and is used as it is (He–Wang–Yan, Chapter
III §4 and Chapter VII; Métivier 23.1).

**Targets.**

1. *Restatement through `stopIndicator`.* `p` is stable iff `p X` implies
   `p (stopIndicator τ X)` for every stopping time `τ` (`isStable_iff_stopIndicator`); `X` has `p`
   locally iff some localizing sequence makes all `stopIndicator (τ n) X` satisfy `p`
   (`locally_iff_stopIndicator`, `Locally.stopIndicator_localSeq`); if `p` is stable and holds for
   `stopIndicator σ X`, it holds for `stopIndicator τ X` for every stopping time `τ ≤ σ`
   (`IsStable.stopIndicator_of_le`).
2. *Everywhere-monotone localizing sequences.* On a right-continuous filtration and a first
   countable index, if `p` is stable and `X` has `p` locally, there is a localizing sequence which is
   nondecreasing for every `ω`, not only almost surely, along which `p` holds
   (`IsStable.exists_monotone_localSeq`).
3. *Combinations.* If `p` is stable, `p X` and `X` has `q` locally, then `X` has `p ∧ q` locally
   (`locally_and_of_isStable`). If `p` and `q` are stable, `X` has `p` locally, `Y` has `q` locally,
   and `f : E → F → G` with `f(0, 0) = 0` sends processes with `p` and `q` to processes with `r`, then
   `f(X, Y)` has `r` locally (`Locally.map₂`); the one-variable version needs no stability
   (`Locally.map`).
4. *Path properties.* For a complete filtration, a property of the paths which holds almost surely
   and holds for the zero path holds locally (`locally_of_ae`), through the localizing sequence
   equal to `⊤` on the event where the property holds and to `⊥` elsewhere (
   `LocalizingSequenceOfProp`, `isLocalizingSequence_localizingSequenceOfProp`; an a.s. constant
   random time is a stopping time for a complete filtration, `isStoppingTime_ae_const`). Conversely,
   a property of the path up to time `t`, holding locally, holds almost surely (`Locally.ae`,
   `Locally.ae_of_ae`, `isStable_pathwise`, `locally_iff_ae`). In particular: right continuity,
   existence of left limits, càdlàg paths and continuous paths are stable classes, and on a complete
   filtration they hold locally iff they hold almost surely (`isStable_rightContinuous`,
   `isStable_left_limit`, `isStable_isCadlag`, `isStable_continuous`, `locally_rightContinuous_iff`,
   `locally_left_limit_iff`, `locally_isCadlag_iff`, `locally_continuous_iff`,
   `locally_isCadlag_iff_locally_ae`); so are bounds `‖ΔX‖ ≤ C` on the jumps (§0.2) (
   `isStable_jump_le`, `locally_jump_le_iff`).
5. *Measurability.* Strongly predictable processes form a stable class
   (`isStable_isStronglyPredictable`), as do adapted processes with right-continuous paths
   (`isStable_stronglyAdapted_rightContinuous`, `stronglyAdapted_stopIndicator`); strong
   progressivity is Tau Ceti's `Filtration.isStable_isStronglyProgressive`. Càdlàg paths are
   preserved by `stopIndicator` and by indicators of sets (`isCadlag_stopIndicator`,
   `isCadlag_indicator`). On a complete filtration, a locally adapted process with values in a
   separable pseudometrizable space is adapted (`stronglyAdapted_of_locally`), and an adapted process
   with almost surely càdlàg paths is indistinguishable from an adapted process with càdlàg paths
   (`exists_stronglyAdapted_isCadlag_ae_eq`).
6. *Initial values and constants.* `X` has locally the property "`p` and `X_⊥ = 0` a.s." iff it
   has `p` locally and `X_⊥ = 0` a.s. (`locally_ae_bot_eq_zero_and_iff`). A process constant in
   time with `𝓕_⊥`-measurable value `f` has locally every property `p` which holds for the bounded
   processes `1_{‖f‖ ≤ n} f` (`locally_const_of_stronglyMeasurable`).
7. *Separation and gluing.* Let `(τ_n)` be random times tending to `⊤` almost surely. If
   `1_{τ_n > ⊥} X^{τ_n}` and `1_{τ_n > ⊥} Y^{τ_n}` are indistinguishable for all `n`, then `X` and `Y`
   are indistinguishable (`indistinguishable_of_stopIndicator`). If `(τ_n)` is a.s. nondecreasing and
   `1_{τ_n > ⊥} (X^{n+1})^{τ_n}` is indistinguishable from `X^n` for all `n`, the same holds for
   `X^m` in place of `X^{n+1}`, `m ≥ n` (`ae_stopIndicator_eq_of_succ`). Gluing: on a complete
   filtration, if the `X^n` have càdlàg paths and are compatible in this sense, there are
   `G ∈ 𝓕_⊥` of full measure and a process `Y` with càdlàg paths, equal to `0` off `G`, whose path on
   `[⊥, t]` agrees with that of `X^n` for all large `n` when `ω ∈ G` (so `Y` is the pointwise limit of
   `1_G X^n`), with `1_{τ_n > ⊥} Y^{τ_n}` indistinguishable from `X^n` for every `n`
   (`exists_eventually_eq_of_compatible`); if the `X^n` are adapted, `Y` can be taken adapted
   (`exists_stopIndicator_eq_of_compatible`).
8. *Level crossings.* Under the usual conditions, with `P` finite and `ι` Polish, for a real adapted
   process `X` with càdlàg paths the first times `leastGE X n` at which `X ≥ n` form a localizing
   sequence (`isLocalizingSequence_leastGE`; stopping times by the début theorem, §1.7). For
   `stoppedAtNorm X r = 1_{ρ_r > ⊥} X^{ρ_r}`, `ρ_r` the first time `‖X‖ ≥ r`, and `r ≥ 0`:
   `‖stoppedAtNorm X r t‖ ≤ r + ‖ΔX_{ρ_r}‖` (`stoppedAtNorm_le_add_jump`, §0.2 for `Δ`).

**Route.** Target 2: `σ_n = inf_{j ≥ n} τ_j` is a stopping time for a right-continuous filtration
(§0.4), nondecreasing in `n` for every `ω`, and tends to `⊤` a.s.; `σ_n ≤ τ_n` and stability give
`p (stopIndicator σ_n X)` (target 1). Target 3: localize `X` along `τ` and `Y` along `σ`; along
`τ ∧ σ` (Mathlib `IsLocalizingSequence.min`) both stopped processes keep their properties by
stability, and `stopIndicator` commutes with pointwise maps vanishing at `0` (§1.1). Target 7:
separation is pointwise, since `τ_n(ω) > t` eventually for a.e. `ω`. Gluing: on the event `G` of
full measure where `τ_n → ⊤`, the compatibility relations hold for all `n, m` and `ω` (a countable
intersection, in `𝓕_⊥` by completeness), and `Y(ω)` is defined on `[⊥, τ_n(ω))` by `X^n(ω)`; the
càdlàg property at a time `t` is read on `X^n` for `n` with `τ_n(ω) > t`. Target 8: if `ι` has a last
time, the path is bounded and `leastGE X n = ⊤` for large `n`; otherwise the path is bounded on
every `[⊥, t]` (càdlàg on a compact interval), so `leastGE X n > t` for large `n`. The bound: before
`ρ_r` the norm is `< r`, so `‖X_{ρ_r −}‖ ≤ r` and `X_{ρ_r} = X_{ρ_r −} + ΔX_{ρ_r}`.

*Needs:* §0.2, §0.4, §1.1, §1.2, §1.7; Mathlib `ProbabilityTheory.Locally`,
`ProbabilityTheory.IsStable`, `ProbabilityTheory.IsLocalizingSequence`,
`ProbabilityTheory.IsPreLocalizingSequence`, `IsLocalizingSequence.min`, `MeasureTheory.leastGE`,
`ProbabilityTheory.Indistinguishable`; Tau Ceti `TauCeti.Probability.Process.LocalProperty`.

**Checks.**

- On `ℕ` with a complete filtration, `Locally (fun Y ↦ ∀ ω, IsCadlag (Y · ω))` holds for every
  process, since every path on `ℕ` is càdlàg.
- The indicator matters: a constant process `X_t = ξ` with `ξ` `𝓕_⊥`-measurable and not
  integrable is locally bounded (target 6, `τ_n = ⊤` on `{|ξ| ≤ n}` and `⊥` elsewhere), while
  `X^{τ}` without the indicator is `ξ` itself for every `τ`.

### 2.6 Local martingales

Local martingales are the processes which are locally martingales with càdlàg paths; local
submartingales are defined in the same way, and locally square-integrable martingales are the
processes which are locally càdlàg martingales bounded in `L²`. This section gives their algebra
and stability under stopping, versions and congruences, the local uniform integrability of local
martingales, the localization of square-integrable martingales by bounded jumps, and restates the
Tau Ceti files on local martingales that are proved for time `ℝ≥0`. Tau Ceti's general results on
local martingales in the form `Locally (fun Y ↦ Martingale Y 𝓕 P)` (centering, congruence, bounded
and dominated local martingales are martingales, nonnegative local martingales are
supermartingales, `Lᵖ` upgrades: the modules `TauCeti.Probability.Martingale.Local.Centering`,
`…Congruence`, `…Dominated`, `…InitialMultiplier`, `…Nonnegative` and `…UniformIntegrable`) are used
as they are. The predicates and their basic algebra are here; the Hilbert space `ℳ²` of
square-integrable martingales up to indistinguishability is SemimartingaleIntegration §2.1.

Throughout, `ι` is a linear order with a least element and the order topology, second countable
and pseudometrizable where optional sampling is used (every index of the conventions is), and `P`
is finite where stated.

**Definitions.**

- *Local martingale* (`IsLocalMartingale X 𝓕 P`): `X` has locally the property "martingale with
  càdlàg paths (for every `ω`)", that is,
  `Locally (fun Y ↦ Martingale Y 𝓕 P ∧ ∀ ω, IsCadlag (Y · ω)) 𝓕 X P`.
- *Local submartingale* (`IsLocalSubmartingale X 𝓕 P`, values in an ordered space): the same with
  "submartingale".
- *Square-integrable martingale* (`IsSquareIntegrable X 𝓕 P`, values in a real normed space): a
  martingale with càdlàg paths (for every `ω`) with `sup_t ‖X_t‖_{L²} < ∞`.
- *Locally square-integrable martingale* (`IsLocallySquareIntegrable X 𝓕 P`):
  `Locally (IsSquareIntegrable · 𝓕 P) 𝓕 X P`.

**Targets.**

1. *Examples and algebra.* A martingale (submartingale) with càdlàg paths is a local martingale
   (local submartingale) (`Martingale.IsLocalMartingale`, `Submartingale.IsLocalSubmartingale`); a
   constant process with `𝓕_⊥`-measurable value is a local martingale, even if its value is not
   integrable (`isLocalMartingale_const_of_stronglyMeasurable`). Local martingales with values in a
   Banach space form a real vector space (`IsLocalMartingale.add`, `.sub`, `.neg`, `.const_smul`),
   are mapped to local martingales by continuous linear maps
   (`IsLocalMartingale.continuousLinearMap_comp`), and `M − M_⊥` is a local martingale
   (`IsLocalMartingale.sub_bot`). For `X` with càdlàg paths, `IsLocalMartingale X 𝓕 P` iff
   `Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 X P`.
2. *Stability.* Martingales with càdlàg paths with values in a Banach space form a stable class
   (`isStable_martingale`), and so do real submartingales with càdlàg paths
   (`isStable_submartingale`). Consequently
   `stopIndicator τ M` is a local martingale for every local martingale `M` and stopping time `τ`
   (`IsLocalMartingale.stopIndicator`), and local (sub)martingales are locally strongly progressive
   (`IsLocalMartingale.locally_isStronglyProgressive`,
   `IsLocalSubmartingale.locally_isStronglyProgressive`).
3. *Versions.* An adapted process with càdlàg paths indistinguishable from a local martingale is a
   local martingale (`IsLocalMartingale.congr`); on a complete filtration, a local martingale with
   values in a separable Banach space is indistinguishable from an adapted process with càdlàg paths,
   itself a local martingale (`IsLocalMartingale.exists_modification`).
4. *Local uniform integrability.* A real local martingale is locally a uniformly integrable
   martingale, and a real process with càdlàg paths is a local martingale iff it is locally a
   uniformly integrable martingale (`IsLocalMartingale.locally_martingale_uniformIntegrable`,
   `locally_martingale_uniformIntegrable_iff`).
5. *Square-integrable and locally square-integrable martingales* (values in a Banach space).
   `IsSquareIntegrable` is stable under sums, differences, negation and real scalar multiples, and
   contains the constants when `P` is finite (`IsSquareIntegrable.add`, `.sub`, `.neg`, `.smul`,
   `.const`); a martingale with càdlàg paths whose `L²` norms are bounded by a constant is
   square-integrable (`isSquareIntegrable_of_le_const`); a square-integrable martingale has values
   in `L²`, with `t ↦ ‖X_t‖_{L²}` nondecreasing, and is uniformly integrable when `P` is finite
   (`IsSquareIntegrable.memLp_two`, `.eLpNorm_mono`, `.uniformIntegrable`). A square-integrable
   martingale is locally square-integrable (`IsSquareIntegrable.isLocallySquareIntegrable`), and
   square-integrable martingales form a stable class (`isStable_isSquareIntegrable`). Locally
   square-integrable processes form a real vector space, mapped into itself by continuous linear
   maps between Banach spaces (`IsLocallySquareIntegrable.add`, `.sub`, `.neg`, `.const_smul`,
   `.continuousLinearMap_comp`); it contains the constant processes with `𝓕_⊥`-measurable value
   (`isLocallySquareIntegrable_const_of_stronglyMeasurable`), the stopped process `X^τ` of an
   adapted locally square-integrable `X` at a stopping time `τ`
   (`IsLocallySquareIntegrable.stoppedProcess`), and an adapted process with càdlàg paths
   indistinguishable from one of its elements (`IsLocallySquareIntegrable.congr_of_ae`). `‖X‖²` is a
   submartingale for a square-integrable martingale `X` (`IsSquareIntegrable.submartingale_sq_norm`)
   and a local submartingale for a locally square-integrable one
   (`IsLocallySquareIntegrable.isLocalSubmartingale_sq_norm`). Under the usual conditions, with `ι`
   Polish and `P` finite, a local martingale whose jumps are almost surely bounded by a constant is
   locally square-integrable, in particular one without jumps
   (`IsLocalMartingale.isLocallySquareIntegrable_of_jump_le`,
   `IsLocalMartingale.isLocallySquareIntegrable_of_jump_eq_zero`,
   `Martingale.isLocallySquareIntegrable_of_jump_le`).
6. *Stability on raw filtrations.* In targets 6–10, "local martingale" is Tau Ceti's
   `Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 X P`, with values in a Banach space and `P` finite, on a
   filtration with no usual conditions. Strongly progressive martingales with almost surely
   right-continuous paths form a stable class, as do those whose paths are almost surely
   right-continuous without jumps (§0.2). For a strongly progressive local martingale with almost
   surely right-continuous paths, `1_{τ > ⊥} X^τ` and `X^τ` are local martingales for every stopping
   time `τ`; on a right-continuous filtration, a pre-localizing sequence of martingale stages
   suffices, and `X` is locally a local martingale iff it is a local martingale. These replace Tau
   Ceti's `isStable_martingale_isStronglyProgressive_ae_isRightContinuous`,
   `isStable_martingale_isStronglyProgressive_ae_continuous`,
   `IsStronglyProgressive.locally_martingale_stoppedProcess_indicator`,
   `IsStronglyProgressive.locally_martingale_stoppedProcess`,
   `IsStronglyProgressive.locally_martingale_of_isPreLocalizingSequence` and
   `IsStronglyProgressive.locally_locally_martingale_iff` (time `ℝ≥0`; the last one through Mathlib's
   density-dependent `IsStable.locally_induction`).
7. *Bounded localization.* A local martingale whose paths are almost surely right-continuous with
   left limits and without jumps has a localizing sequence `(ρ_n)` whose stages
   `Z^n = 1_{ρ_n > ⊥} X^{ρ_n}` are martingales with `‖Z^n_t − Z^n_⊥‖ ≤ n + 1` and
   `‖Z^n_t‖ ≤ 2n + 1` for all `n, t` outside one null set; no adaptedness of `X` or integrability of
   `X_⊥` is assumed. This replaces Tau Ceti's `Locally.exists_isLocalizingSequence_bounded_martingale`
   (time `ℝ≥0`, continuous paths).
8. *Descent.* Let `𝓕 ≤ 𝓖` be two filtrations on the same space, or `𝓖` a filtration on the
   completed space. A process strongly adapted to `𝓕`, with almost surely right-continuous paths
   with left limits and without jumps, which is a `𝓖`-local martingale is an `𝓕`-local martingale.
   This replaces Tau Ceti's `StronglyAdapted.locally_martingale_of_le` and
   `StronglyAdapted.locally_martingale_of_le_completion` (time `ℝ≥0`, continuous paths).
9. *Predictable versions.* A local martingale whose paths almost surely have left limits and
   coincide with them (`X = X_−`, §0.2: no jumps, which on `ℕ` means constant paths) has a predictable
   version, indistinguishable from it, which is a local martingale. This replaces Tau Ceti's
   `Locally.exists_isStronglyPredictable_indist_locally_martingale_of_ae_isLeftContinuous` (time
   `ℝ≥0`, left-continuous paths).
10. *Right-continuous hull.* A local martingale whose paths are, at each deterministic time,
    almost surely right-continuous there, is a local martingale for `𝓕₊`, with the same localizing
    sequence. This replaces Tau Ceti's `martingale_rightCont` (real values, densely ordered index).

**Route.** Target 1: `add` and `sub` through `Locally.map₂` (§2.5) and target 2; the equivalence for
càdlàg `X` holds because `stopIndicator` preserves càdlàg paths (§2.5 target 5) and Tau Ceti's
`IsStable.locally_and_iff_of_prop`. Target 2: §2.1 targets 2 and 5 for `1_{τ > ⊥} X^τ`, and §2.5 for
càdlàg paths. Target 3: §2.5 targets 4–5. Target 4: let `M` be localized along `τ_n` by càdlàg
martingales and `(t_n)` a sequence of times with `t_n → ⊤` in `WithTop ι` (take `t_n = ⊤` if `ι` has
a last time); the stages of `M` along `τ_n ∧ t_n` are martingales closed by their values at `t_n`,
hence uniformly integrable (Tau Ceti `MemLp.uniformIntegrable_condExp`), and `τ_n ∧ t_n` is
localizing. Target 5: optional sampling bounds `‖(1_{τ > ⊥} X^τ)_t‖_{L²}` by `‖X_t‖_{L²}` (§2.1
target 2, conditional Jensen); `‖X‖²` is a submartingale by conditional Jensen for the convex `‖·‖²`
(§2.1 target 10); the vector space structure of the locally square-integrable processes is
`Locally.map₂` and `Locally.map` (§2.5 target 3) with the stability of `IsSquareIntegrable`. For
bounded jumps, localize `X` along `τ_n` and at the first times `‖X‖ ≥ n` (§2.5 target 8): the
stopped process is bounded by `n + C`, hence in `L²`. Targets 6–10: as Tau Ceti's proofs, with
§2.1 target 2 in place of the dyadic optional sampling, §0.4's general localization lemmas in place
of Mathlib's density-dependent ones, and for targets 7–8 the countable-range level localizers of
§0.4, target 8, in place of the dyadic ones; jumps are excluded so that the stopped paths stay in
the level band (at the first time `‖X − X_⊥‖ ≥ n` the value is `X_{τ−}`). For target 8, the stopped
`𝓖`-local martingales are bounded, hence `𝓖`-martingales (Tau Ceti
`StronglyAdapted.martingale_of_locally_martingale_of_bounded`), and the tower property gives the
`𝓕`-martingale identities. Target 9: an adapted indistinguishable representative (Tau Ceti
`Locally.exists_stronglyAdapted_ae_eq`) has a predictable left-limit process (§1.2), which equals
the process on the event without jumps; Tau Ceti's `locally_martingale_of_indist` transfers
locality. Target 10: §2.4 target 9 applied to each stage.

*Needs:* §0.2, §0.4, §1.1, §1.2, §§2.1–2.5; Mathlib `ProbabilityTheory.Locally`,
`ProbabilityTheory.IsStable`, `Filtration.rightCont`, `MeasureTheory.Martingale`,
`MeasureTheory.Submartingale`; Tau Ceti `TauCeti.Probability.Process.LocalProperty`,
`TauCeti.Probability.Martingale.Local.Centering`, `TauCeti.Probability.Martingale.Local.Congruence`,
`TauCeti.Probability.Martingale.Local.Dominated`, `TauCeti.Probability.Martingale.Completion`,
`TauCeti.Probability.Martingale.NullAugmentation`,
`TauCeti.MeasureTheory.Function.ConditionalExpectation.UniformIntegrable`.

**Checks.**

- A constant process `X_t = ξ` with `ξ` `𝓕_⊥`-measurable and Cauchy distributed is a local
  martingale (target 1), although no `X_t` is integrable.
- On `ℕ` every path is càdlàg, so `IsLocalMartingale X 𝓕 P` is
  `Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 X P` (target 1).
- The class of martingales without path condition is not stable: for `X_t = 1_{t = U}` of §2.1
  (Checks), `X` is a martingale but `X^U` is not; this is why `IsLocalMartingale` localizes
  martingales with càdlàg paths.

### 2.7 Class D and class DL

A process is of class D when its values at bounded stopping times are uniformly integrable, and of
class DL when this holds for the stopping times bounded by each fixed time. These are Tau Ceti's
`TauCeti.IsClassD` and `TauCeti.IsClassDL` (`TauCeti.Probability.Martingale.ClassD`), defined at the
general index and used here. Class D is the hypothesis of the Doob–Meyer theorem (§3.2), class DL
the hypothesis on an index without last time (§3.4), and every real local submartingale is locally
of class D. This section compares Tau Ceti's classes with the form used in the literature (all finite
stopping times), restates Tau Ceti's criteria proved for time `ℝ≥0`, and studies the supremum
process `sup_{s ≤ t} ‖X_s‖` and its local integrability (Karatzas–Shreve §1.4, Definition 1.4.8).

**Definitions.**

- *Strongly measurable supremum process* (`HasStronglyMeasurableSupProcess X`): the map
  `(t, ω) ↦ sup_{s ≤ t} ‖X_s(ω)‖` (in `ℝ≥0∞`) is strongly measurable on `ι × Ω`.
- *Integrable supremum* (`HasIntegrableSup X P`): `HasStronglyMeasurableSupProcess X` and, for every
  `t`, `ω ↦ sup_{s ≤ t} ‖X_s(ω)‖` has finite integral.
- *Locally integrable supremum* (`HasLocallyIntegrableSup X 𝓕 P`):
  `Locally (HasIntegrableSup · P) 𝓕 X P`.

**Targets.**

1. *Comparison.* Let `X` be strongly progressive and `ι` have a countable cofinal sequence. Then
   `TauCeti.IsClassD X 𝓕 P` iff the values `X_τ` at all stopping times `τ` with `τ(ω) ≠ ⊤` for every
   `ω` are uniformly integrable (`isClassD_iff_uniformIntegrable_finite`). If `ι` has a
   last time, class DL implies class D (`IsClassDL.isClassD`). Class D implies uniform integrability of
   `X` itself (`IsClassD.uniformIntegrable'`). `X` is of class D (DL) iff `‖X‖` is
   (`isClassD_iff_norm`, `isClassDL_iff_norm`), and both classes are closed under sums, differences and
   negatives (`IsClassD.add`, `IsClassD.sub`, `IsClassD.neg`).
2. *Criteria.* A strongly progressive martingale with values in a Banach space and almost surely
   right-continuous paths is of class DL (`Martingale.isClassDL`); it is of class D iff it is uniformly
   integrable (`Martingale.isClassD_iff_uniformIntegrable`), in particular when `X_t = E[ξ | 𝓕_t]` for
   an integrable `ξ`. A nonnegative submartingale with values in a Banach lattice and
   right-continuous paths is of class DL (`Submartingale.isClassDL`), and of class D iff it is
   uniformly integrable (`Submartingale.isClassD_iff_uniformIntegrable`,
   `Submartingale.uniformIntegrable_bounded_stoppingTime`). These replace Tau Ceti's
   `Martingale.isClassDL_of_ae_isRightContinuous` and `TauCeti.isClassD_of_ae_eq_condExp` (time
   `ℝ≥0`).
3. *Stability.* Classes D and DL, jointly measurable processes, processes with strongly measurable
   supremum process, with integrable supremum and with locally integrable supremum are stable
   (`isStable_isClassD`, `isStable_isClassDL`, `isStable_stronglyMeasurable_uncurry`,
   `isStable_hasStronglyMeasurableSupProcess`, `isStable_hasIntegrableSup`,
   `isStable_hasLocallyIntegrableSup`).
4. *Supremum and class DL.* A strongly progressive process with integrable supremum is of class DL (
   `Integrable.isClassDL`, `HasIntegrableSup.isClassDL`), and with locally integrable supremum it is
   locally of class DL (`HasLocallyIntegrableSup.locally_isClassDL`). A process of class DL is
   locally of class D (`IsClassDL.locally_isClassD`), and on a right-continuous filtration the
   processes locally of class DL are those locally of class D (
   `locally_isClassD_iff_locally_isClassDL`). Under the usual conditions, with `ι` Polish and `P`
   finite, a strongly progressive process with càdlàg paths whose values at bounded stopping times
   are integrable has locally integrable supremum (
   `hasLocallyIntegrableSup_of_integrable_stoppedValue`), so a strongly progressive càdlàg process
   of class DL has one (`IsClassDL.hasLocallyIntegrableSup`; Tau Ceti's `IsClassDL` records only
   uniform integrability, so the strong progressivity is a hypothesis), and for locally strongly
   progressive, locally càdlàg processes: locally class DL ⇔ locally class D ⇔ locally integrable
   supremum (`hasLocallyIntegrableSup_of_locally_isClassDL`,
   `locally_isClassDL_iff_hasLocallyIntegrableSup`, `locally_isClassD_iff_hasLocallyIntegrableSup`).
5. *The supremum process.* Under the usual conditions (`ι` Polish, `P` finite), every strongly
   progressive process has a strongly measurable supremum process
   (`IsStronglyProgressive.hasStronglyMeasurableSupProcess`), and `ω ↦ sup_t ‖X_t(ω)‖` is measurable
   for an adapted process with right-continuous paths (`measurable_iSup_enorm`). An adapted process
   with right-continuous paths and `E[sup_t ‖X_t‖] < ∞` has integrable supremum and is of class D
   (`hasIntegrableSup_of_lintegral_iSup_lt_top`, `isClassD_of_lintegral_iSup_lt_top`). A jointly
   measurable nonnegative real process with nondecreasing paths and integrable values has integrable
   supremum (`hasIntegrableSup_of_monotone`). Integrable suprema and locally integrable suprema of
   adapted right-continuous processes are closed under sums, scalar multiples and differences, and
   under subtracting the initial value (`HasIntegrableSup.add`, `HasIntegrableSup.const_smul`,
   `HasLocallyIntegrableSup.add`, `.const_smul`, `.sub`, `.sub_bot`); a process with integrable
   supremum whose values are a.e. strongly measurable is integrable at each time
   (`HasIntegrableSup.integrable`). An adapted real process with
   right-continuous paths is locally "a.s. nondecreasing with `E[sup_t |A_t|] < ∞`" iff it is a.s.
   nondecreasing with locally integrable supremum (`locally_monotone_lintegral_iff`).
6. *Local submartingales.* Under the usual conditions, with `ι` Polish and `P` finite: a real
   submartingale with càdlàg paths has locally integrable supremum
   (`Submartingale.hasLocallyIntegrableSup`); a real local submartingale has locally integrable
   supremum and is locally of class D (`IsLocalSubmartingale.hasLocallyIntegrableSup`,
   `IsLocalSubmartingale.locally_isClassD_real`); a nonnegative submartingale with values in a Banach
   lattice and right-continuous paths, and a nonnegative local submartingale, are locally of class D
   (`Submartingale.locally_isClassD`, `IsLocalSubmartingale.locally_isClassD`).
7. *Bound on the increasing part.* If `X = M + A` with `X` a real process of class D, `M` a
   martingale and `A` with nondecreasing paths and `A_⊥ = 0`, then `E[sup_t |A_t|] < ∞`
   (`lintegral_iSup_lt_top_of_isClassD`).
8. *Bounded jumps and local martingales.* Under the usual conditions, with `ι` Polish, `P` finite
   and values in a Banach space: an adapted process with càdlàg paths whose jumps (§0.2) are almost
   surely bounded by a constant has locally integrable supremum
   (`hasLocallyIntegrableSup_of_jump_le`), and a local martingale has locally integrable supremum
   (`IsLocalMartingale.hasLocallyIntegrableSup`).

**Route.** Target 1: for a finite stopping time `τ` and a cofinal sequence `(v_n)`,
`X_{τ ∧ v_n} = X_τ` for large `n`, so `X_τ` is the a.e. limit of values at bounded stopping times,
and the closure of a uniformly integrable family under a.e. limits is uniformly integrable (Mathlib
`UniformIntegrable.uniformIntegrable_of_ae_tendsto`). Target 2: by §2.1 target 2,
`X_τ = E[X_T | 𝓕_τ]` for `τ ≤ T`, and Tau Ceti's `MemLp.uniformIntegrable_condExp`; for the
submartingale, §2.1 target 7 dominates `‖X_τ‖` by `E[‖X_T‖ | 𝓕_τ]`. Target 3:
`‖1_{τ > ⊥} X_{τ ∧ σ}‖ ≤ ‖X_{τ ∧ σ}‖` with `τ ∧ σ` bounded when `σ` is. Target 4: for `K ≥ 0` and
`ρ_K = leastGE ‖X‖ K` (§2.5 target 8), `sup_{s ≤ t} ‖X^{ρ_K}_s‖ ≤ K + 1_{ρ_K ≤ t} ‖X_{ρ_K}‖`
(`sup_stoppedProcess_leastGE_le`), and the right side is integrable since `ρ_K ∧ t` is bounded.
Target 6: for a real submartingale `X` with càdlàg paths, `X_τ` is integrable at bounded `τ` (§2.1
target 3), so target 4 applies; locally class D follows from target 4 and the stability of
submartingales (§2.6 target 2). Target 7: `E[A_t] = E[X_t] − E[M_⊥]` is bounded by uniform
integrability of `X`, and monotone convergence. Target 8: along the localizing sequence of the first
times `‖X‖ ≥ n`, the stopped processes `stoppedAtNorm X n` are bounded by `n + C` when the jumps are
bounded by `C` (§2.5 target 8); for a local martingale `M`, `‖M‖` is a local submartingale (Tau
Ceti's `Martingale.norm` on each stage, §2.1 target 7), to which target 6 applies.

*Needs:* §0.2, §1.7, §§2.1–2.6; Mathlib `UniformIntegrable`,
`UniformIntegrable.uniformIntegrable_of_ae_tendsto`, `MeasureTheory.IsStronglyProgressive`,
`MeasureTheory.leastGE`; Tau Ceti `TauCeti.Probability.Martingale.ClassD`,
`TauCeti.MeasureTheory.Function.ConditionalExpectation.UniformIntegrable`.

**Checks.**

- On `ℝ≥0`, Brownian motion is of class DL but not of class D: `|B_τ| ≤ sup_{s ≤ T} |B_s| ∈ L²` for
  `τ ≤ T`, while `E|B_n| = √(2n/π) → ∞`.
- On an index with a last time `T`, class D and class DL coincide (target 1), and a martingale
  with right-continuous paths is of class D (target 2, closed by `X_T`).
- A submartingale need not be of class DL. For a nonnegative local martingale `M` which is not a
  martingale (the inverse of the norm of a three-dimensional Brownian motion started away from `0`),
  `M` is a supermartingale, so `−M` is a submartingale with continuous paths; it is not of class DL,
  since a strongly adapted local martingale of class DL is a martingale. Target 6 gives class D
  only locally.

## Layer 3: The Doob–Meyer decomposition

This layer proves the Doob–Meyer decomposition of real submartingales on an index of the
conventions, without `DenselyOrdered`, in three forms: for càdlàg submartingales of class D when the
index has a last time, for càdlàg submartingales of class DL, and for càdlàg local submartingales,
together with the uniqueness of the decomposition, global and local. The construction follows
Beiglböck, Schachermayer and Veliyev: discrete Doob decompositions along finite meshes of a
countable dense set (§0.1), uniform integrability of the discrete compensators (Tau Ceti), Komlós
convex combinations (§3.1), and an almost sure limit whose predictability is checked at stopping
times. Uniqueness goes through the Doléans measure of an increasing process (§3.3), with no
predictable times. In every form the decomposition is `S = M + A` as an identity of processes (for
every `t` and `ω`), with `M` a càdlàg martingale (local martingale), `A` predictable with càdlàg
nondecreasing paths, and `A_⊥ = 0`. All three forms are real-valued; the Banach-valued compensators
of processes of integrable variation are Layer 4's.

### 3.1 Komlós lemmas

A bounded sequence in a Hilbert space has forward convex combinations that converge (Tau Ceti's
`exists_tendsto_mem_convexHull_image_Ici`, in the Hilbert space and in `L²`:
`exists_tendsto_sum_smul_toLp_and_ae_of_isBounded_range`). This section proves the diagonal form
for countably many sequences with one choice of weights, the truncated `L²` form used by the
Bichteler–Dellacherie theorem (SemimartingaleIntegration §6.2), and the `L¹` form for uniformly
integrable sequences used by Doob–Meyer (Komlós 1967; Beiglböck–Schachermayer–Veliyev 2012). A
*forward convex combination* of a sequence `(x_m)` is a sequence `y_n = Σ_m λ^n_m x_m` with
`λ^n` a finitely supported probability vector on `ℕ` (Mathlib's `StdSimplex ℝ ℕ`) vanishing below
`n`.

**Targets.**

1. *Forward convex combinations of a convergent sequence* converge to the same limit, uniformly over
   all forward convex combinations of its tails (`tendsto_weights_sum_of_forall_lt_eq_zero`,
   `TendstoUniformly_convexTail`); forward convex combinations of forward convex combinations are
   forward convex combinations (`weights_sum_mem_convexTail`, through the iterated convex weights
   `iteratedComb`); convex combinations preserve norm bounds in a normed space and `L¹` bounds
   (`convex_combination_bounded`, `eLpNorm_weights_sum_le`).
2. *Diagonal Komlós lemma in a Hilbert space.* For countably many bounded sequences
   `(x_i(n))_n` in a real Hilbert space there is one sequence of forward convex weights `η_n` such
   that `Σ_m η_n(m) x_i(m)` converges for every `i` (`komlos_convex_weights_diagonal`).
3. *Truncated `L²` Komlós lemma.* Let `P` be finite, `E` a real Hilbert space and `f_n : Ω → E` a.e.
   strongly measurable. There are forward convex weights `η_n` such that for every `i ∈ ℕ` the
   combinations `Σ_m η_n(m) f_m 1_{‖f_m‖ ≤ i}` converge in `L²(P; E)` (`komlos_convergence_L2`).
4. *Komlós lemma in `L¹`* (Beiglböck–Schachermayer–Veliyev 2012, Lemma 2.1). Let `P` be finite,
   `E` a real Hilbert space and `(f_n)` uniformly integrable
   in `L¹(P; E)`. There are `g_n ∈ conv{f_n, f_{n+1}, …}` and `g ∈ L¹(P; E)` with `g_n → g` in `L¹`
   (`komlos_L1`).

**Route.** Target 2: apply the Hilbert-space lemma (Tau Ceti) to the first row, then to the second row
transformed by the first weights, and so on; the stage-`k` weights `iteratedComb cw k`, composed of
the first `k` choices, make the first `k` rows converge (`komlos_step`, `komlos_convex_weights`),
and the diagonal weights `η_n = iteratedComb cw n n` work for every row since forward combinations of
a convergent sequence keep its limit uniformly (target 1, `komlos_uniform_convergence`). Target 3:
target 2 applied in `L²` to the rows `i ↦ (f_m 1_{‖f_m‖ ≤ i})_m`, bounded by `i √P(Ω)`. Target 4:
take the weights of target 3; for each `i` the `L¹` distance between the combinations of `f` and of
its truncations is at most `sup_m E[‖f_m‖ 1_{‖f_m‖ > i}]`, which tends to `0` by uniform
integrability, so the combinations of `f` are Cauchy in `L¹`.

*Needs:* Mathlib `StdSimplex`, `convexHull`, `MeasureTheory.Lp`, `UniformIntegrable`; Tau Ceti
`TauCeti.Analysis.InnerProductSpace.Projection.Minimal`,
`TauCeti.MeasureTheory.Function.Lp.ConvexHull`.

**Checks.**

- In `ℝ`, `x_n = (−1)^n` does not converge, but its forward convex combinations
  `(x_n + x_{n+1})/2 = 0` do.
- Uniform integrability cannot be dropped from target 4: with `f_n = n 1_{[0, 1/n]}` on `[0, 1]`, every
  forward convex combination has integral `1` and tends to `0` a.e., so no forward convex
  combination converges in `L¹`.

### 3.2 Doob–Meyer for class D

Let `ι` be a complete linear order (so it has a least element `⊥` and a last time `⊤`), second
countable for its order topology, with its Borel σ-algebra; `P` finite; `𝓕` satisfying the usual
conditions. Every index of the conventions with a last time is such an order, and so are `ℕ ∪ {∞}`,
closed intervals of `ℝ` and finite orders.

**Targets.**

1. *Discrete decompositions along meshes.* Let `D_n = mesh ι n` be the finite meshes of §0.1, which
   increase to a countable dense set containing `⊥`, `⊤` and the times isolated on either side. For a
   real integrable adapted `S`, the Doob decomposition of `S` sampled along the increasing enumeration
   of `D_n` (Mathlib `predictablePart`, `martingalePart`, with Tau Ceti `Filtration.comp`) gives
   `S|_{D_n} = M^n + A^n`, with `A^n_⊥ = 0`, `A^n_u` measurable for `𝓕` at the predecessor of `u` in
   `D_n`, `A^n` nondecreasing a.s. if `S` is a submartingale. The step extension
   `𝒜^n_t = A^n_u` for `t ∈ (pred_n u, u]`, `𝒜^n_⊥ = 0`, is predictable and adapted
   (`predictableSeqStep`, `isStronglyPredictable_predictableSeqStep`,
   `stronglyAdapted_predictableSeqStep`).
2. *Uniform integrability.* If `S` is a submartingale of class D, the terminal values `A^n_⊤` and
   `M^n_⊤` are uniformly integrable in `n` (Tau Ceti `IsClassDL.uniformIntegrable_predictablePart`;
   then `uniformIntegrable_martingaleSeqTop`, since `M^n_⊤ = S_⊤ − A^n_⊤`).
3. **Doob–Meyer decomposition** (`IsClassD.doob_meyer`; Beiglböck–Schachermayer–Veliyev 2012,
   Theorem 1.1;
   He–Wang–Yan, Chapter V). Let `S` be a real submartingale of class D (`TauCeti.IsClassD S 𝓕 P`)
   with càdlàg paths (for every `ω`). There are processes `M` and `A` with `S = M + A` (for every `t`
   and `ω`), `M` a martingale with càdlàg paths, `A` strongly predictable with càdlàg nondecreasing
   paths, and `A_⊥ = 0`. In particular `S_⊥ = M_⊥`, and `A_⊤` is integrable.

**Route.** (1) Discrete step, target 1. (2) Target 2: the uniform integrability of the `A^n_⊤` is
Tau Ceti's compactness step (the mesh stopping times `τ_n(c) = min{u ∈ D_n : A^n_{succ u} > c}` are
stopping times because `A^n` is predictable, and `E[A^n_⊤ 1_{A^n_⊤ > c}]` is bounded through
`E[S_⊤ − S_{τ_n(c)}]` on `{τ_n(c) < ⊤}`, whose probability is small uniformly in `n` by class D); then
`M^n_⊤ = S_⊤ − S_⊥ − A^n_⊤` up to `S_⊥`. (3) Komlós (§3.1 target 4) gives forward convex weights
`λ^n` with `Σ_m λ^n_m M^m_⊤ → M_∞` in `L¹`; passing to a subsequence, the combinations
`𝒜^n_t = Σ_m λ^n_m 𝒜^m_t` converge a.s. simultaneously at every `t` of the countable dense set, to
`S_t − E[M_∞ | 𝓕_t]`, by conditional Jensen and Borel–Cantelli. (4) Let `M` be the càdlàg
modification (§2.4 target 7) of the martingale `t ↦ E[M_∞ | 𝓕_t]`; under the usual conditions it is a
martingale with càdlàg paths. Put `A = S − M`: its paths are càdlàg, and nondecreasing a.s. because
they are a.s. nondecreasing on the dense set (as limits of nondecreasing step processes) and
right-continuous. (5) Predictability. Let `L_t = limsup_n 𝒜^n_t` (pointwise), a predictable process.
For every finite stopping time `τ`, `limsup_n 𝒜^n_τ ≤ A_τ` a.s., and `E[𝒜^n_τ] → E[A_τ]`: sample at the
mesh ceilings `σ_n` of `τ`, where `𝒜^n_{σ_n}` is the combination of discrete compensators at a mesh
stopping time, and use optional sampling for the discrete martingale parts and for `M` (§2.1
target 2) together with uniform integrability; hence `L_τ = A_τ` a.s. Moreover a.s. `L ≤ A` and
`A_{t−} ≤ L_t` everywhere, so for `ε > 0` the set `{A − L > ε}` is contained in the finite set of jumps
of `A` larger than `ε`; its successive débuts (§1.7) are finite stopping times at which `L = A` a.s.,
so the set is a.s. empty, and `L` and `A` are indistinguishable. (6) On the event `G` of full measure
where `L = A`, `A` is càdlàg and nondecreasing, keep `A := 1_G L`, which is predictable (`G ∈ 𝓕_⊥` by
completeness), càdlàg and nondecreasing for every `ω`, with `A_⊥ = 0`; put `M := S − A`, adapted and
a.s. equal to the càdlàg martingale of (4), hence a martingale with càdlàg paths.

*Needs:* §0.1, §1.2, §1.7, §§2.1–2.4, §2.7, §3.1; Mathlib `MeasureTheory.predictablePart`,
`MeasureTheory.martingalePart`, `IsStronglyPredictable`, `limsup`; Tau Ceti
`TauCeti.Probability.Martingale.DoobMeyer.Discrete`,
`TauCeti.Probability.Martingale.DoobMeyer.UniformIntegrable`,
`TauCeti.Probability.Process.Filtration.Comp`, `TauCeti.Probability.Martingale.ClassD`.

**Checks.**

- On a finite order `{0 < 1 < ⋯ < N}`, where every path is càdlàg and right continuity of the
  filtration is automatic, the decomposition is the Doob decomposition
  `A_n = Σ_{k<n} E[S_{k+1} − S_k | 𝓕_k]`.
- For a Poisson process `N` of rate `α` stopped at a time `T`, on `[0, T]`, `A_t = α t`; the
  predictable compensator is not `N` itself, which is adapted, increasing and càdlàg but not
  predictable (a plausible wrong definition with "adapted" in place of "predictable" accepts `A = S`).

### 3.3 Uniqueness and the Doléans measure of an increasing process

The Doléans measure of an adapted process `A` with nondecreasing right-continuous paths is the
measure `C ↦ E[∫ 1_C(t, ω) dA_t(ω)]` on `ι × Ω`, built from the Stieltjes measures `dA(ω)` of the
paths (§0.3) as a kernel. If `A − B` is a martingale, the Doléans measures of `A` and `B` agree on the
predictable σ-algebra; this is the uniqueness mechanism of the Doob–Meyer decomposition, here
implemented without predictable times through the bounded function `g(x) = x²/(1 + x²)`
(Métivier 13.3–13.4; He–Wang–Yan, Theorem 5.48). The same argument, localized, gives the uniqueness
of the decomposition of local submartingales. Throughout, `ι` is an index of the conventions (only
second countability is used where stated) and `P` is finite where stated.

**Definitions.**

- *Stieltjes kernel* (`kernelOfRightContAdaptedMono X`): the kernel from `Ω` to `ι` sending `ω` to
  the Stieltjes measure `stieltjesMeasureOfMono (X · ω)` of the path (§0.3), if this map is
  measurable, and the zero kernel otherwise.
- *Doléans measure* (`doleansMeasureOfMono P A`): the image under `(ω, t) ↦ (t, ω)` of the composite
  measure `P ⊗ kernelOfRightContAdaptedMono A` on `Ω × ι`.
- *Restriction to `[⊥, b]`* (`Filtration.restrictIcc 𝓕 b`): the filtration indexed by the
  interval `[⊥, b]`, with `𝓕_t` at `t`.

**Targets.**

1. *Measurability of the Stieltjes measures.* For a process with measurable values and
   nondecreasing right-continuous paths, `ω ↦ dX(ω)` is measurable
   (`measurable_stieltjesMeasureOfMono`, through `StieltjesFunction.measurable_measure_restrict_Ioc`);
   for an adapted such process the kernel sends `ω` to `dX(ω)`
   (`kernelOfRightContAdaptedMono_apply`), gives no mass to `{⊥}`, and is s-finite
   (`kernelOfRightContAdaptedMono_singleton_bot`, `isSFiniteKernel_kernelOfRightContAdaptedMono`).
2. *Doléans measure API.* For `A` adapted with nondecreasing right-continuous paths: `μ_A` charges
   neither `{⊥} × Ω` nor `ι × N` for null `N`; `μ_A(C) = E[dA(·)(C_ω)]` for measurable `C`;
   `∫ f dμ_A = E[∫ f(t, ω) dA_t(ω)]` for measurable `f ≥ 0`, and, when `μ_A` is finite (for
   instance when `P` is finite and `sup_t E[A_t − A_⊥] < ∞`, by the bound below), for bounded
   measurable `f`; integrability of every `A_t` does not suffice (`A_t = t` on `ℝ≥0`)
   (`doleansMeasureOfMono_singleton_bot_prod`, `doleansMeasureOfMono_univ_prod_eq_zero`,
   `doleansMeasureOfMono_apply`, `lintegral_doleansMeasureOfMono`, `integral_doleansMeasureOfMono`).
   For `A` integrable: `μ_A((a, b] × F) = E[1_F (A_b − A_a)]` and `μ_A([⊥, b] × F) = E[1_F(A_b − A_⊥)]`
   (`doleansMeasureOfMono_Ioc_prod`, `doleansMeasureOfMono_Iic_prod`); the total mass is at most
   `sup_t E[A_t − A_⊥]`, so `μ_A` is finite when this is finite (`doleansMeasureOfMono_univ_le`,
   `isFiniteMeasure_doleansMeasureOfMono_of_integral_le`); with a last time `⊤`,
   `μ_A((i, ⊤] × F) = E[1_F(A_⊤ − A_i)]` and the total mass is `E[A_⊤ − A_⊥]`
   (`doleansMeasureOfMono_Ioi_prod`, `doleansMeasureOfMono_univ`).
3. *Martingale differences.* If `A`, `B` are adapted, integrable, with nondecreasing right-continuous
   paths and `A − B` is a martingale, then `μ_A` and `μ_B` agree on the predictable subsets of
   `[⊥, T] × Ω` for every `T` (`doleansMeasureOfMono_inter_Iic_prod_eq_of_martingale`); with a last
   time, on the predictable σ-algebra (`doleansMeasureOfMono_trim_eq_of_martingale`,
   `doleansMeasureOfMono_eq_of_martingale`), and `E[∫ H dA] = E[∫ H dB]` for every bounded predictable
   `H` (`integral_integral_stieltjesMeasureOfMono_eq_of_martingale`,
   `IsStronglyPredictable.integral_integral_stieltjesMeasureOfMono_eq`).
4. *Restriction to `[⊥, b]`.* `Filtration.restrictIcc 𝓕 b` is complete (right-continuous) when `𝓕`
   is; the restriction of a predictable process is predictable for it
   (`IsStronglyPredictable.restrictIcc`), and a martingale (predictable process) on `[⊥, b]` read
   through `t ↦ min(t, c)`, `c ≤ b`, is a martingale (predictable process) on `ι`.
5. **Uniqueness** (`indistinguishable_of_martingale_sub`, `doob_meyer_unique`,
   `doob_meyer_unique_of_integrable`). Let `ι` be an index of the conventions and `P` finite. If `A`
   and `B` are strongly predictable, integrable, with nondecreasing right-continuous paths (every
   `ω`), `A_⊥ = B_⊥` a.s. and `A − B` is a martingale, then `A` and `B` are indistinguishable. Hence if
   `M + A = M' + A'` with `M`, `M'` martingales and `A`, `A'` as above with `A_⊥ = A'_⊥` a.s., then
   `A`, `A'` are indistinguishable and so are `M`, `M'`; integrability of `A` and `A'` may be replaced
   by integrability of `S = M + A`. No usual conditions and no class D hypothesis are needed. With a
   last time: `A_⊤ = B_⊤` a.s. (`ae_eq_top_of_martingale_sub`,
   `indistinguishable_of_martingale_sub_of_orderTop`).
6. **Local uniqueness** (`indistinguishable_of_isLocalMartingale_sub`,
   `doob_meyer_unique_of_isLocalMartingale`; He–Wang–Yan, Theorem 5.48). Let `P` be finite. If `A` and
   `B` are strongly predictable with nondecreasing right-continuous paths and locally integrable
   supremum, `A_⊥ = B_⊥` a.s. and `A − B` is a local martingale, then `A` and `B` are
   indistinguishable; so are the parts of two decompositions `M + A = M' + A'` with `M`, `M'` local
   martingales. For differences of such processes: if `(A₁ − A₂) − (B₁ − B₂)` is a local martingale and
   the initial values agree, then `A₁ − A₂` and `B₁ − B₂` are indistinguishable, under the usual
   conditions (`indistinguishable_sub_of_isLocalMartingale`).

**Route.** Target 3: the predictable rectangles `(s, t] × F`, `F ∈ 𝓕_s`, and `{⊥} × F` form a
π-system generating the predictable σ-algebra; on them the two measures agree by the martingale
property (`Martingale.setIntegral_sub_eq`, §2.1), and they are finite on `[⊥, T] × Ω`. Target 5 with a
last time: let `N = A − B`, `g(x) = x²/(1 + x²)` and `φ(x, y) = (x + y)/((1 + x²)(1 + y²))`, so that
`g(y) − g(x) = φ(x, y)(y − x)` and `|φ| ≤ 1`. Along the meshes `D_n` (§0.1),
`g(N_⊤) − g(N_⊥) = Σ_{u ∈ D_n} φ(N_{pred u}, N_u)(N_u − N_{pred u})`, which is `∫ H^n dA − ∫ H^n dB` for
the step integrand `H^n` equal to `φ(N_{pred u}, N_u)` on the cell `(pred u, u]` (`stepInt`), bounded
by `1`. As `n → ∞`, `H^n(t, ω) → H(t, ω) = φ(N_{t−}(ω), N_t(ω))` for every `t ≠ ⊥` (`limInt`; here
`N_{t−}` is the value at the predecessor of `t` if `t` has one and the left limit otherwise,
`DoobMeyerUniqueness.leftVal`), by right continuity of `N` and convergence of the cells to `t`.
The integrands `φ(N_{pred u}, N_t)` on `(pred u, u]` (`stepInt'`) are predictable, because `N` is,
and converge to the same `H`, so `H` is a bounded predictable process. By dominated convergence
(`dA`, `dB` are finite), `E[g(N_⊤)] − E[g(N_⊥)] = E[∫ H dA] − E[∫ H dB]`, which vanishes by target 3.
So `E[g(N_⊤)] = 0`, `N_⊤ = 0` a.s., and `N_t = E[N_⊤ | 𝓕_t] = 0` a.s.; right continuity gives
indistinguishability. On a general index, apply this on each `[⊥, b]` through target 4, for `b` along
a cofinal sequence. Target 6:
localize along `τ_n` (minimum of localizing sequences for `A − B` and for the integrable suprema);
`1_{τ_n > ⊥}(A − B)^{τ_n}` is a martingale and the stopped `A`, `B` are integrable and predictable
(§2.5), so target 5 applies to them; separation (§2.5 target 7) concludes.

*Needs:* §0.1, §0.3, §1.2, §§2.1–2.7; Mathlib `ProbabilityTheory.Kernel`,
`MeasureTheory.Measure.compProd`, `StieltjesFunction`, `MeasurableSpace.induction_on_inter`,
`IsStronglyPredictable`, `Filtration.predictable`; Tau Ceti
`TauCeti.Probability.Process.Predictable.Basic`.

**Checks.**

- On `ℕ`, `μ_A({n} × F) = E[1_F(A_n − A_{n−1})]`, and target 5 is the uniqueness of the Doob
  decomposition: a predictable martingale with `N_0 = 0` vanishes.
- Predictability cannot be weakened to adaptedness in target 5: for a Poisson process `N` of rate
  `α`, both `A = N` and `B_t = α t` are adapted, increasing, right-continuous, with `A − B` a
  martingale and `A_0 = B_0`, but they are not indistinguishable.

### 3.4 Class DL and local submartingales

On an index without last time the class D hypothesis is too strong (Brownian motion is not of
class D) and the decomposition is obtained under class DL, by restriction to the intervals
`[⊥, b]`, and for local submartingales by localization, uniqueness and gluing. Throughout, `ι` is an
index of the conventions (for the class DL form, second countable suffices), `P` is finite and `𝓕`
satisfies the usual conditions.

**Definitions.**

- For a local submartingale `X` with càdlàg paths, `IsLocalSubmartingale.martingalePart X hX hc` and
  `IsLocalSubmartingale.predictablePart X hX hc` are the processes `M` and `A` of target 3, chosen
  once and for all.

**Targets.**

1. *Increments.* For a real submartingale `S` of class DL with càdlàg paths and `a ≤ b`, the
   increment `S_{t ∧ b} − S_{t ∧ a}` equals `N_t + B_t` for every `t`, with `N` a martingale with
   càdlàg paths and `B` predictable with càdlàg nondecreasing paths, `B_t = 0` for `t ≤ a`
   (`IsClassDL.exists_doob_meyer_increment`).
2. **Doob–Meyer decomposition, class DL** (`IsClassDL.doob_meyer`). A real submartingale of class DL
   (`TauCeti.IsClassDL S 𝓕 P`) with càdlàg paths is `S = M + A` (every `t`, `ω`) with `M` a
   martingale with càdlàg paths, `A` strongly predictable with càdlàg nondecreasing paths, and
   `A_⊥ = 0`.
3. **Doob–Meyer decomposition, local submartingales** (`IsLocalSubmartingale.doob_meyer`). A real
   local submartingale `X` with càdlàg paths is `X = M + A` (every `t`, `ω`) with `M` a local
   martingale with càdlàg paths, `A` strongly predictable with càdlàg nondecreasing paths and locally
   integrable supremum, and `A_⊥ = 0`. The processes `martingalePart` and `predictablePart` have these
   properties (`martingalePart_add_predictablePart`, `isLocalMartingale_martingalePart`,
   `cadlag_martingalePart`, `isStronglyPredictable_predictablePart`, `cadlag_predictablePart`,
   `hasLocallyIntegrableSup_predictablePart`, `monotone_predictablePart`, `predictablePart_bot`).
4. *The compensator.* If `X − A` is a local martingale for a strongly predictable `A` with
   right-continuous nondecreasing paths, locally integrable supremum and `A_⊥ = 0` a.s., then `A` is
   indistinguishable from `predictablePart X` (`IsLocalSubmartingale.predictablePart_eq_of_isLocalMartingale`).

**Route.** Target 1: `S` restricted to `[⊥, b]` is of class D for `Filtration.restrictIcc 𝓕 b`, which
satisfies the usual conditions (§3.3 target 4); §3.2 gives `S = M' + A'` on `[⊥, b]`; read `M'`, `A'`
through `t ↦ min(t, b)` and `t ↦ min(t, a)` and subtract. Target 2: choose a nondecreasing cofinal
sequence `(U_k)` with `U_0 = ⊥`, decompose the increments of `S` between `U_k` and `U_{k+1}` by
target 1, and sum: at each `t` only finitely many increments are nonzero. Target 3: by §2.7 target 6
and §2.6 target 2, `X` is locally a càdlàg submartingale of class D; take a localizing sequence
`(τ_n)` nondecreasing for every `ω` (§2.5 target 2). Decompose each
`1_{τ_n > ⊥} X^{τ_n} = M'^n + A'^n` by target 2. By uniqueness (§3.3 target 5) applied to
`1_{τ_n > ⊥} X^{τ_n} = 1_{τ_n > ⊥}(M'^{n+1})^{τ_n} + 1_{τ_n > ⊥}(A'^{n+1})^{τ_n}`, the stopped
`A'^{n+1}` is indistinguishable from `A'^n`; this exact compatibility uses the everywhere monotonicity
of `(τ_n)`. Glue the `A'^n` (§2.5 target 7) into `A`, equal to `0` off an event `G ∈ 𝓕_⊥` of full
measure; `A` is predictable as the pointwise limit of the predictable `1_G A'^n`, nondecreasing,
càdlàg, `A_⊥ = 0`, with locally integrable supremum (§2.7 target 5 for the stopped processes); and
`X − A` is a local martingale since its stopped processes are adapted modifications of the `M'^n`.
Target 4: §3.3 target 6.

*Needs:* §§2.5–2.7, §§3.2–3.3; Tau Ceti `TauCeti.Probability.Martingale.ClassD`.

**Checks.**

- On `ℕ`, where right continuity of the filtration is automatic, for a submartingale `X`,
  `predictablePart X n = Σ_{k<n} E[X_{k+1} − X_k | 𝓕_k]` a.s. (Mathlib's discrete `predictablePart`),
  by target 4.
- On `ℝ≥0`, for Brownian motion `B`, `B²` is a submartingale of class DL with `B²_t = (B²_t − t) + t`:
  `predictablePart (B²) t = t` up to indistinguishability.
- For a Poisson process `N` of rate `α` (class DL on `ℝ≥0`), `predictablePart N t = α t` up to
  indistinguishability.

## Layer 4: Finite variation, projections and compensators

This layer builds the processes of finite variation and the pathwise Lebesgue–Stieltjes integral
against them, the optional and predictable projections, and the compensator (dual predictable
projection) of a process with locally integrable variation, with values in a Banach space. It
ends with the jumps of compensators and with the decomposition of a local martingale into a
locally square-integrable martingale with small jumps and a local martingale of finite variation
(He–Wang–Yan 7.17). The Stieltjes integral `∫ B(V, dA)` pairs an integrand with values in a normed
space `E` with an integrator with values in a Banach space `F` through a continuous bilinear map
`B : E →L[ℝ] F →L[ℝ] G`, and runs over `]⊥, t]`, so that it vanishes at `⊥`. The compensator is
defined for every normed space by choice among the processes with the defining property; it is
unique for every Banach space, exists for real processes through the Doob–Meyer theorem of
Layer 3, and exists for processes with values in a space with the Radon–Nikodym property through a
Radon–Nikodym density of vector measures on the predictable σ-algebra (Métivier 15.8). On `ℕ`,
every process has finite variation, the Stieltjes integral is the discrete martingale transform
`∑_{0 < k ≤ n} B(V_k, A_k − A_{k−1})`, the predictable projection of `X` is `E[X_n | 𝓕_{n−1}]`, and
the compensator is the predictable part of Doob's decomposition.

Notation of the layer. For a path `f` of finite variation, `df` is its Stieltjes measure and `|df|`
the variation measure of `df`; `Var(A)` (also written `|A|`) is the variation process of `A` from
`⊥`; `A^τ` is `A` stopped at `τ` and `1_{τ > ⊥} A^τ` the stopped process of the localization
convention (§1.1); `𝒱`, `𝒜` and `𝒜_loc` are the adapted processes with
finite variation, with integrable variation and with locally integrable variation, and `𝒜⁺_loc`
the real increasing ones in `𝒜_loc`.

### 4.1 The pathwise Stieltjes integral

A right-continuous function `f : ι → F` of locally bounded variation, with `F` a Banach space,
defines a Stieltjes measure `df` on `ι`. It need not be finite (think of `f = id` on `ℝ≥0`), so the
integral up to `t` is taken against the finite vector measure of `f` stopped at `t`. The integral
pairs an `E`-valued integrand with `df` through a continuous bilinear map `B`; the integrand need
only be integrable against the variation `|df|` in the sense of strong measurability, so no
separability is assumed on `E`. This is the deterministic layer that §4.3 applies path by path. In
this section `ι` is a linear order with least element `⊥`, with a second-countable order topology in
which closed bounded intervals are compact, and its Borel σ-algebra (every index of the conventions
is one); the statements about left limits and jumps assume `ι` conditionally complete. `E` and `G`
are real normed spaces, `F` a real Banach space, `B : E →L[ℝ] F →L[ℝ] G`.

**Definitions.**

- *Stieltjes measure up to `t`* (`stieltjesMeasureIic f t`). For `f : ι → F` and `t ∈ ι`, the
  Stieltjes vector measure (§0.3, `BoundedVariationOn.stieltjesMeasure`) of the stopped function
  `s ↦ f(min s t)` when that function has bounded variation on `ι`, and the zero vector measure
  otherwise. Its variation is a finite measure.
- *Stieltjes integral* (`stieltjesIntegral B v f t`). For `v : ι → E`, the integral of `v` over
  `]⊥, t]` against `stieltjesMeasureIic f t`, paired by `B`: Mathlib's
  `MeasureTheory.VectorMeasure.integral` of `v` against the restriction of
  `stieltjesMeasureIic f t` to `Ioc ⊥ t`, written `∫_{]⊥, t]} B(v, df)`. It is `0` at `t = ⊥` and
  `0` when `v` is not integrable against the variation (Mathlib's convention).

**Targets.** Throughout, `f` is right-continuous with locally bounded variation on `ι`.

1. *Variation of sums and of stopped functions.*
   `eVariationOn (f + g) s ≤ eVariationOn f s + eVariationOn g s` and
   `eVariationOn (−f) s = eVariationOn f s` (`eVariationOn_add_le`), with the corresponding closure
   of `BoundedVariationOn` and `LocallyBoundedVariationOn` under `+`, `−`, negation, and constants
   (`boundedVariationOn_const`). The variation of `s ↦ f(min s t)` on `[a, b]` is the variation of
   `f` on `[min a t, min b t]` (`eVariationOn_comp_min_Icc`); a function of locally bounded
   variation stopped at `t` has bounded variation
   (`LocallyBoundedVariationOn.boundedVariationOn_comp_min`); stopping preserves right continuity
   (`IsRightContinuous.comp_min`), and the right limit of a right-continuous function is the
   function (`IsRightContinuous.rightLim_eq`). On a conditionally complete `ι`, a function of
   locally bounded variation with values in a complete space has a left limit at every point
   (`LocallyBoundedVariationOn.tendsto_leftLim`).
2. *Masses of intervals and atoms.* For `a ≤ b`, `df` up to `t` gives mass `f(min b t) − f(min a t)`
   to `]a, b]`
   (`stieltjesMeasureIic_Ioc`) and no mass to `{⊥}` (`stieltjesMeasureIic_singleton_bot`,
   `stieltjesMeasureIic_botSet`). For `s ≤ t`, the restriction of `stieltjesMeasureIic f t` to
   `Iic s` is `stieltjesMeasureIic f s` (`restrict_stieltjesMeasureIic`); the measure of `f`
   stopped at `a` is `stieltjesMeasureIic f (min t a)` (`stieltjesMeasureIic_comp_min`). On a
   conditionally complete `ι`, for `s ≤ t` the mass of `{s}` is the jump `Δf(s)`
   (`stieltjesMeasureIic_singleton`): `f(s) − f(p)` if `s` covers `p`, `f(s) − f(s−)` at a limit
   point, `0` at `⊥`; for a vector measure `ν` of finite variation on `ι`, the jump at `s ≠ ⊥` of
   `x ↦ ν(Iic x)` is `ν{s}` (`MeasureTheory.VectorMeasure.jump_apply_Iic`).
3. *Variation measure.* `|df|(]a, b]) = eVariationOn f [min a t, min b t]` for `a ≤ b`
   (`variation_stieltjesMeasureIic_Ioc`), `|df|(ι) = eVariationOn f (Iic t)`
   (`variation_stieltjesMeasureIic_univ`), and `|df|` is carried by `]⊥, t]`
   (`variation_stieltjesMeasureIic_Ioi`, `variation_stieltjesMeasureIic_compl_Ioc_bot`,
   `ae_mem_Ioc_variation_stieltjesMeasureIic`).
4. *Linearity in the integrator.* `stieltjesMeasureIic` is additive, commutes with negation and with
   real scalars, ignores additive constants and vanishes for constant functions (
   `stieltjesMeasureIic_add`, `stieltjesMeasureIic_neg`, `stieltjesMeasureIic_smul`,
   `stieltjesMeasureIic_add_const`, `stieltjesMeasureIic_const`); the same holds for the integral of
   a `v` integrable against the variations of both integrators (`stieltjesIntegral_add_right`,
   `stieltjesIntegral_neg_right`, `stieltjesIntegral_smul_right`, `stieltjesIntegral_const_right`,
   `stieltjesIntegral_zero_right`).
5. *Increasing integrators.* A `StieltjesFunction ι` has locally bounded variation and is
   right-continuous; its measure up to `t` is the signed measure of the restriction to `Iic t` of
   its Stieltjes measure (`StieltjesFunction.stieltjesMeasureIic_eq_toSignedMeasure`), and for an
   increasing right-continuous `g : ι → ℝ` and `v` with values in a normed space, `∫_{]⊥, t]} v dg`
   (with `B` the flipped scalar multiplication) is the Bochner integral of `v` over `]⊥, t]` against
   the Stieltjes measure of `g` of §0.3
   (`StieltjesFunction.stieltjesIntegral_eq_setIntegral_measure`,
   `stieltjesIntegral_eq_setIntegral_of_monotone`).
6. *Basic API of the integral.* It vanishes at `⊥` and for `v = 0`; it depends only on `v` on
   `]⊥, t]` (`stieltjesIntegral_congr`); it is linear in `v` for integrable integrands
   (`stieltjesIntegral_add`, `stieltjesIntegral_neg`, `stieltjesIntegral_sub`,
   `stieltjesIntegral_smul`, `stieltjesIntegral_finsetSum`) and additive in `B`
   (`stieltjesIntegral_add_cbm`); `∫ B(c y, df) = B(y, ∫ c df)` for real `c` and a fixed vector `y`
   (`stieltjesIntegral_smul_const`). Integrability up to `t` implies integrability up to `s ≤ t`
   (`MeasureTheory.VectorMeasure.Integrable.stieltjesMeasureIic_of_le`), and a strongly measurable
   function bounded on `]⊥, t]` is integrable up to `t`
   (`integrable_stieltjesMeasureIic_of_norm_le`). For `t ≤ T`, the integral up to `t` is computed
   with the measure up to `T` (`stieltjesIntegral_eq_setIntegral`), its increments are integrals
   over `]s, t]` (`stieltjesIntegral_sub_stieltjesIntegral`), and it is the mass of `Iic t` of the
   vector measure with density `v` with respect to `stieltjesMeasureIic f T`
   (`stieltjesIntegral_eq_withDensity_Iic`).
7. *Step functions* (complete `G`). For `a ≤ b`,
   `∫_{]⊥, t]} B(e 1_{]a, b]}, df) = B(e, f(min b t) − f(min a t))`
   (`stieltjesIntegral_indicator_Ioc`), `∫_{]⊥, t]} B(e, df) = B(e, f(t) − f(⊥))`
   (`stieltjesIntegral_const`), and the integral of `e₀ 1_{{⊥}} + ∑_p e_p 1_{]a_p, b_p]}` with
   `a_p ≤ b_p` is `∑_p B(e_p, f(min b_p t) − f(min a_p t))`: the value at `⊥` does not contribute
   (`stieltjesIntegral_indicator_bot_add_sum_indicator_Ioc`).
8. *Bounds.* `‖∫_{]⊥, t]} B(v, df)‖ ≤ ‖B‖ ∫_{]⊥, t]} ‖v‖ d|df|`, and the same with extended norms
   and lower integrals (`norm_stieltjesIntegral_le`, `eNorm_stieltjesIntegral_le`).
9. *Convergence theorems.* Dominated convergence: if `V_n → v` `|df|`-almost everywhere with
   `‖V_n‖ ≤ h`, `h` integrable against `|df|` up to `t`, then the integrals converge
   (`tendsto_stieltjesIntegral_of_dominated_convergence`); with `h` integrable up to `T`, the
   convergence is uniform in `t ≤ T`
   (`tendstoUniformlyOn_stieltjesIntegral_of_dominated_convergence`). Bounded convergence: strongly
   measurable `V_n` bounded by a constant on `]⊥, t]` and converging pointwise there
   (`tendsto_stieltjesIntegral_of_norm_le`).
10. *Paths of the integral.* If `v` is integrable up to every `t`, then `t ↦ ∫_{]⊥, t]} B(v, df)` is
    right-continuous (`isRightContinuous_stieltjesIntegral`), has at `s` the left limit
    `(v·df)(]⊥, s[)` (`tendsto_stieltjesIntegral_nhdsLT`), is càdlàg
    (`isCadlag_stieltjesIntegral`), has locally bounded variation
    (`locallyBoundedVariationOn_stieltjesIntegral`), with variation on `[a, b]`, `b ≤ T`, at most
    `‖B‖ ∫_{]a, b]} ‖v‖ d|df|` (`eVariationOn_stieltjesIntegral_Icc_le`). Its Stieltjes measure up
    to `t` is the vector measure with density `v` with respect to `stieltjesMeasureIic f t`, paired
    by `B` (`stieltjesMeasureIic_stieltjesIntegral`, `G` complete). On a conditionally complete `ι`,
    its jump at `s` is `B(v(s), Δf(s))` (`jump_stieltjesIntegral`).
11. *Stopping.* Integrating against `f` stopped at `a` is integrating up to `min t a`
    (`stieltjesIntegral_comp_min`), and so is integrating `1_{Iic a} v`
    (`stieltjesIntegral_indicator_Iic`).
12. *Associativity* (`stieltjesIntegral_assoc`). Let `B₁ : E →L H →L I`, `B₂ : F →L G →L H`,
    `B₃ : E →L F →L J`, `B₄ : J →L G →L I` with `B₁(x, B₂(y, z)) = B₄(B₃(x, y), z)` (`G`, `H`, `I`
    complete), `f : ι → G`, `v` integrable against `df` up to every time, `w` strongly measurable
    with `‖w‖ ‖v‖` integrable against `|df|` up to `t`. Then `w` is integrable against
    `d(∫ B₂(v, df))` up to `t` (`integrable_stieltjesMeasureIic_stieltjesIntegral`) and
    `∫_{]⊥, t]} B₁(w, d(∫ B₂(v, df))) = ∫_{]⊥, t]} B₄(B₃(w, v), df)`.
13. *Continuous linear maps.* For `M : G →L[ℝ] H`, `∫ B(v, d(M ∘ f)) = ∫ B_M(v, df)` with
    `B_M(x, y) = B(x, M y)` (`stieltjesIntegral_continuousLinearMap_comp_right`); for
    `L : E' →L[ℝ] E`, `∫ B(L ∘ v, df) = ∫ (B ∘ L)(v, df)`
    (`stieltjesIntegral_continuousLinearMap_comp`); for an integrator `A` with values in the dual of
    `E`, `∫ ⟨v, d(A ∘ L)⟩ = ∫ ⟨L ∘ v, dA⟩` (`stieltjesIntegral_apply_comp_right`) and
    `∫ ⟨φ y, dA⟩ = ∫ φ d⟨y, A⟩` for a strongly measurable real `φ` bounded on `]⊥, t]`
    (`stieltjesIntegral_apply_smul_const`).
14. *On `ℕ`.* Every function `ℕ → F` is right-continuous with locally bounded variation
    (`isRightContinuous_nat`, `locallyBoundedVariationOn_nat`), `df{k} = f(k) − f(k − 1)` for
    `0 < k ≤ n` (`stieltjesMeasureIic_nat_singleton`), and
    `∫_{]0, n]} B(v, df) = ∑_{0 < k ≤ n} B(v_k, f_k − f_{k−1})` (`stieltjesIntegral_nat`).

**Route.** The stopped function `s ↦ f(min s t)` has bounded variation (target 1), so
`stieltjesMeasureIic f t` is the Stieltjes measure of §0.3, whose values on `]a, b]` and on `{⊥}`
give target 2; restriction and the measure of the integral (target 10) follow from the uniqueness of
a vector measure of finite variation given its values on the intervals `]a, b]` and on `{⊥}` (§0.3),
since both sides agree there by target 6. The variation identities reduce to the Stieltjes measure
of §0.3 and to the additivity of `eVariationOn`. The jump formula: the integral is the distribution
function `x ↦ (v·df)(Iic x)` of the vector measure with density, and the jump of a distribution
function at `s ≠ ⊥` is the mass of `{s}`, by continuity of vector measures along `Iic`/`Iio`
sequences (in the order of `ι`, through the predecessor of `s` when `s` covers one). Dominated
convergence is Mathlib's dominated convergence theorem for vector-measure integrals; the uniform
version bounds `sup_{t ≤ T} ‖∫_{]⊥, t]} B(V_n − v, df)‖` by `‖B‖ ∫_{]⊥, T]} ‖V_n − v‖ d|df|` and
applies dominated convergence to the real integrals. Associativity is target 10 followed by the
integral against a vector measure with density (§0.3, `integral_withDensity_eq_integral`). Target 13
applies associativity with `B₂(r, y) = r M y`, since `M ∘ f − M(f(⊥)) = ∫ B₂(1, df)`.

*Needs:* §0.2, §0.3; Mathlib `MeasureTheory.VectorMeasure.integral`,
`MeasureTheory.VectorMeasure.withDensity`, `MeasureTheory.VectorMeasure.variation`,
`MeasureTheory.VectorMeasure.tendsto_integral_of_dominated_convergence`, `eVariationOn`,
`LocallyBoundedVariationOn`, `StieltjesFunction`, `IsRightContinuous`.

**Checks.**

- On `ℕ`, `∫_{]0, n]} B(v, df) = ∑_{0 < k ≤ n} B(v_k, f_k − f_{k−1})` and the jump at `n` is
  `B(v_n, f_n − f_{n−1})`: the discrete martingale transform of `v` against `f`.
- `∫_{]⊥, t]} 1 df = f(t) − f(⊥)`, not `f(t)`: the measure has no atom at `⊥` (a definition
  integrating over `[⊥, t]` against a measure with mass `f(⊥)` at `⊥` would give `f(t)`).
- On `ℝ≥0` with `f = 1_{[1, ∞[}` and `v(s) = s`, `∫_{]0, t]} v df = 1_{t ≥ 1}`: the integrand is
  evaluated at the jump time, `Δf(1) = 1`, and the integral is right-continuous at `1`.

### 4.2 Processes of finite variation

This section defines the classes `𝒱`, `𝒜` and `𝒜_loc`, the variation process and the positive and
negative variations, proves their stability under stopping and their measurability, relates
integrable variation to integrable suprema, and proves that a predictable process of finite
variation has locally integrable variation (Jacod–Shiryaev I.3.10). It also restates at the general
index Tau Ceti's variation results for continuous paths and its vanishing theorem for continuous
martingales of finite variation.

**Definitions.**

- *Finite variation* (`HasFiniteVariation X`, a structure). `X : ι → Ω → E`, `E` a pseudo-emetric
  space: every path `t ↦ X_t(ω)` is right-continuous and has locally bounded variation on `ι`
  (bounded variation on every `[a, b]`), for every `ω`. With adaptedness, this is the class `𝒱`.
- *Integrable variation* (`HasIntegrableVariation X P`). `X` has finite variation and
  `∫⁻ eVariationOn (X · ω) ι dP(ω) < ∞`: the expected total variation over all of `ι` is finite.
  With adaptedness, this is the class `𝒜`.
- *Locally integrable variation* (`HasLocallyIntegrableVariation X 𝓕 P`). `X` has integrable
  variation locally, in the sense of `ProbabilityTheory.Locally` (§2.5).
  With adaptedness, this is `𝒜_loc`.
- *Variation process* (`variationProcess X a`). For `X : ι → Ω → E`, `E` pseudo-emetric, and a
  starting time `a`, the real process `t ↦ variationOnFromTo (X · ω) ι a t` (Mathlib's signed
  variation): for `a ≤ t` it is `(eVariationOn (X · ω) [a, t]).toReal`, for `t < a` it is minus the
  variation on `[t, a]`. The variation process of `X` is `Var(X) = variationProcess X ⊥`.
- *Positive and negative variations* (`posVariationProcess A`, `negVariationProcess A`). For real
  `A`, `A⁺ = (Var(A) + A − A_⊥)/2` and `A⁻ = (Var(A) − (A − A_⊥))/2`, so that
  `A⁺ − A⁻ = A − A_⊥` and `A⁺ + A⁻ = Var(A)`.

**Targets.**

1. *Variation over countable and dense sets.* The variation over `s` is the supremum over monotone
   tuples `Fin (n + 1) → s` of the sums of distances (`eVariationOn_eq_iSup_fin`). For `f`
   continuous within `s` on `s` and `t` dense in `s` (separable `ι`),
   `eVariationOn f s = eVariationOn f t` (`eVariationOn_eq_comp_val_of_dense`). For `f`
   right-continuous within `s` at every point of `s`, the same holds for every dense `t` containing
   the points of `s` isolated on the right in `s` (`eVariationOn_eq_comp_val_of_dense_Ioi`,
   second-countable `ι`), and symmetrically for left-continuous `f`
   (`eVariationOn_eq_comp_val_of_dense_Iio`). The variation is invariant under isometries of the
   values (`Isometry.eVariationOn_comp`, `Isometry.variationProcess_comp`). If the increments of `f`
   are bounded by those of `g`, `eVariationOn f s ≤ eVariationOn g s`
   (`eVariationOn_le_of_edist_le`).
2. *Measurability of the variation.* For a countable `s` and `X_i` strongly measurable for
   `i ∈ s`, `ω ↦ eVariationOn (X · ω) s` is measurable (`measurable_eVariationOn_of_countable`); the
   same holds for paths continuous on `s` (separable `ι`), right-continuous within `s` or
   left-continuous within `s` (second-countable `ι`)
   (`measurable_eVariationOn_of_continuousWithinAt`, `..._Ioi`, `..._Iio`). Consequently, for a
   strongly adapted process with continuous, right-continuous or left-continuous paths, the
   variation process from `a` is `𝓕_t`-measurable at every `t ≥ a`, and adapted for `a = ⊥`
   (`MeasureTheory.StronglyAdapted.measurable_variationProcess_of_continuous`,
   `..._of_continuousWithinAt_Ioi`, `..._of_continuousWithinAt_Iio`, and the `adapted_` versions).
3. *Variation process.* It vanishes at the starting time (`variationProcess_self`), is nonnegative
   after it (`variationProcess_nonneg`), equals `(eVariationOn (X · ω) [a, t]).toReal` for `a ≤ t`
   (`variationProcess_eq_toReal_eVariationOn_Icc`), and for a path of locally bounded variation it
   is monotone on all of `ι` (`monotone_variationProcess`), its increments dominate those of the
   path, `edist(X_t, X_s) ≤ V_t − V_s` and `|A_t − A_s| ≤ V_t − V_s` for real `A`
   (`edist_le_variationProcess_sub`, `abs_sub_le_variationProcess_sub`), and the variation on
   `[s, t]` is `V_t − V_s` (`eVariationOn_Icc_eq_ofReal_variationProcess_sub`). For a monotone real
   path, `Var(A) = A − A_⊥` (`variationProcess_of_monotone`). With `a = ⊥`,
   `Var(X)_t = (eVariationOn (X · ω) (Iic t)).toReal`, bounded by the total variation
   (`variationProcess_bot_eq_toReal_eVariationOn_Iic`, `ofReal_variationProcess_le_eVariationOn`),
   and `eVariationOn (X · ω) s ≤ eVariationOn (Var(X) · ω) s`
   (`eVariationOn_le_eVariationOn_variationProcess`). A monotone real path vanishing at `⊥` has
   total variation at most its supremum (`eVariationOn_univ_le_iSup_enorm_of_monotone`).
4. *Right continuity and jumps of the variation.* If a path is right-continuous with locally bounded
   variation, so is its variation process from `⊥` (`isRightContinuous_variationProcess`). On a
   conditionally complete `ι` and for complete `E`, `ΔVar(X)_t = ‖ΔX_t‖`
   (`jump_variationProcess`) and `Var(X) = Var(X)₋ + ‖ΔX‖`
   (`variationProcess_eq_leftLimProcess_add`). The jump of a path with a left limit at `t` is at
   most its total variation (`eNorm_jump_le_eVariationOn`).
5. *Basic API of the classes.* Integrable variation implies finite variation and locally integrable
   variation. Constant processes, processes constant in time, the zero process and real processes
   with right-continuous monotone paths have finite variation (`hasFiniteVariation_const`,
   `hasFiniteVariation_const_fun`, `hasFiniteVariation_of_monotone`), and processes constant in time
   have locally integrable variation (`hasLocallyIntegrableVariation_const_fun`,
   `hasLocallyIntegrableVariation_zero`). On a locally finite order with its order topology (for
   example `ℕ`), every path is càdlàg and every process with values in a pseudometric space has
   finite variation (`isCadlag_of_locallyFiniteOrder`, `hasFiniteVariation_of_locallyFiniteOrder`).
   Finite distances are needed: a path on `ℕ` that alternates between two points at distance `∞` has
   infinite variation on `[0, 1]`. A process with
   finite variation on a conditionally complete `ι`, with complete values, is càdlàg
   (`HasFiniteVariation.isCadlag`). `𝒱` is closed under `+`, `−`, negation, real scalars,
   subtracting the initial value and continuous linear maps (`HasFiniteVariation.add`, `.neg`,
   `.sub`, `.smul`, `.sub_bot`, `.continuousLinearMap_comp`); so are the processes with integrable
   variation (`HasIntegrableVariation.add`, `.neg`, `.sub`, `.const_smul`,
   `.continuousLinearMap_comp`, for sums with strongly measurable values) and with locally
   integrable variation (`HasLocallyIntegrableVariation.add`, `.neg`, `.sub`, `.const_smul`,
   `.continuousLinearMap_comp`, for sums with an adapted right-continuous summand).
6. *Stopping.* A path of `1_{τ > ⊥} X^τ` is `0`, the path of `X`, or the path of `X` stopped at a
   time (`stopIndicator_path_cases`), and its variation is at most that of `X`
   (`eVariationOn_stopIndicator_le`). The classes of processes with finite variation, with
   integrable variation, with locally integrable variation, and `𝒱`, are stable in the sense of
   `ProbabilityTheory.IsStable` (`isStable_hasFiniteVariation`, `isStable_hasIntegrableVariation`,
   `isStable_hasLocallyIntegrableVariation`, `isStable_stronglyAdapted_hasFiniteVariation`,
   `HasIntegrableVariation.stopIndicator`). Stopping commutes with the variation process and with
   the positive and negative variations (`variationProcess_stopIndicator`,
   `posVariationProcess_stopIndicator`, `negVariationProcess_stopIndicator`).
7. *Variation processes of the classes.* For `X` of finite variation, `Var(X)` has finite variation
   and monotone paths, and it is adapted if `X` is (Métivier 23.2)
   (`HasFiniteVariation.hasFiniteVariation_variationProcess`, `.monotone_variationProcess`,
   `.stronglyAdapted_variationProcess`). An increasing right-continuous process vanishing at `⊥` and
   bounded by `Var(A)` for some `A ∈ 𝒜` is in `𝒜`; in particular `Var(A) ∈ 𝒜` for `A ∈ 𝒜` and
   `Var(A) ∈ 𝒜_loc` for `A ∈ 𝒜_loc`
   (`HasIntegrableVariation.hasIntegrableVariation_of_le_variationProcess`,
   `.hasIntegrableVariation_variationProcess`,
   `HasLocallyIntegrableVariation.hasLocallyIntegrableVariation_variationProcess`). For complete
   `E`, the variation of `d(X · ω)` up to `t` is the restriction to `Iic t` of the Stieltjes measure
   of the path of `Var(X)` (`HasFiniteVariation.variation_stieltjesMeasureIic_eq`, and its total
   mass `HasFiniteVariation.variation_stieltjesMeasureIic_univ`), and `‖dX(ω)(s)‖ ≤ dVar(X)(ω)(s)`
   for every measurable `s` (`HasFiniteVariation.eNorm_stieltjesMeasureIic_le`).
8. *Positive and negative variations.* `A⁺ − A⁻ = A − A_⊥`, `A⁺ + A⁻ = Var(A)`, both vanish at `⊥`;
   for paths of locally bounded variation both are monotone, nonnegative and bounded by `Var(A)`;
   for monotone `A`, `A⁺ = A − A_⊥` and `A⁻ = 0`; for `A` of finite variation both are
   right-continuous, and adapted if `A` is (`posVariationProcess_sub_negVariationProcess`,
   `posVariationProcess_add_negVariationProcess`, `monotone_posVariationProcess`, ...,
   `HasFiniteVariation.stronglyAdapted_posVariationProcess`).
9. *Integrable suprema.* On an index of the conventions, with `P` finite and the usual conditions:
   a progressive `A ∈ 𝒜` vanishing at `⊥` has integrable supremum
   (`HasIntegrableVariation.hasIntegrableSup`); an adapted right-continuous `A ∈ 𝒜_loc` vanishing at
   `⊥` has locally integrable supremum (`HasLocallyIntegrableVariation.hasLocallyIntegrableSup`),
   and so do `A⁺` and `A⁻` for `A ∈ 𝒜_loc`
   (`HasLocallyIntegrableVariation.hasLocallyIntegrableSup_posVariationProcess`, `..._neg...`); an
   adapted increasing right-continuous `B` with `0 ≤ B ≤ Var(A)`, `A ∈ 𝒜`, has integrable supremum
   (`HasIntegrableVariation.hasIntegrableSup_of_le_variationProcess`). Conversely, an adapted
   process of finite variation with locally integrable supremum is in `𝒜_loc`
   (`HasLocallyIntegrableSup.hasLocallyIntegrableVariation`, and the increasing case
   `HasLocallyIntegrableSup.hasLocallyIntegrableVariation_of_monotone`). Since an adapted càdlàg
   process with almost surely bounded jumps has locally integrable supremum (§2.7 target 8), an
   adapted process of finite variation with almost surely bounded jumps is in `𝒜_loc`
   (`HasFiniteVariation.hasLocallyIntegrableVariation_of_jump_le`).
10. *Increasing processes are local submartingales.* An adapted right-continuous increasing process
    with locally integrable supremum is a local submartingale (`isLocalSubmartingale_of_monotone`,
    `P` finite); hence a process of `𝒜⁺_loc` is a càdlàg local submartingale
    (`HasLocallyIntegrableVariation.isLocalSubmartingale`), and so are `A⁺` and `A⁻` for `A ∈ 𝒜_loc`
    (`HasLocallyIntegrableVariation.isLocalSubmartingale_posVariationProcess`, `..._neg...`).
11. *Predictable processes of finite variation.* On an index of the conventions: the variation
    process of a predictable process of finite variation with complete values is predictable
    (`HasFiniteVariation.isStronglyPredictable_variationProcess`), and so are `A⁺` and `A⁻` for real
    `A` (`HasFiniteVariation.isStronglyPredictable_posVariationProcess`, `..._neg...`). For a
    predictable real process `V` with increasing right-continuous paths and the usual conditions,
    the superlevel sets `{t | c ≤ V_t}` are closed and the début of `{(t, ω) | c ≤ V_t(ω)}` is a
    predictable time (`isClosed_setOf_le_of_monotone`, `debut_setOf_le_le_iff`,
    `lt_debut_setOf_le_iff`, `isPredictableTime_debut_setOf_le`).
12. *A predictable process of finite variation has locally integrable variation* (Jacod–Shiryaev
    I.3.10; `IsStronglyPredictable.hasLocallyIntegrableVariation`). On an index of the conventions,
    with `P` finite and the usual conditions, a predictable process of finite variation with values
    in a Banach space is in `𝒜_loc`.
13. *Restating Tau Ceti's variation results at the general index.* On an index of the conventions,
    with no condition on the filtration, for a strongly adapted `X` with values in a pseudometric
    space: the extended variation on `[⊥, t]` of right-continuous paths is `𝓕_t`-measurable, with no
    finiteness assumption, and the variation process is adapted (target 2). Call a path *without
    jumps* if it is càdlàg and its left limit (§0.2) equals its value at every time; for values in a
    normed space this is `ΔX = 0`, and on `ℝ≥0` it is continuity. For `X` of finite variation with
    paths without jumps, `Var(X)` has paths without jumps and is predictable. For real such `X`,
    `X⁺` and `X⁻` are predictable, increasing, without jumps, vanish at `⊥`, `X − X_⊥ = X⁺ − X⁻` and
    `X⁺ + X⁻ = Var(X)`, and their paths are `StieltjesFunction ι`s. These statements replace
    `MeasureTheory.StronglyAdapted.eVariationOn_Icc`,
    `MeasureTheory.StronglyAdapted.variationOnFromTo`,
    `MeasureTheory.StronglyAdapted.isStronglyPredictable_variationOnFromTo` and
    `MeasureTheory.StronglyAdapted.exists_stieltjesFunction_sub_stieltjesFunction`, stated for
    continuous paths on `ℝ≥0`.
14. *Restating Tau Ceti's vanishing theorem for martingales of finite variation.* On an index of the
    conventions, with `P` finite and no condition on the filtration: let `M` be a real martingale,
    `S ≤ T` two times and `C` a constant, and suppose that almost surely the path of `M` is càdlàg
    on `[S, T]`, has no jump in `]S, T]`, has bounded variation on `[S, T]`, and
    `|M_T − M_S| ≤ C`. Then `M_T = M_S` almost surely. If the paths of `M` are almost surely
    without jumps and of bounded variation on every `[⊥, t]`, and `|M_t − M_⊥|` is almost surely
    bounded by a constant depending on `t`, then `M` is indistinguishable from `M_⊥`. These replace
    `MeasureTheory.Martingale.ae_eq_of_boundedVariationOn_of_bound` and
    `MeasureTheory.Martingale.indist_initial_of_boundedVariationOn_of_bound`, stated for continuous
    paths on `ℝ≥0`.

**Route.** *Target 1 (the variation over a dense set).* For right-continuous `f`, a monotone tuple
in `s` is approximated from the right by tuples in `t`: a point of `s` that is not isolated on the
right in `s` is a limit from the right of points of `t`, and a right-isolated point is in `t`; the
continuity of `edist` passes the sums to the limit. In a second-countable `ι` the right-isolated
points of `s` are countable, so a countable dense `t` exists (target 2). *Target 2.* Over a
countable set the variation is a countable supremum of finite sums of measurable distances; for the
other regularities, replace `s` by a countable dense set as in target 1, which uses only the values
`X_i`, `i ∈ s`, so that the variation on `[a, t]` is `𝓕_t`-measurable. *Target 4.* Fix `x` and
`T > x` (if there is none, right continuity is trivial); the path stopped at `T` has bounded
variation on `ι` and the same variation process on `Iic T`, and Mathlib's right continuity of
`variationOnFromTo` at points of right continuity of a function of bounded variation concludes. The
jump formula compares `V_t − V_s` with `‖X_t − X_s‖` for `s` close to `t` from the left (through the
predecessor of `t` when `t` covers one), using the additivity of the variation. *Target 7.*
Adaptedness is target 2 with right-continuous paths; the variation measure is identified on the
intervals `]a, b]` through §4.1 target 3 and target 3, then by uniqueness of finite measures from
intervals. *Target 9.* An integrable-variation process vanishing at `⊥` has `‖A_s‖ ≤ eVariationOn`;
for the converse, stop the variation process when it first reaches `r ≥ 0` (`leastGE`, §2.5): the
stopped variation is at most `r + 2 sup_{s ≤ t} ‖Y_s‖`
(`eNorm_stopIndicator_leastGE_variationProcess_le`), which is integrable after localizing the
supremum (`HasIntegrableSup.locally_hasIntegrableSup_variationProcess`); a diagonal localization
gives `𝒜_loc`; with bounded jumps, §2.7 target 8 gives the locally integrable supremum.
*Target 11.* `Var(X)` is the sum of its left-limit process, which is predictable (§1.2), and of
`‖ΔX‖`, predictable because the jump process of a predictable càdlàg process is predictable
(§1.11). The début `D` of the predictable closed-section set `{c ≤ V}` is a stopping time by the
début theorem (§1.7), its graph is `{c ≤ V} ∖ ]]D, ∞[[`, a predictable set, and a stopping time
with predictable graph is predictable (§1.3). *Target 12.* Let
`V = Var(A)`, predictable by target 11, and `T_n` the début of `{n + 1 ≤ V}`, a predictable time
with `V < n + 1` on `[[⊥, T_n[[` and `T_n → ∞`. Take announcing sequences `σ_{n,m}` of `T_n` (§1.9);
choose `m(n)` with `P(σ_{n,m(n)} < s_i < T_n for some i ≤ n) ≤ 2^{−n}`, `(s_i)` a cofinal sequence
of times; by Borel–Cantelli, `ρ_n = σ_{n,m(n)}` (set to `∞` where it exceeds every time) is a
pre-localizing sequence, and `A` stopped at `ρ_n` has variation at most `n + 1`; a stable property
along a pre-localizing sequence holds locally (§0.4 target 2). *Target 13.* For a path without
jumps, `Var(X)_t − Var(X)_s` is the variation on `[s, t]`, which tends to `0` as `s` increases to
`t` (Mathlib's continuity of `variationOnFromTo` at points of continuity, and
`Var(X)_t − Var(X)_p = d(X_p, X_t) = 0` when `t` covers `p`); so `Var(X)` is adapted, càdlàg without
jumps, hence equal to its left-limit process, which is predictable for an adapted process (§1.2),
with no condition on the filtration. The same holds for `X⁺`, `X⁻`, whose paths are increasing and
right-continuous, hence `StieltjesFunction`s. *Target 14.* Tau Ceti's proof with deterministic
partitions adapted to the general index: take `π_k = (denseFinset ι k ∩ [S, T]) ∪ {S, T}` (§0.1),
finite, increasing, whose union is dense in `[S, T]` and contains every point of `[S, T]` that
covers or is covered by another point of `ι`. For a càdlàg path without jumps in `]S, T]`, the
largest increment along `π_k` tends to `0` (by compactness of `[S, T]` and the existence of
one-sided limits equal to the values), so the sum of squared increments along `π_k` is at most the
largest increment times the variation, and tends to `0` almost surely. Since `|M_t − M_S| ≤ C` for
`t ∈ [S, T]` (conditional expectation of `M_T − M_S`), the sums of squared increments have
expectation `E(M_T − M_S)²` (orthogonality of martingale increments) and are bounded in `L²` (Tau
Ceti's fourth-moment bound), hence uniformly integrable, and `E(M_T − M_S)² = 0`. The second
statement follows at the times of the countable set `denseSet ι` (§0.1), which contains the points
isolated from the right, and right continuity of the paths concludes.

*Needs:* §0.1, §0.2, §0.3, §0.4, §1.1, §1.2, §1.3, §1.7, §1.9, §1.11, §2.5, §2.6, §2.7, §4.1;
Mathlib `variationOnFromTo`, `BoundedVariationOn.continuousWithinAt_variationOnFromTo_Ici`,
`ProbabilityTheory.Locally`, `ProbabilityTheory.IsStable`, `MeasureTheory.IsStronglyPredictable`,
`StieltjesFunction`; Tau Ceti `TauCeti.Probability.Martingale.QuadraticSums`,
`TauCeti.Analysis.QuadraticSums.BoundedVariation`.

**Checks.**

- On `ℕ`, every process has finite variation, `Var(X)_n = ∑_{0 < k ≤ n} ‖X_k − X_{k−1}‖`, and a
  predictable process is in `𝒜_loc`: `ρ_n = inf {k | V_{k+1} > n}` is a stopping time because
  `V_{k+1}` is `𝓕_k`-measurable, and the variation stopped at `ρ_n` is at most `n`.
- The deterministic process `A_t = t` on `ℝ≥0` is in `𝒜_loc` and not in `𝒜`: integrable variation
  bounds the expected total variation over all of `ι`, not on each `[⊥, t]`.
- An adapted process of finite variation need not be in `𝒜_loc`. On `ℕ`, with `𝓕_0` trivial,
  `𝓕_n = σ(ξ)` for `n ≥ 1` and `E|ξ| = ∞`, `A_n = ξ 1_{n ≥ 1}` is adapted and of finite variation
  but not in `𝒜_loc` (a stopping time `τ` has `{τ ≥ 1}` trivial); it is not predictable, since
  `A_1 = ξ` is not `𝓕_0`-measurable. This tells target 12 apart from the false statement for
  adapted processes.
- For `A` real, increasing and right-continuous: `Var(A) = A − A_⊥`, `A⁺ = A − A_⊥`, `A⁻ = 0`.

### 4.3 The Stieltjes integral process

The pathwise integral `t ↦ ∫_{]⊥, t]} B(V_s(ω), dA_s(ω))` of a process `V` against a process `A` of
finite variation is a process of finite variation; this section proves that it is adapted for
progressive integrands, predictable for predictable integrands and integrators, stable under
stopping, associative, and that it preserves integrable variation. It is the integral that the
stochastic integral of SemimartingaleIntegration extends; its agreement with the elementary integral
of simple processes is part of SemimartingaleIntegration §1.1. The integrability assumption is the
pathwise one, so no moment condition enters. As in §4.1, `ι` is a linear order with `⊥`, with a
second-countable order topology with compact closed bounded intervals and its Borel σ-algebra; `E`,
`G` are normed spaces and `F` a Banach space.

**Definitions.**

- *Stieltjes integrability* (`StieltjesIntegrable V A`). For `V : ι → Ω → E` and `A : ι → Ω → F`:
  for every `ω` and every `t`, the path `V · ω` is integrable against
  `stieltjesMeasureIic (A · ω) t` (§4.1), that is against its variation.
- *Stieltjes integral process* (`stieltjesIntegralProcess B V A`). The process
  `(t, ω) ↦ stieltjesIntegral B (V · ω) (A · ω) t = ∫_{]⊥, t]} B(V_s(ω), dA_s(ω))`.

**Targets.** In targets 2–9, `A` has finite variation and `V` is Stieltjes integrable against `A`.

1. *Linearity.* Stieltjes integrability is closed under `+`, negation and real scalars, and the
   integral process is linear in `V`, in `A` (for `A, A'` of finite variation, both integrable) and
   in `B` (`stieltjesIntegralProcess_add_left`, `_neg_left`, `_smul_left`, `_add_right`,
   `_neg_right`, `_smul_right`, `_add_cbm`). Adding to `A` a process constant in time changes
   neither the integrability nor the integral (`stieltjesIntegralProcess_add_const`,
   `stieltjesIntegrable_add_const_iff`), and every process is integrable against a process constant
   in time (`stieltjesIntegrable_const`). The integral process vanishes at `⊥`.
2. *Paths.* The integral process has finite variation and càdlàg paths
   (`hasFiniteVariation_stieltjesIntegralProcess`, `isCadlag_stieltjesIntegralProcess`), with
   variation on `[a, b]` at most `‖B‖ ∫_{]a, b]} ‖V‖ d|dA|`
   (`eVariationOn_stieltjesIntegralProcess_Icc_le`); on a conditionally complete `ι` with `G`
   complete, its jumps are `B(V_t, ΔA_t)` (`jump_stieltjesIntegralProcess`), so it has no jumps if
   `A` has none.
3. *Parametric integrals against random vector measures.* Let `μ : Ω → VectorMeasure X F` be a
   family of vector measures of finite variation such that `ω ↦ μ_ω(s)` is strongly measurable for
   every measurable `s`. Then `ω ↦ μ_ω(C_ω)` is strongly measurable for every measurable
   `C ⊆ X × Ω`, `C_ω` the section (`stronglyMeasurable_vectorMeasure_preimage_prodMk_right`), the
   integral of a simple function is the corresponding finite sum
   (`VectorMeasure.integral_simpleFunc_eq_sum_of_subset`), and for a jointly strongly measurable
   `W : X × Ω → E` with `W(·, ω)` integrable against `μ_ω` for every `ω`,
   `ω ↦ ∫ B(W(x, ω), dμ_ω(x))` is strongly measurable, with no separability assumption on `E`
   (`StronglyMeasurable.integral_vectorMeasure_prod_left`).
4. *Measurability.* For `A` of finite variation with `A_u` `m`-strongly measurable for `u ≤ T`,
   `ω ↦ stieltjesMeasureIic (A · ω) T s` is `m`-strongly measurable for every measurable `s`
   (`HasFiniteVariation.stronglyMeasurable_stieltjesMeasureIic_apply`). The paths of a progressive
   process are almost everywhere strongly measurable for `|d(A · ω)|`
   (`MeasureTheory.IsStronglyProgressive.aestronglyMeasurable_stieltjesMeasureIic`). For `A` adapted
   and `V` progressive, the integral process is adapted, with no separability assumption on `E`
   (`stronglyAdapted_stieltjesIntegralProcess`), in particular for `V` predictable
   (`stronglyAdapted_stieltjesIntegralProcess_of_isStronglyPredictable`). On an index of the
   conventions, for `A` predictable of finite variation and `V` predictable, the integral process is
   predictable (`HasFiniteVariation.isStronglyPredictable_stieltjesIntegralProcess`).
5. *Integrability criteria.* A progressive process with paths bounded on every `Iic t` is
   integrable against every process of finite variation
   (`MeasureTheory.IsStronglyProgressive.stieltjesIntegrable`); a progressive `U` with
   `‖U‖ ≤ c ‖V‖` is integrable if `V` is (`StieltjesIntegrable.of_norm_le`); a process with
   strongly measurable paths bounded by `1` is integrable against every process
   (`stieltjesIntegrable_of_norm_le_one`).
6. *Stopping.* Integrability against `A` implies integrability against `1_{τ > ⊥} A^τ`
   (`StieltjesIntegrable.stopIndicator`); for every random time `τ`, stopping the integral process
   is stopping the integrator, `(∫ B(V, dA))^τ = ∫ B(V, dA^τ)`
   (`stoppedProcess_stieltjesIntegralProcess`), the same for `1_{τ > ⊥}(·)^τ`
   (`stopIndicator_stieltjesIntegralProcess`), and it is integrating `V 1_{[[⊥, τ]]}`,
   `(t, ω) ↦ V_t(ω) 1_{t ≤ τ(ω)}` (`stieltjesIntegralProcess_indicator_le`).
7. *Integrable variation.* For `V` with strongly measurable paths and `‖V‖ ≤ 1`, the total variation
   of a path of the integral is at most `‖B‖` times that of `A`, and so is its norm
   (`eVariationOn_stieltjesIntegralProcess_le`, `HasFiniteVariation.enorm_stieltjesIntegral_le`);
   hence the integral process has integrable variation if `A` has, and locally integrable variation
   if `A` has (`HasIntegrableVariation.hasIntegrableVariation_stieltjesIntegralProcess`,
   `HasLocallyIntegrableVariation.hasLocallyIntegrableVariation_stieltjesIntegralProcess`).
8. *Dominated convergence*, for each `ω`, uniformly on `Iic T`
   (`tendstoUniformlyOn_stieltjesIntegralProcess_of_dominated_convergence`).
9. *Associativity* (`stieltjesIntegralProcess_assoc`). With `B₁, …, B₄` as in §4.1 target 12, if
   `W` is almost everywhere strongly measurable for every `|d(A · ω)|` up to `t` and `‖W‖ ‖V‖` is
   integrable against `|d(A · ω)|` up to every `t`, then `W` is integrable against `∫ B₂(V, dA)`
   (`StieltjesIntegrable.stieltjesIntegralProcess`) and
   `∫ B₁(W, d(∫ B₂(V, dA))) = ∫ B₄(B₃(W, V), dA)`.
10. *Increasing integrators.* For `R` with increasing right-continuous paths and a measurable `h`
    with `0 ≤ h ≤ c`, the integral `∫_{]⊥, t]} h dR` is nonnegative and its `ENNReal.ofReal` is the
    lower integral of `h` against the Stieltjes measure of `R` over `]⊥, t]`
    (`ofReal_stieltjesIntegralProcess_eq_setLIntegral`,
    `stieltjesIntegralProcess_lsmul_flip_nonneg`). The Stieltjes measure of a path of
    `1_{τ > ⊥} A^τ` is the restriction of that of `A` to `{t | t ≤ τ(ω)}`, for `A` with increasing
    right-continuous paths (`stieltjesMeasureOfMono_stopIndicator`).
11. *Restating Tau Ceti's predictable Stieltjes integrals at the general index.* On an index of the
    conventions, with no condition on the filtration, let `f : Ω → StieltjesFunction ι` with
    `t ↦ f(ω)(t)` adapted, `μ_ω` the Stieltjes measure of `f(ω)` (§0.3), `a` a time and `H` strongly
    progressive with values in a normed space. If every `f(ω)` has no jump in `]a, ∞[` and `H(·, ω)`
    is integrable against `μ_ω` on every `]a, T]`, then `t ↦ ∫_{]a, t]} H_u(ω) dμ_ω(u)` is
    predictable; if these hold almost surely, this process is indistinguishable from a predictable
    process whose paths almost surely have no jumps. These replace
    `MeasureTheory.IsStronglyProgressive.isStronglyPredictable_setIntegral_stieltjesFunction` and
    `MeasureTheory.IsStronglyProgressive.exists_isStronglyPredictable_indist_setIntegral_stieltjesFunction`
    (time `ℝ≥0`, continuous `f(ω)`); the adaptedness and progressivity statements of the Tau Ceti
    modules `TauCeti.Probability.Process.Stieltjes.*` are restated in §0.3.

**Route.** *Target 4 (adaptedness).* Fix `t`. By the first part of target 4 with `m = 𝓕_t`, the
random vector measures `d(A · ω)` up to `t` are `𝓕_t`-measurable set by set; the integrand
`(u, ω) ↦ V_{min u t}(ω)` is measurable for `B(ι) ⊗ 𝓕_t` by progressivity and equals `V` on
`]⊥, t]`, which carries `|d(A · ω)|`; target 3 concludes. The first part of target 4 is a
π-λ argument from the intervals `]l, u]`, whose masses `A_{min u T} − A_{min l T}` are
`m`-measurable, closed under complements (through the total mass `A_T − A_⊥`) and disjoint countable
unions (countable additivity). Target 3: approximate `W` by simple functions (it has separable
range, being strongly measurable), whose integrals are finite sums of `B(y, μ_ω(s))`, and pass to
the limit by dominated convergence path by path. *Predictability.* For predictable `A` and `V`, the
integral is the sum of its left-limit process (predictable for an adapted càdlàg process) and of its
jump process `B(V_t, ΔA_t)`, predictable since the jump process of `A` is (§1.11). *Stopping.* The
path of `1_{τ > ⊥} A^τ` is `0`, the path of `A`, or the path of `A` stopped at `τ(ω)`, and §4.1
target 11 applies. *Target 7.* §4.1 target 10 with `‖V‖ ≤ 1`, then §4.2 target 6 for the
localization. *Target 11.* The integral is strongly progressive (§0.3, the restatement of
`IsStronglyProgressive.setIntegral_stieltjesFunction`); with no jump of `f(ω)` in `]a, ∞[` and local
integrability it is càdlàg without jumps (the jump formula of §4.1 target 10), and an adapted
process with paths without jumps is predictable (§1.2); the almost-sure version is the predictable
indistinguishable version, on the given filtration, of an adapted process whose paths almost surely
have no jumps (§1.2).

*Needs:* §0.2, §0.3, §1.1, §1.2, §1.11, §4.1, §4.2; Mathlib `MeasureTheory.StronglyMeasurable`,
`MeasureTheory.SimpleFunc`, `MeasureTheory.IsStronglyProgressive`,
`MeasureTheory.IsStronglyPredictable`, `MeasureTheory.stoppedProcess`.

**Checks.**

- On `ℕ`, the integral process is the discrete transform `∑_{0 < k ≤ n} B(V_k, A_k − A_{k−1})`,
  adapted as soon as `V` is adapted, and its jump at `n` is `B(V_n, A_n − A_{n−1})`.
- For `V = 1_{[[⊥, τ]]}` and real `A`, `∫ V dA = A^τ − A_⊥` on `{τ > ⊥}`: stopping and integrating
  the indicator of the stochastic interval agree (target 6).
- For real `A` and `V`, associativity with `L(x, y) = x y` gives
  `∫ W d(∫ V dA) = ∫ W V dA`, the classical associativity of Lebesgue–Stieltjes integrals.

### 4.4 Optional and predictable projections

The optional and the predictable projections are two cases of one construction. A *projection
setting* consists of a class of random times, a σ-algebra on `ι × Ω`, and for each time `τ` of the
class a σ-algebra of the events known at `τ`; a projection of `X` is a process measurable for the
σ-algebra on `ι × Ω` whose value at each time `τ` of the class (on `{τ < ∞}`) is the conditional
expectation of `X_τ 1_{τ < ∞}` given the events known at `τ`. Linearity, uniqueness, monotonicity,
the pull-out property and existence are proved once for every *admissible* setting, and the two
settings of the stopping times with `𝓕_τ` and the optional σ-algebra, and of the predictable times
with `𝓕_{τ−}` and the predictable σ-algebra, are admissible. The definition makes sense for
processes with values in a Banach space; existence is proved for bounded measurable real processes.
This section also contains the martingale input of the predictable projection: the left limit of a
càdlàg martingale at a predictable time `τ ≤ t` is `E[M_t | 𝓕_{τ−}]` (Métivier 13.6).

**Definitions.**

- *Projection setting* (`ProjectionSetting ι Ω`, a structure). Fields: `times`, a set of random
  times `Ω → WithTop ι`; `measurableSpace`, a σ-algebra on `ι × Ω`; `past τ hτ`, a σ-algebra on `Ω`
  for each `τ ∈ times`.
- *Projection* (`IsProjection S P X Y`, a structure). For `X, Y : ι → Ω → E`, `E` a normed space:
  `Y` is strongly measurable for `S.measurableSpace`, and for every `τ ∈ S.times`,
  `Y_τ 1_{τ < ∞} = E[X_τ 1_{τ < ∞} | S.past τ]` `P`-almost surely.
- *Admissible setting* (`ProjectionSetting.IsAdmissible S`, a structure), for `ι` conditionally
  complete with `⊥` and its order topology: the section theorem applies to `S.times`
  (`IsSectionClass`, §1.8); `S.measurableSpace` is contained in the
  σ-algebra generated by the stochastic intervals `[[σ, τ[[`, `σ, τ ∈ S.times`; each `S.past τ` is a
  sub-σ-algebra of `mΩ`; for every `B` measurable for `S.measurableSpace`, the projection on `Ω` of
  `[[τ]] ∩ B` is `S.past τ`-measurable; the restriction of `τ ∈ S.times` to a set of `S.past τ`
  (equal to `τ` there and to `∞` elsewhere) is in `S.times`.
- *Optional setting and optional projection* (`ProjectionSetting.optional 𝓕`,
  `IsOptionalProjection 𝓕 P X Y`): the stopping times, the optional σ-algebra
  (§1.4) and the σ-algebras `𝓕_τ`.
- *Predictable setting and predictable projection* (`ProjectionSetting.predictable 𝓕`,
  `IsPredictableProjection 𝓕 P X Y`): the predictable times, the predictable σ-algebra and the
  σ-algebras `𝓕_{τ−}` (§1.3). We write `ᵒX` and `ᵖX`.

**Targets.**

1. *Linearity, for every setting.* `0` is a projection of `0`; projections are additive (for `X`,
   `X'` integrable at the times of `S`), commute with real scalars, negation and subtraction
   (`isProjection_zero`, `IsProjection.add`, `.const_smul`, `.neg`, `.sub`); a projection of `X` is
   a projection of every process indistinguishable from `X` (`IsProjection.congr_left`), and a
   process measurable for `S.measurableSpace` indistinguishable from a projection is a projection
   (`IsProjection.congr_right`).
2. *Admissible settings.* For admissible `S`: the value at `τ ∈ S.times` of an
   `S.measurableSpace`-measurable process is `S.past τ`-measurable on `{τ < ∞}`
   (`ProjectionSetting.IsAdmissible.stronglyMeasurable_indicator_stoppedValue`); pull-out:
   for a bounded real `S.measurableSpace`-measurable `Z`, `Z Y` is a projection of `Z X`
   (`IsProjection.mul_left`). For `P` finite: an `S.measurableSpace`-measurable process integrable
   at the times of `S` is its own projection (`ProjectionSetting.IsAdmissible.isProjection_self`);
   for `X`, `Y` integrable at the times of `S`, `Y` is a projection of `X` if and only if `Y` is
   `S.measurableSpace`-measurable and `E[Y_τ 1_{τ < ∞}] = E[X_τ 1_{τ < ∞}]` for every `τ ∈ S.times`
   (`ProjectionSetting.IsAdmissible.isProjection_iff_integral_eq`).
3. *Uniqueness and monotonicity* (`ι` Borel and Polish, `P` finite). Two projections of the same
   process are indistinguishable (`IsProjection.indistinguishable`); for real `X ≤ X'` integrable at
   the times of `S`, the projections satisfy `Y ≤ Y'` up to evanescence (`IsProjection.ae_le`).
4. *Monotone limits* (`ι` second countable and Borel, `P` finite). The value at a measurable random
   time of a bounded measurable process is integrable on `{τ < ∞}`
   (`integrable_indicator_stoppedValue_of_bdd`). If `X_n` are uniformly bounded measurable real
   processes increasing to `X`, and `Y_n` are projections of `X_n`, then `limUnder (Y_n)` is a
   projection of `X` (`ProjectionSetting.IsAdmissible.isProjection_limUnder_of_monotone`).
5. *Existence from rectangles.* The product σ-algebra of `ι × Ω` is generated by the rectangles
   `[a, b] × F` (`prod_eq_generateFrom_Icc_prod`). For admissible `S`, if the indicators of the
   rectangles `[a, b] × F` have projections, then the indicator of every measurable set, every
   bounded measurable `[0, ∞]`-valued process, and every bounded measurable real process has a
   projection (`ProjectionSetting.IsAdmissible.exists_isProjection_indicator`,
   `.exists_isProjection_toReal`, `.exists_isProjection`).
6. *The two settings are admissible* (`ι` conditionally complete with `⊥`, second-countable order
   topology): `ProjectionSetting.isAdmissible_optional`,
   `ProjectionSetting.isAdmissible_predictable`. Hence an optional projection is optional, a
   predictable projection is predictable (`IsOptionalProjection.isStronglyOptional`,
   `IsPredictableProjection.isStronglyPredictable`), an optional (predictable) process integrable at
   stopping (predictable) times is its own projection, the characterization by expectations is
   Métivier's definition 14.2 of the predictable projection (`isOptionalProjection_iff_integral_eq`,
   `isPredictableProjection_iff_integral_eq`), and targets 2–3 specialize
   (`IsPredictableProjection.indistinguishable`, `.ae_le`, `.mul_left`, and the optional versions).
7. *Left limit of a martingale at a predictable time* (Métivier 13.6;
   `MeasureTheory.Martingale.indicator_stoppedValue_leftLimProcess_ae_eq_condExp`). On an index of
   the conventions, with `P` finite and the usual conditions, for a càdlàg martingale `M` with
   values in a Banach space and a predictable time `τ` with `τ ≤ t` on `{τ < ∞}`:
   `M_{τ−} 1_{τ < ∞} = E[M_t 1_{τ < ∞} | 𝓕_{τ−}]`, the left limit taken with the convention of §0.2.
   In particular `M_{τ−} 1_{τ < ∞}` is integrable with the expectation of `M_t 1_{τ < ∞}`
   (`Martingale.integrable_and_integral_indicator_stoppedValue_leftLimProcess`).
8. *Projections of rectangles.* Under the same assumptions, for `F` measurable and `M` the càdlàg
   modification (§2.4) of the martingale `t ↦ E[1_F | 𝓕_t]`:
   `ᵒ(1_{[a, b] × F}) = 1_{[a, b]} M` and `ᵖ(1_{[a, b] × F}) = 1_{[a, b]} M₋`
   (`isOptionalProjection_indicator_Icc_prod`, `isPredictableProjection_indicator_Icc_prod`).
9. *Existence* (Métivier 14.2 and 14.4, He–Wang–Yan 5.1 and 5.2). On an index of the conventions,
   with `P` finite and the usual conditions, every bounded measurable real process has an optional
   projection and a predictable projection, unique up to indistinguishability
   (`exists_isOptionalProjection`, `exists_isPredictableProjection`).
10. *The predictable projection of a martingale is its left-limit process* (Métivier 14.5;
    `Martingale.isPredictableProjection_indicator_Iic`). Under the assumptions of target 7, for
    every `t`, `ᵖ(M 1_{[⊥, t]}) = M₋ 1_{[⊥, t]}`; when `ι` has a largest element, `ᵖM = M₋`.

**Route.** *Uniqueness and monotonicity.* If `Y`, `Y'` are projections of `X`, the set `{Y ≠ Y'}` is
`S.measurableSpace`-measurable; if it were not evanescent, the section theorem would give
`τ ∈ S.times` with `[[τ]] ⊆ {Y > Y'}` (or `<`) on a set of positive probability, and the restriction
of `τ` to the projection of that set is in `S.times`, where the expectations of `Y_τ` and `Y'_τ`
differ. *Characterization.* The conditional form follows from the expectations at the restrictions
of `τ` to the sets of `S.past τ`, which are in `S.times`. *Monotone limits.* At each `τ`, the values
of the `Y_n` are conditional expectations of increasing bounded random variables, hence converge
almost surely by conditional monotone convergence; dominated convergence passes the set integrals to
the limit. *Existence from rectangles.* Monotone class (π-λ) theorem on the rectangles `[a, b] × F`,
using targets 1 and 4 for complements and disjoint countable unions, then approximation of bounded
measurable functions by increasing simple functions. *Target 7.* Take an announcing sequence `σ_n`
of `τ` (§1.9) and `ρ_n = min σ_n t`; optional sampling at the bounded stopping times `ρ_n` (§2.1)
gives `M_{ρ_n} = E[M_t | 𝓕_{ρ_n}]`; Lévy's upward theorem (§2.2) for the filtration `(𝓕_{ρ_n})_n`
gives the convergence in probability to `E[M_t | ⋁_n 𝓕_{ρ_n}]`; along the paths, `M_{ρ_n} → M_{τ−}`
on `{τ < ∞}` (announcing property and left limits); and `𝓕_{τ−} ⊆ ⋁_n 𝓕_{ρ_n}` on `{τ < ∞}` with
`M_{τ−}` being `𝓕_{τ−}`-measurable concludes. *Target 8.* At a predictable time `τ` restricted to
`{τ ∈ [a, b]}` (a predictable time), target 7 with `t = b` gives
`M_{τ−} = E[M_b | 𝓕_{τ−}] = E[1_F | 𝓕_{τ−}]`; `1_{[a, b]} M₋` is predictable since `M` is adapted
càdlàg (§1.2). The optional case uses optional sampling and the optionality of adapted càdlàg
processes (§1.4). *Target 10* is target 7 at the restrictions of predictable times to `{τ ≤ t}`.

*Needs:* §0.2, §1.1, §1.2, §1.3, §1.4, §1.8, §1.9, §2.1, §2.2, §2.4; Mathlib
`MeasureTheory.condExp`, `MeasureTheory.stoppedValue`, `MeasureTheory.Filtration.predictable`,
`ProbabilityTheory.Indistinguishable`, `MeasurableSpace.induction_on_inter`.

**Checks.**

- On `ℕ`, for a bounded process `X`, `ᵒX_n = E[X_n | 𝓕_n]`, `ᵖX_n = E[X_n | 𝓕_{n−1}]` for `n ≥ 1`
  and `ᵖX_0 = E[X_0 | 𝓕_0]`; for a martingale `M` and `1 ≤ n ≤ t`,
  `ᵖ(M 1_{[0, t]})_n = M_{n−1}`, the left-limit process.
- For a càdlàg martingale with a jump, the two projections differ: `ᵒ(M 1_{[⊥, t]}) = M 1_{[⊥, t]}`
  while `ᵖ(M 1_{[⊥, t]}) = M₋ 1_{[⊥, t]}`; a definition of `ᵖ` through stopping times would return
  `M`.
- A deterministic bounded Borel function of time is its own optional and predictable projection.

### 4.5 Martingales at predictable times

A martingale does not jump in conditional mean at predictable times:
`E[ΔM_τ 1_{τ < ∞} | 𝓕_{τ−}] = 0`. This section proves it for bounded predictable times (from §4.4
target 7), for unbounded predictable times when the supremum of `‖M‖` is integrable, and for local
martingales when the jump is integrable, and deduces that a predictable càdlàg martingale has no
jumps (Métivier 13.7). It introduces the jump `ΔX_τ 1_{τ < ∞}` of a process at a random time and the
single-jump process `ξ 1_{[[S, ∞[[}`, and proves that a single jump at a stopping time with zero
conditional mean given `𝓕_{S−}` is a martingale. Values are in a Banach space.

**Definitions.**

- *Jump at a random time* (`jumpAt X τ`). For `X : ι → Ω → E` and `τ : Ω → WithTop ι`, the random
  variable `ΔX_τ 1_{τ < ∞}`: `Δ(X · ω)(τ(ω))` where `τ(ω) < ∞` and `0` where `τ(ω) = ∞`, with the
  jump of §0.2 (so it is `0` where `τ = ⊥`).
- *Single jump* (`singleJump S ξ`). For a random time `S` and `ξ : Ω → E`, the process
  `ξ 1_{[[S, ∞[[}`: `ξ(ω)` at times `t ≥ S(ω)` and `0` before.

**Targets.** From target 5 on, `ι` is an index of the conventions, `P` is finite and the
filtration satisfies the usual conditions.

1. *API of `jumpAt`.* `jumpAt X τ = 0` on `{τ = ∞}` and `= Δ(X · ω)(t)` where `τ(ω) = t`
   (`jumpAt_of_eq_top`, `jumpAt_of_eq_coe`); `ΔM_τ 1_{τ < ∞} = M_τ 1_{τ < ∞} − M_{τ−} 1_{τ < ∞}`
   (`indicator_stoppedValue_jump_eq_sub`). From the jumps of stopped processes (§1.1, target 7):
   `jumpAt (1_{τ > ⊥} X^τ) σ = 1_{⊥ < τ, σ ≤ τ} jumpAt X σ` (`jumpAt_stopIndicator`), where
   `{⊥ < τ, σ ≤ τ} ∈ 𝓕_{σ−}` for a stopping time `τ` (§1.3, target 1).
2. *Measurability and integrability of jumps.* Under the usual conditions, the jump process of an
   adapted càdlàg process is optional (`StronglyAdapted.isStronglyOptional_jump`), so its jump at a
   stopping time `S` is `𝓕_S`-measurable (`StronglyAdapted.stronglyMeasurable_jumpAt`);
   `‖jumpAt M S‖ ≤ 2 sup_t ‖M_t‖` for càdlàg `M` (`enorm_jumpAt_le`), so the jump at an arbitrary
   stopping time of an adapted càdlàg process with `E sup_t ‖M_t‖ < ∞`, the supremum over all
   times, is integrable (integrability of the suprema on bounded intervals does not suffice)
   (`StronglyAdapted.integrable_jumpAt`).
3. *API of `singleJump`.* Values, norm bound `‖ξ 1_{[[S, ∞[[}‖ ≤ ‖ξ‖`, additivity in `ξ`
   (`singleJump_apply`, `singleJump_of_le`, `singleJump_of_lt`, `singleJump_of_eq_top`,
   `norm_singleJump_le`, `singleJump_add`, `singleJump_sub`); on a conditionally complete `ι` with
   its order topology the paths are càdlàg with left limit `ξ 1_{S < t}` at `t`
   (`tendsto_singleJump_nhdsLT`, `isCadlag_singleJump`), jump `ξ 1_{S = t}` at `t ≠ ⊥`
   (`jump_singleJump`), finite variation (`hasFiniteVariation_singleJump`), and limit `ξ 1_{S < ∞}`
   at infinity (`tendsto_singleJump_atTop`). For a stopping time `S` and an `𝓕_S`-measurable `ξ`,
   `1_{S ≤ t} ξ` is `𝓕_t`-measurable and the process is adapted
   (`MeasureTheory.IsStoppingTime.stronglyMeasurable_indicator_le`, `stronglyAdapted_singleJump`).
4. *A single jump with zero conditional mean is a martingale* (`martingale_singleJump`). On an index
   with a second-countable order topology, `P` finite: for a stopping time `S` and an integrable
   `𝓕_S`-measurable `ξ` with `E[1_B ξ 1_{S < ∞}] = 0` for every `B ∈ 𝓕_{S−}`, `ξ 1_{[[S, ∞[[}` is a
   martingale.
5. *Bounded predictable times.* On an index of the conventions, `P` finite, usual conditions: for a
   càdlàg martingale `M` and a predictable time `τ` with `τ ≤ t` on `{τ < ∞}`,
   `E[ΔM_τ 1_{τ < ∞} | 𝓕_{τ−}] = 0` (
   `MeasureTheory.Martingale.condExp_indicator_stoppedValue_jump`); for a stopping time `τ ≤ t` on
   `{τ < ∞}`, `M_τ 1_{τ < ∞}` is integrable and has the same integral as `M_t 1_{τ < ∞}` on every
   set of `𝓕_τ` (`Martingale.setIntegral_indicator_stoppedValue_eq`).
6. *Unbounded predictable times.* For a càdlàg martingale `M` with `E sup_t ‖M_t‖ < ∞` and a
   predictable time `S`, `E[1_B ΔM_S 1_{S < ∞}] = 0` for every `B ∈ 𝓕_{S−}` and
   `E[ΔM_S 1_{S < ∞} | 𝓕_{S−}] = 0` (`Martingale.setIntegral_jumpAt_eq_zero`,
   `Martingale.condExp_jumpAt_eq_zero`).
7. *Local martingales.* For a local martingale `M`, a predictable time `S` and `B ∈ 𝓕_{S−}` on which
   `ΔM_S 1_{S < ∞}` is integrable, `E[1_B ΔM_S 1_{S < ∞}] = 0`; if `ΔM_S 1_{S < ∞}` is integrable,
   `E[ΔM_S 1_{S < ∞} | 𝓕_{S−}] = 0` (`IsLocalMartingale.setIntegral_jumpAt_eq_zero`,
   `IsLocalMartingale.condExp_jumpAt_eq_zero`).
8. *A predictable càdlàg martingale has no jumps* (Métivier 13.7;
   `Martingale.ae_forall_jump_eq_zero`): almost surely `ΔM_t = 0` for all `t`. On `ℕ`, a predictable
   martingale is almost surely constant (`Martingale.ae_forall_eq_of_isStronglyPredictable_nat`).

**Route.** *Target 5.* `M_τ 1_{τ < ∞}` is `𝓕_τ`-measurable with the integrals of `M_t 1_{τ < ∞}`
on the sets of `𝓕_τ` (optional sampling at `τ ≤ t`, §2.1), hence its conditional expectation given
`𝓕_{τ−} ⊆ 𝓕_τ` is that of `M_t 1_{τ < ∞}`, which is `M_{τ−} 1_{τ < ∞}` by §4.4 target 7.
*Target 6.* For a
cofinal increasing sequence of times `u_k`, the restriction of `S` to `{S ≤ u_k} ∈ 𝓕_{S−}` is a
predictable time bounded by `u_k`; target 5 gives `E[1_B 1_{S ≤ u_k} ΔM_S] = 0`, and dominated
convergence (the jump is dominated by `2 sup ‖M‖`) lets `k → ∞`. *Target 7.* Localize `M` by
stopping times `τ_n` along which it is a martingale with integrable supremum on bounded intervals
(§2.7 target 8), stop also at the times `u_n`, apply target 6 to the stopped martingales, whose
jump at `S` is `ΔM_S` on `G_n = {⊥ < u_n, S ≤ u_n} ∩ {⊥ < τ_n, S ≤ τ_n} ∈ 𝓕_{S−}` (target 1), and
pass to the limit by dominated convergence since `G_n` increases to `{⊥ < S < ∞}` almost surely and
the jump vanishes at `⊥`. *Target 8.* Exhaust the jumps of the predictable càdlàg `M` by the graphs
of countably many predictable times `T_n` (§1.11). For a nondecreasing sequence of times `c_k`
eventually above every time, the restriction of `T_n` to `{T_n ≤ c_k}` is a bounded predictable
time at which the jump of `M` is `𝓕_{T_n−}`-measurable (the jump process of a predictable càdlàg
process is predictable, §1.11) with zero conditional expectation (target 5), hence zero; but it is
nonzero on the graph of `T_n`, so `T_n = ∞` almost surely.

*Needs:* §0.2, §1.1, §1.2, §1.3, §1.4, §1.9, §1.11, §2.1, §2.5, §2.6, §2.7, §4.2, §4.4; Mathlib
`MeasureTheory.condExp`, `MeasureTheory.Martingale`, `MeasureTheory.integral_condExp`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- On `ℕ`, `𝓕_{n−} = 𝓕_{n−1}` and target 8 reads: if `M_n` is `𝓕_{n−1}`-measurable and
  `E[M_n | 𝓕_{n−1}] = M_{n−1}`, then `M_n = M_{n−1}`.
- At a stopping time that is not predictable the statement fails: for the compensated Poisson
  process `M_t = N_t − λt` on `ℝ≥0` and the first jump time `T` of `N`, `ΔM_T 1_{T < ∞} = 1`.
  Consistently, `M` is a càdlàg martingale with jumps, and it is not predictable.
- `jumpAt X ⊥ = 0` for the constant random time `⊥`: the convention `X_{⊥−} = X_⊥`.

### 4.6 Compensators

The compensator, or dual predictable projection, of a process `A` of finite variation is the
predictable process `Aᵖ` of finite variation and locally integrable variation, vanishing at `⊥`,
such that `A − Aᵖ` is a local martingale. This section defines it for every normed space by choice,
proves that it is unique up to indistinguishability for every Banach space (a predictable local
martingale of finite variation vanishing at `⊥` is evanescent, Jacod–Shiryaev I.3.16), that it is
the predictable part of the Doob–Meyer decomposition of a càdlàg real local submartingale (Métivier
15.4), that it exists for real processes of `𝒜_loc`, and that it is characterized by the equality of
Doléans measures on the predictable σ-algebra: `E ∫ H dA = E ∫ H dAᵖ` for every nonnegative
predictable `H` (Métivier 14.7, 15.2–15.3, He–Wang–Yan 5.20–5.21). For a counting process `N` (an
adapted process with right-continuous increasing paths in `ℕ` and jumps of size one, with
`E N_t < ∞`), this is the compensator of point-process theory: `N` belongs to `𝒜⁺_loc`, its
compensator exists and is characterized by `E ∫ H dN = E ∫ H dNᵖ`, and two predictable increasing
processes with the same Doléans measure on predictable sets are indistinguishable; these are the
dual predictable projections that the compensators of the roadmap PointProcessLikelihood §3.2
specialize. We use the convention `Aᵖ_⊥ = 0`, consistent with integrals over `]⊥, t]` and with
Doléans measures, which do not charge `{⊥} × Ω`; the value `A_⊥` is part of the local martingale
`A − Aᵖ` (He–Wang–Yan use `Aᵖ_0 = A_0`).

**Definitions.**

- *Compensator of `A`* (`IsPredictableCompensator A C 𝓕 P`, a structure). For
  `A, C : ι → Ω → F`, `F` a normed space, `ι` conditionally complete with `⊥` and its order
  topology: `C` is predictable, has finite variation and locally integrable variation, `C_⊥ = 0`
  (for every `ω`), and `A − C` is a local martingale (§2.6). The name `IsCompensator` is
  PointProcessLikelihood's, for the compensators of marked point processes, which are random
  measures rather than processes.
- *The compensator* (`compensator A 𝓕 P`). A process chosen among the `C` with
  `IsPredictableCompensator A C 𝓕 P` if there is one, and `0` otherwise.

**Targets.** From target 3 on, `ι` is an index of the conventions and `P` is finite. Targets 5, 6, 9
and 10 and the converse in target 8 also assume the usual conditions; targets 7 and 8 otherwise
assume the filtration right-continuous.

1. *Basic API.* If `A` has a compensator, `compensator A 𝓕 P` is one
   (`isPredictableCompensator_compensator_of_exists`, `IsPredictableCompensator.isPredictableCompensator_compensator`). In all cases
   `compensator A 𝓕 P` is predictable, adapted, of finite variation and locally integrable
   variation, vanishes at `⊥`, and is càdlàg for complete `F` (`isStronglyPredictable_compensator`,
   `stronglyAdapted_compensator`, `hasFiniteVariation_compensator`,
   `hasLocallyIntegrableVariation_compensator`, `compensator_bot`, `isCadlag_compensator`). A local
   martingale has the compensator `0` (`IsLocalMartingale.isPredictableCompensator_zero`).
2. *Algebra of compensators* (complete `F`). If `C` compensates `A`, then `cC` compensates `cA`,
   `−C` compensates `−A`, and `L ∘ C` compensates `L ∘ A` for `L : F →L[ℝ] G`
   (`IsPredictableCompensator.const_smul`, `.neg`, `.continuousLinearMap_comp`).
3. *Sums.* Compensators of `A` and `B` add up to a compensator of `A + B`, and similarly for
   differences (`IsPredictableCompensator.add`, `IsPredictableCompensator.sub`); a predictable process `A` of finite
   variation and locally integrable variation has the compensator `A − A_⊥`
   (`IsStronglyPredictable.isPredictableCompensator_sub_bot`); a compensator with monotone paths has locally
   integrable supremum (`IsPredictableCompensator.hasLocallyIntegrableSup_of_monotone`); the sum of a local
   submartingale and a local martingale is a local submartingale
   (`IsLocalSubmartingale.add_isLocalMartingale`).
4. *Uniqueness* (Jacod–Shiryaev I.3.16; complete `F`). A predictable local martingale of finite
   variation and locally integrable variation, almost surely `0` at `⊥`, is evanescent
   (`IsLocalMartingale.ae_eq_zero_of_isStronglyPredictable`). Hence two compensators of `A` are
   indistinguishable (`IsPredictableCompensator.ae_eq`), every compensator is indistinguishable from
   `compensator A 𝓕 P` (`IsPredictableCompensator.compensator_ae_eq`), the compensator of a local martingale is
   indistinguishable from `0` (`IsLocalMartingale.compensator_eq_zero`), a predictable `C` of finite
   variation and locally integrable variation, almost surely `0` at `⊥`, with `A − C` a local
   martingale is indistinguishable from `compensator A 𝓕 P`
   (`IsLocalMartingale.compensator_eq_of_isStronglyPredictable`), and the compensator of a
   predictable process of finite variation and locally integrable variation is `A − A_⊥`
   (`HasLocallyIntegrableVariation.compensator_eq_sub_bot_of_isStronglyPredictable`).
5. *Local submartingales* (Métivier 15.4). The predictable part of the Doob–Meyer decomposition of a
   càdlàg real local submartingale (§3.4) is a compensator
   (`IsLocalSubmartingale.isPredictableCompensator_predictablePart`); so the compensator of such a process
   exists, `A − compensator A 𝓕 P` is a local martingale, the compensator is indistinguishable from
   the predictable part and has almost surely increasing paths
   (`IsLocalSubmartingale.isPredictableCompensator_compensator`, `.isLocalMartingale_sub_compensator`,
   `compensator_eq_predictablePart`, `IsLocalSubmartingale.ae_monotone_compensator`); a predictable
   `C` with right-continuous increasing paths and locally integrable supremum, almost surely `0` at
   `⊥`, with `X − C` a local martingale, is indistinguishable from the compensator
   (`IsLocalSubmartingale.compensator_eq_of_isLocalMartingale`). For `A ∈ 𝒜⁺_loc` the same holds
   (`HasLocallyIntegrableVariation.compensator_eq_predictablePart`, `.ae_monotone_compensator`).
6. *Existence for real processes of `𝒜_loc`.* Every adapted real process of finite variation and
   locally integrable variation has a compensator, the difference of the compensators of `A⁺` and
   `A⁻` (the real case of `HasLocallyIntegrableVariation.isPredictableCompensator_compensator`).
7. *Doléans measures and local martingales.* For an adapted `A` with increasing right-continuous
   paths and a stopping time `τ`, the Doléans measure (§3.3) of
   `1_{τ > ⊥} A^τ` is the restriction of that of `A` to `[[⊥, τ]]`
   (`doleansMeasureOfMono_stopIndicator`); the Doléans measure of a set is the supremum of those of
   its intersections with `[[⊥, τ_n]]` for monotone `τ_n → ∞` almost surely
   (`doleansMeasureOfMono_eq_iSup_inter`), and subtracting the initial value does not change it
   (`doleansMeasureOfMono_sub_bot`). For adapted `A`, `B` with increasing right-continuous paths and
   locally integrable supremum, `A − B` is a local martingale if and only if their Doléans measures
   agree on the predictable σ-algebra (`doleansMeasureOfMono_eq_of_isLocalMartingale`,
   `isLocalMartingale_sub_of_doleansMeasureOfMono_eq`).
8. *The compensator is the dual predictable projection* (Métivier 14.7, 15.2, 15.3; He–Wang–Yan
   5.21). For `A ∈ 𝒜⁺_loc` and a compensator `C` of `A` with increasing paths (for example the
   predictable part of target 5), the Doléans measures of `A` and `C` agree on the predictable
   σ-algebra, equivalently their trims to it are equal
   (`HasLocallyIntegrableVariation.doleansMeasureOfMono_compensator`,
   `.trim_doleansMeasureOfMono_compensator`), and for every nonnegative predictable `H`,
   `E ∫ H(s, ω) dA_s(ω) = E ∫ H(s, ω) dC_s(ω)`, the inner integrals against the Stieltjes measures
   of the paths (`.lintegral_lintegral_compensator`). Conversely, a predictable `C` with
   right-continuous increasing paths and locally integrable supremum, almost surely `0` at `⊥`,
   whose Doléans measure agrees with that of `A` on predictable sets is indistinguishable from the
   compensator of `A` (`HasLocallyIntegrableVariation.compensator_eq_of_doleansMeasureOfMono_eq`).
   In particular two predictable processes with right-continuous increasing paths and locally
   integrable supremum, `0` at `⊥`, whose Doléans measures agree on the predictable σ-algebra, are
   indistinguishable.
9. *Integrable variation.* For `A` adapted with increasing right-continuous paths, the integral with
   respect to the Doléans measure of a Banach-valued integrable function is `E ∫ f(s, ω) dA_s(ω)`
   (`integral_doleansMeasureOfMono_of_integrable`, and the integrability of the inner integral
   `integrable_integral_stieltjesMeasureOfMono_of_integrable`), and for `A ∈ 𝒜` the Doléans measure
   of `Iic t × Ω` is finite (`HasIntegrableVariation.doleansMeasureOfMono_Iic_prod_lt_top`). If
   `f − g = h − h(⊥)` for right-continuous `f, g, h` of locally bounded variation, then
   `dh = df − dg` and `∫ v dh = ∫ v df − ∫ v dg` for bounded measurable `v`
   (`stieltjesMeasureIic_eq_sub_of_sub_eq`, `stieltjesIntegral_eq_sub_of_sub_eq`). For an adapted
   real `A ∈ 𝒜` and a bounded predictable `H`, `E ∫_{]⊥, t]} H dA = E ∫_{]⊥, t]} H dAᵖ` (Métivier
   15.5, He–Wang–Yan 5.21 and 5.22; `HasIntegrableVariation.integral_stieltjesIntegral_compensator`,
   first for increasing `A`, `..._of_monotone`).
10. *Local martingales of finite variation without jumps.* A local martingale with values in a
    Banach space, of finite variation, without jumps, vanishing at `⊥`, is evanescent.
11. *Deterministic processes and the Lebesgue predictable measure.* For an increasing
    right-continuous `a : ι → ℝ`, the Doléans measure of the deterministic process `(t, ω) ↦ a(t)`
    is the product of the Stieltjes measure of `a` (§0.3) and `P`; the process is predictable, in
    `𝒜⁺_loc` when `P` is finite, and its compensator is `a − a(⊥)`. On `ℝ≥0`, Tau Ceti's
    `MeasureTheory.Filtration.predictableMeasure 𝓕 P T` is the trim to the predictable σ-algebra of
    the Doléans measure of `t ↦ min t T`.

**Route.** *Target 4.* Real case: for a predictable `C` of finite variation in `𝒜_loc`, `C⁺` and
`C⁻` are predictable (§4.2 target 11), increasing, right-continuous, with locally integrable
supremum (§4.2 target 9), and `C⁺ − C⁻ = C − C_⊥` is a local martingale (a process constant in time
with an `𝓕_⊥`-measurable value is a local martingale); the local uniqueness of the Doob–Meyer
decomposition (§3.3) gives `C⁺ = C⁻`. Banach case: the values of the predictable process `C` lie in
a separable subspace, on which a sequence of continuous linear forms separates points; apply the
real case to each `φ_n ∘ C`, which is a predictable local martingale in `𝒜_loc`. Then
`IsPredictableCompensator.ae_eq` applies this to `C − D = (A − D) − (A − C)`. *Target 5.* The predictable part
of Doob–Meyer is predictable, increasing, right-continuous, `0` at `⊥`, with locally integrable
supremum, hence in `𝒜_loc` (§4.2 target 9), and the martingale part is a local martingale. *Target
6.* `A − A_⊥ = A⁺ − A⁻` with `A⁺, A⁻ ∈ 𝒜⁺_loc` local submartingales (§4.2 target 10), target 5 for
each, target 3 for the difference and the process `A_⊥`, a local martingale with compensator `0`.
*Target 7.* Localize along stopping times where both processes have integrable supremum and `A − B`
is a martingale; for such processes the Doléans measures agree on predictable sets contained in
`[[⊥, t]]` (§3.3, `doleansMeasureOfMono_inter_Iic_prod_eq_of_martingale`), and the supremum over the
localizing sequence gives all predictable sets. Conversely, equality on the predictable rectangles
`]s, t] × G`, `G ∈ 𝓕_s`, gives `E[1_G (A_t − A_s)] = E[1_G (B_t − B_s)]` after stopping, which is
the martingale property of the stopped difference. *Target 8* is target 7 for `A` and `C`; the
identity for nonnegative predictable `H` is the integral against equal measures; the converse uses
target 7 and target 5. *Target 9.* Fubini for the Doléans measure, then target 8 for `H⁺` and `H⁻`
and `A⁺`, `A⁻` with target 6. *Target 10.* A local martingale of finite variation without jumps is
in `𝒜_loc` (§4.2 target 9, bounded jumps) and predictable, since an adapted càdlàg process without
jumps is its own left-limit process (§1.2); apply target 4. *Target 11.* Both sides agree on the
rectangles `]s, t] × G` and `{⊥} × G` and are σ-finite there; a deterministic right-continuous
function is predictable; `timeMeasure T` (Tau Ceti) and the Stieltjes measure of `t ↦ min t T` agree
on intervals.

*Needs:* §0.3, §1.1, §1.2, §2.5, §2.6, §2.7, §3.3, §3.4, §4.2, §4.3; Mathlib
`MeasureTheory.Filtration.predictable`, `MeasureTheory.Measure.trim`, `MeasureTheory.lintegral`,
`StrongDual`; Tau Ceti `TauCeti.Probability.Process.Predictable.Measure`,
`TauCeti.Probability.Process.TimeMeasure`.

**Checks.**

- On `ℕ`, for an adapted integrable real `A`, `A ∈ 𝒜_loc` (stop at the deterministic times `n`),
  and `Aᵖ_n = ∑_{0 ≤ k < n} E[A_{k+1} − A_k | 𝓕_k]`: Mathlib's `MeasureTheory.predictablePart` of
  Doob's decomposition.
- For a rate-`λ` Poisson process `N` on `ℝ≥0`, `Nᵖ_t = λt`, and `E ∫ H dN = λ E ∫ H_s ds` for
  nonnegative predictable `H`.
- For `A_t = ξ` constant in time with `ξ` integrable and `𝓕_⊥`-measurable, `Aᵖ = 0`, not `ξ`: the
  convention `Aᵖ_⊥ = 0`.
- For `A = 1_{[[1, ∞[[}` deterministic on `ℝ≥0`, `Aᵖ = A`: a compensator can jump, at predictable
  times.

### 4.7 Compensators in Banach spaces and predictable densities

For an adapted process `A ∈ 𝒜_loc` with values in a Banach space `F` with the Radon–Nikodym
property, the compensator exists (Métivier 15.8, strong form). The vector measure
`S ↦ E[dA(ω)(S_ω)]` on the predictable σ-algebra, localized, is dominated by the Doléans measure of
`Var(A)`, which equals on predictable sets the Doléans measure of the compensator `W` of `Var(A)`
(§4.6); the Radon–Nikodym property gives a predictable density `g` with `‖g‖ ≤ 1`, and
`Aᵖ = ∫ g dW`. The same construction with `W = Var(A)` for predictable `A` gives the predictable
density of a predictable process of finite variation with respect to its variation, and for real `A`
its predictable sign (Jacod–Shiryaev I.3.13). The Radon–Nikodym property is Tau Ceti's
`TauCeti.HasRNP` (roadmap BochnerSpaces §7.2), as in §2.2. In this section `ι` is an index of the
conventions, `P` is finite and the filtration satisfies the usual conditions.

**Targets.**

1. *Vector measures from random vector measures.* Let `μ : Ω → VectorMeasure X F` be dominated by an
   s-finite kernel `κ` (`‖μ_ω(s)‖ ≤ κ_ω(s)`), with `ω ↦ μ_ω(s)` strongly measurable, and `R ⊆ X × Ω`
   measurable with `∫⁻ κ_ω(R_ω) dP < ∞`. Then `S ↦ ∫ μ_ω((S ∩ R)_ω) dP(ω)` is countably additive and
   is a vector measure on `X × Ω` dominated by `S ↦ ∫⁻ κ_ω((S ∩ R)_ω) dP(ω)`
   (`hasSum_integral_preimage_prodMk_right_inter`,
   `MeasureTheory.VectorMeasure.exists_eq_integral_preimage_prodMk_right_inter`).
2. *Gluing of densities.* For an increasing sequence of sets `R_n` of finite `ρ`-measure and
   uniformly bounded strongly measurable `g_n` such that `g_j` and `g_n` have the same integrals on
   the measurable subsets of `R_j` for `j ≤ n`, one bounded strongly measurable `g'` has the
   integrals of `g_n` on the measurable subsets of `R_n` for all `n`
   (`MeasureTheory.exists_forall_setIntegral_eq_of_monotone`).
3. *Increments as Stieltjes masses.* `stieltjesMeasureIic f T` gives mass `f(min t c) − f(min s c)`
   to `]s, t] ∩ {u ≤ c}` for `s ≤ t ≤ T` and `c ∈ WithTop ι` (`stieltjesMeasureIic_Ioc_inter`,
   `stieltjesMeasureIic_Ioc_bot_inter`); the measures up to `a` and up to `b` agree on subsets of
   `Iic a ∩ Iic b` (`stieltjesMeasureIic_eq_of_subset`); for `A` of finite variation,
   `E[1_G (A^τ_t − A^τ_s)]` is the expectation of the masses of the sections of
   `(]s, t] × G) ∩ [[⊥, τ]]` (`HasFiniteVariation.setIntegral_stoppedProcess_sub`); the mass of
   `]⊥, T] ∩ {u ≤ τ(ω)}` for `dVar(A)(ω)` is at most the total variation of `1_{τ > ⊥} A^τ`
   (`stieltjesMeasureOfMono_variationProcess_le`); for `W` increasing and `g` bounded, the stopped
   integral `(∫ g dW)^τ_t` is the integral of `g` over `]⊥, t] ∩ {u ≤ τ}` against `dW(ω)`, and its
   increments integrated on `G` are integrals of `g` against the Doléans measure of `W`
   (`stoppedProcess_stieltjesIntegralProcess_eq_setIntegral`,
   `setIntegral_stoppedProcess_stieltjesIntegralProcess_sub`). An adapted `A ∈ 𝒜` vanishing at `⊥`
   is integrable at each time (`HasIntegrableVariation.integrable_of_bot_eq_zero`).
4. *Predictable density with respect to the variation*
   (`HasFiniteVariation.exists_isStronglyPredictable_density`). For `F` with the Radon–Nikodym
   property, `A` adapted of finite variation, `R_n` increasing predictable sets with
   `R_n ⊆ Iic T_n × Ω` of finite measure for the Doléans measure of `Var(A)`: there is a predictable
   `g` with `‖g‖ ≤ 1` such that `∫_S g d(Doléans measure of Var(A)) = E[dA(ω)(S_ω)]` for every
   predictable `S ⊆ R_n`, the mass taken for the measure up to `T_n`.
5. *Density with respect to an equivalent increasing process*
   (`HasLocallyIntegrableVariation.exists_isLocalMartingale_sub_stieltjesIntegralProcess`). For
   `F` with the Radon–Nikodym property, `A ∈ 𝒜_loc` adapted with `A_⊥ = 0`, and a predictable `W`
   with increasing right-continuous paths whose Doléans measure agrees on predictable sets with that
   of `Var(A)`: there is a predictable `g` with `‖g‖ ≤ 1` such that `A − ∫ g dW` is a local
   martingale.
6. *Existence of the compensator* (Métivier 15.8). For `F` with the Radon–Nikodym property, every
   adapted `A` of finite variation and locally integrable variation has a compensator
   (`HasLocallyIntegrableVariation.exists_isPredictableCompensator`, and the case `A_⊥ = 0`
   `.exists_isLocalMartingale_sub_of_bot_eq_zero`); so `compensator A 𝓕 P` is a compensator of `A`
   and `A − Aᵖ` is a local martingale (`HasLocallyIntegrableVariation.isPredictableCompensator_compensator`,
   `.isLocalMartingale_sub_compensator`).
7. *Linearity of the compensator.* Up to indistinguishability, for `A, B ∈ 𝒜_loc` adapted with
   values in a space with the Radon–Nikodym property, `(A + B)ᵖ = Aᵖ + Bᵖ`, `(A − B)ᵖ = Aᵖ − Bᵖ`,
   `(cA)ᵖ = c Aᵖ`, `(−A)ᵖ = −Aᵖ`, and `(L ∘ A)ᵖ = L ∘ Aᵖ` for `L : F →L[ℝ] G`, `G` with the
   Radon–Nikodym property (`compensator_add`, `compensator_sub`, `compensator_const_smul`,
   `compensator_neg`, `compensator_continuousLinearMap_comp`).
8. *Predictable density of a predictable process* (Jacod–Shiryaev I.3.13;
   `IsStronglyPredictable.exists_eq_stieltjesIntegralProcess_variationProcess`). For `F` with the
   Radon–Nikodym property, a predictable `A` of finite variation with `A_⊥ = 0` is indistinguishable
   from `∫ g dVar(A)` for a predictable `g` with `‖g‖ ≤ 1`.
9. *Predictable sign* (Jacod–Shiryaev I.3.13;
   `IsStronglyPredictable.exists_stieltjesIntegralProcess_eq_variationProcess`). For a real
   predictable `A` of finite variation with `A_⊥ = 0`, there is a predictable `K` with `|K| ≤ 1` and
   `∫ K dA = Var(A)` up to indistinguishability.

**Route.** *Targets 4–6* (Métivier 15.8). Let `V = Var(A)` (adapted, increasing, right-continuous,
in `𝒜_loc`, §4.2) and `W` a compensator of `V` with increasing paths (§4.6 target 5), whose Doléans
measure agrees with that of `V` on predictable sets (§4.6 target 8). Localize with an everywhere
monotone localizing sequence `τ_n` along which `A^{τ_n}` has integrable variation and an increasing
cofinal sequence of times `T_n`, and set `R_n = (]⊥, T_n] × Ω) ∩ [[⊥, τ_n]]`, predictable. On `R_n`,
`S ↦ E[dA(ω)(S_ω)]` is a vector measure dominated by the finite Doléans measure of `V` (targets 1
and 3, and `‖dA‖ ≤ dV`, §4.2 target 7), restricted to the predictable σ-algebra; the Radon–Nikodym
property of `F` (§2.2) gives a density `g_n` with `‖g_n‖ ≤ 1` with respect to the trimmed Doléans
measure, predictable. The densities are consistent on `R_j ⊆ R_n` and are glued (target 2). For
target 5, compute on predictable rectangles: for `s ≤ t` and `G ∈ 𝓕_s`,
`E[1_G (A^{τ_n}_t − A^{τ_n}_s)]` is the vector measure of `(]s, t] × G) ∩ [[⊥, τ_n]]` (target 3),
which is the integral of `g` against the Doléans measure of `V`, equal to that against the Doléans
measure of `W`, which is `E[1_G ((∫ g dW)^{τ_n}_t − (∫ g dW)^{τ_n}_s)]` (target 3); so the stopped
difference, integrable, is a martingale. Target 6: `∫ g dW` is predictable (§4.3 target 4), of
finite variation, in `𝒜_loc` (§4.3 target 7), `0` at `⊥`; for general `A`, add the process `A_⊥`,
whose compensator is `0`. *Target 7* is the uniqueness of §4.6 target 4 applied to §4.6 targets 2–3.
*Target 8.* `A` is in `𝒜_loc` (§4.2 target 12) and `Var(A)` is predictable (§4.2 target 11), so
target 5 applies with `W = Var(A)`: `A − ∫ g dVar(A)` is a predictable local martingale of finite
variation in `𝒜_loc`, `0` at `⊥`, hence evanescent (§4.6 target 4). *Target 9.* With
`A = ∫ h dVar(A)` from target 8, `K = sign(h)` is predictable and `∫ K dA = ∫ |h| dVar(A)` by
associativity (§4.1 target 12); this is at most `Var(A)` since `|h| ≤ 1`, and at least `Var(A)`
since the variation of `∫ h dVar(A)` is at most `∫ |h| dVar(A)` (§4.1 target 10).

*Needs:* §1.1, §2.2, §2.5, §2.6, §3.3, §4.1, §4.2, §4.3, §4.6; BochnerSpaces §7.2; Mathlib
`MeasureTheory.VectorMeasure`, `MeasureTheory.Measure.withDensityᵥ`, `ProbabilityTheory.Kernel`,
`ProbabilityTheory.IsSFiniteKernel`; Tau Ceti
`TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.Basic`.

**Checks.**

- For `F = ℝ`, which has the Radon–Nikodym property, target 6 is §4.6 target 6.
- On `ℕ`, for every Banach space `F` and an adapted `A` with integrable values,
  `Aᵖ_n = ∑_{0 ≤ k < n} E[A_{k+1} − A_k | 𝓕_k]` (Bochner conditional expectations): in discrete
  time the compensator exists without the Radon–Nikodym property.
- On `ℕ`, the predictable sign of target 9 is `K_n = sign(A_n − A_{n−1})`, which is
  `𝓕_{n−1}`-measurable because `A` is predictable.

### 4.8 Jumps of compensators

The jumps of a compensator are the conditional expectations of the jumps of the process at
predictable times: `ΔAᵖ_S = E[ΔA_S | 𝓕_{S−}]` on `{S < ∞}` (He–Wang–Yan 5.27). Consequently the
jumps of `Aᵖ` are bounded by any bound of the jumps of `A` (He–Wang–Yan 5.28), and a compensator,
like every predictable càdlàg process, jumps only at predictable times and not at totally
inaccessible times. The statements hold for processes with values in a Banach space, and more
generally for the predictable part `C` of any decomposition `X = N + C` with `N` a local martingale
and `C` predictable of finite variation in `𝒜_loc`. In this section `ι` is an index of the
conventions, `P` is finite and the filtration satisfies the usual conditions.

**Targets.**

1. *Jumps of predictable processes at random times.* The jump at a random time `S` of a predictable
   càdlàg process is `𝓕_{S−}`-measurable
   (`MeasureTheory.IsStronglyPredictable.stronglyMeasurable_jumpAt`).
   If `X − C` is a local martingale and `C` is càdlàg, the jump of `X − C` at `S` is almost surely
   `ΔX_S − ΔC_S` (`IsLocalMartingale.ae_jumpAt_sub`).
2. *Local integrability of jumps.* For an adapted `A ∈ 𝒜_loc` and a stopping time `S`, there are
   sets `G_n ∈ 𝓕_{S−}`, eventually containing almost every point of `{S < ∞}`, on which `ΔA_S` is
   integrable (`HasLocallyIntegrableVariation.exists_integrable_indicator_jumpAt`).
3. *Jumps of the predictable part* (`IsLocalMartingale.indicator_jumpAt_ae_eq_condExp`,
   `IsLocalMartingale.jumpAt_ae_eq_condExp`). If `X − C` is a local martingale with `C` predictable
   of finite variation in `𝒜_loc`, and `S` is a predictable time with `ΔX_S 1_{S < ∞}` integrable,
   then `ΔC_S 1_{S < ∞} = E[ΔX_S 1_{S < ∞} | 𝓕_{S−}]`; on a set `G ∈ 𝓕_{S−}` where both jumps are
   integrable, `1_G ΔC_S = E[1_G ΔX_S | 𝓕_{S−}]`.
4. *Jumps of the compensator at predictable times* (He–Wang–Yan 5.27). If `C` is a compensator of
   `A` and `S` a predictable time with `ΔA_S 1_{S < ∞}` integrable, then
   `ΔC_S 1_{S < ∞} = E[ΔA_S 1_{S < ∞} | 𝓕_{S−}]` (`IsPredictableCompensator.jumpAt_ae_eq_condExp`); for an
   adapted `A ∈ 𝒜_loc` the identity holds on sets `G_n ∈ 𝓕_{S−}` as in target 2
   (`IsPredictableCompensator.exists_indicator_jumpAt_ae_eq_condExp`).
5. *Bounded jumps* (He–Wang–Yan 5.28). If `X − C` is a local martingale, `X` adapted càdlàg with
   jumps almost surely bounded by `K`, and `C` predictable of finite variation in `𝒜_loc`, then the
   jumps of `C` are almost surely bounded by `K` (`IsLocalMartingale.ae_norm_jump_le`); in
   particular the jumps of the compensator of an adapted process of finite variation are bounded by
   any bound of the jumps of the process, and the compensator of a process without jumps has no
   jumps (`IsPredictableCompensator.ae_norm_jump_le`).
6. *Totally inaccessible times.* A predictable càdlàg process does not jump at a totally
   inaccessible time `T`: `ΔC_T 1_{T < ∞} = 0` almost surely
   (`MeasureTheory.IsStronglyPredictable.jumpAt_ae_eq_zero_of_isTotallyInaccessibleTime`); in
   particular a compensator does not
   (`IsPredictableCompensator.jumpAt_ae_eq_zero_of_isTotallyInaccessibleTime`). The jumps of a compensator lie
   on the disjoint graphs of countably many predictable times.
7. *Compensators without jumps.* If an adapted `A ∈ 𝒜_loc` has, at every predictable time `S`,
   `ΔA_S 1_{S < ∞} = 0` almost surely, every compensator of `A` has almost surely no jumps. In
   particular, for a totally inaccessible time `T` and an integrable `𝓕_T`-measurable `ξ`, every
   compensator of `ξ 1_{[[T, ∞[[}` (a process of `𝒜`) has no jumps.

**Route.** *Target 1.* The jump process of a predictable càdlàg process is predictable
(§1.11), and the value at `S` of a predictable process on `{S < ∞}` is
`𝓕_{S−}`-measurable (§1.3). *Target 2.* Localize `A` in `𝒜`; the jump is
bounded by the total variation (§4.2 target 4), integrable after stopping, and the sets
`{⊥ < τ_n, S ≤ τ_n}` are in `𝓕_{S−}` (§1.3 target 1). *Target 3.* `N = X − C` has
`∫_B ΔN_S = 0` for `B ∈ 𝓕_{S−}` where it is integrable (§4.5 target 7), `ΔN_S = ΔX_S − ΔC_S`, and
`ΔC_S` is `𝓕_{S−}`-measurable (target 1). *Target 5.* The jump set of `C` is exhausted by the graphs
of predictable times `T_n` (§1.11); at each `T_n`, target 3 on the sets of
target 2 gives `‖ΔC_{T_n}‖ ≤ E[‖ΔX_{T_n}‖ | 𝓕_{T_n−}] ≤ K`. *Target 6.* The graph of a totally
inaccessible time meets the graphs of the predictable times `T_n` exhausting the jumps of `C` on an
evanescent set (§1.10). *Target 7.* At each `T_n` of target 6, target 4 on
the sets of target 2 gives `ΔAᵖ_{T_n} = 0`; for `ξ 1_{[[T, ∞[[}`, adapted (§4.5 target 3) with total
variation `‖ξ‖ 1_{T < ∞}`, its jump at a predictable `S` is `ξ 1_{S = T}`, almost surely `0` since
`T` is totally inaccessible.

*Needs:* §1.3, §1.10, §1.11, §2.5, §2.6, §4.2, §4.5, §4.6; Mathlib `MeasureTheory.condExp`,
`MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`.

**Checks.**

- On `ℕ`, every deterministic time is predictable and target 4 at `S = n` reads
  `Aᵖ_n − Aᵖ_{n−1} = E[A_n − A_{n−1} | 𝓕_{n−1}]`, the increment of Doob's predictable part.
- For a rate-`λ` Poisson process `N`, the jump times are totally inaccessible and `Nᵖ = λt` is
  continuous, as target 6 requires.
- For the deterministic `A = 1_{[[1, ∞[[}`, `ΔAᵖ_1 = 1 = E[ΔA_1 | 𝓕_{1−}]`: compensators do jump at
  predictable times.

### 4.9 Decomposition of local martingales

Every càdlàg adapted local martingale `M` is, for every `ε > 0`, the sum `M = N + A` of a local
martingale `N` with jumps bounded by `ε`, hence locally square-integrable, and of a local martingale
`A` of finite variation and locally integrable variation (He–Wang–Yan 7.17; Métivier 23.5–23.6 for
the decomposition into a locally square-integrable and a finite-variation part). The proof removes
the large jumps of `M`, which form a process of `𝒜_loc` (He–Wang–Yan 7.16), and compensates them;
it holds for values in a Banach space with the Radon–Nikodym property, real or Hilbert spaces among
them. The section also builds the process of the jumps of a càdlàg adapted process on a progressive
set with finitely many points in each bounded section, as a sum of single jumps at the successive
débuts of the set. That every semimartingale in the sense of He–Wang–Yan is a semimartingale in the
sense of Métivier, with a locally square-integrable martingale part, is part of
SemimartingaleIntegration §3.1. In this section `ι` is an index of the conventions.

**Definitions.**

- *Sum of single jumps* (`sumSingleJump T ξ`). For random times `T_n` and `ξ_n : Ω → E`, the process
  `∑_n ξ_n 1_{[[T_n, ∞[[}` (the sum of the `singleJump (T n) (ξ n)` of §4.5, a `tsum`).

**Targets.** In targets 1–3, the times are *locally finite*: for every `ω` and `t`, only finitely
many `T_n(ω)` are at most `t`.

1. *API of `sumSingleJump`.* At times `t ≤ t'` it is the finite sum over the `n` with `T_n ≤ t'`
   (`sumSingleJump_eq_sum`); it vanishes at `⊥` if `ξ_n = 0` on `{T_n = ⊥}`
   (`sumSingleJump_bot`); it is adapted if the `T_n` are stopping times and `ξ_n` is
   `𝓕_{T_n}`-measurable (`stronglyAdapted_sumSingleJump`); its paths are càdlàg, of finite
   variation, with jump at `t ≠ ⊥` the sum of the `ξ_n` with `T_n = t`, equal to `ξ_n` when the
   graphs are disjoint and `T_n = t`, and `0` if no `T_n` equals `t` (`isCadlag_sumSingleJump`,
   `hasFiniteVariation_sumSingleJump`, `jump_sumSingleJump`, `jump_sumSingleJump_of_eq`,
   `jump_sumSingleJump_of_forall_ne`).
2. *Stieltjes measures of single jumps.* The Stieltjes measure up to `t` of a path of
   `ξ 1_{[[S, ∞[[}` is the Dirac vector measure `ξ δ_S` if `⊥ < S ≤ t` and `0` otherwise
   (`stieltjesMeasureIic_singleJump`); the variation of that of `∑_n ξ_n 1_{[[T_n, ∞[[}` is at most
   `∑_{T_n ≤ t} ‖ξ_n‖ δ_{T_n}` (`variation_stieltjesMeasureIic_sumSingleJump_le`), so every strongly
   measurable function is integrable against it (`integrable_stieltjesMeasureIic_sumSingleJump`).
3. *Jumps on a progressive set* (`exists_jump_eq_ite_mem`). Under the usual conditions, with `P`
   s-finite: for an adapted càdlàg `X` with values in a normed space and a progressive set `J` whose
   sections have finitely many points in every `Iic b`, there is an adapted process `B` of finite
   variation with càdlàg paths, `B_⊥ = 0`, whose jumps are those of `X` on `J` and `0` elsewhere:
   `B = ∑_{s ≤ ·} ΔX_s 1_J(s, ·) = ∑_n ΔX_{T_n} 1_{[[T_n, ∞[[}`, with `T_n` the successive débuts of
   `J` (§1.11), locally finite.
4. *Large jumps* (`exists_jump_eq_ite_lt_norm_jump`). For `c > 0`, the jumps of norm larger than `c`
   of an adapted càdlàg `X` form such a process `B`, with `ΔB_t = ΔX_t 1_{‖ΔX_t‖ > c}`.
5. *Large jumps of a local martingale* (He–Wang–Yan 7.16). With `P` finite and the usual conditions,
   for a càdlàg adapted local martingale `M` and `c > 0`, the process of the jumps of `M` of norm
   larger than `c` (target 4) is in `𝒜_loc`.
6. *Fundamental decomposition of local martingales* (He–Wang–Yan 7.17, Métivier 23.5–23.6;
   `IsLocalMartingale.exists_isLocallySquareIntegrable_add`). With `P` finite and the usual
   conditions, `E` a Banach space with the Radon–Nikodym property, `M` a càdlàg adapted local
   martingale and `ε > 0`: `M = N + A` where `N` is an adapted càdlàg local martingale with jumps
   almost surely bounded by `ε`, locally square-integrable, and `A` is an adapted local martingale
   of finite variation and locally integrable variation with `A_⊥ = 0`.

**Route.** *Target 3.* The successive débuts `T_n` of `J` are stopping times with disjoint graphs
whose union is `J` (§1.11); finiteness of the sections makes them locally finite; `ΔX_{T_n}` is
`𝓕_{T_n}`-measurable (§4.5 target 2); targets 1–2 conclude. *Targets 5–6.* Let `B` be the process of
the jumps of `M` larger than `ε/2` (target 4). `M − B` has jumps bounded by `ε/2`, hence locally
integrable supremum (§2.7 target 8), and so has `M` (a local martingale, §2.7 target 8); so
`B = M − (M − B)` has locally integrable supremum and finite variation, hence is in `𝒜_loc` (§4.2
target 9). Let `C` be a compensator of `B` (§4.7 target 6) and `A = B − C`, a local martingale of
finite variation in `𝒜_loc`. Then `N = M − A = (M − B) + C` is a local martingale, and the jumps of
the predictable part `C` of `(M − B) + C` are bounded by `ε/2` since those of `M − B` are (§4.8
target 5). Hence `‖ΔN‖ ≤ ε`, and a local martingale whose jumps are bounded by a constant is locally
square-integrable (§2.6).

*Needs:* §1.1, §1.7, §1.11, §2.5, §2.6, §2.7, §4.2, §4.5, §4.7, §4.8; Mathlib `tsum`,
`MeasureTheory.VectorMeasure.dirac`.

**Checks.**

- For the compensated Poisson process `M_t = N_t − λt` and `ε < 1`: the large jumps form `B = N`,
  its compensator is `λt`, `A = M`, and the part with jumps at most `ε` is `0`; `M` is itself a
  local martingale of finite variation.
- If the jumps of `M` are bounded by `ε/2`, then `B = 0` and `M = M + 0` is the decomposition given
  by the route.
- On `ℕ`, target 4 gives `B_n = ∑_{0 < k ≤ n} (M_k − M_{k−1}) 1_{|M_k − M_{k−1}| > c}`, and target 6
  subtracts from it its Doob predictable part.

## Scope and ownership

This roadmap owns the general theory of processes on a time set of the conventions. That covers
time sets, jumps and Stieltjes measures without density, stochastic intervals, the optional and
predictable σ-algebras, simple processes and the elementary integral, predictable, accessible and
totally inaccessible times, announcing sequences, analytic sets and capacities used by the section
theorems, and the section theorems themselves. It also covers martingales, quasimartingales and
local martingales in continuous and discrete time with their càdlàg modifications, localization,
classes D and DL, the Doob–Meyer decomposition, processes of finite variation and their pathwise
Stieltjes integrals, the optional and predictable projections, compensators (dual predictable
projections) in real and Banach spaces, and the decomposition of local martingales.
Simple processes are here because quasimartingales are defined through their elementary
integrals. Their martingale-transform properties belong to SemimartingaleIntegration.

[SemimartingaleIntegration](../SemimartingaleIntegration/README.md) owns everything about
stochastic integration beyond the elementary integral. That covers square-integrable martingales
as a Hilbert space and their brackets, semimartingales, control processes, the Émery topology,
the integral on `L(X)`, the Bichteler–Dellacherie theorem, quadratic variation and Itô's formula.
[StochasticCalculus](../StochasticCalculus/README.md) owns Brownian motion, Wiener measure, the
Poisson counting process, continuous local martingales and their time changes, stochastic
differential equations and diffusions. Its general sections are the time-`ℝ≥0` case of this
roadmap. [BochnerSpaces](../BochnerSpaces/README.md) owns the Radon–Nikodym property, and
[BanachValuedMartingales](../BanachValuedMartingales/README.md) owns discrete-time Banach-valued
martingale inequalities and convergence. [SkorokhodSpace](../SkorokhodSpace/README.md) owns the
space of càdlàg paths with its topologies. [PointProcessLikelihood](../PointProcessLikelihood/README.md)
owns marked point processes and their intensities. The compensators of counting processes are
the dual predictable projections of §4.6.

The Tau Ceti material proved only for time `ℝ≥0` or for a densely ordered time set is restated at
the general index in the section that builds the general tool, with the ℝ≥0 statements becoming
instances. Material specific to Brownian motion, the Poisson process, continuous paths or the
Lebesgue time measure stays where it is.

## Exact supplier contracts

The [Lake manifest](../../lake-manifest.json) specifies the dependencies used by the suggested
Lean statements.

### From Mathlib

Filtrations and their right-continuous hull (`MeasureTheory.Filtration`,
`Filtration.rightCont`, `Filtration.IsRightContinuous`, `Filtration.IsComplete`), stopping times
with values in `WithTop ι` and their σ-algebras (`MeasureTheory.IsStoppingTime`,
`IsStoppingTime.measurableSpace`), stopped values and processes, hitting times, adapted, progressive
and predictable processes (`StronglyAdapted`, `IsStronglyProgressive`,
`MeasureTheory.Filtration.predictable`, `IsStronglyPredictable`), local properties
(`ProbabilityTheory.Locally`, `ProbabilityTheory.IsStable`), indistinguishability, càdlàg and
right-continuous functions (`IsCadlag`, `IsRightContinuous`, `Function.leftLim`), discrete-time
martingales, the Doob decomposition (`MeasureTheory.predictablePart`,
`MeasureTheory.martingalePart`), upcrossings and optional sampling for countable index sets,
conditional expectations including the bilinear pull-out
(`MeasureTheory.condExp_bilin_of_stronglyMeasurable_left`), Stieltjes functions and their
measures, vector measures and functions of bounded variation. Two groups of Mathlib lemmas
assume `DenselyOrdered` and `NoMaxOrder`: `IsStable.locally_induction` with
`locally_locally_iff`, and `IsStoppingTime.iInf` with `biInf`. Their versions for an index of the
conventions are targets of §0.4. At Tau Ceti's Mathlib pin, `StieltjesFunction.measure` and
`BoundedVariationOn.vectorMeasure` assume `DenselyOrdered`; §0.3 builds the measures without it.

### From Tau Ceti

Filtrations: null augmentation and the right-continuous hull
(`TauCeti.Probability.Process.Filtration.NullAugmentation`,
`TauCeti.Probability.Martingale.NullAugmentation`), the optional σ-algebra and its generation by
rays (`TauCeti.Probability.Process.Filtration.Optional`, `TauCeti.Probability.Process.Filtration.Ray`),
progressive sets (`TauCeti.Probability.Process.Filtration.Progressive`), stochastic intervals
(`TauCeti.Probability.Process.StochasticInterval`), the début theorem with its measurable
projection and capacitability (`TauCeti.Probability.Process.Debut`,
`TauCeti.MeasureTheory.MeasurableSpace.Projection`,
`TauCeti.MeasureTheory.Constructions.Polish.Capacitability`). Martingales: Doob's maximal and `Lᵖ`
inequalities (`TauCeti.Probability.Martingale.MaximalInequality.Basic`,
`TauCeti.Probability.Martingale.MaximalInequality.Lp`), countable optional stopping
(`TauCeti.Probability.Martingale.CountableStopping`), convergence and `Lᵖ` limits
(`TauCeti.Probability.Martingale.Convergence`, `TauCeti.Probability.Martingale.LpLimit`), classes D
and DL (`TauCeti.IsClassD`, `TauCeti.IsClassDL` in `TauCeti.Probability.Martingale.ClassD`), the
uniform integrability step of Doob–Meyer and discrete compensators
(`TauCeti.Probability.Martingale.DoobMeyer.Discrete`,
`TauCeti.Probability.Martingale.DoobMeyer.UniformIntegrable`), and local martingale tools
(`TauCeti.Probability.Process.LocalProperty`, `TauCeti.Probability.Martingale.Local.*`). Vector
measures of bounded variation and Stieltjes products
(`TauCeti.MeasureTheory.VectorMeasure.BoundedVariation`,
`TauCeti.MeasureTheory.VectorMeasure.FiniteHorizon`,
`TauCeti.MeasureTheory.VectorMeasure.StieltjesProduct`) are restated in §0.3 without
`DenselyOrdered`. The files restricted to time `ℝ≥0` or a densely ordered time set are listed with
their replacements in §0.3, §0.4, §1.2, §1.3, §1.5, §2.1, §2.4, §2.6, §2.7, §4.2 and §4.3.

### From BochnerSpaces and BanachValuedMartingales

BochnerSpaces §7.2 supplies the Radon–Nikodym property `TauCeti.HasRNP` (an explicit hypothesis
`(hE : TauCeti.HasRNP E)`, not a class) and its finite-measure density characterization.
BochnerSpaces §7.5 supplies the property for reflexive spaces and separable duals. §2.2 adds
the case of Hilbert spaces. BanachValuedMartingales §4.1 and §4.3 supply the convergence of
Banach-valued martingales in discrete time and its equivalence with the Radon–Nikodym property.
§2.2 extends them to closed uniformly integrable martingales on a time set of the conventions.

## Implementation provenance: brownian-motion

Almost every target of this roadmap is proved in Lean in
[brownian-motion](https://github.com/RemyDegenne/brownian-motion), branch `dmEnd`, at commit
[`3d15729500be9c7306cd6afa050b24e05d0d98f5`](https://github.com/RemyDegenne/brownian-motion/tree/3d15729500be9c7306cd6afa050b24e05d0d98f5),
under the Apache 2.0 licence. It uses the time index, conventions and definitions of this roadmap.
The table below lists the files behind each section. It is a map, not a specification: where the
roadmap differs from the code (a name, a hypothesis, the place of a lemma), follow the roadmap.

- **Copy freely.** Rémy Degenne is the only author named in the files marked *copy*. He encourages
  contributors to copy and adapt them into Tau Ceti; no permission request is needed. Some of
  these files also contain code by other contributors, named in the last column: credit them too.
- **Redo the others.** The files marked *redo* name other authors. Do not copy their
  code. Prove their results from the mathematics stated in the corresponding sections. The
  definitions suggested there are still those of these files.
- **The Mathlib change behind §0.3.** In brownian-motion, the Stieltjes measures without density
  are Mathlib's `StieltjesFunction.measure` and `BoundedVariationOn.vectorMeasure` as changed by
  commit
  [`e8b8be42accc1531903ec603f41f6e39dce12083`](https://github.com/RemyDegenne/mathlib4/commit/e8b8be42accc1531903ec603f41f6e39dce12083)
  of the branch `RD_stieltjesGaps` of Rémy Degenne's Mathlib fork, which edits
  `Mathlib/MeasureTheory/Measure/Stieltjes.lean` and
  `Mathlib/MeasureTheory/VectorMeasure/BoundedVariation.lean`. The changes of that commit are his
  and may be copied like the files marked *copy*. The rest of these two files is Mathlib's: credit
  it, with the authors named in its headers, as for any code adapted from Mathlib.
- **Give credit.** Keep Tau Ceti's usual file header. In every Tau Ceti file that contains copied
  or adapted code, add a `## Provenance` section to the module docstring, for example:

  ```
  ## Provenance

  Adapted from brownian-motion (https://github.com/RemyDegenne/brownian-motion), commit
  `3d15729500be9c7306cd6afa050b24e05d0d98f5`, Apache 2.0, Copyright (c) 2026 Rémy Degenne:
  file `BrownianMotion/GeneralTheory/SectionTheorem.lean` by Rémy Degenne, declarations
  `exists_isStoppingTime_section`, `exists_isPredictableTime_section`.
  ```

  Use the copyright year given in the table, and add the other contributors it names for the
  file. Name the source files in the pull request description as well.

| Section | File | Reuse | Authors to credit |
| --- | --- | --- | --- |
| §0.1 | `BrownianMotion/Auxiliary/DenseCountable.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §0.1 | `BrownianMotion/StochasticIntegral/ApproxSeq.lean` | redo from the mathematics | Kexing Ying |
| §0.2 | `BrownianMotion/Auxiliary/LeftLimWithin.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §0.2 | `BrownianMotion/StochasticIntegral/Jump.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §0.2 | `BrownianMotion/StochasticIntegral/Cadlag.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by Yongxi Lin |
| §0.2 | `BrownianMotion/SemimartingaleIntegral/EmeryCompleteness.lean` (only `isCadlag_of_tendstoUniformlyOn_Iic`) | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §0.3 | Mathlib fork commit `e8b8be42ac` (`Mathlib/MeasureTheory/Measure/Stieltjes.lean`, `Mathlib/MeasureTheory/VectorMeasure/BoundedVariation.lean`), its changes only | copy (the changes; © Mathlib authors for the rest) | Rémy Degenne for the changes; the Mathlib authors of the two files |
| §0.3 | `BrownianMotion/Auxiliary/StieltjesMeasure.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §0.3 | `BrownianMotion/FiniteVariation/VectorMeasure.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.1 | `BrownianMotion/StochasticIntegral/StochasticInterval.lean` | redo from the mathematics | Raphael Coelho |
| §1.1 | `BrownianMotion/Auxiliary/StoppedProcess.lean` | redo from the mathematics | Rémy Degenne, Etienne Marion |
| §1.1 | `BrownianMotion/Auxiliary/StoppedValue.lean` | redo from the mathematics | Etienne Marion |
| §1.1 | `BrownianMotion/Auxiliary/IsStoppingTime.lean` | redo from the mathematics | Rémy Degenne, Kexing Ying |
| §1.2 | `BrownianMotion/StochasticIntegral/Predictable.lean` | redo from the mathematics | Kexing Ying, Greg Neustroev, Shehzad Hathi |
| §1.2 | `BrownianMotion/StochasticIntegral/LeftLimitProcess.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.3 | `BrownianMotion/StochasticIntegral/PredictableTime.lean` | redo from the mathematics | Etienne Marion |
| §1.3 | `BrownianMotion/GeneralTheory/LeftSigmaAlgebra.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.4 | `BrownianMotion/GeneralTheory/Optional.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.5 | `BrownianMotion/GeneralTheory/Announcing.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.6 | `BrownianMotion/Choquet/AnalyticSet.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.6 | `BrownianMotion/Choquet/AnalyticSetPolish.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.6 | `BrownianMotion/Choquet/CompactSystem.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.6 | `BrownianMotion/Choquet/Capacity.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne, with code by Yongxi Lin |
| §1.7 | `BrownianMotion/Choquet/Debut.lean` | redo from the mathematics | Lorenzo Luccioli, Rémy Degenne |
| §1.7 | `BrownianMotion/Choquet/MeasurableSection.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.8 | `BrownianMotion/GeneralTheory/SectionTheorem.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.9 | `BrownianMotion/GeneralTheory/Foretellable.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.10 | `BrownianMotion/GeneralTheory/AccessibleTime.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.11 | `BrownianMotion/GeneralTheory/JumpTimes.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.11 | `BrownianMotion/GeneralTheory/OptionalCadlag.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.12 | `BrownianMotion/StochasticIntegral/SimpleProcess.lean` | redo from the mathematics | Rémy Degenne, Thomas Zhu |
| §2.1 | `BrownianMotion/StochasticIntegral/OptionalSampling.lean` | redo from the mathematics | Kexing Ying |
| §2.1 | `BrownianMotion/StochasticIntegral/DoobLp.lean` | redo from the mathematics | Rémy Degenne, Thomas Zhu |
| §2.1 | `BrownianMotion/Auxiliary/Jensen.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by Etienne Marion |
| §2.1 | `BrownianMotion/Auxiliary/Upcrossing.lean` | redo from the mathematics | Rohit Manokaran |
| §2.1 | `BrownianMotion/Auxiliary/Martingale.lean` | redo from the mathematics | Rémy Degenne, Thomas Zhu |
| §2.2 | `BrownianMotion/Auxiliary/HasRadonNikodymProp.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.2 | `BrownianMotion/Auxiliary/DoubleDual.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.2 | `BrownianMotion/Auxiliary/LevyUpward.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.2 | `BrownianMotion/Auxiliary/ClosedMartingale.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.3 | `BrownianMotion/StochasticIntegral/UniformIntegrable.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by Etienne Marion, Yongxi Lin, WojciechCzernous, Kexing Ying, YanYablonovskiy, Pietro Monticone |
| §2.4 | `BrownianMotion/StochasticIntegral/Quasimartingale/Basic.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.4 | `BrownianMotion/StochasticIntegral/Quasimartingale/CadlagModification.lean` | redo from the mathematics | Kexing Ying, Rohit Manokaran, Rémy Degenne |
| §2.4 | `BrownianMotion/StochasticIntegral/Quasimartingale/CadlagModificationBanach.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.4 | `BrownianMotion/StochasticIntegral/Quasimartingale/MaximalInequality.lean` | redo from the mathematics | Rohit Manokaran, Rémy Degenne |
| §2.4 | `BrownianMotion/Semimartingale/QuasimartingaleSemimartingale.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.5 | `BrownianMotion/StochasticIntegral/Locally.lean` | redo from the mathematics | Rémy Degenne, Kexing Ying |
| §2.5 | `BrownianMotion/StochasticIntegral/LocalizingSequence.lean` | redo from the mathematics | Rémy Degenne, Kexing Ying |
| §2.5 | `BrownianMotion/StochasticIntegral/LocalizingLeastGE.lean` | redo from the mathematics | Rémy Degenne, Yongxi Lin |
| §2.6 | `BrownianMotion/StochasticIntegral/LocalMartingale.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by Kexing Ying, Etienne Marion |
| §2.6 | `BrownianMotion/StochasticIntegral/SquareIntegrable.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by Etienne Marion, Yongxi Lin |
| §2.6 | `BrownianMotion/SquareIntegrable/Stopping.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.7 | `BrownianMotion/StochasticIntegral/ClassD.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by nick-kuhn, Yongxi Lin, Etienne Marion, WojciechCzernous, The-Anh Vu-Le, Kexing Ying |
| §2.7 | `BrownianMotion/Semimartingale/Special.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `BrownianMotion/StochasticIntegral/Komlos.lean` | redo from the mathematics | Rémy Degenne, Jonas Bayer |
| §3.1 | `BrownianMotion/StochasticIntegral/ConvexWeights.lean` | redo from the mathematics | Jonas Bayer, Francesco Chotuck, Rémy Degenne |
| §3.2 | `BrownianMotion/StochasticIntegral/DoobMeyer.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by Yongxi Lin, Francesco Chotuck, Raphael Coelho |
| §3.3 | `BrownianMotion/StochasticIntegral/DoobMeyerUniqueness.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.3 | `BrownianMotion/StochasticIntegral/DoleansMeasureOfMono.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.3 | `BrownianMotion/StochasticIntegral/MonotoneProcess.lean` | redo from the mathematics | Yongxi Lin |
| §3.3 | `BrownianMotion/SquareIntegrable/DoobMeyerLocalUnique.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.4 | `BrownianMotion/StochasticIntegral/DoobMeyerClassDL.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.4 | `BrownianMotion/StochasticIntegral/DoobMeyerLocal.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne |
| §4.1 | `BrownianMotion/FiniteVariation/StieltjesIntegral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.2 | `BrownianMotion/FiniteVariation/Process.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.2 | `BrownianMotion/StochasticIntegral/VariationProcess.lean` | redo from the mathematics | Yongxi Lin |
| §4.2 | `BrownianMotion/Auxiliary/EVariationOn.lean` | redo from the mathematics | Yongxi Lin |
| §4.2 | `BrownianMotion/Compensator/PredictableLocallyIntegrable.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.2 | `BrownianMotion/Semimartingale/Special.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.3 | `BrownianMotion/FiniteVariation/Integral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/GeneralTheory/Projection.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/GeneralTheory/PredictableProjection.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/GeneralTheory/OptionalProjection.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/GeneralTheory/MartingalePredictable.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.5 | `BrownianMotion/GeneralTheory/MartingalePredictable.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.5 | `BrownianMotion/MartingaleStructure/PredictableJump.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.6 | `BrownianMotion/Compensator/Basic.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.6 | `BrownianMotion/Compensator/Doleans.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.6 | `BrownianMotion/Compensator/FiniteVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.6 | `BrownianMotion/Compensator/PredictableVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.7 | `BrownianMotion/Compensator/Banach.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.7 | `BrownianMotion/Compensator/PredictableDensity.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.8 | `BrownianMotion/MartingaleStructure/CompensatorJump.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.9 | `BrownianMotion/MartingaleStructure/Decomposition.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |

## References

- C. Dellacherie and P.-A. Meyer, *Probabilities and Potential*, A (Chapters I–IV) and B
  (Chapters V–VIII), North-Holland, 1978 and 1982.
- S. He, J. Wang and J. Yan, *Semimartingale Theory and Stochastic Calculus*, Science Press and
  CRC Press, 1992.
- M. Métivier, *Semimartingales: a Course on Stochastic Processes*, de Gruyter Studies in
  Mathematics 2, 1982.
- J. Jacod and A. N. Shiryaev, *Limit Theorems for Stochastic Processes*, second edition,
  Springer, 2003.
- M. Beiglböck, W. Schachermayer and B. Veliyev, A short proof of the Doob–Meyer theorem,
  *Stochastic Processes and their Applications* 122, 2012.
- J. Komlós, A generalization of a problem of Steinhaus, *Acta Mathematica Academiae Scientiarum
  Hungaricae* 18, 1967.
- I. Karatzas and S. E. Shreve, *Brownian Motion and Stochastic Calculus*, second edition,
  Springer, 1991.
- K. Bichteler, *Stochastic Integration with Jumps*, Encyclopedia of Mathematics and its
  Applications 89, Cambridge University Press, 2002.
- K. M. Rao, Quasi-martingales, *Mathematica Scandinavica* 24, 1969.
- J. Diestel and J. J. Uhl, *Vector Measures*, Mathematical Surveys 15, American Mathematical
  Society, 1977.
- R. Degenne, D. Ledvinka, É. Marion and P. Pfaffelhuber,
  [*Formalization of Brownian motion in Lean*](https://arxiv.org/abs/2511.20118), 2025: the
  brownian-motion project, of which the formalization cited in the provenance section is a later
  development.
