module

public import Mathlib

/-!
# Integrable dispersive equations: target signatures

The roadmap is `README.md`, and this file is not the roadmap. It states, against the pinned Mathlib,
the headline theorems of the README's summary.

* `IsSchwartzKdVSolution` and `IsSchwartzNLSSolution μ` restate the Schwartz solutions of
  FourierRestrictionSpacesAndKdV, there `IsSchwartzSolution 1 1` (with `u¹` written `u` and the
  factor `1` dropped) and `IsSchwartzNLSSolution μ`. They concern `∂ₜu + ∂ₓ³u = 6u∂ₓu` and
  `i∂ₜu + ∂ₓ²u = μ|u|²u`, for all times.
* `laxL` and `laxB` are the operators of the Lax pair of KdV (§1.1). `IsL2Eigenvalue V E` says that
  `−ψ″ + Vψ = Eψ` has a nonzero solution `ψ ∈ C² ∩ L²` (§1.3).
* The right and left Jost functions `m₊` and `m₋` are characterized by their Volterra equations
  (§2.2); `jostPlus` and `jostMinus` choose the solutions that are bounded on every half-line
  `[a, ∞)` and `(−∞, a]`, which are unique by `existsUnique_isJostVolterra` and
  `existsUnique_isJostVolterraLeft`. `transmission` and `reflectionPlus` are `T` and `R₊` for real
  `k ≠ 0`, defined from Wronskians as in the Conventions; `boundStates q` is the set of `κ > 0` with
  `W(f₋(·, iκ), f₊(·, iκ)) = 0`, and the norming constant `c₊` at `κ` is determined by
  `∫ f₊(x, iκ)² dx = c₊^{−2}`.
* `marchenkoKernel q t` is the kernel `F(·; t)` of §6.2 built from the right data of `q`, and
  `IsMarchenkoSolution F K` is the Marchenko equation of §4.3, for `y ≥ x`.
* `nSolitonMatrix` and `nSolitonPosition` are the matrix `A` of §6.3 and the positions of §6.4.
* `sigmaPoly q n` is the polynomial `σ_n` of §7.1 evaluated on `q`.
* `IsZSJost` is the pair of Volterra equations of `M` and `N` in §8.1, `zsJost` chooses their
  bounded solutions for `r = σq̄`, and `zsA` and `zsB` are `a` and `b` of §§8.1–8.2.
  `nlsSolitonVec` and `nlsSolitonMatrix` are `γ` and `Γ` of §9.4.

`isJostVolterra_poschlTeller` is a sanity check of `volterraKernel` and of the two Volterra
equations (§2.2, Checks), not a headline theorem. `integral_sq_eq_trace_formula` and
`integral_kdvH3_eq_of_isSchwartzKdVSolution` are the cases `n = 1` of §7.2 and `n = 3` of §7.3,
kept as instances of the statements for every `n`.

Stated in the README only:
* the characterization of the scattering data (Layer 5), whose conditions (D2) and (D4) concern a
  representative of an `L²` transform, and Gardner's bracket and the KdV hierarchy (§7.4), which
  need variational derivatives of local functionals;
* the intermediate steps of the inverse problems: transformation operators and the Marchenko
  equation for potentials in `L¹₁` (§§4.1–4.3), and the triangular representation, the
  Gelfand–Levitan–Marchenko equations and the reconstruction of NLS (§§8.3–9.2). Their consequences
  stated here are `ae_eq_of_scatteringData_eq`,
  `exists_isMarchenkoSolution_of_isSchwartzKdVSolution` and `zsData_of_isSchwartzNLSSolution`.
-/

@[expose] public section

open MeasureTheory Set
open scoped SchwartzMap

noncomputable section

namespace TauCetiRoadmap.IntegrableDispersiveEquations

/-! ## Conventions: solutions -/

/-- `u` is a real solution of the Korteweg–de Vries equation `∂ₜu + ∂ₓ³u = 6u∂ₓu` on `ℝ × ℝ` that
is continuous in time with values in the Schwartz space. This is
`TauCetiRoadmap.FourierRestrictionSpacesAndKdV.IsSchwartzSolution 1 1`. -/
structure IsSchwartzKdVSolution (u : ℝ → 𝓢(ℝ, ℝ)) : Prop where
  /-- The solution is continuous in time with values in the Schwartz space. -/
  continuous : Continuous u
  /-- The equation holds at every point. -/
  hasDerivAt (t x : ℝ) : HasDerivAt (fun r ↦ u r x)
    (6 * u t x * deriv (u t) x - iteratedDeriv 3 (u t) x) t

