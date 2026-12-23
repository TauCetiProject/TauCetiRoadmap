module

public import Mathlib
public import TauCeti.Analysis.Sobolev.WeakDeriv.Basic
public import TauCeti.Analysis.Complex.Wirtinger.Weak
public import TauCeti.Analysis.Quasiregular.Euclidean
public import TauCeti.Analysis.Complex.ChordalDist
public import TauCeti.Topology.JordanCurve.Basic

/-!
# Planar quasiconformal maps: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions that
those statements need, all with real bodies: Beltrami coefficients, the Beltrami equation for a
map with a locally square integrable weak derivative, quasiconformal maps, the line integral and
the modulus of a family of paths on `[0, 1]`, the paths joining two sets through a third,
quadrilaterals, quasisymmetric maps of the line, the Beurling–Ahlfors extension and the kernel
integral `qcVectorField` of README 5.1. Every API item and Check is specified in `README.md` only.

Quasiconformal maps belong to the TeichmullerGeometry roadmap (§7.4) and are not declarations of
the pinned libraries. `IsQuasiconformalOn` below repeats that definition with the weak derivative
named: a continuous injective map with a locally square integrable weak derivative whose
Wirtinger parts satisfy the Beltrami equation.

The following headline theorems of the README are not stated here.

* Grötzsch's inequality (README 1.3) is about the modulus of a ring domain, the extremal length of
  the paths on open intervals whose cluster sets lie in the two complementary components in the
  sphere. Neither the line integral along such paths nor this modulus is in the pinned libraries,
  and `lineIntegral` below covers only paths on `[0, 1]`.
* The statements about maps of the sphere: the normalized solution `φ_μ` as a homeomorphism of
  `OnePoint ℂ` (README 3.2), the factorization of a quasiregular map of the sphere through
  `φ_{μ_g}` and a rational map (README 4.2), and the conjugation of a quasiregular self-map of the
  sphere with an invariant coefficient to a rational map (README 4.3). Quasiconformal and
  quasiregular maps between open subsets of `OnePoint ℂ`, defined chart by chart in README 3.1
  and 4.2, are not in the pinned libraries.

Absolute continuity on lines (README 2.1) is QuasiregularMaps §5.2 applied to a quasiconformal map
and is not restated, and the solution of the Beltrami equation on `ℂ` normalized at `0` and `1` is
`measurable_riemann_mapping` of TeichmullerGeometry §7.4.
-/

@[expose] public section

namespace TauCetiRoadmap.PlanarQuasiconformalMaps

open Set Filter MeasureTheory TopologicalSpace Topology Complex
open scoped ENNReal

/-! ## Conventions -/

/-- A measurable function bounded almost everywhere on `Ω` by a constant less than `1`. -/
def IsBeltramiCoefficientOn (Ω : Set ℂ) (μ : ℂ → ℂ) : Prop :=
  AEStronglyMeasurable μ (volume.restrict Ω) ∧
    ∃ k : ℝ, k < 1 ∧ ∀ᵐ z ∂volume.restrict Ω, ‖μ z‖ ≤ k

/-- The Beltrami equation `f_z̄ = μ f_z` on `Ω` for a continuous map with a locally square
integrable weak derivative `U`; the Wirtinger parts are `(U z 1 ∓ i U z i)/2`
(TeichmullerGeometry §7.4). -/
def SolvesBeltramiOn (Ω : Opens ℂ) (f : ℂ → ℂ) (μ : ℂ → ℂ) : Prop :=
  ContinuousOn f Ω ∧
    ∃ U : ℂ → ℂ →L[ℝ] ℂ, TauCeti.HasWeakFDerivOn volume Ω f U ∧
      LocallyIntegrableOn (fun z => ‖U z‖ ^ 2) Ω volume ∧
      ∀ᵐ z ∂volume.restrict (Ω : Set ℂ),
        (U z 1 + I * U z I) / 2 = μ z * ((U z 1 - I * U z I) / 2)

