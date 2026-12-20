import Mathlib
import TauCeti.Analysis.LaplaceTransform.Basic
import TauCeti.Analysis.Asymptotics.Expansion.Basic

/-!
# Abelian and Tauberian theorems for Laplace integrals (target signatures)

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the prose corollaries of the README are targets of the same standing, stated in prose.

The improper Laplace integral is the one of the roadmap
LaplaceTransformConditionalConvergenceAndAbscissae (§1.1); its three definitions are copied below
verbatim, with a docstring naming the source, so that this file imports only Mathlib and Tau Ceti.
`TauCeti.HasLaplace` is the absolutely convergent transform. The integrand is
`Complex.exp (-s * t) • f t`.

Sectors. At infinity the sector `|arg s| ≤ arccos δ` is the filter
`cocompact ℂ ⊓ 𝓟 {s | δ * ‖s‖ ≤ s.re}` with `δ > 0`; at the origin it is
`𝓝[{s | s ≠ 0 ∧ δ * ‖s‖ ≤ s.re}] 0`. Powers `s ^ w` are principal (`Complex.cpow`).
Asymptotic expansions are Tau Ceti's `Asymptotics.HasAsymptoticExpansion`: for every `N` the
remainder after `N` terms is `O` of the `N`-th scale function.

The Widder norm takes values in `ℝ≥0∞`, so that a function with unbounded weighted derivatives
has norm `⊤` and not the junk value `0` of a real supremum over an unbounded set.

The prose corollaries of the README, one clause each, and why each is prose:
* 1.1, `s F(s) → f(0+)`: the case `ν = 0`;
* 1.1, the initial value of a derivative: 1.1 applied to `f⁽ⁿ⁾` and the differentiation rule of
  LaplaceTransformConditionalConvergenceAndAbscissae §3.3;
* 1.3, Doetsch's logarithmic expansion (one factor `log(1/t)`, real exponents, real `s`): the
  route of 1.3 with Tau Ceti's logarithmic Watson remainder;
* 2.1, the final value theorem in the sector and the Cesàro form: 2.1 applied to the primitive,
  with the integration rule of LaplaceTransformConditionalConvergenceAndAbscissae §3.2 (and its
  §1.4 for convergence in the Cesàro form);
* 2.1, the shifted form at a vertex `s₀`: damping;
* 3.3, ABHN's Theorem 4.2.15: 3.3 applied to the primitive;
* 3.4, Tauber's `o(1/t)` theorem: the case of 3.4 with Cesàro means of an `o(1)` function;
* 3.6, Karamata's theorem for functions and in Cesàro form: the measure form of
  InfinitelyDivisibleLawsAndTriangularArrays §6.4 with `μ = g dt` (and `L` measurable for the
  form at the origin);
* 6.1, `erfc(a/(2√t))`: the integration rule applied to 6.1;
* 6.2, Doetsch's converse counterexample: 6.2 at `a = √2 (1 ∓ i)`;
* 6.4, the Laplace forms of the Bessel pairs, corollaries of SpecialFunctionsBessel §11.2 with
  the elementary Gauss functions, and `J₀ ∗ J₀ = sin` by the convolution rule; they are not owned
  targets.
-/

noncomputable section

open MeasureTheory Filter Set Topology Asymptotics
open scoped Real ENNReal NNReal ContDiff

namespace TauCetiRoadmap.AbelianAndTauberianTheoremsForLaplaceIntegrals

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-! ## The improper Laplace integral (copied) -/

/-- Copied verbatim from LaplaceTransformConditionalConvergenceAndAbscissae §1.1.
`HasImproperLaplace f s F`: the Laplace integral `∫₀^∞ e^{-st} f(t) dt` converges as an
improper integral to `F`. That is, `f` is locally integrable on `[0, ∞)` and the truncated
integrals `∫₀^T e^{-st} f(t) dt` tend to `F` as `T → ∞`. Without the integrability conjunct the
interval integrals of a function such as `t ↦ 1/t` would all be the junk value `0`. -/
def HasImproperLaplace (f : ℝ → E) (s : ℂ) (F : E) : Prop :=
  LocallyIntegrableOn f (Ici 0) ∧
    Tendsto (fun T : ℝ ↦ ∫ t in (0 : ℝ)..T, Complex.exp (-s * t) • f t) atTop (𝓝 F)

