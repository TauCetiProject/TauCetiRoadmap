import Mathlib

/-!
# Perfect sampling and mixing times: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the definitions they need;
every definition has a real body.

The definitions `tvBetweenStarts`, `sepDist`, `hypercubeWalk` and `topToRandom` are copied
verbatim from MarkovChainMixing 1.2, 5.1 and 5.3, which owns them; the definitions `backwardMap`,
`forwardMap`, `backwardCoalescenceTime` and `forwardCoalescenceTime` are copied verbatim from
CouplingFromThePast 1.1 and 2.1, which owns them. They are repeated here only because a roadmap's
Lean file cannot import another roadmap's module.

Suppliers used by the statements: Mathlib `MeasureTheory.tvDist`, `Kernel.Invariant`,
`Kernel.IsReversible`, `Kernel.ofFunOfCountable`, `Measure.uniformOfFinset`, `condExp`,
`Filtration`, `Adapted`, `IsStoppingTime`, `ProbabilityTheory.iIndepFun`,
`ProbabilityTheory.HasLaw`, `Order.height` and `Fin.cycleRange`. Supplier theorems used by the
README's routes and not restated here: MarkovChainMixing `tvBetweenStarts_add_le`,
`sepDist_add_le` and `sepDist_le_of_strongStationaryTime`; CouplingFromThePast
`map_backwardMap_eq_map_forwardMap`, `map_backwardMap_apply`,
`map_backwardCoalescenceTime_eq_map_forwardCoalescenceTime`,
`coalescenceTime_eq_iInf_bot_eq_top` and `measureReal_lt_backwardCoalescenceTime_le_height_mul`.
-/

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Finset
open scoped NNReal ENNReal

namespace TauCetiRoadmap.PerfectSamplingAndMixingTimes

/-! ## Definitions copied verbatim from MarkovChainMixing 1.2, 5.1 and 5.3 -/

section CopiedFromMarkovChainMixing

variable {S : Type*} [MeasurableSpace S] [MeasurableSingletonClass S]

/-- 1.2 (copied verbatim from MarkovChainMixing 1.2): the distance between starting points
`d̄(t) = max_{x,y} ‖κ^t(x, ·) − κ^t(y, ·)‖_TV`. -/
def tvBetweenStarts [Fintype S] [Nonempty S] (κ : Kernel S S) (t : ℕ) : ℝ :=
  univ.sup' univ_nonempty fun p : S × S ↦ tvDist ((κ ^ t) p.1) ((κ ^ t) p.2) / 2

/-- 1.1 (copied verbatim from MarkovChainMixing 5.1): the separation distance
`s_x(t) = max_y (1 − κ^t(x, {y}) / π(y))`. -/
def sepDist [Fintype S] [Nonempty S] (κ : Kernel S S) (π : Measure S) (x : S) (t : ℕ) : ℝ :=
  univ.sup' univ_nonempty fun y ↦ 1 - ((κ ^ t) x).real {y} / π.real {y}

/-- 1.3 (copied verbatim from MarkovChainMixing 5.3): the lazy walk on the hypercube: a uniform
coordinate is replaced by a uniform bit. -/
def hypercubeWalk (n : ℕ) : Kernel (Fin n → Bool) (Fin n → Bool) :=
  Kernel.ofFunOfCountable fun x ↦
    (Measure.uniformOfFinset (univ : Finset (Fin n × Bool))).map fun jb ↦
      Function.update x jb.1 jb.2

/-- 1.4 (copied verbatim from MarkovChainMixing 5.3): the top-to-random shuffle of `n` cards:
the top card is inserted at a uniform position. The state `σ` gives the card `σ i` at position
`i`, position `0` being the top. -/
def topToRandom (n : ℕ) [MeasurableSpace (Equiv.Perm (Fin n))]
    [MeasurableSingletonClass (Equiv.Perm (Fin n))] :
    Kernel (Equiv.Perm (Fin n)) (Equiv.Perm (Fin n)) :=
  Kernel.ofFunOfCountable fun σ ↦
    (Measure.uniformOfFinset (univ : Finset (Fin n))).map fun k ↦ σ * Fin.cycleRange k

end CopiedFromMarkovChainMixing

/-! ## Definitions copied verbatim from CouplingFromThePast 1.1 and 2.1 -/

section CopiedFromCouplingFromThePast

variable {S ξ Ω : Type*}

/-- 2.1 (copied verbatim from CouplingFromThePast 1.1): the backward composition
`F_t = f(·, u 0) ∘ f(·, u 1) ∘ ⋯ ∘ f(·, u (t − 1))`, in which `u k` is the noise of the step
from time `−(k + 1)` to time `−k`. The oldest noise acts first. -/
def backwardMap (f : S → ξ → S) (u : ℕ → ξ) : ℕ → S → S
  | 0 => id
  | t + 1 => fun x => backwardMap f u t (f x (u t))

/-- 2.3 (copied verbatim from CouplingFromThePast 1.1): the forward composition
`G_t = f(·, u (t − 1)) ∘ ⋯ ∘ f(·, u 0)`: the grand coupling of the chains started from every
state and driven by the same noise. -/
def forwardMap (f : S → ξ → S) (u : ℕ → ξ) : ℕ → S → S
  | 0 => id
  | t + 1 => fun x => f (forwardMap f u t x) (u t)

/-- 2.1 (copied verbatim from CouplingFromThePast 2.1): the backward coalescence time, the least
`t` at which the backward composition is constant, and `⊤` if there is none. -/
def backwardCoalescenceTime (f : S → ξ → S) (u : ℕ → ξ) : ℕ∞ :=
  ⨅ (t : ℕ) (_ : ∀ x y, backwardMap f u t x = backwardMap f u t y), (t : ℕ∞)

/-- 2.4 (copied verbatim from CouplingFromThePast 2.1): the forward coalescence time, the least
`t` at which the forward composition is constant, and `⊤` if there is none. -/
def forwardCoalescenceTime (f : S → ξ → S) (u : ℕ → ξ) : ℕ∞ :=
  ⨅ (t : ℕ) (_ : ∀ x y, forwardMap f u t x = forwardMap f u t y), (t : ℕ∞)

end CopiedFromCouplingFromThePast

variable {S ξ Ω : Type*}

/-! ## Layer 1: separation and optimal strong stationary times -/

/-- 1.1: a strong stationary time with a halting state `y` is optimal: `s_x(t) = P(τ > t)`
for every `t`, and every strong stationary time `τ'` of the same chain and filtration has
`P(τ > t) ≤ P(τ' > t)`. -/
theorem sepDist_eq_of_haltingState [MeasurableSpace S] [MeasurableSingletonClass S]
    [Fintype S] [Nonempty S] (κ : Kernel S S) [IsMarkovKernel κ] (π : Measure S)
    [IsProbabilityMeasure π] (hπ : κ.Invariant π) (hpos : ∀ y, 0 < π {y})
    {m : MeasurableSpace Ω} (P : Measure Ω) [IsProbabilityMeasure P] (ℱ : Filtration ℕ m)
    (X : ℕ → Ω → S) (hX : Adapted ℱ X) (x : S) (h0 : ∀ᵐ ω ∂P, X 0 ω = x)
    (hmarkov : ∀ n y, P[(X (n + 1) ⁻¹' {y}).indicator (fun _ ↦ (1 : ℝ)) | ℱ n] =ᵐ[P]
      fun ω ↦ (κ (X n ω)).real {y})
    (τ : Ω → WithTop ℕ) (hτ : IsStoppingTime ℱ τ)
    (hsst : ∀ (t : ℕ) (y : S), P {ω | τ ω = t ∧ X t ω = y} = P {ω | τ ω = t} * π {y})
    (y : S) (hhalt : ∀ t : ℕ, ∀ᵐ ω ∂P, X t ω = y → τ ω ≤ t) (t : ℕ) :
    sepDist κ π x t = P.real {ω | (t : WithTop ℕ) < τ ω} ∧
      ∀ τ' : Ω → WithTop ℕ, IsStoppingTime ℱ τ' →
        (∀ (s : ℕ) (z : S), P {ω | τ' ω = s ∧ X s ω = z} = P {ω | τ' ω = s} * π {z}) →
        P.real {ω | (t : WithTop ℕ) < τ ω} ≤ P.real {ω | (t : WithTop ℕ) < τ' ω} :=
  sorry

/-- 1.2: **Aldous and Diaconis.** For every starting state there is a strong stationary time,
on the space of paths enlarged by a sequence of real numbers, whose tail is the separation
distance: `P(τ > t) = s_x(t)` for every `t`. -/
theorem exists_strongStationaryTime_measureReal_eq_sepDist [MeasurableSpace S]
    [MeasurableSingletonClass S] [Fintype S] [Nonempty S] (κ : Kernel S S) [IsMarkovKernel κ]
    (π : Measure S) [IsProbabilityMeasure π] (hπ : κ.Invariant π) (hpos : ∀ y, 0 < π {y})
    (x : S) :
    ∃ (P : Measure ((ℕ → S) × (ℕ → ℝ))) (ℱ : Filtration ℕ inferInstance)
      (τ : (ℕ → S) × (ℕ → ℝ) → WithTop ℕ),
      IsProbabilityMeasure P ∧ Adapted ℱ (fun n ω ↦ ω.1 n) ∧ (∀ᵐ ω ∂P, ω.1 0 = x) ∧
      (∀ n y, P[((fun ω : (ℕ → S) × (ℕ → ℝ) ↦ ω.1 (n + 1)) ⁻¹' {y}).indicator
          (fun _ ↦ (1 : ℝ)) | ℱ n] =ᵐ[P] fun ω ↦ (κ (ω.1 n)).real {y}) ∧
      IsStoppingTime ℱ τ ∧
      (∀ (t : ℕ) (y : S), P {ω | τ ω = t ∧ ω.1 t = y} = P {ω | τ ω = t} * π {y}) ∧
      ∀ t : ℕ, P.real {ω | (t : WithTop ℕ) < τ ω} = sepDist κ π x t :=
  sorry

/-- 1.3: the separation distance of the lazy hypercube walk is the tail of the coupon
collector's time: `s_x(t) = 1 − #{surjections Fin t → Fin n} / n^t`. -/
theorem sepDist_hypercubeWalk_eq (n : ℕ) [NeZero n] (x : Fin n → Bool) (t : ℕ) :
    sepDist (hypercubeWalk n) (Measure.uniformOfFinset univ) x t =
      1 - (#{w : Fin t → Fin n | Function.Surjective w} : ℝ) / (n : ℝ) ^ t :=
  sorry

/-- 1.4: the separation distance of the top-to-random shuffle is the tail of the time to see
`n − 1` distinct values among uniform draws from `Fin n`:
`s_σ(t) = 1 − #{w : Fin t → Fin n | n − 1 ≤ #(image w)} / n^t`. -/
theorem sepDist_topToRandom_eq (n : ℕ) [NeZero n] [MeasurableSpace (Equiv.Perm (Fin n))]
    [MeasurableSingletonClass (Equiv.Perm (Fin n))] (σ : Equiv.Perm (Fin n)) (t : ℕ) :
    sepDist (topToRandom n) (Measure.uniformOfFinset univ) σ t =
      1 - (#{w : Fin t → Fin n | n - 1 ≤ #(univ.image w)} : ℝ) / (n : ℝ) ^ t :=
  sorry

/-! ## Layer 2: coalescence times and mixing -/

/-- 2.1: **Propp and Wilson.** For a monotone random mapping representation on a finite partial
order with least and greatest elements, and every `t` with `d̄(t) ≤ e⁻¹`, the mean backward
coalescence time is at most `t (log ℓ + e/(e − 1))`, where `ℓ` is the height of `⊤`. -/
theorem lintegral_backwardCoalescenceTime_le [MeasurableSpace S] [Fintype S]
    [MeasurableSingletonClass S] [PartialOrder S] [OrderBot S] [OrderTop S]
    [MeasurableSpace ξ] [MeasurableSpace Ω] {f : S → ξ → S}
    (hf : Measurable (Function.uncurry f)) (hmono : ∀ v, Monotone fun x => f x v)
    {U : ℕ → Ω → ξ} {P : Measure Ω} (hU : ∀ i, Measurable (U i)) (hindep : iIndepFun U P)
    {ρ : Measure ξ} (hlaw : ∀ i, HasLaw (U i) ρ P) {κ : Kernel S S}
    (hrep : ∀ x, ρ.map (f x) = κ x) {t : ℕ} (ht : tvBetweenStarts κ t ≤ Real.exp (-1)) :
    ∫⁻ ω, (backwardCoalescenceTime f (fun i => U i ω) : ℝ≥0∞) ∂P ≤
      t * ENNReal.ofReal (Real.log ((Order.height (⊤ : S)).toNat : ℝ) +
        Real.exp 1 / (Real.exp 1 - 1)) :=
  sorry

/-- 2.2: **Propp and Wilson.** If `T₀, T₁, …, T_m` are the backward coalescence times of `m + 1`
independent noise sequences, then `P(T₀ > j · max(T₁, …, T_m)) ≤ 1 / C(j + m, j)`. -/
theorem measureReal_mul_sup_lt_backwardCoalescenceTime_le [MeasurableSpace S] [Countable S]
    [MeasurableSingletonClass S] [MeasurableSpace ξ] [MeasurableSpace Ω] {f : S → ξ → S}
    (hf : Measurable (Function.uncurry f)) {m : ℕ} {U : Fin (m + 1) × ℕ → Ω → ξ}
    {P : Measure Ω} (hU : ∀ i, Measurable (U i)) (hindep : iIndepFun U P) {ρ : Measure ξ}
    (hlaw : ∀ i, HasLaw (U i) ρ P) (j : ℕ) :
    P.real {ω | (j : ℕ∞) * univ.sup (fun i : Fin m =>
        backwardCoalescenceTime f (fun k => U (i.succ, k) ω)) <
      backwardCoalescenceTime f (fun k => U (0, k) ω)} ≤ 1 / ((j + m).choose j : ℝ) :=
  sorry

/-- 2.2: **Propp and Wilson.** In the same setting, `P(T₀ > T₁ + ⋯ + T_m) ≤ 2^(−m)`. -/
theorem measureReal_sum_lt_backwardCoalescenceTime_le [MeasurableSpace S] [Countable S]
    [MeasurableSingletonClass S] [MeasurableSpace ξ] [MeasurableSpace Ω] {f : S → ξ → S}
    (hf : Measurable (Function.uncurry f)) {m : ℕ} {U : Fin (m + 1) × ℕ → Ω → ξ}
    {P : Measure Ω} (hU : ∀ i, Measurable (U i)) (hindep : iIndepFun U P) {ρ : Measure ξ}
    (hlaw : ∀ i, HasLaw (U i) ρ P) :
    P.real {ω | ∑ i : Fin m, backwardCoalescenceTime f (fun k => U (i.succ, k) ω) <
      backwardCoalescenceTime f (fun k => U (0, k) ω)} ≤ (1 / 2 : ℝ) ^ m :=
  sorry

/-- 2.3: for a monotone random mapping representation of a kernel reversible with respect to a
positive `π`, the separation distance from `⊥` is `1 − P(G_t ≡ ⊥)/π(⊥)`, where `G_t` is the
forward composition. -/
theorem sepDist_bot_top_eq [MeasurableSpace S] [Fintype S] [MeasurableSingletonClass S]
    [PartialOrder S] [OrderBot S] [OrderTop S] [MeasurableSpace ξ] [MeasurableSpace Ω]
    {f : S → ξ → S} (hf : Measurable (Function.uncurry f))
    (hmono : ∀ v, Monotone fun x => f x v) {U : ℕ → Ω → ξ} {P : Measure Ω}
    (hU : ∀ i, Measurable (U i)) (hindep : iIndepFun U P) {ρ : Measure ξ}
    (hlaw : ∀ i, HasLaw (U i) ρ P) {κ : Kernel S S} (hrep : ∀ x, ρ.map (f x) = κ x)
    (π : Measure S) [IsProbabilityMeasure π] (hrev : κ.IsReversible π)
    (hpos : ∀ y, 0 < π {y}) (t : ℕ) :
    sepDist κ π ⊥ t =
      1 - P.real {ω | ∀ x, forwardMap f (fun i => U i ω) t x = ⊥} / π.real {⊥} :=
  sorry

/-- 2.4: the update of the walk on `{0, 1, …, n}` that moves every state up (for `true`) or down
(for `false`) by one, staying put at the ends. -/
def pathUpdate (n : ℕ) (x : Fin (n + 1)) (b : Bool) : Fin (n + 1) :=
  if b then ⟨min (x.val + 1) n, by omega⟩ else ⟨x.val - 1, by omega⟩

/-- 2.4: the partial sums `S_s = Σ_{k<s} (±1)` of the steps given by the noise. -/
def stepSum (u : ℕ → Bool) (s : ℕ) : ℤ :=
  ∑ k ∈ range s, if u k then 1 else -1

/-- 2.4: the range `max_{s ≤ t} S_s − min_{s ≤ t} S_s` of the partial sums up to time `t`. -/
def stepRange (u : ℕ → Bool) (t : ℕ) : ℤ :=
  (range (t + 1)).sup' nonempty_range_add_one (stepSum u) -
    (range (t + 1)).inf' nonempty_range_add_one (stepSum u)

/-- 2.4: for every noise sequence, the forward coalescence time of the walk on `{0, 1, …, n}` is
the first time the range of the partial sums reaches `n`. -/
theorem forwardCoalescenceTime_pathUpdate (n : ℕ) (u : ℕ → Bool) :
    forwardCoalescenceTime (pathUpdate n) u =
      ⨅ (t : ℕ) (_ : (n : ℤ) ≤ stepRange u t), (t : ℕ∞) :=
  sorry

/-- 2.4: with fair coins, the mean backward coalescence time of the walk on `{0, 1, …, n}` is
`n (n + 1) / 2`. -/
theorem lintegral_backwardCoalescenceTime_pathUpdate (n : ℕ) [MeasurableSpace Ω]
    {U : ℕ → Ω → Bool} {P : Measure Ω} (hU : ∀ i, Measurable (U i)) (hindep : iIndepFun U P)
    (hlaw : ∀ i, HasLaw (U i) (Measure.uniformOfFinset univ) P) :
    ∫⁻ ω, (backwardCoalescenceTime (pathUpdate n) (fun i => U i ω) : ℝ≥0∞) ∂P =
      (n * (n + 1) / 2 : ℝ≥0∞) :=
  sorry

/-! ## Layer 3: read-once coupling from the past -/

/-- 3.1: the successive times `v₀ < v₁ < ⋯` at which the noise lies in `C`; `sInf ∅ = 0` is
the junk value when there is no further visit. -/
def visitTime (C : Set ξ) (u : ℕ → ξ) : ℕ → ℕ
  | 0 => sInf {k | u k ∈ C}
  | j + 1 => sInf {k | visitTime C u j < k ∧ u k ∈ C}

/-- 3.1: the `j`-th read-once sample: the maps of the noise `u (v_j), …, u (v_{j+1} − 1)`,
composed forward and evaluated at `x₀`. -/
def readOnceSample (f : S → ξ → S) (C : Set ξ) (u : ℕ → ξ) (x₀ : S) (j : ℕ) : S :=
  forwardMap f (fun k => u (visitTime C u j + k)) (visitTime C u (j + 1) - visitTime C u j) x₀

/-- 3.1: **Wilson's read-once coupling from the past.** If every map with noise in `C` is
constant and `ρ(C) > 0`, the read-once samples are independent, each with law `π`, for every
invariant probability `π`. -/
theorem readOnceSample_iIndepFun_hasLaw [MeasurableSpace S] [Countable S]
    [MeasurableSingletonClass S] [MeasurableSpace ξ] [MeasurableSpace Ω] {f : S → ξ → S}
    (hf : Measurable (Function.uncurry f)) {U : ℕ → Ω → ξ} {P : Measure Ω}
    (hU : ∀ i, Measurable (U i)) (hindep : iIndepFun U P) {ρ : Measure ξ}
    (hlaw : ∀ i, HasLaw (U i) ρ P) {κ : Kernel S S} (hrep : ∀ x, ρ.map (f x) = κ x)
    {C : Set ξ} (hCm : MeasurableSet C) (hCpos : 0 < ρ C)
    (hC : ∀ v ∈ C, ∀ x y, f x v = f y v) (π : Measure S) [IsProbabilityMeasure π]
    (hπ : κ.Invariant π) (x₀ : S) :
    iIndepFun (fun j ω => readOnceSample f C (fun i => U i ω) x₀ j) P ∧
      ∀ j, HasLaw (fun ω => readOnceSample f C (fun i => U i ω) x₀ j) π P :=
  sorry

end TauCetiRoadmap.PerfectSamplingAndMixingTimes
