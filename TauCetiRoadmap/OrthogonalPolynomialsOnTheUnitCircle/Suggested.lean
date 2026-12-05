import Mathlib
import TauCeti.Analysis.Complex.Herglotz
import TauCeti.MeasureTheory.Group.Circle
import TauCeti.MeasureTheory.Measure.Prokhorov
import TauCeti.Analysis.Fourier.Hardy.DiskFunction
import TauCeti.Analysis.Complex.Poisson.Integral

/-!
# Orthogonal polynomials on the unit circle: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states, against the
pinned Mathlib and Tau Ceti and each with `sorry`, the headlines of the README that carry a Lean
name, each with every conclusion the README attaches to it, together with the definitions their
statements need; every definition has a real body. It is not an exhaustive acceptance test: the
other headlines of the README are targets of the same standing, stated in prose.

Measures live on Mathlib's `Circle`. The inner product of `L²(μ)` is antilinear in its first
argument, `polyInner μ p q = ∫ conj (p z) * q z dμ`. The monic orthogonal polynomials
`monicOP μ n` are defined by Gram–Schmidt applied to `1, X, X², …`; with Lean's division by zero
the definition needs no hypothesis, and for a measure carried by `N` points the polynomials of
degree at most `N` are the true ones. The reversed polynomial of degree `n` is
`reversedPoly n p`, `zⁿ conj (p (1 / conj z))`, and the Verblunsky coefficients are
`verblunsky μ n = -conj (Φₙ₊₁(0))`. A probability measure is nontrivial when no finite set
carries it. Normalized arc length is `arcMeasure`, the density of `μ` with respect to it is
`weight μ`, and the Szegő condition asks that the weight be positive almost everywhere with
integrable logarithm; the positivity is needed because `Real.log 0 = 0` in Mathlib. Moments
`circleMoment μ k = ∫ z ^ k dμ` and Toeplitz sections `toeplitzSection φ n`, with entry
`φ (j - k)` in row `j` and column `k`, are the conventions of the roadmap on positive-definite
sequences and Toeplitz forms (§§3.1–3.2), and the Schur functions and Schur parameters are those of
the Nevanlinna–Pick interpolation roadmap (§§1.1–2.1); both are copied verbatim below.
-/

noncomputable section

open Complex MeasureTheory Metric Set Filter Polynomial Topology ComplexConjugate
open scoped ENNReal

namespace TauCetiRoadmap.OrthogonalPolynomialsOnTheUnitCircle

/-! ## Local copies of supplier definitions -/

/-- Verbatim copy of `toeplitzSection` of the roadmap on positive-definite sequences and Toeplitz
forms, §3.1: the `n × n` matrix with entry `φ (j - k)` in row `j` and column `k`. -/
def toeplitzSection (φ : ℤ → ℂ) (n : ℕ) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.of fun j k ↦ φ ((j : ℤ) - k)

/-- Verbatim copy of `circleMoment` of the roadmap on positive-definite sequences and Toeplitz
forms, §3.2: the moment sequence `k ↦ ∫ z ^ k dμ(z)` of a measure on the unit circle. -/
def circleMoment (μ : Measure Circle) (k : ℤ) : ℂ :=
  ∫ z : Circle, (z : ℂ) ^ k ∂μ

/-- Verbatim copy of `IsSchurFunction` of the Nevanlinna–Pick interpolation roadmap, §1.1:
holomorphic on the open unit disc, with values in the closed unit disc there. -/
def IsSchurFunction (f : ℂ → ℂ) : Prop :=
  DifferentiableOn ℂ f (ball 0 1) ∧ MapsTo f (ball 0 1) (closedBall 0 1)

/-- Verbatim copy of `schurStep` of the Nevanlinna–Pick interpolation roadmap, §1.2. -/
def schurStep (f : ℂ → ℂ) (z : ℂ) : ℂ :=
  if z = 0 then deriv f 0 / (1 - conj (f 0) * f 0)
  else (f z - f 0) / (z * (1 - conj (f 0) * f z))

/-- Verbatim copy of `schurParam` of the Nevanlinna–Pick interpolation roadmap, §2.1: the value
at `0` of the `n`-th Schur iterate. -/
def schurParam (f : ℂ → ℂ) (n : ℕ) : ℂ :=
  (schurStep^[n] f) 0

