module

public import Mathlib
public import TauCeti.Analysis.Sobolev.LipschitzDomain.Trace.Frontier
public import TauCeti.Analysis.Sobolev.LipschitzDomain.ContDiff
public import TauCeti.Analysis.PDE.FundamentalSolution.Euclidean.Basic
public import TauCeti.Analysis.PDE.FundamentalSolution.Planar.Basic
public import TauCeti.Analysis.Fredholm.CompactPerturbation
public import TauCeti.Analysis.BoundedVariation.ReducedBoundary.Basic
public import TauCeti.Analysis.InnerProductSpace.Laplacian.Comparison
public import TauCeti.Analysis.PDE.Perron.Barrier
public import TauCeti.Analysis.Sobolev.Circle.Slobodeckij

/-!
# Boundary integral equations and boundary elements: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). The ambient space is `Ambient E = WithLp 2 (ℝ × E)` for a
finite-dimensional real inner product space `E`, the space on which Tau Ceti's Lipschitz domains
and boundary trace live; `ℝ³` is the case `finrank ℝ E = 2`. The surface measure of `Ω` is
`boundaryMeasure Ω`, the `finrank ℝ E`-dimensional Euclidean Hausdorff measure restricted to
`frontier Ω`, and `surfaceMeasure Ω` is the same measure on the subtype `frontier Ω`, used for
`C(frontier Ω, ℝ)`; Layers 2–3 take `CompactSpace (frontier Ω)` as an instance for that carrier,
although it follows from boundedness. Fractional energies are `ℝ≥0∞`-valued. The outer normal
`outerUnitNormal Ω x` is the unique vector with `IsOuterUnitNormalAt Ω x`, and `0` where there is
none; it is a pointwise object, distinct from Tau Ceti's measure-theoretic `TauCeti.outerNormal`
(GeometricMeasureTheory §6.2), with which it agrees almost everywhere on a Lipschitz boundary
(`ae_outerUnitNormal_eq_outerNormal`). The boundary integral operators carry the item's
normalisation: `doubleLayerPotential` on the boundary is the operator `K`, half of Kress's `K`, so
the jump relations read `K φ ∓ φ / 2`.

`IsKernelOperator` is a verbatim copy of SecondKindIntegralEquations, §1.2.

Three declarations carry proofs and are Checks, not targets: `IsC2Domain.isLipschitzDomainWith`,
which closes by one Tau Ceti lemma, and the supporting facts `HHalf.traceL_injective`
(`ker γ ∩ (ker γ)ᗮ = 0`) and `isBounded_exteriorOpens`. The `#check` lines at the end pin the
Mathlib and Tau Ceti declarations named in the README.

Suggested home (README): `TauCeti/NumericalAnalysis/BoundaryElement/`, with Layer 1 under
`TauCeti/Analysis/Sobolev/LipschitzDomain/`; the fundamental solutions consumed are in
`TauCeti/Analysis/PDE/FundamentalSolution/`.
-/

@[expose] public section

noncomputable section

open Filter Topology Set MeasureTheory TopologicalSpace Module TauCeti
open scoped NNReal ENNReal InnerProductSpace RealInnerProductSpace

namespace TauCetiRoadmap.BoundaryIntegralEquationsAndBoundaryElements

/-! ## Conventions -/

/-- The ambient Euclidean space `ℝ × E` of Tau Ceti's Lipschitz domains. -/
abbrev Ambient (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] := WithLp 2 (ℝ × E)

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- The surface measure of `Ω`: the `finrank ℝ E`-dimensional Euclidean Hausdorff measure on
`frontier Ω`, the measure of Tau Ceti's `W1p.frontierTrace`. -/
def boundaryMeasure (Ω : Set (Ambient E)) : Measure (Ambient E) :=
  (μHE[finrank ℝ E] : Measure (Ambient E)).restrict (frontier Ω)

/-- The surface measure on the subtype `frontier Ω`. -/
def surfaceMeasure (Ω : Set (Ambient E)) : Measure (frontier Ω) :=
  (boundaryMeasure Ω).comap Subtype.val

/-- A continuous boundary density, extended by `0` off the boundary. -/
def extendBoundary {Γ : Set (Ambient E)} (φ : C(Γ, ℝ)) : Ambient E → ℝ :=
  Function.extend Subtype.val φ 0

section KernelCopy

variable {𝕜 : Type*} [RCLike 𝕜]

/-- Local copy of SecondKindIntegralEquations §1.2: **integral operator with kernel `k`**:
`A φ x = ∫ k x y * φ y ∂μ` for every continuous `φ` and every `x`. -/
def IsKernelOperator {G : Type*} [TopologicalSpace G] [CompactSpace G] [MeasurableSpace G]
    (μ : Measure G) (k : G → G → 𝕜) (A : C(G, 𝕜) →L[𝕜] C(G, 𝕜)) : Prop :=
  ∀ (φ : C(G, 𝕜)) (x : G), A φ x = ∫ y, k x y * φ y ∂μ

end KernelCopy

/-- `n` is an **outer unit normal** of `Ω` at `x` (README 2.1): unit length, `x - t n ∈ Ω` and
`x + t n ∉ closure Ω` for small `t > 0`, and `n` is orthogonal to the boundary at `x` in the sense
that `⟪n, y - x⟫ / ‖y - x‖ → 0` as `y → x` along the boundary. -/
def IsOuterUnitNormalAt (Ω : Set (Ambient E)) (x n : Ambient E) : Prop :=
  ‖n‖ = 1 ∧ (∀ᶠ t in 𝓝[>] (0 : ℝ), x - t • n ∈ Ω ∧ x + t • n ∉ closure Ω) ∧
    Tendsto (fun y ↦ ⟪n, y - x⟫ / ‖y - x‖) (𝓝[frontier Ω \ {x}] x) (𝓝 0)

open Classical in
/-- The outer unit normal, `0` where none exists. -/
def outerUnitNormal (Ω : Set (Ambient E)) (x : Ambient E) : Ambient E :=
  if h : ∃ n, IsOuterUnitNormalAt Ω x n then h.choose else 0

/-! ## Layer 1: the spaces `H^{±1/2}(Γ)` and the trace onto `H^{1/2}` -/

section Spaces

variable {X : Type*} [PseudoEMetricSpace X] [MeasurableSpace X]

/-- **Slobodeckij energy** of order `s` on a `k`-dimensional surface (README 1.1):
`∬ |g x - g y|² / |x - y|^(k + 2 s) dσ dσ`, in `ℝ≥0∞`. -/
def slobodeckijEnergy (σ : Measure X) (k : ℕ) (s : ℝ) (g : X → ℝ) : ℝ≥0∞ :=
  ∫⁻ x, ∫⁻ y, ‖g x - g y‖ₑ ^ 2 / edist x y ^ ((k : ℝ) + 2 * s) ∂σ ∂σ

/-- The squared Slobodeckij norm `‖g‖²_{L²} + energy` (README 1.1). -/
def slobodeckijNormSq (σ : Measure X) (k : ℕ) (s : ℝ) (g : X → ℝ) : ℝ≥0∞ :=
  ∫⁻ x, ‖g x‖ₑ ^ 2 ∂σ + slobodeckijEnergy σ k s g

