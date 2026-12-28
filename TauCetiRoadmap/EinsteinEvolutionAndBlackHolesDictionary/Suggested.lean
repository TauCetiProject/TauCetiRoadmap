module

import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
import Mathlib.LinearAlgebra.Trace
import Mathlib.Order.Bounds.Basic
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Invertible
import TauCeti.Geometry.Manifold.Lorentzian.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Nondegenerate.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Ricci
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.BilinearTensor.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Christoffel.Basic

/-!
# Einstein evolution and black holes, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib and
Tau Ceti, the headline theorems of the roadmap that are statable at the pins, each with `sorry`,
together with the few definitions their statements need.

Points of `ℝ⁴ = EuclideanSpace ℝ (Fin 4)` are coordinates `(x 0, x 1, x 2, x 3)`: `(u, v, θ, φ)`
in spherical double-null form, `(t, r, θ, φ)` in Boyer–Lindquist form and `(v, r, θ, φ_*)` in
ingoing Kerr-star form. The charts are restricted to `0 < θ < π`; spacetimes are open subsets `U`
of `ℝ⁴`, as manifolds modelled on `ℝ⁴`, with Tau Ceti's nondegenerate and Lorentzian metrics.

## Headline theorems

1. **Kerr–Newman–(anti-)de Sitter** (README §3.1–§3.2). For `Ξ = 1 + Λa²/3 > 0` the
   Boyer–Lindquist metric is Lorentzian with determinant `−ρ⁴sin²θ/Ξ⁴`
   (`exists_lorentzianMetric_knadsMetric`, `det_knadsMetric`) and solves the Einstein–Maxwell
   equations with cosmological constant `Λ` and coupling `2` (`knadsMetric_einsteinMaxwell`). The
   ingoing Kerr-star metric is an analytic Lorentzian metric on `{ρ² ≠ 0}`, across every zero of
   `Δ_r` (`exists_lorentzianMetric_kerrStarMetric`), solves the same equations there
   (`kerrStarMetric_einsteinMaxwell`), is the pull-back of the Boyer–Lindquist pair along the
   Kerr-star chart (`kerrStarChart_pullback`), and has `g⁻¹(dr, dr) = Δ_r/ρ²`, so each level set
   of `r` at a zero of `Δ_r` is null (`kerrStarMetric_inverse_dr_dr`). Not statable: that the field
   has Gauss charge `e`, a surface integral of `⋆F` (the pins have the Hodge star of a bilinear
   form on the exterior powers of one module, Mathlib's `exteriorPower.hodgeStar`, and of a
   Riemannian metric on a manifold, Tau Ceti's `TauCeti.formHodgeStarCLE`, but none of a Lorentzian
   metric on a manifold); and the extension across the axis `θ ∈ {0, π}` (the pins do not carry
   the metric on `ℝ × I × S²` built in polar-regular charts).
2. **Mass in spherical symmetry** (README §2.1–§2.2). On the local double-null form
   `g = −Ω² du dv + r²γ` of a spherically symmetric spacetime, written in coordinates
   `(u, v, θ, φ)` (`sphericalDoubleNullMetric`), with the spherical Maxwell field of charges
   `(e, p)` (`sphericalMaxwellField`), the Einstein–Maxwell equations with cosmological constant `Λ`
   and coupling `κ` make the renormalised mass `ϖ_Λ = m + κ(e² + p²)/(4r) − Λr³/6` locally
   constant, where `m = (r/2)(1 − g⁻¹(dr, dr))` is the Hawking mass (`hawkingMass`,
   `renormalisedMass`, `hasFDerivAt_renormalisedMass`). Not statable: the definition of a
   spherically symmetric spacetime by an isometric action of `SO(3)`, which needs the orbit space
   `(M ∖ Γ)/SO(3)` as a smooth 2-manifold carrying the double-null charts (the pins give no orbit
   space of such an action a manifold structure). The double-null expression of the Hawking mass
   and its gauge invariance are algebra on the coordinate functions and stay in the README.
