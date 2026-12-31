module

public import Mathlib
public import TauCeti.Probability.DeFinetti
public import TauCeti.Probability.Moments.CompactDeterminacy
public import TauCeti.Probability.Moments.Determinacy
public import TauCeti.Probability.PointProcess.Poisson.Construction
public import TauCeti.Probability.PointProcess.Poisson.Independence
public import TauCeti.Probability.PointProcess.Poisson.Sampling.Counts
public import TauCeti.Probability.Process.SkorokhodSpace.Basic
public import TauCeti.Probability.LevyProcesses.PathLaw
public import TauCeti.Probability.InfinitelyDivisible.Exponent
public import TauCeti.Probability.InfinitelyDivisible.LaplaceExponent
public import TauCeti.MeasureTheory.Measure.ProjectiveLimit.StandardBorel
public import TauCeti.MeasureTheory.Measure.NNReal
public import TauCetiRoadmap.ExchangeablePartitions.Suggested
public import TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses.Suggested

/-!
# Self-similar fragmentations

**This file is not the roadmap.** The specification is in `README.md`. These are
suggested interfaces for its main targets. Theorems with `sorry` are targets.

The two roadmap imports keep the actual partition, paintbox, dislocation, tree
and Lamperti interfaces used in the comparisons. The path σ-algebra below
is the coordinate description of SkorokhodSpace §1.4. The separation matrix
carries the product σ-algebra. Law predicates include the support conditions.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology TauCeti
open scoped ENNReal NNReal Classical

namespace TauCetiRoadmap.SelfSimilarFragmentations

open ExchangeablePartitions
open scoped ExchangeablePartitions

/-! ## Layer 1. Paths and branching -/

/-- The first time each pair is apart, with infinity for pairs that stay together. -/
abbrev Traj := ℕ → ℕ → ℝ≥0∞

/-- Valid matrices include paths starting at arbitrary partitions. -/
def IsPath (w : Traj) : Prop :=
  (∀ i, w i i = ⊤) ∧ (∀ i j, w i j = w j i) ∧
  ∀ i j k, min (w i j) (w j k) ≤ w i k

/-- Use equality off the domain of equivalence relations. -/
@[instance_reducible] def asPart (r : ℕ → ℕ → Prop) : Part :=
  if h : Equivalence r then ⟨r, h⟩ else ⊥

/-- The state just after all separations at t. -/
@[instance_reducible] def atTime (w : Traj) (t : ℝ≥0) : Part :=
  asPart fun i j ↦ (t : ℝ≥0∞) < w i j

/-- Mass of the block containing label i. -/
def mass (w : Traj) (i : ℕ) (t : ℝ≥0) : ℝ := blockFreq (atTime w t) i

/-- Decreasing sequence of block masses at a time. -/
def masses (w : Traj) (t : ℝ≥0) : Mass := ranked (atTime w t)

/-- Frequencies at all times on one path. -/
def Regular (w : Traj) : Prop :=
  IsPath w ∧ (∀ t, HasFrequencies (atTime w t)) ∧
  (∀ i, IsCadlag (mass w i)) ∧ (∀ t i j, mass w i t = 0 → (atTime w t).r i j → i = j)

/-- Invariance of the entire array under joint relabelling. -/
def SymmetricLaw (P : Measure Traj) : Prop :=
  ∀ σ : Equiv.Perm ℕ, {i | σ i ≠ i}.Finite →
    P.map (fun w i j ↦ w (σ i) (σ j)) = P

/-- §1.1. Test the separation matrix by its countably many coordinates. -/
theorem measurable_path :
    MeasurableSet {w | IsPath w} ∧ Measurable (fun z : Traj × ℝ≥0 ↦ atTime z.1 z.2) ∧
    ∀ (w : Traj), IsPath w → ∀ t i j, ((atTime w t).r i j ↔ (t : ℝ≥0∞) < w i j) := by
  sorry

/-- §1.2. A single full-measure set suffices for every label and time. -/
theorem simultaneous {P : Measure Traj} [IsProbabilityMeasure P]
    (hs : SymmetricLaw P) (hw : ∀ᵐ w ∂P, IsPath w) :
    ∀ᵐ w ∂P, Regular w ∧ IsCadlag (masses w) := by
  sorry