/-- The boundary Sobolev space `H^s(Γ)`, `0 < s < 1`, as the square-integrable classes of finite
energy (README 1.1). -/
def boundarySobolev (σ : Measure X) (k : ℕ) (s : ℝ) : Set (Lp ℝ 2 σ) :=
  {g | slobodeckijEnergy σ k s g ≠ ⊤}

/-- The squared dual norm of order `-s` of a density (README 1.1):
`sup_g |∫ φ g dσ|² / ‖g‖²_{H^s}` over square-integrable `g`, in `ℝ≥0∞`. -/
def boundaryDualNormSq (σ : Measure X) (k : ℕ) (s : ℝ) (φ : X → ℝ) : ℝ≥0∞ :=
  ⨆ g : Lp ℝ 2 σ, ‖∫ x, φ x * g x ∂σ‖ₑ ^ 2 / slobodeckijNormSq σ k s g

end Spaces

section Trace

variable {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E)))

/-- The orthogonal complement of the kernel of the trace in `H¹(Ω)` (README 1.2). -/
def traceSpace : Submodule ℝ (W1p volume Ω 2) :=
  (LinearMap.ker (W1p.frontierTrace (p := 2) (by norm_num) hΩ hb).toLinearMap)ᗮ

/-- **The trace space `H^{1/2}(Γ)`** (README 1.2): the complement of `H¹₀(Ω)` in `H¹(Ω)`, with
the quotient norm. -/
def HHalf : Type _ := ↥(traceSpace hΩ hb)

instance : NormedAddCommGroup (HHalf hΩ hb) :=
  inferInstanceAs (NormedAddCommGroup ↥(traceSpace hΩ hb))

instance : InnerProductSpace ℝ (HHalf hΩ hb) :=
  inferInstanceAs (InnerProductSpace ℝ ↥(traceSpace hΩ hb))

instance : CompleteSpace (HHalf hΩ hb) :=
  (Submodule.isClosed_orthogonal _).completeSpace_coe

/-- The inclusion of the trace space into `H¹(Ω)`: the minimal-norm lifting. -/
def HHalf.subtypeL : HHalf hΩ hb →L[ℝ] W1p volume Ω 2 := (traceSpace hΩ hb).subtypeL

/-- **The space `H^{-1/2}(Γ)`** (README 1.2): the dual of the trace space. -/
abbrev HMinusHalf := StrongDual ℝ (HHalf hΩ hb)

/-- The trace of an element of the trace space, a square-integrable function on `Γ`. -/
def HHalf.traceL : HHalf hΩ hb →L[ℝ] Lp ℝ 2 (boundaryMeasure (Ω : Set (Ambient E))) :=
  (W1p.frontierTrace (p := 2) (by norm_num) hΩ hb).comp (HHalf.subtypeL hΩ hb)

/-- A square-integrable density as an element of `H^{-1/2}(Γ)`: `v ↦ ∫ φ γ v dσ` (README 1.2). -/
def ofL2 : Lp ℝ 2 (boundaryMeasure (Ω : Set (Ambient E))) →L[ℝ] HMinusHalf hΩ hb :=
  (ContinuousLinearMap.compL ℝ (HHalf hΩ hb) (Lp ℝ 2 (boundaryMeasure (Ω : Set (Ambient E))))
    ℝ).flip
    (HHalf.traceL hΩ hb) ∘L innerSL ℝ

/-- **The weak conormal derivative** of `u ∈ H¹(Ω)` (README 1.4): `v ↦ ∫_Ω ∇u · ∇(lift v)`,
where `lift v` is the minimal-norm lifting. It is the Neumann trace when `u` is harmonic. -/
def conormalDerivative (u : W1p volume Ω 2) : HMinusHalf hΩ hb :=
  (innerSL ℝ (W1p.gradient u)).comp (W1p.gradient.comp (HHalf.subtypeL hΩ hb))

/-- The trace is injective on the trace space: `ker γ ∩ (ker γ)ᗮ = 0`. -/
theorem HHalf.traceL_injective : Function.Injective (HHalf.traceL hΩ hb) := by
  refine (injective_iff_map_eq_zero _).2 fun v hv => ?_
  let w : traceSpace hΩ hb := v
  have h1 : (w : W1p volume Ω 2) ∈
      LinearMap.ker (W1p.frontierTrace (p := 2) (by norm_num) hΩ hb).toLinearMap := hv
  have h3 := Submodule.inner_right_of_mem_orthogonal h1 w.2
  exact (Subtype.ext (inner_self_eq_zero.1 h3) : w = 0)

/-- **The trace is onto `H^{1/2}(Γ)`** (README 1.3; Sauter–Schwab Thm 2.6.8 and Thm 2.6.11,
Ern–Guermond Thm 3.10): (i) the range of the trace on `H¹(Ω)` is the Slobodeckij space of order
`1/2`; (ii) the energy of a trace is bounded by the `H¹` norm; (iii) every finite-energy
function has a lifting with norm bounded by its Slobodeckij norm. -/
theorem range_frontierTrace_eq_boundarySobolev :
    Set.range (W1p.frontierTrace (p := 2) (by norm_num) hΩ hb) =
        boundarySobolev (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E) (1 / 2) ∧
      (∃ C : ℝ≥0, ∀ u : W1p volume Ω 2,
        slobodeckijEnergy (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E) (1 / 2)
            (W1p.frontierTrace (p := 2) (by norm_num) hΩ hb u) ≤
          C * ENNReal.ofReal (‖u‖ ^ 2)) ∧
      ∃ C : ℝ≥0, ∀ g ∈ boundarySobolev (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E)
          (1 / 2), ∃ u : W1p volume Ω 2,
        W1p.frontierTrace (p := 2) (by norm_num) hΩ hb u = g ∧
          ENNReal.ofReal (‖u‖ ^ 2) ≤
            C * slobodeckijNormSq (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E)
              (1 / 2) g := by
  sorry

/-- **Norm equivalence** (README 1.3; Sauter–Schwab Prop 2.4.2 and Thm 2.6.11): on the trace
space, the quotient norm and the Slobodeckij norm of the trace are equivalent. -/
theorem exists_norm_sq_equiv_slobodeckijNormSq :
    ∃ c C : ℝ≥0, 0 < c ∧ ∀ v : HHalf hΩ hb,
      c * slobodeckijNormSq (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E) (1 / 2)
          (HHalf.traceL hΩ hb v) ≤ ENNReal.ofReal (‖v‖ ^ 2) ∧
        ENNReal.ofReal (‖v‖ ^ 2) ≤
          C * slobodeckijNormSq (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E) (1 / 2)
            (HHalf.traceL hΩ hb v) := by
  sorry

/-- **The Gelfand triple** `H^{1/2}(Γ) ⊂ L²(Γ) ⊂ H^{-1/2}(Γ)` (README 1.3; Sauter–Schwab
Prop 2.5.2): the embedding of `L²(Γ)` into `H^{-1/2}(Γ)` is injective with dense range. -/
theorem injective_ofL2_and_denseRange :
    Function.Injective (ofL2 hΩ hb) ∧ DenseRange (ofL2 hΩ hb) := by
  sorry

