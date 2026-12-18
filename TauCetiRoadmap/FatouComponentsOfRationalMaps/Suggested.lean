module

public import Mathlib
public import TauCeti.Geometry.Manifold.Instances.OnePoint.Basic
public import TauCeti.Analysis.Complex.RiemannSurface.Degree

/-!
# Fatou components of rational maps: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions that
those statements need. Every other target, with its API and its Checks, is specified in `README.md`
only.

The Fatou set `classicalFatou` and the Fatou components belong to the ArithmeticDynamics roadmap
(§§2.18, 2.28a) and are not declarations of the pinned libraries. `fatouSet` below repeats the
definition of ArithmeticDynamics §2.18 for the sphere `OnePoint ℂ` with its compatible uniformity,
and `IsFatouComponent` repeats §2.28a. The hyperbolic distance of a domain (README Layer 1)
appears here only through statements that do not need it. The five predicates of README 5.1 are
stated with the multiplier `multiplier g x₀` of a fixed point, the derivative of `g` at `x₀` read
in the chart of `OnePoint ℂ` at `x₀`.
-/

@[expose] public section

namespace TauCetiRoadmap.FatouComponentsOfRationalMaps

open Set Filter Function Topology
open scoped Manifold

/-! ## Conventions -/

/-- The Fatou set of a self-map of the sphere (README Conventions; ArithmeticDynamics §2.18): the
points with an open neighbourhood on which the iterates are uniformly equicontinuous for the
compatible uniformity of the compact Hausdorff space `OnePoint ℂ`. -/
def fatouSet (f : OnePoint ℂ → OnePoint ℂ) : Set (OnePoint ℂ) :=
  {x | ∃ U : Set (OnePoint ℂ), IsOpen U ∧ x ∈ U ∧
    (letI : UniformSpace (OnePoint ℂ) := uniformSpaceOfCompactR1
     UniformEquicontinuousOn (fun n : ℕ => f^[n]) U)}

/-- The Julia set, the complement of the Fatou set. -/
def juliaSet (f : OnePoint ℂ → OnePoint ℂ) : Set (OnePoint ℂ) :=
  (fatouSet f)ᶜ

/-- A Fatou component: a connected component of the Fatou set (ArithmeticDynamics §2.28a). -/
def IsFatouComponent (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) : Prop :=
  ∃ x ∈ fatouSet f, U = connectedComponentIn (fatouSet f) x

/-! ## Layer 0: rational maps as holomorphic self-maps of the sphere -/

/-- README 0.1, the formula: coprime polynomials `P`, `Q` with `Q ≠ 0` define exactly one
continuous self-map of the sphere that is `P(z)/Q(z)` off the roots of `Q`. -/
theorem existsUnique_continuous_eq_eval_div {P Q : Polynomial ℂ} (hPQ : IsCoprime P Q)
    (hQ : Q ≠ 0) :
    ∃! g : OnePoint ℂ → OnePoint ℂ, Continuous g ∧
      ∀ z : ℂ, Q.eval z ≠ 0 → g z = ((P.eval z / Q.eval z : ℂ) : OnePoint ℂ) := by
  sorry

/-- README 0.1: that map is holomorphic, of degree `max (deg P) (deg Q)`. -/
theorem mdifferentiable_and_degree_of_eq_eval_div {P Q : Polynomial ℂ} (hPQ : IsCoprime P Q)
    (hQ : Q ≠ 0) {g : OnePoint ℂ → OnePoint ℂ} (hg : Continuous g)
    (h : ∀ z : ℂ, Q.eval z ≠ 0 → g z = ((P.eval z / Q.eval z : ℂ) : OnePoint ℂ)) :
    MDifferentiable 𝓘(ℂ) 𝓘(ℂ) g ∧
      TauCeti.RiemannSurface.degree g = max P.natDegree Q.natDegree := by
  sorry

/-- README 0.1: a rational map of degree `d ≥ 1` has `2d − 2` critical points counted with
multiplicity. -/
theorem finsum_localMultiplicity_sub_one {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 1 ≤ TauCeti.RiemannSurface.degree f) :
    ∑ᶠ z : OnePoint ℂ, (TauCeti.RiemannSurface.localMultiplicity f z - 1) =
      2 * TauCeti.RiemannSurface.degree f - 2 := by
  sorry

/-! ## Layer 2: the snail lemma -/

/-- README 2.3, the snail lemma: a path converging to a fixed point that the map shifts along
itself forces the multiplier to be attracting or equal to `1`. -/
theorem norm_deriv_lt_one_or_eq_one_of_path {W : Set ℂ} (hW : IsOpen W) (h0 : (0 : ℂ) ∈ W)
    {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g W) (hg0 : g 0 = 0) {p : ℝ → ℂ}
    (hp : ContinuousOn p (Ici 0)) (hpW : ∀ t, 0 ≤ t → p t ∈ W \ {0})
    (hlim : Tendsto p atTop (𝓝 0)) (hshift : ∀ t, 0 ≤ t → g (p t) = p (t + 1)) :
    ‖deriv g 0‖ < 1 ∨ deriv g 0 = 1 := by
  sorry

/-! ## Layer 3: components of the Fatou set -/

/-- README 3.1: the image of a Fatou component of a rational map of degree at least 2 is a Fatou
component. -/
theorem isFatouComponent_image {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U) : IsFatouComponent f (f '' U) := by
  sorry

