/-
Copyright (c) 2026 Richard J. Reyes. All rights reserved.
Released under the MIT license as described in the file BlockNormEnclosures.MIT.txt.
Authors: Richard J. Reyes
-/
module

public import Mathlib

/-!
# Block enclosures of operator norms (§5.4)

This file is not the roadmap and is not exhaustive: the roadmap is `README.md`. It gives suggested
forms for the headlines of 5.4 that carry a Lean name, with their proofs from Mathlib.

* `norm_apply_le_l2_opNorm_mul_norm`: if the block sizes of `T x` are bounded by a real matrix `M`
  applied to the block sizes of `x`, then `‖T x‖ ≤ ‖M‖ ‖x‖`, with the `ℓ²` operator norm of `M`.
* `norm_le_l2_opNorm_of_piLp` and `norm_apply_le_of_starProjection`: the cases of a finite `ℓ²`
  direct sum and of a closed subspace with its orthogonal complement.
* `l2_opNorm_le_iff_posSemidef`, `l2_opNorm_fin_two_le_iff`, `l2_opNorm_fin_two_ratCast_le_iff`:
  exact tests for `‖M‖ ≤ u`, by a positive semidefinite matrix and, for `2 × 2` matrices, by three
  polynomial inequalities, which are decidable for rational data.
* `norm_mem_Icc_of_norm_sub_le` and `norm_mem_Icc_of_ratCast_blocks`: the two-sided enclosure of
  `‖T‖` from an approximation, and its form with rational certificate data.
* `isUnit_of_starProjection_blocks`: invertibility from the blocks of `1 - T`.

The `2 × 2` block bound, the scalar test, the enclosure and the soundness of the rational
certificate are adapted from Richard J. Reyes, `formal/D4Certificates/BlockEnclosure.lean`
(repository wct-pde, revision 36b03a753811f1cc080b6e8c59c523438e2ac5cf), under the MIT licence in
`BlockNormEnclosures.MIT.txt`.
-/

@[expose] public section

open scoped Matrix Matrix.Norms.L2Operator RealInnerProductSpace ComplexOrder

namespace TauCetiRoadmap.IntervalArithmeticAndVerifiedEnclosures

/-! ## Exact tests for the norm of a matrix -/

section Matrix

variable {𝕜 m n : Type*} [RCLike 𝕜] [Fintype m] [Fintype n] [DecidableEq n]

/-- The `ℓ²` operator norm is at most `u ≥ 0` exactly when `‖M x‖₂² ≤ u² ‖x‖₂²` for every `x`. -/
theorem l2_opNorm_le_iff_forall_sum_sq_le (M : Matrix m n 𝕜) {u : ℝ} (hu : 0 ≤ u) :
    ‖M‖ ≤ u ↔ ∀ x : n → 𝕜, ∑ i, ‖(M *ᵥ x) i‖ ^ 2 ≤ u ^ 2 * ∑ j, ‖x j‖ ^ 2 := by
  rw [Matrix.l2_opNorm_def, ContinuousLinearMap.opNorm_le_iff hu]
  constructor
  · intro h x
    have := pow_le_pow_left₀ (norm_nonneg _) (h (WithLp.toLp 2 x)) 2
    rw [mul_pow, EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq] at this
    simpa using this
  · intro h x
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [mul_pow, EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq]
    simpa using h x.ofLp

