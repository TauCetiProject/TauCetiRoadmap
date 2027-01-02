module

public import Mathlib
public import TauCeti.Probability.GaltonWatson.Process
public import TauCeti.Probability.LevyProcesses.Basic
public import TauCeti.Probability.InfinitelyDivisible.Exponent
public import TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses.Suggested

/-!
# Continuous-state branching processes — target signatures

The roadmap is `README.md`. These signatures cover the Laplace flow, the two
directions of the additive Lamperti transform, extinction, stable branching
and convergence of rescaled generation sizes.

We import PositiveSelfSimilarMarkovProcesses for the absorbed families,
power clocks and path convergence test used in Layers 2–5 (§§1.1–1.2,
2.1–2.3 and 6.3 of that roadmap). These interfaces are absent from the
pinned library. From Layer 1 onwards we use its abbreviation `D` for
`TauCeti.Cadlag ℝ` and its coordinate measurable space, activated locally.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Filter Set TauCeti
open scoped NNReal ENNReal Topology

namespace TauCetiRoadmap.ContinuousStateBranchingProcesses

open TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses

attribute [local instance] coordSpace

/-! ## Layer 1. Mechanisms and the flow -/

/-- §1.1. A branching mechanism is indexed by a triplet supported on positive jumps. -/
def PositiveJumps (T : LevyTriplet) : Prop := T.levyMeasure (Iio 0) = 0

/-- §1.1. Local spelling of SpectrallyPositiveLevyProcesses §1.2's
`tripletLogLaplace` on `TauCeti.LevyTriplet`. The supplier uses a distinct
triplet structure. Only values on `Ici 0` enter the statements. -/
def mechanism (T : LevyTriplet) (s : ℝ) : ℝ :=
  -(T.drift * s) + (T.gaussVar : ℝ) * s ^ 2 / 2 +
    ∫ y, (Real.exp (-(s * y)) - 1 + if |y| ≤ 1 then s * y else 0) ∂T.levyMeasure

/-- §1.1. The law of SkorokhodSpace §4.4 with the time-one law specified by
InfinitelyDivisibleLawsAndTriangularArrays §3.2, written on Tau Ceti paths. -/
def Driver (T : LevyTriplet) (Q : Measure D) : Prop :=
  IsLevyProcess (fun t (z : D) ↦ z t) Q ∧ HasLevyTriplet (Q.map (fun z ↦ z 1)) T

/-- §1.2. The positive Laplace flow. Zero is fixed by convention. -/
def Flow (ψ : ℝ → ℝ) (u : ℝ≥0 → ℝ≥0 → ℝ) : Prop :=
  (∀ q : ℝ≥0, u 0 q = q) ∧ (∀ t, u t 0 = 0) ∧
  ∀ t q : ℝ≥0, 0 < q → 0 < u t q ∧
    HasDerivWithinAt (fun r : ℝ ↦ u r.toNNReal q) (-ψ (u t q)) (Ici 0) (t : ℝ)

/-- No integrable reciprocal on any interval at zero. Inversion is in ENNReal. -/
def Conservative (ψ : ℝ → ℝ) : Prop :=
  ∀ d : ℝ, 0 < d → (∫⁻ s in Ioo 0 d, (ENNReal.ofReal |ψ s|)⁻¹) = ⊤

variable {T : LevyTriplet} {Q : Measure D} {u : ℝ≥0 → ℝ≥0 → ℝ}
  {P : ℝ≥0 → Measure D}

/-- §1.1. The driver transform at nonnegative arguments, including subordinators. -/
theorem driver_laplace (hT : PositiveJumps T) (hQ : Driver T Q) (t s : ℝ≥0) :
    Integrable (fun z ↦ Real.exp (-(s : ℝ) * z t)) Q ∧
      (∫ z, Real.exp (-(s : ℝ) * z t) ∂Q) = Real.exp ((t : ℝ) * mechanism T s) := by sorry

/-- §1.1. Laplace exponents determine the triplet even at the boundary of the class. -/
theorem mechanism_injective (hT : PositiveJumps T) {S : LevyTriplet} (hS : PositiveJumps S)
    (h : EqOn (mechanism T) (mechanism S) (Ioi 0)) : T = S := by sorry

/-- §1.2. Global existence and uniqueness on positive Laplace parameters. -/
theorem existsUnique_flow (hT : PositiveJumps T) :
    ∃! v, Flow (mechanism T) v := by sorry

