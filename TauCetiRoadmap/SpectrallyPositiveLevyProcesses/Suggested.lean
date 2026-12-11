import Mathlib
import TauCeti.Probability.Distributions.Stable.Basic
import TauCeti.Probability.Distributions.Stable.PDF
import TauCetiRoadmap.LevyProcesses.Suggested
import TauCetiRoadmap.SkorokhodSpace.Suggested
import TauCetiRoadmap.SpatialPointProcessFoundations.Suggested

/-!
# Spectrally positive Lévy processes: target signatures

This file is not the roadmap: the roadmap is `README.md`. Against the pinned Mathlib and Tau Ceti,
it states the roadmap's headline theorems, each with `sorry`, together with the few definitions
their statements need, each with a real body.

From Layer 2 on, the process is the coordinate process `coord` on `Cadlag ℝ = D([0,∞);ℝ)` under
a law `Q`. `ψ(s) = log E e^{-s X₁}` is `logLaplace` (`s` stands for the README's `λ`). Three other
roadmaps' `Suggested.lean` files are imported because the pinned Tau Ceti has none of these
carriers: LevyProcesses (`IsLevyProcess`, its copy of `LevyTriplet`, `HasLevyTriplet`),
SkorokhodSpace (`Cadlag`, `CadlagUnit`, `ofFun`, `stop`, `shift`, `restrictUnit`, `runningSup`,
`firstPassage`, `vervaat`) and SpatialPointProcessFoundations (`IsPoissonRandomMeasure`).
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped NNReal ENNReal

namespace TauCetiRoadmap.SpectrallyPositiveLevyProcesses

open TauCetiRoadmap.SkorokhodSpace TauCetiRoadmap.SkorokhodSpace.OptimalTransport
open TauCetiRoadmap.LevyProcesses.InfinitelyDivisibleLawsAndTriangularArrays (LevyTriplet
  HasLevyTriplet)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : ℝ≥0 → Ω → ℝ}

/-! ## Layer 1: spectrally positive processes and their exponents -/

/-- 1.1 A spectrally positive Lévy process: a Lévy process (LevyProcesses 1.1) whose paths almost
surely have no negative jumps (`X (t-) ≤ X t`) and are not almost surely nondecreasing. -/
structure IsSpectrallyPositive (X : ℝ≥0 → Ω → ℝ) (P : Measure Ω) : Prop where
  isLevyProcess : LevyProcesses.IsLevyProcess X P
  ae_leftLim_le : ∀ᵐ ω : Ω ∂P, ∀ t : ℝ≥0, Function.leftLim (fun s : ℝ≥0 ↦ X s ω) t ≤ X t ω
  not_ae_monotone : ¬ ∀ᵐ ω : Ω ∂P, Monotone fun t : ℝ≥0 ↦ X t ω

/-- 1.1 **Spectral positivity through the triplet**: `ν(-∞, 0) = 0` and one of the four
subordinator conditions of LevyProcesses 3.1 fails. -/
theorem isSpectrallyPositive_iff {T : LevyTriplet} (hX : LevyProcesses.IsLevyProcess X P)
    (hT : HasLevyTriplet (P.map (X 1)) T) :
    IsSpectrallyPositive X P ↔ T.levyMeasure (Iio 0) = 0 ∧
      ¬ (T.gaussVar = 0 ∧ ∫⁻ x : ℝ, ENNReal.ofReal (min 1 x) ∂T.levyMeasure < ∞ ∧
        0 ≤ T.drift - ∫ x : ℝ in Ioc 0 1, x ∂T.levyMeasure) := by
  sorry

/-- 1.2 The Laplace exponent `ψ_μ(s) = log ∫ e^{-s x} dμ(x)`: Mathlib's `cgf` at `-s`. -/
def logLaplace (μ : Measure ℝ) (s : ℝ) : ℝ :=
  cgf id μ (-s)

/-- 1.2 The Lévy–Khintchine form `-b s + σ² s² / 2 + ∫ (e^{-s x} - 1 + s x 1{|x| ≤ 1}) dν`. -/
def tripletLogLaplace (T : LevyTriplet) (s : ℝ) : ℝ :=
  -(T.drift * s) + (T.gaussVar : ℝ) * s ^ 2 / 2 +
    ∫ x : ℝ, (Real.exp (-(s * x)) - 1 + if |x| ≤ 1 then s * x else 0) ∂T.levyMeasure

/-- 1.2 **The Laplace exponent**: for `t, s ≥ 0`, `e^{-s X t}` is integrable and
`log E e^{-s X t} = t ψ_T(s)`. -/
theorem IsSpectrallyPositive.logLaplace_map_eq {T : LevyTriplet}
    (hX : IsSpectrallyPositive X P) (hT : HasLevyTriplet (P.map (X 1)) T) (t : ℝ≥0) {s : ℝ}
    (hs : 0 ≤ s) :
    Integrable (fun ω : Ω ↦ Real.exp (-(s * X t ω))) P ∧
      logLaplace (P.map (X t)) s = (t : ℝ) * tripletLogLaplace T s := by
  sorry

/-- 1.2 **Shape of `ψ`**: convex on `[0, ∞)`, tending to `+∞`. -/
theorem IsSpectrallyPositive.convexOn_logLaplace (hX : IsSpectrallyPositive X P) :
    ConvexOn ℝ (Ici 0) (logLaplace (P.map (X 1))) ∧
      Tendsto (logLaplace (P.map (X 1))) atTop atTop := by
  sorry

