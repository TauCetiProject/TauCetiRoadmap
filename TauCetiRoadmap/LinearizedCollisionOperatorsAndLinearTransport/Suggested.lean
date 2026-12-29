import Mathlib
import TauCeti.Analysis.InnerProductSpace.LaxMilgram
import TauCeti.Analysis.InnerProductSpace.LinearPMap.ClosedForm.Basic
import TauCeti.Analysis.Sobolev.WeakDeriv.Basic

/-!
# Suggested statements: linearized collision operators and linear transport

`README.md` is the definitive specification of this roadmap. This file gives suggested forms of its
definitions and of the headline theorems that carry a Lean name; it is not an exhaustive checklist,
and the targets that the README states without a Lean name are targets of the same standing.

Among the targets in prose are the diagonalization for Maxwell molecules (§1.1), which needs the
polar basis of HermiteExpansionsInPolarCoordinates; the finite energy of polynomials, the operators
on the finite-energy space and their harmonic components (§1.5); and the coefficients of Layer 2,
whose Hilbert spaces have to be constructed first and which are transport tensors of
LinearResponseOfCoerciveForms.
-/

namespace TauCetiRoadmap.LinearizedCollisionOperatorsAndLinearTransport

open MeasureTheory Real Module
open scoped ENNReal RealInnerProductSpace Matrix

variable {d : ℕ} {ι : Type*}

/-! ## Copies of definitions of CollisionInvariantsAndHTheorem -/

