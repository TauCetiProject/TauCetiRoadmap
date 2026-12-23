import Mathlib
import TauCeti.Analysis.MellinTransform.Convolution
import TauCeti.Analysis.Contour.Residue.Basic
import TauCeti.Analysis.Asymptotics.Expansion.Basic

/-!
# The Mellin transform on weighted spaces: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

The transform is Mathlib's `mellin`, `∫₀^∞ t^{s-1} f(t) dt`, with `MellinConvergent` for absolute
convergence and `mellinInv σ F x = (2π)⁻¹ ∫ x^{-(σ+iτ)} F(σ+iτ) dτ`. The space `X_c` is
`MellinConvergent f c`; `X²_c` is `MemLp f 2 (mellinL2Measure c)`. Quantities that can be
infinite are `ℝ≥0∞`-valued (`mellinWeightedENorm`), and conditionally convergent integrals are
stated as limits of truncated integrals, never as Bochner integrals.

The Mellin convolution is Tau Ceti's `TauCeti.mellinConv`, residues are Tau Ceti's
`TauCeti.Contour.residue`, and asymptotic expansions are Tau Ceti's
`Asymptotics.HasAsymptoticExpansion`. The file ends with `#check` lines for the supplier
declarations the README names.

Two headlines of 1.1, `mellinConvergent_iff_mellinWeightedENorm_lt_top` and
`eNorm_mellin_le_mellinWeightedENorm`, are short API lemmas (an unfolding of `IntegrableOn` and
the bound of a Bochner integral by the lower integral of the norm); they are kept as the interface
the rest of the roadmap cites.

Prose targets of the README, not stated here: the kernel `1/(x - t)` in 5.1, the mirror of 8.1
at `∞` and polarization in 4.1 (one-step corollaries of stated headlines);
the Plancherel identity and the inverse property on all of `X²_c` in 4.2 (consumed from
SpecialFunctionsAffineHeisenbergGroups §1.1 after multiplication by `x^c`); the instances of 5.1
(substitutions of supplier values into `tendsto_mellin_integral_kernel_mul`).
-/

noncomputable section

open MeasureTheory Set Filter Complex
open scoped ENNReal Topology

namespace TauCetiRoadmap.MellinTransformOnWeightedSpaces

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-! ## Layer 1: the spaces `X_c` and the transform on a strip -/

/-- README 1.1. The weighted norm `‖f‖_{X_c} = ∫₀^∞ x^{c-1} ‖f(x)‖ dx`, as an extended
nonnegative real; it is `⊤` exactly when an a.e.-strongly measurable `f` is not in `X_c`. -/
def mellinWeightedENorm (c : ℝ) (f : ℝ → E) : ℝ≥0∞ :=
  ∫⁻ x in Ioi 0, ENNReal.ofReal (x ^ (c - 1)) * ‖f x‖ₑ

/-- README 1.1. Absolute convergence is finiteness of the weighted norm. -/
theorem mellinConvergent_iff_mellinWeightedENorm_lt_top {f : ℝ → E}
    (hf : AEStronglyMeasurable f (volume.restrict (Ioi 0))) (s : ℂ) :
    MellinConvergent f s ↔ mellinWeightedENorm s.re f < ⊤ := by
  sorry

/-- README 1.1. The transform is bounded by the weighted norm on its line. -/
theorem eNorm_mellin_le_mellinWeightedENorm (f : ℝ → E) (s : ℂ) :
    ‖mellin f s‖ₑ ≤ mellinWeightedENorm s.re f := by
  sorry

/-- README 1.2. Holomorphy on the open strip (ProbabilisticAndMetricNumberTheoryPartII §2.5 in
Mellin form) and the logarithm rule for all derivatives. -/
theorem iteratedDeriv_mellin {f : ℝ → E} {a b : ℝ} (hf : ∀ σ ∈ Ioo a b, MellinConvergent f σ) :
    DifferentiableOn ℂ (mellin f) {s | s.re ∈ Ioo a b} ∧
      ∀ (r : ℕ) (s : ℂ), s.re ∈ Ioo a b →
        MellinConvergent (fun x => (Real.log x : ℂ) ^ r • f x) s ∧
          iteratedDeriv r (mellin f) s = mellin (fun x => (Real.log x : ℂ) ^ r • f x) s := by
  sorry