/-- The `ℓ²` operator norm is at most `u ≥ 0` exactly when `u² I - Mᴴ M` is positive
semidefinite. -/
theorem l2_opNorm_le_iff_posSemidef (M : Matrix m n 𝕜) {u : ℝ} (hu : 0 ≤ u) :
    ‖M‖ ≤ u ↔ (((u ^ 2 : ℝ) : 𝕜) • (1 : Matrix n n 𝕜) - Mᴴ * M).PosSemidef := by
  have key (x : n → 𝕜) : star x ⬝ᵥ ((((u ^ 2 : ℝ) : 𝕜) • (1 : Matrix n n 𝕜) - Mᴴ * M) *ᵥ x) =
      ((u ^ 2 * ∑ j, ‖x j‖ ^ 2 - ∑ i, ‖(M *ᵥ x) i‖ ^ 2 : ℝ) : 𝕜) := by
    have h1 : star x ⬝ᵥ ((Mᴴ * M) *ᵥ x) = ((∑ i, ‖(M *ᵥ x) i‖ ^ 2 : ℝ) : 𝕜) := by
      rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, ← Matrix.star_mulVec]
      simp [dotProduct, RCLike.star_def, RCLike.conj_mul]
    have h2 : star x ⬝ᵥ x = ((∑ j, ‖x j‖ ^ 2 : ℝ) : 𝕜) := by
      simp [dotProduct, RCLike.star_def, RCLike.conj_mul]
    rw [Matrix.sub_mulVec, dotProduct_sub, h1, Matrix.smul_mulVec, Matrix.one_mulVec,
      dotProduct_smul, h2, smul_eq_mul]
    push_cast
    ring
  rw [l2_opNorm_le_iff_forall_sum_sq_le M hu, Matrix.posSemidef_iff_dotProduct_mulVec]
  constructor
  · intro h
    refine ⟨?_, fun x ↦ ?_⟩
    · refine Matrix.IsHermitian.sub ?_ (Matrix.isHermitian_conjTranspose_mul_self M)
      rw [Matrix.IsHermitian, Matrix.conjTranspose_smul]
      simp
    · rw [key]
      exact_mod_cast sub_nonneg.2 (h x)
  · rintro ⟨-, h⟩ x
    have := h x
    rw [key] at this
    exact sub_nonneg.1 (by exact_mod_cast this)

/-- The three polynomial inequalities bound the quadratic form of a `2 × 2` matrix. -/
theorem sq_add_sq_le_of_fin_two {a b c d u : ℝ} (h₁ : a ^ 2 + b ^ 2 ≤ u ^ 2)
    (h₂ : c ^ 2 + d ^ 2 ≤ u ^ 2)
    (h₃ : (a * c + b * d) ^ 2 ≤ (u ^ 2 - a ^ 2 - b ^ 2) * (u ^ 2 - c ^ 2 - d ^ 2)) (s t : ℝ) :
    (a * s + c * t) ^ 2 + (b * s + d * t) ^ 2 ≤ u ^ 2 * (s ^ 2 + t ^ 2) := by
  set α := u ^ 2 - a ^ 2 - b ^ 2 with hα
  set γ := u ^ 2 - c ^ 2 - d ^ 2 with hγ
  set β := a * c + b * d with hβ
  have hα0 : 0 ≤ α := by linarith
  have hγ0 : 0 ≤ γ := by linarith
  have h : 2 * (β * s * t) ≤ α * s ^ 2 + γ * t ^ 2 := by
    refine two_mul_le_add_of_sq_le_mul (by positivity) (by positivity) ?_
    calc (β * s * t) ^ 2 = β ^ 2 * (s * t) ^ 2 := by ring
      _ ≤ α * γ * (s * t) ^ 2 := mul_le_mul_of_nonneg_right h₃ (sq_nonneg _)
      _ = α * s ^ 2 * (γ * t ^ 2) := by ring
  simp only [hα, hγ, hβ] at h
  linarith

