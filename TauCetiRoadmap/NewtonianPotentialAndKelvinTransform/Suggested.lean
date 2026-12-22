import Mathlib
import TauCeti.Analysis.PDE.FundamentalSolution.Euclidean.Basic

/-!
# The Newtonian potential and the Kelvin transform: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib and Tau Ceti, every theorem with `sorry` and every definition with a
real body.

The space is `EuclideanSpace ℝ (Fin n)`. The Newtonian kernel is Tau Ceti's
`TauCeti.newtonianKernel n x = (n (n − 2) ωₙ)⁻¹ ‖x‖^(2 − n)`, `ωₙ` the volume of the unit ball;
the inversion in the unit sphere is Mathlib's `EuclideanGeometry.inversion 0 1`; the surface
measure on the unit sphere is Mathlib's `volume.toSphere`, of total mass `n ωₙ`; harmonicity is
Mathlib's `InnerProductSpace.HarmonicAt` and `InnerProductSpace.HarmonicOnNhd`.
-/

open MeasureTheory Metric Filter Topology Set InnerProductSpace EuclideanGeometry Laplacian
open scoped Convolution

noncomputable section

namespace TauCetiRoadmap.NewtonianPotentialAndKelvinTransform

/-! ## Layer 1: the Kelvin transform -/

