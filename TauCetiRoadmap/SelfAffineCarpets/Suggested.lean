import Mathlib
import TauCeti.Topology.MetricSpace.BoxCountingDimension
import TauCeti.Topology.MetricSpace.IteratedFunctionSystem.CodingMap

/-!
# Self-affine carpets: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems against
the pinned Mathlib and Tau Ceti, each target with `sorry`, together with the definitions they need.
A pattern is a finite set `D` of cells of the `n × m` grid, `2 ≤ m ≤ n`; the carpet is an attractor
of the system of the maps `(x, y) ↦ ((x + a) / n, (y + b) / m)`, `(a, b) ∈ D`, an iterated function
system `TauCeti.IFS` in the sense of Tau Ceti, whose attractor predicate `TauCeti.IFS.IsAttractor`
and box-counting dimensions `TauCeti.upperBoxDim`, `TauCeti.lowerBoxDim` are used as they are.
`eq_range_digitMap` (1.2) is a consequence of Tau Ceti's coding map and is proved here; it is not a
target.

The headlines are `boxDim_carpet` (both box-counting dimensions of a carpet equal
`log R / log m + log (#D / R) / log n`), `dimH_carpet` (McMullen's formula for the Hausdorff
dimension), `dimH_eq_upperBoxDim_iff` (for `m < n`, the Hausdorff and box-counting dimensions
agree exactly for uniform fibres) and `hausdorffMeasure_carpet_eq_top` (for non-uniform fibres
and `m < n`, the Hausdorff measure in the dimension is infinite, and every countable cover of
the carpet has a piece of infinite measure).
-/

noncomputable section

open MeasureTheory Metric Set Filter TauCeti
open scoped ENNReal NNReal Topology

namespace TauCetiRoadmap.SelfAffineCarpets

/-! ## Layer 1: Carpets and approximate squares -/

variable {n m : ℕ}

/-- 1.1 The affine map of the cell `d = (a, b)`: `(x, y) ↦ ((x + a) / n, (y + b) / m)`. -/
def carpetMap (n m : ℕ) (d : Fin n × Fin m) (z : ℝ × ℝ) : ℝ × ℝ :=
  ((z.1 + (d.1 : ℕ)) / n, (z.2 + (d.2 : ℕ)) / m)

/-- 1.1 The carpet system of a pattern `D`: the maps `carpetMap n m d`, `d ∈ D`, each with
ratio `1 / m` for the maximum distance on `ℝ × ℝ`, an iterated function system in the sense of
`TauCeti.IFS`. -/
def carpetIFS (hm : 2 ≤ m) (hmn : m ≤ n) (D : Finset (Fin n × Fin m)) : IFS D (ℝ × ℝ) where
  toFun := fun d => carpetMap n m d
  ratio := fun _ => (m : ℝ≥0)⁻¹
  ratio_pos := fun _ => by
    have : (0 : ℝ≥0) < m := by exact_mod_cast (show 0 < m by omega)
    exact inv_pos.2 this
  ratio_lt_one := fun _ => by
    have : (1 : ℝ≥0) < m := by exact_mod_cast (show 1 < m by omega)
    exact inv_lt_one_of_one_lt₀ this
  lipschitz := fun d => LipschitzWith.of_dist_le_mul fun z w => by
    have hm0 : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
    have hmn' : (m : ℝ) ≤ n := by exact_mod_cast hmn
    have hn0 : (0 : ℝ) < n := lt_of_lt_of_le hm0 hmn'
    have h1 : |z.1 - w.1| ≤ dist z w := by
      rw [Prod.dist_eq, ← Real.dist_eq]; exact le_max_left _ _
    have h2 : |z.2 - w.2| ≤ dist z w := by
      rw [Prod.dist_eq, ← Real.dist_eq (z.2)]; exact le_max_right _ _
    set δ := dist z w with hδ
    simp only [carpetMap, Prod.dist_eq, Real.dist_eq, NNReal.coe_inv, NNReal.coe_natCast]
    refine max_le ?_ ?_
    · rw [← sub_div, abs_div, abs_of_pos hn0, add_sub_add_right_eq_sub, div_le_iff₀ hn0]
      have hδ0 : 0 ≤ δ := dist_nonneg
      calc |z.1 - w.1| ≤ δ := h1
        _ = (m : ℝ)⁻¹ * δ * m := by field_simp
        _ ≤ (m : ℝ)⁻¹ * δ * n := by gcongr
    · rw [← sub_div, abs_div, abs_of_pos hm0, add_sub_add_right_eq_sub, div_le_iff₀ hm0]
      calc |z.2 - w.2| ≤ δ := h2
        _ = (m : ℝ)⁻¹ * δ * m := by field_simp

/-- 1.1 The number `r(j)` of cells of `D` in row `j`. -/
def rowCount (D : Finset (Fin n × Fin m)) (j : Fin m) : ℕ :=
  (D.filter fun d => d.2 = j).card

/-- 1.1 Uniform horizontal fibres: all nonempty rows of `D` have the same number of cells. -/
def HasUniformFibres (D : Finset (Fin n × Fin m)) : Prop :=
  ∀ j ∈ D.image Prod.snd, ∀ j' ∈ D.image Prod.snd, rowCount D j = rowCount D j'

/-- 1.1 McMullen's sum `Z = ∑ⱼ r(j) ^ α` with `α = log m / log n`. -/
def mcMullenSum (n m : ℕ) (D : Finset (Fin n × Fin m)) : ℝ :=
  ∑ j : Fin m, (rowCount D j : ℝ) ^ (Real.log m / Real.log n)

/-- 1.1 The box-counting exponent `log R / log m + log (#D / R) / log n`, where `R` is the
number of nonempty rows. -/
def boxDimValue (n m : ℕ) (D : Finset (Fin n × Fin m)) : ℝ :=
  Real.log (D.image Prod.snd).card / Real.log m
    + Real.log ((D.card : ℝ) / (D.image Prod.snd).card) / Real.log n

/-- 1.2 The digit map `ω ↦ (∑ aᵥ n^(-(ν+1)), ∑ bᵥ m^(-(ν+1)))`, where `ω ν = (aᵥ, bᵥ)`: in each
coordinate, the real number with the given digits in Mathlib's sense (`Real.ofDigits`). -/
def digitMap (n m : ℕ) (D : Finset (Fin n × Fin m)) (ω : ℕ → D) : ℝ × ℝ :=
  (Real.ofDigits fun ν => (ω ν).1.1, Real.ofDigits fun ν => (ω ν).1.2)

/-- 1.3 The horizontal depth `ℓ(k) = ⌊k log m / log n⌋`, the largest `ℓ` with `n ^ ℓ ≤ m ^ k`. -/
def horizontalDepth (n m k : ℕ) : ℕ :=
  Nat.log n (m ^ k)

