module

public import Mathlib
public import TauCeti.Probability.Exchangeability.Family

/-!
# The Jonckheere–Terpstra test and trend tests: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the targets of the README, together with the definitions
their statements need. The headlines are Terpstra's decomposition of the statistic into
independent Mann–Whitney counts (`jonckheere_terpstra_decomposition`), the exact null mean and
variance (`integral_variance_jonckheere`), the exact variance with ties given the observed values
(`sum_perm_jonckheere`) and under an exchangeable null law
(`integral_variance_jonckheere_of_exchangeable`), the moments of the Mann–Kendall statistic
(`integral_variance_mannKendall`), the Hájek projection with its exact remainder
(`hajekProjection_jonckheere`), the normal limit (`tendstoInDistribution_jonckheere`) and
consistency against alternatives (`jonckheere_consistency`).

Data are `x : Fin N → ℝ` with a group map `g : Fin N → Fin k`; the groups are ordered by their
index, and the hypothesized trend is increasing in it. `mannWhitney`, `uStatistic` and
`kendallTau` are copied verbatim from `MathematicalStatisticsNonparametric`, and
`hajekProjection` from `MathematicalStatisticsAsymptotic`.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped ENNReal NNReal

namespace TauCetiRoadmap.JonckheereTerpstraAndTrendTests

attribute [local instance] Classical.propDecidable

/-! ## Copied definitions -/

section Copied

variable {E : Type*}

/-- The U-statistic of order `m`. (Copied verbatim from MathematicalStatisticsNonparametric,
local copies; owned by MathematicalStatisticsFoundations 2.4.) -/
def uStatistic (m n : ℕ) (h : (Fin m → E) → ℝ) (x : Fin n → E) : ℝ :=
  ((n.descFactorial m : ℕ) : ℝ)⁻¹ *
    ∑ f ∈ (Finset.univ : Finset (Fin m → Fin n)).filter Function.Injective, h (x ∘ f)

/-- Kendall's tau, a U-statistic of order `2`. (Copied verbatim from
MathematicalStatisticsNonparametric 3.3.) -/
def kendallTau {n : ℕ} (z : Fin n → ℝ × ℝ) : ℝ :=
  uStatistic 2 n (fun p ↦ Real.sign (((p 0).1 - (p 1).1) * ((p 0).2 - (p 1).2))) z

/-- The Mann–Whitney statistic `#{(i, j) | x i < y j}`. (Copied verbatim from
MathematicalStatisticsNonparametric 3.3.) -/
def mannWhitney {m n : ℕ} (x : Fin m → ℝ) (y : Fin n → ℝ) : ℝ :=
  ((Finset.univ : Finset (Fin m × Fin n)).filter fun p ↦ x p.1 < y p.2).card

variable {X : Type*} [MeasurableSpace X]

/-- The Hájek projection `∑ᵢ E(T | Xᵢ) - (n - 1) E T` of a statistic of independent coordinates
with laws `P i`. (Copied verbatim from MathematicalStatisticsAsymptotic 6.1.) -/
def hajekProjection {n : ℕ} (P : Fin n → Measure X) (T : (Fin n → X) → ℝ) (x : Fin n → X) : ℝ :=
  ∑ i, ∫ y, T (Function.update y i (x i)) ∂(Measure.pi P) - (n - 1 : ℝ) * ∫ y, T y ∂(Measure.pi P)

end Copied

/-! ## Layer 1: the statistic and Kendall's S -/

section Layer1

/-- **1.1** The pair score: `1` if `a < b`, `1/2` if `a = b`, `0` if `a > b`. -/
def pairScore (a b : ℝ) : ℝ :=
  if a < b then 1 else if a = b then 1 / 2 else 0

/-- **1.1** The Jonckheere–Terpstra statistic: the sum of the pair scores `pairScore (x p) (x q)`
over the pairs of observations with `g p < g q`. -/
def jonckheere {N k : ℕ} (g : Fin N → Fin k) (x : Fin N → ℝ) : ℝ :=
  ∑ p, ∑ q, if g p < g q then pairScore (x p) (x q) else 0

/-- **1.1** The size `#{p | g p = i}` of group `i`. -/
def groupSize {N k : ℕ} (g : Fin N → Fin k) (i : Fin k) : ℕ :=
  (Finset.univ.filter fun p ↦ g p = i).card

