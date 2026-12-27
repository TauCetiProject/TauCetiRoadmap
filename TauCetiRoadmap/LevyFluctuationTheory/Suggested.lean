module

public import Mathlib
public import TauCeti.MeasureTheory.Measure.NNReal
public import TauCeti.Probability.Distributions.Exponential.Basic
public import TauCeti.Probability.InfinitelyDivisible.Exponent
public import TauCeti.Probability.LevyProcesses.Basic
public import TauCeti.Probability.Process.SkorokhodSpace.Basic

/-!
# Fluctuations of real Lévy processes

**This file is not the roadmap.** The README is the specification. These are suggested
interfaces, never an exhaustive checklist. Each admitted theorem is a target.
The local coordinate σ-algebra and the scalar evaluation of the running supremum
specialize SkorokhodSpace §§1.4, 3.1 to the library carrier.
After importing, use `attribute [local instance] TauCetiRoadmap.LevyFluctuationTheory.coordSpace`
if no coordinate instance is active. The comap agrees definitionally with the one in
PositiveSelfSimilarMarkovProcesses. The comparison hypotheses in §3.3 specialize
SpectrallyPositiveLevyProcesses §§1.1, 1.4 to the pinned real path space, and the
stable exponent is the piecewise expression of StableSupremumLadder §3.1 at a174bcad3.
-/

@[expose] public section
noncomputable section

open MeasureTheory ProbabilityTheory Filter Set TauCeti TauCeti.Probability
open scoped NNReal ENNReal Topology

namespace TauCetiRoadmap.LevyFluctuationTheory

/-- The state space of paths. -/
abbrev D := Cadlag ℝ

/-- The coordinate space of SkorokhodSpace §1.4. -/
local instance coordSpace : MeasurableSpace (Cadlag ℝ) :=
  MeasurableSpace.comap (fun w : D ↦ (w : ℝ≥0 → ℝ)) inferInstance

/-- Coordinate process. -/
def X (t : ℝ≥0) (w : D) : ℝ := w t

/-- §1.1 Negation on the path space. -/
def dual (w : D) : D := Cadlag.ofFun fun t ↦ -w t

/-- §1.1 Supremum up to and including the observation time. -/
def peak (w : D) (t : ℝ≥0) : ℝ := sSup (w '' Iic t)

/-- §1.1 Earliest arrival of the running supremum at its terminal value. -/
def epoch (w : D) (t : ℝ≥0) : ℝ≥0 := sInf {s ∈ Iic t | peak w s = peak w t}

/-- A no-ties condition on the time-integrated marginals. -/
def DiffuseTime (Q : Measure D) : Prop :=
  ∀ᵐ t ∂nnvolume, Q {w | w t = 0} = 0

/-- §1.1 Both path statistics are jointly Borel. -/
theorem measurable_epoch_peak :
    Measurable fun p : D × ℝ≥0 ↦ (epoch p.1 p.2, peak p.1 p.2) := by sorry

variable {Q : Measure D}

/-- §1.1 Negation really negates all coordinates and is an involutive Borel map. -/
theorem dual_properties :
    (∀ (w : D) (t : ℝ≥0), dual w t = -w t) ∧ Measurable dual ∧ Function.Involutive dual :=
  by sorry

/-- §1.1 The dual of every Lévy process is Lévy. -/
theorem dual_law (h : IsLevyProcess X Q) : IsLevyProcess X (Q.map dual) := by sorry

/-- §1.1 Time-integrated absence of an atom at zero is preserved by negation. -/
theorem dual_diffuse (hQ : DiffuseTime Q) : DiffuseTime (Q.map dual) := by sorry

/-- §1.1 The excluded case has zero linear drift after removing compensation. -/
theorem diffuseTime_iff (h : IsLevyProcess X Q) {T : LevyTriplet}
    (ht : HasLevyTriplet (Q.map (X 1)) T) :
    ¬ DiffuseTime Q ↔ T.gaussVar = 0 ∧ IsFiniteMeasure T.levyMeasure ∧
      T.drift = ∫ y in {y : ℝ | |y| ≤ 1}, y ∂T.levyMeasure := by sorry

