import Mathlib
import TauCeti.Probability.Distributions.Categorical.Basic

/-!
# Refined minimax lower bounds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need; every definition has a real body. Every headline theorem of the README
is statable at the pins and is stated here.

A statistical model is a Markov kernel `P : Kernel Θ X`, an estimator is a Markov kernel
`κ : Kernel X Y`, a loss is any `ℓ : Θ → Y → ℝ≥0∞`, and the minimax risk is Mathlib's
`minimaxRisk ℓ P`, the infimum over Markov kernels of the supremum over `Θ` of the lower integral
of the loss. Total variation is Mathlib's `tvDist`, with values in `[0, 2]` for probability
measures, so that the textbook distance is `tvDist / 2`. The uniform mixture, the mutual
information of a uniform index and the chi-squared divergence are copied verbatim from
MathematicalStatisticsNonparametric 2.4 and 1.2. Samples of size `n` are maps on `Fin n` under
`Measure.pi`; a model for samples is given as a kernel together with the hypothesis that its laws
are the product laws.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Set InformationTheory Convexity
open scoped ENNReal NNReal

namespace TauCetiRoadmap.RefinedMinimaxLowerBounds

attribute [local instance] Classical.propDecidable

section CopiedLayer1

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- **1.3** Copied verbatim from MathematicalStatisticsNonparametric 1.2: the chi-squared
divergence, `∞` without absolute continuity. -/
def chiSqDiv (P Q : Measure X) : ℝ≥0∞ :=
  if P ≪ Q then (∫⁻ x, P.rnDeriv Q x ^ 2 ∂Q) - 1 else ∞

end CopiedLayer1

section CopiedLayer2

variable {X Y : Type*} [MeasurableSpace X] [PseudoMetricSpace Y] [MeasurableSpace Y]
  [BorelSpace Y]

/-- **1.1** Copied verbatim from MathematicalStatisticsNonparametric 2.4: the uniform mixture of
finitely many laws. -/
def uniformMixture {M : ℕ} (P : Fin M → Measure X) : Measure X :=
  (M : ℝ≥0∞)⁻¹ • ∑ j, P j

/-- **1.2** Copied verbatim from MathematicalStatisticsNonparametric 2.4: the mutual information
between a uniform index and the observation. -/
def mutualInfoUniform {M : ℕ} (P : Fin M → Measure X) : ℝ≥0∞ :=
  (M : ℝ≥0∞)⁻¹ * ∑ j, klDiv (P j) (uniformMixture P)

end CopiedLayer2

/-! ## Layer 1: lower bounds for general losses -/

section Layer1

variable {Θ X Y : Type*} [MeasurableSpace Θ] [MeasurableSpace X] [MeasurableSpace Y]