/-- 1.3 The right inverse `Φ(q) = sup {s ≥ 0 | ψ(s) = q}`, the largest root. -/
def logLaplaceRightInv (μ : Measure ℝ) (q : ℝ) : ℝ :=
  sSup {s : ℝ | 0 ≤ s ∧ logLaplace μ s = q}

/-- 1.3 **The right inverse**: `ψ ∘ Φ = id`, `Φ` continuous strictly increasing, `Φ ∘ ψ = id` on
`[Φ(0), ∞)`, and `Φ(0) > 0` iff `ψ < 0` somewhere. -/
theorem IsSpectrallyPositive.logLaplaceRightInv_spec (hX : IsSpectrallyPositive X P) :
    (∀ q : ℝ, 0 ≤ q →
      logLaplace (P.map (X 1)) (logLaplaceRightInv (P.map (X 1)) q) = q) ∧
    StrictMonoOn (logLaplaceRightInv (P.map (X 1))) (Ici 0) ∧
    ContinuousOn (logLaplaceRightInv (P.map (X 1))) (Ici 0) ∧
    (∀ s : ℝ, logLaplaceRightInv (P.map (X 1)) 0 ≤ s →
      logLaplaceRightInv (P.map (X 1)) (logLaplace (P.map (X 1)) s) = s) ∧
    (0 < logLaplaceRightInv (P.map (X 1)) 0 ↔
      ∃ s : ℝ, 0 < s ∧ logLaplace (P.map (X 1)) s < 0) := by
  sorry

/-- 1.4 The `S₀` scale `(-cos (π α / 2)) ^ (1 / α)` of `X₁` when `ψ(s) = s ^ α`. -/
def stableScale (α : ℝ) : ℝ≥0 :=
  Real.toNNReal ((-Real.cos (Real.pi * α / 2)) ^ (1 / α))

/-- 1.4 The `S₀` location `stableScale α * tan (π α / 2)` (the `S₁` location is `0`). -/
def stableLocation (α : ℝ) : ℝ :=
  stableScale α * Real.tan (Real.pi * α / 2)

/-- 1.4 A spectrally positive `α`-stable process: spectrally positive with `ψ(s) = s ^ α`. -/
structure IsStableSpectrallyPositive (α : ℝ) (X : ℝ≥0 → Ω → ℝ) (P : Measure Ω) : Prop where
  isSpectrallyPositive : IsSpectrallyPositive X P
  logLaplace_eq : ∀ s : ℝ, 0 ≤ s → logLaplace (P.map (X 1)) s = s ^ α

/-- 1.4 **Conversion to Nolan's `S₀`**, `1 < α ≤ 2`. -/
theorem isStableSpectrallyPositive_iff {α : ℝ} (hα : α ∈ Ioc 1 2)
    (hX : LevyProcesses.IsLevyProcess X P) :
    IsStableSpectrallyPositive α X P ↔
      P.map (X 1) = TauCeti.Probability.stableMeasure α 1 (stableScale α) (stableLocation α) := by
  sorry

/-- 1.4 **Scaling**: `t ↦ c^{-1/α} X (c t)` has the law of `X`. -/
theorem IsStableSpectrallyPositive.map_scale {α : ℝ} (hα : α ∈ Ioc 1 2)
    (hX : IsStableSpectrallyPositive α X P) {c : ℝ≥0} (hc : 0 < c) :
    P.map (fun (ω : Ω) (t : ℝ≥0) ↦ (c : ℝ) ^ (-1 / α) * X (c * t) ω) =
      P.map (fun (ω : Ω) (t : ℝ≥0) ↦ X t ω) := by
  sorry

/-- 1.4 The density `p_t(y) = t^{-1/α} p_1(t^{-1/α} y)` of `X t`, `p_1` Tau Ceti's `S₀` density. -/
def stableDensity (α t y : ℝ) : ℝ :=
  t ^ (-1 / α) *
    TauCeti.Probability.stablePDFReal α 1 (stableScale α) (stableLocation α) (t ^ (-1 / α) * y)

/-- 1.4 **Densities**: for `t > 0`, `X t` has the density `stableDensity α t`. -/
theorem IsStableSpectrallyPositive.map_eq_withDensity {α : ℝ} (hα : α ∈ Ioc 1 2)
    (hX : IsStableSpectrallyPositive α X P) {t : ℝ≥0} (ht : 0 < t) :
    P.map (X t) = volume.withDensity fun y : ℝ ↦ ENNReal.ofReal (stableDensity α t y) := by
  sorry

/-- 1.4 **`p_1(0) = 1 / (α Γ(1 - 1/α))`.** -/
theorem stableDensity_one_zero {α : ℝ} (hα : α ∈ Ioc 1 2) :
    stableDensity α 1 0 = 1 / (α * Real.Gamma (1 - 1 / α)) := by
  sorry

/-- 1.4 The coordinate process on `D([0,∞);ℝ)`. -/
def coord (t : ℝ≥0) (x : Cadlag ℝ) : ℝ :=
  x t

/-- 1.4 **The stable law on `D`** exists and is unique. -/
theorem existsUnique_isStableSpectrallyPositive {α : ℝ} (hα : α ∈ Ioc 1 2) :
    ∃! Q : Measure (Cadlag ℝ), IsStableSpectrallyPositive α coord Q := by
  sorry

