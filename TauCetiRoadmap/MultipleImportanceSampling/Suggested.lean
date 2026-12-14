import Mathlib
import TauCeti.Probability.ImportanceSampling.Basic

/-!
# Multiple importance sampling: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the theorems
of the README, together with the simple definitions they need. Every theorem of the README is
statable at the pins and is stated here.

An integrand `f : α → ℝ` is integrated against a reference measure `ν` on a measurable space `α`.
A finite family of sampling techniques `i : ι` has densities `p i : α → ℝ` against `ν`, measurable
and nonnegative; technique `i` draws points of law `samplingLaw ν (p i)`, the measure with density
`p i` against `ν`. In the multi-sample model, technique `i` draws `n i` points `X i j`, `j < n i`,
on a probability space `(Ω, P)`, pairwise independent where a statement says so; weights
`w i : α → ℝ` combine them into `misEstimator p f w n X`. Real division by `0` is `0`, so a term
`w i x * f x / p i x` vanishes where `p i x = 0`. No definition is copied from another roadmap.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

namespace TauCetiRoadmap.MultipleImportanceSampling

variable {α Ω ι : Type*} {mα : MeasurableSpace α} {mΩ : MeasurableSpace Ω}

/-! ## Layer 1: the estimators and their first two moments -/

/-- 1.1 The law of a sampling technique with density `p` against the reference measure `ν`:
the measure `ν` with density `max (p x) 0`. -/
def samplingLaw (ν : Measure α) (p : α → ℝ) : Measure α :=
  ν.withDensity fun x ↦ ENNReal.ofReal (p x)

/-- 1.1 Veach's conditions on weighting functions `w` for sampling densities `q`:
`∑ i, w i x = 1` for `ν`-almost every `x` with `f x ≠ 0`, and, for each `i`, `w i x = 0` for
`ν`-almost every `x` with `q i x = 0`. In the multi-sample model `q i = n i • p i`. -/
def IsAdmissibleWeighting [Fintype ι] (ν : Measure α) (q : ι → α → ℝ) (f : α → ℝ)
    (w : ι → α → ℝ) : Prop :=
  (∀ᵐ x ∂ν, f x ≠ 0 → ∑ i, w i x = 1) ∧ ∀ i, ∀ᵐ x ∂ν, q i x = 0 → w i x = 0

/-- 1.1 The multi-sample estimator
`∑ i, (1 / n i) ∑_{j < n i} w i (X i j) f (X i j) / p i (X i j)`; a technique with `n i = 0`
contributes `0`. -/
def misEstimator [Fintype ι] (p : ι → α → ℝ) (f : α → ℝ) (w : ι → α → ℝ) (n : ι → ℕ)
    (X : ι → ℕ → Ω → α) (ω : Ω) : ℝ :=
  ∑ i, (n i : ℝ)⁻¹ * ∑ j ∈ range (n i), w i (X i j ω) * f (X i j ω) / p i (X i j ω)

/-- 1.1 **Unbiasedness.** For weights satisfying Veach's conditions for the densities `n i • p i`
and integrable products `w i f`, the multi-sample estimator has mean `∫ f dν`. No independence is
needed, and techniques with `n i = 0` are allowed. -/
theorem integral_misEstimator [Fintype ι] {ν : Measure α} {P : Measure Ω} {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {n : ι → ℕ} {X : ι → ℕ → Ω → α}
    (hX : ∀ i j, HasLaw (X i j) (samplingLaw ν (p i)) P) {f : α → ℝ} {w : ι → α → ℝ}
    (hw : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w)
    (hwf : ∀ i, Integrable (fun x ↦ w i x * f x) ν) :
    ∫ ω, misEstimator p f w n X ω ∂P = ∫ x, f x ∂ν := by
  sorry

/-- 1.2 **The variance.** For pairwise independent samples, admissible weights and
`(w i f)² / p i ∈ L¹(ν)`, the multi-sample estimator has variance
`∑ i, (1 / n i) (∫ (w i f)² / p i dν - (∫ w i f dν)²)`. -/
theorem variance_misEstimator [Fintype ι] {ν : Measure α} {P : Measure Ω}
    [IsProbabilityMeasure P] {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {n : ι → ℕ} {X : ι → ℕ → Ω → α}
    (hX : ∀ i j, HasLaw (X i j) (samplingLaw ν (p i)) P)
    (hindep : Pairwise fun a b : ι × ℕ ↦ X a.1 a.2 ⟂ᵢ[P] X b.1 b.2) {f : α → ℝ}
    (hf : AEStronglyMeasurable f ν) {w : ι → α → ℝ} (hwm : ∀ i, AEStronglyMeasurable (w i) ν)
    (hw : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w)
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / p i x) ν) :
    Var[misEstimator p f w n X; P] =
      ∑ i, (n i : ℝ)⁻¹ * (∫ x, (w i x * f x) ^ 2 / p i x ∂ν - (∫ x, w i x * f x ∂ν) ^ 2) := by
  sorry