/-- §1.1 Actual records, before taking closure. -/
def records (w : D) := {t : ℝ≥0 | w t = peak w t}

/-- §1.1 Last point of the closed record set before or at the observation. -/
theorem last_record (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) :
    ∀ᵐ t ∂nnvolume, ∀ᵐ w ∂Q, IsGreatest (closure (records w) ∩ Iic t) (epoch w t) :=
  by sorry

/-- §1.1 At almost every horizon a left limit counts as an attainment. -/
theorem unique_epoch (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) :
    ∀ᵐ t ∂nnvolume, ∀ᵐ w ∂Q, ∀ s ∈ Iic t, (w s = peak w t ∨ Function.leftLim w s = peak w t) ↔
      s = epoch w t := by sorry

/-- §1.2 Path and independent exponential observation time. -/
def observed (Q : Measure D) (q : ℝ) : Measure (D × ℝ≥0) := Q.prod (nnrealExpMeasure q)

/-- §1.2 Time and height before splitting. -/
def beforePeak (p : D × ℝ≥0) := (epoch p.1 p.2, peak p.1 p.2)

/-- §1.2 Time and positive drawdown after splitting. -/
def afterPeak (p : D × ℝ≥0) := (p.2 - epoch p.1 p.2, peak p.1 p.2 - p.1 p.2)

/-- §1.2 Space-time Wiener–Hopf splitting. -/
theorem split (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) {q : ℝ} (hq : 0 < q) :
    IndepFun beforePeak afterPeak (observed Q q) ∧
    (observed Q q).map afterPeak = (observed (Q.map dual) q).map beforePeak := by sorry

/-- §1.2 Space-time Fourier factors use the opposite sign on the dual height. -/
theorem fourier_factors (h : IsLevyProcess X Q) (hQ : DiffuseTime Q)
    {q : ℝ} (hq : 0 < q) (u v : ℝ) :
    let χ := fun (t : ℝ≥0) (x : ℝ) ↦ Complex.exp (Complex.I * (↑(u * t + v * x) : ℂ))
    (∫ p, χ p.2 (p.1 p.2) ∂observed Q q) =
      (∫ p, χ (beforePeak p).1 (beforePeak p).2 ∂observed Q q) *
      (∫ p, χ (beforePeak p).1 (-(beforePeak p).2) ∂observed (Q.map dual) q) := by sorry

/-- §1.3 The exponential kernel in Fristedt's formula. -/
def integrand (Q : Measure D) (q b : ℝ) (t : ℝ≥0) : ℝ :=
  (∫ w in {w : D | 0 < w t},
    Real.exp (-(t : ℝ)) - Real.exp (-q * t - b * w t) ∂Q) / (t : ℝ)

/-- §1.3 The normalized Fristedt exponent for positive time discount. -/
def factor (Q : Measure D) (q b : ℝ) : ℝ :=
  Real.exp (∫ t, integrand Q q b t ∂nnvolume)

/-- §1.3 Absolute integrability, including at the singular endpoint. -/
theorem integrable_kernel (h : IsLevyProcess X Q) {q b : ℝ} (hq : 0 < q) (hb : 0 ≤ b) :
    Integrable (integrand Q q b) nnvolume ∧
    Integrable (fun t : ℝ≥0 ↦ (∫ w in {w : D | 0 < w t},
      |Real.exp (-(t : ℝ)) - Real.exp (-q * t - b * w t)| ∂Q) / (t : ℝ)) nnvolume := by sorry

/-- §1.3 Joint transform of the first factor. -/
theorem transform (h : IsLevyProcess X Q) (hQ : DiffuseTime Q)
    {q a b : ℝ} (hq : 0 < q) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (∫ p, Real.exp (-a * (epoch p.1 p.2 : ℝ) - b * peak p.1 p.2) ∂observed Q q) =
      factor Q q 0 / factor Q (q + a) b := by sorry

/-- §1.3 Reciprocal normalizations for the two ladder times. -/
theorem product (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) {q : ℝ} (hq : 0 < q) :
    factor Q q 0 * factor (Q.map dual) q 0 = q := by sorry