/-- §1.2. A sampled pair has a positive common mass bound up to separation. -/
theorem pre_split_bound {P : Measure Traj} [IsProbabilityMeasure P]
    (hs : SymmetricLaw P) (hw : ∀ᵐ w ∂P, IsPath w) :
    ∀ᵐ w ∂P, ∀ i j, i ≠ j → ∃ b : ℝ, 0 < b ∧
      ∀ t : ℝ≥0, (t : ℝ≥0∞) < w i j → b ≤ mass w i t := by sorry

/-- Index the independent streams by the least labels of blocks. -/
def leader (p : Part) (i : ℕ) : ℕ := sInf {j | p.r i j}

/-- Independent copies restricted to the actual labels in each current block. -/
def restart (α : ℝ) (p : Part) (v : ℕ → Traj) : Traj := fun i j ↦
  if i = j then ⊤ else if p.r i j then
    ENNReal.ofReal (blockFreq p i ^ (-α)) * v (leader p i) i j
  else 0

/-- Reveal exact separations through a time, keeping ties at the horizon. -/
def observed (u : ℝ≥0∞) (r : ℕ → ℝ≥0∞) : ℕ → ℝ≥0∞ :=
  fun j ↦ if r j ≤ u then r j else ⊤

/-- Residual separation times. A label stopped at infinity stands alone. -/
def residual (w : Traj) (s : ℕ → ℝ≥0∞) : Traj :=
  fun i j ↦ if i = j then ⊤ else w i j - s i

/-- Countably many independent copies. -/
def copies {E : Type} [MeasurableSpace E] (P : Measure E) : Measure (ℕ → E) :=
  Measure.infinitePi fun _ ↦ P

/-- Branching at every deterministic time, including the whole observed past. -/
def Branches (α : ℝ) (P : Measure Traj) : Prop :=
  ∀ t : ℝ≥0, let past := fun w : Traj ↦ fun i ↦ observed t (w i)
    P.map (fun w ↦ (past w, residual w (fun _ ↦ t))) =
    (P.prod (copies P)).map (fun z ↦ (past z.1, restart α (atTime z.1 t) z.2))

/-- Standard law from one block. The all-time regularity follows from §1.2. -/
structure IsFrag (α : ℝ) (P : Measure Traj) : Prop where
  prob : IsProbabilityMeasure P
  symm : SymmetricLaw P
  paths : ∀ᵐ w ∂P, IsPath w ∧ atTime w 0 = ⊤
  branch : Branches α P

/-- Coordinate σ-algebra on the two càdlàg carriers used here. -/
local instance coordSpace (E : Type) [TopologicalSpace E] [MeasurableSpace E] :
    MeasurableSpace (Cadlag E) :=
  MeasurableSpace.comap (fun w : Cadlag E ↦ (w : ℝ≥0 → E)) inferInstance

/-- Every pair of indices occurs once in the rearrangement. -/
def pool (α : ℝ) (s : Mass) (u : ℝ≥0) (v : ℕ → Cadlag Mass) : Mass :=
  rankMass fun k ↦
    let i := k.unpair.1
    s.val i * (v i ((s.val i ^ α).toNNReal * u)).val k.unpair.2

/-- Multiplicative branching of ranked masses in the product topology. -/
def IsRanked (α : ℝ) (R : Measure (Cadlag Mass)) : Prop :=
  IsProbabilityMeasure R ∧ (∀ᵐ x ∂R, x 0 = unitMass) ∧
  ∀ t u : ℝ≥0, let past := fun x : Cadlag Mass ↦ fun s : Set.Iic t ↦ x s
    R.map (fun x ↦ (past x, x (t + u))) =
    (R.prod (copies R)).map (fun z ↦ (past z.1, pool α (z.1 t) u z.2))

/-- Ranked path, evaluated on regular trajectories with càdlàg ranked masses. -/
def project (w : Traj) : Cadlag Mass := Cadlag.ofFun (masses w)

variable {α c : ℝ} {ν : Measure Mass} {P : Measure Traj}

