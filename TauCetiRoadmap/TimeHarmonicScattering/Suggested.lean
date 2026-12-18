module

public import Mathlib
public import TauCeti.Analysis.Sobolev.LipschitzDomain.Trace.Frontier
public import TauCeti.Analysis.Sobolev.LipschitzDomain.ContDiff

/-!
# Time-harmonic acoustic and electromagnetic scattering: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that its definitions can carry, against the pinned
Mathlib and Tau Ceti, with `sorry` proofs. These are suggested forms; the README's other headlines
are targets of the same standing, stated in prose.

Conventions (README, Conventions).
- The ambient space is `Ambient E = WithLp 2 (ℝ × E)` for a finite-dimensional real inner
  product space `E`, so `d = 1 + finrank ℝ E`. Powers of `d` are written through
  `finrank ℝ E = d − 1`, and `besselIndex E` is `ν = (d − 2)/2`.
- `Ambient`, `boundaryMeasure`, `surfaceMeasure`, `IsOuterUnitNormalAt`, `outerUnitNormal`,
  `IsC2Domain`, `sphereConst`, `laplaceKernel`, `doubleLayerKernel`, `singleLayerPotential`,
  `doubleLayerPotential`, `adjointDoubleLayer`, `IsC1HolderOn`, `ballOpens` and `exteriorOpens` are
  copies of the definitions of BoundaryIntegralEquationsAndBoundaryElements (BIE): its
  Conventions and §§2.1, 2.2, 2.6, 4.1.
  `extendBoundary` is BIE's definition with any codomain in place of `ℝ`. `IsKernelOperator` is a
  copy of SecondKindIntegralEquations §1.2.
- `besselY` and `hankelH1` are copies of SpecialFunctionsBessel's definitions (§1.1); `besselY`
  is the pinned Tau Ceti's `Complex.besselY`, and `H⁽¹⁾_ν` is not at the pinned revision.
  Mathlib's `Complex.besselJ` is `J_ν`.
- A Helmholtz solution on an open set `U` is a `C²` function `u : Ambient E → ℂ` with
  `Δu + k²u = 0` on `U` (`IsHelmholtzOn`). Test functions are real and smooth with compact
  support.
- Boundary data in the sense of uniform convergence are `HasUniformLimit` (values of a field) and
  `HasUniformTrace` (values and normal derivative), with `s = 1` on the exterior side and
  `s = −1` on the interior side.
- Layers 9–11 live on `Ambient E` with `finrank ℝ E = 2`, in the coordinates of an orthonormal
  basis `b : OrthonormalBasis (Fin 3) ℝ (Ambient E)`: a field is a map `Ambient E → (Fin 3 → ℂ)`,
  `curl b` and `div b` are the coordinate formulas, `coords b v` are the coordinates of a vector,
  and `crossProduct` is Mathlib's.

Stated in the README only, because their carriers are not defined here:
- 1.1: the weak singularity of the kernels of `D^j(Φ_k − Φ_0)`, `j ≤ 2`, on surfaces (BIE §2.3's
  class of weakly singular kernels is not copied here; the bound is
  `norm_iteratedFDeriv_helmholtzKernel_sub_le`);
- 6.1: `sum_mul_norm_sq_component_le` (it needs the projections onto the spaces `H_l`);
- 7.2: `W^{2,p}_loc` regularity of the volume potential and the bijectivity of `I + k² V(m ·)` on
  `L²(B_ρ)`;
- 9.1: `isHcurl_iff_memHLambda`, `isHcurl0_iff_memHLambda0` (they need
  SobolevDifferentialForms' spaces `HΛᵏ`);
- 9.3: `hasSum_vectorSphericalHarmonic` and the formula `M_n^m = −√(n(n + 1)) h⁽¹⁾_n V_n^m` (they
  need the spherical harmonics `Y_n^m` of SpecialFunctionsLegendre);
- 10.1: `hcurl0_eq_grad_add` and `norm_le_norm_curl`; 10.2: the density of the eigenfunctions
  (they need the Hilbert space `X_ε`);
- 10.3: the compactness on the truncated region (it needs the tangential trace on `S_R` and the
  exterior Maxwell problem of the ball as an operator);
- 11.1: the bijectivity of the integral operator on `C(closure B_ρ, ℂ³)`;
- 11.2: `emFarFieldOperator`, `unitary_emScatteringOperator` and
  `denseRange_emFarFieldOperator_iff` (they need the Hilbert space of tangential fields).

Suggested home (README, Scope and ownership): `TauCeti/Analysis/PDE/Helmholtz/` for Layers 1–8
and `TauCeti/Analysis/PDE/Maxwell/` for Layers 9–11.
-/

@[expose] public section

noncomputable section

open Filter Topology Set MeasureTheory TopologicalSpace Module TauCeti Complex
open scoped NNReal ENNReal InnerProductSpace RealInnerProductSpace ComplexConjugate Matrix

namespace TauCetiRoadmap.TimeHarmonicScattering

/-! ## Conventions -/

/-- The ambient Euclidean space `ℝ × E` of Tau Ceti's Lipschitz domains (BIE, Conventions). -/
abbrev Ambient (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] := WithLp 2 (ℝ × E)

open scoped Classical in
/-- Copy of SpecialFunctionsBessel §1.1: `Y_ν` (DLMF 10.2.3, 10.2.4), the pinned Tau Ceti's
`Complex.besselY` (`TauCeti/Analysis/SpecialFunctions/Bessel/Y.lean`). -/
def besselY (ν z : ℂ) : ℂ :=
  if ∃ n : ℤ, (n : ℂ) = ν then
    (deriv (fun μ => Complex.besselJ μ z) ν +
        Complex.cos (ν * Real.pi) * deriv (fun μ => Complex.besselJ μ z) (-ν)) / (Real.pi : ℂ)
  else (Complex.besselJ ν z * Complex.cos (ν * Real.pi) - Complex.besselJ (-ν) z) /
    Complex.sin (ν * Real.pi)

/-- Copy of SpecialFunctionsBessel §1.1: `H⁽¹⁾_ν = J_ν + i Y_ν` (DLMF 10.4.3). -/
def hankelH1 (ν z : ℂ) : ℂ := Complex.besselJ ν z + I * besselY ν z

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

variable (E) in
/-- `ν = (d − 2)/2 = (finrank ℝ E − 1)/2`. -/
def besselIndex : ℝ := ((finrank ℝ E : ℝ) - 1) / 2

/-- The surface measure of `Ω` (BIE, Conventions). -/
def boundaryMeasure (Ω : Set (Ambient E)) : Measure (Ambient E) :=
  (μHE[finrank ℝ E] : Measure (Ambient E)).restrict (frontier Ω)

/-- The surface measure on the subtype `frontier Ω` (BIE, Conventions). -/
def surfaceMeasure (Ω : Set (Ambient E)) : Measure (frontier Ω) :=
  (boundaryMeasure Ω).comap Subtype.val

/-- A continuous boundary density, extended by `0` off the boundary (BIE, any codomain). -/
def extendBoundary {Γ : Set (Ambient E)} {F : Type*} [TopologicalSpace F] [Zero F]
    (φ : C(Γ, F)) : Ambient E → F :=
  Function.extend Subtype.val φ 0

section KernelCopy

variable {𝕜 : Type*} [RCLike 𝕜]

/-- Copy of SecondKindIntegralEquations §1.2: `A φ x = ∫ k x y * φ y ∂μ`. -/
def IsKernelOperator {G : Type*} [TopologicalSpace G] [CompactSpace G] [MeasurableSpace G]
    (μ : Measure G) (k : G → G → 𝕜) (A : C(G, 𝕜) →L[𝕜] C(G, 𝕜)) : Prop :=
  ∀ (φ : C(G, 𝕜)) (x : G), A φ x = ∫ y, k x y * φ y ∂μ

end KernelCopy

/-- Copy of BIE §2.1: `n` is an outer unit normal of `Ω` at `x`. -/
def IsOuterUnitNormalAt (Ω : Set (Ambient E)) (x n : Ambient E) : Prop :=
  ‖n‖ = 1 ∧ (∀ᶠ t in 𝓝[>] (0 : ℝ), x - t • n ∈ Ω ∧ x + t • n ∉ closure Ω) ∧
    Tendsto (fun y ↦ ⟪n, y - x⟫ / ‖y - x‖) (𝓝[frontier Ω \ {x}] x) (𝓝 0)

open Classical in
/-- Copy of BIE §2.1: the outer unit normal, `0` where none exists. -/
def outerUnitNormal (Ω : Set (Ambient E)) (x : Ambient E) : Ambient E :=
  if h : ∃ n, IsOuterUnitNormalAt Ω x n then h.choose else 0

/-- Copy of BIE §2.1: a `C²` domain. -/
def IsC2Domain (Ω : Set (Ambient E)) : Prop :=
  IsOpen Ω ∧ ∀ x ∈ frontier Ω, ∃ (e : Ambient E ≃ᵃⁱ[ℝ] Ambient E) (φ : E → ℝ) (a b : ℝ),
    e x = 0 ∧ 0 < a ∧ 0 < b ∧ φ 0 = 0 ∧ ContDiff ℝ 2 φ ∧ fderiv ℝ φ 0 = 0 ∧
      ∀ z ∈ normalCylinder a b, (e.symm z ∈ Ω ↔ φ z.snd < z.fst)

variable (E) in
/-- Copy of BIE §2.2: `2π` if `finrank ℝ E = 1`, `4π` otherwise. -/
def sphereConst : ℝ :=
  if finrank ℝ E = 1 then 2 * Real.pi else 4 * Real.pi

variable (E) in
/-- Copy of BIE §2.2: the Laplace fundamental solution `Φ_0` for `d = 2, 3`. -/
def laplaceKernel (z : Ambient E) : ℝ :=
  if finrank ℝ E = 1 then -(2 * Real.pi)⁻¹ * Real.log ‖z‖ else (4 * Real.pi * ‖z‖)⁻¹

/-- Copy of BIE §2.2: `∂Φ_0(x − y)/∂ν(y)`. -/
def doubleLayerKernel (ν : Ambient E → Ambient E) (x y : Ambient E) : ℝ :=
  ⟪ν y, x - y⟫ / (sphereConst E * ‖x - y‖ ^ (finrank ℝ E + 1))

/-- Copy of BIE §2.2: the Laplace single-layer potential `S_0 φ`. -/
def singleLayerPotential (σ : Measure (Ambient E)) (φ : Ambient E → ℝ) (x : Ambient E) : ℝ :=
  ∫ y, laplaceKernel E (x - y) * φ y ∂σ

/-- Copy of BIE §2.2: the Laplace double-layer potential `D_0 φ`. -/
def doubleLayerPotential (σ : Measure (Ambient E)) (ν : Ambient E → Ambient E)
    (φ : Ambient E → ℝ) (x : Ambient E) : ℝ :=
  ∫ y, doubleLayerKernel ν x y * φ y ∂σ

/-- Copy of BIE §2.2: the adjoint boundary operator `K'_0 φ`. -/
def adjointDoubleLayer (σ : Measure (Ambient E)) (ν : Ambient E → Ambient E)
    (φ : Ambient E → ℝ) (x : Ambient E) : ℝ :=
  ∫ y, doubleLayerKernel ν y x * φ y ∂σ

/-- Copy of BIE §4.1: the ball of radius `R` as an open set. -/
def ballOpens (R : ℝ) : Opens (Ambient E) := ⟨Metric.ball 0 R, Metric.isOpen_ball⟩

/-- Copy of BIE §4.1: the region `B_R \ closure Ω` as an open set. -/
def exteriorOpens (Ω : Set (Ambient E)) (R : ℝ) : Opens (Ambient E) :=
  ⟨Metric.ball 0 R \ closure Ω, Metric.isOpen_ball.sdiff isClosed_closure⟩

/-- A `C²` solution of the Helmholtz equation `Δu + k²u = 0` on `U` (README, Conventions). -/
def IsHelmholtzOn (k : ℝ) (u : Ambient E → ℂ) (U : Set (Ambient E)) : Prop :=
  ContDiffOn ℝ 2 u U ∧ ∀ x ∈ U, Laplacian.laplacian u x + (k : ℂ) ^ 2 * u x = 0

/-- `∇u · ∇w = Σᵢ ∂ᵢu ∂ᵢw`, bilinear, in an orthonormal basis. -/
def gradDot (u w : Ambient E → ℂ) (x : Ambient E) : ℂ :=
  ∑ i, fderiv ℝ u x (stdOrthonormalBasis ℝ (Ambient E) i) *
    fderiv ℝ w x (stdOrthonormalBasis ℝ (Ambient E) i)

/-- `F` has boundary values `f` on `∂D` in the sense of uniform convergence, from the exterior
(`s = 1`) or the interior (`s = −1`) side (README, Conventions). -/
def HasUniformLimit {V : Type*} [NormedAddCommGroup V] (D : Set (Ambient E)) (s : ℝ)
    (F : Ambient E → V) (f : Ambient E → V) : Prop :=
  TendstoUniformlyOn (fun (h : ℝ) (y : Ambient E) ↦ F (y + (s * h) • outerUnitNormal D y)) f
    (𝓝[>] 0) (frontier D)

/-- `u` has boundary values `f` and normal derivative `g` on `∂D` in the sense of uniform
convergence, from the side `s` (README, Conventions). -/
def HasUniformTrace (D : Set (Ambient E)) (s : ℝ) (u f g : Ambient E → ℂ) : Prop :=
  HasUniformLimit D s u f ∧
    TendstoUniformlyOn (fun (h : ℝ) (y : Ambient E) ↦
        fderiv ℝ u (y + (s * h) • outerUnitNormal D y) (outerUnitNormal D y)) g
      (𝓝[>] 0) (frontier D)

/-- The surface measure `σ` of the unit sphere (README, Conventions). -/
abbrev sphereSurfaceMeasure : Measure (Metric.sphere (0 : Ambient E) 1) :=
  (volume : Measure (Ambient E)).toSphere

/-! ## Layer 1: the Helmholtz equation in the whole space -/

open Classical in
variable (E) in
/-- **The fundamental solution** (README 1.1):
`Φ_k(x) = (i/4) (k/(2π|x|))^ν H⁽¹⁾_ν(k|x|)`, and `0` at the origin. -/
def helmholtzKernel (k : ℝ) (x : Ambient E) : ℂ :=
  if x = 0 then 0 else
    I / 4 * (((k / (2 * Real.pi * ‖x‖)) ^ besselIndex E : ℝ) : ℂ) *
      hankelH1 (besselIndex E) (k * ‖x‖)

variable (E) in
/-- The Newtonian kernel `Φ_N` of `−Δ` (PDE §3.4; Tau Ceti's `TauCeti.newtonianKernel` and
`TauCeti.planarNewtonianKernel` after a linear isometry). -/
def newtonKernel (x : Ambient E) : ℝ :=
  if finrank ℝ E = 1 then -(2 * Real.pi)⁻¹ * Real.log ‖x‖ else
    Real.Gamma (((finrank ℝ E : ℝ) + 1) / 2 - 1) /
        (4 * Real.pi ^ (((finrank ℝ E : ℝ) + 1) / 2)) * ‖x‖ ^ (1 - (finrank ℝ E : ℝ))

/-- **The Newtonian kernel is BIE's `laplaceKernel`** for `d = 2, 3` (README 1.1). -/
theorem newtonKernel_eq_laplaceKernel (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) :
    newtonKernel E = laplaceKernel E := by
  sorry

/-- **The equation** (README 1.1). -/
theorem helmholtzKernel_helmholtz {k : ℝ} (hk : 0 < k) :
    ContDiffOn ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (helmholtzKernel E k) {0}ᶜ ∧
      IsHelmholtzOn k (helmholtzKernel E k) {0}ᶜ := by
  sorry

/-- **`d = 3`** (README 1.1): `Φ_k(x) = e^(ik|x|)/(4π|x|)`. -/
theorem helmholtzKernel_eq_of_finrank_two (hE : finrank ℝ E = 2) {k : ℝ} (hk : 0 < k)
    {x : Ambient E} (hx : x ≠ 0) :
    helmholtzKernel E k x = cexp (I * k * ‖x‖) / (4 * Real.pi * ‖x‖) := by
  sorry

/-- **`d = 2`** (README 1.1): `Φ_k(x) = (i/4) H⁽¹⁾_0(k|x|)`. -/
theorem helmholtzKernel_eq_of_finrank_one (hE : finrank ℝ E = 1) {k : ℝ} (hk : 0 < k)
    {x : Ambient E} (hx : x ≠ 0) :
    helmholtzKernel E k x = I / 4 * hankelH1 0 (k * ‖x‖) := by
  sorry

/-- **Behaviour at the origin** (README 1.1). -/
theorem tendsto_helmholtzKernel_nhds_zero (hE : 1 ≤ finrank ℝ E) {k : ℝ} (hk : 0 < k) :
    Tendsto (fun x : Ambient E ↦ ((‖x‖ ^ finrank ℝ E : ℝ) : ℂ) * helmholtzKernel E k x)
        (𝓝[≠] 0) (𝓝 0) ∧
      Tendsto (fun x : Ambient E ↦ ((‖x‖ ^ finrank ℝ E : ℝ) : ℂ) *
          fderiv ℝ (helmholtzKernel E k) x (‖x‖⁻¹ • x)) (𝓝[≠] 0)
        (𝓝 (-(((sphereSurfaceMeasure (E := E)) univ).toReal⁻¹ : ℂ))) ∧
      LocallyIntegrable (helmholtzKernel E k) ∧
      LocallyIntegrable (fun x ↦ ‖fderiv ℝ (helmholtzKernel E k) x‖) := by
  sorry

/-- **Comparison with the Newtonian kernel** (README 1.1). -/
theorem norm_iteratedFDeriv_helmholtzKernel_sub_le {k : ℝ} (hk : 0 < k) :
    (∃ C : ℝ, ∀ x : Ambient E, 0 < ‖x‖ → ‖x‖ ≤ 1 → ∀ j ≤ 3,
      ‖iteratedFDeriv ℝ j (fun y ↦ helmholtzKernel E k y - newtonKernel E y) x‖ ≤
        C * (1 + ‖x‖ ^ (3 - (finrank ℝ E : ℝ) - j)) * (1 + |Real.log ‖x‖|)) ∧
      LocallyIntegrable
        (iteratedFDeriv ℝ 2 (fun y ↦ helmholtzKernel E k y - newtonKernel E y)) := by
  sorry

/-- **The distributional equation** (README 1.1): `∫ Φ_k (Δφ + k²φ) = −φ(0)`. -/
theorem integral_helmholtzKernel_mul_helmholtz {k : ℝ} (hk : 0 < k) (φ : Ambient E → ℂ)
    (hφ : ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ) (hφc : HasCompactSupport φ) :
    ∫ x, helmholtzKernel E k x * (Laplacian.laplacian φ x + (k : ℂ) ^ 2 * φ x) = -φ 0 := by
  sorry

/-- **Spheres** (README 1.2): `∫_{S_R} f = R^(d−1) ∫ f(Rω) dσ(ω)`. -/
theorem integral_boundaryMeasure_ball {R : ℝ} (hR : 0 < R) (f : Ambient E → ℂ)
    (hf : Continuous f) :
    ∫ x, f x ∂boundaryMeasure (Metric.ball (0 : Ambient E) R) =
      ((R ^ finrank ℝ E : ℝ) : ℂ) *
        ∫ ω, f (R • (ω : Ambient E)) ∂(sphereSurfaceMeasure (E := E)) := by
  sorry

/-- **Green's first identity** (README 1.2): `∇u ∈ L²(D)` and
`∫_D (∇ū·∇w − k² ū w) = ∫_∂D f̄_u g_w`. -/
theorem green_first_interior {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {k : ℝ} {u w fu gu fw gw : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u D) (hw : IsHelmholtzOn k w D) (hut : HasUniformTrace D (-1) u fu gu)
    (hwt : HasUniformTrace D (-1) w fw gw) :
    IntegrableOn (fun x ↦ ‖fderiv ℝ u x‖ ^ 2) D ∧
      ∫ x in D, (gradDot (fun y ↦ conj (u y)) w x - (k : ℂ) ^ 2 * conj (u x) * w x) =
        ∫ y, conj (fu y) * gw y ∂boundaryMeasure D := by
  sorry

/-- **Green's second identity** (README 1.2): `∫_∂D (f_u g_w − f_w g_u) = 0`. -/
theorem green_second_interior {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {k : ℝ} {u w fu gu fw gw : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u D) (hw : IsHelmholtzOn k w D) (hut : HasUniformTrace D (-1) u fu gu)
    (hwt : HasUniformTrace D (-1) w fw gw) :
    ∫ y, (fu y * gw y - fw y * gu y) ∂boundaryMeasure D = 0 := by
  sorry

/-- **The exterior identity** (README 1.2): `∇u ∈ L²(B_R ∖ closure D)` and
`∫_(B_R ∖ closure D) (|∇u|² − k²|u|²) = ∫_(S_R) ū ∂_r u − ∫_∂D f̄ g`. -/
theorem green_first_exterior {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {R : ℝ} (hR : closure D ⊆ Metric.ball 0 R) {k : ℝ}
    {u f g : Ambient E → ℂ} (hu : IsHelmholtzOn k u (closure D)ᶜ)
    (hut : HasUniformTrace D 1 u f g) :
    IntegrableOn (fun x ↦ ‖fderiv ℝ u x‖ ^ 2) (exteriorOpens D R : Set (Ambient E)) ∧
      ∫ x in (exteriorOpens D R : Set (Ambient E)),
          (gradDot (fun y ↦ conj (u y)) u x - (k : ℂ) ^ 2 * conj (u x) * u x) =
        ∫ y, conj (u y) * fderiv ℝ u y (‖y‖⁻¹ • y) ∂boundaryMeasure (Metric.ball 0 R) -
          ∫ y, conj (f y) * g y ∂boundaryMeasure D := by
  sorry

/-- **Interior representation** (README 1.2). -/
theorem helmholtz_representation_interior {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {k : ℝ} (hk : 0 < k) {u f g : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u D) (hut : HasUniformTrace D (-1) u f g) :
    (∀ x ∈ D, u x = ∫ y, (g y * helmholtzKernel E k (x - y) +
        f y * fderiv ℝ (helmholtzKernel E k) (x - y) (outerUnitNormal D y)) ∂boundaryMeasure D) ∧
      ∀ x ∉ closure D, ∫ y, (g y * helmholtzKernel E k (x - y) +
        f y * fderiv ℝ (helmholtzKernel E k) (x - y) (outerUnitNormal D y)) ∂boundaryMeasure D =
          0 := by
  sorry

/-- **Analyticity** (README 1.2). -/
theorem analyticOnNhd_of_helmholtz {U : Set (Ambient E)} (hU : IsOpen U) {k : ℝ}
    {u : Ambient E → ℂ} (hu : IsHelmholtzOn k u U) : AnalyticOnNhd ℝ u U := by
  sorry

variable (E) in
/-- **The Sommerfeld radiation condition** (README 1.3):
`|x|^((d−1)/2) (∂_r u − iku) → 0` along `cocompact`. -/
def IsRadiating (k : ℝ) (u : Ambient E → ℂ) : Prop :=
  Tendsto (fun x : Ambient E ↦ ((‖x‖ ^ ((finrank ℝ E : ℝ) / 2) : ℝ) : ℂ) *
      (fderiv ℝ u x (‖x‖⁻¹ • x) - I * k * u x)) (cocompact (Ambient E)) (𝓝 0)

/-- **The kernel radiates** (README 1.3), uniformly for `y` in a compact set, with its first and
second derivatives in `y`, and with a uniform bound. -/
theorem isRadiating_helmholtzKernel_sub {k : ℝ} (hk : 0 < k) {K : Set (Ambient E)}
    (hK : IsCompact K) :
    TendstoUniformlyOn (fun (x y : Ambient E) ↦ ((‖x‖ ^ ((finrank ℝ E : ℝ) / 2) : ℝ) : ℂ) *
        (fderiv ℝ (fun z ↦ helmholtzKernel E k (z - y)) x (‖x‖⁻¹ • x) -
          I * k * helmholtzKernel E k (x - y))) 0 (cocompact (Ambient E)) K ∧
      (∀ v : Ambient E, TendstoUniformlyOn (fun (x y : Ambient E) ↦
        ((‖x‖ ^ ((finrank ℝ E : ℝ) / 2) : ℝ) : ℂ) *
          (fderiv ℝ (fun z ↦ fderiv ℝ (fun y' ↦ helmholtzKernel E k (z - y')) y v) x
              (‖x‖⁻¹ • x) -
            I * k * fderiv ℝ (fun y' ↦ helmholtzKernel E k (x - y')) y v))
        0 (cocompact (Ambient E)) K) ∧
      (∀ v w : Ambient E, TendstoUniformlyOn (fun (x y : Ambient E) ↦
        ((‖x‖ ^ ((finrank ℝ E : ℝ) / 2) : ℝ) : ℂ) *
          (fderiv ℝ (fun z ↦ iteratedFDeriv ℝ 2 (fun y' ↦ helmholtzKernel E k (z - y')) y ![v, w])
              x (‖x‖⁻¹ • x) -
            I * k * iteratedFDeriv ℝ 2 (fun y' ↦ helmholtzKernel E k (x - y')) y ![v, w]))
        0 (cocompact (Ambient E)) K) ∧
      ∃ C : ℝ, ∀ y ∈ K, ∀ x : Ambient E, 2 * (⨆ z : K, ‖(z : Ambient E)‖) + 1 ≤ ‖x‖ →
        ‖x‖ ^ ((finrank ℝ E : ℝ) / 2) * ‖helmholtzKernel E k (x - y)‖ ≤ C := by
  sorry

/-- **Mean square on spheres** (README 1.3). -/
theorem integral_sphere_radiating {k : ℝ} (hk : 0 < k) {R₀ : ℝ} {u : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖}) (hrad : IsRadiating E k u) :
    (∀ r s, R₀ < r → R₀ < s →
      (∫ y, conj (u y) * fderiv ℝ u y (‖y‖⁻¹ • y) ∂boundaryMeasure (Metric.ball 0 r)).im =
        (∫ y, conj (u y) * fderiv ℝ u y (‖y‖⁻¹ • y) ∂boundaryMeasure (Metric.ball 0 s)).im) ∧
      (∀ r, R₀ < r →
        ∫ y, (‖fderiv ℝ u y (‖y‖⁻¹ • y)‖ ^ 2 + k ^ 2 * ‖u y‖ ^ 2)
            ∂boundaryMeasure (Metric.ball 0 r) =
          ∫ y, ‖fderiv ℝ u y (‖y‖⁻¹ • y) - I * k * u y‖ ^ 2 ∂boundaryMeasure (Metric.ball 0 r) +
            2 * k * (∫ y, conj (u y) * fderiv ℝ u y (‖y‖⁻¹ • y)
              ∂boundaryMeasure (Metric.ball 0 r)).im) ∧
      ∀ R, R₀ < R → ∃ C : ℝ, ∀ r, R ≤ r →
        ∫ y, ‖u y‖ ^ 2 ∂boundaryMeasure (Metric.ball 0 r) ≤ C := by
  sorry

