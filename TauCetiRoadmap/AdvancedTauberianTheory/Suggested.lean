module

public import Mathlib
public import TauCeti.Analysis.MellinTransform.Convolution
public import TauCeti.Analysis.CompletelyMonotone.Laplace.Representation

/-!
# Mercerian and exponential Tauberian theorems

**This file is not the roadmap.** The README is definitive. These are suggested forms of its
headline targets, not an exhaustive checklist. Definitions have real bodies and § numbers refer
to the README. The first-order and mass predicates below are copied from
InfinitelyDivisibleLawsAndTriangularArrays §§6.1 and 6.4 at a174bcad3 to make the file
stand alone at the pin. Use the supplier's declarations in the library.
-/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology NNReal

namespace TauCetiRoadmap.AdvancedTauberianTheory

/-- Supplier copy. -/
def IsRegularlyVarying (ρ : ℝ) (U : ℝ → ℝ) : Prop :=
  (∀ᶠ t in atTop, 0 < U t) ∧ ∀ x > 0, Tendsto (fun t ↦ U (t * x) / U t) atTop (𝓝 (x ^ ρ))

/-- Supplier copy. -/
def massFunction (μ : Measure ℝ≥0) (x : ℝ) : ℝ := μ.real {p : ℝ≥0 | (p : ℝ) ≤ x}

/-- Real input for the complex transform. -/
def liftR (k : ℝ → ℝ) (t : ℝ) : ℂ := k t

/-- BGT's sign convention at real arguments. -/
def moment (k : ℝ → ℝ) (p : ℝ) : ℝ := (mellin (liftR k) (-(p : ℂ))).re

/-- A real projection of the library convolution. -/
def conv (k f : ℝ → ℝ) (x : ℝ) : ℝ :=
  (TauCeti.mellinConv (liftR k) (liftR f) x).re

/-- A convergence strip around the order, in BGT coordinates. -/
def Strip (k : ℝ → ℝ) (p : ℝ) : Prop :=
  Measurable k ∧ ∃ h > (0 : ℝ), MellinConvergent (liftR k) (↑(-(p-h) : ℝ)) ∧
    MellinConvergent (liftR k) (↑(-(p+h) : ℝ))

/-- The input has no singularity at the lower end. -/
def Cut (f : ℝ → ℝ) : Prop :=
  Measurable f ∧ (∀ᶠ x in atTop, 0 < f x) ∧
    (∃ a > (0 : ℝ), ∀ x ∈ Ioo 0 a, f x = 0) ∧
    ∀ b > (0 : ℝ), ∃ M : ℝ, ∀ x ∈ Ioc 0 b, |f x| ≤ M

/-- A weaker left-end bound preserved by convolution in the Abelian theorem. -/
def LeftPower (f : ℝ → ℝ) (p : ℝ) : Prop :=
  Measurable f ∧ ∀ b > (0 : ℝ), ∃ C > (0 : ℝ), ∀ x ∈ Ioc 0 b, |f x| ≤ C * x ^ p

/-- A power envelope with the same exponent at the two ends of the ratio scale. -/
def Envelope (f : ℝ → ℝ) (p : ℝ) : Prop :=
  ∀ ε > (0 : ℝ), ∃ C > (0 : ℝ), ∃ X > (0 : ℝ), ∀ x ≥ X, ∀ u > (0 : ℝ),
    |f (x*u)| ≤ C * f x * u ^ p * max (u ^ ε) (u ^ (-ε))

/-- Order as a finite upper limit, requiring actual witnesses arbitrarily far out. -/
def OrderAtTop (f : ℝ → ℝ) (p : ℝ) : Prop :=
  ∀ ε > (0 : ℝ), (∀ᶠ x : ℝ in atTop, f x ≤ x ^ (p+ε)) ∧
    ∃ᶠ x : ℝ in atTop, x ^ (p-ε) ≤ f x

/-- Bounded decrease beyond a threshold. -/
def BD (f : ℝ → ℝ) : Prop :=
  ∃ d > (0 : ℝ), ∀ᶠ x : ℝ in atTop, ∀ u ∈ Icc (1 : ℝ) 2, d * f x ≤ f (x*u)

/-- A sufficient property of the kernel for automatic bounded decrease. -/
def LowerDilation (k : ℝ → ℝ) : Prop :=
  ∃ d > (0 : ℝ), ∀ x > (0 : ℝ), ∀ u ∈ Icc (1 : ℝ) 2, d * k x ≤ k (x*u)

