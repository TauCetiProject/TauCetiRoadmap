module

public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Lean.Elab.Tactic.Omega
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import TauCeti.Analysis.ODE.Inhomogeneous
public import TauCeti.Analysis.LaplaceTransform.Elementary
public import TauCeti.Analysis.Semigroups.BoundedGenerator.Resolvent
public import TauCeti.Analysis.Semigroups.Resolvent.Complex
import TauCeti.Analysis.Normed.Algebra.Exponential
import TauCeti.Analysis.Normed.Operator.Exponential
import TauCeti.Topology.Algebra.Module.LinearPMap.Resolvent.Basic

/-!
The README is the definitive roadmap specification. This file gives checked,
proofs for discrete and bounded continuous dynamics and for the Laplace bridge.
The integrating-factor argument uses the ODE supplier proof by the Tau Ceti
contributors (Apache-2.0), in TauCeti/Analysis/ODE/Inhomogeneous.lean.
-/

@[expose] public section

namespace TauCetiRoadmap.HiddenStateElimination

open scoped BigOperators

variable {R X Y : Type*} [Semiring R]
  [AddCommMonoid X] [Module R X] [AddCommMonoid Y] [Module R Y]

/-- The hidden propagation from the visible state at time j to time n. -/
def hiddenHistory (c : X →ₗ[R] Y) (d : Module.End R Y) (x : ℕ → X) (n : ℕ) : Y :=
  ∑ j ∈ Finset.range n, (d ^ (n - 1 - j)) (c (x j))

/-- The kernel at lag k, where k counts steps spent inside the hidden sector. -/
def memoryKernel (b : Y →ₗ[R] X) (c : X →ₗ[R] Y) (d : Module.End R Y) (k : ℕ) :
    Module.End R X :=
  b.comp ((d ^ k).comp c)

/-- The visible forcing carried by the initial hidden state. -/
def initialSource (b : Y →ₗ[R] X) (d : Module.End R Y) (y₀ : Y) (n : ℕ) : X :=
  b ((d ^ n) y₀)

