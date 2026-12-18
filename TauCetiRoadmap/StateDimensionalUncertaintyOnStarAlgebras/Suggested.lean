module

public import Mathlib

/-!
# Uncertainty matrices of a state on a `*`-algebra: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
definitions and targets against Mathlib alone, with proofs left as `sorry`.
-/

@[expose] public section

namespace TauCetiRoadmap.StateDimensionalUncertaintyOnStarAlgebras

open scoped ComplexOrder Kronecker
open Matrix

/-! ## Layer 1: Two matrix lemmas -/

/-- `README.md`, Layer 1, `1.1`: if `S + i W` is positive semidefinite with `S`, `W` real, then
`|det W| ≤ det S`. -/
theorem abs_det_le_det_of_posSemidef {n : Type*} [Fintype n] [DecidableEq n]
    {S W : Matrix n n ℝ}
    (h : (S.map ((↑) : ℝ → ℂ) + Complex.I • W.map ((↑) : ℝ → ℂ)).PosSemidef) :
    |W.det| ≤ S.det := by
  sorry

/-! ## Layer 2: Fluctuations, covariance matrix and bracket matrix of a state -/

section Star

variable {A : Type*} [Ring A] [Algebra ℂ A] [StarRing A] [StarModule ℂ A]

/-- A state on `A`: a linear functional with `ω 1 = 1` and `0 ≤ ω (star x * x)`. -/
structure IsState (ω : A →ₗ[ℂ] ℂ) : Prop where
  map_one : ω 1 = 1
  nonneg : ∀ x : A, 0 ≤ ω (star x * x)

/-- The fluctuation `x - ω x • 1`. -/
def fluctuation (ω : A →ₗ[ℂ] ℂ) (x : A) : A := x - ω x • 1

/-- The real part of `ω (star (fluctuation a) * fluctuation b)`, as a matrix over `ι × ι`. -/
noncomputable def covarianceMatrix {ι : Type*} (ω : A →ₗ[ℂ] ℂ) (a : ι → A) : Matrix ι ι ℝ :=
  Matrix.of fun i j => (ω (star (fluctuation ω (a i)) * fluctuation ω (a j))).re

/-- The imaginary part of `ω (star (fluctuation a) * fluctuation b)`, as a matrix over `ι × ι`. -/
noncomputable def bracketMatrix {ι : Type*} (ω : A →ₗ[ℂ] ℂ) (a : ι → A) : Matrix ι ι ℝ :=
  Matrix.of fun i j => (ω (star (fluctuation ω (a i)) * fluctuation ω (a j))).im

/-- `README.md`, Layer 2, `2.1`: the matrix `Σ + i Ω` is positive semidefinite. -/
theorem posSemidef_covarianceMatrix_add_bracketMatrix {ι : Type*} [Fintype ι]
    {ω : A →ₗ[ℂ] ℂ} (hω : IsState ω) (a : ι → A) :
    ((covarianceMatrix ω a).map ((↑) : ℝ → ℂ) +
      Complex.I • (bracketMatrix ω a).map ((↑) : ℝ → ℂ)).PosSemidef := by
  sorry

/-- `README.md`, Layer 2, `2.2`: Robertson's relation `|det Ω| ≤ det Σ` for any finite family of
self-adjoint elements. -/
theorem abs_det_bracketMatrix_le_det_covarianceMatrix {ι : Type*} [Fintype ι] [DecidableEq ι]
    {ω : A →ₗ[ℂ] ℂ} (hω : IsState ω) {a : ι → A} (ha : ∀ i, IsSelfAdjoint (a i)) :
    |(bracketMatrix ω a).det| ≤ (covarianceMatrix ω a).det := by
  sorry

/-- `README.md`, Layer 2, `2.3`: for two self-adjoint elements, `Σ_ab² + Ω_ab² ≤ Σ_aa Σ_bb`. -/
theorem covariance_sq_add_bracket_sq_le {ω : A →ₗ[ℂ] ℂ} (hω : IsState ω) {a b : A}
    (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b) :
    (covarianceMatrix ω ![a, b] 0 1) ^ 2 + (bracketMatrix ω ![a, b] 0 1) ^ 2 ≤
      covarianceMatrix ω ![a, b] 0 0 * covarianceMatrix ω ![a, b] 1 1 := by
  sorry

end Star

/-! ## Layer 3: Invariance under a symmetry and Schur's lemma -/

section Schur

variable {A : Type*} [Ring A] [Algebra ℂ A] [StarRing A] [StarModule ℂ A]
  {Γ : Type*} [Group Γ]