/-- A genuine ratio limit, with no default zero from a divergent integral. -/
def Ratio (k f : ℝ → ℝ) (c : ℝ) : Prop :=
  (∀ x > 0, IntegrableOn (fun u ↦ k u * f (x / u) / u) (Ioi 0)) ∧
    Tendsto (fun x ↦ conv k f x / f x) atTop (𝓝 c)

variable {k f : ℝ → ℝ} {p c : ℝ}

/-- 1.1 Check of measurability for the pinned convolution on the entire real line. -/
theorem measurable_conv (hk : Measurable k) (hf : Measurable f) :
    Measurable (conv k f) := by
  unfold conv liftR
  simp only [TauCeti.mellinConv_def]
  refine Complex.continuous_re.measurable.comp
    (f := fun x : ℝ => ∫ y in Ioi (0 : ℝ), (k y : ℂ) * f (x / y) / y) ?_
  apply StronglyMeasurable.measurable
  apply StronglyMeasurable.integral_prod_right
  apply Measurable.stronglyMeasurable
  unfold Function.uncurry
  fun_prop

/-- 1.1 Absolute moments, continuity and the log-coordinate identity for signed kernels. -/
theorem signed_strip (hs : Strip k p) :
    ∃ h > (0 : ℝ), Integrable (fun s : ℝ ↦
      Real.exp (h * |s| - p*s) * |k (Real.exp s)|) ∧
      ContinuousOn (moment k) (Icc (p-h) (p+h)) ∧
      ∀ r ∈ Icc (-h) h, MellinConvergent (liftR k) (↑(-(p+r) : ℝ)) ∧
        moment k (p+r) = ∫ s : ℝ, Real.exp (-r*s) * (Real.exp (-p*s) * k (Real.exp s)) := by sorry

/-- 1.1 Strict convexity for a nonzero nonnegative kernel. -/
theorem moment_strip (hs : Strip k p)
    (hk : ∀ u > 0, 0 ≤ k u) (hp : 0 < moment k p) :
    ∃ h > (0 : ℝ), StrictConvexOn ℝ (Ioo (p-h) (p+h)) (moment k) ∧
      DifferentiableAt ℝ (moment k) p := by sorry

/-- 1.2 Abelian limit and preservation of the left-end bound, including signed kernels. -/
theorem abelian (hs : Strip k p) (hf : LeftPower f p) (hr : IsRegularlyVarying p f) :
    Ratio k f (moment k p) ∧ LeftPower (conv k f) p := by sorry

/-- A one-sided bound at all pairs of sufficiently large points. -/
def Upper (f : ℝ → ℝ) (r : ℝ) : Prop :=
  ∃ C > (0 : ℝ), ∃ X > (0 : ℝ), ∀ x ≥ X, ∀ y ≥ x, f y ≤ C * (y/x) ^ r * f x

/-- The reverse one-sided bound. -/
def Lower (f : ℝ → ℝ) (r : ℝ) : Prop :=
  ∃ C > (0 : ℝ), ∃ X > (0 : ℝ), ∀ x ≥ X, ∀ y ≥ x, C * (y/x) ^ r * f x ≤ f y

/-- 2.1 Peaks under failure of both strict power improvements. -/
theorem peaks {r : ℝ} (hp : ∀ᶠ x in atTop, 0 < f x)
    (hb : (∃ a, Upper f a) ∨ ∃ b, Lower f b)
    (hu : ∀ ε > (0 : ℝ), ¬ Upper f (r-ε)) (hl : ∀ ε > (0 : ℝ), ¬ Lower f (r+ε))
    {D ε : ℝ} (hd : 1 < D) (he : 0 < ε) :
    (∃ᶠ x in atTop, ∀ u ∈ Icc D⁻¹ D, f (x*u) ≤ (1+ε) * u^r * f x) ∧
    (∃ᶠ x in atTop, ∀ u ∈ Icc D⁻¹ D, (1-ε) * u^r * f x ≤ f (x*u)) := by sorry

/-- 2.2 The order and cutoff already give convergence for every positive argument. -/
theorem integrable_conv (hs : Strip k p) (hf : Cut f) (ho : OrderAtTop f p) :
    ∀ x > 0, IntegrableOn (fun u ↦ k u * f (x / u) / u) (Ioi 0) := by sorry

