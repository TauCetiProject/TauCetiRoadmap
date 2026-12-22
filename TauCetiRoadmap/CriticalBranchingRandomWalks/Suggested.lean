import Mathlib
import TauCeti.Probability.Process.MarkovChain
import TauCetiRoadmap.BranchingRandomWalks.Suggested
import TauCetiRoadmap.RandomWalksConditionedToStayPositive.Suggested

/-!
# Critical branching random walks

**This file is not the roadmap.** The README is definitive. These are suggested interfaces,
with theorem targets admitted. The supplier prototypes provide the countable family field
and the actual renewal function and killed walk. We need the same field for all barriers
and the same normalization for the renewal function and the survival asymptotic.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped ENNReal Classical
open TauCeti.Probability (markovChainLaw)

namespace TauCetiRoadmap.CriticalBranchingRandomWalks
open BranchingRandomWalks

/-! ## Layer 1. Boundary normalization and truncation -/

variable (L : Measure Family)

/-- §1.1. Supercritical genealogy, unit mass and a centered, nonconstant tilt in L². -/
def Boundary : Prop :=
  1 < mean L ∧ m L 1 = 1 ∧ RandomWalksConditionedToStayPositive.CenteredFiniteVariance (stepLaw L 1)

/-- §1.1. Recenter every present displacement, leaving all empty slots empty. -/
def normalize (t : ℝ) (f : Family) : Family :=
  fun i ↦ (f i).map (fun z ↦ t * z + psi L t)

/-- §1.1. A critical tilt supplies a normalized boundary law on the very same slots. -/
theorem normalize_boundary [IsProbabilityMeasure L] {t : ℝ}
    (hs : 1 < mean L) (had : Admissible L t)
    (hv : MemLp id 2 (stepLaw L t)) (hd : t * psiPrime L t = psi L t) :
    Boundary (L.map (normalize L t)) ∧
    stepLaw (L.map (normalize L t)) 1 = (stepLaw L t).map (fun z ↦ t * z + psi L t) ∧
    (fieldLaw L).map (fun ω u ↦ normalize L t (ω u)) = fieldLaw (L.map (normalize L t)) ∧
    ∀ ω : Environment, ∀ n : ℕ,
      W (L.map (normalize L t)) 1 n (fun u ↦ normalize L t (ω u)) = W L t n ω := by
  sorry

/-- §1.1. The signed derivative, with the sign for a minimum. -/
def derivative (n : ℕ) (ω : Environment) : ℝ :=
  ∫ y, y * Real.exp (-y) ∂population n ω

/-- §1.1. A version of the limit using the eventual nonnegativity of the summands. -/
def derivativeLimit (ω : Environment) : ℝ :=
  (liminf (fun n : ℕ ↦ ENNReal.ofReal (derivative n ω)) atTop).toReal

variable [IsProbabilityMeasure L]

/-- §1.1. The additive martingale vanishes and eventually every position exceeds any
fixed level. At each generation the sum of absolute contributions has finite expectation. -/
theorem boundary_sums (hb : Boundary L) :
    IsProbabilityMeasure (stepLaw L 1) ∧ TiltedFirstMoment L 1 ∧
    Martingale derivative below (fieldLaw L) ∧
    (∀ n, (∫ ω, derivative n ω ∂fieldLaw L) = 0) ∧
    (∀ n : ℕ, (∫⁻ ω, ∫⁻ y, ENNReal.ofReal (|y| * Real.exp (-y))
      ∂population n ω ∂fieldLaw L) < ∞) ∧
    ∀ᵐ ω ∂fieldLaw L,
      (∀ n, Integrable (fun y ↦ y * Real.exp (-y)) (population n ω)) ∧
      Tendsto (fun n ↦ W L 1 n ω) atTop (𝓝 0) ∧
      Tendsto (fun n ↦ minimum n ω) atTop (𝓝 ⊤) ∧
      ∃ b : ℝ, ∀ u, Present ω u → b ≤ position ω u := by
  sorry

/-- §1.2. Start at height a and kill strictly below zero, including the root test. -/
def alive (a : ℝ) (n : ℕ) (ω : Environment) : Set Address :=
  {u ∈ generation n ω | ∀ j : ℕ, j ≤ n → 0 ≤ a + position ω (u.take j)}

/-- §1.2. Killed mass in absolute coordinates. The choice g = R gives the martingale. -/
def killedSum (g : ℝ → ℝ) (a : ℝ) (n : ℕ) (ω : Environment) : ℝ≥0∞ :=
  ∑' u : Address, if u ∈ alive a n ω then
    let y := a + position ω u
    ENNReal.ofReal (Real.exp (-y) * g y)
  else 0

