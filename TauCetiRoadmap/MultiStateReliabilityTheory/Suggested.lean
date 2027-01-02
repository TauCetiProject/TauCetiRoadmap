module

public import Mathlib

/-!
# Multistate reliability theory: target signatures

The README is authoritative. These are suggested forms, not an exhaustive checklist;
`sorry` marks mathematical targets, not completed proofs.

The coherence and interval bounds use the full common scale. Both headline chains
are stated for nonempty countable time sets. The closed-interval chains follow
under pathwise right continuity. For each time t in [a, b], apply the countable
chains to the rational times in [a, b] together with b and t. By §4.2 the
component and system interval events are unchanged, so the outer bounds and
interval probabilities are unchanged too. Each probability is therefore bounded
above by the singleton upper bound at t. Take the infimum over all t in [a, b].
The final inequality follows since the infimum over the full interval is at
most the infimum over the original countable set.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Set
open scoped BigOperators ENNReal NNReal
attribute [local instance] Classical.propDecidable

namespace TauCetiRoadmap.MultiStateReliabilityTheory

variable {Ω : Type*} [MeasurableSpace Ω]

/-! ## Layer 1: measurable probability semantics -/

/-- A probability measure with a measurable success event. -/
structure ReliabilityModel where
  probability : Measure Ω
  probability_is_probability : IsProbabilityMeasure probability
  success : Set Ω
  measurable_success : MeasurableSet success

namespace ReliabilityModel

/-- The model carries a normalized probability measure. -/
instance (M : ReliabilityModel (Ω := Ω)) : IsProbabilityMeasure M.probability :=
  M.probability_is_probability

/-- Failure is the complement of success. -/
def failure (M : ReliabilityModel (Ω := Ω)) : Set Ω := M.successᶜ

/-- Probability of success. -/
def reliability (M : ReliabilityModel (Ω := Ω)) : ℝ := M.probability.real M.success

/-- Probability of failure. -/
def failureProbability (M : ReliabilityModel (Ω := Ω)) : ℝ :=
  M.probability.real M.failure

end ReliabilityModel

/-- Pull the acceptable states back along the observation. -/
def inducedReliabilityModel {α : Type*} [MeasurableSpace α]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (X : Ω → α) (hX : Measurable X)
    (success : Set α) (measurable_success : MeasurableSet success) :
    ReliabilityModel (Ω := Ω) where
  probability := μ
  probability_is_probability := inferInstance
  success := X ⁻¹' success
  measurable_success := hX measurable_success

/-- The union of independent events has probability one minus the product of failure probabilities. -/
theorem union_probability_of_independent {ι : Type*} [Fintype ι]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (events : ι → Set Ω)
    (measurable_events : ∀ i, MeasurableSet (events i))
    (independent : iIndepSet events μ) :
    μ.real (⋃ i, events i) = 1 - ∏ i, (1 - μ.real (events i)) := by
  sorry

/-! ## Layer 2: static multistate systems -/

/-- A measurable performance function and its acceptable states. -/
structure SystemModel (ι : Type*) (S : ι → Type*) (β : Type*)
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β] where
  structureFunction : ((i : ι) → S i) → β
  measurable_structureFunction : Measurable structureFunction
  goodState : Set β
  measurable_goodState : MeasurableSet goodState

/-- Outcomes whose joint component state gives acceptable performance. -/
def SystemModel.success {ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : Ω → (i : ι) → S i) : Set Ω :=
  {ω | M.structureFunction (X ω) ∈ M.goodState}

/-- Check that measurable joint observations induce a measurable success event. -/
theorem system_success_measurable {ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : Ω → (i : ι) → S i) (hX : Measurable X) :
    MeasurableSet (M.success X) := by
  exact M.measurable_goodState.preimage (M.measurable_structureFunction.comp hX)

/-- Outcomes meeting a specified performance threshold. -/
def thresholdEvent {β : Type*} [Preorder β] (Y : Ω → β) (level : β) : Set Ω :=
  {ω | level ≤ Y ω}

/-- Sum the probabilities of successful configurations of independent components. -/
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

/-- Binary success probability is the working-set reliability polynomial. -/
theorem binary_probability_eq_reliability {ι : Type*} [Fintype ι] [DecidableEq ι]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (events : ι → Set Ω)
    (hmeas : ∀ i, MeasurableSet (events i)) (hInd : iIndepSet events μ)
    (W : Finset (Finset ι)) :
    μ.real {ω | Finset.univ.filter (fun i => ω ∈ events i) ∈ W} =
      ∑ s ∈ W, (∏ i ∈ s, μ.real (events i)) * ∏ i ∈ sᶜ, (1 - μ.real (events i)) := by
  sorry