/-- §1.3. Projection including the path measurability assertion. -/
theorem ranked_frag (h : IsFrag α P) :
    AEMeasurable project P ∧ IsRanked α (P.map project) := by sorry

/-- §1.3. The law of ranked paths determines a unique exchangeable lift. -/
theorem ranked_lift {R : Measure (Cadlag Mass)} (h : IsRanked α R) :
    ∃! P : Measure Traj, IsFrag α P ∧ P.map project = R := by sorry

/-- §1.3. A label sees the positive boxes by size and the remaining dust at zero. -/
theorem size_bias (h : IsFrag α P) (t : ℝ≥0)
    (f : Mass × ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ w, f (masses w t, mass w 0 t) ∂P) =
      ∫⁻ w, (ENNReal.ofReal (dust (masses w t)) * f (masses w t, 0) +
        ∑' i, ENNReal.ofReal ((masses w t).val i) *
          f (masses w t, (masses w t).val i)) ∂P := by
  sorry

/-! ## Layer 2. Homogeneous rates and sampling -/

/-- Infinitesimal probabilities on the nontrivial cylinders. -/
def HasRates (P : Measure Traj) (κ : Measure Part) : Prop :=
  IsDislocation κ ∧ ∀ (n : ℕ) (p : PartN n), p ≠ ⊤ →
    Tendsto (fun t : ℝ≥0 ↦ (P {w | restrictPart n (atTime w t) = p}).toReal / (t : ℝ))
      (𝓝[>] 0) (𝓝 (κ (cylinder p)).toReal)

/-- A time, a partition mark and a stream indexed by a label. -/
abbrev Mark := ℝ≥0 × Part × ℕ

/-- Each stream has the full dislocation intensity. -/
def driving (κ : Measure Part) : Measure Mark :=
  nnvolume.prod (κ.prod Measure.count)

/-- The mark splits this pair in the block led by k just before t. -/
def splits (w : Traj) (i j : ℕ) (t : ℝ≥0) (z : Mark) : Prop :=
  z.1 = t ∧ (t : ℝ≥0∞) ≤ w i j ∧ ¬ z.2.1.r i j ∧
  z.2.2 = sInf {k | (t : ℝ≥0∞) ≤ w i k}

/-- Each finite separation, and only such a separation, is caused by an active mark. -/
def DrivenBy (N : Measure Mark) (w : Traj) : Prop :=
  IsPath w ∧ atTime w 0 = ⊤ ∧ ∀ i j, i ≠ j → ∀ t : ℝ≥0,
    (w i j = t ↔ N {z | splits w i j t z} ≠ 0)

variable {κ : Measure Part}

/-- §2.2. One measurable construction works on every finite restriction. -/
theorem poisson_construction (hκ : IsDislocation κ) :
    ∃ F : Measure Mark → Traj, Measurable F ∧
      ∀ L : Measure (Measure Mark), IsProbabilityMeasure L →
        TauCeti.Probability.IsPoissonRandomMeasure L id (driving κ) →
        (∀ᵐ N ∂L, DrivenBy N (F N) ∧ ∀ w, DrivenBy N w → w = F N) ∧
        IsFrag 0 (L.map F) ∧ HasRates (L.map F) κ := by sorry

/-- §2.3. Recover the intensity even when every restriction stays trivial. -/
theorem rates_of_homogeneous (h : IsFrag 0 P) :
    ∃! κ : Measure Part, HasRates P κ := by sorry

/-- §2.3. The homogeneous law is determined by all its rates. -/
theorem homogeneous_of_rates (hκ : IsDislocation κ) :
    ∃! P : Measure Traj, IsFrag 0 P ∧ HasRates P κ := by sorry

open MarkovBranchingTrees
open scoped MarkovBranchingTrees

/-- Distinct clusters observed, forgetting all holding times. -/
def sample (n : ℕ) (w : Traj) : Clusters n :=
  (Finset.univ.filter fun B : Finset (Fin n) ↦
    ∃ t : ℝ≥0, B ∈ (blocks (restrictPart n (atTime w t))).parts).val

/-- First separation in a finite prefix. -/
def firstSplit (n : ℕ) (w : Traj) : ℝ≥0∞ :=
  ⨅ i : Fin n, ⨅ j : Fin n, ⨅ (_ : i ≠ j), w i.val j.val