/-- **Exterior representation** (README 1.3). -/
theorem helmholtz_representation_exterior {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {k : ℝ} (hk : 0 < k) {u f g : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u (closure D)ᶜ) (hrad : IsRadiating E k u)
    (hut : HasUniformTrace D 1 u f g) :
    (∀ x ∉ closure D, u x = ∫ y, (-(f y * fderiv ℝ (helmholtzKernel E k) (x - y)
        (outerUnitNormal D y)) - g y * helmholtzKernel E k (x - y)) ∂boundaryMeasure D) ∧
      ∀ x ∈ D, ∫ y, (-(f y * fderiv ℝ (helmholtzKernel E k) (x - y) (outerUnitNormal D y)) -
        g y * helmholtzKernel E k (x - y)) ∂boundaryMeasure D = 0 := by
  sorry

variable (E) in
/-- **The far-field pattern** (README 1.4): `lim_(r→∞) r^((d−1)/2) e^(−ikr) u(rω)`. -/
def farField (k : ℝ) (u : Ambient E → ℂ) (ω : Ambient E) : ℂ :=
  limUnder atTop fun r : ℝ ↦
    ((r ^ ((finrank ℝ E : ℝ) / 2) : ℝ) : ℂ) * cexp (-(I * k * r)) * u (r • ω)

variable (E) in
/-- The constant `γ_d = e^(iπ(3−d)/4) k^((d−3)/2) / (2 (2π)^((d−1)/2))` (README, Conventions). -/
def farFieldConst (k : ℝ) : ℂ :=
  cexp (I * Real.pi * (2 - (finrank ℝ E : ℂ)) / 4) *
    ((k ^ (((finrank ℝ E : ℝ) - 2) / 2) / (2 * (2 * Real.pi) ^ ((finrank ℝ E : ℝ) / 2)) : ℝ) : ℂ)

/-- **Kernel asymptotics** (README 1.4), uniformly in `y` in a compact set, and for every
derivative in `y`. -/
theorem helmholtzKernel_sub_isBigO {k : ℝ} (hk : 0 < k) {K : Set (Ambient E)}
    (hK : IsCompact K) :
    (∃ C R : ℝ, ∀ x : Ambient E, R ≤ ‖x‖ → ∀ y ∈ K,
      ‖helmholtzKernel E k (x - y) - farFieldConst E k * cexp (I * k * ‖x‖) *
          ((‖x‖ ^ (-((finrank ℝ E : ℝ) / 2)) : ℝ) : ℂ) * cexp (-(I * k * ⟪‖x‖⁻¹ • x, y⟫))‖ ≤
        C * ‖x‖ ^ (-((finrank ℝ E : ℝ) / 2) - 1)) ∧
      ∀ j : ℕ, ∃ C R : ℝ, ∀ x : Ambient E, R ≤ ‖x‖ → ∀ y ∈ K,
        ‖iteratedFDeriv ℝ j (fun y' ↦ helmholtzKernel E k (x - y')) y -
            (farFieldConst E k * cexp (I * k * ‖x‖) *
              ((‖x‖ ^ (-((finrank ℝ E : ℝ) / 2)) : ℝ) : ℂ)) •
              iteratedFDeriv ℝ j (fun y' ↦ cexp (-(I * k * ⟪‖x‖⁻¹ • x, y'⟫))) y‖ ≤
          C * ‖x‖ ^ (-((finrank ℝ E : ℝ) / 2) - 1) := by
  sorry

/-- **The far field of a radiating solution** (README 1.4): the limit exists, the expansion holds
uniformly, and the far field is given by the formula on every sphere `S_R`. -/
theorem farField_isBigO {k : ℝ} (hk : 0 < k) {R₀ : ℝ} {u : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖}) (hrad : IsRadiating E k u) :
    (∀ ω : Ambient E, ‖ω‖ = 1 → Tendsto (fun r : ℝ ↦
        ((r ^ ((finrank ℝ E : ℝ) / 2) : ℝ) : ℂ) * cexp (-(I * k * r)) * u (r • ω)) atTop
      (𝓝 (farField E k u ω))) ∧
      (∃ C R : ℝ, ∀ x : Ambient E, R ≤ ‖x‖ →
        ‖u x - cexp (I * k * ‖x‖) * ((‖x‖ ^ (-((finrank ℝ E : ℝ) / 2)) : ℝ) : ℂ) *
            farField E k u (‖x‖⁻¹ • x)‖ ≤ C * ‖x‖ ^ (-((finrank ℝ E : ℝ) / 2) - 1)) ∧
      ∀ R, R₀ < R → ∀ ω : Ambient E, ‖ω‖ = 1 →
        farField E k u ω = farFieldConst E k * ∫ y,
          (u y * fderiv ℝ (fun z : Ambient E ↦ cexp (-(I * k * ⟪ω, z⟫))) y (‖y‖⁻¹ • y) -
            fderiv ℝ u y (‖y‖⁻¹ • y) * cexp (-(I * k * ⟪ω, y⟫)))
          ∂boundaryMeasure (Metric.ball 0 R) := by
  sorry

/-- **The far field from the boundary of an obstacle** (README 1.4): under the hypotheses of the
exterior representation, the far-field formula holds on `∂D` with the boundary data. -/
theorem farField_eq_integral_frontier {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {k : ℝ} (hk : 0 < k) {u f g : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u (closure D)ᶜ) (hrad : IsRadiating E k u)
    (hut : HasUniformTrace D 1 u f g) (ω : Ambient E) (hω : ‖ω‖ = 1) :
    farField E k u ω = farFieldConst E k * ∫ y,
      (f y * fderiv ℝ (fun z : Ambient E ↦ cexp (-(I * k * ⟪ω, z⟫))) y (outerUnitNormal D y) -
        g y * cexp (-(I * k * ⟪ω, y⟫))) ∂boundaryMeasure D := by
  sorry

/-- **Derivatives** (README 1.4): `∂_v u` is radiating with far field `ik (ω·v) u_∞(ω)`, and
`∂_v u − ik (x̂·v) u = O(|x|^(−(d+1)/2))`. -/
theorem farField_fderiv {k : ℝ} (hk : 0 < k) {R₀ : ℝ} {u : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖}) (hrad : IsRadiating E k u) (v : Ambient E) :
    IsHelmholtzOn k (fun x ↦ fderiv ℝ u x v) {x | R₀ < ‖x‖} ∧
      IsRadiating E k (fun x ↦ fderiv ℝ u x v) ∧
      (∀ ω : Ambient E, ‖ω‖ = 1 →
        farField E k (fun x ↦ fderiv ℝ u x v) ω = I * k * ⟪ω, v⟫ * farField E k u ω) ∧
      ∃ C R : ℝ, ∀ x : Ambient E, R ≤ ‖x‖ →
        ‖fderiv ℝ u x v - I * k * ⟪‖x‖⁻¹ • x, v⟫ * u x‖ ≤
          C * ‖x‖ ^ (-((finrank ℝ E : ℝ) + 2) / 2) := by
  sorry

/-! ## Layer 2: radiating solutions outside a ball -/

/-- A **solid harmonic of degree `l`** (README 2.1). -/
def IsSolidHarmonic (l : ℕ) (p : Ambient E → ℂ) : Prop :=
  ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) p ∧ Laplacian.laplacian p = 0 ∧
    ∀ (t : ℝ) (x : Ambient E), p (t • x) = (t : ℂ) ^ l * p x

open Classical in
variable (E) in
/-- **The outgoing spherical wave** `v_(l,p)(x) = |x|^(−l−ν) H⁽¹⁾_(l+ν)(k|x|) p(x)` (README 2.1). -/
def sphericalWave (k : ℝ) (l : ℕ) (p : Ambient E → ℂ) (x : Ambient E) : ℂ :=
  if x = 0 then 0 else
    ((‖x‖ ^ (-((l : ℝ) + besselIndex E)) : ℝ) : ℂ) *
      hankelH1 ((l : ℝ) + besselIndex E) (k * ‖x‖) * p x

variable (E) in
/-- **The regular spherical wave** `w_(l,p)(x) = |x|^(−l−ν) J_(l+ν)(k|x|) p(x)` (README 2.1), in the
entire form `(k/2)^μ ₀F̃₁(μ + 1; −(k|x|/2)²)` of `|x|^(−μ) J_μ(k|x|)`, `μ = l + ν`. -/
def regularWave (k : ℝ) (l : ℕ) (p : Ambient E → ℂ) (x : Ambient E) : ℂ :=
  ((k / 2 : ℝ) : ℂ) ^ (((l : ℝ) + besselIndex E : ℝ) : ℂ) *
    Complex.regularizedHGFun (0 : Multiset ℂ)
      ({(((l : ℝ) + besselIndex E : ℝ) : ℂ) + 1} : Multiset ℂ)
      (-((k * ‖x‖ / 2 : ℝ) : ℂ) ^ 2) * p x

