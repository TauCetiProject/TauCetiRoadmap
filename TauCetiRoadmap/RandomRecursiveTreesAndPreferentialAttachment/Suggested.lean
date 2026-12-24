import Mathlib
import TauCeti.Probability.Distributions.Poisson.Basic
import TauCeti.Probability.Renewal.Exponential.Basic
import TauCeti.Probability.Distributions.Exponential.Basic
import TauCeti.Probability.Distributions.NegativeBinomial.Basic
import TauCeti.Probability.Distributions.NegativeBinomial.Transforms
import TauCeti.Probability.Distributions.YuleSimon.Basic
import TauCeti.Probability.IndependentSeries.TwoSeries
import TauCeti.Probability.CentralLimitTheorem.Lindeberg
import TauCetiRoadmap.ExchangeablePartitions.Suggested
import TauCetiRoadmap.BranchingRandomWalks.Suggested

/-!
# Random recursive trees and preferential attachment

**This file is not the roadmap.** The specification is in `README.md`. These are suggested
interfaces for the main targets. The admitted theorems are requests for proofs.
The two roadmap imports give the actual proposed carriers for restaurant partitions,
ranked masses and the branching random walk of birth times. In particular there is no
change of order on the children when we pass to the latter.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal Classical
open TauCetiRoadmap.ExchangeablePartitions TauCetiRoadmap.BranchingRandomWalks

namespace TauCetiRoadmap.RandomRecursiveTreesAndPreferentialAttachment

/-! ## 1. Histories, trees and laws -/

/-- Entry n names the parent of n+1. The root has label 0. -/
abbrev History := (n : ℕ) → Fin (n + 1)

/-- Extend the parent map by fixing the root. -/
def parent (h : History) : ℕ → ℕ
  | 0 => 0
  | i + 1 => (h i).val

/-- Count the positive vertices on the ancestral line, including the starting vertex. -/
def depth (h : History) (i : ℕ) : ℕ :=
  ((Finset.range i).filter fun j => (parent h)^[j] i ≠ 0).card

/-- Graph at time n, with n edges. -/
def tree (h : History) (n : ℕ) : SimpleGraph (Fin (n + 1)) :=
  SimpleGraph.fromRel fun i j => i.val = parent h j.val

/-- Children by time n, including zero for an unborn vertex. -/
def children (h : History) (n i : ℕ) : ℕ :=
  ((Finset.range n).filter fun k => (h k).val = i).card

/-- §1.1. Increasing paths realize the graph distances. -/
theorem tree_spec (h : History) (n : ℕ) :
    (tree h n).IsTree ∧ ∀ i : Fin (n + 1),
      (tree h n).dist 0 i = depth h i.val ∧
      (tree h n).degree i = children h n i.val + if i = 0 then 0 else 1 := by
  sorry

/-- A cylinder of n successive attachments. -/
def stem (n : ℕ) (h : History) : Set History := {g | ∀ k < n, g k = h k}

/-- Per-vertex weight when n ≥ 1. -/
def weightAt (α θ : ℝ) (h : History) (n i : ℕ) : ℝ :=
  (if i = 0 then θ else 1 - α) + α * (children h n i : ℝ)

/-- The first edge is deterministic, including at θ = 0. -/
def chance (α θ : ℝ) (h : History) (n : ℕ) (i : Fin (n + 1)) : ℝ :=
  if n = 0 then 1 else weightAt α θ h n i.val / ((n : ℝ) + θ)

/-- Cylinder recursion using the parent chosen in h at step n. -/
def FollowsGrowth (μ : Measure History) (α θ : ℝ) : Prop :=
  ∀ (n : ℕ) (h : History),
    μ.real (stem (n + 1) h) = μ.real (stem n h) * chance α θ h n (h n)

variable {α θ : ℝ} {μ : Measure History}

/-- §1.2. The parent probabilities specify the entire path law. -/
theorem growth_existsUnique (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) :
    ∃! μ : Measure History, IsProbabilityMeasure μ ∧ FollowsGrowth μ α θ := by
  sorry

