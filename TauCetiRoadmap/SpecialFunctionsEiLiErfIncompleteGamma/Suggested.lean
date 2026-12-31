module

public import Mathlib
public import TauCeti.Analysis.SpecialFunctions.Erf.Basic
public import TauCeti.Analysis.SpecialFunctions.IncompleteGamma.Basic
public import TauCeti.Analysis.SpecialFunctions.IncompleteBeta.Basic
public import TauCeti.Analysis.SpecialFunctions.LogIntegral.Basic
public import TauCeti.Analysis.SpecialFunctions.RegularizedHypergeometric.Basic

/-!
# Exponential, logarithmic, error and incomplete Gamma functions: suggested target signatures

**This file is not the roadmap.** The definitive document is `README.md`. This file states
headline theorems of every layer against the pins of `lake-manifest.json`, so that the compiler
checks their statements and the conventions they rely on. Every target of `README.md` can be
stated at these pins; the file states a selection, and discharging all of it finishes neither a
layer nor the roadmap.

The definitions below are roadmap-local copies, with their intended bodies, of the definitions
`README.md` pins that the theorems here use; the bodies of the others are in the README's
Conventions. A name `Complex.f`,
`Real.f` or `f` here stands for the target `TauCeti.Complex.f`, `TauCeti.Real.f` or
`TauCeti.f`. The pinned conventions visible here are: Mathlib's regularized hypergeometric
function `Complex.regularizedHGFun` for Tricomi's `γ*`; the ray integral for `Γ(a, z)`; the
logarithmic coordinate `w` (with `z = exp w`) for continuation beyond the principal sheet;
segment integrals over `[0, 1]` for the entire functions; and principal complex powers.
Theorems are stated with `sorry`.

The expansions are AsymptoticExpansions' `Asymptotics.HasAsymptoticExpansion` written out as one
`IsBigO` statement per truncation order, along the filters that roadmap pins, so that this file
needs no import from it. `dawson` and `repeatedGaussianIntegral` are copies of the definitions of
the parabolic cylinder roadmap (its §5.1 and §5.3), which owns them and their basic API; they are
restated only so that the statements below that use them typecheck.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.SpecialFunctionsEiLiErfIncompleteGamma

open Complex Filter Topology Asymptotics Set MeasureTheory Finset
open scoped Real Nat ComplexConjugate

/-- The logarithmic-coordinate filter "`z = exp w → ∞` in `|ph z| ≤ θ`", for any `θ > 0`. -/
local notation "logSectorAtTop " θ =>
  Filter.comap Complex.re atTop ⊓ 𝓟 (Set.ofPred fun w : ℂ => |Complex.im w| ≤ θ)

/-! ## Definitions: incomplete Gamma functions (Layer 1) -/

namespace Complex

/-- Tricomi's entire incomplete Gamma function `γ*(a, z) = e^{−z} 𝐌(1, a + 1, z)`
(DLMF 8.5.2), entire in both variables. -/
def tricomiIncompleteGamma (a z : ℂ) : ℂ :=
  cexp (-z) * Complex.regularizedHGFun ({1} : Multiset ℂ) ({a + 1} : Multiset ℂ) z

/-- The regularized lower incomplete Gamma function `P(a, z) = z^a γ*(a, z)` (DLMF 8.2.6), with
the principal power. It is entire in `a` for fixed `z ≠ 0`. -/
def regularizedGamma (a z : ℂ) : ℂ :=
  z ^ a * tricomiIncompleteGamma a z

/-- The lower incomplete Gamma function `γ(a, z) = Γ(a) P(a, z)` (DLMF 8.2.4). At the poles
`a ∈ −ℕ` it takes Mathlib's junk value of `Γ`. -/
def lowerIncompleteGamma (a z : ℂ) : ℂ :=
  Complex.Gamma a * regularizedGamma a z

/-- The upper incomplete Gamma function `Γ(a, z) = e^{−z} ∫₀^∞ (z + t)^{a−1} e^{−t} dt`: the
integral 8.2.2 along the horizontal ray from `z`. On `slitPlane` it is the principal value;
on the cut it is a junk value, and statements are made only on `slitPlane` or through
`upperIncompleteGammaLog`. -/
def upperIncompleteGamma (a z : ℂ) : ℂ :=
  cexp (-z) * ∫ t in Ioi (0 : ℝ), (z + t) ^ (a - 1) * cexp (-(t : ℂ))

/-- `Γ(a, e^w)` on the logarithmic plane, continued from the positive axis along the vertical
segment from `Re w` to `w`, on which `d/du Γ(a, e^u) = −e^{au − e^u}`. It is entire in `a`
and in `w`. -/
def upperIncompleteGammaLog (a w : ℂ) : ℂ :=
  upperIncompleteGamma a (Real.exp w.re) -
    ∫ s in (0 : ℝ)..1, I * w.im *
      cexp (a * ((w.re : ℂ) + I * ((s * w.im : ℝ) : ℂ)) -
        cexp ((w.re : ℂ) + I * ((s * w.im : ℝ) : ℂ)))

/-! ## Definitions: error functions (Layer 11) -/

/-- The error function `erf z = (2/√π) ∫₀^z e^{−t²} dt` (DLMF 7.2.1), along the segment. -/
def erf (z : ℂ) : ℂ :=
  2 / (Real.sqrt π : ℂ) * ∫ s in (0 : ℝ)..1, z * cexp (-((s : ℂ) * z) ^ 2)

/-- The complementary error function `erfc z = 1 − erf z` (DLMF 7.2.2). -/
def erfc (z : ℂ) : ℂ :=
  1 - erf z

end Complex

/-- The Faddeeva function `w(z) = e^{−z²} erfc(−iz)` (DLMF 7.2.3). -/
def faddeeva (z : ℂ) : ℂ :=
  cexp (-z ^ 2) * Complex.erfc (-I * z)

/-- Dawson's integral `F(z) = e^{−z²} ∫₀^z e^{t²} dt` (DLMF 7.2.5), consumed from the parabolic
cylinder roadmap (§5.1). -/
def dawson (z : ℂ) : ℂ :=
  cexp (-z ^ 2) * ∫ s in (0 : ℝ)..1, z * cexp (((s : ℂ) * z) ^ 2)