/-- **Outgoing waves** (README 2.1). -/
theorem sphericalWave_helmholtz {k : ℝ} (hk : 0 < k) {l : ℕ} {p : Ambient E → ℂ}
    (hp : IsSolidHarmonic l p) :
    IsHelmholtzOn k (sphericalWave E k l p) {0}ᶜ ∧ IsRadiating E k (sphericalWave E k l p) ∧
      ∀ ω : Ambient E, ‖ω‖ = 1 → farField E k (sphericalWave E k l p) ω =
        (((2 / (Real.pi * k)) ^ (1 / 2 : ℝ) : ℝ) : ℂ) *
          cexp (-(I * Real.pi * (2 * l + finrank ℝ E) / 4)) * p ω := by
  sorry

/-- **Regular waves** (README 2.1). -/
theorem regularWave_helmholtz {k : ℝ} (hk : 0 < k) {l : ℕ} {p : Ambient E → ℂ}
    (hp : IsSolidHarmonic l p) :
    ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (regularWave E k l p) ∧
      IsHelmholtzOn k (regularWave E k l p) univ := by
  sorry

/-- **The uniform bound** (README 2.2): for `0 < v₀ < u₀`,
`|J_(ν+m)(v) H⁽¹⁾_(ν+m)(u)| ≤ C (v₀/u₀)^m` for every `m`, `0 ≤ v ≤ v₀` and `u ≥ u₀`. -/
theorem norm_besselJ_mul_hankelH1_le (hE : 1 ≤ finrank ℝ E) {v₀ u₀ : ℝ} (hv₀ : 0 < v₀)
    (hvu : v₀ < u₀) :
    ∃ C : ℝ, ∀ (m : ℕ) (v u : ℝ), 0 ≤ v → v ≤ v₀ → u₀ ≤ u →
      ‖Complex.besselJ ((besselIndex E + m : ℝ) : ℂ) (v : ℂ) *
          hankelH1 ((besselIndex E + m : ℝ) : ℂ) (u : ℂ)‖ ≤ C * (v₀ / u₀) ^ m := by
  sorry

/-- **The uniform bound for derivatives** (README 2.2): on `v₁ ≤ v ≤ v₀` with `v₁ > 0`, the
derivatives of order `j` in `(v, u)` are bounded by `C_j (1 + m)^j (v₀/u₀)^m`. -/
theorem norm_iteratedFDeriv_besselJ_mul_hankelH1_le (hE : 1 ≤ finrank ℝ E) {v₁ v₀ u₀ : ℝ}
    (hv₁ : 0 < v₁) (hv₁₀ : v₁ ≤ v₀) (hvu : v₀ < u₀) (j : ℕ) :
    ∃ C : ℝ, ∀ (m : ℕ) (v u : ℝ), v₁ ≤ v → v ≤ v₀ → u₀ ≤ u →
      ‖iteratedFDeriv ℝ j (fun q : ℝ × ℝ ↦
          Complex.besselJ ((besselIndex E + m : ℝ) : ℂ) (q.1 : ℂ) *
            hankelH1 ((besselIndex E + m : ℝ) : ℂ) (q.2 : ℂ)) (v, u)‖ ≤
        C * (1 + m) ^ j * (v₀ / u₀) ^ m := by
  sorry

/-- **The uniform bound up to `v = 0`** (README 2.2), for
`₀F̃₁(ν + m + 1; −v²/4) = 2^(ν+m) v^(−ν−m) J_(ν+m)(v)` (`Complex.besselJ_def`): on `0 ≤ v ≤ v₀`
and `u ≥ u₀` the derivatives of order `j` of its product with `H⁽¹⁾_(ν+m)(u)` are bounded by
`C_j (1 + m)^j (2/u₀)^m`. -/
theorem norm_iteratedFDeriv_regularizedHGFun_mul_hankelH1_le (hE : 1 ≤ finrank ℝ E) {v₀ u₀ : ℝ}
    (hv₀ : 0 < v₀) (hu₀ : 0 < u₀) (j : ℕ) :
    ∃ C : ℝ, ∀ (m : ℕ) (v u : ℝ), 0 ≤ v → v ≤ v₀ → u₀ ≤ u →
      ‖iteratedFDeriv ℝ j (fun q : ℝ × ℝ ↦
          Complex.regularizedHGFun (0 : Multiset ℂ)
              ({((besselIndex E + m : ℝ) : ℂ) + 1} : Multiset ℂ) (-((q.1 / 2 : ℝ) : ℂ) ^ 2) *
            hankelH1 ((besselIndex E + m : ℝ) : ℂ) (q.2 : ℂ)) (v, u)‖ ≤
        C * (1 + m) ^ j * (2 / u₀) ^ m := by
  sorry

/-- **Expansion outside a ball** (README 2.2): existence with uniform absolute convergence of
every series of derivatives, uniqueness of the coefficients, and the far field. -/
theorem hasSum_sphericalWave_of_isRadiating {k : ℝ} (hk : 0 < k) {R₀ : ℝ}
    {u : Ambient E → ℂ} (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖}) (hrad : IsRadiating E k u) :
    ∃ p : ℕ → Ambient E → ℂ, (∀ l, IsSolidHarmonic l (p l)) ∧
      (∀ x : Ambient E, R₀ < ‖x‖ → HasSum (fun l ↦ sphericalWave E k l (p l) x) (u x)) ∧
      (∀ R, R₀ < R → ∀ j : ℕ, ∃ M : ℕ → ℝ, Summable M ∧ ∀ l (x : Ambient E), R ≤ ‖x‖ →
        ‖iteratedFDeriv ℝ j (sphericalWave E k l (p l)) x‖ ≤ M l) ∧
      (∀ q : ℕ → Ambient E → ℂ, (∀ l, IsSolidHarmonic l (q l)) →
        (∀ x : Ambient E, R₀ < ‖x‖ → HasSum (fun l ↦ sphericalWave E k l (q l) x) (u x)) →
        (∀ R, R₀ < R → ∃ M : ℕ → ℝ, Summable M ∧ ∀ l (x : Ambient E), R ≤ ‖x‖ →
          ‖sphericalWave E k l (q l) x‖ ≤ M l) → q = p) ∧
      (∀ ω : Ambient E, ‖ω‖ = 1 → HasSum (fun l : ℕ ↦
        (((2 / (Real.pi * k)) ^ (1 / 2 : ℝ) : ℝ) : ℂ) *
          cexp (-(I * Real.pi * (2 * l + finrank ℝ E) / 4)) * p l ω) (farField E k u ω)) ∧
      ∃ M : ℕ → ℝ, Summable M ∧ ∀ l (ω : Ambient E), ‖ω‖ = 1 → ‖p l ω‖ ≤ M l := by
  sorry

/-- **Expansion inside a ball** (README 2.2). -/
theorem hasSum_regularWave_of_helmholtz {k : ℝ} (hk : 0 < k) {R : ℝ} {u : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u (Metric.ball 0 R)) :
    ∃ q : ℕ → Ambient E → ℂ, (∀ l, IsSolidHarmonic l (q l)) ∧
      (∀ x ∈ Metric.ball (0 : Ambient E) R, HasSum (fun l ↦ regularWave E k l (q l) x) (u x)) ∧
      ∀ K ⊆ Metric.ball (0 : Ambient E) R, IsCompact K → ∀ j : ℕ, ∃ M : ℕ → ℝ, Summable M ∧
        ∀ l, ∀ x ∈ K, ‖iteratedFDeriv ℝ j (regularWave E k l (q l)) x‖ ≤ M l := by
  sorry

/-- **The Atkinson–Wilcox expansion in `ℝ³`** (README 2.3). The coefficients `F_m` are written
as functions of degree `0` on `{x ≠ 0}`, so `Δ (F (m − 1))` on the unit sphere is `Δ_S F_(m−1)`. -/
theorem hasSum_atkinsonWilcox (hE : finrank ℝ E = 2) {k : ℝ} (hk : 0 < k) {R₀ : ℝ}
    {u : Ambient E → ℂ} (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖}) (hrad : IsRadiating E k u) :
    ∃ F : ℕ → Ambient E → ℂ,
      (∀ m, ContDiffOn ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (F m) {0}ᶜ ∧
        ∀ (t : ℝ) (x : Ambient E), 0 < t → F m (t • x) = F m x) ∧
      (∀ x : Ambient E, R₀ < ‖x‖ → HasSum (fun m ↦ F m x * ((‖x‖ ^ m)⁻¹ : ℝ))
        (u x * ‖x‖ * cexp (-(I * k * ‖x‖)))) ∧
      (∀ R, R₀ < R → ∀ j : ℕ, ∃ M : ℕ → ℝ, Summable M ∧ ∀ m (x : Ambient E), R ≤ ‖x‖ →
        ‖iteratedFDeriv ℝ j (fun y : Ambient E ↦ cexp (I * k * ‖y‖) / ‖y‖ * F m y *
          ((‖y‖ ^ m)⁻¹ : ℝ)) x‖ ≤ M m) ∧
      (∀ ω : Ambient E, ‖ω‖ = 1 → F 0 ω = farField E k u ω) ∧
      ∀ m ≥ 1, ∀ ω : Ambient E, ‖ω‖ = 1 →
        2 * I * k * m * F m ω = m * (m - 1) * F (m - 1) ω + Laplacian.laplacian (F (m - 1)) ω := by
  sorry

/-- Polar coordinates `x = (r cos θ, r sin θ e)` in the plane (README 2.4). -/
def polar (e : E) (r θ : ℝ) : Ambient E :=
  WithLp.toLp 2 (r * Real.cos θ, (r * Real.sin θ) • e)

/-- **Karp's expansion in `ℝ²`** (README 2.4). -/
theorem hasSum_karp (hE : finrank ℝ E = 1) {e : E} (he : ‖e‖ = 1) {k : ℝ} (hk : 0 < k)
    {R₀ : ℝ} {u : Ambient E → ℂ} (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖})
    (hrad : IsRadiating E k u) :
    ∃ F G : ℕ → ℝ → ℂ,
      (∀ l, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (F l) ∧ Function.Periodic (F l) (2 * Real.pi) ∧
        ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (G l) ∧ Function.Periodic (G l) (2 * Real.pi)) ∧
      (∀ r θ, R₀ < r → HasSum (fun l ↦ hankelH1 0 (k * r) * F l θ * ((r ^ l)⁻¹ : ℝ) +
        hankelH1 1 (k * r) * G l θ * ((r ^ l)⁻¹ : ℝ)) (u (polar e r θ))) ∧
      (∀ R, R₀ < R → ∀ j : ℕ, ∃ M : ℕ → ℝ, Summable M ∧ ∀ l r θ, R ≤ r →
        ‖iteratedFDeriv ℝ j (fun q : ℝ × ℝ ↦ hankelH1 0 (k * q.1) * F l q.2 * ((q.1 ^ l)⁻¹ : ℝ) +
          hankelH1 1 (k * q.1) * G l q.2 * ((q.1 ^ l)⁻¹ : ℝ)) (r, θ)‖ ≤ M l) ∧
      (∀ l θ, 2 * k * (l + 1) * G (l + 1) θ = l ^ 2 * F l θ + deriv (deriv (F l)) θ) ∧
      (∀ l θ, 2 * k * (l + 1) * F (l + 1) θ =
        -((l + 1) ^ 2 * G l θ) - deriv (deriv (G l)) θ) ∧
      (∀ θ, F 0 θ = (((Real.pi * k / 2) ^ (1 / 2 : ℝ) : ℝ) : ℂ) * cexp (I * Real.pi / 4) *
        (farField E k u (polar e 1 θ) + farField E k u (polar e 1 (θ + Real.pi))) / 2) ∧
      ∀ θ, G 0 θ = (((Real.pi * k / 2) ^ (1 / 2 : ℝ) : ℝ) : ℂ) * cexp (I * Real.pi / 4) *
        (farField E k u (polar e 1 (θ + Real.pi)) - farField E k u (polar e 1 θ)) / (2 * I) := by
  sorry

/-! ## Layer 3: Rellich's lemma and uniqueness -/

/-- **Rellich's lemma** (README 3.1), with no radiation condition. -/
theorem eq_zero_of_tendsto_integral_sphere {k : ℝ} (hk : 0 < k) {R₀ : ℝ}
    {u : Ambient E → ℂ} (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖})
    (h : Tendsto (fun r ↦ ∫ y, ‖u y‖ ^ 2 ∂boundaryMeasure (Metric.ball (0 : Ambient E) r)) atTop
      (𝓝 0)) :
    ∀ x : Ambient E, R₀ < ‖x‖ → u x = 0 := by
  sorry

/-- **Rellich's lemma on a connected exterior** (README 3.1). -/
theorem eq_zero_of_isPreconnected {k : ℝ} (hk : 0 < k) {R₀ : ℝ} {U : Set (Ambient E)}
    (hU : IsOpen U) (hUc : IsPreconnected U) (hRU : {x | R₀ < ‖x‖} ⊆ U) {u : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u U)
    (h : Tendsto (fun r ↦ ∫ y, ‖u y‖ ^ 2 ∂boundaryMeasure (Metric.ball (0 : Ambient E) r)) atTop
      (𝓝 0)) :
    EqOn u 0 U := by
  sorry

/-- **The far field determines the field** (README 3.1). -/
theorem eq_zero_of_farField_eq_zero {k : ℝ} (hk : 0 < k) {R₀ : ℝ} {u : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖}) (hrad : IsRadiating E k u)
    (h : ∀ ω : Ambient E, ‖ω‖ = 1 → farField E k u ω = 0) :
    ∀ x : Ambient E, R₀ < ‖x‖ → u x = 0 := by
  sorry