/-- The velocities `(v', w')` after an elastic collision of particles of masses `m` and `m'` with
velocities `v` and `w`, where `σ` is the direction of the relative velocity after the collision
(§2.1 there). For equal masses it is the `σ`-representation of
FluidMechanicsAndKineticTheoryDictionary. -/
noncomputable def postCollision (m m' : ℝ) (σ v w : EuclideanSpace ℝ (Fin d)) :
    EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) :=
  ((m + m')⁻¹ • (m • v + m' • w) + (m' / (m + m') * ‖v - w‖) • σ,
    (m + m')⁻¹ • (m • v + m' • w) - (m / (m + m') * ‖v - w‖) • σ)

/-- The space of two velocities and a direction, over which the collision integrals are taken. -/
abbrev CollisionSpace (d : ℕ) : Type :=
  (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ×
    Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1

/-- The measure `dv dw dσ`, with the sphere measure of Lebesgue measure. -/
noncomputable def collisionVolume (d : ℕ) : Measure (CollisionSpace d) :=
  ((volume : Measure (EuclideanSpace ℝ (Fin d))).prod volume).prod
    (volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere

/-- The collision invariants `ψ_i(v) = α_i + m_i (⟪b, v⟫ + c ‖v‖²)` of species with masses `m_i`
(§2.2 there): the numbers `α_i` belong to the species, `b` and `c` are common to all. -/
noncomputable def collisionInvariant (m : ι → ℝ) :
    ((ι → ℝ) × EuclideanSpace ℝ (Fin d) × ℝ) →ₗ[ℝ] (ι → EuclideanSpace ℝ (Fin d) → ℝ) where
  toFun x i v := x.1 i + m i * (⟪x.2.1, v⟫ + x.2.2 * ‖v‖ ^ 2)
  map_add' x y := by
    funext i v
    simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply, inner_add_left]
    ring
  map_smul' c x := by
    funext i v
    simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul, RingHom.id_apply,
      real_inner_smul_left]
    ring

/-- The Maxwellian of particle mass `m`, number density `ρ`, inverse temperature `β` and mean
velocity `u`. For `m = 1` it is the Maxwellian of mass `ρ` of HardSphereDynamicsAndKineticLimits
§9.7. -/
noncomputable def maxwellian (m ρ β : ℝ) (u v : EuclideanSpace ℝ (Fin d)) : ℝ :=
  ρ * (m * β / (2 * π)) ^ ((d : ℝ) / 2) * exp (-(m * β * ‖v - u‖ ^ 2 / 2))

/-- A collision kernel `B(r, cos θ)` at the relative speed `‖v - w‖` and the deflection angle
between `v - w` and `σ`. -/
noncomputable def kernelAt (B : ℝ → ℝ → ℝ≥0∞) (p : CollisionSpace d) : ℝ≥0∞ :=
  B ‖p.1.1 - p.1.2‖ ⟪‖p.1.1 - p.1.2‖⁻¹ • (p.1.1 - p.1.2), (p.2 : EuclideanSpace ℝ (Fin d))⟫

/-- The Landau kernel `a(z) = α(|z|)(|z|² I − z ⊗ z)` of an interaction weight `α`: a copy of the
definition in FluidMechanicsAndKineticTheoryDictionary §6.4. -/
noncomputable def landauKernel (α : ℝ → ℝ) (z : EuclideanSpace ℝ (Fin d)) :
    Matrix (Fin d) (Fin d) ℝ :=
  α ‖z‖ • (‖z‖ ^ 2 • (1 : Matrix (Fin d) (Fin d) ℝ) - Matrix.vecMulVec z z)

/-- The quadratic form of the linearized Boltzmann operators about the densities `M i` (§4.1 there).
-/
noncomputable def boltzmannForm [Fintype ι] (m : ι → ℝ) (B : ι → ι → ℝ → ℝ → ℝ≥0∞)
    (M h : ι → EuclideanSpace ℝ (Fin d) → ℝ) : ℝ≥0∞ :=
  4⁻¹ * ∑ i, ∑ j, ∫⁻ p, kernelAt (B i j) p * ENNReal.ofReal (M i p.1.1 * M j p.1.2 *
    (h i (postCollision (m i) (m j) p.2 p.1.1 p.1.2).1 +
      h j (postCollision (m i) (m j) p.2 p.1.1 p.1.2).2 - h i p.1.1 - h j p.1.2) ^ 2)
    ∂collisionVolume d

/-- The quadratic form of the linearized Landau operators about the densities `M i`, for functions
`G i` in the place of the gradients of the perturbations `h i` (§4.1 there). -/
noncomputable def landauForm [Fintype ι] (m : ι → ℝ) (α : ι → ι → ℝ → ℝ)
    (M : ι → EuclideanSpace ℝ (Fin d) → ℝ)
    (G : ι → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) : ℝ≥0∞ :=
  2⁻¹ * ∑ i, ∑ j, ∫⁻ p : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d),
    ENNReal.ofReal (M i p.1 * M j p.2 *
      (((m i)⁻¹ • G i p.1 - (m j)⁻¹ • G j p.2) ⬝ᵥ
        landauKernel (α i j) (p.1 - p.2) *ᵥ ((m i)⁻¹ • G i p.1 - (m j)⁻¹ • G j p.2)))

/-! ## Layer 1: the linearized collision operators -/

/-- A function on the velocity space of one gas with particles of unit mass that is square
integrable for the Maxwellian weight `M` and orthogonal to the collision invariants. -/
structure IsOrthogonalPerturbation (M h : EuclideanSpace ℝ (Fin d) → ℝ) : Prop where
  /-- The function is measurable. -/
  aestronglyMeasurable : AEStronglyMeasurable h
  /-- The function is square integrable for the weight. -/
  integrable_sq : Integrable fun v => h v ^ 2 * M v
  /-- The function is orthogonal to the collision invariants. -/
  integral_eq_zero : ∀ x, ∫ v, h v * collisionInvariant (fun _ : Unit => 1) x () v * M v = 0

-- The Gaussian factor of the Fourier transforms in the diagonalization for Maxwell molecules
-- (README §1.1), from which the constants of the next two theorems are computed.
#check @fourier_gaussian_innerProductSpace'

/-- **The spectral gap of the linearized Boltzmann operator for Maxwell molecules**
(README §1.2), for one gas of unit density. The constant is half the momentum-transfer integral of
the angular kernel. -/
theorem boltzmannForm_gap_maxwellMolecules (hd : 2 ≤ d) {b : ℝ → ℝ≥0∞} (hb : Measurable b)
    {β : ℝ} (hβ : 0 < β) {u e : EuclideanSpace ℝ (Fin d)} (he : ‖e‖ = 1)
    {h : EuclideanSpace ℝ (Fin d) → ℝ} (hh : IsOrthogonalPerturbation (maxwellian 1 1 β u) h) :
    2⁻¹ * (∫⁻ σ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1,
          ENNReal.ofReal (1 - ⟪e, (σ : EuclideanSpace ℝ (Fin d))⟫ ^ 2) *
            b ⟪e, (σ : EuclideanSpace ℝ (Fin d))⟫ ∂volume.toSphere) *
        ENNReal.ofReal (∫ v, h v ^ 2 * maxwellian 1 1 β u v) ≤
      boltzmannForm (ι := Unit) (fun _ => 1) (fun _ _ _ => b) (fun _ => maxwellian 1 1 β u)
        fun _ => h := by
  sorry

/-- **The spectral gap of the linearized Landau operator for Maxwell molecules** (README §1.2), for
one gas of unit density and the weight `α = 1`. -/
theorem landauForm_gap_maxwellMolecules (hd : 2 ≤ d) {β : ℝ} (hβ : 0 < β)
    {u : EuclideanSpace ℝ (Fin d)} {h : EuclideanSpace ℝ (Fin d) → ℝ}
    {G : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)}
    (hh : IsOrthogonalPerturbation (maxwellian 1 1 β u) h)
    (hG : TauCeti.HasWeakFDerivOn volume ⊤ h fun v => innerSL ℝ (G v)) :
    ENNReal.ofReal (4 * (d - 1) * ∫ v, h v ^ 2 * maxwellian 1 1 β u v) ≤
      landauForm (ι := Unit) (fun _ => 1) (fun _ _ _ => 1) (fun _ => maxwellian 1 1 β u)
        fun _ => G := by
  sorry

/-- **The spectral gap of the linearized Boltzmann operator for hard potentials** (README §1.3;
Baranger–Mouhot, Theorem 1.1). -/
theorem boltzmannForm_gap_hardPotentials (hd : 2 ≤ d) {β : ℝ} (hβ : 0 < β) (R : ℝ)
    {c₀ κ : ℝ≥0∞} (hc₀ : c₀ ≠ 0) (hκ : κ ≠ 0) :
    ∃ c : ℝ, 0 < c ∧ ∀ Φ b : ℝ → ℝ≥0∞, Measurable Φ → Measurable b →
      (∀ s, R ≤ s → c₀ ≤ Φ s) →
      (κ ≤ ⨅ (σ₁ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1)
        (σ₂ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1),
      ∫⁻ σ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1,
        min (b ⟪(σ₁ : EuclideanSpace ℝ (Fin d)), (σ : EuclideanSpace ℝ (Fin d))⟫)
          (b ⟪(σ₂ : EuclideanSpace ℝ (Fin d)), (σ : EuclideanSpace ℝ (Fin d))⟫)
        ∂volume.toSphere) →
      ∀ (u : EuclideanSpace ℝ (Fin d)) (h : EuclideanSpace ℝ (Fin d) → ℝ),
        IsOrthogonalPerturbation (maxwellian 1 1 β u) h →
      ENNReal.ofReal (c * ∫ v, h v ^ 2 * maxwellian 1 1 β u v) ≤
        boltzmannForm (ι := Unit) (fun _ => 1) (fun _ _ s t => Φ s * b t)
          (fun _ => maxwellian 1 1 β u) fun _ => h := by
  sorry

/-- **Comparison of the linearized Boltzmann and Landau forms** (README §1.3). -/
theorem boltzmannForm_le_landauForm (hd : 2 ≤ d) {β : ℝ} (hβ : 0 < β)
    {u e : EuclideanSpace ℝ (Fin d)} (he : ‖e‖ = 1) {α : ℝ → ℝ} (hα : Measurable α)
    (hα₀ : ∀ s, 0 ≤ α s) {Φ b : ℝ → ℝ≥0∞} (hΦ : Measurable Φ) (hb : Measurable b)
    (hΦα : ∀ s, 0 < s → Φ s ≤ ENNReal.ofReal (α s)) {h : EuclideanSpace ℝ (Fin d) → ℝ}
    {G : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)}
    (hG : TauCeti.HasWeakFDerivOn volume ⊤ h fun v => innerSL ℝ (G v)) :
    boltzmannForm (ι := Unit) (fun _ => 1) (fun _ _ s t => Φ s * b t)
        (fun _ => maxwellian 1 1 β u) (fun _ => h) ≤
      ENNReal.ofReal (1 / (8 * (d - 1))) *
          (∫⁻ σ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1,
            ENNReal.ofReal (arccos ⟪e, (σ : EuclideanSpace ℝ (Fin d))⟫ ^ 2) *
              b ⟪e, (σ : EuclideanSpace ℝ (Fin d))⟫ ∂volume.toSphere) *
        landauForm (ι := Unit) (fun _ => 1) (fun _ _ => α) (fun _ => maxwellian 1 1 β u)
          fun _ => G := by
  sorry