/-- `u` is a solution of the cubic Schrödinger equation `i∂ₜu + ∂ₓ²u = μ|u|²u` on `ℝ × ℝ` that is
continuous in time with values in the Schwartz space. This is
`TauCetiRoadmap.FourierRestrictionSpacesAndKdV.IsSchwartzNLSSolution μ`. -/
structure IsSchwartzNLSSolution (μ : ℝ) (u : ℝ → 𝓢(ℝ, ℂ)) : Prop where
  /-- The solution is continuous in time with values in the Schwartz space. -/
  continuous : Continuous u
  /-- The equation holds at every point. -/
  hasDerivAt (t x : ℝ) : HasDerivAt (fun r ↦ u r x)
    (Complex.I * (iteratedDeriv 2 (u t) x - μ * ‖u t x‖ ^ 2 * u t x)) t

/-! ## Layer 1: Lax pairs and isospectrality -/

/-- The Schrödinger operator `L_u φ = −φ″ + uφ`. -/
def laxL (u φ : ℝ → ℂ) : ℝ → ℂ :=
  fun x ↦ -iteratedDeriv 2 φ x + u x * φ x

/-- The operator `B_u φ = −4φ‴ + 6uφ′ + 3u′φ` of the Lax pair of KdV. -/
def laxB (u φ : ℝ → ℂ) : ℝ → ℂ :=
  fun x ↦ -4 * iteratedDeriv 3 φ x + 6 * u x * deriv φ x + 3 * deriv u x * φ x

/-- §1.1: `[B_u, L_u]` is multiplication by `6uu′ − u‴`. -/
theorem laxB_laxL_sub_laxL_laxB (u φ : ℝ → ℂ) (hu : ContDiff ℝ 3 u) (hφ : ContDiff ℝ 5 φ)
    (x : ℝ) :
    laxB u (laxL u φ) x - laxL u (laxB u φ) x =
      (6 * u x * deriv u x - iteratedDeriv 3 u x) * φ x := by
  sorry

/-- `E` is an eigenvalue of `−∂ₓ² + V` with an eigenfunction in `C²(ℝ) ∩ L²(ℝ)`: the equation
`−ψ″ + Vψ = Eψ` has a nonzero solution `ψ ∈ C²(ℝ) ∩ L²(ℝ)`. -/
def IsL2Eigenvalue (V : ℝ → ℝ) (E : ℝ) : Prop :=
  ∃ ψ : ℝ → ℂ, ContDiff ℝ 2 ψ ∧ MemLp ψ 2 volume ∧ ψ ≠ 0 ∧
    ∀ x, -iteratedDeriv 2 ψ x + (V x : ℂ) * ψ x = (E : ℂ) * ψ x

/-- §1.3: the eigenvalues of `−∂ₓ² + u(t)` do not depend on `t` along a Schwartz solution of KdV. -/
theorem isL2Eigenvalue_iff_of_isSchwartzKdVSolution {u : ℝ → 𝓢(ℝ, ℝ)}
    (hu : IsSchwartzKdVSolution u) (t s E : ℝ) :
    IsL2Eigenvalue (u t) E ↔ IsL2Eigenvalue (u s) E := by
  sorry

/-! ## Layers 2–3: Jost solutions, scattering coefficients and the first trace formula -/

/-- Faddeev's class `L¹₁`: `∫ (1 + |x|) |q(x)| dx < ∞`. -/
def IsL11 (q : ℝ → ℝ) : Prop :=
  Integrable (fun x ↦ (1 + |x|) * q x)

/-- The Volterra kernel `D_k(s) = (e^{2iks} − 1)/(2ik)`, with `D₀(s) = s`. -/
def volterraKernel (k : ℂ) (s : ℝ) : ℂ :=
  if k = 0 then (s : ℂ) else (Complex.exp (2 * Complex.I * k * s) - 1) / (2 * Complex.I * k)

