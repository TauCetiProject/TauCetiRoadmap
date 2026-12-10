import Mathlib
import TauCetiRoadmap.SpectrallyPositiveLevyProcesses.Suggested
import TauCetiRoadmap.StableSupremumLadder.Suggested

/-!
# The height process of a spectrally positive stable process: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need, which have real bodies. It is read as suggested forms, never as an
exhaustive checklist: the README's route steps and most of its Checks are not restated.

**Conventions** are the README's: `1 < α < 2`; `Q` the stable law of `coord`, `N` its excursion
measure above the infimum; heights in `C(ℝ≥0, ℝ)`, measures on heights in `Measure ℝ`.

**Imports.** The pinned Tau Ceti provides `Cadlag`, `IsLevyProcess` and `IsPoissonRandomMeasure`,
but not the stable process, its excursion theory or the local time at the supremum. These are
stated in the `Suggested.lean` files of SpectrallyPositiveLevyProcesses (on its own path carrier,
with SkorokhodSpace, LevyProcesses and SpatialPointProcessFoundations behind it) and of
StableSupremumLadder (the local time `L` of `S - X`, `IsSupLocalTime`, `IsGoodSequence`,
`reverseAt`), which are imported; nothing of them is redeclared. The theorems here live in this roadmap's namespace, so none is named in the dot
namespaces `IsSupLocalTime` or `IsGoodSequence` of StableSupremumLadder.

Every theorem is a target.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped NNReal ENNReal

namespace TauCetiRoadmap.StableHeightProcess

open TauCetiRoadmap.SkorokhodSpace TauCetiRoadmap.SkorokhodSpace.OptimalTransport
open TauCetiRoadmap.SpectrallyPositiveLevyProcesses
open TauCetiRoadmap.StableSupremumLadder

variable {α : ℝ} {Q N : Measure (Cadlag ℝ)} {L H h : Cadlag ℝ → C(ℝ≥0, ℝ)} {ε : ℕ → ℝ}

/-! ## Layer 1: the height process and the exploration process -/

/-- 1.1 `inf_{[s,t]} x`. -/
def pathInf (x : Cadlag ℝ) (s t : ℝ≥0) : ℝ :=
  ⨅ r : Icc s t, x r.1