3. **Completeness of null infinity** (README §5.2): the ingoing null geodesics from the outgoing
   cones of Schwarzschild have affine length `r₀²/(r₀ − 2M)`, and `r₀` inside `{r > 2M}`
   (`schwarzschild_affineLength`); in Minkowski space minus `J⁺(0)` they have length
   `|u₀|/2` (`minkowski_affineLength`). The predicate "asymptotically flat null hypersurface" of
   §5.2, through which these lengths decide completeness, is not statable: its area radius needs
   the area of spacelike spheres in a Lorentzian manifold, and the pins induce no metric on a
   spacelike submanifold of a Lorentzian manifold.
-/

open scoped Manifold ContDiff
open Set Real

noncomputable section

namespace TauCetiRoadmap.EinsteinEvolutionAndBlackHolesDictionary

/-! ## Layer 1: Einstein–matter systems -/

section Layer1

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The **Maxwell stress** `T(v, w) = F_vα F_w^α − ¼ G(v, w) F_αβ F^αβ` of a bilinear form `F` at
a point with a nondegenerate symmetric form `G` (README §1.2 and WaveEquationsOnLorentzianManifolds
§10.2). With `F̂ = G⁻¹ ∘ F`, so that `G(F̂v, w) = F(v, w)`, one has `F_vα F_w^α = F(v, F̂w)` and
`F_αβ F^αβ = −tr(F̂²)`. -/
def maxwellStress (G F : V →L[ℝ] V →L[ℝ] ℝ) (v w : V) : ℝ :=
  F v (G.inverse (F w)) +
    (1 / 4) * LinearMap.trace ℝ V ((G.inverse ∘L F) ∘L (G.inverse ∘L F) : V →L[ℝ] V) * G v w

/-- The **field strength** `F = dA` of a potential `A`, a `1`-form on a normed space:
`F(v, w) = DA(v)(w) − DA(w)(v)`, the value of Mathlib's `extDeriv` of `A` on the pair `(v, w)`
(`extDeriv_apply`). -/
def fieldStrength (A : V → V →L[ℝ] ℝ) (x : V) : V →L[ℝ] V →L[ℝ] ℝ :=
  fderiv ℝ A x - (fderiv ℝ A x).flip

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The **divergence** `(div F)(w) = ∇^μ F_μw` of a field `F` of bilinear forms, for a connection
`cov` and the inverse of a nondegenerate metric `g`: the `g`-trace of `(u, v) ↦ (∇_v F)(u, w)`. For
a `2`-form and the Levi-Civita connection, the codifferential of WaveEquationsOnLorentzianManifolds
§1.3 is `δF = −div F`, so Maxwell's equation `δF = 0` is `div F = 0`. -/
def metricDivergence (g : TauCeti.Manifold.ContMDiffNondegenerateMetric (I := I) (M := M))
    (cov : CovariantDerivative I E (TangentSpace I : M → Type _))
    (F : (x : M) → TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ) (x : M)
    (w : TangentSpace I x) : ℝ :=
  LinearMap.trace ℝ E (((g x : E →L[ℝ] E →L[ℝ] ℝ).inverse ∘L
    (show E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ from cov.derivBilinearTensor F x).flip w : E →L[ℝ] E))

end Layer1

/-! ## Layer 2: spherical symmetry -/

section Layer2

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The **Hawking mass** `m = (r/2)(1 − g⁻¹(dr, dr))` of a function `r` for the coordinate metric
`g` at `x` (README §2.1), with `g⁻¹(dr, dr) = dr(G⁻¹ dr)` for `G = g x`. -/
def hawkingMass (g : V → V →L[ℝ] V →L[ℝ] ℝ) (r : V → ℝ) (x : V) : ℝ :=
  r x / 2 * (1 - fderiv ℝ r x ((g x).inverse (fderiv ℝ r x)))

/-- The **renormalised mass** `ϖ_Λ = m + κ(e² + p²)/(4r) − Λr³/6` with coupling `κ`, cosmological
constant `Λ` and charges `(e, p)` (README §2.1). -/
def renormalisedMass (κ Λ e p : ℝ) (g : V → V →L[ℝ] V →L[ℝ] ℝ) (r : V → ℝ) (x : V) : ℝ :=
  hawkingMass g r x + κ * (e ^ 2 + p ^ 2) / (4 * r x) - Λ * r x ^ 3 / 6

