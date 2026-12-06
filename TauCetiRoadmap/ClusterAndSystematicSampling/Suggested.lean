import Mathlib

/-!
# Cluster and systematic sampling: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the definitions they need;
every definition has a real body.

A finite population is a finite type `U` with a study variable `y : U → ℝ`, partitioned into
clusters (or strata) by a map `c : U → κ` to a finite type `κ`; clusters may have different
sizes, and a cluster may be empty. Designs are uniform measures on sets of finsets: simple
random sampling of `n` clusters is `uniformOn {t : Finset κ | t.card = n}`, stratified sampling
is uniform on the sets with prescribed stratum counts, and systematic sampling of a population
of `n * k` units is uniform on the `k` columns `{i, i + k, …, i + (n - 1) k}`. Means, variances
and covariances under a design are Mathlib's integral, `variance` and `covariance`.

The headlines: the identity linking the between-cluster sum of squares to the intracluster
correlation (1.1) and its exact range (1.2); the variance of the cluster-sample mean (2.1) and
the exact design effect (2.2); the variance of the systematic sample mean and its exact
comparisons with simple random and stratified sampling (4.1, 4.2); the exact variances for a
linear trend (4.3); the non-existence of an unbiased variance estimator from one systematic
sample (4.4); and systematic sampling of a randomly ordered population (4.5).
-/

noncomputable section

open MeasureTheory ProbabilityTheory

namespace TauCetiRoadmap.ClusterAndSystematicSampling

/-! ## Definitions copied from RatioAndRegressionEstimators -/

section RatioAndRegressionEstimators

variable {U : Type*} [Fintype U] [MeasurableSpace (Finset U)]
  [MeasurableSingletonClass (Finset U)]

/-- Conventions. The population mean `Ȳ = N⁻¹ ∑ᵢ yᵢ` (divisor `N`). (Copied verbatim from
RatioAndRegressionEstimators, Conventions.) -/
def popMean (y : U → ℝ) : ℝ :=
  (Fintype.card U : ℝ)⁻¹ * ∑ i, y i

/-- Conventions. The population covariance `S_YX = (N - 1)⁻¹ ∑ᵢ (yᵢ - Ȳ)(xᵢ - X̄)` (divisor
`N - 1`, read in `ℝ`); `popCov y y` is the population variance `S_Y²`. (Copied verbatim from
RatioAndRegressionEstimators, Conventions.) -/
def popCov (y x : U → ℝ) : ℝ :=
  ((Fintype.card U : ℝ) - 1)⁻¹ * ∑ i, (y i - popMean y) * (x i - popMean x)

/-- Conventions. The sample mean `ȳ(s) = |s|⁻¹ ∑_{i ∈ s} yᵢ`. (Copied verbatim from
RatioAndRegressionEstimators, Conventions.) -/
def sampleMean (y : U → ℝ) (s : Finset U) : ℝ :=
  (s.card : ℝ)⁻¹ * ∑ i ∈ s, y i

/-- Conventions. The sample covariance `s_YX(s) = (|s| - 1)⁻¹ ∑_{i ∈ s} (yᵢ - ȳ)(xᵢ - x̄)`
(divisor `|s| - 1`, read in `ℝ`). (Copied verbatim from RatioAndRegressionEstimators,
Conventions.) -/
def sampleCov (y x : U → ℝ) (s : Finset U) : ℝ :=
  ((s.card : ℝ) - 1)⁻¹ * ∑ i ∈ s, (y i - sampleMean y s) * (x i - sampleMean x s)

end RatioAndRegressionEstimators

/-! ## Definitions copied from GaussianLinearModels 4.1 -/

section Layouts

variable {ι G : Type*} [Fintype ι] [DecidableEq G]

/-- Conventions. The mean of the observations `y` in group `j` of the one-way layout `g`: the
cluster mean. (Copied verbatim from GaussianLinearModels 4.1.) -/
def groupMean (g : ι → G) (y : ι → ℝ) (j : G) : ℝ :=
  (∑ i with g i = j, y i) / (Finset.univ.filter fun i ↦ g i = j).card

