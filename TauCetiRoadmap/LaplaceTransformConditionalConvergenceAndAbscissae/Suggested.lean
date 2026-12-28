import Mathlib
import TauCeti.Analysis.LaplaceTransform.Basic
import TauCeti.RingTheory.Polynomial.Laguerre.Basic

/-!
# The Laplace transform: conditional convergence and abscissae (target signatures)

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the prose corollaries of the README are targets of the same standing, stated in prose.

The improper (conditionally convergent) Laplace integral `∫₀^∞ e^{-st} f(t) dt` of a function
`f : ℝ → E` with values in a complex Banach space is `HasImproperLaplace f s F`: `f` is locally
integrable on `[0, ∞)` and the truncated integrals `∫₀^T e^{-st} f(t) dt` tend to `F`. Tau Ceti's
`TauCeti.HasLaplace` is the absolutely convergent transform; the bridge between the two is
`hasLaplace_iff_hasImproperLaplace_and_integrableOn`. The integrand is written
`Complex.exp (-s * t) • f t`, as in `TauCeti.HasLaplace`.

`improperLaplace f s` is the limit of the truncated integrals (`limUnder`); its value where the
improper integral diverges is unspecified, and no statement below uses it there. The abscissae
and the exponential growth bound are infima in `EReal` over sets of reals, so they take the values
`⊥` and `⊤` without junk.

The pairs of Layer 6 are stated for the absolutely convergent transform `TauCeti.HasLaplace`,
which is the stronger statement; their improper forms follow from the bridge.

`HasImproperLaplace.improperLaplace_eq` is proved here. Every other theorem is a target with a
`sorry` proof.

The uniqueness corollary of 4.1, the support theorem 4.2 and inversion by residues 4.3 are stated
for `E`-valued functions; they reduce to the scalar case by continuous linear functionals. The
integrated inversion formula 4.1, the Parseval formula 5.1 and the pairs of Layer 6 are scalar.

The prose corollaries of the README, one clause each, and why each is prose:
* 1.3, absolute convergence on `Re s ≥ Re s₀`: Tau Ceti's `integrableOn_of_re_le` and the
  definition of the infimum;
* 1.5, compact support gives an entire transform: `σ_c = ⊥` and `differentiableOn_improperLaplace`;
* 2.1, decay of absolutely convergent transforms in a half-plane: Tau Ceti's decay theorem after
  damping;
* 2.1, a polynomial equal to a transform is `0`: the sector limit on the real axis;
* 3.2, `o(e^{Re(s) t})` growth of the primitive and absolute convergence to the right: steps of
  the route of `HasImproperLaplace.primitive`;
* 4.1, uniqueness from equality on a half-plane, for `E`-valued functions: integrated inversion
  applied after continuous linear functionals, and Mathlib;
* 4.4, Post–Widder almost everywhere: Lebesgue differentiation;
* 5.1, two-sided Parseval: Tau Ceti's Plancherel theorem after damping;
* 6.1, `sinh` and `cosh`: the substitution `a ↦ ia`;
* 6.2, `t^ν log t` at complex rate, `log t`, and `t^ν e^{at}`: Tau Ceti's real-rate logarithmic
  Gamma moment with the identity theorem, its case `ν = 0`, and the complex Gamma integral with
  damping.

-/

noncomputable section

open MeasureTheory Filter Set Topology
open scoped Real

namespace TauCetiRoadmap.LaplaceTransformConditionalConvergenceAndAbscissae

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-! ## Layer 1: the improper transform, its half-plane and its abscissae -/

/-! ### 1.1 The improper transform and the bridge to `TauCeti.HasLaplace` -/

/-- `HasImproperLaplace f s F`: the Laplace integral `∫₀^∞ e^{-st} f(t) dt` converges as an
improper integral to `F`. That is, `f` is locally integrable on `[0, ∞)` and the truncated
integrals `∫₀^T e^{-st} f(t) dt` tend to `F` as `T → ∞`. Without the integrability conjunct the
interval integrals of a function such as `t ↦ 1/t` would all be the junk value `0`. -/
def HasImproperLaplace (f : ℝ → E) (s : ℂ) (F : E) : Prop :=
  LocallyIntegrableOn f (Ici 0) ∧
    Tendsto (fun T : ℝ ↦ ∫ t in (0 : ℝ)..T, Complex.exp (-s * t) • f t) atTop (𝓝 F)

/-- The improper Laplace integral of `f` converges at `s`. -/
def ImproperLaplaceConvergent (f : ℝ → E) (s : ℂ) : Prop :=
  ∃ F : E, HasImproperLaplace f s F

/-- The improper Laplace transform: the limit of the truncated integrals
`∫₀^T e^{-st} f(t) dt` as `T → ∞`. Its value is unspecified where the improper integral
diverges. -/
def improperLaplace (f : ℝ → E) (s : ℂ) : E :=
  limUnder atTop fun T : ℝ ↦ ∫ t in (0 : ℝ)..T, Complex.exp (-s * t) • f t

omit [CompleteSpace E] in
/-- The value of `improperLaplace` at a point of convergence (proved). -/
theorem HasImproperLaplace.improperLaplace_eq {f : ℝ → E} {s : ℂ} {F : E}
    (h : HasImproperLaplace f s F) : improperLaplace f s = F :=
  h.2.limUnder_eq

/-- **1.1, the bridge.** The absolutely convergent transform of Tau Ceti is the improper
transform together with absolute convergence. -/
theorem hasLaplace_iff_hasImproperLaplace_and_integrableOn {f : ℝ → E} {s : ℂ} {F : E} :
    TauCeti.HasLaplace f s F ↔
      HasImproperLaplace f s F ∧
        IntegrableOn (fun t : ℝ ↦ Complex.exp (-s * t) • f t) (Ioi 0) :=
  sorry

#check @TauCeti.HasLaplace
#check @TauCeti.hasLaplace_iff
#check @TauCeti.HasLaplace.unique
#check @TauCeti.HasLaplace.integrableOn_of_re_le
#check @MeasureTheory.intervalIntegral_tendsto_integral_Ioi

/-! ### 1.2 The representation through the bounded primitive -/

/-- **1.2, the fundamental representation** (Doetsch, Theorem 3.4; ABHN, Proposition 1.4.1). If
the improper transform converges at `s₀` and `φ(t) = ∫₀^t e^{-s₀u} f(u) du`, then for
`Re s > Re s₀` the transform of `φ` converges absolutely at `s - s₀`, the improper transform of
`f` converges at `s`, and `𝓛f(s) = (s - s₀) 𝓛φ(s - s₀)`. -/
theorem HasImproperLaplace.exists_hasLaplace_primitive {f : ℝ → E} {s₀ : ℂ} {F₀ : E}
    (h : HasImproperLaplace f s₀ F₀) {s : ℂ} (hs : s₀.re < s.re) :
    ∃ G : E,
      TauCeti.HasLaplace (fun t : ℝ ↦ ∫ u in (0 : ℝ)..t, Complex.exp (-s₀ * u) • f u)
          (s - s₀) G ∧
        HasImproperLaplace f s ((s - s₀) • G) :=
  sorry

/-! ### 1.3 The abscissae -/

/-- The abscissa of convergence `σ_c(f) ∈ [-∞, ∞]`: the infimum of the real `x` at which the
improper Laplace integral of `f` converges. It is `⊤` when the integral converges at no real
point and `⊥` when it converges at every real point. -/
def laplaceAbscissaOfConv (f : ℝ → E) : EReal :=
  sInf (Real.toEReal '' {x : ℝ | ImproperLaplaceConvergent f x})

/-- The abscissa of absolute convergence `σ_a(f) ∈ [-∞, ∞]`: the infimum of the real `x` at which
`t ↦ e^{-xt} f(t)` is integrable on `(0, ∞)`. -/
def laplaceAbscissaOfAbsConv (f : ℝ → E) : EReal :=
  sInf (Real.toEReal '' {x : ℝ |
    IntegrableOn (fun t : ℝ ↦ Complex.exp (-(x : ℂ) * t) • f t) (Ioi 0)})

/-- **1.3, the half-plane of convergence** (Doetsch, Theorem 3.5; ABHN, Proposition 1.4.1):
convergence for `Re s > σ_c`. -/
theorem improperLaplaceConvergent_of_laplaceAbscissaOfConv_lt {f : ℝ → E} {s : ℂ}
    (h : laplaceAbscissaOfConv f < (s.re : EReal)) : ImproperLaplaceConvergent f s :=
  sorry

/-- **1.3, the half-plane of convergence**: divergence for `Re s < σ_c`. -/
theorem not_improperLaplaceConvergent_of_lt_laplaceAbscissaOfConv {f : ℝ → E} {s : ℂ}
    (h : (s.re : EReal) < laplaceAbscissaOfConv f) : ¬ ImproperLaplaceConvergent f s :=
  sorry

/-- **1.3, comparison of the abscissae** (Doetsch, §3): `σ_c ≤ σ_a`. -/
theorem laplaceAbscissaOfConv_le_laplaceAbscissaOfAbsConv (f : ℝ → E) :
    laplaceAbscissaOfConv f ≤ laplaceAbscissaOfAbsConv f :=
  sorry

/-- **1.3, comparison of the abscissae**: `σ_c = σ_a` for a function that is nonnegative almost
everywhere on `(0, ∞)`. -/
theorem laplaceAbscissaOfConv_eq_laplaceAbscissaOfAbsConv_of_nonneg {f : ℝ → ℝ}
    (hf : 0 ≤ᵐ[volume.restrict (Ioi 0)] f) :
    laplaceAbscissaOfConv (fun t : ℝ ↦ (f t : ℂ)) =
      laplaceAbscissaOfAbsConv (fun t : ℝ ↦ (f t : ℂ)) :=
  sorry

/-- Doetsch's example (Doetsch, §3, p. 18): `0` on `[0, log log 3)` and
`(-1)ⁿ exp(eᵗ/2)` on `[log log n, log log (n + 1))` for `n ≥ 3`; on that interval
`n = ⌊exp (exp t)⌋`. The values for `t < 0` are `0` and play no role. -/
def doetschExample (t : ℝ) : ℝ :=
  if t < Real.log (Real.log 3) then 0
  else (-1) ^ ⌊Real.exp (Real.exp t)⌋₊ * Real.exp (Real.exp t / 2)

/-- **1.3, Doetsch's example**: the improper transform converges everywhere and absolutely
nowhere. -/
theorem abscissae_doetschExample :
    laplaceAbscissaOfConv (fun t : ℝ ↦ (doetschExample t : ℂ)) = ⊥ ∧
      laplaceAbscissaOfAbsConv (fun t : ℝ ↦ (doetschExample t : ℂ)) = ⊤ :=
  sorry

/-! ### 1.4 The abscissa and the growth of the primitive -/

/-- The exponential growth bound `ω(g) ∈ [-∞, ∞]` of `g` on `[0, ∞)` (ABHN, §1.4, (1.10)): the
infimum of the real `ω` for which `‖g(t)‖ ≤ C e^{ωt}` for all `t ≥ 0` and some `C`. -/
def expGrowthBound {F : Type*} [Norm F] (g : ℝ → F) : EReal :=
  sInf (Real.toEReal '' {ω : ℝ | ∃ C : ℝ, ∀ t : ℝ, 0 ≤ t → ‖g t‖ ≤ C * Real.exp (ω * t)})

/-- **1.4, the abscissa as a growth bound** (ABHN, Theorem 1.4.3). Let `Φ(t) = ∫₀^t f`. If
`Φ(t) → c`, then `σ_c = ω(Φ - c)`; if `Φ` has no limit, then `σ_c = ω(Φ)`. -/
theorem laplaceAbscissaOfConv_eq_expGrowthBound {f : ℝ → E}
    (hf : LocallyIntegrableOn f (Ici 0)) :
    (∀ c : E, Tendsto (fun t : ℝ ↦ ∫ u in (0 : ℝ)..t, f u) atTop (𝓝 c) →
        laplaceAbscissaOfConv f = expGrowthBound fun t : ℝ ↦ (∫ u in (0 : ℝ)..t, f u) - c) ∧
      ((¬ ∃ c : E, Tendsto (fun t : ℝ ↦ ∫ u in (0 : ℝ)..t, f u) atTop (𝓝 c)) →
        laplaceAbscissaOfConv f = expGrowthBound fun t : ℝ ↦ ∫ u in (0 : ℝ)..t, f u) :=
  sorry

