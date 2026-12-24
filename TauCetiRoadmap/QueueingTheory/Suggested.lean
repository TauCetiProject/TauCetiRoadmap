module

public import Mathlib
public import TauCeti.Probability.Renewal.Count

/-!
# Little's law and sample-path queueing theory: suggested interfaces

**This file is not the roadmap.** The roadmap is `README.md`. These are suggested forms,
not an exhaustive checklist of its basic API. Every numbered section 0.1–6.3 has a matching
section below; the README's interface correspondence table lists the headline declarations.
The main result is `CustomerPath.little_law` in §4.3. Section 5 derives the waiting-area,
utilization and throughput properties from that trace/conservation development; §6 contains
the M/M/1 application. Definitions have concrete bodies. `sorry` marks unproved targets,
including dependency bridges; it does not certify a completed implementation.

## External dependency: LindleyRecursionAndQueueRuinDuality

LindleyRecursionAndQueueRuinDuality §1.1 and Layer 4 Examples

LindleyRecursionAndQueueRuinDuality §1.1 supplies the recursion used in Layers 0, 2 and 3.
Its §2.3, combined with RuinTheory §4.2 as in its Layer 4 Examples, supplies the M/M/1
waiting-tail limit used in §6.3. Neither a waiting kernel nor invariant-measure uniqueness
is a target of this file.

Roadmap files do not import one another, so `SharedLindley.lindley` is an explicit, concrete
mirror of the supplier's recursion used to elaborate these interfaces. It repeats the supplier
equation rather than introducing a second mathematical recursion; the two-input adapter below
is the only additional spelling. The dependency bridge `QueueInput.waiting_tail_tendsto_mm1`
and the interfaces with `sorry` bodies are explicitly marked. Successful elaboration validates their types,
not their proofs.

The `CustomerPath` portions of Layers 1 and 4 use only traces and existing integration/limit
APIs. The customer-trace interfaces do not depend on the supplier; the random §4.3 bridges do.
Layer 6's distributional limits do not assert convergence
of expectations, almost-sure sojourn averages or a stationary calendar-time population law.
-/

@[expose] public section

noncomputable section

open scoped Classical

open MeasureTheory ProbabilityTheory Filter Set
open scoped BigOperators Topology NNReal

namespace TauCetiRoadmap.QueueingTheory

/-! ## 0.1 Shared waiting times and joint comparison
Supplier: LindleyRecursionAndQueueRuinDuality §1.1. -/

namespace SharedLindley

/-- Concrete local mirror of the supplier's §1.1 recursion. -/
def lindley (initial : ℝ) (ξ : ℕ → ℝ) : ℕ → ℝ
  | 0 => initial
  | n + 1 => max (lindley initial ξ n + ξ n) 0

end SharedLindley

/-- Two-input adapter to the shared recursion at increments `s - u` (README §0.1). -/
def lindley (u s : ℕ → ℝ) (initial : ℝ) : ℕ → ℝ :=
  SharedLindley.lindley initial (fun n => s n - u n)

/-- Layer 0: comparison does not require physical nonnegativity hypotheses. -/
theorem lindley_mono_input {u v s r : ℕ → ℝ} {c e : ℝ}
    (hu : ∀ n, v n ≤ u n) (hs : ∀ n, s n ≤ r n) (hc : c ≤ e) (n : ℕ) :
    lindley u s c n ≤ lindley v r e n := by
  sorry

/-- §0.1. Only the first `n` input coordinates affect customer `n`. -/
theorem lindley_congr_prefix {u v s r : ℕ → ℝ} {c : ℝ} {n : ℕ}
    (hu : ∀ i < n, u i = v i) (hs : ∀ i < n, s i = r i) :
    lindley u s c n = lindley v r c n := by
  sorry

/-! ## 0.2 Domination and empty waiting -/

/-- §0.2. Domination at empty initial condition, without gap moments. -/
theorem lindley_le_sum_service (u s : ℕ → ℝ)
    (hu : ∀ n, 0 ≤ u n) (hs : ∀ n, 0 ≤ s n) (n : ℕ) :
    0 ≤ lindley u s 0 n ∧ lindley u s 0 n ≤ ∑ i ∈ Finset.range n, s i := by
  sorry

/-- §0.2. No waiting when each service fits within the following gap. -/
theorem lindley_eq_zero (u s : ℕ → ℝ) (h : ∀ n, s n ≤ u n) (n : ℕ) :
    lindley u s 0 n = 0 := by
  sorry

/-! ## 1.1 Trace and arrival count -/

/-- A trace with ordered, locally finite arrivals and finite departures. -/
structure CustomerPath where
  arrival : ℕ → ℝ
  departure : ℕ → ℝ
  arrival_nonneg : ∀ n, 0 ≤ arrival n
  arrival_le_departure : ∀ n, arrival n ≤ departure n
  arrival_monotone : Monotone arrival
  arrival_tendsto : Tendsto arrival atTop atTop

namespace CustomerPath

/-- The first arrival strictly after the horizon; construction uses nonexplosion. -/
def count (p : CustomerPath) (T : ℝ) : ℕ :=
  Nat.find ((p.arrival_tendsto.eventually_gt_atTop T).exists)

/-- Layer 1: endpoint-inclusive arrival counting. -/
theorem count_spec (p : CustomerPath) (T : ℝ) (n : ℕ) :
    n < p.count T ↔ p.arrival n ≤ T := by
  classical
  unfold count
  constructor
  · intro hn
    exact le_of_not_gt (Nat.find_min _ hn)
  · intro hn
    by_contra h
    have hle := p.arrival_monotone (le_of_not_gt h)
    have hgt := Nat.find_spec ((p.arrival_tendsto.eventually_gt_atTop T).exists)
    linarith

/-! ## 1.2 Presence, departures and customer sums -/

/-- A customer's half-open presence indicator. -/
def presence (p : CustomerPath) (n : ℕ) : ℝ → ℝ :=
  (Ico (p.arrival n) (p.departure n)).indicator (fun _ => 1)

/-- Population including service, using half-open presence intervals (1.2). -/
def population (p : CustomerPath) (t : ℝ) : ℝ := ∑' n, p.presence n t

/-- Complete sojourn of the arrival cohort, including unfinished customers (1.2). -/
def totalSojourn (p : CustomerPath) (T : ℝ) : ℝ :=
  ∑ n ∈ Finset.range (p.count T), (p.departure n - p.arrival n)

/-- Unfinished time beyond the horizon for the arrival cohort (1.2). -/
def residual (p : CustomerPath) (T : ℝ) : ℝ :=
  ∑ n ∈ Finset.range (p.count T), max (p.departure n - T) 0

/-- Time-average population on the observation interval (1.2). -/
def meanPopulation (p : CustomerPath) (T : ℝ) : ℝ :=
  (∫ t in Ico 0 T, p.population t) / T

/-- Arrival count divided by the horizon (1.2). -/
def arrivalRate (p : CustomerPath) (T : ℝ) : ℝ := (p.count T : ℝ) / T

/-- Complete-sojourn cohort mean, zero for an empty cohort (1.2). -/
def meanSojourn (p : CustomerPath) (T : ℝ) : ℝ :=
  p.totalSojourn T / (p.count T : ℝ)

/-- The population reduces to the finite arrival cohort on bounded horizons. -/
theorem population_eq_sum (p : CustomerPath) {T t : ℝ} (_hT : 0 ≤ T) (ht : t ≤ T) :
    p.population t = ∑ n ∈ Finset.range (p.count T), p.presence n t := by
  apply tsum_eq_sum
  intro n hn
  have ha : T < p.arrival n := by
    by_contra h
    exact hn (Finset.mem_range.mpr ((p.count_spec T n).mpr (le_of_not_gt h)))
  apply indicator_of_notMem
  intro h
  exact (not_le_of_gt (lt_of_le_of_lt ht ha)) h.1

/-- Each customer's presence indicator is integrable. -/
theorem integrable_presence (p : CustomerPath) (n : ℕ) :
    Integrable (p.presence n) := by
  exact (integrableOn_const (C := (1 : ℝ)) (by simp : volume (Ico (p.arrival n) (p.departure n)) ≠ ⊤)
    : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Ico (p.arrival n) (p.departure n))).integrable_indicator
      measurableSet_Ico

