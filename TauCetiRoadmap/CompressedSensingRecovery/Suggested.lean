import Mathlib
import TauCeti.Probability.Distributions.Rademacher.Basic
import TauCeti.Analysis.Normed.Module.CoveringNumber
import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.EckartYoung

/-!
# Compressed sensing recovery: target signatures

**This file is not the roadmap and is not an exhaustive checklist.** The definitive document is
`README.md`. This file states the headlines of `README.md` that carry a Lean name, each with every
conclusion the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry`
proofs, together with the definitions those statements need; every definition has a real body.
The README's other headlines are targets of the same standing, stated in prose.

Conventions (README, Conventions). Signals live in `EuclideanSpace ℝ (Fin N)`, a measurement
matrix `A : Matrix (Fin m) (Fin N) ℝ` acts by `Matrix.toEuclideanLin`, sparsity is
`hammingNorm (WithLp.ofLp x)`, the `ℓ¹` norm of `x` is `restrictedL1Norm Finset.univ x`, and
`‖x‖` is the Euclidean norm. Matrix norms are the `ℓ²` operator norms of the scope
`Matrix.Norms.L2Operator`. Gaussian matrices are `toMatrix x` for `x` drawn from
`stdGaussian (EuclideanSpace ℝ (Fin m × Fin N))`; other random matrices are functions on a
probability space whose entries satisfy `HasIIDEntries`. Probabilities are `Measure.real`.
Widths are valued in `ℝ≥0∞`.

Local copies. `restrictedL1Norm`, `HasRIP` and `bestSparseL1Error` are owned by
MathematicalStatisticsFoundations (9.3); `designCol`, `HasRestrictedNullspace`,
`IsBasisPursuitSolution` and `HasRobustNullspace` by MathematicalStatisticsHighDimensional (2.1,
2.3); `HasIIDEntries`, `sparseSignMeasure` and `IsJLEntryLaw` by RandomProjectionsAndSketching
(Conventions, 2.1); `toMatrix` by GaussianComparisonInequalities (5.1). They live in
this roadmap's namespace under their short names. The block of `#check` commands at the end pins
the library declarations the README cites.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Finset Real TauCeti.Probability
open scoped ENNReal NNReal RealInnerProductSpace Matrix Matrix.Norms.L2Operator Pointwise

namespace TauCetiRoadmap.CompressedSensingRecovery

attribute [local instance] Classical.propDecidable

/-! ## Local copies of definitions owned elsewhere -/

section Vocabulary

variable {ι : Type*} [Fintype ι]

/-- Local copy of MathematicalStatisticsFoundations 9.3: the restricted `ℓ¹` norm
`∑_{j ∈ S} |xⱼ|`. On `Finset.univ` it is the `ℓ¹` norm. -/
def restrictedL1Norm (S : Finset ι) (x : EuclideanSpace ℝ ι) : ℝ :=
  ∑ j ∈ S, |x j|

/-- Local copy of MathematicalStatisticsFoundations 9.3: the restricted isometry property of
order `s` and constant `δ`. -/
def HasRIP {m : Type*} [Fintype m] (A : Matrix m ι ℝ) (s : ℕ) (δ : ℝ) : Prop :=
  ∀ x : EuclideanSpace ℝ ι, hammingNorm (WithLp.ofLp x) ≤ s →
    (1 - δ) * ‖x‖ ^ 2 ≤ ‖Matrix.toEuclideanLin A x‖ ^ 2 ∧
      ‖Matrix.toEuclideanLin A x‖ ^ 2 ≤ (1 + δ) * ‖x‖ ^ 2

/-- Local copy of MathematicalStatisticsFoundations 9.3: the best `s`-sparse `ℓ¹` error
`σₛ(x)₁`. -/
def bestSparseL1Error (s : ℕ) (x : EuclideanSpace ℝ ι) : ℝ :=
  ⨅ y : {y : EuclideanSpace ℝ ι // hammingNorm (WithLp.ofLp y) ≤ s},
    restrictedL1Norm Finset.univ (x - y.1)

/-- Local copy of MathematicalStatisticsHighDimensional 2.1: the `j`-th column of a matrix, as a
vector of `EuclideanSpace ℝ (Fin n)`. -/
def designCol {n : ℕ} (X : Matrix (Fin n) ι ℝ) (j : ι) : EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun i ↦ X i j)

end Vocabulary

section VocabularyFin

variable {n p : ℕ}

/-- Local copy of MathematicalStatisticsHighDimensional 2.1: the null space property with
respect to `S`, in the form "a kernel vector with `‖δ_{Sᶜ}‖₁ ≤ ‖δ_S‖₁` vanishes". -/
def HasRestrictedNullspace (X : Matrix (Fin n) (Fin p) ℝ) (S : Finset (Fin p)) : Prop :=
  ∀ δ : EuclideanSpace ℝ (Fin p), Matrix.toEuclideanLin X δ = 0 →
    restrictedL1Norm Sᶜ δ ≤ restrictedL1Norm S δ → δ = 0

/-- Local copy of MathematicalStatisticsHighDimensional 2.1: `b` is a basis pursuit solution
for the measurements `y`. -/
def IsBasisPursuitSolution (X : Matrix (Fin n) (Fin p) ℝ) (y : EuclideanSpace ℝ (Fin n))
    (b : EuclideanSpace ℝ (Fin p)) : Prop :=
  Matrix.toEuclideanLin X b = y ∧
    IsMinOn (restrictedL1Norm Finset.univ) {b' | Matrix.toEuclideanLin X b' = y} b

