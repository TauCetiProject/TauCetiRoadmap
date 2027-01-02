module

public import Mathlib
public import TauCeti.MeasureTheory.MeasurableSpace.List
public import TauCeti.Probability.Process.MarkovChain
public import TauCeti.Combinatorics.ElectricalNetwork.Infinite.Tree.Lyons
public import TauCeti.Combinatorics.SimpleGraph.LocalWeakConvergence.Observation
public import TauCeti.Probability.GaltonWatson.BranchingProperty
public import TauCeti.Probability.GaltonWatson.Extinction
public import TauCeti.Probability.Ergodic.PointwiseErgodic
public import TauCeti.Probability.Process.PathLaw.Basic
public import TauCeti.Probability.GaltonWatson.GenerationSize
public import TauCeti.Probability.GaltonWatson.SubtreeIndependence

/-!
# Simple random walk on Bienaymé–Galton–Watson trees

The README is the roadmap. These suggested interfaces are not an exhaustive checklist.
Every theorem with a sorry is a target. All data have bodies. The model and observations
are the pinned ones. Rooted and the address graph adapt LocalWeakConvergenceOfGraphs
§§1.2 and 4.1 to that API, using its pinned numbering throughout.
The proof of escape uses PercolationOnGaltonWatsonTrees §3.6. Its statement
and all the declarations below use only the pinned carriers and laws.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter TauCeti TauCeti.Probability
open TauCeti.LocalWeakConvergence
open scoped ENNReal Topology

namespace TauCetiRoadmap.RandomWalksOnGaltonWatsonTrees

/-- 1.1. Paths of addresses include the vertex at time zero. -/
abbrev Paths := ℕ → List ℕ

