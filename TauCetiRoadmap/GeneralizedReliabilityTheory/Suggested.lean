module

public import Mathlib
public import TauCeti.Probability.Reliability.CoherentSystem

/-!
# Multistate monotone systems and interval availability: target interfaces

The README is authoritative. These are suggested forms, not an exhaustive checklist;
`sorry` marks mathematical targets, not completed proofs.

The existing binary coherent-system formalization is supplied by
`TauCeti.Probability.Reliability.CoherentSystem`. This file suggests new
multistate and fixed-interval interfaces. It deliberately contains no
fault-tree, MOCUS, reliability-block-diagram, or event-tree API.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Set
open scoped BigOperators ENNReal NNReal
attribute [local instance] Classical.propDecidable

namespace TauCetiRoadmap.GeneralizedReliabilityTheory

variable {Ω : Type*} [MeasurableSpace Ω]

/-! ## Layer 1: measurable probability semantics -/

structure ReliabilityModel where
  probability : Measure Ω
  probability_is_probability : IsProbabilityMeasure probability
  success : Set Ω
  measurable_success : MeasurableSet success

namespace ReliabilityModel

instance (M : ReliabilityModel (Ω := Ω)) : IsProbabilityMeasure M.probability :=
  M.probability_is_probability

def failure (M : ReliabilityModel (Ω := Ω)) : Set Ω := M.successᶜ

def reliability (M : ReliabilityModel (Ω := Ω)) : ℝ := M.probability.real M.success

def failureProbability (M : ReliabilityModel (Ω := Ω)) : ℝ :=
  M.probability.real M.failure

theorem measurable_failure (M : ReliabilityModel (Ω := Ω)) : MeasurableSet M.failure := by
  exact M.measurable_success.compl

theorem reliability_nonneg (M : ReliabilityModel (Ω := Ω)) : 0 ≤ M.reliability := by
  sorry

theorem reliability_le_one (M : ReliabilityModel (Ω := Ω)) : M.reliability ≤ 1 := by
  sorry

theorem reliability_add_failure (M : ReliabilityModel (Ω := Ω)) :
    M.reliability + M.failureProbability = 1 := by
  sorry

end ReliabilityModel

structure Observation (α : Type*) [MeasurableSpace α] where
  value : Ω → α
  measurable_value : Measurable value

def inducedReliabilityModel {α : Type*} [MeasurableSpace α]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (X : Observation (Ω := Ω) α)
    (success : Set α) (measurable_success : MeasurableSet success) :
    ReliabilityModel (Ω := Ω) where
  probability := μ
  probability_is_probability := inferInstance
  success := X.value ⁻¹' success
  measurable_success := X.measurable_value measurable_success

theorem inducedLaw_probability (μ : Measure Ω) [IsProbabilityMeasure μ]
    {α : Type*} [MeasurableSpace α] (X : Observation α)
    (success : Set α) (hsuccess : MeasurableSet success) :
    (Measure.map X.value μ).real success = μ.real (X.value ⁻¹' success) := by
  sorry

theorem reliability_mono (μ : Measure Ω) [IsProbabilityMeasure μ]
    {A B : Set Ω} (h : A ⊆ B) : μ.real A ≤ μ.real B := by
  sorry

theorem reliability_congr (μ : Measure Ω) {A B : Set Ω}
    (h : A =ᵐ[μ] B) : μ.real A = μ.real B := by
  sorry

theorem intersection_probability_of_independent {ι : Type*} [Fintype ι]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (events : ι → Set Ω)
    (measurable_events : ∀ i, MeasurableSet (events i))
    (independent : iIndepSet events μ) :
    μ.real (⋂ i, events i) = ∏ i, μ.real (events i) := by
  sorry

/-! ## Layer 2: static multistate systems -/

structure SystemModel (ι : Type*) (S : ι → Type*) (β : Type*)
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β] where
  structureFunction : ((i : ι) → S i) → β
  measurable_structureFunction : Measurable structureFunction
  goodState : Set β
  measurable_goodState : MeasurableSet goodState

def SystemModel.success {ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : Ω → (i : ι) → S i) : Set Ω :=
  {ω | M.structureFunction (X ω) ∈ M.goodState}

