import Mathlib
import TauCeti.Analysis.CompletelyMonotone.Stieltjes.Holomorphic
import TauCeti.Analysis.SpecialFunctions.IncompleteGamma.Upper

/-!
# Integral Transforms: Stieltjes Transform (suggested statements)

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and Tau Ceti, the headlines of the README that carry a Lean name, each with every conclusion the
README attaches to it, and the definitions those statements need. It is not an exhaustive
acceptance test; the headlines without a Lean name are targets of the same standing, stated in
prose in the README:

* 1.1: for `f ≥ 0` convergence of the transform is integrability of `f(t)/(1 + t)^ρ`, and for
  `f ≥ 0` and `ρ = 1` the transform is Tau Ceti's `stieltjesExtension μ 0 0` for the measure `μ`
  with density `f` (prose: one step from the headline and the monotone truncations);
* 2.1: the converse of the iterated Laplace form (Widder, Theorem 4c; prose: it is 1.4 followed
  by the conditional form and holomorphy in `Re s > 0`);
* 2.2: uniqueness of the transform (Widder, Theorem 5b; prose: 2.2 applied to the difference);
* 3.2: `S f (x) = -π H f (-x)` for `x > 0` under absolute convergence (prose: a definition chase);
* 3.3: Widder's inversion almost everywhere and at points of continuity (prose: such points are
  Lebesgue points);
* 4.1: the limit form of the Abelian theorem and its form for the derivatives of the transform
  (prose: the limit form is the case where the right side is `0`; the derivative form is 1.3
  followed by the theorem of order `ρ + k`);
* 4.2: Landau's lemma and the lemma of Hardy and Littlewood (Widder, Theorem 4.4 and Lemma 5;
  prose: they are steps of the route of the Tauberian theorem, with no use elsewhere);
* 5.1: the pair `1/(t + a) ↦ log(z/a)/(z - a)` (prose: partial fractions and Tau Ceti's half-line
  rational integral);
* 5.4: the case `ρ = 1`, `S [e^{-at}] (z) = e^{az} E₁(az)` (prose: Tau Ceti's `E₁` is defined
  through the incomplete Gamma function).

The definitions `HasImproperLaplace`, `ImproperLaplaceConvergent` and `improperLaplace` are copied
verbatim from the roadmap LaplaceTransformConditionalConvergenceAndAbscissae (§1.1), and
`hilbertTruncated` and `HasHilbertTransformAt` from the roadmap HilbertTransformOnTheLine (§1.1);
the copies keep those roadmaps' docstrings, and each carries a note naming its source.

Tau Ceti theorems used in the README's proof routes and not imported here:
`TauCeti.iteratedDeriv_integral_inv_add` (1.5), `Complex.integral_cpow_mul_add_cpow` and
`Complex.integral_cpow_neg_mul_inv_add` (5.1).

Every `sorry` below is a target. One statement (`HasStieltjesTransform.stieltjesTransform_eq`) is
proved in the file.
-/

noncomputable section

open MeasureTheory Filter Set Topology Complex Asymptotics
open scoped Real NNReal ENNReal Nat

namespace TauCetiRoadmap.StieltjesTransform

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-! ### Copied from LaplaceTransformConditionalConvergenceAndAbscissae (§1.1) -/

/-- `HasImproperLaplace f s F`: the Laplace integral `∫₀^∞ e^{-st} f(t) dt` converges as an
improper integral to `F`. That is, `f` is locally integrable on `[0, ∞)` and the truncated
integrals `∫₀^T e^{-st} f(t) dt` tend to `F` as `T → ∞`. Without the integrability conjunct the
interval integrals of a function such as `t ↦ 1/t` would all be the junk value `0`.

Copied verbatim from the roadmap LaplaceTransformConditionalConvergenceAndAbscissae, §1.1. -/
def HasImproperLaplace (f : ℝ → E) (s : ℂ) (F : E) : Prop :=
  LocallyIntegrableOn f (Ici 0) ∧
    Tendsto (fun T : ℝ ↦ ∫ t in (0 : ℝ)..T, Complex.exp (-s * t) • f t) atTop (𝓝 F)

/-- The improper Laplace integral of `f` converges at `s`.

Copied verbatim from the roadmap LaplaceTransformConditionalConvergenceAndAbscissae, §1.1. -/
def ImproperLaplaceConvergent (f : ℝ → E) (s : ℂ) : Prop :=
  ∃ F : E, HasImproperLaplace f s F

/-- The improper Laplace transform: the limit of the truncated integrals
`∫₀^T e^{-st} f(t) dt` as `T → ∞`. Its value is unspecified where the improper integral
diverges.

Copied verbatim from the roadmap LaplaceTransformConditionalConvergenceAndAbscissae, §1.1. -/
def improperLaplace (f : ℝ → E) (s : ℂ) : E :=
  limUnder atTop fun T : ℝ ↦ ∫ t in (0 : ℝ)..T, Complex.exp (-s * t) • f t

/-! ### Copied from HilbertTransformOnTheLine (§1.1) -/

/-- **The truncated Hilbert transform** `H^{(ε)} f (x) = π⁻¹ ∫_{|x - y| > ε} f(y) / (x - y) dy`.
For `f ∈ Lᵖ`, `1 ≤ p < ∞`, and `ε > 0` the integral converges absolutely
(`integrableOn_inv_sub_smul_of_memLp`); otherwise the Bochner integral is `0`. The form is that of
`SFIT.Hilbert.Basic.PrincipalValue` in lean-SFIT (Grafakos, (5.1.5), p. 315).

Copied verbatim from the roadmap HilbertTransformOnTheLine, §1.1, where `E` is a real Banach
space; here the real structure is the one underlying the complex structure of `E`. The theorem
`integrableOn_inv_sub_smul_of_memLp` named above is that roadmap's and is not declared here. -/
def hilbertTruncated (f : ℝ → E) (ε x : ℝ) : E :=
  π⁻¹ • ∫ y in {y : ℝ | ε < |x - y|}, (x - y)⁻¹ • f y

/-- The principal value of the Hilbert transform of `f` at `x` exists and equals `L`
(Grafakos, Definition 5.1.1, p. 314).

Copied verbatim from the roadmap HilbertTransformOnTheLine, §1.1. -/
def HasHilbertTransformAt (f : ℝ → E) (L : E) (x : ℝ) : Prop :=
  Tendsto (fun ε => hilbertTruncated f ε x) (𝓝[>] 0) (𝓝 L)

/-! ### 1.1 The transform as an improper integral -/

/-- `HasStieltjesTransform ρ f s L`: the generalized Stieltjes integral
`∫₀^∞ (s + t)^{-ρ} f(t) dt` converges as an improper integral to `L` (Widder, Chapter VIII, §2,
p. 326, in the form with `α(t) = ∫₀^t f`; Zayed, (8.1), p. 175). The power is the principal one.
Without the integrability conjunct the interval integrals of `t ↦ 1/t` would all be the junk
value `0`. -/
def HasStieltjesTransform (ρ : ℝ) (f : ℝ → E) (s : ℂ) (L : E) : Prop :=
  LocallyIntegrableOn f (Ici 0) ∧
    Tendsto (fun R : ℝ ↦ ∫ t in (0 : ℝ)..R, (s + t) ^ (-(ρ : ℂ)) • f t) atTop (𝓝 L)

/-- The generalized Stieltjes integral of order `ρ` of `f` converges at `s`. -/
def StieltjesConvergent (ρ : ℝ) (f : ℝ → E) (s : ℂ) : Prop :=
  ∃ L : E, HasStieltjesTransform ρ f s L

/-- The generalized Stieltjes transform `S_ρ f (s)`: the limit of the truncated integrals
`∫₀^R (s + t)^{-ρ} f(t) dt` as `R → ∞`. Its value is unspecified where the improper integral
diverges. -/
def stieltjesTransform (ρ : ℝ) (f : ℝ → E) (s : ℂ) : E :=
  limUnder atTop fun R : ℝ ↦ ∫ t in (0 : ℝ)..R, (s + t) ^ (-(ρ : ℂ)) • f t

omit [CompleteSpace E] in
/-- The value of `stieltjesTransform` at a point of convergence. A proved sanity check of the
definition, that the limit and `limUnder` agree; not a target. -/
theorem HasStieltjesTransform.stieltjesTransform_eq {ρ : ℝ} {f : ℝ → E} {s : ℂ} {L : E}
    (h : HasStieltjesTransform ρ f s L) : stieltjesTransform ρ f s = L :=
  h.2.limUnder_eq