/-- **1.1** Le Cam's method for two finite mixtures. If every hypothesis `θ₀ i` and every
alternative `θ₁ j` are separated in the loss, `ℓ (θ₀ i) y + ℓ (θ₁ j) y ≥ 2 δ` for every `y`, then
the minimax risk is at least `δ` times the testing affinity `1 - tvDist / 2` of the two uniform
mixtures. The losses at the chosen parameters are measurable. -/
theorem minimaxRisk_ge_of_mixtures (P : Kernel Θ X) [IsMarkovKernel P] (ℓ : Θ → Y → ℝ≥0∞)
    {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (θ₀ : Fin a → Θ) (θ₁ : Fin b → Θ)
    (hℓ₀ : ∀ i, Measurable (ℓ (θ₀ i))) (hℓ₁ : ∀ j, Measurable (ℓ (θ₁ j))) {δ : ℝ}
    (hsep : ∀ i j y, ENNReal.ofReal (2 * δ) ≤ ℓ (θ₀ i) y + ℓ (θ₁ j) y) :
    ENNReal.ofReal (δ * (1 - tvDist (uniformMixture fun i ↦ P (θ₀ i))
        (uniformMixture fun j ↦ P (θ₁ j)) / 2)) ≤ minimaxRisk ℓ P := by
  sorry

/-- **1.2** The distance-based Fano method. Each parameter `θ j` has a measurable success set
`G j` outside which its loss is at least `δ ≥ 0`, and every `y` lies in at most `N` of the
success sets, where `1 ≤ N < M`. Then the minimax risk is at least
`δ (1 - (I + log 2) / log (M / N))`, with `I` the mutual information of a uniform index. -/
theorem minimaxRisk_ge_of_listFano (P : Kernel Θ X) [IsMarkovKernel P] (ℓ : Θ → Y → ℝ≥0∞)
    {M N : ℕ} (hN : 1 ≤ N) (hNM : N < M) (θ : Fin M → Θ) (G : Fin M → Set Y)
    (hG : ∀ j, MeasurableSet (G j)) (hmult : ∀ y, (Finset.univ.filter fun j ↦ y ∈ G j).card ≤ N)
    {δ : ℝ} (hδ : 0 ≤ δ)
    (hℓ : ∀ j y, y ∉ G j → ENNReal.ofReal δ ≤ ℓ (θ j) y) :
    ENNReal.ofReal (δ * (1 - ((mutualInfoUniform fun j ↦ P (θ j)).toReal + Real.log 2) /
        Real.log ((M : ℝ) / N))) ≤ minimaxRisk ℓ P := by
  sorry

/-- **1.3** Fano's method with the chi-squared divergence. For `M ≥ 1` parameters with pairwise
disjoint measurable success sets, outside which the loss is at least `δ ≥ 0`, and a probability
measure `Q` from which every law has finite chi-squared divergence, the minimax risk is at least
`δ (1 - 1/M - √(∑ j, χ²(P (θ j) ‖ Q)) / M)`. -/
theorem minimaxRisk_ge_of_chiSqDiv (P : Kernel Θ X) [IsMarkovKernel P] (ℓ : Θ → Y → ℝ≥0∞)
    {M : ℕ} (hM : 1 ≤ M) (θ : Fin M → Θ) (G : Fin M → Set Y) (hG : ∀ j, MeasurableSet (G j))
    (hdisj : Pairwise fun i j ↦ Disjoint (G i) (G j)) (Q : Measure X) [IsProbabilityMeasure Q]
    (hQ : ∀ j, chiSqDiv (P (θ j)) Q ≠ ∞) {δ : ℝ} (hδ : 0 ≤ δ)
    (hℓ : ∀ j y, y ∉ G j → ENNReal.ofReal δ ≤ ℓ (θ j) y) :
    ENNReal.ofReal (δ * (1 - 1 / M - √(∑ j, (chiSqDiv (P (θ j)) Q).toReal) / M)) ≤
      minimaxRisk ℓ P := by
  sorry

/-- **1.4** The half-cube mixture: the average of the laws `P ω` over the `2^(m-1)` vertices `ω`
of the cube with `ω j = b`. -/
def cubeMixture {m : ℕ} (P : (Fin m → Bool) → Measure X) (j : Fin m) (b : Bool) : Measure X :=
  ((2 : ℝ≥0∞) ^ (m - 1))⁻¹ • ∑ ω ∈ Finset.univ.filter (fun ω : Fin m → Bool ↦ ω j = b), P ω

/-- **1.4** Assouad's lemma in its mixture form. If a measurable map `v : Y → (Fin m → Bool)`
satisfies `ℓ (θ ω) y ≥ 2 δ · hammingDist (v y) ω` for every vertex `ω` and every `y`, then the
minimax risk is at least `δ ∑ j (1 - tvDist (P₊ⱼ) (P₋ⱼ) / 2)`, with `P₊ⱼ`, `P₋ⱼ` the half-cube
mixtures along coordinate `j`. -/
theorem minimaxRisk_ge_of_assouad_mixture (P : Kernel Θ X) [IsMarkovKernel P]
    (ℓ : Θ → Y → ℝ≥0∞) {m : ℕ} (θ : (Fin m → Bool) → Θ) (v : Y → Fin m → Bool)
    (hv : Measurable v) {δ : ℝ}
    (hsep : ∀ ω y, ENNReal.ofReal (2 * δ * hammingDist (v y) ω) ≤ ℓ (θ ω) y) :
    ENNReal.ofReal (δ * ∑ j, (1 - tvDist (cubeMixture (fun ω ↦ P (θ ω)) j true)
        (cubeMixture (fun ω ↦ P (θ ω)) j false) / 2)) ≤ minimaxRisk ℓ P := by
  sorry

end Layer1

/-! ## Layer 2: metric entropy -/

section Layer2

variable {Θ X : Type*} [MeasurableSpace Θ] [MeasurableSpace X]

/-- **2.1** The Yang–Barron bound. If each of the laws `P (θ i)` lies within Kullback–Leibler
divergence `ε²` of one of `K` probability measures `Q k`, then for samples of size `n` the mutual
information of a uniform index is at most `log K + n ε²`. -/
theorem mutualInfoUniform_pi_le_of_klCovering (P : Kernel Θ X) [IsMarkovKernel P] {n : ℕ}
    (Pn : Kernel Θ (Fin n → X)) (hPn : ∀ θ, Pn θ = Measure.pi fun _ ↦ P θ)
    {M K : ℕ} (θ : Fin M → Θ) (Q : Fin K → Measure X) [∀ k, IsProbabilityMeasure (Q k)] {ε : ℝ}
    (hcov : ∀ i, ∃ k, klDiv (P (θ i)) (Q k) ≤ ENNReal.ofReal (ε ^ 2)) :
    mutualInfoUniform (fun i ↦ Pn (θ i)) ≤ ENNReal.ofReal (Real.log K + n * ε ^ 2) := by
  sorry

end Layer2

/-! ## Layer 3: consumers -/

section Layer3

/-- **3.1** The Gaussian location model in `ℝ^d`: from `n ≥ 1` observations of
`N(θ, v I)`, the minimax risk for squared Euclidean loss lies between `d v / (16 n)` and
`d v / n`. -/
theorem gaussianMean_minimaxRisk {d n : ℕ} (hn : 1 ≤ n) (v : ℝ≥0)
    (P : Kernel (EuclideanSpace ℝ (Fin d)) (Fin n → EuclideanSpace ℝ (Fin d)))
    (hP : ∀ θ, P θ = Measure.pi fun _ ↦
      multivariateGaussian θ ((v : ℝ) • (1 : Matrix (Fin d) (Fin d) ℝ))) :
    ENNReal.ofReal (d * v / (16 * n)) ≤
        minimaxRisk (fun θ y ↦ ENNReal.ofReal (dist y θ ^ 2)) P ∧
      minimaxRisk (fun θ y ↦ ENNReal.ofReal (dist y θ ^ 2)) P ≤ ENNReal.ofReal (d * v / n) := by
  sorry

/-- **3.2** Learning a law on `k ≥ 2` points from `n ≥ k` samples in `ℓ¹`: the minimax risk lies
between `√(k / n) / 32` and `√(k / n)`. -/
theorem categorical_minimaxRisk_l1 {k n : ℕ} (hk : 2 ≤ k) (hn : k ≤ n)
    (P : Kernel (StdSimplex ℝ≥0 (Fin k)) (Fin n → Fin k))
    (hP : ∀ p, P p = Measure.pi fun _ ↦ TauCeti.Probability.categoricalMeasure p) :
    ENNReal.ofReal (√(k / n) / 32) ≤
        minimaxRisk (fun (p : StdSimplex ℝ≥0 (Fin k)) (y : Fin k → ℝ) ↦
          ENNReal.ofReal (∑ i, |y i - (p.weights i : ℝ)|)) P ∧
      minimaxRisk (fun (p : StdSimplex ℝ≥0 (Fin k)) (y : Fin k → ℝ) ↦
        ENNReal.ofReal (∑ i, |y i - (p.weights i : ℝ)|)) P ≤ ENNReal.ofReal √(k / n) := by
  sorry

/-- **3.3** The uniform location model: from `n ≥ 1` observations of the uniform law on
`[θ, θ + 1]`, the minimax risk for squared loss lies between `1 / (32 n²)` and
`1 / (2 (n + 1) (n + 2))`. -/
theorem uniformLocation_minimaxRisk {n : ℕ} (hn : 1 ≤ n) (P : Kernel ℝ (Fin n → ℝ))
    (hP : ∀ θ, P θ = Measure.pi fun _ ↦ volume.restrict (Icc θ (θ + 1))) :
    ENNReal.ofReal (1 / (32 * n ^ 2)) ≤ minimaxRisk (fun θ y ↦ ENNReal.ofReal ((y - θ) ^ 2)) P ∧
      minimaxRisk (fun θ y ↦ ENNReal.ofReal ((y - θ) ^ 2)) P ≤
        ENNReal.ofReal (1 / (2 * (n + 1) * (n + 2))) := by
  sorry

end Layer3

end TauCetiRoadmap.RefinedMinimaxLowerBounds
