module

import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Analysis.InnerProductSpace.GramMatrix
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.MeasureTheory.Integral.CircleAverage
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import TauCeti.Analysis.Complex.HolomorphicFunctions.DiscAlgebra
import TauCeti.Analysis.Complex.LeviForm.Basic
import TauCeti.Analysis.InnerProductSpace.FubiniStudy

/-!
# Entire curves and general type, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the roadmap: the four of the
README's Summary, (33), (41), (38) and (53), and the two deep results (35)(i) and (40) of the
function theory on the closed disc, on which (37), (41), (42) and (51) rest:

* (33) small energy controls the logarithmic derivative of a holomorphic map from a disc to any
  complex normed space, with a constant depending on the energy bound only;
* (35)(i) the Bezout identity in the disc algebra (Tau Ceti's `TauCeti.discAlgebra 0 1`);
* (40) the splitting `f = a + conj b` on the unit circle of a function real-analytic there, with
  `a`, `b` holomorphic near the closed disc, unique up to a constant;
* (41) the factorisation `H = U* U` on the unit circle of a real-analytic positive definite
  matrix function, with `U` holomorphic near the closed disc and invertible on it, unique up to a
  constant unitary matrix;
* (38) the existence of extremal discs at a point of a smooth cone with a derivative bound and the
  envelope condition;
* (53) the supersolution bound `φ(x) ≥ -D` at such a point.

All six are statable at the pins. A roadmap's Lean file cannot import another's,
so the carriers of (38) and (53) that the base roadmap EntireCurvesAndGeneralType defines (its
§§4.1–4.5: cones with their points, tangent vectors and frames, the Fubini–Study length, Gram
determinants, the Levi form, curvature fields, scale-invariant functions, the forms `ω_(δ,φ)` and
`Φ_(δ,φ)`, the energy and the Green integral) are restated first, with real bodies. The
definitions of this roadmap that the two statements use stand in the layers that define them:
admissible discs (Layer 7), supersolutions, the derivative bound and the envelope condition
(Layer 8), the functional `J_ε` and its maximisers (Layer 9). Points and vectors of `ℂ^N` live in
`EuclideanSpace ℂ (Fin N)`.
-/

noncomputable section

open MeasureTheory Metric Set Filter Topology ComplexConjugate
open scoped ContDiff ComplexOrder Matrix InnerProductSpace

namespace TauCetiRoadmap.EntireCurvesAndGeneralTypePartII

universe u

/-! ## Carriers restated from EntireCurvesAndGeneralType Layer 4

Cones, frames and the forms of EntireCurvesAndGeneralType §§4.1–4.5. -/

/-- A cone of dimension `n` in `ℂ^N`, `N = n + 1 + c` (EntireCurvesAndGeneralType §4.1): homogeneous
polynomials `G_1, …, G_r` such that at every common zero `y ≠ 0` some `c` of them have linearly
independent gradients and, for a polynomial `h` with `h(y) ≠ 0`, every `h G_j` lies in the ideal
of those `c`. -/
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

/-- A frame at `y`: `y ∈ pts` and `n + 1` linearly independent tangent vectors at `y`. -/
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

/-- `Lev(f; y; v)`, the real part of Tau Ceti's Levi form of `f` at `y` on `v`. -/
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

/-- The energy `E(X) = ∫_𝔻 |X′|²/|X|²` of a disc. -/
def energy {N : ℕ} (X : ℂ → EuclideanSpace ℂ (Fin N)) : ℝ :=
  ∫ z in ball (0 : ℂ) 1, ‖deriv X z‖ ^ 2 / ‖X z‖ ^ 2

/-- The Green integral `I_(δ,φ)(X) = ∫_𝔻 G(z) ω_(δ,φ)(X(z); X′(z))`, `G(z) = (2/π) log(1/|z|)`. -/
def greenIntegral {N : ℕ} (n : ℕ) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) (X : ℂ → EuclideanSpace ℂ (Fin N)) : ℝ :=
  ∫ z in ball (0 : ℂ) 1, 2 / Real.pi * Real.log (1 / ‖z‖) * omega n K δ φ (X z) (deriv X z)