/-- Copied verbatim from LaplaceTransformConditionalConvergenceAndAbscissae §1.1.
The improper Laplace integral of `f` converges at `s`. -/
def ImproperLaplaceConvergent (f : ℝ → E) (s : ℂ) : Prop :=
  ∃ F : E, HasImproperLaplace f s F

/-- Copied verbatim from LaplaceTransformConditionalConvergenceAndAbscissae §1.1.
The improper Laplace transform: the limit of the truncated integrals
`∫₀^T e^{-st} f(t) dt` as `T → ∞`. Its value is unspecified where the improper integral
diverges. -/
def improperLaplace (f : ℝ → E) (s : ℂ) : E :=
  limUnder atTop fun T : ℝ ↦ ∫ t in (0 : ℝ)..T, Complex.exp (-s * t) • f t

#check @TauCeti.HasLaplace
#check @TauCeti.differentiableOn_of_hasLaplace_re_gt
#check @Asymptotics.HasAsymptoticExpansion
#check @Asymptotics.HasAsymptoticExpansion.isLittleO

/-! ## Layer 1: Abelian theorems as `s → ∞` -/

/-! ### 1.1 The initial value theorem -/

/-- **1.1, the Abelian theorem at infinity** (Doetsch, Theorems 33.3 and 33.4; ABHN, Propositions
4.1.3 and 4.1.4(b), for real `s`). If the improper transform converges somewhere, `Re ν > -1` and
`t^{-ν} f(t) → A` as `t → 0+`, then `s^{ν+1} 𝓛f(s) → Γ(ν + 1) A` as `s → ∞` in every sector
`δ |s| ≤ Re s`, `δ > 0`. -/
theorem ImproperLaplaceConvergent.tendsto_cpow_smul_improperLaplace {f : ℝ → E} {s₀ ν : ℂ}
    {A : E} (hf : ImproperLaplaceConvergent f s₀) (hν : -1 < ν.re)
    (hA : Tendsto (fun t : ℝ ↦ (t : ℂ) ^ (-ν) • f t) (𝓝[>] 0) (𝓝 A)) {δ : ℝ} (hδ : 0 < δ) :
    Tendsto (fun s : ℂ ↦ s ^ (ν + 1) • improperLaplace f s)
      (cocompact ℂ ⊓ 𝓟 {s : ℂ | δ * ‖s‖ ≤ s.re}) (𝓝 (Complex.Gamma (ν + 1) • A)) :=
  sorry

/-! ### 1.2 The logarithmic Abelian theorem -/

/-- **1.2, the logarithmic Abelian theorem** (Doetsch, Theorem 33.6, adapted). If the improper
transform converges somewhere, `β > -1` is real and `f(t) / (t^β log(1/t)) → A` as `t → 0+`,
then `x^{β+1} 𝓛f(x) / log x → Γ(β + 1) A` as real `x → ∞`. -/
theorem ImproperLaplaceConvergent.tendsto_rpow_div_log_smul_improperLaplace {f : ℝ → E}
    {s₀ : ℂ} {β : ℝ} {A : E} (hf : ImproperLaplaceConvergent f s₀) (hβ : -1 < β)
    (hA : Tendsto (fun t : ℝ ↦ ((t ^ β * Real.log t⁻¹ : ℝ) : ℂ)⁻¹ • f t) (𝓝[>] 0) (𝓝 A)) :
    Tendsto (fun x : ℝ ↦ ((x ^ (β + 1) / Real.log x : ℝ) : ℂ) • improperLaplace f x) atTop
      (𝓝 ((Real.Gamma (β + 1) : ℂ) • A)) :=
  sorry

