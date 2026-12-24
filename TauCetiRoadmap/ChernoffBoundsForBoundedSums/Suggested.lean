import Mathlib
import TauCeti.InformationTheory.KullbackLeibler.Bernoulli
import TauCeti.Probability.PopulationSampling.Finite

/-!
# Chernoff bounds for sums of bounded variables: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need; every definition has a real body. Every headline theorem of the README
is statable at the pins and is stated here: the multiplicative Chernoff bounds in their exact
(relative-entropy-of-Poisson) and simplified forms, Hoeffding's relative-entropy bound,
the Panconesi–Srinivasan extension to negatively dependent variables, Hoeffding's comparison of
sampling without and with replacement, and the set-balancing bound.

"With probability at least `1 - η`" is stated as: the set where the bound fails has
`μ.real`-measure at most `η`. Random variables are real functions on a measurable space `Ω`
with a measure `μ`; independence is Mathlib's `iIndepFun`, which forces `μ` to be a probability
measure. The Poisson moment predicates carry the integrability of the exponential moments, so the
tail bounds need no separate measurability hypothesis. The binary relative entropy is Tau Ceti's
`TauCeti.klBin`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory InformationTheory

namespace TauCetiRoadmap.ChernoffBoundsForBoundedSums

variable {Ω : Type*} [MeasurableSpace Ω]

/-! ## Conventions -/

/-- Conventions. `S` has an upper Poisson moment bound with parameter `m` under `μ`: for every
`t ≥ 0`, `exp (t S)` is integrable and `E exp (t S) ≤ exp (m (eᵗ - 1))`, the moment generating
function of the Poisson law with mean `m`. -/
def HasPoissonUpperMGF (S : Ω → ℝ) (m : ℝ) (μ : Measure Ω) : Prop :=
  ∀ t : ℝ, 0 ≤ t →
    Integrable (fun ω ↦ Real.exp (t * S ω)) μ ∧ mgf S μ t ≤ Real.exp (m * (Real.exp t - 1))

/-- Conventions. The lower Poisson moment bound: the same inequality for every `t ≤ 0`. -/
def HasPoissonLowerMGF (S : Ω → ℝ) (m : ℝ) (μ : Measure Ω) : Prop :=
  ∀ t : ℝ, t ≤ 0 →
    Integrable (fun ω ↦ Real.exp (t * S ω)) μ ∧ mgf S μ t ≤ Real.exp (m * (Real.exp t - 1))

/-! ## Layer 1: moment generating functions of bounded sums -/