/-- `m` solves the Volterra equation `m(x) = 1 + ∫_x^∞ D_k(y − x)q(y)m(y) dy` of the right Jost
function `m₊(·, k)`. -/
def IsJostVolterra (q : ℝ → ℝ) (k : ℂ) (m : ℝ → ℂ) : Prop :=
  ∀ x, m x = 1 + ∫ y in Ioi x, volterraKernel k (y - x) * (q y : ℂ) * m y

/-- `m` solves the Volterra equation `m(x) = 1 + ∫_{−∞}^x D_k(x − y)q(y)m(y) dy` of the left Jost
function `m₋(·, k)`. -/
def IsJostVolterraLeft (q : ℝ → ℝ) (k : ℂ) (m : ℝ → ℂ) : Prop :=
  ∀ x, m x = 1 + ∫ y in Iio x, volterraKernel k (x - y) * (q y : ℂ) * m y

/-- §2.2: for `q ∈ L¹₁` and `Im k ≥ 0`, the Volterra equation of `m₊` has exactly one solution
that is bounded on every half-line `[a, ∞)`. -/
theorem existsUnique_isJostVolterra {q : ℝ → ℝ} (hq : IsL11 q) {k : ℂ} (hk : 0 ≤ k.im) :
    ∃! m : ℝ → ℂ, IsJostVolterra q k m ∧ ∀ a : ℝ, BddAbove ((fun x ↦ ‖m x‖) '' Ici a) := by
  sorry

/-- §2.2: for `q ∈ L¹₁` and `Im k ≥ 0`, the Volterra equation of `m₋` has exactly one solution
that is bounded on every half-line `(−∞, a]`. -/
theorem existsUnique_isJostVolterraLeft {q : ℝ → ℝ} (hq : IsL11 q) {k : ℂ} (hk : 0 ≤ k.im) :
    ∃! m : ℝ → ℂ, IsJostVolterraLeft q k m ∧ ∀ a : ℝ, BddAbove ((fun x ↦ ‖m x‖) '' Iic a) := by
  sorry

/-- §2.2, Checks: for the Pöschl–Teller potential `−2 sech²x`,
`m₊(x, k) = (k + i tanh x)/(k + i)` and `m₋(x, k) = (k − i tanh x)/(k + i)`. -/
theorem isJostVolterra_poschlTeller {k : ℂ} (hk : 0 ≤ k.im) :
    IsJostVolterra (fun x ↦ -2 / Real.cosh x ^ 2) k
        (fun x ↦ (k + Complex.I * Real.tanh x) / (k + Complex.I)) ∧
      IsJostVolterraLeft (fun x ↦ -2 / Real.cosh x ^ 2) k
        (fun x ↦ (k - Complex.I * Real.tanh x) / (k + Complex.I)) := by
  sorry

/-- The right Jost solution `f₊(x, k) = e^{ikx}m₊(x, k)`, with `m₊` the solution of its Volterra
equation that is bounded on every half-line `[a, ∞)` (unique by `existsUnique_isJostVolterra`). -/
def jostPlus (q : ℝ → ℝ) (k : ℂ) : ℝ → ℂ :=
  fun x ↦ Complex.exp (Complex.I * k * x) *
    (Classical.epsilon fun m : ℝ → ℂ ↦
      IsJostVolterra q k m ∧ ∀ a : ℝ, BddAbove ((fun x ↦ ‖m x‖) '' Ici a)) x

/-- The left Jost solution `f₋(x, k) = e^{−ikx}m₋(x, k)`, with `m₋` the solution of its Volterra
equation that is bounded on every half-line `(−∞, a]` (unique by
`existsUnique_isJostVolterraLeft`). -/
def jostMinus (q : ℝ → ℝ) (k : ℂ) : ℝ → ℂ :=
  fun x ↦ Complex.exp (-(Complex.I * k * x)) *
    (Classical.epsilon fun m : ℝ → ℂ ↦
      IsJostVolterraLeft q k m ∧ ∀ a : ℝ, BddAbove ((fun x ↦ ‖m x‖) '' Iic a)) x

/-- The Wronskian `W(f, g) = fg′ − f′g` at `x`. -/
def wronskianAt (f g : ℝ → ℂ) (x : ℝ) : ℂ :=
  f x * deriv g x - deriv f x * g x