/-! ### 1.3 Watson's lemma for a conditionally convergent integral -/

/-- **1.3, Watson's lemma under conditional convergence** (Doetsch, Theorem 33.7). If the
improper transform converges somewhere and `f` has the asymptotic expansion `∑ c_n t^{ν_n}` as
`t → 0+`, with `-1 < Re ν₀ < Re ν₁ < ⋯`, then `𝓛f` has the expansion
`∑ Γ(ν_n + 1) c_n s^{-ν_n-1}` as `s → ∞` in every sector `δ |s| ≤ Re s`, `δ > 0`. -/
theorem ImproperLaplaceConvergent.hasAsymptoticExpansion_improperLaplace {f : ℝ → E} {s₀ : ℂ}
    (hf : ImproperLaplaceConvergent f s₀) {ν : ℕ → ℂ} (hν₀ : -1 < (ν 0).re)
    (hν : StrictMono fun n ↦ (ν n).re) {c : ℕ → E}
    (hexp : HasAsymptoticExpansion (𝓝[>] 0) (fun n (t : ℝ) ↦ (t : ℂ) ^ ν n) c f)
    {δ : ℝ} (hδ : 0 < δ) :
    HasAsymptoticExpansion (cocompact ℂ ⊓ 𝓟 {s : ℂ | δ * ‖s‖ ≤ s.re})
      (fun n s ↦ s ^ (-(ν n + 1))) (fun n ↦ Complex.Gamma (ν n + 1) • c n)
      (improperLaplace f) :=
  sorry

/-! ## Layer 2: Abelian theorems as `s → 0` -/

/-! ### 2.1 The Abelian theorem at the origin -/

/-- **2.1, the Abelian theorem at the origin** (Doetsch, Theorem 34.1). If `f` is locally
integrable on `[0, ∞)`, `Re ν > -1` and `t^{-ν} f(t) → A` as `t → ∞`, then the transform
converges absolutely on `Re s > 0`, and `s^{ν+1} 𝓛f(s) → Γ(ν + 1) A` as `s → 0` in every sector
`δ |s| ≤ Re s`, `δ > 0`. -/
theorem tendsto_cpow_smul_improperLaplace_nhdsZero {f : ℝ → E} {ν : ℂ} {A : E}
    (hf : LocallyIntegrableOn f (Ici 0)) (hν : -1 < ν.re)
    (hA : Tendsto (fun t : ℝ ↦ (t : ℂ) ^ (-ν) • f t) atTop (𝓝 A)) {δ : ℝ} (hδ : 0 < δ) :
    (∀ s : ℂ, 0 < s.re → IntegrableOn (fun t : ℝ ↦ Complex.exp (-s * t) • f t) (Ioi 0)) ∧
      Tendsto (fun s : ℂ ↦ s ^ (ν + 1) • improperLaplace f s)
        (𝓝[{s : ℂ | s ≠ 0 ∧ δ * ‖s‖ ≤ s.re}] 0) (𝓝 (Complex.Gamma (ν + 1) • A)) :=
  sorry

/-! ## Layer 3: Tauberian theorems as `x → 0+` -/

/-! ### 3.1 Bounded functions: from Abel to Cesàro means -/

/-- **3.1, Abel to Cesàro for bounded functions** (ABHN, Theorem 4.2.7). If `f` is locally
integrable on `[0, ∞)` and bounded on `[τ, ∞)`, the transform converges absolutely for `x > 0`;
if moreover `x 𝓛f(x) → A` as real `x → 0+`, then `t⁻¹ ∫₀^t f → A`. -/
theorem tendsto_average_of_tendsto_smul_improperLaplace {f : ℝ → E} {τ M : ℝ} {A : E}
    (hf : LocallyIntegrableOn f (Ici 0)) (hM : ∀ᵐ t ∂(volume.restrict (Ici τ)), ‖f t‖ ≤ M)
    (hA : Tendsto (fun x : ℝ ↦ (x : ℂ) • improperLaplace f x) (𝓝[>] 0) (𝓝 A)) :
    (∀ x : ℝ, 0 < x → IntegrableOn (fun t : ℝ ↦ Complex.exp (-(x : ℂ) * t) • f t) (Ioi 0)) ∧
      Tendsto (fun t : ℝ ↦ (t : ℂ)⁻¹ • ∫ u in (0 : ℝ)..t, f u) atTop (𝓝 A) :=
  sorry

/-- **3.1, density of the exponentials** (ABHN, Lemma 1.7.1). The functions `u ↦ e^{-βu}`,
`β > 0`, span a dense subspace of `L¹(0, ∞)`. -/
theorem topologicalClosure_span_exp_neg_mul_eq_top :
    (Submodule.span ℝ {g : Lp ℝ 1 (volume.restrict (Ioi (0 : ℝ))) | ∃ β : ℝ, 0 < β ∧
      (g : ℝ → ℝ) =ᵐ[volume.restrict (Ioi 0)] fun u ↦ Real.exp (-β * u)}).topologicalClosure =
      ⊤ :=
  sorry

#check @polynomialFunctions_closure_eq_top
#check @MeasureTheory.Lp.boundedContinuousFunction_dense

/-! ### 3.2 The Hardy–Littlewood theorem -/

/-- **3.2, the Hardy–Littlewood Tauberian theorem** (ABHN, Theorem 4.2.9). If `f` is locally
integrable on `[0, ∞)` and `t ‖f(t)‖ ≤ M` for almost every `t ≥ τ`, the transform converges
absolutely on `Re s > 0`; if moreover `𝓛f(x) → A` as real `x → 0+`, then `∫₀^∞ f` converges as
an improper integral to `A`. -/
theorem hasImproperLaplace_zero_of_tendsto_improperLaplace {f : ℝ → E} {τ M : ℝ} {A : E}
    (hf : LocallyIntegrableOn f (Ici 0))
    (hM : ∀ᵐ t ∂(volume.restrict (Ici τ)), t * ‖f t‖ ≤ M)
    (hA : Tendsto (fun x : ℝ ↦ improperLaplace f x) (𝓝[>] 0) (𝓝 A)) :
    (∀ s : ℂ, 0 < s.re → IntegrableOn (fun t : ℝ ↦ Complex.exp (-s * t) • f t) (Ioi 0)) ∧
      HasImproperLaplace f 0 A :=
  sorry

/-! ### 3.3 A Tauberian theorem for the function itself -/

/-- **3.3, the Tauberian theorem under a local oscillation bound** (ABHN, Theorem 4.2.14). Let
the improper transform of `f` converge for every real `x > 0`, let `t ‖f(t) - f(u)‖ ≤ M` for
`t ≥ τ`, `u ≥ 0` and `|u - t| ≤ δ₀`, and let `x 𝓛f(x) → A` as real `x → 0+`. Then
`f(t) → A` as `t → ∞`. -/
theorem tendsto_of_tendsto_smul_improperLaplace {f : ℝ → E} {τ δ₀ M : ℝ} {A : E}
    (hδ₀ : 0 < δ₀) (hconv : ∀ x : ℝ, 0 < x → ImproperLaplaceConvergent f x)
    (hosc : ∀ t u : ℝ, τ ≤ t → 0 ≤ u → |u - t| ≤ δ₀ → t * ‖f t - f u‖ ≤ M)
    (hA : Tendsto (fun x : ℝ ↦ (x : ℂ) • improperLaplace f x) (𝓝[>] 0) (𝓝 A)) :
    Tendsto f atTop (𝓝 A) :=
  sorry

/-! ### 3.4 Tauber's theorem -/