/-- A quasiconformal map on `Ω` with complex dilatation `μ` (README Conventions). -/
def IsQuasiconformalOn (Ω : Opens ℂ) (f : ℂ → ℂ) (μ : ℂ → ℂ) : Prop :=
  IsBeltramiCoefficientOn Ω μ ∧ InjOn f Ω ∧ SolvesBeltramiOn Ω f μ

/-! ## Layer 1: the modulus of path families -/

/-- README 1.1: the line integral `∫_γ ρ ds` of `ρ : ℂ → [0, ∞]` along a path `γ` on `[0, 1]`, the
Lebesgue–Stieltjes integral of `ρ ∘ γ` over `[0, 1]` against the variation function of `γ`, and
`⊤` when `γ` has unbounded variation on `[0, 1]`. Only the values of `γ` on `[0, 1]` enter: `γ` is
first extended to `ℝ` by its values at `0` and `1`. -/
noncomputable def lineIntegral (γ : ℝ → ℂ) (ρ : ℂ → ℝ≥0∞) : ℝ≥0∞ :=
  let γ' : ℝ → ℂ := fun t => γ (max 0 (min 1 t))
  open scoped Classical in
  if h : LocallyBoundedVariationOn γ' univ then
    ∫⁻ t in Icc (0 : ℝ) 1, ρ (γ' t) ∂(Monotone.stieltjesFunction
      (f := fun t => variationOnFromTo γ' univ 0 t)
      (fun _ _ hab => variationOnFromTo.monotoneOn h (mem_univ 0) (mem_univ _) (mem_univ _)
        hab)).measure
  else ⊤

/-- README 1.1: the modulus of a family `Γ` of paths on `[0, 1]`, the infimum of `∫ ρ² dA` over the
Borel `ρ : ℂ → [0, ∞]` with `∫_γ ρ ds ≥ 1` for every rectifiable `γ ∈ Γ`. -/
noncomputable def pathModulus (Γ : Set (ℝ → ℂ)) : ℝ≥0∞ :=
  ⨅ (ρ : ℂ → ℝ≥0∞) (_ : Measurable ρ) (_ : ∀ γ ∈ Γ, 1 ≤ lineIntegral γ ρ), ∫⁻ z, ρ z ^ 2

/-- README 1.2: the paths that join `α` to `β` through `D`: continuous on `[0, 1]`, starting in
`α`, ending in `β`, and in `D` at every `0 < t < 1`. -/
def joiningPaths (D α β : Set ℂ) : Set (ℝ → ℂ) :=
  {γ | ContinuousOn γ (Icc 0 1) ∧ γ 0 ∈ α ∧ γ 1 ∈ β ∧ ∀ t ∈ Ioo (0 : ℝ) 1, γ t ∈ D}

/-- README 1.2: a quadrilateral `(D; α, β)`, a Jordan domain `D` (a bounded domain whose boundary is
a Jordan curve) with two disjoint closed arcs `α`, `β` of its boundary. -/
def IsQuadrilateral (D α β : Set ℂ) : Prop :=
  IsOpen D ∧ IsConnected D ∧ Bornology.IsBounded D ∧ TauCeti.IsJordanCurve (frontier D) ∧
    α ⊆ frontier D ∧ β ⊆ frontier D ∧ Disjoint α β ∧
    Nonempty (α ≃ₜ unitInterval) ∧ Nonempty (β ≃ₜ unitInterval)

/-- README 1.2, the annulus: the paths joining the two boundary circles of `r < |z| < R` form a
family of modulus `2π / log(R/r)`. -/
theorem pathModulus_joiningPaths_annulus {r R : ℝ} (hr : 0 < r) (hrR : r < R) :
    pathModulus (joiningPaths {z : ℂ | r < ‖z‖ ∧ ‖z‖ < R} (Metric.sphere 0 r)
        (Metric.sphere 0 R)) = ENNReal.ofReal (2 * Real.pi / Real.log (R / r)) := by
  sorry

/-! ## Layer 2: the analytic theory on plane domains -/

/-- README 2.1: a quasiconformal map is differentiable almost everywhere, with positive Jacobian
almost everywhere, and carries null sets to null sets. -/
theorem ae_differentiableAt_det_pos_and_measure_image_null {Ω : Opens ℂ} {f μ : ℂ → ℂ}
    (hf : IsQuasiconformalOn Ω f μ) :
    (∀ᵐ z ∂volume.restrict (Ω : Set ℂ), DifferentiableAt ℝ f z ∧ 0 < (fderiv ℝ f z).det) ∧
      ∀ N ⊆ (Ω : Set ℂ), volume N = 0 → volume (f '' N) = 0 := by
  sorry

/-- README 2.3: two quasiconformal maps with the same complex dilatation differ by a conformal
map. -/
theorem exists_conformal_comp_of_same_dilatation {Ω : Opens ℂ} {f g μ : ℂ → ℂ}
    (hf : IsQuasiconformalOn Ω f μ) (hg : IsQuasiconformalOn Ω g μ) :
    ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (f '' Ω) ∧ InjOn h (f '' Ω) ∧ EqOn g (h ∘ f) Ω := by
  sorry

/-- README 2.3: a solution of the Beltrami equation of a quasiconformal map `f` is a holomorphic
function of `f`. -/
theorem exists_holomorphic_comp_of_solvesBeltramiOn {Ω : Opens ℂ} {f u μ : ℂ → ℂ}
    (hf : IsQuasiconformalOn Ω f μ) (hu : SolvesBeltramiOn Ω u μ) :
    ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (f '' Ω) ∧ EqOn u (h ∘ f) Ω := by
  sorry

/-- README 2.4, the analytic and the geometric definition agree: a continuous injective map of a
plane domain is `K`-quasiconformal, or its complex conjugate is, exactly when it multiplies the
modulus of every quadrilateral whose closure lies in the domain by at most `K`. -/
theorem isQuasiconformalOn_or_conj_iff_pathModulus_le {Ω : Opens ℂ}
    (hΩ : IsConnected (Ω : Set ℂ)) {f : ℂ → ℂ} (hc : ContinuousOn f Ω) (hi : InjOn f Ω) {K : ℝ}
    (hK : 1 ≤ K) :
    ((∃ μ : ℂ → ℂ, IsQuasiconformalOn Ω f μ ∧
        ∀ᵐ z ∂volume.restrict (Ω : Set ℂ), ‖μ z‖ ≤ (K - 1) / (K + 1)) ∨
      ∃ μ : ℂ → ℂ, IsQuasiconformalOn Ω (starRingEnd ℂ ∘ f) μ ∧
        ∀ᵐ z ∂volume.restrict (Ω : Set ℂ), ‖μ z‖ ≤ (K - 1) / (K + 1)) ↔
      ∀ D α β : Set ℂ, IsQuadrilateral D α β → closure D ⊆ Ω →
        pathModulus (joiningPaths (f '' D) (f '' α) (f '' β)) ≤
          ENNReal.ofReal K * pathModulus (joiningPaths D α β) := by
  sorry

/-! ## Layer 3: the sphere and parameters -/

/-- README 3.3, simply connected domains in `ℂ`: for a simply connected proper subdomain `U` of `ℂ`
and a Beltrami coefficient `μ` on `U`, some quasiconformal map of `U` onto the unit disc has
complex dilatation `μ`, and every other one is its composite with a conformal automorphism of the
disc. -/
theorem exists_isQuasiconformalOn_image_eq_ball {U : Opens ℂ} (hU : IsSimplyConnected (U : Set ℂ))
    (hne : (U : Set ℂ) ≠ univ) {μ : ℂ → ℂ} (hμ : IsBeltramiCoefficientOn U μ) :
    ∃ f : ℂ → ℂ, IsQuasiconformalOn U f μ ∧ f '' U = Metric.ball 0 1 ∧
      ∀ g : ℂ → ℂ, IsQuasiconformalOn U g μ → g '' U = Metric.ball 0 1 →
        ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball 0 1) ∧
          BijOn h (Metric.ball 0 1) (Metric.ball 0 1) ∧ EqOn g (h ∘ f) U := by
  sorry

