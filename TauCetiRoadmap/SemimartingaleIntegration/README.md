# Roadmap: stochastic integration against semimartingales

**Summary.** This roadmap builds the stochastic integral of a predictable process against a
semimartingale and proves Itô's formula. The time set is a conditionally complete linear order
with a least element whose order topology is Polish, so ℕ, [0, ∞) and compact intervals are
covered at once. The theorems assume a finite measure and a filtration satisfying the usual
conditions. The integrator X is a semimartingale with values in a Hilbert space F: a càdlàg
adapted process that is the sum of its initial value, a local martingale and a process of finite
variation. The integrand V is a predictable process with values in a normed space E, paired with
X by a continuous bilinear map B from E × F to a Hilbert space G. Real integrands, vector
integrands with the inner product, and operator-valued integrands (E = L(F, G)) are all special
cases of one construction. On ℕ, every predictable process is integrable against every adapted
process, and the integral is the discrete martingale transform `Σ B(V_k, X_k − X_{k−1})`.

Headline theorems:

- *The integral.* A predictable V belongs to L(X) when the integrals of its truncations
  `V 1_{‖V‖ ≤ n}` converge, in Émery's topology of semimartingales, to a semimartingale. The limit
  ∫ B(V, dX) is then a semimartingale vanishing at the initial time. It extends the elementary
  integral and is linear in V and in X. It commutes with stopping, has jumps B(V, ΔX), and is
  associative. It satisfies dominated convergence for real integrands dominated by an element of
  L(X), and for vector integrands multiplied by bounded real processes. When X has finite
  variation, it equals the pathwise Stieltjes integral on the integrands for which that integral
  exists; when X is a square-integrable martingale, it equals the isometric integral on the
  integrands square integrable for ⟨X⟩. Every predictable process whose paths are bounded on bounded
  intervals is in L(X), and on these integrands the integral is Métivier's continuous extension
  of the elementary integral with respect to a control process of X. Against a local martingale,
  the integral of a process bounded up to the times of a localizing sequence is a local
  martingale, and the integral of any V in L(X) is a σ-martingale.
- *Maximality of the integrands.* The integral is the only extension of the integral of bounded
  predictable processes that takes semimartingale values, has a domain stable under
  multiplication by bounded predictable real processes, and is associative for these
  multipliers. L(X) is the union of the domains of all such extensions (Chou–Meyer–Stricker,
  Jacod). For real integrands, L(X) is the class of He–Wang–Yan (Mémin): V is in L(X) if and only
  if X = X_⊥ + N + A for a locally square-integrable martingale N and a process A of finite
  variation such that, on every interval ]⊥, t], ∫ V² d⟨N⟩ is almost surely finite and
  ∫ |V| d|A| is finite. The space of semimartingales is complete for the Émery topology, for real
  and finite-dimensional values, and for separable Hilbert values under a Cauchy condition on the
  dual integrands that cannot be dropped. For X real or with values in a separable Hilbert space,
  the integrals ∫ V dX of the real V in L(X) form a closed set in that topology (Mémin). For X and
  the integral with values in separable Hilbert spaces, a V in L(X) that is predictable for a
  smaller filtration to which X is adapted is in L(X) for that filtration, L(X) can only grow
  when the measure is replaced by an absolutely continuous one, and in both cases the integral
  does not change.
- *Maximality of the integrators* (Bichteler–Dellacherie). Let X be a càdlàg adapted process with
  values in a separable Hilbert space. X is a semimartingale if and only if, at each time, the
  elementary integrals of the simple processes with values in the unit ball of the dual are
  bounded in probability. Equivalently, the elementary integral extends to bounded predictable
  integrands with bounded convergence in probability. Real integrands do not suffice in infinite
  dimension: a process with values in ℓ² can have a control process for real integrands without
  being a semimartingale. Hence the semimartingale property passes to smaller filtrations
  (Stricker) and to absolutely continuous measures, and control processes characterize
  semimartingales (Métivier).
- *Brackets.* The quadratic variation [X] = ‖X‖² − ‖X_⊥‖² − 2∫⟪X₋, dX⟫ is increasing, equals
  ⟨Xᶜ⟩ + Σ‖ΔX‖² where Xᶜ is the continuous martingale part of X, and is the limit in probability
  of sums of squared increments along refining partitions. A tensor quadratic variation [[X]],
  with values in the dual of the space of continuous bilinear forms on F, pairs with every
  bilinear form. Brackets of integrals are integrals of brackets:
  [∫ B(V, dX), ∫ B'(V', dX)] = ∫⟨β(V, V'), d[[X]]⟩ with β(v, v')(x, y) = ⟪B(v, x), B'(v', y)⟫,
  for integrands whose paths are bounded on bounded intervals and for vector integrands
  integrable with respect to a decomposition of X; for real integrands it holds on all of L(X),
  in the form
  [∫ V dX, ∫ W dY] = ∫ VW d[X, Y].
- *Itô's formula.* For every f : F → ℝ of class C², almost surely and for all t at once,
  `f(X_t) = f(X_⊥) + ∫ Df(X₋) dX + ½∫⟨D²f(X₋), d[[X]]⟩`
  `+ Σ_{s ≤ t} (f(X_s) − f(X_{s−}) − Df(X_{s−})ΔX_s − ½D²f(X_{s−})(ΔX_s, ΔX_s))`.
  In particular f(X) is a semimartingale. The real and finite-dimensional formulas are special
  cases. On ℕ the formula is a telescoping identity.

**Existing Lean code.** Almost all of this roadmap is already formalized in the Lean project
[brownian-motion](https://github.com/RemyDegenne/brownian-motion) (Apache 2.0), with the
conventions and definitions specified here. **Take code from it.** Code from the files written by
Rémy Degenne alone may be copied and adapted without asking. Credit it in a `## Provenance`
section of the module docstring. The section
[Implementation provenance: brownian-motion](#implementation-provenance-brownian-motion) lists the
files for every section, says which may be copied, and gives the attribution to use.

[GeneralTheoryOfProcesses](../GeneralTheoryOfProcesses/README.md) supplies everything about
processes that is not integration, and fixes the conventions. That covers time sets, jumps and
Stieltjes measures, predictable times and section theorems, simple processes and the elementary
integral, martingales and localization, Doob–Meyer, compensators, and the decomposition of local
martingales. The Radon–Nikodym property comes from [BochnerSpaces](../BochnerSpaces/README.md)
through that roadmap. This roadmap feeds [StochasticCalculus](../StochasticCalculus/README.md):
its integral against real càdlàg martingales, its brackets and its semimartingale Itô rules are
the time-[0, ∞) case of the sections here, and its Brownian Itô integral is identified with the
integral of this roadmap. [FinancialMathematics](../FinancialMathematics/README.md) reaches
this roadmap through StochasticCalculus.

Layer 1 proves that the elementary integral is a martingale transform and that simple processes
are dense among the predictable processes in L²(ν), for every finite measure ν on time × Ω.
Layer 2 builds the Hilbert space ℳ² of square-integrable martingales with Hilbert values. Its
contents: the predictable quadratic variation ⟨M⟩, the isometric integral, the decomposition
into continuous and purely discontinuous parts, jumps at predictable times, and the maximal
inequalities strictly before a stopping time. Layer 3 defines semimartingales and special
semimartingales. Layer 4 builds control processes and Métivier's integral of locally bounded
processes. Layer 5 introduces the Émery topology, the class L(X) and the integral, with its
properties and Mémin's theorem for real integrands. Layer 6 proves that quasimartingales are
semimartingales and proves the Bichteler–Dellacherie theorem. Layer 7 proves the maximality of
L(X): changes of filtration and measure, completeness of the Émery topology, vector integrands,
decompositions of the integrator, the characterization of the integral, and closedness. Layer 8
builds the brackets, and Layer 9 proves Itô's formula.

## Conventions

The conventions of [GeneralTheoryOfProcesses](../GeneralTheoryOfProcesses/README.md#conventions)
apply: an index of the conventions `ι`, a filtration `𝓕` on `(Ω, mΩ)`, a measure `P`, processes
`X : ι → Ω → E` with path properties for every `ω`, left limits and jumps with the predecessor
convention, "without jumps" in place of continuity, and identities up to indistinguishability. In
addition:

- **Values and the pairing.** The integrand takes values in a real normed space `E` and the
  integrator in a real Hilbert space `F`. The integral takes values in a real Hilbert space `G`,
  and `B : E →L[ℝ] F →L[ℝ] G` pairs them, with the integrand first. Real integrands use `B` = scalar
  multiplication, vector integrands the inner product (`G = ℝ`), and operator integrands the
  evaluation (`E = F →L[ℝ] G`). Statements that do not use an inner product (the elementary and
  control-process integrals, finite variation) are made for Banach spaces. No separability is
  assumed unless a statement says so; each separability hypothesis is used through a Hilbert basis
  or a countable separating family of functionals.
- **Measurability of integrands.** Integrands are strongly predictable (Mathlib
  `IsStronglyPredictable`), with no second countability on `E`: `L(F, G)` is not separable.
- **The integral starts after ⊥.** Every integral runs over `]⊥, t]`. It vanishes at `⊥`, and the
  value of the integrand at `⊥` plays no role.
- **Hypotheses of the theorems.** The definitions `IsSemimartingale`, `stochIntegral`,
  `TendstoEmery`, `IsSemimartIntegrable`, `semimartIntegral`, `semimartQuadVariation` and
  `semimartTraceQuadVariation` need no hypothesis on `𝓕` or `P`. Those built from the Doob–Meyer
  decomposition or from orthogonal projections in `ℳ²` (`predQuadVariation`,
  `IsDecompositionIntegrable`, `continuousPart`, `localContinuousPart`, `semimartContinuousPart`)
  take a finite measure and the usual conditions as instance arguments. Unlike in
  GeneralTheoryOfProcesses, the theorems of this roadmap assume a finite measure and the usual
  conditions `[𝓕.IsRightContinuous] [𝓕.IsComplete P]` unless they say otherwise.
- **Examples.** The Checks and the illustrative examples are on probability spaces unless they say
  otherwise: for `P = 0` every process is a good integrator and every predictable process is in
  `L(X)`.
- **Notation.** `V ●[B] X` is the elementary integral (GeneralTheoryOfProcesses §1.12).
  `V ●[B; 𝓕, P] X` is the integral on `L(X)` (`semimartIntegral`, §5.3), and `V ●[𝓕, P] X` its
  case of real integrands. `⟨M⟩` is the predictable quadratic variation, `[X]` the quadratic
  variation and `[[X]]` the tensor quadratic variation. The Lean names in the target lists
  are proposed names; only the declarations of the two `Suggested.lean` files and of the pinned
  Mathlib and Tau Ceti exist.

## Layer 1: Martingale transforms and density

Simple processes and their elementary integral are GeneralTheoryOfProcesses §1.12: a simple process
is a finite sum of indicators of predictable rectangles `(s, t] × A`, `A ∈ 𝓕_s`, with bounded
strongly measurable heights in a normed space `E`, plus a value at `⊥`, and its elementary integral
against `X`, paired by a continuous bilinear map `B : E →L[ℝ] F →L[ℝ] G`, is the finite sum
`Σ B(v, X_{t∧b} − X_{t∧a})`. The integrals of Layers 2, 4 and 5 extend it. This layer proves that
it is a martingale transform (of martingales, and of submartingales for nonnegative real
integrands), computes its jumps, identifies it with the pathwise Stieltjes integral against
processes of finite variation, replaces Tau Ceti's grid-based elementary integrands by simple
processes, and proves that simple processes are dense in the `L²` space of predictable processes
for every finite measure on `ι × Ω`.

### 1.1 Martingale transforms and jumps

The elementary integral (GeneralTheoryOfProcesses §1.12) against a martingale is a martingale, for
any continuous bilinear map `B : E →L[ℝ] F →L[ℝ] G` with `F` and `G` complete and any linearly
ordered index with a bottom element; against a real submartingale, the integral of a nonnegative
simple process is a submartingale. Conversely, an adapted integrable real process is a martingale
exactly when all its elementary integrals are centered. The jumps of the elementary integral are
`B(V, ΔX)`, with the jump convention of the conventions (on `ℕ`, `ΔX_n = X_n − X_{n−1}`). Against
a process of finite variation, the elementary integral is the pathwise Stieltjes integral of
GeneralTheoryOfProcesses §4.3.

**Targets.**

1. A finite sum of martingales is a martingale (`Martingale.finsetSum`; `ι` a preorder, `E`
   complete). **One-step transform**: for a martingale `X` with values in a Banach space `F`, a
   σ-finite filtration, `s ≤ t`, a bounded `𝓕_s`-strongly measurable `v` with values in `E` and
   `B : E →L[ℝ] F →L[ℝ] G` with `G` complete, the process `i ↦ B(v, X_{t ∧ i} − X_{s ∧ i})` is a
   martingale (`Martingale.bilin_sub_min`).
2. **The elementary integral of a martingale is a martingale** (Métivier §16 and 23.8): for
   `F`, `G` complete, a σ-finite filtration and a martingale `X`, `V ●[B] X` is a martingale for
   every simple process `V` (`SimpleProcess.martingale_integral`).
3. For a real submartingale `X`: `X` stopped at a constant time is a submartingale
   (`Submartingale.stoppedProcess_const`); finite sums of submartingales are submartingales
   (`Submartingale.finsetSum`); for `s ≤ t` and a bounded `𝓕_s`-measurable `v ≥ 0`,
   `i ↦ v (X_{t ∧ i} − X_{s ∧ i})` is a submartingale (`Submartingale.mul_sub_min`); the integral
   `V ● X` of a simple process whose heights are all `≥ 0` is a submartingale
   (`SimpleProcess.submartingale_integral`; Métivier §8).
4. **Characterization of martingales** (Métivier §16, He–Wang–Yan Chapter II): an adapted real
   process with integrable values, for a σ-finite filtration, is a martingale if and only if
   `E[(V ● X)_t] = 0` for every real simple process `V` and every `t`
   (`martingale_iff_integral_integral_eq_zero`). It suffices to test the indicators
   `1_{(s, t] × A}`, `A ∈ 𝓕_s`.
5. **Jumps** (index conditionally complete with the order topology): if the path of `X` has a left
   limit at `t`, then `Δ(V ●[B] X)_t = B(V_t, ΔX_t)` (`SimpleProcess.jump_integral`) and the path of
   `V ●[B] X` has a left limit at `t` (`exists_tendsto_nhdsLT_integral`).
6. *Path regularity and integrability.* If `X` has càdlàg paths, so does `V ●[B] X`
   (`SimpleProcess.isCadlag_integral`); if `X` has continuous paths, so does `V ●[B] X`; if every
   `X_t` is in `L^p(P)`, so is every `(V ●[B] X)_t` (`memLp_integral_apply` for `p = 2`).
7. **Agreement with the Stieltjes integral**: for a process `A` of finite variation with values in a
   Banach space `F` (`HasFiniteVariation`) and `G` complete, the Stieltjes integral process of a
   simple process `V` against `A` is its elementary integral, `∫ B(V, dA) = V ●[B] A`; the value
   of `V` at `⊥` does not contribute (`stieltjesIntegralProcess_simpleProcess`).
8. **Refactoring target: Tau Ceti's elementary integrands.** Tau Ceti's
   `TauCeti.ElementaryIntegrand` (module `TauCeti.Probability.StochasticIntegral.Elementary`) is
   the special case of real heights on a finite nondecreasing grid in `ℝ≥0`, with value `0` at
   time `0` and integral delegated to `TauCeti.Finance.simpleGains`. It is replaced by
   `SimpleProcess ℝ 𝓕` with the real elementary integral `V ● X`, with no alias. Delete the
   structure `ElementaryIntegrand` (fields `n`, `grid`, `monotone_grid`, `height`,
   `measurable_height`, `bounded_height`) and its API: `ElementaryIntegrand.dates`, `positions`,
   `toProcess`, `integral`, `ofTotal`, `single`, the `Zero` and `SMul` instances,
   `isStronglyPredictable`, `exists_bound_toProcess`, `toProcess_zero`, `integral_zero`,
   `integral_of_le`, `integral_of_ge`, `integral_congr_of_ae_eq_nnvolume`, `continuous_integral`,
   `stronglyAdapted_integral`, `martingale_integral`, `memLp_integral`, and their `simp` lemmas
   (`n_ofTotal`, `grid_ofTotal`, `toProcess_def`, `integral_def`, `toProcess_eq_simpleHolding`,
   `integral_eq_simpleGains`, …). `ofTotal` becomes `SimpleProcess.ofGridSeq` of
   GeneralTheoryOfProcesses §1.12, whose identities `⇑(ofGridSeq τ n a) = simpleHolding τ n a` and
   `ofGridSeq τ n a ● X = simpleGains τ n a X` replace `toProcess_eq_simpleHolding` and
   `integral_eq_simpleGains`; the other facts are instances of the simple-process API of
   GeneralTheoryOfProcesses §1.12 and of this section. Restate on simple processes the users
   (names below other than `TauCeti.ElementaryIntegrand.isItoIntegral` are in the namespace
   `TauCeti.Probability`): `SimpleHoldingApprox` (its field `elem`) and
   `IsFilteredPreBrownianReal.exists_simpleHoldingApprox` (module
   `TauCeti.Probability.BrownianMotion.Integral.Simple`); `TauCeti.ElementaryIntegrand.isItoIntegral`,
   `IsItoIntegral.exists_elementaryIntegrand_approx` and
   `isItoIntegral_iff_exists_elementaryIntegrand_approx` (module
   `TauCeti.Probability.BrownianMotion.Integral.Ito.Basic`; named with `simpleProcess` in place of
   `elementaryIntegrand`); and the proofs of `IsItoIntegral.ae_eq_l2Integral` and
   `IsFilteredPreBrownianReal.isItoIntegral_iff_ae_eq_l2Integral` (module
   `TauCeti.Probability.BrownianMotion.Integral.Ito.Isometry`) and of the module
   `TauCeti.Probability.BrownianMotion.Integral.Ito.L2`, which rewrite through
   `ElementaryIntegrand.toProcess_eq_simpleHolding` and `ElementaryIntegrand.integral_eq_simpleGains`.

*Route.* Target 1: after `s` the conditional expectation of `B(v, Y_j)` given `𝓕_i` is
`B(v, E[Y_j | 𝓕_i])` by the bilinear pull-out property (Mathlib
`condExp_bilin_of_stronglyMeasurable_left`); before `s` both sides vanish, using the tower property
through `𝓕_s`. Target 2 is Target 1 summed over the intervals of `V`. Target 4: the direct
implication is Target 2 and the value `0` at `⊥`; for the converse, test `1_{(s, t] × A}` and use
the expectation of the integral of an indicator, `E[(1_{(s, t] × A} ● X)_u] = ∫_A (X_{t ∧ u} − X_{s ∧ u})`
(GeneralTheoryOfProcesses §1.12), to get `∫_A X_t = ∫_A X_s`. Target 5: each term is
`B(v, X_{b ∧ ·} − X_{a ∧ ·})`, whose jump at `t` is `1_{(a, b]}(t) B(v, ΔX_t)` (jump of a path
stopped at a constant time, GeneralTheoryOfProcesses §0.2). Target 7: the Stieltjes integral of
`1_{⊥} v₀ + Σ 1_{(a, b]} v` is the finite sum of the `B(v, A_{b ∧ t} − A_{a ∧ t})`, since the
Stieltjes measure of a right-continuous path does not charge `⊥`.

*Needs:* GeneralTheoryOfProcesses §0.2, §1.12, §2.1, §4.2, §4.3; Mathlib `MeasureTheory.Martingale`,
`MeasureTheory.Submartingale`, `MeasureTheory.condExp_bilin_of_stronglyMeasurable_left`,
`MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`; Tau Ceti
`TauCeti.Probability.StochasticIntegral.Elementary`,
`TauCeti.Probability.BrownianMotion.Integral.Simple`,
`TauCeti.Probability.BrownianMotion.Integral.Ito.Basic`,
`TauCeti.Probability.BrownianMotion.Integral.Ito.Isometry`,
`TauCeti.Probability.BrownianMotion.Integral.Ito.L2`.

**Checks.**

- On `ℕ`, `Δ(V ● X)_n = V_n (X_n − X_{n−1})` for every real `X`: the jump at
  `n` is the increment from the predecessor, not `0` as the topological left limit on the discrete
  space `ℕ` would give.
- On `ℕ`, Target 3 applied to `ofNat ξ n` with `0 ≤ ξ ≤ R` recovers Mathlib's discrete
  submartingale transform `MeasureTheory.Submartingale.sum_mul_sub`.
- On `ℝ≥0`, for `X = 1_{[1, ∞)}` (deterministic) and `V = 1_{(0, 1]}`, `(V ● X)_t = 1_{t ≥ 1}`
  jumps by `1 = V_1 ΔX_1` at `t = 1`; for `V = 1_{(1, 2]}` the integral is `0`: the interval
  `(1, 2]` does not see the jump at its left endpoint.

### 1.2 Density of simple processes

The integrands of the isometric integral of §2.3 are the predictable processes that are square
integrable for a measure on `ι × Ω`. This section defines that `L²` space for any measure `ν` on
`ι × Ω` and proves that simple processes are dense in it when `ν` is finite, for integrands with
values in any normed space: only strong measurability is used.

**Definitions.**

- `L2Predictable E 𝓕 ν`: for a measure `ν` on `ι × Ω` (product σ-algebra, `ι` with its Borel
  σ-algebra), the space `L²(ι × Ω, 𝒫, ν|_𝒫; E)`, where `𝒫` is the predictable σ-algebra and
  `ν|_𝒫` the restriction (trim) of `ν` to `𝒫` (Mathlib `MeasureTheory.Lp` of
  `ν.trim 𝓕.predictable_le_prod`).
- `IsStronglyPredictable.toL2Predictable hV hV_mem`: the class of a strongly predictable process
  `V` with `(t, ω) ↦ V_t(ω)` in `L²(ν)`.
- `SimpleProcess.toL2Predictable E 𝓕 ν`, for `ν` finite: the linear map sending a simple process
  to its class in `L2Predictable E 𝓕 ν`.

**Targets.**

1. A strongly predictable process in `L²(ν)` is in `L²(ν|_𝒫)`, and the norm of its class is its
   `L²(ν)` norm (`IsStronglyPredictable.memLp_trim`, `norm_toL2Predictable`).
2. The indicator `1_R c` of a predictable rectangle `R`, and of a finite union of predictable
   rectangles, is (the process of) a simple process
   (`SimpleProcess.exists_eq_indicator_of_mem_predictableRectangles`, `exists_eq_indicator_sUnion`,
   `exists_eq_indicator_of_mem_supClosure`).
3. Every simple process is in `L²(ν)` for a finite `ν` (`SimpleProcess.memLp_two`).
4. **Density** (Métivier §20): for a finite measure `ν` on `ι × Ω` and `atTop` countably generated
   on `ι` (a Mathlib instance on separable linear orders, so true for every index of the
   conventions), the simple processes are dense in
   `L2Predictable E 𝓕 ν`, for every real normed space `E`
   (`SimpleProcess.denseRange_toL2Predictable`).

*Route.* The predictable rectangles `{⊥} × A` (`A ∈ 𝓕_⊥`) and `(s, t] × A` (`A ∈ 𝓕_s`) form a
semiring of sets (GeneralTheoryOfProcesses §1.2) that generates `𝒫` (Tau Ceti
`MeasureTheory.Filtration.predictable_eq_generateFrom_elementarySets`, for the same family under
the name `elementarySets`) and covers `ι × Ω` up to a countable union. A predictable set is
approximated in `ν|_𝒫`-measure by finite unions of rectangles (Mathlib
`MeasureTheory.exists_measure_symmDiff_lt_of_generateFrom_isSetSemiring`), so `1_C c` is
approximated by simple processes (Target 2); `MemLp.induction_dense` extends the approximation
from the indicators `1_C c` of predictable sets `C` to all of `L²`, using only that the
approximated process is strongly measurable.

*Needs:* GeneralTheoryOfProcesses §1.2, §1.12; Mathlib `MeasureTheory.Lp`,
`MeasureTheory.Measure.trim`, `MeasureTheory.MemLp.induction_dense`,
`MeasureTheory.exists_measure_symmDiff_lt_of_generateFrom_isSetSemiring`; Tau Ceti
`TauCeti.Probability.Process.Predictable.Basic`, `TauCeti.Probability.Process.ElementaryDensity`.

Tau Ceti proves the real case of Target 4 in the form of a dense span of indicators of elementary
sets, for every predictable measure finite on elementary sets
(`MeasureTheory.Filtration.topologicalClosure_span_indicatorConstLp_elementarySets_eq_top`).

**Checks.**

- Target 4 holds on `ℕ` and on `ℝ≥0` with no hypothesis beyond the finiteness of `ν`: `atTop` is
  countably generated on both.
- On `ℕ` with `ν = (Σ_{n ≤ N} δ_n) ⊗ P`, `L2Predictable ℝ 𝓕 ν` is the space of sequences
  `(V_0, …, V_N)` with `V_0 ∈ L²(𝓕_0)`, `V_n ∈ L²(𝓕_{n−1})` for `n ≥ 1`, and Target 4 is the
  density of bounded random variables in each `L²(𝓕_k)`.

## Layer 2: Square-integrable martingales

This layer builds the Hilbert space `ℳ²` of square-integrable martingales with values in a Hilbert
space, the predictable quadratic variation `⟨M⟩` and covariation `⟨M, N⟩`, the isometric integral
`V·M` of `L²(⟨M⟩)` integrands, the orthogonal decomposition `ℳ² = ℳ²_c ⊕ ℳ²_d` into martingales
without jumps and purely discontinuous ones, the structure of the jumps at predictable times, and
the maximal inequalities strictly before a stopping time (Métivier §§16–23, He–Wang–Yan Chapter
VI). Values are real Banach spaces with the Radon–Nikodym property where only the terminal value
is used, and Hilbert spaces as soon as an inner product enters. The predicates
`IsSquareIntegrable` (a martingale with càdlàg paths bounded in `L²`) and
`IsLocallySquareIntegrable` (`ℳ²_loc`) are those of GeneralTheoryOfProcesses §2.6.

### 2.1 The Hilbert space of square-integrable martingales

A square-integrable martingale with values in a space with the Radon–Nikodym property converges
almost surely and in `L²` to a terminal value `X_∞`, and `X_t = E[X_∞ | 𝓕_t]`. Modulo
indistinguishability, `X ↦ X_∞` is a linear injection into `L²(P)`, which defines the norm of
`ℳ²`; for Hilbert values it is an isometric isomorphism onto `L²(𝓕_∞)`, so that `ℳ²` is a Hilbert
space. The index is second countable (as every index of the conventions); `P` is finite.

**Definitions.**

- `AEStronglyAdapted X 𝓕 P`: `X` is indistinguishable from a strongly adapted process.
- `AEEqProcess` (notation `Ω →ₚ[P, 𝓕] E`): the quotient of the a.e. strongly adapted processes by
  indistinguishability (`X ≡ᵐ[P] Y`: almost surely `X_t = Y_t` for all `t`), with the class map
  `AEEqProcess.mk` and a representative `AEEqProcess.cast` that is strongly adapted (and constant
  when the class has a constant representative). Addition, negation, subtraction and scalar
  multiplication act on representatives, which makes it a module over the scalars of `E`.
- `IsAESquareIntegrable X 𝓕 P`: `X` is indistinguishable from a process `Y` with
  `IsSquareIntegrable Y 𝓕 P`.
- `squareIntegrableSubmodule E P 𝓕`: the submodule of `Ω →ₚ[P, 𝓕] E` of the classes of
  a.e. square-integrable processes; `SquareIntegrable E P 𝓕` (`ℳ²(E)`): that submodule as a type,
  with `SquareIntegrable.mk X hX` the class of `X` and a coercion `SquareIntegrable.out` choosing a
  representative that satisfies `IsSquareIntegrable` (càdlàg for every `ω`).
- `SquareIntegrable.toL2 E P 𝓕` (`E` with the Radon–Nikodym property): the linear map
  `X ↦ [X_∞] ∈ L²(P; E)`, where `X_∞ = 𝓕.limitProcess X P` is the almost sure limit of
  GeneralTheoryOfProcesses §2.3. The norm of `ℳ²(E)` is induced by `toL2`
  (`NormedAddCommGroup.induced`), and for a Hilbert space `E` the inner product is
  `⟪X, Y⟫ = E⟪X_∞, Y_∞⟫` (`InnerProductSpace.induced`).
- `SquareIntegrable.toL2Isom` (usual conditions, Hilbert `E`): the linear isometry equivalence
  `ℳ²(E) ≃ L²(⨆_t 𝓕_t; E)` (Mathlib `MeasureTheory.lpMeas`), `X ↦ X_∞`, with inverse `ξ ↦` the
  càdlàg modification of `t ↦ E[ξ | 𝓕_t]`.
- `SquareIntegrable.stop hτ` (Hilbert `E`): stopping at a stopping time `τ`, `X ↦ [X^τ]`, as a
  continuous linear map of norm at most `1` on `ℳ²(E)`.

**Targets.**

1. *Algebra.* The algebra of `IsSquareIntegrable` is GeneralTheoryOfProcesses §2.6. For complete
   `E`, `IsAESquareIntegrable` is stable under sums, scalar multiples, negation and differences,
   and contains the constants (`IsAESquareIntegrable.add`, `smul`, `neg`, `sub`, `const`); it is
   invariant under indistinguishability (`IsAESquareIntegrable.congr`). An a.e.
   square-integrable process is a.e. strongly adapted and uniformly integrable
   (`IsAESquareIntegrable.aestronglyAdapted`, `uniformIntegrable`). Two processes with almost
   surely right-continuous paths that are modifications of each other are indistinguishable
   (`indistinguishable_of_modification'`).
2. **Terminal value** (`E` with the Radon–Nikodym property): for `X ∈ ℳ²`, almost surely
   `X_t → X_∞` as `t → ∞` (`IsSquareIntegrable.ae_tendsto_limitProcess`), `X_∞ ∈ L²`
   (`memLp_limitProcess`), `sup_t ‖X_t‖_2 = ‖X_∞‖_2` (`iSup_eLpNorm_eq_eLpNorm_limitProcess`),
   `‖X_t − X_∞‖_2 → 0` (`tendsto_eLpNorm_two_limitProcess`), `X_t = E[X_∞ | 𝓕_t]` and, at every
   stopping time `τ`, `X_τ = E[X_∞ | 𝓕_τ]` with `X_τ = X_∞` on `{τ = ∞}`
   (`condExp_limitProcess_ae_eq`, `condExp_limitProcess_ae_eq'`); the terminal value is additive
   (`limitProcess_add`, `limitProcess_sub`); and the same statements for `IsAESquareIntegrable`.
   Conversely, a uniformly integrable càdlàg martingale whose terminal value is in `L²` is in `ℳ²`
   (`isSquareIntegrable_of_limitProcess`).
3. **Doob's `L²` inequality**: for `X ∈ ℳ²`, `E (sup_t ‖X_t‖)² ≤ 4 E‖X_∞‖²`
   (`IsSquareIntegrable.lintegral_iSup_sq_le`, `integral_iSup_norm_rpow_rpow_inv_le_limitProcess`,
   `lintegral_iSup_sq_lt_top`).
4. **Stopping**: for `X ∈ ℳ²` and a stopping time `τ`, `X^τ ∈ ℳ²` with terminal value `X_τ`
   (`IsSquareIntegrable.stoppedProcess`, `limitProcess_stoppedProcess`), `X_τ ∈ L²`
   (`memLp_two_stoppedValue'`), `‖X^τ_t‖_2 ≤ ‖X_t‖_2` (`eLpNorm_stoppedProcess_le`), and
   `‖[X^τ]‖ ≤ ‖[X]‖` in `ℳ²` (`norm_mk_stoppedProcess_le`); for Hilbert values,
   `SquareIntegrable.stop` is a continuous linear map of norm at most `1` with
   `stop hτ [X] = [X^τ]` (`stop_mk`, `coe_stop`, `enorm_eq_iSup`).
5. **The normed space `ℳ²`** (`E` with the Radon–Nikodym property): `toL2` is injective
   (`SquareIntegrable.injective_toL2`); `‖X‖ = ‖X_∞‖_2 = sup_t ‖X_t‖_2`
   (`norm_def`, `enorm_def`, `enorm_eq_iSup`, `enorm_mk`); the image of an element of `ℳ²` by a
   continuous linear map between Banach spaces is in `ℳ²`
   (`IsSquareIntegrable.continuousLinearMap_comp`).
6. **The Hilbert space `ℳ²`** (Hilbert `E`, usual conditions): `⟪X, Y⟫ = E⟪X_∞, Y_∞⟫`
   (`SquareIntegrable.inner_def`, `IsAESquareIntegrable.inner_limitProcess_eq`); for
   `ξ ∈ L²(P)`, the càdlàg modification of `t ↦ E[ξ | 𝓕_t]` is in `ℳ²`
   (`isSquareIntegrable_cadlagModif_condExp`); `toL2Isom` is a linear isometry equivalence onto
   `L²(⨆_t 𝓕_t)`; **`ℳ²(E)` is complete** (`instCompleteSpaceSquareIntegrable`), hence a Hilbert
   space.

*Route.* Target 2 is the convergence of uniformly integrable right-continuous martingales with
values in a space with the Radon–Nikodym property (GeneralTheoryOfProcesses §2.3), applied with
the uniform integrability that the `L²` bound gives; the `L²` convergence follows by dominated
convergence with the dominating function `(2 sup_t ‖X_t‖)²` of Target 3. Target 3 is Doob's `L^p`
inequality (GeneralTheoryOfProcesses §2.1) at `p = 2`. Target 4: the stopped value `X_τ` is the
conditional expectation of `X_∞` given `𝓕_τ` (GeneralTheoryOfProcesses §2.3, discrete
approximation of `τ`), so `‖X^τ_t‖_2 ≤ ‖X_∞‖_2`. Target 5: if `X_∞ = 0` then every `X_t = 0` a.s.,
and two right-continuous modifications agree on a countable dense set and at the right-isolated
points, which are countable, hence everywhere. Target 6: the inverse of `toL2Isom` is the càdlàg
modification of the closed martingale `E[ξ | 𝓕_t]` (GeneralTheoryOfProcesses §2.4), which
converges a.s. to `ξ` when `ξ` is `⨆_t 𝓕_t`-measurable (GeneralTheoryOfProcesses §2.3);
completeness is transported from `lpMeas`.

*Needs:* GeneralTheoryOfProcesses §0.1, §1.1, §§2.1–2.4, §2.6; Mathlib
`ProbabilityTheory.Indistinguishable`, `MeasureTheory.lpMeas`, `NormedAddCommGroup.induced`,
`InnerProductSpace.induced`.

Tau Ceti has no space of square-integrable martingales; Mathlib's `MeasureTheory.Filtration.limitProcess`
is the terminal value used here.

**Checks.**

- On an index with a top element (`Fin (n + 1)`, a closed interval `[0, T]`), `X_∞ = X_⊤` and
  `toL2Isom` identifies `ℳ²(E)` with `L²(𝓕_⊤; E)`: the norm is `‖X_⊤‖_2`.
- On `ℕ`, every path is càdlàg, so `ℳ²` is the space of martingales bounded in `L²` up to
  indistinguishability, and `‖X‖² = lim_n E‖X_n‖²`.
- A process indistinguishable from `X ∈ ℳ²` but with a path without left limits for some `ω` (on a
  null set) satisfies `IsAESquareIntegrable` and not `IsSquareIntegrable`; it defines the same
  element of `ℳ²`, whose coercion returns a càdlàg representative.

### 2.2 The predictable quadratic variation

For a locally square-integrable process `X` with càdlàg paths, `‖X‖²` is a local submartingale and
its local Doob–Meyer decomposition (GeneralTheoryOfProcesses §3.4) defines the predictable
quadratic variation `⟨X⟩`: the unique predictable increasing process starting at `0` such that
`‖X‖² − ⟨X⟩` is a local martingale. For Hilbert values, the conditional second moment of an
increment of `X` is the conditional increment of `⟨X⟩`, the covariation `⟨X, Y⟩` defined by
polarization is the compensator of `⟪X, Y⟫`, and the Kunita–Watanabe inequality holds. Index of the
conventions, `P` finite, usual conditions.

**Definitions.**

- `predQuadVariation X P 𝓕` (notation `⟨X; P, 𝓕⟩ₘ`, written `⟨X⟩`), for `X` with values in a
  Banach space `E`: if `IsLocallySquareIntegrable X 𝓕 P` and every path of `X` is càdlàg, the
  predictable part `IsLocalSubmartingale.predictablePart` of the local Doob–Meyer decomposition of
  the real local submartingale `t ↦ ‖X_t‖²`; the process `0` otherwise.
- `predQuadCovariation X Y P 𝓕` (notation `⟨X, Y; P, 𝓕⟩ₘ`, written `⟨X, Y⟩`):
  `(⟨X + Y⟩ − ⟨X⟩ − ⟨Y⟩) / 2`.
- `predQuadVariationMeasure X P 𝓕`: the Doléans measure of `⟨X⟩`
  (`doleansMeasureOfMono P ⟨X⟩`, GeneralTheoryOfProcesses §3.3), the measure
  `C ↦ E ∫ 1_C(t, ω) d⟨X⟩_t(ω)` on `ι × Ω`; it does not charge `{⊥} × Ω`.

**Targets.**

1. *Basic properties* (`E` Banach): `⟨X⟩` is strongly predictable, has càdlàg nondecreasing
   nonnegative paths, vanishes at `⊥`, and has locally integrable supremum
   (`isStronglyPredictable_predQuadVariation`, `isCadlag_predQuadVariation`,
   `monotone_predQuadVariation`, `predQuadVariation_nonneg`, `predQuadVariation_bot`,
   `hasLocallyIntegrableSup_predQuadVariation`); it is `0` when `X` is not in `ℳ²_loc` or not
   càdlàg (`predQuadVariation_of_not_isLocallySquareIntegrable`, `predQuadVariation_of_not_cadlag`);
   `⟨0⟩ = 0` (`ae_predQuadVariation_zero`); for Hilbert values, if `X ∈ ℳ²_loc` has càdlàg paths
   and `Y` is adapted with càdlàg paths and indistinguishable from `X`, then `⟨Y⟩ ≡ ⟨X⟩`
   (`predQuadVariation_congr`).
2. **Compensator of `‖X‖²`**: for `X ∈ ℳ²_loc` with càdlàg paths, `‖X‖² − ⟨X⟩` is a local
   martingale (`isLocalMartingale_sq_norm_sub_predQuadVariation`), and **uniqueness**: any strongly
   predictable `A` with right-continuous nondecreasing paths, locally integrable supremum, `A_⊥ = 0`
   a.s. and `‖X‖² − A` a local martingale is indistinguishable from `⟨X⟩`
   (`predQuadVariation_eq_of_isLocalMartingale`).
3. *Operations* (the vector space `ℳ²_loc`, its images by continuous linear maps, constants and
   stopped processes are GeneralTheoryOfProcesses §2.6). `⟨cX⟩ = c²⟨X⟩` (`predQuadVariation_const_smul`);
   `⟨L ∘ X⟩ = ⟨X⟩` for a linear isometry `L` (`predQuadVariation_linearIsometry_comp`); stopping:
   `⟨1_{τ > ⊥} X^τ⟩ = 1_{τ > ⊥} ⟨X⟩^τ` (`predQuadVariation_stopIndicator`) and, for adapted `X`,
   `⟨X^τ⟩ = ⟨X⟩^τ` (`predQuadVariation_stoppedProcess`), all up to indistinguishability.
4. **The `ℳ²` case** (`E` Banach): for `X ∈ ℳ²`, `‖X‖²` is of class D (`isClassD_sq_norm`,
   `isClassD_pow_two` for real `X`); there is a martingale `N` with `‖X‖² = N + ⟨X⟩`
   (`exists_martingale_sq_norm_eq_add_predQuadVariation`); `‖X‖² − ⟨X⟩` is a uniformly integrable
   martingale of class D (`martingale_sq_norm_sub_predQuadVariation`,
   `uniformIntegrable_sq_norm_sub_predQuadVariation`, `isClassD_sq_norm_sub_predQuadVariation`);
   `⟨X⟩_t` is integrable, `E[1_A(⟨X⟩_t − ⟨X⟩_s)] = E[1_A(‖X_t‖² − ‖X_s‖²)]` for `A ∈ 𝓕_s`,
   `E⟨X⟩_t = E‖X_t‖² − E‖X_⊥‖²` and `E⟨X⟩_∞ < ∞` (`integrable_predQuadVariation`,
   `setIntegral_predQuadVariation_sub`, `integral_predQuadVariation`,
   `lintegral_iSup_predQuadVariation_lt_top`); and `E‖X_∞‖² = E⟨X⟩_∞` when `X_⊥ = 0`
   (`lintegral_enorm_limitProcess_sq_eq`).
5. *The Doléans measure of `⟨X⟩`*: `E ∫ f d⟨X⟩` formula for measurable `f ≥ 0`
   (`lintegral_predQuadVariationMeasure`); mass `E[1_A(⟨X⟩_b − ⟨X⟩_a)]` on `(a, b] × A`
   (`predQuadVariationMeasure_Ioc_prod`); finite when `E(⟨X⟩_t − ⟨X⟩_⊥)` is bounded, in
   particular for `X ∈ ℳ²` (`isFiniteMeasure_predQuadVariationMeasure`), with mass
   `E[1_A(‖X_t‖² − ‖X_s‖²)]` on `(s, t] × A`.
6. **Hilbert values** (Métivier 17.1–17.4, He–Wang–Yan Chapter VI §2): for a martingale `X` with
   square-integrable values in a Hilbert space and `s ≤ t`, `E[⟪X_s, X_t⟫ | 𝓕_s] = ‖X_s‖²` and
   `E‖X_t‖² = E‖X_s‖² + E‖X_t − X_s‖²` (`Martingale.condExp_inner`,
   `Martingale.integral_norm_sq_eq_add`); for `X ∈ ℳ²`,
   `E[‖X_t − X_s‖² | 𝓕_s] = E[⟨X⟩_t − ⟨X⟩_s | 𝓕_s]` (`IsSquareIntegrable.condExp_norm_sub_sq`), in
   integrated forms over `A ∈ 𝓕_s` and against a bounded `𝓕_s`-measurable `g`
   (`setIntegral_norm_sub_sq`, `integral_mul_norm_sub_sq`), and the Doléans measure gives mass
   `E[1_A ‖X_t − X_s‖²]` to `(s, t] × A` (`predQuadVariationMeasure_Ioc_prod_eq_norm_sub_sq`).
7. **Covariation** (Hilbert values, `X`, `Y ∈ ℳ²_loc` with càdlàg paths): `⟨X, Y⟩` is predictable,
   càdlàg, with locally integrable supremum and paths of locally bounded variation, vanishes at `⊥`,
   is symmetric, and `⟨X, X⟩ = ⟨X⟩` (`isStronglyPredictable_predQuadCovariation`,
   `isCadlag_predQuadCovariation`, `hasLocallyIntegrableSup_predQuadCovariation`,
   `locallyBoundedVariationOn_predQuadCovariation`, `predQuadCovariation_bot`,
   `predQuadCovariation_comm`, `predQuadCovariation_self`); `⟪X, Y⟫ − ⟨X, Y⟩` is a local
   martingale (`isLocalMartingale_inner_sub_predQuadCovariation`), and a martingale when
   `X, Y ∈ ℳ²` (`IsSquareIntegrable.martingale_inner_sub_predQuadCovariation`); `⟨·, ·⟩` is
   bilinear up to indistinguishability (`predQuadCovariation_add_left`, `add_right`,
   `const_smul_left`, `const_smul_right`, `neg_left`, `neg_right`, `sub_left`, `sub_right`), and
   `⟨M + rN⟩ = ⟨M⟩ + 2r⟨M, N⟩ + r²⟨N⟩` (`predQuadVariation_add_smul`).
8. **Kunita–Watanabe inequality** (He–Wang–Yan Chapter VI §6, Métivier §18): almost surely, for all
   `s ≤ t`, `(⟨M, N⟩_t − ⟨M, N⟩_s)² ≤ (⟨M⟩_t − ⟨M⟩_s)(⟨N⟩_t − ⟨N⟩_s)`
   (`predQuadCovariation_sub_sq_le`), and almost surely, for all `T` and measurable `H, K ≥ 0`,
   `∫_{[⊥, T]} H K d|⟨M, N⟩| ≤ (∫_{[⊥, T]} H² d⟨M⟩)^{1/2} (∫_{[⊥, T]} K² d⟨N⟩)^{1/2}`, where
   `|⟨M, N⟩|` is the variation of the Stieltjes measure of the path of `⟨M, N⟩`
   (`lintegral_mul_variation_predQuadCovariation_le`). The deterministic statement behind it: for
   Stieltjes functions `f`, `h` and a right-continuous `g` of locally bounded variation with
   `(g_t − g_s)² ≤ (f_t − f_s)(h_t − h_s)` for `s ≤ t`,
   `∫ H K d|dg| ≤ (∫ H² df)^{1/2} (∫ K² dh)^{1/2}` on `[⊥, T]`
   (`lintegral_mul_variation_stieltjesMeasureIic_le`).
9. **Stopping and orthogonal increments** (Hilbert values, `M ∈ ℳ²`, stopping time `τ`):
   `⟪M − M^τ, M^τ⟫` is a martingale (`IsSquareIntegrable.martingale_inner_sub_stoppedProcess`);
   `⟨M − M^τ⟩ = ⟨M⟩ − ⟨M⟩^τ` (`predQuadVariation_sub_stoppedProcess`); the Doléans measure of
   `⟨M^τ⟩` is the restriction of that of `⟨M⟩` to `{(t, ω) : t ≤ τ(ω)}`
   (`predQuadVariationMeasure_stoppedProcess`; also for `1_{τ > ⊥} M^τ` and `M ∈ ℳ²_loc`,
   `IsLocallySquareIntegrable.predQuadVariationMeasure_stopIndicator`), and that of `⟨M − M^τ⟩` is
   the restriction to `{(t, ω) : τ(ω) < t}` (`predQuadVariationMeasure_sub_stoppedProcess`).

*Route.* Target 2: existence is GeneralTheoryOfProcesses §3.4 applied to the local submartingale
`‖X‖²` (GeneralTheoryOfProcesses §2.6); uniqueness is the local uniqueness of the Doob–Meyer
decomposition (GeneralTheoryOfProcesses §3.3). Target 3: the stopped candidates satisfy the
hypotheses of the uniqueness statement, because each property used there is stable under stopping
(GeneralTheoryOfProcesses §2.5). Target 4: by Doob's `L²` inequality `sup_t ‖X_t‖²` is integrable,
so `‖X‖²` is of class D and has a Doob–Meyer decomposition with a uniformly integrable martingale
part (GeneralTheoryOfProcesses §3.2), whose predictable part is `⟨X⟩` by Target 2. Target 6:
expand `‖X_t − X_s‖² = ‖X_t‖² − 2⟪X_s, X_t⟫ + ‖X_s‖²` and pull `X_s` out of the conditional
expectation of the inner product (Mathlib `condExp_bilin_of_stronglyMeasurable_left` with the inner
product). Target 7: `⟪X, Y⟫ = (‖X + Y‖² − ‖X‖² − ‖Y‖²)/2`; bilinearity compares differences of
compensators with the uniqueness statement for differences of predictable increasing processes
(GeneralTheoryOfProcesses §3.3, `indistinguishable_sub_of_isLocalMartingale`). Target 8: by
Target 7, `0 ≤ ⟨M + qN⟩_t − ⟨M + qN⟩_s` is a quadratic polynomial in `q`; take it for all rational
`q` on one null set and conclude by the discriminant; the integral form is the Cauchy–Schwarz
inequality for the signed measure `df + 2x dg + x² dh ≥ 0`. Target 9: `⟨M^τ⟩` and `⟨M⟩^τ` are
compensators of the same process; `⟨M − M^τ⟩ = ⟨M⟩ − ⟨M⟩^τ` because the cross term of
`‖M − M^τ‖² = ‖M‖² − 2⟪M − M^τ, M^τ⟫ − ‖M^τ‖²` is a martingale.

*Needs:* §2.1; GeneralTheoryOfProcesses §0.2, §0.3, §1.1, §1.2, §§2.5–2.7, §§3.2–3.4, §4.1, §4.6;
Mathlib `MeasureTheory.condExp_bilin_of_stronglyMeasurable_left`, `innerSL`,
`StieltjesFunction.measure`.

Tau Ceti has no space of square-integrable martingales and no predictable quadratic variation of a
general martingale. The orthogonality of increments of Target 6 rests on the vanishing of
`E⟪X_t − X_s, ξ⟫` for bounded `𝓕_s`-measurable `ξ`: `E⟪X_t − X_s, ξ⟫ = E⟪E[X_t − X_s | 𝓕_s], ξ⟫ = 0`
by Mathlib's `MeasureTheory.condExp_bilin_of_stronglyMeasurable_left` applied to `innerSL ℝ`.

**Checks.**

- On `ℕ`, for a martingale `X` with square-integrable values (it is in `ℳ²_loc`, localized by the
  constant times `n`), `⟨X⟩_n = Σ_{k < n} E[‖X_{k+1}‖² − ‖X_k‖² | 𝓕_k]` up to indistinguishability:
  `⟨X⟩` is Mathlib's `MeasureTheory.predictablePart` of the sequence `‖X_n‖²` (discrete Doob
  decomposition). For Hilbert values this is `Σ_{k < n} E[‖X_{k+1} − X_k‖² | 𝓕_k]`.
- Non-example telling `⟨X⟩` from the sum of squared increments: on `ℕ`, for
  `X_n = ξ_1 + … + ξ_n` with independent centered `ξ_k` of variance `1` and non-constant `|ξ_k|`,
  `⟨X⟩_n = n` is deterministic while `Σ_{k ≤ n} ξ_k²` is not.
- Targets 1, 4 and 6 apply verbatim on `ℕ` and on `ℝ≥0` (for instance
  `isStronglyPredictable_predQuadVariation`, `martingale_sq_norm_sub_predQuadVariation` and
  `condExp_norm_sub_sq` on both indices).

### 2.3 The isometric integral

For a square-integrable martingale `M` with values in a Hilbert space `F`, a continuous bilinear
map `B : E →L[ℝ] F →L[ℝ] G` into a Hilbert space `G`, and `E` any normed space, the elementary
integral `V ●[B] M` is in `ℳ²(G)` with `E‖(V ●[B] M)_t‖² ≤ ‖B‖² E ∫_{[⊥, t]} ‖V‖² d⟨M⟩`. By the
density of §1.2 it extends to a continuous linear map `V ↦ V·M` from `L²(⟨M⟩)` to `ℳ²(G)`, of norm
at most `‖B‖`, isometric when `‖B(v, x)‖ = ‖v‖ ‖x‖` (Métivier §18 and §§20–22). The extension
commutes with stopping. Index of the conventions, `P` finite, usual conditions.

**Definitions.**

- `L2M E M P 𝓕` (`L²(⟨M⟩)`): `L2Predictable E 𝓕 (predQuadVariationMeasure M P 𝓕)`, the predictable
  processes square integrable for the Doléans measure of `⟨M⟩`.
- `SimpleProcess.integralL2ₗ B hM`: `V ↦ [V ●[B] M]`, a linear map from simple processes to
  `SquareIntegrable G P 𝓕`.
- `stochasticIntegralL2 B hM : L2M E M P 𝓕 →L[ℝ] SquareIntegrable G P 𝓕`: the continuous extension
  of `integralL2ₗ` through the dense map `SimpleProcess.toL2Predictable` (Mathlib
  `LinearMap.extendOfNorm`).
- `L2M.stop E hM hτ : L2M E M P 𝓕 →L[ℝ] L2M E M^τ P 𝓕`, the map induced by the inequality between
  the Doléans measures of `⟨M^τ⟩` and `⟨M⟩`; the two `Lp` maps behind the stopping statements,
  `Lp.ofMeasureLE` (for `ν ≤ μ`, the map `L^p(μ) → L^p(ν)`) and `Lp.indicatorCLM` (multiplication
  by the indicator of a measurable set).

**Targets.**

1. The squared norm of a predictable `V` in `L2M` is `E ∫ ‖V_t‖² d⟨M⟩_t`
   (`IsStronglyPredictable.eLpNorm_two_trim_pow_eq_lintegral`); `L2M E M P 𝓕` is a Hilbert space
   when `E` is.
2. **Isometry inequality** (`F`, `G` Hilbert): for `M ∈ ℳ²(F)`, a simple `V` and every `t`,
   `E‖(V ●[B] M)_t‖² ≤ ‖B‖² E ∫_{[⊥, t]} ‖V_s‖² d⟨M⟩_s` (`SimpleProcess.lintegral_enorm_integral_sq_le`),
   with equality if `‖B(v, x)‖ = ‖v‖ ‖x‖` for all `v, x` (`lintegral_enorm_integral_sq_eq`; the
   **Itô isometry** for simple processes); `‖(V ●[B] M)_t‖_2 ≤ ‖B‖ ‖V‖_{L²(⟨M⟩)}`
   (`eLpNorm_integral_apply_le`).
3. `V ●[B] M ∈ ℳ²(G)` (`SimpleProcess.isSquareIntegrable_integral`); `integralL2ₗ` has norm at most
   `‖B‖` and is isometric under the equality condition (`norm_integralL2ₗ_le`, `norm_integralL2ₗ_eq`).
4. **The isometric integral**: `stochasticIntegralL2 B hM` agrees with the elementary integral on
   simple processes (`stochasticIntegralL2_toL2Predictable`), has operator norm at most `‖B‖`
   (`norm_stochasticIntegralL2_le`), and is an isometry if `‖B(v, x)‖ = ‖v‖ ‖x‖` for all `v, x`
   (`norm_stochasticIntegralL2_apply`; the **Itô isometry**).
5. **Stopping the integral**: for a stopping time `τ` and `V ∈ L2M`, `(V·M)^τ = V·M^τ`
   (`stochasticIntegralL2_stop`, `stoppedProcess_stochasticIntegralL2`) and
   `(V·M)^τ = (1_{]]⊥, τ]]} V)·M` (`stochasticIntegralL2_indicatorCLM`,
   `stoppedProcess_stochasticIntegralL2_eq_indicatorCLM`), and
   `‖V·M − (V·M)^τ‖ ≤ ‖B‖ ‖1_{]]τ, ∞[[} V‖_{L²(⟨M⟩)}` (`norm_stochasticIntegralL2_sub_stop_le`);
   `L2M.stop` sends the class of a simple process to its class (`L2M.stop_toL2Predictable`).

*Route.* Target 2 (Métivier 18.2): let `u₀ < … < u_m` be the endpoints of the intervals of `V`
together with `⊥` and `t`. On each `(u', u]` between consecutive points, the normal form of simple
processes (GeneralTheoryOfProcesses §1.12) gives `(V●M)_u − (V●M)_{u'} = B(V_u, M_u − M_{u'})`
with `V_u` `𝓕_{u'}`-measurable, so
`E‖B(V_u, M_u − M_{u'})‖² ≤ ‖B‖² E[‖V_u‖² ‖M_u − M_{u'}‖²] = ‖B‖² E ∫_{(u', u]} ‖V‖² d⟨M⟩` by
§2.2 Target 6 applied against `g = ‖V_u‖²`. The increments of the martingale `V●M` are
orthogonal, and an induction on the number of points sums the bounds; two-sided bounds
`c₁‖v‖‖x‖ ≤ ‖B(v, x)‖ ≤ c₂‖v‖‖x‖` give both the inequality and the equality case. Target 4:
`LinearMap.extendOfNorm` with
§1.2 Target 4 (the Doléans measure is finite by §2.2 Target 5). Target 5: the Doléans measure of
`⟨M^τ⟩` is the restriction of that of `⟨M⟩` to `{t ≤ τ}` (§2.2 Target 9); both sides of
`(V·M)^τ = V·M^τ` are continuous in `V` and agree on simple processes, where
`(V ●[B] M)^τ = V ●[B] M^τ` (GeneralTheoryOfProcesses §1.12); the second form follows from the
orthogonality of `M^τ` and `M − M^τ`.

*Needs:* §§1.1–1.2, §2.1, §2.2; GeneralTheoryOfProcesses §1.2, §1.12, §2.6, §3.3; Mathlib
`LinearMap.extendOfNorm`, `MeasureTheory.Lp`.

Tau Ceti's Brownian integral uses the finite-horizon measure `dt ⊗ P` trimmed to the predictable
σ-algebra (`MeasureTheory.Filtration.predictableMeasure`, module
`TauCeti.Probability.Process.Predictable.Measure`); for a Brownian motion `W`, `⟨W⟩_t = t`, and the
Doléans measure of `⟨W⟩` on `[⊥, T] × Ω`, trimmed to the predictable σ-algebra, is that measure.

**Checks.**

- On `ℕ`, for a real `M ∈ ℳ²` and `V = ofNat ξ n`, Target 2 with `B` the multiplication reads
  `E[(V ● M)_n²] = Σ_{k < n} E[ξ_{k+1}² (M_{k+1} − M_k)²]`, Tau Ceti's discrete isometry
  `MeasureTheory.Martingale.integral_sq_sum_mul_sub`.
- Non-example for the equality case: for `B : ℝ² × ℝ → ℝ`, `B(v, x) = v₁ x` (so `‖B‖ = 1`) and
  `V = (0, 1) 1_{(0, 1]}`, the integral is `0` while `‖V‖_{L²(⟨M⟩)} > 0` as soon as
  `E(⟨M⟩_1 − ⟨M⟩_0) > 0`: only the inequality holds.
- Taking `τ = ⊥` in Target 5 gives `(V·M)^⊥ = 0`, the integral vanishing at `⊥`.

### 2.4 Continuous and purely discontinuous martingales

A square-integrable martingale is *continuous* when its paths have no jumps, with the jump
convention of the conventions. The continuous ones form a closed subspace `ℳ²_c` of the Hilbert
space `ℳ²`; its orthogonal complement `ℳ²_d` is the space of purely discontinuous martingales.
Every `X ∈ ℳ²` decomposes uniquely as `X = Xᶜ + Xᵈ`, and the decomposition commutes with stopping.
Continuous and purely discontinuous martingales are strongly orthogonal (their inner product is a
martingale), which gives `⟨X⟩ = ⟨Xᶜ⟩ + ⟨Xᵈ⟩` (Métivier 17.1–17.5 and 20.1, He–Wang–Yan Chapter
VI §2). Hilbert values except where stated; `P` finite; the index is conditionally complete with
the order topology, and second countable where the closedness of `ℳ²_c` is used.

**Definitions.**

- `continuousSquareIntegrable E P 𝓕` (`ℳ²_c(E)`, `E` Banach): the submodule of
  `SquareIntegrable E P 𝓕` of the classes that contain a process `Y` with `IsSquareIntegrable Y`
  and `ΔY_t(ω) = 0` for every `t` and every `ω`.
- `IsAESquareIntegrable.toContinuous X hX`: for `hX : IsAESquareIntegrable X 𝓕 P`, with `Y` the
  square-integrable martingale indistinguishable from `X` that `hX` provides, the process equal to
  `Y_t(ω)` when the path `Y(ω)` has no jump, and to `0` otherwise.
- `IsPurelyDiscontinuous X 𝓕 P` (Hilbert `E`): `X` is a.e. square integrable and
  `E⟪X_∞, Y_∞⟫ = 0` for every a.e. square-integrable `Y` whose paths almost surely have no jumps.
- `continuousPart X 𝓕 P` (`Xᶜ`; Hilbert `E`, usual conditions): if `X` is a.e. square integrable,
  the coercion of the orthogonal projection (Mathlib `Submodule.starProjection`) of the class of
  `X` onto the closed subspace `ℳ²_c`; `0` otherwise. `discontinuousPart X 𝓕 P` (`Xᵈ`) is
  `X − Xᶜ`. `discontinuousSquareIntegrable E P 𝓕` (`ℳ²_d`) is the orthogonal complement
  `(ℳ²_c)ᗮ` (Mathlib `Submodule.orthogonal`).
- `IsStronglyOrthogonal M N 𝓕 P`: the real process `⟪M, N⟫` is a martingale.

**Targets.**

1. *Paths without jumps.* Stopping a path without jumps gives a path without jumps
   (`jump_stoppedProcess_eq_zero`). `toContinuous` has no jumps for every `ω` and càdlàg paths
   (`jump_toContinuous_eq_zero`, `isCadlag_toContinuous`); if the paths of `X` almost surely have
   no jumps, `toContinuous` is indistinguishable from `X` (`indist_toContinuous`) and, for a
   complete filtration, is in `ℳ²` (`isSquareIntegrable_toContinuous`).
2. *`ℳ²_c`* (`E` Banach): it is a submodule; its elements have almost surely no jumps
   (`ae_jump_coe_eq_zero`); for a complete filtration, an element of `ℳ²` whose paths almost surely
   have no jumps is in `ℳ²_c` (`mem_continuousSquareIntegrable`,
   `IsAESquareIntegrable.mk_mem_continuousSquareIntegrable`).
3. **`ℳ²_c` is closed** (`E` with the Radon–Nikodym property, complete filtration): if
   `‖(Mₙ)_∞ − N_∞‖_2 → 0` for a.e. square-integrable `Mₙ`, `N`, a subsequence converges almost
   surely uniformly in `t` (`exists_subsequence_ae_tendsto_uniformly`), and `ℳ²_c` is a closed
   subset of `ℳ²` (instance `IsClosed`).
4. **The decomposition `X = Xᶜ + Xᵈ`** (usual conditions): `Xᶜ ∈ ℳ²` with almost surely no jumps,
   and depends only on the class of `X` (`isSquareIntegrable_continuousPart`,
   `ae_jump_continuousPart_eq_zero`, `continuousPart_congr`,
   `IsAESquareIntegrable.mk_continuousPart`); `Xᶜ + Xᵈ = X` (`continuousPart_add_discontinuousPart`);
   `Xᵈ` is purely discontinuous (`isPurelyDiscontinuous_discontinuousPart`); purely discontinuous
   martingales are exactly the elements of `ℳ²_d` (`mem_discontinuousSquareIntegrable`,
   `IsPurelyDiscontinuous.mk_mem_discontinuousSquareIntegrable`, `IsPurelyDiscontinuous.congr`).
   **Uniqueness**: if `Z ≡ X + Y` with `Z`, `X` a.e. square integrable, `X` without jumps and `Y`
   purely discontinuous, then `X ≡ Zᶜ` and `Y ≡ Zᵈ` (`indist_continuousPart`,
   `indist_discontinuousPart`). A purely discontinuous martingale vanishes at `⊥` almost surely and
   `Xᶜ_⊥ = X_⊥` (`IsPurelyDiscontinuous.ae_bot_eq_zero`, `continuousPart_bot_ae_eq`).
5. **Stopping** (stopping time `τ`): if `X` is purely discontinuous so is `X^τ`
   (`IsPurelyDiscontinuous.stoppedProcess`); `(X^τ)ᶜ ≡ (Xᶜ)^τ` and `(X^τ)ᵈ ≡ (Xᵈ)^τ`
   (`continuousPart_stoppedProcess`, `discontinuousPart_stoppedProcess`); for `N ∈ ℳ²` with
   `N_⊥ = 0`, `1_{σ > ⊥} (Nᶜ)^σ ≡ 1_{σ > ⊥} ((1_{σ > ⊥} N^σ)ᶜ)^σ` (`stopIndicator_continuousPart`),
   and `Nᶜ` is stopped at `ρ` when `N` is (`continuousPart_ae_eq_stopIndicator`); an adapted càdlàg
   process indistinguishable from an element of `ℳ²` is in `ℳ²` (`IsSquareIntegrable.congr`).
6. **Strong orthogonality**: it is symmetric (`IsStronglyOrthogonal.symm`); for `M, N ∈ ℳ²`, `M`
   and `N` are strongly orthogonal iff `⟨M, N⟩ = 0` up to indistinguishability (Métivier 17.4;
   `isStronglyOrthogonal_iff_predQuadCovariation`) iff `E⟪M_τ, N_τ⟫ = E⟪M_⊥, N_⊥⟫` for every
   bounded stopping time `τ` (`isStronglyOrthogonal_iff_forall_integral_inner_stoppedValue`;
   stopping times with two values suffice); strong orthogonality is stable under stopping
   (`IsStronglyOrthogonal.stoppedProcess`); strongly orthogonal `M`, `N` satisfy
   `⟪[M], [N]⟫ = E⟪M_⊥, N_⊥⟫` in `ℳ²`, hence are orthogonal when `E⟪M_⊥, N_⊥⟫ = 0`
   (`IsStronglyOrthogonal.inner_mk`, `inner_mk_eq_zero`). For `M, N ∈ ℳ²_loc` with `⟪M, N⟫` a local
   martingale, `⟨M, N⟩ = 0` and `⟨M + N⟩ = ⟨M⟩ + ⟨N⟩` (`predQuadCovariation_eq_zero_of_isLocalMartingale_inner`,
   `predQuadVariation_add_of_isLocalMartingale_inner`, `IsStronglyOrthogonal.predQuadVariation_add`).
   Supporting facts: `E⟪M_t, N_t⟫ → E⟪M_∞, N_∞⟫` (`IsSquareIntegrable.tendsto_integral_inner`);
   for bounded `τ`, `M_τ ∈ L²` is `𝓕_τ`-measurable and `E⟪M_τ, N_∞⟫ = E⟪M_τ, N_τ⟫`
   (`memLp_two_stoppedValue`, `stronglyMeasurable_stoppedValue`,
   `integral_inner_stoppedValue_limitProcess`).
7. **Continuous and purely discontinuous martingales are strongly orthogonal** (Métivier 17.5,
   He–Wang–Yan 6.17): for `M ∈ ℳ²` without jumps (almost surely) and `N` purely discontinuous,
   `⟪M, N⟫` is a martingale (`isStronglyOrthogonal_of_isPurelyDiscontinuous`); consequently
   `⟨X⟩ = ⟨Xᶜ⟩ + ⟨Xᵈ⟩` for `X ∈ ℳ²` (`predQuadVariation_eq_continuousPart_add_discontinuousPart`).

*Route.* Target 3: choose `φ` with `‖(M_{φ n})_∞ − N_∞‖_2 ≤ 2^{−n}`; by Doob's `L²` inequality (§2.1
Target 3) applied to `M_{φ n} − N`, `E Σ_n sup_t ‖M_{φ n, t} − N_t‖ < ∞`, so the series is almost
surely finite and `sup_t ‖M_{φ n, t} − N_t‖ → 0` almost surely; a uniform limit of paths without
jumps has no jumps (GeneralTheoryOfProcesses §0.2, `jump_eq_zero_of_tendstoUniformly`). Target 4:
`ℳ²` is a Hilbert space (§2.1) and `ℳ²_c` is closed, so the orthogonal projection exists and
`X − P_c X ∈ (ℳ²_c)ᗮ`; uniqueness is that of an orthogonal decomposition. Target 5: for `X` purely
discontinuous and `Y` without jumps,
`E⟪X^τ_∞, Y_∞⟫ = E⟪X_τ, Y_∞⟫ = E⟪X_τ, Y_τ⟫ = E⟪X_∞, Y^τ_∞⟫ = 0`, conditioning on `𝓕_τ` (§2.1 Target
2) and using that `Y^τ` has no jumps; the statements on `Xᶜ` follow from uniqueness. Target 6
(Métivier 17.4): `⟪M, N⟫ − ⟨M, N⟩` is a martingale (§2.2 Target 7), so `⟪M, N⟫` is a martingale iff
the predictable finite-variation process `⟨M, N⟩`, null at `⊥`, is a martingale, iff it vanishes
(GeneralTheoryOfProcesses §3.3); in the stopping-time criterion, one direction is optional sampling
for the martingale `⟪M, N⟫` (GeneralTheoryOfProcesses §2.1), and the other tests the two-valued
stopping times equal to `s` on `A` and to `t` off `A`, for `s ≤ t` and `A ∈ 𝓕_s`. Target 7: for
bounded `τ`, `E⟪M_τ, N_τ⟫ = E⟪(M^τ)_∞, N_∞⟫ = 0` since `M^τ` has no jumps and `N ⊥ ℳ²_c`; at `τ = ⊥`
this also gives `E⟪M_⊥, N_⊥⟫ = 0`; Target 6 concludes.

*Needs:* §1.1, §2.1, §2.2; GeneralTheoryOfProcesses §0.1, §0.2, §1.1, §2.1, §2.2, §2.6, §3.3;
Mathlib `Submodule.starProjection`, `Submodule.orthogonal`,
`Submodule.eq_starProjection_of_mem_orthogonal'`.

**Checks.**

- On `ℕ`, `ΔX_n = X_n − X_{n−1}`, so `ℳ²_c` is the space of martingales constant in time:
  `Xᶜ_n = X_0` and `Xᵈ = X − X_0`. A definition of `ℳ²_c` by continuity of paths would give
  `ℳ²_c = ℳ²` on `ℕ` (every path is continuous for the discrete topology) and `Xᵈ = 0`.
- On `ℝ≥0`, `ℳ²_c` contains the processes constant in time with `𝓕_0`-measurable square-integrable
  value, and a purely discontinuous martingale vanishes at `0` (Target 4): `ℳ²_d` is orthogonal to
  these constants.
- Orthogonality in `ℳ²` does not imply strong orthogonality: on `ℕ` with the natural filtration
  of independent centered `ξ_1, ξ_2` of variance `1`, let `M_n = ξ_1 1_{n ≥ 1} + ξ_2 1_{n ≥ 2}` and
  `N_n = ξ_1 1_{n ≥ 1} − ξ_2 1_{n ≥ 2}`. Then `E⟪M_∞, N_∞⟫ = E ξ_1² − E ξ_2² = 0`, while
  `⟨M, N⟩_1 = 1` and `E⟪M_1, N_1⟫ = 1 ≠ 0 = E⟪M_0, N_0⟫`. Conversely the constant martingales
  `M = N = c ≠ 0` are strongly orthogonal and not orthogonal: Target 6 needs `E⟪M_⊥, N_⊥⟫ = 0`.

### 2.5 Jumps at predictable times

A martingale does not jump in conditional mean at a predictable time `S`:
`E[ΔM_S 1_{S<∞} | 𝓕_{S−}] = 0`, and conversely a random variable `ξ` at a stopping time `S` with
this centering property defines the martingale `ξ 1_{[[S, ∞[[}` with a single jump
(GeneralTheoryOfProcesses §4.5). This section puts these single jumps in `ℳ²`: at times with
disjoint graphs, they are orthogonal in `ℳ²` and their series converge; summing the jumps of
`M ∈ ℳ²` at the predictable times that exhaust its predictable jumps splits off the *pure
jump-martingale part at predictable times* `M̌` (Métivier 19.3), with `M − M̌` without predictable
jumps and strongly orthogonal to `M̌`. The jump of `⟨M⟩` at a predictable time is the conditional
second moment of the jump of `M`, so `⟨M⟩` has no jumps when `M` has no predictable jumps. Hilbert
values, index of the conventions, `P` finite, usual conditions.

**Definitions.**

- `singleJump S ξ` (`ξ 1_{[[S, ∞[[}`) and `jumpAt X τ` (`ΔX_τ 1_{τ < ∞}`) are those of
  GeneralTheoryOfProcesses §4.5.
- `IsCenteredJump S ξ 𝓕 P`: `S` is a stopping time, `ξ` is strongly measurable for `𝓕_S`,
  `ξ ∈ L²(P)`, and `∫_B ξ 1_{S < ∞} dP = 0` for every `B ∈ 𝓕_{S−}`.
- `IsCenteredJump.toSquareIntegrable h`: the class of `ξ 1_{[[S, ∞[[}` in `ℳ²(F)`.

**Targets.**

1. **A centered single jump is in `ℳ²`** (Métivier 16.2): for a stopping time `S` and an
   `𝓕_S`-measurable `ξ ∈ L²` with `E[ξ 1_{S<∞} | 𝓕_{S−}] = 0`, the martingale `ξ 1_{[[S, ∞[[}` of
   GeneralTheoryOfProcesses §4.5 is in `ℳ²` (`isSquareIntegrable_singleJump`; `F` Banach), with
   terminal value `ξ 1_{S < ∞}` (`IsCenteredJump.limitProcess_singleJump`). A centered jump has
   conditional expectation `0` given `𝓕_{S−}`, vanishes on `{S = ⊥}` almost surely, and
   `‖[ξ 1_{[[S, ∞[[}]‖² = E‖ξ 1_{S<∞}‖²` (`IsCenteredJump.condExp_eq_zero`, `ae_eq_zero_of_eq_bot`,
   `norm_toSquareIntegrable_sq`).
2. *Jumps of `ℳ²` at stopping times*: for `L ∈ ℳ²`, `sup_t ‖L_t‖` is integrable, `ΔL_S 1_{S<∞}`
   and `L_{S−} 1_{S<∞}` are in `L²` (`IsSquareIntegrable.lintegral_iSup_lt_top`,
   `memLp_two_of_enorm_le`, `memLp_jumpAt`, `memLp_indicator_stoppedValue_leftLimProcess`); at a
   predictable time `S`, `∫_B ΔL_S 1_{S<∞} = 0` for `B ∈ 𝓕_{S−}` (GeneralTheoryOfProcesses §4.5,
   the supremum being integrable), so `ΔL_S 1_{S<∞}` is a centered jump and
   `ΔL_S 1_{[[S, ∞[[} ∈ ℳ²` (`IsSquareIntegrable.setIntegral_jumpAt_eq_zero`,
   `isCenteredJump_jumpAt`, `isSquareIntegrable_singleJump_jumpAt`).
3. **Inner product with a single jump** (He–Wang–Yan 6.21): for `L ∈ ℳ²` and a centered jump
   `(S, ξ)`, `E⟪L_∞, (ξ 1_{[[S, ∞[[})_∞⟫ = E⟪ΔL_S 1_{S<∞}, ξ⟫`
   (`IsSquareIntegrable.integral_inner_limitProcess_singleJump`, `inner_mk_toSquareIntegrable`,
   `inner_toSquareIntegrable`); if `L` does not jump at `S`, `L` and `ξ 1_{[[S, ∞[[}` are strongly
   orthogonal (Métivier 17.5; `IsSquareIntegrable.isStronglyOrthogonal_singleJump`).
4. **Jumps of `⟨M⟩` at predictable times** (Métivier 15.7): for `M ∈ ℳ²` and a predictable time
   `S`, `E[1_B Δ⟨M⟩_S 1_{S<∞}] = E[1_B ‖ΔM_S‖² 1_{S<∞}]` for every `B ∈ 𝓕_{S−}`
   (`IsSquareIntegrable.setIntegral_jumpAt_predQuadVariation`); hence if `M` does not jump at any
   predictable time, `⟨M⟩` has almost surely no jumps
   (`IsSquareIntegrable.ae_jump_predQuadVariation_eq_zero`), and the same holds for `M ∈ ℳ²_loc`
   without jumps (`IsLocallySquareIntegrable.ae_jump_predQuadVariation_eq_zero`). Supporting facts:
   `sup_t |‖M_t‖² − ⟨M⟩_t|` is integrable, and `Δ⟨M⟩_σ 1_{σ<∞}` is integrable
   (`lintegral_iSup_sq_norm_sub_predQuadVariation_lt_top`, `integrable_jumpAt_predQuadVariation`).
5. *Hilbert series.* For pairwise orthogonal vectors `v_n` in a real inner product space,
   `‖Σ_{n ∈ s} v_n‖² = Σ_{n ∈ s} ‖v_n‖²`, the series converges when `Σ ‖v_n‖² < ∞` (complete
   space), with `‖Σ v_n‖² = Σ ‖v_n‖²`, and Bessel's inequality `Σ ‖v_n‖² ≤ ‖m‖²` holds when
   `⟪v_n, m⟫ = ‖v_n‖²` (`norm_sum_sq_of_pairwise_inner_eq_zero`, `summable_of_pairwise_inner_eq_zero`,
   `hasSum_norm_sq_of_pairwise_inner_eq_zero`, `sum_norm_sq_le_of_inner_eq_norm_sq`).
6. **Series of single jumps**: single jumps at times with disjoint graphs are orthogonal
   (`IsCenteredJump.inner_toSquareIntegrable_eq_zero`); with disjoint graphs and summable squared
   norms the series converges in `ℳ²` (`summable_toSquareIntegrable`), and
   `⟪X, Σ_n ξ_n 1_{[[S_n, ∞[[}⟫ = Σ_n E⟪ΔX_{S_n}, ξ_n⟫` (`hasSum_inner_tsum_toSquareIntegrable`); a
   subsequence of the partial sums of a series converging in `ℳ²` converges almost surely uniformly
   (`exists_subseq_ae_tendstoUniformly_of_hasSum`); **jumps of the sum**: for square-integrable
   martingales `X_n` jumping only on the graphs of pairwise disjoint random times `T_n`, the jump
   of `Σ X_n` at `t` is `ΔX_n(t)` if `T_n = t` and `0` if `t` is none of the `T_n`
   (`ae_jump_of_hasSum`; for single jumps, `ae_jump_tsum_toSquareIntegrable`). A square-integrable
   martingale that does not jump at the `S_n` is strongly orthogonal to `Σ_n ξ_n 1_{[[S_n, ∞[[}`
   (`integral_inner_stoppedValue_tsum_toSquareIntegrable_eq_zero`,
   `isStronglyOrthogonal_tsum_toSquareIntegrable`). Auxiliary: random times with disjoint graphs
   coincide only at `∞`, a single jump at `σ` has no jump at a time whose graph is disjoint from
   that of `σ`, and indistinguishable processes have a.s. equal jumps at every random time
   (`eq_top_of_disjoint_stochGraph`, `jumpAt_singleJump_of_disjoint`, `jumpAt_congr`).
7. **The pure jump-martingale part at predictable times** (Métivier 19.3): for `M ∈ ℳ²` and
   predictable times `S_n` with pairwise disjoint graphs, the series of the single jumps
   `ΔM_{S_n} 1_{[[S_n, ∞[[}` converges in `ℳ²` (Bessel;
   `IsSquareIntegrable.summable_toSquareIntegrable_jumpAt`); if moreover the jumps of `M` lie in the
   union of the graphs of the `S_n` and of totally inaccessible times, `M` minus the series does
   not jump at any predictable time (`IsSquareIntegrable.jumpAt_sub_tsum_eq_zero`). Hence there is
   `M̌ ∈ ℳ²` whose jumps are jumps of `M`, such that `M − M̌` does not jump at predictable times and
   is strongly orthogonal to `M̌` (`IsSquareIntegrable.exists_predictableJumpPart`).

*Route.* Target 1: the paths are càdlàg and bounded by `‖ξ‖`, so
`sup_t ‖ξ 1_{[[S, ∞[[}_t‖_2 ≤ ‖ξ‖_2`, and they converge to `ξ 1_{S < ∞}` (GeneralTheoryOfProcesses
§4.5). Target 4: `X = ‖M‖² − ⟨M⟩` is a martingale with integrable supremum (§2.2), so it does not
jump in mean at `S` (GeneralTheoryOfProcesses §4.5); `Δ‖M‖²_S = 2⟪M_{S−}, ΔM_S⟫ + ‖ΔM_S‖²` and the
cross term has zero integral over `B ∈ 𝓕_{S−}` because `M_{S−}` is `𝓕_{S−}`-measurable and `ΔM_S` is
centered. The jumps of the predictable càdlàg process `⟨M⟩` are exhausted by predictable times
(GeneralTheoryOfProcesses §1.11); at each of them the jump is nonnegative with zero mean, hence
zero. Target 6: the partial sums converge in `ℳ²`, so a subsequence converges uniformly almost
surely (as in §2.4 Target 3), and jumps pass to uniform limits. Target 7: Bessel's inequality with
`⟪M, ΔM_{S_n} 1_{[[S_n,∞[[}⟫ = E‖ΔM_{S_n}‖²` (Target 3); at a predictable `R`, the graph of `R`
meets the graphs of totally inaccessible times in a null set (GeneralTheoryOfProcesses §1.10) and
the jump of `M − M̌` at `R` vanishes on the graphs of the `S_n` by Target 6; strong orthogonality is
Target 6 applied to `L = M − M̌`, with the predictable times and their covering from
GeneralTheoryOfProcesses §1.11.

*Needs:* §§2.1–2.4; GeneralTheoryOfProcesses §§1.1–1.4, §1.10, §1.11, §2.6, §4.5; Mathlib
`MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`.

**Checks.**

- On `ℕ` every deterministic time `n ≥ 1` is predictable (announced by `n − 1`) and
  `𝓕_{n−} = 𝓕_{n−1}`; Target 4 at `S = n` reads `Δ⟨M⟩_n = E[‖M_n − M_{n−1}‖² | 𝓕_{n−1}]`, the
  increment of the discrete predictable quadratic variation.
- On `ℕ` every jump of `M` is at a predictable time, so in Target 7 one can take `M̌ = M − M_0`
  and `M − M̌ = M_0`.
- On `ℕ` with `S = 1`, `𝓕_{S−} = 𝓕_0`, so the centering condition of `IsCenteredJump` is
  `E[ξ | 𝓕_0] = 0`, and Target 1 puts `ξ 1_{[[1, ∞[[}` in `ℳ²` for such `ξ ∈ L²(𝓕_1)`. Centering
  in mean is not enough: for a centered `𝓕_0`-measurable `η ≠ 0` and `ξ = η`, `E ξ = 0` but the
  process `(0, η, η, …)` is not a martingale.

### 2.6 Maximal inequalities and sums of squared jumps

This section proves the maximal inequality strictly before a stopping time,
`E sup_{t<τ} ‖M_t‖² ≤ 4 E(⟨M⟩_{τ−} + Σ_{s<τ} ‖ΔM_s‖²)` for `M ∈ ℳ²_loc` with `M_⊥ = 0`
(Métivier 19.4–19.5, 20.6, 23.4; Métivier–Pellaumail), on which the control processes of Layer 4
rest; Doob's inequality at a stopping time; the inequality `E Σ_{s≤t} ‖ΔM_s‖² ≤ E‖M_t − M_⊥‖²`
(He–Wang–Yan 6.22), which makes the sum of the squared jumps of an `ℳ²_loc` martingale finite;
and the continuous martingale part `Mᶜ` of `M ∈ ℳ²_loc`, obtained by gluing the continuous parts
of §2.4 along a localizing sequence (Métivier 23.3). Hilbert values, index of the conventions,
`P` finite, usual conditions.

**Definitions.**

- `jumpSqSum X t ω`: `Σ_{s ≤ t} ‖ΔX_s(ω)‖²`, a sum over `[⊥, t]` with values in `[0, ∞]`.
- `sumSqIncrement f D`: for a finite set `D ⊆ ι`, `Σ_{d ∈ D} ‖f(d) − f(d⁻)‖²` in `[0, ∞]`, where
  `d⁻ = leftStep D d` is the predecessor of `d` in `D`, or `⊥` for the least element of `D`
  (GeneralTheoryOfProcesses §1.2); `partitionIic n t`: the finite partition
  `{⊥, t} ∪ (Dₙ ∩ [⊥, t])` of `[⊥, t]`, where `Dₙ = denseFinset ι n` is the set of the first `n`
  points of the countable dense set `denseSet ι` (GeneralTheoryOfProcesses §0.1).
- `IsLocalContinuousPart M Y 𝓕 P`: `Y` is strongly adapted with càdlàg paths and, for every
  stopping time `τ` such that `1_{τ > ⊥} (M − M_⊥)^τ ∈ ℳ²`, the process `1_{τ > ⊥} Y^τ` is
  indistinguishable from `1_{τ > ⊥}` times the stopped continuous part
  `(continuousPart (1_{τ > ⊥} (M − M_⊥)^τ))^τ`.
- `localContinuousPart M 𝓕 P` (`Mᶜ`): a process `Y` with `IsLocalContinuousPart M Y`, chosen if
  one exists, and `0` otherwise.

**Targets.**

1. **Conditional Cauchy–Schwarz**: `E[uv | m]² ≤ E[u² | m] E[v² | m]` for real `u, v ∈ L²`, and
   `‖E[u f | m]‖² ≤ E[u² | m] E[‖f‖² | m]` for real `u` and `f` with values in a Banach space
   (`condExp_mul_sq_le`, `norm_condExp_smul_sq_le`); if `ζ` is `m`-measurable and
   `E[1_B | m] ‖ζ‖² ≤ h`, then `E‖1_B ζ‖² ≤ E h` (`lintegral_indicator_sq_le_of_condExp_mul_le`).
2. **Centering a jump on a set** (Métivier 19.5): for `f ∈ L²` with `E[f | m] = 0`, a measurable
   set `A` and an `m`-measurable version `g` of `E[‖f‖² | m]`, there is an `m`-measurable `ζ` with
   `E[1_A f + 1_{Aᶜ} ζ | m] = 0` and `E‖1_{Aᶜ} ζ‖² ≤ E[1_A g]` (`exists_centered_indicator_add`).
3. *Monotone paths* (real nondecreasing `g` with `g_⊥ ≥ 0`): the jumps of `g` at finitely many
   points `≤ b` sum to at most `g_b`, the jumps at distinct points strictly before `u` sum to at
   most `sup_{s<u} g_s`, and, when `g_⊥ = 0` and `g` has no jumps, `g_u ≤ sup_{s<u} g_s` and the
   values of `g` stopped at `τ` are at most `sup_{s<τ} g_s` (the empty supremum being `0`) (
   `sum_ofReal_jump_le_of_monotone`, `tsum_ofReal_jump_le_iSup_lt`,
   `ofReal_le_iSup_lt_of_jump_eq_zero`, `iSup_ofReal_stopped_le_iSup_lt`,
   `sub_jump_nonneg_of_monotone`, `tsum_ite_lt_le_tsum`).
4. **The modified predictable-jump part** (Métivier 19.5): for `M ∈ ℳ²`, a predictable `σ` and a
   stopping time `τ`, there is a centered jump `ξ'` at `σ` equal to `ΔM_σ` on `{σ < τ}` with
   `E‖ξ' 1_{σ<∞}‖² ≤ E[1_{σ<τ}(‖ΔM_σ‖² + Δ⟨M⟩_σ)]`
   (`IsSquareIntegrable.exists_isCenteredJump_eq_on_lt`); for predictable `S_n` with disjoint graphs
   there is `W ∈ ℳ²` equal to `M̌ = Σ_n ΔM_{S_n} 1_{[[S_n, ∞[[}` strictly before `τ`, strongly
   orthogonal to every `L ∈ ℳ²` that does not jump at the `S_n` (with `E⟪L_⊥, W_⊥⟫ = 0`), and with
   `‖W‖² ≤ E Σ_n 1_{S_n<τ}(‖ΔM_{S_n}‖² + Δ⟨M⟩_{S_n})`
   (`IsSquareIntegrable.exists_modified_predictableJumpPart`; auxiliary:
   `ae_coe_tsum_toSquareIntegrable_bot`, `ae_coe_tsum_toSquareIntegrable_eq_of_lt`).
5. **Maximal inequality strictly before a stopping time** (Métivier 19.4, 20.6; Métivier–Pellaumail):
   for `M ∈ ℳ²` with `M_⊥ = 0` and a stopping time `τ`,
   `E sup_{t<τ} ‖M_t‖² ≤ 4 E(⟨M⟩_{τ−} + Σ_{s<τ} ‖ΔM_s‖²)`, where `⟨M⟩_{τ−} = sup_{t<τ} ⟨M⟩_t`
   (`0` on `{τ = ⊥}`), both sides possibly infinite (`IsSquareIntegrable.lintegral_iSup_lt_le`);
   and for `M ∈ ℳ²_loc` with càdlàg paths and `M_⊥ = 0` (Métivier 23.4;
   `IsLocallySquareIntegrable.lintegral_iSup_lt_le`). **Doob's inequality at a stopping time**
   (Métivier 19.1): `E sup_{t≤τ} ‖M_t‖² ≤ 4 E⟨M⟩_τ` for `M ∈ ℳ²` with `M_⊥ = 0`
   (`IsSquareIntegrable.lintegral_iSup_le_le`). Auxiliary: `E‖M_∞‖² = ‖[M]‖²`, the jumps of
   `1_{τ>⊥} X^τ` are bounded by those of `X`, and `1_{τ>⊥} A^τ ≤ A` for a nonnegative nondecreasing
   `A` (`lintegral_enorm_limitProcess_sq`, `norm_jump_stopIndicator_le`,
   `stopIndicator_le_of_monotone`).
6. **Sums of squared jumps**: orthogonality of increments along a finite set,
   `E sumSqIncrement M (insert ⊥ D) = E‖M_{max D} − M_⊥‖²` for a martingale with square-integrable
   values (`lintegral_sumSqIncrement_eq`, `Martingale.lintegral_sumSqIncrement_partitionIic`); for
   a càdlàg path `f`, `Σ_{s ≤ t} ‖Δf_s‖² ≤ liminf_n sumSqIncrement f (partitionIic n t)`
   (`IsCadlag.tsum_enorm_jump_sq_le_liminf`); **Bessel's inequality for the jumps of a martingale**
   (He–Wang–Yan 6.22): for a martingale with square-integrable values and càdlàg paths,
   `E Σ_{s ≤ t} ‖ΔM_s‖² ≤ E‖M_t − M_⊥‖²` (`Martingale.lintegral_jumpSqSum_le`), so the sum is
   almost surely finite (`Martingale.ae_jumpSqSum_lt_top`), for all `t` at once when `M ∈ ℳ²`
   (`IsSquareIntegrable.lintegral_jumpSqSum_le`, `ae_jumpSqSum_lt_top`) and when `M ∈ ℳ²_loc`
   (`IsLocallySquareIntegrable.ae_jumpSqSum_ne_top`).
7. *The process `jumpSqSum`*: nondecreasing, `0` at `⊥`, right-continuous where finite, with jump
   `‖ΔX_t‖²` at `t` where finite (`jumpSqSum_mono`, `jumpSqSum_bot`,
   `continuousWithinAt_jumpSqSum_toReal`, `jump_jumpSqSum_toReal`); `𝓕_t`-measurable for adapted
   càdlàg `X` (`StronglyAdapted.measurable_jumpSqSum`); stopped by `1_{σ>⊥}(·)^σ`
   (`jumpSqSum_stopIndicator`, `jumpSqSum_stopIndicator_of_lt`); the sum strictly before `u` is the
   supremum of the sums up to the times `< u` (`tsum_lt_le_iSup_jumpSqSum`,
   `jumpSqSum_eq_tsum_indicator`); invariant under linear isometries
   (`jumpSqSum_linearIsometry_comp`).
8. **The continuous martingale part of `ℳ²_loc`** (Métivier 23.3): for an adapted `M ∈ ℳ²_loc`,
   a continuous martingale part exists (`IsLocallySquareIntegrable.exists_isLocalContinuousPart`,
   `isLocalContinuousPart_localContinuousPart`) and is unique up to indistinguishability
   (`IsLocalContinuousPart.indistinguishable`); it is in `ℳ²_loc`, has almost surely no jumps,
   vanishes at `⊥` almost surely (`IsLocalContinuousPart.isLocallySquareIntegrable`,
   `ae_jump_eq_zero`, `ae_bot_eq_zero`), and commutes with stopping:
   `1_{σ>⊥} Y^σ` is a continuous part of `1_{σ>⊥} M^σ` (`IsLocalContinuousPart.stopIndicator`) and
   `⟨(1_{σ>⊥} M^σ)ᶜ⟩ ≡ 1_{σ>⊥} ⟨Mᶜ⟩^σ`
   (`IsLocallySquareIntegrable.predQuadVariation_localContinuousPart_stopIndicator`). For `M ∈ ℳ²`
   with `M_⊥ = 0`, `continuousPart M` is a continuous part
   (`IsSquareIntegrable.isLocalContinuousPart_continuousPart`) and
   `⟨localContinuousPart M⟩ ≡ ⟨continuousPart M⟩`
   (`predQuadVariation_localContinuousPart_indistinguishable`). Auxiliary: `M − M_⊥ ∈ ℳ²_loc` for
   adapted `M ∈ ℳ²_loc` (`IsLocallySquareIntegrable.sub_bot`), `1_{σ>⊥}(X^σ)^σ = 1_{σ>⊥} X^σ`,
   stopping preserves indistinguishability, and `1_{σ>⊥}(X − X_⊥)^σ` vanishes at `⊥`
   (`stopIndicator_stoppedProcess`, `Indistinguishable.stopIndicator`, `stopIndicator_sub_bot_bot`).

*Route.* Target 5 (Métivier 19.5): write `M = N + M̌` with `M̌` the predictable-jump part of §2.5,
so `N` does not jump at predictable times, `⟨N⟩` has no jumps (§2.5 Target 4) and `N ⊥ M̌`
strongly. Replace the single jumps of `M̌` by the centered jumps `W` of Target 4, equal to them
strictly before `τ`. Doob's inequality at `τ` applied to the martingale `N + W`, equal to `M`
strictly before `τ`, gives `E sup_{t<τ} ‖M_t‖² ≤ 4(E⟨N⟩_{τ−} + ‖W‖²)` (Target 3 bounds
`⟨N⟩` stopped at `τ` by `⟨N⟩_{τ−}`), and `‖W‖² ≤ E Σ_{S_n<τ}(‖ΔM_{S_n}‖² + Δ⟨M⟩_{S_n})`; finally
`⟨N⟩ + Σ_n Δ⟨M⟩_{S_n} 1_{S_n ≤ ·} ≤ ⟨M⟩` and the jumps at the `S_n` are among all jumps. The
`ℳ²_loc` case localizes with `1_{τ_n > ⊥} M^{τ_n}` and monotone convergence. Doob at `τ`: apply
Doob's `L²` inequality (§2.1) to `M^τ` and §2.2 Target 4. Target 6: by orthogonality of increments,
`E sumSqIncrement M (partitionIic n t) = E‖M_t − M_⊥‖²`; along a càdlàg path the increments over
the cells that contain a jump time converge to the jumps, so the liminf dominates the sum of the
squared jumps; Fatou's lemma concludes. Target 8: along a monotone localizing sequence `τ_n`
with `1_{τ_n > ⊥}(M − M_⊥)^{τ_n} ∈ ℳ²` (GeneralTheoryOfProcesses §2.5), the stopped continuous
parts `C_n` are compatible, `1_{τ_n>⊥} C_m^{τ_n} ≡ C_n` for `n ≤ m`, by uniqueness and stopping
of the decomposition (§2.4 Target 5); glue them (GeneralTheoryOfProcesses §2.5). Uniqueness:
two continuous parts agree after stopping at every `τ_n`, and `τ_n → ∞`.

*Needs:* §§2.1–2.5; GeneralTheoryOfProcesses §0.1, §0.2, §1.1, §1.2, §1.11, §2.5, §2.6, §4.8; Mathlib
`MeasureTheory.condExp_nonneg`, `MeasureTheory.lintegral_liminf_le`; Tau Ceti
`TauCeti.Probability.Martingale.QuadraticSums`.

Tau Ceti proves the real case of the orthogonality of increments in Target 6
(`MeasureTheory.Martingale.integral_sum_sq_sub`).

**Checks.**

- On `ℕ`, `jumpSqSum M n = Σ_{k=1}^n ‖M_k − M_{k−1}‖²`, and Target 6 holds with equality:
  `E Σ_{k ≤ n} ‖M_k − M_{k−1}‖² = E‖M_n − M_0‖²` (orthogonality of increments).
- On `ℕ`, Target 5 at a deterministic `τ = n` bounds `E max_{k<n} ‖M_k‖²` by
  `4 E(⟨M⟩_{n−1} + Σ_{k ≤ n−1} ‖ΔM_k‖²)`: the right-hand side involves only `⟨M⟩` and the jumps
  strictly before `τ`, unlike Doob's bound `4 E⟨M⟩_n` of `E max_{k ≤ n} ‖M_k‖²`.
- On `ℕ`, `localContinuousPart M` is indistinguishable from `0` for every adapted `M ∈ ℳ²_loc`
  (§2.4, first Check, applied to the stopped processes of `M − M_0`).

## Layer 3: Semimartingales

This layer defines semimartingales with values in a Banach space, in the form of He–Wang–Yan: an
adapted càdlàg process `X = X_⊥ + M + A` with `M` a local martingale and `A` adapted of finite
variation, both null at `⊥`. It proves the stability of the class (vector space, linear images,
stopping, localization), the equivalence with Métivier's definition (with `M ∈ ℳ²_loc`), the theory
of special semimartingales and of the canonical decomposition, and defines the process stopped
strictly before a stopping time. Quasimartingales (GeneralTheoryOfProcesses §2.4) are proved to be
semimartingales in §6.3.

### 3.1 Semimartingales and their stability

A semimartingale is an adapted càdlàg process that splits as its initial value plus a local
martingale plus an adapted process of finite variation, both null at `⊥`; the splitting is not
unique. The class is a vector space stable under continuous linear maps and stopping, and it is
local: being a semimartingale can be checked along a localizing sequence. Requiring the local
martingale part to be locally square integrable (Métivier's definition) gives the same class, by
the decomposition of local martingales of GeneralTheoryOfProcesses §4.9. On a locally finite index
such as `ℕ` every adapted process is a semimartingale. Values in a real Banach space `F`; index of
the conventions where localization is used.

**Definitions.**

- `IsSemimartingaleDecomposition X M A 𝓕 P`: `M` is a local martingale, `A` is strongly adapted
  with finite variation (`HasFiniteVariation A`: right-continuous paths of locally bounded
  variation), `M_⊥ = A_⊥ = 0`, and `X_t(ω) = X_⊥(ω) + M_t(ω) + A_t(ω)` for every `t` and every `ω`.
- `IsSemimartingale X 𝓕 P`: `X` is strongly adapted, every path of `X` is càdlàg, and `X` has a
  semimartingale decomposition. The definition makes sense for any real normed space `F`; the
  theorems use `F` complete.

**Targets.**

1. *Decompositions*: in a decomposition, `M = X − X_⊥ − A` (`localMartingale_eq`,
   `localMartingale_apply`), and `M` is adapted when `X` is (`stronglyAdapted_localMartingale`);
   decompositions are stable under scalar multiples, negation, continuous linear maps, sums,
   differences and stopping: `(1_{τ>⊥}X^τ, 1_{τ>⊥}M^τ, 1_{τ>⊥}A^τ)` and
   `(X^τ, 1_{τ>⊥}M^τ, 1_{τ>⊥}A^τ)` are decompositions (`IsSemimartingaleDecomposition.const_smul`,
   `neg`, `continuousLinearMap_comp`, `add`, `sub`, `stopIndicator`, `stoppedProcess`). The zero
   process is a local martingale (`isLocalMartingale_zero`).
2. *Basic properties*: a semimartingale has right-continuous paths and strongly measurable values
   (`IsSemimartingale.isRightContinuous`, `stronglyMeasurable`).
3. **Examples**: an adapted process with finite variation and càdlàg paths is a semimartingale with
   `M = 0` (`HasFiniteVariation.isSemimartingale_of_isCadlag`; for `F` complete the càdlàg property
   is automatic, `HasFiniteVariation.isSemimartingale`); an adapted càdlàg local martingale, and a
   càdlàg martingale, is a semimartingale (`IsLocalMartingale.isSemimartingale`,
   `Martingale.isSemimartingale`); **on a locally finite index (such as `ℕ`) every adapted process
   is a semimartingale**, with `M = 0` and `A = X − X_⊥` (`isSemimartingale_of_locallyFiniteOrder`).
4. **Constructors**: an adapted càdlàg `X` with `X = X_⊥ + M + A` up to indistinguishability, for a
   local martingale `M` and an adapted finite-variation `A` with arbitrary values at `⊥`, is a
   semimartingale (`IsSemimartingale.of_ae_eq`); an adapted càdlàg process indistinguishable from a
   semimartingale is one (`of_indistinguishable`); **Métivier's definition** (Métivier 23.7): the
   same with `M ∈ ℳ²_loc` (`IsSemimartingale.of_isLocallySquareIntegrable`).
5. **Equivalence with Métivier's definition** (`F` with the Radon–Nikodym property, usual
   conditions): every semimartingale has a decomposition `X = X_⊥ + N + A` with `N ∈ ℳ²_loc`
   (`IsSemimartingale.exists_isLocallySquareIntegrable`), and `X` is a semimartingale iff it is
   adapted, càdlàg and almost surely `X = X_⊥ + N + A` with `N ∈ ℳ²_loc` and `A` adapted of finite
   variation (`isSemimartingale_iff_exists_isLocallySquareIntegrable`).
6. **Stability** (He–Wang–Yan Chapter VIII §1): semimartingales form a real vector space
   (`IsSemimartingale.add`, `sub`, `const_smul`, `neg`, `finset_sum`); the image of a
   semimartingale by a continuous linear map between Banach spaces is a semimartingale
   (`IsSemimartingale.continuousLinearMap_comp`); for a finite-dimensional `F`, a process whose
   coordinates in a basis are semimartingales is a semimartingale
   (`isSemimartingale_of_forall_basis_repr`); stopped semimartingales `1_{τ>⊥}X^τ` and `X^τ` are
   semimartingales and semimartingales form a stable class (`IsSemimartingale.stopIndicator`,
   `IsSemimartingale.stoppedProcess`, `isStable_isSemimartingale`).
7. **Localization** (He–Wang–Yan Chapter VIII §1, Jacod–Shiryaev I.4.25): **an adapted càdlàg
   process that is locally a semimartingale is a semimartingale** (`isSemimartingale_of_locally`,
   `locally_isSemimartingale_iff`). Ingredient: **gluing processes of finite variation** — for
   times `τ_n → ∞` a.s. and adapted finite-variation `A_n` null at `⊥` with
   `1_{τ_n>⊥} A_m^{τ_n} ≡ A_n` for `n ≤ m`, there is an adapted finite-variation `Z` null at `⊥`
   with `1_{τ_n>⊥} Z^{τ_n} ≡ A_n` for all `n` (`exists_hasFiniteVariation_stopIndicator_eq`).

*Route.* Target 5: apply the fundamental decomposition of local martingales
(GeneralTheoryOfProcesses §4.9) to the local martingale part `M = N + A'`, with `N ∈ ℳ²_loc` and
`A'` a local martingale of finite variation, and move `A'` into the finite-variation part.
Target 6: sums of local martingales are local martingales (GeneralTheoryOfProcesses §2.6) and sums
of finite-variation processes have finite variation. Target 7: let `τ_n` localize `X` with
decompositions `(M_n, A_n)` of `1_{τ_n>⊥}X^{τ_n}`; these are not compatible. Paste them: the process
equal to `A_k` on `]]τ_{k−1}, τ_k]]`, corrected to be continuous at `τ_{k−1}`
(`pasteStop τ A n = pasteStop τ A (n−1) + 1_{τ_n>⊥} A_n^{τ_n} − 1_{τ_{n−1}>⊥} A_n^{τ_{n−1}}`),
gives compatible adapted finite-variation processes; glue them (gluing lemma, through
GeneralTheoryOfProcesses §2.5) into `A`, and `X − X_⊥ − A` is locally a local martingale, hence a
local martingale.

*Needs:* GeneralTheoryOfProcesses §0.1, §1.1, §2.5, §2.6, §3.3, §4.2, §4.9; Mathlib
`ProbabilityTheory.Locally`, `ProbabilityTheory.IsStable`, `Module.Basis`.

**Checks.**

- On `ℕ` every adapted process is a semimartingale (Target 3), and the
  decomposition with `M = 0` is one among many: any martingale `M` null at `0` gives another one,
  `A = X − X_0 − M`.
- On a probability space, for the trivial filtration (every `𝓕_t` the completion of `{∅, Ω}`), a
  local martingale null at `⊥` is null, so a deterministic process `X_t = f(t)` is a semimartingale
  iff `f` is càdlàg with locally bounded variation: on `ℝ≥0`, `f(t) = t sin(1/t)` is not a
  semimartingale, while on `ℕ` every deterministic `f` is one.

### 3.2 Special semimartingales

A semimartingale is special when its finite-variation part can be chosen with locally integrable
variation (class `𝒜_loc`). Then it can be chosen predictable, and the decomposition with a
predictable finite-variation part — the canonical decomposition — is unique up to
indistinguishability (He–Wang–Yan Chapter VIII §1). A semimartingale is special iff its running
supremum is locally integrable; real local submartingales and semimartingales with bounded jumps
are special. Index of the conventions, `P` finite.

**Definitions.**

- `IsSpecialSemimartingale X 𝓕 P`: `X` is strongly adapted with càdlàg paths and has a
  semimartingale decomposition `X = X_⊥ + M + A` with `HasLocallyIntegrableVariation A 𝓕 P`.

**Targets.**

1. A special semimartingale is a semimartingale (`IsSpecialSemimartingale.isSemimartingale`);
   special semimartingales form a vector space and a stable class (`IsSpecialSemimartingale.const_smul`,
   `neg`, `add`, `sub`, `stopIndicator`, `isStable_isSpecialSemimartingale`); an adapted càdlàg local
   martingale null at `⊥` is special (`IsLocalMartingale.isSpecialSemimartingale_of_bot_eq_zero`).
2. **Uniqueness of the canonical decomposition** (`F` complete): if `X = X_⊥ + M + A = X_⊥ + N + B`
   are decompositions with `A`, `B` strongly predictable of locally integrable variation, then
   `A ≡ B` and `M ≡ N` (`IsSemimartingaleDecomposition.ae_eq_of_isStronglyPredictable`,
   `ae_eq_of_isStronglyPredictable'`); under the usual conditions, the same with `A`, `B` only
   predictable, since a predictable process of finite variation has locally integrable variation
   (GeneralTheoryOfProcesses §4.2; `ae_eq_finiteVariation_of_isStronglyPredictable`,
   `ae_eq_localMartingale_of_isStronglyPredictable`), and a decomposition with predictable `A`
   makes `X` special (`IsSemimartingaleDecomposition.isSpecialSemimartingale_of_isStronglyPredictable`).
   In the form used for sums equal only up to indistinguishability: if `M₁ + A₁ = M₂ + A₂` up to
   indistinguishability, with `M_i` local martingales (`M₁` adapted and càdlàg) and `A_i`
   predictable of finite variation, `M₁` and the `A_i` vanishing at `⊥`, then `M₁ ≡ M₂` and
   `A₁ ≡ A₂` (`ae_eq_of_add_ae_eq_add`).
3. **Existence of the canonical decomposition** (He–Wang–Yan 8.2; `F` with the Radon–Nikodym
   property, usual conditions): from a decomposition with `A ∈ 𝒜_loc`,
   `X = X_⊥ + (M + A − Aᵖ) + Aᵖ` with `Aᵖ` the compensator of `A` is a decomposition with predictable
   finite-variation part (`IsSemimartingaleDecomposition.compensator`); every special semimartingale
   has a decomposition with `A` strongly predictable of locally integrable variation
   (`IsSpecialSemimartingale.exists_isStronglyPredictable`), and a semimartingale is special iff it
   has a decomposition with predictable `A`
   (`IsSemimartingale.isSpecialSemimartingale_iff_exists_isStronglyPredictable`).
4. **Real local submartingales** (usual conditions): a càdlàg real local submartingale is special,
   with canonical decomposition its Doob–Meyer decomposition
   `X = X_⊥ + (X − X_⊥ − Xᵖ) + Xᵖ` (`IsLocalSubmartingale.isSpecialSemimartingale`), and so is a
   càdlàg submartingale (`Submartingale.isSpecialSemimartingale`).
5. **Characterization** (He–Wang–Yan 8.6; `F` complete, usual conditions): a semimartingale `X` is
   special iff `sup_{s≤t} ‖X_s − X_⊥‖` is locally integrable
   (`IsSemimartingale.isSpecialSemimartingale_iff`); **a semimartingale with bounded jumps is
   special** (`isSpecialSemimartingale_of_jump_le`). Along a decomposition with càdlàg `M`,
   `ΔX = ΔM + ΔA` (`IsSemimartingaleDecomposition.jump_eq_add`).

*Route.* Target 2: `A − B = N − M` is a local martingale, predictable, of finite variation and of
locally integrable variation, null at `⊥`, hence null (GeneralTheoryOfProcesses §4.6). Target 5:
if `X` is special, the local martingale `M` and `A ∈ 𝒜_loc` both have locally integrable
supremum; conversely, if `X − X_⊥` has locally integrable supremum, so does `A = X − X_⊥ − M`,
and an adapted finite-variation process with locally integrable supremum is in `𝒜_loc`. An adapted
càdlàg process with bounded jumps has locally integrable supremum. These facts are
GeneralTheoryOfProcesses §4.2.

*Needs:* §3.1; GeneralTheoryOfProcesses §0.2, §2.6, §2.7, §3.4, §4.2, §4.6, §4.7.

**Checks.**

- A semimartingale that is not special: on `ℕ` with `𝓕_0` trivial (or on `ℝ≥0` with `𝓕_t` trivial
  for `t < 1`), let `ξ` be an `𝓕_1`-measurable real variable with `E|ξ| = ∞` and
  `X = ξ 1_{[[1, ∞[[}`. Every stopping time is a.s. equal to a constant `< 1` or a.s. `≥ 1`, so
  every localizing sequence has `τ_n ≥ 1` a.s. for `n` large, and then
  `E sup_{s ≤ τ_n} |X_s| ≥ E|ξ| = ∞`: `X` is a semimartingale of finite variation (§3.1 Target 3)
  but not special (Target 5).
- On `ℕ`, the canonical decomposition of an adapted real `X` with integrable values is the Doob
  decomposition: `A_n = Σ_{k<n} E[X_{k+1} − X_k | 𝓕_k]` (Mathlib `MeasureTheory.predictablePart`).

### 3.3 Stopping strictly before a time

The process stopped strictly before a stopping time `τ`, `X^{τ−} = X^τ − ΔX_τ 1_{[[τ, ∞[[}`, equals
`X` before `τ` and the left value `X_{τ−}` from `τ` on. It is càdlàg when `X` is, does not jump at
`τ`, and is bounded by any bound of `X` on `[[⊥, τ[[` when `X_⊥ = 0`: stopping strictly before the
first exit time from a ball gives a bounded process. This section contains the definition and its
path properties; the proof of the Bichteler–Dellacherie theorem uses them in §6.2 and §6.4.

**Definitions.**

- `stoppedProcessBefore X τ`: `X^τ − singleJump τ (jumpAt X τ)`, that is
  `X^τ − ΔX_τ 1_{τ < ∞} 1_{[[τ, ∞[[}` (`singleJump`, `jumpAt` of GeneralTheoryOfProcesses §4.5).

**Targets.**

1. `X^{τ−}_t = X_t` for `t < τ` (`stoppedProcessBefore_of_lt`); `X^{τ−}_t = X_r − ΔX_r` for
   `τ = r ≤ t` (`stoppedProcessBefore_of_le`); `X^{τ−}_⊥ = X_⊥` (`stoppedProcessBefore_bot`).
2. If the path of `X` is càdlàg, so is the path of `X^{τ−}` (`isCadlag_stoppedProcessBefore`), and
   it does not jump at `τ` (`jump_stoppedProcessBefore`).
3. For a path with a left limit at `t` and `f_⊥ = 0`, `‖f_t − Δf_t‖ ≤ sup_{s<t} ‖f_s‖`
   (`enorm_sub_jump_le_iSup_lt`); hence if `X` is càdlàg, `X_⊥ = 0`, `0 ≤ c` and `‖X_s‖ ≤ c` for
   `s < τ`,
   then `‖X^{τ−}_t‖ ≤ c` for all `t` (`norm_stoppedProcessBefore_le`).

*Needs:* GeneralTheoryOfProcesses §0.2, §1.1, §4.5.

**Checks.**

- On `ℕ`, `X_{n−} = X_{n−1}`, so `X^{τ−} = X^{τ−1}` (stopping at `τ − 1`, with `0 − 1 = 0`).
- On `ℝ≥0`, for `X = 1_{[1, ∞)}` and `τ = 1`, `X^τ = X` while `X^{τ−} = 0`: stopping strictly before
  `τ` removes the jump at `τ`.

## Layer 4: Control processes and the integral of locally bounded processes

This layer builds Métivier's stochastic integral. A control process `A` of `X` bounds the
elementary integrals (GeneralTheoryOfProcesses §1.12) in `L²`, strictly before every stopping
time `τ`, by `E[A_{τ−} ∫_{(⊥, τ)} ‖V‖² dA]`; the integral is the continuous extension of the
elementary integral for these seminorms. The construction and all its properties hold for
integrands in any real normed space `E`, integrators in any real normed space `F` and integrals
in a Banach space `G`. Only the existence of control processes for the martingale part of a
semimartingale uses Hilbert spaces `F` and `G`. The class of integrands depends on a control
process; it contains the locally bounded predictable processes. The integral of this layer
(`stochIntegral`) is the construction step and the main tool of Layer 5, which builds the integral
on the maximal class `L(X)`; the two agree where both are defined (§5.3).

Standing assumptions of the layer. `B : E →L[ℝ] F →L[ℝ] G` is a continuous bilinear map, `X`
an `F`-valued process, `A` a real process, and integrands are `E`-valued. In §§4.1, 4.3, 4.4,
4.6 and in the parts of §4.5 on the integral and on convergence in probability, `ι` is a
conditionally complete linear order with `⊥` whose order topology is second countable, with its
Borel σ-algebra; it need not be Polish (the definitions of §4.1 need only a linear order with `⊥`
and compact closed intervals), and no condition is put on the filtration. From §4.3 on, `P` is
finite. §4.2, the domination lemmas of §4.5 and §4.7 use the full conventions: `ι` an index of
the conventions, `P` finite, the usual conditions, and `F`, `G` real Hilbert spaces. We write
`∫ B(V, dX)` for the integral `stochIntegral B V X 𝓕 P` of §4.3. "Locally bounded" means that
every path is bounded on every interval `[⊥, t]`.

### 4.1 Control processes

A control process (Métivier 23.9, 23.13) is a nonnegative nondecreasing process `A` such that the
elementary integrals against `X`, taken strictly before a stopping time `τ`, are bounded in `L²`
by the left value of `A` at `τ` times the `dA`-integral of `‖V‖²` over `(⊥, τ)`. The open
interval and the left value are essential: the first time `τ_k` at which `A ≥ k` satisfies
`A_{τ_k−} ≤ k` even when `A` jumps above `k` at `τ_k`, so control processes localize
semimartingales whose jumps are not locally integrable. The left value is a supremum in `[0, ∞]`
and both sides of the inequality are lower Lebesgue integrals, so the definition needs no
integrability. This section also gives the control processes of processes with finite variation
and the localizing times of the construction.

**Definitions.**

- **Left value.** For a real process `A` and a random time `τ : Ω → WithTop ι`,
  `leftValue A τ ω = sup {max(A_t(ω), 0) : t ∈ ι, t < τ(ω)}` in `[0, ∞]`, and `0` when no
  `t < τ(ω)` exists, in particular when `τ(ω) = ⊥` (`leftValue`). For a nonnegative nondecreasing
  path and `⊥ < τ(ω) < ⊤` it is the left limit `A_{τ−}` of the conventions; on ℕ it is
  `A_{τ−1}`.
- **Control process.** `A` is a control process of `X` for `B`, `P` and `𝓕`
  (`IsControlProcess B X A 𝓕 P`) if `A` is adapted (each `A_t` is `𝓕_t`-measurable), `A ≥ 0`,
  every path of `A` is nondecreasing and right-continuous, and for every simple process `V`
  (GeneralTheoryOfProcesses §1.12) and every stopping time `τ`,

  `∫⁻ sup_{t ∈ ι, t < τ} ‖(V ●[B] X)_t‖² dP ≤ ∫⁻ A_{τ−} ∫⁻_{{s : ⊥ < s, s < τ}} ‖V_s‖² dA_s dP`,

  where `A_{τ−}` is `leftValue A τ`, `dA` is the Stieltjes measure of the path of `A`
  (`stieltjesMeasureOfMono`, GeneralTheoryOfProcesses §0.3), norms are taken in `[0, ∞]` and both
  integrals are lower Lebesgue integrals.
- **Control seminorm.** For any process `V`, `controlNormSq P A τ V` is the right-hand side
  `∫⁻ A_{τ−} ∫⁻_{(⊥, τ)} ‖V‖² dA dP ∈ [0, ∞]` (`controlNormSq`).
- **Control measure.** `controlMeasure P A τ` is the measure `ν_τ` on `ι × Ω` with
  `∫ f dν_τ = E[A_{τ−} ∫_{(⊥, τ)} f(s, ω) dA_s]` for measurable `f ≥ 0`: the image by the swap of
  `P ⊗ κ_A`, where `κ_A(ω) = dA(ω)` is the kernel of GeneralTheoryOfProcesses §3.3
  (`StieltjesFunction.kernelOfRightContAdaptedMono`), with density
  `(t, ω) ↦ A_{τ−}(ω) 1_{⊥ < t < τ(ω)}`.
- **Localizing times.** `controlBound A V t ω = max(A_t(ω), ∫_{(⊥, t]} ‖V_s(ω)‖² dA_s(ω))` in
  `[0, ∞]`, and `controlTime A V k` is the first time at which `controlBound A V` reaches `k`
  (Mathlib's `Function.hittingAfter` from `⊥`, equal to `⊤` if it never does): Métivier's `τ_k`
  (24.1, Lemma 2).

**Targets.**

1. **Left values.** `max(A_t, 0) ≤ A_{τ−}` for `t < τ`; `A_{τ−} ≤ c` iff `A_t ≤ c` for all
   `t < τ`; `A_{τ−}` is monotone in `A` and in `τ`; `(cA)_{τ−} = c A_{τ−}` for `c ≥ 0`
   (`le_leftValue`, `leftValue_le_iff`, `leftValue_mono`, `leftValue_mono_right`,
   `leftValue_const_mul`). For a stopping time `τ` and `A` with measurable values and
   right-continuous paths, `ω ↦ A_{τ(ω)−}(ω)` is measurable (`measurable_leftValue`).
2. **Algebra of control processes.** Let `A` control `X`. A process `A'` that is adapted,
   nondecreasing and right-continuous, with `A ≤ A'` and `dA ≤ dA'` on every path, controls `X`
   (`IsControlProcess.mono`); so do `A + C` for every adapted nonnegative nondecreasing
   right-continuous `C`, `A + c` for `c ≥ 0` and `cA` for `c ≥ 1` (`add_right`, `add_const`,
   `const_mul`). `|c| A` controls `cX` and `A` controls `−X` (`smul`, `neg`). If `A₁` controls
   `X₁` and `A₂` controls `X₂`, and `X₁` has right-continuous paths and strongly measurable values,
   then `2(A₁ + A₂)` controls `X₁ + X₂` and `X₁ − X₂` (`add`, `sub`). For a continuous linear map
   `L : E' →L[ℝ] E` with `‖L e‖ ≤ ‖e‖`, `A` controls `X` for `B ∘ L` (`comp_left`); a control
   process of `X` for the real integrands (`B` the scalar multiplication) controls `L ∘ X` for
   every `L : F →L[ℝ] F'` with `‖L‖ ≤ 1` (`continuousLinearMap_comp`).
3. **Increments and stopping.** The elementary integral depends only on `X − X_⊥`
   (`SimpleProcess.integral_apply_eq_of_sub_bot`), so `A` controls every `Y` such that `Y − Y_⊥`
   and `X − X_⊥` are indistinguishable (`IsControlProcess.congr`). For every random time `τ`, `A`
   controls the stopped process `X^τ` and `1_{τ > ⊥} X^τ` (`IsControlProcess.stoppedProcess`,
   `IsControlProcess.stopIndicator`), since `(V ●[B] X)^τ = V ●[B] X^τ`
   (GeneralTheoryOfProcesses §1.12), and the supremum of the stopped elementary integral strictly
   before a stopping time is at most that of the unstopped one.
4. **Control seminorms and measures.** For `A` adapted with nondecreasing right-continuous paths,
   `P` s-finite and `τ` a stopping time: `∫ f dν_τ = E[A_{τ−} ∫_{(⊥, τ)} f dA]` for measurable
   `f ≥ 0`, `∫ ‖V‖² dν_τ = controlNormSq P A τ V` for `V` with jointly measurable norm, and
   `ν_τ(ι × Ω) ≤ E[A_{τ−}²]` when `A ≥ 0` (`lintegral_controlMeasure`,
   `lintegral_controlMeasure_eq_controlNormSq`, `controlMeasure_univ_le`), with
   `dA((⊥, τ)) ≤ A_{τ−}` on every path (`stieltjesMeasureOfMono_setOf_le_leftValue`). The
   seminorm depends only on `‖V‖`, is monotone in `τ`, in `‖V‖` and in `A` (for `A ≤ A'` with
   `dA ≤ dA'`), is homogeneous of degree `2` in `V`, is multiplied by `c²` when `A` is replaced by
   `cA`, `c ≥ 0`, and satisfies `‖U + W‖²_τ ≤ 2‖U‖²_τ + 2‖W‖²_τ` and
   `‖U − W‖²_τ ≤ 2‖U − V‖²_τ + 2‖W − V‖²_τ` for jointly measurable `U`, `V`, `W`
   (`controlNormSq_congr_enorm`, `controlNormSq_mono_right`, `controlNormSq_mono_process`,
   `controlNormSq_le_of_le`, `controlNormSq_smul`, `controlNormSq_const_mul`,
   `controlNormSq_add_le`, `controlNormSq_sub_le`).
5. **Localizing times.** The first time at which an adapted `[0, ∞]`-valued process with
   nondecreasing right-continuous paths reaches `[c, ∞]` is a stopping time (
   `isStoppingTime_hittingAfter_Ici`). For `A` adapted with nondecreasing right-continuous paths and
   `V` progressively measurable, `t ↦ ∫_{(⊥, t]} ‖V‖² dA` is adapted, and right-continuous on every
   path on which it is finite for every `t` (`measurable_lintegral_Ioc_stieltjesMeasureOfMono`,
   `isRightContinuous_lintegral_Ioc`). If moreover `∫_{(⊥, t]} ‖V‖² dA < ∞` for every `t` and `ω`,
   then: each `τ_k = controlTime A V k` is a stopping time (`isStoppingTime_controlTime`);
   `τ_k ≤ t` iff `k ≤ controlBound A V t` (`controlTime_le_iff`); `τ_k` is nondecreasing in `k` and
   every `t` is eventually `< τ_k` (`monotone_controlTime`, `exists_lt_controlTime`). Without any
   hypothesis, `A_{τ_k−} ≤ k`, `∫_{(⊥, τ_k)} ‖V‖² dA ≤ k` and `controlNormSq P A τ_k V ≤ k² P(Ω)` (
   `leftValue_controlTime_le`, `lintegral_controlTime_le`, `controlNormSq_controlTime_le`).
6. **Processes with finite variation** (Métivier, proof of 23.9). Let `F` and `G` be Banach
   spaces and `X` a process with finite variation (GeneralTheoryOfProcesses §4.2), `|X|` its
   variation process from `⊥`. For a strongly measurable path `v`,
   `‖∫_{(⊥, t]} B(v, dX)‖² ≤ ‖B‖² |X|_t ∫_{(⊥, t]} ‖v‖² d|X|`
   (`HasFiniteVariation.eNorm_stieltjesIntegral_sq_le`), and the same holds for the elementary
   integral of a simple process (`HasFiniteVariation.eNorm_integral_sq_le`). For `X` adapted with
   finite variation, `‖B‖ |X|` and `‖B‖ (1 + |X|)` are control processes of `X`
   (`HasFiniteVariation.isControlProcess`, `HasFiniteVariation.isControlProcess_one_add`); the
   left value of the second at a time `τ > ⊥` is at least `‖B‖`.

**Route.** For `add`: `‖a + b‖² ≤ 2‖a‖² + 2‖b‖²`, the supremum of a sum is at most the sum of the
suprema, and the right-hand side for `2(A₁ + A₂)` is
`4 (A₁ + A₂)_{τ−} (∫ ‖V‖² dA₁ + ∫ ‖V‖² dA₂)`, which dominates the sum of the two right-hand sides.
The lower integral is not subadditive for non-measurable functions; the right-continuity of `X₁`
and the measurability of its values make the supremum over `t < τ` of its elementary integrals
measurable, through the countable dense set of GeneralTheoryOfProcesses §0.1. For finite
variation: the elementary integral against `X` is the Stieltjes integral (§1.1), `|dX| ≤ d|X|`,
the Cauchy–Schwarz inequality against `d|X|` on `(⊥, t]`, then the supremum over `t < τ` with
`|X|_t ≤ |X|_{τ−}`. For the localizing times, `{τ_k ≤ t} = {k ≤ controlBound A V t}` by
right-continuity and monotonicity, and the integral of target 4 is computed with the
composition-product of a measure and a kernel.

*Needs:* §1.1; GeneralTheoryOfProcesses §0.1, §0.3, §1.1, §1.12, §3.3, §§4.1–4.3; Mathlib
`IsStoppingTime`, `Adapted`, `IsStronglyProgressive`, `Function.hittingAfter`, `IsRightContinuous`,
`Measure.compProd`.

**Checks.**

- *Left value and open interval at a jump.* On `ι = ℝ≥0` let `A_t = 1 + c 1_{t ≥ 1}` with a
  constant `c ≥ 1`, and `V = 0`. For every integer `2 ≤ k ≤ 1 + c`, `τ_k = controlTime A V k = 1`,
  `A_{τ_k−} = 1 ≤ k` although `A_{τ_k} = 1 + c`, and `dA((0, 1)) = 0`, so
  `controlNormSq P A τ_k W = 0` for every `W`, whatever `c`. With `A_τ` and the closed interval
  `(⊥, τ]` in place of `A_{τ−}` and `(⊥, τ)`, the same quantity would be `(1 + c) c E‖W_1‖²`.
- *Discrete time.* On ℕ every process has finite variation, `|X|_n = Σ_{1 ≤ k ≤ n} ‖X_k − X_{k−1}‖`,
  and target 6 reads
  `‖Σ_{k ≤ n} B(V_k, ΔX_k)‖² ≤ ‖B‖² (Σ_{k ≤ n} ‖ΔX_k‖) (Σ_{k ≤ n} ‖V_k‖² ‖ΔX_k‖)`, the
  Cauchy–Schwarz inequality for the weights `‖ΔX_k‖`; so `‖B‖ (1 + |X|)` controls every adapted
  process on ℕ.

### 4.2 Controls of martingales and semimartingales

Let `M` be a locally square-integrable martingale with values in a Hilbert space `F` and `B` take
values in a Hilbert space `G`. The elementary integral `N = V ●[B] M` is a locally
square-integrable martingale with jumps `B(V, ΔM)`, and the maximal inequality strictly before a
stopping time (§2.6) bounds `E sup_{t < τ} ‖N_t‖²` by `4 E(⟨N⟩_{τ−} + Σ_{s < τ} ‖ΔN_s‖²)`. A
comparison of predictable quadratic variations bounds both terms by
`‖B‖² ∫_{(⊥, τ)} ‖V‖² d(⟨M⟩ + J)`, with `J` the sum of the squared jumps of `M`, and the constant
`1` takes care of the left value. With §4.1 this gives a control process of every Hilbert-valued
semimartingale. The constants differ from Métivier's (23.9, 23.14): his control
`8(⟨M⟩ + [M]) + 2(2 ∨ |A|)` of `X = X_⊥ + M + A` is not a control process in the sense of §4.1,
whose inner integral runs over the open interval `(⊥, τ)`, since `2 ∨ |A|` puts no mass on the
intervals where `|A| < 2` (see the Checks). The correct control process is
`2(1 + 4‖B‖²(⟨M⟩ + J) + ‖B‖(1 + |A|))`. Standing assumptions: those of the conventions, `F` and
`G` Hilbert.

**Definitions.**

- **Sum of the squared jumps.** `jumpSqSumReal M t ω = Σ_{s ≤ t} ‖ΔM_s(ω)‖²`, the real version of
  `jumpSqSum` (§2.6), if `Σ_{s ≤ u} ‖ΔM_s(ω)‖² < ∞` for every `u`, and `0` for every `t` otherwise,
  so that all its paths are nondecreasing and right-continuous (`jumpSqSumReal`).
- **Control process of a martingale.** `martingaleControl B M P 𝓕 = 1 + 4‖B‖² (⟨M⟩ + J)`, with
  `⟨M⟩ = predQuadVariation M P 𝓕` (§2.2) and `J = jumpSqSumReal M` (`martingaleControl`).
- **Control process of a semimartingale.** For processes `M` and `A`,
  `semimartingaleControl B M A P 𝓕 = 2 (martingaleControl B M P 𝓕 + ‖B‖ (1 + |A|))`, with `|A|`
  the variation process of `A` from `⊥` (`semimartingaleControl`).

**Targets.**

1. **Sum of the squared jumps.** `jumpSqSumReal M` is nonnegative with nondecreasing
   right-continuous paths, vanishes for a process constant in time, and equals the `[0, ∞]`-valued
   sum on paths where all the sums are finite (`jumpSqSumReal_nonneg`, `monotone_jumpSqSumReal`,
   `isRightContinuous_jumpSqSumReal`, `jumpSqSumReal_const`, `jumpSqSumReal_of_ne_top`). For `M`
   adapted with càdlàg paths and almost surely finite sums, it is adapted
   (`StronglyAdapted.jumpSqSumReal`). The atom at `a` of the Stieltjes measure of a nondecreasing
   right-continuous function is its jump at `a` (`stieltjesMeasureOfMono_singleton`); for `dJ` it
   dominates `‖ΔM_a‖²`, and `Σ_{s < u} g(s) ‖ΔM_s‖² ≤ ∫_{(⊥, u)} g dJ` for `g ≥ 0`
   (`enorm_jump_sq_le_stieltjesMeasureOfMono_jumpSqSumReal`, `tsum_mul_enorm_jump_sq_le`). It is
   invariant under linear isometries of the values, for paths with left limits
   (`jumpSqSumReal_linearIsometry_comp`).
2. **Adding one.** If `A` is adapted, nonnegative, with nondecreasing right-continuous paths, and
   `E sup_{t < τ} ‖(V ●[B] X)_t‖² ≤ E ∫_{(⊥, τ)} ‖V‖² dA` for every simple `V` and stopping time
   `τ`, then `1 + A` is a control process of `X` (`IsControlProcess.one_add_of_lintegral_iSup_le`).
3. **Elementary integrals against martingales.** For `M ∈ ℳ²_loc` and a simple `V`,
   `V ●[B] M ∈ ℳ²_loc` (`SimpleProcess.isLocallySquareIntegrable_integral`). For `M ∈ ℳ²`,
   `s ≤ t` and `A ∈ 𝓕_s`,
   `E[1_A ‖(V ●[B] M)_t − (V ●[B] M)_s‖²] ≤ ‖B‖² E[1_A ∫_{(s, t]} ‖V‖² d⟨M⟩]`
   (`IsSquareIntegrable.setLIntegral_enorm_integral_sub_sq_le`).
4. **Comparison of predictable quadratic variations.** Almost surely, for all `t`,
   `⟨V ●[B] M⟩_t ≤ ‖B‖² ∫_{(⊥, t]} ‖V‖² d⟨M⟩`, for `M ∈ ℳ²`
   (`IsSquareIntegrable.ae_predQuadVariation_integral_le`) and for `M ∈ ℳ²_loc` with càdlàg
   paths (`SimpleProcess.ae_ofReal_predQuadVariation_integral_le`).
5. **Control process of a locally square-integrable martingale** (Métivier, proof of 23.9, with
   the constants of the convention of §4.1). For `M ∈ ℳ²_loc` adapted with càdlàg paths,
   `1 + 4‖B‖² (⟨M⟩ + J)` is a control process of `M`
   (`IsLocallySquareIntegrable.isControlProcess`,
   `IsLocallySquareIntegrable.isControlProcess_martingaleControl`). No assumption `M_⊥ = 0` is
   needed.
6. **Control process of a semimartingale** (Métivier 23.9, 23.14, with the constants of the
   convention of §4.1). If
   `X = X_⊥ + M + A` up to indistinguishability, with `M ∈ ℳ²_loc` adapted with càdlàg paths and
   `A` adapted with finite variation, then `semimartingaleControl B M A P 𝓕` is a control process
   of `X` (`isControlProcess_semimartingaleControl`, `exists_isControlProcess`). By Métivier's
   form of semimartingales (§3.1 target 5), with `N` adapted and càdlàg since
   `N = X − X_⊥ − A` (`IsSemimartingale.exists_decomposition`), every semimartingale with values in
   `F` has such a decomposition, hence a control process for every `B`
   (`IsSemimartingale.exists_isControlProcess`).

**Route.** Target 4: for `M ∈ ℳ²` and a simple `V`, `K = ‖B‖² ∫ ‖V‖² d⟨M⟩` is predictable,
nondecreasing, càdlàg and vanishes at `⊥`; target 3 applied to the simple processes
`1_{(s, t] × A} V` shows that `K − ⟨N⟩`, `N = V ●[B] M`, is a submartingale, and the uniqueness
of the Doob–Meyer decomposition (GeneralTheoryOfProcesses §3.3) shows that it is nondecreasing.
The case of `ℳ²_loc` follows by localization, with the local uniqueness of
GeneralTheoryOfProcesses §3.3. Target 5: by the maximal inequality strictly before `τ` (§2.6),
`E sup_{t < τ} ‖N_t‖² ≤ 4 E(⟨N⟩_{τ−} + Σ_{s < τ} ‖ΔN_s‖²)`; the jump of the elementary integral is
`ΔN = B(V, ΔM)` (§1.1), so `Σ_{s < τ} ‖ΔN_s‖² ≤ ‖B‖² ∫_{(⊥, τ)} ‖V‖² dJ` by target 1, and
`⟨N⟩_{τ−} = sup_{t < τ} ⟨N⟩_t ≤ ‖B‖² ∫_{(⊥, τ)} ‖V‖² d⟨M⟩` by target 4. Target 2 adds the
constant. Target 6: `add` of §4.1 with the control `‖B‖ (1 + |A|)` of §4.1 target 6, then
`IsControlProcess.congr`, since `M_⊥ + A_⊥ = 0`.

*Needs:* §1.1, §§2.1–2.3, §2.6, §3.1, §4.1; GeneralTheoryOfProcesses §0.2, §1.12, §2.5, §3.3,
§§4.2–4.3, §4.6.

**Checks.**

- *Métivier's constant.* On `ι = ℝ≥0` with any filtration, let `X_t = t`, `B` the multiplication
  of `ℝ`, `V = 1_{(0, 1]}` and `τ = 1`. Then `E sup_{t < 1} |(V ●[B] X)_t|² = P(Ω)`. The process
  `C = 2(2 ∨ |X|)` equals `4` on `[0, 1]`, so the right-hand side of the control inequality for
  `C` is `4 · dC((0, 1)) · P(Ω) = 0`: `C` is not a control process. The control process
  `‖B‖ (1 + |X|) = 1 + t` of §4.1 gives the right-hand side `2 P(Ω)`.
- *Discrete time.* On ℕ, where paths are càdlàg, for `M ∈ ℳ²`
  `⟨M⟩_n = Σ_{1 ≤ k ≤ n} E[‖ΔM_k‖² | 𝓕_{k−1}]`, `J_n = Σ_{k ≤ n} ‖ΔM_k‖²`, and
  `1 + 4‖B‖²(⟨M⟩ + J)` controls `M`.

### 4.3 Construction of the integral

Let `X` have right-continuous paths and strongly measurable values, `A` be a control process of `X`
and `V` a predictable process with `∫_{(⊥, t]} ‖V‖² dA < ∞` for every `t` and every `ω`. Along the
localizing times `τ_k = controlTime A V k` of §4.1, the squared seminorms `controlNormSq P A τ_k`
are the squared norms of `L²(ν_k)` for the finite control measures `ν_k`, and `V ∈ L²(ν_k)`
(Métivier 24.1, Lemma 2). The integral is defined without the space of processes on `[[⊥, τ[[` that
Métivier completes: one chooses simple processes `Wₙ` whose seminorms of `Wₙ − V` at every `τ_k`
decrease geometrically, the elementary integrals `Wₙ ●[B] X` then converge almost surely, uniformly
on each `{t < τ_k}` (Borel–Cantelli), and the integral is their pointwise limit. No gluing is
needed, and the limit does not depend on the sequence nor on the control process, up to
indistinguishability.

**Definitions.**

- **Integrability with respect to a control process.** `IsControlIntegrable 𝓕 A V`: `V` is
  predictable (`IsStronglyPredictable`) and `∫_{(⊥, t]} ‖V_s(ω)‖² dA_s(ω) < ∞` for every `t ∈ ι`
  and every `ω` (a lower integral against the Stieltjes measure of the path of `A`).
- **Approximating sequence.** `IsApproxSeq B X A V W P`, for `W : ℕ → SimpleProcess E 𝓕`: `A` is
  a control process of `X`, `V` is integrable with respect to `A`, and for every `k` there is
  `C_k < ∞` with `controlNormSq P A (controlTime A V k) (Wₙ − V) ≤ C_k 4^{−n}` for every `n`.
- **`X`-integrable processes.** `IsStochIntegrable B V X 𝓕 P`: there is a control process `A` of
  `X` such that `V` is integrable with respect to `A`.
- **The integral.** `stochIntegral B V X 𝓕 P : ι → Ω → G`: if some control process of `X` and
  some approximating sequence `W` for it exist, chosen once and for all, the pointwise limit
  `limUnder atTop (n ↦ (Wₙ ●[B] X)_t(ω))` (Mathlib's `Filter.limUnder`, a junk value where the limit
  does not exist); `0` otherwise.

**Targets.**

1. **Density of simple processes.** For a finite measure `ν` on `ι × Ω` and a predictable `V` with
   `∫ ‖V‖² dν < ∞`, for every `ε > 0` some simple `W` has `∫ ‖W − V‖² dν < ε`
   (`SimpleProcess.exists_lintegral_sub_lt`), a restatement of the density of §1.2.
2. **Existence of approximating sequences** (Métivier 24.1, Lemma 1). For `P` finite, every `V`
   integrable with respect to a control process `A` of `X` has an approximating sequence
   (`exists_isApproxSeq`); every `X`-integrable `V` has one for some control process
   (`IsStochIntegrable.exists_isApproxSeq`, `IsApproxSeq.isStochIntegrable`).
3. **Almost sure uniform convergence** (Métivier 24.1, Lemma 1). Let `X` have right-continuous
   paths and strongly measurable values. If `controlNormSq P A τ (W_{n+1} − Wₙ) ≤ C 4^{−n}` with
   `C < ∞`, then almost surely `Wₙ ●[B] X` converges uniformly on `{t < τ}`
   (`ae_tendstoUniformlyOn_of_controlNormSq_le`). For an approximating sequence, almost surely the
   convergence is uniform on `{t < τ_k}` for every `k` and pointwise for every `t`
   (`IsApproxSeq.ae_tendstoUniformlyOn`, `IsApproxSeq.ae_tendsto`).
4. **Independence of the choices** (Métivier 24.1, Lemmas 2 and 3). Let `X` be as in target 3,
   with right-continuous paths and strongly measurable values. If `Wₙ ●[B] X → Y` and
   `W'ₙ ●[B] X → Y'` almost surely on `{t < τ}` and `controlNormSq P A τ (Wₙ − W'ₙ) → 0`, then
   `Y = Y'` on `{t < τ}` almost surely (`ae_eq_of_tendsto_controlNormSq`). Two approximating
   sequences for any two control processes give indistinguishable limits (`IsApproxSeq.ae_eq`,
   through `IsApproxSeq.ae_eq_of_le` and `IsControlIntegrable.add_control`). Hence, for every
   control process and every approximating sequence `W`, almost surely
   `(Wₙ ●[B] X)_t → (∫ B(V, dX))_t` for all `t` (`IsApproxSeq.ae_tendsto_stochIntegral`). More
   generally, if `controlNormSq P A ρ_k (Wₙ − V) → 0` for stopping times `ρ_k` with every `t`
   eventually `< ρ_k`, and `Wₙ ●[B] X → Y` almost surely, then `Y` is indistinguishable from
   `∫ B(V, dX)` (`ae_eq_stochIntegral_of_tendsto`).
5. **Basic properties.** `(∫ B(V, dX))_⊥ = 0`, and `∫ B(V, dX) = 0` when `X` is constant in time
   (`stochIntegral_bot`, `stochIntegral_const_right`). The values are strongly measurable when
   those of `X` are, and the integral is adapted when `X` is, with no completeness of the
   filtration (`stronglyMeasurable_stochIntegral`, `stronglyAdapted_stochIntegral`). For `P`
   finite, `X` with right-continuous paths and strongly measurable values and `V` `X`-integrable:
   the paths are almost surely right-continuous (`ae_isRightContinuous_stochIntegral`); for a
   simple `V`, `∫ B(V, dX)` is indistinguishable from `V ●[B] X` (`stochIntegral_simpleProcess`);
   a predictable `V'` equal to `V` on `(⊥, ∞)` is `X`-integrable with an indistinguishable integral
   (`stochIntegral_congr_of_bot_lt`); if `Y − Y_⊥` and `X − X_⊥` are indistinguishable and `Y` is
   right-continuous with strongly measurable values, `V` is `Y`-integrable and the integrals are
   indistinguishable (`IsStochIntegrable.congr`, `stochIntegral_congr`); for a linear isometry
   equivalence `φ : E' ≃ₗᵢ[ℝ] E`, the integral of `V` for `B ∘ φ` is that of `φ ∘ V` for `B`
   (`ae_stochIntegral_comp_linearIsometryEquiv`).
6. **The integrable processes.** For any `A`: simple processes, constants and bounded predictable
   processes are integrable with respect to `A`; integrability passes to predictable processes
   dominated by an integrable one, to norms, sums, scalar multiples, negatives and differences, to
   `cA` for `c ≥ 0`, and, when `A₁` and `A₂` have nondecreasing right-continuous paths, from `A₁`
   and `A₂` to `A₁ + A₂`
   (`SimpleProcess.isControlIntegrable`, `IsControlIntegrable.const`, `.of_bound`,
   `.of_norm_le`, `.norm`, `.add`, `.smul`, `.neg`, `.sub`, `.const_mul_control`,
   `.add_control`). Locally bounded predictable processes are integrable with respect to every
   `A` (`IsControlIntegrable.of_bddAbove`), and on an index whose intervals `[⊥, t]` are finite,
   such as ℕ, every predictable process is (`IsControlIntegrable.of_locallyFiniteOrderBot`). Simple
   and locally bounded predictable processes are `X`-integrable for every `X` with a control
   process (`SimpleProcess.isStochIntegrable`, `isStochIntegrable_of_bddAbove`).
7. **Linearity in the integrand.** For `V₁`, `V₂` integrable with respect to a common control
   process `A` of `X`: `∫ B(V₁ + V₂, dX) = ∫ B(V₁, dX) + ∫ B(V₂, dX)`, `∫ B(cV, dX) = c ∫ B(V, dX)`,
   and likewise for `−V` and `V₁ − V₂` (`stochIntegral_add`, `stochIntegral_smul`,
   `stochIntegral_neg`, `stochIntegral_sub`). If `V₁` is `X`-integrable and `V₂` locally bounded
   predictable, `V₁ + V₂` is `X`-integrable with the sum of the integrals
   (`IsStochIntegrable.add_of_bddAbove`).
8. **The control inequality for the integral** (Métivier 24.4). For `V` integrable with respect
   to a control process `A` of `X` and every stopping time `τ`,
   `E sup_{t < τ} ‖(∫ B(V, dX))_t‖² ≤ controlNormSq P A τ V`
   (`lintegral_iSup_stochIntegral_le`, with `liminf_controlNormSq_le`).
9. **Dominated convergence** (Métivier 24.2, 26.3). Let `A` control `X`, `V'ₙ` predictable with
   `V'ₙ → V` pointwise and `‖V'ₙ‖ ≤ Φ` for a real `Φ` integrable with respect to `A`. Then `V` and
   the `V'ₙ` are integrable with respect to `A`, and a subsequence of `∫ B(V'ₙ, dX)` converges
   almost surely to `∫ B(V, dX)`, uniformly on every `[⊥, T]`
   (`exists_subseq_tendstoUniformlyOn_stochIntegral`).
10. **Monotone class principle.** A property of processes that holds for simple processes, is
    stable under sums of bounded predictable processes and under pointwise limits of uniformly
    bounded predictable processes holds for every bounded predictable process
    (`IsControlIntegrable.induction_of_norm_le`). A property that holds for simple processes, is
    stable under sums of processes integrable with respect to `A` and under pointwise limits
    dominated by a real process integrable with respect to `A` holds for every process integrable
    with respect to `A` (`IsControlIntegrable.induction`).

**Route.** Target 2: with `c_k = (2^k (k² P(Ω) + 1))^{−1}`, the measure `μ = Σ_k c_k ν_k` is
finite and `V ∈ L²(μ)` by §4.1 targets 4–5; target 1 gives simple `Wₙ` with
`∫ ‖Wₙ − V‖² dμ < 4^{−n}`, hence `controlNormSq P A τ_k (Wₙ − V) ≤ c_k^{−1} 4^{−n}`. Target 3:
the control inequality bounds `E sup_{t < τ} ‖((W_{n+1} − Wₙ) ●[B] X)_t‖²` by `C 4^{−n}`; with
`x ≤ 2^{−n} + 2^n x²` the series of the expected suprema converges, so the telescoping series
converges uniformly on `{t < τ}` almost surely; the suprema are measurable by right-continuity of
`X`. Target 4: if `Yₙ → Y'` before `τ` pointwise and `E sup_{t < τ} ‖Yₙ − Z‖² → 0`, then `Y' = Z`
before `τ`; for control processes `A ≤ A'` with `dA ≤ dA'` the seminorms are comparable, and two
arbitrary control processes are compared with `A₁ + A₂`, which is a control process (§4.1) for
which `V` is integrable. Right-continuity: uniform limits of right-continuous functions on the
open sets `{t < τ_k}`, which exhaust `ι`. Target 8: Fatou's lemma along the approximating
sequence. Target 9: with `σ_k = controlTime A Φ k`, linearity for the common control `A` and
target 8 give `E sup_{t < σ_k} ‖∫ B(V'ₙ − V, dX)‖² ≤ controlNormSq P A σ_k (V'ₙ − V)`, which
tends to `0` by dominated convergence for the finite measure `ν_{σ_k}` with the bound `4Φ²`; a
diagonal subsequence with summable errors converges almost surely, uniformly on every
`{t < σ_k}`, hence on every `[⊥, T]`. Target 10: indicators of predictable sets by the π–λ
theorem applied to the predictable rectangles (GeneralTheoryOfProcesses §1.2), bounded
predictable processes by simple functions with the same bound, then the truncations
`V 1_{‖V‖ ≤ n}` dominated by `‖V‖`.

*Needs:* §1.2, §4.1; GeneralTheoryOfProcesses §0.1, §0.3, §1.2, §1.12; Mathlib `Filter.limUnder`,
`TendstoUniformlyOn`, `MemLp`, `MeasurableSpace.induction_on_inter`.

**Checks.**

- *Conventions at `⊥`.* For every `V` and `X`, `(∫ B(V, dX))_⊥ = 0`, and `∫ B(V, dX) = 0` when
  `X` is constant in time; for `X` right-continuous with strongly measurable values and a control
  process, the integral of the process equal to `e` at `⊥` and to `0` after `⊥` is
  indistinguishable from `0` (target 5).
- *Discrete time.* On ℕ, every predictable process is integrable with respect to every `A`
  (target 6), so `∫ B(V, dX)` is defined for every predictable `V` as soon as `X` has a control
  process.

### 4.4 Jumps, stopping, linearity and associativity

This section proves the identities of the integral of §4.3 that are first checked on simple
processes and extended by the monotone class principle (§4.3 target 10) and dominated convergence:
jumps, stopping of the integrand and of the integrator, linearity in the integrator and
associativity (Métivier 24.3, 24.4). It also identifies the integral against a process with finite
variation with the pathwise Stieltjes integral. The jump convention is that of
`Function.jump`, so the statements hold on ℕ as well. Standing assumptions: those of §4.3, `G` a
Banach space, `P` finite.

**Definitions.**

- **Métivier's `λ^A(V)`.** `sqNormIntegral A V t ω` is `∫_{(⊥, t]} ‖V_s(ω)‖² dA_s(ω)` as a real
  number, `0` where the integral is infinite (`sqNormIntegral`).

**Targets.**

1. **Jumps** (Métivier 24.3 (1°), §26). For `X` with càdlàg paths and strongly measurable values
   and `V` `X`-integrable: the paths of `∫ B(V, dX)` are almost surely càdlàg
   (`ae_isCadlag_stochIntegral`), almost surely `Δ(∫ B(V, dX))_t = B(V_t, ΔX_t)` for all `t`
   (`ae_jump_stochIntegral`), and the integral has no jumps when `X` has none
   (`ae_jump_stochIntegral_eq_zero`). A uniform limit on a left neighbourhood of `t` of functions
   with left limits at `t` has a left limit at `t` (`exists_tendsto_nhdsLT_of_tendstoUniformlyOn`).
2. **Stopping the integrand** (Métivier 24.3). For a stopping time `τ`, `1_{[[⊥, τ]]} V` is
   predictable when `V` is, and integrable with respect to `A` when `V` is
   (`IsStronglyPredictable.ite_le`, `IsControlIntegrable.ite_le`). For `X` càdlàg with strongly
   measurable values, `A` a control process and `V` integrable with respect to `A`: if `V = 0` on
   `[[⊥, τ]]`, the integral vanishes on `[[⊥, τ]]` (`ae_stochIntegral_eq_zero_of_eq_zero`); if
   `V = 0` on `]]τ, ∞[[`, the integral is constant after `τ`
   (`ae_stoppedProcess_stochIntegral_of_eq_zero`, from the deterministic case
   `ae_stochIntegral_eq_min_of_eq_zero` on events of `𝓕_s`); and
   `(∫ B(V, dX))^τ = ∫ B(1_{[[⊥, τ]]} V, dX)` (`ae_stoppedProcess_stochIntegral`).
3. **Stopping the integrator** (Métivier 24.3). For `X` adapted and càdlàg and `V` `X`-integrable,
   `V` is `X^τ`-integrable and `∫ B(V, dX^τ) = (∫ B(V, dX))^τ` (`ae_stochIntegral_stoppedProcess`).
   For `X` adapted and right-continuous, `∫ B(V, d(1_{σ > ⊥} X^σ)) = 1_{σ > ⊥} (∫ B(V, dX))^σ`
   for every stopping time `σ` (`stochIntegral_stopIndicator`).
4. **Linearity in the integrator.** If `A₁` controls `X₁`, `A₂` controls `X₂`, both are
   right-continuous with strongly measurable values and `V` is integrable with respect to `A₁` and
   to `A₂`, then `V` is `(X₁ ± X₂)`-integrable and `∫ B(V, d(X₁ ± X₂)) = ∫ B(V, dX₁) ± ∫ B(V, dX₂)`
   (`stochIntegral_add_right`, `stochIntegral_sub_right`); `V` is `cX`-integrable with
   `∫ B(V, d(cX)) = c ∫ B(V, dX)` (`stochIntegral_smul_right`, `stochIntegral_neg_right`).
5. **Associativity** (Métivier 24.4 (1°) and (2°)). The process `λ^A(V)` is nonnegative, adapted,
   with nondecreasing right-continuous paths, and `dλ^A(V) = ‖V‖² dA` on `(⊥, ∞)`
   (`sqNormIntegral_nonneg`, `IsControlIntegrable.monotone_sqNormIntegral`,
   `.isRightContinuous_sqNormIntegral`, `.adapted_sqNormIntegral`,
   `.stieltjesMeasureOfMono_sqNormIntegral`). Let `B₁ : E' →L[ℝ] G →L[ℝ] I`,
   `B₃ : E' →L[ℝ] E →L[ℝ] J` and `B₄ : J →L[ℝ] F →L[ℝ] I` satisfy
   `B₁(w, B(v, x)) = B₄(B₃(w, v), x)`, with `I` Banach, and let `A` control `X` for `B` and for
   `B₄`. For `V` integrable with respect to `A`: `B₃(W, V)` is integrable with respect to `A` for
   bounded predictable `W` (`IsControlIntegrable.bilin`), with
   `controlNormSq P A τ (B₃(W, V)) ≤ controlNormSq P A' τ W` for
   `A' = ‖B₃‖ (A + λ^A(V))` (`IsControlIntegrable.lintegral_bilin_le`,
   `IsControlIntegrable.controlNormSq_bilin_le`). Every process `S` indistinguishable from
   `∫ B(V, dX)` has the control process `A'` for `B₁` (`isControlProcess_stochIntegral`). If `S`
   moreover has right-continuous paths and strongly measurable values and `W` is integrable with
   respect to `A'`, then `B₃(W, V)` is integrable with respect to `A` and
   `∫ B₁(W, dS) = ∫ B₄(B₃(W, V), dX)` (`ae_stochIntegral_stochIntegral`; for simple `W`,
   `SimpleProcess.ae_integral_stochIntegral`).
6. **Processes with finite variation** (Métivier 24.4 (3°)). For `F` Banach, `X` adapted with finite
   variation and `V` predictable with `∫_{(⊥, t]} ‖V‖² d|X| < ∞` for every `t` and `ω`, `∫ B(V, dX)`
   is indistinguishable from the pathwise Stieltjes integral `stieltjesIntegralProcess B V X`
   (GeneralTheoryOfProcesses §4.3)
   (`HasFiniteVariation.stochIntegral_ae_eq_stieltjesIntegralProcess`). On the way: such a path is
   integrable against the Stieltjes measure of the path of `X` on `[⊥, t]`
   (`HasFiniteVariation.integrable_stieltjesMeasureIic`), and for `A` adapted with nondecreasing
   right-continuous paths, `ω ↦ ∫_{{s : (s, ω) ∈ J}} f(s, ω) dA_s(ω)` is measurable for measurable
   `J ⊆ ι × Ω` and jointly measurable `f ≥ 0` (`measurable_setLIntegral_stieltjesMeasureOfMono`).

**Route.** Jumps: the identity holds for simple processes (§1.1), is stable under sums by
linearity, and under dominated limits because the subsequence of §4.3 target 9 converges
uniformly on `[⊥, t]` and the jumps at `t` of uniformly convergent functions with left limits
converge; the monotone class principle concludes, for all `t` at once and with no section
theorem. Stopping the integrand: the control inequality only bounds the integral on the open
interval `[[⊥, σ[[`, so the value at `τ` comes from the jump. Constancy after `τ` is first proved
at deterministic times `s` on events of `𝓕_s`, with the simple processes `1_{(s, ∞) × F} W`, then
extended to `τ` through the countable dense set (GeneralTheoryOfProcesses §0.1) and
right-continuity. Stopping the integrator: `(W ●[B] X)^τ = W ●[B] X^τ` for simple `W`
(GeneralTheoryOfProcesses §1.12), the identity of target 2, and the characterization of §4.3
target 4. Associativity: for `W` a
simple process, both sides are linear in `W` and agree on `1_{(s, t] × F} w` by pulling out
bounded `𝓕_s`-measurable factors; then `‖B₃(w, v)‖² ≤ ‖B₃‖ ‖w‖² · ‖B₃‖ (1 + ‖v‖²)` and
`A'_{τ−} ≥ ‖B₃‖ A_{τ−}` give the control inequality for `S` from that of `X` for `B₄`, and the
monotone class principle for `A'` extends the identity. Métivier's control `∫ (1 + ‖V‖²) dA` is
replaced by `A + ∫ ‖V‖² dA`, which accounts for `A_⊥`. The integrator `S` must have
right-continuous paths everywhere while `∫ B(V, dX)` is right-continuous only almost surely, hence
the statement for any right-continuous `S` indistinguishable from it. Finite variation: with the
control `‖B‖ (1 + |X|)`, whose left value at `τ > ⊥` is at least `‖B‖`, an approximating sequence
gives `∫_{(⊥, t]} ‖Wₙ − V‖² d|X| → 0` almost surely for every `t`, and by Cauchy–Schwarz the
Stieltjes integrals of the `Wₙ`, which are their elementary integrals, converge to that of `V`.

*Needs:* §1.1, §4.1, §4.3; GeneralTheoryOfProcesses §0.1, §0.2, §1.1, §1.4, §1.12, §§4.1–4.3.

**Checks.**

- *Discrete time.* On ℕ, almost surely `(∫ B(V, dX))_n − (∫ B(V, dX))_{n−1} = B(V_n, X_n − X_{n−1})`
  for every `n ≥ 1` (target 1 with the predecessor convention); with the value `0` at `0`, the
  integral is the discrete transform `Σ_{1 ≤ k ≤ n} B(V_k, X_k − X_{k−1})`.
- *Stopping at `⊥`.* For `τ = ⊥`, the stopped integral is `0`, and `1_{[[⊥, ⊥]]} V` vanishes on
  `(⊥, ∞)`, so its integral is `0` as well (§4.3 target 5): target 2 is consistent with the
  convention that the integrand at `⊥` plays no role.

### 4.5 Lenglart's inequality and convergence in probability

The convergence uniformly on compacts in probability (ucp) is the mode of convergence of the
integral: the dominated convergence theorem holds in ucp for the whole sequence, through an
inequality of Lenglart type deduced from the control inequality. This section also proves
Lenglart's domination inequality in its general form and domination lemmas for increasing
processes, which Layer 5 uses, and extends the integral to integrators whose paths are only almost
surely right-continuous.

**Definitions.**

- **Convergence uniformly on compacts in probability.** For processes `Yₙ, Y' : ι → Ω → G` and
  any measure `P`, `TendstoUcp P Y Y'`: for every `T ∈ ι` and every `ε > 0` in `[0, ∞]`,
  `P{ω : ε ≤ sup_{t ≤ T} ‖Yₙ(t, ω) − Y'(t, ω)‖} → 0` as `n → ∞` (outer measure of a set that need
  not be measurable; supremum in `[0, ∞]`).

**Targets.**

1. **Convergence in ucp.** It implies convergence in measure at each time
   (`TendstoUcp.tendstoInMeasure`). For `ι` directed, nonempty, with a countably generated filter
   `atTop`: it is unaffected by replacing the processes or the limit by indistinguishable ones
   (`TendstoUcp.congr`, `TendstoUcp.congr_right`); limits are unique up to indistinguishability
   (`TendstoUcp.ae_eq`); a subsequence converges almost surely, uniformly on every `[⊥, T]`
   (`TendstoUcp.exists_subseq_ae_tendstoUniformlyOn`). It is preserved by continuous linear maps
   (`TendstoUcp.continuousLinearMap_comp`, through `measure_le_iSup_enorm_le_of_ae_eq_comp`).
2. **An inequality of Lenglart type for the integral.** For `A` a control process of `X`
   (right-continuous, strongly measurable values), `V` integrable with respect to `A`, `T ∈ ι`,
   `0 < ε < ∞` and `η ∈ [0, ∞]`:
   `P(sup_{t ≤ T} ‖(∫ B(V, dX))_t‖ ≥ ε) ≤ η P(Ω) / ε² + P(A_T ∫_{(⊥, T]} ‖V‖² dA ≥ η)`
   (`measure_le_iSup_stochIntegral_le`, with `controlNormSq_hittingAfter_le`).
3. **Dominated convergence in ucp.** Under the hypotheses of §4.3 target 9,
   `∫ B(V'ₙ, dX) → ∫ B(V, dX)` in ucp, for the whole sequence (`tendstoUcp_stochIntegral`). For a
   Hilbert-valued semimartingale `X` (§3.1), `G` Hilbert and the usual conditions, this holds with
   a locally bounded predictable domination `Φ` (`IsSemimartingale.tendstoUcp_stochIntegral`).
4. **Lenglart's inequality** (Jacod–Shiryaev I.3.30; for predictable `A`, Lenglart 1977,
   Théorème I). Under the full conventions,
   let `X` be a real adapted
   process with right-continuous paths and `A` a real adapted process with nondecreasing
   right-continuous paths, `A_⊥ = 0`, such that `E[X_τ⁺] ≤ E[A_τ]` for every stopping time
   `τ ≤ T`. Then for `ε, η > 0`,
   `P(∃ t ≤ T, X_t ≥ ε) ≤ (η P(Ω) + E[sup_{t ≤ T} ΔA_t]) / ε + P(A_T ≥ η)`
   (`measure_exists_le_le_add_div_of_dominated`), and without the jump term if `A` is predictable
   (`measure_exists_le_le_add_div_of_dominated_of_isStronglyPredictable`).
5. **Domination of increasing processes.** Under the full conventions: if increasing `Gₙ ↑ F` and
   for every `δ > 0` some `c < ∞` has `P(Gₙ ≥ b) ≤ δ + c/b` for all `b ≠ 0` and `n`, then
   `F < ∞` almost surely (`measure_eq_top_eq_zero_of_forall_measure_le`). For `C` adapted
   right-continuous, a stopping time `ρ` and stopping times `σ_k → ⊤` almost surely with
   `E[1_{ρ ∧ σ_k > ⊥} C_{T ∧ ρ ∧ σ_k}⁺] ≤ B`, `P(C_T ≥ b) ≤ P(ρ ≤ T) + B/b`
   (`measure_le_add_div_of_lintegral_stopIndicator_le`). If `U = L + C` with `L` a local
   martingale vanishing at `⊥` and `C ≥ 0` adapted right-continuous, and `U ≤ g` up to `ρ` and `T`
   for an integrable `g ≥ 0`, then `P(C_T ≥ b) ≤ P(ρ ≤ T) + E[g]/b`
   (`measure_le_add_div_of_isLocalMartingale_of_le`). The first time `ρ` at which `|U| ≥ a`, for
   `U` càdlàg adapted vanishing at `⊥` with jumps bounded by `c`, is a stopping time with
   `|U| < a` before `ρ` and `|U| ≤ a + c` up to `ρ` (`exists_isStoppingTime_abs_lt_and_abs_le_add`);
   with `p = P(sup_{t ≤ T} |U_t| ≥ a)`, `P(C_T ≥ b) ≤ p + (a P(Ω) + c p)/b`
   (`measure_le_add_add_mul_div_of_jump_le`). For a real `W ∈ ℳ²_loc` adapted, càdlàg, vanishing
   at `⊥`, with jumps bounded by `c`:
   `P(⟨W⟩_T + Σ_{s ≤ T} |ΔW_s|² ≥ b) ≤ p + 2 (a² P(Ω) + (a + c)² p)/b`
   (`measure_le_add_mul_add_mul_div_of_isLocallySquareIntegrable`).
6. **Almost surely right-continuous integrators.** A process with almost surely right-continuous
   paths and strongly measurable values is indistinguishable from one with right-continuous paths
   and strongly measurable values, equal to `0` on a measurable null set
   (`exists_isRightContinuous_ae_eq`). The integrals against indistinguishable integrators, one
   of which is right-continuous with strongly measurable values, are indistinguishable, with no
   integrability of `V` (`ae_stochIntegral_eq_of_ae_eq`). For `X` almost surely right-continuous:
   the characterization by approximating sequences, linearity and dominated convergence in ucp
   (`IsApproxSeq.ae_tendsto_stochIntegral_of_ae`, `stochIntegral_add_of_ae`,
   `stochIntegral_smul_of_ae`, `tendstoUcp_stochIntegral_of_ae`).

**Route.** Target 2: let `ρ` be the first time at which `C_t = A_t ∫_{(⊥, t]} ‖V‖² dA` reaches
`η`, a stopping time (§4.1 target 5). Before `ρ`, `C < η`, so `controlNormSq P A ρ V ≤ η P(Ω)`;
`{sup_{t ≤ T} ≥ ε} ⊆ {ρ ≤ T} ∪ {sup_{t < ρ} ≥ ε}`, `{ρ ≤ T} ⊆ {C_T ≥ η}`, and Chebyshev's
inequality with the control inequality of §4.3 target 8. Target 3: target 2 for `V'ₙ − V` with the
common control process, and `A_T ∫_{(⊥, T]} ‖V'ₙ − V‖² dA → 0` pathwise by dominated convergence.
Target 4: apply the domination at `τ = S ∧ R ∧ T`, `S` the first time `X ≥ ε`, `R` the first time
`A ≥ η`; on `{A_T < η}`, `R > T` and `X_τ ≥ ε` as soon as `X` reaches `ε` before `T`, while
`A_τ ≤ η + ΔA_R` on `{τ = R}` and `A_τ < η` otherwise. For a predictable `A`, `R` is a predictable
time (GeneralTheoryOfProcesses §4.2); along an announcing sequence `σₙ` of `R`
(GeneralTheoryOfProcesses §§1.5, 1.9), `A_{σₙ} < η`, and the domination is applied at
`S ∧ σₙ ∧ T`. Target 5: optional stopping for the local martingale `L` along a localizing
sequence; for `W ∈ ℳ²_loc`, stop at `τ = ρ ∧ σ_k`, with `ρ` the first time `|W| ≥ a` and `σ_k`
a localizing sequence: the stopped `W` is in `ℳ²`, `|W_{T ∧ τ}|` is at most `a` off `{ρ ≤ T}` and
`a + c` on it, and both `E⟨W⟩_{T ∧ τ}` (§2.2) and `E Σ_{s ≤ T ∧ τ} |ΔW_s|²` (Bessel's inequality,
§2.6) are at most `E|W_{T ∧ τ}|²`. Target 6: change `X` to `0` on a measurable null set containing
the paths that are not right-continuous.

*Needs:* §2.1, §2.2, §2.6, §3.1, §§4.1–4.4; GeneralTheoryOfProcesses §1.1, §1.3, §1.5, §1.9, §2.5,
§2.6, §4.2; Mathlib `TendstoInMeasure`, `stoppedValue`, `IsLocalizingSequence`.

**Checks.**

- *Discrete time.* On ℕ, `[0, T]` is finite, so `TendstoUcp P Y Y'` holds iff `Yₙ(t) → Y'(t)` in
  probability for every `t`.
- *The jump term.* Let `τ` be exponential with parameter `1`, `A_t = 1_{t ≥ τ}` (not predictable)
  for the usual augmentation of the filtration it generates, and `X_t = t ∧ τ`, its compensator.
  Then `E[X_σ] = E[A_σ]` for every bounded stopping time `σ`, and for `T = ε < log 2` and `η → 0`
  the left-hand side
  `P(∃ t ≤ ε, X_t ≥ ε) = e^{−ε}` exceeds `η/ε + P(A_ε ≥ η) → 1 − e^{−ε}`: the inequality without
  the jump term fails for this non-predictable `A`, while the jump term
  `E[sup_{t ≤ ε} ΔA_t]/ε = (1 − e^{−ε})/ε` restores it.

### 4.6 Uniqueness among extensions of the elementary integral

An extension of the elementary integral against `X` is a map from a set of predictable processes
to processes that agrees with the elementary integral on simple processes, is linear, respects
indistinguishability and satisfies the dominated convergence theorem in ucp. The integral of §4.3
is such an extension on the processes integrable with respect to a control process `A`, and it is
the only one there (He–Wang–Yan IX §4). Conversely, for an adapted càdlàg real process with the
multiplication, or a process with values in a separable Hilbert space with the dual integrands, an
extension to the bounded predictable processes exists only for semimartingales
(Bichteler–Dellacherie, §6.7). For a degenerate pairing such as `B = 0` the zero map is an
extension against every `X`.

**Definitions.**

- **Extension of the elementary integral.** For `I : (ι → Ω → E) → ι → Ω → G` and a set `S` of
  `E`-valued processes, `IsElementaryIntegralExtension B X 𝓕 P I S` holds if: every simple
  process belongs to `S`, and `I W` is indistinguishable from `W ●[B] X` for simple `W`; `S` is
  closed under sums and real scalar multiples, and `I` is additive and homogeneous on `S` up to
  indistinguishability; `I V₁` and `I V₂` are indistinguishable for indistinguishable `V₁, V₂ ∈ S`;
  `S` contains the pointwise limits `V` of sequences `V'ₙ ∈ S` dominated by `‖Φ‖` for some
  `Φ ∈ S`, and then `I V'ₙ → I V` in ucp. The domain is not required to be closed under
  indistinguishability: without completeness of the filtration, a process indistinguishable from
  a predictable process need not be predictable.

**Targets.**

1. **Existence.** For `X` right-continuous with strongly measurable values, `A` a control process
   of `X` and `P` finite, `V ↦ ∫ B(V, dX)` is an extension of the elementary integral on
   `{V : V integrable with respect to A}` (`isElementaryIntegralExtension_stochIntegral`); the same
   holds for `X` almost surely right-continuous (`isElementaryIntegralExtension_stochIntegral_of_ae`).
2. **Uniqueness.** An extension `I` whose domain contains the processes integrable with respect to
   a control process `A` of `X` agrees with `∫ B(·, dX)` on them, up to indistinguishability
   (`IsElementaryIntegralExtension.ae_eq_stochIntegral`).
3. **Semimartingales.** For a semimartingale `X` (any normed `F`, `G` Banach, `P` finite, no
   condition on the filtration), every extension whose domain contains the `X`-integrable
   processes agrees with `∫ B(·, dX)` on them
   (`IsSemimartingale.ae_eq_stochIntegral_of_isElementaryIntegralExtension`). For a
   Hilbert-valued semimartingale `X`, `G` Hilbert and the usual conditions, some control process
   `A` of `X` makes `∫ B(·, dX)` an extension on the processes integrable with respect to `A`
   (`IsSemimartingale.exists_isElementaryIntegralExtension`).

**Route.** Apply the monotone class principle (§4.3 target 10) for `A` to the property
"`I V` is indistinguishable from `∫ B(V, dX)`": it holds for simple processes; it is stable under
sums by the linearity of both integrals for the common control `A`; it is stable under dominated
limits because `I V'ₙ → I V` and `∫ B(V'ₙ, dX) → ∫ B(V, dX)` in ucp (§4.5 target 3) and ucp limits
are unique (§4.5 target 1). The dominating process of the axiom must lie in `S`: for nontrivial
`E` take `Φ e` with `‖e‖ = 1`.

*Needs:* §3.1, §§4.1–4.5.

**Checks.**

- *Discrete time.* On ℕ, for `X` with strongly measurable values and every control process `A` of
  `X`, `∫ B(·, dX)` is an extension of the elementary integral on the processes integrable with
  respect to `A`, which are all the predictable processes (§4.3 target 6).

### 4.7 The integral against square-integrable martingales and semimartingales

For Hilbert-valued integrators the integral of §4.3 agrees with the isometric integral of §2.3,
the integral of a bounded predictable process against a locally square-integrable martingale is
a locally square-integrable martingale, and the integral of a bounded predictable process against
a semimartingale is a semimartingale (Métivier 24.4). The section also collects the properties of
the integral against a semimartingale for locally bounded integrands. Standing assumptions: the
conventions, `F` and `G` Hilbert.

**Targets.**

1. **Tools.** If `Σₙ E (sup_t ‖Zₙ(t) − Y(t)‖)² < ∞`, then almost surely `Zₙ(t) → Y(t)` for all
   `t` (`ae_tendsto_of_tsum_lintegral_iSup_sq_ne_top`). Doob's inequality of §2.1 written with the
   norm of `ℳ²`:
   `E (sup_t ‖Y_t‖)² ≤ 4 ‖Y‖²` and `E (sup_t ‖Y_t − Y'_t‖)² ≤ 4 ‖Y − Y'‖²`
   (`IsSquareIntegrable.lintegral_iSup_sq_le_enorm_mk`, `SquareIntegrable.lintegral_iSup_sq_le`,
   `SquareIntegrable.lintegral_iSup_sq_sub_le`). For `M ∈ ℳ²`,
   `E Σ_{s ≤ t} ‖ΔM_s‖² ≤ 4 sup_s E‖M_s‖²`, from Bessel's inequality of §2.6
   (`IsSquareIntegrable.lintegral_ofReal_jumpSqSumReal_le`).
   The squared distance of two predictable processes in `L²` of a measure on the predictable
   σ-algebra is the integral of the squared norm of their difference
   (`enorm_toL2Predictable_sub_sq`).
2. **Agreement with the isometric integral** (Métivier 24.4 (5°)). For `M ∈ ℳ²` and a bounded
   predictable `V`, `∫ B(V, dM)` is indistinguishable from the isometric integral
   `stochasticIntegralL2 B hM V` of §2.3 (`IsSquareIntegrable.ae_stochIntegral_eq_stochasticIntegralL2`).
3. **Locally square-integrable martingales** (Métivier 24.4 (4°)). An adapted process vanishing at `⊥`
   whose stops `1_{σₙ > ⊥} S^{σₙ}` along a localizing sequence are indistinguishable from elements
   of `ℳ²` is indistinguishable from an adapted càdlàg `Y ∈ ℳ²_loc` vanishing at `⊥`
   (`exists_isLocallySquareIntegrable_of_ae_stopIndicator_eq`). For `M ∈ ℳ²_loc` adapted càdlàg
   and `V` bounded predictable, `∫ B(V, dM)` is indistinguishable from an adapted càdlàg element
   of `ℳ²_loc` vanishing at `⊥` (`IsLocallySquareIntegrable.exists_isLocallySquareIntegrable_stochIntegral`).
4. **The integral is a semimartingale** (Métivier 24.4 (1°)). For `X = X_⊥ + M + A` up to
   indistinguishability, `M ∈ ℳ²_loc` adapted càdlàg, `A` adapted with finite variation, `X`
   adapted and right-continuous, and `V` bounded predictable:
   `∫ B(V, dX) = ∫ B(V, dM) + ∫ B(V, dA)` with the Stieltjes integral against `A`
   (`ae_stochIntegral_eq_add_stieltjesIntegralProcess`), and `∫ B(V, dX)` is indistinguishable
   from a semimartingale `N + ∫ B(V, dA)` with `N ∈ ℳ²_loc` indistinguishable from `∫ B(V, dM)`
   (`exists_isSemimartingale_stochIntegral`). For every semimartingale `X`, `∫ B(V, dX)` is
   indistinguishable from a semimartingale (`IsSemimartingale.exists_isSemimartingale_stochIntegral`).
5. **The integral against a semimartingale** (Métivier §§23–26). Let `X` be a semimartingale.
   Locally bounded predictable processes are `X`-integrable
   (`isStochIntegrable_of_bddAbove_of_ae_eq_add`, `IsSemimartingale.isStochIntegrable_of_bddAbove`),
   and on an index with finite intervals `[⊥, t]` every predictable process is
   (`IsSemimartingale.isStochIntegrable_of_locallyFiniteOrderBot`). For `X`-integrable `V` the
   paths are almost surely càdlàg with jumps `B(V, ΔX)`, and stopping the integrand and the
   integrator commutes with the integral (`IsSemimartingale.ae_isCadlag_stochIntegral`,
   `.ae_jump_stochIntegral`, `.ae_stoppedProcess_stochIntegral`, `.ae_stochIntegral_stoppedProcess`,
   `.stochIntegral_stopIndicator`); these five statements hold for any normed `F` and Banach `G`,
   with no condition on the filtration. For locally bounded predictable integrands: agreement with
   the elementary integral, linearity in the integrand and in the integrator, associativity
   `∫ B₁(W, dS) = ∫ B₄(B₃(W, V), dX)` for locally bounded `V`, `W` and right-continuous `S`
   indistinguishable from `∫ B(V, dX)` (`IsSemimartingale.stochIntegral_simpleProcess`,
   `.stochIntegral_add`, `.stochIntegral_smul`, `.stochIntegral_add_right`,
   `.ae_stochIntegral_stochIntegral`).
6. **Bounded integrands against semimartingales.** For a semimartingale `X`: the integral of the
   process equal to `e` on `(⊥, ∞)` is `B(e, X − X_⊥)` (`IsSemimartingale.ae_stochIntegral_const`,
   and `IsSemimartingale.ae_stochIntegral_lsmul_one` for the constant `1`); for bounded predictable
   `V`, the integral against `Y₁ − Y₂` is the difference of the integrals
   (`IsSemimartingale.ae_stochIntegral_sub_right`), and `∫ K dY = ∫ B(KV, dX)` for every
   semimartingale `Y` indistinguishable from `∫ B(V, dX)` and bounded predictable real `K`
   (`IsSemimartingale.ae_stochIntegral_lsmul_stochIntegral`). For bounded predictable integrands
   and continuous linear maps `M` of the values and `L` of the integrator:
   `∫ (M ∘ B)(W, dX) = M(∫ B(W, dX))`, `∫ B(W, d(L ∘ X)) = ∫ B_L(W, dX)` with
   `B_L(w, x) = B(w, L x)`, and `∫ K d(L ∘ Z) = L(∫ K dZ)` for real `K`
   (`IsSemimartingale.ae_stochIntegral_compL_comp_of_norm_le`,
   `.ae_stochIntegral_continuousLinearMap_comp_right_of_norm_le`,
   `.ae_stochIntegral_continuousLinearMap_comp_of_norm_le`).

**Route.** Target 2: approximate `V` by simple processes `Wₙ` in `L²(ν)`, `ν` the Doléans measure of
`⟨M⟩ + J`, finite by target 1. The elementary integrals converge in `ℳ²` to the isometric integral
(§2.3), so a subsequence converges almost surely uniformly (target 1); at the localizing times
`τ_k` of `martingaleControl`, `controlNormSq` of `Wₙ − V` is at most `4k‖B‖²` times its squared
`L²(ν)` norm, so §4.3 target 4 identifies the limit with `∫ B(V, dM)`. Target 3: along a
localizing sequence of `M`, the integral against the stopped martingale `1_{σₙ > ⊥} M^{σₙ} ∈ ℳ²`
is the stopped integral (§4.4 target 3), an element of `ℳ²` by target 2; glue. Target 4: linearity
in the integrator (§4.4) with the control processes of `M` and `A` (§4.2), and §4.4 target 6 for
`A`. Targets 5–6: the control process of §4.2 target 6 and §§4.3–4.4; the identities with linear
maps follow from associativity with `B_M(r, y) = r M y` and `U = 1_{(⊥, ∞)}`.

*Needs:* §1.2, §§2.1–2.3, §2.6, §3.1, §§4.2–4.4; GeneralTheoryOfProcesses §1.1, §2.1, §2.5, §3.3,
§4.3.

**Checks.**

- *Discrete time.* On ℕ every adapted process is a semimartingale (§3.1), so every predictable
  process, operator-valued ones included (`E = F →L[ℝ] G`, `B` the evaluation), is `X`-integrable
  for every adapted `X` (target 5).
- *Martingale transforms.* On ℕ, for `M ∈ ℳ²` and bounded predictable `V`,
  `∫ B(V, dM)_n = Σ_{1 ≤ k ≤ n} B(V_k, ΔM_k)` is the square-integrable martingale transform of §1.1,
  and target 2 identifies it with the isometric integral.

## Layer 5: The Émery topology and the integral on L(X)

The integral of Layer 4 depends on a control process, and its integrands must satisfy
`∫ ‖V‖² dA < ∞` for a control process `A`, also against the finite-variation part of the integrator.
This layer builds the integral of the library on the class `L(X)` of Chou–Meyer–Stricker
(Définition, p. 130; the decomposition criterion is their Théorème 1, p. 131), Jacod and Mémin,
defined through the Émery topology: a predictable `V` is in `L(X)` if the integrals of its
truncations `V 1_{‖V‖ ≤ n}`, which are bounded and so integrable in the sense of Layer 4, converge
in the Émery topology to a semimartingale. The integral `semimartIntegral` (notation
`V ●[B; 𝓕, P] X`, and `V ●[𝓕, P] X` for a real integrand and `B` the scalar multiplication) is that
limit. The construction step is the class of the processes integrable for a decomposition
`X = X_⊥ + N + A` (He–Wang–Yan 9.13), which is contained in `L(X)` with the same integral and, for
real integrands, equals `L(X)` (Mémin). The layer ends with local martingales and σ-martingales. The
completeness of the Émery topology, the description of `L(X)` for vector integrands, the
characterization of the integral by associativity, its invariance under changes of filtration and of
measure, and the closedness of the space of integrals are Layer 7.

Standing assumptions of the layer: `ι` an index of the conventions; `F` and `G` real Hilbert spaces
with no separability; `E` any real normed space; `B : E →L[ℝ] F →L[ℝ] G`. The definitions of
`TendstoEmery`, `CauchyEmery`, `IsSemimartIntegrable` and `semimartIntegral` make sense for any
filtration and measure; the theorems assume `P` finite and the usual conditions. Identities
between processes hold up to indistinguishability.

### 5.1 The Émery topology

A sequence of processes converges in the Émery topology (Émery 1979, the Définition before
Lemme 2) if the initial values converge
in probability and the integrals of the predictable real processes bounded by `1` against the
differences converge to `0` in ucp, uniformly in the integrand. For semimartingales this is stronger
than ucp convergence, and it is the topology for which the integral is continuous in the integrand
and in the integrator. The integrals here are those of §4.3 with `B` the scalar multiplication
(`ContinuousLinearMap.lsmul ℝ ℝ`); they are meaningful for semimartingales, which have control
processes (§4.2).

**Definitions.**

- **Convergence in the Émery topology.** For `Yₙ, Y' : ι → Ω → G`, `TendstoEmery 𝓕 P Y Y'`:
  `Yₙ(⊥) → Y'(⊥)` in probability (Mathlib's `TendstoInMeasure`), and for every `T ∈ ι` and every
  `ε > 0` in `[0, ∞]`,
  `sup_K P{ε ≤ sup_{t ≤ T} ‖(∫ K d(Yₙ − Y'))_t‖} → 0` as `n → ∞`, the supremum running over the
  predictable real processes `K` with `|K| ≤ 1`, and `∫ K d(·)` being `stochIntegral` of §4.3 for
  the scalar multiplication.
- **Cauchy sequences.** `CauchyEmery 𝓕 P Y`: for every `ε > 0`,
  `P(edist(Yₙ(⊥), Y_m(⊥)) ≥ ε) → 0` as `(n, m) → ∞`, and for every `T` and `ε > 0`,
  `sup_K P{ε ≤ sup_{t ≤ T} ‖(∫ K d(Yₙ − Y_m))_t‖} → 0` as `(n, m) → ∞`, over the same `K`. Only
  the differences `Yₙ − Y_m` are integrated.

**Targets.**

1. **Basic API.** A reindexing `g` with `g(n) → ∞` of a Cauchy sequence is Cauchy
   (`CauchyEmery.comp`). For semimartingales `Y'ₙ`, `Z'` indistinguishable from `Yₙ`, `Z`,
   `Yₙ → Z` implies `Y'ₙ → Z'` (`TendstoEmery.congr_ae`). Limits of semimartingales vanishing at
   `⊥` vanish at `⊥` almost surely (`TendstoEmery.ae_bot_eq_zero`). Along a localizing sequence
   `τ`, `P(τₙ ≤ T) → 0` (`IsLocalizingSequence.tendsto_measure_le`).
2. **Comparison with ucp.** For semimartingales, convergence in the Émery topology implies
   convergence in ucp (`TendstoEmery.tendstoUcp`), and a convergent sequence is Cauchy
   (`TendstoEmery.cauchyEmery`). A Cauchy sequence of semimartingales has increments `Yₙ − Yₙ(⊥)`
   that are Cauchy in ucp (`CauchyEmery.tendsto_measure_iSup_sub`), and a sequence Cauchy in ucp
   has a subsequence that is almost surely uniformly Cauchy on every `[⊥, T]`
   (`exists_subseq_ae_uniformCauchySeqOn`).
3. **Operations.** For semimartingales: sums of convergent sequences converge to the sum of the
   limits (`TendstoEmery.add`); stopping at a stopping time preserves convergence
   (`TendstoEmery.stoppedProcess`); convergence is local: if `Yₙ^{σ_k} → Z^{σ_k}` for every `k`
   along a localizing sequence, then `Yₙ → Z` (`TendstoEmery.of_stoppedProcess`); continuous linear
   maps preserve convergent and Cauchy sequences (`TendstoEmery.continuousLinearMap_comp`,
   `CauchyEmery.continuousLinearMap_comp`).
4. **Continuity of the integral in the integrator.** If semimartingales `Yₙ → Z`, then
   `∫ K dYₙ → ∫ K dZ` in ucp, and semimartingale versions of `∫ K dYₙ` converge to a version of
   `∫ K dZ` in the Émery topology, for predictable real `|K| ≤ 1`
   (`TendstoEmery.tendstoUcp_stochIntegral`, `TendstoEmery.stochIntegral_lsmul`).
5. **Dominated convergence in the Émery topology.** For `A` a control process of `X` (`F`, `G`
   normed, `G` Banach, `P` finite), `V'ₙ → V` predictable with `‖V'ₙ‖ ≤ Φ`, `Φ` integrable with
   respect to `A`, and right-continuous versions `Yₙ`, `Z` with strongly measurable values of
   `∫ B(V'ₙ, dX)`, `∫ B(V, dX)`: `Yₙ → Z` (`tendstoEmery_stochIntegral`). For a semimartingale `Z`
   and bounded predictable real `Kₙ → K₀`, semimartingale versions of `∫ Kₙ dZ` converge to one of
   `∫ K₀ dZ` (`IsSemimartingale.tendstoEmery_stochIntegral_lsmul`). For `A` adapted with finite
   variation, `U` pathwise integrable against `dA` and predictable `V'ₙ → V` with
   `‖V'ₙ‖ ≤ ‖U‖`: `∫ B(V'ₙ, dA) → ∫ B(V, dA)` (Stieltjes integrals)
   (`tendstoEmery_stieltjesIntegralProcess`), through the bounds
   `‖∫_{(⊥, t]} K dS‖ ≤ |S|_t` for `|K| ≤ 1`, `‖∫_{(⊥, t]} W dS‖ ≤ ∫_{(⊥, T]} |V| d|S|` for
   `|W| ≤ |V|` and `t ≤ T`, and `|∫ B(W, dA)|_t ≤ ‖B‖ ∫_{(⊥, T]} ‖W‖ d|dA|`
   (`enorm_stieltjesIntegralProcess_lsmul_le`, `enorm_stieltjesIntegralProcess_lsmul_le_setLIntegral`,
   `ofReal_variationProcess_stieltjesIntegralProcess_le`).
6. **Boundedness in probability.** For a semimartingale `Z`, `T` and `δ > 0`, some `a < ∞` has
   `P(sup_{t ≤ T} ‖(∫ K dZ)_t‖ ≥ a) ≤ δ` for every predictable real `|K| ≤ 1`
   (`IsSemimartingale.exists_measure_le_iSup_stochIntegral_le`), and the same holds uniformly along
   a Cauchy sequence of semimartingales (`CauchyEmery.exists_measure_le_iSup_stochIntegral_le`).
7. **Square-integrable martingales.** For `Z ∈ ℳ²` and predictable real `|K| ≤ 1`,
   `E (sup_t ‖(∫ K dZ)_t‖)² ≤ 4 sup_t E‖Z_t‖²`, and the Doléans measure of `⟨Z⟩` has mass at most
   `sup_t E‖Z_t‖²` (`IsSquareIntegrable.lintegral_iSup_stochIntegral_sq_le`,
   `IsSquareIntegrable.predQuadVariationMeasure_univ_le`).

**Route.** Target 2: the integral of `K = 1_{(⊥, ∞)}` against `Yₙ − Y'` is
`(Yₙ − Y') − (Yₙ − Y')(⊥)` (§4.7 target 6). Target 3: sums by linearity of the integral of bounded
integrands in the integrator (§4.7 target 6); stopping by `∫ K dY^τ = ∫ 1_{[[⊥, τ]]} K dY` (§4.4);
locality because the integrals up to `T` against `Yₙ − Z` and its stops agree on `{T < σ_k}`, and
`P(σ_k ≤ T) → 0`; linear maps by `∫ K d(L ∘ Y) = L(∫ K dY)` (§4.7 target 6). Target 5: by
associativity (§4.4) `∫ K d(Yₙ − Z) = ∫ B(K(V'ₙ − V), dX)`; the supremum over `K` is at most twice
its value at some `Kₙ`, and the integrands `Kₙ(V'ₙ − V)` tend to `0` pointwise with the domination
`2Φ`, so ucp dominated convergence (§4.5) concludes. For Stieltjes integrals, the integral of `K`
against `∫ B(V'ₙ − V, dA)` is bounded by the variation of `∫ B(V'ₙ − V, dA)`, at most
`‖B‖ ∫ ‖V'ₙ − V‖ d|A|`, which tends to `0` pathwise. Target 6: the inequality of §4.5 target 2
for a control process of `Z` (§4.2),
where `∫ K² dA ≤ A_T` for `|K| ≤ 1`; along a Cauchy sequence, compare with a fixed `Y_N` and use
finitely many earlier terms.

*Needs:* §3.1, §§4.2–4.5, §4.7; GeneralTheoryOfProcesses §2.5, §§4.2–4.3; Mathlib
`TendstoInMeasure`, `IsLocalizingSequence`, `UniformCauchySeqOn`.

**Checks.**

- *Émery convergence is stronger than ucp.* Take the trivial filtration on a one-point `Ω` and
  `ι = ℝ≥0`: semimartingales are the deterministic càdlàg functions of finite variation, the
  predictable real `K` with `|K| ≤ 1` are the Borel functions bounded by `1`, and `fₙ → f` in the
  Émery topology iff `fₙ(0) → f(0)` and the variation of `fₙ − f` on `[0, T]` tends to `0` for
  every `T`. The functions `fₙ(t) = n^{−1} sin(n² t)` tend to `0` uniformly but have variation of
  order `n` on `[0, 1]`: they converge in ucp, not in the Émery topology.

### 5.2 The decomposition class

A predictable `V` is integrable for a decomposition of a semimartingale `X` (He–Wang–Yan 9.13;
Jacod) if `X = X_⊥ + N + A` with `N ∈ ℳ²_loc` and `A` of finite variation, `∫ ‖V‖² d⟨N⟩ < ∞` almost
surely on every `(⊥, t]` and `∫ ‖V‖ d|A| < ∞` along every path; the integral is
`∫ B(V, dN) + ∫ B(V, dA)`, the first an integral of §4.3 for a control process of `N`, the second a
Stieltjes integral. The class does not depend on `B`. The condition `∫ ‖V‖² d(⟨N⟩ + J) < ∞`, with
`J` the sum of the squared jumps of `N`, is what makes `V` integrable for the control process of
`N`; its jump part is implied by `∫ ‖V‖² d⟨N⟩ < ∞` through a weighted Bessel inequality, so the
definition asks only for the latter. Against the finite-variation part the class asks for
`∫ ‖V‖ d|A| < ∞`, where integrability for the control process `‖B‖ (1 + |A|)` of §4.1 asks for
`∫ ‖V‖² d|A| < ∞`. The section also proves the facts on predictable quadratic variations of integrals
that the construction needs. The class is the construction step of §5.3.

**Definitions.**

- **The decomposition class.** `IsDecompositionIntegrable V X 𝓕 P` (for `P` finite and the usual
  conditions): there are `N, A : ι → Ω → F` with `N ∈ ℳ²_loc` adapted with càdlàg paths, `A`
  adapted with finite variation, `X = X_⊥ + N + A` up to indistinguishability, `V` predictable,
  almost surely `∫_{(⊥, t]} ‖V‖² d⟨N⟩ < ∞` for every `t`, and `V` integrable against the
  Stieltjes measure of the path of `A` on every `[⊥, t]`, for every `ω` (`StieltjesIntegrable V A`,
  GeneralTheoryOfProcesses §4.3).
- **The decomposition integral.** `decompositionIntegral B V X 𝓕 P` (notation
  `V ●ᵈ[B; 𝓕, P] X`, and `V ●ᵈ[𝓕, P] X` for real `V` and the scalar multiplication):
  `∫ B(V, dN) + ∫ B(V, dA)` for a decomposition chosen once and for all, the first integral being
  `stochIntegral` (§4.3) and the second `stieltjesIntegralProcess`; `0` if `V` is not in the class.

**Targets.**

1. **Comparison principle** (Métivier 18.12–18.15). Let `Y ∈ ℳ²` and `K` predictable with
   nondecreasing càdlàg paths, `K_⊥ = 0`, integrable values and locally integrable supremum. If
   `E[1_C ‖Y_b − Y_a‖²] ≤ E[1_C (K_b − K_a)]` for all `a ≤ b` and `C ∈ 𝓕_a`, then `K − ⟨Y⟩` is
   almost surely nondecreasing (`IsSquareIntegrable.ae_monotone_sub_predQuadVariation`).
2. **Isometry.** For `M ∈ ℳ²` and bounded predictable `V`:
   `E ‖(∫ B(V, dM))_t‖² ≤ ‖B‖² ∫ ‖V‖² dμ_M`, `μ_M` the Doléans measure of `⟨M⟩`, and
   `E[1_C ‖I_b − I_a‖²] ≤ ‖B‖² E[1_C ∫_{(a, b]} ‖V‖² d⟨M⟩]` for `I = ∫ B(V, dM)`, `C ∈ 𝓕_a`
   (`IsSquareIntegrable.lintegral_enorm_stochIntegral_sq_le`,
   `IsSquareIntegrable.setLIntegral_enorm_stochIntegral_sub_sq_le`); both are equalities, the
   first for `V` vanishing after `t`, when `‖B(v, x)‖ = ‖v‖ ‖x‖` for all `v`, `x`
   (`IsSquareIntegrable.lintegral_enorm_stochIntegral_sq_eq`,
   `IsSquareIntegrable.setLIntegral_enorm_stochIntegral_sub_sq_eq`).
3. **Predictable quadratic variation of integrals.** For predictable `V` with `‖V‖ ≤ C`, the
   process `∫_{(⊥, ·]} ‖V‖² d⟨N⟩` is predictable, càdlàg, nondecreasing, vanishes at `⊥` and is at
   most `C² ⟨N⟩` (`isStronglyPredictable_stieltjesIntegralProcess_sq_norm`). If `‖B(v, x)‖ = ‖v‖ ‖x‖`,
   then `⟨Y⟩ = ∫ ‖V‖² d⟨M⟩` for every `Y` in `ℳ²` (resp. `ℳ²_loc`, càdlàg) indistinguishable from
   `∫ B(V, dM)`, `M ∈ ℳ²` (resp. `ℳ²_loc` adapted càdlàg)
   (`IsSquareIntegrable.ae_stieltjesIntegralProcess_eq_predQuadVariation`,
   `IsLocallySquareIntegrable.ae_stieltjesIntegralProcess_eq_predQuadVariation`). For `Y`
   indistinguishable from `∫ B(V₁, dN₁) + ∫ B(V₂, dN₂)` with `V₁`, `V₂` bounded,
   `2‖B‖² (∫ ‖V₁‖² d⟨N₁⟩ + ∫ ‖V₂‖² d⟨N₂⟩) − ⟨Y⟩` is almost surely nondecreasing, in `ℳ²` and in
   `ℳ²_loc` (`IsSquareIntegrable.ae_monotone_sub_predQuadVariation_add`,
   `IsLocallySquareIntegrable.ae_monotone_sub_predQuadVariation_add`).
4. **Measures.** On paths with finite sums, `dJ` is the atomic measure `Σ_s ‖ΔM_s‖² δ_s`
   (`setLIntegral_stieltjesMeasureOfMono_jumpSqSumReal`); integrals against `d(⟨N⟩ + J)` split
   (`setLIntegral_predQuadVariation_add_jumpSqSumReal`); `d(∫ ‖V‖² d⟨N⟩) = ‖V‖² d⟨N⟩` on `(⊥, ∞)`
   (`setLIntegral_stieltjesMeasureOfMono_stieltjesIntegralProcess_sq_norm`); `df ≤ dg` when `f`
   and `g − f` are nondecreasing and right-continuous (`stieltjesMeasureOfMono_le_of_monotone_sub`).
5. **Weighted Bessel inequality.** For `N ∈ ℳ²_loc` càdlàg and predictable `V` with almost surely
   `∫_{(⊥, t]} ‖V‖² d⟨N⟩ < ∞` for all `t`, some localizing sequence `τ` has
   `1_{τₙ > ⊥} N^{τₙ} ∈ ℳ²` and `V ∈ L²` of the Doléans measure of its predictable quadratic
   variation (`IsLocallySquareIntegrable.exists_isLocalizingSequence_lintegral_lt_top`). For
   `M ∈ ℳ²` and predictable `V`, `E Σ_{s ≤ t} ‖V_s‖² ‖ΔM_s‖² ≤ ∫ ‖V‖² dμ_M`
   (`IsSquareIntegrable.lintegral_tsum_enorm_sq_mul_enorm_jump_sq_le`, with
   `IsSquareIntegrable.aemeasurable_tsum_enorm_sq_mul_enorm_jump_sq`). Hence, for `N` and `V` as
   above, almost surely `Σ_{s ≤ t} ‖V_s‖² ‖ΔN_s‖² < ∞` for all `t`, and
   `∫_{(⊥, t]} ‖V‖² d⟨N⟩ < ∞` for all `t` almost surely iff `∫_{(⊥, t]} ‖V‖² d(⟨N⟩ + J) < ∞` for
   all `t` almost surely (`IsLocallySquareIntegrable.ae_tsum_enorm_sq_mul_enorm_jump_sq_ne_top`,
   `IsLocallySquareIntegrable.ae_lintegral_predQuadVariation_add_jumpSqSumReal_ne_top`,
   `ae_lintegral_predQuadVariation_ne_top_of_add_jumpSqSumReal`,
   `IsLocallySquareIntegrable.ae_lintegral_predQuadVariation_ne_top_iff`).
6. **Unbounded integrands against `ℳ²_loc`.** For `N ∈ ℳ²_loc` adapted càdlàg and a measurable
   null set `S`, the process equal to `martingaleControl B N P 𝓕` off `S` and to `1` on `S` is a
   control process of `N`, for which every predictable `V` with `∫ ‖V‖² d(⟨N⟩ + J) < ∞` off `S` is
   integrable (`IsLocallySquareIntegrable.isControlProcess_ite`, `isControlIntegrable_ite`). A
   predictable `V` with almost surely `∫_{(⊥, t]} ‖V‖² d⟨N⟩ < ∞` for all `t` is `N`-integrable
   (`IsLocallySquareIntegrable.isStochIntegrable_of_ae`), the integral is additive on such
   integrands (`IsLocallySquareIntegrable.stochIntegral_add_of_ae`), and `∫ B(V, dN)` is
   indistinguishable from an adapted càdlàg element of `ℳ²_loc` vanishing at `⊥`
   (`IsLocallySquareIntegrable.exists_isLocallySquareIntegrable_stochIntegral_of_ae`). For
   `M ∈ ℳ²` and `M`-integrable `V ∈ L²(μ_M)`, `∫ B(V, dM)` is the isometric integral
   (`IsSquareIntegrable.ae_stochIntegral_eq_stochasticIntegralL2_of_isStochIntegrable`, with
   `IsStronglyPredictable.memLp_two_of_lintegral_lt_top`).
7. **Independence of the decomposition.** Processes in the class are predictable
   (`IsDecompositionIntegrable.isStronglyPredictable`) and the integral vanishes at `⊥`
   (`decompositionIntegral_bot`). For a decomposition `X = X_⊥ + N + A` as in the definition and
   bounded predictable `V'ₙ → V` with `‖V'ₙ‖ ≤ ‖V‖`, a subsequence of `∫ B(V'ₙ, dX)` converges almost
   surely, uniformly on every `[⊥, T]`, to `∫ B(V, dN) + ∫ B(V, dA)`
   (`IsSemimartingale.exists_subseq_tendstoUniformlyOn_stochIntegral_add`); hence for every such
   decomposition `V ●ᵈ[B; 𝓕, P] X = ∫ B(V, dN) + ∫ B(V, dA)`
   (`IsSemimartingale.decompositionIntegral_indistinguishable`).
8. **Agreement and locally bounded integrands.** On processes that are also `X`-integrable in the
   sense of §4.3, the decomposition integral is `∫ B(V, dX)`
   (`IsSemimartingale.decompositionIntegral_eq_stochIntegral`). Locally bounded predictable
   processes are in the class, with that integral (`IsSemimartingale.isDecompositionIntegrable_of_bddAbove`,
   `IsSemimartingale.decompositionIntegral_eq_stochIntegral_of_bddAbove`). A semimartingale has a
   control process `C` such that every process integrable with respect to `C` is in the class
   (`IsSemimartingale.exists_isControlProcess_isDecompositionIntegrable`).
9. **Vector space.** For `V₁`, `V₂` in the class there is one decomposition for which every
   predictable `U` with `‖U‖ ≤ ‖V₁‖ + ‖V₂‖` satisfies the conditions of the definition
   (`IsSemimartingale.exists_decomposition_of_isDecompositionIntegrable`, with
   `ae_lintegral_ne_top_of_monotone_sub_predQuadVariation` and `ae_lintegral_ne_top_of_norm_le`).
   The class is a vector space and the integral is linear
   (`IsSemimartingale.isDecompositionIntegrable_add`, `IsSemimartingale.decompositionIntegral_add`,
   `IsDecompositionIntegrable.smul`, `IsSemimartingale.decompositionIntegral_smul`).
10. **The integral is a semimartingale.** For `V` in the class, `V ●ᵈ[B; 𝓕, P] X` is
    indistinguishable from a semimartingale (`IsSemimartingale.exists_isSemimartingale_decompositionIntegral`).
11. **Special integrators.** For `A` adapted with finite variation and `V` predictable pathwise
    integrable against `dA`, `V` is in the class of `A` and the integral is the Stieltjes integral
    (`HasFiniteVariation.isDecompositionIntegrable`,
    `HasFiniteVariation.decompositionIntegral_ae_eq_stieltjesIntegralProcess`). For `M ∈ ℳ²_loc`
    adapted càdlàg and `V` with almost surely `∫ ‖V‖² d⟨M⟩ < ∞`, `V` is in the class of `M` and the
    integral is that of §4.3 (`IsLocallySquareIntegrable.isDecompositionIntegrable`,
    `IsLocallySquareIntegrable.decompositionIntegral_ae_eq_stochIntegral`). The class of `X₁ + X₂`
    contains those of `X₁` and `X₂` with the sum of the integrals
    (`IsSemimartingale.ae_decompositionIntegral_add_right`, through
    `IsLocallySquareIntegrable.ae_lintegral_add_ne_top`), and adding a process constant in time
    does not change it (`IsDecompositionIntegrable.add_const`).
12. **Émery topology.** For `U` in the class and predictable `V'ₙ → V` with `‖V'ₙ‖ ≤ ‖U‖`,
    semimartingale versions of `V'ₙ ●ᵈ[B; 𝓕, P] X` converge in the Émery topology to one of
    `V ●ᵈ[B; 𝓕, P] X` (`IsSemimartingale.tendstoEmery_decompositionIntegral`). For real `V` in
    the class, semimartingale versions of the integrals of the truncations `V 1_{|V| ≤ n}` form a
    Cauchy sequence in the Émery topology (`IsSemimartingale.cauchyEmery_of_isDecompositionIntegrable`).

**Route.** Target 1: `‖Y‖² − ⟨Y⟩` is a martingale, so the hypothesis makes `K − ⟨Y⟩` a predictable
submartingale of finite variation, which is nondecreasing by the uniqueness of the Doob–Meyer
decomposition (GeneralTheoryOfProcesses §3.3). Targets 2–3: from simple processes (§4.2 target 3)
by dominated convergence and target 1. Target 5: for bounded real `W`,
`Σ_{s ≤ t} |W_s|² ‖ΔM_s‖²` is the sum of the squared jumps of `∫ W dM ∈ ℳ²`, bounded by Bessel's
inequality (§2.6) and target 2; monotone convergence along the truncations `‖V‖ 1_{‖V‖ ≤ n}`, then
localization along a sequence making the predictable increasing process `∫ ‖V‖² d⟨N⟩` of
integrable variation (a predictable process of finite variation has locally integrable variation,
GeneralTheoryOfProcesses §4.2). The weighted sum is dominated in expectation
only, not path by path. Target 6: on each stochastic interval of that sequence the integral is the
isometric integral; glue (§4.7 target 3). Target 7: both sides are limits of the integrals of the
truncations `V 1_{‖V‖ ≤ n}`, which are bounded, so that their integrals against `X` decompose along
`N + A` (§4.7 target 4); against `N` use dominated convergence (§4.3) for the control process of
target 6, against `A` pathwise dominated convergence. Target 8: for a decomposition `X_⊥ + N + A`
and any control process `C₀` of `X`, `C = C₀ + ⟨N⟩ + |A|` works, by Cauchy–Schwarz
`(∫ ‖W‖ d|A|)² ≤ |A|_t ∫ ‖W‖² d|A|`. Target 9: glue the decompositions of `V₁` and `V₂` along the
predictable set `G = {‖V₂‖ ≤ ‖V₁‖}`: `N = ∫ 1_G dN₁ + ∫ 1_{Gᶜ} dN₂`,
`A = ∫ 1_G dA₁ + ∫ 1_{Gᶜ} dA₂`, with `⟨N⟩ ≤ 2(∫ 1_G d⟨N₁⟩ + ∫ 1_{Gᶜ} d⟨N₂⟩)` as measures by
target 3. Target 10: target 6 for `N`, the Stieltjes integral against `A` has finite variation.
Target 12: as §5.1 target 5, with the control process of target 6 for the martingale part.

*Needs:* §1.2, §§2.1–2.3, §2.6, §3.1, §§4.2–4.5, §4.7, §5.1; GeneralTheoryOfProcesses §2.5, §2.7,
§3.3, §§4.2–4.3.

**Checks.**

- *Bessel.* With `V = 1`, target 5 is Bessel's inequality `E Σ_{s ≤ t} ‖ΔM_s‖² ≤ μ_M(ι × Ω)` for
  `M ∈ ℳ²` (§2.6).
- *The finite-variation part.* On `ι = ℝ≥0` with any filtration, let `X_t = t` and
  `V_t = t^{−1/2} 1_{0 < t ≤ 1}`. Then `∫_0^1 V dt = 2 < ∞`, so `V` is in the decomposition class
  (with `N = 0`) and its integral is the Lebesgue integral, while `∫_0^1 V² dt = ∞`: `V` is not
  integrable with respect to the control process `‖B‖ (1 + |X|)` of §4.1.
- *Discrete time.* On ℕ every predictable process is locally bounded, hence in the decomposition
  class of every semimartingale (target 8).

### 5.3 The class L(X) and the integral

A predictable `V` is in `L(X)` for `B` if versions of the integrals `∫ B(V 1_{‖V‖ ≤ n}, dX)` of its
truncations converge in the Émery topology to a semimartingale; the integral is that limit, made to
vanish at `⊥`. The truncations are bounded, so their integrals are those of §4.3, and §4.7 provides
versions that are semimartingales.

The class depends on `B`, not only on `‖V‖`. For a real semimartingale `W`, `X = (W, −W)` in `ℝ²`
and `V = c(1, 1)` with `c` predictable real, `⟪V, dX⟫ = c dW − c dW = 0`: `V` is in `L(X)` for the
inner product whatever `c`, while for the coordinatewise product `(v, x) ↦ (v₁x₁, v₂x₂)` the
integral would be `(∫ c dW, −∫ c dW)`, which needs `c ∈ L(W)` (see the Checks). For the same
reason the dominated convergence theorem does not hold with a domination by `‖V‖` alone (§5.4).

Being a semimartingale is part of the definition. For finite-dimensional `G` the limit of a Cauchy
sequence of semimartingales in the Émery topology is a semimartingale (Layer 7), but in infinite
dimension the topology, which tests the differences against real integrands only, is not
complete: the integrals of the truncations can form a Cauchy sequence in the Émery topology
whose limit is not a semimartingale (see the Checks), and the integrand is then not in `L(X)`. The
semimartingale property of the limit is also what the proof of Mémin's theorem (§5.5) uses in
place of completeness.

**Definitions.**

- **The class `L(X)`.** `IsSemimartIntegrable B V X 𝓕 P`: `V` is predictable, and there are a
  semimartingale `Z : ι → Ω → G` and semimartingales `Yₙ` with `Yₙ` indistinguishable from
  `stochIntegral B (V 1_{‖V‖ ≤ n}) X 𝓕 P` for every `n ∈ ℕ` and `Yₙ → Z` in the Émery topology.
- **The integral.** `semimartIntegral B V X 𝓕 P`, notation `V ●[B; 𝓕, P] X` (and `V ●[𝓕, P] X`
  for real `V` and `B` the scalar multiplication): `Z − Z_⊥` for such a `Z` chosen once and for
  all, and `0` if `V ∉ L(X)`.

**Targets.**

1. **Basic properties.** `V ∈ L(X)` is predictable (`IsSemimartIntegrable.isStronglyPredictable`);
   the integral vanishes at `⊥` (`semimartIntegral_bot`) and, for `P` finite, is a semimartingale
   (`isSemimartingale_semimartIntegral`), with no hypothesis on `𝓕`, `X` or `V`. The integrals of
   the truncations of a predictable process have semimartingale versions
   (`IsSemimartingale.exists_isSemimartingale_stochIntegral_ite`).
2. **The integral is the limit of the truncations.** A predictable `V` whose truncations have
   semimartingale versions converging in the Émery topology to a semimartingale is in `L(X)`
   (`IsSemimartIntegrable.of_tendstoEmery`); for `V ∈ L(X)`, any semimartingale versions of the
   integrals of the truncations converge to `V ●[B; 𝓕, P] X` (`IsSemimartIntegrable.tendstoEmery`),
   and every semimartingale limit is indistinguishable from it
   (`IsSemimartIntegrable.ae_eq_of_tendstoEmery`).
3. **Agreement.** The decomposition class (§5.2) is contained in `L(X)`, with the same integral
   (`IsSemimartingale.isSemimartIntegrable_of_isDecompositionIntegrable`). Locally bounded
   predictable processes are in `L(X)`, with the integral of §4.3
   (`IsSemimartingale.isSemimartIntegrable_of_bddAbove`,
   `IsSemimartingale.semimartIntegral_eq_stochIntegral_of_bddAbove`); for a simple process it is
   the elementary integral, and the integral of the constant `1` is `X − X_⊥`
   (`IsSemimartingale.semimartIntegral_simpleProcess`, `IsSemimartingale.ae_semimartIntegral_lsmul_one`).
   On processes in `L(X)` that are `X`-integrable in the sense of §4.3, the two integrals agree
   (`IsSemimartingale.semimartIntegral_eq_stochIntegral`).
4. **Dominated approximation by bounded multiples.** Let `Kₙ` be predictable real with `|Kₙ| ≤ 1`,
   `Kₙ → 1` pointwise and `Kₙ V` bounded for every `n`. If semimartingale versions of
   `∫ B(Kₙ V, dX)` converge in the Émery topology to a semimartingale `Z`, then `V ∈ L(X)` and
   `V ●[B; 𝓕, P] X` is indistinguishable from `Z`
   (`IsSemimartingale.isSemimartIntegrable_of_tendstoEmery_smul`); conversely, for `V ∈ L(X)`,
   such versions converge to `V ●[B; 𝓕, P] X` (`IsSemimartIntegrable.tendstoEmery_smul`).
5. **Bounded real multipliers.** For `V ∈ L(X)` and a predictable real `K` with `|K| ≤ C`,
   `KV ∈ L(X)` and `∫ B(KV, dX) = ∫ K d(∫ B(V, dX))`, the right-hand side an integral of §4.3
   (`IsSemimartIntegrable.smul_left`, and `IsSemimartIntegrable.smul_left_of_abs_le_one` for
   `C = 1`).
6. **Linearity.** `L(X)` is a vector space and the integral is linear (`IsSemimartIntegrable.add`,
   `IsSemimartIntegrable.const_smul`); a predictable process indistinguishable from some
   `V ∈ L(X)` is in `L(X)`, with an indistinguishable integral (`IsSemimartIntegrable.congr`).
7. **Uniqueness.** An extension of the elementary integral in the sense of §4.6 whose domain
   contains `L(X)` agrees with `V ●[B; 𝓕, P] X` on `L(X)`
   (`IsElementaryIntegralExtension.ae_eq_semimartIntegral`).

**Route.** Target 2: Émery convergence implies ucp convergence for semimartingales, and ucp limits
are unique (§§4.5, 5.1); the limit of versions vanishing at `⊥` vanishes at `⊥`. Target 3: the
truncations converge to the decomposition integral by §5.2 target 12; on control-integrable `V`,
both integrals are ucp limits of the integrals of the truncations (§4.5 target 3, §5.1 target 2).
Target 4: for the truncation `V 1_{‖V‖ ≤ m}`,
`∫ B(1_{‖V‖ ≤ m} Kₙ V, dX) = ∫ 1_{‖V‖ ≤ m} d(∫ B(Kₙ V, dX))` (§4.7 target 6) converges in ucp both to
`∫ B(V 1_{‖V‖ ≤ m}, dX)` (§4.5) and to `∫ 1_{‖V‖ ≤ m} dZ` (§5.1 target 4), and the latter converge
to `Z − Z_⊥` in the Émery topology as `m → ∞` (§5.1 target 5); the converse is symmetric. Target
5: target 4 with `Kₙ` the truncations of `KV`, and the associativity of §4.7 for bounded
integrands. Target 6: with `Kₙ = 1_{‖V₁‖ ≤ n, ‖V₂‖ ≤ n}`, target 4 for `V₁` and `V₂`, the sum of the
limits (§5.1 target 3), then target 4 for `V₁ + V₂`. Target 7: the integrals of the truncations are
integrals with respect to a control process of `X` for both `I` and the integral (§4.6), and
converge in ucp to both `I V` and `V ●[B; 𝓕, P] X`.

*Needs:* §3.1, §§4.3–4.7, §§5.1–5.2.

**Checks.**

- *Dependence on `B`.* On `ι = ℝ≥0` with any filtration, let `W_t = t`, `X = (W, −W)` with values
  in `ℝ²`, `c_t = (1 − t)^{−1} 1_{t < 1}` and `V = c(1, 1)`. For the inner product, the integrals
  of the truncations vanish, so `V ∈ L(X)` and `∫ ⟪V, dX⟫ = 0`. For the coordinatewise product
  `B(v, x) = (v₁x₁, v₂x₂)`, the integrals of the truncations at `t = 1` are
  `±∫_0^1 c 1_{√2 c ≤ n} dt → ±∞`; they do not converge in ucp, so `V ∉ L(X)` for this `B`.
- *The semimartingale clause.* Take the trivial filtration on a one-point `Ω`, `ι = ℝ≥0`,
  `F = ℝ`, `E = G = ℓ²` with an orthonormal sequence `(e_k)`, `B(v, x) = x v`, times
  `t_k = 1 − 1/(k + 1)`, `X_t = Σ_{t_k ≤ t} k^{−2}` (deterministic, finite variation) and
  `V_{t_k} = k e_k`, `V = 0` elsewhere. The integrals of the truncations are
  `Σ_{k ≤ n} k^{−1} e_k 1_{t ≥ t_k}`; they form a Cauchy sequence in the Émery topology, since
  `‖∫ K d(Yₙ − Y_m)‖² ≤ Σ_{k > m} k^{−2}` for `|K| ≤ 1`, but their limit
  `Σ_k k^{−1} e_k 1_{t ≥ t_k}` has infinite variation on `[0, 1]` and is not a semimartingale for
  the trivial filtration. So `V ∉ L(X)`, although a definition asking only for a Cauchy sequence
  would accept it.
- *Discrete time.* On ℕ, every predictable process is in `L(X)` for every adapted `X` (target 3).

### 5.4 Properties of the integral

The integral on `L(X)` inherits the properties of the integral of bounded integrands: each property
holds for the truncations `V 1_{‖V‖ ≤ n}`, whose integrals are those of Layer 4, and passes to the
limit because stopping, sums and continuous linear maps are continuous in the Émery topology
(§5.1). Standing assumptions: those of the layer, `X`, `X₁`, `X₂` semimartingales.

**Targets.**

1. **Special integrators.** For `A` adapted with finite variation and `V` predictable pathwise
   integrable against `dA`, `V ∈ L(A)` and `∫ B(V, dA)` is the Stieltjes integral
   (`HasFiniteVariation.isSemimartIntegrable`). For `M ∈ ℳ²_loc` adapted càdlàg and `V`
   predictable with almost surely `∫ ‖V‖² d⟨M⟩ < ∞` on every `(⊥, t]`, `V ∈ L(M)` and `∫ B(V, dM)`
   is the integral of §4.3 (`IsLocallySquareIntegrable.isSemimartIntegrable`).
2. **Jumps.** For `V ∈ L(X)`, almost surely `Δ(V ●[B; 𝓕, P] X)_t = B(V_t, ΔX_t)` for all `t`
   (`IsSemimartIntegrable.ae_jump_semimartIntegral`).
3. **Stopping.** For a stopping time `τ`: `1_{[[⊥, τ]]} V ∈ L(X)` and
   `(V ●[B; 𝓕, P] X)^τ = (1_{[[⊥, τ]]} V) ●[B; 𝓕, P] X` (`IsSemimartIntegrable.ite_le`);
   `V ∈ L(X^τ)` and `V ●[B; 𝓕, P] X^τ = (V ●[B; 𝓕, P] X)^τ` (`IsSemimartIntegrable.stoppedProcess`).
4. **Locality.** The integral depends only on the increments of `X`: if `X' − X'_⊥` and `X − X_⊥`
   are indistinguishable, `L(X') = L(X)` with the same integrals (`IsSemimartIntegrable.congr_right`);
   the value of `V` at `⊥` plays no role (`IsSemimartIntegrable.congr_of_bot_lt`). The integrals of
   `V, V' ∈ L(X)` agree up to `τ` if `V = V'` on `[[⊥, τ]]`, and those of `V ∈ L(X) ∩ L(X')` agree
   up to `τ` if `X^τ` and `X'^τ` are indistinguishable
   (`IsSemimartIntegrable.ae_stoppedProcess_congr_left`,
   `IsSemimartIntegrable.ae_stoppedProcess_congr_right`). `L(X)` is local: a predictable `V` with
   `1_{[[⊥, σ_k]]} V ∈ L(X)` for every `k`, along a localizing sequence `σ`, is in `L(X)`
   (`IsSemimartingale.isSemimartIntegrable_of_ite_le`).
5. **Linearity in the integrator.** `L(X₁) ∩ L(X₂) ⊆ L(X₁ + X₂)` with the sum of the integrals, and
   `L(X) ⊆ L(cX)` with `∫ B(V, d(cX)) = c ∫ B(V, dX)` (`IsSemimartIntegrable.add_right`,
   `IsSemimartIntegrable.smul_right`).
6. **Continuous linear maps.** For `M : G →L[ℝ] G'`, `G'` Hilbert, and `V ∈ L(X)`: `V ∈ L(X)` for
   `M ∘ B` and `∫ (M ∘ B)(V, dX) = M(∫ B(V, dX))` (`IsSemimartIntegrable.compL_comp`). For
   `L : F →L[ℝ] F'`, `F'` Hilbert: `V ∈ L(L ∘ X)` for `B` iff `V ∈ L(X)` for
   `B_L(v, x) = B(v, L x)`, with `∫ B(V, d(L ∘ X)) = ∫ B_L(V, dX)`
   (`IsSemimartingale.isSemimartIntegrable_continuousLinearMap_comp_iff`,
   `IsSemimartingale.ae_semimartIntegral_continuousLinearMap_comp`, through
   `IsSemimartingale.ae_stochIntegral_ite_continuousLinearMap_comp`); for real `V ∈ L(X)`,
   `V ∈ L(L ∘ X)` and `∫ V d(L ∘ X) = L(∫ V dX)` (`IsSemimartIntegrable.continuousLinearMap_comp`).
7. **Associativity.** Let `B₁ : E' →L[ℝ] G →L[ℝ] I`, `B₃ : E' →L[ℝ] E →L[ℝ] J`,
   `B₄ : J →L[ℝ] F →L[ℝ] I` with `B₁(w, B(v, x)) = B₄(B₃(w, v), x)`, `I` Hilbert and `J` normed.
   For `V ∈ L(X)` and predictable `W`: `W ∈ L(V ●[B; 𝓕, P] X)` for `B₁` iff `B₃(W, V) ∈ L(X)` for
   `B₄`, and then `∫ B₁(W, d(∫ B(V, dX))) = ∫ B₄(B₃(W, V), dX)`
   (`IsSemimartIntegrable.isSemimartIntegrable_semimartIntegral_iff_bilin`, through
   `IsSemimartIntegrable.ae_stochIntegral_indicator_bilin` for the truncations by
   `1_{‖W‖ ≤ m, ‖V‖ ≤ m}`). For a predictable real `K`: `K ∈ L(∫ B(V, dX))` iff `KV ∈ L(X)`, and
   then `∫ K d(∫ B(V, dX)) = ∫ B(KV, dX)` (`IsSemimartIntegrable.isSemimartIntegrable_semimartIntegral_iff`,
   `IsSemimartIntegrable.isSemimartIntegrable_semimartIntegral`,
   `IsSemimartIntegrable.smul_of_isSemimartIntegrable`).
8. **Dominated convergence.** For `V ∈ L(X)` and predictable real `Kₙ → K₀` with `|Kₙ| ≤ C`,
   `∫ B(Kₙ V, dX) → ∫ B(K₀ V, dX)` in the Émery topology
   (`IsSemimartIntegrable.tendstoEmery_semimartIntegral_smul`). For real integrands, `Φ ∈ L(X)` and
   predictable `V'ₙ → V` with `|V'ₙ| ≤ |Φ|`: `V ∈ L(X)` and `∫ V'ₙ dX → ∫ V dX` in the Émery
   topology (`IsSemimartIntegrable.tendstoEmery_of_abs_le`).

**Route.** Jumps: by §5.1 target 2 and §4.5 target 1, a subsequence of the integrals of the
truncations converges almost surely, uniformly on every `[⊥, t]`, so their jumps
`B(V 1_{‖V‖ ≤ n}, ΔX)` converge. Stopping the integrand is target 5 of §5.3 with `K = 1_{[[⊥, τ]]}`;
stopping the integrator uses §5.1 target 3. Locality of `L(X)`: the integrals of the
`1_{[[⊥, σ_k]]} V` glue into a semimartingale `Z`, and the integrals of the truncations of `V`,
stopped at `σ_k`, converge to `Z^{σ_k}`; conclude by the locality of Émery convergence (§5.1 target
3). Associativity: truncate by `K = 1_{‖W‖ ≤ m, ‖V‖ ≤ m}`; the integrals of the bounded processes
`KW` and `K B₃(W, V)` agree by the associativity of §4.4 and §5.3 target 5, and converge in the
Émery topology by target 8 and §5.3 target 4. Dominated convergence for multipliers:
`∫ B(Kₙ V, dX) = ∫ Kₙ d(∫ B(V, dX))` (§5.3 target 5) and §5.1 target 5 against the semimartingale
`∫ B(V, dX)`; for real integrands, `Kₙ = V'ₙ/Φ`.

*Needs:* §3.1, §4.4, §4.5, §4.7, §§5.1–5.3; GeneralTheoryOfProcesses §1.1, §2.5.

**Checks.**

- *No domination by the norm.* In the first Check of §5.3, with `B` the inner product,
  `V'ₙ = c 1_{c ≤ n} (1, −1)` is bounded, `‖V'ₙ‖ ≤ ‖V‖` with `V ∈ L(X)`, and `V'ₙ → c(1, −1)`;
  but `∫ ⟪V'ₙ, dX⟫_1 = 2 ∫_0^1 c 1_{c ≤ n} dt → ∞`. Dominated convergence with a domination by
  `‖V‖` fails for vector integrands, which is why target 8 asks for scalar multiples of a fixed
  `V`, or for real integrands.
- *Discrete time.* On ℕ, for every adapted `X` and predictable `V`,
  `(V ●[B; 𝓕, P] X)_n = Σ_{1 ≤ k ≤ n} B(V_k, X_k − X_{k−1})` almost surely: `V` is locally bounded,
  so `V ∈ L(X)` with the integral of §4.3 (§5.3 target 3), and the jumps are given by target 2.

### 5.5 Real integrands: Mémin's theorem

For real integrands the class `L(X)`, defined by the Émery topology, is the decomposition class of
§5.2, against a semimartingale with values in any Hilbert space (Mémin). The proof uses the
semimartingale property of `∫ V dX`, which is part of the definition of `L(X)`, in place of the
completeness of the Émery topology. For vector integrands the statement is false, since `L(X)`
depends on `B` and the decomposition class does not; their description through a decomposition of a
normalized integral, and Mémin's criterion by Cauchy sequences, are Layer 7. The section also
provides the tools of Mémin and Jacod for removing the large jumps of a semimartingale. Standing
assumptions: those of the layer, `V` and `U` real unless stated.

**Targets.**

1. **Mémin's theorem.** For a semimartingale `X` with values in a Hilbert space and a real process
   `V`: `V ∈ L(X)` (for the scalar multiplication) iff `V` is in the decomposition class of `X`
   (`IsSemimartingale.isSemimartIntegrable_iff_isDecompositionIntegrable`), and the two integrals
   then agree (§5.3 target 3).
2. **Integrability against an integral.** The decomposition class of `X` is that of every process
   indistinguishable from `X` (`IsDecompositionIntegrable.congr_right`, any `E`). For bounded
   predictable `U` and predictable `V` with `UV` in the decomposition class of `X`, `V` is in the
   decomposition class of every semimartingale indistinguishable from `U ●ᵈ[𝓕, P] X`
   (`IsSemimartingale.isDecompositionIntegrable_of_mul`). A `V ∈ L(X)` with `|V| ≥ 1` wherever
   `V ≠ 0` is in the decomposition class
   (`IsSemimartingale.isDecompositionIntegrable_of_isSemimartIntegrable_of_one_le`).
3. **Consequences.** For `L : F →L[ℝ] F'`, `F'` Hilbert, a real `V` in the decomposition class of
   `X` is in that of `L ∘ X` (`IsSemimartingale.isDecompositionIntegrable_continuousLinearMap_comp`).
   For `E`-valued `V`: the class is preserved by linear isometries `L : F →ₗᵢ[ℝ] F'`
   (`IsDecompositionIntegrable.linearIsometry_comp`), the class of a finite sum of semimartingales
   contains the intersection of their classes (`IsSemimartingale.isDecompositionIntegrable_finset_sum`),
   and for an orthonormal basis `b` of `F` (finite-dimensional), a predictable `V` in the classes of
   all coordinates `⟪b i, X⟫` is in that of `X` (`IsSemimartingale.isDecompositionIntegrable_of_forall_inner`).
   For real `V` and `F` finite-dimensional, `V` is in the class of `X` iff it is in the classes of
   all coordinates (`IsSemimartingale.isDecompositionIntegrable_iff_forall_inner`).
4. **Removing the large jumps** (Mémin; Jacod). Let `X` be adapted càdlàg with values in a Banach
   space, `B : E →L[ℝ] F →L[ℝ] H` and `V` predictable such that almost surely the jumps with
   `‖B(V, ΔX)‖ > 1` are finitely many on every `[⊥, T]`. There is an adapted càdlàg `J` with finite
   variation, `J_⊥ = 0`, `V` pathwise integrable against `dJ`, such that almost surely
   `‖Δ(X − J)‖ ≤ 1` and `‖B(V, Δ(X − J))‖ ≤ 1` (`StronglyAdapted.exists_jump_le_one`).
5. **Canonical decomposition with bounded jumps.** A Hilbert-valued semimartingale with almost
   surely `‖ΔX‖ ≤ 1` has a decomposition `X = X_⊥ + M + A` with `A` predictable of locally
   integrable variation and `‖ΔA‖ ≤ 1` almost surely, and `M ∈ ℳ²_loc` adapted càdlàg
   (`IsSemimartingale.exists_isLocallySquareIntegrable_of_jump_le_one`).
6. **Estimates along such decompositions** (real `X`). For `X = X_⊥ + M + A` with `A` predictable
   and `M ∈ ℳ²_loc` adapted càdlàg, and bounded predictable `V'` with almost surely `|V' ΔX| ≤ 1`,
   almost surely `|V' ΔA| ≤ 1` (`IsSemimartingaleDecomposition.ae_abs_mul_jump_le_one`). For
   `Z = ∫ V' dX` with `V'` bounded, `J` adapted with finite variation and
   `X − J = (X − J)_⊥ + M + A`, `∫ K dZ = L + ∫ KV' dA + ∫ KV' dJ` for `|K| ≤ 1`, `L`
   indistinguishable from `∫ KV' dM` (`IsSemimartingale.ae_stochIntegral_eq_add_add`). If
   `∫ K₀ dA = |A|` pathwise for a predictable `|K₀| ≤ 1`, then `∫ K₀ |V'| dA = ∫ |V'| d|A|`
   (`HasFiniteVariation.ae_stieltjesIntegralProcess_mul_abs_eq`).

**Route.** Target 1: one direction is §5.3 target 3. For `V ∈ L(X)`, write
`V = 1_{|V| < 1} V + 1_{|V| ≥ 1} V`; the first part is bounded and the class is a vector space
(§5.2 target 9). For the second part, use target 2: with `W = V^{−1} 1_{V ≠ 0}`, `|W| ≤ 1`, and
`Z = ∫ V dX`, `1_{V ≠ 0} · X = ∫ W dZ` by associativity (§5.4 target 7) and `VW = 1_{V ≠ 0}` is
bounded, so `V` is in the class of `1_{V ≠ 0} · X`; it is in the class of `1_{V = 0} · X` since
`V 1_{V = 0} = 0`, and `X − X_⊥` is the sum of the two. For `U V` in the class, with decomposition
`X_⊥ + N + A`, `∫ U dX = N' + ∫ U dA` with `N' = ∫ U dN ∈ ℳ²_loc`, `⟨N'⟩ = ∫ U² d⟨N⟩` (§5.2 target
3), so `V` is integrable against `N'` and `∫ U dA`. Target 3 follows from `L(X) ⊆ L(L ∘ X)` (§5.4
target 6) and from `X = Σ_i ⟪b i, X⟫ b i`, `r ↦ r b i` being a linear isometry, which preserves `⟨·⟩`,
the jumps and the variation. Target 4: the set of times with `‖ΔX‖ > 1` or `‖B(V, ΔX)‖ > 1` is
progressively measurable and finite on compacts; `J` is the sum of those jumps
(GeneralTheoryOfProcesses §4.9). Target 5: a semimartingale with bounded jumps is special (§3.2), and
the jumps of the predictable part of its canonical decomposition are bounded by those of `X`.

*Needs:* §2.6, §3.2, §§5.1–5.4; GeneralTheoryOfProcesses §0.2, §4.8, §4.9.

**Checks.**

- *Vector integrands.* In the first Check of §5.3, `V = c(1, 1) ∈ L(X)` for the inner product but
  `V` is not in the decomposition class of `X`: that class does not depend on `B` and is contained
  in `L(X)` for every `B` (§5.3 target 3), while `V ∉ L(X)` for the coordinatewise product. Target 1
  does not extend to vector integrands.
- *Finite dimension.* For `F = ℝ^d`, a real `V` is in `L(X)` iff it is in `L(Xⁱ)` for every
  coordinate `Xⁱ` (targets 1 and 3).

### 5.6 Local martingales and σ-martingales

The integral of a bounded predictable process against a local martingale is a local martingale, but
for an unbounded `V ∈ L(M)` the integral `∫ B(V, dM)` need not be one. It is a σ-martingale: for
`H = (1 + ‖V‖)^{−1} > 0`, `∫ H d(∫ B(V, dM)) = ∫ B(HV, dM)` is a local martingale. σ-martingales are
exactly the integrals against local martingales (Émery 1980). Standing assumptions: those of the layer.

**Definitions.**

- **σ-martingale.** `IsSigmaMartingale X 𝓕 P`: `X` is a semimartingale and there is a predictable
  real `H` with `H > 0` everywhere, `H ∈ L(X)` and `H ●[𝓕, P] X` a local martingale.

**Targets.**

1. **Local martingales with integrable variation.** For `A` adapted with integrable variation and
   values in a Hilbert space, and predictable `V` with `‖V‖ ≤ 1`, `∫_{(⊥, t]} B(V, dA)` is integrable
   (`HasIntegrableVariation.integrable_stieltjesIntegral`; `G` Banach in targets 1–2). If moreover
   `A` is a local martingale, `E[∫_{(⊥, t]} B(H, dA)] = 0` for every predictable `H` with `‖H‖ ≤ 1`
   (`HasIntegrableVariation.integral_stieltjesIntegral_lsmul_eq_zero` for real `H`,
   `HasIntegrableVariation.integral_stieltjesIntegral_eq_zero`).
2. **Martingale property.** For `A` adapted with integrable variation such that
   `E[∫_{(⊥, t]} B(H, dA)] = 0` for every predictable `‖H‖ ≤ 1` and every `t`, and predictable
   `‖K‖ ≤ 1`, `∫ B(K, dA)` is a martingale
   (`HasIntegrableVariation.martingale_stieltjesIntegralProcess_of_integral_eq_zero`); so it is for
   a local martingale `A` with integrable variation (`HasIntegrableVariation.martingale_stieltjesIntegralProcess`),
   and for a local martingale `A` with finite and locally integrable variation `∫ B(K, dA)` is a
   local martingale (`HasLocallyIntegrableVariation.isLocalMartingale_stieltjesIntegralProcess`).
3. **Integrals against local martingales.** For a local martingale `M` adapted càdlàg with values in
   a Hilbert space and predictable `K` with `‖K‖ ≤ 1`, `∫ B(K, dM)` is indistinguishable from a
   local martingale (`IsLocalMartingale.exists_isLocalMartingale_stochIntegral`); for bounded
   predictable `K`, `K ●[B; 𝓕, P] M` is a local martingale
   (`IsLocalMartingale.isLocalMartingale_semimartIntegral`), and so it is when `K` is bounded by
   `Cₙ` on `[[⊥, τₙ]]` along a localizing sequence
   (`IsLocalMartingale.isLocalMartingale_semimartIntegral_of_isLocalizingSequence`).
4. **σ-martingales.** A σ-martingale is a semimartingale (`IsSigmaMartingale.isSemimartingale`), and
   an adapted càdlàg local martingale is a σ-martingale, with `H = 1`
   (`IsLocalMartingale.isSigmaMartingale`). For a local martingale `M` adapted càdlàg and
   `V ∈ L(M)` for `B`, `V ●[B; 𝓕, P] M` is a σ-martingale
   (`IsLocalMartingale.isSigmaMartingale_semimartIntegral`). A semimartingale `Y` with the
   increments of a σ-martingale is one (`IsSigmaMartingale.congr`). For a σ-martingale `X` and a
   real `V ∈ L(X)`, `V ●[𝓕, P] X` is a σ-martingale
   (`IsSigmaMartingale.isSigmaMartingale_semimartIntegral`).
5. **Characterization** (Émery 1980, Proposition 2; Jacod–Shiryaev III.6e). `X` is a σ-martingale iff it is a
   semimartingale and `X − X_⊥ = V ●[𝓕, P] M` for an adapted càdlàg local martingale `M` and a real
   `V ∈ L(M)` (`isSigmaMartingale_iff_exists_isLocalMartingale`).

**Route.** Target 1: for real `A`, `E[∫ H dA] = E[∫ H dAᵖ]` with `Aᵖ` the compensator, which
vanishes for a local martingale (GeneralTheoryOfProcesses §4.6); in a Hilbert space, test against
continuous linear forms `φ`, with `φ(∫ H dA) = ∫ H d(φ ∘ A)`. A vector `H` is the pointwise limit of
predictable simple functions `Σ_y 1_{S_y} y` with `‖·‖ ≤ 1`, `∫ B(1_S y, dA) = B(y, ∫ 1_S dA)`, and
the expectations converge in `L¹` by dominated convergence with the bound `2‖B‖ |A|_∞`. Target 2:
`H = 1_{(s, t] × D} K` with `D ∈ 𝓕_s` gives the martingale property. Target 3: `M = N + A` with `N`
locally square-integrable and `A` a local martingale with locally integrable variation (He–Wang–Yan
7.17, GeneralTheoryOfProcesses §4.9); `∫ B(K, dN) ∈ ℳ²_loc` (§4.7) and `∫ B(K, dA)` is a local
martingale by target 2. Target 4: with `H = (1 + ‖V‖)^{−1}`, `∫ H d(∫ B(V, dM)) = ∫ B(HV, dM)` by
associativity (§5.4) and `‖HV‖ ≤ 1`; for a σ-martingale `X` with `M = ∫ H dX`,
`∫ V dX = ∫ (V/H) dM`. Target 5: `M = ∫ H dX` and `V = H^{−1}`; the converse is target 4.

*Needs:* §3.1, §4.7, §§5.3–5.4; GeneralTheoryOfProcesses §2.5, §2.6, §§4.2–4.3, §4.6, §4.9;
Mathlib `Martingale`.

**Checks.**

- *A σ-martingale that is not a local martingale* (a variant of the opening example of Émery 1980,
  pp. 152–153, with an independent sign in place of the second exponential time). Let `τ` be
  exponential, `η` independent of `τ` with `P(η = ±1) = 1/2`, `M_t = η 1_{t ≥ τ}` for the augmented
  filtration it generates, a bounded martingale, and `V_t = t^{−1}` for `t > 0`. Then `V ∈ L(M)`
  (pathwise `∫ V d|M| = τ^{−1}`) and `X = V ●[𝓕, P] M = η τ^{−1} 1_{t ≥ τ}` is a σ-martingale
  (target 4), but `E|X_{σ ∧ t}| = ∞` for every stopping time `σ` with `P(σ > 0) > 0` and every
  `t > 0`, so `X` is not a local martingale.

## Layer 6: Quasimartingales and the Bichteler–Dellacherie theorem

The semimartingales are exactly the processes against which the elementary integral is continuous,
from the simple processes with the uniform norm to the random variables with the convergence in
probability: they are the *good integrators*. This layer proves it on an index of the conventions,
for real processes and for processes with values in a separable Hilbert space, along the route of
Beiglböck and Siorpaes. Discrete estimates along finite grids show that a bounded good integrator
is, before stopping times exceeding any given time with high probability, a quasimartingale.
Quasimartingales with values in a separable Hilbert space are semimartingales: a Rao-type
supermartingale dominates the drifts of all the real processes `φ ∘ X`, `‖φ‖ ≤ 1`, the real
Doob–Meyer decomposition dominates all these drifts by one predictable increasing process, and the
drift is assembled in a Hilbert basis. The layer ends with the consequences: Stricker's theorem,
invariance under absolutely continuous changes of measure, Métivier's characterization of
semimartingales by control processes with its counterexample in `ℓ²`, and the fact that the
elementary integral against a process which is not a semimartingale has no extension with the
dominated convergence theorem.

Throughout the layer, for a real Hilbert space `H`, the *dual integrands* are the (simple or
predictable) processes with values in the dual `H* = H →L[ℝ] ℝ`, paired with an `H`-valued
integrator by evaluation, that is `B = ContinuousLinearMap.id ℝ (H →L[ℝ] ℝ)` (the elementary
integral `V ●L X`). The *real integrands* of an `F`-valued integrator are paired with it by scalar
multiplication, `B = ContinuousLinearMap.lsmul ℝ ℝ`. For `H = ℝ` both reduce to the multiplication
`ContinuousLinearMap.mul ℝ ℝ` through the isometry `ℝ →L[ℝ] ℝ ≅ ℝ`, and the real statements are the
case `H = ℝ` of the Hilbert ones.

### 6.1 Good integrators

A good integrator for a continuous bilinear map `B` is a process whose elementary integrals of the
simple processes bounded by `1` are bounded in probability at each time. The section gives the
definition, its basic stability properties, and the easy half of the Bichteler–Dellacherie theorem:
processes with a control process, hence semimartingales, are good integrators for every `B`.

**Definitions.**

- *Good integrator* (`IsGoodIntegrator B X 𝓕 P`). Let `E, F, G` be real normed spaces,
  `B : E →L[ℝ] F →L[ℝ] G`, `ι` a linear order with a least element `⊥` and `X : ι → Ω → F`. Then
  `X` is a good integrator for `B` if for every time `t` and every `ε > 0` there is `C ∈ ℝ` such
  that `P(‖(V ●[B] X)_t‖ ≥ C) ≤ ε` for every simple process `V` with values in `E`
  (GeneralTheoryOfProcesses §1.12) with `‖V_s(ω)‖ ≤ 1` for all `s` and `ω`. The definition asks
  nothing of `X` besides this bound: adaptedness and path regularity are separate hypotheses.

**Targets.**

1. *Basic API.* The constant `C` can be chosen nonnegative (`IsGoodIntegrator.exists_nonneg`). A
   good integrator for `B` is a good integrator for `B ∘ L` for every continuous linear map
   `L : E' →L[ℝ] E` (`IsGoodIntegrator.comp_left` proves it for `‖L‖ ≤ 1`; for a general `L`,
   replace `C ≥ 0` by `max 1 ‖L‖ · C`). `X − c` is a good integrator for every random variable
   `c : Ω → F` (`IsGoodIntegrator.sub_const`). Good integrators for `B` form a vector space: sums
   and scalar multiples of good integrators are good integrators. A process indistinguishable from
   a good integrator is one. For a continuous linear map `L : F →L[ℝ] F'` and
   `B' : E →L[ℝ] F' →L[ℝ] G`, `L ∘ X` is a good integrator for `B'` if and only if `X` is a good
   integrator for the bilinear map `(v, x) ↦ B'(v, L x)`.
2. *Smaller filtrations.* For filtrations `𝓖 ≤ 𝓕`, a good integrator for `𝓕` is a good integrator
   for `𝓖` (`IsGoodIntegrator.of_le`): a simple process for `𝓖` is a simple process for `𝓕`, with
   the same elementary integral (`SimpleProcess.ofLE`, `SimpleProcess.integral_ofLE`).
3. *Absolutely continuous measures.* For finite measures `Q ≪ P`, a good integrator under `P` is a
   good integrator under `Q` (`IsGoodIntegrator.of_absolutelyContinuous`). With it, the uniform
   absolute continuity of finite measures: for finite `Q ≪ P` and `ε > 0` there is `δ > 0` with
   `Q(A) < ε` whenever `P(A) < δ` (`Measure.AbsolutelyContinuous.exists_pos_measure_lt`), so that
   `P(Aₙ) → 0` implies `Q(Aₙ) → 0`.
4. *Processes with a control process are good integrators* (`IsControlProcess.isGoodIntegrator`).
   Let `ι` be a conditionally complete linear order with `⊥`, with a second-countable order
   topology and its Borel σ-algebra, `P` finite, `E, F, G` real normed spaces, and `X` with
   strongly measurable values. If `A` is a control process of `X` for `B` (§4.1), then `X` is a
   good integrator for `B`.
5. *Semimartingales are good integrators, for every bilinear map* (`IsSemimartingale.isGoodIntegrator`):
   on an index of the conventions, with `P` finite and the usual conditions, a semimartingale with
   values in a Hilbert space `F` is a good integrator for every `B : E →L[ℝ] F →L[ℝ] G`, `E` normed
   and `G` Hilbert.

**Route.** For target 4, let `σ_k` be the first time at which `A` reaches `k`. Since `A_{σ_k−} ≤ k`
and `∫_{]⊥, σ_k[} ‖V‖² dA ≤ k` for `‖V‖ ≤ 1`, the control inequality gives
`E sup_{t < σ_k} ‖(V ●[B] X)_t‖² ≤ k² P(Ω)` for every simple `V` bounded by `1`, and
`P(σ_k ≤ t) → 0` because `A` has real values; Chebyshev's inequality concludes. Target 5 is target 4
with the existence of control processes for semimartingales (§4.2). Target 3: if `X` is not a good
integrator under `Q`, events of `Q`-measure at least `ε` have `P`-measure tending to `0`, which
uniform absolute continuity forbids.

*Needs:* §3.1, §4.1, §4.2; GeneralTheoryOfProcesses §1.12; Mathlib
`MeasureTheory.Measure.AbsolutelyContinuous`, `MeasureTheory.Measure.rnDeriv`,
`MeasureTheory.exists_pos_setLIntegral_lt_of_measure_lt`.

**Checks.**

- On `ℕ`, every real process with measurable values is a good integrator for the multiplication:
  `|(V ● X)_n| ≤ ∑_{k < n} |X_{k+1} − X_k|` for `|V| ≤ 1`, a finite sum of measurable variables.
  This is consistent with every adapted process on `ℕ` being a semimartingale (§3.1).
- On a probability space, a deterministic càdlàg function `f : ι → ℝ`, seen as a process for any
  filtration, is a good integrator if and only if it has finite variation on every `[⊥, t]`: for
  `|V| ≤ 1`, `|(V ● f)_t|` is at most the variation of `f` on `[⊥, t]`, and deterministic simple
  processes equal to the signs of the increments of `f` along a partition attain the variation sums.

### 6.2 Mean variation along grids

The discrete objects of the proof of Beiglböck and Siorpaes, on a general index and for processes
with values in a Banach or Hilbert space: finite grids and simple processes on them, a maximal
inequality along grids, the mean variation of a process along a grid before a stopping time, and
the three estimates of Beiglböck–Siorpaes (Lemmas 3.2, 4.1 and 4.2). For processes with values in
a Hilbert space the mean variation uses the norms `‖E[ΔY | 𝓕]‖` of the conditional increments, and
the signs of the conditional increments of the real case become their directions.

**Definitions.**

- *Successor in a grid* (`gridNext G s`). For a finite set `G ⊆ ι` and `s ∈ ι`, the least element
  of `G` strictly larger than `s`, or `s` itself if there is none. We write `s⁺ = gridNext G s`.
- *Simple processes from families and grids* (`SimpleProcess.ofFamily I a b c`,
  `SimpleProcess.ofGrid G c`). For a finite family of times `a i ≤ b i` and uniformly bounded
  `𝓕_{a i}`-measurable `c i`, the simple process `∑_{i ∈ I} c i 1_{]a i, b i]}`, with value `0` at
  `⊥`; and `ofGrid G c = ofFamily G id (gridNext G) c = ∑_{s ∈ G} c s 1_{]s, s⁺]}` for bounded
  `𝓕_s`-measurable `c s`. Along the increasing enumeration of `G`, `ofGrid G c` has the same
  process as the constructor `SimpleProcess.ofGridSeq` of GeneralTheoryOfProcesses §1.12.
- *Stopped mean variation* (`stoppedMeanVariation Y 𝓕 P G ρ`). For `Y` with values in a real
  Banach space, a finite grid `G` and a random time `ρ : Ω → WithTop ι`, the real number
  `∑_{s ∈ G} E[1_{s < ρ} ‖E[Y_{s⁺} − Y_s | 𝓕_s]‖]`.
- *Direction of the conditional increments* (`condIncrDir Y 𝓕 P G s`). For `Y` with values in a
  real Hilbert space `H`, the `𝓕_s`-measurable random functional `⟪u, ·⟫ ∈ H*`, where `u` is the
  direction `‖c‖⁻¹ c` of the conditional increment `c = E[Y_{s⁺} − Y_s | 𝓕_s]` (and `u = 0` where
  `c = 0`). The *direction process* (`condIncrDirProcess Y 𝓕 P G ρ`) is the simple dual integrand
  `ofGrid G (s ↦ 1_{s < ρ} condIncrDir Y 𝓕 P G s)`, for a stopping time `ρ`.
- *Convex combinations of indicators* (`convexIndicator w A`). For a probability vector `w` on `ℕ`
  with finite support (Mathlib's `Convexity.StdSimplex ℝ ℕ`) and sets `A k`, the function
  `∑_k w_k 1_{A k}`.

**Targets.**

1. *Grids.* `s ≤ s⁺`; `s⁺ ∈ G` when `s < s⁺`; no point of `G` lies strictly between `s` and `s⁺`;
   the intervals `]s, s⁺]`, `s ∈ G`, are pairwise disjoint (`pairwiseDisjoint_Ioc_gridNext`);
   telescoping `∑_{s ∈ G, a ≤ s < b} (f(s⁺) − f(s)) = f(b) − f(a)` for `a ≤ b` in `G`
   (`sum_gridNext_sub`).
2. *Elementary integrals on a grid.* A simple process `V` whose intervals have their endpoints in
   `G` is constant on each `]s, s⁺]`, with `𝓕_s`-measurable value `V_{s⁺}`, and
   `(V ●[B] X)_t = ∑_{s ∈ G} B(V_{s⁺}, X_{s⁺ ∧ t} − X_{s ∧ t})`
   (`SimpleProcess.integral_apply_eq_sum_gridNext`). The integral of `ofFamily` and `ofGrid` is the
   corresponding sum (`SimpleProcess.integral_ofFamily_apply`, `SimpleProcess.integral_ofGrid_apply`),
   the endpoints of `ofGrid G c` lie in `G`, and `‖ofGrid G c‖ ≤ C` when all `‖c s‖ ≤ C`.
3. *Maximal inequality on a grid* (`measure_exists_le_norm_integral_le`). Let `X` be adapted, and
   assume `P(‖(V ●[B] X)_T‖ ≥ C) ≤ ε` for every simple `V` bounded by `1`. Then for every such `V`
   and every finite grid `G` containing the endpoints of the intervals of `V`,
   `P(∃ u ∈ G, u ≤ T, ‖(V ●[B] X)_u‖ ≥ C) ≤ ε`.
4. *Stopping.* A good integrator `X`, adapted, stopped strictly before a random time `τ`
   (`stoppedProcessBefore X τ`, §3.3), with `‖X^{τ−}‖ ≤ c`, is a good integrator
   (`isGoodIntegrator_stoppedProcessBefore`). On an index of the conventions, an adapted good
   integrator with right-continuous paths stopped at any random time `τ` is a good integrator.
5. *Grids exhausting a countable dense set* (`exists_grids`). On an index of the conventions, for
   every time `T` there are finite sets `D_n ⊆ [⊥, T]`, increasing in `n` and containing `T`, such
   that for every `t ≤ T` the least point of `D_n` above `t` (`(D n).ceil t`) converges to `t`.
6. *Approximation from the right* (`integral_integral_le_of_forall_grid`). Let `P` be finite, `Z`
   take values in a real normed space `E`, with strongly measurable values bounded by `K` and
   right-continuous paths, and `D_n` as in target 5. If `E[(W ●L Z)_T] ≤ C` for every simple `W`
   with values in the unit ball of `E*` whose endpoints lie in some `D_n`, then
   `E[(V ●L Z)_T] ≤ C` for every simple `V` with values in the unit ball of `E*`.
7. *Mean variation bound, Lemma 3.2 of Beiglböck–Siorpaes* (`integral_integral_stoppedProcess_le`).
   Let `E` be a real Banach space, `P` finite, `Y` adapted with `‖Y‖ ≤ K`, `ρ` a stopping time,
   `G ⊆ [⊥, T]` finite, and `V` a simple process with values in the unit ball of `E*` and
   endpoints in `G`. Then `E[(V ●L Y^ρ)_T] ≤ stoppedMeanVariation Y 𝓕 P G ρ + 2K P(Ω)`. With it:
   `E[W(Y_u − Y_s)] = E[W(E[Y_u − Y_s | 𝓕_s])]` for an `𝓕_s`-measurable `W` with values in the unit
   ball of `E*` (`integral_apply_sub_eq_integral_apply_condExp`), and
   `E[W(Y_u − Y_s)] ≤ E[1_A ‖E[Y_u − Y_s | 𝓕_s]‖]` when `‖W‖ ≤ 1_A`
   (`integral_apply_sub_le_integral_indicator_norm_condExp`). The stopped mean variation is
   nonnegative, monotone in `ρ` (`stoppedMeanVariation_mono`), and if
   `1_{s < ρ} ≤ 2 ∑_k μ_k 1_{s < ρ_k}` at the points of `G` with `μ_k ≥ 0`, it is at most
   `2 ∑_k μ_k stoppedMeanVariation Y 𝓕 P G ρ_k` (`stoppedMeanVariation_le_sum`).
8. *Directions* (Hilbert `H`). `condIncrDir Y 𝓕 P G s` is `𝓕_s`-measurable, of norm at most `1`,
   and maps the conditional increment to its norm (`condIncrDir_apply_condExp`). For integrable
   `Y`, the direction process attains the stopped mean variation:
   `E[(condIncrDirProcess Y 𝓕 P G ρ ●L Y)_T] = stoppedMeanVariation Y 𝓕 P G ρ` for `G ⊆ [⊥, T]`
   (`integral_integral_condIncrDirProcess`).
9. *Refining the grid* (`stoppedMeanVariation_le_of_subset`). For `Y` adapted with values in `H`,
   `‖Y‖ ≤ K`, a stopping time `ρ` and grids `G ⊆ G' ⊆ [⊥, T]`,
   `stoppedMeanVariation Y 𝓕 P G ρ ≤ stoppedMeanVariation Y 𝓕 P G' ρ + 4K P(Ω)`.
10. *Lemma 4.1 of Beiglböck–Siorpaes* (`exists_isStoppingTime_stoppedMeanVariation_le`). Let `Y`
    be adapted with values in `H`, `‖Y‖ ≤ K`, `C₀ ≥ 0`, and assume
    `P(‖(V ●L Y)_T‖ ≥ C₀) ≤ ε` for every simple dual integrand `V` bounded by `1`. For every finite
    grid `G ⊆ [⊥, T]` containing `T` there is a stopping time `ρ` with `P(ρ < ∞) ≤ ε` and
    `stoppedMeanVariation Y 𝓕 P G ρ ≤ (C₀ + 2K) P(Ω)`.
11. *Lemma 4.2 of Beiglböck–Siorpaes, measure-theoretic part* (`exists_convexWeights_forall_gt_half`).
    For `P` finite and measurable sets `A_n` with `P(A_nᶜ) ≤ ε`, `ε > 0`, there are forward convex
    weights `μ_n` (probability vectors supported in `[n, ∞)`) and a set `B` with `P(Bᶜ) ≤ 6ε` on
    which `∑_k μ_{n,k} 1_{A_k} > 1/2` for every `n`. With it, the Markov bound
    `P(∑_k w_k 1_{A_k} ≤ 3/4) ≤ 4ε` for every probability vector `w`
    (`measure_convexIndicator_le`).
12. *Lemma 4.2 of Beiglböck–Siorpaes* (`exists_isStoppingTime_one_le_two_mul_convexIndicator`). Let
    `ι` be a conditionally complete linear order with `⊥` and a first-countable order topology, `P`
    finite, `𝓕` right-continuous, `ρ_n` stopping times with `P(ρ_n ≤ T) ≤ ε`, and `D_n ⊆ [⊥, T]`
    finite. There are forward convex weights `μ_n` and a stopping time `ρ` with `P(ρ ≤ T) ≤ 6ε`
    and `1_{s < ρ} ≤ 2 ∑_k μ_{n,k} 1_{s < ρ_k}` for every `n` and every `s ∈ D_n`.

**Route.**

- Target 3: the first point `ρ` of `G` at which `‖(V ●[B] X)_u‖ ≥ C` takes finitely many values,
  so `V 1_{]⊥, ρ]}` is again a simple process bounded by `1`; its integral at `T` is the value at
  `ρ ∧ T`. Target 4, strictly before `τ`: on the event, take the last grid point `g` before `τ`;
  `(V ●[B] X^{τ−})_T` is `(V ●[B] X)_g` plus one increment of norm at most `2‖B‖c`, and target 3
  applies with `C + 2‖B‖c`. Target 4, at `τ`: by right-continuity, `sup_{u ≤ T} ‖(V ●[B] X)_u‖` is a
  supremum over a countable set exhausted by finite grids containing the endpoints of `V`; target 3
  and continuity from below bound it in probability uniformly in `V`.
- Target 6: move each endpoint of `V` to the least point of `D_n` above it. Consecutive endpoints
  of `V` give disjoint moved intervals, so the moved processes are still bounded by `1`; the
  integrals converge by right-continuity and bounded convergence.
- Target 7: on `]s, s⁺]` the integrand is an `𝓕_s`-measurable functional of norm at most
  `1_{s < ρ}` up to the increment straddling `ρ`, whose total contribution is at most `2K`
  (`abs_sum_indicator_apply_sub_stoppedProcess_le`); condition each increment on `𝓕_s` with
  Mathlib's `condExp_bilin_of_stronglyMeasurable_left`.
- Target 9: by target 8, the mean variation along `G` is the expectation of the integral of the
  direction process of `G` against `Y`; its endpoints lie in `G'`, and target 7 along `G'` applies,
  the passage between `Y` and `Y^ρ` costing `2K` twice.
- Target 10: let `S_u` be the partial sums along `G` of the integral of the direction process with
  `ρ = ∞`, and `ρ` the first `u ∈ G` with `S_u ≥ C₀`. Target 3 gives `P(ρ < ∞) ≤ ε`. The direction
  process stopped at `ρ` attains the mean variation before `ρ` (target 8), and its integral at `T` is
  at most `C₀ + 2K` on every path: below `C₀` before `ρ`, plus one increment of norm at most `2K`.
- Target 11: Komlós's lemma in `L²` (GeneralTheoryOfProcesses §3.1) for the indicators of the
  `A_n` gives forward convex combinations `η_n` converging in `L²`, hence in probability, to some
  `L`. Choose `n_j ≥ j` such that `∑_k η_{n_j, k} 1_{A_k}` is within `1/12` of `L` outside a set
  `E_j` of measure at most `ε 2^{−j−1}`, and let `μ_j = η_{n_j}`. The Markov bound and `E_0` give
  `P(L ≤ 2/3) ≤ 4ε + ε/2`, and on `B = {L > 2/3} ∖ ⋃_j E_j` every combination exceeds
  `2/3 − 1/12 > 1/2`. No Egorov theorem is needed.
- Target 12: apply target 11 to `A_k = {T < ρ_k}`. For `s ∈ D_n` let `σ_{n,s} = s` on the
  `𝓕_s`-measurable event `∑_k μ_{n,k} 1_{s < ρ_k} ≤ 1/2` and `∞` elsewhere, and let `ρ` be the
  infimum of the countably many stopping times `σ_{n,s}`, a stopping time for a right-continuous
  filtration. On `B`, `1_{s < ρ_k} ≥ 1_{T < ρ_k}` for `s ≤ T` gives `ρ > T`.

*Needs:* §3.3, §6.1; GeneralTheoryOfProcesses §0.1, §1.1, §1.12, §2.4, §3.1; Mathlib
`MeasureTheory.condExp`, `MeasureTheory.condExp_bilin_of_stronglyMeasurable_left`,
`Convexity.StdSimplex`, `innerSL`.

**Checks.**

- On `ℕ` with `G = {0, …, n}` and `ρ = ∞`, `stoppedMeanVariation Y 𝓕 P G ρ` is
  `∑_{k < n} E‖E[Y_{k+1} − Y_k | 𝓕_k]‖`, the expected variation on `[0, n]` of the predictable part
  of Doob's decomposition of `Y`.
- For a real submartingale `Y` and `ρ = ∞`, the conditional increments are nonnegative and
  `stoppedMeanVariation Y 𝓕 P G ρ = E[Y_{max G}] − E[Y_{min G}]`. For a martingale it is `0` for
  every `G` and `ρ`, which tells the definition apart from the variant with `E‖Y_{s⁺} − Y_s‖`.
- For `H = ℝ`, `condIncrDir Y 𝓕 P G s` is multiplication by the sign of `E[Y_{s⁺} − Y_s | 𝓕_s]`
  (with sign `0` at `0`), the integrand of Beiglböck and Siorpaes.

### 6.3 Quasimartingales are semimartingales

Quasimartingales with values in a normed space are defined in GeneralTheoryOfProcesses §2.4
(`IsQuasimartingale`): adapted integrable processes whose elementary integrals of the simple dual
integrands bounded by `1` have expectations bounded from above at each time. This section proves
that a càdlàg quasimartingale with values in a separable Hilbert space is a special semimartingale
(Métivier §10). For real processes, it contains Rao's decomposition of a quasimartingale into a
difference of nonnegative supermartingales (He–Wang–Yan 8.13) and the classical theorem that càdlàg
quasimartingales are semimartingales, as the case `H = ℝ`. The proof uses the càdlàg modification of
a real submartingale along `regularityTimes ι`, which is a submartingale under the usual conditions
even when `t ↦ E[X_t]` is not right-continuous, and then not a modification
(`Submartingale.submartingale_cadlagModifReal`, GeneralTheoryOfProcesses §2.4).

**Targets.**

1. *The dominating supermartingale* (`IsQuasimartingale.exists_supermartingale_add`). Let `ι` be a
   linear order with `⊥`, `P` finite, `F` a real normed space and `X` a quasimartingale. For every
   time `T` there is a nonnegative supermartingale `U` such that `U + φ ∘ X^T` is a supermartingale
   for every `φ ∈ F*` with `‖φ‖ ≤ 1`, where `X^T_t = X_{t ∧ T}`.
2. *Rao's decomposition* (`IsQuasimartingale.exists_supermartingale_sub`, He–Wang–Yan 8.13, Rao
   1969). For a real quasimartingale `X` and a time `T` there are supermartingales `Y` and `Z` with
   `Y_t ≥ 0`, `Z_t ≥ 0` and `X_{t ∧ T} = Y_t − Z_t` almost surely, for every `t`.
3. *Differences of right limits* (`indistinguishable_rightContModifReal_sub`). Let `ι` be a linear
   order with `⊥` and a second-countable order topology, `P` finite. A right-continuous process
   equal almost surely to `S₁ − S₂` at each time of the countable set `regularityTimes ι`, for real
   quasimartingales `S₁, S₂`, is indistinguishable from
   `rightContModifReal S₁ − rightContModifReal S₂`, the difference of their right limits along
   `regularityTimes ι` (GeneralTheoryOfProcesses §2.4).
4. *Domination of compensators* (`ae_abs_sub_le_of_isLocalSubmartingale`). On an index of the
   conventions, with `P` finite and the usual conditions: if `R + Y` and `R − Y` are càdlàg real
   local submartingales, `C` a compensator of `Y` and `B` a compensator of `R`
   (GeneralTheoryOfProcesses §4.6), then almost surely `|C_t − C_s| ≤ B_t − B_s` for all `s ≤ t`.
   With it: a finite sum of compensators is a compensator of the sum (`IsPredictableCompensator.finsetSum`,
   by induction from the sums of GeneralTheoryOfProcesses §4.6), and an adapted process equal
   almost surely at each time to a submartingale is a submartingale (`Submartingale.congr_ae`).
5. *Domination of the drifts* (`IsQuasimartingale.exists_dominating`). On an index of the
   conventions, with `P` finite and the usual conditions, let `X` be a càdlàg quasimartingale with
   values in a real normed space `F` and `T` a time. There is a predictable process `B` with
   increasing right-continuous paths, `B_⊥ = 0` and locally integrable variation, such that for
   every `φ ∈ F*` with `‖φ‖ ≤ 1` the real process `φ ∘ X^T` has a compensator, and every compensator
   `C` of it satisfies `|C_t − C_s| ≤ B_t − B_s` for all `s ≤ t`, almost surely.
6. *Quasimartingales at stopping times* (`IsQuasimartingale.integrable_stoppedValue`,
   `IsQuasimartingale.integrable_and_integral_norm_stoppedValue_le`). Let `H` be a real inner
   product space, `X` a quasimartingale with values in `H` and right-continuous paths, and `C` a
   bound at time `T` of the expectations of the elementary integrals of the simple dual integrands
   bounded by `1`. For every stopping time `ρ ≤ T`, `X_ρ` is integrable and
   `E‖X_ρ‖ ≤ E‖X_T‖ + C`. For `ρ` with values in a finite set this holds on any conditionally
   complete linear order with `⊥` (`IsQuasimartingale.integrable_and_integral_norm_le_of_finite`).
7. *The drift in a Hilbert basis.* Let `H` be a separable real Hilbert space. If the increments of
   the compensators of all `⟪h, X^T⟫`, `‖h‖ ≤ 1`, are dominated by those of an increasing `B`, then
   for an orthonormal family `(b_i)` with countable index and compensators `c_i` of the coordinates
   `⟪b_i, X^T⟫`, almost surely `‖∑_{i ∈ J} (c_{i,t} − c_{i,s}) b_i‖ ≤ B_t − B_s` for all finite `J`
   and `s ≤ t` (`ae_norm_sum_le_of_dominated`). Conversely, for a complete filtration, a Hilbert
   basis `b`, adapted real processes `c_i` vanishing at `⊥` and an increasing right-continuous `B`
   with `B_⊥ = 0` dominating them in this sense, there is an adapted `H`-valued process `A` with
   finite variation, `A_⊥ = 0` and `‖A_t‖ ≤ B_t`, whose coordinates `⟪b_i, A⟫` are almost surely the
   `c_i` (`exists_of_ae_norm_sum_le`).
8. *A martingale criterion in a Hilbert basis* (`martingale_of_forall_inner`). An integrable
   adapted `H`-valued process whose coordinates in a countable Hilbert basis are real martingales
   is a martingale.
9. *Localization by deterministic times* (`isSemimartingale_of_forall_min`). Under the usual
   conditions, an adapted càdlàg process `X` with values in a Banach space such that `X^T` is a
   semimartingale for every time `T` is a semimartingale.
10. *Quasimartingales are semimartingales* (`IsQuasimartingale.isSemimartingale`, Métivier §10). On
    an index of the conventions, with `P` finite and the usual conditions, a quasimartingale with
    càdlàg paths and values in a separable real Hilbert space is a semimartingale.
11. *Quasimartingales are special* (`IsQuasimartingale.hasLocallyIntegrableSup`,
    `IsQuasimartingale.isSpecialSemimartingale`). For a càdlàg quasimartingale `X` with values in a
    real inner product space, `sup_{s ≤ t} ‖X_s − X_⊥‖` is locally integrable; with values in a
    separable Hilbert space, `X` is a special semimartingale (§3.2).

**Route.**

- Target 1. For `G ∈ 𝓕_s` and an `𝓕_s`-measurable `v` with values in the unit ball of `F*`, the
  content of the predictable rectangle `]s, u] × G` with coefficient `v` is `E[1_G v(X_u − X_s)]`.
  For `t ≤ T` and `S ∈ 𝓕_t`, let `λ_t(S)` be the supremum of the contents of the finite families
  of disjoint predictable rectangles in `]t, T] × S`. It is bounded by the quasimartingale bound at
  `T` (such a family is a simple dual integrand bounded by `1`), countably additive on `𝓕_t`
  (split a family along a countable partition, merge families over disjoint sets) and absolutely
  continuous with respect to `P`. Let `U_t` be its Radon–Nikodym derivative on `𝓕_t` for `t ≤ T`,
  and `0` for `t > T`. Adding the rectangle `]s, t] × S` with coefficient `φ` to a family in
  `]t, T] × S` gives `λ_t(S) + E[1_S φ(X_t − X_s)] ≤ λ_s(S)` for `S ∈ 𝓕_s`, which is the
  supermartingale property of `U + φ ∘ X^T`.
- Target 2: with `U` of target 1 and the nonnegative martingale `M_t = E[(X_T)⁻ | 𝓕_t]`,
  `X^T = (U + X^T + M) − (U + M)`, and `U_T = 0` makes `U + X^T + M` nonnegative.
- Target 3: almost surely `X = S₁ − S₂` at all the times of the countable set `regularityTimes ι`,
  and the paths of `S₁` and `S₂` along it have right limits at every time (the regularity of
  quasimartingales, GeneralTheoryOfProcesses §2.4); right-continuity identifies `X_t` with the
  right limit of `S₁ − S₂` along `regularityTimes ι`, which is the value itself at a time isolated
  on the right.
- Target 4: the compensators `C₊, C₋` of the local submartingales `R ± Y` are increasing (local
  Doob–Meyer, GeneralTheoryOfProcesses §3.4); `(C₊ + C₋)/2` and `(C₊ − C₋)/2` are compensators of
  `R` and `Y`, and compensators are unique up to indistinguishability.
- Target 5: let `U` be the supermartingale of target 1 and `R` the càdlàg modification of the
  submartingale `−U`. By target 3 and the submartingale property of càdlàg modifications
  (GeneralTheoryOfProcesses §2.4), `R + φ ∘ X^T` and `R − φ ∘ X^T` are càdlàg submartingales for
  `‖φ‖ ≤ 1` (`submartingale_cadlagModifReal_add`); `B` is the compensator of `R`, and target 4
  concludes.
- Target 6: for `ρ` with values in a finite set `D`, pair `X_T − X_ρ` with the direction `u` of
  `X_ρ`: the simple process `∑_{d ∈ D} 1_{ρ = d} ⟪u, ·⟫ 1_{]d, T]}` is a dual integrand bounded by
  `1` whose integral at `T` is `⟪u, X_T⟫ − ‖X_ρ‖`. A general `ρ ≤ T` is the limit from above of the
  stopping times `(D_n).ceil ∘ ρ` with values in the grids of §6.2 target 5, and Fatou's lemma
  concludes by right-continuity.
- Target 10: fix `T`. Take `B` of target 5, a Hilbert basis `(b_i)` (countable since `H` is
  separable), compensators `c_i` of `⟪b_i, X^T⟫`, and `A` of target 7, so that
  `⟪b_i, X^T − X_⊥ − A⟫` is a local martingale for every `i`. Let `ρ_n` be the first time at which
  `‖X^T − X_⊥‖` reaches `n` or `B` stops having an integrable supremum. Stopped at `ρ_n`,
  `X^T − X_⊥ − A` is bounded on each `[⊥, t]` by `n + ‖X_{ρ_n ∧ T}‖ + ‖X_⊥‖ + B^{ρ_n}`, integrable by
  target 6; its coordinates are local martingales dominated by an integrable random variable,
  hence martingales (Tau Ceti
  `MeasureTheory.StronglyAdapted.martingale_of_locally_martingale_of_dominated`, through the
  comparison of local martingale notions of GeneralTheoryOfProcesses §2.6), and target 8 makes it
  a martingale. So `X^T = X_⊥ + (X^T − X_⊥ − A) + A` is a semimartingale, and
  target 9 concludes.
- Target 11: stopped at the first time `ρ` at which `‖X − X_⊥‖` reaches `n`,
  `sup_{s ≤ t} ‖X_s − X_⊥‖` is at most `n + ‖X_{ρ ∧ t}‖ + ‖X_⊥‖`, integrable by target 6; a
  semimartingale with locally integrable supremum is special (§3.2).

*Needs:* §3.1, §3.2, §6.2; GeneralTheoryOfProcesses §1.1, §2.1, §2.4, §2.5, §2.6, §2.7, §3.4, §4.2,
§4.6; Mathlib `HilbertBasis`, `MeasureTheory.Measure.rnDeriv`, `MeasureTheory.Measure.ofMeasurable`;
Tau Ceti `TauCeti.Probability.Martingale.Local.Dominated`.

**Checks.**

- A martingale is a quasimartingale (GeneralTheoryOfProcesses §2.4), and `U = 0` satisfies
  target 1.
- For a real submartingale `X` and a time `T`, `U_t = E[X_T | 𝓕_t] − X_t` for `t ≤ T` and `U_t = 0`
  for `t > T` satisfies target 1: `U + a X^T` is a supermartingale for every `a ∈ [−1, 1]`.
- On `ℕ` every integrable adapted process is a quasimartingale: the value of a simple dual
  integrand on `]k, k+1]` is `𝓕_k`-measurable with norm at most `1`, so
  `E[(V ●L X)_n] ≤ ∑_{k < n} E‖X_{k+1} − X_k‖`. Target 2 then writes every integrable adapted real
  process on `ℕ`, stopped at `T`, as a difference of nonnegative supermartingales.

### 6.4 The Bichteler–Dellacherie theorem

The theorem of Bichteler, Dellacherie and Mokobodzki on an index of the conventions: an adapted
càdlàg real process is a semimartingale if and only if it is a good integrator, and a process with
values in a separable Hilbert space `H` is a semimartingale if and only if it is a good integrator
for the dual integrands. The proof follows Beiglböck and Siorpaes (Theorem 2.1 there) and does not
use discrete Doob–Meyer decompositions.

**Targets.**

1. *Bounded good integrators are locally quasimartingales* (`exists_isStoppingTime_isQuasimartingale`,
   Beiglböck–Siorpaes Theorem 2.1). On an index of the conventions, with `P` finite and `𝓕`
   right-continuous, let `Y` be adapted with values in a real Hilbert space, `‖Y‖ ≤ K`, with
   right-continuous paths, a good integrator for the dual integrands. For every time `T` and every
   `ε > 0` there is a stopping time `ρ` with `P(ρ ≤ T) ≤ 6ε` such that `t ↦ Y_{ρ ∧ t ∧ T}` is a
   quasimartingale.
2. *Localization* (`isSemimartingale_of_forall_exists_isStoppingTime`). Let `ι` be a conditionally
   complete linear order with `⊥` and a second-countable metrizable order topology, `P` finite,
   the usual conditions, `F` a real Banach space, and `X` adapted, càdlàg, with `X_⊥ = 0`. If for
   every time `T` and every `δ > 0` there is a stopping time `σ` with `P(σ ≤ T) ≤ δ` such that
   `X^σ` is a semimartingale, then `X` is a semimartingale.
3. *The Bichteler–Dellacherie theorem in a separable Hilbert space*
   (`IsGoodIntegrator.isSemimartingale_eval`, `IsGoodIntegrator.isSemimartingale_eval_of_bot_eq_zero`,
   `isSemimartingale_iff_isGoodIntegrator_eval`). On an index of the conventions, with `P` finite
   and the usual conditions, an adapted càdlàg process with values in a separable real Hilbert space
   `H` is a semimartingale if and only if it is a good integrator for the dual integrands.
4. *The real theorem* (`IsGoodIntegrator.isSemimartingale`, `isSemimartingale_iff_isGoodIntegrator`):
   an adapted càdlàg real process is a semimartingale if and only if it is a good integrator for
   the multiplication.
5. *Finite dimension* (`isSemimartingale_of_forall_continuousLinearMap`,
   `isSemimartingale_iff_forall_isGoodIntegrator`). For `F` a finite-dimensional real normed space,
   a process `X` whose images `φ ∘ X` under all `φ ∈ F*` are real semimartingales is a
   semimartingale; an adapted càdlàg `X` is a semimartingale if and only if `φ ∘ X` is a good
   integrator for every `φ ∈ F*`.

**Route.**

- Target 1: take the grids `D_n` of §6.2 target 5 and `C₀ ≥ 0` given by the good-integrator
  property at `T`. Lemma 4.1 (§6.2 target 10) on each `D_n` gives stopping times `ρ_n` with
  `P(ρ_n < ∞) ≤ ε` and mean variation along `D_n` before `ρ_n` at most `(C₀ + 2K) P(Ω)`; Lemma 4.2
  (§6.2 target 12) gives forward convex weights `μ_n` and `ρ`. For each `n`, the mean variation
  along `D_n` before `ρ` is at most `2 ∑_k μ_{n,k}` times the mean variation along `D_n` before
  `ρ_k`, and for `k ≥ n` refining from `D_n` to `D_k` (§6.2 target 9) bounds the latter by
  `(C₀ + 6K) P(Ω)`. Lemma 3.2 (§6.2 target 7) then bounds `E[(W ●L Y^{ρ ∧ t ∧ T})_T]` for the
  dual integrands `W` with endpoints in some `D_n`, uniformly, and the approximation from the right
  (§6.2 target 6) extends the bound to all simple dual integrands bounded by `1`.
- Target 2: by Borel–Cantelli, along `T_k` increasing to the top of `ι` and `δ_k = 2^{−k}`, almost
  surely `T_k < σ_k` eventually; the processes `X^{σ_k}` are glued as in the localization of
  semimartingales (§3.1, GeneralTheoryOfProcesses §2.5).
- Target 3: replace `X` by `X − X_⊥` (§6.1 target 1). Let `τ_n` be the first time at which `‖X‖`
  reaches `n` (a localizing sequence, GeneralTheoryOfProcesses §2.5) and `Y = X^{τ_n −}`, bounded by
  `n` and a good integrator (§6.2 target 4). Target 1 gives `ρ` with `Y^{ρ ∧ T'}` a quasimartingale,
  hence a semimartingale (§6.3 target 10), for some `T' ≥ T`. Since
  `X^{τ_n} = X^{τ_n −} + ΔX_{τ_n} 1_{[[τ_n, ∞[[}` (§3.3), `X` stopped at `τ_n ∧ ρ ∧ T'` is a
  semimartingale, with `P(τ_n ∧ ρ ≤ T)` as small as wanted; target 2 concludes. The converse is
  §6.1 target 5.
- Target 4 is the case `H = ℝ` of target 3: the dual integrands of `ℝ` are the real integrands
  through the isometry `ℝ →L[ℝ] ℝ ≅ ℝ` (§6.1 target 1).
- Target 5: `X = ∑_i φ_i(X) e_i` for a basis `(e_i)` and its dual basis `(φ_i)`; the image of a
  good integrator under a functional of norm at most `1` is a good integrator (§6.1 target 1).

*Needs:* §3.1, §3.3, §§6.1–6.3; GeneralTheoryOfProcesses §2.5; Mathlib `FiniteDimensional`,
`Module.Basis`.

**Checks.**

- Target 4 instantiates on `ℕ` and on `ℝ≥0`, and target 3 on `ℝ≥0`, with no further hypothesis. On
  `ℕ` both sides of target 4 hold for every adapted real process (§3.1 and the Check of §6.1).
- With the Check of §6.1, on a probability space, a deterministic càdlàg real function is a
  semimartingale for a filtration with the usual conditions if and only if it has finite variation
  on every `[⊥, t]`.

### 6.5 Smaller filtrations and absolutely continuous measures

Two consequences of the Bichteler–Dellacherie theorem whose direct proofs need more of the general
theory: the semimartingale property passes to smaller filtrations to which the process is adapted,
and to absolutely continuous finite measures.

**Targets.**

1. *Stricker's theorem* (`IsSemimartingale.of_le`; Stricker 1977; Protter, Theorem II.4;
   He–Wang–Yan, Chapter XII). On an index of the conventions, with `P` finite, let `𝓖 ≤ 𝓕` be
   filtrations satisfying the usual conditions and `X` a semimartingale for `𝓕` with values in a
   separable real Hilbert space. If `X` is adapted to `𝓖`, it is a semimartingale for `𝓖`.
2. *Change of measure* (`IsSemimartingale.of_absolutelyContinuous`; Protter, Theorem II.2). On an
   index of the conventions, for finite measures `Q ≪ P` such that `𝓕` satisfies the usual
   conditions for both, a semimartingale under `P` with values in a separable real Hilbert space is
   a semimartingale under `Q`; in particular under every equivalent finite measure.

**Route.** A semimartingale is a good integrator for the dual integrands (§6.1 target 5), hence for
`𝓖` (§6.1 target 2) or under `Q` (§6.1 target 3); it is adapted and càdlàg for `𝓖` (resp. under
`Q`), and §6.4 target 3 concludes.

Absolute continuity `Q ≪ P` suffices because boundedness in probability passes from `P` to `Q`.

*Needs:* §6.1, §6.4.

### 6.6 Control processes characterize semimartingales

A control process (§4.1) is the object from which the integral of §4.3 is built, and every
semimartingale has one (§4.2). Conversely, an adapted càdlàg process with a control process for the
dual integrands is a semimartingale (Métivier 23.11 and 23.14), so that the class of integrators of
the control-process construction cannot be enlarged. A control process for the real integrands
does not suffice in infinite dimension (Métivier 23.15 and exercise E.10).

**Targets.**

1. *Hilbert-valued processes with a control process* (`IsControlProcess.isSemimartingale_eval`,
   `isSemimartingale_iff_exists_isControlProcess_eval`, Métivier 23.14). On an index of the
   conventions, with `P` finite and the usual conditions, an adapted càdlàg process with values in
   a separable real Hilbert space `H` which has a control process for the dual integrands is a
   semimartingale; so an adapted càdlàg `H`-valued process is a semimartingale if and only if it
   has a control process for the dual integrands.
2. *Real processes* (`IsControlProcess.isSemimartingale`,
   `isSemimartingale_iff_exists_isControlProcess`, Métivier 23.11): an adapted càdlàg real process
   is a semimartingale if and only if it has a control process for the multiplication.
3. *Finite dimension* (`IsControlProcess.isSemimartingale_of_finiteDimensional`). For a
   finite-dimensional real normed space `F`, an adapted càdlàg `F`-valued process with a control
   process for the `F*`-valued integrands is a semimartingale.
4. *Orthogonal increments give a control for the real integrands*
   (`isControlProcess_lsmul_of_orthogonal`, `SimpleProcess.enorm_integral_sq_le_of_orthogonal`).
   Let `H` be a real inner product space, `X` an `H`-valued process whose increments on disjoint
   intervals are orthogonal along every path, and `A : ι → ℝ` deterministic, increasing,
   right-continuous and nonnegative with `‖X_b − X_a‖² = A_b − A_a` for `a ≤ b`. Then
   `‖(V ● X)_t‖² ≤ ∫_{]⊥, t]} V² dA` for real simple `V`, and `1 + A` is a control process of `X`
   for the real integrands. With it: a function `f` into a Banach space with
   `‖f(q) − f(p)‖² ≤ g(q) − g(p)` for `p ≤ q`, `g` increasing and right-continuous, is càdlàg
   (`isCadlag_of_norm_sub_sq_le`).
5. *A control for the real integrands does not suffice* (`exists_isControlProcess_lsmul_and_not_isSemimartingale`,
   Métivier 23.15 and exercise E.10). For every probability space with a filtration on `ℝ≥0`
   satisfying the usual conditions, the deterministic process
   `X_t = ∑_{n : 1/(n+1) ≤ t} (n+1)⁻¹ e_n` with values in `ℓ²` (`e_n` the canonical basis) is
   adapted, càdlàg, has a control process for the real integrands, and is not a semimartingale.

**Route.**

- Targets 1 to 3: a process with a control process is a good integrator (§6.1 target 4), and §6.4
  concludes; for target 3, the images under the functionals of norm at most `1` are real good
  integrators (§6.1 target 1) and §6.4 target 5 applies. The converses are §4.2.
- Target 5: the increments of `X` are orthogonal with `‖X_b − X_a‖² = A_b − A_a` for
  `A_t = ∑_{n : 1/(n+1) ≤ t} (n+1)⁻²`, so target 4 applies. The simple dual integrands
  `∑_{n < N} ⟪e_n, ·⟫ 1_{]1/(n+2), 1/(n+1)]}` are bounded by `1` and their integrals at time `1`
  are the harmonic sums `∑_{n < N} (n+1)⁻¹`, so `X` is not a good integrator for the dual
  integrands, hence not a semimartingale (§6.1 target 5).

*Needs:* §4.1, §4.2, §6.1, §6.4; GeneralTheoryOfProcesses §0.3; Mathlib `lp`, `lp.single`,
`innerSL`.

**Checks.**

- The process `X` of target 5 is a good integrator for the real integrands (§6.1 target 4) and not
  for the dual integrands: the two notions of §6.1 differ for `ℓ²`-valued processes.
- For the same `X` and every `φ ∈ (ℓ²)*`, `φ ∘ X` is deterministic with variation
  `∑_n (n+1)⁻¹ |φ(e_n)| ≤ ‖φ‖ (∑_n (n+1)⁻²)^{1/2}` on `ℝ≥0`, hence a real semimartingale: `X` is a
  weak semimartingale which is not a semimartingale, and §6.4 target 5 fails in infinite dimension.
- For `H = ℝ`, the control processes for the real integrands and for the dual integrands are the
  same, and targets 1 and 2 agree.

### 6.7 No extension beyond semimartingales

An extension of the elementary integral with the dominated convergence theorem (
`IsElementaryIntegralExtension`, §4.6) exists exactly for the semimartingales, as soon as its domain
contains the constant processes, for adapted càdlàg real processes with the multiplication (target
2) and for processes with values in a separable Hilbert space with the dual integrands (target 3):
for these pairings the integral cannot be extended to a larger class of integrators. For a
degenerate pairing such as `B = 0`, the zero map is an extension against every `X`. The integral of
§4.3 is such an extension for every semimartingale, unique on its domain (§4.6).

**Targets.**

1. *An extension makes `X` a good integrator* (`IsElementaryIntegralExtension.isGoodIntegrator`).
   Let `ι` be a conditionally complete linear order with `⊥` (no topology, no hypothesis on `P` or
   `𝓕`), `E, F, G` real normed spaces, `B : E →L[ℝ] F →L[ℝ] G`, and `I` an extension of the
   elementary integral against `X` on a set `S` of processes (§4.6). If `S` contains a process
   `Φ` with `‖Φ_t(ω)‖ ≥ ‖e‖` for every `e` in the unit ball of `E` and all `t, ω`, then `X` is a
   good integrator for `B`.
2. *Real processes* (`isSemimartingale_iff_exists_isElementaryIntegralExtension`). An adapted
   càdlàg real process `X` is a semimartingale if and only if the elementary integral against `X`
   (for the multiplication) has an extension `(I, S)` whose domain contains the constant process
   `1`.
3. *Separable Hilbert spaces* (`isSemimartingale_iff_exists_isElementaryIntegralExtension_eval`).
   An adapted càdlàg process with values in a separable real Hilbert space `H` is a semimartingale if
   and only if the elementary integral of the dual integrands against `X` has an extension whose
   domain contains the constant processes `φ`, `φ ∈ H*`.

**Route.** Target 1: otherwise there are `t`, `ε > 0` and simple `V_n` bounded by `1` with
`P(‖(V_n ●[B] X)_t‖ ≥ n + 1) > ε`. The simple processes `V_n/(n+1)` are dominated by `‖Φ‖` and
converge to `0`, so their integrals converge to `I(0 · Φ) = 0` uniformly on compacts in
probability, while their values at `t` have norm at least `1` with probability more than `ε`.
Targets 2 and 3: by target 1 and §6.4; conversely a semimartingale has a control process (§4.2),
and the integral on the processes integrable for it is an extension whose domain contains the
bounded predictable processes (§4.6).

*Needs:* §4.2, §4.6, §6.1, §6.4.

## Layer 7: Maximality of L(X)

The class `L(X)` of §5.3 consists of the predictable processes whose truncations have integrals
converging in the Émery topology to a semimartingale. This layer shows that it is the right class.
An integrand in `L(X)` stays in `L(X)`, with the same integral, for a smaller filtration to which
`X` is adapted and for which it is predictable (Jacod), and for an absolutely continuous measure.
The semimartingales are complete in the Émery topology, for real and finite-dimensional values and,
under a Cauchy condition on the dual integrands, for values in a separable Hilbert space; this
gives Mémin's criterion: `V ∈ L(X)` if and only if the integrals of the truncations form a Cauchy
sequence. The processes integrable with respect to a control process belong to `L(X)` when the
control process serves both the real and the dual integrands. For vector integrands, `L(X)` is
described through the normalization `(1 + ‖V‖)⁻¹ V` and through decompositions of `X`
(Cherny–Shiryaev), with Jacod's canonical decomposition of an integral against a special
semimartingale. The integral is the only extension of the integral of bounded predictable processes
with semimartingale values that is associative for bounded real multipliers, and `L(X)` is the
largest domain of such an extension (Chou–Meyer–Stricker, Jacod). Finally, for `X` real or with
values in a separable Hilbert space, the space of integrals `∫ V dX` of real integrands is closed in
the Émery topology (Mémin).

### 7.1 Changes of filtration and of measure

The integral is attached to the integrator and the filtration, not to the measure, up to null
sets; and passing to a smaller filtration to which `X` is adapted keeps every integrand which is
predictable for it.

**Targets.**

1. *Monotonicity in the filtration.* For `𝓖 ≤ 𝓕`, the predictable σ-algebra of `𝓖` is contained
   in that of `𝓕` (`Filtration.predictable_mono`), so a `𝓖`-predictable process is
   `𝓕`-predictable (`IsStronglyPredictable.mono_filtration`). A limit uniformly on compacts in
   probability of processes adapted to a complete filtration `𝓖`, with values in a separable normed
   space, is adapted to `𝓖` (`TendstoUcp.stronglyAdapted`).
2. *Locally bounded integrands and filtrations* (`IsSemimartingale.ae_stochIntegral_of_le_of_norm_le`,
   `IsSemimartingale.ae_stochIntegral_of_le`). On an index of the conventions, with `P` finite, let
   `𝓖 ≤ 𝓕` satisfy the usual conditions, `F, G` be real Hilbert spaces, and `X` a semimartingale for
   both. For a locally bounded `𝓖`-predictable `V`, the integrals of §4.3 for `𝓖` and for `𝓕` are
   indistinguishable.
3. *Émery convergence and filtrations* (`TendstoEmery.of_le`). For processes which are
   semimartingales for both `𝓖 ≤ 𝓕`, convergence in the Émery topology for `𝓕` implies convergence
   for `𝓖`.
4. *The integral does not depend on the filtration* (`IsSemimartIntegrable.of_le`, Jacod 1980,
   Théorème 7). In
   the setting of target 2, let `X` be a semimartingale for `𝓕` adapted to `𝓖`, with values in a
   separable Hilbert space `F`, `G` separable, and `V` a `𝓖`-predictable process in `L(X)` for `𝓕`.
   Then `V ∈ L(X)` for `𝓖`, and the integrals of `V` for `𝓖` and `𝓕` are indistinguishable.
5. *Changes of measure.* For finite measures `Q ≪ P`: convergence uniformly on compacts in
   probability under `P` implies it under `Q` (`TendstoUcp.of_absolutelyContinuous`); for `A` a
   control process of `X` under both `P` and `Q` and `V` integrable with respect to `A`, the
   integrals of §4.3 under `P` and `Q` agree `Q`-almost surely
   (`ae_stochIntegral_of_absolutelyContinuous`); for `X` a semimartingale under both and `V` locally
   bounded predictable, they agree `Q`-almost surely
   (`IsSemimartingale.ae_stochIntegral_of_absolutelyContinuous`); convergence in the Émery topology
   under `P` implies it under `Q`, for semimartingales under both
   (`TendstoEmery.of_absolutelyContinuous`).
6. *The integral does not depend on the measure* (`IsSemimartIntegrable.of_absolutelyContinuous`).
   On an index of the conventions, for finite `Q ≪ P` with `𝓕` satisfying the usual conditions for
   both, `X` a semimartingale under `P` with values in a separable Hilbert space `F`, `G` separable
   and `V ∈ L(X)` under `P`: `V ∈ L(X)` under `Q` and the two integrals are `Q`-indistinguishable.
   For equivalent finite measures, `L(X)` and the integral are the same under `P` and `Q`.

**Route.**

- Target 2: by the monotone class principle for bounded predictable processes (§4.3): a simple
  process for `𝓖` is a simple process for `𝓕` with the same elementary integral, and both integrals
  are additive and satisfy the dominated convergence theorem (§4.4, §4.5). Locally bounded `V`: by
  localization. No common control process is needed.
- Target 3: the Émery topology for `𝓖` is tested with the `𝓖`-predictable processes bounded by `1`,
  which are `𝓕`-predictable, with the same integrals by target 2.
- Target 4: `X` is a `𝓖`-semimartingale (§6.5). The integrals of the truncations of `V` agree for
  `𝓖` and `𝓕` (target 2) and converge in the Émery topology for `𝓕` to `∫ B(V, dX)`; this limit is
  `𝓖`-adapted (target 1), hence a `𝓖`-semimartingale by Stricker's theorem (§6.5), and target 3
  gives the convergence for `𝓖`.
- Target 5: by the monotone class principle for the processes integrable with respect to a control
  process (§4.3); for locally bounded `V`, with the control process `A_P + A_Q`. The Émery
  statement uses the uniform absolute continuity of §6.1 target 3, which makes the convergence in
  probability under `Q` uniform in the integrands.
- Target 6: as target 4, with §6.5 target 2 for the semimartingale property under `Q`.

The inclusion of target 4 is strict in general: by a counterexample of Jeulin reported in Jacod
1980, a `𝓖`-predictable process in `L(X)` for `𝓖` need not be in `L(X)` for `𝓕`.

*Needs:* §4.3, §4.4, §4.5, §5.1, §5.3, §5.4, §6.1, §6.5; Mathlib
`MeasureTheory.Filtration.predictable`, `MeasureTheory.IsStronglyPredictable`,
`MeasureTheory.Measure.AbsolutelyContinuous`.

### 7.2 Completeness of the Émery topology

A sequence of semimartingales which is Cauchy in the Émery topology (`CauchyEmery`, §5.1)
converges in the Émery topology to a semimartingale: for real and finite-dimensional values, and
for values in a separable Hilbert space under the Cauchy condition for the dual integrands. The
proof goes through the Bichteler–Dellacherie theorem: the limit uniformly on compacts in
probability is a good integrator. Mémin's criterion for `L(X)` follows.

**Targets.**

1. *Uniform limits of càdlàg functions.* A limit of càdlàg functions into a Banach space,
   uniformly on every `[⊥, T]`, is càdlàg: this is GeneralTheoryOfProcesses §0.2, used below.
2. *Completeness for the convergence uniformly on compacts in probability*
   (`exists_tendstoUcp_of_cauchy`). On an index of the conventions, with `𝓕` complete, a sequence
   of adapted càdlàg processes with values in a separable Banach space which is Cauchy uniformly on
   compacts in probability converges uniformly on compacts in probability to an adapted càdlàg
   process.
3. *Elementary integrals and ucp convergence* (`SimpleProcess.tendstoUcp_integral`,
   `SimpleProcess.exists_iSup_eNorm_integral_le`, `TendstoUcp.add`). For every simple `W` there is
   `c < ∞` with `sup_{t ≤ T} ‖(W ●[B] X)_t‖ ≤ c sup_{t ≤ T} ‖X_t‖` for all `X`; hence the elementary
   integral is continuous for the convergence uniformly on compacts in probability of the
   integrators. Sums of ucp limits are ucp limits.
4. *From ucp convergence to Émery convergence* (`CauchyEmery.tendsto_measure_iSup_sub_self`,
   `CauchyEmery.tendstoUcp_stochIntegral`, `CauchyEmery.tendstoEmery_of_tendstoUcp`). On an index of
   the conventions, with `P` finite and the usual conditions, and values in a real Hilbert space: a
   Cauchy sequence of semimartingales in the Émery topology is Cauchy uniformly on compacts in
   probability; if it converges uniformly on compacts in probability to a semimartingale `Z`, the
   integrals of every bounded predictable real `K` converge to `∫ K dZ` uniformly on compacts in
   probability, and the sequence converges to `Z` in the Émery topology.
5. *The limit is a good integrator* (`isGoodIntegrator_of_tendstoUcp`). Let `Y_n` be
   semimartingales with values in a real Hilbert space, converging uniformly on compacts in
   probability to `Z`, and `B : E →L[ℝ] G →L[ℝ] H` with `H` Hilbert. If the integrals
   `∫ B(K, d(Y_n − Y_m))` of the predictable `K` with `‖K‖ ≤ 1` tend to `0` uniformly on compacts
   in probability, uniformly in `K`, then `Z` is a good integrator for `B`.
6. *Completeness of the semimartingales* (`CauchyEmery.exists_tendstoEmery`,
   `CauchyEmery.isSemimartingale_of_tendstoUcp`,
   `CauchyEmery.exists_tendstoEmery_of_finiteDimensional`, `isSemimartingale_of_forall_inner`,
   `CauchyEmery.exists_tendstoEmery_of_dual`; Émery 1979, Lemme 7, Mémin 1980). In the setting of
   target 4: a Cauchy sequence of real semimartingales in the Émery topology converges in the Émery
   topology to a semimartingale; so does a Cauchy sequence with values in a finite-dimensional inner
   product space (a process whose coordinates in an orthonormal basis are semimartingales is one);
   and so does a Cauchy sequence with values in a separable Hilbert space `G` which is also Cauchy
   for the dual integrands: the integrals against `Y_n − Y_m` of the predictable `G*`-valued `K`
   with `‖K‖ ≤ 1`, paired by evaluation, tend to `0` uniformly on compacts in probability, uniformly
   in `K`.
7. *Mémin's criterion.* In the setting of target 4, with `Y_n` semimartingales indistinguishable
   from the integrals of the truncations `V 1_{‖V‖ ≤ n}` of a predictable `V`:
   - for a real semimartingale `X` and real `V`, `V` is integrable for a decomposition of `X` (§5.2)
     if and only if `(Y_n)` is Cauchy in the Émery topology
     (`IsSemimartingale.isDecompositionIntegrable_iff_cauchyEmery`, with the hard direction
     `IsSemimartingale.isDecompositionIntegrable_of_cauchyEmery`);
   - for `X` with values in a finite-dimensional inner product space and real `V`, `V ∈ L(X)` if
     and only if `(Y_n)` is Cauchy (`isSemimartIntegrable_iff_cauchyEmery_of_finiteDimensional`,
     and `IsSemimartingale.isDecompositionIntegrable_iff_cauchyEmery_of_finiteDimensional` for the
     decomposition class);
   - for `X` Hilbert-valued, vector `V` and `B` with values in a finite-dimensional inner product
     space `G`, `V ∈ L(X)` if and only if `(Y_n)` is Cauchy (`isSemimartIntegrable_iff_cauchyEmery`),
     without assuming `X` to be a semimartingale.

   The integrals of the truncations then converge to `∫ B(V, dX)` in the Émery topology (§5.3).

**Route.**

- Target 2: extract a subsequence which is almost surely uniformly Cauchy on compacts; its almost
  sure limit, set to `0` on the exceptional null set, is adapted for a complete filtration and
  càdlàg by target 1. The convergence of the whole sequence uses the continuity from below of the
  outer measure, valid for non-measurable sets. For finite `P` this is the selection of uniform
  limits of GeneralTheoryOfProcesses §0.4, whose limit has almost surely càdlàg paths; completeness
  of `𝓕` makes every path càdlàg.
- Target 4: for a fixed bounded predictable `K`, the convergence of `∫ K dY_n` holds for simple `K`
  (target 3), is stable under sums, and passes to bounded pointwise limits by dominated convergence
  (§4.5), the Cauchy property making the error uniform along the sequence; the monotone class
  principle for bounded predictable processes (§4.3) concludes. The Cauchy property again makes the
  convergence uniform in `K`.
- Target 5: the elementary integrals of `Z − Y_N` are ucp limits of those of `Y_m − Y_N` (target
  3), small in probability uniformly in the simple integrands bounded by `1`.
- Target 6: target 2 (with target 4's ucp Cauchy property) gives the ucp limit `Z`, adapted and
  càdlàg; target 5 with the multiplication (real case) or the evaluation on `G*` (Hilbert case)
  makes `Z` a good integrator, hence a semimartingale (§6.4); target 4 concludes. In finite
  dimension, apply the real case to the coordinates.
- Target 7: a Cauchy sequence converges to a semimartingale (target 6), so `V ∈ L(X)` by
  definition (§5.3); for real integrands, `L(X)` is the decomposition class (§5.5). Conversely
  converging sequences are Cauchy (§5.1).

In infinite dimension the completeness without the dual condition, and Mémin's criterion, fail. For
the trivial filtration, let `X` be the real deterministic process with jumps `1/n²` at times
`t_n ↑ 1`, `E = G = ℓ²`, `B(v, x) = x v`, and `V_{t_n} = n e_n`. The integrals of the truncations,
`∑_{k ≤ n} k⁻¹ e_k 1_{t ≥ t_k}`, form a Cauchy sequence in the Émery topology (uniformly in the real
`|K| ≤ 1`, their differences are bounded by `(∑_{k > m} k⁻²)^{1/2}`), but their limit has infinite
variation on `[0, 1]` and is deterministic, hence not a semimartingale. The same example with the
real integrand `V_{t_n} = n` and `X = ∑_n n⁻² e_n 1_{t ≥ t_n}` shows that the real-integrand
criterion fails for `ℓ²`-valued `X`.

*Needs:* §4.3, §4.5, §5.1, §5.2, §5.3, §5.5, §6.1, §6.4, §7.1; GeneralTheoryOfProcesses §0.2, §0.4,
§1.12; Mathlib `TendstoUniformlyOn`, `UniformCauchySeqOn`, `MeasureTheory.TendstoInMeasure`.

**Checks.**

- On `ℕ`, `Y_n → Y` in the Émery topology if and only if `Y_n(k) → Y(k)` in probability for every
  `k`: for `|K| ≤ 1`, `sup_{t ≤ T} ‖(∫ K d(Y_n − Y))_t‖ ≤ ∑_{s ≤ T} ‖Δ(Y_n − Y)_s‖`, and `K = 1`
  gives the converse. Completeness on `ℕ` is the completeness of convergence in probability.
- For a real `X` of finite variation and real `V` with `∫ |V| d|X| < ∞` on every `[⊥, t]`, the
  integrals of the truncations are Cauchy in the Émery topology, as target 7 predicts from §5.2.

### 7.3 Control-integrable processes and vector integrands

The processes integrable with respect to a control process (§4.3) belong to `L(X)`, with the same
integral; in infinite dimension this needs a control process both for the real and for the dual
integrands. For vector integrands and any bilinear map `B`, `L(X)` is described through the bounded
normalization `U = (1 + ‖V‖)⁻¹ V`: `V ∈ L(X)` if and only if the real process `1 + ‖V‖` is
integrable against the semimartingale `∫ B(U, dX)`.

**Targets.**

1. *Convergence of the truncations* (`IsSemimartingale.tendstoEmery_of_isControlIntegrable`). On
   an index of the conventions, with `P` finite and no condition on `𝓕`, let `X` be a
   semimartingale with values in a real Hilbert space `F`, `A` a control process of `X` for the
   real integrands and `V` a real process integrable with respect to `A` (§4.3). If `Y_n` and `Z`
   are semimartingales indistinguishable from the integrals of `V 1_{|V| ≤ n}` and of `V` (§4.3),
   then `Y_n → Z` in the Émery topology.
2. *The integral is a semimartingale with a dual control*
   (`IsSemimartingale.exists_isSemimartingale_stochIntegral_of_isControlIntegrable`). If moreover
   `𝓕` satisfies the usual conditions, `F` is separable and `A` is also a control process for the
   dual integrands, the integral of `V` (§4.3) is indistinguishable from a semimartingale.
3. *Control-integrable processes belong to `L(X)`* (`IsSemimartingale.isSemimartIntegrable_of_isControlIntegrable`,
   `IsSemimartingale.ae_semimartIntegral_add_of_isControlIntegrable`). In the setting of target 2,
   `V ∈ L(X)` and `∫ V dX` (§5.3) is indistinguishable from the integral of §4.3. For real `V₁, V₂`
   integrable with respect to control processes `A₁, A₂` of `X`, each a control process for the real
   and the dual integrands, `V₁ + V₂ ∈ L(X)` and `∫ (V₁ + V₂) dX = ∫ V₁ dX + ∫ V₂ dX`.
4. *Real and finite-dimensional integrators.* For a real semimartingale `X`, the integrals of the
   truncations of a process integrable with respect to a control process are Cauchy in the Émery
   topology (`IsSemimartingale.cauchyEmery_of_isControlIntegrable`). For `X` with values in a
   finite-dimensional inner product space, a real process integrable with respect to some control
   process of `X` for the real integrands is integrable for a decomposition of `X`
   (`IsSemimartingale.isDecompositionIntegrable_of_isControlIntegrable`,
   `IsSemimartingale.isDecompositionIntegrable_of_isStochIntegrable`), belongs to `L(X)` with the
   same integral (`IsSemimartingale.isSemimartIntegrable_of_isStochIntegrable`), and sums of such
   processes, for possibly different control processes, are in `L(X)` with additive integrals
   (`IsSemimartingale.ae_semimartIntegral_add_of_isStochIntegrable`).
5. *Normalization of vector integrands.* On an index of the conventions, with `P` finite and the
   usual conditions, let `F, G` be real Hilbert spaces, `E` a real normed space,
   `B : E →L[ℝ] F →L[ℝ] G`, `X` a semimartingale and `V` predictable. Then `1 + ‖V‖` and
   `U = (1 + ‖V‖)⁻¹ V` are predictable (`IsStronglyPredictable.one_add_norm`,
   `IsStronglyPredictable.normalize`), `‖U‖ ≤ 1` and `U ∈ L(X)`
   (`IsSemimartingale.isSemimartIntegrable_normalize`). With `Z = ∫ B(U, dX)`:
   - `V ∈ L(X)` if and only if `1 + ‖V‖` is integrable for a decomposition of `Z` (§5.2)
     (`IsSemimartingale.isSemimartIntegrable_iff_isDecompositionIntegrable_normalize`);
   - for `V ∈ L(X)`, `1 + ‖V‖ ∈ L(Z)` (`IsSemimartIntegrable.isSemimartIntegrable_one_add_norm`)
     and `∫ B(V, dX) = ∫ (1 + ‖V‖) dZ` up to indistinguishability
     (`IsSemimartIntegrable.ae_semimartIntegral_eq_normalize`).

**Route.**

- Target 1 is the dominated convergence theorem in the Émery topology for control processes
  (§5.1), with the domination `|V|`.
- Target 2: `A` gives a control process of `∫ V dX` for the dual integrands, through
  `φ ↦ ∫ φ d(∫ V dX) = ∫ V φ dX` (control-level associativity, §4.4); an adapted càdlàg process
  with a control process for the dual integrands is a semimartingale (§6.6 target 1).
- Target 3: targets 1 and 2 and the definition of `L(X)` (§5.3); sums by linearity of `L(X)`
  (§5.4).
- Target 4: for real `X` the two kinds of control processes coincide. In finite dimension, `A` is a
  control process of each coordinate `⟪b_i, X⟫` for an orthonormal basis, Mémin's criterion (§7.2)
  applies to the coordinates, and the coordinates characterize the decomposition class (§5.5).
- Target 5: since `(1 + ‖V‖) U = V`, the associativity of the integral for bilinear maps (§5.4)
  gives `V ∈ L(X)` if and only if `1 + ‖V‖ ∈ L(Z)`, with `∫ B(V, dX) = ∫ (1 + ‖V‖) dZ`; for real
  integrands `L(Z)` is the decomposition class (§5.5).

Neither control process of target 3 can be dropped in infinite dimension. Without the control for
the dual integrands: on a one-point space, let `t_k ↑ 1` as in §7.2 and
`X_t = ∑_k a_k 1_{t ≥ t_k} e_k` in `ℓ²` with
`∑_k |a_k| < ∞`, and `V_{t_k} = c_k` with `∑_k c_k² a_k² < ∞ = ∑_k |c_k a_k|`; the increments of `X`
are orthogonal, so `V` is integrable with respect to the control process of §6.6 target 4 for the
real integrands, but `∫ V dX = ∑_k c_k a_k e_k 1_{t ≥ t_k}` is deterministic with infinite
variation, not a semimartingale. Without the control for the real integrands: for independent
Brownian motions `W^k` and `X = ∑_k ∫ σ_k dW^k e_k`, where at each time `t`, `σ_k(t)² = f(t)/N(t)`
for `N(t)` indices `k` and `0` otherwise, `1 + 4∫ f/N dt` is a control process of `X` for the
dual integrands (Doob's inequality and §4.2 target 2), while `V ∈ L(X)` requires `∫ V² f dt < ∞`.

*Needs:* §4.3, §4.4, §5.1, §5.2, §5.3, §5.4, §5.5, §6.6, §7.2.

**Checks.**

- For a bounded predictable `V` (`‖V‖ ≤ c`), target 5 reduces to the associativity of §5.4:
  `1 + ‖V‖` is bounded, so it lies in `L(Z)` for every `Z`.
- For `F = ℝ` the control processes for the real and the dual integrands are the same, and target 3
  holds with a single control process.

### 7.4 Decompositions of the integrator

For a decomposition `X = X_⊥ + N + A` of a semimartingale (local martingale `N`, adapted `A` of
finite variation), a process integrable against both parts is integrable against `X`. Conditions on
the parts which depend on `B`, unlike those of the decomposition class of §5.2, describe `L(X)`
exactly (Cherny–Shiryaev): `V ∈ L(X)` if and only if some decomposition satisfies them. For a
special semimartingale, the integral is special exactly when it splits along the canonical
decomposition (Jacod).

**Targets.**

1. *Parts of a decomposition* (`IsSemimartingaleDecomposition.isSemimartingale_localMartingale`).
   The local martingale part of a decomposition of a semimartingale is adapted and càdlàg, hence a
   semimartingale.
2. *Integral along a decomposition* (`IsSemimartingaleDecomposition.isSemimartIntegrable_of_isSemimartIntegrable`).
   On an index of the conventions, with `P` finite and the usual conditions, `F, G` real Hilbert
   spaces: for a decomposition `X = X_⊥ + N + A` and `V ∈ L(N) ∩ L(A)`, `V ∈ L(X)` and
   `∫ B(V, dX) = ∫ B(V, dN) + ∫ B(V, dA)`.
3. *Bilinear criteria.*
   - (`HasFiniteVariation.isSemimartIntegrable_of_iSup_eVariationOn_ne_top`) For `A` adapted with
     finite variation and `V` predictable, if almost surely the variations on `[⊥, t]` of the
     pathwise integrals `∫ B(V 1_{‖V‖ ≤ n}, dA)` (GeneralTheoryOfProcesses §4.3) are bounded in `n`
     for every `t`, then `V ∈ L(A)` and `∫ B(V, dA)` is indistinguishable from a process of finite
     variation.
   - (`IsLocallySquareIntegrable.isLocallySquareIntegrable_semimartIntegral`) The integral on
     `L(X)` of a bounded predictable process against an adapted càdlàg locally square-integrable
     martingale is a locally square-integrable martingale (§4.7 for the integral of §4.3, and the
     agreement of §5.3).
   - (`IsLocallySquareIntegrable.isSemimartIntegrable_of_iSup_predQuadVariation_ne_top`) For `N`
     adapted, càdlàg and locally square-integrable, if almost surely the predictable quadratic
     variations `⟨∫ B(V 1_{‖V‖ ≤ n}, dN)⟩_t` (§2.2) are bounded in `n` for every `t`, then
     `V ∈ L(N)` and `∫ B(V, dN)` is a locally square-integrable martingale. No separate condition
     on the jumps is needed.
   - (`IsSemimartingaleDecomposition.isSemimartIntegrable_of_iSup_ne_top`) Both together for a
     decomposition with `N` locally square-integrable: `V ∈ L(X)`, the integral splits as in
     target 2, `∫ B(V, dN)` is locally square-integrable and `∫ B(V, dA)` has finite variation.
4. *Every integrand satisfies the criteria for some decomposition*
   (`IsSemimartIntegrable.exists_isSemimartingaleDecomposition_iSup_ne_top`,
   `IsSemimartingale.isSemimartIntegrable_iff_exists_isSemimartingaleDecomposition`; Cherny–Shiryaev,
   Jacod). `V ∈ L(X)` if and only if `V` is predictable and there is a decomposition
   `X = X_⊥ + N + A` with `N` locally square-integrable satisfying, almost surely, both bounds of
   target 3. The decomposition depends on `V`.
5. *Truncations and canonical decompositions*
   (`IsSemimartIntegrable.ae_eq_truncation_of_isSemimartingaleDecomposition`). For decompositions
   `X = X_⊥ + M + C` and `∫ B(V, dX) = M' + C'` with `C, C'` predictable and `V ∈ L(X)`,
   `∫ B(V 1_{‖V‖ ≤ n}, dC) = ∫ 1_{‖V‖ ≤ n} dC'` and `∫ B(V 1_{‖V‖ ≤ n}, dM) = ∫ 1_{‖V‖ ≤ n} dM'` up to
   indistinguishability, for every `n`.
6. *Jacod's canonical decomposition of an integral* (Jacod 1980, Proposition 2;
   `IsSemimartIntegrable.isSpecialSemimartingale_semimartIntegral_iff`).
   For a special semimartingale `X` with canonical decomposition `X = X_⊥ + M + C` (`C`
   predictable) and `V ∈ L(X)`, `∫ B(V, dX)` is a special semimartingale if and only if
   `V ∈ L(M) ∩ L(C)`, `∫ B(V, dM)` is a local martingale and `∫ B(V, dC)` is indistinguishable from
   a predictable process of finite variation vanishing at `⊥`. Then
   `∫ B(V, dX) = ∫ B(V, dM) + ∫ B(V, dC)` is its canonical decomposition.

**Route.**

- Target 2: the truncated integrals split, and both parts converge in the Émery topology (§5.4).
- Target 3, finite variation part: through the normalization `U = (1 + ‖V‖)⁻¹ V` of §7.3, the
  variation of `∫ B(V 1_{‖V‖ ≤ n}, dA) = ∫ (1 + ‖V‖) 1_{‖V‖ ≤ n} d(∫ B(U, dA))` is computed by
  Mathlib's `MeasureTheory.VectorMeasure.variation_withDensity`, and monotone convergence makes
  `1 + ‖V‖` integrable against the variation of `∫ B(U, dA)`. Martingale part: `1 + ‖V‖` is square
  integrable against `⟨∫ B(U, dN)⟩`, and the integrability of §5.4 for locally square-integrable
  martingales applies to `∫ B(U, dN)`; the jumps are controlled by the weighted Bessel inequality
  (§5.2).
- Target 4: the jumps with `‖ΔX‖ > 1` or `‖B(V, ΔX)‖ > 1`, finitely many on compacts, are removed by
  an adapted process `J` of finite variation (§5.5). Then `X − J` and `∫ B(V, d(X − J))` have
  bounded jumps, hence canonical decompositions with locally square-integrable martingale parts
  (§5.5); take `A = C + J` with `X − J = (X − J)_⊥ + N + C` canonical. By target 5, the truncated
  integrals against `N` and `C` are those of `1_{‖V‖ ≤ n}` against the parts `M' + C'` of the
  canonical decomposition of `∫ B(V, d(X − J))`, bounded by `⟨M'⟩` and the variation of `C'`.
- Target 5: both sides are canonical decompositions of `∫ B(V 1_{‖V‖ ≤ n}, dX)`, the right one by
  associativity (§5.4), and the uniqueness of §3.2, for sums equal up to indistinguishability,
  identifies them.
- Target 6: by target 5 and dominated convergence for `M'` and `C'`, the truncated integrals
  against `M` and `C` converge in the Émery topology to `M'` and `C'`, so `V ∈ L(M) ∩ L(C)`; the
  converse is target 2 with the local martingale property.

The conditions of targets 3 and 4 depend on `B`: for `X = (W, −W)` with `W` a Brownian motion,
`B` the inner product of `ℝ²` and `V = c (1, 1)`, `B(V, dX) = 0` whatever the predictable real `c`.

*Needs:* §2.1, §2.2, §3.2, §4.7, §5.2, §5.3, §5.4, §5.5, §5.6, §7.3; GeneralTheoryOfProcesses §4.2,
§4.3, §4.6, §4.7; Mathlib `MeasureTheory.VectorMeasure.variation_withDensity`, `eVariationOn`.

**Checks.**

- For a local martingale `X = M` (`C = 0`), target 6 says that `∫ B(V, dM)` is a special
  semimartingale if and only if it is a local martingale.
- For `X = A` real of finite variation, real `V` and `B` the multiplication, the variation on
  `[⊥, t]` of `∫ V 1_{|V| ≤ n} dA` increases to `∫_{]⊥, t]} |V| d|A|`, so target 3 gives
  `V ∈ L(A)` whenever `∫ |V| d|A| < ∞` on every `[⊥, t]`.

### 7.5 Characterization of the integral and maximality of L(X)

The integral on `L(X)` is characterized, for vector integrands and any bilinear map, by three
properties: it extends the integral of bounded predictable processes, its values are
semimartingales, and it is associative for bounded real multipliers. Every map with these
properties has its domain in `L(X)` and agrees with the integral there, so `L(X)` is the largest
class of predictable processes to which the integral of bounded processes extends with them
(Chou–Meyer–Stricker, Jacod). For real integrands the integral on `L(X)` is moreover an extension of
the elementary integral with the dominated convergence theorem (§4.6), which fails for vector
integrands because `L(X)` is not stable under domination by the norm.

**Definitions.**

- *Associative extension of the integral* (`IsSemimartIntegralExtension B X 𝓕 P I S`). For a map
  `I` from processes `ι → Ω → E` to processes `ι → Ω → G` and a set `S` of processes:
  (i) every `V ∈ S` is predictable, and `S` contains every bounded predictable process, on which
  `I V` is indistinguishable from the integral of §4.3; (ii) `I V` is a semimartingale for every
  `V ∈ S`; (iii) for `V ∈ S` and a predictable real `K` with `|K| ≤ 1`, `K V ∈ S` and
  `I(K V) = ∫ K d(I V)` (§5.3) up to indistinguishability.

**Targets.**

1. *Maximality and uniqueness* (`IsSemimartIntegralExtension.isSemimartIntegrable`). On an index of
   the conventions, with `P` finite and the usual conditions, `F, G` real Hilbert spaces, `E` a real
   normed space: if `(I, S)` is an associative extension of the integral against `X`, then
   `S ⊆ L(X)` and `I V = ∫ B(V, dX)` up to indistinguishability for every `V ∈ S`.
2. *The integral is one* (`IsSemimartingale.isSemimartIntegralExtension_semimartIntegral`). For a
   semimartingale `X`, the integral on `L(X)` is an associative extension of the integral.
3. *`L(X)` is the largest domain*
   (`IsSemimartingale.isSemimartIntegrable_iff_exists_isSemimartIntegralExtension`). For a
   semimartingale `X`, `V ∈ L(X)` if and only if `V` lies in the domain of some associative
   extension of the integral.
4. *Real integrands* (`IsSemimartingale.isElementaryIntegralExtension_semimartIntegral`). For a
   semimartingale `X` and real integrands, the integral on `L(X)` is an extension of the elementary
   integral with the dominated convergence theorem (§4.6); hence every such extension whose domain
   contains `L(X)` agrees with it there (§4.6, §5.3). With it: an extension of the elementary
   integral remains one when each `I V` is replaced by an indistinguishable process
   (`IsElementaryIntegralExtension.congr_ae`).

**Route.**

- Target 1: for `V ∈ S` and `Z = I V`, the integrals `I(1_{‖V‖ ≤ n} V)` of the truncations are, by
  (iii), the integrals `∫ 1_{‖V‖ ≤ n} dZ`, which converge to `∫ 1 dZ = I V` in the Émery topology by
  dominated convergence for the semimartingale `Z` (§5.4). By (i) they are also the integrals of the
  bounded truncations against `X`, so `V ∈ L(X)` by definition (§5.3), with integral `I V`.
- Target 2: (i) is the agreement on locally bounded processes (§5.3), (ii) holds by definition of
  `L(X)`, (iii) is the associativity for bounded real multipliers (§5.3).
- Target 4: a real process dominated by `|Φ|` is `K Φ` with `|K| ≤ 1`, so `L(X)` is stable under
  domination; the dominated convergence theorem in the Émery topology (§5.4) gives the
  convergence uniformly on compacts in probability.

*Needs:* §4.3, §4.6, §5.3, §5.4.

**Checks.**

- The domain of an associative extension need not be stable under domination by the norm: for
  `X = (W, −W)` in `ℝ²` with `W` a Brownian motion on `ℝ≥0`, `B` the inner product and
  `c_t = t^{−1/2}`, `V = c (1, 1) ∈ L(X)` with `∫ B(V, dX) = 0`, while `(√2 c, 0)` has the same
  norm and is not in `L(X)`, since `∫_0^1 c_t² dt = ∞`.

### 7.6 Closedness of the space of integrals

Mémin's closedness theorem: for a semimartingale `X`, real or with values in a separable Hilbert
space, the space of the integrals `∫ V dX` of real `V ∈ L(X)` is closed in the Émery topology. If
`∫ V_n dX → Y` in the Émery topology for a semimartingale `Y`, then `Y − Y_⊥ = ∫ W dX` for some
`W ∈ L(X)`. It does not follow from completeness (§7.2), which only makes the limit a
semimartingale. The proof follows Mémin's proof of the maximality of `L(X)`, applied to the
differences `V_n − V_m` of a sequence instead of the truncations of a single integrand.

**Targets.**

1. *Measure-theoretic tools.* Extraction of a fast subsequence: if for every `j` the random
   variables `Q_{j,n,m} ≥ 0` tend to `0` in probability as `n, m → ∞`, then for positive `e_j` with
   `∑ e_j < ∞` there is a strictly increasing `φ` with `Q_{j, φ(j+1), φ(j)} < e_j` for all large `j`,
   almost surely (`exists_strictMono_ae_eventually_lt`, Borel–Cantelli). If `∑_j ∫ d_j dμ < ∞`, or
   `∑_j 2^j ∫ d_j² dμ < ∞`, then `∑_j d_j < ∞` almost everywhere
   (`ae_tsum_ne_top_of_tsum_lintegral_ne_top`, `ae_tsum_ne_top_of_tsum_lintegral_sq_ne_top`).
   Almost sure convergence of a double sequence implies convergence in probability
   (`tendsto_measure_le_of_ae_tendsto_zero`). The set where a series of predictable processes
   diverges is predictable (`measurableSet_predictable_tsum_eNorm_eq_top`).
2. *Large jumps with controlled variation* (`exists_jump_eq_ite_mem_and_setLIntegral_le`). For an
   adapted càdlàg `X` with values in a Banach space and a progressive set `J₀` whose sections have
   finitely many points before each time, there is an adapted càdlàg `J` of finite variation,
   `J_⊥ = 0`, with `ΔJ = 1_{J₀} ΔX` and `∫_{]⊥, t]} f d|J| ≤ ∑_{s ∈ J₀(ω), s ≤ t} f(s) ‖ΔX_s‖` for
   every nonnegative `f`.
3. *Null integrands.* For `M` locally square-integrable and `H` bounded predictable with
   `∫_{]⊥, t]} ‖H‖² d(⟨M⟩ + ∑ ‖ΔM‖²) = 0` for every `t` along almost every path, `∫ B(H, dM) = 0`
   (`IsLocallySquareIntegrable.ae_stochIntegral_eq_zero`). For a real `X` and a decomposition
   `X − J = (X − J)_⊥ + M + A` (`J` adapted of finite variation, `M` locally square-integrable), a
   bounded predictable `H` null for `d(⟨M⟩ + ∑ |ΔM|²)`, `d|A|` and `d|J|` has `∫ H dX = 0`
   (`IsSemimartingale.ae_stochIntegral_eq_zero`). For a countable family of functionals `L_k`
   separating the points of `F`, a bounded predictable real `H` with `∫ H d(L_k ∘ X) = 0` for every
   `k` has `∫ H dX = 0` (`IsSemimartingale.ae_stochIntegral_eq_zero_of_forall_continuousLinearMap`).
4. *Diagonal extraction* (`TendstoEmery.exists_tendstoEmery_diagonal`). If `Y_{n,m} → Z_n` as
   `m → ∞` and `Z_n → Z'` in the Émery topology, all semimartingales, then `Y_{n, m(n)} → Z'` for
   some `m : ℕ → ℕ`.
5. *Mémin's estimates* (`exists_measure_le_setLIntegral_variationProcess`,
   `measure_le_setLIntegral_sq_of_jump_le`). For a real semimartingale `X`, a decomposition
   `X − J = (X − J)_⊥ + M + A` with `A` predictable and `M` locally square-integrable, a bounded
   predictable `V'` with `|V' Δ(X − J)| ≤ κ`, and `Z = ∫ V' dX`: `P(∫_{]⊥, T]} |V'| d|A| ≥ b)` is
   bounded by `p + (a P(Ω) + κ p)/b`, where `p` is the probability that
   `sup_{t ≤ T} |∫ K dZ| + ∫_{]⊥, T]} |V'| d|J|` reaches `a`, for some predictable `|K| ≤ 1`; and,
   when also `|V' ΔA| ≤ κ`, a bound of the same form for `∫_{]⊥, T]} |V'|² d(⟨M⟩ + ∑ |ΔM|²)`.
6. *Sequences of bounded integrands.* Let `V_n` be bounded predictable real processes whose
   integrals `Z_n` against a real semimartingale `X` are almost surely uniformly Cauchy on compacts.
   - (`IsSemimartingale.exists_jump_le_one_of_uniformCauchySeqOn`,
     `IsSemimartingale.exists_decomposition_of_uniformCauchySeqOn`) There is `J` as in target 2,
     whose variation measure on every `]⊥, t]` is carried by finitely many jump times of `X`, such
     that almost surely `|Δ(X − J)| ≤ 1` and `|V_n Δ(X − J)| ≤ 1` for all `n`; the canonical
     decomposition `X − J = (X − J)_⊥ + M + A` has `M` locally square-integrable and
     `|V_n ΔA| ≤ 1`.
   - (`tendsto_measure_setLIntegral_variationProcess_sub_of_le_sum`,
     `tendsto_measure_setLIntegral_variationProcess_sub`, `tendsto_measure_setLIntegral_sq_sub`) If
     moreover `(Z_n)` is Cauchy in the Émery topology, then `∫_{]⊥, T]} |V_n − V_m| d|J|`,
     `∫_{]⊥, T]} |V_n − V_m| d|A|` and `∫_{]⊥, T]} |V_n − V_m|² d(⟨M⟩ + ∑ |ΔM|²)` tend to `0` in
     probability as `n, m → ∞`.
   - (`IsSemimartingale.exists_gauge_of_uniformCauchySeqOn`,
     `IsSemimartingale.ae_stochIntegral_eq_zero_of_eventually_lt`) There are random variables
     `Q_{j,n,m} ≥ 0` tending to `0` in probability as `n, m → ∞` for each `j`, such that along
     every `φ` with `Q_{j, φ(j+1), φ(j)} < 8^{−j}` for all large `j` almost surely, every bounded
     predictable `H` vanishing where `∑_j |V_{φ(j+1)} − V_{φ(j)}| < ∞` has `∫ H dX = 0`.
7. *Limits along pointwise convergent integrands* (`IsSemimartingale.isSemimartIntegrable_of_tendsto_of_tendstoEmery`,
   `IsSemimartingale.exists_isSemimartIntegrable_of_tendstoEmery_of_tsum`). Let `X` be a
   semimartingale with values in a real Hilbert space and `V_n` bounded predictable real processes
   converging pointwise to `W`, with `|V_n| ≤ Γ` for a finite predictable `Γ`, which need not be
   integrable. If the integrals `∫ V_n dX` converge in the Émery topology to a semimartingale `Y`,
   then `W ∈ L(X)` and `∫ W dX = Y − Y_⊥`. The same conclusion, for some `W`, holds when the
   integrals of `1_N V_n` vanish, `N` being the predictable set where `∑ |V_{n+1} − V_n|` diverges.
8. *Mémin's closedness theorem* (`IsSemimartingale.exists_isSemimartIntegrable_of_tendstoEmery`,
   `IsSemimartingale.exists_isSemimartIntegrable_of_tendstoEmery_hilbert`; Mémin 1980). On an index
   of the conventions, with `P` finite and the usual conditions, let `X` be a semimartingale, real
   or with values in a separable real Hilbert space, and `V_n ∈ L(X)` real. If `∫ V_n dX` converges
   in the Émery topology to a semimartingale `Y`, there is a real `W ∈ L(X)` with
   `∫ W dX = Y − Y_⊥` up to indistinguishability. The same holds for bounded integrands, with any
   semimartingale versions of their integrals of §4.3
   (`IsSemimartingale.exists_isSemimartIntegrable_of_tendstoEmery_of_abs_le`,
   `IsSemimartingale.exists_isSemimartIntegrable_of_tendstoEmery_of_uniformCauchySeqOn` and their
   `_hilbert` versions).

**Route.** First for a real `X`.

- *Step 1.* The integrals of suitable truncations of the `V_n` also converge to `Y` (target 4), so the
   `V_n` can be taken bounded, and a subsequence of their integrals is almost surely uniformly
   Cauchy on compacts (§5.1).
- *Step 2.* The jumps `V_n ΔX` larger than `1` are then finitely many on compacts, uniformly in `n`, and are
   removed by the process `J` of target 6, built from target 2 and the jump exhaustion of
   GeneralTheoryOfProcesses §4.9; the canonical decomposition of `X − J` follows (§5.5).
- *Step 3.* With a predictable sign `K₀` of `dA` (`∫ K₀ dA = |A|`, GeneralTheoryOfProcesses §4.7), the
   domination bounds of Lenglart type of §4.5 give target 5, applied to `V_n − V_m` with jump bound
   `2`. The error term must be `(a P(Ω) + κ p)/b`, not `(a + κ) P(Ω)/b`, which would not tend to `0`.
   These quantities, with `sup_{t ≤ T} |Z_n − Z_m|`, form the gauge `Q` of target 6.
- *Step 4.* Along a fast subsequence for the gauge (target 1), the series `∑_j |V_{φ(j+1)} − V_{φ(j)}|`
   converges outside a predictable set `N` null for `d|A|`, `d(⟨M⟩ + ∑ |ΔM|²)` and `d|J|` (the jumps
   `(V_{φ(j+1)} − V_{φ(j)}) ΔX` of `Z_{φ(j+1)} − Z_{φ(j)}` are at most `2 · 8^{−j}`), so `1_N V_{φ(j)}`
   has a vanishing integral (target 3). The processes `1_{Nᶜ} V_{φ(j)}` converge pointwise to some
   `W` and are dominated by the finite predictable process `1_{Nᶜ}(|V_{φ(0)}| + ∑_j |V_{φ(j+1)} − V_{φ(j)}|)`.
- *Step 5* (target 7). For `U = (1 + Γ)⁻¹`, the processes `U V_n` converge to `U W` and are bounded by `1`,
   so `∫ U W dX = lim ∫ U V_n dX = lim ∫ U d(∫ V_n dX) = ∫ U dY` (§5.4). Since `(1 + Γ) U = 1`,
   associativity gives `W ∈ L(X)` and `∫ W dX = ∫ 1 dY = Y − Y_⊥`.

Only step 3 is specific to real integrators: the sign of `dA` is a real integrand, while for a
vector-valued `A` the Émery topology, which tests the integrals against real integrands only,
controls the semivariation of `A` and not its variation. For `X` with values in a separable Hilbert
space, steps 2 to 4 are applied to the coordinates `⟪e_k, X⟫` along a dense sequence `(e_k)`, with
the same integrands. Their gauges `Q^k` are combined into `∑_{k ≤ j} Q^k_j`, which still tends to `0`
in probability, and a fast subsequence for this sum is eventually fast for every `Q^k`; the set `N`
is negligible for every coordinate, hence for `X` (target 3), and steps 1 and 5 hold verbatim.

*Needs:* §2.1, §2.2, §4.2, §4.3, §4.5, §5.1, §5.3, §5.4, §5.5; GeneralTheoryOfProcesses §1.7, §4.2,
§4.7, §4.9; Mathlib `UniformCauchySeqOn`.

## Layer 8: Brackets

This layer builds the brackets of Hilbert-valued semimartingales on a general time index. The
quadratic variation `[X]` and the covariation `[X, Y]` are defined by integration by parts and
identified as limits of sums along deterministic partitions. The continuous martingale part `Xᶜ`
is defined through any decomposition of `X`, and `[X] = ⟨Xᶜ⟩ + Σ‖ΔX‖²`. The tensor quadratic
variation `[[X]]` pairs with every continuous bilinear form on the value space, which is what the
second-order term of Itô's formula needs in infinite dimension. The layer ends with the brackets
and the continuous parts of stochastic integrals.

Standing assumptions of the layer: `ι` is an index of the conventions, `P` is finite, `𝓕`
satisfies the usual conditions, `X` and `Y` are semimartingales (§3.1) with values in real Hilbert
spaces `F`, `F'` (complete, no separability), integrands take values in real normed spaces `E`,
`E'`, and the bilinear maps `B : E →L[ℝ] F →L[ℝ] G`, `B' : E' →L[ℝ] F' →L[ℝ] G` take values in a
real Hilbert space `G`. Purely pathwise statements need less and say so.

Partitions. For `n ∈ ℕ` and `t ∈ ι`, `πₙ(t)` is the finite set
`partitionIic n t = {⊥, t} ∪ (Dₙ ∩ [⊥, t])` of §2.6, where `Dₙ` is the set of the first `n` points
of an enumeration of the countable dense set of GeneralTheoryOfProcesses §0.1. The sets `πₙ(t)`
increase with `n` and are deterministic. For a finite set `D` containing `⊥` and `d ∈ D`, `d⁻` is
the largest point of `D` strictly below `d`, and `⊥⁻ = ⊥` (`leftStep D d`, GeneralTheoryOfProcesses
§1.2); the cells `(d⁻, d]`, `d ∈ πₙ(t)`, partition `(⊥, t]`. On ℕ the dense set is ℕ itself, so
`πₙ(t) = {0, 1, …, t}` for `n` large.

Integrals. `∫ B(V, dX)` is the integral of §5.3 (`semimartIntegral`). The brackets are defined
with the control-process integral `stochIntegral` of §4.3 of the left-limit process `X₋`; for the
locally bounded predictable integrands of this layer the two integrals are indistinguishable
(§5.3), so for them `∫` denotes either; for unbounded integrands in `L(X)` it is the integral of
§5.3.

### 8.1 Pathwise sums and Riemann sums

Itô's formula is proved by a second-order Taylor expansion along the partitions `πₙ(t)`. This
section provides its first-order part and its remainder: deterministic estimates for càdlàg paths
and paths of bounded variation along the partitions, the convergence of the Riemann sums of
stochastic integrals, and the vanishing of the cross terms. The second-order sums need the
covariation and are in §8.2. The section also proves that the integral of a left-limit process is
a semimartingale and that an adapted càdlàg process with almost surely locally bounded variation
is one.

**Targets.**

1. **Increments of càdlàg paths.** Let `ι` be a conditionally complete linear order with the order
   topology and `f : ι → E` càdlàg. For every `s` and `ε > 0`, for `a < b` close enough to `s`,
   `‖f(b) − f(a)‖ < ε` if `s ∉ (a, b]` and `‖f(b) − f(a)‖ < ‖Δf(s)‖ + ε` if `s ∈ (a, b]`
   (`IsCadlag.eventually_norm_sub_lt`). A càdlàg function maps compact sets to totally bounded
   sets (`IsCadlag.totallyBounded_image`); for `E` complete, `f([⊥, T])` has compact closure,
   which contains the left limits `f(s−)`, `s ≤ T` (`IsCadlag.isCompact_closure_image_Iic`,
   `IsCadlag.sub_jump_mem_closure_image`).
2. **Small increments away from the large jumps.** For `ι` moreover second countable, `f` càdlàg,
   `δ > 0` and a set `T` containing every `s ≤ t` with `‖Δf(s)‖ > δ/3`: for `n` large, every cell
   `(d⁻, d]` of `πₙ(t)` which does not meet `T` has `‖f(d) − f(d⁻)‖ ≤ δ`
   (`IsCadlag.eventually_norm_sub_leftStep_le`).
3. **Variation bounds.** For `g : α → E` and `h : α → ℝ` nondecreasing with
   `‖g(t) − g(s)‖ ≤ h(t) − h(s)` for `s ≤ t`: the variation of `g` on `[a, b]` is at most
   `h(b) − h(a)`, `g` has locally bounded variation, and `g` is right-continuous when `h` is
   (`eVariationOn_Icc_le_of_norm_sub_le`, `locallyBoundedVariationOn_of_norm_sub_le`,
   `isRightContinuous_of_norm_sub_le`); for right-continuous `g`, `h` the bound holds as soon as it
   holds on the dense set (`norm_sub_le_of_forall_mem_denseSet`). For `g` right-continuous of
   locally bounded variation and `D ⊆ [⊥, t]` finite, `Σ_{d ∈ D} ‖g(d) − g(d⁻)‖`,
   `Σ_{s ≤ t} ‖Δg(s)‖` and `Σ_{s ∈ (a, b]} ‖Δg(s)‖` are bounded by the variations of `g` on
   `[⊥, t]` and `[a, b]`; for `g` real, nondecreasing and right-continuous,
   `Σ_{s ∈ (a, b]} Δg(s) ≤ g(b) − g(a)` (`sum_enorm_sub_leftStep_le_eVariationOn`,
   `tsum_enorm_jump_le_eVariationOn`, `tsum_enorm_jump_Ioc_le_eVariationOn`,
   `tsum_jump_Ioc_le_of_monotone`). For `φ` absolutely summable on every `[⊥, T]`, the partial sums
   `t ↦ Σ_{s ≤ t} φ(s)` have locally bounded variation, are right-continuous, and
   `Σ_{s ≤ t} φ − Σ_{s ≤ u} φ = Σ_{s ∈ (u, t]} φ` (`locallyBoundedVariationOn_tsum_Iic`,
   `tendsto_tsum_Iic_nhdsGT`, `tsum_Iic_sub_tsum_Iic`); `u ↦ ∫_{(⊥, u]} h dμ` is right-continuous
   for `h` integrable on `(⊥, T]` (`tendsto_setIntegral_Ioc_nhdsGT`).
4. **Pathwise sums of a remainder** (Métivier 27.1). Let `E`, `G` be Banach spaces, `f : ι → E`
   càdlàg, and `r : E × E → G` continuous with `r(a, b) = o(‖b − a‖²)` uniformly on compact sets:
   for every compact `K` and `ε > 0` there is `δ > 0` with `‖r(a, b)‖ ≤ ε‖b − a‖²` for `a, b ∈ K`,
   `‖b − a‖ ≤ δ`. If `Σ_{s ≤ T} ‖Δf(s)‖² < ∞`, then `Σ_{s ≤ T} ‖r(f(s−), f(s))‖ < ∞`
   (`IsCadlag.summable_norm_of_isLittleO`). Along any filter `l ≤ atTop` on which the sums
   `Σ_{d ∈ πₙ(t)} ‖f(d) − f(d⁻)‖²` stay bounded,
   `Σ_{d ∈ πₙ(t)} r(f(d⁻), f(d)) → Σ_{s ≤ t} r(f(s−), f(s))`
   (`IsCadlag.tendsto_sum_partitionIic_of_isLittleO`).
5. **Pathwise covariation with a path of finite variation.** For `f : ι → E` càdlàg, `g : ι → F`
   càdlàg of locally bounded variation and `B` continuous bilinear,
   `Σ_{d ∈ πₙ(t)} B(f(d) − f(d⁻), g(d) − g(d⁻)) → Σ_{s ≤ t} B(Δf(s), Δg(s))`
   (`IsCadlag.tendsto_sum_partitionIic_apply_sub`).
6. **Riemann–Stieltjes sums.** For `g : ι → F` right-continuous of locally bounded variation
   (`F` Banach), `y : ι → E` càdlàg and `B` continuous bilinear, `y₋` is integrable against the
   Stieltjes measure of `g` on `[⊥, t]` (`integrable_sub_jump_stieltjesMeasureIic`) and
   `Σ_{d ∈ πₙ(t)} B(y(d⁻), g(d) − g(d⁻)) → ∫_{(⊥, t]} B(y(s−), dg(s))`, the Lebesgue–Stieltjes
   integral of GeneralTheoryOfProcesses §4.1
   (`tendsto_sum_sub_leftStep_partitionIic_stieltjesIntegral`). If the variation of `g − f_N` on
   `[⊥, t]` tends to `0`, then `∫ B(y₋, df_N) → ∫ B(y₋, dg)` on `(⊥, t]`
   (`tendsto_stieltjesIntegral_of_tendsto_eVariationOn`).
7. **The integral of a step process is a Riemann sum.** For an adapted `E`-valued process `Y`
   (no boundedness assumed), a finite set `D` and `t`, with `D_t = {⊥, t} ∪ (D ∩ [⊥, t])`, almost
   surely `∫_{(⊥, t]} B(Y_{leftStep D s}, dX_s) = Σ_{d ∈ D_t} B(Y_{d⁻}, X_d − X_{d⁻})`, for the
   control-process integral against any control process of `X` (`ae_stochIntegral_comp_leftStep`,
   for any `X` with càdlàg paths and strongly measurable values) and for the integral of §5.3
   (`IsSemimartingale.ae_semimartIntegral_comp_leftStep`).
8. **Riemann sums converge uniformly on compacts in probability.** For `Y` adapted with càdlàg
   paths: the step processes `Y_{leftStep Dₙ ·}` and `Y₋` are dominated by one locally bounded
   predictable process (`exists_isStronglyPredictable_norm_comp_leftStep_le`); `Y₋` is integrable
   for some control process of `X` (`IsSemimartingale.isStochIntegrable_leftLimProcess`) and
   `Y₋ ∈ L(X)`;
   the integrals of `Y_{leftStep Dₙ ·}` converge to `∫ B(Y₋, dX)` uniformly on compacts in
   probability, and almost surely uniformly on every `[⊥, T]` along a subsequence
   (`tendstoUcp_stochIntegral_comp_leftStep`,
   `exists_subseq_tendstoUniformlyOn_stochIntegral_comp_leftStep`,
   `IsSemimartingale.tendstoUcp_semimartIntegral_comp_leftStep`). The control-process statements
   hold for any right-continuous `X` with strongly measurable values and a control process.
9. **First-order sums.** For `Y` adapted with càdlàg paths,
   `Σ_{d ∈ πₙ(t)} B(Y_{d⁻}, X_d − X_{d⁻}) → ∫_{(⊥, t]} B(Y₋, dX)` in probability
   (`IsSemimartingale.tendstoInMeasure_sum_partitionIic`).
10. **The cross terms vanish** (Métivier 25.4). Let `U` (values in `E`) and `W` (values in a normed
    space `K`) be adapted with càdlàg paths, `C : K →L[ℝ] G →L[ℝ] ℝ` and `I = ∫ B(U₋, dX)`. Then
    `Σ_{d ∈ πₙ(t)} C(W_{d⁻}, I_d − I_{d⁻} − B(U_{d⁻}, X_d − X_{d⁻})) → 0` in probability
    (`IsSemimartingale.tendstoInMeasure_sum_sub_stochIntegral`). In particular, for `X`, `Y` with
    values in `F`, real `W` and `I = ∫ ⟪X₋, dY⟫`,
    `Σ_d W_{d⁻} (I_d − I_{d⁻} − ⟪X_{d⁻}, Y_d − Y_{d⁻}⟫) → 0`
    (`IsSemimartingale.tendstoInMeasure_sum_mul_sub_inner`).
11. **Integrals of left limits** (Métivier 24.4). For `Y` adapted with càdlàg paths and
    `τₙ = inf {t : ‖Y_t‖ ≥ n}`, the process `1_{τₙ > ⊥} I^{τₙ}`, for any version `I` of
    `∫ B(Y₋, dX)`, is indistinguishable from the integral of the predictable process
    `1_{]]⊥, τₙ]]} Y₋`, bounded by `n`
    (`IsSemimartingale.exists_stochIntegral_eq_stopIndicator_leftLimProcess`), and `∫ B(Y₋, dX)`
    is indistinguishable from a semimartingale
    (`IsSemimartingale.exists_isSemimartingale_stochIntegral_leftLimProcess`). For `M` an adapted
    locally square-integrable martingale with càdlàg paths, `∫ B(Y₋, dM)` is indistinguishable from
    an adapted locally square-integrable martingale with càdlàg paths
    (`IsLocallySquareIntegrable.exists_isLocallySquareIntegrable_stochIntegral_leftLimProcess`).
12. **Paths of almost surely locally bounded variation.** For a complete filtration, an adapted
    process `A` with càdlàg paths in a Banach space whose paths almost surely have locally bounded
    variation is indistinguishable from an adapted process of finite variation
    (`exists_hasFiniteVariation_ae_eq`) and is a semimartingale
    (`isSemimartingale_of_ae_locallyBoundedVariationOn`).

**Route.** Target 4: the bound on the sums of squared increments makes the jumps square summable,
since `Σ_{s ≤ t} ‖Δf(s)‖²` is at most the liminf of these sums (§2.6). Given `ε`, finitely many
jumps exceed `δ/3`; on the cells containing one of them, `r(f(d⁻), f(d)) → r(f(s−), f(s))` by
continuity of `r` and the one-sided limits of `f`; on the other cells the increments are at most
`δ` (target 2), so `‖r‖ ≤ ε‖f(d) − f(d⁻)‖²` on the compact closure of the path (target 1), and
these cells contribute at most `ε` times the bound; the small jumps contribute at most
`ε Σ‖Δf‖²`. Target 6: the step function equal to `y(d⁻)` on `(d⁻, d]` is bounded by the supremum
of `‖y‖` on `[⊥, t]` and converges pointwise to `y₋`; dominated convergence for the Stieltjes
integral concludes. Target 7: the step process is `Σ_{d ∈ D_t} Y_{d⁻} 1_{(d⁻, d]}` with
`Y_{d⁻}` `𝓕_{d⁻}`-measurable and possibly unbounded; on the events `{‖Y_{d⁻}‖ ≤ k}` the integral of
`1_{(a, b]} ξ` is `B(ξ, X_b − X_a)` by stopping and linearity of the integral (§4.4), and
`k → ∞`. Target 8: dominated convergence in ucp (§4.5), with the domination by
`supₙ ‖Y_{leftStep Dₙ s}‖`, a predictable process bounded on each `[⊥, t]`, and the pointwise
convergence `Y_{leftStep Dₙ s} → Y_{s−}`. Target 9 is target 8 at time `t` with target 7. Target
10: both `Σ_d C(W_{d⁻}, I_d − I_{d⁻})` and `Σ_d C(W_{d⁻}, B(U_{d⁻}, X_d − X_{d⁻}))` converge to
`∫ C(W₋, B(U₋, dX))`, the first by target 9 for the semimartingale `I` (target 11) and associativity
of the integral (§4.4), the second by target 9 for the integrand `C(W) ∘ B(U)` with values in
`F →L[ℝ] ℝ`. Target 11: localize at `τₙ` (GeneralTheoryOfProcesses §2.5); on `]]⊥, τₙ]]` the
integrand is bounded by `n`, the integral of a bounded predictable process is a semimartingale
(§4.7), and being a semimartingale is a local property (§3.1); the second statement is the same
argument with the locally square-integrable integral of §5.2. Target 12: replace `A` by `0` on a
measurable null set containing the paths without locally bounded variation; completeness keeps the
modification adapted.

*Needs:* §2.6, §3.1, §§4.1–4.5, §4.7, §5.2, §5.3; GeneralTheoryOfProcesses §0.1, §0.2, §1.1, §1.2,
§2.5, §2.6, §4.1, §4.2; Mathlib `IsCadlag`, `IsRightContinuous`, `eVariationOn`,
`LocallyBoundedVariationOn`, `TendstoInMeasure`, `Metric.totallyBounded_iff`; Tau Ceti
`TauCeti.MeasureTheory.Function.ConvergenceInMeasure`.

**Checks.**

- On ℕ, `πₙ(t) = {0, …, t}` for `n` large, so the first-order sums of target 9 are eventually
  constant and equal `Σ_{k=1}^{t} B(Y_{k−1}, X_k − X_{k−1})`, the integral itself (the discrete
  martingale transform of §1.1).
- Target 4 for a step function `f` with finitely many jumps on `[⊥, t]`: once every cell of
  `πₙ(t)` contains at most one jump, which happens for `n` large since the dense set meets every
  `[a, b)` with `a < b`, the sums are exactly `Σ_{s ≤ t} r(f(s−), f(s))`, because `r(a, a) = 0`.

### 8.2 Quadratic variation and covariation

The quadratic variation is defined by the integration by parts formula, so that it exists for every
semimartingale without any limit procedure; it is then identified as the limit of the sums of
squared increments along the partitions `πₙ(t)` (Métivier 25.1, 25.2, 26.5).

**Definitions.**

- `semimartQuadVariation X 𝓕 P`: the quadratic variation
  `[X]_t = ‖X_t‖² − ‖X_⊥‖² − 2 ∫_{(⊥, t]} ⟪X₋, dX⟫`, for every `t` and `ω`, the integral being the
  control-process integral (§4.3) of `X₋` for the bilinear map `innerSL ℝ`. It is defined for
  every `F`-valued process, is real-valued, and vanishes at `⊥` (`semimartQuadVariation_bot`).
- `semimartCovariation X Y 𝓕 P`: for `X`, `Y` with values in the same Hilbert space `F`, the
  covariation `[X, Y]_t = ⟪X_t, Y_t⟫ − ⟪X_⊥, Y_⊥⟫ − ∫_{(⊥, t]} ⟪X₋, dY⟫ − ∫_{(⊥, t]} ⟪Y₋, dX⟫`.
  It is symmetric and `[X, X] = [X]` by definition (`semimartCovariation_comm`,
  `semimartCovariation_self`).

**Targets.**

1. **Integration by parts.** For all `t` and `ω`,
   `⟪X_t, Y_t⟫ = ⟪X_⊥, Y_⊥⟫ + ∫_{(⊥, t]} ⟪X₋, dY⟫ + ∫_{(⊥, t]} ⟪Y₋, dX⟫ + [X, Y]_t`
   (`inner_eq_add_semimartCovariation`), and for real processes
   `X_t Y_t = X_⊥ Y_⊥ + ∫ X₋ dY + ∫ Y₋ dX + [X, Y]_t` (`mul_eq_add_semimartCovariation`);
   `[X, Y]_⊥ = 0`, `[X, Y]` is adapted (`semimartCovariation_bot`,
   `IsSemimartingale.stronglyAdapted_semimartCovariation`), and `X₋` has paths bounded on every
   `[⊥, t]` (`IsSemimartingale.bddAbove_norm_leftLimProcess`).
2. **`[X]` is the limit of the sums of squared increments** (Métivier 25.1). Almost surely,
   `Σ_{d ∈ πₙ(t)} ‖X_d − X_{d⁻}‖² = ‖X_t‖² − ‖X_⊥‖² − 2 ∫_{(⊥, t]} ⟪X_{leftStep Dₙ s}, dX_s⟫`
   (`IsSemimartingale.ae_sumSqIncrement_eq`). There is a subsequence `φ` such that for every `t`,
   almost surely `Σ_{d ∈ π_{φ(n)}(t)} ‖X_d − X_{d⁻}‖² → [X]_t`
   (`IsSemimartingale.exists_subseq_tendsto_sumSqIncrement`), and the sums converge to `[X]_t` in
   probability along the whole sequence (`IsSemimartingale.tendstoInMeasure_sum_sq`).
3. **`[X]` is an increasing process.** `[X]` is adapted, almost surely càdlàg, nondecreasing and
   nonnegative, and almost surely `Δ[X]_t = ‖ΔX_t‖²` for all `t`
   (`IsSemimartingale.stronglyAdapted_semimartQuadVariation`,
   `IsSemimartingale.ae_isCadlag_semimartQuadVariation`,
   `IsSemimartingale.ae_monotone_semimartQuadVariation`,
   `IsSemimartingale.ae_semimartQuadVariation_nonneg`,
   `IsSemimartingale.ae_jump_semimartQuadVariation`). For every `t`, almost surely
   `Σ_{s ≤ t} ‖ΔX_s‖² ≤ [X]_t` (Métivier 25.5), and almost surely `Σ_{s ≤ t} ‖ΔX_s‖² < ∞` for all
   `t` (`IsSemimartingale.ae_jumpSqSum_le`, `IsSemimartingale.ae_jumpSqSum_lt_top`).
4. **Polarization and bilinearity.** Almost surely, for all `t`,
   `[X + Y]_t = [X]_t + 2[X, Y]_t + [Y]_t`, `[X, Y] = ([X + Y] − [X] − [Y])/2` and
   `[aX, bY] = ab[X, Y]` for real `a`, `b` (`IsSemimartingale.ae_semimartQuadVariation_add`,
   `IsSemimartingale.ae_semimartCovariation_eq`, `IsSemimartingale.ae_semimartCovariation_smul`).
   If `Y` is indistinguishable from `Y₁ + Y₂`, then `[Y, Z]_t = [Y₁, Z]_t + [Y₂, Z]_t` almost surely
   (`IsSemimartingale.semimartCovariation_ae_eq_add`). The covariation depends only on the
   increments up to indistinguishability: if `Y₁ − Y₁_⊥` and `Y − Y_⊥` are indistinguishable, then
   `[Y₁, Z]_t = [Y, Z]_t` almost surely (`IsSemimartingale.semimartCovariation_ae_eq_of_ae_eq`,
   `IsSemimartingale.semimartCovariation_ae_eq_of_ae_sub_bot_eq`). Almost surely
   `[Y + Z]_t ≤ 2[Y]_t + 2[Z]_t` (`IsSemimartingale.ae_semimartQuadVariation_add_le`).
5. **Paths of `[X, Y]`.** Almost surely the path of `[X, Y]` is right-continuous with locally
   bounded variation (`IsSemimartingale.ae_locallyBoundedVariationOn_semimartCovariation`), and
   `Δ[X, Y]_t = ⟪ΔX_t, ΔY_t⟫` for all `t`.
6. **Riemann sums** (Métivier 25.1, 25.4). `Σ_{d ∈ πₙ(t)} ⟪X_d − X_{d⁻}, Y_d − Y_{d⁻}⟫ → [X, Y]_t`
   in probability (`IsSemimartingale.tendstoInMeasure_sum_inner`). For a real adapted process `W`
   with càdlàg paths,
   `Σ_{d ∈ πₙ(t)} W_{d⁻} ⟪X_d − X_{d⁻}, Y_d − Y_{d⁻}⟫ → ∫_{(⊥, t]} W₋ d[X, Y]` in probability, the
   right-hand side being the Lebesgue–Stieltjes integral against the path of `[X, Y]`
   (`IsSemimartingale.tendstoInMeasure_sum_mul_inner`).
7. **Kunita–Watanabe inequalities.** For real `a`, `b`, almost surely
   `t ↦ a²[Y]_t + 2ab[Y, Z]_t + b²[Z]_t` is nondecreasing
   (`IsSemimartingale.ae_monotone_semimartQuadVariation_add`). Almost surely, for all `s ≤ t`,
   `([Y, Z]_t − [Y, Z]_s)² ≤ ([Y]_t − [Y]_s)([Z]_t − [Z]_s)`
   (`IsSemimartingale.ae_semimartCovariation_sub_sq_le`). Hence, for every `t`, almost surely
   `|[Y, Z]_t| ≤ √[Y]_t √[Z]_t` and `|[Y, Z]_t − [Y₁, Z]_t| ≤ √[Y − Y₁]_t √[Z]_t`
   (`IsSemimartingale.ae_abs_semimartCovariation_le`,
   `IsSemimartingale.ae_abs_semimartCovariation_sub_le`). Almost surely, for all `t` and all Borel
   `H, K : ι → [0, ∞]`,
   `∫_{(⊥, t]} HK |d[Y, Z]| ≤ (∫_{(⊥, t]} H² d[Y])^{1/2} (∫_{(⊥, t]} K² d[Z])^{1/2}`, where
   `|d[Y, Z]|` is the variation of the Stieltjes measure of the path of `[Y, Z]`: this is the
   deterministic Kunita–Watanabe inequality for Stieltjes measures of §2.2 applied path by path.
8. **Continuity.** If `[Yₙ − Y]_t → 0` and `[Zₙ − Z]_t → 0` in probability, then
   `[Yₙ, Zₙ]_t → [Y, Z]_t` in probability
   (`IsSemimartingale.tendstoInMeasure_semimartCovariation_left_of_tendstoInMeasure`,
   `IsSemimartingale.tendstoInMeasure_semimartCovariation_of_tendstoInMeasure`).
9. **Locality and stopping.** If `X` and `Y` have the same paths on `[⊥, t]` on an event `Λ`, then
   `[X]_t = [Y]_t` almost surely on `Λ` (`IsSemimartingale.ae_semimartQuadVariation_eq_of_forall_le`).
   For a stopping time `τ`, `[X^τ, Y] = [X^τ, Y^τ] = [X, Y]^τ` up to indistinguishability.

**Route.** Target 2: the algebraic identity `‖b − a‖² = ‖b‖² − ‖a‖² − 2⟪a, b − a⟫` summed over the
cells gives the sums of squared increments as `‖X_t‖² − ‖X_⊥‖² − 2Σ_d ⟪X_{d⁻}, X_d − X_{d⁻}⟫`, and
the last sum is the integral of the step process `X_{leftStep Dₙ ·}` (§8.1). The convergence of
these integrals (§8.1), uniformly on compacts along a subsequence, gives the limit. Target 3:
càdlàg paths and the jumps come from those of the integral (§4.4), with
`‖x‖² − ‖x − δ‖² − 2⟪x − δ, δ⟫ = ‖δ‖²`. Monotonicity: for `s ≤ t` in the dense set, `s ∈ Dₙ` for
`n` large and the sum along `πₙ(s)` is a sub-sum of the sum along `πₙ(t)`; right-continuity
extends the inequality to all times. Target 5: by polarization `[X, Y]` is a difference of
nondecreasing processes. Target 6: the identity
`⟪a, b⟫ = Δ⟪X, Y⟫ − ⟪X_{d⁻}, ΔY⟫ − ⟪Y_{d⁻}, ΔX⟫` on each cell, integration by parts, and the
vanishing of the cross terms (§8.1) reduce the sums to `Σ_d W_{d⁻}([X, Y]_d − [X, Y]_{d⁻})`, which
converges pathwise to the Stieltjes integral by the Riemann–Stieltjes convergence of §8.1. Target 7:
`[Y + qZ]` is nondecreasing for every rational `q`, so the quadratic polynomial
`q ↦ Δ[Y] + 2qΔ[Y, Z] + q²Δ[Z]` is nonnegative on every increment and its discriminant is
nonpositive. Target 8 follows from target 7. Target 9: along a common subsequence the sums of
squared increments of `X` and `Y` converge almost surely and coincide on `Λ`; stopping follows from
the stopping of the integral (§4.4) and `(X^τ)₋ = X₋` on `]]⊥, τ]]`.

*Needs:* §2.2, §2.6, §3.1, §§4.2–4.5, §4.7, §8.1; GeneralTheoryOfProcesses §0.1, §0.2, §0.3, §1.1,
§1.2, §4.1; Mathlib `innerSL`, `LocallyBoundedVariationOn`, `TendstoInMeasure`; Tau Ceti
`TauCeti.MeasureTheory.Function.ConvergenceInMeasure`.

**Checks.**

- On ℕ, `∫ ⟪X₋, dX⟫_n = Σ_{k=1}^n ⟪X_{k−1}, X_k − X_{k−1}⟫`, so
  `[X]_n = Σ_{k=1}^n ‖X_k − X_{k−1}‖²` and `[X, Y]_n = Σ_{k=1}^n ⟪ΔX_k, ΔY_k⟫`.
- Non-example: putting `X` instead of `X₋` in the definition would give, on ℕ,
  `‖X_n‖² − ‖X_0‖² − 2Σ_k ⟪X_k, ΔX_k⟫ = −Σ_k ‖ΔX_k‖²`, a nonincreasing process.
- Right-endpoint sums: `Σ_{d ∈ πₙ(t)} X_d (X_d − X_{d⁻}) → ∫_{(⊥, t]} X₋ dX + [X]_t` for a real
  semimartingale, which differs from `∫ X₋ dX` as soon as `[X]_t ≠ 0`.

### 8.3 The continuous martingale part

The continuous martingale part `Xᶜ` of a semimartingale is the continuous part of the martingale
part `N` of any decomposition `X = X_⊥ + N + A`, `N` locally square integrable and `A` of finite
variation; it does not depend on the decomposition (Métivier 23.7). The main theorem is
`[X] = ⟨Xᶜ⟩ + Σ‖ΔX‖²` (Métivier 26.5). Its proof goes through the structure of purely
discontinuous square-integrable martingales: a square-integrable martingale orthogonal to all
square-integrable martingales of finite variation has no jumps, so these are dense among the purely
discontinuous ones, and the section ends with the decomposition of a purely discontinuous
martingale into its jumps at predictable times and its compensated jumps at totally inaccessible
times. "Continuous" means without jumps, as in the conventions; on ℕ the continuous parts vanish.

**Definitions.**

- `semimartContinuousPart X 𝓕 P` (`Xᶜ`): if there exist an adapted locally square-integrable
  martingale `N` with càdlàg paths and an adapted process `A` of finite variation with, almost
  surely, `X_t = X_⊥ + N_t + A_t` for all `t`, then the continuous martingale part of a chosen such
  `N` (`localContinuousPart`, §2.6); `0` otherwise. Like `localContinuousPart`, it is defined for
  `P` finite and `𝓕` satisfying the usual conditions.

**Targets.**

1. **Covariation with a process of finite variation** (Métivier 26.5). For an adapted process `A`
   of finite variation, almost surely `[X, A]_t = Σ_{s ≤ t} ⟪ΔX_s, ΔA_s⟫` and
   `[A]_t = Σ_{s ≤ t} ‖ΔA_s‖²` (`IsSemimartingale.ae_semimartCovariation_eq_tsum`,
   `HasFiniteVariation.ae_semimartQuadVariation_eq_tsum`); if `X` has almost surely no jumps,
   `[X, A] = 0` (`IsSemimartingale.ae_semimartCovariation_eq_zero_of_jump_eq_zero`).
2. **The continuous part of `[X]`.** Almost surely `t ↦ [X]_t − Σ_{s ≤ t} ‖ΔX_s‖²` is
   nondecreasing and has no jumps (`IsSemimartingale.ae_monotone_semimartQuadVariation_sub_jumpSqSum`);
   for `X = X_⊥ + N + A` with `N` a semimartingale and `A` adapted of finite variation, it equals
   `[N] − Σ‖ΔN‖²` (`IsSemimartingale.ae_semimartQuadVariation_sub_jumpSqSum_eq`).
3. **Square-integrable martingales of finite variation are purely discontinuous** (He–Wang–Yan
   7.23). A square-integrable martingale `K` of finite variation with `K_⊥ = 0` is purely
   discontinuous (`IsSquareIntegrable.isPurelyDiscontinuous_of_hasFiniteVariation`); a process of
   finite variation has continuous martingale part `0` (`HasFiniteVariation.isLocalContinuousPart_zero`).
   Sums of purely discontinuous martingales are purely discontinuous (`IsPurelyDiscontinuous.add`),
   and purely discontinuous martingales have continuous part `0`
   (`IsPurelyDiscontinuous.continuousPart_eq_zero`); continuous parts
   are additive (`continuousPart_add_indistinguishable`, `IsLocalContinuousPart.add`), unchanged
   by indistinguishable modifications of the martingale or of the part and by subtracting `M_⊥`
   (`IsLocalContinuousPart.congr_left`, `IsLocalContinuousPart.congr_right`,
   `IsLocalContinuousPart.sub_bot`). If `0` is a continuous martingale part of `M`, the
   square-integrable stopped processes `1_{τ > ⊥}(M − M_⊥)^τ` are purely discontinuous
   (`IsLocalContinuousPart.isPurelyDiscontinuous_stopIndicator`).
4. **`Xᶜ` does not depend on the decomposition** (Métivier 23.7 (3°), exercise E.13). For every
   decomposition `X = X_⊥ + N + A` as in the definition, `Xᶜ` is a continuous martingale part of
   `N` (`IsSemimartingale.isLocalContinuousPart_semimartContinuousPart`), so `Xᶜ` is
   indistinguishable from `Nᶜ` (`IsSemimartingale.semimartContinuousPart_indistinguishable`).
   `Xᶜ` is an adapted locally square-integrable martingale with càdlàg paths, almost surely
   without jumps and vanishing at `⊥` (`IsSemimartingale.isLocallySquareIntegrable_semimartContinuousPart`),
   and a semimartingale (`IsSemimartingale.isSemimartingale_semimartContinuousPart`).
5. **Expectation of the brackets on `ℳ²`.** For square-integrable martingales `A`, `C`, `[A]_t` and
   `[A, C]_t` are integrable, `E[A]_t = E‖A_t‖² − E‖A_⊥‖²` and
   `E[A, C]_t = E⟪A_t, C_t⟫ − E⟪A_⊥, C_⊥⟫` (`IsSquareIntegrable.integral_semimartQuadVariation`,
   `IsSquareIntegrable.integral_semimartCovariation`).
6. **Jump detection.** (a) Let `T` be totally inaccessible and `R` a square-integrable martingale
   with `E⟪R_t, C_t⟫ = 0` for every `t` and every square-integrable martingale `C` of finite
   variation, vanishing at `⊥` and jumping only on the graph of `T`. Then `ΔR_T = 0` almost surely
   (`IsSquareIntegrable.jumpAt_ae_eq_zero_of_isTotallyInaccessibleTime`). (b) A square-integrable
   martingale orthogonal in `ℳ²` to every square-integrable martingale of finite variation has
   almost surely no jumps (`IsSquareIntegrable.ae_jump_eq_zero_of_forall_hasFiniteVariation`).
7. **Density and `[K]` for purely discontinuous `K`.** Every purely discontinuous
   square-integrable martingale is a limit in `ℳ²` of square-integrable martingales of finite
   variation (`IsPurelyDiscontinuous.exists_hasFiniteVariation_norm_sub_lt`), and its quadratic
   variation is the sum of its squared jumps: `[K]_t = Σ_{s ≤ t} ‖ΔK_s‖²`
   (`IsSquareIntegrable.ae_semimartQuadVariation_eq_jumpSqSum_of_isPurelyDiscontinuous`).
8. **Brackets of square-integrable martingales** (Métivier 18.6, 26.5). For `M ∈ ℳ²`,
   `[M] = ⟨Mᶜ⟩ + Σ_{s ≤ ·} ‖ΔM_s‖²` up to indistinguishability
   (`IsSquareIntegrable.semimartQuadVariation_indistinguishable`), and `‖M‖² − [M]` and
   `[M] − ⟨M⟩` are martingales (`IsSquareIntegrable.martingale_sq_norm_sub_semimartQuadVariation`,
   `IsSquareIntegrable.martingale_semimartQuadVariation_sub_predQuadVariation`). For `M` an adapted
   locally square-integrable martingale with càdlàg paths, `[M] = ⟨Mᶜ⟩ + Σ‖ΔM‖²` up to
   indistinguishability (`IsLocallySquareIntegrable.semimartQuadVariation_indistinguishable`), and
   if `M_⊥ = 0` and `⟨M⟩ = 0` then `M` is indistinguishable from `0`
   (`IsLocallySquareIntegrable.ae_eq_zero_of_predQuadVariation`).
9. **`[X] = ⟨Xᶜ⟩ + Σ‖ΔX‖²`** (Métivier 26.5). Almost surely, for all `t`,
   `[X]_t = ⟨Xᶜ⟩_t + Σ_{s ≤ t} ‖ΔX_s‖²` (`IsSemimartingale.ae_semimartQuadVariation_eq`).
10. **Calculus of `Xᶜ`.** `Xᶜ` depends on `X` only up to indistinguishability
    (`IsSemimartingale.semimartContinuousPart_congr`); `(Y + Z)ᶜ = Yᶜ + Zᶜ`
    (`IsSemimartingale.semimartContinuousPart_add`); a locally square-integrable martingale without
    jumps and vanishing at `⊥` is its own continuous part
    (`IsLocallySquareIntegrable.semimartContinuousPart_of_jump_eq_zero`, `isLocalContinuousPart_self`,
    `IsAESquareIntegrable.continuousPart_of_jump_eq_zero`); if `[Y]_t = Σ_{s ≤ t} ‖ΔY_s‖²` for every
    `t`, then `Yᶜ = 0` (`IsSemimartingale.semimartContinuousPart_eq_zero`); `(X − Xᶜ)ᶜ = 0`
    (`IsSemimartingale.semimartContinuousPart_sub_semimartContinuousPart_eq_zero`); if `Y = C + R`
    with `Cᶜ = C` and `Rᶜ = 0`, then `Yᶜ = C` (`IsSemimartingale.semimartContinuousPart_eq_of_ae_eq_add`).
11. **Structure of purely discontinuous martingales** (Métivier §19–20, He–Wang–Yan VII). For `K`
    purely discontinuous in `ℳ²`, `E‖K_t‖² = E Σ_{s ≤ t} ‖ΔK_s‖²`
    (`IsSquareIntegrable.integral_sq_norm_eq_integral_jumpSqSum`); purely discontinuous
    square-integrable martingales which never jump at the same time are orthogonal:
    `E⟪X_t, Y_t⟫ = 0` (`IsSquareIntegrable.integral_inner_eq_zero_of_isPurelyDiscontinuous`); the
    sum of a series of purely discontinuous elements converging in `ℳ²` is purely discontinuous
    (`tsum_mem_discontinuousSquareIntegrable`). For `M ∈ ℳ²` and `T` totally inaccessible, there is
    a purely discontinuous `C ∈ ℳ²` whose jumps are `ΔM_T` on the graph of `T` and `0` elsewhere,
    with `E⟪M_∞, C_∞⟫ = E‖C_∞‖²`, the compensated jump of `M` at `T`
    (`IsSquareIntegrable.exists_compensatedJump`). There are predictable times `Sₙ` and totally
    inaccessible times `Tₙ` whose graphs cover the jumps of `M` such that the purely discontinuous
    part of `M` is the sum in `ℳ²` of the single jumps `ΔM_{Sₙ} 1_{[[Sₙ, ∞[[}` and of the
    compensated jumps of `M` at the `Tₙ` (`IsSquareIntegrable.exists_hasSum_discontinuousPart`).

**Route.** Target 1: pathwise convergence of `Σ_d ⟪ΔX_d, ΔA_d⟫` to `Σ_s ⟪ΔX_s, ΔA_s⟫` (§8.1) and
Riemann sums of the covariation (§8.2). Target 2: the jumps of `[X]` are `‖ΔX‖²` and, for a
nondecreasing right-continuous path, the jumps in `(s, t]` sum to at most the increment (§8.1); then
`[X] = [N] + 2[N, A] + [A]` and target 1. Target 3: for `L ∈ ℳ²` without jumps, `[L, K] = 0` by
target 1, so `⟪L, K⟫ − ⟪L_⊥, K_⊥⟫ = ∫⟪L₋, dK⟫ + ∫⟪K₋, dL⟫` is a locally square-integrable martingale
(§8.1) and `E⟪L_t, K_t⟫ = 0` after localization. Target 4: two decompositions differ by a locally
square-integrable martingale of finite variation, whose continuous part vanishes by target 3, and
continuous parts are additive. Target 5: `‖A‖² − ‖A_⊥‖² − [A] = 2∫⟪A₋, dA⟫` is a local martingale
vanishing at `⊥`; localize and pass to the limit by dominated convergence for `‖A‖²` (Doob's
inequality) and monotone convergence for `[A]`. Target 6: at a predictable time `S`, test against
the centered single jump `ξ 1_{[[S, ∞[[}` with `ξ = ΔR_S`, which is square integrable and centered
given `𝓕_{S−}` (§2.5; a truncation of `ΔR_S` would lose the centering); at a totally inaccessible
`T`, against the compensated single jump `ξ 1_{[[T, ∞[[} − Ã`, whose compensator `Ã` is continuous
(GeneralTheoryOfProcesses §4.8), with `E⟪R_t, C_t⟫ = E[R, C]_t = E[⟪ΔR_T, ξ⟫; T ≤ t]` by targets 1
and 5; the jumps of `R` are covered by the graphs of predictable and totally inaccessible times
(GeneralTheoryOfProcesses §1.11). Target 7: the orthogonal complement of the closure of the
finite-variation martingales in `ℳ²_d` consists of martingales without jumps (target 6), hence is
`0`; the continuous nondecreasing process `D = [K] − Σ‖ΔK‖²` is unchanged when a martingale `C` of
finite variation is subtracted from `K` (target 2), and `E D_t ≤ E[K − C]_t ≤ ‖K − C‖²_{ℳ²}` (target
5). Target 8: with `M = Mᶜ + Mᵈ`, `[M] − Σ‖ΔM‖²` is continuous and nondecreasing and makes
`‖Mᶜ‖² − ([M] − Σ‖ΔM‖²)` a local martingale, since `[Mᵈ] = Σ‖ΔMᵈ‖²` and `⟪Mᶜ, Mᵈ⟫` is a martingale;
uniqueness of the Doob–Meyer decomposition (GeneralTheoryOfProcesses §3.3) identifies it with
`⟨Mᶜ⟩`. The martingale `‖M_⊥‖² + 2∫⟪M₋, dM⟫` is dominated on `[⊥, t]` by `sup‖M‖² + [M]_t`, hence a
true martingale. The locally square-integrable case follows by localization and locality of `[·]`
(§8.2), and target 9 from target 2 with a decomposition `X = X_⊥ + N + A` (§3.1). Target 11: `C` is
the orthogonal projection of `M` onto the closure of the martingales of finite variation vanishing
at `⊥` and jumping only on the graph of `T`; limits of these jump only on that graph and are purely
discontinuous, and `M − C`, orthogonal to them, does not jump at `T` by target 6. The decomposition
exhausts the jumps of `M` by disjoint graphs (GeneralTheoryOfProcesses §1.11); the summands are
pairwise orthogonal, the series converges, and the jumps of its sum are those of `M` (§2.5), so the
difference with `Mᵈ` is purely discontinuous without jumps, hence `0`.

*Needs:* §2.1, §2.2, §2.4, §2.5, §2.6, §3.1, §4.4, §§8.1–8.2; GeneralTheoryOfProcesses §1.1, §1.3,
§1.10, §1.11, §2.1, §2.5, §2.6, §2.7, §3.3, §4.2, §4.5, §4.6, §4.8.

**Checks.**

- On ℕ, a process without jumps is constant, so `Xᶜ = 0` and `[X]_n = Σ_{k ≤ n} ‖ΔX_k‖²`, in
  agreement with the Check of §8.2.
- The compensated Poisson process `X_t = N_t − λt` on ℝ≥0 has finite variation: the decomposition
  `N = 0`, `A = X` and the decomposition `N = X`, `A = 0` both give `Xᶜ = 0`. Then
  `[X]_t = N_t` (the number of jumps), `⟨X⟩_t = λt`, and `[X] − ⟨X⟩ = X` is a martingale.
- Non-example: `[M]` and `⟨M⟩` differ for the compensated Poisson process (`N_t` against `λt`); a
  definition of `[M]` as the compensator of `‖M‖²` would fail target 3 of §8.2 (`Δ[M] = ‖ΔM‖²`).

### 8.4 The tensor quadratic variation

For `F` of infinite dimension, the second-order term of Itô's formula for `f : F → ℝ` of class
`C²` is `½ ∫ D²f(X₋)(dX, dX)`, where `D²f(x)` is a continuous bilinear form on `F`. This section
builds the tensor quadratic variation `[[X]]` as a process with values in the continuous dual of
the Banach space of continuous bilinear forms on `F`, whose pairing with a form `β` is the limit
in probability of `Σ_d β(ΔX_d, ΔX_d)` (Métivier 26.11, 26.12). `[[X]]` takes its values in this
dual rather than in an operator ideal, although Tau Ceti has trace-class and Hilbert–Schmidt
operators (`TauCeti.OperatorIdealFamily.traceClass`). The Hilbert–Schmidt tensor square `F ⊗₂ F`
only pairs with Hilbert–Schmidt forms, which excludes `D²‖·‖² = 2⟪·, ·⟫` in infinite dimension. A
trace-class-valued `[[X]]` would pair with all bounded operators through the trace, but needs the
nuclear norm, the identification of bilinear forms with operators and the trace duality. The values
of `[[X]]` here are norm limits of finite-rank tensors, so they are trace-class tensors read as
forms on the bilinear forms; the pairing `⟨β, [[X]]⟩` is exactly what Itô's formula uses, and the
bound `‖[[X]]_t − [[X]]_s‖ ≤ [X]_t − [X]_s` holds by construction. The construction
approximates `X` by its orthogonal projections onto finite-dimensional subspaces. The section also
builds the cross covariation `[[X, Y]]` of two semimartingales with values in `F` and `F'`.

**Definitions.**

- `BilinFormSpace₂ F F'`: the Banach space of continuous bilinear forms on `F × F'`, a type synonym
  for `F →L[ℝ] F' →L[ℝ] ℝ` with the operator norm, so that its continuous dual is a normed space
  found by instance search; `BilinFormSpace F = BilinFormSpace₂ F F`; `BilinFormSpace₂.of` is the
  identity as a linear isometry equivalence. `BilinFormSpace.evalL u v` is the evaluation
  `β ↦ β(u, v)`, a continuous linear form of norm at most `‖u‖‖v‖`.
- `semimartTensorQuadVariationOn V X 𝓕 P`, for a finite-dimensional subspace `V` of `F` with
  standard orthonormal basis `(e_i)` (`stdOrthonormalBasis`): the compression
  `L^V_t = Σ_{i,j} [⟪e_i, X⟫, ⟪e_j, X⟫]_t ev_{e_i, e_j}`, a process with values in the dual of
  `BilinFormSpace F`.
- `approxSubspaces X N`: an increasing sequence of finite-dimensional subspaces of `F` whose
  distances to every value `X_t(ω)` and every left value `X_{t−}(ω)` tend to `0`, chosen if one
  exists, and `⊥` otherwise; each is finite-dimensional.
- `semimartTraceQuadVariation X 𝓕 P` (`[[X]]`): at each `t` and `ω`, the limit (`Filter.limUnder`) as
  `N → ∞` of `L^{V_N}_t(ω)` for `V_N = approxSubspaces X N`.
- `crossBilinFormL F F'`: the continuous linear map, of norm at most `1`, sending `β` to the form
  `(z, z') ↦ β(z.1, z'.2)` on the Hilbert product `F ×₂ F'` (`WithLp 2 (F × F')`).
- `semimartTraceCovariation X Y 𝓕 P` (`[[X, Y]]`): `[[(X, Y)]] ∘ crossBilinFormL F F'`, the tensor
  quadratic variation of the pair, with values in the dual of `BilinFormSpace₂ F F'`.

**Targets.**

1. **Bilinear forms and projections.** In an orthonormal basis `(b_i)` of a finite-dimensional `F`,
   `β(v, w) = Σ_{i,j} ⟪b_i, v⟫⟪b_j, w⟫ β(b_i, b_j)` (`OrthonormalBasis.apply_apply_eq_sum`); for `V`
   finite-dimensional with orthonormal basis `(e_i)`,
   `Σ_{i,j} β(e_i, e_j)⟪e_i, u⟫⟪e_j, v⟫ = β(P_V u, P_V v)` (`sum_sum_evalL_mul_inner`). For `V ≤ W`,
   `‖P_W x − P_V x‖ ≤ ‖x − P_V x‖`, `‖x − P_W x‖ ≤ ‖x − P_V x‖`
   (`norm_starProjection_sub_starProjection_le`, `norm_sub_starProjection_antitone`), and for forms
   `β_d` of norm at most `C`,
   `|Σ_d (β_d(P_W z_d, P_W z_d) − β_d(P_V z_d, P_V z_d))| ≤ C(2(Σ‖z_d‖²)^{1/2}(Σ‖P_{V^⊥} z_d‖²)^{1/2} + Σ‖P_{V^⊥} z_d‖²)`
   (`abs_sum_sub_apply_starProjection_le`). A separable set is approximated by an increasing
   sequence of finite-dimensional subspaces (`exists_finiteDimensional_tendsto_starProjection`).
2. **Finite-dimensional approximation of a semimartingale.** The values and left values of `X` lie
   in a separable set, so `approxSubspaces X` is increasing and approximates them
   (`IsSemimartingale.exists_finiteDimensional_approx`, `IsSemimartingale.approxSubspaces_spec`).
   The defect `[X − P_V X]_t` is antitone in `V` (`IsSemimartingale.ae_semimartQuadVariation_orthogonal_le`),
   and for approximating subspaces `V_N` it tends to `0` in probability, and almost surely at all
   points of the dense set for increasing `V_N`
   (`IsSemimartingale.tendstoInMeasure_semimartQuadVariation_orthogonal`,
   `IsSemimartingale.ae_tendsto_semimartQuadVariation_orthogonal`).
3. **Compressions.** For `V` finite-dimensional,
   `Σ_{d ∈ πₙ(t)} Σ_{i,j} ⟪e_i, ΔX_d⟫⟪e_j, ΔX_d⟫ ev_{e_i, e_j} → L^V_t` in probability
   (`IsSemimartingale.tendstoInMeasure_sum_semimartTensorQuadVariationOn`); almost surely `L^V` is
   right-continuous of locally bounded variation with `‖L^V_t − L^V_s‖ ≤ [X]_t − [X]_s`
   (`IsSemimartingale.ae_locallyBoundedVariationOn_semimartTensorQuadVariationOn`,
   `IsSemimartingale.ae_norm_sub_semimartTensorQuadVariationOn_le_of_mem_denseSet`); for `V ≤ W` and
   `s ≤ t`, `s` in the dense set, almost surely
   `‖Δ_{s,t}(L^W − L^V)‖ ≤ 2(Δ_{s,t}[X] Δ_{s,t}[X − P_V X])^{1/2} + Δ_{s,t}[X − P_V X]`
   (`IsSemimartingale.ae_norm_sub_sub_semimartTensorQuadVariationOn_le`); Stieltjes integrals
   against `L^V` are computed in coordinates
   (`IsSemimartingale.ae_stieltjesIntegral_semimartTensorQuadVariationOn_eq_sum`), and
   `Σ_d Y_{d⁻}(P_V ΔX_d, P_V ΔX_d) → ∫ Y₋ dL^V` in probability
   (`IsSemimartingale.tendstoInMeasure_sum_apply_starProjection`).
4. **Pathwise limits under a Cauchy estimate.** Let `ℓ_N` be right-continuous paths in a Banach
   space with `ℓ_N(⊥) = 0`, `h`, `k_N` nondecreasing right-continuous with `k_N(⊥) ≥ 0` and
   `k_N(T) → 0` on the dense set, and suppose the increments satisfy
   `‖Δ_{s,t}(ℓ_M − ℓ_N)‖ ≤ 2(Δ_{s,t}h Δ_{s,t}k_N)^{1/2} + Δ_{s,t}k_N` for `N ≤ M` and `s ≤ t` in
   the dense set. Then for every `ε > 0` the increments are bounded by those of
   `εh + (1 + ε⁻¹)k_N` for all `s ≤ t`, `ℓ_N(t)` is Cauchy, its limit `L` satisfies the
   increment bounds of the `ℓ_N`, and the variation of `L − ℓ_N` on `[⊥, t]` tends to `0`
   (`norm_sub_sub_le_of_forall_mem_denseSet`, `cauchySeq_of_norm_sub_sub_le`,
   `norm_sub_le_of_tendsto`, `tendsto_eVariationOn_sub_of_norm_sub_sub_le`).
5. **Construction of `[[X]]`** (Métivier 26.11). Almost surely, `L^{V_N} → [[X]]` at every time and
   in variation on every `[⊥, t]`, and `‖[[X]]_t − [[X]]_s‖ ≤ [X]_t − [X]_s` for all `s ≤ t`
   (`IsSemimartingale.ae_tendsto_semimartTraceQuadVariation`); the paths of `[[X]]` are almost
   surely right-continuous with locally bounded variation
   (`IsSemimartingale.ae_locallyBoundedVariationOn_semimartTraceQuadVariation`). For `f` with
   values in a Banach space, `‖f(v) − f(u)‖ ≤ g(v) − g(u)` for `u ≤ v` with `g` nondecreasing and
   right-continuous implies `|df| ≤ dg` on `(⊥, t]`
   (`variation_stieltjesMeasureIic_le_of_norm_sub_le`), so `|d[[X]]| ≤ d[X]` almost surely
   (`IsSemimartingale.ae_variation_stieltjesMeasureIic_semimartTraceQuadVariation_le`).
6. **Riemann sums against `[[X]]`** (Métivier 26.12). For an adapted process `Y` with càdlàg paths
   and values in `BilinFormSpace F`, `Σ_{d ∈ πₙ(t)} Y_{d⁻}(ΔX_d, ΔX_d) → ∫_{(⊥, t]} ⟨Y₋, d[[X]]⟩` in
   probability (`IsSemimartingale.tendstoInMeasure_sum_apply_semimartTraceQuadVariation`); for a
   fixed form `β`, `Σ_d β(ΔX_d, ΔX_d) → ⟨β, [[X]]_t⟩`
   (`IsSemimartingale.tendstoInMeasure_sum_semimartTraceQuadVariation`).
7. **Basic properties of `[[X]]`.** `[[X]]_⊥ = 0` (`semimartTraceQuadVariation_bot`); almost surely
   `⟨⟪·, ·⟫, [[X]]⟩ = [X]`; for `β` with `β(x, x) ≥ 0` for all `x`, `⟨β, [[X]]⟩` is almost surely
   nondecreasing; almost surely `⟨β, Δ[[X]]_t⟩ = β(ΔX_t, ΔX_t)` for all `t` and `β`. For `F`
   finite-dimensional with orthonormal basis `(b_i)` and `X^i = ⟪b_i, X⟫`, almost surely, for all
   `t` and `β`, `⟨β, [[X]]_t⟩ = Σ_{i,j} β(b_i, b_j)[X^i, X^j]_t`
   (`IsSemimartingale.ae_semimartTraceQuadVariation_apply_eq_sum`), and for continuous
   `Φ : F → BilinFormSpace F`,
   `∫_{(⊥, t]} ⟨Φ(X₋), d[[X]]⟩ = Σ_{i,j} ∫_{(⊥, t]} Φ(X₋)(b_i, b_j) d[X^i, X^j]`
   (`IsSemimartingale.ae_stieltjesIntegral_semimartTraceQuadVariation_eq_sum`).
8. **The cross covariation.** The pair `(X, Y)` is a semimartingale with values in `F ×ₚ F'` for
   every `p ≥ 1` (`IsSemimartingale.toLp_prodMk`). `[[X, Y]]` vanishes at `⊥` and has almost
   surely right-continuous paths of locally bounded variation
   (`semimartTraceCovariation_bot`, `IsSemimartingale.ae_locallyBoundedVariationOn_semimartTraceCovariation`);
   for `U` adapted càdlàg with values in `BilinFormSpace₂ F F'`,
   `Σ_d U_{d⁻}(ΔX_d, ΔY_d) → ∫_{(⊥, t]} ⟨U₋, d[[X, Y]]⟩` and `Σ_d β(ΔX_d, ΔY_d) → ⟨β, [[X, Y]]_t⟩`
   in probability (`IsSemimartingale.tendstoInMeasure_sum_apply_semimartTraceCovariation`,
   `IsSemimartingale.tendstoInMeasure_sum_semimartTraceCovariation`). Almost surely, for all `t`,
   `⟨β, [[X, X]]_t⟩ = ⟨β, [[X]]_t⟩` (`IsSemimartingale.ae_semimartTraceCovariation_self_apply`) and,
   for `F' = F`, `⟨⟪·, ·⟫, [[X, Y]]_t⟩ = [X, Y]_t` (`IsSemimartingale.ae_semimartTraceCovariation_innerSL`).

**Route.** Target 2: each `X_t` is strongly measurable, hence has separable range; the values on the
dense set form a separable set whose closure contains all values and left values by right-continuity
and left limits. Target 3: in coordinates `L^V` is a finite combination of covariations (§8.2),
whose Riemann sums and regularity are those of §8.2; the Cauchy estimate is target 1 applied to the
partition sums and passed to the limit in probability; the increment bound `‖ΔL^V‖ ≤ Δ[X]` is the
case `V = 0` of the comparison, since `‖P_V z‖ ≤ ‖z‖`. Target 5: target 4 with `ℓ_N = L^{V_N}`,
`h = [X]`, `k_N = [X − P_{V_N} X]`, whose almost sure decay on the dense set is target 2; the
defects are antitone in `N`, which gives the almost sure convergence along the whole sequence.
Target 6: approximate `[[X]]` by `L^{V_N}` in variation (target 5), where the Riemann sums converge
(target 3); the error between `Y_{d⁻}(ΔX_d, ΔX_d)` and `Y_{d⁻}(P_V ΔX_d, P_V ΔX_d)` is bounded by
target 1 by `2C(Σ‖ΔX_d‖²)^{1/2}(Σ‖P_{V^⊥}ΔX_d‖²)^{1/2} + CΣ‖P_{V^⊥}ΔX_d‖²`, whose limit involves
`[X − P_V X]_t`, small for large `N`; the Stieltjes integrals converge under convergence in
variation (§8.1). Target 7: both sides of each identity are right-continuous limits in probability
of the same Riemann sums (target 6 and §8.2), hence indistinguishable; monotonicity and jumps pass
from the partition sums and from `L^{V_N}`, whose jumps are `β(P_V ΔX, P_V ΔX)`, through the
convergence in variation. Target 8: `X = fst ∘ (X, Y)` and `Y = snd ∘ (X, Y)`, and `crossBilinFormL`
turns the sums `Σ_d β(ΔX_d, ΔY_d)` into the sums of target 6 for the pair.

*Needs:* §3.1, §§8.1–8.2; GeneralTheoryOfProcesses §0.1, §0.2, §0.3, §1.2, §4.1; Mathlib
`ContinuousLinearMap`, `LinearIsometryEquiv`, `stdOrthonormalBasis`, `OrthonormalBasis`,
`Submodule.starProjection`, `Submodule.HasOrthogonalProjection`, `Metric.infDist`, `WithLp`,
`Filter.limUnder`, `eVariationOn`; Tau Ceti `TauCeti.MeasureTheory.Function.ConvergenceInMeasure`.

**Checks.**

- On ℕ, `⟨β, [[X]]_n⟩ = Σ_{k=1}^n β(ΔX_k, ΔX_k)` and `⟨β, [[X, Y]]_n⟩ = Σ_{k=1}^n β(ΔX_k, ΔY_k)`.
- For `F = ℝ`, `⟨β, [[X]]⟩ = β(1, 1)[X]`.
- Non-example: for `F = ℝ²`, `X = (Z, 0)` with `Z` a real semimartingale and `β(x, y) = x₂y₂`,
  `⟨β, [[X]]⟩ = 0`, while a scalar bracket of the form `‖β‖[X]` would give `[Z]`. The tensor
  quadratic variation sees the direction of the increments.
- For `X` adapted of finite variation, `⟨β, [[X]]_t⟩ = Σ_{s ≤ t} β(ΔX_s, ΔX_s)`.

### 8.5 Brackets of integrals

The brackets of stochastic integrals are integrals against the brackets of the integrators: for the
bilinear form `β(v, v')(x, y) = ⟪B(v, x), B'(v', y)⟫`,
`[∫ B(V, dX), ∫ B'(V', dX)] = ∫ ⟨β(V, V'), d[[X]]⟩` (Métivier 26.11), and for real integrands
`[∫ V dX, ∫ W dY] = ∫ VW d[X, Y]` (Protter II.29). The section proves these identities for locally
bounded integrands, then on the decomposition class of §5.2 and on `L(X)` (§5.3), computes the
predictable quadratic variation of integrals against locally square-integrable martingales, and
the continuous martingale part of an integral, `(∫ B(V, dX))ᶜ = ∫ B(V, dXᶜ)`.

**Targets.**

1. **Increments and Lenglart bounds.** For a control process `A` of `X` and `V` integrable for it,
   `I_b − I_a = ∫ B(1_{(a, b]} V, dX)_b` almost surely for `I = ∫ B(V, dX)`
   (`ae_stochIntegral_sub_eq_stochIntegral_indicator`); for a finite set `D ⊆ [⊥, T]`,
   `0 < ε < ∞` and `η ≥ 0`,
   `P(Σ_{d ∈ D} ‖I_d − I_{d⁻}‖² ≥ ε) ≤ ηP(Ω)/ε + P(A_T ∫_{(⊥, T]} ‖V‖² dA ≥ η)`
   (`measure_le_sum_sq_stochIntegral_le`), and for a semimartingale `Y` indistinguishable from `I`,
   `P([Y]_t ≥ 2ε) ≤ ηP(Ω)/ε + P(A_t ∫_{(⊥, t]} ‖V‖² dA ≥ η)`
   (`IsSemimartingale.measure_le_semimartQuadVariation_le`).
2. **The squared Riemann errors vanish in the limit.** For `U` bounded adapted with càdlàg paths and
   `I = ∫ B(U₋, dX)`, `Σ_{d ∈ πₙ(t)} ‖I_d − I_{d⁻} − B(U_{d⁻}, X_d − X_{d⁻})‖² → 0` in probability
   (`IsSemimartingale.tendstoInMeasure_sum_sq_riemann`,
   `IsSemimartingale.tendsto_measure_le_sum_sq_riemann`).
3. **Continuity and monotone class.** A simple process coincides away from `⊥` with the left-limit
   process of a bounded adapted process with càdlàg paths (`SimpleProcess.exists_leftLimProcess_eq`).
   If `Vₙ → W` pointwise with a bound on every `[⊥, t]` uniform in `n`, then
   `[∫ B(Vₙ, dX), J]_t → [∫ B(W, dX), J]_t` in probability for every semimartingale `J`
   (`IsSemimartingale.tendstoInMeasure_semimartCovariation_semimartIntegral`,
   `IsSemimartingale.semimartCovariation_semimartIntegral_ae_eq_of_tendsto`). An identity
   `[∫ B(V, dX), J]_t = R(V)` which holds for `V = U₋`, `U` bounded adapted càdlàg, with `R`
   additive, continuous under bounded convergence and blind to the value at `⊥`, holds for every
   bounded predictable `V` (`IsSemimartingale.semimartCovariation_ae_eq_of_norm_le`).
4. **Locally bounded integrands, one integrator** (Métivier 26.11). The form `β(v, v')` depends
   continuously on `(v, v')` with `‖β(v, v')‖ ≤ ‖B‖‖v‖‖B'‖‖v'‖`, and `β(V, V')` is integrable
   against `[[X]]` on `(⊥, t]` for locally bounded predictable `V`, `V'`
   (`continuous_bilinFormSpace₂_of_bilinearComp`, `norm_bilinFormSpace₂_of_bilinearComp_le`,
   `integrable_stieltjesMeasureIic_bilinFormSpace₂_of_bilinearComp`). For bounded adapted `U`,
   `U'` with càdlàg paths, `[∫ B(U₋, dX), ∫ B'(U'₋, dX)]_t = ∫_{(⊥, t]} ⟨β(U₋, U'₋), d[[X]]⟩`
   (`IsSemimartingale.ae_semimartCovariation_leftLimProcess_of_norm_le`); for predictable `V`, `V'`
   with paths bounded on every `[⊥, t]`,
   `[∫ B(V, dX), ∫ B'(V', dX)] = ∫ ⟨β(V, V'), d[[X]]⟩` and `[∫ B(V, dX)] = ∫ ⟨β(V, V), d[[X]]⟩` up
   to indistinguishability (`IsSemimartingale.ae_semimartCovariation_semimartIntegral`,
   `IsSemimartingale.semimartCovariation_semimartIntegral_indistinguishable`,
   `IsSemimartingale.semimartQuadVariation_semimartIntegral_indistinguishable`).
5. **Locally bounded integrands, two integrators.** For `X`, `Y` with values in `F`, `F'` and
   locally bounded predictable `V`, `V'`,
   `[∫ B(V, dX), ∫ B'(V', dY)] = ∫ ⟨β(V, V'), d[[X, Y]]⟩` up to indistinguishability, with
   `β(v, v')` now a form on `F × F'`
   (`IsSemimartingale.ae_semimartCovariation_semimartIntegral_cross`,
   `IsSemimartingale.semimartCovariation_semimartIntegral_cross_indistinguishable`). For real
   locally bounded predictable `V`, `W` and `X`, `Y` with values in `F`,
   `[∫ V dX, ∫ W dY] = ∫ VW d[X, Y]` and `[∫ V dX, Y] = ∫ V d[X, Y]` (Protter II.29)
   (`IsSemimartingale.ae_semimartCovariation_semimartIntegral_semimartIntegral_of_bddAbove`,
   `IsSemimartingale.semimartCovariation_semimartIntegral_left_indistinguishable`).
6. **Truncations converge for the quadratic variation.** For an adapted process `Y` of finite
   variation, `[Y]_t ≤ Var(Y, [⊥, t])²` almost surely
   (`HasFiniteVariation.ae_ofReal_semimartQuadVariation_le`). For `V` in the decomposition class
   (§5.2), `[∫ B(V 1_{‖V‖ ≤ n}, dX) − ∫ B(V, dX)]_t → 0` and
   `[∫ B(V 1_{‖V‖ ≤ n}, dX)]_t → [∫ B(V, dX)]_t` in probability
   (`IsSemimartingale.tendstoInMeasure_semimartQuadVariation_truncation`,
   `IsSemimartingale.tendstoInMeasure_semimartQuadVariation_semimartIntegral_truncation`); `‖V‖` is
   in the decomposition class with `V` (`IsDecompositionIntegrable.norm`).
7. **Real integrands in `L(X)`** (Protter, Theorem II.29 for left-continuous adapted integrands,
   extended to predictable integrands in Chapter IV). For real `V ∈ L(X)`, almost surely
   `[∫ V dX]_t = ∫_{(⊥, t]} V² d[X]`, in particular `∫_{(⊥, t]} V² d[X] < ∞`
   (`IsSemimartingale.ae_ofReal_semimartQuadVariation_semimartIntegral`). For `X`, `Y` with values
   in `F`, real `V ∈ L(X)` and `W ∈ L(Y)`, almost surely `VW` is integrable against `|d[X, Y]|` on
   `(⊥, t]` and `[∫ V dX, ∫ W dY]_t = ∫_{(⊥, t]} VW d[X, Y]`
   (`IsSemimartingale.ae_semimartCovariation_semimartIntegral_semimartIntegral`), and `V` is
   integrable against `|d[X, Y]|` with `[∫ V dX, Y]_t = ∫_{(⊥, t]} V d[X, Y]`
   (`IsSemimartingale.ae_semimartCovariation_semimartIntegral_left_of_isSemimartIntegrable`).
8. **Vector integrands.** For `V`, `V'` in the decomposition class of `X`,
   `[∫ B(V, dX), ∫ B'(V', dX)]_t = ∫_{(⊥, t]} ⟨β(V, V'), d[[X]]⟩` almost surely
   (`IsSemimartingale.ae_semimartCovariation_semimartIntegral_of_isDecompositionIntegrable`). For
   `V ∈ L(X)` for `B` and `V' ∈ L(X)` for `B'`, with the bounded normalizations
   `Z = ∫ B((1 + ‖V‖)⁻¹V, dX)` and `Z' = ∫ B'((1 + ‖V'‖)⁻¹V', dX)`, almost surely
   `(1 + ‖V‖)(1 + ‖V'‖)` is integrable against `|d[Z, Z']|` on `(⊥, t]` and
   `[∫ B(V, dX), ∫ B'(V', dX)]_t = ∫_{(⊥, t]} (1 + ‖V‖)(1 + ‖V'‖) d[Z, Z']`
   (`IsSemimartIntegrable.ae_semimartCovariation_semimartIntegral_normalize`); outside the
   decomposition class, `⟨β(V, V'), d[[X]]⟩` need not be integrable against `|d[[X]]|`.
9. **Predictable quadratic variation of integrals on `L²_loc(N)`.** Let `N` be an adapted locally
   square-integrable martingale with càdlàg paths and `V` predictable with almost surely
   `∫_{(⊥, t]} ‖V‖² d⟨N⟩ < ∞` for every `t`. Then `V ∈ L(N)` for every `B` (§5.4) and
   `∫ B(V, dN)` is a locally square-integrable martingale
   (`IsLocallySquareIntegrable.isSemimartIntegrable_of_lintegral_predQuadVariation_ne_top`); if
   `‖B(v, x)‖ = ‖v‖‖x‖`, almost surely `⟨∫ B(V, dN)⟩_t = ∫_{(⊥, t]} ‖V‖² d⟨N⟩` for all `t`
   (`IsLocallySquareIntegrable.ae_ofReal_predQuadVariation_semimartIntegral`), in particular
   `⟨∫ V dN⟩ = ∫ V² d⟨N⟩` for real `V` (`IsLocallySquareIntegrable.predQuadVariation_semimartIntegral`);
   for bounded predictable `W`, `⟨∫ B(W, dN)⟩_t ≤ 2‖B‖² ∫_{(⊥, t]} ‖W‖² d⟨N⟩`
   (`IsLocallySquareIntegrable.ae_ofReal_predQuadVariation_semimartIntegral_le`).
10. **Continuous part of an integral** (Jacod–Shiryaev I.4.52). For real `V ∈ L(X)`, `V ∈ L(Xᶜ)`
    and `(∫ V dX)ᶜ = ∫ V dXᶜ` up to indistinguishability
    (`IsSemimartIntegrable.semimartContinuousPart_semimartIntegral`). For a predictable `U` bounded
    by `C`: the integral against a square-integrable `M` is a square-integrable martingale of norm
    at most `‖B‖C‖M‖` (`IsSquareIntegrable.exists_stochIntegral_norm_le`); against a
    square-integrable martingale of finite variation, it is purely discontinuous
    (`IsSquareIntegrable.mem_discontinuousSquareIntegrable_of_hasFiniteVariation`); against a purely
    discontinuous `K ∈ ℳ²`, it is purely discontinuous
    (`IsSquareIntegrable.isPurelyDiscontinuous_of_stochIntegral`); against a locally
    square-integrable `N` with `Nᶜ = 0`, its continuous part is `0`
    (`IsLocallySquareIntegrable.isLocalContinuousPart_zero_of_stochIntegral`); against a
    semimartingale `Z` with `Zᶜ = 0`, `(∫ B(U, dZ))ᶜ = 0`
    (`IsSemimartingale.semimartContinuousPart_semimartIntegral_eq_zero`); and
    `(∫ B(U, dX))ᶜ = ∫ B(U, dXᶜ)` (`IsSemimartingale.semimartContinuousPart_semimartIntegral_of_norm_le`).
    For `V ∈ L(X)` for `B`, `V ∈ L(Xᶜ)` and `(∫ B(V, dX))ᶜ = ∫ B(V, dXᶜ)` up to indistinguishability
    (`IsSemimartIntegrable.semimartContinuousPart_semimartIntegral_bilin`).

**Route.** Target 2: the errors are the increments on the partition of the integral of
`1_{(⊥, t]}(U₋ − U_{leftStep Dₙ ·})`, whose integrands tend to `0` boundedly; the Lenglart bound of
target 1 concludes. Target 4: for `U₋`, `U'₋`, both sides are limits of Riemann sums:
`Σ_d ⟪ΔI_d, ΔI'_d⟫ → [I, I']_t` (§8.2) and
`Σ_d ⟪B(U_{d⁻}, ΔX_d), B'(U'_{d⁻}, ΔX_d)⟫ = Σ_d β(U_{d⁻}, U'_{d⁻})(ΔX_d, ΔX_d) → ∫ ⟨β(U₋, U'₋), d[[X]]⟩`
(§8.4); their difference vanishes by target 2 and Cauchy–Schwarz. A monotone class argument (target
3), first in `V`, then in `V'`, extends the identity to bounded predictable integrands, using
additivity of the covariation, its continuity under bounded convergence (Kunita–Watanabe of §8.2 and
the Lenglart bound) and dominated convergence for the Stieltjes integral; truncation gives the
locally bounded case. Target 5: the pair `(X, Y)` is a semimartingale in `F ×₂ F'`,
`∫ B(V, dX) = ∫ B̃(V, d(X, Y))` with `B̃(v, z) = B(v, z.1)`, and target 4 for the pair, read through
`crossBilinFormL`; the real case uses `β(v, w) = vw⟪·, ·⟫` and `⟨⟪·, ·⟫, [[X, Y]]⟩ = [X, Y]` (§8.4),
and `[∫ V dX, Y]` is the case `W = 1`, since `∫ 1 dY = Y − Y_⊥`. Target 6: for a decomposition
`X = X_⊥ + N + A` from the definition of the decomposition class and `Wₙ = V 1_{‖V‖ ≤ n} − V`, the
difference of the integrals is `∫ B(Wₙ, dN) + ∫ B(Wₙ, dA)`; the first quadratic variation vanishes
by the Lenglart bound for the control process of `N` of §4.2, the second is at most
`(‖B‖ ∫ ‖Wₙ‖ d|A|)²`, which vanishes by dominated convergence. Target 7: Mémin's theorem (§5.5)
reduces `L(X)` to the decomposition class for real integrands; the identity holds for the
truncations (target 5), the left-hand sides converge by target 6 and §8.2, and the right-hand sides
by monotone and dominated convergence, with the integrability from the Kunita–Watanabe inequality
for measures (§8.2). Target 8: the same with `|d[[X]]| ≤ d[X]` (§8.4) for vector integrands in the
decomposition class; for `V ∈ L(X)`, the real case for the integrands `1 + ‖V‖`, `1 + ‖V'‖` against
`Z`, `Z'` and the identity `∫ B(V, dX) = ∫ (1 + ‖V‖) dZ` (§7.3). Target 9: the integrability is the
integrability against locally square-integrable martingales of §5.4 with the weighted Bessel
inequality of §5.2; for the identity, by associativity the integral of `V 1_{‖V‖ ≤ n}` against `N`
is the integral of `1_{‖V‖ ≤ n}` against `Y = ∫ B(V, dN)`, and the bounded case (§5.2) computes its
predictable quadratic variation as `∫ ‖V‖² 1_{‖V‖ ≤ n} d⟨N⟩` and as `∫ 1_{‖V‖ ≤ n} d⟨Y⟩`; monotone
convergence concludes. Target 10, real case: `∫ V dXᶜ` is a locally square-integrable martingale
without jumps, since `∫ V² d⟨Xᶜ⟩ ≤ ∫ V² d[X] < ∞` (§8.3 target 9 and target 7), hence its own
continuous part; the rest `R = ∫ V d(X − Xᶜ)` has `[R] = ∫ V² d[X − Xᶜ] = Σ V²‖ΔX‖² = Σ‖ΔR‖²`, hence
no continuous part (§8.3). Vector case: `K` is an `ℳ²`-limit of martingales of finite variation
(§8.3), whose integrals are purely discontinuous and converge by the isometric bound; the purely
discontinuous martingales form a closed subspace; localization and a decomposition of `Z` give the
semimartingale case; for general `V`, the normalization `U = (1 + ‖V‖)⁻¹V`, the real case for
`1 + ‖V‖` against `∫ B(U, dX)`, and associativity.

*Needs:* §2.2, §2.3, §2.4, §2.6, §§4.1–4.5, §4.7, §§5.1–5.5, §7.3, §7.4, §§8.1–8.4;
GeneralTheoryOfProcesses §0.3, §1.2, §1.12, §2.5, §2.6, §4.1, §4.2, §4.3; Mathlib `innerSL`,
`ContinuousLinearMap.bilinearComp`, `TendstoInMeasure`; Tau Ceti
`TauCeti.MeasureTheory.Function.ConvergenceInMeasure`.

**Checks.**

- On ℕ, `∫ B(V, dX)` has increments `B(V_k, ΔX_k)`, and
  `[∫ B(V, dX), ∫ B'(V', dX)]_n = Σ_{k=1}^n ⟪B(V_k, ΔX_k), B'(V'_k, ΔX_k)⟫ = Σ_{k=1}^n β(V_k, V'_k)(ΔX_k, ΔX_k)`,
  the discrete form of target 4.
- `V = 1` real: `∫ 1 dX = X − X_⊥` and target 7 gives `[X − X_⊥] = [X]`.
- Non-example: for `F = ℝ²`, `X = (Z, 0)`, `E = ℝ²`, `B` the inner product and `V = v` constant,
  `[∫ ⟪v, dX⟫] = v₁²[Z]`, not `‖v‖²[X] = ‖v‖²[Z]`: the bracket of a vector integral is not a
  scalar integral against `[X]`.
- For the compensated Poisson process `M_t = N_t − λt` on ℝ≥0 and real predictable `V` with
  `∫_0^t V_s² ds < ∞`, target 9 gives `⟨∫ V dM⟩_t = λ∫_0^t V_s² ds`, and target 10 gives
  `(∫ V dM)ᶜ = 0` since `Mᶜ = 0` (§8.3).

## Layer 9: Itô's formula

This layer proves Itô's formula for semimartingales on a general time index with values in `ℝ`, in
a finite-dimensional inner product space and in a Hilbert space, for every function of class `C²`,
together with the jump terms, and deduces that a `C²` function of a semimartingale is a
semimartingale. All proofs follow the same route: a second-order Taylor expansion along the
deterministic partitions `πₙ(t)` of Layer 8, whose first-order and remainder parts converge for
every `C²` function (§9.1), and whose second-order part is identified with an integral against
`[X]`, the covariations `[X^i, X^j]` or the tensor quadratic variation `[[X]]`. Standing
assumptions are those of Layer 8. On ℕ every formula reduces to a telescoping identity.

For `f : F → ℝ` of class `C²`, write `Df` and `D²f` for its first two Fréchet derivatives and
`r_f(a, b) = f(b) − f(a) − Df(a)(b − a) − ½D²f(a)(b − a, b − a)` for its second-order Taylor
remainder.

### 9.1 Real semimartingales

This section contains the parts of the proof common to all value spaces, then Itô's formula for real
semimartingales (Métivier 27.1).

**Targets.**

1. **Taylor estimates.** For `F` a real normed space and `f : F → ℝ` of class `C²`, the remainder
   `r_f` is continuous on `F × F` (`ContDiff.continuous_taylorRemainder_fderiv`) and
   `o(‖b − a‖²)` uniformly on compact sets: for `K` compact and `ε > 0` there is `δ > 0` with
   `|r_f(a, b)| ≤ ε‖b − a‖²` for `a ∈ K` and `‖b − a‖ ≤ δ`
   (`ContDiff.exists_norm_taylor_remainder_le`, `ContDiff.norm_taylorRemainder_fderiv_le`).
2. **Integrands `g(X₋)`.** For `g : F → E` continuous, `g(X₋) ∈ L(X)` for every `B`, and its
   integral is indistinguishable from the control-process integral
   (`IsSemimartingale.semimartIntegral_comp_leftLimProcess`).
3. **Taylor expansion along partitions.** For `f : F → ℝ` of class `C²` and `t`, almost surely
   `Σ_{s ≤ t} |r_f(X_{s−}, X_s)| < ∞`, and
   `Σ_{d ∈ πₙ(t)} D²f(X_{d⁻})(X_d − X_{d⁻}, X_d − X_{d⁻}) → 2(f(X_t) − f(X_⊥) − ∫_{(⊥, t]} Df(X₋) dX − Σ_{s ≤ t} r_f(X_{s−}, X_s))`
   in probability.
4. **Itô's formula for real semimartingales** (Métivier 27.1). For a real semimartingale `X` and
   `f : ℝ → ℝ` of class `C²`, almost surely, for all `t`,
   `f(X_t) = f(X_⊥) + ∫_{(⊥, t]} f'(X₋) dX + ½∫_{(⊥, t]} f''(X_{s−}) d[X]_s + Σ_{s ≤ t} (f(X_s) − f(X_{s−}) − f'(X_{s−})ΔX_s − ½f''(X_{s−})ΔX_s²)`,
   where `d[X]` is the Stieltjes measure of the nondecreasing path of `[X]`
   (GeneralTheoryOfProcesses §0.3) and the series converges absolutely; at a fixed time
   (`IsSemimartingale.ae_itoFormula`) and for all times at once
   (`IsSemimartingale.ae_itoFormula_forall`). The integral of `Df(X₋)` with the evaluation pairing
   is the integral of `f'(X₋)` (`IsSemimartingale.ae_semimartIntegral_fderiv_comp_leftLimProcess`),
   and `D²f(x)(1, 1) = f''(x)` (`ContDiff.fderiv_fderiv_apply_one_one`).

**Route.** Target 3: on each cell,
`f(X_d) − f(X_{d⁻}) = Df(X_{d⁻})ΔX_d + ½D²f(X_{d⁻})(ΔX_d, ΔX_d) + r_f(X_{d⁻}, X_d)`, and the sums
telescope to `f(X_t) − f(X_⊥)`. The first-order sums converge in probability to `∫ Df(X₋) dX` (§8.1,
with `Y = Df(X)`). Every subsequence has a further subsequence along which the sums of squared
increments converge almost surely (§8.2), hence stay bounded, and along which the remainder sums
converge almost surely to `Σ_{s ≤ t} r_f(X_{s−}, X_s)` by the pathwise theorem of §8.1 with target
1; so the remainder sums converge in probability. The second-order sums converge to the remaining
term. Target 4: for `F = ℝ`, `D²f(X_{d⁻})(ΔX_d, ΔX_d) = f''(X_{d⁻})ΔX_d²`, and these sums converge
to `∫ f''(X₋) d[X]` by the second-order Riemann sums of §8.2 with `W = f''(X)`; uniqueness of limits
in probability gives the formula at a fixed time. For all times at once: both sides are
right-continuous in `t` (the integral and `[X]` are càdlàg, the series is right-continuous by §8.1),
and they agree almost surely at the countably many points of the dense set.

*Needs:* §§4.3–4.4, §5.3, §§8.1–8.2; GeneralTheoryOfProcesses §0.1, §0.3, §1.2, §4.1; Mathlib
`ContDiff`, `fderiv`, `deriv`, `ContinuousLinearMap.apply`, `tendstoInMeasure_ae_unique`; Tau Ceti
`TauCeti.MeasureTheory.Function.ConvergenceInMeasure`.

**Checks.**

- On ℕ, `X_{k−} = X_{k−1}`, `∫ f'(X₋) dX` at `n` is `Σ_{k=1}^n f'(X_{k−1})ΔX_k` and
  `½∫ f''(X₋) d[X] = ½Σ_{k=1}^n f''(X_{k−1})ΔX_k²` (§8.2), and the jump term at `k` is
  `f(X_k) − f(X_{k−1}) − f'(X_{k−1})ΔX_k − ½f''(X_{k−1})ΔX_k²` (it vanishes at `k = 0`, where
  `ΔX_0 = 0`). The formula is the telescoping identity
  `f(X_n) = f(X_0) + Σ_{k=1}^n (f(X_k) − f(X_{k−1}))`.
- `f(x) = x²`: `r_f = 0` and the formula is `X_t² = X_⊥² + 2∫ X₋ dX + [X]_t`, the definition of
  `[X]` (§8.2).
- `f` affine, `f(x) = a + bx`: the formula is `f(X_t) = f(X_⊥) + b(X_t − X_⊥)`.

### 9.2 Finite dimension

**Targets.**

1. **Itô's formula in finite dimension** (Métivier 27.1). Let `F` be a finite-dimensional real inner
   product space with an orthonormal basis `(b_i)_{i ∈ κ}`, `X^i = ⟪b_i, X⟫`, and `f : F → ℝ` of
   class `C²`. Almost surely, for all `t`,
   `f(X_t) = f(X_⊥) + ∫_{(⊥, t]} Df(X₋) dX + ½Σ_{i,j} ∫_{(⊥, t]} D²f(X₋)(b_i, b_j) d[X^i, X^j] + Σ_{s ≤ t} (f(X_s) − f(X_{s−}) − Df(X_{s−})ΔX_s − ½D²f(X_{s−})(ΔX_s, ΔX_s))`,
   where `d[X^i, X^j]` is the Stieltjes measure of the path of `[X^i, X^j]`, of locally bounded
   variation (§8.2); at a fixed time (`IsSemimartingale.ae_itoFormula_of_orthonormalBasis`) and for
   all times at once (`IsSemimartingale.ae_itoFormula_of_orthonormalBasis_forall`).

**Route.** §9.1 target 3, with
`D²f(x)(v, v) = Σ_{i,j} ⟪b_i, v⟫⟪b_j, v⟫ D²f(x)(b_i, b_j)` and the second-order Riemann sums of §8.2
for the real semimartingales `X^i`, `X^j` and `W = D²f(X)(b_i, b_j)`; all times at once as in §9.1.

*Needs:* §8.2, §9.1; Mathlib `OrthonormalBasis`, `ContDiff`, `fderiv`.

**Checks.**

- `F = ℝ`, `b = (1)`: the formula is that of §9.1.
- `f = ‖·‖²`: `D²f = 2⟪·, ·⟫`, `r_f = 0`, and the formula gives `[X] = Σ_i [X^i]`.

### 9.3 Hilbert spaces

**Targets.**

1. **Itô's formula in a Hilbert space** (Métivier 27.2). For `f : F → ℝ` of class `C²`, with no
   assumption on `D²f` beyond its continuity, almost surely, for all `t`,
   `f(X_t) = f(X_⊥) + ∫_{(⊥, t]} Df(X₋) dX + ½∫_{(⊥, t]} ⟨D²f(X₋), d[[X]]⟩ + Σ_{s ≤ t} (f(X_s) − f(X_{s−}) − Df(X_{s−})ΔX_s − ½D²f(X_{s−})(ΔX_s, ΔX_s))`,
   where `[[X]]` is the tensor quadratic variation of §8.4 and `D²f(X₋)` is read in
   `BilinFormSpace F`; at a fixed time (`IsSemimartingale.ae_itoFormula_hilbert`) and for all times
   at once (`IsSemimartingale.ae_itoFormula_hilbert_forall`), with the same statements for the
   control-process integral (`IsSemimartingale.ae_itoFormula_hilbert_stochIntegral`,
   `IsSemimartingale.ae_itoFormula_hilbert_forall_stochIntegral`).

**Route.** §9.1 target 3, with the Riemann sums against `[[X]]` of §8.4 for the adapted càdlàg
process `D²f(X)` with values in `BilinFormSpace F`; all times at once as in §9.1, the term
`∫ ⟨D²f(X₋), d[[X]]⟩` being right-continuous since `[[X]]` has right-continuous paths of locally
bounded variation.

*Needs:* §8.4, §9.1; Mathlib `ContDiff`, `fderiv`.

**Checks.**

- `f = ‖·‖²`: `D²f = 2⟪·, ·⟫`, `r_f = 0`, and with `⟨⟪·, ·⟫, [[X]]⟩ = [X]` (§8.4) the formula is the
  definition of `[X]`. This is the case excluded by a Hilbert–Schmidt tensor quadratic variation.
- For `F` finite-dimensional, the formula agrees with §9.2 through
  `⟨β, [[X]]⟩ = Σ_{i,j} β(b_i, b_j)[X^i, X^j]` (§8.4).
- On ℕ the formula is the telescoping identity, as in §9.1, with
  `½∫ ⟨D²f(X₋), d[[X]]⟩_n = ½Σ_{k=1}^n D²f(X_{k−1})(ΔX_k, ΔX_k)`.

### 9.4 Functions of class C² of semimartingales

**Targets.**

1. **`f(X)` is a semimartingale.** For `f : F → ℝ` of class `C²`, `f(X)` is a semimartingale
   (`IsSemimartingale.isSemimartingale_comp`); in particular `‖X‖²` is one.

**Route.** By §9.3, `f(X) = ∫ Df(X₋) dX + A` with
`A_t = f(X_⊥) + ½∫_{(⊥, t]} ⟨D²f(X₋), d[[X]]⟩ + Σ_{s ≤ t} r_f(X_{s−}, X_s)`. The integral of the
left-limit process `Df(X)₋` is indistinguishable from a semimartingale (§8.1). `A` is adapted and
càdlàg, and its paths almost surely have locally bounded variation: the Stieltjes integral against a
path of locally bounded variation has locally bounded variation, and so do the partial sums of the
absolutely summable jump terms (§8.1); hence `A` is a semimartingale (§8.1).

*Needs:* §3.1, §8.1, §9.3; Mathlib `ContDiff`.

**Checks.**

- On ℕ every adapted process is a semimartingale (§3.1), in agreement with the theorem.
- `f = ‖·‖²` gives `‖X‖² = ‖X_⊥‖² + 2∫⟪X₋, dX⟫ + [X]`, a semimartingale plus an adapted
  nondecreasing process.

## Scope and ownership

This roadmap owns stochastic integration against semimartingales on a time set of the conventions
of GeneralTheoryOfProcesses. That covers the martingale-transform properties of the elementary
integral and the density of simple processes, square-integrable martingales with Hilbert values
and their predictable brackets, the isometric integral, the structure of square-integrable
martingales, semimartingales and special semimartingales, control processes and the integral of
locally bounded processes, the Émery topology, the class `L(X)` and the integral on it,
σ-martingales, the Bichteler–Dellacherie theorem with its consequences, the maximality of
`L(X)`, quadratic variations and covariations including the tensor quadratic variation, brackets
of integrals, and Itô's formula with its consequence that `C²` functions of semimartingales are
semimartingales.

[GeneralTheoryOfProcesses](../GeneralTheoryOfProcesses/README.md) owns all the theory of
processes that is not integration: σ-algebras, random times, section theorems, simple processes
and their elementary integral, martingales, quasimartingales, localization, Doob–Meyer,
compensators, the pathwise Stieltjes integral and the decomposition of local martingales.
[StochasticCalculus](../StochasticCalculus/README.md) owns Brownian motion and its Itô integral
(identified with the integral of this roadmap), continuous local martingales and their
Burkholder–Davis–Gundy inequalities, Stratonovich integrals, stochastic exponentials, the Lévy
characterization, Girsanov's theorem, stochastic differential equations and diffusions. Its
general integration sections are the time-`ℝ≥0` case of this roadmap.
[LevyProcesses](../LevyProcesses/README.md) owns Lévy processes; it states nothing about
semimartingales or stochastic integrals. Integrands and integrators with values in Banach spaces beyond the
Hilbert case (martingale type 2, UMD spaces, γ-radonifying norms) are outside this roadmap.

## Exact supplier contracts

The [Lake manifest](../../lake-manifest.json) specifies the dependencies used by the suggested
Lean statements.

### From GeneralTheoryOfProcesses

Every section cites the sections of GeneralTheoryOfProcesses it uses. The main inputs are the
following. The conventions and time sets (Layer 0). The predictable σ-algebra, predictable and
totally inaccessible times, the exhaustion of jumps and the section theorems (§§1.2–1.11). Simple
processes and the elementary integral `V ●[B] X` (§1.12). Optional sampling, uniform integrability,
localization, local martingales, the predicates `IsSquareIntegrable` and
`IsLocallySquareIntegrable`, and classes D and DL (Layer 2). The Doob–Meyer decomposition, its
uniqueness and the Doléans measure of an increasing process (Layer 3). Processes of finite
variation, the Stieltjes integral process, martingales at predictable times, compensators with
their jumps, and the decomposition of local martingales (Layer 4).

### From Mathlib

Conditional expectations and the bilinear pull-out
(`MeasureTheory.condExp_bilin_of_stronglyMeasurable_left`), `Lᵖ` spaces and their completeness
(`MeasureTheory.Lp`), trimmed measures, Hilbert spaces, orthogonal projections and Hilbert bases
(`Submodule.orthogonal`, `HilbertBasis`), continuous bilinear maps (`ContinuousLinearMap.bilinearComp`,
`innerSL`), convergence in measure (`MeasureTheory.TendstoInMeasure`), uniform convergence on
sets, functions of bounded variation (`eVariationOn`, `LocallyBoundedVariationOn`), the
Fréchet derivatives of `C²` functions (`ContDiff`, `fderiv`) and Taylor's formula, and the
Radon–Nikodym derivative of measures.

### From Tau Ceti

Convergence in measure (`TauCeti.MeasureTheory.Function.ConvergenceInMeasure`), the orthogonality of
martingale increments in the form of quadratic sums (`TauCeti.Probability.Martingale.QuadraticSums`,
`MeasureTheory.Martingale.integral_sum_sq_sub`), dominated local martingales
(`TauCeti.Probability.Martingale.Local.Dominated`), the predictable σ-algebra and the density of
elementary indicators in `L²` (`TauCeti.Probability.Process.Predictable.Basic`,
`TauCeti.Probability.Process.ElementaryDensity`), and the finance strategies
`TauCeti.Finance.simpleHolding` and `TauCeti.Finance.simpleGains`, which agree with the simple
processes of GeneralTheoryOfProcesses §1.12 on grids. §1.1 replaces Tau Ceti's
`TauCeti.ElementaryIntegrand` (`TauCeti.Probability.StochasticIntegral.Elementary`) by simple
processes and restates its Brownian users (`TauCeti.Probability.BrownianMotion.Integral.Simple`,
`TauCeti.Probability.BrownianMotion.Integral.Ito.Basic`,
`TauCeti.Probability.BrownianMotion.Integral.Ito.Isometry`,
`TauCeti.Probability.BrownianMotion.Integral.Ito.L2`).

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
| §1.1 | `BrownianMotion/StochasticIntegral/ElementaryIntegral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.1 | `BrownianMotion/StochasticIntegral/MartingaleTransform.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.1 | `BrownianMotion/StochasticIntegral/ElementaryIntegralJump.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.1 | `BrownianMotion/FiniteVariation/SimpleProcess.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §1.2 | `BrownianMotion/SquareIntegrable/Density.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.1 | `BrownianMotion/StochasticIntegral/SquareIntegrable.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by Etienne Marion, Yongxi Lin |
| §2.1 | `BrownianMotion/Auxiliary/AEEq.lean` | redo from the mathematics | Etienne Marion |
| §2.1 | `BrownianMotion/Auxiliary/Adapted.lean` (`AEStronglyAdapted`) | redo from the mathematics | Yongxi Lin, Etienne Marion, Rémy Degenne |
| §2.2 | `BrownianMotion/StochasticIntegral/QuadraticVariation.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne, with code by Etienne Marion |
| §2.2 | `BrownianMotion/SquareIntegrable/QuadVariationHilbert.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.2 | `BrownianMotion/SquareIntegrable/Covariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.2 | `BrownianMotion/SquareIntegrable/Stopping.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.2 | `BrownianMotion/SquareIntegrable/KunitaWatanabe.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.3 | `BrownianMotion/StochasticIntegral/L2M.lean` | copy (© 2025 Rémy Degenne) | Rémy Degenne |
| §2.3 | `BrownianMotion/SquareIntegrable/IsometricIntegral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.3 | `BrownianMotion/SquareIntegrable/IntegralStopping.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.4 | `BrownianMotion/StochasticIntegral/ContinuousSquareIntegrable.lean` | redo from the mathematics | Etienne Marion |
| §2.4 | `BrownianMotion/MartingaleStructure/Orthogonality.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.5 | `BrownianMotion/MartingaleStructure/PredictableJump.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.5 | `BrownianMotion/MartingaleStructure/PredictableJumpPart.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.6 | `BrownianMotion/MartingaleStructure/MaximalInequality.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.6 | `BrownianMotion/MartingaleStructure/QuadraticVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.6 | `BrownianMotion/MartingaleStructure/Local.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §2.6 | `BrownianMotion/MartingaleStructure/LocalQuadVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `BrownianMotion/Semimartingale/Basic.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.1 | `BrownianMotion/Semimartingale/Stability.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.2 | `BrownianMotion/Semimartingale/Special.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.2 | `BrownianMotion/Semimartingale/Canonical.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §3.3 | `BrownianMotion/SemimartingaleIntegral/StoppedProcessBefore.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.1 | `BrownianMotion/Integral/ControlProcess.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.1 | `BrownianMotion/Integral/ControlMeasure.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.1 | `BrownianMotion/Integral/ControlFiniteVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.2 | `BrownianMotion/SemimartingaleIntegral/MartingaleControl.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.2 | `BrownianMotion/SemimartingaleIntegral/SemimartingaleControl.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.3 | `BrownianMotion/Integral/Construction.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.3 | `BrownianMotion/Integral/Induction.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.3 | `BrownianMotion/Integral/Properties.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/Integral/Jump.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/Integral/Stopping.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/Integral/Linearity.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/Integral/Associativity.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.4 | `BrownianMotion/Integral/FiniteVariationIntegral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.5 | `BrownianMotion/Integral/Lenglart.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.5 | `BrownianMotion/SemimartingaleIntegral/Domination.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.5 | `BrownianMotion/SemimartingaleIntegral/Modification.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.6 | `BrownianMotion/Integral/Characterization.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.7 | `BrownianMotion/SemimartingaleIntegral/SquareIntegrable.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.7 | `BrownianMotion/SemimartingaleIntegral/IsSemimartingale.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §4.7 | `BrownianMotion/SemimartingaleIntegral/Main.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.1 | `BrownianMotion/SemimartingaleIntegral/Emery.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.2 | `BrownianMotion/SemimartingaleIntegral/MaximalClass.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.2 | `BrownianMotion/SemimartingaleIntegral/IntegralQuadVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.2 | `BrownianMotion/SemimartingaleIntegral/WeightedBessel.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.2 | `BrownianMotion/SemimartingaleIntegral/Properties.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.3 | `BrownianMotion/SemimartingaleIntegral/Integral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.4 | `BrownianMotion/SemimartingaleIntegral/IntegralProperties.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.5 | `BrownianMotion/SemimartingaleIntegral/MeminHilbert.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.5 | `BrownianMotion/SemimartingaleIntegral/Memin.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §5.6 | `BrownianMotion/SemimartingaleIntegral/LocalMartingale.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.1 | `BrownianMotion/BichtelerDellacherie/GoodIntegrator.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.1 | `BrownianMotion/Auxiliary/MeasureTheory.lean` (`Measure.AbsolutelyContinuous.exists_pos_measure_lt`) | redo from the mathematics | Etienne Marion, Francesco Chotuck, Rémy Degenne |
| §6.2 | `BrownianMotion/BichtelerDellacherie/Grid.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.2 | `BrownianMotion/BichtelerDellacherie/Approximation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.2 | `BrownianMotion/BichtelerDellacherie/MeanVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.2 | `BrownianMotion/BichtelerDellacherie/ConvexCombination.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.3 | `BrownianMotion/HilbertSemimartingale/Quasimartingale.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.3 | `BrownianMotion/HilbertSemimartingale/Domination.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.3 | `BrownianMotion/HilbertSemimartingale/StoppedValue.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.3 | `BrownianMotion/HilbertSemimartingale/Decomposition.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.3 | `BrownianMotion/Semimartingale/QuasimartingaleSemimartingale.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.4 | `BrownianMotion/BichtelerDellacherie/Main.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.4 | `BrownianMotion/BichtelerDellacherie/Theorem.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.4 | `BrownianMotion/BichtelerDellacherie/FiniteDimensional.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.5 | `BrownianMotion/BichtelerDellacherie/Corollaries.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.6 | `BrownianMotion/HilbertSemimartingale/Control.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.6 | `BrownianMotion/HilbertSemimartingale/Counterexample.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §6.7 | `BrownianMotion/BichtelerDellacherie/Corollaries.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §7.1 | `BrownianMotion/SemimartingaleIntegral/ChangeOfFiltration.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §7.1 | `BrownianMotion/SemimartingaleIntegral/ChangeOfMeasure.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §7.2 | `BrownianMotion/SemimartingaleIntegral/EmeryCompleteness.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §7.3 | `BrownianMotion/SemimartingaleIntegral/ControlClass.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §7.3 | `BrownianMotion/SemimartingaleIntegral/MeminVector.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §7.4 | `BrownianMotion/SemimartingaleIntegral/Decomposition.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §7.5 | `BrownianMotion/SemimartingaleIntegral/Characterization.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §7.6 | `BrownianMotion/SemimartingaleIntegral/Closedness.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.1 | `BrownianMotion/Ito/Pathwise.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.1 | `BrownianMotion/Ito/RiemannSum.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.1 | `BrownianMotion/Ito/SecondOrder.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.1 | `BrownianMotion/Ito/FunctionSemimartingale.lean` (all but `isSemimartingale_comp`) | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.1 | `BrownianMotion/SemimartingaleIntegral/Characterization.lean` (the Riemann sums) | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.2 | `BrownianMotion/Ito/QuadVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.2 | `BrownianMotion/Ito/Covariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.3 | `BrownianMotion/Ito/QuadVariationMartingale.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.3 | `BrownianMotion/Ito/ContinuousPart.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.3 | `BrownianMotion/Ito/JumpDecomposition.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.4 | `BrownianMotion/Ito/TraceQuadVariation.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.4 | `BrownianMotion/SemimartingaleIntegral/CrossBracket.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.5 | `BrownianMotion/SemimartingaleIntegral/Bracket.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.5 | `BrownianMotion/SemimartingaleIntegral/BracketUnbounded.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.5 | `BrownianMotion/SemimartingaleIntegral/PredQuadVariationIntegral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.5 | `BrownianMotion/SemimartingaleIntegral/ContinuousPartIntegral.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.5 | `BrownianMotion/SemimartingaleIntegral/ContinuousPartVector.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §8.5 | `BrownianMotion/SemimartingaleIntegral/MeminVector.lean` (the bracket of the normalized integral) | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §9.1 | `BrownianMotion/Ito/FormulaPreliminaries.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §9.1 | `BrownianMotion/Ito/Formula.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §9.2 | `BrownianMotion/Ito/FormulaFiniteDim.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §9.3 | `BrownianMotion/Ito/FormulaTrace.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |
| §9.4 | `BrownianMotion/Ito/FunctionSemimartingale.lean` | copy (© 2026 Rémy Degenne) | Rémy Degenne |

## References

- M. Métivier, *Semimartingales: a Course on Stochastic Processes*, de Gruyter Studies in
  Mathematics 2, 1982.
- M. Métivier and J. Pellaumail, *Stochastic Integration*, Academic Press, 1980.
- S. He, J. Wang and J. Yan, *Semimartingale Theory and Stochastic Calculus*, Science Press and
  CRC Press, 1992.
- J. Jacod and A. N. Shiryaev, *Limit Theorems for Stochastic Processes*, second edition,
  Springer, 2003.
- P. Protter, *Stochastic Integration and Differential Equations*, second edition, Springer, 2005.
- C. Dellacherie and P.-A. Meyer, *Probabilities and Potential*, B (Chapters V–VIII),
  North-Holland, 1982.
- M. Émery, Une topologie sur l'espace des semimartingales, *Séminaire de Probabilités XIII*,
  Lecture Notes in Mathematics 721, Springer, 1979.
- M. Émery, Compensation de processus à variation finie non localement intégrables, *Séminaire de
  Probabilités XIV*, Lecture Notes in Mathematics 784, Springer, 1980.
- J. Mémin, Espaces de semi martingales et changement de probabilité, *Zeitschrift für
  Wahrscheinlichkeitstheorie und verwandte Gebiete* 52, 1980.
- J. Jacod, Intégrales stochastiques par rapport à une semimartingale vectorielle et changements
  de filtration, *Séminaire de Probabilités XIV*, Lecture Notes in Mathematics 784, Springer, 1980.
- C. S. Chou, P.-A. Meyer and C. Stricker, Sur les intégrales stochastiques de processus
  prévisibles non bornés, *Séminaire de Probabilités XIV*, Lecture Notes in Mathematics 784,
  Springer, 1980.
- A. S. Cherny and A. N. Shiryaev, Vector stochastic integrals and the fundamental theorems of
  asset pricing, *Proceedings of the Steklov Institute of Mathematics* 237, 2002.
- K. Bichteler, Stochastic integration and Lᵖ-theory of semimartingales, *Annals of Probability* 9,
  1981.
- M. Beiglböck and P. Siorpaes, Riemann-integration and a new proof of the Bichteler–Dellacherie
  theorem, *Stochastic Processes and their Applications* 124, 2014,
  [arXiv:1201.1996](https://arxiv.org/abs/1201.1996).
- K. M. Rao, Quasi-martingales, *Mathematica Scandinavica* 24, 1969.
- C. Stricker, Quasimartingales, martingales locales, semimartingales et filtration naturelle,
  *Zeitschrift für Wahrscheinlichkeitstheorie und verwandte Gebiete* 39, 1977.
- E. Lenglart, Relation de domination entre deux processus, *Annales de l'Institut Henri
  Poincaré, Probabilités et Statistiques* 13, 1977.
- H. Kunita and S. Watanabe, On square integrable martingales, *Nagoya Mathematical Journal* 30,
  1967.
- R. Degenne, D. Ledvinka, É. Marion and P. Pfaffelhuber,
  [*Formalization of Brownian motion in Lean*](https://arxiv.org/abs/2511.20118), 2025: the
  brownian-motion project; the formalization cited in the provenance section extends it.
