module

public import Mathlib
public import TauCeti.MeasureTheory.Measure.NNReal
public import TauCeti.Probability.Distributions.Exponential.Basic
public import TauCeti.Probability.LevyProcesses.PathLaw
public import TauCeti.Probability.Process.Filtration.Measurable
public import TauCeti.Probability.Process.SkorokhodSpace.Basic
public import TauCeti.Probability.Independence.Process.HasIndepIncrements
public import TauCeti.Probability.InfinitelyDivisible.Basic
public import TauCeti.Probability.InfinitelyDivisible.Exponent

/-!
# Positive self-similar Markov processes

**This file is not the roadmap.** The roadmap is `README.md`. These suggested signatures
illustrate the main targets. The README also specifies the supporting API, proofs and checks.

The pin supplies `TauCeti.Cadlag` and `TauCeti.IsLevyProcess`. The local measurable space
is the coordinate description of the Borel space in SkorokhodSpace §1.4. The two convergence
statements use the order-isomorphism criterion of its §1.2 to avoid a second topology.
The copy of the LevyProcesses §5.2 operator specializes its test to Schwartz functions
using the implemented triplet at roadmap revision fda68af93.
Time integrals use `TauCeti.nnvolume`. Each law family is written as the function underlying
a Markov kernel so that its construction has no admitted measurability proof fields.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set TauCeti
open scoped NNReal ENNReal Topology

namespace TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses

/-- The real càdlàg carrier, also used for the log driver. -/
abbrev D := Cadlag ℝ

/-- Coordinate σ-algebra, identified with the Borel one by SkorokhodSpace §1.4. -/
local instance coordSpace : MeasurableSpace (Cadlag ℝ) :=
  MeasurableSpace.comap (fun w : D ↦ (w : ℝ≥0 → ℝ)) inferInstance

/-- The right-continuous canonical filtration. -/
def history : Filtration ℝ≥0 (inferInstance : MeasurableSpace D) :=
  (Filtration.naturalOfMeasurable (fun (t : ℝ≥0) (w : D) ↦ w t)
    (fun t ↦ (measurable_pi_apply t).comp
      (show Measurable (fun w : D ↦ (w : ℝ≥0 → ℝ)) from Measurable.of_comap_le le_rfl))).rightCont

/-- Translation of a path as in SkorokhodSpace §1.5. -/
def shift (s : ℝ≥0) (w : D) : D := Cadlag.ofFun (fun t ↦ w (s + t))

/-- First entrance below the strict threshold, with infinity for an empty set. -/
def entrance (n : ℕ) (w : D) : ℝ≥0∞ :=
  ⨅ t : ℝ≥0, ⨅ (_ : w t < 1 / ((n : ℝ) + 1)), (t : ℝ≥0∞)

/-- The limit of first entrances into successively smaller open half-lines. -/
def life (w : D) : ℝ≥0∞ := ⨆ n : ℕ, entrance n w

/-- Strict positivity before the limit of entrance times and absorption thereafter. -/
def Regular (w : D) : Prop :=
  ∀ t : ℝ≥0, if (t : ℝ≥0∞) < life w then 0 < w t else w t = 0

/-- The restart identity, restricted only to finite stopping times on each path. -/
def Restarts (P : ℝ≥0 → Measure D) : Prop :=
  ∀ (x : ℝ≥0) (T : D → ℝ≥0∞) (hT : IsStoppingTime history T)
    (H : Set D), MeasurableSet[hT.measurableSpace] H →
    ∀ B : Set D, MeasurableSet B →
    P x {w | w ∈ H ∧ T w < ⊤ ∧ shift (T w).toNNReal w ∈ B} =
      ∫⁻ w in {w | w ∈ H ∧ T w < ⊤}, P (w (T w).toNNReal).toNNReal B ∂P x

