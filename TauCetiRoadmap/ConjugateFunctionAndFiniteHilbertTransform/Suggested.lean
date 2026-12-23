import Mathlib
import TauCeti.Analysis.SpecialFunctions.Dawson
import TauCeti.Analysis.SpecialFunctions.Struve.Basic
import TauCeti.Analysis.SpecialFunctions.Bessel.Y
import TauCeti.Analysis.SpecialFunctions.IncompleteGamma.ExpIntegralE

/-!
# The conjugate function and the finite Hilbert transform (target signatures)

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. The other targets of the README are
corollaries and comparisons, stated there in prose.

The circle is `AddCircle (1 : ℝ)` with its Haar probability measure `AddCircle.haarAddCircle`, the
measure of Mathlib's `AddCircle.fourierCoeff` and of Tau Ceti's Hardy space. The conjugate function
is the principal value `f̃ (x) = p.v. ∫_{-1/2}^{1/2} f (x - t) cot (π t) dt`, which is
`(2π)⁻¹ p.v. ∫_{-π}^{π} f (x - s) cot (s / 2) ds` in the angle `s = 2π t`; it has the Fourier
multiplier `-i sign m`. The Hilbert transform on the line has the kernel `1 / (π (x - y))`; its
truncations, principal value and Pichorides' constant are verbatim copies of the definitions of
HilbertTransformOnTheLine §§1.1 and 3.1, and the doubly truncated kernel is a verbatim copy of
HilbertTransformAndLittlewoodPaleyTheory §1.2. The finite Hilbert transform on `(-1, 1)` is the
Hilbert transform of the restriction to `(-1, 1)`.

The headline theorems are `hasCircleConjugateAt_of_holderOnWith`, `hasCircleConjugateAt_fourier`,
`ae_hasCircleConjugateAt_of_integrable`, `ae_tendsto_circleConjugatePoisson`,
`fourierCoeff_circleConjugate`, `tendsto_eLpNorm_circleConjugateTruncated_sub`,
`eLpNorm_circleConjugate_le`, `exists_lt_eLpNorm_circleConjugate`,
`circleConjugate_circleConjugate_ae_eq`, `tendsto_eLpNorm_fourierPartialSum_sub`,
`hasHilbertTransformAt_indicator_Icc`, `hasHilbertTransformAt_sinc`, `tendsto_truncatedH_trig`,
`hasHilbertTransformAt_exp_neg_mul_sq`, `hasHilbertTransformAt_rpow_neg_besselJ`,
`hasHilbertTransformAt_struveH_zero`, `hasHilbertTransformAt_rpow_besselY`,
`hasHilbertTransformAt_indicator_exp_neg`, `hasHilbertTransformAt_indicator_inv_one_add`,
`finiteHilbertTransform_cos_ae_eq`, `hasHilbertTransformAt_chebyshevT_div_sqrt`,
`hasHilbertTransformAt_sqrt_mul_chebyshevU`, `hasHilbertTransformAt_mul_legendre`,
`memLp_airfoilSolution`, `finiteHilbertTransform_airfoilSolution`,
`eq_airfoilSolution_of_finiteHilbertTransform_eq`,
`integral_div_sqrt_eq_zero_of_finiteHilbertTransform_eq`, `airfoilSolution_ae_eq_kuttaSolution` and
`tendsto_kuttaSolution_zero`; each has a `sorry` proof. The owned definitions
`circleConjugateTruncated`, `HasCircleConjugateAt`, `circleConjugate`,
`circleConjugatePoissonKernel`, `finiteHilbertTransform`, `airfoilSolution` and `kuttaSolution`, and
the local copies, are complete.

