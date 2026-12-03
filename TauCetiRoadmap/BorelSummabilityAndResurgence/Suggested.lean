module

public import Mathlib
public import TauCeti.Analysis.Complex.Conformal.Continuation.Basic
public import TauCeti.Analysis.Contour.StarConvex

/-!
# Borel summability and resurgence: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The README's other headlines are
targets of the same standing, stated there in prose with their locators or proof routes, and are
not stated here: stability of Gevrey series under composition (§1.1), the derivative criterion
for Gevrey asymptotics (§2.1), the Cauchy–Heine theorem (§2.6), the algebra and ramification of
`k`-summable series (§3.1), the pre-Tauberian theorem (§3.4), the summability algebra at level
one (§4.2), the late-terms law (§4.5), the agreement of Gevrey asymptotics with Poincaré
expansions (§2.1), and the Malgrange–Ramis and cochain characterization of multisummability and
the inclusion of the single levels (§5.3).

The conventions of the README are used throughout. The variable at the singular point `x = 0`
is written in logarithmic coordinates `x = exp ζ`, so that a sector of any opening, also wider
than `2π`, is the half-strip `logSector α β ρ`, and the term `aₙ xⁿ` of a series is
`cexp (n * ζ) • a n`. "Proper subsector" is quantified as `α < α'`, `β' < β`, `0 < ρ' < ρ`. The
Borel transform of level `k` has the normalization `xⁿ ↦ ξⁿ / Γ(1 + n/k)`; at level one the
minor `xⁿ⁺¹ ↦ ξⁿ / n!` of Loday-Richaud and Delabaere is used, with its Laplace integral
`rayLaplace` (a verbatim copy of the definition of AsymptoticExpansions §4.3) in the coordinate
`z = −ζ`, `exp z = 1/x`. The definitions carry no `sorry`.
The implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open Filter Asymptotics Set Complex
open scoped Topology Real Nat Pointwise

namespace TauCetiRoadmap.BorelSummabilityAndResurgence

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-! ## Layer 1: Gevrey series and the formal Borel transform -/

section GevreySeries

/-- 1.1: the series `∑ aₙ xⁿ` is Gevrey of order `s` (of level `k = 1/s`):
`‖aₙ‖ ≤ C Aⁿ (n!)^s` for all `n` (Loday-Richaud, Definition 1.2.1). -/
def IsGevrey (s : ℝ) (a : ℕ → E) : Prop :=
  ∃ C A : ℝ, ∀ n : ℕ, ‖a n‖ ≤ C * A ^ n * (n ! : ℝ) ^ s

/-- 1.1: Gevrey series of order `s` are stable under the Cauchy product and under
differentiation (Loday-Richaud, Proposition 1.2.4). -/
theorem isGevrey_mul_deriv {s : ℝ} {a b : ℕ → ℂ} (ha : IsGevrey s a)
    (hb : IsGevrey s b) :
    IsGevrey s (fun n ↦ ∑ i ∈ Finset.range (n + 1), a i * b (n - i)) ∧
      IsGevrey s (fun n ↦ ((n : ℂ) + 1) * a (n + 1)) := by
  sorry

/-- 1.2: the formal Borel transform of level `k`, `xⁿ ↦ ξⁿ / Γ(1 + n/k)` (Balser's
normalization). -/
def borelTransform (k : ℝ) (a : ℕ → E) (n : ℕ) : E :=
  (Real.Gamma (1 + n / k))⁻¹ • a n

/-- 1.2: a series is Gevrey of order `1/k` exactly when its Borel transform of level `k` has a
positive radius of convergence. -/
theorem isGevrey_iff_radius_borelTransform_pos {k : ℝ} (hk : 0 < k) (a : ℕ → ℂ) :
    IsGevrey (1 / k) a ↔ 0 < (FormalMultilinearSeries.ofScalars ℂ (borelTransform k a)).radius := by
  sorry

end GevreySeries

/-! ## Layer 2: Gevrey asymptotics on sectors -/

section GevreyAsymptotics

/-- 2.1: the sector `{x | α < arg x < β, 0 < |x| < ρ}` of the Riemann surface of the logarithm,
in the coordinate `x = exp ζ`. -/
def logSector (α β ρ : ℝ) : Set ℂ :=
  {ζ | ζ.re < Real.log ρ ∧ ζ.im ∈ Ioo α β}

