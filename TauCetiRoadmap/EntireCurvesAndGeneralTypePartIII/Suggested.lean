module

import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Analysis.InnerProductSpace.GramMatrix
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Lp.MeasurableSpace
import Mathlib.Data.EReal.Basic
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.MeasureTheory.Integral.CircleAverage
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Topology.Semicontinuity.Basic
import TauCeti.Analysis.Complex.LeviForm.Basic
import TauCeti.Analysis.Complex.Wirtinger.Basic
import TauCeti.Analysis.InnerProductSpace.FubiniStudy

/-!
# Entire curves and general type, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the four headline theorems of the roadmap, (4), (58), (21)
and (29), and the peak functions (19), the L² step on which the bump property (21) rests:

* (4) for a function of class P on an open subset of `ℂ^n` (upper semicontinuous and locally
  bounded below), plurisubharmonicity in viscosity form (smooth functions touching from above
  have nonnegative Levi form) is the same as the sub-mean-value inequality on affine discs;
* (58) the viscosity bound of the envelope: on a smooth cone with a curvature field, the
  infimum of the supersolutions at level `δ`, read in a holomorphic chart through frames and
  bounded below there, gives a weight of class P satisfying `det ≥ c > 0` in the viscosity sense
  on a polydisc about each point;
* (19) holomorphic peak functions with Gaussian decay for a smooth weight on a polydisc whose
  Levi form lies between `l` and `Λ`, with a constant depending on `n`, `l`, `Λ` only;
* (21) the bump property of a bounded weight of class P satisfying `det ≥ c > 0` in the
  viscosity sense on a polydisc;
* (29) many linearly independent polynomials with growth bounds on the points of branched-cover
  data, for a weight with local determinant bounds along the branches.

Every headline theorem is statable at the pins. A roadmap's Lean file cannot import another's,
so the carriers these statements need from the earlier parts of the family are restated first,
with real bodies: from EntireCurvesAndGeneralType §§4.1–4.5, cones with their points, tangent
vectors and frames, the Fubini–Study length, Gram determinants, the Levi form, curvature fields,
scale-invariant functions and the forms `ω_(δ,φ)` and `Φ_(δ,φ)`, and the family `F_χ`; from
EntireCurvesAndGeneralTypePartII §8.2, supersolutions at a level and their infimum; from
EntireCurvesAndGeneralType §6.1, branched-cover data with their points, branches and the values
`X/Δ^e`. Points of `ℂ^n` live in `EuclideanSpace ℂ (Fin n)`; the open polydisc `B(y, s)` is the
ball of radius `s` about `y` for the maximum of the moduli of the coordinates.
-/

noncomputable section

open MeasureTheory Metric Set Filter Topology ComplexConjugate
open scoped ContDiff ComplexOrder Matrix InnerProductSpace

namespace TauCetiRoadmap.EntireCurvesAndGeneralTypePartIII

/-! ## Carriers restated from EntireCurvesAndGeneralType and EntireCurvesAndGeneralTypePartII -/

/-- A cone of dimension `n` in `ℂ^N`, `N = n + 1 + c` (EntireCurvesAndGeneralType §4.1):
homogeneous polynomials `G_1, …, G_r` such that at every common zero `y ≠ 0` some `c` of them have
linearly independent gradients and, for a polynomial `h` with `h(y) ≠ 0`, every `h G_j` lies in the
ideal of those `c`. -/
structure Cone (N n : ℕ) where
  /-- The number of equations. -/
  r : ℕ
  /-- The codimension of the cone. -/
  c : ℕ
  /-- The equations `G_1, …, G_r`. -/
  eqn : Fin r → MvPolynomial (Fin N) ℂ
  dim_eq : n + 1 + c = N
  isHomogeneous : ∀ j, ∃ e, (eqn j).IsHomogeneous e
  smooth : ∀ y : EuclideanSpace ℂ (Fin N), y ≠ 0 → (∀ j, MvPolynomial.eval ⇑y (eqn j) = 0) →
    ∃ μ : Fin c → Fin r,
      LinearIndependent ℂ (fun a i => MvPolynomial.eval ⇑y (MvPolynomial.pderiv i (eqn (μ a)))) ∧
      ∃ h : MvPolynomial (Fin N) ℂ, MvPolynomial.eval ⇑y h ≠ 0 ∧
        ∀ j, h * eqn j ∈ Ideal.span (Set.range fun a => eqn (μ a))