/-- Conventions. The within-group sum of squares `∑ᵢ (yᵢ - ȳ_{g i})²`. (Copied verbatim from
GaussianLinearModels 4.1.) -/
def withinSS (g : ι → G) (y : ι → ℝ) : ℝ :=
  ∑ i, (y i - groupMean g y (g i)) ^ 2

/-- Conventions. The between-group sum of squares `∑ᵢ (ȳ_{g i} - ȳ)²`, with `ȳ` the grand mean.
(Copied verbatim from GaussianLinearModels 4.1.) -/
def betweenSS (g : ι → G) (y : ι → ℝ) : ℝ :=
  ∑ i, (groupMean g y (g i) - (∑ l, y l) / Fintype.card ι) ^ 2

end Layouts

/-! ## Clusters -/

section Clusters

variable {U κ : Type*} [Fintype U] [DecidableEq U] [Fintype κ] [DecidableEq κ]

/-- Conventions. The size `M_a` of cluster `a`: the number of units `i` with `c i = a`. -/
def clusterSize (c : U → κ) (a : κ) : ℕ :=
  (Finset.univ.filter fun i ↦ c i = a).card

/-- Conventions. The total `T_a = ∑_{c i = a} yᵢ` of cluster `a`. -/
def clusterTotal (c : U → κ) (y : U → ℝ) (a : κ) : ℝ :=
  ∑ i with c i = a, y i

/-- Conventions. The variance `S_a² = (M_a - 1)⁻¹ ∑_{c i = a} (yᵢ - ȳ_a)²` of cluster `a`
(divisor `M_a - 1`, read in `ℝ`). -/
def clusterVar (c : U → κ) (y : U → ℝ) (a : κ) : ℝ :=
  ((clusterSize c a : ℝ) - 1)⁻¹ * ∑ i with c i = a, (y i - groupMean c y a) ^ 2

/-- Conventions. The units of the clusters in `t`: the element sample of a cluster sample. -/
def clusterSample (c : U → κ) (t : Finset κ) : Finset U :=
  Finset.univ.filter fun i ↦ c i ∈ t

/-- Conventions. The intracluster correlation `ρ`: the mean of `(yᵢ - Ȳ)(yⱼ - Ȳ)` over the
ordered pairs of distinct units in a common cluster, divided by the mean of `(yᵢ - Ȳ)²` over
all units. Lean reads it as `0` when there is no such pair or `y` is constant. -/
def intraclusterCorr (c : U → κ) (y : U → ℝ) : ℝ :=
  ((∑ i, ∑ j, if i ≠ j ∧ c i = c j then (y i - popMean y) * (y j - popMean y) else 0) /
      ((Finset.univ.filter fun p : U × U ↦ p.1 ≠ p.2 ∧ c p.1 = c p.2).card : ℝ)) /
    ((∑ i, (y i - popMean y) ^ 2) / Fintype.card U)

/-! ### Layer 1: the intracluster correlation -/

/-- 1.1 For clusters all of size `M`, with `N` clusters: `M · betweenSS = (1 + (M - 1)ρ) · TSS`
with `TSS = ∑ᵢ (yᵢ - Ȳ)²`; equivalently `(M - 1)ρ · TSS = (M - 1) betweenSS - withinSS`, and in
mean squares `M²(N - 1) S_b² = (NM - 1)(1 + (M - 1)ρ) S²`. -/
theorem mul_betweenSS_eq_intraclusterCorr (c : U → κ) (y : U → ℝ) {M : ℕ}
    (hM : ∀ a, clusterSize c a = M) :
    (M : ℝ) * betweenSS c y =
        (1 + ((M : ℝ) - 1) * intraclusterCorr c y) * ∑ i, (y i - popMean y) ^ 2 ∧
      ((M : ℝ) - 1) * intraclusterCorr c y * ∑ i, (y i - popMean y) ^ 2 =
        ((M : ℝ) - 1) * betweenSS c y - withinSS c y ∧
      (M : ℝ) ^ 2 * ((Fintype.card κ : ℝ) - 1) * popCov (groupMean c y) (groupMean c y) =
        ((Fintype.card κ : ℝ) * M - 1) * (1 + ((M : ℝ) - 1) * intraclusterCorr c y) *
          popCov y y := by
  sorry

