import Mathlib
import TauCeti.Analysis.SpecialFunctions.Bessel.PositiveAxisK

/-!
# Integral Transforms: The Kontorovich–Lebedev Transform

This file is not the roadmap. The roadmap is `README.md`; this file states, with `sorry` proofs,
the headlines of the README that carry a Lean name, so that the statements are checked by Lean.
It is not an exhaustive acceptance test: the README's prose headlines are targets of the same
standing.

Headline theorems:
- Layer 1: `besselKIndex_eq_integral_shift`, `abs_besselKIndex_le_exp`.
- Layer 2: `integrableOn_kontorovichLebedev_integrand`, `norm_kontorovichLebedev_le`,
  `contDiff_kontorovichLebedev`.
- Layer 3: `integral_cos_mul_besselKIndex`, `integral_mul_sinh_mul_besselKIndex`,
  `besselKIndex_mul_besselKIndex_eq_integral`, `integral_besselKIndex_mul_besselKIndex_mul_cosh`,
  `integral_mul_sinh_mul_besselKIndex_mul_besselKIndex`,
  `integral_exp_neg_mul_cos_mul_besselKIndex`, `integral_exp_neg_mul_cosh_mul_besselKIndex`,
  `kontorovichLebedev_eq_integral_cos_laplace`.
- Layer 4: `kontorovichLebedev_eq_mellinInv`.
- Layer 5: `tendsto_kontorovichLebedev_inversion`,
  `kontorovichLebedevRegularizedInverse_kontorovichLebedev_eq`,
  `tendsto_kontorovichLebedevRegularizedInverse`.
- Layer 6: `exists_kontorovichLebedev_linearIsometryEquiv`.
- Layer 7: `kontorovichLebedev_modifiedBesselOperator`.
- Layer 8: `integrableOn_lebedevSkalskayaRe_integrand`,
  `lebedevSkalskayaRegularizedInverse_lebedevSkalskayaRe_eq`,
  `tendsto_lebedevSkalskayaRegularizedInverse`.

Owned definitions: `besselKIndex`, `powerMeasure`, `kontorovichLebedev`,
`kontorovichLebedevRegularizedInverse`, `kontorovichLebedevWeight`, `lebedevSkalskayaRe`,
`lebedevSkalskayaRegularizedInverse`.

The kernel is built on Tau Ceti's `Complex.positiveAxisBesselK`; no definition is copied from
another roadmap.

Tau Ceti theorems used in the README's proof routes, cited there by module path and not imported
here: `TauCeti.differentiableOn_of_hasLaplace_re_gt` (Laplace holomorphy, routes of 3.3 and 6.1),
`TauCeti.integral_mul_comp_mul_eq_mellinInv` (Mellin–Parseval, route of 4.1), and van der
Corput's estimates `TauCeti.norm_integral_mul_cexp_le_of_le_abs_deriv` and
`TauCeti.norm_integral_mul_cexp_le_of_le_abs_iteratedDerivWithin` (route of 5.1), and Minkowski's
integral inequality `TauCeti.lintegral_Lp_lintegral_le` (routes of 5.2 and 8.1).

Prose headlines of the README, without a Lean name because each is a one-step corollary of a
stated theorem or of a supplier: realness, the cosine form, evenness and the modified Bessel
equation of the kernel (1.1, Tau Ceti's `Complex.positiveAxisBesselK_eq_integral_cosh`,
`Complex.positiveAxisBesselK_neg` and `Complex.positiveAxisBesselK_ode` at `ν = iτ`); the bound
`|K_{iτ}(x)| ≤ K_0(x)` (1.2, the case `δ = 0`); continuity under the `K_0` condition and
integrability of the transform (2.1, dominated convergence and the decay bound); the two
complex-shift formulas, the sine integral with weight `τ` and the plane-wave expansion (3.1, real
and imaginary parts, differentiation in `a`, the case `w = iφ`); the case
`α = 0` of the Macdonald integral (3.2); the Laplace pair at `τ = 0` and at `θ = 0` (3.3,
continuity); the Mellin form on `L_{ν,2}` (4.1, the `L²` Mellin transform); uniqueness (5.2, the
almost-everywhere limit); the Parseval relation, the convergence of the truncations, the pointwise
Parseval relation and Sneddon's form (6.1, polarization, continuity, Fubini and a substitution);
the representations and bounds of `Re K_{1/2+iτ}` and `Im K_{1/2+iτ}` and the transform with kernel
`Im K_{1/2+iτ}` (Layer 8, Tau Ceti's cosh form and norm bound, and the proofs of the `Re`
statements). The bullets marked consumed in the README are not targets.
-/

