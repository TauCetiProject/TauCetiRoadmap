import Mathlib
import TauCeti.Probability.BrownianMotion.WienerMeasure
import TauCeti.Probability.PointProcess.Poisson.Marking
import TauCetiRoadmap.BrownianSnake.Suggested

/-!
# Excursions of the one-dimensional Brownian snake

**This file is not the roadmap.** The README gives the definitive statements and routes.
Theorems with `sorry` are targets. The roadmap import keeps the same Moore path Borel
structure, duration-one histories, joint probability law and rerooting operation. The
individual Tau Ceti imports supply Wiener measure and the Poisson random measure API.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal BoundedContinuousFunction unitInterval
open TauCeti (MoorePath wienerMeasure)
open TauCetiRoadmap.ContinuumRandomTrees
open TauCetiRoadmap.BrownianSnake

namespace TauCetiRoadmap.BrownianSnakeExcursions

/-! ## Layer 1. Starting with an arbitrary finite path -/

/-- The ordered pair used for the normalized law. -/
abbrev Code := C(I, ℝ) × C(I, ℝ)

/-- The exploration clock is independent of the lifetime of a spatial path. -/
abbrev Run := C(ℝ≥0, MoorePath ℝ)

/-- Lifetime at exploration time `s`. -/
def life (W : Run) (s : ℝ≥0) : ℝ≥0 := (W s).length

/-- Spatial endpoint at exploration time `s`. -/
def tip (W : Run) (s : ℝ≥0) : ℝ := (W s).target

/-- Last active time for runs of bounded duration. -/
def duration (W : Run) : ℝ≥0 := sSup {s | 0 < life W s}

/-- Freeze an exploration. -/
def freeze (s : ℝ≥0) (W : Run) : Run :=
  ⟨fun u ↦ W (min u s), by fun_prop⟩

/-- Start observing at `s`. -/
def shiftRun (s : ℝ≥0) (W : Run) : Run :=
  ⟨fun u ↦ W (s + u), by fun_prop⟩

/-- Retained length between ordered observations. -/
def trunk (W : Run) (s t : ℝ≥0) : ℝ≥0 := sInf (life W '' Set.Icc s t)

/-- The snake property holds simultaneously for all ordered observations. -/
def Coherent (W : Run) : Prop :=
  ∀ s t : ℝ≥0, s ≤ t → ∀ u ≤ trunk W s t, W s u = W t u

/-- §1.1. The free time domain allows an arbitrary initial history. -/
theorem run_space : PolishSpace Run ∧ IsClosed {W | Coherent W} ∧ Measurable duration :=
  sorry

/-- Increment on the newly grown part, held at its final value after its lifetime. -/
def newPart (W : Run) (s t u : ℝ≥0) : ℝ :=
  W t (trunk W s t + u) - W t (trunk W s t)

/-- §1.2. Conditional on the entire lifetime and previous paths the new segment
is fresh Brownian motion stopped at its prescribed length. -/
def IsRestartLaw (w : MoorePath ℝ) (P : Measure Run) : Prop :=
  IsProbabilityMeasure P ∧ (∀ᵐ W ∂P, W 0 = w ∧ Coherent W) ∧
  P.map life = wienerMeasure.map
    (fun B t ↦ (|((w.length : ℝ) + B t)|).toNNReal) ∧
  ∀ s t : ℝ≥0, s ≤ t →
    P.map (fun W ↦ (life W, freeze s W, newPart W s t)) =
      (P.prod wienerMeasure).map (fun p ↦ (life p.1, freeze s p.1,
        fun u ↦ p.2 (min u (life p.1 t - trunk p.1 s t))))

/-- §1.2. All starting paths use one measurable family. -/
def IsRestartKernel (P : Kernel (MoorePath ℝ) Run) : Prop :=
  IsMarkovKernel P ∧ ∀ w, IsRestartLaw w (P w)

/-- §1.2. Existence and uniqueness of the full path-valued Markov family. -/
theorem existsUnique_restartKernel : ∃! P, IsRestartKernel P :=
  sorry

/-- §1.2. Weak continuity for changes of the entire starting history. -/
theorem continuous_restart {P : Kernel (MoorePath ℝ) Run} (hP : IsRestartKernel P)
    (F : Run →ᵇ ℝ) : Continuous (fun w ↦ ∫ W, F W ∂P w) :=
  sorry

/-- Right-continuous natural filtration, expressed using observations at all times before t.
The strict test at t is equivalent to the usual non-strict test in the right limit. -/
def IsRunStop (T : Run → ℝ≥0∞) : Prop :=
  Measurable T ∧ ∀ t : ℝ≥0, ∃ A : Set Run, MeasurableSet A ∧
    ∀ W, T W < t ↔ freeze t W ∈ A

/-- An event observable by a stopping time. -/
def Known (T : Run → ℝ≥0∞) (E : Set Run) : Prop :=
  MeasurableSet E ∧ ∀ t : ℝ≥0, ∃ A : Set Run, MeasurableSet A ∧
    ∀ W, (W ∈ E ∧ T W < t) ↔ freeze t W ∈ A

/-- §1.2. Strong Markov identity, restricted to finite stopping. -/
theorem restart_strongMarkov {P : Kernel (MoorePath ℝ) Run} (hP : IsRestartKernel P)
    (w : MoorePath ℝ) {T : Run → ℝ≥0∞} (hT : IsRunStop T)
    {E : Set Run} (hE : Known T E) :
    let M := (P w).restrict {W | W ∈ E ∧ T W < ⊤}
    M.map (fun W ↦ (freeze (T W).toNNReal W, shiftRun (T W).toNNReal W)) =
      M.bind (fun W ↦ (P (W (T W).toNNReal)).map
        (fun V ↦ (freeze (T W).toNNReal W, V))) :=
  sorry