/-- README 3.4, continuity: if Beltrami coefficients `μ n` bounded by a fixed `k < 1` converge
almost everywhere to `ν`, the normalized solutions for `μ n` converge to the normalized solution
for `ν` uniformly in the chordal metric, that is uniformly on the sphere. -/
theorem tendsto_chordalDist_normalized_solution {k : ℝ} (hk : k < 1) {μ : ℕ → ℂ → ℂ}
    {ν : ℂ → ℂ} {φ : ℕ → ℂ → ℂ} {ψ : ℂ → ℂ}
    (hφ : ∀ n, IsQuasiconformalOn ⊤ (φ n) (μ n) ∧ φ n 0 = 0 ∧ φ n 1 = 1)
    (hψ : IsQuasiconformalOn ⊤ ψ ν ∧ ψ 0 = 0 ∧ ψ 1 = 1) (hμk : ∀ n, ∀ᵐ z ∂volume, ‖μ n z‖ ≤ k)
    (hconv : ∀ᵐ z ∂volume, Tendsto (fun n => μ n z) atTop (𝓝 (ν z))) :
    ∀ ε > 0, ∀ᶠ n in atTop, ∀ z : ℂ, Complex.chordalDist (φ n z) (ψ z) < ε := by
  sorry

/-- README 3.4, holomorphic dependence on several parameters: for a holomorphic map `t ↦ μ t` from
an open set of `ℂⁿ` to `L^∞(ℂ)` with `‖μ t‖_∞ ≤ k < 1`, the normalized solutions `φ t` for `μ t`
have values `φ t z` holomorphic in `t`, jointly continuous in `(t, z)`. -/
theorem differentiableOn_and_continuousOn_normalized_solution {n : ℕ} {T : Set (Fin n → ℂ)}
    (hT : IsOpen T) {k : ℝ} (hk : k < 1) {μ : (Fin n → ℂ) → Lp ℂ ∞ (volume : Measure ℂ)}
    (hμ : DifferentiableOn ℂ μ T) (hμk : ∀ t ∈ T, ‖μ t‖ ≤ k) {φ : (Fin n → ℂ) → ℂ → ℂ}
    (hφ : ∀ t ∈ T, IsQuasiconformalOn ⊤ (φ t) (μ t) ∧ φ t 0 = 0 ∧ φ t 1 = 1) :
    (∀ z : ℂ, DifferentiableOn ℂ (fun t => φ t z) T) ∧
      ContinuousOn (fun p : (Fin n → ℂ) × ℂ => φ p.1 p.2) (T ×ˢ univ) := by
  sorry