/-- **1.1** Kendall's `S` between the group label and the observation: the sum of
`sign (x q - x p)` over the pairs with `g p < g q`. With `g` the identity it is the Mann–Kendall
statistic `∑_{p < q} sign (x q - x p)`. -/
def kendallS {N k : ℕ} (g : Fin N → Fin k) (x : Fin N → ℝ) : ℝ :=
  ∑ p, ∑ q, if g p < g q then Real.sign (x q - x p) else 0

/-- **1.1** The null mean `(N² - ∑ nᵢ²)/4`, half the number of pairs in different groups. -/
def jonckheereNullMean {N k : ℕ} (g : Fin N → Fin k) : ℝ :=
  ((N : ℝ) ^ 2 - ∑ i, (groupSize g i : ℝ) ^ 2) / 4

/-- **1.1** Terpstra's identity `2 J - S = ∑_{i < j} nᵢ nⱼ` and the identification of `S` with
Kendall's tau between the group label and the observation: `N (N - 1)/2 · τ̂ = S`. -/
theorem two_mul_jonckheere_sub_kendallS {N k : ℕ} (g : Fin N → Fin k) (x : Fin N → ℝ) :
    2 * jonckheere g x - kendallS g x = 2 * jonckheereNullMean g ∧
      (N : ℝ) * (N - 1) / 2 * kendallTau (fun p ↦ (((g p : ℕ) : ℝ), x p)) = kendallS g x := by
  sorry

end Layer1

/-! ## Layer 2: the null law without ties -/

section Layer2

/-- **2.1** Terpstra's component: the pair scores of group `j` against the union of the groups
before it. -/
def terpstraComponent {N k : ℕ} (g : Fin N → Fin k) (x : Fin N → ℝ) (j : Fin k) : ℝ :=
  ∑ p, ∑ q, if g p < j ∧ g q = j then pairScore (x p) (x q) else 0

/-- **2.1** Terpstra's decomposition: `J` is the sum of the components; under an i.i.d. atomless
law the components are independent, and the component of group `j` has the law of the
Mann–Whitney statistic of a sample of size `#{p | g p < j}` against one of size `nⱼ`. -/
theorem jonckheere_terpstra_decomposition {N k : ℕ} (P : Measure ℝ) [IsProbabilityMeasure P]
    [NullSingletonClass P] (g : Fin N → Fin k) :
    (∀ x, jonckheere g x = ∑ j, terpstraComponent g x j) ∧
      iIndepFun (fun j x ↦ terpstraComponent g x j) (Measure.pi fun _ : Fin N ↦ P) ∧
      ∀ j, (Measure.pi fun _ : Fin N ↦ P).map (fun x ↦ terpstraComponent g x j) =
        ((Measure.pi fun _ : Fin (Finset.univ.filter fun p ↦ g p < j).card ↦ P).prod
            (Measure.pi fun _ : Fin (groupSize g j) ↦ P)).map
          (fun z ↦ mannWhitney z.1 z.2) := by
  sorry

/-- **2.2** The null variance without ties, `(N² (2N + 3) - ∑ nᵢ² (2nᵢ + 3))/72`. -/
def jonckheereNullVariance {N k : ℕ} (g : Fin N → Fin k) : ℝ :=
  ((N : ℝ) ^ 2 * (2 * N + 3) - ∑ i, (groupSize g i : ℝ) ^ 2 * (2 * groupSize g i + 3)) / 72

/-- **2.2** The exact null mean and variance of `J` under an i.i.d. atomless law. -/
theorem integral_variance_jonckheere {N k : ℕ} (P : Measure ℝ) [IsProbabilityMeasure P]
    [NullSingletonClass P] (g : Fin N → Fin k) :
    ∫ x, jonckheere g x ∂(Measure.pi fun _ : Fin N ↦ P) = jonckheereNullMean g ∧
      Var[jonckheere g; Measure.pi fun _ : Fin N ↦ P] = jonckheereNullVariance g := by
  sorry

end Layer2

/-! ## Layer 3: ties -/

section Layer3

/-- **3.1** The size `#{q | v q = u}` of the tie group of the value `u`. -/
def tieSize {N : ℕ} (v : Fin N → ℝ) (u : ℝ) : ℕ :=
  (Finset.univ.filter fun q ↦ v q = u).card

