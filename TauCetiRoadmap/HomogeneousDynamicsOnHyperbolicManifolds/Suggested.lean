import Mathlib
import TauCeti.RepresentationTheory.Continuous.Unitary.Basic
import TauCetiRoadmap.SpecialFunctionsRankOneSymmetricSpaces.Suggested

/-!
# Homogeneous dynamics on hyperbolic manifolds: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states some headlines of the README against the pinned Mathlib and Tau Ceti, each with
`sorry`, together with the definitions they need; every definition has a real body. Section
numbers in docstrings are those of the README. The representation-theoretic headlines (Layers 3
and 5) are stated in prose only: they need the Lie-group structure of `SO₀(n, 1)` (README §1.1)
and its derived representations, which the pins do not provide for this group.

Conventions (README, Conventions). `G = SO₀(n, 1)` is `lorentzGroup n`, `a_t` the boost in the
`(e₀, e₁)`-plane, `Γ\G` the quotient by the right-coset relation `QuotientGroup.rightRel Γ` with
the right action of `G`, and the frame flow is `x ↦ x a_t`.

The group and the hyperboloid are SpecialFunctionsRankOneSymmetricSpaces' `lorentzGroup`,
`hyperboloid`, `basePoint`, `hyperbolicDist`, `hyperbolicMeasure` and `sphereArea`, imported from
its `Suggested.lean`.
-/

noncomputable section

namespace TauCetiRoadmap.HomogeneousDynamicsOnHyperbolicManifolds

open Filter Topology Set MeasureTheory
open TauCetiRoadmap.SpecialFunctionsRankOneSymmetricSpaces
open scoped Real ComplexConjugate ENNReal Matrix

/-! ## Layer 1: the group, frames and lattice quotients -/

variable (n : ℕ)

