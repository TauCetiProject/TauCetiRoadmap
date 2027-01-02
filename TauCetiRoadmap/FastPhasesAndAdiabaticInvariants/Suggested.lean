import Mathlib
import TauCeti.Analysis.Calculus.IntervalIntegral.ParametricPrimitive
import TauCeti.Analysis.ODE.Maximal
import TauCeti.Analysis.ODE.PeriodicAveraging.Primitive
import TauCeti.Geometry.Symplectic.Hamiltonian.Oscillator.ActionAngle

/-!
# Suggested statements: fast phases and adiabatic invariants

`README.md` is the roadmap and is definitive. This file gives suggested Lean forms of the headline
statements that carry a Lean name there. It is not an exhaustive checklist: the README
also states targets in prose. Names and forms are suggestions. The `#check` lines
name the library results that the proof routes of the sections apply.
-/

noncomputable section

open Filter MeasureTheory Set TauCeti Topology
open scoped Matrix ContDiff Real RealInnerProductSpace

namespace TauCetiRoadmap.FastPhasesAndAdiabaticInvariants

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The data of a system `x' = ε f(ε, x, θ)`, `θ' = Ω(x) + ε g(ε, x, θ)` with one fast phase, for
slow variables `x` in an open set `U`. -/
structure FastPhaseSystem (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  /-- The domain of the slow variables. -/
  U : Set E
  /-- The frequency of the phase. -/
  Ω : E → ℝ
  /-- The rate of change of the slow variables. -/
  f : ℝ → E → ℝ → E
  /-- The correction of the frequency. -/
  g : ℝ → E → ℝ → ℝ
  isOpen_U : IsOpen U
  contDiffOn_Ω : ContDiffOn ℝ ∞ Ω U
  contDiffOn_f : ContDiffOn ℝ ∞ ↿f {p | p.2.1 ∈ U}
  contDiffOn_g : ContDiffOn ℝ ∞ ↿g {p | p.2.1 ∈ U}
  periodic_f : ∀ ε, ∀ x ∈ U, Function.Periodic (f ε x) (2 * π)
  periodic_g : ∀ ε, ∀ x ∈ U, Function.Periodic (g ε x) (2 * π)
  frequency_ne_zero : ∀ x ∈ U, Ω x ≠ 0

/-- The curve `(x, θ)` is a solution on `[0, T]`. -/
def FastPhaseSystem.IsSolution (S : FastPhaseSystem E) (ε T : ℝ) (x : ℝ → E) (θ : ℝ → ℝ) : Prop :=
  ∀ t ∈ Icc 0 T, x t ∈ S.U ∧ HasDerivWithinAt x (ε • S.f ε (x t) (θ t)) (Icc 0 T) t ∧
    HasDerivWithinAt θ (S.Ω (x t) + ε * S.g ε (x t) (θ t)) (Icc 0 T) t

/-! ## Layer 1: averaging over one fast phase -/

-- §§1.1, 1.2: the corrector, the comparison of solutions, and continuation in a compact set
#check @PeriodicAveraging.centeredPrimitive
#check @PeriodicAveraging.eq_centeredPrimitive_of_hasDerivAt
#check @Convex.contDiffOn_parametric_primitive
#check @dist_le_of_approx_trajectories_ODE_of_mem
#check @mem_odeMaximalInterval_of_isCompact_of_mapsTo_Ico
#check @LocallyLipschitzOn.exists_lipschitzOnWith_of_compact
#check @Function.Periodic.intervalIntegral_add_eq

/-- §1.1. Averaging over one fast phase: if a solution `y` of the averaged system stays in the
compact set `K` for `0 ≤ t ≤ T / ε`, the solutions of the full system with `x 0 = y 0` exist for
these `t`, and `‖x t - y t‖ ≤ C ε`. -/
theorem exists_norm_sub_averaged_le [FiniteDimensional ℝ E] (S : FastPhaseSystem E) {K : Set E}
    (hK : IsCompact K) (hKU : K ⊆ S.U) {T : ℝ} (hT : 0 < T) :
    ∃ C, ∃ ε₀ > 0, ∀ ε ∈ Ioc 0 ε₀, ∀ y : ℝ → E,
      (∀ t ∈ Icc 0 (T / ε), y t ∈ K ∧
        HasDerivWithinAt y (ε • PeriodicAveraging.mean (2 * π) (S.f 0 (y t))) (Icc 0 (T / ε)) t) →
      (∀ θ₀, ∃ x θ, S.IsSolution ε (T / ε) x θ ∧ x 0 = y 0 ∧ θ 0 = θ₀) ∧
      ∀ x θ, S.IsSolution ε (T / ε) x θ → x 0 = y 0 →
        ∀ t ∈ Icc 0 (T / ε), ‖x t - y t‖ ≤ C * ε := by
  sorry

/-- §1.2: `Φ` is an action of the circle `ℝ / 2πℤ` on the open set `O`. -/
structure IsCircleAction (Φ : ℝ → E → E) (O : Set E) : Prop where
  contDiffOn : ContDiffOn ℝ 1 (Function.uncurry Φ) (univ ×ˢ O)
  mapsTo : ∀ s, MapsTo (Φ s) O O
  zero : ∀ z ∈ O, Φ 0 z = z
  add : ∀ s t, ∀ z ∈ O, Φ (s + t) z = Φ s (Φ t z)
  period : ∀ z ∈ O, Φ (2 * π) z = z

/-- §1.2. Averaging over the orbits of a circle action: for a fast motion along the orbits, the
invariant functions `ψ` follow the averaged equation `y' = G y` with an error of at most `C ε`. -/
theorem IsCircleAction.exists_norm_sub_le [FiniteDimensional ℝ E] {W : Type*}
    [NormedAddCommGroup W] [NormedSpace ℝ W] [FiniteDimensional ℝ W] {Φ : ℝ → E → E} {O K : Set E}
    {P K' : Set W} (hO : IsOpen O) (hΦ : IsCircleAction Φ O) {Ω : E → ℝ} {F : E → E} {ψ : E → W}
    {G : W → W} (hΩ : ContDiffOn ℝ 1 Ω O) (hΩ₀ : ∀ z ∈ O, Ω z ≠ 0)
    (hΩΦ : ∀ s, ∀ z ∈ O, Ω (Φ s z) = Ω z) (hF : ContDiffOn ℝ 1 F O) (hψ : ContDiffOn ℝ 2 ψ O)
    (hψΦ : ∀ s, ∀ z ∈ O, ψ (Φ s z) = ψ z) (hP : IsOpen P) (hG : ContDiffOn ℝ 1 G P)
    (hψP : MapsTo ψ O P)
    (hmean : ∀ z ∈ O,
      PeriodicAveraging.mean (2 * π) (fun s ↦ fderiv ℝ ψ (Φ s z) (F (Φ s z))) = G (ψ z))
    (hK : IsCompact K) (hKO : K ⊆ O) (hK' : IsCompact K') (hKP : K' ⊆ P) {T : ℝ} (hT : 0 < T) :
    ∃ C, ∀ ε > 0, ∀ (z : ℝ → E) (y : ℝ → W),
      (∀ t ∈ Icc 0 T, z t ∈ K ∧
        HasDerivWithinAt z ((ε⁻¹ * Ω (z t)) • deriv (fun s ↦ Φ s (z t)) 0 + F (z t)) (Icc 0 T) t) →
      (∀ t ∈ Icc 0 T, y t ∈ K' ∧ HasDerivWithinAt y (G (y t)) (Icc 0 T) t) → y 0 = ψ (z 0) →
      ∀ t ∈ Icc 0 T, ‖ψ (z t) - y t‖ ≤ C * ε := by
  sorry

/-! ## Layer 2: elimination of the phase to every order -/

/-- §2.1: the functions `u`, `v` define a change of variables that eliminates the phase from the
system up to the order `N`, and `F`, `G` are the right sides of the new system. -/
structure IsElimination (S : FastPhaseSystem E) (N : ℕ) (u : ℝ → E → ℝ → E) (v : ℝ → E → ℝ → ℝ)
    (F : ℝ → E → E) (G : ℝ → E → ℝ) : Prop where
  contDiffOn_u : ContDiffOn ℝ ∞ ↿u {p | p.2.1 ∈ S.U}
  contDiffOn_v : ContDiffOn ℝ ∞ ↿v {p | p.2.1 ∈ S.U}
  contDiffOn_F : ContDiffOn ℝ ∞ ↿F {p | p.2 ∈ S.U}
  contDiffOn_G : ContDiffOn ℝ ∞ ↿G {p | p.2 ∈ S.U}
  periodic_u : ∀ ε, ∀ x ∈ S.U, Function.Periodic (u ε x) (2 * π)
  periodic_v : ∀ ε, ∀ x ∈ S.U, Function.Periodic (v ε x) (2 * π)
  F_zero : ∀ x ∈ S.U, F 0 x = PeriodicAveraging.mean (2 * π) (S.f 0 x)
  G_zero : ∀ x ∈ S.U, G 0 x = S.Ω x
  remainder : ∀ K ⊆ S.U, IsCompact K → ∃ C, ∃ ε₀ > 0, ∀ ε ∈ Ioc 0 ε₀,
    ∀ (T : ℝ) (x : ℝ → E) (θ : ℝ → ℝ), S.IsSolution ε T x θ → (∀ t ∈ Icc 0 T, x t ∈ K) →
      ∀ t ∈ Icc 0 T, ∃ (X' : E) (Θ' : ℝ),
        HasDerivWithinAt (fun t ↦ x t + ε • u ε (x t) (θ t)) X' (Icc 0 T) t ∧
        HasDerivWithinAt (fun t ↦ θ t + ε * v ε (x t) (θ t)) Θ' (Icc 0 T) t ∧
        ‖X' - ε • F ε (x t + ε • u ε (x t) (θ t))‖ ≤ C * ε ^ (N + 1) ∧
        |Θ' - G ε (x t + ε • u ε (x t) (θ t))| ≤ C * ε ^ (N + 1)

/-- §2.1. For every order `N` there is a smooth change of variables, periodic in the phase and
close to the identity, that eliminates the phase up to the order `N`. -/
theorem exists_isElimination [FiniteDimensional ℝ E] (S : FastPhaseSystem E) (N : ℕ) :
    ∃ u v F G, IsElimination S N u v F G := by
  sorry

/-- §2.2. Averaging of the order `N`: in the variables of an elimination up to the order `N`, the
slow variables follow `y' = ε F(ε, y)` for `0 ≤ t ≤ T / ε` with an error of at most `C ε ^ N`. -/
theorem IsElimination.exists_norm_sub_le_pow [FiniteDimensional ℝ E] {S : FastPhaseSystem E}
    {N : ℕ} {u : ℝ → E → ℝ → E} {v : ℝ → E → ℝ → ℝ} {F : ℝ → E → E} {G : ℝ → E → ℝ}
    (h : IsElimination S N u v F G) {K : Set E} (hK : IsCompact K) (hKU : K ⊆ S.U) {T : ℝ}
    (hT : 0 < T) :
    ∃ C, ∃ ε₀ > 0, ∀ ε ∈ Ioc 0 ε₀, ∀ (x y : ℝ → E) (θ : ℝ → ℝ), S.IsSolution ε (T / ε) x θ →
      (∀ t ∈ Icc 0 (T / ε), y t ∈ K ∧
        HasDerivWithinAt y (ε • F ε (y t)) (Icc 0 (T / ε)) t) →
      x 0 ∈ K → y 0 = x 0 + ε • u ε (x 0) (θ 0) →
      ∀ t ∈ Icc 0 (T / ε), ‖x t + ε • u ε (x t) (θ t) - y t‖ ≤ C * ε ^ N := by
  sorry

/-! ## Layer 3: Lagrangians that are linear in the velocities -/

section PhaseSpace

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The Lagrange matrix `∂ᵢ Aⱼ - ∂ⱼ Aᵢ` of the one-form `A`. -/
def lagrangeMatrix (A : (ι → ℝ) → ι → ℝ) (z : ι → ℝ) : Matrix ι ι ℝ :=
  Matrix.of fun i j ↦ fderiv ℝ A z (Pi.single i 1) j - fderiv ℝ A z (Pi.single j 1) i

/-- The equations of motion of the Lagrangian `A(t, z) · z' - H(t, z)` for the velocity `V`, at the
time `t` and the point `z`. -/
def IsPhaseSpaceVelocity (A : ℝ → (ι → ℝ) → ι → ℝ) (H : ℝ → (ι → ℝ) → ℝ)
    (V : ℝ → (ι → ℝ) → ι → ℝ) (t : ℝ) (z : ι → ℝ) : Prop :=
  ∀ i, (lagrangeMatrix (A t) z *ᵥ V t z) i =
    fderiv ℝ (H t) z (Pi.single i 1) + deriv (fun s ↦ A s z i) t

-- §3.1: the second derivatives of the one-form at a point
#check @ContDiffAt.isSymmSndFDerivAt

/-- §3.1. Liouville's theorem: the equations of motion of a Lagrangian that is linear in the
velocities preserve the density `√(det ω)`, which may depend on the time. -/
theorem deriv_sqrt_det_add_div_eq_zero {A V : ℝ → (ι → ℝ) → ι → ℝ} {H : ℝ → (ι → ℝ) → ℝ} {t : ℝ}
    {z : ι → ℝ} (hA : ContDiffAt ℝ 2 (Function.uncurry A) (t, z))
    (hH : ContDiffAt ℝ 2 (Function.uncurry H) (t, z))
    (hV : ∀ᶠ p in 𝓝 (t, z), IsPhaseSpaceVelocity A H V p.1 p.2)
    (hdet : (lagrangeMatrix (A t) z).det ≠ 0) :
    deriv (fun s ↦ √(lagrangeMatrix (A s) z).det) t +
      ∑ i, fderiv ℝ (fun y ↦ √(lagrangeMatrix (A t) y).det * V t y i) z (Pi.single i 1) = 0 := by
  sorry

end PhaseSpace

/-- §3.2: the one-form `𝐀(X) + u 𝐛(X)` in the coordinates `(X, u)`. -/
def addSMulForm (a b : (Fin 3 → ℝ) → Fin 3 → ℝ) (z : Fin 4 → ℝ) : Fin 4 → ℝ :=
  Fin.snoc (fun i ↦ a (Fin.init z) i + z 3 * b (Fin.init z) i) 0

/-- The curl of a vector field. -/
def curl (a : (Fin 3 → ℝ) → Fin 3 → ℝ) (x : Fin 3 → ℝ) : Fin 3 → ℝ :=
  let D (i j : Fin 3) : ℝ := fderiv ℝ a x (Pi.single i 1) j
  ![D 1 2 - D 2 1, D 2 0 - D 0 2, D 0 1 - D 1 0]

/-- §3.2. The determinant of the Lagrange matrix of `𝐀 + u 𝐛` is `(𝐛 · (curl 𝐀 + u curl 𝐛))²`. -/
theorem det_lagrangeMatrix_addSMulForm {a b : (Fin 3 → ℝ) → Fin 3 → ℝ}
    (z : Fin 4 → ℝ)
    (ha : DifferentiableAt ℝ a (Fin.init z)) (hb : DifferentiableAt ℝ b (Fin.init z)) :
    (lagrangeMatrix (addSMulForm a b) z).det =
      (b (Fin.init z) ⬝ᵥ (curl a (Fin.init z) + z 3 • curl b (Fin.init z))) ^ 2 := by
  sorry

/-! ## Layer 4: adiabatic invariance of the action -/

/-- The data of the Hamiltonian `h(λ, I) + ε k(ε, λ, I, θ)` with the slow parameter `λ = ε t`, for
pairs `(λ, I)` in an open set `D`. -/
structure SlowHamiltonian where
  /-- The domain of the parameter and the action. -/
  D : Set (ℝ × ℝ)
  /-- The Hamiltonian for a fixed parameter. -/
  h : ℝ → ℝ → ℝ
  /-- The correction from the change of the parameter. -/
  k : ℝ → ℝ → ℝ → ℝ → ℝ
  isOpen_D : IsOpen D
  contDiffOn_h : ContDiffOn ℝ ∞ ↿h D
  contDiffOn_k : ContDiffOn ℝ ∞ ↿k {p | (p.2.1, p.2.2.1) ∈ D}
  periodic_k : ∀ ε l I, (l, I) ∈ D → Function.Periodic (k ε l I) (2 * π)
  frequency_ne_zero : ∀ l I, (l, I) ∈ D → deriv (h l) I ≠ 0

/-- The curve `(I, θ)` is a solution on `[0, T / ε]`. -/
def SlowHamiltonian.IsSolution (S : SlowHamiltonian) (ε T : ℝ) (I θ : ℝ → ℝ) : Prop :=
  ∀ t ∈ Icc 0 (T / ε), (ε * t, I t) ∈ S.D ∧
    HasDerivWithinAt I (-ε * deriv (S.k ε (ε * t) (I t)) (θ t)) (Icc 0 (T / ε)) t ∧
    HasDerivWithinAt θ (deriv (S.h (ε * t)) (I t) +
      ε * deriv (fun J ↦ S.k ε (ε * t) J (θ t)) (I t)) (Icc 0 (T / ε)) t

/-- §4.1. The action is an adiabatic invariant: it changes by at most `C ε` for
`0 ≤ t ≤ T / ε`. -/
theorem SlowHamiltonian.exists_abs_action_sub_le (S : SlowHamiltonian) {T : ℝ} (hT : 0 < T)
    {K : Set ℝ} (hK : IsCompact K) (hKD : Icc 0 T ×ˢ K ⊆ S.D) :
    ∃ C, ∃ ε₀ > 0, ∀ ε ∈ Ioc 0 ε₀, ∀ I θ : ℝ → ℝ, S.IsSolution ε T I θ → I 0 ∈ K →
      ∀ t ∈ Icc 0 (T / ε), |I t - I 0| ≤ C * ε := by
  sorry

/-- §4.2. For every `N` there is a corrected action `I + ε w` that changes by at most `C ε ^ N`
for `0 ≤ t ≤ T / ε`. The correction is zero at each parameter near which `k` vanishes. -/
theorem SlowHamiltonian.exists_invariant_to_order (S : SlowHamiltonian) (N : ℕ) :
    ∃ w : ℝ → ℝ → ℝ → ℝ → ℝ, ContDiffOn ℝ ∞ ↿w {p | (p.2.1, p.2.2.1) ∈ S.D} ∧
      (∀ ε l I, (l, I) ∈ S.D → Function.Periodic (w ε l I) (2 * π)) ∧
      (∀ l, (∀ᶠ l' in 𝓝 l, ∀ ε I θ, (l', I) ∈ S.D → S.k ε l' I θ = 0) →
        ∀ ε I θ, (l, I) ∈ S.D → w ε l I θ = 0) ∧
      ∀ T > 0, ∀ K : Set ℝ, IsCompact K → Icc 0 T ×ˢ K ⊆ S.D → ∃ C, ∃ ε₀ > 0, ∀ ε ∈ Ioc 0 ε₀,
        ∀ I θ : ℝ → ℝ, S.IsSolution ε T I θ → I 0 ∈ K → ∀ t ∈ Icc 0 (T / ε),
          |(I t + ε * w ε (ε * t) (I t) (θ t)) - (I 0 + ε * w ε 0 (I 0) (θ 0))| ≤ C * ε ^ N := by
  sorry

/-- §4.3: the action `(x'² + w² x²) / (2 w)` at the time `t` of an oscillator of mass one with the
frequency `w t` and the position `x t`. -/
def instantaneousAction (w x : ℝ → ℝ) (t : ℝ) : ℝ := oscillatorAction 1 (w t) (x t, deriv x t)

-- §4.3: the action–angle parametrization for a fixed frequency, integration by parts, uniqueness
#check @oscillatorActionAngle
#check @intervalIntegral.integral_mul_deriv_eq_deriv_mul
#check @ODE_solution_unique_of_mem_Icc_right

/-- §4.3. A bound for the change of the action of an oscillator whose frequency depends on the
time, without a small parameter. -/
theorem abs_instantaneousAction_sub_le {w x : ℝ → ℝ} (hw : ContDiff ℝ 2 w) (hpos : ∀ t, 0 < w t)
    (hx : ContDiff ℝ 2 x) (hode : ∀ t, deriv (deriv x) t = -w t ^ 2 * x t) {t : ℝ} (ht : 0 ≤ t) :
    |instantaneousAction w x t - instantaneousAction w x 0| ≤
      |deriv w t / (2 * w t ^ 2)| * instantaneousAction w x t +
      |deriv w 0 / (2 * w 0 ^ 2)| * instantaneousAction w x 0 +
      ∫ s in (0 : ℝ)..t,
        |deriv (fun r ↦ deriv w r / (2 * w r ^ 2)) s| * instantaneousAction w x s := by
  sorry

/-- §4.3. If the frequency changes smoothly and slowly from one constant value to another, the
total change of the action is smaller than every power of `ε`. -/
theorem exists_abs_instantaneousAction_sub_le_pow {w : ℝ → ℝ} (hw : ContDiff ℝ ∞ w)
    (hpos : ∀ l, 0 < w l) (h₀ : ∀ᶠ l in 𝓝 0, w l = w 0) (h₁ : ∀ᶠ l in 𝓝 1, w l = w 1) (N : ℕ) :
    ∃ C, ∃ ε₀ > 0, ∀ ε ∈ Ioc 0 ε₀, ∀ x : ℝ → ℝ, ContDiff ℝ 2 x →
      (∀ t, deriv (deriv x) t = -w (ε * t) ^ 2 * x t) →
      |instantaneousAction (fun t ↦ w (ε * t)) x (1 / ε) -
          instantaneousAction (fun t ↦ w (ε * t)) x 0| ≤
        C * ε ^ N * instantaneousAction (fun t ↦ w (ε * t)) x 0 := by
  sorry

/-! ## Layer 5: fast rotation of the velocity about a vector field in three dimensions -/

section Rotation

/-- Three-dimensional Euclidean space. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- The component of `v` along `B(x)`. -/
def parallelComponent (B : E3 → E3) (x v : E3) : ℝ := ⟪v, B x⟫ / ‖B x‖

/-- The function `|v_⊥|² / (2 |B(x)|)`. -/
def transverseAction (B : E3 → E3) (x v : E3) : ℝ :=
  (‖v‖ ^ 2 - parallelComponent B x v ^ 2) / (2 * ‖B x‖)

/-- The equations `x' = v` and `ε v' = v × B(x)` on `[0, T]`. -/
def IsFastRotation (B : E3 → E3) (ε T : ℝ) (x v : ℝ → E3) : Prop :=
  ∀ t ∈ Icc 0 T, HasDerivWithinAt x (v t) (Icc 0 T) t ∧
    HasDerivWithinAt v (ε⁻¹ • WithLp.toLp 2 (crossProduct (v t).ofLp (B (x t)).ofLp)) (Icc 0 T) t

variable {B : E3 → E3} {U K : Set E3}

/-- §5.1. The function `|v_⊥|² / (2 |B|)` is an adiabatic invariant: it changes by at most `C ε`
for `0 ≤ t ≤ T`, while the position stays in a compact set. -/
theorem exists_abs_transverseAction_sub_le (hU : IsOpen U) (hB : ContDiffOn ℝ 2 B U)
    (hne : ∀ x ∈ U, B x ≠ 0)
    (hdiv : ∀ x ∈ U, LinearMap.trace ℝ E3 (fderiv ℝ B x : E3 →ₗ[ℝ] E3) = 0)
    (hK : IsCompact K) (hKU : K ⊆ U) {T R : ℝ} (hT : 0 < T) :
    ∃ C, ∀ ε > 0, ∀ x v : ℝ → E3, IsFastRotation B ε T x v → (∀ t ∈ Icc 0 T, x t ∈ K) →
      ‖v 0‖ ≤ R →
      ∀ t ∈ Icc 0 T, |transverseAction B (x t) (v t) - transverseAction B (x 0) (v 0)| ≤ C * ε := by
  sorry

/-- §5.2. The position and the parallel velocity are within `C ε` of a motion along one field line
with the potential `μ |B|`, where `μ` is the initial value of `|v_⊥|² / (2 |B|)`. -/
theorem exists_norm_sub_fieldLineMotion_le (hU : IsOpen U) (hB : ContDiffOn ℝ 2 B U)
    (hne : ∀ x ∈ U, B x ≠ 0)
    (hdiv : ∀ x ∈ U, LinearMap.trace ℝ E3 (fderiv ℝ B x : E3 →ₗ[ℝ] E3) = 0)
    (hK : IsCompact K) (hKU : K ⊆ U) {T R : ℝ} (hT : 0 < T) :
    ∃ C, ∀ ε > 0, ∀ x v y : ℝ → E3, ∀ u : ℝ → ℝ, IsFastRotation B ε T x v →
      (∀ t ∈ Icc 0 T, x t ∈ K) → ‖v 0‖ ≤ R → y 0 = x 0 → u 0 = parallelComponent B (x 0) (v 0) →
      (∀ t ∈ Icc 0 T, y t ∈ K ∧
        HasDerivWithinAt y ((u t / ‖B (y t)‖) • B (y t)) (Icc 0 T) t ∧
        HasDerivWithinAt u (-transverseAction B (x 0) (v 0) *
          fderiv ℝ (fun p ↦ ‖B p‖) (y t) (‖B (y t)‖⁻¹ • B (y t))) (Icc 0 T) t) →
      ∀ t ∈ Icc 0 T, ‖x t - y t‖ ≤ C * ε ∧ |parallelComponent B (x t) (v t) - u t| ≤ C * ε := by
  sorry

end Rotation

end TauCetiRoadmap.FastPhasesAndAdiabaticInvariants
