import Mathlib
import TauCeti.Combinatorics.Tree.LocallyFinite
import TauCeti.MeasureTheory.MeasurableSpace.Option
import TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested

/-!
# Branching random walks on the real line

**This file is not the roadmap.** The README is definitive. These are suggested forms of the
principal interfaces, with theorem targets admitted. The README gives the full API and checks.

The import of the BGW trees prototype supplies its proposed law on realized trees for the
comparison in §1.3. We use the implemented `TauCeti.prune` on our side of that comparison.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped ENNReal Classical

namespace TauCetiRoadmap.BranchingRandomWalks

/-! ## 1.1 Families and paths -/

/-- The root is empty. A present nonroot address has strictly positive letters. -/
abbrev Address := List ℕ

/-- Slot `i` represents child `i + 1`. A present child can have displacement zero. -/
abbrev Family := ℕ → Option ℝ

/-- A family is sampled even at addresses which are never visited. -/
abbrev Environment := Address → Family

/-- The number of present slots, allowing infinity. -/
def N (f : Family) : ℕ∞ := {i | f i ≠ none}.encard

/-- The occupied slots form an initial segment, possibly infinite, almost surely. -/
def Ordered (L : Measure Family) : Prop :=
  ∀ᵐ f ∂L, ∀ i j : ℕ, i < j → f j ≠ none → f i ≠ none

/-- Product over potential parents, with arbitrary dependence inside each family. -/
def fieldLaw (L : Measure Family) : Measure Environment :=
  Measure.infinitePi fun _ : Address ↦ L

/-- The complete field below a given address, including its own family. -/
def subtree (ω : Environment) (u : Address) : Environment := fun v ↦ ω (u ++ v)

/-- Every successive child must exist. -/
def Present (ω : Environment) (u : Address) : Prop :=
  ∀ k : Fin u.length, 0 < u[k] ∧ ω (u.take k) (u[k] - 1) ≠ none

/-- Generation as a set of addresses. Equal positions do not identify particles. -/
def generation (n : ℕ) (ω : Environment) : Set Address :=
  {u | u.length = n ∧ Present ω u}

/-- The displacement at the edge out of depth `k` on a present path. -/
def increment (ω : Environment) (u : Address) (k : Fin u.length) : ℝ :=
  (ω (u.take k) (u[k] - 1)).getD 0

/-- Position relative to a root at zero. Only values on present vertices are used. -/
def position (ω : Environment) (u : Address) : ℝ := ∑ k, increment ω u k

/-- Ancestral positions, including both endpoints, for a vertex in generation `n`. -/
def path (n : ℕ) (ω : Environment) (u : Address) : Fin (n + 1) → ℝ :=
  fun k ↦ position ω (u.take k)

/-- The path measure counts one atom per vertex, with multiplicity. -/
def pathMeasure (n : ℕ) (ω : Environment) : Measure (Fin (n + 1) → ℝ) :=
  Measure.sum fun u : Address ↦
    if u ∈ generation n ω then Measure.dirac (path n ω u) else 0

/-- Counting measure of particle positions in generation `n`. -/
def population (n : ℕ) (ω : Environment) : Measure ℝ :=
  (pathMeasure n ω).map fun x ↦ x (Fin.last n)

/-- Measurability of the observations, without assuming local finiteness. -/
theorem measurable_generation (n : ℕ) :
    Measurable (pathMeasure n) ∧ Measurable (population n) ∧
      ∀ u : Address, MeasurableSet {ω | u ∈ generation n ω} := by
  sorry

/-! ## 1.2 Branching at a generation -/

/-- All presampled families at depths strictly below `n`. -/
def below : Filtration ℕ (inferInstance : MeasurableSpace Environment) where
  seq n := ⨆ u : Address, ⨆ (_ : u.length < n),
    MeasurableSpace.comap (fun ω : Environment ↦ ω u) inferInstance
  mono' := by
    intro n m h
    exact iSup_mono fun u ↦ iSup_le fun hu ↦ le_iSup_of_le (hu.trans_le h) le_rfl
  le' _ := iSup₂_le fun u _ ↦ (measurable_pi_apply u).comap_le