/-- Hypotheses of the ratio theorem. Integrability is derived separately. -/
def Data (k f : ℝ → ℝ) (p c : ℝ) : Prop :=
  Strip k p ∧ (∀ u > 0, 0 ≤ k u) ∧ Cut f ∧ (∀ u > 0, 0 ≤ f u) ∧
  OrderAtTop f p ∧ (BD f ∨ LowerDilation k) ∧ 0 < c ∧
  Tendsto (fun x ↦ conv k f x / f x) atTop (𝓝 c)

/-- 2.2 Identification of the constant by peaks and a two-exponential barrier. -/
theorem identify (hd : Data k f p c) : c = moment k p := by sorry

/-- 2.3 Two-sided estimates before regular variation has been proved. -/
theorem bounds (hd : Data k f p c) : Envelope f p := by sorry

/-- 3.1 Positive harmonic functions with arbitrarily small exponential bounds. -/
theorem rigid {K H : ℝ → ℝ} (hm : Measurable K) (hn : ∀ s, 0 ≤ K s)
    (hi : ∃ h > (0 : ℝ), Integrable (fun s : ℝ ↦ Real.exp (h*|s|) * K s))
    (hmass : (∫ s, K s) = 1) (hc : Continuous H) (hp : ∀ s, 0 ≤ H s)
    (hb : ∀ ε > (0 : ℝ), ∃ C > (0 : ℝ), ∀ s, H s ≤ C * Real.exp (ε*|s|))
    (hh : ∀ s, H s = ∫ y, K y * H (s-y)) : ∀ s, H s = H 0 := by sorry

/-- 3.2 Subsequential profiles of the normalized input. -/
theorem profile (hd : Data k f p c) (x : ℕ → ℝ) (hx : Tendsto x atTop atTop) :
    ∃ (n : ℕ → ℕ) (H : ℝ → ℝ), StrictMono n ∧ Continuous H ∧ H 0 = 1 ∧
      (∀ s, 0 ≤ H s) ∧ (∀ ε > (0 : ℝ), ∃ C > (0 : ℝ), ∀ s, H s ≤ C * Real.exp (ε*|s|)) ∧
      (∀ R > (0 : ℝ), TendstoUniformlyOn
        (fun i s ↦ Real.exp (-p*s) * (f (x (n i) * Real.exp s) / f (x (n i))))
        H atTop (Icc (-R) R)) ∧
      ∀ s, H s = ∫ y, (Real.exp (-p*y) * k (Real.exp y) / c) * H (s-y) := by sorry

/-- 3.3 The Drasin–Shea theorem. -/
theorem drasin_shea (hd : Data k f p c) :
    c = moment k p ∧ IsRegularlyVarying p f ∧ IsRegularlyVarying p (conv k f) := by sorry

/-- A real power with the lower cutoff fixed at one. -/
def cutPow (p x : ℝ) : ℝ := if 1 ≤ x then x ^ p else 0

/-- 3.3 A ratio model realizing every order and positive limiting constant. -/
theorem power_pair (p c : ℝ) (hc : 0 < c) :
    let k := fun u ↦ c * cutPow (p-1) u
    Data k (cutPow p) p c ∧
      ∀ x ≥ (1 : ℝ), conv k (cutPow p) x / cutPow p x = c * (1 - 1/x) := by sorry

/-- The three possible signs and ranges. -/
inductive Regime | kohlbecker | kasahara | deBruijn

/-- Index of the spatial scale in the unified parametrization. -/
def Regime.admits : Regime → ℝ → Prop
  | .kohlbecker, a => 1 < a
  | .kasahara, a => 0 < a ∧ a < 1
  | .deBruijn, a => a < 0

/-- Sign of the transform's exponential. -/
def Regime.sign : Regime → ℝ
  | .kasahara => 1
  | _ => -1

/-- Sign of the logarithmic mass limit. -/
def Regime.eta : Regime → ℝ
  | .kohlbecker => 1
  | _ => -1

/-- The mass entering the asymptotic. -/
def Regime.mass (m : Regime) (μ : Measure ℝ≥0) (x : ℝ) : ℝ :=
  match m with
  | .kasahara => μ.real {p : ℝ≥0 | x < (p : ℝ)}
  | _ => massFunction μ x