/-- 1.1 The Kelvin transform `K[u](x) = ‖x‖^(2 − n) u(x*)`, with `x* = x/‖x‖²` the inversion
of `x` in the unit sphere. At `x = 0` the value is junk that no theorem uses. -/
def kelvinTransform (n : ℕ) (u : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    ℝ :=
  ‖x‖ ^ (2 - (n : ℝ)) * u (inversion 0 1 x)

/-- 1.1 The Kelvin transform almost commutes with the Laplacian:
`Δ(K[u])(x) = K[‖·‖⁴ Δu](x)` at every `x ≠ 0` at whose inverse point `u` is `C²`. -/
theorem laplacian_kelvinTransform {n : ℕ} {u : EuclideanSpace ℝ (Fin n) → ℝ}
    {x : EuclideanSpace ℝ (Fin n)} (hx : x ≠ 0) (hu : ContDiffAt ℝ 2 u (inversion 0 1 x)) :
    Δ (kelvinTransform n u) x = kelvinTransform n (fun y ↦ ‖y‖ ^ 4 * Δ u y) x := sorry

/-- 1.2 The Kelvin transform preserves harmonicity: for `x ≠ 0`, `K[u]` is harmonic at `x`
exactly when `u` is harmonic at `x*`. -/
theorem harmonicAt_kelvinTransform_iff {n : ℕ} {u : EuclideanSpace ℝ (Fin n) → ℝ}
    {x : EuclideanSpace ℝ (Fin n)} (hx : x ≠ 0) :
    HarmonicAt (kelvinTransform n u) x ↔ HarmonicAt u (inversion 0 1 x) := sorry

/-! ## Layer 2: isolated singularities -/

/-- 2.1 Removable singularities: for `n ≥ 3`, a function harmonic on a punctured neighbourhood
of `a` with `‖x − a‖^(n − 2) u(x) → 0` as `x → a` extends harmonically across `a`. -/
theorem exists_harmonicOnNhd_eqOn_of_tendsto {n : ℕ} (hn : 3 ≤ n)
    {Ω : Set (EuclideanSpace ℝ (Fin n))} {a : EuclideanSpace ℝ (Fin n)} (hΩ : Ω ∈ 𝓝 a)
    {u : EuclideanSpace ℝ (Fin n) → ℝ} (hu : HarmonicOnNhd u (Ω \ {a}))
    (hlim : Tendsto (fun x ↦ ‖x - a‖ ^ ((n : ℝ) - 2) * u x) (𝓝[≠] a) (𝓝 0)) :
    ∃ v : EuclideanSpace ℝ (Fin n) → ℝ, HarmonicOnNhd v Ω ∧ EqOn u v (Ω \ {a}) := sorry

/-- 2.2 Bôcher's theorem: for `n ≥ 3`, a function harmonic on a punctured neighbourhood of `a`
and positive near `a` is `v + b ‖x − a‖^(2 − n)` with `v` harmonic across `a` and `b ≥ 0`. -/
theorem bocher {n : ℕ} (hn : 3 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    {a : EuclideanSpace ℝ (Fin n)} (hΩ : Ω ∈ 𝓝 a) {u : EuclideanSpace ℝ (Fin n) → ℝ}
    (hu : HarmonicOnNhd u (Ω \ {a})) (hpos : ∀ᶠ x in 𝓝[≠] a, 0 < u x) :
    ∃ (v : EuclideanSpace ℝ (Fin n) → ℝ) (b : ℝ), HarmonicOnNhd v Ω ∧ 0 ≤ b ∧
      ∀ x ∈ Ω \ {a}, u x = v x + b * ‖x - a‖ ^ (2 - (n : ℝ)) := sorry

/-- 2.3 For `n ≥ 3`, a positive harmonic function on `ℝⁿ ∖ {0}` is `a + b ‖x‖^(2 − n)` with
`a, b ≥ 0`. -/
theorem eq_add_mul_norm_rpow_of_harmonicOnNhd_compl_zero {n : ℕ} (hn : 3 ≤ n)
    {u : EuclideanSpace ℝ (Fin n) → ℝ} (hu : HarmonicOnNhd u {0}ᶜ)
    (hpos : ∀ x, x ≠ 0 → 0 < u x) :
    ∃ a b : ℝ, 0 ≤ a ∧ 0 ≤ b ∧ ∀ x, x ≠ 0 → u x = a + b * ‖x‖ ^ (2 - (n : ℝ)) := sorry

/-! ## Layer 3: harmonic functions near infinity -/

/-- 3.1 For `n ≥ 3`, a function harmonic outside a ball and bounded below or above there has a
finite limit `c` at infinity, and `u − c = O(‖x‖^(2 − n))`. -/
theorem exists_tendsto_cocompact_of_bddBelow_or_bddAbove {n : ℕ} (hn : 3 ≤ n) {R : ℝ}
    {u : EuclideanSpace ℝ (Fin n) → ℝ} (hu : HarmonicOnNhd u {x | R < ‖x‖})
    (hbd : (∃ m, ∀ x, R < ‖x‖ → m ≤ u x) ∨ (∃ M, ∀ x, R < ‖x‖ → u x ≤ M)) :
    ∃ c : ℝ, Tendsto u (cocompact _) (𝓝 c) ∧
      ∃ C : ℝ, ∀ᶠ x in cocompact _, |u x - c| ≤ C * ‖x‖ ^ (2 - (n : ℝ)) := sorry

/-- 3.2 A solution of the exterior Dirichlet problem for the unit sphere with data `f`:
harmonic outside the closed unit ball, continuous where `‖x‖ ≥ 1`, equal to `f` on the sphere,
and tending to `0` at infinity. -/
def IsExteriorDirichletSolution (n : ℕ) (f u : EuclideanSpace ℝ (Fin n) → ℝ) : Prop :=
  HarmonicOnNhd u {x | 1 < ‖x‖} ∧ ContinuousOn u {x | 1 ≤ ‖x‖} ∧ EqOn u f (sphere 0 1) ∧
    Tendsto u (cocompact _) (𝓝 0)

/-- 3.2 The exterior Dirichlet problem: for `n ≥ 3` and `f` continuous on the unit sphere, a
solution exists, and two solutions agree where `‖x‖ ≥ 1`. -/
theorem exteriorDirichlet {n : ℕ} (hn : 3 ≤ n) {f : EuclideanSpace ℝ (Fin n) → ℝ}
    (hf : ContinuousOn f (sphere 0 1)) :
    (∃ u, IsExteriorDirichletSolution n f u) ∧
      ∀ u v, IsExteriorDirichletSolution n f u → IsExteriorDirichletSolution n f v →
        EqOn u v {x | 1 ≤ ‖x‖} := sorry

/-! ## Layer 4: Newton's theorems and Gauss's law -/

/-- 4.1 Newton's shell theorem: for `n ≥ 3` and `R ≥ 0`, the integral of `Gₙ(x − Rθ)` over the
unit sphere with its surface measure is `max(‖x‖, R)^(2 − n)/(n − 2)`. -/
theorem integral_newtonianKernel_sub_smul_sphere {n : ℕ} (hn : 3 ≤ n)
    (x : EuclideanSpace ℝ (Fin n)) {R : ℝ} (hR : 0 ≤ R) :
    ∫ θ : sphere (0 : EuclideanSpace ℝ (Fin n)) 1,
        TauCeti.newtonianKernel n (x - R • (θ : EuclideanSpace ℝ (Fin n))) ∂volume.toSphere =
      max ‖x‖ R ^ (2 - (n : ℝ)) / ((n : ℝ) - 2) := sorry

/-- 4.2 Newton's theorem for radial densities: for `n ≥ 3` and `y ↦ g ‖y‖` integrable, the
potential at `x` is the integral of `(n (n − 2) ωₙ)⁻¹ max(‖x‖, ‖y‖)^(2 − n) g ‖y‖`. -/
theorem integral_newtonianKernel_mul_radial {n : ℕ} (hn : 3 ≤ n) {g : ℝ → ℝ}
    (hg : Integrable fun y : EuclideanSpace ℝ (Fin n) ↦ g ‖y‖) (x : EuclideanSpace ℝ (Fin n)) :
    ∫ y, TauCeti.newtonianKernel n (x - y) * g ‖y‖ =
      ∫ y : EuclideanSpace ℝ (Fin n),
        ((n : ℝ) * ((n : ℝ) - 2) * volume.real (ball (0 : EuclideanSpace ℝ (Fin n)) 1))⁻¹ *
          max ‖x‖ ‖y‖ ^ (2 - (n : ℝ)) * g ‖y‖ := sorry

/-- 4.3 Gauss's law on spheres: for `n ≥ 3` and a `C¹` density `ρ` with compact support, the
outward flux of `∇(Gₙ ⋆ ρ)` through `sphere c R`, `R > 0`, is `−∫_{B(c, R)} ρ`. -/
theorem flux_newtonianKernel_convolution_sphere {n : ℕ} (hn : 3 ≤ n)
    {ρ : EuclideanSpace ℝ (Fin n) → ℝ} (hρ : ContDiff ℝ 1 ρ) (hc : HasCompactSupport ρ)
    (c : EuclideanSpace ℝ (Fin n)) {R : ℝ} (hR : 0 < R) :
    R ^ ((n : ℝ) - 1) * ∫ θ : sphere (0 : EuclideanSpace ℝ (Fin n)) 1,
        fderiv ℝ (TauCeti.newtonianKernel n ⋆ ρ) (c + R • (θ : EuclideanSpace ℝ (Fin n)))
          (θ : EuclideanSpace ℝ (Fin n)) ∂volume.toSphere =
      -∫ y in ball c R, ρ y := sorry

/-! ## Layer 5: the multipole expansion in `ℝ³` -/

/-- 5.1 The exterior multipole expansion: for `ρ` integrable on `ℝ³` and vanishing where
`‖y‖ > a`, at every `x` with `‖x‖ > a` the potential `∫ ρ(y)/(4π‖x − y‖) dy` is the sum over
`l` of `(4π)⁻¹ ‖x‖^(−(l + 1)) ∫ ρ(y) ‖y‖ˡ Pₗ(⟪x, y⟫/(‖x‖ ‖y‖)) dy`, with `Pₗ` the Legendre
polynomial (Mathlib's `shiftedLegendre l` at `(1 − t)/2`). -/
theorem hasSum_multipole {ρ : EuclideanSpace ℝ (Fin 3) → ℝ} (hρ : Integrable ρ) {a : ℝ}
    (hsupp : ∀ y, a < ‖y‖ → ρ y = 0) {x : EuclideanSpace ℝ (Fin 3)} (hx : a < ‖x‖) :
    HasSum (fun l : ℕ ↦ (4 * Real.pi)⁻¹ * (‖x‖ ^ (l + 1))⁻¹ *
        ∫ y, ρ y * ‖y‖ ^ l * ((Polynomial.shiftedLegendre l).map (Int.castRingHom ℝ)).eval
          ((1 - inner ℝ x y / (‖x‖ * ‖y‖)) / 2))
      (∫ y, TauCeti.newtonianKernel 3 (x - y) * ρ y) := sorry

end TauCetiRoadmap.NewtonianPotentialAndKelvinTransform
