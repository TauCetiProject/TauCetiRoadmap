module

public import Mathlib
public import TauCeti.LinearAlgebra.BilinearForm.Lorentzian.Basic
public import TauCeti.LinearAlgebra.BilinearForm.Lorentzian.Minkowski
public import TauCeti.LinearAlgebra.BilinearForm.CausalCharacter
public import TauCeti.LinearAlgebra.BilinearForm.Dual.Form
public import TauCeti.Analysis.PDE.Wave.Classical.Basic

/-!
# Wave equations on Lorentzian manifolds: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that the pinned Mathlib and Tau Ceti can state, with
`sorry` proofs and the definitions they need. These are suggested forms; the README's other
statements are targets of the same standing, stated in prose.

Conventions (README, Conventions).
- The signature is `(−, +, …, +)`. The pointwise algebra of Layers 1 and 5 is stated for a bilinear
  form `b : LinearMap.BilinForm ℝ V` with Tau Ceti's `LinearMap.BilinForm.IsLorentzian`, and causal
  characters are Tau Ceti's `LinearMap.BilinForm.IsTimelike` (`b v v < 0`) and
  `LinearMap.BilinForm.IsCausal`.
- Minkowski space is `ℝ × E` for a finite-dimensional real inner product space `E` of dimension
  `n`, with Tau Ceti's `TauCeti.minkowskiForm E`, time first. `γ(t, x) = t² − ‖x‖²`, and the
  d'Alembertian is `□ = ∂ₜ² − Δ`, Mathlib's Laplacian `Δ` acting in `x`.
- Test functions are smooth compactly supported functions `ℝ × E → ℂ`, and Layer 2 assumes
  `n ≥ 1` (`Nontrivial E`).
- §10.3's factorization is stated in an `ℝ`-algebra `A` (for the Proca operator, the endomorphisms
  of the space of forms, with `d`, `δ ∈ A`), and §11.2's Penrose map on the `(t, r)` plane `ℝ × ℝ`.
- Seven statements are sanity checks of the conventions, algebra or calculus on free variables that
  the README's Checks also state: `stressForm_self_of_eq_neg_one` (§5.1), `proca_mul_factor` and
  `factor_mul_proca` (§10.3), and `penrose_pullback`, `sin_penrose_snd`, `penroseFactorSq_eq` and
  `bijOn_penrose` (§11.2).

Stated in the README only: every theorem on a manifold (normally hyperbolic operators and their
Weitzenböck form, characteristic covectors and hypersurfaces, Riesz distributions on convex domains,
Hadamard coefficients, local fundamental solutions and the tail, the divergence theorem, energy
estimates, domains of dependence, existence, Green operators and the exact sequence,
Green-hyperbolic operators, symmetric hyperbolic systems, Dirac-type operators, Maxwell's equations,
conformal covariance, decay and the radiation field, Gaussian beams), since the pin has no
differential operators on manifolds; the Riesz family as distributions for `Re α ≤ n − 1`, beyond
the continuations evaluated at `α = 0` and `α = 2`; its supports in general; and the representation
formulas in dimensions `n ≥ 3`.
-/

@[expose] public section

noncomputable section

open MeasureTheory Module Real
open scoped ContDiff Laplacian SchwartzMap

namespace TauCetiRoadmap.WaveEquationsOnLorentzianManifolds

/-! ## Layer 1: the dual form and characteristic covectors -/

section Layer1

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]

/-- §1.1: the dual form `g⁻¹(ξ, η) = g(ξ^♯, η^♯)` of a Lorentzian form, Tau Ceti's
`LinearMap.BilinForm.dualForm`, is Lorentzian. -/
theorem isLorentzian_dualForm {b : LinearMap.BilinForm ℝ V} (hb : b.IsLorentzian) :
    (b.dualForm hb.nondegenerate).IsLorentzian := by
  sorry

end Layer1

/-! ## Layer 2: Riesz distributions on Minkowski space -/

section Layer2

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [Nontrivial E] [MeasurableSpace E] [BorelSpace E]

/-- §2.1: the Riesz constant `C(α, n) = 2^{1−α}π^{(1−n)/2}/(Γ(α/2)Γ((α − n + 1)/2))`, entire in
`α`. -/
def rieszConst (n : ℕ) (α : ℂ) : ℂ :=
  (2 : ℂ) ^ (1 - α) * (π : ℂ) ^ ((1 - n : ℂ) / 2) * (Complex.Gamma (α / 2))⁻¹ *
    (Complex.Gamma ((α - n + 1) / 2))⁻¹