/-- **3.4, Tauber's theorem in the form of an equivalence** (Widder, Chapter V, Theorem 3b).
Let the improper transform of `f` converge for every real `x > 0`, with `𝓛f(x) → A` as
`x → 0+`. Then `∫₀^∞ f` converges to `A` if and only if `∫₀^t u f(u) du = o(t)` as `t → ∞`. -/
theorem hasImproperLaplace_zero_iff_isLittleO {f : ℝ → E} {A : E}
    (hconv : ∀ x : ℝ, 0 < x → ImproperLaplaceConvergent f x)
    (hA : Tendsto (fun x : ℝ ↦ improperLaplace f x) (𝓝[>] 0) (𝓝 A)) :
    HasImproperLaplace f 0 A ↔
      (fun t : ℝ ↦ ∫ u in (0 : ℝ)..t, (u : ℂ) • f u) =o[atTop] fun t : ℝ ↦ t :=
  sorry

/-! ### 3.5 The one-sided Tauberian theorem -/

/-- **3.5, the one-sided Tauberian theorem** (Widder, Chapter V, Theorem 4.5 and
Corollary 4.5a). Let `f` be real,
let its improper transform converge for every real `x > 0` with `𝓛f(x) → A` as `x → 0+`, and
let `t f(t) ≥ -K` for almost every `t ≥ τ`. Then `∫₀^∞ f` converges as an improper integral
to `A`. -/
theorem hasImproperLaplace_zero_of_tendsto_improperLaplace_of_le_mul {f : ℝ → ℝ} {τ K A : ℝ}
    (hconv : ∀ x : ℝ, 0 < x → ImproperLaplaceConvergent (fun t ↦ (f t : ℂ)) x)
    (hK : ∀ᵐ t ∂(volume.restrict (Ici τ)), -K ≤ t * f t)
    (hA : Tendsto (fun x : ℝ ↦ improperLaplace (fun t ↦ (f t : ℂ)) x) (𝓝[>] 0)
      (𝓝 (A : ℂ))) :
    HasImproperLaplace (fun t ↦ (f t : ℂ)) 0 A :=
  sorry

/-! ## Layer 4: the original from the leading singularity -/