/-- §2.1 Immediate entry into the upper half-line. -/
def Regular (Q : Measure D) : Prop :=
  ∀ᵐ w ∂Q, ∀ t : ℝ≥0, 0 < t → 0 < peak w t

/-- §2.1 Regularity via a small-time divergence. -/
theorem regular_iff (h : IsLevyProcess X Q) :
    Regular Q ↔ (∫⁻ t in Ioo (0 : ℝ≥0) 1, Q {w | 0 < w t} / (t : ℝ≥0∞) ∂nnvolume) = ⊤ :=
  by sorry

/-- §2.1 At least one open half-line is entered immediately. -/
theorem regular_or (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) :
    Regular Q ∨ Regular (Q.map dual) := by sorry

/-- §2.1 An upward jump to a record cannot begin a flat interval of the supremum. -/
theorem record_jump (h : IsLevyProcess X Q) (hr : Regular Q) :
    ∀ᵐ w ∂Q, ∀ t ∈ records w, Function.leftLim w t < w t →
      ∀ s : ℝ≥0, t < s → w t < peak w s := by sorry

/-- §2.2 Unit exponential marks for the irregular case. -/
abbrev Ω := D × (ℕ → ℝ≥0)

/-- §2.2 The product with fresh marks. -/
def marked (Q : Measure D) : Measure Ω :=
  letI : IsProbabilityMeasure (nnrealExpMeasure 1) :=
    isProbabilityMeasure_nnrealExpMeasure one_pos
  Q.prod (Measure.infinitePi fun _ : ℕ ↦ nnrealExpMeasure 1)

/-- §2.2 A clock is jointly measurable, increases precisely on the closed record set,
and is continuous from zero on regular paths or counts scaled marks otherwise. -/
structure IsClock (Q : Measure D) (L : Ω → ℝ≥0 → ℝ≥0) : Prop where
  measurable : Measurable (Function.uncurry L)
  path : ∀ p, Monotone (L p) ∧ IsCadlag (L p)
  support : Regular Q → ∀ᵐ p ∂marked Q, ∀ s t : ℝ≥0, s < t →
    (L p s < L p t ↔ ((closure (records p.1)) ∩ Ioo s t).Nonempty)
  regular : Regular Q → ∀ᵐ p ∂marked Q, L p 0 = 0 ∧ Continuous (L p)
  irregular : ¬ Regular Q → ∃ c : ℝ≥0, 0 < c ∧ ∀ᵐ p ∂marked Q, ∀ t,
    (records p.1 ∩ Iic t).Finite ∧
      L p t = c * ∑ i ∈ Finset.range ((records p.1 ∩ Iic t).ncard), p.2 i

/-- §2.1 Stopped path, specializing SkorokhodSpace §1.5. -/
def stop (t : ℝ≥0) (w : D) : D := Cadlag.ofFun fun s ↦ w (min s t)

/-- §2.1 Restart the increments at a finite time. -/
def restart (t : ℝ≥0) (w : D) : D := Cadlag.ofFun fun s ↦ w (t + s) - w t

/-- §2.1 Stopping times for the completed right-continuous canonical filtration. -/
def Stopping (Q : Measure D) (τ : D → ℝ≥0∞) : Prop :=
  ∀ s t : ℝ≥0, s < t → ∃ B : Set D, MeasurableSet B ∧
    ∀ᵐ w ∂Q, τ w ≤ (s : ℝ≥0∞) ↔ stop t w ∈ B

/-- §2.1 First record from a stopping time, allowing no return. -/
def nextRecord (τ : D → ℝ≥0∞) (w : D) : ℝ≥0∞ :=
  ⨅ t ∈ records w, ⨅ (_ : τ w ≤ (t : ℝ≥0∞)), (t : ℝ≥0∞)

/-- §2.1 Restart on finite return, tested against the stopped path and the return time. -/
theorem return_restart (h : IsLevyProcess X Q) {τ : D → ℝ≥0∞} (ht : Stopping Q τ) :
    let σ := nextRecord τ
    Stopping Q σ ∧ (∀ᵐ w ∂Q, σ w ≠ ⊤ → (σ w).toNNReal ∈ records w) ∧
      ∀ B : Set (D × ℝ≥0), MeasurableSet B → ∀ C : Set D, MeasurableSet C →
        let E := {w : D | σ w ≠ ⊤ ∧ (stop (σ w).toNNReal w, (σ w).toNNReal) ∈ B}
        Q (E ∩ {w | restart (σ w).toNNReal w ∈ C}) = Q E * Q C := by sorry

/-- §2.2 Regular clocks are adapted path functionals additive at record stopping times. -/
structure Regenerates (Q : Measure D) (ℓ : D → ℝ≥0 → ℝ≥0) : Prop where
  clock : IsClock Q (fun p ↦ ℓ p.1)
  positive : ∀ᵐ w ∂Q, ∀ t : ℝ≥0, 0 < t → 0 < ℓ w t
  past : ∀ t : ℝ≥0, ∃ f : D → ℝ≥0, Measurable f ∧ ∀ᵐ w ∂Q, ℓ w t = f (stop t w)
  additive : ∀ τ, Stopping Q τ → ∀ᵐ w ∂Q, τ w ≠ ⊤ → (τ w).toNNReal ∈ records w →
    ∀ t, ℓ w ((τ w).toNNReal + t) = ℓ w (τ w).toNNReal + ℓ (restart (τ w).toNNReal w) t

/-- §2.2 Strict inverse with a cemetery value. -/
def A (L : Ω → ℝ≥0 → ℝ≥0) (p : Ω) (z : ℝ≥0) : ℝ≥0∞ :=
  ⨅ (t : ℝ≥0) (_ : z < L p t), (t : ℝ≥0∞)

/-- §2.2 Ascending ladder height with simultaneous killing. -/
def H (L : Ω → ℝ≥0 → ℝ≥0) (p : Ω) (z : ℝ≥0) : ℝ≥0∞ :=
  if A L p z = ⊤ then ⊤ else ENNReal.ofReal (peak p.1 (A L p z).toNNReal)

/-- §2.3 Killed increment tested against a Laplace character. -/
def test (L : Ω → ℝ≥0 → ℝ≥0) (p : Ω) (z u : ℝ≥0) (q b : ℝ) : ℝ :=
  if A L p (z + u) = ⊤ then 0 else
    Real.exp (-q * ((A L p (z + u)).toReal - (A L p z).toReal) -
      b * ((H L p (z + u)).toReal - (H L p z).toReal))

/-- §2.3 Inverse increments independent of the ladder past, conditional on survival.
The exponent includes the killing rate. -/
structure IsLadder (Q : Measure D) (L : Ω → ℝ≥0 → ℝ≥0) (κ : ℝ → ℝ → ℝ) : Prop where
  clock : IsClock Q L
  canonical : Regular Q → ∃ ℓ, Regenerates Q ℓ ∧ L = (fun p ↦ ℓ p.1)
  norm : κ 1 0 = 1
  starts : ∀ᵐ p ∂marked Q, A L p 0 = 0 ∧ H L p 0 = 0
  finite : ∀ᵐ p ∂marked Q, ∀ z, A L p z ≠ ⊤ → p.1 (A L p z).toNNReal = (H L p z).toReal
  law : ∀ (z u : ℝ≥0) (q b : ℝ), 0 ≤ q → 0 ≤ b →
    ∀ B : Set (ℝ≥0 → ℝ≥0∞ × ℝ≥0∞), MeasurableSet B →
    let E := {p : Ω | A L p z ≠ ⊤ ∧ (fun r ↦ (A L p (min r z), H L p (min r z))) ∈ B}
    (∫ p in E, test L p z u q b ∂marked Q) =
      (marked Q).real E * Real.exp (-(u : ℝ) * κ q b)

variable {L : Ω → ℝ≥0 → ℝ≥0} {κ : ℝ → ℝ → ℝ}