/-- The transmission coefficient `T(k) = 2ik/W(f₋(·, k), f₊(·, k))`, for real `k ≠ 0`. At the
zeros of `W` the division gives `0`, not the pole of `T`. -/
def transmission (q : ℝ → ℝ) (k : ℂ) : ℂ :=
  2 * Complex.I * k / wronskianAt (jostMinus q k) (jostPlus q k) 0

/-- The reflection coefficient from the right,
`R₊(k) = −W(f₋(·, k), f₊(·, −k))/W(f₋(·, k), f₊(·, k))`, for real `k ≠ 0`. -/
def reflectionPlus (q : ℝ → ℝ) (k : ℂ) : ℂ :=
  -wronskianAt (jostMinus q k) (jostPlus q (-k)) 0 / wronskianAt (jostMinus q k) (jostPlus q k) 0

/-- The numbers `κ > 0` such that `iκ` is a bound state: `W(f₋(·, iκ), f₊(·, iκ)) = 0`. -/
def boundStates (q : ℝ → ℝ) : Set ℝ :=
  {κ | 0 < κ ∧ wronskianAt (jostMinus q (Complex.I * κ)) (jostPlus q (Complex.I * κ)) 0 = 0}

/-- §2.3: `|T(k)|² + |R₊(k)|² = 1` for real `k ≠ 0`. -/
theorem normSq_transmission_add_normSq_reflectionPlus {q : ℝ → ℝ} (hq : IsL11 q) {k : ℝ}
    (hk : k ≠ 0) :
    Complex.normSq (transmission q k) + Complex.normSq (reflectionPlus q k) = 1 := by
  sorry

/-- §3.3: there are finitely many bound states, and
`∫q = −4Σ_j κ_j − π^{−1}∫log(1 − |R₊(k)|²) dk`. -/
theorem integral_eq_trace_formula {q : ℝ → ℝ} (hq : IsL11 q) :
    (boundStates q).Finite ∧
      ∫ x, q x = -4 * ∑ᶠ κ ∈ boundStates q, κ -
        1 / Real.pi * ∫ k : ℝ, Real.log (1 - Complex.normSq (reflectionPlus q k)) := by
  sorry

/-! ## Layer 4: inversion -/

/-- §4.3: the right scattering data `(R₊; κ_j; c₊,j)` determine a potential of `L¹₁` almost
everywhere. The norming constants enter through `∫ f₊(x, iκ)² dx = c₊^{−2}`. -/
theorem ae_eq_of_scatteringData_eq {q₁ q₂ : ℝ → ℝ} (h₁ : IsL11 q₁) (h₂ : IsL11 q₂)
    (hR : ∀ k : ℝ, k ≠ 0 → reflectionPlus q₁ k = reflectionPlus q₂ k)
    (hκ : boundStates q₁ = boundStates q₂)
    (hc : ∀ κ ∈ boundStates q₁, ∫ x, jostPlus q₁ (Complex.I * κ) x ^ 2 =
      ∫ x, jostPlus q₂ (Complex.I * κ) x ^ 2) :
    q₁ =ᵐ[volume] q₂ := by
  sorry

/-! ## Layer 6: KdV by inverse scattering -/

/-- §6.1: along a Schwartz solution of KdV, `T` does not move and
`R₊(k, t) = R₊(k, 0)e^{8ik³t}`. -/
theorem scatteringCoeff_of_isSchwartzKdVSolution {u : ℝ → 𝓢(ℝ, ℝ)}
    (hu : IsSchwartzKdVSolution u) (t k : ℝ) (hk : k ≠ 0) :
    transmission (u t) k = transmission (u 0) k ∧
      reflectionPlus (u t) k =
        reflectionPlus (u 0) k * Complex.exp (8 * Complex.I * (k : ℂ) ^ 3 * t) := by
  sorry

/-- §6.1: along a Schwartz solution of KdV the bound states do not move, and
`c₊,j(t)² = c₊,j(0)²e^{8κ_j³t}`. Since `∫ f₊(x, iκ_j)² dx = c₊,j^{−2}`, the integral is multiplied
by `e^{−8κ_j³t}`. -/
theorem normingConstant_of_isSchwartzKdVSolution {u : ℝ → 𝓢(ℝ, ℝ)}
    (hu : IsSchwartzKdVSolution u) (t : ℝ) :
    boundStates (u t) = boundStates (u 0) ∧ ∀ κ ∈ boundStates (u 0),
      ∫ x, jostPlus (u t) (Complex.I * κ) x ^ 2 =
        (Real.exp (-8 * κ ^ 3 * t) : ℂ) * ∫ x, jostPlus (u 0) (Complex.I * κ) x ^ 2 := by
  sorry