/-- §2.4. The first holding time and the first visible split are independent. -/
theorem first_split_law (h : IsFrag 0 P) (hr : HasRates P κ) (hne : κ ≠ 0)
    {n : ℕ} (hn : 2 ≤ n) (p : PartN n) (hp : p ≠ ⊤) (t : ℝ≥0) :
    P {w | (t : ℝ≥0∞) < firstSplit n w ∧ firstSplit n w < ⊤ ∧
        restrictPart n (atTime w (firstSplit n w).toNNReal) = p} =
      ENNReal.ofReal (Real.exp (-(rate κ n).toReal * t)) * (κ (cylinder p) / rate κ n) := by
  sorry

/-- §2.4. Identification with the labelled discrete branching law. -/
theorem sampled_genealogy (h : IsFrag 0 P) (hr : HasRates P κ) (hne : κ ≠ 0)
    {T : ℕ → Measure Tree} (hT : IsFamily .leaves allSizes (splitLaw κ) T)
    {n : ℕ} (hn : 0 < n) :
    AEMeasurable (sample n) P ∧ P.map (sample n) = labelled T n := by sorry

/-! ## Layer 3. Stopping lines -/

/-- A time for every ancestral line. -/
abbrev Line := Traj → ℕ → ℝ≥0∞

/-- Row stopping tests use the history of the individual block through t. -/
structure IsLine (P : Measure Traj) (L : Line) : Prop where
  measurable : Measurable L
  stops : ∀ (i : ℕ) (t : ℝ≥0), ∃ A : Set (ℕ → ℝ≥0∞), MeasurableSet A ∧
    ∀ᵐ w ∂P, (L w i ≤ t ↔ observed t (w i) ∈ A)
  agrees : ∀ᵐ w ∂P, ∀ i j, L w i < w i j → L w j = L w i

/-- Blocks frozen by the line. An infinite stop exposes the whole row. -/
@[instance_reducible] def frozen (L : Line) (w : Traj) : Part :=
  atTime (residual w (L w)) 0

/-- Times and the observed rows generate the stopped past. -/
def stopped (L : Line) (w : Traj) : (ℕ → ℝ≥0∞) × Traj :=
  (L w, fun i ↦ observed (L w i) (w i))

/-- §3.1. The stopped blocks and the remaining separation times are compatible. -/
theorem frozen_spec (h : IsFrag α P) {L : Line} (hl : IsLine P L) :
    ∀ᵐ w ∂P, IsPath (residual w (L w)) ∧ HasFrequencies (frozen L w) ∧
      ∀ i j, ((frozen L w).r i j ↔ i = j ∨ L w i < w i j) := by sorry

/-- Use rational observations to extend threshold times measurably off the regular paths. -/
def threshold (a : ℝ) : Line := fun w i ↦
  ⨅ m : ℕ, ⨅ n : ℕ, ⨅ (_ : mass w i (m / ((n : ℝ≥0) + 1)) ≤ a),
    ((m / ((n : ℝ≥0) + 1) : ℝ≥0) : ℝ≥0∞)

/-- §3.1. A mass barrier defines a stopping line including at zero. -/
theorem threshold_line (h : IsFrag α P) {a : ℝ} (ha : a ∈ Set.Icc (0 : ℝ) 1) :
    IsLine P (threshold a) ∧
    ∀ᵐ w ∂P, ∀ i (t : ℝ≥0), (threshold a w i ≤ t ↔ mass w i t ≤ a) := by sorry

/-- §3.2. Restart all blocks independently, keeping their stopped histories. -/
theorem extended_branching (h : IsFrag α P) {L : Line} (hl : IsLine P L) :
    P.map (fun w ↦ (stopped L w, residual w (L w))) =
      (P.prod (copies P)).map (fun z ↦
        (stopped L z.1, restart α (frozen L z.1) z.2)) := by sorry

/-! ## Layer 4. Blockwise clocks and classification -/

