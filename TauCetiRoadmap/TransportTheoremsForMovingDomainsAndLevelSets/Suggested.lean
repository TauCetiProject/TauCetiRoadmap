import Mathlib
import TauCeti.Analysis.Calculus.FDeriv.Adjugate

/-!
# Transport theorems for moving domains and level sets: suggested statements

The roadmap is `README.md`, and it is definitive. This file gives suggested Lean forms of the
statements that carry a Lean name there. It is not an exhaustive checklist: the other statements of
the README are targets as well. Two declarations have a proof: the form of Tau Ceti's identity that
§1.1 uses, and `det_jacobian_pos`, which follows from `det_jacobian_eq_mul_exp`. The `#check` lines
after a theorem name the Mathlib results that its proof route uses; the results of Tau Ceti are
named by module in the README.
-/

noncomputable section

open Filter MeasureTheory Set Topology
open scoped Matrix ContDiff RealInnerProductSpace

namespace TauCetiRoadmap.TransportTheoremsForMovingDomainsAndLevelSets

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}

/-- The Jacobian matrix, with the entry `∂ⱼ Xᵢ` in row `i` and column `j`. -/
def jacobian (X : (ι → ℝ) → ι → ℝ) (z : ι → ℝ) : Matrix ι ι ℝ :=
  Matrix.of fun i j ↦ fderiv ℝ X z (Pi.single j 1) i

/-- The divergence of a vector field. -/
def dv (a : (ι → ℝ) → ι → ℝ) (x : ι → ℝ) : ℝ := ∑ i, fderiv ℝ a x (Pi.single i 1) i

/-- The density of the flux of the vector `v` through the hypersurface `X` in `ℝⁿ⁺¹`: the
determinant with the rows `v, ∂₁X, …, ∂ₙX`. -/
def fluxDensity (X : (Fin n → ℝ) → Fin (n + 1) → ℝ) (z : Fin n → ℝ) (v : Fin (n + 1) → ℝ) : ℝ :=
  Matrix.det (Matrix.of (Fin.cons v fun i ↦ fderiv ℝ X z (Pi.single i 1)))

/-- The function has the period one in each variable. -/
def IsPeriodic {F : Type*} (X : (Fin n → ℝ) → F) : Prop :=
  ∀ z i, X (z + Pi.single i 1) = X z

/-- The closed unit cube. -/
def cube (n : ℕ) : Set (Fin n → ℝ) := Icc 0 1

/-! ## Layer 1: cofactors and moving coordinates -/

/-- §1.1. Piola's identity for the derivative of a map, from Tau Ceti. -/
theorem sum_fderiv_adjugate_jacobian {X : (ι → ℝ) → ι → ℝ} {z : ι → ℝ}
    (hX : ContDiffAt ℝ 2 X z) (i : ι) :
    ∑ j, fderiv ℝ (fun y ↦ (jacobian X y).adjugate j i) z (Pi.single j 1) = 0 := by
  have hd : DifferentiableAt ℝ (fderiv ℝ X) z :=
    (hX.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have hA (k l : ι) : HasFDerivAt (fun y ↦ fderiv ℝ X y (Pi.single k 1) l)
      (((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : ι ↦ ℝ) l).comp
        (ContinuousLinearMap.apply ℝ (ι → ℝ) (Pi.single k (1 : ℝ)))).comp
          (fderiv ℝ (fderiv ℝ X) z)) z := by
    have := ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : ι ↦ ℝ) l).comp
      (ContinuousLinearMap.apply ℝ (ι → ℝ) (Pi.single k (1 : ℝ)))).hasFDerivAt.comp z
        hd.hasFDerivAt
    exact this
  have hs := hX.isSymmSndFDerivAt (by simp)
  have h := Matrix.sum_fderiv_adjugate_eq_zero_of_comm (fun y ↦ (jacobian X y).transpose)
    (fun j ↦ Pi.single j (1 : ℝ)) z (fun k l ↦ (hA k l).differentiableAt)
    (fun j k l ↦ by
      change fderiv ℝ (fun y ↦ fderiv ℝ X y (Pi.single k 1) l) z _ =
        fderiv ℝ (fun y ↦ fderiv ℝ X y (Pi.single j 1) l) z _
      rw [(hA k l).fderiv, (hA j l).fderiv]
      exact congrFun (hs.eq (Pi.single j 1) (Pi.single k 1)) l) i
  simpa only [← Matrix.adjugate_transpose, Matrix.transpose_apply] using h