include hΩ hb in
/-- **The outer normal of a Lipschitz domain exists almost everywhere** (README 1.4;
Sauter–Schwab Thm 2.7.1). -/
theorem ae_isOuterUnitNormalAt :
    ∀ᵐ x ∂boundaryMeasure (Ω : Set (Ambient E)),
      IsOuterUnitNormalAt (Ω : Set (Ambient E)) x (outerUnitNormal Ω x) := by
  sorry

include hΩ hb in
/-- **Agreement with the measure-theoretic normal** (README 1.4; GeometricMeasureTheory §6.2): on a
bounded Lipschitz domain the pointwise outer unit normal equals Tau Ceti's measure-theoretic outer
normal of the domain, taken in the whole space, at almost every boundary point. -/
theorem ae_outerUnitNormal_eq_outerNormal :
    ∀ᵐ x ∂boundaryMeasure (Ω : Set (Ambient E)),
      outerUnitNormal Ω x = TauCeti.outerNormal volume ⊤ (Ω : Set (Ambient E)) x := by
  sorry

/-- **Green's formula for the conormal derivative** (README 1.4; Sauter–Schwab Def 2.7.6 and
Thm 2.7.7): for a `C²` function `U`, harmonic on `Ω`, whose restriction is `u ∈ H¹(Ω)`, the weak
conormal derivative is `v ↦ ∫ ⟪∇U, ν⟫ γ v dσ`. -/
theorem conormalDerivative_eq_integral {U : Ambient E → ℝ} (hU : ContDiff ℝ 2 U)
    (hUh : InnerProductSpace.HarmonicOnNhd U Ω) (u : W1p volume Ω 2)
    (hu : (W1p.value u : Ambient E → ℝ) =ᵐ[volume.restrict (Ω : Set (Ambient E))] U)
    (v : HHalf hΩ hb) :
    conormalDerivative hΩ hb u v = ∫ x, ⟪gradient U x, outerUnitNormal Ω x⟫ *
      HHalf.traceL hΩ hb v x ∂boundaryMeasure (Ω : Set (Ambient E)) := by
  sorry

end Trace

/-! ## Layer 2: layer potentials on `C²` boundaries -/

section Potentials

/-- **`C²` domain** (README 2.1; Kress §2.5): open, and at every boundary point the domain is,
after a rigid motion, the region above the graph of a `C²` function with a horizontal tangent
plane at the centre, in a normal cylinder. -/
def IsC2Domain (Ω : Set (Ambient E)) : Prop :=
  IsOpen Ω ∧ ∀ x ∈ frontier Ω, ∃ (e : Ambient E ≃ᵃⁱ[ℝ] Ambient E) (φ : E → ℝ) (a b : ℝ),
    e x = 0 ∧ 0 < a ∧ 0 < b ∧ φ 0 = 0 ∧ ContDiff ℝ 2 φ ∧ fderiv ℝ φ 0 = 0 ∧
      ∀ z ∈ normalCylinder a b, (e.symm z ∈ Ω ↔ φ z.snd < z.fst)

/-- The area of the unit sphere for `m = 2, 3`: `2π` if `finrank ℝ E = 1`, `4π` otherwise. -/
def sphereConst (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] : ℝ :=
  if finrank ℝ E = 1 then 2 * Real.pi else 4 * Real.pi

/-- **The fundamental solution of the Laplace equation** for `m = 2, 3` (README 2.2; Kress Thm 6.2):
`-(2π)⁻¹ log ‖z‖` in the plane and `(4π ‖z‖)⁻¹` in space. -/
def laplaceKernel (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (z : Ambient E) :
    ℝ :=
  if finrank ℝ E = 1 then -(2 * Real.pi)⁻¹ * Real.log ‖z‖ else (4 * Real.pi * ‖z‖)⁻¹

/-- The double-layer kernel `∂Φ(x, y) / ∂ν(y) = ⟪ν y, x - y⟫ / (ω_m ‖x - y‖^m)`. -/
def doubleLayerKernel (ν : Ambient E → Ambient E) (x y : Ambient E) : ℝ :=
  ⟪ν y, x - y⟫ / (sphereConst E * ‖x - y‖ ^ (finrank ℝ E + 1))

/-- **Single-layer potential** `S φ x = ∫ Φ(x - y) φ y dσ(y)` (README 2.2). -/
def singleLayerPotential (σ : Measure (Ambient E)) (φ : Ambient E → ℝ) (x : Ambient E) : ℝ :=
  ∫ y, laplaceKernel E (x - y) * φ y ∂σ

/-- **Double-layer potential** `D φ x = ∫ ∂Φ(x, y)/∂ν(y) φ y dσ(y)` (README 2.2). At a boundary
point of a `C²` boundary it is the boundary operator `K`. -/
def doubleLayerPotential (σ : Measure (Ambient E)) (ν : Ambient E → Ambient E)
    (φ : Ambient E → ℝ) (x : Ambient E) : ℝ :=
  ∫ y, doubleLayerKernel ν x y * φ y ∂σ

/-- The adjoint boundary operator `K' φ x = ∫ ∂Φ(x, y)/∂ν(x) φ y dσ(y)` (README 2.2). -/
def adjointDoubleLayer (σ : Measure (Ambient E)) (ν : Ambient E → Ambient E)
    (φ : Ambient E → ℝ) (x : Ambient E) : ℝ :=
  ∫ y, doubleLayerKernel ν y x * φ y ∂σ

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
/-- **`C²` domains are Lipschitz** (README 2.1), with every positive constant, by Tau Ceti's
`isLipschitzDomainWith_of_contDiffAt_fderiv_eq_zero`. -/
theorem IsC2Domain.isLipschitzDomainWith {Ω : Set (Ambient E)} (hΩ : IsC2Domain Ω) {L : ℝ≥0}
    (hL : 0 < L) : Ω.IsLipschitzDomainWith L := by
  refine TauCeti.isLipschitzDomainWith_of_contDiffAt_fderiv_eq_zero hΩ.1 hL fun x hx ↦ ?_
  obtain ⟨e, φ, a, b, hex, ha, hb, hφ0, hφ, hdφ, hgraph⟩ := hΩ.2 x hx
  exact ⟨e, φ, a, b, hex, ha, hb, hφ0, (hφ.of_le (by norm_num)).contDiffAt, hdφ, hgraph⟩

variable {Ω : Set (Ambient E)}

/-- **The outer normal** of a `C²` domain (README 2.1; Kress §2.5): at every boundary point it is
the unique outer unit normal, and it is continuous on the boundary. -/
theorem IsC2Domain.isOuterUnitNormalAt (hΩ : IsC2Domain Ω) :
    (∀ x ∈ frontier Ω, IsOuterUnitNormalAt Ω x (outerUnitNormal Ω x) ∧
      ∀ n, IsOuterUnitNormalAt Ω x n → n = outerUnitNormal Ω x) ∧
      ContinuousOn (outerUnitNormal Ω) (frontier Ω) := by
  sorry

/-- **Kress Lemma 6.16** (README 2.1): on a bounded `C²` boundary
`|⟪ν x, x - y⟫| ≤ L ‖x - y‖²` and `‖ν x - ν y‖ ≤ L ‖x - y‖`. -/
theorem exists_abs_inner_outerUnitNormal_le (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω) :
    ∃ L : ℝ, ∀ x ∈ frontier Ω, ∀ y ∈ frontier Ω,
      |⟪outerUnitNormal Ω x, x - y⟫| ≤ L * ‖x - y‖ ^ 2 ∧
        ‖outerUnitNormal Ω x - outerUnitNormal Ω y‖ ≤ L * ‖x - y‖ := by
  sorry

/-- **Weakly singular surface kernels are compact** (README 2.3; Kress Thm 2.30): a kernel
continuous off the diagonal of the boundary with `|k x y| ≤ M ‖x - y‖^(α - d)`, `0 < α ≤ d`,
`d = finrank ℝ E`, defines a compact integral operator on `C(Γ)`. -/
theorem exists_isKernelOperator_isCompactOperator_of_weaklySingular (hΩ : IsC2Domain Ω)
    (hb : Bornology.IsBounded Ω) [CompactSpace (frontier Ω)] (k : frontier Ω → frontier Ω → ℝ)
    (hk : ContinuousOn (Function.uncurry k) {p | p.1 ≠ p.2}) {M α : ℝ} (hα : 0 < α)
    (hαd : α ≤ finrank ℝ E)
    (hkM : ∀ x y, x ≠ y → |k x y| ≤ M * ‖(x : Ambient E) - y‖ ^ (α - finrank ℝ E)) :
    ∃ A : C(frontier Ω, ℝ) →L[ℝ] C(frontier Ω, ℝ),
      IsKernelOperator (surfaceMeasure Ω) k A ∧ IsCompactOperator A := by
  sorry

/-- **The fundamental solution is harmonic** off the origin (README 2.2; Kress Thm 6.2), for
`m = 2, 3`. -/
theorem harmonicOnNhd_laplaceKernel (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) :
    InnerProductSpace.HarmonicOnNhd (laplaceKernel E) {0}ᶜ := by
  sorry

/-- **Layer potentials are harmonic** off the boundary (README 2.2; Kress Def 6.14 and the remark
after it), and **the single-layer potential is continuous** on the whole space (Kress Thm 6.15). -/
theorem harmonicOnNhd_layerPotentials (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) [CompactSpace (frontier Ω)]
    (φ : C(frontier Ω, ℝ)) :
    InnerProductSpace.HarmonicOnNhd (singleLayerPotential (boundaryMeasure Ω) (extendBoundary φ))
        (frontier Ω)ᶜ ∧
      InnerProductSpace.HarmonicOnNhd
        (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ))
        (frontier Ω)ᶜ ∧
      Continuous (singleLayerPotential (boundaryMeasure Ω) (extendBoundary φ)) := by
  sorry