/-- Performance is monotone and preserves both extreme configurations. -/
def IsMultistateMonotone {ι β : Type*} {S : ι → Type*}
    [∀ i, PartialOrder (S i)] [∀ i, OrderBot (S i)] [∀ i, OrderTop (S i)]
    [PartialOrder β] [OrderBot β] [OrderTop β]
    (φ : ((i : ι) → S i) → β) : Prop :=
  Monotone φ ∧ φ (fun _ => ⊥) = ⊥ ∧ φ (fun _ => ⊤) = ⊤

section Coherence

variable {ι : Type*} [DecidableEq ι] {M : ℕ}
  (φ : (ι → Fin (M + 1)) → Fin (M + 1))

/-- The output lies between two attained component states, hence between the extrema. -/
def IsInternalMonotone : Prop :=
  IsMultistateMonotone φ ∧ ∀ x, (∃ i, x i ≤ φ x) ∧ (∃ i, φ x ≤ x i)

/-- For each component and threshold one context distinguishes every high/low pair. -/
def SeparatesLevels (test : Fin (M + 1) → Fin (M + 1) → Fin (M + 1) → Prop) : Prop :=
  ∀ i : ι, ∀ j : Fin (M + 1), 0 < j → ∃ x : ι → Fin (M + 1),
    ∀ k l, j ≤ k → l < j → test j (φ (Function.update x i k)) (φ (Function.update x i l))

/-- A change across the component threshold crosses the same system threshold. -/
def StronglyCoherent : Prop :=
  IsInternalMonotone φ ∧ SeparatesLevels φ (fun j high low => j ≤ high ∧ low < j)

/-- Crossing each component threshold can strictly improve the output. -/
def Coherent : Prop :=
  IsInternalMonotone φ ∧ SeparatesLevels φ (fun _ high low => low < high)

/-- Each component can affect performance when switched between its extremes. -/
def WeaklyCoherent : Prop :=
  IsInternalMonotone φ ∧ ∀ i : ι, ∃ x : ι → Fin (M + 1),
    φ (Function.update x i ⊥) < φ (Function.update x i ⊤)

/-- Threshold separation implies strict improvement in the same context. -/
theorem coherent_of_stronglyCoherent (h : StronglyCoherent φ) : Coherent φ := by
  refine ⟨h.1, fun i j hj => ?_⟩
  obtain ⟨x, hx⟩ := h.2 i j hj
  refine ⟨x, fun k l hk hl => ?_⟩
  obtain ⟨high, low⟩ := hx k l hk hl
  exact lt_of_lt_of_le low high

/-- A positive scale admits a threshold separating bottom from top. -/
theorem weaklyCoherent_of_coherent (hM : 0 < M) (h : Coherent φ) : WeaklyCoherent φ := by
  have ht : (0 : Fin (M + 1)) < ⊤ := by
    change 0 < M
    exact hM
  refine ⟨h.1, fun i => ?_⟩
  obtain ⟨x, hx⟩ := h.2 i ⊤ ht
  exact ⟨x, hx ⊤ ⊥ le_rfl ht⟩

end Coherence

/-- A successful configuration with no smaller successful configuration. -/
def IsMinimalPathVector {ι β : Type*} {S : ι → Type*}
    [∀ i, PartialOrder (S i)] [LinearOrder β]
    (φ : ((i : ι) → S i) → β) (level : β) (x : (i : ι) → S i) : Prop :=
  level ≤ φ x ∧ ∀ y, y < x → ¬level ≤ φ y

/-- An unsuccessful configuration with no larger unsuccessful configuration. -/
def IsMinimalCutVector {ι β : Type*} {S : ι → Type*}
    [∀ i, PartialOrder (S i)] [LinearOrder β]
    (φ : ((i : ι) → S i) → β) (level : β) (x : (i : ι) → S i) : Prop :=
  φ x < level ∧ ∀ y, x < y → level ≤ φ y

/-- Check that every successful finite configuration dominates a minimal path. -/
theorem exists_minimalPathVector_le {ι β : Type*} {S : ι → Type*}
    [Fintype ι] [∀ i, Fintype (S i)] [∀ i, PartialOrder (S i)] [LinearOrder β]
    (φ : ((i : ι) → S i) → β) (level : β) (x : (i : ι) → S i)
    (hx : level ≤ φ x) :
    ∃ y ≤ x, IsMinimalPathVector φ level y := by
  sorry

/-- Check that every unsuccessful finite configuration lies below a minimal cut. -/
theorem exists_minimalCutVector_ge {ι β : Type*} {S : ι → Type*}
    [Fintype ι] [∀ i, Fintype (S i)] [∀ i, PartialOrder (S i)] [LinearOrder β]
    (φ : ((i : ι) → S i) → β) (level : β) (x : (i : ι) → S i)
    (hx : φ x < level) :
    ∃ y, x ≤ y ∧ IsMinimalCutVector φ level y := by
  sorry

/-! ## Layer 3: static reliability diagrams and minimal cuts -/

variable {ι : Type*}

/-- A finite formula over basic failures with Boolean gates. -/
inductive FaultTree (ι : Type*) where
  | basic (label : ι)
  | univ
  | empty
  | inter (children : List (FaultTree ι))
  | union (children : List (FaultTree ι))
  | compl (child : FaultTree ι)