/-! ## Layer 4: pullbacks and quasiregular maps -/

/-- README 4.2, Stoilow factorization: a `K`-quasiregular map `g` of a plane domain is a
holomorphic function of a `K`-quasiconformal map whose complex dilatation is that of `g`. -/
theorem exists_quasiconformal_holomorphic_factorization {K : ℝ} {Ω : Opens ℂ} {g : ℂ → ℂ}
    (hg : TauCeti.IsQuasiregularOn K Ω g) :
    ∃ φ μ h : ℂ → ℂ, IsQuasiconformalOn Ω φ μ ∧ SolvesBeltramiOn Ω g μ ∧
      (∀ᵐ z ∂volume.restrict (Ω : Set ℂ), ‖μ z‖ ≤ (K - 1) / (K + 1)) ∧
      DifferentiableOn ℂ h (φ '' Ω) ∧ EqOn g (h ∘ φ) Ω := by
  sorry

/-! ## Layer 5: the linearized equation -/

/-- README 5.1: the solution of `∂̄v = μ` that vanishes at `0`, `1` and `∞`. -/
noncomputable def qcVectorField (μ : ℂ → ℂ) (ζ : ℂ) : ℂ :=
  -(Real.pi : ℂ)⁻¹ * ∫ z : ℂ, μ z * (ζ * (ζ - 1) / (z * (z - 1) * (z - ζ)))

/-- README 5.1: `qcVectorField μ` is continuous and solves `∂̄v = μ` weakly on the plane. -/
theorem qcVectorField_continuous_and_hasWeakConjWirtingerDerivOn {μ : ℂ → ℂ}
    (hμ : AEStronglyMeasurable μ volume) {C : ℝ} (hC : ∀ᵐ z ∂volume, ‖μ z‖ ≤ C) :
    Continuous (qcVectorField μ) ∧
      TauCeti.HasWeakConjWirtingerDerivOn volume ⊤ (qcVectorField μ) μ := by
  sorry