/-- **The jump of the double-layer potential** (README 2.4; Kress Thm 6.18): its limits from
inside and outside at a boundary point are `K φ x - φ x / 2` and `K φ x + φ x / 2`. -/
theorem tendsto_doubleLayerPotential (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) [CompactSpace (frontier Ω)]
    (φ : C(frontier Ω, ℝ)) (x : frontier Ω) :
    Tendsto (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ))
        (𝓝[Ω] (x : Ambient E))
        (𝓝 (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ) x -
          φ x / 2)) ∧
      Tendsto (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ))
        (𝓝[(closure Ω)ᶜ] (x : Ambient E))
        (𝓝 (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ) x +
          φ x / 2)) := by
  sorry

/-- **The jump of the normal derivative of the single-layer potential** (README 2.4; Kress
Thm 6.19): the normal derivatives from inside and outside tend to `K' φ x + φ x / 2` and
`K' φ x - φ x / 2`. -/
theorem tendsto_normalDerivative_singleLayerPotential (hΩ : IsC2Domain Ω)
    (hb : Bornology.IsBounded Ω) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2)
    [CompactSpace (frontier Ω)] (φ : C(frontier Ω, ℝ)) (x : frontier Ω) :
    Tendsto (fun h : ℝ ↦ ⟪outerUnitNormal Ω x, gradient
          (singleLayerPotential (boundaryMeasure Ω) (extendBoundary φ))
          (x - h • outerUnitNormal Ω x)⟫) (𝓝[>] 0)
        (𝓝 (adjointDoubleLayer (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ) x +
          φ x / 2)) ∧
      Tendsto (fun h : ℝ ↦ ⟪outerUnitNormal Ω x, gradient
          (singleLayerPotential (boundaryMeasure Ω) (extendBoundary φ))
          (x + h • outerUnitNormal Ω x)⟫) (𝓝[>] 0)
        (𝓝 (adjointDoubleLayer (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ) x -
          φ x / 2)) := by
  sorry

/-- **The normal derivative of the double-layer potential has no jump** (README 2.4; Kress
Thm 6.20). -/
theorem tendsto_normalDerivative_doubleLayerPotential_sub (hΩ : IsC2Domain Ω)
    (hb : Bornology.IsBounded Ω) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2)
    [CompactSpace (frontier Ω)] (φ : C(frontier Ω, ℝ)) (x : frontier Ω) :
    Tendsto (fun h : ℝ ↦ ⟪outerUnitNormal Ω x,
        gradient (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ))
            (x + h • outerUnitNormal Ω x) -
          gradient (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ))
            (x - h • outerUnitNormal Ω x)⟫) (𝓝[>] 0) (𝓝 0) := by
  sorry

/-- **Gauss's integral** (README 2.4; Kress Example 6.17): `∫ ∂Φ(x, y)/∂ν(y) dσ(y)` is `-1`
inside, `-1/2` on the boundary and `0` outside. -/
theorem integral_doubleLayerKernel (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) :
    (∀ x ∈ Ω, ∫ y, doubleLayerKernel (outerUnitNormal Ω) x y ∂boundaryMeasure Ω = -1) ∧
      (∀ x ∈ frontier Ω,
        ∫ y, doubleLayerKernel (outerUnitNormal Ω) x y ∂boundaryMeasure Ω = -1 / 2) ∧
      ∀ x ∉ closure Ω, ∫ y, doubleLayerKernel (outerUnitNormal Ω) x y ∂boundaryMeasure Ω = 0 := by
  sorry

/-- **`K` and `K'` are compact and adjoint** (README 2.4; Kress Thm 2.30, Lemma 6.16 and
(6.35)–(6.36)): both boundary operators are compact integral operators on `C(Γ)`, adjoint for
`⟨φ, ψ⟩ = ∫ φ ψ dσ`. -/
theorem exists_boundaryOperators (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) [CompactSpace (frontier Ω)] :
    ∃ A B : C(frontier Ω, ℝ) →L[ℝ] C(frontier Ω, ℝ),
      IsKernelOperator (surfaceMeasure Ω)
          (fun x y ↦ doubleLayerKernel (outerUnitNormal Ω) x y) A ∧
        IsKernelOperator (surfaceMeasure Ω)
          (fun x y ↦ doubleLayerKernel (outerUnitNormal Ω) y x) B ∧
        IsCompactOperator A ∧ IsCompactOperator B ∧
        ∀ φ ψ, ∫ x, A φ x * ψ x ∂surfaceMeasure Ω = ∫ x, φ x * B ψ x ∂surfaceMeasure Ω := by
  sorry