/-- The kernel `F(x; t) = Σ_j c_j²e^{8κ_j³t − κ_j x} + (2π)^{−1}∫R₊(k)e^{8ik³t + ikx} dk` of §6.2,
from the right data of `q`, with `c_j² = (∫ f₊(x, iκ_j)² dx)^{−1}`. -/
def marchenkoKernel (q : ℝ → ℝ) (t x : ℝ) : ℂ :=
  (∑ᶠ κ ∈ boundStates q,
      (∫ y, jostPlus q (Complex.I * κ) y ^ 2)⁻¹ * (Real.exp (8 * κ ^ 3 * t - κ * x) : ℂ)) +
    (2 * Real.pi : ℂ)⁻¹ *
      ∫ k : ℝ, reflectionPlus q k * Complex.exp (Complex.I * (8 * k ^ 3 * t + k * x))

/-- `K` solves the Marchenko equation `K(x, y) + F(x + y) + ∫_x^∞ K(x, s)F(s + y) ds = 0` of §4.3
for `y ≥ x` (at `y = x` by continuity), with `K(x, ·)` integrable on `(x, ∞)`. -/
def IsMarchenkoSolution (F : ℝ → ℂ) (K : ℝ → ℝ → ℂ) : Prop :=
  ∀ x, IntegrableOn (K x) (Ioi x) ∧
    ∀ y, x ≤ y → K x y + F (x + y) + ∫ s in Ioi x, K x s * F (s + y) = 0

/-- §6.2: along a Schwartz solution of KdV, `u(t, x) = −2 d/dx K(x, x; t)`, where `K(·, ·; t)`
solves the Marchenko equation with the kernel `F(·; t)` of the data of `u(0)`. By §4.3 the solution
is unique, and the equation at `y = x` fixes `K(x, x)`. -/
theorem exists_isMarchenkoSolution_of_isSchwartzKdVSolution {u : ℝ → 𝓢(ℝ, ℝ)}
    (hu : IsSchwartzKdVSolution u) (t : ℝ) :
    ∃ K : ℝ → ℝ → ℂ, IsMarchenkoSolution (marchenkoKernel (u 0) t) K ∧
      ∀ x, (u t x : ℂ) = -2 * deriv (fun y ↦ K y y) x := by
  sorry

/-- The matrix `A(t, x)` of §6.3, with entries
`c_j c_l e^{4(κ_j³ + κ_l³)t − (κ_j + κ_l)x}/(κ_j + κ_l)`. -/
def nSolitonMatrix {N : ℕ} (κ c : Fin N → ℝ) (t x : ℝ) : Matrix (Fin N) (Fin N) ℝ :=
  Matrix.of fun j l ↦
    c j * c l * Real.exp (4 * (κ j ^ 3 + κ l ^ 3) * t - (κ j + κ l) * x) / (κ j + κ l)

/-- §6.3: the N-soliton `u = −2∂ₓ² log det(I + A)` is a Schwartz solution of KdV. -/
theorem isSchwartzKdVSolution_nSoliton {N : ℕ} {κ c : Fin N → ℝ} (hκ : StrictAnti κ)
    (hκ₀ : ∀ j, 0 < κ j) (hc : ∀ j, 0 < c j) :
    ∃ u : ℝ → 𝓢(ℝ, ℝ), IsSchwartzKdVSolution u ∧ ∀ t x : ℝ,
      u t x = -2 * iteratedDeriv 2 (fun y ↦ Real.log (1 + nSolitonMatrix κ c t y).det) x := by
  sorry

/-- The positions of §6.4, `x_j⁰ + κ_j^{−1}Σ_{l ∈ s}log(|κ_l − κ_j|/(κ_l + κ_j))` with
`x_j⁰ = (2κ_j)^{−1}log(c_j²/(2κ_j))`: `x_j⁺` for `s = {l < j}` and `x_j⁻` for `s = {l > j}`. -/
def nSolitonPosition {N : ℕ} (κ c : Fin N → ℝ) (s : Finset (Fin N)) (j : Fin N) : ℝ :=
  Real.log (c j ^ 2 / (2 * κ j)) / (2 * κ j) +
    (∑ l ∈ s, Real.log (|κ l - κ j| / (κ l + κ j))) / κ j