/-! ## Layer 7: Holomorphic discs and their energy -/

/-- **(33)** Small energy controls the logarithmic derivative: for every `L` there is `c > 0` such
that for every complex normed space `𝕍`, every disc `B(a, s)` and every holomorphic
`X : B(a, s) → 𝕍 ∖ {0}` with energy `∫_(B(a,s)) ‖X′‖²/‖X‖² ≤ L`,
`s² ‖X′(a)‖²/‖X(a)‖² ≤ c · ∫_(B(a,s)) ‖X′‖²/‖X‖²`. The constant does not depend on `𝕍`.
(AAC26, step 33, stated there for `ℂ^N`.) -/
theorem exists_sq_mul_norm_deriv_sq_div_le (L : ℝ) :
    ∃ c > 0, ∀ (𝕍 : Type u) [NormedAddCommGroup 𝕍] [NormedSpace ℂ 𝕍] (X : ℂ → 𝕍) (a : ℂ)
      (s : ℝ), 0 < s → DifferentiableOn ℂ X (ball a s) → (∀ z ∈ ball a s, X z ≠ 0) →
      IntegrableOn (fun z => ‖deriv X z‖ ^ 2 / ‖X z‖ ^ 2) (ball a s) →
      ∫ z in ball a s, ‖deriv X z‖ ^ 2 / ‖X z‖ ^ 2 ≤ L →
      s ^ 2 * (‖deriv X a‖ ^ 2 / ‖X a‖ ^ 2) ≤
        c * ∫ z in ball a s, ‖deriv X z‖ ^ 2 / ‖X z‖ ^ 2 := by
  sorry

/-- **(35)(i)** The Bezout identity in the disc algebra: functions `f_1, …, f_m` continuous on the
closed unit disc and holomorphic inside, with no common zero on the closed disc, generate the unit
ideal: `Σ c_i f_i = 1` for some `c_i` in the disc algebra. -/
theorem exists_sum_mul_eq_one {m : ℕ} (f : Fin m → TauCeti.discAlgebra 0 1)
    (hf : ∀ z : closedBall (0 : ℂ) 1, ∃ i, (f i : C(closedBall (0 : ℂ) 1, ℂ)) z ≠ 0) :
    ∃ c : Fin m → TauCeti.discAlgebra 0 1, ∑ i, c i * f i = 1 := by
  sorry

/-- **(40)** Splitting on the circle: a function `f : ℂ → ℂ` real-analytic at every point of the
unit circle is `a + conj b` there, with `a`, `b` holomorphic near the closed unit disc; the pair is
unique up to `(a + κ, b - conj κ)` for a constant `κ`. -/
theorem exists_add_conj_eq_on_sphere (f : ℂ → ℂ) (hf : AnalyticOnNhd ℝ f (sphere 0 1)) :
    ∃ a b : ℂ → ℂ, AnalyticOnNhd ℂ a (closedBall 0 1) ∧ AnalyticOnNhd ℂ b (closedBall 0 1) ∧
      (∀ z ∈ sphere (0 : ℂ) 1, f z = a z + conj (b z)) ∧
      ∀ a' b' : ℂ → ℂ, AnalyticOnNhd ℂ a' (closedBall 0 1) → AnalyticOnNhd ℂ b' (closedBall 0 1) →
        (∀ z ∈ sphere (0 : ℂ) 1, f z = a' z + conj (b' z)) →
        ∃ κ : ℂ, ∀ z ∈ closedBall (0 : ℂ) 1, a' z = a z + κ ∧ b' z = b z - conj κ := by
  sorry