/-! ### 1.5 Holomorphy and differentiation of the transform -/

/-- **1.5, holomorphy** (Doetsch, Theorem 6.1; ABHN, Theorem 1.5.1): the improper transform is
holomorphic on `Re s > σ_c`. -/
theorem differentiableOn_improperLaplace (f : ℝ → E) :
    DifferentiableOn ℂ (improperLaplace f) {s : ℂ | laplaceAbscissaOfConv f < (s.re : EReal)} :=
  sorry

/-- **1.5, the derivatives** (Doetsch, Theorem 6.1; ABHN, Theorem 1.5.1): for `Re s > σ_c` the
improper transform of `(-t)ⁿ f(t)` converges at `s` to the `n`-th derivative of the improper
transform of `f`. -/
theorem hasImproperLaplace_neg_pow_smul_iteratedDeriv {f : ℝ → E} {s : ℂ}
    (hs : laplaceAbscissaOfConv f < (s.re : EReal)) (n : ℕ) :
    HasImproperLaplace (fun t : ℝ ↦ (-(t : ℂ)) ^ n • f t) s
      (iteratedDeriv n (improperLaplace f) s) :=
  sorry

#check @TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv
#check @TauCeti.differentiableOn_of_hasLaplace_re_gt
#check @TendstoLocallyUniformlyOn.differentiableOn
#check @TendstoLocallyUniformlyOn.deriv

/-! ## Layer 2: behaviour at infinity -/

/-! ### 2.1 Decay in sectors -/

/-- **2.1, decay in sectors** (Doetsch, Theorem 23.2 with its Supplement). If the improper
transform converges somewhere, it tends to `0` as `|s| → ∞` in every sector
`δ |s - z₀| ≤ Re (s - z₀)`, `δ > 0`, with arbitrary vertex `z₀`. The absolutely convergent case
in a closed half-plane is Tau Ceti's `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact`
(module `TauCeti.Analysis.LaplaceTransform.Decay`). -/
theorem ImproperLaplaceConvergent.tendsto_improperLaplace_sector {f : ℝ → E} {s₀ : ℂ}
    (hf : ImproperLaplaceConvergent f s₀) (z₀ : ℂ) {δ : ℝ} (hδ : 0 < δ) :
    Tendsto (improperLaplace f) (cocompact ℂ ⊓ 𝓟 {s : ℂ | δ * ‖s - z₀‖ ≤ (s - z₀).re})
      (𝓝 0) :=
  sorry

/-! ### 2.2 Growth on vertical lines -/