/-- §6.4: as `t → +∞` the N-soliton is uniformly close to the sum of the one-solitons
`−2κ_j²sech²(κ_j(x − 4κ_j²t − x_j⁺))`. -/
theorem tendstoUniformly_nSoliton_atTop {N : ℕ} {κ c : Fin N → ℝ} (hκ : StrictAnti κ)
    (hκ₀ : ∀ j, 0 < κ j) (hc : ∀ j, 0 < c j) :
    TendstoUniformly (fun t x ↦
        -2 * iteratedDeriv 2 (fun y ↦ Real.log (1 + nSolitonMatrix κ c t y).det) x -
          ∑ j, -2 * κ j ^ 2 /
            Real.cosh (κ j * (x - 4 * κ j ^ 2 * t -
              nSolitonPosition κ c (Finset.univ.filter (· < j)) j)) ^ 2)
      0 Filter.atTop := by
  sorry

/-- §6.4: as `t → −∞` the N-soliton is uniformly close to the sum of the one-solitons
`−2κ_j²sech²(κ_j(x − 4κ_j²t − x_j⁻))`. -/
theorem tendstoUniformly_nSoliton_atBot {N : ℕ} {κ c : Fin N → ℝ} (hκ : StrictAnti κ)
    (hκ₀ : ∀ j, 0 < κ j) (hc : ∀ j, 0 < c j) :
    TendstoUniformly (fun t x ↦
        -2 * iteratedDeriv 2 (fun y ↦ Real.log (1 + nSolitonMatrix κ c t y).det) x -
          ∑ j, -2 * κ j ^ 2 /
            Real.cosh (κ j * (x - 4 * κ j ^ 2 * t -
              nSolitonPosition κ c (Finset.univ.filter (j < ·)) j)) ^ 2)
      0 Filter.atBot := by
  sorry

/-! ## Layer 7: trace formulas and conserved quantities -/

/-- The polynomials `σ_n` of §7.1 evaluated on `q`: `σ₁ = q` and
`σ_{n+1} = −σ_n′ − Σ_{m=1}^{n−1}σ_mσ_{n−m}`, where `σ₀ = 0` absorbs the ends of the sum. -/
def sigmaPoly (q : ℝ → ℝ) : ℕ → ℝ → ℝ
  | 0 => 0
  | 1 => q
  | n + 2 => fun x ↦ -deriv (sigmaPoly q (n + 1)) x -
      ∑ m : Fin (n + 2), sigmaPoly q m.1 x * sigmaPoly q (n + 1 - m.1) x
decreasing_by all_goals omega

/-- §7.2 for every `n`: there are finitely many bound states, and `∫σ_{2n+1}` equals
`−(2^{2n+2}/(2n + 1))Σ_jκ_j^{2n+1} − ((−1)ⁿ2^{2n}/π)∫k^{2n}log(1 − |R₊(k)|²) dk`. -/
theorem integral_sigma_eq_trace_formula (q : 𝓢(ℝ, ℝ)) (n : ℕ) :
    (boundStates q).Finite ∧ ∫ x, sigmaPoly q (2 * n + 1) x =
      -(2 ^ (2 * n + 2) / (2 * n + 1 : ℝ)) * ∑ᶠ κ ∈ boundStates q, κ ^ (2 * n + 1) -
        (-1) ^ n * 2 ^ (2 * n) / Real.pi *
          ∫ k : ℝ, k ^ (2 * n) * Real.log (1 - Complex.normSq (reflectionPlus q k)) := by
  sorry

/-- §7.3 for every `n`: `H_n = (−1)ⁿ∫σ_{2n+1}` is conserved by Schwartz solutions of KdV. -/
theorem integral_sigma_eq_of_isSchwartzKdVSolution {u : ℝ → 𝓢(ℝ, ℝ)}
    (hu : IsSchwartzKdVSolution u) (n : ℕ) (t : ℝ) :
    ∫ x, sigmaPoly (u t) (2 * n + 1) x = ∫ x, sigmaPoly (u 0) (2 * n + 1) x := by
  sorry

