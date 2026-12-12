import Mathlib
import TauCeti.Analysis.ODE.Linear
import TauCeti.Dynamics.Flow.Stable
import TauCeti.Dynamics.Flow.OfLipschitz

/-!
# The Hartman–Grobman theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the four
definitions they need: hyperbolicity of a linear vector field and of a linear map (no complex
root of the characteristic polynomial on the imaginary axis, respectively on the unit circle),
and the stable and unstable subspaces of a linear flow, as submodules whose points are Tau Ceti's
stable and unstable sets of the origin.

Linear flows are Tau Ceti's `ContinuousLinearMap.flow`, the flow of a globally Lipschitz vector
field is Tau Ceti's `TauCeti.flowOfLipschitz`, and a topological conjugacy of flows is a
homeomorphism that is a Mathlib `Flow.IsSemiconjugacy`. Every headline theorem of the README is
stated here.
-/

noncomputable section

namespace TauCetiRoadmap.HartmanGrobmanTheorem

open Filter Topology Metric Polynomial
open scoped NNReal

section Definitions

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- 1.1 A linear vector field `A` on a finite-dimensional real space is *hyperbolic* when no
complex root of its characteristic polynomial lies on the imaginary axis. -/
def IsHyperbolic (A : E →L[ℝ] E) : Prop :=
  ∀ y : ℝ, aeval ((y : ℂ) * Complex.I) (LinearMap.charpoly (A : E →ₗ[ℝ] E)) ≠ 0

/-- 1.2 A linear map `A` on a finite-dimensional real space is *hyperbolic as a map* when no
complex root of its characteristic polynomial lies on the unit circle. -/
def IsHyperbolicMap (A : E →L[ℝ] E) : Prop :=
  ∀ z : ℂ, ‖z‖ = 1 → aeval z (LinearMap.charpoly (A : E →ₗ[ℝ] E)) ≠ 0