/-- §1.1. The Piola transform. -/
theorem dv_adjugate_mulVec {X a : (ι → ℝ) → ι → ℝ} {z : ι → ℝ} (hX : ContDiffAt ℝ 2 X z)
    (ha : DifferentiableAt ℝ a (X z)) :
    dv (fun z ↦ (jacobian X z).adjugate *ᵥ a (X z)) z = (jacobian X z).det * dv a (X z) := by
  sorry

#check @Matrix.mul_adjugate

/-- §1.2. The derivative of the determinant for a motion of class `C²`:
`∂ₜ det DX = div (adj(DX) Ẋ)`. -/
theorem hasDerivAt_det_jacobian {X : ℝ → (ι → ℝ) → ι → ℝ} {t : ℝ} {z : ι → ℝ}
    (hX : ContDiffAt ℝ 2 (Function.uncurry X) (t, z)) :
    HasDerivAt (fun t ↦ (jacobian (X t) z).det)
      (dv (fun z ↦ (jacobian (X t) z).adjugate *ᵥ deriv (fun s ↦ X s z) t) z) t := by
  sorry

/-- §1.2. The conservation form of a balance law in moving coordinates:
`∂ₜ(J ρ∘X) = J (∂ₜρ + div Γ)∘X − div (adj(DX) (Γ − ρẊ)∘X)` with `J = det DX`. -/
theorem hasDerivAt_det_mul_comp {X : ℝ → (ι → ℝ) → ι → ℝ} {t : ℝ} {z : ι → ℝ}
    (hX : ContDiffAt ℝ 2 (Function.uncurry X) (t, z)) {ρ : ℝ → (ι → ℝ) → ℝ}
    {Γ : ℝ → (ι → ℝ) → ι → ℝ} (hρ : DifferentiableAt ℝ (Function.uncurry ρ) (t, X t z))
    (hΓ : DifferentiableAt ℝ (Function.uncurry Γ) (t, X t z)) :
    HasDerivAt (fun t ↦ (jacobian (X t) z).det * ρ t (X t z))
      ((jacobian (X t) z).det * (deriv (fun s ↦ ρ s (X t z)) t + dv (Γ t) (X t z)) -
        dv (fun z ↦ (jacobian (X t) z).adjugate *ᵥ
          (Γ t (X t z) - ρ t (X t z) • deriv (fun s ↦ X s z) t)) z) t := by
  sorry

/-! ## Layer 2: moving domains -/

section Determinant

variable {X u : ℝ → (ι → ℝ) → ι → ℝ} {S : Set ℝ} {U : Set (ι → ℝ)} {W : Set (ℝ × (ι → ℝ))}

/-- §2.1. The derivative of the determinant along a motion of class `C¹` with the velocity `u`:
`∂ₜ det DX = det DX · (div u)(t, X)`. -/
theorem hasDerivAt_det_jacobian_of_velocity (hS : IsOpen S) (hU : IsOpen U) (hW : IsOpen W)
    (hXW : ∀ t ∈ S, ∀ z ∈ U, (t, X t z) ∈ W)
    (hX : ContDiffOn ℝ 1 (Function.uncurry X) (S ×ˢ U)) (hu : ContDiffOn ℝ 1 (Function.uncurry u) W)
    (hXu : ∀ t ∈ S, ∀ z ∈ U, HasDerivAt (fun s ↦ X s z) (u t (X t z)) t) {t : ℝ} (ht : t ∈ S)
    {z : ι → ℝ} (hz : z ∈ U) :
    HasDerivAt (fun s ↦ (jacobian (X s) z).det)
      ((jacobian (X t) z).det * dv (u t) (X t z)) t := by
  sorry

/-- §2.1. The determinant at the time `t` is the determinant at the time `t₀` times the exponential
of the integral of `div u` along the orbit. -/
theorem det_jacobian_eq_mul_exp (hS : IsOpen S) (hU : IsOpen U) (hW : IsOpen W)
    (hXW : ∀ t ∈ S, ∀ z ∈ U, (t, X t z) ∈ W)
    (hX : ContDiffOn ℝ 1 (Function.uncurry X) (S ×ˢ U)) (hu : ContDiffOn ℝ 1 (Function.uncurry u) W)
    (hXu : ∀ t ∈ S, ∀ z ∈ U, HasDerivAt (fun s ↦ X s z) (u t (X t z)) t) {t₀ t : ℝ}
    (ht : uIcc t₀ t ⊆ S) {z : ι → ℝ} (hz : z ∈ U) :
    (jacobian (X t) z).det =
      (jacobian (X t₀) z).det * Real.exp (∫ τ in t₀..t, dv (u τ) (X τ z)) := by
  sorry