/-! ## Layer 2: first passage below a level -/

/-- 2.1 The negated path `t ↦ -x t`. -/
def negPath (x : Cadlag ℝ) : Cadlag ℝ :=
  ⟨fun t : ℝ≥0 ↦ -x t, x.isCadlag.continuous_comp continuous_neg⟩

/-- 2.1 The first passage `T_a(x) = inf {t | x t < -a}`, in `[0, ∞]`: SkorokhodSpace 3.2's
`Cadlag.firstPassage a` of the negated path, Borel with it. -/
def firstPassageBelow (a : ℝ) (x : Cadlag ℝ) : ℝ≥0∞ :=
  Cadlag.firstPassage a (negPath x)

/-- 2.1 The running infimum `I_t(x) = inf_{s ≤ t} x s`: minus SkorokhodSpace 3.1's
`Cadlag.runningSup` of the negated path. -/
def runningInf (x : Cadlag ℝ) (t : ℝ≥0) : ℝ :=
  -Cadlag.runningSup (negPath x) t

/-- 2.1 The reflected process `x - I(x)`. -/
def reflected (x : Cadlag ℝ) (t : ℝ≥0) : ℝ :=
  x t - runningInf x t

/-- 2.1 **Continuous passage**: a.s., at every finite `T_a`, `a ≥ 0`, `X = I = -a`. -/
theorem IsSpectrallyPositive.ae_apply_firstPassageBelow {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) :
    ∀ᵐ x : Cadlag ℝ ∂Q, ∀ a : ℝ, 0 ≤ a → firstPassageBelow a x ≠ ⊤ →
      x (firstPassageBelow a x).toNNReal = -a ∧
        runningInf x (firstPassageBelow a x).toNNReal = -a := by
  sorry

/-- 2.1 **First passage is a stopping time of the right-continuous hull** `F₊`, which keeps the
adaptedness of `coord` and the independence of `F s` from the increments after `s`. -/
theorem isStoppingTime_firstPassageBelow {Q : Measure (Cadlag ℝ)} [IsProbabilityMeasure Q]
    (F : Filtration ℝ≥0 (inferInstance : MeasurableSpace (Cadlag ℝ)))
    (hF : StronglyAdapted F coord)
    (hind : ∀ s t : ℝ≥0, s ≤ t →
      Indep (MeasurableSpace.comap (fun x : Cadlag ℝ ↦ x t - x s) (borel ℝ)) (F s) Q) :
    StronglyAdapted F.rightCont coord ∧
      (∀ s t : ℝ≥0, s ≤ t →
        Indep (MeasurableSpace.comap (fun x : Cadlag ℝ ↦ x t - x s) (borel ℝ))
          (F.rightCont s) Q) ∧
      ∀ a : ℝ, IsStoppingTime F.rightCont
        (fun x : Cadlag ℝ ↦ (firstPassageBelow a x : WithTop ℝ≥0)) := by
  sorry

/-- 2.2 **Laplace transform of first passage**: `E[e^{-q T_a}; T_a < ∞] = e^{-a Φ(q)}`. -/
theorem IsSpectrallyPositive.lintegral_exp_firstPassageBelow {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) {a q : ℝ} (ha : 0 ≤ a) (hq : 0 ≤ q) :
    ∫⁻ x : Cadlag ℝ in {x : Cadlag ℝ | firstPassageBelow a x ≠ ⊤},
        ENNReal.ofReal (Real.exp (-(q * (firstPassageBelow a x).toReal))) ∂Q =
      ENNReal.ofReal (Real.exp (-(a * logLaplaceRightInv (Q.map (coord 1)) q))) := by
  sorry

/-- 2.2 **First passage is a subordinator** when `Φ(0) = 0`. -/
theorem IsSpectrallyPositive.isLevyProcess_firstPassageBelow {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) (h0 : logLaplaceRightInv (Q.map (coord 1)) 0 = 0) :
    LevyProcesses.IsLevyProcess
        (fun (a : ℝ≥0) (x : Cadlag ℝ) ↦ (firstPassageBelow a x).toReal) Q ∧
      ∀ᵐ x : Cadlag ℝ ∂Q, Monotone fun a : ℝ≥0 ↦ (firstPassageBelow a x).toReal := by
  sorry

/-- 2.3 **Splitting at an exponential time** `e_q` (integrated out): `-I_{e_q}` is exponential of
rate `Φ(q)` and independent of `X_{e_q} - I_{e_q}`. -/
theorem IsSpectrallyPositive.lintegral_exp_runningInf_reflected {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) {q : ℝ} (hq : 0 < q) {f g : ℝ → ℝ≥0∞}
    (hf : Measurable f) (hg : Measurable g) :
    ∫⁻ t : ℝ in Ioi 0, ENNReal.ofReal (q * Real.exp (-(q * t))) *
        ∫⁻ x : Cadlag ℝ, f (-runningInf x t.toNNReal) * g (reflected x t.toNNReal) ∂Q =
      (∫⁻ a : ℝ in Ioi 0, f a *
          ENNReal.ofReal (logLaplaceRightInv (Q.map (coord 1)) q *
            Real.exp (-(logLaplaceRightInv (Q.map (coord 1)) q * a)))) *
        ∫⁻ t : ℝ in Ioi 0, ENNReal.ofReal (q * Real.exp (-(q * t))) *
          ∫⁻ x : Cadlag ℝ, g (reflected x t.toNNReal) ∂Q := by
  sorry