/-- 2.1: `f` is holomorphic on the sector and Gevrey asymptotic of order `s` to `∑ aₙ xⁿ` on it:
on every proper subsector the remainder after `N` terms is at most `C A^N (N!)^s |x|^N`
(Loday-Richaud, Definition 1.2.7, (1.13)). -/
def IsGevreyAsymp (s : ℝ) (a : ℕ → E) (f : ℂ → E) (α β ρ : ℝ) : Prop :=
  DifferentiableOn ℂ f (logSector α β ρ) ∧
    ∀ α' β' ρ' : ℝ, α < α' → β' < β → 0 < ρ' → ρ' < ρ →
      ∃ C A : ℝ, ∀ (N : ℕ) (ζ : ℂ), ζ.re ≤ Real.log ρ' → ζ.im ∈ Icc α' β' →
        ‖f ζ - ∑ n ∈ Finset.range N, cexp (n * ζ) • a n‖ ≤
          C * A ^ N * (N ! : ℝ) ^ s * Real.exp (N * ζ.re)

/-- 2.1: `f` is exponentially flat of order `k` on the sector: on every proper subsector,
`‖f x‖ ≤ K exp(−A/|x|^k)` with `A > 0` (Loday-Richaud, Definition 1.2.15). -/
def IsExpFlat (k : ℝ) (f : ℂ → E) (α β ρ : ℝ) : Prop :=
  ∀ α' β' ρ' : ℝ, α < α' → β' < β → 0 < ρ' → ρ' < ρ →
    ∃ K A : ℝ, 0 < A ∧ ∀ ζ : ℂ, ζ.re ≤ Real.log ρ' → ζ.im ∈ Icc α' β' →
      ‖f ζ‖ ≤ K * Real.exp (-A * Real.exp (-k * ζ.re))

/-- 2.1: a Gevrey asymptotic series is a Gevrey series (Loday-Richaud, Proposition 1.2.10). -/
theorem IsGevreyAsymp.isGevrey {s α β ρ : ℝ} {a : ℕ → E} {f : ℂ → E} (hαβ : α < β)
    (hρ : 0 < ρ) (h : IsGevreyAsymp s a f α β ρ) : IsGevrey s a := by
  sorry

/-- 2.2: Gevrey asymptotics of order `s ≥ 0` are stable under products and under the derivative
`d/dx = e^(−ζ) d/dζ`, and the Taylor map is a morphism (Loday-Richaud, Proposition 1.2.12). -/
theorem isGevreyAsymp_mul_deriv {s α β ρ : ℝ} (hs : 0 ≤ s) {a b : ℕ → ℂ} {f g : ℂ → ℂ}
    (hf : IsGevreyAsymp s a f α β ρ) (hg : IsGevreyAsymp s b g α β ρ) :
    IsGevreyAsymp s (fun n ↦ ∑ i ∈ Finset.range (n + 1), a i * b (n - i)) (f * g) α β ρ ∧
      IsGevreyAsymp s (fun n ↦ ((n : ℂ) + 1) * a (n + 1)) (fun ζ ↦ cexp (-ζ) * deriv f ζ)
        α β ρ := by
  sorry

/-- 2.3: the functions Gevrey asymptotic of order `s` to the zero series are the holomorphic
functions exponentially flat of order `1/s` (Loday-Richaud, Proposition 1.2.17). -/
theorem isGevreyAsymp_zero_iff {s α β ρ : ℝ} (hs : 0 < s) {f : ℂ → E} :
    IsGevreyAsymp s (fun _ ↦ (0 : E)) f α β ρ ↔
      DifferentiableOn ℂ f (logSector α β ρ) ∧ IsExpFlat (1 / s) f α β ρ := by
  sorry

/-- 2.3: optimal truncation. Truncating a Gevrey asymptotic series of order `s > 0` after
`⌊(B |x|)^(−1/s)⌋` terms leaves an exponentially small remainder `C exp(−(B |x|)^(−1/s))`. -/
theorem IsGevreyAsymp.optimal_truncation {s α β ρ : ℝ} (hs : 0 < s) {a : ℕ → E} {f : ℂ → E}
    (h : IsGevreyAsymp s a f α β ρ) :
    ∀ α' β' ρ' : ℝ, α < α' → β' < β → 0 < ρ' → ρ' < ρ →
      ∃ C B : ℝ, 0 < B ∧ ∀ ζ : ℂ, ζ.re ≤ Real.log ρ' → ζ.im ∈ Icc α' β' →
        ‖f ζ - ∑ n ∈ Finset.range ⌊(B * Real.exp ζ.re) ^ (-1 / s)⌋₊, cexp (n * ζ) • a n‖ ≤
          C * Real.exp (-(B * Real.exp ζ.re) ^ (-1 / s)) := by
  sorry

/-- 2.4: the Borel–Ritt theorem for Gevrey asymptotics. On a sector of opening at most `π/k`,
every Gevrey series of order `1/k` is the Gevrey asymptotic series of a holomorphic function
(Loday-Richaud, Theorem 1.3.1 (ii)). -/
theorem exists_isGevreyAsymp {k α β ρ : ℝ} [CompleteSpace E] (hk : 0 < k) (hαβ : α < β)
    (hopen : β - α ≤ π / k) (hρ : 0 < ρ) {a : ℕ → E} (ha : IsGevrey (1 / k) a) :
    ∃ f : ℂ → E, IsGevreyAsymp (1 / k) a f α β ρ := by
  sorry

/-- 2.5: Watson's lemma. A holomorphic function on a sector of opening exactly `π/k` with a
global bound `K exp(−A/|x|^k)`, `A > 0`, vanishes (Loday-Richaud, Theorem 5.1.3). -/
theorem watson_lemma {k θ ρ K A : ℝ} (hk : 0 < k) (hρ : 0 < ρ) (hA : 0 < A) {f : ℂ → E}
    (hf : DifferentiableOn ℂ f (logSector θ (θ + π / k) ρ))
    (hb : ∀ ζ ∈ logSector θ (θ + π / k) ρ,
      ‖f ζ‖ ≤ K * Real.exp (-A * Real.exp (-k * ζ.re))) :
    EqOn f 0 (logSector θ (θ + π / k) ρ) := by
  sorry

/-- 2.5: Watson uniqueness. On a sector of opening larger than `π/k` a series has at most one
Gevrey asymptotic function of order `1/k` (Loday-Richaud, Corollary 5.1.4). -/
theorem isGevreyAsymp_unique {k α β ρ : ℝ} (hk : 0 < k) (hopen : π / k < β - α) (hρ : 0 < ρ)
    {a : ℕ → E}
    {f g : ℂ → E} (hf : IsGevreyAsymp (1 / k) a f α β ρ)
    (hg : IsGevreyAsymp (1 / k) a g α β ρ) : EqOn f g (logSector α β ρ) := by
  sorry