namespace Cone

variable {N n : ℕ}

/-- The points of a cone: the common zeros `y ≠ 0` of its equations. -/
def pts (C : Cone N n) : Set (EuclideanSpace ℂ (Fin N)) :=
  {y | y ≠ 0 ∧ ∀ j, MvPolynomial.eval ⇑y (C.eqn j) = 0}

/-- `V` is tangent at `y`: `∇G_j(y) · V = 0` for every equation (bilinear pairing). -/
def IsTangent (C : Cone N n) (y V : EuclideanSpace ℂ (Fin N)) : Prop :=
  ∀ j, ∑ i, MvPolynomial.eval ⇑y (MvPolynomial.pderiv i (C.eqn j)) * V i = 0

/-- A frame at `y`: `y ∈ pts` and `n + 1` linearly independent tangent vectors at `y`; it is a
frame through `y` when its first vector is `y`. -/
def IsFrame (C : Cone N n) (y : EuclideanSpace ℂ (Fin N))
    (B : Fin (n + 1) → EuclideanSpace ℂ (Fin N)) : Prop :=
  y ∈ C.pts ∧ (∀ a, C.IsTangent y (B a)) ∧ LinearIndependent ℂ B

end Cone

/-- The Fubini–Study length `FS(y; V) = (|y|² |V|² - |⟪y, V⟫|²)/|y|⁴`, with no factor `1/π`:
`π` times the real part of Tau Ceti's homogeneous Fubini–Study form at `y`, evaluated on `V`. -/
def fsLength {N : ℕ} (y V : EuclideanSpace ℂ (Fin N)) : ℝ :=
  Real.pi * (TauCeti.fubiniStudyHermitian ℂ y V V).re

/-- The Gram determinant `Gram(B) = det(⟪B_a, B_b⟫)`, a real number. -/
def gramDet {N k : ℕ} (B : Fin k → EuclideanSpace ℂ (Fin N)) : ℝ :=
  (Matrix.gram ℂ B).det.re

/-- `Lev(f; y; v)`, the real part of Tau Ceti's Levi form of `f` at `y` on `v`; for `f` of class
`C²` near `y` it is `(D²f(y)(v, v) + D²f(y)(iv, iv))/4`. -/
def lev {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (f : E → ℝ) (y v : E) : ℝ :=
  (TauCeti.leviForm f y v v).re

/-- The Hermitian form `H(V) = ⟪V, H V⟫` of a matrix `H`, its real part. -/
def hermForm {N : ℕ} (H : Matrix (Fin N) (Fin N) ℂ) (V : EuclideanSpace ℂ (Fin N)) : ℝ :=
  (star ⇑V ⬝ᵥ H *ᵥ ⇑V).re

/-- A curvature field of a cone (EntireCurvesAndGeneralType §4.4): continuous on `pts`, Hermitian
positive semidefinite with `K(y) y = 0` and `K(c y) = |c|⁻² K(y)`, and computing the Levi form of
`log Gram` along analytic framed curves. -/
def Cone.IsCurvatureField {N n : ℕ} (C : Cone N n)
    (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ) : Prop :=
  ContinuousOn K C.pts ∧
    (∀ y ∈ C.pts, (K y).PosSemidef ∧ K y *ᵥ ⇑y = 0 ∧
      ∀ c : ℂ, c ≠ 0 → K (c • y) = (‖c‖ ^ 2)⁻¹ • K y) ∧
    ∀ (X : ℂ → EuclideanSpace ℂ (Fin N)) (B : ℂ → Fin (n + 1) → EuclideanSpace ℂ (Fin N)) (z : ℂ),
      AnalyticAt ℂ X z → AnalyticAt ℂ B z → (∀ᶠ t in 𝓝 z, C.IsFrame (X t) (B t)) →
      lev (fun t => Real.log (gramDet (B t))) z 1 = hermForm (K (X z)) (deriv X z)

/-- A scale-invariant function: smooth on `ℂ^N ∖ {0}` with `φ(c y) = φ(y)` for `c ≠ 0`. -/
def IsScaleInvariant {N : ℕ} (φ : EuclideanSpace ℂ (Fin N) → ℝ) : Prop :=
  ContDiffOn ℝ ∞ φ {0}ᶜ ∧ ∀ (c : ℂ) y, c ≠ 0 → φ (c • y) = φ y

/-- The form `ω_(δ,φ)(y; V) = (1 + δ) K(y)(V) - (n + 1 - δ) FS(y; V) + Lev(φ; y; V)`. -/
def omega {N : ℕ} (n : ℕ) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ) (δ : ℝ)
    (φ : EuclideanSpace ℂ (Fin N) → ℝ) (y V : EuclideanSpace ℂ (Fin N)) : ℝ :=
  (1 + δ) * hermForm (K y) V - (n + 1 - δ) * fsLength y V + lev φ y V