theorem system_success_measurable {ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : Ω → (i : ι) → S i) (hX : Measurable X) :
    MeasurableSet (M.success X) := by
  exact M.measurable_goodState.preimage (M.measurable_structureFunction.comp hX)

def thresholdEvent {β : Type*} [Preorder β] (Y : Ω → β) (level : β) : Set Ω :=
  {ω | level ≤ Y ω}

theorem thresholdEvent_antitone {Ω : Type*} {β : Type*} [Preorder β] (Y : Ω → β)
    {a b : β} (h : a ≤ b) : thresholdEvent Y b ⊆ thresholdEvent Y a := by
  exact fun _ hω => h.trans hω

theorem thresholdEvent_mono {Ω : Type*} {ι β : Type*} {S : ι → Type*}
    [∀ i, Preorder (S i)] [Preorder β]
    (φ : ((i : ι) → S i) → β) (hφ : Monotone φ)
    (X Y : Ω → (i : ι) → S i) (hXY : ∀ ω, X ω ≤ Y ω) (level : β) :
    thresholdEvent (φ ∘ X) level ⊆ thresholdEvent (φ ∘ Y) level := by
  exact fun ω hω => hω.trans (hφ (hXY ω))

theorem system_probability_eq_sum {ι β : Type*} {S : ι → Type*}
    [Fintype ι] [∀ i, Fintype (S i)] [∀ i, MeasurableSpace (S i)]
    [∀ i, MeasurableSingletonClass (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (X : Ω → (i : ι) → S i) (hX : Measurable X)
    (hInd : iIndepFun (fun i ω => X ω i) μ) :
    μ.real (M.success X) =
      ∑ x : ((i : ι) → S i), if M.structureFunction x ∈ M.goodState
        then ∏ i, μ.real {ω | X ω i = x i} else 0 := by
  classical
  sorry

/-- Binary observations on an arbitrary probability space connect to the existing polynomial. -/
theorem binary_probability_eq_reliability {ι : Type*} [Fintype ι] [DecidableEq ι]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (events : ι → Set Ω)
    (hmeas : ∀ i, MeasurableSet (events i)) (hInd : iIndepSet events μ)
    (W : Finset (Finset ι)) :
    μ.real {ω | Finset.univ.filter (fun i => ω ∈ events i) ∈ W} =
      TauCeti.Reliability.reliability W (fun i => μ.real (events i)) := by
  sorry

def IsMultistateMonotone {ι β : Type*} {S : ι → Type*}
    [∀ i, PartialOrder (S i)] [∀ i, OrderBot (S i)] [∀ i, OrderTop (S i)]
    [PartialOrder β] [OrderBot β] [OrderTop β]
    (φ : ((i : ι) → S i) → β) : Prop :=
  Monotone φ ∧ φ (fun _ => ⊥) = ⊥ ∧ φ (fun _ => ⊤) = ⊤

def IsMinimalPathVector {ι β : Type*} {S : ι → Type*}
    [∀ i, PartialOrder (S i)] [LinearOrder β]
    (φ : ((i : ι) → S i) → β) (level : β) (x : (i : ι) → S i) : Prop :=
  level ≤ φ x ∧ ∀ y, y < x → ¬level ≤ φ y

def IsMinimalCutVector {ι β : Type*} {S : ι → Type*}
    [∀ i, PartialOrder (S i)] [LinearOrder β]
    (φ : ((i : ι) → S i) → β) (level : β) (x : (i : ι) → S i) : Prop :=
  φ x < level ∧ ∀ y, x < y → level ≤ φ y

theorem exists_minimalPathVector_le {ι β : Type*} {S : ι → Type*}
    [Fintype ι] [∀ i, Fintype (S i)] [∀ i, PartialOrder (S i)] [LinearOrder β]
    (φ : ((i : ι) → S i) → β) (level : β) (x : (i : ι) → S i)
    (hx : level ≤ φ x) :
    ∃ y ≤ x, IsMinimalPathVector φ level y := by
  sorry

theorem exists_minimalCutVector_ge {ι β : Type*} {S : ι → Type*}
    [Fintype ι] [∀ i, Fintype (S i)] [∀ i, PartialOrder (S i)] [LinearOrder β]
    (φ : ((i : ι) → S i) → β) (level : β) (x : (i : ι) → S i)
    (hx : φ x < level) :
    ∃ y, x ≤ y ∧ IsMinimalCutVector φ level y := by
  sorry

/-! ## Layer 3: availability in a fixed time interval -/

structure StateProcess (Time State : Type*) [MeasurableSpace State] where
  state : Time → Ω → State
  measurable_state : ∀ t, Measurable (state t)

def StateProcess.upEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (t : Time) : Set Ω :=
  X.state t ⁻¹' good

theorem StateProcess.measurable_upEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (hg : MeasurableSet good)
    (t : Time) : MeasurableSet (X.upEvent good t) := hg.preimage (X.measurable_state t)

def StateProcess.intervalUpEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (I : Set Time) : Set Ω :=
  {ω | ∀ t ∈ I, X.state t ω ∈ good}

def StateProcess.intervalDownEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (I : Set Time) : Set Ω :=
  {ω | ∀ t ∈ I, X.state t ω ∉ good}

def StateProcess.intervalAvailability {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω)
    (good : Set State) (I : Set Time)
    (_measurable : MeasurableSet (X.intervalUpEvent good I)) : ℝ :=
  μ.real (X.intervalUpEvent good I)

def StateProcess.intervalUnavailability {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω)
    (good : Set State) (I : Set Time)
    (_measurable : MeasurableSet (X.intervalDownEvent good I)) : ℝ :=
  μ.real (X.intervalDownEvent good I)

theorem StateProcess.measurable_intervalUpEvent_countable {Time State : Type*}
    [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State)
    (hg : MeasurableSet good) (I : Set Time) (hcountable : I.Countable) :
    MeasurableSet (X.intervalUpEvent good I) := by
  sorry

theorem StateProcess.measurable_intervalDownEvent_countable {Time State : Type*}
    [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State)
    (hg : MeasurableSet good) (I : Set Time) (hcountable : I.Countable) :
    MeasurableSet (X.intervalDownEvent good I) := by
  sorry

theorem StateProcess.interval_events_disjoint {Time State : Type*}
    [MeasurableSpace State] (X : StateProcess (Ω := Ω) Time State)
    (good : Set State) {I : Set Time} (hI : I.Nonempty) :
    Disjoint (X.intervalUpEvent good I) (X.intervalDownEvent good I) := by
  sorry

theorem StateProcess.intervalUpEvent_singleton {Time State : Type*}
    [MeasurableSpace State] (X : StateProcess (Ω := Ω) Time State)
    (good : Set State) (t : Time) :
    X.intervalUpEvent good {t} = X.upEvent good t := by
  ext ω
  simp [StateProcess.intervalUpEvent, StateProcess.upEvent]

theorem StateProcess.intervalDownEvent_singleton {Time State : Type*}
    [MeasurableSpace State] (X : StateProcess (Ω := Ω) Time State)
    (good : Set State) (t : Time) :
    X.intervalDownEvent good {t} = (X.upEvent good t)ᶜ := by
  ext ω
  simp [StateProcess.intervalDownEvent, StateProcess.upEvent]

theorem StateProcess.intervalAvailability_add_unavailability_le_one
    {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (good : Set State) {I : Set Time} (hI : I.Nonempty)
    (hup : MeasurableSet (X.intervalUpEvent good I))
    (hdown : MeasurableSet (X.intervalDownEvent good I)) :
    X.intervalAvailability μ good I hup + X.intervalUnavailability μ good I hdown ≤ 1 := by
  sorry

theorem StateProcess.intervalAvailability_add_unavailability_singleton
    {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (good : Set State) (hg : MeasurableSet good) (t : Time) :
    X.intervalAvailability μ good {t}
        (X.measurable_intervalUpEvent_countable good hg {t} (Set.countable_singleton t)) +
      X.intervalUnavailability μ good {t}
        (X.measurable_intervalDownEvent_countable good hg {t} (Set.countable_singleton t)) = 1 := by
  sorry

theorem StateProcess.intervalUpEvent_antitone {Time State : Type*}
    [MeasurableSpace State] (X : StateProcess (Ω := Ω) Time State)
    (good : Set State) {I J : Set Time} (h : I ⊆ J) :
    X.intervalUpEvent good J ⊆ X.intervalUpEvent good I := by
  exact fun _ hω t ht => hω t (h ht)

theorem StateProcess.intervalUpEvent_mono_good {Time State : Type*}
    [MeasurableSpace State] (X : StateProcess (Ω := Ω) Time State)
    {good better : Set State} (h : good ⊆ better) (I : Set Time) :
    X.intervalUpEvent good I ⊆ X.intervalUpEvent better I := by
  exact fun _ hω t ht => h (hω t ht)

def SystemModel.process {Time ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : StateProcess (Ω := Ω) Time ((i : ι) → S i)) :
    StateProcess (Ω := Ω) Time β where
  state t := M.structureFunction ∘ X.state t
  measurable_state t := M.measurable_structureFunction.comp (X.measurable_state t)

theorem SystemModel.process_upEvent {Time ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : StateProcess (Ω := Ω) Time ((i : ι) → S i)) (t : Time) :
    (M.process X).upEvent M.goodState t = M.success (X.state t) := rfl

def IndependentProcessesOn {Time Component : Type*} {State : Component → Type*}
    [∀ component, MeasurableSpace (State component)]
    (processes : (component : Component) → StateProcess (Ω := Ω) Time (State component))
    (μ : Measure Ω) (times : Set Time) : Prop :=
  ∀ (sampleCount : ℕ) (sampleTimes : Fin sampleCount → Time),
    (∀ sampleIndex, sampleTimes sampleIndex ∈ times) →
      iIndepFun (fun component outcome sampleIndex =>
        (processes component).state (sampleTimes sampleIndex) outcome) μ

theorem independent_intervalUpEvents {Time Component : Type*} {State : Component → Type*}
    [Fintype Component] [∀ component, MeasurableSpace (State component)]
    (processes : (component : Component) → StateProcess (Ω := Ω) Time (State component))
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (good : (component : Component) → Set (State component))
    (measurable_good : ∀ component, MeasurableSet (good component))
    (times : Set Time) (countable_times : times.Countable)
    (independent : IndependentProcessesOn processes μ times) :
    iIndepSet (fun component => (processes component).intervalUpEvent (good component) times) μ := by
  sorry

theorem StateProcess.closedIntervalUpEvent_eq_rational {State : Type*}
    [MeasurableSpace State] [TopologicalSpace State] [DiscreteTopology State]
    (X : StateProcess (Ω := Ω) ℝ State) (good : Set State) (a b : ℝ) (hab : a ≤ b)
    (hrc : ∀ ω t, ContinuousWithinAt (fun s => X.state s ω) (Set.Ici t) t) :
    X.intervalUpEvent good (Set.Icc a b) = X.upEvent good b ∩
      ⋂ q : ℚ, ⋂ (_ : a ≤ (q : ℝ)), ⋂ (_ : (q : ℝ) < b), X.upEvent good q := by
  sorry

theorem StateProcess.measurable_closedIntervalUpEvent {State : Type*}
    [MeasurableSpace State] [TopologicalSpace State] [DiscreteTopology State]
    (X : StateProcess (Ω := Ω) ℝ State) (good : Set State) (hg : MeasurableSet good)
    (a b : ℝ) (hab : a ≤ b)
    (hrc : ∀ ω t, ContinuousWithinAt (fun s => X.state s ω) (Set.Ici t) t) :
    MeasurableSet (X.intervalUpEvent good (Set.Icc a b)) := by
  sorry

/-! ## Layer 4: interoperability checks -/

theorem structureFunction_rightContinuous {ι β : Type*} {S : ι → Type*}
    [Fintype ι] [∀ i, TopologicalSpace (S i)] [∀ i, DiscreteTopology (S i)]
    [TopologicalSpace β] (φ : ((i : ι) → S i) → β) (X : ℝ → (i : ι) → S i)
    (hX : ∀ i t, ContinuousWithinAt (fun s => X s i) (Set.Ici t) t) (t : ℝ) :
    ContinuousWithinAt (fun s => φ (X s)) (Set.Ici t) t := by
  sorry

example : (∀ t ∈ Set.Icc (0 : ℕ) 2, (if t = 1 then (0 : Fin 3) else 2) ≥ 1) = False := by
  simp

example : Fintype.card (Fin 2 × Fin 3) = 6 := by
  decide

end TauCetiRoadmap.GeneralizedReliabilityTheory
