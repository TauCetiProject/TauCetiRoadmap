import Mathlib
import TauCeti.Algebra.Module.ZLattice.SuccessiveMinima

/-!
# Hermite–Korkine–Zolotarev and slide-reduced bases: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. Hermite's constant and the definitions
below it are copied verbatim from LatticePackingsAndPerfectForms, and `euclideanUnitBall` and
`lllCoefficient` from GeometryOfNumbersAndQuadraticArithmetic. The routes use two theorems of
LatticePackingsAndPerfectForms about these definitions, `finite_setOf_eval_le` (1.1) and Hermite's
inequality `hermite_le_pow` (1.8), which bounds the set whose supremum is `hermiteConstant`.

A lattice basis is a linearly independent family `b : Fin n → E` in a real inner product space,
and its lattice is the integer span `span ℤ (Set.range b)`, as in
GeometryOfNumbersAndQuadraticArithmetic Layer 5. Gram–Schmidt vectors are Mathlib's
`InnerProductSpace.gramSchmidt ℝ b`, indexed from `0`.
-/

open Module Matrix InnerProductSpace Submodule
open scoped InnerProductSpace

noncomputable section

namespace TauCetiRoadmap.HKZAndSlideReducedBases

/-! ## Copied definitions -/

/-- Conventions. Positive definite real `n × n` matrices (copied verbatim from
LatticePackingsAndPerfectForms 0.1). -/
abbrev PosDefForm (n : ℕ) : Type := {A : Matrix (Fin n) (Fin n) ℝ // A.PosDef}

namespace PosDefForm

variable {n : ℕ}

/-- Conventions. The value `xᵀAx` of the form at a real vector (copied verbatim from
LatticePackingsAndPerfectForms 0.1). -/
def eval (A : PosDefForm n) (x : Fin n → ℝ) : ℝ := x ⬝ᵥ (A.1 *ᵥ x)

/-- Conventions. An integer vector read in `ℝⁿ` (copied verbatim from
LatticePackingsAndPerfectForms 0.1). -/
def intCast (x : Fin n → ℤ) : Fin n → ℝ := fun i => (x i : ℝ)

/-- Conventions. The minimum `inf {xᵀAx | x ∈ ℤⁿ, x ≠ 0}`, a squared length (copied verbatim from
LatticePackingsAndPerfectForms 1.1). -/
noncomputable def min (A : PosDefForm n) : ℝ :=
  sInf {r : ℝ | ∃ x : Fin n → ℤ, x ≠ 0 ∧ A.eval (intCast x) = r}

/-- Conventions. The Hermite invariant `min A / (det A)^{1/n}` (copied verbatim from
LatticePackingsAndPerfectForms 1.5). -/
noncomputable def hermite (A : PosDefForm n) : ℝ := A.min / A.1.det ^ ((1 : ℝ) / n)

/-- Conventions. Hermite's constant `γₙ`, the supremum of the Hermite invariants; `1` in rank
zero (copied verbatim from LatticePackingsAndPerfectForms 2.1). -/
noncomputable def hermiteConstant (n : ℕ) : ℝ :=
  if n = 0 then 1 else sSup (Set.range (hermite : PosDefForm n → ℝ))

end PosDefForm

/-- Conventions. The closed Euclidean unit ball as a convex body (copied verbatim from
GeometryOfNumbersAndQuadraticArithmetic 1.2.14). -/
def euclideanUnitBall {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] : ConvexBody E where
  carrier := Metric.closedBall 0 1
  convex' := convex_closedBall 0 1
  isCompact' := isCompact_closedBall 0 1
  nonempty' := ⟨0, Metric.mem_closedBall_self zero_le_one⟩

section LLL
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {n : ℕ}

/-- Conventions. The Gram–Schmidt coefficient `μ_{ij} = ⟪b_i, b*_j⟫/‖b*_j‖²` (copied verbatim
from GeometryOfNumbersAndQuadraticArithmetic 5.1.1). -/
def lllCoefficient (b : Fin n → E) (i j : Fin n) : ℝ :=
  inner ℝ (b i) (InnerProductSpace.gramSchmidt ℝ b j) /
    ‖InnerProductSpace.gramSchmidt ℝ b j‖ ^ 2

end LLL

open PosDefForm

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {n : ℕ}

/-! ## Layer 1: projected blocks, Hermite's bound and the reversed dual basis -/

/-- **1.0.** The orthogonal projection `π_i` of `E` onto the orthogonal complement of the span of
the first `i` vectors `b_0, …, b_{i-1}`; `π_0` is the identity. -/
noncomputable def basisProj (b : Fin n → E) (i : ℕ) : E →L[ℝ] E :=
  haveI : FiniteDimensional ℝ (span ℝ (Set.range fun j : {j : Fin n // (j : ℕ) < i} => b j)) :=
    FiniteDimensional.span_of_finite ℝ (Set.finite_range _)
  (span ℝ (Set.range fun j : {j : Fin n // (j : ℕ) < i} => b j))ᗮ.starProjection

/-- **1.0.** The projected block `B[i, i+m) = (π_i b_i, …, π_i b_{i+m-1})`. -/
noncomputable def projBlock (b : Fin n → E) (i m : ℕ) (h : i + m ≤ n) : Fin m → E :=
  fun l => basisProj b i (b ⟨i + l, by omega⟩)

/-- **1.1.** The Gram–Schmidt vectors of a projected block are those of the basis:
`(π_i b_{i+l})^* = b*_{i+l}`. -/
theorem gramSchmidt_projBlock (b : Fin n → E) (i m : ℕ) (h : i + m ≤ n) (l : Fin m) :
    gramSchmidt ℝ (projBlock b i m h) l = gramSchmidt ℝ b ⟨i + l, by omega⟩ := by
  sorry

/-- **1.2.** Hermite's bound for a family (a bridge from the forms of
LatticePackingsAndPerfectForms): a linearly independent family `c` of `k ≥ 1` vectors
has a nonzero integer combination `v` with `‖v‖² ≤ γ_k (∏ ‖c*_i‖²)^{1/k}`. -/
theorem exists_sq_norm_le_hermiteConstant {k : ℕ} (hk : 0 < k) (c : Fin k → E)
    (hc : LinearIndependent ℝ c) :
    ∃ v ∈ span ℤ (Set.range c), v ≠ 0 ∧
      ‖v‖ ^ 2 ≤ hermiteConstant k * (∏ i, ‖gramSchmidt ℝ c i‖ ^ 2) ^ ((1 : ℝ) / k) := by
  sorry

/-- **1.3.** The reversed dual basis: if `d` lies in the real span of the linearly independent `c`
and `⟪d_i, c_j⟫ = δ_ij`, then the Gram–Schmidt vectors of `(d_{k-1}, …, d_0)` are
`b*/‖b*‖²` of the reversed Gram–Schmidt vectors of `c`. -/
theorem gramSchmidt_dual_rev {k : ℕ} (c d : Fin k → E) (hc : LinearIndependent ℝ c)
    (hd : ∀ i, d i ∈ span ℝ (Set.range c))
    (hcd : ∀ i j, ⟪d i, c j⟫_ℝ = if i = j then 1 else 0) (l : Fin k) :
    gramSchmidt ℝ (d ∘ Fin.rev) l =
      (‖gramSchmidt ℝ c (Fin.rev l)‖ ^ 2)⁻¹ • gramSchmidt ℝ c (Fin.rev l) := by
  sorry

/-- **1.4.** Hermite's bound for the dual: a linearly independent family `c` of `k ≥ 1` vectors has
a nonzero `w` in its real span with integer pairings `⟪w, c_j⟫` and
`‖w‖² (∏ ‖c*_i‖²)^{1/k} ≤ γ_k`. -/
theorem exists_dual_sq_norm_le_hermiteConstant {k : ℕ} (hk : 0 < k) (c : Fin k → E)
    (hc : LinearIndependent ℝ c) :
    ∃ w ∈ span ℝ (Set.range c), (∀ j, ∃ z : ℤ, ⟪w, c j⟫_ℝ = z) ∧ w ≠ 0 ∧
      ‖w‖ ^ 2 * (∏ i, ‖gramSchmidt ℝ c i‖ ^ 2) ^ ((1 : ℝ) / k) ≤ hermiteConstant k := by
  sorry

/-! ## Layer 2: Hermite–Korkine–Zolotarev reduced bases -/

/-- **2.0.** Hermite–Korkine–Zolotarev reduced: linearly independent, size-reduced, and each
`b*_i` is a shortest nonzero vector of the projected lattice `π_i(L)`. -/
def IsHKZReduced (b : Fin n → E) : Prop :=
  LinearIndependent ℝ b ∧
  (∀ i j, j < i → |lllCoefficient b i j| ≤ 1 / 2) ∧
  ∀ i : Fin n, ∀ v ∈ span ℤ (Set.range b), basisProj b i v ≠ 0 →
    ‖gramSchmidt ℝ b i‖ ≤ ‖basisProj b i v‖

/-- **2.1.** Every lattice has an HKZ-reduced basis. -/
theorem exists_isHKZReduced (b : Fin n → E) (hb : LinearIndependent ℝ b) :
    ∃ c : Fin n → E, IsHKZReduced c ∧ span ℤ (Set.range c) = span ℤ (Set.range b) := by
  sorry

/-- **2.2.** The Lagarias–Lenstra–Schnorr bounds: for an HKZ-reduced basis of a full lattice,
`4/(i+4) λ_i² ≤ ‖b_i‖² ≤ (i+4)/4 λ_i²` (indices from `0`). -/
theorem IsHKZReduced.sq_norm_bounds [FiniteDimensional ℝ E] (b : Fin (finrank ℝ E) → E)
    (hb : IsHKZReduced b) (i : Fin (finrank ℝ E)) :
    4 / ((i : ℝ) + 4) * ZLattice.successiveMin (span ℤ (Set.range b)) euclideanUnitBall i ^ 2 ≤
        ‖b i‖ ^ 2 ∧
      ‖b i‖ ^ 2 ≤
        ((i : ℝ) + 4) / 4 *
          ZLattice.successiveMin (span ℤ (Set.range b)) euclideanUnitBall i ^ 2 := by
  sorry

/-- **2.3.** Schnorr's bound for HKZ bases: for `1 ≤ k < n`, the geometric mean of the first `k`
Gram–Schmidt norms is at most `Γ_n(k)^{n/k}` times that of the last `n - k`, where
`Γ_n(k) = ∏_{i=n-k}^{n-1} γ_{i+1}^{1/(2i)}`. -/
theorem IsHKZReduced.prod_gramSchmidt_le (b : Fin n → E) (hb : IsHKZReduced b) (k : ℕ)
    (hk : 0 < k) (hkn : k < n) :
    (∏ i ∈ Finset.univ.filter (fun i : Fin n => (i : ℕ) < k), ‖gramSchmidt ℝ b i‖) ^ ((1 : ℝ) / k) ≤
      (∏ i ∈ Finset.Ico (n - k) n, hermiteConstant (i + 1) ^ ((1 : ℝ) / (2 * i))) ^
          ((n : ℝ) / k) *
        (∏ i ∈ Finset.univ.filter (fun i : Fin n => k ≤ (i : ℕ)), ‖gramSchmidt ℝ b i‖) ^
          ((1 : ℝ) / ((n : ℝ) - k)) := by
  sorry

/-! ## Layer 3: slide-reduced bases -/

/-- **3.0.** Slide-reduced (block-Mordell-reduced) with block size `k` and factor `1 + ε`:
linearly independent, size-reduced, every primal block `B[j, j+k)` with `k ∣ j` has `b*_j` as a
shortest nonzero vector, and every dual block `B[j+1, j+k+1)` with `k ∣ j` has
`1 ≤ (1 + ε) ‖b*_{j+k}‖ ‖w‖` for every nonzero `w` of its dual lattice. -/
def IsSlideReduced (k : ℕ) (ε : ℝ) (b : Fin n → E) : Prop :=
  LinearIndependent ℝ b ∧
  (∀ i j, j < i → |lllCoefficient b i j| ≤ 1 / 2) ∧
  (∀ j : Fin n, k ∣ (j : ℕ) → ∀ h : (j : ℕ) + k ≤ n,
    ∀ v ∈ span ℤ (Set.range (projBlock b j k h)), v ≠ 0 → ‖gramSchmidt ℝ b j‖ ≤ ‖v‖) ∧
  (∀ j : Fin n, k ∣ (j : ℕ) → ∀ h : (j : ℕ) + 1 + k ≤ n,
    ∀ w ∈ span ℝ (Set.range (projBlock b (j + 1) k h)),
      (∀ l, ∃ z : ℤ, ⟪w, projBlock b (j + 1) k h l⟫_ℝ = z) → w ≠ 0 →
        1 ≤ (1 + ε) * ‖gramSchmidt ℝ b ⟨j + k, by omega⟩‖ * ‖w‖)

/-- **3.1.** The primal–dual inequality: `‖b*_j‖ ≤ ((1+ε)γ_k)^{k/(k-1)} ‖b*_{j+k}‖` for `k ∣ j`. -/
theorem IsSlideReduced.norm_gramSchmidt_le {k : ℕ} {ε : ℝ} {b : Fin n → E}
    (hb : IsSlideReduced k ε b) (hk : 2 ≤ k) (j : Fin n) (hj : k ∣ (j : ℕ))
    (hjk : (j : ℕ) + k < n) :
    ‖gramSchmidt ℝ b j‖ ≤
      ((1 + ε) * hermiteConstant k) ^ ((k : ℝ) / ((k : ℝ) - 1)) *
        ‖gramSchmidt ℝ b ⟨j + k, hjk⟩‖ := by
  sorry

/-- **3.2.** The half-volume inequality: for `k ∣ j` and `j + 2k ≤ n`,
`∏_{i ∈ [j, j+k)} ‖b*_i‖ ≤ ((1+ε)γ_k)^{k²/(k-1)} ∏_{i ∈ [j+k, j+2k)} ‖b*_i‖`. -/
theorem IsSlideReduced.prod_gramSchmidt_le {k : ℕ} {ε : ℝ} {b : Fin n → E}
    (hb : IsSlideReduced k ε b) (hk : 2 ≤ k) (j : ℕ) (hj : k ∣ j) (hjk : j + 2 * k ≤ n) :
    (∏ i ∈ Finset.univ.filter (fun i : Fin n => j ≤ (i : ℕ) ∧ (i : ℕ) < j + k),
        ‖gramSchmidt ℝ b i‖) ≤
      ((1 + ε) * hermiteConstant k) ^ ((k : ℝ) ^ 2 / ((k : ℝ) - 1)) *
        ∏ i ∈ Finset.univ.filter (fun i : Fin n => j + k ≤ (i : ℕ) ∧ (i : ℕ) < j + 2 * k),
          ‖gramSchmidt ℝ b i‖ := by
  sorry

/-- **3.3.** The Hermite factor of a slide-reduced basis (Gama–Nguyen): for `k ∣ n`,
`‖b_0‖ ≤ γ_k^{(n-1)/(2(k-1))} (1+ε)^{(n-k)/(2(k-1))} (∏ ‖b*_i‖)^{1/n}`. -/
theorem IsSlideReduced.norm_le_covolume {k : ℕ} {ε : ℝ} {b : Fin n → E}
    (hb : IsSlideReduced k ε b) (hk : 2 ≤ k) (hkn : k ∣ n) (hn : 0 < n) :
    ‖b ⟨0, hn⟩‖ ≤
      hermiteConstant k ^ (((n : ℝ) - 1) / (2 * ((k : ℝ) - 1))) *
        (1 + ε) ^ (((n : ℝ) - k) / (2 * ((k : ℝ) - 1))) *
          (∏ i, ‖gramSchmidt ℝ b i‖) ^ ((1 : ℝ) / n) := by
  sorry

/-- **3.4.** The approximation factor of a slide-reduced basis (Gama–Nguyen): for `k ∣ n` and
every nonzero lattice vector `v`, `‖b_0‖ ≤ ((1+ε)γ_k)^{(n-k)/(k-1)} ‖v‖`. -/
theorem IsSlideReduced.norm_le_norm {k : ℕ} {ε : ℝ} {b : Fin n → E}
    (hb : IsSlideReduced k ε b) (hk : 2 ≤ k) (hkn : k ∣ n) (hn : 0 < n)
    (v : E) (hv : v ∈ span ℤ (Set.range b)) (hv0 : v ≠ 0) :
    ‖b ⟨0, hn⟩‖ ≤ ((1 + ε) * hermiteConstant k) ^ (((n : ℝ) - k) / ((k : ℝ) - 1)) * ‖v‖ := by
  sorry

/-- **3.5.** Every HKZ-reduced basis is slide-reduced with block size `2` and `ε = 0`. -/
theorem IsHKZReduced.isSlideReduced_two {b : Fin n → E} (hb : IsHKZReduced b) :
    IsSlideReduced 2 0 b := by
  sorry

end TauCetiRoadmap.HKZAndSlideReducedBases

end