/-- 2.6: the Ramis–Sibuya theorem (adapted). Holomorphic functions, bounded on proper
subsectors, on a cyclic chain of at least two sectors covering a punctured disc, whose consecutive
differences (including the one across the `2π` wrap) are exponentially flat of order `k`, are all
Gevrey asymptotic of order `1/k` to one Gevrey series (adapted from Loday-Richaud,
Theorem 5.2.1). -/
theorem ramis_sibuya [CompleteSpace E] {k ρ : ℝ} {p : ℕ} (hk : 0 < k) (hρ : 0 < ρ) (hp : 2 ≤ p)
    (α β : ℕ → ℝ)
    (f : ℕ → ℂ → E) (hαβ : ∀ j < p, α j < β j ∧ β j - α j < 2 * π)
    (hchain : ∀ j, j + 1 < p → α j < α (j + 1) ∧ α (j + 1) < β j ∧ β j < β (j + 1))
    (hwrap : α (p - 1) < α 0 + 2 * π ∧ α 0 + 2 * π < β (p - 1) ∧ β (p - 1) < β 0 + 2 * π)
    (hf : ∀ j < p, DifferentiableOn ℂ (f j) (logSector (α j) (β j) ρ))
    (hbdd : ∀ j < p, ∀ α' β' ρ' : ℝ, α j < α' → β' < β j → 0 < ρ' → ρ' < ρ →
      ∃ M : ℝ, ∀ ζ : ℂ, ζ.re ≤ Real.log ρ' → ζ.im ∈ Icc α' β' → ‖f j ζ‖ ≤ M)
    (hflat : ∀ j, j + 1 < p → IsExpFlat k (fun ζ ↦ f (j + 1) ζ - f j ζ) (α (j + 1)) (β j) ρ)
    (hflat_wrap : IsExpFlat k (fun ζ ↦ f 0 (ζ - 2 * π * I) - f (p - 1) ζ) (α 0 + 2 * π)
      (β (p - 1)) ρ) :
    ∃ a : ℕ → E, IsGevrey (1 / k) a ∧ ∀ j < p, IsGevreyAsymp (1 / k) a (f j) (α j) (β j) ρ := by
  sorry

end GevreyAsymptotics

/-! ## Layer 3: `k`-summability -/

section KSummability

/-- 3.1: `f` is a `k`-sum of `∑ aₙ xⁿ` on the closed `k`-wide arc `[α, β]` (`β − α ≥ π/k`): it is
Gevrey asymptotic of order `1/k` to the series on a sector containing the arc (Loday-Richaud,
Definitions 5.1.2 and 5.1.6). -/
def IsKSumOn (k α β : ℝ) (a : ℕ → E) (f : ℂ → E) : Prop :=
  π / k ≤ β - α ∧ ∃ α' β' ρ : ℝ, α' < α ∧ β < β' ∧ 0 < ρ ∧ IsGevreyAsymp (1 / k) a f α' β' ρ

/-- 3.1: `∑ aₙ xⁿ` is `k`-summable on the closed arc `[α, β]`. -/
def IsKSummableOn (k α β : ℝ) (a : ℕ → E) : Prop :=
  ∃ f : ℂ → E, IsKSumOn k α β a f

/-- 3.1: `∑ aₙ xⁿ` is `k`-summable in the direction `θ`: `k`-summable on the closed arc of
length `π/k` bisected by `θ` (Loday-Richaud, Definition 5.1.6). -/
def IsKSummable (k θ : ℝ) (a : ℕ → E) : Prop :=
  IsKSummableOn k (θ - π / (2 * k)) (θ + π / (2 * k)) a

/-- 3.2: the open sector of half-opening `δ` about the ray of argument `θ` in the Borel plane. -/
def rayNbhd (θ δ : ℝ) : Set ℂ :=
  {ξ | ξ ≠ 0 ∧ |arg (ξ * cexp (-(θ * I)))| < δ}

/-- 3.2: the Laplace transform of level `k` in the direction `θ`, at `x = exp ζ`:
`∫₀^∞ exp(−(ξ/x)^k) ϕ(ξ) d(ξ^k)/x^k` along `ξ = r e^(iθ)`. -/
def kLaplace (k θ : ℝ) (ϕ : ℂ → E) (ζ : ℂ) : E :=
  ∫ r in Ioi (0 : ℝ),
    (((k * r ^ (k - 1) : ℝ) : ℂ) * cexp (k * (θ * I - ζ)) *
      cexp (-((r ^ k : ℝ) : ℂ) * cexp (k * (θ * I - ζ)))) • ϕ (r * cexp (θ * I))

/-- 3.2: `k`-Borel–Laplace summability in the direction `θ`: the Borel transform converges near
`0` and its sum continues holomorphically to a sector about the ray of argument `θ` with
exponential growth of order `k` there (Loday-Richaud, Definition 5.3.6). -/
def IsKBorelSummable (k θ : ℝ) (a : ℕ → E) : Prop :=
  ∃ (ϕ : ℂ → E) (δ R K A : ℝ), 0 < δ ∧ 0 < R ∧
    (∀ ξ ∈ Metric.ball (0 : ℂ) R, HasSum (fun n ↦ ξ ^ n • borelTransform k a n) (ϕ ξ)) ∧
    DifferentiableOn ℂ ϕ (Metric.ball 0 R ∪ rayNbhd θ δ) ∧
    ∀ ξ ∈ rayNbhd θ δ, ‖ϕ ξ‖ ≤ K * Real.exp (A * ‖ξ‖ ^ k)

/-- 3.2: the Borel–Laplace theorem. The Laplace transform of level `k` of a continued Borel sum
is a function Gevrey asymptotic of order `1/k` to the series on sectors of every opening less
than `π/k + 2δ`, and it is given by the Laplace integral in the direction `θ` wherever that
converges (Loday-Richaud, Proposition 5.3.7 and Theorem 5.3.9). -/
theorem exists_isGevreyAsymp_kLaplace [CompleteSpace E] {k θ δ R K A : ℝ} {a : ℕ → E}
    {ϕ : ℂ → E} (hk : 0 < k) (hδ : 0 < δ) (hR : 0 < R)
    (hser : ∀ ξ ∈ Metric.ball (0 : ℂ) R, HasSum (fun n ↦ ξ ^ n • borelTransform k a n) (ϕ ξ))
    (hϕ : DifferentiableOn ℂ ϕ (Metric.ball 0 R ∪ rayNbhd θ δ))
    (hgrowth : ∀ ξ ∈ rayNbhd θ δ, ‖ϕ ξ‖ ≤ K * Real.exp (A * ‖ξ‖ ^ k)) :
    ∃ f : ℂ → E,
      (∀ ζ : ℂ, |k * (ζ.im - θ)| < π / 2 →
        A < Real.cos (k * (ζ.im - θ)) * Real.exp (-k * ζ.re) → f ζ = kLaplace k θ ϕ ζ) ∧
      ∀ δ' ∈ Ioo 0 δ, ∃ ρ > (0 : ℝ),
        IsGevreyAsymp (1 / k) a f (θ - π / (2 * k) - δ') (θ + π / (2 * k) + δ') ρ := by
  sorry

/-- 3.3: Nevanlinna's theorem in Ramis's form. `k`-summability in a direction is equivalent to
`k`-Borel–Laplace summability in that direction (Loday-Richaud, Theorem 5.3.9 and
Proposition 5.3.12). -/
theorem isKSummable_iff_isKBorelSummable [CompleteSpace E] {k θ : ℝ} (hk : 0 < k)
    (a : ℕ → E) : IsKSummable k θ a ↔ IsKBorelSummable k θ a := by
  sorry

/-- 3.4: the first Martinet–Ramis Tauberian theorem. A `k₁`-sum on `[α₁, β₁]` of a series
Gevrey of order `1/k₂`, `k₁ < k₂`, is a `k₂`-sum of it on every `k₂`-wide closed subarc
(Loday-Richaud, Corollary 5.3.15). -/
theorem isKSumOn_of_isGevrey_of_isKSumOn [CompleteSpace E] {k₁ k₂ α₁ β₁ α₂ β₂ : ℝ}
    (hk₁ : 0 < k₁) (hk : k₁ < k₂) (hα : α₁ ≤ α₂) (hβ : β₂ ≤ β₁) (hlen : π / k₂ ≤ β₂ - α₂)
    {a : ℕ → E} {f : ℂ → E} (hsum : IsKSumOn k₁ α₁ β₁ a f) (hgev : IsGevrey (1 / k₂) a) :
    IsKSumOn k₂ α₂ β₂ a f := by
  sorry

/-- 3.4: the second Martinet–Ramis Tauberian theorem. A series `k₁`-summable in all directions
but finitely many (modulo `2π`) and Gevrey of order `1/k₂`, `k₁ < k₂`, converges
(Loday-Richaud, Corollary 5.3.16). -/
theorem isGevrey_zero_of_isKSummable_of_isGevrey [CompleteSpace E] {k₁ k₂ : ℝ} (hk₁ : 0 < k₁)
    (hk : k₁ < k₂)
    {a : ℕ → E} (S : Finset ℝ)
    (hsum : ∀ θ : ℝ, (∀ σ ∈ S, ∀ m : ℤ, θ ≠ σ + 2 * π * m) → IsKSummable k₁ θ a)
    (hgev : IsGevrey (1 / k₂) a) : IsGevrey 0 a := by
  sorry

end KSummability

/-! ## Layer 4: level one: minors, convolution, Stokes jumps and the Euler series -/

section LevelOne

/-- 4.1: the minor of `∑ aₙ xⁿ`, the formal Borel transform `xⁿ⁺¹ ↦ ξⁿ / n!` without the
constant term (Loday-Richaud, Definition 5.3.1; Delabaere, Definition 3.4). -/
def minor (a : ℕ → ℂ) (n : ℕ) : ℂ :=
  a (n + 1) / n !

/-- 4.1: the convolution `(ϕ ∗ ψ)(ξ) = ∫₀^ξ ϕ(η) ψ(ξ − η) dη`, along the segment `[0, ξ]`
(Delabaere, Proposition 3.4). -/
def borelConv (ϕ ψ : ℂ → ℂ) (ξ : ℂ) : ℂ :=
  ∫ t in (0 : ℝ)..1, ξ * (ϕ (t * ξ) * ψ ((1 - t) * ξ))

/-- Local copy of AsymptoticExpansions §4.3 (verbatim): the Laplace integral along the ray
`ph t = θ`, as a function of the logarithmic coordinate `ζ` of `z = exp ζ`. Here it is used at
`z = 1/x`, so its argument is `−ζ` in the coordinate `x = exp ζ` of this file. -/
def rayLaplace (q : ℂ → ℂ) (θ : ℝ) (ζ : ℂ) : ℂ :=
  cexp (θ * I) * ∫ r in Ioi (0 : ℝ), cexp (-(cexp (ζ + θ * I) * r)) * q (r * cexp (θ * I))

/-- Local copy of AsymptoticExpansions §4.3 (verbatim): the strip `S_θ` of logarithmic
coordinates on which `rayLaplace q θ` is used. The gluing of §3.2 is the owner's theorem
`rayLaplace_differentiableOn_and_eqOn` (AsymptoticExpansions §4.3), not restated here. -/
def rayLaplaceDomain (σ θ : ℝ) : Set ℂ :=
  {ζ | |ζ.im + θ| < π / 2 ∧ σ < (cexp (ζ + θ * I)).re}

/-- 4.1: the minor of a product is the convolution of the minors, plus the two cross terms with
the constant terms (Delabaere, Definition 3.5 and Proposition 3.4). -/
theorem hasSum_minor_mul {a b : ℕ → ℂ} {ϕ ψ : ℂ → ℂ} {R : ℝ}
    (hϕ : ∀ ξ ∈ Metric.ball (0 : ℂ) R, HasSum (fun n ↦ minor a n * ξ ^ n) (ϕ ξ))
    (hψ : ∀ ξ ∈ Metric.ball (0 : ℂ) R, HasSum (fun n ↦ minor b n * ξ ^ n) (ψ ξ)) :
    ∀ ξ ∈ Metric.ball (0 : ℂ) R,
      HasSum (fun n ↦ minor (fun m ↦ ∑ i ∈ Finset.range (m + 1), a i * b (m - i)) n * ξ ^ n)
        (a 0 * ψ ξ + b 0 * ϕ ξ + borelConv ϕ ψ ξ) := by
  sorry

/-- 4.2: the convolution of two minors continued along a ray with exponential growth continues
along that ray with exponential growth, and its Laplace integral is the product of theirs
(Delabaere, Lemma 3.3 and Proposition 3.4). -/
theorem rayLaplace_borelConv {θ δ R K A : ℝ} {ϕ ψ : ℂ → ℂ} (hδ : 0 < δ) (hR : 0 < R)
    (hϕ : DifferentiableOn ℂ ϕ (Metric.ball 0 R ∪ rayNbhd θ δ))
    (hψ : DifferentiableOn ℂ ψ (Metric.ball 0 R ∪ rayNbhd θ δ))
    (hϕg : ∀ ξ ∈ rayNbhd θ δ, ‖ϕ ξ‖ ≤ K * Real.exp (A * ‖ξ‖))
    (hψg : ∀ ξ ∈ rayNbhd θ δ, ‖ψ ξ‖ ≤ K * Real.exp (A * ‖ξ‖)) :
    DifferentiableOn ℂ (borelConv ϕ ψ) (Metric.ball 0 R ∪ rayNbhd θ δ) ∧
      (∀ A' > A, ∃ K' : ℝ, ∀ ξ ∈ rayNbhd θ δ, ‖borelConv ϕ ψ ξ‖ ≤ K' * Real.exp (A' * ‖ξ‖)) ∧
      ∀ z : ℂ, A < (cexp (z + θ * I)).re →
        rayLaplace (borelConv ϕ ψ) θ z = rayLaplace ϕ θ z * rayLaplace ψ θ z := by
  sorry

