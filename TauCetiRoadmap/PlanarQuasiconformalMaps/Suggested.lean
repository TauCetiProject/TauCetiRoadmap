module

public import Mathlib
public import TauCeti.Analysis.Sobolev.WeakDeriv.Basic
public import TauCeti.Analysis.Complex.Wirtinger.Weak
public import TauCeti.Analysis.Quasiregular.Euclidean

/-!
# Planar quasiconformal maps: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions that
those statements need. Two definitions have real bodies: the Beltrami equation for a map with a
locally square integrable weak derivative, and the kernel integral `qcVectorField` of README 5.1.
Every other target, with its API and its Checks, is specified in `README.md` only; in particular
the modulus of path families (README Layer 1), maps of the sphere (Layer 3) and the boundary
theory (Layer 7) have no declarations here.

Quasiconformal maps belong to the TeichmullerGeometry roadmap (§7.4) and are not declarations of
the pinned libraries. `IsQuasiconformalOn` below repeats that definition with the weak derivative
named: a continuous injective map with a locally square integrable weak derivative whose
Wirtinger parts satisfy the Beltrami equation.
-/

@[expose] public section

namespace TauCetiRoadmap.PlanarQuasiconformalMaps

open Set Filter MeasureTheory TopologicalSpace Topology Complex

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

/-! ## Layer 2: uniqueness -/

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

/-! ## Layer 4: Stoilow factorization -/

/-- README 4.2, Stoilow factorization: a quasiregular map of a plane domain is a holomorphic
function of a quasiconformal map. -/
theorem exists_quasiconformal_holomorphic_factorization {K : ℝ} {Ω : Opens ℂ} {g : ℂ → ℂ}
    (hg : TauCeti.IsQuasiregularOn K Ω g) :
    ∃ φ μ h : ℂ → ℂ, IsQuasiconformalOn Ω φ μ ∧ (∀ᵐ z ∂volume.restrict (Ω : Set ℂ),
        ‖μ z‖ ≤ (K - 1) / (K + 1)) ∧ DifferentiableOn ℂ h (φ '' Ω) ∧ EqOn g (h ∘ φ) Ω := by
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

/-! ## Layer 6: Rickman's lemma -/

/-- README 6.2, Rickman's lemma: a homeomorphism that agrees on a compact set with a
quasiconformal map and is quasiconformal off it is quasiconformal, with the same complex
dilatation on the compact set. -/
theorem isQuasiconformalOn_piecewise_of_eqOn_compact {U V : Opens ℂ} {C : Set ℂ}
    (hC : IsCompact C) (hCU : C ⊆ U) (hV : (V : Set ℂ) = (U : Set ℂ) \ C) {φ Φ μ ν : ℂ → ℂ}
    (hφ : IsQuasiconformalOn U φ μ) (hΦc : ContinuousOn Φ U) (hΦi : InjOn Φ U)
    (hΦ : IsQuasiconformalOn V Φ ν) (heq : EqOn Φ φ C) :
    IsQuasiconformalOn U Φ (open scoped Classical in C.piecewise μ ν) := by
  sorry

end TauCetiRoadmap.PlanarQuasiconformalMaps
