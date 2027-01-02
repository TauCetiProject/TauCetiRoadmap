import Mathlib
import TauCeti.Analysis.InnerProductSpace.LaxMilgram
import TauCeti.Analysis.Variational.QuadraticEnergy
import TauCeti.LinearAlgebra.Matrix.SpecialOrthogonalGroup.Center

/-!
# Suggested statements: linear response of coercive forms

`README.md` is the definitive specification of this roadmap. This file gives suggested forms of its
definitions and of the headline theorems that carry a Lean name; it is not an exhaustive checklist,
and the targets that the README states without a Lean name are targets of the same standing.

The response operator of a coercive form `B` is `IsCoercive.solutionOfInner` of Tau Ceti. The
theorems without `sorry` have short proofs, to be moved as they stand.
-/

namespace TauCetiRoadmap.LinearResponseOfCoerciveForms

open Set
open scoped RealInnerProductSpace Matrix

/-! ## Layer 1: the response of a coercive form -/

section Response

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The form with its arguments exchanged is coercive (README §1.1). -/
theorem isCoercive_flip {B : V →L[ℝ] V →L[ℝ] ℝ} (hB : IsCoercive B) : IsCoercive B.flip :=
  let ⟨c, hc, h⟩ := hB
  ⟨c, hc, fun x => h x⟩

/-- A skew part does not affect coercivity (README §1.1). -/
theorem isCoercive_add {A M : V →L[ℝ] V →L[ℝ] ℝ} (hA : IsCoercive A) (hM : ∀ x, M x x = 0) :
    IsCoercive (A + M) :=
  let ⟨c, hc, h⟩ := hA
  ⟨c, hc, fun x => by simpa [hM x] using h x⟩

/-- **Lower bounds from nested subspaces** (README §1.4): without a skew part the coefficient
`⟪b, x⟫` increases with the subspace, by the energy of the difference of the solutions. -/
theorem inner_sub_inner_eq_of_le {A : V →L[ℝ] V →L[ℝ] ℝ} (hAs : ∀ x y, A x y = A y x)
    {U₁ U₂ : Submodule ℝ V} (hU : U₁ ≤ U₂) {b x₁ x₂ : V} (hx₁ : x₁ ∈ U₁) (hx₂ : x₂ ∈ U₂)
    (h₁ : ∀ y ∈ U₁, A x₁ y = ⟪b, y⟫) (h₂ : ∀ y ∈ U₂, A x₂ y = ⟪b, y⟫) :
    ⟪b, x₂⟫ - ⟪b, x₁⟫ = A (x₂ - x₁) (x₂ - x₁) := by
  have e1 := h₁ x₁ hx₁
  have e2 := h₂ x₂ hx₂
  have e3 := h₂ x₁ (hU hx₁)
  have e4 := hAs x₁ x₂
  simp only [map_sub, sub_apply]
  linarith

/-- **Elimination of a subspace** (README §1.4): the symmetric part of the Schur complement of
`A + M` is at least the Schur complement of `A`. The vectors `p` and `q` are the components in `U`
that the elimination attaches to `x` for the two forms. -/
theorem schur_le_schur_add {A M : V →L[ℝ] V →L[ℝ] ℝ} (hA : ∀ x, 0 ≤ A x x)
    (hAs : ∀ x y, A x y = A y x) (hM : ∀ x, M x x = 0) {U : Submodule ℝ V} {x p q : V} (hp : p ∈ U)
    (hq : q ∈ U) (h₁ : ∀ y ∈ U, (A + M) (x + p) y = 0) (h₂ : ∀ y ∈ U, A (x + q) y = 0) :
    A (x + q) x ≤ (A + M) (x + p) x := by
  have a1 := h₁ p hp
  have a3 := h₂ q hq
  have a4 := h₂ p hp
  have m := hM (x + p)
  have n := hA (p - q)
  have s1 := hAs x p
  have s2 := hAs x q
  have s3 := hAs p q
  simp only [map_add, map_sub, add_apply, sub_apply] at *
  linarith

variable [CompleteSpace V]

