module

public import Mathlib
public import TauCeti.Analysis.Normed.Ring.StableSequence
public import TauCeti.Analysis.InnerProductSpace.SingularSubspace.Perturbation
public import TauCeti.Analysis.InnerProductSpace.Projection.PrincipalAngle
public import TauCeti.Analysis.Matrix.Eigenvalues.Basic

/-!
# Backward error analysis of matrix algorithms: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). Rounding error statements are about real matrices
`Matrix (Fin m) (Fin n) ℝ` and the format-free standard model of the sibling roadmap
FloatingPointArithmetic: an arbitrary `rnd : ℝ → ℝ`, with `HasRelativeError u exact computed` at
every operation an algorithm performs, recorded in a predicate on the computed quantities
(`IsComputedDot`, `IsComputedResidual`, `IsRoundedLU`, …). Inner sums are evaluated on an
arbitrary `SumTree`. `roundingGamma u k` is used only under `k * u < 1`. Indices are zero-based.
Absolute values of vectors are the lattice `|x|`; of matrices, `A.map abs`. Norms of vectors in
`Fin n → ℝ` are sup norms; `‖WithLp.toLp 2 x‖` is the Euclidean norm. Matrix norms are Mathlib's
scoped instances, opened in the section that uses them. Every `⁻¹` on a matrix carries a unit
hypothesis or an hypothesis that implies one.

Local copies of definitions owned by sibling roadmaps (FloatingPointArithmetic,
MatrixFactorizationsAndSparseElimination, MatrixFunctionsAndMatrixEquations) are verbatim, in this
namespace, with docstrings naming owner and section.

Bold headlines of the README not stated here: the forward error bound of §1.1 in an absolute
norm, of which `norm_sub_le_of_componentwise` is the ∞-norm case, and the two-sided rotation step
(§6.1), which follows by specialization of stated targets. `limsup_norm_le_of_refinement_bound`
(§5.2) is an auxiliary step of a route, not a headline.
-/

@[expose] public section

noncomputable section

open Matrix Filter Topology
open scoped NNReal ENNReal

namespace TauCetiRoadmap.BackwardErrorAnalysisOfMatrixAlgorithms

/-! ## Local copies of sibling definitions -/

/-- Local copy of FloatingPointArithmetic §1.1: a finite-radix floating-point format with gradual
underflow: radix `β ≥ 2`, precision `p ≥ 2` and exponent range `emin < emax`. -/
structure FloatingPointFormat where
  /-- The radix `β`. -/
  radix : ℕ
  /-- The precision `p`, the number of radix digits of the significand. -/
  precision : ℕ
  /-- The least exponent. -/
  emin : ℤ
  /-- The greatest exponent. -/
  emax : ℤ
  two_le_radix : 2 ≤ radix
  two_le_precision : 2 ≤ precision
  emin_lt_emax : emin < emax

namespace FloatingPointFormat

variable (F : FloatingPointFormat)

/-- Local copy of FloatingPointArithmetic §1.1: the real number `M * β ^ (e - p + 1)` with
integral significand `M` and exponent `e`. -/
def value (M e : ℤ) : ℝ := (M : ℝ) * (F.radix : ℝ) ^ (e - (F.precision : ℤ) + 1)

/-- Local copy of FloatingPointArithmetic §1.1: `(M, e)` is a representation in the format:
`|M| ≤ β ^ p - 1` and `emin ≤ e ≤ emax`. -/
def Valid (M e : ℤ) : Prop :=
  |M| < (F.radix : ℤ) ^ F.precision ∧ F.emin ≤ e ∧ e ≤ F.emax

/-- Local copy of FloatingPointArithmetic §1.1: the set `𝔽` of floating-point numbers of the
format (finite, subnormals included). -/
def numbers : Set ℝ := {x | ∃ M e : ℤ, F.Valid M e ∧ F.value M e = x}

/-- Local copy of FloatingPointArithmetic §1.1: the smallest positive normal number
`β ^ emin`. -/
def minNormal : ℝ := (F.radix : ℝ) ^ F.emin

/-- Local copy of FloatingPointArithmetic §1.1: the largest number
`Ω = (β ^ p - 1) * β ^ (emax - p + 1)`. -/
def maxFinite : ℝ := F.value ((F.radix : ℤ) ^ F.precision - 1) F.emax

/-- Local copy of FloatingPointArithmetic §1.1: the normal range `{x | β ^ emin ≤ |x| ≤ Ω}`. -/
def normalRange : Set ℝ := {x | F.minNormal ≤ |x| ∧ |x| ≤ F.maxFinite}

end FloatingPointFormat

/-- Local copy of FloatingPointArithmetic §2.1: the four rounding directions. -/
inductive RoundingMode
  | nearest
  | down
  | up
  | towardZero
  deriving DecidableEq

namespace FloatingPointFormat

variable (F : FloatingPointFormat)

/-- Local copy of FloatingPointArithmetic §2.1: a round-to-nearest function: a nearest point of
`𝔽`, with an arbitrary tie rule. It never leaves `[-Ω, Ω]`; statements about it carry a
no-overflow hypothesis. -/
def IsRoundToNearest (rnd : ℝ → ℝ) : Prop :=
  ∀ x, rnd x ∈ F.numbers ∧ ∀ t ∈ F.numbers, |rnd x - x| ≤ |t - x|

/-- Local copy of FloatingPointArithmetic §2.1: the unit roundoff: `β ^ (1 - p) / 2` for rounding
to nearest, `β ^ (1 - p)` for a directed rounding. -/
def unitRoundoff (mode : RoundingMode) : ℝ :=
  (F.radix : ℝ) ^ (1 - (F.precision : ℤ)) / (if mode = .nearest then 2 else 1)

end FloatingPointFormat

/-- Local copy of FloatingPointArithmetic Layer 3: the standard relative-error model:
`y = x * (1 + δ)` with `|δ| ≤ u`. -/
def HasRelativeError (u x y : ℝ) : Prop :=
  ∃ δ : ℝ, |δ| ≤ u ∧ y = x * (1 + δ)

/-- Local copy of FloatingPointArithmetic Layer 5: `γ_n = n u / (1 - n u)`; used only under
`n * u < 1`. -/
def roundingGamma (u : ℝ) (n : ℕ) : ℝ := n * u / (1 - n * u)

/-- Local copy of FloatingPointArithmetic §6.1: a binary summation tree: the order in which a
summation scheme adds its terms. -/
inductive SumTree (ι : Type*)
  | leaf (i : ι)
  | branch (left right : SumTree ι)

namespace SumTree

variable {ι κ : Type*}

/-- Local copy of FloatingPointArithmetic §6.1: the leaves in evaluation order. -/
def leaves : SumTree ι → List ι
  | .leaf i => [i]
  | .branch a b => a.leaves ++ b.leaves

/-- Local copy of FloatingPointArithmetic §6.1: evaluation with one rounding at each
addition. -/
def eval (rnd : ℝ → ℝ) (x : ι → ℝ) : SumTree ι → ℝ
  | .leaf i => x i
  | .branch a b => rnd (a.eval rnd x + b.eval rnd x)

/-- Local copy of FloatingPointArithmetic §6.1: the standard model `∘(a + b) = (a + b)(1 + δ)`,
`|δ| ≤ u`, at every addition. -/
def HasStableEvaluation (rnd : ℝ → ℝ) (x : ι → ℝ) (u : ℝ) : SumTree ι → Prop
  | .leaf _ => True
  | .branch a b =>
    a.HasStableEvaluation rnd x u ∧ b.HasStableEvaluation rnd x u ∧
      HasRelativeError u (a.eval rnd x + b.eval rnd x) ((branch a b).eval rnd x)

/-- Local copy of FloatingPointArithmetic §6.1: no addition overflows: every exact sum formed has
absolute value at most `M`. -/
def SumsBoundedBy (rnd : ℝ → ℝ) (x : ι → ℝ) (M : ℝ) : SumTree ι → Prop
  | .leaf _ => True
  | .branch a b =>
    a.SumsBoundedBy rnd x M ∧ b.SumsBoundedBy rnd x M ∧ |a.eval rnd x + b.eval rnd x| ≤ M

end SumTree

section SiblingMatrices

variable {𝕜 : Type*} [RCLike 𝕜]

/-- Local copy of MatrixFactorizationsAndSparseElimination §4.1: the largest modulus of an
entry, `0` for an empty matrix. -/
def entryMax {m n : ℕ} (A : Matrix (Fin m) (Fin n) 𝕜) : ℝ≥0 :=
  Finset.univ.sup fun ij : Fin m × Fin n ↦ ‖A ij.1 ij.2‖₊

/-- Local copy of MatrixFactorizationsAndSparseElimination §5.1: the Householder reflector
`I - 2 v vᴴ / (vᴴ v)`; it is `I` for `v = 0`. -/
def householder {m : ℕ} (v : Fin m → 𝕜) : Matrix (Fin m) (Fin m) 𝕜 :=
  1 - (2 / (star v ⬝ᵥ v)) • vecMulVec v (star v)

