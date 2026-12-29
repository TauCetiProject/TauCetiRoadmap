import Mathlib
import TauCeti.Combinatorics.Optimization.QuadraticBinary.Basic
import TauCeti.Probability.Distributions.Gibbs.Basic
import TauCeti.Probability.Exchangeability.Arrays.Basic
import TauCeti.Probability.PointProcess.Poisson.Construction

/-!
# The Sherrington–Kirkpatrick model and the Parisi formula: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, and it is definitive. This file
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the definitions they need; every definition has a real body. The forms are
suggestions. The README's remaining targets, API lists and Checks are not restated.

Tau Ceti supplies the spins (`TauCeti.spin`), the Gibbs law of an energy on a finite set
(`TauCeti.gibbs`), joint exchangeability of arrays (`TauCeti.Probability.JointlyExchangeable`) and
the law of a Poisson random measure (`MeasureTheory.Measure.poissonLaw`).

Configurations of `N` spins are `x : Fin N → Bool`; the spin `spin x i` is `−1` when `x i` is true
and `1` otherwise. A configuration has weight `exp(H(x) + Σ_i h_i σ_i)`, with a plus sign: `H` is a
centred Gaussian field of covariance `N ξ(R(x, y))`, and the fields `h_i` are independent with
law `κ` and independent of `H`. The Sherrington–Kirkpatrick model at inverse temperature `β` is
the mixture `ξ(x) = β² x² / 2`. Replicas, levels of a cascade and coordinates of arrays are
numbered from `0`.
-/

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Finset TauCeti TauCeti.Probability
open scoped NNReal ENNReal InnerProductSpace

namespace TauCetiRoadmap.SherringtonKirkpatrickModel

/-! ## Layer 1: the model and its free energy -/

/-- 1.1: the coefficients `β_p` of a mixed `p`-spin model: `β_0 = 0` and `Σ_p 2^p β_p² < ∞`. -/
structure Mixture where
  /-- The inverse temperature `β_p` of the pure `p`-spin term. -/
  coeff : ℕ → ℝ
  coeff_zero : coeff 0 = 0
  summable : Summable fun p ↦ 2 ^ p * coeff p ^ 2

namespace Mixture

/-- 1.1: the covariance function `ξ(x) = Σ_p β_p² x^p`. -/
def xi (ξ : Mixture) (x : ℝ) : ℝ := ∑' p, ξ.coeff p ^ 2 * x ^ p

/-- 1.1: the derivative `ξ'(x) = Σ_p p β_p² x^(p−1)`. -/
def dxi (ξ : Mixture) (x : ℝ) : ℝ := ∑' p : ℕ, p * ξ.coeff p ^ 2 * x ^ (p - 1)

/-- 1.1: `θ(x) = x ξ'(x) − ξ(x)`. -/
def theta (ξ : Mixture) (x : ℝ) : ℝ := x * ξ.dxi x - ξ.xi x

/-- 8.1: the mixture with the coefficient `β_p`, `p ≥ 1`, replaced by `b`. -/
def update (ξ : Mixture) (p : ℕ) (hp : p ≠ 0) (b : ℝ) : Mixture where
  coeff := Function.update ξ.coeff p b
  coeff_zero := by simp [Function.update_of_ne hp.symm, ξ.coeff_zero]
  summable := by
    refine (summable_congr_cofinite ?_).1 ξ.summable
    filter_upwards [(Set.finite_singleton p).compl_mem_cofinite] with k hk
    rw [Function.update_of_ne (by simpa using hk)]

/-- 8.3: condition (G). The constants and the powers `x^p` with `β_p ≠ 0` span a dense subspace
of the continuous functions on `[−1, 1]`. -/
def IsGeneric (ξ : Mixture) : Prop :=
  (Submodule.span ℝ {f : C(Set.Icc (-1 : ℝ) 1, ℝ) |
    ∃ p : ℕ, (p = 0 ∨ ξ.coeff p ≠ 0) ∧ ∀ x, f x = (x : ℝ) ^ p}).topologicalClosure = ⊤

end Mixture

/-- 1.1: the Sherrington–Kirkpatrick mixture at inverse temperature `β`: the only nonzero
coefficient is `β_2 = β / √2`, so that `ξ(x) = β² x² / 2`. -/
def skMixture (β : ℝ) : Mixture where
  coeff p := if p = 2 then β / √2 else 0
  coeff_zero := by simp
  summable := summable_of_ne_finset_zero (s := {2}) fun p hp ↦ by
    simp [show p ≠ 2 by simpa using hp]

variable {N : ℕ}

