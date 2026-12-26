module

public import Mathlib
public import TauCeti.Geometry.Manifold.Instances.OnePoint.Basic
public import TauCeti.Analysis.Complex.RiemannSurface.Degree
public import TauCeti.Analysis.Complex.Wirtinger.Weak
public import TauCeti.Analysis.Sobolev.WeakDeriv.Basic

/-!
# Quasiconformal deformations of rational maps: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions that
those statements need. Every other target, with its API and its Checks, is specified in `README.md`
only.

The definitions of this roadmap's own are the coboundary `coboundary` (README 1.2) and the
polynomial-like maps, filled Julia sets and hybrid equivalences of README 4.1 and 4.3. The other
definitions repeat those of other roadmaps, so that this file imports no roadmap: `fatouSet`,
`juliaSet` and `IsFatouComponent` repeat ArithmeticDynamics §§2.18 and 2.28a for the sphere
`OnePoint ℂ`, and `IsTopologicalDisc` its §2.28b; `multiplier`, `IsRotationDomain` and the five
types `IsAttractingBasin`, `IsSuperattractingBasin`, `IsParabolicBasin`, `IsSiegelDisc` and
`IsHermanRing` repeat FatouComponentsOfRationalMaps §5.1; `IsBeltramiCoefficientOn`,
`SolvesBeltramiOn` and `IsQuasiconformalOn` repeat the Beltrami coefficients and quasiconformal
maps of PlanarQuasiconformalMaps (its Conventions, after TeichmullerGeometry §7.4),
`pullbackCoefficient` its pullback by a holomorphic map (§4.1), and `qcVectorField` its
normalized solution of `∂̄v = μ` (§5.1).

One part of the headline on deformations is not stated on its own here. That the deformed map
`f_μ = φ_μ ∘ f ∘ φ_μ⁻¹` is a rational map of degree `d` (README 3.1) is the conjugation theorem of
PlanarQuasiconformalMaps §4.3 applied to `f`; for `‖μ‖_∞ < 1` it is the case `t = 1` of
`exists_holomorphic_coeff_deformation`. That `t ↦ f_{tμ}` is a holomorphic family (README 3.2) is
`exists_holomorphic_coeff_deformation`, through polynomials `P_t`, `Q_t` whose coefficients are
holomorphic in `t`. The file states the derivative of the family at `t = 0`,
`hasDerivAt_deformation`.

The last theorem, `exists_iterate_image_connectedComponentIn_eq`, is Sullivan's theorem with every
definition unfolded to Mathlib declarations.
-/

@[expose] public section

namespace TauCetiRoadmap.QuasiconformalDeformationsOfRationalMaps

open Set Filter Function Topology MeasureTheory Polynomial
open scoped Manifold

/-! ## Conventions -/

/-- The Fatou set of a self-map of the sphere (ArithmeticDynamics §2.18): the points with an open
neighbourhood on which the iterates are uniformly equicontinuous for the uniformity
`uniformSpaceOfCompactR1` of the compact Hausdorff space `OnePoint ℂ`. -/
def fatouSet (f : OnePoint ℂ → OnePoint ℂ) : Set (OnePoint ℂ) :=
  {x | ∃ N : Set (OnePoint ℂ), IsOpen N ∧ x ∈ N ∧
    @UniformEquicontinuousOn ℕ (OnePoint ℂ) (OnePoint ℂ) uniformSpaceOfCompactR1
      uniformSpaceOfCompactR1 (fun n : ℕ => f^[n]) N}

/-- The Julia set, the complement of the Fatou set (ArithmeticDynamics §2.18). -/
def juliaSet (f : OnePoint ℂ → OnePoint ℂ) : Set (OnePoint ℂ) :=
  (fatouSet f)ᶜ

/-- A Fatou component: a connected component of the Fatou set (ArithmeticDynamics §2.28a). -/
def IsFatouComponent (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) : Prop :=
  ∃ x ∈ fatouSet f, U = connectedComponentIn (fatouSet f) x