/-- §7.2 for `n = 1`: there are finitely many bound states, and
`∫q² = (16/3)Σ_j κ_j³ − (4/π)∫k²log(1 − |R₊(k)|²) dk`. -/
theorem integral_sq_eq_trace_formula (q : 𝓢(ℝ, ℝ)) :
    (boundStates q).Finite ∧
      ∫ x, q x ^ 2 = 16 / 3 * ∑ᶠ κ ∈ boundStates q, κ ^ 3 -
        4 / Real.pi * ∫ k : ℝ, k ^ 2 * Real.log (1 - Complex.normSq (reflectionPlus q k)) := by
  sorry

/-- §7.3 for `n = 3`: `H₃ = ∫(u″² + 10uu′² + 5u⁴)` is conserved by Schwartz solutions of KdV. -/
theorem integral_kdvH3_eq_of_isSchwartzKdVSolution {u : ℝ → 𝓢(ℝ, ℝ)}
    (hu : IsSchwartzKdVSolution u) (t : ℝ) :
    ∫ x, (iteratedDeriv 2 (u t) x ^ 2 + 10 * u t x * deriv (u t) x ^ 2 + 5 * u t x ^ 4) =
      ∫ x, (iteratedDeriv 2 (u 0) x ^ 2 + 10 * u 0 x * deriv (u 0) x ^ 2 + 5 * u 0 x ^ 4) := by
  sorry

/-! ## Layers 8–9: the Zakharov–Shabat data along NLS -/

/-- The Volterra equations of §8.1, with `Q = [[0, q], [r, 0]]`, for bounded `M` and `N`:
`M(x) = (1, 0) + ∫_{−∞}^x diag(1, e^{2iζ(x − y)})Q(y)M(y) dy` and
`N(x) = (0, 1) − ∫_x^∞ diag(e^{2iζ(y − x)}, 1)Q(y)N(y) dy`. -/
def IsZSJost (q r : ℝ → ℂ) (ζ : ℂ) (M N : ℝ → ℂ × ℂ) : Prop :=
  BddAbove (range fun x ↦ ‖M x‖) ∧ BddAbove (range fun x ↦ ‖N x‖) ∧ ∀ x,
    (M x).1 = 1 + ∫ y in Iio x, q y * (M y).2 ∧
    (M x).2 = ∫ y in Iio x, Complex.exp (2 * Complex.I * ζ * (x - y)) * r y * (M y).1 ∧
    (N x).1 = -∫ y in Ioi x, Complex.exp (2 * Complex.I * ζ * (y - x)) * q y * (N y).2 ∧
    (N x).2 = 1 - ∫ y in Ioi x, r y * (N y).1

/-- The bounded solutions `(M, N)` of §8.1 for `r = σq̄`, unique for `q ∈ L¹` and `Im ζ ≥ 0`. -/
def zsJost (σ : ℝ) (q : ℝ → ℂ) (ζ : ℂ) : (ℝ → ℂ × ℂ) × (ℝ → ℂ × ℂ) :=
  Classical.epsilon fun p ↦ IsZSJost q (fun x ↦ σ * starRingEnd ℂ (q x)) ζ p.1 p.2

/-- `a(ζ) = det(φ, ψ) = M₁N₂ − M₂N₁`, at `x = 0`, for `r = σq̄` (§8.1). -/
def zsA (σ : ℝ) (q : ℝ → ℂ) (ζ : ℂ) : ℂ :=
  ((zsJost σ q ζ).1 0).1 * ((zsJost σ q ζ).2 0).2 - ((zsJost σ q ζ).1 0).2 * ((zsJost σ q ζ).2 0).1

/-- `b(ξ) = det(ψ̄, φ)` for real `ξ` and `r = σq̄`; by the symmetry of §8.2 it is
`conj(N₂)M₂ − σ conj(N₁)M₁` at `x = 0`. -/
def zsB (σ : ℝ) (q : ℝ → ℂ) (ξ : ℝ) : ℂ :=
  starRingEnd ℂ ((zsJost σ q ξ).2 0).2 * ((zsJost σ q ξ).1 0).2 -
    σ * starRingEnd ℂ ((zsJost σ q ξ).2 0).1 * ((zsJost σ q ξ).1 0).1