/-- 4.3: the lateral jump across a simple pole. If the minor is `c/(ξ − ω) + h(ξ)` with `ω` on
the ray of argument `θ` and `h` holomorphic with exponential growth about that ray, the two
lateral Laplace integrals differ by `2πi c e^(−ω/x)`, at `exp z = 1/x`. -/
theorem rayLaplace_sub_rayLaplace_of_simplePole {θ δ ε R K B A₀ : ℝ} {ϕ h : ℂ → ℂ} {c : ℂ}
    (hδ : 0 < δ) (hδπ : δ ≤ π / 2) (hR : 0 < R) (hA₀ : 0 < A₀) (hε : 0 < ε) (hεδ : ε < δ)
    (hh : DifferentiableOn ℂ h (Metric.ball 0 R ∪ rayNbhd θ δ))
    (hhg : ∀ ξ ∈ rayNbhd θ δ, ‖h ξ‖ ≤ K * Real.exp (B * ‖ξ‖))
    (hϕ : ∀ ξ ∈ Metric.ball 0 R ∪ rayNbhd θ δ, ξ ≠ A₀ * cexp (θ * I) →
      ϕ ξ = c / (ξ - A₀ * cexp (θ * I)) + h ξ)
    {z : ℂ} (hz₁ : max B 0 < (cexp (z + (θ - ε) * I)).re)
    (hz₂ : max B 0 < (cexp (z + (θ + ε) * I)).re) :
    rayLaplace ϕ (θ - ε) z - rayLaplace ϕ (θ + ε) z =
      2 * π * I * c * cexp (-(A₀ * cexp (θ * I)) * cexp z) := by
  sorry