/-- 1.3 With one technique and the weight `1`, the multi-sample estimator is almost surely
Tau Ceti's importance sampling estimate of `∫ f dν` from the proposal `samplingLaw ν p`. -/
theorem misEstimator_ae_eq_isEstimator {ν : Measure α} [SigmaFinite ν] {P : Measure Ω}
    {p : α → ℝ} (hp : Measurable p) {Y : ℕ → Ω → α}
    (hY : ∀ j, HasLaw (Y j) (samplingLaw ν p) P) (f : α → ℝ) (m : ℕ) :
    ∀ᵐ ω ∂P, misEstimator (fun _ : Unit ↦ p) f (fun _ _ ↦ 1) (fun _ ↦ m) (fun _ ↦ Y) ω =
      TauCeti.isEstimator ν (samplingLaw ν p) f Y m ω := by
  sorry

/-! ## Layer 2: inequalities for the weights -/

/-- 2.1 For nonnegative reals `q i`, `(∑ q)(∑ q³) ≤ ((1 + √J) / 2) (∑ q²)²` with `J` the number
of indices. -/
theorem sum_mul_sum_pow_three_le [Fintype ι] (q : ι → ℝ) (hq : ∀ i, 0 ≤ q i) :
    (∑ i, q i) * ∑ i, q i ^ 3 ≤ (1 + √(Fintype.card ι)) / 2 * (∑ i, q i ^ 2) ^ 2 := by
  sorry

/-- 2.2 The cutoff weights with threshold `t`: an index is kept when `t q k ≤ q i` for every
`k`; a kept index gets `q i` divided by the sum of the kept `q k`, and the others get `0`. -/
def cutoffWeight [Fintype ι] (t : ℝ) (q : ι → ℝ) (i : ι) : ℝ := by
  classical
  exact if ∀ k, t * q k ≤ q i then
    q i / ∑ k ∈ univ.filter (fun k ↦ ∀ l, t * q l ≤ q k), q k else 0

/-- 2.2 The cutoff heuristic: the cutoff weights of the vector `(a k p k x)ₖ`. -/
def cutoffHeuristic [Fintype ι] (a : ι → ℝ) (p : ι → α → ℝ) (t : ℝ) (i : ι) (x : α) : ℝ :=
  cutoffWeight t (fun k ↦ a k * p k x) i

/-- 2.2 For a threshold `t ≥ 0` and nonnegative `q`,
`∑ i, w i² / q i ≤ (1 + t (J - 1)) / ∑ q` for the cutoff weights `w`. -/
theorem sum_cutoffWeight_sq_div_le [Fintype ι] {t : ℝ} (ht : 0 ≤ t) (q : ι → ℝ)
    (hq : ∀ i, 0 ≤ q i) :
    ∑ i, cutoffWeight t q i ^ 2 / q i ≤ (1 + t * ((Fintype.card ι : ℝ) - 1)) / ∑ i, q i := by
  sorry

/-- 2.3 **The balance heuristic minimises the second-moment term.** For nonnegative coefficients
`a` and weights admissible for the densities `a i • p i` with `(w i f)² / (a i p i) ∈ L¹(ν)`, the
function `f² / ∑ a k p k` is integrable and its integral is at most
`∑ i, ∫ (w i f)² / (a i p i) dν`. -/
theorem integral_sq_div_sum_le [Fintype ι] {ν : Measure α} {p : ι → α → ℝ}
    (hp : ∀ i, Measurable (p i)) (hp0 : ∀ i x, 0 ≤ p i x) {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i)
    {f : α → ℝ} (hf : AEStronglyMeasurable f ν) {w : ι → α → ℝ}
    (hw : IsAdmissibleWeighting ν (fun i x ↦ a i * p i x) f w)
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / (a i * p i x)) ν) :
    Integrable (fun x ↦ f x ^ 2 / ∑ k, a k * p k x) ν ∧
      ∫ x, f x ^ 2 / ∑ k, a k * p k x ∂ν ≤ ∑ i, ∫ x, (w i x * f x) ^ 2 / (a i * p i x) ∂ν := by
  sorry