/-- 1.1 The stable subspace of the linear flow `exp (t A)`: the points whose orbit tends to `0`
as `t → ∞` (Tau Ceti's stable set of `0`), as a submodule. -/
def stableSubspace (A : E →L[ℝ] E) : Submodule ℝ E where
  carrier := A.flow.stableSet 0
  add_mem' {x y} hx hy := by
    simp only [Flow.mem_stableSet, ContinuousLinearMap.flow_apply,
      map_add] at hx hy ⊢
    simpa using hx.add hy
  zero_mem' := by
    simp only [Flow.mem_stableSet, ContinuousLinearMap.flow_apply, map_zero]
    exact tendsto_const_nhds
  smul_mem' c x hx := by
    simp only [Flow.mem_stableSet, ContinuousLinearMap.flow_apply,
      map_smul] at hx ⊢
    simpa using hx.const_smul c

/-- 1.1 The unstable subspace of the linear flow `exp (t A)`: the points whose orbit tends to
`0` as `t → -∞` (Tau Ceti's unstable set of `0`), as a submodule. -/
def unstableSubspace (A : E →L[ℝ] E) : Submodule ℝ E where
  carrier := A.flow.unstableSet 0
  add_mem' {x y} hx hy := by
    simp only [Flow.mem_unstableSet, ContinuousLinearMap.flow_apply,
      map_add] at hx hy ⊢
    simpa using hx.add hy
  zero_mem' := by
    simp only [Flow.mem_unstableSet, ContinuousLinearMap.flow_apply, map_zero]
    exact tendsto_const_nhds
  smul_mem' c x hx := by
    simp only [Flow.mem_unstableSet, ContinuousLinearMap.flow_apply,
      map_smul] at hx ⊢
    simpa using hx.const_smul c

end Definitions

/-! ## Layer 1: hyperbolic linear flows and maps -/

section Linear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- 1.1 The exponential dichotomy of a hyperbolic linear flow: the stable and unstable subspaces
are complementary, and for some `K` and `α > 0` the flow contracts the stable subspace like
`K e^(-α t)` in forward time and the unstable subspace like `K e^(-α t)` in backward time. -/
theorem exists_exponential_dichotomy (A : E →L[ℝ] E) (hA : IsHyperbolic A) :
    IsCompl (stableSubspace A) (unstableSubspace A) ∧
      ∃ K α : ℝ, 0 < α ∧ ∀ t : ℝ, 0 ≤ t →
        (∀ x ∈ stableSubspace A, ‖A.flow t x‖ ≤ K * Real.exp (-(α * t)) * ‖x‖) ∧
        (∀ x ∈ unstableSubspace A, ‖A.flow (-t) x‖ ≤ K * Real.exp (-(α * t)) * ‖x‖) := by
  sorry

/-- 1.2 The dichotomy of an invertible linear map hyperbolic as a map: complementary invariant
subspaces on which the forward, respectively backward, iterates contract geometrically. -/
theorem exists_discrete_dichotomy (A : E ≃L[ℝ] E) (hA : IsHyperbolicMap (A : E →L[ℝ] E)) :
    ∃ Es Eu : Submodule ℝ E, IsCompl Es Eu ∧ (∀ x ∈ Es, A x ∈ Es) ∧ (∀ x ∈ Eu, A x ∈ Eu) ∧
      ∃ K lam : ℝ, 0 ≤ lam ∧ lam < 1 ∧ ∀ n : ℕ,
        (∀ x ∈ Es, ‖(⇑A)^[n] x‖ ≤ K * lam ^ n * ‖x‖) ∧
        (∀ x ∈ Eu, ‖(⇑A.symm)^[n] x‖ ≤ K * lam ^ n * ‖x‖) := by
  sorry

/-- 1.3 Topological classification of hyperbolic linear flows (Teschl, Theorem 9.10): two
hyperbolic linear flows on spaces of the same dimension whose stable subspaces have the same
dimension are topologically conjugate. -/
theorem exists_homeomorph_isSemiconjugacy_flow {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (A : E →L[ℝ] E) (B : F →L[ℝ] F) (hA : IsHyperbolic A) (hB : IsHyperbolic B)
    (hdim : Module.finrank ℝ E = Module.finrank ℝ F)
    (hs : Module.finrank ℝ (stableSubspace A) = Module.finrank ℝ (stableSubspace B)) :
    ∃ φ : E ≃ₜ F, φ 0 = 0 ∧ Flow.IsSemiconjugacy φ A.flow B.flow := by
  sorry

end Linear

/-! ## Layer 2: the conjugacy lemma and the Hartman–Grobman theorem for maps -/

section Maps

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- 2.1 The conjugacy lemma (Teschl, Lemma 9.7): for an invertible linear map with a dichotomy
there is `ε > 0` such that for every bounded `ε`-Lipschitz `g` there is a homeomorphism
`φ = id + h`, `h` bounded, with `φ ∘ A = (A + g) ∘ φ`; it fixes `0` when `g` does, and it is the
only continuous map `id + h` with `h` bounded satisfying this equation. -/
theorem exists_conjugacy_of_lipschitz (A : E ≃L[ℝ] E) (Es Eu : Submodule ℝ E)
    (hc : IsCompl Es Eu) (hs : ∀ x ∈ Es, A x ∈ Es) (hu : ∀ x ∈ Eu, A x ∈ Eu) (K lam : ℝ)
    (hlam0 : 0 ≤ lam) (hlam : lam < 1) (hKs : ∀ n : ℕ, ∀ x ∈ Es, ‖(⇑A)^[n] x‖ ≤ K * lam ^ n * ‖x‖)
    (hKu : ∀ n : ℕ, ∀ x ∈ Eu, ‖(⇑A.symm)^[n] x‖ ≤ K * lam ^ n * ‖x‖) :
    ∃ ε : ℝ≥0, 0 < ε ∧ ∀ g : E → E, LipschitzWith ε g → (∃ C, ∀ x, ‖g x‖ ≤ C) →
      ∃ φ : E ≃ₜ E, (∃ C, ∀ x, ‖φ x - x‖ ≤ C) ∧ (∀ x, φ (A x) = A (φ x) + g (φ x)) ∧
        (g 0 = 0 → φ 0 = 0) ∧
        ∀ ψ : E → E, Continuous ψ → (∃ C, ∀ x, ‖ψ x - x‖ ≤ C) →
          (∀ x, ψ (A x) = A (ψ x) + g (ψ x)) → ψ = φ := by
  sorry

/-- 2.2 The Hartman–Grobman theorem for maps (Teschl, Theorem 10.4): if `f 0 = 0` and `f` is
strictly differentiable at `0` with invertible derivative `A` hyperbolic as a map, there are
`r > 0` and a homeomorphism `φ = id + h`, `h` bounded, with `φ 0 = 0` and `φ (A x) = f (φ x)`
whenever `φ x` lies in the ball of radius `r` about `0`. -/
theorem hartman_grobman_map (f : E → E) (A : E ≃L[ℝ] E) (hf0 : f 0 = 0)
    (hf : HasStrictFDerivAt f (A : E →L[ℝ] E) 0) (hA : IsHyperbolicMap (A : E →L[ℝ] E)) :
    ∃ r > 0, ∃ φ : E ≃ₜ E, φ 0 = 0 ∧ (∃ C, ∀ x, ‖φ x - x‖ ≤ C) ∧
      ∀ x, φ x ∈ ball (0 : E) r → φ (A x) = f (φ x) := by
  sorry

end Maps

/-! ## Layer 3: the Hartman–Grobman theorem for flows -/

section Flows

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- 3.1 The global Hartman–Grobman theorem for flows: for a hyperbolic `A` there is `ε > 0` such
that for every bounded `ε`-Lipschitz `g` exactly one homeomorphism `φ` with `φ - id` bounded
conjugates the linear flow `exp (t A)` to the flow of `A + g`. -/
theorem existsUnique_isSemiconjugacy_flowOfLipschitz (A : E →L[ℝ] E) (hA : IsHyperbolic A) :
    ∃ ε : ℝ≥0, 0 < ε ∧ ∀ (g : E → E) (hg : LipschitzWith ε g), (∃ C, ∀ x, ‖g x‖ ≤ C) →
      ∃! φ : E ≃ₜ E, (∃ C, ∀ x, ‖φ x - x‖ ≤ C) ∧
        Flow.IsSemiconjugacy φ A.flow
          (TauCeti.flowOfLipschitz (fun x => A x + g x) (A.lipschitzWith.add hg)) := by
  sorry

/-- 3.2 The Hartman–Grobman theorem (Teschl, Theorem 9.9): if `f 0 = 0` and `f` is strictly
differentiable at `0` with hyperbolic derivative `A`, there are `r > 0` and a homeomorphism `φ`
with `φ 0 = 0` that carries the orbits of `exp (t A)` to solutions of `x' = f x` while they stay
in the ball of radius `r`, and every solution of `x' = f x` on `[0, T]` (or `[T, 0]`) staying in
that ball is the image under `φ` of an orbit of `exp (t A)`. -/
theorem hartman_grobman (f : E → E) (A : E →L[ℝ] E) (hf0 : f 0 = 0)
    (hf : HasStrictFDerivAt f A 0) (hA : IsHyperbolic A) :
    ∃ r > 0, ∃ φ : E ≃ₜ E, φ 0 = 0 ∧
      (∀ x t, φ (A.flow t x) ∈ ball (0 : E) r →
        HasDerivAt (fun s => φ (A.flow s x)) (f (φ (A.flow t x))) t) ∧
      ∀ (γ : ℝ → E) (T : ℝ), IsIntegralCurveOn γ (fun _ => f) (Set.uIcc 0 T) →
        (∀ t ∈ Set.uIcc 0 T, γ t ∈ ball (0 : E) r) →
        ∀ t ∈ Set.uIcc 0 T, γ t = φ (A.flow t (φ.symm (γ 0))) := by
  sorry

/-- 3.3 Local topological classification of hyperbolic equilibria: two vector fields with
hyperbolic equilibria at `0`, on spaces of the same dimension and with stable subspaces of the
same dimension, are locally topologically conjugate near `0`. -/
theorem exists_local_conjugacy {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] (f₁ : E → E) (f₂ : F → F)
    (A : E →L[ℝ] E) (B : F →L[ℝ] F) (hf₁0 : f₁ 0 = 0) (hf₂0 : f₂ 0 = 0)
    (hf₁ : HasStrictFDerivAt f₁ A 0) (hf₂ : HasStrictFDerivAt f₂ B 0)
    (hA : IsHyperbolic A) (hB : IsHyperbolic B)
    (hdim : Module.finrank ℝ E = Module.finrank ℝ F)
    (hs : Module.finrank ℝ (stableSubspace A) = Module.finrank ℝ (stableSubspace B)) :
    ∃ r > 0, ∃ ψ : E ≃ₜ F, ψ 0 = 0 ∧
      (∀ (γ : ℝ → E) (T : ℝ), IsIntegralCurveOn γ (fun _ => f₁) (Set.uIcc 0 T) →
        (∀ t ∈ Set.uIcc 0 T, γ t ∈ ball (0 : E) r ∧ ψ (γ t) ∈ ball (0 : F) r) →
        IsIntegralCurveOn (ψ ∘ γ) (fun _ => f₂) (Set.uIcc 0 T)) ∧
      ∀ (η : ℝ → F) (T : ℝ), IsIntegralCurveOn η (fun _ => f₂) (Set.uIcc 0 T) →
        (∀ t ∈ Set.uIcc 0 T, η t ∈ ball (0 : F) r ∧ ψ.symm (η t) ∈ ball (0 : E) r) →
        IsIntegralCurveOn (ψ.symm ∘ η) (fun _ => f₁) (Set.uIcc 0 T) := by
  sorry

end Flows

end TauCetiRoadmap.HartmanGrobmanTheorem

end