/-- §1.2. Parameter translation to ordinary degree with offset δ, from a single edge. -/
theorem affine_degree {δ : ℝ} (hd : -1 < δ) (n : ℕ) (hn : 0 < n)
    (h : History) (i : Fin (n+1)) :
    chance (1 / (2 + δ)) (δ / (2 + δ)) h n i =
      (((tree h n).degree i : ℝ) + δ) / (2 * (n : ℝ) + ((n : ℝ) + 1) * δ) := by
  sorry

/-- §1.2. At the uniform parameters all histories of length n have equal mass. -/
theorem uniform_stem [IsProbabilityMeasure μ] (hg : FollowsGrowth μ 0 1)
    (n : ℕ) (h : History) :
    μ.real (stem n h) = 1 / (n.factorial : ℝ) := by
  sorry

/-! ## 2. Root partitions and permutations -/

/-- Stop the ancestral line just before the root. -/
def stopParent (h : History) (i : ℕ) : ℕ :=
  if parent h i = 0 then i else parent h i

/-- Label i of the partition corresponds to tree vertex i+1. -/
def branch (h : History) (i : ℕ) : ℕ := (stopParent h)^[i+1] (i + 1)

/-- Branches after deleting vertex zero, observed for all times. -/
@[instance_reducible] def branches (h : History) : Part := Setoid.ker (branch h)

/-- §2.1. Deleting the root recovers exactly the classes of the restricted partition. -/
theorem branch_components (h : History) (n : ℕ) (i j : Fin n) :
    (restrictPart n (branches h)).r i j ↔
      ((tree h n).comap Fin.succ).Reachable i j := by
  sorry

/-- §2.1. Exact weight of every existing root branch. -/
theorem branch_weight (h : History) (n : ℕ) (B : Finset (Fin n))
    (hB : B ∈ (blocks (restrictPart n (branches h))).parts) (α θ : ℝ) :
    (∑ i ∈ B, weightAt α θ h n (i.val + 1)) = (B.card : ℝ) - α := by
  sorry

/-- §2.1. Project the whole process to the two-parameter restaurant law. -/
theorem branches_law [IsProbabilityMeasure μ]
    (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) (hg : FollowsGrowth μ α θ) :
    Measurable branches ∧ FollowsSeating (μ.map branches) α θ := by
  sorry

/-- Extend a permutation by a fixed last label, then insert after the chosen parent.
Tree parent zero selects the new label itself, leaving it a singleton. -/
def insertChild {n : ℕ} (p : Fin (n + 1)) (σ : Equiv.Perm (Fin n)) :
    Equiv.Perm (Fin (n + 1)) :=
  let j := Fin.cases (motive := fun _ => Fin (n + 1)) (Fin.last n) Fin.castSucc p
  finSuccEquivLast.permCongr.symm (Equiv.optionCongr σ) * Equiv.swap j (Fin.last n)

/-- Coupled permutations with fixed points retained. -/
def cycleProcess (h : History) : (n : ℕ) → Equiv.Perm (Fin n)
  | 0 => 1
  | n + 1 => insertChild (h n) (cycleProcess h n)

/-- §2.2. Every permutation codes one finite history. -/
theorem cycles_spec (n : ℕ) :
    Function.Surjective (fun h => cycleProcess h n) ∧
    (∀ g h : History, cycleProcess g n = cycleProcess h n ↔ g ∈ stem n h) ∧
    ∀ h : History, Equiv.Perm.SameCycle.setoid (cycleProcess h n) =
      restrictPart n (branches h) := by
  sorry

/-- §2.2. The new label insertion realizes a uniform permutation at each time. -/
theorem cycles_uniform [IsProbabilityMeasure μ] (hg : FollowsGrowth μ 0 1)
    {n : ℕ} (σ : Equiv.Perm (Fin n)) :
    μ.real {h | cycleProcess h n = σ} = 1 / (n.factorial : ℝ) := by
  sorry

/-- Frequency at finite time in order of least labels, with zero padding. -/
def shares (h : History) (n j : ℕ) : ℝ :=
  if e : ∃ i : ℕ, i < n ∧ (∀ l < i, ¬ (branches h).r l i) ∧
      (sizes (restrictPart i (branches h))).card = j then
    proportion (branches h) (Nat.find e) n
  else 0

/-- §2.3. Almost sure convergence in sum of absolute differences and both limiting laws. -/
theorem branch_limits [IsProbabilityMeasure μ]
    (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) (hg : FollowsGrowth μ α θ) :
    μ.map (fun h => discovery (branches h)) = gem α θ ∧
    μ.map (fun h => ranked (branches h)) = poissonDirichlet α θ ∧
    ∀ᵐ h ∂μ, HasFrequencies (branches h) ∧ dust (ranked (branches h)) = 0 ∧
      Tendsto (fun n : ℕ => ∑' i : ℕ, |shares h n i - discovery (branches h) i|) atTop (𝓝 0) ∧
      Tendsto (fun n : ℕ => ∑' i : ℕ,
        |(empirical (branches h) n).val i - (ranked (branches h)).val i|) atTop (𝓝 0) := by
  sorry

/-! ## 3. Continuous clocks -/

/-- §3.1. Joint winner, time and residual clocks for a finite exponential race.
The winning coordinate in the residual vector is set to zero. -/
theorem race {ι : Type} [Fintype ι] (r : ι → ℝ) (hr : ∀ i, 0 < r i) (i : ι) :
    ((Measure.pi fun j => expMeasure (r j)).restrict
      {x | ∀ j, j ≠ i → x i < x j}).map (fun x => (x i, fun j => x j - x i)) =
    ENNReal.ofReal (r i / ∑ j, r j) •
      (expMeasure (∑ j, r j)).prod
        (Measure.pi fun j => if j = i then Measure.dirac (0 : ℝ) else expMeasure (r j)) := by
  sorry

/-- Successive waiting times for an individual with current rate b and increment α. -/
def gapLaw (b α : ℝ) : Measure (ℕ → ℝ) :=
  Measure.infinitePi fun i : ℕ => expMeasure (b + α * (i : ℝ))

/-- Epoch of the k-th event, with epoch zero at birth. -/
def epoch (x : ℕ → ℝ) (k : ℕ) : ℝ := ∑ i ∈ Finset.range k, x i

/-- The nonnegative holding times used by the renewal API. -/
def gaps (i : ℕ) (x : ℕ → ℝ) : ℝ≥0 := (x i).toNNReal

/-- §3.2. One-time birth counts. -/
theorem events_law {b : ℝ} (hb : 0 < b) (ha : 0 < α) (t : ℝ≥0) :
    (gapLaw b α).map (TauCeti.Probability.renewalCountNat gaps t) =
      TauCeti.Probability.negativeBinomialMeasure (b / α) (Real.exp (-α * t)) := by
  sorry

/-- §3.2. Logarithmic centering and its inverse, with an atomless random shift. -/
theorem epoch_limit {b : ℝ} (hb : 0 < b) (ha : 0 < α) :
    ∃ C : (ℕ → ℝ) → ℝ, Measurable C ∧
      (∀ y : ℝ, gapLaw b α {x | C x = y} = 0) ∧
      ∀ᵐ x ∂gapLaw b α,
        Tendsto (fun n : ℕ => epoch x n - Real.log n / α) atTop (𝓝 (C x)) ∧
        Tendsto (fun t : ℝ≥0 => Real.exp (-α * t) *
          (TauCeti.Probability.renewalCountNat gaps t x : ℝ)) atTop
            (𝓝 (Real.exp (-α * C x))) := by
  sorry

/-- §3.2. Uniform tail bound for late families, for every positive exponent. -/
theorem events_tail {b q : ℝ} (hb : 0 < b) (ha : 0 < α) (hq : 0 < q) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : ℝ, 1 ≤ z →
      (gapLaw b α).real {x | ∃ k : ℕ, z ≤ (k : ℝ) * Real.exp (-α * epoch x k)} ≤
        C / z ^ q := by
  sorry

/-- Family of a nonroot individual, all slots occupied. -/
def times (x : ℕ → ℝ) : Family := fun k => some (epoch x (k + 1))

/-- All potential individuals have independent clocks. -/
abbrev Clocks := Address → ℕ → ℝ

/-- At the root the seed edge has already occurred. -/
def clocksLaw (α θ : ℝ) : Measure Clocks :=
  Measure.infinitePi fun u : Address => gapLaw (if u = [] then θ + α else 1 - α) α

/-- Position in this field is absolute birth time. The seed occupies slot zero at time zero. -/
def birthField (x : Clocks) : Environment :=
  fun u => if u = [] then (fun k => some (epoch (x []) k)) else times (x u)

/-- Earlier present addresses. The root precedes its child at time zero. -/
def before (x : Clocks) (u : Address) : Set Address :=
  {v | Present (birthField x) v ∧
    (position (birthField x) v < position (birthField x) u ∨ (v = [] ∧ u = [1]))}

/-- The root has rank 0, the seed child rank 1. -/
def birthRank (x : Clocks) (u : Address) : ℕ := (before x u).ncard

/-- Select only unique ranks so each fibre is a countable Boolean test. -/
def addressAt (x : Clocks) (n : ℕ) : Address :=
  if h : ∃! u, Present (birthField x) u ∧ birthRank x u = n
    then h.exists.choose else []

/-- Birth time of label n. -/
def born (x : Clocks) (n : ℕ) : ℝ := position (birthField x) (addressAt x n)

/-- Clamp only for ill-ordered clock configurations. -/
def genealogy (x : Clocks) : History := fun n =>
  let i := birthRank x (addressAt x (n + 1)).dropLast
  if h : i < n + 1 then ⟨i, h⟩ else 0

/-- Waiting times after the seed edge. -/
def holds (x : Clocks) (k : ℕ) : ℝ := born x (k + 2) - born x (k + 1)

/-- §3.3. Nonexplosion and the order isomorphism with successive labels. -/
theorem chronology (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) :
    ∀ᵐ x ∂clocksLaw α θ,
      (∀ t : ℝ, {u | Present (birthField x) u ∧ position (birthField x) u ≤ t}.Finite) ∧
      Set.BijOn (birthRank x) {u | Present (birthField x) u} Set.univ ∧
      StrictMono (fun n : ℕ => born x (n+1)) ∧
      ∀ n : ℕ, addressAt x (genealogy x n).val = (addressAt x (n+1)).dropLast ∧
        depth (genealogy x) n = (addressAt x n).length := by
  sorry

/-- §3.4. The whole genealogy is independent of the entire holding-time sequence. -/
theorem embedding [IsProbabilityMeasure μ]
    (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) (hg : FollowsGrowth μ α θ) :
    Measurable genealogy ∧ Measurable holds ∧
    (clocksLaw α θ).map (fun x => (genealogy x, holds x)) = μ.prod (gapLaw (1 + θ) 1) ∧
    ∀ᵐ x ∂clocksLaw α θ, ∃ l : ℝ,
      Tendsto (fun n : ℕ => born x n - Real.log n) atTop (𝓝 l) := by
  sorry

/-- §3.5. Whole personal clocks in birth order have independent laws. -/
theorem personal_clocks (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) :
    Measurable (fun (x : Clocks) (i : ℕ) => x (addressAt x i)) ∧
    (clocksLaw α θ).map (fun x (i : ℕ) => x (addressAt x i)) =
      Measure.infinitePi (fun i : ℕ => gapLaw (if i = 0 then θ + α else 1 - α) α) ∧
    ∀ᵐ x ∂clocksLaw α θ, ∀ n i : ℕ, 1 ≤ n → i ≤ n →
      children (genealogy x) n i =
        (if i = 0 then 1 else 0) +
        TauCeti.Probability.renewalCountNat gaps (born x n - born x i).toNNReal
          (x (addressAt x i)) := by
  sorry

/-- Prefix the post-seed clocks with the first split of a rate-one Yule tree. -/
def fromSingleton (y : ℝ × Clocks) : ℕ → ℝ
  | 0 => y.1
  | n+1 => holds y.2 n

/-- §3.5. Yule process started with one individual. The genealogy and all times separate. -/
theorem yule [IsProbabilityMeasure μ] (hg : FollowsGrowth μ 0 1) :
    ((expMeasure 1).prod (clocksLaw 0 1)).map (fun y => (genealogy y.2, fromSingleton y)) =
      μ.prod (gapLaw 1 1) ∧
    (∀ t : ℝ≥0, ∀ k : ℕ, (gapLaw 1 1).real
      {x | TauCeti.Probability.renewalCountNat gaps t x = k} =
        Real.exp (-(t : ℝ)) * (1 - Real.exp (-(t : ℝ))) ^ k) ∧
    ∃ W : (ℕ → ℝ) → ℝ, HasLaw W (expMeasure 1) (gapLaw 1 1) ∧
      ∀ᵐ x ∂gapLaw 1 1, Tendsto (fun t : ℝ≥0 => Real.exp (-(t : ℝ)) *
        ((TauCeti.Probability.renewalCountNat gaps t x : ℝ) + 1)) atTop (𝓝 (W x)) := by
  sorry

/-! ## 4. Degrees -/

/-- Limiting weight of out-degree k. -/
def frequency (α : ℝ) : ℕ → ℝ
  | 0 => 1 / (2 - α)
  | k + 1 => frequency α k * (1 - α + α * (k : ℝ)) / (2 + α * (k : ℝ))

/-- Uniform vertex among all n+1 vertices, including the root. -/
def observed (h : History) (n k : ℕ) : ℝ :=
  ((Finset.range (n+1)).filter (fun i => children h n i = k)).card / ((n : ℝ) + 1)

/-- §4.1. The recurrence defines a probability, including the uniform and degree rules. -/
theorem frequency_spec (ha : 0 ≤ α) (ha' : α < 1) :
    HasSum (frequency α) 1 ∧ (∀ k : ℕ, 0 < frequency α k) ∧
    (∀ k : ℕ, frequency 0 k = (1 / 2 : ℝ) ^ (k+1)) ∧
    ∀ k : ℕ, frequency (1/2) k =
      (TauCeti.Probability.yuleSimonMeasure 2).real {k+1} := by
  sorry

/-- §4.1. Empirical out-degrees converge almost surely in total variation. -/
theorem empirical_degrees [IsProbabilityMeasure μ]
    (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) (hg : FollowsGrowth μ α θ) :
    ∀ᵐ h ∂μ, Tendsto (fun n : ℕ =>
      ∑' k : ℕ, |observed h n k - frequency α k|) atTop (𝓝 0) := by
  sorry

/-- Largest out-degree. -/
def maxOutDegree (h : History) (n : ℕ) : ℕ :=
  (Finset.range (n+1)).sup (children h n)

/-- §4.2. Positive reinforcement. The entire vector converges uniformly to a null sequence. -/
theorem reinforced_degrees [IsProbabilityMeasure μ]
    (ha : 0 < α) (ha' : α < 1) (ht : -α < θ) (hg : FollowsGrowth μ α θ) :
    ∃ D : History → ℕ → ℝ, Measurable D ∧ ∀ᵐ h ∂μ,
      (∀ i, 0 < D h i) ∧ Function.Injective (D h) ∧ Tendsto (D h) atTop (𝓝 0) ∧
      (∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ i : ℕ,
        |(children h n i : ℝ) / (n : ℝ) ^ α - D h i| < ε) ∧
      ∃ j : ℕ, IsGreatest (Set.range (D h)) (D h j) ∧
        (∀ᶠ n : ℕ in atTop, j ≤ n ∧ ∀ i : ℕ, i ≠ j → children h n i < children h n j) ∧
        Tendsto (fun n : ℕ => (maxOutDegree h n : ℝ) / (n : ℝ) ^ α) atTop (𝓝 (D h j)) := by
  sorry

/-- §4.3. Constant weights, including a root competing with the largest of the other vertices. -/
theorem constant_degrees [IsProbabilityMeasure μ]
    (ht : 0 < θ) (hg : FollowsGrowth μ 0 θ) :
    ∀ᵐ h ∂μ,
      (∀ i : ℕ, Tendsto (fun n : ℕ => (children h n i : ℝ) / Real.log n)
        atTop (𝓝 (if i = 0 then θ else 1))) ∧
      Tendsto (fun n : ℕ => (maxOutDegree h n : ℝ) / Real.log n)
        atTop (𝓝 (max θ (1 / Real.log 2))) := by
  sorry

/-! ## 5. Typical and maximal depths -/

/-- §5.1. The depth of the latest vertex has a Poisson-binomial shift. -/
theorem depth_pgf [IsProbabilityMeasure μ]
    (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) (hg : FollowsGrowth μ α θ)
    (n : ℕ) (z : ℝ) :
    (∫ h, z ^ depth h (n+1) ∂μ) =
      z * ∏ j ∈ Finset.range n, (1 + (1 - α) * (z - 1) / ((j : ℝ) + 1 + θ)) := by
  sorry

/-- Centering and scaling use the size parameter n for both sampling conventions. -/
def standardized (α : ℝ) (n i : ℕ) (h : History) : ℝ :=
  ((depth h i : ℝ) - (1 - α) * Real.log n) / Real.sqrt ((1 - α) * Real.log n)

/-- §5.1. Central limit theorems for the latest and a uniformly chosen vertex.
The averaged distribution function in the second conjunct is that of the uniform sample.
Its pointwise convergence is equivalent to convergence in distribution since the Gaussian
limit has a continuous distribution function. -/
theorem depth_clt [IsProbabilityMeasure μ]
    (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) (hg : FollowsGrowth μ α θ) :
    TendstoInDistribution (fun n : ℕ => standardized α n n) atTop (id : ℝ → ℝ)
      (fun _ => μ) (gaussianReal 0 1) ∧
    ∀ y : ℝ, Tendsto (fun n : ℕ =>
      (∑ i ∈ Finset.range (n+1), μ.real {h | standardized α n i h ≤ y}) / ((n : ℝ) + 1))
      atTop (𝓝 ((gaussianReal 0 1).real (Set.Iic y))) := by
  sorry

/-- The branching law of one unexceptional vertex. -/
def familyLaw (b α : ℝ) : Measure Family := (gapLaw b α).map times

/-- §5.2. The Laplace transform accounts for all children. -/
theorem birth_transform {b : ℝ} (hb : 0 < b) (ha : 0 ≤ α) :
    IsProbabilityMeasure (familyLaw b α) ∧
    ∀ s : ℝ, m (familyLaw b α) s = if α < s then ENNReal.ofReal (b / (s - α)) else ∞ := by
  sorry

/-- §5.2. The reciprocal speed is the unique root above the typical scale. -/
theorem speed_equation (ha : 0 ≤ α) (ha' : α < 1) :
    (∃! c : ℝ, 1 - α < c ∧ c * Real.log (c / (1 - α)) = c + α) ∧
    ∀ c : ℝ, 1 - α < c → c * Real.log (c / (1 - α)) = c + α →
      IsLUB (speedSet (familyLaw (1 - α) α)) (1 / c) := by
  sorry

/-- Maximum number of edges from the root at time n. -/
def height (h : History) (n : ℕ) : ℕ :=
  (Finset.range (n+1)).sup (depth h)

/-- §5.3. The root may have a different weight. -/
theorem height_limit [IsProbabilityMeasure μ]
    (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) (hg : FollowsGrowth μ α θ)
    {c : ℝ} (hc : 1 - α < c) (he : c * Real.log (c / (1 - α)) = c + α) :
    ∀ᵐ h ∂μ, Tendsto (fun n : ℕ => (height h n : ℝ) / Real.log n) atTop (𝓝 c) := by
  sorry

end TauCetiRoadmap.RandomRecursiveTreesAndPreferentialAttachment