/-- **3.1** Terpstra's tied variance, with `N⁽ʳ⁾ = N (N - 1) ⋯ (N - r + 1)`:
`(N⁽³⁾ - ∑ nᵢ⁽³⁾)(N⁽³⁾ - ∑ t⁽³⁾)/(36 N⁽³⁾) + (N⁽²⁾ - ∑ nᵢ⁽²⁾)(N⁽²⁾ - ∑ t⁽²⁾)/(8 N⁽²⁾)`, the sums
over the groups and over the tie groups of `v`. -/
def jonckheereTiedVariance {N k : ℕ} (g : Fin N → Fin k) (v : Fin N → ℝ) : ℝ :=
  ((N : ℝ) * (N - 1) * (N - 2) -
        ∑ i, (groupSize g i : ℝ) * (groupSize g i - 1) * (groupSize g i - 2)) *
      ((N : ℝ) * (N - 1) * (N - 2) -
        ∑ u ∈ Finset.univ.image v, (tieSize v u : ℝ) * (tieSize v u - 1) * (tieSize v u - 2)) /
      (36 * ((N : ℝ) * (N - 1) * (N - 2))) +
    ((N : ℝ) * (N - 1) - ∑ i, (groupSize g i : ℝ) * (groupSize g i - 1)) *
      ((N : ℝ) * (N - 1) - ∑ u ∈ Finset.univ.image v, (tieSize v u : ℝ) * (tieSize v u - 1)) /
      (8 * ((N : ℝ) * (N - 1)))

/-- **3.1** The moments of `J` over the rearrangements of fixed values `v`, ties allowed: the
average of `J (v ∘ σ)` over the permutations `σ` is the null mean, and the average squared
deviation is `jonckheereTiedVariance g v`. -/
theorem sum_perm_jonckheere {N k : ℕ} (g : Fin N → Fin k) (v : Fin N → ℝ) :
    ((N.factorial : ℝ))⁻¹ * ∑ σ : Equiv.Perm (Fin N), jonckheere g (v ∘ σ) =
        jonckheereNullMean g ∧
      ((N.factorial : ℝ))⁻¹ * ∑ σ : Equiv.Perm (Fin N),
          (jonckheere g (v ∘ σ) - jonckheereNullMean g) ^ 2 = jonckheereTiedVariance g v := by
  sorry

/-- **3.2** Under an exchangeable law, ties allowed, `J` has the null mean and the variance
`E[jonckheereTiedVariance g x]`. -/
theorem integral_variance_jonckheere_of_exchangeable {N k : ℕ} (μ : Measure (Fin N → ℝ))
    [IsProbabilityMeasure μ] (hexch : TauCeti.Probability.ExchangeableFamily μ fun p x ↦ x p)
    (g : Fin N → Fin k) :
    ∫ x, jonckheere g x ∂μ = jonckheereNullMean g ∧
      Var[jonckheere g; μ] = ∫ x, jonckheereTiedVariance g x ∂μ := by
  sorry

/-- **3.3** The Mann–Kendall statistic `S = ∑_{p < q} sign (x q - x p)` under an exchangeable
law: mean `0` and variance `E[(N (N - 1)(2N + 5) - ∑ t (t - 1)(2t + 5))/18]`, the sum over the
tie groups; without ties almost surely, `N (N - 1)(2N + 5)/18`. -/
theorem integral_variance_mannKendall {N : ℕ} (μ : Measure (Fin N → ℝ)) [IsProbabilityMeasure μ]
    (hexch : TauCeti.Probability.ExchangeableFamily μ fun p x ↦ x p) :
    ∫ x, kendallS (fun p : Fin N ↦ p) x ∂μ = 0 ∧
      Var[kendallS (fun p : Fin N ↦ p); μ] =
        ∫ x, ((N : ℝ) * (N - 1) * (2 * N + 5) -
          ∑ u ∈ Finset.univ.image x,
            (tieSize x u : ℝ) * (tieSize x u - 1) * (2 * tieSize x u + 5)) / 18 ∂μ ∧
      ((∀ᵐ x ∂μ, Function.Injective x) →
        Var[kendallS (fun p : Fin N ↦ p); μ] = (N : ℝ) * (N - 1) * (2 * N + 5) / 18) := by
  sorry

end Layer3

/-! ## Layer 4: projection, normal limit and consistency -/

section Layer4

/-- **4.1** The weight `#{q | g q < g p} - #{q | g p < g q}` of observation `p` in the projection
of `J`. -/
def trendWeight {N k : ℕ} (g : Fin N → Fin k) (p : Fin N) : ℝ :=
  ((Finset.univ.filter fun q ↦ g q < g p).card : ℝ) - (Finset.univ.filter fun q ↦ g p < g q).card