/-- §2.1. If the motion starts from the identity at the time `t₀`, the determinant is positive. -/
theorem det_jacobian_pos (hS : IsOpen S) (hU : IsOpen U) (hW : IsOpen W)
    (hXW : ∀ t ∈ S, ∀ z ∈ U, (t, X t z) ∈ W)
    (hX : ContDiffOn ℝ 1 (Function.uncurry X) (S ×ˢ U)) (hu : ContDiffOn ℝ 1 (Function.uncurry u) W)
    (hXu : ∀ t ∈ S, ∀ z ∈ U, HasDerivAt (fun s ↦ X s z) (u t (X t z)) t) {t₀ t : ℝ}
    (ht : uIcc t₀ t ⊆ S) (hX₀ : ∀ z ∈ U, X t₀ z = z) {z : ι → ℝ} (hz : z ∈ U) :
    0 < (jacobian (X t) z).det := by
  have h : fderiv ℝ (X t₀) z = ContinuousLinearMap.id ℝ _ := by
    rw [Filter.EventuallyEq.fderiv_eq (f₁ := X t₀) (f := id)
      (Filter.eventually_of_mem (hU.mem_nhds hz) hX₀), fderiv_id]
  have h₁ : jacobian (X t₀) z = 1 := by
    ext i j
    simp [jacobian, h, Matrix.one_apply, Pi.single_apply]
  rw [det_jacobian_eq_mul_exp hS hU hW hXW hX hu hXu ht hz, h₁, Matrix.det_one, one_mul]
  exact Real.exp_pos _

end Determinant

/-- §2.1. `S` is an open set of times, `U` a neighbourhood of `K` and `W` an open set of space and
time in which the motion takes place. -/
theorem hasDerivAt_integral_image {X u : ℝ → (ι → ℝ) → ι → ℝ} {S : Set ℝ} {K U : Set (ι → ℝ)}
    {W : Set (ℝ × (ι → ℝ))} (hS : IsOpen S) (hU : IsOpen U) (hW : IsOpen W) (hK : IsCompact K)
    (hKU : K ⊆ U) (hXW : ∀ t ∈ S, ∀ z ∈ U, (t, X t z) ∈ W)
    (hX : ContDiffOn ℝ 1 (Function.uncurry X) (S ×ˢ U)) (hu : ContDiffOn ℝ 1 (Function.uncurry u) W)
    (hXu : ∀ t ∈ S, ∀ z ∈ U, HasDerivAt (fun s ↦ X s z) (u t (X t z)) t)
    (hinj : ∀ t ∈ S, InjOn (X t) K)
    {f : ℝ → (ι → ℝ) → ℝ} (hf : ContDiffOn ℝ 1 (Function.uncurry f) W) {t : ℝ} (ht : t ∈ S) :
    HasDerivAt (fun t ↦ ∫ x in X t '' K, f t x)
      (∫ x in X t '' K, (deriv (fun s ↦ f s x) t + dv (fun y ↦ f t y • u t y) x)) t := by
  sorry

#check @MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul
#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le

/-! ## Layer 3: moving hypersurfaces and curves -/