namespace FaultTree

/-- Interpret a tree as the event that its top gate fails. -/
def failureEvent {ι : Type*} (failureEvents : ι → Set Ω) : FaultTree ι → Set Ω
  | .basic label => failureEvents label
  | .univ => Set.univ
  | .empty => ∅
  | .inter children => (children.map (failureEvent failureEvents)).foldr (· ∩ ·) Set.univ
  | .union children => (children.map (failureEvent failureEvents)).foldr (· ∪ ·) ∅
  | .compl child => (child.failureEvent failureEvents)ᶜ

/-- Measurable basic failures give a measurable top event. -/
theorem measurable_failureEvent {ι : Type*} (tree : FaultTree ι)
    (failureEvents : ι → Set Ω)
    (measurable_failureEvents : ∀ label, MeasurableSet (failureEvents label)) :
    MeasurableSet (tree.failureEvent failureEvents) := by
  sorry

/-- Substitute a failure tree for each basic label. -/
def bind {ι κ : Type*} (replacement : ι → FaultTree κ) : FaultTree ι → FaultTree κ
  | .basic label => replacement label
  | .univ => .univ
  | .empty => .empty
  | .inter children => .inter (children.map (bind replacement))
  | .union children => .union (children.map (bind replacement))
  | .compl child => .compl (child.bind replacement)

/-- Relabel the basic failures. -/
def map {ι κ : Type*} (rename : ι → κ) (tree : FaultTree ι) : FaultTree κ :=
  tree.bind (.basic ∘ rename)

/-- Interpreting substitution agrees with substituting interpreted failure events. -/
theorem failureEvent_bind {ι κ : Type*} (tree : FaultTree ι)
    (replacement : ι → FaultTree κ) (failureEvents : κ → Set Ω) :
    (tree.bind replacement).failureEvent failureEvents =
      tree.failureEvent fun label => (replacement label).failureEvent failureEvents := by
  sorry

/-- Positive trees have no complement gates. -/
def IsPositive : FaultTree ι → Prop
  | .basic _ | .univ | .empty => True
  | .inter children | .union children => ∀ child ∈ children, child.IsPositive
  | .compl _ => False

/-- Sets of failed labels that trigger the top event. -/
def failureAssignments (tree : FaultTree ι) : Set (Set ι) :=
  tree.failureEvent fun label => {failed | label ∈ failed}

/-- Adding failures preserves failure of a positive tree. -/
theorem failureAssignments_mono (tree : FaultTree ι) (positive : tree.IsPositive) :
    Monotone fun failed : Set ι => failed ∈ tree.failureAssignments := by
  sorry

end FaultTree

/-- Static success diagrams with series, parallel and voting gates. -/
inductive ReliabilityBlockDiagram (ι : Type*) where
  | component (label : ι)
  | series (children : List (ReliabilityBlockDiagram ι))
  | parallel (children : List (ReliabilityBlockDiagram ι))
  | kOutOfN (k : ℕ) (components : Finset ι)

namespace ReliabilityBlockDiagram

/-- Interpret a diagram in terms of component working events. -/
def successEvent {ι : Type*} (working : ι → Set Ω) : ReliabilityBlockDiagram ι → Set Ω
  | .component label => working label
  | .series children => (children.map (successEvent working)).foldr (· ∩ ·) Set.univ
  | .parallel children => (children.map (successEvent working)).foldr (· ∪ ·) ∅
  | .kOutOfN k s => {ω | k ≤ (s.filter fun i => ω ∈ working i).card}

/-- Translate success into its dual failure tree. -/
def toFaultTree : ReliabilityBlockDiagram ι → FaultTree ι
  | .component label => .basic label
  | .series children => .union (children.map toFaultTree)
  | .parallel children => .inter (children.map toFaultTree)
  -- Failure means every k-subset contains a failed component, even at k = 0 or k > n.
  | .kOutOfN k s => .inter ((s.powersetCard k).toList.map fun g =>
      .union (g.toList.map FaultTree.basic))

/-- The translated failure event complements diagram success. -/
theorem toFaultTree_failureEvent (diagram : ReliabilityBlockDiagram ι)
    (failureEvents : ι → Set Ω) :
    diagram.toFaultTree.failureEvent failureEvents =
      (diagram.successEvent fun label => (failureEvents label)ᶜ)ᶜ := by
  sorry

/-- Measurable working events give measurable diagram success. -/
theorem measurable_successEvent (diagram : ReliabilityBlockDiagram ι)
    (working : ι → Set Ω) (measurable_working : ∀ label, MeasurableSet (working label)) :
    MeasurableSet (diagram.successEvent working) := by
  sorry