/-- **4.1** The Hájek projection of `J` under an i.i.d. atomless law with distribution function
`F`: it is `E J + ∑ p, wₚ (F (x p) - 1/2)`, its variance is `∑ p, wₚ²/12`, and the remainder
`J - Ĵ` has variance exactly `(N² - ∑ nᵢ²)/24`. -/
theorem hajekProjection_jonckheere {N k : ℕ} (P : Measure ℝ) [IsProbabilityMeasure P]
    [NullSingletonClass P] (g : Fin N → Fin k) :
    (∀ x, hajekProjection (fun _ ↦ P) (jonckheere g) x =
      jonckheereNullMean g + ∑ p, trendWeight g p * (cdf P (x p) - 1 / 2)) ∧
      Var[hajekProjection (fun _ ↦ P) (jonckheere g); Measure.pi fun _ : Fin N ↦ P] =
        (∑ p, trendWeight g p ^ 2) / 12 ∧
      Var[fun x ↦ jonckheere g x - hajekProjection (fun _ ↦ P) (jonckheere g) x;
          Measure.pi fun _ : Fin N ↦ P] =
        ((N : ℝ) ^ 2 - ∑ i, (groupSize g i : ℝ) ^ 2) / 24 := by
  sorry

/-- **4.2** The normal limit of the standardized statistic under an i.i.d. atomless law, along
any sequence of layouts with `(N³ - ∑ nᵢ³)/N² → ∞`; the number of groups may vary and groups may
have size one. -/
theorem tendstoInDistribution_jonckheere (P : Measure ℝ) [IsProbabilityMeasure P]
    [NullSingletonClass P] {N k : ℕ → ℕ} (g : (ν : ℕ) → Fin (N ν) → Fin (k ν))
    (hg : Tendsto (fun ν ↦ ((N ν : ℝ) ^ 3 - ∑ i, (groupSize (g ν) i : ℝ) ^ 3) / (N ν : ℝ) ^ 2)
      atTop atTop) :
    TendstoInDistribution (fun (ν : ℕ) (x : Fin (N ν) → ℝ) ↦
        (jonckheere (g ν) x - jonckheereNullMean (g ν)) / √(jonckheereNullVariance (g ν)))
      atTop id (fun ν ↦ Measure.pi fun _ : Fin (N ν) ↦ P) (gaussianReal 0 1) := by
  sorry

/-- **4.3** Consistency. For independent observations with arbitrary laws `Q ν p`: the mean of
`J` is the sum over the pairs `g p < g q` of `P(Xₚ < X_q) + P(Xₚ = X_q)/2`, its variance is at
most `N³/4`, and if `(E J - E₀ J)/N^{3/2} → ∞` then for every `c` the probability that `J`
exceeds `E₀ J + c √(Var₀ J)` tends to `1`. -/
theorem jonckheere_consistency {N k : ℕ → ℕ} (g : (ν : ℕ) → Fin (N ν) → Fin (k ν))
    (Q : (ν : ℕ) → Fin (N ν) → Measure ℝ) [∀ ν p, IsProbabilityMeasure (Q ν p)] :
    (∀ ν, ∫ x, jonckheere (g ν) x ∂(Measure.pi (Q ν)) =
      ∑ p, ∑ q, if g ν p < g ν q then
        (((Q ν p).prod (Q ν q)).real {z | z.1 < z.2} +
          ((Q ν p).prod (Q ν q)).real {z | z.1 = z.2} / 2) else 0) ∧
      (∀ ν, Var[jonckheere (g ν); Measure.pi (Q ν)] ≤ (N ν : ℝ) ^ 3 / 4) ∧
      ∀ c : ℝ, Tendsto (fun ν ↦ (∫ x, jonckheere (g ν) x ∂(Measure.pi (Q ν)) -
          jonckheereNullMean (g ν)) / (N ν : ℝ) ^ ((3 : ℝ) / 2)) atTop atTop →
        Tendsto (fun ν ↦ (Measure.pi (Q ν)).real
          {x | jonckheereNullMean (g ν) + c * √(jonckheereNullVariance (g ν)) <
            jonckheere (g ν) x}) atTop (𝓝 1) := by
  sorry

end Layer4

end TauCetiRoadmap.JonckheereTerpstraAndTrendTests