/-- **The spectral gap of the linearized Landau operator for hard potentials** (README §1.3;
Baranger–Mouhot, Theorem 1.2). -/
theorem landauForm_gap_hardPotentials (hd : 2 ≤ d) {β : ℝ} (hβ : 0 < β) (R : ℝ) {c₀ : ℝ}
    (hc₀ : 0 < c₀) :
    ∃ c : ℝ, 0 < c ∧ ∀ α : ℝ → ℝ, Measurable α → (∀ s, 0 ≤ α s) → (∀ s, R ≤ s → c₀ ≤ α s) →
      ∀ (u : EuclideanSpace ℝ (Fin d)) (h : EuclideanSpace ℝ (Fin d) → ℝ)
        (G : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)),
        IsOrthogonalPerturbation (maxwellian 1 1 β u) h →
        TauCeti.HasWeakFDerivOn volume ⊤ h (fun v => innerSL ℝ (G v)) →
      ENNReal.ofReal (c * ∫ v, h v ^ 2 * maxwellian 1 1 β u v) ≤
        landauForm (ι := Unit) (fun _ => 1) (fun _ _ => α) (fun _ => maxwellian 1 1 β u)
          fun _ => G := by
  sorry

/-- **Weighted coercivity of the linearized Boltzmann form** (README §1.4; Mouhot, Theorem 1.1). -/
theorem boltzmannForm_ge_weighted (hd : 2 ≤ d) {β : ℝ} (hβ : 0 < β)
    (u : EuclideanSpace ℝ (Fin d)) {γ : ℝ} (hγ : -(d : ℝ) < γ) (hγ' : γ ≤ 1) {C κ : ℝ≥0∞}
    (hC : C ≠ 0) (hκ : κ ≠ 0) :
    ∃ c : ℝ≥0∞, c ≠ 0 ∧ ∀ Φ b : ℝ → ℝ≥0∞, Measurable Φ → Measurable b →
      (∀ s, 0 < s → C * ENNReal.ofReal (s ^ γ) ≤ Φ s) →
      (κ ≤ ⨅ (σ₁ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1)
        (σ₂ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1),
      ∫⁻ σ : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1,
        min (b ⟪(σ₁ : EuclideanSpace ℝ (Fin d)), (σ : EuclideanSpace ℝ (Fin d))⟫)
          (b ⟪(σ₂ : EuclideanSpace ℝ (Fin d)), (σ : EuclideanSpace ℝ (Fin d))⟫)
        ∂volume.toSphere) →
      ∀ h : EuclideanSpace ℝ (Fin d) → ℝ, IsOrthogonalPerturbation (maxwellian 1 1 β u) h →
      c * (∫⁻ v, ENNReal.ofReal ((1 + ‖v‖ ^ 2) ^ (γ / 2) * h v ^ 2 * maxwellian 1 1 β u v)) ≤
        boltzmannForm (ι := Unit) (fun _ => 1) (fun _ _ s t => Φ s * b t)
          (fun _ => maxwellian 1 1 β u) fun _ => h := by
  sorry

/-- **Weighted coercivity of the linearized Landau form** (README §1.4; Mouhot, Theorem 1.3). The
Coulomb interaction in dimension three is `γ = -3`. -/
theorem landauForm_ge_weighted (hd : 2 ≤ d) {β : ℝ} (hβ : 0 < β) (u : EuclideanSpace ℝ (Fin d))
    {γ : ℝ} (hγ : -(d : ℝ) ≤ γ) (hγ' : γ ≤ 1) {C : ℝ} (hC : 0 < C) :
    ∃ c : ℝ≥0∞, c ≠ 0 ∧ ∀ α : ℝ → ℝ, Measurable α → (∀ s, 0 ≤ α s) →
      (∀ s, 0 < s → C * s ^ γ ≤ α s) →
      ∀ (h : EuclideanSpace ℝ (Fin d) → ℝ)
        (G : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)),
        IsOrthogonalPerturbation (maxwellian 1 1 β u) h →
        TauCeti.HasWeakFDerivOn volume ⊤ h (fun v => innerSL ℝ (G v)) →
      c * (∫⁻ v, ENNReal.ofReal (((1 + ‖v‖ ^ 2) ^ (γ / 2) * ‖G v‖ ^ 2 +
          (1 + ‖v‖ ^ 2) ^ (1 + γ / 2) * h v ^ 2) * maxwellian 1 1 β u v)) ≤
        landauForm (ι := Unit) (fun _ => 1) (fun _ _ => α) (fun _ => maxwellian 1 1 β u)
          fun _ => G := by
  sorry

/-- **A form core of the Landau form** (README §1.4): for the weight `s ^ γ`, a function of finite
energy is approximated by smooth compactly supported functions, in the Gaussian `L²` and for the
form. -/
theorem exists_landauForm_sub_lt (hd : 2 ≤ d) {β : ℝ} (hβ : 0 < β) (u : EuclideanSpace ℝ (Fin d))
    {γ : ℝ} (hγ : -(d : ℝ) ≤ γ) (hγ' : γ ≤ 1) {h : EuclideanSpace ℝ (Fin d) → ℝ}
    {G : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)} (hh : AEStronglyMeasurable h)
    (hh' : Integrable fun v => h v ^ 2 * maxwellian 1 1 β u v)
    (hG : TauCeti.HasWeakFDerivOn volume ⊤ h fun v => innerSL ℝ (G v))
    (hfin : landauForm (ι := Unit) (fun _ => 1) (fun _ _ s => s ^ γ) (fun _ => maxwellian 1 1 β u)
      (fun _ => G) ≠ ∞) {ε : ℝ} (hε : 0 < ε) :
    ∃ k : EuclideanSpace ℝ (Fin d) → ℝ, ContDiff ℝ (⊤ : ℕ∞) k ∧ HasCompactSupport k ∧
      ∫ v, (h v - k v) ^ 2 * maxwellian 1 1 β u v < ε ∧
      landauForm (ι := Unit) (fun _ => 1) (fun _ _ s => s ^ γ) (fun _ => maxwellian 1 1 β u)
        (fun _ v => G v - gradient k v) < ENNReal.ofReal ε := by
  sorry

/-- **No spectral gap for soft potentials** (README §1.4): for the Landau form with the weight
`s ^ γ`, `γ < -2`, which includes the Coulomb interaction in dimension three. -/
theorem landauForm_no_gap {β : ℝ} (hβ : 0 < β) (u : EuclideanSpace ℝ (Fin d)) {γ : ℝ}
    (hγ : -(d : ℝ) ≤ γ) (hγ' : γ < -2) {c : ℝ} (hc : 0 < c) :
    ∃ h : EuclideanSpace ℝ (Fin d) → ℝ, ContDiff ℝ (⊤ : ℕ∞) h ∧
      IsOrthogonalPerturbation (maxwellian 1 1 β u) h ∧
      landauForm (ι := Unit) (fun _ => 1) (fun _ _ s => s ^ γ) (fun _ => maxwellian 1 1 β u)
          (fun _ => gradient h) <
        ENNReal.ofReal (c * ∫ v, h v ^ 2 * maxwellian 1 1 β u v) := by
  sorry

-- The self-adjoint operator of a form on the space of finite energy, and the operator `G` in the
-- route for the harmonic components (README §1.5).
#check @ContinuousLinearMap.closedFormOperator
#check @ContinuousLinearMap.isSelfAdjoint_closedFormOperator
#check @InnerProductSpace.formSolutionMap

end TauCetiRoadmap.LinearizedCollisionOperatorsAndLinearTransport