The twelve prose targets of the README, corollaries and comparisons, and what each follows from: the
real trigonometric images `cos ↦ sin`, `sin ↦ -cos` on the circle (the characters theorem with
linearity); the holomorphy of `P_r ∗ f + i Q_r ∗ f` on the disc (Tau Ceti's Herglotz transform of
the push-forwards of the four positive parts of `f dm` to the unit circle); `H 1 = 0` in the doubly
truncated sense (odd integrand); the rational pairs `(x + iα)⁻¹`, `b / (b² + x²)` and
`x / (b² + x²)` (HilbertTransformOnTheLine §§1.2, 2.1, 4.2); the Kummer form of the Gaussian pair
(`F (z) = z ₁F₁ (1; 3/2; -z²)`); a.e. existence and `Lᵖ` boundedness of the finite transform
(HilbertTransformOnTheLine §§1.3, 3.1 applied to the restriction); `𝒯[1]` (the indicator pair at
`[-1, 1]`); the moment rule `𝒯[y f]` (HilbertTransformOnTheLine §5.2 at `n = 1`);
`(π/2) 𝒯[P_n] = 𝖰_n` with the cut values (the Neumann theorem at `p = 1` and
SpecialFunctionsLegendre §§5.3, 7.2, 8.3); injectivity for `p ≥ 2` and its failure for `p < 2` (the
Chebyshev relation at `n = 0` and `eq_airfoilSolution_of_finiteHilbertTransform_eq`); the uniqueness
of the Kutta constant (`C / √(1 - x²)` is unbounded at `-1` for `C ≠ 0`, the rest tends to `0`); the
mirror Kutta form (the reflection `x ↦ -x`). -/

noncomputable section

open MeasureTheory Filter Topology Set Complex Polynomial
open scoped Real ENNReal NNReal

namespace TauCetiRoadmap.ConjugateFunctionAndFiniteHilbertTransform

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-! ## Local copies of supplier definitions -/

/-- Local copy of HilbertTransformOnTheLine §1.1: **the truncated Hilbert transform**
`H^{(ε)} f (x) = π⁻¹ ∫_{|x - y| > ε} f(y) / (x - y) dy`. -/
def hilbertTruncated (f : ℝ → E) (ε x : ℝ) : E :=
  π⁻¹ • ∫ y in {y : ℝ | ε < |x - y|}, (x - y)⁻¹ • f y

/-- Local copy of HilbertTransformOnTheLine §1.1: the principal value of the Hilbert transform of
`f` at `x` exists and equals `L`. -/
def HasHilbertTransformAt (f : ℝ → E) (L : E) (x : ℝ) : Prop :=
  Tendsto (fun ε => hilbertTruncated f ε x) (𝓝[>] 0) (𝓝 L)

open Classical in
/-- Local copy of HilbertTransformOnTheLine §1.1: **the Hilbert transform** `H f (x)`, the
principal value where it exists and `0` where it does not. -/
def hilbertTransform (f : ℝ → E) (x : ℝ) : E :=
  if h : ∃ L, HasHilbertTransformAt f L x then h.choose else 0

/-- Local copy of HilbertTransformOnTheLine §3.1: **Pichorides' constant** `A_p = tan (π / (2p))`
for `p ≤ 2` and `cot (π / (2p))` for `p > 2`. -/
def pichoridesConstant (p : ℝ) : ℝ :=
  if p ≤ 2 then Real.tan (Real.pi / (2 * p)) else Real.cot (Real.pi / (2 * p))

/-- Local copy of HilbertTransformAndLittlewoodPaleyTheory §1.2: two independently moving cutoffs
of the Hilbert kernel. -/
def truncatedH {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r : ℝ × ℝ) (f : ℝ → E) (x : ℝ) : E :=
  ∫ t in {t : ℝ | r.1 < |t| ∧ |t| < r.2}, (Real.pi * t)⁻¹ • f (x - t)

/-- Local copy of HilbertTransformAndLittlewoodPaleyTheory §1.2: the inner cutoff tends to `0` and
the outer cutoff to `∞`, independently. -/
def truncationLimit : Filter (ℝ × ℝ) := (𝓝[>] (0 : ℝ)) ×ˢ atTop

/-- Local copy of SpecialFunctionsEiLiErfIncompleteGamma §8.1: the entire function
`Ein(z) = ∫₀^z (1 − e^{−t})/t dt` (DLMF 6.2.3). -/
def expIntegralEin (z : ℂ) : ℂ :=
  ∫ s in (0 : ℝ)..1, (1 - cexp (-(z * s))) / s

/-- Local copy of SpecialFunctionsEiLiErfIncompleteGamma §8.2: the exponential integral `Ei(x)`
for real `x ≠ 0`, through DLMF 6.2.7; at `x = 0` the value is junk. -/
def expIntegralEi (x : ℝ) : ℝ :=
  Real.eulerMascheroniConstant + Real.log |x| - (expIntegralEin (-x : ℂ)).re

/-! ## Layer 1: the conjugate function on the circle -/

/-! ### 1.1 The principal value and its values on characters -/