theorem hidden_variation_of_constants
    (c : X →ₗ[R] Y) (d : Module.End R Y) (x : ℕ → X) (y : ℕ → Y)
    (hy : ∀ n, y (n + 1) = c (x n) + d (y n)) (n : ℕ) :
    y n = (d ^ n) (y 0) + hiddenHistory c d x n := by
  induction n with
  | zero => simp [hiddenHistory]
  | succ n ih =>
    rw [hy, ih, map_add, hiddenHistory, hiddenHistory, map_sum, Finset.sum_range_succ]
    have hpower : d ((d ^ n) (y 0)) = (d ^ (n + 1)) (y 0) := by
      rw [pow_succ', mul_apply_eq_comp]
    have hsum :
        (∑ j ∈ Finset.range n, d ((d ^ (n - 1 - j)) (c (x j)))) =
          ∑ j ∈ Finset.range n, (d ^ (n + 1 - 1 - j)) (c (x j)) := by
      refine Finset.sum_congr rfl fun j hj => ?_
      have hle := Finset.mem_range.mp hj
      have he : n + 1 - 1 - j = (n - 1 - j) + 1 := by omega
      rw [he, pow_succ', mul_apply_eq_comp]
    rw [hpower, hsum]
    simp only [Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_apply_eq_self]
    ac_rfl

/-- Exact discrete elimination of the hidden block. -/
theorem visible_memory_equation
    (a : Module.End R X) (b : Y →ₗ[R] X) (c : X →ₗ[R] Y) (d : Module.End R Y)
    (x : ℕ → X) (y : ℕ → Y)
    (hx : ∀ n, x (n + 1) = a (x n) + b (y n))
    (hy : ∀ n, y (n + 1) = c (x n) + d (y n)) (n : ℕ) :
    x (n + 1) = a (x n) + initialSource b d (y 0) n +
      ∑ j ∈ Finset.range n, memoryKernel b c d (n - 1 - j) (x j) := by
  rw [hx, hidden_variation_of_constants c d x y hy n, hiddenHistory, map_add, map_sum]
  simp only [initialSource, memoryKernel, LinearMap.comp_apply, add_assoc]

theorem source_zero (b : Y →ₗ[R] X) (d : Module.End R Y) (n : ℕ) :
    initialSource b d 0 n = 0 := by
  simp [initialSource]

theorem kernel_zero_lag (b : Y →ₗ[R] X) (c : X →ₗ[R] Y) (d : Module.End R Y) :
    memoryKernel b c d 0 = b.comp c := by
  ext x
  simp [memoryKernel]

/-- Equal initial visible states give the same visible history exactly when the two
initial hidden sources agree at every step. -/
theorem visible_history_eq_iff_source_eq
    (a : Module.End R X) (b : Y →ₗ[R] X) (c : X →ₗ[R] Y) (d : Module.End R Y)
    (x x' : ℕ → X) (y y' : ℕ → Y) (h0 : x 0 = x' 0)
    (hx : ∀ n, x (n + 1) = a (x n) + b (y n))
    (hy : ∀ n, y (n + 1) = c (x n) + d (y n))
    (hx' : ∀ n, x' (n + 1) = a (x' n) + b (y' n))
    (hy' : ∀ n, y' (n + 1) = c (x' n) + d (y' n))
    [IsCancelAdd X] :
    (∀ n, x n = x' n) ↔ ∀ n, initialSource b d (y 0) n = initialSource b d (y' 0) n := by
  constructor
  · intro hall n
    have h := hall (n + 1)
    rw [visible_memory_equation a b c d x y hx hy,
      visible_memory_equation a b c d x' y' hx' hy'] at h
    simp only [hall] at h
    exact add_left_cancel (add_right_cancel h)
  · intro hs n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      cases n with
      | zero => exact h0
      | succ n =>
        rw [visible_memory_equation a b c d x y hx hy,
          visible_memory_equation a b c d x' y' hx' hy', hs, ih n (Nat.lt_succ_self n)]
        congr 1
        refine Finset.sum_congr rfl fun j hj => ?_
        rw [ih j (Nat.lt_trans (Finset.mem_range.mp hj) (Nat.lt_succ_self n))]

section TransformedSystem

variable {S E F : Type*} [Ring S] [AddCommGroup E] [Module S E]
  [AddCommGroup F] [Module S F]

/-- Eliminate the hidden equation using a left inverse of the hidden shifted block. -/
theorem transformed_visible_equation
    (a : Module.End S E) (b : F →ₗ[S] E) (c : E →ₗ[S] F)
    (d k : Module.End S F) (hk : k.comp d = LinearMap.id)
    (x x₀ : E) (y y₀ : F) (hx : a x - b y = x₀) (hy : d y - c x = y₀) :
    (a - b.comp (k.comp c)) x = x₀ + b (k y₀) := by
  have hd : d y = y₀ + c x := sub_eq_iff_eq_add.mp hy
  have hky : k (d y) = y := congrArg (fun l : Module.End S F ↦ l y) hk
  have hsol : y = k y₀ + k (c x) := by rw [← hky, hd, map_add]
  have hax := sub_eq_iff_eq_add.mp hx
  rw [hsol, map_add] at hax
  rw [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.comp_apply, hax,
    ← add_assoc, add_sub_cancel_right]

end TransformedSystem

section Continuous

open NormedSpace MeasureTheory

variable {U V : Type*}
  [NormedAddCommGroup U] [NormedSpace ℝ U]
  [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]

theorem hidden_continuous_elimination (c : U →L[ℝ] V) (d : V →L[ℝ] V)
    (x : ℝ → U) (y : ℝ → V) (hx : Continuous x)
    (hy : ∀ t, HasDerivAt y (c (x t) + d (y t)) t) (t : ℝ) :
    y t = exp (t • d) (y 0) + ∫ s in (0 : ℝ)..t, exp ((t - s) • d) (c (x s)) := by
  let f : ℝ → V := c ∘ x
  have hf : Continuous f := c.continuous.comp hx
  let g : ℝ → V := fun s ↦ exp ((-s) • d) (f s)
  have hg : Continuous g :=
    ((differentiable_exp_smul_const ℝ d).continuous.comp continuous_neg).clm_apply hf
  let v : ℝ → V := fun s ↦ exp (s • d) (y 0 + ∫ r in (0 : ℝ)..s, g r)
  have hinv (s : ℝ) (z : V) : exp (s • d) (exp ((-s) • d) z) = z := by
    rw [← ContinuousLinearMap.exp_add_smul_apply]
    simp
  have hcomm (s : ℝ) (z : V) : exp (s • d) (d z) = d (exp (s • d) z) :=
    congrArg (fun A : V →L[ℝ] V ↦ A z) (((Commute.refl d).smul_left s).exp_left.eq)
  have hv (s : ℝ) : HasDerivAt v (d (v s) + f s) s := by
    have hi := intervalIntegral.integral_hasDerivAt_right (hg.intervalIntegrable 0 s)
      hg.aestronglyMeasurable.stronglyMeasurableAtFilter hg.continuousAt
    have h := (hasDerivAt_exp_smul_const' d s).clm_apply
      ((hasDerivAt_const s (y 0)).add hi)
    simpa only [v, g, Pi.add_apply, zero_add, mul_apply_eq_comp, hcomm, hinv] using h
  have hv₀ : v 0 = y 0 := by simp [v]
  obtain ⟨sol, _, unique⟩ := d.existsUnique_hasDerivAt_add hf (y 0) 0
  have hy' (s : ℝ) : HasDerivAt y (d (y s) + f s) s := by
    simpa only [f, Function.comp_apply, add_comm] using hy s
  have heq : y = v := (unique y ⟨rfl, hy'⟩).trans (unique v ⟨hv₀, hv⟩).symm
  rw [heq]
  change v t = exp (t • d) (v 0) + _
  rw [hv₀]
  change exp (t • d) (y 0 + ∫ s in (0 : ℝ)..t, g s) = _
  rw [map_add, ← (exp (t • d)).intervalIntegral_comp_comm (hg.intervalIntegrable 0 t)]
  congr 1
  refine intervalIntegral.integral_congr (fun s _ ↦ ?_)
  change (exp (t • d)) (exp ((-s) • d) (c (x s))) = _
  rw [← ContinuousLinearMap.exp_add_smul_apply, sub_eq_add_neg]

theorem visible_continuous_memory_equation [CompleteSpace U]
    (a : U →L[ℝ] U) (b : V →L[ℝ] U) (c : U →L[ℝ] V) (d : V →L[ℝ] V)
    (x : ℝ → U) (y : ℝ → V) (hxc : Continuous x)
    (hx : ∀ t, HasDerivAt x (a (x t) + b (y t)) t)
    (hy : ∀ t, HasDerivAt y (c (x t) + d (y t)) t) (t : ℝ) :
    HasDerivAt x
      (a (x t) + b (exp (t • d) (y 0)) +
        ∫ s in (0 : ℝ)..t, b (exp ((t - s) • d) (c (x s)))) t := by
  have hContinuous :
      Continuous (fun s : ℝ ↦ exp ((t - s) • d) (c (x s))) :=
    ((differentiable_exp_smul_const ℝ d).continuous.comp
      (continuous_const.sub continuous_id)).clm_apply (c.continuous.comp hxc)
  have h := hx t
  rw [hidden_continuous_elimination c d x y hxc hy t, map_add,
    ← b.intervalIntegral_comp_comm (hContinuous.intervalIntegrable 0 t), ← add_assoc] at h
  exact h

end Continuous

end TauCetiRoadmap.HiddenStateElimination

/-! The Laplace bridge and scalar convergence controls are from Open Math Team B, lane B4. -/

noncomputable section

open MeasureTheory Set
open NormedSpace

namespace TauCetiRoadmap.HiddenStateElimination.LaplaceBridge

open TauCeti
open TauCeti.Semigroups
open TauCeti.Semigroups.StronglyContinuousSemigroup

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
  {omega M : ℝ} {z : ℂ}

/-- Convergence-carrying form of TauCeti's complex semigroup resolvent formula.
The first component of `HasLaplace` is proved from the phase-shifted resolvent integrability
lemma; no integrability assumption is hidden or added as a hypothesis. -/
theorem hasLaplace_realOperator (S : StronglyContinuousSemigroup X)
    (hS : S.IsComplexLinear) (hb : S.HasGrowthBound omega M)
    (hz : omega < z.re) (x : X) :
    HasLaplace (fun t : ℝ ↦ S.realOperator t x) z
      (LinearPMap.resolvent (S.complexGenerator hS) z x) := by
  refine HasLaplace.intro ?_ ?_
  · have hint := (S.phaseShift hS z.im).integrableOn_resolvent_integrand
      (hb.phaseShift hS z.im) z.re hz x
    refine hint.congr_fun (fun t ht ↦ ?_) measurableSet_Ioi
    change Real.exp (-(z.re * t)) • (S.phaseShift hS z.im).realOperator t x = _
    rw [S.phaseShift_realOperator_apply_of_nonneg hS z.im t ht.le,
      ← algebraMap_smul ℂ (Real.exp (-(z.re * t))), Complex.coe_algebraMap, smul_smul,
      Complex.ofReal_exp, ← Complex.exp_add]
    congr 2
    conv_rhs => rw [← Complex.re_add_im z]
    push_cast
    ring
  · calc
      (∫ t in Ioi (0 : ℝ), Complex.exp (-z * t) • S.realOperator t x) =
          ∫ t in Ioi (0 : ℝ), Complex.exp (-(z * t)) • S.realOperator t x := by
        apply setIntegral_congr_fun measurableSet_Ioi
        intro t ht
        ring_nf
      _ = LinearPMap.resolvent (S.complexGenerator hS) z x :=
        (S.resolvent_complexGenerator_apply hS hb hz x).symm

/-- Operator-norm Bochner integrability of the bounded-generator Laplace integrand.
This is stronger than integrability after evaluation at each vector, and is what the
operator-valued transform below uses. -/
theorem integrableOn_bounded_exp (D : X →L[ℂ] X) {z : ℂ} (hz : ‖D‖ < z.re) :
    IntegrableOn (fun t : ℝ ↦ Complex.exp (-z * t) • exp ((t : ℂ) • D)) (Ioi 0) := by
  let +nondep : NormedAlgebra ℚ (X →L[ℂ] X) := .restrictScalars ℚ ℂ _
  apply Integrable.mono'
    (integrableOn_exp_mul_Ioi (a := ‖D‖ - z.re) (by linarith) 0)
  · exact Continuous.aestronglyMeasurable (by fun_prop)
  · apply (ae_restrict_mem measurableSet_Ioi).mono
    intro t ht
    have ht0 : 0 ≤ t := ht.le
    calc
      ‖Complex.exp (-z * t) • exp ((t : ℂ) • D)‖ =
          Real.exp (-(z.re * t)) * ‖exp ((t : ℂ) • D)‖ := by
        rw [norm_smul, Complex.norm_exp]
        congr 1
        simp [Complex.mul_re]
      _ ≤ Real.exp (-(z.re * t)) * Real.exp (‖D‖ * t) := by
        gcongr
        simpa only [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht0] using
          TauCeti.norm_exp_smul_le ContinuousLinearMap.norm_id_le D (t : ℂ)
      _ = Real.exp ((‖D‖ - z.re) * t) := by
        rw [← Real.exp_add]
        congr 1
        ring

/-- The bounded-generator Laplace bridge, after an input `C x` and readout `B`.
The half-plane `‖D‖ < Re z` is sufficient for both convergence and resolvent existence.
`_root_.resolvent D z` is the inverse of `algebraMap ℂ _ z - D` in the bounded-operator
algebra, hence is precisely `(zI - D)⁻¹` at this resolvent point. -/
theorem hasLaplace_bounded_exp_comp_apply
    {Y F : Type*} [NormedAddCommGroup Y] [NormedSpace ℂ Y]
    [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]
    (D : X →L[ℂ] X) (C : Y →L[ℂ] X) (B : X →L[ℂ] F)
    {z : ℂ} (hz : ‖D‖ < z.re) (x : Y) :
    HasLaplace (fun t : ℝ ↦ B (exp ((t : ℂ) • D) (C x))) z
      (B (_root_.resolvent D z (C x))) := by
  let S : StronglyContinuousSemigroup X := ofBounded (D.restrictScalars ℝ)
  have hgen : S.generator = ((D : X →ₗ[ℂ] X).toPMap ⊤).restrictScalars ℝ := by
    change (ofBounded (D.restrictScalars ℝ)).generator = _
    rw [ofBounded_generator]
    apply LinearPMap.ext
    · simp
    · intro u hu hu'
      simp
  have hS : S.IsComplexLinear := S.isComplexLinear_of_generator_eq_restrictScalars hgen
  have hcgen : S.complexGenerator hS = (D : X →ₗ[ℂ] X).toPMap ⊤ :=
    S.complexGenerator_eq_of_generator_eq_restrictScalars hS hgen
  have hb : S.HasGrowthBound ‖D‖ 1 := by
    change (ofBounded (D.restrictScalars ℝ)).HasGrowthBound ‖D‖ 1
    simpa only [ContinuousLinearMap.norm_restrictScalars] using
      ofBounded_hasGrowthBound (D.restrictScalars ℝ)
  have hzρ : z ∈ _root_.resolventSet ℂ D := by
    rw [← ContinuousLinearMap.mem_resolventSet_toPMap_top_iff, ← hcgen]
    exact S.mem_resolventSet_complexGenerator hS hb hz
  have h := hasLaplace_realOperator S hS hb hz (C x)
  rw [hcgen, ContinuousLinearMap.resolvent_toPMap_top D hzρ] at h
  have hexp : EqOn (fun t : ℝ ↦ S.realOperator t (C x))
      (fun t : ℝ ↦ exp ((t : ℂ) • D) (C x)) (Ioi 0) := by
    intro t ht
    change (ofBounded (D.restrictScalars ℝ)).realOperator t (C x) = _
    rw [ofBounded_realOperator_apply_of_nonneg _ ht.le]
    change exp (t • D.restrictScalars ℝ) (C x) = exp ((t : ℂ) • D) (C x)
    have he : exp (t • D.restrictScalars ℝ) =
        (exp ((t : ℂ) • D)).restrictScalars ℝ := by
      rw [← ContinuousLinearMap.restrictScalars_smul,
        ← ContinuousLinearMap.restrictScalars_exp, Complex.coe_smul]
    exact congrArg (fun T : X →L[ℝ] X ↦ T (C x)) he
  exact B.hasLaplace ((hasLaplace_congr measurableSet_Ioi hexp).mp h)

/-- The integral equation alone, as a corollary rather than a convergence-carrying definition. -/
theorem integral_bounded_exp_comp_apply
    {Y F : Type*} [NormedAddCommGroup Y] [NormedSpace ℂ Y]
    [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]
    (D : X →L[ℂ] X) (C : Y →L[ℂ] X) (B : X →L[ℂ] F)
    {z : ℂ} (hz : ‖D‖ < z.re) (x : Y) :
    (∫ t in Ioi (0 : ℝ), Complex.exp (-z * t) • B (exp ((t : ℂ) • D) (C x))) =
      B (_root_.resolvent D z (C x)) :=
  (hasLaplace_bounded_exp_comp_apply D C B hz x).integral_eq

/-- Full operator-valued form of the requested identity.  Both integrability and the value are
in the Banach space `Y →L[ℂ] F`; neither is inferred merely from pointwise convergence. -/
theorem hasLaplace_bounded_exp_comp
    {Y F : Type*} [NormedAddCommGroup Y] [NormedSpace ℂ Y]
    [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]
    (D : X →L[ℂ] X) (C : Y →L[ℂ] X) (B : X →L[ℂ] F)
    {z : ℂ} (hz : ‖D‖ < z.re) :
    HasLaplace (fun t : ℝ ↦ (B.comp (exp ((t : ℂ) • D))).comp C) z
      ((B.comp (_root_.resolvent D z)).comp C) := by
  let L : (X →L[ℂ] X) →L[ℂ] (Y →L[ℂ] F) :=
    ((ContinuousLinearMap.compL ℂ Y X F).flip C).comp
      (ContinuousLinearMap.compL ℂ X X F B)
  have hint : IntegrableOn
      (fun t : ℝ ↦ Complex.exp (-z * t) • (B.comp (exp ((t : ℂ) • D))).comp C) (Ioi 0) := by
    change Integrable
      (fun t : ℝ ↦ Complex.exp (-z * t) • (B.comp (exp ((t : ℂ) • D))).comp C)
      (volume.restrict (Ioi 0))
    have h := L.integrable_comp (integrableOn_bounded_exp D hz)
    simpa only [Function.comp_def, map_smul, L, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.flip_apply, ContinuousLinearMap.compL_apply,
      ContinuousLinearMap.mul_def] using h
  refine HasLaplace.intro hint ?_
  apply ContinuousLinearMap.ext
  intro x
  rw [ContinuousLinearMap.integral_apply hint x]
  simpa only [smul_apply, ContinuousLinearMap.comp_apply] using
    integral_bounded_exp_comp_apply D C B hz x

/-- Operator-valued form with the resolvent displayed as an inverse unit of `zI - D`. -/
theorem hasLaplace_bounded_exp_comp_inv
    {Y F : Type*} [NormedAddCommGroup Y] [NormedSpace ℂ Y]
    [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]
    (D : X →L[ℂ] X) (C : Y →L[ℂ] X) (B : X →L[ℂ] F)
    {z : ℂ} (hz : ‖D‖ < z.re) (hzρ : z ∈ _root_.resolventSet ℂ D) :
    HasLaplace (fun t : ℝ ↦ (B.comp (exp ((t : ℂ) • D))).comp C) z
      ((B.comp (((hzρ.unit⁻¹ : (X →L[ℂ] X)ˣ) : X →L[ℂ] X))).comp C) := by
  simpa only [spectrum.resolvent_eq hzρ] using hasLaplace_bounded_exp_comp D C B hz

/-- Resolvent existence alone does not imply Laplace convergence: for scalar `D = 1`, `1/2` is
in the resolvent set even though it lies to the left of the orbit's growth abscissa. -/
theorem half_mem_resolventSet_one_complex :
    (1 / 2 : ℂ) ∈ _root_.resolventSet ℂ (1 : ℂ) := by
  change IsUnit (algebraMap ℂ ℂ (1 / 2 : ℂ) - 1)
  rw [Algebra.algebraMap_self, RingHom.id_apply]
  exact isUnit_iff_ne_zero.mpr (by norm_num)

/-- At the same point the scalar orbit `exp (t * 1)` has no Laplace transform, despite positive
`Re z`.  Thus neither `0 < Re z` nor resolvent existence can replace `‖D‖ < Re z`. -/
theorem not_hasLaplace_exp_one_at_half (w : ℂ) :
    ¬ HasLaplace (fun t : ℝ ↦ Complex.exp ((1 : ℂ) * t) • (1 : ℂ)) (1 / 2 : ℂ) w := by
  exact not_hasLaplace_cexp_mul_smul_const_of_re_le (c := (1 : ℂ)) one_ne_zero
    (by norm_num) w


end TauCetiRoadmap.HiddenStateElimination.LaplaceBridge

end
