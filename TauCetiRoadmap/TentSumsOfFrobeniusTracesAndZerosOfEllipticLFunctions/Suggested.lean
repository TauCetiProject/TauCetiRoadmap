module

public import Mathlib.AlgebraicGeometry.EllipticCurve.LFunction
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Meromorphic.Divisor
public import Mathlib.NumberTheory.Harmonic.EulerMascheroni
public import TauCeti.Analysis.Complex.GrowthOrder
public import TauCeti.NumberTheory.LFunctions.Continued.Basic
public import TauCeti.NumberTheory.LFunctions.Zeros.Completion.Basic
public import TauCeti.NumberTheory.LFunctions.Zeros.Completion.GeneralizedRiemannHypothesis

/-!
# Tent sums of Frobenius traces and zeros of elliptic L-functions: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, with the few definitions they need.

Stated here:
* the zero criterion for tent sums of a Dirichlet series (3.4);
* the Riemann hypothesis for an elliptic curve over `ℚ` from tent sums of subexponential growth
  (4.2), and the zero-free form over a number field (4.3);
* the explicit formula for the tent sums of an L-function record whose entire completion has
  order at most one (5.2);
* the equivalence of the Riemann hypothesis of a record with bounded tent sums (5.3), and the
  implication from tent sums of subexponential growth with no hypothesis on the order;
* for every elliptic curve over `ℚ`, the equivalence of its Riemann hypothesis with bounded tent
  sums, and the bound on the tent sums by the order of vanishing at the centre, uniform in the
  width (5.5);
* the weighted count of prime powers under the Riemann hypothesis for the curve (5.7).

Not statable at the pins: the critical-line statement for symmetric powers (6.3). It needs the
completed symmetric-power L-function of an elliptic curve over `ℚ`, with its Weil–Deligne factors
at the bad primes, its conductor and its Hodge gamma factor; the pinned libraries have only the
Euler factor at a prime of good reduction (`TauCeti.symPowerEulerFactor`).
-/

@[expose] public section

noncomputable section

open Complex MeasureTheory Set NumberField IsDedekindDomain
open TauCeti TauCeti.LFunctions

namespace TauCetiRoadmap.TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions

/-! ## Layer 1: Frobenius power sums and the logarithmic derivative -/

