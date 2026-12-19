module

public import Mathlib

/-!
# Uncertainty matrices of a state on a `*`-algebra: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
definitions and targets against Mathlib alone, with proofs left as `sorry`.
-/

@[expose] public section

namespace TauCetiRoadmap.StateDimensionalUncertaintyOnStarAlgebras

open scoped ComplexOrder Kronecker MatrixOrder
open Matrix

/-! ## Layer 1: A matrix lemma -/

/-- `README.md`, Layer 1, `1.1`: if `S + i W` is positive semidefinite with `S`, `W` real, then
`|det W| ≤ det S`. -/
theorem abs_det_le_det_of_posSemidef {n : Type*} [Fintype n] [DecidableEq n]
    {S W : Matrix n n ℝ}
    (h : (S.map ((↑) : ℝ → ℂ) + Complex.I • W.map ((↑) : ℝ → ℂ)).PosSemidef) :
    |W.det| ≤ S.det := by
  sorry

/-! ## Layer 2: Fluctuations, covariance matrix and bracket matrix of a state -/

section Star

variable {A : Type*} [Ring A] [PartialOrder A] [StarRing A] [StarOrderedRing A] [Algebra ℂ A]
  [StarModule ℂ A]

/-- The fluctuation `x - ω x • 1` of `x` in the state `ω`. -/
def fluctuation (ω : A →ₚ[ℂ] ℂ) (x : A) : A := x - ω x • 1

/-- The real part of `ω (star (fluctuation a) * fluctuation b)`, as a matrix over `ι × ι`. -/
noncomputable def covarianceMatrix {ι : Type*} (ω : A →ₚ[ℂ] ℂ) (a : ι → A) : Matrix ι ι ℝ :=
  Matrix.of fun i j => (ω (star (fluctuation ω (a i)) * fluctuation ω (a j))).re

/-- The imaginary part of `ω (star (fluctuation a) * fluctuation b)`, as a matrix over `ι × ι`. -/
noncomputable def bracketMatrix {ι : Type*} (ω : A →ₚ[ℂ] ℂ) (a : ι → A) : Matrix ι ι ℝ :=
  Matrix.of fun i j => (ω (star (fluctuation ω (a i)) * fluctuation ω (a j))).im

/-- `README.md`, Layer 2, `2.1`: the matrix `Σ + i Ω` is positive semidefinite. -/
theorem posSemidef_covarianceMatrix_add_bracketMatrix {ι : Type*} [Fintype ι]
    {ω : A →ₚ[ℂ] ℂ} (hω : ω 1 = 1) (a : ι → A) :
    ((covarianceMatrix ω a).map ((↑) : ℝ → ℂ) +
      Complex.I • (bracketMatrix ω a).map ((↑) : ℝ → ℂ)).PosSemidef := by
  sorry

/-- `README.md`, Layer 2, `2.2`: Robertson's relation `|det Ω| ≤ det Σ` for any finite family of
self-adjoint elements. -/
theorem abs_det_bracketMatrix_le_det_covarianceMatrix {ι : Type*} [Fintype ι] [DecidableEq ι]
    {ω : A →ₚ[ℂ] ℂ} (hω : ω 1 = 1) {a : ι → A} (ha : ∀ i, IsSelfAdjoint (a i)) :
    |(bracketMatrix ω a).det| ≤ (covarianceMatrix ω a).det := by
  sorry

/-- `README.md`, Layer 2, `2.3`: for two self-adjoint elements, `Σ_ab² + Ω_ab² ≤ Σ_aa Σ_bb`. -/
theorem covariance_sq_add_bracket_sq_le {ω : A →ₚ[ℂ] ℂ} (hω : ω 1 = 1) {a b : A}
    (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b) :
    (covarianceMatrix ω ![a, b] 0 1) ^ 2 + (bracketMatrix ω ![a, b] 0 1) ^ 2 ≤
      covarianceMatrix ω ![a, b] 0 0 * covarianceMatrix ω ![a, b] 1 1 := by
  sorry