/-- §2.1: the Riesz function `R_+(α)(t, x) = C(α, n)(t² − ‖x‖²)^{(α−n−1)/2}` on the interior of the
future cone `{‖x‖ < t}`, and `0` elsewhere, with `n = dim E`; it is the distribution `R_+(α)` only
for `Re α > n − 1`. -/
def rieszFunction (α : ℂ) (p : ℝ × E) : ℂ :=
  if ‖p.2‖ < p.1 then
    rieszConst (finrank ℝ E) α *
      ((p.1 ^ 2 - ‖p.2‖ ^ 2 : ℝ) : ℂ) ^ ((α - finrank ℝ E - 1) / 2)
  else 0

/-- §2.2: the d'Alembertian `□φ = ∂ₜ²φ − Δₓφ` of a function on Minkowski space. -/
def dAlembertian (φ : ℝ × E → ℂ) (p : ℝ × E) : ℂ :=
  deriv (fun t ↦ deriv (fun s ↦ φ (s, p.2)) t) p.1 - Δ (fun x ↦ φ (p.1, x)) p.2

/-- §2.1: `R_+(α)` is locally integrable for `Re α > n − 1`. -/
theorem locallyIntegrable_rieszFunction {α : ℂ} (hα : (finrank ℝ E : ℝ) - 1 < α.re) :
    LocallyIntegrable (rieszFunction (E := E) α) := by
  sorry

/-- §2.1: the Laplace transform of `R_+(α)`, `∫R_+(α)(p)e^{η(k, p)} dp = (σ² − ‖ξ‖²)^{−α/2}` for
`k = (σ, ξ)` with `σ > ‖ξ‖`, `η` the Minkowski form. -/
theorem integral_rieszFunction_mul_exp {α : ℂ} (hα : (finrank ℝ E : ℝ) - 1 < α.re) (ξ : E)
    {σ : ℝ} (hσ : ‖ξ‖ < σ) :
    ∫ p : ℝ × E, rieszFunction α p * Complex.exp (TauCeti.minkowskiForm E (σ, ξ) p : ℂ) =
      ((σ ^ 2 - ‖ξ‖ ^ 2 : ℝ) : ℂ) ^ (-α / 2) := by
  sorry

/-- §2.2: `γR_+(α) = α(α − n + 1)R_+(α + 2)` pointwise, for every `α`. -/
theorem mul_rieszFunction (α : ℂ) (p : ℝ × E) :
    ((p.1 ^ 2 - ‖p.2‖ ^ 2 : ℝ) : ℂ) * rieszFunction α p =
      α * (α - finrank ℝ E + 1) * rieszFunction (α + 2) p := by
  sorry

/-- §2.2: the recursion `∫R_+(α + 2)□φ = ∫R_+(α)φ` for `Re α > n − 1`. -/
theorem integral_rieszFunction_add_two_mul_dAlembertian {α : ℂ}
    (hα : (finrank ℝ E : ℝ) - 1 < α.re) {φ : ℝ × E → ℂ} (hφ : ContDiff ℝ ∞ φ)
    (hc : HasCompactSupport φ) :
    ∫ p, rieszFunction (α + 2) p * dAlembertian φ p = ∫ p, rieszFunction α p * φ p := by
  sorry

/-- §2.2: `α ↦ ∫R_+(α)φ` extends to an entire function whose value at `0` is `φ(0)`, that is,
`R_+(0) = δ₀`. -/
theorem exists_entire_rieszPairing {φ : ℝ × E → ℂ} (hφ : ContDiff ℝ ∞ φ)
    (hc : HasCompactSupport φ) :
    ∃ F : ℂ → ℂ, Differentiable ℂ F ∧
      (∀ α : ℂ, (finrank ℝ E : ℝ) - 1 < α.re → F α = ∫ p, rieszFunction α p * φ p) ∧
      F 0 = φ 0 := by
  sorry

/-- §2.2: for odd `n ≥ 3`, `R_+(2)` is supported on the light cone: the continuation of
`α ↦ ∫R_+(α)φ` vanishes at `α = 2` when `φ` vanishes near the cone. -/
theorem exists_entire_rieszPairing_two_eq_zero (hodd : Odd (finrank ℝ E))
    (h3 : 3 ≤ finrank ℝ E) {φ : ℝ × E → ℂ} (hφ : ContDiff ℝ ∞ φ) (hc : HasCompactSupport φ)
    (hcone : ∀ p : ℝ × E, ‖p.2‖ = p.1 → p ∉ tsupport φ) :
    ∃ F : ℂ → ℂ, Differentiable ℂ F ∧
      (∀ α : ℂ, (finrank ℝ E : ℝ) - 1 < α.re → F α = ∫ p, rieszFunction α p * φ p) ∧
      F 2 = 0 := by
  sorry