/-- **The truncated conjugate function** `f̃^{(ε)} (x) = ∫_{ε < |t| ≤ 1/2} f (x - t) cot (π t) dt`
on the circle `ℝ / ℤ` (Grafakos, Exercise 4.1.5, p. 254; King (6.78), p. 302, in the angle
`2π t`). For integrable `f` and `ε > 0` the integrand is integrable, since `cot (π t)` is bounded
on `ε < |t| ≤ 1/2`. -/
def circleConjugateTruncated (f : AddCircle (1 : ℝ) → E) (ε : ℝ) (x : AddCircle (1 : ℝ)) : E :=
  ∫ t in {t : ℝ | ε < |t| ∧ |t| ≤ 1 / 2}, Real.cot (π * t) • f (x - (t : AddCircle (1 : ℝ)))

/-- The principal value of the conjugate function of `f` at `x` exists and equals `L`. -/
def HasCircleConjugateAt (f : AddCircle (1 : ℝ) → E) (L : E) (x : AddCircle (1 : ℝ)) : Prop :=
  Tendsto (fun ε => circleConjugateTruncated f ε x) (𝓝[>] 0) (𝓝 L)

open Classical in
/-- **The conjugate function** `f̃ (x)`: the principal value where it exists, and `0` where it
does not. Pointwise values are stated with `HasCircleConjugateAt`. -/
def circleConjugate (f : AddCircle (1 : ℝ) → E) (x : AddCircle (1 : ℝ)) : E :=
  if h : ∃ L, HasCircleConjugateAt f L x then h.choose else 0

/-- **Existence at points of Hölder continuity** (README §1.1): for integrable `f`, Hölder
continuous near `x`, the principal value exists and is the odd-difference integral. -/
theorem hasCircleConjugateAt_of_holderOnWith {f : AddCircle (1 : ℝ) → E}
    (hf : Integrable f AddCircle.haarAddCircle) {x : AddCircle (1 : ℝ)} {δ : ℝ} (hδ : 0 < δ)
    {C r : ℝ≥0} (hr : 0 < r)
    (hH : HolderOnWith C r (fun t : ℝ => f (x + (t : AddCircle (1 : ℝ)))) (Metric.ball 0 δ)) :
    HasCircleConjugateAt f (∫ t in Ioc (0 : ℝ) (1 / 2), Real.cot (π * t) •
      (f (x - (t : AddCircle (1 : ℝ))) - f (x + (t : AddCircle (1 : ℝ))))) x := by
  sorry

/-- **Characters** (README §1.1): `(e_m)~ = -i sign m · e_m` at every point. -/
theorem hasCircleConjugateAt_fourier (m : ℤ) (x : AddCircle (1 : ℝ)) :
    HasCircleConjugateAt (fun y => AddCircle.fourier (T := 1) m y)
      (-I * (Int.sign m : ℂ) * AddCircle.fourier (T := 1) m x) x := by
  sorry

/-! ### 1.2 Almost everywhere existence and Abel means -/

/-- **The conjugate Poisson kernel** of the disc in the variable `t ∈ ℝ / ℤ`,
`Q_r (t) = 2 r sin (2π t) / (1 - 2 r cos (2π t) + r²)` (Grafakos, Exercise 4.1.4(a), p. 253; King
(3.66), p. 94, in the angle `2π t`). For `0 ≤ r < 1` it is the imaginary part of the
Herglotz–Riesz kernel `(1 + r e^{2πi t}) / (1 - r e^{2πi t})`. -/
def circleConjugatePoissonKernel (r t : ℝ) : ℝ :=
  2 * r * Real.sin (2 * π * t) / (1 - 2 * r * Real.cos (2 * π * t) + r ^ 2)

/-- **Almost everywhere existence on `L¹`** (README §1.2). -/
theorem ae_hasCircleConjugateAt_of_integrable {f : AddCircle (1 : ℝ) → ℂ}
    (hf : Integrable f AddCircle.haarAddCircle) :
    ∀ᵐ x ∂AddCircle.haarAddCircle, HasCircleConjugateAt f (circleConjugate f x) x := by
  sorry

/-- **Abel means** (README §1.2): the conjugate Poisson integrals `Q_r * f` tend to `f̃` almost
everywhere as `r → 1⁻`. -/
theorem ae_tendsto_circleConjugatePoisson {f : AddCircle (1 : ℝ) → ℂ}
    (hf : Integrable f AddCircle.haarAddCircle) :
    ∀ᵐ x ∂AddCircle.haarAddCircle, Tendsto (fun r => ∫ t in Ioc (-1 / 2 : ℝ) (1 / 2),
      (circleConjugatePoissonKernel r t : ℂ) * f (x - (t : AddCircle (1 : ℝ))))
      (𝓝[<] 1) (𝓝 (circleConjugate f x)) := by
  sorry