/-- Under absolute convergence the improper transform is the Bochner integral over `(0, ∞)`. -/
theorem hasStieltjesTransform_integral_of_integrableOn {ρ : ℝ} {f : ℝ → E} {s : ℂ}
    (hs : s ∈ slitPlane)
    (hf : IntegrableOn (fun t : ℝ ↦ (s + t) ^ (-(ρ : ℂ)) • f t) (Ioi 0)) :
    HasStieltjesTransform ρ f s (∫ t in Ioi (0 : ℝ), (s + t) ^ (-(ρ : ℂ)) • f t) := by
  sorry

#check @Complex.slitPlane
#check @MeasureTheory.intervalIntegral_tendsto_integral_Ioi
#check @TauCeti.stieltjesExtension

/-! ### 1.2 Convergence on the slit plane -/

/-- Convergence at one point of the slit plane gives convergence at every point of it, and the
truncated integrals converge locally uniformly there (Widder, Theorems 2a–2c, pp. 326–328, for
`ρ = 1`; no hypothesis on `ρ` is needed). -/
theorem HasStieltjesTransform.exists_of_mem_slitPlane {ρ : ℝ} {f : ℝ → E} {s₀ : ℂ} {L : E}
    (h : HasStieltjesTransform ρ f s₀ L) (hs₀ : s₀ ∈ slitPlane) :
    (∀ s ∈ slitPlane, StieltjesConvergent ρ f s) ∧
      TendstoLocallyUniformlyOn
        (fun (R : ℝ) (s : ℂ) ↦ ∫ t in (0 : ℝ)..R, (s + t) ^ (-(ρ : ℂ)) • f t)
        (stieltjesTransform ρ f) atTop slitPlane := by
  sorry

#check @intervalIntegral.integral_mul_deriv_eq_deriv_mul

/-! ### 1.3 Holomorphy and derivatives -/

/-- The transform is holomorphic on the slit plane (Widder, Corollary 2b.1, p. 328). -/
theorem differentiableOn_stieltjesTransform {ρ : ℝ} {f : ℝ → E} {s₀ : ℂ}
    (h : StieltjesConvergent ρ f s₀) (hs₀ : s₀ ∈ slitPlane) :
    DifferentiableOn ℂ (stieltjesTransform ρ f) slitPlane := by
  sorry

/-- The `k`-th derivative is `(-1)^k (ρ)_k S_{ρ+k} f`, and the transform of order `ρ + k`
converges on the slit plane (Widder, Corollary 2b.2, p. 328). -/
theorem iteratedDeriv_stieltjesTransform {ρ : ℝ} {f : ℝ → E} {s₀ s : ℂ}
    (h : StieltjesConvergent ρ f s₀) (hs₀ : s₀ ∈ slitPlane) (k : ℕ)
    (hs : s ∈ slitPlane) :
    StieltjesConvergent (ρ + k) f s ∧
      iteratedDeriv k (stieltjesTransform ρ f) s =
        ((-1 : ℂ) ^ k * ∏ i ∈ Finset.range k, ((ρ : ℂ) + i)) •
          stieltjesTransform (ρ + k) f s := by
  sorry

#check @TendstoLocallyUniformlyOn.differentiableOn
#check @TendstoLocallyUniformlyOn.deriv

/-! ### 1.4 The growth of the primitive -/

/-- Convergence at a point of the slit plane forces `∫₀^t f = o(t^ρ)` (Widder, Theorem 3a,
p. 329). -/
theorem HasStieltjesTransform.isLittleO_primitive {ρ : ℝ} {f : ℝ → E} {s₀ : ℂ} {L : E}
    (hρ : 0 < ρ) (h : HasStieltjesTransform ρ f s₀ L) (hs₀ : s₀ ∈ slitPlane) :
    (fun t : ℝ ↦ ∫ u in (0 : ℝ)..t, f u) =o[atTop] fun t : ℝ ↦ t ^ ρ := by
  sorry

/-- If `∫₀^t f = O(t^{ρ-δ})` for some `δ > 0`, the transform converges on the slit plane
(Widder, Theorem 3b, p. 330). -/
theorem exists_hasStieltjesTransform_of_isBigO {ρ δ : ℝ} {f : ℝ → E}
    (hρ : 0 < ρ) (hδ : 0 < δ) (hf : LocallyIntegrableOn f (Ici 0))
    (hO : (fun t : ℝ ↦ ∫ u in (0 : ℝ)..t, f u) =O[atTop] fun t : ℝ ↦ t ^ (ρ - δ)) :
    ∀ s ∈ slitPlane, StieltjesConvergent ρ f s := by
  sorry

/-! ### 1.5 The singularity at the origin -/

/-- If every neighbourhood of `0` carries mass of `μ`, the transform of `μ` has no analytic
continuation to a neighbourhood of the origin (Widder, Theorem 6, p. 337, for `ρ = 1`). -/
theorem not_exists_analyticAt_stieltjesExtension {μ : Measure ℝ≥0}
    (hμ : Integrable TauCeti.stieltjesWeight μ)
    (h0 : ∀ ε : ℝ≥0, 0 < ε → μ (Iio ε) ≠ 0) :
    ¬ ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧
      ∀ᶠ z in 𝓝[slitPlane] 0, g z = TauCeti.stieltjesExtension μ 0 0 z := by
  sorry

#check @TauCeti.stieltjesWeight
#check @TauCeti.analyticOnNhd_stieltjesExtension
#check @TauCeti.hasDerivAt_stieltjesExtension

/-! ### 2.1 The iterated Laplace transform -/

/-- If `f = O(t^a)` at infinity with `a < ρ - 1`, then for `Re s > 0`
`S_ρ f (s) = Γ(ρ)⁻¹ ∫₀^∞ x^{ρ-1} e^{-sx} (∫₀^∞ e^{-xt} f(t) dt) dx`
(Zayed, (8.4) and the sufficient condition after it, pp. 180–181, with Zayed's order `ρ + 1`
written `ρ`; Debnath–Bhatta, (9.7.1)–(9.7.2), p. 419). -/
theorem hasStieltjesTransform_integral_laplace {ρ a : ℝ} {f : ℝ → E} {s : ℂ}
    (hρ : 0 < ρ) (ha : a < ρ - 1) (hf : LocallyIntegrableOn f (Ici 0))
    (hO : f =O[atTop] fun t : ℝ ↦ t ^ a) (hs : 0 < s.re) :
    HasStieltjesTransform ρ f s
      ((Real.Gamma ρ)⁻¹ • ∫ x in Ioi (0 : ℝ), x ^ (ρ - 1) •
        Complex.exp (-s * x) • ∫ t in Ioi (0 : ℝ), Complex.exp (-(x : ℂ) * t) • f t) := by
  sorry

/-- Conditional form for `ρ = 1`: if the transform converges somewhere on the slit plane, the
Laplace integral of `f` converges at every `x > 0` and, for `s > 0`, the transform is the
Laplace integral of `x ↦ improperLaplace f x`, improper at both ends (Widder, Theorem 4a,
p. 334). -/
theorem HasStieltjesTransform.tendsto_integral_improperLaplace {f : ℝ → E} {s₀ : ℂ} {L : E}
    (h : HasStieltjesTransform 1 f s₀ L) (hs₀ : s₀ ∈ slitPlane) {s : ℝ} (hs : 0 < s) :
    (∀ x : ℝ, 0 < x → ImproperLaplaceConvergent f x) ∧
      Tendsto (fun p : ℝ × ℝ ↦ ∫ x in p.1..p.2, Complex.exp (-(s * x : ℂ)) • improperLaplace f x)
        (𝓝[>] 0 ×ˢ atTop) (𝓝 (stieltjesTransform 1 f s)) := by
  sorry

#check @MeasureTheory.integral_integral_swap

/-! ### 2.2 Uniqueness on an arithmetic progression -/

/-- A convergent transform that vanishes at `s + n h`, `n = 0, 1, 2, …`, comes from a function
that vanishes almost everywhere on `(0, ∞)` (Widder, Theorem 5a, p. 336). -/
theorem HasStieltjesTransform.ae_eq_zero_of_eq_zero_arith {f : ℝ → E} {s₀ : ℂ} {L : E}
    (h : HasStieltjesTransform 1 f s₀ L) (hs₀ : s₀ ∈ slitPlane) {s h' : ℝ} (hs : 0 < s)
    (hh : 0 < h') (hzero : ∀ n : ℕ, stieltjesTransform 1 f (s + n * h') = 0) :
    f =ᵐ[volume.restrict (Ioi 0)] 0 := by
  sorry

#check @polynomialFunctions.topologicalClosure
#check @AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq

/-! ### 3.1 Inversion across the cut -/

/-- At `x > 0` where `f` has one-sided limits `a` (from the left) and `b` (from the right),
`(2πi)⁻¹ (S f (-x - iη) - S f (-x + iη)) → (a + b)/2` as `η → 0+` (Widder, Theorem 7b,
p. 340). -/
theorem HasStieltjesTransform.tendsto_jump {f : ℝ → E} {s₀ : ℂ} {L : E}
    (h : HasStieltjesTransform 1 f s₀ L) (hs₀ : s₀ ∈ slitPlane) {x : ℝ} (hx : 0 < x) {a b : E}
    (ha : Tendsto f (𝓝[<] x) (𝓝 a)) (hb : Tendsto f (𝓝[>] x) (𝓝 b)) :
    Tendsto (fun η : ℝ ↦ (2 * π * I)⁻¹ •
        (stieltjesTransform 1 f (-x - η * I) - stieltjesTransform 1 f (-x + η * I)))
      (𝓝[>] 0) (𝓝 ((2 : ℂ)⁻¹ • (a + b))) := by
  sorry

/-! ### 3.2 The Hilbert transform as a boundary value -/

/-- For `f` vanishing on `(-∞, 0)` with `f(t)/(1 + t)` integrable, at a Lebesgue point `x > 0`
the principal value `H f (x)` exists and equals `L` exactly when
`-(2π)⁻¹ (S f (-x + iε) + S f (-x - iε)) → L` as `ε → 0+` (King, (5.79)–(5.82),
pp. 265–266). -/
theorem hasHilbertTransformAt_iff_tendsto_stieltjesTransform {f : ℝ → E}
    (hneg : ∀ t < 0, f t = 0)
    (hf : IntegrableOn (fun t : ℝ ↦ (1 + t)⁻¹ • f t) (Ioi 0))
    {x : ℝ} (hx : 0 < x)
    (hleb : Tendsto (fun r : ℝ ↦ ⨍ y in Metric.closedBall x r, ‖f y - f x‖) (𝓝[>] 0) (𝓝 0))
    (L : E) :
    HasHilbertTransformAt f L x ↔
      Tendsto (fun ε : ℝ ↦ (-(2 * π)⁻¹ : ℝ) •
          (stieltjesTransform 1 f (-x + ε * I) + stieltjesTransform 1 f (-x - ε * I)))
        (𝓝[>] 0) (𝓝 L) := by
  sorry

/-! ### 3.3 Widder's real inversion operator -/

/-- **Widder's inversion operator** for `k ≥ 2`:
`L_{k,t}[F] = (-t)^{k-1} / (k! (k-2)!) · d^{2k-1}/dt^{2k-1} [t^k F(t)]`
(Widder, Definition 9, p. 345). For `k < 2` the value is unspecified. -/
def widderOperator (k : ℕ) (F : ℝ → E) (t : ℝ) : E :=
  ((-t) ^ (k - 1) / ((k ! : ℝ) * ((k - 2) ! : ℝ))) •
    iteratedDeriv (2 * k - 1) (fun x : ℝ ↦ x ^ k • F x) t

/-- On a convergent transform the operator is the improper integral of `f` against the kernel
`(2k-1)! t^{k-1} u^k / (k! (k-2)! (t+u)^{2k})` (Widder, p. 345). -/
theorem HasStieltjesTransform.tendsto_integral_widderKernel {f : ℝ → E} {s₀ : ℂ} {L : E}
    (h : HasStieltjesTransform 1 f s₀ L) (hs₀ : s₀ ∈ slitPlane) {k : ℕ} (hk : 2 ≤ k) {t : ℝ}
    (ht : 0 < t) :
    Tendsto (fun R : ℝ ↦ ∫ u in (0 : ℝ)..R,
        ((2 * k - 1) ! * t ^ (k - 1) * u ^ k / ((k ! : ℝ) * (k - 2) ! * (t + u) ^ (2 * k))) • f u)
      atTop (𝓝 (widderOperator k (fun x : ℝ ↦ stieltjesTransform 1 f x) t)) := by
  sorry

/-- Widder's inversion: `L_{k,t}[S f] → f(t)` as `k → ∞` at every Lebesgue point `t > 0` of `f`
(Widder, Theorem 9, p. 345). -/
theorem HasStieltjesTransform.tendsto_widderOperator {f : ℝ → E} {s₀ : ℂ} {L : E}
    (h : HasStieltjesTransform 1 f s₀ L) (hs₀ : s₀ ∈ slitPlane) {t : ℝ} (ht : 0 < t)
    (hleb : Tendsto (fun r : ℝ ↦ ⨍ y in Metric.closedBall t r, ‖f y - f t‖) (𝓝[>] 0) (𝓝 0)) :
    Tendsto (fun k : ℕ ↦ widderOperator k (fun x : ℝ ↦ stieltjesTransform 1 f x) t) atTop
      (𝓝 (f t)) := by
  sorry

#check @Complex.betaIntegral
#check @IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub

/-! ### 4.1 Abelian theorems -/

/-- **Abelian theorem** at infinity and at the origin. With
`c = Γ(ρ) / (Γ(γ) Γ(ρ-γ+1))`, `0 < γ ≤ ρ` and any `A`,
`limsup ‖s^γ S_ρ f (s) - A‖ ≤ limsup ‖(c t^{ρ-γ})⁻¹ ∫₀^t f - A‖`, as `s, t → ∞` and as
`s, t → 0+`, in `ℝ≥0∞` (Widder, Chapter V, Theorem 2a, pp. 183–184; Zayed, Theorem 8.7,
p. 184). -/
theorem limsup_enorm_rpow_smul_stieltjesTransform_sub_le {ρ γ : ℝ} {f : ℝ → E} {s₀ : ℂ} {L : E}
    (hγ : 0 < γ) (hγρ : γ ≤ ρ) (h : HasStieltjesTransform ρ f s₀ L) (hs₀ : s₀ ∈ slitPlane)
    (A : E) :
    limsup (fun s : ℝ ↦ ‖s ^ γ • stieltjesTransform ρ f s - A‖ₑ) atTop ≤
        limsup (fun t : ℝ ↦
          ‖((Real.Gamma ρ / (Real.Gamma γ * Real.Gamma (ρ - γ + 1))) * t ^ (ρ - γ))⁻¹ •
            (∫ u in (0 : ℝ)..t, f u) - A‖ₑ) atTop ∧
      limsup (fun s : ℝ ↦ ‖s ^ γ • stieltjesTransform ρ f s - A‖ₑ) (𝓝[>] 0) ≤
        limsup (fun t : ℝ ↦
          ‖((Real.Gamma ρ / (Real.Gamma γ * Real.Gamma (ρ - γ + 1))) * t ^ (ρ - γ))⁻¹ •
            (∫ u in (0 : ℝ)..t, f u) - A‖ₑ) (𝓝[>] 0) := by
  sorry

#check @Complex.Gamma_mul_Gamma_eq_betaIntegral

/-! ### 4.2 The Tauberian theorem -/

/-- For real `f` with `f(t) ≥ -K/t` (`t > 0`), if the transform converges and
`s S f (s) → A` as `s → ∞`, then `∫₀^∞ f = A` as an improper integral (Widder, Chapter V,
Theorem 5a, p. 199, after Hardy and Littlewood; Zayed, Theorem 8.8, p. 185). -/
theorem tendsto_integral_of_stieltjes_tauberian {f : ℝ → ℝ} {s₀ : ℂ} {L : ℂ}
    (h : HasStieltjesTransform 1 (fun t ↦ (f t : ℂ)) s₀ L) (hs₀ : s₀ ∈ slitPlane) {K : ℝ}
    (hK : ∀ t : ℝ, 0 < t → -K / t ≤ f t) {A : ℝ}
    (hA : Tendsto (fun s : ℝ ↦ (s : ℂ) * stieltjesTransform 1 (fun t ↦ (f t : ℂ)) s) atTop
      (𝓝 (A : ℂ))) :
    Tendsto (fun R : ℝ ↦ ∫ t in (0 : ℝ)..R, f t) atTop (𝓝 A) := by
  sorry

/-! ### 4.3 The expansion in moments -/