/-- 4.4: the coefficients of the Euler series `∑ (−1)ⁿ n! xⁿ⁺¹` (Loday-Richaud, Example 1.1.4). -/
def eulerCoeff (n : ℕ) : ℂ :=
  if n = 0 then 0 else (-1) ^ (n - 1) * ((n - 1) ! : ℂ)

/-- 4.4: the Euler series is `1`-summable in every direction of `(−π, π)` and not in the
direction `π` (Loday-Richaud, Comments 5.1.5 and 5.1.9). -/
theorem euler_isKSummable :
    (∀ θ ∈ Ioo (-π) π, IsKSummable 1 θ eulerCoeff) ∧ ¬ IsKSummable 1 π eulerCoeff := by
  sorry

/-- 4.4: the Laplace integral of the Euler minor `1/(1 + ξ)` in a direction of `(−π, π)` solves
the Euler equation `x² y' + y = x`, written at `exp z = 1/x` as `y − e^(−z) y' = e^(−z)`
(Loday-Richaud, Example 1.1.4). -/
theorem euler_rayLaplace_ode {θ : ℝ} (hθ : θ ∈ Ioo (-π) π) {z : ℂ}
    (hz : 0 < (cexp (z + θ * I)).re) :
    rayLaplace (fun ξ ↦ (1 + ξ)⁻¹) θ z - cexp (-z) * deriv (rayLaplace (fun ξ ↦ (1 + ξ)⁻¹) θ) z =
      cexp (-z) := by
  sorry

