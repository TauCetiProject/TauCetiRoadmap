import Mathlib
import TauCeti.Analysis.SpecialFunctions.Hermite.Function.Schwartz.Basic

/-!
# Hermite expansions of tempered distributions: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems against
the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions they need;
every definition has a real body. Suggested forms, not an exhaustive checklist.

The Hermite functions are Tau Ceti's `TauCeti.hermiteFunction`,
`hₙ(x) = Heₙ(x√2) e^{-x²/2} / √(n! √π)`; `complexHermiteSchwartzMap n` is `hₙ` as an element of
the complex Schwartz space `𝓢(ℝ, ℂ)`. The Hermite coefficient of `f` is `cₙ(f) = ∫ hₙ f`, with
no complex conjugation (`hₙ` is real). The number operator is
`N f = ((x² - 1) f - f'') / 2`, so that `N hₙ = n hₙ`, and the `k`-th oscillator seminorm is
`‖(N + 1)ᵏ f‖₂`. Tempered distributions are Mathlib's `𝓢'(ℝ, ℂ)`, with the topology of pointwise
convergence.
-/

noncomputable section

open MeasureTheory Filter
open scoped SchwartzMap

namespace TauCetiRoadmap.HermiteExpansionsOfTemperedDistributions

/-! ## Layer 1: the number operator and the oscillator seminorms -/

/-- 1 (Conventions). The `n`-th Hermite function `hₙ` as a complex Schwartz function: Tau Ceti's
real `TauCeti.hermiteSchwartzMap n` followed by the inclusion `ℝ → ℂ`. -/
def complexHermiteSchwartzMap (n : ℕ) : 𝓢(ℝ, ℂ) :=
  SchwartzMap.postcompCLM Complex.ofRealCLM (TauCeti.hermiteSchwartzMap n)

/-- 1 (Conventions). The `n`-th Hermite coefficient `cₙ(f) = ∫ hₙ(x) f(x) dx` of a complex
Schwartz function. -/
def hermiteCoeff (f : 𝓢(ℝ, ℂ)) (n : ℕ) : ℂ :=
  ∫ x : ℝ, (TauCeti.hermiteFunction n x : ℂ) * f x

/-- 1 (Conventions). The number operator `N f = ((x² - 1) f - f'') / 2` on `𝓢(ℝ, ℂ)`. The
multiplier `x ↦ x² - 1` has temperate growth, so `SchwartzMap.smulLeftCLM` multiplies by it. -/
def numberOperator : 𝓢(ℝ, ℂ) →L[ℂ] 𝓢(ℝ, ℂ) :=
  (1 / 2 : ℂ) • (SchwartzMap.smulLeftCLM ℂ (fun x : ℝ => (x : ℂ) ^ 2 - 1) -
    (SchwartzMap.derivCLM ℂ ℂ).comp (SchwartzMap.derivCLM ℂ ℂ))

/-- 1 (Conventions). The `k`-th oscillator seminorm `‖f‖₍ₖ₎ = ‖(N + 1)ᵏ f‖₂` on `𝓢(ℝ, ℂ)`. -/
def oscillatorSeminorm (k : ℕ) : Seminorm ℂ 𝓢(ℝ, ℂ) :=
  (normSeminorm ℂ (Lp ℂ 2 (volume : Measure ℝ))).comp
    ((SchwartzMap.toLpCLM ℂ ℂ 2 (volume : Measure ℝ)).comp ((numberOperator + 1) ^ k)).toLinearMap

/-- 1.1. The number operator acts on Hermite coefficients as multiplication by `n`:
`cₙ(N f) = n cₙ(f)`. -/
theorem hermiteCoeff_numberOperator (f : 𝓢(ℝ, ℂ)) (n : ℕ) :
    hermiteCoeff (numberOperator f) n = n * hermiteCoeff f n := by
  sorry

/-- 1.2. The oscillator seminorms in Hermite coefficients:
`‖(N + 1)ᵏ f‖₂² = Σₙ (n + 1)^{2k} |cₙ(f)|²`. -/
theorem hasSum_sq_oscillatorSeminorm (f : 𝓢(ℝ, ℂ)) (k : ℕ) :
    HasSum (fun n : ℕ => ((n : ℝ) + 1) ^ (2 * k) * ‖hermiteCoeff f n‖ ^ 2)
      (oscillatorSeminorm k f ^ 2) := by
  sorry

/-- 1.3. Each oscillator seminorm is dominated by the Schwartz seminorms `p_{a,b}` with
`a ≤ 2k + 2` and `b ≤ 2k`. -/
theorem oscillatorSeminorm_le (k : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ f : 𝓢(ℝ, ℂ),
      oscillatorSeminorm k f ≤
        C * (Finset.Iic (2 * k + 2, 2 * k)).sup (schwartzSeminormFamily ℂ ℝ ℂ) f := by
  sorry

/-! ## Layer 2: completeness and the N-representation -/

/-- 2.1. The Schwartz space of a real normed space with values in a real Banach space is
complete. -/
theorem completeSpace_schwartzMap {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] :
    CompleteSpace 𝓢(E, F) := by
  sorry

/-- 2.2. The oscillator seminorms generate the topology of `𝓢(ℝ, ℂ)`. -/
theorem withSeminorms_oscillatorSeminorm :
    WithSeminorms (fun k : ℕ => oscillatorSeminorm k) := by
  sorry

/-- 2.3. **The N-representation.** A complex sequence is the Hermite coefficient sequence of a
unique Schwartz function exactly when it is rapidly decreasing. -/
theorem existsUnique_hermiteCoeff_iff (c : ℕ → ℂ) :
    (∃! f : 𝓢(ℝ, ℂ), ∀ n : ℕ, hermiteCoeff f n = c n) ↔
      ∀ k : ℕ, ∃ C : ℝ, ∀ n : ℕ, ((n : ℝ) + 1) ^ k * ‖c n‖ ≤ C := by
  sorry

/-! ## Layer 3: tempered distributions -/

/-- 3.1. A complex sequence is the sequence `T(hₙ)` of a tempered distribution `T` exactly when
it is polynomially bounded. -/
theorem exists_temperedDistribution_iff (a : ℕ → ℂ) :
    (∃ T : 𝓢'(ℝ, ℂ), ∀ n : ℕ, T (complexHermiteSchwartzMap n) = a n) ↔
      ∃ C : ℝ, ∃ k : ℕ, ∀ n : ℕ, ‖a n‖ ≤ C * ((n : ℝ) + 1) ^ k := by
  sorry

/-- 3.2. The Hermite expansion `T = Σₙ T(hₙ) hₙ` of a tempered distribution converges in
`𝓢'(ℝ, ℂ)`, and its partial sums converge to `T` uniformly on every bounded subset of
`𝓢(ℝ, ℂ)`. -/
theorem hasSum_temperedDistribution (T : 𝓢'(ℝ, ℂ)) :
    HasSum (fun n : ℕ => T (complexHermiteSchwartzMap n) •
        SchwartzMap.toTemperedDistributionCLM ℝ ℂ volume (complexHermiteSchwartzMap n)) T ∧
      ∀ B : Set 𝓢(ℝ, ℂ), Bornology.IsVonNBounded ℂ B →
        TendstoUniformlyOn
          (fun (M : ℕ) (f : 𝓢(ℝ, ℂ)) =>
            ∑ n ∈ Finset.range M, T (complexHermiteSchwartzMap n) * hermiteCoeff f n)
          (fun f => T f) atTop B := by
  sorry

/-- 3.3. **Regularity in Hilbert form.** If `|T(hₙ)| ≤ C (n + 1)ʲ` for every `n`, then for every
`k ≥ j + 1` there is `g ∈ L²(ℝ)` with `T f = ∫ ((N + 1)ᵏ f) g` for every Schwartz `f`. -/
theorem exists_Lp_eq_comp_numberOperator (T : 𝓢'(ℝ, ℂ)) (j : ℕ) (C : ℝ)
    (hT : ∀ n : ℕ, ‖T (complexHermiteSchwartzMap n)‖ ≤ C * ((n : ℝ) + 1) ^ j)
    (k : ℕ) (hk : j + 1 ≤ k) :
    ∃ g : Lp ℂ 2 (volume : Measure ℝ), ∀ f : 𝓢(ℝ, ℂ),
      T f = MeasureTheory.Lp.toTemperedDistribution g (((numberOperator + 1) ^ k) f) := by
  sorry

/-- 3.4. **The structure theorem.** Every tempered distribution on `ℝ` is a finite-order
derivative of a polynomially bounded continuous function: `T f = (-1)ᵐ ∫ F f⁽ᵐ⁾`. -/
theorem exists_continuous_iteratedDeriv (T : 𝓢'(ℝ, ℂ)) :
    ∃ (m : ℕ) (F : ℝ → ℂ), Continuous F ∧
      (∃ (C : ℝ) (k : ℕ), ∀ x : ℝ, ‖F x‖ ≤ C * (1 + |x|) ^ k) ∧
      ∀ f : 𝓢(ℝ, ℂ), T f = (-1) ^ m * ∫ x : ℝ, F x * iteratedDeriv m (⇑f) x := by
  sorry

end TauCetiRoadmap.HermiteExpansionsOfTemperedDistributions