/-- The **spherically symmetric metric in double-null gauge** in coordinates `(u, v, θ, φ)`
(README §2.2): `g = −Ω² du dv + r²(dθ² + sin²θ dφ²)` for functions `Ω²` and `r` of `(u, v)`, with
`du dv` the symmetric product, so that `g(∂_u, ∂_v) = −Ω²/2`. -/
def sphericalDoubleNullMetric (Ω2 r : ℝ → ℝ → ℝ) (x : EuclideanSpace ℝ (Fin 4)) :
    EuclideanSpace ℝ (Fin 4) →L[ℝ] EuclideanSpace ℝ (Fin 4) →L[ℝ] ℝ :=
  (-(Ω2 (x 0) (x 1) / 2)) • ((EuclideanSpace.proj 0).smulRight (EuclideanSpace.proj 1) +
      (EuclideanSpace.proj 1).smulRight (EuclideanSpace.proj 0)) +
    r (x 0) (x 1) ^ 2 • ((EuclideanSpace.proj 2).smulRight (EuclideanSpace.proj 2) +
      sin (x 2) ^ 2 • (EuclideanSpace.proj 3).smulRight (EuclideanSpace.proj 3))

/-- The **spherically symmetric Maxwell field** with electric charge `e` and magnetic charge `p`
on the metric `sphericalDoubleNullMetric Ω2 r` (README §1.2):
`F = −(Ω²e/(2r²)) du ∧ dv + p sin θ dθ ∧ dφ`. For the orientation `du ∧ dv ∧ dθ ∧ dφ` every
symmetry sphere has Gauss charge `e` and magnetic charge `p`. -/
def sphericalMaxwellField (Ω2 r : ℝ → ℝ → ℝ) (e p : ℝ) (x : EuclideanSpace ℝ (Fin 4)) :
    EuclideanSpace ℝ (Fin 4) →L[ℝ] EuclideanSpace ℝ (Fin 4) →L[ℝ] ℝ :=
  (-(Ω2 (x 0) (x 1) * e / (2 * r (x 0) (x 1) ^ 2))) •
      ((EuclideanSpace.proj 0).smulRight (EuclideanSpace.proj 1) -
        (EuclideanSpace.proj 1).smulRight (EuclideanSpace.proj 0)) +
    (p * sin (x 2)) • ((EuclideanSpace.proj 2).smulRight (EuclideanSpace.proj 3) -
      (EuclideanSpace.proj 3).smulRight (EuclideanSpace.proj 2))

/-- **The renormalised mass is locally constant for the Einstein–Maxwell equations with `Λ`**
(README §2.2, Mass equations): on an open set `U` of `{0 < θ < π}` where `Ω² > 0` and `r > 0`, if
the metric `g = −Ω² du dv + r²γ`, with a Levi-Civita connection, and the spherical Maxwell field
`F` of charges `(e, p)` satisfy `Ric = Λg + κT^EM(F)` (the trace form of README §1.2 in dimension
`4` with no scalar field), then `ϖ_Λ = m + κ(e² + p²)/(4r) − Λr³/6` has derivative zero at every
point of `U`. -/
theorem hasFDerivAt_renormalisedMass {κ Λ e p : ℝ} {Ω2 r : ℝ → ℝ → ℝ}
    (U : TopologicalSpace.Opens (EuclideanSpace ℝ (Fin 4)))
    (hU : ∀ x ∈ U, 0 < x 2 ∧ x 2 < π ∧ 0 < Ω2 (x 0) (x 1) ∧ 0 < r (x 0) (x 1))
    (g : TauCeti.Manifold.ContMDiffNondegenerateMetric
      (I := 𝓘(ℝ, EuclideanSpace ℝ (Fin 4))) (M := U))
    (hg : ∀ x : U, g x = sphericalDoubleNullMetric Ω2 r x)
    (cov : CovariantDerivative 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) (EuclideanSpace ℝ (Fin 4))
      (TangentSpace 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) : U → Type _))
    [CovariantDerivative.ContMDiffCovariantDerivative cov ∞]
    (hcov : g.IsLeviCivitaConnection cov)
    (hEM : ∀ (y : U) v w, cov.ricciTensor y v w =
      Λ * g y v w + κ * maxwellStress (g y) (sphericalMaxwellField Ω2 r e p y) v w)
    (x : U) :
    HasFDerivAt (renormalisedMass κ Λ e p (sphericalDoubleNullMetric Ω2 r)
      (fun y : EuclideanSpace ℝ (Fin 4) ↦ r (y 0) (y 1)))
      (0 : EuclideanSpace ℝ (Fin 4) →L[ℝ] ℝ) (x : EuclideanSpace ℝ (Fin 4)) := by
  sorry