/-- §1.2. Additive mass with killing. -/
def U (a : ℝ) (n : ℕ) (ω : Environment) : ℝ :=
  (killedSum (fun _ ↦ 1) a n ω).toReal

/-- §1.2. Renewal function for closed survival. -/
abbrev renewal : ℝ → ℝ := RandomWalksConditionedToStayPositive.R (stepLaw L 1) false

/-- §1.2. Absolute weight of a surviving particle. -/
def h (x : ℝ) : ℝ := Real.exp (-x) * renewal L x

/-- §1.2. The truncated derivative martingale. -/
def H (a : ℝ) (n : ℕ) (ω : Environment) : ℝ := (killedSum (renewal L) a n ω).toReal

/-- §1.2. Jointly measurable version for random starting heights. -/
def Hlim (a : ℝ) (ω : Environment) : ℝ :=
  (liminf (fun n : ℕ ↦ killedSum (renewal L) a n ω) atTop).toReal

/-- §1.2. Killed many-to-one, including the shift of the root weight. -/
theorem killed_expectation (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a) (n : ℕ)
    {g : ℝ → ℝ} (hg : Measurable g) :
    (∫⁻ ω, killedSum g a n ω ∂fieldLaw L) =
      ENNReal.ofReal (Real.exp (-a)) *
        ∫⁻ y, ENNReal.ofReal (g y) ∂RandomWalksConditionedToStayPositive.killed (stepLaw L 1) false a n := by
  sorry

/-- §1.2. Finiteness, harmonicity and almost sure convergence at each fixed start. -/
theorem truncated (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a) :
    Measurable (Function.uncurry (Hlim L)) ∧ Martingale (H L a) below (fieldLaw L) ∧
    (∀ n, (∫ ω, H L a n ω ∂fieldLaw L) = h L a) ∧ Integrable (Hlim L a) (fieldLaw L) ∧
    ∀ᵐ ω ∂fieldLaw L, (∀ n, killedSum (renewal L) a n ω < ∞ ∧
      killedSum (fun _ ↦ 1) a n ω < ∞) ∧
      Tendsto (fun n ↦ H L a n ω) atTop (𝓝 (Hlim L a ω)) := by
  sorry

/-- §1.3. On paths never killed, the renewal slope identifies the signed limit. -/
theorem derivative_convergence (hb : Boundary L) :
    Measurable derivativeLimit ∧ ∀ᵐ ω ∂fieldLaw L,
      0 ≤ derivativeLimit ω ∧
      Tendsto (fun n ↦ derivative n ω) atTop (𝓝 (derivativeLimit ω)) ∧
      ∀ a : ℝ, 0 ≤ a → (∀ u, Present ω u → 0 ≤ a + position ω u) →
        derivativeLimit ω = RandomWalksConditionedToStayPositive.meanDepth (stepLaw L 1) false * Real.exp a * Hlim L a ω := by
  sorry

/-! ## Layer 2. Renewal bias on the spine pairs -/

/-- §2.1. A whole family and the selected slot at each step. -/
abbrev Pairs := ℕ → Family × ℕ

/-- §2.1. The ordinary exponentially biased pairs before conditioning. -/
def pairsLaw : Measure Pairs := Measure.infinitePi fun _ : ℕ ↦ pairLaw L 1

/-- §2.1. Absolute height before drawing pair n. -/
def height (a : ℝ) (n : ℕ) (p : Pairs) : ℝ :=
  a + ∑ j ∈ Finset.range n, ((p j).1 (p j).2).getD 0

/-- §2.1. Positions of the distinguished path through n. -/
def stays (a : ℝ) (n : ℕ) : Set Pairs := {p | ∀ j : ℕ, j ≤ n → 0 ≤ height a j p}

/-- §2.1. The σ-algebra of pairs strictly before step n. -/
abbrev past (n : ℕ) : MeasurableSpace Pairs :=
  MeasurableSpace.comap (fun p : Pairs ↦ fun j : Fin n ↦ p j) inferInstance

/-- §2.1. Prefix densities specify the entire law of the family-slot sequence. -/
def RenewalBias (a : ℝ) (Q : Measure Pairs) : Prop :=
  IsProbabilityMeasure Q ∧ ∀ n : ℕ, ∀ A : Set Pairs, MeasurableSet[past n] A →
    Q A = ∫⁻ p in A ∩ stays a n,
      ENNReal.ofReal (renewal L (height a n p) / renewal L a) ∂pairsLaw L

/-- §2.1. The biased process exists with all the specified prefix laws. -/
theorem existsUnique_bias (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a) :
    ∃! Q, RenewalBias L a Q := by
  sorry