/-- **Uniqueness under a sign condition** (README 3.2). -/
theorem eq_zero_of_im_integral_le {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    {u f g : Ambient E → ℂ} (hu : IsHelmholtzOn k u (closure D)ᶜ) (hrad : IsRadiating E k u)
    (hut : HasUniformTrace D 1 u f g)
    (h : (∫ y, conj (f y) * g y ∂boundaryMeasure D).im ≤ 0) :
    EqOn u 0 (closure D)ᶜ := by
  sorry

/-- **The exterior Neumann problem has at most one solution** (README 3.2). -/
theorem eq_zero_of_exterior_neumann {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    {u f : Ambient E → ℂ} (hu : IsHelmholtzOn k u (closure D)ᶜ) (hrad : IsRadiating E k u)
    (hut : HasUniformTrace D 1 u f 0) :
    EqOn u 0 (closure D)ᶜ := by
  sorry

/-- **The exterior impedance problem has at most one solution** (README 3.2): `g + iλf = 0` with
`λ ≥ 0` continuous. -/
theorem eq_zero_of_exterior_impedance {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    {u f g : Ambient E → ℂ} {lam : Ambient E → ℝ} (hlam : ContinuousOn lam (frontier D))
    (hlam0 : ∀ y ∈ frontier D, 0 ≤ lam y) (hu : IsHelmholtzOn k u (closure D)ᶜ)
    (hrad : IsRadiating E k u) (hut : HasUniformTrace D 1 u f g)
    (himp : ∀ y ∈ frontier D, g y + I * lam y * f y = 0) :
    EqOn u 0 (closure D)ᶜ := by
  sorry

/-- **Regularity at a Dirichlet boundary** (README 3.3): `u` and `∇u` extend continuously near
`∂D`, and `u` has boundary values `0` and a normal derivative in the uniform sense. Here `U` is
`D` with `s = −1`, or `(closure D)ᶜ` with `s = 1`. -/
theorem exists_extension_of_eq_zero_on_frontier {D U : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {s : ℝ} (hU : (U = D ∧ s = -1) ∨ (U = (closure D)ᶜ ∧ s = 1))
    {k : ℝ} (hk : 0 < k) {u : Ambient E → ℂ} (hu : IsHelmholtzOn k u U)
    (hcont : ContinuousOn u (closure U)) (h0 : ∀ y ∈ frontier D, u y = 0) :
    ∃ V ∈ 𝓝ˢ (frontier D), (∃ G : Ambient E → (Ambient E →L[ℝ] ℂ),
      ContinuousOn G (closure U ∩ V) ∧ EqOn G (fderiv ℝ u) (U ∩ V)) ∧
      ∃ g : Ambient E → ℂ, HasUniformTrace D s u 0 g := by
  sorry

/-- **Exterior Dirichlet uniqueness** (README 3.3). -/
theorem eq_zero_of_exterior_dirichlet {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    {u : Ambient E → ℂ} (hu : IsHelmholtzOn k u (closure D)ᶜ) (hrad : IsRadiating E k u)
    (hcont : ContinuousOn u (closure (closure D)ᶜ)) (h0 : ∀ y ∈ frontier D, u y = 0) :
    EqOn u 0 (closure D)ᶜ := by
  sorry

/-! ## Layer 4: Helmholtz layer potentials on `C²` boundaries -/

variable (E) in
/-- **The Helmholtz single-layer potential** `S_k φ(x) = ∫ Φ_k(x − y) φ(y) ds(y)` (README 4.1). -/
def helmholtzSingleLayer (σ : Measure (Ambient E)) (k : ℝ) (φ : Ambient E → ℂ)
    (x : Ambient E) : ℂ :=
  ∫ y, helmholtzKernel E k (x - y) * φ y ∂σ

variable (E) in
/-- **The Helmholtz double-layer potential** `D_k φ(x) = ∫ ∂_(ν(y)) Φ_k(x − y) φ(y) ds(y)`
(README 4.1). -/
def helmholtzDoubleLayer (σ : Measure (Ambient E)) (ν : Ambient E → Ambient E) (k : ℝ)
    (φ : Ambient E → ℂ) (x : Ambient E) : ℂ :=
  ∫ y, -fderiv ℝ (helmholtzKernel E k) (x - y) (ν y) * φ y ∂σ

variable (E) in
/-- The boundary operator `K'_k φ(x) = ∫ ∂_(ν(x)) Φ_k(x − y) φ(y) ds(y)` (README, Conventions). -/
def helmholtzAdjointDoubleLayer (σ : Measure (Ambient E)) (ν : Ambient E → Ambient E) (k : ℝ)
    (φ : Ambient E → ℂ) (x : Ambient E) : ℂ :=
  ∫ y, fderiv ℝ (helmholtzKernel E k) (x - y) (ν x) * φ y ∂σ

variable {D : Set (Ambient E)}

/-- **Off the boundary** (README 4.1). -/
theorem helmholtz_layerPotentials (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k) [CompactSpace (frontier D)]
    (φ : C(frontier D, ℂ)) :
    IsHelmholtzOn k (helmholtzSingleLayer E (boundaryMeasure D) k (extendBoundary φ))
        (frontier D)ᶜ ∧
      IsHelmholtzOn k (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
        (extendBoundary φ)) (frontier D)ᶜ ∧
      IsRadiating E k (helmholtzSingleLayer E (boundaryMeasure D) k (extendBoundary φ)) ∧
      IsRadiating E k (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
        (extendBoundary φ)) := by
  sorry

/-- **Far fields of the potentials** (README 4.1). -/
theorem farField_layerPotentials (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k) [CompactSpace (frontier D)]
    (φ : C(frontier D, ℂ)) (ω : Ambient E)
    (hω : ‖ω‖ = 1) :
    farField E k (helmholtzSingleLayer E (boundaryMeasure D) k (extendBoundary φ)) ω =
        farFieldConst E k * ∫ y, cexp (-(I * k * ⟪ω, y⟫)) * extendBoundary φ y
          ∂boundaryMeasure D ∧
      farField E k (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
          (extendBoundary φ)) ω =
        -(I * k * farFieldConst E k) * ∫ y, ⟪outerUnitNormal D y, ω⟫ *
          cexp (-(I * k * ⟪ω, y⟫)) * extendBoundary φ y ∂boundaryMeasure D := by
  sorry

/-- **The single layer is continuous** (README 4.1). -/
theorem continuous_helmholtzSingleLayer (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k) [CompactSpace (frontier D)]
    (φ : C(frontier D, ℂ)) :
    Continuous (helmholtzSingleLayer E (boundaryMeasure D) k (extendBoundary φ)) := by
  sorry

/-- **Uniform jump of the Helmholtz double layer** (README 4.2). -/
theorem tendstoUniformly_helmholtzDoubleLayer (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k) [CompactSpace (frontier D)]
    (φ : C(frontier D, ℂ)) :
    TendstoUniformly (fun (h : ℝ) (x : frontier D) ↦ helmholtzDoubleLayer E (boundaryMeasure D)
        (outerUnitNormal D) k (extendBoundary φ) (x - h • outerUnitNormal D x))
      (fun x ↦ helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
        (extendBoundary φ) x - φ x / 2) (𝓝[>] 0) ∧
      TendstoUniformly (fun (h : ℝ) (x : frontier D) ↦ helmholtzDoubleLayer E (boundaryMeasure D)
          (outerUnitNormal D) k (extendBoundary φ) (x + h • outerUnitNormal D x))
        (fun x ↦ helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
          (extendBoundary φ) x + φ x / 2) (𝓝[>] 0) ∧
      (∃ G : Ambient E → ℂ, ContinuousOn G (closure D) ∧
        EqOn G (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
          (extendBoundary φ)) D) ∧
      ∃ G : Ambient E → ℂ, ContinuousOn G (closure (closure D)ᶜ) ∧
        EqOn G (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
          (extendBoundary φ)) (closure D)ᶜ := by
  sorry

/-- **Uniform jump of the normal derivative of the Helmholtz single layer** (README 4.2). -/
theorem tendstoUniformly_normalDerivative_helmholtzSingleLayer (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k)
    [CompactSpace (frontier D)] (φ : C(frontier D, ℂ)) :
    TendstoUniformly (fun (h : ℝ) (x : frontier D) ↦
        fderiv ℝ (helmholtzSingleLayer E (boundaryMeasure D) k (extendBoundary φ))
          (x - h • outerUnitNormal D x) (outerUnitNormal D x))
      (fun x ↦ helmholtzAdjointDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
        (extendBoundary φ) x + φ x / 2) (𝓝[>] 0) ∧
      TendstoUniformly (fun (h : ℝ) (x : frontier D) ↦
          fderiv ℝ (helmholtzSingleLayer E (boundaryMeasure D) k (extendBoundary φ))
            (x + h • outerUnitNormal D x) (outerUnitNormal D x))
        (fun x ↦ helmholtzAdjointDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
          (extendBoundary φ) x - φ x / 2) (𝓝[>] 0) := by
  sorry

/-- **The normal derivative of the Helmholtz double layer has no jump**, uniformly
(README 4.2). -/
theorem tendstoUniformly_normalDerivative_helmholtzDoubleLayer_sub (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k)
    [CompactSpace (frontier D)] (φ : C(frontier D, ℂ)) :
    TendstoUniformly (fun (h : ℝ) (x : frontier D) ↦
        fderiv ℝ (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
            (extendBoundary φ)) (x + h • outerUnitNormal D x) (outerUnitNormal D x) -
          fderiv ℝ (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
            (extendBoundary φ)) (x - h • outerUnitNormal D x) (outerUnitNormal D x)) 0
      (𝓝[>] 0) := by
  sorry

/-- **Compactness and adjointness** (README 4.2): `S_k`, `K_k`, `K'_k` are compact integral
operators on `C(∂D, ℂ)`; `K_k`, `K'_k` are adjoint and `S_k` is self-adjoint for `∫ φ ψ ds`. -/
theorem exists_helmholtzBoundaryOperators (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k)
    [CompactSpace (frontier D)] :
    ∃ S A B : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ),
      IsKernelOperator (surfaceMeasure D)
          (fun x y : frontier D ↦ helmholtzKernel E k ((x : Ambient E) - y)) S ∧
        IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
          -fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D y)) A ∧
        IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
          fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D x)) B ∧
        IsCompactOperator S ∧ IsCompactOperator A ∧ IsCompactOperator B ∧
        (∀ φ ψ, ∫ x, A φ x * ψ x ∂surfaceMeasure D = ∫ x, φ x * B ψ x ∂surfaceMeasure D) ∧
        ∀ φ ψ, ∫ x, S φ x * ψ x ∂surfaceMeasure D = ∫ x, φ x * S ψ x ∂surfaceMeasure D := by
  sorry

/-- Copy of BIE §2.6: `f` is the restriction to `s` of a `C¹` function whose derivative is
`α`-Hölder on `s`, the class `C^{1,α}` of a boundary function. -/
def IsC1HolderOn (s : Set (Ambient E)) (α : ℝ≥0) (f : Ambient E → ℝ) : Prop :=
  ∃ F : Ambient E → ℝ, ContDiff ℝ 1 F ∧ (∃ C : ℝ≥0, HolderOnWith C α (fderiv ℝ F) s) ∧ EqOn F f s

/-- **The Helmholtz hypersingular operator `T_k`** (README 4.3): for a real density of class
`C^{1,α}` the normal derivatives of `D_k φ` converge uniformly from both sides to one `α`-Hölder
limit. -/
theorem tendstoUniformly_normalDerivative_helmholtzDoubleLayer_of_isC1HolderOn (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k)
    [CompactSpace (frontier D)] {α : ℝ≥0} (hα : 0 < α) (hα1 : α < 1) {φ : Ambient E → ℝ}
    (hφ : IsC1HolderOn (frontier D) α φ) :
    ∃ T : frontier D → ℂ, (∃ C : ℝ≥0, HolderWith C α T) ∧
      TendstoUniformly (fun (h : ℝ) (x : frontier D) ↦
        fderiv ℝ (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
          (fun y ↦ (φ y : ℂ))) (x - h • outerUnitNormal D x) (outerUnitNormal D x)) T (𝓝[>] 0) ∧
      TendstoUniformly (fun (h : ℝ) (x : frontier D) ↦
        fderiv ℝ (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
          (fun y ↦ (φ y : ℂ))) (x + h • outerUnitNormal D x) (outerUnitNormal D x)) T
        (𝓝[>] 0) := by
  sorry

variable (E) in
/-- The kernel `κ_k(x, y) = ∂_(ν(x)) ∂_(ν(y)) (Φ_k − Φ_0)(x − y)` of `T_k − T_0` (README 4.3). -/
def hypersingularDifferenceKernel (ν : Ambient E → Ambient E) (k : ℝ) (x y : Ambient E) : ℂ :=
  fderiv ℝ (fun x' ↦ -fderiv ℝ (fun z ↦ helmholtzKernel E k z - (laplaceKernel E z : ℂ))
    (x' - y) (ν y)) x (ν x)

/-- **`T_k − T_0` is compact** (README 4.3): `κ_k` defines a compact integral operator on
`C(∂D, ℂ)`, and for a real `C^{1,α}` density the difference of the normal derivatives of `D_k φ`
and `D_0 φ` from inside converges uniformly to `∫ κ_k(x, y) φ(y) ds(y)`. -/
theorem tendstoUniformly_helmholtzHypersingular_sub (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k)
    [CompactSpace (frontier D)] {α : ℝ≥0} (hα : 0 < α) (hα1 : α < 1) :
    (∃ A : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ), IsKernelOperator (surfaceMeasure D)
        (fun x y : frontier D ↦ hypersingularDifferenceKernel E (outerUnitNormal D) k x y) A ∧
        IsCompactOperator A) ∧
      ∀ φ : Ambient E → ℝ, IsC1HolderOn (frontier D) α φ →
        TendstoUniformly (fun (h : ℝ) (x : frontier D) ↦
          fderiv ℝ (helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
              (fun y ↦ (φ y : ℂ))) (x - h • outerUnitNormal D x) (outerUnitNormal D x) -
            ((fderiv ℝ (doubleLayerPotential (boundaryMeasure D) (outerUnitNormal D) φ)
              (x - h • outerUnitNormal D x) (outerUnitNormal D x) : ℝ) : ℂ))
          (fun x ↦ ∫ y, hypersingularDifferenceKernel E (outerUnitNormal D) k x y * (φ y : ℂ)
            ∂surfaceMeasure D) (𝓝[>] 0) := by
  sorry

/-- **Interior Neumann eigenvalues** (README 4.4): for an obstacle (connected exterior),
`φ/2 + K_k φ = 0` has a nonzero solution if and only if `k²` is an interior Neumann
eigenvalue. -/
theorem ker_half_add_helmholtzK_ne_bot_iff (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hc : IsConnected (closure D)ᶜ) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k)
    [CompactSpace (frontier D)]
    {A : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hA : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      -fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D y)) A) :
    (∃ φ : C(frontier D, ℂ), φ ≠ 0 ∧ (1 / 2 : ℂ) • φ + A φ = 0) ↔
      ∃ u f : Ambient E → ℂ, IsHelmholtzOn k u D ∧ HasUniformTrace D (-1) u f 0 ∧
        ¬ EqOn u 0 D := by
  sorry

/-- **Interior Dirichlet eigenvalues** (README 4.4): for an obstacle (connected exterior),
`φ/2 − K'_k φ = 0` has a nonzero solution if and only if `k²` is an interior Dirichlet
eigenvalue. The eigenfunction is encoded with zero boundary values and a normal derivative in the
sense of uniform convergence, which a solution continuous on `closure D` and vanishing on `∂D`
has by the regularity of 3.3. -/
theorem ker_half_sub_helmholtzK'_ne_bot_iff (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hc : IsConnected (closure D)ᶜ) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k)
    [CompactSpace (frontier D)]
    {B : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hB : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D x)) B) :
    (∃ φ : C(frontier D, ℂ), φ ≠ 0 ∧ (1 / 2 : ℂ) • φ - B φ = 0) ↔
      ∃ u g : Ambient E → ℂ, IsHelmholtzOn k u D ∧ HasUniformTrace D (-1) u 0 g ∧
        ¬ EqOn u 0 D := by
  sorry

/-- **Equal dimensions** (README 4.4). -/
theorem finrank_ker_half_add_helmholtzK (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k) [CompactSpace (frontier D)]
    {A B : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hA : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      -fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D y)) A)
    (hB : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D x)) B) :
    let C := C(frontier D, ℂ)
    let P : C →L[ℂ] C := (1 / 2 : ℂ) • ContinuousLinearMap.id ℂ C
    FiniteDimensional ℂ (LinearMap.ker ((P + A : C →L[ℂ] C) : C →ₗ[ℂ] C)) ∧
      FiniteDimensional ℂ (LinearMap.ker ((P + B : C →L[ℂ] C) : C →ₗ[ℂ] C)) ∧
      finrank ℂ (LinearMap.ker ((P + A : C →L[ℂ] C) : C →ₗ[ℂ] C)) =
        finrank ℂ (LinearMap.ker ((P + B : C →L[ℂ] C) : C →ₗ[ℂ] C)) ∧
      FiniteDimensional ℂ (LinearMap.ker ((P - A : C →L[ℂ] C) : C →ₗ[ℂ] C)) ∧
      FiniteDimensional ℂ (LinearMap.ker ((P - B : C →L[ℂ] C) : C →ₗ[ℂ] C)) ∧
      finrank ℂ (LinearMap.ker ((P - A : C →L[ℂ] C) : C →ₗ[ℂ] C)) =
        finrank ℂ (LinearMap.ker ((P - B : C →L[ℂ] C) : C →ₗ[ℂ] C)) := by
  sorry

/-! ## Layer 5: existence at every wave number -/

/-- **The Brakhage–Werner equation** (README 5.1): `1/2 + K_k − iη S_k` is bijective on
`C(∂D, ℂ)` for real `η ≠ 0`. -/
theorem existsUnique_brakhageWerner (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hc : IsConnected (closure D)ᶜ) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ}
    (hk : 0 < k) [CompactSpace (frontier D)] {η : ℝ} (hη : η ≠ 0)
    {S A : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hS : IsKernelOperator (surfaceMeasure D)
      (fun x y : frontier D ↦ helmholtzKernel E k ((x : Ambient E) - y)) S)
    (hA : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      -fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D y)) A) :
    Function.Bijective
      ((1 / 2 : ℂ) • ContinuousLinearMap.id ℂ C(frontier D, ℂ) + A - (I * η) • S) := by
  sorry

/-- **The exterior Dirichlet problem** (README 5.1). -/
theorem existsUnique_exterior_dirichlet (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hc : IsConnected (closure D)ᶜ) (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ}
    (hk : 0 < k) [CompactSpace (frontier D)] (f : C(frontier D, ℂ)) :
    ∃ u : Ambient E → ℂ, IsHelmholtzOn k u (closure D)ᶜ ∧ IsRadiating E k u ∧
      (∃ G : Ambient E → ℂ, ContinuousOn G (closure (closure D)ᶜ) ∧ EqOn G u (closure D)ᶜ ∧
        ∀ y : frontier D, G y = f y) ∧
      ∀ v : Ambient E → ℂ, IsHelmholtzOn k v (closure D)ᶜ → IsRadiating E k v →
        (∃ G : Ambient E → ℂ, ContinuousOn G (closure (closure D)ᶜ) ∧ EqOn G v (closure D)ᶜ ∧
          ∀ y : frontier D, G y = f y) → EqOn v u (closure D)ᶜ := by
  sorry

/-- **The combined potential solves the Dirichlet problem** (README 5.1): if `φ` solves the
Brakhage–Werner equation with right side `f`, then `u = D_k φ − iη S_k φ` is the radiating
solution with boundary values `f`. -/
theorem exterior_dirichlet_eq_combinedPotential (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k) [CompactSpace (frontier D)]
    {η : ℝ} {S A : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hS : IsKernelOperator (surfaceMeasure D)
      (fun x y : frontier D ↦ helmholtzKernel E k ((x : Ambient E) - y)) S)
    (hA : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      -fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D y)) A)
    {f φ : C(frontier D, ℂ)}
    (hφ : ((1 / 2 : ℂ) • ContinuousLinearMap.id ℂ C(frontier D, ℂ) + A - (I * η) • S) φ = f)
    {u : Ambient E → ℂ}
    (hu : u = fun x ↦ helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
      (extendBoundary φ) x - I * η * helmholtzSingleLayer E (boundaryMeasure D) k
        (extendBoundary φ) x) :
    IsHelmholtzOn k u (closure D)ᶜ ∧ IsRadiating E k u ∧
      ∃ G : Ambient E → ℂ, ContinuousOn G (closure (closure D)ᶜ) ∧ EqOn G u (closure D)ᶜ ∧
        ∀ y : frontier D, G y = f y := by
  sorry

/-- **The regularizer** (README 5.2): `S_0` is injective on `C(∂D, ℂ)` in `ℝ³`; in `ℝ²` with
connected `∂D`, `R_a = S_0 + aP` is injective if and only if `a + c_D ≠ 0`, where `ψ₀` is the
natural charge and `c_D` the constant value of `S_0 ψ₀` on `∂D` (BIE §3.2). -/
theorem injective_regularizer (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    [CompactSpace (frontier D)] {R : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hR : IsKernelOperator (surfaceMeasure D)
      (fun x y : frontier D ↦ (laplaceKernel E ((x : Ambient E) - y) : ℂ)) R) :
    (finrank ℝ E = 2 → Function.Injective R) ∧
      (finrank ℝ E = 1 → IsConnected (frontier D) →
        ∀ (P : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)) (ψ₀ : C(frontier D, ℝ)) (c : ℝ) (a : ℂ),
          (∀ ψ x, P ψ x = ∫ y, ψ y ∂surfaceMeasure D) →
          ∫ y, ψ₀ y ∂surfaceMeasure D = 1 →
          (∀ x : frontier D, singleLayerPotential (boundaryMeasure D) (extendBoundary ψ₀) x = c) →
          (Function.Injective (R + a • P) ↔ a + c ≠ 0)) := by
  sorry