/-- Local copy of MathematicalStatisticsHighDimensional 2.3: the `ℓ²`-robust null space property
of order `s` with constants `ρ` and `τ`. -/
def HasRobustNullspace (A : Matrix (Fin n) (Fin p) ℝ) (s : ℕ) (ρ τ : ℝ) : Prop :=
  ∀ (v : EuclideanSpace ℝ (Fin p)) (S : Finset (Fin p)), S.card ≤ s →
    √(∑ j ∈ S, v j ^ 2) ≤
      ρ * restrictedL1Norm Sᶜ v / √(s : ℝ) + τ * ‖Matrix.toEuclideanLin A v‖

/-- Local copy of GaussianComparisonInequalities 5.1 (numbered 5.0 in its `Suggested.lean`): the
`m × n` matrix whose `(i, j)` entry is the coordinate `(i, j)` of a vector of
`EuclideanSpace ℝ (Fin m × Fin n)`; under `stdGaussian` it has independent standard Gaussian
entries. -/
def toMatrix {m n : ℕ} (x : EuclideanSpace ℝ (Fin m × Fin n)) : Matrix (Fin m) (Fin n) ℝ :=
  Matrix.of fun i j => x (i, j)

end VocabularyFin

section VocabularyProb

variable {Ω : Type*} [MeasurableSpace Ω]

/-- Local copy of RandomProjectionsAndSketching (Conventions): the coordinates of `X` are
mutually independent under `μ` and each has law `ν`. -/
def HasIIDEntries {ι : Type*} (μ : Measure Ω) (X : Ω → ι → ℝ) (ν : Measure ℝ) : Prop :=
  iIndepFun (fun i ω ↦ X ω i) μ ∧ ∀ i, HasLaw (fun ω ↦ X ω i) ν μ

/-- Local copy of RandomProjectionsAndSketching 2.1: the sparse sign law. -/
def sparseSignMeasure : Measure ℝ :=
  (1 / 6 : ENNReal) • Measure.dirac (Real.sqrt 3) + (2 / 3 : ENNReal) • Measure.dirac 0 +
    (1 / 6 : ENNReal) • Measure.dirac (-Real.sqrt 3)

/-- Local copy of RandomProjectionsAndSketching 2.1: standard Gaussian, Rademacher or sparse
sign entries. -/
def IsJLEntryLaw (ν : Measure ℝ) : Prop :=
  ν = gaussianReal 0 1 ∨ ν = rademacherMeasure ∨ ν = sparseSignMeasure

end VocabularyProb

/-! ## Layer 1: null space properties -/

section Layer1

variable {m N : ℕ}

/-- **1.1** If the null space property holds for every `S` with `|S| ≤ s` and `2s ≤ N`, then
`2s ≤ m` (Foucart–Rauhut, Theorem 2.13 and the remark after it, p. 49). -/
theorem two_mul_le_of_hasRestrictedNullspace {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ}
    (hsN : 2 * s ≤ N) (hA : ∀ S : Finset (Fin N), S.card ≤ s → HasRestrictedNullspace A S) :
    2 * s ≤ m := by
  sorry

/-- **1.2** The stable null space property with respect to `S` and constant `ρ`
(Foucart–Rauhut, Definition 4.11): `‖v_S‖₁ ≤ ρ ‖v_{Sᶜ}‖₁` for every `v ∈ ker A`. -/
def HasStableNullspace (A : Matrix (Fin m) (Fin N) ℝ) (S : Finset (Fin N)) (ρ : ℝ) : Prop :=
  ∀ v : EuclideanSpace ℝ (Fin N), Matrix.toEuclideanLin A v = 0 →
    restrictedL1Norm S v ≤ ρ * restrictedL1Norm Sᶜ v

/-- **1.2** The stable null space property is the comparison inequality (4.10)
(Foucart–Rauhut, Theorem 4.14). -/
theorem hasStableNullspace_iff {A : Matrix (Fin m) (Fin N) ℝ} {S : Finset (Fin N)} {ρ : ℝ}
    (hρ0 : 0 ≤ ρ) (hρ : ρ < 1) :
    HasStableNullspace A S ρ ↔
      ∀ x z : EuclideanSpace ℝ (Fin N), Matrix.toEuclideanLin A z = Matrix.toEuclideanLin A x →
        restrictedL1Norm univ (z - x) ≤
          (1 + ρ) / (1 - ρ) *
            (restrictedL1Norm univ z - restrictedL1Norm univ x + 2 * restrictedL1Norm Sᶜ x) := by
  sorry

/-- **1.3** Stability of basis pursuit (Foucart–Rauhut, Theorem 4.12). -/
theorem restrictedL1Norm_sub_le_of_hasStableNullspace {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ}
    {ρ : ℝ} (hρ0 : 0 ≤ ρ) (hρ : ρ < 1)
    (hA : ∀ S : Finset (Fin N), S.card ≤ s → HasStableNullspace A S ρ)
    (x xs : EuclideanSpace ℝ (Fin N))
    (hxs : IsBasisPursuitSolution A (Matrix.toEuclideanLin A x) xs) :
    restrictedL1Norm univ (x - xs) ≤ 2 * (1 + ρ) / (1 - ρ) * bestSparseL1Error s x := by
  sorry