end Star

/-! ## Layer 3: Invariance under a symmetry and Schur's lemma -/

section Schur

variable {A : Type*} [Ring A] [PartialOrder A] [StarRing A] [StarOrderedRing A] [Algebra ℂ A]
  [StarModule ℂ A]
  {Γ : Type*} [Group Γ]

/-- `README.md`, Layer 3, `3.2`: elements transforming under different unitary characters of a
group fixing the state have covariance form zero. -/
theorem covariance_eq_zero_of_character {ω : A →ₚ[ℂ] ℂ} (hω : ω 1 = 1)
    (α : Γ → A ≃⋆ₐ[ℂ] A) (hα : ∀ g x, ω (α g x) = ω x) {a b : A} {χ χ' : Γ → ℂ}
    (hχ : ∀ g, ‖χ g‖ = 1) (ha : ∀ g, α g a = χ g • a) (hb : ∀ g, α g b = χ' g • b)
    (hne : χ ≠ χ') :
    ω (star (fluctuation ω a) * fluctuation ω b) = 0 := by
  sorry

/-- `README.md`, Layer 3, `3.3`: **Schur's lemma for covariances.** Two finite families
transforming under inequivalent irreducible unitary representations of a group fixing the state
have covariance form zero. -/
theorem covariance_eq_zero_of_irreducible {ω : A →ₚ[ℂ] ℂ} (hω : ω 1 = 1)
    (α : Γ → A ≃⋆ₐ[ℂ] A) (hα : ∀ g x, ω (α g x) = ω x)
    {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (ρ : Representation ℂ Γ (ι → ℂ)) (π : Representation ℂ Γ (κ → ℂ))
    [ρ.IsIrreducible] [π.IsIrreducible] [IsEmpty (π.Equiv ρ)]
    (hρ : ∀ g, LinearMap.toMatrix' (ρ g) ∈ Matrix.unitaryGroup ι ℂ)
    {a : ι → A} {b : κ → A}
    (ha : ∀ g i, α g (a i) = ∑ j, LinearMap.toMatrix' (ρ g) j i • a j)
    (hb : ∀ g k, α g (b k) = ∑ l, LinearMap.toMatrix' (π g) l k • b l) (i : ι) (k : κ) :
    ω (star (fluctuation ω (a i)) * fluctuation ω (b k)) = 0 := by
  sorry

end Schur

/-! ## Layer 4: Matrices of size `d` -/

/-- The algebra `M_d(ℂ)`. -/
abbrev MatAlg (d : ℕ) := Matrix (Fin d) (Fin d) ℂ

/-- `README.md`, Layer 4, `4.1`: a linear functional on `M_d(ℂ)` is nonnegative on positive
semidefinite matrices with value `1` at `1` exactly when it is `x ↦ trace (D * x)` with `D` positive
semidefinite of trace `1`. -/
theorem nonneg_and_map_one_iff_exists_density (d : ℕ) (ω : MatAlg d →ₗ[ℂ] ℂ) :
    ((∀ x : MatAlg d, 0 ≤ x → 0 ≤ ω x) ∧ ω 1 = 1) ↔
      ∃ D : MatAlg d, D.PosSemidef ∧ D.trace = 1 ∧ ∀ x, ω x = (D * x).trace := by
  sorry

/-! ## Layer 5: The cube `d × d × d` -/

/-- The index set of the cube. -/
abbrev Cube (d : ℕ) := Fin d × Fin d × Fin d

/-- `x ↦ x ⊗ 1 ⊗ 1` on the first factor. -/
def alongX {d : ℕ} (x : MatAlg d) : Matrix (Cube d) (Cube d) ℂ :=
  x ⊗ₖ ((1 : MatAlg d) ⊗ₖ (1 : MatAlg d))

/-- `x ↦ 1 ⊗ x ⊗ 1` on the second factor. -/
def alongY {d : ℕ} (x : MatAlg d) : Matrix (Cube d) (Cube d) ℂ :=
  (1 : MatAlg d) ⊗ₖ (x ⊗ₖ (1 : MatAlg d))

/-- `x ↦ 1 ⊗ 1 ⊗ x` on the third factor. -/
def alongZ {d : ℕ} (x : MatAlg d) : Matrix (Cube d) (Cube d) ℂ :=
  (1 : MatAlg d) ⊗ₖ ((1 : MatAlg d) ⊗ₖ x)

/-- `README.md`, Layer 5, `5.1`: elements on different factors commute. -/
theorem alongX_comm_alongY {d : ℕ} (x y : MatAlg d) : Commute (alongX x) (alongY y) := by
  sorry

/-- `README.md`, Layer 5, `5.1`: elements on different factors commute. -/
theorem alongX_comm_alongZ {d : ℕ} (x y : MatAlg d) : Commute (alongX x) (alongZ y) := by
  sorry

/-- `README.md`, Layer 5, `5.1`: elements on different factors commute. -/
theorem alongY_comm_alongZ {d : ℕ} (x y : MatAlg d) : Commute (alongY x) (alongZ y) := by
  sorry

/-- `README.md`, Layer 5, `5.2`: the six elements `(p, q)` on each of the three factors. -/
def sixElements {d : ℕ} (p q : MatAlg d) : Fin 3 × Fin 2 → Matrix (Cube d) (Cube d) ℂ :=
  fun i => match i with
    | (0, 0) => alongX p | (0, 1) => alongX q
    | (1, 0) => alongY p | (1, 1) => alongY q
    | (2, 0) => alongZ p | (2, 1) => alongZ q

/-- `README.md`, Layer 5, `5.2`: in every state of the cube, `Ω` of the six elements is block
diagonal and `|det Ω|` is the product of the three squared `2 × 2` brackets. -/
theorem det_bracketMatrix_sixElements {d : ℕ} {ω : Matrix (Cube d) (Cube d) ℂ →ₚ[ℂ] ℂ}
    (hω : ω 1 = 1) {p q : MatAlg d} (hp : p.IsHermitian) (hq : q.IsHermitian) :
    |(bracketMatrix ω (sixElements p q)).det| =
      ∏ i : Fin 3, (bracketMatrix ω (sixElements p q) (i, 0) (i, 1)) ^ 2 := by
  sorry

/-- Conjugation of the cube by `U₁ ⊗ U₂ ⊗ U₃`, with `U₁` on the first factor, `U₂` on the second
and `U₃` on the third. -/
def cubeConj {d : ℕ} (U₁ U₂ U₃ : Matrix.unitaryGroup (Fin d) ℂ)
    (x : Matrix (Cube d) (Cube d) ℂ) : Matrix (Cube d) (Cube d) ℂ :=
  (alongX (U₁ : MatAlg d) * alongY (U₂ : MatAlg d) * alongZ (U₃ : MatAlg d)) * x *
    star (alongX (U₁ : MatAlg d) * alongY (U₂ : MatAlg d) * alongZ (U₃ : MatAlg d))

/-- `README.md`, Layer 5, `5.3`: **Schur's lemma on three factors.** Let `G₁ × G₂ × G₃` act on the
cube by `cubeConj` through unitary representations `U₁`, `U₂`, `U₃`, and fix the state. A family
along the first factor transforming under an irreducible unitary representation `ρ` of `G₁`, and a
family along the second factor transforming under an irreducible unitary representation `π` of
`G₂`, not both trivial, have covariance form zero. -/
theorem covariance_eq_zero_alongX_alongY {d : ℕ}
    {ω : Matrix (Cube d) (Cube d) ℂ →ₚ[ℂ] ℂ} (hω : ω 1 = 1)
    {G₁ G₂ G₃ : Type*} [Group G₁] [Group G₂] [Group G₃]
    (U₁ : G₁ →* Matrix.unitaryGroup (Fin d) ℂ) (U₂ : G₂ →* Matrix.unitaryGroup (Fin d) ℂ)
    (U₃ : G₃ →* Matrix.unitaryGroup (Fin d) ℂ)
    (hinv : ∀ (g₁ : G₁) (g₂ : G₂) (g₃ : G₃) x,
      ω (cubeConj (U₁ g₁) (U₂ g₂) (U₃ g₃) x) = ω x)
    {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (ρ : Representation ℂ G₁ (ι → ℂ)) (π : Representation ℂ G₂ (κ → ℂ))
    [ρ.IsIrreducible] [π.IsIrreducible]
    (hρ : ∀ g, LinearMap.toMatrix' (ρ g) ∈ Matrix.unitaryGroup ι ℂ)
    (hπ : ∀ g, LinearMap.toMatrix' (π g) ∈ Matrix.unitaryGroup κ ℂ)
    (hnt : (∃ g, ρ g ≠ 1) ∨ (∃ g, π g ≠ 1))
    {a : ι → MatAlg d} {b : κ → MatAlg d}
    (ha : ∀ g₁ i, cubeConj (U₁ g₁) 1 1 (alongX (a i)) =
      ∑ j, LinearMap.toMatrix' (ρ g₁) j i • alongX (a j))
    (hb : ∀ g₂ k, cubeConj 1 (U₂ g₂) 1 (alongY (b k)) =
      ∑ l, LinearMap.toMatrix' (π g₂) l k • alongY (b l)) (i : ι) (k : κ) :
    ω (star (fluctuation ω (alongX (a i))) * fluctuation ω (alongY (b k))) = 0 := by
  sorry

/-! ## Layer 6: The path on `d` points -/

section Path

open Filter Topology

/-- `README.md`, Layer 6: the adjacency matrix of the path on `d` points divided by its largest
eigenvalue `2 cos (π / (d + 1))`. -/
noncomputable def pathAdjNormalized (d : ℕ) : MatAlg d :=
  ((2 * Real.cos (Real.pi / (d + 1)))⁻¹ • (SimpleGraph.pathGraph d).adjMatrix ℝ).map
    ((↑) : ℝ → ℂ)

/-- `README.md`, Layer 6: the diagonal matrix of the `d` equally spaced points
`p_j = (2 j - (d + 1)) / (d - 1)`, `j = 1, …, d`, of `[-1, 1]`. -/
noncomputable def pathRamp (d : ℕ) : MatAlg d :=
  Matrix.diagonal fun j => (((2 * ((j : ℝ) + 1) - (d + 1)) / (d - 1) : ℝ) : ℂ)

/-- `README.md`, Layer 6: the vector `ψ_d (j) = (-i) ^ (j - 1) √(2 / (d + 1)) sin (j π / (d + 1))`,
`j = 1, …, d`. -/
noncomputable def pathSineVector (d : ℕ) : Fin d → ℂ := fun j =>
  (-Complex.I) ^ (j : ℕ) *
    ((Real.sqrt (2 / (d + 1)) * Real.sin (((j : ℝ) + 1) * Real.pi / (d + 1)) : ℝ) : ℂ)

/-- `README.md`, Layer 6: the closed form
`R(d)² = 2 (d - 1) / ((d + 1) cos² θ) · (((d + 1)² + 2) / 6 · sin² θ - 1)`, `θ = π / (d + 1)`. -/
noncomputable def pathRatioSq (d : ℕ) : ℝ :=
  2 * ((d : ℝ) - 1) / (((d : ℝ) + 1) * Real.cos (Real.pi / (d + 1)) ^ 2) *
    ((((d : ℝ) + 1) ^ 2 + 2) / 6 * Real.sin (Real.pi / (d + 1)) ^ 2 - 1)

/-- `README.md`, Layer 6, `6.1`: Riemann sums over the spectrum `2 cos (k π / (d + 1))`,
`k = 1, …, d`, of the adjacency matrix of the path. -/
theorem tendsto_sum_cos_pathSpectrum {g : ℝ → ℝ} (hg : Continuous g) :
    Tendsto (fun d : ℕ => (1 / (d : ℝ)) *
        ∑ k : Fin d, g (2 * Real.cos (((k : ℝ) + 1) * Real.pi / (d + 1)))) atTop
      (𝓝 ((1 / Real.pi) * ∫ x in (0 : ℝ)..Real.pi, g (2 * Real.cos x))) := by
  sorry

/-- `README.md`, Layer 6, `6.2`: the commutator `[T_d, P_d]` is tridiagonal, antisymmetric and
Toeplitz. -/
theorem pathAdjNormalized_commutator_apply (d : ℕ) (hd : 2 ≤ d) (i j : Fin d) :
    (pathAdjNormalized d * pathRamp d - pathRamp d * pathAdjNormalized d) i j =
      if (SimpleGraph.pathGraph d).Adj i j then
        (((if i < j then (1 : ℝ) else -1) *
          (2 / (((d : ℝ) - 1) * (2 * Real.cos (Real.pi / (d + 1))))) : ℝ) : ℂ)
      else 0 := by
  sorry

/-- `README.md`, Layer 6, `6.3`: `ψ_d` is a unit eigenvector of `i [T_d, P_d]` for its largest
eigenvalue `2 / (d - 1)`. -/
theorem pathSineVector_eigenvector (d : ℕ) (hd : 2 ≤ d) :
    star (pathSineVector d) ⬝ᵥ pathSineVector d = 1 ∧
      (Complex.I • (pathAdjNormalized d * pathRamp d - pathRamp d * pathAdjNormalized d)) *ᵥ
        pathSineVector d = ((2 / ((d : ℝ) - 1) : ℝ) : ℂ) • pathSineVector d := by
  sorry

/-- `README.md`, Layer 6, `6.4`: the covariance and bracket matrices of `(P_d, T_d)` in the
vector state of `ψ_d`. -/
theorem covarianceMatrix_pathSineVector (d : ℕ) (hd : 2 ≤ d) {ω : MatAlg d →ₚ[ℂ] ℂ}
    (hω : ∀ x, ω x = star (pathSineVector d) ⬝ᵥ x *ᵥ pathSineVector d) :
    covarianceMatrix ω ![pathRamp d, pathAdjNormalized d] 0 1 = 0 ∧
      bracketMatrix ω ![pathRamp d, pathAdjNormalized d] 0 1 = 1 / ((d : ℝ) - 1) ∧
      covarianceMatrix ω ![pathRamp d, pathAdjNormalized d] 1 1 =
        ((d : ℝ) - 1) * Real.tan (Real.pi / (d + 1)) ^ 2 / (d + 1) ∧
      ((d : ℝ) - 1) ^ 2 * covarianceMatrix ω ![pathRamp d, pathAdjNormalized d] 0 0 *
        covarianceMatrix ω ![pathRamp d, pathAdjNormalized d] 1 1 = pathRatioSq d := by
  sorry

/-- `README.md`, Layer 6, `6.5` (Niven): `R(d)² = 1` exactly for `d = 2` and `d = 3`. -/
theorem pathRatioSq_eq_one_iff (d : ℕ) (hd : 2 ≤ d) : pathRatioSq d = 1 ↔ d = 2 ∨ d = 3 := by
  sorry

/-- `README.md`, Layer 6, `6.5`: `1 < R(d)²` for `d ≥ 4`. -/
theorem one_lt_pathRatioSq (d : ℕ) (hd : 4 ≤ d) : 1 < pathRatioSq d := by
  sorry

/-- `README.md`, Layer 6, `6.6`: `R(d)²` is strictly increasing from `d = 3`. -/
theorem pathRatioSq_strictMonoOn : StrictMonoOn pathRatioSq {d : ℕ | 3 ≤ d} := by
  sorry

/-- `README.md`, Layer 6, `6.6`: `R(d)² → π² / 3 - 2`. -/
theorem tendsto_pathRatioSq : Tendsto pathRatioSq atTop (𝓝 (Real.pi ^ 2 / 3 - 2)) := by
  sorry

/-- `README.md`, Layer 6, `6.7`: off the spectrum the characteristic polynomial of the path is
hyperbolic, `det (2 cosh φ • 1 - A_d) = sinh ((d + 1) φ) / sinh φ`. -/
theorem det_two_cosh_smul_one_sub_adjMatrix_pathGraph (d : ℕ) {φ : ℂ}
    (hφ : Complex.sinh φ ≠ 0) :
    ((2 * Complex.cosh φ) • (1 : MatAlg d) -
        ((SimpleGraph.pathGraph d).adjMatrix ℝ).map ((↑) : ℝ → ℂ)).det =
      Complex.sinh (((d : ℂ) + 1) * φ) / Complex.sinh φ := by
  sorry

/-- `README.md`, Layer 6, `6.7`: the zeros of `sinh ((d + 1) φ)` are the integer multiples of the
imaginary antiperiod `(π / (d + 1)) i`. -/
theorem sinh_mul_eq_zero_iff (d : ℕ) (φ : ℂ) :
    Complex.sinh (((d : ℂ) + 1) * φ) = 0 ↔
      ∃ k : ℤ, φ = k * ((Real.pi / (d + 1) : ℝ) * Complex.I) := by
  sorry

/-- `README.md`, Layer 6, `6.7`: the positive imaginary periods of `τ ↦ cosh ((d + 1) τ)` are the
positive multiples of `(2 π / (d + 1)) i`. -/
theorem cosh_mul_periodic_iff (d : ℕ) {β : ℝ} (hβ : 0 < β) :
    Function.Periodic (fun τ : ℂ => Complex.cosh (((d : ℂ) + 1) * τ)) (β * Complex.I) ↔
      ∃ n : ℕ, 0 < n ∧ β = n * (2 * Real.pi / (d + 1)) := by
  sorry

end Path

/-! ## Layer 7: The path on each factor of the cube -/

/-- `README.md`, Layer 7: the product vector `ψ_d ⊗ ψ_d ⊗ ψ_d` on the cube. -/
noncomputable def cubeSineVector (d : ℕ) : Cube d → ℂ := fun x =>
  pathSineVector d x.1 * pathSineVector d x.2.1 * pathSineVector d x.2.2

/-- `README.md`, Layer 7, `7.1`: in the vector state of a product of unit vectors, elements on
different factors have covariance form zero. -/
theorem covariance_eq_zero_alongX_alongY_of_product {d : ℕ} {φ₁ φ₂ φ₃ : Fin d → ℂ}
    (h₁ : star φ₁ ⬝ᵥ φ₁ = 1) (h₂ : star φ₂ ⬝ᵥ φ₂ = 1) (h₃ : star φ₃ ⬝ᵥ φ₃ = 1)
    {ω : Matrix (Cube d) (Cube d) ℂ →ₚ[ℂ] ℂ}
    (hω : ∀ x, ω x = star (fun y : Cube d => φ₁ y.1 * φ₂ y.2.1 * φ₃ y.2.2) ⬝ᵥ
      x *ᵥ fun y : Cube d => φ₁ y.1 * φ₂ y.2.1 * φ₃ y.2.2)
    (a b : MatAlg d) :
    ω (star (fluctuation ω (alongX a)) * fluctuation ω (alongY b)) = 0 := by
  sorry

/-- `README.md`, Layer 7, `7.2`: for `(P_d, T_d)` on the three factors in the vector state of
`ψ_d ⊗ ψ_d ⊗ ψ_d`, `det Σ = R(d)⁶ |det Ω|`. -/
theorem det_covarianceMatrix_sixElements_path (d : ℕ) (hd : 2 ≤ d)
    {ω : Matrix (Cube d) (Cube d) ℂ →ₚ[ℂ] ℂ}
    (hω : ∀ x, ω x = star (cubeSineVector d) ⬝ᵥ x *ᵥ cubeSineVector d) :
    (covarianceMatrix ω (sixElements (pathRamp d) (pathAdjNormalized d))).det =
      pathRatioSq d ^ 3 *
        |(bracketMatrix ω (sixElements (pathRamp d) (pathAdjNormalized d))).det| := by
  sorry

/-- `README.md`, Layer 7, `7.3`: Robertson's relation for the six elements is an equality exactly
for `d = 2` and `d = 3`. -/
theorem det_covarianceMatrix_sixElements_path_eq_iff (d : ℕ) (hd : 2 ≤ d)
    {ω : Matrix (Cube d) (Cube d) ℂ →ₚ[ℂ] ℂ}
    (hω : ∀ x, ω x = star (cubeSineVector d) ⬝ᵥ x *ᵥ cubeSineVector d) :
    (covarianceMatrix ω (sixElements (pathRamp d) (pathAdjNormalized d))).det =
        |(bracketMatrix ω (sixElements (pathRamp d) (pathAdjNormalized d))).det| ↔
      d = 2 ∨ d = 3 := by
  sorry

/-! ## Layer 8: States without an order, and positive unital maps -/

section Order

variable {A : Type*} [Ring A] [PartialOrder A] [StarRing A] [StarOrderedRing A] [Algebra ℂ A]
  [StarModule ℂ A]

/-- `README.md`, Layer 8, `8.1`: a linear functional that is nonnegative on every `star x * x` is
nonnegative on every nonnegative element. -/
theorem monotone_of_nonneg_star_mul_self (ω : A →ₗ[ℂ] ℂ) (hω : ∀ x, 0 ≤ ω (star x * x))
    {x : A} (hx : 0 ≤ x) : 0 ≤ ω x := by
  sorry

end Order

section Kadison

variable {n m : Type*} [Fintype n] [Fintype m] [DecidableEq n] [DecidableEq m]

/-- `README.md`, Layer 8, `8.2`: Kadison's inequality for a positive unital map of matrices. -/
theorem conjTranspose_mul_le_of_posSemidef_unital (Φ : Matrix n n ℂ →ₚ[ℂ] Matrix m m ℂ)
    (hΦ : Φ 1 = 1) {x : Matrix n n ℂ} (hx : x.IsHermitian) :
    (Φ x)ᴴ * Φ x ≤ Φ (xᴴ * x) := by
  sorry

/-- `README.md`, Layer 8, `8.3`: a positive unital map does not decrease `Σ + iΩ`. -/
theorem covarianceMatrix_comp_le {ι : Type*} [Fintype ι] (Φ : Matrix n n ℂ →ₚ[ℂ] Matrix m m ℂ)
    (hΦ : Φ 1 = 1) (ω : Matrix m m ℂ →ₚ[ℂ] ℂ) (hω : ω 1 = 1) {a : ι → Matrix n n ℂ}
    (ha : ∀ i, (a i).IsHermitian) :
    (covarianceMatrix ω (Φ ∘ a)).map ((↑) : ℝ → ℂ) +
        Complex.I • (bracketMatrix ω (Φ ∘ a)).map ((↑) : ℝ → ℂ) ≤
      (covarianceMatrix (ω.comp Φ) a).map ((↑) : ℝ → ℂ) +
        Complex.I • (bracketMatrix (ω.comp Φ) a).map ((↑) : ℝ → ℂ) := by
  sorry

end Kadison

end TauCetiRoadmap.StateDimensionalUncertaintyOnStarAlgebras
