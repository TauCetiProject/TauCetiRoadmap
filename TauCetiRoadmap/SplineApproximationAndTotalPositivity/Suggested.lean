import Mathlib

/-!
# Spline approximation and total positivity: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs, together
with the definitions those statements need; every definition has a real body. The README's other
headlines are targets of the same standing, stated in prose because each is a one-step
consequence of a stated theorem or a proved `example`: the refined coefficients under knot
insertion (§1.1, summing `bSpline_eq_boehm` against the coefficients), the matrix form of total
nonnegativity (§2.1, the proved `example` below), the checkerboard inverse of the collocation
matrix (§2.2, Cramer's rule with `det_bSpline_collocation_nonneg`), the zero bound for spline
expansions (§3.1, `signVariations_bSpline_sum_le` with `S⁻(c) ≤ n − 1`), nonnegative coefficients
giving a nonnegative spline (§3.3, nonnegativity of B-splines in SplinesAndMultiresolution §2.2),
the integral of a B-spline (§4.1, the Peano kernel of SplinesAndMultiresolution §2.3), the
near-best property of the quasi-interpolant (§4.2, from `exists_quasiInterpolant`) and the local
Taylor estimate (§5.1, the integral remainder with the comparison of `Lᵖ` norms on a finite
measure).

Conventions (README, Conventions). A knot sequence is a monotone `t : ℕ → ℝ`; `bSpline t k i` is
the right-continuous normalized B-spline of degree `k` with knots `t i, …, t (i + k + 1)`, a
verbatim copy of the definition of SplinesAndMultiresolution §2.1. A knot sequence is *clamped*
on `[t k, t n]` when `t 0 = ⋯ = t k` and `t n = ⋯ = t (n + k)`. Sign changes of a vector `v` are
Mathlib's `(List.ofFn v).signVariations` (zeros deleted). Lᵖ quantities are `eLpNorm` in `ℝ≥0∞`
for `1 ≤ p ≤ ∞`. The Sobolev class `W^{j,p}[a, b]` is represented by Taylor's formula with
integral remainder (`taylorRep`), so that the `j`-th derivative is the density `g`; the same
representation of order `m` carries the smoothing-spline problem. The modulus of smoothness on an
interval is a verbatim copy of `intervalModulus` of ClassicalApproximationSpaces (CA-A08).

Supplier declarations named in the README are pinned by the `#check` lines below: Mathlib's
`List.signVariations`, `Matrix.IsTotallyNonneg`, `Matrix.det`, `MeasureTheory.eLpNorm`,
`MeasureTheory.MemLp`, `intervalIntegral`, `Matrix.PosDef`, the comparison of `Lᵖ` norms on a
finite measure `MeasureTheory.eLpNorm_le_eLpNorm_mul_rpow_measure_univ`, Jensen's inequality
`ConvexOn.map_sum_le`, the fundamental theorem of calculus
`intervalIntegral.integral_hasDerivAt_right`, Tonelli's theorem
`MeasureTheory.lintegral_lintegral_swap` and Fubini's theorem
`MeasureTheory.integral_integral_swap`. The Desnanot–Jacobi identity used in the route of §2.2 is
that of the roadmap TotalNonnegativityAndBidiagonalFactorization, §1.3.
-/

#check @List.signVariations
#check @Matrix.IsTotallyNonneg
#check @Matrix.det
#check @MeasureTheory.eLpNorm
#check @MeasureTheory.MemLp
#check @intervalIntegral
#check @Matrix.PosDef
#check @MeasureTheory.eLpNorm_le_eLpNorm_mul_rpow_measure_univ
#check @MeasureTheory.integral_integral_swap
#check @ConvexOn.map_sum_le
#check @intervalIntegral.integral_hasDerivAt_right
#check @MeasureTheory.lintegral_lintegral_swap

noncomputable section

open Polynomial Set Filter Topology MeasureTheory
open scoped BigOperators ENNReal NNReal

namespace TauCetiRoadmap.SplineApproximationAndTotalPositivity

/-! ## Local copies of supplier definitions -/

/-- Verbatim local copy of `bSpline` of the roadmap SplinesAndMultiresolution, §2.1 (owner):
the normalized B-spline of degree `k` with knots `t i, …, t (i + k + 1)`, by the Cox–de Boor
recurrence (convention `x / 0 = 0`). -/
def bSpline (t : ℕ → ℝ) : ℕ → ℕ → ℝ → ℝ
  | 0, i, x => if t i ≤ x ∧ x < t (i + 1) then 1 else 0
  | k + 1, i, x =>
    (x - t i) / (t (i + k + 1) - t i) * bSpline t k i x +
      (t (i + k + 2) - x) / (t (i + k + 2) - t (i + 1)) * bSpline t k (i + 1) x

/-- Verbatim local copy of `intervalModulus` of the roadmap ClassicalApproximationSpaces, CA-A08
(owner): the modulus of smoothness on an interval `[a, b]`,
`ω_r(f, t)_{p,[a,b]} = sup_{0 < h ≤ t} ‖Δ_h^r f‖_{L_p[a, b - rh]}`. -/
def intervalModulus (p : ℝ≥0∞) (r : ℕ) (a b : ℝ) (f : ℝ → ℂ) (t : ℝ) : ℝ≥0∞ :=
  ⨆ (h : ℝ) (_ : 0 < h) (_ : h ≤ t),
    eLpNorm (fun x => ∑ k ∈ Finset.range (r + 1),
      ((-1 : ℂ) ^ (r - k) * (r.choose k : ℂ)) * f (x + k * h)) p
      (volume.restrict (Set.Icc a (b - r * h)))

/-- Check (Conventions): on the knots `0, 1, 2` the hat function takes the value `1/2` at
`1/2`. -/
example : bSpline (fun j : ℕ => (j : ℝ)) 1 0 (1 / 2) = 1 / 2 := by
  norm_num [bSpline]

/-! ## Layer 1: knot insertion -/

/-- 1.1 The knot sequence obtained by inserting `u` after `t l`. -/
def insertKnot (t : ℕ → ℝ) (l : ℕ) (u : ℝ) : ℕ → ℝ :=
  fun i => if i ≤ l then t i else if i = l + 1 then u else t (i - 1)

/-- 1.1 Boehm's weights for inserting `u ∈ [t l, t (l + 1))` into a knot sequence, for B-splines
of degree `k`: `1` for `j + k ≤ l`, `0` for `j > l`, and `(u − t j)/(t (j + k) − t j)` between. -/
def boehmWeight (t : ℕ → ℝ) (k l : ℕ) (u : ℝ) (j : ℕ) : ℝ :=
  if j + k ≤ l then 1 else if l < j then 0 else (u - t j) / (t (j + k) - t j)

/-- Check (1.1): inserting `5/2` after the knot `2` of `0, 1, 2, 3, …` gives `0, 1, 2, 5/2, 3`. -/
example : insertKnot (fun j : ℕ => (j : ℝ)) 2 (5 / 2) 3 = 5 / 2 ∧
    insertKnot (fun j : ℕ => (j : ℝ)) 2 (5 / 2) 4 = 3 := by
  norm_num [insertKnot]

/-- 1.1 Boehm's knot insertion: the weights lie in `[0, 1]`, and every B-spline of the coarse
sequence is a combination of two consecutive B-splines of the refined one. -/
theorem bSpline_eq_boehm {t : ℕ → ℝ} (ht : Monotone t) (k l : ℕ) {u : ℝ}
    (hu : u ∈ Ico (t l) (t (l + 1))) :
    (∀ j, boehmWeight t k l u j ∈ Icc (0 : ℝ) 1) ∧
      ∀ (j : ℕ) (x : ℝ), bSpline t k j x =
        boehmWeight t k l u j * bSpline (insertKnot t l u) k j x +
          (1 - boehmWeight t k l u (j + 1)) * bSpline (insertKnot t l u) k (j + 1) x := by
  sorry

/-- 1.2 Convex combinations of consecutive coefficients (with `c (−1) = c n = 0`) do not increase
the number of sign changes. -/
theorem signVariations_convexCombination_le (n : ℕ) (c ω : ℕ → ℝ)
    (hω : ∀ j, ω j ∈ Icc (0 : ℝ) 1) :
    (List.ofFn fun j : Fin (n + 1) =>
        ω j * (if (j : ℕ) < n then c j else 0) +
          (1 - ω j) * (if (j : ℕ) = 0 then 0 else c (j - 1))).signVariations ≤
      (List.ofFn fun j : Fin n => c j).signVariations := by
  sorry

/-! ## Layer 2: total positivity of the collocation matrix -/

/-- 2.1 Every minor of the B-spline collocation matrix, with nondecreasing sites and increasing
B-spline indices, is nonnegative. -/
theorem det_bSpline_collocation_nonneg {t : ℕ → ℝ} (ht : Monotone t) (k p : ℕ)
    {τ : Fin p → ℝ} (hτ : Monotone τ) {ν : Fin p → ℕ} (hν : StrictMono ν) :
    0 ≤ (Matrix.of fun r j : Fin p => bSpline t k (ν j) (τ r)).det := by
  sorry

/-- Check (2.1): the square collocation matrix at nondecreasing sites is totally nonnegative in
Mathlib's sense (a proof from `det_bSpline_collocation_nonneg`). -/
example {t : ℕ → ℝ} (ht : Monotone t) (k N : ℕ) {τ : Fin N → ℝ} (hτ : Monotone τ) :
    (Matrix.of fun r j : Fin N => bSpline t k j (τ r)).IsTotallyNonneg := by
  intro m rows cols hrows hcols
  have h := det_bSpline_collocation_nonneg ht k m (hτ.comp hrows.monotone)
    (ν := fun j => (cols j : ℕ)) (fun a b hab => hcols hab)
  simpa [Matrix.submatrix] using h

/-- 2.2 A minor of the collocation matrix at increasing sites is positive exactly when its
diagonal entries are. -/
theorem det_bSpline_collocation_pos_iff {t : ℕ → ℝ} (ht : Monotone t) (k p : ℕ)
    {τ : Fin p → ℝ} (hτ : StrictMono τ) {ν : Fin p → ℕ} (hν : StrictMono ν) :
    0 < (Matrix.of fun r j : Fin p => bSpline t k (ν j) (τ r)).det ↔
      ∀ r, 0 < bSpline t k (ν r) (τ r) := by
  sorry

/-! ## Layer 3: variation diminution -/

/-- 3.1 The values of a B-spline expansion at increasing sites change sign no more often than its
coefficients. -/
theorem signVariations_bSpline_sum_le {t : ℕ → ℝ} (ht : Monotone t) (k n : ℕ) (c : Fin n → ℝ)
    {q : ℕ} {τ : Fin q → ℝ} (hτ : StrictMono τ) :
    (List.ofFn fun r : Fin q => ∑ i : Fin n, c i * bSpline t k i (τ r)).signVariations ≤
      (List.ofFn c).signVariations := by
  sorry

/-- 3.2 If a B-spline expansion alternates in sign at `τ 0 < ⋯ < τ (q − 1)`, starting positive,
then increasing indices `ι 0 < ⋯ < ι (q − 1)` carry coefficients with the same alternating signs,
and the B-spline `ι r` is positive at `τ r`. -/
theorem exists_strictMono_coeff_of_alternating {t : ℕ → ℝ} (ht : Monotone t) (k n : ℕ)
    (c : Fin n → ℝ) {q : ℕ} {τ : Fin q → ℝ} (hτ : StrictMono τ)
    (halt : ∀ r : Fin q, 0 < (-1) ^ (r : ℕ) * ∑ i : Fin n, c i * bSpline t k i (τ r)) :
    ∃ ι : Fin q → Fin n, StrictMono ι ∧
      ∀ r : Fin q, 0 < (-1) ^ (r : ℕ) * c (ι r) ∧ 0 < bSpline t k (ι r) (τ r) := by
  sorry

/-- 3.3 Nondecreasing coefficients give a nondecreasing spline on `[t k, t n)`. -/
theorem monotoneOn_bSpline_sum {t : ℕ → ℝ} (ht : Monotone t) (k n : ℕ) {c : ℕ → ℝ}
    (hc : MonotoneOn c (Iio n)) :
    MonotoneOn (fun x => ∑ i ∈ Finset.range n, c i * bSpline t k i x) (Ico (t k) (t n)) := by
  sorry

/-! ## Layer 4: stability and quasi-interpolants -/

/-- 4.1 A knot sequence clamped on `[t k, t n]`: `k + 1` knots at each end point. -/
structure IsClamped (t : ℕ → ℝ) (k n : ℕ) : Prop where
  monotone : Monotone t
  lt : k < n
  left : ∀ i ≤ k, t i = t k
  right : ∀ i, n ≤ i → i ≤ n + k → t i = t n

/-- 4.1 The weights `(t (j + k + 1) − t j)/(k + 1)` of the coefficient norm, as a measure on the
indices. -/
def coeffMeasure (t : ℕ → ℝ) (k n : ℕ) : Measure (Fin n) :=
  ∑ j : Fin n, ENNReal.ofReal ((t (j + k + 1) - t j) / (k + 1)) • Measure.dirac j

/-- 4.1 Local bound for B-spline coefficients, for arbitrary knots: the coefficient of a
nondegenerate B-spline is at most `(2k + 3) 9^k` (Schumaker's printed constant) times the `Lᵖ`
norm of the spline on the support of that B-spline, scaled by the support length to the power
`−1/p`. -/
theorem abs_coeff_le_eLpNorm {t : ℕ → ℝ} (ht : Monotone t) (k n : ℕ) {p : ℝ≥0∞} (hp : 1 ≤ p)
    (c : ℕ → ℝ) {j : ℕ} (hj : j < n) (hsupp : t j < t (j + k + 1)) :
    ENNReal.ofReal |c j| ≤
      ((2 * k + 3) * 9 ^ k : ℝ≥0∞) * ENNReal.ofReal (t (j + k + 1) - t j) ^ (-(p.toReal)⁻¹) *
        eLpNorm (fun x => ∑ i ∈ Finset.range n, c i * bSpline t k i x) p
          (volume.restrict (Icc (t j) (t (j + k + 1)))) := by
  sorry

/-- 4.1 de Boor's stability of the B-spline basis in `Lᵖ[t k, t n]`, `1 ≤ p ≤ ∞`, with a constant
depending only on the degree. -/
theorem bSpline_stability (k : ℕ) :
    ∃ D : ℝ≥0, ∀ (t : ℕ → ℝ) (n : ℕ), IsClamped t k n →
      ∀ p : ℝ≥0∞, 1 ≤ p → ∀ c : Fin n → ℝ,
        eLpNorm (fun x => ∑ j : Fin n, c j * bSpline t k j x) p
            (volume.restrict (Icc (t k) (t n))) ≤ eLpNorm c p (coeffMeasure t k n) ∧
          eLpNorm c p (coeffMeasure t k n) ≤
            D * eLpNorm (fun x => ∑ j : Fin n, c j * bSpline t k j x) p
              (volume.restrict (Icc (t k) (t n))) := by
  sorry

/-- 4.2 Quasi-interpolants: local linear functionals dual to the B-splines, bounded in every
`Lᵖ`, `1 ≤ p ≤ ∞`, whose spline `Q f = ∑ λ_j(f) N_j` approximates `f` on each knot interval as
well as polynomials of degree at most `k` do on the `2k + 1` surrounding knot intervals. -/
theorem exists_quasiInterpolant (k : ℕ) :
    ∃ C : ℝ≥0, ∀ (t : ℕ → ℝ) (n : ℕ), IsClamped t k n → (∀ j < n, t j < t (j + k + 1)) →
      ∃ L : ℕ → (ℝ → ℝ) →ₗ[ℝ] ℝ,
        (∀ (c : ℕ → ℝ) (i : ℕ), i < n →
          L i (fun x => ∑ j ∈ Finset.range n, c j * bSpline t k j x) = c i) ∧
        (∀ p : ℝ≥0∞, 1 ≤ p → ∀ i < n, ∀ f : ℝ → ℝ,
          MemLp f p (volume.restrict (Icc (t i) (t (i + k + 1)))) →
            ENNReal.ofReal |L i f| ≤
              C * ENNReal.ofReal (t (i + k + 1) - t i) ^ (-(p.toReal)⁻¹) *
                eLpNorm f p (volume.restrict (Icc (t i) (t (i + k + 1))))) ∧
        (∀ p : ℝ≥0∞, 1 ≤ p → ∀ l, k ≤ l → l < n → ∀ f : ℝ → ℝ,
          MemLp f p (volume.restrict (Icc (t (l - k)) (t (l + k + 1)))) →
            ∀ P : ℝ[X], P.natDegree ≤ k →
              eLpNorm (fun x => f x - ∑ j ∈ Finset.range n, L j f * bSpline t k j x) p
                  (volume.restrict (Ico (t l) (t (l + 1)))) ≤
                C * eLpNorm (fun x => f x - P.eval x) p
                  (volume.restrict (Icc (t (l - k)) (t (l + k + 1))))) := by
  sorry

/-! ## Layer 5: Jackson estimates for arbitrary knots -/

/-- 5.1 Taylor's formula of order `m` with integral remainder at `a`:
`∑_{j<m} d_j (x − a)^j / j! + ∫_a^x (x − s)^{m−1}/(m − 1)! u(s) ds`. For `m ≥ 1` and `u`
integrable on `[a, b]` these are the functions of `W^{m,1}[a, b]`, with `m`-th derivative `u`. -/
def taylorRep (m : ℕ) (a : ℝ) (d : ℕ → ℝ) (u : ℝ → ℝ) (x : ℝ) : ℝ :=
  ∑ j ∈ Finset.range m, d j * (x - a) ^ j / j.factorial +
    ∫ s in a..x, (x - s) ^ (m - 1) / (m - 1).factorial * u s

/-- Check (5.1): order `1` with `u = 1` gives `d 0 + (x − a)`. -/
example (a x : ℝ) (d : ℕ → ℝ) : taylorRep 1 a d (fun _ => 1) x = d 0 + (x - a) := by
  simp [taylorRep]

/-- 5.2 Jackson estimates for splines with arbitrary knots: for `f ∈ W^{j,p}[a, b]`,
`1 ≤ j ≤ k + 1`, some spline of degree `k` approximates `f` and its derivatives of order `r < j`
to `C h^{j−r} ‖f^{(j)}‖_p`, `h` the largest knot spacing; no bound on the mesh ratio. -/
theorem exists_spline_eLpNorm_iteratedDeriv_sub_le (k : ℕ) (p : ℝ≥0∞) (hp : 1 ≤ p) :
    ∃ C : ℝ≥0, ∀ (t : ℕ → ℝ) (n : ℕ), IsClamped t k n → t k < t n → ∀ h : ℝ,
      (∀ l, k ≤ l → l < n → t (l + 1) - t l ≤ h) →
      ∀ j : ℕ, 1 ≤ j → j ≤ k + 1 → ∀ (d : ℕ → ℝ) (g : ℝ → ℝ),
        MemLp g p (volume.restrict (Icc (t k) (t n))) →
        ∃ c : ℕ → ℝ, ∀ r < j,
          eLpNorm (fun x => iteratedDeriv r (taylorRep j (t k) d g) x -
              iteratedDeriv r (fun y => ∑ i ∈ Finset.range n, c i * bSpline t k i y) x) p
              (volume.restrict (Icc (t k) (t n))) ≤
            C * ENNReal.ofReal (h ^ (j - r)) * eLpNorm g p (volume.restrict (Icc (t k) (t n))) := by
  sorry

/-- 5.3 Steklov means: on `[a, b − r²t]` (and on `[a + r²t, b]`) a function of the Taylor
representation of order `r` approximates `f ∈ Lᵖ[a, b]` with
`‖f − g‖_p + t^r ‖g^{(r)}‖_p ≤ C ω_r(f, t)_{p,[a,b]}`, `C` depending only on `r` (one direction of
Johnen's equivalence of the K-functional with the modulus). -/
theorem exists_taylorRep_eLpNorm_add_le_intervalModulus (r : ℕ) (hr : 1 ≤ r) :
    ∃ C : ℝ≥0, ∀ p : ℝ≥0∞, 1 ≤ p → ∀ a b t : ℝ, 0 < t → ∀ f : ℝ → ℝ,
      MemLp f p (volume.restrict (Icc a b)) →
        (∃ (d : ℕ → ℝ) (u : ℝ → ℝ), MemLp u p (volume.restrict (Icc a (b - (r : ℝ) ^ 2 * t))) ∧
          eLpNorm (fun x => f x - taylorRep r a d u x) p
              (volume.restrict (Icc a (b - (r : ℝ) ^ 2 * t))) +
            ENNReal.ofReal (t ^ r) * eLpNorm u p (volume.restrict (Icc a (b - (r : ℝ) ^ 2 * t))) ≤
          C * intervalModulus p r a b (fun x => (f x : ℂ)) t) ∧
        (∃ (d : ℕ → ℝ) (u : ℝ → ℝ), MemLp u p (volume.restrict (Icc (a + (r : ℝ) ^ 2 * t) b)) ∧
          eLpNorm (fun x => f x - taylorRep r (a + (r : ℝ) ^ 2 * t) d u x) p
              (volume.restrict (Icc (a + (r : ℝ) ^ 2 * t) b)) +
            ENNReal.ofReal (t ^ r) * eLpNorm u p (volume.restrict (Icc (a + (r : ℝ) ^ 2 * t) b)) ≤
          C * intervalModulus p r a b (fun x => (f x : ℂ)) t) := by
  sorry

/-- 5.3 Jackson estimate in the modulus of smoothness of order `k + 1`, for arbitrary knots and
`1 ≤ p ≤ ∞`. -/
theorem exists_spline_eLpNorm_sub_le_intervalModulus (k : ℕ) (p : ℝ≥0∞) (hp : 1 ≤ p) :
    ∃ C : ℝ≥0, ∀ (t : ℕ → ℝ) (n : ℕ), IsClamped t k n → t k < t n → ∀ h : ℝ,
      (∀ l, k ≤ l → l < n → t (l + 1) - t l ≤ h) →
      ∀ f : ℝ → ℝ, MemLp f p (volume.restrict (Icc (t k) (t n))) →
        ∃ c : ℕ → ℝ,
          eLpNorm (fun x => f x - ∑ i ∈ Finset.range n, c i * bSpline t k i x) p
              (volume.restrict (Icc (t k) (t n))) ≤
            C * intervalModulus p (k + 1) (t k) (t n) (fun x => (f x : ℂ)) h := by
  sorry

/-! ## Layer 6: natural splines and smoothing splines of order `m` -/

/-- 6.1 `v` is the `m`-th derivative of a natural spline of degree `2m − 1` with knots at the
sites `t`: a polynomial of degree less than `m` between consecutive sites, zero to the left of
`t 0` and to the right of `t (n − 1)`, and of class `C^{m−2}` on `ℝ` when `m ≥ 2`. The conditions
hold on all of `ℝ`, so they carry the natural end conditions at `t 0` and `t (n − 1)` also when a
site is an end point of the interval of the problem. -/
structure IsNaturalSplineDeriv (m : ℕ) {n : ℕ} (t : Fin n → ℝ) (v : ℝ → ℝ) : Prop where
  poly : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n), ∃ P : ℝ[X], P.natDegree < m ∧
    ∀ s ∈ Ioo (t i) (t ⟨i + 1, hi⟩), v s = P.eval s
  zero_outside : ∀ s : ℝ, ((∀ i, s < t i) ∨ ∀ i, t i < s) → v s = 0
  smooth : 2 ≤ m → ContDiff ℝ (m - 2) v

/-- 6.2 Minimum-norm interpolation: for `m ≤ n` distinct sites there is a natural spline of degree
`2m − 1` through the data, and it uniquely minimizes `∫_a^b (g^{(m)})²` among all interpolants
in `W^{m,2}[a, b]`. -/
theorem naturalSpline_interpolant_isLeast {m n : ℕ} (hm : 1 ≤ m) (hmn : m ≤ n) {a b : ℝ}
    {t : Fin n → ℝ} (ht : StrictMono t) (hta : ∀ i, t i ∈ Icc a b) (y : Fin n → ℝ) :
    ∃ (c : ℕ → ℝ) (u : ℝ → ℝ), IsNaturalSplineDeriv m t u ∧
      (∀ i, taylorRep m a c u (t i) = y i) ∧
      ∀ (d : ℕ → ℝ) (v : ℝ → ℝ), MemLp v 2 (volume.restrict (Icc a b)) →
        (∀ i, taylorRep m a d v (t i) = y i) →
          ∫ s in a..b, u s ^ 2 ≤ ∫ s in a..b, v s ^ 2 ∧
            (∫ s in a..b, v s ^ 2 = ∫ s in a..b, u s ^ 2 →
              (∀ j < m, d j = c j) ∧ v =ᵐ[volume.restrict (Icc a b)] u) := by
  sorry

/-- 6.3 The weighted smoothing-spline criterion of order `m`:
`∑ w_i (y_i − g(t_i))² + λ ∫_a^b u²` for `g = taylorRep m a c u`. -/
def smoothingCriterion (m : ℕ) (a b lam : ℝ) {n : ℕ} (t w y : Fin n → ℝ) (c : ℕ → ℝ)
    (u : ℝ → ℝ) : ℝ :=
  ∑ i, w i * (y i - taylorRep m a c u (t i)) ^ 2 + lam * ∫ s in a..b, u s ^ 2

/-- 6.3 The weighted smoothing spline: a minimizer exists, and the `m`-th derivative of every
minimizer is almost everywhere that of a natural spline of degree `2m − 1` with knots at the
sites. -/
theorem exists_smoothingSpline {m n : ℕ} (hm : 1 ≤ m) {a b lam : ℝ} (hab : a ≤ b)
    (hlam : 0 < lam) {t w : Fin n → ℝ} (ht : StrictMono t) (hta : ∀ i, t i ∈ Icc a b)
    (hw : ∀ i, 0 < w i) (y : Fin n → ℝ) :
    (∃ (c : ℕ → ℝ) (u : ℝ → ℝ), MemLp u 2 (volume.restrict (Icc a b)) ∧
      ∀ (d : ℕ → ℝ) (v : ℝ → ℝ), MemLp v 2 (volume.restrict (Icc a b)) →
        smoothingCriterion m a b lam t w y c u ≤ smoothingCriterion m a b lam t w y d v) ∧
    ∀ (c : ℕ → ℝ) (u : ℝ → ℝ), MemLp u 2 (volume.restrict (Icc a b)) →
      (∀ (d : ℕ → ℝ) (v : ℝ → ℝ), MemLp v 2 (volume.restrict (Icc a b)) →
        smoothingCriterion m a b lam t w y c u ≤ smoothingCriterion m a b lam t w y d v) →
      ∃ v, IsNaturalSplineDeriv m t v ∧ u =ᵐ[volume.restrict (Icc a b)] v := by
  sorry

/-- 6.3 The smoothing spline is unique (its Taylor coefficients of order below `m` and its
`m`-th derivative almost everywhere) exactly when there are at least `m` sites. -/
theorem smoothingSpline_unique_iff {m n : ℕ} (hm : 1 ≤ m) {a b lam : ℝ} (hab : a ≤ b)
    (hlam : 0 < lam) {t w : Fin n → ℝ} (ht : StrictMono t) (hta : ∀ i, t i ∈ Icc a b)
    (hw : ∀ i, 0 < w i) (y : Fin n → ℝ) :
    (∀ (c d : ℕ → ℝ) (u v : ℝ → ℝ), MemLp u 2 (volume.restrict (Icc a b)) →
      MemLp v 2 (volume.restrict (Icc a b)) →
      (∀ (e : ℕ → ℝ) (z : ℝ → ℝ), MemLp z 2 (volume.restrict (Icc a b)) →
        smoothingCriterion m a b lam t w y c u ≤ smoothingCriterion m a b lam t w y e z) →
      (∀ (e : ℕ → ℝ) (z : ℝ → ℝ), MemLp z 2 (volume.restrict (Icc a b)) →
        smoothingCriterion m a b lam t w y d v ≤ smoothingCriterion m a b lam t w y e z) →
      (∀ j < m, c j = d j) ∧ u =ᵐ[volume.restrict (Icc a b)] v) ↔ m ≤ n := by
  sorry

/-- 6.3 The limits of the smoothing spline: for any choice of minimizers, the fitted values tend
to the data as `λ → 0⁺` and to the weighted least-squares fit by polynomials of degree below `m`
as `λ → ∞`. -/
theorem tendsto_smoothingSpline_fitted {m n : ℕ} (hm : 1 ≤ m) {a b : ℝ}
    (hab : a ≤ b) {t w : Fin n → ℝ} (ht : StrictMono t) (hta : ∀ i, t i ∈ Icc a b)
    (hw : ∀ i, 0 < w i) (y : Fin n → ℝ) (c : ℝ → ℕ → ℝ) (u : ℝ → ℝ → ℝ)
    (hu : ∀ lam, 0 < lam → MemLp (u lam) 2 (volume.restrict (Icc a b)))
    (hmin : ∀ lam, 0 < lam → ∀ (d : ℕ → ℝ) (v : ℝ → ℝ),
      MemLp v 2 (volume.restrict (Icc a b)) →
        smoothingCriterion m a b lam t w y (c lam) (u lam) ≤
          smoothingCriterion m a b lam t w y d v) :
    Tendsto (fun lam i => taylorRep m a (c lam) (u lam) (t i)) (𝓝[>] 0) (𝓝 y) ∧
      ∃ P : ℝ[X], P.natDegree < m ∧
        (∀ Q : ℝ[X], Q.natDegree < m →
          ∑ i, w i * (y i - P.eval (t i)) ^ 2 ≤ ∑ i, w i * (y i - Q.eval (t i)) ^ 2) ∧
        Tendsto (fun lam i => taylorRep m a (c lam) (u lam) (t i)) atTop
          (𝓝 fun i => P.eval (t i)) := by
  sorry

end TauCetiRoadmap.SplineApproximationAndTotalPositivity