/-- The repeated Gaussian integral `Hh_n(z) = ∫₀^∞ tⁿ/n! e^{−(z+t)²/2} dt` (DLMF 7.18.12),
consumed from the parabolic cylinder roadmap (§5.3). -/
def repeatedGaussianIntegral (n : ℕ) (z : ℂ) : ℂ :=
  ∫ t in Ioi (0 : ℝ), (t : ℂ) ^ n / (n ! : ℂ) * cexp (-(z + t) ^ 2 / 2)

/-- The Fresnel integral `C(z) = ∫₀^z cos(πt²/2) dt` (DLMF 7.2.7). -/
def fresnelC (z : ℂ) : ℂ :=
  ∫ s in (0 : ℝ)..1, z * Complex.cos (π * ((s : ℂ) * z) ^ 2 / 2)

/-- The Fresnel integral `S(z) = ∫₀^z sin(πt²/2) dt` (DLMF 7.2.8). -/
def fresnelS (z : ℂ) : ℂ :=
  ∫ s in (0 : ℝ)..1, z * Complex.sin (π * ((s : ℂ) * z) ^ 2 / 2)

/-- The repeated integrals `iⁿ erfc(z) = (2/√π) ∫₀^∞ tⁿ/n! e^{−(z+t)²} dt` (DLMF 7.18.2), for
`n : ℕ`; `i⁻¹ erfc(z) = (2/√π) e^{−z²}` is written out where it occurs. -/
def iteratedErfc (n : ℕ) (z : ℂ) : ℂ :=
  2 / (Real.sqrt π : ℂ) * ∫ t in Ioi (0 : ℝ), (t : ℂ) ^ n / (n ! : ℂ) * cexp (-(z + t) ^ 2)

/-! ## Definitions: exponential, sine and cosine integrals (Layers 7–10) -/

/-- The generalized exponential integral `E_p(z) = z^{p−1} Γ(1 − p, z)` (DLMF 8.19.1). -/
def expIntegralE (p z : ℂ) : ℂ :=
  z ^ (p - 1) * Complex.upperIncompleteGamma (1 - p) z

/-- `E_p(e^w)` on the logarithmic plane. -/
def expIntegralELog (p w : ℂ) : ℂ :=
  cexp ((p - 1) * w) * Complex.upperIncompleteGammaLog (1 - p) w

/-- The entire function `Ein(z) = ∫₀^z (1 − e^{−t})/t dt` (DLMF 6.2.3). -/
def expIntegralEin (z : ℂ) : ℂ :=
  ∫ s in (0 : ℝ)..1, (1 - cexp (-(z * s))) / s

/-- The sine integral `Si(z) = ∫₀^z sin t / t dt` (DLMF 6.2.9). -/
def sinIntegral (z : ℂ) : ℂ :=
  ∫ s in (0 : ℝ)..1, Complex.sin (z * s) / s

/-- The generalized sine integral `Si(a, z)` by its power series (DLMF 8.21.14). -/
def generalizedSinIntegral (a z : ℂ) : ℂ :=
  z ^ a * ∑' k : ℕ, (-1 : ℂ) ^ k * z ^ (2 * k + 1) / ((2 * k + a + 1) * ((2 * k + 1)! : ℂ))

/-- The generalized tail sine integral `si(a, z)` (DLMF 8.21.1), principal value. -/
def generalizedSinIntegralTail (a z : ℂ) : ℂ :=
  (cexp (π * I * a / 2) * Complex.upperIncompleteGammaLog a (Complex.log z - π * I / 2) -
    cexp (-(π * I * a / 2)) * Complex.upperIncompleteGammaLog a (Complex.log z + π * I / 2)) /
      (2 * I)

namespace Real

/-- The exponential integral `Ei(x)` for real `x ≠ 0`, through DLMF 6.2.7; at `x = 0` the value
is junk. -/
def expIntegralEi (x : ℝ) : ℝ :=
  Real.eulerMascheroniConstant + Real.log |x| - (expIntegralEin (-x : ℂ)).re

/-- DLMF's logarithmic integral `li(x) = Ei(ln x)` (DLMF 6.2.8), the principal value
`⨍₀^x dt / ln t`. It differs from Tau Ceti's offset `TauCeti.Real.logIntegral` by `li(2)`. -/
def principalLogIntegral (x : ℝ) : ℝ :=
  expIntegralEi (Real.log x)

/-- The Voigt function `𝖴(x, t)` for `t > 0` (DLMF 7.19.1). -/
def voigtU (x t : ℝ) : ℝ :=
  1 / Real.sqrt (4 * π * t) * ∫ y : ℝ, Real.exp (-(x - y) ^ 2 / (4 * t)) / (1 + y ^ 2)

/-- The Voigt function `𝖵(x, t)` for `t > 0` (DLMF 7.19.2). -/
def voigtV (x t : ℝ) : ℝ :=
  1 / Real.sqrt (4 * π * t) * ∫ y : ℝ, y * Real.exp (-(x - y) ^ 2 / (4 * t)) / (1 + y ^ 2)

end Real

/-- The incomplete Beta function `B_x(a, b) = ∫₀^x t^{a−1}(1−t)^{b−1} dt` (DLMF 8.17.1), for
`a, b > 0` and `0 ≤ x ≤ 1`. -/
def incompleteBeta (a b x : ℝ) : ℝ :=
  ∫ t in (0 : ℝ)..x, t ^ (a - 1) * (1 - t) ^ (b - 1)

/-! ## Layer 1: incomplete Gamma, definitions and continuation -/

open Complex in
/-- **1.1** `γ*` is entire in `a`. -/
theorem differentiable_tricomiIncompleteGamma_left (z : ℂ) :
    Differentiable ℂ fun a => tricomiIncompleteGamma a z := sorry

open Complex in
/-- **1.1** The differential equation DLMF 8.2.14. -/
theorem tricomiIncompleteGamma_ode (a z : ℂ) :
    z * deriv (deriv (tricomiIncompleteGamma a)) z +
      (a + 1 + z) * deriv (tricomiIncompleteGamma a) z + a * tricomiIncompleteGamma a z = 0 :=
  sorry

open Complex in
/-- **1.2** The integral DLMF 8.2.1 along the segment from `0` to `z`. -/
theorem lowerIncompleteGamma_eq_integral {a : ℂ} (ha : 0 < a.re) (z : ℂ) :
    lowerIncompleteGamma a z =
      z ^ a * ∫ s in (0 : ℝ)..1, (s : ℂ) ^ (a - 1) * cexp (-(z * s)) := sorry