noncomputable section

namespace TauCetiRoadmap.KontorovichLebedevTransform

open MeasureTheory Filter Topology Set Complex
open scoped Real ENNReal ContDiff

/-! ## Mathlib and Tau Ceti suppliers named in the README -/

#check @mellin
#check @mellinInv
#check @MellinConvergent
#check @BoundedVariationOn
#check @LinearIsometryEquiv.inner_map_map
#check @Complex.integral_boundary_rect_eq_zero_of_differentiableOn
#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le
#check @Complex.positiveAxisBesselK
#check @Complex.positiveAxisBesselK_eq_integral
#check @Complex.positiveAxisBesselK_eq_integral_cosh
#check @Complex.positiveAxisBesselK_neg
#check @Complex.positiveAxisBesselK_ode
#check @Complex.positiveAxisBesselK_of_nonpos
#check @Complex.norm_positiveAxisBesselK_le
#check @Complex.re_positiveAxisBesselK_ofReal_pos
#check @Complex.hasMellin_integral_cpow_mul_exp_neg_add_div_Ioi

/-! ## Layer 1: the kernel -/

/-- README 1.1. The **Macdonald function of imaginary order** `K_{iτ}(x)`, as the real part of Tau
Ceti's `K_ν(x)` at `ν = iτ`; `K_{iτ}(x)` is real for `x > 0` (README 1.1), and the value is `0` for
`x ≤ 0`. -/
def besselKIndex (τ x : ℝ) : ℝ := (positiveAxisBesselK (τ * I) x).re

/-- README 1.2. **The shifted contour**: for `x > 0`, real `τ` and `0 ≤ δ < π/2`, the integrand
below is integrable and `K_{iτ}(x) = ½ ∫_ℝ exp(−x cosh(u + iδ) + iτ(u + iδ)) du` (Yakubovich
(1.99), p. 15). -/
theorem besselKIndex_eq_integral_shift {x : ℝ} (hx : 0 < x) (τ : ℝ) {δ : ℝ} (hδ₀ : 0 ≤ δ)
    (hδ : δ < π / 2) :
    Integrable (fun u : ℝ => cexp (-(x * Complex.cosh (u + δ * I)) + τ * I * (u + δ * I))) ∧
      (besselKIndex τ x : ℂ) =
        1 / 2 * ∫ u : ℝ, cexp (-(x * Complex.cosh (u + δ * I)) + τ * I * (u + δ * I)) := by
  sorry

/-- README 1.2. **Exponential decay in the index**: for `x > 0`, real `τ` and `0 ≤ δ < π/2`,
`|K_{iτ}(x)| ≤ e^{−δ|τ|} K_0(x cos δ)` (Yakubovich (1.100), p. 15). -/
theorem abs_besselKIndex_le_exp {x : ℝ} (hx : 0 < x) (τ : ℝ) {δ : ℝ} (hδ₀ : 0 ≤ δ)
    (hδ : δ < π / 2) :
    |besselKIndex τ x| ≤ Real.exp (-(δ * |τ|)) * besselKIndex 0 (x * Real.cos δ) := by
  sorry

/-! ## Layer 2: the transform on `L_{ν,p}` -/

/-- README 2.1. The measure `x^c dx` on `(0, ∞)`. The space `L_{ν,p}` of the README (Yakubovich
(1.19), p. 5) is `MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))`, and
`L²((0, ∞), x dx)` is `Lp ℂ 2 (powerMeasure 1)`. -/
def powerMeasure (c : ℝ) : Measure ℝ :=
  (volume.restrict (Ioi 0)).withDensity fun x => ENNReal.ofReal (x ^ c)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- README 2.1. The **Kontorovich–Lebedev transform** `𝓚f(τ) = ∫₀^∞ K_{iτ}(x) f(x) dx`
(Yakubovich (2.1), p. 40). The Bochner integral is `0` where the integrand is not integrable. -/
def kontorovichLebedev (f : ℝ → E) (τ : ℝ) : E :=
  ∫ x in Ioi (0 : ℝ), besselKIndex τ x • f x

/-- README 2.1. **Absolute convergence on `L_{ν,p}`**: for `ν < 1`, `1 ≤ p` and `f ∈ L_{ν,p}`, the
integrand of `𝓚f(τ)` is integrable for every real `τ` (Yakubovich, Lemma 2.1, p. 40). -/
theorem integrableOn_kontorovichLebedev_integrand {ν p : ℝ} (hν : ν < 1) (hp : 1 ≤ p)
    {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))) (τ : ℝ) :
    IntegrableOn (fun x => besselKIndex τ x • f x) (Ioi 0) := by
  sorry

/-- README 2.1. **Exponential decay of the transform**: for `ν < 1`, `1 ≤ p` and `0 ≤ δ < π/2`
there is `C` such that for `f ∈ L_{ν,p}` the function `K_0(y cos δ) ‖f(y)‖` is integrable, its
integral is at most `C ‖f‖_{ν,p}`, and `‖𝓚f(τ)‖ ≤ e^{−δ|τ|} ∫₀^∞ K_0(y cos δ) ‖f(y)‖ dy`
(Yakubovich, Lemma 2.3 and (2.11), pp. 41–42). -/
theorem norm_kontorovichLebedev_le [CompleteSpace E] {ν p : ℝ} (hν : ν < 1) (hp : 1 ≤ p) {δ : ℝ}
    (hδ₀ : 0 ≤ δ) (hδ : δ < π / 2) :
    ∃ C, ∀ f : ℝ → E, MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1)) →
      IntegrableOn (fun y => besselKIndex 0 (y * Real.cos δ) * ‖f y‖) (Ioi 0) ∧
      (∫ y in Ioi (0 : ℝ), besselKIndex 0 (y * Real.cos δ) * ‖f y‖) ≤
        C * (eLpNorm f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))).toReal ∧
      ∀ τ, ‖kontorovichLebedev f τ‖ ≤
        Real.exp (-(δ * |τ|)) * ∫ y in Ioi (0 : ℝ), besselKIndex 0 (y * Real.cos δ) * ‖f y‖ := by
  sorry

/-- README 2.1. **Smoothness**: for `ν < 1`, `1 ≤ p` and `f ∈ L_{ν,p}`, `𝓚f` is `C^∞` on `ℝ`
(Yakubovich, Lemma 2.2, p. 41). -/
theorem contDiff_kontorovichLebedev [CompleteSpace E] {ν p : ℝ} (hν : ν < 1) (hp : 1 ≤ p)
    {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))) :
    ContDiff ℝ ∞ (kontorovichLebedev f) := by
  sorry

/-! ## Layer 3: index integrals and exact pairs -/

/-- README 3.1. **The cosine index integral in the strip**: for `x > 0` and complex `w` with
`|Im w| < π/2`, `∫₀^∞ cos(wτ) K_{iτ}(x) dτ = (π/2) e^{−x cosh w}`. For real `w` this is Sneddon
(6-1-10), p. 355, and Oberhettinger, Chapter V, entry 6, p. 244; its real and imaginary parts at
`w = a + ib` are Sneddon (6-1-25), p. 356, and (6-1-26), p. 357, and Oberhettinger entries 8–9,
p. 244, which print no range for `b`. -/
theorem integral_cos_mul_besselKIndex {x : ℝ} (hx : 0 < x) {w : ℂ} (hw : |w.im| < π / 2) :
    ∫ τ in Ioi (0 : ℝ), Complex.cos (w * τ) * besselKIndex τ x =
      π / 2 * cexp (-(x * Complex.cosh w)) := by
  sorry

/-- README 3.1. **Lebedev's expansion**: for `x > 0` and `|θ| < π/2`,
`∫₀^∞ τ sinh(θτ) K_{iτ}(x) dτ = (π sin θ/2) x e^{−x cos θ}` (Lebedev (5.14.16), p. 131, multiplied
by `√x`; Lebedev prints no range for the angle). -/
theorem integral_mul_sinh_mul_besselKIndex {x θ : ℝ} (hx : 0 < x) (hθ : |θ| < π / 2) :
    ∫ τ in Ioi (0 : ℝ), τ * Real.sinh (θ * τ) * besselKIndex τ x =
      π * Real.sin θ / 2 * x * Real.exp (-(x * Real.cos θ)) := by
  sorry

/-- README 3.2. **The product formula**: for `x, y > 0` and real `τ`,
`K_{iτ}(x) K_{iτ}(y) = ∫₀^∞ K_0((x² + y² + 2xy cosh ξ)^{1/2}) cos(ξτ) dξ` (Sneddon (6-1-33),
p. 358). -/
theorem besselKIndex_mul_besselKIndex_eq_integral {x y : ℝ} (hx : 0 < x) (hy : 0 < y)
    (τ : ℝ) :
    besselKIndex τ x * besselKIndex τ y = ∫ ξ in Ioi (0 : ℝ),
      besselKIndex 0 (Real.sqrt (x ^ 2 + y ^ 2 + 2 * x * y * Real.cosh ξ)) *
        Real.cos (ξ * τ) := by
  sorry

/-- README 3.2. **Macdonald's index integral**: for `x, y > 0` and `|α| < π`, the integrand is
integrable and `∫₀^∞ K_{iτ}(x) K_{iτ}(y) cosh(ατ) dτ = (π/2) K_0(R)`,
`R = (x² + y² + 2xy cos α)^{1/2}` (Sneddon (6-1-31), p. 358). -/
theorem integral_besselKIndex_mul_besselKIndex_mul_cosh {x y α : ℝ} (hx : 0 < x)
    (hy : 0 < y) (hα : |α| < π) :
    IntegrableOn (fun τ => besselKIndex τ x * besselKIndex τ y * Real.cosh (α * τ)) (Ioi 0) ∧
    ∫ τ in Ioi (0 : ℝ), besselKIndex τ x * besselKIndex τ y * Real.cosh (α * τ) =
      π / 2 * besselKIndex 0 (Real.sqrt (x ^ 2 + y ^ 2 + 2 * x * y * Real.cos α)) := by
  sorry

/-- README 3.2. **Macdonald's index integral with weight `τ sinh(ατ)`**: for `x, y > 0` and
`|α| < π`, `∫₀^∞ τ sinh(ατ) K_{iτ}(x) K_{iτ}(y) dτ = (π x y sin α/2) K_1(R)/R`,
`R = (x² + y² + 2xy cos α)^{1/2}` (Sneddon (6-1-32), p. 358; Yakubovich (2.17), p. 43). -/
theorem integral_mul_sinh_mul_besselKIndex_mul_besselKIndex {x y α : ℝ} (hx : 0 < x)
    (hy : 0 < y) (hα : |α| < π) :
    ∫ τ in Ioi (0 : ℝ), τ * Real.sinh (α * τ) * besselKIndex τ x * besselKIndex τ y =
      π * x * y * Real.sin α / 2 *
        ((positiveAxisBesselK 1 (Real.sqrt (x ^ 2 + y ^ 2 + 2 * x * y * Real.cos α))).re /
          Real.sqrt (x ^ 2 + y ^ 2 + 2 * x * y * Real.cos α)) := by
  sorry

/-- README 3.3. **The Laplace transform of the kernel, trigonometric case**: for `0 < |θ| < π` and
`τ ≠ 0`, `∫₀^∞ e^{−x cos θ} K_{iτ}(x) dx = π sinh(θτ)/(sin θ sinh(πτ))`. An adaptation, with the
proof route of README 3.3: Tonelli, the cosine form and the ratio pair. -/
theorem integral_exp_neg_mul_cos_mul_besselKIndex {θ : ℝ} (hθ₀ : θ ≠ 0) (hθ : |θ| < π)
    {τ : ℝ} (hτ : τ ≠ 0) :
    ∫ x in Ioi (0 : ℝ), Real.exp (-(x * Real.cos θ)) * besselKIndex τ x =
      π * Real.sinh (θ * τ) / (Real.sin θ * Real.sinh (π * τ)) := by
  sorry

/-- README 3.3. **The Laplace transform of the kernel, hyperbolic case**: for `α ≠ 0` and `τ ≠ 0`,
`∫₀^∞ e^{−x cosh α} K_{iτ}(x) dx = π sin(ατ)/(sinh α sinh(πτ))` (Sneddon (6-1-34), p. 359). -/
theorem integral_exp_neg_mul_cosh_mul_besselKIndex {α : ℝ} (hα : α ≠ 0) {τ : ℝ}
    (hτ : τ ≠ 0) :
    ∫ x in Ioi (0 : ℝ), Real.exp (-(x * Real.cosh α)) * besselKIndex τ x =
      π * Real.sin (α * τ) / (Real.sinh α * Real.sinh (π * τ)) := by
  sorry

/-- README 3.3. **Composition with the Laplace transform**: for `ν < 1`, `1 ≤ p`, `f ∈ L_{ν,p}`
and real `τ`, the Laplace integrals `(𝓛f)(cosh u) = ∫₀^∞ e^{−x cosh u} f(x) dx` converge
absolutely, `u ↦ cos(τu) (𝓛f)(cosh u)` is integrable on `(0, ∞)`, and
`𝓚f(τ) = ∫₀^∞ cos(τu) (𝓛f)(cosh u) du` (Yakubovich (2.77)–(2.78), p. 54). -/
theorem kontorovichLebedev_eq_integral_cos_laplace {ν p : ℝ} (hν : ν < 1) (hp : 1 ≤ p)
    {f : ℝ → ℂ} (hf : MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))) (τ : ℝ) :
    (∀ u : ℝ, IntegrableOn (fun x => (Real.exp (-(Real.cosh u * x)) : ℂ) * f x) (Ioi 0)) ∧
    IntegrableOn (fun u => (Real.cos (τ * u) : ℂ) *
      ∫ x in Ioi (0 : ℝ), (Real.exp (-(Real.cosh u * x)) : ℂ) * f x) (Ioi 0) ∧
    kontorovichLebedev f τ = ∫ u in Ioi (0 : ℝ), (Real.cos (τ * u) : ℂ) *
      ∫ x in Ioi (0 : ℝ), (Real.exp (-(Real.cosh u * x)) : ℂ) * f x := by
  sorry

/-! ## Layer 4: the Mellin form -/

/-- README 4.1. **The Mellin–Barnes form**: for `ν < 1` and `f ∈ L_{ν,1}` (`MellinConvergent f ν`),
the integrand on the line `Re s = ν` is integrable and
`𝓚f(τ) = (2πi)⁻¹ ∫_{ν−i∞}^{ν+i∞} 2^{−1−s} Γ((1−s+iτ)/2) Γ((1−s−iτ)/2) 𝓜f(s) ds`, written with
Mathlib's `mellinInv` at the point `1`. The formula is Yakubovich (2.125)–(2.127), p. 63, whose
Theorem 2.7 covers `1 < p ≤ 2`; the case `p = 1` is an adaptation, with the proof route of
README 4.1. -/
theorem kontorovichLebedev_eq_mellinInv {ν : ℝ} (hν : ν < 1) {f : ℝ → ℂ}
    (hf : MellinConvergent f ν) (τ : ℝ) :
    Integrable (fun t : ℝ => (2 : ℂ) ^ (-1 - (ν + t * I)) *
      Gamma ((1 - (ν + t * I) + τ * I) / 2) * Gamma ((1 - (ν + t * I) - τ * I) / 2) *
        mellin f (ν + t * I)) ∧
    kontorovichLebedev f τ = mellinInv ν (fun s => (2 : ℂ) ^ (-1 - s) *
      Gamma ((1 - s + τ * I) / 2) * Gamma ((1 - s - τ * I) / 2) * mellin f s) 1 := by
  sorry

/-! ## Layer 5: inversion -/

/-- README 5.1. **Lebedev's inversion theorem**: let `φ` be piecewise continuous and of bounded
variation on every compact interval of `(0, ∞)`, integrable against `log(1/x)` on `(0, 1/2]` and
against `x^{1/2}` on `(1/2, ∞)`. Then at every `x > 0`, with the one-sided limits `φ(x−)`,
`φ(x+)`, `(2/(π² x)) ∫₀^T τ sinh(πτ) K_{iτ}(x) 𝓚φ(τ) dτ → ½[φ(x−) + φ(x+)]` as `T → ∞` (Lebedev
(5.14.14)–(5.14.15) and footnote 35, p. 131, with `f(x) = x^{1/2} φ(x)`). The hypotheses `hm`,
`hp` only name the one-sided limits, which exist by `hbv`. -/
theorem tendsto_kontorovichLebedev_inversion {φ : ℝ → ℂ}
    (h₀ : IntegrableOn (fun x => Real.log (1 / x) * φ x) (Ioc 0 (1 / 2)))
    (h₁ : IntegrableOn (fun x => Real.sqrt x * φ x) (Ioi (1 / 2)))
    (hbv : ∀ a b : ℝ, 0 < a → BoundedVariationOn φ (Icc a b))
    (hpc : ∀ a b : ℝ, 0 < a → {y ∈ Icc a b | ¬ ContinuousAt φ y}.Finite) {x : ℝ} (hx : 0 < x)
    {φm φp : ℂ} (hm : Tendsto φ (𝓝[<] x) (𝓝 φm)) (hp : Tendsto φ (𝓝[>] x) (𝓝 φp)) :
    Tendsto (fun T => 2 / (π ^ 2 * x) * ∫ τ in (0 : ℝ)..T,
        (τ * Real.sinh (π * τ) * besselKIndex τ x : ℝ) • kontorovichLebedev φ τ)
      atTop (𝓝 ((φm + φp) / 2)) := by
  sorry

/-- README 5.2. The **regularized inverse**
`(I_ε g)(x) = (2/(π² x^{1−ε})) ∫₀^∞ τ sinh((π − ε)τ) K_{iτ}(x) g(τ) dτ` (Yakubovich (2.14),
p. 42), used for `0 < ε < π`. -/
def kontorovichLebedevRegularizedInverse (ε : ℝ) (g : ℝ → E) (x : ℝ) : E :=
  (2 / (π ^ 2 * x ^ (1 - ε)) : ℝ) •
    ∫ τ in Ioi (0 : ℝ), (τ * Real.sinh ((π - ε) * τ) * besselKIndex τ x) • g τ

/-- README 5.2. **The closed form of the regularized inverse**: for `ν < 1`, `1 ≤ p`,
`f ∈ L_{ν,p}`, `0 < ε < π` and `x > 0`,
`(I_ε 𝓚f)(x) = (x^ε sin ε/π) ∫₀^∞ (K_1(R)/R) y f(y) dy`, `R = (x² + y² − 2xy cos ε)^{1/2}`
(Yakubovich, Theorem 2.1, (2.15), p. 42). -/
theorem kontorovichLebedevRegularizedInverse_kontorovichLebedev_eq {ν p : ℝ} (hν : ν < 1)
    (hp : 1 ≤ p) {f : ℝ → ℂ} (hf : MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1)))
    {ε : ℝ} (hε₀ : 0 < ε) (hε : ε < π) {x : ℝ} (hx : 0 < x) :
    kontorovichLebedevRegularizedInverse ε (kontorovichLebedev f) x =
      ((x ^ ε * Real.sin ε / π : ℝ) : ℂ) * ∫ y in Ioi (0 : ℝ),
        ((positiveAxisBesselK 1 (Real.sqrt (x ^ 2 + y ^ 2 - 2 * x * y * Real.cos ε))).re /
          Real.sqrt (x ^ 2 + y ^ 2 - 2 * x * y * Real.cos ε) * y : ℝ) • f y := by
  sorry

/-- README 5.2. **Inversion in `L_{ν,p}`**: for `0 < ν < 1`, `1 ≤ p` and `f ∈ L_{ν,p}`,
`I_ε 𝓚f → f` in `L_{ν,p}` and almost everywhere on `(0, ∞)` as `ε → 0+` (Yakubovich,
Theorem 2.2, (2.18)–(2.19), p. 43). -/
theorem tendsto_kontorovichLebedevRegularizedInverse {ν p : ℝ} (hν₀ : 0 < ν) (hν : ν < 1)
    (hp : 1 ≤ p) {f : ℝ → ℂ} (hf : MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))) :
    Tendsto (fun ε => eLpNorm (fun x => kontorovichLebedevRegularizedInverse ε
        (kontorovichLebedev f) x - f x) (ENNReal.ofReal p) (powerMeasure (ν * p - 1)))
      (𝓝[>] 0) (𝓝 0) ∧
    ∀ᵐ x ∂(volume.restrict (Ioi 0)), Tendsto (fun ε =>
      kontorovichLebedevRegularizedInverse ε (kontorovichLebedev f) x) (𝓝[>] 0) (𝓝 (f x)) := by
  sorry

/-! ## Layer 6: the transform on `L²((0, ∞), x dx)` -/

/-- README 6.1. The **Plancherel measure** `(2/π²) τ sinh(πτ) dτ` on `(0, ∞)`. -/
def kontorovichLebedevWeight : Measure ℝ :=
  (volume.restrict (Ioi 0)).withDensity fun τ =>
    ENNReal.ofReal (2 / π ^ 2 * τ * Real.sinh (π * τ))