/-- `README.md`, Layer 3, `3.2`: elements transforming under different unitary characters of a
group fixing the state have covariance form zero. -/
theorem covariance_eq_zero_of_character {ω : A →ₗ[ℂ] ℂ} (hω : IsState ω)
    (α : Γ → A ≃⋆ₐ[ℂ] A) (hα : ∀ g x, ω (α g x) = ω x) {a b : A} {χ χ' : Γ → ℂ}
    (hχ : ∀ g, ‖χ g‖ = 1) (ha : ∀ g, α g a = χ g • a) (hb : ∀ g, α g b = χ' g • b)
    (hne : χ ≠ χ') :
    ω (star (fluctuation ω a) * fluctuation ω b) = 0 := by
  sorry

/-- `README.md`, Layer 3, `3.3`: **Schur's lemma for covariances.** Two finite families
transforming under inequivalent irreducible unitary representations of a group fixing the state
have covariance form zero. -/
theorem covariance_eq_zero_of_irreducible {ω : A →ₗ[ℂ] ℂ} (hω : IsState ω)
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

/-- `README.md`, Layer 4, `4.1`: a state on `M_d(ℂ)` is `x ↦ trace (D * x)` with `D` positive
semidefinite of trace `1`. -/
theorem isState_iff_exists_density (d : ℕ) (ω : MatAlg d →ₗ[ℂ] ℂ) :
    IsState ω ↔ ∃ D : MatAlg d, D.PosSemidef ∧ D.trace = 1 ∧ ∀ x, ω x = (D * x).trace := by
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
theorem det_bracketMatrix_sixElements {d : ℕ} {ω : Matrix (Cube d) (Cube d) ℂ →ₗ[ℂ] ℂ}
    (hω : IsState ω) {p q : MatAlg d} (hp : p.IsHermitian) (hq : q.IsHermitian) :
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
    {ω : Matrix (Cube d) (Cube d) ℂ →ₗ[ℂ] ℂ} (hω : IsState ω)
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

/-! ## Layer 6: Formally self-adjoint operators with domain -/

section Domain

open scoped InnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- The real part of `⟪ψ, A ψ⟫` for `ψ` in the domain of `A`. -/
noncomputable def domainExpectation (A : E →ₗ.[ℂ] E) (ψ : E) (hψ : ψ ∈ A.domain) : ℝ :=
  (⟪ψ, A ⟨ψ, hψ⟩⟫_ℂ).re

/-- The vector `A ψ - ⟪ψ, A ψ⟫.re • ψ`. -/
noncomputable def domainCentered (A : E →ₗ.[ℂ] E) (ψ : E) (hψ : ψ ∈ A.domain) : E :=
  A ⟨ψ, hψ⟩ - (domainExpectation A ψ hψ : ℂ) • ψ

/-- The norm of `domainCentered A ψ`. -/
noncomputable def domainStddev (A : E →ₗ.[ℂ] E) (ψ : E) (hψ : ψ ∈ A.domain) : ℝ :=
  ‖domainCentered A ψ hψ‖

/-- `README.md`, Layer 6, `6.1`: for `A` formally self-adjoint, `⟪ψ, A ψ⟫` is real. -/
theorem inner_self_apply_eq_ofReal_domainExpectation {A : E →ₗ.[ℂ] E}
    (hA : A.IsFormalAdjoint A) (ψ : E) (hψ : ψ ∈ A.domain) :
    ⟪ψ, A ⟨ψ, hψ⟩⟫_ℂ = ((domainExpectation A ψ hψ : ℝ) : ℂ) := by
  sorry

/-- `README.md`, Layer 6, `6.2`: **Robertson–Schrödinger for operators with domain.** -/
theorem robertson_schrodinger_le_domain {A B : E →ₗ.[ℂ] E}
    (hA : A.IsFormalAdjoint A) (hB : B.IsFormalAdjoint B) (a b : ℝ) {ψ : E}
    (hψA : ψ ∈ A.domain) (hψB : ψ ∈ B.domain)
    (hAB : B ⟨ψ, hψB⟩ ∈ A.domain) (hBA : A ⟨ψ, hψA⟩ ∈ B.domain) :
    ((1 / 2 : ℝ) * ‖⟪ψ, A ⟨B ⟨ψ, hψB⟩, hAB⟩ - B ⟨A ⟨ψ, hψA⟩, hBA⟩⟫_ℂ‖) ^ 2 +
        (⟪A ⟨ψ, hψA⟩ - (a : ℂ) • ψ, B ⟨ψ, hψB⟩ - (b : ℂ) • ψ⟫_ℂ).re ^ 2 ≤
      (‖A ⟨ψ, hψA⟩ - (a : ℂ) • ψ‖ * ‖B ⟨ψ, hψB⟩ - (b : ℂ) • ψ‖) ^ 2 := by
  sorry

/-- `README.md`, Layer 6, `6.3`: the instance `a = domainExpectation A ψ`,
`b = domainExpectation B ψ`. -/
theorem robertson_schrodinger_domainExpectation_le {A B : E →ₗ.[ℂ] E}
    (hA : A.IsFormalAdjoint A) (hB : B.IsFormalAdjoint B) {ψ : E}
    (hψA : ψ ∈ A.domain) (hψB : ψ ∈ B.domain)
    (hAB : B ⟨ψ, hψB⟩ ∈ A.domain) (hBA : A ⟨ψ, hψA⟩ ∈ B.domain) :
    ((1 / 2 : ℝ) * ‖⟪ψ, A ⟨B ⟨ψ, hψB⟩, hAB⟩ - B ⟨A ⟨ψ, hψA⟩, hBA⟩⟫_ℂ‖) ^ 2 +
        (⟪domainCentered A ψ hψA, domainCentered B ψ hψB⟫_ℂ).re ^ 2 ≤
      (domainStddev A ψ hψA * domainStddev B ψ hψB) ^ 2 := by
  sorry

end Domain

end TauCetiRoadmap.StateDimensionalUncertaintyOnStarAlgebras