open Complex in
/-- **1.2** The simple poles of `γ(·, z)` at `a = −n`, with residue `(−1)ⁿ/n!`. -/
theorem tendsto_mul_lowerIncompleteGamma (n : ℕ) {z : ℂ} (hz : z ≠ 0) :
    Tendsto (fun a => (a + n) * lowerIncompleteGamma a z) (𝓝[≠] (-n : ℂ))
      (𝓝 ((-1) ^ n / (n ! : ℂ))) := sorry

open Complex in
/-- **1.3** `Γ(a, z)` is entire in `a` on the slit plane. -/
theorem differentiable_upperIncompleteGamma_left {z : ℂ} (hz : z ∈ slitPlane) :
    Differentiable ℂ fun a => upperIncompleteGamma a z := sorry

open Complex in
/-- **1.3** DLMF 8.2.3. -/
theorem upperIncompleteGamma_add_lowerIncompleteGamma {a z : ℂ} (ha : ∀ n : ℕ, a ≠ -n)
    (hz : z ∈ slitPlane) :
    upperIncompleteGamma a z + lowerIncompleteGamma a z = Complex.Gamma a := sorry

open Complex in
/-- **1.3** DLMF 8.2.2 on the positive axis. -/
theorem upperIncompleteGamma_ofReal {x : ℝ} (hx : 0 < x) (a : ℂ) :
    upperIncompleteGamma a x = ∫ t in Ioi x, (t : ℂ) ^ (a - 1) * cexp (-(t : ℂ)) := sorry

open Complex in
/-- **1.4** The complex lower incomplete Gamma function restricts to Tau Ceti's. -/
theorem lowerIncompleteGamma_ofReal {s x : ℝ} (hs : 0 < s) (hx : 0 ≤ x) :
    lowerIncompleteGamma s x = (TauCeti.lowerIncompleteGamma s x : ℂ) := sorry

open Complex in
/-- **1.4** The complex `P` restricts to Tau Ceti's `regularizedGamma`. -/
theorem regularizedGamma_ofReal {s x : ℝ} (hs : 0 < s) (hx : 0 ≤ x) :
    regularizedGamma s x = (TauCeti.regularizedGamma s x : ℂ) := sorry

open Complex in
/-- **1.5** The logarithmic continuation is entire in `w`. -/
theorem differentiable_upperIncompleteGammaLog (a : ℂ) :
    Differentiable ℂ (upperIncompleteGammaLog a) := sorry

open Complex in
/-- **1.5** On the principal sheet it is the principal value. -/
theorem upperIncompleteGammaLog_log {z : ℂ} (hz : z ∈ slitPlane) (a : ℂ) :
    upperIncompleteGammaLog a (Complex.log z) = upperIncompleteGamma a z := sorry

open Complex in
/-- **1.5** DLMF 8.2.9 away from the poles of `Γ`. -/
theorem upperIncompleteGammaLog_add_two_pi_mul_I {a : ℂ} (ha : ∀ n : ℕ, a ≠ -n) (w : ℂ)
    (m : ℤ) :
    upperIncompleteGammaLog a (w + 2 * π * I * m) =
      cexp (2 * π * I * m * a) * upperIncompleteGammaLog a w +
        (1 - cexp (2 * π * I * m * a)) * Complex.Gamma a := sorry

open Complex in
/-- **1.5** DLMF 8.2.9 at `a = −n`, the limiting form. -/
theorem upperIncompleteGammaLog_neg_natCast_add_two_pi_mul_I (n : ℕ) (w : ℂ) (m : ℤ) :
    upperIncompleteGammaLog (-n) (w + 2 * π * I * m) =
      upperIncompleteGammaLog (-n) w - 2 * π * I * m * (-1) ^ n / (n ! : ℂ) := sorry

open Complex in
/-- **1.5** DLMF 8.2.11 (upper sign). -/
theorem upperIncompleteGammaLog_log_add_pi_mul_I {a : ℂ} (ha : ∀ n : ℕ, a ≠ -n) {z : ℂ}
    (hz : z ≠ 0) :
    upperIncompleteGammaLog a (Complex.log z + π * I) =
      Complex.Gamma a * (1 - z ^ a * cexp (π * I * a) * tricomiIncompleteGamma a (-z)) := sorry

/-! ## Layers 2–3: special values, series, recurrences and derivatives -/

open Complex in
/-- **2.4** DLMF 8.8.2. -/
theorem upperIncompleteGamma_add_one {z : ℂ} (hz : z ∈ slitPlane) (a : ℂ) :
    upperIncompleteGamma (a + 1) z = a * upperIncompleteGamma a z + z ^ a * cexp (-z) := sorry

open Complex in
/-- **2.5** DLMF 8.8.13. -/
theorem hasDerivAt_upperIncompleteGamma {z : ℂ} (hz : z ∈ slitPlane) (a : ℂ) :
    HasDerivAt (upperIncompleteGamma a) (-(z ^ (a - 1) * cexp (-z))) z := sorry

open Complex in
/-- **3.3** The Mellin–Barnes integral DLMF 8.6.11 on the vertical line `Re s = c`, to the right
of all poles of `Γ(s + a)/s`, with its absolute convergence. -/
theorem upperIncompleteGamma_eq_mellinBarnes (a : ℂ) {z : ℂ} (hz : 0 < z.re) {c : ℝ}
    (hc : 0 < c) (hca : -a.re < c) :
    Integrable (fun y : ℝ => Complex.Gamma ((c : ℂ) + y * I + a) * z ^ (-((c : ℂ) + y * I)) /
      ((c : ℂ) + y * I)) ∧
    upperIncompleteGamma a z = (2 * π : ℂ)⁻¹ * ∫ y : ℝ,
      Complex.Gamma ((c : ℂ) + y * I + a) * z ^ (-((c : ℂ) + y * I)) / ((c : ℂ) + y * I) := sorry

/-! ## Layer 4: continued fractions and inequalities -/

/-- `y` solves the three-term recurrence `y(n + 1) = b n · y(n) + a n · y(n − 1)` for `n ≥ 1`
(4.1). -/
def IsRecurrenceSolution (a b y : ℕ → ℂ) : Prop :=
  ∀ n, 1 ≤ n → y (n + 1) = b n * y n + a n * y (n - 1)