/-- Local copy of MatrixFactorizationsAndSparseElimination §6.1: `x` minimizes the Euclidean
residual `‖b - A x‖`. For `𝕜 = ℝ` this is `GaussianLinearModels`' `IsLeastSquares` of the linear
map `Matrix.toEuclideanLin A`. -/
def IsLeastSquaresSolution {m n : ℕ} (A : Matrix (Fin m) (Fin n) 𝕜)
    (b : EuclideanSpace 𝕜 (Fin m)) (x : EuclideanSpace 𝕜 (Fin n)) : Prop :=
  ∀ y, ‖b - Matrix.toEuclideanLin A x‖ ≤ ‖b - Matrix.toEuclideanLin A y‖

end SiblingMatrices

/-- Local copy of MatrixFunctionsAndMatrixEquations §3.2: the relative condition number of a map
`F` at `x`: the limit superior as `ε → 0⁺` of the largest relative change
`‖F(x + h) - F(x)‖ / (ε ‖F(x)‖)` over `‖h‖ ≤ ε ‖x‖`, in `ℝ≥0∞`. -/
def relativeCondition {E G : Type*} [NormedAddCommGroup E] [NormedAddCommGroup G]
    (F : E → G) (x : E) : ℝ≥0∞ :=
  limsup (fun ε : ℝ => ⨆ (h : E) (_ : ‖h‖ ≤ ε * ‖x‖),
    ENNReal.ofReal (‖F (x + h) - F x‖ / (ε * ‖F x‖))) (𝓝[>] 0)

/-! ## Layer 1: perturbation theory beyond the normwise and componentwise backward errors -/

/-! ### 1.1 Skeel's condition numbers -/

section Skeel

open scoped Matrix.Norms.Operator

variable {n : ℕ}

/-- 1.1: Skeel's condition number `cond(A, x) = ‖ |A⁻¹| |A| |x| ‖∞ / ‖x‖∞` (`0` at `x = 0`). -/
def skeelCond (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) : ℝ :=
  ‖(A⁻¹.map abs * A.map abs) *ᵥ |x|‖ / ‖x‖