/-- **(41)** Factorisation on the circle: if `H` is a `k × k` matrix function whose entries are
real-analytic at every point of the unit circle and `H(z)` is positive definite there, then
`H = U* U` on the circle for some `U` holomorphic near the closed unit disc with `det U` nowhere
zero on the closed disc; `U` is unique up to `U ↦ Q U` with `Q` a constant unitary matrix. -/
theorem exists_conjTranspose_mul_self_eq_on_sphere (k : ℕ) (H : ℂ → Matrix (Fin k) (Fin k) ℂ)
    (hH : ∀ i j, AnalyticOnNhd ℝ (fun z => H z i j) (sphere 0 1))
    (hpos : ∀ z ∈ sphere (0 : ℂ) 1, (H z).PosDef) :
    ∃ U : ℂ → Matrix (Fin k) (Fin k) ℂ,
      (∀ i j, AnalyticOnNhd ℂ (fun z => U z i j) (closedBall 0 1)) ∧
      (∀ z ∈ closedBall (0 : ℂ) 1, (U z).det ≠ 0) ∧
      (∀ z ∈ sphere (0 : ℂ) 1, (U z)ᴴ * U z = H z) ∧
      ∀ U' : ℂ → Matrix (Fin k) (Fin k) ℂ,
        (∀ i j, AnalyticOnNhd ℂ (fun z => U' z i j) (closedBall 0 1)) →
        (∀ z ∈ closedBall (0 : ℂ) 1, (U' z).det ≠ 0) →
        (∀ z ∈ sphere (0 : ℂ) 1, (U' z)ᴴ * U' z = H z) →
        ∃ Q ∈ Matrix.unitaryGroup (Fin k) ℂ, ∀ z ∈ closedBall (0 : ℂ) 1, U' z = Q * U z := by
  sorry

namespace Cone

variable {N n : ℕ}

/-- **7.6(c)** The admissible discs through `x`: holomorphic on the unit disc with values in the
cone, `X(0) = c x` for some `c`, and finite energy. -/
def IsAdmissible (C : Cone N n) (x : EuclideanSpace ℂ (Fin N))
    (X : ℂ → EuclideanSpace ℂ (Fin N)) : Prop :=
  DifferentiableOn ℂ X (ball 0 1) ∧ (∀ z ∈ ball (0 : ℂ) 1, X z ∈ C.pts) ∧
    (∃ c : ℂ, X 0 = c • x) ∧ IntegrableOn (fun z => ‖deriv X z‖ ^ 2 / ‖X z‖ ^ 2) (ball 0 1)

end Cone

/-! ## Layer 8: Supersolutions and conditions at a point -/

namespace Cone

variable {N n : ℕ}

/-- **8.2(a)** `φ` is a supersolution at level `δ` at `y`: some frame `(y, V_1, …, V_n)` through
`y` has `Σ_j ω_(δ,φ)(y; V_j) < n` and `Gram(y, V_1, …, V_n) > e^(-φ(y)) |y|^(2(n+1))`. -/
def IsSupersolutionAt (C : Cone N n) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) (y : EuclideanSpace ℂ (Fin N)) : Prop :=
  ∃ V : Fin n → EuclideanSpace ℂ (Fin N), C.IsFrame y (Fin.cons y V) ∧
    ∑ j, omega n K δ φ y (V j) < n ∧
    Real.exp (-φ y) * ‖y‖ ^ (2 * (n + 1)) < gramDet (Fin.cons y V : Fin (n + 1) → _)

/-- **8.2(a)** A supersolution at level `δ`: a scale-invariant `φ` that is a supersolution at
level `δ` at every point of the cone. -/
def IsSupersolution (C : Cone N n) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) : Prop :=
  IsScaleInvariant φ ∧ ∀ y ∈ C.pts, C.IsSupersolutionAt K δ φ y

/-- **8.4(c)** `x` has derivative bound `D`: `FS(x; X′(0)) ≤ D` for every holomorphic disc `X` in
the cone with `X(0) = x`. -/
def HasDerivativeBound (C : Cone N n) (x : EuclideanSpace ℂ (Fin N)) (D : ℝ) : Prop :=
  ∀ X : ℂ → EuclideanSpace ℂ (Fin N), DifferentiableOn ℂ X (ball 0 1) →
    (∀ z ∈ ball (0 : ℂ) 1, X z ∈ C.pts) → X 0 = x → fsLength x (deriv X 0) ≤ D

/-- **8.4(d)** `x` satisfies the envelope condition at level `δ`: for some `A`,
`Φ_(δ,0)(x, B(0)) - A ≤ m(Φ_(δ,0)(X, B))` for all `X`, `B` holomorphic near the closed disc with
`X(0) = x` and `B(z)` a frame at `X(z)` on the closed disc. -/
def EnvelopeCondition (C : Cone N n) (δ : ℝ) (x : EuclideanSpace ℂ (Fin N)) : Prop :=
  ∃ A : ℝ, ∀ (X : ℂ → EuclideanSpace ℂ (Fin N)) (B : ℂ → Fin (n + 1) → EuclideanSpace ℂ (Fin N)),
    AnalyticOnNhd ℂ X (closedBall 0 1) → AnalyticOnNhd ℂ B (closedBall 0 1) → X 0 = x →
    (∀ z ∈ closedBall (0 : ℂ) 1, C.IsFrame (X z) (B z)) →
    potential n δ 0 x (B 0) - A ≤ Real.circleAverage (fun z => potential n δ 0 (X z) (B z)) 0 1

end Cone

/-! ## Layer 9: Extremal discs -/

/-- **9.1** The functional `J_ε(X) = FS(X(0); X′(0)) - I_(δ,φ)(X) - ε E(X)`. -/
def functionalJ {N : ℕ} (n : ℕ) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) (ε : ℝ) (X : ℂ → EuclideanSpace ℂ (Fin N)) : ℝ :=
  fsLength (X 0) (deriv X 0) - greenIntegral n K δ φ X - ε * energy X

namespace Cone

variable {N n : ℕ}

/-- **9.1** A maximiser of `J_ε` through `x`: an admissible disc at which `J_ε` attains its
supremum over the admissible discs through `x`. -/
def IsMaximiser (C : Cone N n) (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ)
    (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) (ε : ℝ) (x : EuclideanSpace ℂ (Fin N))
    (X : ℂ → EuclideanSpace ℂ (Fin N)) : Prop :=
  C.IsAdmissible x X ∧
    ∀ Y, C.IsAdmissible x Y → functionalJ n K δ φ ε Y ≤ functionalJ n K δ φ ε X

/-- **(38)** Extremal discs: if `x ∈ pts` has derivative bound `D` and satisfies the envelope
condition at level `δ`, then for every `η > 0` there are `ε > 0` and a maximiser `X` of `J_ε`
through `x` with `ε (1 + E(X)) ≤ η` and `I(X) ≤ D`. -/
theorem exists_isMaximiser (C : Cone N n)
    (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ) (hK : C.IsCurvatureField K)
    (δ : ℝ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) (hφ : IsScaleInvariant φ)
    (x : EuclideanSpace ℂ (Fin N)) (hx : x ∈ C.pts) (D : ℝ) (hD : C.HasDerivativeBound x D)
    (hA : C.EnvelopeCondition δ x) (η : ℝ) (hη : 0 < η) :
    ∃ ε > 0, ∃ X : ℂ → EuclideanSpace ℂ (Fin N), C.IsMaximiser K δ φ ε x X ∧
      ε * (1 + energy X) ≤ η ∧ greenIntegral n K δ φ X ≤ D := by
  sorry

/-! ## Layer 11: The supersolution bound -/

/-- **(53)** The supersolution bound: let `δ ≥ 0`, `φ` a supersolution at level `δ`, and `x` a
point of the cone with derivative bound `D` that satisfies the envelope condition at level `δ`.
Then `φ(x) ≥ -D`. -/
theorem supersolution_bound (C : Cone N n)
    (K : EuclideanSpace ℂ (Fin N) → Matrix (Fin N) (Fin N) ℂ) (hK : C.IsCurvatureField K)
    (δ : ℝ) (hδ : 0 ≤ δ) (φ : EuclideanSpace ℂ (Fin N) → ℝ) (hφ : C.IsSupersolution K δ φ)
    (x : EuclideanSpace ℂ (Fin N)) (hx : x ∈ C.pts) (D : ℝ) (hD : C.HasDerivativeBound x D)
    (hA : C.EnvelopeCondition δ x) :
    -D ≤ φ x := by
  sorry

end Cone

end TauCetiRoadmap.EntireCurvesAndGeneralTypePartII