/-- 1.2 For clusters all of size `M ≥ 2`: `-1/(M - 1) ≤ ρ ≤ 1`; for nonconstant `y`, `ρ` is
`-1/(M - 1)` exactly when all cluster means are equal, and `1` exactly when every cluster is
constant. -/
theorem intraclusterCorr_mem_Icc (c : U → κ) (y : U → ℝ) {M : ℕ}
    (hM : ∀ a, clusterSize c a = M) (h2 : 2 ≤ M) :
    -1 / ((M : ℝ) - 1) ≤ intraclusterCorr c y ∧ intraclusterCorr c y ≤ 1 ∧
      (intraclusterCorr c y = -1 / ((M : ℝ) - 1) ↔
        (∃ i j, y i ≠ y j) ∧ ∀ a b, groupMean c y a = groupMean c y b) ∧
      (intraclusterCorr c y = 1 ↔
        (∃ i j, y i ≠ y j) ∧ ∀ i j, c i = c j → y i = y j) := by
  sorry

/-! ### Layer 2: one-stage cluster sampling -/

section ClusterSampling

variable [MeasurableSpace (Finset κ)] [MeasurableSingletonClass (Finset κ)]

/-- 2.1 Simple random sampling of `n` of the `N` clusters, all of size `M`, `1 ≤ n ≤ N`: the
mean of the observed units is the mean of the chosen cluster means; it is unbiased; its variance
is `(1 - n/N)/n · S_b²`, which equals
`(1 - n/N)/n · (NM - 1)/(M²(N - 1)) · (1 + (M - 1)ρ) S²`. -/
theorem moments_clusterSampleMean (c : U → κ) (y : U → ℝ) {M n : ℕ}
    (hM : ∀ a, clusterSize c a = M) (h1 : 1 ≤ n) (hn : n ≤ Fintype.card κ) :
    (∀ t : Finset κ, t.card = n →
        sampleMean y (clusterSample c t) = sampleMean (groupMean c y) t) ∧
      ∫ t, sampleMean y (clusterSample c t) ∂uniformOn {t : Finset κ | t.card = n} =
        popMean y ∧
      variance (fun t ↦ sampleMean y (clusterSample c t)) (uniformOn {t : Finset κ | t.card = n}) =
        (1 - (n : ℝ) / Fintype.card κ) / n * popCov (groupMean c y) (groupMean c y) ∧
      variance (fun t ↦ sampleMean y (clusterSample c t)) (uniformOn {t : Finset κ | t.card = n}) =
        (1 - (n : ℝ) / Fintype.card κ) / n *
          (((Fintype.card κ : ℝ) * M - 1) / ((M : ℝ) ^ 2 * ((Fintype.card κ : ℝ) - 1))) *
          (1 + ((M : ℝ) - 1) * intraclusterCorr c y) * popCov y y := by
  sorry