/-- `SO₀(n, 1)` acts on `ℝ^{n+1}` by matrix multiplication; README Conventions. -/
instance : MulAction (lorentzGroup n) (Fin (n + 1) → ℝ) where
  smul g x := (g : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ x
  one_smul x := by
    change ((1 : lorentzGroup n) : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ x = x
    simp
  mul_smul g h x := by
    change ((g * h : lorentzGroup n) : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ x =
      (g : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ
        ((h : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ x)
    simp [Matrix.mulVec_mulVec]

/-- The matrix of the boost `a_t` in the `(e₀, e₁)`-plane; README Conventions. -/
def boostMatrix (t : ℝ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ := fun i j =>
  if (i.val = 0 ∧ j.val = 0) ∨ (i.val = 1 ∧ j.val = 1) then Real.cosh t
  else if (i.val = 0 ∧ j.val = 1) ∨ (i.val = 1 ∧ j.val = 0) then Real.sinh t
  else if i = j then 1 else 0

/-- README 1.2. For `n ≥ 1` the boost matrix lies in `SO₀(n, 1)`. -/
theorem exists_boost {n : ℕ} (hn : 1 ≤ n) (t : ℝ) :
    ∃ a : lorentzGroup n, (a : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 = boostMatrix n t :=
  sorry

/-- The boost `a_t ∈ SO₀(n, 1)`. -/
def boost {n : ℕ} (hn : 1 ≤ n) (t : ℝ) : lorentzGroup n := (exists_boost hn t).choose

/-- README 1.2. `t ↦ a_t` is a one-parameter subgroup and `d(o, a_t o) = |t|`. -/
theorem boost_add {n : ℕ} (hn : 1 ≤ n) (s t : ℝ) :
    boost hn (s + t) = boost hn s * boost hn t ∧
      hyperbolicDist (basePoint n) (boost hn t • basePoint n) = |t| :=
  sorry

/-- The local distance `δ(h) = Σ_{i,j} |(h − 1)_{ij}|` from the identity; README Conventions.
`δ(g⁻¹ g')` is a left-invariant local distance on `G`. -/
def relDist {n : ℕ} (h : lorentzGroup n) : ℝ :=
  ∑ i, ∑ j, |(h : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 i j -
    (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) i j|

variable {n} (Γ : Subgroup (lorentzGroup n))

/-- README Conventions and §1.5. `Γ` is a lattice: discrete, with a fundamental domain of finite
hyperbolic volume for its action on `ℍⁿ`. README §1.5 proves this equivalent to the existence of
an invariant probability on `G ⧸ Γ`, the convention of ProbabilisticAndMetricNumberTheory §4.9a. -/
def IsLattice : Prop :=
  DiscreteTopology Γ ∧ ∃ D : Set (Fin (n + 1) → ℝ),
    IsFundamentalDomain Γ D (hyperbolicMeasure n) ∧ hyperbolicMeasure n D < ∞

/-- The homogeneous space `Γ\G`, the oriented orthonormal frame bundle of `Γ\ℍⁿ` (README §1.5). -/
abbrev FrameSpace := Quotient (QuotientGroup.rightRel Γ)

instance : MeasurableSpace (FrameSpace Γ) := borel _

instance : BorelSpace (FrameSpace Γ) := ⟨rfl⟩

/-- The right action `Γx ↦ Γxh` of `G` on `Γ\G`. -/
def rightAct (h : lorentzGroup n) : FrameSpace Γ → FrameSpace Γ :=
  Quotient.map' (· * h) fun x y hxy => by
    rw [QuotientGroup.rightRel_apply] at hxy ⊢
    simpa [mul_assoc] using hxy

/-- The frame flow `g_t(x) = x a_t` (README Conventions and §1.3). -/
def frameFlow (hn : 1 ≤ n) (t : ℝ) : FrameSpace Γ → FrameSpace Γ :=
  rightAct Γ (boost hn t)

/-! ## Layer 2: qualitative dynamics -/

/-- README 2.1. For every lattice `Γ < SO₀(n, 1)`, `n ≥ 2`, the frame flow is mixing for the
right-invariant probability `μ` on `Γ\G`. -/
theorem frameFlow_mixing (hn : 2 ≤ n) (hΓ : IsLattice Γ) (μ : Measure (FrameSpace Γ))
    [IsProbabilityMeasure μ] (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ)
    {A B : Set (FrameSpace Γ)} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    Tendsto (fun t => μ.real (A ∩ frameFlow Γ (by omega) t ⁻¹' B)) atTop
      (𝓝 (μ.real A * μ.real B)) :=
  sorry

/-- The volume `ω_{n−1} ∫_0^R sinh^{n−1} s ds` of a hyperbolic ball of radius `R`. -/
def ballVolume (n : ℕ) (R : ℝ) : ℝ :=
  sphereArea n * ∫ s in (0 : ℝ)..R, Real.sinh s ^ (n - 1)

/-- README 2.7 (Eskin–McMullen counting). For every lattice `Γ < SO₀(n, 1)`, `n ≥ 2`, with a
fundamental domain `D` of finite volume, and `x, y ∈ ℍⁿ`, the number of `γ ∈ Γ` with
`d(x, γ y) ≤ R` is asymptotic to `vol(B_R)/vol(D)`. -/
theorem card_dist_le_div_ballVolume_tendsto (hn : 2 ≤ n) [DiscreteTopology Γ]
    {D : Set (Fin (n + 1) → ℝ)} (hD : IsFundamentalDomain Γ D (hyperbolicMeasure n))
    (hDfin : hyperbolicMeasure n D < ∞) {x y : Fin (n + 1) → ℝ} (hx : x ∈ hyperboloid n)
    (hy : y ∈ hyperboloid n) :
    Tendsto (fun R => ({γ : Γ | hyperbolicDist x (γ • y) ≤ R}.ncard : ℝ) /
      (ballVolume n R / (hyperbolicMeasure n D).toReal)) atTop (𝓝 1) :=
  sorry

/-! ## Layer 4: the spectral gap -/

/-- README 4.3 (i), the one-dimensional Hardy inequality on a cusp: for `u` of class `C¹` with
compact support and `u 0 = 0`, `ρ² ∫_0^∞ u² e^{−2ρr} dr ≤ ∫_0^∞ u'² e^{−2ρr} dr`. -/
theorem hardy_cusp {ρ : ℝ} (hρ : 0 ≤ ρ) {u : ℝ → ℝ} (hu : ContDiff ℝ 1 u) (hu0 : u 0 = 0)
    (hsupp : HasCompactSupport u) :
    ρ ^ 2 * ∫ r in Ioi (0 : ℝ), u r ^ 2 * Real.exp (-2 * ρ * r) ≤
      ∫ r in Ioi (0 : ℝ), deriv u r ^ 2 * Real.exp (-2 * ρ * r) :=
  sorry

/-! ## Layer 6: exponential mixing -/

/-- README 6.2 (Moore; Kahn–Markovic, Theorem 4.2 and the Remark after it; the cusped form used by
Kahn–Wright). For `n = 2, 3`, every lattice `Γ < SO₀(n, 1)` (compact quotient or not; virtually
torsion free by README §4.5) and every Hölder exponent `θ ∈ (0, 1]`, there are `C, q > 0` such
that for all continuous `f, g` on `Γ\G` with `|f| ≤ B_f`, `|f(xh) − f(x)| ≤ L_f δ(h)^θ` for
`δ(h) ≤ 1` (and likewise for `g`), and every `t ∈ ℝ`, the correlation of `f ∘ g_t` and `g` is at most
`C e^{−q|t|} (B_f + L_f)(B_g + L_g)`. -/
theorem exponential_mixing_holder (hn : n = 2 ∨ n = 3) (hΓ : IsLattice Γ)
    (μ : Measure (FrameSpace Γ)) [IsProbabilityMeasure μ]
    (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ) {θ : ℝ} (hθ : 0 < θ) (hθ1 : θ ≤ 1) :
    ∃ C q : ℝ, 0 < C ∧ 0 < q ∧
      ∀ (f g : FrameSpace Γ → ℂ) (Bf Lf Bg Lg : ℝ), Continuous f → Continuous g →
        (∀ x, ‖f x‖ ≤ Bf) → (∀ x h, relDist h ≤ 1 →
          ‖f (rightAct Γ h x) - f x‖ ≤ Lf * relDist h ^ θ) →
        (∀ x, ‖g x‖ ≤ Bg) → (∀ x h, relDist h ≤ 1 →
          ‖g (rightAct Γ h x) - g x‖ ≤ Lg * relDist h ^ θ) →
        ∀ t : ℝ, ‖∫ x, f (frameFlow Γ (by omega) t x) * conj (g x) ∂μ -
            (∫ x, f x ∂μ) * conj (∫ x, g x ∂μ)‖ ≤
          C * Real.exp (-q * |t|) * (Bf + Lf) * (Bg + Lg) :=
  sorry

/-- README 6.4. Effective counting: for `Γ` cocompact (any `n ≥ 2`; virtually torsion free by
Selberg's lemma, README §4.5), there is `δ > 0` with
`#{γ : d(x, γy) ≤ R} = vol(B_R)/vol(D) + O(e^{(n−1)(1−δ)R})`. -/
theorem card_dist_le_sub_ballVolume_isBigO (hn : 2 ≤ n) [DiscreteTopology Γ]
    {D : Set (Fin (n + 1) → ℝ)} (hD : IsFundamentalDomain Γ D (hyperbolicMeasure n))
    (hDc : IsCompact (closure D ∩ hyperboloid n)) {x y : Fin (n + 1) → ℝ}
    (hx : x ∈ hyperboloid n) (hy : y ∈ hyperboloid n) :
    ∃ δ : ℝ, 0 < δ ∧
      (fun R => ({γ : Γ | hyperbolicDist x (γ • y) ≤ R}.ncard : ℝ) -
          ballVolume n R / (hyperbolicMeasure n D).toReal) =O[atTop]
        fun R => Real.exp ((n - 1 : ℝ) * (1 - δ) * R) :=
  sorry

end TauCetiRoadmap.HomogeneousDynamicsOnHyperbolicManifolds