/-- Independent series reliability is the product of working probabilities. -/
theorem series_probability {ι : Type*} [DecidableEq ι]
    (components : Finset ι)
    (working : ι → Set Ω) (measurable_working : ∀ label, MeasurableSet (working label))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (independent : iIndepSet working μ) :
    μ.real ((ReliabilityBlockDiagram.series
      (components.toList.map ReliabilityBlockDiagram.component)).successEvent working) =
      ∏ label ∈ components, μ.real (working label) := by
  sorry

/-- Independent parallel reliability is one minus the product of failure probabilities. -/
theorem parallel_probability {ι : Type*} [DecidableEq ι]
    (components : Finset ι)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    μ.real ((parallel (components.toList.map component)).successEvent working) =
      1 - ∏ i ∈ components, (1 - μ.real (working i)) := by
  sorry

/-! ### Nested diagrams -/

/-- Distinct component labels used by a diagram. -/
def support {ι : Type*} [DecidableEq ι] : ReliabilityBlockDiagram ι → Finset ι
  | .component i => {i}
  | .series children | .parallel children =>
      (children.map support).foldr (· ∪ ·) ∅
  | .kOutOfN _ components => components

/-- Disjoint supports lift component independence to child success events. -/
theorem independent_successEvents {ι : Type*} [DecidableEq ι]
    (children : List (ReliabilityBlockDiagram ι))
    (disjoint : Pairwise fun i j => Disjoint (children.get i).support (children.get j).support)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    iIndepSet (fun i => (children.get i).successEvent working) μ := by
  sorry

/-- Independent children admit the series and parallel product rules. -/
theorem composition_probability (children : List (ReliabilityBlockDiagram ι))
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hind : iIndepSet (fun i => (children.get i).successEvent working) μ) :
    μ.real ((series children).successEvent working) =
      (∏ i, μ.real ((children.get i).successEvent working)) ∧
    μ.real ((parallel children).successEvent working) =
      1 - ∏ i, (1 - μ.real ((children.get i).successEvent working)) := by
  sorry

/-- Series of disjoint parallel groups multiply their group reliabilities. -/
theorem series_parallel_probability {ι : Type*} [DecidableEq ι]
    (groups : Finset (Finset ι))
    (disjoint : Set.PairwiseDisjoint (groups : Set (Finset ι)) id)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    μ.real ((series (groups.toList.map fun g =>
      parallel (g.toList.map component))).successEvent working) =
      ∏ g ∈ groups, (1 - ∏ i ∈ g, (1 - μ.real (working i))) := by
  sorry

/-- Parallel disjoint series groups fail exactly when all groups fail. -/
theorem parallel_series_probability {ι : Type*} [DecidableEq ι]
    (groups : Finset (Finset ι))
    (disjoint : Set.PairwiseDisjoint (groups : Set (Finset ι)) id)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    μ.real ((parallel (groups.toList.map fun g =>
      series (g.toList.map component))).successEvent working) =
      1 - ∏ g ∈ groups, (1 - ∏ i ∈ g, μ.real (working i)) := by
  sorry

/-! ### Voting among distinct components -/

/-- Voting succeeds if some subset of the required size works. -/
theorem kOutOfN_eq_expansion (k : ℕ) (s : Finset ι) (working : ι → Set Ω) :
    (kOutOfN k s).successEvent working =
      (parallel ((s.powersetCard k).toList.map fun g =>
        series (g.toList.map component))).successEvent working := by
  sorry

/-- Sum the independent configurations with enough working components. -/
theorem kOutOfN_probability {ι : Type*} [DecidableEq ι] (k : ℕ) (s : Finset ι)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ) :
    μ.real ((kOutOfN k s).successEvent working) =
      ∑ a ∈ s.powerset.filter (fun a => k ≤ a.card),
        (∏ i ∈ a, μ.real (working i)) * ∏ i ∈ s \ a, (1 - μ.real (working i)) := by
  sorry

/-- Equal working probabilities give the binomial tail. -/
theorem kOutOfN_probability_of_equal (k : ℕ) (s : Finset ι)
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hind : iIndepSet working μ)
    (p : ℝ) (hequal : ∀ i ∈ s, μ.real (working i) = p) :
    μ.real ((kOutOfN k s).successEvent working) =
      ∑ r ∈ Finset.Icc k s.card, (s.card.choose r : ℝ) * p ^ r * (1 - p) ^ (s.card - r) := by
  sorry

end ReliabilityBlockDiagram

/-- An initiating event with finite branch histories and consequence labels. -/
structure EventTree (Path Consequence : Type*) where
  initiatingEvent : Set Ω
  measurable_initiatingEvent : MeasurableSet initiatingEvent
  paths : Finset Path
  branches : Path → List (Set Ω)
  measurable_branches : ∀ path, ∀ branch ∈ branches path, MeasurableSet branch
  consequence : Path → Consequence

namespace EventTree

/-- The initiating event intersected with all branch events on the path. -/
def pathEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) : Set Ω :=
  tree.initiatingEvent ∩ (tree.branches path).foldr (· ∩ ·) Set.univ