/-- README 5.1, uniqueness: a continuous solution of `∂̄v = μ` that vanishes at `0` and `1` and is
`o(|ζ|²)` at infinity is `qcVectorField μ`. -/
theorem eq_qcVectorField {μ v : ℂ → ℂ} (hμ : AEStronglyMeasurable μ volume) {C : ℝ}
    (hC : ∀ᵐ z ∂volume, ‖μ z‖ ≤ C) (hv : Continuous v)
    (hweak : TauCeti.HasWeakConjWirtingerDerivOn volume ⊤ v μ) (h0 : v 0 = 0) (h1 : v 1 = 0)
    (hgrowth : v =o[cocompact ℂ] fun ζ => ζ ^ 2) : v = qcVectorField μ := by
  sorry

/-- README 5.2, the first variation: the normalized solutions for `t • μ` have derivative
`qcVectorField μ` at `t = 0`. -/
theorem hasDerivAt_normalized_solution {μ : ℂ → ℂ} (hμ : AEStronglyMeasurable μ volume)
    {C : ℝ} (hC : ∀ᵐ z ∂volume, ‖μ z‖ ≤ C) {φ : ℂ → ℂ → ℂ}
    (hφ : ∀ᶠ t in 𝓝 (0 : ℂ),
      IsQuasiconformalOn ⊤ (φ t) (fun z => t * μ z) ∧ φ t 0 = 0 ∧ φ t 1 = 1) (ζ : ℂ) :
    HasDerivAt (fun t => φ t ζ) (qcVectorField μ ζ) 0 := by
  sorry

/-! ## Layer 6: removability and gluing -/

/-- README 6.1, sets of σ-finite length are removable: a continuous injective map of an open set
`Ω` that is quasiconformal off a relatively closed countable union `E` of sets of finite
one-dimensional Hausdorff measure is quasiconformal on `Ω`, with the same complex dilatation. -/
theorem isQuasiconformalOn_of_isQuasiconformalOn_diff {Ω V : Opens ℂ} {E : Set ℂ}
    (hEΩ : E ⊆ Ω) (hE : ∃ s : ℕ → Set ℂ, E = (⋃ n, s n) ∧
      ∀ n, Measure.hausdorffMeasure 1 (s n) < ⊤)
    (hV : (V : Set ℂ) = (Ω : Set ℂ) \ E) {f μ : ℂ → ℂ} (hc : ContinuousOn f Ω)
    (hi : InjOn f Ω) (hf : IsQuasiconformalOn V f μ) : IsQuasiconformalOn Ω f μ := by
  sorry

/-- README 6.2, Rickman's lemma: a homeomorphism that agrees on a compact set with a
quasiconformal map and is quasiconformal off it is quasiconformal, with the same complex
dilatation on the compact set. -/
theorem isQuasiconformalOn_piecewise_of_eqOn_compact {U V : Opens ℂ} {C : Set ℂ}
    (hC : IsCompact C) (hCU : C ⊆ U) (hV : (V : Set ℂ) = (U : Set ℂ) \ C) {φ Φ μ ν : ℂ → ℂ}
    (hφ : IsQuasiconformalOn U φ μ) (hΦc : ContinuousOn Φ U) (hΦi : InjOn Φ U)
    (hΦ : IsQuasiconformalOn V Φ ν) (heq : EqOn Φ φ C) :
    IsQuasiconformalOn U Φ (open scoped Classical in C.piecewise μ ν) := by
  sorry

/-! ## Layer 7: boundary behaviour -/

/-- README 7.2: an increasing homeomorphism `h` of `ℝ` is `M`-quasisymmetric when
`1/M ≤ (h(x + t) − h(x)) / (h(x) − h(x − t)) ≤ M` for all `x` and all `t > 0`. -/
def IsQuasisymmetric (M : ℝ) (h : ℝ → ℝ) : Prop :=
  StrictMono h ∧ Continuous h ∧ Function.Surjective h ∧
    ∀ x t : ℝ, 0 < t → h (x + t) - h x ≤ M * (h x - h (x - t)) ∧
      h x - h (x - t) ≤ M * (h (x + t) - h x)