/-- A Beltrami coefficient on `Ω`: a measurable function bounded almost everywhere on `Ω` by a
constant less than `1` (PlanarQuasiconformalMaps, Conventions). -/
def IsBeltramiCoefficientOn (Ω : Set ℂ) (μ : ℂ → ℂ) : Prop :=
  AEStronglyMeasurable μ (volume.restrict Ω) ∧
    ∃ k : ℝ, k < 1 ∧ ∀ᵐ z ∂volume.restrict Ω, ‖μ z‖ ≤ k

/-- The Beltrami equation `f_z̄ = μ f_z` on `Ω` for a continuous map with a locally square
integrable weak derivative `D`, whose Wirtinger parts are `(D z 1 ∓ i D z i)/2`
(PlanarQuasiconformalMaps, Conventions; TeichmullerGeometry §7.4). -/
def SolvesBeltramiOn (Ω : TopologicalSpace.Opens ℂ) (f μ : ℂ → ℂ) : Prop :=
  ContinuousOn f Ω ∧
    ∃ D : ℂ → ℂ →L[ℝ] ℂ, TauCeti.HasWeakFDerivOn volume Ω f D ∧
      LocallyIntegrableOn (fun z => ‖D z‖ ^ 2) Ω volume ∧
      ∀ᵐ z ∂volume.restrict (Ω : Set ℂ),
        (D z 1 + Complex.I * D z Complex.I) / 2 = μ z * ((D z 1 - Complex.I * D z Complex.I) / 2)

/-- A quasiconformal map on `Ω` with complex dilatation `μ`: an injective solution of the Beltrami
equation for a Beltrami coefficient `μ` (PlanarQuasiconformalMaps, Conventions). -/
def IsQuasiconformalOn (Ω : TopologicalSpace.Opens ℂ) (f μ : ℂ → ℂ) : Prop :=
  IsBeltramiCoefficientOn Ω μ ∧ InjOn f Ω ∧ SolvesBeltramiOn Ω f μ

/-- The normalized solution `v_μ` of `∂̄v = μ`, the one that vanishes at `0`, `1` and `∞`
(PlanarQuasiconformalMaps §5.1). -/
noncomputable def qcVectorField (μ : ℂ → ℂ) (ζ : ℂ) : ℂ :=
  -(Real.pi : ℂ)⁻¹ * ∫ z : ℂ, μ z * (ζ * (ζ - 1) / (z * (z - 1) * (z - ζ)))

/-- README Conventions: the pullback `f^*μ = (μ ∘ f) · conj(f′)/f′` of a coefficient by a
holomorphic map (PlanarQuasiconformalMaps §4.1). -/
noncomputable def pullbackCoefficient (f μ : ℂ → ℂ) (z : ℂ) : ℂ :=
  μ (f z) * (starRingEnd ℂ (deriv f z) / deriv f z)

/-- README Conventions: a topological disc, an open subset of `ℂ` homeomorphic to the open unit
disc (as in ArithmeticDynamics §2.28b). -/
def IsTopologicalDisc (U : Set ℂ) : Prop :=
  IsOpen U ∧ Nonempty (U ≃ₜ Metric.ball (0 : ℂ) 1)

/-! ## Layer 1: infinitesimal deformations -/

/-- README 1.2: the coboundary `δ_f v = v ∘ f − f′ · v` of a vector field `v` on the plane. -/
noncomputable def coboundary (f v : ℂ → ℂ) (z : ℂ) : ℂ :=
  v (f z) - deriv f z * v z