-- The norm of the response is at most that of the source divided by the constant (README §1.1).
#check @ContinuousLinearMap.norm_ringInverse_apply_le_of_coercive

/-- **Dissipation** (README §1.1): the skew part does not contribute to the diagonal response. -/
theorem inner_solutionOfInner_add {A M : V →L[ℝ] V →L[ℝ] ℝ} (hA : IsCoercive A)
    (hM : ∀ x, M x x = 0) (b : V) :
    ⟪b, (isCoercive_add hA hM).solutionOfInner b⟫ =
      A ((isCoercive_add hA hM).solutionOfInner b) ((isCoercive_add hA hM).solutionOfInner b) := by
  have h := (isCoercive_add hA hM).apply_solutionOfInner_eq_inner b
    ((isCoercive_add hA hM).solutionOfInner b)
  rw [← h, add_apply, add_apply, hM, add_zero]

/-- **Dependence on the form** (README §1.1). -/
theorem norm_solutionOfInner_sub_le {B₁ B₂ : V →L[ℝ] V →L[ℝ] ℝ} (h₁ : IsCoercive B₁)
    (h₂ : IsCoercive B₂) {c₁ c₂ : ℝ} (hc₁ : 0 < c₁) (hc₂ : 0 < c₂)
    (hB₁ : ∀ x, c₁ * ‖x‖ ^ 2 ≤ B₁ x x) (hB₂ : ∀ x, c₂ * ‖x‖ ^ 2 ≤ B₂ x x) (b : V) :
    ‖h₁.solutionOfInner b - h₂.solutionOfInner b‖ ≤ ‖B₁ - B₂‖ * ‖b‖ / (c₁ * c₂) := by
  sorry

/-- **Reciprocity** (README §1.2): the response operators of a form and of the form with its
arguments exchanged are adjoint. For `B = A + M` with `A` symmetric and `M` skew the second form
is `A - M`. -/
theorem inner_response_flip {B : V →L[ℝ] V →L[ℝ] ℝ} (hB : IsCoercive B)
    (a b : V) : ⟪a, hB.solutionOfInner b⟫ = ⟪b, (isCoercive_flip hB).solutionOfInner a⟫ := by
  have h := (isCoercive_flip hB).apply_solutionOfInner_eq_inner a (hB.solutionOfInner b)
  rw [← h, ContinuousLinearMap.flip_apply, hB.apply_solutionOfInner_eq_inner]

/-- **Casimir's relation** (README §1.2): if an isometry leaves `A` invariant and changes the sign
of `M`, the coefficients for sources of the parities `εa` and `εb` are symmetric up to the sign
`εa * εb`. -/
theorem inner_response_comm_of_parity {A M : V →L[ℝ] V →L[ℝ] ℝ} (hA : IsCoercive A)
    (hAs : ∀ x y, A x y = A y x) (hM : ∀ x, M x x = 0) (R : V ≃ₗᵢ[ℝ] V)
    (hRA : ∀ x y, A (R x) (R y) = A x y) (hRM : ∀ x y, M (R x) (R y) = -M x y) {a b : V}
    {εa εb : ℝ} (ha : R a = εa • a) (hb : R b = εb • b) :
    ⟪a, (isCoercive_add hA hM).solutionOfInner b⟫ =
      εa * εb * ⟪b, (isCoercive_add hA hM).solutionOfInner a⟫ := by
  sorry

/-- **A skew part lowers the diagonal response** (README §1.3). -/
theorem inner_response_add_le {A M : V →L[ℝ] V →L[ℝ] ℝ} (hA : IsCoercive A)
    (hAs : ∀ x y, A x y = A y x) (hM : ∀ x, M x x = 0) (b : V) :
    ⟪b, (isCoercive_add hA hM).solutionOfInner b⟫ ≤ ⟪b, hA.solutionOfInner b⟫ := by
  set x := (isCoercive_add hA hM).solutionOfInner b
  set y := hA.solutionOfInner b
  have h1 : ⟪b, x⟫ = A x x := inner_solutionOfInner_add hA hM b
  have h2 : A y x = ⟪b, x⟫ := hA.apply_solutionOfInner_eq_inner b x
  have h3 : A y y = ⟪b, y⟫ := hA.apply_solutionOfInner_eq_inner b y
  have h4 := hA.apply_self_nonneg (x - y)
  have h5 := hAs x y
  simp only [map_sub, sub_apply] at h4
  linarith