end Layer2

/-! ## Layer 3: explicit stationary families -/

section Layer3

/-- `Ξ = 1 + Λa²/3`. -/
def knadsXi (a Λ : ℝ) : ℝ := 1 + Λ * a ^ 2 / 3

/-- `ρ² = r² + a²cos²θ`. -/
def knadsRhoSq (a r θ : ℝ) : ℝ := r ^ 2 + a ^ 2 * cos θ ^ 2

/-- `Δ_r = (r² + a²)(1 − Λr²/3) − 2Mr + Ξ²e²`, with `e` the Gauss charge. -/
def knadsDeltaR (M a e Λ r : ℝ) : ℝ :=
  (r ^ 2 + a ^ 2) * (1 - Λ * r ^ 2 / 3) - 2 * M * r + knadsXi a Λ ^ 2 * e ^ 2

/-- `Δ_θ = 1 + (Λa²/3)cos²θ`. -/
def knadsDeltaTheta (a Λ θ : ℝ) : ℝ := 1 + Λ * a ^ 2 * cos θ ^ 2 / 3

/-- The covector `α = dt − a sin²θ dφ` at the point `x` (also `α_* = dv − a sin²θ dφ_*`). -/
def knadsAlpha (a : ℝ) (x : EuclideanSpace ℝ (Fin 4)) : EuclideanSpace ℝ (Fin 4) →L[ℝ] ℝ :=
  EuclideanSpace.proj 0 - (a * sin (x 2) ^ 2) • EuclideanSpace.proj 3

/-- The covector `β = a dt − (r² + a²)dφ` at the point `x` (also `β_*`). -/
def knadsBeta (a : ℝ) (x : EuclideanSpace ℝ (Fin 4)) : EuclideanSpace ℝ (Fin 4) →L[ℝ] ℝ :=
  a • EuclideanSpace.proj 0 - (x 1 ^ 2 + a ^ 2) • EuclideanSpace.proj 3

/-- The **Kerr–Newman–(anti-)de Sitter metric** in Boyer–Lindquist coordinates `(t, r, θ, φ)`
(README §3.1; Hintz 2018, (3.19), after `g ↦ −g`):
`g = −(Δ_r/(Ξ²ρ²))α² + (ρ²/Δ_r)dr² + (ρ²/Δ_θ)dθ² + (Δ_θ sin²θ/(Ξ²ρ²))β²`. -/
def knadsMetric (M a e Λ : ℝ) (x : EuclideanSpace ℝ (Fin 4)) :
    EuclideanSpace ℝ (Fin 4) →L[ℝ] EuclideanSpace ℝ (Fin 4) →L[ℝ] ℝ :=
  (-(knadsDeltaR M a e Λ (x 1) / (knadsXi a Λ ^ 2 * knadsRhoSq a (x 1) (x 2)))) •
      (knadsAlpha a x).smulRight (knadsAlpha a x) +
    (knadsRhoSq a (x 1) (x 2) / knadsDeltaR M a e Λ (x 1)) •
      (EuclideanSpace.proj 1).smulRight (EuclideanSpace.proj 1) +
    (knadsRhoSq a (x 1) (x 2) / knadsDeltaTheta a Λ (x 2)) •
      (EuclideanSpace.proj 2).smulRight (EuclideanSpace.proj 2) +
    (knadsDeltaTheta a Λ (x 2) * sin (x 2) ^ 2 / (knadsXi a Λ ^ 2 * knadsRhoSq a (x 1) (x 2))) •
      (knadsBeta a x).smulRight (knadsBeta a x)