/-! ## Layer 1: monic orthogonal polynomials and the Szegő recursion -/

/-- 1.1 Normalized arc length on the circle, Tau Ceti's measure with constant density `1`. -/
def arcMeasure : Measure Circle :=
  TauCeti.circleDensityMeasure fun _ ↦ 1

/-- 1.1 A measure on the circle is nontrivial when no finite set carries it. -/
def IsNontrivial (μ : Measure Circle) : Prop :=
  ∀ s : Finset Circle, μ (↑s)ᶜ ≠ 0

/-- 1.1 The inner product `⟨p, q⟩ = ∫ conj (p z) * q z dμ` of two polynomials in `L²(μ)`. -/
def polyInner (μ : Measure Circle) (p q : ℂ[X]) : ℂ :=
  ∫ z : Circle, conj (p.eval (z : ℂ)) * q.eval (z : ℂ) ∂μ

/-- 1.1 The monic orthogonal polynomials, by Gram–Schmidt applied to the monomials. -/
def monicOP (μ : Measure Circle) : ℕ → ℂ[X]
  | n => X ^ n - ∑ k : Fin n,
      C (polyInner μ (monicOP μ k) (X ^ n) / polyInner μ (monicOP μ k) (monicOP μ k)) *
        monicOP μ k
decreasing_by exact k.isLt

/-- 1.2 The reversed polynomial of degree `n`, `zⁿ conj (p (1 / conj z))`: the coefficients of
`p` conjugated and reflected at `n`. -/
def reversedPoly (n : ℕ) (p : ℂ[X]) : ℂ[X] :=
  (p.map (starRingEnd ℂ)).reflect n

/-- 1.2 The Verblunsky coefficients `αₙ = -conj (Φₙ₊₁(0))`. -/
def verblunsky (μ : Measure Circle) (n : ℕ) : ℂ :=
  -conj ((monicOP μ (n + 1)).coeff 0)

/-- 1.3 The products `∏_{j<n} (1 - |αⱼ|²)`, the squared norms `‖Φₙ‖²` of a probability
measure. -/
def verblunskyProd (μ : Measure Circle) (n : ℕ) : ℝ :=
  ∏ j ∈ Finset.range n, (1 - ‖verblunsky μ j‖ ^ 2)

/-- 1.1 For a finite measure, `Φₙ` is monic of degree `n` and orthogonal to `1, z, …, zⁿ⁻¹`. -/
theorem monicOP_monic_and_orthogonal (μ : Measure Circle) [IsFiniteMeasure μ] (n : ℕ) :
    (monicOP μ n).Monic ∧ (monicOP μ n).natDegree = n ∧
      ∀ k < n, polyInner μ (X ^ k) (monicOP μ n) = 0 := by
  sorry

/-- 1.1 The extremal property: among monic polynomials of degree `n`, `Φₙ` has the least norm in
`L²(μ)`. -/
theorem polyInner_monicOP_le (μ : Measure Circle) [IsFiniteMeasure μ] {n : ℕ} {P : ℂ[X]}
    (hP : P.Monic) (hn : P.natDegree = n) :
    (polyInner μ (monicOP μ n) (monicOP μ n)).re ≤ (polyInner μ P P).re := by
  sorry

/-- 1.2 The Szegő recursion `Φₙ₊₁ = z Φₙ - conj αₙ Φₙ*` and its reversed form
`Φₙ₊₁* = Φₙ* - αₙ z Φₙ`, for a nontrivial finite measure. -/
theorem monicOP_succ (μ : Measure Circle) [IsFiniteMeasure μ] (hμ : IsNontrivial μ) (n : ℕ) :
    monicOP μ (n + 1) =
        X * monicOP μ n - C (conj (verblunsky μ n)) * reversedPoly n (monicOP μ n) ∧
      reversedPoly (n + 1) (monicOP μ (n + 1)) =
        reversedPoly n (monicOP μ n) - C (verblunsky μ n) * X * monicOP μ n := by
  sorry