/-- **The exact `2 × 2` test.** For `u ≥ 0` the `ℓ²` operator norm of the matrix with rows
`(a, c)` and `(b, d)` is at most `u` exactly when both columns have norm at most `u` and the
determinant of `u² I - Mᵀ M` is nonnegative. -/
theorem l2_opNorm_fin_two_le_iff {a b c d u : ℝ} (hu : 0 ≤ u) :
    ‖(!![a, c; b, d] : Matrix (Fin 2) (Fin 2) ℝ)‖ ≤ u ↔
      a ^ 2 + b ^ 2 ≤ u ^ 2 ∧ c ^ 2 + d ^ 2 ≤ u ^ 2 ∧
        (a * c + b * d) ^ 2 ≤ (u ^ 2 - a ^ 2 - b ^ 2) * (u ^ 2 - c ^ 2 - d ^ 2) := by
  rw [l2_opNorm_le_iff_forall_sum_sq_le _ hu]
  have key : (∀ x : Fin 2 → ℝ, ∑ i, ‖((!![a, c; b, d] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ x) i‖ ^ 2 ≤
      u ^ 2 * ∑ j, ‖x j‖ ^ 2) ↔
      ∀ s t : ℝ, (a * s + c * t) ^ 2 + (b * s + d * t) ^ 2 ≤ u ^ 2 * (s ^ 2 + t ^ 2) := by
    constructor
    · intro h s t
      simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two] using h ![s, t]
    · intro h x
      simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two] using h (x 0) (x 1)
  rw [key]
  refine ⟨fun h ↦ ?_, fun h ↦ sq_add_sq_le_of_fin_two h.1 h.2.1 h.2.2⟩
  have h₁ : a ^ 2 + b ^ 2 ≤ u ^ 2 := by simpa using h 1 0
  have h₂ : c ^ 2 + d ^ 2 ≤ u ^ 2 := by simpa using h 0 1
  refine ⟨h₁, h₂, ?_⟩
  have := discrim_le_zero (a := u ^ 2 - a ^ 2 - b ^ 2) (b := -2 * (a * c + b * d))
    (c := u ^ 2 - c ^ 2 - d ^ 2) fun s ↦ by nlinarith [h s 1]
  rw [discrim] at this
  nlinarith [this]

/-- The test for rational data: the inequalities are decided in `ℚ`, and they fail exactly when
`u` is not an upper bound. -/
theorem l2_opNorm_fin_two_ratCast_le_iff {a b c d u : ℚ} (hu : 0 ≤ u) :
    ‖(!![(a : ℝ), (c : ℝ); (b : ℝ), (d : ℝ)] : Matrix (Fin 2) (Fin 2) ℝ)‖ ≤ (u : ℝ) ↔
      a ^ 2 + b ^ 2 ≤ u ^ 2 ∧ c ^ 2 + d ^ 2 ≤ u ^ 2 ∧
        (a * c + b * d) ^ 2 ≤ (u ^ 2 - a ^ 2 - b ^ 2) * (u ^ 2 - c ^ 2 - d ^ 2) := by
  rw [l2_opNorm_fin_two_le_iff (by exact_mod_cast hu)]
  norm_cast

end Matrix

/-! ## Block bounds -/