/-- The **ingoing Kerr-star metric** in coordinates `(v, r, θ, φ_*)` (README §3.2):
`g_* = −(Δ_r/(Ξ²ρ²))α_*² + (2/Ξ)α_* dr + (ρ²/Δ_θ)dθ² + (Δ_θ sin²θ/(Ξ²ρ²))β_*²`, the cross term
being the symmetric product. For `a = e = Λ = 0` it is the ingoing Eddington–Finkelstein form
`−(1 − 2M/r)dv² + 2dv dr + r²γ` of Schwarzschild, and for `M = 0` as well that of Minkowski
space. -/
def kerrStarMetric (M a e Λ : ℝ) (x : EuclideanSpace ℝ (Fin 4)) :
    EuclideanSpace ℝ (Fin 4) →L[ℝ] EuclideanSpace ℝ (Fin 4) →L[ℝ] ℝ :=
  (-(knadsDeltaR M a e Λ (x 1) / (knadsXi a Λ ^ 2 * knadsRhoSq a (x 1) (x 2)))) •
      (knadsAlpha a x).smulRight (knadsAlpha a x) +
    (1 / knadsXi a Λ) • ((knadsAlpha a x).smulRight (EuclideanSpace.proj 1) +
      (EuclideanSpace.proj 1).smulRight (knadsAlpha a x)) +
    (knadsRhoSq a (x 1) (x 2) / knadsDeltaTheta a Λ (x 2)) •
      (EuclideanSpace.proj 2).smulRight (EuclideanSpace.proj 2) +
    (knadsDeltaTheta a Λ (x 2) * sin (x 2) ^ 2 / (knadsXi a Λ ^ 2 * knadsRhoSq a (x 1) (x 2))) •
      (knadsBeta a x).smulRight (knadsBeta a x)

/-- The **potential** `A = −(er/ρ²)α` of the Kerr–Newman–(anti-)de Sitter field, read in
Boyer–Lindquist coordinates; read in Kerr-star coordinates the same formula is
`A_* = −(er/ρ²)α_*` (README §3.1–§3.2). -/
def knadsPotential (a e : ℝ) (x : EuclideanSpace ℝ (Fin 4)) : EuclideanSpace ℝ (Fin 4) →L[ℝ] ℝ :=
  (-(e * x 1 / knadsRhoSq a (x 1) (x 2))) • knadsAlpha a x

/-- The **Kerr-star chart** `(t, r, θ, φ) ↦ (t + T(r), r, θ, φ + P(r))` for functions `T`, `P` of
`r` (README §3.2). -/
def kerrStarChart (T P : ℝ → ℝ) (x : EuclideanSpace ℝ (Fin 4)) : EuclideanSpace ℝ (Fin 4) :=
  x + T (x 1) • EuclideanSpace.single 0 1 + P (x 1) • EuclideanSpace.single 3 1

/-- **The Boyer–Lindquist metric is Lorentzian** (README §3.1): for `Ξ > 0`, on every open set of
`{0 < θ < π, ρ²Δ_r ≠ 0}` the formula `knadsMetric` is an analytic Lorentzian metric. -/
theorem exists_lorentzianMetric_knadsMetric {M a e Λ : ℝ} (hΞ : 0 < knadsXi a Λ)
    (U : TopologicalSpace.Opens (EuclideanSpace ℝ (Fin 4)))
    (hU : ∀ x ∈ U, 0 < x 2 ∧ x 2 < π ∧ knadsRhoSq a (x 1) (x 2) ≠ 0 ∧
      knadsDeltaR M a e Λ (x 1) ≠ 0) :
    ∃ g : TauCeti.Manifold.LorentzianMetric 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) U ω,
      ∀ x : U, g x = knadsMetric M a e Λ x := by
  sorry