/-- 1.3 For a nontrivial probability measure every Verblunsky coefficient lies in the open unit
disc and `‖Φₙ‖² = ∏_{j<n} (1 - |αⱼ|²)`. -/
theorem norm_verblunsky_lt_one_and_polyInner (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hμ : IsNontrivial μ) :
    (∀ n, ‖verblunsky μ n‖ < 1) ∧
      ∀ n, polyInner μ (monicOP μ n) (monicOP μ n) = (verblunskyProd μ n : ℂ) := by
  sorry

/-- 1.4 The zeros of `Φₙ` lie in the open unit disc. -/
theorem norm_lt_one_of_isRoot_monicOP (μ : Measure Circle) [IsFiniteMeasure μ]
    (hμ : IsNontrivial μ) {n : ℕ} {z : ℂ} (hz : (monicOP μ n).IsRoot z) : ‖z‖ < 1 := by
  sorry

/-- 1.5 The Toeplitz determinant of size `n` of the moments is `∏_{j<n} ‖Φⱼ‖²`. -/
theorem det_toeplitzSection_circleMoment (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hμ : IsNontrivial μ) (n : ℕ) :
    (toeplitzSection (circleMoment μ) n).det =
      ((∏ j ∈ Finset.range n, verblunskyProd μ j : ℝ) : ℂ) := by
  sorry

/-! ## Layer 2: Geronimus' and Verblunsky's theorems -/

/-- 2.1 The Schur function of `μ`, `f(z) = (F(z) - 1) / (z (F(z) + 1))` with `F` the Herglotz
transform of `μ`, and `f(0) = F'(0) / 2`. -/
def measureSchur (μ : Measure Circle) (z : ℂ) : ℂ :=
  if z = 0 then deriv μ.herglotzTransform 0 / 2
  else (μ.herglotzTransform z - 1) / (z * (μ.herglotzTransform z + 1))

/-- 2.1 The Schur function of a probability measure is a Schur function. -/
theorem isSchurFunction_measureSchur (μ : Measure Circle) [IsProbabilityMeasure μ] :
    IsSchurFunction (measureSchur μ) := by
  sorry

/-- 2.1 Geronimus' theorem: the Schur parameters of a nontrivial probability measure are its
Verblunsky coefficients. -/
theorem schurParam_measureSchur (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hμ : IsNontrivial μ) : schurParam (measureSchur μ) = verblunsky μ := by
  sorry

/-- 2.2 Verblunsky's theorem, uniqueness: nontrivial probability measures with the same
Verblunsky coefficients are equal. -/
theorem eq_of_verblunsky_eq {μ ν : Measure Circle} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] (hμ : IsNontrivial μ) (hν : IsNontrivial ν)
    (h : verblunsky μ = verblunsky ν) : μ = ν := by
  sorry

/-- 2.2 Verblunsky's theorem, existence: every sequence in the open unit disc is the sequence of
Verblunsky coefficients of a nontrivial probability measure. -/
theorem exists_verblunsky_eq {α : ℕ → ℂ} (hα : ∀ n, ‖α n‖ < 1) :
    ∃ μ : Measure Circle, IsProbabilityMeasure μ ∧ IsNontrivial μ ∧ verblunsky μ = α := by
  sorry

/-- 2.3 A probability measure carried by `N + 1` points and by no fewer has `|αₙ| < 1` for
`n < N` and `|α_N| = 1`. -/
theorem norm_verblunsky_of_card (μ : Measure Circle) [IsProbabilityMeasure μ]
    {s : Finset Circle} (hs : μ (↑s)ᶜ = 0)
    (hmin : ∀ t : Finset Circle, μ (↑t)ᶜ = 0 → s.card ≤ t.card) {N : ℕ} (hN : s.card = N + 1) :
    (∀ n < N, ‖verblunsky μ n‖ < 1) ∧ ‖verblunsky μ N‖ = 1 := by
  sorry

/-- 2.3 Verblunsky's theorem for finitely many points: for `α₀, …, α_{N-1}` in the open disc and
`|α_N| = 1` there is exactly one probability measure carried by `N + 1` points with these first
Verblunsky coefficients. -/
theorem existsUnique_verblunsky_finite {N : ℕ} {α : ℕ → ℂ} (hα : ∀ n < N, ‖α n‖ < 1)
    (hN : ‖α N‖ = 1) :
    ∃! μ : Measure Circle, IsProbabilityMeasure μ ∧
      (∃ s : Finset Circle, s.card = N + 1 ∧ μ (↑s)ᶜ = 0) ∧ ∀ n ≤ N, verblunsky μ n = α n := by
  sorry

