import Mathlib
import TauCeti.InformationTheory.KullbackLeibler.Bernoulli
import TauCetiRoadmap.RenyiDivergenceAndPrivacy.Suggested

/-!
# f-divergences, statistical information and Rényi divergences: target signatures

These are suggested forms, not an exhaustive checklist; `README.md` is the definitive roadmap. The
file has the main definitions, with real bodies, and the headline theorems, with `sorry`. A `sorry`
inside a definition is in a proof field. The section numbers are those of the README.

**Existing Lean code.** These definitions and theorems are formalized in Statlib
(https://github.com/stat-lib/statlib, Apache 2.0). Its files may be copied and adapted with the
attribution given in the README, section "Implementation provenance: Statlib". `deGrootInfo`,
`deGrootInfoFun` and `deGrootInfoDivFun` are called `statInfo`, `statInfoFun` and `statInfoDivFun`
there.

The Rényi divergence and the Hellinger integral are those of the roadmap RenyiDivergenceAndPrivacy,
and `TauCeti.klBin` is Tau Ceti's binary Kullback–Leibler divergence. `erealIntegral` is a prototype
of Tau Ceti's `MeasureTheory.erealIntegral`, which is not in the version of Tau Ceti used here.
`deGrootInfo`, `zeroOneLoss`, `boolMeasure` and `bayesBinaryRisk` follow a draft of Mathlib
(README, "Exact supplier contracts").
-/

noncomputable section

open MeasureTheory ProbabilityTheory InformationTheory Filter Topology Set unitInterval
open scoped ENNReal NNReal
open TauCetiRoadmap.RenyiDivergenceAndPrivacy

namespace TauCetiRoadmap.FDivergencesAndStatisticalInformation

variable {X Y Θ : Type*} {mX : MeasurableSpace X} {mY : MeasurableSpace Y}
  {mΘ : MeasurableSpace Θ}

/-! ## Layer 1: divergence functions -/

/-- 1.1 A divergence function: a convex continuous function on `[0, ∞]` which vanishes at `1`. -/
structure DivFunction where
  /-- The underlying function. -/
  toFun : ℝ≥0∞ → ℝ≥0∞
  one : toFun 1 = 0
  convexOn' : ConvexOn ℝ≥0 univ toFun
  continuous' : Continuous toFun

namespace DivFunction

instance : CoeFun DivFunction fun _ ↦ ℝ≥0∞ → ℝ≥0∞ := ⟨toFun⟩

/-- 1.1 The divergence function of a real convex function `φ` on `(0, ∞)` with `φ 1 = 0`: the
function `ENNReal.ofReal ∘ φ`, extended to `0` and `∞` by its limits. -/
def ofReal (φ : ℝ → ℝ) (hφ : ConvexOn ℝ (Ioi 0) φ) (h1 : φ 1 = 0) : DivFunction where
  toFun x :=
    if x = 0 then limsup (fun y ↦ ENNReal.ofReal (φ y)) (𝓝[>] 0)
    else if x = ∞ then limsup (fun y ↦ ENNReal.ofReal (φ y)) atTop
    else ENNReal.ofReal (φ x.toReal)
  one := by simp [h1]
  convexOn' := by sorry
  continuous' := by sorry

variable (f g : DivFunction)

/-- 1.1 The lower end of the effective domain. -/
def xmin : ℝ≥0∞ := sInf {x | f x ≠ ∞}

/-- 1.1 The upper end of the effective domain. -/
def xmax : ℝ≥0∞ := sSup {x | f x ≠ ∞}

/-- 1.1 The real function of a divergence function. -/
def realFun (x : ℝ) : ℝ := (f (ENNReal.ofReal x)).toReal

/-- 1.1 The right derivative of the real function. -/
def rightDeriv (x : ℝ) : ℝ := derivWithin f.realFun (Ioi x) x

/-- 1.1 Jensen's inequality for a divergence function. -/
theorem map_lintegral_le (μ : Measure X) [IsProbabilityMeasure μ] {h : X → ℝ≥0∞}
    (hh : AEMeasurable h μ) (h_int : ∫⁻ x, h x ∂μ ≠ ∞) :
    f (∫⁻ x, h x ∂μ) ≤ ∫⁻ x, f (h x) ∂μ := by
  sorry

/-- 1.2 The slope at infinity. -/
def derivAtTop : ℝ≥0∞ := limsup (fun y ↦ f y / y) (𝓝[<] ∞)

/-- 1.2 The inequality that bounds the growth of `f` by its slope at infinity. -/
theorem le_add_derivAtTop {x y : ℝ≥0∞} (hyx : y ≤ x) :
    f x ≤ f y + f.derivAtTop * (x - y) := by
  sorry

/-- 1.2 The mixture function, through which `f`-divergences are integrals over `μ + ν`. -/
def mixtureFun (p : ℝ≥0∞) : ℝ≥0∞ :=
  if p < 1 then (1 - p) * f (p / (1 - p)) else f.derivAtTop

/-- 1.3 The conjugate `x ↦ x f(1/x)`. -/
def conj : DivFunction where
  toFun x := if x = 0 then f.derivAtTop else x * f x⁻¹
  one := by simp [f.one]
  convexOn' := by sorry
  continuous' := by sorry

end DivFunction

/-- 1.4 A monotone right-continuous function with values in `EReal`. -/
structure ERealStieltjes where
  /-- The underlying function. -/
  toFun : ℝ → EReal
  mono' : Monotone toFun
  right_continuous' : ∀ x, ContinuousWithinAt toFun (Ici x) x

namespace ERealStieltjes

/-- 1.4 The outer measure of a Stieltjes function with values in `EReal`: that of the length
function which gives `(F b - F a).toENNReal` to `(a, b]`. -/
def outer (F : ERealStieltjes) : OuterMeasure ℝ :=
  OuterMeasure.ofFunction
    (fun s ↦ ⨅ (a : ℝ) (b : ℝ) (_ : s ⊆ Ioc a b), (F.toFun b - F.toFun a).toENNReal)
    (by sorry)

/-- 1.4 The measure of a Stieltjes function with values in `EReal`. -/
def measure (F : ERealStieltjes) : Measure ℝ := F.outer.toMeasure (by sorry)

/-- 1.4 The defining property of the measure. -/
theorem measure_Ioc (F : ERealStieltjes) (a b : ℝ) :
    F.measure (Ioc a b) = (F.toFun b - F.toFun a).toENNReal := by
  sorry

end ERealStieltjes

namespace DivFunction

variable (f : DivFunction)

/-- 1.5 The right derivative of `f` as a Stieltjes function: `⊥` below the effective domain, `⊤`
above it, made right-continuous at the ends. -/
def rightDerivStieltjes : ERealStieltjes where
  toFun x := ⨅ y ∈ Ioi x,
    if y ≤ f.xmin.toReal then ⊥
    else if f.xmax ≤ ENNReal.ofReal y then ⊤
    else ((f.rightDeriv y : ℝ) : EReal)
  mono' := by sorry
  right_continuous' := by sorry

/-- 1.5 The curvature measure: the second derivative of `f`, as a measure on `[0, ∞]`. -/
def curvatureMeasure : Measure ℝ≥0∞ := f.rightDerivStieltjes.measure.map ENNReal.ofReal

/-- 1.5 Taylor's formula at `1`, on the right. -/
theorem taylor_one_right {b : ℝ≥0∞} (hb : 1 ≤ b) (hb_top : b ≠ ∞) :
    f b = ENNReal.ofReal (f.rightDeriv 1) * (b - 1)
      + ∫⁻ x in Ioc 1 b, b - x ∂f.curvatureMeasure := by
  sorry

/-- 1.5 Taylor's formula at `1`, on the left. -/
theorem taylor_one_left {b : ℝ≥0∞} (hb : b ≤ 1) :
    f b + ENNReal.ofReal (f.rightDeriv 1) * (1 - b)
      = ∫⁻ x in Ioc b 1, x - b ∂f.curvatureMeasure := by
  sorry

end DivFunction

/-! ## Layer 2: f-divergences -/

/-- 2.1 The `f`-divergence of two measures. The second term is the contribution of the part of `μ`
which is singular with respect to `ν`. -/
def fDiv (f : DivFunction) (μ ν : Measure X) : ℝ≥0∞ :=
  ∫⁻ x, f (μ.rnDeriv ν x) ∂ν + f.derivAtTop * μ.singularPart ν univ

variable {f g : DivFunction}

/-- 2.1 The `f`-divergence as one integral with respect to `μ + ν`. -/
theorem fDiv_eq_lintegral_mixtureFun (μ ν : Measure X) [SigmaFinite μ] [SigmaFinite ν] :
    fDiv f μ ν = ∫⁻ x, f.mixtureFun (μ.rnDeriv (μ + ν) x) ∂(μ + ν) := by
  sorry

/-- 2.2 Positivity: if `f` is strictly convex near `1`, the divergence vanishes only for equal
measures. -/
theorem fDiv_eq_zero_iff (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν] {a b : ℝ}
    (ha : a < 1) (hb : 1 < b) (hf : StrictConvexOn ℝ (Ioo a b) f.realFun) :
    fDiv f μ ν = 0 ↔ μ = ν := by
  sorry

/-- 2.3 Data processing: a Markov kernel does not increase an `f`-divergence. -/
theorem fDiv_comp_right_le (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (κ : Kernel X Y) [IsMarkovKernel κ] :
    fDiv f (κ ∘ₘ μ) (κ ∘ₘ ν) ≤ fDiv f μ ν := by
  sorry

/-- 2.4 Exchanging the two measures conjugates the divergence function. -/
theorem fDiv_conj (μ ν : Measure X) [SigmaFinite μ] [SigmaFinite ν] :
    fDiv f.conj μ ν = fDiv f ν μ := by
  sorry

/-- 2.4 Joint convexity. -/
theorem fDiv_smul_add_smul_le (μ₀ μ₁ ν₀ ν₁ : Measure X) [IsFiniteMeasure μ₀] [IsFiniteMeasure μ₁]
    [IsFiniteMeasure ν₀] [IsFiniteMeasure ν₁] (a b : ℝ≥0) :
    fDiv f (a • μ₀ + b • μ₁) (a • ν₀ + b • ν₁) ≤ a * fDiv f μ₀ ν₀ + b * fDiv f μ₁ ν₁ := by
  sorry

/-- 2.5 One sequence of finite σ-algebras approximates all the `f`-divergences of `μ` and `ν`. -/
theorem exists_tendsto_fDiv_trim (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν] :
    ∃ ℱ : Filtration ℕ mX, (∀ n, {s | MeasurableSet[ℱ n] s}.Finite) ∧ ∀ f : DivFunction,
      Tendsto (fun n ↦ fDiv f (μ.trim (ℱ.le n)) (ν.trim (ℱ.le n))) atTop (𝓝 (fDiv f μ ν)) := by
  sorry

/-- 2.5 An `f`-divergence is the supremum of its values on the finite sub-σ-algebras. -/
theorem fDiv_eq_iSup_fDiv_trim (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν] :
    fDiv f μ ν = ⨆ (m : MeasurableSpace X) (hm : m ≤ mX) (_ : {s | MeasurableSet[m] s}.Finite),
      fDiv f (μ.trim hm) (ν.trim hm) := by
  sorry

/-- 2.6 The conditional `f`-divergence of two kernels. -/
def condFDiv (f : DivFunction) (κ η : Kernel X Y) (μ : Measure X) : ℝ≥0∞ :=
  fDiv f (μ ⊗ₘ κ) (μ ⊗ₘ η)

/-- 2.6 The conditional `f`-divergence is an average. -/
theorem condFDiv_eq_lintegral [MeasurableSpace.CountableOrCountablyGenerated X Y]
    (κ η : Kernel X Y) [IsFiniteKernel κ] [IsFiniteKernel η] (μ : Measure X) [SigmaFinite μ] :
    condFDiv f κ η μ = ∫⁻ x, fDiv f (κ x) (η x) ∂μ := by
  sorry

/-- 2.8 The best constant between two `f`-divergences (Sason–Verdú). -/
theorem iSup_fDiv_div_fDiv_eq_iSup_div {E : Set X} (hE : MeasurableSet E)
    (hE_nonempty : E.Nonempty) (hE_compl : Eᶜ.Nonempty) (hg : DifferentiableAt ℝ g.realFun 1) :
    ⨆ (μ : Measure X) (ν : Measure X) (_ : IsProbabilityMeasure μ) (_ : IsProbabilityMeasure ν),
        fDiv f μ ν / fDiv g μ ν
      = ⨆ (t : ℝ≥0∞) (_ : t ≠ 0) (_ : t ≠ ∞) (_ : t ≠ 1), f t / g t := by
  sorry

/-! ## Layer 3: testing and statistical information -/

/-- 3.1 The measure on `Bool` with mass `a` at `false` and `b` at `true`. -/
def boolMeasure (a b : ℝ≥0∞) : Measure Bool := a • Measure.dirac false + b • Measure.dirac true

open Classical in
/-- 3.1 The 0–1 loss. -/
def zeroOneLoss (θ z : Θ) : ℝ≥0∞ := if θ = z then 0 else 1

/-- 3.2 The Bayes risk of the test between `μ` (hypothesis `false`) and `ν` (hypothesis `true`) for
the prior `π`. -/
def bayesBinaryRisk (μ ν : Measure X) (π : Measure Bool) : ℝ≥0∞ :=
  bayesRisk zeroOneLoss (Kernel.boolKernel μ ν) π

/-- 3.2 The Bayes risk is `0` only for mutually singular measures. -/
theorem bayesBinaryRisk_eq_zero_iff_mutuallySingular (μ ν : Measure X) [IsFiniteMeasure μ]
    [IsFiniteMeasure ν] (π : Measure Bool) [IsFiniteMeasure π] (h0 : π {false} ≠ 0)
    (h1 : π {true} ≠ 0) :
    bayesBinaryRisk μ ν π = 0 ↔ μ ⟂ₘ ν := by
  sorry

/-- 3.3 The statistical information of `μ` and `ν` for the prior `π` (DeGroot). -/
def deGrootInfo (μ ν : Measure X) (π : Measure Bool) : ℝ≥0∞ :=
  riskIncrease zeroOneLoss (Kernel.boolKernel μ ν) π

/-- 3.3 The statistical information is a difference of two risks. -/
theorem deGrootInfo_eq_min_sub (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (π : Measure Bool) [IsFiniteMeasure π] :
    deGrootInfo μ ν π = min (π {false} * μ univ) (π {true} * ν univ) - bayesBinaryRisk μ ν π := by
  sorry

/-- 3.3 Data processing for the statistical information. This is a check of the definition: it is
Mathlib's `riskIncrease_comp_le` for the kernel `boolKernel μ ν`. -/
theorem deGrootInfo_comp_le (μ ν : Measure X) (π : Measure Bool) (κ : Kernel X Y)
    [IsMarkovKernel κ] :
    deGrootInfo (κ ∘ₘ μ) (κ ∘ₘ ν) π ≤ deGrootInfo μ ν π := by
  sorry

/-- 3.4 The hockey-stick function with weights `β` and `γ`. -/
def deGrootInfoFun (β γ x : ℝ) : ℝ := if γ ≤ β then max 0 (γ - β * x) else max 0 (β * x - γ)

/-- 3.4 The divergence function of the statistical information. -/
def deGrootInfoDivFun (β γ : ℝ) : DivFunction :=
  DivFunction.ofReal (deGrootInfoFun β γ) (by sorry) (by sorry)

/-- 3.4 For measures of the same mass, the statistical information is an `f`-divergence. -/
theorem deGrootInfo_eq_fDiv (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h_univ : μ univ = ν univ) (π : Measure Bool) [IsFiniteMeasure π] :
    deGrootInfo μ ν π = fDiv (deGrootInfoDivFun (π {false}).toReal (π {true}).toReal) μ ν := by
  sorry

/-- 3.5 Every `f`-divergence of finite measures of the same mass is an average of statistical
informations (Liese–Vajda). -/
theorem fDiv_eq_lintegral_deGrootInfo (f : DivFunction) (μ ν : Measure X) [IsFiniteMeasure μ]
    (h_univ : μ univ = ν univ) :
    fDiv f μ ν = ∫⁻ y, deGrootInfo μ ν (boolMeasure 1 y) ∂f.curvatureMeasure := by
  sorry

/-- 3.6 The `f`-divergence between the Bernoulli laws whose parameters are two Bayes risks is at
most the `f`-divergence between the two joint laws of the parameter and the observation. -/
theorem fDiv_bernoulliMeasure_bayesRisk_le {ℓ : Θ → Y → ℝ≥0∞}
    (hℓ : Measurable (Function.uncurry ℓ)) (hℓ1 : ∀ θ y, ℓ θ y ≤ 1) (P Q : Kernel Θ X)
    [IsMarkovKernel P] [IsMarkovKernel Q] (π ξ : Measure Θ) [IsProbabilityMeasure π]
    [IsProbabilityMeasure ξ] {p q : I} (hp : ENNReal.ofReal p = bayesRisk ℓ Q π)
    (hq : ENNReal.ofReal q = bayesRisk ℓ P ξ) :
    fDiv f (bernoulliMeasure true false p) (bernoulliMeasure true false q)
      ≤ fDiv f (π ⊗ₘ Q) (ξ ⊗ₘ P) := by
  sorry

/-! ## Layer 4: the classical divergences -/

/-- 4.1 The divergence function of the total variation. -/
def tvDivFun : DivFunction := DivFunction.ofReal (fun x ↦ |1 - x|) (by sorry) (by simp)

/-- 4.1 The total variation distance is an `f`-divergence. -/
theorem fDiv_tvDivFun (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν] :
    fDiv tvDivFun μ ν = etvDist μ ν := by
  sorry

/-- 4.2 The divergence function of the Kullback–Leibler divergence. -/
def klDivFun : DivFunction := DivFunction.ofReal klFun (by sorry) klFun_one

/-- 4.2 The Kullback–Leibler divergence is an `f`-divergence. -/
theorem klDiv_eq_fDiv (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν] :
    klDiv μ ν = fDiv klDivFun μ ν := by
  sorry

/-- 4.2 The conditional Kullback–Leibler divergence of two kernels. -/
def condKL (κ η : Kernel X Y) (μ : Measure X) : ℝ≥0∞ := klDiv (μ ⊗ₘ κ) (μ ⊗ₘ η)

/-- 4.2 Chain rule with posteriors. -/
theorem klDiv_compProd_eq_add_condKL_posterior [StandardBorelSpace X] [Nonempty X]
    (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν] (κ η : Kernel X Y)
    [IsFiniteKernel κ] [IsFiniteKernel η] :
    klDiv (μ ⊗ₘ κ) (ν ⊗ₘ η)
      = klDiv (κ ∘ₘ μ) (η ∘ₘ ν) + condKL (posterior κ μ) (posterior η ν) (κ ∘ₘ μ) := by
  sorry

/-- 4.3 The function of the Hellinger divergence of order `a`. -/
def hellingerFun (a x : ℝ) : ℝ :=
  if a = 1 then klFun x else (x ^ a - 1 - a * (x - 1)) / (a - 1)

/-- 4.3 The divergence function of the Hellinger divergence of order `a > 0`. -/
def hellingerDivFun (a : ℝ) (ha : 0 < a) : DivFunction :=
  DivFunction.ofReal (hellingerFun a) (by sorry) (by sorry)

/-- 4.3 The Hellinger divergence of order `a`, with value `0` for `a ≤ 0`. -/
def hellingerDiv (a : ℝ) (μ ν : Measure X) : ℝ≥0∞ :=
  if ha : 0 < a then fDiv (hellingerDivFun a ha) μ ν else 0

/-- 4.3 The Hellinger divergence and the Hellinger integral, for an order in `(0, 1)`. -/
theorem hellingerIntegral_add_mul_hellingerDiv (μ ν : Measure X) [IsFiniteMeasure μ]
    [IsFiniteMeasure ν] {a : ℝ} (ha0 : 0 < a) (ha1 : a < 1) :
    hellingerIntegral a μ ν + ENNReal.ofReal (1 - a) * hellingerDiv a μ ν
      = ENNReal.ofReal (1 - a) * ν univ + ENNReal.ofReal a * μ univ := by
  sorry

/-- 4.4 A Bretagnolle–Huber inequality for `f`-divergences. -/
theorem add_le_fDiv_of_etvDist (μ ν : Measure X) [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] :
    f (1 + etvDist μ ν / 2) + f (1 - etvDist μ ν / 2) ≤ fDiv f μ ν := by
  sorry

/-- 4.5 The Jensen–Shannon divergence with weight `α ≤ 1`. -/
def jensenShannon (α : ℝ≥0) (μ ν : Measure X) : ℝ≥0∞ :=
  α * klDiv μ (α • μ + (1 - α) • ν) + (1 - α) * klDiv ν (α • μ + (1 - α) • ν)

/-- 4.5 The Jensen–Shannon divergence is bounded by the Hellinger divergences. -/
theorem jensenShannon_le_hellingerDiv {α : ℝ≥0} (hα : α ≤ 1) {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1)
    (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν] :
    jensenShannon α μ ν
      ≤ ENNReal.ofReal ((1 - α) ^ (1 - β) * α ^ β / (β ^ (1 - β) * (1 - β) ^ β))
        * (ENNReal.ofReal (1 - β) * hellingerDiv β μ ν) := by
  sorry

/-! ## Layer 5: Rényi and Chernoff divergences -/

/-- 5.1 The integral of a function with values in `EReal`: `∫⁻ g⁺ - ∫⁻ g⁻`. Prototype of Tau Ceti's
`MeasureTheory.erealIntegral`. -/
def erealIntegral (μ : Measure X) (h : X → EReal) : EReal :=
  ((∫⁻ x, (h x).toENNReal ∂μ : ℝ≥0∞) : EReal) - ((∫⁻ x, (-h x).toENNReal ∂μ : ℝ≥0∞) : EReal)

/-- 5.1 Nonnegative reals act on `EReal` by multiplication, so that `ConvexOn ℝ≥0` makes sense. -/
scoped instance : SMul ℝ≥0 EReal := ⟨fun c x ↦ ((c : ℝ) : EReal) * x⟩

/-- 5.1 Extended nonnegative reals act on `EReal` by multiplication. -/
scoped instance : SMul ℝ≥0∞ EReal := ⟨fun c x ↦ (c : EReal) * x⟩

/-- 5.1 The integral of any decomposition as a difference. -/
theorem erealIntegral_sub_eq (μ : Measure X) {u v : X → ℝ≥0∞} (hu : AEMeasurable u μ)
    (hv : AEMeasurable v μ) (h : ∫⁻ x, u x ∂μ ≠ ∞ ∨ ∫⁻ x, v x ∂μ ≠ ∞) :
    erealIntegral μ (fun x ↦ (u x : EReal) - v x)
      = ((∫⁻ x, u x ∂μ : ℝ≥0∞) : EReal) - ((∫⁻ x, v x ∂μ : ℝ≥0∞) : EReal) := by
  sorry

/-- 5.1 The Kullback–Leibler divergence and the extended integral of the log-likelihood ratio. -/
theorem klDiv_add_eq_erealIntegral_add (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h : μ ≪ ν) :
    (klDiv μ ν : EReal) + μ univ
      = erealIntegral μ (fun x ↦ ENNReal.log (μ.rnDeriv ν x)) + ν univ := by
  sorry

/-- 5.3 The Rényi divergence is right-continuous in the order at `0`. -/
theorem tendsto_renyiDiv_nhdsGT_zero (μ ν : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure ν] :
    Tendsto (fun a ↦ renyiDiv a μ ν) (𝓝[>] 0) (𝓝 (renyiDiv 0 μ ν)) := by
  sorry

/-- 5.4 The normalized geometric mean of `μ` and `ν` with weights `a` and `1 - a`. -/
def renyiMeasure (a : ℝ) (μ ν : Measure X) : Measure X :=
  (μ + ν).withDensity fun x ↦
    μ.rnDeriv (μ + ν) x ^ a * ν.rnDeriv (μ + ν) x ^ (1 - a)
      * ENNReal.ofReal (Real.exp ((1 - a) * (renyiDiv a μ ν).toReal))

/-- 5.4 The compensation identity for the Rényi measure. -/
theorem mul_klDiv_add_mul_klDiv (μ ν ξ : Measure X) [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] [IsProbabilityMeasure ξ] {a : ℝ} (ha0 : 0 < a) (ha1 : a < 1)
    (hξμ : ξ ≪ μ) (hξν : ξ ≪ ν) :
    ENNReal.ofReal a * klDiv ξ μ + ENNReal.ofReal (1 - a) * klDiv ξ ν
      = klDiv ξ (renyiMeasure a μ ν) + ENNReal.ofReal (1 - a) * renyiDiv a μ ν := by
  sorry

/-- 5.4 The variational formula (van Erven–Harremoës, Theorem 30). -/
theorem mul_renyiDiv_eq_iInf_klDiv (μ ν : Measure X) [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] {a : ℝ} (ha0 : 0 < a) (ha1 : a < 1) :
    ENNReal.ofReal (1 - a) * renyiDiv a μ ν
      = ⨅ (ξ : Measure X) (_ : IsProbabilityMeasure ξ),
          ENNReal.ofReal a * klDiv ξ μ + ENNReal.ofReal (1 - a) * klDiv ξ ν := by
  sorry

/-- 5.5 The conditional Rényi divergence of two kernels. -/
def condRenyiDiv (a : ℝ) (κ η : Kernel X Y) (μ : Measure X) : ℝ≥0∞ :=
  renyiDiv a (μ ⊗ₘ κ) (μ ⊗ₘ η)

/-- 5.5 The chain rule, on arbitrary measurable spaces. -/
theorem renyiDiv_compProd_eq_add_condRenyiDiv (μ ν : Measure X) [IsFiniteMeasure μ]
    [IsFiniteMeasure ν] (κ η : Kernel X Y) [IsMarkovKernel κ] [IsMarkovKernel η] {a : ℝ}
    (ha0 : 0 < a) :
    renyiDiv a (μ ⊗ₘ κ) (ν ⊗ₘ η)
      = renyiDiv a μ ν + condRenyiDiv a κ η (renyiMeasure a μ ν) := by
  sorry

/-- 5.6 Additivity over countable products (van Erven–Harremoës, Theorem 28). -/
theorem renyiDiv_infinitePi {ι : Type*} [Countable ι] {X : ι → Type*}
    [∀ i, MeasurableSpace (X i)] {a : ℝ} (ha : 0 < a) (μ ν : (i : ι) → Measure (X i))
    [∀ i, IsProbabilityMeasure (μ i)] [∀ i, IsProbabilityMeasure (ν i)] :
    renyiDiv a (Measure.infinitePi μ) (Measure.infinitePi ν)
      = ∑' i, renyiDiv a (μ i) (ν i) := by
  sorry

/-- 5.7 Chernoff's divergence of order `a`; the order `1` is the classical one. -/
def chernoffDiv (a : ℝ) (μ ν : Measure X) : ℝ≥0∞ :=
  ⨅ (ξ : Measure X) (_ : IsProbabilityMeasure ξ), max (renyiDiv a ξ μ) (renyiDiv a ξ ν)

/-- 5.7 Chernoff's formula. -/
theorem chernoffDiv_one_eq_iSup_mul_renyiDiv (μ ν : Measure X) [IsFiniteMeasure μ]
    [IsFiniteMeasure ν] :
    chernoffDiv 1 μ ν = ⨆ a ∈ Icc (0 : ℝ) 1, ENNReal.ofReal (1 - a) * renyiDiv a μ ν := by
  sorry

/-! ## Layer 6: mutual information -/

/-- 6.1 The mutual information of a law on a product. -/
def mutualInfo (ρ : Measure (X × Y)) : ℝ≥0∞ := klDiv ρ (ρ.fst.prod ρ.snd)

/-- 6.1 The conditional mutual information of a kernel into a product. -/
def condMutualInfo {Z : Type*} {mZ : MeasurableSpace Z} (κ : Kernel Z (X × Y)) (ν : Measure Z) :
    ℝ≥0∞ :=
  klDiv (ν ⊗ₘ κ) (ν ⊗ₘ (κ.fst ×ₖ κ.snd))

/-- 6.1 Data processing: Markov kernels applied to the two coordinates do not increase the mutual
information. -/
theorem mutualInfo_parallelComp_comp_le {X' Y' : Type*} {mX' : MeasurableSpace X'}
    {mY' : MeasurableSpace Y'} (ρ : Measure (X × Y)) [IsFiniteMeasure ρ] (κ : Kernel X X')
    [IsMarkovKernel κ] (η : Kernel Y Y') [IsMarkovKernel η] :
    mutualInfo ((κ ∥ₖ η) ∘ₘ ρ) ≤ mutualInfo ρ := by
  sorry

/-- 6.2 The mutual information of a bit and an observation is a Jensen–Shannon divergence. -/
theorem mutualInfo_compProd_boolKernel {α : ℝ≥0} (hα : α ≤ 1) (μ ν : Measure X)
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] :
    mutualInfo (boolMeasure α (1 - α) ⊗ₘ Kernel.boolKernel μ ν) = jensenShannon α μ ν := by
  sorry

/-- 6.3 The left `f`-mutual information. -/
def mutualInfoLeft (f : DivFunction) (μ : Measure X) (κ : Kernel X Y) : ℝ≥0∞ :=
  ⨅ (ξ : Measure Y) (_ : IsProbabilityMeasure ξ), fDiv f (μ.prod ξ) (μ ⊗ₘ κ)

/-- 6.3 The right `f`-mutual information. -/
def mutualInfoRight (f : DivFunction) (μ : Measure X) (κ : Kernel X Y) : ℝ≥0∞ :=
  ⨅ (ξ : Measure Y) (_ : IsProbabilityMeasure ξ), fDiv f (μ ⊗ₘ κ) (μ.prod ξ)

/-- 6.4 Fano's inequality for a loss with values in `[0, 1]`: the binary divergence between the
Bayes risk and the Bayes risk without observation is at most the mutual information. -/
theorem ofReal_klBin_bayesRisk_le_mutualInfo {ℓ : Θ → Y → ℝ≥0∞}
    (hℓ : Measurable (Function.uncurry ℓ)) (hℓ1 : ∀ θ y, ℓ θ y ≤ 1) (P : Kernel Θ X)
    [IsMarkovKernel P] (π : Measure Θ) [IsProbabilityMeasure π] :
    ENNReal.ofReal
        (TauCeti.klBin (bayesRisk ℓ P π).toReal (bayesRisk ℓ (Kernel.discard Θ) π).toReal)
      ≤ mutualInfo (π ⊗ₘ P) := by
  sorry

end TauCetiRoadmap.FDivergencesAndStatisticalInformation
