/-
Copyright (c) 2026 Rémy Degenne. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.Basic
public import TauCeti.Probability.Finance.SimpleStrategy.Basic
public import TauCeti.Probability.Martingale.ClassD
public import TauCeti.Probability.Process.Debut
public import TauCeti.Probability.Process.Filtration.Optional
public import TauCeti.Probability.Process.Filtration.Progressive

/-!
# The general theory of processes: suggested signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
roadmap.

The file follows the sections of the README, from the time sets of Layer 0 to the decomposition
of local martingales of §4.9. Definitions have real bodies, with no `sorry` in their data or proof
fields; theorems are stated with `sorry`, except three private lemmas of §1.12 used in the proof
fields of simple processes. The density-free Stieltjes measure of §0.3 is the Carathéodory measure
`f.outer.toMeasure` of Mathlib's Stieltjes outer measure, built from the theorem
`TauCeti.StieltjesFunction.borel_le_caratheodory` of that section. It is declared in a nested
namespace `TauCeti`, so that its name ends in `TauCeti.StieltjesFunction.measure` without clashing
with Mathlib's `StieltjesFunction.measure`.
The jump `Function.jump` of §0.2 has the notation `Δ`, scoped in `Function`. Simple processes and
the elementary integral (§1.12, notations `V ●[B] X`, `V ●L X` and `V ● X`, scoped in
`SimpleProcess`) come before Layer 2, whose quasimartingales are defined through them.
Restatements at the general index of Tau Ceti theorems carry a prime (for example
`Martingale.rightCont'`) where the unprimed name would clash once Tau Ceti is imported; the
implementation replaces the Tau Ceti statement and keeps its name. The `Approximable 𝓕 P`
hypotheses of the brownian-motion statements are dropped: on an index of the conventions they hold
by the theorem `approximable_of_secondCountableTopology` of §0.1.