/-- An absorbed nonnegative strong Markov family. No separation from zero is assumed. -/
structure Absorbed (P : ℝ≥0 → Measure D) : Prop where
  measurable : Measurable P
  prob : ∀ x, IsProbabilityMeasure (P x)
  paths : ∀ x : ℝ≥0, ∀ᵐ w ∂P x, w 0 = (x : ℝ) ∧ (∀ t, 0 ≤ w t) ∧
    ∀ s t : ℝ≥0, s ≤ t → w s = 0 → w t = 0
  restart : Restarts P

/-- Space multiplication by c and time multiplication by c^(-a). -/
def scale (a : ℝ) (c : ℝ≥0) (w : D) : D :=
  Cadlag.ofFun (fun t ↦ (c : ℝ) * w (t * c ^ (-a)))

/-- Power zero expresses multiplicative invariance. -/
def Scales (a : ℝ) (P : ℝ≥0 → Measure D) : Prop :=
  ∀ x c : ℝ≥0, 0 < c → (P x).map (scale a c) = P (c * x)

/-- A positive self-similar family with clock power a and zero absorbing. -/
def IsPssmp (a : ℝ) (P : ℝ≥0 → Measure D) : Prop :=
  0 < a ∧ Absorbed P ∧ Scales a P

variable {P : ℝ≥0 → Measure D} {Q : Measure D} {a b : ℝ} {w : D}

/-- §1.1. The stopping times used for restart in the separation theorem. -/
theorem entrance_stopping (n : ℕ) : IsStoppingTime history (entrance n) := by sorry

/-- §1.1. The value at the infimum can equal the threshold. -/
theorem entrance_le (n : ℕ) (h : entrance n w < ⊤) :
    w (entrance n w).toNNReal ≤ 1 / ((n : ℝ) + 1) := by sorry

/-- §1.1. The lifetime is observable even in the presence of left zeros. -/
theorem life_stopping : IsStoppingTime history life := by sorry

/-- §1.2. Scaling and restart exclude a left zero followed by a positive jump. -/
theorem regular_ae (h : Absorbed P) (hs : Scales a P) (x : ℝ≥0) :
    ∀ᵐ w ∂P x, Regular w := by sorry

/-- Weight at a live state. The indicator also matters when b = 0. -/
def weight (b y : ℝ) : ℝ≥0∞ := if 0 < y then ENNReal.ofReal (y ^ b) else 0