/-- The potential `Φ_(δ,φ)(y, B) = (1 + δ) log Gram(B) - (n + 1 - δ) log |y|² + φ(y)`. -/
def potential {N : ℕ} (n : ℕ) (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ)
    (y : EuclideanSpace ℂ (Fin N)) (B : Fin (n + 1) → EuclideanSpace ℂ (Fin N)) : ℝ :=
  (1 + δ) * Real.log (gramDet B) - (n + 1 - δ) * Real.log (‖y‖ ^ 2) + φ y

/-- The family `F_χ(t) = (χ(t), ∂_1χ(t), …, ∂_nχ(t))` of a map `χ : ℂ^n → ℂ^N`
(EntireCurvesAndGeneralType §4.1). -/
def frameOf {n N : ℕ} (χ : EuclideanSpace ℂ (Fin n) → EuclideanSpace ℂ (Fin N))
    (t : EuclideanSpace ℂ (Fin n)) : Fin (n + 1) → EuclideanSpace ℂ (Fin N) :=
  Fin.cons (χ t) fun j => fderiv ℂ χ t (EuclideanSpace.single j 1)

namespace Cone

variable {N n : ℕ}

/-- `φ` is a supersolution at level `δ` at `y` (EntireCurvesAndGeneralTypePartII §8.2(a)): some
frame `(y, V_1, …, V_n)` through `y` has `Σ_j ω_(δ,φ)(y; V_j) < n` and
`Gram(y, V_1, …, V_n) > e^(-φ(y)) |y|^(2(n+1))`. -/
def IsSupersolutionAt (C : Cone N n) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) (y : EuclideanSpace ℂ (Fin N)) : Prop :=
  ∃ V : Fin n → EuclideanSpace ℂ (Fin N), C.IsFrame y (Fin.cons y V) ∧
    ∑ j, omega n K δ φ y (V j) < n ∧
    Real.exp (-φ y) * ‖y‖ ^ (2 * (n + 1)) < gramDet (Fin.cons y V : Fin (n + 1) → _)

/-- A supersolution at level `δ` (EntireCurvesAndGeneralTypePartII §8.2(a)): a scale-invariant
`φ` that is a supersolution at level `δ` at every point of the cone. -/
def IsSupersolution (C : Cone N n) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) : Prop :=
  IsScaleInvariant φ ∧ ∀ y ∈ C.pts, C.IsSupersolutionAt K δ φ y