/-- README 6.1. **The Plancherel theorem**: there is a linear isometry `T` of `L²((0, ∞), x dx)`
onto `L²((0, ∞), (2/π²) τ sinh(πτ) dτ)` with `T f = 𝓚f` almost everywhere whenever
`∫₀^∞ K_0(x) ‖f(x)‖ dx < ∞`, and whose inverse is the limit in `L²(x dx)` of
`(2/(π² x)) ∫_{(0, N]} τ sinh(πτ) K_{iτ}(x) h(τ) dτ` (Yakubovich, Theorem 2.4, p. 54, with
(2.76), p. 53). -/
theorem exists_kontorovichLebedev_linearIsometryEquiv :
    ∃ T : Lp ℂ 2 (powerMeasure 1) ≃ₗᵢ[ℂ] Lp ℂ 2 kontorovichLebedevWeight,
      (∀ f : Lp ℂ 2 (powerMeasure 1),
        IntegrableOn (fun x => besselKIndex 0 x * ‖(f : ℝ → ℂ) x‖) (Ioi 0) →
          (T f : ℝ → ℂ) =ᵐ[kontorovichLebedevWeight] kontorovichLebedev (f : ℝ → ℂ)) ∧
      ∀ h : Lp ℂ 2 kontorovichLebedevWeight,
        Tendsto (fun N : ℕ => eLpNorm (fun x => (T.symm h : ℝ → ℂ) x -
            ((2 / (π ^ 2 * x) : ℝ) : ℂ) * ∫ τ in Ioc (0 : ℝ) N,
              ((τ * Real.sinh (π * τ) * besselKIndex τ x : ℝ) : ℂ) * (h : ℝ → ℂ) τ)
            2 (powerMeasure 1))
          atTop (𝓝 0) := by
  sorry

/-! ## Layer 7: the modified Bessel operator -/

