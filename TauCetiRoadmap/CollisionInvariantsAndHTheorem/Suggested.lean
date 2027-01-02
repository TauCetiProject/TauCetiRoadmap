import Mathlib
import TauCeti.Analysis.Sobolev.WeakDeriv.Basic
import TauCeti.Dynamics.HardSphere.Scattering

/-!
# Suggested statements: collision invariants and the H-theorem

`README.md` is the definitive specification of this roadmap. This file gives suggested forms of its
definitions and of the headline theorems that carry a Lean name; it is not an exhaustive checklist,
and the targets that the README states without a Lean name are targets of the same standing.

`postCollision_eq_scatter` has its proof here, to be moved as it stands. Prose targets that need a
construction first are the finite-energy space of §4.1 and the operators in weak form of Layer 3.

The README also uses, from Mathlib and Tau Ceti, `AnalyticOnNhd`,
`GaussianFourier.integral_cexp_neg_mul_sq_norm_add`, `InformationTheory.klDiv`,
`InformationTheory.klDiv_eq_zero_iff`,
`LinearMap.exists_mem_center_apply_eq_smul_of_forall_notLinearIndependent`, `MeasureTheory.Lp`,
`MeasureTheory.Lp.fourierTransformₗᵢ`, `MeasureTheory.Measure.IsAddHaarMeasure`,
`MeasureTheory.Measure.addHaar_affineSubspace`, `MeasureTheory.Measure.ae_ae_of_ae_prod`,
`MeasureTheory.Measure.ext_of_charFun`, `MeasureTheory.Measure.toSphere`,
`MeasureTheory.TendstoInMeasure`, `MeasureTheory.convolution`, `MeasureTheory.lintegral`,
`Module.finrank`, `Real.log`, `Submodule.reflection`, `TauCeti.HardSphere.det_scatter`,
`TauCeti.HardSphere.measurePreserving_scatter`, `TauCeti.HasWeakFDerivOn.exists_ae_eq_const`,
`TauCeti.W1p.gradient_ae_eq_zero_on_level_set`, `fourier_gaussian_innerProductSpace'`, `gradient`
and `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.
-/

namespace TauCetiRoadmap.CollisionInvariantsAndHTheorem

open MeasureTheory Real Module
open scoped ENNReal RealInnerProductSpace Matrix

/-! ## Layer 1: parallel increments -/

section Parallel

/-- **Maps with parallel increments** (README §1.1). On a vector space of dimension at least two, a
map `g` whose increments `g v - g w` are multiples of `v - w` is `v ↦ a + c • v`, and conversely. -/
theorem parallel_increments_iff {K V : Type*} [DivisionRing K] [AddCommGroup V] [Module K V]
    (hV : 1 < Module.rank K V) {g : V → V} :
    (∀ v w, ∃ k : K, g v - g w = k • (v - w)) ↔ ∃ (a : V) (c : K), ∀ v, g v = a + c • v := by
  sorry

/-- **Parallel increments for almost all pairs** (README §1.2). The measure charges no line; the
map `g` is not assumed measurable. -/
theorem ae_eq_add_smul_of_ae_parallel {V : Type*} [AddCommGroup V] [Module ℝ V]
    [MeasurableSpace V] {μ : Measure V} [SFinite μ]
    (hμ : ∀ a u : V, μ (Set.range fun t : ℝ => a + t • u) = 0) {g : V → V}
    (hg : ∀ᵐ p ∂μ.prod μ, ∃ k : ℝ, g p.1 - g p.2 = k • (p.1 - p.2)) :
    ∃ (a : V) (c : ℝ), ∀ᵐ v ∂μ, g v = a + c • v := by
  sorry

/-- **Parallel increments for a family** (README §1.3). The relation `r` says which members of the
family are compared; it may hold between a member and itself. If every member is compared with some
member and `r` generates one equivalence class, all members are the same map `v ↦ a + c • v`. -/
theorem ae_eq_add_smul_of_ae_parallel_family {V : Type*} [NormedAddCommGroup V]
    [NormedSpace ℝ V] [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
    (hV : 2 ≤ finrank ℝ V) {μ : Measure V} [μ.IsAddHaarMeasure] {ι : Type*} {r : ι → ι → Prop}
    (hr : ∀ i, ∃ j, r i j ∨ r j i) (hr' : ∀ i j, Relation.EqvGen r i j) {g : ι → V → V}
    (hg : ∀ i j, r i j → ∀ᵐ p ∂μ.prod μ, ∃ k : ℝ, g i p.1 - g j p.2 = k • (p.1 - p.2)) :
    ∃ (a : V) (c : ℝ), ∀ i, ∀ᵐ v ∂μ, g i v = a + c • v := by
  sorry

end Parallel

variable {d : ℕ} {ι : Type*}

/-! ## Layer 2: collision invariants -/

/-- The velocities `(v', w')` after an elastic collision of particles of masses `m` and `m'` with
velocities `v` and `w`, where `σ` is the direction of the relative velocity after the collision
(README §2.1). For equal masses it is the `σ`-representation of
FluidMechanicsAndKineticTheoryDictionary. -/
noncomputable def postCollision (m m' : ℝ) (σ v w : EuclideanSpace ℝ (Fin d)) :
    EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) :=
  ((m + m')⁻¹ • (m • v + m' • w) + (m' / (m + m') * ‖v - w‖) • σ,
    (m + m')⁻¹ • (m • v + m' • w) - (m / (m + m') * ‖v - w‖) • σ)

/-- For equal masses and `σ = k - 2⟪k, ω⟫ω`, with `k` the direction of `v - w`, the collision is the
scattering map of Tau Ceti with the normal `ω` (README §2.1). -/
theorem postCollision_eq_scatter {m : ℝ} (hm : 0 < m) (ω v w : EuclideanSpace ℝ (Fin d)) :
    postCollision m m
        (‖v - w‖⁻¹ • (v - w) - (2 * ⟪‖v - w‖⁻¹ • (v - w), ω⟫) • ω) v w =
      TauCeti.HardSphere.scatter ω (v, w) := by
  have h₂ : m / (m + m) = 1 / 2 := by field_simp; ring
  have h₁ : (m + m)⁻¹ • (m • v + m • w) = (1 / 2 : ℝ) • (v + w) := by
    rw [← smul_add, smul_smul, ← h₂]; congr 1; ring
  have h₃ : ‖v - w‖ • (‖v - w‖⁻¹ • (v - w) - (2 * ⟪‖v - w‖⁻¹ • (v - w), ω⟫) • ω) =
      (v - w) - (2 * ⟪v - w, ω⟫) • ω := by
    rcases eq_or_ne v w with rfl | hvw
    · simp
    · have h : ‖v - w‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 hvw)
      rw [smul_sub, smul_smul, smul_smul, real_inner_smul_left, mul_inv_cancel₀ h, one_smul]
      congr 2
      field_simp
  rw [TauCeti.HardSphere.scatter_apply, postCollision, h₁, h₂, mul_smul, h₃]
  ext i <;> simp <;> ring

/-- The space of two velocities and a direction, over which the collision integrals are taken. -/
abbrev CollisionSpace (d : ℕ) : Type :=
  (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) ×
    Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1

/-- The measure `dv dw dσ`, with the sphere measure of Lebesgue measure. -/
noncomputable def collisionVolume (d : ℕ) : Measure (CollisionSpace d) :=
  ((volume : Measure (EuclideanSpace ℝ (Fin d))).prod volume).prod
    (volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere

/-- The collision invariants `ψ_i(v) = α_i + m_i (⟪b, v⟫ + c ‖v‖²)` of species with masses `m_i`
(README §2.2): the numbers `α_i` belong to the species, `b` and `c` are common to all. -/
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

/-- **The dimension of the space of collision invariants** (README §2.2): one for each species,
`d` for the momentum and one for the energy. -/
theorem finrank_range_collisionInvariant [Fintype ι] [Nonempty ι] (hd : 0 < d) {m : ι → ℝ}
    (hm : ∀ i, 0 < m i) :
    finrank ℝ (LinearMap.range (collisionInvariant (d := d) m)) = Fintype.card ι + d + 1 := by
  sorry

/-- **Weakly differentiable collision invariants of the Landau operator** (README §2.3). -/
theorem ae_eq_collisionInvariant_of_parallel (hd : 2 ≤ d) {m : ι → ℝ} (hm : ∀ i, 0 < m i)
    {r : ι → ι → Prop} (hr : ∀ i, ∃ j, r i j ∨ r j i) (hr' : ∀ i j, Relation.EqvGen r i j)
    {ψ : ι → EuclideanSpace ℝ (Fin d) → ℝ}
    {G : ι → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)}
    (hψ : ∀ i, TauCeti.HasWeakFDerivOn volume ⊤ (ψ i) fun v => innerSL ℝ (G i v))
    (hG : ∀ i j, r i j →
      ∀ᵐ p ∂(volume : Measure (EuclideanSpace ℝ (Fin d))).prod volume, ∃ k : ℝ,
        (m i)⁻¹ • G i p.1 - (m j)⁻¹ • G j p.2 = k • (p.1 - p.2)) :
    ∃ x, ∀ i, ψ i =ᵐ[volume] collisionInvariant m x i := by
  sorry

/-- **Sets of angles** (README §2.4). A function on the sphere that has equal values at almost all
pairs whose inner product is in `A` is constant, if `A` gives a set of positive measure. -/
theorem ae_eq_const_of_ae_inner_mem (hd : 2 ≤ d) {A : Set ℝ} (hA : MeasurableSet A)
    {e : EuclideanSpace ℝ (Fin d)} (he : ‖e‖ = 1)
    (hA₀ : (volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere
      {σ | ⟪e, (σ : EuclideanSpace ℝ (Fin d))⟫ ∈ A} ≠ 0)
    {g : Metric.sphere (0 : EuclideanSpace ℝ (Fin d)) 1 → ℝ}
    (hg : AEMeasurable g (volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere)
    (h : ∀ᵐ p ∂(volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere.prod volume.toSphere,
      ⟪(p.1 : EuclideanSpace ℝ (Fin d)), (p.2 : EuclideanSpace ℝ (Fin d))⟫ ∈ A → g p.1 = g p.2) :
    ∃ c : ℝ, ∀ᵐ σ ∂(volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere, g σ = c := by
  sorry

/-- **Measurable collision invariants of the Boltzmann operator** (README §2.4). The conservation
law holds for almost all collisions of the pairs of species related by `r`. -/
theorem ae_eq_collisionInvariant_of_postCollision (hd : 2 ≤ d) {m : ι → ℝ} (hm : ∀ i, 0 < m i)
    {r : ι → ι → Prop} (hr : ∀ i, ∃ j, r i j ∨ r j i) (hr' : ∀ i j, Relation.EqvGen r i j)
    {ψ : ι → EuclideanSpace ℝ (Fin d) → ℝ} (hψ : ∀ i, AEMeasurable (ψ i))
    (h : ∀ i j, r i j → ∀ᵐ p ∂collisionVolume d,
      ψ i (postCollision (m i) (m j) p.2 p.1.1 p.1.2).1 +
          ψ j (postCollision (m i) (m j) p.2 p.1.1 p.1.2).2 = ψ i p.1.1 + ψ j p.1.2) :
    ∃ x, ∀ i, ψ i =ᵐ[volume] collisionInvariant m x i := by
  sorry

/-- The Maxwellian of particle mass `m`, number density `ρ`, inverse temperature `β` and mean
velocity `u`. For `m = 1` it is the Maxwellian of mass `ρ` of HardSphereDynamicsAndKineticLimits
§9.7. -/
noncomputable def maxwellian (m ρ β : ℝ) (u v : EuclideanSpace ℝ (Fin d)) : ℝ :=
  ρ * (m * β / (2 * π)) ^ ((d : ℝ) / 2) * exp (-(m * β * ‖v - u‖ ^ 2 / 2))

/-- The densities `f_i` are Maxwellians of positive density with one temperature and one mean
velocity. -/
def IsCommonMaxwellian (m : ι → ℝ) (f : ι → EuclideanSpace ℝ (Fin d) → ℝ) : Prop :=
  ∃ β : ℝ, 0 < β ∧ ∃ u, ∀ i, ∃ ρ : ℝ, 0 < ρ ∧ f i =ᵐ[volume] maxwellian (m i) ρ β u

/-- **Products that are invariant under collisions** (README §2.5). Integrability is the only
assumption on the decay of the densities. -/
theorem isCommonMaxwellian_of_mul_postCollision (hd : 2 ≤ d) {m : ι → ℝ} (hm : ∀ i, 0 < m i)
    {r : ι → ι → Prop} (hr : ∀ i, ∃ j, r i j ∨ r j i) (hr' : ∀ i j, Relation.EqvGen r i j)
    {f : ι → EuclideanSpace ℝ (Fin d) → ℝ} (hf : ∀ i, Integrable (f i))
    (hf₀ : ∀ i, 0 ≤ᵐ[volume] f i) (hf₁ : ∀ i, ¬ f i =ᵐ[volume] 0)
    (h : ∀ i j, r i j → ∀ᵐ p ∂collisionVolume d,
      f i (postCollision (m i) (m j) p.2 p.1.1 p.1.2).1 *
          f j (postCollision (m i) (m j) p.2 p.1.1 p.1.2).2 = f i p.1.1 * f j p.1.2) :
    IsCommonMaxwellian m f := by
  sorry

/-- The vector `(f_j(w)/m_i) ∇f_i(v) - (f_i(v)/m_j) ∇f_j(w)` to which the Landau kernel is applied
(README §2.6), for given functions `G_i` in the place of the gradients. -/
noncomputable def landauDrift (m : ι → ℝ) (f : ι → EuclideanSpace ℝ (Fin d) → ℝ)
    (G : ι → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) (i j : ι)
    (v w : EuclideanSpace ℝ (Fin d)) : EuclideanSpace ℝ (Fin d) :=
  (f j w / m i) • G i v - (f i v / m j) • G j w

/-- **Densities with parallel Landau drift** (README §2.6). -/
theorem isCommonMaxwellian_of_landauDrift (hd : 2 ≤ d) {m : ι → ℝ} (hm : ∀ i, 0 < m i)
    {r : ι → ι → Prop} (hr : ∀ i, ∃ j, r i j ∨ r j i) (hr' : ∀ i j, Relation.EqvGen r i j)
    {f : ι → EuclideanSpace ℝ (Fin d) → ℝ}
    {G : ι → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)}
    (hf : ∀ i, Integrable (f i)) (hf₀ : ∀ i, 0 ≤ᵐ[volume] f i) (hf₁ : ∀ i, ¬ f i =ᵐ[volume] 0)
    (hG : ∀ i, TauCeti.HasWeakFDerivOn volume ⊤ (f i) fun v => innerSL ℝ (G i v))
    (h : ∀ i j, r i j →
      ∀ᵐ p ∂(volume : Measure (EuclideanSpace ℝ (Fin d))).prod volume, ∃ k : ℝ,
        landauDrift m f G i j p.1 p.2 = k • (p.1 - p.2)) :
    IsCommonMaxwellian m f := by
  sorry

/-! ## Layer 3: entropy production and the H-theorem -/

open scoped Classical in
/-- The integrand `(x - y)(log x - log y)` of the entropy production for `x, y ≥ 0`, with the value
`∞` when exactly one of the two is zero, and `0` when `x = y`. -/
noncomputable def entropyIntegrand (x y : ℝ) : ℝ≥0∞ :=
  if x = y then 0 else if x ≤ 0 ∨ y ≤ 0 then ∞ else ENNReal.ofReal ((x - y) * (log x - log y))

/-- A collision kernel `B(r, cos θ)` at the relative speed `‖v - w‖` and the deflection angle
between `v - w` and `σ`. -/
noncomputable def kernelAt (B : ℝ → ℝ → ℝ≥0∞) (p : CollisionSpace d) : ℝ≥0∞ :=
  B ‖p.1.1 - p.1.2‖ ⟪‖p.1.1 - p.1.2‖⁻¹ • (p.1.1 - p.1.2), (p.2 : EuclideanSpace ℝ (Fin d))⟫

/-- The entropy production of the Boltzmann operators with kernels `B i j` (README §3.2). -/
noncomputable def boltzmannEntropyProduction [Fintype ι] (m : ι → ℝ) (B : ι → ι → ℝ → ℝ → ℝ≥0∞)
    (f : ι → EuclideanSpace ℝ (Fin d) → ℝ) : ℝ≥0∞ :=
  4⁻¹ * ∑ i, ∑ j, ∫⁻ p, kernelAt (B i j) p * entropyIntegrand
    (f i (postCollision (m i) (m j) p.2 p.1.1 p.1.2).1 *
      f j (postCollision (m i) (m j) p.2 p.1.1 p.1.2).2) (f i p.1.1 * f j p.1.2) ∂collisionVolume d

/-- **The equality case of the H-theorem for the Boltzmann operator** (README §3.3). -/
theorem boltzmannEntropyProduction_eq_zero_iff [Fintype ι] (hd : 2 ≤ d) {m : ι → ℝ}
    (hm : ∀ i, 0 < m i) {B : ι → ι → ℝ → ℝ → ℝ≥0∞}
    (hB : ∀ i j, Measurable (Function.uncurry (B i j))) {r : ι → ι → Prop}
    (hr : ∀ i, ∃ j, r i j ∨ r j i) (hr' : ∀ i j, Relation.EqvGen r i j)
    (hrB : ∀ i j, r i j → ∀ᵐ q ∂(volume : Measure (EuclideanSpace ℝ (Fin d))).prod volume,
      (volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere
        {σ | kernelAt (B i j) (q, σ) ≠ 0} ≠ 0)
    {f : ι → EuclideanSpace ℝ (Fin d) → ℝ} (hf : ∀ i, Integrable (f i))
    (hf₀ : ∀ i, 0 ≤ᵐ[volume] f i) (hf₁ : ∀ i, ¬ f i =ᵐ[volume] 0) :
    boltzmannEntropyProduction m B f = 0 ↔ IsCommonMaxwellian m f := by
  sorry

/-- The Landau kernel `a(z) = α(|z|)(|z|² I − z ⊗ z)` of an interaction weight `α`: a copy of the
definition in FluidMechanicsAndKineticTheoryDictionary §6.4. -/
noncomputable def landauKernel (α : ℝ → ℝ) (z : EuclideanSpace ℝ (Fin d)) :
    Matrix (Fin d) (Fin d) ℝ :=
  α ‖z‖ • (‖z‖ ^ 2 • (1 : Matrix (Fin d) (Fin d) ℝ) - Matrix.vecMulVec z z)

/-- The entropy production of the Landau operators with weights `α i j` (README §3.1), for functions
`G i` in the place of the gradients of the densities. Where a density vanishes, so does its weak
gradient, almost everywhere, and the integrand is `0`. -/
noncomputable def landauEntropyProduction [Fintype ι] (m : ι → ℝ) (α : ι → ι → ℝ → ℝ)
    (f : ι → EuclideanSpace ℝ (Fin d) → ℝ)
    (G : ι → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) : ℝ≥0∞ :=
  2⁻¹ * ∑ i, ∑ j, ∫⁻ p : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d),
    ENNReal.ofReal ((landauDrift m f G i j p.1 p.2 ⬝ᵥ
      landauKernel (α i j) (p.1 - p.2) *ᵥ landauDrift m f G i j p.1 p.2) / (f i p.1 * f j p.2))

/-- **The equality case of the H-theorem for the Landau operator** (README §3.3). -/
theorem landauEntropyProduction_eq_zero_iff [Fintype ι] (hd : 2 ≤ d) {m : ι → ℝ}
    (hm : ∀ i, 0 < m i) {α : ι → ι → ℝ → ℝ} (hα : ∀ i j, Measurable (α i j))
    (hα₀ : ∀ i j s, 0 ≤ α i j s) {r : ι → ι → Prop} (hr : ∀ i, ∃ j, r i j ∨ r j i)
    (hr' : ∀ i j, Relation.EqvGen r i j) (hrα : ∀ i j, r i j → ∀ᵐ s : ℝ, 0 < s → 0 < α i j s)
    {f : ι → EuclideanSpace ℝ (Fin d) → ℝ}
    {G : ι → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)}
    (hf : ∀ i, Integrable (f i)) (hf₀ : ∀ i, 0 ≤ᵐ[volume] f i) (hf₁ : ∀ i, ¬ f i =ᵐ[volume] 0)
    (hG : ∀ i, TauCeti.HasWeakFDerivOn volume ⊤ (f i) fun v => innerSL ℝ (G i v)) :
    landauEntropyProduction m α f G = 0 ↔ IsCommonMaxwellian m f := by
  sorry

/-! ## Layer 4: the linearized collision forms -/

/-- The quadratic form of the linearized Boltzmann operators about the densities `M i`
(README §4.1). -/
noncomputable def boltzmannForm [Fintype ι] (m : ι → ℝ) (B : ι → ι → ℝ → ℝ → ℝ≥0∞)
    (M h : ι → EuclideanSpace ℝ (Fin d) → ℝ) : ℝ≥0∞ :=
  4⁻¹ * ∑ i, ∑ j, ∫⁻ p, kernelAt (B i j) p * ENNReal.ofReal (M i p.1.1 * M j p.1.2 *
    (h i (postCollision (m i) (m j) p.2 p.1.1 p.1.2).1 +
      h j (postCollision (m i) (m j) p.2 p.1.1 p.1.2).2 - h i p.1.1 - h j p.1.2) ^ 2)
    ∂collisionVolume d

/-- The quadratic form of the linearized Landau operators about the densities `M i`, for functions
`G i` in the place of the gradients of the perturbations `h i` (README §4.1). -/
noncomputable def landauForm [Fintype ι] (m : ι → ℝ) (α : ι → ι → ℝ → ℝ)
    (M : ι → EuclideanSpace ℝ (Fin d) → ℝ)
    (G : ι → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)) : ℝ≥0∞ :=
  2⁻¹ * ∑ i, ∑ j, ∫⁻ p : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d),
    ENNReal.ofReal (M i p.1 * M j p.2 *
      (((m i)⁻¹ • G i p.1 - (m j)⁻¹ • G j p.2) ⬝ᵥ
        landauKernel (α i j) (p.1 - p.2) *ᵥ ((m i)⁻¹ • G i p.1 - (m j)⁻¹ • G j p.2)))

/-- **The kernel of the linearized Boltzmann form** (README §4.2). -/
theorem boltzmannForm_eq_zero_iff [Fintype ι] (hd : 2 ≤ d) {m : ι → ℝ} (hm : ∀ i, 0 < m i)
    {B : ι → ι → ℝ → ℝ → ℝ≥0∞} (hB : ∀ i j, Measurable (Function.uncurry (B i j)))
    {r : ι → ι → Prop} (hr : ∀ i, ∃ j, r i j ∨ r j i) (hr' : ∀ i j, Relation.EqvGen r i j)
    (hrB : ∀ i j, r i j → ∀ᵐ q ∂(volume : Measure (EuclideanSpace ℝ (Fin d))).prod volume,
      (volume : Measure (EuclideanSpace ℝ (Fin d))).toSphere
        {σ | kernelAt (B i j) (q, σ) ≠ 0} ≠ 0)
    {M h : ι → EuclideanSpace ℝ (Fin d) → ℝ} (hM : ∀ i, Measurable (M i))
    (hM₀ : ∀ i v, 0 < M i v) (hh : ∀ i, AEMeasurable (h i)) :
    boltzmannForm m B M h = 0 ↔ ∃ x, ∀ i, h i =ᵐ[volume] collisionInvariant m x i := by
  sorry

/-- **The kernel of the linearized Landau form** (README §4.2). -/
theorem landauForm_eq_zero_iff [Fintype ι] (hd : 2 ≤ d) {m : ι → ℝ} (hm : ∀ i, 0 < m i)
    {α : ι → ι → ℝ → ℝ} (hα : ∀ i j, Measurable (α i j)) (hα₀ : ∀ i j s, 0 ≤ α i j s)
    {r : ι → ι → Prop} (hr : ∀ i, ∃ j, r i j ∨ r j i) (hr' : ∀ i j, Relation.EqvGen r i j)
    (hrα : ∀ i j, r i j → ∀ᵐ s : ℝ, 0 < s → 0 < α i j s)
    {M h : ι → EuclideanSpace ℝ (Fin d) → ℝ} (hM : ∀ i, Measurable (M i))
    (hM₀ : ∀ i v, 0 < M i v) {G : ι → EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)}
    (hG : ∀ i, TauCeti.HasWeakFDerivOn volume ⊤ (h i) fun v => innerSL ℝ (G i v)) :
    landauForm m α M G = 0 ↔ ∃ x, ∀ i, h i =ᵐ[volume] collisionInvariant m x i := by
  sorry

end TauCetiRoadmap.CollisionInvariantsAndHTheorem