/-! ### 1.3 `L²` and `Lᵖ` -/

/-- **The multiplier on `L²`** (README §1.3): for `f ∈ L²`, `f̃ ∈ L²` with
`c_m (f̃) = -i sign m · c_m (f)`. -/
theorem fourierCoeff_circleConjugate {f : AddCircle (1 : ℝ) → ℂ}
    (hf : MemLp f 2 AddCircle.haarAddCircle) :
    MemLp (circleConjugate f) 2 AddCircle.haarAddCircle ∧
      ∀ m : ℤ, AddCircle.fourierCoeff (circleConjugate f) m =
        -I * (Int.sign m : ℂ) * AddCircle.fourierCoeff f m := by
  sorry

/-- **M. Riesz's theorem on the circle for the principal value** (README §1.3): for `f ∈ Lᵖ`,
`1 < p < ∞`, `f̃ ∈ Lᵖ` and the truncations converge to `f̃` in `Lᵖ`. -/
theorem tendsto_eLpNorm_circleConjugateTruncated_sub {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞)
    {f : AddCircle (1 : ℝ) → ℂ} (hf : MemLp f p AddCircle.haarAddCircle) :
    MemLp (circleConjugate f) p AddCircle.haarAddCircle ∧
      Tendsto (fun ε => eLpNorm (fun x => circleConjugateTruncated f ε x - circleConjugate f x) p
        AddCircle.haarAddCircle) (𝓝[>] 0) (𝓝 0) := by
  sorry

/-- **Pichorides' bound on the circle** (README §1.3): `‖f̃‖_p ≤ A_p ‖f‖_p`. -/
theorem eLpNorm_circleConjugate_le {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞)
    {f : AddCircle (1 : ℝ) → ℂ} (hf : MemLp f p AddCircle.haarAddCircle) :
    eLpNorm (circleConjugate f) p AddCircle.haarAddCircle ≤
      ENNReal.ofReal (pichoridesConstant p.toReal) * eLpNorm f p AddCircle.haarAddCircle := by
  sorry

/-- **Sharpness of Pichorides' constant on the circle** (README §1.3): no constant `C < A_p`
bounds the conjugate function on real-valued `Lᵖ`. -/
theorem exists_lt_eLpNorm_circleConjugate {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞) {C : ℝ}
    (hC : C < pichoridesConstant p.toReal) :
    ∃ f : AddCircle (1 : ℝ) → ℝ, MemLp f p AddCircle.haarAddCircle ∧
      ENNReal.ofReal C * eLpNorm f p AddCircle.haarAddCircle <
        eLpNorm (circleConjugate f) p AddCircle.haarAddCircle := by
  sorry

/-- **Inversion** (README §1.3): `(f̃)~ = -f + c₀ (f)` almost everywhere, for `f ∈ Lᵖ`,
`1 < p < ∞`. -/
theorem circleConjugate_circleConjugate_ae_eq {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞)
    {f : AddCircle (1 : ℝ) → ℂ} (hf : MemLp f p AddCircle.haarAddCircle) :
    circleConjugate (circleConjugate f) =ᵐ[AddCircle.haarAddCircle]
      fun x => -f x + AddCircle.fourierCoeff f 0 := by
  sorry

/-- **Convergence of Fourier series in `Lᵖ`** (README §1.3): for `f ∈ Lᵖ`, `1 < p < ∞`, the
symmetric partial sums `Σ_{|m| ≤ N} c_m (f) e_m` converge to `f` in `Lᵖ`. -/
theorem tendsto_eLpNorm_fourierPartialSum_sub {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞)
    {f : AddCircle (1 : ℝ) → ℂ} (hf : MemLp f p AddCircle.haarAddCircle) :
    Tendsto (fun N : ℕ => eLpNorm (fun x => ∑ m ∈ Finset.Icc (-(N : ℤ)) N,
      AddCircle.fourierCoeff f m * AddCircle.fourier (T := 1) m x - f x) p
        AddCircle.haarAddCircle) atTop (𝓝 0) := by
  sorry

/-! ## Layer 2: Hilbert transform pairs on the line -/

/-! ### 2.1 Elementary pairs -/