/-- README 3.3, Baker's lemma: far enough along the orbit of a wandering component, the
components are simply connected and the map is injective on them. -/
theorem exists_forall_isSimplyConnected_and_injOn {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U)
    (hw : ∀ m n : ℕ, f^[m] '' U = f^[n] '' U → m = n) :
    ∃ N : ℕ, ∀ n, N ≤ n → IsSimplyConnected (f^[n] '' U) ∧ InjOn f (f^[n] '' U) := by
  sorry

/-! ## Layer 4: normal forms at a fixed point -/

/-- README 4.1, Koenigs linearization: a germ whose multiplier is neither `0` nor of modulus `1`
is conjugate to its linear part. -/
theorem exists_koenigs_coordinate {g : ℂ → ℂ} (hg : AnalyticAt ℂ g 0) (hg0 : g 0 = 0)
    (h0 : deriv g 0 ≠ 0) (h1 : ‖deriv g 0‖ ≠ 1) :
    ∃ φ : ℂ → ℂ, AnalyticAt ℂ φ 0 ∧ φ 0 = 0 ∧ deriv φ 0 = 1 ∧
      ∀ᶠ z in 𝓝 0, φ (g z) = deriv g 0 * φ z := by
  sorry

/-- README 4.2, Böttcher coordinates: a germ vanishing to order `n ≥ 2` at its fixed point is
conjugate to `w ↦ wⁿ`. -/
theorem exists_boettcher_coordinate {g : ℂ → ℂ} (hg : AnalyticAt ℂ g 0) {n : ℕ} (hn : 2 ≤ n)
    (hord : analyticOrderAt g 0 = n) :
    ∃ φ : ℂ → ℂ, AnalyticAt ℂ φ 0 ∧ φ 0 = 0 ∧ deriv φ 0 ≠ 0 ∧
      ∀ᶠ z in 𝓝 0, φ (g z) = φ z ^ n := by
  sorry

/-! ## Layer 5: periodic components -/

/-- The multiplier of a self-map `g` of the sphere at a fixed point `x₀`: its derivative at `x₀`
in the chart of `OnePoint ℂ` at `x₀` (the same chart is used at the source and at the target, so
the number does not depend on the chart). -/
noncomputable def multiplier (g : OnePoint ℂ → OnePoint ℂ) (x₀ : OnePoint ℂ) : ℂ :=
  mfderiv 𝓘(ℂ) 𝓘(ℂ) g x₀ (1 : ℂ)

/-- README 5.1, the attracting type: all orbits of `f^[p]` in `U` converge to a fixed point of
`f^[p]` in `U` whose multiplier `λ` satisfies `0 < |λ| < 1`. -/
def IsAttractingBasin (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) : Prop :=
  ∃ x₀ ∈ U, f^[p] x₀ = x₀ ∧ 0 < ‖multiplier f^[p] x₀‖ ∧ ‖multiplier f^[p] x₀‖ < 1 ∧
    ∀ z ∈ U, Tendsto (fun n : ℕ => (f^[p])^[n] z) atTop (𝓝 x₀)

/-- README 5.1, the superattracting type: the same with multiplier `0`. -/
def IsSuperattractingBasin (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) :
    Prop :=
  ∃ x₀ ∈ U, f^[p] x₀ = x₀ ∧ multiplier f^[p] x₀ = 0 ∧
    ∀ z ∈ U, Tendsto (fun n : ℕ => (f^[p])^[n] z) atTop (𝓝 x₀)

/-- README 5.1, the parabolic type: all orbits of `f^[p]` in `U` converge to a fixed point of
`f^[p]` in the boundary of `U` with multiplier `1`. -/
def IsParabolicBasin (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) : Prop :=
  ∃ x₀ ∈ frontier U, f^[p] x₀ = x₀ ∧ multiplier f^[p] x₀ = 1 ∧
    ∀ z ∈ U, Tendsto (fun n : ℕ => (f^[p])^[n] z) atTop (𝓝 x₀)

/-- A holomorphic injective coordinate on `U` with image `S` that conjugates `f^[p]` to an
irrational rotation. -/
def IsRotationDomain (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) (S : Set ℂ) :
    Prop :=
  ∃ h : OnePoint ℂ → ℂ, MDifferentiableOn 𝓘(ℂ) 𝓘(ℂ) h U ∧ InjOn h U ∧ h '' U = S ∧
    ∃ t : ℝ, Irrational t ∧
      ∀ z ∈ U, h (f^[p] z) = Complex.exp (2 * Real.pi * Complex.I * t) * h z

/-- README 5.1: a Siegel disc. -/
def IsSiegelDisc (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) : Prop :=
  IsRotationDomain f U p (Metric.ball 0 1)

/-- README 5.1: a Herman ring. -/
def IsHermanRing (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) : Prop :=
  ∃ r : ℝ, 1 < r ∧ IsRotationDomain f U p {w : ℂ | 1 < ‖w‖ ∧ ‖w‖ < r}

/-- README 5.2, the classification of periodic components: one of the five types holds. -/
theorem classification_of_isFatouComponent_of_periodic
    {f : OnePoint ℂ → OnePoint ℂ} (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f)
    (hd : 2 ≤ TauCeti.RiemannSurface.degree f) {U : Set (OnePoint ℂ)}
    (hU : IsFatouComponent f U) {p : ℕ} (hp : 1 ≤ p) (hper : f^[p] '' U = U) :
    IsAttractingBasin f U p ∨ IsSuperattractingBasin f U p ∨ IsParabolicBasin f U p ∨
      IsSiegelDisc f U p ∨ IsHermanRing f U p := by
  sorry

end TauCetiRoadmap.FatouComponentsOfRationalMaps