/-- 2.2 The exact design effect. For clusters all of size `M`, `1 ≤ n < N` and nonconstant `y`,
the variance of the cluster-sample mean divided by that of the mean of a simple random sample
of `nM` units is `(NM - 1)/(M(N - 1)) · (1 + (M - 1)ρ)`; it is at most `(NM - 1)/(N - 1)`; and
it is below `1` exactly when `ρ < -1/(NM - 1)`. -/
theorem designEffect_clusterSampling [MeasurableSpace (Finset U)]
    [MeasurableSingletonClass (Finset U)] (c : U → κ) (y : U → ℝ) {M n : ℕ}
    (hM : ∀ a, clusterSize c a = M) (h1 : 1 ≤ n) (hn : n < Fintype.card κ)
    (hy : ∃ i j, y i ≠ y j) :
    variance (fun t ↦ sampleMean y (clusterSample c t)) (uniformOn {t : Finset κ | t.card = n}) /
          variance (sampleMean y) (uniformOn {s : Finset U | s.card = n * M}) =
        ((Fintype.card κ : ℝ) * M - 1) / ((M : ℝ) * ((Fintype.card κ : ℝ) - 1)) *
          (1 + ((M : ℝ) - 1) * intraclusterCorr c y) ∧
      variance (fun t ↦ sampleMean y (clusterSample c t))
            (uniformOn {t : Finset κ | t.card = n}) /
          variance (sampleMean y) (uniformOn {s : Finset U | s.card = n * M}) ≤
        ((Fintype.card κ : ℝ) * M - 1) / ((Fintype.card κ : ℝ) - 1) ∧
      (variance (fun t ↦ sampleMean y (clusterSample c t))
            (uniformOn {t : Finset κ | t.card = n}) /
          variance (sampleMean y) (uniformOn {s : Finset U | s.card = n * M}) < 1 ↔
        intraclusterCorr c y < -1 / ((Fintype.card κ : ℝ) * M - 1)) := by
  sorry

end ClusterSampling

/-! ### Layer 3: stratified simple random sampling -/

section Stratified

variable [MeasurableSpace (Finset U)] [MeasurableSingletonClass (Finset U)]

/-- 3.1 The stratified design with `m a` units from stratum `a`: uniform on the sets of units
that meet each stratum `a` in exactly `m a` units. -/
def stratifiedDesign (c : U → κ) (m : κ → ℕ) : Measure (Finset U) :=
  uniformOn {s : Finset U | ∀ a, (s.filter fun i ↦ c i = a).card = m a}

/-- 3.1 The stratified mean `∑_a (M_a/N) ȳ_a(s)`, `ȳ_a(s)` the mean of the sampled units of
stratum `a`. -/
def stratifiedMean (c : U → κ) (y : U → ℝ) (s : Finset U) : ℝ :=
  ∑ a, (clusterSize c a : ℝ) / Fintype.card U * sampleMean y (s.filter fun i ↦ c i = a)

/-- 3.1 If `1 ≤ m a ≤ M_a` for every stratum, the stratified mean is unbiased with variance
`∑_a (M_a/N)² (1 - m_a/M_a)/m_a · S_a²`; if moreover every `m a ≥ 2`, replacing `S_a²` by the
sample variance in stratum `a` gives an unbiased estimate of that variance. -/
theorem moments_stratifiedMean (c : U → κ) (y : U → ℝ) (m : κ → ℕ)
    (hm : ∀ a, 1 ≤ m a ∧ m a ≤ clusterSize c a) :
    ∫ s, stratifiedMean c y s ∂stratifiedDesign c m = popMean y ∧
      variance (stratifiedMean c y) (stratifiedDesign c m) =
        ∑ a, ((clusterSize c a : ℝ) / Fintype.card U) ^ 2 *
          ((1 - (m a : ℝ) / clusterSize c a) / m a * clusterVar c y a) ∧
      ((∀ a, 2 ≤ m a) →
        ∫ s, ∑ a, ((clusterSize c a : ℝ) / Fintype.card U) ^ 2 *
            ((1 - (m a : ℝ) / clusterSize c a) / m a *
              sampleCov y y (s.filter fun i ↦ c i = a)) ∂stratifiedDesign c m =
          variance (stratifiedMean c y) (stratifiedDesign c m)) := by
  sorry

end Stratified

end Clusters

/-! ## Layer 4: systematic sampling -/

section Systematic

variable {n k : ℕ}

/-- 4. The row `j` of unit `u = i + k j` of the population `Fin (n * k)` (zero-based). -/
def sysRow (u : Fin (n * k)) : Fin n :=
  (finProdFinEquiv.symm u).1

