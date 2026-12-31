import Mathlib

/-!
# Multilevel and domain decomposition methods: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). Layers 1–4 work with Mathlib matrices over an `RCLike` field
`𝕜` on `Fin n`, acting on column vectors by `Matrix.mulVec`. A multigrid hierarchy is a
`LevelHierarchy`: level `0` is the coarsest, and the two-grid step at fine level `ℓ + 1` uses the
coarse level `ℓ`. Matrix norms are Mathlib's scoped instance `Matrix.Norms.L2Operator`, opened in
each section that uses one; the Euclidean norm of a vector is `energyNorm 1 v`. Layer 5 works with
real matrices. Layers 6–8 work in a finite-dimensional real inner product space whose inner
product is the energy inner product, with continuous linear maps, Mathlib's
`ContinuousLinearMap.adjoint`, `Submodule.starProjection` and `Ring.inverse`. Every use of `⁻¹`
or `Ring.inverse` carries a hypothesis that makes it genuine, or the statement is true at the
junk value `0`.

Definitions owned by other roadmaps are verbatim local copies whose docstrings name their owner:
from IterativeMethodsForLinearSystems `energyNorm` and `krylov`; from
KrylovSubspaceMethodsAndOptimalRelaxation `IsPCGIterate`.

Declarations proved here, as Checks: `LevelHierarchy.twoGridMatrix_zero_eq`,
`one_sub_symmetrized` and `isSelfAdjoint_symmetrized`.

The finite element headlines of README Layer 4 (the spectral bound of the stiffness matrices, the
approximation property, the two-grid, W-cycle and V-cycle bounds, full multigrid convergence) and
the condition number bounds of Layer 8 are stated in prose only: their carriers, simplicial meshes,
Lagrange spaces and quasi-uniformity (GalerkinMethodsAndLagrangeFiniteElements §§2.2, 4.1), are
not in the pinned Mathlib or Tau Ceti. `fullMultigrid_dyadic_error_le`, `fullMultigrid_work_le`,
`energyOpNorm_multigridMatrix_le_of_twoGrid` and `bddc_averaging_spectral_bounds` are the scalar,
matrix or operator statements to which those theorems reduce; they mention no mesh. Likewise
`le_of_wCycle_recursion` (2.2) is a scalar lemma that mentions none of the roadmap's objects: it
is the scalar step of `norm_multigridMatrix_le_of_wCycle`.

The `#check` lines at the end of the file pin the Mathlib declarations that the README names in
its `*Needs:*` lines and supplier contracts.
-/

noncomputable section

open Matrix Filter Topology
open scoped ComplexOrder InnerProductSpace

namespace TauCetiRoadmap.MultilevelAndDomainDecompositionMethods

/-! ## Copies of definitions owned by IterativeMethodsForLinearSystems -/

section CopiesIM

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- Local copy of IterativeMethodsForLinearSystems §3.4 (`energyNorm`): the energy norm
`‖v‖_A = √(Re (v* A v))`; for `A = 1` it is the Euclidean norm. -/
def energyNorm (A : Matrix ι ι 𝕜) (v : ι → 𝕜) : ℝ :=
  √(RCLike.re (star v ⬝ᵥ (A *ᵥ v)))

/-- Local copy of IterativeMethodsForLinearSystems §4.1 (`krylov`): the Krylov space
`K_k(A, r) = span {r, A r, …, A^(k−1) r}`. -/
def krylov (A : Matrix ι ι 𝕜) (r : ι → 𝕜) (k : ℕ) : Submodule 𝕜 (ι → 𝕜) :=
  Submodule.span 𝕜 (Set.range fun i : Fin k => (A ^ (i : ℕ)) *ᵥ r)

end CopiesIM

/-! ## Copies of definitions owned by KrylovSubspaceMethodsAndOptimalRelaxation -/

section CopiesKrylov

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- Local copy of KrylovSubspaceMethodsAndOptimalRelaxation §6.1 (`IsPCGIterate`): `x` is a
`k`-th preconditioned conjugate gradient iterate for `A x = b` with preconditioner `M`: it lies in
`x₀ + K_k(M⁻¹ A, M⁻¹ r₀)` and minimises the energy norm of the error there. -/
def IsPCGIterate (A M : Matrix ι ι 𝕜) (b x₀ : ι → 𝕜) (k : ℕ) (x : ι → 𝕜) : Prop :=
  x - x₀ ∈ krylov (M⁻¹ * A) (M⁻¹ *ᵥ (b - A *ᵥ x₀)) k ∧
    ∀ y, y - x₀ ∈ krylov (M⁻¹ * A) (M⁻¹ *ᵥ (b - A *ᵥ x₀)) k →
      energyNorm A (x - A⁻¹ *ᵥ b) ≤ energyNorm A (y - A⁻¹ *ᵥ b)

end CopiesKrylov

/-! ## Layer 1: the two-grid method and the smoothing and approximation properties -/

/-- 1.1: a multigrid hierarchy. Level `ℓ` has `size ℓ` unknowns and system matrix `A ℓ`;
`prol ℓ` maps level `ℓ` to level `ℓ + 1` and `restr ℓ` maps level `ℓ + 1` to level `ℓ`; the
smoother at level `ℓ` is the consistent iteration `x ↦ x + N ℓ (b − A ℓ x)`. -/
structure LevelHierarchy (𝕜 : Type*) [RCLike 𝕜] where
  /-- The number of unknowns at level `ℓ`. -/
  size : ℕ → ℕ
  /-- The system matrix at level `ℓ`. -/
  A : (ℓ : ℕ) → Matrix (Fin (size ℓ)) (Fin (size ℓ)) 𝕜
  /-- The prolongation from level `ℓ` to level `ℓ + 1`. -/
  prol : (ℓ : ℕ) → Matrix (Fin (size (ℓ + 1))) (Fin (size ℓ)) 𝕜
  /-- The restriction from level `ℓ + 1` to level `ℓ`. -/
  restr : (ℓ : ℕ) → Matrix (Fin (size ℓ)) (Fin (size (ℓ + 1))) 𝕜
  /-- The smoother's approximate inverse at level `ℓ`. -/
  N : (ℓ : ℕ) → Matrix (Fin (size ℓ)) (Fin (size ℓ)) 𝕜

namespace LevelHierarchy

variable {𝕜 : Type*} [RCLike 𝕜] (H : LevelHierarchy 𝕜)

/-- 1.1: the smoothing iteration matrix `S_ℓ = I − N_ℓ A_ℓ`. -/
def smoother (ℓ : ℕ) : Matrix (Fin (H.size ℓ)) (Fin (H.size ℓ)) 𝕜 :=
  1 - H.N ℓ * H.A ℓ

/-- 1.1: the coarse-grid correction matrix `I − p A_ℓ⁻¹ r A_{ℓ+1}` at fine level `ℓ + 1`. -/
def coarseCorrection (ℓ : ℕ) : Matrix (Fin (H.size (ℓ + 1))) (Fin (H.size (ℓ + 1))) 𝕜 :=
  1 - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ * H.A (ℓ + 1)

/-- 1.1: the two-grid iteration matrix `M^TG(ν₁, ν₂) = S^ν₂ (I − p A_ℓ⁻¹ r A_{ℓ+1}) S^ν₁` at fine
level `ℓ + 1`, with `ν₁` pre- and `ν₂` post-smoothing steps. -/
def twoGridMatrix (ν₁ ν₂ ℓ : ℕ) : Matrix (Fin (H.size (ℓ + 1))) (Fin (H.size (ℓ + 1))) 𝕜 :=
  H.smoother (ℓ + 1) ^ ν₂ * H.coarseCorrection ℓ * H.smoother (ℓ + 1) ^ ν₁

