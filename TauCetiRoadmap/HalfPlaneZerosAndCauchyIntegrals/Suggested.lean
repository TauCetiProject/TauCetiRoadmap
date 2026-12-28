import Mathlib
import TauCeti.Analysis.Fourier.Winding
import TauCeti.Analysis.SpecialFunctions.Erf.Complex

/-!
# Zeros of holomorphic functions in a half-plane and positive values of Cauchy integrals

**This file is not the roadmap.** The roadmap is `README.md`, which is definitive. The statements
below are suggested forms of its targets, and the file is not an exhaustive checklist: the README
has further targets, stated in prose. The theorem `exists_unique_zero_norm_sub_newton_le` (§4.5) is
given with its proof; the other theorems have the proof `sorry`.

The Faddeeva function is Tau Ceti's `TauCeti.faddeeva`, and the winding number of a loop without
zeros on `UnitAddCircle` is Tau Ceti's `ContinuousMap.windingNumber`. The definitions of the
pointwise Hilbert transform are copied from the roadmap `HilbertTransformOnTheLine`, which owns
them.

The `#check` lines after a theorem name the library results that its proof route uses.
The routes also use, from Tau Ceti modules that no statement here needs,
`TauCeti.Contour.windingNumber_comp_circleMap_eq_card_zeroMultiset`, `TauCeti.rouche_symm` and
`TauCeti.rouche_symm_existsUnique_eq_zero_and_deriv_ne_zero_iff`.
The README also names Mathlib's `Complex.slitPlane` and
`ContractingWith.apriori_dist_iterate_fixedPoint_le`.
-/

open MeasureTheory Filter Topology Set Complex Bornology Asymptotics
open scoped Real ENNReal NNReal FourierTransform

noncomputable section

namespace TauCetiRoadmap.HalfPlaneZerosAndCauchyIntegrals

/-! ## Definitions of the roadmap `HilbertTransformOnTheLine` §1.1, copied verbatim -/

section Copied

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- `HilbertTransformOnTheLine.hilbertTruncated`. -/
def hilbertTruncated (f : ℝ → E) (ε x : ℝ) : E :=
  π⁻¹ • ∫ y in {y : ℝ | ε < |x - y|}, (x - y)⁻¹ • f y

/-- `HilbertTransformOnTheLine.HasHilbertTransformAt`. -/
def HasHilbertTransformAt (f : ℝ → E) (L : E) (x : ℝ) : Prop :=
  Tendsto (fun ε => hilbertTruncated f ε x) (𝓝[>] 0) (𝓝 L)

open Classical in
/-- `HilbertTransformOnTheLine.hilbertTransform`. -/
def hilbertTransform (f : ℝ → E) (x : ℝ) : E :=
  if h : ∃ L, HasHilbertTransformAt f L x then h.choose else 0

end Copied

/-! ## Layer 1: boundary values of Cauchy integrals -/

section Cauchy

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- The Cauchy integral `∫ g(t) / (t - z) dt` of a density on the real line. -/
def cauchyIntegral (g : ℝ → E) (z : ℂ) : E :=
  ∫ t : ℝ, ((t : ℂ) - z)⁻¹ • g t

/-- The Cauchy integral in the open upper half-plane, with the value `π i (g + i H g)` on the
real axis. Below the real axis the value has no meaning. -/
def cauchyUpper (g : ℝ → E) (z : ℂ) : E :=
  if 0 < z.im then cauchyIntegral g z
  else (π * I : ℂ) • (g z.re + I • hilbertTransform g z.re)

/-- A uniform Dini condition on a set: a monotone modulus `ω` with `ω(s)/s` integrable at `0`. -/
def IsDiniOn (g : ℝ → E) (U : Set ℝ) : Prop :=
  ∃ ω : ℝ → ℝ, Monotone ω ∧ IntegrableOn (fun s => ω s / s) (Ioc 0 1) ∧
    ∀ s ∈ U, ∀ t ∈ U, ‖g s - g t‖ ≤ ω |s - t|

/-- A Dini condition near each point of a set. -/
def IsLocallyDiniOn (g : ℝ → E) (U : Set ℝ) : Prop :=
  ∀ x ∈ U, ∃ V ∈ 𝓝 x, IsDiniOn g V