end LevelOne

/-! ## Layer 5: multisummability -/

section Multisummability

/-- 5.1: the coefficients of `∑ aₙ t^(r n)`, the series in `t` obtained by the ramification
`x = t^r`. -/
def ramify (r : ℕ) (a : ℕ → E) (m : ℕ) : E :=
  if r ∣ m then a (m / r) else 0

/-- 5.1: a multi-level `k₀ < k₁ < ⋯ < k_ν` of positive levels with a nested sequence of closed
arcs `[α_j, β_j]`, each of length at least `π/k_j` (Loday-Richaud, Definition 7.2.9). -/
def IsMultiArc {ν : ℕ} (k α β : Fin (ν + 1) → ℝ) : Prop :=
  0 < k 0 ∧ StrictMono k ∧ (∀ i j, i ≤ j → α i ≤ α j ∧ β j ≤ β i) ∧ ∀ j, π / k j ≤ β j - α j

/-- 5.1: `F` is a multisum of `∑ aₙ xⁿ` on the multi-arc: after a ramification `x = t^r` with
`r k₀ > 1/2`, the series splits into series `k_j r`-summable on the arcs `[α_j/r, β_j/r]`, and
`F` is the sum of their sums near the last arc (Loday-Richaud, Definitions 7.5.2 and 7.5.5). -/
def IsMultisum {ν : ℕ} (k α β : Fin (ν + 1) → ℝ) (a : ℕ → E) (F : ℂ → E) : Prop :=
  IsMultiArc k α β ∧ ∃ r : ℕ, 0 < r ∧ 1 / 2 < r * k 0 ∧
    ∃ (b : Fin (ν + 1) → ℕ → E) (g : Fin (ν + 1) → ℂ → E),
      (∀ m, ∑ j, b j m = ramify r a m) ∧
      (∀ j, IsKSumOn (r * k j) (α j / r) (β j / r) (b j) (g j)) ∧
      ∃ ε > (0 : ℝ), ∃ ρ > (0 : ℝ),
        ∀ ζ ∈ logSector (α (Fin.last ν) - ε) (β (Fin.last ν) + ε) ρ, F ζ = ∑ j, g j (ζ / r)

/-- 5.2: multisums are unique: two multisums of one series on one multi-arc agree near the last
arc (Loday-Richaud, Proposition 7.5.1 and Definition 7.5.5). -/
theorem IsMultisum.eventuallyEq [CompleteSpace E] {ν : ℕ} {k α β : Fin (ν + 1) → ℝ} {a : ℕ → E}
    {F G : ℂ → E}
    (hF : IsMultisum k α β a F) (hG : IsMultisum k α β a G) :
    ∃ ε > (0 : ℝ), ∃ ρ > (0 : ℝ),
      EqOn F G (logSector (α (Fin.last ν) - ε) (β (Fin.last ν) + ε) ρ) := by
  sorry