/-- §2.1. The projection is exactly the conditioned walk, with the same tie convention. -/
theorem height_law (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a)
    {Q : Measure Pairs} (hq : RenewalBias L a Q)
    (κ : Kernel ℝ ℝ) [IsMarkovKernel κ] (hκ : ∀ x, κ x = RandomWalksConditionedToStayPositive.doobStep (stepLaw L 1) false x) :
    Q.map (fun p n ↦ height a n p) = markovChainLaw (Measure.dirac a) κ := by
  sorry

/-- §2.2. Field marginal after inserting the pairs into an independent field. -/
def inserted (Q : Measure Pairs) : Measure Environment :=
  ((fieldLaw L).prod Q).map fun z ↦ (mark z).1

/-- §2.2. Joint law with a prescribed spine address, retaining every unused coordinate
of the generation past. The weight is normalized to one at the root. -/
theorem marked_prefix (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a)
    {Q : Measure Pairs} (hq : RenewalBias L a Q) :
    let M := ((fieldLaw L).prod Q).map mark
    IsProbabilityMeasure M ∧ ∀ (n : ℕ) (A : Set Environment), MeasurableSet[below n] A →
      ∀ u : Address, M {z | z.1 ∈ A ∧ spineAddress z.2 n = u} =
        ∫⁻ ω in A, if u ∈ generation n ω then
          let x := path n ω u
          if ∀ j, 0 ≤ a + x j then
            weight L 1 n (x (Fin.last n)) * ENNReal.ofReal (renewal L (a + x (Fin.last n))) /
              ENNReal.ofReal (renewal L a)
          else 0
        else 0 ∂fieldLaw L := by
  sorry

/-- §2.2. The two field identities on the entire past. -/
theorem field_densities (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a)
    {Q : Measure Pairs} (hq : RenewalBias L a Q)
    (n : ℕ) (A : Set Environment) (hA : MeasurableSet[below n] A) :
    inserted L Q A = (∫⁻ ω in A, killedSum (renewal L) a n ω ∂fieldLaw L) /
      ENNReal.ofReal (h L a) ∧
    inserted L ((pairsLaw L).restrict (stays a n)) A =
      ENNReal.ofReal (Real.exp a) * ∫⁻ ω in A, killedSum (fun _ ↦ 1) a n ω ∂fieldLaw L := by
  sorry

/-- §2.3. All surviving children of one family, including the selected child. -/
def childMass (x : ℝ) (f : Family) : ℝ≥0∞ :=
  ∑' i : ℕ, (f i).elim 0 (fun z ↦ ENNReal.ofReal (h L (x + z)))

/-- §2.3. Given the earlier pairs, the whole next family is biased by its child mass. -/
theorem next_family (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a)
    {Q : Measure Pairs} (hq : RenewalBias L a Q) (j : ℕ)
    (A : Set Pairs) (hA : MeasurableSet[past j] A)
    (g : ℝ → Family → ℝ≥0∞) (hg : Measurable (Function.uncurry g)) :
    (∫⁻ p in A, g (height a j p) (p j).1 ∂Q) =
      ∫⁻ p in A, ∫⁻ f, g (height a j p) f *
        (childMass L (height a j p) f / ENNReal.ofReal (h L (height a j p))) ∂L ∂Q := by
  sorry

/-- §2.3. Sum a nonnegative function over the siblings at step j, at absolute heights. -/
def siblings (a : ℝ) (p : Pairs) (j : ℕ) (g : ℝ → ℝ≥0∞) : ℝ≥0∞ :=
  ∑' i : ℕ, if i = (p j).2 then 0
    else ((p j).1 i).elim 0 (fun z ↦ g (height a j p + z))

/-- §2.3. Expected contribution at age k of a fresh subtree, zero below the barrier. -/
def remaining (k : ℕ) (y : ℝ) : ℝ≥0∞ :=
  if 0 ≤ y then ENNReal.ofReal (Real.exp (-y) *
    RandomWalksConditionedToStayPositive.survival (stepLaw L 1) false y k) else 0

/-- §2.3. Exact conditional means with prescribed valid pairs, before real conversion. -/
theorem spine_means (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a)
    (n : ℕ) (p : Pairs) (hp : p ∈ stays a n) (hv : ∀ j < n, (p j).1 (p j).2 ≠ none) :
    (∫⁻ ω, killedSum (renewal L) a n (mark (ω, p)).1 ∂fieldLaw L) =
      ENNReal.ofReal (h L (height a n p)) +
        (∑ j ∈ Finset.range n, siblings a p j (fun y ↦ ENNReal.ofReal (h L y))) ∧
    (∫⁻ ω, killedSum (fun _ ↦ 1) a n (mark (ω, p)).1 ∂fieldLaw L) =
      ENNReal.ofReal (Real.exp (-(height a n p))) +
        ∑ j ∈ Finset.range n, siblings a p j (remaining L (n - j - 1)) := by
  sorry