/-- **The surface estimate** (README 2.5): for `0 < α ≤ d`, with `d = finrank ℝ E` the dimension
of the boundary, the integral of `|x - y| ^ (α - d)` over the boundary points within distance `r`
of any point `x` is at most `C r ^ α`. -/
theorem lintegral_rpow_le_of_isC2Domain (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {α : ℝ} (hα : 0 < α)
    (hαd : α ≤ finrank ℝ E) :
    ∃ C : ℝ, ∀ (x : Ambient E) (r : ℝ), 0 < r →
      ∫⁻ y in Metric.ball x r, ENNReal.ofReal (‖x - y‖ ^ (α - finrank ℝ E)) ∂boundaryMeasure Ω ≤
        ENNReal.ofReal (C * r ^ α) := by
  sorry

/-- **Green's representation** (README 2.5; Kress, Chapter 6): a function harmonic in `Ω`,
continuous on its closure, whose normal derivative along the inner normals converges uniformly to
`g` is `S g - D u` in `Ω`, and `S g - D u` vanishes outside the closure. -/
theorem eq_singleLayerPotential_sub_doubleLayerPotential (hΩ : IsC2Domain Ω)
    (hb : Bornology.IsBounded Ω) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2)
    [CompactSpace (frontier Ω)] {u : Ambient E → ℝ} (hu : InnerProductSpace.HarmonicOnNhd u Ω)
    (huc : ContinuousOn u (closure Ω)) (g : C(frontier Ω, ℝ))
    (hg : TendstoUniformly (fun (h : ℝ) (x : frontier Ω) ↦
      ⟪outerUnitNormal Ω x, gradient u (x - h • outerUnitNormal Ω x)⟫) g (𝓝[>] 0)) :
    (∀ x ∈ Ω, u x = singleLayerPotential (boundaryMeasure Ω) (extendBoundary g) x -
      doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) u x) ∧
      ∀ x ∉ closure Ω, singleLayerPotential (boundaryMeasure Ω) (extendBoundary g) x -
        doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) u x = 0 := by
  sorry

/-- **Uniform jump of the double layer** (README 2.5; Kress, Theorem 6.18), with the continuous
extensions of its restrictions to both closed sides. -/
theorem tendstoUniformly_doubleLayerPotential (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) [CompactSpace (frontier Ω)]
    (φ : C(frontier Ω, ℝ)) :
    TendstoUniformly (fun (h : ℝ) (x : frontier Ω) ↦ doubleLayerPotential (boundaryMeasure Ω)
        (outerUnitNormal Ω) (extendBoundary φ) (x - h • outerUnitNormal Ω x))
      (fun x ↦ doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ) x -
        φ x / 2) (𝓝[>] 0) ∧
      TendstoUniformly (fun (h : ℝ) (x : frontier Ω) ↦ doubleLayerPotential (boundaryMeasure Ω)
          (outerUnitNormal Ω) (extendBoundary φ) (x + h • outerUnitNormal Ω x))
        (fun x ↦ doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ)
          x + φ x / 2) (𝓝[>] 0) ∧
      (∃ G : Ambient E → ℝ, ContinuousOn G (closure Ω) ∧
        EqOn G (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ))
          Ω) ∧
      ∃ G : Ambient E → ℝ, ContinuousOn G (closure (closure Ω)ᶜ) ∧
        EqOn G (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ))
          (closure Ω)ᶜ := by
  sorry

/-- **Uniform jump of the normal derivative of the single layer** (README 2.5; Kress,
Theorem 6.19). -/
theorem tendstoUniformly_normalDerivative_singleLayerPotential (hΩ : IsC2Domain Ω)
    (hb : Bornology.IsBounded Ω) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2)
    [CompactSpace (frontier Ω)] (φ : C(frontier Ω, ℝ)) :
    TendstoUniformly (fun (h : ℝ) (x : frontier Ω) ↦ ⟪outerUnitNormal Ω x,
        gradient (singleLayerPotential (boundaryMeasure Ω) (extendBoundary φ))
          (x - h • outerUnitNormal Ω x)⟫)
      (fun x ↦ adjointDoubleLayer (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ) x +
        φ x / 2) (𝓝[>] 0) ∧
      TendstoUniformly (fun (h : ℝ) (x : frontier Ω) ↦ ⟪outerUnitNormal Ω x,
          gradient (singleLayerPotential (boundaryMeasure Ω) (extendBoundary φ))
            (x + h • outerUnitNormal Ω x)⟫)
        (fun x ↦ adjointDoubleLayer (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ) x -
          φ x / 2) (𝓝[>] 0) := by
  sorry

/-- **The normal derivative of the double layer has no jump**, uniformly (README 2.5; Kress,
Theorem 6.20). -/
theorem tendstoUniformly_normalDerivative_doubleLayerPotential_sub (hΩ : IsC2Domain Ω)
    (hb : Bornology.IsBounded Ω) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2)
    [CompactSpace (frontier Ω)] (φ : C(frontier Ω, ℝ)) :
    TendstoUniformly (fun (h : ℝ) (x : frontier Ω) ↦ ⟪outerUnitNormal Ω x,
        gradient (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ))
            (x + h • outerUnitNormal Ω x) -
          gradient (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω)
            (extendBoundary φ)) (x - h • outerUnitNormal Ω x)⟫) 0 (𝓝[>] 0) := by
  sorry

/-- `f` is the restriction to `s` of a `C¹` function whose derivative is `α`-Hölder on `s`: the
class `C^{1,α}` of a boundary function (README 2.6). -/
def IsC1HolderOn (s : Set (Ambient E)) (α : ℝ≥0) (f : Ambient E → ℝ) : Prop :=
  ∃ F : Ambient E → ℝ, ContDiff ℝ 1 F ∧ (∃ C : ℝ≥0, HolderOnWith C α (fderiv ℝ F) s) ∧ EqOn F f s

/-- **Hölder continuity of the single layer** (README 2.6; Colton–Kress, Chapter 2): for a
continuous density the single layer is `α`-Hölder on the boundary. -/
theorem exists_holderWith_singleLayerPotential (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) [CompactSpace (frontier Ω)] {α : ℝ≥0}
    (hα : 0 < α) (hα1 : α < 1) (φ : C(frontier Ω, ℝ)) :
    ∃ C : ℝ≥0, HolderWith C α (fun x : frontier Ω ↦
      singleLayerPotential (boundaryMeasure Ω) (extendBoundary φ) x) := by
  sorry

/-- **`C^{1,α}` regularity of the single layer** (README 2.6; Colton–Kress, Chapter 2; Kress,
Chapter 7): for an `α`-Hölder density. -/
theorem isC1Holder_singleLayerPotential (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) [CompactSpace (frontier Ω)] {α : ℝ≥0}
    (hα : 0 < α) (hα1 : α < 1) (φ : C(frontier Ω, ℝ)) (hφ : ∃ C : ℝ≥0, HolderWith C α φ) :
    IsC1HolderOn (frontier Ω) α (singleLayerPotential (boundaryMeasure Ω) (extendBoundary φ)) := by
  sorry

