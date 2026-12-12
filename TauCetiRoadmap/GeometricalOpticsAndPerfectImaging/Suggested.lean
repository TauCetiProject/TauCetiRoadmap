import Mathlib

/-!
# Geometrical optics and perfect imaging: target signatures

The roadmap is `README.md`; this file is not the roadmap. It gives the definitions and the
target statements of the README against the pinned Mathlib, each theorem admitted with `sorry`.

The headlines are Fermat's principle in Euler–Lagrange form (`isRayOn_of_isWeakLocalMin`), the
criterion for a congruence of lines to be normal (`isNormalCongruence_iff`), the theorem of Malus
and Dupin (`exists_wavefront_of_refraction`), the characterization of stigmatic interfaces by
Cartesian ovals (`exists_const_iff_stigmatic`), the aplanatic points of a sphere
(`aplanatic_points`), the focusing of the Luneburg lens (`luneburg_focus`) and the perfect imaging
of Maxwell's fish-eye (`fishEye_isRayOn`, `fishEye_perfect_imaging`).

Space is a real Hilbert space `E`; an index of refraction is a function `n : E → ℝ`; a curve is a
function `ℝ → E`. Rays are defined by the Euler–Lagrange equation of the optical length, which
does not depend on the parametrization.
-/

open Set Filter Topology intervalIntegral Real
open scoped RealInnerProductSpace

namespace TauCetiRoadmap.GeometricalOpticsAndPerfectImaging

section CopiedFromClassicalCalculusOfVariations

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- (README Conventions; copied verbatim from ClassicalCalculusOfVariations, Conventions) The
action `J(y) = ∫_a^b L(x, y(x), y'(x)) dx`. -/
noncomputable def actionIntegral (L : ℝ → E → E → ℝ) (a b : ℝ) (y : ℝ → E) : ℝ :=
  ∫ x in a..b, L x (y x) (deriv y x)

/-- (README Conventions; copied verbatim from ClassicalCalculusOfVariations, Conventions) `y` is
a weak local minimum of the action with fixed endpoints: no `C¹` curve with the same endpoints
whose values and slopes are uniformly close to those of `y` on `[a, b]` has a smaller action. -/
def IsWeakLocalMin (L : ℝ → E → E → ℝ) (a b : ℝ) (y : ℝ → E) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → E, ContDiff ℝ 1 z → z a = y a → z b = y b →
    (∀ x ∈ Icc a b, ‖z x - y x‖ < ε ∧ ‖deriv z x - deriv y x‖ < ε) →
      actionIntegral L a b y ≤ actionIntegral L a b z

end CopiedFromClassicalCalculusOfVariations

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-! ## Conventions -/

/-- (README Conventions) The optical Lagrangian `L(t, y, z) = n(y) ‖z‖` of an index `n`. -/
noncomputable def opticalLagrangian (n : E → ℝ) : ℝ → E → E → ℝ := fun _ y z => n y * ‖z‖

/-- (README Conventions) The optical length `∫_a^b n(x(t)) ‖x'(t)‖ dt` of a curve `x`. -/
noncomputable def opticalLength (n : E → ℝ) (a b : ℝ) (x : ℝ → E) : ℝ :=
  ∫ t in a..b, n (x t) * ‖deriv x t‖

/-- (README Conventions) The congruence of lines `s ↦ P u + s • T u`, `u ∈ U`, is normal: for
some differentiable `σ`, the surface `u ↦ P u + σ u • T u` (a wavefront) is orthogonal to the line
of parameter `u` at its point, for every `u ∈ U`. -/
def IsNormalCongruence (U : Set F) (P T : F → E) : Prop :=
  ∃ σ : F → ℝ, DifferentiableOn ℝ σ U ∧
    ∀ u ∈ U, ∀ v : F, ⟪T u, fderiv ℝ (fun w => P w + σ w • T w) u v⟫ = 0

/-- (README Conventions) The index of the Luneburg lens of radius `R`: `√(2 - ‖y‖² / R²)` in the
closed ball of radius `R`, and `1` outside. -/
noncomputable def luneburgIndex (R : ℝ) (y : E) : ℝ :=
  if ‖y‖ ≤ R then Real.sqrt (2 - ‖y‖ ^ 2 / R ^ 2) else 1