/-- 1.1 `ε⁻¹ Leb {s ∈ [0, t] | x s < inf_{[s,t]} x + ε}` (DLG, (1.8)). -/
def heightApprox (ε : ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : ℝ :=
  (volume {s : ℝ | s ∈ Icc 0 (t : ℝ) ∧ x s.toNNReal < pathInf x s.toNNReal t + ε}).toReal / ε

/-- 1.1 The approximation at time `t` reads the path on `[0, t]` only. -/
theorem heightApprox_stop (ε : ℝ) (x : Cadlag ℝ) (t : ℝ≥0) :
    heightApprox ε (Cadlag.stop t x) t = heightApprox ε x t := by
  sorry

/-- 1.1 **Exact scaling**, for every `α`: `A_ε(scale α c x, c t) = c^{1-1/α} A_{ε c^{-1/α}}(x, t)`. -/
theorem heightApprox_scale {c : ℝ} (hc : 0 < c) (ε : ℝ) (x : Cadlag ℝ) (t : ℝ≥0) :
    heightApprox ε (scale α c x) (c.toNNReal * t) =
      c ^ (1 - 1 / α) * heightApprox (ε * c ^ (-1 / α)) x t := by
  sorry

/-- 1.2 The raw height `H°_t = liminf_k heightApprox (ε k) x t ∈ [0, ∞]` (DLG, (1.8)). -/
def rawHeight (ε : ℕ → ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : ℝ≥0∞ :=
  liminf (fun k ↦ ENNReal.ofReal (heightApprox (ε k) x t)) atTop

/-- 1.2 **The height at a fixed time** is the supremum local time of the path reversed there, read
through a prefix functional `G` of `L` at `t` (StableSupremumLadder 3.2). `L (reverseAt t x) t`
would not do: `reverseAt t x` is frozen from `t` on, a `Q`-null set on which `L` is arbitrary. -/
theorem tendstoInMeasure_heightApprox (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L) (t : ℝ≥0)
    {G : Cadlag ℝ → ℝ} (hG : Measurable G) (hLG : ∀ᵐ x ∂Q, L x t = G (Cadlag.stop t x)) :
    TendstoInMeasure Q (fun (ε : ℝ) (x : Cadlag ℝ) ↦ heightApprox ε x t) (𝓝[>] 0)
        (fun x ↦ G (reverseAt t x)) ∧
      ∀ ε : ℕ → ℝ, IsGoodSequence Q L ε →
        ∀ᵐ x ∂Q, rawHeight ε x t = ENNReal.ofReal (G (reverseAt t x)) := by
  sorry

/-- 1.3 The ancestral times of `t`: the `s ∈ (0, t]` with `x(s-) < inf_{[s,t]} x`. -/
def ancestorSet (x : Cadlag ℝ) (t : ℝ≥0) : Set ℝ≥0 :=
  {s | 0 < s ∧ s ≤ t ∧ Function.leftLim (fun u : ℝ≥0 ↦ x u) s < pathInf x s t}

/-- 1.3 `∑ (inf_{[s,t]} x - x(s-)) δ_{g s}` over ancestral times (DLG, (1.9) as (3.1), `β = 0`). -/
def exploration (g : ℝ≥0 → ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : Measure ℝ :=
  Measure.sum fun s : ancestorSet x t ↦
    ENNReal.ofReal (pathInf x s t - Function.leftLim (fun u : ℝ≥0 ↦ x u) s) •
      Measure.dirac (g s)

/-- 1.3 DLG's exploration process `ρ_t`: the exploration measure at the raw heights. -/
def explorationProcess (ε : ℕ → ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : Measure ℝ :=
  exploration (fun s ↦ (rawHeight ε x s).toReal) x t

/-- 1.3 The top `H(μ) = inf {h ≥ 0 | μ (h, ∞) = 0}` of a measure on `[0, ∞)`; `H(0) = 0`. -/
def topHeight (μ : Measure ℝ) : ℝ :=
  sInf {h : ℝ | 0 ≤ h ∧ μ (Ioi h) = 0}

/-- 1.3 **The exploration process** (DLG, Lemmas 1.2.1–1.2.2): mass, support, top `H°_t`. -/
theorem ae_explorationProcess (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L)
    (hε : IsGoodSequence Q L ε) :
    (∀ᵐ x ∂Q, ∀ t : ℝ≥0,
      explorationProcess ε x t univ = ENNReal.ofReal (x t - runningInf x t) ∧
      (∀ s ∈ ancestorSet x t, rawHeight ε x s < ⊤) ∧
      (0 < t → explorationProcess ε x t (Iic 0) = 0 ∧ ∀ a b : ℝ, 0 ≤ a → a < b →
        b ≤ topHeight (explorationProcess ε x t) → 0 < explorationProcess ε x t (Ioo a b))) ∧
    ∀ t : ℝ≥0, ∀ᵐ x ∂Q,
      ENNReal.ofReal (topHeight (explorationProcess ε x t)) = rawHeight ε x t := by
  sorry

/-- 1.4 The erasure `k_a μ`: `k_a μ [0, r] = μ [0, r] ∧ (μ ℝ - a)` (DLG, p. 28). The branch
`a ≤ 0` returns `μ`: at `a = 0` the quantile set is empty for a measure of unbounded support, and
`sInf ∅ = 0` would give an atom at `0`. -/
def killTop (a : ℝ) (μ : Measure ℝ) : Measure ℝ :=
  let m := (μ univ).toReal - a
  let r := sInf {r : ℝ | m ≤ (μ (Iic r)).toReal}
  if a ≤ 0 then μ else if m ≤ 0 then 0 else
    μ.restrict (Iio r) + ENNReal.ofReal (m - (μ (Iio r)).toReal) • Measure.dirac r

/-- 1.4 The concatenation `[μ, ν] = μ + ν(· - H(μ))` (DLG, p. 28). -/
def concatMeasure (μ ν : Measure ℝ) : Measure ℝ :=
  μ + ν.map (· + topHeight μ)

/-- 1.4 **Strong Markov property** (DLG, (1.13)): `ρ_{τ+t} = [k_{-I'_t} ρ_τ, ρ'_t]`. -/
theorem explorationProcess_strongMarkov (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L)
    (hε : IsGoodSequence Q L ε) (F : Filtration ℝ≥0 (inferInstance : MeasurableSpace (Cadlag ℝ)))
    (hF : StronglyAdapted F coord)
    (hind : ∀ s t : ℝ≥0, s ≤ t →
      Indep (MeasurableSpace.comap (fun x : Cadlag ℝ ↦ x t - x s) (borel ℝ)) (F s) Q)
    (τ : Cadlag ℝ → WithTop ℝ≥0) (hτ : IsStoppingTime F τ) (hfin : ∀ᵐ x ∂Q, τ x ≠ ⊤) :
    ∀ᵐ x ∂Q, ∀ t : ℝ≥0, 0 < t →
      explorationProcess ε x ((τ x).untopA + t) =
        concatMeasure (killTop (-runningInf (restart (τ x).untopA x) t)
            (explorationProcess ε x (τ x).untopA))
          (explorationProcess ε (restart (τ x).untopA x) t) := by
  sorry

/-- 1.4 **The same identity under `N`**, at a fixed time `s > 0` of the excursion. -/
theorem ae_explorationProcess_restart (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hL : IsSupLocalTime Q L) (hε : IsGoodSequence Q L ε) {s : ℝ≥0} (hs : 0 < s) :
    ∀ᵐ ω ∂N, (s : ℝ≥0∞) < lifetime ω → ∀ t : ℝ≥0, 0 < t →
      explorationProcess ε ω (s + t) =
        concatMeasure (killTop (-runningInf (restart s ω) t) (explorationProcess ε ω s))
          (explorationProcess ε (restart s ω) t) := by
  sorry

/-- 1.4 **`ρ` is càdlàg in variation, with the jumps of `X`** (DLG, Proposition 1.2.3 and (1.12)):
a.s., uniformly over Borel sets, `ρ_s → ρ_t` as `s ↓ t` and `ρ_s → ρ_t - ΔX_t δ_{H°_t}` as `s ↑ t`. -/
theorem ae_explorationProcess_cadlag (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hL : IsSupLocalTime Q L)
    (hε : IsGoodSequence Q L ε) :
    ∀ᵐ x ∂Q, ∀ t : ℝ≥0,
      Tendsto (fun s : ℝ≥0 ↦ ⨆ (B : Set ℝ) (_ : MeasurableSet B),
          |(explorationProcess ε x s B).toReal - (explorationProcess ε x t B).toReal|)
        (𝓝[>] t) (𝓝 0) ∧
      Tendsto (fun s : ℝ≥0 ↦ ⨆ (B : Set ℝ) (_ : MeasurableSet B),
          |(explorationProcess ε x s B).toReal - (explorationProcess ε x t B).toReal +
            (x t - Function.leftLim (fun u : ℝ≥0 ↦ x u) t) *
              B.indicator (fun _ ↦ (1 : ℝ)) (rawHeight ε x t).toReal|)
        (𝓝[<] t) (𝓝 0) := by
  sorry

/-- 1.5 `(u^α - v^α)/(u - v)`, `α u^{α-1}` on the diagonal (DLG05, p. 17). -/
def ancestralExponent (α u v : ℝ) : ℝ :=
  if u = v then α * u ^ (α - 1) else (u ^ α - v ^ α) / (u - v)

/-- 1.5 `M` is the law `M_a` of `(1_{[0,a]} dU¹, 1_{[0,a]} dU²)`, `(U¹, U²)` the subordinator of
exponent `ancestralExponent α` (DLG, p. 75): carried by finite pairs, with this Laplace functional. -/
def IsAncestralPairLaw (α a : ℝ) (M : Measure (Measure ℝ × Measure ℝ)) : Prop :=
  (∀ᵐ p ∂M, p.1 univ < ⊤ ∧ p.2 univ < ⊤) ∧
  ∀ f g : ℝ → ℝ, Measurable f → Measurable g → (∀ r, 0 ≤ f r) → (∀ r, 0 ≤ g r) →
    BddAbove (range f) → BddAbove (range g) →
    ∫⁻ p, ENNReal.ofReal (Real.exp (-(∫ r, f r ∂p.1 + ∫ r, g r ∂p.2))) ∂M =
      ENNReal.ofReal (Real.exp (-∫ r in (0 : ℝ)..a, ancestralExponent α (f r) (g r)))

/-- 1.5 **The ancestral pair laws exist.** -/
theorem exists_isAncestralPairLaw (hα : α ∈ Ioo 1 2) {a : ℝ} (ha : 0 ≤ a) :
    ∃ M : Measure (Measure ℝ × Measure ℝ), IsAncestralPairLaw α a M := by
  sorry

/-- 1.5 **The occupation law of `ρ` under `N`** (DLG, Proposition 1.2.5). -/
theorem lintegral_explorationProcess (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hL : IsSupLocalTime Q L) (hε : IsGoodSequence Q L ε)
    {M : ℝ → Measure (Measure ℝ × Measure ℝ)} (hM : ∀ a, 0 ≤ a → IsAncestralPairLaw α a (M a))
    {Φ : Measure ℝ → ℝ≥0∞} (hΦ : Measurable Φ) :
    ∫⁻ ω, ∫⁻ t in Ioo 0 (lifetime ω).toReal, Φ (explorationProcess ε ω t.toNNReal) ∂volume ∂N =
      ∫⁻ a in Ioi (0 : ℝ), ∫⁻ p, Φ p.1 ∂(M a) ∂volume := by
  sorry

/-- 1.6 `H` is a height process under `Q` (DLG, Definition 1.2.1 and (1.8)). -/
def IsHeightProcess (Q : Measure (Cadlag ℝ)) (H : Cadlag ℝ → C(ℝ≥0, ℝ)) : Prop :=
  ∀ t : ℝ≥0, TendstoInMeasure Q (fun (ε : ℝ) (x : Cadlag ℝ) ↦ heightApprox ε x t) (𝓝[>] 0)
    fun x ↦ H x t

/-- 1.6 **The height process has a continuous version** (DLG, Theorem 1.4.3). -/
theorem exists_isHeightProcess (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q) :
    ∃ H : Cadlag ℝ → C(ℝ≥0, ℝ), Measurable H ∧ IsHeightProcess Q H := by
  sorry

/-- 1.6 **Uniqueness**, for any measure. -/
theorem IsHeightProcess.ae_eq {H' : Cadlag ℝ → C(ℝ≥0, ℝ)} (hH : IsHeightProcess Q H)
    (hH' : IsHeightProcess Q H') : ∀ᵐ x ∂Q, H x = H' x := by
  sorry

/-- 1.6 **`H` is the top of the exploration at every time**, which is carried by `[0, H_t]`, and
`ρ` may use the heights `H`. -/
theorem IsHeightProcess.ae_exploration (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hH : IsHeightProcess Q H)
    (hL : IsSupLocalTime Q L) (hε : IsGoodSequence Q L ε) :
    ∀ᵐ x ∂Q, ∀ t : ℝ≥0, exploration (H x) x t = explorationProcess ε x t ∧
      exploration (H x) x t (Ioi (H x t)) = 0 ∧ topHeight (exploration (H x) x t) = H x t := by
  sorry

/-- 1.7 **Prefix measurability**: `H_t` is a.s. a Borel function of the path stopped at `t`. -/
theorem IsHeightProcess.exists_measurable_stop (hH : IsHeightProcess Q H) (t : ℝ≥0) :
    ∃ G : Cadlag ℝ → ℝ, Measurable G ∧ ∀ᵐ x ∂Q, H x t = G (Cadlag.stop t x) := by
  sorry

/-- 1.7 The height scaling `g ↦ (s ↦ c^{1-1/α} g(s/c))` that goes with `scale α c`. -/
def heightScale (α c : ℝ) (g : C(ℝ≥0, ℝ)) : C(ℝ≥0, ℝ) :=
  ⟨fun s ↦ c ^ (1 - 1 / α) * g (Real.toNNReal ((s : ℝ) / c)),
    continuous_const.mul (g.continuous.comp
      (continuous_real_toNNReal.comp (NNReal.continuous_coe.div_const c)))⟩

/-- 1.7 **Scaling**: the height of the rescaled path is the rescaled height. -/
theorem IsHeightProcess.ae_scale (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q)
    (hH : IsHeightProcess Q H) {c : ℝ} (hc : 0 < c) :
    ∀ᵐ x ∂Q, H (scale α c x) = heightScale α c (H x) := by
  sorry

/-- 1.8 **Hölder regularity** (DLG, Theorem 1.4.4): every `γ < 1 - 1/α` locally, no `γ > 1 - 1/α`. -/
theorem IsHeightProcess.ae_holder (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q)
    (hH : IsHeightProcess Q H) :
    ∀ᵐ x ∂Q, (∀ γ : ℝ≥0, (γ : ℝ) < 1 - 1 / α → ∀ T : ℝ≥0,
        ∃ C : ℝ≥0, HolderOnWith C γ (H x) (Iic T)) ∧
      ∀ γ : ℝ≥0, 1 - 1 / α < (γ : ℝ) → ∀ C : ℝ≥0, ¬ HolderOnWith C γ (H x) (Iic 1) := by
  sorry

/-- 1.9 **The zero set**: almost surely, for every `t`, `H_t = 0` iff `X_t = I_t`. -/
theorem IsHeightProcess.ae_eq_zero_iff (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hH : IsHeightProcess Q H) :
    ∀ᵐ x ∂Q, ∀ t : ℝ≥0, H x t = 0 ↔ x t = runningInf x t := by
  sorry

/-! ## Layer 2: the height of the excursion -/

/-- 2.1 `h` is the excursion height: the limit in `N`-measure on `{t < ζ}`, `0` from `ζ` on. -/
def IsExcursionHeight (N : Measure (Cadlag ℝ)) (h : Cadlag ℝ → C(ℝ≥0, ℝ)) : Prop :=
  (∀ t : ℝ≥0, TendstoInMeasure (N.restrict {ω | (t : ℝ≥0∞) < lifetime ω})
      (fun (ε : ℝ) (ω : Cadlag ℝ) ↦ heightApprox ε ω t) (𝓝[>] 0) fun ω ↦ h ω t) ∧
    ∀ (ω : Cadlag ℝ) (t : ℝ≥0), lifetime ω ≤ t → h ω t = 0

/-- 2.1 **The excursion height exists** under the excursion measure. -/
theorem exists_isExcursionHeight (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q)
    (hN : IsExcursionMeasure Q N) :
    ∃ h : Cadlag ℝ → C(ℝ≥0, ℝ), Measurable h ∧ IsExcursionHeight N h := by
  sorry

/-- 2.1 **Uniqueness**, for any measure. -/
theorem IsExcursionHeight.ae_eq {h' : Cadlag ℝ → C(ℝ≥0, ℝ)} (hh : IsExcursionHeight N h)
    (hh' : IsExcursionHeight N h') : ∀ᵐ ω ∂N, h ω = h' ω := by
  sorry

/-- 2.2 **The excursions of `H` are the heights of the excursions of `X - I`.** -/
theorem IsHeightProcess.ae_eq_excursionHeight (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hH : IsHeightProcess Q H) (hh : IsExcursionHeight N h) :
    ∀ᵐ x ∂Q, ∀ a : ℝ, 0 < a → excursionStart a x < firstPassageBelow a x →
      firstPassageBelow a x < ⊤ → ∀ s : ℝ≥0, excursionStart a x + s ≤ firstPassageBelow a x →
        H x ((excursionStart a x).toNNReal + s) = h (excursionAt a x) s := by
  sorry

/-- 2.2 **Under `N` the height is the top of the exploration** of the excursion. -/
theorem IsExcursionHeight.ae_exploration (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hh : IsExcursionHeight N h) (hL : IsSupLocalTime Q L) (hε : IsGoodSequence Q L ε) :
    ∀ᵐ ω ∂N, ∀ t : ℝ≥0, exploration (h ω) ω t = explorationProcess ε ω t ∧
      topHeight (exploration (h ω) ω t) = h ω t := by
  sorry

/-- 2.3 **Scaling under `N`**. -/
theorem IsExcursionHeight.ae_heightScale (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hh : IsExcursionHeight N h) {c : ℝ} (hc : 0 < c) :
    ∀ᵐ ω ∂N, h (scale α c ω) = heightScale α c (h ω) := by
  sorry

/-- 2.3 **The height at lifetime one exists**, for the normalized excursion law `e = N^{(1)}`. -/
theorem exists_isExcursionHeight_normalized (hα : α ∈ Ioo 1 2) {e : Measure (Cadlag ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (he : IsNormalizedExcursionLaw α N e) :
    ∃ hexc : Cadlag ℝ → C(ℝ≥0, ℝ), Measurable hexc ∧ IsExcursionHeight e hexc := by
  sorry

/-- 2.3 The height at lifetime `a`: `h_a = heightScale α a ∘ hexc ∘ scale α a⁻¹`. -/
def excursionHeightAt (α : ℝ) (hexc : Cadlag ℝ → C(ℝ≥0, ℝ)) (a : ℝ) (ω : Cadlag ℝ) :
    C(ℝ≥0, ℝ) :=
  heightScale α a (hexc (scale α a⁻¹ ω))

/-- 2.3 **Every lifetime**: for every `a > 0`, `h_a` is an excursion height for `N^{(a)}`. -/
theorem isExcursionHeight_excursionHeightAt (hα : α ∈ Ioo 1 2) {Nlife : ℝ → Measure (Cadlag ℝ)}
    (hNlife : IsLifetimeDisintegration α N Nlife) {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)}
    (hhexc : IsExcursionHeight (Nlife 1) hexc) {a : ℝ} (ha : 0 < a) :
    IsExcursionHeight (Nlife a) (excursionHeightAt α hexc a) := by
  sorry

/-- 2.3 **Agreement at almost every lifetime**; no prescribed lifetime is reached. -/
theorem IsExcursionHeight.ae_ae_eq_excursionHeightAt (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    {Nlife : ℝ → Measure (Cadlag ℝ)} (hNlife : IsLifetimeDisintegration α N Nlife)
    {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)} (hh : IsExcursionHeight N h)
    (hhexc : IsExcursionHeight (Nlife 1) hexc) :
    ∀ᵐ a ∂(volume.restrict (Ioi (0 : ℝ))), ∀ᵐ ω ∂Nlife a, h ω = excursionHeightAt α hexc a ω := by
  sorry

/-- 2.3 **The joint law disintegrates along the lifetime.** -/
theorem IsExcursionHeight.lintegral_eq (hα : α ∈ Ioo 1 2) {e : Measure (Cadlag ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (he : IsNormalizedExcursionLaw α N e) {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)}
    (hh : IsExcursionHeight N h) (hhexc : IsExcursionHeight e hexc)
    {F : Cadlag ℝ × C(ℝ≥0, ℝ) → ℝ≥0∞} (hF : Measurable F) :
    ∫⁻ ω, F (ω, h ω) ∂N =
      ∫⁻ a in Ioi (0 : ℝ), (∫⁻ ω, F (scale α a ω, heightScale α a (hexc ω)) ∂e) *
        ENNReal.ofReal (lifetimeDensity α a) := by
  sorry

/-- 2.4 **Shape and regularity under `N`**: `0` at `0`, positive on `(0, ζ)`, Hölder. -/
theorem IsExcursionHeight.ae_shape_of_excursionMeasure (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hh : IsExcursionHeight N h) :
    ∀ᵐ ω ∂N, h ω 0 = 0 ∧ (∀ t : ℝ≥0, 0 < t → (t : ℝ≥0∞) < lifetime ω → 0 < h ω t) ∧
      ∀ γ : ℝ≥0, (γ : ℝ) < 1 - 1 / α → ∃ C : ℝ≥0, HolderWith C γ (h ω) := by
  sorry

/-- 2.4 **Shape and regularity of `H^exc`** under `e`. -/
theorem IsExcursionHeight.ae_shape (hα : α ∈ Ioo 1 2) {e : Measure (Cadlag ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (he : IsNormalizedExcursionLaw α N e) {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)}
    (hhexc : IsExcursionHeight e hexc) :
    ∀ᵐ ω ∂e, hexc ω 0 = 0 ∧ (∀ t : ℝ≥0, 0 < t → t < 1 → 0 < hexc ω t) ∧
      (∀ t : ℝ≥0, 1 ≤ t → hexc ω t = 0) ∧
      ∀ γ : ℝ≥0, (γ : ℝ) < 1 - 1 / α → ∃ C : ℝ≥0, HolderWith C γ (hexc ω) := by
  sorry

/-! ## Layer 3: local times at a level and the Ray–Knight theorem -/

/-- 3.1 The inverse `inf {s | t < ∫_0^s 1{g r ∈ A} dr}` of the time `g` spends in `A` (DLG, p. 32). -/
def occupationInverse (A : Set ℝ) (g : C(ℝ≥0, ℝ)) (t : ℝ≥0) : ℝ≥0∞ :=
  ⨅ (s : ℝ≥0) (_ : (t : ℝ≥0∞) < volume {r : ℝ | r ∈ Icc 0 (s : ℝ) ∧ g r.toNNReal ∈ A}),
    (s : ℝ≥0∞)

/-- 3.1 The part of `μ` above `a`, shifted down by `a`: `⟨levelCut a μ, f⟩ = ∫_{(a,∞)} f(r - a) dμ`. -/
def levelCut (a : ℝ) (μ : Measure ℝ) : Measure ℝ :=
  (μ.restrict (Ioi a)).map (· - a)

/-- 3.1 **The exploration above a level** (DLG, Proposition 1.3.1): `ρ^a_t = levelCut a ρ_{τ^a_t}`
has the law of `ρ` and is independent of the process time-changed below `a`. -/
theorem IsHeightProcess.levelCut_exploration (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hH : IsHeightProcess Q H) {a : ℝ} (ha : 0 < a) :
    IdentDistrib (fun (x : Cadlag ℝ) (t : ℝ≥0) ↦
        levelCut a (exploration (H x) x (occupationInverse (Ioi a) (H x) t).toNNReal))
      (fun (x : Cadlag ℝ) (t : ℝ≥0) ↦ exploration (H x) x t) Q Q ∧
    IndepFun (fun (x : Cadlag ℝ) (t : ℝ≥0) ↦
        levelCut a (exploration (H x) x (occupationInverse (Ioi a) (H x) t).toNNReal))
      (fun (x : Cadlag ℝ) (t : ℝ≥0) ↦ (x (occupationInverse (Iic a) (H x) t).toNNReal,
        exploration (H x) x (occupationInverse (Iic a) (H x) t).toNNReal)) Q := by
  sorry

/-- 3.2 `ε⁻¹ Leb {r ∈ [0, s] | a < g r ≤ a + ε}` (DLG, Proposition 1.3.3). -/
def levelApprox (ε a : ℝ) (g : C(ℝ≥0, ℝ)) (s : ℝ≥0) : ℝ :=
  (volume {r : ℝ | r ∈ Icc 0 (s : ℝ) ∧ a < g r.toNNReal ∧ g r.toNNReal ≤ a + ε}).toReal / ε

/-- 3.2 The uniform error on `[0, t]` of the window `(b, b + ε]` against the local time `ℓ x a`:
`sup_{s ≤ t} |levelApprox ε b (H x) s - ℓ x a [0, s]|`. -/
def levelError (ε b a : ℝ) (H : Cadlag ℝ → C(ℝ≥0, ℝ)) (ℓ : Cadlag ℝ → ℝ → Measure ℝ≥0)
    (t : ℝ≥0) (x : Cadlag ℝ) : ℝ≥0∞ :=
  ⨆ s : Iic t, ENNReal.ofReal |levelApprox ε b (H x) (s : ℝ≥0) - (ℓ x a (Iic (s : ℝ≥0))).toReal|

/-- 3.2 `ℓ x a` is the local time of `H x` at level `a`, a measure on time: for every level
`a ≥ 0`, it is finite on every `[0, s]` `μ`-a.e., and on every `[0, t]` the approximation from
above (`a ≥ 0`) and from below (`a > 0`, the window `(a - ε, a]`) converges to `s ↦ ℓ x a [0, s]`
uniformly, in `L¹(μ)`, with a.e.-measurable errors (DLG, (1.28)–(1.29)). The measurability makes
the `∫⁻` genuine integrals, not lower integrals, so `ℓ · a` is determined a.e. (`ae_eq`). -/
structure IsLevelLocalTime (μ : Measure (Cadlag ℝ)) (H : Cadlag ℝ → C(ℝ≥0, ℝ))
    (ℓ : Cadlag ℝ → ℝ → Measure ℝ≥0) : Prop where
  ae_ne_top : ∀ a : ℝ, 0 ≤ a → ∀ᵐ x ∂μ, ∀ s : ℝ≥0, ℓ x a (Iic s) ≠ ⊤
  aemeasurable_above : ∀ a : ℝ, 0 ≤ a → ∀ (t : ℝ≥0) (ε : ℝ), 0 < ε →
    AEMeasurable (levelError ε a a H ℓ t) μ
  tendsto_above : ∀ a : ℝ, 0 ≤ a → ∀ t : ℝ≥0,
    Tendsto (fun ε : ℝ ↦ ∫⁻ x, levelError ε a a H ℓ t x ∂μ) (𝓝[>] 0) (𝓝 0)
  aemeasurable_below : ∀ a : ℝ, 0 < a → ∀ (t : ℝ≥0) (ε : ℝ), 0 < ε →
    AEMeasurable (levelError ε (a - ε) a H ℓ t) μ
  tendsto_below : ∀ a : ℝ, 0 < a → ∀ t : ℝ≥0,
    Tendsto (fun ε : ℝ ↦ ∫⁻ x, levelError ε (a - ε) a H ℓ t x ∂μ) (𝓝[>] 0) (𝓝 0)

/-- 3.2 **The predicate fixes the local time at each level**, for any measure: two level local
times agree a.e. at each fixed level `a ≥ 0`. -/
theorem IsLevelLocalTime.ae_eq {μ : Measure (Cadlag ℝ)} {ℓ ℓ' : Cadlag ℝ → ℝ → Measure ℝ≥0}
    (hℓ : IsLevelLocalTime μ H ℓ) (hℓ' : IsLevelLocalTime μ H ℓ') {a : ℝ} (ha : 0 ≤ a) :
    ∀ᵐ x ∂μ, ℓ x a = ℓ' x a := by
  sorry

/-- 3.2 **Local times of `H` under `Q`** (DLG, Proposition 1.3.3, (1.25), Lemma 1.3.2). -/
theorem IsHeightProcess.exists_isLevelLocalTime (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hH : IsHeightProcess Q H) :
    ∃ ℓ : Cadlag ℝ → ℝ → Measure ℝ≥0, IsLevelLocalTime Q H ℓ ∧
      (∀ A : Set ℝ≥0, MeasurableSet A → Measurable fun p : Cadlag ℝ × ℝ ↦ ℓ p.1 p.2 A) ∧
      ∀ᵐ x ∂Q, (∀ a : ℝ, NullSingletonClass (ℓ x a) ∧ (∀ s : ℝ≥0, ℓ x a (Iic s) ≠ ⊤) ∧
          ℓ x a {r | H x r ≠ a} = 0) ∧
        (∀ s : ℝ≥0, ℓ x 0 (Iic s) = ENNReal.ofReal (-runningInf x s)) ∧
        ∀ (s : ℝ≥0) (f : ℝ → ℝ≥0∞), Measurable f →
          ∫⁻ r in Icc 0 (s : ℝ), f (H x r.toNNReal) = ∫⁻ a, f a * ℓ x a (Iic s) := by
  sorry

/-- 3.3 **Local times of the excursion height under `N`** (DLG, (1.29); DLG05, (12)). -/
theorem IsExcursionHeight.exists_isLevelLocalTime (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hh : IsExcursionHeight N h) :
    ∃ Λ : Cadlag ℝ → ℝ → Measure ℝ≥0,
      (∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ) ∧
      (∀ A : Set ℝ≥0, MeasurableSet A → Measurable fun p : Cadlag ℝ × ℝ ↦ Λ p.1 p.2 A) ∧
      ∀ᵐ ω ∂N, (∀ a : ℝ, NullSingletonClass (Λ ω a) ∧ Λ ω a univ ≠ ⊤ ∧
          Λ ω a {r | h ω r ≠ a} = 0) ∧
        ∀ f : ℝ → ℝ≥0∞, Measurable f →
          ∫⁻ r in Ioo 0 (lifetime ω).toReal, f (h ω r.toNNReal) = ∫⁻ a, f a * Λ ω a univ := by
  sorry

/-- 3.3 **The exploration at a mark of `Λ^a`** (DLG, Corollary 1.3.4): under `N(dω) Λ^a_ω(ds)`,
`ρ_s` has the law of `J_a = 1_{[0,a]} dU`, the first marginal of `M_a`. -/
theorem IsLevelLocalTime.lintegral_exploration (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hh : IsExcursionHeight N h) {Λ : Cadlag ℝ → ℝ → Measure ℝ≥0}
    (hΛ : ∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ)
    {M : ℝ → Measure (Measure ℝ × Measure ℝ)} (hM : ∀ a, 0 ≤ a → IsAncestralPairLaw α a (M a))
    {a : ℝ} (ha : 0 < a) {Φ : Measure ℝ → ℝ≥0∞} (hΦ : Measurable Φ) :
    ∫⁻ ω, ∫⁻ s, Φ (exploration (h ω) ω s) ∂(Λ ω a) ∂N = ∫⁻ p, Φ p.1 ∂(M a) := by
  sorry

/-- 3.4 The height from the measure `μ`, killed when `μ` is used up:
`H(k_{-I_t} μ) + H_t` for `t ≤ T_{μ(ℝ)}`, `0` after (DLG05, p. 16). -/
def killedHeight (H : Cadlag ℝ → C(ℝ≥0, ℝ)) (μ : Measure ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : ℝ :=
  if (t : ℝ≥0∞) ≤ firstPassageBelow (μ univ).toReal x then
    topHeight (killTop (-runningInf x t) μ) + H x t else 0

/-- 3.4 **The local time at level `a` of the height started from `μ`** (DLG, (1.31)), `μ` finite
and carried by `[0, a)`: the sum, over the excursions `ω_j` of `X - I` at levels `b_j < μ(ℝ)`, of
`Λ^{a - H(k_{b_j} μ)}_ζ(ω_j)`. -/
theorem IsLevelLocalTime.tendstoInMeasure_killedHeight (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hH : IsHeightProcess Q H) (hh : IsExcursionHeight N h) {Λ : Cadlag ℝ → ℝ → Measure ℝ≥0}
    (hΛ : ∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ)
    (hΛm : ∀ A : Set ℝ≥0, MeasurableSet A → Measurable fun p : Cadlag ℝ × ℝ ↦ Λ p.1 p.2 A)
    {a : ℝ} (ha : 0 < a) {μ : Measure ℝ} [IsFiniteMeasure μ] (hμ : μ (Ico 0 a)ᶜ = 0) :
    TendstoInMeasure Q (fun (ε : ℝ) (x : Cadlag ℝ) ↦ (volume {r : ℝ | 0 ≤ r ∧
        a < killedHeight H μ x r.toNNReal ∧ killedHeight H μ x r.toNNReal ≤ a + ε}).toReal / ε)
      (𝓝[>] 0) (fun x ↦ (∫⁻ p in (Iio (μ univ).toReal ×ˢ (univ : Set (Cadlag ℝ))),
        Λ p.2 (a - topHeight (killTop p.1 μ)) univ ∂(excursionPointMeasure x)).toReal) := by
  sorry

/-- 3.5 **The Markov property at the marks of `Λ^a`** under `N` (DLG, p. 40): against `Λ^a(ds)`,
the height after `s` given the path up to `s` is `killedHeight H ρ_s` under `Q`, and the local time
left after `s` is the limit of 3.4 for `μ = ρ_s`. -/
theorem IsLevelLocalTime.lintegral_stop_mul_future (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hH : IsHeightProcess Q H) (hh : IsExcursionHeight N h) {Λ : Cadlag ℝ → ℝ → Measure ℝ≥0}
    (hΛ : ∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ)
    (hΛm : ∀ A : Set ℝ≥0, MeasurableSet A → Measurable fun p : Cadlag ℝ × ℝ ↦ Λ p.1 p.2 A)
    {a : ℝ} (ha : 0 < a) :
    (∀ (F : Cadlag ℝ → ℝ≥0∞) (G : (ℝ≥0 → ℝ) → ℝ≥0∞), Measurable F → Measurable G →
      ∫⁻ ω, ∫⁻ s, F (Cadlag.stop s ω) * G (fun r ↦ h ω (s + r)) ∂(Λ ω a) ∂N =
        ∫⁻ ω, ∫⁻ s, F (Cadlag.stop s ω) *
          ∫⁻ x, G (killedHeight H (exploration (h ω) ω s) x) ∂Q ∂(Λ ω a) ∂N) ∧
    ∀ φ : ℝ≥0∞ → ℝ≥0∞, Measurable φ →
      ∫⁻ ω, ∫⁻ s, φ (Λ ω a (Ioi s)) ∂(Λ ω a) ∂N =
        ∫⁻ ω, ∫⁻ s, ∫⁻ x, φ (∫⁻ p in Iio ((exploration (h ω) ω s) univ).toReal ×ˢ
            (univ : Set (Cadlag ℝ)),
          Λ p.2 (a - topHeight (killTop p.1 (exploration (h ω) ω s))) univ
            ∂(excursionPointMeasure x)) ∂Q ∂(Λ ω a) ∂N := by
  sorry

/-- 3.6 `u_b(λ) = (λ^{1-α} + (α - 1) b)^{-1/(α-1)}`, for `λ > 0` the solution of
`u_b + ∫_0^b u_c^α dc = λ` (DLG, (1.32)). -/
def csbpExponent (α b lam : ℝ) : ℝ :=
  (lam ^ (1 - α) + (α - 1) * b) ^ (-1 / (α - 1))

/-- 3.6 **Stable Ray–Knight theorem** (DLG, Theorem 1.4.1): `Z_a = L^a_{T_r}` starts at `r` with
the branching transitions `E[e^{-λ Z_b} | Z_c, 0 ≤ c ≤ a] = e^{-u_{b-a}(λ) Z_a}`, which identify the
finite-dimensional laws of the stable continuous-state branching process. -/
theorem IsLevelLocalTime.rayKnight (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q)
    (hH : IsHeightProcess Q H) {ℓ : Cadlag ℝ → ℝ → Measure ℝ≥0} (hℓ : IsLevelLocalTime Q H ℓ)
    {r : ℝ} (hr : 0 < r) :
    (∀ᵐ x ∂Q, ℓ x 0 {s | (s : ℝ≥0∞) ≤ firstPassageBelow r x} = ENNReal.ofReal r) ∧
    ∀ a b lam : ℝ, 0 ≤ a → a < b → 0 < lam → ∀ G : (Icc 0 a → ℝ) → ℝ≥0∞, Measurable G →
      ∫⁻ x, G (fun c ↦ (ℓ x c {s | (s : ℝ≥0∞) ≤ firstPassageBelow r x}).toReal) *
          ENNReal.ofReal (Real.exp
            (-(lam * (ℓ x b {s | (s : ℝ≥0∞) ≤ firstPassageBelow r x}).toReal))) ∂Q =
        ∫⁻ x, G (fun c ↦ (ℓ x c {s | (s : ℝ≥0∞) ≤ firstPassageBelow r x}).toReal) *
          ENNReal.ofReal (Real.exp (-(csbpExponent α (b - a) lam *
            (ℓ x a {s | (s : ℝ≥0∞) ≤ firstPassageBelow r x}).toReal))) ∂Q := by
  sorry

/-- 3.6 **The Ray–Knight excursion law under `N`**: entrance law `N(1 - e^{-λ Λ^a_ζ}) = u_a(λ)` and
the same transitions (DLG, proof of Theorem 1.4.1; DLG05, (13)). -/
theorem IsLevelLocalTime.rayKnight_excursion (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hh : IsExcursionHeight N h) {Λ : Cadlag ℝ → ℝ → Measure ℝ≥0}
    (hΛ : ∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ) :
    (∀ a lam : ℝ, 0 < a → 0 < lam →
      ∫⁻ ω, ENNReal.ofReal (1 - Real.exp (-(lam * (Λ ω a univ).toReal))) ∂N =
        ENNReal.ofReal (csbpExponent α a lam)) ∧
    ∀ a b lam : ℝ, 0 < a → a < b → 0 < lam → ∀ G : (Ioc 0 a → ℝ) → ℝ≥0∞, Measurable G →
      ∫⁻ ω, G (fun c ↦ (Λ ω c univ).toReal) *
          ENNReal.ofReal (Real.exp (-(lam * (Λ ω b univ).toReal))) ∂N =
        ∫⁻ ω, G (fun c ↦ (Λ ω c univ).toReal) *
          ENNReal.ofReal (Real.exp (-(csbpExponent α (b - a) lam * (Λ ω a univ).toReal))) ∂N := by
  sorry

/-! ## Layer 4: the ancestral line on paths -/

/-- 4.1 The dual exploration `∑ (x s - inf_{[s,t]} x) δ_{g s}` over ancestral times (DLG, (3.2)). -/
def dualExploration (g : ℝ≥0 → ℝ) (x : Cadlag ℝ) (t : ℝ≥0) : Measure ℝ :=
  Measure.sum fun s : ancestorSet x t ↦ ENNReal.ofReal (x s - pathInf x s t) • Measure.dirac (g s)

/-- 4.1 **The joint law of the two ancestral measures** (DLG, Proposition 3.1.3; DLG05, (18)). -/
theorem IsExcursionHeight.lintegral_exploration_pair (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hh : IsExcursionHeight N h) {M : ℝ → Measure (Measure ℝ × Measure ℝ)}
    (hM : ∀ a, 0 ≤ a → IsAncestralPairLaw α a (M a)) {Φ : Measure ℝ × Measure ℝ → ℝ≥0∞}
    (hΦ : Measurable Φ) :
    ∫⁻ ω, ∫⁻ t in Ioo 0 (lifetime ω).toReal,
        Φ (exploration (h ω) ω t.toNNReal, dualExploration (h ω) ω t.toNNReal) ∂volume ∂N =
      ∫⁻ a in Ioi (0 : ℝ), ∫⁻ p, Φ p ∂(M a) ∂volume := by
  sorry

/-- 4.2 **Time reversal under `N`** (DLG, Corollary 3.1.6): it swaps `ρ, η` and past, future. -/
theorem IsExcursionHeight.lintegral_reverse (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hh : IsExcursionHeight N h)
    {Φ : Measure ℝ × Measure ℝ × (ℝ≥0 → ℝ) × (ℝ≥0 → ℝ) → ℝ≥0∞} (hΦ : Measurable Φ) :
    ∫⁻ ω, ∫⁻ t in Ioo 0 (lifetime ω).toReal, Φ (exploration (h ω) ω t.toNNReal,
        dualExploration (h ω) ω t.toNNReal, fun r ↦ h ω (t.toNNReal - r),
        fun r ↦ h ω (t.toNNReal + r)) ∂volume ∂N =
      ∫⁻ ω, ∫⁻ t in Ioo 0 (lifetime ω).toReal, Φ (dualExploration (h ω) ω t.toNNReal,
        exploration (h ω) ω t.toNNReal, fun r ↦ h ω (t.toNNReal + r),
        fun r ↦ h ω (t.toNNReal - r)) ∂volume ∂N := by
  sorry

/-- 4.3 **The killed-height law after a fixed time under `N`** (DLG05, (17)). -/
theorem IsExcursionHeight.lintegral_stop_mul_future (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hH : IsHeightProcess Q H) (hh : IsExcursionHeight N h) {s : ℝ≥0} (hs : 0 < s)
    {F : Cadlag ℝ → ℝ≥0∞} {G : (ℝ≥0 → ℝ) → ℝ≥0∞} (hF : Measurable F) (hG : Measurable G) :
    ∫⁻ ω in {ω : Cadlag ℝ | (s : ℝ≥0∞) < lifetime ω},
        F (Cadlag.stop s ω) * G (fun r ↦ h ω (s + r)) ∂N =
      ∫⁻ ω in {ω : Cadlag ℝ | (s : ℝ≥0∞) < lifetime ω}, F (Cadlag.stop s ω) *
        ∫⁻ x, G (killedHeight H (exploration (h ω) ω s) x) ∂Q ∂N := by
  sorry

/-- 4.4 **The two height paths at a uniform time** (DLG05, Lemma 3.4). -/
theorem IsExcursionHeight.lintegral_height_pair (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hH : IsHeightProcess Q H) (hh : IsExcursionHeight N h)
    {M : ℝ → Measure (Measure ℝ × Measure ℝ)} (hM : ∀ a, 0 ≤ a → IsAncestralPairLaw α a (M a))
    {F : (ℝ≥0 → ℝ) × (ℝ≥0 → ℝ) → ℝ≥0∞} (hF : Measurable F) :
    ∫⁻ ω, ∫⁻ t in Ioo 0 (lifetime ω).toReal,
        F (fun r ↦ h ω (t.toNNReal - r), fun r ↦ h ω (t.toNNReal + r)) ∂volume ∂N =
      ∫⁻ a in Ioi (0 : ℝ), ∫⁻ p, ∫⁻ x, ∫⁻ y,
        F (killedHeight H p.1 x, killedHeight H p.2 y) ∂Q ∂Q ∂(M a) ∂volume := by
  sorry

/-- 4.5 **The two height paths at a mark of the level local time** (DLG05, Corollary 3.5), as a
mixture over `M_a`; the mixing pair is not identified with `(ρ_s, η_s)` at the mark. -/
theorem IsExcursionHeight.lintegral_levelLocalTime_height_pair (hα : α ∈ Ioo 1 2)
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (hH : IsHeightProcess Q H) (hh : IsExcursionHeight N h) {Λ : Cadlag ℝ → ℝ → Measure ℝ≥0}
    (hΛ : ∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ)
    {M : ℝ → Measure (Measure ℝ × Measure ℝ)} (hM : ∀ a, 0 ≤ a → IsAncestralPairLaw α a (M a))
    {a : ℝ} (ha : 0 < a) {F : (ℝ≥0 → ℝ) × (ℝ≥0 → ℝ) → ℝ≥0∞} (hF : Measurable F) :
    ∫⁻ ω, ∫⁻ s, F (fun r ↦ h ω (s - r), fun r ↦ h ω (s + r)) ∂(Λ ω a) ∂N =
      ∫⁻ p, ∫⁻ x, ∫⁻ y, F (killedHeight H p.1 x, killedHeight H p.2 y) ∂Q ∂Q ∂(M a) := by
  sorry

end TauCetiRoadmap.StableHeightProcess
