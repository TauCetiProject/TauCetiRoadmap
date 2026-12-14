module

public import Mathlib
public import TauCeti.Combinatorics.Tree.Plane.Address
public import TauCeti.Combinatorics.Tree.LocallyFinite
public import TauCeti.Probability.GaltonWatson.Kernel
public import TauCeti.Probability.Distributions.Stable.PDF
public import TauCeti.Analysis.Bochner.CharFun.Inversion
public import TauCeti.Probability.InfinitelyDivisible.Basic
public import TauCeti.MeasureTheory.Measure.TotalVariation.Countable
public import TauCeti.MeasureTheory.Measure.TotalVariation.Map

/-!
# Condensation in random trees

**This file is not the roadmap.** The definitive specification is in `README.md`. These
suggested signatures illustrate the headline results. They are not an exhaustive checklist.
Theorems with `sorry` are targets.

We use the implemented plane tree with labels in `Unit` and the implemented offspring mean.
The copies of weights and conditioning from BienaymeGaltonWatsonTrees §§4.1–4.3 adapt its
unlabelled carrier to that type. InfinitelyDivisibleLawsAndTriangularArrays §6.1 supplies the
two variation predicates below. Both comparisons use revision 343aa21f3952453092ec830da42a1435df96e46a.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open MeasureTheory.Measure (offspringMean)
open scoped ENNReal NNReal BoundedContinuousFunction

namespace TauCetiRoadmap.CondensationInRandomTrees

/-- Supplier specialization to unlabelled finite plane trees. -/
abbrev Tree := TauCeti.PlaneTree Unit

/-- The discrete measurable structure of the finite-tree supplier. -/
local instance treeMeasurableSpace : MeasurableSpace Tree := ⊤

/-- Child counts in preorder, using the implemented address operations. -/
def degrees (t : Tree) : List ℕ := t.vertices.map t.degreeAt

/-- Product of the weights at all vertices. -/
def treeWeight (w : ℕ → ℝ≥0∞) (t : Tree) : ℝ≥0∞ := ((degrees t).map w).prod

/-- BGW §4.1, the sum of weights at size n. -/
def partitionFunction (w : ℕ → ℝ≥0∞) (n : ℕ) : ℝ≥0∞ :=
  ∑' t : {t : Tree // t.size = n}, treeWeight w t.1