/-- **2.2, growth on vertical lines** (Doetsch, Theorem 23.8). If the improper transform
converges at `s₀`, then `𝓛f(x + iy) = o(|y|)` as `|y| → ∞`, uniformly in `x ≥ Re s₀ + ε`. The
route uses `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact` for the uniformity. -/
theorem ImproperLaplaceConvergent.norm_improperLaplace_le_mul_abs_im {f : ℝ → E} {s₀ : ℂ}
    (hf : ImproperLaplaceConvergent f s₀) {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    ∃ Y : ℝ, ∀ s : ℂ, s₀.re + ε ≤ s.re → Y ≤ |s.im| → ‖improperLaplace f s‖ ≤ η * |s.im| :=
  sorry

/-! ## Layer 3: operational rules -/

/-! ### 3.1 Linear substitutions -/

/-- **3.1, dilation** (Doetsch, Theorem 7.1). -/
theorem hasImproperLaplace_comp_mul_left_iff {f : ℝ → E} {s : ℂ} {F : E} {a : ℝ} (ha : 0 < a) :
    HasImproperLaplace (fun t : ℝ ↦ f (a * t)) s ((a⁻¹ : ℂ) • F) ↔
      HasImproperLaplace f (s / a) F :=
  sorry

/-- **3.1, damping** (Doetsch, Theorem 7.7). -/
theorem hasImproperLaplace_cexp_mul_smul_iff {f : ℝ → E} {s w : ℂ} {F : E} :
    HasImproperLaplace (fun t : ℝ ↦ Complex.exp (w * t) • f t) s F ↔
      HasImproperLaplace f (s - w) F :=
  sorry

/-- **3.1, delay** (Doetsch, Theorem 7.2). -/
theorem hasImproperLaplace_indicator_comp_sub_iff {f : ℝ → E} {s : ℂ} {F : E} {b : ℝ}
    (hb : 0 ≤ b) :
    HasImproperLaplace ((Ici b).indicator fun t ↦ f (t - b)) s (Complex.exp (-s * b) • F) ↔
      HasImproperLaplace f s F :=
  sorry

/-- **3.1, advance** (Doetsch, Theorem 7.5). -/
theorem hasImproperLaplace_comp_add_iff {f : ℝ → E} {s : ℂ} {F : E} {b : ℝ} (hb : 0 ≤ b)
    (hf : IntervalIntegrable f volume 0 b) :
    HasImproperLaplace (fun t : ℝ ↦ f (t + b)) s
        (Complex.exp (s * b) • (F - ∫ t in (0 : ℝ)..b, Complex.exp (-s * t) • f t)) ↔
      HasImproperLaplace f s F :=
  sorry

#check @TauCeti.hasLaplace_comp_mul_left_iff
#check @TauCeti.hasLaplace_cexp_mul_smul_iff
#check @TauCeti.HasLaplace.indicator_Ici_comp_sub_right
#check @intervalIntegral.integral_comp_mul_left
#check @intervalIntegral.integral_comp_add_right

/-! ### 3.2 Integration of the original -/

/-- **3.2, integration** (Doetsch, Theorem 8.1, adapted from real to complex points): if the
improper transform converges at `s` with `Re s > 0`, the improper transform of the primitive
`Φ(t) = ∫₀^t f` converges at `s` to `𝓛f(s)/s`. -/
theorem HasImproperLaplace.primitive {f : ℝ → E} {s : ℂ} {F : E}
    (h : HasImproperLaplace f s F) (hs : 0 < s.re) :
    HasImproperLaplace (fun t : ℝ ↦ ∫ u in (0 : ℝ)..t, f u) s (s⁻¹ • F) :=
  sorry

/-! ### 3.3 Differentiation of the original -/

/-- **3.3, the differentiation rule** (Doetsch, Theorems 9.1–9.3). Let `g 0, …, g n` satisfy
`g k t = g k u + ∫_u^t g (k+1)` for `0 < u ≤ t` and `k < n`, and let the improper transform of
`g n` converge at a real `x₀ > 0`. Then the limits `c k = g k (0+)` exist for `k < n`, the
improper transform of `g 0` converges at `x₀` and on `Re s > x₀`, and there
`𝓛(g n)(s) = sⁿ 𝓛(g 0)(s) - ∑_{k<n} s^{n-1-k} c k`. The route uses the transform of a constant,
Tau Ceti's `TauCeti.hasLaplace_const` (module `TauCeti.Analysis.LaplaceTransform.Elementary`). -/
theorem improperLaplace_eq_pow_smul_sub_sum {n : ℕ} {g : ℕ → ℝ → E} {x₀ : ℝ} (hx₀ : 0 < x₀)
    (hg : ∀ k < n, ∀ u t : ℝ, 0 < u → u ≤ t → g k t = g k u + ∫ τ in u..t, g (k + 1) τ)
    (hn : ImproperLaplaceConvergent (g n) x₀) :
    ∃ c : ℕ → E, (∀ k < n, Tendsto (g k) (𝓝[>] 0) (𝓝 (c k))) ∧
      ∀ s : ℂ, (s = x₀ ∨ x₀ < s.re) →
        ImproperLaplaceConvergent (g 0) s ∧
          improperLaplace (g n) s =
            s ^ n • improperLaplace (g 0) s - ∑ k ∈ Finset.range n, s ^ (n - 1 - k) • c k :=
  sorry

#check @TauCeti.hasLaplace_deriv_of_primitive

/-! ### 3.4 Convolution -/

/-- **3.4, the extended convolution theorem** (Doetsch, Theorem 10.4): if the transform of `f₁`
converges absolutely at `s` and the improper transform of `f₂` converges at `s`, the improper
transform of the convolution `∫₀^t f₁(u) f₂(t - u) du` converges at `s` to the product. -/
theorem HasImproperLaplace.posConvolution {f₁ : ℝ → ℂ} {f₂ : ℝ → E} {s : ℂ} {F₁ : ℂ} {F₂ : E}
    (h₁ : TauCeti.HasLaplace f₁ s F₁) (h₂ : HasImproperLaplace f₂ s F₂) :
    HasImproperLaplace (MeasureTheory.posConvolution f₁ f₂ (ContinuousLinearMap.lsmul ℝ ℂ)) s
      (F₁ • F₂) :=
  sorry

#check @MeasureTheory.posConvolution
#check @MeasureTheory.integral_posConvolution
#check @MeasureTheory.integral_integral_swap

/-! ## Layer 4: inversion and uniqueness -/

/-! ### 4.1 The integrated inversion formula -/

/-- **4.1, the integrated inversion formula** (Doetsch, Theorem 27.1). If the improper transform
of `f` converges at a real `x₀ ≥ 0` and `x > x₀`, the principal-value Bromwich integral of
`𝓛f(s)/s` along `Re s = x` is `∫₀^t f` for `t ≥ 0` and `0` for `t < 0`. -/
theorem ImproperLaplaceConvergent.tendsto_bromwich_div {f : ℝ → ℂ} {x₀ x : ℝ} (hx₀ : 0 ≤ x₀)
    (hf : ImproperLaplaceConvergent f x₀) (hx : x₀ < x) (t : ℝ) :
    Tendsto (fun T : ℝ ↦ (2 * π : ℂ)⁻¹ * ∫ y in -T..T,
        Complex.exp (((x : ℂ) + y * Complex.I) * t) *
          (((x : ℂ) + y * Complex.I)⁻¹ * improperLaplace f ((x : ℂ) + y * Complex.I)))
      atTop (𝓝 (if 0 ≤ t then ∫ τ in (0 : ℝ)..t, f τ else 0)) :=
  sorry

#check @MeasureTheory.ae_eq_zero_of_forall_setIntegral_eq_of_sigmaFinite

/-! ### 4.2 Functions vanishing on a half-line -/

/-- **4.2, functions vanishing on a half-line** (Doetsch, Theorem 27.3, for scalar `f`; the
`E`-valued case by continuous linear functionals). Let the improper transform of `f` converge
somewhere and `h ≥ 0`. Then `f = 0` a.e. on `(h, ∞)` if and only if
there is an entire `G` equal to the improper transform on `Re s > σ_c` with `‖G(x + iy)‖ ≤ C` and
`‖G(-x + iy)‖ ≤ C e^{hx}` for `x ≥ 0`. -/
theorem ae_eq_zero_Ioi_iff_exists_entire {f : ℝ → E} {s₀ : ℂ} {h : ℝ} (hh : 0 ≤ h)
    (hf : ImproperLaplaceConvergent f s₀) :
    (∀ᵐ t ∂(volume.restrict (Ioi h)), f t = 0) ↔
      ∃ G : ℂ → E, Differentiable ℂ G ∧
        (∀ s : ℂ, laplaceAbscissaOfConv f < (s.re : EReal) → G s = improperLaplace f s) ∧
        ∃ C : ℝ, ∀ x : ℝ, 0 ≤ x → ∀ y : ℝ,
          ‖G (x + y * Complex.I)‖ ≤ C ∧ ‖G (-x + y * Complex.I)‖ ≤ C * Real.exp (h * x) :=
  sorry

#check @Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable
#check @PhragmenLindelof.right_half_plane_of_tendsto_zero_on_real

/-! ### 4.3 The residue form of the inversion formula -/

/-- **4.3, inversion by residues** (Schiff, Theorem 4.3; Doetsch, Theorem 24.4; for scalar `f`,
the `E`-valued case by continuous linear functionals). Let the
transform of `f` converge absolutely on `Re s > x₀`, with values `F s`; let `F` be holomorphic
off a finite set `Z`, with `‖F s‖ ≤ M ‖s‖^{-p}` for `‖s‖ ≥ R` and some `p > 0`. At a point
`t > 0` where `f` is continuous and of bounded variation nearby, `f(t)` is the sum over `Z` of
the residues of `e^{ts} F(s)`, written as circle integrals of radius `r`. -/
theorem eq_sum_circleIntegral_of_hasLaplace {f : ℝ → E} {F : ℂ → E} {Z : Finset ℂ}
    {x₀ p M R r t δ : ℝ} (hf : ∀ s : ℂ, x₀ < s.re → TauCeti.HasLaplace f s (F s))
    (hF : DifferentiableOn ℂ F (↑Z)ᶜ) (hp : 0 < p)
    (hM : ∀ s : ℂ, R ≤ ‖s‖ → ‖F s‖ ≤ M * ‖s‖ ^ (-p)) (hr : 0 < r)
    (hZ : (Z : Set ℂ).PairwiseDisjoint fun w ↦ Metric.closedBall w r) (ht : 0 < t)
    (hδ : 0 < δ) (hδt : δ < t) (hfc : ContinuousAt f t)
    (hbv : BoundedVariationOn f (Icc (t - δ) (t + δ))) :
    f t = ∑ w ∈ Z, (2 * π * Complex.I)⁻¹ • ∮ u in C(w, r), Complex.exp (t * u) • F u :=
  sorry

#check @Complex.two_pi_I_inv_smul_circleIntegral_sub_inv_smul_of_differentiable_on_off_countable
#check @ContinuousLinearMap.hasLaplace
#check @ContinuousLinearMap.intervalIntegral_comp_comm
#check @SeparatingDual.eq_iff_forall_dual_eq
#check @LipschitzOnWith.comp_boundedVariationOn
#check @AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq

/-! ### 4.4 Real inversion (Post–Widder) -/

/-- **4.4, the Post–Widder formula** (ABHN, Theorem 1.7.7). If the improper transform of `f`
converges somewhere, then at every Lebesgue point `t > 0` of `f`,
`f(t) = lim_k (-1)ᵏ/k! (k/t)^{k+1} F⁽ᵏ⁾(k/t)`, with `F` the transform restricted to real
arguments. For Lipschitz `f` with absolutely convergent transform, Tau Ceti's
`TauCeti.norm_smul_iteratedDeriv_sub_le_of_hasLaplace` (module
`TauCeti.Analysis.LaplaceTransform.PostWidder`) bounds the error. -/
theorem ImproperLaplaceConvergent.tendsto_postWidder {f : ℝ → E} {s₀ : ℂ}
    (hf : ImproperLaplaceConvergent f s₀) {t : ℝ} (ht : 0 < t)
    (hleb : Tendsto (fun h : ℝ ↦ h⁻¹ * ∫ u in t..t + h, ‖f u - f t‖) (𝓝[≠] 0) (𝓝 0)) :
    Tendsto (fun k : ℕ ↦ ((-1) ^ k / (k.factorial : ℝ) * (k / t) ^ (k + 1)) •
        iteratedDeriv k (fun x : ℝ ↦ improperLaplace f (x : ℂ)) (k / t))
      atTop (𝓝 (f t)) :=
  sorry

#check @IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub

/-! ## Layer 5: the Parseval formula -/

/-- **5.1, the one-sided Parseval formula** (Doetsch, Theorems 31.7 and 31.8). If `f` is a.e.
strongly measurable on `(0, ∞)` and `e^{-2x₂t} |f(t)|²` is integrable there, then for `x > x₂`
the transform converges absolutely on the line `Re s = x`, its squared modulus is integrable
along the line, and `∫₀^∞ e^{-2xt} |f(t)|² dt = ∫_ℝ |F(x + 2πiξ)|² dξ`. The route is Tau Ceti's
`TauCeti.HasLaplace.fourierIntegral_probChar_eq` (module
`TauCeti.Analysis.LaplaceTransform.Fourier`) and Plancherel on `L¹ ∩ L²`,
`MeasureTheory.Integrable.eLpNorm_fourier_two_eq` (module `TauCeti.Analysis.Fourier.LpSpace`). -/
theorem integral_norm_sq_laplace {f : ℝ → ℂ} {x₂ x : ℝ}
    (hm : AEStronglyMeasurable f (volume.restrict (Ioi 0)))
    (h : IntegrableOn (fun t : ℝ ↦ Real.exp (-2 * x₂ * t) * ‖f t‖ ^ 2) (Ioi 0)) (hx : x₂ < x) :
    ∃ F : ℝ → ℂ, (∀ ξ : ℝ, TauCeti.HasLaplace f ((x : ℂ) + 2 * π * ξ * Complex.I) (F ξ)) ∧
      Integrable (fun ξ : ℝ ↦ ‖F ξ‖ ^ 2) ∧
      ∫ t in Ioi 0, Real.exp (-2 * x * t) * ‖f t‖ ^ 2 = ∫ ξ : ℝ, ‖F ξ‖ ^ 2 :=
  sorry

/-! ## Layer 6: elementary pairs -/

/-- **6.1, the sine pair** (Oberhettinger–Badii, 7.1). The route is the exponential pair, Tau
Ceti's `TauCeti.hasLaplace_cexp_mul` (module `TauCeti.Analysis.LaplaceTransform.Elementary`); the
real-rate sine integral is Tau Ceti's `TauCeti.integral_Ioi_exp_neg_mul_mul_sin` (module
`TauCeti.MeasureTheory.Integral.RpowLaplace`). -/
theorem hasLaplace_sin {a s : ℂ} (hs : |a.im| < s.re) :
    TauCeti.HasLaplace (fun t : ℝ ↦ Complex.sin (a * t)) s (a / (s ^ 2 + a ^ 2)) :=
  sorry