/-- Optimizing scale for the tilt. -/
def saddle (a B z : ℝ) : ℝ := (|a| * z/B) ^ (1/(1-a))

/-- Value of the exponential limit at a positive multiplier. -/
def price (m : Regime) (a B z : ℝ) : ℝ := m.eta * B * saddle a B z * (1-1/a)

variable {m : Regime} {μ : Measure ℝ≥0} {φ : ℝ → ℝ} {a B : ℝ}

/-- An exponential transform at the indicated scale. -/
def tilted (m : Regime) (μ : Measure ℝ≥0) (φ : ℝ → ℝ) (t z : ℝ) : ℝ :=
  TauCeti.laplaceTransform μ (-m.sign * z * t / φ t)

/-- 4.1 Check of the sign for all real arguments, including negative Laplace parameters. -/
theorem tilted_eq_integral (m : Regime) (μ : Measure ℝ≥0) (φ : ℝ → ℝ) (t z : ℝ) :
    tilted m μ φ t z = ∫ y : ℝ≥0, Real.exp (m.sign * z * t / φ t * y) ∂μ := by
  simp only [tilted, TauCeti.laplaceTransform_apply, neg_mul, neg_div, neg_neg]

/-- The hypotheses common to the three regimes. -/
def ScaleData (m : Regime) (μ : Measure ℝ≥0) (φ : ℝ → ℝ) (a B : ℝ) : Prop :=
  m.admits a ∧ 0 < B ∧ μ ≠ 0 ∧ Measurable φ ∧ IsRegularlyVarying a φ ∧
  ∀ s > (0 : ℝ), Integrable (fun y : ℝ≥0 ↦ Real.exp (m.sign * s * y)) μ

/-- 4.1 The optimizer and derivative. -/
theorem optimum (ha : m.admits a) (hb : 0 < B) {z : ℝ} (hz : 0 < z) :
    0 < saddle a B z ∧
    (∀ v > 0, m.eta * B * v + m.sign * z * v ^ a ≤ price m a B z ∧
      (m.eta * B * v + m.sign * z * v ^ a = price m a B z ↔ v = saddle a B z)) ∧
    HasDerivAt (price m a B) (m.sign * (saddle a B z) ^ a) z := by sorry

/-- 4.2 One multiplier suffices even for a discontinuous scale. -/
theorem tilted_tendsto_iff_one (hd : ScaleData m μ φ a B) :
    (∀ z > 0, Tendsto (fun t ↦ Real.log (tilted m μ φ t z) / t) atTop (𝓝 (price m a B z))) ↔
      Tendsto (fun t ↦ Real.log (tilted m μ φ t 1) / t) atTop (𝓝 (price m a B 1)) := by sorry

/-- 4.2 Concentration at the tilted saddle. -/
theorem concentrate (hd : ScaleData m μ φ a B)
    (h : Tendsto (fun t ↦ Real.log (tilted m μ φ t 1) / t) atTop (𝓝 (price m a B 1)))
    {z ε : ℝ} (hz : 0 < z) (he : 0 < ε) :
    Tendsto (fun t ↦ (∫ y in {y : ℝ≥0 | ε ≤ |(y : ℝ) / φ t - (saddle a B z) ^ a|},
      Real.exp (m.sign * z * t / φ t * y) ∂μ) / tilted m μ φ t z) atTop (𝓝 0) := by sorry

/-- 4.3 Each of Kohlbecker, Kasahara and de Bruijn, including all multipliers. -/
theorem exponential_iff (hd : ScaleData m μ φ a B) :
    ((∀ᶠ t in atTop, 0 < m.mass μ (φ t)) ∧
      Tendsto (fun t ↦ Real.log (m.mass μ (φ t)) / t) atTop (𝓝 (m.eta * B))) ↔
      ∀ z > 0, Tendsto (fun t ↦ Real.log (tilted m μ φ t z) / t)
        atTop (𝓝 (price m a B z)) := by sorry

/-- 4.3 Measures with the exact logarithmic mass in each of the three regimes. -/
theorem mass_model (ha : m.admits a) (hb : 0 < B) :
    ∃ μ : Measure ℝ≥0, ScaleData m μ (fun t ↦ t ^ a) a B ∧
      ∀ x > 0, m.mass μ x = Real.exp (m.eta * B * x ^ (1/a)) := by sorry

end TauCetiRoadmap.AdvancedTauberianTheory