/-- BGW §4.1, a probability law when the partition function is positive and finite. -/
def simplyGeneratedLaw (w : ℕ → ℝ≥0∞) (n : ℕ) : Measure Tree :=
  (partitionFunction w n)⁻¹ •
    Measure.sum fun t : {t : Tree // t.size = n} ↦ treeWeight w t.1 • Measure.dirac t.1

/-- BGW §4.2, conditioning on exactly n vertices. -/
def sizeConditionedLaw (μ : Measure ℕ) (n : ℕ) : Measure Tree :=
  simplyGeneratedLaw (fun k ↦ μ {k}) n

/-- BGW §4.3, the tilted offspring law. -/
def tiltedLaw (w : ℕ → ℝ≥0∞) (s : ℝ≥0∞) : Measure ℕ :=
  Measure.sum fun k ↦ (w k * s ^ k / ∑' j, w j * s ^ j) • Measure.dirac k

/-- Regular variation at infinity, as in InfinitelyDivisibleLawsAndTriangularArrays §6.1. -/
def IsRegularlyVarying (ρ : ℝ) (U : ℝ → ℝ) : Prop :=
  (∀ᶠ t in atTop, 0 < U t) ∧ ∀ x > 0, Tendsto (fun t ↦ U (t * x) / U t) atTop (𝓝 (x ^ ρ))

/-- The index-zero specialization. -/
abbrev IsSlowlyVarying (L : ℝ → ℝ) : Prop := IsRegularlyVarying 0 L

/-- Regular variation of the individual masses, with a measurable slow factor. -/
def MassRV (μ : Measure ℕ) (θ : ℝ) (L : ℝ → ℝ) : Prop :=
  Measurable L ∧ IsSlowlyVarying L ∧
    Tendsto (fun k : ℕ ↦ μ.real {k} / (L k / (k : ℝ) ^ (1 + θ))) atTop (𝓝 1)

/-- Largest outdegree. -/
def maxDegree (t : Tree) : ℕ := (degrees t).foldr max 0

/-- Keep repetitions when ranking, with zero padding for the singleton tree. -/
def secondDegree (t : Tree) : ℕ := ((degrees t).erase (maxDegree t)).foldr max 0

/-- Address of the first maximizer in depth-first order. -/
def hub (t : Tree) : List ℕ :=
  (t.vertices.find? fun u ↦ t.degreeAt u == maxDegree t).getD []

/-! ## Layer 1. Lattice masses and finite sums -/

/-- The unconditioned sample, with coordinates in their original order. -/
abbrev wordLaw (μ : Measure ℕ) (n : ℕ) : Measure (Fin n → ℕ) :=
  Measure.pi fun _ : Fin n ↦ μ

/-- Mass of a single lattice site for the sum of n independent draws. -/
def sumMass (μ : Measure ℕ) (n k : ℕ) : ℝ := (TauCeti.iidSumLaw μ n).real {k}

/-- Condition on the exact sum. Mathlib gives the zero measure on a null event. -/
def sumCond (μ : Measure ℕ) (n k : ℕ) : Measure (Fin n → ℕ) :=
  (wordLaw μ n)[|{w : Fin n → ℕ | (∑ i, w i) = k}]

section Lattice

variable {μ : Measure ℕ} [IsProbabilityMeasure μ] {θ : ℝ} {L : ℝ → ℝ}

/-- The conditional atom formula, including the null-event convention. -/
theorem sumCond_singleton (n k : ℕ) (w : Fin n → ℕ) :
    (sumCond μ n k).real {w} =
      if (∑ i, w i) = k then (∏ i, μ.real {w i}) / sumMass μ n k else 0 := by
  sorry

/-- §1.2. Realize any positive tail index with summable mean profile. -/
theorem exists_massRV_with_mean (hθ : 0 < θ) (hm : Measurable L) (hL : IsSlowlyVarying L)
    (hsum : Summable (fun k : ℕ ↦ L k / (k : ℝ) ^ θ))
    {m : ℝ} (hm₀ : 0 < m) (hm₁ : m ≤ 1) :
    ∃ ν : Measure ℕ, IsProbabilityMeasure ν ∧ MassRV ν θ L ∧ offspringMean ν = ENNReal.ofReal m := by
  sorry

/-- The upper tail is asymptotic to k times the point mass divided by θ. -/
theorem MassRV.tail (h : MassRV μ θ L) (hθ : 0 < θ) :
    Tendsto (fun k : ℕ ↦ μ.real (Ioi k) / (L k / (θ * (k : ℝ) ^ θ))) atTop (𝓝 1) := by
  sorry

/-- Moment orders strictly below the tail index are integrable. -/
theorem MassRV.integrable_rpow (h : MassRV μ θ L) {r : ℝ} (hr : 0 ≤ r) (hrt : r < θ) :
    Integrable (fun k : ℕ ↦ (k : ℝ) ^ r) μ := by
  sorry

/-- Local subexponentiality with respect to counting measure on the nonnegative integers. -/
def SubexponentialMass (ν : Measure ℕ) : Prop :=
  (∀ᶠ k : ℕ in atTop, 0 < ν.real {k}) ∧
  Tendsto (fun k : ℕ ↦ ν.real {k + 1} / ν.real {k}) atTop (𝓝 1) ∧
  Tendsto (fun k : ℕ ↦ sumMass ν 2 k / ν.real {k}) atTop (𝓝 2)

/-- The dyadic comparison criterion for local subexponentiality. -/
theorem subexponentialMass_of_dyadic (hp : ∀ᶠ k : ℕ in atTop, 0 < μ.real {k})
    (hl : Tendsto (fun k : ℕ ↦ μ.real {k + 1} / μ.real {k}) atTop (𝓝 1))
    (hd : ∃ c : ℝ, 0 < c ∧ ∀ᶠ k : ℕ in atTop, ∀ j : ℕ, k < j → j ≤ 2 * k →
      c * μ.real {k} ≤ μ.real {j}) :
    SubexponentialMass μ := by
  sorry

/-- Regularly varying masses pass the dyadic test. -/
theorem MassRV.subexponentialMass (h : MassRV μ θ L) :
    SubexponentialMass μ := by
  sorry

/-- Asymptotics and closure under a fixed positive number of convolutions. -/
theorem SubexponentialMass.fixed_power (h : SubexponentialMass μ) (r : ℕ) (hr : 0 < r) :
    Tendsto (fun k : ℕ ↦ sumMass μ r k / μ.real {k}) atTop (𝓝 (r : ℝ)) ∧
      SubexponentialMass (TauCeti.iidSumLaw μ r) := by
  sorry

/-- Kesten's bound with one cutoff for all positive powers. -/
theorem SubexponentialMass.kesten (h : SubexponentialMass μ) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ k : ℕ in atTop, ∀ r : ℕ, 0 < r →
      sumMass μ r k ≤ C * (1 + ε) ^ r * μ.real {k} := by
  sorry

/-! ## Layer 2. A local large deviation and deletion of the maximum -/

/-- Lattice hypotheses for the O-regular variation case of DDS, Corollary 2.1.
Taking j = k in the last condition forces eventual positivity of the atoms. -/
structure DDSConditions (ν : Measure ℕ) (κ : ℝ) : Prop where
  one_lt : 1 < κ
  le_two : κ ≤ 2
  moment : Integrable (fun k : ℕ ↦ (k : ℝ) ^ κ) ν
  almost_decreasing : ∃ C : ℝ, 0 < C ∧ ∀ᶠ k : ℕ in atTop, ∀ j : ℕ, k ≤ j →
    ν.real {j} ≤ C * ν.real {k}
  dyadic : ∃ c : ℝ, 0 < c ∧ ∀ᶠ k : ℕ in atTop, ∀ j : ℕ, k < j → j ≤ 2 * k →
    c * ν.real {k} ≤ ν.real {j}
  insensitive : ∀ ε : ℝ, 0 < ε → ∀ᶠ k : ℕ in atTop, ∀ j : ℕ,
    |(j : ℝ) - k| ≤ (k : ℝ) ^ (1 / κ) → |ν.real {j} / ν.real {k} - 1| < ε

/-- Every moment order in the indicated range gives the lattice hypotheses. -/
theorem MassRV.ddsConditions (h : MassRV μ θ L) {κ : ℝ}
    (hκ : 1 < κ) (hκ₂ : κ ≤ 2) (hκθ : κ < θ) : DDSConditions μ κ := by
  sorry

/-- Uniform local large deviations for linear or larger positive excess. -/
theorem DDSConditions.sumMass_linear {κ : ℝ} (h : DDSConditions μ κ)
    {a ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ k : ℕ,
      a * n ≤ (k : ℝ) - n * (offspringMean μ).toReal →
      |sumMass μ n k / (n * μ.real {⌊(k : ℝ) - n * (offspringMean μ).toReal⌋₊}) - 1| < ε := by
  sorry

/-- Check the regularly varying specialization, including the index two. -/
theorem sumMass_linear (h : MassRV μ θ L) (hθ : 1 < θ) {a ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ k : ℕ,
      a * n ≤ (k : ℝ) - n * (offspringMean μ).toReal →
      |sumMass μ n k / (n * μ.real {⌊(k : ℝ) - n * (offspringMean μ).toReal⌋₊}) - 1| < ε := by
  obtain ⟨κ, hκ, hκ'⟩ := exists_between (lt_min hθ (by norm_num : (1 : ℝ) < 2))
  exact (h.ddsConditions hκ (le_of_lt (lt_min_iff.mp hκ').2)
    (lt_min_iff.mp hκ').1).sumMass_linear ha hε

/-- A sum of n−1 for a sample of size n. -/
theorem sumMass_subcritical (h : MassRV μ θ L) (hθ : 1 < θ) (hm : offspringMean μ < 1) :
    Tendsto (fun n : ℕ ↦ sumMass μ n (n - 1) /
      (n * μ.real {⌊(1 - (offspringMean μ).toReal) * n⌋₊})) atTop (𝓝 1) := by
  sorry

/-- Earliest occurrence of the maximum in a nonempty word. -/
def firstMax {n : ℕ} (w : Fin n → ℕ) (hn : 0 < n) : Fin n :=
  (Finset.univ.filter fun i : Fin n ↦ ∀ j, w j ≤ w i).min' (by
    obtain ⟨i, _, hi⟩ := Finset.exists_max_image (Finset.univ : Finset (Fin n)) w
      ⟨⟨0, hn⟩, Finset.mem_univ _⟩
    exact ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun j ↦ hi j (Finset.mem_univ _)⟩⟩)

/-- Exchange the first maximum with the last coordinate, then drop the last coordinate. -/
def swapDrop {n : ℕ} (w : Fin n → ℕ) : Fin (n - 1) → ℕ :=
  fun i ↦ if i.val = (firstMax w (by have hi := i.isLt; omega)).val then
    w ⟨n - 1, by have hi := i.isLt; omega⟩
    else w ⟨i.val, by omega⟩

/-- Check the order of the surviving coordinates and the tie convention. -/
example : swapDrop ![4, 1, 4, 2] = ![2, 1, 4] := by decide

/-- Check the singleton case. -/
example : swapDrop ![0] = (![] : Fin 0 → ℕ) := by decide

/-- Relative mass of the part of the residual law coming from a unique maximum. -/
def residualWeight (ν : Measure ℕ) (s : ℕ) {r : ℕ} (u : Fin r → ℕ) : ℝ :=
  if (∑ i, u i) ≤ s ∧ ∀ i, u i < s - (∑ j, u j) then
    ((r : ℝ) + 1) * ν.real {s - (∑ i, u i)} / sumMass ν (r + 1) s
  else 0

/-- Exact joint atom on the event of a unique maximum. -/
theorem sumCond_swapDrop_unique {n : ℕ} (hn : 0 < n) (k : ℕ) (u : Fin (n - 1) → ℕ) :
    (sumCond μ n k).real
      {w | swapDrop w = u ∧ ∃! i : Fin n, ∀ j, w j ≤ w i} =
      residualWeight μ k u * (wordLaw μ (n - 1)).real {u} := by
  sorry

/-- A sufficient criterion on the independent residual sample, with no tail hypothesis. -/
theorem tvDist_swapDrop_of_weight {s : ℕ → ℕ}
    (hw : ∀ ε : ℝ, 0 < ε → Tendsto (fun n : ℕ ↦
      (wordLaw μ (n - 1)).real {u | residualWeight μ (s n) u < 1 - ε}) atTop (𝓝 0)) :
    Tendsto (fun n : ℕ ↦ tvDist ((sumCond μ n (s n)).map swapDrop)
      (wordLaw μ (n - 1))) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ ↦ (sumCond μ n (s n)).real
      {w | ∃! i : Fin n, ∀ j, w j ≤ w i}) atTop (𝓝 1) := by
  sorry

/-- The scale b may be sublinear. The residual sum is subtracted in ℝ. -/
theorem tvDist_swapDrop (h : MassRV μ θ L) {s b : ℕ → ℕ} (hb : Tendsto b atTop atTop)
    (hlocal : Tendsto (fun n : ℕ ↦ sumMass μ n (s n) / (n * μ.real {b n})) atTop (𝓝 1))
    (hs : ∀ ε : ℝ, 0 < ε → Tendsto (fun n : ℕ ↦ (wordLaw μ (n - 1)).real
      {u | ε < |((s n : ℝ) - (∑ i, (u i : ℝ))) / b n - 1|}) atTop (𝓝 0))
    (hx : ∀ ε : ℝ, 0 < ε → Tendsto (fun n : ℕ ↦ (wordLaw μ (n - 1)).real
      {u | ∃ i, ε * b n < (u i : ℝ)}) atTop (𝓝 0)) :
    Tendsto (fun n : ℕ ↦ tvDist ((sumCond μ n (s n)).map swapDrop)
      (wordLaw μ (n - 1))) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ ↦ (sumCond μ n (s n)).real
      {w | ∃! i : Fin n, ∀ j, w j ≤ w i}) atTop (𝓝 1) := by
  sorry

/-- Uniform total variation approximation and uniqueness throughout the linear range. -/
theorem DDSConditions.tvDist_swapDrop_linear {κ : ℝ} (h : DDSConditions μ κ)
    {a ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ k : ℕ,
      a * n ≤ (k : ℝ) - n * (offspringMean μ).toReal →
      tvDist ((sumCond μ n k).map swapDrop) (wordLaw μ (n - 1)) < ε ∧
      1 - ε < (sumCond μ n k).real {w | ∃! i : Fin n, ∀ j, w j ≤ w i} := by
  sorry

/-- Total variation limit in the original offspring coordinates. -/
theorem tvDist_swapDrop_subcritical (h : MassRV μ θ L) (hθ : 1 < θ)
    (hm : offspringMean μ < 1) :
    Tendsto (fun n : ℕ ↦ tvDist ((sumCond μ n (n - 1)).map swapDrop)
      (wordLaw μ (n - 1))) atTop (𝓝 0) := by
  sorry

end Lattice

/-! ## Layer 3. Random allocations and excess mass -/

/-- Janson's hypotheses for trees, with finite nonnegative weights. -/
def TreeWeights (w : ℕ → ℝ≥0∞) : Prop :=
  (∀ k : ℕ, w k ≠ ⊤) ∧ 0 < w 0 ∧ ∃ k : ℕ, 2 ≤ k ∧ 0 < w k

/-- Finite parameters in the convergence interval, including zero. -/
def tiltDomain (w : ℕ → ℝ≥0∞) : Set ℝ≥0∞ :=
  {s | s ≠ ⊤ ∧ (∑' k : ℕ, w k * s ^ k) ≠ ⊤}

/-- Supremum of the attainable means. -/
def capacity (w : ℕ → ℝ≥0∞) : ℝ≥0∞ :=
  ⨆ s ∈ tiltDomain w, offspringMean (tiltedLaw w s)

/-- Types II and III. At a zero radius the canonical law is concentrated at zero. -/
def IsBoundaryLaw (w : ℕ → ℝ≥0∞) (μ : Measure ℕ) : Prop :=
  TreeWeights w ∧ IsProbabilityMeasure μ ∧ offspringMean μ < 1 ∧
    ∃ r : ℝ≥0∞, IsGreatest (tiltDomain w) r ∧ μ = tiltedLaw w r

/-- §3.1. The endpoint law exists exactly in the absence of a critical tilt. -/
theorem existsUnique_boundaryLaw {w : ℕ → ℝ≥0∞} (hw : TreeWeights w) :
    (∃! μ : Measure ℕ, IsBoundaryLaw w μ) ↔ capacity w < 1 := sorry

/-- §3.1. Identification of the mean and of the zero-radius case. -/
theorem boundaryLaw_mean {w : ℕ → ℝ≥0∞} {μ : Measure ℕ} (h : IsBoundaryLaw w μ) :
    offspringMean μ = capacity w ∧
    (μ = Measure.dirac 0 ↔ tiltDomain w = {0}) := sorry

/-- §3.2. Product weight of a word in n boxes with b balls. -/
def allocationWeight (w : ℕ → ℝ≥0∞) {n : ℕ} (b : ℕ) (y : Fin n → ℕ) : ℝ≥0∞ :=
  if (∑ i, y i) = b then ∏ i, w (y i) else 0

/-- §3.2. Partition function for ordered allocations. -/
def allocationZ (w : ℕ → ℝ≥0∞) (n b : ℕ) : ℝ≥0∞ :=
  ∑' y : Fin n → ℕ, allocationWeight w b y

/-- §3.2. Zero measure at inadmissible totals. -/
def allocationLaw (w : ℕ → ℝ≥0∞) (n b : ℕ) : Measure (Fin n → ℕ) :=
  (allocationZ w n b)⁻¹ • Measure.sum fun y ↦ allocationWeight w b y • Measure.dirac y

/-- §3.2. Positive tilts give the allocation by conditioning independent samples. -/
theorem allocationLaw_eq_cond {w : ℕ → ℝ≥0∞} (hw : TreeWeights w)
    {s : ℝ≥0∞} (hs : s ∈ tiltDomain w) (hs₀ : 0 < s) (n b : ℕ) :
    allocationLaw w n b =
      sumCond (tiltedLaw w s) n b := sorry

/-- §3.2. Uniform rotation gives the allocation law, also at radius zero. -/
theorem allocationLaw_rotate {w : ℕ → ℝ≥0∞} (hw : TreeWeights w) {n : ℕ} (hn : 0 < n) :
    ∀ z : List ℕ, allocationLaw w n (n - 1) {y | List.ofFn y = z} =
      (n : ℝ≥0∞)⁻¹ * ∑ j : Fin n,
        simplyGeneratedLaw w n {t | (degrees t).rotate j.val = z} := sorry

/-- §3.3. Limits along any sequence of admissible allocations with excess load. -/
def ExcessLoad (w : ℕ → ℝ≥0∞) (n b : ℕ → ℕ) (a : ℝ) : Prop :=
  Tendsto n atTop atTop ∧ (∀ᶠ i in atTop, 0 < allocationZ w (n i) (b i)) ∧
  Tendsto (fun i ↦ (b i : ℝ) / n i) atTop (𝓝 a) ∧ capacity w < ENNReal.ofReal a

/-- Check that infinite capacity rules out every finite limiting load. -/
example {w : ℕ → ℝ≥0∞} (hw : capacity w = ⊤) (n b : ℕ → ℕ) (a : ℝ) :
    ¬ ExcessLoad w n b a := by
  intro h
  have hlt := h.2.2.2
  rw [hw] at hlt
  exact (not_lt_of_ge le_top) hlt

/-- §3.3. Empirical frequencies and the joint law of finitely many coordinates. -/
theorem allocationLaw_frequencies {w : ℕ → ℝ≥0∞} {μ : Measure ℕ} (h : IsBoundaryLaw w μ)
    {n b : ℕ → ℕ} {a : ℝ} (ha : ExcessLoad w n b a) :
    (∀ k : ℕ, ∀ ε : ℝ, 0 < ε →
      Tendsto (fun i ↦ allocationLaw w (n i) (b i)
        {y | ε < |((List.ofFn y).count k : ℝ) / n i - μ.real {k}|}) atTop (𝓝 0)) ∧
    ∀ ℓ : ℕ, ∀ z : Fin ℓ → ℕ, Tendsto (fun i ↦ allocationLaw w (n i) (b i)
      {y | (List.ofFn y).take ℓ = List.ofFn z}) atTop (𝓝 (∏ j, μ {z j})) := sorry

/-- §3.4. Number of balls in boxes strictly above K, divided by the number of boxes. -/
def largeLoad {n : ℕ} (K : ℕ) (y : Fin n → ℕ) : ℝ :=
  (∑ j, if K < y j then (y j : ℝ) else 0) / n

/-- §3.4. The universal upper bound and the matching limit for slowly increasing cutoffs. -/
theorem allocationLaw_excess {w : ℕ → ℝ≥0∞} {μ : Measure ℕ} (h : IsBoundaryLaw w μ)
    {n b : ℕ → ℕ} {a : ℝ} (ha : ExcessLoad w n b a) :
    (∀ K : ℕ → ℕ, Tendsto K atTop atTop → ∀ ε : ℝ, 0 < ε →
      Tendsto (fun i ↦ allocationLaw w (n i) (b i)
        {y | a - (offspringMean μ).toReal + ε < largeLoad (K i) y}) atTop (𝓝 0)) ∧
    ∃ Ω : ℕ → ℕ, Tendsto Ω atTop atTop ∧ ∀ K : ℕ → ℕ, Tendsto K atTop atTop →
      (∀ᶠ i in atTop, K i ≤ Ω i) → ∀ ε : ℝ, 0 < ε →
        Tendsto (fun i ↦ allocationLaw w (n i) (b i)
          {y | ε < |largeLoad (K i) y - (a - (offspringMean μ).toReal)|}) atTop (𝓝 0) :=
  sorry

/-! ## Layer 4. Local limits allowing an infinite number of children -/

/-- The canonical degree field condition, with the value ∞ allowed. -/
def ExtendedCanonical (d : List ℕ → ℕ∞) : Prop :=
  ∀ (u : List ℕ) (j : ℕ), ¬(1 ≤ j ∧ (j : ℕ∞) ≤ d u) → d (u ++ [j]) = 0

/-- §4.1. Degree fields with the product subspace topology. -/
abbrev ExtendedTree := {d : List ℕ → ℕ∞ // ExtendedCanonical d}

/-- Validity of an address, following the positive child indices of the supplier. -/
def extendedAddress (d : List ℕ → ℕ∞) : List ℕ → Prop
  | [] => True
  | j :: u => 1 ≤ j ∧ (j : ℕ∞) ≤ d [] ∧ extendedAddress (fun v ↦ d (j :: v)) u

/-- Validity at a child. -/
theorem extendedAddress_snoc (d : List ℕ → ℕ∞) (u : List ℕ) (j : ℕ) :
    extendedAddress d (u ++ [j]) ↔ extendedAddress d u ∧ 1 ≤ j ∧ (j : ℕ∞) ≤ d u := by
  induction u generalizing d with
  | nil => simp [extendedAddress]
  | cons k u ih =>
    simp only [List.cons_append, extendedAddress, ih]
    tauto

/-- §4.1. Erase the degrees of absent vertices. -/
def extendedPrune (d : List ℕ → ℕ∞) : ExtendedTree := by
  classical
  refine ⟨fun u ↦ if extendedAddress d u then d u else 0, ?_⟩
  intro u j hj
  have h : ¬ extendedAddress d (u ++ [j]) := by
    rw [extendedAddress_snoc]
    rintro ⟨hu, h₁, h₂⟩
    exact hj ⟨h₁, by simpa [hu] using h₂⟩
  simp [h]

/-- §4.1. The embedding from locally finite trees. -/
def extendLocal (T : TauCeti.LocallyFiniteTree) : ExtendedTree :=
  extendedPrune fun u ↦ T.val u

/-- §4.1. The embedding from finite trees. -/
def extendTree (t : Tree) : ExtendedTree := extendLocal (TauCeti.prune t.degreeAt)

/-- §4.1. Compactification and compatibility of topologies. -/
theorem extendedTree_compactification :
    CompactSpace ExtendedTree ∧ PolishSpace ExtendedTree ∧ BorelSpace ExtendedTree ∧
    Topology.IsEmbedding extendLocal ∧ DenseRange extendTree ∧
    Set.range extendLocal = {T | ∀ u : List ℕ, T.val u ≠ ⊤} := sorry

/-- Replace the offspring number at u by ∞ before pruning. -/
def explodeAt (u : List ℕ) (d : List ℕ → ℕ) : ExtendedTree :=
  extendedPrune fun v ↦ if v = u then ⊤ else (d v : ℕ∞)

/-- §4.2. Sum the independent offspring fields over possible spine endpoints, retaining
only fields in which the proposed endpoint is present. -/
def condensationLaw (μ : Measure ℕ) [IsProbabilityMeasure μ] : Measure ExtendedTree :=
  (1 - offspringMean μ) • Measure.sum fun u : List ℕ ↦
    ((Measure.infinitePi fun _ : List ℕ ↦ μ).restrict
      {d | TauCeti.IsAddress d u}).map (explodeAt u)

/-- §4.2. A unique vertex has infinite outdegree, at a geometric depth starting at zero. -/
theorem condensationLaw_depth (μ : Measure ℕ) [IsProbabilityMeasure μ]
    (hm : offspringMean μ < 1) :
    IsProbabilityMeasure (condensationLaw μ) ∧
    (∀ᵐ T ∂condensationLaw μ, ∃! u : List ℕ, T.val u = ⊤) ∧
    ∀ j : ℕ, condensationLaw μ {T | ∃ u : List ℕ, u.length = j ∧ T.val u = ⊤} =
      (1 - offspringMean μ) * offspringMean μ ^ j := sorry

/-- §4.3. Degree tests on a prescribed finite subtree. The number of vacant child
slots multiplies the probability of the allocation prefix. -/
theorem simplyGeneratedLaw_subtree {w : ℕ → ℝ≥0∞} (hw : TreeWeights w)
    {n : ℕ} (s : Tree) (hs : s.size < n) (d : List ℕ → ℕ)
    (hd : ∀ u ∈ s.vertices, s.degreeAt u ≤ d u) :
    simplyGeneratedLaw w n {t | ∀ u ∈ s.vertices, t.degreeAt u = d u} =
      (((s.vertices.map d).sum + 1 - s.size : ℕ) : ℝ≥0∞) * n / (n - s.size : ℕ) *
        allocationLaw w n (n - 1) {y | (List.ofFn y).take s.size = s.vertices.map d} := sorry

/-- §4.3. Janson's local limit for types II and III, along all admissible sizes. -/
theorem tendsto_simplyGeneratedLaw_boundary {w : ℕ → ℝ≥0∞}
    {μ : Measure ℕ} [IsProbabilityMeasure μ] (h : IsBoundaryLaw w μ)
    (f : ExtendedTree →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ t, f (extendTree t) ∂simplyGeneratedLaw w n)
      (atTop ⊓ 𝓟 {n | 0 < partitionFunction w n}) (𝓝 (∫ T, f T ∂condensationLaw μ)) :=
  sorry

/-! ## Layer 5. The tree seen from its largest vertex -/

/-- Start immediately after the first maximizer, wrap once and omit the maximizer.
Only the values on trees of size n enter the limits. -/
def afterHub (n : ℕ) (t : Tree) : Fin (n - 1) → ℕ :=
  fun i ↦ ((degrees t).rotate ((degrees t).idxOf (maxDegree t) + 1))[i.val]?.getD 0

/-- The order here matters for depth and for the forest. -/
def CyclicIID (μ : Measure ℕ) : Prop :=
  Tendsto (fun n : ℕ ↦ tvDist ((sizeConditionedLaw μ n).map (afterHub n))
    (wordLaw μ (n - 1))) atTop (𝓝 0)

/-- Real-valued density with characteristic function exp((-it)^α), for 1 < α ≤ 2. -/
def stuflerDensity (α : ℝ) : ℝ → ℝ :=
  let s := Real.toNNReal ((-Real.cos (Real.pi * α / 2)) ^ (1 / α))
  TauCeti.Probability.stablePDFReal α 1 s (s * Real.tan (Real.pi * α / 2))

/-- Common scale for sums, renewals and maxima. Set the unused term at zero to one. -/
def omegaScale (θ : ℝ) (g : ℝ → ℝ) (n : ℕ) : ℝ :=
  if n = 0 then 1 else g n * (n : ℝ) ^ (1 / min θ 2)

/-- Check the all-index positivity hypothesis of the stable lattice theorem. -/
theorem omegaScale_pos (θ : ℝ) {g : ℝ → ℝ} (hg : ∀ x : ℝ, 0 < g x) (n : ℕ) :
    0 < omegaScale θ g n := by
  unfold omegaScale
  split
  · exact one_pos
  · rename_i hn
    exact mul_pos (hg n) (Real.rpow_pos_of_pos (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn)) _)

/-- §5.2. A tail quantile for the unconditioned sample. -/
theorem exists_tail_scale {μ : Measure ℕ} [IsProbabilityMeasure μ] {θ : ℝ} {L : ℝ → ℝ}
    (h : MassRV μ θ L) (hθ : 0 < θ) :
    ∃ a : ℕ → ℕ, Tendsto a atTop atTop ∧
      Tendsto (fun n : ℕ ↦ (n : ℝ) * μ.real (Ioi (a n))) atTop (𝓝 1) := by
  sorry

/-- §5.2. Common normalization for a single offspring variable and a stopped block. -/
theorem exists_sum_norming {ν : Measure ℤ} [IsProbabilityMeasure ν] {θ : ℝ} (hθ : 1 < θ)
    {A : ℝ → ℝ} (hm : Measurable A) (hs : IsSlowlyVarying A)
    (hr : Tendsto (fun k : ℕ ↦ ν.real (Ioi (k : ℤ)) / (A k / (k : ℝ) ^ θ)) atTop (𝓝 1))
    (hl : ∃ c : ℝ, 0 < c ∧ Integrable (fun k : ℤ ↦ Real.exp (-c * k)) ν) :
    ∃ g : ℝ → ℝ, Measurable g ∧ IsSlowlyVarying g ∧ (∀ x : ℝ, 0 < g x) ∧
      ∀ f : ℝ →ᵇ ℝ,
        Tendsto (fun n : ℕ ↦ ∫ k, f (((k : ℝ) - n * (∫ j, (j : ℝ) ∂ν)) / omegaScale θ g n)
          ∂TauCeti.iidSumLaw ν n) atTop (𝓝 (∫ x, f x * stuflerDensity (min θ 2) x)) := by
  sorry

/-- The restriction of the unconditioned law to finite trees, in finite-tree coordinates. -/
def finiteTreeLaw (μ : Measure ℕ) : Measure Tree :=
  Measure.sum fun t ↦ treeWeight (fun d ↦ μ {d}) t • Measure.dirac t

/-- Zero-based index in the child list. Use a singleton when the child is absent. -/
def attached (t : Tree) (i : ℕ) : Tree :=
  (((t.fringe? (hub t)).getD (.leaf ())).children[i]?).getD (.leaf ())

/-- Number of vertices outside the fringe subtree rooted at the first maximizer. -/
def outsideSize (t : Tree) : ℕ :=
  t.size - ((t.fringe? (hub t)).getD (.leaf ())).size

section Geometry

variable {μ : Measure ℕ} [IsProbabilityMeasure μ] {θ : ℝ} {L : ℝ → ℝ}

/-- §5.1. On the unique-maximum event both reorderings have the same residual law. -/
theorem cyclicIID_of_swapDrop
    (htv : Tendsto (fun n : ℕ ↦ tvDist ((sumCond μ n (n - 1)).map swapDrop)
      (wordLaw μ (n - 1))) atTop (𝓝 0))
    (hu : Tendsto (fun n : ℕ ↦ (sumCond μ n (n - 1)).real
      {w | ∃! i : Fin n, ∀ j, w j ≤ w i}) atTop (𝓝 1)) :
    CyclicIID μ := by
  sorry

/-- §5.1. The regularly varying case above index one. -/
theorem cyclicIID_subcritical (h : MassRV μ θ L) (hθ : 1 < θ) (hm : offspringMean μ < 1) :
    CyclicIID μ := by
  sorry

/-- §5.1. Complete condensation, ranking with multiplicities. -/
theorem CyclicIID.top_two (h : CyclicIID μ) (hm : offspringMean μ < 1)
    {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ ↦ (sizeConditionedLaw μ n).real
      {t | ε < |(maxDegree t : ℝ) / n - (1 - (offspringMean μ).toReal)| ∨
        ε * n < (secondDegree t : ℝ)}) atTop (𝓝 0) := by
  sorry

/-- §5.2. The second outdegree has the extreme-value scale of the ordinary sample. -/
theorem CyclicIID.secondDegree_limit (h : CyclicIID μ) (hp : MassRV μ θ L)
    (hθ : 0 < θ) {a : ℕ → ℕ} (ha : Tendsto a atTop atTop)
    (ht : Tendsto (fun n : ℕ ↦ (n : ℝ) * μ.real (Ioi (a n))) atTop (𝓝 1))
    {x : ℝ} (hx : 0 < x) :
    Tendsto (fun n : ℕ ↦ (sizeConditionedLaw μ n).real
      {t | (secondDegree t : ℝ) ≤ x * a n}) atTop (𝓝 (Real.exp (-(x ^ (-θ))))) := by
  sorry

/-- §5.2. Use the same norming for the sum and the maximum. The sign is reversed. -/
theorem maxDegree_fluctuations (h : MassRV μ θ L) (hθ : 1 < θ)
    (hm : offspringMean μ < 1) :
    ∃ g : ℝ → ℝ, Measurable g ∧ IsSlowlyVarying g ∧ (∀ x : ℝ, 0 < g x) ∧
      let B := omegaScale θ g
      ∀ f : ℝ →ᵇ ℝ,
        Tendsto (fun n : ℕ ↦ ∫ k, f (((k : ℝ) - n * (offspringMean μ).toReal) / B n)
          ∂TauCeti.iidSumLaw μ n) atTop (𝓝 (∫ x, f x * stuflerDensity (min θ 2) x)) ∧
        Tendsto (fun n : ℕ ↦ ∫ t, f (((maxDegree t : ℝ) -
          (1 - (offspringMean μ).toReal) * n) / B n) ∂sizeConditionedLaw μ n)
          atTop (𝓝 (∫ x, f (-x) * stuflerDensity (min θ 2) x)) := by
  sorry

/-- §5.3. An infinite field of independent finite trees can then use this instance. -/
theorem finiteTreeLaw_probability (μ : Measure ℕ) [IsProbabilityMeasure μ]
    (hm : offspringMean μ < 1) : IsProbabilityMeasure (finiteTreeLaw μ) := by
  sorry

/-- §5.3. At mean one every fixed depth has limiting mass zero. -/
theorem CyclicIID.hub_depth (h : CyclicIID μ) (hm : offspringMean μ ≤ 1) (j : ℕ) :
    Tendsto (fun n : ℕ ↦ (sizeConditionedLaw μ n).real {t | (hub t).length = j})
      atTop (𝓝 ((1 - (offspringMean μ).toReal) * (offspringMean μ).toReal ^ j)) := by
  sorry

/-- §5.3. Total variation for a growing initial segment of the ordered forest. -/
theorem CyclicIID.attached_forest (h : CyclicIID μ) (hm : offspringMean μ < 1)
    {r : ℕ → ℕ} {c : ℝ} (hr : Tendsto (fun n : ℕ ↦ (r n : ℝ) / n) atTop (𝓝 c))
    (hc : c < 1 - (offspringMean μ).toReal) :
    Tendsto (fun n : ℕ ↦ tvDist
      ((sizeConditionedLaw μ n).map (fun t (i : Fin (r n)) ↦ attached t i.val))
      (Measure.pi fun _ : Fin (r n) ↦ finiteTreeLaw μ)) atTop (𝓝 0) := by
  sorry

/-- §5.3. All vertices outside the large fringe form a tight remainder. -/
theorem CyclicIID.outsideSize_tight (h : CyclicIID μ) (hm : offspringMean μ < 1)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ K : ℕ, ∀ᶠ n : ℕ in atTop, (sizeConditionedLaw μ n).real
      {t | K < outsideSize t} < ε := by
  sorry

/-- §5.4. The height counts edges. -/
theorem height_tight (h : MassRV μ θ L) (hθ : 1 < θ) (hm : offspringMean μ < 1)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ n : ℕ in atTop, (sizeConditionedLaw μ n).real
      {t | K < |(t.height : ℝ) - Real.log n / Real.log (1 / (offspringMean μ).toReal)|} < ε := by
  sorry

end Geometry

/-! ## Layer 6. Conditioning by degree counts and pointing at a uniform vertex -/

/-- Count vertices of outdegree in Ω. -/
def omegaCount (Ω : Set ℕ) (t : Tree) : ℕ := by
  classical
  exact ((degrees t).filter fun d ↦ decide (d ∈ Ω)).length

/-- Condition the finite-tree law on exactly n hits in Ω. -/
def omegaConditionedLaw (μ : Measure ℕ) (Ω : Set ℕ) (n : ℕ) : Measure Tree :=
  ProbabilityTheory.cond (finiteTreeLaw μ) {t | omegaCount Ω t = n}

/-- Sum over all possible lengths of the word remaining after one mark. -/
def omegaRenewalMass (μ : Measure ℕ) (Ω : Set ℕ) (j : ℕ) (x : ℤ) : ℝ≥0∞ :=
  ∑' s : ℕ, (Measure.pi (fun _ : Fin s ↦ μ))
    {y | Set.ncard {i | y i ∈ Ω} = j ∧
      ∑ i, ((y i : ℤ) - 1) = x}

/-- §6.1. Mark a vertex of prescribed degree. -/
theorem omega_marked_identity (μ : Measure ℕ) [IsProbabilityMeasure μ]
    (Ω : Set ℕ) (n d : ℕ) [Decidable (d ∈ Ω)] :
    (∫⁻ t in {t | omegaCount Ω t = n + if d ∈ Ω then 1 else 0},
      ((degrees t).count d : ℝ≥0∞) ∂finiteTreeLaw μ) =
    μ {d} * omegaRenewalMass μ Ω n (-(d : ℤ)) := sorry

/-- §6.1. Mark an ordered pair of distinct vertices, allowing equal degrees. -/
theorem omega_pair_identity (μ : Measure ℕ) [IsProbabilityMeasure μ]
    (Ω : Set ℕ) (n d e : ℕ) [Decidable (d ∈ Ω)] [Decidable (e ∈ Ω)] :
    (∫⁻ t in {t | omegaCount Ω t = n + (if d ∈ Ω then 1 else 0) + (if e ∈ Ω then 1 else 0)},
      ((degrees t).count d : ℝ≥0∞) * (((degrees t).erase d).count e : ℝ≥0∞)
        ∂finiteTreeLaw μ) =
    μ {d} * μ {e} * (∑' s : ℕ, (s + 1 : ℝ≥0∞) * (Measure.pi (fun _ : Fin s ↦ μ))
      {y | Set.ncard {i | y i ∈ Ω} = n ∧
        ∑ i, ((y i : ℤ) - 1) = 1 - (d : ℤ) - (e : ℤ)}) := sorry

/-- Rate of growth of the maximum per counted vertex. -/
def omegaRate (μ : Measure ℕ) (Ω : Set ℕ) : ℝ :=
  (1 - (offspringMean μ).toReal) / μ.real Ω

/-- Local limit for the normalized renewal mass, in the coordinates of the walk. -/
def OmegaRenewalLimit (μ : Measure ℕ) (Ω : Set ℕ) (θ : ℝ) (g : ℝ → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ x : ℤ,
    |omegaScale θ g n * μ.real Ω * (omegaRenewalMass μ Ω n x).toReal -
      stuflerDensity (min θ 2) ((x + omegaRate μ Ω * n) / omegaScale θ g n)| ≤ ε

/-- §6.2. The scale comes from whole blocks between successive hits. -/
theorem exists_omegaRenewalLimit {μ : Measure ℕ} [IsProbabilityMeasure μ]
    (hm : offspringMean μ < 1) {θ : ℝ} (hθ : 1 < θ) {L : ℝ → ℝ} (hL : MassRV μ θ L)
    {Ω : Set ℕ} (hΩ : Ω.Finite ∨ Ωᶜ.Finite) (hq : 0 < μ Ω) :
    ∃ g : ℝ → ℝ, Measurable g ∧ IsSlowlyVarying g ∧ (∀ x : ℝ, 0 < g x) ∧
      OmegaRenewalLimit μ Ω θ g := sorry

/-- §6.3. Asymptotic mass of the conditioning event, including eventual positivity. -/
theorem omegaCount_mass {μ : Measure ℕ} [IsProbabilityMeasure μ]
    (hm : offspringMean μ < 1) {θ : ℝ} (hθ : 1 < θ) {L : ℝ → ℝ} (hL : MassRV μ θ L)
    {Ω : Set ℕ} (hΩ : Ω.Finite ∨ Ωᶜ.Finite) (hq : 0 < μ Ω) :
    Tendsto (fun n : ℕ ↦ μ.real Ω * (finiteTreeLaw μ).real {t | omegaCount Ω t = n} /
      μ.real {⌊omegaRate μ Ω * n⌋₊}) atTop (𝓝 1) := sorry

/-- §6.3. Stufler's uniform local limit, on the same scale as the renewal mass. -/
theorem maxDegree_omega_localLimit {μ : Measure ℕ} [IsProbabilityMeasure μ]
    (hm : offspringMean μ < 1) {θ : ℝ} (hθ : 1 < θ) {L : ℝ → ℝ} (hL : MassRV μ θ L)
    {Ω : Set ℕ} (hΩ : Ω.Finite ∨ Ωᶜ.Finite) (hq : 0 < μ Ω)
    {g : ℝ → ℝ} (hg : Measurable g) (hslow : IsSlowlyVarying g)
    (hlim : OmegaRenewalLimit μ Ω θ g) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ d : ℤ,
      |omegaScale θ g n * (omegaConditionedLaw μ Ω n).real {t | (maxDegree t : ℤ) = d} -
        stuflerDensity (min θ 2) ((omegaRate μ Ω * n - d) / omegaScale θ g n)| ≤ ε := sorry

/-- Full sibling forests on either side of the distinguished child, nearest first. -/
abbrev Frame := List Tree × List Tree

/-- A root address set, then ancestor presence and side address sets, starting at the parent.
At each ancestor true selects the right side. -/
abbrev PointedCode := (List ℕ → Bool) × (ℕ → Bool × (Bool → ℕ → List ℕ → Bool))

/-- Read the frame at a positive child index. -/
def readFrame (t : Tree) (u : List ℕ) (i : ℕ) : Frame :=
  let p := u.take (u.length - (i + 1))
  let j := u[u.length - (i + 1)]?.getD 0
  let ts := ((t.fringe? p).getD (.leaf ())).children
  ((ts.take (j - 1)).reverse, ts.drop j)

/-- Missing ancestors and absent sibling subtrees give only false bits. -/
def frameBits : Option Frame → Bool × (Bool → ℕ → List ℕ → Bool)
  | none => (false, fun _ _ _ ↦ false)
  | some (l,r) => (true, fun b j u ↦
      ((if b then r else l)[j]?).any (fun t ↦ t.vertices.contains u))

/-- Keep the original root direction in the pointed tree. -/
def pointAt (t : Tree) (u : List ℕ) : PointedCode :=
  (fun v ↦ t.vertices.contains (u ++ v),
   fun i ↦ frameBits (if i < u.length then some (readFrame t u i) else none))

/-- Conditional on the tree, distinguish each vertex with equal probability. -/
def uniformPointLaw (w : ℕ → ℝ≥0∞) (n : ℕ) : Measure PointedCode :=
  (partitionFunction w n * n)⁻¹ • Measure.sum fun t : {t : Tree // t.size = n} ↦
    treeWeight w t.1 • Measure.sum fun i : Fin t.1.vertices.length ↦
      Measure.dirac (pointAt t.1 t.1.vertices[i])

/-- The law of one finite string of ancestors up to the first infinite draw. -/
def frameStringMass (μ : Measure ℕ) (fs : List Frame) : ℝ≥0∞ :=
  (1 - offspringMean μ) * (fs.map fun f ↦
    μ {f.1.length + f.2.length + 1} *
      ((f.1 ++ f.2).map (treeWeight fun d ↦ μ {d})).prod).prod

/-- Insert an ancestor with infinitely many children on both sides. -/
def pointWithHub (t : Tree) (lo hi : List Frame) (ts : ℕ → Tree) : PointedCode :=
  (fun u ↦ t.vertices.contains u, fun i ↦
    if i < lo.length then frameBits lo[i]?
    else if i = lo.length then
      (true, fun b j u ↦ (ts (2 * j + if b then 1 else 0)).vertices.contains u)
    else frameBits hi[i - (lo.length + 1)]?)

/-- Two independent strings, one infinite ancestor and independent BGW trees. -/
def pointedLimit (μ : Measure ℕ) [IsProbabilityMeasure (finiteTreeLaw μ)] :
    Measure PointedCode :=
  Measure.sum fun t : Tree ↦ treeWeight (fun d ↦ μ {d}) t •
    Measure.sum fun lo : List Frame ↦ frameStringMass μ lo •
      Measure.sum fun hi : List Frame ↦ frameStringMass μ hi •
        (Measure.infinitePi (fun _ : ℕ ↦ finiteTreeLaw μ)).map (pointWithHub t lo hi)

/-- §6.4. The two strings and the center each carry mass one. -/
theorem pointedLimit_probability (μ : Measure ℕ) [IsProbabilityMeasure μ]
    [IsProbabilityMeasure (finiteTreeLaw μ)] (hm : offspringMean μ < 1) :
    IsProbabilityMeasure (pointedLimit μ) := sorry

/-- A fully specified pointed tree except for the distant children at its unique hub.
The two prescribed lists at that ancestor may have different lengths. -/
def matchesWindow (center : Tree) (lo hi : List Frame) (sides : Frame)
    (t : Tree) (u : List ℕ) : Prop :=
  t.fringe? u = some center ∧ u.length = lo.length + 1 + hi.length ∧
  secondDegree t < maxDegree t ∧ u.take hi.length = hub t ∧
  List.ofFn (fun j : Fin lo.length ↦ readFrame t u j) = lo ∧
  List.ofFn (fun j : Fin hi.length ↦ readFrame t u (lo.length + 1 + j)) = hi ∧
  ((readFrame t u lo.length).1.take sides.1.length = sides.1) ∧
  ((readFrame t u lo.length).2.take sides.2.length = sides.2)

/-- Average a test of the tree and the marked address over all vertices. -/
def pointFraction (A : Tree → List ℕ → Prop) (t : Tree) : ℝ≥0∞ := by
  classical
  exact ((t.vertices.filter (fun u ↦ decide (A t u))).length : ℝ≥0∞) / t.size

/-- §6.5. Joint law of the two finite strings, the central fringe and the hub window. -/
theorem hubWindow_tendsto {w : ℕ → ℝ≥0∞} {μ : Measure ℕ} (h : IsBoundaryLaw w μ)
    (hm : 0 < offspringMean μ) {n : ℕ → ℕ} (hn : Tendsto n atTop atTop)
    (hadm : ∀ᶠ i in atTop, 0 < partitionFunction w (n i))
    (hmax : ∀ ε : ℝ, 0 < ε → Tendsto (fun i ↦
      (simplyGeneratedLaw w (n i)).real
        {t | ε < |(maxDegree t : ℝ) / n i - (1 - (offspringMean μ).toReal)|})
      atTop (𝓝 0))
    (center : Tree) (lo hi : List Frame) (sides : Frame) :
    Tendsto (fun i ↦ ∫⁻ t, pointFraction (matchesWindow center lo hi sides) t
      ∂simplyGeneratedLaw w (n i)) atTop
      (𝓝 (treeWeight (fun k ↦ μ {k}) center * frameStringMass μ lo * frameStringMass μ hi *
        ((sides.1 ++ sides.2).map (treeWeight fun k ↦ μ {k})).prod)) := sorry

/-- §6.5. Complete condensation at positive radius, along admissible sizes. -/
theorem uniformVertex_tendsto {w : ℕ → ℝ≥0∞} {μ : Measure ℕ}
    [IsProbabilityMeasure (finiteTreeLaw μ)] (h : IsBoundaryLaw w μ)
    (hm : 0 < offspringMean μ) {n : ℕ → ℕ} (hn : Tendsto n atTop atTop)
    (hadm : ∀ᶠ i in atTop, 0 < partitionFunction w (n i))
    (hmax : ∀ ε : ℝ, 0 < ε → Tendsto (fun i ↦
      (simplyGeneratedLaw w (n i)).real
        {t | ε < |(maxDegree t : ℝ) / n i - (1 - (offspringMean μ).toReal)|})
      atTop (𝓝 0)) (f : PointedCode →ᵇ ℝ) :
    Tendsto (fun i ↦ ∫ x, f x ∂uniformPointLaw w (n i)) atTop
      (𝓝 (∫ x, f x ∂pointedLimit μ)) := sorry

/-! ## Layer 7. The Cauchy boundary -/

/-- The amount missing from n after truncating each offspring variable at a n. -/
def deficit (μ : Measure ℕ) (a : ℕ → ℕ) (n : ℕ) : ℝ :=
  n * (1 - ∫ k in Iic (a n), (k : ℝ) ∂μ)

section Cauchy

variable {μ : Measure ℕ} [IsProbabilityMeasure μ] {L : ℝ → ℝ} {a : ℕ → ℕ}

/-- §7.1. The deficit dominates the ordinary extreme-value scale even at criticality. -/
theorem deficit_limits (h : MassRV μ 1 L) (hm : offspringMean μ ≤ 1)
    (ha : Tendsto a atTop atTop)
    (ht : Tendsto (fun n : ℕ ↦ (n : ℝ) * μ.real (Ioi (a n))) atTop (𝓝 1)) :
    Tendsto (fun n : ℕ ↦ deficit μ a n / a n) atTop atTop ∧
    Tendsto (fun n : ℕ ↦ deficit μ a n / n) atTop (𝓝 (1 - (offspringMean μ).toReal)) := by
  sorry

/-- §7.1. Berger's estimate at the tree conditioning site. -/
theorem sumMass_cauchy (h : MassRV μ 1 L) (hm : offspringMean μ ≤ 1)
    (ha : Tendsto a atTop atTop)
    (ht : Tendsto (fun n : ℕ ↦ (n : ℝ) * μ.real (Ioi (a n))) atTop (𝓝 1)) :
    Tendsto (fun n : ℕ ↦ sumMass μ n (n - 1) /
      (n * μ.real {⌊deficit μ a n⌋₊})) atTop (𝓝 1) := by
  sorry

/-- §7.2. The same ordered approximation works in both regimes. -/
theorem cyclicIID_cauchy (h : MassRV μ 1 L) (hm : offspringMean μ ≤ 1) :
    CyclicIID μ := by
  sorry

/-- §7.2. One dominant vertex, possibly of sublinear degree. -/
theorem cauchy_top_two (h : MassRV μ 1 L) (hm : offspringMean μ ≤ 1)
    (ha : Tendsto a atTop atTop)
    (ht : Tendsto (fun n : ℕ ↦ (n : ℝ) * μ.real (Ioi (a n))) atTop (𝓝 1))
    {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ ↦ (sizeConditionedLaw μ n).real
      {t | ε < |(maxDegree t : ℝ) / deficit μ a n - 1| ∨
        ε * maxDegree t < (secondDegree t : ℝ)}) atTop (𝓝 0) := by
  sorry

/-- §7.2. Escape of the maximizer from every fixed number of generations. -/
theorem critical_hub_escapes (h : MassRV μ 1 L) (hm : offspringMean μ = 1) (r : ℕ) :
    Tendsto (fun n : ℕ ↦ (sizeConditionedLaw μ n).real {t | r < (hub t).length})
      atTop (𝓝 1) := by
  sorry

/-- §7.3. First-order height and the sharp criterion for a tight remainder. -/
theorem cauchy_height (h : MassRV μ 1 L) (hm : offspringMean μ < 1) :
    (∀ ε : ℝ, 0 < ε → Tendsto (fun n : ℕ ↦ (sizeConditionedLaw μ n).real
      {t | ε < |(t.height : ℝ) / Real.log n - 1 / Real.log (1 / (offspringMean μ).toReal)|})
      atTop (𝓝 0)) ∧
    ((∀ ε : ℝ, 0 < ε → ∃ K : ℝ, 0 < K ∧ ∀ᶠ n : ℕ in atTop, (sizeConditionedLaw μ n).real
      {t | K < |(t.height : ℝ) - Real.log n / Real.log (1 / (offspringMean μ).toReal)|} < ε) ↔
      Integrable (fun k : ℕ ↦ (k : ℝ) * Real.log k) μ) := by
  sorry

end Cauchy

end TauCetiRoadmap.CondensationInRandomTrees