/-- 2.3 **Kendall's identity, measure form**: `t P(T_a ∈ dt, T_a < ∞) da = a P(-X_t ∈ da) dt`
on `(0, ∞)²`, with no density hypothesis (it covers `X t = -c t`). -/
theorem IsSpectrallyPositive.lintegral_lintegral_firstPassageBelow {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) {f : ℝ → ℝ → ℝ≥0∞}
    (hf : Measurable (Function.uncurry f)) :
    ∫⁻ a : ℝ in Ioi 0, ∫⁻ x : Cadlag ℝ in {x : Cadlag ℝ | firstPassageBelow a x < ⊤},
        ENNReal.ofReal (firstPassageBelow a x).toReal * f (firstPassageBelow a x).toReal a ∂Q =
      ∫⁻ t : ℝ in Ioi 0, ∫⁻ x : Cadlag ℝ in {x : Cadlag ℝ | x t.toNNReal < 0},
        ENNReal.ofReal (-x t.toNNReal) * f t (-x t.toNNReal) ∂Q := by
  sorry

/-- 2.3 **Kendall's identity, density form**: with jointly continuous densities `p t ≥ 0` of
`X t`, `P(T_a ≤ t) = ∫_0^t a p_s(-a) / s ds` for `a > 0`. -/
theorem IsSpectrallyPositive.measure_firstPassageBelow_le {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) {p : ℝ → ℝ → ℝ}
    (hp : ContinuousOn (Function.uncurry p) (Ioi 0 ×ˢ univ))
    (hp0 : ∀ t y : ℝ, 0 < t → 0 ≤ p t y)
    (hlaw : ∀ t : ℝ≥0, 0 < t →
      Q.map (coord t) = volume.withDensity fun y : ℝ ↦ ENNReal.ofReal (p t y))
    {a : ℝ} (ha : 0 < a) (t : ℝ≥0) :
    Q {x : Cadlag ℝ | firstPassageBelow a x ≤ t} =
      ∫⁻ s : ℝ in Ioc 0 (t : ℝ), ENNReal.ofReal (a * p s (-a) / s) := by
  sorry

/-- 2.4 Unbounded variation, read on the triplet: `σ² > 0` or `∫_{[-1,1]} |x| dν = ∞`. -/
def HasUnboundedVariation (T : LevyTriplet) : Prop :=
  T.gaussVar ≠ 0 ∨ ∫⁻ y : ℝ in Icc (-1) 1, ENNReal.ofReal |y| ∂T.levyMeasure = ⊤

/-- 2.4 **Regularity of `0`**: `T_0 = 0`; immediately positive iff unbounded variation. -/
theorem IsSpectrallyPositive.regular {Q : Measure (Cadlag ℝ)} {T : LevyTriplet}
    (hQ : IsSpectrallyPositive coord Q) (hT : HasLevyTriplet (Q.map (coord 1)) T) :
    (∀ᵐ x : Cadlag ℝ ∂Q, firstPassageBelow 0 x = 0) ∧
      ((∀ᵐ x : Cadlag ℝ ∂Q, ∀ ε : ℝ≥0, 0 < ε → ∃ t : ℝ≥0, 0 < t ∧ t < ε ∧ 0 < x t) ↔
        HasUnboundedVariation T) ∧
      (¬ HasUnboundedVariation T →
        ∀ᵐ x : Cadlag ℝ ∂Q, ∃ ε : ℝ≥0, 0 < ε ∧ ∀ t : ℝ≥0, t < ε → x t ≤ 0) := by
  sorry

/-! ## Layer 3: the reflected process and its local time -/

/-- 3.1 **The infimum is continuous** almost surely. -/
theorem IsSpectrallyPositive.ae_continuous_runningInf {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) :
    ∀ᵐ x : Cadlag ℝ ∂Q, Continuous (runningInf x) := by
  sorry

/-- 3.2 The process restarted at `τ`: `s ↦ x (τ + s) - x τ`. -/
def restart (τ : ℝ≥0) (x : Cadlag ℝ) : Cadlag ℝ :=
  Cadlag.ofFun fun s : ℝ≥0 ↦ x (τ + s) - x τ

/-- 3.2 The reflection of `y` from `z`: `t ↦ z + y t - min 0 (z + inf_{s ≤ t} y s)`. -/
def reflectFrom (z : ℝ) (y : Cadlag ℝ) (t : ℝ≥0) : ℝ :=
  z + y t - min 0 (z + runningInf y t)

/-- 3.2 **The reflected process after a time** (every path). -/
theorem reflected_add (x : Cadlag ℝ) (τ t : ℝ≥0) :
    reflected x (τ + t) = reflectFrom (reflected x τ) (restart τ x) t := by
  sorry