/-- The presence integral is the length of the clipped customer interval. -/
theorem integral_presence (p : CustomerPath) {T : ℝ} {n : ℕ}
    (hn : p.arrival n ≤ T) :
    (∫ t in Ico 0 T, p.presence n t) = min (p.departure n) T - p.arrival n := by
  rw [presence, setIntegral_indicator measurableSet_Ico, Ico_inter_Ico,
    max_eq_right (p.arrival_nonneg n), min_comm, setIntegral_const,
    Real.volume_real_Ico_of_le (le_min (p.arrival_le_departure n) hn)]
  simp

/-- §1.1. The arrival count diverges, including with an arbitrary first arrival. -/
theorem count_tendsto (p : CustomerPath) : Tendsto p.count atTop atTop := by
  sorry

/-- §1.2. Departure counts use the finite arrival cohort, without departure ordering. -/
def departureCount (p : CustomerPath) (T : ℝ) : ℕ :=
  ((Finset.range (p.count T)).filter (fun n => p.departure n ≤ T)).card

/-- §1.2. Counts and half-open presence use the same endpoint convention. -/
theorem population_eq_count_sub_departureCount (p : CustomerPath) (T : ℝ) :
    p.population T = (p.count T : ℝ) - (p.departureCount T : ℝ) := by
  sorry

/-- §1.2. Bounded-horizon population integration is a pathwise statement. -/
theorem integrableOn_population (p : CustomerPath) {T : ℝ} (hT : 0 ≤ T) :
    IntegrableOn p.population (Ico 0 T) := by
  sorry

end CustomerPath

/-! ## 2.1 Inputs and library arrivals -/

/-- Random inputs do not require independence, stationarity or nonexplosion. -/
structure QueueInput (Ω : Type*) [MeasurableSpace Ω]
    (P : Measure Ω) [IsProbabilityMeasure P] where
  interarrival : ℕ → Ω → ℝ≥0
  service : ℕ → Ω → ℝ
  measurable_interarrival : ∀ n, Measurable (interarrival n)
  measurable_service : ∀ n, Measurable (service n)
  service_nonneg : ∀ n, ∀ᵐ ω ∂P, 0 ≤ service n ω

namespace QueueInput

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- §2.1. Canonical representation of real gaps that are nonnegative almost surely. -/
def ofRealGaps (u s : ℕ → Ω → ℝ) (hu : ∀ n, Measurable (u n))
    (hs : ∀ n, Measurable (s n)) (hs0 : ∀ n, ∀ᵐ ω ∂P, 0 ≤ s n ω) : QueueInput Ω P where
  interarrival := fun n ω => (u n ω).toNNReal
  service := s
  measurable_interarrival := fun n => (hu n).real_toNNReal
  measurable_service := hs
  service_nonneg := hs0

/-- §2.1. The real-gap adapter agrees with the raw inputs on one common event. -/
theorem ofRealGaps_interarrival_ae (u s : ℕ → Ω → ℝ)
    (hu : ∀ n, Measurable (u n)) (hs : ∀ n, Measurable (s n))
    (hu0 : ∀ n, ∀ᵐ ω ∂P, 0 ≤ u n ω) (hs0 : ∀ n, ∀ᵐ ω ∂P, 0 ≤ s n ω) :
    ∀ᵐ ω ∂P, ∀ n, ((ofRealGaps u s hu hs hs0).interarrival n ω : ℝ) = u n ω := by
  sorry

/-- Library partial-sum arrivals, coerced to real time (2.1). -/
def arrivalTime (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) : ℝ :=
  (TauCeti.Probability.arrival Q.interarrival n ω : ℝ)

/-! ## 2.2 FIFO construction and physical order -/

/-- Empty-initial-condition waiting times from the shared recursion (2.2). -/
def waitingTime (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) : ℝ :=
  lindley (fun i => (Q.interarrival i ω : ℝ)) (fun i => Q.service i ω) 0 n

/-- Arrival plus waiting time (2.2). -/
def serviceStart (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) : ℝ :=
  Q.arrivalTime n ω + Q.waitingTime n ω

/-- Start plus service duration (2.2). -/
def departureTime (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) : ℝ :=
  Q.serviceStart n ω + Q.service n ω

/-- Complete time in the queue, including service (2.2). -/
def sojournTime (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) : ℝ :=
  Q.waitingTime n ω + Q.service n ω

/-- Definition-level sanity check for the empty initial condition. -/
@[simp] theorem waitingTime_zero (Q : QueueInput Ω P) (ω : Ω) :
    Q.waitingTime 0 ω = 0 := by
  sorry

/-- Definition-level sanity check for the waiting-time recurrence. -/
theorem waitingTime_succ (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) :
    Q.waitingTime (n + 1) ω =
      max 0 (Q.waitingTime n ω + Q.service n ω - (Q.interarrival n ω : ℝ)) := by
  sorry

/-- Sanity check restating the supplied recursion's nonnegativity. -/
theorem waitingTime_nonneg (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) :
    0 ≤ Q.waitingTime n ω := by
  sorry

/-- Waiting time is measurable for each fixed customer. -/
theorem measurable_waitingTime (Q : QueueInput Ω P) (n : ℕ) :
    Measurable (Q.waitingTime n) := by
  sorry

/-- Sanity check recording the supplier's arrival evaluation theorem. -/
theorem arrivalTime_succ (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) :
    Q.arrivalTime (n + 1) ω = Q.arrivalTime n ω + Q.interarrival n ω := by
  sorry

/-- Arrival time is measurable for each fixed customer. -/
theorem measurable_arrivalTime (Q : QueueInput Ω P) (n : ℕ) :
    Measurable (Q.arrivalTime n) :=
  (TauCeti.Probability.measurable_arrival Q.measurable_interarrival n).coe_nnreal_real

/-- Departure time is measurable for each fixed customer. -/
theorem measurable_departureTime (Q : QueueInput Ω P) (n : ℕ) :
    Measurable (Q.departureTime n) := by
  sorry

/-- Layer 2.2 sanity check: the algebraic service-start recurrence. -/
theorem serviceStart_succ (Q : QueueInput Ω P) (n : ℕ) (ω : Ω) :
    Q.serviceStart (n + 1) ω = max (Q.arrivalTime (n + 1) ω) (Q.departureTime n ω) := by
  sorry

/-- Layer 2.2: the physical event gives the actual single-server ordering. -/
theorem physical_order_ae (Q : QueueInput Ω P) :
    ∀ᵐ ω ∂P, ∀ n,
      Q.arrivalTime n ω ≤ Q.serviceStart n ω ∧
      Q.serviceStart n ω ≤ Q.departureTime n ω ∧
      Q.departureTime n ω ≤ Q.serviceStart (n + 1) ω := by
  sorry

/-- §2.2. The empty-initial-condition physical queue is pathwise unique. -/
theorem waitingTime_unique (Q : QueueInput Ω P) (ω : Ω) (w : ℕ → ℝ)
    (hzero : w 0 = 0)
    (hstep : ∀ n, w (n + 1) = max 0 (w n + Q.service n ω - Q.interarrival n ω)) :
    w = fun n => Q.waitingTime n ω := by
  sorry

/-- §2.2. Joint input comparison for two queues coupled on one probability space. -/
theorem waitingTime_mono_input (Q R : QueueInput Ω P)
    (hu : ∀ n, ∀ᵐ ω ∂P, R.interarrival n ω ≤ Q.interarrival n ω)
    (hs : ∀ n, ∀ᵐ ω ∂P, Q.service n ω ≤ R.service n ω) :
    ∀ᵐ ω ∂P, ∀ n, Q.waitingTime n ω ≤ R.waitingTime n ω := by
  sorry