/-- §1.2. The conservativity test. -/
theorem conservative_iff (hT : PositiveJumps T) (hu : Flow (mechanism T) u) :
    Conservative (mechanism T) ↔ ∀ t, Tendsto (u t) (𝓝[>] 0) (𝓝 0) := by sorry

/-! ## Layer 2. The additive Lamperti construction -/

/-- §2.1. Stop the shifted path at the supplier's lifetime, including a possible start at zero. -/
def stopped (x : ℝ≥0) (z : D) : D :=
  let v := Cadlag.ofFun (fun t ↦ (x : ℝ) + z t)
  Cadlag.ofFun (fun t ↦ if (t : ℝ≥0∞) < life v then v t else 0)

/-- §2.1. The nonnegative process stopped at zero. -/
def killedLaw (Q : Measure D) (x : ℝ≥0) : Measure D := Q.map (stopped x)

/-- §2.1. Strong Markov transfer before changing time. -/
theorem stopped_absorbed (hT : PositiveJumps T) (hQ : Driver T Q) :
    Absorbed (killedLaw Q) ∧ ∀ x, ∀ᵐ w ∂killedLaw Q x, Regular w := by sorry

/-- §2.2. Exclude an infinite source lifetime compressed into finite target time. -/
def Safe (w : D) : Prop := life w < ⊤ ∨ clock (-1) w ⊤ = ⊤

/-- §2.2. Before conservativity is known, count finite extinction but discard explosion. -/
theorem clock_laplace (hT : PositiveJumps T) (hQ : Driver T Q) (hu : Flow (mechanism T) u)
    (x t q : ℝ≥0) (hq : 0 < q) :
    (∫ w in {w : D | life w < ⊤ ∨ (t : ℝ≥0∞) < clock (-1) w ⊤},
      Real.exp (-(q : ℝ) * raw (-1) w t) ∂killedLaw Q x) =
        Real.exp (-(x : ℝ) * u t q) := by sorry

/-- §2.2. Conservativity is precisely absence of clock explosion. -/
theorem safe_iff (hT : PositiveJumps T) (hQ : Driver T Q) (x : ℝ≥0) (hx : 0 < x) :
    (∀ᵐ w ∂killedLaw Q x, Safe w) ↔ Conservative (mechanism T) := by sorry

/-- §2.3. Add two independent population paths. -/
def addPaths (p : D × D) : D := Cadlag.ofFun (fun t ↦ p.1 t + p.2 t)

/-- The branching law on the whole trajectory. -/
def Branching (P : ℝ≥0 → Measure D) : Prop :=
  Absorbed P ∧ ∀ x y, ((P x).prod (P y)).map addPaths = P (x + y)

/-- One-time Laplace transforms from every initial mass. -/
def Transforms (P : ℝ≥0 → Measure D) (u : ℝ≥0 → ℝ≥0 → ℝ) : Prop :=
  ∀ x t q : ℝ≥0, (∫ z, Real.exp (-(q : ℝ) * z t) ∂P x) = Real.exp (-(x : ℝ) * u t q)

/-- Lamperti's additive construction. -/
def population (Q : Measure D) (x : ℝ≥0) : Measure D :=
  (killedLaw Q x).map (change (-1))

/-- §2.3. The law and its Laplace semigroup. -/
theorem lamperti_forward (hT : PositiveJumps T) (hQ : Driver T Q)
    (hc : Conservative (mechanism T)) (hu : Flow (mechanism T) u) :
    Branching (population Q) ∧ Transforms (population Q) u := by sorry

/-- §2.3. Uniqueness from the semigroup among absorbed strong Markov families. -/
theorem law_unique {R : ℝ≥0 → Measure D} (hP : Absorbed P) (hR : Absorbed R)
    (hp : Transforms P u) (hr : Transforms R u) : P = R := by sorry

/-! ## Layer 3. Recovering the driver -/

/-- §3.1. Recover the mechanism intrinsically. -/
theorem branching_mechanism (h : Branching P) :
    ∃! S : LevyTriplet, PositiveJumps S ∧ Conservative (mechanism S) ∧
      ∃ v, Flow (mechanism S) v ∧ Transforms P v := by sorry