/-- The union of the pasts generates the full field σ-algebra. -/
theorem iSup_below : (⨆ n, below n) = (inferInstance : MeasurableSpace Environment) := by
  sorry

variable (L : Measure Family) [IsProbabilityMeasure L]

/-- On every past event the fields below *all* level-`n` addresses have product law. -/
theorem branching (n : ℕ) (A : Set Environment) (hA : MeasurableSet[below n] A) :
    ((fieldLaw L).restrict A).map (fun ω (u : {u : Address // u.length = n}) ↦ subtree ω u) =
      fieldLaw L A • Measure.infinitePi (fun _ : {u : Address // u.length = n} ↦ fieldLaw L) := by
  sorry

/-! ## 1.3 Comparison with locally finite BGW trees -/

/-- Forget displacements and prune. Only used with almost surely finite ordered families. -/
def genealogy (ω : Environment) : TauCeti.LocallyFiniteTree :=
  TauCeti.prune fun u ↦ (N (ω u)).toNat

/-- The resulting vertices are precisely the present addresses, with the BGW tree law. -/
theorem genealogy_bgwLaw (ho : Ordered L) (hf : ∀ᵐ f ∂L, N f ≠ ⊤) :
    (∀ᵐ ω ∂fieldLaw L, ∀ u : Address, (genealogy ω).IsVertex u ↔ Present ω u) ∧
      (fieldLaw L).map genealogy =
        BienaymeGaltonWatsonTrees.bgwLaw (L.map fun f ↦ (N f).toNat) := by
  sorry

/-! ## 1.4 Extinction -/

/-- Physical extinction at a finite generation, even for infinitely branching trees. -/
def Extinct (ω : Environment) : Prop := ∃ n : ℕ, generation n ω = ∅

/-- The offspring generating function on `[0,1]`, with `1^∞ = 1` and `s^∞ = 0` for `s < 1`. -/
def pgf (s : ℝ) : ℝ :=
  ∫ f, (if N f = ⊤ then if s = 1 then 1 else 0 else s ^ (N f).toNat) ∂L

/-- Extended mean number of children. -/
def mean : ℝ≥0∞ := ∫⁻ f, (N f : ℝ≥0∞) ∂L

/-- In the supercritical case survival has positive probability and the extinction
probability is the unique fixed point strictly below one in the unit interval. -/
theorem extinction (hs : 1 < mean L) :
    (fieldLaw L).real {ω | Extinct ω} < 1 ∧
      ∀ s ∈ Ico (0 : ℝ) 1, pgf L s = s ↔ s = (fieldLaw L).real {ω | Extinct ω} := by
  sorry

/-! ## 2.1 Intensity and tilt -/

/-- Each occupied slot contributes its own marginal subprobability. -/
def intensity : Measure ℝ :=
  Measure.sum fun i : ℕ ↦
    (L.restrict {f | f i ≠ none}).map fun f ↦ (f i).getD 0

/-- Laplace transform in the minimum convention, keeping zero and infinity. -/
def m (t : ℝ) : ℝ≥0∞ :=
  ∫⁻ x, ENNReal.ofReal (Real.exp (-t * x)) ∂intensity L

/-- The domain of the normalized tilt. -/
def Admissible (t : ℝ) : Prop := 0 < m L t ∧ m L t < ∞

/-- Logarithmic transform on the admissible domain. -/
def psi (t : ℝ) : ℝ := Real.log (m L t).toReal

/-- Weight at depth `n` and relative position `x`. -/
def weight (t : ℝ) (n : ℕ) (x : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (-t * x)) / m L t ^ n

/-- The tilted increment law. -/
def stepLaw (t : ℝ) : Measure ℝ := (intensity L).withDensity (weight L t 1)

/-- The family intensity counts all children, including siblings at a common displacement. -/
theorem campbell {g : ℝ → ℝ≥0∞} (hg : Measurable g) :
    (∫⁻ x, g x ∂intensity L) = ∫⁻ f, ∑' i : ℕ, (f i).elim 0 g ∂L := by
  sorry

theorem isProbabilityMeasure_stepLaw {t : ℝ} (ht : Admissible L t) :
    IsProbabilityMeasure (stepLaw L t) := by
  sorry

/-! ## 2.2 The many-to-one identity -/

/-- A weighted path observable under the original law becomes an unweighted observable of
the partial sums of independent tilted increments. -/
theorem manyToOne {t : ℝ} (ht : Admissible L t) (n : ℕ)
    {F : (Fin (n + 1) → ℝ) → ℝ≥0∞} (hF : Measurable F) :
    (∫⁻ ω, ∫⁻ x, weight L t n (x (Fin.last n)) * F x ∂pathMeasure n ω ∂fieldLaw L) =
      ∫⁻ y, F (Fin.partialSum y) ∂Measure.pi (fun _ : Fin n ↦ stepLaw L t) := by
  sorry

/-- First moment of total exponential mass. -/
theorem lintegral_population_exp (t : ℝ) (n : ℕ) :
    (∫⁻ ω, ∫⁻ x, ENNReal.ofReal (Real.exp (-t * x)) ∂population n ω ∂fieldLaw L) =
      m L t ^ n := by
  sorry

/-! ## 2.3 Local finiteness and the minimum -/

/-- Empty generations have minimum `⊤`. -/
def minimum (n : ℕ) (ω : Environment) : EReal :=
  ⨅ u ∈ generation n ω, (position ω u : EReal)

/-- Simultaneous left finiteness and attainment for every nonempty generation. -/
theorem population_leftFinite {t : ℝ} (ht : 0 < t) (hm : m L t < ∞) :
    ∀ᵐ ω ∂fieldLaw L, ∀ n : ℕ, (∀ b : ℝ, population n ω (Iic b) < ∞) ∧
      ((generation n ω).Nonempty →
        ∃ u ∈ generation n ω, minimum n ω = (position ω u : EReal)) := by
  sorry

/-! ## 3.1 The additive martingale -/

/-- The extended sum before conversion to a real random variable. -/
def weightSum (t : ℝ) (n : ℕ) (ω : Environment) : ℝ≥0∞ :=
  ∫⁻ x, weight L t n x ∂population n ω

/-- The normalized generation sum, finite almost surely at admissible tilt. -/
def W (t : ℝ) (n : ℕ) (ω : Environment) : ℝ := (weightSum L t n ω).toReal

/-- A nonnegative measurable version of the limit. -/
def Wlim (t : ℝ) (ω : Environment) : ℝ :=
  (liminf (fun n ↦ weightSum L t n ω) atTop).toReal

theorem martingale_W {t : ℝ} (ht : Admissible L t) :
    Martingale (W L t) below (fieldLaw L) ∧
      (∀ n, ∀ᵐ ω ∂fieldLaw L, weightSum L t n ω < ∞) ∧
      (∀ n, (∫ ω, W L t n ω ∂fieldLaw L) = 1) := by
  sorry

theorem ae_tendsto_W {t : ℝ} (ht : Admissible L t) :
    Measurable (Wlim L t) ∧ Integrable (Wlim L t) (fieldLaw L) ∧
      ∀ᵐ ω ∂fieldLaw L, Tendsto (fun n ↦ W L t n ω) atTop (𝓝 (Wlim L t ω)) := by
  sorry

/-! ## 3.2 The first generation decomposition -/

/-- The normalized weight of slot `i`, zero at absent slots. -/
def r (t : ℝ) (f : Family) (i : ℕ) : ℝ≥0∞ := (f i).elim 0 (weight L t 1)

/-- The limit satisfies the countable smoothing equation before any test for
uniform integrability. -/
theorem Wlim_recursion {t : ℝ} (ht : Admissible L t) :
    ∀ᵐ ω ∂fieldLaw L, ENNReal.ofReal (Wlim L t ω) =
      ∑' i : ℕ, r L t (ω []) i * ENNReal.ofReal (Wlim L t (subtree ω [i + 1])) := by
  sorry

/-! ## 3.3 The tilted spine -/

/-- Joint bias on the full family and the selected slot. -/
def pairLaw (t : ℝ) : Measure (Family × ℕ) :=
  Measure.sum fun i : ℕ ↦ (L.withDensity (fun f ↦ r L t f i)).map fun f ↦ (f, i)

/-- The spine starts at the root and follows the selected slots, numbered from zero. -/
def spineAddress (s : ℕ → ℕ) (n : ℕ) : Address :=
  List.ofFn fun i : Fin n ↦ s i + 1

/-- Put the special families along the spine. Every other address keeps its original family. -/
def mark (z : Environment × (ℕ → Family × ℕ)) : Environment × (ℕ → ℕ) :=
  let s := fun n ↦ (z.2 n).2
  (fun u ↦ if u = spineAddress s u.length then (z.2 u.length).1 else z.1 u, s)

/-- Independent ordinary field and iid family-slot pairs followed by the spine insertion. -/
def spineLaw (t : ℝ) : Measure (Environment × (ℕ → ℕ)) :=
  ((fieldLaw L).prod (Measure.infinitePi fun _ : ℕ ↦ pairLaw L t)).map mark

/-- At each step the distinguished child exists and its displacement has the tilted law. -/
theorem spine_step {t : ℝ} (ht : Admissible L t) :
    IsProbabilityMeasure (pairLaw L t) ∧ IsProbabilityMeasure (spineLaw L t) ∧
      (∀ᵐ z ∂spineLaw L t, ∀ n, Present z.1 (spineAddress z.2 n)) ∧
      (spineLaw L t).map (fun z n ↦ (z.1 (spineAddress z.2 n) (z.2 n)).getD 0) =
        Measure.infinitePi (fun _ : ℕ ↦ stepLaw L t) := by
  sorry

/-- Cumulative normalized spine weights are products of the selected individual weights. -/
theorem spine_weight {t : ℝ} (ht : Admissible L t) :
    ∀ᵐ z ∂spineLaw L t, ∀ n, weight L t n (position z.1 (spineAddress z.2 n)) =
      ∏ k ∈ Finset.range n, r L t (z.1 (spineAddress z.2 k)) (z.2 k) := by
  sorry

/-! ## 3.4 Change of measure on the presampled field -/

/-- Joint selection of an address and the density after forgetting the mark. -/
theorem spine_density {t : ℝ} (ht : Admissible L t) (n : ℕ) (A : Set Environment)
    (hA : MeasurableSet[below n] A) :
    (∀ u : Address, spineLaw L t {z | z.1 ∈ A ∧ spineAddress z.2 n = u} =
      ∫⁻ ω in A, if u ∈ generation n ω then weight L t n (position ω u) else 0 ∂fieldLaw L) ∧
    (spineLaw L t).map Prod.fst A = ∫⁻ ω in A, weightSum L t n ω ∂fieldLaw L := by
  sorry

/-- Integrate out the ordinary field, keeping all the proposed spine pairs fixed.
The first term comes from the spine and the sum from its siblings and their descendants. -/
theorem spine_mean {t : ℝ} (ht : Admissible L t) (n : ℕ) :
    ∀ᵐ p ∂Measure.infinitePi (fun _ : ℕ ↦ pairLaw L t),
      let D := fun j : ℕ ↦ ∏ k ∈ Finset.range j, r L t (p k).1 (p k).2
      (∫⁻ ω, weightSum L t n (mark (ω, p)).1 ∂fieldLaw L) =
        D n + ∑ k ∈ Finset.range n,
          D k * ((∑' i : ℕ, r L t (p k).1 i) - r L t (p k).1 (p k).2) := by
  sorry

/-! ## 4.1 The one-family test -/

/-- Normalized total weight of the family. -/
def Y (t : ℝ) (f : Family) : ℝ := (∑' i : ℕ, r L t f i).toReal

/-- Finite absolute first moment of the exponentially weighted intensity. -/
def TiltedFirstMoment (t : ℝ) : Prop :=
  (∫⁻ x, ENNReal.ofReal (|x| * Real.exp (-t * x)) ∂intensity L) < ∞

/-- Signed drift in the minimum convention, defined without a neighbourhood hypothesis. -/
def psiPrime (t : ℝ) : ℝ := -(∫ x, x ∂stepLaw L t)

/-- Under the tilted pair law, the selected log weight is integrable with
mean `t * psiPrime L t - psi L t`. -/
theorem spine_log {t : ℝ} (ht : Admissible L t) (hx : TiltedFirstMoment L t) :
    Integrable (fun p ↦ Real.log (r L t p.1 p.2).toReal) (pairLaw L t) ∧
      (∫ p, Real.log (r L t p.1 p.2).toReal ∂pairLaw L t) =
        t * psiPrime L t - psi L t := by
  sorry

/-- Finite weighted positive logarithm and strictly negative selected logarithmic drift. -/
def Criterion (t : ℝ) : Prop :=
  Integrable (fun f ↦ Y L t f * max 0 (Real.log (Y L t f))) L ∧
    t * psiPrime L t - psi L t < 0

/-! ## 4.2 Biggins’s martingale theorem -/

/-- The criterion characterizes all the nondegeneracy assertions, including the actual
zero event up to null sets. -/
theorem biggins {t : ℝ} (hs : 1 < mean L) (ht : Admissible L t)
    (hx : TiltedFirstMoment L t) :
    (Criterion L t ↔ UniformIntegrable (W L t) 1 (fieldLaw L)) ∧
    (Criterion L t ↔ Tendsto (fun n ↦ eLpNorm (W L t n - Wlim L t) 1 (fieldLaw L))
      atTop (𝓝 0)) ∧
    (Criterion L t ↔ (∫ ω, Wlim L t ω ∂fieldLaw L) = 1) ∧
    (Criterion L t ↔ 0 < fieldLaw L {ω | 0 < Wlim L t ω}) ∧
    (Criterion L t ↔ ∀ᵐ ω ∂fieldLaw L, Wlim L t ω = 0 ↔ Extinct ω) ∧
    (¬ Criterion L t → ∀ᵐ ω ∂fieldLaw L, Wlim L t ω = 0) := by
  sorry

/-! ## 5.1 The first-moment speed bound -/

/-- Candidate lower bounds from positive admissible tilts. -/
def speedSet : Set ℝ :=
  {a | ∃ t : ℝ, 0 < t ∧ Admissible L t ∧ a = -psi L t / t}

/-- A finite supremum exists. Almost surely all sufficiently late particles lie above
every fixed line of smaller slope through zero. -/
theorem speed_bound (hs : 1 < mean L) (hd : ∃ t : ℝ, 0 < t ∧ Admissible L t) :
    ∃ v : ℝ, IsLUB (speedSet L) v ∧
      ∀ᵐ ω ∂fieldLaw L, ∀ a : ℝ, a < v → ∀ᶠ n : ℕ in atTop,
        ∀ u ∈ generation n ω, a * (n : ℝ) < position ω u := by
  sorry

/-! ## 5.2 Supercritical blocks -/

/-- Block descendants using only child labels up to `K`, bounded increments, and a
terminal position at most `k * a`. -/
def goodBlock (a : ℝ) (k K : ℕ) (R : ℝ) (ω : Environment) : Set Address :=
  {u ∈ generation k ω | position ω u ≤ (k : ℝ) * a ∧
    ∀ j : Fin u.length, u[j] ≤ K ∧ |increment ω u j| ≤ R}

/-- Every slope strictly above the variational speed supports a finite supercritical block. -/
theorem block_growth (hs : 1 < mean L) (hd : ∃ t : ℝ, 0 < t ∧ Admissible L t)
    {v a : ℝ} (hv : IsLUB (speedSet L) v) (ha : v < a) :
    ∃ k K : ℕ, 0 < k ∧ 0 < K ∧ ∃ R : ℝ, 0 < R ∧
      1 < ∫⁻ ω, ((goodBlock a k K R ω).encard : ℝ≥0∞) ∂fieldLaw L := by
  sorry

/-! ## 5.3 Hammersley–Kingman–Biggins speed -/

/-- On survival the unselected minimum is attained at every generation and has the
variational speed. -/
theorem speed (hs : 1 < mean L) (hd : ∃ t : ℝ, 0 < t ∧ Admissible L t) :
    ∃ v : ℝ, IsLUB (speedSet L) v ∧
      ∀ᵐ ω ∂fieldLaw L, ¬ Extinct ω →
        (∀ n, ∃ u ∈ generation n ω, minimum n ω = (position ω u : EReal)) ∧
        Tendsto (fun n : ℕ ↦ (minimum n ω).toReal / (n : ℝ)) atTop (𝓝 v) := by
  sorry

end TauCetiRoadmap.BranchingRandomWalks
