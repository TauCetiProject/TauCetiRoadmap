module

public import Mathlib

/-!
# Point-process likelihood: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines of
`README.md` that carry a Lean name, each with every conclusion the README attaches to it, together
with the definitions their statements need. The README's other headlines are targets of the same
standing, stated in prose.

Conventions (README, Conventions). Spatial Poisson experiments live on the finite-configuration
carrier of FiniteGibbsPointProcesses: a configuration is a `Finset S` with the scoped σ-algebra
`configMeasurableSpace` (never Mathlib's coarser global `Finset.instMeasurableSpace`), and
`poissonConfigLaw Λ W` is the Poisson law with intensity `Λ|W`. A parametric intensity is
`ρ : 𝔼ₚ → S → ℝ≥0` against a σ-finite reference measure `μ` that is atomless on the window,
parametrized on all of `𝔼ₚ = EuclideanSpace ℝ (Fin p)`; the hypotheses restrict attention to an
open bounded set `Θ`. Temporal likelihoods live on the canonical space `TemporalPointMeasure E` of
Layer 3, with marks in `E` and mark reference law `Q`; the reference law `P₀` is the unit-rate
marked Poisson law, given by the hypothesis
`IsPoissonRandomMeasure P₀ (fun ω => (ω : Measure (ℝ≥0 × E))) (nnvolume.prod Q)`, and the
internal history is given by the hypothesis `IsInternalHistory 𝓕`. Log-likelihoods are real and
require positive finite intensities; likelihoods and divergences are in `ℝ≥0∞`, and Jacod's
likelihood is `0` on paths where the integrated intensity is infinite. The Hellinger affinity is
real, as in MathematicalStatisticsNonparametric §1.1, with values in `[0, 1]` for probability
measures.

Local copies. `expNeg`, `IsIntegerValued`, `IsPoissonRandomMeasure`,
`MarkedLocallyFiniteMeasure` and `MarkedPointMeasure` are verbatim copies of the definitions of
SpatialPointProcessFoundations §§1.1, 5.1 and 5.2, and `nnvolume` of the definition of
StochasticCalculus (Conventions), at their short names in this roadmap's namespace. `toConfig`,
`configMeasurableSpace`, `poissonConfigLaw` and `poissonConfigDensity` are verbatim copies of
FiniteGibbsPointProcesses §§1.1–1.3. `TendstoInProbability` and `IsLocallyAsymptoticallyNormal`
are verbatim copies of MathematicalStatisticsAsymptotic §§1.1 and 7.3. `hellingerAffinity` is a
verbatim copy of MathematicalStatisticsNonparametric §1.1.

Copied from the open PointProcesses proposal (its Layer 10): `TemporalPointMeasure` with the
measurable-space and coercion instances of the carriers, `TemporalPointMeasure.IsTimeSimple`,
`IsPredictableIntegrand`, `IsCompensator`, `HasStochasticIntensity`, `IsCompensator.ae_eq`,
`HasStochasticIntensity.ae_eq` and `martingale_compensated_integral`. Their bodies and statements
are unchanged. Only the binders of the three theorems differ: there the law `P` is explicit and
the section variables add `[StandardBorelSpace E] [Nonempty E]`; here `P` is implicit, the two
uniqueness theorems keep `[StandardBorelSpace E]` only, and `martingale_compensated_integral`
keeps neither (README, Layer 3 and Scope and ownership). No definition depends on `sorry`.

The prototypes live in the namespace `TauCetiRoadmap.PointProcessLikelihood`; the implementation
namespace of the README is `TauCeti`.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Function InformationTheory
open scoped ENNReal NNReal InnerProductSpace RealInnerProductSpace MatrixOrder Matrix

attribute [local instance] Classical.propDecidable

namespace TauCetiRoadmap.PointProcessLikelihood

/-! ## Local copies from SpatialPointProcessFoundations and StochasticCalculus -/

section LocalCopiesFoundations

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §5.2: the negative exponential, with value zero
at infinity. -/
def expNeg (x : ℝ≥0∞) : ℝ≥0 := (EReal.exp (-x.toEReal)).toNNReal

/-- Local copy of SpatialPointProcessFoundations §1.1: a measure is integer-valued if every
measurable set of finite mass has natural-number mass. Sets of infinite mass are allowed, and
multiplicities need not be at most one. -/
def IsIntegerValued (μ : Measure X) : Prop :=
  ∀ ⦃A : Set X⦄, MeasurableSet A → μ A < ∞ → ∃ n : ℕ, μ A = n

/-- Local copy of SpatialPointProcessFoundations §5.1: a measurable random measure with independent
Poisson counts on disjoint measurable sets of finite intensity and almost surely infinite counts
on measurable sets of infinite intensity. No topology or simplicity assumption is imposed. -/
def IsPoissonRandomMeasure (P : Measure Ω) (N : Ω → Measure X) (Λ : Measure X) : Prop :=
  Measurable N ∧
    (∀ (n : ℕ) (A : Fin n → Set X), (∀ i, MeasurableSet (A i) ∧ Λ (A i) < ∞) →
      Pairwise (Disjoint on A) →
        iIndepFun (fun i ω => N ω (A i)) P ∧
          ∀ i, HasLaw (fun ω => N ω (A i))
            ((poissonMeasure (Λ (A i)).toNNReal).map (Nat.cast : ℕ → ℝ≥0∞)) P)
    ∧ ∀ A, MeasurableSet A → Λ A = ∞ → ∀ᵐ ω ∂P, N ω A = ∞

/-- Local copy of SpatialPointProcessFoundations §1.1: marked locally finite measures, finite on
`K × univ` for compact `K`. -/
def MarkedLocallyFiniteMeasure (S E : Type*) [TopologicalSpace S] [MeasurableSpace S]
    [MeasurableSpace E] :=
  {μ : Measure (S × E) // ∀ K : Set S, IsCompact K → μ (K ×ˢ Set.univ) < ∞}

/-- Local copy of SpatialPointProcessFoundations §1.1: marked point measures. -/
def MarkedPointMeasure (S E : Type*) [TopologicalSpace S] [MeasurableSpace S]
    [MeasurableSpace E] :=
  {μ : Measure (S × E) // (∀ K : Set S, IsCompact K → μ (K ×ˢ Set.univ) < ∞) ∧ IsIntegerValued μ}

/-- Local copy of StochasticCalculus (Conventions): Lebesgue measure on nonnegative time, using
the comap normalization. -/
def nnvolume : Measure ℝ≥0 := Measure.comap ((↑) : ℝ≥0 → ℝ) volume

end LocalCopiesFoundations

/-! ## Local copies from FiniteGibbsPointProcesses, §§1.1–1.3 -/

section LocalCopiesGibbs

variable {S : Type*} [MeasurableSpace S]

/-- Local copy of FiniteGibbsPointProcesses §1.1: the configuration of a tuple. -/
def toConfig {n : ℕ} (x : Fin n → S) : Finset S := Finset.univ.image x

/-- Local copy of FiniteGibbsPointProcesses §1.1: the σ-algebra of finite configurations, final
for every `toConfig`. A scoped instance: Mathlib's global `Finset.instMeasurableSpace` is a
different, coarser σ-algebra (FiniteGibbsPointProcesses, Conventions). -/
scoped instance configMeasurableSpace : MeasurableSpace (Finset S) :=
  ⨅ n : ℕ, MeasurableSpace.map (toConfig (S := S) (n := n)) inferInstance

/-- Local copy of FiniteGibbsPointProcesses §1.2: the Poisson process with intensity `μ|W`, as a
law on configurations. -/
def poissonConfigLaw (μ : Measure S) (W : Set S) : Measure (Finset S) :=
  Measure.sum fun n : ℕ => ((expNeg (μ W) : ℝ≥0∞) / n.factorial) •
    (Measure.pi fun _ : Fin n => μ.restrict W).map toConfig

/-- Local copy of FiniteGibbsPointProcesses §1.3: the density `e^{μ W - ∫_W ρ dμ} ∏_{u ∈ x} ρ u`
of the Poisson process with intensity `ρ · μ` against `poissonConfigLaw μ W`. -/
def poissonConfigDensity (μ : Measure S) (W : Set S) (ρ : S → ℝ≥0) (x : Finset S) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (μ W).toReal) * expNeg (∫⁻ u in W, ρ u ∂μ) *
    ∏ u ∈ x, (ρ u : ℝ≥0∞)

end LocalCopiesGibbs

/-! ## Local copies from MathematicalStatisticsAsymptotic, §§1.1 and 7.3 -/

section LocalCopiesAsymptotic

variable {k : ℕ}

local notation "𝔼ₖ" => EuclideanSpace ℝ (Fin k)

/-- Local copy of MathematicalStatisticsAsymptotic §1.1: convergence in probability to a
constant along a filter, on probability spaces that vary with the index. -/
def TendstoInProbability {ι : Type*} {Ω : ι → Type*} [∀ i, MeasurableSpace (Ω i)]
    (μ : ∀ i, Measure (Ω i)) {E : Type*} [PseudoMetricSpace E]
    (X : ∀ i, Ω i → E) (l : Filter ι) (c : E) : Prop :=
  ∀ ε > 0, Tendsto (fun i ↦ μ i {ω | ε ≤ dist (X i ω) c}) l (𝓝 0)

/-- Local copy of MathematicalStatisticsAsymptotic §7.3: local asymptotic normality with
information `I` and central sequence `Δ`, at every fixed local parameter `h`. -/
def IsLocallyAsymptoticallyNormal {Ω : ℕ → Type*} [∀ n, MeasurableSpace (Ω n)]
    (Q : ∀ n, 𝔼ₖ → Measure (Ω n))
    [∀ n h, IsProbabilityMeasure (Q n h)] (I : Matrix (Fin k) (Fin k) ℝ) (Δ : ∀ n, Ω n → 𝔼ₖ) :
    Prop :=
  I.PosDef ∧ (∀ n, Measurable (Δ n)) ∧
    TendstoInDistribution Δ atTop id (fun n ↦ Q n 0) (multivariateGaussian 0 I) ∧
    ∀ h : 𝔼ₖ,
      TendstoInProbability (fun n ↦ Q n 0) (fun n ω ↦ ((Q n h).rnDeriv (Q n 0) ω).toReal *
        Real.exp (-⟪h, Δ n ω⟫_ℝ + (2 : ℝ)⁻¹ * (WithLp.ofLp h ⬝ᵥ (I *ᵥ WithLp.ofLp h)))) atTop 1

end LocalCopiesAsymptotic

/-! ## Local copy from MathematicalStatisticsNonparametric, §1.1 -/

section LocalCopiesNonparametric

variable {X : Type*} [MeasurableSpace X]

/-- Local copy of MathematicalStatisticsNonparametric §1.1: the Hellinger affinity
`∫ √(p q) dν`, with densities relative to `ν = P + Q`. -/
def hellingerAffinity (P Q : Measure X) : ℝ :=
  ∫ x, √((P.rnDeriv (P + Q) x).toReal * (Q.rnDeriv (P + Q) x).toReal) ∂(P + Q)

end LocalCopiesNonparametric

/-! ## Layer 1: Poisson likelihoods and the absolute-continuity dichotomy -/

section Layer1

variable {S : Type*} [MeasurableSpace S] {p : ℕ}

local notation "𝔼ₚ" => EuclideanSpace ℝ (Fin p)

/-- **1.1** The likelihood ratio of the Poisson law with intensity `ρ₁ · μ` against the one with
intensity `ρ₀ · μ` on the window `W`: `e^{∫_W (ρ₀ - ρ₁) dμ} ∏_{u ∈ x} ρ₁ u / ρ₀ u`. -/
def poissonLikelihoodRatio (μ : Measure S) (W : Set S) (ρ₀ ρ₁ : S → ℝ≥0) (x : Finset S) :
    ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (∫ u in W, ((ρ₀ u : ℝ) - ρ₁ u) ∂μ)) *
    ∏ u ∈ x, ((ρ₁ u : ℝ≥0∞) / ρ₀ u)

/-- **1.1** The Poisson likelihood ratio: the law with intensity `ρ₁ · μ` has density
`poissonLikelihoodRatio μ W ρ₀ ρ₁` against the law with intensity `ρ₀ · μ`. -/
theorem poissonConfigLaw_withDensity_eq_withDensity_poissonLikelihoodRatio (μ : Measure S)
    [SigmaFinite μ] {W : Set S} [NullSingletonClass (μ.restrict W)] (hWm : MeasurableSet W)
    {ρ₀ ρ₁ : S → ℝ≥0} (hρ₀ : Measurable ρ₀) (hρ₁ : Measurable ρ₁) (hpos : ∀ u ∈ W, 0 < ρ₀ u)
    (hρ₀W : ∫⁻ u in W, ρ₀ u ∂μ ≠ ∞) (hρ₁W : ∫⁻ u in W, ρ₁ u ∂μ ≠ ∞) :
    poissonConfigLaw (μ.withDensity fun u => (ρ₁ u : ℝ≥0∞)) W =
      (poissonConfigLaw (μ.withDensity fun u => (ρ₀ u : ℝ≥0∞)) W).withDensity
        (poissonLikelihoodRatio μ W ρ₀ ρ₁) := by
  sorry

/-- **1.2** Absolute continuity of Poisson laws on a window is absolute continuity of their
intensity measures there. -/
theorem poissonConfigLaw_absolutelyContinuous_iff {ν₀ ν₁ : Measure S} {W : Set S}
    (hWm : MeasurableSet W) (h₀ : ν₀ W ≠ ∞) (h₁ : ν₁ W ≠ ∞) :
    poissonConfigLaw ν₁ W ≪ poissonConfigLaw ν₀ W ↔ ν₁.restrict W ≪ ν₀.restrict W := by
  sorry

/-- **1.3** The Hellinger affinity of two Poisson laws on a window:
`∫ √(f₀ f₁) = exp (-½ ∫_W (√ρ₁ - √ρ₀)² dμ)`. Only `ρ₀` is asked to have a finite integral over
`W`: when `ρ₁` has none, both sides are `0`. -/
theorem lintegral_sqrt_poissonConfigDensity_mul (μ : Measure S) [SigmaFinite μ] {W : Set S}
    [NullSingletonClass (μ.restrict W)] (hWm : MeasurableSet W) (hW : μ W ≠ ∞)
    {ρ₀ ρ₁ : S → ℝ≥0} (hρ₀ : Measurable ρ₀) (hρ₁ : Measurable ρ₁)
    (hρ₀W : ∫⁻ u in W, ρ₀ u ∂μ ≠ ∞) :
    ∫⁻ x, (poissonConfigDensity μ W ρ₀ x * poissonConfigDensity μ W ρ₁ x) ^ (1 / 2 : ℝ)
        ∂poissonConfigLaw μ W =
      expNeg ((1 / 2 : ℝ≥0∞) *
        ∫⁻ u in W, ENNReal.ofReal ((Real.sqrt (ρ₁ u) - Real.sqrt (ρ₀ u)) ^ 2) ∂μ) := by
  sorry

/-- **1.4** The Kullback–Leibler divergence of two Poisson laws on a window:
`∫_W (ρ₁ log (ρ₁ / ρ₀) - ρ₁ + ρ₀) dμ`. Only `ρ₁` is asked to have a finite integral over `W`:
when `ρ₀` has none, both sides are `∞`. -/
theorem klDiv_poissonConfigLaw (μ : Measure S) [SigmaFinite μ] {W : Set S}
    [NullSingletonClass (μ.restrict W)] (hWm : MeasurableSet W) {ρ₀ ρ₁ : S → ℝ≥0}
    (hρ₀ : Measurable ρ₀) (hρ₁ : Measurable ρ₁) (hpos : ∀ u ∈ W, 0 < ρ₀ u)
    (hρ₁W : ∫⁻ u in W, ρ₁ u ∂μ ≠ ∞) :
    klDiv (poissonConfigLaw (μ.withDensity fun u => (ρ₁ u : ℝ≥0∞)) W)
        (poissonConfigLaw (μ.withDensity fun u => (ρ₀ u : ℝ≥0∞)) W) =
      ∫⁻ u in W, ENNReal.ofReal
        ((ρ₁ u : ℝ) * Real.log ((ρ₁ u : ℝ) / ρ₀ u) - ρ₁ u + ρ₀ u) ∂μ := by
  sorry

/-- **1.5** The centred Poisson integral `∑_{u ∈ x} g u - ∫_W g dΛ` of a configuration. -/
def poissonIntegral (Λ : Measure S) (W : Set S) (g : S → 𝔼ₚ) (x : Finset S) : 𝔼ₚ :=
  ∑ u ∈ x, g u - ∫ u in W, g u ∂Λ

/-- **1.5** The central limit theorem for Poisson integrals in a triangular scheme: normalized
covariance and the Lindeberg condition give convergence to the standard Gaussian. The covariance
hypothesis puts each `f n` in `L²(Λ n|W n)`. -/
theorem tendstoInDistribution_poissonIntegral (Λ : ℕ → Measure S) [∀ n, SigmaFinite (Λ n)]
    (W : ℕ → Set S) [∀ n, NullSingletonClass ((Λ n).restrict (W n))]
    (hWm : ∀ n, MeasurableSet (W n)) (hW : ∀ n, Λ n (W n) ≠ ∞)
    [∀ n, IsProbabilityMeasure (poissonConfigLaw (Λ n) (W n))]
    (f : ℕ → S → 𝔼ₚ) (hfm : ∀ n, Measurable (f n))
    (hcov : ∀ n (v : 𝔼ₚ), ∫ u in W n, ⟪v, f n u⟫ ^ 2 ∂Λ n = ‖v‖ ^ 2)
    (hL : ∀ ε > 0, Tendsto (fun n => ∫⁻ u in W n ∩ {u | ε < ‖f n u‖}, ‖f n u‖ₑ ^ 2 ∂Λ n)
      atTop (𝓝 0)) :
    TendstoInDistribution (fun n => poissonIntegral (Λ n) (W n) (f n)) atTop id
      (fun n => poissonConfigLaw (Λ n) (W n)) (multivariateGaussian 0 1) := by
  sorry

/-- **1.6** Kakutani's dichotomy: an infinite product of laws `Qᵢ ≪ Pᵢ` is absolutely
continuous with respect to the product of the `Pᵢ` iff the partial products of the affinities
have a positive lower bound, and singular to it when they tend to `0`. -/
theorem infinitePi_absolutelyContinuous_iff {X : ℕ → Type*} [∀ i, MeasurableSpace (X i)]
    (P Q : ∀ i, Measure (X i)) [∀ i, IsProbabilityMeasure (P i)]
    [∀ i, IsProbabilityMeasure (Q i)] (hQP : ∀ i, Q i ≪ P i) :
    (Measure.infinitePi Q ≪ Measure.infinitePi P ↔
        ∃ c > 0, ∀ n, c ≤ ∏ i ∈ Finset.range n, hellingerAffinity (P i) (Q i)) ∧
      (Tendsto (fun n ↦ ∏ i ∈ Finset.range n, hellingerAffinity (P i) (Q i)) atTop (𝓝 0) →
        Measure.infinitePi Q ⟂ₘ Measure.infinitePi P) := by
  sorry

/-- **1.7** The Poisson dichotomy for σ-finite intensities: the Poisson law with intensity
`h · ν` is absolutely continuous with respect to the one with intensity `ν` iff
`∫ (√h - 1)² dν < ∞`, and singular to it otherwise. The density `h` may vanish, and `ν` may
have atoms. -/
theorem absolutelyContinuous_iff_of_isPoissonRandomMeasure {X : Type*} [MeasurableSpace X]
    (ν : Measure X) [SigmaFinite ν] {h : X → ℝ≥0} (hm : Measurable h)
    (L L' : Measure (Measure X)) [IsProbabilityMeasure L] [IsProbabilityMeasure L']
    (hL : IsPoissonRandomMeasure L id ν)
    (hL' : IsPoissonRandomMeasure L' id (ν.withDensity fun x => (h x : ℝ≥0∞))) :
    (L' ≪ L ↔ ∫⁻ x, ENNReal.ofReal ((Real.sqrt (h x) - 1) ^ 2) ∂ν < ∞) ∧
      (∫⁻ x, ENNReal.ofReal ((Real.sqrt (h x) - 1) ^ 2) ∂ν = ∞ → L' ⟂ₘ L) := by
  sorry

end Layer1

/-! ## Layer 2: local asymptotic normality and the maximum-likelihood estimator -/

section Layer2

variable {S : Type*} [MeasurableSpace S] {p : ℕ}

local notation "𝔼ₚ" => EuclideanSpace ℝ (Fin p)

/-- **2.1** A matrix acting on `𝔼ₚ`. -/
def mulVecE (A : Matrix (Fin p) (Fin p) ℝ) (v : 𝔼ₚ) : 𝔼ₚ :=
  WithLp.toLp 2 (A *ᵥ WithLp.ofLp v)

/-- **2.1** The Poisson experiment: the Poisson law on `W` with intensity `ρ ϑ · μ`. -/
def poissonExperiment (μ : Measure S) (W : Set S) (ρ : 𝔼ₚ → S → ℝ≥0) (ϑ : 𝔼ₚ) :
    Measure (Finset S) :=
  poissonConfigLaw (μ.withDensity fun u => (ρ ϑ u : ℝ≥0∞)) W

/-- **2.1** The Poisson log-likelihood against `poissonConfigLaw μ W`:
`∑_{u ∈ x} log ρ ϑ u - ∫_W (ρ ϑ - 1) dμ`. -/
def poissonLogLikelihood (μ : Measure S) (W : Set S) (ρ : 𝔼ₚ → S → ℝ≥0) (ϑ : 𝔼ₚ)
    (x : Finset S) : ℝ :=
  ∑ u ∈ x, Real.log (ρ ϑ u) - ∫ u in W, ((ρ ϑ u : ℝ) - 1) ∂μ

/-- **2.1** Kutoyants' derivative `Ψ̇(v, ϑ, x)`, the gradient in `v` of
`Ψ(v, ϑ, x) = 2 √(ρ v x / ρ ϑ x)`. At `v = ϑ` it is the score `∇ log ρ ϑ x`. -/
def psiDot (ρ : 𝔼ₚ → S → ℝ≥0) (v ϑ : 𝔼ₚ) (x : S) : 𝔼ₚ :=
  gradient (fun w => 2 * Real.sqrt ((ρ w x : ℝ) / ρ ϑ x)) v

/-- **2.1** The Fisher information matrix `I(ϑ) = ∫_W Ψ̇ Ψ̇ᵀ ρ ϑ dμ` of the Poisson experiment,
equal to `∫_W ∇ρ ∇ρᵀ / ρ dμ`. -/
def poissonFisherInformation (μ : Measure S) (W : Set S) (ρ : 𝔼ₚ → S → ℝ≥0) (ϑ : 𝔼ₚ) :
    Matrix (Fin p) (Fin p) ℝ :=
  fun i j => ∫ x in W, psiDot ρ ϑ ϑ x i * psiDot ρ ϑ ϑ x j * ρ ϑ x ∂μ

/-- **2.1** The log-likelihood is the logarithm of the density of §1.3. -/
theorem poissonConfigDensity_eq_exp_poissonLogLikelihood (μ : Measure S) {W : Set S}
    (hW : μ W ≠ ∞) (ρ : 𝔼ₚ → S → ℝ≥0) (ϑ : 𝔼ₚ) (hm : Measurable (ρ ϑ))
    (hpos : ∀ u, 0 < ρ ϑ u) (hρW : ∫⁻ u in W, ρ ϑ u ∂μ ≠ ∞) (x : Finset S) :
    poissonConfigDensity μ W (ρ ϑ) x =
      ENNReal.ofReal (Real.exp (poissonLogLikelihood μ W ρ ϑ x)) := by
  sorry

/-- **2.2** The covariance matrix `⟨q, qᵀ⟩` of a vector function under `Λ`. -/
def scoreCovariance (Λ : Measure S) (q : S → 𝔼ₚ) : Matrix (Fin p) (Fin p) ℝ :=
  fun i j => ∫ x, q x i * q x j ∂Λ

/-- **2.2** The intensity measure `ρ ϑ · μ` restricted to `W`. -/
def intensityOn (μ : Measure S) (W : Set S) (ρ : 𝔼ₚ → S → ℝ≥0) (ϑ : 𝔼ₚ) : Measure S :=
  (μ.withDensity fun u => (ρ ϑ u : ℝ≥0∞)).restrict W

/-- **2.2** Kutoyants' conditions A1–A3 at `ϑ`, with normalizing matrices
`φₙ = Qₙ^{-1/2}` for `Qₙ = ⟨qₙ, qₙᵀ⟩`. -/
structure KutoyantsLANConditions (μ : ℕ → Measure S) (W : ℕ → Set S)
    (ρ : ℕ → 𝔼ₚ → S → ℝ≥0) (ϑ : 𝔼ₚ) (q : ℕ → S → 𝔼ₚ) : Prop where
  measurableSet : ∀ n, MeasurableSet (W n)
  measurable : ∀ n θ, Measurable (ρ n θ)
  /-- A1: the intensity measures are equivalent. -/
  pos : ∀ n θ x, 0 < ρ n θ x
  finite : ∀ n θ, ∫⁻ x in W n, ρ n θ x ∂μ n ≠ ∞
  /-- A2: `qₙ ∈ L₂` (hence `qₙ ∈ L₁`, the intensity measure being finite), `Qₙ` positive
  definite, and the Lindeberg condition (2.5). -/
  measurable_q : ∀ n, Measurable (q n)
  memLp_q : ∀ n, MemLp (q n) 2 (intensityOn (μ n) (W n) (ρ n) ϑ)
  posDef : ∀ n, (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ) (q n)).PosDef
  lindeberg : ∀ ε > 0, Tendsto (fun n => ∫⁻ x in {x | ε < ‖mulVecE
      (CFC.sqrt (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ) (q n))⁻¹) (q n x)‖},
      ‖mulVecE (CFC.sqrt (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ) (q n))⁻¹)
        (q n x)‖ₑ ^ 2 ∂intensityOn (μ n) (W n) (ρ n) ϑ) atTop (𝓝 0)
  /-- A3, (2.6). -/
  log_sq : ∀ u : 𝔼ₚ, Tendsto (fun n => ∫⁻ x, ENNReal.ofReal ((Real.log
      ((ρ n (ϑ + mulVecE (CFC.sqrt (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ)
        (q n))⁻¹) u) x : ℝ) / ρ n ϑ x) -
      ⟪u, mulVecE (CFC.sqrt (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ) (q n))⁻¹)
        (q n x)⟫) ^ 2) ∂intensityOn (μ n) (W n) (ρ n) ϑ) atTop (𝓝 0)
  /-- A3, (2.7), with the integrand integrable. -/
  quadratic : ∀ u : 𝔼ₚ,
    let s : ℕ → S → ℝ := fun n x =>
      (ρ n (ϑ + mulVecE (CFC.sqrt (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ)
        (q n))⁻¹) u) x : ℝ) / ρ n ϑ x
    let r : ℕ → S → ℝ := fun n x =>
      ⟪u, mulVecE (CFC.sqrt (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ) (q n))⁻¹)
        (q n x)⟫
    (∀ n, Integrable (fun x => s n x - 1 - Real.log (s n x) - (r n x) ^ 2 / 2)
      (intensityOn (μ n) (W n) (ρ n) ϑ)) ∧
    Tendsto (fun n => ∫ x, (s n x - 1 - Real.log (s n x) - (r n x) ^ 2 / 2)
      ∂intensityOn (μ n) (W n) (ρ n) ϑ) atTop (𝓝 0)

/-- **2.2** Kutoyants' LAN theorem: under A1–A3 the Poisson experiments, localized at `ϑ` with
the normalizing matrices `φₙ = Qₙ^{-1/2}`, are locally asymptotically normal with identity
information and central sequence `φₙ ∫ qₙ d(X - Λ)`. -/
theorem isLocallyAsymptoticallyNormal_poissonExperiment (μ : ℕ → Measure S)
    [∀ n, SigmaFinite (μ n)] (W : ℕ → Set S) [∀ n, NullSingletonClass ((μ n).restrict (W n))]
    (ρ : ℕ → 𝔼ₚ → S → ℝ≥0) (ϑ : 𝔼ₚ) (q : ℕ → S → 𝔼ₚ)
    [∀ n θ, IsProbabilityMeasure (poissonExperiment (μ n) (W n) (ρ n) θ)]
    (hA : KutoyantsLANConditions μ W ρ ϑ q) :
    IsLocallyAsymptoticallyNormal
      (fun n u => poissonExperiment (μ n) (W n) (ρ n)
        (ϑ + mulVecE (CFC.sqrt (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ) (q n))⁻¹) u))
      1
      (fun n => poissonIntegral (intensityOn (μ n) (W n) (ρ n) ϑ) (W n) fun x =>
        mulVecE (CFC.sqrt (scoreCovariance (intensityOn (μ n) (W n) (ρ n) ϑ) (q n))⁻¹)
          (q n x)) := by
  sorry