/-- **The hypersingular operator `T`** (README 2.6): for a `C^{1,α}`
density the normal derivatives of `D φ` converge uniformly from both sides to one `α`-Hölder
limit. This `T` is minus the hypersingular operator of README 4.2 and 5.1. -/
theorem tendstoUniformly_normalDerivative_doubleLayerPotential_of_isC1HolderOn (hΩ : IsC2Domain Ω)
    (hb : Bornology.IsBounded Ω) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2)
    [CompactSpace (frontier Ω)] {α : ℝ≥0} (hα : 0 < α) (hα1 : α < 1) {φ : Ambient E → ℝ}
    (hφ : IsC1HolderOn (frontier Ω) α φ) :
    ∃ T : frontier Ω → ℝ, (∃ C : ℝ≥0, HolderWith C α T) ∧
      TendstoUniformly (fun (h : ℝ) (x : frontier Ω) ↦ ⟪outerUnitNormal Ω x,
        gradient (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) φ)
          (x - h • outerUnitNormal Ω x)⟫) T (𝓝[>] 0) ∧
      TendstoUniformly (fun (h : ℝ) (x : frontier Ω) ↦ ⟪outerUnitNormal Ω x,
        gradient (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) φ)
          (x + h • outerUnitNormal Ω x)⟫) T (𝓝[>] 0) := by
  sorry

/-- **Calderón's identity** (README 2.6): `T S χ = K' K' χ - χ / 4` for an `α`-Hölder density
`χ`, with `T S χ` the normal limit of the double layer of `S χ`. -/
theorem normalDerivative_doubleLayerPotential_singleLayerPotential (hΩ : IsC2Domain Ω)
    (hb : Bornology.IsBounded Ω) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2)
    [CompactSpace (frontier Ω)] {α : ℝ≥0} (hα : 0 < α) (hα1 : α < 1) (χ : C(frontier Ω, ℝ))
    (hχ : ∃ C : ℝ≥0, HolderWith C α χ) (x : frontier Ω) :
    Tendsto (fun h : ℝ ↦ ⟪outerUnitNormal Ω x,
        gradient (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω)
          (singleLayerPotential (boundaryMeasure Ω) (extendBoundary χ)))
          (x - h • outerUnitNormal Ω x)⟫) (𝓝[>] 0)
      (𝓝 (adjointDoubleLayer (boundaryMeasure Ω) (outerUnitNormal Ω)
        (adjointDoubleLayer (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary χ)) x -
          χ x / 4)) := by
  sorry

/-! ## Layer 3: the integral equations of potential theory -/

variable [CompactSpace (frontier Ω)] {A B : C(frontier Ω, ℝ) →L[ℝ] C(frontier Ω, ℝ)}

variable (Ω) in
/-- Half the identity on `C(Γ)`. -/
def halfIdentity : C(frontier Ω, ℝ) →L[ℝ] C(frontier Ω, ℝ) :=
  (1 / 2 : ℝ) • ContinuousLinearMap.id ℝ _

/-- **`½ I - K` and `½ I - K'` are bijective** on `C(Γ)` for a connected boundary (README 3.2;
Kress Thm 6.21). -/
theorem bijective_half_sub_boundaryOperators (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) (hconn : IsConnected (frontier Ω))
    (hA : IsKernelOperator (surfaceMeasure Ω)
      (fun x y ↦ doubleLayerKernel (outerUnitNormal Ω) x y) A)
    (hB : IsKernelOperator (surfaceMeasure Ω) (fun x y ↦ doubleLayerKernel (outerUnitNormal Ω) y x)
      B) :
    Function.Bijective (halfIdentity Ω - A) ∧ Function.Bijective (halfIdentity Ω - B) := by
  sorry

/-- **The nullspaces of `½ I + K` and `½ I + K'`** (README 3.2; Kress Thm 6.21): they are spanned
by the constant `1` and by the natural charge `ψ₀`, which has total charge `1` and whose
single-layer potential is constant on the closed domain. -/
theorem ker_half_add_boundaryOperators (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) (hconn : IsConnected (frontier Ω))
    (hA : IsKernelOperator (surfaceMeasure Ω)
      (fun x y ↦ doubleLayerKernel (outerUnitNormal Ω) x y) A)
    (hB : IsKernelOperator (surfaceMeasure Ω) (fun x y ↦ doubleLayerKernel (outerUnitNormal Ω) y x)
      B) :
    LinearMap.ker (halfIdentity Ω + A).toLinearMap = Submodule.span ℝ {1} ∧
      ∃ ψ₀ : C(frontier Ω, ℝ),
        LinearMap.ker (halfIdentity Ω + B).toLinearMap = Submodule.span ℝ {ψ₀} ∧
          ∫ x, ψ₀ x ∂surfaceMeasure Ω = 1 ∧
          ∃ c : ℝ, ∀ x ∈ closure Ω,
            singleLayerPotential (boundaryMeasure Ω) (extendBoundary ψ₀) x = c := by
  sorry

/-- **The interior Dirichlet problem** (README 3.3; Kress Thms 6.12, 6.22, 6.23): for continuous
boundary data there is a harmonic function continuous on the closure with these boundary values,
unique on the closure, and it is the double-layer potential of the solution of
`(½ I - K) φ = -f`. Existence and uniqueness are Tau Ceti's
(`TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_exterior_sphere`,
`TauCeti.eqOn_of_harmonicOnNhd_of_eqOn_frontier`); the representation is the new content. -/
theorem exists_unique_interior_dirichlet (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) (hconn : IsConnected (frontier Ω))
    (hA : IsKernelOperator (surfaceMeasure Ω)
      (fun x y ↦ doubleLayerKernel (outerUnitNormal Ω) x y) A)
    (f : C(frontier Ω, ℝ)) :
    ∃ u : Ambient E → ℝ, InnerProductSpace.HarmonicOnNhd u Ω ∧ ContinuousOn u (closure Ω) ∧
      (∀ x : frontier Ω, u x = f x) ∧
      (∀ w : Ambient E → ℝ, InnerProductSpace.HarmonicOnNhd w Ω → ContinuousOn w (closure Ω) →
        (∀ x : frontier Ω, w x = f x) → EqOn w u (closure Ω)) ∧
      ∃ φ : C(frontier Ω, ℝ), (halfIdentity Ω - A) φ = -f ∧
        EqOn u
          (doubleLayerPotential (boundaryMeasure Ω) (outerUnitNormal Ω) (extendBoundary φ)) Ω := by
  sorry