/-- 2.4 The Bernstein–Szegő approximation `‖Φₙ‖² |Φₙ(z)|⁻² dm(z)`. -/
def bernsteinSzego (μ : Measure Circle) (n : ℕ) : Measure Circle :=
  arcMeasure.withDensity fun z ↦
    ENNReal.ofReal (verblunskyProd μ n / ‖(monicOP μ n).eval (z : ℂ)‖ ^ 2)

/-- 2.4 The Bernstein–Szegő approximation is a nontrivial probability measure whose Verblunsky
coefficients are `α₀, …, αₙ₋₁, 0, 0, …`. -/
theorem verblunsky_bernsteinSzego (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hμ : IsNontrivial μ) (n : ℕ) :
    IsProbabilityMeasure (bernsteinSzego μ n) ∧ IsNontrivial (bernsteinSzego μ n) ∧
      ∀ j, verblunsky (bernsteinSzego μ n) j = if j < n then verblunsky μ j else 0 := by
  sorry

/-- 2.4 The Bernstein–Szegő approximations converge weakly to `μ`. -/
theorem tendsto_integral_bernsteinSzego (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hμ : IsNontrivial μ) (g : C(Circle, ℂ)) :
    Tendsto (fun n ↦ ∫ z, g z ∂bernsteinSzego μ n) atTop (𝓝 (∫ z, g z ∂μ)) := by
  sorry

/-! ## Layer 3: kernels, paraorthogonal polynomials and the CMV matrix -/

/-- 3.1 The Christoffel–Darboux formula for the monic polynomials. -/
theorem christoffelDarboux (μ : Measure Circle) [IsProbabilityMeasure μ] (hμ : IsNontrivial μ)
    (n : ℕ) (z ζ : ℂ) :
    (1 - conj ζ * z) * ∑ k ∈ Finset.range (n + 1),
        conj ((monicOP μ k).eval ζ) * (monicOP μ k).eval z / (verblunskyProd μ k : ℂ) =
      (conj ((reversedPoly (n + 1) (monicOP μ (n + 1))).eval ζ) *
            (reversedPoly (n + 1) (monicOP μ (n + 1))).eval z -
          conj ((monicOP μ (n + 1)).eval ζ) * (monicOP μ (n + 1)).eval z) /
        (verblunskyProd μ (n + 1) : ℂ) := by
  sorry

/-- 3.1 The Christoffel function: the least value of `∫ |P|² dμ` over polynomials of degree at
most `n` with `P(ζ) = 1`. -/
def christoffel (μ : Measure Circle) (n : ℕ) (ζ : ℂ) : ℝ :=
  sInf {x | ∃ P : ℂ[X], P.natDegree ≤ n ∧ P.eval ζ = 1 ∧ x = ∫ z, ‖P.eval (z : ℂ)‖ ^ 2 ∂μ}

/-- 3.1 The Christoffel function is the reciprocal of the Christoffel–Darboux kernel on the
diagonal. -/
theorem christoffel_eq (μ : Measure Circle) [IsProbabilityMeasure μ] (hμ : IsNontrivial μ)
    (n : ℕ) (ζ : ℂ) :
    christoffel μ n ζ =
      (∑ k ∈ Finset.range (n + 1), ‖(monicOP μ k).eval ζ‖ ^ 2 / verblunskyProd μ k)⁻¹ := by
  sorry

/-- 3.2 The paraorthogonal polynomial `z Φₙ - conj β Φₙ*` of degree `n + 1`. -/
def paraOP (μ : Measure Circle) (β : ℂ) (n : ℕ) : ℂ[X] :=
  X * monicOP μ n - C (conj β) * reversedPoly n (monicOP μ n)