/-- 1.1: the overlap `R(x, y) = (1/N) Σ_i σ_i(x) σ_i(y)`; it is `0` when `N = 0`. -/
def overlap (x y : Fin N → Bool) : ℝ := (∑ i, spin x i * spin y i) / N

/-- 1.1: the covariance matrix `N ξ(R(x, y))` of the energy field. -/
def energyCovariance (ξ : Mixture) (N : ℕ) : Matrix (Fin N → Bool) (Fin N → Bool) ℝ :=
  Matrix.of fun x y ↦ N * ξ.xi (overlap x y)

/-- 1.1: a realisation of the disorder: the energy field and the external fields. -/
abbrev Disorder (N : ℕ) : Type := EuclideanSpace ℝ (Fin N → Bool) × (Fin N → ℝ)

/-- 1.1: the law of the disorder: a centred Gaussian field of covariance `N ξ(R)` and
independent external fields of law `κ`. -/
def disorderLaw (ξ : Mixture) (κ : Measure ℝ) (N : ℕ) : Measure (Disorder N) :=
  (multivariateGaussian 0 (energyCovariance ξ N)).prod (Measure.pi fun _ ↦ κ)

/-- 1.1: the exponent `H(x) + Σ_i h_i σ_i(x)`. -/
def exponent (ω : Disorder N) (x : Fin N → Bool) : ℝ := ω.1 x + ∑ i, ω.2 i * spin x i

/-- 1.1: the partition function `Z_N = Σ_x exp(H(x) + Σ_i h_i σ_i(x))`. -/
def partitionFunction (ω : Disorder N) : ℝ := ∑ x, Real.exp (exponent ω x)

/-- 1.1: the (random) Gibbs law, of mass proportional to `exp(H(x) + Σ_i h_i σ_i(x))`. -/
def gibbsLaw (ω : Disorder N) : Measure (Fin N → Bool) := gibbs (fun x ↦ -exponent ω x) 1

instance (ω : Disorder N) : IsProbabilityMeasure (gibbsLaw ω) :=
  inferInstanceAs (IsProbabilityMeasure (gibbs _ _))

/-- 1.1: the free energy `F_N = (1/N) E log Z_N`. -/
def freeEnergy (ξ : Mixture) (κ : Measure ℝ) (N : ℕ) : ℝ :=
  (∫ ω, Real.log (partitionFunction ω) ∂disorderLaw ξ κ N) / N

/-- 1.1: the average `ν(f) = E⟨f⟩` of a function of `n` replicas. -/
def replicaMean (ξ : Mixture) (κ : Measure ℝ) {n : ℕ} (f : (Fin n → Fin N → Bool) → ℝ) : ℝ :=
  ∫ ω, ∫ s, f s ∂(Measure.pi fun _ : Fin n ↦ gibbsLaw ω) ∂disorderLaw ξ κ N

/-- 1.1: the law of the array of overlaps of infinitely many replicas. -/
def overlapArrayLaw (ξ : Mixture) (κ : Measure ℝ) (N : ℕ) : Measure (ℕ × ℕ → ℝ) :=
  (disorderLaw ξ κ N).bind fun ω ↦
    (Measure.infinitePi fun _ : ℕ ↦ gibbsLaw ω).map fun s p ↦ overlap (s p.1) (s p.2)

/-- 1.4: concentration of `log Σ_s w_s e^{g_s}` for a centred Gaussian vector `g` of variances at
most `a`. -/
theorem measureReal_le_abs_log_sum_exp_sub_integral_le {S : Type*} [Fintype S] [DecidableEq S]
    [Nonempty S] {C : Matrix S S ℝ} (hC : C.PosSemidef) {a : ℝ} (ha : 0 < a)
    (hCa : ∀ s, C s s ≤ a) {w : S → ℝ} (hw : ∀ s, 0 < w s) {t : ℝ} (ht : 0 ≤ t) :
    (multivariateGaussian 0 C).real
        {g | t ≤ |Real.log (∑ s, w s * Real.exp (g s)) -
          ∫ g', Real.log (∑ s, w s * Real.exp (g' s)) ∂multivariateGaussian 0 C|} ≤
      2 * Real.exp (-(t ^ 2 / (2 * a))) :=
  sorry

/-- 1.5: if `ξ` is convex on `[−1, 1]`, then `N F_N` is superadditive. -/
theorem freeEnergy_superadditive (ξ : Mixture) (hξ : ConvexOn ℝ (Set.Icc (-1) 1) ξ.xi)
    (κ : Measure ℝ) [IsProbabilityMeasure κ] (hκ : Integrable id κ) (M N : ℕ) :
    M * freeEnergy ξ κ M + N * freeEnergy ξ κ N ≤
      (M + N : ℕ) * freeEnergy ξ κ (M + N) :=
  sorry

/-! ## Layer 2: the Sherrington–Kirkpatrick model at high temperature -/

/-- 2.1: the replica-symmetric functional
`log 2 + E log cosh(β z √q + h) + β² (1 − q)² / 4`. -/
def rsFunctional (β : ℝ) (κ : Measure ℝ) (q : ℝ) : ℝ :=
  Real.log 2 + ∫ h, ∫ z, Real.log (Real.cosh (β * z * √q + h)) ∂gaussianReal 0 1 ∂κ +
    β ^ 2 / 4 * (1 - q) ^ 2

/-- 2.1: the replica-symmetric overlap: the largest solution in `[0, 1]` of
`q = E tanh²(β z √q + h)`. -/
def rsOverlap (β : ℝ) (κ : Measure ℝ) : ℝ :=
  sSup {q ∈ Set.Icc (0 : ℝ) 1 |
    q = ∫ h, ∫ z, Real.tanh (β * z * √q + h) ^ 2 ∂gaussianReal 0 1 ∂κ}

/-- 2.7: `q̂ = E tanh⁴(β z √q + h)` at the replica-symmetric overlap `q`. -/
def rsFourthMoment (β : ℝ) (κ : Measure ℝ) : ℝ :=
  ∫ h, ∫ z, Real.tanh (β * z * √(rsOverlap β κ) + h) ^ 4 ∂gaussianReal 0 1 ∂κ

/-- 2.1: the replica-symmetric equation has exactly one solution unless the field vanishes and
`|β| > 1`. -/
theorem existsUnique_rsOverlap (β : ℝ) (κ : Measure ℝ) [IsProbabilityMeasure κ]
    (h : |β| ≤ 1 ∨ κ ≠ Measure.dirac 0) :
    ∃! q, q ∈ Set.Icc (0 : ℝ) 1 ∧
      q = ∫ h, ∫ z, Real.tanh (β * z * √q + h) ^ 2 ∂gaussianReal 0 1 ∂κ :=
  sorry

/-- 2.2: Guerra's replica-symmetric bound. -/
theorem freeEnergy_le_rsFunctional (β : ℝ) (κ : Measure ℝ) [IsProbabilityMeasure κ]
    (hκ : Integrable id κ) {q : ℝ} (hq : q ∈ Set.Icc (0 : ℝ) 1) (hN : 0 < N) :
    freeEnergy (skMixture β) κ N ≤ rsFunctional β κ q :=
  sorry

/-- 2.3: for `0 ≤ β < 1/2` the overlap of two replicas has Gaussian fluctuations around `q` at
every `N`. -/
theorem replicaMean_exp_overlap_sub_sq_le {β t : ℝ} (hβ : 0 ≤ β) (ht : 0 ≤ t)
    (h : 2 * t + 4 * β ^ 2 < 1) (κ : Measure ℝ) [IsProbabilityMeasure κ] (hκ : Integrable id κ) :
    replicaMean (N := N) (n := 2) (skMixture β) κ
        (fun s ↦ Real.exp (t * N * (overlap (s 0) (s 1) - rsOverlap β κ) ^ 2)) ≤
      1 / √(1 - 2 * t - 4 * β ^ 2) :=
  sorry

/-- 2.3: for `0 ≤ β ≤ β₀ < 1/2` the free energy is within `K / N` of its replica-symmetric value,
with `K` depending on `β₀` only. -/
theorem exists_abs_freeEnergy_sub_rsFunctional_le {β₀ : ℝ} (hβ₀ : β₀ < 1 / 2) :
    ∃ K, ∀ β, 0 ≤ β → β ≤ β₀ → ∀ (κ : Measure ℝ) [IsProbabilityMeasure κ], Integrable id κ →
      ∀ N : ℕ, 0 < N →
        |freeEnergy (skMixture β) κ N - rsFunctional β κ (rsOverlap β κ)| ≤ K / N :=
  sorry