/-- Check (1.1): with no post-smoothing, the two-grid matrix factors as
`(A⁻¹ − p A_c⁻¹ r) (A S^ν)` when the fine matrix is invertible. -/
theorem twoGridMatrix_zero_eq (ν ℓ : ℕ) (hA : IsUnit (H.A (ℓ + 1))) :
    H.twoGridMatrix ν 0 ℓ =
      ((H.A (ℓ + 1))⁻¹ - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ) *
        (H.A (ℓ + 1) * H.smoother (ℓ + 1) ^ ν) := by
  have h : (H.A (ℓ + 1))⁻¹ * H.A (ℓ + 1) = 1 :=
    Matrix.nonsing_inv_mul _ ((Matrix.isUnit_iff_isUnit_det _).mp hA)
  simp only [twoGridMatrix, coarseCorrection, pow_zero, Matrix.one_mul, Matrix.sub_mul,
    ← Matrix.mul_assoc, h, Matrix.one_mul]

section Norms

open scoped Matrix.Norms.L2Operator

/-- 1.2: the smoothing property (Hackbusch (11.58a–c) with `ν̄ = ∞`): `η ≥ 0`, `η ν → 0`, and
`‖A_ℓ S_ℓ^ν‖ ≤ η(ν) ‖A_ℓ‖` at every fine level. -/
def HasSmoothingProperty (η : ℕ → ℝ) : Prop :=
  (∀ ν, 0 ≤ η ν) ∧ Tendsto η atTop (𝓝 0) ∧
    ∀ ν ℓ, ‖H.A (ℓ + 1) * H.smoother (ℓ + 1) ^ ν‖ ≤ η ν * ‖H.A (ℓ + 1)‖

/-- 1.2: the approximation property (Hackbusch (11.63)), written without division:
`‖A_{ℓ+1}‖ ‖A_{ℓ+1}⁻¹ − p A_ℓ⁻¹ r‖ ≤ C_A` at every fine level. -/
def HasApproximationProperty (C_A : ℝ) : Prop :=
  ∀ ℓ, ‖H.A (ℓ + 1)‖ * ‖(H.A (ℓ + 1))⁻¹ - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ‖ ≤ C_A

/-- 1.2: **two-grid convergence** (Hackbusch, Theorem 11.35). If every level matrix is
invertible, then under the smoothing and approximation properties, `‖M^TG(ν, 0)‖ ≤ C_A η(ν)` at
every level, and for every `ζ > 0` there is `ν₀` with `‖M^TG(ν, 0)‖ ≤ ζ` for all `ν ≥ ν₀` and
all levels. -/
theorem norm_twoGridMatrix_le {η : ℕ → ℝ} {C_A : ℝ} (hunit : ∀ ℓ, IsUnit (H.A ℓ))
    (hS : H.HasSmoothingProperty η) (hA : H.HasApproximationProperty C_A) :
    (∀ ν ℓ, ‖H.twoGridMatrix ν 0 ℓ‖ ≤ C_A * η ν) ∧
      ∀ ζ : ℝ, 0 < ζ → ∃ ν₀, ∀ ν ≥ ν₀, ∀ ℓ, ‖H.twoGridMatrix ν 0 ℓ‖ ≤ ζ := by
  sorry

end Norms

end LevelHierarchy

section Richardson

open scoped Matrix.Norms.L2Operator

variable {𝕜 : Type*} [RCLike 𝕜]

/-- 1.3: Hackbusch's smoothing function `η₀(ν) = ν^ν / (ν + 1)^(ν + 1)`, with `η₀(0) = 1`. -/
def richardsonEta (ν : ℕ) : ℝ :=
  (ν : ℝ) ^ ν / ((ν : ℝ) + 1) ^ (ν + 1)

/-- 1.3: **the matrix polynomial bound** (Hackbusch, Lemma 11.23(a)). For `0 ≤ X ≤ I`,
`‖X (I − X)^ν‖ ≤ η₀(ν)`. -/
theorem norm_mul_one_sub_pow_le {n : ℕ} {X : Matrix (Fin n) (Fin n) 𝕜} (h0 : X.PosSemidef)
    (h1 : (1 - X).PosSemidef) (ν : ℕ) :
    ‖X * (1 - X) ^ ν‖ ≤ richardsonEta ν := by
  sorry

/-- 1.3: **the asymptotics of `η₀`** (Hackbusch, Lemma 11.23(b)): `η₀(ν) = 1/(e ν) + O(ν⁻²)`. -/
theorem richardsonEta_sub_isBigO :
    ∃ C : ℝ, ∀ ν : ℕ, 1 ≤ ν → |richardsonEta ν - 1 / (Real.exp 1 * ν)| ≤ C / (ν : ℝ) ^ 2 := by
  sorry

/-- 1.3: **Richardson smoothing** (Hackbusch, Theorem 11.27). If every level matrix is positive
definite and the smoother is Richardson's iteration with `Θ_ℓ = 1/‖A_ℓ‖`, the smoothing property
holds with `η = η₀`. -/
theorem LevelHierarchy.hasSmoothingProperty_richardson (H : LevelHierarchy 𝕜)
    (hA : ∀ ℓ, (H.A ℓ).PosDef) (hN : ∀ ℓ, H.N ℓ = (‖H.A ℓ‖⁻¹ : ℝ) • 1) :
    H.HasSmoothingProperty richardsonEta := by
  sorry

/-- 1.4: **Reusken's smoothing bound** (Hackbusch, Theorem 11.30, for the spectral norm). If
`‖I − 2 W⁻¹ A‖ ≤ 1` and `‖W‖ ≤ C ‖A‖`, then `‖A (I − W⁻¹ A)^ν‖ ≤ C √(2/(π ν)) ‖A‖` for `ν ≥ 1`. -/
theorem norm_mul_smoother_pow_le_reusken {n : ℕ} {A W : Matrix (Fin n) (Fin n) 𝕜} {C : ℝ}
    (hW : IsUnit W) (h1 : ‖1 - (2 : 𝕜) • (W⁻¹ * A)‖ ≤ 1) (h2 : ‖W‖ ≤ C * ‖A‖) {ν : ℕ}
    (hν : 1 ≤ ν) :
    ‖A * (1 - W⁻¹ * A) ^ ν‖ ≤ C * √(2 / (Real.pi * ν)) * ‖A‖ := by
  sorry

/-- 1.4: **smoothing for symmetric iterations** (Hackbusch, Lemma 11.48). If `W` is positive
definite and `γ W ≤ A ≤ Γ W` with `0 ≤ γ`, then `‖A (I − W⁻¹ A)^ν‖ ≤ ‖W‖ max(η₀(ν), Γ |1 − Γ|^ν)`;
the bound tends to `0` when `Γ < 2`, the source's case. -/
theorem norm_mul_smoother_pow_le_of_loewner {n : ℕ} {A W : Matrix (Fin n) (Fin n) 𝕜}
    (hW : W.PosDef) {γ Γ : ℝ} (hγ : 0 ≤ γ)
    (hlo : (A - γ • W).PosSemidef) (hhi : (Γ • W - A).PosSemidef) (ν : ℕ) :
    ‖A * (1 - W⁻¹ * A) ^ ν‖ ≤ ‖W‖ * max (richardsonEta ν) (Γ * |1 - Γ| ^ ν) := by
  sorry

end Richardson

/-! ## Layer 2: the multigrid cycle and W-cycle convergence -/

namespace LevelHierarchy

variable {𝕜 : Type*} [RCLike 𝕜] (H : LevelHierarchy 𝕜)

/-- 2.1: the multigrid iteration matrix (Hackbusch (11.42a,b)): `M₀ = 0` and
`M_{ℓ+1} = S^ν₂ (I − p (I − M_ℓ^γ) A_ℓ⁻¹ r A_{ℓ+1}) S^ν₁`, with `γ` coarse cycles. -/
def multigridMatrix (ν₁ ν₂ γ : ℕ) : (ℓ : ℕ) → Matrix (Fin (H.size ℓ)) (Fin (H.size ℓ)) 𝕜
  | 0 => 0
  | ℓ + 1 => H.smoother (ℓ + 1) ^ ν₂ *
      (1 - H.prol ℓ * (1 - multigridMatrix ν₁ ν₂ γ ℓ ^ γ) * (H.A ℓ)⁻¹ * H.restr ℓ *
        H.A (ℓ + 1)) * H.smoother (ℓ + 1) ^ ν₁

/-- 2.1: `ν` smoothing steps `x ↦ x + N_ℓ (b − A_ℓ x)` at level `ℓ`. -/
def smooth (ℓ ν : ℕ) (b : Fin (H.size ℓ) → 𝕜) : (Fin (H.size ℓ) → 𝕜) → Fin (H.size ℓ) → 𝕜 :=
  (fun x => x + H.N ℓ *ᵥ (b - H.A ℓ *ᵥ x))^[ν]

/-- 2.1: one multigrid cycle at level `ℓ` for `A_ℓ x = b` from `x`: an exact solve at level `0`;
at level `ℓ + 1`, `ν₁` pre-smoothing steps, `γ` cycles at level `ℓ` from `0` on the restricted
residual, the prolongated correction, and `ν₂` post-smoothing steps. -/
def multigridIterate (ν₁ ν₂ γ : ℕ) :
    (ℓ : ℕ) → (Fin (H.size ℓ) → 𝕜) → (Fin (H.size ℓ) → 𝕜) → Fin (H.size ℓ) → 𝕜
  | 0, b, _ => (H.A 0)⁻¹ *ᵥ b
  | ℓ + 1, b, x =>
    let x₁ := H.smooth (ℓ + 1) ν₁ b x
    let d := H.restr ℓ *ᵥ (b - H.A (ℓ + 1) *ᵥ x₁)
    let e := (fun y => multigridIterate ν₁ ν₂ γ ℓ d y)^[γ] 0
    H.smooth (ℓ + 1) ν₂ b (x₁ + H.prol ℓ *ᵥ e)

/-- 2.1: **the error recursion** (Hackbusch, Theorem 11.19 with (11.42a,b)). If every level
matrix is invertible, one cycle maps the error `x − A_ℓ⁻¹ b` to `M_ℓ (x − A_ℓ⁻¹ b)`, and the
iteration matrix satisfies `M_{ℓ+1} = M^TG + S^ν₂ p M_ℓ^γ A_ℓ⁻¹ r A_{ℓ+1} S^ν₁`. -/
theorem multigridIterate_sub_eq (ν₁ ν₂ γ : ℕ) (hunit : ∀ ℓ, IsUnit (H.A ℓ)) :
    (∀ ℓ b x, H.multigridIterate ν₁ ν₂ γ ℓ b x - (H.A ℓ)⁻¹ *ᵥ b =
      H.multigridMatrix ν₁ ν₂ γ ℓ *ᵥ (x - (H.A ℓ)⁻¹ *ᵥ b)) ∧
    ∀ ℓ, H.multigridMatrix ν₁ ν₂ γ (ℓ + 1) = H.twoGridMatrix ν₁ ν₂ ℓ +
      H.smoother (ℓ + 1) ^ ν₂ * H.prol ℓ * H.multigridMatrix ν₁ ν₂ γ ℓ ^ γ * (H.A ℓ)⁻¹ *
        H.restr ℓ * H.A (ℓ + 1) * H.smoother (ℓ + 1) ^ ν₁ := by
  sorry

end LevelHierarchy

/-- 2.2: **the W-cycle recursion** (Hackbusch, Lemma 11.40). If `γ ≥ 2`, `C γ > 1` and
`0 ≤ ζ ≤ ((γ − 1)/γ) (C γ)^(−1/(γ − 1))`, every nonnegative sequence with `z₀ = 0` and
`z_{ℓ+1} ≤ ζ + C z_ℓ^γ` satisfies `z_ℓ ≤ γ ζ/(γ − 1)`, and `γ ζ/(γ − 1) < 1`. -/
theorem le_of_wCycle_recursion {γ : ℕ} (hγ : 2 ≤ γ) {C ζ : ℝ} (hC : 1 < C * γ) (hζ : 0 ≤ ζ)
    (hζC : ζ ≤ ((γ - 1) / γ) * (C * γ) ^ (-(1 / ((γ : ℝ) - 1)))) {z : ℕ → ℝ}
    (hz : ∀ ℓ, 0 ≤ z ℓ) (hz0 : z 0 = 0) (hrec : ∀ ℓ, z (ℓ + 1) ≤ ζ + C * z ℓ ^ γ) :
    (∀ ℓ, z ℓ ≤ γ / (γ - 1) * ζ) ∧ (γ : ℝ) / (γ - 1) * ζ < 1 := by
  sorry

namespace LevelHierarchy

variable {𝕜 : Type*} [RCLike 𝕜] (H : LevelHierarchy 𝕜)

open scoped Matrix.Norms.L2Operator

/-- 2.2: **the coarse-grid bound** (Hackbusch, Lemma 11.39). If `‖S^ν‖ ≤ C_S`, `0 ≤ C_p` and
`‖x‖ ≤ C_p ‖p x‖`, then `‖A_ℓ⁻¹ r A_{ℓ+1} S^ν‖ ≤ C_p (C_S + ‖M^TG(ν, 0)‖)`. -/
theorem norm_coarseSolve_le {ℓ ν : ℕ} {C_S C_p : ℝ} (hCp : 0 ≤ C_p)
    (hS : ‖H.smoother (ℓ + 1) ^ ν‖ ≤ C_S)
    (hp : ∀ x, energyNorm 1 x ≤ C_p * energyNorm 1 (H.prol ℓ *ᵥ x)) :
    ‖(H.A ℓ)⁻¹ * H.restr ℓ * H.A (ℓ + 1) * H.smoother (ℓ + 1) ^ ν‖ ≤
      C_p * (C_S + ‖H.twoGridMatrix ν 0 ℓ‖) := by
  sorry

/-- 2.2: **W-cycle convergence** (Hackbusch, Theorem 11.42, case `ν̄ = ∞`). If every level
matrix is invertible, then under the smoothing and approximation properties, `‖S^ν‖ ≤ C_S` for
`ν ≥ 1`, `C_p⁻¹ ‖x‖ ≤ ‖p x‖ ≤ Cbar_p ‖x‖` and `γ ≥ 2`, for every `ζ > 0` there is `ν₀` with
`‖M_ℓ(ν, 0)‖ ≤ ζ` for all `ν ≥ ν₀` and all levels. -/
theorem norm_multigridMatrix_le_of_wCycle {η : ℕ → ℝ} {C_A C_S C_p Cbar_p : ℝ} {γ : ℕ}
    (hγ : 2 ≤ γ) (hunit : ∀ ℓ, IsUnit (H.A ℓ)) (hsm : H.HasSmoothingProperty η)
    (happ : H.HasApproximationProperty C_A)
    (hS : ∀ ℓ ν, 1 ≤ ν → ‖H.smoother (ℓ + 1) ^ ν‖ ≤ C_S)
    (hp : ∀ ℓ x, energyNorm 1 x ≤ C_p * energyNorm 1 (H.prol ℓ *ᵥ x) ∧
      energyNorm 1 (H.prol ℓ *ᵥ x) ≤ Cbar_p * energyNorm 1 x) :
    ∀ ζ : ℝ, 0 < ζ → ∃ ν₀, ∀ ν ≥ ν₀, ∀ ℓ, ‖H.multigridMatrix ν 0 γ ℓ‖ ≤ ζ := by
  sorry

end LevelHierarchy

/-! ## Layer 3: symmetric multigrid in the energy norm -/

section EnergyOpNorm

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- 3.1: the operator norm `‖M‖_A` of `M` in the energy norm of `A`. For positive definite `A`
the set is nonempty and bounded below by `0`. -/
def energyOpNorm (A M : Matrix ι ι 𝕜) : ℝ :=
  sInf {c : ℝ | 0 ≤ c ∧ ∀ v, energyNorm A (M *ᵥ v) ≤ c * energyNorm A v}

end EnergyOpNorm

namespace LevelHierarchy

variable {𝕜 : Type*} [RCLike 𝕜] (H : LevelHierarchy 𝕜)

/-- 3.1: the Galerkin setting at fine level `ℓ + 1` (Hackbusch (11.75b) with `A > 0`): `A_{ℓ+1}`
positive definite, `r = p*`, `A_ℓ = r A_{ℓ+1} p`, and `A_ℓ` invertible. -/
def IsGalerkinLevel (ℓ : ℕ) : Prop :=
  (H.A (ℓ + 1)).PosDef ∧ H.restr ℓ = (H.prol ℓ)ᴴ ∧
    H.A ℓ = H.restr ℓ * H.A (ℓ + 1) * H.prol ℓ ∧ IsUnit (H.A ℓ)

/-- 3.1: the symmetric smoother at fine level `ℓ + 1` (Hackbusch (11.81)): `W` Hermitian with
`A ≤ W` and `N = W⁻¹`. -/
def IsSymmetricSmoother (W : (ℓ : ℕ) → Matrix (Fin (H.size ℓ)) (Fin (H.size ℓ)) 𝕜)
    (ℓ : ℕ) : Prop :=
  (W (ℓ + 1)).IsHermitian ∧ (W (ℓ + 1) - H.A (ℓ + 1)).PosSemidef ∧
    H.N (ℓ + 1) = (W (ℓ + 1))⁻¹

/-- 3.1: **the coarse-grid correction is an energy projection** (Hackbusch, Lemma 11.53). In
the Galerkin setting `A⁻¹ − p A_c⁻¹ r ≥ 0`. -/
theorem posSemidef_inv_sub_coarse {ℓ : ℕ} (hG : H.IsGalerkinLevel ℓ) :
    ((H.A (ℓ + 1))⁻¹ - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ).PosSemidef := by
  sorry

section Norms

open scoped Matrix.Norms.L2Operator

/-- 3.1: **the weighted approximation property** (Hackbusch, Remark 11.57, in the form (11.83)
of Lemma 11.52). In the Galerkin setting, with a symmetric smoother, if
`‖A‖ ‖A⁻¹ − p A_c⁻¹ r‖ ≤ C_A` and `‖W‖ ≤ C_W ‖A‖`, then `A⁻¹ − p A_c⁻¹ r ≤ C_A C_W W⁻¹`. -/
theorem approximationProperty_weighted {W : (ℓ : ℕ) → Matrix (Fin (H.size ℓ)) (Fin (H.size ℓ)) 𝕜}
    {ℓ : ℕ} {C_A C_W : ℝ} (hG : H.IsGalerkinLevel ℓ) (hW : H.IsSymmetricSmoother W ℓ)
    (hA : ‖H.A (ℓ + 1)‖ * ‖(H.A (ℓ + 1))⁻¹ - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ‖ ≤ C_A)
    (hCW : ‖W (ℓ + 1)‖ ≤ C_W * ‖H.A (ℓ + 1)‖) :
    ((C_A * C_W) • (W (ℓ + 1))⁻¹ -
      ((H.A (ℓ + 1))⁻¹ - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ)).PosSemidef := by
  sorry