/-- (README Conventions) The index of Maxwell's fish-eye, `n₀ / (1 + ‖y‖² / a²)`. -/
noncomputable def fishEyeIndex (n₀ a : ℝ) (y : E) : ℝ := n₀ / (1 + ‖y‖ ^ 2 / a ^ 2)

variable [CompleteSpace E]

/-- (README Conventions) `x` is a ray of the index `n` on the set `I` of parameters: at every
`t ∈ I` it is differentiable with nonzero velocity, and the optical direction vector
`p = (n(x) / ‖x'‖) x'` has derivative `‖x'‖ ∇n(x)` within `I` (the Euler–Lagrange equation of
the optical length). -/
def IsRayOn (n : E → ℝ) (I : Set ℝ) (x : ℝ → E) : Prop :=
  ∀ t ∈ I, HasDerivAt x (deriv x t) t ∧ deriv x t ≠ 0 ∧
    HasDerivWithinAt (fun s => (n (x s) / ‖deriv x s‖) • deriv x s)
      (‖deriv x t‖ • gradient n (x t)) I t

/-! ## Layer 1: Fermat's principle and the eikonal -/

/-- (README §1.1) **Fermat's principle.** A `C¹` curve with nowhere vanishing velocity on
`[a, b]`, lying in an open set where the index is `C¹`, that is a weak local minimum of the optical
length with fixed endpoints is a ray on `(a, b)`. -/
theorem isRayOn_of_isWeakLocalMin {n : E → ℝ} {Ω : Set E} {a b : ℝ} {x : ℝ → E}
    (hΩ : IsOpen Ω) (hn : ContDiffOn ℝ 1 n Ω) (hx : ContDiff ℝ 1 x)
    (hxΩ : ∀ t ∈ Icc a b, x t ∈ Ω) (hx' : ∀ t ∈ Icc a b, deriv x t ≠ 0)
    (hmin : IsWeakLocalMin (opticalLagrangian n) a b x) :
    IsRayOn n (Ioo a b) x := by
  sorry

/-- (README §1.2) **Rays of an eikonal.** If `S` is `C²` on an open set `Ω` with nowhere vanishing
gradient and `n = ‖∇S‖` on `Ω`, every curve in `Ω` with `x' = ∇S(x)` on `[a, b]` is a ray there,
and its optical length is `S(x(b)) - S(x(a))`. -/
theorem isRayOn_and_opticalLength_eq_of_hasDerivAt_gradient {n S : E → ℝ} {Ω : Set E}
    {a b : ℝ} {x : ℝ → E} (hab : a ≤ b) (hΩ : IsOpen Ω) (hS : ContDiffOn ℝ 2 S Ω)
    (hn : ∀ y ∈ Ω, n y = ‖gradient S y‖) (hS0 : ∀ y ∈ Ω, gradient S y ≠ 0)
    (hxΩ : ∀ t ∈ Icc a b, x t ∈ Ω)
    (hx : ∀ t ∈ Icc a b, HasDerivAt x (gradient S (x t)) t) :
    IsRayOn n (Icc a b) x ∧ opticalLength n a b x = S (x b) - S (x a) := by
  sorry

/-! ## Layer 2: normal congruences and the theorem of Malus and Dupin -/

omit [CompleteSpace E] in
/-- (README §2.1) **Normal congruences.** On an open convex set of parameters, a congruence with
`P` of class `C²` and unit directions `T` of class `C¹` is normal if and only if its Lagrange
brackets vanish: `⟪DT(u) v, DP(u) w⟫ = ⟪DT(u) w, DP(u) v⟫` for all `u`, `v`, `w`. -/
theorem isNormalCongruence_iff {U : Set F} {P T : F → E} (hU : IsOpen U) (hUc : Convex ℝ U)
    (hP : ContDiffOn ℝ 2 P U) (hT : ContDiffOn ℝ 1 T U) (hT1 : ∀ u ∈ U, ‖T u‖ = 1) :
    IsNormalCongruence U P T ↔
      ∀ u ∈ U, ∀ v w : F, ⟪fderiv ℝ T u v, fderiv ℝ P u w⟫ = ⟪fderiv ℝ T u w, fderiv ℝ P u v⟫ := by
  sorry

/-- (README §2.2) **The theorem of Malus and Dupin.** Let the lines `P u + s • T u` (index `n₁`)
have the wavefront `P + σ • T`, meet the level set `G = 0` at `X u = P u + s₀ u • T u`, and
continue along unit directions `T' u` with `n₂ • T' u - n₁ • T u` parallel to `∇G(X u)`, where
`n₂ ≠ 0`. Then the refracted lines `X u + s • T' u` have a wavefront `X + σ' • T'` at constant
optical distance `n₁ (s₀ - σ) + n₂ σ'` from the incident one. -/
theorem exists_wavefront_of_refraction {U : Set F} {P T T' : F → E} {σ s₀ : F → ℝ}
    {G : E → ℝ} {n₁ n₂ : ℝ} (hU : IsOpen U) (hP : DifferentiableOn ℝ P U)
    (hT : DifferentiableOn ℝ T U) (hT1 : ∀ u ∈ U, ‖T u‖ = 1) (hσ : DifferentiableOn ℝ σ U)
    (hwave : ∀ u ∈ U, ∀ v : F, ⟪T u, fderiv ℝ (fun w => P w + σ w • T w) u v⟫ = 0)
    (hs₀ : DifferentiableOn ℝ s₀ U) (hG : ∀ u ∈ U, DifferentiableAt ℝ G (P u + s₀ u • T u))
    (hhit : ∀ u ∈ U, G (P u + s₀ u • T u) = 0) (hT' : DifferentiableOn ℝ T' U)
    (hT'1 : ∀ u ∈ U, ‖T' u‖ = 1) (hn₂ : n₂ ≠ 0)
    (hsnell : ∀ u ∈ U, ∃ μ : ℝ, n₂ • T' u - n₁ • T u = μ • gradient G (P u + s₀ u • T u)) :
    ∃ σ' : F → ℝ, DifferentiableOn ℝ σ' U ∧
      (∀ u ∈ U, ∀ v : F,
        ⟪T' u, fderiv ℝ (fun w => (P w + s₀ w • T w) + σ' w • T' w) u v⟫ = 0) ∧
      ∃ c : ℝ, ∀ u ∈ U, n₁ * (s₀ u - σ u) + n₂ * σ' u = c := by
  sorry

/-! ## Layer 3: stigmatic interfaces -/

/-- (README §3.1) **Cartesian ovals.** Let `X` parametrize an interface over a connected open
set `U`, let the incident rays at `X u` have direction `∇ψ(X u)` (index `n₁`), and let
`T' u = ε • (B - X u) / ‖B - X u‖`. Then `n₂ • T' - n₁ • ∇ψ` is orthogonal to the interface at
every point if and only if `n₁ ψ + ε n₂ ‖· - B‖` is constant on the interface. -/
theorem exists_const_iff_stigmatic {U : Set F} {X : F → E} {ψ : E → ℝ} {B : E}
    {n₁ n₂ ε : ℝ} (hU : IsOpen U) (hUc : IsPreconnected U) (hX : DifferentiableOn ℝ X U)
    (hψ : ∀ u ∈ U, DifferentiableAt ℝ ψ (X u)) (hB : ∀ u ∈ U, X u ≠ B) :
    (∃ c : ℝ, ∀ u ∈ U, n₁ * ψ (X u) + ε * n₂ * ‖X u - B‖ = c) ↔
      ∀ u ∈ U, ∀ v : F,
        ⟪n₂ • (ε • (‖B - X u‖⁻¹ • (B - X u))) - n₁ • gradient ψ (X u), fderiv ℝ X u v⟫ = 0 := by
  sorry

omit [CompleteSpace E] in
/-- (README §3.2) **The aplanatic points of a sphere.** For the sphere `‖x‖ = R`, indices
`n` (incident side) and `n'`, a unit vector `e`, and the points `Z = (n'/n) R e`,
`Z' = (n/n') R e`: at every point of the sphere the lines through `Z` and `Z'` satisfy the vector
law of refraction with an explicit multiplier, the optical distances agree, both cross the sphere
outward exactly on the zone `⟪x, e⟫ < R min(n/n', n'/n)`, and the inclinations to the axis obey
`n sin u' = n' sin u`. -/
theorem aplanatic_points {R n n' : ℝ} {e x : E} (hR : 0 < R) (hn : 0 < n) (hn' : 0 < n')
    (he : ‖e‖ = 1) (hx : ‖x‖ = R) :
    let Z : E := (n' / n * R) • e
    let Z' : E := (n / n' * R) • e
    let T : E := ‖x - Z‖⁻¹ • (x - Z)
    let T' : E := ‖x - Z'‖⁻¹ • (x - Z')
    n * ‖x - Z‖ = n' * ‖x - Z'‖ ∧
    n' • T' - n • T = ((n' ^ 2 - n ^ 2) / (n * ‖x - Z‖)) • x ∧
    ((0 < ⟪x - Z, x⟫ ∧ 0 < ⟪x - Z', x⟫) ↔ ⟪x, e⟫ < R * min (n / n') (n' / n)) ∧
    n * ‖T' - ⟪T', e⟫ • e‖ = n' * ‖T - ⟪T, e⟫ • e‖ := by
  sorry

/-! ## Layer 4: gradient-index instruments -/

/-- (README §4.1) **Spherically symmetric media.** If `n(y) = N(‖y‖²)` with `N` of class `C¹` on
an open set `V` containing the values `‖x t‖²`, then along a `C¹` ray on `[a, b]` with positive
index, `‖x‖² ‖p‖² - ⟪x, p⟫²` is constant (Bouguer's invariant, `(r n sin α)²`), where
`p = (n(x) / ‖x'‖) x'`, and the ray stays in the span of `x a` and `x' a`. -/
theorem radial_bouguer_and_planar {N : ℝ → ℝ} {V : Set ℝ} {n : E → ℝ} {a b : ℝ} {x : ℝ → E}
    (hV : IsOpen V) (hN : ContDiffOn ℝ 1 N V) (hnN : ∀ y, n y = N (‖y‖ ^ 2))
    (hxV : ∀ t ∈ Icc a b, ‖x t‖ ^ 2 ∈ V) (hx : ContDiff ℝ 1 x)
    (hray : IsRayOn n (Icc a b) x) (hpos : ∀ t ∈ Icc a b, 0 < n (x t)) :
    let p : ℝ → E := fun t => (n (x t) / ‖deriv x t‖) • deriv x t
    (∀ t ∈ Icc a b, ‖x t‖ ^ 2 * ‖p t‖ ^ 2 - ⟪x t, p t⟫ ^ 2 =
      ‖x a‖ ^ 2 * ‖p a‖ ^ 2 - ⟪x a, p a⟫ ^ 2) ∧
    ∀ t ∈ Icc a b, x t ∈ Submodule.span ℝ {x a, deriv x a} := by
  sorry

/-- (README §4.2) **The Luneburg lens.** Light entering the lens of radius `R` at `p` with unit
direction `d`, `⟪p, d⟫ < 0`, follows the ellipse arc `cos(τ/R) p + R sin(τ/R) d` inside the lens
and reaches the boundary at `R d` for `τ = π R / 2`; every ray with the same initial data,
parametrized by `‖y'‖ = n(y)` inside the lens, is this arc. -/
theorem luneburg_focus {R : ℝ} {p d : E} (hR : 0 < R) (hp : ‖p‖ = R) (hd : ‖d‖ = 1)
    (hpd : ⟪p, d⟫ < 0) :
    let x : ℝ → E := fun τ => Real.cos (τ / R) • p + (R * Real.sin (τ / R)) • d
    (∀ τ ∈ Ioo 0 (π * R / 2), ‖x τ‖ < R) ∧ x (π * R / 2) = R • d ∧
    IsRayOn (luneburgIndex R) (Ioo 0 (π * R / 2)) x ∧
    ∀ (T : ℝ) (y : ℝ → E), ContDiff ℝ 1 y → y 0 = p → deriv y 0 = d →
      (∀ τ ∈ Ioo 0 T, ‖y τ‖ < R ∧ ‖deriv y τ‖ = luneburgIndex R (y τ)) →
      IsRayOn (luneburgIndex R) (Ioo 0 T) y →
      T ≤ π * R / 2 ∧ ∀ τ ∈ Icc 0 T, y τ = x τ := by
  sorry

/-- (README §4.3) **The rays of Maxwell's fish-eye.** For orthonormal `(p, p₀)` and `(v, v₀)` in
`E × ℝ`, with `h(s) = cos s p₀ + sin s v₀`, the curve
`γ(s) = (a / (1 - h s)) • (cos s • p + sin s • v)` is a ray wherever `h s < 1`, with constant
optical speed `n₀ a / 2`; `γ π = -(a² / ‖γ 0‖²) • γ 0`; and if `h < 1` on `[0, π]` the optical
length from `0` to `π` is `π n₀ a / 2`. -/
theorem fishEye_isRayOn {n₀ a : ℝ} (ha : 0 < a) {p v : E} {p₀ v₀ : ℝ}
    (hp : ‖p‖ ^ 2 + p₀ ^ 2 = 1) (hv : ‖v‖ ^ 2 + v₀ ^ 2 = 1) (hpv : ⟪p, v⟫ + p₀ * v₀ = 0) :
    let h : ℝ → ℝ := fun s => Real.cos s * p₀ + Real.sin s * v₀
    let γ : ℝ → E := fun s => (a / (1 - h s)) • (Real.cos s • p + Real.sin s • v)
    IsRayOn (fishEyeIndex n₀ a) {s | h s < 1} γ ∧
    (∀ s, h s < 1 → fishEyeIndex n₀ a (γ s) * ‖deriv γ s‖ = n₀ * a / 2) ∧
    γ π = -(a ^ 2 / ‖γ 0‖ ^ 2) • γ 0 ∧
    ((∀ s ∈ Icc 0 π, h s < 1) →
      opticalLength (fishEyeIndex n₀ a) 0 π γ = π * n₀ * a / 2) := by
  sorry

/-- (README §4.4) **Maxwell's fish-eye images perfectly.** Every ray of the fish-eye parametrized
by optical length (`n(y) ‖y'‖ = 1`) and defined on `[0, π n₀ a / 2]` ends at the conjugate point
`-(a² / ‖y 0‖²) • y 0` of its starting point. -/
theorem fishEye_perfect_imaging {n₀ a : ℝ} (hn₀ : 0 < n₀) (ha : 0 < a) {y : ℝ → E}
    (hray : IsRayOn (fishEyeIndex n₀ a) (Icc 0 (π * n₀ * a / 2)) y)
    (hspeed : ∀ σ ∈ Icc 0 (π * n₀ * a / 2), fishEyeIndex n₀ a (y σ) * ‖deriv y σ‖ = 1) :
    y (π * n₀ * a / 2) = -(a ^ 2 / ‖y 0‖ ^ 2) • y 0 := by
  sorry

omit [CompleteSpace E] in
/-- (README §4.5) **Maxwell's theorem for the fish-eye.** The conjugation
`y ↦ -(a² / ‖y‖²) • y` preserves the optical length of every curve that is differentiable and
avoids the centre on `[t₀, t₁]`. -/
theorem opticalLength_fishEye_comp_conj {n₀ a t₀ t₁ : ℝ} (ha : a ≠ 0) {x : ℝ → E}
    (hx : ∀ t ∈ uIcc t₀ t₁, DifferentiableAt ℝ x t) (hx0 : ∀ t ∈ uIcc t₀ t₁, x t ≠ 0) :
    opticalLength (fishEyeIndex n₀ a) t₀ t₁ (fun t => -(a ^ 2 / ‖x t‖ ^ 2) • x t) =
      opticalLength (fishEyeIndex n₀ a) t₀ t₁ x := by
  sorry

end TauCetiRoadmap.GeometricalOpticsAndPerfectImaging