/-- **The block bound.** Let the squared norms of `X` and `Y` be sums of squared block sizes, and
let `M` majorize the blocks of a map `T`. Then `‖T x‖ ≤ ‖M‖ ‖x‖` for the `ℓ²` operator norm
of `M`. -/
theorem norm_apply_le_l2_opNorm_mul_norm {ι κ X Y : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [Norm X] [Norm Y] (hX0 : ∀ x : X, 0 ≤ ‖x‖) (p : ι → X → ℝ) (q : κ → Y → ℝ)
    (hp : ∀ x, ‖x‖ ^ 2 = ∑ i, p i x ^ 2) (hq : ∀ y, ‖y‖ ^ 2 = ∑ k, q k y ^ 2)
    (hq0 : ∀ k y, 0 ≤ q k y) (T : X → Y) (M : Matrix κ ι ℝ)
    (hT : ∀ x k, q k (T x) ≤ ∑ i, M k i * p i x) (x : X) : ‖T x‖ ≤ ‖M‖ * ‖x‖ := by
  refine le_of_sq_le_sq ?_ (mul_nonneg (norm_nonneg _) (hX0 x))
  rw [hq, mul_pow, hp]
  have := (l2_opNorm_le_iff_forall_sum_sq_le M (norm_nonneg M)).1 le_rfl fun i ↦ p i x
  simp only [Real.norm_eq_abs, sq_abs] at this
  refine le_trans (Finset.sum_le_sum fun k _ ↦ ?_) this
  exact pow_le_pow_left₀ (hq0 k _) (hT x k) 2

section Normed

variable {𝕜 : Type*} [RCLike 𝕜]

/-- The block bound for a finite `ℓ²` direct sum of normed spaces: the norm of `T` is at most the
`ℓ²` operator norm of a matrix that majorizes the norms of its blocks. -/
theorem norm_le_l2_opNorm_of_piLp {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
    {V : ι → Type*} {W : κ → Type*} [∀ i, NormedAddCommGroup (V i)] [∀ i, NormedSpace 𝕜 (V i)]
    [∀ k, NormedAddCommGroup (W k)] [∀ k, NormedSpace 𝕜 (W k)]
    (T : PiLp 2 V →L[𝕜] PiLp 2 W) (M : Matrix κ ι ℝ)
    (hT : ∀ k i (v : V i), ‖T (WithLp.toLp 2 (Pi.single i v)) k‖ ≤ M k i * ‖v‖) :
    ‖T‖ ≤ ‖M‖ := by
  refine T.opNorm_le_bound (norm_nonneg _) ?_
  refine norm_apply_le_l2_opNorm_mul_norm norm_nonneg (fun i x ↦ ‖x i‖) (fun k y ↦ ‖y k‖)
    (PiLp.norm_sq_eq_of_L2 _) (PiLp.norm_sq_eq_of_L2 _) (fun _ _ ↦ norm_nonneg _) T M fun x k ↦ ?_
  have hx : x = ∑ i, WithLp.toLp 2 (Pi.single i (x i)) := by
    ext j
    simp [WithLp.ofLp_sum, Finset.sum_apply, Finset.sum_pi_single]
  have : T x k = ∑ i, T (WithLp.toLp 2 (Pi.single i (x i))) k := by
    conv_lhs => rw [hx, map_sum]
    simp [WithLp.ofLp_sum, Finset.sum_apply]
  rw [this]
  exact (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ ↦ hT k i _)

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [NormedAddCommGroup F]
  [InnerProductSpace 𝕜 F]

/-- The block bound for a subspace with an orthogonal projection on each side, with the four
blocks bounded pointwise. The complements may be infinite dimensional. -/
theorem norm_apply_le_of_starProjection (K : Submodule 𝕜 E) [K.HasOrthogonalProjection]
    (L : Submodule 𝕜 F) [L.HasOrthogonalProjection] (T : E →ₗ[𝕜] F) {a b c d : ℝ}
    (h₁₁ : ∀ x ∈ K, ‖L.starProjection (T x)‖ ≤ a * ‖x‖)
    (h₂₁ : ∀ x ∈ K, ‖Lᗮ.starProjection (T x)‖ ≤ b * ‖x‖)
    (h₁₂ : ∀ x ∈ Kᗮ, ‖L.starProjection (T x)‖ ≤ c * ‖x‖)
    (h₂₂ : ∀ x ∈ Kᗮ, ‖Lᗮ.starProjection (T x)‖ ≤ d * ‖x‖) (x : E) :
    ‖T x‖ ≤ ‖(!![a, c; b, d] : Matrix (Fin 2) (Fin 2) ℝ)‖ * ‖x‖ := by
  refine norm_apply_le_l2_opNorm_mul_norm norm_nonneg
    ![fun x ↦ ‖K.starProjection x‖, fun x ↦ ‖Kᗮ.starProjection x‖]
    ![fun y ↦ ‖L.starProjection y‖, fun y ↦ ‖Lᗮ.starProjection y‖]
    (fun x ↦ by simpa using K.norm_sq_eq_add_norm_sq_starProjection x)
    (fun y ↦ by simpa using L.norm_sq_eq_add_norm_sq_starProjection y)
    (fun k y ↦ by fin_cases k <;> exact norm_nonneg _) T _ (fun x k ↦ ?_) x
  have hx : T x = T (K.starProjection x) + T (Kᗮ.starProjection x) := by
    rw [← map_add, K.starProjection_add_starProjection_orthogonal]
  have hK := K.starProjection_apply_mem x
  have hK' := Kᗮ.starProjection_apply_mem x
  fin_cases k
  · have := norm_add_le (L.starProjection (T (K.starProjection x)))
      (L.starProjection (T (Kᗮ.starProjection x)))
    rw [← map_add, ← hx] at this
    simpa [Fin.sum_univ_two] using this.trans (add_le_add (h₁₁ _ hK) (h₁₂ _ hK'))
  · have := norm_add_le (Lᗮ.starProjection (T (K.starProjection x)))
      (Lᗮ.starProjection (T (Kᗮ.starProjection x)))
    rw [← map_add, ← hx] at this
    simpa [Fin.sum_univ_two] using this.trans (add_le_add (h₂₁ _ hK) (h₂₂ _ hK'))

end Normed

/-! ## Enclosures -/

/-- **Two-sided enclosure.** An upper bound for an approximation `S`, a nonzero test vector and a
bound for `‖T - S‖` enclose `‖T‖`. -/
theorem norm_mem_Icc_of_norm_sub_le {𝕜 E F : Type*} [NontriviallyNormedField 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [SeminormedAddCommGroup F] [NormedSpace 𝕜 F]
    {T S : E →L[𝕜] F} {l u ε : ℝ} (hS : ‖S‖ ≤ u) (hTS : ‖T - S‖ ≤ ε) {x : E} (hx : x ≠ 0)
    (hl : l * ‖x‖ ≤ ‖S x‖) : ‖T‖ ∈ Set.Icc (l - ε) (u + ε) := by
  have hlS : l ≤ ‖S‖ := le_of_mul_le_mul_right (hl.trans (S.le_opNorm x)) (norm_pos_iff.2 hx)
  have := abs_le.1 ((abs_norm_sub_norm_le T S).trans hTS)
  exact ⟨by linarith, by linarith⟩

variable {𝕜 : Type*} [RCLike 𝕜] {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]

/-- **Soundness of a rational certificate.** Rational bounds for the four blocks of an
approximation `S`, a rational `u` that passes the exact test, a rational lower bound at a test
vector and a rational bound for `‖T - S‖` enclose `‖T‖` in an interval of width at most `w`. -/
theorem norm_mem_Icc_of_ratCast_blocks (K : Submodule 𝕜 E) [K.HasOrthogonalProjection]
    (L : Submodule 𝕜 F) [L.HasOrthogonalProjection] {T S : E →L[𝕜] F} {a b c d u l ε w : ℚ}
    (hu : 0 ≤ u)
    (htest : a ^ 2 + b ^ 2 ≤ u ^ 2 ∧ c ^ 2 + d ^ 2 ≤ u ^ 2 ∧
      (a * c + b * d) ^ 2 ≤ (u ^ 2 - a ^ 2 - b ^ 2) * (u ^ 2 - c ^ 2 - d ^ 2))
    (hw : u - l + 2 * ε ≤ w)
    (h₁₁ : ∀ x ∈ K, ‖L.starProjection (S x)‖ ≤ a * ‖x‖)
    (h₂₁ : ∀ x ∈ K, ‖Lᗮ.starProjection (S x)‖ ≤ b * ‖x‖)
    (h₁₂ : ∀ x ∈ Kᗮ, ‖L.starProjection (S x)‖ ≤ c * ‖x‖)
    (h₂₂ : ∀ x ∈ Kᗮ, ‖Lᗮ.starProjection (S x)‖ ≤ d * ‖x‖)
    (hTS : ‖T - S‖ ≤ ε) {x : E} (hx : x ≠ 0) (hl : l * ‖x‖ ≤ ‖S x‖) :
    ‖T‖ ∈ Set.Icc ((l : ℝ) - ε) (u + ε) ∧ ((u : ℝ) + ε) - (l - ε) ≤ w := by
  have hS : ‖S‖ ≤ u := S.opNorm_le_bound (by exact_mod_cast hu) fun y ↦
    (norm_apply_le_of_starProjection K L (S : E →ₗ[𝕜] F) h₁₁ h₂₁ h₁₂ h₂₂ y).trans
      (mul_le_mul_of_nonneg_right ((l2_opNorm_fin_two_ratCast_le_iff hu).2 htest) (norm_nonneg y))
  refine ⟨norm_mem_Icc_of_norm_sub_le hS hTS hx hl, ?_⟩
  have : (u : ℝ) - l + 2 * ε ≤ w := by exact_mod_cast hw
  linarith

/-- **Invertibility from blocks.** If the four blocks of `1 - T` are bounded by a `2 × 2` matrix of
norm at most `u < 1`, then `T` is invertible and `(1 - u) ‖x‖ ≤ ‖T x‖`. -/
theorem isUnit_of_starProjection_blocks [CompleteSpace E] (K : Submodule 𝕜 E)
    [K.HasOrthogonalProjection] (T : E →L[𝕜] E) {a b c d u : ℝ} (hu : u < 1)
    (hM : ‖(!![a, c; b, d] : Matrix (Fin 2) (Fin 2) ℝ)‖ ≤ u)
    (h₁₁ : ∀ x ∈ K, ‖K.starProjection (x - T x)‖ ≤ a * ‖x‖)
    (h₂₁ : ∀ x ∈ K, ‖Kᗮ.starProjection (x - T x)‖ ≤ b * ‖x‖)
    (h₁₂ : ∀ x ∈ Kᗮ, ‖K.starProjection (x - T x)‖ ≤ c * ‖x‖)
    (h₂₂ : ∀ x ∈ Kᗮ, ‖Kᗮ.starProjection (x - T x)‖ ≤ d * ‖x‖) :
    IsUnit T ∧ ∀ x, (1 - u) * ‖x‖ ≤ ‖T x‖ := by
  have hb (x : E) : ‖x - T x‖ ≤ u * ‖x‖ :=
    (norm_apply_le_of_starProjection K K ((1 - T : E →L[𝕜] E) : E →ₗ[𝕜] E) h₁₁ h₂₁ h₁₂ h₂₂ x).trans
      (mul_le_mul_of_nonneg_right hM (norm_nonneg x))
  have hn : ‖1 - T‖ < 1 :=
    ((1 - T).opNorm_le_bound ((norm_nonneg _).trans hM) hb).trans_lt hu
  refine ⟨by simpa using isUnit_one_sub_of_norm_lt_one hn, fun x ↦ ?_⟩
  have := norm_sub_norm_le x (T x)
  linarith [hb x]

/-! ## Checks -/

/-- The all-ones matrix has norm `2`: the test accepts `u = 2` and rejects every smaller `u`. -/
example : ‖(!![1, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ)‖ = 2 := by
  refine le_antisymm ((l2_opNorm_fin_two_le_iff (by norm_num)).2 (by norm_num)) ?_
  by_contra! h
  obtain ⟨h₁, -, h₃⟩ := (l2_opNorm_fin_two_le_iff (norm_nonneg _)).1
    (le_refl ‖(!![1, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ)‖)
  set u := ‖(!![1, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ)‖
  have h0 : 0 ≤ u := norm_nonneg _
  have : u ^ 2 < 4 := by nlinarith
  nlinarith

/-- A rational certificate with coupling: the test is decided by the kernel. -/
example : ((1 : ℚ) ^ 2 + (1 / 10) ^ 2 ≤ (102 / 100) ^ 2 ∧
    (1 / 10 : ℚ) ^ 2 + (1 / 2) ^ 2 ≤ (102 / 100) ^ 2 ∧
    (1 * (1 / 10) + 1 / 10 * (1 / 2) : ℚ) ^ 2 ≤ ((102 / 100) ^ 2 - 1 ^ 2 - (1 / 10) ^ 2) *
      ((102 / 100) ^ 2 - (1 / 10) ^ 2 - (1 / 2) ^ 2)) := by decide +kernel

end TauCetiRoadmap.IntervalArithmeticAndVerifiedEnclosures