/-- **4.1, the expansion of the original from the leading singularity** (Doetsch,
Theorem 37.1, for `ψ < π`). Let `π/2 < ψ < π`, let `F` be holomorphic on the sector
`{s ≠ α₀ : |arg (s - α₀)| ≤ ψ}` and tend to `0` at infinity there, let
`F(s) ~ ∑ c_n (s - α₀)^{ν_n}` as `s → α₀` in the sector with `Re ν_n` strictly increasing, and let
`f(t)` be the principal-value Bromwich integral of `F` along `Re s = a > Re α₀` for `t > T`.
Then `f(t) ~ e^{α₀ t} ∑ c_n t^{-ν_n-1} / Γ(-ν_n)` as `t → ∞`; the coefficient vanishes when
`ν_n ∈ {0, 1, 2, …}` (Mathlib's `Γ` is `0` there, and `0⁻¹ = 0`). -/
theorem hasAsymptoticExpansion_atTop_of_singularity {F : ℂ → E} {f : ℝ → E} {α₀ : ℂ}
    {ψ a T : ℝ} (hψ : π / 2 < ψ) (hψπ : ψ < π)
    (hF : DifferentiableOn ℂ F {s : ℂ | s ≠ α₀ ∧ |Complex.arg (s - α₀)| ≤ ψ})
    (hF₀ : Tendsto F (cocompact ℂ ⊓ 𝓟 {s : ℂ | |Complex.arg (s - α₀)| ≤ ψ}) (𝓝 0))
    {ν : ℕ → ℂ} (hν : StrictMono fun n ↦ (ν n).re) {c : ℕ → E}
    (hexp : HasAsymptoticExpansion (𝓝[{s : ℂ | s ≠ α₀ ∧ |Complex.arg (s - α₀)| ≤ ψ}] α₀)
      (fun n s ↦ (s - α₀) ^ ν n) c F)
    (ha : α₀.re < a)
    (hf : ∀ t : ℝ, T < t → Tendsto (fun R : ℝ ↦ (2 * π : ℂ)⁻¹ •
      ∫ y in -R..R, Complex.exp ((a + y * Complex.I) * t) • F (a + y * Complex.I)) atTop
        (𝓝 (f t))) :
    HasAsymptoticExpansion atTop
      (fun n (t : ℝ) ↦ Complex.exp (α₀ * t) * (t : ℂ) ^ (-ν n - 1))
      (fun n ↦ (Complex.Gamma (-ν n))⁻¹ • c n) f :=
  sorry

#check @Complex.Gamma_neg_nat_eq_zero
#check @Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable

/-! ## Layer 5: Laplace transforms of bounded functions -/

/-! ### 5.1 The Widder norm and the Lipschitz representation -/

/-- The Widder norm `‖r‖_W = sup_{x > 0, k ≥ 0} x^{k+1}/k! ‖r⁽ᵏ⁾(x)‖ ∈ [0, ∞]` of a function on
`(0, ∞)` (ABHN, (2.1), p. 64; Widder, Chapter VII, §16). -/
def widderNorm (r : ℝ → E) : ℝ≥0∞ :=
  ⨆ (x : ℝ) (_ : 0 < x) (k : ℕ),
    ENNReal.ofReal (x ^ (k + 1) / k.factorial * ‖iteratedDeriv k r x‖)

/-- **5.1, the Real Representation Theorem** (ABHN, Theorem 2.2.1). A function `r` with values
in a Banach space, smooth on `(0, ∞)`, has finite Widder norm if and only if
`r(x) = x 𝓛Φ(x)` on `(0, ∞)` for a function `Φ` Lipschitz on `[0, ∞)` with `Φ(0) = 0`. -/
theorem widderNorm_lt_top_iff_exists_lipschitzOnWith {r : ℝ → E}
    (hr : ContDiffOn ℝ ∞ r (Ioi 0)) :
    widderNorm r < ⊤ ↔ ∃ (Φ : ℝ → E) (K : ℝ≥0), LipschitzOnWith K Φ (Ici 0) ∧ Φ 0 = 0 ∧
      ∀ x : ℝ, 0 < x → TauCeti.HasLaplace Φ x ((x : ℂ)⁻¹ • r x) :=
  sorry

/-- **5.1, the isometry** (ABHN, Theorem 2.2.1). If `Φ` is Lipschitz on `[0, ∞)` with
`Φ(0) = 0` and `r(x) = x 𝓛Φ(x)` on `(0, ∞)`, then `‖r‖_W ≤ K` if and only if `Φ` is
`K`-Lipschitz on `[0, ∞)`; so `‖r‖_W` is the best Lipschitz constant of `Φ`. -/
theorem widderNorm_le_iff_lipschitzOnWith {Φ r : ℝ → E} {K₀ : ℝ≥0}
    (hΦ : LipschitzOnWith K₀ Φ (Ici 0)) (hΦ0 : Φ 0 = 0)
    (hr : ∀ x : ℝ, 0 < x → TauCeti.HasLaplace Φ x ((x : ℂ)⁻¹ • r x)) (K : ℝ≥0) :
    widderNorm r ≤ K ↔ LipschitzOnWith K Φ (Ici 0) :=
  sorry

/-! ### 5.2 The norm identity -/

/-- **5.2, the norm identity** (Widder, Chapter VII, Theorems 16a and 16b; ABHN, Theorems 2.2.1
and 2.2.3). For `f` essentially bounded on `(0, ∞)`, `‖f‖_∞ = ‖𝓛f‖_W`. -/
theorem eLpNorm_top_eq_widderNorm {f : ℝ → E} (hf : MemLp f ∞ (volume.restrict (Ioi 0))) :
    eLpNorm f ∞ (volume.restrict (Ioi 0)) = widderNorm fun x : ℝ ↦ improperLaplace f x :=
  sorry

/-! ### 5.3 Widder's characterization -/

/-- **5.3, Widder's theorem** (Widder, Chapter VII, Theorem 16a; ABHN, Theorem 2.2.3 for the
scalar field). A function `r` smooth on `(0, ∞)` is on `(0, ∞)` the Laplace transform of an
essentially bounded function if and only if its Widder norm is finite. -/
theorem exists_memLp_top_hasLaplace_iff_widderNorm_lt_top {r : ℝ → ℂ}
    (hr : ContDiffOn ℝ ∞ r (Ioi 0)) :
    (∃ f : ℝ → ℂ, MemLp f ∞ (volume.restrict (Ioi 0)) ∧
        ∀ x : ℝ, 0 < x → TauCeti.HasLaplace f x (r x)) ↔ widderNorm r < ⊤ :=
  sorry