/-- **The Burton–Miller equation in `ℝ³`** (README 5.2): with `R = S_0`,
`K'_k ψ − ψ/2 + iη T_k R² ψ = g` has exactly one solution; `T_k R² ψ (x)` is the limit of the
normal derivative of `D_k R² ψ` at `x` from outside. -/
theorem existsUnique_burtonMiller (hE : finrank ℝ E = 2) (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    [CompactSpace (frontier D)] {η : ℝ} (hη : η ≠ 0)
    {R B : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hR : IsKernelOperator (surfaceMeasure D)
      (fun x y : frontier D ↦ (laplaceKernel E ((x : Ambient E) - y) : ℂ)) R)
    (hB : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D x)) B)
    (g : C(frontier D, ℂ)) :
    ∃! ψ : C(frontier D, ℂ), ∀ x : frontier D,
      Tendsto (fun h : ℝ ↦ fderiv ℝ (helmholtzDoubleLayer E (boundaryMeasure D)
          (outerUnitNormal D) k (extendBoundary (R (R ψ)))) (x + h • outerUnitNormal D x)
            (outerUnitNormal D x)) (𝓝[>] 0)
        (𝓝 ((g x - B ψ x + ψ x / 2) / (I * η))) := by
  sorry

/-- **The Burton–Miller equation in `ℝ²`** (README 5.2): for connected `∂D`, with the regularizer
`R_a = S_0 + aP`, where `P ψ = ∫ ψ ds`, `ψ₀` is the natural charge, `c` the value of `S_0 ψ₀` on
`∂D` and `a + c ≠ 0`, the equation `K'_k ψ − ψ/2 + iη T_k R_a² ψ = g` has exactly one solution. -/
theorem existsUnique_burtonMiller_plane (hE : finrank ℝ E = 1) (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) (hΓ : IsConnected (frontier D))
    {k : ℝ} (hk : 0 < k) [CompactSpace (frontier D)] {η : ℝ} (hη : η ≠ 0)
    {R B P : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hR : IsKernelOperator (surfaceMeasure D)
      (fun x y : frontier D ↦ (laplaceKernel E ((x : Ambient E) - y) : ℂ)) R)
    (hB : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D x)) B)
    (hP : ∀ ψ x, P ψ x = ∫ y, ψ y ∂surfaceMeasure D) {ψ₀ : C(frontier D, ℝ)} {c : ℝ}
    (hψ₀ : ∫ y, ψ₀ y ∂surfaceMeasure D = 1)
    (hc₀ : ∀ x : frontier D, singleLayerPotential (boundaryMeasure D) (extendBoundary ψ₀) x = c)
    {a : ℝ} (ha : a + c ≠ 0) (g : C(frontier D, ℂ)) :
    ∃! ψ : C(frontier D, ℂ), ∀ x : frontier D,
      Tendsto (fun h : ℝ ↦ fderiv ℝ (helmholtzDoubleLayer E (boundaryMeasure D)
          (outerUnitNormal D) k
            (extendBoundary ((R + (a : ℂ) • P) ((R + (a : ℂ) • P) ψ))))
            (x + h • outerUnitNormal D x) (outerUnitNormal D x)) (𝓝[>] 0)
        (𝓝 ((g x - B ψ x + ψ x / 2) / (I * η))) := by
  sorry

/-- **The combined potential solves the Neumann problem** (README 5.2): if `ψ` solves the
Burton–Miller equation with right side `g`, with a density `χ = R² ψ` of class `C^{1,α}` (real and
imaginary parts), then `u = S_k ψ + iη D_k χ` is the radiating solution with normal derivative
`g`. -/
theorem exterior_neumann_eq_combinedPotential (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) {k : ℝ} (hk : 0 < k) [CompactSpace (frontier D)]
    {η : ℝ} (hη : η ≠ 0) {B : C(frontier D, ℂ) →L[ℂ] C(frontier D, ℂ)}
    (hB : IsKernelOperator (surfaceMeasure D) (fun x y : frontier D ↦
      fderiv ℝ (helmholtzKernel E k) ((x : Ambient E) - y) (outerUnitNormal D x)) B)
    {α : ℝ≥0} (hα : 0 < α) (hα1 : α < 1) {g ψ χ : C(frontier D, ℂ)}
    (hχ : IsC1HolderOn (frontier D) α (fun y ↦ (extendBoundary χ y).re) ∧
      IsC1HolderOn (frontier D) α (fun y ↦ (extendBoundary χ y).im))
    (hψ : ∀ x : frontier D,
      Tendsto (fun h : ℝ ↦ fderiv ℝ (helmholtzDoubleLayer E (boundaryMeasure D)
          (outerUnitNormal D) k (extendBoundary χ)) (x + h • outerUnitNormal D x)
            (outerUnitNormal D x)) (𝓝[>] 0)
        (𝓝 ((g x - B ψ x + ψ x / 2) / (I * η))))
    {u : Ambient E → ℂ}
    (hu : u = fun x ↦ helmholtzSingleLayer E (boundaryMeasure D) k (extendBoundary ψ) x +
      I * η * helmholtzDoubleLayer E (boundaryMeasure D) (outerUnitNormal D) k
        (extendBoundary χ) x) :
    IsHelmholtzOn k u (closure D)ᶜ ∧ IsRadiating E k u ∧
      ∃ f, HasUniformTrace D 1 u f (extendBoundary g) := by
  sorry

/-- **The exterior Neumann problem** (README 5.2): in `ℝ³`, and in `ℝ²` with connected `∂D`. -/
theorem existsUnique_exterior_neumann (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hc : IsConnected (closure D)ᶜ)
    (hdim : finrank ℝ E = 2 ∨ (finrank ℝ E = 1 ∧ IsConnected (frontier D))) {k : ℝ}
    (hk : 0 < k) [CompactSpace (frontier D)] (g : C(frontier D, ℂ)) :
    ∃ u : Ambient E → ℂ, IsHelmholtzOn k u (closure D)ᶜ ∧ IsRadiating E k u ∧
      (∃ f, HasUniformTrace D 1 u f (extendBoundary g)) ∧
      ∀ v : Ambient E → ℂ, IsHelmholtzOn k v (closure D)ᶜ → IsRadiating E k v →
        (∃ f, HasUniformTrace D 1 v f (extendBoundary g)) → EqOn v u (closure D)ᶜ := by
  sorry

/-! ## Layer 6: Lipschitz obstacles -/

variable (E) in
/-- **The Dirichlet-to-Neumann multiplier of `S_R`** (README 6.1):
`z_l(R) = −ν/R + k H⁽¹⁾_(l+ν)′(kR)/H⁽¹⁾_(l+ν)(kR)`. -/
def dtnMultiplier (k : ℝ) (l : ℕ) (R : ℝ) : ℂ :=
  -(besselIndex E / R : ℝ) + k * deriv (hankelH1 ((l : ℝ) + besselIndex E)) (k * R) /
    hankelH1 ((l : ℝ) + besselIndex E) (k * R)

/-- **The exact Dirichlet-to-Neumann map** (README 6.1), mode by mode. -/
theorem hasSum_radialDeriv_dtn {k : ℝ} (hk : 0 < k) {R₀ : ℝ} {u : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u {x | R₀ < ‖x‖}) (hrad : IsRadiating E k u)
    {p : ℕ → Ambient E → ℂ} (hp : ∀ l, IsSolidHarmonic l (p l))
    (hsum : ∀ x : Ambient E, R₀ < ‖x‖ → HasSum (fun l ↦ sphericalWave E k l (p l) x) (u x))
    (hM : ∀ R, R₀ < R → ∃ M : ℕ → ℝ, Summable M ∧ ∀ l (x : Ambient E), R ≤ ‖x‖ →
      ‖sphericalWave E k l (p l) x‖ ≤ M l) :
    ∀ x : Ambient E, R₀ < ‖x‖ → HasSum (fun l ↦ dtnMultiplier E k l ‖x‖ *
      sphericalWave E k l (p l) x) (fderiv ℝ u x (‖x‖⁻¹ • x)) := by
  sorry

/-- **Imaginary part** (README 6.1): `Im z_l(R) = 2/(πR |H⁽¹⁾_(l+ν)(kR)|²) > 0`. -/
theorem im_dtnMultiplier {k : ℝ} (hk : 0 < k) (l : ℕ) {R : ℝ} (hR : 0 < R) :
    (dtnMultiplier E k l R).im =
      2 / (Real.pi * R * ‖hankelH1 ((l : ℝ) + besselIndex E) (k * R)‖ ^ 2) ∧
      0 < (dtnMultiplier E k l R).im := by
  sorry

/-- **Large degree** (README 6.1): `z_l(R) + (l + d − 2)/R = O(1/l)`. -/
theorem dtnMultiplier_add_isBigO {k : ℝ} (hk : 0 < k) {R : ℝ} (hR : 0 < R) :
    (fun l : ℕ ↦ dtnMultiplier E k l R + (((l : ℝ) + finrank ℝ E - 1) / R : ℝ)) =O[atTop]
      (fun l : ℕ ↦ (1 : ℝ) / l) := by
  sorry

/-- **The annular region** (README 6.2). -/
theorem isLipschitzDomainWith_exteriorOpens {L : ℝ≥0} (hD : D.IsLipschitzDomainWith L)
    {R : ℝ} (hR0 : 0 < R) (hR : closure D ⊆ Metric.ball 0 R) :
    ∃ L' : ℝ≥0, (exteriorOpens D R : Set (Ambient E)).IsLipschitzDomainWith L' ∧
      frontier (exteriorOpens D R : Set (Ambient E)) = frontier D ∪ Metric.sphere 0 R := by
  sorry