/-- A motion `X` of a parametrized set with the velocity `V`, for times in `S`: `X` is of class `C¹`
and `V` has a continuous derivative in the parameter. -/
structure IsMotion {P F : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [NormedAddCommGroup F]
    [NormedSpace ℝ F] (X V : ℝ → P → F) (S : Set ℝ) : Prop where
  contDiffOn : ContDiffOn ℝ 1 (Function.uncurry X) (S ×ˢ univ)
  hasDerivAt : ∀ t ∈ S, ∀ z, HasDerivAt (fun s ↦ X s z) (V t z) t
  differentiable : ∀ t ∈ S, Differentiable ℝ (V t)
  continuousOn : ContinuousOn (fun p : ℝ × P ↦ fderiv ℝ (V p.1) p.2) (S ×ˢ univ)

section Forms

variable {k : ℕ} {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]
  {X V : ℝ → (Fin k → ℝ) → F} {S : Set ℝ} {W : Set (ℝ × F)} {η : ℝ → F → F [⋀^Fin k]→L[ℝ] G}

/-- §3.1. The integral of a form over a moving cube; the last sum is over the pairs of faces. -/
theorem hasDerivAt_integral_pullback_cube (hS : IsOpen S) (hW : IsOpen W) (hX : IsMotion X V S)
    (hXW : ∀ t ∈ S, ∀ z, (t, X t z) ∈ W) (hη : ContDiffOn ℝ 1 (Function.uncurry η) W) {t : ℝ}
    (ht : t ∈ S) :
    HasDerivAt
      (fun t ↦ ∫ z in cube k, η t (X t z) fun i ↦ fderiv ℝ (X t) z (Pi.single i 1))
      ((∫ z in cube k, (deriv (fun s ↦ η s (X t z)) t (fun i ↦ fderiv ℝ (X t) z (Pi.single i 1)) +
          extDeriv (η t) (X t z)
            (Fin.cons (V t z) fun i ↦ fderiv ℝ (X t) z (Pi.single i 1)))) +
        ∑ i, ∫ z in cube k,
          (η t (X t (Function.update z i 1)) (Function.update
              (fun j ↦ fderiv ℝ (X t) (Function.update z i 1) (Pi.single j 1)) i
              (V t (Function.update z i 1))) -
            η t (X t (Function.update z i 0)) (Function.update
              (fun j ↦ fderiv ℝ (X t) (Function.update z i 0) (Pi.single j 1)) i
              (V t (Function.update z i 0))))) t := by
  sorry

#check @ContDiffBump
#check @MeasureTheory.integral_divergence_of_hasFDerivAt_off_countable
#check @intervalIntegral.integral_hasDerivAt_right

/-- §3.1. The integral of a form over a moving torus. -/
theorem hasDerivAt_integral_pullback (hS : IsOpen S) (hW : IsOpen W) (hX : IsMotion X V S)
    (hper : ∀ t ∈ S, IsPeriodic (X t)) (hXW : ∀ t ∈ S, ∀ z, (t, X t z) ∈ W)
    (hη : ContDiffOn ℝ 1 (Function.uncurry η) W) {t : ℝ} (ht : t ∈ S) :
    HasDerivAt
      (fun t ↦ ∫ z in cube k, η t (X t z) fun i ↦ fderiv ℝ (X t) z (Pi.single i 1))
      (∫ z in cube k, (deriv (fun s ↦ η s (X t z)) t (fun i ↦ fderiv ℝ (X t) z (Pi.single i 1)) +
        extDeriv (η t) (X t z)
          (Fin.cons (V t z) fun i ↦ fderiv ℝ (X t) z (Pi.single i 1)))) t := by
  sorry

end Forms

/-- §3.2. The derivative of the flux of `a` through a moving closed hypersurface is the flux of
`∂ₜa + (div a) V`. -/
theorem hasDerivAt_integral_fluxDensity {X V : ℝ → (Fin n → ℝ) → Fin (n + 1) → ℝ} {S : Set ℝ}
    {W : Set (ℝ × (Fin (n + 1) → ℝ))} (hS : IsOpen S) (hW : IsOpen W) (hX : IsMotion X V S)
    (hper : ∀ t ∈ S, IsPeriodic (X t)) (hXW : ∀ t ∈ S, ∀ z, (t, X t z) ∈ W)
    {a : ℝ → (Fin (n + 1) → ℝ) → Fin (n + 1) → ℝ} (ha : ContDiffOn ℝ 1 (Function.uncurry a) W)
    {t : ℝ} (ht : t ∈ S) :
    HasDerivAt (fun t ↦ ∫ z in cube n, fluxDensity (X t) z (a t (X t z)))
      (∫ z in cube n, fluxDensity (X t) z
        (deriv (fun s ↦ a s (X t z)) t + dv (a t) (X t z) • V t z)) t := by
  sorry

/-- §3.2. The derivative of the circulation of `A` along a moving closed curve. -/
theorem hasDerivAt_circulation {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {γ V : ℝ → ℝ → E} {S : Set ℝ} {W : Set (ℝ × E)} (hS : IsOpen S) (hW : IsOpen W)
    (hγ : IsMotion γ V S) (hper : ∀ t ∈ S, ∀ s, γ t (s + 1) = γ t s)
    (hγW : ∀ t ∈ S, ∀ s, (t, γ t s) ∈ W) {A : ℝ → E → E}
    (hA : ContDiffOn ℝ 1 (Function.uncurry A) W) {t : ℝ} (ht : t ∈ S) :
    HasDerivAt (fun t ↦ ∫ s in (0 : ℝ)..1, ⟪A t (γ t s), deriv (γ t) s⟫)
      (∫ s in (0 : ℝ)..1, (⟪deriv (fun r ↦ A r (γ t s)) t, deriv (γ t) s⟫ +
        ⟪fderiv ℝ (A t) (γ t s) (V t s), deriv (γ t) s⟫ -
        ⟪fderiv ℝ (A t) (γ t s) (deriv (γ t) s), V t s⟫)) t := by
  sorry

#check @intervalIntegral.integral_eq_sub_of_hasDerivAt

/-- §3.3. The field `a` is carried by the flow, `det DX · a(t, X) = DX · a(0, z)`, if and only if
`∂ₜa + (u · ∇)a = (a · ∇)u − (div u) a` along the flow. -/
theorem det_smul_eq_jacobian_mulVec {X u a : ℝ → (ι → ℝ) → ι → ℝ} {S : Set ℝ} {U : Set (ι → ℝ)}
    {W : Set (ℝ × (ι → ℝ))} (hS : IsOpen S) (hS' : S.OrdConnected) (h0 : 0 ∈ S) (hU : IsOpen U)
    (hW : IsOpen W) (hXW : ∀ t ∈ S, ∀ z ∈ U, (t, X t z) ∈ W)
    (hX : ContDiffOn ℝ 1 (Function.uncurry X) (S ×ˢ U)) (hu : ContDiffOn ℝ 1 (Function.uncurry u) W)
    (hXu : ∀ t ∈ S, ∀ z ∈ U, HasDerivAt (fun s ↦ X s z) (u t (X t z)) t)
    (hX0 : ∀ z ∈ U, X 0 z = z) (ha : ContDiffOn ℝ 1 (Function.uncurry a) W) :
    (∀ t ∈ S, ∀ z ∈ U, (jacobian (X t) z).det • a t (X t z) = jacobian (X t) z *ᵥ a 0 z) ↔
      ∀ t ∈ S, ∀ z ∈ U,
        deriv (fun s ↦ a s (X t z)) t + fderiv ℝ (a t) (X t z) (u t (X t z)) =
          fderiv ℝ (u t) (X t z) (a t (X t z)) - dv (u t) (X t z) • a t (X t z) := by
  sorry

#check @ODE_solution_unique_of_mem_Ioo

/-- §3.3. If `det DY · v' = DY · v` with `det DY ≠ 0`, the flux density of `v'` through `Y ∘ Z` is
that of `v` through `Z`. For `Y = X(t, ·)` the determinant is positive by `det_jacobian_pos`. -/
theorem fluxDensity_comp_eq {Y : (Fin (n + 1) → ℝ) → Fin (n + 1) → ℝ}
    {Z : (Fin n → ℝ) → Fin (n + 1) → ℝ} {y : Fin n → ℝ} (hY : DifferentiableAt ℝ Y (Z y))
    (hZ : DifferentiableAt ℝ Z y) (hdet : (jacobian Y (Z y)).det ≠ 0) {v v' : Fin (n + 1) → ℝ}
    (hv : (jacobian Y (Z y)).det • v' = jacobian Y (Z y) *ᵥ v) :
    fluxDensity (Y ∘ Z) y v' = fluxDensity Z y v := by
  sorry

#check @Matrix.det_mul

/-! ## Layer 4: level sets -/

section LevelSets

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- The integral of `f / |∇Φ|` over the level set `Φ = c`, with the Hausdorff measure of codimension
one. -/
def levelIntegral (Φ f : E → ℝ) (c : ℝ) : ℝ :=
  ∫ x in Φ ⁻¹' {c}, f x / ‖gradient Φ x‖
    ∂(Measure.euclideanHausdorffMeasure (Module.finrank ℝ E - 1))

/-- The divergence of a vector field on `E`. -/
def dvE (a : E → E) (x : E) : ℝ := LinearMap.trace ℝ E (fderiv ℝ a x : E →ₗ[ℝ] E)

/-- §4.1. The integral of `f / |∇Φ|` over a regular level set is continuous in the time and the
level. -/
theorem continuousAt_levelIntegral [Nontrivial E] {Φ f : ℝ → E → ℝ} {S : Set ℝ} {K : Set E}
    {Ω : Set (ℝ × E)} {α β : ℝ} (hS : IsOpen S) (hK : IsCompact K) (hΩ : IsOpen Ω)
    (hcl : ∃ C, IsClosed C ∧ {p : ℝ × E | p.1 ∈ S ∧ Φ p.1 p.2 ∈ Icc α β} = C ∩ S ×ˢ univ)
    (hKΩ : ∀ t ∈ S, ∀ x, Φ t x ∈ Icc α β → x ∈ K ∧ (t, x) ∈ Ω)
    (hΦ' : ContDiffOn ℝ 1 (Function.uncurry Φ) Ω) (hf : ContinuousOn (Function.uncurry f) Ω)
    {t c : ℝ} (ht : t ∈ S) (hc : c ∈ Ioo α β) (hreg : ∀ x, Φ t x = c → gradient (Φ t) x ≠ 0) :
    ContinuousAt (fun p : ℝ × ℝ ↦ levelIntegral (Φ p.1) (f p.1) p.2) (t, c) := by
  sorry

#check @HasStrictFDerivAt.implicitFunction
#check @SmoothPartitionOfUnity

section Fixed

variable {Φ : E → ℝ} {Ω : Set E} {α β c : ℝ}

/-- §4.1. The derivative in `c` of the integral of `f` over `{α < Φ < c}` is `levelIntegral Φ f c`.
-/
theorem hasDerivAt_integral_sublevel [Nontrivial E] (hΩ : IsOpen Ω) (hΦ : ContDiffOn ℝ 1 Φ Ω)
    (hK : IsCompact (Φ ⁻¹' Icc α β)) (hKΩ : Φ ⁻¹' Icc α β ⊆ Ω) (hc : c ∈ Ioo α β)
    (hreg : ∀ x, Φ x = c → gradient Φ x ≠ 0) {f : E → ℝ} (hf : ContinuousOn f Ω) :
    HasDerivAt (fun c ↦ ∫ x in Φ ⁻¹' Ioo α c, f x) (levelIntegral Φ f c) c := by
  sorry

/-- §4.2. The derivative in the level of the flux of `a` through the level set is
`levelIntegral Φ (div a)`. -/
theorem hasDerivAt_levelIntegral_inner [Nontrivial E] (hΩ : IsOpen Ω) (hΦ : ContDiffOn ℝ 1 Φ Ω)
    (hK : IsCompact (Φ ⁻¹' Icc α β)) (hKΩ : Φ ⁻¹' Icc α β ⊆ Ω) (hc : c ∈ Ioo α β)
    (hreg : ∀ x, Φ x = c → gradient Φ x ≠ 0) {a : E → E} (ha : ContDiffOn ℝ 1 a Ω) :
    HasDerivAt (levelIntegral Φ fun x ↦ ⟪a x, gradient Φ x⟫) (levelIntegral Φ (dvE a) c) c := by
  sorry

/-- §4.2. For a field `b` without divergence that is tangent to the level sets, the integral of
`b · ∇h / |∇Φ|` over a regular level set is zero. -/
theorem levelIntegral_inner_gradient_eq_zero [Nontrivial E] (hΩ : IsOpen Ω)
    (hΦ : ContDiffOn ℝ 1 Φ Ω) (hK : IsCompact (Φ ⁻¹' Icc α β)) (hKΩ : Φ ⁻¹' Icc α β ⊆ Ω)
    (hc : c ∈ Ioo α β) (hreg : ∀ x, Φ x = c → gradient Φ x ≠ 0) {b : E → E}
    (hb : ContDiffOn ℝ 1 b Ω) (hdiv : ∀ x ∈ Ω, dvE b x = 0)
    (htan : ∀ x ∈ Ω, ⟪b x, gradient Φ x⟫ = 0)
    {h : E → ℝ} (hh : ContDiffOn ℝ 1 h Ω) :
    levelIntegral Φ (fun x ↦ ⟪b x, gradient h x⟫) c = 0 := by
  sorry

end Fixed

section Moving

variable {Φ ρ : ℝ → E → ℝ} {Γ : ℝ → E → E} {S : Set ℝ} {K : Set E} {Ω : Set (ℝ × E)}

/-- §4.3. The balance law for the moving sublevel set `{Φ(t, ·) < c}`. -/
theorem hasDerivAt_integral_moving_sublevel [Nontrivial E] {β : ℝ} (hS : IsOpen S)
    (hK : IsCompact K) (hΩ : IsOpen Ω) (hΦ : ContinuousOn (Function.uncurry Φ) (S ×ˢ univ))
    (hKΩ : ∀ t ∈ S, ∀ x, Φ t x ≤ β → x ∈ K ∧ (t, x) ∈ Ω)
    (hΦ' : ContDiffOn ℝ 1 (Function.uncurry Φ) Ω) (hρ : ContDiffOn ℝ 1 (Function.uncurry ρ) Ω)
    (hΓ : ContDiffOn ℝ 1 (Function.uncurry Γ) Ω) {t c : ℝ} (ht : t ∈ S) (hc : c < β)
    (hreg : ∀ x, Φ t x = c → gradient (Φ t) x ≠ 0) :
    HasDerivAt (fun t ↦ ∫ x in Φ t ⁻¹' Iio c, ρ t x)
      ((∫ x in Φ t ⁻¹' Iio c, (deriv (fun s ↦ ρ s x) t + dvE (Γ t) x)) -
        levelIntegral (Φ t) (fun x ↦ ⟪Γ t x, gradient (Φ t) x⟫ +
          ρ t x * deriv (fun s ↦ Φ s x) t) c) t := by
  sorry

/-- §4.3. The balance law between two moving level sets. -/
theorem hasDerivAt_integral_moving_shell [Nontrivial E] {α β : ℝ} (hS : IsOpen S)
    (hK : IsCompact K) (hΩ : IsOpen Ω) (hΦ : ContinuousOn (Function.uncurry Φ) (S ×ˢ univ))
    (hKΩ : ∀ t ∈ S, ∀ x, Φ t x ∈ Icc α β → x ∈ K ∧ (t, x) ∈ Ω)
    (hΦ' : ContDiffOn ℝ 1 (Function.uncurry Φ) Ω) (hρ : ContDiffOn ℝ 1 (Function.uncurry ρ) Ω)
    (hΓ : ContDiffOn ℝ 1 (Function.uncurry Γ) Ω) {t c₁ c₂ : ℝ} (ht : t ∈ S) (h₁ : α < c₁)
    (h₁₂ : c₁ ≤ c₂) (h₂ : c₂ < β) (hreg₁ : ∀ x, Φ t x = c₁ → gradient (Φ t) x ≠ 0)
    (hreg₂ : ∀ x, Φ t x = c₂ → gradient (Φ t) x ≠ 0) :
    HasDerivAt (fun t ↦ ∫ x in Φ t ⁻¹' Ioo c₁ c₂, ρ t x)
      ((∫ x in Φ t ⁻¹' Ioo c₁ c₂, (deriv (fun s ↦ ρ s x) t + dvE (Γ t) x)) -
        (levelIntegral (Φ t) (fun x ↦ ⟪Γ t x, gradient (Φ t) x⟫ +
            ρ t x * deriv (fun s ↦ Φ s x) t) c₂ -
          levelIntegral (Φ t) (fun x ↦ ⟪Γ t x, gradient (Φ t) x⟫ +
            ρ t x * deriv (fun s ↦ Φ s x) t) c₁)) t := by
  sorry

end Moving

end LevelSets

/-! ## Layer 5: families of tori in periodic coordinates -/

/-- The Jacobian determinant of a family of hypersurfaces with the parameter `r`. -/
def shellJacobian (X : ℝ → (Fin n → ℝ) → Fin (n + 1) → ℝ) (r : ℝ) (z : Fin n → ℝ) : ℝ :=
  fluxDensity (X r) z (deriv (fun s ↦ X s z) r)

/-- §5.1. The derivative of the volume between the surfaces `r₀` and `r` is the integral of the
Jacobian determinant over the surface `r`. -/
theorem hasDerivAt_volume_shell {X : ℝ → (Fin n → ℝ) → Fin (n + 1) → ℝ} {I : Set ℝ} (hI : IsOpen I)
    (hI' : I.OrdConnected) (hX : ContDiffOn ℝ 1 (Function.uncurry X) (I ×ˢ univ))
    (hJ : ∀ r ∈ I, ∀ z, 0 ≤ shellJacobian X r z)
    (hinj : InjOn (fun p : ℝ × (Fin n → ℝ) ↦ X p.1 p.2) (I ×ˢ univ.pi fun _ ↦ Ico 0 1))
    {r₀ r : ℝ} (h₀ : r₀ ∈ I) (h₁ : r ∈ I) (hr : r₀ < r) :
    HasDerivAt (fun r ↦ volume.real ((fun p : ℝ × (Fin n → ℝ) ↦ X p.1 p.2) ''
      (Ioc r₀ r ×ˢ univ.pi fun _ ↦ Ico 0 1))) (∫ z in cube n, shellJacobian X r z) r := by
  sorry

/-- §5.1. The derivative in `r` of the flux of `a` through the surfaces is the integral of `J div
a`. -/
theorem hasDerivAt_flux_shell {X V : ℝ → (Fin n → ℝ) → Fin (n + 1) → ℝ} {I : Set ℝ}
    {W : Set (Fin (n + 1) → ℝ)} (hI : IsOpen I) (hW : IsOpen W) (hX : IsMotion X V I)
    (hper : ∀ r ∈ I, IsPeriodic (X r)) (hXW : ∀ r ∈ I, ∀ z, X r z ∈ W)
    {a : (Fin (n + 1) → ℝ) → Fin (n + 1) → ℝ} (ha : ContDiffOn ℝ 1 a W) {r : ℝ} (hr : r ∈ I) :
    HasDerivAt (fun r ↦ ∫ z in cube n, fluxDensity (X r) z (a (X r z)))
      (∫ z in cube n, shellJacobian X r z * dv a (X r z)) r := by
  sorry

/-- The flux through the surface `r` at the time `t` of `Γ` relative to the motion of the surface,
that is of `Γ - ρ ∂ₜX`. -/
def relativeFlux (X : ℝ → ℝ → (Fin n → ℝ) → Fin (n + 1) → ℝ)
    (ρ : ℝ → (Fin (n + 1) → ℝ) → ℝ) (Γ : ℝ → (Fin (n + 1) → ℝ) → Fin (n + 1) → ℝ) (t r : ℝ) : ℝ :=
  ∫ z in cube n, fluxDensity (X t r) z
    (Γ t (X t r z) - ρ t (X t r z) • deriv (fun s ↦ X s r z) t)

section MovingShell

variable {X : ℝ → ℝ → (Fin n → ℝ) → Fin (n + 1) → ℝ} {O : Set (ℝ × ℝ)}
  {W : Set (ℝ × (Fin (n + 1) → ℝ))} {ρ : ℝ → (Fin (n + 1) → ℝ) → ℝ}
  {Γ : ℝ → (Fin (n + 1) → ℝ) → Fin (n + 1) → ℝ}

/-- §5.2. The averaged balance on one surface. `O` is an open set of pairs `(t, r)`. -/
theorem deriv_add_deriv_eq_of_moving_shell (hO : IsOpen O) (hW : IsOpen W)
    (hX : ContDiffOn ℝ 2 (fun p : (ℝ × ℝ) × (Fin n → ℝ) ↦ X p.1.1 p.1.2 p.2) (O ×ˢ univ))
    (hper : ∀ t r, (t, r) ∈ O → IsPeriodic (X t r))
    (hXW : ∀ t r, (t, r) ∈ O → ∀ z, (t, X t r z) ∈ W)
    (hρ : ContDiffOn ℝ 1 (Function.uncurry ρ) W) (hΓ : ContDiffOn ℝ 1 (Function.uncurry Γ) W)
    {t r : ℝ} (htr : (t, r) ∈ O) :
    ∃ p q : ℝ,
      HasDerivAt (fun t ↦ ∫ z in cube n, shellJacobian (X t) r z * ρ t (X t r z)) p t ∧
      HasDerivAt (relativeFlux X ρ Γ t) q r ∧
      p + q = ∫ z in cube n, shellJacobian (X t) r z *
        (deriv (fun s ↦ ρ s (X t r z)) t + dv (Γ t) (X t r z)) := by
  sorry

/-- §5.2. The balance between two surfaces: the content changes by the integrated source and by the
relative flux through both surfaces. -/
theorem hasDerivAt_content_moving_shell (hO : IsOpen O) (hW : IsOpen W)
    (hX : ContDiffOn ℝ 2 (fun p : (ℝ × ℝ) × (Fin n → ℝ) ↦ X p.1.1 p.1.2 p.2) (O ×ˢ univ))
    (hper : ∀ t r, (t, r) ∈ O → IsPeriodic (X t r))
    (hXW : ∀ t r, (t, r) ∈ O → ∀ z, (t, X t r z) ∈ W)
    (hρ : ContDiffOn ℝ 1 (Function.uncurry ρ) W) (hΓ : ContDiffOn ℝ 1 (Function.uncurry Γ) W)
    {t r₀ r₁ : ℝ} (htr : ∀ r ∈ uIcc r₀ r₁, (t, r) ∈ O) :
    HasDerivAt
      (fun t ↦ ∫ r in r₀..r₁, ∫ z in cube n, shellJacobian (X t) r z * ρ t (X t r z))
      ((∫ r in r₀..r₁, ∫ z in cube n, shellJacobian (X t) r z *
          (deriv (fun s ↦ ρ s (X t r z)) t + dv (Γ t) (X t r z))) -
        (relativeFlux X ρ Γ t r₁ - relativeFlux X ρ Γ t r₀)) t := by
  sorry

end MovingShell

end TauCetiRoadmap.TransportTheoremsForMovingDomainsAndLevelSets