/-- README 1.2. Uniform Riemann–Lebesgue lemma on closed substrips. -/
theorem tendstoUniformlyOn_mellin_vertical {f : ℝ → E} {a b α β : ℝ}
    (hf : ∀ σ ∈ Ioo a b, MellinConvergent f σ) (hαβ : Icc α β ⊆ Ioo a b) :
    TendstoUniformlyOn (fun (τ σ : ℝ) => mellin f (σ + τ * I)) 0 (cocompact ℝ) (Icc α β) := by
  sorry

/-- README 1.2. Exponential decay on vertical lines from holomorphy in a sector. -/
theorem isBigO_mellin_of_differentiableOn_sector {f : ℝ → ℂ} {F : ℂ → ℂ}
    {a b α β σ₁ σ₂ ε : ℝ} (hα : 0 < α) (hαπ : α ≤ Real.pi) (hβ : 0 < β) (hβπ : β ≤ Real.pi)
    (hF : DifferentiableOn ℂ F {z | z ≠ 0 ∧ -α < z.arg ∧ z.arg < β})
    (hfF : ∀ x : ℝ, 0 < x → f x = F x)
    (h0 : ∀ α' < α, ∀ β' < β, ∀ δ > 0,
      F =O[𝓝[≠] 0 ⊓ 𝓟 {z | -α' ≤ z.arg ∧ z.arg ≤ β'}] fun z => ‖z‖ ^ (-a - δ))
    (hinf : ∀ α' < α, ∀ β' < β, ∀ δ > 0,
      F =O[Bornology.cobounded ℂ ⊓ 𝓟 {z | -α' ≤ z.arg ∧ z.arg ≤ β'}] fun z => ‖z‖ ^ (-b + δ))
    (hσ : Icc σ₁ σ₂ ⊆ Ioo a b) (hε : 0 < ε) :
    (fun p : ℝ × ℝ => mellin f (p.1 + p.2 * I))
        =O[𝓟 (Icc σ₁ σ₂) ×ˢ atTop] (fun p => Real.exp (-(β - ε) * p.2)) ∧
      (fun p : ℝ × ℝ => mellin f (p.1 + p.2 * I))
        =O[𝓟 (Icc σ₁ σ₂) ×ˢ atBot] (fun p => Real.exp ((α - ε) * p.2)) := by
  sorry

/-! ## Layer 2: operational rules -/