/-- §2.3. Upper bound on the conditional mean given the entire sequence of pairs.
Including the selected child at each step only increases the bound. -/
theorem conditional_bound (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a)
    {Q : Measure Pairs} (hq : RenewalBias L a Q) :
    ∀ᵐ p ∂Q, ∀ n : ℕ,
      (∫⁻ ω, killedSum (renewal L) a n (mark (ω, p)).1 ∂fieldLaw L) ≤
        ENNReal.ofReal (h L (height a n p)) +
          ∑ j ∈ Finset.range n, childMass L (height a j p) (p j).1 := by
  sorry

/-! ## Layer 3. Sharp moment test -/

/-- §3.1. Positive displacement moment within one family. -/
def Z (f : Family) : ℝ :=
  (∑' i : ℕ, (f i).elim 0
    (fun z ↦ ENNReal.ofReal (max z 0 * Real.exp (-z)))).toReal

/-- §3.1. Chen's two logarithmic moments. -/
def LogMoments : Prop :=
  Integrable (fun f ↦ Y L 1 f * (max 0 (Real.log (Y L 1 f))) ^ 2) L ∧
  Integrable (fun f ↦ Z f * max 0 (Real.log (Z f))) L

/-- §3.1. A summable majorant under the renewal bias after capping at one. -/
def cost (a : ℝ) (j : ℕ) (p : Pairs) : ℝ≥0∞ :=
  min 1 (ENNReal.ofReal (Real.exp (-(height a j p) / 4) *
    (Y L 1 (p j).1 + Z (p j).1)))

/-- §3.1. The expected total capped cost is finite and vanishes at high starts. -/
theorem cost_bound (hb : Boundary L) (hm : LogMoments L) :
    ∃ b : ℝ → ℝ≥0∞, Tendsto b atTop (𝓝 0) ∧
      ∀ a : ℝ, 0 ≤ a → ∀ Q : Measure Pairs, RenewalBias L a Q →
        (∫⁻ p, ∑' j : ℕ, cost L a j p ∂Q) ≤ b a ∧ b a < ∞ := by
  sorry

/-- §3.2. If either test fails, arbitrarily large individual family masses occur
infinitely often under the renewal bias. -/
theorem large_families (hb : Boundary L) (hm : ¬ LogMoments L)
    {a : ℝ} (ha : 0 ≤ a) {Q : Measure Pairs} (hq : RenewalBias L a Q) :
    ∀ᵐ p ∂Q, limsup (fun j ↦ childMass L (height a j p) (p j).1) atTop = ∞ := by
  sorry

/-- §3.3. Mean preservation or vanishing for the killed martingale, at every start. -/
theorem truncated_criterion (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a) :
    (UniformIntegrable (H L a) 1 (fieldLaw L) ↔ LogMoments L) ∧
    (LogMoments L → (∫ ω, Hlim L a ω ∂fieldLaw L) = h L a ∧
      Tendsto (fun n ↦ eLpNorm (H L a n - Hlim L a) 1 (fieldLaw L)) atTop (𝓝 0)) ∧
    (¬ LogMoments L → ∀ᵐ ω ∂fieldLaw L, Hlim L a ω = 0) := by
  sorry

/-- §3.4. Branching identity after passing to the limit at a fixed barrier. -/
theorem truncated_recursion (hb : Boundary L) (hm : LogMoments L) {a : ℝ} (ha : 0 ≤ a) :
    ∀ᵐ ω ∂fieldLaw L, ENNReal.ofReal (Hlim L a ω) =
      ∑' i : ℕ, (ω [] i).elim 0 (fun z ↦
        ENNReal.ofReal (Hlim L (a + z) (subtree ω [i + 1]))) := by
  sorry

/-- §3.4. The smoothing equation is an identity on the original countable field. -/
theorem smoothing (hb : Boundary L) :
    ∀ᵐ ω ∂fieldLaw L, ENNReal.ofReal (derivativeLimit ω) =
      ∑' i : ℕ, r L 1 (ω []) i * ENNReal.ofReal (derivativeLimit (subtree ω [i + 1])) := by
  sorry

