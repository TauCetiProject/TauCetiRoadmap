module

public import Mathlib
public import TauCeti.Probability.Reliability.CoherentSystem
public import TauCeti.Probability.Reliability.AliveSet

/-!
# Generalized reliability theory: target interfaces

The README is authoritative. These are suggested forms, not an exhaustive checklist;
`sorry` marks mathematical targets, not completed proofs.

The existing binary coherent-system formalization is supplied by
`TauCeti.Probability.Reliability.CoherentSystem` and
`TauCeti.Probability.Reliability.AliveSet`. This file contains only new
measure-theoretic and diagram-adapter interfaces; it deliberately does not
redeclare working sets, reliability polynomials, paths, cuts, or lifetimes.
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

/-! ## Layer 3: static diagram semantics -/

inductive FaultTree (ι : Type*)
  | basic (component : ι)
  | univ
  | empty
  | inter (children : List (FaultTree ι))
  | union (children : List (FaultTree ι))
  | compl (child : FaultTree ι)

namespace FaultTree

def event {Ω : Type*} {ι : Type*} (events : ι → Set Ω) : FaultTree ι → Set Ω
  | .basic i => events i
  | .univ => Set.univ
  | .empty => ∅
  | .inter trees => trees.foldr (fun tree result => tree.event events ∩ result) Set.univ
  | .union trees => trees.foldr (fun tree result => tree.event events ∪ result) ∅
  | .compl tree => (tree.event events)ᶜ

def Equivalent {Ω : Type*} {ι : Type*} (left right : FaultTree ι) : Prop :=
  ∀ (events : ι → Set Ω), left.event events = right.event events

theorem measurable_event {ι : Type*} (tree : FaultTree ι)
    (events : ι → Set Ω) (h : ∀ i, MeasurableSet (events i)) :
    MeasurableSet (tree.event events) := by
  sorry

def bind {ι κ : Type*} (f : ι → FaultTree κ) : FaultTree ι → FaultTree κ
  | .basic i => f i
  | .univ => .univ
  | .empty => .empty
  | .inter trees => .inter (trees.map (FaultTree.bind f))
  | .union trees => .union (trees.map (FaultTree.bind f))
  | .compl tree => .compl (tree.bind f)

def map {ι κ : Type*} (f : ι → κ) (tree : FaultTree ι) : FaultTree κ :=
  tree.bind (.basic ∘ f)

theorem bind_basic {ι : Type*} (tree : FaultTree ι) :
    tree.bind .basic = tree := by
  sorry

theorem bind_assoc {ι κ γ : Type*} (tree : FaultTree ι)
    (f : ι → FaultTree κ) (g : κ → FaultTree γ) :
    (tree.bind f).bind g = tree.bind (fun i => (f i).bind g) := by
  sorry

theorem map_id {ι : Type*} (tree : FaultTree ι) : tree.map id = tree := by
  sorry

theorem map_comp {ι κ γ : Type*} (tree : FaultTree ι) (f : ι → κ) (g : κ → γ) :
    (tree.map f).map g = tree.map (g ∘ f) := by
  sorry

theorem event_bind {Ω : Type*} {ι κ : Type*} (tree : FaultTree ι)
    (f : ι → FaultTree κ) (events : κ → Set Ω) :
    (tree.bind f).event events = tree.event (fun i => (f i).event events) := by
  sorry

theorem event_map {Ω : Type*} {ι κ : Type*} (tree : FaultTree ι)
    (f : ι → κ) (events : κ → Set Ω) :
    (tree.map f).event events = tree.event (events ∘ f) := by
  sorry

def series (components : List ι) : FaultTree ι := .inter (components.map .basic)

def parallel (components : List ι) : FaultTree ι := .union (components.map .basic)

def nand (trees : List (FaultTree ι)) : FaultTree ι := .compl (.inter trees)

def nor (trees : List (FaultTree ι)) : FaultTree ι := .compl (.union trees)

def xor (left right : FaultTree ι) : FaultTree ι :=
  .union [.inter [left, .compl right], .inter [.compl left, right]]

theorem event_series {Ω : Type*} (events : ι → Set Ω) (components : List ι) :
    (series components).event events =
      components.foldr (fun i result => events i ∩ result) Set.univ := by
  sorry

theorem event_parallel {Ω : Type*} (events : ι → Set Ω) (components : List ι) :
    (parallel components).event events =
      components.foldr (fun i result => events i ∪ result) ∅ := by
  sorry

theorem event_xor {Ω : Type*} (left right : FaultTree ι) (events : ι → Set Ω) :
    (xor left right).event events =
      (left.event events \ right.event events) ∪
        (right.event events \ left.event events) := by
  sorry