/-- **Indicator of an interval** (README §2.1), at every point other than the endpoints, inside the
interval as well as outside. -/
theorem hasHilbertTransformAt_indicator_Icc {a b x : ℝ} (hab : a < b) (ha : x ≠ a) (hb : x ≠ b) :
    HasHilbertTransformAt ((Icc a b).indicator (1 : ℝ → ℝ)) (π⁻¹ * Real.log (|x - a| / |x - b|))
      x := by
  sorry

/-- **The sinc pair** (README §2.1): `H [sin (π t) / (π t)] (x) = (1 - cos (π x)) / (π x)`, with
the value `0` at `x = 0`. -/
theorem hasHilbertTransformAt_sinc (x : ℝ) :
    HasHilbertTransformAt (fun t => Real.sinc (π * t))
      (if x = 0 then 0 else (1 - Real.cos (π * x)) / (π * x)) x := by
  sorry

/-- **The trigonometric pairs** (README §2.1), as limits of the doubly truncated integrals:
`H cos (a ·) = sin (a ·)`, `H sin (a ·) = -cos (a ·)` and `H e^{i a ·} = -i e^{i a ·}`,
for `a > 0`. -/
theorem tendsto_truncatedH_trig {a : ℝ} (ha : 0 < a) (x : ℝ) :
    Tendsto (fun r => truncatedH r (fun t => Real.cos (a * t)) x) truncationLimit
        (𝓝 (Real.sin (a * x))) ∧
      Tendsto (fun r => truncatedH r (fun t => Real.sin (a * t)) x) truncationLimit
        (𝓝 (-Real.cos (a * x))) ∧
      Tendsto (fun r => truncatedH r (fun t : ℝ => cexp (a * t * I)) x) truncationLimit
        (𝓝 (-I * cexp (a * x * I))) := by
  sorry

/-! ### 2.2 Special-function pairs -/

/-- **The Gaussian and Dawson's integral** (README §2.2):
`H [e^{-a t²}] (x) = (2 / √π) F (√a x)`. -/
theorem hasHilbertTransformAt_exp_neg_mul_sq {a : ℝ} (ha : 0 < a) (x : ℝ) :
    HasHilbertTransformAt (fun t : ℝ => (Real.exp (-a * t ^ 2) : ℂ))
      ((2 / Real.sqrt π : ℝ) * TauCeti.dawson ((Real.sqrt a * x : ℝ) : ℂ)) x := by
  sorry

/-- **Bessel to Struve** (README §2.2): for `Re ν > -1/2`,
`H [|t|^{-ν} J_ν (a |t|)] (x) = sign x |x|^{-ν} 𝐇_ν (a |x|)`, `x ≠ 0`. -/
theorem hasHilbertTransformAt_rpow_neg_besselJ {ν : ℂ} (hν : -1 / 2 < ν.re) {a : ℝ} (ha : 0 < a)
    {x : ℝ} (hx : x ≠ 0) :
    HasHilbertTransformAt (fun t : ℝ => ((|t| : ℝ) : ℂ) ^ (-ν) * besselJ ν (a * |t|))
      (Real.sign x * ((|x| : ℝ) : ℂ) ^ (-ν) * struveH ν (a * |x|)) x := by
  sorry

/-- **Struve to Bessel** (README §2.2): `H [𝐇₀ (a t)] (x) = -J₀ (a x)` at every point. -/
theorem hasHilbertTransformAt_struveH_zero {a : ℝ} (ha : 0 < a) (x : ℝ) :
    HasHilbertTransformAt (fun t : ℝ => struveH 0 (a * t)) (-besselJ 0 (a * x)) x := by
  sorry