/-- §3.4. Sharp test, physical extinction and infinite mean in the nontrivial case. -/
theorem chen (hb : Boundary L) :
    (LogMoments L ↔ 0 < fieldLaw L {ω | 0 < derivativeLimit ω}) ∧
    (LogMoments L → (∀ᵐ ω ∂fieldLaw L, derivativeLimit ω = 0 ↔ Extinct ω) ∧
      (∫⁻ ω, ENNReal.ofReal (derivativeLimit ω) ∂fieldLaw L) = ∞) ∧
    (¬ LogMoments L → ∀ᵐ ω ∂fieldLaw L, derivativeLimit ω = 0) := by
  sorry

/-! ## Layer 4. Seneta–Heyde scaling -/

/-- §4.1. Bounded adapted functionals of the spine pairs can depend on the horizon. -/
theorem transfer (hb : Boundary L) {a : ℝ} (ha : 0 ≤ a)
    {Q : Measure Pairs} (hq : RenewalBias L a Q)
    (F : ℕ → Pairs → ℝ) (G : Pairs → ℝ)
    (hm : ∀ n, Measurable[past n] (F n)) (hg : Measurable G)
    (hbdd : ∃ C : ℝ, ∀ n p, |F n p| ≤ C)
    (hc : ∀ᵐ p ∂Q, Tendsto (fun n ↦ F n p) atTop (𝓝 (G p))) :
    Tendsto (fun n ↦ ∫ p, F n p ∂ProbabilityTheory.cond (pairsLaw L) (stays a n))
      atTop (𝓝 (∫ p, G p ∂Q)) := by
  sorry

/-- §4.2. Rescaled mass with killing at zero, including the starting mass. -/
def scaled (a : ℝ) (n : ℕ) (ω : Environment) : ℝ := Real.sqrt n * U a n ω

/-- §4.2. Tail first moment at a fixed positive threshold. -/
def tailMean (a ε : ℝ) (n : ℕ) : ℝ :=
  ∫ ω in {ω | ε ≤ scaled a n ω}, scaled a n ω ∂fieldLaw L

/-- §4.2. Starting mass times survival, with its precise asymptotic and uniform bound. -/
theorem mean_scaled (hb : Boundary L) :
    ∃ C : ℝ, 0 < C ∧ ∀ a : ℝ, 0 ≤ a →
      (∀ n, Integrable (U a n) (fieldLaw L) ∧
        (∫ ω, U a n ω ∂fieldLaw L) =
          Real.exp (-a) * RandomWalksConditionedToStayPositive.survival (stepLaw L 1) false a n ∧
        (∫ ω, U a n ω ∂fieldLaw L) ≤ C * h L a / Real.sqrt ((n : ℝ) + 1)) ∧
      Tendsto (fun n ↦ ∫ ω, scaled a n ω ∂fieldLaw L) atTop
        (𝓝 (RandomWalksConditionedToStayPositive.survivalConstant (stepLaw L 1) false * h L a)) := by
  sorry

/-- §4.2. The tail first moment is negligible relative to the starting harmonic weight
in the indicated order of limits. -/
theorem tail_estimate (hb : Boundary L) (hm : LogMoments L) {ε : ℝ} (he : 0 < ε) :
    Tendsto (fun a : ℝ ↦ (limsup (tailMean L a ε) atTop) / h L a) atTop (𝓝 0) := by
  sorry

/-- §4.3. The fixed-barrier version converges in L¹. -/
theorem killed_scaling (hb : Boundary L) (hm : LogMoments L) {a : ℝ} (ha : 0 ≤ a) :
    (∀ n, Integrable (scaled a n) (fieldLaw L)) ∧
    Tendsto (fun n ↦ eLpNorm (scaled a n -
      (RandomWalksConditionedToStayPositive.survivalConstant (stepLaw L 1) false) • Hlim L a)
        1 (fieldLaw L)) atTop (𝓝 0) := by
  sorry

/-- §4.4. Coefficient after removing the barrier. -/
def constantSH : ℝ :=
  Real.sqrt (2 / (Real.pi * (RandomWalksConditionedToStayPositive.sigma (stepLaw L 1)) ^ 2))

/-- §4.4. Seneta–Heyde scaling under the initial law and conditional on survival. -/
theorem seneta_heyde (hb : Boundary L) (hm : LogMoments L) :
    TendstoInMeasure (fieldLaw L) (fun n : ℕ ↦ Real.sqrt n • W L 1 n) atTop
      (constantSH L • derivativeLimit) ∧
    TendstoInMeasure (ProbabilityTheory.cond (fieldLaw L) {ω | ¬ Extinct ω})
      (fun n : ℕ ↦ Real.sqrt n • W L 1 n) atTop (constantSH L • derivativeLimit) := by
  sorry

end TauCetiRoadmap.CriticalBranchingRandomWalks