/-- **Frobenius power sums** (1.1). For a discrete valuation ring `R` with fraction field `F` and
a Weierstrass curve `W` over `F`, the `j`-th Frobenius power sum is the coefficient of `X ^ j` in
`−X P′(X) P(X)⁻¹ ∈ ℤ⟦X⟧`, where `P` is Mathlib's local polynomial of `W` over `R`; for `j ≥ 1`
it is the sum of the `j`-th powers of the reciprocal roots of `P`. -/
def frobeniusPowerSum (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {F : Type*} [Field F] [Algebra R F] [IsFractionRing R F] (W : WeierstrassCurve F) (j : ℕ) :
    ℤ :=
  PowerSeries.coeff j
    (-(PowerSeries.X * ((Polynomial.derivative (W.localPolynomial R) : Polynomial ℤ) :
      PowerSeries ℤ) * W.localPowerSeries R))

/-- **Elliptic von Mangoldt coefficients** (1.2). For a Weierstrass curve `W` over a number field
`K`, `Λ_W(n)` is the sum of `log N𝔭 · a_j(𝔭)` over the pairs `(𝔭, j)` with `𝔭` a maximal ideal of
`𝓞 K`, `j ≥ 1` and `N𝔭 ^ j = n`, where `a_j(𝔭)` is the Frobenius power sum of `W` over the
completion of `K` at `𝔭`. The sum is finite, and empty unless `n` is a prime power. -/
def ellipticVonMangoldt {K : Type*} [Field K] [NumberField K] (W : WeierstrassCurve K) (n : ℕ) :
    ℝ :=
  ∑ᶠ (v : HeightOneSpectrum (𝓞 K)) (j : ℕ) (_ : 0 < j ∧ Ideal.absNorm v.asIdeal ^ j = n),
    Real.log (Ideal.absNorm v.asIdeal) *
      (frobeniusPowerSum (v.adicCompletionIntegers K) (W.baseChange (v.adicCompletion K)) j : ℝ)

/-! ## Layer 2: completions of the elliptic L-function and the statement on zeros -/

/-- **Completions** (2.1). `(L, Λ)` is a completion of `E` of level `N` and sign `w`: `L` and `Λ`
are entire, `L` agrees with `E.LSeries` on `Re s > 3/2`, `N ≥ 1`, `w = ±1`,
`Λ(s) = N^(s/2) (2π)^(−s) Γ(s) L(s)` on `Re s > 0`, and `Λ(2 − s) = w Λ(s)` for every `s`. The
relation with `Γ` is asked only on `Re s > 0`, where `Γ` has neither zeros nor poles. -/
structure IsEllipticCompletion (E : WeierstrassCurve ℚ) (L Λ : ℂ → ℂ) (N : ℕ) (w : ℂ) :
    Prop where
  differentiable_L : Differentiable ℂ L
  differentiable_Λ : Differentiable ℂ Λ
  eq_LSeries : ∀ s : ℂ, 3 / 2 < s.re → L s = E.LSeries s
  level_pos : 0 < N
  sign : w = 1 ∨ w = -1
  completed_eq : ∀ s : ℂ, 0 < s.re →
    Λ s = (N : ℂ) ^ (s / 2) * (2 * (Real.pi : ℂ)) ^ (-s) * Complex.Gamma s * L s
  functional_equation : ∀ s : ℂ, Λ (2 - s) = w * Λ s

/-- **The elliptic Riemann hypothesis** (2.2): for every completion `(L, Λ)` of `E`, of any level
and sign, every zero of `Λ`, read as a point of positive meromorphic order, has real part `1`. -/
def EllipticRiemannHypothesis (E : WeierstrassCurve ℚ) : Prop :=
  ∀ (L Λ : ℂ → ℂ) (N : ℕ) (w : ℂ), IsEllipticCompletion E L Λ N w →
    ∀ s : ℂ, 0 < meromorphicOrderAt Λ s → s.re = 1

/-! ## Layer 3: tent sums of Dirichlet series and a zero criterion -/

/-- **The tent** (3.1) of width `h`: `τ_h(x) = max(h − |x|, 0)`. -/
def tent (h x : ℝ) : ℝ := max (h - |x|) 0

/-- **The tent kernel** (3.1): `K_h(z) = (2 sinh(hz/2)/z)²` for `z ≠ 0` and `K_h(0) = h²`, the
bilateral Laplace transform of the tent. -/
def tentKernel (h : ℝ) (z : ℂ) : ℂ :=
  if z = 0 then (h : ℂ) ^ 2 else (2 * Complex.sinh (h * z / 2) / z) ^ 2

/-- **The tent sum** (3.1) of `a : ℕ → ℂ`: `T_h[a](x) = Σ_(n ≥ 1) a(n) τ_h(x − log n)`, a finite
sum over the `n` with `|x − log n| < h`. -/
def tentSum (h : ℝ) (a : ℕ → ℂ) (x : ℝ) : ℂ :=
  ∑' n : ℕ, if n = 0 then 0 else a n * (tent h (x - Real.log n) : ℂ)

/-- **The ramp sum** (3.1) of `a : ℕ → ℂ`: `R[a](x) = Σ_(n ≥ 1) a(n) max(x − log n, 0)`, a finite
sum over the `n ≤ e^x`. -/
def rampSum (a : ℕ → ℂ) (x : ℝ) : ℂ :=
  ∑' n : ℕ, if n = 0 then 0 else a n * (max (x - Real.log n) 0 : ℝ)

/-- **The zero criterion** (3.4). Let `a(1) = 0`, `0 < h ≤ log 2`, let the Dirichlet series of `a`
converge absolutely on `Re z > σ_a`, and let `0 ≤ σ₁ ≤ σ_a` be such that `x ↦ T_h[a](x) e^(−εx)`
is integrable on `(0, ∞)` for every `ε > σ₁`. If `F` is meromorphic on `Re z > σ₁`, analytic and
nonzero on `Re z > σ_a`, and `−F′/F = LSeries a` there, then `F` has neither zeros nor poles on
`Re z > σ₁`. -/
theorem meromorphicOrderAt_eq_zero_of_integrableOn_tentSum {a : ℕ → ℂ} (ha : a 1 = 0)
    {h : ℝ} (hh : 0 < h) (hh2 : h ≤ Real.log 2) {σa σ₁ : ℝ} (hσ₁ : 0 ≤ σ₁) (hσ : σ₁ ≤ σa)
    (hsum : ∀ σ : ℝ, σa < σ → LSeriesSummable a σ)
    (hint : ∀ ε : ℝ, σ₁ < ε →
      IntegrableOn (fun x : ℝ ↦ tentSum h a x * (Real.exp (-(ε * x)) : ℂ)) (Ioi 0))
    {F : ℂ → ℂ} (hF : MeromorphicOn F {z : ℂ | σ₁ < z.re})
    (hFa : ∀ z : ℂ, σa < z.re → AnalyticAt ℂ F z ∧ F z ≠ 0)
    (hlog : ∀ z : ℂ, σa < z.re → -logDeriv F z = LSeries a z) {z : ℂ} (hz : σ₁ < z.re) :
    meromorphicOrderAt F z = 0 := by
  sorry

/-! ## Layer 4: zeros of elliptic L-functions from bounded tent sums -/

/-- **The elliptic Riemann hypothesis from tent sums** (4.2). If for one width `h ∈ (0, log 2]`
the elliptic tent sum `T_(E,h) = T_h[n ↦ Λ_E(n)/n]` satisfies: `x ↦ T_(E,h)(x) e^(−εx)` is
integrable on `(0, ∞)` for every `ε > 0` (for instance, `T_(E,h)` is bounded), then every zero of
every completion of `L(E, s)` has real part `1`. -/
theorem ellipticRiemannHypothesis_of_integrableOn_tentSum (E : WeierstrassCurve ℚ)
    [E.IsElliptic] {h : ℝ} (hh : 0 < h) (hh2 : h ≤ Real.log 2)
    (hint : ∀ ε : ℝ, 0 < ε → IntegrableOn
      (fun x : ℝ ↦ tentSum h (fun n ↦ (ellipticVonMangoldt E n : ℂ) / n) x *
        (Real.exp (-(ε * x)) : ℂ)) (Ioi 0)) :
    EllipticRiemannHypothesis E := by
  sorry

/-- **Number fields** (4.3). Let `W` be an elliptic curve over a number field `K`. If for one
width `h ∈ (0, log 2]`, `x ↦ T_(W,h)(x) e^(−εx)` is integrable on `(0, ∞)` for every `ε > 0`,
where `T_(W,h) = T_h[n ↦ Λ_W(n)/n]`, then every function meromorphic on `Re s > 1` that agrees
with `W.LSeries` on `Re s > 3/2` has neither zeros nor poles on `Re s > 1`. -/
theorem meromorphicOrderAt_eq_zero_of_integrableOn_tentSum_numberField {K : Type*} [Field K]
    [NumberField K] (W : WeierstrassCurve K) [W.IsElliptic] {h : ℝ} (hh : 0 < h)
    (hh2 : h ≤ Real.log 2)
    (hint : ∀ ε : ℝ, 0 < ε → IntegrableOn
      (fun x : ℝ ↦ tentSum h (fun n ↦ (ellipticVonMangoldt W n : ℂ) / n) x *
        (Real.exp (-(ε * x)) : ℂ)) (Ioi 0))
    {F : ℂ → ℂ} (hF : MeromorphicOn F {s : ℂ | 1 < s.re})
    (hFL : ∀ s : ℂ, 3 / 2 < s.re → F s = W.LSeries s) {s : ℂ} (hs : 1 < s.re) :
    meromorphicOrderAt F s = 0 := by
  sorry

/-! ## Layer 5: the explicit formula for tent sums and the converse -/

/-- **Euler sums** (5.1). `c` is an Euler sum of the record `d`: `c(1) = 0`, the Dirichlet series
of `c` converges absolutely on `Re s > 1`, and on `Re s > 1` the Dirichlet series of `d` is
nonzero with negative logarithmic derivative the Dirichlet series of `c`. -/
structure IsEulerSum (d : AnalyticLFunctionData) (c : ℕ → ℂ) : Prop where
  map_one : c 1 = 0
  summable : ∀ σ : ℝ, 1 < σ → LSeriesSummable c σ
  ne_zero : ∀ s : ℂ, 1 < s.re → LSeries d.coeff s ≠ 0
  neg_logDeriv_eq : ∀ s : ℂ, 1 < s.re → -logDeriv (LSeries d.coeff) s = LSeries c s

/-- **The explicit formula for tent sums** (5.2). Let the record `d` agree with its Dirichlet
series, continue meromorphically, and have entire completion of order at most one, and let `c` be
an Euler sum of `d`. Then for every `h > 0` and every `x ≥ h`, the tent sum of `n ↦ c(n)/√n` at
`x` is the absolutely convergent sum of `−ord_w · K_h(w − 1/2) · e^((w − 1/2)x)` over the zeros
and poles `w` of the continued L-function, `ord_w` its divisor at `w`. No functional equation is
assumed. -/
theorem hasSum_tentSum_of_isEulerSum (d : AnalyticLFunctionData) (hD : d.HasDirichletAgreement)
    (hM : d.HasMeromorphicContinuation) (hO : OrderLE d.entireCompletion 1) {c : ℕ → ℂ}
    (hc : IsEulerSum d c) {h x : ℝ} (hh : 0 < h) (hx : h ≤ x) :
    HasSum (fun w : ℂ ↦ -((MeromorphicOn.divisor d.continuedL Set.univ w : ℤ) : ℂ) *
        tentKernel h (w - 1 / 2) * Complex.exp ((w - 1 / 2) * x))
      (tentSum h (fun n ↦ c n / (Real.sqrt n : ℂ)) x) := by
  sorry

/-- **The Riemann hypothesis of a record from tent sums** (5.3, (v) ⇒ (i)). Let `d` agree with its
Dirichlet series, continue meromorphically and satisfy the functional equation, let every gamma
shift have real part at least `−1/2`, and let `c` be an Euler sum of `d`. If for one width
`h ∈ (0, log 2]`, `x ↦ T_h[n ↦ c(n)/√n](x) e^(−εx)` is integrable on `(0, ∞)` for every `ε > 0`,
then every zero of the completed function of `d` has real part `1/2`. No hypothesis on the order
of the completion is needed. -/
theorem generalizedRiemannHypothesis_of_integrableOn_tentSum (d : AnalyticLFunctionData)
    (hD : d.HasDirichletAgreement) (hM : d.HasMeromorphicContinuation)
    (hF : d.HasFunctionalEquation) (hR : ∀ μ ∈ d.gammaR, -(1 / 2 : ℝ) ≤ μ.re)
    (hC : ∀ ν ∈ d.gammaC, -(1 / 2 : ℝ) ≤ ν.re) {c : ℕ → ℂ} (hc : IsEulerSum d c) {h : ℝ}
    (hh : 0 < h) (hh2 : h ≤ Real.log 2)
    (hint : ∀ ε : ℝ, 0 < ε → IntegrableOn
      (fun x : ℝ ↦ tentSum h (fun n ↦ c n / (Real.sqrt n : ℂ)) x * (Real.exp (-(ε * x)) : ℂ))
      (Ioi 0)) :
    d.GeneralizedRiemannHypothesis := by
  sorry

/-- **The Riemann hypothesis of a record and bounded tent sums** (5.3). Let `d` agree with its
Dirichlet series, continue meromorphically with no pole, satisfy the functional equation and have
entire completion of order at most one; let every gamma shift have real part at least `−1/2`, and
let `c` be an Euler sum of `d`. Then the following are equivalent: (i) the Riemann hypothesis of
`d`; (ii) `T_h[n ↦ c(n)/√n]` is bounded on `[0, ∞)` for every `h > 0`; (iii) it is bounded on
`[0, ∞)` for every `h` in some interval `(0, h₀)`; (iv) it is bounded on `[0, ∞)` for some
`h ∈ (0, log 2]`; (v) for some `h ∈ (0, log 2]`, `x ↦ T_h(x) e^(−εx)` is integrable on `(0, ∞)`
for every `ε > 0`. -/
theorem tfae_generalizedRiemannHypothesis_tentSum (d : AnalyticLFunctionData)
    (hD : d.HasDirichletAgreement) (hM : d.HasMeromorphicContinuation) (hpol : d.polarOrder = 0)
    (hF : d.HasFunctionalEquation) (hR : ∀ μ ∈ d.gammaR, -(1 / 2 : ℝ) ≤ μ.re)
    (hC : ∀ ν ∈ d.gammaC, -(1 / 2 : ℝ) ≤ ν.re) (hO : OrderLE d.entireCompletion 1)
    {c : ℕ → ℂ} (hc : IsEulerSum d c) :
    List.TFAE
      [d.GeneralizedRiemannHypothesis,
        ∀ h : ℝ, 0 < h → ∃ C : ℝ, ∀ x : ℝ, 0 ≤ x →
          ‖tentSum h (fun n ↦ c n / (Real.sqrt n : ℂ)) x‖ ≤ C,
        ∃ h₀ : ℝ, 0 < h₀ ∧ ∀ h : ℝ, 0 < h → h < h₀ → ∃ C : ℝ, ∀ x : ℝ, 0 ≤ x →
          ‖tentSum h (fun n ↦ c n / (Real.sqrt n : ℂ)) x‖ ≤ C,
        ∃ h : ℝ, 0 < h ∧ h ≤ Real.log 2 ∧ ∃ C : ℝ, ∀ x : ℝ, 0 ≤ x →
          ‖tentSum h (fun n ↦ c n / (Real.sqrt n : ℂ)) x‖ ≤ C,
        ∃ h : ℝ, 0 < h ∧ h ≤ Real.log 2 ∧ ∀ ε : ℝ, 0 < ε → IntegrableOn
          (fun x : ℝ ↦ tentSum h (fun n ↦ c n / (Real.sqrt n : ℂ)) x *
            (Real.exp (-(ε * x)) : ℂ)) (Ioi 0)] := by
  sorry

/-- **The elliptic equivalence** (5.5). For every elliptic curve `E` over `ℚ` the following are
equivalent: the elliptic Riemann hypothesis for `E`; the tent hypothesis (`T_(E,h)` bounded on
`[0, ∞)` for every `h` in some interval `(0, h₀)`); `T_(E,h)` bounded on `[0, ∞)` for every
`h > 0`; `T_(E,h)` bounded on `[0, ∞)` for some `h ∈ (0, log 2]`. -/
theorem tfae_ellipticRiemannHypothesis_tentSum (E : WeierstrassCurve ℚ) [E.IsElliptic] :
    List.TFAE
      [EllipticRiemannHypothesis E,
        ∃ h₀ : ℝ, 0 < h₀ ∧ ∀ h : ℝ, 0 < h → h < h₀ → ∃ C : ℝ, ∀ x : ℝ, 0 ≤ x →
          ‖tentSum h (fun n ↦ (ellipticVonMangoldt E n : ℂ) / n) x‖ ≤ C,
        ∀ h : ℝ, 0 < h → ∃ C : ℝ, ∀ x : ℝ, 0 ≤ x →
          ‖tentSum h (fun n ↦ (ellipticVonMangoldt E n : ℂ) / n) x‖ ≤ C,
        ∃ h : ℝ, 0 < h ∧ h ≤ Real.log 2 ∧ ∃ C : ℝ, ∀ x : ℝ, 0 ≤ x →
          ‖tentSum h (fun n ↦ (ellipticVonMangoldt E n : ℂ) / n) x‖ ≤ C] := by
  sorry

/-- **The centre term of the elliptic tent sums** (5.5). Under the elliptic Riemann hypothesis,
for a completion `(L, Λ)` of `E` with `r` the order of `L` at `1`, `T_(E,h)(x) + r h²` is bounded
for `h > 0` and `x ≥ h` by a constant that depends on `E` and not on the width. -/
theorem exists_norm_tentSum_add_le_of_ellipticRiemannHypothesis (E : WeierstrassCurve ℚ)
    [E.IsElliptic] (hRH : EllipticRiemannHypothesis E) {L Λ : ℂ → ℂ} {N : ℕ} {w : ℂ}
    (hc : IsEllipticCompletion E L Λ N w) :
    ∃ C : ℝ, ∀ h : ℝ, 0 < h → ∀ x : ℝ, h ≤ x →
      ‖tentSum h (fun n ↦ (ellipticVonMangoldt E n : ℂ) / n) x +
        (analyticOrderNatAt L 1 : ℂ) * (h : ℂ) ^ 2‖ ≤ C := by
  sorry

/-- **The weighted count** (5.7). Under the elliptic Riemann hypothesis, for a completion
`(L, Λ)` of `E` of level `N`, with `r` the order of `L` at `1` and `γ` Euler's constant,
`−Σ_(n ≤ e^x) (x − log n) Λ_E(n)/n = (r/2) x² + (log(2π/√N) + γ) x + O(1)` on `[0, ∞)`. -/
theorem exists_norm_neg_rampSum_sub_le_of_ellipticRiemannHypothesis (E : WeierstrassCurve ℚ)
    [E.IsElliptic] (hRH : EllipticRiemannHypothesis E) {L Λ : ℂ → ℂ} {N : ℕ} {w : ℂ}
    (hc : IsEllipticCompletion E L Λ N w) :
    ∃ C : ℝ, ∀ x : ℝ, 0 ≤ x →
      ‖-rampSum (fun n ↦ (ellipticVonMangoldt E n : ℂ) / n) x -
        ((analyticOrderNatAt L 1 : ℂ) / 2 * (x : ℂ) ^ 2 +
          ((Real.log (2 * Real.pi / Real.sqrt N) + Real.eulerMascheroniConstant : ℝ) : ℂ) *
            x)‖ ≤ C := by
  sorry

end TauCetiRoadmap.TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions
