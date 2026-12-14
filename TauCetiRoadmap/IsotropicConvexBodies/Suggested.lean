import Mathlib
import TauCeti.Analysis.Convex.LogConcave
import TauCeti.Probability.Concentration.Poincare.Constant
import TauCeti.Probability.Distributions.Uniform.Sphere.Basic

/-!
# Isotropic convex bodies: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which is definitive; the statements
here are suggested forms, not an exhaustive checklist. This file states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

Headline theorems stated here: the existence of moment measures (5.2), with an essentially
continuous convex potential with values in `ℝ ∪ {+∞}`, and its finite smooth form for regular
measures (5.4); the bound `2n` on the sum
of the squared `H⁻¹` norms of the coordinates and the sharp thin-shell inequality
`Var ‖X‖² ≤ 8n` (Layer 6), and its sharp form `4n(n+1)²/((n+3)(n+4))` for convex bodies
(6.5); the Bourgain–Milman inequality (7.3); the slicing theorem, as a bound
on the isotropic constant and as a lower bound on the central hyperplane sections of a convex body
of volume `1` (7.4); the isomorphic Busemann–Petty problem (7.5); and the central limit theorem
for isotropic log-concave measures with the rates `n^{−1/3}` (8.4) and `(log n)²/√n` (8.5).

The `(n − 1)`-dimensional volume of a hyperplane section is Mathlib's Euclidean Hausdorff
measure `μHE[n − 1]`, which agrees with Lebesgue measure on hyperplanes.

Everything is stated on `ℝⁿ = EuclideanSpace ℝ (Fin n)`, as in the README's statements "in `ℝⁿ`";
the README works on a general finite-dimensional inner product space `E`. A log-concave
probability measure is `volume.withDensity f` with `TauCeti.LogConcave f` and `∫⁻ f = 1`
(Conventions); the covariance is Mathlib's `covarianceBilin`, whose determinant is taken in the
standard basis.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Metric Set
open scoped ENNReal NNReal RealInnerProductSpace ContDiff

namespace TauCetiRoadmap.IsotropicConvexBodies

variable {n : ℕ}

local notation "Eₙ" n => EuclideanSpace ℝ (Fin n)

/-! ## Layers 1–2: log-concave measures, isotropic position, the isotropic constant -/

/-- Conventions. A log-concave probability density on `ℝⁿ`: a `TauCeti.LogConcave` function of
total mass `1`. -/
def IsLogConcaveDensity (f : (Eₙ n) → ℝ≥0∞) : Prop :=
  TauCeti.LogConcave f ∧ Measurable f ∧ ∫⁻ x, f x = 1

/-- Conventions. The log-concave probability measure of a density. -/
def lcMeasure (f : (Eₙ n) → ℝ≥0∞) : Measure (Eₙ n) :=
  (volume : Measure (Eₙ n)).withDensity f

/-- 2.1 A probability measure is isotropic: barycenter `0` and identity covariance,
`∫ ⟪x, θ⟫ ⟪x, φ⟫ dμ = ⟪θ, φ⟫`. -/
def IsIsotropic (μ : Measure (Eₙ n)) : Prop :=
  (∫ x, x ∂μ) = 0 ∧ ∀ θ φ : Eₙ n, ∫ x, ⟪x, θ⟫ * ⟪x, φ⟫ ∂μ = ⟪θ, φ⟫

/-- Conventions. The determinant of the covariance of `μ`, computed in the standard basis. -/
def covDet (μ : Measure (Eₙ n)) : ℝ :=
  Matrix.det (Matrix.of fun i j : Fin n ↦
    covarianceBilin μ (EuclideanSpace.single i 1) (EuclideanSpace.single j 1))

/-- 2.2 The isotropic constant `L_μ = (ess sup f)^{1/n} (det Cov(μ))^{1/(2n)}` of the log-concave
probability measure of density `f`. -/
def isotropicConstant (f : (Eₙ n) → ℝ≥0∞) : ℝ :=
  (essSup f volume).toReal ^ ((1 : ℝ) / n) * covDet (lcMeasure f) ^ ((1 : ℝ) / (2 * n))

/-- Conventions. The uniform probability density of a convex body. -/
def uniformDensity (K : ConvexBody (Eₙ n)) : (Eₙ n) → ℝ≥0∞ :=
  (K : Set (Eₙ n)).indicator fun _ ↦ (volume (K : Set (Eₙ n)))⁻¹

/-- 2.2 The isotropic constant `L_K` of a convex body. -/
def bodyIsotropicConstant (K : ConvexBody (Eₙ n)) : ℝ :=
  isotropicConstant (uniformDensity K)

/-- 2.2 The barycenter of a convex body: the barycenter of its uniform measure. -/
def bodyBarycenter (K : ConvexBody (Eₙ n)) : Eₙ n :=
  ∫ x, x ∂(lcMeasure (uniformDensity K))

/-! ## Layer 4: thin-shell quantities and `H⁻¹` norms -/

/-- 4.1 `thinShellVar μ = ∫ (‖x‖² − n)² dμ`, which is `Var ‖X‖²` for isotropic `μ`. -/
def thinShellVar (μ : Measure (Eₙ n)) : ℝ :=
  ∫ x, (‖x‖ ^ 2 - n) ^ 2 ∂μ

/-- 4.3 The `H⁻¹(μ)` norm of `f`: the supremum of `∫ f g dμ` over smooth compactly supported `g`
with `∫ ‖∇g‖² dμ ≤ 1`, in `[0, ∞]`. -/
def hMinusOneNorm (μ : Measure (Eₙ n)) (f : (Eₙ n) → ℝ) : ℝ≥0∞ :=
  ⨆ (g : (Eₙ n) → ℝ) (_ : ContDiff ℝ ∞ g) (_ : HasCompactSupport g)
    (_ : ∫ x, ‖fderiv ℝ g x‖ ^ 2 ∂μ ≤ 1), ENNReal.ofReal (∫ x, f x * g x ∂μ)

/-! ## Layer 5: moment measures -/

/-- 5.1 The convex function equal to `ψ` on the convex set `D` and to `+∞` outside, as an
extended-real function. -/
def extendTop (D : Set (Eₙ n)) (ψ : (Eₙ n) → ℝ) : (Eₙ n) → EReal :=
  open Classical in fun x ↦ if x ∈ D then (ψ x : EReal) else ⊤