/-! ## Layer 3: variance comparisons -/

/-- 3.1 The balance heuristic for coefficients `a` (sample counts or selection probabilities):
`a i p i x / ∑ k, a k p k x`, which is `0` where the denominator vanishes. -/
def balanceHeuristic [Fintype ι] (a : ι → ℝ) (p : ι → α → ℝ) (i : ι) (x : α) : ℝ :=
  a i * p i x / ∑ k, a k * p k x

/-- 3.1 **Veach's bound for the balance heuristic.** If every technique takes at least `m ≥ 1`
samples, `N = ∑ n i`, and the weights `w` are admissible with `∫ w i f dν ≥ 0` for every `i`,
then the balance heuristic has variance at most `Var F_w + (1/m - 1/N) (∫ f dν)²`. -/
theorem variance_balanceHeuristic_le [Fintype ι] {ν : Measure α} {P : Measure Ω}
    [IsProbabilityMeasure P] {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {n : ι → ℕ} {m : ℕ} (hm : 0 < m) (hmn : ∀ i, m ≤ n i)
    {X : ι → ℕ → Ω → α} (hX : ∀ i j, HasLaw (X i j) (samplingLaw ν (p i)) P)
    (hindep : Pairwise fun a b : ι × ℕ ↦ X a.1 a.2 ⟂ᵢ[P] X b.1 b.2) {f : α → ℝ}
    (hf : AEStronglyMeasurable f ν) {w : ι → α → ℝ} (hwm : ∀ i, AEStronglyMeasurable (w i) ν)
    (hw : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w)
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / p i x) ν)
    (hmean : ∀ i, 0 ≤ ∫ x, w i x * f x ∂ν) :
    Var[misEstimator p f (balanceHeuristic (fun i ↦ (n i : ℝ)) p) n X; P] ≤
      Var[misEstimator p f w n X; P] +
        ((m : ℝ)⁻¹ - (∑ i, (n i : ℝ))⁻¹) * (∫ x, f x ∂ν) ^ 2 := by
  sorry

/-- 3.2 **Equal allocation.** Let `J` be the number of techniques and `N = k J`. Against any
allocation `n` of the `N` samples and any admissible weights `w` with `∫ w i f dν ≥ 0`, the
balance heuristic with `k` samples per technique has variance at most
`J Var F_w + ((J - 1) / N) (∫ f dν)²`. -/
theorem variance_balanceHeuristic_equal_le [Fintype ι] {ν : Measure α} {P : Measure Ω}
    [IsProbabilityMeasure P] {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {n : ι → ℕ} {k : ℕ} (hN : ∑ i, n i = k * Fintype.card ι)
    {X : ι → ℕ → Ω → α} (hX : ∀ i j, HasLaw (X i j) (samplingLaw ν (p i)) P)
    (hindep : Pairwise fun a b : ι × ℕ ↦ X a.1 a.2 ⟂ᵢ[P] X b.1 b.2) {f : α → ℝ}
    (hf : AEStronglyMeasurable f ν) {w : ι → α → ℝ} (hwm : ∀ i, AEStronglyMeasurable (w i) ν)
    (hw : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w)
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / p i x) ν)
    (hmean : ∀ i, 0 ≤ ∫ x, w i x * f x ∂ν) :
    Var[misEstimator p f (balanceHeuristic (fun _ ↦ (k : ℝ)) p) (fun _ ↦ k) X; P] ≤
      Fintype.card ι * Var[misEstimator p f w n X; P] +
        ((Fintype.card ι : ℝ) - 1) / (k * Fintype.card ι) * (∫ x, f x ∂ν) ^ 2 := by
  sorry

/-- 3.3 The law of the pair (technique, sample) in the one-sample model: technique `i` is chosen
with probability `c i` and then one point of density `p i` is drawn. -/
def oneSampleLaw [Fintype ι] [MeasurableSpace ι] (ν : Measure α) (c : ι → ℝ)
    (p : ι → α → ℝ) : Measure (ι × α) :=
  ∑ i, (samplingLaw ν fun x ↦ c i * p i x).map (Prod.mk i)