/-- A minimal solution: nonzero, and `o(u)` for every solution `u` that is not a multiple of
it, each such `u` being eventually nonzero. -/
def IsMinimalSolution (a b f : ℕ → ℂ) : Prop :=
  IsRecurrenceSolution a b f ∧ f ≠ 0 ∧
    ∀ u, IsRecurrenceSolution a b u → (¬ ∃ c : ℂ, u = c • f) →
      (∀ᶠ n in atTop, u n ≠ 0) ∧ Tendsto (fun n => f n / u n) atTop (𝓝 0)

/-- The continued fraction `a₁/(b₁ + a₂/(b₂ + ⋯))`, a `GenContFract` with head `0`. -/
def contFrac (a b : ℕ → ℂ) : GenContFract ℂ :=
  ⟨0, Stream'.Seq.ofStream fun n => ⟨a (n + 1), b (n + 1)⟩⟩

/-- **4.1** The reduction-of-order criterion for minimality. -/
theorem isMinimalSolution_iff {a b f : ℕ → ℂ} (ha : ∀ n, 1 ≤ n → a n ≠ 0)
    (hf : IsRecurrenceSolution a b f) {N : ℕ} (hfN : ∀ n, N ≤ n → f n ≠ 0) :
    IsMinimalSolution a b f ↔
      Tendsto (fun n => ‖∑ m ∈ Ico N n, (-1) ^ m * (∏ j ∈ Icc 1 m, a j) / (f m * f (m + 1))‖)
        atTop atTop := sorry

/-- **4.1** Pincherle's theorem (Gautschi 1967, Theorem 1.1): convergence, with eventually
nonzero denominators, is equivalent to a minimal solution that is nonzero at `0`. -/
theorem pincherle {a b : ℕ → ℂ} (ha : ∀ n, 1 ≤ n → a n ≠ 0) :
    (∃ v, (∀ᶠ n in atTop, (contFrac a b).dens n ≠ 0) ∧
        Tendsto (contFrac a b).convs atTop (𝓝 v)) ↔
      ∃ f, IsMinimalSolution a b f ∧ f 0 ≠ 0 := sorry

/-- **4.1** The value given by a minimal solution. -/
theorem tendsto_convs_of_isMinimalSolution {a b f : ℕ → ℂ} (ha : ∀ n, 1 ≤ n → a n ≠ 0)
    (hf : IsMinimalSolution a b f) (hf0 : f 0 ≠ 0) :
    (∀ᶠ n in atTop, (contFrac a b).dens n ≠ 0) ∧
      Tendsto (contFrac a b).convs atTop (𝓝 (-(f 1 / f 0))) := sorry

open Complex in
/-- **4.2** The continued fraction DLMF 8.9.2, with partial numerators
`z⁻¹, (1 − a)z⁻¹, z⁻¹, (2 − a)z⁻¹, 2z⁻¹, …` and partial denominators `1`; for `a ∈ ℤ_{>0}` it
terminates and is stated separately. -/
theorem tendsto_convs_upperIncompleteGamma {a : ℂ} (ha : ∀ n : ℕ, a ≠ n + 1) {z : ℂ}
    (hz : z ∈ slitPlane) :
    (∀ᶠ n in atTop, (contFrac (fun n => if n = 1 then z⁻¹ else if Even n then
          (((n / 2 : ℕ) : ℂ) - a) * z⁻¹ else ((n / 2 : ℕ) : ℂ) * z⁻¹) fun _ => 1).dens n ≠ 0) ∧
      Tendsto (contFrac (fun n => if n = 1 then z⁻¹ else if Even n then
          (((n / 2 : ℕ) : ℂ) - a) * z⁻¹ else ((n / 2 : ℕ) : ℂ) * z⁻¹) fun _ => 1).convs
        atTop (𝓝 (z ^ (-a) * cexp z * upperIncompleteGamma a z)) := sorry

open Complex in
/-- **4.3** DLMF 8.10.1. -/
theorem upperIncompleteGamma_bound {a x : ℝ} (ha : 0 < a) (ha1 : a ≤ 1) (hx : 0 < x) :
    x ^ (1 - a) * Real.exp x * (upperIncompleteGamma a x).re ≤ 1 := sorry

/-! ## Layer 5: asymptotics of the incomplete Gamma functions -/