/-- §2.2 A regular clock can be chosen independently of the marks. -/
theorem exists_regular_clock (h : IsLevyProcess X Q) (hQ : DiffuseTime Q)
    (hr : Regular Q) :
    ∃ ℓ, Regenerates Q ℓ := by sorry

/-- §2.2 Continuous record clocks with restart differ by a deterministic change of scale. -/
theorem regular_clock_unique (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) (hr : Regular Q)
    {ℓ m : D → ℝ≥0 → ℝ≥0} (hl : Regenerates Q ℓ) (hm : Regenerates Q m) :
    ∃ c : ℝ≥0, 0 < c ∧ ∀ᵐ w ∂Q, ∀ t : ℝ≥0, m w t = c * ℓ w t := by sorry

/-- §2.3 Existence of the normalized local time and bivariate killed ladder law. -/
theorem exists_ladder (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) :
    ∃ L κ, IsLadder Q L κ := by sorry

/-- §2.3 The survival law keeps the cemetery term even at zero discount. -/
theorem survival (h : IsLevyProcess X Q) (hl : IsLadder Q L κ) (z : ℝ≥0) :
    (marked Q).real {p | A L p z ≠ ⊤} = Real.exp (-(z : ℝ) * κ 0 0) := by sorry

/-- §2.3 The complete paths of the ladder pair and the closed record set. -/
theorem ladder_paths (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) (hl : IsLadder Q L κ) :
    Measurable (Function.uncurry (A L)) ∧ Measurable (Function.uncurry (H L)) ∧
    ContinuousOn (Function.uncurry κ) (Ici (0 : ℝ) ×ˢ Ici 0) ∧
    ∀ᵐ p ∂marked Q, IsCadlag (A L p) ∧ IsCadlag (H L p) ∧ Monotone (A L p) ∧ Monotone (H L p) ∧
      closure {t : ℝ≥0 | ∃ z, A L p z = (t : ℝ≥0∞)} = closure (records p.1) := by sorry

/-- §2.3 One probability law for the unkilled pair matches every survival-conditioned prefix. -/
theorem unkilled (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) (hl : IsLadder Q L κ) :
    ∃ R : Measure (D × D), IsProbabilityMeasure R ∧
      (∀ᵐ w ∂R, Monotone w.1 ∧ Monotone w.2 ∧ w.1 0 = 0 ∧ w.2 0 = 0) ∧
      ∀ z : ℝ≥0,
        ((marked Q).restrict {p | A L p z ≠ ⊤}).map
          (fun p ↦ (fun u : ℝ≥0 ↦ ((A L p (min u z)).toReal, (H L p (min u z)).toReal))) =
        ENNReal.ofReal (Real.exp (-(z : ℝ) * κ 0 0)) •
          R.map (fun w ↦ (fun u : ℝ≥0 ↦ (w.1 (min u z), w.2 (min u z)))) := by sorry

/-- §2.4 Identification even when one side never makes a positive record. -/
theorem fristedt (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) (hl : IsLadder Q L κ)
    {q b : ℝ} (hq : 0 < q) (hb : 0 ≤ b) : κ q b = factor Q q b := by sorry

/-- §2.4 Continuity to the killing axis. -/
theorem boundary (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) (hl : IsLadder Q L κ)
    {b : ℝ} (hb : 0 ≤ b) : Tendsto (fun q ↦ factor Q q b) (𝓝[>] 0) (𝓝 (κ 0 b)) :=
  by sorry

/-- §3.1 Height potential extended by zero to negative arguments. -/
def V (Q : Measure D) (L : Ω → ℝ≥0 → ℝ≥0) (x : ℝ) : ℝ≥0∞ :=
  if 0 ≤ x then ∫⁻ z, marked Q {p | H L p z ≤ ENNReal.ofReal x} ∂nnvolume else 0

/-- §3.1 The discounted height potential at every nonnegative threshold. -/
theorem discounted_renewal (h : IsLevyProcess X Q) (hQ : DiffuseTime Q)
    (hl : IsLadder Q L κ) {q x : ℝ} (hq : 0 < q) (hx : 0 ≤ x) :
    (observed Q q) {p | peak p.1 p.2 ≤ x} / ENNReal.ofReal (factor Q q 0) =
      ∫⁻ z, ∫⁻ p in {p | H L p z ≤ ENNReal.ofReal x},
        ENNReal.ofReal (Real.exp (-q * (A L p z).toReal)) ∂marked Q ∂nnvolume := by sorry