/-- 3.3 The one-sample estimator `w I (X) f (X) / (c I p I (X))` as a function of the pair
`(I, X)`. -/
def oneSampleEstimator (c : ι → ℝ) (p : ι → α → ℝ) (f : α → ℝ) (w : ι → α → ℝ)
    (z : ι × α) : ℝ :=
  w z.1 z.2 * f z.2 / (c z.1 * p z.1 z.2)

/-- 3.3 **The balance heuristic is optimal in the one-sample model.** For nonnegative selection
weights `c` for which the law of the pair is a probability measure, among weights admissible for the densities
`c i • p i` with `(w i f)² / (c i p i) ∈ L¹(ν)`, the balance heuristic `c i p i / ∑ c k p k`
gives the one-sample estimator of least variance. -/
theorem variance_oneSampleEstimator_balanceHeuristic_le [Fintype ι] [MeasurableSpace ι]
    [MeasurableSingletonClass ι] {ν : Measure α} {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {c : ι → ℝ} (hc0 : ∀ i, 0 ≤ c i)
    (hL : IsProbabilityMeasure (oneSampleLaw ν c p)) {f : α → ℝ}
    (hf : AEStronglyMeasurable f ν) {w : ι → α → ℝ} (hwm : ∀ i, AEStronglyMeasurable (w i) ν)
    (hw : IsAdmissibleWeighting ν (fun i x ↦ c i * p i x) f w)
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / (c i * p i x)) ν) :
    Var[oneSampleEstimator c p f (balanceHeuristic c p); oneSampleLaw ν c p] ≤
      Var[oneSampleEstimator c p f w; oneSampleLaw ν c p] := by
  sorry