/-- 4. The column `i` of unit `u = i + k j` of the population `Fin (n * k)`: the systematic
sample containing `u`. -/
def sysColumn (u : Fin (n * k)) : Fin k :=
  (finProdFinEquiv.symm u).2

/-- 4. The systematic sample with random start `i`: the units `i, i + k, …, i + (n - 1) k`. -/
def systematicSample (n k : ℕ) (i : Fin k) : Finset (Fin (n * k)) :=
  clusterSample (sysColumn (n := n) (k := k)) {i}

variable [MeasurableSpace (Finset (Fin (n * k)))] [MeasurableSingletonClass (Finset (Fin (n * k)))]

/-- 4. The systematic design: uniform on the `k` systematic samples. -/
def systematicDesign (n k : ℕ) [MeasurableSpace (Finset (Fin (n * k)))] :
    Measure (Finset (Fin (n * k))) :=
  uniformOn (Set.range (systematicSample n k))

/-- 4.1 With `N = nk`: the systematic sample mean is unbiased; its variance is
`((N - 1)/N) S² - ((n - 1)/n) S²_wsy = ((N - 1)/(N n)) (1 + (n - 1)ρ_w) S²`; for `n, k ≥ 1` the
variance of the simple random sample mean exceeds it by `((n - 1)/n)(S²_wsy - S²)`; and for
`n, k ≥ 1` and nonconstant `y`, systematic sampling has the smaller variance exactly when
`ρ_w < -1/(N - 1)`. -/
theorem moments_systematic (y : Fin (n * k) → ℝ) :
    ∫ s, sampleMean y s ∂systematicDesign n k = popMean y ∧
      variance (sampleMean y) (systematicDesign n k) =
        ((n : ℝ) * k - 1) / ((n : ℝ) * k) * popCov y y -
          ((n : ℝ) - 1) / n * popMean (clusterVar sysColumn y) ∧
      variance (sampleMean y) (systematicDesign n k) =
        ((n : ℝ) * k - 1) / ((n : ℝ) * k * n) *
          (1 + ((n : ℝ) - 1) * intraclusterCorr sysColumn y) * popCov y y ∧
      (1 ≤ n → 1 ≤ k →
        variance (sampleMean y) (uniformOn {s : Finset (Fin (n * k)) | s.card = n}) -
            variance (sampleMean y) (systematicDesign n k) =
          ((n : ℝ) - 1) / n * (popMean (clusterVar sysColumn y) - popCov y y)) ∧
      (1 ≤ n → 1 ≤ k → (∃ u v, y u ≠ y v) →
        (variance (sampleMean y) (systematicDesign n k) <
            variance (sampleMean y) (uniformOn {s : Finset (Fin (n * k)) | s.card = n}) ↔
          intraclusterCorr sysColumn y < -1 / ((n : ℝ) * k - 1))) := by
  sorry

/-- 4.2 With the `n` rows as strata and one unit drawn from each, for `n, k ≥ 1`: the systematic
variance is `((N - n)/(N n)) S²_wst (1 + (n - 1)ρ_wst)` and exceeds the stratified variance by
`((N - n)/(N n))(n - 1) ρ_wst S²_wst`, where `S²_wst` is the mean of the row variances and
`ρ_wst` the intracluster correlation, over the columns, of the deviations from the row means;
if `S²_wst > 0`, systematic sampling has the smaller variance exactly when
`ρ_wst < 0`. -/
theorem systematic_vs_stratified (y : Fin (n * k) → ℝ) (hn : 1 ≤ n) (hk : 1 ≤ k) :
    variance (sampleMean y) (systematicDesign n k) =
        ((n : ℝ) * k - n) / ((n : ℝ) * k * n) * popMean (clusterVar sysRow y) *
          (1 + ((n : ℝ) - 1) *
            intraclusterCorr sysColumn (fun u ↦ y u - groupMean sysRow y (sysRow u))) ∧
      variance (sampleMean y) (systematicDesign n k) -
          variance (stratifiedMean sysRow y) (stratifiedDesign sysRow fun _ ↦ 1) =
        ((n : ℝ) * k - n) / ((n : ℝ) * k * n) * ((n : ℝ) - 1) *
          intraclusterCorr sysColumn (fun u ↦ y u - groupMean sysRow y (sysRow u)) *
          popMean (clusterVar sysRow y) ∧
      (0 < popMean (clusterVar sysRow y) →
        (variance (sampleMean y) (systematicDesign n k) <
            variance (stratifiedMean sysRow y) (stratifiedDesign sysRow fun _ ↦ 1) ↔
          intraclusterCorr sysColumn (fun u ↦ y u - groupMean sysRow y (sysRow u)) < 0)) := by
  sorry