/-- 5.3: multisummable series on a multi-arc form an algebra, and the multisum of a product is
the product of the multisums (Loday-Richaud, Proposition 7.2.14 with Theorem 7.5.3). -/
theorem IsMultisum.mul {ν : ℕ} {k α β : Fin (ν + 1) → ℝ} {a b : ℕ → ℂ} {F G : ℂ → ℂ}
    (hF : IsMultisum k α β a F) (hG : IsMultisum k α β b G) :
    IsMultisum k α β (fun n ↦ ∑ i ∈ Finset.range (n + 1), a i * b (n - i)) (F * G) := by
  sorry

/-- 5.4: the coefficients of the Ramis–Sibuya series, the Euler series plus the Leroy series
`∑ (−1)ⁿ n! x²ⁿ⁺²` (Loday-Richaud, Example 7.1.1). -/
def rsCoeff (n : ℕ) : ℂ :=
  eulerCoeff n + if Even n ∧ 2 ≤ n then (-1) ^ ((n - 2) / 2) * (((n - 2) / 2) ! : ℂ) else 0

/-- 5.4: the Ramis–Sibuya series is `k`-summable for no `k` in the direction `π/2`, and it is
multisummable on the multi-level `(1, 2)` with arcs `[0, π] ⊇ [0, π/2]` (Loday-Richaud,
Examples 7.1.1 and 7.2.8). -/
theorem ramisSibuya_series :
    (∀ k > (0 : ℝ), ¬ IsKSummable k (π / 2) rsCoeff) ∧
      ∃ F : ℂ → ℂ, IsMultisum ![1, 2] ![0, 0] ![π, π / 2] rsCoeff F := by
  sorry

end Multisummability

/-! ## Layer 6: resurgence -/

section Resurgence

/-- 6.1: `ϕ` is `Ω`-continuable: holomorphic on a disc about `0` that meets `Ω` at most in `0`,
and continuable (`TauCeti.ContinuesAlong`) along every path in `ℂ \ Ω` that starts in that disc
(Delabaere, Definition 3.7). -/
def IsOmegaContinuable (Ω : Set ℂ) (ϕ : ℂ → ℂ) : Prop :=
  ∃ r > (0 : ℝ), Disjoint (Metric.ball (0 : ℂ) r) (Ω \ {0}) ∧
    DifferentiableOn ℂ ϕ (Metric.ball 0 r) ∧
    ∀ c : unitInterval → ℂ, Continuous c → c 0 ∈ Metric.ball (0 : ℂ) r → (∀ t, c t ∉ Ω) →
      TauCeti.ContinuesAlong ϕ c

/-- 6.2: the convolution of an entire germ with an `Ω`-continuable germ is `Ω`-continuable. -/
theorem isOmegaContinuable_borelConv_of_differentiable {Ω : Set ℂ} {ϕ ψ : ℂ → ℂ}
    (hϕ : Differentiable ℂ ϕ) (hψ : IsOmegaContinuable Ω ψ) :
    IsOmegaContinuable Ω (borelConv ϕ ψ) := by
  sorry

end Resurgence

/-! ## Supplier contracts -/

-- Mathlib: Gamma, the radius of a power series, factorials, Jensen, removable
-- singularities, analytic continuation.
#check @Real.Gamma
#check @Real.Gamma_pos_of_pos
#check @Real.Gamma_nat_eq_factorial
#check @Real.Gamma_eq_integral
#check @FormalMultilinearSeries.ofScalars
#check @FormalMultilinearSeries.radius
#check @Nat.factorial_le_pow
#check @SeparatingDual.eq_zero_of_forall_dual_eq_zero
#check @ContinuousLinearMap.intervalIntegral_comp_comm
#check @AnalyticOnNhd.circleAverage_log_norm
#check @Complex.differentiableOn_update_limUnder_of_bddAbove
#check @AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
#check @Stirling.factorial_isEquivalent_stirling
#check @MeasureTheory.integral_prod
-- Tau Ceti: Cauchy's theorem and the residue theorem on a star-shaped domain.
#check @TauCeti.Contour.cauchyTheorem_starConvex
#check @TauCeti.Contour.classicalResidueTheorem_starConvex
-- Tau Ceti: analytic continuation along paths.
#check @TauCeti.ContinuesAlong
#check @TauCeti.IsAnalyticContinuationAlong

end TauCetiRoadmap.BorelSummabilityAndResurgence