/-- **The pairs with `Y_ν`** (README §2.2): for `-1/2 < Re ν < 1/2` and `x ≠ 0`,
`H [|t|^ν Y_ν (a |t|)] (x) = -sign x |x|^ν J_ν (a |x|)` and
`H [sign t |t|^ν J_ν (a |t|)] (x) = |x|^ν Y_ν (a |x|)`. -/
theorem hasHilbertTransformAt_rpow_besselY {ν : ℂ} (hν : -1 / 2 < ν.re) (hν' : ν.re < 1 / 2)
    {a : ℝ} (ha : 0 < a) {x : ℝ} (hx : x ≠ 0) :
    HasHilbertTransformAt (fun t : ℝ => ((|t| : ℝ) : ℂ) ^ ν * besselY ν (a * |t|))
        (-Real.sign x * ((|x| : ℝ) : ℂ) ^ ν * besselJ ν (a * |x|)) x ∧
      HasHilbertTransformAt (fun t : ℝ => Real.sign t * ((|t| : ℝ) : ℂ) ^ ν * besselJ ν (a * |t|))
        (((|x| : ℝ) : ℂ) ^ ν * besselY ν (a * |x|)) x := by
  sorry

/-- **The one-sided exponential** (README §2.2): `H [e^{-a t} 1_{t ≥ 0}] (x)` is
`π⁻¹ e^{-a x} Ei (a x)` for `x > 0` and `-π⁻¹ e^{a |x|} E₁ (a |x|)` for `x < 0`. -/
theorem hasHilbertTransformAt_indicator_exp_neg {a : ℝ} (ha : 0 < a) :
    (∀ x : ℝ, 0 < x → HasHilbertTransformAt ((Ici (0 : ℝ)).indicator fun t => Real.exp (-a * t))
      (π⁻¹ * Real.exp (-a * x) * expIntegralEi (a * x)) x) ∧
    (∀ x : ℝ, x < 0 → HasHilbertTransformAt ((Ici (0 : ℝ)).indicator fun t => Real.exp (-a * t))
      (-π⁻¹ * Real.exp (a * |x|) * (expIntegralE 1 ((a * |x| : ℝ) : ℂ)).re) x) := by
  sorry

/-- **The one-sided reciprocal** (README §2.2): `H [1_{t ≥ 0} / (1 + t)] (x) = log x / (π (1 + x))`
for `x > 0`. -/
theorem hasHilbertTransformAt_indicator_inv_one_add {x : ℝ} (hx : 0 < x) :
    HasHilbertTransformAt ((Ici (0 : ℝ)).indicator fun t => (1 + t)⁻¹)
      (Real.log x / (π * (1 + x))) x := by
  sorry

/-! ## Layer 3: the finite Hilbert transform -/

/-! ### 3.1 Definition and the cosine form -/

/-- **The finite Hilbert transform** `𝒯 f (x) = π⁻¹ p.v. ∫_{-1}^{1} f (y) / (x - y) dy`, the Hilbert
transform of the restriction of `f` to `(-1, 1)` (King (11.2), p. 521). Values outside `(-1, 1)`
are those of `H` and are not used; value statements use `HasHilbertTransformAt` for the
indicator. -/
def finiteHilbertTransform (f : ℝ → E) : ℝ → E :=
  hilbertTransform ((Ioo (-1 : ℝ) 1).indicator f)

/-- **The cosine form** (README §3.1): with `F (φ) = f (cos 2πφ) |sin 2πφ|` on the circle,
`sin (2πθ) · 𝒯 f (cos 2πθ) = -F̃ (θ)` for almost every `θ ∈ (0, 1/2)`. -/
theorem finiteHilbertTransform_cos_ae_eq {f : ℝ → ℝ} (hf : IntegrableOn f (Ioo (-1) 1)) :
    ∀ᵐ θ ∂(volume.restrict (Ioo (0 : ℝ) (1 / 2))),
      Real.sin (2 * π * θ) * finiteHilbertTransform f (Real.cos (2 * π * θ)) =
        -circleConjugate (fun φ : AddCircle (1 : ℝ) =>
          f (AddCircle.fourier (T := 1) 1 φ).re * |(AddCircle.fourier (T := 1) 1 φ).im|)
          (θ : AddCircle (1 : ℝ)) := by
  sorry

/-! ### 3.2 Chebyshev and Legendre polynomials -/

/-- **The Chebyshev weight relation** (README §3.2): for `n ≥ 0` and `-1 < x < 1`,
`𝒯 [T_n (y) / √(1 - y²)] (x) = -U_{n-1} (x)`, with `U_{-1} = 0`. -/
theorem hasHilbertTransformAt_chebyshevT_div_sqrt (n : ℕ) {x : ℝ} (hx : x ∈ Ioo (-1 : ℝ) 1) :
    HasHilbertTransformAt ((Ioo (-1 : ℝ) 1).indicator fun y =>
        (Chebyshev.T ℝ n).eval y / √(1 - y ^ 2))
      (-(Chebyshev.U ℝ ((n : ℤ) - 1)).eval x) x := by
  sorry

/-- **The second Chebyshev relation** (README §3.2): for `n ≥ 1` and `-1 < x < 1`,
`𝒯 [√(1 - y²) U_{n-1} (y)] (x) = T_n (x)`. -/
theorem hasHilbertTransformAt_sqrt_mul_chebyshevU {n : ℕ} (hn : 1 ≤ n) {x : ℝ}
    (hx : x ∈ Ioo (-1 : ℝ) 1) :
    HasHilbertTransformAt ((Ioo (-1 : ℝ) 1).indicator fun y =>
        √(1 - y ^ 2) * (Chebyshev.U ℝ ((n : ℤ) - 1)).eval y)
      ((Chebyshev.T ℝ n).eval x) x := by
  sorry

/-- **Neumann's formula on the cut** (README §3.2): for a polynomial `p` of degree at most `k`,
`𝒯 [p P_k] = (2 / π) p 𝖰_k` on `(-1, 1)`, with
`𝖰_k (x) = ½ P_k (x) log ((1 + x) / (1 - x)) - ∑_{j=1}^{k} P_{j-1} (x) P_{k-j} (x) / j`. The
Legendre polynomial is `P_n (y) = shiftedLegendre n ((1 - y) / 2)`. -/
theorem hasHilbertTransformAt_mul_legendre (k : ℕ) {p : ℝ[X]} (hp : p.natDegree ≤ k) {x : ℝ}
    (hx : x ∈ Ioo (-1 : ℝ) 1) :
    HasHilbertTransformAt ((Ioo (-1 : ℝ) 1).indicator fun t =>
        p.eval t * ((shiftedLegendre k).map (Int.castRingHom ℝ)).eval ((1 - t) / 2))
      (2 / π * p.eval x *
        (1 / 2 * ((shiftedLegendre k).map (Int.castRingHom ℝ)).eval ((1 - x) / 2) *
            Real.log ((1 + x) / (1 - x)) -
          ∑ j ∈ Finset.Icc 1 k,
            ((shiftedLegendre (j - 1)).map (Int.castRingHom ℝ)).eval ((1 - x) / 2) *
              ((shiftedLegendre (k - j)).map (Int.castRingHom ℝ)).eval ((1 - x) / 2) / j)) x := by
  sorry

/-! ## Layer 4: the airfoil equation -/

/-! ### 4.1 Tricomi's inversion -/

/-- **The airfoil solution formula** `f (x) = C / √(1 - x²) - 𝒯 [√(1 - s²) g] (x) / √(1 - x²)`
(King (11.63), p. 531). Outside `(-1, 1)` the square root vanishes and the value is the junk value
`0`; only values on `(-1, 1)` are used. -/
def airfoilSolution (C : ℝ) (g : ℝ → ℝ) (x : ℝ) : ℝ :=
  C / √(1 - x ^ 2) - finiteHilbertTransform (fun s => √(1 - s ^ 2) * g s) x / √(1 - x ^ 2)

/-- **Integrability of the airfoil solution** (README §4.1): for `g ∈ L^q (-1, 1)`, `q > 4/3`, the
solution lies in `Lᵖ (-1, 1)` for every `1 < p < 4/3`, and the solution with `C = 0` obeys a bound
`‖airfoilSolution 0 h‖_p ≤ K ‖h‖_q` uniform in `h ∈ L^q`. -/
theorem memLp_airfoilSolution {q : ℝ≥0∞} (hq : 4 / 3 < q) {g : ℝ → ℝ}
    (hg : MemLp g q (volume.restrict (Ioo (-1) 1))) (C : ℝ) {p : ℝ≥0∞} (hp : 1 < p)
    (hp' : p < 4 / 3) :
    MemLp (airfoilSolution C g) p (volume.restrict (Ioo (-1) 1)) ∧
      ∃ K : ℝ≥0∞, K ≠ ∞ ∧ ∀ h : ℝ → ℝ, MemLp h q (volume.restrict (Ioo (-1) 1)) →
        eLpNorm (airfoilSolution 0 h) p (volume.restrict (Ioo (-1) 1)) ≤
          K * eLpNorm h q (volume.restrict (Ioo (-1) 1)) := by
  sorry

/-- **The airfoil solution solves the airfoil equation** (README §4.1): `𝒯 f = g` almost everywhere
on `(-1, 1)`, for every `C`. -/
theorem finiteHilbertTransform_airfoilSolution {q : ℝ≥0∞} (hq : 4 / 3 < q) {g : ℝ → ℝ}
    (hg : MemLp g q (volume.restrict (Ioo (-1) 1))) (C : ℝ) :
    finiteHilbertTransform (airfoilSolution C g) =ᵐ[volume.restrict (Ioo (-1) 1)] g := by
  sorry

/-- **Every `Lᵖ` solution, `p > 1`, is an airfoil solution** (README §4.1), with
`C = π⁻¹ ∫_{-1}^{1} f`. -/
theorem eq_airfoilSolution_of_finiteHilbertTransform_eq {p : ℝ≥0∞} (hp : 1 < p) {f g : ℝ → ℝ}
    (hf : MemLp f p (volume.restrict (Ioo (-1) 1)))
    (hfg : finiteHilbertTransform f =ᵐ[volume.restrict (Ioo (-1) 1)] g) :
    f =ᵐ[volume.restrict (Ioo (-1) 1)] airfoilSolution (π⁻¹ * ∫ x in (-1)..1, f x) g := by
  sorry

/-- **Solutions in `Lᵖ`, `p > 2`** (README §4.1): the compatibility condition
`∫_{-1}^{1} g (y) / √(1 - y²) dy = 0` holds, and `f = -√(1 - x²) 𝒯 [g / √(1 - y²)]`. -/
theorem integral_div_sqrt_eq_zero_of_finiteHilbertTransform_eq {p : ℝ≥0∞} (hp : 2 < p)
    {f g : ℝ → ℝ} (hf : MemLp f p (volume.restrict (Ioo (-1) 1)))
    (hfg : finiteHilbertTransform f =ᵐ[volume.restrict (Ioo (-1) 1)] g) :
    ∫ y in Ioo (-1 : ℝ) 1, g y / √(1 - y ^ 2) = 0 ∧
      f =ᵐ[volume.restrict (Ioo (-1) 1)]
        fun x => -(√(1 - x ^ 2) * finiteHilbertTransform (fun y => g y / √(1 - y ^ 2)) x) := by
  sorry

/-! ### 4.2 The Kutta forms -/

/-- **The Kutta form** `C / √(1 - x²) - √((1 + x) / (1 - x)) 𝒯 [√((1 - y) / (1 + y)) g] (x)`
(King (11.94), p. 536). Only values on `(-1, 1)` are used. -/
def kuttaSolution (C : ℝ) (g : ℝ → ℝ) (x : ℝ) : ℝ :=
  C / √(1 - x ^ 2) -
    √((1 + x) / (1 - x)) * finiteHilbertTransform (fun y => √((1 - y) / (1 + y)) * g y) x

/-- **The Kutta form describes the same family** (README §4.2): for `g ∈ L^q`, `q > 2`, the airfoil
solution with constant `C` is the Kutta form with constant
`C + π⁻¹ ∫ √((1 - y) / (1 + y)) g (y) dy`. -/
theorem airfoilSolution_ae_eq_kuttaSolution {q : ℝ≥0∞} (hq : 2 < q) {g : ℝ → ℝ}
    (hg : MemLp g q (volume.restrict (Ioo (-1) 1))) (C : ℝ) :
    airfoilSolution C g =ᵐ[volume.restrict (Ioo (-1) 1)]
      kuttaSolution (C + π⁻¹ * ∫ y in Ioo (-1 : ℝ) 1, √((1 - y) / (1 + y)) * g y) g := by
  sorry

/-- **The Kutta condition** (README §4.2): for `g` Hölder continuous on `[-1, 1]`, the Kutta form
with constant `0` tends to `0` at the end `-1`. -/
theorem tendsto_kuttaSolution_zero {g : ℝ → ℝ} {K r : ℝ≥0} (hr : 0 < r)
    (hg : HolderOnWith K r g (Icc (-1) 1)) :
    Tendsto (kuttaSolution 0 g) (𝓝[>] (-1)) (𝓝 0) := by
  sorry

-- Library names cited in the README.

#check @AddCircle.haarAddCircle
#check @AddCircle.fourier
#check @AddCircle.fourierCoeff
#check @AddCircle.toCircle
#check @herglotzRieszKernel
#check @HolderOnWith
#check @Real.sinc
#check @Polynomial.Chebyshev.T
#check @Polynomial.Chebyshev.U
#check @Polynomial.shiftedLegendre
#check @TauCeti.dawson
#check @Complex.besselJ
#check @Complex.besselY
#check @Complex.struveH
#check @Complex.expIntegralE

end TauCetiRoadmap.ConjugateFunctionAndFiniteHilbertTransform
