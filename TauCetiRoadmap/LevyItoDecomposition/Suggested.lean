import Mathlib
import TauCeti.MeasureTheory.Measure.NNReal
import TauCeti.Probability.InfinitelyDivisible.Exponent
import TauCeti.Probability.LevyProcesses.Basic
import TauCeti.Probability.PointProcess.Poisson.Basic
import TauCeti.Probability.Process.SkorokhodSpace.Basic

/-!
# The Lévy–Itô decomposition: target signatures

`README.md` is the roadmap; this file is not, and it is not an exhaustive checklist. It states the
headline theorems and the numbered targets of the README against the pinned Mathlib and Tau Ceti
APIs, each with `sorry`, together with the simple definitions they need, which have real bodies.

The pinned library supplies the Lévy process (`TauCeti.IsLevyProcess`, paths almost surely
càdlàg), the triplet `TauCeti.LevyTriplet` with truncation `x 1{|x| ≤ 1}` and
`TauCeti.HasLevyTriplet`, the càdlàg path `TauCeti.Cadlag` with `TauCeti.Cadlag.ofFun`, the
Poisson random measure `TauCeti.Probability.IsPoissonRandomMeasure`, Lebesgue measure
`TauCeti.nnvolume` on `ℝ≥0`, and Mathlib's `IsBrownianReal`. Every headline of the README is
statable at the pins and is stated here.

`jumpPointMeasure` is a verbatim copy of the definition of StableSupremumLadder §1.2, which owns
it; here `Cadlag` is the pinned `TauCeti.Cadlag`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Complex
open TauCeti TauCeti.Probability
open scoped NNReal ENNReal Topology

namespace TauCetiRoadmap.LevyItoDecomposition

/-! ## Layer 1: the jumps of a path -/

/-- 1.1 The jumps of a path, `∑ δ_{(s, x s - x(s-))}` over the times `s` where `x` jumps: a
verbatim copy of `jumpPointMeasure` of StableSupremumLadder §1.2, which owns it. -/
def jumpPointMeasure (x : Cadlag ℝ) : Measure (ℝ≥0 × ℝ) :=
  Measure.sum fun s : {s : ℝ≥0 // Function.leftLim (fun u : ℝ≥0 ↦ x u) s ≠ x s} ↦
    Measure.dirac ((s : ℝ≥0), x s - Function.leftLim (fun u : ℝ≥0 ↦ x u) s)

/-- 1.1 The jump measure of a process at `ω`: the jumps of the path `t ↦ X t ω`. A path that is
not càdlàg is read as the constant path at its initial value, which has no jumps. -/
def levyJumpMeasure {Ω : Type*} (X : ℝ≥0 → Ω → ℝ) (ω : Ω) : Measure (ℝ≥0 × ℝ) :=
  jumpPointMeasure (Cadlag.ofFun fun t ↦ X t ω)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : ℝ≥0 → Ω → ℝ} {T : LevyTriplet}

/-- 1.1 **The jump measure is measurable** in `ω` when every coordinate is measurable and every
path is càdlàg. -/
theorem measurable_levyJumpMeasure (hm : ∀ t, Measurable (X t))
    (hc : ∀ ω, IsCadlag fun t ↦ X t ω) : Measurable (levyJumpMeasure X) := by
  sorry

