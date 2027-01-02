import Mathlib
import TauCeti.Probability.Moments.Tilted.Basic
import TauCeti.Probability.RandomMeasure.Intensity
import TauCeti.MeasureTheory.Measure.IntegerValued.Enumeration.LocallyFinite
import TauCeti.Probability.Process.Filtration.Measurable
import TauCeti.Topology.Order.DecreasingRearrangement.Basic
import TauCeti.Probability.Moments.Determinacy
import TauCeti.Probability.Distributions.CompoundPoisson.Transforms
import TauCeti.Probability.InfinitelyDivisible.Exponent
import TauCeti.Probability.LevyProcesses.PathLaw
import TauCeti.Probability.Process.SkorokhodSpace.Basic
import TauCeti.MeasureTheory.Measure.NNReal
import TauCeti.MeasureTheory.MeasurableSpace.Option
import TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses.Suggested
import TauCetiRoadmap.BranchingRandomWalks.Suggested

/-!
# Growth-fragmentations

**This file is not the roadmap.** The README is definitive. These proposed signatures
illustrate the main targets. The README specifies the supporting API, proofs and checks.

The two roadmap imports keep the same absorbed path laws, Lamperti clock, occupied slots
and generation weights all the way to the population identities. The local coordinate
σ-algebra is the one used by PositiveSelfSimilarMarkovProcesses on Tau Ceti's actual paths.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set TauCeti
open scoped ENNReal NNReal Topology Classical

namespace TauCetiRoadmap.GrowthFragmentations

open PositiveSelfSimilarMarkovProcesses
open BranchingRandomWalks (Address Family Environment)

local instance coordSpace : MeasurableSpace (Cadlag ℝ) :=
  MeasurableSpace.comap (fun w : D ↦ (w : ℝ≥0 → ℝ)) inferInstance

/-- All potential addresses, with the zero path at unused addresses. -/
abbrev Cells := Address → D

/-- Single-cell laws indexed by initial size. -/
abbrev Laws := ℝ≥0 → Measure D

/-- Laws on the whole genealogy. -/
abbrev Systems := ℝ≥0 → Measure Cells

/-- A cell is absorbed or tends to zero, with the separation convention of the clock. -/
structure IsCell (P : Laws) : Prop extends Absorbed P where
  good : ∀ x, ∀ᵐ w ∂P x, Regular w ∧ Tendsto (fun s ↦ w s) atTop (𝓝 0)

/-- Downward jump size. Only times strictly inside the lifetime can give birth. -/
def loss (w : D) (s : ℝ≥0) : ℝ≥0 :=
  if 0 < s ∧ (s : ℝ≥0∞) < life w then
    (Function.leftLim (w : ℝ≥0 → ℝ) s - w s).toNNReal else 0

/-- Zero-based rank of a birth, later time first on ties. -/
def precede (w : D) (s : ℝ≥0) : Set ℝ≥0 :=
  {r | loss w s < loss w r ∨ (loss w s = loss w r ∧ s < r)}

/-- Age of the mother at birth of child j. Missing children and letter zero give infinity. -/
def age (w : D) (j : ℕ) : ℝ≥0∞ :=
  ⨅ s : ℝ≥0, ⨅ (_ : 0 < loss w s ∧ (precede w s).encard + 1 = (j : ℕ∞)),
    (s : ℝ≥0∞)

/-- Initial size of a daughter, zero for an unused slot. -/
def daughter (w : D) (j : ℕ) : ℝ≥0 :=
  if age w j < ⊤ then loss w (age w j).toNNReal else 0

/-- §1.1. Measurable enumeration including the absent slots. -/
theorem measurable_birth :
    Measurable (fun z : D × ℝ≥0 ↦ loss z.1 z.2) ∧
    Measurable age ∧ Measurable daughter := by sorry

/-- §1.1. Labels start at one with no gaps. Later births come first among equal losses. -/
theorem enumerate {w : D} {l : ℝ} (hw : Tendsto (fun s ↦ w s) atTop (𝓝 l)) :
    age w 0 = ⊤ ∧
    Set.BijOn (fun j ↦ (age w j).toNNReal) {j | age w j < ⊤} {s | 0 < loss w s} ∧
    (∀ i j : ℕ, 0 < i → i < j → daughter w j ≤ daughter w i) ∧
    (∀ i j : ℕ, 0 < i → i < j → age w j < ⊤ →
      age w i < ⊤ ∧ (daughter w i = daughter w j → age w j < age w i)) := by sorry