/-- 1.1 For independent variables `Xᵢ`, `i ∈ s`, with values in `[0, 1]` almost surely and means
`pᵢ`, every exponential moment of `S = ∑ Xᵢ` is finite and `E exp (t S) ≤ ∏ (1 + pᵢ (eᵗ - 1))`
for every real `t`. Consequently `S` has the upper Poisson moment bound with every parameter
`m ≥ ∑ pᵢ` and the lower one with every parameter `m ≤ ∑ pᵢ`. -/
theorem mgf_sum_le_prod_of_mem_Icc {ι : Type*} {μ : Measure Ω} {X : ι → Ω → ℝ}
    (h_indep : iIndepFun X μ) {s : Finset ι} (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (h01 : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (0 : ℝ) 1) :
    (∀ t : ℝ, Integrable (fun ω ↦ Real.exp (t * ∑ i ∈ s, X i ω)) μ ∧
        mgf (fun ω ↦ ∑ i ∈ s, X i ω) μ t ≤
          ∏ i ∈ s, (1 + (∫ ω, X i ω ∂μ) * (Real.exp t - 1))) ∧
      (∀ m : ℝ, ∑ i ∈ s, ∫ ω, X i ω ∂μ ≤ m →
        HasPoissonUpperMGF (fun ω ↦ ∑ i ∈ s, X i ω) m μ) ∧
      (∀ m : ℝ, m ≤ ∑ i ∈ s, ∫ ω, X i ω ∂μ →
        HasPoissonLowerMGF (fun ω ↦ ∑ i ∈ s, X i ω) m μ) := by
  sorry

/-- 1.2 The Panconesi–Srinivasan condition. Let `μ` be a probability measure and `Xᵢ`, `i ∈ s`,
variables with values in `[0, 1]` almost surely, not necessarily independent, such that
`E ∏_{i ∈ T} Xᵢ ≤ ∏_{i ∈ T} qᵢ` for every `T ⊆ s`. Then for every `t ≥ 0` the sum `S = ∑ Xᵢ` has
`E exp (t S) ≤ ∏ (1 + qᵢ (eᵗ - 1))`, and `S` has the upper Poisson moment bound with parameter
`∑ qᵢ`. -/
theorem mgf_sum_le_prod_of_cylinder {ι : Type*} {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : ι → Ω → ℝ} {s : Finset ι} {q : ι → ℝ} (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (h01 : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (0 : ℝ) 1)
    (hcyl : ∀ T ⊆ s, ∫ ω, ∏ i ∈ T, X i ω ∂μ ≤ ∏ i ∈ T, q i) :
    (∀ t : ℝ, 0 ≤ t → Integrable (fun ω ↦ Real.exp (t * ∑ i ∈ s, X i ω)) μ ∧
        mgf (fun ω ↦ ∑ i ∈ s, X i ω) μ t ≤ ∏ i ∈ s, (1 + q i * (Real.exp t - 1))) ∧
      HasPoissonUpperMGF (fun ω ↦ ∑ i ∈ s, X i ω) (∑ i ∈ s, q i) μ := by
  sorry

/-! ## Layer 2: upper tails -/

/-- 2.1 Multiplicative Chernoff bound, upper tail. If `S` has the upper Poisson moment bound
with parameter `m` and `δ ≥ 0`, then `P(S ≥ (1 + δ) m)` is at most each of
`exp (-m · klFun (1 + δ))`, that is `(e^δ / (1 + δ)^(1 + δ))^m`, and `exp (-δ² m / (2 + δ))`, and,
for `δ ≤ 1`, at most `exp (-δ² m / 3)`. -/
theorem measureReal_ge_le_of_hasPoissonUpperMGF {μ : Measure Ω} {S : Ω → ℝ} {m δ : ℝ}
    (h : HasPoissonUpperMGF S m μ) (hδ : 0 ≤ δ) :
    μ.real {ω | (1 + δ) * m ≤ S ω} ≤ Real.exp (-(m * klFun (1 + δ))) ∧
      μ.real {ω | (1 + δ) * m ≤ S ω} ≤ Real.exp (-(δ ^ 2 * m / (2 + δ))) ∧
      (δ ≤ 1 → μ.real {ω | (1 + δ) * m ≤ S ω} ≤ Real.exp (-(δ ^ 2 * m / 3))) := by
  sorry

/-- 2.2 Far upper tail. If `S` has the upper Poisson moment bound with parameter `m` and
`R ≥ 6 m`, then `P(S ≥ R) ≤ 2^(-R)`. -/
theorem measureReal_ge_le_two_rpow_neg {μ : Measure Ω} {S : Ω → ℝ} {m R : ℝ}
    (h : HasPoissonUpperMGF S m μ) (hR : 6 * m ≤ R) :
    μ.real {ω | R ≤ S ω} ≤ (2 : ℝ) ^ (-R) := by
  sorry

/-! ## Layer 3: lower tails -/

/-- 3.1 Multiplicative Chernoff bound, lower tail. If `S` has the lower Poisson moment bound
with parameter `m` and `0 ≤ δ ≤ 1`, then `P(S ≤ (1 - δ) m) ≤ exp (-m · klFun (1 - δ))`, that is
`(e^(-δ) / (1 - δ)^(1 - δ))^m`; at `δ = 1` the bound is `e^(-m)`. -/
theorem measureReal_le_le_of_hasPoissonLowerMGF {μ : Measure Ω} {S : Ω → ℝ} {m δ : ℝ}
    (h : HasPoissonLowerMGF S m μ) (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1) :
    μ.real {ω | S ω ≤ (1 - δ) * m} ≤ Real.exp (-(m * klFun (1 - δ))) := by
  sorry

/-- 3.2 The quadratic lower tail. If `S` has the lower Poisson moment bound with parameter `m`,
then `P(S ≤ (1 - δ) m) ≤ exp (-δ² m / 2)` for every `δ ≥ 0`. -/
theorem measureReal_le_le_exp_sq_div_two {μ : Measure Ω} {S : Ω → ℝ} {m δ : ℝ}
    (h : HasPoissonLowerMGF S m μ) (hδ : 0 ≤ δ) :
    μ.real {ω | S ω ≤ (1 - δ) * m} ≤ Real.exp (-(δ ^ 2 * m / 2)) := by
  sorry

/-! ## Layer 4: the relative-entropy form -/

/-- 4.1 Hoeffding's relative-entropy bound, upper tail. For independent `Xᵢ`, `i ∈ s`, with
values in `[0, 1]` almost surely, `n = |s|`, mean sum at most `n p` and `0 ≤ p ≤ q ≤ 1`,
`P(∑ Xᵢ ≥ q n) ≤ exp (-n · klBin q p)`. -/
theorem measureReal_sum_ge_le_exp_klBin {ι : Type*} {μ : Measure Ω} {X : ι → Ω → ℝ}
    (h_indep : iIndepFun X μ) {s : Finset ι} (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (h01 : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (0 : ℝ) 1) {p q : ℝ} (hp : 0 ≤ p) (hpq : p ≤ q)
    (hq : q ≤ 1) (hmean : ∑ i ∈ s, ∫ ω, X i ω ∂μ ≤ s.card * p) :
    μ.real {ω | q * s.card ≤ ∑ i ∈ s, X i ω} ≤ Real.exp (-(s.card * TauCeti.klBin q p)) := by
  sorry

/-- 4.1 Hoeffding's relative-entropy bound, lower tail. For independent `Xᵢ`, `i ∈ s`, with
values in `[0, 1]` almost surely, `n = |s|`, mean sum at least `n p` and `0 ≤ q ≤ p ≤ 1`,
`P(∑ Xᵢ ≤ q n) ≤ exp (-n · klBin q p)`. -/
theorem measureReal_sum_le_le_exp_klBin {ι : Type*} {μ : Measure Ω} {X : ι → Ω → ℝ}
    (h_indep : iIndepFun X μ) {s : Finset ι} (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (h01 : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (0 : ℝ) 1) {p q : ℝ} (hq : 0 ≤ q) (hqp : q ≤ p)
    (hp : p ≤ 1) (hmean : s.card * p ≤ ∑ i ∈ s, ∫ ω, X i ω ∂μ) :
    μ.real {ω | ∑ i ∈ s, X i ω ≤ q * s.card} ≤ Real.exp (-(s.card * TauCeti.klBin q p)) := by
  sorry

/-- 4.2 The relative-entropy bound under the Panconesi–Srinivasan condition. Let `μ` be a
probability measure, `Xᵢ`, `i ∈ s`, variables with values in `[0, 1]` almost surely such that
`E ∏_{i ∈ T} Xᵢ ≤ ∏_{i ∈ T} rᵢ` for every `T ⊆ s`, `n = |s|`, `∑ rᵢ ≤ n p` and `0 ≤ p ≤ q ≤ 1`.
Then `P(∑ Xᵢ ≥ q n) ≤ exp (-n · klBin q p)`. -/
theorem measureReal_sum_ge_le_exp_klBin_of_cylinder {ι : Type*} {μ : Measure Ω}
    [IsProbabilityMeasure μ] {X : ι → Ω → ℝ} {s : Finset ι} {r : ι → ℝ}
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ) (h01 : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (0 : ℝ) 1)
    (hcyl : ∀ T ⊆ s, ∫ ω, ∏ i ∈ T, X i ω ∂μ ≤ ∏ i ∈ T, r i) {p q : ℝ} (hp : 0 ≤ p)
    (hpq : p ≤ q) (hq : q ≤ 1) (hr : ∑ i ∈ s, r i ≤ s.card * p) :
    μ.real {ω | q * s.card ≤ ∑ i ∈ s, X i ω} ≤ Real.exp (-(s.card * TauCeti.klBin q p)) := by
  sorry

/-! ## Layer 5: sampling without replacement -/

/-- 5.1 Hoeffding's comparison of sampling without and with replacement. For a population
`x : κ → E` in a real vector space `E` whose points are measurable, a sample index `ι` that
embeds in `κ`, and a convex `f : E → ℝ`, the mean of `f` of the sample sum without replacement
is at most its mean with replacement. -/
theorem integral_sum_sampleWithoutReplacement_le {ι κ E : Type*} [Fintype ι] [Fintype κ]
    [MeasurableSpace κ] [MeasurableSingletonClass κ] [AddCommGroup E] [Module ℝ E]
    [MeasurableSpace E] [MeasurableSingletonClass E] (x : κ → E) (e : ι ↪ κ) {f : E → ℝ}
    (hf : ConvexOn ℝ Set.univ f) :
    ∫ y, f (∑ i, y i) ∂(TauCeti.Probability.sampleWithoutReplacement (ι := ι)
        (Measure.dirac x)) ≤
      ∫ y, f (∑ i, y i) ∂(TauCeti.Probability.sampleWithReplacement (ι := ι)
        (Measure.dirac x)) := by
  sorry

/-- 5.2 Chernoff bounds without replacement. For a population `x : κ → [0, 1]` and a sample
index `ι` that embeds in `κ`, the sample sum without replacement has the upper and the lower
Poisson moment bounds with parameter `|ι| · (∑ₖ xₖ) / |κ|`, its mean. -/
theorem hasPoissonMGF_sum_sampleWithoutReplacement {ι κ : Type*} [Fintype ι] [Fintype κ]
    [MeasurableSpace κ] [MeasurableSingletonClass κ] (x : κ → ℝ)
    (hx : ∀ k, x k ∈ Set.Icc (0 : ℝ) 1) (e : ι ↪ κ) :
    HasPoissonUpperMGF (fun y : ι → ℝ ↦ ∑ i, y i)
        (Fintype.card ι * ((∑ k, x k) / Fintype.card κ))
        (TauCeti.Probability.sampleWithoutReplacement (ι := ι) (Measure.dirac x)) ∧
      HasPoissonLowerMGF (fun y : ι → ℝ ↦ ∑ i, y i)
        (Fintype.card ι * ((∑ k, x k) / Fintype.card κ))
        (TauCeti.Probability.sampleWithoutReplacement (ι := ι) (Measure.dirac x)) := by
  sorry

/-! ## Layer 6: a union-bound application -/

/-- 6.1 Set balancing. Let `A` be an `r × n` real matrix with entries in `[-1, 1]`, `n ≥ 1`, and
let `Xⱼ` be independent centred variables with values in `[-1, 1]` almost surely (for instance
independent fair random signs). Then the probability that some row has
`|∑ⱼ Aᵢⱼ Xⱼ| ≥ √(4 n log r)` is at most `2 / r`. -/
theorem measureReal_exists_abs_sum_ge_le {ι κ : Type*} [Fintype ι] [Fintype κ] [Nonempty κ]
    {μ : Measure Ω} {X : κ → Ω → ℝ} (h_indep : iIndepFun X μ) (hX : ∀ j, AEMeasurable (X j) μ)
    (hX1 : ∀ j, ∀ᵐ ω ∂μ, X j ω ∈ Set.Icc (-1 : ℝ) 1) (hmean : ∀ j, ∫ ω, X j ω ∂μ = 0)
    (A : Matrix ι κ ℝ) (hA : ∀ i j, |A i j| ≤ 1) :
    μ.real {ω | ∃ i, √(4 * Fintype.card κ * Real.log (Fintype.card ι)) ≤
        |∑ j, A i j * X j ω|} ≤ 2 / Fintype.card ι := by
  sorry

end TauCetiRoadmap.ChernoffBoundsForBoundedSums

/-- 5.3 (1) Sampling without replacement is sub-Gaussian. For a population `x : κ → [a, b]` on a
finite nonempty `κ` and a sample index `ι` that embeds in `κ`, the sample sum without replacement,
centred at its mean `|ι| · (∑ₖ xₖ) / |κ|`, has moment generating function at most
`exp (t² |ι| (b - a)² / 8)` for every real `t`. -/
theorem TauCetiRoadmap.ChernoffBoundsForBoundedSums.mgf_sum_sub_le_sampleWithoutReplacement
    {ι κ : Type*} [Fintype ι] [Fintype κ] [Nonempty κ] [MeasurableSpace κ]
    [MeasurableSingletonClass κ] (x : κ → ℝ) {a b : ℝ} (hx : ∀ k, x k ∈ Set.Icc a b)
    (e : ι ↪ κ) (t : ℝ) :
    ProbabilityTheory.mgf
        (fun y : ι → ℝ ↦ ∑ i, y i - Fintype.card ι * ((∑ k, x k) / Fintype.card κ))
        (TauCeti.Probability.sampleWithoutReplacement (ι := ι) (MeasureTheory.Measure.dirac x)) t ≤
      Real.exp (t ^ 2 * Fintype.card ι * (b - a) ^ 2 / 8) := by
  sorry

/-- 5.3 (2) The permutation form, with a union bound. For finitely many populations
`x_k : I → [a, b]` on a finite nonempty `I` and subsets `z_k ⊆ I`, and reals `t` and `v` with
`|K| ≤ eᵛ`, some permutation `σ` of `I` has
`t (∑_{i ∈ z_k} x_k (σ i) - |z_k| μ_k) ≤ v + t² |z_k| (b - a)² / 8` for every `k`, where `μ_k`
is the mean of `x_k`; as `|z_k| ≤ |I|`, the bound with `|I|` in place of `|z_k|` follows. -/
theorem TauCetiRoadmap.ChernoffBoundsForBoundedSums.exists_perm_forall_mul_sum_sub_le
    {I K : Type*} [Fintype I] [Nonempty I] [Fintype K] (x : K → I → ℝ) {a b : ℝ}
    (hx : ∀ k i, x k i ∈ Set.Icc a b) (z : K → Finset I) (t v : ℝ)
    (hv : (Fintype.card K : ℝ) ≤ Real.exp v) :
    ∃ σ : Equiv.Perm I, ∀ k,
      t * (∑ i ∈ z k, x k (σ i) - (z k).card * ((∑ i, x k i) / Fintype.card I)) ≤
        v + t ^ 2 * (z k).card * (b - a) ^ 2 / 8 := by
  sorry