/-- If the moment primitive `∫₀^R t^n f(t) dt` is bounded by `C`, then the moments of order
`k < n` converge, the transform converges at `x > 0`, and
`‖S f (x) - ∑_{k<n} (-1)^k m_k x^{-k-1}‖ ≤ C x^{-n-1}` (King, (8.7)–(8.12), pp. 420–421;
Debnath–Bhatta, (9.10.2)–(9.10.3), p. 427). -/
theorem norm_stieltjesTransform_sub_sum_le {f : ℝ → E} (hf : LocallyIntegrableOn f (Ici 0))
    {n : ℕ} {C : ℝ} (hC : ∀ R : ℝ, 0 ≤ R → ‖∫ t in (0 : ℝ)..R, t ^ n • f t‖ ≤ C) {x : ℝ}
    (hx : 0 < x) :
    ∃ m : ℕ → E, (∀ k < n, Tendsto (fun R : ℝ ↦ ∫ t in (0 : ℝ)..R, t ^ k • f t) atTop (𝓝 (m k)))
      ∧ StieltjesConvergent 1 f x ∧
      ‖stieltjesTransform 1 f x - ∑ k ∈ Finset.range n, ((-1) ^ k * (x ^ (k + 1))⁻¹) • m k‖ ≤
        C * (x ^ (n + 1))⁻¹ := by
  sorry

/-! ### 5. Pairs -/

/-- `S_ρ [t^{β-1}] (z) = Γ(β) Γ(ρ-β) / Γ(ρ) · z^{β-ρ}` for `0 < Re β < ρ` (Debnath–Bhatta,
(9.11.3), p. 430; DLMF 2.6.4 for real `z`). -/
theorem hasStieltjesTransform_cpow {ρ : ℝ} {β z : ℂ} (hβ : 0 < β.re) (hβρ : β.re < ρ)
    (hz : z ∈ slitPlane) :
    HasStieltjesTransform ρ (fun t : ℝ ↦ (t : ℂ) ^ (β - 1)) z
      (Complex.Gamma β * Complex.Gamma (ρ - β) / Complex.Gamma ρ * z ^ (β - ρ)) := by
  sorry

/-- `S [1/(t² + a²)] (z) = (π z / (2a) - log(z/a)) / (z² + a²)` for `a > 0` and `z² + a² ≠ 0`
(King, (5.85), p. 266). -/
theorem hasStieltjesTransform_inv_sq_add_sq {a : ℝ} (ha : 0 < a) {z : ℂ} (hz : z ∈ slitPlane)
    (hz2 : z ^ 2 + (a : ℂ) ^ 2 ≠ 0) :
    HasStieltjesTransform 1 (fun t : ℝ ↦ (((t ^ 2 + a ^ 2)⁻¹ : ℝ) : ℂ)) z
      ((π * z / (2 * a) - Complex.log (z / a)) / (z ^ 2 + (a : ℂ) ^ 2)) := by
  sorry

/-- `S [sin(k√t)] (z) = π e^{-k√z}` and `S [cos(k√t)/√t] (z) = π e^{-k√z}/√z` for `k > 0`, with
the principal square root (Debnath–Bhatta, Example 9.7.3, p. 421). The first integral converges
only conditionally. -/
theorem hasStieltjesTransform_sin_sqrt {k : ℝ} (hk : 0 < k) {z : ℂ} (hz : z ∈ slitPlane) :
    HasStieltjesTransform 1 (fun t : ℝ ↦ ((Real.sin (k * Real.sqrt t) : ℝ) : ℂ)) z
        (π * Complex.exp (-k * z ^ (1 / 2 : ℂ))) ∧
      HasStieltjesTransform 1 (fun t : ℝ ↦ ((Real.cos (k * Real.sqrt t) / Real.sqrt t : ℝ) : ℂ)) z
        (π * Complex.exp (-k * z ^ (1 / 2 : ℂ)) / z ^ (1 / 2 : ℂ)) := by
  sorry

/-- `S_ρ [e^{-at}] (z) = a^{ρ-1} e^{az} Γ(1-ρ, az)` for `a > 0` and `ρ > 0`, with Tau Ceti's
principal upper incomplete Gamma function (Debnath–Bhatta, (9.11.4), p. 430, corrected). -/
theorem hasStieltjesTransform_exp_neg {ρ a : ℝ} (hρ : 0 < ρ) (ha : 0 < a) {z : ℂ}
    (hz : z ∈ slitPlane) :
    HasStieltjesTransform ρ (fun t : ℝ ↦ ((Real.exp (-(a * t)) : ℝ) : ℂ)) z
      ((a : ℂ) ^ ((ρ : ℂ) - 1) * Complex.exp (a * z) *
        Complex.upperIncompleteGamma (1 - ρ) (a * z)) := by
  sorry

#check @Complex.upperIncompleteGamma
#check @MeasureTheory.resolventTransform

end TauCetiRoadmap.StieltjesTransform

end