/-- §2.2. Single-server service intervals are pairwise disjoint on one common event. -/
theorem service_intervals_disjoint_ae (Q : QueueInput Ω P) :
    ∀ᵐ ω ∂P, ∀ m n, m ≠ n →
      Disjoint (Ico (Q.serviceStart m ω) (Q.departureTime m ω))
        (Ico (Q.serviceStart n ω) (Q.departureTime n ω)) := by
  sorry

/-- §2.2. Almost-sure equality of inputs preserves every customer coordinate. -/
theorem coordinates_congr_ae (Q R : QueueInput Ω P)
    (hu : ∀ n, Q.interarrival n =ᵐ[P] R.interarrival n)
    (hs : ∀ n, Q.service n =ᵐ[P] R.service n) :
    ∀ᵐ ω ∂P, ∀ n, Q.arrivalTime n ω = R.arrivalTime n ω ∧
      Q.waitingTime n ω = R.waitingTime n ω ∧
      Q.serviceStart n ω = R.serviceStart n ω ∧
      Q.departureTime n ω = R.departureTime n ω ∧
      Q.sojournTime n ω = R.sojournTime n ω := by
  sorry

/-! ## 2.3 Integrability and waiting-time laws -/

/-- Sanity check restating the Layer 0 service-sum bound. -/
theorem waitingTime_le_sum_service (Q : QueueInput Ω P) {ω : Ω}
    (hs : ∀ n, 0 ≤ Q.service n ω) (n : ℕ) :
    Q.waitingTime n ω ≤ ∑ i ∈ Finset.range n, Q.service i ω := by
  sorry

/-- Layer 2.3: fixed-customer waiting is integrable without gap moments. -/
theorem integrable_waitingTime (Q : QueueInput Ω P)
    (hs : ∀ n, Integrable (Q.service n) P) (n : ℕ) :
    Integrable (Q.waitingTime n) P := by
  sorry

/-- §2.3. Each fixed-customer sojourn has a finite mean from service moments alone. -/
theorem integrable_sojournTime (Q : QueueInput Ω P)
    (hs : ∀ n, Integrable (Q.service n) P) (n : ℕ) : Integrable (Q.sojournTime n) P := by
  sorry

/-- §2.3. Waiting-time law, with the probability instance a Mathlib sanity check. -/
def waitingTimeLaw (Q : QueueInput Ω P) (n : ℕ) : Measure ℝ := P.map (Q.waitingTime n)

/-- The waiting-time pushforward of a probability measure is a probability measure. -/
instance waitingTimeLaw_isProbabilityMeasure (Q : QueueInput Ω P) (n : ℕ) :
    IsProbabilityMeasure (Q.waitingTimeLaw n) := by
  unfold waitingTimeLaw
  infer_instance

/-! ## 3.1 Library arrival count and regular traces -/

/-- Almost-sure divergence of the arrival sequence (3.1). -/
def NonExplosive (Q : QueueInput Ω P) : Prop :=
  ∀ᵐ ω ∂P, Tendsto (fun n => Q.arrivalTime n ω) atTop atTop

/-- Library count plus customer zero for nonnegative time (3.1). -/
def arrivalCount (Q : QueueInput Ω P) (T : ℝ) : Ω → ℝ :=
  fun ω => if T < 0 then 0 else
    ((TauCeti.Probability.renewalCountNat Q.interarrival T.toNNReal ω + 1 : ℕ) : ℝ)

/-- Layer 3: the queue has a physical trace on a common probability-one event. -/
theorem customerPath_exists_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∃ p : CustomerPath,
      p.arrival = (fun n => Q.arrivalTime n ω) ∧
      p.departure = (fun n => Q.departureTime n ω) := by
  sorry

/-! ## 3.2 Observables and measurable integration -/

/-- Real-valued countable sums are total; their physical use requires regular samples. -/
def cohortSum (Q : QueueInput Ω P) (f : ℕ → Ω → ℝ) (T : ℝ) (ω : Ω) : ℝ :=
  ∑' n, if Q.arrivalTime n ω ≤ T then f n ω else 0

/-- Totalized sum of the half-open customer indicators (3.2). -/
def population (Q : QueueInput Ω P) (t : ℝ) (ω : Ω) : ℝ :=
  ∑' n, (Ico (Q.arrivalTime n ω) (Q.departureTime n ω)).indicator (fun _ => (1 : ℝ)) t

/-- Complete-sojourn sum over arrivals by the horizon (3.2). -/
def totalSojourn (Q : QueueInput Ω P) (T : ℝ) : Ω → ℝ := Q.cohortSum Q.sojournTime T

/-- Residual sojourn beyond the horizon for arrivals by it (3.2). -/
def residual (Q : QueueInput Ω P) (T : ℝ) : Ω → ℝ :=
  Q.cohortSum (fun n ω => max (Q.departureTime n ω - T) 0) T

/-- Random arrival rate at a fixed horizon (3.2). -/
def arrivalRate (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ := Q.arrivalCount T ω / T

/-- Random complete-sojourn cohort mean (3.2). -/
def meanSojourn (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ :=
  Q.totalSojourn T ω / Q.arrivalCount T ω

/-- Random time-average population (3.2). -/
def meanPopulation (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ :=
  (∫ t in Ico 0 T, Q.population t ω) / T

/-- Layer 3.2: population is measurable jointly in time and sample. -/
theorem jointly_measurable_population (Q : QueueInput Ω P) :
    Measurable (fun x : ℝ × Ω => Q.population x.1 x.2) := by
  sorry

/-- The library count agrees with every matching physical trace, including tied arrivals. -/
theorem arrivalCount_eq_trace (Q : QueueInput Ω P) (p : CustomerPath) (ω : Ω)
    (ha : p.arrival = fun n => Q.arrivalTime n ω) {T : ℝ} (hT : 0 ≤ T) :
    Q.arrivalCount T ω = (p.count T : ℝ) := by
  sorry

/-- Finite-support reduction of a random customer sum on a matching trace. -/
theorem cohortSum_eq_trace (Q : QueueInput Ω P) (p : CustomerPath) (ω : Ω)
    (ha : p.arrival = fun n => Q.arrivalTime n ω) (T : ℝ) (f : ℕ → Ω → ℝ) :
    Q.cohortSum f T ω = ∑ n ∈ Finset.range (p.count T), f n ω := by
  sorry

/-- All continuous-time observables agree on a single physical trace. -/
theorem observables_eq_trace (Q : QueueInput Ω P) (p : CustomerPath) (ω : Ω)
    (ha : p.arrival = fun n => Q.arrivalTime n ω)
    (hd : p.departure = fun n => Q.departureTime n ω) {T : ℝ} (hT : 0 ≤ T) :
    Q.meanPopulation T ω = p.meanPopulation T ∧
    Q.arrivalRate T ω = p.arrivalRate T ∧
    Q.meanSojourn T ω = p.meanSojourn T ∧
    Q.residual T ω = p.residual T := by
  sorry

/-- §3.2. Totalized departure count, interpreted on the common regular event. -/
def departureCount (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ :=
  ∑' n, if Q.departureTime n ω ≤ T then (1 : ℝ) else 0

/-- §3.2. Flow conservation holds on one event, simultaneously at all real times. -/
theorem population_eq_arrivals_sub_departures_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∀ T, Q.population T ω = Q.arrivalCount T ω - Q.departureCount T ω := by
  sorry

/-- §3.2. Fixed-horizon measurability includes each normalized observable. -/
theorem measurable_observables (Q : QueueInput Ω P) (T : ℝ) :
    Measurable (Q.arrivalCount T) ∧ Measurable (Q.departureCount T) ∧
      Measurable (Q.population T) ∧ Measurable (Q.totalSojourn T) ∧
      Measurable (Q.residual T) ∧ Measurable (Q.arrivalRate T) ∧
      Measurable (Q.meanSojourn T) ∧ Measurable (Q.meanPopulation T) := by
  sorry

/-- §3.2. Local integrability is pathwise, not integrability over the sample space. -/
theorem integrableOn_population_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∀ T, 0 ≤ T → IntegrableOn (fun t => Q.population t ω) (Ico 0 T) := by
  sorry

end QueueInput

namespace CustomerPath

/-! ## 4.1 Exact finite-horizon conservation -/

/-- Layer 4: conservation includes unfinished customers beyond the horizon. -/
theorem area_eq_totalSojourn_sub_residual (p : CustomerPath) {T : ℝ} (hT : 0 ≤ T) :
    (∫ t in Ico 0 T, p.population t) = p.totalSojourn T - p.residual T := by
  calc
    (∫ t in Ico 0 T, p.population t) =
        ∫ t in Ico 0 T, ∑ n ∈ Finset.range (p.count T), p.presence n t := by
      apply setIntegral_congr_fun measurableSet_Ico
      intro t ht
      exact p.population_eq_sum hT (le_of_lt ht.2)
    _ = ∑ n ∈ Finset.range (p.count T),
        ∫ t in Ico 0 T, p.presence n t :=
      integral_finsetSum _ (fun n _ => (p.integrable_presence n).integrableOn)
    _ = ∑ n ∈ Finset.range (p.count T),
        (p.departure n - p.arrival n - max (p.departure n - T) 0) := by
      apply Finset.sum_congr rfl
      intro n hn
      rw [p.integral_presence ((p.count_spec T n).mp (Finset.mem_range.mp hn))]
      by_cases hd : p.departure n ≤ T
      · rw [min_eq_left hd, max_eq_right (sub_nonpos.mpr hd)]
        ring
      · rw [min_eq_right (le_of_not_ge hd), max_eq_left (by linarith)]
        ring
    _ = p.totalSojourn T - p.residual T := by
      simp only [totalSojourn, residual, Finset.sum_sub_distrib]

/-- Layer 4.1: the finite identity retains the exact boundary correction. -/
theorem little_law_finite (p : CustomerPath) {T : ℝ} (hT : 0 ≤ T) :
    p.meanPopulation T = p.arrivalRate T * p.meanSojourn T - p.residual T / T := by
  unfold meanPopulation arrivalRate meanSojourn
  rw [p.area_eq_totalSojourn_sub_residual hT, sub_div]
  by_cases hn : p.count T = 0
  · simp [totalSojourn, hn]
  · have hn' : (p.count T : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
    congr 1
    field_simp

/-! ## 4.2 Deriving the residual limit -/

/-- Complete-sojourn prefix sums. -/
def prefixSojourn (p : CustomerPath) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (p.departure i - p.arrival i)

/-- Complete sojourns are nonnegative on a customer trace. -/
theorem sojourn_nonneg (p : CustomerPath) (n : ℕ) :
    0 ≤ p.departure n - p.arrival n := sub_nonneg.mpr (p.arrival_le_departure n)

/-- Complete-sojourn prefix sums are monotone. -/
theorem prefixSojourn_mono (p : CustomerPath) : Monotone p.prefixSojourn := by
  apply monotone_nat_of_le_succ
  intro n
  simp only [prefixSojourn, Finset.sum_range_succ]
  exact le_add_of_nonneg_right (p.sojourn_nonneg n)

/-- Arrival counts are monotone in the horizon. -/
theorem count_mono (p : CustomerPath) : Monotone p.count := by
  intro s t h
  by_contra hn
  have hs := (p.count_spec s (p.count t)).mp (lt_of_not_ge hn)
  have ht := (p.count_spec t (p.count t)).mpr (hs.trans h)
  exact (lt_irrefl _ ht)

/-- Cohort total sojourn is nonnegative. -/
theorem totalSojourn_nonneg (p : CustomerPath) (T : ℝ) : 0 ≤ p.totalSojourn T :=
  Finset.sum_nonneg fun n _ => p.sojourn_nonneg n

/-- Cohort total sojourn is monotone in the horizon. -/
theorem totalSojourn_mono (p : CustomerPath) : Monotone p.totalSojourn :=
  fun _ _ h => p.prefixSojourn_mono (p.count_mono h)

/-- The total-sojourn average factors as arrival rate times cohort mean. -/
theorem totalSojourn_div (p : CustomerPath) (T : ℝ) :
    p.totalSojourn T / T = p.arrivalRate T * p.meanSojourn T := by
  unfold arrivalRate meanSojourn
  by_cases hn : p.count T = 0
  · simp [totalSojourn, hn]
  · have hn' : (p.count T : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
    field_simp

/-- Shifting the observation time by a fixed unit does not change a linear-growth limit. -/
theorem tendsto_shift_div {f : ℝ → ℝ} {c : ℝ}
    (h : Tendsto (fun t => f t / t) atTop (𝓝 c)) :
    Tendsto (fun t => f (t - 1) / t) atTop (𝓝 c) := by
  have hshift : Tendsto (fun t : ℝ => t - 1) atTop atTop := by
    exact tendsto_atTop_add_const_right atTop (-1) tendsto_id
  have hratio : Tendsto (fun t : ℝ => (t - 1) / t) atTop (𝓝 1) := by
    have hi := (tendsto_const_nhds : Tendsto (fun _ : ℝ => (1 : ℝ)) atTop (𝓝 1)).sub
      (tendsto_const_nhds.div_atTop tendsto_id :
        Tendsto (fun t : ℝ => 1 / t) atTop (𝓝 0))
    simp only [sub_zero] at hi
    apply hi.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    field_simp
  have hm := (h.comp hshift).mul hratio
  simp only [mul_one] at hm
  apply hm.congr'
  filter_upwards [eventually_gt_atTop (1 : ℝ)] with t ht
  have ht' : t - 1 ≠ 0 := by linarith
  dsimp only [Function.comp_def]
  field_simp

/-- Prefix sums are squeezed between the cohorts immediately before and at an arrival. -/
theorem prefix_bounds (p : CustomerPath) (n : ℕ) :
    p.totalSojourn (p.arrival n - 1) ≤ p.prefixSojourn n ∧
      p.prefixSojourn n ≤ p.totalSojourn (p.arrival n) := by
  have hlo : p.count (p.arrival n - 1) ≤ n := by
    by_contra h
    have := (p.count_spec (p.arrival n - 1) n).mp (lt_of_not_ge h)
    linarith
  have hhi : n ≤ p.count (p.arrival n) :=
    ((p.count_spec (p.arrival n) n).mpr le_rfl).le
  exact ⟨p.prefixSojourn_mono hlo, p.prefixSojourn_mono hhi⟩

/-- Individual complete sojourns are bounded by a unit-window cohort increment. -/
theorem sojourn_le_increment (p : CustomerPath) (n : ℕ) :
    p.departure n - p.arrival n ≤
      p.totalSojourn (p.arrival n) - p.totalSojourn (p.arrival n - 1) := by
  have hhi : n + 1 ≤ p.count (p.arrival n) :=
    (p.count_spec (p.arrival n) n).mpr le_rfl
  have hh := p.prefixSojourn_mono hhi
  have hl := (p.prefix_bounds n).1
  simp only [prefixSojourn, Finset.sum_range_succ] at hh
  unfold prefixSojourn at hl
  change p.prefixSojourn n + (p.departure n - p.arrival n) ≤ p.totalSojourn (p.arrival n) at hh
  unfold prefixSojourn at hh
  linarith

/-- Linear growth of the cohort total forces each sojourn to be sublinear in its arrival time. -/
theorem sojourn_div_arrival_tendsto_zero (p : CustomerPath) {c : ℝ}
    (h : Tendsto (fun t => p.totalSojourn t / t) atTop (𝓝 c)) :
    Tendsto (fun n => (p.departure n - p.arrival n) / p.arrival n) atTop (𝓝 0) := by
  have hd := (h.sub (tendsto_shift_div h)).comp p.arrival_tendsto
  simp only [sub_self] at hd
  apply tendsto_const_nhds.squeeze' hd
  · exact Eventually.of_forall fun n => div_nonneg (p.sojourn_nonneg n) (p.arrival_nonneg n)
  · filter_upwards [p.arrival_tendsto.eventually_gt_atTop 0] with n hn
    change (p.departure n - p.arrival n) / p.arrival n ≤
      p.totalSojourn (p.arrival n) / p.arrival n -
        p.totalSojourn (p.arrival n - 1) / p.arrival n
    rw [← sub_div]
    exact div_le_div_of_nonneg_right (p.sojourn_le_increment n) hn.le

/-- The residual is nonnegative at every horizon. -/
theorem residual_nonneg (p : CustomerPath) (T : ℝ) : 0 ≤ p.residual T :=
  Finset.sum_nonneg fun _ _ => le_max_right _ _

/-- Conservation written as the sum of clipped customer sojourns. -/
theorem area_eq_sum (p : CustomerPath) {T : ℝ} (hT : 0 ≤ T) :
    (∫ t in Ico 0 T, p.population t) =
      ∑ n ∈ Finset.range (p.count T), (min (p.departure n) T - p.arrival n) := by
  calc
    _ = ∫ t in Ico 0 T, ∑ n ∈ Finset.range (p.count T), p.presence n t := by
      apply setIntegral_congr_fun measurableSet_Ico
      intro t ht
      exact p.population_eq_sum hT ht.2.le
    _ = _ := by
      rw [integral_finsetSum _ (fun n _ => (p.integrable_presence n).integrableOn)]
      apply Finset.sum_congr rfl
      intro n hn
      exact p.integral_presence ((p.count_spec T n).mp (Finset.mem_range.mp hn))

/-- A sublinear tail bound on sojourns controls the residual by a smaller arrival cohort. -/
theorem residual_le_cohort_difference (p : CustomerPath) {δ T : ℝ} (hδ : 0 < δ)
    (hT : 0 ≤ T) (K : ℕ)
    (hv : ∀ n, K ≤ n → p.departure n - p.arrival n ≤ δ * p.arrival n) :
    p.residual T ≤ p.totalSojourn T - p.totalSojourn (T / (1 + δ)) +
      p.prefixSojourn K := by
  classical
  let t := T / (1 + δ)
  have htT : t ≤ T := (div_le_iff₀ (by linarith : 0 < 1 + δ)).mpr (by nlinarith)
  have hcount := p.count_mono htT
  let f := fun n => min (p.departure n) T - p.arrival n
  have hf : ∀ n ∈ Finset.range (p.count T), 0 ≤ f n := by
    intro n hn
    exact sub_nonneg.mpr (le_min (p.arrival_le_departure n)
      ((p.count_spec T n).mp (Finset.mem_range.mp hn)))
  have hfinished : ∀ n ∈ Finset.range (p.count t), K ≤ n → p.departure n ≤ T := by
    intro n hn hK
    have ha := (p.count_spec t n).mp (Finset.mem_range.mp hn)
    have hmul : (1 + δ) * p.arrival n ≤ T := by
      have := (le_div_iff₀ (by linarith : 0 < 1 + δ)).mp ha
      nlinarith
    linarith [hv n hK]
  have hearly :
      (∑ n ∈ Finset.range (p.count t), if n < K then p.departure n - p.arrival n else 0) ≤
        p.prefixSojourn K := by
    rw [← Finset.sum_filter]
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro n hn
      exact Finset.mem_range.mpr (Finset.mem_filter.mp hn).2
    · intro n _ _
      exact p.sojourn_nonneg n
  have hcohort : p.totalSojourn t ≤
      (∑ n ∈ Finset.range (p.count t), f n) + p.prefixSojourn K := by
    calc
      p.totalSojourn t ≤ ∑ n ∈ Finset.range (p.count t),
          (f n + if n < K then p.departure n - p.arrival n else 0) := by
        apply Finset.sum_le_sum
        intro n hn
        by_cases hK : n < K
        · rw [ite_eq_left hK]
          linarith [hf n (Finset.mem_range.mpr ((Finset.mem_range.mp hn).trans_le hcount))]
        · rw [ite_eq_right hK]
          simp [f, min_eq_left (hfinished n hn (le_of_not_gt hK))]
      _ ≤ _ := by rw [Finset.sum_add_distrib]; linarith
  have harea : (∑ n ∈ Finset.range (p.count t), f n) ≤
      ∫ x in Ico 0 T, p.population x := by
    rw [p.area_eq_sum hT]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hcount)
      (fun n hn _ => hf n hn)
  have hc := p.area_eq_totalSojourn_sub_residual hT
  linarith

/-- Linear growth of the cohort total suffices for a vanishing boundary correction. -/
theorem residual_div_tendsto_zero_of_total (p : CustomerPath) {c : ℝ}
    (h : Tendsto (fun T => p.totalSojourn T / T) atTop (𝓝 c)) :
    Tendsto (fun T => p.residual T / T) atTop (𝓝 0) := by
  have hc : 0 ≤ c := le_of_tendsto_of_tendsto tendsto_const_nhds h (by
    filter_upwards [eventually_ge_atTop (0 : ℝ)] with T hT
    exact div_nonneg (p.totalSojourn_nonneg T) hT)
  refine tendsto_order.mpr ⟨?_, ?_⟩
  · intro a ha
    filter_upwards [eventually_ge_atTop (0 : ℝ)] with T hT
    exact ha.trans_le (div_nonneg (p.residual_nonneg T) hT)
  · intro b hb
    let δ := b / (2 * (c + 1))
    have hδ : 0 < δ := div_pos hb (by linarith)
    have hsmall : c - c / (1 + δ) < b := by
      have hprod : δ * (2 * (c + 1)) = b := by
        dsimp [δ]; field_simp
      apply (sub_lt_iff_lt_add).mpr
      have hd : 0 < 1 + δ := by linarith
      have heq : (c / (1 + δ)) * (1 + δ) = c := div_mul_cancel₀ c (ne_of_gt hd)
      nlinarith [mul_pos hb hδ]
    have hv := ((p.sojourn_div_arrival_tendsto_zero h).eventually_lt_const hδ).and
      (p.arrival_tendsto.eventually_gt_atTop 0)
    obtain ⟨K, hK⟩ := eventually_atTop.mp hv
    have hv' : ∀ n, K ≤ n → p.departure n - p.arrival n ≤ δ * p.arrival n := by
      intro n hn
      exact le_of_lt ((div_lt_iff₀ (hK n hn).2).mp (hK n hn).1)
    have hscale : Tendsto (fun T : ℝ => T / (1 + δ)) atTop atTop :=
      tendsto_id.atTop_div_const (by linarith)
    have hscaled : Tendsto (fun T => p.totalSojourn (T / (1 + δ)) / T)
        atTop (𝓝 (c / (1 + δ))) := by
      have hh := (h.comp hscale).div_const (1 + δ)
      apply hh.congr'
      filter_upwards [eventually_gt_atTop (0 : ℝ)] with T hT
      dsimp only [Function.comp_def]
      field_simp
    have hbound := (h.sub hscaled).add
      (tendsto_const_nhds.div_atTop tendsto_id :
        Tendsto (fun T : ℝ => p.prefixSojourn K / T) atTop (𝓝 0))
    simp only [add_zero] at hbound
    filter_upwards [hbound.eventually_lt_const hsmall, eventually_gt_atTop (0 : ℝ)] with T hTb hT
    apply lt_of_le_of_lt _ hTb
    rw [← sub_div, ← add_div]
    exact div_le_div_of_nonneg_right
      (p.residual_le_cohort_difference hδ hT.le K hv') hT.le

/-- Layer 4.2: cohort mean convergence implies the boundary correction is sublinear. -/
theorem residual_div_tendsto_zero (p : CustomerPath) {rate W : ℝ}
    (ha : Tendsto p.arrivalRate atTop (𝓝 rate))
    (hw : Tendsto p.meanSojourn atTop (𝓝 W)) :
    Tendsto (fun T => p.residual T / T) atTop (𝓝 0) := by
  apply p.residual_div_tendsto_zero_of_total
  exact (ha.mul hw).congr (fun T => (p.totalSojourn_div T).symm)

/-- Layer 4.2: positive-rate cohort means control every customer prefix, including batches. -/
theorem prefix_mean_tendsto (p : CustomerPath) {rate W : ℝ} (hpos : 0 < rate)
    (ha : Tendsto p.arrivalRate atTop (𝓝 rate))
    (hw : Tendsto p.meanSojourn atTop (𝓝 W)) :
    Tendsto (fun m : ℕ =>
      (∑ n ∈ Finset.range m, (p.departure n - p.arrival n)) / (m : ℝ))
      atTop (𝓝 W) := by
  have hS : Tendsto (fun T => p.totalSojourn T / T) atTop (𝓝 (rate * W)) :=
    (ha.mul hw).congr (fun T => (p.totalSojourn_div T).symm)
  have hV : Tendsto (fun n => p.prefixSojourn n / p.arrival n)
      atTop (𝓝 (rate * W)) := by
    apply ((tendsto_shift_div hS).comp p.arrival_tendsto).squeeze'
      (hS.comp p.arrival_tendsto)
    · filter_upwards [p.arrival_tendsto.eventually_gt_atTop 0] with n hn
      exact div_le_div_of_nonneg_right (p.prefix_bounds n).1 hn.le
    · filter_upwards [p.arrival_tendsto.eventually_gt_atTop 0] with n hn
      exact div_le_div_of_nonneg_right (p.prefix_bounds n).2 hn.le
  have hN : Tendsto (fun n : ℕ => (n : ℝ) / p.arrival n) atTop (𝓝 rate) := by
    apply ((tendsto_shift_div ha).comp p.arrival_tendsto).squeeze'
      (ha.comp p.arrival_tendsto)
    · filter_upwards [p.arrival_tendsto.eventually_gt_atTop 0] with n hn
      apply div_le_div_of_nonneg_right _ hn.le
      norm_cast
      by_contra hle
      have := (p.count_spec (p.arrival n - 1) n).mp (lt_of_not_ge hle)
      linarith
    · filter_upwards [p.arrival_tendsto.eventually_gt_atTop 0] with n hn
      apply div_le_div_of_nonneg_right _ hn.le
      exact_mod_cast ((p.count_spec (p.arrival n) n).mpr le_rfl).le
  have hlim := hV.div hN (ne_of_gt hpos)
  rw [mul_div_cancel_left₀ W (ne_of_gt hpos)] at hlim
  apply hlim.congr'
  filter_upwards [p.arrival_tendsto.eventually_gt_atTop 0] with n hn
  exact div_div_div_cancel_right₀ (ne_of_gt hn) _ _

/-! ## 4.3 Sample-path Little theorem -/

/-- Population convergence is a conclusion, not an input assumption. -/
theorem little_law (p : CustomerPath) {rate W : ℝ}
    (ha : Tendsto p.arrivalRate atTop (𝓝 rate))
    (hw : Tendsto p.meanSojourn atTop (𝓝 W)) :
    Tendsto p.meanPopulation atTop (𝓝 (rate * W)) := by
  have h := (ha.mul hw).sub (p.residual_div_tendsto_zero ha hw)
  simp only [sub_zero] at h
  apply h.congr'
  filter_upwards [eventually_ge_atTop (0 : ℝ)] with T hT
  exact (p.little_law_finite hT).symm

end CustomerPath

namespace QueueInput

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-! ## 4.3 Almost-sure conservation and Little theorems -/

/-- The finite identity is valid almost surely, with a residual boundary correction;
this is a sanity check lifting the pointwise identity to the common event. -/
theorem little_law_finite_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) {T : ℝ}
    (hT : 0 ≤ T) :
    ∀ᵐ ω ∂P, Q.meanPopulation T ω =
      Q.arrivalRate T ω * Q.meanSojourn T ω - Q.residual T ω / T := by
  sorry

/-- §4.3. One regular event supports the finite identity at every nonnegative horizon. -/
theorem little_law_finite_all_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∀ T, 0 ≤ T → Q.meanPopulation T ω =
      Q.arrivalRate T ω * Q.meanSojourn T ω - Q.residual T ω / T := by
  sorry

/-- Layer 4.3: almost-sure Little's law from the two average limits. -/
theorem little_law_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) {rate W : ℝ}
    (ha : ∀ᵐ ω ∂P, Tendsto (fun T => Q.arrivalRate T ω) atTop (𝓝 rate))
    (hw : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanSojourn T ω) atTop (𝓝 W)) :
    ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanPopulation T ω) atTop (𝓝 (rate * W)) := by
  sorry

/-- Layer 4.3: the residual limit is also derived almost surely from two average limits. -/
theorem residual_div_tendsto_zero_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive)
    {rate W : ℝ}
    (ha : ∀ᵐ ω ∂P, Tendsto (fun T => Q.arrivalRate T ω) atTop (𝓝 rate))
    (hw : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanSojourn T ω) atTop (𝓝 W)) :
    ∀ᵐ ω ∂P, Tendsto (fun T => Q.residual T ω / T) atTop (𝓝 0) := by
  sorry

/-! ## 5.1 Waiting-area and service-area decomposition -/

/-- §5.1. Customers waiting for service, excluding the service interval. -/
def waitingPopulation (Q : QueueInput Ω P) (t : ℝ) (ω : Ω) : ℝ :=
  ∑' n, (Ico (Q.arrivalTime n ω) (Q.serviceStart n ω)).indicator (fun _ => (1 : ℝ)) t

/-- §5.1. Single-server occupancy, interpreted on the common physical event. -/
def busyPopulation (Q : QueueInput Ω P) (t : ℝ) (ω : Ω) : ℝ :=
  ∑' n, (Ico (Q.serviceStart n ω) (Q.departureTime n ω)).indicator (fun _ => (1 : ℝ)) t

/-- §5.1. Cohort mean waiting, over the same arrivals used by `meanSojourn`. -/
def meanWaiting (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ :=
  Q.cohortSum Q.waitingTime T ω / Q.arrivalCount T ω

/-- §5.1. Cohort mean service; no independence or distribution assumption. -/
def meanService (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ :=
  Q.cohortSum Q.service T ω / Q.arrivalCount T ω

/-- §5.1. Time-average waiting-area population. -/
def meanWaitingPopulation (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ :=
  (∫ t in Ico 0 T, Q.waitingPopulation t ω) / T

/-- §5.1. Fraction of the observation horizon occupied by service. -/
def busyFraction (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ :=
  (∫ t in Ico 0 T, Q.busyPopulation t ω) / T

/-- §5.1. Waiting and service intervals partition every customer's presence interval. -/
theorem population_eq_waiting_add_busy_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∀ t, Q.population t ω = Q.waitingPopulation t ω + Q.busyPopulation t ω := by
  sorry

/-- §5.1. There is at most one customer in service, including at simultaneous events. -/
theorem busyPopulation_zero_or_one_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∀ t, Q.busyPopulation t ω = 0 ∨ Q.busyPopulation t ω = 1 := by
  sorry

/-- §5.1. The waiting area is itself a customer trace, with departures at service start. -/
theorem waitingPath_exists_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∃ p : CustomerPath,
      p.arrival = (fun n => Q.arrivalTime n ω) ∧
      p.departure = (fun n => Q.serviceStart n ω) ∧
      (∀ t, p.population t = Q.waitingPopulation t ω) ∧
      (∀ T, 0 ≤ T → p.meanSojourn T = Q.meanWaiting T ω) := by
  sorry

/-- §5.1. Joint measurability of the two populations. -/
theorem jointly_measurable_waiting_and_busy (Q : QueueInput Ω P) :
    Measurable (fun x : ℝ × Ω => Q.waitingPopulation x.1 x.2) ∧
      Measurable (fun x : ℝ × Ω => Q.busyPopulation x.1 x.2) := by
  sorry

/-- §5.1. Both population paths can be integrated on each bounded nonnegative horizon. -/
theorem integrableOn_waiting_and_busy_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∀ T, 0 ≤ T →
      IntegrableOn (fun t => Q.waitingPopulation t ω) (Ico 0 T) ∧
      IntegrableOn (fun t => Q.busyPopulation t ω) (Ico 0 T) := by
  sorry

/-- §5.1. Complete cohort sojourn decomposes as waiting plus service on one common event. -/
theorem meanSojourn_eq_meanWaiting_add_meanService_ae
    (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∀ T, 0 ≤ T → Q.meanSojourn T ω = Q.meanWaiting T ω + Q.meanService T ω := by
  sorry

/-! ## 5.2 Waiting-area Little law, utilization and the necessary load bound -/

/-- §5.2. Two applications of Little's law give queue length, busy fraction and total population. -/
theorem little_law_queue_and_utilization_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive)
    {rate w s : ℝ}
    (ha : ∀ᵐ ω ∂P, Tendsto (fun T => Q.arrivalRate T ω) atTop (𝓝 rate))
    (hw : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanWaiting T ω) atTop (𝓝 w))
    (hs : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanService T ω) atTop (𝓝 s)) :
    ∀ᵐ ω ∂P,
      Tendsto (fun T => Q.meanWaitingPopulation T ω) atTop (𝓝 (rate * w)) ∧
      Tendsto (fun T => Q.busyFraction T ω) atTop (𝓝 (rate * s)) ∧
      Tendsto (fun T => Q.meanPopulation T ω) atTop (𝓝 (rate * (w + s))) := by
  sorry

/-- §5.2. A single server is busy for a fraction between zero and one. -/
theorem busyFraction_bounds_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) :
    ∀ᵐ ω ∂P, ∀ T, 0 ≤ T → 0 ≤ Q.busyFraction T ω ∧ Q.busyFraction T ω ≤ 1 := by
  sorry

/-- §5.2. Finite arrival, waiting and service averages require load at most one. -/
theorem load_le_one_of_mean_limits (Q : QueueInput Ω P) (hn : Q.NonExplosive)
    {rate w s : ℝ}
    (ha : ∀ᵐ ω ∂P, Tendsto (fun T => Q.arrivalRate T ω) atTop (𝓝 rate))
    (hw : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanWaiting T ω) atTop (𝓝 w))
    (hs : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanService T ω) atTop (𝓝 s)) :
    rate * s ≤ 1 := by
  sorry

/-- §5.2. Overload rules out a finite almost-sure limit for the mean waiting;
this is a sanity check recording the contrapositive of the load bound. -/
theorem meanWaiting_not_tendsto_of_overload (Q : QueueInput Ω P) (hn : Q.NonExplosive)
    {rate s : ℝ}
    (ha : ∀ᵐ ω ∂P, Tendsto (fun T => Q.arrivalRate T ω) atTop (𝓝 rate))
    (hs : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanService T ω) atTop (𝓝 s))
    (hload : 1 < rate * s) :
    ¬ ∃ w : ℝ, ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanWaiting T ω) atTop (𝓝 w) := by
  sorry

end QueueInput

namespace CustomerPath

/-! ## 5.3 Departure throughput and sublinear terminal population -/

/-- §5.3. Departure throughput for a general trace, with unordered departures allowed. -/
def departureRate (p : CustomerPath) (T : ℝ) : ℝ := (p.departureCount T : ℝ) / T

/-- §5.3. Finite rate and complete-sojourn mean imply rate conservation. -/
theorem departureRate_tendsto (p : CustomerPath) {rate W : ℝ}
    (ha : Tendsto p.arrivalRate atTop (𝓝 rate))
    (hw : Tendsto p.meanSojourn atTop (𝓝 W)) :
    Tendsto p.departureRate atTop (𝓝 rate) := by
  sorry

/-- §5.3. The terminal population is sublinear, without a pointwise population limit. -/
theorem population_div_tendsto_zero (p : CustomerPath) {rate W : ℝ}
    (ha : Tendsto p.arrivalRate atTop (𝓝 rate))
    (hw : Tendsto p.meanSojourn atTop (𝓝 W)) :
    Tendsto (fun T => p.population T / T) atTop (𝓝 0) := by
  sorry

end CustomerPath

namespace QueueInput

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- §5.3. Departure throughput of the physical random queue. -/
def departureRate (Q : QueueInput Ω P) (T : ℝ) (ω : Ω) : ℝ := Q.departureCount T ω / T

/-- §5.3. The random queue inherits the trace's arrival/departure rate conservation. -/
theorem departureRate_tendsto_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) {rate W : ℝ}
    (ha : ∀ᵐ ω ∂P, Tendsto (fun T => Q.arrivalRate T ω) atTop (𝓝 rate))
    (hw : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanSojourn T ω) atTop (𝓝 W)) :
    ∀ᵐ ω ∂P, Tendsto (fun T => Q.departureRate T ω) atTop (𝓝 rate) := by
  sorry

/-- §5.3. Sublinear terminal population, simultaneously on the queue's regular event. -/
theorem population_div_tendsto_zero_ae (Q : QueueInput Ω P) (hn : Q.NonExplosive) {rate W : ℝ}
    (ha : ∀ᵐ ω ∂P, Tendsto (fun T => Q.arrivalRate T ω) atTop (𝓝 rate))
    (hw : ∀ᵐ ω ∂P, Tendsto (fun T => Q.meanSojourn T ω) atTop (𝓝 W)) :
    ∀ᵐ ω ∂P, Tendsto (fun T => Q.population T ω / T) atTop (𝓝 0) := by
  sorry

/-! ## 6.1 Exponential inputs, nonexplosion and uniqueness in law
Only §6.3 consumes the stochastic results from the LindleyRecursionAndQueueRuinDuality supplier. -/

/-- §6.1. Mutual independence includes both gap and service coordinates. -/
def IndependentInputs (Q : QueueInput Ω P) : Prop :=
  iIndepFun (fun i : ℕ ⊕ ℕ =>
    Sum.elim (fun n ω => (Q.interarrival n ω : ℝ)) Q.service i) P

/-- §6.1. M/M/1 input assumptions; positive rates are explicit theorem hypotheses. -/
def IsMM1 (Q : QueueInput Ω P) (lam mu : ℝ) : Prop :=
  Q.IndependentInputs ∧
    (∀ n, HasLaw (fun ω => (Q.interarrival n ω : ℝ)) (expMeasure lam) P) ∧
    (∀ n, HasLaw (Q.service n) (expMeasure mu) P)

/-- §6.1. Input-sequence law, before applying the deterministic queue construction. -/
theorem inputSequence_hasLaw_mm1 (Q : QueueInput Ω P) {lam mu : ℝ}
    (hlam : 0 < lam) (hmu : 0 < mu) (hQ : Q.IsMM1 lam mu) :
    HasLaw (fun ω n => ((Q.interarrival n ω : ℝ), Q.service n ω))
      (Measure.infinitePi (fun _ : ℕ => (expMeasure lam).prod (expMeasure mu))) P := by
  sorry

/-- §6.1. Nonexplosion needs a positive arrival rate, not a load inequality. -/
theorem nonExplosive_mm1 (Q : QueueInput Ω P) {lam mu : ℝ}
    (hlam : 0 < lam) (hmu : 0 < mu) (hQ : Q.IsMM1 lam mu) : Q.NonExplosive := by
  sorry

/-- §6.1. Strong-law asymptotics for the arrival sequence. -/
theorem arrivalTime_div_tendsto_mm1 (Q : QueueInput Ω P) {lam mu : ℝ}
    (hlam : 0 < lam) (hmu : 0 < mu) (hQ : Q.IsMM1 lam mu) :
    ∀ᵐ ω ∂P, Tendsto (fun n : ℕ => Q.arrivalTime n ω / (n : ℝ))
      atTop (𝓝 (1 / lam)) := by
  sorry

/-- §6.1. Inverting the arrival law uses the count that includes customer zero. -/
theorem arrivalRate_tendsto_mm1 (Q : QueueInput Ω P) {lam mu : ℝ}
    (hlam : 0 < lam) (hmu : 0 < mu) (hQ : Q.IsMM1 lam mu) :
    ∀ᵐ ω ∂P, Tendsto (fun T => Q.arrivalRate T ω) atTop (𝓝 lam) := by
  sorry

/-- §6.1. The full customer-coordinate process, for uniqueness in law. -/
def customerCoordinates (Q : QueueInput Ω P) (ω : Ω) : ℕ → ℝ × ℝ × ℝ × ℝ × ℝ :=
  fun n => (Q.arrivalTime n ω, Q.waitingTime n ω, Q.serviceStart n ω,
    Q.departureTime n ω, Q.sojournTime n ω)

/-- §6.1. The input law fixes the customer-coordinate law across probability spaces. -/
theorem customerCoordinates_map_eq_mm1
    {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'} [IsProbabilityMeasure P']
    (Q : QueueInput Ω P) (R : QueueInput Ω' P') {lam mu : ℝ}
    (hlam : 0 < lam) (hmu : 0 < mu) (hQ : Q.IsMM1 lam mu) (hR : R.IsMM1 lam mu) :
    P.map Q.customerCoordinates = P'.map R.customerCoordinates := by
  sorry

/-- §6.1. Joint population laws at deterministic observation times are realization-independent. -/
theorem population_finiteDimensional_map_eq_mm1
    {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'} [IsProbabilityMeasure P']
    (Q : QueueInput Ω P) (R : QueueInput Ω' P') {lam mu : ℝ}
    (hlam : 0 < lam) (hmu : 0 < mu) (hQ : Q.IsMM1 lam mu) (hR : R.IsMM1 lam mu)
    (k : ℕ) (times : Fin k → ℝ) :
    P.map (fun ω i => Q.population (times i) ω) =
      P'.map (fun ω i => R.population (times i) ω) := by
  sorry

/-! ## 6.2 Own-service independence and finite-customer sojourn laws -/

/-- §6.2. Waiting factors measurably through the first `n` gaps and services. -/
theorem waitingTime_finite_prefix (Q : QueueInput Ω P) (n : ℕ) :
    ∃ f : (Fin n → ℝ × ℝ) → ℝ, Measurable f ∧
      ∀ ω, Q.waitingTime n ω = f (fun i => ((Q.interarrival i ω : ℝ), Q.service i ω)) := by
  sorry

/-- §6.2. The current service is independent of the waiting time; no common laws are needed. -/
theorem indepFun_waitingTime_service (Q : QueueInput Ω P)
    (hindep : Q.IndependentInputs) (n : ℕ) : IndepFun (Q.waitingTime n) (Q.service n) P := by
  sorry

/-- §6.2. The sojourn law is the independent wait-plus-service sum law. -/
theorem sojournTime_map_eq_add (Q : QueueInput Ω P)
    (hindep : Q.IndependentInputs) (n : ℕ) :
    P.map (Q.sojournTime n) =
      ((P.map (Q.waitingTime n)).prod (P.map (Q.service n))).map
        (fun x : ℝ × ℝ => x.1 + x.2) := by
  sorry

/-- §6.2. Exact transient tail for exponential own service, on each nonnegative horizon. -/
theorem sojournTime_tail_eq_integral (Q : QueueInput Ω P) {mu : ℝ}
    (hmu : 0 < mu) (hindep : Q.IndependentInputs)
    (hservice : ∀ n, HasLaw (Q.service n) (expMeasure mu) P) (n : ℕ) {t : ℝ} (ht : 0 ≤ t) :
    P.real {ω | t < Q.sojournTime n ω} = Real.exp (-mu * t) +
      ∫ s in Icc 0 t, mu * Real.exp (-mu * s) * P.real {ω | t - s < Q.waitingTime n ω} := by
  sorry

/-- §6.2 application sanity check: customer zero sees the empty queue, so its
sojourn has the service law. -/
theorem sojournTime_zero_hasLaw_mm1 (Q : QueueInput Ω P) {lam mu : ℝ}
    (hlam : 0 < lam) (hmu : 0 < mu) (hQ : Q.IsMM1 lam mu) :
    HasLaw (Q.sojournTime 0) (expMeasure mu) P := by
  sorry

/-! ## 6.3 Limiting tagged-customer sojourn law
The next theorem is a supplier-to-queue bridge, not a new waiting-law result.
It uses LindleyRecursionAndQueueRuinDuality §2.3 and RuinTheory §4.2, as in its Layer 4
Examples, without kernels.
This is a customer-indexed distributional limit; stationary queue laws are outside scope. -/

/-- §6.3 supplier bridge. Waiting-tail convergence is supplied upstream. -/
theorem waiting_tail_tendsto_mm1 (Q : QueueInput Ω P) {lam mu : ℝ}
    (hlam : 0 < lam) (hstable : lam < mu) (hQ : Q.IsMM1 lam mu) {t : ℝ} (ht : 0 ≤ t) :
    Tendsto (fun n => P.real {ω | t < Q.waitingTime n ω}) atTop
      (𝓝 ((lam / mu) * Real.exp (-(mu - lam) * t))) := by
  sorry

/-- §6.3 target. The supplied waiting limit determines the limiting customer sojourn tail. -/
theorem sojournTime_tail_tendsto_mm1 (Q : QueueInput Ω P) {lam mu : ℝ}
    (hlam : 0 < lam) (hstable : lam < mu) (hQ : Q.IsMM1 lam mu) {t : ℝ} (ht : 0 ≤ t) :
    Tendsto (fun n => P.real {ω | t < Q.sojournTime n ω}) atTop
      (𝓝 (Real.exp (-(mu - lam) * t))) := by
  sorry

/-- §6.3 target. Convergence in distribution to any realization of the limiting exponential law. -/
theorem sojournTime_tendstoInDistribution_mm1
    {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'} [IsProbabilityMeasure P']
    (Q : QueueInput Ω P) {lam mu : ℝ} (hlam : 0 < lam) (hstable : lam < mu)
    (hQ : Q.IsMM1 lam mu) (Z : Ω' → ℝ) (hZ : HasLaw Z (expMeasure (mu - lam)) P') :
    TendstoInDistribution (fun n ω => Q.sojournTime n ω) atTop Z (fun _ => P) P' := by
  sorry

end QueueInput

/-! ### Canonical realization for §6.1
This is kept outside `QueueInput` to expose the concrete sample space and input measure. -/

/-- §6.1. Real gaps and services on the canonical countable product space. -/
abbrev MM1Sample := ℕ → ℝ × ℝ

/-- §6.1. Independent exponential gap/service pairs; the order is `(gap, service)`. -/
def mm1Measure (lam mu : ℝ) (_hlam : 0 < lam) (_hmu : 0 < mu) : Measure MM1Sample :=
  Measure.infinitePi (fun _ : ℕ => (expMeasure lam).prod (expMeasure mu))

/-- The canonical M/M/1 product measure is a probability measure. -/
instance mm1Measure_isProbabilityMeasure (lam mu : ℝ) (hlam : 0 < lam) (hmu : 0 < mu) :
    IsProbabilityMeasure (mm1Measure lam mu hlam hmu) := by
  let : IsProbabilityMeasure (expMeasure lam) := isProbabilityMeasure_expMeasure hlam
  let : IsProbabilityMeasure (expMeasure mu) := isProbabilityMeasure_expMeasure hmu
  unfold mm1Measure
  infer_instance

/-- §6.1. Service nonnegativity on the canonical realization, used to construct `QueueInput`. -/
theorem mm1Measure_service_nonneg (lam mu : ℝ) (hlam : 0 < lam) (hmu : 0 < mu) (n : ℕ) :
    ∀ᵐ ω ∂mm1Measure lam mu hlam hmu, 0 ≤ (ω n).2 := by
  sorry

/-- §6.1. Canonical physical inputs, with the prescribed positive-part real-gap adapter. -/
def canonicalMM1 (lam mu : ℝ) (hlam : 0 < lam) (hmu : 0 < mu) :
    QueueInput MM1Sample (mm1Measure lam mu hlam hmu) where
  interarrival := fun n ω => (ω n).1.toNNReal
  service := fun n ω => (ω n).2
  measurable_interarrival := by intro n; fun_prop
  measurable_service := by intro n; fun_prop
  service_nonneg := mm1Measure_service_nonneg lam mu hlam hmu

/-- §6.1. The canonical realization satisfies the same explicit input assumptions. -/
theorem canonicalMM1_isMM1 (lam mu : ℝ) (hlam : 0 < lam) (hmu : 0 < mu) :
    (canonicalMM1 lam mu hlam hmu).IsMM1 lam mu := by
  sorry

end TauCetiRoadmap.QueueingTheory