/-- 3.2 **Strong Markov property of `X - I`** at an a.s. finite stopping time. -/
theorem IsSpectrallyPositive.reflected_strongMarkov {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q)
    (F : Filtration ℝ≥0 (inferInstance : MeasurableSpace (Cadlag ℝ)))
    (hF : StronglyAdapted F coord)
    (hind : ∀ s t : ℝ≥0, s ≤ t →
      Indep (MeasurableSpace.comap (fun x : Cadlag ℝ ↦ x t - x s) (borel ℝ)) (F s) Q)
    (τ : Cadlag ℝ → WithTop ℝ≥0) (hτ : IsStoppingTime F τ) (hfin : ∀ᵐ x : Cadlag ℝ ∂Q, τ x ≠ ⊤)
    {G : (ℝ≥0 → ℝ) → ℝ≥0∞} (hG : Measurable G) {A : Set (Cadlag ℝ)}
    (hA : MeasurableSet[hτ.measurableSpace] A) :
    ∫⁻ x : Cadlag ℝ in A, G (fun t : ℝ≥0 ↦ reflected x ((τ x).untopA + t)) ∂Q =
      ∫⁻ x : Cadlag ℝ in A,
        ∫⁻ y : Cadlag ℝ, G (reflectFrom (reflected x (τ x).untopA) y) ∂Q ∂Q := by
  sorry

/-- 3.3 **`-I` is the local time of `X - I` at `0`**: it increases only where `X = I`, its Stieltjes
measure (`μ (s, t] = I_s - I_t`, no atom at `0`) is carried by `{X = I}`, and its inverse is
`a ↦ T_a`. -/
theorem IsSpectrallyPositive.runningInf_isLocalTime {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) :
    ∀ᵐ x : Cadlag ℝ ∂Q, (∀ s t : ℝ≥0, s ≤ t → runningInf x t < runningInf x s →
        ∃ u ∈ Icc s t, reflected x u = 0) ∧
      (∃ μ : Measure ℝ≥0, (∀ s t : ℝ≥0, s ≤ t →
          μ (Ioc s t) = ENNReal.ofReal (runningInf x s - runningInf x t)) ∧
        μ {(0 : ℝ≥0)} = 0 ∧ μ {u : ℝ≥0 | reflected x u ≠ 0} = 0) ∧
      ∀ a : ℝ, 0 ≤ a →
        firstPassageBelow a x = ⨅ (t : ℝ≥0) (_ : a < -runningInf x t), (t : ℝ≥0∞) := by
  sorry

/-! ## Layer 4: Itô's excursion theorem for `X - I` -/

/-- 4.1 The lifetime `ζ(ω) = sup {s | ω s ≠ 0}`, in `[0, ∞]`. -/
def lifetime (ω : Cadlag ℝ) : ℝ≥0∞ :=
  ⨆ (s : ℝ≥0) (_ : ω s ≠ 0), (s : ℝ≥0∞)

/-- 4.1 The Borel excursion space: nonnegative paths with `0 < ζ < ∞` (positivity: 4.2). -/
def excursionSet : Set (Cadlag ℝ) :=
  {ω : Cadlag ℝ | 0 < lifetime ω ∧ lifetime ω < ⊤ ∧ ∀ s : ℝ≥0, 0 ≤ ω s}

/-- 4.1 **The excursion space and the lifetime are Borel** (tests at rational times). -/
theorem measurableSet_excursionSet : MeasurableSet excursionSet ∧ Measurable lifetime := by
  sorry

/-- 4.2 `T_{a-} = sup_{0 ≤ b < a} T_b`, the start of the excursion at level `a`. -/
def excursionStart (a : ℝ) (x : Cadlag ℝ) : ℝ≥0∞ :=
  ⨆ (b : ℝ) (_ : 0 ≤ b) (_ : b < a), firstPassageBelow b x

/-- 4.2 The excursion at local time `a`: `s ↦ x ((T_{a-} + s) ∧ T_a) + a`. -/
def excursionAt (a : ℝ) (x : Cadlag ℝ) : Cadlag ℝ :=
  Cadlag.ofFun fun s : ℝ≥0 ↦
    x (min ((excursionStart a x).toNNReal + s) (firstPassageBelow a x).toNNReal) + a

/-- 4.2 The point measure `∑ δ_{(a, e_a)}` over the levels `a > 0` with `T_{a-} < T_a < ∞`. -/
def excursionPointMeasure (x : Cadlag ℝ) : Measure (ℝ × Cadlag ℝ) :=
  Measure.sum fun a : {a : ℝ // 0 < a ∧ excursionStart a x < firstPassageBelow a x ∧
      firstPassageBelow a x < ⊤} ↦
    Measure.dirac ((a : ℝ), excursionAt a x)

/-- 4.2 **The excursions**: a.s., at every level `a > 0` with `T_{a-} < T_a < ∞`, the mark lies in
`excursionSet`, has lifetime `T_a - T_{a-}`, and a positive infimum on every `[s, s'] ⊂ (0, ζ)`. -/
theorem IsSpectrallyPositive.ae_excursionAt {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) :
    ∀ᵐ x : Cadlag ℝ ∂Q, ∀ a : ℝ, 0 < a → excursionStart a x < firstPassageBelow a x →
      firstPassageBelow a x < ⊤ →
        excursionAt a x ∈ excursionSet ∧
          lifetime (excursionAt a x) = firstPassageBelow a x - excursionStart a x ∧
          ∀ s s' : ℝ≥0, 0 < s → s ≤ s' → (s' : ℝ≥0∞) < lifetime (excursionAt a x) →
            0 < ⨅ u : Icc s s', excursionAt a x u := by
  sorry

/-- 4.2 `n` is the excursion measure of `X - I`: σ-finite, carried by `excursionSet`, and the
excursions form a Poisson random measure with intensity `Leb|_{(0,∞)} ⊗ n`. -/
structure IsExcursionMeasure (Q n : Measure (Cadlag ℝ)) : Prop where
  sigmaFinite : SigmaFinite n
  measure_compl : n excursionSetᶜ = 0
  isPoissonRandomMeasure : SpatialPointProcessFoundations.IsPoissonRandomMeasure Q
    excursionPointMeasure ((volume.restrict (Ioi (0 : ℝ))).prod n)

/-- 4.2 **Itô's excursion theorem**: if `Φ(0) = 0`, exactly one excursion measure. -/
theorem IsSpectrallyPositive.existsUnique_isExcursionMeasure {Q : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) (h0 : logLaplaceRightInv (Q.map (coord 1)) 0 = 0) :
    ∃! n : Measure (Cadlag ℝ), IsExcursionMeasure Q n := by
  sorry

/-- 4.2 **Positivity under `n`**: `n`-a.e. path has a positive infimum on every
`[s, s'] ⊂ (0, ζ)`. -/
theorem IsExcursionMeasure.ae_inf_pos {Q n : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) (hn : IsExcursionMeasure Q n) :
    ∀ᵐ ω : Cadlag ℝ ∂n, ∀ s s' : ℝ≥0, 0 < s → s ≤ s' → (s' : ℝ≥0∞) < lifetime ω →
      0 < ⨅ u : Icc s s', ω u := by
  sorry

/-- 4.2 The path before `τ`: `x` on `[0, τ)`, frozen at the left limit `x (τ-)` from `τ` on. -/
def stopBefore (τ : ℝ≥0∞) (x : Cadlag ℝ) : Cadlag ℝ :=
  Cadlag.ofFun fun s : ℝ≥0 ↦
    if (s : ℝ≥0∞) < τ then x s else Function.leftLim (fun u : ℝ≥0 ↦ x u) τ.toNNReal

/-- 4.2 **Compensation formula**: a test of the start `T_{a-}`, the path before it and the mark,
summed over the excursions, has mean `∫ da ∫ n(dω)` of the same test at `T_a`. -/
theorem IsExcursionMeasure.lintegral_excursionPointMeasure {Q n : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) (h0 : logLaplaceRightInv (Q.map (coord 1)) 0 = 0)
    (hn : IsExcursionMeasure Q n) {H : ℝ≥0∞ → Cadlag ℝ → Cadlag ℝ → ℝ≥0∞}
    (hH : Measurable fun p : ℝ≥0∞ × Cadlag ℝ × Cadlag ℝ ↦ H p.1 p.2.1 p.2.2) :
    ∫⁻ x : Cadlag ℝ, ∫⁻ p : ℝ × Cadlag ℝ,
        H (excursionStart p.1 x) (stopBefore (excursionStart p.1 x) x) p.2
          ∂(excursionPointMeasure x) ∂Q =
      ∫⁻ x : Cadlag ℝ, ∫⁻ a : ℝ in Ioi 0, ∫⁻ ω : Cadlag ℝ,
        H (firstPassageBelow a x) (stopBefore (firstPassageBelow a x) x) ω ∂n ∂volume ∂Q := by
  sorry

/-- 4.3 **The lifetime under `n`**: if `Φ(0) = 0`, `Φ(q) = d q + ∫ (1 - e^{-q ζ}) dn` with
`d ≥ 0`, `d = 0` iff unbounded variation. -/
theorem IsExcursionMeasure.lintegral_one_sub_exp_lifetime {Q n : Measure (Cadlag ℝ)}
    {T : LevyTriplet} (hQ : IsSpectrallyPositive coord Q)
    (h0 : logLaplaceRightInv (Q.map (coord 1)) 0 = 0)
    (hT : HasLevyTriplet (Q.map (coord 1)) T) (hn : IsExcursionMeasure Q n) :
    ∃ d : ℝ≥0, (d = 0 ↔ HasUnboundedVariation T) ∧
      ∀ q : ℝ, 0 ≤ q → ENNReal.ofReal (logLaplaceRightInv (Q.map (coord 1)) q) =
        ENNReal.ofReal (d * q) +
          ∫⁻ ω : Cadlag ℝ, ENNReal.ofReal (1 - Real.exp (-(q * (lifetime ω).toReal))) ∂n := by
  sorry

/-- 4.3 **Excursions start at `0`** with unbounded variation. -/
theorem IsExcursionMeasure.ae_apply_zero {Q n : Measure (Cadlag ℝ)} {T : LevyTriplet}
    (hQ : IsSpectrallyPositive coord Q) (hT : HasLevyTriplet (Q.map (coord 1)) T)
    (hn : IsExcursionMeasure Q n) (hUV : HasUnboundedVariation T) :
    ∀ᵐ ω : Cadlag ℝ ∂n, ω 0 = 0 := by
  sorry

/-- 4.4 The path `s ↦ y + x s` killed at the first passage of `x` below `-y`. -/
def killedFrom (y : ℝ) (x : Cadlag ℝ) : Cadlag ℝ :=
  Cadlag.ofFun fun s : ℝ≥0 ↦ if (s : ℝ≥0∞) < firstPassageBelow y x then y + x s else 0

/-- 4.4 **The Markov property under `n`**: after `t > 0`, the killed process from `ω t`. -/
theorem IsExcursionMeasure.lintegral_stop_mul_shift {Q n : Measure (Cadlag ℝ)}
    (hQ : IsSpectrallyPositive coord Q) (hn : IsExcursionMeasure Q n) {t : ℝ≥0} (ht : 0 < t)
    {F G : Cadlag ℝ → ℝ≥0∞} (hF : Measurable F) (hG : Measurable G) :
    ∫⁻ ω : Cadlag ℝ in {ω : Cadlag ℝ | (t : ℝ≥0∞) < lifetime ω},
        F (Cadlag.stop t ω) * G (Cadlag.shift t ω) ∂n =
      ∫⁻ ω : Cadlag ℝ in {ω : Cadlag ℝ | (t : ℝ≥0∞) < lifetime ω},
        F (Cadlag.stop t ω) * ∫⁻ x : Cadlag ℝ, G (killedFrom (ω t) x) ∂Q ∂n := by
  sorry

/-! ## Layer 5: the stable case and the normalized excursion -/

/-- 5.1 The scaling `S^{(c)} ω = (c^{1/α} ω (s / c))_s`, for `c > 0`. -/
def scale (α c : ℝ) (ω : Cadlag ℝ) : Cadlag ℝ :=
  Cadlag.ofFun fun s : ℝ≥0 ↦ c ^ (1 / α) * ω (Real.toNNReal ((s : ℝ) / c))

/-- 5.1 **Scaling of `n`**: `S^{(c)}` maps `n` to `c^{1/α} n`. -/
theorem IsExcursionMeasure.map_scale {α : ℝ} (hα : α ∈ Ioc 1 2) {Q n : Measure (Cadlag ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hn : IsExcursionMeasure Q n) {c : ℝ}
    (hc : 0 < c) :
    n.map (scale α c) = ENNReal.ofReal (c ^ (1 / α)) • n := by
  sorry

/-- 5.1 **The lifetime tail**: `n(ζ > t) = t^{-1/α} / Γ(1 - 1/α)`. -/
theorem IsExcursionMeasure.measure_lt_lifetime {α : ℝ} (hα : α ∈ Ioc 1 2)
    {Q n : Measure (Cadlag ℝ)} (hQ : IsStableSpectrallyPositive α coord Q)
    (hn : IsExcursionMeasure Q n) {t : ℝ} (ht : 0 < t) :
    n {ω : Cadlag ℝ | ENNReal.ofReal t < lifetime ω} =
      ENNReal.ofReal (t ^ (-1 / α) / Real.Gamma (1 - 1 / α)) := by
  sorry

/-- 5.2 The lifetime density `a^{-1-1/α} / (α Γ(1 - 1/α))` of the stable excursion measure. -/
def lifetimeDensity (α a : ℝ) : ℝ :=
  a ^ (-1 - 1 / α) / (α * Real.Gamma (1 - 1 / α))

/-- 5.2 `κ` disintegrates `n` along the lifetime (`κ a` a probability measure on `{ζ = a}`),
compatibly with scaling: `S^{(c)} (κ a) = κ (c a)`, `n = ∫ κ a · lifetimeDensity α a da`. -/
structure IsLifetimeDisintegration (α : ℝ) (n : Measure (Cadlag ℝ))
    (κ : ℝ → Measure (Cadlag ℝ)) : Prop where
  eq_zero : ∀ a : ℝ, a ≤ 0 → κ a = 0
  isProbabilityMeasure : ∀ a : ℝ, 0 < a → IsProbabilityMeasure (κ a)
  ae_lifetime : ∀ a : ℝ, 0 < a → ∀ᵐ ω : Cadlag ℝ ∂κ a, lifetime ω = ENNReal.ofReal a
  measurable : ∀ s : Set (Cadlag ℝ), MeasurableSet s → Measurable fun a : ℝ ↦ κ a s
  map_scale : ∀ a c : ℝ, 0 < a → 0 < c → (κ a).map (scale α c) = κ (c * a)
  measure_eq : ∀ s : Set (Cadlag ℝ), MeasurableSet s →
    n s = ∫⁻ a : ℝ in Ioi 0, κ a s * ENNReal.ofReal (lifetimeDensity α a)

/-- 5.2 **The disintegration by lifetime** exists and is unique. -/
theorem IsExcursionMeasure.existsUnique_isLifetimeDisintegration {α : ℝ} (hα : α ∈ Ioc 1 2)
    {Q n : Measure (Cadlag ℝ)} (hQ : IsStableSpectrallyPositive α coord Q)
    (hn : IsExcursionMeasure Q n) :
    ∃! κ : ℝ → Measure (Cadlag ℝ), IsLifetimeDisintegration α n κ := by
  sorry

/-- 5.2 `e` is the law of the normalized excursion: `e = κ 1` for the disintegration `κ`. -/
def IsNormalizedExcursionLaw (α : ℝ) (n e : Measure (Cadlag ℝ)) : Prop :=
  ∃ κ : ℝ → Measure (Cadlag ℝ), IsLifetimeDisintegration α n κ ∧ κ 1 = e

/-- 5.3 Kendall's density `q_t(x) = x p_t(-x) / t`, stable case. -/
def firstPassageDensity (α t x : ℝ) : ℝ :=
  x * stableDensity α t (-x) / t

/-- 5.3 **Prefix density** `q_{1-t}(ω t) / p_1(0)` against `n` on `{ζ > t}`, for `0 < t < 1`. -/
theorem IsNormalizedExcursionLaw.lintegral_stop {α : ℝ} (hα : α ∈ Ioc 1 2)
    {Q n e : Measure (Cadlag ℝ)} (hQ : IsStableSpectrallyPositive α coord Q)
    (hn : IsExcursionMeasure Q n) (he : IsNormalizedExcursionLaw α n e) {t : ℝ≥0}
    (ht0 : 0 < t) (ht1 : t < 1) {F : Cadlag ℝ → ℝ≥0∞} (hF : Measurable F) :
    ∫⁻ ω : Cadlag ℝ, F (Cadlag.stop t ω) ∂e =
      ∫⁻ ω : Cadlag ℝ in {ω : Cadlag ℝ | (t : ℝ≥0∞) < lifetime ω}, F (Cadlag.stop t ω) *
        ENNReal.ofReal
          (firstPassageDensity α (1 - (t : ℝ)) (ω t) / stableDensity α 1 0) ∂n := by
  sorry

/-- 5.4 **Shape**: a.s. `ω 0 = 0`, `ω > 0` on `(0, 1)`, `ω (1-) = 0`, `ω = 0` on `[1, ∞)`. -/
theorem IsNormalizedExcursionLaw.ae_shape {α : ℝ} (hα : α ∈ Ioc 1 2)
    {Q n e : Measure (Cadlag ℝ)} (hQ : IsStableSpectrallyPositive α coord Q)
    (hn : IsExcursionMeasure Q n) (he : IsNormalizedExcursionLaw α n e) :
    ∀ᵐ ω : Cadlag ℝ ∂e, ω 0 = 0 ∧ (∀ s : ℝ≥0, 0 < s → s < 1 → 0 < ω s) ∧
      Function.leftLim (fun s : ℝ≥0 ↦ ω s) 1 = 0 ∧ ∀ s : ℝ≥0, 1 ≤ s → ω s = 0 := by
  sorry

/-! ## Layer 6: the stable bridge and Vervaat's theorem -/

/-- 6.1 A path of `D([0,1];ℝ)` stopped at `t`: `s ↦ f (min s t)`. -/
def stopUnit (t : unitInterval) (f : CadlagUnit ℝ) : CadlagUnit ℝ :=
  CadlagUnit.ofFun fun s : unitInterval ↦ f (min s t)

/-- 6.1 `B` is the law of the stable bridge from `0` to `0`: carried by `{f 1 = 0}`, with density
`p_{1-t}(-X t) / p_1(0)` with respect to the law of `X` on `[0, t]`, `t < 1`. -/
structure IsStableBridgeLaw (α : ℝ) (Q : Measure (Cadlag ℝ)) (B : Measure (CadlagUnit ℝ)) :
    Prop where
  isProbabilityMeasure : IsProbabilityMeasure B
  ae_one : ∀ᵐ f : CadlagUnit ℝ ∂B, f 1 = 0
  lintegral_stopUnit : ∀ t : unitInterval, (t : ℝ) < 1 → ∀ F : CadlagUnit ℝ → ℝ≥0∞,
    Measurable F →
      ∫⁻ f : CadlagUnit ℝ, F (stopUnit t f) ∂B =
        ∫⁻ x : Cadlag ℝ, F (stopUnit t (Cadlag.restrictUnit 1 x)) *
          ENNReal.ofReal
            (stableDensity α (1 - (t : ℝ)) (-x (t : ℝ).toNNReal) / stableDensity α 1 0) ∂Q

/-- 6.1 **The stable bridge exists and is unique.** -/
theorem existsUnique_isStableBridgeLaw {α : ℝ} (hα : α ∈ Ioc 1 2) {Q : Measure (Cadlag ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) :
    ∃! B : Measure (CadlagUnit ℝ), IsStableBridgeLaw α Q B := by
  sorry

/-- 6.2 **The minimum of the bridge**: a.s. the hypotheses of SkorokhodSpace 3.4's
`CadlagUnit.continuousAt_vervaat` (a unique time of the infimum, in `(0, 1)`, a continuity point). -/
theorem IsStableBridgeLaw.ae_existsUnique_min {α : ℝ} (hα : α ∈ Ioc 1 2)
    {Q : Measure (Cadlag ℝ)} {B : Measure (CadlagUnit ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hB : IsStableBridgeLaw α Q B) :
    ∀ᵐ f : CadlagUnit ℝ ∂B, f 0 = 0 ∧ ContinuousAt (f : unitInterval → ℝ) 1 ∧
      (∃! g : unitInterval,
        min (Function.leftLim (f : unitInterval → ℝ) g) (f g) = ⨅ s : unitInterval, f s) ∧
      ∀ g : unitInterval,
        min (Function.leftLim (f : unitInterval → ℝ) g) (f g) = ⨅ s : unitInterval, f s →
          0 < (g : ℝ) ∧ (g : ℝ) < 1 ∧ ContinuousAt (f : unitInterval → ℝ) g := by
  sorry

/-- 6.3 **Vervaat's theorem**: the Vervaat transform of the bridge is the normalized excursion. -/
theorem IsStableBridgeLaw.map_vervaat {α : ℝ} (hα : α ∈ Ioc 1 2)
    {Q n e : Measure (Cadlag ℝ)} {B : Measure (CadlagUnit ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hn : IsExcursionMeasure Q n)
    (he : IsNormalizedExcursionLaw α n e) (hB : IsStableBridgeLaw α Q B) :
    B.map CadlagUnit.vervaat = e.map (Cadlag.restrictUnit 1) := by
  sorry

end TauCetiRoadmap.SpectrallyPositiveLevyProcesses