/-- 3.2 For `|β| = 1` the paraorthogonal polynomial has `n + 1` distinct zeros, all on the unit
circle, and they carry a quadrature with positive weights exact for `zᵏ`, `|k| ≤ n`. -/
theorem paraOP_roots (μ : Measure Circle) [IsProbabilityMeasure μ] (hμ : IsNontrivial μ)
    {β : ℂ} (hβ : ‖β‖ = 1) (n : ℕ) :
    (paraOP μ β n).roots.Nodup ∧ Multiset.card (paraOP μ β n).roots = n + 1 ∧
      (∀ z ∈ (paraOP μ β n).roots, ‖z‖ = 1) ∧
      ∃ w : ℂ → ℝ, (∀ z ∈ (paraOP μ β n).roots, 0 < w z) ∧
        ∀ k : ℤ, |k| ≤ n →
          circleMoment μ k = ∑ z ∈ (paraOP μ β n).roots.toFinset, (w z : ℂ) * z ^ k := by
  sorry

/-- 3.3 The `2 × 2` block `Θ(a) = [[conj a, ρ], [ρ, -a]]`, `ρ = √(1 - |a|²)`. -/
def cmvTheta (a : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![conj a, (Real.sqrt (1 - ‖a‖ ^ 2) : ℂ); (Real.sqrt (1 - ‖a‖ ^ 2) : ℂ), -a]

/-- 3.3 The factor `L = Θ(α₀) ⊕ Θ(α₂) ⊕ ⋯` of the CMV matrix, indexed by `ℕ × ℕ`. -/
def cmvL (α : ℕ → ℂ) (i j : ℕ) : ℂ :=
  if i / 2 = j / 2 then cmvTheta (α (2 * (i / 2))) (Fin.ofNat 2 i) (Fin.ofNat 2 j) else 0

/-- 3.3 The factor `M = 1 ⊕ Θ(α₁) ⊕ Θ(α₃) ⊕ ⋯` of the CMV matrix, indexed by `ℕ × ℕ`. -/
def cmvM (α : ℕ → ℂ) (i j : ℕ) : ℂ :=
  if i = 0 ∧ j = 0 then 1
  else if i ≠ 0 ∧ j ≠ 0 ∧ (i + 1) / 2 = (j + 1) / 2 then
    cmvTheta (α (2 * ((i + 1) / 2) - 1)) (Fin.ofNat 2 (i + 1)) (Fin.ofNat 2 (j + 1))
  else 0

/-- 3.3 The CMV matrix `C = L M`; row `i` of `L` vanishes beyond column `i + 1`. -/
def cmvMatrix (α : ℕ → ℂ) (i k : ℕ) : ℂ :=
  ∑ l ∈ Finset.range (i + 2), cmvL α i l * cmvM α l k

/-- 3.3 The CMV basis: `χ₂ₘ = z⁻ᵐ φ₂ₘ*` and `χ₂ₘ₋₁ = z⁻⁽ᵐ⁻¹⁾ φ₂ₘ₋₁`, the orthonormalization of
`1, z, z⁻¹, z², z⁻², …`. -/
def cmvBasis (μ : Measure Circle) (k : ℕ) (z : Circle) : ℂ :=
  (z : ℂ) ^ (-((k / 2 : ℕ) : ℤ)) *
    (if Even k then reversedPoly k (monicOP μ k) else monicOP μ k).eval (z : ℂ) /
      (Real.sqrt (verblunskyProd μ k) : ℂ)

/-- 3.3 For coefficients in the closed unit disc the CMV matrix is unitary, with columns and rows
orthonormal, and five-diagonal. -/
theorem cmvMatrix_unitary {α : ℕ → ℂ} (hα : ∀ n, ‖α n‖ ≤ 1) (i k : ℕ) :
    (∑ l ∈ Finset.range (i + k + 3), conj (cmvMatrix α l i) * cmvMatrix α l k =
        if i = k then 1 else 0) ∧
      (∑ l ∈ Finset.range (i + k + 3), cmvMatrix α i l * conj (cmvMatrix α k l) =
        if i = k then 1 else 0) ∧
      (i + 2 < k ∨ k + 2 < i → cmvMatrix α i k = 0) := by
  sorry

/-- 3.3 The CMV basis is orthonormal in `L²(μ)` and multiplication by `z` has matrix
`cmvMatrix (verblunsky μ)` in it. -/
theorem integral_cmvBasis (μ : Measure Circle) [IsProbabilityMeasure μ] (hμ : IsNontrivial μ)
    (i k : ℕ) :
    ∫ z, conj (cmvBasis μ i z) * cmvBasis μ k z ∂μ = (if i = k then 1 else 0) ∧
      ∫ z, conj (cmvBasis μ i z) * ((z : ℂ) * cmvBasis μ k z) ∂μ =
        cmvMatrix (verblunsky μ) i k := by
  sorry

/-- 3.3 The characteristic polynomial of the top left `n × n` block of the CMV matrix is `Φₙ`. -/
theorem charpoly_cmvMatrix (μ : Measure Circle) [IsProbabilityMeasure μ] (hμ : IsNontrivial μ)
    (n : ℕ) :
    (Matrix.of fun i j : Fin n ↦ cmvMatrix (verblunsky μ) i j).charpoly = monicOP μ n := by
  sorry

/-! ## Layer 4: Szegő's theorems -/

/-- 4.1 The density of `μ` with respect to normalized arc length. -/
def weight (μ : Measure Circle) (z : Circle) : ℝ :=
  (μ.rnDeriv arcMeasure z).toReal

/-- 4.1 The Szegő condition: the weight is positive almost everywhere and its logarithm is
integrable. -/
def SzegoCondition (μ : Measure Circle) : Prop :=
  (∀ᵐ z ∂arcMeasure, 0 < weight μ z) ∧ Integrable (fun z ↦ Real.log (weight μ z)) arcMeasure

/-- 4.1 Szegő's theorem: under the Szegő condition `∏_{j<n} (1 - |αⱼ|²) → exp ∫ log w dm`. -/
theorem tendsto_verblunskyProd (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hS : SzegoCondition μ) :
    Tendsto (verblunskyProd μ) atTop
      (𝓝 (Real.exp (∫ z, Real.log (weight μ z) ∂arcMeasure))) := by
  sorry

/-- 4.1 Szegő's theorem, degenerate case: without the Szegő condition the products tend to `0`. -/
theorem tendsto_verblunskyProd_zero (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hS : ¬SzegoCondition μ) :
    Tendsto (verblunskyProd μ) atTop (𝓝 0) := by
  sorry

/-- 4.2 The Kolmogorov–Krein theorem: polynomials are dense in `L²(μ)` if and only if the
Verblunsky coefficients are not square summable. -/
theorem polynomial_dense_iff (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hμ : IsNontrivial μ) :
    (∀ f : Circle → ℂ, MemLp f 2 μ → ∀ ε > (0 : ℝ),
        ∃ P : ℂ[X], ∫ z, ‖f z - P.eval (z : ℂ)‖ ^ 2 ∂μ < ε) ↔
      ¬Summable fun n ↦ ‖verblunsky μ n‖ ^ 2 := by
  sorry

/-- 4.3 The Szegő function `D(z) = exp((1/2) ∫ (ζ + z)/(ζ - z) log w(ζ) dm(ζ))`. -/
def szegoFunction (μ : Measure Circle) (z : ℂ) : ℂ :=
  Complex.exp ((1 / 2 : ℂ) *
    ∫ ζ : Circle, ((ζ : ℂ) + z) / ((ζ : ℂ) - z) * (Real.log (weight μ ζ) : ℂ) ∂arcMeasure)

/-- 4.3 Szegő asymptotics: under the Szegő condition `φₙ* → D⁻¹` locally uniformly on the
disc. -/
theorem tendstoLocallyUniformlyOn_reversedPoly (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hS : SzegoCondition μ) :
    TendstoLocallyUniformlyOn
      (fun n z ↦ (reversedPoly n (monicOP μ n)).eval z / (Real.sqrt (verblunskyProd μ n) : ℂ))
      (fun z ↦ (szegoFunction μ z)⁻¹) atTop (ball 0 1) := by
  sorry

/-- 4.3 The Christoffel function converges to `(1 - |ζ|²) |D(ζ)|²` inside the disc. -/
theorem tendsto_christoffel (μ : Measure Circle) [IsProbabilityMeasure μ]
    (hS : SzegoCondition μ) {ζ : ℂ} (hζ : ‖ζ‖ < 1) :
    Tendsto (fun n ↦ christoffel μ n ζ) atTop
      (𝓝 ((1 - ‖ζ‖ ^ 2) * ‖szegoFunction μ ζ‖ ^ 2)) := by
  sorry

/-- 4.4 Fourier coefficients `f̂(k) = ∫ z⁻ᵏ f(z) dm(z)` on the circle. -/
def circleFourier (f : Circle → ℂ) (k : ℤ) : ℂ :=
  ∫ z : Circle, (z : ℂ) ^ (-k) * f z ∂arcMeasure

/-- 4.4 Szegő's strong theorem for Bernstein–Szegő weights. For a nonzero polynomial `p` of degree
`m` without zeros on the unit circle and `L = -2 log |p|`, so that `w = e^L = |p|⁻²`, every
Toeplitz determinant of size `n ≥ m` satisfies `Dₙ(w) e^{-n L̂(0)} = exp ∑_{k ≥ 1} k |L̂(k)|²`. -/
theorem det_toeplitzSection_mul_exp_of_polynomial {p : ℂ[X]} (hp : p ≠ 0)
    (hroot : ∀ z, p.IsRoot z → ‖z‖ ≠ 1) {L : Circle → ℝ}
    (hL : ∀ z : Circle, L z = -(2 * Real.log ‖p.eval (z : ℂ)‖)) {n : ℕ} (hn : p.natDegree ≤ n) :
    (toeplitzSection (circleMoment
          (arcMeasure.withDensity fun z ↦ ENNReal.ofReal (Real.exp (L z)))) n).det *
        Complex.exp (-(n : ℂ) * circleFourier (fun z ↦ (L z : ℂ)) 0) =
      ((Real.exp (∑' k : ℕ, (k : ℝ) * ‖circleFourier (fun z ↦ (L z : ℂ)) k‖ ^ 2) : ℝ) : ℂ) := by
  sorry

/-! ## Supplier contracts -/

#check @TauCeti.circleDensityMeasure
#check @TauCeti.integral_circleDensityMeasure
#check @TauCeti.circleAverage_sub_zpow
#check @MeasureTheory.Measure.herglotzTransform
#check @MeasureTheory.Measure.differentiableOn_herglotzTransform
#check @MeasureTheory.Measure.re_herglotzTransform_nonneg
#check @TauCeti.exists_isFiniteMeasure_eq_herglotzTransform_add
#check @TauCeti.finite_measure_cluster_limit
#check @TauCeti.HardySpace.diskFunction
#check @TauCeti.HardySpace.norm_diskFunction_le
#check @TauCeti.HardySpace.tendsto_eLpNorm_diskFunction_sub
#check @TauCeti.HardySpace.diskFunction_apply_zero
#check @TauCeti.tendsto_planarPoissonIntegral
#check @TauCeti.harmonicOnNhd_planarPoissonIntegral
#check @TauCeti.HardySpace.diskFunction_def
#check @TauCeti.hardyBasis
#check @TauCeti.mem_hardySubmodule_iff
#check @Polynomial.Monic
#check @Polynomial.reflect
#check @Polynomial.coeff_reflect
#check @Matrix.charpoly
#check @Matrix.det_mul
#check @Matrix.det_transpose
#check @MeromorphicOn.circleAverage_log_norm
#check @Complex.norm_le_norm_of_mapsTo_ball
#check @MeasureTheory.Measure.rnDeriv
#check @MeasureTheory.Measure.haveLebesgueDecomposition_add
#check @MeasureTheory.ext_of_forall_integral_eq_of_IsFiniteMeasure
#check @ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints
#check @MeasureTheory.MemLp.exists_boundedContinuous_eLpNorm_sub_le
#check @ConvexOn.map_integral_le
#check @VitaliFamily.ae_tendsto_rnDeriv
#check @convexOn_exp
#check @MeasureTheory.tendsto_integral_of_dominated_convergence
#check @MeasureTheory.tendstoInMeasure_of_tendsto_eLpNorm
#check @MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae
#check @MeasureTheory.ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto
#check @AddCircle.homeomorphCircle
#check @IsUnifLocDoublingMeasure.vitaliFamily
#check @Complex.norm_le_of_forall_mem_frontier_norm_le

end TauCetiRoadmap.OrthogonalPolynomialsOnTheUnitCircle
