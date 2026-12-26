module

public import Mathlib
public import TauCetiRoadmap.AgeingClassesAndCoherentSystems.Suggested

/-!
# Multistate reliability theory: target interfaces

The README is authoritative. These are suggested forms, not an exhaustive checklist;
`sorry` marks mathematical targets, not completed proofs.

The binary coherent-system interface is supplied by
`TauCetiRoadmap.AgeingClassesAndCoherentSystems.Suggested`. This file suggests
interfaces for multistate systems, static fault trees and reliability block
diagrams, event trees, generic cut-set correctness, and fixed-interval availability.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Set
open scoped BigOperators ENNReal NNReal
attribute [local instance] Classical.propDecidable

namespace TauCetiRoadmap.MultiStateReliabilityTheory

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
      TauCetiRoadmap.AgeingClassesAndCoherentSystems.reliability W
        (fun i => μ.real (events i)) := by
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

/-! ## Layer 3: static reliability diagrams and minimal cuts -/

inductive FaultTree (ι : Type*) where
  | basic (label : ι)
  | univ
  | empty
  | inter (children : List (FaultTree ι))
  | union (children : List (FaultTree ι))
  | compl (child : FaultTree ι)

namespace FaultTree

def failureEvent {ι : Type*} (failureEvents : ι → Set Ω) : FaultTree ι → Set Ω
  | .basic label => failureEvents label
  | .univ => Set.univ
  | .empty => ∅
  | .inter children => (children.map (failureEvent failureEvents)).foldr (· ∩ ·) Set.univ
  | .union children => (children.map (failureEvent failureEvents)).foldr (· ∪ ·) ∅
  | .compl child => (child.failureEvent failureEvents)ᶜ

theorem measurable_failureEvent {ι : Type*} (tree : FaultTree ι)
    (failureEvents : ι → Set Ω)
    (measurable_failureEvents : ∀ label, MeasurableSet (failureEvents label)) :
    MeasurableSet (tree.failureEvent failureEvents) := by
  sorry

def bind {ι κ : Type*} (replacement : ι → FaultTree κ) : FaultTree ι → FaultTree κ
  | .basic label => replacement label
  | .univ => .univ
  | .empty => .empty
  | .inter children => .inter (children.map (bind replacement))
  | .union children => .union (children.map (bind replacement))
  | .compl child => .compl (child.bind replacement)

def map {ι κ : Type*} (rename : ι → κ) (tree : FaultTree ι) : FaultTree κ :=
  tree.bind (.basic ∘ rename)

theorem failureEvent_bind {ι κ : Type*} (tree : FaultTree ι)
    (replacement : ι → FaultTree κ) (failureEvents : κ → Set Ω) :
    (tree.bind replacement).failureEvent failureEvents =
      tree.failureEvent fun label => (replacement label).failureEvent failureEvents := by
  sorry

def IsPositive : FaultTree ι → Prop
  | .basic _ | .univ | .empty => True
  | .inter children | .union children => ∀ child ∈ children, child.IsPositive
  | .compl _ => False

def failureAssignments (tree : FaultTree ι) : Set (Set ι) :=
  tree.failureEvent fun label => {failed | label ∈ failed}

theorem failureAssignments_mono (tree : FaultTree ι) (positive : tree.IsPositive) :
    Monotone fun failed : Set ι => failed ∈ tree.failureAssignments := by
  sorry

end FaultTree

inductive ReliabilityBlockDiagram (ι : Type*) where
  | component (label : ι)
  | series (children : List (ReliabilityBlockDiagram ι))
  | parallel (children : List (ReliabilityBlockDiagram ι))
  | kOutOfN (k : ℕ) (components : Finset ι)

namespace ReliabilityBlockDiagram

def successEvent {ι : Type*} (working : ι → Set Ω) : ReliabilityBlockDiagram ι → Set Ω
  | .component label => working label
  | .series children => (children.map (successEvent working)).foldr (· ∩ ·) Set.univ
  | .parallel children => (children.map (successEvent working)).foldr (· ∪ ·) ∅
  | .kOutOfN k s => {ω | k ≤ (s.filter fun i => ω ∈ working i).card}

def toFaultTree : ReliabilityBlockDiagram ι → FaultTree ι
  | .component label => .basic label
  | .series children => .union (children.map toFaultTree)
  | .parallel children => .inter (children.map toFaultTree)
  -- Failure means every k-subset contains a failed component, even at k = 0 or k > n.
  | .kOutOfN k s => .inter ((s.powersetCard k).toList.map fun g =>
      .union (g.toList.map FaultTree.basic))