/-- 4.3 For the linear trend `y_u = a + b u` on `Fin (n * k)`, `n, k ≥ 1`: the variances of the
simple random, systematic and stratified (one unit per row) sample means are
`(k - 1)(nk + 1) b²/12`, `(k² - 1) b²/12` and `(k² - 1) b²/(12 n)`. -/
theorem variance_linearTrend (a b : ℝ) (hn : 1 ≤ n) (hk : 1 ≤ k) :
    variance (sampleMean fun u : Fin (n * k) ↦ a + b * ((u : ℕ) : ℝ))
        (uniformOn {s : Finset (Fin (n * k)) | s.card = n}) =
      ((k : ℝ) - 1) * ((n : ℝ) * k + 1) * b ^ 2 / 12 ∧
    variance (sampleMean fun u : Fin (n * k) ↦ a + b * ((u : ℕ) : ℝ)) (systematicDesign n k) =
      ((k : ℝ) ^ 2 - 1) * b ^ 2 / 12 ∧
    variance (stratifiedMean sysRow fun u : Fin (n * k) ↦ a + b * ((u : ℕ) : ℝ))
        (stratifiedDesign sysRow fun _ ↦ 1) =
      ((k : ℝ) ^ 2 - 1) * b ^ 2 / (12 * n) := by
  sorry

/-- 4.4 For `n ≥ 1` and `k ≥ 2` there is no estimator `v`, computed from the systematic sample
and the values of `y` on it, whose expectation is the variance of the systematic sample mean
for every population `y`. -/
theorem not_exists_unbiased_variance_systematic (hn : 1 ≤ n) (hk : 2 ≤ k) :
    ¬ ∃ v : Finset (Fin (n * k)) → (Fin (n * k) → ℝ) → ℝ,
      (∀ s y y', (∀ u ∈ s, y u = y' u) → v s y = v s y') ∧
        ∀ y, ∫ s, v s y ∂systematicDesign n k = variance (sampleMean y) (systematicDesign n k) := by
  sorry

/-- 4.5 A population put in a uniformly random order and then sampled systematically gives a
simple random sample: for `k ≥ 1` and every `f`, the average of `f (σ(sample i))` over all
permutations `σ` and starts `i` is the expectation of `f` under simple random sampling of
size `n`; hence the systematic variance averaged over the orders is `(1 - n/N)/n · S²`. -/
theorem sum_perm_systematicSample (hk : 1 ≤ k) (f : Finset (Fin (n * k)) → ℝ)
    (y : Fin (n * k) → ℝ) :
    (∑ σ : Equiv.Perm (Fin (n * k)), ∑ i : Fin k,
          f ((systematicSample n k i).map σ.toEmbedding)) / (((n * k).factorial : ℝ) * k) =
        ∫ s, f s ∂uniformOn {s : Finset (Fin (n * k)) | s.card = n} ∧
      (∑ σ : Equiv.Perm (Fin (n * k)),
          variance (sampleMean fun u ↦ y (σ u)) (systematicDesign n k)) /
          ((n * k).factorial : ℝ) =
        (1 - (n : ℝ) / ((n : ℝ) * k)) / n * popCov y y := by
  sorry

end Systematic

end TauCetiRoadmap.ClusterAndSystematicSampling