/-- 1.1. Image of the network walk under the inclusion of vertices into words. -/
def walkLaw (T : LocallyFiniteTree) : Measure Paths :=
  (markovChainLaw (Measure.dirac
    (⟨[], LocallyFiniteTree.isVertex_nil⟩ : {u : List ℕ // T.IsVertex u}))
    (T.biasedNetwork 1).walk).map (fun x n ↦ (x n).val)

/-- 1.1. A measurable family of path laws on a common space. -/
theorem measurable_walkLaw : Measurable walkLaw := by
  sorry

/-- 1.1. Keep the tree when sampling the walk. -/
def joint (μ : Measure LocallyFiniteTree) : Measure (LocallyFiniteTree × Paths) :=
  μ.bind fun T ↦ (walkLaw T).map (Prod.mk T)

/-- 1.1. The probability of a rectangle under the joint law. -/
theorem joint_rect (μ : Measure LocallyFiniteTree) [IsProbabilityMeasure μ]
    {A : Set LocallyFiniteTree} {B : Set Paths} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    joint μ (A ×ˢ B) = ∫⁻ T in A, walkLaw T B ∂μ := by
  sorry

/-- 1.1. Disintegrate a measurable almost sure assertion into quenched assertions. -/
theorem ae_joint_iff (μ : Measure LocallyFiniteTree) [IsProbabilityMeasure μ]
    {E : Set (LocallyFiniteTree × Paths)} (hE : MeasurableSet E) :
    (∀ᵐ z ∂joint μ, z ∈ E) ↔ ∀ᵐ T ∂μ, ∀ᵐ x ∂walkLaw T, (T, x) ∈ E := by
  sorry

/-- 1.2. The range of unmarked records from LocalWeakConvergenceOfGraphs §1.2. -/
abbrev Rooted := ↥(Set.range fun M : Model ↦ M.traceAt none)

/-- 1.2. Address graph from LocalWeakConvergenceOfGraphs §4.1. -/
def addressGraph (T : LocallyFiniteTree) : SimpleGraph (List ℕ) :=
  SimpleGraph.fromRel fun u v ↦ ∃ j, (1 ≤ j ∧ j ≤ T.val u) ∧ v = u ++ [j]

/-- 1.2. An address has at most one parent in addition to its children. -/
theorem finite_address_neighbors (T : LocallyFiniteTree) (u : List ℕ) :
    ((addressGraph T).neighborSet u).Finite := by
  refine (((Set.finite_Icc 1 (T.val u)).image (fun j ↦ u ++ [j])).insert u.dropLast).subset ?_
  intro v hv
  change (addressGraph T).Adj u v at hv
  rw [addressGraph, SimpleGraph.fromRel_adj] at hv
  rcases hv.2 with ⟨j, hj, hv⟩ | ⟨j, _, hu⟩
  · exact Or.inr ⟨j, hj, hv.symm⟩
  · exact Or.inl (by simp [hu])

/-- 1.2. Observe the same unlabelled tree rooted at u. -/
def view (T : LocallyFiniteTree) (u : List ℕ) : Rooted :=
  let M : Model := ⟨List ℕ, addressGraph T, u, finite_address_neighbors T⟩
  ⟨M.traceAt none, M, rfl⟩

/-- 1.2. Read the degree from any representative. -/
def degree (r : Rooted) : ℕ :=
  let M := r.property.choose
  (M.G.neighborSet M.root).ncard

/-- 1.2. The representative gives the correct degree, including at the root. -/
theorem degree_view (T : LocallyFiniteTree) {u : List ℕ} (h : T.IsVertex u) :
    degree (view T u) = T.val u + if u = [] then 0 else 1 := by
  sorry

/-- 1.2. Environment seen from the walker. -/
def seen (z : LocallyFiniteTree × Paths) : ℕ → Rooted :=
  fun i ↦ view z.1 (z.2 i)

/-- 1.2. Both the path of rooted classes and its degree test are measurable. -/
theorem measurable_observations : Measurable seen ∧ Measurable degree := by
  sorry

/-- 1.2. Law of the sequence of rooted classes. -/
def environment (μ : Measure LocallyFiniteTree) : Measure (ℕ → Rooted) :=
  (joint μ).map seen

/-- 1.2. An oriented edge with the first endpoint as root, the second marked. -/
def edgeView (T : LocallyFiniteTree) (u v : List ℕ) : ℕ → ℕ :=
  (⟨List ℕ, addressGraph T, u, finite_address_neighbors T⟩ : Model).traceAt (some v)

/-- 1.2. Marked observations are measurable in the tree and both addresses.
Use Borel extensions of the supplier's forgetful and reversal maps on edge records. -/
theorem edgeView_spec :
    Measurable (fun z : LocallyFiniteTree × List ℕ × List ℕ ↦ edgeView z.1 z.2.1 z.2.2) ∧
    ∃ (forgetMark : (ℕ → ℕ) → Rooted) (reverseMark : (ℕ → ℕ) → ℕ → ℕ),
      Measurable forgetMark ∧ Measurable reverseMark ∧
      ∀ (T : LocallyFiniteTree) (u v : List ℕ), (addressGraph T).Adj u v →
        forgetMark (edgeView T u v) = view T u ∧
        reverseMark (edgeView T u v) = edgeView T v u := by
  sorry

/-- 1.3. Attach U as the last child of T's root. -/
def joinTree (T U : LocallyFiniteTree) : LocallyFiniteTree :=
  TauCeti.prune fun
    | [] => T.rootDegree + 1
    | j :: u => if j = T.rootDegree + 1 then U.val u else T.val (j :: u)

/-- 1.3. Augmentation joins two independent ordinary trees. -/
def augmented (ν : Measure ℕ) : Measure LocallyFiniteTree :=
  (ν.bgwLaw.prod ν.bgwLaw).map (Function.uncurry joinTree)

/-- 1.3. The event that the tree is infinite. -/
def survival : Set LocallyFiniteTree := {T | ¬T.IsFinite}

variable (ν : Measure ℕ) [IsProbabilityMeasure ν]

/-- 1.3. The root has one extra child and all children have independent ordinary laws. -/
theorem root_children (k : ℕ) :
    ((augmented ν).restrict {T | T.rootDegree = k + 1}).map
      (fun T (i : Fin (k + 1)) ↦ T.child (i.val + 1)) =
      ν {k} • Measure.pi fun _ : Fin (k + 1) ↦ ν.bgwLaw := by
  sorry

/-- 1.3. Joint probability of survival and root degree. -/
theorem surviving_root (k : ℕ) :
    (augmented ν).real {T | T ∈ survival ∧ T.rootDegree = k + 1} =
      ν.real {k} * (1 - ν.extinctionProb ^ (k + 1)) := by
  sorry

/-- 1.4. The two sides of the first edge are independent BGW trees. -/
theorem first_edge :
    (joint (augmented ν)).map (fun z ↦ edgeView z.1 [] (z.2 1)) =
    (ν.bgwLaw.prod ν.bgwLaw).map
      (fun z ↦ edgeView (joinTree z.1 z.2) [] [z.1.rootDegree + 1]) := by
  sorry

/-- 1.4. The law of successive views agrees with its reversal. -/
theorem reversible_pair :
    (environment (augmented ν)).map (fun y ↦ (y 0, y 1)) =
    (environment (augmented ν)).map (fun y ↦ (y 1, y 0)) := by
  sorry

/-- 1.4. Stationarity before conditioning. -/
theorem stationary :
    MeasurePreserving (shift Rooted) (environment (augmented ν))
      (environment (augmented ν)) := by
  sorry

/-- 1.4. The shift also preserves the conditional law whenever survival has positive mass. -/
theorem stationary_surviving (hS : 0 < augmented ν survival) :
    MeasurePreserving (shift Rooted) (environment (cond (augmented ν) survival))
      (environment (cond (augmented ν) survival)) := by
  sorry

/-- 2.1. Walks leave every bounded level on either surviving tree. -/
theorem escape (hm : 1 < ν.offspringMean) :
    ∀ μ ∈ ({ν.bgwLaw, augmented ν} : Set (Measure LocallyFiniteTree)),
      ∀ᵐ T ∂μ.restrict survival, ∀ᵐ x ∂walkLaw T,
        Tendsto (fun n ↦ (x n).length) atTop atTop := by
  sorry

/-- 2.2. Avoid the new edge at the root forever. -/
def avoids (T : LocallyFiniteTree) : Set Paths :=
  {x | ∀ n : ℕ, x n ≠ [T.rootDegree + 1]}

/-- 2.2. Each root departure pays one factor. Infinitely many visits give zero weight. -/
def avoidWeight (T : LocallyFiniteTree) (x : Paths) : ℝ≥0∞ := by
  classical
  exact if {n : ℕ | x n = []}.Finite then
    ((T.rootDegree : ℝ≥0∞) / (T.rootDegree + 1 : ℝ≥0∞)) ^ {n : ℕ | x n = []}.ncard
    else 0

/-- 2.2. The formula includes an isolated root, where the resulting measure is zero. -/
theorem avoid_density (T U : LocallyFiniteTree) :
    (walkLaw (joinTree T U)).restrict (avoids T) = (walkLaw T).withDensity (avoidWeight T) := by
  sorry

/-- 2.2. Check that the added tree disappears from the restricted measure. -/
theorem avoid_independent (T U V : LocallyFiniteTree) :
    (walkLaw (joinTree T U)).restrict (avoids T) =
      (walkLaw (joinTree T V)).restrict (avoids T) := by
  rw [avoid_density, avoid_density]

/-- 2.2. On transient trees avoidance yields an equivalent finite measure on old paths. -/
theorem avoid_equivalent (T U : LocallyFiniteTree)
    (ht : (T.biasedNetwork 1).walk.IsTransient
      (⟨[], LocallyFiniteTree.isVertex_nil⟩ : {u : List ℕ // T.IsVertex u})) :
    let ρ := (walkLaw (joinTree T U)).restrict (avoids T)
    ρ ≪ walkLaw T ∧ walkLaw T ≪ ρ := by
  sorry

/-- 2.3. The first visit to generation d occurs at time n. -/
def reaches (d n : ℕ) (x : Paths) : Prop :=
  (x n).length = d ∧ ∀ i < n, (x i).length < d

/-- 2.3. Never cross back over the edge just entered. -/
def stays (n : ℕ) (x : Paths) : Prop :=
  ∀ i : ℕ, x (n + i) ≠ (x n).dropLast

/-- 2.3. Events determined by finitely many balls at finitely many times. -/
def localEvent (B : Set (ℕ → Rooted)) (l r : ℕ) : Prop :=
  ∀ y z : ℕ → Rooted, (∀ i ≤ l, (y i).val r = (z i).val r) → (y ∈ B ↔ z ∈ B)

/-- 2.3. Record the descendant tree and future path relative to the vertex at time n. -/
def below (n : ℕ) (z : LocallyFiniteTree × Paths) : LocallyFiniteTree × Paths :=
  ((z.2 n).foldl LocallyFiniteTree.child z.1,
    fun i ↦ (z.2 (n + i)).drop (z.2 n).length)

/-- 2.3. Ordinary tree with the path killed on taking an added parent edge.
This finite measure retains only paths which avoid the parent forever. -/
def killed (ν : Measure ℕ) : Measure (LocallyFiniteTree × Paths) :=
  ν.bgwLaw.bind fun T ↦
    ((walkLaw (joinTree T (TauCeti.prune fun _ ↦ 0))).restrict (avoids T)).map (Prod.mk T)

/-- 2.3. Probability of never taking a new parent edge, averaged over an ordinary tree. -/
def noReturn (ν : Measure ℕ) : ℝ≥0∞ :=
  killed ν Set.univ

/-- 2.3. Work before survival conditioning to preserve the fresh subtree law. -/
theorem fresh (hm : 1 < ν.offspringMean) :
    0 < noReturn ν ∧
    ∀ (l r d n : ℕ) (B : Set (ℕ → Rooted)), localEvent B l r → l + r < d →
      ((joint (augmented ν)).restrict
        {z | seen z ∈ B ∧ reaches d n z.2 ∧ stays n z.2}).map (below n) =
        joint (augmented ν) {z | seen z ∈ B ∧ reaches d n z.2} • killed ν := by
  sorry

/-- 2.4. Ergodicity of the one-sided sequence of rooted classes on survival. -/
theorem ergodic_surviving (hm : 1 < ν.offspringMean) :
    Ergodic (shift Rooted) (environment (cond (augmented ν) survival)) := by
  sorry

/-- 3.1. Limit of the distance divided by time. -/
def HasSpeed (v : ℝ) (x : Paths) : Prop :=
  Tendsto (fun n : ℕ ↦ ((x n).length : ℝ) / (n : ℝ)) atTop (𝓝 v)

/-- 3.1. The drift approximation on every transient tree. -/
theorem drift (T : LocallyFiniteTree)
    (ht : (T.biasedNetwork 1).walk.IsTransient
      (⟨[], LocallyFiniteTree.isVertex_nil⟩ : {u : List ℕ // T.IsVertex u})) :
    ∀ᵐ x ∂walkLaw T, Tendsto (fun n : ℕ ↦
      (((x n).length : ℝ) -
        ∑ i ∈ Finset.range n, (1 - 2 / (degree (view T (x i)) : ℝ))) / (n : ℝ))
      atTop (𝓝 0) := by
  sorry

/-- 3.2. Mean drift at the augmented root given survival. -/
def speed (ν : Measure ℕ) [IsProbabilityMeasure ν] : ℝ :=
  (∑' k : ℕ, ν.real {k} * (((k : ℝ) - 1) / ((k : ℝ) + 1)) *
    (1 - ν.extinctionProb ^ (k + 1))) / (1 - ν.extinctionProb ^ 2)

/-- 3.2. Frequency of visits to degree k + 1, including visits to leaves. -/
theorem frequencies (hm : 1 < ν.offspringMean) :
    ∀ᵐ T ∂(augmented ν).restrict survival, ∀ᵐ x ∂walkLaw T, ∀ k : ℕ,
      Tendsto (fun n : ℕ ↦
        (((Finset.range n).filter (fun i ↦ degree (view T (x i)) = k + 1)).card : ℝ) / (n : ℝ))
        atTop (𝓝 (ν.real {k} * (1 - ν.extinctionProb ^ (k + 1)) / (1 - ν.extinctionProb ^ 2))) := by
  sorry

/-- 3.2. Speed with the root augmented. -/
theorem speed_augmented (hm : 1 < ν.offspringMean) :
    ∀ᵐ T ∂(augmented ν).restrict survival, ∀ᵐ x ∂walkLaw T, HasSpeed (speed ν) x := by
  sorry

/-- 3.2. Strict positivity, even when leaves occur. -/
theorem speed_pos (hm : 1 < ν.offspringMean) : 0 < speed ν := by
  sorry

/-- 3.2. Check of the leafless formula from the least fixed point characterization. -/
theorem speed_leafless (h0 : ν {0} = 0) :
    speed ν = ∑' k : ℕ, ν.real {k} * (((k : ℝ) - 1) / ((k : ℝ) + 1)) := by
  have hf : pgf id ν 0 = 0 := by simp [pgf_zero, measureReal_def, h0]
  have hq : ν.extinctionProb = 0 := le_antisymm
    (Measure.isLeast_extinctionProb.2 ⟨le_rfl, zero_le_one, hf⟩) Measure.extinctionProb_nonneg
  simp [speed, hq]

/-- 3.3. Quenched speed on the ordinary surviving tree. -/
theorem speed_bgw (hm : 1 < ν.offspringMean) :
    ∀ᵐ T ∂ν.bgwLaw.restrict survival, ∀ᵐ x ∂walkLaw T, HasSpeed (speed ν) x := by
  sorry

end TauCetiRoadmap.RandomWalksOnGaltonWatsonTrees