/-- **1.4** The null space property gives the stable null space property for some `ρ < 1`
(Foucart–Rauhut, Remark 4.16). -/
theorem exists_hasStableNullspace {A : Matrix (Fin m) (Fin N) ℝ} {S : Finset (Fin N)}
    (hA : HasRestrictedNullspace A S) : ∃ ρ : ℝ, 0 ≤ ρ ∧ ρ < 1 ∧ HasStableNullspace A S ρ := by
  sorry

/-- **1.5** The robust null space property with respect to `S`, constants `ρ`, `τ` and the
Euclidean norm on the measurements (Foucart–Rauhut, Definition 4.17):
`‖v_S‖₁ ≤ ρ ‖v_{Sᶜ}‖₁ + τ ‖Av‖` for every `v`. -/
def HasRobustNullspaceAt (A : Matrix (Fin m) (Fin N) ℝ) (S : Finset (Fin N)) (ρ τ : ℝ) : Prop :=
  ∀ v : EuclideanSpace ℝ (Fin N),
    restrictedL1Norm S v ≤ ρ * restrictedL1Norm Sᶜ v + τ * ‖Matrix.toEuclideanLin A v‖

/-- **1.5** The robust null space property is the comparison inequality of Foucart–Rauhut,
Theorem 4.20. -/
theorem hasRobustNullspaceAt_iff {A : Matrix (Fin m) (Fin N) ℝ} {S : Finset (Fin N)} {ρ τ : ℝ}
    (hρ0 : 0 ≤ ρ) (hρ : ρ < 1) :
    HasRobustNullspaceAt A S ρ τ ↔
      ∀ x z : EuclideanSpace ℝ (Fin N),
        restrictedL1Norm univ (z - x) ≤
          (1 + ρ) / (1 - ρ) *
              (restrictedL1Norm univ z - restrictedL1Norm univ x + 2 * restrictedL1Norm Sᶜ x) +
            2 * τ / (1 - ρ) * ‖Matrix.toEuclideanLin A (z - x)‖ := by
  sorry

/-- **1.6** Robustness of quadratically constrained basis pursuit in `ℓ¹`
(Foucart–Rauhut, Theorem 4.19). -/
theorem restrictedL1Norm_sub_le_of_hasRobustNullspaceAt {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ}
    {ρ τ : ℝ} (hρ0 : 0 ≤ ρ) (hρ : ρ < 1) (hτ : 0 ≤ τ)
    (hA : ∀ S : Finset (Fin N), S.card ≤ s → HasRobustNullspaceAt A S ρ τ)
    (x : EuclideanSpace ℝ (Fin N)) (y : EuclideanSpace ℝ (Fin m)) {η : ℝ}
    (hx : ‖Matrix.toEuclideanLin A x - y‖ ≤ η) {xs : EuclideanSpace ℝ (Fin N)}
    (hxs : ‖Matrix.toEuclideanLin A xs - y‖ ≤ η)
    (hmin : IsMinOn (restrictedL1Norm univ) {z | ‖Matrix.toEuclideanLin A z - y‖ ≤ η} xs) :
    restrictedL1Norm univ (x - xs) ≤
      2 * (1 + ρ) / (1 - ρ) * bestSparseL1Error s x + 4 * τ / (1 - ρ) * η := by
  sorry

end Layer1

/-! ## Layer 2: error bounds in `ℓᵖ`, `1 ≤ p ≤ 2` -/

section Layer2

variable {ι : Type*} [Fintype ι]

/-- **2.1** The restricted `ℓᵖ` quantity `(∑_{j ∈ S} |xⱼ|ᵖ)^{1/p}`; for `1 ≤ p` it is the `ℓᵖ`
norm of `x` restricted to `S`. -/
def restrictedLpNorm (p : ℝ) (S : Finset ι) (x : EuclideanSpace ℝ ι) : ℝ :=
  (∑ j ∈ S, |x j| ^ p) ^ p⁻¹

/-- **2.1** The `ℓᵖ` norm `(∑ⱼ |xⱼ|ᵖ)^{1/p}`, used for `1 ≤ p ≤ 2`. -/
def lpNorm (p : ℝ) (x : EuclideanSpace ℝ ι) : ℝ :=
  restrictedLpNorm p univ x

/-- **2.2** Stechkin's bound: the tail of `x` off a set of `s` largest entries satisfies
`‖x_{Sᶜ}‖_q ≤ s^{1/q - 1} ‖x‖₁` (Foucart–Rauhut, Proposition 2.3 with `p = 1`; for `q > 1` a
consequence of the finite case `p = 1` of ParametricApproximationAndModelReduction 2.3). -/
theorem restrictedLpNorm_compl_le {q : ℝ} (hq : 1 ≤ q) {s : ℕ} (hs : 1 ≤ s)
    (x : EuclideanSpace ℝ ι) (S : Finset ι) (hS : S.card = s)
    (hmax : ∀ i ∈ S, ∀ j ∉ S, |x j| ≤ |x i|) :
    restrictedLpNorm q Sᶜ x ≤ (s : ℝ) ^ (q⁻¹ - 1) * restrictedL1Norm univ x := by
  sorry

variable {m N : ℕ}

/-- **2.3** The `ℓᵖ` comparison inequality under the `ℓ²`-robust null space property, with
`C = (1 + ρ)²/(1 - ρ)` and `D = (3 + ρ)τ/(1 - ρ)` (Foucart–Rauhut, Theorem 4.25 with `q = 2`). -/
theorem lpNorm_sub_le_of_hasRobustNullspace {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ} {ρ τ p : ℝ}
    (hs : 1 ≤ s) (hρ0 : 0 ≤ ρ) (hρ : ρ < 1) (hp1 : 1 ≤ p) (hp2 : p ≤ 2)
    (hA : HasRobustNullspace A s ρ τ) (x z : EuclideanSpace ℝ (Fin N)) :
    lpNorm p (z - x) ≤
      (1 + ρ) ^ 2 / (1 - ρ) / (s : ℝ) ^ (1 - p⁻¹) *
          (restrictedL1Norm univ z - restrictedL1Norm univ x + 2 * bestSparseL1Error s x) +
        (3 + ρ) * τ / (1 - ρ) * (s : ℝ) ^ (p⁻¹ - 1 / 2) *
          ‖Matrix.toEuclideanLin A (z - x)‖ := by
  sorry

/-- **2.4** Robustness of quadratically constrained basis pursuit in `ℓᵖ`, `1 ≤ p ≤ 2`
(Foucart–Rauhut, Theorem 4.22 with `q = 2`, constants of Theorem 4.25). -/
theorem lpNorm_sub_le_of_isMinOn {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ} {ρ τ p : ℝ}
    (hs : 1 ≤ s) (hρ0 : 0 ≤ ρ) (hρ : ρ < 1) (hτ : 0 ≤ τ) (hp1 : 1 ≤ p) (hp2 : p ≤ 2)
    (hA : HasRobustNullspace A s ρ τ)
    (x : EuclideanSpace ℝ (Fin N)) (y : EuclideanSpace ℝ (Fin m)) {η : ℝ}
    (hx : ‖Matrix.toEuclideanLin A x - y‖ ≤ η) {xs : EuclideanSpace ℝ (Fin N)}
    (hxs : ‖Matrix.toEuclideanLin A xs - y‖ ≤ η)
    (hmin : IsMinOn (restrictedL1Norm univ) {z | ‖Matrix.toEuclideanLin A z - y‖ ≤ η} xs) :
    lpNorm p (x - xs) ≤
      2 * (1 + ρ) ^ 2 / (1 - ρ) / (s : ℝ) ^ (1 - p⁻¹) * bestSparseL1Error s x +
        2 * (3 + ρ) * τ / (1 - ρ) * (s : ℝ) ^ (p⁻¹ - 1 / 2) * η := by
  sorry

end Layer2

/-! ## Layer 3: restricted isometry constants -/

section Layer3

variable {m N : ℕ}

/-- **3.1** The deviation `‖A_Sᵀ A_S - I‖` of the Gram matrix of the columns in `S` from the
identity, in the `ℓ²` operator norm. -/
def restrictedGramDeviation (A : Matrix (Fin m) (Fin N) ℝ) (S : Finset (Fin N)) : ℝ≥0 :=
  ‖(A.submatrix id ((↑) : S → Fin N))ᵀ * A.submatrix id ((↑) : S → Fin N) - 1‖₊

/-- **3.1** The restricted isometry constant `δₛ = max_{|S| ≤ s} ‖A_Sᵀ A_S - I‖`
(Foucart–Rauhut, Definition 6.1 and (6.2)). -/
def restrictedIsometryConstant (A : Matrix (Fin m) (Fin N) ℝ) (s : ℕ) : ℝ :=
  (((univ : Finset (Finset (Fin N))).filter fun S ↦ S.card ≤ s).sup
    (restrictedGramDeviation A) : ℝ≥0)

/-- **3.1** For `δ ≥ 0`, the restricted isometry property with constant `δ` is
`δₛ ≤ δ` (Foucart–Rauhut, Definition 6.1 and (6.2)). -/
theorem hasRIP_iff_restrictedIsometryConstant_le {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ} {δ : ℝ}
    (hδ : 0 ≤ δ) : HasRIP A s δ ↔ restrictedIsometryConstant A s ≤ δ := by
  sorry

/-- **3.2** Near-orthogonality of disjointly supported sparse vectors (Foucart–Rauhut,
Proposition 6.3). -/
theorem abs_inner_le_restrictedIsometryConstant {A : Matrix (Fin m) (Fin N) ℝ} {s t : ℕ}
    (u v : EuclideanSpace ℝ (Fin N)) (hu : hammingNorm (WithLp.ofLp u) ≤ s)
    (hv : hammingNorm (WithLp.ofLp v) ≤ t) (huv : ∀ j, u j = 0 ∨ v j = 0) :
    |⟪Matrix.toEuclideanLin A u, Matrix.toEuclideanLin A v⟫| ≤
      restrictedIsometryConstant A (s + t) * ‖u‖ * ‖v‖ := by
  sorry

/-- **3.3** The square-root lifting inequality for a nonincreasing nonnegative sequence
(Foucart–Rauhut, Lemma 6.14). -/
theorem sqrt_sum_sq_le_of_antitone {n : ℕ} (a : Fin (n + 1) → ℝ) (ha : Antitone a)
    (h0 : 0 ≤ a (Fin.last n)) :
    √(∑ i, a i ^ 2) ≤
      (∑ i, a i) / √((n : ℝ) + 1) + √((n : ℝ) + 1) / 4 * (a 0 - a (Fin.last n)) := by
  sorry