/-- README 7.2: the Beurling–Ahlfors extension `F(x + iy) = ½ ∫₀¹ (h(x + ty) + h(x − ty)) dt +
i ∫₀¹ (h(x + ty) − h(x − ty)) dt` of a map `h : ℝ → ℝ`. -/
noncomputable def beurlingAhlfors (h : ℝ → ℝ) (z : ℂ) : ℂ :=
  (((1 / 2 : ℝ) * ∫ t in (0 : ℝ)..1, (h (z.re + t * z.im) + h (z.re - t * z.im)) : ℝ) : ℂ) +
    ((∫ t in (0 : ℝ)..1, (h (z.re + t * z.im) - h (z.re - t * z.im)) : ℝ) : ℂ) * I

/-- README 7.2, boundary values: there is `M(K)`, tending to `1` as `K → 1`, such that every
`K`-quasiconformal map of the upper half-plane onto itself fixing `∞` extends continuously to the
real line by an `M(K)`-quasisymmetric map. -/
theorem exists_isQuasisymmetric_boundary_values :
    ∃ M : ℝ → ℝ, Tendsto M (𝓝[≥] 1) (𝓝 1) ∧
      ∀ K : ℝ, 1 ≤ K → ∀ f μ : ℂ → ℂ,
        IsQuasiconformalOn ⟨UpperHalfPlane.upperHalfPlaneSet,
          UpperHalfPlane.isOpen_upperHalfPlaneSet⟩ f μ →
        (∀ᵐ z ∂volume.restrict UpperHalfPlane.upperHalfPlaneSet,
          ‖μ z‖ ≤ (K - 1) / (K + 1)) →
        f '' UpperHalfPlane.upperHalfPlaneSet = UpperHalfPlane.upperHalfPlaneSet →
        Tendsto f (cocompact ℂ ⊓ 𝓟 UpperHalfPlane.upperHalfPlaneSet) (cocompact ℂ) →
        ∃ h : ℝ → ℝ, IsQuasisymmetric (M K) h ∧ ∀ x : ℝ,
          Tendsto f (𝓝[UpperHalfPlane.upperHalfPlaneSet] (x : ℂ)) (𝓝 (h x : ℂ)) := by
  sorry

/-- README 7.2, the Beurling–Ahlfors extension: for each `M` there is `k < 1` such that the
extension of every `M`-quasisymmetric `h` is a `C¹` map of the upper half-plane onto itself with
positive Jacobian, quasiconformal with complex dilatation bounded by `k`, and extending
continuously to the real line by `h`. -/
theorem beurlingAhlfors_isQuasiconformalOn (M : ℝ) :
    ∃ k : ℝ, k < 1 ∧ ∀ h : ℝ → ℝ, IsQuasisymmetric M h →
      ContDiffOn ℝ 1 (beurlingAhlfors h) UpperHalfPlane.upperHalfPlaneSet ∧
      (∀ z ∈ UpperHalfPlane.upperHalfPlaneSet, 0 < (fderiv ℝ (beurlingAhlfors h) z).det) ∧
      (∃ μ : ℂ → ℂ, IsQuasiconformalOn ⟨UpperHalfPlane.upperHalfPlaneSet,
          UpperHalfPlane.isOpen_upperHalfPlaneSet⟩ (beurlingAhlfors h) μ ∧
        ∀ᵐ z ∂volume.restrict UpperHalfPlane.upperHalfPlaneSet, ‖μ z‖ ≤ k) ∧
      beurlingAhlfors h '' UpperHalfPlane.upperHalfPlaneSet =
        UpperHalfPlane.upperHalfPlaneSet ∧
      ∀ x : ℝ, Tendsto (beurlingAhlfors h) (𝓝[UpperHalfPlane.upperHalfPlaneSet] (x : ℂ))
        (𝓝 (h x : ℂ)) := by
  sorry

end TauCetiRoadmap.PlanarQuasiconformalMaps