theorem toFaultTree_failureEvent (diagram : ReliabilityBlockDiagram ι)
    (failureEvents : ι → Set Ω) :
    diagram.toFaultTree.failureEvent failureEvents =
      (diagram.successEvent fun label => (failureEvents label)ᶜ)ᶜ := by
  sorry

theorem measurable_successEvent (diagram : ReliabilityBlockDiagram ι)
    (working : ι → Set Ω) (measurable_working : ∀ label, MeasurableSet (working label)) :
    MeasurableSet (diagram.successEvent working) := by
  sorry

theorem series_probability {ι : Type*} [DecidableEq ι]
    (components : Finset ι)
    (working : ι → Set Ω) (measurable_working : ∀ label, MeasurableSet (working label))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (independent : iIndepSet working μ) :
    μ.real ((ReliabilityBlockDiagram.series
      (components.toList.map ReliabilityBlockDiagram.component)).successEvent working) =
      ∏ label ∈ components, μ.real (working label) := by
  sorry

theorem parallel_probability {ι : Type*} [DecidableEq ι]
    (components : Finset ι)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    μ.real ((parallel (components.toList.map component)).successEvent working) =
      1 - ∏ i ∈ components, (1 - μ.real (working i)) := by
  sorry

/-! ### 3.5 Nested diagrams -/

def support {ι : Type*} [DecidableEq ι] : ReliabilityBlockDiagram ι → Finset ι
  | .component i => {i}
  | .series children | .parallel children =>
      (children.map support).foldr (· ∪ ·) ∅
  | .kOutOfN _ components => components

theorem independent_successEvents {ι : Type*} [DecidableEq ι]
    (children : List (ReliabilityBlockDiagram ι))
    (disjoint : Pairwise fun i j => Disjoint (children.get i).support (children.get j).support)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    iIndepSet (fun i => (children.get i).successEvent working) μ := by
  sorry

theorem composition_probability (children : List (ReliabilityBlockDiagram ι))
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hind : iIndepSet (fun i => (children.get i).successEvent working) μ) :
    μ.real ((series children).successEvent working) =
      (∏ i, μ.real ((children.get i).successEvent working)) ∧
    μ.real ((parallel children).successEvent working) =
      1 - ∏ i, (1 - μ.real ((children.get i).successEvent working)) := by
  sorry

theorem series_parallel_probability {ι : Type*} [DecidableEq ι]
    (groups : Finset (Finset ι))
    (disjoint : Set.PairwiseDisjoint (groups : Set (Finset ι)) id)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    μ.real ((series (groups.toList.map fun g =>
      parallel (g.toList.map component))).successEvent working) =
      ∏ g ∈ groups, (1 - ∏ i ∈ g, (1 - μ.real (working i))) := by
  sorry

theorem parallel_series_probability {ι : Type*} [DecidableEq ι]
    (groups : Finset (Finset ι))
    (disjoint : Set.PairwiseDisjoint (groups : Set (Finset ι)) id)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    μ.real ((parallel (groups.toList.map fun g =>
      series (g.toList.map component))).successEvent working) =
      1 - ∏ g ∈ groups, (1 - ∏ i ∈ g, μ.real (working i)) := by
  sorry

/-! ### 3.6 Voting among distinct components -/

theorem kOutOfN_eq_expansion (k : ℕ) (s : Finset ι) (working : ι → Set Ω) :
    (kOutOfN k s).successEvent working =
      (parallel ((s.powersetCard k).toList.map fun g =>
        series (g.toList.map component))).successEvent working := by
  sorry

theorem kOutOfN_probability {ι : Type*} [DecidableEq ι] (k : ℕ) (s : Finset ι)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    μ.real ((kOutOfN k s).successEvent working) =
      ∑ a ∈ s.powerset.filter (fun a => k ≤ a.card),
        (∏ i ∈ a, μ.real (working i)) * ∏ i ∈ s \ a, (1 - μ.real (working i)) := by
  sorry

theorem kOutOfN_probability_of_equal (k : ℕ) (s : Finset ι)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ)
    (p : ℝ) (hequal : ∀ i ∈ s, μ.real (working i) = p) :
    μ.real ((kOutOfN k s).successEvent working) =
      ∑ r ∈ Finset.Icc k s.card, (s.card.choose r : ℝ) * p ^ r * (1 - p) ^ (s.card - r) := by
  sorry

end ReliabilityBlockDiagram