/-- **The weak exterior Neumann problem** (README 6.2): for `g ∈ L²(∂D)` there is exactly one
radiating solution with `u, ∇u ∈ L²(U_R)` and
`∫ (∇u·∇φ − k² u φ) = −∫_∂D g φ ds` for every real test function `φ`. -/
theorem existsUnique_weak_exterior_neumann {L : ℝ≥0} (hD : D.IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    {R : ℝ} (hR : closure D ⊆ Metric.ball 0 R) (g : Lp ℂ 2 (boundaryMeasure D)) :
    ∃ u : Ambient E → ℂ, IsHelmholtzOn k u (closure D)ᶜ ∧ IsRadiating E k u ∧
      IntegrableOn (fun x ↦ ‖u x‖ ^ 2 + ‖fderiv ℝ u x‖ ^ 2) (exteriorOpens D R) ∧
      (∀ φ : Ambient E → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
        ∫ x in (closure D)ᶜ, (fderiv ℝ u x (gradient φ x) - (k : ℂ) ^ 2 * u x * φ x) =
          -∫ y, g y * φ y ∂boundaryMeasure D) ∧
      ∀ v : Ambient E → ℂ, IsHelmholtzOn k v (closure D)ᶜ → IsRadiating E k v →
        IntegrableOn (fun x ↦ ‖v x‖ ^ 2 + ‖fderiv ℝ v x‖ ^ 2) (exteriorOpens D R) →
        (∀ φ : Ambient E → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
          ∫ x in (closure D)ᶜ, (fderiv ℝ v x (gradient φ x) - (k : ℂ) ^ 2 * v x * φ x) =
            -∫ y, g y * φ y ∂boundaryMeasure D) → EqOn v u (closure D)ᶜ := by
  sorry

/-- **The weak exterior Dirichlet problem** (README 6.2): for `w ∈ H¹(U_R)`, given by its real
and imaginary parts `wr`, `wi`, there is exactly one radiating solution `u ∈ H¹(U_R)` with
`u − w` of trace `0` on `∂D`. -/
theorem existsUnique_weak_exterior_dirichlet {L L' : ℝ≥0} (hD : D.IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    {R : ℝ} (hR : closure D ⊆ Metric.ball 0 R)
    (hU : (exteriorOpens D R : Set (Ambient E)).IsLipschitzDomainWith L')
    (wr wi : W1p volume (exteriorOpens D R) 2) :
    ∃ u : Ambient E → ℂ, IsHelmholtzOn k u (closure D)ᶜ ∧ IsRadiating E k u ∧
      (∃ ur ui : W1p volume (exteriorOpens D R) 2,
        (W1p.value ur : Ambient E → ℝ) =ᵐ[volume.restrict (exteriorOpens D R)]
            (fun x ↦ (u x).re) ∧
          (W1p.value ui : Ambient E → ℝ) =ᵐ[volume.restrict (exteriorOpens D R)]
            (fun x ↦ (u x).im) ∧
          (∀ᵐ y ∂boundaryMeasure D,
            (W1p.frontierTrace (p := 2) (by norm_num) hU (Metric.isBounded_ball.subset
              sdiff_subset) (ur - wr) : Ambient E → ℝ) y = 0 ∧
            (W1p.frontierTrace (p := 2) (by norm_num) hU (Metric.isBounded_ball.subset
              sdiff_subset) (ui - wi) : Ambient E → ℝ) y = 0)) ∧
      ∀ v : Ambient E → ℂ, IsHelmholtzOn k v (closure D)ᶜ → IsRadiating E k v →
        (∃ vr vi : W1p volume (exteriorOpens D R) 2,
          (W1p.value vr : Ambient E → ℝ) =ᵐ[volume.restrict (exteriorOpens D R)]
              (fun x ↦ (v x).re) ∧
            (W1p.value vi : Ambient E → ℝ) =ᵐ[volume.restrict (exteriorOpens D R)]
              (fun x ↦ (v x).im) ∧
            (∀ᵐ y ∂boundaryMeasure D,
              (W1p.frontierTrace (p := 2) (by norm_num) hU (Metric.isBounded_ball.subset
                sdiff_subset) (vr - wr) : Ambient E → ℝ) y = 0 ∧
              (W1p.frontierTrace (p := 2) (by norm_num) hU (Metric.isBounded_ball.subset
                sdiff_subset) (vi - wi) : Ambient E → ℝ) y = 0)) →
        EqOn v u (closure D)ᶜ := by
  sorry

/-! ## Layer 7: inhomogeneous media -/

/-- **Unique continuation for systems** (README 7.1): `C¹` functions with locally bounded
distributional Laplacians `g j`, `|Δu_j| ≤ c Σ_i (|u_i| + |∇u_i|)`, vanishing on a nonempty open
subset of a connected open set, vanish on it. -/
theorem eqOn_zero_of_abs_laplacian_le {G V : Set (Ambient E)} (hG : IsOpen G)
    (hGc : IsPreconnected G) (hV : IsOpen V) (hVne : V.Nonempty) (hVG : V ⊆ G) {N : ℕ}
    {u g : Fin N → Ambient E → ℝ} {c : ℝ} (hu : ∀ j, ContDiffOn ℝ 1 (u j) G)
    (hg : ∀ j, LocallyIntegrableOn (g j) G)
    (hweak : ∀ j, ∀ φ : Ambient E → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ →
      HasCompactSupport φ → tsupport φ ⊆ G →
        ∫ x, u j x * Laplacian.laplacian φ x = ∫ x, g j x * φ x)
    (hloc : ∀ j, ∀ K ⊆ G, IsCompact K → ∃ M : ℝ, ∀ᵐ x ∂volume.restrict K, |g j x| ≤ M)
    (hbound : ∀ j, ∀ᵐ x ∂volume.restrict G,
      |g j x| ≤ c * ∑ i, (|u i x| + ‖fderiv ℝ (u i) x‖))
    (h0 : ∀ j, EqOn (u j) 0 V) :
    ∀ j, EqOn (u j) 0 G := by
  sorry

/-- **Unique continuation for media** (README 7.1): `Δu + k² n u = 0` in the sense of
distributions, `n` bounded and measurable. -/
theorem eqOn_zero_of_helmholtz_medium {G V : Set (Ambient E)} (hG : IsOpen G)
    (hGc : IsPreconnected G) (hV : IsOpen V) (hVne : V.Nonempty) (hVG : V ⊆ G) {k : ℝ}
    {n : Ambient E → ℂ} (hn : Measurable n) (hnb : ∃ M, ∀ x, ‖n x‖ ≤ M) {u : Ambient E → ℂ}
    (hu : ContDiffOn ℝ 1 u G)
    (hweak : ∀ φ : Ambient E → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ →
      HasCompactSupport φ → tsupport φ ⊆ G →
        ∫ x, u x * (Laplacian.laplacian φ x + (k : ℂ) ^ 2 * n x * φ x) = 0)
    (h0 : EqOn u 0 V) :
    EqOn u 0 G := by
  sorry

variable (E) in
/-- **The volume potential** `V f(x) = ∫ Φ_k(x − y) f(y) dy` (README 7.2). -/
def volumePotential (k : ℝ) (f : Ambient E → ℂ) (x : Ambient E) : ℂ :=
  ∫ y, helmholtzKernel E k (x - y) * f y

/-- **The volume potential** (README 7.2): `C¹`, `ΔVf + k²Vf = −f` weakly, radiating, with far
field `γ_d ∫ e^(−ik x̂·y) f(y) dy`. -/
theorem volumePotential_helmholtz {k : ℝ} (hk : 0 < k) {ρ : ℝ} {f : Ambient E → ℂ}
    (hf : Measurable f) (hfb : ∃ M, ∀ x, ‖f x‖ ≤ M) (hfs : ∀ x, ρ < ‖x‖ → f x = 0) :
    ContDiff ℝ 1 (volumePotential E k f) ∧
      (∀ φ : Ambient E → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
        ∫ x, volumePotential E k f x * (Laplacian.laplacian φ x + (k : ℂ) ^ 2 * φ x) =
          -∫ x, f x * φ x) ∧
      IsRadiating E k (volumePotential E k f) ∧
      ∀ ω : Ambient E, ‖ω‖ = 1 → farField E k (volumePotential E k f) ω =
        farFieldConst E k * ∫ y, cexp (-(I * k * ⟪ω, y⟫)) * f y := by
  sorry

variable (E) in
/-- **A total field** for the refractive index `n` and the incident field `ui` (README 7.2): `u` is
`C¹`, `Δu + k² n u = 0` weakly, and `u − ui` is radiating. -/
def IsTotalField (k : ℝ) (n ui u : Ambient E → ℂ) : Prop :=
  ContDiff ℝ 1 u ∧
    (∀ φ : Ambient E → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
      ∫ x, u x * (Laplacian.laplacian φ x + (k : ℂ) ^ 2 * n x * φ x) = 0) ∧
    IsRadiating E k (fun x ↦ u x - ui x)

/-- **The Lippmann–Schwinger equation** (README 7.2): with `m = 1 − n`, `u` is a total field if
and only if it is continuous and `u = ui − k² V(m u)`. -/
theorem isTotalField_iff_lippmannSchwinger {k : ℝ} (hk : 0 < k) {ρ : ℝ} {n : Ambient E → ℂ}
    (hn : Measurable n) (hnb : ∃ M, ∀ x, ‖n x‖ ≤ M) (hn1 : ∀ x, ρ < ‖x‖ → n x = 1)
    {ui : Ambient E → ℂ} (hui : IsHelmholtzOn k ui univ) (u : Ambient E → ℂ) :
    IsTotalField E k n ui u ↔ Continuous u ∧
      ∀ x, u x = ui x - (k : ℂ) ^ 2 * volumePotential E k (fun y ↦ (1 - n y) * u y) x := by
  sorry

/-- **Unique solvability** (README 7.2), for `Im n ≥ 0`, with the far field of the scattered
field. -/
theorem existsUnique_lippmannSchwinger {k : ℝ} (hk : 0 < k) {ρ : ℝ} {n : Ambient E → ℂ}
    (hn : Measurable n) (hnb : ∃ M, ∀ x, ‖n x‖ ≤ M) (hn1 : ∀ x, ρ < ‖x‖ → n x = 1)
    (him : ∀ x, 0 ≤ (n x).im) {ui : Ambient E → ℂ} (hui : IsHelmholtzOn k ui univ) :
    ∃ u : Ambient E → ℂ, IsTotalField E k n ui u ∧
      (∀ v, IsTotalField E k n ui v → v = u) ∧
      ∀ ω : Ambient E, ‖ω‖ = 1 → farField E k (fun x ↦ u x - ui x) ω =
        -((k : ℂ) ^ 2 * farFieldConst E k) * ∫ y, cexp (-(I * k * ⟪ω, y⟫)) * (1 - n y) * u y := by
  sorry

/-! ## Layer 8: the far-field operator -/

variable (E) in
/-- **The Herglotz wave function** `v_g(x) = ∫ e^(ik x·θ) g(θ) dσ(θ)` (README 8.1). -/
def herglotz (k : ℝ) (g : Lp ℂ 2 (sphereSurfaceMeasure (E := E))) (x : Ambient E) : ℂ :=
  ∫ θ, cexp (I * k * ⟪x, (θ : Ambient E)⟫) * g θ ∂(sphereSurfaceMeasure (E := E))

/-- **Solutions** (README 8.1). -/
theorem herglotz_helmholtz {k : ℝ} (hk : 0 < k) (g : Lp ℂ 2 (sphereSurfaceMeasure (E := E))) :
    ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (herglotz E k g) ∧
      IsHelmholtzOn k (herglotz E k g) univ := by
  sorry

/-- **Expansion** (README 8.1): `v_g = (2π)^(d/2) k^(−ν) i^l w_(l,p)` for `g = p` on the sphere. -/
theorem herglotz_solidHarmonic {k : ℝ} (hk : 0 < k) {l : ℕ} {p : Ambient E → ℂ}
    (hp : IsSolidHarmonic l p) (g : Lp ℂ 2 (sphereSurfaceMeasure (E := E)))
    (hg : g =ᵐ[sphereSurfaceMeasure (E := E)] fun θ ↦ p θ) :
    herglotz E k g = fun x ↦ (((2 * Real.pi) ^ (((finrank ℝ E : ℝ) + 1) / 2) *
      k ^ (-besselIndex E) : ℝ) : ℂ) * I ^ l * regularWave E k l p x := by
  sorry

/-- **Injectivity** (README 8.1). -/
theorem herglotz_injective {k : ℝ} (hk : 0 < k) :
    Function.Injective (herglotz E k) := by
  sorry

/-- **Denseness on balls** (README 8.1). -/
theorem exists_herglotz_tendstoUniformly {k : ℝ} (hk : 0 < k) {R : ℝ} {U : Set (Ambient E)}
    (hU : IsOpen U) (hRU : Metric.closedBall 0 R ⊆ U) {u : Ambient E → ℂ}
    (hu : IsHelmholtzOn k u U) :
    ∃ g : ℕ → Lp ℂ 2 (sphereSurfaceMeasure (E := E)),
      TendstoUniformlyOn (fun j ↦ herglotz E k (g j)) u atTop (Metric.closedBall 0 R) := by
  sorry

variable (E) in
/-- Scattering by a **sound-soft obstacle** `D` (README 8.2): `us θ` is the radiating scattered
field outside `D` for the incident plane wave `e^(ik x·θ)`, and the total field vanishes on
`∂D`. -/
def IsSoundSoftScattering (D : Set (Ambient E)) (k : ℝ) (us : Ambient E → Ambient E → ℂ) :
    Prop :=
  ∀ θ : Ambient E, ‖θ‖ = 1 → IsHelmholtzOn k (us θ) (closure D)ᶜ ∧ IsRadiating E k (us θ) ∧
    ∃ G : Ambient E → ℂ, ContinuousOn G (closure (closure D)ᶜ) ∧ EqOn G (us θ) (closure D)ᶜ ∧
      ∀ y ∈ frontier D, G y + cexp (I * k * ⟪y, θ⟫) = 0

variable (E) in
/-- Scattering by a **medium** with index `n` (README 8.2): `e^(ik x·θ) + us θ` is the total field
of 7.2 for the incident plane wave. -/
def IsMediumScattering (n : Ambient E → ℂ) (k : ℝ) (us : Ambient E → Ambient E → ℂ) : Prop :=
  ∀ θ : Ambient E, ‖θ‖ = 1 →
    IsTotalField E k n (fun x ↦ cexp (I * k * ⟪x, θ⟫)) (fun x ↦ cexp (I * k * ⟪x, θ⟫) + us θ x)

variable (E) in
/-- **The far-field operator** `(Fg)(x̂) = ∫ u_∞(x̂, θ) g(θ) dσ(θ)` (README 8.2), as a function. -/
def farFieldOperator (k : ℝ) (us : Ambient E → Ambient E → ℂ)
    (g : Lp ℂ 2 (sphereSurfaceMeasure (E := E))) (x : Ambient E) : ℂ :=
  ∫ θ, farField E k (us θ) x * g θ ∂(sphereSurfaceMeasure (E := E))

/-- **The far-field operator exists** (README 8.2): for a sound-soft `C²` obstacle in `ℝ²` or `ℝ³`
or a medium of 7.2, a compact operator on `L²(σ)` agrees with `farFieldOperator`, and `Fg` is the
far field of the scattered field for the incident field `v_g`. -/
theorem exists_farFieldOperator {k : ℝ} (hk : 0 < k) {us : Ambient E → Ambient E → ℂ}
    (h : ((finrank ℝ E = 1 ∨ finrank ℝ E = 2) ∧ IsC2Domain D ∧ Bornology.IsBounded D ∧
        IsConnected (closure D)ᶜ ∧ IsSoundSoftScattering E D k us) ∨
      ∃ (ρ : ℝ) (n : Ambient E → ℂ), Measurable n ∧ (∃ M, ∀ x, ‖n x‖ ≤ M) ∧
        (∀ x, ρ < ‖x‖ → n x = 1) ∧ (∀ x, 0 ≤ (n x).im) ∧ IsMediumScattering E n k us) :
    (∃ F : Lp ℂ 2 (sphereSurfaceMeasure (E := E)) →L[ℂ] Lp ℂ 2 (sphereSurfaceMeasure (E := E)),
      IsCompactOperator F ∧
        ∀ g, (F g : Metric.sphere (0 : Ambient E) 1 → ℂ) =ᵐ[sphereSurfaceMeasure (E := E)]
          fun x ↦ farFieldOperator E k us g x) ∧
      ∀ (g : Lp ℂ 2 (sphereSurfaceMeasure (E := E))) (ω : Ambient E), ‖ω‖ = 1 →
        farField E k (fun x ↦ ∫ θ, us θ x * g θ ∂(sphereSurfaceMeasure (E := E))) ω =
          farFieldOperator E k us g ω := by
  sorry

/-- **Reciprocity** (README 8.2): `u_∞(x̂, θ) = u_∞(−θ, −x̂)`, for sound-soft obstacles and for
every medium of 7.2. -/
theorem farField_reciprocity {k : ℝ} (hk : 0 < k) {us : Ambient E → Ambient E → ℂ}
    (h : (IsC2Domain D ∧ Bornology.IsBounded D ∧ IsConnected (closure D)ᶜ ∧
        IsSoundSoftScattering E D k us) ∨
      ∃ (ρ : ℝ) (n : Ambient E → ℂ), Measurable n ∧ (∃ M, ∀ x, ‖n x‖ ≤ M) ∧
        (∀ x, ρ < ‖x‖ → n x = 1) ∧ (∀ x, 0 ≤ (n x).im) ∧ IsMediumScattering E n k us)
    {x θ : Ambient E} (hx : ‖x‖ = 1) (hθ : ‖θ‖ = 1) :
    farField E k (us θ) x = farField E k (us (-x)) (-θ) := by
  sorry

/-- The hypotheses of 8.2's identity: a sound-soft `C²` obstacle in `ℝ²` or `ℝ³`, or a
non-absorbing medium. -/
def IsUnitaryScatterer (D : Set (Ambient E)) (k : ℝ) (us : Ambient E → Ambient E → ℂ) : Prop :=
  ((finrank ℝ E = 1 ∨ finrank ℝ E = 2) ∧ IsC2Domain D ∧ Bornology.IsBounded D ∧
      IsConnected (closure D)ᶜ ∧ IsSoundSoftScattering E D k us) ∨
    ∃ (ρ : ℝ) (n : Ambient E → ℂ), Measurable n ∧ (∃ M, ∀ x, ‖n x‖ ≤ M) ∧
      (∀ x, ρ < ‖x‖ → n x = 1) ∧ (∀ x, (n x).im = 0) ∧ IsMediumScattering E n k us

/-- **The identity** (README 8.2): `F/γ_d − F*/γ̄_d = 2ik F*F`, for a bounded operator `F` on
`L²(σ)` that is the far-field operator. `F` is compact. -/
theorem farFieldOperator_identity {k : ℝ} (hk : 0 < k) {us : Ambient E → Ambient E → ℂ}
    (h : IsUnitaryScatterer D k us)
    {F : Lp ℂ 2 (sphereSurfaceMeasure (E := E)) →L[ℂ] Lp ℂ 2 (sphereSurfaceMeasure (E := E))}
    (hF : ∀ g, (F g : Metric.sphere (0 : Ambient E) 1 → ℂ) =ᵐ[sphereSurfaceMeasure (E := E)]
      fun x ↦ farFieldOperator E k us g x) :
    IsCompactOperator F ∧
      (farFieldConst E k)⁻¹ • F - (conj (farFieldConst E k))⁻¹ • ContinuousLinearMap.adjoint F =
        (2 * I * k) • (ContinuousLinearMap.adjoint F * F) := by
  sorry

/-- **Normality** (README 8.2). -/
theorem farFieldOperator_normal {k : ℝ} (hk : 0 < k) {us : Ambient E → Ambient E → ℂ}
    (h : IsUnitaryScatterer D k us)
    {F : Lp ℂ 2 (sphereSurfaceMeasure (E := E)) →L[ℂ] Lp ℂ 2 (sphereSurfaceMeasure (E := E))}
    (hF : ∀ g, (F g : Metric.sphere (0 : Ambient E) 1 → ℂ) =ᵐ[sphereSurfaceMeasure (E := E)]
      fun x ↦ farFieldOperator E k us g x) :
    F * ContinuousLinearMap.adjoint F = ContinuousLinearMap.adjoint F * F := by
  sorry

/-- **Unitarity** (README 8.2): `S = I + 2ik γ̄_d F` is unitary. -/
theorem unitary_scatteringOperator {k : ℝ} (hk : 0 < k) {us : Ambient E → Ambient E → ℂ}
    (h : IsUnitaryScatterer D k us)
    {F : Lp ℂ 2 (sphereSurfaceMeasure (E := E)) →L[ℂ] Lp ℂ 2 (sphereSurfaceMeasure (E := E))}
    (hF : ∀ g, (F g : Metric.sphere (0 : Ambient E) 1 → ℂ) =ᵐ[sphereSurfaceMeasure (E := E)]
      fun x ↦ farFieldOperator E k us g x) :
    1 + (2 * I * k * conj (farFieldConst E k)) • F ∈
      unitary
        (Lp ℂ 2 (sphereSurfaceMeasure (E := E)) →L[ℂ] Lp ℂ 2 (sphereSurfaceMeasure (E := E))) := by
  sorry

/-- **Completeness** (README 8.2): for a sound-soft obstacle in `ℝ²` or `ℝ³`, `F` is injective if
and only if it has dense range, if and only if no Herglotz wave function with `g ≠ 0` vanishes on
`∂D`. -/
theorem denseRange_farFieldOperator_iff {k : ℝ} (hk : 0 < k) {us : Ambient E → Ambient E → ℂ}
    (hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2) (hD : IsC2Domain D) (hb : Bornology.IsBounded D)
    (hc : IsConnected (closure D)ᶜ)
    (h : IsSoundSoftScattering E D k us)
    {F : Lp ℂ 2 (sphereSurfaceMeasure (E := E)) →L[ℂ] Lp ℂ 2 (sphereSurfaceMeasure (E := E))}
    (hF : ∀ g, (F g : Metric.sphere (0 : Ambient E) 1 → ℂ) =ᵐ[sphereSurfaceMeasure (E := E)]
      fun x ↦ farFieldOperator E k us g x) :
    (Function.Injective F ↔ DenseRange F) ∧
      (Function.Injective F ↔ ∀ g, (∀ y ∈ frontier D, herglotz E k g y = 0) → g = 0) := by
  sorry

/-! ## Layer 9: Maxwell's equations -/

section Maxwell

variable (b : OrthonormalBasis (Fin 3) ℝ (Ambient E))

/-- The coordinates of a vector in the basis `b`, as a complex vector. -/
def coords (v : Ambient E) : Fin 3 → ℂ := fun i ↦ (b.repr v i : ℂ)

/-- The coordinate formula for `curl F`. -/
def curl (F : Ambient E → Fin 3 → ℂ) (x : Ambient E) : Fin 3 → ℂ :=
  ![fderiv ℝ F x (b 1) 2 - fderiv ℝ F x (b 2) 1, fderiv ℝ F x (b 2) 0 - fderiv ℝ F x (b 0) 2,
    fderiv ℝ F x (b 0) 1 - fderiv ℝ F x (b 1) 0]

/-- The coordinate formula for `div F`. -/
def div (F : Ambient E → Fin 3 → ℂ) (x : Ambient E) : ℂ :=
  ∑ i, fderiv ℝ F x (b i) i

/-- The bilinear dot product `a·c = Σ aᵢ cᵢ`. -/
def dot (a c : Fin 3 → ℂ) : ℂ := ∑ i, a i * c i

/-- A **Maxwell pair** on `U` (README 9.2): `C¹` fields with `curl E − ikH = 0` and
`curl H + ikE = 0`. -/
def IsMaxwellOn (k : ℝ) (Ef Hf : Ambient E → Fin 3 → ℂ) (U : Set (Ambient E)) : Prop :=
  ContDiffOn ℝ 1 Ef U ∧ ContDiffOn ℝ 1 Hf U ∧
    ∀ x ∈ U, curl b Ef x - (I * k) • Hf x = 0 ∧ curl b Hf x + (I * k) • Ef x = 0

/-- **The Silver–Müller radiation condition** (README, Conventions):
`|x| (H(x) × x̂ − E(x)) → 0` along `cocompact`. -/
def IsSilverMuller (Ef Hf : Ambient E → Fin 3 → ℂ) : Prop :=
  Tendsto (fun x : Ambient E ↦ ‖x‖ • (crossProduct (Hf x) (coords b (‖x‖⁻¹ • x)) - Ef x))
    (cocompact (Ambient E)) (𝓝 0)

/-- `G` is the weak curl of `F` on `Ω`: `∫_Ω F·curl φ = ∫_Ω G·φ` for every smooth field `φ` with
compact support in `Ω` (README 9.1). -/
def HasWeakCurl (Ω : Set (Ambient E)) (F G : Ambient E → Fin 3 → ℂ) : Prop :=
  ∀ φ : Ambient E → Fin 3 → ℂ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
    tsupport φ ⊆ Ω → ∫ x in Ω, dot (F x) (curl b φ x) = ∫ x in Ω, dot (G x) (φ x)

/-- `G` is the weak curl of `F` on `Ω` with zero tangential trace: the identity holds for every
smooth field `φ` (README 9.1). -/
def HasWeakCurl0 (Ω : Set (Ambient E)) (F G : Ambient E → Fin 3 → ℂ) : Prop :=
  ∀ φ : Ambient E → Fin 3 → ℂ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ →
    ∫ x in Ω, dot (F x) (curl b φ x) = ∫ x in Ω, dot (G x) (φ x)

/-- `g` is the weak divergence of `F` on `Ω`: `∫_Ω F·∇φ = −∫_Ω g φ` for every smooth `φ` with
compact support in `Ω` (README 9.1). For open `Ω` and locally integrable `F` and `g` it says that
the real fields `x ↦ Σ i, (F x i).re • b i` and `x ↦ Σ i, (F x i).im • b i` have the weak
divergences `x ↦ (g x).re` and `x ↦ (g x).im` of IncompressibleFluids §1.1, Tau Ceti's
`TauCeti.HasWeakDivergenceOn volume`. -/
def HasWeakDiv (Ω : Set (Ambient E)) (F : Ambient E → Fin 3 → ℂ) (g : Ambient E → ℂ) : Prop :=
  ∀ φ : Ambient E → ℂ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
    tsupport φ ⊆ Ω →
      ∫ x in Ω, dot (F x) (fun i ↦ fderiv ℝ φ x (b i)) = -∫ x in Ω, g x * φ x

/-- `g` is the weak divergence of `F` on `Ω` with zero normal trace: the identity holds for every
smooth `φ` (README 9.1). -/
def HasWeakDiv0 (Ω : Set (Ambient E)) (F : Ambient E → Fin 3 → ℂ) (g : Ambient E → ℂ) : Prop :=
  ∀ φ : Ambient E → ℂ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ →
    ∫ x in Ω, dot (F x) (fun i ↦ fderiv ℝ φ x (b i)) = -∫ x in Ω, g x * φ x

/-- **`H(curl, Ω)`** (README 9.1). -/
def IsHcurl (Ω : Set (Ambient E)) (F : Ambient E → Fin 3 → ℂ) : Prop :=
  MemLp F 2 (volume.restrict Ω) ∧
    ∃ G, MemLp G 2 (volume.restrict Ω) ∧ HasWeakCurl b Ω F G

/-- **`H₀(curl, Ω)`** (README 9.1). -/
def IsHcurl0 (Ω : Set (Ambient E)) (F : Ambient E → Fin 3 → ℂ) : Prop :=
  MemLp F 2 (volume.restrict Ω) ∧
    ∃ G, MemLp G 2 (volume.restrict Ω) ∧ HasWeakCurl0 b Ω F G

/-- **`H(div, Ω)`** of MixedAndNonconformingFiniteElements §6.1, in the coordinates of `b`
(README 9.1). -/
def IsHdiv (Ω : Set (Ambient E)) (F : Ambient E → Fin 3 → ℂ) : Prop :=
  MemLp F 2 (volume.restrict Ω) ∧
    ∃ g, MemLp g 2 (volume.restrict Ω) ∧ HasWeakDiv b Ω F g

/-- **`H₀(div, Ω)`** (README 9.1). -/
def IsHdiv0 (Ω : Set (Ambient E)) (F : Ambient E → Fin 3 → ℂ) : Prop :=
  MemLp F 2 (volume.restrict Ω) ∧
    ∃ g, MemLp g 2 (volume.restrict Ω) ∧ HasWeakDiv0 b Ω F g

variable [Fact (finrank ℝ E = 2)]

/-- **Green's formula** (README 9.1): `∫_Ω (curl F·G − F·curl G) = ∫_∂Ω (ν × F)·G ds` for fields
Lipschitz on the closure of a bounded Lipschitz domain. -/
theorem integral_curl_dot_sub {Ω : Set (Ambient E)} {L : ℝ≥0} (hΩ : Ω.IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded Ω) {F G : Ambient E → Fin 3 → ℂ} {C₁ C₂ : ℝ≥0}
    (hF : LipschitzOnWith C₁ F (closure Ω)) (hG : LipschitzOnWith C₂ G (closure Ω)) :
    ∫ x in Ω, (dot (curl b F x) (G x) - dot (F x) (curl b G x)) =
      ∫ y, dot (crossProduct (coords b (outerUnitNormal Ω y)) (F y)) (G y) ∂boundaryMeasure Ω := by
  sorry

/-- **Maxwell and Helmholtz** (README 9.2). -/
theorem maxwell_iff_helmholtz {U : Set (Ambient E)} (hU : IsOpen U) {k : ℝ} (hk : 0 < k) :
    (∀ Ef Hf : Ambient E → Fin 3 → ℂ, IsMaxwellOn b k Ef Hf U →
      ContDiffOn ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) Ef U ∧ ContDiffOn ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) Hf U ∧
        (∀ i, IsHelmholtzOn k (fun x ↦ Ef x i) U ∧ IsHelmholtzOn k (fun x ↦ Hf x i) U) ∧
        ∀ x ∈ U, div b Ef x = 0 ∧ div b Hf x = 0) ∧
      ∀ Ef : Ambient E → Fin 3 → ℂ, ContDiffOn ℝ 2 Ef U →
        (∀ i, IsHelmholtzOn k (fun x ↦ Ef x i) U) → (∀ x ∈ U, div b Ef x = 0) →
          IsMaxwellOn b k Ef (fun x ↦ (I * k)⁻¹ • curl b Ef x) U := by
  sorry

/-- **Silver–Müller and Sommerfeld** (README 9.2). -/
theorem isSilverMuller_iff {k : ℝ} (hk : 0 < k) {R₀ : ℝ} {Ef Hf : Ambient E → Fin 3 → ℂ}
    (h : IsMaxwellOn b k Ef Hf {x | R₀ < ‖x‖}) :
    IsSilverMuller b Ef Hf ↔
      ∀ i, IsRadiating E k (fun x ↦ Ef x i) ∧ IsRadiating E k (fun x ↦ Hf x i) := by
  sorry

/-- **The Stratton–Chu formula outside `D`** (README 9.2), with `Et`, `Ht` the boundary values of
`E`, `H` in the uniform sense; `H` is given by the formula for `E` with `(H, −E)` in place of
`(E, H)`. -/
theorem strattonChu_exterior {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {k : ℝ} (hk : 0 < k) {Ef Hf Et Ht : Ambient E → Fin 3 → ℂ}
    (h : IsMaxwellOn b k Ef Hf (closure D)ᶜ) (hsm : IsSilverMuller b Ef Hf)
    (hEt : HasUniformLimit D 1 Ef Et) (hHt : HasUniformLimit D 1 Hf Ht) :
    (∀ x ∉ closure D, Ef x =
      curl b (fun z ↦ ∫ y, helmholtzKernel E k (z - y) •
        crossProduct (coords b (outerUnitNormal D y)) (Et y) ∂boundaryMeasure D) x -
      (fun i ↦ fderiv ℝ (fun z ↦ ∫ y, helmholtzKernel E k (z - y) *
        dot (coords b (outerUnitNormal D y)) (Et y) ∂boundaryMeasure D) x (b i)) +
      (I * k) • ∫ y, helmholtzKernel E k (x - y) •
        crossProduct (coords b (outerUnitNormal D y)) (Ht y) ∂boundaryMeasure D) ∧
    ∀ x ∉ closure D, Hf x =
      curl b (fun z ↦ ∫ y, helmholtzKernel E k (z - y) •
        crossProduct (coords b (outerUnitNormal D y)) (Ht y) ∂boundaryMeasure D) x -
      (fun i ↦ fderiv ℝ (fun z ↦ ∫ y, helmholtzKernel E k (z - y) *
        dot (coords b (outerUnitNormal D y)) (Ht y) ∂boundaryMeasure D) x (b i)) -
      (I * k) • ∫ y, helmholtzKernel E k (x - y) •
        crossProduct (coords b (outerUnitNormal D y)) (Et y) ∂boundaryMeasure D := by
  sorry

/-- **The Stratton–Chu formula inside `D`** (README 9.2): the formulas of `strattonChu_exterior`
with the opposite signs, for a Maxwell pair in `D` with boundary values `Et`, `Ht` from inside. -/
theorem strattonChu_interior {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) {k : ℝ} (hk : 0 < k) {Ef Hf Et Ht : Ambient E → Fin 3 → ℂ}
    (h : IsMaxwellOn b k Ef Hf D) (hEt : HasUniformLimit D (-1) Ef Et)
    (hHt : HasUniformLimit D (-1) Hf Ht) :
    (∀ x ∈ D, Ef x =
      -curl b (fun z ↦ ∫ y, helmholtzKernel E k (z - y) •
        crossProduct (coords b (outerUnitNormal D y)) (Et y) ∂boundaryMeasure D) x +
      (fun i ↦ fderiv ℝ (fun z ↦ ∫ y, helmholtzKernel E k (z - y) *
        dot (coords b (outerUnitNormal D y)) (Et y) ∂boundaryMeasure D) x (b i)) -
      (I * k) • ∫ y, helmholtzKernel E k (x - y) •
        crossProduct (coords b (outerUnitNormal D y)) (Ht y) ∂boundaryMeasure D) ∧
    ∀ x ∈ D, Hf x =
      -curl b (fun z ↦ ∫ y, helmholtzKernel E k (z - y) •
        crossProduct (coords b (outerUnitNormal D y)) (Ht y) ∂boundaryMeasure D) x +
      (fun i ↦ fderiv ℝ (fun z ↦ ∫ y, helmholtzKernel E k (z - y) *
        dot (coords b (outerUnitNormal D y)) (Ht y) ∂boundaryMeasure D) x (b i)) +
      (I * k) • ∫ y, helmholtzKernel E k (x - y) •
        crossProduct (coords b (outerUnitNormal D y)) (Et y) ∂boundaryMeasure D := by
  sorry

variable (E) in
/-- The electromagnetic far field `E_∞(ω) = lim_(r→∞) r e^(−ikr) E(rω)` (README 9.2). -/
def emFarField (k : ℝ) (Ef : Ambient E → Fin 3 → ℂ) (ω : Ambient E) : Fin 3 → ℂ :=
  limUnder atTop fun r : ℝ ↦ (r * cexp (-(I * k * r))) • Ef (r • ω)

/-- **Far fields** (README 9.2): the expansion, `H_∞ = x̂ × E_∞`, `x̂·E_∞ = 0`, and the boundary
formula under the hypotheses of Stratton–Chu. -/
theorem maxwell_farField {k : ℝ} (hk : 0 < k) {R₀ : ℝ} {Ef Hf : Ambient E → Fin 3 → ℂ}
    (h : IsMaxwellOn b k Ef Hf {x | R₀ < ‖x‖}) (hsm : IsSilverMuller b Ef Hf) :
    (∃ C R : ℝ, ∀ x : Ambient E, R ≤ ‖x‖ →
      ‖Ef x - (cexp (I * k * ‖x‖) / ‖x‖) • emFarField E k Ef (‖x‖⁻¹ • x)‖ ≤ C / ‖x‖ ^ 2 ∧
      ‖Hf x - (cexp (I * k * ‖x‖) / ‖x‖) • emFarField E k Hf (‖x‖⁻¹ • x)‖ ≤ C / ‖x‖ ^ 2) ∧
      (∀ ω : Ambient E, ‖ω‖ = 1 →
        emFarField E k Hf ω = crossProduct (coords b ω) (emFarField E k Ef ω) ∧
          dot (coords b ω) (emFarField E k Ef ω) = 0) ∧
      ∀ (D : Set (Ambient E)) (Et Ht : Ambient E → Fin 3 → ℂ), IsC2Domain D →
        Bornology.IsBounded D → closure D ⊆ Metric.ball 0 R₀ → IsMaxwellOn b k Ef Hf (closure D)ᶜ →
        HasUniformLimit D 1 Ef Et → HasUniformLimit D 1 Hf Ht → ∀ ω : Ambient E, ‖ω‖ = 1 →
          emFarField E k Ef ω = (I * k / (4 * Real.pi)) • crossProduct (coords b ω)
            (∫ y, cexp (-(I * k * ⟪ω, y⟫)) • (crossProduct (coords b (outerUnitNormal D y)) (Et y) +
              crossProduct (crossProduct (coords b (outerUnitNormal D y)) (Ht y)) (coords b ω))
              ∂boundaryMeasure D) := by
  sorry

/-- The vector wave `M[p] = curl (x u)` with `u = v_(n,p)` (README 9.3). -/
def vectorWave (k : ℝ) (n : ℕ) (p : Ambient E → ℂ) : Ambient E → Fin 3 → ℂ :=
  curl b (fun y ↦ sphericalWave E k n p y • coords b y)

/-- **Vector wave functions** (README 9.3): `(M, curl M/(ik))` and `(curl M/(ik), −M)` are radiating
Maxwell pairs off the origin; with the regular wave in place of the outgoing one, both pairs are
Maxwell pairs on the whole space. -/
theorem maxwell_vectorWave {k : ℝ} (hk : 0 < k) {n : ℕ} (hn : 1 ≤ n) {p : Ambient E → ℂ}
    (hp : IsSolidHarmonic n p) :
    IsMaxwellOn b k (vectorWave b k n p) (fun x ↦ (I * k)⁻¹ • curl b (vectorWave b k n p) x)
        {0}ᶜ ∧
      IsSilverMuller b (vectorWave b k n p) (fun x ↦ (I * k)⁻¹ • curl b (vectorWave b k n p) x) ∧
      IsMaxwellOn b k (fun x ↦ (I * k)⁻¹ • curl b (vectorWave b k n p) x)
        (fun x ↦ -vectorWave b k n p x) {0}ᶜ ∧
      IsSilverMuller b (fun x ↦ (I * k)⁻¹ • curl b (vectorWave b k n p) x)
        (fun x ↦ -vectorWave b k n p x) ∧
      IsMaxwellOn b k (curl b (fun y ↦ regularWave E k n p y • coords b y))
        (fun x ↦ (I * k)⁻¹ • curl b (curl b (fun y ↦ regularWave E k n p y • coords b y)) x)
        univ ∧
      IsMaxwellOn b k
        (fun x ↦ (I * k)⁻¹ • curl b (curl b (fun y ↦ regularWave E k n p y • coords b y)) x)
        (fun x ↦ -curl b (fun y ↦ regularWave E k n p y • coords b y) x) univ := by
  sorry

/-- **Integration by parts on the unit sphere** (README 9.3): for a function `f` and a tangential
field `a`, both of degree `0` and of class `C¹` off the origin, `∫ ∇f·a dσ = −∫ f div a dσ`. On
the sphere `∇f` is the surface gradient and `div a` the surface divergence. -/
theorem integral_sphere_grad_dot {f : Ambient E → ℂ} {a : Ambient E → Fin 3 → ℂ}
    (hf : ContDiffOn ℝ 1 f {0}ᶜ) (ha : ContDiffOn ℝ 1 a {0}ᶜ)
    (hf0 : ∀ (t : ℝ) (x : Ambient E), 0 < t → f (t • x) = f x)
    (ha0 : ∀ (t : ℝ) (x : Ambient E), 0 < t → a (t • x) = a x)
    (htan : ∀ x : Ambient E, dot (coords b x) (a x) = 0) :
    ∫ ω, dot (fun i ↦ fderiv ℝ f ω (b i)) (a ω) ∂(sphereSurfaceMeasure (E := E)) =
      -∫ ω, f ω * div b a ω ∂(sphereSurfaceMeasure (E := E)) := by
  sorry

/-- **Tangential fields without surface divergence and surface curl** (README 9.3): a tangential
field of degree `0`, of class `C¹` off the origin, whose divergence and radial curl vanish on the
unit sphere, is `0`. -/
theorem eq_zero_of_div_eq_zero_of_radial_curl_eq_zero {a : Ambient E → Fin 3 → ℂ}
    (ha : ContDiffOn ℝ 1 a {0}ᶜ) (ha0 : ∀ (t : ℝ) (x : Ambient E), 0 < t → a (t • x) = a x)
    (htan : ∀ x : Ambient E, dot (coords b x) (a x) = 0)
    (hdiv : ∀ ω : Ambient E, ‖ω‖ = 1 → div b a ω = 0)
    (hcurl : ∀ ω : Ambient E, ‖ω‖ = 1 → dot (coords b ω) (curl b a ω) = 0) :
    ∀ x : Ambient E, x ≠ 0 → a x = 0 := by
  sorry

/-- **Expansion** (README 9.3): `E = Σ (M[p_n] + curl M[q_n]/(ik))` outside `B_(R₀)`, absolutely
and uniformly on `{|x| ≥ R}` with every series of derivatives. -/
theorem hasSum_maxwell_vectorWave {k : ℝ} (hk : 0 < k) {R₀ : ℝ}
    {Ef Hf : Ambient E → Fin 3 → ℂ} (h : IsMaxwellOn b k Ef Hf {x | R₀ < ‖x‖})
    (hsm : IsSilverMuller b Ef Hf) :
    ∃ p q : ℕ → Ambient E → ℂ, (∀ n, IsSolidHarmonic n (p n) ∧ IsSolidHarmonic n (q n)) ∧
      (∀ x : Ambient E, R₀ < ‖x‖ → HasSum (fun n ↦ vectorWave b k n (p n) x +
        (I * k)⁻¹ • curl b (vectorWave b k n (q n)) x) (Ef x)) ∧
      ∀ R, R₀ < R → ∀ j : ℕ, ∃ M : ℕ → ℝ, Summable M ∧ ∀ n (x : Ambient E), R ≤ ‖x‖ →
        ‖iteratedFDeriv ℝ j (vectorWave b k n (p n)) x‖ +
          ‖iteratedFDeriv ℝ j (curl b (vectorWave b k n (q n))) x‖ ≤ M n := by
  sorry

/-- **The electromagnetic Rellich lemma** (README 9.3). -/
theorem eq_zero_of_maxwell_farField_eq_zero {k : ℝ} (hk : 0 < k) {R₀ : ℝ}
    {Ef Hf : Ambient E → Fin 3 → ℂ} (h : IsMaxwellOn b k Ef Hf {x | R₀ < ‖x‖})
    (hsm : IsSilverMuller b Ef Hf)
    (h0 : (∀ ω : Ambient E, ‖ω‖ = 1 → emFarField E k Ef ω = 0) ∨
      Tendsto (fun r ↦ ∫ y, ‖Ef y‖ ^ 2 ∂boundaryMeasure (Metric.ball (0 : Ambient E) r)) atTop
        (𝓝 0)) :
    (∀ x : Ambient E, R₀ < ‖x‖ → Ef x = 0 ∧ Hf x = 0) ∧
      ∀ U : Set (Ambient E), IsOpen U → IsPreconnected U → {x | R₀ < ‖x‖} ⊆ U →
        IsMaxwellOn b k Ef Hf U → EqOn Ef 0 U ∧ EqOn Hf 0 U := by
  sorry

/-- **Uniqueness for the perfect conductor** (README 9.3). -/
theorem eq_zero_of_perfectConductor {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    {Ef Hf Et Ht : Ambient E → Fin 3 → ℂ} (h : IsMaxwellOn b k Ef Hf (closure D)ᶜ)
    (hsm : IsSilverMuller b Ef Hf) (hEt : HasUniformLimit D 1 Ef Et)
    (hHt : HasUniformLimit D 1 Hf Ht)
    (h0 : ∀ y ∈ frontier D, crossProduct (coords b (outerUnitNormal D y)) (Et y) = 0) :
    EqOn Ef 0 (closure D)ᶜ ∧ EqOn Hf 0 (closure D)ᶜ := by
  sorry

/-! ## Layer 10: the cavity problem and perfect conductors -/

/-- `ε x` applied to a complex vector. -/
def epsMul (ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ) (F : Ambient E → Fin 3 → ℂ)
    (x : Ambient E) : Fin 3 → ℂ :=
  (ε x).map (fun t : ℝ ↦ (t : ℂ)) *ᵥ F x

/-- The hypotheses on `ε` of Layer 10: bounded, measurable, symmetric, and `ε ≥ c > 0`. -/
def IsPermittivity (ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ) : Prop :=
  Measurable ε ∧ (∃ M : ℝ, ∀ x i j, |ε x i j| ≤ M) ∧ (∀ x, (ε x).IsSymm) ∧
    ∃ c > 0, ∀ x (v : Fin 3 → ℝ), c * ∑ i, v i ^ 2 ≤ v ⬝ᵥ (ε x *ᵥ v)

/-- **Compactness** (README 10.1), in sequential form: a sequence bounded in the graph norm of
`{F ∈ H₀(curl, Ω) : εF ∈ H(div, Ω)}` ∪ `{F ∈ H(curl, Ω) : εF ∈ H₀(div, Ω)}` has a subsequence that
is Cauchy in `L²(Ω)`. -/
theorem isCompact_hcurl0_inter_hdiv {Ω : Set (Ambient E)} {L : ℝ≥0}
    (hΩ : Ω.IsLipschitzDomainWith L) (hb : Bornology.IsBounded Ω)
    {ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ} (hε : IsPermittivity ε)
    (F G : ℕ → Ambient E → Fin 3 → ℂ) (g : ℕ → Ambient E → ℂ) (C : ℝ)
    (hF : ∀ j, MemLp (F j) 2 (volume.restrict Ω) ∧ MemLp (G j) 2 (volume.restrict Ω) ∧
      MemLp (g j) 2 (volume.restrict Ω))
    (hcurl : ∀ j, (HasWeakCurl0 b Ω (F j) (G j) ∧ HasWeakDiv b Ω (epsMul ε (F j)) (g j)) ∨
      (HasWeakCurl b Ω (F j) (G j) ∧ HasWeakDiv0 b Ω (epsMul ε (F j)) (g j)))
    (hC : ∀ j, ∫ x in Ω, (‖F j x‖ ^ 2 + ‖G j x‖ ^ 2 + ‖g j x‖ ^ 2) ≤ C) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (fun mn : ℕ × ℕ ↦ ∫ x in Ω, ‖F (φ mn.1) x - F (φ mn.2) x‖ ^ 2) atTop (𝓝 0) := by
  sorry

/-- `E ∈ H₀(curl, Ω)` solves the cavity problem with data `f` and `k² = lam`:
`∫_Ω (curl E·curl v̄ − lam εE·v̄) = ∫_Ω f·v̄` for every `v ∈ H₀(curl, Ω)` (README 10.2). -/
def IsCavitySolution (Ω : Set (Ambient E)) (ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ) (lam : ℝ)
    (f Ef : Ambient E → Fin 3 → ℂ) : Prop :=
  ∃ G, MemLp Ef 2 (volume.restrict Ω) ∧ MemLp G 2 (volume.restrict Ω) ∧ HasWeakCurl0 b Ω Ef G ∧
    ∀ v Gv, MemLp v 2 (volume.restrict Ω) → MemLp Gv 2 (volume.restrict Ω) →
      HasWeakCurl0 b Ω v Gv →
        ∫ x in Ω, (dot (G x) (star (Gv x)) - lam * dot (epsMul ε Ef x) (star (v x))) =
          ∫ x in Ω, dot (f x) (star (v x))

/-- `lam > 0` is a **Maxwell eigenvalue** of `(Ω, ε)` (README 10.2). -/
def IsMaxwellEigenvalue (Ω : Set (Ambient E)) (ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ)
    (lam : ℝ) : Prop :=
  0 < lam ∧ ∃ Ef, IsCavitySolution b Ω ε lam 0 Ef ∧ ¬ Ef =ᵐ[volume.restrict Ω] 0

/-- **The Maxwell eigenvalues** (README 10.2): an infinite subset of `(0, ∞)` with finitely many
elements below every bound. -/
theorem maxwellEigenvalues_discrete {Ω : Set (Ambient E)} {L : ℝ≥0}
    (hΩ : Ω.IsLipschitzDomainWith L) (hb : Bornology.IsBounded Ω) (hne : Ω.Nonempty)
    {ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ} (hε : IsPermittivity ε) :
    {lam | IsMaxwellEigenvalue b Ω ε lam}.Infinite ∧
      ∀ M : ℝ, {lam | IsMaxwellEigenvalue b Ω ε lam ∧ lam ≤ M}.Finite := by
  sorry

/-- **Orthogonality** (README 10.2): eigenfunctions for different eigenvalues are orthogonal for
`(ε·, ·)`. -/
theorem integral_epsMul_dot_star_eq_zero {Ω : Set (Ambient E)}
    {ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ} (hε : IsPermittivity ε) {l₁ l₂ : ℝ} (hl : l₁ ≠ l₂)
    {E₁ E₂ : Ambient E → Fin 3 → ℂ} (h₁ : IsCavitySolution b Ω ε l₁ 0 E₁)
    (h₂ : IsCavitySolution b Ω ε l₂ 0 E₂) :
    ∫ x in Ω, dot (epsMul ε E₁ x) (star (E₂ x)) = 0 := by
  sorry

/-- **Finite multiplicity** (README 10.2): the eigenfunctions for `lam > 0` span a
finite-dimensional subspace of `L²(Ω)`. -/
theorem finiteDimensional_maxwellEigenspace {Ω : Set (Ambient E)} {L : ℝ≥0}
    (hΩ : Ω.IsLipschitzDomainWith L) (hb : Bornology.IsBounded Ω)
    {ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ} (hε : IsPermittivity ε) {lam : ℝ} (hlam : 0 < lam) :
    FiniteDimensional ℂ (Submodule.span ℂ {F : Lp (Fin 3 → ℂ) 2 (volume.restrict Ω) |
      IsCavitySolution b Ω ε lam 0 (F : Ambient E → Fin 3 → ℂ)}) := by
  sorry

/-- **The Fredholm alternative for the cavity problem** (README 10.2). -/
theorem existsUnique_cavity {Ω : Set (Ambient E)} {L : ℝ≥0} (hΩ : Ω.IsLipschitzDomainWith L)
    (hb : Bornology.IsBounded Ω) {ε : Ambient E → Matrix (Fin 3) (Fin 3) ℝ}
    (hε : IsPermittivity ε) {k : ℝ} (hk : 0 < k) (f : Ambient E → Fin 3 → ℂ)
    (hf : MemLp f 2 (volume.restrict Ω)) :
    (¬ IsMaxwellEigenvalue b Ω ε (k ^ 2) → (∃ Ef, IsCavitySolution b Ω ε (k ^ 2) f Ef) ∧
      ∀ E₁ E₂, IsCavitySolution b Ω ε (k ^ 2) f E₁ → IsCavitySolution b Ω ε (k ^ 2) f E₂ →
        E₁ =ᵐ[volume.restrict Ω] E₂) ∧
      (IsMaxwellEigenvalue b Ω ε (k ^ 2) → ((∃ Ef, IsCavitySolution b Ω ε (k ^ 2) f Ef) ↔
        ∀ Ef, IsCavitySolution b Ω ε (k ^ 2) 0 Ef → ∫ x in Ω, dot (f x) (star (Ef x)) = 0)) := by
  sorry

/-- **Scattering by a perfect conductor** (README 10.3): `(Es, Hs)` is a radiating Maxwell pair
outside `D`, and `E = Ei + Es` satisfies `ν × E = 0` on `∂D` weakly:
`∫_((closure D)ᶜ) (curl E·φ − E·curl φ) = 0` for every smooth compactly supported `φ`, and `E` has a
square-integrable curl near `∂D`. -/
def IsPerfectConductorScattering (D : Set (Ambient E)) (k : ℝ)
    (Ei Es Hs : Ambient E → Fin 3 → ℂ) : Prop :=
  IsMaxwellOn b k Es Hs (closure D)ᶜ ∧ IsSilverMuller b Es Hs ∧
    ∃ R : ℝ, closure D ⊆ Metric.ball 0 R ∧
      IsHcurl b (exteriorOpens D R) (fun x ↦ Ei x + Es x) ∧
      ∀ φ : Ambient E → Fin 3 → ℂ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) φ → HasCompactSupport φ →
        ∫ x in (closure D)ᶜ, (dot (curl b (fun y ↦ Ei y + Es y) x) (φ x) -
          dot (Ei x + Es x) (curl b φ x)) = 0

/-- **Existence and uniqueness for the perfect conductor** (README 10.3), for an incident Maxwell
pair on the whole space. -/
theorem existsUnique_perfectConductor {D : Set (Ambient E)} {L : ℝ≥0}
    (hD : D.IsLipschitzDomainWith L) (hb : Bornology.IsBounded D)
    (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k) {Ei Hi : Ambient E → Fin 3 → ℂ}
    (hi : IsMaxwellOn b k Ei Hi univ) :
    ∃ Es Hs, IsPerfectConductorScattering b D k Ei Es Hs ∧
      ∀ Es' Hs', IsPerfectConductorScattering b D k Ei Es' Hs' →
        EqOn Es' Es (closure D)ᶜ ∧ EqOn Hs' Hs (closure D)ᶜ := by
  sorry

/-- **Smooth boundaries** (README 10.3): on a `C²` domain, a solution with boundary values in the
uniform sense satisfies `ν × E = 0` pointwise. -/
theorem perfectConductor_eq_classical {D : Set (Ambient E)} (hD : IsC2Domain D)
    (hb : Bornology.IsBounded D) (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    {Ei Hi Es Hs Et : Ambient E → Fin 3 → ℂ} (hi : IsMaxwellOn b k Ei Hi univ)
    (h : IsPerfectConductorScattering b D k Ei Es Hs)
    (hEt : HasUniformLimit D 1 (fun x ↦ Ei x + Es x) Et) :
    ∀ y ∈ frontier D, crossProduct (coords b (outerUnitNormal D y)) (Et y) = 0 := by
  sorry

/-! ## Layer 11: inhomogeneous media -/

/-- An **electromagnetic total field** for the index `n` (README 11.1): `curl E − ikH = 0`,
`curl H + ik n E = 0`, and `(E − Ei, H − Hi)` satisfies the Silver–Müller condition. -/
def IsEMTotalField (k : ℝ) (n : Ambient E → ℂ) (Ei Hi Ef Hf : Ambient E → Fin 3 → ℂ) : Prop :=
  ContDiff ℝ 1 Ef ∧ ContDiff ℝ 1 Hf ∧
    (∀ x, curl b Ef x - (I * k) • Hf x = 0 ∧ curl b Hf x + (I * k * n x) • Ef x = 0) ∧
    IsSilverMuller b (fun x ↦ Ef x - Ei x) (fun x ↦ Hf x - Hi x)

/-- The hypotheses on the index of Layer 11: `C²`, `Im n ≥ 0`, `n ≠ 0` and `n = 1` outside
`B_ρ`. -/
def IsEMIndex (n : Ambient E → ℂ) (ρ : ℝ) : Prop :=
  ContDiff ℝ 2 n ∧ (∀ x, 0 ≤ (n x).im) ∧ (∀ x, n x ≠ 0) ∧ ∀ x, ρ < ‖x‖ → n x = 1

/-- **The vector Lippmann–Schwinger equation** (README 11.1). -/
theorem isEMTotalField_iff {k : ℝ} (hk : 0 < k) {n : Ambient E → ℂ} {ρ : ℝ}
    (hn : IsEMIndex n ρ) {Ei Hi : Ambient E → Fin 3 → ℂ} (hi : IsMaxwellOn b k Ei Hi univ)
    (Ef : Ambient E → Fin 3 → ℂ) :
    (∃ Hf, IsEMTotalField b k n Ei Hi Ef Hf) ↔ Continuous Ef ∧ ∀ x, Ef x = Ei x -
      ((k : ℂ) ^ 2) • (∫ y, (helmholtzKernel E k (x - y) * (1 - n y)) • Ef y) +
      (fun i ↦ fderiv ℝ (fun z ↦ ∫ y, helmholtzKernel E k (z - y) *
        (dot (fun j ↦ fderiv ℝ n y (b j)) (Ef y) / n y)) x (b i)) := by
  sorry

/-- **Unique solvability** (README 11.1). -/
theorem existsUnique_emTotalField {k : ℝ} (hk : 0 < k) {n : Ambient E → ℂ} {ρ : ℝ}
    (hn : IsEMIndex n ρ) {Ei Hi : Ambient E → Fin 3 → ℂ} (hi : IsMaxwellOn b k Ei Hi univ) :
    ∃ Ef Hf, IsEMTotalField b k n Ei Hi Ef Hf ∧
      ∀ Ef' Hf', IsEMTotalField b k n Ei Hi Ef' Hf' → Ef' = Ef ∧ Hf' = Hf := by
  sorry

/-- **The far field of a medium** (README 11.1):
`E_∞(x̂) = (k²/(4π)) x̂ × (x̂ × ∫ m E e^(−ik x̂·y) dy)`. -/
theorem emFarField_medium {k : ℝ} (hk : 0 < k) {n : Ambient E → ℂ} {ρ : ℝ}
    (hn : IsEMIndex n ρ) {Ei Hi Ef Hf : Ambient E → Fin 3 → ℂ} (hi : IsMaxwellOn b k Ei Hi univ)
    (h : IsEMTotalField b k n Ei Hi Ef Hf) (ω : Ambient E) (hω : ‖ω‖ = 1) :
    emFarField E k (fun x ↦ Ef x - Ei x) ω = ((k : ℂ) ^ 2 / (4 * Real.pi)) •
      crossProduct (coords b ω) (crossProduct (coords b ω)
        (∫ y, ((1 - n y) * cexp (-(I * k * ⟪ω, y⟫))) • Ef y)) := by
  sorry

/-- **Electromagnetic reciprocity** (README 11.2), for media: with `Es d p` the scattered electric
field for the incident plane wave of direction `d` and polarization `p`,
`q·E_∞(x̂; d, p) = p·E_∞(−d; −x̂, q)`. -/
theorem emFarField_reciprocity {k : ℝ} (hk : 0 < k) {n : Ambient E → ℂ} {ρ : ℝ}
    (hn : IsEMIndex n ρ) (Es : Ambient E → (Fin 3 → ℂ) → Ambient E → Fin 3 → ℂ)
    (hEs : ∀ d p, ‖d‖ = 1 → dot (coords b d) p = 0 → ∃ Hf, IsEMTotalField b k n
      (fun x ↦ cexp (I * k * ⟪x, d⟫) • p)
      (fun x ↦ (I * k)⁻¹ • curl b (fun y ↦ cexp (I * k * ⟪y, d⟫) • p) x)
      (fun x ↦ cexp (I * k * ⟪x, d⟫) • p + Es d p x) Hf)
    {x d : Ambient E} (hx : ‖x‖ = 1) (hd : ‖d‖ = 1) {p q : Fin 3 → ℂ}
    (hp : dot (coords b d) p = 0) (hq : dot (coords b x) q = 0) :
    dot q (emFarField E k (Es d p) x) = dot p (emFarField E k (Es (-x) q) (-d)) := by
  sorry

/-- **Electromagnetic reciprocity for perfect conductors** (README 11.2): with `Es d p` the
scattered electric field of 10.3 for the incident plane wave of direction `d` and polarization
`p`, `q·E_∞(x̂; d, p) = p·E_∞(−d; −x̂, q)`. -/
theorem emFarField_reciprocity_perfectConductor {D : Set (Ambient E)} {L : ℝ≥0}
    (hD : D.IsLipschitzDomainWith L) (hb : Bornology.IsBounded D)
    (hc : IsConnected (closure D)ᶜ) {k : ℝ} (hk : 0 < k)
    (Es : Ambient E → (Fin 3 → ℂ) → Ambient E → Fin 3 → ℂ)
    (hEs : ∀ d p, ‖d‖ = 1 → dot (coords b d) p = 0 → ∃ Hs, IsPerfectConductorScattering b D k
      (fun x ↦ cexp (I * k * ⟪x, d⟫) • p) (Es d p) Hs)
    {x d : Ambient E} (hx : ‖x‖ = 1) (hd : ‖d‖ = 1) {p q : Fin 3 → ℂ}
    (hp : dot (coords b d) p = 0) (hq : dot (coords b x) q = 0) :
    dot q (emFarField E k (Es d p) x) = dot p (emFarField E k (Es (-x) q) (-d)) := by
  sorry

end Maxwell

#check @Complex.besselJ
#check @MeasureTheory.Measure.toSphere
#check @MeasureTheory.Measure.toSphere_apply_univ
#check @crossProduct
#check @Laplacian.laplacian
#check @InnerProductSpace.instLaplacian
#check @InnerProductSpace.HarmonicOnNhd
#check @gradient
#check @limUnder
#check @TendstoUniformly
#check @IsCompactOperator
#check @HolderWith
#check @AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero
#check @TauCeti.normalCylinder
#check @TauCeti.W1p
#check @TauCeti.W1p.value
#check @TauCeti.W1p.frontierTrace
#check @TauCeti.W1p.mem_w1p0Submodule_iff_frontierTrace_eq_zero
#check @Set.IsLipschitzDomainWith
#check @IsCompactOperator.hasEigenvalue_or_mem_resolventSet
#check @ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot
#check @ContinuousLinearMap.finite_dimensional_eigenspace
#check @IsCoercive.continuousLinearEquivOfBilin

end TauCetiRoadmap.TimeHarmonicScattering