/-- README 7.1. **The transform of the modified Bessel operator**: let `f` be twice differentiable
on `(0, ∞)`, let `K_{iτ}(x) x⁻¹ f(x)` and `K_{iτ}(x) (x f″(x) + f′(x) − x f(x))` be integrable on
`(0, ∞)`, and let `x [K_{iτ}(x) f′(x) − K_{iτ}′(x) f(x)] → 0` as `x → 0+` and as `x → ∞`. Then
`𝓚[x f″ + f′ − x f](τ) = −τ² 𝓚[x⁻¹ f](τ)`. An adaptation of the formal step of Davies §15.5,
pp. 258–259, with the proof route of README 7.1. -/
theorem kontorovichLebedev_modifiedBesselOperator [CompleteSpace E] {f f' f'' : ℝ → E} {τ : ℝ}
    (hf : ∀ x ∈ Ioi (0 : ℝ), HasDerivAt f (f' x) x)
    (hf' : ∀ x ∈ Ioi (0 : ℝ), HasDerivAt f' (f'' x) x)
    (h₁ : IntegrableOn (fun x => besselKIndex τ x • (x⁻¹ • f x)) (Ioi 0))
    (h₂ : IntegrableOn (fun x => besselKIndex τ x • (x • f'' x + f' x - x • f x)) (Ioi 0))
    (h0 : Tendsto (fun x => x • (besselKIndex τ x • f' x - deriv (besselKIndex τ) x • f x))
      (𝓝[>] 0) (𝓝 0))
    (hinf : Tendsto (fun x => x • (besselKIndex τ x • f' x - deriv (besselKIndex τ) x • f x))
      atTop (𝓝 0)) :
    kontorovichLebedev (fun x => x • f'' x + f' x - x • f x) τ =
      (-τ ^ 2) • kontorovichLebedev (fun x => x⁻¹ • f x) τ := by
  sorry

/-! ## Layer 8: the Lebedev–Skalskaya transform -/

/-- README 8.1. The **Lebedev–Skalskaya transform** `𝓚^{Re} f(τ) = ∫₀^∞ Re K_{1/2+iτ}(x) f(x) dx`
(Yakubovich (6.1), p. 171, at `a = 1/2`; (6.74), p. 182). -/
def lebedevSkalskayaRe (f : ℝ → E) (τ : ℝ) : E :=
  ∫ x in Ioi (0 : ℝ), (positiveAxisBesselK (1 / 2 + τ * I) x).re • f x

/-- README 8.1. **Absolute convergence**: for `ν < 1/2`, `1 ≤ p` and `f ∈ L_{ν,p}`, the integrand
of `𝓚^{Re} f(τ)` is integrable for every real `τ` (Yakubovich, Theorem 6.1, p. 175, at
`a = 1/2`). -/
theorem integrableOn_lebedevSkalskayaRe_integrand {ν p : ℝ} (hν : ν < 1 / 2) (hp : 1 ≤ p)
    {f : ℝ → E} (hf : MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))) (τ : ℝ) :
    IntegrableOn (fun x => (positiveAxisBesselK (1 / 2 + τ * I) x).re • f x) (Ioi 0) := by
  sorry

/-- README 8.1. The **regularized inverse**
`(I^{Re}_ε g)(x) = (4 x^ε/π²) ∫₀^∞ cosh((π − 2ε)τ) Re K_{1/2+iτ}(x) g(τ) dτ` (Yakubovich (6.39),
p. 177), used for `0 < ε < π/2`. -/
def lebedevSkalskayaRegularizedInverse (ε : ℝ) (g : ℝ → E) (x : ℝ) : E :=
  (4 * x ^ ε / π ^ 2 : ℝ) • ∫ τ in Ioi (0 : ℝ),
    (Real.cosh ((π - 2 * ε) * τ) * (positiveAxisBesselK (1 / 2 + τ * I) x).re) • g τ

/-- README 8.1. **The closed form of the regularized inverse**: for `ν < 1/2`, `1 ≤ p`,
`f ∈ L_{ν,p}`, `0 < ε < π/2` and `x > 0`, with `R = (x² + y² − 2xy cos 2ε)^{1/2}`,
`(I^{Re}_ε 𝓚^{Re} f)(x) = (x^ε sin ε/π) ∫₀^∞ (K_0(R) + (x + y) K_1(R)/R) f(y) dy` (Yakubovich,
Theorem 6.2, (6.40), p. 177). -/
theorem lebedevSkalskayaRegularizedInverse_lebedevSkalskayaRe_eq {ν p : ℝ} (hν : ν < 1 / 2)
    (hp : 1 ≤ p) {f : ℝ → ℂ} (hf : MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1)))
    {ε : ℝ} (hε₀ : 0 < ε) (hε : ε < π / 2) {x : ℝ} (hx : 0 < x) :
    lebedevSkalskayaRegularizedInverse ε (lebedevSkalskayaRe f) x =
      ((x ^ ε * Real.sin ε / π : ℝ) : ℂ) * ∫ y in Ioi (0 : ℝ),
        ((positiveAxisBesselK 0 (Real.sqrt (x ^ 2 + y ^ 2 - 2 * x * y * Real.cos (2 * ε)))).re +
          (x + y) * (positiveAxisBesselK 1
              (Real.sqrt (x ^ 2 + y ^ 2 - 2 * x * y * Real.cos (2 * ε)))).re /
            Real.sqrt (x ^ 2 + y ^ 2 - 2 * x * y * Real.cos (2 * ε)) : ℝ) • f y := by
  sorry

/-- README 8.1. **Inversion in `L_{ν,p}`**: for `0 < ν < 1/2`, `1 ≤ p` and `f ∈ L_{ν,p}`,
`I^{Re}_ε 𝓚^{Re} f → f` in `L_{ν,p}` and almost everywhere on `(0, ∞)` as `ε → 0+`
(Yakubovich, Theorem 6.3, (6.44)–(6.45), p. 178, who prints `−1 < ν < 1/2`; the norm limit fails
for `−1 < ν < 0`, and at `ν = 0` for `p = 1`, README 8.1, Checks). -/
theorem tendsto_lebedevSkalskayaRegularizedInverse {ν p : ℝ} (hν₀ : 0 < ν) (hν : ν < 1 / 2)
    (hp : 1 ≤ p) {f : ℝ → ℂ} (hf : MemLp f (ENNReal.ofReal p) (powerMeasure (ν * p - 1))) :
    Tendsto (fun ε => eLpNorm (fun x => lebedevSkalskayaRegularizedInverse ε
        (lebedevSkalskayaRe f) x - f x) (ENNReal.ofReal p) (powerMeasure (ν * p - 1)))
      (𝓝[>] 0) (𝓝 0) ∧
    ∀ᵐ x ∂(volume.restrict (Ioi 0)), Tendsto (fun ε =>
      lebedevSkalskayaRegularizedInverse ε (lebedevSkalskayaRe f) x) (𝓝[>] 0) (𝓝 (f x)) := by
  sorry

end TauCetiRoadmap.KontorovichLebedevTransform