/-- §3.1 Finite renewal mass at every level, strictly positive above zero. -/
theorem renewal_bounds (h : IsLevyProcess X Q) (hQ : DiffuseTime Q) (hl : IsLadder Q L κ)
    : Monotone (V Q L) ∧ (∀ x : ℝ, V Q L x < ⊤) ∧
      (∀ x : ℝ, 0 < x → 0 < V Q L x) := by sorry

/-- §3.1 Convergence at every threshold, including zero. -/
theorem tendsto_peak_div (h : IsLevyProcess X Q) (hQ : DiffuseTime Q)
    (hl : IsLadder Q L κ) {x : ℝ} (hx : 0 ≤ x) :
    Tendsto (fun q ↦ (observed Q q).real {p | peak p.1 p.2 ≤ x} / factor Q q 0)
      (𝓝[>] 0) (𝓝 (V Q L x).toReal) := by sorry

/-- §3.1 Laplace transform of the renewal function. -/
theorem renewal_laplace (h : IsLevyProcess X Q) (hQ : DiffuseTime Q)
    (hl : IsLadder Q L κ) {b : ℝ} (hb : 0 < b) :
    0 < κ 0 b ∧ IntegrableOn (fun x ↦ Real.exp (-b*x) * (V Q L x).toReal) (Ici 0) ∧
    b * (∫ x in Ici 0, Real.exp (-b*x) * (V Q L x).toReal) = 1 / κ 0 b := by sorry

/-- §3.2 The renewal function is continuous on the closed half-line. -/
theorem continuous_renewal (h : IsLevyProcess X Q) (hQ : DiffuseTime Q)
    (hl : IsLadder Q L κ) : ContinuousOn (V Q L) (Ici 0) := by sorry

/-- §3.2 Value at the origin distinguishes irregularity. -/
theorem renewal_zero_iff (h : IsLevyProcess X Q) (hQ : DiffuseTime Q)
    (hl : IsLadder Q L κ) : V Q L 0 = 0 ↔ Regular Q := by sorry

/-- §3.3 No negative jumps, excluding subordinators, as in SpectrallyPositiveLevyProcesses. -/
def SpectrallyPositive (Q : Measure D) : Prop :=
  IsLevyProcess X Q ∧ (∀ᵐ w : D ∂Q, ∀ t : ℝ≥0, Function.leftLim w t ≤ w t) ∧ ¬ ∀ᵐ w : D ∂Q, Monotone w

/-- §3.3 Driver log Laplace exponent on the nonnegative ray. -/
def psi (Q : Measure D) (s : ℝ) := Real.log (∫ w : D, Real.exp (-s * w 1) ∂Q)

/-- §3.3 The descending clock rescales by Φ(1). Here s = Φ(q) and c = Φ(1). -/
theorem descending (h : SpectrallyPositive Q) (hl : IsLadder (Q.map dual) L κ)
    {q b s c : ℝ} (hq : 0 < q) (hb : 0 ≤ b) (hs : 0 < s) (hc : 0 < c)
    (hs' : psi Q s = q) (hc' : psi Q c = 1) : κ q b = (s + b) / c := by sorry

/-- §3.3 Agreement with the normalized stable ladder exponent, including the diagonal. -/
theorem stable (h : SpectrallyPositive Q) (hl : IsLadder Q L κ)
    {α : ℝ} (ha : α ∈ Ioc 1 2) (hs : ∀ s : ℝ, 0 < s → psi Q s = s ^ α)
    {q b : ℝ} (hq : 0 ≤ q) (hb : 0 ≤ b) :
    κ q b = if q ^ (1 / α) = b then α * b ^ (α - 1)
      else (q - b ^ α) / (q ^ (1 / α) - b) := by sorry

end TauCetiRoadmap.LevyFluctuationTheory