/-- **Determinant** (README §3.1): in the coordinates `(t, r, θ, φ)`,
`det g = −ρ⁴sin²θ/Ξ⁴` wherever `ρ²Δ_r ≠ 0`. -/
theorem det_knadsMetric {M a e Λ : ℝ} (hΞ : 0 < knadsXi a Λ) {x : EuclideanSpace ℝ (Fin 4)}
    (hρ : knadsRhoSq a (x 1) (x 2) ≠ 0) (hΔ : knadsDeltaR M a e Λ (x 1) ≠ 0) :
    (LinearMap.toMatrix₂ (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
      (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis (knadsMetric M a e Λ x).toBilinForm).det =
      -(knadsRhoSq a (x 1) (x 2) ^ 2 * sin (x 2) ^ 2 / knadsXi a Λ ^ 4) := by
  sorry

/-- **Field equations in Boyer–Lindquist form** (README §3.1): for `Ξ > 0`, on an open set `U` of
`{0 < θ < π, ρ²Δ_r ≠ 0}` carrying the metric `g = knadsMetric` with a Levi-Civita connection, the
field `F = dA` of `A = knadsPotential a e` satisfies the Einstein–Maxwell equations with coupling
`κ = 2` and cosmological constant `Λ`, in the trace form of README §1.2:
`Ric = Λg + 2T^EM(F)` and `div F = 0` (and `dF = 0`, as `F = dA`). -/
theorem knadsMetric_einsteinMaxwell {M a e Λ : ℝ} (hΞ : 0 < knadsXi a Λ)
    (U : TopologicalSpace.Opens (EuclideanSpace ℝ (Fin 4)))
    (hU : ∀ x ∈ U, 0 < x 2 ∧ x 2 < π ∧ knadsRhoSq a (x 1) (x 2) ≠ 0 ∧
      knadsDeltaR M a e Λ (x 1) ≠ 0)
    (g : TauCeti.Manifold.ContMDiffNondegenerateMetric
      (I := 𝓘(ℝ, EuclideanSpace ℝ (Fin 4))) (M := U))
    (hg : ∀ x : U, g x = knadsMetric M a e Λ x)
    (cov : CovariantDerivative 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) (EuclideanSpace ℝ (Fin 4))
      (TangentSpace 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) : U → Type _))
    [CovariantDerivative.ContMDiffCovariantDerivative cov ∞]
    (hcov : g.IsLeviCivitaConnection cov) (x : U) :
    (∀ v w, cov.ricciTensor x v w =
      Λ * g x v w + 2 * maxwellStress (g x) (fieldStrength (knadsPotential a e) x) v w) ∧
    ∀ w, metricDivergence g cov (fun y : U ↦ fieldStrength (knadsPotential a e) y) x w = 0 := by
  sorry

/-- **The Kerr-star metric is Lorentzian across the horizons** (README §3.2): for `Ξ > 0`, on every
open set of `{0 < θ < π, ρ² ≠ 0}`, with no condition on `Δ_r`, the formula `kerrStarMetric` is an
analytic Lorentzian metric. -/
theorem exists_lorentzianMetric_kerrStarMetric {M a e Λ : ℝ} (hΞ : 0 < knadsXi a Λ)
    (U : TopologicalSpace.Opens (EuclideanSpace ℝ (Fin 4)))
    (hU : ∀ x ∈ U, 0 < x 2 ∧ x 2 < π ∧ knadsRhoSq a (x 1) (x 2) ≠ 0) :
    ∃ g : TauCeti.Manifold.LorentzianMetric 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) U ω,
      ∀ x : U, g x = kerrStarMetric M a e Λ x := by
  sorry

