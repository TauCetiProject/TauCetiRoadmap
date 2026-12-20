module

public import Mathlib
public import TauCeti.Probability.DeFinetti
public import TauCeti.GroupTheory.Perm.OrbitCount.Basic
public import TauCeti.MeasureTheory.Measure.Decomposition.Atomic
public import TauCeti.Probability.StrongLaw
public import TauCeti.Probability.Independence.InfinitePi
public import TauCeti.MeasureTheory.Function.DecreasingRearrangement
public import TauCeti.Probability.Distributions.Beta.Basic
public import TauCeti.Probability.Exchangeability.RelationalLaw.Basic
public import TauCetiRoadmap.MarkovBranchingTrees.Suggested

/-!
# Exchangeable partitions

**This file is not the roadmap.** The specification is in `README.md`. These are suggested
interfaces for selected targets. Theorems with `sorry` are targets. The Markov branching import
lets the application use the splits, labelled trees and deletion laws of that roadmap.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal Classical

namespace TauCetiRoadmap.ExchangeablePartitions

/-! ## Layer 1. Finite laws and exchangeability -/

/-- Partitions of the label set and of its initial segments. -/
abbrev Part := Setoid ℕ
abbrev PartN (n : ℕ) := Setoid (Fin n)

/-- Equivalence decisions generate the σ-algebra on partitions. -/
def matrix {ι : Type} (p : Setoid ι) (i j : ι) : Bool := decide (p.r i j)

scoped instance partMeasurable : MeasurableSpace Part :=
  MeasurableSpace.comap (matrix (ι := ℕ)) inferInstance

scoped instance finitePartMeasurable (n : ℕ) : MeasurableSpace (PartN n) := ⊤

/-- Restrict to labels 0 through n−1. -/
@[instance_reducible] def restrictPart (n : ℕ) (p : Part) : PartN n := Setoid.comap Fin.val p

/-- The event of seeing this labelled partition. -/
def cylinder {n : ℕ} (p : PartN n) : Set Part := {r | restrictPart n r = p}

/-- Nonempty blocks as a finite partition. -/
def blocks {n : ℕ} (p : PartN n) : Finpartition (Finset.univ : Finset (Fin n)) :=
  Finpartition.ofSetoid p

/-- The positive block sizes with multiplicities. -/
def sizes {n : ℕ} (p : PartN n) : Multiset ℕ := (blocks p).parts.val.map Finset.card

/-- Invariance under finite permutations, expressed on the infinite carrier. -/
def Invariant (μ : Measure Part) : Prop :=
  ∀ σ : Equiv.Perm ℕ, {i | σ i ≠ i}.Finite → μ.map (fun p => Setoid.comap σ p) = μ

/-- The probability of each particular labelled partition expressed through its sizes. -/
def HasEPPF (μ : Measure Part) (f : Multiset ℕ → ℝ) : Prop :=
  ∀ {n : ℕ} (p : PartN n), μ (cylinder p) = ENNReal.ofReal (f (sizes p))

/-- Forget the last label. -/
@[instance_reducible] def dropLast {n : ℕ} (p : PartN (n + 1)) : PartN n :=
  Setoid.comap Fin.castSucc p

/-- §1.1. Finiteness via the Boolean relation matrix. -/
theorem finite_partN (n : ℕ) : Finite (PartN n) := by
  sorry

/-- §1.1. Size multisets classify labelled partitions up to relabelling. -/
theorem sizes_eq_iff {n : ℕ} (p q : PartN n) :
    sizes p = sizes q ↔ ∃ σ : Equiv.Perm (Fin n), Setoid.comap σ p = q := by
  sorry

/-- §1.1. Finite observations determine the measurable structure. -/
theorem measurableSpace_eq :
    (inferInstance : MeasurableSpace Part) =
      MeasurableSpace.generateFrom {A | ∃ (n : ℕ) (p : PartN n), A = cylinder p} := by
  sorry