/-- Integrate along a single label with the same zero-state convention as the scalar clock. -/
def elapsed (β : ℝ) (w : Traj) (i : ℕ) (u : ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ s in {s : ℝ≥0 | (s : ℝ≥0∞) < u},
    PositiveSelfSimilarMarkovProcesses.weight (-β) (mass w i s) ∂nnvolume

/-- Strict inverse, including infinity on a terminal plateau. -/
def clockLine (β : ℝ) (t : ℝ≥0) : Line := fun w i ↦
  ⨅ u : ℝ≥0, ⨅ (_ : (t : ℝ≥0∞) < elapsed β w i u), (u : ℝ≥0∞)

/-- Separation times in the new units. -/
def timeChange (β : ℝ) (w : Traj) : Traj :=
  fun i j ↦ if i = j then ⊤ else elapsed β w i (w i j)

/-- §4.1. Matrix formula, stopping line and strict inverse describe the same partition. -/
theorem clock_line (h : IsFrag α P) (β : ℝ) (t : ℝ≥0) :
    IsLine P (clockLine β t) ∧
    ∀ᵐ w ∂P, atTime (timeChange β w) t = frozen (clockLine β t) w := by sorry

/-- §4.1. Evaluation along every block, with zero at a saturated clock. -/
theorem timeChange_mass {w : Traj} (hw : Regular w) (β : ℝ) (i : ℕ) (t : ℝ≥0) :
    mass (timeChange β w) i t =
      if clockLine β t w i < ⊤ then mass w i (clockLine β t w i).toNNReal else 0 := by
  sorry

/-- §4.1. Simultaneous pathwise composition and recovery. -/
theorem timeChange_add {w : Traj} (hw : Regular w) (β δ : ℝ) :
    Regular (timeChange β w) ∧ timeChange 0 w = w ∧
    timeChange δ (timeChange β w) = timeChange (β + δ) w := by sorry

/-- §4.1. The matrix integrals are jointly measurable in power and path. -/
theorem timeChange_measurable : Measurable (fun z : ℝ × Traj ↦ timeChange z.1 z.2) := by
  sorry

/-- §4.2. Shifting the index. -/
theorem timeChange_frag (h : IsFrag α P) (β : ℝ) :
    IsFrag (α + β) (P.map (timeChange β)) := by sorry

/-- Homogeneous rates after undoing the index. -/
def HasCharacteristics (α c : ℝ) (ν : Measure Mass) (P : Measure Traj) : Prop :=
  IsFrag α P ∧ Admissible c ν ∧ HasRates (P.map (timeChange (-α))) (dislocation c ν)

/-- §4.3. Construct the standard law at every prescribed index. -/
theorem existsUnique_frag (α : ℝ) (ha : Admissible c ν) :
    ∃! P : Measure Traj, HasCharacteristics α c ν P := by sorry

/-- §4.3. At a fixed index the law determines the two characteristics. -/
theorem existsUnique_characteristics (h : IsFrag α P) :
    ∃! z : ℝ × Measure Mass, HasCharacteristics α z.1 z.2 P := by sorry

/-- §4.3. The unweighted hierarchy seen by finitely many labels survives the time change. -/
theorem sampled_all_indices (h : HasCharacteristics α c ν P) (hne : (c, ν) ≠ (0, 0))
    {T : ℕ → Measure Tree} (hT : IsFamily .leaves allSizes (splitLaw (dislocation c ν)) T)
    {n : ℕ} (hn : 0 < n) :
    AEMeasurable (sample n) P ∧ P.map (sample n) = labelled T n := by sorry

/-! ## Layer 5. The tagged fragment -/

/-- Laplace exponent with killing included. -/
def phi (c : ℝ) (ν : Measure Mass) (q : ℝ) : ℝ :=
  c * (q + 1) + ∫ s, (1 - ∑' i, s.val i ^ (q + 1)) ∂ν

/-- Intensity of the positive jumps of the negative log mass before killing. -/
def tagJumps (ν : Measure Mass) : Measure ℝ :=
  ν.bind fun s ↦ Measure.sum fun i : ℕ ↦
    if 0 < s.val i ∧ s.val i < 1 then
      ENNReal.ofReal (s.val i) • Measure.dirac (-Real.log (s.val i))
    else 0

/-- The Lamperti driver is the negative of the unkilled subordinator. -/
def IsDriver (c : ℝ) (ν : Measure Mass) (Q : Measure (Cadlag ℝ)) : Prop :=
  IsLevyProcess (fun t (z : Cadlag ℝ) ↦ z t) Q ∧
  (∀ᵐ z ∂Q, Antitone (fun t : ℝ≥0 ↦ z t)) ∧
  ∃ T : LevyTriplet, HasLevyTriplet (Q.map (fun z : Cadlag ℝ ↦ -z 1)) T ∧
    T.gaussVar = 0 ∧ T.levyMeasure = tagJumps ν ∧
    T.drift = c + ∫ x in Set.Ioc (0 : ℝ) 1, x ∂tagJumps ν

/-- The path of label zero, including any terminal jump to zero. -/
def tag (w : Traj) : Cadlag ℝ := Cadlag.ofFun (mass w 0)

/-- Last separation of label zero from another label. -/
def tagLife (w : Traj) : ℝ≥0∞ := ⨆ j : ℕ, ⨆ (_ : j ≠ 0), w 0 j

/-- §5.1. Finiteness of the exponent, killing and comparison to sample rates. -/
theorem exponent_spec (ha : Admissible c ν) :
    (∀ q : ℝ, 0 ≤ q → Integrable (fun s : Mass ↦ 1 - ∑' i, s.val i ^ (q + 1)) ν) ∧
    phi c ν 0 = c + (∫ s, dust s ∂ν) ∧
    ((c, ν) ≠ (0, 0) → ∀ q : ℝ, 0 < q → 0 < phi c ν q) ∧
    (∀ n : ℕ, 2 ≤ n →
      ENNReal.ofReal (phi c ν ((n : ℝ) - 1)) = rate (dislocation c ν) n) := by
  sorry

/-- §5.1. Compensation for the pin's truncation and the extra killing rate. -/
theorem tag_triplet (ha : Admissible c ν) :
    ∃ T : LevyTriplet, T.gaussVar = 0 ∧ T.levyMeasure = tagJumps ν ∧
      (∫⁻ x, ENNReal.ofReal (min 1 x) ∂T.levyMeasure) < ⊤ ∧
      T.drift = c + (∫ x in Set.Ioc (0 : ℝ) 1, x ∂T.levyMeasure) ∧
      ∀ q : ℝ, 0 ≤ q → phi c ν q = phi c ν 0 + laplaceExponent T q := by sorry

/-- §5.1. The nonpositive driver is unique in law. -/
theorem driver_existsUnique (ha : Admissible c ν) :
    ∃! Q : Measure (Cadlag ℝ), IsDriver c ν Q := by sorry

/-- §5.1. Multiplicative restart given the full partition past. -/
theorem tag_restart (h : IsFrag 0 P) (t : ℝ≥0) :
    let past := fun w : Traj ↦ fun i ↦ observed t (w i)
    P.map (fun w ↦ (past w, Cadlag.ofFun (fun u ↦ mass w 0 (t + u)))) =
      (P.prod P).map (fun z ↦ (past z.1,
        Cadlag.ofFun (fun u ↦ mass z.1 0 t * mass z.2 0 u))) := by sorry

/-- §5.1. The homogeneous tag has the law of a killed exponential of the driver. -/
theorem homogeneous_tag (h : HasCharacteristics 0 c ν P)
    {Q : Measure (Cadlag ℝ)} (hq : IsDriver c ν Q) :
    P.map tag = PositiveSelfSimilarMarkovProcesses.geoLaw Q (phi c ν 0).toNNReal 1 ∧
    ∀ q : ℝ, 0 ≤ q → ∀ t : ℝ≥0,
      (∫⁻ w, PositiveSelfSimilarMarkovProcesses.weight q (mass w 0 t) ∂P) =
        ENNReal.ofReal (Real.exp (-(t : ℝ) * phi c ν q)) := by sorry

/-- §5.2. The power is the negative of the fragmentation index. -/
theorem tag_lamperti (h : HasCharacteristics α c ν P)
    {Q : Measure (Cadlag ℝ)} (hq : IsDriver c ν Q) :
    AEMeasurable tag P ∧
    P.map tag = PositiveSelfSimilarMarkovProcesses.lamperti (-α) Q (phi c ν 0).toNNReal 1 ∧
    P.map (fun w ↦ (tag w, tagLife w)) =
      (Q.prod (PositiveSelfSimilarMarkovProcesses.killLaw (phi c ν 0).toNNReal)).map
        (fun z ↦ (PositiveSelfSimilarMarkovProcesses.change (-α)
          (PositiveSelfSimilarMarkovProcesses.geom 1 z),
          PositiveSelfSimilarMarkovProcesses.exponential (-α) z.1 z.2)) ∧
    (∀ᵐ w ∂P, tagLife w = PositiveSelfSimilarMarkovProcesses.life (tag w)) := by sorry

/-- §5.3. All integer moments, including the empty product. -/
theorem tag_moments (h : HasCharacteristics α c ν P) (hα : α < 0)
    (hne : (c, ν) ≠ (0, 0)) (m : ℕ) :
    (∫⁻ w, tagLife w ^ m ∂P) =
      (m.factorial : ℝ≥0∞) /
        ∏ j ∈ Finset.range m, ENNReal.ofReal (phi c ν (-α * ((j : ℝ) + 1))) := by
  sorry

/-! ## Layer 6. Extinction -/

/-- The whole partition is dust from this time onwards. -/
def extinction (w : Traj) : ℝ≥0∞ := ⨆ i, ⨆ j, ⨆ (_ : i ≠ j), w i j

/-- §6.1. Simultaneous pathwise criteria for the last separation. -/
theorem dust_regular (h : IsFrag α P) :
    ∀ᵐ w ∂P, 0 < extinction w ∧ dust (masses w 0) = 0 ∧
      Monotone (fun t ↦ dust (masses w t)) ∧
      (∀ t, ContinuousWithinAt (fun u ↦ dust (masses w u)) (Set.Ici t) t) ∧
      ∀ t : ℝ≥0, (extinction w ≤ t ↔ atTime w t = ⊥) ∧
        (atTime w t = ⊥ ↔ (masses w t).val 0 = 0) ∧
        ((masses w t).val 0 = 0 ↔ dust (masses w t) = 1) := by sorry

/-- §6.1. The expected dust mass is the distribution function of one lifetime. -/
theorem dust_expected (h : IsFrag α P) (t : ℝ≥0) :
    (∫⁻ w, ENNReal.ofReal (dust (masses w t)) ∂P) = P {w | mass w 0 t = 0} ∧
    P {w | mass w 0 t = 0} = P {w | tagLife w ≤ t} := by sorry

/-- §6.1. At any positive time, absence of dust almost surely has a sharp criterion. -/
theorem no_dust_iff (h : HasCharacteristics α c ν P) {t : ℝ≥0} (ht : 0 < t) :
    (∀ᵐ w ∂P, dust (masses w t) = 0) ↔
      (c, ν) = (0, 0) ∨ (0 ≤ α ∧ c = 0 ∧ ∀ᵐ s ∂ν, dust s = 0) := by sorry

/-- Decay parameter from the two-label separation rate. -/
def decay (α c : ℝ) (ν : Measure Mass) : ℝ := min 1 (-α / 2) * phi c ν 1

/-- §6.2. Nonnegative moments control the full lifetime. -/
theorem extinction_moments (h : HasCharacteristics α c ν P) (hα : α < 0)
    (hne : (c, ν) ≠ (0, 0)) :
    0 < decay α c ν ∧ (∀ᵐ w ∂P, 0 < extinction w ∧ extinction w < ⊤) ∧
    ∀ m : ℕ, (∫⁻ w, extinction w ^ m ∂P) ≤
      (m.factorial : ℝ≥0∞) / ENNReal.ofReal (decay α c ν) ^ m := by sorry

/-- §6.2. Exponential tail bound at every nonnegative time. -/
theorem extinction_tail (h : HasCharacteristics α c ν P) (hα : α < 0)
    (hne : (c, ν) ≠ (0, 0)) (t : ℝ≥0) :
    P {w | (t : ℝ≥0∞) < extinction w} ≤
      2 * ENNReal.ofReal (Real.exp (-(decay α c ν) * t / 2)) := by sorry

end TauCetiRoadmap.SelfSimilarFragmentations