/-- 3.4 **Comparison principle.** If admissible weights `w'` satisfy
`∑ i, w' i² / (n i p i) ≤ c / ∑ n k p k` wherever `f ≠ 0`, then against every admissible `w` with
`∫ w i f dν ≥ 0`, with `m ≥ 1` samples or more per technique and `N = ∑ n i`,
`Var F_w' ≤ c Var F_w + (c/m - 1/N) (∫ f dν)²`. -/
theorem variance_misEstimator_le_of_sum_sq_div_le [Fintype ι] {ν : Measure α}
    {P : Measure Ω} [IsProbabilityMeasure P] {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {n : ι → ℕ} {m : ℕ} (hm : 0 < m) (hmn : ∀ i, m ≤ n i)
    {X : ι → ℕ → Ω → α} (hX : ∀ i j, HasLaw (X i j) (samplingLaw ν (p i)) P)
    (hindep : Pairwise fun a b : ι × ℕ ↦ X a.1 a.2 ⟂ᵢ[P] X b.1 b.2) {f : α → ℝ}
    (hf : AEStronglyMeasurable f ν) {w w' : ι → α → ℝ}
    (hwm : ∀ i, AEStronglyMeasurable (w i) ν) (hwm' : ∀ i, AEStronglyMeasurable (w' i) ν)
    (hw : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w)
    (hw' : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w')
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / p i x) ν)
    (hmean : ∀ i, 0 ≤ ∫ x, w i x * f x ∂ν) {c : ℝ}
    (hc : ∀ᵐ x ∂ν, f x ≠ 0 →
      ∑ i, w' i x ^ 2 / (n i * p i x) ≤ c / ∑ k, (n k : ℝ) * p k x) :
    Var[misEstimator p f w' n X; P] ≤
      c * Var[misEstimator p f w n X; P] +
        (c / m - (∑ i, (n i : ℝ))⁻¹) * (∫ x, f x ∂ν) ^ 2 := by
  sorry

/-- 3.5 The power heuristic with exponent `β`: `(a i p i x)^β / ∑ k, (a k p k x)^β`. -/
def powerHeuristic [Fintype ι] (a : ι → ℝ) (p : ι → α → ℝ) (β : ℕ) (i : ι) (x : α) : ℝ :=
  (a i * p i x) ^ β / ∑ k, (a k * p k x) ^ β

/-- 3.5 **The power heuristic with exponent `2`.** With `J` techniques, `m ≥ 1` samples or more
per technique and `N = ∑ n i`, against every admissible `w` with `∫ w i f dν ≥ 0`,
`Var F_power ≤ c Var F_w + (c/m - 1/N) (∫ f dν)²` with `c = (1 + √J) / 2`. -/
theorem variance_powerHeuristic_two_le [Fintype ι] {ν : Measure α} {P : Measure Ω}
    [IsProbabilityMeasure P] {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {n : ι → ℕ} {m : ℕ} (hm : 0 < m) (hmn : ∀ i, m ≤ n i)
    {X : ι → ℕ → Ω → α} (hX : ∀ i j, HasLaw (X i j) (samplingLaw ν (p i)) P)
    (hindep : Pairwise fun a b : ι × ℕ ↦ X a.1 a.2 ⟂ᵢ[P] X b.1 b.2) {f : α → ℝ}
    (hf : AEStronglyMeasurable f ν) {w : ι → α → ℝ} (hwm : ∀ i, AEStronglyMeasurable (w i) ν)
    (hw : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w)
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / p i x) ν)
    (hmean : ∀ i, 0 ≤ ∫ x, w i x * f x ∂ν) :
    Var[misEstimator p f (powerHeuristic (fun i ↦ (n i : ℝ)) p 2) n X; P] ≤
      (1 + √(Fintype.card ι)) / 2 * Var[misEstimator p f w n X; P] +
        ((1 + √(Fintype.card ι)) / 2 / m - (∑ i, (n i : ℝ))⁻¹) * (∫ x, f x ∂ν) ^ 2 := by
  sorry

/-- 3.6 **The cutoff heuristic.** For a threshold `0 ≤ t ≤ 1`, with `J` techniques, `m ≥ 1`
samples or more per technique and `N = ∑ n i`, against every admissible `w` with
`∫ w i f dν ≥ 0`, `Var F_cutoff ≤ c Var F_w + (c/m - 1/N) (∫ f dν)²` with `c = 1 + t (J - 1)`. -/
theorem variance_cutoffHeuristic_le [Fintype ι] {ν : Measure α} {P : Measure Ω}
    [IsProbabilityMeasure P] {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {n : ι → ℕ} {m : ℕ} (hm : 0 < m) (hmn : ∀ i, m ≤ n i)
    {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    {X : ι → ℕ → Ω → α} (hX : ∀ i j, HasLaw (X i j) (samplingLaw ν (p i)) P)
    (hindep : Pairwise fun a b : ι × ℕ ↦ X a.1 a.2 ⟂ᵢ[P] X b.1 b.2) {f : α → ℝ}
    (hf : AEStronglyMeasurable f ν) {w : ι → α → ℝ} (hwm : ∀ i, AEStronglyMeasurable (w i) ν)
    (hw : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w)
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / p i x) ν)
    (hmean : ∀ i, 0 ≤ ∫ x, w i x * f x ∂ν) :
    Var[misEstimator p f (cutoffHeuristic (fun i ↦ (n i : ℝ)) p t) n X; P] ≤
      (1 + t * ((Fintype.card ι : ℝ) - 1)) * Var[misEstimator p f w n X; P] +
        ((1 + t * ((Fintype.card ι : ℝ) - 1)) / m - (∑ i, (n i : ℝ))⁻¹) *
          (∫ x, f x ∂ν) ^ 2 := by
  sorry

/-! ## Layer 4: control variates and signed weights -/

/-- 4.1 The technique matrix `(∫ p i p k / ∑ n j p j dν)ᵢₖ`. -/
def techniqueMatrix [Fintype ι] (ν : Measure α) (n : ι → ℕ) (p : ι → α → ℝ) :
    Matrix ι ι ℝ :=
  fun i k ↦ ∫ x, p i x * p k x / ∑ j, (n j : ℝ) * p j x ∂ν

/-- 4.1 The contribution vector `(∫ f p i / ∑ n j p j dν)ᵢ`. -/
def contributionVector [Fintype ι] (ν : Measure α) (n : ι → ℕ) (p : ι → α → ℝ)
    (f : α → ℝ) : ι → ℝ :=
  fun i ↦ ∫ x, f x * p i x / ∑ j, (n j : ℝ) * p j x ∂ν

/-- 4.1 If every technique takes a sample, every `p i` is integrable and
`f² / ∑ n j p j ∈ L¹(ν)`, the linear system `A β = b` of the technique matrix and the
contribution vector has a solution. -/
theorem exists_techniqueMatrix_mulVec_eq [Fintype ι] {ν : Measure α} {p : ι → α → ℝ}
    (hp : ∀ i, Measurable (p i)) (hp0 : ∀ i x, 0 ≤ p i x) (hpi : ∀ i, Integrable (p i) ν)
    {n : ι → ℕ}
    (hn : ∀ i, 0 < n i) {f : α → ℝ} (hf : AEStronglyMeasurable f ν)
    (hf2 : Integrable (fun x ↦ f x ^ 2 / ∑ j, (n j : ℝ) * p j x) ν) :
    ∃ β : ι → ℝ, Matrix.mulVec (techniqueMatrix ν n p) β = contributionVector ν n p f := by
  sorry

/-- 4.2 **Optimal weights.** If every technique takes a sample and `A β = b`, the estimator
`∑ β i` plus the balance-heuristic estimator of `f - ∑ β k p k` has variance at most that of
the multi-sample estimator with any admissible weights, signed weights included. -/
theorem variance_optimal_le [Fintype ι] {ν : Measure α} {P : Measure Ω}
    [IsProbabilityMeasure P] {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {n : ι → ℕ} (hn : ∀ i, 0 < n i)
    {X : ι → ℕ → Ω → α} (hX : ∀ i j, HasLaw (X i j) (samplingLaw ν (p i)) P)
    (hindep : Pairwise fun a b : ι × ℕ ↦ X a.1 a.2 ⟂ᵢ[P] X b.1 b.2) {f : α → ℝ}
    (hf : AEStronglyMeasurable f ν) {w : ι → α → ℝ} (hwm : ∀ i, AEStronglyMeasurable (w i) ν)
    (hw : IsAdmissibleWeighting ν (fun i x ↦ (n i : ℝ) * p i x) f w)
    (hsq : ∀ i, Integrable (fun x ↦ (w i x * f x) ^ 2 / p i x) ν) {β : ι → ℝ}
    (hβ : Matrix.mulVec (techniqueMatrix ν n p) β = contributionVector ν n p f) :
    Var[fun ω ↦ ∑ i, β i + misEstimator p (fun x ↦ f x - ∑ k, β k * p k x)
        (balanceHeuristic (fun i ↦ (n i : ℝ)) p) n X ω; P] ≤
      Var[misEstimator p f w n X; P] := by
  sorry

/-- 4.3 Mixture importance sampling with the component densities as control variates: from
points `X j` of the mixture density `∑ c k p k`, the estimate
`(1/N) ∑_{j<N} (f - ∑ β k p k)(X j) / (∑ c k p k)(X j) + ∑ β k`. -/
def mixtureEstimator [Fintype ι] (c : ι → ℝ) (p : ι → α → ℝ) (β : ι → ℝ) (f : α → ℝ)
    (X : ℕ → Ω → α) (N : ℕ) (ω : Ω) : ℝ :=
  (N : ℝ)⁻¹ * ∑ j ∈ range N,
      (f (X j ω) - ∑ k, β k * p k (X j ω)) / ∑ k, c k * p k (X j ω) + ∑ k, β k

/-- 4.3 **Owen and Zhou's bound.** For nonnegative mixture weights `c` and a component `i₀`
with `c i₀ > 0` whose probability density vanishes only where `f` does, the control coefficients
`β = (∫ f dν) e_{i₀}` give variance at most `σ² / (N c i₀)`, where
`σ² = ∫ f² / p i₀ dν - (∫ f dν)²` is the variance of one importance sample from `p i₀`. -/
theorem variance_mixtureEstimator_le [Fintype ι] [DecidableEq ι] {ν : Measure α}
    {P : Measure Ω} [IsProbabilityMeasure P] {p : ι → α → ℝ} (hp : ∀ i, Measurable (p i))
    (hp0 : ∀ i x, 0 ≤ p i x) {c : ι → ℝ} (hc0 : ∀ i, 0 ≤ c i) {i₀ : ι} (hi₀ : 0 < c i₀)
    (hprob : IsProbabilityMeasure (samplingLaw ν (p i₀)))
    {X : ℕ → Ω → α} (hX : ∀ j, HasLaw (X j) (samplingLaw ν fun x ↦ ∑ k, c k * p k x) P)
    (hindep : Pairwise fun j l ↦ X j ⟂ᵢ[P] X l) {f : α → ℝ} (hf : AEStronglyMeasurable f ν)
    (hsupp : ∀ᵐ x ∂ν, p i₀ x = 0 → f x = 0) (hf2 : Integrable (fun x ↦ f x ^ 2 / p i₀ x) ν)
    (N : ℕ) :
    Var[mixtureEstimator c p (Pi.single i₀ (∫ x, f x ∂ν)) f X N; P] ≤
      (∫ x, f x ^ 2 / p i₀ x ∂ν - (∫ x, f x ∂ν) ^ 2) / (N * c i₀) := by
  sorry

end TauCetiRoadmap.MultipleImportanceSampling