**Existing Lean code.** Almost all of this roadmap is formalized in brownian-motion
(https://github.com/RemyDegenne/brownian-motion), commit `3d15729500be9c7306cd6afa050b24e05d0d98f5`,
Apache 2.0. The definitions below are that project's. Contributors are encouraged to copy and adapt,
without asking, the files written by Rémy Degenne alone, and must credit them in a `## Provenance`
section of the module docstring; the README's section 'Implementation provenance: brownian-motion'
lists which files may be copied and gives the attribution to use. Prove the results of the other
files from the mathematics in the README.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

namespace TauCetiRoadmap.GeneralTheoryOfProcesses

/-! ## Layer 0: Time sets, paths and Stieltjes measures -/

/-! ### §0.1 Time sets -/

section TimeSets

open Set

/-- A countable dense subset of a second-countable topological space. -/
noncomputable def denseCountable (T : Type*) [TopologicalSpace T] [SecondCountableTopology T] :
    Set T :=
  (TopologicalSpace.exists_countable_dense T).choose

/-- The countable dense set `denseCountable ι`, with the points that are isolated from the right or
from the left. -/
noncomputable def denseSet (ι : Type*) [Preorder ι] [TopologicalSpace ι]
    [SecondCountableTopology ι] : Set ι :=
  denseCountable ι ∪ {t | 𝓝[>] t = ⊥} ∪ {t | 𝓝[<] t = ⊥}

theorem denseSet_countable (ι : Type*) [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
    [SecondCountableTopology ι] : (denseSet ι).Countable :=
  sorry

/-- The finite set of the first `n` elements of an enumeration of the countable dense set
`denseSet ι`. -/
noncomputable def denseFinset (ι : Type*) [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι]
    [OrderTopology ι] [SecondCountableTopology ι] (n : ℕ) : Finset ι :=
  (Finset.range n).image (enumerateCountable (denseSet_countable ι) ⊥)

/-- The ceiling of `t : WithTop ι` in the finite set `D`: the least element of `D` which is at
least `t`, or `⊤` if there is none. -/
noncomputable def Finset.ceil {ι : Type*} [LinearOrder ι] (D : Finset ι) (t : WithTop ι) :
    WithTop ι :=
  (D.filter fun u : ι ↦ t ≤ (u : WithTop ι)).min

/-- The ceiling of a stopping time in a finite set is a stopping time. -/
theorem IsStoppingTime.ceil {ι Ω : Type*} [LinearOrder ι] {mΩ : MeasurableSpace Ω}
    {𝓕 : Filtration ι mΩ} {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) (D : Finset ι) :
    IsStoppingTime 𝓕 (Finset.ceil D ∘ τ) :=
  sorry

variable {ι Ω : Type*} [TopologicalSpace ι] [LinearOrder ι] [OrderTopology ι]
  {mΩ : MeasurableSpace Ω}

-- Definition from brownian-motion, file `StochasticIntegral/ApproxSeq.lean`, by Kexing Ying.
/-- Given a random time `τ`, a discrete approximation sequence `τn` of `τ` is a sequence of
stopping times with countable range that converges to `τ` from above almost surely. -/
@[ext]
structure DiscreteApproxSequence (𝓕 : Filtration ι mΩ) (τ : Ω → WithTop ι)
    (μ : Measure Ω := by volume_tac) where
  /-- The sequence of stopping times approximating `τ`. -/
  seq : ℕ → Ω → WithTop ι
  /-- Each `τn` is a stopping time. -/
  isStoppingTime : ∀ n, IsStoppingTime 𝓕 (seq n)
  /-- Each `τn` has countable range. -/
  countable : ∀ n, (Set.range (seq n)).Countable
  /-- The sequence is antitone. -/
  antitone : Antitone seq
  /-- Each `τn` is greater than or equal to `τ`. -/
  le : ∀ n, τ ≤ seq n
  /-- The sequence converges to `τ` almost surely. -/
  tendsto : ∀ᵐ ω ∂μ, Tendsto (seq · ω) atTop (𝓝 (τ ω))

-- Definition from brownian-motion, file `StochasticIntegral/ApproxSeq.lean`, by Kexing Ying.
/-- A time index `ι` is said to be approximable if for any stopping time `τ` on `ι`, there exists
a discrete approximation sequence of `τ`. -/
class Approximable (𝓕 : Filtration ι mΩ) (μ : Measure Ω := by volume_tac) : Prop where
  /-- For any stopping time `τ`, there exists a discrete approximation sequence of `τ`. -/
  nonempty_approxSeq : ∀ τ : Ω → WithTop ι, IsStoppingTime 𝓕 τ →
    Nonempty (DiscreteApproxSequence 𝓕 τ μ)

/-- A second-countable time index with a least element (for example `ℕ`, `ℝ≥0` or a closed
interval of `ℝ`) is approximable: every stopping time is the limit of its discretizations
`(denseFinset ι n).ceil ∘ τ`. -/
theorem approximable_of_secondCountableTopology [OrderBot ι] [SecondCountableTopology ι]
    {𝓕 : Filtration ι mΩ} {μ : Measure Ω} : Approximable 𝓕 μ :=
  sorry

end TimeSets

/-! ### §0.2 Left limits and jumps of paths -/

section Jumps

open Set

open Classical in
/-- The jump of a function at `t`: `f t - f s` if `t` covers `s`, and `f t - leftLim f t`
otherwise (notation `Δ f t`, scoped in `Function`). -/
noncomputable def Function.jump {T E : Type*} [ConditionallyCompleteLinearOrder T]
    [TopologicalSpace E] [AddGroup E] (f : T → E) (t : T) : E :=
  if h : ∃ s, s ⋖ t then f t - f h.choose else f t - Function.leftLim f t

@[inherit_doc TauCetiRoadmap.GeneralTheoryOfProcesses.Function.jump]
scoped[Function] notation "Δ" => TauCetiRoadmap.GeneralTheoryOfProcesses.Function.jump

/-- The limit of `f` at `a` along `Iio a ∩ s`, or `f a` if there is none. -/
noncomputable def Function.leftLimWithin {α β : Type*} [LinearOrder α] [TopologicalSpace β]
    (f : α → β) (s : Set α) (a : α) : β := by
  classical
  haveI : Nonempty β := ⟨f a⟩
  letI : TopologicalSpace α := Preorder.topology α
  exact if 𝓝[Set.Iio a ∩ s] a = ⊥ ∨ ¬∃ y, Tendsto f (𝓝[Set.Iio a ∩ s] a) (𝓝 y) then f a else
    limUnder (𝓝[Set.Iio a ∩ s] a) f

/-- The limit of `f` at `a` along `Ioi a ∩ s`, or `f a` if there is none. -/
noncomputable def Function.rightLimWithin {α β : Type*} [LinearOrder α] [TopologicalSpace β]
    (f : α → β) (s : Set α) (a : α) : β :=
  @Function.leftLimWithin αᵒᵈ β _ _ f s a

/-- The set of left jump times of a function. -/
def leftJumpSet {ι E : Type*} [TopologicalSpace E] [LinearOrder ι] (f : ι → E) : Set ι :=
  {t | Function.leftLim f t ≠ f t}

/-- The set of large left jump times. -/
def largeLeftJumpSet {ι E : Type*} [TopologicalSpace E] [LinearOrder ι] (f : ι → E)
    (v : Set (E × E)) : Set ι :=
  {t | ⟨f t, Function.leftLim f t⟩ ∉ v}

/-- On `ℕ`, the jump is the increment. -/
theorem jump_nat {E : Type*} [TopologicalSpace E] [AddGroup E] (f : ℕ → E) (n : ℕ) :
    Function.jump f n = f n - f (n - 1) :=
  sorry

/-- A càdlàg path has only finitely many jumps of norm at least `ε > 0` before any time `b`. -/
theorem IsCadlag.finite_setOf_le_norm_jump_inter_Iic {ι E : Type*}
    [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
    [SeminormedAddCommGroup E] {f : ι → E} (hf : IsCadlag f) {ε : ℝ} (hε : 0 < ε) (b : ι) :
    ({s | ε ≤ ‖Function.jump f s‖} ∩ Iic b).Finite :=
  sorry

/-- The square of the norm of a càdlàg path is càdlàg. -/
theorem IsCadlag.norm_sq {κ F : Type*} [TopologicalSpace κ] [NormedAddCommGroup F] [Preorder κ]
    {f : κ → F} (hf : IsCadlag f) : IsCadlag (fun i ↦ ‖f i‖ ^ 2) :=
  sorry

end Jumps

/-! ### §0.3 Stieltjes measures without density -/

section Stieltjes

open Set

variable {ι : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [CompactIccSpace ι]
  [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]

namespace TauCeti

omit [CompactIccSpace ι] in
/-- The Borel sets are Carathéodory measurable for the Stieltjes outer measure `f.outer`, without
`DenselyOrdered` (Mathlib's `StieltjesFunction.borel_le_measurable` needs no density). -/
theorem StieltjesFunction.borel_le_caratheodory (f : _root_.StieltjesFunction ι) :
    ‹MeasurableSpace ι› ≤ f.outer.caratheodory := by
  rw [‹BorelSpace ι›.measurable_eq]
  exact f.borel_le_measurable

/-- The Stieltjes measure of `f`: the Carathéodory measure of Mathlib's Stieltjes outer measure
`f.outer`, as Mathlib's `StieltjesFunction.measure` but without `DenselyOrdered`. -/
noncomputable def StieltjesFunction.measure (f : _root_.StieltjesFunction ι) : Measure ι :=
  f.outer.toMeasure (StieltjesFunction.borel_le_caratheodory f)

theorem StieltjesFunction.measure_Ioc (f : _root_.StieltjesFunction ι) (a b : ι) :
    StieltjesFunction.measure f (Ioc a b) = ENNReal.ofReal (f b - f a) :=
  sorry

/-- The mass of a point `b` with a predecessor `a` is `f b - f a`. -/
theorem StieltjesFunction.measure_singleton_of_covBy (f : _root_.StieltjesFunction ι) {a b : ι}
    (hab : a ⋖ b) :
    StieltjesFunction.measure f {b} = ENNReal.ofReal (f b - f a) :=
  sorry

/-- A measure which gives mass `f b - f a` to each interval `Ioc a b` and no mass to `botSet` is
the Stieltjes measure of `f`. -/
theorem StieltjesFunction.eq_measure_of_measure_Ioc (f : _root_.StieltjesFunction ι)
    {μ : Measure ι} (hμ : ∀ a b, a < b → μ (Ioc a b) = ENNReal.ofReal (f b - f a))
    (hbot : μ botSet = 0) :
    μ = StieltjesFunction.measure f :=
  sorry

end TauCeti

open scoped Classical in
/-- The Stieltjes measure of a function `f : ι → ℝ`: the measure `df` if `f` is monotone and
right-continuous, and `0` otherwise. -/
noncomputable def stieltjesMeasureOfMono (f : ι → ℝ) : Measure ι :=
  if h : Monotone f ∧ IsRightContinuous f then
    TauCeti.StieltjesFunction.measure
      (StieltjesFunction.mk f h.1 fun x ↦ continuousWithinAt_Ioi_iff_Ici.1 (h.2 x))
  else 0

theorem stieltjesMeasureOfMono_Ioc {f : ι → ℝ} (hf : Monotone f) (hf_rc : IsRightContinuous f)
    (a b : ι) :
    stieltjesMeasureOfMono f (Ioc a b) = ENNReal.ofReal (f b - f a) :=
  sorry

namespace BoundedVariationOn

variable {E : Type*} [NormedAddCommGroup E] [CompleteSpace E] {f : ι → E}

open scoped Classical in
/-- The Stieltjes measure of the variation of `f.rightLim`. -/
noncomputable def measureAux (hf : BoundedVariationOn f univ) : Measure ι :=
  if h : Nonempty ι then TauCeti.StieltjesFunction.measure (hf.stieltjesFunctionRightLim h.some)
  else 0

/-- There is a vector measure giving mass `f.rightLim b - f.rightLim a` to each interval `Ioc a b`,
no mass to `botSet`, and dominated by `measureAux`. -/
theorem exists_vectorMeasure_le_measureAux (hf : BoundedVariationOn f univ) :
    ∃ m : VectorMeasure ι E,
      (∀ u v, u ≤ v → m (Ioc u v) = Function.rightLim f v - Function.rightLim f u) ∧
      m botSet = 0 ∧ ∀ s, ‖m s‖ₑ ≤ measureAux hf s :=
  sorry

open scoped Classical in
/-- The vector measure associated to a bounded variation function `f`, without density of the
order: mass `f.rightLim b - f.rightLim a` on `Ioc a b`, mass `f.rightLim a - f a` at a bottom
element `a`. -/
noncomputable def stieltjesMeasure (hf : BoundedVariationOn f univ) : VectorMeasure ι E :=
  (exists_vectorMeasure_le_measureAux hf).choose +
  (if h : ∃ x, IsBot x then
    VectorMeasure.dirac h.choose (Function.rightLim f h.choose - f h.choose) else 0)

theorem stieltjesMeasure_singleton_of_covBy (hf : BoundedVariationOn f univ) {a b : ι}
    (hab : a ⋖ b) :
    stieltjesMeasure hf {b} = Function.rightLim f b - Function.rightLim f a :=
  sorry

end BoundedVariationOn

end Stieltjes

/-! ### §0.4 Restating Tau Ceti's processes at the general index -/

section Restatements

/-- The infimum of countably many stopping times with respect to a right-continuous filtration
is a stopping time: `IsStoppingTime.biInf` without `DenselyOrdered` and `NoMaxOrder`. -/
theorem IsStoppingTime.biInf' {ι Ω κ : Type*} {m : MeasurableSpace Ω}
    [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
    [FirstCountableTopology ι] {f : Filtration ι m} {τ : κ → Ω → WithTop ι} {s : Set κ}
    (hs : s.Countable) [f.IsRightContinuous] (hτ : ∀ n ∈ s, IsStoppingTime f (τ n)) :
    IsStoppingTime f (fun ω ↦ ⨅ n ∈ s, τ n ω) :=
  sorry

/-- A stable property holding locally is idempotent: `IsStable.locally_locally_iff` without
`DenselyOrdered`, `NoMaxOrder` and finiteness of the measure. -/
theorem IsStable.locally_locally_iff' {ι Ω E : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω}
    [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
    [SecondCountableTopology ι] [SFinite P] [Zero E] {𝓕 : Filtration ι mΩ}
    {X : ι → Ω → E} {p : (ι → Ω → E) → Prop} [𝓕.IsRightContinuous] (hp : IsStable 𝓕 p) :
    Locally (fun Y ↦ Locally p 𝓕 Y P) 𝓕 X P ↔ Locally p 𝓕 X P :=
  sorry

end Restatements

/-! ## Layer 1: Optional and predictable times and σ-algebras -/

/-! ### §1.1 Stopped processes and stochastic intervals -/

section StochasticIntervals

variable {ι Ω E : Type*} {mΩ : MeasurableSpace Ω}

-- Definition from brownian-motion, file `StochasticIntegral/StochasticInterval.lean`,
-- by Raphael Coelho.
/-- The closed stochastic interval `[[σ, τ]] = {(t, ω) | σ ω ≤ t ≤ τ ω}`. -/
def stochIcc [Preorder ι] (σ τ : Ω → WithTop ι) : Set (ι × Ω) :=
  {p | σ p.2 ≤ p.1 ∧ p.1 ≤ τ p.2}

-- Definition from brownian-motion, file `StochasticIntegral/StochasticInterval.lean`,
-- by Raphael Coelho.
/-- The right-open stochastic interval `[[σ, τ[[ = {(t, ω) | σ ω ≤ t < τ ω}`. -/
def stochIco [Preorder ι] (σ τ : Ω → WithTop ι) : Set (ι × Ω) :=
  {p | σ p.2 ≤ p.1 ∧ p.1 < τ p.2}

-- Definition from brownian-motion, file `StochasticIntegral/StochasticInterval.lean`,
-- by Raphael Coelho.
/-- The left-open stochastic interval `]]σ, τ]] = {(t, ω) | σ ω < t ≤ τ ω}`. -/
def stochIoc [Preorder ι] (σ τ : Ω → WithTop ι) : Set (ι × Ω) :=
  {p | σ p.2 < p.1 ∧ p.1 ≤ τ p.2}

-- Definition from brownian-motion, file `StochasticIntegral/StochasticInterval.lean`,
-- by Raphael Coelho.
/-- The open stochastic interval `]]σ, τ[[ = {(t, ω) | σ ω < t < τ ω}`. -/
def stochIoo [Preorder ι] (σ τ : Ω → WithTop ι) : Set (ι × Ω) :=
  {p | σ p.2 < p.1 ∧ p.1 < τ p.2}

-- Definition from brownian-motion, file `StochasticIntegral/StochasticInterval.lean`,
-- by Raphael Coelho.
/-- The graph of a random time `[[σ]] = {(t, ω) | t = σ ω}`. -/
def stochGraph (σ : Ω → WithTop ι) : Set (ι × Ω) := {p | p.1 = σ p.2}

-- Definition from brownian-motion, file `Auxiliary/StoppedProcess.lean`,
-- by Rémy Degenne and Etienne Marion.
/-- The process `1_{τ > ⊥} X^τ`: the process `X` stopped at `τ` and set to `0` where `τ = ⊥`. -/
noncomputable def stopIndicator [LinearOrder ι] [OrderBot ι] [Zero E] (τ : Ω → WithTop ι)
    (X : ι → Ω → E) : ι → Ω → E :=
  stoppedProcess (fun i ↦ {ω | ⊥ < τ ω}.indicator (X i)) τ

open scoped Classical in
-- Definition from brownian-motion, file `Auxiliary/StoppedValue.lean`, by Etienne Marion.
/-- The value of `X` at `τ`, where `X ⊤` is the limit process `𝓕.limitProcess X P`. -/
noncomputable def Filtration.stoppedValue' [Preorder ι] [TopologicalSpace E] [Zero E]
    (X : ι → Ω → E) (τ : Ω → WithTop ι) (𝓕 : Filtration ι mΩ) (P : Measure Ω) (ω : Ω) : E :=
  if h : τ ω = ⊤ then 𝓕.limitProcess X P ω else X ((τ ω).untop h) ω

theorem stopIndicator_stopIndicator [LinearOrder ι] [OrderBot ι] [Zero E]
    (σ τ : Ω → WithTop ι) (X : ι → Ω → E) :
    stopIndicator σ (stopIndicator τ X) = stopIndicator (σ ⊓ τ) X :=
  sorry

/-- The supremum of a countable family of stopping times is a stopping time. -/
protected theorem IsStoppingTime.iSup [ConditionallyCompleteLinearOrderBot ι]
    {𝓕 : Filtration ι mΩ} {κ : Type*} [Countable κ] {τ : κ → Ω → WithTop ι}
    (hτ : ∀ n, IsStoppingTime 𝓕 (τ n)) :
    IsStoppingTime 𝓕 (fun ω ↦ ⨆ n, τ n ω) :=
  sorry

end StochasticIntervals

/-! ### §1.2 The predictable σ-algebra -/

section Predictable

variable {ι Ω : Type*} {mΩ : MeasurableSpace Ω}

-- Definition from brownian-motion, file `StochasticIntegral/Predictable.lean`,
-- by Kexing Ying, Greg Neustroev and Shehzad Hathi.
/-- `leftStep s t` is the largest point of `insert ⊥ s` strictly below `t`, or `⊥` if there is
none. -/
def leftStep [LinearOrder ι] [OrderBot ι] (s : Finset ι) (t : ι) : ι :=
  (insert ⊥ {j ∈ s | j < t}).max' (by simp)

/-- The left-limit process `X₋ t ω = X t ω - Δ (X · ω) t`. -/
noncomputable def leftLimProcess [ConditionallyCompleteLinearOrderBot ι] {E : Type*}
    [NormedAddCommGroup E] (X : ι → Ω → E) : ι → Ω → E :=
  fun t ω ↦ X t ω - Function.jump (X · ω) t

/-- A predictable process stopped at a stopping time is predictable. -/
theorem IsStronglyPredictable.stoppedProcess [LinearOrder ι] [OrderBot ι] {E : Type*}
    [TopologicalSpace E] {𝓕 : Filtration ι mΩ} {X : ι → Ω → E}
    (hX : IsStronglyPredictable 𝓕 X) {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    IsStronglyPredictable 𝓕 (stoppedProcess X τ) :=
  sorry

/-- **The left-limit process of an adapted process with left limits is predictable**, on any
second-countable index. -/
theorem StronglyAdapted.isStronglyPredictable_leftLimProcess
    [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
    [SecondCountableTopology ι] {E : Type*} [NormedAddCommGroup E] {𝓕 : Filtration ι mΩ}
    {X : ι → Ω → E} (hX : StronglyAdapted 𝓕 X)
    (hX_lim : ∀ ω t, ∃ l, Tendsto (X · ω) (𝓝[<] t) (𝓝 l)) :
    IsStronglyPredictable 𝓕 (leftLimProcess X) :=
  sorry

end Predictable

/-! ### §1.3 The strict past of a random time and predictable times -/

section PredictableTime

variable {ι Ω E : Type*} {mΩ : MeasurableSpace Ω} [LinearOrder ι] [OrderBot ι]
  {𝓕 : Filtration ι mΩ} {τ : Ω → WithTop ι}

-- Definition from brownian-motion, file `StochasticIntegral/PredictableTime.lean`,
-- by Etienne Marion.
/-- The σ-algebra `𝓕_{τ-}` of the strict past before `τ`. -/
@[instance_reducible]
def leftMeasurableSpace (𝓕 : Filtration ι mΩ) (τ : Ω → WithTop ι) : MeasurableSpace Ω :=
  𝓕 ⊥ ⊔ (MeasurableSpace.generateFrom {s | ∃ A t, MeasurableSet[𝓕 t] A ∧ s = A ∩ {ω | t < τ ω}})

-- Definition from brownian-motion, file `StochasticIntegral/PredictableTime.lean`,
-- by Etienne Marion.
/-- A predictable time is a random time `τ` such that `[[τ, ∞[[` is a predictable set. -/
def IsPredictableTime (𝓕 : Filtration ι mΩ) (τ : Ω → WithTop ι) : Prop :=
  MeasurableSet[𝓕.predictable] (stochIco τ (fun _ ↦ ⊤))

theorem IsPredictableTime.isStoppingTime (hτ : IsPredictableTime 𝓕 τ) : IsStoppingTime 𝓕 τ :=
  sorry

/-- The value at a random time `τ` of a predictable process, on `{τ < ∞}`, is
`𝓕_{τ-}`-measurable. -/
theorem IsStronglyPredictable.stronglyMeasurable_indicator_stoppedValue_left
    [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι] [TopologicalSpace E]
    [TopologicalSpace.PseudoMetrizableSpace E] [Zero E] {X : ι → Ω → E}
    (hX : IsStronglyPredictable 𝓕 X) :
    StronglyMeasurable[leftMeasurableSpace 𝓕 τ] ({ω | τ ω ≠ ⊤}.indicator (stoppedValue X τ)) :=
  sorry

/-- A stopping time is predictable if and only if its graph is a predictable set. -/
theorem isPredictableTime_iff_measurableSet_stochGraph [TopologicalSpace ι] [OrderTopology ι]
    [SecondCountableTopology ι] (hτ : IsStoppingTime 𝓕 τ) :
    IsPredictableTime 𝓕 τ ↔ MeasurableSet[𝓕.predictable] (stochGraph τ) :=
  sorry

end PredictableTime

/-! ### §1.4 The optional σ-algebra -/

section Optional

variable {ι Ω E : Type*} {mΩ : MeasurableSpace Ω}

/-- A process is optional if it is strongly measurable with respect to the optional σ-algebra
(Tau Ceti's `MeasureTheory.Filtration.optional`). -/
def IsStronglyOptional [Preorder ι] [TopologicalSpace ι] [TopologicalSpace E]
    (𝓕 : Filtration ι mΩ) (X : ι → Ω → E) : Prop :=
  StronglyMeasurable[𝓕.optional] (Function.uncurry X)

/-- The value at a stopping time `τ` of an optional process, on `{τ < ∞}`, is
`𝓕_τ`-measurable. -/
theorem IsStronglyOptional.stronglyMeasurable_indicator_stoppedValue
    [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
    [SecondCountableTopology ι] [TopologicalSpace E]
    [TopologicalSpace.PseudoMetrizableSpace E] [Zero E] {𝓕 : Filtration ι mΩ}
    {X : ι → Ω → E} (hX : IsStronglyOptional 𝓕 X) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime 𝓕 τ) :
    StronglyMeasurable[hτ.measurableSpace] ({ω | τ ω ≠ ⊤}.indicator (stoppedValue X τ)) :=
  sorry

end Optional

/-! ### §1.5 Announcing sequences -/

section Announcing

variable {ι Ω : Type*} {mΩ : MeasurableSpace Ω} [ConditionallyCompleteLinearOrderBot ι]
  [TopologicalSpace ι] [OrderTopology ι]

/-- A sequence `u` of times announces the time `t`: it is nondecreasing, `u n ≤ t`, `u n < t` when
`⊥ < t`, and real paths with left limits converge along `u` to their left value at `t` (or `u`
eventually exceeds every time, if `t = ⊤`). -/
structure Announces (u : ℕ → WithTop ι) (t : WithTop ι) : Prop where
  monotone : Monotone u
  le : ∀ n, u n ≤ t
  lt : ⊥ < t → ∀ n, u n < t
  tendsto : ∀ s : ι, t = s → ∀ f : ι → ℝ, (∀ r, ∃ l, Tendsto f (𝓝[<] r) (𝓝 l)) →
    Tendsto (fun n ↦ f (u n).untopA) atTop (𝓝 (f s - Function.jump f s))
  exists_le_of_eq_top : t = ⊤ → ∀ v : ι, ∃ n, (v : WithTop ι) ≤ u n

/-- A sequence `σ` of stopping times announces the random time `τ` at every `ω`. -/
structure IsAnnouncingSequence (𝓕 : Filtration ι mΩ) (σ : ℕ → Ω → WithTop ι)
    (τ : Ω → WithTop ι) : Prop where
  isStoppingTime : ∀ n, IsStoppingTime 𝓕 (σ n)
  announces : ∀ ω, Announces (σ · ω) (τ ω)

/-- The random time `τ` has an announcing sequence of stopping times. On `ℝ≥0` this is the
condition that defined Tau Ceti's former `TauCeti.IsPredictableTime`. -/
def HasAnnouncingSequence (𝓕 : Filtration ι mΩ) (τ : Ω → WithTop ι) : Prop :=
  ∃ σ : ℕ → Ω → WithTop ι, IsAnnouncingSequence 𝓕 σ τ

/-- Order characterization of announcing sequences. -/
theorem announces_iff {u : ℕ → WithTop ι} {t : WithTop ι} :
    Announces u t ↔ Monotone u ∧ (∀ n, u n ≤ t) ∧ (⊥ < t → ∀ n, u n < t) ∧
      ∀ v : ι, (v : WithTop ι) < t → ∃ n, (v : WithTop ι) ≤ u n :=
  sorry

/-- A stopping time with an announcing sequence of stopping times is predictable. -/
theorem IsAnnouncingSequence.isPredictableTime [SecondCountableTopology ι] {𝓕 : Filtration ι mΩ}
    {σ : ℕ → Ω → WithTop ι} {τ : Ω → WithTop ι} (h : IsAnnouncingSequence 𝓕 σ τ)
    (hτ : IsStoppingTime 𝓕 τ) :
    IsPredictableTime 𝓕 τ :=
  sorry

end Announcing

/-! ### §1.6 Analytic sets and Choquet capacities -/

section Capacity

variable {𝓧 𝓚 : Type*}

/-- The countable intersections of countable unions of products `A ×ˢ K` with `A ∈ p`, `K ∈ q`. -/
def prodSigmaDelta (p : Set (Set 𝓧)) (q : Set (Set 𝓚)) : Set (Set (𝓧 × 𝓚)) :=
  countableInfClosure (countableSupClosure (Set.image2 (· ×ˢ ·) p q))

/-- A set `s` is analytic for a paving `p` and a type `𝓚` if it is the projection of a set of
`prodSigmaDelta p q` for a compact system `q` of `𝓚`. -/
def IsPavingAnalyticFor (p : Set (Set 𝓧)) (𝓚 : Type*) (s : Set 𝓧) : Prop :=
  ∃ q : Set (Set 𝓚), IsCompactSystem q ∧
    ∃ t : Set (𝓧 × 𝓚), t ∈ prodSigmaDelta p q ∧ s = Prod.fst '' t

/-- A set `s` is analytic for a paving `p`. -/
def IsPavingAnalytic (p : Set (Set 𝓧)) (s : Set 𝓧) : Prop :=
  ∃ 𝓚 : Type, IsPavingAnalyticFor p 𝓚 s

/-- `s` is the projection of a measurable set of `𝓧 × 𝓚`. -/
def IsMeasurableAnalyticFor (𝓚 : Type*) [MeasurableSpace 𝓚] [MeasurableSpace 𝓧] (s : Set 𝓧) :
    Prop :=
  ∃ t : Set (𝓧 × 𝓚), MeasurableSet t ∧ s = Prod.fst '' t

/-- `s` is the projection of a measurable set of `𝓧 × ℝ`. -/
def IsMeasurableAnalytic [MeasurableSpace 𝓧] (s : Set 𝓧) : Prop := IsMeasurableAnalyticFor ℝ s

/-- A capacity for the paving `p`: monotone, continuous along increasing sequences of sets and
along decreasing sequences of sets of `p`. -/
structure Capacity (p : Set (Set 𝓧)) where
  /-- The set function associated with a capacity. -/
  capacityOf : Set 𝓧 → ℝ≥0∞
  mono' (s t : Set 𝓧) (hst : s ⊆ t) : capacityOf s ≤ capacityOf t
  capacityOf_iUnion : ∀ (f : ℕ → Set 𝓧), Monotone f →
    capacityOf (⋃ n, f n) = ⨆ n, capacityOf (f n)
  capacityOf_iInter : ∀ (f : ℕ → Set 𝓧), Antitone f → (∀ n, f n ∈ p) →
    capacityOf (⋂ n, f n) = ⨅ n, capacityOf (f n)

/-- `s` is capacitable for `m` if `m s` is the supremum of `m t` over the sets `t ⊆ s` which are
countable intersections of sets of `p`. -/
def IsCapacitable {p : Set (Set 𝓧)} (m : Capacity p) (s : Set 𝓧) : Prop :=
  ∀ a, a < m.capacityOf s → ∃ t, t ∈ countableInfClosure p ∧ t ⊆ s ∧ a ≤ m.capacityOf t

/-- **Choquet's capacitability theorem**. -/
theorem IsPavingAnalytic.isCapacitable {p : Set (Set 𝓧)} {m : Capacity p} {s : Set 𝓧}
    (hp_empty : ∅ ∈ p) (hp_inter : InfClosed p) (hp_union : SupClosed p)
    (hs : IsPavingAnalytic p s) :
    IsCapacitable m s :=
  sorry

end Capacity

/-! ### §1.7 The début theorem and measurable sections -/

section MeasurableSection

/-- **Measurable section theorem** for a measurable subset of `𝓨 × Ω`, with `𝓨` a nonempty
standard Borel space. -/
theorem MeasurableSet.exists_measurable_section_left {Ω 𝓨 : Type*} {mΩ : MeasurableSpace Ω}
    {m𝓨 : MeasurableSpace 𝓨} [StandardBorelSpace 𝓨] [Nonempty 𝓨] {s : Set (𝓨 × Ω)}
    (hs : MeasurableSet s) (μ : Measure Ω) [SFinite μ] :
    ∃ (τ : Ω → 𝓨) (A : Set Ω), Measurable τ ∧ MeasurableSet A ∧ (∀ ω ∈ A, (τ ω, ω) ∈ s) ∧
      A =ᵐ[μ] Prod.snd '' s :=
  sorry

/-- The hitting time of a measurable set by a progressively measurable process is a stopping
time, under the usual conditions. -/
theorem IsStronglyProgressive.isStoppingTime_hittingAfter {ι Ω β : Type*}
    {mΩ : MeasurableSpace Ω} [MeasurableSpace ι] [ConditionallyCompleteLinearOrder ι]
    [TopologicalSpace ι] [OrderTopology ι] [PolishSpace ι] [BorelSpace ι]
    [TopologicalSpace β] [MeasurableSpace β] [TopologicalSpace.PseudoMetrizableSpace β]
    [BorelSpace β] (P : Measure Ω) [SFinite P] {𝓕 : Filtration ι mΩ} [𝓕.IsComplete P]
    [𝓕.IsRightContinuous] {X : ι → Ω → β} (hX : IsStronglyProgressive 𝓕 X) {s : Set β}
    (hs : MeasurableSet s) (n : ι) :
    IsStoppingTime 𝓕 (hittingAfter X s n) :=
  sorry

end MeasurableSection

/-! ### §1.8 Section theorems -/

section SectionTheorem

variable {ι Ω : Type*} {mΩ : MeasurableSpace Ω} [ConditionallyCompleteLinearOrderBot ι]
  [TopologicalSpace ι] [OrderTopology ι]

/-- The stability properties of a class of random times used by the section theorems, except the
stability under restriction to the event where the graph meets a set. -/
structure IsPreSectionClass (V : Set (Ω → WithTop ι)) : Prop where
  measurable : ∀ τ ∈ V, Measurable τ
  bot_mem : (fun _ ↦ ((⊥ : ι) : WithTop ι)) ∈ V
  top_mem : (fun _ ↦ ⊤) ∈ V
  min_mem : ∀ σ ∈ V, ∀ τ ∈ V, (fun ω ↦ min (σ ω) (τ ω)) ∈ V
  max_mem : ∀ σ ∈ V, ∀ τ ∈ V, (fun ω ↦ max (σ ω) (τ ω)) ∈ V
  restrict_lt_mem : ∀ σ ∈ V, ∀ τ ∈ V, (fun ω ↦ if σ ω < τ ω then σ ω else ⊤) ∈ V
  iSup_mem : ∀ τ : ℕ → Ω → WithTop ι, (∀ n, τ n ∈ V) → (fun ω ↦ ⨆ n, τ n ω) ∈ V

open scoped Classical in
/-- A class of random times to which the abstract section theorem applies. -/
structure IsSectionClass (V : Set (Ω → WithTop ι)) : Prop where
  measurable : ∀ τ ∈ V, Measurable τ
  bot_mem : (fun _ ↦ ((⊥ : ι) : WithTop ι)) ∈ V
  top_mem : (fun _ ↦ ⊤) ∈ V
  min_mem : ∀ σ ∈ V, ∀ τ ∈ V, (fun ω ↦ min (σ ω) (τ ω)) ∈ V
  max_mem : ∀ σ ∈ V, ∀ τ ∈ V, (fun ω ↦ max (σ ω) (τ ω)) ∈ V
  restrict_lt_mem : ∀ σ ∈ V, ∀ τ ∈ V, (fun ω ↦ if σ ω < τ ω then σ ω else ⊤) ∈ V
  iSup_mem : ∀ τ : ℕ → Ω → WithTop ι, (∀ n, τ n ∈ V) → (fun ω ↦ ⨆ n, τ n ω) ∈ V
  restrict_mem : ∀ τ ∈ V, ∀ B : Set (ι × Ω),
    MeasurableSet[MeasurableSpace.generateFrom {s | ∃ σ ∈ V, ∃ τ ∈ V, s = stochIco σ τ}] B →
    (Prod.snd '' (stochGraph τ ∩ B)).piecewise τ (fun _ ↦ ⊤) ∈ V

variable [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {𝓕 : Filtration ι mΩ}

/-- **Optional section theorem.** -/
theorem exists_isStoppingTime_section (P : Measure Ω) [IsFiniteMeasure P] {A : Set (ι × Ω)}
    (hA : MeasurableSet[𝓕.optional] A) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ τ, IsStoppingTime 𝓕 τ ∧ stochGraph τ ⊆ A ∧ P (Prod.snd '' A) ≤ P {ω | τ ω ≠ ⊤} + ε :=
  sorry

/-- **Predictable section theorem.** -/
theorem exists_isPredictableTime_section (P : Measure Ω) [IsFiniteMeasure P] {A : Set (ι × Ω)}
    (hA : MeasurableSet[𝓕.predictable] A) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ τ, IsPredictableTime 𝓕 τ ∧ stochGraph τ ⊆ A ∧ P (Prod.snd '' A) ≤ P {ω | τ ω ≠ ⊤} + ε :=
  sorry

/-- Two optional processes which agree almost surely at every stopping time (on the event where
it is finite) are indistinguishable. -/
theorem IsStronglyOptional.indistinguishable_of_stoppedValue {E : Type*} [TopologicalSpace E]
    [TopologicalSpace.MetrizableSpace E] {P : Measure Ω} [IsFiniteMeasure P] {X Y : ι → Ω → E}
    (hX : IsStronglyOptional 𝓕 X) (hY : IsStronglyOptional 𝓕 Y)
    (h : ∀ τ, IsStoppingTime 𝓕 τ → ∀ᵐ ω ∂P, τ ω ≠ ⊤ → stoppedValue X τ ω = stoppedValue Y τ ω) :
    Indistinguishable P X Y :=
  sorry

end SectionTheorem

/-! ### §1.9 Foretellability of predictable times -/

section Foretellable

variable {ι Ω : Type*} {mΩ : MeasurableSpace Ω} [ConditionallyCompleteLinearOrderBot ι]
  [TopologicalSpace ι] [OrderTopology ι]

/-- A stopping time which is `P`-almost surely announced by a sequence of stopping times. -/
structure IsForetellable (𝓕 : Filtration ι mΩ) (τ : Ω → WithTop ι) (P : Measure Ω) : Prop where
  isStoppingTime : IsStoppingTime 𝓕 τ
  exists_announces : ∃ σ : ℕ → Ω → WithTop ι, (∀ n, IsStoppingTime 𝓕 (σ n)) ∧
    ∀ᵐ ω ∂P, Announces (σ · ω) (τ ω)

/-- **Announcing sequences of predictable times.** Under the usual conditions, every predictable
time has an announcing sequence of stopping times (that is, `HasAnnouncingSequence 𝓕 τ`). -/
theorem IsPredictableTime.exists_isAnnouncingSequence [MeasurableSpace ι] [BorelSpace ι]
    [PolishSpace ι] {𝓕 : Filtration ι mΩ} {τ : Ω → WithTop ι} (P : Measure Ω)
    [IsFiniteMeasure P] [𝓕.IsComplete P] [𝓕.IsRightContinuous] (hτ : IsPredictableTime 𝓕 τ) :
    ∃ σ : ℕ → Ω → WithTop ι, IsAnnouncingSequence 𝓕 σ τ :=
  sorry

end Foretellable

/-! ### §1.10 Accessible and totally inaccessible times -/

section Accessible

variable {ι Ω : Type*} {mΩ : MeasurableSpace Ω} [LinearOrder ι] [OrderBot ι]

-- Definition from brownian-motion, file `StochasticIntegral/PredictableTime.lean`,
-- by Etienne Marion.
/-- An accessible time: a stopping time whose graph is covered by the graphs of countably many
predictable times. -/
structure IsAccessibleTime (𝓕 : Filtration ι mΩ) (τ : Ω → WithTop ι) : Prop where
  isStoppingTime : IsStoppingTime 𝓕 τ
  stochIco_subset : ∃ σ : ℕ → Ω → WithTop ι,
    (∀ n, IsPredictableTime 𝓕 (σ n)) ∧ stochGraph τ ⊆ ⋃ n, stochGraph (σ n)

-- Definition from brownian-motion, file `StochasticIntegral/PredictableTime.lean`,
-- by Etienne Marion.
/-- A totally inaccessible time: a stopping time `τ` with `P(σ = τ < ⊤) = 0` for every predictable
time `σ`. -/
structure IsTotallyInaccessibleTime (𝓕 : Filtration ι mΩ) (τ : Ω → WithTop ι) (P : Measure Ω) :
    Prop where
  isStoppingTime : IsStoppingTime 𝓕 τ
  measure_eq_lt_top_eq_zero : ∀ σ, IsPredictableTime 𝓕 σ → P {ω | τ ω = σ ω ∧ σ ω < ⊤} = 0

open scoped Classical in
/-- Decomposition of a stopping time into an accessible and a totally inaccessible part. -/
theorem IsStoppingTime.exists_isAccessibleTime_isTotallyInaccessibleTime [TopologicalSpace ι]
    [OrderTopology ι] [SecondCountableTopology ι] {𝓕 : Filtration ι mΩ} {P : Measure Ω}
    [IsFiniteMeasure P] {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    ∃ A, MeasurableSet[hτ.measurableSpace] A ∧ A ⊆ {ω | τ ω < ⊤} ∧
      IsAccessibleTime 𝓕 (A.piecewise τ (fun _ ↦ ⊤)) ∧
      IsTotallyInaccessibleTime 𝓕 (Aᶜ.piecewise τ (fun _ ↦ ⊤)) P :=
  sorry

end Accessible

/-! ### §1.11 Exhausting the jumps of a càdlàg process -/

section JumpTimes

variable {ι Ω : Type*} {mΩ : MeasurableSpace Ω} [ConditionallyCompleteLinearOrderBot ι]

/-- The `n`-th début of `E`: `nthDebut E 0` is the début of `E`, and `nthDebut E (n + 1)` is the
début of the part of `E` lying strictly after `nthDebut E n`. -/
noncomputable def nthDebut (E : Set (ι × Ω)) : ℕ → Ω → WithTop ι
  | 0 => TauCeti.debut E
  | n + 1 => TauCeti.debut (E ∩ stochIoo (nthDebut E n) fun _ ↦ ⊤)

variable [TopologicalSpace ι] [OrderTopology ι] [MeasurableSpace ι] [PolishSpace ι] [BorelSpace ι]
  {𝓕 : Filtration ι mΩ} {P : Measure Ω} {E : Type*} [NormedAddCommGroup E]

/-- **Exhaustion of the jumps of a càdlàg adapted process.** -/
theorem exists_isStoppingTime_jumpSet_eq [SFinite P] [𝓕.IsComplete P] [𝓕.IsRightContinuous]
    {X : ι → Ω → E} (hX : StronglyAdapted 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    ∃ T : ℕ → Ω → WithTop ι, (∀ n, IsStoppingTime 𝓕 (T n)) ∧
      Pairwise (fun n m ↦ Disjoint (stochGraph (T n)) (stochGraph (T m))) ∧
      ⋃ n, stochGraph (T n) = {p : ι × Ω | Function.jump (X · p.2) p.1 ≠ 0} :=
  sorry

/-- **Exhaustion of the jumps of a càdlàg predictable process by predictable times.** -/
theorem exists_isPredictableTime_jumpSet_eq [SFinite P] [𝓕.IsComplete P] [𝓕.IsRightContinuous]
    {X : ι → Ω → E} (hX : IsStronglyPredictable 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    ∃ T : ℕ → Ω → WithTop ι, (∀ n, IsPredictableTime 𝓕 (T n)) ∧
      Pairwise (fun n m ↦ Disjoint (stochGraph (T n)) (stochGraph (T m))) ∧
      ⋃ n, stochGraph (T n) = {p : ι × Ω | Function.jump (X · p.2) p.1 ≠ 0} :=
  sorry

end JumpTimes

/-! ### §1.12 Simple processes and the elementary integral -/

section SimpleProcess

variable {ι Ω E : Type*} [LinearOrder ι] [OrderBot ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup E] [NormedSpace ℝ E] {𝓕 : Filtration ι mΩ}

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- An **elementary predictable set** is a finite disjoint union of sets of the form `{⊥} × B`
for `B ∈ 𝓕 ⊥` and of the form `(s, t] × B` for `s ≤ t` in `ι` and `B ∈ 𝓕 s`. -/
structure ElementaryPredictableSet (𝓕 : Filtration ι mΩ) where
  /-- The set over `⊥`. -/
  setBot : Set Ω
  /-- The finite index for sets over `(s, t]`. -/
  I : Finset (ι × ι)
  /-- The sets over `(s, t]`. -/
  set : ι × ι → Set Ω
  le_of_mem_I : ∀ p ∈ I, p.1 ≤ p.2
  measurableSet_setBot : MeasurableSet[𝓕 ⊥] setBot
  measurableSet_set : ∀ p ∈ I, MeasurableSet[𝓕 p.1] (set p)
  pairwiseDisjoint : Set.PairwiseDisjoint ↑I (fun p : ι × ι ↦ Set.Ioc p.1 p.2 ×ˢ set p)

namespace ElementaryPredictableSet

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The set described by an elementary predictable set. -/
@[coe] def toSet (S : ElementaryPredictableSet 𝓕) : Set (ι × Ω) :=
  {⊥} ×ˢ S.setBot ∪ ⋃ p ∈ S.I, (Set.Ioc p.1 p.2) ×ˢ S.set p

instance : CoeOut (ElementaryPredictableSet 𝓕) (Set (ι × Ω)) where
  coe := toSet

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The empty elementary predictable set. -/
protected def empty (𝓕 : Filtration ι mΩ) : ElementaryPredictableSet 𝓕 where
  setBot := ∅
  I := ∅
  set := fun _ ↦ ∅
  le_of_mem_I := by simp
  measurableSet_setBot := (𝓕 ⊥).measurableSet_empty
  measurableSet_set := by simp
  pairwiseDisjoint := by simp

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The set `{⊥} × B₀` as an elementary predictable set. -/
def singletonBotProd {B₀ : Set Ω} (hB₀ : MeasurableSet[𝓕 ⊥] B₀) :
    ElementaryPredictableSet 𝓕 where
  setBot := B₀
  I := ∅
  set := fun _ ↦ ∅
  le_of_mem_I := by simp
  measurableSet_setBot := hB₀
  measurableSet_set := by simp
  pairwiseDisjoint := by simp

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The set `(i, j] × B` as an elementary predictable set (empty if `j < i`). -/
def IocProd (i j : ι) {B : Set Ω} (hB : MeasurableSet[𝓕 i] B) :
    ElementaryPredictableSet 𝓕 where
  setBot := ∅
  I := if i ≤ j then {(i, j)} else ∅
  set := fun _ ↦ B
  le_of_mem_I := by split_ifs with h <;> simp [h]
  measurableSet_setBot := (𝓕 ⊥).measurableSet_empty
  measurableSet_set := by split_ifs <;> simp [hB]
  pairwiseDisjoint := by split_ifs <;> simp

end ElementaryPredictableSet

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- A **simple process**: a value at `⊥` and a finitely supported family of heights on intervals
`(s, t]`, the height on `(s, t]` being bounded and strongly measurable for `𝓕 s`. The intervals
need not be disjoint, and the map to processes is not injective. -/
@[ext]
structure SimpleProcess (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]
    (𝓕 : Filtration ι mΩ) where
  /-- The value at ⊥. -/
  valueBot : Ω → F
  /-- The value on each interval. Note that intervals are not necessarily disjoint. -/
  value : ι × ι →₀ Ω → F
  le_of_mem_support_value : ∀ p ∈ value.support, p.1 ≤ p.2
  stronglyMeasurable_valueBot : StronglyMeasurable[𝓕 ⊥] valueBot := by
    first | fun_prop | eta_expand; fun_prop
  stronglyMeasurable_value' : ∀ p ∈ value.support, StronglyMeasurable[𝓕 p.1] (value p) := by
    intro p hp
    first | fun_prop | eta_expand; fun_prop
  bounded_valueBot : ∃ C : ℝ, ∀ ω : Ω, ‖valueBot ω‖ ≤ C
  bounded_value : ∃ C : ℝ, ∀ p ∈ value.support, ∀ ω : Ω, ‖value p ω‖ ≤ C

namespace SimpleProcess

/-! The real vector space structure acts componentwise on `valueBot` and `value`. The definitions
below, and their proof fields, are adapted from brownian-motion, file
`StochasticIntegral/SimpleProcess.lean`, by Rémy Degenne, Thomas Zhu. The three private lemmas are
used in the proof fields of the definitions of this section. -/

/-- The height of a simple process on any interval, in or out of the support, is strongly
measurable for the filtration at the left endpoint. -/
private theorem stronglyMeasurable_value_aux (V : SimpleProcess E 𝓕) (p : ι × ι) :
    StronglyMeasurable[𝓕 p.1] (V.value p) := by
  by_cases hp : p ∈ V.value.support
  · exact V.stronglyMeasurable_value' p hp
  · rw [Finsupp.notMem_support_iff.1 hp]
    exact stronglyMeasurable_const

/-- The value at `⊥` of a simple process has a nonnegative bound. -/
private theorem exists_nonneg_bound_valueBot (V : SimpleProcess E 𝓕) :
    ∃ C, 0 ≤ C ∧ ∀ ω, ‖V.valueBot ω‖ ≤ C := by
  obtain ⟨C, hC⟩ := V.bounded_valueBot
  exact ⟨max 0 C, le_max_left _ _, fun ω ↦ (hC ω).trans (le_max_right _ _)⟩

/-- The heights of a simple process, in or out of the support, have a common nonnegative bound. -/
private theorem exists_nonneg_bound_value (V : SimpleProcess E 𝓕) :
    ∃ C, 0 ≤ C ∧ ∀ p ω, ‖V.value p ω‖ ≤ C := by
  obtain ⟨C, hC⟩ := V.bounded_value
  refine ⟨max 0 C, le_max_left _ _, fun p ω ↦ ?_⟩
  by_cases hp : p ∈ V.value.support
  · exact (hC p hp ω).trans (le_max_right _ _)
  · simp [Finsupp.notMem_support_iff.1 hp]

instance instZero : Zero (SimpleProcess E 𝓕) where
  zero := {
    valueBot := 0
    value := 0
    le_of_mem_support_value := by simp
    stronglyMeasurable_valueBot := stronglyMeasurable_const
    stronglyMeasurable_value' := by simp
    bounded_valueBot := ⟨0, by simp⟩
    bounded_value := ⟨0, by simp⟩ }

instance instNeg : Neg (SimpleProcess E 𝓕) where
  neg V := {
    valueBot := -V.valueBot
    value := -V.value
    le_of_mem_support_value := by simpa using V.le_of_mem_support_value
    stronglyMeasurable_valueBot := V.stronglyMeasurable_valueBot.neg
    stronglyMeasurable_value' p _ := by exact (stronglyMeasurable_value_aux V p).neg
    bounded_valueBot := V.bounded_valueBot.imp fun _ hC ω ↦ by simpa using hC ω
    bounded_value := V.bounded_value.imp fun _ hC p hp ω ↦ by
      simpa using hC p (by simpa using hp) ω }

instance instAdd : Add (SimpleProcess E 𝓕) where
  add V W := {
    valueBot := V.valueBot + W.valueBot
    value := V.value + W.value
    le_of_mem_support_value p hp := (Finset.mem_union.1 (Finsupp.support_add hp)).elim
      (V.le_of_mem_support_value p) (W.le_of_mem_support_value p)
    stronglyMeasurable_valueBot := V.stronglyMeasurable_valueBot.add W.stronglyMeasurable_valueBot
    stronglyMeasurable_value' p _ := by
      exact (stronglyMeasurable_value_aux V p).add (stronglyMeasurable_value_aux W p)
    bounded_valueBot := by
      obtain ⟨C, -, hC⟩ := V.exists_nonneg_bound_valueBot
      obtain ⟨D, -, hD⟩ := W.exists_nonneg_bound_valueBot
      exact ⟨C + D, fun ω ↦ (norm_add_le _ _).trans (add_le_add (hC ω) (hD ω))⟩
    bounded_value := by
      obtain ⟨C, -, hC⟩ := V.exists_nonneg_bound_value
      obtain ⟨D, -, hD⟩ := W.exists_nonneg_bound_value
      exact ⟨C + D, fun p _ ω ↦ (norm_add_le _ _).trans (add_le_add (hC p ω) (hD p ω))⟩ }

instance instSub : Sub (SimpleProcess E 𝓕) where
  sub V W := {
    valueBot := V.valueBot - W.valueBot
    value := V.value - W.value
    le_of_mem_support_value p hp := (Finset.mem_union.1 (Finsupp.support_sub hp)).elim
      (V.le_of_mem_support_value p) (W.le_of_mem_support_value p)
    stronglyMeasurable_valueBot := V.stronglyMeasurable_valueBot.sub W.stronglyMeasurable_valueBot
    stronglyMeasurable_value' p _ := by
      exact (stronglyMeasurable_value_aux V p).sub (stronglyMeasurable_value_aux W p)
    bounded_valueBot := by
      obtain ⟨C, -, hC⟩ := V.exists_nonneg_bound_valueBot
      obtain ⟨D, -, hD⟩ := W.exists_nonneg_bound_valueBot
      exact ⟨C + D, fun ω ↦ (norm_sub_le _ _).trans (add_le_add (hC ω) (hD ω))⟩
    bounded_value := by
      obtain ⟨C, -, hC⟩ := V.exists_nonneg_bound_value
      obtain ⟨D, -, hD⟩ := W.exists_nonneg_bound_value
      exact ⟨C + D, fun p _ ω ↦ (norm_sub_le _ _).trans (add_le_add (hC p ω) (hD p ω))⟩ }

instance instSMul : SMul ℝ (SimpleProcess E 𝓕) where
  smul c V := {
    valueBot := c • V.valueBot
    value := c • V.value
    le_of_mem_support_value p hp := V.le_of_mem_support_value p (Finsupp.support_smul hp)
    stronglyMeasurable_valueBot := V.stronglyMeasurable_valueBot.const_smul c
    stronglyMeasurable_value' p _ := by exact (stronglyMeasurable_value_aux V p).const_smul c
    bounded_valueBot := by
      obtain ⟨C, -, hC⟩ := V.exists_nonneg_bound_valueBot
      exact ⟨‖c‖ * C, fun ω ↦ by
        rw [Pi.smul_apply, norm_smul]
        exact mul_le_mul_of_nonneg_left (hC ω) (norm_nonneg c)⟩
    bounded_value := by
      obtain ⟨C, -, hC⟩ := V.exists_nonneg_bound_value
      exact ⟨‖c‖ * C, fun p _ ω ↦ by
        rw [Finsupp.smul_apply, Pi.smul_apply, norm_smul]
        exact mul_le_mul_of_nonneg_left (hC p ω) (norm_nonneg c)⟩ }

instance instAddCommGroup : AddCommGroup (SimpleProcess E 𝓕) where
  sub_eq_add_neg U V := by ext <;> apply sub_eq_add_neg
  add_assoc U V W := by ext <;> apply add_assoc
  add_comm U V := by ext <;> apply add_comm
  zero_add V := by ext <;> apply zero_add
  add_zero V := by ext <;> apply add_zero
  neg_add_cancel V := by ext <;> apply neg_add_cancel
  nsmul := nsmulRec
  zsmul := zsmulRec

instance instModule : Module ℝ (SimpleProcess E 𝓕) where
  zero_smul V := by ext <;> apply zero_smul
  smul_zero c := by ext <;> apply smul_zero
  add_smul r s V := by ext <;> apply add_smul
  smul_add c V W := by ext <;> apply smul_add
  one_smul V := by ext <;> apply one_smul
  mul_smul r s V := by ext <;> apply mul_smul

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The process defined by a simple process. This coercion is not injective. -/
@[coe] def toFun (V : SimpleProcess E 𝓕) (i : ι) (ω : Ω) : E :=
  ({⊥} : Set ι).indicator (fun _ ↦ V.valueBot ω) i
    + V.value.sum fun p v => (Set.Ioc p.1 p.2).indicator (fun _ ↦ v ω) i

instance instCoeFun : CoeFun (SimpleProcess E 𝓕) (fun _ ↦ ι → Ω → E) where
  coe := toFun

/-- The coercion to processes is additive. -/
theorem coe_add (V W : SimpleProcess E 𝓕) : ⇑(V + W) = ⇑V + ⇑W := by
  sorry

/-- The coercion to processes is homogeneous. -/
theorem coe_smul (c : ℝ) (V : SimpleProcess E 𝓕) : ⇑(c • V) = c • ⇑V := by
  sorry

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- On `ℕ`, the simple process with value `W 0` at `0` and height `W (k + 1)` on `(k, k + 1]` for
`k < n`. -/
def ofNat {𝓕 : Filtration ℕ mΩ} (W : ℕ → Ω → E) (n : ℕ)
    (hW0 : StronglyMeasurable[𝓕 0] (W 0)) (hW : ∀ k < n, StronglyMeasurable[𝓕 k] (W (k + 1)))
    {C : ℝ} (hC : ∀ k ≤ n, ∀ ω, ‖W k ω‖ ≤ C) :
    SimpleProcess E 𝓕 where
  valueBot := W 0
  value := Finsupp.onFinset ((Finset.range n).map
      ⟨fun k ↦ (k, k + 1), Function.LeftInverse.injective (g := Prod.fst) fun _ ↦ rfl⟩)
      (fun p ↦ if p.1 < n ∧ p.2 = p.1 + 1 then W p.2 else 0)
      (fun p hp ↦ by
        obtain ⟨h1, h2⟩ : p.1 < n ∧ p.2 = p.1 + 1 := by by_contra h; simp [h] at hp
        exact Finset.mem_map.2 ⟨p.1, Finset.mem_range.2 h1, by ext <;> simp [h2]⟩)
  le_of_mem_support_value p hp := by
    rw [Finsupp.mem_support_iff, Finsupp.onFinset_apply] at hp
    split_ifs at hp with h
    · rw [h.2]; exact Nat.le_succ p.1
    · exact absurd rfl hp
  stronglyMeasurable_valueBot := hW0
  stronglyMeasurable_value' p _ := by
    rw [Finsupp.onFinset_apply]
    split_ifs with h
    · rw [h.2]; exact hW p.1 h.1
    · exact stronglyMeasurable_zero
  bounded_valueBot := ⟨C, hC 0 (Nat.zero_le n)⟩
  bounded_value := ⟨C, fun p hp ω ↦ by
    rw [Finsupp.mem_support_iff, Finsupp.onFinset_apply] at hp
    rw [Finsupp.onFinset_apply]
    split_ifs at hp ⊢ with h
    · obtain ⟨h1, h2⟩ := h
      exact hC p.2 (by omega) ω
    · exact absurd rfl hp⟩

/-- (New constructor, replacing Tau Ceti's `ElementaryIntegrand.ofTotal`.) The simple process with
height `a j` on `(τ j, τ (j + 1)]` for `j < n` and value `0` at `⊥`. -/
def ofGridSeq (τ : ℕ → ι) (n : ℕ) (a : ℕ → Ω → E) (hτ : MonotoneOn τ (Set.Iic n))
    (ha : ∀ j < n, StronglyMeasurable[𝓕 (τ j)] (a j)) (hb : ∀ j < n, ∃ C, ∀ ω, ‖a j ω‖ ≤ C) :
    SimpleProcess E 𝓕 where
  valueBot := 0
  value := ∑ j ∈ Finset.range n, Finsupp.single (τ j, τ (j + 1)) (a j)
  le_of_mem_support_value p hp := by
    classical
    obtain ⟨j, hj, hp⟩ := Finset.mem_biUnion.1 (Finsupp.support_finsetSum hp)
    obtain rfl := Finset.mem_singleton.1 (Finsupp.support_single_subset hp)
    have hj : j < n := Finset.mem_range.1 hj
    exact hτ (Set.mem_Iic.2 hj.le) (Set.mem_Iic.2 hj) j.le_succ
  stronglyMeasurable_valueBot := stronglyMeasurable_zero
  stronglyMeasurable_value' p _ := by
    rw [Finsupp.finsetSum_apply]
    refine Finset.stronglyMeasurable_sum _ fun j hj ↦ ?_
    rw [Finsupp.single_apply]
    split_ifs with h
    · rw [← h]
      exact ha j (Finset.mem_range.1 hj)
    · exact stronglyMeasurable_zero
  bounded_valueBot := ⟨0, by simp⟩
  bounded_value := by
    choose! C hC using hb
    refine ⟨∑ j ∈ Finset.range n, max 0 (C j), fun p _ ω ↦ ?_⟩
    rw [Finsupp.finsetSum_apply, Finset.sum_apply]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j hj ↦ ?_)
    rw [Finsupp.single_apply]
    split_ifs
    · exact (hC j (Finset.mem_range.1 hj) ω).trans (le_max_right _ _)
    · simp

variable {E' F G : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E']
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The **elementary stochastic integral** with respect to a continuous bilinear map `B`:
`(V ●[B] X)_t = Σ_{(s, t')} B (value (s, t')) (X_{t' ∧ t} - X_{s ∧ t})`. -/
def integral (B : E →L[ℝ] F →L[ℝ] G) (V : SimpleProcess E 𝓕) (X : ι → Ω → F) :
    ι → Ω → G :=
  fun i ω ↦ V.value.sum fun p v =>
    B (v ω) (stoppedProcess X (fun _ ↦ i) p.2 ω - stoppedProcess X (fun _ ↦ i) p.1 ω)

@[inherit_doc]
scoped notation:25 V " ●[" B "] " X => integral B V X

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The elementary integral of an operator-valued simple process, `B` the evaluation. -/
abbrev integralEval (V : SimpleProcess (E →L[ℝ] F) 𝓕) (X : ι → Ω → E) : ι → Ω → F :=
  V ●[(.id ℝ (E →L[ℝ] F))] X

@[inherit_doc]
scoped notation:25 V " ●L " X => integralEval V X

@[inherit_doc]
scoped notation:25 V " ● " X => integral (ContinuousLinearMap.mul ℝ ℝ) V X

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The image of a simple process under a continuous linear map. -/
def map (L : E →L[ℝ] E') (V : SimpleProcess E 𝓕) : SimpleProcess E' 𝓕 where
  valueBot ω := L (V.valueBot ω)
  value := V.value.mapRange (fun f ω ↦ L (f ω)) (by funext ω; simp)
  le_of_mem_support_value p hp := V.le_of_mem_support_value p (Finsupp.support_mapRange hp)
  stronglyMeasurable_valueBot := L.continuous.comp_stronglyMeasurable V.stronglyMeasurable_valueBot
  stronglyMeasurable_value' p hp := by
    rw [Finsupp.mapRange_apply]
    exact L.continuous.comp_stronglyMeasurable
      (V.stronglyMeasurable_value' p (Finsupp.support_mapRange hp))
  bounded_valueBot := by
    obtain ⟨C, hC⟩ := V.bounded_valueBot
    exact ⟨‖L‖ * C, fun ω ↦ (L.le_opNorm _).trans
      (mul_le_mul_of_nonneg_left (hC ω) (norm_nonneg _))⟩
  bounded_value := by
    obtain ⟨C, hC⟩ := V.bounded_value
    refine ⟨‖L‖ * C, fun p hp ω ↦ ?_⟩
    rw [Finsupp.mapRange_apply]
    exact (L.le_opNorm _).trans (mul_le_mul_of_nonneg_left
      (hC p (Finsupp.support_mapRange hp) ω) (norm_nonneg _))

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- Application of a bounded bilinear map pointwise to two simple processes. -/
def map₂ (B : E →L[ℝ] F →L[ℝ] G) (V : SimpleProcess E 𝓕) (W : SimpleProcess F 𝓕) :
    SimpleProcess G 𝓕 where
  valueBot := fun ω ↦ B (V.valueBot ω) (W.valueBot ω)
  value := V.value.sum fun p v ↦ W.value.sum fun q w ↦
    Finsupp.single (p.1 ⊔ q.1, p.2 ⊓ q.2)
      (if q.1 ≤ p.2 ∧ p.1 ≤ q.2 then (fun ω ↦ B (v ω) (w ω)) else 0)
  le_of_mem_support_value p' hp' := by
    classical
    obtain ⟨p, hp, h⟩ := Finset.mem_biUnion.1 (Finsupp.support_sum hp')
    obtain ⟨q, hq, h⟩ := Finset.mem_biUnion.1 (Finsupp.support_sum h)
    split_ifs at h with h_le
    · rw [Finset.mem_singleton.1 (Finsupp.support_single_subset h)]
      exact sup_le (le_inf (V.le_of_mem_support_value p hp) h_le.2)
        (le_inf h_le.1 (W.le_of_mem_support_value q hq))
    · simp at h
  stronglyMeasurable_valueBot :=
    B.continuous₂.comp_stronglyMeasurable
      (V.stronglyMeasurable_valueBot.prodMk W.stronglyMeasurable_valueBot)
  stronglyMeasurable_value' p' _ := by
    simp only [Finsupp.sum, Finsupp.finsetSum_apply]
    refine Finset.stronglyMeasurable_sum _ fun p _ ↦ Finset.stronglyMeasurable_sum _ fun q _ ↦ ?_
    rw [Finsupp.single_apply]
    split_ifs with h
    · subst h
      have hV : StronglyMeasurable[𝓕 (max p.1 q.1)] (V.value p) :=
        (stronglyMeasurable_value_aux V p).mono (𝓕.mono (le_max_left _ _))
      have hW : StronglyMeasurable[𝓕 (max p.1 q.1)] (W.value q) :=
        (stronglyMeasurable_value_aux W q).mono (𝓕.mono (le_max_right _ _))
      exact (B.continuous₂.comp_stronglyMeasurable (hV.prodMk hW) :)
    all_goals exact stronglyMeasurable_zero
  bounded_valueBot := by
    obtain ⟨C, hC0, hC⟩ := V.exists_nonneg_bound_valueBot
    obtain ⟨D, -, hD⟩ := W.exists_nonneg_bound_valueBot
    refine ⟨‖B‖ * C * D, fun ω ↦ (B.le_opNorm₂ _ _).trans ?_⟩
    gcongr
    exacts [hC ω, hD ω]
  bounded_value := by
    obtain ⟨C, hC0, hC⟩ := V.exists_nonneg_bound_value
    obtain ⟨D, hD0, hD⟩ := W.exists_nonneg_bound_value
    refine ⟨V.value.support.card * (W.value.support.card * (‖B‖ * C * D)), fun p' _ ω ↦ ?_⟩
    have hBCD : 0 ≤ ‖B‖ * C * D := by positivity
    simp only [Finsupp.sum, Finsupp.finsetSum_apply, Finset.sum_apply]
    refine (norm_sum_le _ _).trans ?_
    refine (Finset.sum_le_card_nsmul _ _ _ fun p _ ↦ ?_).trans (by rw [nsmul_eq_mul])
    refine (norm_sum_le _ _).trans ?_
    refine (Finset.sum_le_card_nsmul _ _ _ fun q _ ↦ ?_).trans (by rw [nsmul_eq_mul])
    rw [Finsupp.single_apply]
    split_ifs
    · exact (B.le_opNorm₂ _ _).trans (by gcongr; exacts [hC p ω, hD q ω])
    · simpa using hBCD
    · simpa using hBCD

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- Composition of simple processes with values in continuous linear maps. -/
def comp (V : SimpleProcess (F →L[ℝ] G) 𝓕) (W : SimpleProcess (E →L[ℝ] F) 𝓕) :
    SimpleProcess (E →L[ℝ] G) 𝓕 :=
  map₂ (ContinuousLinearMap.compL ℝ E F G) V W

/-- The integral commutes with stopping, for every random time. -/
theorem stoppedProcess_integral {B : E →L[ℝ] F →L[ℝ] G} (V : SimpleProcess E 𝓕)
    (X : ι → Ω → F) (τ : Ω → WithTop ι) :
    stoppedProcess (V ●[B] X) τ = (V ●[B] stoppedProcess X τ) := by
  sorry

/-- The integral against `1_{τ > ⊥} X^τ` is `1_{τ > ⊥} (V ●[B] X)^τ`, for every random time. -/
theorem integral_stopIndicator {B : E →L[ℝ] F →L[ℝ] G} (V : SimpleProcess E 𝓕)
    (X : ι → Ω → F) (τ : Ω → WithTop ι) :
    (V ●[B] stopIndicator τ X) = stopIndicator τ (V ●[B] X) := by
  sorry

/-- The process of `map L V` is `L ∘ V`. -/
theorem coe_map (L : E →L[ℝ] E') (V : SimpleProcess E 𝓕) :
    ⇑(V.map L) = fun t ω ↦ L (V t ω) := by
  sorry

/-- The process of `map₂ B V W` is `B (V t ω) (W t ω)`. -/
theorem coe_map₂ (B : E →L[ℝ] F →L[ℝ] G) (V : SimpleProcess E 𝓕) (W : SimpleProcess F 𝓕) :
    ⇑(map₂ B V W) = fun i ω ↦ B (V i ω) (W i ω) := by
  sorry

/-- **Associativity** of the elementary integral. -/
theorem integral_assoc {H I J : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
    [NormedAddCommGroup I] [NormedSpace ℝ I] [NormedAddCommGroup J] [NormedSpace ℝ J]
    {B₁ : E →L[ℝ] H →L[ℝ] I} {B₂ : F →L[ℝ] G →L[ℝ] H} {B₃ : E →L[ℝ] F →L[ℝ] J}
    {B₄ : J →L[ℝ] G →L[ℝ] I} (hB : ∀ x y z, B₁ x (B₂ y z) = B₄ (B₃ x y) z)
    (V : SimpleProcess E 𝓕) (W : SimpleProcess F 𝓕) (X : ι → Ω → G) :
    integral B₁ V (integral B₂ W X) = integral B₄ (map₂ B₃ V W) X := by
  sorry

/-- **Associativity** of the elementary integral of operator-valued simple processes. -/
theorem integralEval_assoc (X : ι → Ω → E) (V : SimpleProcess (F →L[ℝ] G) 𝓕)
    (W : SimpleProcess (E →L[ℝ] F) 𝓕) :
    (V ●L (W ●L X)) = (comp V W ●L X) := by
  sorry

/-- (New statement.) The elementary integral depends only on the process of `V`. -/
theorem integral_congr_coe {B : E →L[ℝ] F →L[ℝ] G} {V W : SimpleProcess E 𝓕}
    (h : (V : ι → Ω → E) = W) (X : ι → Ω → F) :
    (V ●[B] X) = (W ●[B] X) := by
  sorry

/-- Simple processes are strongly predictable. -/
theorem isStronglyPredictable (V : SimpleProcess E 𝓕) : IsStronglyPredictable 𝓕 V := by
  sorry

/-- On `ℕ`, the elementary integral of `ofNat W n` is the discrete martingale transform. -/
theorem integral_ofNat_apply {𝓕 : Filtration ℕ mΩ} {B : E →L[ℝ] F →L[ℝ] G} (W : ℕ → Ω → E)
    (n : ℕ) (hW0 : StronglyMeasurable[𝓕 0] (W 0))
    (hW : ∀ k < n, StronglyMeasurable[𝓕 k] (W (k + 1))) {C : ℝ} (hC : ∀ k ≤ n, ∀ ω, ‖W k ω‖ ≤ C)
    (X : ℕ → Ω → F) (i : ℕ) (ω : Ω) :
    (ofNat W n hW0 hW hC ●[B] X) i ω =
      ∑ k ∈ Finset.range n with k < i, B (W (k + 1) ω) (X (k + 1) ω - X k ω) := by
  sorry

end SimpleProcess

namespace ElementaryPredictableSet

variable {F G : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The indicator `1_S e` of an elementary predictable set, as a simple process: value
`1_{setBot} e` at `⊥` and height `1_{set p} e` on the interval of `p ∈ I`. -/
def indicator (S : ElementaryPredictableSet 𝓕) (e : E) : SimpleProcess E 𝓕 where
  valueBot := S.setBot.indicator fun _ ↦ e
  value := Finsupp.onFinset S.I (fun p ↦ if p ∈ S.I then (S.set p).indicator fun _ ↦ e else 0)
    (fun p hp ↦ by by_contra h; simp [h] at hp)
  le_of_mem_support_value p hp := S.le_of_mem_I p (Finsupp.support_onFinset_subset hp)
  stronglyMeasurable_valueBot := stronglyMeasurable_const.indicator S.measurableSet_setBot
  stronglyMeasurable_value' p _ := by
    rw [Finsupp.onFinset_apply]
    split_ifs with hpI
    · exact stronglyMeasurable_const.indicator (S.measurableSet_set p hpI)
    · exact stronglyMeasurable_const
  bounded_valueBot := ⟨‖e‖, fun _ ↦ norm_indicator_le_norm_self _ _⟩
  bounded_value := ⟨‖e‖, fun p _ ω ↦ by
    rw [Finsupp.onFinset_apply]
    split_ifs
    · exact norm_indicator_le_norm_self _ _
    · simp⟩

/-- The process of `S.indicator e` is the indicator of the set of `S` times `e`. -/
theorem coe_indicator (S : ElementaryPredictableSet 𝓕) (e : E) :
    ⇑(S.indicator e) = Function.curry ((S : Set (ι × Ω)).indicator fun _ ↦ e) := by
  sorry

/-- The set of an elementary predictable set is predictable. -/
theorem measurableSet_predictable (S : ElementaryPredictableSet 𝓕) :
    MeasurableSet[𝓕.predictable] (S : Set (ι × Ω)) := by
  sorry

/-- The elementary predictable sets generate the predictable σ-algebra. -/
theorem generateFrom_eq_predictable [(Filter.atTop : Filter ι).IsCountablyGenerated] :
    MeasurableSpace.generateFrom {(S : Set (ι × Ω)) | S : ElementaryPredictableSet 𝓕}
      = 𝓕.predictable := by
  sorry

end ElementaryPredictableSet

/-- (New statement.) The process of `ofGridSeq` is Tau Ceti's simple holding. -/
theorem SimpleProcess.coe_ofGridSeq {τ : ℕ → ι} {n : ℕ} {a : ℕ → Ω → ℝ}
    (hτ : MonotoneOn τ (Set.Iic n)) (ha : ∀ j < n, StronglyMeasurable[𝓕 (τ j)] (a j))
    (hb : ∀ j < n, ∃ C, ∀ ω, ‖a j ω‖ ≤ C) :
    ⇑(SimpleProcess.ofGridSeq (𝓕 := 𝓕) τ n a hτ ha hb) = TauCeti.Finance.simpleHolding τ n a := by
  sorry

/-- (New statement.) `ofGridSeq` realizes Tau Ceti's simple holdings and gains. -/
theorem SimpleProcess.integral_ofGridSeq {τ : ℕ → ι} {n : ℕ} {a : ℕ → Ω → ℝ}
    (hτ : MonotoneOn τ (Set.Iic n)) (ha : ∀ j < n, StronglyMeasurable[𝓕 (τ j)] (a j))
    (hb : ∀ j < n, ∃ C, ∀ ω, ‖a j ω‖ ≤ C) (X : ι → Ω → ℝ) :
    (SimpleProcess.integral (ContinuousLinearMap.mul ℝ ℝ)
        (SimpleProcess.ofGridSeq (𝓕 := 𝓕) τ n a hτ ha hb) X)
      = TauCeti.Finance.simpleGains τ n a X := by
  sorry

end SimpleProcess

section SimpleProcessRestrict

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] {mΩ : MeasurableSpace Ω}
  {𝓕 : Filtration ι mΩ} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]
  {B : E →L[ℝ] F →L[ℝ] G}

namespace SimpleProcess

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The largest right endpoint of the intervals of a simple process: the process vanishes after
it. -/
def endTime (W : SimpleProcess E 𝓕) : ι := W.value.support.sup Prod.snd

-- Definition from brownian-motion, file `StochasticIntegral/SimpleProcess.lean`, by
-- Rémy Degenne, Thomas Zhu.
/-- The simple process `1_{(s, ∞) × S} W`, for `S ∈ 𝓕 s`. -/
def restrictIoi (W : SimpleProcess E 𝓕) (s : ι) {S : Set Ω}
    (hS : MeasurableSet[𝓕 s] S) : SimpleProcess E 𝓕 :=
  map₂ (ContinuousLinearMap.lsmul ℝ ℝ)
    ((ElementaryPredictableSet.IocProd s (max s W.endTime) hS).indicator (1 : ℝ)) W

/-- A simple process vanishes after its end time. -/
theorem apply_eq_zero_of_endTime_lt (W : SimpleProcess E 𝓕) {t : ι} (ht : W.endTime < t)
    (ω : Ω) :
    W t ω = 0 := by
  sorry

open scoped Classical in
/-- The value of `1_{(s, ∞) × S} W` at `(t, ω)`. -/
theorem restrictIoi_apply (W : SimpleProcess E 𝓕) (s : ι) {S : Set Ω}
    (hS : MeasurableSet[𝓕 s] S) (t : ι) (ω : Ω) :
    W.restrictIoi s hS t ω = if ω ∈ S ∧ s < t then W t ω else 0 := by
  sorry

/-- The elementary integral of `1_{(s, ∞) × S} W` is `1_S ((W ●[B] X)_t - (W ●[B] X)_{t ∧ s})`. -/
theorem integral_restrictIoi (W : SimpleProcess E 𝓕) (s : ι) {S : Set Ω}
    (hS : MeasurableSet[𝓕 s] S) (X : ι → Ω → F) (t : ι) (ω : Ω) :
    (W.restrictIoi s hS ●[B] X) t ω =
      S.indicator (fun ω ↦ (W ●[B] X) t ω - (W ●[B] X) (min t s) ω) ω := by
  sorry

end SimpleProcess

end SimpleProcessRestrict

open scoped SimpleProcess

/-! ## Layer 2: Martingales on a general time set -/

/-! ### §2.1 Optional sampling and maximal inequalities -/

section OptionalSampling

variable {ι Ω E : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [OrderBot ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace.PseudoMetrizableSpace ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- **Optional sampling** for martingales with almost surely right-continuous paths, on a general
index. Replaces Tau Ceti's `Martingale.stoppedValue_ae_eq_condExp_of_le_of_ae_isRightContinuous`
(time `ℝ≥0`). Mathlib's unprimed `MeasureTheory.Martingale.stoppedValue_min_ae_eq_condExp` is the
case of a locally finite index. -/
theorem Martingale.stoppedValue_min_ae_eq_condExp' {X : ι → Ω → E} (hX : Martingale X 𝓕 P)
    (hprog : IsStronglyProgressive 𝓕 X) (hRC : ∀ᵐ ω ∂P, IsRightContinuous (X · ω))
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) (hσ : IsStoppingTime 𝓕 σ) {n : ι}
    (hτn : ∀ ω, τ ω ≤ n) :
    stoppedValue X (fun ω ↦ min (τ ω) (σ ω)) =ᵐ[P] P[stoppedValue X τ | hσ.measurableSpace] := by
  sorry

/-- The stopped process of a martingale with almost surely right-continuous paths is a
martingale. Replaces Tau Ceti's `Martingale.stoppedProcess_of_ae_isRightContinuous`. -/
theorem Martingale.stoppedProcess {X : ι → Ω → E} (hX : Martingale X 𝓕 P)
    (hprog : IsStronglyProgressive 𝓕 X) (hRC : ∀ᵐ ω ∂P, IsRightContinuous (X · ω))
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    Martingale (stoppedProcess X τ) 𝓕 P := by
  sorry

/-- `L¹` bound for a right-continuous real submartingale at a bounded stopping time. -/
theorem Submartingale.integral_abs_stoppedValue_le {X : ι → Ω → ℝ} (hX : Submartingale X 𝓕 P)
    (hRC : ∀ ω, IsRightContinuous (X · ω)) {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) {k : ι}
    (hτk : ∀ ω, τ ω ≤ k) :
    Integrable (stoppedValue X τ) P ∧
      ∫ ω, |stoppedValue X τ ω| ∂P ≤ 2 * ∫ ω, max (X k ω) 0 ∂P - ∫ ω, X ⊥ ω ∂P := by
  sorry

/-- **Optional sampling** for right-continuous real submartingales. -/
theorem Submartingale.stoppedValue_min_ae_le_condExp {X : ι → Ω → ℝ} (hX : Submartingale X 𝓕 P)
    (hRC : ∀ ω, IsRightContinuous (X · ω)) {τ σ : Ω → WithTop ι} {k : ι}
    (hτk : ∀ᵐ ω ∂P, τ ω ≤ k) (hσ : IsStoppingTime 𝓕 σ) (hτ : IsStoppingTime 𝓕 τ) :
    stoppedValue X (τ ⊓ σ) ≤ᵐ[P] P[stoppedValue X τ | hσ.measurableSpace] := by
  sorry

/-- The stopped process of a right-continuous real submartingale is a submartingale. -/
theorem Submartingale.stoppedProcess_of_approximable {X : ι → Ω → ℝ} (hX : Submartingale X 𝓕 P)
    (hRC : ∀ ω, IsRightContinuous (X · ω)) {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    Submartingale (stoppedProcess X τ) 𝓕 P := by
  sorry

/-- **Doob's `Lᵖ` inequality over all times** for a right-continuous Banach-valued martingale.
The finite-horizon form is Tau Ceti's `Martingale.lintegral_iSup_eNorm_rpow_le`. -/
theorem integral_iSup_norm_rpow_le {X : ι → Ω → E} (hX : Martingale X 𝓕 P)
    (hRC : ∀ ω, IsRightContinuous (X · ω)) {p : ℝ} (hp : 1 < p) :
    ∫⁻ ω, (⨆ t, ‖X t ω‖ₑ) ^ p ∂P ≤
      ENNReal.ofReal ((p / (p - 1)) ^ p) * ⨆ t, ∫⁻ ω, ‖X t ω‖ₑ ^ p ∂P := by
  sorry

end OptionalSampling

/-! ### §2.2 Martingales in spaces with the Radon–Nikodym property -/

section RadonNikodym

/-- A Hilbert space has the Radon–Nikodym property (it is reflexive). -/
theorem InnerProductSpace.hasRNP {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H]
    [InnerProductSpace 𝕜 H] [NormedSpace ℝ H] [IsScalarTower ℝ 𝕜 H] [CompleteSpace H] :
    TauCeti.HasRNP H := by
  sorry

/-- A vector measure dominated by a finite measure has a density bounded by `1`. -/
theorem HasRNP.exists_withDensityᵥ_eq_of_forall_enorm_le {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] (hE : TauCeti.HasRNP E) {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) [IsFiniteMeasure μ] (ν : VectorMeasure Ω E)
    (hν : ∀ s, MeasurableSet s → ‖ν s‖ₑ ≤ μ s) :
    ∃ f : Ω → E, StronglyMeasurable f ∧ (∀ ω, ‖f ω‖ ≤ 1) ∧ μ.withDensityᵥ f = ν := by
  sorry

/-- **Closed martingales**: in a space with the Radon–Nikodym property, a uniformly integrable
martingale indexed by a directed set is closed. -/
theorem Martingale.exists_ae_eq_condExp_of_uniformIntegrable {ι Ω E : Type*} [Preorder ι]
    [IsDirectedOrder ι] {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
    [NormedAddCommGroup E] [NormedSpace ℝ E] (hE : TauCeti.HasRNP E) {𝓕 : Filtration ι mΩ}
    {X : ι → Ω → E} (hX : Martingale X 𝓕 P) (hUI : UniformIntegrable X 1 P) :
    ∃ Z : Ω → E, StronglyMeasurable[⨆ i, 𝓕 i] Z ∧ Integrable Z P ∧
      ∀ i, X i =ᵐ[P] P[Z | 𝓕 i] := by
  sorry

end RadonNikodym

/-! ### §2.3 Uniform integrability -/

section UniformIntegrability

variable {ι Ω E : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [OrderBot ι]
  [SecondCountableTopology ι] {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- A right-continuous martingale closed by `Z` converges almost surely to `Z`. -/
theorem Martingale.ae_tendsto_of_ae_eq_condExp {X : ι → Ω → E} (hX : Martingale X 𝓕 P)
    (hRC : ∀ ω, IsRightContinuous (X · ω)) {Z : Ω → E}
    (hZ_sm : AEStronglyMeasurable[⨆ i, 𝓕 i] Z P) (hZ_int : Integrable Z P)
    (hZ : ∀ i, X i =ᵐ[P] P[Z | 𝓕 i]) :
    ∀ᵐ ω ∂P, Tendsto (X · ω) atTop (𝓝 (Z ω)) := by
  sorry

/-- **Optional sampling at infinity** for a right-continuous uniformly integrable martingale with
values in a space with the Radon–Nikodym property. -/
theorem Martingale.condExp_limitProcess_ae_eq_stoppedValue' [MeasurableSpace ι] [BorelSpace ι]
    [TopologicalSpace.PseudoMetrizableSpace ι] (hE : TauCeti.HasRNP E) {X : ι → Ω → E}
    (hX : Martingale X 𝓕 P) (hUI : UniformIntegrable X 1 P)
    (hRC : ∀ ω, IsRightContinuous (X · ω)) {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    P[𝓕.limitProcess X P | hτ.measurableSpace] =ᵐ[P] Filtration.stoppedValue' X τ 𝓕 P := by
  sorry

end UniformIntegrability

/-! ### §2.4 Quasimartingales and càdlàg modifications -/

section Quasimartingale

variable {ι Ω F : Type*} [LinearOrder ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A process `X` with values in a normed space `F` is a **quasimartingale** if it is adapted and
integrable, and if at each time `t` the expectations of the elementary integrals `(V ●L X)_t` of the
simple processes `V` with values in the unit ball of the dual `F*` are bounded from above. -/
structure IsQuasimartingale [OrderBot ι] (𝓕 : Filtration ι mΩ) (X : ι → Ω → F) (P : Measure Ω) :
    Prop where
  stronglyAdapted : StronglyAdapted 𝓕 X
  integrable : ∀ t, Integrable (X t) P
  boundedVariation : ∀ t, ∃ C, ∀ V : SimpleProcess (F →L[ℝ] ℝ) 𝓕, (∀ s ω, ‖V s ω‖ ≤ 1) →
    P[(V ●L X) t] ≤ C

/-- The minimal bound on the variation of a real process: the supremum of the expectations
`E[(1_S ● X)_t]` over the elementary predictable sets `S`. -/
def variationBound [OrderBot ι] (X : ι → Ω → ℝ) (𝓕 : Filtration ι mΩ) (P : Measure Ω) (t : ι) :
    ℝ :=
  ⨆ S : ElementaryPredictableSet 𝓕, P[(S.indicator (1 : ℝ) ● X) t]

/-- **Real quasimartingales through indicators.** -/
theorem isQuasimartingale_iff_integral_indicator_le [OrderBot ι] {𝓕 : Filtration ι mΩ}
    {P : Measure Ω} [IsFiniteMeasure P] {X : ι → Ω → ℝ} :
    IsQuasimartingale 𝓕 X P ↔ StronglyAdapted 𝓕 X ∧ (∀ t, Integrable (X t) P) ∧
      ∀ t, ∃ C : ℝ, ∀ (n : ℕ) (s : ℕ → ι) (A : ℕ → Set Ω), Monotone s → s n ≤ t →
        (∀ k, MeasurableSet[𝓕 (s k)] (A k)) →
        ∫ ω, ∑ k ∈ Finset.range n, (A k).indicator (fun ω ↦ X (s (k + 1)) ω - X (s k) ω) ω ∂P
          ≤ C := by
  sorry

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/MaximalInequality.lean`, by Rohit Manokaran, Rémy Degenne.
/-- The event that `X` makes `m` alternations from at most `a` to at least `b` at increasing
times of the finite set `F`. -/
def altSet (X : ι → Ω → ℝ) (F : Finset ι) (a b : ℝ) (m : ℕ) : Set Ω :=
  {ω | ∃ c : ℕ → ι, (∀ i, i + 1 < 2 * m → c i < c (i + 1)) ∧ (∀ i < 2 * m, c i ∈ F)
    ∧ (∀ i < m, X (c (2 * i)) ω ≤ a) ∧ (∀ i < m, b ≤ X (c (2 * i + 1)) ω)}

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/MaximalInequality.lean`, by Rohit Manokaran, Rémy Degenne.
/-- Infinitely many alternations of `X` between `a` and `b` at times of `T` below `t`. -/
def infiniteAlt (T : Set ι) (t : ι) (X : ι → Ω → ℝ) (a b : ℝ) : Set Ω :=
  ⋂ m : ℕ, ⋃ F ∈ {F : Finset ι | ↑F ⊆ T ∩ Set.Iic t}, altSet X F a b m

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/CadlagModification.lean`, by Kexing Ying, Rohit Manokaran,
-- Rémy Degenne.
/-- On this set, the path of `X` along `T` before `d` is bounded and has finitely many
alternations between any two rationals. -/
def regularitySet (T : Set ι) (X : ι → Ω → ℝ) (d : ι) : Set Ω :=
  {ω | (∀ (q r : ℚ), q < r → ω ∉ infiniteAlt T d X q r) ∧
    (∃ M : ℕ, ∀ s ∈ T ∩ Set.Iic d, |X s ω| ≤ M + 1)}

variable [TopologicalSpace ι]

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/CadlagModification.lean`, by Kexing Ying, Rohit Manokaran,
-- Rémy Degenne.
/-- `R` is a regularity family for `X` along `T`: on `R d`, the path along `T` has right limits
before `d` and left limits up to `d`. -/
structure IsRegularityFamily {E : Type*} [TopologicalSpace E] (T : Set ι) (X : ι → Ω → E)
    (R : ι → Set Ω) : Prop where
  anti : Antitone R
  exists_tendsto_nhdsGT ⦃x d : ι⦄ ⦃ω : Ω⦄ (hxd : x < d) (hω : ω ∈ R d) :
    ∃ l, Tendsto (X · ω) (𝓝[T ∩ Set.Ioi x] x) (𝓝 l)
  exists_tendsto_nhdsLT ⦃x d : ι⦄ ⦃ω : Ω⦄ (hxd : x ≤ d) (hω : ω ∈ R d) :
    ∃ l, Tendsto (X · ω) (𝓝[T ∩ Set.Iio x] x) (𝓝 l)

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/CadlagModification.lean`, by Kexing Ying, Rohit Manokaran,
-- Rémy Degenne.
/-- The union of the `R s` for `s ∈ T`, `s > d`, and for `s ≥ d` isolated on the right. -/
def regularitySetRight (T : Set ι) (R : ι → Set Ω) (d : ι) : Set Ω :=
  ⋃ s ∈ (T ∩ Set.Ioi d) ∪ ({s | 𝓝[>] s = ⊥} ∩ Set.Ici d), R s

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/CadlagModification.lean`, by Kexing Ying, Rohit Manokaran,
-- Rémy Degenne.
/-- A countable dense set of times containing every time isolated on the right. -/
noncomputable def regularityTimes (ι : Type*) [Preorder ι] [TopologicalSpace ι]
    [SecondCountableTopology ι] : Set ι :=
  denseCountable ι ∪ {t | 𝓝[>] t = ⊥}

variable [SecondCountableTopology ι] {E : Type*} [NormedAddCommGroup E]

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/CadlagModification.lean`, by Kexing Ying, Rohit Manokaran,
-- Rémy Degenne.
/-- The right-continuous modification of `X` along the regularity family `R`. -/
noncomputable def rightContModifOf (R : ι → Set Ω) (X : ι → Ω → E) (t : ι) (ω : Ω) : E :=
  open Classical in
  if ω ∈ regularitySetRight (regularityTimes ι) R t
    then Function.rightLimWithin (X · ω) (regularityTimes ι) t else 0

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/CadlagModification.lean`, by Kexing Ying, Rohit Manokaran,
-- Rémy Degenne.
/-- The càdlàg modification of `X` along the regularity family `R`. -/
noncomputable def cadlagModifOf (R : ι → Set Ω) (X : ι → Ω → E) (t : ι) (ω : Ω) : E :=
  open Classical in
  if ∀ t, ω ∈ regularitySetRight (regularityTimes ι) R t then rightContModifOf R X t ω else 0

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/CadlagModification.lean`, by Kexing Ying, Rohit Manokaran,
-- Rémy Degenne.
/-- The càdlàg modification of a real quasimartingale. -/
noncomputable def cadlagModifReal (X : ι → Ω → ℝ) : ι → Ω → ℝ :=
  cadlagModifOf (regularitySet (regularityTimes ι) X) X

/-- A countable set whose closure contains the values of `X t`, `t ∈ T`, if there is one. -/
noncomputable def denseValues (T : Set ι) (X : ι → Ω → E) : Set E :=
  open Classical in
  if h : TopologicalSpace.IsSeparable (⋃ t ∈ T, Set.range (X t)) then h.choose else ∅

/-- Regularity set for a Banach-valued process: total boundedness of the path along `T` before
`d`, and regularity of the distances to the points of `denseValues T X`. -/
def vectorRegularitySet (T : Set ι) (X : ι → Ω → E) (d : ι) : Set Ω :=
  {ω | ⋃ t ∈ T, Set.range (X t) ⊆ closure (denseValues T X) ∧
    (∀ e ∈ denseValues T X, ω ∈ regularitySet T (fun t ω ↦ ‖X t ω - e‖) d) ∧
    TotallyBounded ((X · ω) '' (T ∩ Set.Iic d))}

/-- The càdlàg modification of a Banach-valued martingale. -/
noncomputable def cadlagModif (X : ι → Ω → E) : ι → Ω → E :=
  cadlagModifOf (vectorRegularitySet (regularityTimes ι) X) X

variable [OrderTopology ι] [OrderBot ι] {𝓕 : Filtration ι mΩ} {P : Measure Ω} [IsFiniteMeasure P]

/-- The paths of the càdlàg modification are càdlàg, for every `ω`. -/
theorem isCadlag_cadlagModifReal (X : ι → Ω → ℝ) (ω : Ω) :
    IsCadlag (cadlagModifReal X · ω) := by
  sorry

/-- The càdlàg modification of a real quasimartingale differs from it at countably many times
only. -/
theorem countable_not_cadlagModifReal_ae_eq {X : ι → Ω → ℝ} (hX : IsQuasimartingale 𝓕 X P) :
    {t | ¬ cadlagModifReal X t =ᵐ[P] X t}.Countable := by
  sorry

/-- A real submartingale on a right-continuous filtration is modified by `cadlagModifReal` at the
times where its expectation is right-continuous. -/
theorem Submartingale.cadlagModifReal_ae_eq [𝓕.IsRightContinuous] {X : ι → Ω → ℝ}
    (hX : Submartingale X 𝓕 P) (t : ι)
    (hXRC : Tendsto (fun s ↦ P[X s]) (𝓝[>] t) (𝓝 (P[X t]))) :
    cadlagModifReal X t =ᵐ[P] X t := by
  sorry

/-- **Càdlàg modification of Banach-valued martingales**: no separability and no Radon–Nikodym
property. -/
theorem Martingale.martingale_cadlagModif [NormedSpace ℝ E] [CompleteSpace E]
    [𝓕.IsRightContinuous] [𝓕.IsComplete P] {X : ι → Ω → E} (hX : Martingale X 𝓕 P) :
    Martingale (cadlagModif X) 𝓕 P ∧ (∀ ω, IsCadlag (cadlagModif X · ω)) ∧
      ∀ t, cadlagModif X t =ᵐ[P] X t := by
  sorry

/-- A martingale with paths almost surely right-continuous at each fixed time is a martingale for
the right-continuous hull of the filtration. Replaces Tau Ceti's `Martingale.rightCont`. -/
theorem Martingale.rightCont' [NormedSpace ℝ E] [CompleteSpace E] {X : ι → Ω → E}
    (hX : Martingale X 𝓕 P)
    (hRC : ∀ s, ∀ᵐ ω ∂P, ContinuousWithinAt (X · ω) (Set.Ioi s) s) :
    Martingale X 𝓕.rightCont P := by
  sorry

/-- Zeros of nonnegative martingales: replaces Tau Ceti's
`Martingale.ae_terminal_pos_imp_forall_pos` (time `ℝ≥0`, continuous paths). -/
theorem Martingale.ae_terminal_pos_imp_forall_pos' {M : ι → Ω → ℝ} (hM : Martingale M 𝓕 P)
    {T : ι} (hRC : ∀ᵐ ω ∂P, ∀ t ≤ T, ContinuousWithinAt (M · ω) (Set.Ioi t) t)
    (hT : 0 ≤ᵐ[P] M T) :
    ∀ᵐ ω ∂P, 0 < M T ω → ∀ t ≤ T, 0 < M t ω := by
  sorry

end Quasimartingale

/-! ### §2.5 Localization -/

section Localization

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}

/-- A stable property which holds locally holds along a localizing sequence which is monotone
everywhere. -/
theorem IsStable.exists_monotone_localSeq [Zero E] [FirstCountableTopology ι]
    [𝓕.IsRightContinuous] {p : (ι → Ω → E) → Prop} {X : ι → Ω → E} (hp : IsStable 𝓕 p)
    (hX : Locally p 𝓕 X P) :
    ∃ τ : ℕ → Ω → WithTop ι, IsLocalizingSequence 𝓕 τ P ∧ (∀ ω, Monotone (τ · ω)) ∧
      ∀ n, p (stopIndicator (τ n) X) := by
  sorry

/-- **Gluing** of compatible adapted càdlàg processes along times tending to `⊤`. -/
theorem exists_stopIndicator_eq_of_compatible [TopologicalSpace E]
    [TopologicalSpace.PseudoMetrizableSpace E] [Zero E] [𝓕.IsComplete P]
    {τ : ℕ → Ω → WithTop ι} (hτ : ∀ᵐ ω ∂P, Tendsto (τ · ω) atTop (𝓝 ⊤))
    {X : ℕ → ι → Ω → E} (hX : ∀ n, StronglyAdapted 𝓕 (X n))
    (hX_cadlag : ∀ n ω, IsCadlag (X n · ω))
    (h_comp : ∀ n m, n ≤ m → ∀ᵐ ω ∂P, ∀ t, stopIndicator (τ n) (X m) t ω = X n t ω) :
    ∃ Y : ι → Ω → E, StronglyAdapted 𝓕 Y ∧ (∀ ω, IsCadlag (Y · ω)) ∧
      ∀ n, ∀ᵐ ω ∂P, ∀ t, stopIndicator (τ n) Y t ω = X n t ω := by
  sorry

-- Definition from brownian-motion, file `StochasticIntegral/LocalizingLeastGE.lean`, by
-- Rémy Degenne, Yongxi Lin.
/-- `X` stopped at the first time its norm reaches `r`, and set to `0` where that time is `⊥`. -/
noncomputable def stoppedAtNorm [NormedAddCommGroup E] (X : ι → Ω → E) (r : ℝ) : ι → Ω → E :=
  stoppedProcess (fun i ↦ {ω | ⊥ < leastGE (fun i ω ↦ ‖X i ω‖) r ω}.indicator (X i))
    (leastGE (fun i ω ↦ ‖X i ω‖) r)

/-- The first times at which a real adapted càdlàg process reaches the levels `n` form a
localizing sequence. -/
theorem isLocalizingSequence_leastGE [PolishSpace ι] [MeasurableSpace ι] [BorelSpace ι]
    {X : ι → Ω → ℝ} (hX : StronglyAdapted 𝓕 X) (hc : ∀ ω, IsCadlag (X · ω))
    [𝓕.IsComplete P] [𝓕.IsRightContinuous] [IsFiniteMeasure P] :
    IsLocalizingSequence 𝓕 (fun n ↦ leastGE X n) P := by
  sorry

end Localization

/-! ### §2.6 Local martingales -/

section LocalMartingale

variable {ι Ω E : Type*} [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] {mΩ : MeasurableSpace Ω} {P : Measure Ω}
  {𝓕 : Filtration ι mΩ}

/-- A process is a local martingale if it is locally a martingale with càdlàg paths. -/
def IsLocalMartingale (X : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω := by volume_tac) :
    Prop :=
  Locally (fun X ↦ Martingale X 𝓕 P ∧ ∀ ω, IsCadlag (X · ω)) 𝓕 X P

/-- A process is a local submartingale if it is locally a submartingale with càdlàg paths. -/
def IsLocalSubmartingale [LE E] (X : ι → Ω → E) (𝓕 : Filtration ι mΩ)
    (P : Measure Ω := by volume_tac) : Prop :=
  Locally (fun X ↦ Submartingale X 𝓕 P ∧ ∀ ω, IsCadlag (X · ω)) 𝓕 X P

/-- A square-integrable martingale: a martingale with càdlàg paths bounded in `L²`. The Hilbert
space `ℳ²` of these processes is SemimartingaleIntegration §2.1. -/
structure IsSquareIntegrable (X : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop where
  martingale : Martingale X 𝓕 P
  cadlag : ∀ ω, IsCadlag (X · ω)
  bounded : ⨆ i, eLpNorm (X i) 2 P < ∞

/-- A locally square-integrable martingale. -/
def IsLocallySquareIntegrable (X : ι → Ω → E) (𝓕 : Filtration ι mΩ)
    (P : Measure Ω := by volume_tac) : Prop :=
  Locally (fun Y ↦ IsSquareIntegrable Y 𝓕 P) 𝓕 X P

/-- For a process with càdlàg paths, the two notions of local martingale agree. -/
theorem isLocalMartingale_iff_locally_martingale {X : ι → Ω → E} (hX : ∀ ω, IsCadlag (X · ω)) :
    IsLocalMartingale X 𝓕 P ↔ Locally (fun Y ↦ Martingale Y 𝓕 P) 𝓕 X P := by
  sorry

/-- The square of the norm of a locally square-integrable martingale is a local submartingale. -/
theorem IsLocallySquareIntegrable.isLocalSubmartingale_sq_norm [SigmaFiniteFiltration P 𝓕]
    [CompleteSpace E] {X : ι → Ω → E} (hX : IsLocallySquareIntegrable X 𝓕 P) :
    IsLocalSubmartingale (fun t ω ↦ ‖X t ω‖ ^ 2) 𝓕 P := by
  sorry

variable [SecondCountableTopology ι] [TopologicalSpace.PseudoMetrizableSpace ι] [CompleteSpace E]
  [IsFiniteMeasure P]

/-- Martingales with càdlàg paths form a stable class. -/
theorem isStable_martingale :
    IsStable 𝓕 (fun (X : ι → Ω → E) ↦ Martingale X 𝓕 P ∧ ∀ ω, IsCadlag (X · ω)) := by
  sorry

/-- Real submartingales with càdlàg paths form a stable class. -/
theorem isStable_submartingale :
    IsStable 𝓕 (fun (X : ι → Ω → ℝ) ↦ Submartingale X 𝓕 P ∧ ∀ ω, IsCadlag (X · ω)) := by
  sorry

/-- The sum of two local martingales is a local martingale. -/
theorem IsLocalMartingale.add {X Y : ι → Ω → E} (hX : IsLocalMartingale X 𝓕 P)
    (hY : IsLocalMartingale Y 𝓕 P) : IsLocalMartingale (X + Y) 𝓕 P := by
  sorry

/-- A real local martingale is locally a uniformly integrable martingale. -/
theorem IsLocalMartingale.locally_martingale_uniformIntegrable {M : ι → Ω → ℝ}
    (hM : IsLocalMartingale M 𝓕 P) :
    Locally (fun M ↦ Martingale M 𝓕 P ∧ UniformIntegrable M 1 P) 𝓕 M P := by
  sorry

/-- A local martingale with bounded jumps is locally square-integrable. -/
theorem IsLocalMartingale.isLocallySquareIntegrable_of_jump_le {ι : Type*}
    [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι] [OrderTopology ι] [PolishSpace ι]
    {𝓕 : Filtration ι mΩ} [𝓕.IsComplete P] [𝓕.IsRightContinuous] {X : ι → Ω → E}
    (hX : IsLocalMartingale X 𝓕 P) {C : ℝ} (hC : 0 ≤ C)
    (h_jump : ∀ᵐ ω ∂P, ∀ t, ‖Function.jump (X · ω) t‖ ≤ C) :
    IsLocallySquareIntegrable X 𝓕 P := by
  sorry

end LocalMartingale

/-! ### §2.7 Class D and class DL -/

section ClassD

variable {ι Ω E : Type*} [NormedAddCommGroup E] {mΩ : MeasurableSpace Ω} {P : Measure Ω}

/-- The running supremum `(t, ω) ↦ sup_{s ≤ t} ‖X s ω‖` is strongly measurable on `ι × Ω`. -/
def HasStronglyMeasurableSupProcess [LinearOrder ι] [MeasurableSpace ι] (X : ι → Ω → E) : Prop :=
  StronglyMeasurable (fun (tω : ι × Ω) ↦ ⨆ s ≤ tω.1, ‖X s tω.2‖ₑ)

/-- `X` has integrable supremum on every `[⊥, t]`. -/
def HasIntegrableSup [LinearOrder ι] [MeasurableSpace ι] (X : ι → Ω → E)
    (P : Measure Ω := by volume_tac) : Prop :=
  HasStronglyMeasurableSupProcess (mΩ := mΩ) X ∧ ∀ t, Integrable (fun ω ↦ ⨆ s ≤ t, ‖X s ω‖ₑ) P

/-- `X` has locally integrable supremum. -/
def HasLocallyIntegrableSup [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
    [MeasurableSpace ι] (X : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω := by volume_tac) :
    Prop :=
  Locally (HasIntegrableSup · P) 𝓕 X P

variable [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι] {𝓕 : Filtration ι mΩ}

/-- Tau Ceti's class D (bounded stopping times) agrees, for a strongly progressive process, with
the class D of the literature (finite stopping times). -/
theorem isClassD_iff_uniformIntegrable_finite {X : ι → Ω → E} (hX : IsStronglyProgressive 𝓕 X) :
    TauCeti.IsClassD X 𝓕 P ↔ UniformIntegrable
      (fun τ : {T : Ω → WithTop ι // IsStoppingTime 𝓕 T ∧ ∀ ω, T ω ≠ ⊤} ↦ stoppedValue X τ.1)
      1 P := by
  sorry

/-- A martingale with almost surely right-continuous paths is of class DL. Replaces Tau Ceti's
`Martingale.isClassDL_of_ae_isRightContinuous` (time `ℝ≥0`). -/
theorem Martingale.isClassDL [NormedSpace ℝ E] [CompleteSpace E] [IsFiniteMeasure P]
    [TopologicalSpace.PseudoMetrizableSpace ι] {X : ι → Ω → E} (hX : Martingale X 𝓕 P)
    (hprog : IsStronglyProgressive 𝓕 X) (hRC : ∀ᵐ ω ∂P, IsRightContinuous (X · ω)) :
    TauCeti.IsClassDL X 𝓕 P := by
  sorry

/-- A real local submartingale is locally of class D. -/
theorem IsLocalSubmartingale.locally_isClassD_real {ι : Type*}
    [ConditionallyCompleteLinearOrderBot ι]
    [TopologicalSpace ι] [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
    [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsComplete P] [𝓕.IsRightContinuous]
    {X : ι → Ω → ℝ} (hX : IsLocalSubmartingale X 𝓕 P) :
    Locally (fun Y ↦ IsStronglyProgressive 𝓕 Y ∧ TauCeti.IsClassD Y 𝓕 P) 𝓕 X P := by
  sorry

end ClassD

/-! ## Layer 3: The Doob–Meyer decomposition -/

/-! ### §3.1 Komlós lemmas -/

/-- **Komlós lemma in `L¹`** for a uniformly integrable sequence with values in a Hilbert space. -/
theorem komlos_L1 {Ω E : Type*} {mΩ : MeasurableSpace Ω} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {f : ℕ → Ω → E} {P : Measure Ω}
    [IsFiniteMeasure P] (hf : UniformIntegrable f 1 P) :
    ∃ (g : ℕ → Ω → E) (glim : Ω → E), MemLp glim 1 P ∧
      (∀ n, g n ∈ convexHull ℝ (Set.range fun m ↦ f (n + m))) ∧
      Tendsto (fun n ↦ eLpNorm (g n - glim) 1 P) atTop (𝓝 0) := by
  sorry

/-- **Truncated Komlós lemma in `L²`** with one choice of forward convex weights for all
truncation levels. -/
theorem komlos_convergence_L2 {Ω E : Type*} {mΩ : MeasurableSpace Ω} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [CompleteSpace E] {f : ℕ → Ω → E} {P : Measure Ω} [IsFiniteMeasure P]
    (hf : ∀ n, AEStronglyMeasurable (f n) P) :
    ∃ η : ℕ → Convexity.StdSimplex ℝ ℕ, (∀ n, ∀ m < n, (η n).weights m = 0) ∧
      ∀ i : ℕ, ∃ lim : Ω → E, MemLp lim 2 P ∧
        Tendsto (fun n ↦ eLpNorm ((η n).weights.sum
          (fun m c ↦ c • {ω | ‖f m ω‖ ≤ (i : ℝ)}.indicator (f m)) - lim) 2 P) atTop (𝓝 0) := by
  sorry

/-! ### §3.2 Doob–Meyer for class D -/

/-- **Doob–Meyer decomposition** of a càdlàg submartingale of class D, on an index with a last
time. -/
theorem IsClassD.doob_meyer {ι Ω : Type*} [CompleteLinearOrder ι] [TopologicalSpace ι]
    [OrderTopology ι] [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
    {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P] {S : ι → Ω → ℝ}
    {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]
    (hd : TauCeti.IsClassD S 𝓕 P) (hs : Submartingale S 𝓕 P) (hc : ∀ ω, IsCadlag (S · ω)) :
    ∃ (M A : ι → Ω → ℝ), S = M + A ∧ Martingale M 𝓕 P ∧ (∀ ω, IsCadlag (M · ω)) ∧
      IsStronglyPredictable 𝓕 A ∧ (∀ ω, IsCadlag (A · ω)) ∧ (∀ ω, Monotone (A · ω)) ∧
      A ⊥ = 0 := by
  sorry

/-! ### §3.3 Uniqueness and the Doléans measure of an increasing process -/

section Doleans

variable {ι Ω : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [PolishSpace ι] [MeasurableSpace ι] [BorelSpace ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω}

-- Definition from brownian-motion, file `StochasticIntegral/MonotoneProcess.lean`, by Yongxi Lin.
/-- The kernel `ω ↦ dX(ω)` of the Stieltjes measures of the paths of `X`, or `0` if this map is
not measurable. -/
noncomputable def kernelOfRightContAdaptedMono (X : ι → Ω → ℝ) : Kernel Ω ι :=
  open Classical in
  if h : Measurable fun ω ↦ stieltjesMeasureOfMono (X · ω) then
    ⟨fun ω ↦ stieltjesMeasureOfMono (X · ω), h⟩
  else 0

/-- The **Doléans measure** `C ↦ E[∫ 1_C(t, ω) dA_t(ω)]` of a process `A` on `ι × Ω`. -/
noncomputable def doleansMeasureOfMono (P : Measure Ω) (A : ι → Ω → ℝ) : Measure (ι × Ω) :=
  (P ⊗ₘ kernelOfRightContAdaptedMono A).map Prod.swap

variable [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}

/-- If `A - B` is a martingale, `E[∫ H dA] = E[∫ H dB]` for every bounded predictable `H`. -/
theorem integral_integral_stieltjesMeasureOfMono_eq_of_martingale {A B : ι → Ω → ℝ}
    (hA : Adapted 𝓕 A) (hA_rc : ∀ ω, IsRightContinuous (A · ω)) (hA_mono : ∀ ω, Monotone (A · ω))
    (hB : Adapted 𝓕 B) (hB_rc : ∀ ω, IsRightContinuous (B · ω)) (hB_mono : ∀ ω, Monotone (B · ω))
    [OrderTop ι] (hA_int : ∀ t, Integrable (A t) P) (hB_int : ∀ t, Integrable (B t) P)
    (hAB : Martingale (A - B) 𝓕 P) {H : ι × Ω → ℝ} {C : ℝ}
    (hH : StronglyMeasurable[𝓕.predictable] H) (hC : ∀ p, |H p| ≤ C) :
    ∫ ω, ∫ s, H (s, ω) ∂(stieltjesMeasureOfMono (A · ω)) ∂P
      = ∫ ω, ∫ s, H (s, ω) ∂(stieltjesMeasureOfMono (B · ω)) ∂P := by
  sorry

/-- **Uniqueness of the Doob–Meyer decomposition.** -/
theorem doob_meyer_unique {M M' A A' : ι → Ω → ℝ} (h : M + A = M' + A')
    (hM : Martingale M 𝓕 P) (hM' : Martingale M' 𝓕 P)
    (hA : IsStronglyPredictable 𝓕 A) (hA_rc : ∀ ω, IsRightContinuous (A · ω))
    (hA_mono : ∀ ω, Monotone (A · ω)) (hA_int : ∀ t, Integrable (A t) P)
    (hA' : IsStronglyPredictable 𝓕 A') (hA'_rc : ∀ ω, IsRightContinuous (A' · ω))
    (hA'_mono : ∀ ω, Monotone (A' · ω)) (hA'_int : ∀ t, Integrable (A' t) P)
    (h_bot : A ⊥ =ᵐ[P] A' ⊥) :
    (∀ᵐ ω ∂P, ∀ t, A t ω = A' t ω) ∧ (∀ᵐ ω ∂P, ∀ t, M t ω = M' t ω) := by
  sorry

/-- **Local uniqueness of the Doob–Meyer decomposition.** -/
theorem doob_meyer_unique_of_isLocalMartingale {M M' A A' : ι → Ω → ℝ} (h : M + A = M' + A')
    (hM : IsLocalMartingale M 𝓕 P) (hM' : IsLocalMartingale M' 𝓕 P)
    (hA : IsStronglyPredictable 𝓕 A) (hA_rc : ∀ ω, IsRightContinuous (A · ω))
    (hA_mono : ∀ ω, Monotone (A · ω)) (hA_int : HasLocallyIntegrableSup A 𝓕 P)
    (hA' : IsStronglyPredictable 𝓕 A') (hA'_rc : ∀ ω, IsRightContinuous (A' · ω))
    (hA'_mono : ∀ ω, Monotone (A' · ω)) (hA'_int : HasLocallyIntegrableSup A' 𝓕 P)
    (h_bot : A ⊥ =ᵐ[P] A' ⊥) :
    (∀ᵐ ω ∂P, ∀ t, A t ω = A' t ω) ∧ (∀ᵐ ω ∂P, ∀ t, M t ω = M' t ω) := by
  sorry

end Doleans

/-! ### §3.4 Class DL and local submartingales -/

section DoobMeyerLocal

variable {ι Ω : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **Doob–Meyer decomposition** of a càdlàg submartingale of class DL. -/
theorem IsClassDL.doob_meyer {S : ι → Ω → ℝ} (hd : TauCeti.IsClassDL S 𝓕 P)
    (hs : Submartingale S 𝓕 P) (hc : ∀ ω, IsCadlag (S · ω)) :
    ∃ (M A : ι → Ω → ℝ), S = M + A ∧ Martingale M 𝓕 P ∧ (∀ ω, IsCadlag (M · ω)) ∧
      IsStronglyPredictable 𝓕 A ∧ (∀ ω, IsCadlag (A · ω)) ∧ (∀ ω, Monotone (A · ω)) ∧
      A ⊥ = 0 := by
  sorry

/-- **Doob–Meyer decomposition** of a càdlàg local submartingale. -/
theorem IsLocalSubmartingale.doob_meyer {X : ι → Ω → ℝ} (hX : IsLocalSubmartingale X 𝓕 P)
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    ∃ (M A : ι → Ω → ℝ), X = M + A ∧ IsLocalMartingale M 𝓕 P ∧ (∀ ω, IsCadlag (M · ω)) ∧
      IsStronglyPredictable 𝓕 A ∧ (∀ ω, IsCadlag (A · ω)) ∧ HasLocallyIntegrableSup A 𝓕 P ∧
      (∀ ω, Monotone (A · ω)) ∧ A ⊥ = 0 := by
  sorry

/-- The local martingale part of the Doob–Meyer decomposition of a local submartingale. -/
noncomputable def IsLocalSubmartingale.martingalePart (X : ι → Ω → ℝ)
    (hX : IsLocalSubmartingale X 𝓕 P) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) : ι → Ω → ℝ :=
  (IsLocalSubmartingale.doob_meyer hX hX_cadlag).choose

/-- The predictable part (compensator) of a local submartingale. -/
noncomputable def IsLocalSubmartingale.predictablePart (X : ι → Ω → ℝ)
    (hX : IsLocalSubmartingale X 𝓕 P) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) : ι → Ω → ℝ :=
  (IsLocalSubmartingale.doob_meyer hX hX_cadlag).choose_spec.choose

/-- The predictable part is the unique compensator. -/
theorem IsLocalSubmartingale.predictablePart_eq_of_isLocalMartingale {X A : ι → Ω → ℝ}
    (hX : IsLocalSubmartingale X 𝓕 P) (hX_cadlag : ∀ ω, IsCadlag (X · ω))
    (hXA : IsLocalMartingale (X - A) 𝓕 P)
    (hA : IsStronglyPredictable 𝓕 A) (hA_rc : ∀ ω, IsRightContinuous (A · ω))
    (hA_mono : ∀ ω, Monotone (A · ω)) (hA_int : HasLocallyIntegrableSup A 𝓕 P)
    (hA_bot : A ⊥ =ᵐ[P] 0) :
    ∀ᵐ ω ∂P, ∀ t, IsLocalSubmartingale.predictablePart X hX hX_cadlag t ω = A t ω := by
  sorry

end DoobMeyerLocal

/-! ## Layer 4: Finite variation, projections and compensators -/

open Set _root_.Function
open scoped _root_.Function

/-! ### §4.1 The pathwise Stieltjes integral -/

section StieltjesIntegral

variable {ι F : Type*} [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [CompactIccSpace ι] [MeasurableSpace ι] [BorelSpace ι]
  [NormedAddCommGroup F] [CompleteSpace F]

open scoped Classical in
/-- The Stieltjes measure `df` of a function `f` restricted to `Iic t`. It is defined as the
Stieltjes measure of the function `f` stopped at time `t`, `s ↦ f (min s t)`, and it is `0` if that
function does not have bounded variation. For a right-continuous function of locally bounded
variation, it gives mass `f (min b t) - f (min a t)` to `Ioc a b`. -/
noncomputable def stieltjesMeasureIic (f : ι → F) (t : ι) : VectorMeasure ι F :=
  if h : BoundedVariationOn (fun s ↦ f (min s t)) univ then BoundedVariationOn.stieltjesMeasure h
  else 0

theorem stieltjesMeasureIic_Ioc {f : ι → F} (hf : LocallyBoundedVariationOn f univ)
    (hf_rc : IsRightContinuous f) {a b t : ι} (hab : a ≤ b) :
    stieltjesMeasureIic f t (Ioc a b) = f (min b t) - f (min a t) := sorry

theorem restrict_stieltjesMeasureIic {f : ι → F} (hf : LocallyBoundedVariationOn f univ)
    (hf_rc : IsRightContinuous f) {s t : ι} (hst : s ≤ t) :
    (stieltjesMeasureIic f t).restrict (Iic s) = stieltjesMeasureIic f s := sorry

theorem variation_stieltjesMeasureIic_Ioc {f : ι → F} (hf : LocallyBoundedVariationOn f univ)
    (hf_rc : IsRightContinuous f) {a b t : ι} (hab : a ≤ b) :
    (stieltjesMeasureIic f t).variation (Ioc a b) = eVariationOn f (Icc (min a t) (min b t)) :=
  sorry

variable {E G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- The Lebesgue-Stieltjes integral `∫_{(⊥, t]} B (v s) (df s)` of `v : ι → E` against a function
`f : ι → F` with locally bounded variation, paired through a continuous bilinear map `B`.
It is defined as the integral of `v` on `Ioc ⊥ t` against the vector measure
`stieltjesMeasureIic f t`. It vanishes at `⊥`. -/
noncomputable def stieltjesIntegral (B : E →L[ℝ] F →L[ℝ] G) (v : ι → E) (f : ι → F) (t : ι) : G :=
  ∫ᵛ s in Ioc ⊥ t, v s ∂[B; stieltjesMeasureIic f t]

/-- The norm of the Stieltjes integral is bounded by `‖B‖` times the integral of `‖v‖` against the
variation of `df`. -/
theorem norm_stieltjesIntegral_le (B : E →L[ℝ] F →L[ℝ] G) (v : ι → E) (f : ι → F) (t : ι) :
    ‖stieltjesIntegral B v f t‖ ≤
      ‖B‖ * ∫ x in Ioc ⊥ t, ‖v x‖ ∂(stieltjesMeasureIic f t).variation := sorry

/-- **Dominated convergence theorem** for the Stieltjes integral. -/
theorem tendsto_stieltjesIntegral_of_dominated_convergence {B : E →L[ℝ] F →L[ℝ] G} {f : ι → F}
    (hf : LocallyBoundedVariationOn f univ) (hf_rc : IsRightContinuous f) {t : ι}
    {v : ι → E} {V : ℕ → ι → E} (bound : ι → ℝ)
    (hV_meas : ∀ n, AEStronglyMeasurable (V n) (stieltjesMeasureIic f t).variation)
    (h_bound : Integrable bound (stieltjesMeasureIic f t).variation)
    (h_le : ∀ n, ∀ᵐ x ∂(stieltjesMeasureIic f t).variation, ‖V n x‖ ≤ bound x)
    (h_lim : ∀ᵐ x ∂(stieltjesMeasureIic f t).variation,
      Tendsto (fun n ↦ V n x) atTop (𝓝 (v x))) :
    Tendsto (fun n ↦ stieltjesIntegral B (V n) f t) atTop (𝓝 (stieltjesIntegral B v f t)) :=
  sorry

/-- The Stieltjes integral is càdlàg in time. -/
theorem isCadlag_stieltjesIntegral {B : E →L[ℝ] F →L[ℝ] G} {f : ι → F} {v : ι → E}
    (hf : LocallyBoundedVariationOn f univ) (hf_rc : IsRightContinuous f)
    (hv : ∀ t, (stieltjesMeasureIic f t).Integrable v) :
    IsCadlag (stieltjesIntegral B v f) := sorry

/-- The Stieltjes measure of the Stieltjes integral `∫ B (v, df)` on `Iic t` is the vector measure
with density `v` with respect to the Stieltjes measure of `f` on `Iic t`. -/
theorem stieltjesMeasureIic_stieltjesIntegral [CompleteSpace G] {B : E →L[ℝ] F →L[ℝ] G}
    {f : ι → F} {v : ι → E} (hf : LocallyBoundedVariationOn f univ)
    (hf_rc : IsRightContinuous f) (hv : ∀ t, (stieltjesMeasureIic f t).Integrable v) (t : ι) :
    stieltjesMeasureIic (stieltjesIntegral B v f) t =
      (stieltjesMeasureIic f t).withDensity v B := sorry

end StieltjesIntegral

/-- On `ℕ`, the Stieltjes integral is the sum `∑_{0 < k ≤ n} B (v k) (f k - f (k - 1))`. -/
theorem stieltjesIntegral_nat {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] [NormedAddCommGroup G]
    [NormedSpace ℝ G] [CompleteSpace G] (B : E →L[ℝ] F →L[ℝ] G) (v : ℕ → E) (f : ℕ → F)
    (n : ℕ) :
    stieltjesIntegral B v f n = ∑ k ∈ Finset.Ioc 0 n, B (v k) (f k - f (k - 1)) := sorry

section StieltjesJump

variable {ι E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]

/-- For `s ≤ t`, the Stieltjes measure of `f` on `Iic t` gives mass `Δ f s` to `{s}`. -/
theorem stieltjesMeasureIic_singleton {f : ι → F} (hf : LocallyBoundedVariationOn f univ)
    (hf_rc : IsRightContinuous f) {s t : ι} (hst : s ≤ t) :
    stieltjesMeasureIic f t {s} = Δ f s := sorry

/-- The jump of the Stieltjes integral `∫ B (v, df)` at `s` is `B (v s) (Δ f s)`. -/
theorem jump_stieltjesIntegral {B : E →L[ℝ] F →L[ℝ] G} {f : ι → F} {v : ι → E}
    (hf : LocallyBoundedVariationOn f univ) (hf_rc : IsRightContinuous f)
    (hv : ∀ t, (stieltjesMeasureIic f t).Integrable v) (s : ι) :
    Δ (stieltjesIntegral B v f) s = B (v s) (Δ f s) := sorry

end StieltjesJump

section StieltjesAssoc

variable {ι E F G H I J : Type*} [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [SecondCountableTopology ι] [CompactIccSpace ι] [MeasurableSpace ι]
  [BorelSpace ι] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]
  [NormedAddCommGroup H] [NormedSpace ℝ H] [CompleteSpace H] [NormedAddCommGroup I]
  [NormedSpace ℝ I] [CompleteSpace I] [NormedAddCommGroup J] [NormedSpace ℝ J]

/-- **Associativity of the Stieltjes integral**: if `B₁ x (B₂ y z) = B₄ (B₃ x y) z`, then
`∫ B₁ (w, d(∫ B₂ (v, df))) = ∫ B₄ (B₃ (w, v), df)`. -/
theorem stieltjesIntegral_assoc {B₁ : E →L[ℝ] H →L[ℝ] I} {B₂ : F →L[ℝ] G →L[ℝ] H}
    {B₃ : E →L[ℝ] F →L[ℝ] J} {B₄ : J →L[ℝ] G →L[ℝ] I} {w : ι → E} {v : ι → F} {f : ι → G}
    {t : ι} (hB : ∀ x y z, B₁ x (B₂ y z) = B₄ (B₃ x y) z)
    (hf : LocallyBoundedVariationOn f univ) (hf_rc : IsRightContinuous f)
    (hv : ∀ t, (stieltjesMeasureIic f t).Integrable v)
    (hw : AEStronglyMeasurable w (stieltjesMeasureIic f t).variation)
    (hwv : Integrable (fun x ↦ ‖w x‖ * ‖v x‖) (stieltjesMeasureIic f t).variation) :
    stieltjesIntegral B₁ w (stieltjesIntegral B₂ v f) t =
      stieltjesIntegral B₄ (fun s ↦ B₃ (w s) (v s)) f t := sorry

end StieltjesAssoc

/-! ### §4.2 Processes of finite variation -/

section FiniteVariationDefs

variable {ι Ω E : Type*} {mΩ : MeasurableSpace Ω} [LinearOrder ι] [TopologicalSpace ι]
  [PseudoEMetricSpace E]

/-- A process has finite variation if all its paths are right-continuous and have locally bounded
variation. Together with adaptedness, this defines the class `𝒱` of processes with finite
variation. -/
structure HasFiniteVariation (X : ι → Ω → E) : Prop where
  isRightContinuous : ∀ ω, IsRightContinuous (X · ω)
  locallyBoundedVariationOn : ∀ ω, LocallyBoundedVariationOn (X · ω) univ

/-- A process has integrable variation if it has finite variation and the expectation of its total
variation is finite. Together with adaptedness, this defines the class `𝒜` of processes with
integrable variation. -/
def HasIntegrableVariation (X : ι → Ω → E) (P : Measure Ω := by volume_tac) : Prop :=
  HasFiniteVariation X ∧ ∫⁻ ω, eVariationOn (X · ω) univ ∂P < ∞

/-- A process has locally integrable variation if it has integrable variation locally, in the
sense of `ProbabilityTheory.Locally`. Together with adaptedness, this defines the class `𝒜_loc`. -/
def HasLocallyIntegrableVariation [OrderBot ι] [OrderTopology ι] [Zero E] (X : ι → Ω → E)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω := by volume_tac) : Prop :=
  Locally (HasIntegrableVariation · P) 𝓕 X P

end FiniteVariationDefs

section VariationProcess

variable {ι Ω E : Type*} {mΩ : MeasurableSpace Ω} [LinearOrder ι] [PseudoEMetricSpace E]

-- Definition from brownian-motion, file BrownianMotion/StochasticIntegral/VariationProcess.lean,
-- by Yongxi Lin.
/-- The variation process of `X` from the starting time `a`. -/
noncomputable def variationProcess (X : ι → Ω → E) (a : ι) : ι → Ω → ℝ :=
  fun t ω ↦ variationOnFromTo (X · ω) univ a t

/-- The variation process from `⊥` of a process with right-continuous paths of locally bounded
variation has right-continuous paths. -/
theorem isRightContinuous_variationProcess [TopologicalSpace ι] [OrderTopology ι] [OrderBot ι]
    {X : ι → Ω → E} {ω : Ω} (hX_rc : IsRightContinuous (X · ω))
    (hX : LocallyBoundedVariationOn (X · ω) univ) :
    IsRightContinuous (fun t ↦ variationProcess X ⊥ t ω) := sorry

/-- If the index set has a bottom element, then the variation process of a strongly adapted process
with right-continuous paths is adapted. -/
theorem _root_.MeasureTheory.StronglyAdapted.adapted_variationProcess_of_continuousWithinAt_Ioi
    [TopologicalSpace ι] [OrderTopology ι] [OrderBot ι] [SecondCountableTopology ι]
    {𝓕 : Filtration ι mΩ} {X : ι → Ω → E} (hX : StronglyAdapted 𝓕 X)
    (hcont : ∀ ω, ∀ i, ContinuousWithinAt (X · ω) (Ioi i) i) :
    Adapted 𝓕 (variationProcess X ⊥) := sorry

end VariationProcess

section PosNegVariation

variable {ι Ω : Type*} [LinearOrder ι] [OrderBot ι] {mΩ : MeasurableSpace Ω}

/-- The positive variation process `A⁺ = (Var(A) + A - A ⊥) / 2` of a real process `A`, in which
`Var(A)` is the variation process of `A` from `⊥`. -/
noncomputable def posVariationProcess (A : ι → Ω → ℝ) : ι → Ω → ℝ :=
  fun t ω ↦ (variationProcess A ⊥ t ω + (A t ω - A ⊥ ω)) / 2

/-- The negative variation process `A⁻ = (Var(A) - (A - A ⊥)) / 2` of a real process `A`, in
which `Var(A)` is the variation process of `A` from `⊥`. -/
noncomputable def negVariationProcess (A : ι → Ω → ℝ) : ι → Ω → ℝ :=
  fun t ω ↦ (variationProcess A ⊥ t ω - (A t ω - A ⊥ ω)) / 2

end PosNegVariation

section FiniteVariationTheorems

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} {𝓕 : Filtration ι mΩ} [NormedAddCommGroup E] [CompleteSpace E]

/-- A process with finite variation is càdlàg. -/
theorem HasFiniteVariation.isCadlag {X : ι → Ω → E} (hX : HasFiniteVariation X) (ω : Ω) :
    IsCadlag (X · ω) := sorry

/-- The class of processes with finite variation is stable under stopping. -/
theorem isStable_hasFiniteVariation : IsStable 𝓕 (HasFiniteVariation (E := E) (Ω := Ω) (ι := ι)) :=
  sorry

/-- The jumps of the variation process of a path of locally bounded variation are the norms of the
jumps of the path. -/
theorem jump_variationProcess {X : ι → Ω → E} {ω : Ω}
    (hX : LocallyBoundedVariationOn (X · ω) univ) (t : ι) :
    Δ (variationProcess X ⊥ · ω) t = ‖Δ (X · ω) t‖ := sorry

/-- The variation process of a predictable process with finite variation is predictable. -/
theorem HasFiniteVariation.isStronglyPredictable_variationProcess {X : ι → Ω → E}
    (hX_fv : HasFiniteVariation X) (hX : IsStronglyPredictable 𝓕 X) :
    IsStronglyPredictable 𝓕 (variationProcess X ⊥) := sorry

/-- **A process with finite variation and locally integrable supremum has locally integrable
variation**: an adapted process `A` with finite variation such that `sup_{s ≤ t} ‖A_s‖` is locally
integrable belongs to the class `𝒜_loc`. -/
theorem HasLocallyIntegrableSup.hasLocallyIntegrableVariation [IsFiniteMeasure P]
    [𝓕.IsRightContinuous] [𝓕.IsComplete P] {A : ι → Ω → E}
    (hA_sup : HasLocallyIntegrableSup A 𝓕 P) (hA : StronglyAdapted 𝓕 A)
    (hA_fv : HasFiniteVariation A) :
    HasLocallyIntegrableVariation A 𝓕 P := sorry

/-- **A predictable process with finite variation has locally integrable variation**
(Jacod-Shiryaev I.3.10), for a filtration satisfying the usual conditions. -/
theorem IsStronglyPredictable.hasLocallyIntegrableVariation [IsFiniteMeasure P]
    [𝓕.IsRightContinuous] [𝓕.IsComplete P] {A : ι → Ω → E} (hA : IsStronglyPredictable 𝓕 A)
    (hA_fv : HasFiniteVariation A) :
    HasLocallyIntegrableVariation A 𝓕 P := sorry

/-- Restatement at the general index of Tau Ceti's
`MeasureTheory.Martingale.ae_eq_of_boundedVariationOn_of_bound`: a real martingale whose paths are
almost surely càdlàg on `[S, T]`, without jumps in `(S, T]`, of bounded variation on `[S, T]`, with
a bounded increment, has `M T = M S` almost surely. No condition on the filtration. -/
theorem Martingale.ae_eq_of_boundedVariationOn_of_bound [IsFiniteMeasure P]
    {M : ι → Ω → ℝ} (hM : Martingale M 𝓕 P) {S T : ι} (hST : S ≤ T)
    (hc : ∀ᵐ ω ∂P, (∀ t ∈ Ico S T, ContinuousWithinAt (M · ω) (Ioi t) t) ∧
      ∀ t ∈ Ioc S T, (∃ l, Tendsto (M · ω) (𝓝[<] t) (𝓝 l)) ∧ Δ (M · ω) t = 0)
    (hv : ∀ᵐ ω ∂P, BoundedVariationOn (M · ω) (Icc S T))
    {C : ℝ} (hb : ∀ᵐ ω ∂P, |M T ω - M S ω| ≤ C) : M T =ᵐ[P] M S := sorry

end FiniteVariationTheorems

/-! ### §4.3 The Stieltjes integral process -/

section StieltjesProcess

variable {ι Ω E F G : Type*} [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [CompactIccSpace ι] [MeasurableSpace ι] [BorelSpace ι]
  {mΩ : MeasurableSpace Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- `V` is integrable against `dA` on every interval `(⊥, t]`, for every `ω`: for all `ω` and `t`,
the path `V · ω` is integrable against the Stieltjes measure of `A · ω` on `Iic t`. -/
def StieltjesIntegrable (V : ι → Ω → E) (A : ι → Ω → F) : Prop :=
  ∀ ω t, (stieltjesMeasureIic (A · ω) t).Integrable (V · ω)

/-- The pathwise Stieltjes integral process `t ↦ ∫_{(⊥, t]} B (V s ω) (d(A · ω) s)` of `V`
against a process `A` with finite variation. -/
noncomputable def stieltjesIntegralProcess (B : E →L[ℝ] F →L[ℝ] G) (V : ι → Ω → E)
    (A : ι → Ω → F) : ι → Ω → G :=
  fun t ω ↦ stieltjesIntegral B (V · ω) (A · ω) t

/-- The Stieltjes integral process has finite variation. -/
theorem hasFiniteVariation_stieltjesIntegralProcess {B : E →L[ℝ] F →L[ℝ] G} {V : ι → Ω → E}
    {A : ι → Ω → F} (hA : HasFiniteVariation A) (hVA : StieltjesIntegrable V A) :
    HasFiniteVariation (stieltjesIntegralProcess B V A) := sorry

/-- The Stieltjes integral of a progressively measurable process against an adapted process with
finite variation is adapted. No separability is assumed on the space `E` of the integrand. -/
theorem stronglyAdapted_stieltjesIntegralProcess {B : E →L[ℝ] F →L[ℝ] G} {V : ι → Ω → E}
    {A : ι → Ω → F} (hA_adapt : StronglyAdapted 𝓕 A) (hA : HasFiniteVariation A)
    (hV : IsStronglyProgressive 𝓕 V) (hVA : StieltjesIntegrable V A) :
    StronglyAdapted 𝓕 (stieltjesIntegralProcess B V A) := sorry

/-- Stopping the Stieltjes integral process with `stopIndicator τ` is the same as stopping the
integrator. -/
theorem stopIndicator_stieltjesIntegralProcess {B : E →L[ℝ] F →L[ℝ] G} {V : ι → Ω → E}
    {A : ι → Ω → F} (hA : HasFiniteVariation A) (τ : Ω → WithTop ι) :
    stopIndicator τ (stieltjesIntegralProcess B V A) =
      stieltjesIntegralProcess B V (stopIndicator τ A) := sorry

/-- The integral of a process bounded by `1` against a process with locally integrable variation
has locally integrable variation. -/
theorem HasLocallyIntegrableVariation.hasLocallyIntegrableVariation_stieltjesIntegralProcess
    {P : Measure Ω} {B : E →L[ℝ] F →L[ℝ] G} {V : ι → Ω → E} {A : ι → Ω → F}
    (hA_int : HasLocallyIntegrableVariation A 𝓕 P) (hA : HasFiniteVariation A)
    (hV : ∀ ω, StronglyMeasurable (V · ω)) (hV_le : ∀ t ω, ‖V t ω‖ ≤ 1) :
    HasLocallyIntegrableVariation (stieltjesIntegralProcess B V A) 𝓕 P := sorry

end StieltjesProcess

section StieltjesProcessPredictable

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  {mΩ : MeasurableSpace Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]

/-- The jumps of the Stieltjes integral process are `B (V t ω) (Δ (A · ω) t)`. -/
theorem jump_stieltjesIntegralProcess {B : E →L[ℝ] F →L[ℝ] G} {V : ι → Ω → E} {A : ι → Ω → F}
    (hA : HasFiniteVariation A) (hVA : StieltjesIntegrable V A) (ω : Ω) (t : ι) :
    Δ (stieltjesIntegralProcess B V A · ω) t = B (V t ω) (Δ (A · ω) t) := sorry

/-- The Stieltjes integral of a predictable process against a predictable process with finite
variation is predictable. -/
theorem HasFiniteVariation.isStronglyPredictable_stieltjesIntegralProcess
    {B : E →L[ℝ] F →L[ℝ] G} {V : ι → Ω → E} {A : ι → Ω → F} (hA_fv : HasFiniteVariation A)
    (hA : IsStronglyPredictable 𝓕 A) (hV : IsStronglyPredictable 𝓕 V)
    (hVA : StieltjesIntegrable V A) :
    IsStronglyPredictable 𝓕 (stieltjesIntegralProcess B V A) := sorry

end StieltjesProcessPredictable

/-! ### §4.4 Optional and predictable projections -/

section Projection

variable {ι Ω E : Type*}

/-- A **projection setting** on `ι × Ω`: a class of random times, a σ-algebra on `ι × Ω` and, for
every time `τ` of the class, a σ-algebra on `Ω` of the events known at `τ`. -/
structure ProjectionSetting (ι Ω : Type*) where
  /-- The class of random times. -/
  times : Set (Ω → WithTop ι)
  /-- The σ-algebra on `ι × Ω` for which the projections are measurable. -/
  measurableSpace : MeasurableSpace (ι × Ω)
  /-- For `τ ∈ times`, the σ-algebra of the events known at `τ`. -/
  past : ∀ τ ∈ times, MeasurableSpace Ω

variable {mΩ : MeasurableSpace Ω} [Nonempty ι] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A process `Y` is a **projection** of a process `X`, for the projection setting `S` and the
measure `P`, if `Y` is measurable for the σ-algebra `S.measurableSpace` on `ι × Ω` and for every
`τ ∈ S.times`, `Y_τ 1_{τ < ∞}` is a version of the conditional expectation of `X_τ 1_{τ < ∞}` given
the σ-algebra `S.past τ` of the events known at `τ`. -/
structure IsProjection (S : ProjectionSetting ι Ω) (P : Measure Ω) (X Y : ι → Ω → E) : Prop where
  /-- The projection is measurable for `S.measurableSpace`. -/
  stronglyMeasurable : StronglyMeasurable[S.measurableSpace] (uncurry Y)
  /-- The value of the projection at `τ ∈ S.times` is the conditional expectation given `S.past τ`
  of the value of the process. -/
  indicator_stoppedValue_ae_eq : ∀ τ (hτ : τ ∈ S.times),
    {ω | τ ω ≠ ⊤}.indicator (stoppedValue Y τ)
      =ᵐ[P] P[{ω | τ ω ≠ ⊤}.indicator (stoppedValue X τ) | S.past τ hτ]

end Projection

section Admissible

variable {ι Ω : Type*}

open scoped Classical in
/-- A projection setting `S` is **admissible** if the abstract section theorem applies to the class
`S.times`, the σ-algebra `S.measurableSpace` is contained in the σ-algebra generated by the
stochastic intervals `[[σ, τ[[` with `σ, τ ∈ S.times`, and for `τ ∈ S.times`, `S.past τ` is a
sub-σ-algebra of the ambient σ-algebra for which the value at `τ` of an `S.measurableSpace`-set is
measurable and the restriction of `τ` to a set of `S.past τ` is in `S.times`. -/
structure ProjectionSetting.IsAdmissible [ConditionallyCompleteLinearOrderBot ι]
    [TopologicalSpace ι] [OrderTopology ι] [mΩ : MeasurableSpace Ω] (S : ProjectionSetting ι Ω) :
    Prop where
  /-- The abstract section theorem applies to `S.times`. -/
  isSectionClass : IsSectionClass (mΩ := mΩ) S.times
  /-- The σ-algebra `S.measurableSpace` is contained in the σ-algebra generated by the stochastic
  intervals `[[σ, τ[[` with `σ, τ ∈ S.times`. -/
  le_generateFrom : S.measurableSpace
    ≤ MeasurableSpace.generateFrom {s | ∃ σ ∈ S.times, ∃ τ ∈ S.times, s = stochIco σ τ}
  /-- The σ-algebras `S.past τ` are sub-σ-algebras of the ambient σ-algebra. -/
  past_le : ∀ τ (hτ : τ ∈ S.times), S.past τ hτ ≤ mΩ
  /-- For `τ ∈ S.times` and a set `B` of `S.measurableSpace`, the projection of `[[τ]] ∩ B` on `Ω`
  is `S.past τ`-measurable. -/
  measurableSet_snd_stochGraph_inter : ∀ τ (hτ : τ ∈ S.times) {B : Set (ι × Ω)},
    MeasurableSet[S.measurableSpace] B → MeasurableSet[S.past τ hτ] (Prod.snd '' (stochGraph τ ∩ B))
  /-- The restriction of `τ ∈ S.times` to a set of `S.past τ` (equal to `τ` on the set and to `⊤`
  elsewhere) is in `S.times`. -/
  piecewise_top_mem : ∀ τ (hτ : τ ∈ S.times) {A : Set Ω}, MeasurableSet[S.past τ hτ] A →
    A.piecewise τ (fun _ ↦ ⊤) ∈ S.times

end Admissible

section ProjectionSettings

variable {ι Ω E : Type*} {mΩ : MeasurableSpace Ω} [LinearOrder ι] [OrderBot ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The projection setting of the optional projection: the stopping times, the optional σ-algebra
and the σ-algebras `𝓕_τ` of the past of the stopping times. -/
abbrev ProjectionSetting.optional [TopologicalSpace ι] (𝓕 : Filtration ι mΩ) :
    ProjectionSetting ι Ω where
  times := {τ | IsStoppingTime 𝓕 τ}
  measurableSpace := 𝓕.optional
  past _ hτ := IsStoppingTime.measurableSpace hτ

/-- A process `Y` is an **optional projection** of a process `X` if `Y` is optional and for every
stopping time `τ`, `Y_τ 1_{τ < ∞}` is a version of the conditional expectation of `X_τ 1_{τ < ∞}`
given `𝓕_τ`. -/
abbrev IsOptionalProjection [TopologicalSpace ι] (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    (X Y : ι → Ω → E) : Prop :=
  IsProjection (ProjectionSetting.optional 𝓕) P X Y

/-- The projection setting of the predictable projection: the predictable times, the predictable
σ-algebra and the σ-algebras `𝓕_{τ-}` of the strict past of the predictable times. -/
abbrev ProjectionSetting.predictable (𝓕 : Filtration ι mΩ) : ProjectionSetting ι Ω where
  times := {τ | IsPredictableTime 𝓕 τ}
  measurableSpace := 𝓕.predictable
  past τ _ := leftMeasurableSpace 𝓕 τ

/-- A process `Y` is a **predictable projection** of a process `X` if `Y` is predictable and for
every predictable time `τ`, `Y_τ 1_{τ < ∞}` is a version of the conditional expectation of
`X_τ 1_{τ < ∞}` given the σ-algebra `𝓕_{τ-}`. -/
abbrev IsPredictableProjection (𝓕 : Filtration ι mΩ) (P : Measure Ω) (X Y : ι → Ω → E) : Prop :=
  IsProjection (ProjectionSetting.predictable 𝓕) P X Y

end ProjectionSettings

section ProjectionTheorems

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The projection setting of the predictable times, the predictable σ-algebra and the
σ-algebras `𝓕_{τ-}` is admissible. -/
theorem ProjectionSetting.isAdmissible_predictable (𝓕 : Filtration ι mΩ) :
    (ProjectionSetting.predictable 𝓕).IsAdmissible := sorry

/-- **Uniqueness of the projection**: for an admissible projection setting, two projections of the
same process are indistinguishable. -/
theorem IsProjection.indistinguishable {S : ProjectionSetting ι Ω} {X Y Y' : ι → Ω → E}
    (hS : S.IsAdmissible) (hY : IsProjection S P X Y) (hY' : IsProjection S P X Y') :
    Y ≡ᵐ[P] Y' := sorry

/-- **Existence of the predictable projection** (Métivier, Theorem 14.2). For a filtration
satisfying the usual conditions, every bounded measurable real process has a predictable
projection. -/
theorem exists_isPredictableProjection [𝓕.IsComplete P] [𝓕.IsRightContinuous]
    {X : ι → Ω → ℝ} (hX : StronglyMeasurable (uncurry X)) {C : ℝ}
    (hX_bdd : ∀ t ω, |X t ω| ≤ C) :
    ∃ Y, IsPredictableProjection 𝓕 P X Y := sorry

/-- **Existence of the optional projection** (Métivier, 14.4). -/
theorem exists_isOptionalProjection [𝓕.IsComplete P] [𝓕.IsRightContinuous]
    {X : ι → Ω → ℝ} (hX : StronglyMeasurable (uncurry X)) {C : ℝ}
    (hX_bdd : ∀ t ω, |X t ω| ≤ C) :
    ∃ Y, IsOptionalProjection 𝓕 P X Y := sorry

variable [CompleteSpace E] [𝓕.IsComplete P] [𝓕.IsRightContinuous] {M : ι → Ω → E}

/-- **Left limit of a martingale at a predictable time** (Métivier, Theorem 13.6). -/
theorem Martingale.indicator_stoppedValue_leftLimProcess_ae_eq_condExp (hM : Martingale M 𝓕 P)
    (hM_cadlag : ∀ ω, IsCadlag (M · ω)) {τ : Ω → WithTop ι} (hτ : IsPredictableTime 𝓕 τ) {t : ι}
    (hτt : ∀ ω, τ ω ≠ ⊤ → τ ω ≤ t) :
    {ω | τ ω ≠ ⊤}.indicator (stoppedValue (leftLimProcess M) τ)
      =ᵐ[P] P[{ω | τ ω ≠ ⊤}.indicator (M t) | leftMeasurableSpace 𝓕 τ] := sorry

/-- **The predictable projection of a martingale is its left-limit process** (Métivier, 14.5). -/
theorem Martingale.isPredictableProjection_indicator_Iic (hM : Martingale M 𝓕 P)
    (hM_cadlag : ∀ ω, IsCadlag (M · ω)) (t : ι) :
    IsPredictableProjection 𝓕 P (fun s ω ↦ (Iic t).indicator (M · ω) s)
      (fun s ω ↦ (Iic t).indicator (leftLimProcess M · ω) s) := sorry

end ProjectionTheorems

/-! ### §4.5 Martingales at predictable times -/

section JumpAt

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup E]

/-- The process `ξ 1_{[[S, ∞[[}`, equal to `0` strictly before the random time `S` and to `ξ` from
`S` on. -/
noncomputable def singleJump (S : Ω → WithTop ι) (ξ : Ω → E) : ι → Ω → E :=
  fun t ↦ {ω | S ω ≤ t}.indicator ξ

/-- The jump `ΔX_τ 1_{τ < ∞}` of a process `X` at a random time `τ`, with the convention that it is
`0` on `{τ = ∞}`. The jumps are taken with the order convention of `Function.jump`. -/
noncomputable def jumpAt (X : ι → Ω → E) (τ : Ω → WithTop ι) : Ω → E :=
  {ω | τ ω ≠ ⊤}.indicator (stoppedValue (fun t ω ↦ Δ (X · ω) t) τ)

end JumpAt

/-- **A single jump at a stopping time with zero conditional mean is a martingale.** -/
theorem martingale_singleJump {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι]
    [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι] {mΩ : MeasurableSpace Ω}
    {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {S : Ω → WithTop ι} {ξ : Ω → E}
    (hS : IsStoppingTime 𝓕 S) (hξ_meas : StronglyMeasurable[hS.measurableSpace] ξ)
    (hξ_int : Integrable ξ P)
    (hξ : ∀ B, MeasurableSet[leftMeasurableSpace 𝓕 S] B →
      ∫ ω in B, {ω | S ω ≠ ⊤}.indicator ξ ω ∂P = 0) :
    Martingale (singleJump S ξ) 𝓕 P := sorry

section MartingalePredictable

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsComplete P]
  [𝓕.IsRightContinuous] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {M : ι → Ω → E}

/-- **A martingale does not jump in conditional mean at predictable times.** -/
theorem Martingale.condExp_jumpAt_eq_zero (hM : Martingale M 𝓕 P)
    (hM_cadlag : ∀ ω, IsCadlag (M · ω)) (hM_sup : ∫⁻ ω, ⨆ t, ‖M t ω‖ₑ ∂P < ∞)
    {S : Ω → WithTop ι} (hS : IsPredictableTime 𝓕 S) :
    P[jumpAt M S | leftMeasurableSpace 𝓕 S] =ᵐ[P] 0 := sorry

/-- **A local martingale does not jump in mean at predictable times.** -/
theorem IsLocalMartingale.setIntegral_jumpAt_eq_zero (hM : IsLocalMartingale M 𝓕 P)
    {S : Ω → WithTop ι} (hS : IsPredictableTime 𝓕 S) {B : Set Ω}
    (hB : MeasurableSet[leftMeasurableSpace 𝓕 S] B) (h_int : IntegrableOn (jumpAt M S) B P) :
    ∫ ω in B, jumpAt M S ω ∂P = 0 := sorry

/-- **A predictable càdlàg martingale has no jumps** (Métivier, Corollary 13.7). -/
theorem Martingale.ae_forall_jump_eq_zero (hM : Martingale M 𝓕 P)
    (hM_pred : IsStronglyPredictable 𝓕 M) (hM_cadlag : ∀ ω, IsCadlag (M · ω)) :
    ∀ᵐ ω ∂P, ∀ s, Δ (M · ω) s = 0 := sorry

end MartingalePredictable

/-! ### §4.6 Compensators -/

section CompensatorDefs

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup F] [NormedSpace ℝ F] {A C : ι → Ω → F}

/-- `C` is a **compensator** (or dual predictable projection) of `A`: `C` is a predictable process
with finite variation and locally integrable variation, vanishing at `⊥`, such that `A - C` is a
local martingale. -/
structure IsPredictableCompensator (A C : ι → Ω → F) (𝓕 : Filtration ι mΩ)
    (P : Measure Ω := by volume_tac) : Prop where
  isStronglyPredictable : IsStronglyPredictable 𝓕 C
  hasFiniteVariation : HasFiniteVariation C
  hasLocallyIntegrableVariation : HasLocallyIntegrableVariation C 𝓕 P
  bot_eq_zero : C ⊥ = 0
  isLocalMartingale_sub : IsLocalMartingale (A - C) 𝓕 P

open Classical in
/-- The **compensator** (or dual predictable projection) `Aᵖ` of a process `A` with values in a
normed space: a predictable process with finite variation and locally integrable variation,
vanishing at `⊥`, such that `A - Aᵖ` is a local martingale, chosen if such a process exists, and
`0` otherwise. We use the convention `Aᵖ ⊥ = 0`. -/
noncomputable def compensator (A : ι → Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω) :
    ι → Ω → F :=
  if h : ∃ C, IsPredictableCompensator A C 𝓕 P then h.choose else 0

end CompensatorDefs

section CompensatorTheorems

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {A C D : ι → Ω → F}

/-- **A predictable local martingale with finite variation is constant** (Jacod-Shiryaev
I.3.16). -/
theorem IsLocalMartingale.ae_eq_zero_of_isStronglyPredictable (hC_mart : IsLocalMartingale C 𝓕 P)
    (hC : IsStronglyPredictable 𝓕 C) (hC_fv : HasFiniteVariation C)
    (hC_int : HasLocallyIntegrableVariation C 𝓕 P) (hC_bot : C ⊥ =ᵐ[P] 0) :
    ∀ᵐ ω ∂P, ∀ t, C t ω = 0 := sorry

/-- **Uniqueness of the compensator**: two compensators of a process are indistinguishable. -/
theorem IsPredictableCompensator.ae_eq (h₁ : IsPredictableCompensator A C 𝓕 P)
    (h₂ : IsPredictableCompensator A D 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, C t ω = D t ω := sorry

variable [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- The compensator of a càdlàg local submartingale is indistinguishable from the predictable part
of its Doob-Meyer decomposition (Métivier, 15.4). -/
theorem compensator_eq_predictablePart {X : ι → Ω → ℝ} (hX : IsLocalSubmartingale X 𝓕 P)
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    ∀ᵐ ω ∂P, ∀ t, compensator X 𝓕 P t ω = hX.predictablePart X hX_cadlag t ω := sorry

/-- Existence of the compensator of a real process with locally integrable variation. -/
theorem HasLocallyIntegrableVariation.isPredictableCompensator_compensator_real {X : ι → Ω → ℝ}
    (hX_int : HasLocallyIntegrableVariation X 𝓕 P) (hX : StronglyAdapted 𝓕 X)
    (hX_fv : HasFiniteVariation X) :
    IsPredictableCompensator X (compensator X 𝓕 P) 𝓕 P := sorry

/-- **Characterization of the compensator** (dual predictable projection, Métivier 14.7 and 15.2,
He-Wang-Yan 5.21): for every nonnegative predictable `H`, `E[∫ H dA] = E[∫ H dC]` for a
compensator `C` of `A` with increasing paths. -/
theorem HasLocallyIntegrableVariation.lintegral_lintegral_compensator {X Y : ι → Ω → ℝ}
    (hX_int : HasLocallyIntegrableVariation X 𝓕 P) (hX : StronglyAdapted 𝓕 X)
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX_mono : ∀ ω, Monotone (X · ω))
    (hY : IsPredictableCompensator X Y 𝓕 P) (hY_mono : ∀ ω, Monotone (Y · ω)) {H : ι × Ω → ℝ≥0∞}
    (hH : Measurable[𝓕.predictable] H) :
    ∫⁻ ω, ∫⁻ s, H (s, ω) ∂(stieltjesMeasureOfMono (X · ω)) ∂P
      = ∫⁻ ω, ∫⁻ s, H (s, ω) ∂(stieltjesMeasureOfMono (Y · ω)) ∂P := sorry

/-- **The compensator is the dual predictable projection** (Métivier 15.3, He-Wang-Yan 5.21). -/
theorem HasLocallyIntegrableVariation.compensator_eq_of_doleansMeasureOfMono_eq
    {X : ι → Ω → ℝ} (hX_int : HasLocallyIntegrableVariation X 𝓕 P) (hX : StronglyAdapted 𝓕 X)
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX_mono : ∀ ω, Monotone (X · ω))
    {Y : ι → Ω → ℝ} (hY : IsStronglyPredictable 𝓕 Y) (hY_rc : ∀ ω, IsRightContinuous (Y · ω))
    (hY_mono : ∀ ω, Monotone (Y · ω)) (hY_int : HasLocallyIntegrableSup Y 𝓕 P)
    (hY_bot : Y ⊥ =ᵐ[P] 0)
    (h : ∀ S, MeasurableSet[𝓕.predictable] S →
      doleansMeasureOfMono P X S = doleansMeasureOfMono P Y S) :
    ∀ᵐ ω ∂P, ∀ t, compensator X 𝓕 P t ω = Y t ω := sorry

/-- **Characterization of the compensator of a process with integrable variation** (Métivier
15.5, He-Wang-Yan 5.21): for every bounded predictable `H`,
`E[∫_{(⊥, t]} H dA] = E[∫_{(⊥, t]} H dAᵖ]`. -/
theorem HasIntegrableVariation.integral_stieltjesIntegral_compensator {X H : ι → Ω → ℝ} {c : ℝ}
    (hX_iv : HasIntegrableVariation X P) (hX : StronglyAdapted 𝓕 X)
    (hH : IsStronglyPredictable 𝓕 H) (hHc : ∀ t ω, |H t ω| ≤ c) (t : ι) :
    ∫ ω, stieltjesIntegral (ContinuousLinearMap.lsmul ℝ ℝ).flip (H · ω) (X · ω) t ∂P
      = ∫ ω, stieltjesIntegral (ContinuousLinearMap.lsmul ℝ ℝ).flip (H · ω)
          (compensator X 𝓕 P · ω) t ∂P := sorry

end CompensatorTheorems

/-! ### §4.7 Compensators in Banach spaces and predictable densities -/

section CompensatorBanach

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous]
  [𝓕.IsComplete P] [NormedAddCommGroup F] [NormedSpace ℝ F] {A : ι → Ω → F}

/-- **Existence of the compensator** (Métivier 15.8): an adapted process with finite variation and
locally integrable variation, with values in a space with the Radon-Nikodym property, has a
compensator. -/
theorem HasLocallyIntegrableVariation.isPredictableCompensator_compensator (hF : TauCeti.HasRNP F)
    (hA_int : HasLocallyIntegrableVariation A 𝓕 P) (hA : StronglyAdapted 𝓕 A)
    (hA_fv : HasFiniteVariation A) :
    IsPredictableCompensator A (compensator A 𝓕 P) 𝓕 P := sorry

/-- **Predictable density of a predictable process with finite variation** with respect to its
variation process (Jacod-Shiryaev I.3.13). -/
theorem IsStronglyPredictable.exists_eq_stieltjesIntegralProcess_variationProcess
    (hF : TauCeti.HasRNP F) (hA : IsStronglyPredictable 𝓕 A) (hA_fv : HasFiniteVariation A)
    (hA_bot : A ⊥ = 0) :
    ∃ g : ι → Ω → F, IsStronglyPredictable 𝓕 g ∧ (∀ t ω, ‖g t ω‖ ≤ 1) ∧
      ∀ᵐ ω ∂P, ∀ t, A t ω = stieltjesIntegralProcess (ContinuousLinearMap.lsmul ℝ ℝ).flip g
        (variationProcess A ⊥) t ω := sorry

/-- **Predictable sign of a predictable process with finite variation** (Jacod-Shiryaev I.3.13). -/
theorem IsStronglyPredictable.exists_stieltjesIntegralProcess_eq_variationProcess
    {X : ι → Ω → ℝ} (hX : IsStronglyPredictable 𝓕 X) (hX_fv : HasFiniteVariation X)
    (hX_bot : ∀ ω, X ⊥ ω = 0) :
    ∃ K : ι → Ω → ℝ, IsStronglyPredictable 𝓕 K ∧ (∀ t ω, |K t ω| ≤ 1) ∧
      ∀ᵐ ω ∂P, ∀ t, stieltjesIntegralProcess (ContinuousLinearMap.lsmul ℝ ℝ).flip K X t ω
        = variationProcess X ⊥ t ω := sorry

end CompensatorBanach

/-! ### §4.8 Jumps of compensators -/

section CompensatorJump

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsComplete P]
  [𝓕.IsRightContinuous] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {A C : ι → Ω → E} {S : Ω → WithTop ι}

/-- **Jumps of the compensator at predictable times** (He-Wang-Yan 5.27). -/
theorem IsPredictableCompensator.jumpAt_ae_eq_condExp (hC : IsPredictableCompensator A C 𝓕 P)
    (hS : IsPredictableTime 𝓕 S) (hA_int : Integrable (jumpAt A S) P) :
    jumpAt C S =ᵐ[P] P[jumpAt A S | leftMeasurableSpace 𝓕 S] := sorry

/-- **Bounded jumps of the compensator** (He-Wang-Yan 5.28). -/
theorem IsPredictableCompensator.ae_norm_jump_le (hC : IsPredictableCompensator A C 𝓕 P)
    (hA : StronglyAdapted 𝓕 A)
    (hA_fv : HasFiniteVariation A) {K : ℝ} (hK : ∀ᵐ ω ∂P, ∀ t, ‖Δ (A · ω) t‖ ≤ K) :
    ∀ᵐ ω ∂P, ∀ t, ‖Δ (C · ω) t‖ ≤ K := sorry

/-- **A compensator does not jump at totally inaccessible times.** -/
theorem IsPredictableCompensator.jumpAt_ae_eq_zero_of_isTotallyInaccessibleTime
    (hC : IsPredictableCompensator A C 𝓕 P)
    {T : Ω → WithTop ι} (hT : IsTotallyInaccessibleTime 𝓕 T P) :
    jumpAt C T =ᵐ[P] 0 := sorry

end CompensatorJump

/-! ### §4.9 Decomposition of local martingales -/

section Decomposition

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup E]

/-- The process `Σ_n ξ n 1_{[[T n, ∞[[}`, sum of the single jumps `ξ n` at the random times `T n`.
If for every `ω` and `t` only finitely many `T n ω` are at most `t`, the sum is finite at every
time and the paths are càdlàg with finite variation. -/
noncomputable def sumSingleJump (T : ℕ → Ω → WithTop ι) (ξ : ℕ → Ω → E) : ι → Ω → E :=
  fun t ω ↦ ∑' n, singleJump (T n) (ξ n) t ω

variable [TopologicalSpace ι] [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [PolishSpace ι] {P : Measure Ω} {𝓕 : Filtration ι mΩ} [NormedSpace ℝ E]

open scoped Classical in
/-- **The jumps of a càdlàg adapted process on a progressive set** with finite sections form an
adapted process with finite variation. -/
theorem exists_jump_eq_ite_mem [SFinite P] [𝓕.IsComplete P] [𝓕.IsRightContinuous]
    {X : ι → Ω → E} (hX : StronglyAdapted 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω))
    {J : Set (ι × Ω)} (hJ : MeasurableSet[𝓕.progressive] J)
    (hJ_fin : ∀ ω b, ({s | (s, ω) ∈ J} ∩ Iic b).Finite) :
    ∃ B : ι → Ω → E, StronglyAdapted 𝓕 B ∧ HasFiniteVariation B ∧ (∀ ω, IsCadlag (B · ω)) ∧
      B ⊥ = 0 ∧ (∀ ω t, Δ (B · ω) t = if (t, ω) ∈ J then Δ (X · ω) t else 0) ∧
      (∀ ω (t : ι), {n | nthDebut J n ω ≤ t}.Finite) ∧
      B = sumSingleJump (nthDebut J) fun n ↦ jumpAt X (nthDebut J n) := sorry

/-- **Fundamental decomposition of local martingales** (He-Wang-Yan 7.17, Métivier 23.5 and
23.6). -/
theorem IsLocalMartingale.exists_isLocallySquareIntegrable_add [IsFiniteMeasure P]
    [𝓕.IsComplete P] [𝓕.IsRightContinuous] (hE : TauCeti.HasRNP E) {M : ι → Ω → E}
    (hM : IsLocalMartingale M 𝓕 P) (hM_adapted : StronglyAdapted 𝓕 M)
    (hM_cadlag : ∀ ω, IsCadlag (M · ω)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N A : ι → Ω → E, IsLocallySquareIntegrable N 𝓕 P ∧ StronglyAdapted 𝓕 N ∧
      (∀ ω, IsCadlag (N · ω)) ∧ (∀ᵐ ω ∂P, ∀ t, ‖Δ (N · ω) t‖ ≤ ε) ∧
      IsLocalMartingale A 𝓕 P ∧ StronglyAdapted 𝓕 A ∧ HasFiniteVariation A ∧
      HasLocallyIntegrableVariation A 𝓕 P ∧ A ⊥ = 0 ∧ M = N + A := sorry

end Decomposition

end TauCetiRoadmap.GeneralTheoryOfProcesses