/-- **Field equations across every zero of `Δ_r`** (README §3.2): for `Ξ > 0`, on an open set `U`
of `{0 < θ < π, ρ² ≠ 0}` carrying the metric `g_* = kerrStarMetric` with a Levi-Civita connection,
the field of `A_* = knadsPotential a e` satisfies `Ric = Λg_* + 2T^EM(F_*)` and `div F_* = 0`,
whether the zeros of `Δ_r` in `U` are simple or not. -/
theorem kerrStarMetric_einsteinMaxwell {M a e Λ : ℝ} (hΞ : 0 < knadsXi a Λ)
    (U : TopologicalSpace.Opens (EuclideanSpace ℝ (Fin 4)))
    (hU : ∀ x ∈ U, 0 < x 2 ∧ x 2 < π ∧ knadsRhoSq a (x 1) (x 2) ≠ 0)
    (g : TauCeti.Manifold.ContMDiffNondegenerateMetric
      (I := 𝓘(ℝ, EuclideanSpace ℝ (Fin 4))) (M := U))
    (hg : ∀ x : U, g x = kerrStarMetric M a e Λ x)
    (cov : CovariantDerivative 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) (EuclideanSpace ℝ (Fin 4))
      (TangentSpace 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) : U → Type _))
    [CovariantDerivative.ContMDiffCovariantDerivative cov ∞]
    (hcov : g.IsLeviCivitaConnection cov) (x : U) :
    (∀ v w, cov.ricciTensor x v w =
      Λ * g x v w + 2 * maxwellStress (g x) (fieldStrength (knadsPotential a e) x) v w) ∧
    ∀ w, metricDivergence g cov (fun y : U ↦ fieldStrength (knadsPotential a e) y) x w = 0 := by
  sorry

/-- **The Kerr-star chart pulls `(g_*, A_*)` back to `(g, A − (Ξer/Δ_r)dr)`** (README §3.2): if
`T′ = Ξ(r² + a²)/Δ_r` and `P′ = Ξa/Δ_r` at `r = x 1`, where `ρ²Δ_r ≠ 0`, then the derivative of the
chart carries `kerrStarMetric` at the image point to `knadsMetric` at `x`, and the potentials differ
by the closed form `(Ξer/Δ_r)dr`, so the fields agree. -/
theorem kerrStarChart_pullback {M a e Λ : ℝ} (hΞ : 0 < knadsXi a Λ) {T P : ℝ → ℝ}
    {x : EuclideanSpace ℝ (Fin 4)}
    (hρ : knadsRhoSq a (x 1) (x 2) ≠ 0) (hΔ : knadsDeltaR M a e Λ (x 1) ≠ 0)
    (hT : HasDerivAt T (knadsXi a Λ * (x 1 ^ 2 + a ^ 2) / knadsDeltaR M a e Λ (x 1)) (x 1))
    (hP : HasDerivAt P (knadsXi a Λ * a / knadsDeltaR M a e Λ (x 1)) (x 1))
    (v w : EuclideanSpace ℝ (Fin 4)) :
    kerrStarMetric M a e Λ (kerrStarChart T P x) (fderiv ℝ (kerrStarChart T P) x v)
        (fderiv ℝ (kerrStarChart T P) x w) = knadsMetric M a e Λ x v w ∧
      knadsPotential a e (kerrStarChart T P x) (fderiv ℝ (kerrStarChart T P) x v) =
        knadsPotential a e x v - knadsXi a Λ * e * x 1 / knadsDeltaR M a e Λ (x 1) * v 1 := by
  sorry

/-- **Horizons are null** (README §3.2): for `Ξ > 0`, wherever `ρ² ≠ 0` and `sin θ ≠ 0`, the inverse
Kerr-star metric has `g_*⁻¹(dr, dr) = Δ_r/ρ²`. So at a zero `r₀` of `Δ_r`, simple or not, the
conormal `dr` of `{r = r₀}` is null and the level set is a null hypersurface. -/
theorem kerrStarMetric_inverse_dr_dr {M a e Λ : ℝ} (hΞ : 0 < knadsXi a Λ)
    {x : EuclideanSpace ℝ (Fin 4)} (hρ : knadsRhoSq a (x 1) (x 2) ≠ 0) (hθ : sin (x 2) ≠ 0) :
    EuclideanSpace.proj 1 ((kerrStarMetric M a e Λ x).inverse (EuclideanSpace.proj 1)) =
      knadsDeltaR M a e Λ (x 1) / knadsRhoSq a (x 1) (x 2) := by
  sorry

end Layer3

/-! ## Layer 5: null infinity and black holes -/