/-- Adjacent marginalization at one labelled partition. -/
def CoherentAt (a : ∀ n : ℕ, PartN n → ℝ≥0∞) {n : ℕ} (p : PartN n) : Prop :=
  a n p = ∑' q : {q : PartN (n + 1) // dropLast q = p}, a (n + 1) q.val

/-- §1.2. Extension without a symmetry assumption, also used on finite pieces in §4.1. -/
theorem existsUnique_extension (a : ∀ n : ℕ, PartN n → ℝ≥0∞)
    (hf : a 0 ⊤ < ⊤) (hc : ∀ (n : ℕ) (p : PartN n), CoherentAt a p) :
    ∃! μ : Measure Part, IsFiniteMeasure μ ∧ ∀ (n : ℕ) (p : PartN n), μ (cylinder p) = a n p := by
  sorry

/-- §1.2. Exchangeability tested on finite restrictions. -/
theorem invariant_iff (μ : Measure Part) [IsFiniteMeasure μ] :
    Invariant μ ↔ ∀ (n : ℕ) (p : PartN n) (σ : Equiv.Perm (Fin n)),
      μ (cylinder (Setoid.comap σ p)) = μ (cylinder p) := by
  sorry

/-- §1.3. Zero on invalid arguments. Repeated sizes each contribute a summand. -/
def IsEPPF (f : Multiset ℕ → ℝ) : Prop :=
  f 0 = 1 ∧ (∀ s, 0 ≤ f s) ∧ (∀ s, 0 ∈ s → f s = 0) ∧
  ∀ s : Multiset ℕ, 0 ∉ s →
    f s = f (1 ::ₘ s) + (s.map fun i => f ((i + 1) ::ₘ s.erase i)).sum

/-- §1.3. An EPPF specifies one law. -/
theorem existsUnique_of_eppf {f : Multiset ℕ → ℝ} (hf : IsEPPF f) :
    ∃! μ : Measure Part, IsProbabilityMeasure μ ∧ Invariant μ ∧ HasEPPF μ f := by
  sorry

/-- §1.3. Conversely, recover the EPPF, including its values on null orbits. -/
theorem invariant_iff_eppf (μ : Measure Part) [IsProbabilityMeasure μ] :
    Invariant μ ↔ ∃! f, IsEPPF f ∧ HasEPPF μ f := by
  sorry