-- The variational principle without a skew part, and the energy of a difference
-- (README §§1.3, 1.4).
#check @IsCoercive.isMinOn_quadraticEnergy_toDual_iff_eq_solutionOfInner
#check @IsCoercive.quadraticEnergy_toDual_solutionOfInner
#check @ContinuousLinearMap.quadraticEnergy_add_of_forall_apply_eq

/-- **The variational principle with a skew part** (README §1.3). The vector `y` represents the
functional `M x` in the inner product `A`. -/
theorem isGreatest_inner_response {A M : V →L[ℝ] V →L[ℝ] ℝ} (hA : IsCoercive A)
    (hAs : ∀ x y, A x y = A y x) (hM : ∀ x, M x x = 0) (b : V) :
    IsGreatest {q : ℝ | ∃ x y, (∀ z, A y z = M x z) ∧ q = 2 * ⟪b, x⟫ - A x x - A y y}
      ⟪b, (isCoercive_add hA hM).solutionOfInner b⟫ := by
  sorry

-- For the route of the next theorem.
#check @le_gronwallBound_of_liminf_deriv_right_le

/-- **Relaxation to the response** (README §1.5): a solution of `ε x' = b - B x` follows the
response to `b t` with an exponentially small and a uniformly small error. -/
theorem norm_sub_solutionOfInner_le {B : V →L[ℝ] V →L[ℝ] ℝ} (hB : IsCoercive B) {c ε K : ℝ}
    (hc : 0 < c) (hε : 0 < ε) (hBc : ∀ x, c * ‖x‖ ^ 2 ≤ B x x) {b x x' z' : ℝ → V}
    (hx : ∀ t ∈ Ici (0 : ℝ), HasDerivWithinAt x (x' t) (Ici 0) t)
    (heq : ∀ t ∈ Ici (0 : ℝ), ∀ y, ε * ⟪x' t, y⟫ = ⟪b t, y⟫ - B (x t) y)
    (hz : ∀ t ∈ Ici (0 : ℝ),
      HasDerivWithinAt (fun s => hB.solutionOfInner (b s)) (z' t) (Ici 0) t)
    (hK : ∀ t ∈ Ici (0 : ℝ), ‖z' t‖ ≤ K) {t : ℝ} (ht : 0 ≤ t) :
    ‖x t - hB.solutionOfInner (b t)‖ ≤
      Real.exp (-(c * t / ε)) * ‖x 0 - hB.solutionOfInner (b 0)‖ + ε * K / c := by
  sorry

end Response

/-! ## Layer 2: maps that commute with rotations -/

/-- The cross product of `ℝ³` on `EuclideanSpace ℝ (Fin 3)`. -/
noncomputable def cross (e v : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 (crossProduct (WithLp.ofLp e) (WithLp.ofLp v))

/-- **Linear maps of vectors that commute with the rotations about an axis** (README §2.1). -/
theorem commute_rotations_iff {e : EuclideanSpace ℝ (Fin 3)} (he : ‖e‖ = 1)
    (L : EuclideanSpace ℝ (Fin 3) →ₗ[ℝ] EuclideanSpace ℝ (Fin 3)) :
    (∀ R : EuclideanSpace ℝ (Fin 3) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 3),
        LinearMap.det (R.toLinearEquiv : EuclideanSpace ℝ (Fin 3) →ₗ[ℝ] _) = 1 → R e = e →
          ∀ v, L (R v) = R (L v)) ↔
      ∃! κ : Fin 3 → ℝ, ∀ v, L v =
        κ 0 • (⟪e, v⟫ • e) + κ 1 • (v - ⟪e, v⟫ • e) + κ 2 • cross e v := by
  sorry

-- The linear maps that commute with all rotations (README §2.1).
#check @Matrix.mem_range_scalar_of_commute_specialOrthogonalGroup

/-- The matrix `K` of the map `v ↦ e × v`. -/
def axialMatrix (e : Fin 3 → ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![0, -e 2, e 1; e 2, 0, -e 0; -e 1, e 0, 0]

/-- The part of weight `0` about the axis `e` of a symmetric trace-free matrix. -/
noncomputable def axialPart₀ (e : Fin 3 → ℝ) (W : Matrix (Fin 3) (Fin 3) ℝ) :
    Matrix (Fin 3) (Fin 3) ℝ :=
  (3 / 2 * (e ⬝ᵥ W *ᵥ e)) • (Matrix.vecMulVec e e - (1 / 3 : ℝ) • 1)

/-- The part of weight `1` about the axis `e` of a symmetric trace-free matrix. -/
def axialPart₁ (e : Fin 3 → ℝ) (W : Matrix (Fin 3) (Fin 3) ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.vecMulVec e e * W * (1 - Matrix.vecMulVec e e) +
    (1 - Matrix.vecMulVec e e) * W * Matrix.vecMulVec e e

/-- The part of weight `2` about the axis `e` of a symmetric trace-free matrix. -/
noncomputable def axialPart₂ (e : Fin 3 → ℝ) (W : Matrix (Fin 3) (Fin 3) ℝ) :
    Matrix (Fin 3) (Fin 3) ℝ :=
  (1 - Matrix.vecMulVec e e) * W * (1 - Matrix.vecMulVec e e) +
    (1 / 2 * (e ⬝ᵥ W *ᵥ e)) • (1 - Matrix.vecMulVec e e)

/-- **The five coefficients** (README §2.2). A linear map of the symmetric trace-free
matrices commutes with the rotations about an axis exactly when it is a combination of the three
weight projections and of two quarter-turns. -/
theorem commute_rotations_symm_iff {e : Fin 3 → ℝ} (he : e ⬝ᵥ e = 1)
    {S : Submodule ℝ (Matrix (Fin 3) (Fin 3) ℝ)} (hS : ∀ W, W ∈ S ↔ Wᵀ = W ∧ W.trace = 0)
    (L : S →ₗ[ℝ] S) :
    (∀ Q ∈ Matrix.specialOrthogonalGroup (Fin 3) ℝ, Q *ᵥ e = e → ∀ W W' : S,
        (W' : Matrix (Fin 3) (Fin 3) ℝ) = Q * W * Qᵀ →
          (L W' : Matrix (Fin 3) (Fin 3) ℝ) = Q * L W * Qᵀ) ↔
      ∃! η : Fin 5 → ℝ, ∀ W : S, (L W : Matrix (Fin 3) (Fin 3) ℝ) =
        η 0 • axialPart₀ e W + η 1 • axialPart₁ e W + η 2 • axialPart₂ e W +
          η 3 • (axialMatrix e * axialPart₁ e W - axialPart₁ e W * axialMatrix e) +
          η 4 • (axialMatrix e * axialPart₂ e W) := by
  sorry

/-! ## Transport tensors -/

section Transport

variable {V S : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]
  [NormedAddCommGroup S] [InnerProductSpace ℝ S] [CompleteSpace S]

/-- The transport tensor `T` of a coercive form `B` and of sources `s : S → V` (README §2.3). It is
characterized by `⟪p, T q⟫ = ⟪s p, x⟫`, with `x` the response to the source `s q`. -/
noncomputable def transportTensor {B : V →L[ℝ] V →L[ℝ] ℝ} (hB : IsCoercive B) (s : S →L[ℝ] V) :
    S →L[ℝ] S :=
  ContinuousLinearMap.adjoint s ∘L
    (hB.continuousLinearEquivOfBilin.symm : V →L[ℝ] V) ∘L s

/-- The characterization of the transport tensor (README §2.3). -/
theorem inner_transportTensor {B : V →L[ℝ] V →L[ℝ] ℝ} (hB : IsCoercive B) (s : S →L[ℝ] V)
    (p q : S) : ⟪p, transportTensor hB s q⟫ = ⟪s p, hB.solutionOfInner (s q)⟫ := by
  simp [transportTensor, ContinuousLinearMap.adjoint_inner_right, hB.solutionOfInner_def]

/-- **Equivariance** (README §2.3): an isometry of `V` that leaves the form invariant, and that the
sources intertwine with an isometry of `S`, gives a symmetry of the transport tensor. -/
theorem transportTensor_commute {B : V →L[ℝ] V →L[ℝ] ℝ} (hB : IsCoercive B) (s : S →L[ℝ] V)
    (U : V ≃ₗᵢ[ℝ] V) (g : S ≃ₗᵢ[ℝ] S) (hUB : ∀ x y, B (U x) (U y) = B x y)
    (hs : ∀ p, s (g p) = U (s p)) (p : S) :
    transportTensor hB s (g p) = g (transportTensor hB s p) := by
  have hr : hB.solutionOfInner (U (s p)) = U (hB.solutionOfInner (s p)) := by
    symm
    refine hB.eq_solutionOfInner fun v => ?_
    have h := hB.apply_solutionOfInner_eq_inner (s p) (U.symm v)
    rw [← hUB, U.apply_symm_apply] at h
    rw [h, ← U.inner_map_map, U.apply_symm_apply]
  refine ext_inner_left ℝ fun q => ?_
  rw [inner_transportTensor, hs, hr]
  have h1 : s (g.symm q) = U.symm (s q) := by
    apply U.injective
    rw [← hs, g.apply_symm_apply, U.apply_symm_apply]
  rw [← g.apply_symm_apply q, g.inner_map_map, inner_transportTensor, h1, g.apply_symm_apply,
    ← U.inner_map_map (U.symm (s q)), U.apply_symm_apply]

/-- **The three coefficients for vector sources** (README §2.3): if the forms and the sources are
symmetric under the rotations about the axis `e`, the transport tensors of `A + M`, `A - M` and `A`
have the form of §2.1. The two diagonal coefficients of `A + M` lie between zero and those of `A`,
and the reversal of `M` changes the sign of the third coefficient only. The hypothesis `hM'` follows
from `hM`; it is there to form `A + -M`. -/
theorem exists_transport_coefficients {A M : V →L[ℝ] V →L[ℝ] ℝ} (hA : IsCoercive A)
    (hAs : ∀ x y, A x y = A y x) (hM : ∀ x, M x x = 0) (hM' : ∀ x, (-M) x x = 0)
    (s : EuclideanSpace ℝ (Fin 3) →L[ℝ] V) {e : EuclideanSpace ℝ (Fin 3)} (he : ‖e‖ = 1)
    (hsymm : ∀ R : EuclideanSpace ℝ (Fin 3) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 3),
      LinearMap.det (R.toLinearEquiv : EuclideanSpace ℝ (Fin 3) →ₗ[ℝ] _) = 1 → R e = e →
        ∃ U : V ≃ₗᵢ[ℝ] V, (∀ x y, A (U x) (U y) = A x y) ∧ (∀ x y, M (U x) (U y) = M x y) ∧
          ∀ p, s (R p) = U (s p)) :
    ∃ κ₀ κ₁ κ₂ k₀ k₁ : ℝ, 0 ≤ κ₀ ∧ κ₀ ≤ k₀ ∧ 0 ≤ κ₁ ∧ κ₁ ≤ k₁ ∧
      (∀ v, transportTensor (isCoercive_add hA hM) s v =
        κ₀ • (⟪e, v⟫ • e) + κ₁ • (v - ⟪e, v⟫ • e) + κ₂ • cross e v) ∧
      (∀ v, transportTensor (isCoercive_add hA hM') s v =
        κ₀ • (⟪e, v⟫ • e) + κ₁ • (v - ⟪e, v⟫ • e) - κ₂ • cross e v) ∧
      ∀ v, transportTensor hA s v = k₀ • (⟪e, v⟫ • e) + k₁ • (v - ⟪e, v⟫ • e) := by
  sorry

end Transport

end TauCetiRoadmap.LinearResponseOfCoerciveForms