/-- **6.1, the cosine pair** (Oberhettinger–Badii, 7.2). -/
theorem hasLaplace_cos {a s : ℂ} (hs : |a.im| < s.re) :
    TauCeti.HasLaplace (fun t : ℝ ↦ Complex.cos (a * t)) s (s / (s ^ 2 + a ^ 2)) :=
  sorry

/-! The logarithmic pairs of 6.2 are prose corollaries of Tau Ceti's logarithmic Gamma moment
`Complex.integral_cpow_mul_log_mul_exp_neg_mul_Ioi` and the integrability
`Complex.integrableOn_cpow_mul_log_pow_mul_exp_neg_mul_Ioi` (module
`TauCeti.Analysis.SpecialFunctions.Gamma.IntegralComplexRate`); `Complex.digamma` is `Γ′/Γ`. -/

#check @Complex.digamma
#check @Complex.digamma_one

/-- **6.3, the Laguerre pair** (Doetsch, table no. 25; Oberhettinger–Badii, 11.40): the
transform of the Laguerre polynomial `Lₙ` is `(s - 1)ⁿ / s^{n+1}` for `Re s > 0`. The route uses
the power pair, Tau Ceti's `TauCeti.hasLaplace_pow`. -/
theorem hasLaplace_laguerre (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    TauCeti.HasLaplace (fun t : ℝ ↦ (Polynomial.laguerre (0 : ℂ) n).eval (t : ℂ)) s
      ((s - 1) ^ n / s ^ (n + 1)) :=
  sorry

#check @Polynomial.laguerre

end TauCetiRoadmap.LaplaceTransformConditionalConvergenceAndAbscissae