structure EventTree (Path Consequence : Type*) where
  initiatingEvent : Set Ω
  measurable_initiatingEvent : MeasurableSet initiatingEvent
  paths : Finset Path
  branches : Path → List (Set Ω)
  measurable_branches : ∀ path, ∀ branch ∈ branches path, MeasurableSet branch
  consequence : Path → Consequence

namespace EventTree

def pathEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) : Set Ω :=
  tree.initiatingEvent ∩ (tree.branches path).foldr (· ∩ ·) Set.univ

def consequenceEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (consequence : Consequence) : Set Ω :=
  ⋃ path ∈ tree.paths, ⋃ (_ : tree.consequence path = consequence), tree.pathEvent path

def prefixEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) (length : ℕ) : Set Ω :=
  tree.initiatingEvent ∩ ((tree.branches path).take length).foldr (· ∩ ·) Set.univ

theorem measurable_pathEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) :
    MeasurableSet (tree.pathEvent path) := by
  sorry

theorem measurable_prefixEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) (length : ℕ) :
    MeasurableSet (tree.prefixEvent path length) := by
  sorry

theorem measurable_consequenceEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (consequence : Consequence) :
    MeasurableSet (tree.consequenceEvent consequence) := by
  sorry

theorem pathEvent_subset {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) :
    tree.pathEvent path ⊆ tree.initiatingEvent := Set.inter_subset_left

theorem prefixEvent_antitone {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path)
    {short long : ℕ} (h : short ≤ long) :
    tree.prefixEvent path long ⊆ tree.prefixEvent path short := by
  sorry

def PathsPartition {Path Consequence : Type*} [DecidableEq Path]
    (tree : EventTree (Ω := Ω) Path Consequence) : Prop :=
  Set.PairwiseDisjoint (↑tree.paths) tree.pathEvent ∧
    ⋃ path ∈ tree.paths, tree.pathEvent path = tree.initiatingEvent

theorem probability_eq_sum_pathProbabilities {Path Consequence : Type*} [DecidableEq Path]
    (tree : EventTree (Ω := Ω) Path Consequence) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (partition : tree.PathsPartition) :
    μ.real tree.initiatingEvent = ∑ path ∈ tree.paths, μ.real (tree.pathEvent path) := by
  sorry