open Complex in
/-- **5.1** DLMF 8.11.2–8.11.3 in `|ph z| ≤ 3π/2 − δ`, in logarithmic coordinates `z = e^w`:
`z^{1−a} e^z Γ(a, z) − ∑_{k<n} u_k z^{−k} = O(z^{−n})` with `u_k = (a − 1)(a − 2)⋯(a − k)`. -/
theorem upperIncompleteGammaLog_isBigO (a : ℂ) (n : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    (fun w => cexp ((1 - a) * w + cexp w) * upperIncompleteGammaLog a w -
        ∑ k ∈ range n, (descPochhammer ℂ k).eval (a - 1) * cexp (-(k * w)))
      =O[logSectorAtTop (3 * π / 2 - δ)] fun w => cexp (-(n * w)) := sorry

open Complex in
/-- **5.2** The second relation of DLMF 8.11.5, with `(z/a)^a` written through the difference
of principal logarithms. -/
theorem regularizedGamma_isEquivalent {z : ℂ} (hz : z ≠ 0) {δ : ℝ} (hδ : 0 < δ) :
    (fun a => regularizedGamma a z) ~[Bornology.cobounded ℂ ⊓
        𝓟 (Set.ofPred fun a : ℂ => |arg a| ≤ π - δ)]
      fun a => cexp (a - z + a * (Complex.log z - Complex.log a) - Complex.log a / 2) /
        (Real.sqrt (2 * π) : ℂ) := sorry

/-! ## Layer 6: zeros of `γ*` -/

open Complex in
/-- **6.1** DLMF §8.13(i) for `1 − 2n < a < 2 − 2n`: exactly one negative real zero and no
positive one. -/
theorem tricomiIncompleteGamma_real_zeros_of_odd_band {n : ℕ} (hn : 1 ≤ n) {a : ℝ}
    (ha₁ : 1 - 2 * (n : ℝ) < a) (ha₂ : a < 2 - 2 * (n : ℝ)) :
    (∃! x : ℝ, x < 0 ∧ tricomiIncompleteGamma a x = 0) ∧
      ∀ x : ℝ, 0 < x → tricomiIncompleteGamma a x ≠ 0 := sorry

open Complex in
/-- **6.1** DLMF §8.13(i) for `−2n < a < 1 − 2n`: exactly one negative and exactly one positive
real zero. -/
theorem tricomiIncompleteGamma_real_zeros_of_even_band {n : ℕ} (hn : 1 ≤ n) {a : ℝ}
    (ha₁ : -2 * (n : ℝ) < a) (ha₂ : a < 1 - 2 * (n : ℝ)) :
    (∃! x : ℝ, x < 0 ∧ tricomiIncompleteGamma a x = 0) ∧
      ∃! x : ℝ, 0 < x ∧ tricomiIncompleteGamma a x = 0 := sorry

open Complex in
/-- **6.2** DLMF §8.13(iii)(b): for `x > 0`, the zeros of `γ*(·, x)` in `−2n < a < 1 − 2n` are
two simple zeros for `x < x*_n`, one double zero for `x = x*_n`, and none for `x > x*_n`. The
derivatives are those of the real function `b ↦ Re γ*(b, x)`. -/
theorem tricomiIncompleteGamma_param_zeros {n : ℕ} (hn : 1 ≤ n) :
    ∃ xs : ℝ, 0 < xs ∧ ∀ x : ℝ, 0 < x →
      (x < xs → ∃ a₁ a₂ : ℝ, a₁ < a₂ ∧
        Set.ofPred (fun a : ℝ => a ∈ Ioo (-2 * (n : ℝ)) (1 - 2 * (n : ℝ)) ∧
          tricomiIncompleteGamma a x = 0) = {a₁, a₂} ∧
        deriv (fun b : ℝ => (tricomiIncompleteGamma b x).re) a₁ ≠ 0 ∧
        deriv (fun b : ℝ => (tricomiIncompleteGamma b x).re) a₂ ≠ 0) ∧
      (x = xs → ∃ a₀ : ℝ,
        Set.ofPred (fun a : ℝ => a ∈ Ioo (-2 * (n : ℝ)) (1 - 2 * (n : ℝ)) ∧
          tricomiIncompleteGamma a x = 0) = {a₀} ∧
        deriv (fun b : ℝ => (tricomiIncompleteGamma b x).re) a₀ = 0 ∧
        deriv (deriv fun b : ℝ => (tricomiIncompleteGamma b x).re) a₀ ≠ 0) ∧
      (xs < x →
        Set.ofPred (fun a : ℝ => a ∈ Ioo (-2 * (n : ℝ)) (1 - 2 * (n : ℝ)) ∧
          tricomiIncompleteGamma a x = 0) = ∅) := sorry

/-! ## Layer 7: the generalized exponential integral -/

/-- **7.1** DLMF 8.19.3. -/
theorem expIntegralE_eq_integral (p : ℂ) {z : ℂ} (hz : 0 < z.re) :
    expIntegralE p z = ∫ t in Ioi (1 : ℝ), cexp (-(z * t)) / (t : ℂ) ^ p := sorry

/-- **7.3** DLMF 8.19.12. -/
theorem expIntegralE_add_one (p : ℂ) {z : ℂ} (hz : z ∈ slitPlane) :
    p * expIntegralE (p + 1) z + z * expIntegralE p z = cexp (-z) := sorry

/-- **7.5** DLMF 8.19.25, with the hypothesis `Re b > 0` that DLMF omits. -/
theorem integral_exp_mul_rpow_mul_expIntegralE {a b p : ℂ} (ha : -(1 / 2 : ℝ) < a.re)
    (hb : 0 < b.re) (hpb : 1 < (p + b).re) :
    ∫ t in Ioi (0 : ℝ), cexp (-(a * t)) * (t : ℂ) ^ (b - 1) * expIntegralE p t =
      Complex.Gamma b * (1 + a) ^ (-b) / (p + b - 1) *
        ordinaryHypergeometric (1 : ℂ) b (p + b) (a / (1 + a)) := sorry

open Classical in
/-- **7.6** DLMF 8.20.6 as a normalized remainder, `p → +∞` through real values, uniformly for
`λ ≥ 0`, with `E_p(0)` the continuous extension `1/(p − 1)` and `A_k` from DLMF 8.20.4. -/
theorem expIntegralE_large_order_isBigO (A : ℕ → Polynomial ℝ) (hA0 : A 0 = 1)
    (hA : ∀ k : ℕ, A (k + 1) = (1 - 2 * (k : Polynomial ℝ) * Polynomial.X) * A k +
      Polynomial.X * (Polynomial.X + 1) * Polynomial.derivative (A k)) (n : ℕ) :
    (fun q : ℝ × ℝ => cexp ((q.2 * q.1 : ℝ) : ℂ) * (((q.2 + 1) * q.1 : ℝ) : ℂ) *
          Function.update (expIntegralE (q.1 : ℂ)) 0 ((q.1 : ℂ) - 1)⁻¹ ((q.2 * q.1 : ℝ) : ℂ) -
        ((∑ k ∈ range n, (A k).eval q.2 / ((q.2 + 1) ^ (2 * k) * q.1 ^ k) : ℝ) : ℂ))
      =O[atTop ×ˢ 𝓟 (Ici 0)] fun q => (q.1 ^ n)⁻¹ := sorry

/-- **7.3** DLMF 8.19.18. -/
theorem expIntegralELog_add_two_pi_mul_I {p : ℂ} (hp : ∀ n : ℕ, p ≠ n + 1) (w : ℂ) (m : ℤ) :
    expIntegralELog p (w + 2 * π * I * m) =
      2 * π * I * cexp (m * p * π * I) / Complex.Gamma p *
          (Complex.sin (m * p * π) / Complex.sin (p * π)) * cexp ((p - 1) * w) +
        expIntegralELog p w := sorry

open Complex in
/-- **7.3** DLMF 8.8.14. -/
theorem deriv_tricomiIncompleteGamma_left_zero {z : ℂ} (hz : z ∈ slitPlane) :
    deriv (fun a => tricomiIncompleteGamma a z) 0 = -expIntegralE 1 z - Complex.log z := sorry

/-! ## Layer 8: exponential and logarithmic integrals -/

/-- **8.1** DLMF 6.2.4. -/
theorem expIntegralE_one {z : ℂ} (hz : z ∈ slitPlane) :
    expIntegralE 1 z = expIntegralEin z - Complex.log z - Real.eulerMascheroniConstant := sorry

/-- **8.2** DLMF 6.2.5 as a principal value. -/
theorem tendsto_expIntegralEi {x : ℝ} (hx : 0 < x) :
    Tendsto (fun ε => (∫ t in Iic (-ε), Real.exp t / t) + ∫ t in ε..x, Real.exp t / t)
      (𝓝[>] 0) (𝓝 (Real.expIntegralEi x)) := sorry

/-- **8.2** The two logarithmic integrals. -/
theorem logIntegral_eq_principalLogIntegral_sub {x : ℝ} (hx : 1 < x) :
    TauCeti.Real.logIntegral x = Real.principalLogIntegral x - Real.principalLogIntegral 2 :=
  sorry

/-- **8.4** DLMF 6.12.2: `x e^{−x} Ei(x) − ∑_{k<n} k!/x^k = O(x^{−n})`. -/
theorem expIntegralEi_isBigO (n : ℕ) :
    (fun x => x * Real.exp (-x) * Real.expIntegralEi x - ∑ k ∈ range n, (k ! : ℝ) / x ^ k)
      =O[atTop] fun x => (x ^ n)⁻¹ := sorry

/-- **8.2** `Ei′(x) = eˣ/x` for `x ≠ 0`. -/
theorem hasDerivAt_expIntegralEi {x : ℝ} (hx : x ≠ 0) :
    HasDerivAt Real.expIntegralEi (Real.exp x / x) x := sorry

/-- **8.2** `Ei` is strictly increasing on `(0, ∞)`. -/
theorem strictMonoOn_expIntegralEi : StrictMonoOn Real.expIntegralEi (Ioi 0) := sorry

/-- **8.5** DLMF 6.13.1: `Ei` has exactly one positive zero. -/
theorem existsUnique_expIntegralEi_eq_zero :
    ∃! x : ℝ, 0 < x ∧ Real.expIntegralEi x = 0 := sorry

/-! ## Layer 9: sine and cosine integrals -/

/-- **9.7** The Gibbs phenomenon (DLMF §6.16(i)): at `x = π/(2n)` the partial sums of
`∑ sin((2k + 1)x)/(2k + 1)` tend to `Si(π)/2`, not to `π/4`. -/
theorem tendsto_sum_sin_odd_div_odd_gibbs :
    Tendsto (fun n : ℕ => ∑ k ∈ range n,
        Real.sin ((2 * k + 1) * (π / (2 * n))) / (2 * k + 1))
      atTop (𝓝 ((sinIntegral π).re / 2)) := sorry

/-- **9.3** DLMF 6.5.5. -/
theorem sinIntegral_eq_expIntegralE {z : ℂ} (hz : 0 < z.re) :
    sinIntegral z = I / 2 * (expIntegralE 1 (-I * z) - expIntegralE 1 (I * z)) + π / 2 := sorry

/-! ## Layer 10: generalized sine and cosine integrals -/

/-- **10.2** DLMF 8.21.6 along the segment from `0` to `z`. -/
theorem generalizedSinIntegral_eq_integral {a : ℂ} (ha : -1 < a.re) {z : ℂ}
    (hz : z ∈ slitPlane) :
    generalizedSinIntegral a z =
      ∫ s in (0 : ℝ)..1, z * ((s : ℂ) * z) ^ (a - 1) * Complex.sin ((s : ℂ) * z) := sorry

/-- **10.2** DLMF 8.21.8 away from the poles of `Γ`; at `a = −2n` the right side is replaced
by its limiting value, stated separately. -/
theorem generalizedSinIntegral_add_tail {a : ℂ} (ha : ∀ n : ℕ, a ≠ -n) {z : ℂ}
    (hz : z ∈ slitPlane) :
    generalizedSinIntegral a z + generalizedSinIntegralTail a z =
      Complex.Gamma a * Complex.sin (π * a / 2) := sorry

/-! ## Layer 11: error functions, definitions and elementary properties -/

open Complex in
/-- **11.1** The complex error function restricts to Tau Ceti's real one. -/
theorem erf_ofReal (x : ℝ) : erf x = (TauCeti.Real.erf x : ℂ) := sorry

open Complex in
/-- **11.1** `erf` is entire. -/
theorem differentiable_erf : Differentiable ℂ erf := sorry

open Complex in
/-- **11.4** DLMF 7.6.1. -/
theorem hasSum_erf (z : ℂ) :
    HasSum (fun n : ℕ => 2 / (Real.sqrt π : ℂ) * (-1) ^ n * z ^ (2 * n + 1) /
      ((n ! : ℂ) * (2 * n + 1))) (erf z) := sorry

open Complex in
/-- **11.4** DLMF 7.11.1, in the half-plane where `(z²)^{1/2} = z`. -/
theorem erf_eq_lowerIncompleteGamma {z : ℂ} (hz : 0 < z.re) :
    erf z = lowerIncompleteGamma (1 / 2) (z ^ 2) / (Real.sqrt π : ℂ) := sorry

open Complex in
/-- **11.4** The entire form of DLMF 7.11.1: `erf z = z γ*(½, z²)`. -/
theorem erf_eq_mul_tricomiIncompleteGamma (z : ℂ) :
    erf z = z * tricomiIncompleteGamma (1 / 2) (z ^ 2) := sorry

/-- **11.4** DLMF 7.10.2. -/
theorem hasDerivAt_faddeeva (z : ℂ) :
    HasDerivAt faddeeva (-2 * z * faddeeva z + 2 * I / (Real.sqrt π : ℂ)) z := sorry

/-- **11.3** DLMF 7.5.1. -/
theorem dawson_eq_faddeeva (z : ℂ) :
    dawson z = I * (Real.sqrt π : ℂ) / 2 * (cexp (-z ^ 2) - faddeeva z) := sorry

/-- **11.3** DLMF 7.5.8 (upper signs). -/
theorem fresnelC_add_I_mul_fresnelS (z : ℂ) :
    fresnelC z + I * fresnelS z =
      (1 + I) / 2 * Complex.erf ((Real.sqrt π : ℂ) * (1 - I) / 2 * z) := sorry

/-- **11.2** DLMF 7.2.9. -/
theorem tendsto_fresnelC_atTop : Tendsto (fun x : ℝ => (fresnelC x).re) atTop (𝓝 (1 / 2)) :=
  sorry

/-! ## Layer 12: integral representations, inequalities and integrals of error functions -/

/-- **12.1** DLMF 7.7.2. -/
theorem faddeeva_eq_integral {z : ℂ} (hz : 0 < z.im) :
    faddeeva z = 1 / (π * I) * ∫ t : ℝ, cexp (-(t : ℂ) ^ 2) / (t - z) := sorry

/-- **12.2** DLMF 7.8.2, with Mills' ratio written out as `(√π/2) e^{x²} erfc x`. -/
theorem millsRatio_bounds {x : ℝ} (hx : 0 ≤ x) :
    1 / (x + Real.sqrt (x ^ 2 + 2)) < Real.sqrt π / 2 * Real.exp (x ^ 2) * TauCeti.Real.erfc x ∧
      Real.sqrt π / 2 * Real.exp (x ^ 2) * TauCeti.Real.erfc x ≤
        1 / (x + Real.sqrt (x ^ 2 + 4 / π)) := sorry

/-! ## Layer 13: asymptotics and zeros of error functions -/

open Complex in
/-- **13.1** DLMF 7.12.1 in `|ph z| ≤ 3π/4 − δ`, in logarithmic coordinates `z = e^w`. -/
theorem erfc_isBigO (n : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    (fun w => (Real.sqrt π : ℂ) * cexp (w + cexp (2 * w)) * erfc (cexp w) -
        ∑ m ∈ range n, (-1) ^ m * (ascPochhammer ℂ m).eval (1 / 2) * cexp (-(2 * m * w)))
      =O[logSectorAtTop (3 * π / 4 - δ)] fun w => cexp (-(2 * n * w)) := sorry

open Complex in
/-- **13.3** `erf` has infinitely many zeros in the open first quadrant (DLMF §7.13(i)). -/
theorem infinite_erf_zeros_firstQuadrant :
    (Set.ofPred fun z : ℂ => erf z = 0 ∧ 0 < z.re ∧ 0 < z.im).Infinite := sorry

open Complex in
/-- **13.3** The zeros of `erf`: an enumeration by increasing modulus of the zeros in the open
first quadrant (`z 0` is DLMF's `z₁`), which with `0` and the images under `z ↦ −z`, `z ↦ z̄`
covers the whole zero set. -/
theorem exists_erf_zero_enumeration :
    ∃ z : ℕ → ℂ, Function.Injective z ∧ Monotone (fun n => ‖z n‖) ∧
      Set.range z = Set.ofPred (fun ζ : ℂ => erf ζ = 0 ∧ 0 < ζ.re ∧ 0 < ζ.im) ∧
      ∀ ζ : ℂ, erf ζ = 0 ↔
        ζ = 0 ∨ ∃ n, ζ = z n ∨ ζ = -z n ∨ ζ = conj (z n) ∨ ζ = -conj (z n) := sorry

open Complex in
/-- **13.3** DLMF 7.13.1 for the real parts, with logarithmic weights, for every enumeration by
increasing modulus; `λ = √((n − 1/8)π)` and `μ = ln(λ√(2π))` at DLMF's index `n + 1`. -/
theorem erf_zero_re_isBigO (z : ℕ → ℂ) (hinj : Function.Injective z)
    (hmono : Monotone (fun n => ‖z n‖))
    (hrange : Set.range z = Set.ofPred (fun ζ : ℂ => erf ζ = 0 ∧ 0 < ζ.re ∧ 0 < ζ.im))
    (lam mu : ℕ → ℝ) (hlam : ∀ n, lam n = Real.sqrt ((n + 1 - 1 / 8) * π))
    (hmu : ∀ n, mu n = Real.log (lam n * Real.sqrt (2 * π))) :
    (fun n => (z n).re -
        (lam n - mu n / (4 * lam n) + (1 - mu n + mu n ^ 2 / 2) / (16 * lam n ^ 3)))
      =O[atTop] fun n => (1 + |mu n|) ^ 3 / lam n ^ 5 := sorry

open Complex in
/-- **13.5** DLMF 8.11.10 as a normalized remainder, `x = a + (2a)^{1/2} y`, uniformly for
`y ∈ [−Y, Y]`. -/
theorem regularizedGamma_transition_isBigO (Y : ℝ) :
    (fun q : ℝ × ℝ =>
      regularizedGamma ((q.1 : ℂ) + 1) ((q.1 + Real.sqrt (2 * q.1) * q.2 : ℝ) : ℂ) -
        ((1 / 2 * TauCeti.Real.erfc (-q.2) -
          1 / 3 * Real.sqrt (2 / (π * q.1)) * (1 + q.2 ^ 2) * Real.exp (-q.2 ^ 2) : ℝ) : ℂ))
      =O[atTop ×ˢ 𝓟 (Icc (-Y) Y)] fun q => q.1⁻¹ := sorry

open Complex in
/-- **13.5** DLMF 8.11.11 as a normalized remainder, `x = a + (2a)^{1/2} y`, uniformly for
`y ∈ [−Y, Y]`; `F` is Dawson's integral. -/
theorem tricomiIncompleteGamma_transition_isBigO (Y : ℝ) :
    (fun q : ℝ × ℝ =>
      ((q.1 + Real.sqrt (2 * q.1) * q.2 : ℝ) : ℂ) ^ (1 - (q.1 : ℂ)) *
          tricomiIncompleteGamma (1 - (q.1 : ℂ)) (-((q.1 + Real.sqrt (2 * q.1) * q.2 : ℝ) : ℂ)) +
        (Real.cos (π * q.1) : ℂ) -
        ((Real.sin (π * q.1) / π : ℝ) : ℂ) *
          (2 * (Real.sqrt π : ℂ) * dawson (q.2 : ℂ) +
            ((2 / 3 * Real.sqrt (2 * π / q.1) * (1 - q.2 ^ 2) : ℝ) : ℂ)) *
          (Real.exp (q.2 ^ 2) : ℂ))
      =O[atTop ×ˢ 𝓟 (Icc (-Y) Y)] fun q => q.1⁻¹ := sorry

/-! ## Layer 14: inverse error functions, repeated integrals, Voigt functions -/

/-- **14.1** DLMF 7.17.3–7.17.6 with logarithmic weights: the remainder after `N ≤ 5` terms is
`O(u^{N−1/2}(1 + |v|)^N)` as `x → 0+`. -/
theorem erfInv_one_sub_isBigO (u v : ℝ → ℝ)
    (hu : u = fun x => -2 / Real.log (π * x ^ 2 * Real.log (1 / x)))
    (hv : v = fun x => Real.log (Real.log (1 / x)) - 2 + Real.log π)
    (c : ℕ → ℝ → ℝ) (hc0 : ∀ w, c 0 w = 1) (hc1 : ∀ w, c 1 w = 0) (hc2 : ∀ w, c 2 w = w / 8)
    (hc3 : ∀ w, c 3 w = -(w ^ 2 + 6 * w - 6) / 32)
    (hc4 : ∀ w, c 4 w = (4 * w ^ 3 + 27 * w ^ 2 + 108 * w - 300) / 384) {N : ℕ} (hN : N ≤ 5) :
    (fun x => Real.erfInv (1 - x) - ∑ j ∈ range N, c j (v x) * u x ^ ((j : ℝ) - 1 / 2))
      =O[𝓝[>] 0] fun x => u x ^ ((N : ℝ) - 1 / 2) * (1 + |v x|) ^ N := sorry

/-- **14.2** DLMF 7.18.4: `(iⁿ⁺¹ erfc)′ = −iⁿ erfc`. -/
theorem hasDerivAt_iteratedErfc (n : ℕ) (z : ℂ) :
    HasDerivAt (iteratedErfc (n + 1)) (-iteratedErfc n z) z := sorry

/-- **14.2** DLMF 7.18.12, the scaling between `iⁿ erfc` and `Hh_n`. -/
theorem iteratedErfc_eq_repeatedGaussianIntegral (n : ℕ) (z : ℂ) :
    iteratedErfc n z = ((Real.sqrt (2 ^ ((n : ℝ) - 1) * π))⁻¹ : ℂ) *
      repeatedGaussianIntegral n ((Real.sqrt 2 : ℂ) * z) := sorry

/-- **14.1** DLMF 7.17.2–7.17.2_5: `erfInv x = ∑ a_m t^{2m+1}` with `t = √π x/2` for
`|x| < 1`, where `a` is the recursion of DLMF 7.17.2_5. -/
theorem hasSum_erfInv (a : ℕ → ℝ) (ha0 : a 0 = 1)
    (ha : ∀ m, a (m + 1) = 1 / (2 * m + 3) *
      ∑ n ∈ range (m + 1), (2 * n + 1) / (m - n + 1) * a n * a (m - n))
    {x : ℝ} (hx : |x| < 1) :
    HasSum (fun m => a m * (Real.sqrt π / 2 * x) ^ (2 * m + 1)) (Real.erfInv x) := sorry

/-- **14.2** DLMF 7.18.7 for `n ≥ 2`. -/
theorem iteratedErfc_add_two (n : ℕ) (z : ℂ) :
    iteratedErfc (n + 2) z =
      -(z / (n + 2)) * iteratedErfc (n + 1) z + 1 / (2 * (n + 2)) * iteratedErfc n z := sorry

/-- **14.3** DLMF 7.19.3. -/
theorem voigt_eq_erfc (x : ℝ) {t : ℝ} (ht : 0 < t) :
    (Real.voigtU x t : ℂ) + I * Real.voigtV x t =
      (Real.sqrt (π / (4 * t)) : ℂ) * cexp (((1 - I * x) / (2 * Real.sqrt t)) ^ 2) *
        Complex.erfc ((1 - I * x) / (2 * Real.sqrt t)) := sorry

/-! ## Layer 15: incomplete Beta functions -/

/-- **15.2** DLMF 8.17.7 with Mathlib's `ordinaryHypergeometric`. -/
theorem incompleteBeta_eq_hypergeometric {a b x : ℝ} (ha : 0 < a) (hb : 0 < b) (hx0 : 0 ≤ x)
    (hx1 : x < 1) :
    incompleteBeta a b x = x ^ a / a * ordinaryHypergeometric a (1 - b) (a + 1) x := sorry

/-- **15.5** DLMF 8.18.1 as a normalized remainder, `a → +∞` with `b > 0` and `0 < x < 1`
fixed; `(Real.Gamma (b - k))⁻¹` is `0` at the poles, as for the entire reciprocal. -/
theorem regularizedIncompleteBeta_large_a_isBigO {b x : ℝ} (hb : 0 < b) (hx0 : 0 < x)
    (hx1 : x < 1) (n : ℕ) :
    (fun a : ℝ => Real.Gamma (a + n + 1) *
      (TauCeti.regularizedIncompleteBeta a b x / (Real.Gamma (a + b) * x ^ a * (1 - x) ^ (b - 1)) -
        ∑ k ∈ range n, (x / (1 - x)) ^ k * (Real.Gamma (a + k + 1))⁻¹ * (Real.Gamma (b - k))⁻¹))
      =O[atTop] fun _ => (1 : ℝ) := sorry

end TauCetiRoadmap.SpecialFunctionsEiLiErfIncompleteGamma

/-! ## Library declarations cited in `README.md`

The README cites these Mathlib and Tau Ceti declarations under the names `Complex.*` and
`Real.*`, which coincide with the roadmap-local namespaces above; they are pinned here. -/

#check @_root_.Complex.Gamma
#check @_root_.Complex.Gamma_add_one
#check @_root_.Complex.Gamma_eq_integral
#check @_root_.Complex.Gamma_mul_Gamma_one_sub
#check @_root_.Complex.analyticOnNhd_regularizedHGFun_of_card_le
#check @_root_.Complex.arg
#check @_root_.Complex.besselJ
#check @_root_.Complex.cos
#check @_root_.Complex.cpow
#check @_root_.Complex.differentiableAt_Gamma
#check @_root_.Complex.differentiable_one_div_Gamma
#check @_root_.Complex.digamma
#check @_root_.Complex.hasSum_regularizedHGFun
#check @_root_.Complex.log
#check @_root_.Complex.partialGamma
#check @_root_.Complex.partialGamma_add_one
#check @_root_.Complex.regularizedHGFun
#check @_root_.Complex.regularizedHGFunCoeff
#check @_root_.Complex.sin
#check @_root_.Complex.slitPlane
#check @_root_.Complex.tendsto_self_mul_Gamma_nhds_zero
#check @_root_.Real.Gamma
#check @_root_.Real.erfInv
#check @_root_.Real.erfOrderIso
#check @_root_.Real.erf_erfInv
#check @_root_.Real.eulerMascheroniConstant
#check @_root_.Real.eulerMascheroniConstant_eq_neg_integral_log
#check @_root_.Real.exp
#check @_root_.Real.hasDerivAt_erfInv
#check @_root_.Real.log
#check @_root_.Real.tendsto_erfInv_nhdsLT_one