section Layer5

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A curve `γ` solves the **geodesic equation** `γ'' + Γ(γ', γ') = 0` of the coordinate metric `g`
on the open set `s` of parameters, with `Γ` Tau Ceti's Christoffel symbols of the second kind of
`g`, for which `∇_u V = DV(u) + Γ(u, V)`. -/
def IsCoordinateGeodesicOn (g : E → E →L[ℝ] E →L[ℝ] ℝ) (γ : ℝ → E) (s : Set ℝ) : Prop :=
  ∀ σ ∈ s, DifferentiableAt ℝ γ σ ∧
    HasDerivAt (deriv γ)
      (-(TauCeti.Manifold.christoffelSecondKind g (γ σ) (deriv γ σ) (deriv γ σ))) σ

/-- The **forward existence times** of geodesics of `g` in `U` with initial point `p` and initial
velocity `w`: the `b > 0` for which some geodesic on an open interval `(a, b) ∋ 0` stays in `U`
and starts at `p` with velocity `w`. Its least upper bound is the affine length `ℓ(p)` of
README §5.2. -/
def forwardGeodesicTimes (g : E → E →L[ℝ] E →L[ℝ] ℝ) (U : Set E) (p w : E) : Set ℝ :=
  {b | 0 < b ∧ ∃ a < 0, ∃ γ : ℝ → E, IsCoordinateGeodesicOn g γ (Ioo a b) ∧
    MapsTo γ (Ioo a b) U ∧ γ 0 = p ∧ deriv γ 0 = w}

/-- **Null infinity of Schwarzschild is complete** (README §5.2): in the ingoing chart
`(v, r, θ, φ)` of Schwarzschild with mass `M > 0` on `r > 0`, the transversal field of an outgoing
cone at a point with `r = r₀ > 2M` is `L̲ = −(1 − 2M/r₀)∂_r`, and the maximal geodesic with that
initial velocity has affine length `r₀²/(r₀ − 2M)`, of which `r₀` lies in `{r > 2M}`. Both tend to
`∞` with `r₀`. -/
theorem schwarzschild_affineLength {M r₀ : ℝ} (hM : 0 < M) (hr₀ : 2 * M < r₀)
    {p : EuclideanSpace ℝ (Fin 4)} (hp : p 1 = r₀) (hθ : 0 < p 2 ∧ p 2 < π) :
    IsLUB (forwardGeodesicTimes (kerrStarMetric M 0 0 0) {x | 0 < x 1 ∧ 0 < x 2 ∧ x 2 < π} p
        ((-(1 - 2 * M / r₀)) • EuclideanSpace.single 1 1)) (r₀ ^ 2 / (r₀ - 2 * M)) ∧
      IsLUB (forwardGeodesicTimes (kerrStarMetric M 0 0 0)
        {x | 2 * M < x 1 ∧ 0 < x 2 ∧ x 2 < π} p ((-(1 - 2 * M / r₀)) • EuclideanSpace.single 1 1))
        r₀ := by
  sorry

/-- **Null infinity of Minkowski space minus `J⁺(0)` is incomplete** (README §5.2): in the ingoing
chart `(v, r, θ, φ)` of Minkowski space, `J⁺(0)` is `{v ≥ 2r}`. From a point with `v = v₀`,
`r = r₀`, `0 < v₀ < 2r₀`, on the outgoing cone `u = u₀ = v₀ − 2r₀ < 0` (so `r₀ > |u₀|/2`), the
geodesic with velocity `L̲ = −∂_r` meets `∂J⁺(0)` at affine parameter `|u₀|/2`, for every `r₀`. -/
theorem minkowski_affineLength {p : EuclideanSpace ℝ (Fin 4)} (hu : p 0 < 2 * p 1)
    (hv : 0 < p 0) (hθ : 0 < p 2 ∧ p 2 < π) :
    IsLUB (forwardGeodesicTimes (kerrStarMetric 0 0 0 0)
        {x | 0 < x 1 ∧ 0 < x 2 ∧ x 2 < π ∧ x 0 < 2 * x 1} p (-EuclideanSpace.single 1 1))
      ((2 * p 1 - p 0) / 2) := by
  sorry

end Layer5

end TauCetiRoadmap.EinsteinEvolutionAndBlackHolesDictionary