/-- §2.3: `□R_+(2) = δ₀` in every dimension: the continuation of `α ↦ ∫R_+(α)□φ` is `φ(0)` at
`α = 2`. -/
theorem exists_entire_rieszPairing_dAlembertian {φ : ℝ × E → ℂ} (hφ : ContDiff ℝ ∞ φ)
    (hc : HasCompactSupport φ) :
    ∃ F : ℂ → ℂ, Differentiable ℂ F ∧
      (∀ α : ℂ, (finrank ℝ E : ℝ) - 1 < α.re →
        F α = ∫ p, rieszFunction α p * dAlembertian φ p) ∧
      F 2 = φ 0 := by
  sorry

/-- §2.3: for `n ≤ 2`, `R_+(2)` is a fundamental solution of `□`. -/
theorem integral_rieszFunction_two_mul_dAlembertian (hn : finrank ℝ E ≤ 2) {φ : ℝ × E → ℂ}
    (hφ : ContDiff ℝ ∞ φ) (hc : HasCompactSupport φ) :
    ∫ p, rieszFunction 2 p * dAlembertian φ p = φ 0 := by
  sorry

/-- §2.3: for `n ≤ 2`, the solution of `□u = 0` with `u(0) = 0`, `∂ₜu(0) = g` is
`u(t) = R_+(2)(t) * g`. -/
theorem waveSolution_zero_eq_integral_rieszFunction (hn : finrank ℝ E ≤ 2) (g : 𝓢(E, ℂ))
    {t : ℝ} (ht : 0 < t) (x : E) :
    TauCeti.waveSolution 0 g t x = ∫ y : E, rieszFunction 2 (t, y) * g (x - y) := by
  sorry

/-- §2.3: the Klein–Gordon Riesz series `R^m_+ = Σ_k (−m²)^k R_+(2 + 2k)`, summed pointwise; it is
the fundamental solution `R^m_+` only for `n ≤ 2`. -/
def kleinGordonRiesz (m : ℝ) (p : ℝ × E) : ℂ :=
  ∑' k : ℕ, (-(m : ℂ) ^ 2) ^ k * rieszFunction (2 + 2 * k) p

/-- §2.3: for `n ≤ 2`, `R^m_+` is a fundamental solution of `□ + m²`. -/
theorem integral_kleinGordonRiesz_mul (hn : finrank ℝ E ≤ 2) (m : ℝ) {φ : ℝ × E → ℂ}
    (hφ : ContDiff ℝ ∞ φ) (hc : HasCompactSupport φ) :
    ∫ p, kleinGordonRiesz m p * (dAlembertian φ p + (m : ℂ) ^ 2 * φ p) = φ 0 := by
  sorry

end Layer2

/-! ## Layer 5: the energy–momentum tensor at a point -/

section Layer5

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]

/-- §5.1: the energy–momentum tensor of a real wave at a point,
`T(X, Y) = g(w, X)g(w, Y) − ½g(X, Y)(g(w, w) + s²)`, with `w = grad u` and `s = mu`. -/
def stressForm (b : LinearMap.BilinForm ℝ V) (w : V) (s : ℝ) (X Y : V) : ℝ :=
  b w X * b w Y - (1 / 2) * b X Y * (b w w + s ^ 2)

/-- §5.1: the dominant energy condition. `T(X, Y) ≥ 0` for causal `X, Y` in the time cone of a
timelike `e`. -/
theorem stressForm_nonneg {b : LinearMap.BilinForm ℝ V} (hb : b.IsLorentzian) {e : V}
    (he : b.IsTimelike e) {X Y : V} (hX : b.IsCausal X) (hY : b.IsCausal Y) (hXe : b e X < 0)
    (hYe : b e Y < 0) (w : V) (s : ℝ) : 0 ≤ stressForm b w s X Y := by
  sorry

/-- §5.1: for `g(X, X) = −1`, `T(X, X) = ½(h_X(w, w) + s²)` with `h_X = g + 2X^♭ ⊗ X^♭`. -/
theorem stressForm_self_of_eq_neg_one (b : LinearMap.BilinForm ℝ V) {X : V} (hX : b X X = -1)
    (w : V) (s : ℝ) : stressForm b w s X X = (1 / 2) * (b w w + 2 * b w X ^ 2 + s ^ 2) := by
  sorry