/-- The infimum `φ_min,δ(y) ∈ [-∞, +∞]` of the values at `y` of the supersolutions at level `δ`
(EntireCurvesAndGeneralTypePartII §8.2(b)), `+∞` when there is none. -/
def phiMin (C : Cone N n) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ) (δ : ℝ)
    (y : EuclideanSpace ℂ (Fin N)) : EReal :=
  ⨅ (φ : EuclideanSpace ℂ (Fin N) → ℝ) (_ : C.IsSupersolution K δ φ), (φ y : EReal)

end Cone

/-- Branched-cover data `Z = (P, Δ)` in `n` variables (EntireCurvesAndGeneralType §6.1):
`P ∈ ℂ[ξ][t]` monic of positive degree in `t` and `Δ ∈ ℂ[ξ] ∖ {0}` with `Δ = a P + b ∂_t P` for
some `a, b ∈ ℂ[ξ][t]`. -/
structure BranchedCoverData (n : ℕ) where
  /-- The polynomial `P(ξ, t)`. -/
  P : Polynomial (MvPolynomial (Fin n) ℂ)
  /-- The polynomial `Δ(ξ)`. -/
  Δ : MvPolynomial (Fin n) ℂ
  monic : P.Monic
  natDegree_pos : 0 < P.natDegree
  Δ_ne_zero : Δ ≠ 0
  exists_eq : ∃ a b : Polynomial (MvPolynomial (Fin n) ℂ),
    Polynomial.C Δ = a * P + b * Polynomial.derivative P

/-- The value `S(ξ, t)` of `S ∈ ℂ[ξ][t]` at `p = (ξ, t) ∈ ℂ^n × ℂ`. -/
def evalAt {n : ℕ} (S : Polynomial (MvPolynomial (Fin n) ℂ)) (p : EuclideanSpace ℂ (Fin n) × ℂ) :
    ℂ :=
  (S.map (MvPolynomial.eval ⇑p.1)).eval p.2

namespace BranchedCoverData

variable {n : ℕ}

/-- The points `Z.pts = {(ξ, t) : P(ξ, t) = 0, Δ(ξ) ≠ 0}`. -/
def pts (Z : BranchedCoverData n) : Set (EuclideanSpace ℂ (Fin n) × ℂ) :=
  {p | evalAt Z.P p = 0 ∧ MvPolynomial.eval ⇑p.1 Z.Δ ≠ 0}

/-- A branch `(U, β)`: `U ⊆ ℂ^n` open and `β` holomorphic on `U` with `(ξ, β(ξ)) ∈ Z.pts` for
`ξ ∈ U`. -/
def IsBranch (Z : BranchedCoverData n) (U : Set (EuclideanSpace ℂ (Fin n)))
    (β : EuclideanSpace ℂ (Fin n) → ℂ) : Prop :=
  IsOpen U ∧ DifferentiableOn ℂ β U ∧ ∀ ξ ∈ U, (ξ, β ξ) ∈ Z.pts

/-- `|(X/Δ^e)(p)|² = Σ_i |X_i(p)|² / |Δ(ξ)|^(2e)` for `p = (ξ, t)`. -/
def quotNormSq (Z : BranchedCoverData n) (e : ℕ) {N : ℕ}
    (X : Fin N → Polynomial (MvPolynomial (Fin n) ℂ)) (p : EuclideanSpace ℂ (Fin n) × ℂ) : ℝ :=
  ∑ i, ‖evalAt (X i) p‖ ^ 2 / ‖MvPolynomial.eval ⇑p.1 Z.Δ‖ ^ (2 * e)

end BranchedCoverData

/-! ## Layer 12: Monge–Ampère bounds in the viscosity sense and the envelope of supersolutions -/

/-- The open polydisc `B(y, s) = {z : max_i |z_i - y_i| < s}`. -/
def polydisc {n : ℕ} (y : EuclideanSpace ℂ (Fin n)) (s : ℝ) : Set (EuclideanSpace ℂ (Fin n)) :=
  WithLp.ofLp ⁻¹' ball (WithLp.ofLp y) s