end FaultTree

/-! ## Voting and existing binary adapters -/

def votingEvent {ι : Type*} [Fintype ι] [DecidableEq ι]
    (events : ι → Set Ω) (lower upper : ℕ) : Set Ω :=
  {ω | lower ≤ (Finset.univ.filter fun i => ω ∈ events i).card ∧
    (Finset.univ.filter fun i => ω ∈ events i).card ≤ upper}

def kOutOfNEvent {ι : Type*} [Fintype ι] [DecidableEq ι]
    (events : ι → Set Ω) (k : ℕ) : Set Ω :=
  {ω | k ≤ (Finset.univ.filter fun i => ω ∈ events i).card}

theorem mem_votingEvent {Ω : Type*} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (events : ι → Set Ω) (lower upper : ℕ) (ω : Ω) :
    ω ∈ votingEvent events lower upper ↔
      lower ≤ (Finset.univ.filter fun i => ω ∈ events i).card ∧
      (Finset.univ.filter fun i => ω ∈ events i).card ≤ upper := Iff.rfl

theorem measurable_votingEvent {ι : Type*} [Fintype ι] [DecidableEq ι]
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i)) (lower upper : ℕ) :
    MeasurableSet (votingEvent events lower upper) := by
  sorry

theorem kOutOfNEvent_eq_votingEvent {Ω : Type*} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (events : ι → Set Ω) (k : ℕ) :
    kOutOfNEvent events k = votingEvent events k (Fintype.card ι) := by
  sorry

theorem measurable_kOutOfNEvent {ι : Type*} [Fintype ι] [DecidableEq ι]
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i)) (k : ℕ) :
    MeasurableSet (kOutOfNEvent events k) := by
  sorry

theorem votingEvent_eq_empty {Ω : Type*} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (events : ι → Set Ω) {lower upper : ℕ} (h : upper < lower) :
    votingEvent events lower upper = ∅ := by
  ext ω
  simp only [mem_votingEvent, Set.mem_empty_iff_false, iff_false]
  omega

theorem binary_alive_set_reliability
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ν : ι → Measure ℝ) [∀ i, IsProbabilityMeasure (ν i)]
    (W : Finset (Finset ι)) (t : ℝ) :
    (Measure.pi ν).real {x | TauCeti.Reliability.aliveSet t x ∈ W} =
      TauCeti.Reliability.reliability W (fun i => (ν i).real (Ioi t)) := by
  exact TauCeti.Reliability.measureReal_aliveSet_mem ν W t

/-! ## Fault-tree probability semantics -/

theorem FaultTree.probability_inter {ι : Type*} (trees : List (FaultTree ι))
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i))
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hInd : iIndepSet (fun j : Fin trees.length => (trees.get j).event events) μ) :
    μ.real ((FaultTree.inter trees).event events) =
      ∏ j : Fin trees.length, μ.real ((trees.get j).event events) := by
  sorry

theorem FaultTree.probability_union {ι : Type*} (trees : List (FaultTree ι))
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i))
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hInd : iIndepSet (fun j : Fin trees.length => (trees.get j).event events) μ) :
    μ.real ((FaultTree.union trees).event events) =
      1 - ∏ j : Fin trees.length, (1 - μ.real ((trees.get j).event events)) := by
  sorry

theorem FaultTree.probability_compl {ι : Type*} (tree : FaultTree ι)
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ.real ((FaultTree.compl tree).event events) = 1 - μ.real (tree.event events) := by
  sorry

theorem FaultTree.probability_nand {ι : Type*} (trees : List (FaultTree ι))
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i))
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hInd : iIndepSet (fun j : Fin trees.length => (trees.get j).event events) μ) :
    μ.real ((FaultTree.nand trees).event events) =
      1 - ∏ j : Fin trees.length, μ.real ((trees.get j).event events) := by
  sorry

theorem FaultTree.probability_nor {ι : Type*} (trees : List (FaultTree ι))
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i))
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hInd : iIndepSet (fun j : Fin trees.length => (trees.get j).event events) μ) :
    μ.real ((FaultTree.nor trees).event events) =
      ∏ j : Fin trees.length, (1 - μ.real ((trees.get j).event events)) := by
  sorry