#check @MeasureTheory.eLpNorm_exponent_top
#check @LipschitzOnWith
#check @LipschitzOnWith.absolutelyContinuousOnInterval
#check @AbsolutelyContinuousOnInterval.integral_deriv_eq_sub
#check @IsUnifLocDoublingMeasure.ae_tendsto_average_norm_sub

/-! ## Layer 6: the heat-kernel pairs -/

/-- The first-passage kernel `ψ_a(t) = a/(2√π) t^{-3/2} e^{-a²/(4t)}` with complex parameter `a`,
read on `t > 0` (Doetsch, table, p. 320, no. 49). It is not the Gauss–Weierstrass kernel
`TauCeti.heatKernel` of Tau Ceti (module `TauCeti.Analysis.PDE.HeatKernel.Basic`); on `ℝ`, for
real `a > 0` and `t > 0`, `ψ_a(t) = (a/t) · TauCeti.heatKernel t a`. -/
def firstPassageKernel (a : ℂ) (t : ℝ) : ℂ :=
  a / (2 * (Real.sqrt π : ℂ)) * (t : ℂ) ^ (-(3 / 2 : ℂ)) * Complex.exp (-a ^ 2 / (4 * t))

/-- **6.1, the heat-kernel pair** (Doetsch, table, p. 320, no. 49). For
`Re a² > 0`, `Re a > 0` and `Re s > 0`, `𝓛ψ_a(s) = e^{-a√s}`, principal root. -/
theorem hasLaplace_firstPassageKernel {a s : ℂ} (ha : 0 < (a ^ 2).re) (ha' : 0 < a.re)
    (hs : 0 < s.re) :
    TauCeti.HasLaplace (firstPassageKernel a) s (Complex.exp (-(a * s ^ (1 / 2 : ℂ)))) :=
  sorry

/-- **6.2, the companion pair** (Doetsch, table, p. 320, no. 50). For `Re a² ≥ 0`, `Re a ≥ 0`
and `Re s > 0`, the transform of `(πt)^{-1/2} e^{-a²/(4t)}` is `e^{-a√s}/√s`, principal roots. -/
theorem hasLaplace_cpow_neg_half_mul_cexp {a s : ℂ} (ha : 0 ≤ (a ^ 2).re) (ha' : 0 ≤ a.re)
    (hs : 0 < s.re) :
    TauCeti.HasLaplace
      (fun t : ℝ ↦ ((π * t : ℝ) : ℂ) ^ (-(1 / 2 : ℂ)) * Complex.exp (-a ^ 2 / (4 * t))) s
      (Complex.exp (-(a * s ^ (1 / 2 : ℂ))) / s ^ (1 / 2 : ℂ)) :=
  sorry

/-- **6.3, the convolution semigroup** (Doetsch, §11, (3), pp. 56–57): `ψ_a ∗ ψ_b = ψ_{a+b}` on
`(0, ∞)` for `a, b > 0`. -/
theorem posConvolution_firstPassageKernel {a b : ℝ} (ha : 0 < a) (hb : 0 < b) {t : ℝ}
    (ht : 0 < t) :
    MeasureTheory.posConvolution (firstPassageKernel a) (firstPassageKernel b)
        (ContinuousLinearMap.mul ℝ ℂ) volume t =
      firstPassageKernel ((a + b : ℝ) : ℂ) t :=
  sorry

#check @MeasureTheory.posConvolution
#check @integral_gaussian

end TauCetiRoadmap.AbelianAndTauberianTheoremsForLaplaceIntegrals