/-! ## Layer 2. Excursion measure -/

/-- Total realization of samples. Invalid arrays take the trivial value. -/
def realize (h : ℝ≥0 → ℝ≥0) (f : ℝ≥0 → ℝ≥0 → ℝ) : Run := by
  classical
  exact if e : ∃ W : Run, life W = h ∧ (∀ s u, W s u = f s u) then e.choose
    else ContinuousMap.const _ (MoorePath.refl 0)

/-- Extend a unit history to the half-line and dilate it to duration `a`. -/
def inflate (x : ℝ) (a : ℝ≥0) (H : History) : Run :=
  let b := NNReal.sqrt a
  let t := fun s : ℝ≥0 ↦ Set.projIcc (0 : ℝ) 1 zero_le_one ((s / a : ℝ≥0) : ℝ)
  realize (fun s ↦ b * (H.val (t s)).length)
    (fun s u ↦ x + Real.sqrt b * H.val (t s) (u / b))

/-- Lebesgue measure on the nonnegative axis. -/
def dt : Measure ℝ≥0 := (volume : Measure ℝ).comap ((↑) : ℝ≥0 → ℝ)

/-- §2.1. Dilation is a Borel map, with exact recovery on the unit interval. -/
theorem inflate_spec :
    Measurable (fun p : ℝ × ℝ≥0 × History ↦ inflate p.1 p.2.1 p.2.2) ∧
    ∀ (H : History) (s : I), inflate 0 1 H (s.val.toNNReal) = H.val s :=
  sorry

/-- The duration density relative to Lebesgue measure on the nonnegative axis. -/
def durationLaw : Measure ℝ≥0 :=
  dt.withDensity fun a ↦ ENNReal.ofReal
    (1 / (2 * Real.sqrt (2 * Real.pi) * (a : ℝ) * Real.sqrt a))

/-- The specified version for unit duration at spatial origin `x`. -/
def UnitLaw (x : ℝ) (Q : Measure Run) : Prop :=
  ∃ ν : Measure History, IsSnakeLaw (ν.map historyCode) ∧ Q = ν.map (inflate x 1)

/-- §2.1. Disintegration by duration with the exact Itô normalization. -/
def IsExcursionLaw (x : ℝ) (N : Measure Run) : Prop :=
  ∃ ν : Measure History, IsSnakeLaw (ν.map historyCode) ∧
    N = (durationLaw.prod ν).map (fun p ↦ inflate x p.1 p.2)

/-- The starting point is a parameter even for a σ-finite law. -/
def IsExcursionKernel (N : Kernel ℝ Run) : Prop := ∀ x, IsExcursionLaw x (N x)

/-- §2.1. The duration prescription determines both kernels. -/
theorem existsUnique_excursionKernel :
    (∃! N, IsExcursionKernel N) ∧ ∀ x, ∃! Q, UnitLaw x Q :=
  sorry

/-- Restrict any run to unit time and read the ordered lifetime and tip. -/
def runCode (W : Run) : Code :=
  let f : C(I, MoorePath ℝ) := ⟨fun s ↦ W s.val.toNNReal, by fun_prop⟩
  (lifetimeTrace f, tipTrace f)

/-- §2.1. The unit run law and the ordered code used by the metric construction. -/
theorem unit_code {Q : Measure Run} (hQ : UnitLaw 0 Q) :
    Continuous runCode ∧ IsSnakeLaw (Q.map runCode) ∧
      ∀ H : History, runCode (inflate 0 1 H) = historyCode H :=
  sorry

/-- §2.1. The random duration is intrinsic. -/
theorem excursion_shape {x : ℝ} {N : Measure Run} (hN : IsExcursionLaw x N) :
    SigmaFinite N ∧ N.map duration = durationLaw ∧
    ∀ᵐ W ∂N, Coherent W ∧ W 0 = MoorePath.refl x ∧ 0 < duration W ∧
      (∀ s, 0 < life W s ↔ s ∈ Set.Ioo 0 (duration W)) ∧
      (∀ s ≥ duration W, W s = MoorePath.refl x) :=
  sorry

/-- §2.1. Height normalization, independent of the spatial starting point. -/
theorem height_tail {x : ℝ} {N : Measure Run} (hN : IsExcursionLaw x N)
    (h : ℝ≥0) (hh : 0 < h) :
    N {W | ∃ s, h < life W s} = 1 / (2 * (h : ℝ≥0∞)) :=
  sorry

/-- Dilation of duration by `a`, fixing the initial position. -/
def dilate (x : ℝ) (a : ℝ≥0) (W : Run) : Run :=
  let b := NNReal.sqrt a
  realize (fun s ↦ b * life W (s / a))
    (fun s u ↦ x + Real.sqrt b * (W (s / a) (u / b) - x))

/-- Reverse a finite excursion and then hold its initial state. -/
def backwards (W : Run) : Run :=
  ⟨fun s ↦ W (duration W - s), by fun_prop⟩

/-- §2.2. Scaling and reversal of the unrestricted excursion law. -/
theorem excursion_symmetries {x : ℝ} {N : Measure Run} (hN : IsExcursionLaw x N)
    (a : ℝ≥0) (ha : 0 < a) :
    N.map backwards = N ∧ N.map (dilate x a) = (NNReal.sqrt a : ℝ≥0∞) • N :=
  sorry

/-- Apply the same spatial map to all the historical paths. -/
def spatial (f : C(ℝ, ℝ)) (W : Run) : Run :=
  ⟨fun s ↦ (W s).map f, (MoorePath.continuous_map f).comp W.continuous⟩

/-- §2.2. Shift, reflect and reverse, including the fixed-duration version. -/
theorem spatial_symmetries {x : ℝ} {N Q : Measure Run}
    (hN : IsExcursionLaw x N) (hQ : UnitLaw x Q) (y : ℝ) :
    let addY : C(ℝ, ℝ) := ⟨fun z ↦ z + y, by fun_prop⟩
    let mirror : C(ℝ, ℝ) := ⟨fun z ↦ 2*x - z, by fun_prop⟩
    IsExcursionLaw (x+y) (N.map (spatial addY)) ∧ UnitLaw (x+y) (Q.map (spatial addY)) ∧
      N.map (spatial mirror) = N ∧ Q.map (spatial mirror) = Q ∧ Q.map backwards = Q :=
  sorry

/-- §2.2. A prefix density on entire histories, before the unit endpoint. -/
theorem prefix_density {x : ℝ} {N Q : Measure Run}
    (hN : IsExcursionLaw x N) (hQ : UnitLaw x Q) {t : ℝ≥0} (ht : 0 < t) (ht' : t < 1) :
    Q.map (freeze t) =
      ((N.restrict {W | t < duration W}).withDensity (fun W ↦
        ENNReal.ofReal (2 * Real.sqrt (2 * Real.pi) *
          hittingDensity (1 - (t : ℝ)) (life W t)))).map (freeze t) ∧
    ∃ c : ℝ≥0, Q.map (freeze t) ≤ (c : ℝ≥0∞) • N.map (freeze t) :=
  sorry

/-- First complete erasure, including time zero for a trivial path. -/
def erasure (W : Run) : ℝ≥0 := sInf {s | life W s = 0}

/-- §2.3. On the active portion the excursion restarts and runs to erasure. -/
theorem excursion_strongMarkov {x : ℝ} {N : Measure Run} (hN : IsExcursionLaw x N)
    {P : Kernel (MoorePath ℝ) Run} (hP : IsRestartKernel P)
    {T : Run → ℝ≥0∞} (hT : IsRunStop T) {E : Set Run} (hE : Known T E) :
    let M := N.restrict {W | W ∈ E ∧ 0 < T W ∧ T W < (duration W : ℝ≥0∞)}
    M.map (fun W ↦ (freeze (T W).toNNReal W, shiftRun (T W).toNNReal W)) =
      M.bind (fun W ↦ (P (W (T W).toNNReal)).map
        (fun V ↦ (freeze (T W).toNNReal W, freeze (erasure V) V))) :=
  sorry

/-! ## Layer 3. Branching on a line of descent -/

/-- Remove the common trunk over a component, keeping absolute spatial labels. -/
def graft (W : Run) (l r : ℝ≥0) : Run :=
  let v := fun s ↦ min (l + s) r
  realize (fun s ↦ life W (v s) - life W l)
    (fun s u ↦ W (v s) (life W l + u))

/-- The nonempty intervals above the running infimum before erasure. -/
def branches (W : Run) : Set (ℝ≥0 × ℝ≥0) :=
  {p | p.1 < p.2 ∧ p.2 ≤ erasure W ∧ life W p.1 = trunk W 0 p.1 ∧
    life W p.2 = life W p.1 ∧ ∀ u ∈ Set.Ioo p.1 p.2, life W p.1 < life W u}

/-- The point measure records height along the initial path and the whole excursion. -/
def grafts (W : Run) : Measure (ℝ≥0 × Run) :=
  Measure.sum fun p : branches W ↦
    Measure.dirac (life W p.val.1, graft W p.val.1 p.val.2)

/-- The factor two corresponds to one side of the spine. -/
def graftIntensity (N : Kernel ℝ Run) (w : MoorePath ℝ) : Measure (ℝ≥0 × Run) :=
  2 • (dt.restrict (Set.Ioo 0 w.length)).bind
    (fun t ↦ (N (w t)).map (fun V ↦ (t, V)))

/-- §3.1. Poisson grafts and the accounting of time down to erasure. -/
theorem poisson_grafts {N : Kernel ℝ Run} (hN : IsExcursionKernel N)
    {P : Kernel (MoorePath ℝ) Run} (hP : IsRestartKernel P) (w : MoorePath ℝ) :
    TauCeti.Probability.IsPoissonRandomMeasure (P w) grafts (graftIntensity N w) ∧
      ∀ᵐ W ∂P w, life W (erasure W) = 0 ∧
        (∫⁻ p, (duration p.2 : ℝ≥0∞) ∂grafts W) = (erasure W : ℝ≥0∞) ∧
        ∀ p ∈ branches W, duration (graft W p.1 p.2) = p.2 - p.1 :=
  sorry

/-- §3.1. Durations above an attachment determine its start in exploration time. -/
theorem graft_order {P : Kernel (MoorePath ℝ) Run} (hP : IsRestartKernel P)
    (w : MoorePath ℝ) :
    ∀ᵐ W ∂P w, ∀ p ∈ branches W,
      (∫⁻ q in {q : ℝ≥0 × Run | life W p.1 < q.1},
        (duration q.2 : ℝ≥0∞) ∂grafts W) = (p.1 : ℝ≥0∞) :=
  sorry

/-- Brownian history of deterministic length, with absolute starting label. -/
def spine (x : ℝ) (a : ℝ≥0) (B : C(ℝ≥0, ℝ)) : MoorePath ℝ where
  length := a
  toContinuousMap := ⟨fun u ↦ x + B (min u a), by fun_prop⟩
  apply_of_length_le' := by intro t ht; simp [min_eq_right ht]

/-- §3.2. The two sides of a Lebesgue mark, directed away from the mark.
Each is a fresh path-valued process up to killing. -/
theorem spinal_decomposition {x : ℝ} {M : Measure Run} (hM : IsExcursionLaw x M)
    {P : Kernel (MoorePath ℝ) Run} (hP : IsRestartKernel P)
    (F : MoorePath ℝ → Run → Run → ℝ≥0∞) (hF : Measurable (Function.uncurry
      (fun w ↦ Function.uncurry (F w)))) :
    (∫⁻ W, ∫⁻ s in Set.Ioo 0 (duration W),
      F (W s) (⟨fun t ↦ W (s - t), by fun_prop⟩) (shiftRun s W) ∂dt ∂M) =
    ∫⁻ a, ∫⁻ B, ∫⁻ U, ∫⁻ V, F (spine x a B)
      (freeze (erasure U) U) (freeze (erasure V) V)
        ∂P (spine x a B) ∂P (spine x a B) ∂wienerMeasure ∂dt :=
  sorry

/-! ## Layer 4. First passage -/

/-- First hit of the absolute label `-r`, with value infinity on a miss. -/
def hit (r : ℝ) (W : Run) : ℝ≥0∞ := ⨅ s : ℝ≥0, ⨅ _ : tip W s = -r, (s : ℝ≥0∞)

/-- §4.1. Hitting one fixed negative level is a stopping time. -/
theorem hit_exact {M : Measure Run} (hM : IsExcursionLaw 0 M) (r : ℝ) (hr : 0 < r) :
    IsRunStop (hit r) ∧ M {W | hit r W < ⊤} = ENNReal.ofReal (3 / (2 * r ^ 2)) ∧
      ∀ᵐ W ∂M, hit r W < ⊤ →
        0 < hit r W ∧ hit r W < (duration W : ℝ≥0∞) ∧
        ∀ u > (hit r W).toNNReal, ∃ t ∈ Set.Ioo (hit r W).toNNReal u, tip W t < -r :=
  sorry

/-- History observed at the first hit. Only used on the hitting event. -/
def hitPath (r : ℝ) (W : Run) : MoorePath ℝ := W (hit r W).toNNReal

/-- §4.1. Given the whole pre-hit history, post-hit grafts have the indicated
restart law. The unconditional Poisson identity in §3.1 applies at each such path. -/
theorem hit_grafts {M : Measure Run} (hM : IsExcursionLaw 0 M)
    {P : Kernel (MoorePath ℝ) Run} (hP : IsRestartKernel P)
    (r : ℝ) (hr : 0 < r) {E : Set Run} (hE : Known (hit r) E) :
    let A := M.restrict {W | W ∈ E ∧ hit r W < ⊤}
    A.map (fun W ↦ grafts (shiftRun (hit r W).toNNReal W)) =
      A.bind (fun W ↦ (P (hitPath r W)).map grafts) :=
  sorry

/-- §4.2. Survival and prefix formula characterizing the shifted killed BES(−3). -/
theorem hitPath_prefix {M : Measure Run} (hM : IsExcursionLaw 0 M)
    (r : ℝ) (hr : 0 < r) (a : ℝ≥0)
    (F : MoorePath ℝ → ℝ≥0∞) (hF : Measurable F) :
    (∫⁻ W in {W | a < (hitPath r W).length},
      F (spine r a (hitPath r W).toContinuousMap) ∂M[|{W | hit r W < ⊤}]) =
    ∫⁻ B in {B : C(ℝ≥0, ℝ) | ∀ t ≤ a, 0 < r + B t},
      F (spine r a B) * ENNReal.ofReal
        (r ^ 2 / (r + B a) ^ 2 * Real.exp
          (-3 * ∫ t in Set.Icc 0 a, ((r + B t) ^ 2)⁻¹ ∂dt)) ∂wienerMeasure :=
  sorry

/-- Shift the first-hit path so its terminal label is zero. -/
def shiftedHit (r : ℝ) (W : Run) : MoorePath ℝ :=
  (hitPath r W).map ⟨fun z ↦ r + z, by fun_prop⟩

/-- The integral equation before killing, with continuous absorption at the first zero. -/
def KilledSolution (r : ℝ) (B : C(ℝ≥0, ℝ)) (Y : MoorePath ℝ) : Prop :=
  Y 0 = r ∧ Y Y.length = 0 ∧ ∀ t < Y.length, 0 < Y t ∧
    Y t = r + B t - ∫ u in Set.Icc 0 t, 2 / Y u ∂dt

/-- §4.2. A measurable strong solution, unique for almost every driver. -/
theorem hitPath_killed {M : Measure Run} (hM : IsExcursionLaw 0 M)
    (r : ℝ) (hr : 0 < r) :
    let A := M[|{W | hit r W < ⊤}]
    (∀ᵐ W ∂A, let Y := shiftedHit r W
              Y Y.length = 0 ∧ ∀ t < Y.length, 0 < Y t) ∧
    ∃ Y : C(ℝ≥0, ℝ) → MoorePath ℝ, Measurable Y ∧
      (∀ᵐ B ∂wienerMeasure, KilledSolution r B (Y B) ∧
        ∀ Z, KilledSolution r B Z → Z = Y B) ∧
      A.map (shiftedHit r) = wienerMeasure.map Y :=
  sorry

/-- Radial part of seven independent Brownian paths. -/
def radial (B : Fin 7 → C(ℝ≥0, ℝ)) (u : ℝ≥0) : ℝ :=
  Real.sqrt (∑ i, (B i u) ^ 2)

/-- The last visit to `r`, for paths tending to infinity. -/
def lastRadius (r : ℝ) (B : Fin 7 → C(ℝ≥0, ℝ)) : ℝ≥0 :=
  sSup {s | radial B s = r}

/-- Moore path with a prescribed radial stopping length. -/
def radialStop (B : Fin 7 → C(ℝ≥0, ℝ)) (a : ℝ≥0) : MoorePath ℝ :=
  spine 0 a ⟨radial B, by unfold radial; fun_prop⟩

/-- First visit to a radius, used under the seven-dimensional Wiener law. -/
def firstRadius (r : ℝ) (B : Fin 7 → C(ℝ≥0, ℝ)) : ℝ≥0 :=
  sInf {t | radial B t = r}

/-- The whole radial segment between successive first passages, including its length. -/
def radialBlock (r s : ℝ) (B : Fin 7 → C(ℝ≥0, ℝ)) : MoorePath ℝ :=
  spine 0 (firstRadius s B - firstRadius r B)
    ⟨fun t ↦ radial B (firstRadius r B + t), by unfold radial; fun_prop⟩

/-- §4.2. First and last passages from zero, scaling, and all integer moments. -/
theorem radial_passages (r : ℝ) (hr : 0 < r) (k : ℕ) :
    let P := Measure.pi (fun _ : Fin 7 ↦ wienerMeasure)
    (∀ᵐ B ∂P, 0 < firstRadius r B ∧ firstRadius r B ≤ lastRadius r B ∧
      radial B (firstRadius r B) = r ∧ radial B (lastRadius r B) = r) ∧
    P.map (firstRadius r) = P.map (fun B ↦ r.toNNReal ^ 2 * firstRadius 1 B) ∧
    Integrable (fun B ↦ (firstRadius r B : ℝ) ^ k) P :=
  sorry

/-- §4.2. The marked intervals used for disjoint blocks of scales are independent.
Here the marks are radial paths, before adding the independent Poisson grafts. -/
theorem radial_blocks (h : ℕ → ℝ) (hh : StrictMono h) (h0 : 0 ≤ h 0) :
    iIndepFun (fun i : ℕ ↦ radialBlock (h i) (h (i+1)))
      (Measure.pi (fun _ : Fin 7 ↦ wienerMeasure)) :=
  sorry

/-- §4.2. Scaling a radial block rescales its full path and duration together. -/
theorem radial_block_scale {a b : ℝ} (ha : 0 ≤ a) (hb : a < b) (c : ℝ≥0) (hc : 0 < c) :
    let P := Measure.pi (fun _ : Fin 7 ↦ wienerMeasure)
    Measurable (radialBlock a b) ∧
    P.map (radialBlock (c * a) (c * b)) =
      P.map (fun B ↦ let W := radialBlock a b B
                     spine 0 (c ^ 2 * W.length)
                       ⟨fun u ↦ (c : ℝ) * W (u / c^2), by fun_prop⟩) :=
  sorry

/-- §4.2. Time reversal includes the lifetime. The future grafts come from §§2.3 and 3.1. -/
theorem hitPath_reversal {M : Measure Run} (hM : IsExcursionLaw 0 M)
    (r : ℝ) (hr : 0 < r) :
    (M[|{W | hit r W < ⊤}]).map (fun W ↦ (shiftedHit r W).symm) =
    (Measure.pi (fun _ : Fin 7 ↦ wienerMeasure)).map
      (fun B ↦ radialStop B (lastRadius r B)) :=
  sorry

/-- §4.3. Uniform control of the upward oscillation between two descending hits. -/
theorem hit_oscillation :
    ∃ β : ℝ, β ∈ Set.Ioo (0 : ℝ) 1 ∧
    ∀ μ A κ : ℝ, 0 < μ → μ < A → κ ∈ Set.Ioo (0 : ℝ) 1 →
    ∃ C : ℝ, 0 < C ∧ ∀ Q : Measure Run, UnitLaw 0 Q →
      ∀ r ∈ Set.Icc μ A, ∀ ε ∈ Set.Ioo 0 (μ / 2),
        Q {W | hit r W ≤ ENNReal.ofReal (1 - κ) ∧ ∃ t : ℝ≥0,
          hit (r - ε) W ≤ t ∧ (t : ℝ≥0∞) ≤ hit r W ∧ -r + Real.sqrt ε ≤ tip W t} ≤
          ENNReal.ofReal (C * ε ^ β) :=
  sorry

/-- First visit of the continuous label code, with infinity on a miss. -/
def codeHit (p : Code) (r : ℝ) : ℝ≥0∞ :=
  ⨅ s : I, ⨅ _ : p.2 s = -r, (s.val.toNNReal : ℝ≥0∞)

/-- The oscillation test applied to a code in its chosen direction of exploration. -/
def Oscillation (κ ε r : ℝ) (p : Code) : Prop :=
  codeHit p r ≤ ENNReal.ofReal (1 - κ) ∧ ∃ t : I,
    codeHit p (r - ε) ≤ t.val.toNNReal ∧ (t.val.toNNReal : ℝ≥0∞) ≤ codeHit p r ∧
      -r + Real.sqrt ε ≤ p.2 t

/-- §4.3. Joint measurability and the same bound in either direction at each fixed level. -/
theorem code_oscillation :
    Measurable (fun x : Code × ℝ ↦ codeHit x.1 x.2) ∧
    (∀ κ ε : ℝ, MeasurableSet {x : Code × ℝ | Oscillation κ ε x.2 x.1}) ∧
    ∃ β : ℝ, β ∈ Set.Ioo (0 : ℝ) 1 ∧
    ∀ m A κ : ℝ, 0 < m → m < A → κ ∈ Set.Ioo (0 : ℝ) 1 →
    ∃ C : ℝ, 0 < C ∧ ∀ μ : Measure Code, IsSnakeLaw μ →
      ∀ r ∈ Set.Icc m A, ∀ ε ∈ Set.Ioo 0 (m / 2),
        μ {p | Oscillation κ ε r p ∨ Oscillation κ ε r (reverseCode p)} ≤
          ENNReal.ofReal (C * ε ^ β) :=
  sorry

/-! ## Layer 5. Half-line exits and crossings -/

/-- §5.1. The first hit of the boundary is strictly before the tip. -/
def beyondExit (b : ℝ) (w : MoorePath ℝ) : Prop :=
  ∃ a : ℝ≥0, a < w.length ∧ w a ≤ b

/-- §5.1. Contour time spent strictly within ε beyond first exit in lifetime, divided by ε. -/
def exitStrip (b ε : ℝ) (W : Run) : ℝ≥0∞ :=
  dt {s : ℝ≥0 | s ≤ duration W ∧ ∃ a : ℝ≥0, a < life W s ∧ W s a = b ∧
    (∀ u < a, b < W s u) ∧ (life W s : ℝ) < a + ε} / ENNReal.ofReal ε

/-- §5.1. Total exit mass with a fixed version on exceptional trajectories. -/
def exitMass (b : ℝ) (W : Run) : ℝ≥0 :=
  (liminf (fun n : ℕ ↦ exitStrip b ((n : ℝ) + 1)⁻¹ W) atTop).toNNReal

/-- §5.1. Right inverse of the retained contour clock. -/
def retainedTime (b : ℝ) (W : Run) (s : ℝ≥0) : ℝ≥0 :=
  sInf {t : ℝ≥0 | (s : ℝ) < dt.real {r : ℝ≥0 | r ≤ t ∧ ¬ beyondExit b (W r)}}

/-- §5.1. Extend the retained samples at nonnegative rationals if possible.
Off this Borel domain use the trivial run. -/
def truncateRun (b : ℝ) (W : Run) : Run := by
  classical
  exact if h : ∃ V : Run, ∀ q : ℚ,
      V (q : ℝ).toNNReal = W (retainedTime b W (q : ℝ).toNNReal) then h.choose
    else ContinuousMap.const _ (MoorePath.refl 0)

/-- §5.1. Joint Borel measurability on all inputs. -/
theorem measurable_truncateRun : Measurable (Function.uncurry truncateRun) :=
  sorry

/-- §5.1. Cutting deeper first leaves the shallower truncation unchanged. -/
theorem truncateRun_nested {x b c : ℝ} (hb : b < x) (hc : c < b)
    (N : Measure Run) (hN : IsExcursionLaw x N) :
    ∀ᵐ W ∂N, truncateRun b (truncateRun c W) = truncateRun b W :=
  sorry

/-- §5.1. Components of the times strictly beyond first exit. -/
def exitIntervals (b : ℝ) (W : Run) : Set (ℝ≥0 × ℝ≥0) :=
  {p | p.1 < p.2 ∧ ¬ beyondExit b (W p.1) ∧ ¬ beyondExit b (W p.2) ∧
    ∀ t ∈ Set.Ioo p.1 p.2, beyondExit b (W t)}

/-- §5.1. All excursions after first exit, retaining the absolute starting position. -/
def exitPoints (b : ℝ) (W : Run) : Measure Run :=
  Measure.sum (fun p : exitIntervals b W ↦ Measure.dirac (graft W p.val.1 p.val.2))

/-- §5.1. At each fixed boundary the full limit exists and is read from the truncated run. -/
theorem exitMass_truncation {x b : ℝ} (hb : b < x) (N : Measure Run) (hN : IsExcursionLaw x N) :
    Measurable (exitMass b) ∧ AEMeasurable (exitPoints b) N ∧
    ∃ Z : Run → ℝ≥0, Measurable Z ∧
      ∀ᵐ W ∂N, (∀ s : ℝ≥0, truncateRun b W s = W (retainedTime b W s)) ∧
        Tendsto (fun ε : ℝ ↦ exitStrip b ε W) (𝓝[>] 0) (𝓝 (exitMass b W : ℝ≥0∞)) ∧
        exitMass b W = Z (truncateRun b W) ∧ (0 < exitMass b W ↔ ∃ s, tip W s < b) :=
  sorry

/-- §5.1. Conditional Poisson Laplace functional given the whole truncation. -/
theorem exitPoints_special_markov {x b : ℝ} (hb : b < x)
    (N M : Measure Run) (hN : IsExcursionLaw x N) (hM : IsExcursionLaw b M)
    (F f : Run → ℝ≥0∞) (hF : Measurable F) (hf : Measurable f) :
    (∫⁻ W, F (truncateRun b W) * ENNReal.expNeg (∫⁻ V, f V ∂exitPoints b W) ∂N) =
      ∫⁻ W, F (truncateRun b W) * ENNReal.expNeg ((exitMass b W : ℝ≥0∞) *
        ∫⁻ V, 1 - (ENNReal.expNeg (f V) : ℝ≥0∞) ∂M) ∂N :=
  sorry

/-- §5.2. Deeper exit masses add over all grafts at the first cut. -/
theorem exitMass_additive {x b c : ℝ} (hb : b < x) (hc : c < b)
    (N : Measure Run) (hN : IsExcursionLaw x N) :
    ∀ᵐ W ∂N, (exitMass c W : ℝ≥0∞) =
      ∫⁻ V, (exitMass c V : ℝ≥0∞) ∂exitPoints b W :=
  sorry

/-- §5.2. Exit exponent at depth d, including zero Laplace parameter. -/
def exitExponent (d q : ℝ) : ℝ :=
  q / (1 + Real.sqrt (2 / 3) * d * Real.sqrt q) ^ 2

/-- §5.2. Composition of the exit exponents at successive depths. -/
theorem exitExponent_comp (d e q : ℝ) (hd : 0 ≤ d) (he : 0 ≤ e) (hq : 0 ≤ q) :
    exitExponent d (exitExponent e q) = exitExponent (d + e) q := by
  unfold exitExponent
  rw [Real.sqrt_div hq, Real.sqrt_sq (by positivity)]
  field_simp
  ring

/-- §5.2. Laplace transform and first moment of the exit mass. -/
theorem exitMass_transform {x b : ℝ} (hb : b < x) (N : Measure Run) (hN : IsExcursionLaw x N)
    (q : ℝ) (hq : 0 ≤ q) :
    (∫⁻ W, ENNReal.ofReal (1 - Real.exp (-q * exitMass b W)) ∂N) =
      ENNReal.ofReal (exitExponent (x - b) q) ∧
    (∫⁻ W, (exitMass b W : ℝ≥0∞) ∂N) = 1 :=
  sorry

/-- §5.2. Conditional transform on the finite event of crossing b. -/
theorem exitMass_conditional {x b c : ℝ} (hb : b < x) (hc : c < b)
    (N : Measure Run) (hN : IsExcursionLaw x N) (q : ℝ) (hq : 0 ≤ q)
    (F : Run → ℝ≥0∞) (hF : Measurable F) :
    (∫⁻ W in {W : Run | ∃ s, tip W s < b}, F (truncateRun b W) *
      ENNReal.ofReal (Real.exp (-q * exitMass c W)) ∂N) =
    ∫⁻ W in {W : Run | ∃ s, tip W s < b}, F (truncateRun b W) *
      ENNReal.ofReal (Real.exp (-(exitMass b W : ℝ) * exitExponent (b - c) q)) ∂N :=
  sorry

/-- §5.2. Exit mass at rational depths stays away from zero before extinction. -/
theorem exitMass_before_extinction (N : Measure Run) (hN : IsExcursionLaw 0 N) :
    ∀ᵐ W ∂N, ∀ a d : ℝ, 0 < a → a ≤ d → (∃ t, tip W t < -d) →
      ∃ η : ℝ≥0, 0 < η ∧ ∀ q : ℚ, (q : ℝ) ∈ Set.Icc a d → η ≤ exitMass (-(q : ℝ)) W :=
  sorry

/-- §5.3. Lebesgue mass in a low band with the whole ancestral segment above the barrier. -/
def crossingMass (p : Code) (l r : I) (b ε : ℝ) : ℝ :=
  volume.real {s : I | s ∈ Set.Icc l r ∧ p.2 s ≤ b + ε ∧
    ∀ a ∈ Set.Icc (p.1 l).toNNReal (p.1 s).toNNReal,
      b + ε / 8 ≤ ancestralValue p.1 p.2 s a}

/-- §5.3. Uniform in the choice of subtree and level, with local random constants. -/
def SubtreeCrossings (p : Code) : Prop :=
  ∀ l r : I, l < r → p.1 l = p.1 r → (∀ t ∈ Set.Ioo l r, p.1 l < p.1 t) →
    ∀ b : ℝ, b < p.2 l → (∃ t ∈ Set.Ioo l r, p.2 t < b) →
      ∃ c : ℝ, 0 < c ∧ ∀ᶠ ε : ℝ in 𝓝[>] 0, c * ε ^ 2 ≤ crossingMass p l r b ε

/-- §5.3. All crossed levels in a single excursion, before passing to subtrees. -/
theorem crossing_mass_excursion (N : Measure Run) (hN : IsExcursionLaw 0 N) :
    ∀ᵐ W ∂N, ∀ b : ℝ, b < 0 → (∃ t : ℝ≥0, tip W t < b) →
      ∃ c : ℝ, 0 < c ∧ ∀ᶠ ε : ℝ in 𝓝[>] 0,
        c * ε ^ 2 ≤ dt.real {s : ℝ≥0 | s ≤ duration W ∧ tip W s ≤ b + ε ∧
          ∀ a ≤ life W s, b + ε / 8 ≤ W s a} :=
  sorry

/-- §5.3. Simultaneous crossing estimates in the original and minimum-rooted contours. -/
theorem crossing_mass_subtrees (μ : Measure Code) (hμ : IsSnakeLaw μ) :
    ∀ᵐ p ∂μ, SubtreeCrossings p ∧ SubtreeCrossings (reroot (firstArgmin p.2) p) :=
  sorry

/-! ## Layer 6. Minima, volume and conditioning -/

/-- §6.1. A past or future one-sided minimum with a nontrivial witnessing interval. -/
def OneSidedMin (f : C(I, ℝ)) (s : I) : Prop :=
  ∃ t : I, t ≠ s ∧ ∀ u ∈ Set.uIcc s t, f s ≤ f u

/-- §6.1. The first tip minimizer. -/
abbrev minTime (p : Code) : I := firstArgmin p.2

/-- §6.1. Depth below the label at the original root, taken to be zero. -/
def minDepth (p : Code) : ℝ := -p.2 (minTime p)

/-- §6.1. No common one-sided minima, even with opposite directions of time. -/
theorem ae_no_common_increase (μ : Measure Code) (hμ : IsSnakeLaw μ) :
    ∀ᵐ p ∂μ, ∀ s : I, OneSidedMin p.1 s → ¬ OneSidedMin p.2 s :=
  sorry

/-- §6.1. Different local minima have different values. The global minimum is interior. -/
theorem ae_minima (μ : Measure Code) (hμ : IsSnakeLaw μ) :
    ∀ᵐ p ∂μ, (∀ s t : I, IsLocalMin p.2 s → IsLocalMin p.2 t → p.2 s = p.2 t → s = t) ∧
      minTime p ∈ Set.Ioo 0 1 ∧ ∀ s : I, s ≠ minTime p → p.2 (minTime p) < p.2 s :=
  sorry

/-- §6.1. After rerooting at the minimum both endpoints are minima of both paths.
The separation and no-common-increase conclusions hold on the interior. -/
theorem ae_minimum_reroot (μ : Measure Code) (hμ : IsSnakeLaw μ) :
    ∀ᵐ p ∂μ, let y := reroot (minTime p) p
      y.1 0 = 0 ∧ y.1 1 = 0 ∧ y.2 0 = 0 ∧ y.2 1 = 0 ∧
      (∀ s ∈ Set.Ioo (0 : I) 1, 0 < y.1 s ∧ 0 < y.2 s ∧
        (OneSidedMin y.1 s → ¬ OneSidedMin y.2 s)) ∧
      ∀ s ∈ Set.Ioo (0 : I) 1, ∀ t ∈ Set.Ioo (0 : I) 1,
        IsLocalMin y.2 s → IsLocalMin y.2 t → y.2 s = y.2 t → s = t :=
  sorry

/-- §6.1. The depth law is diffuse with support the whole nonnegative half-line. -/
theorem minDepth_law (μ : Measure Code) (hμ : IsSnakeLaw μ) :
    NoAtoms (μ.map minDepth) ∧ (μ.map minDepth).support = Set.Ici 0 :=
  sorry

/-- §6.1. At a fixed negative level the first hit is followed by immediate crossing. -/
theorem ae_cross_after_hit (μ : Measure Code) (hμ : IsSnakeLaw μ) (r : ℝ) (hr : 0 < r) :
    ∀ᵐ p ∂μ, ∀ s : I, p.2 s = -r → (∀ t < s, -r < p.2 t) →
      ∀ u > s, ∃ t ∈ Set.Ioo s u, p.2 t < -r :=
  sorry

/-- §6.2. Time spent within ε of the global minimum. -/
def nearMinMass (p : Code) (ε : ℝ) : ℝ :=
  volume.real {s : I | p.2 s ≤ p.2 (minTime p) + ε}

/-- §6.2. Positive-excursion occupation moments at unit spatial scale. -/
theorem positive_occupation (k : ℕ) (hk : 1 ≤ k) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : ℝ), 0 < x → ∀ N : Measure Run, IsExcursionLaw x N →
      (∫⁻ W in {W : Run | ∀ t : ℝ≥0, 0 < tip W t},
        (dt {t : ℝ≥0 | t ≤ duration W ∧ tip W t ≤ 1}) ^ k ∂N) ≤
          ENNReal.ofReal (C * (1 + x)⁻¹ ^ 3) :=
  sorry