theorem pathProbability_eq_conditionalProduct {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (path : Path) :
    μ.real (tree.pathEvent path) =
      μ.real tree.initiatingEvent *
        ∏ branchIndex : Fin (tree.branches path).length,
          (μ[|tree.prefixEvent path branchIndex]).real
            ((tree.branches path).get branchIndex) := by
  sorry

theorem probability_consequenceEvent_eq_sum {Path Consequence : Type*}
    [DecidableEq Path] (tree : EventTree (Ω := Ω) Path Consequence)
    (μ : Measure Ω) [IsProbabilityMeasure μ] (partition : tree.PathsPartition)
    (consequence : Consequence) :
    μ.real (tree.consequenceEvent consequence) =
      ∑ path ∈ tree.paths with tree.consequence path = consequence,
        μ.real (tree.pathEvent path) := by
  sorry

def ConsequenceEquivalent {Path₁ Path₂ Consequence : Type*}
    [DecidableEq Path₁] [DecidableEq Path₂]
    (left : EventTree (Ω := Ω) Path₁ Consequence)
    (right : EventTree (Ω := Ω) Path₂ Consequence) : Prop :=
  ∀ consequence,
    left.consequenceEvent consequence = right.consequenceEvent consequence

end EventTree

abbrev Cut (ι : Type*) := Finset ι
abbrev CutFamily (ι : Type*) := Finset (Cut ι)
abbrev FailurePredicate (ι : Type*) := Set ι → Prop

def Cut.satisfies (cut : Cut ι) (failed : Set ι) : Prop := (cut : Set ι) ⊆ failed

def CutFamily.realizes (cuts : CutFamily ι) (failed : Set ι) : Prop :=
  ∃ cut ∈ cuts, cut.satisfies failed

def IsMonotoneFailure (fails : FailurePredicate ι) : Prop := Monotone fails

def IsCutSet (fails : FailurePredicate ι) (cut : Cut ι) : Prop :=
  ∀ failed, cut.satisfies failed → fails failed

def IsMinimalCutSet (fails : FailurePredicate ι) (cut : Cut ι) : Prop :=
  IsCutSet fails cut ∧ ∀ smaller, smaller ⊂ cut → ¬ IsCutSet fails smaller

def IsSoundCutFamily (fails : FailurePredicate ι) (cuts : CutFamily ι) : Prop :=
  ∀ cut ∈ cuts, IsCutSet fails cut

def IsCompleteCutFamily (fails : FailurePredicate ι) (cuts : CutFamily ι) : Prop :=
  ∀ failed, fails failed → cuts.realizes failed

def IsCutSetFamily (fails : FailurePredicate ι) (cuts : CutFamily ι) : Prop :=
  ∀ failed, cuts.realizes failed ↔ fails failed

def IsMinimalCutSetFamily (fails : FailurePredicate ι) (cuts : CutFamily ι) : Prop :=
  IsCutSetFamily fails cuts ∧ ∀ cut ∈ cuts, IsMinimalCutSet fails cut

theorem isCutSetFamily_iff_sound_complete
    (fails : FailurePredicate ι) (cuts : CutFamily ι) :
    IsCutSetFamily fails cuts ↔ IsSoundCutFamily fails cuts ∧ IsCompleteCutFamily fails cuts := by
  sorry

theorem isCutSet_iff {fails : FailurePredicate ι} (monotone : IsMonotoneFailure fails)
    (cut : Cut ι) : IsCutSet fails cut ↔ fails (cut : Set ι) := by
  sorry

theorem exists_minimalCutSet_subset {ι : Type*} [Fintype ι] [DecidableEq ι]
    {fails : FailurePredicate ι} (monotone : IsMonotoneFailure fails)
    {failed : Set ι} (failure : fails failed) :
    ∃ cut, IsMinimalCutSet fails cut ∧ cut.satisfies failed := by
  sorry

theorem minimalCutSetFamily_antichain
    {fails : FailurePredicate ι} {cuts : CutFamily ι}
    (minimal : IsMinimalCutSetFamily fails cuts) :
    ∀ left ∈ cuts, ∀ right ∈ cuts, left ≠ right → ¬ left ⊂ right := by
  sorry

def FaultTree.failurePredicate (tree : FaultTree ι) : FailurePredicate ι :=
  fun failed => failed ∈ tree.failureAssignments

theorem FaultTree.monotone_failurePredicate (tree : FaultTree ι) (positive : tree.IsPositive) :
    IsMonotoneFailure tree.failurePredicate := by
  sorry

def cutEvent (failureEvents : ι → Set Ω) (cut : Cut ι) : Set Ω :=
  ⋂ label ∈ cut, failureEvents label

theorem measurable_cutEvent
    (failureEvents : ι → Set Ω)
    (measurable_failureEvents : ∀ label, MeasurableSet (failureEvents label))
    (cut : Cut ι) :
    MeasurableSet (cutEvent failureEvents cut) := by
  sorry

theorem FaultTree.failureEvent_eq_union_cutEvents {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (cuts : CutFamily ι)
    (correct : IsCutSetFamily tree.failurePredicate cuts)
    (failureEvents : ι → Set Ω) :
    tree.failureEvent failureEvents =
      ⋃ cut ∈ cuts, cutEvent failureEvents cut := by
  sorry

theorem cutEvent_subset_failureEvent {ι : Type*}
    (tree : FaultTree ι) (cut : Cut ι) (cutSet : IsCutSet tree.failurePredicate cut)
    (failureEvents : ι → Set Ω) :
    cutEvent failureEvents cut ⊆ tree.failureEvent failureEvents := by
  sorry

theorem probability_le_sum_cutEvents {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (cuts : CutFamily ι)
    (correct : IsCutSetFamily tree.failurePredicate cuts)
    (failureEvents : ι → Set Ω)
    (measurable_failureEvents : ∀ label, MeasurableSet (failureEvents label))
    (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ.real (tree.failureEvent failureEvents) ≤
      ∑ cut ∈ cuts, μ.real (cutEvent failureEvents cut) := by
  sorry

theorem probability_eq_sum_cutEvents_of_pairwiseDisjoint {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (cuts : CutFamily ι)
    (correct : IsCutSetFamily tree.failurePredicate cuts)
    (failureEvents : ι → Set Ω)
    (measurable_failureEvents : ∀ label, MeasurableSet (failureEvents label))
    (pairwiseDisjoint : Set.PairwiseDisjoint (cuts : Set (Cut ι)) (cutEvent failureEvents))
    (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ.real (tree.failureEvent failureEvents) =
      ∑ cut ∈ cuts, μ.real (cutEvent failureEvents cut) := by
  sorry

/-! ## Layer 4: availability in a fixed time interval -/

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

/-! ## Layer 5: interoperability checks -/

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

end TauCetiRoadmap.MultiStateReliabilityTheory