/-- §5.1: in a timelike direction the energy density vanishes only for `w = 0` and `s = 0`. -/
theorem stressForm_self_eq_zero_iff {b : LinearMap.BilinForm ℝ V} (hb : b.IsLorentzian) {X : V}
    (hX : b.IsTimelike X) (w : V) (s : ℝ) : stressForm b w s X X = 0 ↔ w = 0 ∧ s = 0 := by
  sorry

end Layer5

/-! ## Layer 10: the Proca factorization -/

section Layer10

variable {A : Type*} [Ring A] [Algebra ℝ A]

/-- §10.3: `(δd + m²)(1 + m^{−2}dδ) = dδ + δd + m²` when `dd = 0`. -/
theorem proca_mul_factor (d δ : A) (hd : d * d = 0) {m : ℝ} (hm : m ≠ 0) :
    (δ * d + algebraMap ℝ A (m ^ 2)) * (1 + (m ^ 2)⁻¹ • (d * δ)) =
      d * δ + δ * d + algebraMap ℝ A (m ^ 2) := by
  sorry

/-- §10.3: `(1 + m^{−2}dδ)(δd + m²) = dδ + δd + m²` when `δδ = 0`. -/
theorem factor_mul_proca (d δ : A) (hδ : δ * δ = 0) {m : ℝ} (hm : m ≠ 0) :
    (1 + (m ^ 2)⁻¹ • (d * δ)) * (δ * d + algebraMap ℝ A (m ^ 2)) =
      d * δ + δ * d + algebraMap ℝ A (m ^ 2) := by
  sorry

end Layer10

/-! ## Layer 11: the Penrose map in the `(t, r)` plane -/

section Layer11

/-- §11.2: the Penrose map `(t, r) ↦ (T, R) = (p + q, p − q)`, `p = arctan(t + r)`,
`q = arctan(t − r)`. -/
def penrose (q : ℝ × ℝ) : ℝ × ℝ :=
  (arctan (q.1 + q.2) + arctan (q.1 - q.2), arctan (q.1 + q.2) - arctan (q.1 - q.2))

/-- §11.2: the conformal factor `Ω² = 4/((1 + (t + r)²)(1 + (t − r)²))`. -/
def penroseFactorSq (q : ℝ × ℝ) : ℝ :=
  4 / ((1 + (q.1 + q.2) ^ 2) * (1 + (q.1 - q.2) ^ 2))

/-- §11.2: `−dT² + dR² = Ω²(−dt² + dr²)`. -/
theorem penrose_pullback (q v : ℝ × ℝ) :
    -(fderiv ℝ penrose q v).1 ^ 2 + (fderiv ℝ penrose q v).2 ^ 2 =
      penroseFactorSq q * (-v.1 ^ 2 + v.2 ^ 2) := by
  sorry

/-- §11.2: `sin R = 2r cos p cos q`. -/
theorem sin_penrose_snd (q : ℝ × ℝ) :
    sin (penrose q).2 = 2 * q.2 * cos (arctan (q.1 + q.2)) * cos (arctan (q.1 - q.2)) := by
  sorry

/-- §11.2: `Ω = cos T + cos R`. -/
theorem penroseFactorSq_eq (q : ℝ × ℝ) :
    penroseFactorSq q = (cos (penrose q).1 + cos (penrose q).2) ^ 2 := by
  sorry

/-- §11.2: the Penrose map is a bijection of the `(t, r)` plane onto `{|T| + |R| < π}`. -/
theorem bijOn_penrose : Set.BijOn penrose Set.univ {x : ℝ × ℝ | |x.1| + |x.2| < π} := by
  sorry

end Layer11

/-! ## Contracts consumed from Tau Ceti and Mathlib -/

#check @TauCeti.minkowskiForm
#check @LinearMap.BilinForm.dualForm
#check @TestFunction
#check @Distribution
#check @TauCeti.minkowskiForm_apply
#check @TauCeti.isLorentzian_minkowskiForm
#check @TauCeti.waveSolution_time_zero
#check @TauCeti.deriv_waveSolution_time_zero
#check @TauCeti.deriv_deriv_waveSolution
#check @Complex.differentiable_one_div_Gamma
#check @Complex.Gamma_mul_Gamma_add_half
#check @Real.cos_arctan
#check @norm_le_gronwallBound_of_norm_deriv_right_le

end TauCetiRoadmap.WaveEquationsOnLorentzianManifolds