/-- **3.4** `δ₂ₛ < 4/√41` gives the `ℓ²`-robust null space property of order `s` with the
explicit constants `ρ = δ/(√(1 - δ²) - δ/4)` and `τ = √(1 + δ)/(√(1 - δ²) - δ/4)`, and `ρ < 1`
(Foucart–Rauhut, Theorem 6.13). -/
theorem hasRobustNullspace_of_restrictedIsometryConstant_lt {A : Matrix (Fin m) (Fin N) ℝ}
    {s : ℕ} {δ : ℝ} (hδA : restrictedIsometryConstant A (2 * s) = δ) (hδ : δ < 4 / √41) :
    δ / (√(1 - δ ^ 2) - δ / 4) < 1 ∧
      HasRobustNullspace A s (δ / (√(1 - δ ^ 2) - δ / 4))
        (√(1 + δ) / (√(1 - δ ^ 2) - δ / 4)) := by
  sorry

end Layer3

/-! ## Layer 4: random matrices -/

section Layer4

/-- **4.2** Tails of the extreme singular values of `m^{-1/2} G` for an `m × s` standard Gaussian
matrix `G` (Foucart–Rauhut, Theorem 9.26). The largest singular value has index `0`, the
smallest index `s - 1`. -/
theorem singularValues_toMatrix_tail {m s : ℕ} (hs : 1 ≤ s) {t : ℝ} (ht : 0 ≤ t) :
    (stdGaussian (EuclideanSpace ℝ (Fin m × Fin s))).real
        {x | 1 + √((s : ℝ) / m) + t ≤
          (Matrix.toEuclideanLin ((√(m : ℝ))⁻¹ • toMatrix x)).singularValues 0} ≤
        Real.exp (-(m : ℝ) * t ^ 2 / 2) ∧
      (stdGaussian (EuclideanSpace ℝ (Fin m × Fin s))).real
        {x | (Matrix.toEuclideanLin ((√(m : ℝ))⁻¹ • toMatrix x)).singularValues
            (s - 1) ≤ 1 - √((s : ℝ) / m) - t} ≤
        Real.exp (-(m : ℝ) * t ^ 2 / 2) := by
  sorry

/-- **4.3** The restricted isometry constant of a normalized Gaussian matrix
(Foucart–Rauhut, Theorem 9.27), with `γ = (2 log(eN/s))^{-1/2}`. -/
theorem gaussian_restrictedIsometryConstant_tail {m N s : ℕ} (hs : 1 ≤ s) (hsN : s ≤ N)
    {η ε : ℝ} (hη : 0 < η) (hε : 0 < ε)
    (hm : 2 / η ^ 2 * (s * Real.log (Real.exp 1 * N / s) + Real.log (2 / ε)) ≤ m) :
    (stdGaussian (EuclideanSpace ℝ (Fin m × Fin N))).real
        {x | 2 * (1 + (√(2 * Real.log (Real.exp 1 * N / s)))⁻¹) * η +
              (1 + (√(2 * Real.log (Real.exp 1 * N / s)))⁻¹) ^ 2 * η ^ 2 <
            restrictedIsometryConstant ((√(m : ℝ))⁻¹ • toMatrix x) s} ≤ ε := by
  sorry

/-- **4.4** The simplified form `δₛ ≤ δ` under `m ≥ C̃ δ⁻² (s log(eN/s) + log(2/ε))` with
`C = 2(1 + 2^{-1/2}) + (1 + 2^{-1/2})²` and `C̃ = 2C²` (Foucart–Rauhut, Remark 9.28). -/
theorem gaussian_restrictedIsometryConstant_le {m N s : ℕ} (hs : 1 ≤ s) (hsN : s ≤ N)
    {δ ε : ℝ} (hδ : 0 < δ) (hδC : δ ≤ 2 * (1 + (√2)⁻¹) + (1 + (√2)⁻¹) ^ 2) (hε : 0 < ε)
    (hm : 2 * (2 * (1 + (√2)⁻¹) + (1 + (√2)⁻¹) ^ 2) ^ 2 / δ ^ 2 *
        (s * Real.log (Real.exp 1 * N / s) + Real.log (2 / ε)) ≤ m) :
    (stdGaussian (EuclideanSpace ℝ (Fin m × Fin N))).real
        {x | δ < restrictedIsometryConstant ((√(m : ℝ))⁻¹ • toMatrix x) s} ≤ ε := by
  sorry

variable {Ω : Type*} [MeasurableSpace Ω]