/-- Birth is the sum of the ages along the path from the root. -/
def birth (X : Cells) (u : Address) : ℝ≥0∞ :=
  ∑ i : Fin u.length, age (X (u.take i)) u[i]

/-- Assemble the root and the subtrees, including the empty zeroth subtree. -/
def graft (w : D) (Y : ℕ → Cells) : Cells
  | [] => w
  | j :: u => Y j u

/-- The branching recursion as an identity of probability laws. -/
structure IsSystem (P : Laws) (S : Systems) : Prop where
  measurable : Measurable S
  prob : ∀ x, IsProbabilityMeasure (S x)
  split : ∀ x (B : Set Cells), MeasurableSet B →
    S x B = ∫⁻ w, (Measure.infinitePi fun j : ℕ ↦ S (daughter w j)).map (graft w) B ∂P x

variable {P : Laws} {S : Systems} {x : ℝ≥0}

/-- §1.2. Existence and uniqueness include the laws at size zero. -/
theorem existsUnique_system (hP : IsCell P) : ∃! S, IsSystem P S := by sorry

/-- §1.2. All ages are measurable and every child starts at the corresponding loss. -/
theorem consistent (hP : IsCell P) (hS : IsSystem P S) (x : ℝ≥0) :
    Measurable birth ∧ ∀ᵐ X ∂S x, X [] 0 = (x : ℝ) ∧
      ∀ u j, X (u ++ [j]) 0 = (daughter (X u) j : ℝ) := by sorry

/-- Size in calendar time, with death excluded by absorption on valid paths. -/
def size (X : Cells) (t : ℝ≥0) (u : Address) : ℝ≥0 :=
  if birth X u ≤ (t : ℝ≥0∞) then (X u (t - (birth X u).toNNReal)).toNNReal else 0

/-- The ranked, zero-padded population. -/
def ranked (X : Cells) (t : ℝ≥0) : ℕ → ℝ :=
  decreasingRearrangement fun u ↦ (size X t u : ℝ)

/-- Test a population with a nonnegative function vanishing at zero. -/
def total (f : ℝ≥0 → ℝ≥0∞) (X : Cells) (t : ℝ≥0) : ℝ≥0∞ :=
  ∑' u : Address, f (size X t u)