/-- §1.4. The orbit size is Mathlib's multiset Bell coefficient. -/
theorem card_sizes {n : ℕ} (s : Multiset ℕ) (hs : s.sum = n) (hp : 0 ∉ s) :
    Nat.card {p : PartN n // sizes p = s} = s.bell := by
  sorry

/-- §1.4. Probability of the whole orbit. -/
theorem sizes_law {μ : Measure Part} [IsProbabilityMeasure μ] {f : Multiset ℕ → ℝ}
    (h : HasEPPF μ f) (hf : IsEPPF f) {n : ℕ} (s : Multiset ℕ) (hs : s.sum = n) (hp : 0 ∉ s) :
    μ.real {p | sizes (restrictPart n p) = s} = s.bell * f s := by
  sorry

/-! ## Layer 2. Paintboxes and Kingman’s representation -/

/-- The ranked simplex including dust. -/
abbrev Mass := {s : ℕ → ℝ // Antitone s ∧ (∀ i, 0 ≤ s i) ∧
  ∀ n : ℕ, ∑ i ∈ Finset.range n, s i ≤ 1}

/-- Residual probability of a fresh singleton. -/
def dust (s : Mass) : ℝ := 1 - ∑' i, s.val i

/-- The k-th largest mass, with repetitions and zero padding. -/
def orderStat (w : ℕ → ℝ) (k : ℕ) : ℝ :=
  (Measure.decreasingRearrangement Measure.count (fun i => ENNReal.ofReal (w i)) k).toReal

def Subprob (w : ℕ → ℝ) : Prop :=
  (∀ i, 0 ≤ w i) ∧ ∀ n : ℕ, ∑ i ∈ Finset.range n, w i ≤ 1

/-- Extend ranking by zero outside its domain. The second guard is discharged in §2.1. -/
def rankMass (w : ℕ → ℝ) : Mass :=
  if h : Subprob w ∧ Antitone (orderStat w) ∧ Subprob (orderStat w) then
    ⟨orderStat w, h.2⟩
  else ⟨fun _ => 0, antitone_const, fun _ => le_rfl, by simp⟩

/-- §2.1. Sorting preserves positive multiplicities and total mass. -/
theorem rankMass_spec {w : ℕ → ℝ} (h : Subprob w) :
    (rankMass w).val = orderStat w ∧ (∑' i, (rankMass w).val i) = ∑' i, w i ∧
    ∀ (k : ℕ) (t : ℝ), 0 < t → (t < (rankMass w).val k ↔ k < {i | t < w i}.ncard) := by
  sorry

/-- §2.1. The input carries the product σ-algebra. -/
theorem measurable_rankMass : Measurable rankMass := by
  sorry

/-- Independent uniform draws. -/
def uniforms : Measure (ℕ → ℝ) :=
  Measure.infinitePi fun _ : ℕ => volume.restrict (Set.Ico (0 : ℝ) 1)

/-- An interval colour or a fresh singleton labelled by the draw's index. -/
def colour (s : Mass) (u : ℕ → ℝ) (i : ℕ) : ℕ ⊕ ℕ :=
  if h : ∃ k : ℕ, u i ∈ Set.Ico (∑ j ∈ Finset.range k, s.val j)
      (∑ j ∈ Finset.range (k + 1), s.val j) then
    Sum.inl (Nat.find h)
  else Sum.inr i

def paintbox (s : Mass) : Measure Part :=
  uniforms.map fun u => Setoid.ker (colour s u)

/-- Also used with infinite intensities in Layer 4. -/
def mixture (ν : Measure Mass) : Measure Part := ν.bind paintbox

/-- Each ordinary colour is used once at most. Only singleton blocks can be dust. -/
def ValidColours {n : ℕ} (p : PartN n) (f : (blocks p).parts → Option ℕ) : Prop :=
  (∀ B, f B = none → B.val.card = 1) ∧ Set.InjOn f {B | f B ≠ none}

/-- §2.1. The paintbox is an exchangeable probability kernel. -/
theorem paintbox_kernel :
    Measurable paintbox ∧ ∀ s, IsProbabilityMeasure (paintbox s) ∧ Invariant (paintbox s) := by
  sorry

/-- §2.1. Sum over admissible assignments, including diffuse draws. -/
theorem paintbox_cylinder (s : Mass) {n : ℕ} (p : PartN n) :
    paintbox s (cylinder p) =
      ∑' f : {f // ValidColours p f}, ∏ B : (blocks p).parts,
        ENNReal.ofReal (match f.val B with
          | none => dust s
          | some i => s.val i ^ B.val.card) := by
  sorry

/-- Proportion of labels below n equivalent to i. -/
def proportion (p : Part) (i n : ℕ) : ℝ :=
  ((Finset.range n).filter (p.r i)).card / (n : ℝ)

/-- The block frequency, with value zero when the limit does not exist. -/
def blockFreq (p : Part) (i : ℕ) : ℝ :=
  if ∃ t : ℝ, Tendsto (proportion p i) atTop (𝓝 t) then limUnder atTop (proportion p i) else 0

def HasFrequencies (p : Part) : Prop :=
  ∀ i, Tendsto (proportion p i) atTop (𝓝 (blockFreq p i))

/-- Count a block only at its least label. -/
def once (p : Part) (w : ℕ → ℝ) (i : ℕ) : ℝ :=
  if ∀ j < i, ¬ p.r i j then w i else 0

def ranked (p : Part) : Mass :=
  if HasFrequencies p then rankMass (once p (blockFreq p)) else rankMass 0

def empirical (p : Part) (n : ℕ) : Mass :=
  rankMass (once p (fun i => proportion p i n))

def singletons (p : Part) (n : ℕ) : ℝ :=
  ((sizes (restrictPart n p)).count 1 : ℝ) / n

/-- §2.2. Recovery uses measurable statistics of the observed partition. -/
theorem measurable_frequencies :
    MeasurableSet {p | HasFrequencies p} ∧ Measurable blockFreq ∧ Measurable ranked := by
  sorry

/-- §2.2. Almost sure conclusions that pass to probability mixtures. -/
def Recovers (p : Part) (s : Mass) : Prop :=
  HasFrequencies p ∧ ranked p = s ∧
  (∀ i, blockFreq p i = 0 ↔ ∀ j, p.r i j → j = i) ∧
  Tendsto (empirical p) atTop (𝓝 s) ∧ Tendsto (singletons p) atTop (𝓝 (dust s))

/-- §2.2. Recover the deterministic parameter. -/
theorem paintbox_recovers (s : Mass) : ∀ᵐ p ∂paintbox s, Recovers p s := by
  sorry

/-- §2.3. Kingman's representation with a unique mixing probability. -/
theorem kingman (μ : Measure Part) [IsProbabilityMeasure μ] :
    Invariant μ ↔ ∃! ν : Measure Mass, IsProbabilityMeasure ν ∧ mixture ν = μ := by
  sorry

/-- §2.3. The joint law, including a version of the conditional law given ranked frequencies. -/
theorem kingman_joint {μ : Measure Part} [IsProbabilityMeasure μ] (h : Invariant μ) :
    (∀ᵐ p ∂μ, Recovers p (ranked p)) ∧ mixture (μ.map ranked) = μ ∧
    ∀ (A : Set Part) (B : Set Mass), MeasurableSet A → MeasurableSet B →
      μ (A ∩ ranked ⁻¹' B) = ∫⁻ s in B, paintbox s A ∂(μ.map ranked) := by
  sorry

/-- §2.4. Weak convergence of mixers is exactly convergence on every finite observation. -/
theorem tendsto_iff_cylinders (ν : ℕ → ProbabilityMeasure Mass) (ν₀ : ProbabilityMeasure Mass) :
    Tendsto ν atTop (𝓝 ν₀) ↔ ∀ (n : ℕ) (p : PartN n),
      Tendsto (fun m => mixture (ν m) (cylinder p)) atTop (𝓝 (mixture ν₀ (cylinder p))) := by
  sorry

/-! ## Layer 3. The two-parameter family -/

/-- §3.1. The probability of a labelled partition, including the empty one. -/
def restaurantEPPF (α θ : ℝ) (s : Multiset ℕ) : ℝ :=
  if 0 ∈ s then 0 else
    (∏ i ∈ Finset.range (s.card - 1), (θ + ((i : ℝ) + 1) * α)) *
      (s.map (fun m => (ascPochhammer ℝ (m - 1)).eval (1 - α))).prod /
      (ascPochhammer ℝ (s.sum - 1)).eval (θ + 1)

/-- §3.1. Probability of the specified next partition, zero off the extensions of p. -/
def seating (α θ : ℝ) {n : ℕ} (p : PartN n) (q : PartN (n + 1)) : ℝ :=
  if Setoid.comap Fin.castSucc q = p then
    if n = 0 then 1 else
      let m := (Finset.univ.filter fun i : Fin n => q.r i.castSucc (Fin.last n)).card
      (if m = 0 then θ + (sizes p).card * α else (m : ℝ) - α) / ((n : ℝ) + θ)
  else 0

/-- §3.1. The Chinese restaurant rule in joint probabilities. -/
def FollowsSeating (μ : Measure Part) (α θ : ℝ) : Prop :=
  ∀ {n : ℕ} (p : PartN n) (q : PartN (n + 1)),
    μ.real (cylinder p ∩ cylinder q) = μ.real (cylinder p) * seating α θ p q

/-- §3.1. The predictive rule characterizes the two-parameter EPPF. -/
theorem followsSeating_iff {α θ : ℝ} (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ)
    (μ : Measure Part) [IsProbabilityMeasure μ] :
    FollowsSeating μ α θ ↔ HasEPPF μ (restaurantEPPF α θ) := by
  sorry

/-- §3.1. Existence and uniqueness among all probability laws on partitions. -/
theorem existsUnique_restaurant {α θ : ℝ} (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) :
    ∃! μ : Measure Part, IsProbabilityMeasure μ ∧ FollowsSeating μ α θ := by
  sorry

/-- §3.2. The Ewens sampling formula for a given multiset of block sizes. -/
theorem ewens_sizes {θ : ℝ} (ht : 0 < θ) {μ : Measure Part} [IsProbabilityMeasure μ]
    (h : FollowsSeating μ 0 θ) (n : ℕ) (s : Multiset ℕ) (hs : s.sum = n) (hpos : 0 ∉ s) :
    μ.real {p | sizes (restrictPart n p) = s} =
      (n.factorial : ℝ) * θ ^ s.card / (ascPochhammer ℝ n).eval θ /
        (∏ j ∈ s.toFinset, (j : ℝ) ^ s.count j * ((s.count j).factorial : ℝ)) := by
  sorry

/-- §3.2. Probability generating polynomial of the number of blocks. -/
theorem ewens_blockCount_pgf {θ : ℝ} (ht : 0 < θ) {μ : Measure Part} [IsProbabilityMeasure μ]
    (h : FollowsSeating μ 0 θ) (n : ℕ) (z : ℝ) :
    (∫ p, z ^ (sizes (restrictPart n p)).card ∂μ) =
      (ascPochhammer ℝ n).eval (θ * z) / (ascPochhammer ℝ n).eval θ := by
  sorry

/-- §3.2. The cycle partition of a permutation weighted by θ per cycle, fixed points included. -/
theorem ewens_cycles {θ : ℝ} (ht : 0 < θ) {μ : Measure Part} [IsProbabilityMeasure μ]
    (h : FollowsSeating μ 0 θ) {n : ℕ} (p : PartN n) :
    μ.real (cylinder p) =
      (∑ σ : Equiv.Perm (Fin n) with Equiv.Perm.SameCycle.setoid σ = p,
        θ ^ TauCeti.orbitCount σ) / (ascPochhammer ℝ n).eval θ := by
  sorry

/-- §3.3. Delete the block of zero and enumerate the complement in increasing order.
Mathlib's nth uses zero for missing indices. -/
@[instance_reducible] def deleteFirst (p : Part) : Part :=
  Setoid.comap (Nat.nth fun i => ¬ p.r 0 i) p

/-- §3.3. Asymptotic frequencies in order of least labels, padded by zeros. -/
def discovery (p : Part) (j : ℕ) : ℝ :=
  if h : ∃ i : ℕ, (∀ l < i, ¬ p.r l i) ∧ (sizes (restrictPart i p)).card = j then
    blockFreq p (Nat.find h)
  else 0

/-- §3.3. Repeated deletion gives the initial frequency in each remaining partition. -/
def breaks (p : Part) (j : ℕ) : ℝ := blockFreq (deleteFirst^[j] p) 0

/-- §3.3. Independent beta fractions, with zero-based indices. -/
def betaFactors (α θ : ℝ) : Measure (ℕ → ℝ) :=
  Measure.infinitePi fun j : ℕ => betaMeasure (1 - α) (θ + ((j : ℝ) + 1) * α)

/-- §3.3. Multiply each fraction by the mass remaining before its break. -/
def stickBreaking (w : ℕ → ℝ) (j : ℕ) : ℝ :=
  w j * ∏ i ∈ Finset.range j, (1 - w i)

/-- §3.3. The Griffiths–Engen–McCloskey law in order of discovery. -/
def gem (α θ : ℝ) : Measure (ℕ → ℝ) := (betaFactors α θ).map stickBreaking

/-- §3.3. The Poisson–Dirichlet law on ranked masses. -/
def poissonDirichlet (α θ : ℝ) : Measure Mass := (gem α θ).map rankMass

/-- §3.3. The first frequency is independent of the relabelled remainder. -/
theorem deleteFirst_law {α θ : ℝ} (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ)
    {μ ν : Measure Part} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (h : FollowsSeating μ α θ) (h' : FollowsSeating ν α (θ + α)) :
    μ.map (fun p => (blockFreq p 0, deleteFirst p)) =
      (betaMeasure (1 - α) (θ + α)).prod ν := by
  sorry

/-- §3.3. The independent breaks realize discovery frequencies on the same partition. -/
theorem discovery_law {α θ : ℝ} (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ)
    {μ : Measure Part} [IsProbabilityMeasure μ] (h : FollowsSeating μ α θ) :
    μ.map breaks = betaFactors α θ ∧
    (∀ᵐ p ∂μ, discovery p = stickBreaking (breaks p)) ∧ μ.map discovery = gem α θ := by
  sorry

/-- §3.3. Every GEM mass is positive and the masses exhaust the unit interval. -/
theorem gem_full_mass {α θ : ℝ} (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ) :
    ∀ᵐ x ∂gem α θ, (∀ j, 0 < x j) ∧ HasSum x 1 := by
  sorry

/-- §3.3. The unique mixing law is Poisson–Dirichlet and has no dust. -/
theorem restaurant_paintbox {α θ : ℝ} (ha : 0 ≤ α) (ha' : α < 1) (ht : -α < θ)
    {μ : Measure Part} [IsProbabilityMeasure μ] (h : FollowsSeating μ α θ) :
    μ.map ranked = poissonDirichlet α θ ∧ mixture (poissonDirichlet α θ) = μ ∧
    (∀ᵐ s ∂poissonDirichlet α θ, dust s = 0) := by
  sorry

/-! ## Layer 4. Exchangeable dislocation measures -/

/-- The finite observation is nontrivial. -/
def separated (n : ℕ) : Set Part := {p | restrictPart n p ≠ ⊤}

def rate (κ : Measure Part) (n : ℕ) : ℝ≥0∞ := κ (separated n)

def IsDislocation (κ : Measure Part) : Prop :=
  Invariant κ ∧ κ {⊤} = 0 ∧ ∀ n : ℕ, rate κ n < ⊤

/-- §4.1. Extend only the nontrivial cylinders. Values at the trivial partition are ignored. -/
theorem existsUnique_dislocation (a : ∀ n : ℕ, PartN n → ℝ≥0∞)
    (hf : ∀ (n : ℕ) (p : PartN n), p ≠ ⊤ → a n p < ⊤)
    (hs : ∀ (n : ℕ) (p : PartN n), p ≠ ⊤ → ∀ σ : Equiv.Perm (Fin n),
      a n (Setoid.comap σ p) = a n p)
    (hc : ∀ (n : ℕ) (p : PartN n), p ≠ ⊤ → CoherentAt a p) :
    ∃! κ : Measure Part, IsDislocation κ ∧
      ∀ (n : ℕ) (p : PartN n), p ≠ ⊤ → κ (cylinder p) = a n p := by
  sorry

/-- Delete a finite prefix, preserving the order of the rest. -/
@[instance_reducible] def shift (n : ℕ) (p : Part) : Part :=
  Setoid.comap (fun i : ℕ => n + i) p

/-- The parameter of the one-block paintbox. -/
def unitMass : Mass := rankMass (Pi.single 0 1)

/-- The image away from the trivial paintbox, including any all-dust atom. -/
def intensity (κ : Measure Part) : Measure Mass := (κ.map ranked).restrict {unitMass}ᶜ

/-- §4.2. The finite tail laws have Kingman's representation. -/
theorem shift_mixture {κ : Measure Part} (h : IsDislocation κ) (n : ℕ) :
    (κ.restrict (separated n)).map (shift n) = mixture ((κ.restrict (separated n)).map ranked) := by
  sorry

/-- §4.2. Recover the frequencies and control the intensity by the pair separation rate. -/
theorem intensity_bound {κ : Measure Part} (h : IsDislocation κ) :
    (∀ᵐ p ∂κ, HasFrequencies p) ∧
    (∫⁻ s, ENNReal.ofReal (1 - s.val 0) ∂(intensity κ)) ≤ rate κ 2 := by
  sorry

/-- Detach one specified label. -/
@[instance_reducible] def isolate (i : ℕ) : Part := Setoid.ker fun j : ℕ => decide (i = j)

def erosion : Measure Part := Measure.sum fun i : ℕ => Measure.dirac (isolate i)

def Admissible (c : ℝ) (ν : Measure Mass) : Prop :=
  0 ≤ c ∧ ν {unitMass} = 0 ∧ (∫⁻ s, ENNReal.ofReal (1 - s.val 0) ∂ν) < ⊤

def dislocation (c : ℝ) (ν : Measure Mass) : Measure Part :=
  ENNReal.ofReal c • erosion + mixture ν

/-- §4.3. Bertoin's decomposition, allowing the zero measure. -/
theorem bertoin (κ : Measure Part) :
    IsDislocation κ ↔ ∃! z : ℝ × Measure Mass, Admissible z.1 z.2 ∧ dislocation z.1 z.2 = κ := by
  sorry

/-- §4.3. Both parameters can be read off the measure. -/
theorem dislocation_recovery {c : ℝ} {ν : Measure Mass} (ha : Admissible c ν) :
    intensity (dislocation c ν) = ν ∧
      ∀ i, dislocation c ν {isolate i} = ENNReal.ofReal c := by
  sorry

/-- §4.3. Two or more labels. At sizes zero and one the rate is zero. -/
theorem rate_dislocation {c : ℝ} {ν : Measure Mass} (ha : Admissible c ν)
    {n : ℕ} (hn : 2 ≤ n) :
    rate (dislocation c ν) n = n * ENNReal.ofReal c +
      ∫⁻ s, ENNReal.ofReal (1 - ∑' i, s.val i ^ n) ∂ν := by
  sorry

/-! ## Layer 5. Sampling-consistent Markov branching rules -/

open TauCetiRoadmap.MarkovBranchingTrees

/-- Probability of the specified root blocks in the uniformly labelled tree, for n ≥ 2. -/
def rootAtom (T : ℕ → Measure Tree) {n : ℕ} (p : PartN n) : ℝ≥0∞ :=
  labelled T n {C | rootBlocks C = (blocks p).parts}

/-- For n ≥ 2, the last label is the singleton child of a binary root. -/
def collapseProb (q : ℕ → Measure Split) (n : ℕ) : ℝ≥0∞ :=
  q (n + 1) {{n, 1}} / (n + 1 : ℝ≥0∞)

/-- §5.1. The split deletion test is equivalent to the labelled restriction equation. -/
theorem deletedSplit_iff_rootAtom {q : ℕ → Measure Split} {T : ℕ → Measure Tree}
    (h : IsFamily .leaves allSizes q T) (hu : ∀ n : ℕ, 0 < n → q n {{n}} = 0)
    {n : ℕ} (hn : 2 ≤ n) :
    deletedSplit q n = q n ↔ ∀ p : PartN n, p ≠ ⊤ →
      (1 - collapseProb q n) * rootAtom T p =
        ∑' r : {r : PartN (n + 1) // Setoid.comap Fin.castSucc r = p}, rootAtom T r.val := by
  sorry

/-- First split sizes from the nontrivial restrictions of a dislocation measure. -/
def splitLaw (κ : Measure Part) : ℕ → Measure Split
  | 0 => 0
  | 1 => Measure.dirac 0
  | n + 2 => (rate κ (n + 2))⁻¹ •
      (κ.restrict {p | restrictPart (n + 2) p ≠ ⊤}).map (fun p => sizes (restrictPart (n + 2) p))

/-- §5.2. Every nonzero dislocation gives a valid rule and a consistent tree family. -/
theorem splitLaw_family {κ : Measure Part} (hκ : IsDislocation κ) (hne : κ ≠ 0) :
    (∀ n : ℕ, 0 < n → splitLaw κ n {{n}} = 0) ∧
    ∃ T : ℕ → Measure Tree, IsFamily .leaves allSizes (splitLaw κ) T ∧ SamplingConsistent T := by
  sorry

/-- §5.2. The rates follow from deletion and the labelled atoms recover the cylinders. -/
theorem rate_and_cylinder_of_splitLaw {κ : Measure Part} (hκ : IsDislocation κ)
    {T : ℕ → Measure Tree} (h : IsFamily .leaves allSizes (splitLaw κ) T)
    {n : ℕ} (hn : 2 ≤ n) :
    rate κ (n + 1) = rate κ n / (1 - collapseProb (splitLaw κ) n) ∧
    ∀ p : PartN n, p ≠ ⊤ → κ (cylinder p) = rate κ n * rootAtom T p := by
  sorry

/-- §5.2. Fix the scale by giving unit mass to separation of labels zero and one. -/
theorem samplingConsistent_iff_dislocation {q : ℕ → Measure Split} {T : ℕ → Measure Tree}
    (h : IsFamily .leaves allSizes q T) (hu : ∀ n : ℕ, 0 < n → q n {{n}} = 0) :
    SamplingConsistent T ↔ ∃! κ : Measure Part,
      IsDislocation κ ∧ rate κ 2 = 1 ∧ Set.EqOn q (splitLaw κ) allSizes := by
  sorry

/-- §5.3. Erosion contributes once per label, the paintbox once per labelled partition. -/
theorem splitLaw_dislocation_apply {c : ℝ} {ν : Measure Mass} (ha : Admissible c ν)
    (hne : c ≠ 0 ∨ ν ≠ 0) {n : ℕ} (hn : 2 ≤ n) (p : PartN n) (hp : p ≠ ⊤) :
    splitLaw (dislocation c ν) n {sizes p} =
      ((if sizes p = {n - 1, 1} then n * ENNReal.ofReal c else 0) +
        (Nat.card {r : PartN n // sizes r = sizes p} : ℝ≥0∞) *
          (∫⁻ s, paintbox s (cylinder p) ∂ν)) / rate (dislocation c ν) n := by
  sorry

/-- §5.3. Unique normalized erosion coefficient and paintbox intensity. -/
theorem samplingConsistent_iff_erosion_paintbox {q : ℕ → Measure Split} {T : ℕ → Measure Tree}
    (h : IsFamily .leaves allSizes q T) (hu : ∀ n : ℕ, 0 < n → q n {{n}} = 0) :
    SamplingConsistent T ↔ ∃! z : ℝ × Measure Mass,
      Admissible z.1 z.2 ∧ rate (dislocation z.1 z.2) 2 = 1 ∧
        Set.EqOn q (splitLaw (dislocation z.1 z.2)) allSizes := by
  sorry

/-- §5.3. Equal rules identify nonzero parameters up to common positive scaling. -/
theorem splitLaw_eq_iff_scale {c d : ℝ} {ν μ : Measure Mass}
    (ha : Admissible c ν) (hb : Admissible d μ) (hc : c ≠ 0 ∨ ν ≠ 0) (hd : d ≠ 0 ∨ μ ≠ 0) :
    Set.EqOn (splitLaw (dislocation c ν)) (splitLaw (dislocation d μ)) allSizes ↔
      ∃ a : ℝ, 0 < a ∧ d = a * c ∧ μ = ENNReal.ofReal a • ν := by
  sorry

end TauCetiRoadmap.ExchangeablePartitions