/-- **The interior Neumann problem** (README 3.3; Kress Thms 6.26, 6.27): `(½ I + K') ψ = g` is
solvable exactly when `∫ g dσ = 0`, and the single-layer potential of a solution has interior
normal derivative `g`. -/
theorem exists_half_add_adjoint_eq_iff (hΩ : IsC2Domain Ω) (hb : Bornology.IsBounded Ω)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) (hconn : IsConnected (frontier Ω))
    (hB : IsKernelOperator (surfaceMeasure Ω) (fun x y ↦ doubleLayerKernel (outerUnitNormal Ω) y x)
      B) (g : C(frontier Ω, ℝ)) :
    ((∃ ψ : C(frontier Ω, ℝ), (halfIdentity Ω + B) ψ = g) ↔ ∫ x, g x ∂surfaceMeasure Ω = 0) ∧
      ∀ ψ : C(frontier Ω, ℝ), (halfIdentity Ω + B) ψ = g → ∀ x : frontier Ω,
        Tendsto (fun h : ℝ ↦ ⟪outerUnitNormal Ω x, gradient
            (singleLayerPotential (boundaryMeasure Ω) (extendBoundary ψ))
            (x - h • outerUnitNormal Ω x)⟫) (𝓝[>] 0) (𝓝 (g x)) := by
  sorry

end Potentials

/-! ## Layer 4: mapping properties on Lipschitz boundaries in `ℝ³` -/

section Lipschitz

/-- The ball of radius `R` as an open set. -/
def ballOpens (R : ℝ) : Opens (Ambient E) := ⟨Metric.ball 0 R, Metric.isOpen_ball⟩

/-- The exterior region `B_R \ closure Ω` as an open set. -/
def exteriorOpens (Ω : Set (Ambient E)) (R : ℝ) : Opens (Ambient E) :=
  ⟨Metric.ball 0 R \ closure Ω, Metric.isOpen_ball.sdiff isClosed_closure⟩

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
/-- The exterior region is bounded. -/
theorem isBounded_exteriorOpens (Ω : Set (Ambient E)) (R : ℝ) :
    Bornology.IsBounded (exteriorOpens Ω R : Set (Ambient E)) :=
  Metric.isBounded_ball.subset sdiff_subset

variable {Ω : Opens (Ambient E)} {L : ℝ≥0}
    (hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded (Ω : Set (Ambient E)))

/-- **The single-layer potential on a Lipschitz boundary in `ℝ³`** (README 4.1; Sauter–Schwab
Thm 3.1.16 and Thm 3.3.1): for a square-integrable density it is in `H¹` of every ball containing
the closed domain, so its trace does not jump, with `H¹` norm bounded by the `H^{-1/2}` norm of
the density, and its conormal derivative jumps by `-φ`:
`∫ ∇(S φ) · ∇χ = ∫ φ χ dσ` for every compactly supported `C¹` function `χ` in the ball. -/
theorem exists_singleLayerPotential_mem_W1p (hE : finrank ℝ E = 2) {R : ℝ}
    (hR : closure (Ω : Set (Ambient E)) ⊆ Metric.ball 0 R) :
    ∃ C : ℝ, ∀ φ : Lp ℝ 2 (boundaryMeasure (Ω : Set (Ambient E))),
      ∃ u : W1p volume (ballOpens R) 2,
        (W1p.value u : Ambient E → ℝ) =ᵐ[volume.restrict (ballOpens (E := E) R)]
            singleLayerPotential (boundaryMeasure (Ω : Set (Ambient E))) φ ∧
          ‖u‖ ≤ C * ‖ofL2 hΩ hb φ‖ ∧
          ∀ χ : Ambient E → ℝ, ContDiff ℝ 1 χ → HasCompactSupport χ →
            tsupport χ ⊆ Metric.ball 0 R →
            ∫ x in ((ballOpens (E := E) R : Opens (Ambient E)) : Set (Ambient E)),
                ⟪W1p.gradient u x, gradient χ x⟫ =
              ∫ x, φ x * χ x ∂boundaryMeasure (Ω : Set (Ambient E)) := by
  sorry