/-- §3.2. The inverse time change recovers the shifted driver stopped at zero. -/
theorem recover_driver (h : Branching P) (hT : PositiveJumps T) (hQ : Driver T Q)
    (hu : Flow (mechanism T) u) (hp : Transforms P u) (x : ℝ≥0) :
    (P x).map (change 1) = killedLaw Q x ∧
    ∀ᵐ z ∂P x, Regular z ∧ IsCadlag (raw 1 z) ∧
      life (change 1 z) = clock 1 z ⊤ ∧ change (-1) (change 1 z) = z := by sorry

/-! ## Layer 4. Extinction and scaling -/

/-- §4.1. Grey's tail condition includes ultimate strict positivity. -/
def Grey (ψ : ℝ → ℝ) : Prop :=
  ∃ d : ℝ, 0 < d ∧ (∀ s ∈ Ici d, 0 < ψ s) ∧ IntegrableOn (fun s ↦ (ψ s)⁻¹) (Ioi d)

/-- §4.1. At a positive time, extinction has positive probability exactly under Grey. -/
theorem extinction_iff (h : Branching P) (hT : PositiveJumps T)
    (hu : Flow (mechanism T) u) (hp : Transforms P u) (x t : ℝ≥0) (hx : 0 < x) (ht : 0 < t) :
    0 < (P x).real {z | life z ≤ t} ↔ Grey (mechanism T) := by sorry

/-- §4.1. The inverse tail integral is taken above the largest nonnegative root. -/
theorem extinction_by_time (h : Branching P) (hT : PositiveJumps T)
    (hu : Flow (mechanism T) u) (hp : Transforms P u) (hg : Grey (mechanism T))
    (t : ℝ≥0) (ht : 0 < t) :
    ∃ v : ℝ, (∀ y : ℝ, (sSup {s : ℝ | 0 ≤ s ∧ mechanism T s = 0} < y ∧
      (∫ s in Ioi y, (mechanism T s)⁻¹) = (t : ℝ)) ↔ y = v) ∧
      ∀ x : ℝ≥0, (P x).real {z | life z ≤ t} = Real.exp (-(x : ℝ) * v) := by sorry

/-- §4.1. Infinite-time extinction probability in the Grey regime. -/
theorem extinction_prob (h : Branching P) (hT : PositiveJumps T)
    (hu : Flow (mechanism T) u) (hp : Transforms P u) (hg : Grey (mechanism T)) (x : ℝ≥0) :
    (P x).real {z | life z < ⊤} =
      Real.exp (-(x : ℝ) * sSup {s : ℝ | 0 ≤ s ∧ mechanism T s = 0}) := by sorry

/-- §4.2. Realize the stable mechanism, its driver and the resulting population law. -/
theorem exists_stable_branching {α : ℝ} (ha : α ∈ Ioc 1 2) :
    ∃ (S : LevyTriplet) (R : Measure D) (v : ℝ≥0 → ℝ≥0 → ℝ),
      PositiveJumps S ∧ Driver S R ∧ (∀ s : ℝ, 0 < s → mechanism S s = s ^ α) ∧
      Conservative (mechanism S) ∧ Flow (mechanism S) v ∧
      Branching (population R) ∧ Transforms (population R) v := by sorry

/-- §4.2. Self-similarity, the stable Laplace flow and the fixed-time extinction law.
For `1 < α < 2` the flow at positive parameters agrees with StableHeightProcess §3.6.
Here the formula also covers the Gaussian endpoint `α = 2`. -/
theorem stable_case (h : Branching P) (hT : PositiveJumps T) (hu : Flow (mechanism T) u)
    (hp : Transforms P u) {α : ℝ} (ha : α ∈ Ioc 1 2)
    (hs : ∀ s : ℝ, 0 < s → mechanism T s = s ^ α) :
    IsPssmp (α - 1) P ∧
    (∀ t q : ℝ≥0, 0 < q →
      u t q = ((q : ℝ) ^ (1 - α) + (α - 1) * (t : ℝ)) ^ (-1 / (α - 1))) ∧
    ∀ x t : ℝ≥0, 0 < t →
      (P x).real {z | life z ≤ t} =
        Real.exp (-(x : ℝ) * (((α - 1) * (t : ℝ)) ^ (-1 / (α - 1)))) := by sorry

/-! ## Layer 5. From generations to continuous masses -/

/-- §5.1. One generation on mass scale b and time scale r. -/
def row (ν : Measure ℕ) (b r s : ℝ) : ℝ :=
  r * (s + b * Real.log (∫ k, Real.exp (-s * (k : ℝ) / b) ∂ν))