/-- 2.5: an explicit version of the decorrelation of the spins: for each `n` there is `K` such
that, whatever the mixture, the field and `q`, the spins of `n` distinct sites satisfy
`E(⟨σ_{i_1} ⋯ σ_{i_n}⟩ − ⟨σ_{i_1}⟩ ⋯ ⟨σ_{i_n}⟩)² ≤ K ν((R_{1,2} − q)²)`. -/
theorem exists_integral_sq_integral_prod_spin_sub_le (n : ℕ) :
    ∃ K, ∀ (ξ : Mixture) (κ : Measure ℝ) [IsProbabilityMeasure κ] (N : ℕ) (i : Fin n ↪ Fin N),
      ∀ q ∈ Set.Icc (0 : ℝ) 1,
        ∫ ω, (∫ x, ∏ k, spin x (i k) ∂gibbsLaw ω - ∏ k, ∫ x, spin x (i k) ∂gibbsLaw ω) ^ 2
            ∂disorderLaw ξ κ N ≤
          K * replicaMean (N := N) (n := 2) ξ κ fun s ↦ (overlap (s 0) (s 1) - q) ^ 2 :=
  sorry

/-- 2.7: the second moment of the overlap to order `1/N`, for `0 ≤ β < 1/2`:
`ν((R_{1,2} − q)²) = A² + 2 B² + C² + O(N^{−3/2})`. -/
theorem exists_abs_replicaMean_overlap_sub_sq_sub_le {β : ℝ} (hβ : 0 ≤ β) (hβ' : β < 1 / 2)
    (κ : Measure ℝ) [IsProbabilityMeasure κ] (hκ : Integrable id κ) :
    ∃ K, ∀ N : ℕ, 0 < N →
      let q := rsOverlap β κ
      let r := rsFourthMoment β κ
      let a := (1 - 2 * q + r) / (1 - β ^ 2 * (1 - 2 * q + r))
      let b := (q - r) / ((1 - β ^ 2 * (1 - 2 * q + r)) * (1 - β ^ 2 * (1 - 4 * q + 3 * r)))
      let c := (r - q ^ 2 + β ^ 2 * (r - q ^ 2) * a + 2 * β ^ 2 * (2 * q + q ^ 2 - 3 * r) * b) /
        (1 - β ^ 2 * (1 - 4 * q + 3 * r))
      |(replicaMean (N := N) (n := 2) (skMixture β) κ fun s ↦
          (overlap (s 0) (s 1) - q) ^ 2) - (a + 2 * b + c) / N| ≤ K / (N : ℝ) ^ (3 / 2 : ℝ) :=
  sorry

/-- 2.8: beyond the Almeida–Thouless line the overlap does not concentrate at `q` at the rate of
2.3. -/
theorem exists_le_replicaMean_abs_overlap_sub_pow_three {β : ℝ} (hβ : 0 < β) (κ : Measure ℝ)
    [IsProbabilityMeasure κ] (hκ : Integrable id κ) (hκ₀ : κ ≠ Measure.dirac 0)
    (hAT : 1 < β ^ 2 * (1 - 2 * rsOverlap β κ + rsFourthMoment β κ)) :
    ∃ δ > 0, ∀ᶠ N : ℕ in atTop,
      (δ * replicaMean (N := N) (n := 2) (skMixture β) κ
          (fun s ↦ (overlap (s 0) (s 1) - rsOverlap β κ) ^ 2) ≤
        replicaMean (N := N) (n := 2) (skMixture β) κ
          fun s ↦ |overlap (s 0) (s 1) - rsOverlap β κ| ^ 3) ∧
      δ / N ≤ replicaMean (N := N) (n := 2) (skMixture β) κ
        fun s ↦ (overlap (s 0) (s 1) - rsOverlap β κ) ^ 2 :=
  sorry

/-! ## Layer 3: overlap arrays and asymptotic Gibbs measures -/

section Arrays

variable {Ω H : Type*} [MeasurableSpace Ω] [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [MeasurableSpace H]

/-- 3.1: the law of the Gram array of an i.i.d. sample from a random probability measure `G` on a
Hilbert space. -/
def gramLaw (P : Measure Ω) (G : Kernel Ω H) [IsMarkovKernel G] : Measure (ℕ × ℕ → ℝ) :=
  P.bind fun ω ↦ (Measure.infinitePi fun _ : ℕ ↦ G ω).map fun s p ↦ ⟪s p.1, s p.2⟫_ℝ

/-- 3.5: the Ghirlanda–Guerra identities for the law `ρ` of an array. The test function `f`
depends only on the entries off the diagonal with both indices below `n`. -/
def GhirlandaGuerra (ρ : Measure (ℕ × ℕ → ℝ)) : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ f : (ℕ × ℕ → ℝ) → ℝ, Measurable f → (∃ C, ∀ r, |f r| ≤ C) →
    (∀ r r', (∀ i < n, ∀ j < n, i ≠ j → r (i, j) = r' (i, j)) → f r = f r') →
    ∀ ψ : ℝ → ℝ, Measurable ψ → (∃ C, ∀ x, |ψ x| ≤ C) →
      ∫ r, f r * ψ (r (0, n)) ∂ρ =
        1 / n * ((∫ r, f r ∂ρ) * ∫ r, ψ (r (0, 1)) ∂ρ) +
          1 / n * ∑ l ∈ Finset.Ico 1 n, ∫ r, f r * ψ (r (0, l)) ∂ρ

/-- 3.2: `ℓ²` carries its Borel σ-algebra. -/
instance : MeasurableSpace (lp (fun _ : ℕ ↦ ℝ) 2) := borel _

instance : BorelSpace (lp (fun _ : ℕ ↦ ℝ) 2) := ⟨rfl⟩

/-- 3.2: the Dovbysh–Sudakov representation: a jointly exchangeable array that is almost surely
positive semidefinite is the Gram array of an i.i.d. sample from a random measure on `ℓ²`, plus an
independent-of-position nonnegative diagonal. -/
theorem exists_isMarkovKernel_eq_bind_map_gram (ρ : Measure (ℕ × ℕ → ℝ)) [IsProbabilityMeasure ρ]
    (hexch : JointlyExchangeable ρ fun p r ↦ r p)
    (hpsd : ∀ᵐ r ∂ρ, ∀ n, (Matrix.of fun i j : Fin n ↦ r (i, j)).PosSemidef) :
    ∃ (η : Kernel unitInterval (lp (fun _ : ℕ ↦ ℝ) 2 × ℝ≥0)) (_ : IsMarkovKernel η),
      ρ = (volume : Measure unitInterval).bind fun w ↦
        (Measure.infinitePi fun _ : ℕ ↦ η w).map fun s p ↦
          ⟪(s p.1).1, (s p.2).1⟫_ℝ + if p.1 = p.2 then ((s p.1).2 : ℝ) else 0 :=
  sorry

end Arrays

/-! ## Layer 4: Poisson–Dirichlet laws and Ruelle probability cascades -/

/-- 4.1: the intensity `ζ x^(−1−ζ) dx` on `(0, ∞)`. -/
def zetaIntensity (ζ : ℝ) : Measure ℝ :=
  (volume.restrict (Set.Ioi 0)).withDensity fun x ↦ ENNReal.ofReal (ζ * x ^ (-1 - ζ))

instance (ζ : ℝ) : SigmaFinite (zetaIntensity ζ) :=
  SigmaFinite.withDensity_ofReal _

/-- 4.1: the points of a counting measure on `(0, ∞)` in decreasing order, with multiplicity. -/
def rankedPoints (M : Measure ℝ) (n : ℕ) : ℝ :=
  sSup {t : ℝ | 0 < t ∧ (n : ℝ≥0∞) < M (Set.Ici t)}

/-- 4.1: the law of the ranked points of the Poisson process of intensity `ζ x^(−1−ζ) dx`. -/
def zetaPointsLaw (ζ : ℝ) : Measure (ℕ → ℝ) :=
  (zetaIntensity ζ).poissonLaw.map rankedPoints

/-- 4.1: ranking the points of a measure is measurable. -/
theorem measurable_rankedPoints : Measurable rankedPoints :=
  sorry

/-- 4.1: `zetaPointsLaw ζ` is a probability measure. -/
instance (ζ : ℝ) : IsProbabilityMeasure (zetaPointsLaw ζ) :=
  (Measure.isProbabilityMeasure_map_iff measurable_rankedPoints.aemeasurable).2 inferInstance

/-- 4.1: the Poisson–Dirichlet law `PD(ζ)`, `0 < ζ < 1`: the ranked points divided by their sum. -/
def poissonDirichletLaw (ζ : ℝ) : Measure (ℕ → ℝ) :=
  (zetaPointsLaw ζ).map fun u n ↦ u n / ∑' m, u m

/-- 4.3: the points of a cascade with `r` levels: a sequence for every vertex of depth `p < r`
of the tree `ℕ⁰ ∪ ℕ¹ ∪ ⋯ ∪ ℕ^r`. -/
abbrev CascadePoints (r : ℕ) : Type := (v : Σ p : Fin r, (Fin p → ℕ)) → ℕ → ℝ

/-- 4.3: the law of the points of a cascade: independent over the vertices, of law
`zetaPointsLaw (ζ p)` at depth `p`. -/
def cascadeLaw {r : ℕ} (ζ : Fin r → ℝ) : Measure (CascadePoints r) :=
  Measure.infinitePi fun v ↦ zetaPointsLaw (ζ v.1)

/-- 4.3: the weight `w_α = Π_p u_{α_0 … α_p}` of the leaf `α ∈ ℕ^r`. -/
def cascadeWeight {r : ℕ} (u : CascadePoints r) (α : Fin r → ℕ) : ℝ :=
  ∏ p : Fin r, u ⟨p, fun j ↦ α (j.castLE p.isLt.le)⟩ (α p)

/-- 4.3: the number `α ∧ β` of common vertices, without the root, of the paths to two leaves. -/
def commonDepth {r : ℕ} (α β : Fin r → ℕ) : ℕ :=
  (univ.filter fun p : Fin r ↦ ∀ j ≤ p, α j = β j).card

open Classical in
/-- 4.3: the random law `v_α = w_α / Σ w` on the leaves; where the weights are not positive with
a finite sum, an event of probability `0` for `0 < ζ_0 < ⋯ < ζ_{r−1} < 1`, a point mass. -/
def cascadeLeafLaw {r : ℕ} (u : CascadePoints r) : Measure (Fin r → ℕ) :=
  let m := Measure.sum fun α ↦
    ENNReal.ofReal (cascadeWeight u α / ∑' β, cascadeWeight u β) • Measure.dirac α
  if IsProbabilityMeasure m then m else Measure.dirac 0

instance {r : ℕ} (u : CascadePoints r) : IsProbabilityMeasure (cascadeLeafLaw u) := by
  unfold cascadeLeafLaw
  dsimp only
  split_ifs with h
  exacts [h, inferInstance]

/-- 4.4: the law of the overlap array `q_{α^l ∧ α^{l'}}` of leaves sampled from a cascade. -/
def cascadeOverlapLaw {r : ℕ} (ζ : Fin r → ℝ) (q : ℕ → ℝ) : Measure (ℕ × ℕ → ℝ) :=
  (cascadeLaw ζ).bind fun u ↦
    (Measure.infinitePi fun _ : ℕ ↦ cascadeLeafLaw u).map fun s p ↦
      q (commonDepth (s p.1) (s p.2))

/-- 4.5: the Ruelle probability cascades satisfy the Ghirlanda–Guerra identities, for every choice
of the levels `q`. -/
theorem ghirlandaGuerra_cascadeOverlapLaw {r : ℕ} {ζ : Fin r → ℝ} (hζ : StrictMono ζ)
    (hζ₀ : ∀ p, 0 < ζ p) (hζ₁ : ∀ p, ζ p < 1) (q : ℕ → ℝ) :
    GhirlandaGuerra (cascadeOverlapLaw ζ q) :=
  sorry

/-! ## Layer 5: consequences of the Ghirlanda–Guerra identities -/

section Ultrametricity

variable {Ω H : Type*} [MeasurableSpace Ω] [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [CompleteSpace H] [SecondCountableTopology H] [MeasurableSpace H] [BorelSpace H]
  (P : Measure Ω) [IsProbabilityMeasure P] (G : Kernel Ω H) [IsMarkovKernel G]

/-- 5.1: Talagrand's positivity principle. -/
theorem GhirlandaGuerra.ae_nonneg (hG : ∀ᵐ ω ∂P, ∀ᵐ σ ∂G ω, ‖σ‖ ≤ 1)
    (h : GhirlandaGuerra (gramLaw P G)) : ∀ᵐ r ∂gramLaw P G, 0 ≤ r (0, 1) :=
  sorry

/-- 5.1: the random measure is carried by a sphere of nonrandom radius, whose square is the
essential supremum of the overlap. -/
theorem GhirlandaGuerra.ae_norm_sq_eq (hG : ∀ᵐ ω ∂P, ∀ᵐ σ ∂G ω, ‖σ‖ ≤ 1)
    (h : GhirlandaGuerra (gramLaw P G)) :
    ∀ᵐ ω ∂P, ∀ᵐ σ ∂G ω, ‖σ‖ ^ 2 = essSup (fun r ↦ r (0, 1)) (gramLaw P G) :=
  sorry

/-- 5.4: Panchenko's ultrametricity theorem. -/
theorem GhirlandaGuerra.ae_min_le (hG : ∀ᵐ ω ∂P, ∀ᵐ σ ∂G ω, ‖σ‖ ≤ 1)
    (h : GhirlandaGuerra (gramLaw P G)) :
    ∀ᵐ r ∂gramLaw P G, min (r (0, 2)) (r (1, 2)) ≤ r (0, 1) :=
  sorry

/-- 5.5: under the Ghirlanda–Guerra identities the law of one overlap determines the law of the
whole array. -/
theorem GhirlandaGuerra.gramLaw_eq {Ω' H' : Type*} [MeasurableSpace Ω'] [NormedAddCommGroup H']
    [InnerProductSpace ℝ H'] [CompleteSpace H'] [SecondCountableTopology H'] [MeasurableSpace H']
    [BorelSpace H'] (P' : Measure Ω') [IsProbabilityMeasure P'] (G' : Kernel Ω' H')
    [IsMarkovKernel G'] (hG : ∀ᵐ ω ∂P, ∀ᵐ σ ∂G ω, ‖σ‖ ≤ 1)
    (hG' : ∀ᵐ ω ∂P', ∀ᵐ σ ∂G' ω, ‖σ‖ ≤ 1) (h : GhirlandaGuerra (gramLaw P G))
    (h' : GhirlandaGuerra (gramLaw P' G'))
    (heq : (gramLaw P G).map (fun r ↦ r (0, 1)) = (gramLaw P' G').map fun r ↦ r (0, 1)) :
    gramLaw P G = gramLaw P' G' :=
  sorry

end Ultrametricity

/-! ## Layer 6: the Parisi functional and Guerra's bound -/

/-- 6.1: an order parameter with finitely many levels: `0 ≤ ζ_0 ≤ ⋯ ≤ ζ_{r−1} ≤ ζ_r = 1` and
`0 = q_0 ≤ q_1 ≤ ⋯ ≤ q_r = 1`. -/
structure OrderParameter where
  /-- The number of levels. -/
  r : ℕ
  /-- The values `ζ_0, …, ζ_r` of the distribution function. -/
  zeta : ℕ → ℝ
  /-- The points `q_0, …, q_r`. -/
  q : ℕ → ℝ
  zeta_nonneg : 0 ≤ zeta 0
  zeta_le : ∀ p < r, zeta p ≤ zeta (p + 1)
  zeta_last : zeta r = 1
  q_zero : q 0 = 0
  q_le : ∀ p < r, q p ≤ q (p + 1)
  q_last : q r = 1

/-- 6.1: the probability measure `Σ_p (ζ_p − ζ_{p−1}) δ_{q_p}`, with `ζ_{−1} = 0`. -/
def OrderParameter.measure (o : OrderParameter) : Measure ℝ :=
  ∑ p ∈ range (o.r + 1),
    ENNReal.ofReal (o.zeta p - if p = 0 then 0 else o.zeta (p - 1)) • Measure.dirac (o.q p)

/-- 6.1: one step of the Parisi recursion, `f ↦ (1/m) log E exp(m f(x + z √v))` with `z` standard
Gaussian, and `E f(x + z √v)` when `m = 0`. -/
def parisiStep (m v : ℝ) (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  if m = 0 then ∫ z, f (x + z * √v) ∂gaussianReal 0 1
  else Real.log (∫ z, Real.exp (m * f (x + z * √v)) ∂gaussianReal 0 1) / m

/-- 6.1: the recursion from level `r` down to level `r − k`, started from `log (2 cosh x)`. -/
def parisiRecursion (ξ : Mixture) (o : OrderParameter) : ℕ → ℝ → ℝ
  | 0 => fun x ↦ Real.log (2 * Real.cosh x)
  | k + 1 => parisiStep (o.zeta (o.r - (k + 1)))
      (ξ.dxi (o.q (o.r - k)) - ξ.dxi (o.q (o.r - (k + 1)))) (parisiRecursion ξ o k)

/-- 6.1: the Parisi functional `𝒫(ζ)`. -/
def parisiFunctional (ξ : Mixture) (κ : Measure ℝ) (o : OrderParameter) : ℝ :=
  ∫ h, ∫ z, parisiRecursion ξ o o.r (h + z * √(ξ.dxi 0)) ∂gaussianReal 0 1 ∂κ -
    1 / 2 * ∑ p ∈ range o.r, o.zeta p * (ξ.theta (o.q (p + 1)) - ξ.theta (o.q p))

/-- 6.2: the Parisi functional is Lipschitz in the distribution function. -/
theorem abs_parisiFunctional_sub_le (ξ : Mixture) (κ : Measure ℝ) [IsProbabilityMeasure κ]
    (hκ : Integrable id κ) (o o' : OrderParameter) :
    |parisiFunctional ξ κ o - parisiFunctional ξ κ o'| ≤
      deriv ξ.dxi 1 / 2 * ∫ t in (0 : ℝ)..1,
        |o.measure.real (Set.Iic t) - o'.measure.real (Set.Iic t)| :=
  sorry

/-- 6.6: Guerra's replica-symmetry-breaking bound. -/
theorem limsup_freeEnergy_le_parisiFunctional (ξ : Mixture) (κ : Measure ℝ)
    [IsProbabilityMeasure κ] (hκ : Integrable id κ) (o : OrderParameter) :
    limsup (freeEnergy ξ κ) atTop ≤ parisiFunctional ξ κ o :=
  sorry

/-! ## Layer 7: the Parisi formula -/

/-- 7.3: the Parisi formula. -/
theorem tendsto_freeEnergy (ξ : Mixture) (κ : Measure ℝ) [IsProbabilityMeasure κ]
    (hκ : Integrable id κ) :
    Tendsto (freeEnergy ξ κ) atTop (𝓝 (⨅ o : OrderParameter, parisiFunctional ξ κ o)) :=
  sorry

/-! ## Layer 8: generic models and universality -/

/-- 8.1: the Parisi formula is differentiable in each `β_p`, `p ≥ 1`, and its derivative is the
limit of `β_p (1 − E⟨R_{1,2}^p⟩)`. -/
theorem exists_hasDerivAt_iInf_parisiFunctional (ξ : Mixture) (κ : Measure ℝ)
    [IsProbabilityMeasure κ] (hκ : Integrable id κ) {p : ℕ} (hp : p ≠ 0) :
    ∃ d, HasDerivAt (fun b ↦ ⨅ o : OrderParameter, parisiFunctional (ξ.update p hp b) κ o) d
        (ξ.coeff p) ∧
      Tendsto (fun N ↦ ξ.coeff p *
        (1 - replicaMean (N := N) (n := 2) ξ κ fun s ↦ overlap (s 0) (s 1) ^ p)) atTop (𝓝 d) :=
  sorry

/-- 8.3: in a generic model the law of the overlap array converges, and its limit satisfies the
Ghirlanda–Guerra identities and is ultrametric. Convergence in law is tested on bounded
continuous functions of finitely many entries. -/
theorem Mixture.IsGeneric.exists_tendsto_overlapArrayLaw {ξ : Mixture} (hξ : ξ.IsGeneric)
    (κ : Measure ℝ) [IsProbabilityMeasure κ] (hκ : Integrable id κ) :
    ∃ (ρ : Measure (ℕ × ℕ → ℝ)) (_ : IsProbabilityMeasure ρ), GhirlandaGuerra ρ ∧
      (∀ᵐ r ∂ρ, min (r (0, 2)) (r (1, 2)) ≤ r (0, 1)) ∧
      ∀ (n : ℕ) (f : (Fin n × Fin n → ℝ) → ℝ), Continuous f → (∃ C, ∀ r, |f r| ≤ C) →
        Tendsto (fun N ↦ ∫ r, f (fun p ↦ r (p.1, p.2)) ∂overlapArrayLaw ξ κ N) atTop
          (𝓝 (∫ r, f (fun p ↦ r (p.1, p.2)) ∂ρ)) :=
  sorry

/-- 8.4: universality in the disorder: the free energy of the model with exponent
`(b / √N) Σ_{i,j} x_{ij} σ_i σ_j + Σ_i h_i σ_i` differs from that of the Gaussian model by at most
`3 b³ E|x|³ / √N`, for `x_{ij}` independent of law `μ`, centred, of variance `1` and with a third
moment. -/
theorem abs_integral_log_sum_exp_sub_freeEnergy_le (μ κ : Measure ℝ) [IsProbabilityMeasure μ]
    [IsProbabilityMeasure κ] (hμ : MemLp id 3 μ) (hμ₁ : ∫ x, x ∂μ = 0) (hμ₂ : ∫ x, x ^ 2 ∂μ = 1)
    (hκ : Integrable id κ) {b : ℝ} (hb : 0 ≤ b) (hN : 0 < N) :
    |(∫ ω : (Fin N × Fin N → ℝ) × (Fin N → ℝ), Real.log (∑ x : Fin N → Bool,
          Real.exp (b / √N * ∑ i, ∑ j, ω.1 (i, j) * spin x i * spin x j +
            ∑ i, ω.2 i * spin x i))
        ∂(Measure.pi fun _ ↦ μ).prod (Measure.pi fun _ ↦ κ)) / N -
      freeEnergy (skMixture (√2 * b)) κ N| ≤ 3 * b ^ 3 * (∫ x, |x| ^ 3 ∂μ) / √N :=
  sorry

end TauCetiRoadmap.SherringtonKirkpatrickModel