/-- §1.1 -/
theorem exists_hasHilbertTransformAt_tendsto_cauchyIntegral {g : ℝ → E}
    (hg : Integrable fun t : ℝ => (1 + |t|)⁻¹ • g t) {x : ℝ}
    (hx : IntegrableOn (fun t : ℝ => |t - x|⁻¹ • (g t - g x)) (Icc (x - 1) (x + 1))) :
    ∃ L : E, HasHilbertTransformAt g L x ∧ ∀ a : ℝ,
      Tendsto (cauchyIntegral g) (𝓝[{z : ℂ | 0 < z.im ∧ |z.re - x| ≤ a * z.im}] (x : ℂ))
        (𝓝 ((π * I : ℂ) • (g x + I • L))) := by
  sorry

#check @MeasureTheory.tendsto_integral_filter_of_dominated_convergence

/-- §1.2 -/
theorem hasDerivAt_cauchyIntegral {g : ℝ → E} (hg : Integrable fun t : ℝ => (1 + |t|)⁻¹ • g t)
    {z : ℂ} (hz : z.im ≠ 0) :
    HasDerivAt (cauchyIntegral g) (∫ t : ℝ, (((t : ℂ) - z) ^ 2)⁻¹ • g t) z := by
  sorry

#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le

/-- §1.2 -/
theorem continuousOn_cauchyUpper {g : ℝ → E}
    (hg : Integrable fun t : ℝ => (1 + |t|)⁻¹ • g t) {U : Set ℝ} (hU : IsLocallyDiniOn g U) :
    ContinuousOn (cauchyUpper g) {z : ℂ | 0 < z.im ∨ z.im = 0 ∧ z.re ∈ U} := by
  sorry

#check @TendstoUniformlyOn.continuousOn

/-- §1.2 -/
theorem tendsto_cauchyUpper_cobounded {g : ℝ → E} {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ⊤)
    (hg : MemLp g p) (hD : IsDiniOn g univ) :
    Tendsto (cauchyUpper g) (cobounded ℂ ⊓ 𝓟 {z | 0 ≤ z.im}) (𝓝 0) := by
  sorry

#check @MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg

/-- §1.3 -/
theorem hasDerivWithinAt_cauchyUpper {g g' : ℝ → E} (hd : ∀ t, HasDerivAt g (g' t) t)
    (hg : Integrable fun t : ℝ => (1 + |t|)⁻¹ • g t)
    (hg' : Integrable fun t : ℝ => (1 + |t|)⁻¹ • g' t) (hD : IsLocallyDiniOn g' univ)
    {z : ℂ} (hz : 0 ≤ z.im) :
    HasDerivWithinAt (cauchyUpper g) (cauchyUpper g' z) {z | 0 ≤ z.im} z := by
  sorry

#check @MeasureTheory.integral_bilinear_hasDerivAt_right_eq_neg_left_of_integrable
#check @hasFDerivWithinAt_closure_of_tendsto_fderiv

/-- §1.3 -/
theorem exists_hasDerivWithinAt_cauchyUpper_of_local {g g' : ℝ → E}
    (hg : Integrable fun t : ℝ => (1 + |t|)⁻¹ • g t) {x : ℝ} {V : Set ℝ} (hV : V ∈ 𝓝 x)
    (hd : ∀ t ∈ V, HasDerivAt g (g' t) t) (hD : IsDiniOn g' V) :
    ∃ L : E, HasDerivAt (hilbertTransform g) L x ∧
      HasDerivWithinAt (cauchyUpper g) ((π * I : ℂ) • (g' x + I • L)) {z | 0 ≤ z.im} x := by
  sorry

/-- §1.3 -/
theorem exists_forall_holderOnWith_cauchyUpper {α : ℝ≥0} (hα : 0 < α) (hα' : α < 1) :
    ∃ C : ℝ≥0, ∀ (g : ℝ → E) (K : ℝ≥0), (Integrable fun t : ℝ => (1 + |t|)⁻¹ • g t) →
      HolderWith K α g → HolderOnWith (C * K) α (cauchyUpper g) {z | 0 ≤ z.im} := by
  sorry

/-- §1.4 -/
theorem cauchyUpper_eq_integral_fourier {g : ℝ → E} (hc : Continuous g) (hg : Integrable g)
    (hF : Integrable (𝓕 g)) {z : ℂ} (hz : 0 ≤ z.im) :
    cauchyUpper g z = (2 * π * I : ℂ) • ∫ s in Ioi (0 : ℝ), exp (2 * π * I * s * z) • 𝓕 g s := by
  sorry

#check @MeasureTheory.Integrable.fourierInv_fourier_eq
#check @MeasureTheory.integral_integral_swap

end Cauchy

/-! ## Layer 2: the argument principle on a half-plane -/

/-- A function that is continuous on the closed upper half-plane, holomorphic on the open one and
has the limit `L` at infinity. -/
structure IsHalfPlaneFunction (f : ℂ → ℂ) (L : ℂ) : Prop where
  continuousOn : ContinuousOn f {z | 0 ≤ z.im}
  differentiableOn : DifferentiableOn ℂ f {z | 0 < z.im}
  tendsto : Tendsto f (cobounded ℂ ⊓ 𝓟 {z | 0 ≤ z.im}) (𝓝 L)

/-- The number of zeros in the open upper half-plane, with multiplicity. -/
def zeroCount (f : ℂ → ℂ) : ℕ :=
  ∑ᶠ z ∈ {z : ℂ | 0 < z.im}, analyticOrderNatAt f z

/-- The index of a curve on the line whose limits at both ends agree: the increment of a
continuous logarithm, divided by `2 π i`. -/
def HasLineIndex (φ : ℝ → ℂ) (n : ℤ) : Prop :=
  ∃ (l : ℝ → ℂ) (a b : ℂ), Continuous l ∧ (∀ x, exp (l x) = φ x) ∧
    Tendsto l atBot (𝓝 a) ∧ Tendsto l atTop (𝓝 b) ∧ b - a = 2 * π * I * n

/-- §2.1 -/
theorem hasLineIndex_windingNumber (ψ : C(UnitAddCircle, ℂ)) (hψ : ∀ s, ψ s ≠ 0) :
    HasLineIndex (fun x : ℝ => ψ ((Real.arctan x / π + 1 / 2 : ℝ) : UnitAddCircle))
      (ψ.windingNumber hψ) := by
  sorry

#check @ContinuousMap.exists_eq_fourier_mul_exp

/-- §2.1 -/
theorem existsUnique_hasLineIndex {φ : ℝ → ℂ} (hc : Continuous φ) (h0 : ∀ x, φ x ≠ 0) {L : ℂ}
    (hL : L ≠ 0) (hφ : Tendsto φ (cobounded ℝ) (𝓝 L)) : ∃! n : ℤ, HasLineIndex φ n := by
  sorry

/-- §2.2 -/
theorem hasLineIndex_zeroCount {f : ℂ → ℂ} {L : ℂ} (hf : IsHalfPlaneFunction f L) (hL : L ≠ 0)
    (h0 : ∀ x : ℝ, f x ≠ 0) :
    {z : ℂ | 0 < z.im ∧ f z = 0}.Finite ∧ HasLineIndex (fun x : ℝ => f x) (zeroCount f) := by
  sorry

#check @ContinuousMap.coe_windingNumber_eq_contour_windingNumber_unitAddCircle
#check @ContinuousMap.windingNumber_eq_of_norm_sub_lt
#check @analyticOrderAt_comp_of_deriv_ne_zero

/-- §2.3 -/
theorem hasLineIndex_finsum_meromorphicOrderAt {f : ℂ → ℂ} {L : ℂ} (hL : L ≠ 0) (S : Finset ℂ)
    (hS : ∀ s ∈ S, 0 < s.im) (hm : MeromorphicOn f {z | 0 < z.im})
    (hc : ContinuousOn f ({z | 0 ≤ z.im} \ S)) (hd : DifferentiableOn ℂ f ({z | 0 < z.im} \ S))
    (hlim : Tendsto f (cobounded ℂ ⊓ 𝓟 {z | 0 ≤ z.im}) (𝓝 L)) (h0 : ∀ x : ℝ, f x ≠ 0) :
    HasLineIndex (fun x : ℝ => f x)
      (∑ᶠ z ∈ {z : ℂ | 0 < z.im}, (meromorphicOrderAt f z).untop₀) := by
  sorry

/-- §2.4 -/
theorem tendsto_im_log_sub_im_log {f : ℂ → ℂ} {L : ℂ} (hL : L ≠ 0) (n : ℕ)
    (hc : ContinuousOn f {z | 0 ≤ z.im}) (hd : DifferentiableOn ℂ f {z | 0 < z.im})
    (hlim : Tendsto (fun z => f z / z ^ n) (cobounded ℂ ⊓ 𝓟 {z | 0 ≤ z.im}) (𝓝 L))
    (h0 : ∀ x : ℝ, f x ≠ 0) {l : ℝ → ℂ} (hl : Continuous l) (hexp : ∀ x : ℝ, exp (l x) = f x) :
    Tendsto (fun R : ℝ => (l R).im - (l (-R)).im) atTop (𝓝 (2 * π * zeroCount f - n * π)) := by
  sorry

/-- §2.4 -/
theorem integral_div_eq_zeroCount {f : ℂ → ℂ} {L : ℂ} (hf : IsHalfPlaneFunction f L) (hL : L ≠ 0)
    (h0 : ∀ x : ℝ, f x ≠ 0) {f' : ℝ → ℂ} (hd : ∀ x : ℝ, HasDerivAt (fun x : ℝ => f x) (f' x) x)
    (hi : Integrable fun x : ℝ => f' x / f x) :
    ∫ x : ℝ, f' x / f x = 2 * π * I * zeroCount f := by
  sorry

#check @MeasureTheory.integral_of_hasDerivAt_of_tendsto

/-- §2.5 -/
theorem zeroCount_eq_of_norm_sub_lt_add {f h : ℂ → ℂ} {L M : ℂ} (hf : IsHalfPlaneFunction f L)
    (hh : IsHalfPlaneFunction h M) (hLM : ‖L - M‖ < ‖L‖ + ‖M‖)
    (hlt : ∀ x : ℝ, ‖f x - h x‖ < ‖f x‖ + ‖h x‖) : zeroCount f = zeroCount h := by
  sorry

/-! ## Layer 3: signed crossings -/

/-- §3.1 -/
theorem HasLineIndex.two_mul_eq_sum_sign {φ : ℝ → ℂ} {n : ℤ} (hn : HasLineIndex φ n) {L : ℂ}
    (hL : L ∈ slitPlane) (hφ : Tendsto φ (cobounded ℝ) (𝓝 L)) (S : Finset ℝ)
    (hS : ∀ x, x ∈ S ↔ φ x ∉ slitPlane) (l r : ℝ → SignType)
    (hl : ∀ x ∈ S, ∀ᶠ y in 𝓝[<] x, SignType.sign (φ y).im = l x)
    (hr : ∀ x ∈ S, ∀ᶠ y in 𝓝[>] x, SignType.sign (φ y).im = r x) :
    2 * n = ∑ x ∈ S, ((l x : ℤ) - (r x : ℤ)) := by
  sorry

#check @continuousAt_clog
#check @Complex.arg_eq_pi_iff

/-- §3.2 -/
theorem two_mul_zeroCount_sub_eq_sum_sign {f : ℂ → ℂ} {L : ℂ} (hf : IsHalfPlaneFunction f L)
    {κ : ℝ} (hκ : L.im = 0 → L.re < κ) (hne : ∀ x : ℝ, f x ≠ κ) (S : Finset ℝ)
    (hS : ∀ x : ℝ, x ∈ S ↔ (f x).im = 0 ∧ κ < (f x).re) (l r : ℝ → SignType)
    (hl : ∀ x ∈ S, ∀ᶠ y : ℝ in 𝓝[<] x, SignType.sign (f y).im = l x)
    (hr : ∀ x ∈ S, ∀ᶠ y : ℝ in 𝓝[>] x, SignType.sign (f y).im = r x) :
    2 * (zeroCount (fun z => f z - κ) : ℤ) = ∑ x ∈ S, ((r x : ℤ) - (l x : ℤ)) := by
  sorry

/-- §3.3 -/
theorem exists_isHalfPlaneFunction_mul_prod_eq {f : ℂ → ℂ} {L : ℂ}
    (hf : IsHalfPlaneFunction f L) (hL : L ≠ 0) (S : Finset ℝ) (hS : ∀ x : ℝ, f x = 0 → x ∈ S)
    (m : ℝ → ℕ) (c : ℝ → ℂ) (hc : ∀ x ∈ S, c x ≠ 0)
    (hlim : ∀ x ∈ S, Tendsto (fun z : ℂ => f z / (z - x) ^ m x)
      (𝓝[{z : ℂ | 0 ≤ z.im} \ {(x : ℂ)}] (x : ℂ)) (𝓝 (c x))) :
    {z : ℂ | 0 < z.im ∧ f z = 0}.Finite ∧
      ∃ h : ℂ → ℂ, IsHalfPlaneFunction h L ∧ (∀ x : ℝ, h x ≠ 0) ∧
        (∀ z : ℂ, 0 ≤ z.im → h z * ∏ x ∈ S, (z - x) ^ m x = f z * ∏ x ∈ S, (z + I) ^ m x) ∧
        zeroCount h = zeroCount f := by
  sorry

/-! ## Layer 4: dependence on a parameter -/

/-- §4.1 -/
theorem eventually_zeroCount_eq {T : Type*} [TopologicalSpace T] {f : T → ℂ → ℂ} {L : T → ℂ}
    {t₀ : T} (hf : ∀ᶠ t in 𝓝 t₀, IsHalfPlaneFunction (f t) (L t))
    (hu : TendstoUniformlyOn f (f t₀) (𝓝 t₀) {z | 0 ≤ z.im}) (hL : L t₀ ≠ 0)
    (h0 : ∀ x : ℝ, f t₀ x ≠ 0) :
    ∀ᶠ t in 𝓝 t₀, (∀ x : ℝ, f t x ≠ 0) ∧ zeroCount (f t) = zeroCount (f t₀) := by
  sorry

/-- §4.1 -/
theorem zeroCount_sub_eq_of_isPreconnected {f : ℂ → ℂ} {L : ℂ} (hf : IsHalfPlaneFunction f L)
    {C : Set ℂ} (hC : IsPreconnected C) (hCL : L ∉ C) (hCf : ∀ x : ℝ, f x ∉ C) {w w' : ℂ}
    (hw : w ∈ C) (hw' : w' ∈ C) :
    zeroCount (fun z => f z - w) = zeroCount (fun z => f z - w') := by
  sorry

#check @IsPreconnected.constant
#check @AnalyticOnNhd.is_constant_or_isOpen

/-- §4.2 -/
theorem eventually_zeroCount_eq_add_card {f : ℝ → ℂ → ℂ} {L : ℝ → ℂ} {t₀ : ℝ}
    (hf : ∀ᶠ t in 𝓝 t₀, IsHalfPlaneFunction (f t) (L t))
    (hu : TendstoUniformlyOn f (f t₀) (𝓝 t₀) {z | 0 ≤ z.im}) (hL : L t₀ ≠ 0) (W : Finset ℝ)
    (hW : ∀ x : ℝ, x ∈ W ↔ f t₀ x = 0) (c d : ℝ → ℂ)
    (hd : ∀ x ∈ W, (fun p : ℝ × ℂ => f p.1 p.2 - c x * (p.2 - x) - d x * (p.1 - t₀))
      =o[𝓝[{p : ℝ × ℂ | 0 ≤ p.2.im}] (t₀, (x : ℂ))] fun p => p - (t₀, (x : ℂ)))
    (him : ∀ x ∈ W, (d x / c x).im ≠ 0) :
    ∀ᶠ t in 𝓝 t₀, zeroCount (f t) =
      zeroCount (f t₀) + (W.filter fun x => (t - t₀) * (d x / c x).im < 0).card := by
  sorry


/-- §4.3 -/
theorem zeroCount_sub_add_card {f : ℂ → ℂ} {L : ℂ} (hf : IsHalfPlaneFunction f L) (W : Finset ℝ)
    (P : ℝ → ℝ) (c : ℝ → ℂ) (hP : ∀ x ∈ W, f x = P x)
    (hW : ∀ (x κ : ℝ), (L.im = 0 → L.re < κ) → f x = κ → x ∈ W)
    (hd : ∀ x ∈ W, HasDerivWithinAt f (c x) {z | 0 ≤ z.im} x) (him : ∀ x ∈ W, (c x).im ≠ 0)
    {κ : ℝ} (hκ : L.im = 0 → L.re < κ) :
    zeroCount (fun z => f z - κ) + (W.filter fun x => κ ≤ P x ∧ (c x).im < 0).card =
      (W.filter fun x => κ < P x ∧ 0 < (c x).im).card := by
  sorry

/-- §4.4 -/
theorem eventually_exists_im_pos_eq_of_crossing {f : ℂ → ℂ} {x₀ κ₀ r : ℝ} (hr : 0 < r)
    (hc : ContinuousOn f (Metric.ball (x₀ : ℂ) r ∩ {z | 0 ≤ z.im}))
    (hd : DifferentiableOn ℂ f (Metric.ball (x₀ : ℂ) r ∩ {z | 0 < z.im})) (hx : f x₀ = κ₀)
    (hneg : ∀ᶠ x : ℝ in 𝓝[<] x₀, (f x).im < 0) (hpos : ∀ᶠ x : ℝ in 𝓝[>] x₀, 0 < (f x).im) :
    ∀ᶠ κ : ℝ in 𝓝[<] κ₀, ∃ z ∈ Metric.ball (x₀ : ℂ) r, 0 < z.im ∧ f z = κ := by
  sorry

/-- §4.5 -/
theorem exists_unique_zero_norm_sub_newton_le {𝕜 E F : Type*} [NontriviallyNormedField 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E] [NormedAddCommGroup F]
    [NormedSpace 𝕜 F] {f : E → F} (A : E ≃L[𝕜] F) {x : E} {r q : ℝ} (hr : 0 ≤ r) (hq : 0 ≤ q)
    (hq' : q < 1)
    (hf : ∀ z ∈ Metric.closedBall x r, ∀ w ∈ Metric.closedBall x r,
      ‖A.symm (f z - f w) - (z - w)‖ ≤ q * ‖z - w‖)
    (h0 : ‖A.symm (f x)‖ ≤ (1 - q) * r) :
    ∃ z ∈ Metric.closedBall x r, f z = 0 ∧ (∀ w ∈ Metric.closedBall x r, f w = 0 → w = z) ∧
      ‖z - (x - A.symm (f x))‖ ≤ q / (1 - q) * ‖A.symm (f x)‖ := by
  set T : E → E := fun z => z - A.symm (f z) with hT
  have hLip : ∀ z ∈ Metric.closedBall x r, ∀ w ∈ Metric.closedBall x r,
      ‖T z - T w‖ ≤ q * ‖z - w‖ := fun z hz w hw => by
    have h1 : T z - T w = -(A.symm (f z - f w) - (z - w)) := by
      simp only [hT, map_sub]
      abel
    rw [h1, norm_neg]
    exact hf z hz w hw
  have hx : x ∈ Metric.closedBall x r := Metric.mem_closedBall_self hr
  have hmaps : MapsTo T (Metric.closedBall x r) (Metric.closedBall x r) := fun z hz => by
    have h1 := hLip z hz x hx
    have h2 : ‖T x - x‖ ≤ (1 - q) * r := by simpa [hT] using h0
    rw [Metric.mem_closedBall, dist_eq_norm] at hz ⊢
    have h3 := norm_sub_le_norm_sub_add_norm_sub (T z) (T x) x
    nlinarith [mul_le_mul_of_nonneg_left hz hq]
  have : CompleteSpace (Metric.closedBall x r) := Metric.isClosed_closedBall.completeSpace_coe
  have : Nonempty (Metric.closedBall x r) := ⟨⟨x, hx⟩⟩
  have hcon : ContractingWith ⟨q, hq⟩ (hmaps.restrict T _ _) :=
    ⟨by exact_mod_cast hq', LipschitzWith.of_dist_le_mul fun z w => by
      rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm]
      exact hLip z z.2 w w.2⟩
  have hzero {w : E} : T w = w ↔ f w = 0 := by simp [hT]
  refine ⟨hcon.fixedPoint, hcon.fixedPoint.2,
    hzero.mp (congrArg Subtype.val hcon.fixedPoint_isFixedPt), fun w hw hw0 => ?_, ?_⟩
  · exact congrArg Subtype.val
      (hcon.fixedPoint_unique (x := ⟨w, hw⟩) (Subtype.ext (hzero.mpr hw0)))
  have h1 := hcon.apriori_dist_iterate_fixedPoint_le ⟨x, hx⟩ 1
  rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm, norm_sub_rev] at h1
  simp only [Function.iterate_one, MapsTo.val_restrict_apply, pow_one, hT, sub_sub_cancel] at h1
  calc _ ≤ ‖A.symm (f x)‖ * q / (1 - q) := h1
    _ = q / (1 - q) * ‖A.symm (f x)‖ := by ring

/-- §4.5 -/
theorem exists_unique_zero_abs_im_add_le {f f' : ℂ → ℂ} {x η r q : ℝ} {a : ℂ} (hr : 0 ≤ r)
    (ha : a ≠ 0) (hq : 0 ≤ q) (hq' : q < 1)
    (hd : ∀ z ∈ Metric.closedBall (x : ℂ) r, HasDerivAt f (f' z) z)
    (hb : ∀ z ∈ Metric.closedBall (x : ℂ) r, ‖f' z - a‖ ≤ q * ‖a‖) (hx : f x = η * I)
    (hη : |η| ≤ (1 - q) * ‖a‖ * r) :
    ∃ z ∈ Metric.closedBall (x : ℂ) r, f z = 0 ∧
      (∀ w ∈ Metric.closedBall (x : ℂ) r, f w = 0 → w = z) ∧
      |z.im + η * a.re / ‖a‖ ^ 2| ≤ q / (1 - q) * (|η| / ‖a‖) ∧
      |z.re - x + η * a.im / ‖a‖ ^ 2| ≤ q / (1 - q) * (|η| / ‖a‖) := by
  sorry

#check @Convex.norm_image_sub_le_of_norm_hasDerivWithin_le

/-- §4.6 -/
theorem isEquivalent_zero_sub {T : Type*} {l : Filter T} {f f' : T → ℂ → ℂ} {x η r q : T → ℝ}
    {a : T → ℂ} (hr : ∀ᶠ t in l, 0 < r t) (ha : ∀ᶠ t in l, a t ≠ 0)
    (hd : ∀ᶠ t in l, ∀ z ∈ Metric.closedBall (x t : ℂ) (r t), HasDerivAt (f t) (f' t z) z)
    (hb : ∀ᶠ t in l, ∀ z ∈ Metric.closedBall (x t : ℂ) (r t), ‖f' t z - a t‖ ≤ q t * ‖a t‖)
    (hq : Tendsto q l (𝓝 0)) (hx : ∀ᶠ t in l, f t (x t) = η t * I)
    (hη : η =o[l] fun t => ‖a t‖ * r t) :
    (∀ᶠ t in l, ∃! z, z ∈ Metric.closedBall (x t : ℂ) (r t) ∧ f t z = 0) ∧
      ∀ z : T → ℂ, (∀ᶠ t in l, z t ∈ Metric.closedBall (x t : ℂ) (r t) ∧ f t (z t) = 0) →
        (fun t => z t - x t) ~[l] fun t => -(η t * I / a t) := by
  sorry

#check @Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le

/-! ## Layer 5: positive values of the Cauchy integral of a derivative -/

/-- A differentiable function on the line whose derivative is integrable and satisfies a uniform
Dini condition. -/
structure HasDiniDeriv (F : ℝ → ℝ) : Prop where
  differentiable : Differentiable ℝ F
  integrable_deriv : Integrable (deriv F)
  isDiniOn_deriv : IsDiniOn (fun v => ((deriv F v : ℝ) : ℂ)) univ

/-- The Cauchy integral of `F'` on the closed upper half-plane. -/
def cauchyDeriv (F : ℝ → ℝ) : ℂ → ℂ :=
  cauchyUpper fun v => ((deriv F v : ℝ) : ℂ)

/-- The integral `∫ (F(v) - F(w)) / (v - w)² dv`. It is used only at points `w` with `F'(w) = 0`,
where it converges absolutely if `HasDiniDeriv F`. Where `F'(w) ≠ 0` the integrand is not integrable
and the value is `0`; it is not the finite part of the divergent integral. -/
def invSqDifferenceIntegral (F : ℝ → ℝ) (w : ℝ) : ℝ :=
  ∫ v : ℝ, (F v - F w) / (v - w) ^ 2

/-- §5.1 -/
theorem cauchyDeriv_ofReal_eq_iff {F : ℝ → ℝ} (hF : HasDiniDeriv F) {w κ : ℝ} :
    cauchyDeriv F w = κ ↔ deriv F w = 0 ∧ invSqDifferenceIntegral F w = κ := by
  sorry

#check @intervalIntegral.integral_mul_deriv_eq_deriv_mul

/-- §5.2 -/
theorem zeroCount_cauchyDeriv_sub_add_ncard {F : ℝ → ℝ} (hF : HasDiniDeriv F)
    (hfin : {w | deriv F w = 0}.Finite) {κ : ℝ} (hκ : 0 < κ)
    (hne : ∀ w, deriv F w = 0 → invSqDifferenceIntegral F w ≠ κ) :
    zeroCount (fun z => cauchyDeriv F z - κ) +
        {w | IsLocalMax F w ∧ κ < invSqDifferenceIntegral F w}.ncard =
      {w | IsLocalMin F w ∧ κ < invSqDifferenceIntegral F w}.ncard := by
  sorry

/-- §5.2 -/
theorem zeroCount_cauchyDeriv_sub_add_ncard_of_ne {F : ℝ → ℝ} (hF : HasDiniDeriv F)
    (hfin : {w | deriv F w = 0}.Finite) {κ : ℝ} (hκ : 0 < κ)
    (hne : ∀ w, deriv F w = 0 → invSqDifferenceIntegral F w = κ → deriv (deriv F) w ≠ 0 ∧
      ∃ V ∈ 𝓝 w, (∀ v ∈ V, DifferentiableAt ℝ (deriv F) v) ∧
        IsDiniOn (fun v => ((deriv (deriv F) v : ℝ) : ℂ)) V) :
    zeroCount (fun z => cauchyDeriv F z - κ) +
        {w | IsLocalMax F w ∧ κ ≤ invSqDifferenceIntegral F w}.ncard =
      {w | IsLocalMin F w ∧ κ < invSqDifferenceIntegral F w}.ncard := by
  sorry

/-- §5.3 -/
theorem exists_cauchyDeriv_eq_iff {F : ℝ → ℝ} (hF : HasDiniDeriv F)
    (hfin : {w | deriv F w = 0}.Finite) :
    (∃ κ : ℝ, 0 < κ ∧ ∃ z : ℂ, 0 < z.im ∧ cauchyDeriv F z = κ) ↔
      ∃ w, IsLocalMin F w ∧ 0 < invSqDifferenceIntegral F w := by
  sorry

/-- §5.3 -/
theorem isLUB_setOf_cauchyDeriv_eq {F : ℝ → ℝ} (hF : HasDiniDeriv F)
    (hfin : {w | deriv F w = 0}.Finite) {M : ℝ} (hM : 0 < M)
    (hmax : IsGreatest (invSqDifferenceIntegral F '' {w | IsLocalMin F w}) M) :
    IsLUB {κ : ℝ | 0 < κ ∧ ∃ z : ℂ, 0 < z.im ∧ cauchyDeriv F z = κ} M ∧
      ∀ z : ℂ, 0 < z.im → cauchyDeriv F z ≠ M := by
  sorry

/-- §5.4 -/
theorem cauchyIntegral_ne_of_mul_sub_nonpos {g : ℝ → ℝ} (hi : Integrable g) {w₀ : ℝ}
    (hw : ∀ᵐ v, g v * (v - w₀) ≤ 0) {κ : ℝ} (hκ : 0 < κ) {z : ℂ} (hz : 0 < z.im) :
    cauchyIntegral (fun v => ((g v : ℝ) : ℂ)) z ≠ κ := by
  sorry

/-- §5.4 -/
theorem antitoneOn_lintegral_marginal {n : ℕ} (hn : 2 ≤ n) {G : ℝ → ℝ≥0∞} (hG : Measurable G) :
    AntitoneOn (fun v : ℝ => ∫⁻ w : EuclideanSpace ℝ (Fin n), G (v ^ 2 + ‖w‖ ^ 2)) (Ici 0) := by
  sorry

#check @MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd

/-- §5.5 -/
theorem exists_gaussian_root :
    ∃ d₀ C : ℝ, 0 < d₀ ∧ 0 < C ∧ ∀ d : ℝ, 0 < d → d < d₀ → ∃ z : ℂ,
      d ^ 2 + 1 + I * √π * z * TauCeti.faddeeva z = 0 ∧
      deriv (fun w : ℂ => I * √π * w * TauCeti.faddeeva w) z ≠ 0 ∧ ‖(√2 * d : ℝ) * z - 1‖ ≤ 1 / 20 ∧
      (∀ w : ℂ, ‖(√2 * d : ℝ) * w - 1‖ ≤ 1 / 20 →
        d ^ 2 + 1 + I * √π * w * TauCeti.faddeeva w = 0 → w = z) ∧
      |(√2 * d * z.re) ^ 2 - (1 + 3 * d ^ 2)| ≤ C * d ^ 4 ∧
      |√2 * d * z.im + √(π / 8) / d ^ 3 * Real.exp (-1 / (2 * d ^ 2) - 3 / 2)| ≤
        C * d ^ 2 * (√(π / 8) / d ^ 3 * Real.exp (-1 / (2 * d ^ 2) - 3 / 2)) := by
  sorry

#check @TauCeti.faddeeva_neg_conj

end TauCetiRoadmap.HalfPlaneZerosAndCauchyIntegrals