theorem FaultTree.probability_xor {ι : Type*} (left right : FaultTree ι)
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i))
    (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ.real ((FaultTree.xor left right).event events) =
      μ.real (left.event events) + μ.real (right.event events) -
        2 * μ.real (left.event events ∩ right.event events) := by
  sorry

/-! ## Event trees -/

structure EventTree (Path Consequence : Type*) where
  initiatingEvent : Set Ω
  measurable_initiatingEvent : MeasurableSet initiatingEvent
  branches : Path → List (Set Ω)
  measurable_branches : ∀ p, ∀ e ∈ branches p, MeasurableSet e
  consequence : Path → Consequence

def EventTree.pathEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (p : Path) : Set Ω :=
  tree.initiatingEvent ∩ (tree.branches p).foldr (· ∩ ·) Set.univ

theorem EventTree.measurable_pathEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (p : Path) :
    MeasurableSet (tree.pathEvent p) := by
  sorry

theorem EventTree.pathEvent_subset {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (p : Path) :
    tree.pathEvent p ⊆ tree.initiatingEvent := Set.inter_subset_left

def EventTree.prefixEvent {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (p : Path) (n : ℕ) : Set Ω :=
  tree.initiatingEvent ∩ ((tree.branches p).take n).foldr (· ∩ ·) Set.univ

theorem EventTree.path_probability {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (p : Path) (hpos : ∀ n < (tree.branches p).length,
      0 < μ.real (tree.prefixEvent p n)) :
    μ.real (tree.pathEvent p) = μ.real tree.initiatingEvent *
      ∏ n : Fin (tree.branches p).length,
        (ProbabilityTheory.cond μ (tree.prefixEvent p n)).real ((tree.branches p).get n) := by
  sorry

def pathsForConsequence {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence)
    (paths : Finset Path) (label : Consequence) : Finset Path :=
  by classical exact paths.filter (fun p => tree.consequence p = label)

def pairwiseDisjoint {Path : Type*} (paths : Finset Path)
    (event : Path → Set Ω) : Prop :=
  ∀ ⦃p q⦄, p ∈ paths → q ∈ paths → p ≠ q → Disjoint (event p) (event q)

theorem consequence_probability_sum {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence)
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (paths : Finset Path) (label : Consequence)
    (disjoint : pairwiseDisjoint (pathsForConsequence tree paths label)
      tree.pathEvent) :
    μ.real (⋃ p ∈ pathsForConsequence tree paths label, tree.pathEvent p) =
      ∑ p ∈ pathsForConsequence tree paths label, μ.real (tree.pathEvent p) := by
  sorry

theorem EventTree.path_probability_sum {Path Consequence : Type*}
    (tree : EventTree (Ω := Ω) Path Consequence) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (paths : Finset Path) (hd : pairwiseDisjoint paths tree.pathEvent)
    (hcover : (⋃ p ∈ paths, tree.pathEvent p) = tree.initiatingEvent) :
    ∑ p ∈ paths, μ.real (tree.pathEvent p) = μ.real tree.initiatingEvent := by
  sorry

/-! ## Minimal cutsets on the unified fault-tree syntax -/

namespace FaultTree

def IsPositive : FaultTree ι → Prop
  | .basic _ => True
  | .univ => True
  | .empty => True
  | .inter trees => ∀ tree ∈ trees, tree.IsPositive
  | .union trees => ∀ tree ∈ trees, tree.IsPositive
  | .compl _ => False

def failureAssignments (tree : FaultTree ι) : Set (Set ι) :=
  tree.event fun i => {failed | i ∈ failed}

theorem mem_failureAssignments (tree : FaultTree ι) (failed : Set ι) :
    failed ∈ tree.failureAssignments ↔
      failed ∈ tree.event (fun i => {assignment | i ∈ assignment}) := Iff.rfl

theorem failureAssignments_mono (tree : FaultTree ι) (positive : tree.IsPositive) :
    Monotone fun failed => failed ∈ tree.failureAssignments := by
  sorry

end FaultTree

abbrev Cut (ι : Type*) := Finset ι
abbrev CutFamily (ι : Type*) := Finset (Cut ι)

def Cut.satisfies {ι : Type*} (failed : Set ι) (cut : Cut ι) : Prop :=
  ∀ i ∈ cut, i ∈ failed

def CutFamily.realizes {ι : Type*} (failed : Set ι) (cuts : CutFamily ι) : Prop :=
  ∃ cut ∈ cuts, cut.satisfies failed

def IsCutSet (tree : FaultTree ι) (cut : Cut ι) : Prop :=
  ∀ failed : Set ι, (cut : Set ι) ⊆ failed → failed ∈ tree.failureAssignments

def IsMinimalCutSet (tree : FaultTree ι) (cut : Cut ι) : Prop :=
  IsCutSet tree cut ∧ ∀ smaller, smaller ⊂ cut → ¬ IsCutSet tree smaller

def FaultTree.weight : FaultTree ι → ℕ
  | .basic _ => 1
  | .univ => 1
  | .empty => 1
  | .inter trees => 1 + (trees.map FaultTree.weight).sum
  | .union trees => 1 + (trees.map FaultTree.weight).sum
  | .compl tree => 1 + tree.weight

def pendingWeight (pending : List (FaultTree ι)) : ℕ :=
  (pending.map FaultTree.weight).sum

def mocusExpand {ι : Type*} [DecidableEq ι] :
    List (FaultTree ι) → Cut ι → CutFamily ι
  | [], accumulated => {accumulated}
  | .basic i :: rest, accumulated => mocusExpand rest (insert i accumulated)
  | .univ :: rest, accumulated => mocusExpand rest accumulated
  | .empty :: _, _ => ∅
  | .inter trees :: rest, accumulated => mocusExpand (trees ++ rest) accumulated
  | .union [] :: _, _ => ∅
  | .union (tree :: trees) :: rest, accumulated =>
      mocusExpand (tree :: rest) accumulated ∪
        mocusExpand (.union trees :: rest) accumulated
  | .compl _ :: _, _ => ∅
termination_by pending _ => pendingWeight pending

decreasing_by
  all_goals sorry

def rawCuts {ι : Type*} [DecidableEq ι] (tree : FaultTree ι) : CutFamily ι :=
  mocusExpand [tree] ∅

def minimizeCuts {ι : Type*} [DecidableEq ι] (cuts : CutFamily ι) : CutFamily ι :=
  cuts.filter fun cut => ∀ other ∈ cuts, ¬ other ⊂ cut

def FaultTree.mocus {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (_positive : tree.IsPositive) : CutFamily ι :=
  minimizeCuts (rawCuts tree)

theorem mocusExpand_correct {ι : Type*} [DecidableEq ι]
    (failed : Set ι) (pending : List (FaultTree ι)) (accumulated : Cut ι)
    (positive : ∀ tree ∈ pending, tree.IsPositive) :
    (mocusExpand pending accumulated).realizes failed ↔
      accumulated.satisfies failed ∧
        failed ∈ (FaultTree.inter pending).failureAssignments := by
  sorry

theorem rawCuts_correct {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive) (failed : Set ι) :
    (rawCuts tree).realizes failed ↔ failed ∈ tree.failureAssignments := by
  sorry

theorem minimizeCuts_correct {ι : Type*} [DecidableEq ι]
    (cuts : CutFamily ι) (failed : Set ι) :
    (minimizeCuts cuts).realizes failed ↔ cuts.realizes failed := by
  sorry

theorem minimizeCuts_idempotent {ι : Type*} [DecidableEq ι]
    (cuts : CutFamily ι) : minimizeCuts (minimizeCuts cuts) = minimizeCuts cuts := by
  sorry

theorem mem_mocus_iff {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive) (cut : Cut ι) :
    cut ∈ tree.mocus positive ↔ IsMinimalCutSet tree cut := by
  sorry

theorem failure_iff_exists_mem_mocus {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive) (failed : Set ι) :
    failed ∈ tree.failureAssignments ↔
      ∃ cut ∈ tree.mocus positive, (cut : Set ι) ⊆ failed := by
  sorry

theorem mocus_antichain {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive)
    {left right : Cut ι} (hl : left ∈ tree.mocus positive)
    (hr : right ∈ tree.mocus positive) (h : left ⊆ right) : left = right := by
  sorry

theorem mocus_erase_not_failure {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive)
    {cut : Cut ι} (hc : cut ∈ tree.mocus positive) {i : ι} (hi : i ∈ cut) :
    ↑(cut.erase i) ∉ tree.failureAssignments := by
  sorry

theorem mocus_congr {ι : Type*} [DecidableEq ι]
    (left right : FaultTree ι) (hleft : left.IsPositive) (hright : right.IsPositive)
    (h : left.failureAssignments = right.failureAssignments) :
    left.mocus hleft = right.mocus hright := by
  sorry

theorem FaultTree.isPositive_inter_perm {ι : Type*}
    {trees reordered : List (FaultTree ι)} (h : trees.Perm reordered) :
    (FaultTree.inter trees).IsPositive ↔ (FaultTree.inter reordered).IsPositive := by
  sorry

theorem FaultTree.isPositive_union_perm {ι : Type*}
    {trees reordered : List (FaultTree ι)} (h : trees.Perm reordered) :
    (FaultTree.union trees).IsPositive ↔ (FaultTree.union reordered).IsPositive := by
  sorry

theorem mocus_inter_perm {ι : Type*} [DecidableEq ι]
    {trees reordered : List (FaultTree ι)} (h : trees.Perm reordered)
    (positive : (FaultTree.inter trees).IsPositive) :
    (FaultTree.inter trees).mocus positive =
      (FaultTree.inter reordered).mocus ((FaultTree.isPositive_inter_perm h).mp positive) := by
  sorry

theorem mocus_union_perm {ι : Type*} [DecidableEq ι]
    {trees reordered : List (FaultTree ι)} (h : trees.Perm reordered)
    (positive : (FaultTree.union trees).IsPositive) :
    (FaultTree.union trees).mocus positive =
      (FaultTree.union reordered).mocus ((FaultTree.isPositive_union_perm h).mp positive) := by
  sorry

theorem mocus_absorption {ι : Type*} [DecidableEq ι]
    (left right : FaultTree ι) (hl : left.IsPositive) (hr : right.IsPositive) :
    (FaultTree.union [left, FaultTree.inter [left, right]]).mocus (by simp [FaultTree.IsPositive, hl, hr]) =
      left.mocus hl := by
  sorry

/-! ## Top-event quantification -/

def cutEvent {ι : Type*} (events : ι → Set Ω) (cut : Cut ι) : Set Ω :=
  ⋂ i ∈ cut, events i

theorem measurable_cutEvent {ι : Type*} (events : ι → Set Ω)
    (hE : ∀ i, MeasurableSet (events i)) (cut : Cut ι) :
    MeasurableSet (cutEvent events cut) := by
  sorry

theorem FaultTree.event_eq_union_mocus {Ω : Type*} {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive) (events : ι → Set Ω) :
    tree.event events = ⋃ cut ∈ tree.mocus positive, cutEvent events cut := by
  sorry

theorem cutEvent_probability_le {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive)
    (events : ι → Set Ω) (μ : Measure Ω) [IsProbabilityMeasure μ]
    {cut : Cut ι} (hc : cut ∈ tree.mocus positive) :
    μ.real (cutEvent events cut) ≤ μ.real (tree.event events) := by
  sorry

theorem probability_le_sum_mocus {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive)
    (events : ι → Set Ω) (μ : Measure Ω) [IsProbabilityMeasure μ] :
    μ.real (tree.event events) ≤
      ∑ cut ∈ tree.mocus positive, μ.real (cutEvent events cut) := by
  sorry

theorem cutEvent_probability_eq_prod {ι : Type*} (events : ι → Set Ω)
    (hE : ∀ i, MeasurableSet (events i)) (cut : Cut ι)
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hInd : iIndepSet (fun i : cut => events i) μ) :
    μ.real (cutEvent events cut) = ∏ i ∈ cut, μ.real (events i) := by
  sorry

theorem cutEvent_union {Ω : Type*} {ι : Type*} [DecidableEq ι]
    (events : ι → Set Ω) (left right : Cut ι) :
    cutEvent events (left ∪ right) = cutEvent events left ∩ cutEvent events right := by
  ext ω
  simp [cutEvent, or_imp, forall_and]

theorem probability_eq_sum_mocus_of_disjoint {ι : Type*} [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive)
    (events : ι → Set Ω) (hE : ∀ i, MeasurableSet (events i))
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hd : Set.PairwiseDisjoint (↑(tree.mocus positive)) (cutEvent events)) :
    μ.real (tree.event events) =
      ∑ cut ∈ tree.mocus positive, μ.real (cutEvent events cut) := by
  sorry

def FaultTree.success (tree : FaultTree ι) (working : Set ι) : Prop :=
  workingᶜ ∉ tree.failureAssignments

theorem FaultTree.success_mono (tree : FaultTree ι) (positive : tree.IsPositive) :
    Monotone tree.success := by
  sorry

def FaultTree.successfulWorkingSets [Fintype ι] [DecidableEq ι]
    (tree : FaultTree ι) : Finset (Finset ι) :=
  Finset.univ.filter fun working => tree.success working

theorem FaultTree.success_probability_eq_reliability
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (tree : FaultTree ι) (positive : tree.IsPositive)
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (working : ι → Set Ω) (hmeas : ∀ i, MeasurableSet (working i))
    (hInd : iIndepSet working μ) :
    μ.real {ω | tree.success (Finset.univ.filter fun i => ω ∈ working i)} =
      TauCeti.Reliability.reliability tree.successfulWorkingSets
        (fun i => μ.real (working i)) := by
  sorry

example :
    let tree : FaultTree ℕ :=
      .inter [.union [.basic 0, .basic 1], .union [.basic 0, .basic 2]]
    ∃ positive : tree.IsPositive, tree.mocus positive = {{0}, {1, 2}} := by
  sorry

example :
    let tree : FaultTree ℕ := .inter [.basic 0, .basic 0]
    ∃ positive : tree.IsPositive, tree.mocus positive = {{0}} := by
  sorry

example :
    ∃ positive : (FaultTree.univ : FaultTree ℕ).IsPositive,
      (FaultTree.univ : FaultTree ℕ).mocus positive = {∅} := by
  sorry

example :
    ∃ positive : (FaultTree.empty : FaultTree ℕ).IsPositive,
      (FaultTree.empty : FaultTree ℕ).mocus positive = ∅ := by
  sorry

example (tree : FaultTree ℕ) : ¬ (FaultTree.compl tree).IsPositive := by
  sorry


/-! ## Layer 4: lifetimes -/

def aliveAt (t : ℝ) (lifetime : Ω → ℝ) : Set Ω := {ω | t < lifetime ω}

def survivalProbability (μ : Measure Ω) (lifetime : Ω → ℝ) (t : ℝ) : ℝ :=
  μ.real (aliveAt t lifetime)

def failureDistribution (μ : Measure Ω) (lifetime : Ω → ℝ)
    (_measurable_lifetime : Measurable lifetime) : Measure ℝ :=
  Measure.map lifetime μ

def reliabilityFunction (ν : Measure ℝ) (t : ℝ) : ℝ := ν.real (Ioi t)

def failureFunction (ν : Measure ℝ) (t : ℝ) : ℝ := ν.real (Iic t)

theorem reliabilityFunction_eq_one_sub_cdf (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (t : ℝ) : reliabilityFunction ν t = 1 - cdf ν t := by
  sorry

/-- Extended lifetimes include components that never fail. -/
def lifetimeEvent (T : Ω → ℝ≥0∞) (t : ℝ≥0) : Set Ω := {ω | (t : ℝ≥0∞) < T ω}

theorem measurable_lifetimeEvent (T : Ω → ℝ≥0∞) (hT : Measurable T) (t : ℝ≥0) :
    MeasurableSet (lifetimeEvent T t) := hT measurableSet_Ioi

def meanTimeToFailure (μ : Measure Ω) (T : Ω → ℝ≥0∞) : ℝ≥0∞ := ∫⁻ ω, T ω ∂μ

theorem meanTimeToFailure_eq_tail (μ : Measure Ω) [IsProbabilityMeasure μ]
    (T : Ω → ℝ≥0∞) (hT : Measurable T) :
    meanTimeToFailure μ T =
      ∫⁻ t in Set.Ioi (0 : ℝ), μ {ω | ENNReal.ofReal t < T ω} := by
  sorry

def fitRate (failuresPerHour : ℝ) : ℝ := 10 ^ 9 * failuresPerHour

theorem fitRate_conversion (failuresPerHour : ℝ) :
    fitRate failuresPerHour = 10 ^ 9 * failuresPerHour := by
  rfl

theorem fitRate_div (rate : ℝ) : fitRate rate / 10 ^ 9 = rate := by
  simp [fitRate]

/-! ## Layer 5: state processes and mission reliability -/

structure StateProcess (Time State : Type*) [MeasurableSpace State] where
  state : Time → Ω → State
  measurable_state : ∀ t, Measurable (state t)

def StateProcess.upEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (t : Time) : Set Ω :=
  X.state t ⁻¹' good

theorem StateProcess.measurable_upEvent {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (hg : MeasurableSet good)
    (t : Time) : MeasurableSet (X.upEvent good t) := hg.preimage (X.measurable_state t)

def StateProcess.missionEvent {Time State : Type*} [Preorder Time]
    [MeasurableSpace State] (X : StateProcess (Ω := Ω) Time State)
    (good : Set State) (a b : Time) : Set Ω :=
  {ω | ∀ t ∈ Set.Icc a b, X.state t ω ∈ good}

def StateProcess.pointAvailability {Time State : Type*} [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (good : Set State) (_hg : MeasurableSet good) (t : Time) : ℝ :=
  μ.real (X.upEvent good t)

def StateProcess.missionReliability {Time State : Type*} [Preorder Time]
    [MeasurableSpace State] (X : StateProcess (Ω := Ω) Time State)
    (μ : Measure Ω) [IsProbabilityMeasure μ] (good : Set State) (a b : Time)
    (_hm : MeasurableSet (X.missionEvent good a b)) : ℝ :=
  μ.real (X.missionEvent good a b)

theorem StateProcess.measurable_missionEvent_countable {Time State : Type*}
    [Preorder Time] [Countable Time] [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (hg : MeasurableSet good)
    (a b : Time) : MeasurableSet (X.missionEvent good a b) := by
  sorry

/-- Rational observations plus the endpoint suffice for discrete-state right-continuous paths. -/
theorem StateProcess.missionEvent_eq_rational {State : Type*}
    [Fintype State] [MeasurableSpace State] [TopologicalSpace State] [DiscreteTopology State]
    (X : StateProcess (Ω := Ω) ℝ State)
    (hr : ∀ ω t, ContinuousWithinAt (fun s => X.state s ω) (Set.Ici t) t)
    (good : Set State) (a b : ℝ) (hab : a ≤ b) :
    X.missionEvent good a b = X.upEvent good b ∩
      {ω | ∀ q : ℚ, a ≤ (q : ℝ) → (q : ℝ) < b → X.state q ω ∈ good} := by
  sorry

theorem StateProcess.measurable_missionEvent {State : Type*}
    [Fintype State] [MeasurableSpace State] [TopologicalSpace State] [DiscreteTopology State]
    (X : StateProcess (Ω := Ω) ℝ State)
    (hr : ∀ ω t, ContinuousWithinAt (fun s => X.state s ω) (Set.Ici t) t)
    (good : Set State) (hg : MeasurableSet good) (a b : ℝ) (hab : a ≤ b) :
    MeasurableSet (X.missionEvent good a b) := by
  sorry

theorem StateProcess.missionEvent_subset_upEvent {Time State : Type*}
    [Preorder Time] [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State)
    (a b : Time) (hab : a ≤ b) : X.missionEvent good a b ⊆ X.upEvent good b := by
  exact fun _ h => h b ⟨hab, le_rfl⟩

theorem StateProcess.missionEvent_antitone_interval {Time State : Type*}
    [Preorder Time] [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (good : Set State) (a b c d : Time)
    (h : Set.Icc a b ⊆ Set.Icc c d) :
    X.missionEvent good c d ⊆ X.missionEvent good a b := by
  exact fun _ hω t ht => hω t (h ht)

theorem StateProcess.missionEvent_mono_good {Time State : Type*}
    [Preorder Time] [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) {good better : Set State} (h : good ⊆ better)
    (a b : Time) : X.missionEvent good a b ⊆ X.missionEvent better a b := by
  exact fun _ hω t ht => h (hω t ht)

theorem StateProcess.missionReliability_le_pointAvailability {Time State : Type*}
    [Preorder Time] [MeasurableSpace State]
    (X : StateProcess (Ω := Ω) Time State) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (good : Set State) (hg : MeasurableSet good) (a b : Time) (hab : a ≤ b)
    (hm : MeasurableSet (X.missionEvent good a b)) :
    X.missionReliability μ good a b hm ≤ X.pointAvailability μ good hg b := by
  exact reliability_mono μ (X.missionEvent_subset_upEvent good a b hab)

def SystemModel.process {Time ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : StateProcess (Ω := Ω) Time ((i : ι) → S i)) :
    StateProcess (Ω := Ω) Time β where
  state t ω := M.structureFunction (X.state t ω)
  measurable_state t := M.measurable_structureFunction.comp (X.measurable_state t)

theorem series_missionEvent {Ω : Type*} {Time ι : Type*} [Preorder Time]
    (up : ι → Time → Set Ω) (a b : Time) :
    {ω | ∀ t ∈ Set.Icc a b, ∀ i, ω ∈ up i t} =
      ⋂ i, {ω | ∀ t ∈ Set.Icc a b, ω ∈ up i t} := by
  ext ω
  simp only [Set.mem_ofPred_eq, Set.mem_iInter]
  exact ⟨fun h i t ht => h t ht i, fun h t ht i => h i t ht⟩

theorem parallel_missionEvent_subset {Ω : Type*} {Time ι : Type*} [Preorder Time]
    (up : ι → Time → Set Ω) (a b : Time) :
    (⋃ i, {ω | ∀ t ∈ Set.Icc a b, ω ∈ up i t}) ⊆
      {ω | ∀ t ∈ Set.Icc a b, ∃ i, ω ∈ up i t} := by
  intro ω h t ht
  obtain ⟨i, hi⟩ := Set.mem_iUnion.mp h
  exact ⟨i, hi t ht⟩

/-! ## Layer 6: interoperability and regression examples -/

def StateProcess.constant {Time State : Type*} [MeasurableSpace State]
    (Y : Ω → State) (hY : Measurable Y) : StateProcess (Ω := Ω) Time State where
  state _ := Y
  measurable_state _ := hY

def nonrepairableProcess (T : Ω → ℝ≥0∞) (hT : Measurable T) :
    StateProcess (Ω := Ω) ℝ≥0 Bool where
  state t ω := decide ((t : ℝ≥0∞) < T ω)
  measurable_state := by sorry

theorem nonrepairable_upEvent (T : Ω → ℝ≥0∞) (hT : Measurable T) (t : ℝ≥0) :
    (nonrepairableProcess T hT).upEvent {true} t = lifetimeEvent T t := by
  ext ω
  simp [StateProcess.upEvent, nonrepairableProcess, lifetimeEvent]

theorem structureFunction_rightContinuous {ι β : Type*} {S : ι → Type*}
    [Fintype ι] [∀ i, TopologicalSpace (S i)] [∀ i, DiscreteTopology (S i)]
    [TopologicalSpace β] (φ : ((i : ι) → S i) → β) (X : ℝ → (i : ι) → S i)
    (hX : ∀ i t, ContinuousWithinAt (fun s => X s i) (Set.Ici t) t) (t : ℝ) :
    ContinuousWithinAt (fun s => φ (X s)) (Set.Ici t) t := by
  sorry

theorem SystemModel.process_upEvent {Time ι β : Type*} {S : ι → Type*}
    [∀ i, MeasurableSpace (S i)] [MeasurableSpace β]
    (M : SystemModel ι S β) (X : StateProcess (Ω := Ω) Time ((i : ι) → S i)) (t : Time) :
    (M.process X).upEvent M.goodState t = M.success (X.state t) := rfl

theorem nonrepairable_missionEvent (T : Ω → ℝ≥0∞) (a b : ℝ≥0) (hab : a ≤ b) :
    {ω | ∀ t ∈ Set.Icc a b, (t : ℝ≥0∞) < T ω} = lifetimeEvent T b := by
  sorry

theorem constant_missionEvent {Ω : Type*} {Time State : Type*} [Preorder Time]
    (Y : Ω → State) (good : Set State) (a b : Time) (hab : a ≤ b) :
    {ω | ∀ t ∈ Set.Icc a b, Y ω ∈ good} = Y ⁻¹' good := by
  ext ω
  exact ⟨fun h => h b ⟨hab, le_rfl⟩, fun h _ _ => h⟩

def seriesAvailability {ι : Type*} [Fintype ι]
    (μ : Measure Ω) (up : ι → Set Ω) : ℝ := μ.real (⋂ i, up i)

def parallelAvailability {ι : Type*} [Fintype ι]
    (μ : Measure Ω) (up : ι → Set Ω) : ℝ := μ.real (⋃ i, up i)

theorem series_availability_of_independent {ι : Type*} [Fintype ι]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (up : ι → Set Ω)
    (measurable_up : ∀ i, MeasurableSet (up i))
    (independent : iIndepSet up μ) :
    seriesAvailability μ up = ∏ i, μ.real (up i) := by
  exact intersection_probability_of_independent μ up measurable_up independent

theorem parallel_availability_of_independent {ι : Type*} [Fintype ι]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (up : ι → Set Ω)
    (hmeas : ∀ i, MeasurableSet (up i)) (hInd : iIndepSet up μ) :
    parallelAvailability μ up = 1 - ∏ i, (1 - μ.real (up i)) := by
  sorry

example (ω : Ω) : ω ∈ lifetimeEvent (fun _ => ⊤) 0 := by
  simp [lifetimeEvent]

example (a : ℝ≥0) (ω : Ω) : ω ∉ lifetimeEvent (fun _ => (a : ℝ≥0∞)) a := by
  simp [lifetimeEvent]

/-- A repaired system is up at time 2, but failed during the mission [0,2]. -/
example : (if (2 : ℕ) = 1 then (0 : Fin 3) else 2) ≥ 1 ∧
    ¬ (∀ t ∈ Set.Icc (0 : ℕ) 2, (if t = 1 then (0 : Fin 3) else 2) ≥ 1) := by
  norm_num

/-- Heterogeneous capacities: one binary and one three-level component. -/
example : Fintype.card (Fin 2 × Fin 3) = 6 := by
  decide

example : (∀ t ∈ Set.Icc (0 : ℕ) 1, ∃ i : Fin 2, t = i.val) ∧
    ¬ (∃ i : Fin 2, ∀ t ∈ Set.Icc (0 : ℕ) 1, t = i.val) := by
  constructor
  · intro t ht
    obtain ⟨_, ht⟩ := ht
    exact ⟨⟨t, by omega⟩, rfl⟩
  · rintro ⟨i, hi⟩
    have h0 := hi 0 (by simp)
    have h1 := hi 1 (by simp)
    omega

end TauCetiRoadmap.GeneralizedReliabilityTheory