/-- **The double-layer potential on a Lipschitz boundary in `ℝ³`** (README 4.1; Sauter–Schwab
Thm 3.1.16 and Thm 3.3.1): for a density of finite `H^{1/2}` energy it is in `H¹` on both sides,
its trace jumps by `ψ` (outside minus inside), its conormal derivative does not jump, and the two
`H¹` norms are bounded by the Slobodeckij norm of the density. -/
theorem exists_doubleLayerPotential_mem_W1p (hE : finrank ℝ E = 2) {R : ℝ} {L' : ℝ≥0}
    (hR : closure (Ω : Set (Ambient E)) ⊆ Metric.ball 0 R)
    (hΩe : (exteriorOpens (Ω : Set (Ambient E)) R : Set (Ambient E)).IsLipschitzDomainWith L') :
    ∃ C : ℝ≥0, ∀ ψ ∈ boundarySobolev (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E)
        (1 / 2), ∃ (ui : W1p volume Ω 2)
          (ue : W1p volume (exteriorOpens (Ω : Set (Ambient E)) R) 2),
      (W1p.value ui : Ambient E → ℝ) =ᵐ[volume.restrict (Ω : Set (Ambient E))]
          doubleLayerPotential (boundaryMeasure (Ω : Set (Ambient E))) (outerUnitNormal Ω) ψ ∧
        (W1p.value ue : Ambient E → ℝ) =ᵐ[volume.restrict (exteriorOpens (Ω : Set (Ambient E)) R)]
          doubleLayerPotential (boundaryMeasure (Ω : Set (Ambient E))) (outerUnitNormal Ω) ψ ∧
        (∀ᵐ x ∂boundaryMeasure (Ω : Set (Ambient E)),
          (W1p.frontierTrace (p := 2) (by norm_num) hΩe (isBounded_exteriorOpens _ R) ue :
              Ambient E → ℝ) x -
            (W1p.frontierTrace (p := 2) (by norm_num) hΩ hb ui : Ambient E → ℝ) x = ψ x) ∧
        (∀ χ : Ambient E → ℝ, ContDiff ℝ 1 χ → HasCompactSupport χ →
          tsupport χ ⊆ Metric.ball 0 R →
          (∫ x in (Ω : Set (Ambient E)), ⟪W1p.gradient ui x, gradient χ x⟫) +
            ∫ x in (exteriorOpens (Ω : Set (Ambient E)) R : Set (Ambient E)),
              ⟪W1p.gradient ue x, gradient χ x⟫ = 0) ∧
        ENNReal.ofReal (‖ui‖ ^ 2 + ‖ue‖ ^ 2) ≤
          C * slobodeckijNormSq (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E) (1 / 2)
            ψ := by
  sorry

include hΩ hb in
/-- **The single-layer operator `V : H^{-1/2+s}(Γ) → H^{1/2+s}(Γ)`, `|s| < 1/2`** (README 4.2;
Sauter–Schwab Thm 3.1.16), with `t = 1/2 + s ∈ (0, 1)`: the Slobodeckij norm of order `t` of
`V φ` is bounded by the dual norm of order `-(1 - t)` of `φ`. -/
theorem exists_slobodeckijNormSq_singleLayerPotential_le (hE : finrank ℝ E = 2) {t : ℝ}
    (ht : t ∈ Ioo 0 1) :
    ∃ C : ℝ≥0, ∀ φ : Lp ℝ 2 (boundaryMeasure (Ω : Set (Ambient E))),
      slobodeckijNormSq (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E) t
          (singleLayerPotential (boundaryMeasure (Ω : Set (Ambient E))) φ) ≤
        C * boundaryDualNormSq (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E) (1 - t) φ := by
  sorry

/-! ## Layer 5: ellipticity and Galerkin methods -/

/-- **The single-layer operator is `H^{-1/2}`-elliptic in `ℝ³`** (README 5.1; Sauter–Schwab
Thm 3.5.3 and (3.100)): `∫ φ V φ dσ = ∫ |∇ S φ|²` and `c ‖φ‖²_{H^{-1/2}} ≤ ∫ φ V φ dσ`. -/
theorem singleLayerPotential_coercive (hE : finrank ℝ E = 2) :
    ∃ c : ℝ, 0 < c ∧ ∀ φ : Lp ℝ 2 (boundaryMeasure (Ω : Set (Ambient E))),
      (∫⁻ x in (frontier (Ω : Set (Ambient E)))ᶜ,
          ‖gradient (singleLayerPotential (boundaryMeasure (Ω : Set (Ambient E))) φ) x‖ₑ ^ 2) =
          ENNReal.ofReal (∫ x, φ x *
            singleLayerPotential (boundaryMeasure (Ω : Set (Ambient E))) φ x
              ∂boundaryMeasure (Ω : Set (Ambient E))) ∧
        c * ‖ofL2 hΩ hb φ‖ ^ 2 ≤ ∫ x, φ x *
          singleLayerPotential (boundaryMeasure (Ω : Set (Ambient E))) φ x
            ∂boundaryMeasure (Ω : Set (Ambient E)) := by
  sorry

/-- **The single-layer operator on `H^{-1/2}(Γ)` and its Galerkin method** (README 5.2;
Sauter–Schwab Thm 3.5.3, Thm 4.2.1): `V` extends from `L²(Γ)` to an elliptic isomorphism
`H^{-1/2}(Γ) → H^{1/2}(Γ)`, and on every finite-dimensional subspace `X` the Galerkin equation is
uniquely solvable with Céa's bound `‖λ - λ_h‖ ≤ ‖V‖ / c · dist(λ, X)`. -/
theorem exists_singleLayerOperator (hE : finrank ℝ E = 2) :
    ∃ (V : HMinusHalf hΩ hb →L[ℝ] HHalf hΩ hb) (c : ℝ), 0 < c ∧
      (∀ φ, (HHalf.traceL hΩ hb (V (ofL2 hΩ hb φ)) : Ambient E → ℝ)
        =ᵐ[boundaryMeasure (Ω : Set (Ambient E))]
          singleLayerPotential (boundaryMeasure (Ω : Set (Ambient E))) φ) ∧
      Function.Bijective V ∧ (∀ l : HMinusHalf hΩ hb, c * ‖l‖ ^ 2 ≤ l (V l)) ∧
      ∀ (X : Submodule ℝ (HMinusHalf hΩ hb)) [FiniteDimensional ℝ X] (l : HMinusHalf hΩ hb),
        ∃! lh : X, (∀ m : X, (m : HMinusHalf hΩ hb) (V (l - lh)) = 0) ∧
          ‖l - lh‖ ≤ ‖V‖ / c * Metric.infDist l (X : Set (HMinusHalf hΩ hb)) := by
  sorry

include hΩ hb in
/-- **The hypersingular form is elliptic modulo constants in `ℝ³`** (README 5.1; Sauter–Schwab
Thm 3.5.3): for a connected boundary, `c · inf_a ‖ψ - a‖²_{H^{1/2}} ≤ ∫_{ℝ³ \ Γ} |∇ D ψ|²`. -/
theorem doubleLayerPotential_coercive (hE : finrank ℝ E = 2)
    (hconn : IsConnected (frontier (Ω : Set (Ambient E)))) :
    ∃ c : ℝ≥0, 0 < c ∧ ∀ ψ ∈ boundarySobolev (boundaryMeasure (Ω : Set (Ambient E)))
        (finrank ℝ E) (1 / 2),
      c * ⨅ a : ℝ, slobodeckijNormSq (boundaryMeasure (Ω : Set (Ambient E))) (finrank ℝ E)
          (1 / 2) (fun x ↦ ψ x - a) ≤
        ∫⁻ x in (frontier (Ω : Set (Ambient E)))ᶜ,
          ‖gradient (doubleLayerPotential (boundaryMeasure (Ω : Set (Ambient E)))
            (outerUnitNormal Ω) ψ) x‖ₑ ^ 2 := by
  sorry

end Lipschitz

section Garding

variable {𝕜 : Type*} [RCLike 𝕜] {H : Type*} [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
  [CompleteSpace H]

/-- **Galerkin methods under a Gårding inequality** (README 5.3; Sauter–Schwab Thm 4.2.9, Kress
Thm 13.7): if `A` is coercive, `T` is compact, `A + T` is injective and the trial spaces
approximate every element, then `A + T` is bijective, and for all large `n` the discrete inf-sup
condition holds uniformly and the Galerkin solution exists, is unique and is quasi-optimal. -/
theorem eventually_galerkin_quasiOptimal_of_garding (A T : H →L[𝕜] H) {α : ℝ} (hα : 0 < α)
    (hA : ∀ v, α * ‖v‖ ^ 2 ≤ RCLike.re ⟪v, A v⟫_𝕜) (hT : IsCompactOperator T)
    (hinj : Function.Injective (A + T)) (V : ℕ → Submodule 𝕜 H)
    [∀ n, FiniteDimensional 𝕜 (V n)]
    (hV : ∀ u, Tendsto (fun n ↦ Metric.infDist u (V n : Set H)) atTop (𝓝 0)) :
    Function.Bijective (A + T) ∧
      ∃ γ C : ℝ, 0 < γ ∧ ∃ N : ℕ, ∀ n ≥ N,
        (∀ v : V n, γ * ‖(v : H)‖ ≤ ‖(V n).starProjection ((A + T) v)‖) ∧
        ∀ u : H, ∃! uh : V n, (∀ w : V n, ⟪(w : H), (A + T) (u - uh)⟫_𝕜 = 0) ∧
          ‖u - uh‖ ≤ C * Metric.infDist u (V n : Set H) := by
  sorry

end Garding

#check @TauCeti.W1p.frontierTrace
#check @TauCeti.W1p.ker_frontierTrace
#check @TauCeti.W1p.frontierTrace_ae_eq_of_continuousOn
#check @TauCeti.isLipschitzDomainWith_of_contDiffAt_fderiv_eq_zero
#check @TauCeti.newtonianKernel_three
#check @TauCeti.planarNewtonianKernel
#check @InnerProductSpace.HarmonicOnNhd
#check @TauCeti.isFredholm_one_sub
#check @ContinuousLinearMap.index_one_sub_eq_zero
#check @Submodule.starProjection
#check @Metric.infDist
#check @TauCeti.outerNormal
#check @TauCeti.eqOn_of_harmonicOnNhd_of_eqOn_frontier
#check @TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_exterior_sphere
#check @TauCeti.CircleSobolev.slobodeckijEnergy
#check @TendstoUniformly
#check @HolderWith
#check @HolderOnWith

end TauCetiRoadmap.BoundaryIntegralEquationsAndBoundaryElements