/-- **12.1(a)** `w` is of class P on `Ω`: upper semicontinuous on `Ω`, and bounded below on a
neighbourhood of each point of `Ω`. -/
def IsClassP {E : Type*} [TopologicalSpace E] (Ω : Set E) (w : E → ℝ) : Prop :=
  UpperSemicontinuousOn w Ω ∧ ∀ y ∈ Ω, ∃ b : ℝ, ∀ᶠ z in 𝓝 y, b ≤ w z

/-- **12.1(b)** `f` satisfies `det ≥ c` at `y`: `Σ_j Lev(f; y; M_j) ≥ n` for every complex
`n × n` matrix `M` with `c |det M|² > 1`, `M_j` the rows of `M`. -/
def DetGeAt {n : ℕ} (c : ℝ) (f : EuclideanSpace ℂ (Fin n) → ℝ) (y : EuclideanSpace ℂ (Fin n)) :
    Prop :=
  ∀ M : Matrix (Fin n) (Fin n) ℂ, 1 < c * ‖M.det‖ ^ 2 →
    (n : ℝ) ≤ ∑ j, lev f y (WithLp.toLp 2 (M j))

/-- **12.1(c)** `w` satisfies `det ≥ c` in the viscosity sense on `Ω`: every smooth `ψ` such that
`w - ψ` has a local maximum at a point `y ∈ Ω` satisfies `det ≥ c` at `y`. -/
def DetGeViscosity {n : ℕ} (c : ℝ) (w : EuclideanSpace ℂ (Fin n) → ℝ)
    (Ω : Set (EuclideanSpace ℂ (Fin n))) : Prop :=
  ∀ ψ : EuclideanSpace ℂ (Fin n) → ℝ, ContDiff ℝ ∞ ψ → ∀ y ∈ Ω,
    IsLocalMax (fun z => w z - ψ z) y → DetGeAt c ψ y

/-- The weight of **(58)**: `w(t) = Φ_(δ, φ_min,δ)(χ(t), F_χ(t)) - (1 + δ) log |g(t)|²`. -/
def Cone.envelopeWeight {N n : ℕ} (C : Cone N n)
    (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ) (δ : ℝ)
    (χ : EuclideanSpace ℂ (Fin n) → EuclideanSpace ℂ (Fin N)) (g : EuclideanSpace ℂ (Fin n) → ℂ)
    (t : EuclideanSpace ℂ (Fin n)) : ℝ :=
  potential n δ (fun y => (C.phiMin K δ y).toReal) (χ t) (frameOf χ t) -
    (1 + δ) * Real.log (‖g t‖ ^ 2)

