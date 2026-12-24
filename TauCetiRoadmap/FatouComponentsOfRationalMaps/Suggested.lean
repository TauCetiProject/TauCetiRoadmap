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
appears here only through statements that do not need it. The classification of README 2.1, the
counts of cycles of README 4.6 and the five predicates of README 5.1 are stated with the
multiplier `multiplier g x₀` of a fixed point, the derivative of `g` at `x₀` read in the chart of
`OnePoint ℂ` at `x₀`; a cycle is the orbit of a point of positive minimal period. The count
`2d − 2` of the critical points of a rational map of degree `d ≥ 1` is Tau Ceti's
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two` and is
not stated here.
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

/-- The multiplier of a self-map `g` of the sphere at a fixed point `x₀` (README Conventions): its
derivative at `x₀` in the chart of `OnePoint ℂ` at `x₀` (the same chart is used at the source and
at the target, so the number does not depend on the chart). -/
noncomputable def multiplier (g : OnePoint ℂ → OnePoint ℂ) (x₀ : OnePoint ℂ) : ℂ :=
  mfderiv 𝓘(ℂ) 𝓘(ℂ) g x₀ (1 : ℂ)

/-! ## Layer 0: holomorphic maps between domains of the sphere -/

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

/-! ## Layer 2: iteration on a hyperbolic domain -/

/-- A holomorphic injective coordinate on `U` with image `S` that conjugates `f^[p]` to an
irrational rotation (README 2.1, case (d), and README 5.1). -/
def IsRotationDomain (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) (S : Set ℂ) :
    Prop :=
  ∃ h : OnePoint ℂ → ℂ, MDifferentiableOn 𝓘(ℂ) 𝓘(ℂ) h U ∧ InjOn h U ∧ h '' U = S ∧
    ∃ t : ℝ, Irrational t ∧
      ∀ z ∈ U, h (f^[p] z) = Complex.exp (2 * Real.pi * Complex.I * t) * h z

/-- README 2.1, the classification of holomorphic self-maps of a hyperbolic domain `U` of the
sphere, a domain whose complement has at least three points (Milnor, Theorem 4.3): every orbit
converges to a fixed point of multiplier of modulus less than `1`, locally uniformly on `U`; or
every orbit eventually leaves every compact subset of `U`; or an iterate of `g` is the identity on
`U`; or `g` is an irrational rotation of the disc, the punctured disc or a round annulus in a
holomorphic coordinate on `U`. -/
theorem classification_of_mapsTo_of_three_le_encard_compl {U : Set (OnePoint ℂ)}
    (hUo : IsOpen U) (hUc : IsConnected U) (hU3 : 3 ≤ Uᶜ.encard)
    {g : OnePoint ℂ → OnePoint ℂ} (hg : MDifferentiableOn 𝓘(ℂ) 𝓘(ℂ) g U)
    (hgU : MapsTo g U U) :
    (∃ z₀ ∈ U, g z₀ = z₀ ∧ ‖multiplier g z₀‖ < 1 ∧
      @TendstoLocallyUniformlyOn _ _ _ _ uniformSpaceOfCompactR1 (fun n : ℕ => g^[n])
        (fun _ => z₀) atTop U) ∨
    (∀ z ∈ U, ∀ K ⊆ U, IsCompact K → ∀ᶠ n in atTop, g^[n] z ∉ K) ∨
    (∃ q : ℕ, 1 ≤ q ∧ EqOn g^[q] id U) ∨
    IsRotationDomain g U 1 (Metric.ball 0 1) ∨
    IsRotationDomain g U 1 (Metric.ball 0 1 \ {0}) ∨
    ∃ r : ℝ, 1 < r ∧ IsRotationDomain g U 1 {w : ℂ | 1 < ‖w‖ ∧ ‖w‖ < r} := by
  sorry

/-- README 2.2: if a holomorphic self-map of a hyperbolic domain `U` of the sphere extends
holomorphically to an open set containing the closure of `U` and its orbits eventually leave every
compact subset of `U`, then all orbits converge, locally uniformly on `U`, to one fixed point in
the boundary of `U` (Milnor, Addendum 4.4). -/
theorem exists_fixedPoint_mem_frontier_of_escape {U N : Set (OnePoint ℂ)} (hUo : IsOpen U)
    (hUc : IsConnected U) (hU3 : 3 ≤ Uᶜ.encard) (hN : IsOpen N) (hUN : closure U ⊆ N)
    {g : OnePoint ℂ → OnePoint ℂ} (hg : MDifferentiableOn 𝓘(ℂ) 𝓘(ℂ) g N) (hgU : MapsTo g U U)
    (hesc : ∀ z ∈ U, ∀ K ⊆ U, IsCompact K → ∀ᶠ n in atTop, g^[n] z ∉ K) :
    ∃ z₁ ∈ frontier U, g z₁ = z₁ ∧
      @TendstoLocallyUniformlyOn _ _ _ _ uniformSpaceOfCompactR1 (fun n : ℕ => g^[n])
        (fun _ => z₁) atTop U := by
  sorry

/-- README 2.3, the snail lemma: a path converging to a fixed point that the map shifts along
itself forces the multiplier to be attracting or equal to `1`. -/
theorem norm_deriv_lt_one_or_eq_one_of_path {W : Set ℂ} (hW : IsOpen W) (h0 : (0 : ℂ) ∈ W)
    {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g W) (hg0 : g 0 = 0) {p : ℝ → ℂ}
    (hp : ContinuousOn p (Ici 0)) (hpW : ∀ t, 0 ≤ t → p t ∈ W \ {0})
    (hlim : Tendsto p atTop (𝓝 0)) (hshift : ∀ t, 0 ≤ t → g (p t) = p (t + 1)) :
    ‖deriv g 0‖ < 1 ∨ deriv g 0 = 1 := by
  sorry

/-! ## Layer 3: the components of the Fatou set -/

/-- README 3.1: the image of a Fatou component of a rational map of degree at least 2 is a Fatou
component. -/
theorem isFatouComponent_image {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U) : IsFatouComponent f (f '' U) := by
  sorry

/-- README 3.2: on a wandering Fatou component of a rational map of degree at least 2, every
locally uniform limit of a subsequence of the iterates is a constant in the Julia set. -/
theorem exists_mem_juliaSet_eqOn_of_tendstoLocallyUniformlyOn {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U)
    (hw : ∀ m n : ℕ, f^[m] '' U = f^[n] '' U → m = n) {φ : ℕ → ℕ} (hφ : StrictMono φ)
    {h : OnePoint ℂ → OnePoint ℂ}
    (hlim : @TendstoLocallyUniformlyOn _ _ _ _ uniformSpaceOfCompactR1
      (fun j : ℕ => f^[φ j]) h atTop U) :
    ∃ c ∈ juliaSet f, EqOn h (fun _ => c) U := by
  sorry

/-- README 3.3, Baker's lemma: far enough along the orbit of a wandering component, the
components are simply connected and the map is injective on them. -/
theorem exists_forall_isSimplyConnected_and_injOn {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U)
    (hw : ∀ m n : ℕ, f^[m] '' U = f^[n] '' U → m = n) :
    ∃ N : ℕ, ∀ n, N ≤ n → IsSimplyConnected (f^[n] '' U) ∧ InjOn f (f^[n] '' U) := by
  sorry

/-! ## Layer 4: the local theory at periodic points -/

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

/-- README 4.6: a rational map of degree `d ≥ 2` has at most `2d − 2` cycles that are attracting
or parabolic, that is, whose multiplier has modulus less than `1` or is a root of unity
(Milnor, Lemma 10.4). -/
theorem encard_attracting_or_parabolic_cycles_le {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f) :
    {c : Set (OnePoint ℂ) | ∃ x, 0 < minimalPeriod f x ∧ c = range (fun k : ℕ => f^[k] x) ∧
      (‖multiplier f^[minimalPeriod f x] x‖ < 1 ∨
        ∃ k : ℕ, 0 < k ∧ multiplier f^[minimalPeriod f x] x ^ k = 1)}.encard ≤
      (2 * TauCeti.RiemannSurface.degree f - 2 : ℕ) := by
  sorry

/-- README 4.6: a rational map of degree `d ≥ 2` has at most `4d − 4` indifferent cycles whose
multiplier is not `1` (Milnor, Lemma 10.6). -/
theorem encard_indifferent_cycles_le {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f) :
    {c : Set (OnePoint ℂ) | ∃ x, 0 < minimalPeriod f x ∧ c = range (fun k : ℕ => f^[k] x) ∧
      ‖multiplier f^[minimalPeriod f x] x‖ = 1 ∧ multiplier f^[minimalPeriod f x] x ≠ 1}.encard ≤
      (4 * TauCeti.RiemannSurface.degree f - 4 : ℕ) := by
  sorry

/-- README 4.6: a rational map of degree `d ≥ 2` has at most `6d − 6` cycles that are not
repelling (Milnor, Theorem 10.1 and the discussion after it). -/
theorem encard_nonrepelling_cycles_le {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f) :
    {c : Set (OnePoint ℂ) | ∃ x, 0 < minimalPeriod f x ∧ c = range (fun k : ℕ => f^[k] x) ∧
      ‖multiplier f^[minimalPeriod f x] x‖ ≤ 1}.encard ≤
      (6 * TauCeti.RiemannSurface.degree f - 6 : ℕ) := by
  sorry

/-! ## Layer 5: periodic components -/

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