/-- 5.1 `μ` is the moment measure of the convex function `extendTop D ψ`, with values in
`ℝ ∪ {+∞}`: the push-forward of `1_D e^{−ψ(x)} dx` by `∇ψ`. The gradient is taken at interior
points of `D`, where it only depends on `ψ` on `D`; the boundary of the convex set `D` is
Lebesgue-null (Mathlib's `gradient` is `0` at the points of non-differentiability, a null set). -/
def IsMomentMeasureOn (D : Set (Eₙ n)) (ψ : (Eₙ n) → ℝ) (μ : Measure (Eₙ n)) : Prop :=
  Convex ℝ D ∧ ConvexOn ℝ D ψ ∧
    μ = ((volume : Measure (Eₙ n)).withDensity
      (D.indicator fun x ↦ ENNReal.ofReal (Real.exp (-ψ x)))).map (gradient ψ)

/-- 5.1 `μ` is the moment measure of the convex function `ψ`, finite on `ℝⁿ`. -/
def IsMomentMeasureOf (ψ : (Eₙ n) → ℝ) (μ : Measure (Eₙ n)) : Prop :=
  IsMomentMeasureOn univ ψ μ

/-- 5.1 [CEK] The convex function `extendTop D ψ` is essentially continuous: it is lower
semicontinuous and its points of discontinuity form a set of `H^{n−1}`-measure zero. -/
def IsEssentiallyContinuous (D : Set (Eₙ n)) (ψ : (Eₙ n) → ℝ) : Prop :=
  LowerSemicontinuous (extendTop D ψ) ∧
    μHE[n - 1] {x | ¬ ContinuousAt (extendTop D ψ) x} = 0

/-- 5.2 Cordero-Erausquin–Klartag [CEK, Theorem 2]: a finite Borel measure with `μ(E) > 0`,
barycenter `0` and not carried by a hyperplane is the moment measure of an essentially continuous
convex function with values in `ℝ ∪ {+∞}` (uniqueness up to translation is not stated here). -/
theorem exists_isMomentMeasureOn {μ : Measure (Eₙ n)} [IsFiniteMeasure μ] (hμ : μ ≠ 0)
    (hint : Integrable id μ) (hbar : (∫ x, x ∂μ) = 0)
    (hhyp : ∀ θ : Eₙ n, θ ≠ 0 → ∀ c : ℝ, μ {x | ⟪x, θ⟫ ≠ c} ≠ 0) :
    ∃ (D : Set (Eₙ n)) (ψ : (Eₙ n) → ℝ),
      IsMomentMeasureOn D ψ μ ∧ IsEssentiallyContinuous D ψ := by
  sorry

/-- 5.4 A log-concave density is regular: `e^{−ρ}` on a bounded open convex set `K` and `0`
outside, with `ρ` smooth on `K` and `ρ` and all its derivatives bounded on `K`. -/
def IsRegular (f : (Eₙ n) → ℝ≥0∞) : Prop :=
  ∃ (K : Set (Eₙ n)) (ρ : (Eₙ n) → ℝ), IsOpen K ∧ Convex ℝ K ∧ Bornology.IsBounded K ∧
    ContDiffOn ℝ ∞ ρ K ∧ (∀ k : ℕ, ∃ C : ℝ, ∀ x ∈ K, ‖iteratedFDeriv ℝ k ρ x‖ ≤ C) ∧
    f = K.indicator fun x ↦ ENNReal.ofReal (Real.exp (-ρ x))

/-- 5.4 For a regular log-concave probability measure with barycenter `0`, the potential of 5.2 is
finite and smooth on `ℝⁿ` [Kla14, (2)–(3)], [BB, Theorem 1.1]. -/
theorem exists_isMomentMeasureOf_of_isRegular {f : (Eₙ n) → ℝ≥0∞}
    (hf : IsLogConcaveDensity f) (hreg : IsRegular f) (hbar : (∫ x, x ∂(lcMeasure f)) = 0) :
    ∃ ψ : (Eₙ n) → ℝ, ContDiff ℝ ∞ ψ ∧ IsMomentMeasureOf ψ (lcMeasure f) := by
  sorry

/-! ## Layer 6: the sharp thin-shell inequality -/

/-- 6.3–6.4 Chen–Klartag: for an isotropic log-concave measure,
`Σ_i ‖x_i‖²_{H⁻¹(μ)} ≤ 2n`. -/
theorem sum_hMinusOneNorm_sq_le {f : (Eₙ n) → ℝ≥0∞} (hf : IsLogConcaveDensity f)
    (hiso : IsIsotropic (lcMeasure f)) :
    ∑ i : Fin n, hMinusOneNorm (lcMeasure f) (fun x ↦ x i) ^ 2 ≤ 2 * n := by
  sorry

/-- 6.4 The sharp thin-shell inequality of Chen and Klartag: `Var ‖X‖² ≤ 8n` for every isotropic
log-concave `X` in `ℝⁿ`; equality for independent centred exponential coordinates. -/
theorem thinShellVar_le {f : (Eₙ n) → ℝ≥0∞} (hf : IsLogConcaveDensity f)
    (hiso : IsIsotropic (lcMeasure f)) :
    thinShellVar (lcMeasure f) ≤ 8 * n := by
  sorry

/-- 6.5 The sharp thin-shell inequality for convex bodies [CK, Corollary 1.3]: if the uniform
measure of a convex body with nonempty interior is isotropic, then
`Var ‖X‖² ≤ 4n(n+1)²/((n+3)(n+4))`, with equality for a regular simplex. -/
theorem thinShellVar_le_of_convexBody {K : ConvexBody (Eₙ n)}
    (hK : (interior (K : Set (Eₙ n))).Nonempty)
    (hiso : IsIsotropic (lcMeasure (uniformDensity K))) :
    thinShellVar (lcMeasure (uniformDensity K)) ≤
      4 * n * (n + 1) ^ 2 / ((n + 3) * (n + 4)) := by
  sorry

/-! ## Layer 7: the Bourgain–Milman inequality, the slicing theorem and Busemann–Petty -/

/-- 7.3 The polar body `K° = {y : ⟪x, y⟫ ≤ 1 for all x ∈ K}`, the one-sided polar of
ConvexAnalysisAndDuality §2.2 for the inner product. -/
def polar (K : ConvexBody (Eₙ n)) : Set (Eₙ n) :=
  {y | ∀ x ∈ (K : Set (Eₙ n)), ⟪x, y⟫ ≤ 1}

/-- 7.3 The Bourgain–Milman inequality: `(volume K · volume K°)^{1/n} ≥ c/n` for every convex body
with `0` in its interior. -/
theorem exists_bourgainMilman :
    ∃ c : ℝ, 0 < c ∧ ∀ (n : ℕ), 0 < n → ∀ K : ConvexBody (Eₙ n),
      (0 : Eₙ n) ∈ interior (K : Set (Eₙ n)) →
        c / n ≤ ((volume (K : Set (Eₙ n))).toReal *
          (volume (polar K)).toReal) ^ ((1 : ℝ) / n) := by
  sorry

/-- 7.4 The slicing theorem: the isotropic constant of a log-concave probability measure on `ℝⁿ`
is bounded by a universal constant. -/
theorem exists_isotropicConstant_le :
    ∃ C : ℝ, 0 < C ∧ ∀ (n : ℕ), 0 < n → ∀ f : (Eₙ n) → ℝ≥0∞, IsLogConcaveDensity f →
      isotropicConstant f ≤ C := by
  sorry

/-- 3.2 and 7.4 The slicing theorem in its geometric form: every convex body of volume `1` in `ℝⁿ`
has a hyperplane section through its barycenter of `(n − 1)`-dimensional volume at least `c`. -/
theorem exists_section_ge :
    ∃ c : ℝ, 0 < c ∧ ∀ (n : ℕ), 2 ≤ n → ∀ K : ConvexBody (Eₙ n),
      volume (K : Set (Eₙ n)) = 1 →
        ∃ θ : Eₙ n, ‖θ‖ = 1 ∧
          ENNReal.ofReal c ≤ μHE[n - 1]
            ((K : Set (Eₙ n)) ∩ {x | ⟪x - bodyBarycenter K, θ⟫ = 0}) := by
  sorry

/-- 7.5 The isomorphic Busemann–Petty problem: for convex bodies with barycenter `0` whose central
hyperplane sections compare, the volumes compare up to a universal factor. -/
theorem exists_busemannPetty :
    ∃ C : ℝ, 0 < C ∧ ∀ (n : ℕ), 2 ≤ n → ∀ K T : ConvexBody (Eₙ n),
      (interior (K : Set (Eₙ n))).Nonempty → (interior (T : Set (Eₙ n))).Nonempty →
      bodyBarycenter K = 0 → bodyBarycenter T = 0 →
      (∀ θ : Eₙ n, ‖θ‖ = 1 →
        μHE[n - 1] ((K : Set (Eₙ n)) ∩ {x | ⟪x, θ⟫ = 0}) ≤
          μHE[n - 1] ((T : Set (Eₙ n)) ∩ {x | ⟪x, θ⟫ = 0})) →
      volume (K : Set (Eₙ n)) ≤ ENNReal.ofReal C * volume (T : Set (Eₙ n)) := by
  sorry

/-! ## Layer 8: the central limit theorem for convex bodies -/

/-- Conventions. The Kolmogorov distance between two laws on `ℝ`. -/
def kolmogorovDist (P Q : Measure ℝ) : ℝ :=
  ⨆ t : ℝ, |(P (Iic t)).toReal - (Q (Iic t)).toReal|

/-- 8.1 The marginal of `μ` in the direction `θ`: the law of `⟪X, θ⟫`. -/
def marginal (μ : Measure (Eₙ n)) (θ : Eₙ n) : Measure ℝ :=
  μ.map fun x ↦ ⟪x, θ⟫

/-- 8.4 The central limit theorem for isotropic log-concave measures with the rate `n^{−1/3}`:
outside a set of directions of measure at most `C √n exp(−c n^{1/3})`, the marginal is within
Kolmogorov distance `C n^{−1/3}` of the standard Gaussian. -/
theorem exists_clt_rpow :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (n : ℕ), 1 ≤ n → ∀ f : (Eₙ n) → ℝ≥0∞,
      IsLogConcaveDensity f → IsIsotropic (lcMeasure f) →
        TauCeti.Probability.uniformSphereMeasure (Eₙ n)
            {θ | C * (n : ℝ) ^ (-(1 : ℝ) / 3) <
              kolmogorovDist (marginal (lcMeasure f) θ) (gaussianReal 0 1)} ≤
          ENNReal.ofReal (C * Real.sqrt n * Real.exp (-c * (n : ℝ) ^ ((1 : ℝ) / 3))) := by
  sorry

/-- 8.5 The central limit theorem for isotropic log-concave measures with the rate
`(log n)²/√n`, outside a set of directions of measure at most `C √n exp(−c (log n)⁴)`. -/
theorem exists_clt :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (n : ℕ), 2 ≤ n → ∀ f : (Eₙ n) → ℝ≥0∞,
      IsLogConcaveDensity f → IsIsotropic (lcMeasure f) →
        TauCeti.Probability.uniformSphereMeasure (Eₙ n)
            {θ | C * Real.log n ^ 2 / Real.sqrt n <
              kolmogorovDist (marginal (lcMeasure f) θ) (gaussianReal 0 1)} ≤
          ENNReal.ofReal (C * Real.sqrt n * Real.exp (-c * Real.log n ^ 4)) := by
  sorry

end TauCetiRoadmap.IsotropicConvexBodies