/-- **(58)** The viscosity bound of the envelope. Let `(C, K)` be a cone of dimension `n ≥ 1` with
a curvature field, `δ` real, `U ⊆ ℂ^n` open, and `χ`, `g` holomorphic on `U` such that for every
`t ∈ U`, `F_χ(t)` is a frame through `χ(t)`, `g(t) ≠ 0`, and the supersolutions at level `δ` are
`≥ -D` along `χ` near `t` for some `D`. Then `φ_min,δ` is finite on `χ(U)`, the weight
`Φ_(δ, φ_min,δ)(χ, F_χ) - (1 + δ) log |g|²` is of class P on `U`, and every `t ∈ U` has a polydisc
`B(t, r) ⊆ U` on which it satisfies `det ≥ c` in the viscosity sense for some `c > 0`.
(AAC26, step 58, which states the last two conclusions; the finiteness of `φ_min,δ` is this
roadmap's.) -/
theorem Cone.envelope_viscosity_bound {N n : ℕ} (hn : 1 ≤ n) (C : Cone N n)
    (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ) (hK : C.IsCurvatureField K) (δ : ℝ)
    (U : Set (EuclideanSpace ℂ (Fin n))) (hU : IsOpen U)
    (χ : EuclideanSpace ℂ (Fin n) → EuclideanSpace ℂ (Fin N)) (g : EuclideanSpace ℂ (Fin n) → ℂ)
    (hχ : DifferentiableOn ℂ χ U) (hg : DifferentiableOn ℂ g U)
    (hframe : ∀ t ∈ U, C.IsFrame (χ t) (frameOf χ t)) (hg0 : ∀ t ∈ U, g t ≠ 0)
    (hbdd : ∀ t ∈ U, ∃ D : ℝ, ∀ᶠ s in 𝓝 t, ∀ φ, C.IsSupersolution K δ φ → -D ≤ φ (χ s)) :
    (∀ t ∈ U, C.phiMin K δ (χ t) ≠ ⊥ ∧ C.phiMin K δ (χ t) ≠ ⊤) ∧
      IsClassP U (C.envelopeWeight K δ χ g) ∧
      ∀ t ∈ U, ∃ r > 0, polydisc t r ⊆ U ∧
        ∃ c > 0, DetGeViscosity c (C.envelopeWeight K δ χ g) (polydisc t r) := by
  sorry

/-! ## Layer 13: Plurisubharmonic functions in disc form and in viscosity form -/

/-- **13.1(a)** `w` is plurisubharmonic in disc form on `Ω`: of class P on `Ω`, and
`w(y) ≤ m(ζ ↦ w(y + ζ v))`, the mean over the unit circle, whenever `y + ζ v ∈ Ω` for `|ζ| ≤ 1`. -/
def IsPshDisc {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (Ω : Set E) (w : E → ℝ) :
    Prop :=
  IsClassP Ω w ∧ ∀ y v : E, (∀ ζ : ℂ, ‖ζ‖ ≤ 1 → y + ζ • v ∈ Ω) →
    w y ≤ Real.circleAverage (fun ζ => w (y + ζ • v)) 0 1

/-- **13.1(b)** `w` is plurisubharmonic in viscosity form on `Ω`: `Lev(ψ; y; v) ≥ 0` for every
`v` whenever `ψ` is smooth and `w - ψ` has a local maximum at `y ∈ Ω`. -/
def IsPshViscosity {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (Ω : Set E)
    (w : E → ℝ) : Prop :=
  ∀ ψ : E → ℝ, ContDiff ℝ ∞ ψ → ∀ y ∈ Ω, IsLocalMax (fun z => w z - ψ z) y → ∀ v, 0 ≤ lev ψ y v

/-- **(4)** The two forms of plurisubharmonicity agree: for `w` of class P on an open
`Ω ⊆ ℂ^n`, `w` is plurisubharmonic in viscosity form on `Ω` exactly when it is plurisubharmonic
in disc form there. (AAC26, step 4.) -/
theorem isPshViscosity_iff_isPshDisc {n : ℕ} {Ω : Set (EuclideanSpace ℂ (Fin n))}
    (hΩ : IsOpen Ω) {w : EuclideanSpace ℂ (Fin n) → ℝ} (hw : IsClassP Ω w) :
    IsPshViscosity Ω w ↔ IsPshDisc Ω w := by
  sorry

/-! ## Layer 15: Peak functions and the bump property -/

/-- **(19)** Peak functions with Gaussian decay: for `n ≥ 1`, `l > 0` and `Λ` there is `C` such
that for every `R ≥ 3` and every `v` smooth on the polydisc `B(0, R)` with
`l |u|² ≤ Lev(v; y; u) ≤ Λ |u|²` there, some `h` holomorphic on `B(0, R)` has
`∫_(B(0,1)) |h|² e^(-v) ≥ 1` and `|h(y)|² e^(-v(y)) ≤ C e^(-(l/8) ‖y‖_∞²)` on `B(0, R - 1)`.
(AAC26, step 19.) -/
theorem exists_peak_function (n : ℕ) (hn : 1 ≤ n) (l Λ : ℝ) (hl : 0 < l) :
    ∃ C : ℝ, ∀ R : ℝ, 3 ≤ R → ∀ v : EuclideanSpace ℂ (Fin n) → ℝ,
      ContDiffOn ℝ ∞ v (polydisc 0 R) →
      (∀ y ∈ polydisc 0 R, ∀ u, l * ‖u‖ ^ 2 ≤ lev v y u ∧ lev v y u ≤ Λ * ‖u‖ ^ 2) →
      ∃ h : EuclideanSpace ℂ (Fin n) → ℂ, DifferentiableOn ℂ h (polydisc 0 R) ∧
        1 ≤ ∫⁻ z in polydisc 0 1, ENNReal.ofReal (‖h z‖ ^ 2 * Real.exp (-v z)) ∧
        ∀ y ∈ polydisc 0 (R - 1),
          ‖h y‖ ^ 2 * Real.exp (-v y) ≤ C * Real.exp (-(l / 8) * ‖WithLp.ofLp y‖ ^ 2) := by
  sorry

/-- `|∂̄g(z)|² = Σ_j |∂̄_j g(z)|²`, with `∂̄_j g(z)` Tau Ceti's conjugate Wirtinger derivative
on the `j`-th coordinate vector. -/
def dbarNormSq {n : ℕ} (g : EuclideanSpace ℂ (Fin n) → ℂ) (z : EuclideanSpace ℂ (Fin n)) : ℝ :=
  ∑ j, ‖TauCeti.conjWirtingerDeriv g z (EuclideanSpace.single j 1)‖ ^ 2

/-- **15.4(a)** `(U, w, ψ)` has the bump property: for every `C ≥ 0` there is `τ ∈ (0, 1]` such that
for all large `m` there are at least `C τ m^n` smooth functions `g_i` with pairwise disjoint compact
supports in `U`, each support within `‖z - y_i‖_∞² ≤ 1/(τ m)` of a point `y_i ∈ U`, and with
`C ∫_U |∂̄g_i|² e^(-m(w + τψ)) < τ m ∫_U |g_i|² e^(-m(w + τψ))` in `[0, ∞]`. -/
def HasBumpProperty {n : ℕ} (U : Set (EuclideanSpace ℂ (Fin n)))
    (w ψ : EuclideanSpace ℂ (Fin n) → ℝ) : Prop :=
  ∀ C : ℝ, 0 ≤ C → ∃ τ ∈ Ioc (0 : ℝ) 1, ∀ᶠ m : ℕ in atTop, ∃ k : ℕ, C * τ * m ^ n ≤ k ∧
    ∃ g : Fin k → EuclideanSpace ℂ (Fin n) → ℂ,
      (∀ i, ContDiff ℝ ∞ (g i) ∧ HasCompactSupport (g i) ∧ tsupport (g i) ⊆ U ∧
        ∃ y ∈ U, ∀ z ∈ tsupport (g i), τ * m * ‖WithLp.ofLp (z - y)‖ ^ 2 ≤ 1) ∧
      Pairwise (fun i j => Disjoint (tsupport (g i)) (tsupport (g j))) ∧
      ∀ i, ENNReal.ofReal C *
          ∫⁻ z in U, ENNReal.ofReal (dbarNormSq (g i) z * Real.exp (-(m * (w z + τ * ψ z)))) <
        ENNReal.ofReal (τ * m) *
          ∫⁻ z in U, ENNReal.ofReal (‖g i z‖ ^ 2 * Real.exp (-(m * (w z + τ * ψ z))))

/-- **(21)** The bump property of a weight with a determinant bound: for `n ≥ 1`, `r > 0`,
`c > 0` and `w` of class P and bounded on the polydisc `B(y₀, r)`, satisfying `det ≥ c` in the
viscosity sense there, `(B(y₀, r), w, 0)` has the bump property.
(AAC26, step 21.) -/
theorem hasBumpProperty_of_detGeViscosity {n : ℕ} (hn : 1 ≤ n) (y₀ : EuclideanSpace ℂ (Fin n))
    {r b c : ℝ} (hr : 0 < r) (hc : 0 < c) {w : EuclideanSpace ℂ (Fin n) → ℝ}
    (hw : IsClassP (polydisc y₀ r) w) (hb : ∀ z ∈ polydisc y₀ r, |w z| ≤ b)
    (hdet : DetGeViscosity c w (polydisc y₀ r)) :
    HasBumpProperty (polydisc y₀ r) w 0 := by
  sorry

/-! ## Layer 16: Holomorphic functions on a branched cover -/

namespace BranchedCoverData

variable {n : ℕ}

/-- **16.1(b)(ii)** `w` has local determinant bounds along the branches: for every branch
`(U, β)`, `w ∘ β` is of class P on `U` and every `ξ ∈ U` has a polydisc `B(ξ, r) ⊆ U` on which
`w ∘ β` satisfies `det ≥ c` in the viscosity sense for some `c > 0`. -/
def HasLocalDetBounds (Z : BranchedCoverData n) (w : EuclideanSpace ℂ (Fin n) × ℂ → ℝ) : Prop :=
  ∀ U β, Z.IsBranch U β → IsClassP U (fun ξ => w (ξ, β ξ)) ∧
    ∀ ξ ∈ U, ∃ r > 0, polydisc ξ r ⊆ U ∧
      ∃ c > 0, DetGeViscosity c (fun ξ => w (ξ, β ξ)) (polydisc ξ r)

/-- **(29)** Polynomials with growth bounds. Let `n ≥ 1`, `X = (X_0, …, X_N)` in `ℂ[ξ][t]` with
`X_0 = Δ^e`, `a ≥ 0`, `b ∈ ℕ`, and let `w` have local determinant bounds along the branches with
`w(p) ≤ A + a log(1 + |ξ|²) - b log |(X/Δ^e)(p)|²` on `Z.pts`. For every `C ≥ 0` there are
`τ ∈ (0, 1]` and `E` such that for all large `m` there are at least `C τ m^n` polynomials
`S_i ∈ ℂ[ξ][t]`, linearly independent over `ℂ`, of `t`-degree below that of `P`, with
`|S_i(p)|² |(X/Δ^e)(p)|^(2bm) ≤ B_i (1 + |ξ|²)^(⌈m(a + τ)⌉ + E)` on `Z.pts` for some `B_i`.
(AAC26, step 29.) -/
theorem exists_linearIndependent_growth (Z : BranchedCoverData n) (hn : 1 ≤ n) {N e b : ℕ}
    (X : Fin (N + 1) → Polynomial (MvPolynomial (Fin n) ℂ)) (hX : X 0 = Polynomial.C (Z.Δ ^ e))
    {a A : ℝ} (ha : 0 ≤ a) {w : EuclideanSpace ℂ (Fin n) × ℂ → ℝ} (hw : Z.HasLocalDetBounds w)
    (hwA : ∀ p ∈ Z.pts,
      w p ≤ A + a * Real.log (1 + ‖p.1‖ ^ 2) - b * Real.log (Z.quotNormSq e X p))
    (C : ℝ) (hC : 0 ≤ C) :
    ∃ τ ∈ Ioc (0 : ℝ) 1, ∃ E : ℕ, ∀ᶠ m : ℕ in atTop, ∃ k : ℕ, C * τ * m ^ n ≤ k ∧
      ∃ S : Fin k → Polynomial (MvPolynomial (Fin n) ℂ), LinearIndependent ℂ S ∧
        (∀ i, (S i).natDegree < Z.P.natDegree) ∧
        ∀ i, ∃ B : ℝ, ∀ p ∈ Z.pts,
          ‖evalAt (S i) p‖ ^ 2 * Z.quotNormSq e X p ^ (b * m) ≤
            B * (1 + ‖p.1‖ ^ 2) ^ (⌈m * (a + τ)⌉₊ + E) := by
  sorry

end BranchedCoverData

end TauCetiRoadmap.EntireCurvesAndGeneralTypePartIII
