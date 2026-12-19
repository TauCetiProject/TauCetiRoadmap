import Mathlib

/-!
# Bloch, Landau and Schottky through Ahlfors' lemma: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
results against the pinned Mathlib, with the two definitions they need, every theorem with
`sorry` and every definition with a real body.

Conformal densities are real functions `σ : ℂ → ℝ`, read as the metric `σ(z) |dz|`. The
Laplacian is Mathlib's `Δ = ∂²/∂x² + ∂²/∂y²` on `ℂ` with its real inner product structure.
The curvature of a positive `C²` density is `-(Δ log σ) / σ²`, so "curvature at most `-1` at
`z`" is written `σ z ^ 2 ≤ Δ (fun w ↦ Real.log (σ w)) z`. The unit disc is `ball (0 : ℂ) 1`.
-/

open Complex Metric Set Filter
open scoped Topology Laplacian

noncomputable section

namespace TauCetiRoadmap.BlochLandauAndSchottky

/-! ## Conventions -/

/-- Conventions. The Poincaré density `2 / (1 - |z|²)` of the unit disc, of curvature `-1`. -/
def poincareDensity (z : ℂ) : ℝ :=
  2 / (1 - ‖z‖ ^ 2)

/-- Conventions. Ahlfors' ultrahyperbolic densities on `S`: `σ` is continuous and nonnegative
on `S`, and at every point `z₀ ∈ S` with `σ z₀ > 0` it has a supporting density: a function
`τ`, `C²` at `z₀`, positive and at most `σ` near `z₀`, equal to `σ` at `z₀`, whose curvature at
`z₀` is at most `-1`. -/
def IsUltrahyperbolicOn (σ : ℂ → ℝ) (S : Set ℂ) : Prop :=
  ContinuousOn σ S ∧ (∀ z ∈ S, 0 ≤ σ z) ∧
    ∀ z₀ ∈ S, 0 < σ z₀ → ∃ τ : ℂ → ℝ, ContDiffAt ℝ 2 τ z₀ ∧
      (∀ᶠ z in 𝓝 z₀, 0 < τ z ∧ τ z ≤ σ z) ∧ τ z₀ = σ z₀ ∧
      τ z₀ ^ 2 ≤ Δ (fun z ↦ Real.log (τ z)) z₀

/-! ## Layer 1: Ahlfors' lemma -/

/-- 1.1. **The Laplacian of a composite with a holomorphic map.** If `f` is analytic at `z` and
`u` is `C²` at `f z`, then `Δ (u ∘ f) z = |f'(z)|² Δ u (f z)`. -/
theorem laplacian_comp_of_analyticAt {f : ℂ → ℂ} {u : ℂ → ℝ} {z : ℂ} (hf : AnalyticAt ℂ f z)
    (hu : ContDiffAt ℝ 2 u (f z)) :
    Δ (u ∘ f) z = ‖deriv f z‖ ^ 2 * Δ u (f z) := by
  sorry

/-- 1.2. **Ahlfors' lemma.** An ultrahyperbolic density on the unit disc is at most the
Poincaré density. -/
theorem ahlfors_lemma {σ : ℂ → ℝ} (hσ : IsUltrahyperbolicOn σ (ball 0 1)) :
    ∀ z ∈ ball (0 : ℂ) 1, σ z ≤ poincareDensity z := by
  sorry

/-- 1.3. **The Ahlfors–Schwarz lemma.** A holomorphic map of the unit disc into a set carrying
an ultrahyperbolic density contracts the Poincaré density to it:
`σ (f z) * |f' z| ≤ 2 / (1 - |z|²)`. -/
theorem ahlfors_schwarz {Ω : Set ℂ} {σ : ℂ → ℝ} (hσ : IsUltrahyperbolicOn σ Ω) {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hmaps : MapsTo f (ball 0 1) Ω) :
    ∀ z ∈ ball (0 : ℂ) 1, σ (f z) * ‖deriv f z‖ ≤ poincareDensity z := by
  sorry

/-! ## Layer 2: the theorems of Bloch and Landau -/

/-- 2.1. **Bloch's theorem with Ahlfors' constant.** If `f` is holomorphic on the unit disc with
`|f'(0)| = 1`, then for every `R < √3 / 4` some open subset of the disc is mapped injectively
onto a disc of radius `R`. -/
theorem bloch_theorem {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (ball 0 1))
    (hf' : ‖deriv f 0‖ = 1) {R : ℝ} (hR : R < Real.sqrt 3 / 4) :
    ∃ S : Set ℂ, ∃ c : ℂ, IsOpen S ∧ S ⊆ ball 0 1 ∧ InjOn f S ∧ f '' S = ball c R := by
  sorry

/-- 2.2. **Landau's theorem with Ahlfors' constant.** If `f` is holomorphic on the unit disc with
`|f'(0)| = 1`, then for every `R < 1 / 2` the image of the disc contains a disc of radius `R`. -/
theorem landau_theorem {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (ball 0 1))
    (hf' : ‖deriv f 0‖ = 1) {R : ℝ} (hR : R < 1 / 2) :
    ∃ c : ℂ, ball c R ⊆ f '' ball 0 1 := by
  sorry

/-! ## Layer 3: Schottky and Montel -/

/-- 3.1. **Schottky's theorem.** For `r < 1` and every `C` there is a bound `M` such that every
holomorphic function on the unit disc omitting `0` and `1` with `|f(0)| ≤ C` satisfies
`|f(z)| ≤ M` on `|z| ≤ r`. -/
theorem schottky {r C : ℝ} (hr : r < 1) :
    ∃ M : ℝ, ∀ f : ℂ → ℂ, DifferentiableOn ℂ f (ball 0 1) →
      (∀ z ∈ ball (0 : ℂ) 1, f z ≠ 0 ∧ f z ≠ 1) → ‖f 0‖ ≤ C →
      ∀ z : ℂ, ‖z‖ ≤ r → ‖f z‖ ≤ M := by
  sorry

/-- 3.2. **Montel's theorem for families omitting two values.** A sequence of holomorphic
functions on a connected open set, all omitting `0` and `1`, has a subsequence that converges
locally uniformly or tends to infinity uniformly on every compact subset. -/
theorem montel_omitting_two_values {U : Set ℂ} (hU : IsOpen U) (hconn : IsPreconnected U)
    {f : ℕ → ℂ → ℂ} (hf : ∀ n, DifferentiableOn ℂ (f n) U)
    (homit : ∀ n, ∀ z ∈ U, f n z ≠ 0 ∧ f n z ≠ 1) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ((∃ g : ℂ → ℂ, TendstoLocallyUniformlyOn (fun n ↦ f (φ n)) g atTop U) ∨
        ∀ K ⊆ U, IsCompact K → ∀ M : ℝ, ∀ᶠ n in atTop, ∀ z ∈ K, M ≤ ‖f (φ n) z‖) := by
  sorry

end TauCetiRoadmap.BlochLandauAndSchottky