/-- **4.5** The restricted isometry property from the concentration inequality (9.7), with
`C = 2/(3c)` (Foucart–Rauhut, Theorem 9.11). The concentration hypothesis is stated with a
strict inequality inside the event, as the supplier proves it; see the README. -/
theorem restrictedIsometryConstant_tail_of_concentration {m N : ℕ} {μ : Measure Ω}
    [IsProbabilityMeasure μ] {B : Ω → Matrix (Fin m) (Fin N) ℝ} {c : ℝ} (hc : 0 < c)
    (hconc : ∀ (x : EuclideanSpace ℝ (Fin N)) (t : ℝ), 0 < t → t < 1 →
      μ.real {ω | t * ‖x‖ ^ 2 < |‖Matrix.toEuclideanLin (B ω) x‖ ^ 2 - ‖x‖ ^ 2|} ≤
        2 * Real.exp (-c * t ^ 2 * m))
    {s : ℕ} (hsN : s ≤ N) {δ ε : ℝ} (hδ0 : 0 < δ) (hδ1 : δ < 1) (hε : 0 < ε)
    (hm : 2 / (3 * c) / δ ^ 2 *
        (s * (9 + 2 * Real.log ((N : ℝ) / s)) + 2 * Real.log (2 / ε)) ≤ m) :
    μ.real {ω | δ < restrictedIsometryConstant (B ω) s} ≤ ε := by
  sorry

/-- **4.6** Matrices with independent standard Gaussian, Rademacher or sparse sign entries:
Theorem 9.11 with `c = 1/12`, that is `C = 8`. -/
theorem restrictedIsometryConstant_tail_of_isJLEntryLaw {m N : ℕ} {μ : Measure Ω}
    [IsProbabilityMeasure μ] {ν : Measure ℝ} (hν : IsJLEntryLaw ν)
    {A : Ω → Matrix (Fin m) (Fin N) ℝ}
    (hA : HasIIDEntries μ (fun ω (p : Fin m × Fin N) ↦ A ω p.1 p.2) ν)
    {s : ℕ} (hsN : s ≤ N) {δ ε : ℝ} (hδ0 : 0 < δ) (hδ1 : δ < 1) (hε : 0 < ε)
    (hm : 8 / δ ^ 2 * (s * (9 + 2 * Real.log ((N : ℝ) / s)) + 2 * Real.log (2 / ε)) ≤ m) :
    μ.real {ω | δ < restrictedIsometryConstant ((√(m : ℝ))⁻¹ • A ω) s} ≤ ε := by
  sorry

end Layer4

/-! ## Layer 5: coherence and orthogonal matching pursuit -/

section Layer5

variable {m N : ℕ}

/-- **5.1** The coherence `μ = max_{i ≠ j} |⟪aᵢ, aⱼ⟫|` of the columns (Foucart–Rauhut,
Definition 5.1, where the columns are `ℓ²`-normalized); `0` when `N ≤ 1`. -/
def coherence (A : Matrix (Fin m) (Fin N) ℝ) : ℝ :=
  ((univ : Finset (Fin N)).offDiag.sup fun p ↦ ‖⟪designCol A p.1, designCol A p.2⟫‖₊ : ℝ≥0)

/-- **5.1** The `ℓ¹`-coherence function `μ₁(s) = maxᵢ max_{S ∌ i, |S| ≤ s} ∑_{j ∈ S} |⟪aᵢ, aⱼ⟫|`
(Foucart–Rauhut, Definition 5.2, with `|S| = s` there; the two agree for `s ≤ N - 1`). -/
def coherenceFunction (A : Matrix (Fin m) (Fin N) ℝ) (s : ℕ) : ℝ :=
  ((univ : Finset (Fin N)).sup fun i ↦
    (((univ.erase i).powerset.filter fun S ↦ S.card ≤ s).sup fun S ↦
      ∑ j ∈ S, ‖⟪designCol A i, designCol A j⟫‖₊) : ℝ≥0)

/-- **5.2** `μ ≤ μ₁(s) ≤ s μ` for `s ≥ 1` (Foucart–Rauhut, (5.2)). -/
theorem coherence_le_coherenceFunction (A : Matrix (Fin m) (Fin N) ℝ) {s : ℕ} (hs : 1 ≤ s) :
    coherence A ≤ coherenceFunction A s ∧ coherenceFunction A s ≤ s * coherence A := by
  sorry

/-- **5.3** The Welch bound `μ² ≥ (N - m)/(m(N - 1))` (Foucart–Rauhut, Theorem 5.7): the
coherence form of the relative bound of EquiangularLinesAndTwoGraphs 4.3. -/
theorem welch_bound {A : Matrix (Fin m) (Fin N) ℝ} (hN : 1 ≤ N)
    (hcol : ∀ j, ‖designCol A j‖ = 1) :
    ((N : ℝ) - m) / (m * ((N : ℝ) - 1)) ≤ coherence A ^ 2 := by
  sorry

/-- **5.3** Equality in the Welch bound holds exactly for equiangular tight frames
(Foucart–Rauhut, Theorem 5.7 and Definition 5.6). -/
theorem welch_bound_eq_iff {A : Matrix (Fin m) (Fin N) ℝ} (hN : 2 ≤ N)
    (hcol : ∀ j, ‖designCol A j‖ = 1) :
    coherence A ^ 2 = ((N : ℝ) - m) / (m * ((N : ℝ) - 1)) ↔
      (∀ j k, j ≠ k → |⟪designCol A j, designCol A k⟫| = coherence A) ∧
        A * Aᵀ = ((N : ℝ) / m) • (1 : Matrix (Fin m) (Fin m) ℝ) := by
  sorry