/-- README 2.1. The derivative rule for locally absolutely continuous `f`. -/
theorem mellin_mul_deriv_of_absolutelyContinuous {f : ℝ → ℂ} {s : ℂ}
    (hf : MellinConvergent f s) (hf' : MellinConvergent (fun x => (x : ℂ) * deriv f x) s)
    (hac : ∀ a b : ℝ, 0 < a → a ≤ b → AbsolutelyContinuousOnInterval f a b) :
    mellin (fun x => (x : ℂ) * deriv f x) s = -s * mellin f s := by
  sorry

/-- README 2.1. The rule for the `n`-th derivative. -/
theorem mellin_iteratedDeriv {f : ℝ → ℂ} {n : ℕ} {s : ℂ}
    (hf : ContDiffOn ℝ (n - 1 : ℕ) f (Ioi 0))
    (hac : ∀ a b : ℝ, 0 < a → a ≤ b →
      AbsolutelyContinuousOnInterval (iteratedDeriv (n - 1) f) a b)
    (hconv : ∀ k ≤ n, MellinConvergent (iteratedDeriv k f) (s - n + k)) :
    mellin (iteratedDeriv n f) s =
      (-1) ^ n * (∏ j ∈ Finset.range n, (s - (j + 1))) * mellin f (s - n) := by
  sorry

/-- README 2.1. The integral rule. -/
theorem hasMellin_integral_zero_left {f : ℝ → ℂ} {s : ℂ} (hs : s.re < 0)
    (hf : MellinConvergent f (s + 1)) :
    HasMellin (fun x => ∫ t in (0 : ℝ)..x, f t) s (-mellin f (s + 1) / s) := by
  sorry

/-- README 2.2. The Mellin differential operator `Θ_c f(x) = x f'(x) + c f(x)`. -/
def mellinDeriv (c : ℝ) (f : ℝ → ℂ) : ℝ → ℂ :=
  fun x => x * deriv f x + c * f x

/-- README 2.2. The Mellin–Sobolev class `W^{r,1}_c`. -/
structure MemMellinSobolev (r : ℕ) (c : ℝ) (g : ℝ → ℂ) : Prop where
  contDiffOn : ContDiffOn ℝ (r - 1 : ℕ) g (Ioi 0)
  absolutelyContinuousOnInterval :
    ∀ a b : ℝ, 0 < a → a ≤ b → AbsolutelyContinuousOnInterval (iteratedDeriv (r - 1) g) a b
  mellinConvergent : MellinConvergent g c
  mellinConvergent_iterate : MellinConvergent ((mellinDeriv c)^[r] g) c

/-- README 2.2. The Mellin derivative with the intermediate memberships, on its own line and off
it. -/
theorem mellin_iterate_mellinDeriv {r : ℕ} {c : ℝ} {g : ℝ → ℂ} (hg : MemMellinSobolev r c g) :
    (∀ k ≤ r, MellinConvergent ((mellinDeriv c)^[k] g) c) ∧
      (∀ τ : ℝ, mellin ((mellinDeriv c)^[r] g) (c + τ * I) =
        (-(τ * I)) ^ r * mellin g (c + τ * I)) ∧
      ∀ c' τ : ℝ, mellin ((mellinDeriv c')^[r] g) (c + τ * I) =
        ((c' : ℂ) - c - τ * I) ^ r * mellin g (c + τ * I) := by
  sorry

/-! ## Layer 3: inversion and uniqueness -/

/-- README 3.1. Inversion almost everywhere. -/
theorem mellinInv_mellin_ae_eq [CompleteSpace E] {f : ℝ → E} {c : ℝ}
    (hf : MellinConvergent f c) (hF : VerticalIntegrable (mellin f) c) :
    ∀ᵐ x ∂(volume.restrict (Ioi 0)), mellinInv c (mellin f) x = f x := by
  sorry

/-- README 3.1. Uniqueness from a set with an accumulation point in the strip. -/
theorem ae_eq_of_mellin_eqOn_of_accPt {f g : ℝ → ℂ} {a b : ℝ} {S : Set ℂ} {s₀ : ℂ}
    (hf : ∀ σ ∈ Ioo a b, MellinConvergent f σ) (hg : ∀ σ ∈ Ioo a b, MellinConvergent g σ)
    (hs₀ : s₀.re ∈ Ioo a b) (hacc : AccPt s₀ (𝓟 S))
    (h : EqOn (mellin f) (mellin g) S) : f =ᵐ[volume.restrict (Ioi 0)] g := by
  sorry

/-- README 3.2. Inversion from the transform side: the inverse transform does not depend on the
line, and its Mellin transform converges absolutely to `F` on the strip. -/
theorem hasMellin_mellinInv [CompleteSpace E] {F : ℂ → E} {a b c : ℝ}
    (hc : c ∈ Ioo a b) (hF : DifferentiableOn ℂ F {s | s.re ∈ Ioo a b})
    (hdecay : ∀ α β, Icc α β ⊆ Ioo a b →
      TendstoUniformlyOn (fun (τ σ : ℝ) => F (σ + τ * I)) 0 (cocompact ℝ) (Icc α β))
    (hint : ∀ σ ∈ Ioo a b, VerticalIntegrable F σ) :
    (∀ c' ∈ Ioo a b, ∀ x : ℝ, 0 < x → mellinInv c' F x = mellinInv c F x) ∧
      ∀ s : ℂ, s.re ∈ Ioo a b → HasMellin (mellinInv c F) s (F s) := by
  sorry

/-! ## Layer 4: the transform on `X²_c` -/

/-- README 4.1. The measure `x^{2c-1} dx` on `(0, ∞)`; `X²_c` is `L²` of it. -/
def mellinL2Measure (c : ℝ) : Measure ℝ :=
  (volume.restrict (Ioi 0)).withDensity fun x => ENNReal.ofReal (x ^ (2 * c - 1))

/-- README 4.1. The Plancherel identity on `X_c ∩ X²_c`, with the Lebesgue-integral transform. -/
theorem integral_norm_sq_mul_rpow_eq {f : ℝ → ℂ} {c : ℝ} (hf : MellinConvergent f c)
    (hf₂ : MemLp f 2 (mellinL2Measure c)) :
    MemLp (fun τ : ℝ => mellin f (c + τ * I)) 2 volume ∧
      ∫ x in Ioi 0, ‖f x‖ ^ 2 * x ^ (2 * c - 1) =
        (2 * Real.pi)⁻¹ * ∫ τ : ℝ, ‖mellin f (c + τ * I)‖ ^ 2 := by
  sorry

/-- README 4.2. The transform on `X²_c` as the limit in mean of the transforms of the truncations
`1_{[1/ρ, ρ]} f`, with agreement on `X_c ∩ X²_c`. -/
theorem exists_tendsto_eLpNorm_mellin_truncate {f : ℝ → ℂ} {c : ℝ}
    (hf₂ : MemLp f 2 (mellinL2Measure c)) :
    ∃ F : ℝ → ℂ, MemLp F 2 volume ∧
      Tendsto (fun ρ : ℝ => eLpNorm
        (fun τ : ℝ => mellin ((Icc ρ⁻¹ ρ).indicator f) (c + τ * I) - F τ) 2 volume)
        atTop (𝓝 0) ∧
      (MellinConvergent f c → F =ᵐ[volume] fun τ => mellin f (c + τ * I)) := by
  sorry

/-- README 4.2. The inverse on `X²_c` as the limit in mean of truncated inverse integrals. -/
theorem exists_tendsto_eLpNorm_mellinInv_truncate {G : ℝ → ℂ} {c : ℝ}
    (hG : MemLp G 2 volume) :
    ∃ g : ℝ → ℂ, MemLp g 2 (mellinL2Measure c) ∧
      Tendsto (fun T : ℝ => eLpNorm (fun x : ℝ =>
          (2 * Real.pi)⁻¹ * (∫ τ in -T..T, (x : ℂ) ^ (-(c + τ * I)) * G τ) - g x)
        2 (mellinL2Measure c)) atTop (𝓝 0) := by
  sorry

/-- README 4.3. The convolution theorem and the norm bound for `f ∈ X²_c` and `g ∈ X_c`. -/
theorem mellinConv_memLp_and_tendsto {f g : ℝ → ℂ} {c : ℝ} {F : ℝ → ℂ}
    (hf₂ : MemLp f 2 (mellinL2Measure c)) (hg : MellinConvergent g c)
    (hF : Tendsto (fun ρ : ℝ => eLpNorm
      (fun τ : ℝ => mellin ((Icc ρ⁻¹ ρ).indicator f) (c + τ * I) - F τ) 2 volume) atTop (𝓝 0)) :
    MemLp (TauCeti.mellinConv f g) 2 (mellinL2Measure c) ∧
      eLpNorm (TauCeti.mellinConv f g) 2 (mellinL2Measure c) ≤
        eLpNorm f 2 (mellinL2Measure c) * mellinWeightedENorm c g ∧
      Tendsto (fun ρ : ℝ => eLpNorm
        (fun τ : ℝ => mellin ((Icc ρ⁻¹ ρ).indicator (TauCeti.mellinConv f g)) (c + τ * I) -
          F τ * mellin g (c + τ * I)) 2 volume) atTop (𝓝 0) := by
  sorry

/-! ## Layer 5: transforms of integral operators and further pairs -/

/-- README 5.1. Improper product kernels. -/
theorem tendsto_mellin_integral_kernel_mul {h f : ℝ → ℂ} {H s : ℂ}
    (hh : LocallyIntegrableOn h (Ioi 0))
    (hbdd : ∃ C, ∀ R > 0, ‖∫ y in (0 : ℝ)..R, (y : ℂ) ^ (s - 1) * h y‖ ≤ C)
    (hH : Tendsto (fun R : ℝ => ∫ y in (0 : ℝ)..R, (y : ℂ) ^ (s - 1) * h y) atTop (𝓝 H))
    (hf : MellinConvergent f (1 - s))
    (hdouble : ∀ R > 0, Integrable (Function.uncurry fun x t : ℝ =>
      x ^ (s.re - 1) * ‖h (x * t) * f t‖) ((volume.restrict (Ioc 0 R)).prod
        (volume.restrict (Ioi 0)))) :
    Tendsto (fun R : ℝ => ∫ x in (0 : ℝ)..R,
        (x : ℂ) ^ (s - 1) * ∫ t in Ioi 0, h (x * t) * f t) atTop
      (𝓝 (H * mellin f (1 - s))) := by
  sorry

/-- README 5.1. The one-sided Hilbert transform `p.v. ∫₀^∞ f(t) / (t - x) dt` on `X²_σ`,
`0 < σ < 1`: the truncated operators `f ⋆ k_ε`, with `k_ε(u) = (1 - u)⁻¹` off `[1 - ε, 1 + ε]`,
converge in `X²_σ`, and the limit has Mellin multiplier `π cot(πs)` on the line. -/
theorem exists_tendsto_eLpNorm_mellinConv_pvKernel {f F : ℝ → ℂ} {σ : ℝ} (hσ₀ : 0 < σ)
    (hσ₁ : σ < 1) (hf₂ : MemLp f 2 (mellinL2Measure σ))
    (hF : Tendsto (fun ρ : ℝ => eLpNorm
      (fun τ : ℝ => mellin ((Icc ρ⁻¹ ρ).indicator f) (σ + τ * I) - F τ) 2 volume) atTop (𝓝 0)) :
    ∃ Hf : ℝ → ℂ, MemLp Hf 2 (mellinL2Measure σ) ∧
      Tendsto (fun ε : ℝ => eLpNorm (fun x : ℝ =>
          TauCeti.mellinConv f ((Icc (1 - ε) (1 + ε))ᶜ.indicator fun u : ℝ => (1 - (u : ℂ))⁻¹) x -
            Hf x) 2 (mellinL2Measure σ)) (𝓝[>] 0) (𝓝 0) ∧
      Tendsto (fun ρ : ℝ => eLpNorm (fun τ : ℝ =>
          mellin ((Icc ρ⁻¹ ρ).indicator Hf) (σ + τ * I) -
            Real.pi * Complex.cos (Real.pi * (σ + τ * I)) / Complex.sin (Real.pi * (σ + τ * I)) *
              F τ) 2 volume) atTop (𝓝 0) := by
  sorry

/-- README 5.2. The principal-value pair `(1 - x)⁻¹ ↦ π cot(πs)` on `0 < Re s < 1`. -/
theorem tendsto_mellin_inv_one_sub_pv {s : ℂ} (hs₀ : 0 < s.re) (hs₁ : s.re < 1) :
    Tendsto (fun ε : ℝ => ∫ x in Ioi 0 \ Icc (1 - ε) (1 + ε), (x : ℂ) ^ (s - 1) / (1 - x))
      (𝓝[>] 0)
      (𝓝 (Real.pi * Complex.cos (Real.pi * s) / Complex.sin (Real.pi * s))) := by
  sorry

/-- README 5.2. The pair `log(1 + x) ↦ π / (s sin(πs))` on `-1 < Re s < 0`. -/
theorem hasMellin_log_one_add {s : ℂ} (hs₀ : -1 < s.re) (hs₁ : s.re < 0) :
    HasMellin (fun x : ℝ => (Real.log (1 + x) : ℂ)) s
      (Real.pi / (s * Complex.sin (Real.pi * s))) := by
  sorry

/-- README 5.2. The pair `log |1 - x| ↦ π cot(πs) / s` on `-1 < Re s < 0`. -/
theorem hasMellin_log_abs_one_sub {s : ℂ} (hs₀ : -1 < s.re) (hs₁ : s.re < 0) :
    HasMellin (fun x : ℝ => (Real.log |1 - x| : ℂ)) s
      (Real.pi * Complex.cos (Real.pi * s) / (s * Complex.sin (Real.pi * s))) := by
  sorry

/-! ## Layer 6: harmonic sums and `ζ` -/

/-- README 6.1. Müntz's formula. -/
theorem riemannZeta_mul_mellin_eq_integral {f : ℝ → ℂ} {b : ℝ} (hb : 1 < b)
    (hbv : BoundedVariationOn f (Ioi 0)) (hinf : f =O[atTop] fun x => x ^ (-b))
    {s : ℂ} (hs₀ : 0 < s.re) (hs₁ : s.re < 1) :
    IntegrableOn (fun x : ℝ => (x : ℂ) ^ (s - 1) *
        (∑' n : ℕ, f (((n : ℝ) + 1) * x) - mellin f 1 / x))
        (Ioi 0) ∧
      riemannZeta s * mellin f s =
        ∫ x : ℝ in Ioi 0,
          (x : ℂ) ^ (s - 1) * (∑' n : ℕ, f (((n : ℝ) + 1) * x) - mellin f 1 / x) := by
  sorry

/-- README 6.2. The Bose pair continued to `0 < Re s < 1`. -/
theorem hasMellin_one_div_exp_sub_one_sub_inv {s : ℂ} (hs₀ : 0 < s.re) (hs₁ : s.re < 1) :
    HasMellin (fun x : ℝ => 1 / (Real.exp x - 1 : ℂ) - 1 / x) s (Gamma s * riemannZeta s) := by
  sorry

/-- README 6.2. The Bose pair continued to `-1 < Re s < 0`. -/
theorem hasMellin_one_div_exp_sub_one_sub_inv_add_half {s : ℂ} (hs₀ : -1 < s.re)
    (hs₁ : s.re < 0) :
    HasMellin (fun x : ℝ => 1 / (Real.exp x - 1 : ℂ) - 1 / x + 1 / 2) s
      (Gamma s * riemannZeta s) := by
  sorry

/-- README 6.2. The Fermi pair, away from the junk value of `riemannZeta 1`. -/
theorem hasMellin_one_div_exp_add_one {s : ℂ} (hs : 0 < s.re) (hs1 : s ≠ 1) :
    HasMellin (fun x : ℝ => 1 / (Real.exp x + 1 : ℂ)) s
      ((1 - 2 ^ (1 - s)) * Gamma s * riemannZeta s) := by
  sorry

/-! ## Layer 7: Ramanujan's master theorem -/

/-- README 7.1. Ramanujan's master theorem in Hardy's form. -/
theorem ramanujan_master_theorem {φ : ℂ → ℂ} {δ C P A : ℝ} (hδ₀ : 0 < δ) (hδ₁ : δ < 1)
    (hA : A < Real.pi) (hφ : ∀ z : ℂ, -δ < z.re → DifferentiableAt ℂ φ z)
    (hbd : ∀ z : ℂ, -δ < z.re → ‖φ z‖ ≤ C * Real.exp (P * z.re + A * |z.im|)) :
    ∃ F : ℂ → ℂ, DifferentiableOn ℂ F {x | x ∈ slitPlane ∧ |x.arg| < Real.pi - A} ∧
      (∀ x : ℝ, 0 < x → x < Real.exp (-P) →
        HasSum (fun k : ℕ => φ k * (-(x : ℂ)) ^ k) (F x)) ∧
      ∀ s : ℂ, 0 < s.re → s.re < δ →
        HasMellin (fun x : ℝ => F x) s (Real.pi / Complex.sin (Real.pi * s) * φ (-s)) := by
  sorry

/-! ## Layer 8: logarithmic singular expansions and the asymptotics of inverse transforms -/

/-- README 8.1. Meromorphic continuation from an expansion with logarithmic terms at `0⁺`. -/
theorem exists_meromorphic_mellin_continuation {f : ℝ → ℂ} {A a : ℕ → ℂ} {n : ℕ → ℕ} {b : ℝ}
    (hfc : LocallyIntegrableOn f (Ioi 0)) (hstrip : -(a 0).re < b)
    (ha : Monotone fun k => (a k).re) (hainf : Tendsto (fun k => (a k).re) atTop atTop)
    (hf : Asymptotics.HasAsymptoticExpansion (𝓝[>] 0)
      (fun k (x : ℝ) => (x : ℂ) ^ a k * (Real.log x : ℂ) ^ n k) A f)
    (hb : ∀ b' < b, f =O[atTop] fun x => x ^ (-b')) :
    ∃ G : ℂ → ℂ, MeromorphicOn G {s | s.re < b} ∧
      (∀ s : ℂ, -(a 0).re < s.re → s.re < b → G s = mellin f s) ∧
      (∀ s : ℂ, s.re < b → (∀ k, s ≠ -a k) → DifferentiableAt ℂ G s) ∧
      ∀ N : ℕ, ∀ s : ℂ, s.re < b → -(a N).re < s.re → (∀ k < N, s ≠ -a k) →
        G s = mellin (fun x => (Ioc 0 1).indicator (fun x =>
              f x - ∑ k ∈ Finset.range N, (x : ℂ) ^ a k * (Real.log x : ℂ) ^ n k * A k) x) s +
          ∑ k ∈ Finset.range N, A k * (-1) ^ n k * (n k).factorial / (s + a k) ^ (n k + 1) +
          mellin ((Ioi 1).indicator f) s := by
  sorry

/-- README 8.2. The asymptotic expansion of an inverse transform from the poles to the right of
the line, with an improper, uniformly convergent integral on the far line. -/
theorem isLittleO_mellinInv_add_sum_residue {F : ℂ → ℂ} {c β X : ℝ} (hcβ : c < β)
    (hX : 0 < X) (P : Finset ℂ) (hP : ∀ p ∈ P, c < p.re ∧ p.re < β)
    (hF : DifferentiableOn ℂ F ({s | c ≤ s.re ∧ s.re ≤ β} \ ↑P))
    (hm : ∀ p ∈ P, MeromorphicAt F p)
    (hdecay : TendstoUniformlyOn (fun (τ σ : ℝ) => F (σ + τ * I)) 0 (cocompact ℝ) (Icc c β))
    (hc : VerticalIntegrable F c)
    (hβ : ∃ L : ℝ → ℂ, TendstoUniformlyOn (fun (T x : ℝ) => ∫ τ in -T..T,
      (x : ℂ) ^ (-(τ * I)) * F (β + τ * I)) L atTop (Ici X)) :
    (fun x : ℝ => mellinInv c F x +
        ∑ p ∈ P, TauCeti.Contour.residue (fun s => (x : ℂ) ^ (-s) * F s) p)
      =o[atTop] fun x => x ^ (-β) := by
  sorry

/-- README 8.2. The residues of `x^{-s} F(s)` at a pole of order `k` are `x^{-p}` times a
polynomial in `log x` of degree less than `k`. -/
theorem residue_cpow_neg_mul_eq {F : ℂ → ℂ} {p : ℂ} (hF : MeromorphicAt F p)
    (hp : meromorphicOrderAt F p < 0) :
    ∃ Q : Polynomial ℂ, Q.natDegree < (-(meromorphicOrderAt F p).untop₀).toNat ∧
      ∀ x : ℝ, 0 < x → TauCeti.Contour.residue (fun s => (x : ℂ) ^ (-s) * F s) p =
        (x : ℂ) ^ (-p) * Q.eval (Real.log x : ℂ) := by
  sorry

end TauCetiRoadmap.MellinTransformOnWeightedSpaces

-- Supplier declarations named in the README.

#check @mellin
#check @MellinConvergent
#check @HasMellin
#check @mellinInv
#check @Complex.VerticalIntegrable
#check @mellin_comp_mul_left
#check @mellin_cpow_smul
#check @mellin_comp_inv
#check @mellin_comp_rpow
#check @mellin_eq_fourier
#check @mellinInv_mellin_eq
#check @mellin_differentiableAt_of_isBigO_rpow
#check @MeasureTheory.Lp.fourierTransformₗᵢ
#check @AbsolutelyContinuousOnInterval
#check @BoundedVariationOn
#check @AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq
#check @integral_boundary_rect_eq_zero_of_differentiableOn
#check @TauCeti.mellinConv
#check @TauCeti.hasMellin_mellinConv
#check @TauCeti.mellinConv_comm_of_pos
#check @TauCeti.Contour.residue
#check @Asymptotics.HasAsymptoticExpansion