/-- 1.1: Skeel's condition number of the matrix, `cond(A) = ‖ |A⁻¹| |A| ‖∞`. -/
def skeelCondMat (A : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ‖A⁻¹.map abs * A.map abs‖

/-- 1.1: the largest relative change `‖Δx‖∞ / (ε ‖x‖∞)` of the solution of `A x = b` under
componentwise perturbations `|ΔA| ≤ ε E`, `|Δb| ≤ ε f`, in `ℝ≥0∞`. -/
def componentwiseSensitivity (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ)
    (E : Matrix (Fin n) (Fin n) ℝ) (f : Fin n → ℝ) (ε : ℝ) : ℝ≥0∞ :=
  ⨆ (ΔA : Matrix (Fin n) (Fin n) ℝ) (Δb : Fin n → ℝ) (Δx : Fin n → ℝ)
    (_ : (A + ΔA) *ᵥ (x + Δx) = A *ᵥ x + Δb) (_ : ∀ i j, |ΔA i j| ≤ ε * E i j)
    (_ : ∀ i, |Δb i| ≤ ε * f i), ENNReal.ofReal (‖Δx‖ / (ε * ‖x‖))

/-- 1.1: the componentwise condition number `cond_{E,f}(A, x)`, the limit superior of
`componentwiseSensitivity` as `ε → 0⁺`. -/
def componentwiseCond (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ)
    (E : Matrix (Fin n) (Fin n) ℝ) (f : Fin n → ℝ) : ℝ≥0∞ :=
  limsup (componentwiseSensitivity A x E f) (𝓝[>] 0)

/-- 1.1 **Componentwise forward error bound.** -/
theorem norm_sub_le_of_componentwise {A ΔA E : Matrix (Fin n) (Fin n) ℝ}
    {x y b Δb f : Fin n → ℝ} {ε : ℝ} (hA : IsUnit A) (hE : ∀ i j, 0 ≤ E i j)
    (hf : ∀ i, 0 ≤ f i) (hx : A *ᵥ x = b) (hy : (A + ΔA) *ᵥ y = b + Δb)
    (hΔA : ∀ i j, |ΔA i j| ≤ ε * E i j) (hΔb : ∀ i, |Δb i| ≤ ε * f i)
    (hε : ε * ‖A⁻¹.map abs * E‖ < 1) :
    ‖x - y‖ ≤ ε / (1 - ε * ‖A⁻¹.map abs * E‖) *
      ‖(A⁻¹.map abs * E) *ᵥ |x| + A⁻¹.map abs *ᵥ f‖ := by
  sorry

/-- 1.1 **The componentwise condition number.** -/
theorem componentwiseCond_eq {A E : Matrix (Fin n) (Fin n) ℝ} {x f : Fin n → ℝ}
    (hA : IsUnit A) (hE : ∀ i j, 0 ≤ E i j) (hf : ∀ i, 0 ≤ f i) :
    Tendsto (componentwiseSensitivity A x E f) (𝓝[>] 0)
        (𝓝 (ENNReal.ofReal (‖(A⁻¹.map abs * E) *ᵥ |x| + A⁻¹.map abs *ᵥ f‖ / ‖x‖))) ∧
      componentwiseCond A x E f =
        ENNReal.ofReal (‖(A⁻¹.map abs * E) *ᵥ |x| + A⁻¹.map abs *ᵥ f‖ / ‖x‖) := by
  sorry

/-- 1.1 **Skeel's condition number and the componentwise one.** -/
theorem skeelCond_le_componentwiseCond {A : Matrix (Fin n) (Fin n) ℝ} {x : Fin n → ℝ}
    (hA : IsUnit A) :
    ENNReal.ofReal (skeelCond A x) ≤ componentwiseCond A x (A.map abs) |A *ᵥ x| ∧
      componentwiseCond A x (A.map abs) |A *ᵥ x| ≤ 2 * ENNReal.ofReal (skeelCond A x) := by
  sorry

/-- 1.1 **Comparison with the normwise condition number.** -/
theorem skeelCond_le_skeelCondMat_le {A : Matrix (Fin n) (Fin n) ℝ} (hA : IsUnit A)
    (x : Fin n → ℝ) :
    skeelCond A x ≤ skeelCondMat A ∧ skeelCondMat A ≤ TauCeti.conditionNumber A := by
  sorry

/-- 1.1 **Invariance under row scaling.** -/
theorem skeelCond_diagonal_mul {A : Matrix (Fin n) (Fin n) ℝ} (hA : IsUnit A) (x : Fin n → ℝ)
    {d : Fin n → ℝ} (hd : ∀ i, d i ≠ 0) :
    skeelCond (diagonal d * A) x = skeelCond A x ∧
      skeelCondMat (diagonal d * A) = skeelCondMat A := by
  sorry

/-- 1.1 **Optimal row scaling.** -/
theorem isLeast_conditionNumber_diagonal_mul {A : Matrix (Fin n) (Fin n) ℝ} (hA : IsUnit A) :
    IsLeast {c | ∃ d : Fin n → ℝ, (∀ i, d i ≠ 0) ∧ c = TauCeti.conditionNumber (diagonal d * A)}
      (skeelCondMat A) := by
  sorry

end Skeel

/-! ### 1.2 The condition number of matrix inversion -/

section Inversion

open scoped Matrix.Norms.L2Operator

/-- 1.2 **The condition number of inversion**, over `ℝ` or `ℂ`, in the spectral norm. -/
theorem relativeCondition_inv {𝕜 : Type*} [RCLike 𝕜] {n : ℕ} {A : Matrix (Fin n) (Fin n) 𝕜}
    (hA : IsUnit A) :
    relativeCondition (fun X : Matrix (Fin n) (Fin n) 𝕜 ↦ X⁻¹) A =
      ENNReal.ofReal (TauCeti.conditionNumber A) := by
  sorry

end Inversion

/-! ### 1.3 Perturbation of least squares problems -/

section LeastSquares

open scoped Matrix.Norms.L2Operator

/-- 1.3: the spectral condition number `κ₂(A) = σ₀(A) / σ_{n-1}(A)` of an `m × n` matrix. -/
def condTwo {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : ℝ :=
  (Matrix.toEuclideanLin A).singularValues 0 / (Matrix.toEuclideanLin A).singularValues (n - 1)

/-- 1.3 **Wedin's least-squares perturbation theorem.** -/
theorem leastSquares_perturbation {m n : ℕ} {A ΔA : Matrix (Fin m) (Fin n) ℝ}
    {b Δb : EuclideanSpace ℝ (Fin m)} {x y : EuclideanSpace ℝ (Fin n)} {ε : ℝ}
    (hA : A.rank = n) (hΔA : ‖ΔA‖ ≤ ε * ‖A‖) (hΔb : ‖Δb‖ ≤ ε * ‖b‖)
    (hκ : condTwo A * ε < 1) (hx : IsLeastSquaresSolution A b x)
    (hy : IsLeastSquaresSolution (A + ΔA) (b + Δb) y) (hx₀ : x ≠ 0) :
    (A + ΔA).rank = n ∧
      ‖x - y‖ ≤ condTwo A * ε / (1 - condTwo A * ε) *
          (2 + (condTwo A + 1) * ‖b - Matrix.toEuclideanLin A x‖ / (‖A‖ * ‖x‖)) * ‖x‖ ∧
      ‖(b - Matrix.toEuclideanLin A x) - (b + Δb - Matrix.toEuclideanLin (A + ΔA) y)‖ ≤
        (1 + 2 * condTwo A) * ε * ‖b‖ := by
  sorry

end LeastSquares

/-! ### 1.4 Wedin's singular subspace theorem -/

section Wedin

open scoped Matrix.Norms.L2Operator

/-- 1.4 **Wedin's `sin Θ` theorem.** -/
theorem mul_max_norm_sinThetaMap_singularSubspace_le {𝕜 : Type*} [RCLike 𝕜] {m n : ℕ}
    (A B : Matrix (Fin m) (Fin n) 𝕜) {a δ : ℝ} (ha : 0 ≤ a) :
    δ * max
        ‖((Matrix.toEuclideanLin B).rightSingularSubspace (Set.Ici ((a + δ) ^ 2))).sinThetaMap
          ((Matrix.toEuclideanLin A).rightSingularSubspace (Set.Ioi (a ^ 2)))‖
        ‖((Matrix.toEuclideanLin B).leftSingularSubspace (Set.Ici ((a + δ) ^ 2))).sinThetaMap
          ((Matrix.toEuclideanLin A).leftSingularSubspace (Set.Ioi (a ^ 2)))‖ ≤
      ‖B - A‖ := by
  sorry

end Wedin

/-! ## Layer 2: inner products and triangular systems -/

/-! ### 2.1 Residuals evaluated in any order -/

/-- 2.1: the terms `c, -∘(a₀ b₀), …, -∘(a_{k-1} b_{k-1})` of a residual `c - ∑ aᵢ bᵢ` whose
products are rounded. -/
def residualTerms (rnd : ℝ → ℝ) (c : ℝ) {k : ℕ} (a b : Fin k → ℝ) : Fin (k + 1) → ℝ :=
  Fin.cons c fun i ↦ -rnd (a i * b i)

/-- 2.1: `y` is a computed value of `c - ∑ aᵢ bᵢ`: rounded products, then a summation tree on
all `k + 1` terms, under the standard model at each operation. -/
def IsComputedResidual (rnd : ℝ → ℝ) (u : ℝ) {k : ℕ} (c : ℝ) (a b : Fin k → ℝ) (y : ℝ) :
    Prop :=
  ∃ t : SumTree (Fin (k + 1)), t.leaves.Perm (List.finRange (k + 1)) ∧
    (∀ i, HasRelativeError u (a i * b i) (rnd (a i * b i))) ∧
    t.HasStableEvaluation rnd (residualTerms rnd c a b) u ∧
    y = t.eval rnd (residualTerms rnd c a b)

/-- 2.1: `y` is a computed value of `(c - ∑ aᵢ bᵢ) / d`: a computed residual, then a rounded
division. -/
def IsComputedResidualQuotient (rnd : ℝ → ℝ) (u : ℝ) {k : ℕ} (c : ℝ) (a b : Fin k → ℝ)
    (d y : ℝ) : Prop :=
  ∃ s, IsComputedResidual rnd u c a b s ∧ HasRelativeError u (s / d) y

/-- Check: `γ_0 = 0`. -/
theorem roundingGamma_zero (u : ℝ) : roundingGamma u 0 = 0 := by
  simp [roundingGamma]

/-- Check: the first residual term is `c`. -/
theorem residualTerms_zero (rnd : ℝ → ℝ) (c : ℝ) {k : ℕ} (a b : Fin k → ℝ) :
    residualTerms rnd c a b 0 = c :=
  rfl

/-- 2.1 **Backward error of a residual.** -/
theorem IsComputedResidual.exists_eq {rnd : ℝ → ℝ} {u c y : ℝ} {k : ℕ} {a b : Fin k → ℝ}
    (h : IsComputedResidual rnd u c a b y) (hu : 0 ≤ u) (hk : (k : ℝ) * u < 1) :
    ∃ (θ₀ : ℝ) (θ : Fin k → ℝ), |θ₀| ≤ roundingGamma u k ∧ (∀ i, |θ i| ≤ roundingGamma u k) ∧
      y * (1 + θ₀) = c - ∑ i, a i * b i * (1 + θ i) := by
  sorry

/-- 2.1 **Backward error of a residual quotient.** -/
theorem IsComputedResidualQuotient.exists_eq {rnd : ℝ → ℝ} {u c d y : ℝ} {k : ℕ}
    {a b : Fin k → ℝ} (h : IsComputedResidualQuotient rnd u c a b d y) (hd : d ≠ 0)
    (hu : 0 ≤ u) (hk : ((k + 1 : ℕ) : ℝ) * u < 1) :
    ∃ (θ₀ : ℝ) (θ : Fin k → ℝ), |θ₀| ≤ roundingGamma u (k + 1) ∧
      (∀ i, |θ i| ≤ roundingGamma u (k + 1)) ∧
      d * y * (1 + θ₀) = c - ∑ i, a i * b i * (1 + θ i) := by
  sorry

/-! ### 2.2 Inner products and matrix products -/

/-- 2.2: `s` is a computed inner product of `x` and `y`: rounded products summed on a tree, under
the standard model; the empty inner product is `0`. -/
def IsComputedDot (rnd : ℝ → ℝ) (u : ℝ) {n : ℕ} (x y : Fin n → ℝ) (s : ℝ) : Prop :=
  (n = 0 ∧ s = 0) ∨ ∃ t : SumTree (Fin n), t.leaves.Perm (List.finRange n) ∧
    (∀ i, HasRelativeError u (x i * y i) (rnd (x i * y i))) ∧
    t.HasStableEvaluation rnd (fun i ↦ rnd (x i * y i)) u ∧
    s = t.eval rnd (fun i ↦ rnd (x i * y i))

/-- 2.2: `y` is a computed product `A x`, one computed inner product per row. -/
def IsComputedMulVec (rnd : ℝ → ℝ) (u : ℝ) {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (x : Fin n → ℝ) (y : Fin m → ℝ) : Prop :=
  ∀ i, IsComputedDot rnd u (A i) x (y i)

/-- 2.2: `C` is a computed product `A B`, one computed inner product per entry. -/
def IsComputedMul (rnd : ℝ → ℝ) (u : ℝ) {m n p : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (B : Matrix (Fin n) (Fin p) ℝ) (C : Matrix (Fin m) (Fin p) ℝ) : Prop :=
  ∀ i j, IsComputedDot rnd u (A i) (Bᵀ j) (C i j)

/-- 2.2 **Backward error of an inner product.** -/
theorem IsComputedDot.exists_eq_sum_mul_perturbed {rnd : ℝ → ℝ} {u s : ℝ} {n : ℕ}
    {x y : Fin n → ℝ}
    (h : IsComputedDot rnd u x y s) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    (∃ Δx : Fin n → ℝ, (∀ i, |Δx i| ≤ roundingGamma u n * |x i|) ∧
        s = ∑ i, (x i + Δx i) * y i) ∧
      ∃ Δy : Fin n → ℝ, (∀ i, |Δy i| ≤ roundingGamma u n * |y i|) ∧
        s = ∑ i, x i * (y i + Δy i) := by
  sorry

/-- 2.2 **Forward error of an inner product.** -/
theorem IsComputedDot.abs_sub_le {rnd : ℝ → ℝ} {u s : ℝ} {n : ℕ} {x y : Fin n → ℝ}
    (h : IsComputedDot rnd u x y s) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    |s - ∑ i, x i * y i| ≤ roundingGamma u n * ∑ i, |x i| * |y i| := by
  sorry

/-- 2.2 **The bound `n u` with rounding to nearest.** -/
theorem abs_eval_sub_dotProduct_le_nearest (F : FloatingPointFormat) {n : ℕ}
    (t : SumTree (Fin n)) (hperm : t.leaves.Perm (List.finRange n)) {rnd : ℝ → ℝ}
    (h : F.IsRoundToNearest rnd) {x y : Fin n → ℝ} (hx : ∀ i, x i ∈ F.numbers)
    (hy : ∀ i, y i ∈ F.numbers) (hxy : ∀ i, x i * y i = 0 ∨ x i * y i ∈ F.normalRange)
    (hΩ : t.SumsBoundedBy rnd (fun i ↦ rnd (x i * y i)) F.maxFinite) :
    |t.eval rnd (fun i ↦ rnd (x i * y i)) - ∑ i, x i * y i| ≤
      n * F.unitRoundoff .nearest * ∑ i, |x i * y i| := by
  sorry

/-- 2.2 **Matrix–vector products.** -/
theorem IsComputedMulVec.exists_eq {rnd : ℝ → ℝ} {u : ℝ} {m n : ℕ}
    {A : Matrix (Fin m) (Fin n) ℝ} {x : Fin n → ℝ} {y : Fin m → ℝ}
    (h : IsComputedMulVec rnd u A x y) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    (∃ ΔA : Matrix (Fin m) (Fin n) ℝ, y = (A + ΔA) *ᵥ x ∧
        ∀ i j, |ΔA i j| ≤ roundingGamma u n * |A i j|) ∧
      ∀ i, |y i - (A *ᵥ x) i| ≤ roundingGamma u n * (A.map abs *ᵥ |x|) i := by
  sorry

/-- 2.2 **Matrix products, entrywise.** -/
theorem IsComputedMul.abs_sub_le {rnd : ℝ → ℝ} {u : ℝ} {m n p : ℕ}
    {A : Matrix (Fin m) (Fin n) ℝ} {B : Matrix (Fin n) (Fin p) ℝ} {C : Matrix (Fin m) (Fin p) ℝ}
    (h : IsComputedMul rnd u A B C) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    (∀ j, ∃ ΔA : Matrix (Fin m) (Fin n) ℝ, Cᵀ j = (A + ΔA) *ᵥ Bᵀ j ∧
        ∀ i k, |ΔA i k| ≤ roundingGamma u n * |A i k|) ∧
      ∀ i j, |(A * B) i j - C i j| ≤ roundingGamma u n * (A.map abs * B.map abs) i j := by
  sorry

section LinftyNorm

open scoped Matrix.Norms.Operator

/-- 2.2 **Matrix products in the `∞`- and `1`-norms.** -/
theorem IsComputedMul.norm_sub_le_linfty {rnd : ℝ → ℝ} {u : ℝ} {m n p : ℕ}
    {A : Matrix (Fin m) (Fin n) ℝ} {B : Matrix (Fin n) (Fin p) ℝ} {C : Matrix (Fin m) (Fin p) ℝ}
    (h : IsComputedMul rnd u A B C) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    ‖A * B - C‖ ≤ roundingGamma u n * ‖A‖ * ‖B‖ ∧
      ‖(A * B - C)ᵀ‖ ≤ roundingGamma u n * ‖Aᵀ‖ * ‖Bᵀ‖ := by
  sorry

end LinftyNorm

section FrobeniusNorm

open scoped Matrix.Norms.Frobenius

/-- 2.2 **Matrix products in the Frobenius norm.** -/
theorem IsComputedMul.norm_sub_le_frobenius {rnd : ℝ → ℝ} {u : ℝ} {m n p : ℕ}
    {A : Matrix (Fin m) (Fin n) ℝ} {B : Matrix (Fin n) (Fin p) ℝ} {C : Matrix (Fin m) (Fin p) ℝ}
    (h : IsComputedMul rnd u A B C) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    ‖A * B - C‖ ≤ roundingGamma u n * ‖A‖ * ‖B‖ := by
  sorry

end FrobeniusNorm

/-! ### 2.3 Triangular systems -/

/-- 2.3: `x` is computed from `T x = b` by forward substitution: row `i` is a computed residual
quotient `(bᵢ - ∑_{j<i} tᵢⱼ xⱼ) / tᵢᵢ`, its inner sum in any order. -/
def IsRoundedForwardSubstitution (rnd : ℝ → ℝ) (u : ℝ) {n : ℕ} (T : Matrix (Fin n) (Fin n) ℝ)
    (b x : Fin n → ℝ) : Prop :=
  ∀ i : Fin n, IsComputedResidualQuotient rnd u (b i)
    (fun j : Fin i ↦ T i (Fin.castLE i.isLt.le j)) (fun j ↦ x (Fin.castLE i.isLt.le j))
    (T i i) (x i)

/-- 2.3: forward substitution for a unit lower triangular `T`, without divisions: row `i` is a
computed residual `bᵢ - ∑_{j<i} tᵢⱼ xⱼ`. -/
def IsRoundedUnitForwardSubstitution (rnd : ℝ → ℝ) (u : ℝ) {n : ℕ}
    (T : Matrix (Fin n) (Fin n) ℝ) (b x : Fin n → ℝ) : Prop :=
  ∀ i : Fin n, IsComputedResidual rnd u (b i)
    (fun j : Fin i ↦ T i (Fin.castLE i.isLt.le j)) (fun j ↦ x (Fin.castLE i.isLt.le j)) (x i)

/-- 2.3: back substitution for an upper triangular `U`: forward substitution on the matrix and
vectors with reversed indices. -/
def IsRoundedBackSubstitution (rnd : ℝ → ℝ) (u : ℝ) {n : ℕ} (U : Matrix (Fin n) (Fin n) ℝ)
    (b x : Fin n → ℝ) : Prop :=
  IsRoundedForwardSubstitution rnd u (U.submatrix Fin.rev Fin.rev) (b ∘ Fin.rev) (x ∘ Fin.rev)

/-- 2.3 **Forward substitution.** -/
theorem IsRoundedForwardSubstitution.exists_backwardError {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {T : Matrix (Fin n) (Fin n) ℝ} {b x : Fin n → ℝ}
    (h : IsRoundedForwardSubstitution rnd u T b x) (hT : T.IsLowerTriangular)
    (hdiag : ∀ i, T i i ≠ 0) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    ∃ E : Matrix (Fin n) (Fin n) ℝ, (T + E) *ᵥ x = b ∧
      (∀ i j, |E i j| ≤ roundingGamma u ((i : ℕ) + 1) * |T i j|) ∧
      ∀ i j, |E i j| ≤ roundingGamma u n * |T i j| := by
  sorry

/-- 2.3 **Unit lower triangular systems.** -/
theorem IsRoundedUnitForwardSubstitution.exists_backwardError {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {T : Matrix (Fin n) (Fin n) ℝ} {b x : Fin n → ℝ}
    (h : IsRoundedUnitForwardSubstitution rnd u T b x) (hT : T.IsLowerTriangular)
    (hdiag : ∀ i, T i i = 1) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    ∃ E : Matrix (Fin n) (Fin n) ℝ, (T + E) *ᵥ x = b ∧
      ∀ i j, |E i j| ≤ roundingGamma u i * |T i j| := by
  sorry

/-- 2.3 **Back substitution.** -/
theorem IsRoundedBackSubstitution.exists_backwardError {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {U : Matrix (Fin n) (Fin n) ℝ} {b x : Fin n → ℝ}
    (h : IsRoundedBackSubstitution rnd u U b x) (hU : U.IsUpperTriangular)
    (hdiag : ∀ i, U i i ≠ 0) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    ∃ E : Matrix (Fin n) (Fin n) ℝ, (U + E) *ᵥ x = b ∧
      (∀ i j, |E i j| ≤ roundingGamma u (n - i) * |U i j|) ∧
      ∀ i j, |E i j| ≤ roundingGamma u n * |U i j| := by
  sorry

section TriangularForward

open scoped Matrix.Norms.Operator

/-- 2.3 **Forward error of substitution.** -/
theorem IsRoundedForwardSubstitution.norm_sub_le {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {T : Matrix (Fin n) (Fin n) ℝ} {b x x' : Fin n → ℝ}
    (h : IsRoundedForwardSubstitution rnd u T b x') (hT : T.IsLowerTriangular)
    (hdiag : ∀ i, T i i ≠ 0) (hx : T *ᵥ x = b) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1)
    (hcond : skeelCondMat T * roundingGamma u n < 1) :
    ‖x - x'‖ ≤
      skeelCond T x * roundingGamma u n / (1 - skeelCondMat T * roundingGamma u n) * ‖x‖ := by
  sorry

end TriangularForward

/-! ## Layer 3: LU and Cholesky factorizations -/

/-! ### 3.1 LU factorization -/

/-- 3.1: `L`, `U` are computed LU factors of the `m × n` matrix `A`, `n ≤ m`, by Doolittle's
formulas with the inner sums in any order: `L` is unit lower trapezoidal, `U` upper triangular,
`uᵢⱼ` (`i ≤ j`) a computed residual `aᵢⱼ - ∑_{p<i} lᵢₚ uₚⱼ`, and `lᵢⱼ` (`j < i`) a computed
residual quotient `(aᵢⱼ - ∑_{p<j} lᵢₚ uₚⱼ) / uⱼⱼ`. -/
def IsRoundedLU (rnd : ℝ → ℝ) (u : ℝ) {m n : ℕ} (hnm : n ≤ m) (A L : Matrix (Fin m) (Fin n) ℝ)
    (U : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  (∀ (i : Fin m) (j : Fin n), (i : ℕ) < j → L i j = 0) ∧
    (∀ (i : Fin m) (j : Fin n), (i : ℕ) = j → L i j = 1) ∧ U.IsUpperTriangular ∧
    (∀ i j : Fin n, i ≤ j → IsComputedResidual rnd u (A (Fin.castLE hnm i) j)
      (fun p : Fin i ↦ L (Fin.castLE hnm i) (Fin.castLE i.isLt.le p))
      (fun p ↦ U (Fin.castLE i.isLt.le p) j) (U i j)) ∧
    ∀ (i : Fin m) (j : Fin n), (j : ℕ) < i → IsComputedResidualQuotient rnd u (A i j)
      (fun p : Fin j ↦ L i (Fin.castLE j.isLt.le p)) (fun p ↦ U (Fin.castLE j.isLt.le p) j)
      (U j j) (L i j)

/-- 3.1 **Backward error of LU factorization.** -/
theorem IsRoundedLU.abs_residual_le {rnd : ℝ → ℝ} {u : ℝ} {m n : ℕ} {hnm : n ≤ m}
    {A L : Matrix (Fin m) (Fin n) ℝ} {U : Matrix (Fin n) (Fin n) ℝ}
    (h : IsRoundedLU rnd u hnm A L U) (hpiv : ∀ (i : Fin m) (j : Fin n), (j : ℕ) < i → U j j ≠ 0)
    (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1) :
    ∀ i j, |(L * U) i j - A i j| ≤ roundingGamma u n * (L.map abs * U.map abs) i j := by
  sorry

/-- 3.1 **Composition of backward errors.** -/
theorem exists_backwardError_of_factors {n : ℕ} {A L U ΔL ΔU : Matrix (Fin n) (Fin n) ℝ}
    {b y x : Fin n → ℝ} {α β γ : ℝ}
    (hLU : ∀ i j, |(L * U) i j - A i j| ≤ α * (L.map abs * U.map abs) i j)
    (hL : (L + ΔL) *ᵥ y = b) (hΔL : ∀ i j, |ΔL i j| ≤ β * |L i j|)
    (hU : (U + ΔU) *ᵥ x = y) (hΔU : ∀ i j, |ΔU i j| ≤ γ * |U i j|) :
    ∃ ΔA : Matrix (Fin n) (Fin n) ℝ, (A + ΔA) *ᵥ x = b ∧
      ∀ i j, |ΔA i j| ≤ (α + β + γ + β * γ) * (L.map abs * U.map abs) i j := by
  sorry

/-- 3.1 **Solution of a linear system by LU factorization.** -/
theorem IsRoundedLU.exists_solve_backwardError {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {A L U : Matrix (Fin n) (Fin n) ℝ} {b y x : Fin n → ℝ}
    (h : IsRoundedLU rnd u le_rfl A L U) (hy : IsRoundedUnitForwardSubstitution rnd u L b y)
    (hx : IsRoundedBackSubstitution rnd u U y x) (hdiag : ∀ j, U j j ≠ 0) (hu : 0 ≤ u)
    (hn : (n : ℝ) * u < 1) :
    ∃ ΔA : Matrix (Fin n) (Fin n) ℝ, (A + ΔA) *ᵥ x = b ∧
      ∀ i j, |ΔA i j| ≤
        (3 * roundingGamma u n + roundingGamma u n ^ 2) * (L.map abs * U.map abs) i j := by
  sorry

/-- 3.1 **Nonnegative factors.** -/
theorem IsRoundedLU.abs_mul_abs_le {rnd : ℝ → ℝ} {u : ℝ} {m n : ℕ} {hnm : n ≤ m}
    {A L : Matrix (Fin m) (Fin n) ℝ} {U : Matrix (Fin n) (Fin n) ℝ}
    (h : IsRoundedLU rnd u hnm A L U) (hpiv : ∀ (i : Fin m) (j : Fin n), (j : ℕ) < i → U j j ≠ 0)
    (hL : ∀ i j, 0 ≤ L i j) (hU : ∀ i j, 0 ≤ U i j) (hu : 0 ≤ u) (hn : (n : ℝ) * u < 1 / 2) :
    ∀ i j, (L.map abs * U.map abs) i j ≤ |A i j| / (1 - roundingGamma u n) := by
  sorry

section Growth

open scoped Matrix.Norms.Operator

/-- 3.1 **Normwise stability and the growth factor.** -/
theorem IsRoundedLU.exists_solve_norm_le {rnd : ℝ → ℝ} {u ρ : ℝ} {n : ℕ}
    {A L U : Matrix (Fin n) (Fin n) ℝ} {b y x : Fin n → ℝ}
    (h : IsRoundedLU rnd u le_rfl A L U) (hy : IsRoundedUnitForwardSubstitution rnd u L b y)
    (hx : IsRoundedBackSubstitution rnd u U y x) (hdiag : ∀ j, U j j ≠ 0) (hu : 0 ≤ u)
    (hn : (n : ℝ) * u < 1) (hL : ∀ i j, |L i j| ≤ 1) (hU : ∀ i j, |U i j| ≤ ρ * entryMax A) :
    ∃ ΔA : Matrix (Fin n) (Fin n) ℝ, (A + ΔA) *ᵥ x = b ∧
      ‖ΔA‖ ≤ n ^ 2 * (3 * roundingGamma u n + roundingGamma u n ^ 2) * ρ * ‖A‖ := by
  sorry

end Growth

/-! ### 3.2 Cholesky factorization -/

/-- 3.2: the columns `j < k` of `R`, and the entries above the diagonal of column `k`, are
computed by the Cholesky formulas with inner sums in any order: `rᵢⱼ` (`i < j`) is a computed
residual quotient `(aᵢⱼ - ∑_{p<i} rₚᵢ rₚⱼ) / rᵢᵢ`, and `rⱼⱼ` is a rounded square root of a
positive computed residual `aⱼⱼ - ∑_{p<j} rₚⱼ²`. -/
def IsRoundedCholeskyUpTo (rnd : ℝ → ℝ) (u : ℝ) {n : ℕ} (A R : Matrix (Fin n) (Fin n) ℝ)
    (k : ℕ) : Prop :=
  (∀ i j : Fin n, i < j → (j : ℕ) ≤ k → IsComputedResidualQuotient rnd u (A i j)
      (fun p : Fin i ↦ R (Fin.castLE i.isLt.le p) i) (fun p ↦ R (Fin.castLE i.isLt.le p) j)
      (R i i) (R i j)) ∧
    ∀ j : Fin n, (j : ℕ) < k → ∃ s, IsComputedResidual rnd u (A j j)
      (fun p : Fin j ↦ R (Fin.castLE j.isLt.le p) j) (fun p ↦ R (Fin.castLE j.isLt.le p) j) s ∧
      0 < s ∧ HasRelativeError u (Real.sqrt s) (R j j)

/-- 3.2: `R` is a computed Cholesky factor of `A`: upper triangular, all columns computed, every
square root of a positive argument. -/
def IsRoundedCholesky (rnd : ℝ → ℝ) (u : ℝ) {n : ℕ} (A R : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  R.IsUpperTriangular ∧ IsRoundedCholeskyUpTo rnd u A R n

/-- 3.2: the scaled matrix `H = D⁻¹ A D⁻¹`, `D = diag(A)^{1/2}`, of a matrix with positive
diagonal. -/
def unitDiagonalScaling {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j ↦ A i j / Real.sqrt (A i i * A j j)

/-- 3.2 **Backward error of Cholesky factorization.** -/
theorem IsRoundedCholesky.abs_residual_le {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {A R : Matrix (Fin n) (Fin n) ℝ} (h : IsRoundedCholesky rnd u A R) (hA : A.IsSymm)
    (hu : 0 ≤ u) (hn : ((n + 1 : ℕ) : ℝ) * u < 1) :
    ∀ i j, |(Rᵀ * R) i j - A i j| ≤ roundingGamma u (n + 1) * (Rᵀ.map abs * R.map abs) i j := by
  sorry

/-- 3.2 **Solution by Cholesky factorization.** -/
theorem IsRoundedCholesky.exists_solve_backwardError {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {A R : Matrix (Fin n) (Fin n) ℝ} {b y x : Fin n → ℝ} (h : IsRoundedCholesky rnd u A R)
    (hA : A.IsSymm) (hy : IsRoundedForwardSubstitution rnd u Rᵀ b y)
    (hx : IsRoundedBackSubstitution rnd u R y x) (hu : 0 ≤ u)
    (hn : ((n + 1 : ℕ) : ℝ) * u < 1) :
    ∃ ΔA : Matrix (Fin n) (Fin n) ℝ, (A + ΔA) *ᵥ x = b ∧
      ∀ i j, |ΔA i j| ≤ (3 * roundingGamma u (n + 1) + roundingGamma u (n + 1) ^ 2) *
        (Rᵀ.map abs * R.map abs) i j := by
  sorry

section CholeskyNorm

open scoped Matrix.Norms.L2Operator

/-- 3.2 **Normwise backward error of the Cholesky solution.** -/
theorem IsRoundedCholesky.exists_solve_norm_le {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {A R : Matrix (Fin n) (Fin n) ℝ} {b y x : Fin n → ℝ} (h : IsRoundedCholesky rnd u A R)
    (hA : A.IsSymm) (hy : IsRoundedForwardSubstitution rnd u Rᵀ b y)
    (hx : IsRoundedBackSubstitution rnd u R y x) (hu : 0 ≤ u)
    (hn : ((n + 1 : ℕ) : ℝ) * u < 1) (hnγ : n * roundingGamma u (n + 1) < 1) :
    ∃ ΔA : Matrix (Fin n) (Fin n) ℝ, (A + ΔA) *ᵥ x = b ∧
      ‖ΔA‖ ≤ (3 * roundingGamma u (n + 1) + roundingGamma u (n + 1) ^ 2) * n /
        (1 - n * roundingGamma u (n + 1)) * ‖A‖ := by
  sorry

end CholeskyNorm

/-- 3.2 **Demmel's success criterion.** -/
theorem IsRoundedCholeskyUpTo.pos_of_scaling {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {A R : Matrix (Fin n) (Fin n) ℝ} (hA : A.IsSymm) (hdiag : ∀ i, 0 < A i i) (hu : 0 ≤ u)
    (hn : ((n + 1 : ℕ) : ℝ) * u < 1 / 2)
    (hH : ∀ v : Fin n → ℝ, v ≠ 0 →
      n * roundingGamma u (n + 1) / (1 - roundingGamma u (n + 1)) * (v ⬝ᵥ v) <
        v ⬝ᵥ (unitDiagonalScaling A *ᵥ v))
    {k : Fin n} (hR : IsRoundedCholeskyUpTo rnd u A R k) {s : ℝ}
    (hs : IsComputedResidual rnd u (A k k) (fun p : Fin k ↦ R (Fin.castLE k.isLt.le p) k)
      (fun p ↦ R (Fin.castLE k.isLt.le p) k) s) :
    A.PosDef ∧ 0 < s := by
  sorry

/-- 3.2 **Demmel's failure criterion.** -/
theorem not_isRoundedCholesky_of_scaling {rnd : ℝ → ℝ} {u : ℝ} {n : ℕ}
    {A : Matrix (Fin n) (Fin n) ℝ} (hA : A.IsSymm) (hdiag : ∀ i, 0 < A i i) (hu : 0 ≤ u)
    (hn : ((n + 1 : ℕ) : ℝ) * u < 1 / 2)
    (hH : ∃ v : Fin n → ℝ, v ≠ 0 ∧ v ⬝ᵥ (unitDiagonalScaling A *ᵥ v) ≤
      -(n * roundingGamma u (n + 1) / (1 - roundingGamma u (n + 1))) * (v ⬝ᵥ v)) :
    ¬ ∃ R, IsRoundedCholesky rnd u A R := by
  sorry

/-! ## Layer 4: orthogonal transformations and Householder QR -/

/-! ### 4.1 Rank-one updates, reflectors and rotations -/

/-- Check: a real reflector with `vᵀ v = 2` is `I - v vᵀ`. -/
theorem householder_eq_one_sub {m : ℕ} {v : Fin m → ℝ} (hv : ∑ i, v i ^ 2 = 2) :
    householder v = 1 - vecMulVec v v := by
  have h : v ⬝ᵥ v = 2 := by simpa [dotProduct, sq] using hv
  simp [householder, h]

/-- 4.1: `y` is a computed value of `(I - a bᵀ) x = x - a (bᵀ x)`: a computed inner product
`s ≈ bᵀ x`, then `yᵢ = ∘(xᵢ - ∘(aᵢ s))`. -/
def IsComputedRankOneUpdate (rnd : ℝ → ℝ) (u : ℝ) {m : ℕ} (a b x y : Fin m → ℝ) : Prop :=
  ∃ s, IsComputedDot rnd u b x s ∧
    ∀ i, HasRelativeError u (a i * s) (rnd (a i * s)) ∧
      HasRelativeError u (x i - rnd (a i * s)) (y i)

/-- 4.1: the plane rotation in the coordinates `p ≠ q`, with `(p, p)`, `(q, q)` entries `c`,
`(p, q)` entry `s` and `(q, p)` entry `-s`. -/
def givens {m : ℕ} (p q : Fin m) (c s : ℝ) : Matrix (Fin m) (Fin m) ℝ :=
  Matrix.of fun i j ↦
    if i = p ∧ j = p ∨ i = q ∧ j = q then c
    else if i = p ∧ j = q then s
    else if i = q ∧ j = p then -s
    else if i = j then 1 else 0

/-- 4.1: `y` is a computed value of the rotation of `x` in the plane `(p, q)` with the computed
`ĉ`, `ŝ`: two rounded products and a rounded sum in each rotated coordinate. -/
def IsComputedRotation (u : ℝ) {m : ℕ} (p q : Fin m) (c s : ℝ) (x y : Fin m → ℝ) : Prop :=
  (∃ α β, HasRelativeError u (c * x p) α ∧ HasRelativeError u (s * x q) β ∧
      HasRelativeError u (α + β) (y p)) ∧
    (∃ α β, HasRelativeError u (-(s * x p)) α ∧ HasRelativeError u (c * x q) β ∧
      HasRelativeError u (α + β) (y q)) ∧
    ∀ i, i ≠ p → i ≠ q → y i = x i

/-- 4.1 **Rank-one updates.** -/
theorem IsComputedRankOneUpdate.abs_sub_le {rnd : ℝ → ℝ} {u : ℝ} {m : ℕ} {a b x y : Fin m → ℝ}
    (h : IsComputedRankOneUpdate rnd u a b x y) (hu : 0 ≤ u)
    (hm : ((m + 3 : ℕ) : ℝ) * u < 1) :
    (∀ i, |y i - (x i - a i * (b ⬝ᵥ x))| ≤
      roundingGamma u (m + 3) * (|x i| + |a i| * (|b| ⬝ᵥ |x|))) ∧
    ‖WithLp.toLp 2 (y - (x - (b ⬝ᵥ x) • a))‖ ≤
      roundingGamma u (m + 3) * (1 + ‖WithLp.toLp 2 a‖ * ‖WithLp.toLp 2 b‖) *
        ‖WithLp.toLp 2 x‖ := by
  sorry

/-- 4.1 **A reflector applied with a computed vector.** -/
theorem IsComputedRankOneUpdate.norm_sub_householder_le {rnd : ℝ → ℝ} {u η : ℝ} {m : ℕ}
    {v v' x y : Fin m → ℝ} (h : IsComputedRankOneUpdate rnd u v' v' x y)
    (hv : ∑ i, v i ^ 2 = 2) (hv' : ∀ i, |v' i - v i| ≤ η * |v i|) (hu : 0 ≤ u) (hη : 0 ≤ η)
    (hm : ((m + 3 : ℕ) : ℝ) * u < 1) :
    ‖WithLp.toLp 2 (y - householder v *ᵥ x)‖ ≤
      (2 * η * (2 + η) + (1 + 2 * (1 + η) ^ 2) * roundingGamma u (m + 3)) *
        ‖WithLp.toLp 2 x‖ := by
  sorry

/-- 4.1 **A rotation applied with computed `c` and `s`.** -/
theorem IsComputedRotation.norm_sub_givens_le {u η c s c' s' : ℝ} {m : ℕ} {p q : Fin m}
    {x y : Fin m → ℝ} (h : IsComputedRotation u p q c' s' x y) (hpq : p ≠ q)
    (hcs : c ^ 2 + s ^ 2 = 1) (hc : |c' - c| ≤ η * |c|) (hs : |s' - s| ≤ η * |s|) (hu : 0 ≤ u)
    (hη : 0 ≤ η) (h2 : 2 * u < 1) :
    ‖WithLp.toLp 2 (y - givens p q c s *ᵥ x)‖ ≤
      Real.sqrt 2 * ((1 + η) * (1 + roundingGamma u 2) - 1) * ‖WithLp.toLp 2 x‖ := by
  sorry

/-! ### 4.2 Accumulation and Householder QR -/

section Accumulation

open scoped Matrix.Norms.Frobenius

/-- 4.2 **Accumulation of one-sided orthogonal steps.** -/
theorem exists_eq_prod_mul_of_column_steps {m n r : ℕ} {η : ℝ} (hη : 0 ≤ η)
    (P : Fin r → Matrix (Fin m) (Fin m) ℝ) (hP : ∀ k, (P k)ᵀ * P k = 1)
    (B : Fin (r + 1) → Matrix (Fin m) (Fin n) ℝ) (E : Fin r → Matrix (Fin m) (Fin n) ℝ)
    (hB : ∀ k : Fin r, B k.succ = P k * B k.castSucc + E k)
    (hE : ∀ k j, ‖WithLp.toLp 2 ((E k)ᵀ j)‖ ≤ η * ‖WithLp.toLp 2 ((B k.castSucc)ᵀ j)‖) :
    ∃ ΔA : Matrix (Fin m) (Fin n) ℝ,
      B (Fin.last r) = (List.ofFn fun k : Fin r ↦ P k.rev).prod * (B 0 + ΔA) ∧
      (∀ j, ‖WithLp.toLp 2 (ΔAᵀ j)‖ ≤ ((1 + η) ^ r - 1) * ‖WithLp.toLp 2 ((B 0)ᵀ j)‖) ∧
      ‖ΔA‖ ≤ ((1 + η) ^ r - 1) * ‖B 0‖ := by
  sorry

end Accumulation

/-- 4.2: stage `k` of Householder QR: the exact reflector `v` (zero above `k`, `vᵀ v = 2`) of the
current matrix `B` annihilates column `k` below the diagonal; a computed `v'` with
`|v' - v| ≤ η |v|` is applied to the columns `j ≥ k` as computed rank-one updates; columns
`j < k` are kept; and computed entries are replaced by `0` only where the exact product is `0`,
which happens below the diagonal of column `k`. -/
def IsHouseholderQRStage (rnd : ℝ → ℝ) (u η : ℝ) {m n : ℕ} (k : Fin n) (v : Fin m → ℝ)
    (B B' : Matrix (Fin m) (Fin n) ℝ) : Prop :=
  (∀ i : Fin m, (i : ℕ) < k → v i = 0) ∧ ∑ i, v i ^ 2 = 2 ∧
    (∀ i : Fin m, (k : ℕ) < i → (householder v *ᵥ Bᵀ k) i = 0 ∧ B' i k = 0) ∧
    ∃ v' : Fin m → ℝ, (∀ i, |v' i - v i| ≤ η * |v i|) ∧
      ∀ j : Fin n, ((j : ℕ) < k ∧ B'ᵀ j = Bᵀ j) ∨ (k ≤ j ∧ ∃ y,
        IsComputedRankOneUpdate rnd u v' v' (Bᵀ j) y ∧
        ∀ i, B' i j = y i ∨ (B' i j = 0 ∧ (householder v *ᵥ Bᵀ j) i = 0))

/-- 4.2: a run of Householder QR on `A`: matrices `B 0 = A, …, B n` and exact reflector vectors
`v k`, stage `k` taking `B k` to `B (k + 1)`. -/
def IsHouseholderQRRun (rnd : ℝ → ℝ) (u η : ℝ) {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (v : Fin n → Fin m → ℝ) (B : Fin (n + 1) → Matrix (Fin m) (Fin n) ℝ) : Prop :=
  B 0 = A ∧ ∀ k : Fin n, IsHouseholderQRStage rnd u η k (v k) (B k.castSucc) (B k.succ)

section HouseholderQR

open scoped Matrix.Norms.Frobenius

/-- 4.2 **Backward stability of Householder QR.** -/
theorem IsHouseholderQRRun.exists_eq {rnd : ℝ → ℝ} {u η : ℝ} {m n : ℕ}
    {A : Matrix (Fin m) (Fin n) ℝ} {v : Fin n → Fin m → ℝ}
    {B : Fin (n + 1) → Matrix (Fin m) (Fin n) ℝ} (h : IsHouseholderQRRun rnd u η A v B)
    (hu : 0 ≤ u) (hη : 0 ≤ η) (hm : ((m + 3 : ℕ) : ℝ) * u < 1) :
    let K := 2 * η * (2 + η) + (1 + 2 * (1 + η) ^ 2) * roundingGamma u (m + 3)
    let Q := (List.ofFn fun k ↦ householder (v k)).prod
    (∀ (i : Fin m) (j : Fin n), (j : ℕ) < i → B (Fin.last n) i j = 0) ∧ Qᵀ * Q = 1 ∧
      ∃ ΔA : Matrix (Fin m) (Fin n) ℝ, A + ΔA = Q * B (Fin.last n) ∧
        (∀ j, ‖WithLp.toLp 2 (ΔAᵀ j)‖ ≤ ((1 + K) ^ n - 1) * ‖WithLp.toLp 2 (Aᵀ j)‖) ∧
        ‖ΔA‖ ≤ ((1 + K) ^ n - 1) * ‖A‖ ∧
        ∀ i j, |ΔA i j| ≤ ((1 + K) ^ n - 1) * ∑ l, |A l j| := by
  sorry

end HouseholderQR

/-! ## Layer 5: iterative refinement -/

/-- 5.1: the matrix `F` with `(A + ΔA)⁻¹ = (I + F) A⁻¹`. -/
def refinementF {n : ℕ} (A ΔA : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  (A + ΔA)⁻¹ * A - 1

/-- 5.1: the contraction matrix
`G = (1 + u)|F| + 2u I + (1 + u)(u + (1 + u) γ̄_{n+1}) (I + |F|) |A⁻¹| |A|`. -/
def refinementG {n : ℕ} (A ΔA : Matrix (Fin n) (Fin n) ℝ) (u ū : ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  (1 + u) • (refinementF A ΔA).map abs + (2 * u) • (1 : Matrix (Fin n) (Fin n) ℝ) +
    ((1 + u) * (u + (1 + u) * roundingGamma ū (n + 1))) •
      ((1 + (refinementF A ΔA).map abs) * (A⁻¹.map abs * A.map abs))

/-- 5.1: the residual vector
`g = 2 (1 + u)² γ̄_{n+1} (I + |F|) |A⁻¹| |A| |x| + u |x|`. -/
def refinementg {n : ℕ} (A ΔA : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) (u ū : ℝ) :
    Fin n → ℝ :=
  (2 * (1 + u) ^ 2 * roundingGamma ū (n + 1)) •
      (((1 + (refinementF A ΔA).map abs) * (A⁻¹.map abs * A.map abs)) *ᵥ |x|) + u • |x|

/-- 5.1: one step `x ↦ x'` of iterative refinement for `A x = b`: a residual `s` formed in
precision `ū`, rounded to `r` in precision `u`, a correction `d` with `(A + ΔA) d = r` from any
solver, and the rounded update `x' ≈ x + d`. -/
def IsRefinementStep {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (b : Fin n → ℝ) (u ū : ℝ)
    (ΔA : Matrix (Fin n) (Fin n) ℝ) (x x' : Fin n → ℝ) : Prop :=
  ∃ s r d : Fin n → ℝ,
    (∀ i, |s i - (b - A *ᵥ x) i| ≤ roundingGamma ū (n + 1) * (|b i| + (A.map abs *ᵥ |x|) i)) ∧
    (∀ i, |r i - s i| ≤ u * |s i|) ∧ (A + ΔA) *ᵥ d = r ∧
    ∀ i, |x' i - (x i + d i)| ≤ u * |x i + d i|

section Refinement

open scoped Matrix.Norms.Operator

/-- 5.1 **One step of iterative refinement.** -/
theorem IsRefinementStep.abs_sub_le {n : ℕ} {A ΔA : Matrix (Fin n) (Fin n) ℝ}
    {b x x' xs : Fin n → ℝ} {u ū : ℝ} (h : IsRefinementStep A b u ū ΔA x x') (hA : IsUnit A)
    (hxs : A *ᵥ xs = b) (hu : 0 ≤ u) (hū : 0 ≤ ū) (hn : ((n + 1 : ℕ) : ℝ) * ū < 1)
    (hθ : ‖A⁻¹ * ΔA‖ < 1) :
    IsUnit (A + ΔA) ∧ ‖refinementF A ΔA‖ ≤ ‖A⁻¹ * ΔA‖ / (1 - ‖A⁻¹ * ΔA‖) ∧
      ∀ i, |x' i - xs i| ≤ (refinementG A ΔA u ū *ᵥ |x - xs|) i + refinementg A ΔA xs u ū i := by
  sorry

/-- 5.2, auxiliary step of the route of `limsup_norm_sub_le_of_isRefinementStep` (not a
headline): the limit of a contracting error recursion. -/
theorem limsup_norm_le_of_refinement_bound {E : Type*} [NormedAddCommGroup E] (x : ℕ → E)
    (x₀ : E) {q c : ℝ} (hq : 0 ≤ q) (hq' : q < 1)
    (h : ∀ i, ‖x (i + 1) - x₀‖ ≤ q * ‖x i - x₀‖ + c) :
    limsup (fun i ↦ ‖x i - x₀‖) atTop ≤ c / (1 - q) := by
  sorry

/-- 5.2 **Limiting accuracy of iterative refinement.** -/
theorem limsup_norm_sub_le_of_isRefinementStep {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    {b xs : Fin n → ℝ} {u ū q c : ℝ} (x : ℕ → Fin n → ℝ) (ΔA : ℕ → Matrix (Fin n) (Fin n) ℝ)
    (h : ∀ i, IsRefinementStep A b u ū (ΔA i) (x i) (x (i + 1))) (hA : IsUnit A)
    (hxs : A *ᵥ xs = b) (hu : 0 ≤ u) (hū : 0 ≤ ū) (hn : ((n + 1 : ℕ) : ℝ) * ū < 1)
    (hθ : ∀ i, ‖A⁻¹ * ΔA i‖ < 1) (hq : 0 ≤ q) (hq' : q < 1)
    (hG : ∀ i, ‖refinementG A (ΔA i) u ū‖ ≤ q) (hg : ∀ i, ‖refinementg A (ΔA i) xs u ū‖ ≤ c) :
    limsup (fun i ↦ ‖x i - xs‖) atTop ≤ c / (1 - q) := by
  sorry

end Refinement

/-! ## Layer 6: orthogonal similarity transformations -/

/-- 6.1: `B'` is a computed two-sided reflection `P B P`, `P = householder v`, with a computed
vector `v'`, `|v' - v| ≤ η |v|`: the columns of `B` by computed rank-one updates into `C`, then
the rows of `C`; computed entries are replaced by `0` only where the exact `P B P` is `0`. -/
def IsComputedTwoSidedReflection (rnd : ℝ → ℝ) (u η : ℝ) {n : ℕ} (v : Fin n → ℝ)
    (B B' : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∃ (v' : Fin n → ℝ) (C : Matrix (Fin n) (Fin n) ℝ), (∀ i, |v' i - v i| ≤ η * |v i|) ∧
    (∀ j, IsComputedRankOneUpdate rnd u v' v' (Bᵀ j) (Cᵀ j)) ∧
    ∀ i, ∃ y, IsComputedRankOneUpdate rnd u v' v' (C i) y ∧
      ∀ j, B' i j = y j ∨ (B' i j = 0 ∧ (householder v * B * householder v) i j = 0)

/-- 6.2: stage `k` of the Householder reduction to Hessenberg form: the exact reflector `v`
(zero at the coordinates `≤ k`, `vᵀ v = 2`) of the current matrix annihilates column `k` below
the subdiagonal, the computed two-sided reflection is applied, and those entries are set to `0`. -/
def IsHessenbergStage (rnd : ℝ → ℝ) (u η : ℝ) {n : ℕ} (k : ℕ) (v : Fin n → ℝ)
    (B B' : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  (∀ i : Fin n, (i : ℕ) ≤ k → v i = 0) ∧ ∑ i, v i ^ 2 = 2 ∧
    (∀ i j : Fin n, (j : ℕ) = k → k + 1 < (i : ℕ) →
      (householder v *ᵥ Bᵀ j) i = 0 ∧ B' i j = 0) ∧
    IsComputedTwoSidedReflection rnd u η v B B'

/-- 6.2: a run of the Householder reduction of `A` to Hessenberg form, with `n - 2` stages. -/
def IsHessenbergRun (rnd : ℝ → ℝ) (u η : ℝ) {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (v : Fin (n - 2) → Fin n → ℝ) (B : Fin (n - 2 + 1) → Matrix (Fin n) (Fin n) ℝ) : Prop :=
  B 0 = A ∧ ∀ k : Fin (n - 2), IsHessenbergStage rnd u η k (v k) (B k.castSucc) (B k.succ)

section Similarity

open scoped Matrix.Norms.Frobenius

/-- 6.1 **Accumulation of two-sided orthogonal steps.** -/
theorem exists_eq_conj_of_two_sided_steps {n N : ℕ} {ζ : ℝ} (hζ : 0 ≤ ζ)
    (P : Fin N → Matrix (Fin n) (Fin n) ℝ) (hP : ∀ k, (P k)ᵀ * P k = 1)
    (B : Fin (N + 1) → Matrix (Fin n) (Fin n) ℝ) (E : Fin N → Matrix (Fin n) (Fin n) ℝ)
    (hB : ∀ k : Fin N, B k.succ = P k * (B k.castSucc + E k) * (P k)ᵀ)
    (hE : ∀ k, ‖E k‖ ≤ ζ * ‖B k.castSucc‖) :
    ∃ ΔA : Matrix (Fin n) (Fin n) ℝ,
      B (Fin.last N) = (List.ofFn fun k : Fin N ↦ P k.rev).prod * (B 0 + ΔA) *
        ((List.ofFn fun k : Fin N ↦ P k.rev).prod)ᵀ ∧
      ‖ΔA‖ ≤ ((1 + ζ) ^ N - 1) * ‖B 0‖ := by
  sorry

/-- 6.1 **One computed two-sided reflection.** -/
theorem IsComputedTwoSidedReflection.exists_eq {rnd : ℝ → ℝ} {u η : ℝ} {n : ℕ}
    {v : Fin n → ℝ} {B B' : Matrix (Fin n) (Fin n) ℝ}
    (h : IsComputedTwoSidedReflection rnd u η v B B') (hv : ∑ i, v i ^ 2 = 2) (hu : 0 ≤ u)
    (hη : 0 ≤ η) (hn : ((n + 3 : ℕ) : ℝ) * u < 1) :
    let K := 2 * η * (2 + η) + (1 + 2 * (1 + η) ^ 2) * roundingGamma u (n + 3)
    ∃ E : Matrix (Fin n) (Fin n) ℝ, B' = householder v * (B + E) * householder v ∧
      ‖E‖ ≤ (2 * K + K ^ 2) * ‖B‖ := by
  sorry

/-- 6.2 **Backward stability of the Hessenberg reduction.** -/
theorem IsHessenbergRun.exists_eq {rnd : ℝ → ℝ} {u η : ℝ} {n : ℕ}
    {A : Matrix (Fin n) (Fin n) ℝ} {v : Fin (n - 2) → Fin n → ℝ}
    {B : Fin (n - 2 + 1) → Matrix (Fin n) (Fin n) ℝ} (h : IsHessenbergRun rnd u η A v B)
    (hu : 0 ≤ u) (hη : 0 ≤ η) (hn : ((n + 3 : ℕ) : ℝ) * u < 1) :
    let K := 2 * η * (2 + η) + (1 + 2 * (1 + η) ^ 2) * roundingGamma u (n + 3)
    let Q := (List.ofFn fun k ↦ householder (v k)).prod
    (B (Fin.last (n - 2))).IsUpperHessenberg ∧ Qᵀ * Q = 1 ∧
      ∃ ΔA : Matrix (Fin n) (Fin n) ℝ, A + ΔA = Q * B (Fin.last (n - 2)) * Qᵀ ∧
        ‖ΔA‖ ≤ ((1 + 2 * K + K ^ 2) ^ (n - 2) - 1) * ‖A‖ := by
  sorry

/-- 6.3 **Backward stability of a symmetric diagonalization.** -/
theorem abs_eigenvalues₀_sub_le_of_two_sided_steps {n N : ℕ} {ζ : ℝ} (hζ : 0 ≤ ζ)
    {A : Matrix (Fin n) (Fin n) ℝ} (hA : A.IsHermitian)
    (P : Fin N → Matrix (Fin n) (Fin n) ℝ) (hP : ∀ k, (P k)ᵀ * P k = 1)
    (B : Fin (N + 1) → Matrix (Fin n) (Fin n) ℝ) (E : Fin N → Matrix (Fin n) (Fin n) ℝ)
    (hB0 : B 0 = A) (hB : ∀ k : Fin N, B k.succ = P k * (B k.castSucc + E k) * (P k)ᵀ)
    (hE : ∀ k, ‖E k‖ ≤ ζ * ‖B k.castSucc‖) {d : Fin n → ℝ} (hd : B (Fin.last N) = diagonal d) :
    ∃ ΔA : Matrix (Fin n) (Fin n) ℝ,
      A + ΔA = ((List.ofFn fun k : Fin N ↦ P k.rev).prod)ᵀ * diagonal d *
        (List.ofFn fun k : Fin N ↦ P k.rev).prod ∧ (A + ΔA).IsHermitian ∧
      ‖ΔA‖ ≤ ((1 + ζ) ^ N - 1) * ‖A‖ ∧
      ∀ j, |hA.eigenvalues₀ j - (isHermitian_diagonal d).eigenvalues₀ j| ≤
        ((1 + ζ) ^ N - 1) * ‖A‖ := by
  sorry

end Similarity

/-! ## Supplier names cited in the README -/

#check @hasFDerivAt_ringInverse
#check @LinearMap.singularValues
#check @LinearMap.rightSingularSubspace
#check @LinearMap.leftSingularSubspace
#check @Matrix.IsHermitian.eigenvalues₀
#check @Matrix.IsLowerTriangular
#check @Matrix.IsUpperTriangular
#check @Matrix.IsSymm
#check @Matrix.PosDef
#check @Matrix.diagonal
#check @Matrix.rank
#check @Matrix.submatrix
#check @List.Perm
#check @Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm
#check @LinearMap.mul_norm_sinThetaMap_rightSingularSubspace_le
#check @Submodule.sinThetaMap
#check @TauCeti.conditionNumber
#check @Matrix.IsUpperHessenberg

end TauCetiRoadmap.BackwardErrorAnalysisOfMatrixAlgorithms