/-- README 1.3, trivial deformations vanish on the Julia set: for coprime `P`, `Q` with
`max (deg P) (deg Q) ≥ 2` and `g` the self-map of the sphere equal to `P/Q` off the roots of `Q`,
a continuous vector field with zero coboundary along `P/Q` vanishes at every point of `J(g)` in
`ℂ`. -/
theorem apply_eq_zero_of_mem_juliaSet {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {g : OnePoint ℂ → OnePoint ℂ} (hg : Continuous g)
    (hgPQ : ∀ z : ℂ, Q.eval z ≠ 0 → g z = ((P.eval z / Q.eval z : ℂ) : OnePoint ℂ))
    {v : ℂ → ℂ} (hv : Continuous v)
    (h : ∀ z : ℂ, Q.eval z ≠ 0 → coboundary (fun z => P.eval z / Q.eval z) v z = 0)
    {z : ℂ} (hz : (z : OnePoint ℂ) ∈ juliaSet g) :
    v z = 0 := by
  sorry

/-- README 1.3: for coprime `P`, `Q` of degree at least 2, a polynomial vector field of degree at
most 2 with zero coboundary along `P/Q` is zero. -/
theorem eq_zero_of_coboundary_eq_zero {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {a : ℂ[X]} (ha : a.natDegree ≤ 2)
    (h : ∀ z : ℂ, Q.eval z ≠ 0 →
      coboundary (fun z => P.eval z / Q.eval z) (fun z => a.eval z) z = 0) :
    a = 0 := by
  sorry

/-! ## Layer 2: invariant Beltrami coefficients -/

/-- README 2.3, the dimension bound: for any `n > 2d − 2` bounded measurable coefficients `μ_i`
invariant under `P/Q`, there are scalars `c ≠ 0` and a polynomial `a` of degree at most 2 such
that the field `qcVectorField (∑ c_i μ_i) − a`, a continuous solution of `∂̄v = ∑ c_i μ_i`, has zero
coboundary along `P/Q`. When the `μ_i` are linearly independent, `∑ c_i μ_i` is a nonzero element
of the span. -/
theorem exists_trivial_combination {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {n : ℕ} (hn : 2 * max P.natDegree Q.natDegree - 2 < n)
    (μ : Fin n → ℂ → ℂ) (hμm : ∀ i, AEStronglyMeasurable (μ i) volume)
    (hμb : ∀ i, ∃ C : ℝ, ∀ᵐ z ∂volume, ‖μ i z‖ ≤ C)
    (hinv : ∀ i, pullbackCoefficient (fun z => P.eval z / Q.eval z) (μ i) =ᵐ[volume] μ i) :
    ∃ (c : Fin n → ℂ) (a : ℂ[X]), c ≠ 0 ∧ a.natDegree ≤ 2 ∧
      ∀ z : ℂ, Q.eval z ≠ 0 →
        coboundary (fun z => P.eval z / Q.eval z)
          (fun ζ => qcVectorField (fun w => ∑ i, c i * μ i w) ζ - a.eval ζ) z = 0 := by
  sorry

/-! ## Layer 3: quasiconformal deformations -/

/-- README 3.2, holomorphy of the deformations: let `μ` be a bounded measurable coefficient
invariant under `f = P/Q`, of degree `d = max (deg P) (deg Q)`, and `φ t`, for `t` in a set `D`,
the quasiconformal map of the plane with complex dilatation `t μ` fixing `0` and `1`. Near each
interior point `t₀` of `D` there are coprime polynomials `P_t`, `Q_t` with
`max (deg P_t) (deg Q_t) = d`, whose coefficients are holomorphic in `t`, such that
`φ t ∘ f = (P_t/Q_t) ∘ φ t` off the roots of `Q`: the deformed map `f_{tμ}` is `P_t/Q_t`. -/
theorem exists_holomorphic_coeff_deformation {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {μ : ℂ → ℂ} (hμ : AEStronglyMeasurable μ volume)
    {C : ℝ} (hC : ∀ᵐ z ∂volume, ‖μ z‖ ≤ C)
    (hinv : pullbackCoefficient (fun z => P.eval z / Q.eval z) μ =ᵐ[volume] μ) {D : Set ℂ}
    {φ : ℂ → ℂ → ℂ}
    (hφ : ∀ t ∈ D, IsQuasiconformalOn ⊤ (φ t) (fun z => t * μ z) ∧ φ t 0 = 0 ∧ φ t 1 = 1)
    {t₀ : ℂ} (ht₀ : D ∈ 𝓝 t₀) :
    ∃ N ∈ 𝓝 t₀, ∃ p q : ℂ → ℂ[X],
      (∀ i : ℕ, DifferentiableOn ℂ (fun t => (p t).coeff i) N ∧
        DifferentiableOn ℂ (fun t => (q t).coeff i) N) ∧
      ∀ t ∈ N, IsCoprime (p t) (q t) ∧
        max (p t).natDegree (q t).natDegree = max P.natDegree Q.natDegree ∧
        ∀ z : ℂ, Q.eval z ≠ 0 → (q t).eval (φ t z) ≠ 0 ∧
          φ t (P.eval z / Q.eval z) = (p t).eval (φ t z) / (q t).eval (φ t z) := by
  sorry

/-- README 3.2, the derivative of the deformations: let `μ` be a bounded measurable coefficient
invariant under `P/Q`, `φ t` the normalized quasiconformal map with complex dilatation `t μ`, and
`g t` the deformed map, with `g t ∘ φ t = φ t ∘ f` off the roots of `Q`, where `f = P/Q`. At a
point `z₀` that is not a pole, `t ↦ g t z₀` has derivative `v_μ(f(z₀)) − f′(z₀) v_μ(z₀)` at
`t = 0`, where `v_μ` is `qcVectorField μ`. -/
theorem hasDerivAt_deformation {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {μ : ℂ → ℂ} (hμ : AEStronglyMeasurable μ volume)
    {C : ℝ} (hC : ∀ᵐ z ∂volume, ‖μ z‖ ≤ C)
    (hinv : pullbackCoefficient (fun z => P.eval z / Q.eval z) μ =ᵐ[volume] μ)
    {φ g : ℂ → ℂ → ℂ}
    (hφ : ∀ᶠ t in 𝓝 (0 : ℂ),
      IsQuasiconformalOn ⊤ (φ t) (fun z => t * μ z) ∧ φ t 0 = 0 ∧ φ t 1 = 1)
    (hg : ∀ᶠ t in 𝓝 (0 : ℂ),
      ∀ z : ℂ, Q.eval z ≠ 0 → g t (φ t z) = φ t (P.eval z / Q.eval z))
    {z₀ : ℂ} (hz₀ : Q.eval z₀ ≠ 0) :
    HasDerivAt (fun t => g t z₀)
      (coboundary (fun z => P.eval z / Q.eval z) (qcVectorField μ) z₀) 0 := by
  sorry

/-! ## Layer 4: polynomial-like maps and straightening -/

/-- README 4.1: `(g, U, V)` is a polynomial-like map of degree `d`: `U` and `V` are topological
discs, `closure U` is compact and contained in `V`, `g` is holomorphic on `U` and maps `U` into
`V`, the restriction `U → V` is proper, and every `w ∈ V` has exactly `d` preimages in `U` counted
with multiplicity. For `d = 2` this is the quadratic-like map of ArithmeticDynamics §2.28b. -/
def IsPolynomialLike (d : ℕ) (g : ℂ → ℂ) (U V : Set ℂ) : Prop :=
  IsTopologicalDisc U ∧ IsTopologicalDisc V ∧ IsCompact (closure U) ∧ closure U ⊆ V ∧
    DifferentiableOn ℂ g U ∧ ∃ h : MapsTo g U V, IsProperMap (h.restrict g U V) ∧
      ∀ w ∈ V, ∑ᶠ z ∈ U ∩ g ⁻¹' {w}, analyticOrderAt (fun x => g x - w) z = d

/-- README 4.1: the filled Julia set `K(g, U)`, the points whose orbit stays in `U`. -/
def filledJuliaSet (g : ℂ → ℂ) (U : Set ℂ) : Set ℂ :=
  {z | ∀ n : ℕ, g^[n] z ∈ U}

/-- README 4.3: `φ`, with complex dilatation `μ`, is a hybrid equivalence of `(g, U, V)` with
`(g′, U′, V′)` defined on the open set `W`: `K(g, U) ⊆ W ⊆ U`, `K(g′, U′) ⊆ φ(W) ⊆ U′`, `φ` is
quasiconformal on `W`, `μ = 0` almost everywhere on `K(g, U)`, and `φ ∘ g = g′ ∘ φ` on
`W ∩ g⁻¹(W)`. -/
def IsHybridEquivalence (g : ℂ → ℂ) (U : Set ℂ) (g' : ℂ → ℂ) (U' : Set ℂ)
    (W : TopologicalSpace.Opens ℂ) (φ μ : ℂ → ℂ) : Prop :=
  filledJuliaSet g U ⊆ W ∧ (W : Set ℂ) ⊆ U ∧ filledJuliaSet g' U' ⊆ φ '' W ∧ φ '' W ⊆ U' ∧
    IsQuasiconformalOn W φ μ ∧ μ =ᵐ[volume.restrict (filledJuliaSet g U)] 0 ∧
    ∀ z ∈ (W : Set ℂ), g z ∈ (W : Set ℂ) → φ (g z) = g' (φ z)

/-- README 4.4 (a), the straightening theorem of Douady and Hubbard: a polynomial-like map of
degree `d ≥ 2` is hybrid equivalent to a polynomial `P` of degree `d`, regarded as the
polynomial-like map `(P, P⁻¹(D(0, R)), D(0, R))` for some `R`. -/
theorem exists_isHybridEquivalence_polynomial {d : ℕ} (hd : 2 ≤ d) {g : ℂ → ℂ} {U V : Set ℂ}
    (hg : IsPolynomialLike d g U V) :
    ∃ P : ℂ[X], P.natDegree = d ∧ ∃ (R : ℝ) (W : TopologicalSpace.Opens ℂ) (φ μ : ℂ → ℂ),
      IsPolynomialLike d (fun z => P.eval z) ((fun z => P.eval z) ⁻¹' Metric.ball 0 R)
        (Metric.ball 0 R) ∧
      IsHybridEquivalence g U (fun z => P.eval z) ((fun z => P.eval z) ⁻¹' Metric.ball 0 R) W
        φ μ := by
  sorry

/-- README 4.4 (b), uniqueness: if the filled Julia set of a polynomial-like map of degree `d ≥ 2`
is connected, two polynomials hybrid equivalent to it are conjugate by an affine map
`z ↦ a z + b`. -/
theorem exists_affine_conj_of_isHybridEquivalence {d : ℕ} (hd : 2 ≤ d) {g : ℂ → ℂ}
    {U V : Set ℂ} (hg : IsPolynomialLike d g U V) (hK : IsConnected (filledJuliaSet g U))
    {P₁ P₂ : ℂ[X]} {R₁ R₂ : ℝ}
    (hP₁ : IsPolynomialLike d (fun z => P₁.eval z) ((fun z => P₁.eval z) ⁻¹' Metric.ball 0 R₁)
      (Metric.ball 0 R₁))
    (hP₂ : IsPolynomialLike d (fun z => P₂.eval z) ((fun z => P₂.eval z) ⁻¹' Metric.ball 0 R₂)
      (Metric.ball 0 R₂))
    {W₁ W₂ : TopologicalSpace.Opens ℂ} {φ₁ φ₂ μ₁ μ₂ : ℂ → ℂ}
    (h₁ : IsHybridEquivalence g U (fun z => P₁.eval z)
      ((fun z => P₁.eval z) ⁻¹' Metric.ball 0 R₁) W₁ φ₁ μ₁)
    (h₂ : IsHybridEquivalence g U (fun z => P₂.eval z)
      ((fun z => P₂.eval z) ⁻¹' Metric.ball 0 R₂) W₂ φ₂ μ₂) :
    ∃ a b : ℂ, a ≠ 0 ∧ ∀ z : ℂ, P₂.eval (a * z + b) = a * P₁.eval z + b := by
  sorry

/-! ## Layer 5: the structure of the Fatou set -/

/-- The multiplier of a self-map `g` of the sphere at a fixed point `x₀`: its derivative at `x₀`
in the chart of `OnePoint ℂ` at `x₀` (FatouComponentsOfRationalMaps §5.1). -/
noncomputable def multiplier (g : OnePoint ℂ → OnePoint ℂ) (x₀ : OnePoint ℂ) : ℂ :=
  mfderiv 𝓘(ℂ) 𝓘(ℂ) g x₀ (1 : ℂ)

/-- The attracting type (FatouComponentsOfRationalMaps §5.1): all orbits of `f^[p]` in `U`
converge to a fixed point of `f^[p]` in `U` whose multiplier `λ` satisfies `0 < |λ| < 1`. -/
def IsAttractingBasin (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) : Prop :=
  ∃ x₀ ∈ U, f^[p] x₀ = x₀ ∧ 0 < ‖multiplier f^[p] x₀‖ ∧ ‖multiplier f^[p] x₀‖ < 1 ∧
    ∀ z ∈ U, Tendsto (fun n : ℕ => (f^[p])^[n] z) atTop (𝓝 x₀)

/-- The superattracting type (FatouComponentsOfRationalMaps §5.1): the same with multiplier
`0`. -/
def IsSuperattractingBasin (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) :
    Prop :=
  ∃ x₀ ∈ U, f^[p] x₀ = x₀ ∧ multiplier f^[p] x₀ = 0 ∧
    ∀ z ∈ U, Tendsto (fun n : ℕ => (f^[p])^[n] z) atTop (𝓝 x₀)

/-- The parabolic type (FatouComponentsOfRationalMaps §5.1): all orbits of `f^[p]` in `U`
converge to a fixed point of `f^[p]` in the boundary of `U` with multiplier `1`. -/
def IsParabolicBasin (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) : Prop :=
  ∃ x₀ ∈ frontier U, f^[p] x₀ = x₀ ∧ multiplier f^[p] x₀ = 1 ∧
    ∀ z ∈ U, Tendsto (fun n : ℕ => (f^[p])^[n] z) atTop (𝓝 x₀)

/-- A holomorphic injective coordinate on `U` with image `S` that conjugates `f^[p]` to an
irrational rotation (FatouComponentsOfRationalMaps §5.1). -/
def IsRotationDomain (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) (S : Set ℂ) :
    Prop :=
  ∃ h : OnePoint ℂ → ℂ, MDifferentiableOn 𝓘(ℂ) 𝓘(ℂ) h U ∧ InjOn h U ∧ h '' U = S ∧
    ∃ t : ℝ, Irrational t ∧
      ∀ z ∈ U, h (f^[p] z) = Complex.exp (2 * Real.pi * Complex.I * t) * h z

/-- A Siegel disc (FatouComponentsOfRationalMaps §5.1). -/
def IsSiegelDisc (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) : Prop :=
  IsRotationDomain f U p (Metric.ball 0 1)

/-- A Herman ring (FatouComponentsOfRationalMaps §5.1). -/
def IsHermanRing (f : OnePoint ℂ → OnePoint ℂ) (U : Set (OnePoint ℂ)) (p : ℕ) : Prop :=
  ∃ r : ℝ, 1 < r ∧ IsRotationDomain f U p {w : ℂ | 1 < ‖w‖ ∧ ‖w‖ < r}

/-- README 5.1, recognition of triviality: a continuous function on the closure of a bounded
open set that vanishes on its boundary and solves `∂̄v = ∑ c_k (k + 1) conj(z − a)^k` on a
closed disc inside, and `∂̄v = 0` off it, forces all `c_k = 0`. -/
theorem eq_zero_of_hasWeakConjWirtingerDerivOn {U : TopologicalSpace.Opens ℂ}
    (hU : Bornology.IsBounded (U : Set ℂ)) {a : ℂ} {ρ : ℝ} (hρ : 0 < ρ)
    (hB : Metric.closedBall a ρ ⊆ U) {n : ℕ} (c : Fin (n + 1) → ℂ) {v : ℂ → ℂ}
    (hv : ContinuousOn v (closure U)) (hv0 : ∀ z ∈ frontier (U : Set ℂ), v z = 0)
    (hweak : TauCeti.HasWeakConjWirtingerDerivOn volume U v
      ((Metric.closedBall a ρ).indicator fun z =>
        ∑ k : Fin (n + 1), c k * ((k : ℂ) + 1) * starRingEnd ℂ (z - a) ^ (k : ℕ))) :
    c = 0 := by
  sorry

/-- README 5.3, Sullivan's theorem: every Fatou component of a rational map of degree at least 2
is eventually periodic. -/
theorem exists_iterate_image_eq_of_isFatouComponent {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U) :
    ∃ m p : ℕ, 1 ≤ p ∧ f^[m + p] '' U = f^[m] '' U := by
  sorry

/-- README 5.4: Herman rings in more than `2d − 2` different cycles do not exist. Stated for a
family of Herman rings no two of which lie in one cycle. -/
theorem card_le_of_isHermanRing {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f) {n : ℕ}
    (U : Fin n → Set (OnePoint ℂ)) (p : Fin n → ℕ) (hU : ∀ i, IsFatouComponent f (U i))
    (hp : ∀ i, 1 ≤ p i) (hper : ∀ i, f^[p i] '' U i = U i) (hring : ∀ i, IsHermanRing f (U i) (p i))
    (hcycles : ∀ i j, i ≠ j → ∀ k : ℕ, f^[k] '' U i ≠ U j) :
    n ≤ 2 * TauCeti.RiemannSurface.degree f - 2 := by
  sorry

/-- README 5.5, finiteness: a rational map of degree `d ≥ 2` has at most `8d − 8` cycles of
periodic Fatou components. Stated for a family of periodic Fatou components no two of which lie
in one cycle. -/
theorem card_le_of_isFatouComponent {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f) {n : ℕ}
    (U : Fin n → Set (OnePoint ℂ)) (p : Fin n → ℕ) (hU : ∀ i, IsFatouComponent f (U i))
    (hp : ∀ i, 1 ≤ p i) (hper : ∀ i, f^[p i] '' U i = U i)
    (hcycles : ∀ i j, i ≠ j → ∀ k : ℕ, f^[k] '' U i ≠ U j) :
    n ≤ 8 * TauCeti.RiemannSurface.degree f - 8 := by
  sorry

/-- README 5.5, the structure theorem: every Fatou component is mapped by an iterate onto a
periodic component of one of the five types of the classification. -/
theorem exists_iterate_image_periodic_type {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U) :
    ∃ m p : ℕ, 1 ≤ p ∧ f^[p] '' (f^[m] '' U) = f^[m] '' U ∧
      (IsAttractingBasin f (f^[m] '' U) p ∨ IsSuperattractingBasin f (f^[m] '' U) p ∨
        IsParabolicBasin f (f^[m] '' U) p ∨ IsSiegelDisc f (f^[m] '' U) p ∨
        IsHermanRing f (f^[m] '' U) p) := by
  sorry

/-- README 5.5, the plain form of Sullivan's theorem. Let `P`, `Q` be coprime complex polynomials
with `Q ≠ 0` and `max (deg P) (deg Q) ≥ 2`, and `g` the continuous self-map of the sphere
`OnePoint ℂ` equal to `P(z)/Q(z)` off the roots of `Q`. Let `Φ` be the set of points with an open
neighbourhood on which the iterates of `g` are uniformly equicontinuous for the uniformity of the
compact Hausdorff space `OnePoint ℂ`. Then every connected component `C` of `Φ` satisfies
`g^[m + p] '' C = g^[m] '' C` for some `m` and some `p ≥ 1`. -/
theorem exists_iterate_image_connectedComponentIn_eq {P Q : ℂ[X]} (hPQ : IsCoprime P Q)
    (hQ : Q ≠ 0) (hd : 2 ≤ max P.natDegree Q.natDegree) {g : OnePoint ℂ → OnePoint ℂ}
    (hg : Continuous g)
    (hgPQ : ∀ z : ℂ, Q.eval z ≠ 0 → g z = ((P.eval z / Q.eval z : ℂ) : OnePoint ℂ))
    {Φ : Set (OnePoint ℂ)}
    (hΦ : Φ = {x | ∃ N : Set (OnePoint ℂ), IsOpen N ∧ x ∈ N ∧
      @UniformEquicontinuousOn ℕ (OnePoint ℂ) (OnePoint ℂ) uniformSpaceOfCompactR1
        uniformSpaceOfCompactR1 (fun n : ℕ => g^[n]) N})
    {x : OnePoint ℂ} (hx : x ∈ Φ) :
    ∃ m p : ℕ, 1 ≤ p ∧
      g^[m + p] '' connectedComponentIn Φ x = g^[m] '' connectedComponentIn Φ x := by
  sorry

end TauCetiRoadmap.QuasiconformalDeformationsOfRationalMaps