/-- **5.4** Restricted isometry constants from coherence: `δ₁ = 0`, `δ₂ = μ` and
`δₛ ≤ μ₁(s - 1)` (Foucart–Rauhut, Theorem 5.3 and Proposition 6.2). -/
theorem restrictedIsometryConstant_le_coherenceFunction {A : Matrix (Fin m) (Fin N) ℝ}
    (hcol : ∀ j, ‖designCol A j‖ = 1) :
    restrictedIsometryConstant A 1 = 0 ∧ restrictedIsometryConstant A 2 = coherence A ∧
      ∀ s, restrictedIsometryConstant A s ≤ coherenceFunction A (s - 1) := by
  sorry

/-- **5.5** `(S, x)` is a run of `n` steps of orthogonal matching pursuit for the measurements
`y` (Foucart–Rauhut, (OMP₁) and (OMP₂)): `S 0 = ∅`, `x 0 = 0`, and step `k + 1` adds an index
maximizing `|⟪aⱼ, y - A xₖ⟫|` (any maximizer) and takes for `x (k + 1)` any least-squares
solution supported on `S (k + 1)`. -/
def IsOMPRun (A : Matrix (Fin m) (Fin N) ℝ) (y : EuclideanSpace ℝ (Fin m)) (n : ℕ)
    (S : ℕ → Finset (Fin N)) (x : ℕ → EuclideanSpace ℝ (Fin N)) : Prop :=
  S 0 = ∅ ∧ x 0 = 0 ∧ ∀ k < n, ∃ j,
    (∀ l, |⟪designCol A l, y - Matrix.toEuclideanLin A (x k)⟫| ≤
      |⟪designCol A j, y - Matrix.toEuclideanLin A (x k)⟫|) ∧
    S (k + 1) = insert j (S k) ∧ (∀ l ∉ S (k + 1), x (k + 1) l = 0) ∧
    ∀ z : EuclideanSpace ℝ (Fin N), (∀ l ∉ S (k + 1), z l = 0) →
      ‖y - Matrix.toEuclideanLin A (x (k + 1))‖ ≤ ‖y - Matrix.toEuclideanLin A z‖

/-- **5.5** Sufficient condition for recovery by orthogonal matching pursuit (Foucart–Rauhut,
Proposition 3.5, the direction "if"): if `A_S` is injective and (3.6) holds, every run of
`|S|` steps from `y = Ax` with `x` supported on `S` passes through `x`. -/
theorem exists_le_eq_of_isOMPRun {A : Matrix (Fin m) (Fin N) ℝ} (S : Finset (Fin N))
    (hinj : ∀ z : EuclideanSpace ℝ (Fin N), (∀ l ∉ S, z l = 0) →
      Matrix.toEuclideanLin A z = 0 → z = 0)
    (hsep : ∀ z : EuclideanSpace ℝ (Fin N), (∀ l ∉ S, z l = 0) →
      Matrix.toEuclideanLin A z ≠ 0 → ∀ l ∉ S, ∃ j ∈ S,
        |⟪designCol A l, Matrix.toEuclideanLin A z⟫| < |⟪designCol A j, Matrix.toEuclideanLin A z⟫|)
    (x : EuclideanSpace ℝ (Fin N)) (hx : ∀ l ∉ S, x l = 0) {T : ℕ → Finset (Fin N)}
    {xs : ℕ → EuclideanSpace ℝ (Fin N)}
    (hrun : IsOMPRun A (Matrix.toEuclideanLin A x) S.card T xs) :
    ∃ k ≤ S.card, xs k = x := by
  sorry

/-- **5.6** Under `μ₁(s) + μ₁(s - 1) < 1`, orthogonal matching pursuit recovers every
`s`-sparse vector in at most `s` steps (Foucart–Rauhut, Theorem 5.14). -/
theorem exists_le_eq_of_isOMPRun_of_coherenceFunction {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ}
    (hcol : ∀ j, ‖designCol A j‖ = 1)
    (hμ : coherenceFunction A s + coherenceFunction A (s - 1) < 1)
    (x : EuclideanSpace ℝ (Fin N)) (hx : hammingNorm (WithLp.ofLp x) ≤ s)
    {T : ℕ → Finset (Fin N)} {xs : ℕ → EuclideanSpace ℝ (Fin N)}
    (hrun : IsOMPRun A (Matrix.toEuclideanLin A x) s T xs) :
    ∃ k ≤ s, xs k = x := by
  sorry

/-- **5.7** Under `μ₁(s) + μ₁(s - 1) < 1`, every `s`-sparse vector is the unique basis pursuit
solution for its measurements (Foucart–Rauhut, Theorem 5.15). -/
theorem isBasisPursuitSolution_iff_of_coherenceFunction {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ}
    (hcol : ∀ j, ‖designCol A j‖ = 1)
    (hμ : coherenceFunction A s + coherenceFunction A (s - 1) < 1)
    (x : EuclideanSpace ℝ (Fin N)) (hx : hammingNorm (WithLp.ofLp x) ≤ s)
    (b : EuclideanSpace ℝ (Fin N)) :
    IsBasisPursuitSolution A (Matrix.toEuclideanLin A x) b ↔ b = x := by
  sorry

end Layer5

/-! ## Layer 6: Gelfand widths and lower bounds -/

section Layer6

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **6.1** The Gelfand `m`-width `inf_{codim L ≤ m} sup_{x ∈ K ∩ L} ‖x‖` (Foucart–Rauhut,
Definition 10.1). The supremum over an empty set is `0`. -/
def gelfandWidth (K : Set E) (m : ℕ) : ℝ≥0∞ :=
  ⨅ (L : Submodule ℝ E) (_ : Module.rank ℝ (E ⧸ L) ≤ m), ⨆ x ∈ K ∩ (L : Set E), ‖x‖ₑ