/-- §6.2. Near-minimum mass moments under the duration-one law. -/
theorem nearMinMass_moment (μ : Measure Code) (hμ : IsSnakeLaw μ)
    (k : ℕ) (hk : 1 ≤ k) (δ : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ ε : ℝ, 0 < ε →
      (∫ p, nearMinMass p ε ^ k ∂μ) ≤ C * ε ^ (4 * (k : ℝ) - δ) :=
  sorry

/-- §6.3. Strict near-minimum occupation on a whole variable-duration excursion. -/
def lowTime (W : Run) (ε : ℝ) : ℝ :=
  dt.real {s : ℝ≥0 | s ≤ duration W ∧ tip W s < sInf (Set.range (tip W)) + ε}

/-- §6.3. A second moment away from shallow minima and a cutoff for large duration. -/
theorem lowTime_controls (N : Measure Run) (hN : IsExcursionLaw 0 N) :
    ∃ C : ℝ, 0 < C ∧ ∀ d ε : ℝ, 0 < ε → ε < d →
      (∫⁻ W in {W : Run | ∃ t, tip W t < -d}, ENNReal.ofReal ((lowTime W ε) ^ 2) ∂N) ≤
          ENNReal.ofReal (C * ε ^ 8 / d ^ 2) ∧
      (∫⁻ W in {W : Run | ∀ t, -d ≤ tip W t},
        ENNReal.ofReal ((duration W : ℝ) * lowTime W ε) ∂N) ≤
          ENNReal.ofReal (C * ε ^ 4 * d ^ 2) :=
  sorry

/-- §6.3. Strict near-minimum occupation as a weight on excursions of duration bounded below. -/
theorem lowTime_limit (N : Measure Run) (hN : IsExcursionLaw 0 N)
    (a : ℝ≥0) (ha : 0 < a) (F : Run → ℝ) (hF : Measurable F)
    (hb : ∃ C : ℝ, ∀ W, ‖F W‖ ≤ C) :
    Tendsto (fun ε : ℝ ↦
      ∫ W in {W : Run | a ≤ duration W}, F W * lowTime W ε / ε ^ 4 ∂N)
      (𝓝[>] 0) (𝓝 ((2 / 21) * ∫ W in {W : Run | a ≤ duration W}, F W ∂N)) :=
  sorry

/-- §6.3. Exact small-depth equivalent in the standard excursion normalization. -/
theorem minDepth_asymptotic (μ : Measure Code) (hμ : IsSnakeLaw μ) :
    Tendsto (fun ε : ℝ ↦ μ.real {p : Code | minDepth p < ε} / ε ^ 4)
      (𝓝[>] 0) (𝓝 (2 / 21)) :=
  sorry

/-- §6.3. Weak convergence of the two continuous codes under conditioning. -/
theorem tendsto_conditioned_snake (μ : Measure Code) (hμ : IsSnakeLaw μ)
    (F : Code →ᵇ ℝ) :
    Tendsto (fun ε : ℝ ↦ ∫ p, F p ∂μ[|{p : Code | minDepth p < ε}])
      (𝓝[>] 0) (𝓝 (∫ p, F (reroot (minTime p) p) ∂μ)) :=
  sorry
end TauCetiRoadmap.BrownianSnakeExcursions