/-- **2.4** The operator norm of a matrix on `𝔼ₚ`, in `ℝ≥0∞`. -/
def opNormₑ (A : Matrix (Fin p) (Fin p) ℝ) : ℝ≥0∞ :=
  ‖Matrix.toEuclideanCLM (𝕜 := ℝ) A‖ₑ

/-- **2.4** Kutoyants' normalizing matrix `φₙ(ϑ) = Iₙ(ϑ)^{-1/2}`. -/
def kutoyantsRate (μ : Measure S) (W : Set S) (ρ : 𝔼ₚ → S → ℝ≥0) (ϑ : 𝔼ₚ) :
    Matrix (Fin p) (Fin p) ℝ :=
  CFC.sqrt (poissonFisherInformation μ W ρ ϑ)⁻¹

/-- **2.4** `T` is a maximum-likelihood estimator on the closure of `Θ`. -/
def IsPoissonMLE (μ : Measure S) (W : Set S) (ρ : 𝔼ₚ → S → ℝ≥0) (Θ : Set 𝔼ₚ)
    (T : Finset S → 𝔼ₚ) : Prop :=
  Measurable T ∧ ∀ x, T x ∈ closure Θ ∧
    ∀ θ ∈ closure Θ, poissonLogLikelihood μ W ρ θ x ≤ poissonLogLikelihood μ W ρ (T x) x

/-- **2.4** Kutoyants' regularity conditions B1–B5 on an open bounded parameter set `Θ`. The
weighted norms are `‖g‖²_ϑ = ∫_W |g|² ρ ϑ dμ`; `Ψ̇` is `psiDot`. -/
structure KutoyantsMLEConditions (μ : ℕ → Measure S) (W : ℕ → Set S)
    (ρ : ℕ → 𝔼ₚ → S → ℝ≥0) (Θ : Set 𝔼ₚ) : Prop where
  isOpen : IsOpen Θ
  isBounded : Bornology.IsBounded Θ
  measurableSet : ∀ n, MeasurableSet (W n)
  /-- B1: equivalent finite intensity measures. -/
  measurable : ∀ n θ, Measurable (ρ n θ)
  pos : ∀ n θ x, 0 < ρ n θ x
  finite : ∀ n θ, ∫⁻ x in W n, ρ n θ x ∂μ n ≠ ∞
  /-- B2: continuous differentiability, `Ψ̇ ∈ L₃`, positive information, (2.14) and (2.15). -/
  contDiffOn : ∀ n x, ContDiffOn ℝ 1 (fun v => (ρ n v x : ℝ)) Θ
  psiDot_L3 : ∀ n, ∀ θ ∈ Θ, ∫⁻ x in W n, ‖psiDot (ρ n) θ θ x‖ₑ ^ 3 * ρ n θ x ∂μ n < ∞
  posDef : ∀ n, ∀ θ ∈ Θ, (poissonFisherInformation (μ n) (W n) (ρ n) θ).PosDef
  inv_tendsto : Tendsto (fun n => ⨆ θ ∈ Θ,
    opNormₑ (poissonFisherInformation (μ n) (W n) (ρ n) θ)⁻¹) atTop (𝓝 0)
  rate_ratio : ∃ C₀ : ℝ≥0, ∀ n, ∀ θ₁ ∈ Θ, ∀ θ₂ ∈ Θ,
    opNormₑ (kutoyantsRate (μ n) (W n) (ρ n) θ₁ * (kutoyantsRate (μ n) (W n) (ρ n) θ₂)⁻¹) <
      C₀
  /-- B3 and B4: (2.16), (2.17) and (2.18), with one sequence `λₙ → ∞` and one exponent
  `μ > 0` for every compact `K ⊆ Θ`. -/
  smooth_separated : ∃ L : ℕ → ℝ, Tendsto L atTop atTop ∧ ∃ m > (0 : ℝ), ∀ K ⊆ Θ, IsCompact K →
    Tendsto (fun n => ENNReal.ofReal (L n) * ⨆ θ ∈ K, ⨆ θ₁ ∈ K,
      ∫⁻ x in W n, ‖mulVecE (kutoyantsRate (μ n) (W n) (ρ n) θ)
        (psiDot (ρ n) θ₁ θ₁ x)‖ₑ ^ 3 * ρ n θ x ∂μ n) atTop (𝓝 0) ∧
    Tendsto (fun n => ⨆ θ ∈ K, ⨆ (u : 𝔼ₚ) (_ : ‖u‖ < L n)
      (_ : θ + mulVecE (kutoyantsRate (μ n) (W n) (ρ n) θ) u ∈ Θ),
      ∫⁻ x in W n, ‖mulVecE (kutoyantsRate (μ n) (W n) (ρ n) θ)
        (psiDot (ρ n) (θ + mulVecE (kutoyantsRate (μ n) (W n) (ρ n) θ) u)
          (θ + mulVecE (kutoyantsRate (μ n) (W n) (ρ n) θ) u) x -
         psiDot (ρ n) θ θ x)‖ₑ ^ 2 * ρ n θ x ∂μ n) atTop (𝓝 0) ∧
    0 < liminf (fun n => ⨅ θ ∈ K, ⨅ (u : 𝔼ₚ) (_ : L n < ‖u‖)
      (_ : θ + mulVecE (kutoyantsRate (μ n) (W n) (ρ n) θ) u ∈ Θ),
      opNormₑ (kutoyantsRate (μ n) (W n) (ρ n) θ) ^ m *
        (∫⁻ x in W n, ENNReal.ofReal ((2 * Real.sqrt
          ((ρ n (θ + mulVecE (kutoyantsRate (μ n) (W n) (ρ n) θ) u) x : ℝ) / ρ n θ x) - 2)
            ^ 2) * ρ n θ x ∂μ n) ^ (1 / 2 : ℝ)) atTop
  /-- B5: (2.19), for some integer `m > p / 2`. -/
  moments : ∃ m : ℕ, (p : ℝ) / 2 < m ∧ (⨆ n, ⨆ θ ∈ Θ, ⨆ θ₁ ∈ Θ, ∫⁻ x in W n,
    ‖mulVecE (kutoyantsRate (μ n) (W n) (ρ n) θ) (psiDot (ρ n) θ₁ θ₁ x)‖ₑ ^ (2 * m) *
      ρ n θ x ∂μ n) < ∞

/-- **2.4** Kutoyants' theorem on the maximum-likelihood estimator: under B1–B5, at every
`ϑ ∈ Θ`, the estimator is consistent, `φₙ(ϑ)⁻¹ (ϑ̂ₙ - ϑ)` is asymptotically standard normal, and
all its moments converge to those of the standard Gaussian. -/
theorem poissonMLE_asymptotics (μ : ℕ → Measure S) [∀ n, SigmaFinite (μ n)]
    (W : ℕ → Set S) [∀ n, NullSingletonClass ((μ n).restrict (W n))] (ρ : ℕ → 𝔼ₚ → S → ℝ≥0)
    (Θ : Set 𝔼ₚ)
    [∀ n θ, IsProbabilityMeasure (poissonExperiment (μ n) (W n) (ρ n) θ)]
    (hB : KutoyantsMLEConditions μ W ρ Θ) (T : ℕ → Finset S → 𝔼ₚ)
    (hT : ∀ n, IsPoissonMLE (μ n) (W n) (ρ n) Θ (T n)) {ϑ : 𝔼ₚ} (hϑ : ϑ ∈ Θ) :
    TendstoInProbability (fun n => poissonExperiment (μ n) (W n) (ρ n) ϑ) T atTop ϑ ∧
      TendstoInDistribution (fun n x =>
          mulVecE (CFC.sqrt (poissonFisherInformation (μ n) (W n) (ρ n) ϑ)) (T n x - ϑ))
        atTop id (fun n => poissonExperiment (μ n) (W n) (ρ n) ϑ) (multivariateGaussian 0 1) ∧
      ∀ r : ℝ, 0 < r → Tendsto (fun n => ∫⁻ x,
          ‖mulVecE (CFC.sqrt (poissonFisherInformation (μ n) (W n) (ρ n) ϑ)) (T n x - ϑ)‖ₑ ^ r
          ∂poissonExperiment (μ n) (W n) (ρ n) ϑ) atTop
        (𝓝 (∫⁻ z, ‖z‖ₑ ^ r ∂(multivariateGaussian (0 : 𝔼ₚ) 1))) := by
  sorry

end Layer2

section Layer2Examples

local notation "𝔼₁" => EuclideanSpace ℝ (Fin 1)

/-- **2.5** A linear trend `ρ ϑ x = ϑ x + a` on the half-line, observed on `[0, n]`: the
Fisher information grows like `n² / (2ϑ)`. -/
theorem tendsto_poissonFisherInformation_linearTrend {a : ℝ} (ha : 0 < a) {ϑ : 𝔼₁}
    (hϑ : 0 < ϑ 0) :
    Tendsto (fun n : ℕ => poissonFisherInformation volume (Set.Icc (0 : ℝ) n)
        (fun θ x => Real.toNNReal (θ 0 * x + a)) ϑ 0 0 / (n : ℝ) ^ 2) atTop
      (𝓝 (1 / (2 * ϑ 0))) := by
  sorry

end Layer2Examples

/-! ## Layer 3: temporal point processes and their compensators -/

section Layer3

/-- **3.1** Temporal marked point measures: marked point measures on `ℝ≥0 × E` with no mass at
time zero. Copied from the open PointProcesses proposal, Layer 10, unchanged, with the instances
below. -/
def TemporalPointMeasure (E : Type*) [MeasurableSpace E] :=
  {μ : MarkedPointMeasure ℝ≥0 E // (μ.1 : Measure (ℝ≥0 × E)) ({0} ×ˢ Set.univ) = 0}

variable {E : Type*} [MeasurableSpace E]

instance : MeasurableSpace (MarkedLocallyFiniteMeasure ℝ≥0 E) := Subtype.instMeasurableSpace
instance : MeasurableSpace (MarkedPointMeasure ℝ≥0 E) := Subtype.instMeasurableSpace
instance : MeasurableSpace (TemporalPointMeasure E) := Subtype.instMeasurableSpace

instance : CoeOut (TemporalPointMeasure E) (Measure (ℝ≥0 × E)) := ⟨fun N => N.1.1⟩
instance : CoeOut (MarkedLocallyFiniteMeasure ℝ≥0 E) (Measure (ℝ≥0 × E)) := ⟨Subtype.val⟩

/-- **3.1** The ground process has no two occurrences at the same time. Copied from the open
PointProcesses proposal, Layer 10, unchanged. -/
def TemporalPointMeasure.IsTimeSimple (N : TemporalPointMeasure E) : Prop :=
  ∀ t, (N : Measure (ℝ≥0 × E)) ({t} ×ˢ Set.univ) ≤ 1

/-- **3.1** The past of a temporal point measure up to time `t`. -/
def pastRestrict (t : ℝ≥0) (ω : TemporalPointMeasure E) : Measure (ℝ≥0 × E) :=
  (ω : Measure (ℝ≥0 × E)).restrict (Set.Iic t ×ˢ Set.univ)

/-- **3.1** `𝓕` is the internal history of the canonical process. -/
def IsInternalHistory
    (𝓕 : Filtration ℝ≥0 (inferInstance : MeasurableSpace (TemporalPointMeasure E))) : Prop :=
  ∀ t, 𝓕 t = MeasurableSpace.comap (pastRestrict t) inferInstance

variable {Ω : Type*} [mΩ : MeasurableSpace Ω]

/-- **3.2** A marked predictable integrand: measurable for the product of the predictable
σ-algebra with the mark σ-algebra. Copied from the open PointProcesses proposal, Layer 10,
unchanged. -/
def IsPredictableIntegrand {β : Type*} [MeasurableSpace β] (𝓕 : Filtration ℝ≥0 mΩ)
    (H : ℝ≥0 × Ω × E → β) : Prop :=
  Measurable[(𝓕.predictable).prod inferInstance] fun q : (ℝ≥0 × Ω) × E => H (q.1.1, q.1.2, q.2)

/-- **3.2** `A` is a compensator of `N` in `𝓕`: `N` is adapted, `A` is a predictable random
marked measure, and `𝔼 ∫ H dN = 𝔼 ∫ H dA` for every nonnegative predictable `H`. Copied from
the open PointProcesses proposal, Layer 10, unchanged. -/
def IsCompensator (P : Measure Ω) (𝓕 : Filtration ℝ≥0 mΩ) (N : Ω → TemporalPointMeasure E)
    (A : Ω → MarkedLocallyFiniteMeasure ℝ≥0 E) : Prop :=
  (∀ t, Measurable[𝓕 t] fun ω => (N ω : Measure (ℝ≥0 × E)).restrict (Set.Iic t ×ˢ Set.univ)) ∧
    Measurable A ∧
    (∀ B : Set E, MeasurableSet B →
      Measurable[𝓕.predictable] fun p : ℝ≥0 × Ω =>
        (A p.2 : Measure (ℝ≥0 × E)) (Set.Ioc 0 p.1 ×ˢ B)) ∧
    ∀ H : ℝ≥0 × Ω × E → ℝ≥0∞, IsPredictableIntegrand 𝓕 H →
      ∫⁻ ω, ∫⁻ p, H (p.1, ω, p.2) ∂(N ω : Measure (ℝ≥0 × E)) ∂P =
        ∫⁻ ω, ∫⁻ p, H (p.1, ω, p.2) ∂(A ω : Measure (ℝ≥0 × E)) ∂P

/-- **3.2** `N` has stochastic intensity `lam` relative to the reference measure `Q` in `𝓕`.
Copied from the open PointProcesses proposal, Layer 10, unchanged. -/
def HasStochasticIntensity (P : Measure Ω) (𝓕 : Filtration ℝ≥0 mΩ)
    (N : Ω → TemporalPointMeasure E) (Q : Measure E) [SigmaFinite Q]
    (lam : ℝ≥0 × Ω × E → ℝ≥0∞) : Prop :=
  IsPredictableIntegrand 𝓕 lam ∧
    ∃ A : Ω → MarkedLocallyFiniteMeasure ℝ≥0 E, IsCompensator P 𝓕 N A ∧
      ∀ᵐ ω ∂P, (A ω : Measure (ℝ≥0 × E)) =
        (nnvolume.prod Q).withDensity fun p => lam (p.1, ω, p.2)

/-- **3.2** Two compensators of the same process agree almost surely, as measures. Copied from
the open PointProcesses proposal, Layer 10, with `P` implicit instead of explicit and without
its `[Nonempty E]`. -/
theorem IsCompensator.ae_eq [StandardBorelSpace E] {P : Measure Ω} [IsProbabilityMeasure P]
    {𝓕 : Filtration ℝ≥0 mΩ} {N : Ω → TemporalPointMeasure E}
    {A A' : Ω → MarkedLocallyFiniteMeasure ℝ≥0 E} (h : IsCompensator P 𝓕 N A)
    (h' : IsCompensator P 𝓕 N A') :
    ∀ᵐ ω ∂P, A ω = A' ω := by
  sorry

/-- **3.2** Two stochastic intensities of the same process agree `dt P(dω) Q(dz)`-almost
everywhere. Copied from the open PointProcesses proposal, Layer 10, with `P` implicit instead of
explicit and without its `[Nonempty E]`. -/
theorem HasStochasticIntensity.ae_eq [StandardBorelSpace E] {P : Measure Ω}
    [IsProbabilityMeasure P] {𝓕 : Filtration ℝ≥0 mΩ} {N : Ω → TemporalPointMeasure E}
    {Q : Measure E} [SigmaFinite Q] {lam lam' : ℝ≥0 × Ω × E → ℝ≥0∞}
    (h : HasStochasticIntensity P 𝓕 N Q lam) (h' : HasStochasticIntensity P 𝓕 N Q lam') :
    ∀ᵐ q ∂(nnvolume.prod (P.prod Q)), lam (q.1, q.2.1, q.2.2) = lam' (q.1, q.2.1, q.2.2) := by
  sorry

/-- **3.3** The compensated pathwise integral `∫_{(0,t]} H dN - ∫_{(0,t]} H dA` of a predictable
integrand with `𝔼 ∫_{(0,t]} |H| dA < ∞` for every `t` is a martingale. Copied from the open
PointProcesses proposal, Layer 10, with `P` implicit instead of explicit and without its
`[StandardBorelSpace E] [Nonempty E]`. -/
theorem martingale_compensated_integral {P : Measure Ω} [IsProbabilityMeasure P]
    {𝓕 : Filtration ℝ≥0 mΩ} {N : Ω → TemporalPointMeasure E}
    {A : Ω → MarkedLocallyFiniteMeasure ℝ≥0 E} (h : IsCompensator P 𝓕 N A)
    {H : ℝ≥0 × Ω × E → ℝ} (hH : IsPredictableIntegrand 𝓕 H)
    (hint : ∀ t, ∫⁻ ω, ∫⁻ p in Set.Ioc 0 t ×ˢ Set.univ, ‖H (p.1, ω, p.2)‖ₑ
      ∂(A ω : Measure (ℝ≥0 × E)) ∂P < ∞) :
    Martingale (fun t ω =>
      (∫ p in Set.Ioc 0 t ×ˢ Set.univ, H (p.1, ω, p.2) ∂(N ω : Measure (ℝ≥0 × E))) -
        ∫ p in Set.Ioc 0 t ×ˢ Set.univ, H (p.1, ω, p.2) ∂(A ω : Measure (ℝ≥0 × E))) 𝓕 P := by
  sorry

/-- **3.4** Under the unit-rate marked Poisson law the canonical process has intensity `1`
relative to `Q` in its internal history. -/
theorem hasStochasticIntensity_one_of_isPoissonRandomMeasure [StandardBorelSpace E]
    (P₀ : Measure (TemporalPointMeasure E)) [IsProbabilityMeasure P₀]
    (Q : Measure E) [IsProbabilityMeasure Q]
    (𝓕 : Filtration ℝ≥0 (inferInstance : MeasurableSpace (TemporalPointMeasure E)))
    (hP₀ : IsPoissonRandomMeasure P₀ (fun ω => (ω : Measure (ℝ≥0 × E))) (nnvolume.prod Q))
    (h𝓕 : IsInternalHistory 𝓕) :
    HasStochasticIntensity P₀ 𝓕 id Q fun _ => 1 := by
  sorry

end Layer3

/-! ## Layer 4: counting-process likelihood, Girsanov and Jacod -/

section Layer4

variable {E : Type*} [MeasurableSpace E] [StandardBorelSpace E]

/-- **4.1** Jacod's likelihood on `(0, T]` against the unit-rate marked Poisson law, in `ℝ≥0∞`:
`exp (∫ log λ dN) · exp (-∫∫ λ ds Q(dz)) · exp (∫∫ 1 ds Q(dz))`, the product of `λ` over the
events in `(0, T] × E` times `exp (-∫∫ (λ - 1) ds Q(dz))`. It is `0` on paths where
`∫∫ λ ds Q(dz) = ∞`. -/
def jacodLikelihood (Q : Measure E) (lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0)
    (T : ℝ≥0) (ω : TemporalPointMeasure E) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (∫ q in Set.Ioc 0 T ×ˢ Set.univ, Real.log (lam (q.1, ω, q.2))
      ∂(ω : Measure (ℝ≥0 × E)))) *
    expNeg (∫⁻ q in Set.Ioc 0 T ×ˢ Set.univ, lam (q.1, ω, q.2) ∂(nnvolume.prod Q)) *
    ENNReal.ofReal (Real.exp ((nnvolume.prod Q) (Set.Ioc 0 T ×ˢ Set.univ)).toReal)

/-- **4.1** The intensity `λ` on `(0, T]` and `1` afterwards. -/
def stoppedIntensity (lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0) (T : ℝ≥0)
    (q : ℝ≥0 × TemporalPointMeasure E × E) : ℝ≥0∞ :=
  if q.1 ≤ T then lam q else 1

variable (P₀ : Measure (TemporalPointMeasure E)) [IsProbabilityMeasure P₀]
  (Q : Measure E) [IsProbabilityMeasure Q]
  (𝓕 : Filtration ℝ≥0 (inferInstance : MeasurableSpace (TemporalPointMeasure E)))

/-- **4.2** The likelihood process is a nonnegative supermartingale under the unit-rate
Poisson law, for every positive predictable intensity that is locally integrable along every
path. -/
theorem supermartingale_jacodLikelihood
    (hP₀ : IsPoissonRandomMeasure P₀ (fun ω => (ω : Measure (ℝ≥0 × E))) (nnvolume.prod Q))
    (h𝓕 : IsInternalHistory 𝓕) {lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0}
    (hpred : IsPredictableIntegrand 𝓕 lam) (hpos : ∀ q, 0 < lam q)
    (hloc : ∀ ω t, ∫⁻ q in Set.Ioc 0 t ×ˢ Set.univ, lam (q.1, ω, q.2) ∂(nnvolume.prod Q) < ∞) :
    Supermartingale (fun t ω => (jacodLikelihood Q lam t ω).toReal) 𝓕 P₀ := by
  sorry

/-- **4.2** A deterministic locally integrable bound on the intensity makes the likelihood
process a martingale of mean one: it dominates the likelihood on `[0, t]` by an integrable
variable. -/
theorem martingale_jacodLikelihood
    (hP₀ : IsPoissonRandomMeasure P₀ (fun ω => (ω : Measure (ℝ≥0 × E))) (nnvolume.prod Q))
    (h𝓕 : IsInternalHistory 𝓕) {lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0}
    (hpred : IsPredictableIntegrand 𝓕 lam) (hpos : ∀ q, 0 < lam q) {K : ℝ≥0 → ℝ≥0}
    (hK : ∀ t, ∫⁻ s in Set.Ioc 0 t, K s ∂nnvolume < ∞) (hbound : ∀ q, lam q ≤ K q.1) :
    Martingale (fun t ω => (jacodLikelihood Q lam t ω).toReal) 𝓕 P₀ ∧
      ∀ T, ∫⁻ ω, jacodLikelihood Q lam T ω ∂P₀ = 1 := by
  sorry

/-- **4.3** Girsanov's theorem for point processes: if the likelihood has mean one, then under
the tilted law the canonical process has intensity `λ` on `(0, T]` and `1` afterwards. -/
theorem hasStochasticIntensity_withDensity_jacodLikelihood
    (hP₀ : IsPoissonRandomMeasure P₀ (fun ω => (ω : Measure (ℝ≥0 × E))) (nnvolume.prod Q))
    (h𝓕 : IsInternalHistory 𝓕) {lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0}
    (hpred : IsPredictableIntegrand 𝓕 lam) (hpos : ∀ q, 0 < lam q)
    (hloc : ∀ ω t, ∫⁻ q in Set.Ioc 0 t ×ˢ Set.univ, lam (q.1, ω, q.2) ∂(nnvolume.prod Q) < ∞)
    {T : ℝ≥0} (hL : ∫⁻ ω, jacodLikelihood Q lam T ω ∂P₀ = 1) :
    HasStochasticIntensity (P₀.withDensity (jacodLikelihood Q lam T)) 𝓕 id Q
      (stoppedIntensity lam T) := by
  sorry

/-- **4.4** Jacod's formula: a time-simple law with positive internal intensity `λ` has density
`jacodLikelihood Q λ T` against the unit-rate Poisson law on the history up to `T`. -/
theorem eq_setLIntegral_jacodLikelihood
    (hP₀ : IsPoissonRandomMeasure P₀ (fun ω => (ω : Measure (ℝ≥0 × E))) (nnvolume.prod Q))
    (h𝓕 : IsInternalHistory 𝓕) (P : Measure (TemporalPointMeasure E)) [IsProbabilityMeasure P]
    (hs : ∀ᵐ ω ∂P, ω.IsTimeSimple) {lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0}
    (hpos : ∀ q, 0 < lam q)
    (hlam : HasStochasticIntensity P 𝓕 id Q fun q => (lam q : ℝ≥0∞)) (T : ℝ≥0)
    {A : Set (TemporalPointMeasure E)} (hA : MeasurableSet[𝓕 T] A) :
    P A = ∫⁻ ω in A, jacodLikelihood Q lam T ω ∂P₀ := by
  sorry

/-- **4.4** A time-simple law is determined by its internal intensity, which may vanish. -/
theorem eq_of_hasStochasticIntensity (h𝓕 : IsInternalHistory 𝓕)
    (P P' : Measure (TemporalPointMeasure E)) [IsProbabilityMeasure P]
    [IsProbabilityMeasure P'] (hs : ∀ᵐ ω ∂P, ω.IsTimeSimple) (hs' : ∀ᵐ ω ∂P', ω.IsTimeSimple)
    {lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0∞} (hlam : HasStochasticIntensity P 𝓕 id Q lam)
    (hlam' : HasStochasticIntensity P' 𝓕 id Q lam) :
    P = P' := by
  sorry

/-- **4.4** Watanabe's characterization in the internal history: a time-simple law under which
the canonical process has intensity `1` relative to `Q` is the unit-rate marked Poisson law. -/
theorem eq_of_hasStochasticIntensity_one
    (hP₀ : IsPoissonRandomMeasure P₀ (fun ω => (ω : Measure (ℝ≥0 × E))) (nnvolume.prod Q))
    (h𝓕 : IsInternalHistory 𝓕) (P : Measure (TemporalPointMeasure E)) [IsProbabilityMeasure P]
    (hs : ∀ᵐ ω ∂P, ω.IsTimeSimple) (hlam : HasStochasticIntensity P 𝓕 id Q fun _ => 1) :
    P = P₀ := by
  sorry

/-- **4.5** A bounded predictable intensity defines a point process on `(0, T]`: the tilted law
`P₀.withDensity (jacodLikelihood Q λ T)` is a probability measure, it has intensity `λ` on
`(0, T]` and `1` afterwards, and it is the only time-simple law with that intensity. -/
theorem existsUnique_law_of_bounded_intensity
    (hP₀ : IsPoissonRandomMeasure P₀ (fun ω => (ω : Measure (ℝ≥0 × E))) (nnvolume.prod Q))
    (h𝓕 : IsInternalHistory 𝓕) {lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0}
    (hpred : IsPredictableIntegrand 𝓕 lam) {c C : ℝ≥0} (hc : 0 < c)
    (hbound : ∀ q, c ≤ lam q ∧ lam q ≤ C) (T : ℝ≥0) :
    ∫⁻ ω, jacodLikelihood Q lam T ω ∂P₀ = 1 ∧
      HasStochasticIntensity (P₀.withDensity (jacodLikelihood Q lam T)) 𝓕 id Q
        (stoppedIntensity lam T) ∧
      ∀ P' : Measure (TemporalPointMeasure E), IsProbabilityMeasure P' →
        (∀ᵐ ω ∂P', ω.IsTimeSimple) → HasStochasticIntensity P' 𝓕 id Q (stoppedIntensity lam T) →
          P' = P₀.withDensity (jacodLikelihood Q lam T) := by
  sorry

end Layer4

/-! ## Layer 5: self-exciting intensities -/

section Layer5

variable {E : Type*} [MeasurableSpace E]

/-- **5.1** The linear Hawkes intensity `ν + ∫_{[0, t)} h (t - s) N(ds × E)` on the canonical
temporal space. -/
def temporalHawkesIntensity (ν : ℝ≥0) (h : ℝ≥0 → ℝ≥0) (ω : TemporalPointMeasure E) (t : ℝ≥0) :
    ℝ≥0∞ :=
  ν + ∫⁻ q in Set.Iio t ×ˢ Set.univ, (h (t - q.1) : ℝ≥0∞) ∂(ω : Measure (ℝ≥0 × E))

/-- **5.1** The Hawkes compensator in closed form:
`∫_0^T λ(t) dt = ν T + ∫_{(0, T]} H(T - s) N(ds × E)` with `H(r) = ∫_0^r h`. -/
theorem lintegral_temporalHawkesIntensity (ν : ℝ≥0) {h : ℝ≥0 → ℝ≥0} (hm : Measurable h)
    (ω : TemporalPointMeasure E) (T : ℝ≥0) :
    ∫⁻ t in Set.Ioc 0 T, temporalHawkesIntensity ν h ω t ∂nnvolume =
      ν * T + ∫⁻ q in Set.Ioc 0 T ×ˢ Set.univ,
        ∫⁻ s in Set.Ioc 0 (T - q.1), (h s : ℝ≥0∞) ∂nnvolume ∂(ω : Measure (ℝ≥0 × E)) := by
  sorry

end Layer5

-- Mathlib names cited in the README

#check @MeasureTheory.Measure.infinitePi
#check @InformationTheory.klDiv
#check @ProbabilityTheory.multivariateGaussian
#check @MeasureTheory.TendstoInDistribution
#check @gradient
#check @CFC.sqrt
#check @Matrix.PosDef
#check @MeasureTheory.Martingale
#check @MeasureTheory.Supermartingale
#check @MeasureTheory.Filtration.predictable
#check @MeasureTheory.Measure.rnDeriv
#check @MeasureTheory.Measure.MutuallySingular
#check @ProbabilityTheory.poissonMeasure
#check @MeasureTheory.NullSingletonClass
#check @Finset.instMeasurableSpace

end TauCetiRoadmap.PointProcessLikelihood