/-- 3.3: **two-grid convergence in the energy norm with Richardson smoothing** (Hackbusch,
Theorem 11.47 with (11.78a,b) for Richardson's iteration, p. 306). In the Galerkin setting, with
`N = ‖A‖⁻¹ I` and `‖A‖ ‖A⁻¹ − p A_c⁻¹ r‖ ≤ C_A`,
`‖M^TG(ν₁, ν₂)‖_A ≤ C_A √(η₀(2ν₁) η₀(2ν₂))` and `‖M^TG(ν₁, 0)‖_A ≤ √(C_A η₀(2ν₁))`. -/
theorem energyOpNorm_twoGridMatrix_le_richardson {ℓ : ℕ} {C_A : ℝ} (hG : H.IsGalerkinLevel ℓ)
    (hN : H.N (ℓ + 1) = (‖H.A (ℓ + 1)‖⁻¹ : ℝ) • 1)
    (hA : ‖H.A (ℓ + 1)‖ * ‖(H.A (ℓ + 1))⁻¹ - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ‖ ≤ C_A)
    (ν₁ ν₂ : ℕ) :
    energyOpNorm (H.A (ℓ + 1)) (H.twoGridMatrix ν₁ ν₂ ℓ) ≤
        C_A * √(richardsonEta (2 * ν₁) * richardsonEta (2 * ν₂)) ∧
      energyOpNorm (H.A (ℓ + 1)) (H.twoGridMatrix ν₁ 0 ℓ) ≤
        √(C_A * richardsonEta (2 * ν₁)) := by
  sorry

end Norms

/-- 3.2: **symmetric two-grid convergence** (Hackbusch, Theorem 11.55). In the Galerkin setting,
with a symmetric smoother and `A⁻¹ − p A_c⁻¹ r ≤ C_A W⁻¹`, the symmetric two-grid matrix with
`m ≥ 1` pre- and post-smoothing steps has energy norm equal to its spectral radius, and with
`ν = 2m` that norm is at most `C_A η₀(ν)` if `C_A ≤ 1 + ν` and `(1 − 1/C_A)^ν` otherwise, a bound
below `1`. -/
theorem symmetricTwoGrid_energyOpNorm {W : (ℓ : ℕ) → Matrix (Fin (H.size ℓ)) (Fin (H.size ℓ)) 𝕜}
    {ℓ m : ℕ} {C_A : ℝ} (hm : 1 ≤ m) (hsize : 0 < H.size (ℓ + 1)) (hG : H.IsGalerkinLevel ℓ)
    (hW : H.IsSymmetricSmoother W ℓ)
    (hA : (C_A • (W (ℓ + 1))⁻¹ -
      ((H.A (ℓ + 1))⁻¹ - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ)).PosSemidef) :
    IsGreatest ((fun μ : 𝕜 => ‖μ‖) '' spectrum 𝕜 (H.twoGridMatrix m m ℓ))
        (energyOpNorm (H.A (ℓ + 1)) (H.twoGridMatrix m m ℓ)) ∧
      energyOpNorm (H.A (ℓ + 1)) (H.twoGridMatrix m m ℓ) ≤
        (if C_A ≤ 1 + 2 * m then C_A * richardsonEta (2 * m) else (1 - 1 / C_A) ^ (2 * m)) ∧
      (if C_A ≤ 1 + 2 * m then C_A * richardsonEta (2 * m) else (1 - 1 / C_A) ^ (2 * m)) < 1 := by
  sorry

/-- 3.2: **V-cycle convergence** (Hackbusch, Theorem 11.59). If the hypotheses of
`symmetricTwoGrid_energyOpNorm` hold at every fine level, the symmetric V-cycle (`γ = 1`) with
`m ≥ 1` pre- and post-smoothing steps has energy norm equal to its spectral radius and at most
`C_A/(C_A + 2m)` at every level `ℓ` with `size ℓ > 0`. -/
theorem vCycle_energyOpNorm {W : (ℓ : ℕ) → Matrix (Fin (H.size ℓ)) (Fin (H.size ℓ)) 𝕜}
    {m : ℕ} {C_A : ℝ} (hm : 1 ≤ m) (hG : ∀ ℓ, H.IsGalerkinLevel ℓ)
    (hW : ∀ ℓ, H.IsSymmetricSmoother W ℓ)
    (hA : ∀ ℓ, (C_A • (W (ℓ + 1))⁻¹ -
      ((H.A (ℓ + 1))⁻¹ - H.prol ℓ * (H.A ℓ)⁻¹ * H.restr ℓ)).PosSemidef)
    {ℓ : ℕ} (hsize : 0 < H.size ℓ) :
    IsGreatest ((fun μ : 𝕜 => ‖μ‖) '' spectrum 𝕜 (H.multigridMatrix m m 1 ℓ))
        (energyOpNorm (H.A ℓ) (H.multigridMatrix m m 1 ℓ)) ∧
      energyOpNorm (H.A ℓ) (H.multigridMatrix m m 1 ℓ) ≤ C_A / (C_A + 2 * m) := by
  sorry

/-! ## Layer 4: energy-norm W-cycle and full multigrid -/

section Norms

open scoped Matrix.Norms.L2Operator

/-- 4.1: **W-cycle convergence from the two-grid bound** (Brenner–Scott, proof of
Theorem 6.5.9). In the Galerkin setting at every level, with Richardson smoothing
`N_ℓ = Λ_ℓ⁻¹ I`, `Λ_ℓ ≥ ‖A_ℓ‖`, `γ ≥ 1` and `ζ ≥ 0`, if the two-grid energy norm with `m`
pre-smoothing steps is at most `ζ − ζ^γ` at every level, the multigrid energy norm is at most `ζ`
at every level. -/
theorem energyOpNorm_multigridMatrix_le_of_twoGrid {Λ : ℕ → ℝ} {m γ : ℕ} {ζ : ℝ}
    (hγ : 1 ≤ γ) (hζ : 0 ≤ ζ) (hG : ∀ ℓ, H.IsGalerkinLevel ℓ)
    (hΛ : ∀ ℓ, ‖H.A (ℓ + 1)‖ ≤ Λ (ℓ + 1)) (hN : ∀ ℓ, H.N (ℓ + 1) = (Λ (ℓ + 1))⁻¹ • 1)
    (hTG : ∀ ℓ, energyOpNorm (H.A (ℓ + 1)) (H.twoGridMatrix m 0 ℓ) ≤ ζ - ζ ^ γ) :
    ∀ ℓ, energyOpNorm (H.A ℓ) (H.multigridMatrix m 0 γ ℓ) ≤ ζ := by
  sorry

end Norms

end LevelHierarchy

/-- 4.2: **full multigrid error** (Brenner–Scott, Theorem 6.7.1 and its proof). If the level
errors satisfy `e₀ = 0` and `e_{k+1} ≤ ζ^r (c h_{k+1} + e_k)` with halving mesh sizes
`h_{k+1} = h_k/2`, `h₀ ≥ 0`, `c ≥ 0`, `ζ ≥ 0` and `2 ζ^r < 1`, then
`e_k ≤ c ζ^r/(1 − 2 ζ^r) h_k` for all `k`. -/
theorem fullMultigrid_dyadic_error_le {e h : ℕ → ℝ} {c ζ : ℝ} {r : ℕ} (hc : 0 ≤ c)
    (hζ : 0 ≤ ζ) (hζr : 2 * ζ ^ r < 1) (hh0 : 0 ≤ h 0) (hh : ∀ k, h (k + 1) = h k / 2)
    (he0 : e 0 = 0)
    (he : ∀ k, e (k + 1) ≤ ζ ^ r * (c * h (k + 1) + e k)) :
    ∀ k, e k ≤ c * ζ ^ r / (1 - 2 * ζ ^ r) * h k := by
  sorry

/-- 4.2: **the work recursion** (Brenner–Scott, proof of Proposition 6.7.4 with (6.7.3),
(6.7.5)–(6.7.6)). Let `n_k ≥ 0` with `4^k n_j ≤ c_n 4^j n_k` for `j ≤ k`. If `W₀ ≤ C n₀`,
`W_{k+1} ≤ C n_{k+1} + p W_k`, `Ŵ₀ ≤ r W₀` and `Ŵ_{k+1} ≤ Ŵ_k + r W_{k+1}`, with `C, c_n, r ≥ 0`
and `0 ≤ p < 4`, then `W_k ≤ 4 C c_n/(4 − p) n_k` and `Ŵ_k ≤ 16 r C c_n²/(3 (4 − p)) n_k`. -/
theorem fullMultigrid_work_le {n W Wh : ℕ → ℝ} {C c_n p r : ℝ} (hC : 0 ≤ C) (hcn : 0 ≤ c_n)
    (hr : 0 ≤ r) (hp0 : 0 ≤ p) (hp : p < 4) (hn0 : ∀ k, 0 ≤ n k)
    (hn : ∀ j k, j ≤ k → (4 : ℝ) ^ k * n j ≤ c_n * 4 ^ j * n k)
    (hW0 : W 0 ≤ C * n 0) (hW : ∀ k, W (k + 1) ≤ C * n (k + 1) + p * W k)
    (hWh0 : Wh 0 ≤ r * W 0) (hWh : ∀ k, Wh (k + 1) ≤ Wh k + r * W (k + 1)) :
    ∀ k, W k ≤ 4 * C * c_n / (4 - p) * n k ∧
      Wh k ≤ 16 * r * C * c_n ^ 2 / (3 * (4 - p)) * n k := by
  sorry

/-! ## Layer 5: additive Schwarz preconditioners -/

section AdditiveSchwarz

variable {n : ℕ} {κ : Type*} [Fintype κ] {m : κ → ℕ}

/-- 5.1: the additive Schwarz preconditioner `B = ∑ⱼ Iⱼ Bⱼ⁻¹ Iⱼᵀ` (Brenner–Scott (7.1.7), in
matrix form, Remark 7.1.10). -/
def additiveSchwarz (I : ∀ j, Matrix (Fin n) (Fin (m j)) ℝ)
    (B : ∀ j, Matrix (Fin (m j)) (Fin (m j)) ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  ∑ j, I j * (B j)⁻¹ * (I j)ᵀ

/-- 5.1: the spaces `Iⱼ Vⱼ` span `V` (Brenner–Scott (7.1.9)). -/
def SpansSpace (I : ∀ j, Matrix (Fin n) (Fin (m j)) ℝ) : Prop :=
  ∀ v : Fin n → ℝ, ∃ w : ∀ j, Fin (m j) → ℝ, v = ∑ j, I j *ᵥ w j

/-- 5.1: **the preconditioner is positive definite** (Brenner–Scott, Lemma 7.1.11). -/
theorem additiveSchwarz_posDef {I : ∀ j, Matrix (Fin n) (Fin (m j)) ℝ}
    {B : ∀ j, Matrix (Fin (m j)) (Fin (m j)) ℝ} (hB : ∀ j, (B j).PosDef) (hI : SpansSpace I) :
    (additiveSchwarz I B).PosDef := by
  sorry

/-- 5.1: **the minimum-energy characterisation** (Brenner–Scott, Lemma 7.1.14 with (7.1.18)).
`vᵀ B⁻¹ v` is the least value of `∑ⱼ vⱼᵀ Bⱼ vⱼ` over decompositions `v = ∑ⱼ Iⱼ vⱼ`, attained at
`vⱼ = Bⱼ⁻¹ Iⱼᵀ B⁻¹ v`. -/
theorem isLeast_inv_additiveSchwarz {I : ∀ j, Matrix (Fin n) (Fin (m j)) ℝ}
    {B : ∀ j, Matrix (Fin (m j)) (Fin (m j)) ℝ} (hB : ∀ j, (B j).PosDef) (hI : SpansSpace I)
    (v : Fin n → ℝ) :
    IsLeast {t : ℝ | ∃ w : ∀ j, Fin (m j) → ℝ, v = ∑ j, I j *ᵥ w j ∧
        t = ∑ j, w j ⬝ᵥ (B j *ᵥ w j)} (v ⬝ᵥ ((additiveSchwarz I B)⁻¹ *ᵥ v)) ∧
      (v = ∑ j, I j *ᵥ ((B j)⁻¹ *ᵥ ((I j)ᵀ *ᵥ ((additiveSchwarz I B)⁻¹ *ᵥ v))) ∧
        ∑ j, ((B j)⁻¹ *ᵥ ((I j)ᵀ *ᵥ ((additiveSchwarz I B)⁻¹ *ᵥ v))) ⬝ᵥ
          (B j *ᵥ ((B j)⁻¹ *ᵥ ((I j)ᵀ *ᵥ ((additiveSchwarz I B)⁻¹ *ᵥ v)))) =
          v ⬝ᵥ ((additiveSchwarz I B)⁻¹ *ᵥ v)) := by
  sorry

/-- 5.2: **the preconditioned spectrum is positive** (Brenner–Scott, Theorem 7.1.20, first
assertion). -/
theorem spectrum_additiveSchwarz_mul_pos {A : Matrix (Fin n) (Fin n) ℝ}
    {I : ∀ j, Matrix (Fin n) (Fin (m j)) ℝ} {B : ∀ j, Matrix (Fin (m j)) (Fin (m j)) ℝ}
    (hA : A.PosDef) (hB : ∀ j, (B j).PosDef) (hI : SpansSpace I) :
    ∀ μ ∈ spectrum ℝ (additiveSchwarz I B * A), 0 < μ := by
  sorry

/-- 5.2: **the spectral bounds** (Brenner–Scott, Theorem 7.1.20, (7.1.21)–(7.1.22)). If every
`v` has a decomposition with `∑ⱼ vⱼᵀ Bⱼ vⱼ ≤ K₀ vᵀ A v` and every decomposition satisfies
`vᵀ A v ≤ K₁ ∑ⱼ vⱼᵀ Bⱼ vⱼ`, then `K₀⁻¹ B⁻¹ ≤ A ≤ K₁ B⁻¹` and the spectrum of `B A` lies in
`[K₀⁻¹, K₁]`. -/
theorem additiveSchwarz_spectral_bounds {A : Matrix (Fin n) (Fin n) ℝ}
    {I : ∀ j, Matrix (Fin n) (Fin (m j)) ℝ} {B : ∀ j, Matrix (Fin (m j)) (Fin (m j)) ℝ}
    (hA : A.PosDef) (hB : ∀ j, (B j).PosDef) {K₀ K₁ : ℝ}
    (h₀ : ∀ v : Fin n → ℝ, ∃ w : ∀ j, Fin (m j) → ℝ, v = ∑ j, I j *ᵥ w j ∧
      ∑ j, w j ⬝ᵥ (B j *ᵥ w j) ≤ K₀ * (v ⬝ᵥ (A *ᵥ v)))
    (h₁ : ∀ w : ∀ j, Fin (m j) → ℝ, (∑ j, I j *ᵥ w j) ⬝ᵥ (A *ᵥ ∑ j, I j *ᵥ w j) ≤
      K₁ * ∑ j, w j ⬝ᵥ (B j *ᵥ w j)) :
    (A - K₀⁻¹ • (additiveSchwarz I B)⁻¹).PosSemidef ∧
      (K₁ • (additiveSchwarz I B)⁻¹ - A).PosSemidef ∧
      ∀ μ ∈ spectrum ℝ (additiveSchwarz I B * A), K₀⁻¹ ≤ μ ∧ μ ≤ K₁ := by
  sorry

/-- 5.3: **conjugate gradients with an additive Schwarz preconditioner** (Brenner–Scott,
Theorem 7.1.20 with the preconditioned conjugate gradient bound of
KrylovSubspaceMethodsAndOptimalRelaxation §6.3). Under the hypotheses of
`additiveSchwarz_spectral_bounds`, every `k`-th preconditioned iterate with preconditioner
matrix `B⁻¹` satisfies `‖x − A⁻¹ b‖_A ≤ 2 ((√κ − 1)/(√κ + 1))^k ‖x₀ − A⁻¹ b‖_A` with
`κ = K₀ K₁`. -/
theorem IsPCGIterate.energyNorm_sub_le_additiveSchwarz {A : Matrix (Fin n) (Fin n) ℝ}
    {I : ∀ j, Matrix (Fin n) (Fin (m j)) ℝ} {B : ∀ j, Matrix (Fin (m j)) (Fin (m j)) ℝ}
    (hA : A.PosDef) (hB : ∀ j, (B j).PosDef) {K₀ K₁ : ℝ}
    (h₀ : ∀ v : Fin n → ℝ, ∃ w : ∀ j, Fin (m j) → ℝ, v = ∑ j, I j *ᵥ w j ∧
      ∑ j, w j ⬝ᵥ (B j *ᵥ w j) ≤ K₀ * (v ⬝ᵥ (A *ᵥ v)))
    (h₁ : ∀ w : ∀ j, Fin (m j) → ℝ, (∑ j, I j *ᵥ w j) ⬝ᵥ (A *ᵥ ∑ j, I j *ᵥ w j) ≤
      K₁ * ∑ j, w j ⬝ᵥ (B j *ᵥ w j))
    {b x₀ x : Fin n → ℝ} {k : ℕ} (hx : IsPCGIterate A (additiveSchwarz I B)⁻¹ b x₀ k x) :
    energyNorm A (x - A⁻¹ *ᵥ b) ≤
      2 * ((√(K₀ * K₁) - 1) / (√(K₀ * K₁) + 1)) ^ k * energyNorm A (x₀ - A⁻¹ *ᵥ b) := by
  sorry

end AdditiveSchwarz

/-! ## Layer 6: successive subspace correction (Xu–Zikatanov) -/

section SubspaceCorrection

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]

/-- 6.1: the error operator `(I − P_{n−1}) ⋯ (I − P₀)` of successive corrections `P₀, …, P_{n−1}`
taken in increasing index order. -/
def sweep {n : ℕ} (P : Fin n → V →L[ℝ] V) : V →L[ℝ] V :=
  (List.finRange n).foldl (fun E i ↦ (1 - P i) * E) 1

/-- 6.1: the Xu–Zikatanov constant (Xu–Zikatanov (4.26) with Theorem 4.5):
`c₀ = sup_{‖v‖=1} inf_{v = ∑ vᵢ} ∑ᵢ ‖Pᵢ ∑_{j>i} vⱼ‖²`, where `Pᵢ` is the orthogonal projection
on `Wᵢ` and the infimum runs over decompositions with `vᵢ ∈ Wᵢ`. -/
def xzConstant {n : ℕ} (W : Fin n → Submodule ℝ V) : ℝ :=
  sSup ((fun v : V => sInf {s : ℝ | ∃ w : ∀ i, W i, v = ∑ i, (w i : V) ∧
      s = ∑ i, ‖(W i).starProjection (∑ j ∈ Finset.univ.filter (i < ·), (w j : V))‖ ^ 2}) ''
    {v : V | ‖v‖ = 1})

/-- 6.1: **the Xu–Zikatanov identity** (Xu–Zikatanov, Theorem 4.5 with (4.26)). For subspaces
spanning `V`, the exact successive subspace correction satisfies
`‖(I − P_{n−1}) ⋯ (I − P₀)‖² = 1 − 1/(1 + c₀)`, and this is `< 1`. -/
theorem norm_sweep_sq_eq_xuZikatanov {n : ℕ} (W : Fin n → Submodule ℝ V) (hW : ⨆ i, W i = ⊤) :
    ‖sweep (fun i => (W i).starProjection)‖ ^ 2 = 1 - 1 / (1 + xzConstant W) ∧
      ‖sweep (fun i => (W i).starProjection)‖ < 1 := by
  sorry

/-- 6.2: the symmetrisation `T̄ = T + T* − T* T` of a smoother `T = R A` in the energy space. -/
def symmetrized (T : V →L[ℝ] V) : V →L[ℝ] V :=
  T + ContinuousLinearMap.adjoint T - ContinuousLinearMap.adjoint T * T

/-- Check (6.2): `I − T̄ = (I − T)* (I − T)` (Xu–Zikatanov (4.6)). -/
theorem one_sub_symmetrized (T : V →L[ℝ] V) :
    1 - symmetrized T = ContinuousLinearMap.adjoint (1 - T) * (1 - T) := by
  simp only [symmetrized, map_sub, ContinuousLinearMap.adjoint_one, sub_mul, mul_sub, one_mul,
    mul_one]
  abel

/-- 6.2: **convergence of the smoother** (Xu–Zikatanov, Theorem 4.1(a)). `‖I − T‖ < 1` in the
energy norm exactly when `T̄` is positive definite. -/
theorem norm_one_sub_lt_one_iff (T : V →L[ℝ] V) :
    ‖1 - T‖ < 1 ↔ ∀ v : V, v ≠ 0 → 0 < ⟪symmetrized T v, v⟫_ℝ := by
  sorry

/-- 6.2: the two-level constant (Xu–Zikatanov (5.16)):
`K(V_c) = sup_{‖v‖=1} inf_{v_c ∈ V_c} ⟨T̄⁻¹ (v − v_c), v − v_c⟩`. -/
def twoLevelConstant (T : V →L[ℝ] V) (Vc : Submodule ℝ V) : ℝ :=
  sSup ((fun v : V => sInf (Set.range fun w : Vc =>
      ⟪Ring.inverse (symmetrized T) (v - w), v - w⟫_ℝ)) '' {v : V | ‖v‖ = 1})

/-- 6.2: **the two-level identity** (Xu–Zikatanov, Theorem 5.3, definite case). If
`‖I − T‖ < 1` and `V_c ≠ V`, the exact two-level method with coarse space `V_c` satisfies
`‖(I − T)(I − Π_c)‖² = 1 − 1/K(V_c)`. -/
theorem norm_twoLevel_sq_eq_coarseOptimization {T : V →L[ℝ] V} (hT : ‖1 - T‖ < 1)
    {Vc : Submodule ℝ V} (hVc : Vc ≠ ⊤) :
    ‖(1 - T) * (1 - Vc.starProjection)‖ ^ 2 = 1 - 1 / twoLevelConstant T Vc := by
  sorry

/-- Check (6.3): `T̄` is self-adjoint. -/
theorem isSelfAdjoint_symmetrized (T : V →L[ℝ] V) : IsSelfAdjoint (symmetrized T) := by
  rw [IsSelfAdjoint, ContinuousLinearMap.star_eq_adjoint]
  simp only [symmetrized, map_sub, map_add, ContinuousLinearMap.adjoint_adjoint,
    ContinuousLinearMap.mul_def, ContinuousLinearMap.adjoint_comp]
  abel

/-- 6.3: **the optimal coarse space** (Xu–Zikatanov, Theorem 5.6). For every `T`, let
`dim V = n` and `n_c < n`, and let `μ_{n−1} ≤ ⋯ ≤ μ₀` be the eigenvalues of `T̄` in Mathlib's
decreasing order. Among coarse spaces of dimension `n_c`, the least value of
`‖(I − T)(I − Π_c)‖²` is `1 − μ_{n−1−n_c}` (the `(n_c+1)`-st smallest eigenvalue), attained by the
span of the eigenvectors of the `n_c` smallest eigenvalues. -/
theorem isLeast_twoLevel_coarseSpace {T : V →L[ℝ] V} {n nc : ℕ}
    (hn : Module.finrank ℝ V = n) (hnc : nc < n) :
    IsLeast ((fun Vc : Submodule ℝ V => ‖(1 - T) * (1 - Vc.starProjection)‖ ^ 2) ''
        {Vc | Module.finrank ℝ Vc = nc})
        (1 - (isSelfAdjoint_symmetrized T).isSymmetric.eigenvalues hn ⟨n - 1 - nc, by omega⟩) ∧
      ‖(1 - T) * (1 - (Submodule.span ℝ ((isSelfAdjoint_symmetrized T).isSymmetric.eigenvectorBasis
          hn '' {i | n - nc ≤ (i : ℕ)})).starProjection)‖ ^ 2 =
        1 - (isSelfAdjoint_symmetrized T).isSymmetric.eigenvalues hn ⟨n - 1 - nc, by omega⟩ := by
  sorry

end SubspaceCorrection

/-! ## Layer 7: the abstract Schwarz theory (Toselli–Widlund) -/

section AbstractSchwarz

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  {N : ℕ} {Vi : Fin (N + 1) → Type*} [∀ i, NormedAddCommGroup (Vi i)]
  [∀ i, InnerProductSpace ℝ (Vi i)] [∀ i, FiniteDimensional ℝ (Vi i)]

/-- 7.1: the Schwarz projection-like operator `Pᵢ = Rᵢᵀ P̃ᵢ` with `P̃ᵢ = (Rᵢᵀ)*`, where the inner
product of `V` is `a` and that of `Vᵢ` is `ãᵢ` (Toselli–Widlund, §2.2). -/
def schwarzOp (Rt : ∀ i, Vi i →L[ℝ] V) (i : Fin (N + 1)) : V →L[ℝ] V :=
  Rt i ∘L ContinuousLinearMap.adjoint (Rt i)

/-- 7.1: stable decomposition (Toselli–Widlund, Assumption 2.2). -/
def IsStableDecomposition (Rt : ∀ i, Vi i →L[ℝ] V) (C₀ : ℝ) : Prop :=
  ∀ u : V, ∃ w : ∀ i, Vi i, u = ∑ i, Rt i (w i) ∧ ∑ i, ‖w i‖ ^ 2 ≤ C₀ ^ 2 * ‖u‖ ^ 2

/-- 7.1: strengthened Cauchy–Schwarz inequalities among the local spaces `1, …, N`
(Toselli–Widlund, Assumption 2.3), with `0 ≤ εᵢⱼ ≤ 1`. -/
def IsStrengthenedCauchySchwarz (Rt : ∀ i, Vi i →L[ℝ] V) (ε : Matrix (Fin N) (Fin N) ℝ) : Prop :=
  (∀ i j, 0 ≤ ε i j ∧ ε i j ≤ 1) ∧
    ∀ i j (u : Vi i.succ) (v : Vi j.succ),
      |⟪Rt i.succ u, Rt j.succ v⟫_ℝ| ≤ ε i j * ‖Rt i.succ u‖ * ‖Rt j.succ v‖

/-- 7.1: local stability (Toselli–Widlund, Assumption 2.4): `a(Rᵢᵀuᵢ, Rᵢᵀuᵢ) ≤ ω ãᵢ(uᵢ, uᵢ)` on
the range of `P̃ᵢ`. -/
def IsLocallyStable (Rt : ∀ i, Vi i →L[ℝ] V) (ω : ℝ) : Prop :=
  0 < ω ∧ ∀ i, ∀ u ∈ Set.range (ContinuousLinearMap.adjoint (Rt i)),
    ‖Rt i u‖ ^ 2 ≤ ω * ‖u‖ ^ 2

/-- 7.2: **the lower bound** (Toselli–Widlund, Lemma 2.5, (2.12)–(2.13)). Under a stable
decomposition, `a(P_ad u, u) ≥ C₀⁻² a(u, u)`, and `a(P_ad⁻¹ u, u)` is the least value of
`∑ᵢ ãᵢ(uᵢ, uᵢ)` over decompositions `u = ∑ᵢ Rᵢᵀ uᵢ`. -/
theorem schwarz_lower {Rt : ∀ i, Vi i →L[ℝ] V} {C₀ : ℝ} (h : IsStableDecomposition Rt C₀) :
    (∀ u : V, (C₀ ^ 2)⁻¹ * ‖u‖ ^ 2 ≤ ⟪(∑ i, schwarzOp Rt i) u, u⟫_ℝ) ∧
      ∀ u : V, IsLeast {t : ℝ | ∃ w : ∀ i, Vi i, u = ∑ i, Rt i (w i) ∧ t = ∑ i, ‖w i‖ ^ 2}
        ⟪Ring.inverse (∑ i, schwarzOp Rt i) u, u⟫_ℝ := by
  sorry

section Norms

open scoped Matrix.Norms.L2Operator

/-- 7.2: **the upper bound** (Toselli–Widlund, Lemma 2.6). Under Assumptions 2.3 and 2.4,
`‖Pᵢ‖ ≤ ω` for each `i` and `a(P_ad u, u) ≤ ω (‖ε‖ + 1) a(u, u)`; the spectral norm `‖ε‖` is
`ρ(ε)` for symmetric `ε`. -/
theorem schwarz_upper {Rt : ∀ i, Vi i →L[ℝ] V} {ε : Matrix (Fin N) (Fin N) ℝ} {ω : ℝ}
    (hε : IsStrengthenedCauchySchwarz Rt ε) (hω : IsLocallyStable Rt ω) :
    (∀ i, ‖schwarzOp Rt i‖ ≤ ω) ∧
      ∀ u : V, ⟪(∑ i, schwarzOp Rt i) u, u⟫_ℝ ≤ ω * (‖ε‖ + 1) * ‖u‖ ^ 2 := by
  sorry

/-- 7.2: **the condition number bound** (Toselli–Widlund, Theorem 2.7). Under Assumptions
2.2–2.4 the spectrum of `P_ad` lies in `[C₀⁻², ω (‖ε‖ + 1)]`. -/
theorem spectrum_schwarz_subset {Rt : ∀ i, Vi i →L[ℝ] V} {C₀ ω : ℝ}
    {ε : Matrix (Fin N) (Fin N) ℝ} (h₀ : IsStableDecomposition Rt C₀)
    (hε : IsStrengthenedCauchySchwarz Rt ε) (hω : IsLocallyStable Rt ω) :
    spectrum ℝ (∑ i, schwarzOp Rt i) ⊆ Set.Icc ((C₀ ^ 2)⁻¹) (ω * (‖ε‖ + 1)) := by
  sorry

/-- 7.3: **the multiplicative Schwarz bound** (Toselli–Widlund, Theorem 2.9). Under Assumptions
2.2–2.4 with `ω < 2` and `C₀ > 0`, the error operator `E = (I − P_N) ⋯ (I − P₀)` satisfies
`‖E‖² ≤ 1 − (2 − ω)/((2 ω̃² ‖ε‖² + 1) C₀²)` with `ω̃ = max(1, ω)`, and the bound is below `1`. -/
theorem norm_sweep_schwarz_sq_le {Rt : ∀ i, Vi i →L[ℝ] V} {C₀ ω : ℝ}
    {ε : Matrix (Fin N) (Fin N) ℝ} (hC₀ : 0 < C₀) (h₀ : IsStableDecomposition Rt C₀)
    (hε : IsStrengthenedCauchySchwarz Rt ε) (hω : IsLocallyStable Rt ω) (hω2 : ω < 2) :
    ‖sweep (schwarzOp Rt)‖ ^ 2 ≤ 1 - (2 - ω) / ((2 * max 1 ω ^ 2 * ‖ε‖ ^ 2 + 1) * C₀ ^ 2) ∧
      1 - (2 - ω) / ((2 * max 1 ω ^ 2 * ‖ε‖ ^ 2 + 1) * C₀ ^ 2) < 1 := by
  sorry

/-- 7.4: **colouring** (Toselli–Widlund, Lemma 2.10). A symmetric matrix with entries in
`[0, 1]` and at most `N_c` nonzero entries in each row has spectral norm at most `N_c`. -/
theorem norm_le_of_card_row_support_le {ε : Matrix (Fin N) (Fin N) ℝ} (hsymm : εᵀ = ε)
    (h01 : ∀ i j, 0 ≤ ε i j ∧ ε i j ≤ 1) {Nc : ℕ}
    (hrow : ∀ i, (Finset.univ.filter fun j => ε i j ≠ 0).card ≤ Nc) :
    ‖ε‖ ≤ Nc := by
  sorry

end Norms

end AbstractSchwarz

/-! ## Layer 8: nonoverlapping methods -/

section BDDC

variable {Hs Ws : Type*} [NormedAddCommGroup Hs] [InnerProductSpace ℝ Hs] [FiniteDimensional ℝ Hs]
  [NormedAddCommGroup Ws] [InnerProductSpace ℝ Ws] [FiniteDimensional ℝ Ws]

/-- 8.2: **the averaging bounds** (Brenner–Scott, (7.8.9)–(7.8.11) and the proof of
Lemma 7.8.13, in operator form). If `J : H → W` is an isometric embedding, `E : W → H` satisfies
`E ∘ J = id` and `‖E w‖ ≤ c ‖w‖`, then `‖u‖² ≤ ⟨E E* u, u⟩ ≤ c² ‖u‖²`. -/
theorem bddc_averaging_spectral_bounds (E : Ws →L[ℝ] Hs) (J : Hs →ₗᵢ[ℝ] Ws)
    (hJ : ∀ u, E (J u) = u) {c : ℝ} (hE : ∀ w, ‖E w‖ ≤ c * ‖w‖) (u : Hs) :
    ‖u‖ ^ 2 ≤ ⟪E (ContinuousLinearMap.adjoint E u), u⟫_ℝ ∧
      ⟪E (ContinuousLinearMap.adjoint E u), u⟫_ℝ ≤ c ^ 2 * ‖u‖ ^ 2 := by
  sorry

end BDDC

#check @Matrix.PosDef
#check @Matrix.PosSemidef
#check @Matrix.IsHermitian
#check @Matrix.nonsing_inv_mul
#check @spectrum
#check @ContinuousLinearMap.adjoint
#check @Submodule.starProjection
#check @Ring.inverse
#check @LinearMap.IsSymmetric.eigenvalues
#check @LinearMap.IsSymmetric.eigenvalues_antitone
#check @LinearMap.IsSymmetric.eigenvectorBasis
#check @Matrix.instL2OpNormedRing
#check @Matrix.IsHermitian.eigenvalues

end TauCetiRoadmap.MultilevelAndDomainDecompositionMethods
