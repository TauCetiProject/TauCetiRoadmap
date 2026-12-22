import Mathlib

/-!
# Nonlinear stability of time-stepping schemes: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states the roadmap's headline
theorems against the pinned Mathlib APIs, each with `sorry`, together with the definitions they
need; every definition has a real body. The README's Checks are not restated.

Butcher tableaux and their stage equations are copied verbatim from OneStepMethodsForODEs 2.1,
meshes from OneStepMethodsForODEs 1.1, and linear multistep methods with their characteristic
polynomials, region of absolute stability and A-stability from LinearMultistepMethods 1.1 and 5.2.

Suppliers used by the README and not restated here: Mathlib `Matrix.PosSemidef`,
`Matrix.PosDef`, `Matrix.posSemidef_gram`, `Matrix.PosSemidef.hadamard`,
`Matrix.PosSemidef.dotProduct_mulVec_nonneg`, `ConvexOn.map_sum_le`, `real_inner_le_norm`,
`IsIntegralCurveOn`, `image_norm_le_of_norm_deriv_right_le_deriv_boundary`,
`Matrix.nonsing_inv_mul`, `Matrix.det_one_sub_mul_comm`, `Matrix.PosDef.diag_pos`,
`Polynomial.coeff_X_mul`, `Polynomial.natDegree_le_iff_coeff_eq_zero`,
`Polynomial.coeff_X_add_one_pow`, `Nat.choose_succ_right_eq`.
-/

noncomputable section

open Filter Topology Set Polynomial
open scoped NNReal Matrix InnerProductSpace

namespace TauCetiRoadmap.NonlinearStabilityOfTimeSteppingSchemes

/-! ## Copied definitions -/

section Copied

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- 2.2 (copied verbatim from OneStepMethodsForODEs 1.1): the `n`-th node
`t₀ + h 0 + ⋯ + h (n - 1)` of the mesh with first node `t₀` and steps `h`. -/
def meshNode (t₀ : ℝ) (h : ℕ → ℝ) (n : ℕ) : ℝ := t₀ + ∑ i ∈ Finset.range n, h i

/-- 1.1 (copied verbatim from OneStepMethodsForODEs 2.1): a Butcher tableau with `s` stages: the
matrix `A`, the weights `b` and the nodes `c`. -/
structure ButcherTableau (s : ℕ) where
  /-- The Runge–Kutta matrix. -/
  A : Matrix (Fin s) (Fin s) ℝ
  /-- The weights. -/
  b : Fin s → ℝ
  /-- The nodes. -/
  c : Fin s → ℝ

namespace ButcherTableau

variable {s : ℕ} (T : ButcherTableau s)

/-- 1.1 (copied verbatim from OneStepMethodsForODEs 2.1): `k` solves the stage equations
`k i = f (t + c i * h) (y + h • ∑ j, A i j • k j)`. -/
def IsStage (f : ℝ → E → E) (t : ℝ) (y : E) (h : ℝ) (k : Fin s → E) : Prop :=
  ∀ i, k i = f (t + T.c i * h) (y + h • ∑ j, T.A i j • k j)

end ButcherTableau

/-- 4.1 (copied verbatim from LinearMultistepMethods 1.1): a linear `k`-step method, given by its
coefficients `α j` and `β j`, `j = 0, …, k`. -/
structure LinearMultistepMethod (k : ℕ) where
  /-- The coefficients of the values. -/
  α : Fin (k + 1) → ℝ
  /-- The coefficients of the field values. -/
  β : Fin (k + 1) → ℝ

namespace LinearMultistepMethod

variable {k : ℕ} (m : LinearMultistepMethod k)

/-- 4.2 (copied verbatim from LinearMultistepMethods 1.1): the first characteristic polynomial
`ρ(ζ) = ∑ j, α j ζ ^ j`. -/
def rho : ℝ[X] := ∑ j : Fin (k + 1), C (m.α j) * X ^ (j : ℕ)

/-- 4.2 (copied verbatim from LinearMultistepMethods 1.1): the second characteristic polynomial
`σ(ζ) = ∑ j, β j ζ ^ j`. -/
def sigma : ℝ[X] := ∑ j : Fin (k + 1), C (m.β j) * X ^ (j : ℕ)

/-- 4.2 (copied verbatim from LinearMultistepMethods 5.2): the region of absolute stability: the
`μ : ℂ` with `α k - μ β k ≠ 0` such that every root of `ρ - μ σ` lies in the open unit disc. -/
def stabilityRegion : Set ℂ :=
  {μ | (m.α (Fin.last k) : ℂ) - μ * m.β (Fin.last k) ≠ 0 ∧
    ∀ z : ℂ, (m.rho.map (algebraMap ℝ ℂ) - C μ * m.sigma.map (algebraMap ℝ ℂ)).IsRoot z →
      ‖z‖ < 1}