/-- §9.1: along a Schwartz solution `u = √2 q` of `i∂ₜu + ∂ₓ²u = σ|u|²u`, `σ = ±1`, the
coefficient `a(ζ)` does not move for `Im ζ ≥ 0`, and `b(ξ, t) = b(ξ, 0)e^{4iξ²t}`. -/
theorem zsData_of_isSchwartzNLSSolution {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) {u : ℝ → 𝓢(ℝ, ℂ)}
    (hu : IsSchwartzNLSSolution σ u) (t : ℝ) :
    (∀ ζ : ℂ, 0 ≤ ζ.im →
      zsA σ (fun x ↦ u t x / Real.sqrt 2) ζ = zsA σ (fun x ↦ u 0 x / Real.sqrt 2) ζ) ∧
    ∀ ξ : ℝ, zsB σ (fun x ↦ u t x / Real.sqrt 2) ξ =
      zsB σ (fun x ↦ u 0 x / Real.sqrt 2) ξ * Complex.exp (4 * Complex.I * ξ ^ 2 * t) := by
  sorry

/-! ## Layer 9: solitons of the focusing cubic Schrödinger equation -/

/-- §9.3: for `η > 0`, `u = √2 q` with
`q(t, x) = 2η sech(2η(x − x₀ + 4ξt))e^{i(−2ξx + 4(η² − ξ²)t + φ₀)}` is a Schwartz solution of the
focusing equation `i∂ₜu + ∂ₓ²u = −|u|²u`. Every `x₀` and `φ₀` arise from some norming constant
`C ≠ 0`, as in the README. -/
theorem isSchwartzNLSSolution_sechSoliton {ξ η x₀ φ₀ : ℝ} (hη : 0 < η) :
    ∃ u : ℝ → 𝓢(ℝ, ℂ), IsSchwartzNLSSolution (-1) u ∧ ∀ t x : ℝ,
      u t x = ((Real.sqrt 2 * (2 * η) / Real.cosh (2 * η * (x - x₀ + 4 * ξ * t)) : ℝ) : ℂ) *
        Complex.exp (Complex.I * ((-2 * ξ * x + 4 * (η ^ 2 - ξ ^ 2) * t + φ₀ : ℝ) : ℂ)) := by
  sorry

/-- The vector `γ(t, x)` of §9.4, `γ_l = C_l e^{2iζ_l x + 4iζ_l²t}`. -/
def nlsSolitonVec {N : ℕ} (ζ C : Fin N → ℂ) (t x : ℝ) : Fin N → ℂ :=
  fun l ↦ C l * Complex.exp (2 * Complex.I * ζ l * x + 4 * Complex.I * ζ l ^ 2 * t)

/-- The matrix `Γ(t, x)` of §9.4, `Γ_{lj} = γ_l/(ζ_l − ζ̄_j)`. -/
def nlsSolitonMatrix {N : ℕ} (ζ C : Fin N → ℂ) (t x : ℝ) : Matrix (Fin N) (Fin N) ℂ :=
  Matrix.of fun l j ↦ nlsSolitonVec ζ C t x l / (ζ l - starRingEnd ℂ (ζ j))

/-- §9.4: for distinct `ζ_j ∈ ℂ₊` and `C_j ≠ 0`, `u = √2 q` with `q = −2Σ_m w_m` and
`(I + Γ̄Γ)w = iγ̄` (`Γ̄` and `γ̄` the entrywise conjugates) is a Schwartz solution of the focusing
equation `i∂ₜu + ∂ₓ²u = −|u|²u`. -/
theorem isSchwartzNLSSolution_nSoliton {N : ℕ} {ζ C : Fin N → ℂ} (hζ : Function.Injective ζ)
    (hζ₀ : ∀ j, 0 < (ζ j).im) (hC : ∀ j, C j ≠ 0) :
    ∃ u : ℝ → 𝓢(ℝ, ℂ), IsSchwartzNLSSolution (-1) u ∧ ∀ t x : ℝ,
      u t x = -2 * Real.sqrt 2 * ∑ m, Matrix.mulVec
        (1 + (nlsSolitonMatrix ζ C t x).map (starRingEnd ℂ) * nlsSolitonMatrix ζ C t x)⁻¹
        (fun l ↦ Complex.I * starRingEnd ℂ (nlsSolitonVec ζ C t x l)) m := by
  sorry

end TauCetiRoadmap.IntegrableDispersiveEquations