/-- §5.1. The branching chain iterates its one-step negative log Laplace exponent. -/
def iterateRow (ν : Measure ℕ) (b r : ℝ) (k : ℕ) (s : ℝ) : ℝ :=
  (fun q ↦ q - row ν b r q / r)^[k] s

/-- §5.1. Euler convergence with moving initial tests and rounded generation gaps. -/
theorem row_converges (hT : PositiveJumps T) (hu : Flow (mechanism T) u)
    (ν : ℕ → Measure ℕ) [∀ n, IsProbabilityMeasure (ν n)]
    (b r : ℕ → ℝ) (hb : ∀ᶠ n in atTop, 0 < b n) (hr : Tendsto r atTop atTop)
    (ha : ∀ s : ℝ, 0 < s → Tendsto (fun n ↦ row (ν n) (b n) (r n) s) atTop (𝓝 (mechanism T s)))
    (q H : ℝ≥0) (hq : 0 < q) (p : ℕ → ℝ) (hp : Tendsto p atTop (𝓝 (q : ℝ)))
    (k : ℕ → ℝ≥0 → ℕ)
    (hk : TendstoUniformlyOn (fun n t ↦ (k n t : ℝ) / r n) (fun t ↦ (t : ℝ)) atTop (Iic H)) :
    TendstoUniformlyOn (fun n t ↦ iterateRow (ν n) (b n) (r n) (k n t) (p n))
      (fun t ↦ u t q) atTop (Iic H) := by sorry

/-- §5.2. Population in generation floor(rt), divided by b. -/
def scaled (b r : ℝ) (z : ℕ → ℕ) : D :=
  Cadlag.ofFun (fun t : ℝ≥0 ↦ (z ⌊r * (t : ℝ)⌋₊ : ℝ) / b)

/-- A bounded continuous J1 test via the order-isomorphism criterion. -/
def Test (g : D → ℝ) : Prop :=
  (∃ C : ℝ, ∀ z, |g z| ≤ C) ∧ ∀ v w, Matches v w → Tendsto (fun n ↦ g (v n)) atTop (𝓝 (g w))

/-- §5.2. Functional scaling limit of Bienaymé–Galton–Watson generation sizes. -/
theorem bgw_limit (h : Branching P) (hT : PositiveJumps T) (hu : Flow (mechanism T) u)
    (hp : Transforms P u) (ν : ℕ → Measure ℕ) [∀ n, IsProbabilityMeasure (ν n)]
    (b r : ℕ → ℝ) (hb : ∀ᶠ n in atTop, 0 < b n) (hr : Tendsto r atTop atTop)
    (ha : ∀ s : ℝ, 0 < s → Tendsto (fun n ↦ row (ν n) (b n) (r n) s) atTop (𝓝 (mechanism T s)))
    (j : ℕ → ℕ) (x : ℝ≥0) (hx : Tendsto (fun n ↦ (j n : ℝ) / b n) atTop (𝓝 (x : ℝ)))
    (g : D → ℝ) (hg : Test g) :
    Tendsto (fun n ↦ ∫ z, g (scaled (b n) (r n) z)
      ∂TauCeti.Probability.markovChainLaw (Measure.dirac (j n)) (Measure.gwKernel (ν n)))
      atTop (𝓝 (∫ z, g z ∂P x)) := by sorry

/-- §5.3. Walk domain of attraction implies the row hypothesis for a stable driver. -/
theorem stable_row (hT : PositiveJumps T) (hQ : Driver T Q)
    {α : ℝ} (ha : α ∈ Ioc 1 2) (hs : ∀ s : ℝ, 0 < s → mechanism T s = s ^ α)
    (ν : Measure ℕ) [IsProbabilityMeasure ν] (b : ℕ → ℝ)
    (hb : Tendsto b atTop atTop)
    (hwalk : ∀ g : ℝ → ℝ, Continuous g → (∃ C : ℝ, ∀ y, |g y| ≤ C) →
      Tendsto (fun n : ℕ ↦ ∫ k, g (((k : ℝ) - (n : ℝ)) / b n) ∂ν.convolutionPower n)
        atTop (𝓝 (∫ z, g (z 1) ∂Q))) (s : ℝ) (hs' : 0 < s) :
    Tendsto (fun n ↦ row ν (b n) ((n : ℝ) / b n) s) atTop (𝓝 (s ^ α)) := by sorry