/-- 4.2 (copied verbatim from LinearMultistepMethods 5.2): A-stability: the open left half-plane
lies in the region of absolute stability. -/
def IsAStable : Prop := {μ : ℂ | μ.re < 0} ⊆ m.stabilityRegion

end LinearMultistepMethod

end Copied

/-! ## Layer 1: algebraic stability of Runge–Kutta methods -/

namespace ButcherTableau

variable {s : ℕ} (T : ButcherTableau s)

/-- 1.1: the algebraic stability matrix `M = B A + Aᵀ B - b bᵀ` with `B = diag b`. -/
def algStabMatrix : Matrix (Fin s) (Fin s) ℝ :=
  Matrix.diagonal T.b * T.A + T.Aᵀ * Matrix.diagonal T.b - Matrix.vecMulVec T.b T.b

/-- 1.1: the tableau is algebraically stable: the weights are nonnegative and the algebraic
stability matrix is positive semidefinite. -/
def IsAlgebraicallyStable : Prop := (∀ i, 0 ≤ T.b i) ∧ T.algStabMatrix.PosSemidef

/-- 1.2: the function `K(Z) = 1 + bᵀ Z (1 - A Z)⁻¹ 𝟙` of a diagonal matrix `Z = diag z`, the
factor by which one step multiplies `y` for the equation `y' = λ(t) y` with `h λ(t + c i h) = z i`.
-/
def anStabilityFunction (z : Fin s → ℂ) : ℂ :=
  1 + ∑ i, (T.b i : ℂ) * z i *
    ((1 - T.A.map (algebraMap ℝ ℂ) * Matrix.diagonal z)⁻¹ *ᵥ fun _ ↦ (1 : ℂ)) i

/-- 1.2: AN-stability: `‖K(Z)‖ ≤ 1` for every `z` with nonpositive real parts, equal entries at
equal nodes, and `det (1 - A Z) ≠ 0`. -/
def IsANStable : Prop :=
  ∀ z : Fin s → ℂ, (∀ i, (z i).re ≤ 0) → (∀ i j, T.c i = T.c j → z i = z j) →
    (1 - T.A.map (algebraMap ℝ ℂ) * Matrix.diagonal z).det ≠ 0 → ‖T.anStabilityFunction z‖ ≤ 1

/-- 1.3: BN-stability on `ℂ`, viewed as a real inner product space: for every field that is
dissipative at every time and every step `h ≥ 0`, two steps differ by at most the difference of
their starting values. -/
def IsBNStable : Prop :=
  ∀ f : ℝ → ℂ → ℂ, (∀ r u v, ⟪f r u - f r v, u - v⟫_ℝ ≤ 0) →
    ∀ (t h : ℝ) (y y' : ℂ) (k k' : Fin s → ℂ), 0 ≤ h → T.IsStage f t y h k →
      T.IsStage f t y' h k' →
        ‖(y + h • ∑ i, T.b i • k i) - (y' + h • ∑ i, T.b i • k' i)‖ ≤ ‖y - y'‖