/-- A single-cell bound paying for every daughter born by the observation time. -/
structure Excessive (P : Laws) (h : ℝ≥0 → ℝ≥0) : Prop where
  continuous : Continuous h
  zero : h 0 = 0
  away : ∀ ε : ℝ≥0, 0 < ε → ∃ c : ℝ≥0, 0 < c ∧ ∀ y, ε ≤ y → c ≤ h y
  budget : ∀ x t : ℝ≥0,
    (∫⁻ w, (↑(h (w t).toNNReal) : ℝ≥0∞) +
      (∑' j, if age w j ≤ (t : ℝ≥0∞) then (h (daughter w j) : ℝ≥0∞) else 0) ∂P x) ≤ h x

variable {h : ℝ≥0 → ℝ≥0}

/-- §2.1. At every fixed time the budget bounds the first moment. -/
theorem total_le (hP : IsCell P) (hS : IsSystem P S) (hh : Excessive P h) (x t : ℝ≥0) :
    (∫⁻ X, total (fun y ↦ h y) X t ∂S x) ≤ h x := by sorry

/-- One atom per live cell, with multiplicity. A zero mark forgets the generation. -/
def state (marked : Bool) (offset : ℕ) (X : Cells) (t : ℝ≥0) : Measure (ℝ≥0 × ℕ) :=
  Measure.sum fun u : Address ↦
    if 0 < size X t u then
      Measure.dirac (size X t u, if marked then offset + u.length else 0) else 0

/-- §2.1. Borel observations at a variable time. -/
theorem observable (m : Bool) :
    Measurable (fun z : Cells × ℝ≥0 ↦ size z.1 z.2) ∧
    Measurable (fun z : Cells × ℝ≥0 ↦ ranked z.1 z.2) ∧
    Measurable (fun z : Cells × ℝ≥0 ↦ state m 0 z.1 z.2) := by sorry

/-- Observations up to and including s. Global ranks of future jumps are invisible. -/
abbrev past (marked : Bool) (s : ℝ≥0) : MeasurableSpace Cells :=
  ⨆ t ≤ s, MeasurableSpace.comap (fun X ↦ state marked 0 X t) inferInstance

/-- Generations in an enumeration are marks on atoms, independent of the indices. -/
def superpose {ι : Type} [Countable ι] (marked : Bool) (offset : ι → ℕ)
    (Y : ι → Cells) (t : ℝ≥0) : Measure (ℝ≥0 × ℕ) :=
  Measure.sum fun i : ι ↦ state marked (offset i) (Y i) t

/-- Fresh systems indexed by the original addresses retain their original depths. -/
def pool (marked : Bool) (Y : Address → Cells) (t : ℝ≥0) : Measure (ℝ≥0 × ℕ) :=
  superpose marked (fun u : Address ↦ u.length) Y t

/-- Counting measures supported on live sizes, finite above each positive threshold. -/
abbrev Configuration := {μ : Measure (ℝ≥0 × ℕ) // μ.IsIntegerValued ∧
  μ {z | z.1 = 0} = 0 ∧ ∀ ε : ℝ≥0, 0 < ε → μ {z | ε ≤ z.1} < ∞}

/-- §2.2. The fresh law depends measurably on the configuration, in any enumeration. -/
theorem restart_kernel (hP : IsCell P) (hS : IsSystem P S) (m : Bool) :
    ∃ K : Kernel Configuration (ℝ≥0 → Measure (ℝ≥0 × ℕ)), IsMarkovKernel K ∧
      ∀ (c : Configuration) (ι : Type) [Countable ι] (y : ι → ℝ≥0) (g : ι → ℕ),
        c.val = (Measure.sum fun i ↦ if 0 < y i then Measure.dirac (y i, g i) else 0) →
        K c = (Measure.infinitePi fun i ↦ S (y i)).map (superpose m g) := by sorry

/-- §2.2. Conditional future on the product σ-algebra, with or without generation marks. -/
theorem temporal_branching (hP : IsCell P) (hS : IsSystem P S) (hh : Excessive P h)
    (marked : Bool) (x s : ℝ≥0) (A : Set Cells) (hA : MeasurableSet[past marked s] A)
    (B : Set (ℝ≥0 → Measure (ℝ≥0 × ℕ))) (hB : MeasurableSet B) :
    S x {X | X ∈ A ∧ (fun t ↦ state marked 0 X (s + t)) ∈ B} =
      ∫⁻ X in A, (Measure.infinitePi fun u ↦ S (size X s u)).map (pool marked) B ∂S x := by
  sorry

/-- §2.3. Simultaneous control of all populations, including exceptional times. -/
theorem nonexplosion (hP : IsCell P) (hS : IsSystem P S) (hh : Excessive P h) (x : ℝ≥0) :
    ∀ᵐ X ∂S x, (⨆ t, total (fun y ↦ h y) X t) < ⊤ ∧
      ∀ t, Tendsto (size X t) cofinite (𝓝 0) ∧ Tendsto (ranked X t) atTop (𝓝 0) := by sorry

/-- §2.3. Ranking preserves every positive atom, including ties. -/
theorem ranked_sum (X : Cells) (t : ℝ≥0) (ht : Tendsto (size X t) cofinite (𝓝 0))
    (f : ℝ≥0 → ℝ≥0∞) (hf : f 0 = 0) :
    (∑' i, f (ranked X t i).toNNReal) = total f X t := by sorry

/-! ## 3. The clock and the cumulant -/

/-- The time-one distribution of an unkilled log driver. -/
def unitLaw (Q : Measure D) : Measure ℝ := Q.map fun w ↦ w 1

/-- The triplet is that of the unkilled driver. At least one negative jump size is supported. -/
structure Driver (Q : Measure D) (T : LevyTriplet) : Prop where
  levy : IsLevyProcess (fun t (w : D) ↦ w t) Q
  triplet : HasLevyTriplet (unitLaw Q) T
  negative : 0 < T.levyMeasure (Iio 0)

/-- Include the homogeneous process without extending the positive-power correspondence. -/
def cells (a : ℝ) (Q : Measure D) (k : ℝ≥0) : Laws :=
  if a = 0 then geoLaw Q k else lamperti a Q k

/-- Daughter mass term, keeping a possibly divergent integral. -/
def daughters (T : LevyTriplet) (q : ℝ) : ℝ≥0∞ :=
  ∫⁻ y in Iio (0 : ℝ), weight q (1 - Real.exp y) ∂T.levyMeasure

/-- The domain used for real cumulant calculations. -/
structure FiniteAt (Q : Measure D) (T : LevyTriplet) (q : ℝ) : Prop where
  pos : 0 < q
  moment : Integrable (fun w : D ↦ Real.exp (q * w 1)) Q
  finite : daughters T q < ∞

/-- Real cumulant. Use only under FiniteAt. -/
def kappa (Q : Measure D) (T : LevyTriplet) (k : ℝ≥0) (q : ℝ) : ℝ :=
  psi Q k q + (daughters T q).toReal

/-- Nonnegative power on live cells, zero even for nonpositive powers at the cemetery. -/
def mass (q : ℝ) (X : Cells) (t : ℝ≥0) : ℝ≥0∞ := total (fun y ↦ weight q y) X t

variable {Q R : Measure D} {T : LevyTriplet} {k : ℝ≥0} {a b q θ : ℝ}

/-- §3.1. A strictly negative killed exponent ensures valid cell paths. -/
theorem isCell (hd : IsLevyProcess (fun t (w : D) ↦ w t) Q) (ha : 0 ≤ a)
    (hq : 0 < q) (hm : Integrable (fun w : D ↦ Real.exp (q * w 1)) Q)
    (hn : psi Q k q < 0) : IsCell (cells a Q k) ∧ Scales a (cells a Q k) := by sorry

/-- §3.1. Scaling the entire system preserves the addresses and rescales birth times. -/
theorem scale_system (hc : IsCell P) (hs : Scales a P) (hS : IsSystem P S)
    (x c : ℝ≥0) (hcpos : 0 < c) :
    (S x).map (fun X u ↦ scale a c (X u)) = S (c*x) ∧
    ∀ᵐ X ∂S x, ∀ u, birth (fun v ↦ scale a c (X v)) u =
      (↑(c ^ a) : ℝ≥0∞) * birth X u := by sorry

/-- §3.1. Change the clock of the entire genealogy. Birth ages are read on the new paths. -/
theorem change_system (hd : Driver Q T) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : IsCell (cells a Q k)) (hS : IsSystem (cells a Q k) S)
    {U : Systems} (hU : IsSystem (cells b Q k) U) (x : ℝ≥0) :
    (S x).map (fun X u ↦ change (b - a) (X u)) = U x ∧
    ∀ᵐ X ∂S x, ∀ u j, daughter (change (b - a) (X u)) j = daughter (X u) j := by sorry

/-- §3.2. Strict convexity between any two finite positive exponents. -/
theorem strict_chord (hd : Driver Q T) (k : ℝ≥0) (hq : FiniteAt Q T q)
    (ht : FiniteAt Q T θ) (hne : q ≠ θ) {r : ℝ} (hr : r ∈ Ioo 0 1) :
    FiniteAt Q T (r*q + (1-r)*θ) ∧
      kappa Q T k (r*q + (1-r)*θ) < r * kappa Q T k q + (1-r) * kappa Q T k θ := by sorry

/-- §3.3. Compensation for all births from one cell, before any real conversion. -/
theorem offspring_moment (hd : Driver Q T) (ha : 0 ≤ a)
    (hc : IsCell (cells a Q k)) (x : ℝ≥0) (hx : 0 < x)
    (hq : 0 < q) (hm : Integrable (fun w : D ↦ Real.exp (q * w 1)) Q) :
    (∫⁻ w, ∑' j, weight q (daughter w j) ∂cells a Q k x) =
      if psi Q k q < 0 then
        ENNReal.ofReal (-((x : ℝ) ^ q) / psi Q k q) * daughters T q else ⊤ := by sorry

/-- §3.3. Nonpositive cumulants supply the single-cell budget of §2.1. -/
theorem excessive_power (hd : Driver Q T) (ha : 0 ≤ a) (hq : FiniteAt Q T q)
    (hn : kappa Q T k q ≤ 0) :
    Excessive (cells a Q k) (fun y ↦ y ^ q) := by sorry

/-- Stopping as in SkorokhodSpace §1.5 on the coordinate path space. -/
def prefixAt (t : ℝ≥0) (w : D) : D := Cadlag.ofFun (fun s ↦ w (min s t))

/-- The mother's value and the birth values of daughters, read from the stopped path. -/
def budget (q : ℝ) (t : ℝ≥0) (w : D) : ℝ≥0∞ :=
  weight q (w t) + ∑' j, weight q (daughter (prefixAt t w) j)

/-- §3.3. At a root the mother's budget is a martingale. -/
theorem budget_martingale (hd : Driver Q T) (ha : 0 ≤ a) (hq : FiniteAt Q T q)
    (hr : kappa Q T k q = 0) (x : ℝ≥0) :
    (∀ t, ∀ᵐ w ∂cells a Q k x, budget q t w < ⊤) ∧
    Martingale (fun t w ↦ (budget q t w).toReal) history (cells a Q k x) := by sorry

/-! ## 4. The branching random walk -/

/-- Unit-cell losses give the BRW displacements with slot i for child i+1. -/
def family (w : D) : Family := fun i ↦
  let y := daughter w (i + 1)
  if 0 < y then some (-Real.log y) else none

/-- One independent unit cell per potential address, including unused ones. -/
def seeds (P : Laws) : Measure Cells := Measure.infinitePi fun _ : Address ↦ P 1

/-- The field keeps the unused unit-cell families too. -/
def field (Z : Cells) : Environment := fun u ↦ family (Z u)

/-- Initial size propagated through the unit-cell field. -/
def initial (x : ℝ≥0) (Z : Cells) (u : Address) : ℝ≥0 :=
  x * ∏ i : Fin u.length, daughter (Z (u.take i)) u[i]

/-- Rescale the whole path of each cell, including its time coordinate. -/
def realize (a : ℝ) (x : ℝ≥0) (Z : Cells) : Cells :=
  fun u ↦ scale a (initial x Z u) (Z u)

/-- §4.1. A coupling of the cells with the full BRW field. -/
theorem coupling (hc : IsCell P) (hs : Scales a P) (hS : IsSystem P S)
    (hx : 0 < x) :
    (seeds P).map (realize a x) = S x ∧
    (seeds P).map field = BranchingRandomWalks.fieldLaw ((P 1).map family) ∧
    ∀ᵐ Z ∂seeds P, ∀ u,
      (BranchingRandomWalks.Present (field Z) u ↔ birth (realize a x Z) u < ⊤) ∧
      (BranchingRandomWalks.Present (field Z) u →
        realize a x Z u 0 = (x : ℝ) * Real.exp (-BranchingRandomWalks.position (field Z) u)) := by
  sorry

/-- §4.2. The BRW transform is independent of the clock. -/
theorem brw_m (hd : Driver Q T) (ha : 0 ≤ a) (hq : FiniteAt Q T q)
    (hn : psi Q k q < 0) :
    BranchingRandomWalks.m ((cells a Q k 1).map family) q =
      ENNReal.ofReal (1 - kappa Q T k q / psi Q k q) := by sorry

/-- Birth mass at depth n, including the root at depth zero. -/
def level (q : ℝ) (n : ℕ) (X : Cells) : ℝ≥0∞ :=
  ∑' u : Address, if u.length = n then weight q (X u 0) else 0

/-- §4.2. Expectation at one generation. -/
theorem level_mean (hd : Driver Q T) (ha : 0 ≤ a) (hq : FiniteAt Q T q)
    (hn : psi Q k q < 0) (hS : IsSystem (cells a Q k) S) (hx : 0 < x) (n : ℕ) :
    (∫⁻ X, level q n X ∂S x) =
      weight q x * ENNReal.ofReal (1 - kappa Q T k q / psi Q k q) ^ n := by sorry

/-- The pre-sampled paths strictly above level n. -/
def generations : Filtration ℕ (inferInstance : MeasurableSpace Cells) where
  seq n := ⨆ u : Address, ⨆ (_ : u.length < n),
    MeasurableSpace.comap (fun X : Cells ↦ X u) inferInstance
  mono' := by
    intro n m h
    exact iSup_mono fun u ↦ iSup_le fun hu ↦ le_iSup_of_le (hu.trans_le h) le_rfl
  le' _ := iSup₂_le fun u _ ↦ (measurable_pi_apply u).comap_le

/-- Compute birth mass using only mothers. This version is adapted on the entire space. -/
def preLevel (x : ℝ≥0) (q : ℝ) : ℕ → Cells → ℝ≥0∞
  | 0, _ => weight q x
  | n+1, X => ∑' u : Address, if u.length = n then
      (∑' j, weight q (daughter (X u) j)) else 0

/-- §4.3. The martingale retains the full cell paths of earlier generations. -/
theorem genealogical (hd : Driver Q T) (ha : 0 ≤ a) (hq : FiniteAt Q T q)
    (hr : kappa Q T k q = 0) (hS : IsSystem (cells a Q k) S) (hx : 0 < x) :
    (∀ᵐ X ∂S x, ∀ n, preLevel x q n X = level q n X ∧ level q n X < ⊤) ∧
    Martingale (fun n X ↦ (preLevel x q n X).toReal) generations (S x) ∧
    ∃ L : Cells → ℝ, Integrable L (S x) ∧ (∫ X, L X ∂S x) ≤ (x : ℝ) ^ q ∧
      ∀ᵐ X ∂S x, Tendsto (fun n ↦ (level q n X).toReal) atTop (𝓝 (L X)) := by sorry

/-! ## 5. Intensity and the temporal many-to-one formula -/

/-- The intensity counts each positive size as many times as it occurs. -/
def intensity (S : Systems) (t x : ℝ≥0) : Measure ℝ≥0 :=
  (S x).intensity (fun X ↦ (state false 0 X t).map Prod.fst)

/-- §5.1. The population potential, including negative test powers on live sizes. -/
theorem occupation_total (hd : Driver Q T) (ha : 0 ≤ a) (hq : FiniteAt Q T q)
    (hn : kappa Q T k q < 0) (hS : IsSystem (cells a Q k) S) (hx : 0 < x) :
    (∫⁻ t, (∫⁻ y, weight (q - a) y ∂intensity S t x) ∂nnvolume) =
      ENNReal.ofReal (-((x : ℝ) ^ q) / kappa Q T k q) := by sorry

/-- Kernels on the positive half-line, extended by the zero measure at zero. -/
abbrev Transitions := ℝ≥0 → ℝ≥0 → Measure ℝ≥0

/-- Jointly measurable subprobabilities with the composition law on live states. -/
structure LiveSemigroup (K : Transitions) : Prop where
  measurable : Measurable (Function.uncurry K)
  live : ∀ t x, K t x {0} = 0
  dead : ∀ t, K t 0 = 0
  start : ∀ x, 0 < x → K 0 x = Measure.dirac x
  bound : ∀ t x, K t x univ ≤ 1
  add : ∀ s t x, K (s + t) x = (K s x).bind (K t)

/-- Power bias at the endpoint relative to the starting size. -/
def biased (S : Systems) (θ : ℝ) : Transitions := fun t x ↦
  (intensity S t x).withDensity (fun y ↦ weight θ ((y : ℝ) / x))

/-- Drop the absorbed state from a path law. -/
def liveKernel (P : Laws) : Transitions := fun t x ↦
  ((P x).map (fun w ↦ (w t).toNNReal)).restrict (Ioi 0)

/-- §5.1. Branching becomes composition after biasing by an excessive power. -/
theorem biased_semigroup (hd : Driver Q T) (ha : 0 ≤ a) (ht : FiniteAt Q T θ)
    (hn : kappa Q T k θ ≤ 0) (hS : IsSystem (cells a Q k) S) :
    LiveSemigroup (biased S θ) := by sorry

/-- The extra jumps use the log of the daughter's fraction. -/
def extra (T : LevyTriplet) (θ : ℝ) : Measure ℝ :=
  ((T.levyMeasure.restrict (Iio 0)).withDensity
    (fun y ↦ weight θ (1 - Real.exp y))).map (fun y ↦ Real.log (1 - Real.exp y))

/-- Esscher tilt of the unkilled time-one law plus an independent compound Poisson sum. -/
def shiftedLaw (Q : Measure D) (T : LevyTriplet) (θ : ℝ) : Measure ℝ :=
  ((unitLaw Q).tilted (fun y ↦ θ * y)).conv
    (TauCeti.Probability.compoundPoissonMeasure (daughters T θ).toNNReal
      ((daughters T θ)⁻¹ • extra T θ))

/-- The law of the unkilled comparison driver. -/
def Shifted (Q : Measure D) (T : LevyTriplet) (θ : ℝ) (R : Measure D) : Prop :=
  IsLevyProcess (fun t (w : D) ↦ w t) R ∧ unitLaw R = shiftedLaw Q T θ

/-- Rate for the comparison process at a nonpositive cumulant. -/
def rate (Q : Measure D) (T : LevyTriplet) (k : ℝ≥0) (θ : ℝ) : ℝ≥0 :=
  (-kappa Q T k θ).toNNReal

/-- §5.2. Existence and uniqueness from the explicit time-one law. -/
theorem existsUnique_shifted (hd : Driver Q T) (ht : FiniteAt Q T θ) :
    ∃! R, Shifted Q T θ R := by sorry

/-- §5.2. The killed exponent, also on the negative side of the tilt. -/
theorem shifted_exponent (hd : Driver Q T) (ht : FiniteAt Q T θ) (hn : kappa Q T k θ ≤ 0)
    (hr : Shifted Q T θ R) (hq : FiniteAt Q T q) :
    Integrable (fun w : D ↦ Real.exp ((q - θ) * w 1)) R ∧
    psi R (rate Q T k θ) (q - θ) = kappa Q T k q := by sorry

/-- Mellin transform of a potential. -/
def potential (K : Transitions) (x : ℝ≥0) (r : ℝ) : ℝ≥0∞ :=
  ∫⁻ t, (∫⁻ y, weight r y ∂K t x) ∂nnvolume

/-- §5.3. Only the comparison semigroup needs a realization by paths. -/
theorem potential_ext {K : Transitions} (hk : LiveSemigroup K) (hp : Absorbed P)
    {l r : ℝ} (hlr : l < r)
    (he : ∀ x : ℝ≥0, 0 < x → ∀ z ∈ Ioo l r,
      potential K x z = potential (liveKernel P) x z ∧ potential K x z < ⊤) :
    K = liveKernel P := by sorry

/-- §5.4. Two distinct nonpositive points supply the open interval of strict negativity. -/
theorem manyToOne (hd : Driver Q T) (ha : 0 ≤ a) (hS : IsSystem (cells a Q k) S)
    (ht : FiniteAt Q T θ) (hn : kappa Q T k θ ≤ 0)
    (hq : FiniteAt Q T q) (hb : kappa Q T k q ≤ 0) (hne : q ≠ θ)
    (hr : Shifted Q T θ R) :
    biased S θ = liveKernel (cells a R (rate Q T k θ)) := by sorry

/-- §5.4. The test-function identity on ranked coordinates. Both sides ignore zero. -/
theorem manyToOne_ranked (hd : Driver Q T) (ha : 0 ≤ a) (hS : IsSystem (cells a Q k) S)
    (ht : FiniteAt Q T θ) (hn : kappa Q T k θ ≤ 0)
    (hq : FiniteAt Q T q) (hb : kappa Q T k q ≤ 0) (hne : q ≠ θ)
    (hr : Shifted Q T θ R) (hx : 0 < x) (t : ℝ≥0) (f : ℝ≥0 → ℝ≥0∞)
    (hf : Measurable f) (hz : f 0 = 0) :
    (∫⁻ X, (∑' i, weight θ (ranked X t i) * f (ranked X t i).toNNReal) ∂S x) =
      weight θ x * (∫⁻ w, f (w t).toNNReal ∂cells a R (rate Q T k θ) x) := by sorry

/-! ## 6. Powers in physical time, extinction and paths -/

/-- Raw observation filtration. The measurability proof comes from §2.1. -/
def observed (m : Bool) (hm : ∀ t, Measurable fun X ↦ state m 0 X t) :
    Filtration ℝ≥0 (inferInstance : MeasurableSpace Cells) :=
  Filtration.naturalOfMeasurable (fun t X ↦ state m 0 X t) hm

/-- §6.1. A supermartingale for both population filtrations. -/
theorem power_supermartingale (hd : Driver Q T) (ha : 0 ≤ a) (hS : IsSystem (cells a Q k) S)
    (ht : FiniteAt Q T θ) (hn : kappa Q T k θ ≤ 0) (x : ℝ≥0)
    (m : Bool) (hm : ∀ t, Measurable fun X ↦ state m 0 X t) :
    (∀ᵐ X ∂S x, ∀ t, mass θ X t < ⊤) ∧
    Supermartingale (fun t X ↦ (mass θ X t).toReal) (observed m hm) (S x) := by sorry

/-- §6.1. An upper root gives equality. At power zero this holds at either root. -/
theorem power_martingale (hd : Driver Q T) (ha : 0 ≤ a) (hS : IsSystem (cells a Q k) S)
    (ht : FiniteAt Q T θ) (hr : kappa Q T k θ = 0)
    (hq : FiniteAt Q T q) (hn : kappa Q T k q < 0) (hu : q < θ ∨ a = 0)
    (x : ℝ≥0) (m : Bool) (hm : ∀ t, Measurable fun X ↦ state m 0 X t) :
    Martingale (fun t X ↦ (mass θ X t).toReal) (observed m hm) (S x) := by sorry

/-- §6.1. The lower power at a positive clock loses all its mean. -/
theorem lower_decay (hd : Driver Q T) (ha : 0 < a) (hS : IsSystem (cells a Q k) S)
    (ht : FiniteAt Q T θ) (hr : kappa Q T k θ = 0)
    (hq : FiniteAt Q T q) (hn : kappa Q T k q < 0) (hl : θ < q) (x : ℝ≥0) :
    Tendsto (fun t ↦ ∫⁻ X, mass θ X t ∂S x) atTop (𝓝 0) := by sorry

/-- §6.2. Simultaneous control of cell maxima, including all ages. -/
theorem maxima (hd : Driver Q T) (ha : 0 ≤ a) (hS : IsSystem (cells a Q k) S)
    (hq : FiniteAt Q T q) (hn : kappa Q T k q < 0) (x : ℝ≥0) :
    (∫⁻ X, ∑' u : Address, ⨆ t : ℝ≥0, weight q (X u t) ∂S x) < ⊤ := by sorry

/-- §6.2. One clock lifetime has a finite q/a moment. -/
theorem lifetime_moment (hd : IsLevyProcess (fun t (w : D) ↦ w t) Q) (ha : 0 < a)
    (hq : 0 < q) (hm : Integrable (fun w : D ↦ Real.exp (q * w 1)) Q) (hn : psi Q k q < 0) :
    (∫⁻ w, life w ^ (q/a) ∂cells a Q k 1) < ⊤ := by sorry

/-- §6.3. A finite time bounds the entire tree of living cells. -/
theorem extinction (hd : Driver Q T) (ha : 0 < a) (hS : IsSystem (cells a Q k) S)
    (hq : FiniteAt Q T q) (hn : kappa Q T k q < 0) (x : ℝ≥0) :
    ∀ᵐ X ∂S x, ∃ t : ℝ≥0, ∀ s ≥ t, ∀ u, size X s u = 0 := by sorry

/-- §6.4. Sorting is contractive for nonnegative sequences in the p-norm. -/
theorem rank_contraction {ι : Type} [Countable ι] (f g : ι → ℝ)
    (hf : ∀ i, 0 ≤ f i) (hg : ∀ i, 0 ≤ g i) (p : ℝ) (hp : 1 ≤ p)
    (hf' : Memℓp f (ENNReal.ofReal p)) (hg' : Memℓp g (ENNReal.ofReal p)) :
    (∑' i, ENNReal.ofReal (|decreasingRearrangement f i - decreasingRearrangement g i| ^ p)) ≤
      ∑' i, ENNReal.ofReal (|f i - g i| ^ p) := by sorry

/-- The ranked path with values in the sequence space, retaining the coordinate identity. -/
def HasRankedPath (p : ℝ) [Fact (1 ≤ ENNReal.ofReal p)] (X : Cells) : Prop :=
  ∃ z : ℝ≥0 → lp (fun _ : ℕ ↦ ℝ) (ENNReal.ofReal p),
    IsCadlag z ∧ ∀ t i, z t i = ranked X t i

/-- §6.4. Uniform tails give càdlàg paths in the norm, including endpoints p = q ≥ 1. -/
theorem ranked_path (hd : Driver Q T) (ha : 0 ≤ a) (hS : IsSystem (cells a Q k) S)
    (hq : FiniteAt Q T q) (hn : kappa Q T k q < 0) (x : ℝ≥0)
    (p : ℝ) [Fact (1 ≤ ENNReal.ofReal p)] (hp : q ≤ p) :
    ∀ᵐ X ∂S x, HasRankedPath p X := by sorry

/-- BCK's dislocation intensity in the fraction of size retained by the mother. -/
def fractions : Measure ℝ :=
  (volume.restrict (Ico (1/2 : ℝ) 1)).withDensity
    (fun z ↦ ENNReal.ofReal ((z * (1-z)) ^ (-5/2 : ℝ)))

/-- §6.5. The triangulation driver, its moment domain and its two cumulant roots. -/
theorem triangulation :
    ∃ (Q : Measure D) (T : LevyTriplet), Driver Q T ∧ T.gaussVar = 0 ∧
      T.levyMeasure = fractions.map Real.log ∧
      Integrable (fun z ↦ Real.log z + (1-z)) fractions ∧
      T.drift = -8/3 + (∫ z, Real.log z + (1-z) ∂fractions) ∧
      (∀ q : ℝ, 0 ≤ q → Integrable (fun w : D ↦ Real.exp (q * w 1)) Q ∧
        Integrable (fun z ↦ z ^ q - 1 + q * (1-z)) fractions ∧
        psi Q 0 q = -8*q/3 + (∫ z, z ^ q - 1 + q * (1-z) ∂fractions)) ∧
      (∀ q : ℝ, FiniteAt Q T q ↔ 3/2 < q) ∧
      kappa Q T 0 2 = 0 ∧ kappa Q T 0 3 = 0 := by sorry

end TauCetiRoadmap.GrowthFragmentations