/-- **6.1** The compressive `m`-width `inf_{A, Δ} sup_{x ∈ K} ‖x - Δ(Ax)‖` over linear
`A : E → ℝᵐ` and arbitrary `Δ : ℝᵐ → E` (Foucart–Rauhut, Definition 10.2); the minimal error of
QuasiMonteCarloSparseGridsAndTractability 4.1 for the identity map. -/
def compressiveWidth (K : Set E) (m : ℕ) : ℝ≥0∞ :=
  ⨅ (A : E →ₗ[ℝ] (Fin m → ℝ)) (Δ : (Fin m → ℝ) → E), ⨆ x ∈ K, ‖x - Δ (A x)‖ₑ

/-- **6.2** For a symmetric set the Gelfand width is at most the compressive width
(Foucart–Rauhut, Theorem 10.4, non-adaptive part). -/
theorem gelfandWidth_le_compressiveWidth {K : Set E} (hK : ∀ x ∈ K, -x ∈ K) (m : ℕ) :
    gelfandWidth K m ≤ compressiveWidth K m := by
  sorry

/-- **6.2** If moreover `K + K ⊆ a K`, the compressive width is at most `a` times the Gelfand
width (Foucart–Rauhut, Theorem 10.4). -/
theorem compressiveWidth_le_mul_gelfandWidth {K : Set E} (hK : ∀ x ∈ K, -x ∈ K) (a : ℝ≥0)
    (hKa : ∀ x ∈ K, ∀ y ∈ K, x + y ∈ (a : ℝ) • K) (m : ℕ) :
    compressiveWidth K m ≤ a * gelfandWidth K m := by
  sorry

/-- **6.3** The unit `ℓ¹` ball of `ℝᴺ`, as a subset of `ℓᵖ`. -/
def l1Ball (p : ℝ≥0∞) (N : ℕ) : Set (PiLp p fun _ : Fin N ↦ ℝ) :=
  {x | ∑ j, |WithLp.ofLp x j| ≤ 1}

variable {m N : ℕ}

/-- **6.4** If every `2s`-sparse vector is a basis pursuit solution for its measurements, then
`m ≥ s log(N/(5s))/log 9` (Foucart–Rauhut, Theorem 10.11, with the packing of
MathematicalStatisticsHighDimensional 1.5 in place of Lemma 10.12). The bound has content only
for `1 ≤ s` and `5s < N`; otherwise its right side is at most `0`. -/
theorem le_of_forall_isBasisPursuitSolution {A : Matrix (Fin m) (Fin N) ℝ} {s : ℕ}
    (hA : ∀ x : EuclideanSpace ℝ (Fin N), hammingNorm (WithLp.ofLp x) ≤ 2 * s →
      IsBasisPursuitSolution A (Matrix.toEuclideanLin A x) x) :
    (s : ℝ) / Real.log 9 * Real.log ((N : ℝ) / (5 * s)) ≤ m := by
  sorry

/-- **6.5** Lower bound for the Gelfand widths of the `ℓ¹` ball in `ℓᵖ`, `1 ≤ p ≤ ∞`
(Foucart–Rauhut, Theorem 10.10, stated there for `p > 1`). -/
theorem le_gelfandWidth_l1Ball :
    ∃ c : ℝ, 0 < c ∧ ∀ (N m : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)], 1 ≤ m → m < N →
      ENNReal.ofReal
          (c * min 1 (Real.log (Real.exp 1 * N / m) / m) ^ (1 - p⁻¹.toReal)) ≤
        gelfandWidth (l1Ball p N) m := by
  sorry

/-- **6.6** Upper bound for the Gelfand widths of the `ℓ¹` ball in `ℓᵖ`, `1 ≤ p ≤ 2`
(Foucart–Rauhut, Theorem 10.9). -/
theorem gelfandWidth_l1Ball_le :
    ∃ C : ℝ, 0 < C ∧ ∀ (N m : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)], p ≤ 2 → 1 ≤ m →
      gelfandWidth (l1Ball p N) m ≤
        ENNReal.ofReal
          (C * min 1 (Real.log (Real.exp 1 * N / m) / m) ^ (1 - p⁻¹.toReal)) := by
  sorry

end Layer6

/-! ## Library declarations cited in the README -/

#check @Matrix.toEuclideanLin
#check @Matrix.submatrix
#check @Matrix.l2_opNorm_def
#check @hammingNorm
#check @WithLp.ofLp
#check @WithLp.toLp
#check @PiLp
#check @LinearMap.singularValues
#check @LinearMap.singularValues_antitone
#check @LinearMap.abs_singularValues_sub_singularValues_le
#check @stdGaussian
#check @stdGaussian_eq_map_pi_orthonormalBasis
#check @gaussianReal
#check @Measure.pi
#check @HasLaw
#check @iIndepFun
#check @Measure.real
#check @measure_biUnion_finset_le
#check @IsMinOn
#check @eigenvalue_mem_ball
#check @Module.rank
#check @rademacherMeasure
#check @TauCeti.card_le_of_isSeparated_of_subset_closedBall
#check @TauCeti.exists_finset_isCover_sphere

end TauCetiRoadmap.CompressedSensingRecovery