section InnerProduct

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- 1.1: an algebraically stable Runge–Kutta method is contractive on dissipative fields
(Burrage–Butcher): two steps from `y` and `y'` differ by at most `‖y - y'‖`. -/
theorem norm_sub_le_of_isAlgebraicallyStable (hT : T.IsAlgebraicallyStable) {f : ℝ → F → F}
    (hf : ∀ r u v, ⟪f r u - f r v, u - v⟫_ℝ ≤ 0) {t h : ℝ} {y y' : F} {k k' : Fin s → F}
    (hh : 0 ≤ h) (hk : T.IsStage f t y h k) (hk' : T.IsStage f t y' h k') :
    ‖(y + h • ∑ i, T.b i • k i) - (y' + h • ∑ i, T.b i • k' i)‖ ≤ ‖y - y'‖ :=
  sorry

end InnerProduct

/-- 1.2: an algebraically stable tableau is AN-stable. -/
theorem isANStable_of_isAlgebraicallyStable (hT : T.IsAlgebraicallyStable) : T.IsANStable :=
  sorry

/-- 1.2: a tableau with pairwise distinct nodes that is AN-stable is algebraically stable. -/
theorem isAlgebraicallyStable_of_isANStable (hc : Function.Injective T.c) (hT : T.IsANStable) :
    T.IsAlgebraicallyStable :=
  sorry

/-- 1.3: for a tableau with pairwise distinct nodes, BN-stability on `ℂ` is equivalent to
algebraic stability. -/
theorem isBNStable_iff_isAlgebraicallyStable (hc : Function.Injective T.c) :
    T.IsBNStable ↔ T.IsAlgebraicallyStable :=
  sorry

/-! ## Layer 2: stage equations and stiff convergence -/

section InnerProduct

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- 2.1: uniqueness of the stage vector for a field with one-sided Lipschitz constant `μ`, when
`A` is invertible and `α ∑ d i ξ i ² ≤ ∑ d i (A⁻¹) i j ξ i ξ j` for a positive weight `d`, and
`h μ < α`. -/
theorem isStage_unique {f : ℝ → F → F} {μ α t h : ℝ} {y : F} {k k' : Fin s → F}
    (hA : IsUnit T.A.det) (d : Fin s → ℝ) (hd : ∀ i, 0 < d i)
    (hα : ∀ ξ : Fin s → ℝ, α * ∑ i, d i * ξ i ^ 2 ≤ ∑ i, ∑ j, d i * T.A⁻¹ i j * ξ i * ξ j)
    (hf : ∀ r u v, ⟪f r u - f r v, u - v⟫_ℝ ≤ μ * ‖u - v‖ ^ 2) (hh : 0 ≤ h) (hμ : h * μ < α)
    (hk : T.IsStage f t y h k) (hk' : T.IsStage f t y h k') : k = k' :=
  sorry

end InnerProduct

end ButcherTableau

section InnerProduct

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- 2.2: B-convergence of the implicit Euler method. For a field with one-sided Lipschitz
constant `μ` and a solution with `M₂`-Lipschitz derivative, the global error on a mesh with
`0 ≤ h n` and `h n μ < 1` is bounded without any Lipschitz constant of the field. -/
theorem implicitEuler_error_le_of_oneSidedLipschitz {f : ℝ → F → F} {y : ℝ → F} {a b μ : ℝ}
    {M₂ : ℝ≥0} {h : ℕ → ℝ} {N : ℕ} {Y : ℕ → F} (hy : IsIntegralCurveOn y f (Icc a b))
    (hf : ∀ r u v, ⟪f r u - f r v, u - v⟫_ℝ ≤ μ * ‖u - v‖ ^ 2)
    (hM₂ : LipschitzOnWith M₂ (fun r ↦ f r (y r)) (Icc a b))
    (hh : ∀ n < N, 0 ≤ h n ∧ h n * μ < 1) (hb : meshNode a h N ≤ b)
    (hY : ∀ n < N, Y (n + 1) = Y n + h n • f (meshNode a h (n + 1)) (Y (n + 1)))
    {n : ℕ} (hn : n ≤ N) :
    ‖y (meshNode a h n) - Y n‖ ≤
      (∏ k ∈ Finset.range n, (1 - h k * μ)⁻¹) * ‖y a - Y 0‖ +
        ∑ k ∈ Finset.range n, M₂ * h k ^ 2 / 2 * ∏ j ∈ Finset.Ico k n, (1 - h j * μ)⁻¹ :=
  sorry

end InnerProduct

/-! ## Layer 3: strong stability preservation -/

/-- 3.1: an explicit `s`-stage Runge–Kutta method in Shu–Osher form, with coefficients
`α i j` and `β i j` for `j ≤ i < s`. -/
structure ShuOsherForm (s : ℕ) where
  /-- The coefficients of the earlier stages. -/
  α : ℕ → ℕ → ℝ
  /-- The coefficients of the field at the earlier stages. -/
  β : ℕ → ℕ → ℝ

namespace ShuOsherForm

variable {s : ℕ} (m : ShuOsherForm s)

/-- 3.1: `Y` is the sequence of stages of one step of size `h` from `u` for the equation
`u' = F u`: `Y 0 = u` and `Y (i + 1) = ∑ j ≤ i, (α i j • Y j + (h β i j) • F (Y j))` for `i < s`;
the step is `Y s`. -/
def IsStages {V : Type*} [AddCommGroup V] [Module ℝ V] (F : V → V) (h : ℝ) (u : V)
    (Y : ℕ → V) : Prop :=
  Y 0 = u ∧ ∀ i < s, Y (i + 1) =
    ∑ j ∈ Finset.range (i + 1), (m.α i j • Y j + (h * m.β i j) • F (Y j))

/-- 3.1: the Shu–Osher form has coefficient `r`: each row of `α` sums to `1`, and
`0 ≤ β i j` and `r β i j ≤ α i j` for `j ≤ i < s`. -/
def IsSSPWith (r : ℝ) : Prop :=
  ∀ i < s, ∑ j ∈ Finset.range (i + 1), m.α i j = 1 ∧
    ∀ j ≤ i, 0 ≤ m.β i j ∧ r * m.β i j ≤ m.α i j

/-- 3.1: the Shu–Osher theorem. If the forward Euler step of size `τ` does not increase a convex
function `φ`, neither does any stage of a method with coefficient `r ≥ 0`, for `0 ≤ h ≤ r τ`. -/
theorem convex_le_of_isSSPWith {V : Type*} [AddCommGroup V] [Module ℝ V] {φ : V → ℝ}
    {F : V → V} {r τ h : ℝ} {u : V} {Y : ℕ → V} (hφ : ConvexOn ℝ univ φ)
    (hFE : ∀ v, φ (v + τ • F v) ≤ φ v) (hm : m.IsSSPWith r) (hr : 0 ≤ r) (hh : 0 ≤ h)
    (hhr : h ≤ r * τ) (hY : m.IsStages F h u Y) {i : ℕ} (hi : i ≤ s) :
    φ (Y i) ≤ φ u :=
  sorry

/-- 3.2: the barrier on the coefficient. If the stability polynomial `Y s` (the stages for
`F q = X q`, `h = 1`, `u = 1` in `ℝ[X]`) agrees with `exp` to order `p ≥ 1`, then
`r ≤ s + 1 - p`. -/
theorem le_of_coeff_eq_inv_factorial {r : ℝ} (hm : m.IsSSPWith r) {Y : ℕ → ℝ[X]}
    (hY : m.IsStages (fun q ↦ X * q) 1 1 Y) {p : ℕ} (hp : 1 ≤ p)
    (hcoeff : ∀ q ≤ p, (Y s).coeff q = 1 / (q.factorial : ℝ)) :
    r ≤ (s : ℝ) + 1 - p :=
  sorry

end ShuOsherForm

/-! ## Layer 4: G-stability of one-leg methods -/

namespace LinearMultistepMethod

variable {k : ℕ} (m : LinearMultistepMethod k)

/-- 4.1: G-stability with the matrix `G`: `G` is positive definite and for all real
`y 0, …, y k`,
`∑ G i j y (i + 1) y (j + 1) - ∑ G i j y i y j ≤ 2 (∑ β j y j) (∑ α j y j)`. -/
def IsGStableWith (G : Matrix (Fin k) (Fin k) ℝ) : Prop :=
  G.PosDef ∧ ∀ y : Fin (k + 1) → ℝ,
    ∑ i, ∑ j, G i j * y i.succ * y j.succ - ∑ i, ∑ j, G i j * y i.castSucc * y j.castSucc ≤
      2 * (∑ j, m.β j * y j) * (∑ j, m.α j * y j)

section InnerProduct

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- 4.1: a G-stable one-leg method is contractive in the `G`-norm on dissipative fields: if `Y` and
`Y'` both satisfy `∑ α j • Y (n + j) = h • f r (∑ β j • Y (n + j))` at index `n`, then the window
of differences at `n + 1` has `G`-norm at most that at `n`. -/
theorem gNorm_le_of_isGStableWith {G : Matrix (Fin k) (Fin k) ℝ} (hG : m.IsGStableWith G)
    {f : ℝ → F → F} (hf : ∀ r u v, ⟪f r u - f r v, u - v⟫_ℝ ≤ 0) {r h : ℝ} (hh : 0 ≤ h)
    {Y Y' : ℕ → F} {n : ℕ}
    (hY : ∑ j, m.α j • Y (n + j) = h • f r (∑ j, m.β j • Y (n + j)))
    (hY' : ∑ j, m.α j • Y' (n + j) = h • f r (∑ j, m.β j • Y' (n + j))) :
    ∑ i : Fin k, ∑ j : Fin k,
        G i j * ⟪Y (n + 1 + i) - Y' (n + 1 + i), Y (n + 1 + j) - Y' (n + 1 + j)⟫_ℝ ≤
      ∑ i : Fin k, ∑ j : Fin k, G i j * ⟪Y (n + i) - Y' (n + i), Y (n + j) - Y' (n + j)⟫_ℝ :=
  sorry

end InnerProduct

/-- 4.2: a G-stable method with `k ≥ 1` steps is A-stable. -/
theorem isAStable_of_isGStableWith (hk : 0 < k) {G : Matrix (Fin k) (Fin k) ℝ}
    (hG : m.IsGStableWith G) : m.IsAStable :=
  sorry

end LinearMultistepMethod

end TauCetiRoadmap.NonlinearStabilityOfTimeSteppingSchemes