/-- 1.2 **Covariation along uniform grids.** For càdlàg `f` and `g` with `f` of bounded
variation on `[s, t]`, the products `Δf(u) Δg(u)` over `u ∈ (s, t]` are absolutely summable, and
the sums `∑_k Δ_k f Δ_k g` over the uniform grid of `n + 1` cells of `[s, t]` converge to their
sum. -/
theorem tendsto_sum_mul_grid {f g : ℝ≥0 → ℝ} (hf : IsCadlag f) (hg : IsCadlag g) {s t : ℝ≥0}
    (hfv : BoundedVariationOn f (Icc s t)) :
    Summable (fun u : Ioc s t ↦ |(f u - Function.leftLim f u) * (g u - Function.leftLim g u)|) ∧
    Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range (n + 1),
        (f (s + ((k + 1 : ℝ≥0) / (n + 1)) * (t - s)) - f (s + ((k : ℝ≥0) / (n + 1)) * (t - s))) *
          (g (s + ((k + 1 : ℝ≥0) / (n + 1)) * (t - s)) -
            g (s + ((k : ℝ≥0) / (n + 1)) * (t - s))))
      atTop (𝓝 (∑' u : Ioc s t, (f u - Function.leftLim f u) * (g u - Function.leftLim g u))) := by
  sorry

/-! ## Layer 2: Poisson counts and independent jumps -/

/-- 2.1 **Unit jumps give a Poisson process.** A natural-valued process with independent and
stationary increments whose paths are almost surely nondecreasing, right-continuous and jump by
at most one has Poisson increments of some rate `r`, rate zero included. -/
theorem exists_hasLaw_sub_poissonMeasure_of_jump_le_one {Y : ℝ≥0 → Ω → ℕ}
    (hind : HasIndepIncrements Y P)
    (hstat : ∀ s t, IdentDistrib (fun ω ↦ Y (s + t) ω - Y s ω) (Y t) P P)
    (hpath : ∀ᵐ ω ∂P, Monotone (fun t ↦ Y t ω) ∧ IsRightContinuous (fun t ↦ (Y t ω : ℝ)) ∧
      ∀ t, (Y t ω : ℝ) ≤ Function.leftLim (fun s ↦ (Y s ω : ℝ)) t + 1) :
    ∃ r : ℝ≥0, ∀ s t, s ≤ t →
      HasLaw (fun ω ↦ Y t ω - Y s ω) (poissonMeasure (r * (t - s))) P := by
  sorry

/-- 2.2 **Jumps in a set bounded away from `0` split off independently.** For a Lévy process
with càdlàg paths and a Borel set `U` at positive distance from `0`, the process
`X_t - ∑_{s ≤ t, ΔX_s ∈ U} ΔX_s` is a Lévy process independent of the jumps in `U`. -/
theorem indepFun_restrict_levyJumpMeasure (hX : IsLevyProcess X P)
    (hc : ∀ ω, IsCadlag fun t ↦ X t ω) {U : Set ℝ} (hU : MeasurableSet U)
    (hU0 : ∃ ε > 0, ∀ r ∈ U, ε ≤ |r|) :
    IsLevyProcess (fun t ω ↦ X t ω - ∫ p in Ioc 0 t ×ˢ U, p.2 ∂levyJumpMeasure X ω) P ∧
      IndepFun (fun ω ↦ (levyJumpMeasure X ω).restrict (univ ×ˢ U))
        (fun ω t ↦ X t ω - ∫ p in Ioc 0 t ×ˢ U, p.2 ∂levyJumpMeasure X ω) P := by
  sorry

/-! ## Layer 3: the Poisson random measure of jumps and the compensated sum -/

/-- 3.1 **The jumps of a Lévy process form a Poisson random measure** on `ℝ≥0 × ℝ` with
intensity `Leb ⊗ ν`, `ν` the Lévy measure of any triplet of the law of `X 1`. -/
theorem isPoissonRandomMeasure_levyJumpMeasure (hX : IsLevyProcess X P)
    (hc : ∀ ω, IsCadlag fun t ↦ X t ω) (hT : HasLevyTriplet (P.map (X 1)) T) :
    IsPoissonRandomMeasure P (levyJumpMeasure X) (nnvolume.prod T.levyMeasure) := by
  sorry

/-- 3.2 The compensated sum of the points of `N` in `(0, t]` with mark in the shell
`(n + 1)⁻¹ < |r| ≤ 1`: `∑ r - t ∫_{shell} r dν`. -/
def compensatedShellSum (N : Ω → Measure (ℝ≥0 × ℝ)) (ν : Measure ℝ) (n : ℕ) (t : ℝ≥0)
    (ω : Ω) : ℝ :=
  (∫ p in Ioc 0 t ×ˢ {r : ℝ | ((n : ℝ) + 1)⁻¹ < |r| ∧ |r| ≤ 1}, p.2 ∂N ω) -
    t * ∫ r in {r : ℝ | ((n : ℝ) + 1)⁻¹ < |r| ∧ |r| ≤ 1}, r ∂ν

/-- 3.2 The compensated sum of the small marks, `∫_{(0,t] × {|r| ≤ 1}} r (N - Leb ⊗ ν)(ds, dr)`:
the limit of `compensatedShellSum` as `n → ∞` at the outcomes where it converges, and `0` at the
others. -/
def compensatedSmallJumps (N : Ω → Measure (ℝ≥0 × ℝ)) (ν : Measure ℝ) (t : ℝ≥0) (ω : Ω) : ℝ :=
  {ω' | ∃ c, Tendsto (fun n : ℕ ↦ compensatedShellSum N ν n t ω') atTop (𝓝 c)}.indicator
    (fun ω' ↦ limUnder atTop fun n : ℕ ↦ compensatedShellSum N ν n t ω') ω

variable {N : Ω → Measure (ℝ≥0 × ℝ)} {ν : Measure ℝ}

/-- 3.2 **The compensated small-jump sum converges uniformly** on every `[0, T₀]`, almost
surely, for a Poisson random measure of intensity `Leb ⊗ ν` with `∫_{|r| ≤ 1} r² dν < ∞`; the
limit has càdlàg paths. -/
theorem ae_tendstoUniformlyOn_compensatedShellSum [SFinite ν]
    (hN : IsPoissonRandomMeasure P N (nnvolume.prod ν))
    (hν : ∫⁻ r in {r : ℝ | |r| ≤ 1}, ENNReal.ofReal (r ^ 2) ∂ν < ∞) :
    ∀ᵐ ω ∂P, (∀ T₀ : ℝ≥0, TendstoUniformlyOn (fun n t ↦ compensatedShellSum N ν n t ω)
        (fun t ↦ compensatedSmallJumps N ν t ω) atTop (Iic T₀)) ∧
      IsCadlag fun t ↦ compensatedSmallJumps N ν t ω := by
  sorry

/-- 3.3 **The compensated small-jump sum is a square-integrable Lévy process**, with
`E e^{iuM_t} = exp(t ∫_{|r| ≤ 1} (e^{iur} - 1 - iur) dν)` and `E M_t² = t ∫_{|r| ≤ 1} r² dν`. -/
theorem isLevyProcess_compensatedSmallJumps [SFinite ν]
    (hN : IsPoissonRandomMeasure P N (nnvolume.prod ν))
    (hν : ∫⁻ r in {r : ℝ | |r| ≤ 1}, ENNReal.ofReal (r ^ 2) ∂ν < ∞) :
    IsLevyProcess (compensatedSmallJumps N ν) P ∧
      (∀ (t : ℝ≥0) (u : ℝ), charFun (P.map (compensatedSmallJumps N ν t)) u =
        cexp (((t : ℝ) : ℂ) *
          ∫ r in {r : ℝ | |r| ≤ 1}, (cexp ((u * r : ℝ) * I) - 1 - (u * r : ℝ) * I) ∂ν)) ∧
      ∀ t : ℝ≥0, MemLp (compensatedSmallJumps N ν t) 2 P ∧
        ∫ ω, compensatedSmallJumps N ν t ω ^ 2 ∂P = t * ∫ r in {r : ℝ | |r| ≤ 1}, r ^ 2 ∂ν := by
  sorry

/-! ## Layer 4: the decomposition -/

/-- 4.1 The sum of the marks `|r| > 1` of the points of `N` in `(0, t]`. -/
def largeJumpSum (N : Ω → Measure (ℝ≥0 × ℝ)) (t : ℝ≥0) (ω : Ω) : ℝ :=
  ∫ p in Ioc 0 t ×ˢ {r : ℝ | 1 < |r|}, p.2 ∂N ω

/-- 4.1 The part of `X` left after removing the compensated small jumps and the large jumps:
`X_t - M_t - L_t`, with `M` and `L` built from the jump measure of `X` and the measure `ν`. -/
def levyGaussianPart (X : ℝ≥0 → Ω → ℝ) (ν : Measure ℝ) (t : ℝ≥0) (ω : Ω) : ℝ :=
  X t ω - compensatedSmallJumps (levyJumpMeasure X) ν t ω - largeJumpSum (levyJumpMeasure X) t ω

/-- 4.1 **The Lévy–Itô decomposition.** For a Lévy process with càdlàg paths and a triplet
`(b, σ², ν)` of the law of `X 1`, the part `G = X - M - L` is a Lévy process with almost surely
continuous paths and `G_t ∼ N(bt, σ²t)`, independent of the jump measure of `X`; for `σ² > 0`,
`(G_t - bt)/σ` is a standard Brownian motion. -/
theorem levyIto (hX : IsLevyProcess X P) (hc : ∀ ω, IsCadlag fun t ↦ X t ω)
    (hT : HasLevyTriplet (P.map (X 1)) T) :
    IsLevyProcess (levyGaussianPart X T.levyMeasure) P ∧
      (∀ᵐ ω ∂P, Continuous fun t ↦ levyGaussianPart X T.levyMeasure t ω) ∧
      (∀ t : ℝ≥0, HasLaw (levyGaussianPart X T.levyMeasure t)
        (gaussianReal (T.drift * t) (T.gaussVar * t)) P) ∧
      IndepFun (fun ω t ↦ levyGaussianPart X T.levyMeasure t ω) (levyJumpMeasure X) P ∧
      (0 < T.gaussVar → IsBrownianReal
        (fun t ω ↦ (levyGaussianPart X T.levyMeasure t ω - T.drift * t) / √(T.gaussVar : ℝ))
        P) := by
  sorry

/-- 4.2 **A Lévy process from a triplet.** For a triplet `(b, σ², ν)`, a Poisson random measure
`N` of intensity `Leb ⊗ ν` and an independent Brownian motion `B` with measurable coordinates,
`bt + σB_t + M_t + L_t` is a Lévy process whose law at time `1` has triplet `(b, σ², ν)`. -/
theorem isLevyProcess_drift_add_brownian_add_jumps {B : ℝ≥0 → Ω → ℝ}
    (hN : IsPoissonRandomMeasure P N (nnvolume.prod T.levyMeasure)) (hB : IsBrownianReal B P)
    (hBm : ∀ t, Measurable (B t)) (hBN : IndepFun (fun ω t ↦ B t ω) N P) :
    IsLevyProcess (fun t ω ↦ T.drift * t + √(T.gaussVar : ℝ) * B t ω +
        compensatedSmallJumps N T.levyMeasure t ω + largeJumpSum N t ω) P ∧
      HasLevyTriplet (P.map fun ω ↦ T.drift + √(T.gaussVar : ℝ) * B 1 ω +
        compensatedSmallJumps N T.levyMeasure 1 ω + largeJumpSum N 1 ω) T := by
  sorry

/-! ## Layer 5: paths of finite variation -/

/-- 5.1 **Drift plus jumps.** If `σ² = 0` and `∫ min(1, |x|) dν < ∞`, then almost surely, for
every `t`, the jump sizes up to time `t` are absolutely summable and
`X_t = (b - ∫_{|x| ≤ 1} x dν) t + ∑_{s ≤ t} ΔX_s`. -/
theorem ae_eq_drift_add_jumps (hX : IsLevyProcess X P) (hc : ∀ ω, IsCadlag fun t ↦ X t ω)
    (hT : HasLevyTriplet (P.map (X 1)) T) (hσ : T.gaussVar = 0)
    (hν : ∫⁻ x, ENNReal.ofReal (min 1 |x|) ∂T.levyMeasure < ∞) :
    ∀ᵐ ω ∂P, ∀ t : ℝ≥0,
      Integrable (fun p : ℝ≥0 × ℝ ↦ p.2) ((levyJumpMeasure X ω).restrict (Ioc 0 t ×ˢ univ)) ∧
      X t ω = (T.drift - ∫ x in {x : ℝ | |x| ≤ 1}, x ∂T.levyMeasure) * t +
        ∫ p in Ioc 0 t ×ˢ univ, p.2 ∂levyJumpMeasure X ω := by
  sorry

/-- 5.2 **Finite variation.** Almost surely every path has bounded variation on every `[0, t]`
iff `σ² = 0` and `∫ min(1, |x|) dν < ∞`. -/
theorem ae_boundedVariationOn_iff (hX : IsLevyProcess X P) (hc : ∀ ω, IsCadlag fun t ↦ X t ω)
    (hT : HasLevyTriplet (P.map (X 1)) T) :
    (∀ᵐ ω ∂P, ∀ t : ℝ≥0, BoundedVariationOn (fun s ↦ X s ω) (Icc 0 t)) ↔
      T.gaussVar = 0 ∧ ∫⁻ x, ENNReal.ofReal (min 1 |x|) ∂T.levyMeasure < ∞ := by
  sorry

/-- 5.3 **Compound Poisson processes.** Almost surely every path has finitely many jumps on
every `[0, t]` and is the sum of its jumps iff `σ² = 0`, `ν` is finite and
`b = ∫_{|x| ≤ 1} x dν`. -/
theorem ae_eq_jumps_iff (hX : IsLevyProcess X P) (hc : ∀ ω, IsCadlag fun t ↦ X t ω)
    (hT : HasLevyTriplet (P.map (X 1)) T) :
    (∀ᵐ ω ∂P, ∀ t : ℝ≥0, levyJumpMeasure X ω (Iic t ×ˢ univ) < ∞ ∧
        X t ω = ∫ p in Ioc 0 t ×ˢ univ, p.2 ∂levyJumpMeasure X ω) ↔
      T.gaussVar = 0 ∧ T.levyMeasure univ < ∞ ∧
        T.drift = ∫ x in {x : ℝ | |x| ≤ 1}, x ∂T.levyMeasure := by
  sorry

end TauCetiRoadmap.LevyItoDecomposition