/-- 1.3 The approximate square of generation `k` of a sequence `ω`: the sequences that agree
with `ω` in the first `ℓ(k)` letters and whose first `k` letters lie in the same rows as those
of `ω`. -/
def approxSquare (n m : ℕ) (D : Finset (Fin n × Fin m)) (k : ℕ) (ω : ℕ → D) : Set (ℕ → D) :=
  {ω' | (∀ ν < horizontalDepth n m k, ω' ν = ω ν) ∧ ∀ ν < k, (ω' ν).1.2 = (ω ν).1.2}

/-- 1.2: the attractor of the carpet system is the image of the digit map: the digit map is
continuous and satisfies the coding equation, so it is the coding map of the system, whose range
is the attractor (`TauCeti.IFS.IsCodingMap.range_eq`). -/
theorem eq_range_digitMap (hm : 2 ≤ m) (hmn : m ≤ n) (D : Finset (Fin n × Fin m))
    {K : Set (ℝ × ℝ)} (hK : (carpetIFS hm hmn D).IsAttractor K) :
    K = range (digitMap n m D) := by
  refine ((IFS.isCodingMap_iff.2 ⟨?_, fun ω => ?_⟩).range_eq hK).symm
  · exact (Real.continuous_ofDigits.comp (by fun_prop)).prodMk
      (Real.continuous_ofDigits.comp (by fun_prop))
  · simp only [digitMap, carpetIFS, carpetMap]
    rw [Real.ofDigits_eq_sum_add_ofDigits _ 1, Real.ofDigits_eq_sum_add_ofDigits (b := m) _ 1]
    simp [Real.ofDigitsTerm]
    constructor <;> field_simp <;> ring_nf

/-- 1.3: a set of diameter less than `m ^ (-k)` has its preimage under the digit map covered by
at most four approximate squares of generation `k`. -/
theorem exists_preimage_subset_approxSquare (hm : 2 ≤ m) (hmn : m ≤ n)
    (D : Finset (Fin n × Fin m)) (k : ℕ) {U : Set (ℝ × ℝ)}
    (hU : ediam U < (m : ℝ≥0∞)⁻¹ ^ k) :
    ∃ S : Finset (ℕ → D), S.card ≤ 4 ∧
      digitMap n m D ⁻¹' U ⊆ ⋃ ω ∈ S, approxSquare n m D k ω := by
  sorry

/-- 1.4: both box-counting dimensions of a carpet equal
`log R / log m + log (#D / R) / log n`, where `R` is the number of nonempty rows. -/
theorem boxDim_carpet (hm : 2 ≤ m) (hmn : m ≤ n) (D : Finset (Fin n × Fin m))
    {K : Set (ℝ × ℝ)} (hK : (carpetIFS hm hmn D).IsAttractor K) :
    lowerBoxDim K = ENNReal.ofReal (boxDimValue n m D) ∧
      upperBoxDim K = ENNReal.ofReal (boxDimValue n m D) := by
  sorry

/-! ## Layer 2: Mass distribution along approximate squares -/

/-- 2.1: if every point of `A` has, for infinitely many `k`, an approximate square of mass at
least `m ^ (-k s)`, then `μH[s]` of the image of `A` is at most `n ^ s` times the total mass. -/
theorem hausdorffMeasure_image_le (hm : 2 ≤ m) (hmn : m ≤ n) (D : Finset (Fin n × Fin m))
    (ν : Measure (ℕ → D)) {A : Set (ℕ → D)} {s : ℝ} (hs : 0 ≤ s)
    (h : ∀ ω ∈ A, ∃ᶠ k in atTop, ((m : ℝ≥0∞)⁻¹ ^ k) ^ s ≤ ν (approxSquare n m D k ω)) :
    μH[s] (digitMap n m D '' A) ≤ (n : ℝ≥0∞) ^ s * ν univ := by
  sorry

/-- 2.2: if every point of `A` has, for all large `k`, approximate squares of mass at most
`c · m ^ (-k s)`, then `ν A ≤ 4 c m ^ s · μH[s]` of the image of `A`. -/
theorem measure_le_hausdorffMeasure_image (hm : 2 ≤ m) (hmn : m ≤ n)
    (D : Finset (Fin n × Fin m)) (ν : Measure (ℕ → D)) {A : Set (ℕ → D)} {s : ℝ} (hs : 0 ≤ s)
    (c : ℝ≥0)
    (h : ∀ ω ∈ A, ∀ᶠ k in atTop, ν (approxSquare n m D k ω) ≤ c * ((m : ℝ≥0∞)⁻¹ ^ k) ^ s) :
    ν A ≤ 4 * c * (m : ℝ≥0∞) ^ s * μH[s] (digitMap n m D '' A) := by
  sorry

/-! ## Layer 3: McMullen's theorem -/

/-- 3.1 The Bernoulli measure on `ℕ → D` with letters independent of law `p`. -/
def bernoulliMeasure (D : Finset (Fin n × Fin m)) (p : PMF D) : Measure (ℕ → D) :=
  Measure.infinitePi fun _ : ℕ => p.toMeasure

/-- 3.1 The mass `P(j)` that `p` gives to row `j`. -/
def rowMass (D : Finset (Fin n × Fin m)) (p : PMF D) (j : Fin m) : ℝ :=
  ∑ d ∈ Finset.univ.filter (fun d : D => d.1.2 = j), (p d).toReal

/-- 3.1: for almost every `ω`, `(1/k) log` of the mass of its approximate square of generation
`k` tends to `-(α H(p) + (1 - α) H(P))`, with `α = log m / log n` and `H` the entropy. -/
theorem tendsto_log_measure_approxSquare (hm : 2 ≤ m) (hmn : m ≤ n)
    (D : Finset (Fin n × Fin m)) (p : PMF D) :
    ∀ᵐ ω ∂(bernoulliMeasure D p), Tendsto
      (fun k : ℕ => Real.log (bernoulliMeasure D p (approxSquare n m D k ω)).toReal / k) atTop
      (𝓝 (-(Real.log m / Real.log n * (∑ d, Real.negMulLog (p d).toReal)
        + (1 - Real.log m / Real.log n) * ∑ j, Real.negMulLog (rowMass D p j)))) := by
  sorry

/-- 3.2: the variational principle: `α H(p) + (1 - α) H(P) ≤ log Z`, with equality exactly
for McMullen's weights `p(d) = r(row d) ^ (α - 1) / Z`. -/
theorem entropy_le_log_mcMullenSum (hm : 2 ≤ m) (hmn : m ≤ n) (D : Finset (Fin n × Fin m))
    (p : PMF D) :
    Real.log m / Real.log n * (∑ d, Real.negMulLog (p d).toReal)
        + (1 - Real.log m / Real.log n) * (∑ j, Real.negMulLog (rowMass D p j))
        ≤ Real.log (mcMullenSum n m D) ∧
      (Real.log m / Real.log n * (∑ d, Real.negMulLog (p d).toReal)
        + (1 - Real.log m / Real.log n) * (∑ j, Real.negMulLog (rowMass D p j))
        = Real.log (mcMullenSum n m D) ↔
      ∀ d : D, (p d).toReal
        = (rowCount D d.1.2 : ℝ) ^ (Real.log m / Real.log n - 1) / mcMullenSum n m D) := by
  sorry

/-- 3.3: McMullen's theorem: the Hausdorff dimension of a carpet is `log Z / log m`. -/
theorem dimH_carpet (hm : 2 ≤ m) (hmn : m ≤ n) (D : Finset (Fin n × Fin m))
    {K : Set (ℝ × ℝ)} (hK : (carpetIFS hm hmn D).IsAttractor K) :
    dimH K = ENNReal.ofReal (Real.log (mcMullenSum n m D) / Real.log m) := by
  sorry

/-- 3.4: for `m < n`, the Hausdorff dimension and the upper box-counting dimension of a carpet
agree exactly when the pattern has uniform horizontal fibres. -/
theorem dimH_eq_upperBoxDim_iff (hm : 2 ≤ m) (hmn : m < n) (D : Finset (Fin n × Fin m))
    {K : Set (ℝ × ℝ)} (hK : (carpetIFS hm hmn.le D).IsAttractor K) :
    dimH K = upperBoxDim K ↔ HasUniformFibres D := by
  sorry

/-! ## Layer 4: Infinite Hausdorff measure -/

/-- 4.1: for `m < n` and non-uniform fibres there is a product measure on `ℕ → D` under which,
almost surely, `Z ^ k` times the mass of the approximate square of generation `k` tends to `0`. -/
theorem exists_tendsto_mul_measure_approxSquare (hm : 2 ≤ m) (hmn : m < n)
    (D : Finset (Fin n × Fin m)) (hD : ¬ HasUniformFibres D) :
    ∃ q : ℕ → PMF D, ∀ᵐ ω ∂(Measure.infinitePi fun ν => (q ν).toMeasure),
      Tendsto (fun k : ℕ => ENNReal.ofReal (mcMullenSum n m D) ^ k
        * Measure.infinitePi (fun ν => (q ν).toMeasure) (approxSquare n m D k ω))
        atTop (𝓝 0) := by
  sorry

/-- 4.2: for `m < n` and non-uniform fibres, the Hausdorff measure of a carpet in its dimension
`γ = log Z / log m` is infinite, and in every countable cover of the carpet some piece has
infinite `γ`-dimensional Hausdorff measure. -/
theorem hausdorffMeasure_carpet_eq_top (hm : 2 ≤ m) (hmn : m < n) (D : Finset (Fin n × Fin m))
    (hD : ¬ HasUniformFibres D) {K : Set (ℝ × ℝ)} (hK : (carpetIFS hm hmn.le D).IsAttractor K) :
    μH[Real.log (mcMullenSum n m D) / Real.log m] K = ∞ ∧
      ∀ E : ℕ → Set (ℝ × ℝ), K ⊆ ⋃ i, E i →
        ∃ i, μH[Real.log (mcMullenSum n m D) / Real.log m] (E i) = ∞ := by
  sorry

end TauCetiRoadmap.SelfAffineCarpets