/-- Union of the paths ending in the given consequence. -/
def consequenceEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (consequence : Consequence) : Set Ω :=
  ⋃ path ∈ tree.paths, ⋃ (_ : tree.consequence path = consequence), tree.pathEvent path

/-- The initiating event restricted by the first specified number of branches. -/
def prefixEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) (length : ℕ) : Set Ω :=
  tree.initiatingEvent ∩ ((tree.branches path).take length).foldr (· ∩ ·) Set.univ

/-- A path denotes a measurable event. -/
theorem measurable_pathEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) :
    MeasurableSet (tree.pathEvent path) := by
  sorry

/-- Every path prefix denotes a measurable event. -/
theorem measurable_prefixEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path) (length : ℕ) :
    MeasurableSet (tree.prefixEvent path length) := by
  sorry

/-- Check that each consequence denotes a measurable event. -/
theorem measurable_consequenceEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (consequence : Consequence) :
    MeasurableSet (tree.consequenceEvent consequence) := by
  sorry

/-- Longer histories restrict the prefix event. -/
theorem prefixEvent_antitone {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (path : Path)
    {short long : ℕ} (h : short ≤ long) :
    tree.prefixEvent path long ⊆ tree.prefixEvent path short := by
  sorry

/-- The listed paths cover the initiating event disjointly. -/
def PathsPartition {Path Consequence : Type*} [DecidableEq Path]
    (tree : EventTree (Ω := Ω) Path Consequence) : Prop :=
  Set.PairwiseDisjoint (↑tree.paths) tree.pathEvent ∧
    ⋃ path ∈ tree.paths, tree.pathEvent path = tree.initiatingEvent

/-- Partitioning paths sum to the initiating probability. -/
theorem probability_eq_sum_pathProbabilities {Path Consequence : Type*} [DecidableEq Path]
    (tree : EventTree (Ω := Ω) Path Consequence) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (partition : tree.PathsPartition) :
    μ.real tree.initiatingEvent = ∑ path ∈ tree.paths, μ.real (tree.pathEvent path) := by
  sorry

/-- Multiply the initiating probability by successive conditional branch probabilities. -/
theorem pathProbability_eq_conditionalProduct {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (path : Path) :
    μ.real (tree.pathEvent path) =
      μ.real tree.initiatingEvent *
        ∏ branchIndex : Fin (tree.branches path).length,
          (μ[|tree.prefixEvent path branchIndex]).real
            ((tree.branches path).get branchIndex) := by
  sorry

/-- Sum the probabilities of partitioning paths with the specified consequence. -/
theorem probability_consequenceEvent_eq_sum {Path Consequence : Type*}
    [DecidableEq Path] (tree : EventTree (Ω := Ω) Path Consequence)
    (μ : Measure Ω) [IsProbabilityMeasure μ] (partition : tree.PathsPartition)
    (consequence : Consequence) :
    μ.real (tree.consequenceEvent consequence) =
      ∑ path ∈ tree.paths with tree.consequence path = consequence,
        μ.real (tree.pathEvent path) := by
  sorry

/-- Two trees agree on the event for every consequence. -/
def ConsequenceEquivalent {Path₁ Path₂ Consequence : Type*}
    [DecidableEq Path₁] [DecidableEq Path₂]
    (left : EventTree (Ω := Ω) Path₁ Consequence)
    (right : EventTree (Ω := Ω) Path₂ Consequence) : Prop :=
  ∀ consequence,
    left.consequenceEvent consequence = right.consequenceEvent consequence

end EventTree

/-- A finite collection of basic failure labels. -/
abbrev Cut (ι : Type*) := Finset ι
/-- A finite family of candidate cuts. -/
abbrev CutFamily (ι : Type*) := Finset (Cut ι)
/-- A condition on the set of failed labels. -/
abbrev FailurePredicate (ι : Type*) := Set ι → Prop

/-- All labels of the cut have failed. -/
def Cut.satisfies (cut : Cut ι) (failed : Set ι) : Prop := (cut : Set ι) ⊆ failed

/-- At least one member of the family is contained in the failed assignment. -/
def CutFamily.realizes (cuts : CutFamily ι) (failed : Set ι) : Prop :=
  ∃ cut ∈ cuts, cut.satisfies failed

/-- Every assignment containing the cut fails. -/
def IsCutSet (fails : FailurePredicate ι) (cut : Cut ι) : Prop :=
  ∀ failed, cut.satisfies failed → fails failed

/-- No strict subset of the cut forces failure. -/
def IsMinimalCutSet (fails : FailurePredicate ι) (cut : Cut ι) : Prop :=
  IsCutSet fails cut ∧ ∀ smaller, smaller ⊂ cut → ¬ IsCutSet fails smaller

/-- Each returned cut forces failure. -/
def IsSoundCutFamily (fails : FailurePredicate ι) (cuts : CutFamily ι) : Prop :=
  ∀ cut ∈ cuts, IsCutSet fails cut

/-- Every failed assignment contains a returned cut. -/
def IsCompleteCutFamily (fails : FailurePredicate ι) (cuts : CutFamily ι) : Prop :=
  ∀ failed, fails failed → cuts.realizes failed

/-- The family represents failure exactly. -/
def IsCutSetFamily (fails : FailurePredicate ι) (cuts : CutFamily ι) : Prop :=
  ∀ failed, cuts.realizes failed ↔ fails failed

/-- An exact representation consisting of minimal cuts. -/
def IsMinimalCutSetFamily (fails : FailurePredicate ι) (cuts : CutFamily ι) : Prop :=
  IsCutSetFamily fails cuts ∧ ∀ cut ∈ cuts, IsMinimalCutSet fails cut

/-- Check that for monotone failure it suffices to test the cut itself. -/
theorem isCutSet_iff {fails : FailurePredicate ι} (monotone : Monotone fails)
    (cut : Cut ι) : IsCutSet fails cut ↔ fails (cut : Set ι) := by
  sorry

/-- Each failed assignment in a finite monotone system contains a minimal cut. -/
theorem exists_minimalCutSet_subset {ι : Type*} [Fintype ι] [DecidableEq ι]
    {fails : FailurePredicate ι} (monotone : Monotone fails)
    {failed : Set ι} (failure : fails failed) :
    ∃ cut, IsMinimalCutSet fails cut ∧ cut.satisfies failed := by
  sorry

/-- Check that distinct minimal cuts are incomparable under inclusion. -/
theorem minimalCutSetFamily_antichain
    {fails : FailurePredicate ι} {cuts : CutFamily ι}
    (minimal : IsMinimalCutSetFamily fails cuts) :
    ∀ left ∈ cuts, ∀ right ∈ cuts, left ≠ right → ¬ left ⊂ right := by
  sorry

/-- The failure condition induced by a tree on sets of failed labels. -/
def FaultTree.failurePredicate (tree : FaultTree ι) : FailurePredicate ι :=
  fun failed => failed ∈ tree.failureAssignments

/-- Check that a positive tree induces monotone failure. -/
theorem FaultTree.monotone_failurePredicate (tree : FaultTree ι) (positive : tree.IsPositive) :
    Monotone tree.failurePredicate := by
  sorry

/-- Simultaneous occurrence of all basic failures in a cut. -/
def cutEvent (failureEvents : ι → Set Ω) (cut : Cut ι) : Set Ω :=
  ⋂ label ∈ cut, failureEvents label

/-- Correct cuts represent the top event as a union. -/
theorem FaultTree.failureEvent_eq_union_cutEvents {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (cuts : CutFamily ι)
    (correct : IsCutSetFamily tree.failurePredicate cuts)
    (failureEvents : ι → Set Ω) :
    tree.failureEvent failureEvents =
      ⋃ cut ∈ cuts, cutEvent failureEvents cut := by
  sorry

/-- A sound cut implies the top event. -/
theorem cutEvent_subset_failureEvent {ι : Type*}
    (tree : FaultTree ι) (cut : Cut ι) (cutSet : IsCutSet tree.failurePredicate cut)
    (failureEvents : ι → Set Ω) :
    cutEvent failureEvents cut ⊆ tree.failureEvent failureEvents := by
  sorry

/-- The sum of cut probabilities bounds the probability of failure. -/
theorem probability_le_sum_cutEvents {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (cuts : CutFamily ι)
    (correct : IsCutSetFamily tree.failurePredicate cuts)
    (failureEvents : ι → Set Ω)
    (measurable_failureEvents : ∀ label, MeasurableSet (failureEvents label))
    (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ.real (tree.failureEvent failureEvents) ≤
      ∑ cut ∈ cuts, μ.real (cutEvent failureEvents cut) := by
  sorry

/-- Disjoint cut events make the probability bound exact. -/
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

/-- A time-indexed state measurable at each fixed time. -/
structure StateProcess (Time State : Type*) [MeasurableSpace State] where
  state : Time → Ω → State
  measurable_state : ∀ t, Measurable (state t)

/-- The component is in an acceptable state at the specified time. -/
def StateProcess.upEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (t : Time) : Set Ω :=
  X.state t ⁻¹' good

/-- The component stays acceptable throughout the time set. -/
def StateProcess.intervalUpEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (I : Set Time) : Set Ω :=
  {ω | ∀ t ∈ I, X.state t ω ∈ good}

/-- The component stays outside the acceptable set throughout the time set. -/
def StateProcess.intervalDownEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (I : Set Time) : Set Ω :=
  {ω | ∀ t ∈ I, X.state t ω ∉ good}

/-- Probability of uninterrupted acceptable performance. -/
def StateProcess.intervalAvailability {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω)
    (good : Set State) (I : Set Time)
    (_measurable : MeasurableSet (X.intervalUpEvent good I)) : ℝ :=
  μ.real (X.intervalUpEvent good I)

/-- Probability of uninterrupted unacceptable performance. -/
def StateProcess.intervalUnavailability {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω)
    (good : Set State) (I : Set Time)
    (_measurable : MeasurableSet (X.intervalDownEvent good I)) : ℝ :=
  μ.real (X.intervalDownEvent good I)

/-- Check that countably many measurable acceptance tests give a measurable event. -/
theorem StateProcess.measurable_intervalUpEvent_countable {Time State : Type*}
    [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State)
    (hg : MeasurableSet good) (I : Set Time) (hcountable : I.Countable) :
    MeasurableSet (X.intervalUpEvent good I) := by
  have heq : X.intervalUpEvent good I = ⋂ t ∈ I, X.state t ⁻¹' good := by
    ext ω
    simp [intervalUpEvent]
  rw [heq]
  exact MeasurableSet.biInter hcountable fun t _ =>
    hg.preimage (X.measurable_state t)

/-- Check that countably many measurable rejection tests give a measurable event. -/
theorem StateProcess.measurable_intervalDownEvent_countable {Time State : Type*}
    [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State)
    (hg : MeasurableSet good) (I : Set Time) (hcountable : I.Countable) :
    MeasurableSet (X.intervalDownEvent good I) := by
  have heq : X.intervalDownEvent good I = ⋂ t ∈ I, X.state t ⁻¹' goodᶜ := by
    ext ω
    simp [intervalDownEvent]
  rw [heq]
  exact MeasurableSet.biInter hcountable fun t _ =>
    hg.compl.preimage (X.measurable_state t)

/-- On nonempty time sets uninterrupted success and failure have total probability at most one. -/
theorem StateProcess.intervalAvailability_add_unavailability_le_one
    {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (good : Set State) {I : Set Time} (hI : I.Nonempty)
    (hup : MeasurableSet (X.intervalUpEvent good I))
    (hdown : MeasurableSet (X.intervalDownEvent good I)) :
    X.intervalAvailability μ good I hup + X.intervalUnavailability μ good I hdown ≤ 1 := by
  sorry

/-- At a single time the two probabilities sum to one. -/
theorem StateProcess.intervalAvailability_add_unavailability_singleton
    {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (good : Set State) (hg : MeasurableSet good) (t : Time) :
    X.intervalAvailability μ good {t}
        (X.measurable_intervalUpEvent_countable good hg {t} (Set.countable_singleton t)) +
      X.intervalUnavailability μ good {t}
        (X.measurable_intervalDownEvent_countable good hg {t} (Set.countable_singleton t)) = 1 := by
  sorry

/-- Apply the structure function pointwise to the component processes. -/
def SystemModel.process {Time ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : StateProcess (Ω := Ω) Time ((i : ι) → S i)) :
    StateProcess (Ω := Ω) Time β where
  state t := M.structureFunction ∘ X.state t
  measurable_state t := M.measurable_structureFunction.comp (X.measurable_state t)

/-- Component sample vectors are mutually independent on every finite time sample. -/
def IndependentProcessesOn {Time Component : Type*} {State : Component → Type*}
    [∀ component, MeasurableSpace (State component)]
    (processes : (component : Component) → StateProcess (Ω := Ω) Time (State component))
    (μ : Measure Ω) (times : Set Time) : Prop :=
  ∀ (sampleCount : ℕ) (sampleTimes : Fin sampleCount → Time),
    (∀ sampleIndex, sampleTimes sampleIndex ∈ times) →
      iIndepFun (fun component outcome sampleIndex =>
        (processes component).state (sampleTimes sampleIndex) outcome) μ

/-- Independence of processes implies independence of countable interval events. -/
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

/-! ### 4.2 Real intervals and right-continuous finite-state paths -/

/-- Check that a finite discrete structure preserves pathwise right continuity. -/
theorem structureFunction_rightContinuous {ι β : Type*} {S : ι → Type*}
    [Fintype ι] [∀ i, TopologicalSpace (S i)] [∀ i, DiscreteTopology (S i)]
    [TopologicalSpace β] (φ : ((i : ι) → S i) → β) (X : ℝ → (i : ι) → S i)
    (hX : ∀ i t, ContinuousWithinAt (fun s => X s i) (Set.Ici t) t) (t : ℝ) :
    ContinuousWithinAt (fun s => φ (X s)) (Set.Ici t) t := by
  sorry

/-- Right continuity reduces a closed interval test to rational times and the right endpoint. -/
theorem StateProcess.closedIntervalUpEvent_eq_rational {State : Type*}
    [MeasurableSpace State] [TopologicalSpace State] [DiscreteTopology State]
    (X : StateProcess (Ω := Ω) ℝ State) (good : Set State) (a b : ℝ) (hab : a ≤ b)
    (hrc : ∀ ω t, ContinuousWithinAt (fun s => X.state s ω) (Set.Ici t) t) :
    X.intervalUpEvent good (Set.Icc a b) = X.upEvent good b ∩
      ⋂ q : ℚ, ⋂ (_ : a ≤ (q : ℝ)), ⋂ (_ : (q : ℝ) < b), X.upEvent good q := by
  sorry

/-- The countable representation makes the closed interval event measurable. -/
theorem StateProcess.measurable_closedIntervalUpEvent {State : Type*}
    [MeasurableSpace State] [TopologicalSpace State] [DiscreteTopology State]
    (X : StateProcess (Ω := Ω) ℝ State) (good : Set State) (hg : MeasurableSet good)
    (a b : ℝ) (hab : a ≤ b)
    (hrc : ∀ ω t, ContinuousWithinAt (fun s => X.state s ω) (Set.Ici t) t) :
    MeasurableSet (X.intervalUpEvent good (Set.Icc a b)) := by
  sorry

/-! ### 4.3 Path and cut bounds on the full common scale -/

namespace IntervalBounds

variable {Time ι : Type*} {M : ℕ} [Fintype ι]
  (φ : (ι → Fin (M + 1)) → Fin (M + 1))
  (X : ι → StateProcess (Ω := Ω) Time (Fin (M + 1))) (μ : Measure Ω)

/-- Probability of staying at or above a natural threshold, including M + 1. -/
def up (I : Set Time) (i : ι) (r : ℕ) : ℝ :=
  μ.real ((X i).intervalUpEvent {s | r ≤ s.val} I)

/-- Probability of staying strictly below the threshold throughout the time set. -/
def down (I : Set Time) (i : ι) (r : ℕ) : ℝ :=
  μ.real ((X i).intervalDownEvent {s | r ≤ s.val} I)

/-- Best probability of sustaining one minimal path. -/
def pathBound (I : Set Time) (j : Fin (M + 1)) : ℝ :=
  ⨆ y : {y // IsMinimalPathVector φ j y}, ∏ i, up X μ I i (y.val i).val

/-- Best probability of remaining below the successors of one minimal cut. -/
def cutBound (I : Set Time) (j : Fin (M + 1)) : ℝ :=
  ⨆ z : {z // IsMinimalCutVector φ j z}, ∏ i, down X μ I i ((z.val i).val + 1)

/-- Product over cuts of the probabilities of beating a cut in some coordinate. -/
def aboveCuts (I : Set Time) (j : Fin (M + 1)) : ℝ :=
  ∏ z ∈ Finset.univ.filter (IsMinimalCutVector φ j),
    (1 - ∏ i, (1 - up X μ I i ((z i).val + 1)))

/-- Product over paths of the probabilities of falling short in some coordinate. -/
def belowPaths (I : Set Time) (j : Fin (M + 1)) : ℝ :=
  ∏ y ∈ Finset.univ.filter (IsMinimalPathVector φ j),
    (1 - ∏ i, (1 - down X μ I i (y i).val))

/-- Maximize both availability bounds over levels at least j. -/
def lower (I : Set Time) (j : Fin (M + 1)) : ℝ :=
  ⨆ k : {k // j ≤ k}, max (pathBound φ X μ I k.val) (aboveCuts φ X μ I k.val)

/-- Maximize both unavailability bounds over positive levels at most j. -/
def dual (I : Set Time) (j : Fin (M + 1)) : ℝ :=
  ⨆ k : {k // 0 < k ∧ k ≤ j}, max (cutBound φ X μ I k.val) (belowPaths φ X μ I k.val)

variable [IsProbabilityMeasure μ]

/-- Natvig's availability chain, including the sharpest singleton upper bound. -/
theorem availability_bounds (hφ : IsMultistateMonotone φ)
    (I : Set Time) (hI : I.Nonempty) (hc : I.Countable)
    (hind : IndependentProcessesOn X μ I) (j : Fin (M + 1)) (hj : 0 < j) :
    let prob := μ.real {ω | ∀ t ∈ I, j ≤ φ (fun i => (X i).state t ω)}
    let upper := ⨅ t : I, 1 - dual φ X μ {t.val} j
    lower φ X μ I j ≤ prob ∧ prob ≤ upper ∧ upper ≤ 1 - dual φ X μ I j := by
  sorry

/-- Natvig's unavailability chain, including the sharpest singleton upper bound. -/
theorem unavailability_bounds (hφ : IsMultistateMonotone φ)
    (I : Set Time) (hI : I.Nonempty) (hc : I.Countable)
    (hind : IndependentProcessesOn X μ I) (j : Fin (M + 1)) (hj : 0 < j) :
    let prob := μ.real {ω | ∀ t ∈ I, φ (fun i => (X i).state t ω) < j}
    let upper := ⨅ t : I, 1 - lower φ X μ {t.val} j
    dual φ X μ I j ≤ prob ∧ prob ≤ upper ∧ upper ≤ 1 - lower φ X μ I j := by
  sorry

end IntervalBounds

end TauCetiRoadmap.MultiStateReliabilityTheory