/-- Accumulated clock at a finite or infinite horizon. -/
def clock (b : ℝ) (w : D) (u : ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ s in {s : ℝ≥0 | (s : ℝ≥0∞) < u}, weight b (w s) ∂nnvolume

/-- A terminal plateau has empty strict upper level set. -/
def invClock (b : ℝ) (w : D) (t : ℝ≥0) : ℝ≥0∞ :=
  ⨅ s : ℝ≥0, ⨅ (_ : (t : ℝ≥0∞) < clock b w s), (s : ℝ≥0∞)

/-- Coordinate formula before checking the left limit at death. -/
def raw (b : ℝ) (w : D) (t : ℝ≥0) : ℝ :=
  if invClock b w t < ⊤ then w (invClock b w t).toNNReal else 0

/-- The bundled transformation. Its evaluation rule requires a càdlàg output. -/
def change (b : ℝ) (w : D) : D := Cadlag.ofFun (raw b w)

/-- §2.1. Finiteness of the inverse and recovery of the target time. -/
theorem inverse_spec (b : ℝ) (hw : Regular w) (t : ℝ≥0) :
    (invClock b w t < ⊤ ↔ (t : ℝ≥0∞) < clock b w ⊤) ∧
    ((t : ℝ≥0∞) < clock b w ⊤ →
      invClock b w t < life w ∧ clock b w (invClock b w t) = t) := by sorry

/-- §2.1. Recovery of source times strictly before death. -/
theorem inverse_clock (b : ℝ) (hw : Regular w) (s : ℝ≥0) (hs : (s : ℝ≥0∞) < life w) :
    clock b w s < ⊤ ∧ invClock b w (clock b w s).toNNReal = s := by sorry

/-- §2.1. Regularity before the terminal clock value and convergence to the source lifetime. -/
theorem inverse_regular (b : ℝ) (hw : Regular w) :
    StrictMonoOn (fun t : ℝ≥0 ↦ (invClock b w t).toNNReal)
      {t : ℝ≥0 | (t : ℝ≥0∞) < clock b w ⊤} ∧
    ContinuousOn (fun t : ℝ≥0 ↦ (invClock b w t).toNNReal)
      {t : ℝ≥0 | (t : ℝ≥0∞) < clock b w ⊤} ∧
    (0 < clock b w ⊤ →
      Tendsto (invClock b w)
        (Filter.comap (fun t : ℝ≥0 ↦ (t : ℝ≥0∞)) (𝓝[<] (clock b w ⊤)))
        (𝓝 (life w))) := by sorry

/-- §2.1. Substitution up to the open lifetime, even for an infinite integral. -/
theorem substitution (b : ℝ) (hw : Regular w) (f : ℝ≥0 → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ t in {t : ℝ≥0 | (t : ℝ≥0∞) < clock b w ⊤},
      f (invClock b w t).toNNReal ∂nnvolume) =
    ∫⁻ s : ℝ≥0, f s * weight b (w s) ∂nnvolume := by sorry

/-- §2.2. Joint Borel measurability, including the fallback of Cadlag.ofFun. -/
theorem change_measurable : Measurable (fun p : ℝ × D ↦ change p.1 p.2) := by sorry

/-- §2.2. Exactly when the boundary needs a new left limit. -/
theorem raw_cadlag_iff (b : ℝ) (hw : Regular w) :
    IsCadlag (raw b w) ↔ life w < ⊤ ∨ clock b w ⊤ = ⊤ ∨
      ∃ y : ℝ, Tendsto (fun s ↦ w s) atTop (𝓝 y) := by sorry

/-- §§2.2–2.3. Valid output, lifetime and reciprocal clock. -/
theorem change_spec (hw : Regular w) (hc : IsCadlag (raw b w)) :
    (∀ t, change b w t = raw b w t) ∧ Regular (change b w) ∧
    life (change b w) = clock b w ⊤ ∧ change (-b) (change b w) = w := by sorry

/-- §2.2. The left limit at a positive finite clock endpoint depends on the source lifetime. -/
theorem change_left_limit (hw : Regular w) (hc : IsCadlag (raw b w))
    (hpos : 0 < clock b w ⊤) (hfinite : clock b w ⊤ < ⊤) :
    (life w < ⊤ →
      Function.leftLim (change b w : ℝ≥0 → ℝ) (clock b w ⊤).toNNReal =
        Function.leftLim (w : ℝ≥0 → ℝ) (life w).toNNReal) ∧
    (life w = ⊤ → Tendsto (fun s ↦ w s) atTop
      (𝓝 (Function.leftLim (change b w : ℝ≥0 → ℝ) (clock b w ⊤).toNNReal))) := by sorry

/-- §2.3. Powers add on the common path, including the entire absorbed tail. -/
theorem clocks_add (hw : Regular w) (hc : IsCadlag (raw b w)) (c : ℝ) :
    clock c (change b w) ⊤ = clock (b + c) w ⊤ ∧
    raw c (change b w) = raw (b + c) w := by sorry

/-- §2.3. Restart of the inverse on survival, with infinity allowed on the right. -/
theorem inverse_restart (b : ℝ) (hw : Regular w) (t u : ℝ≥0)
    (ht : (t : ℝ≥0∞) < clock b w ⊤) :
    invClock b w (t + u) = invClock b w t +
      invClock b (shift (invClock b w t).toNNReal w) u := by sorry

/-- §3.1. Each deterministic level gives a possibly infinite stopping time. -/
theorem inverse_stopping (b : ℝ) (t : ℝ≥0) :
    IsStoppingTime history (fun w ↦ invClock b w t) := by sorry

/-- §3.1. A changed stopping time and a past event lift modulo null sets.
The lift is infinite on the absorbed part. -/
theorem lift_stopping {μ : Measure D}
    (hr : ∀ᵐ w ∂μ, Regular w ∧ IsCadlag (raw b w))
    (T : D → ℝ≥0∞) (hT : IsStoppingTime history T)
    (H : Set D) (hH : MeasurableSet[hT.measurableSpace] H) :
    ∃ (S : D → ℝ≥0∞) (hS : IsStoppingTime history S) (G : Set D),
      MeasurableSet[hS.measurableSpace] G ∧
      ∀ᵐ w ∂μ, S w = (if T (change b w) < ⊤ then
        invClock b w (T (change b w)).toNNReal else ⊤) ∧
        (S w < ⊤ ↔ T (change b w) < clock b w ⊤) ∧
        (S w < ⊤ → (w ∈ G ↔ change b w ∈ H)) := by sorry

/-- §3.2. Strong Markov transfer through finite as well as infinite clocks. -/
theorem change_absorbed (h : Absorbed P)
    (hr : ∀ x, ∀ᵐ w ∂P x, Regular w ∧ IsCadlag (raw b w)) :
    Absorbed (fun x ↦ (P x).map (change b)) := by sorry

/-- §3.2. Conditional restart of raw coordinates, independent of any terminal limit. -/
theorem raw_restart (h : Absorbed P) (x : ℝ≥0) (hr : ∀ᵐ w ∂P x, Regular w)
    (b : ℝ) (u v : ℝ≥0) (H : Set D)
    (hH : MeasurableSet[(inverse_stopping b u).measurableSpace] H)
    (B : Set ℝ) (hB : MeasurableSet B) :
    P x {w | w ∈ H ∧ (u : ℝ≥0∞) < clock b w ⊤ ∧ raw b w (u + v) ∈ B} =
      ∫⁻ w in {w | w ∈ H ∧ (u : ℝ≥0∞) < clock b w ⊤},
        P (raw b w u).toNNReal {z | raw b z v ∈ B} ∂P x := by sorry

/-- Independent killing time. The zero-rate law puts all mass at infinity. -/
def killLaw (k : ℝ≥0) : Measure ℝ≥0∞ :=
  if k = 0 then Measure.dirac ⊤ else (expMeasure (k : ℝ)).map ENNReal.ofReal

/-- Multiplicative process, with a jump to zero at killing. -/
def geom (x : ℝ≥0) (z : D × ℝ≥0∞) : D :=
  Cadlag.ofFun (fun s : ℝ≥0 ↦
    if (s : ℝ≥0∞) < z.2 then (x : ℝ) * Real.exp (z.1 s) else 0)

/-- Law of the independently killed multiplicative process. -/
def geoLaw (Q : Measure D) (k x : ℝ≥0) : Measure D :=
  (Q.prod (killLaw k)).map (geom x)

/-- Lamperti law with the starting point inside the integrand. -/
def lamperti (a : ℝ) (Q : Measure D) (k x : ℝ≥0) : Measure D :=
  (geoLaw Q k x).map (change a)

/-- The base exponential functional, stopped at e. -/
def exponential (a : ℝ) (z : D) (e : ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ s in {s : ℝ≥0 | (s : ℝ≥0∞) < e},
    ENNReal.ofReal (Real.exp (a * z s)) ∂nnvolume

variable (hQ : IsLevyProcess (fun t (z : D) ↦ z t) Q)
include hQ in
/-- §4.1. Independent killing does not reveal the residual lifetime. -/
theorem geometric_family (k : ℝ≥0) :
    Absorbed (geoLaw Q k) ∧ Scales 0 (geoLaw Q k) := by sorry

include hQ in
/-- §4.2. The zero driver is included. -/
theorem perpetual_criterion (ha : 0 < a) :
    (∀ᵐ z ∂Q, exponential a z ⊤ < ⊤ ↔ Tendsto (fun t ↦ z t) atTop atBot) ∧
    (Q {z | exponential a z ⊤ < ⊤} = 0 ∨ Q {z | exponential a z ⊤ < ⊤} = 1) := by sorry

include hQ in
/-- §4.3. Forward construction and the pathwise lifetime on the product. -/
theorem forward (ha : 0 < a) (k : ℝ≥0) :
    IsPssmp a (lamperti a Q k) ∧
    ∀ x : ℝ≥0, 0 < x → ∀ᵐ z ∂Q.prod (killLaw k),
      IsCadlag (raw a (geom x z)) ∧
      life (change a (geom x z)) =
        ENNReal.ofReal ((x : ℝ) ^ a) * exponential a z.1 z.2 ∧
      (∀ t : ℝ≥0, (t : ℝ≥0∞) < life (change a (geom x z)) →
        invClock a (geom 1 z) (t * x ^ (-a)) < z.2 ∧
        change a (geom x z) t =
          (x : ℝ) * Real.exp (z.1 (invClock a (geom 1 z) (t * x ^ (-a))).toNNReal)) ∧
      (∀ t : ℝ≥0, life (change a (geom x z)) ≤ (t : ℝ≥0∞) → change a (geom x z) t = 0) ∧
      (0 < k → Function.leftLim (change a (geom x z) : ℝ≥0 → ℝ)
        (life (change a (geom x z))).toNNReal =
          (x : ℝ) * Real.exp (Function.leftLim (z.1 : ℝ≥0 → ℝ) z.2.toNNReal)) := by sorry

include hQ in
/-- §4.3. A finite lifetime ends in a jump precisely in the positive-rate case. -/
theorem terminal_value (ha : 0 < a) (k x : ℝ≥0) (hx : 0 < x) :
    ∀ᵐ w ∂lamperti a Q k x, (0 < k → life w < ⊤) ∧
      (life w < ⊤ → (0 < Function.leftLim (w : ℝ≥0 → ℝ) (life w).toNNReal ↔ 0 < k)) := by sorry

/-- Finite measure of the log position on survival in reciprocal time, from start one. -/
def liveLog (a : ℝ) (P : ℝ≥0 → Measure D) (u : ℝ≥0) : Measure ℝ :=
  ((P 1).restrict {w | (u : ℝ≥0∞) < clock (-a) w ⊤}).map
    (fun w ↦ Real.log (raw (-a) w u))

/-- §5.1. Surviving log increments split at each reciprocal time. -/
theorem log_restart (h : IsPssmp a P) (x : ℝ≥0) (hx : 0 < x) (u v : ℝ≥0)
    (H : Set D) (hH : MeasurableSet[(inverse_stopping (-a) u).measurableSpace] H)
    (B : Set ℝ) (hB : MeasurableSet B) :
    P x {w | w ∈ H ∧ ((u + v : ℝ≥0) : ℝ≥0∞) < clock (-a) w ⊤ ∧
        Real.log (raw (-a) w (u + v) / raw (-a) w u) ∈ B} =
      P x {w | w ∈ H ∧ (u : ℝ≥0∞) < clock (-a) w ⊤} * liveLog a P v B := by sorry

/-- §5.2. Normalization identifies the rate and the entire unkilled path law. -/
theorem recover_log (h : IsPssmp a P) :
    ∃! d : Measure D × ℝ≥0, IsLevyProcess (fun t (z : D) ↦ z t) d.1 ∧
      ∀ u : ℝ≥0, liveLog a P u =
        ENNReal.ofReal (Real.exp (-(d.2 : ℝ) * (u : ℝ))) • d.1.map (fun z ↦ z u) := by sorry

/-- §5.3. The inverse clock recovers the joint killed path and killing time in law. -/
theorem reciprocal_law (h : IsPssmp a P) :
    ∃ (R : Measure D) (k : ℝ≥0), IsLevyProcess (fun t (z : D) ↦ z t) R ∧
      ∀ x : ℝ≥0, 0 < x →
        (∀ᵐ w ∂P x, IsCadlag (raw (-a) w)) ∧
        (P x).map (fun w ↦ (change (-a) w, clock (-a) w ⊤)) =
          (R.prod (killLaw k)).map (fun z ↦ (geom x z, z.2)) := by sorry

/-- §5.3. Correspondence at a fixed positive clock power. -/
theorem correspondence (ha : 0 < a) (P : ℝ≥0 → Measure D) :
    IsPssmp a P ↔ ∃! d : Measure D × ℝ≥0,
      IsLevyProcess (fun t (z : D) ↦ z t) d.1 ∧ P = lamperti a d.1 d.2 := by sorry

include hQ in
/-- §6.1. One driver gives the two processes on the same path. -/
theorem change_power (ha : 0 < a) (hb : 0 < b) (k x : ℝ≥0) :
    ∀ᵐ z ∂Q.prod (killLaw k),
      IsCadlag (raw (b - a) (change a (geom x z))) ∧
      change (b - a) (change a (geom x z)) = change b (geom x z) ∧
      clock (b - a) (change a (geom x z)) ⊤ = clock b (geom x z) ⊤ := by sorry

/-- Killed log-Laplace exponent on the finite exponential moment domain. -/
def psi (Q : Measure D) (k : ℝ≥0) (r : ℝ) : ℝ :=
  Real.log (∫ z, Real.exp (r * z 1) ∂Q) - (k : ℝ)

include hQ in
/-- §6.2. Nonnegative occupation before death. -/
theorem occupation_borel (ha : 0 < a) (k x : ℝ≥0) (hx : 0 < x)
    (f : ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ w, (∫⁻ t in {t : ℝ≥0 | (t : ℝ≥0∞) < life w}, f (w t) ∂nnvolume)
      ∂lamperti a Q k x) =
    ∫⁻ z, (∫⁻ s in {s : ℝ≥0 | (s : ℝ≥0∞) < z.2},
      f (geom x z s) * weight a (geom x z s) ∂nnvolume) ∂Q.prod (killLaw k) := by sorry

include hQ in
/-- §6.2. Occupation up to death, with the divergent branch. -/
theorem occupation (ha : 0 < a) (k x : ℝ≥0) (hx : 0 < x) (r : ℝ)
    (hm : Integrable (fun z ↦ Real.exp (r * z 1)) Q) :
    (∫⁻ w, clock (r - a) w ⊤ ∂lamperti a Q k x) =
      if psi Q k r < 0 then ENNReal.ofReal (-((x : ℝ) ^ r) / psi Q k r) else ⊤ := by sorry

/-- SkorokhodSpace §1.2 stated with the matching time changes as witnesses. -/
def Matches (v : ℕ → D) (w : D) : Prop :=
  ∃ l : ℕ → (ℝ≥0 ≃o ℝ≥0),
    TendstoUniformly (fun n t ↦ l n t) (fun t ↦ t) atTop ∧
    ∀ T : ℝ≥0, TendstoUniformlyOn (fun n t ↦ v n (l n t)) (fun t ↦ w t) atTop (Iic T)

/-- §6.3. Infinite source lifetime. Uniformly small tails suffice at continuous death. -/
theorem change_limit {v : ℕ → D} (h : Matches v w) (hw : Regular w)
    (hv : ∀ n, Regular (v n)) (hc : ∀ n, IsCadlag (raw b (v n)))
    (hl : life w = ⊤)
    (ht : clock b w ⊤ = ⊤ ∨ ∀ ε : ℝ, 0 < ε → ∃ U : ℝ≥0,
      ∀ᶠ n : ℕ in atTop, ∀ s : ℝ≥0, U ≤ s → v n s ≤ ε) :
    IsCadlag (raw b w) ∧ Matches (fun n ↦ change b (v n)) (change b w) := by sorry

/-- §6.3. Align the large drop, even if a small positive tail survives it. -/
theorem change_limit_jump {v : ℕ → D} (h : Matches v w) (hw : Regular w)
    (hv : ∀ n, Regular (v n)) (hc : ∀ n, IsCadlag (raw b (v n)))
    (hl : 0 < life w) (hf : life w < ⊤)
    (hvLife : Tendsto (fun n ↦ life (v n)) atTop (𝓝 (life w)))
    (hj : 0 < Function.leftLim (w : ℝ≥0 → ℝ) (life w).toNNReal) :
    Matches (fun n ↦ change b (v n)) (change b w) := by sorry

/-- First exit from a closed interval. An infimum may be on its boundary. -/
def exitTime (l r : ℝ) (w : D) : ℝ≥0∞ :=
  ⨅ t : ℝ≥0, ⨅ (_ : w t ∉ Icc l r), (t : ℝ≥0∞)

/-- Test on the multiplicative space, extended by zero at the absorbing state. -/
def logTest (g : SchwartzMap ℝ ℝ) (y : ℝ) : ℝ :=
  if 0 < y then g (Real.log y) else 0

/-- LevyProcesses §5.2, specialized to a real Schwartz test with the pin's triplet. -/
def logGenerator (T : LevyTriplet) (g : SchwartzMap ℝ ℝ) (z : ℝ) : ℝ :=
  T.drift * deriv g z + (T.gaussVar : ℝ) / 2 * iteratedDeriv 2 g z +
    ∫ y, (g (z + y) - g z - (if |y| ≤ 1 then y * deriv g z else 0)) ∂T.levyMeasure

/-- Interior operator, with the killing rate in driver time. -/
def interiorGenerator (a : ℝ) (k : ℝ≥0) (T : LevyTriplet) (g : SchwartzMap ℝ ℝ) (y : ℝ) : ℝ :=
  if 0 < y then y ^ (-a) * (logGenerator T g (Real.log y) - k * g (Real.log y)) else 0

/-- Observe at the earlier of t and exit, including overshoots. -/
def atExit (l r : ℝ) (t : ℝ≥0) (w : D) : ℝ :=
  w (min (t : ℝ≥0∞) (exitTime l r w)).toNNReal

include hQ in
/-- §6.4. Stopped Dynkin identity and pointwise generator inside the interval. -/
theorem stopped_generator (ha : 0 < a) (k x : ℝ≥0) (T : LevyTriplet)
    (hT : HasLevyTriplet (Q.map (fun z ↦ z 1)) T) (g : SchwartzMap ℝ ℝ)
    (l r : ℝ) (hl : 0 < l) (hlx : l < (x : ℝ)) (hxr : (x : ℝ) < r) :
    (∀ t : ℝ≥0,
      Integrable (fun w ↦ logTest g (atExit l r t w)) (lamperti a Q k x) ∧
      Integrable (fun w ↦ ∫ s in {s : ℝ≥0 | s < t ∧ (s : ℝ≥0∞) < exitTime l r w},
        interiorGenerator a k T g (w s) ∂nnvolume) (lamperti a Q k x) ∧
      (∫ w, logTest g (atExit l r t w) ∂lamperti a Q k x) - logTest g x =
      ∫ w, (∫ s in {s : ℝ≥0 | s < t ∧ (s : ℝ≥0∞) < exitTime l r w},
        interiorGenerator a k T g (w s) ∂nnvolume) ∂lamperti a Q k x) ∧
    Tendsto (fun t : ℝ≥0 ↦ (t : ℝ)⁻¹ *
      ((∫ w, logTest g (atExit l r t w) ∂lamperti a Q k x) - logTest g x))
      (𝓝[>] 0) (𝓝 (interiorGenerator a k T g x)) := by sorry

end TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses
