import Mathlib
import TauCetiRoadmap.FDivergencesAndStatisticalInformation.Suggested

/-!
# E-values, numeraires and reverse information projections: target signatures

These are suggested forms, not an exhaustive checklist; `README.md` is the definitive roadmap. The
file has the main definitions, with real bodies, and the headline theorems, with `sorry`. A `sorry`
inside a definition is in a proof field. The section numbers are those of the README.

**Existing Lean code.** These definitions and theorems are formalized in Statlib
(https://github.com/stat-lib/statlib, Apache 2.0), where `EVarUtility`, `maxEVarUtility` and
`maxRandEVarUtility` are called `Utility`, `maxUtility` and `maxRandUtility`. The files marked
*copy* in the README, section "Implementation provenance: Statlib", may be copied and adapted with
the attribution given there. Komlós' lemma (1.4) must be proved from the mathematics.

The extended integral `erealIntegral` and Chernoff's divergence are those of the roadmap
FDivergencesAndStatisticalInformation, and the Rényi divergence is that of
RenyiDivergenceAndPrivacy.
-/

noncomputable section

open MeasureTheory ProbabilityTheory InformationTheory Filter Topology Set unitInterval
open scoped ENNReal NNReal
open TauCetiRoadmap.RenyiDivergenceAndPrivacy TauCetiRoadmap.FDivergencesAndStatisticalInformation

namespace TauCetiRoadmap.EValues

variable {𝓧 𝓨 : Type*} {m𝓧 : MeasurableSpace 𝓧} {m𝓨 : MeasurableSpace 𝓨}

/-! ## Layer 1: e-variables -/

/-- 1.1 An e-variable for a set `S` of measures: a measurable function with values in `[0, ∞]`, of
integral at most `1` for every measure of `S`. -/
structure IsEVar (X : 𝓧 → ℝ≥0∞) (S : Set (Measure 𝓧)) : Prop where
  measurable : Measurable X
  lintegral_le_one ⦃μ : Measure 𝓧⦄ (hμ : μ ∈ S) : ∫⁻ ω, X ω ∂μ ≤ 1

/-- 1.1 A randomized e-variable: the e-value is drawn after seeing the observation. -/
structure IsRandEVar (κ : Kernel 𝓧 ℝ≥0∞) (S : Set (Measure 𝓧)) : Prop where
  markov : IsMarkovKernel κ
  lintegral_le_one ⦃μ : Measure 𝓧⦄ (hμ : μ ∈ S) : ∫⁻ ω, ∫⁻ x, x ∂κ ω ∂μ ≤ 1

/-- 1.1 A Markov kernel is a randomized e-variable if and only if its mean is an e-variable. -/
theorem isRandEVar_iff_isEVar {κ : Kernel 𝓧 ℝ≥0∞} [IsMarkovKernel κ] {S : Set (Measure 𝓧)} :
    IsRandEVar κ S ↔ IsEVar (fun ω ↦ ∫⁻ x, x ∂κ ω) S := by
  sorry

/-- 1.2 A p-variable for a set of measures. -/
structure IsPVar (p : 𝓧 → ℝ≥0∞) (S : Set (Measure 𝓧)) : Prop where
  measurable : Measurable p
  measure_le ⦃μ : Measure 𝓧⦄ (hμ : μ ∈ S) (u : ℝ≥0∞) : μ {ω | p ω ≤ u} ≤ u

/-- 1.2 The inverse of an e-variable is a p-variable. -/
theorem IsEVar.isPVar_inv {X : 𝓧 → ℝ≥0∞} {S : Set (Measure 𝓧)} (hX : IsEVar X S) :
    IsPVar (fun ω ↦ (X ω)⁻¹) S := by
  sorry

/-- 1.2 A calibrator turns every p-variable into an e-variable (Vovk–Wang). -/
theorem IsPVar.isEVar_comp {p : 𝓧 → ℝ≥0∞} {S : Set (Measure 𝓧)} (hp : IsPVar p S)
    {f : ℝ≥0∞ → ℝ≥0∞} (hf : Antitone f) (hf_zero : ∀ u, 1 < u → f u = 0)
    (hf_int : ∫⁻ u in Icc (0 : ℝ) 1, f (ENNReal.ofReal u) ≤ 1) :
    IsEVar (f ∘ p) S := by
  sorry

/-- 1.3 A convex class of measurable functions which contains `1` and is closed under lower
limits. -/
structure IsEVarClass {𝓧 : Type*} [MeasurableSpace 𝓧] (𝓔 : Set (𝓧 → ℝ≥0∞)) : Prop where
  measurable ⦃X : 𝓧 → ℝ≥0∞⦄ (hX : X ∈ 𝓔) : Measurable X
  one_mem : 1 ∈ 𝓔
  convex : Convex ℝ≥0∞ 𝓔
  liminf_mem (X : ℕ → 𝓧 → ℝ≥0∞) (hX : ∀ n, X n ∈ 𝓔) : (fun ω ↦ liminf (X · ω) atTop) ∈ 𝓔

/-- 1.3 The e-variables for a set of measures of mass at most `1` form such a class. -/
theorem isEVarClass_isEVar (S : Set (Measure 𝓧)) (hS : ∀ μ ∈ S, μ univ ≤ 1) :
    IsEVarClass {X | IsEVar X S} := by
  sorry

/-- 1.4 Komlós' lemma for functions with values in `[0, ∞]`: convex combinations of the tails of any
sequence converge almost everywhere, with a limit that may be infinite. -/
theorem komlos_ennreal {X : ℕ → 𝓧 → ℝ≥0∞} (hX : ∀ n, Measurable (X n)) (P : Measure 𝓧)
    [SFinite P] :
    ∃ (Y : ℕ → 𝓧 → ℝ≥0∞) (Z : 𝓧 → ℝ≥0∞),
      (∀ n, Y n ∈ convexHull ℝ≥0∞ (range fun m ↦ X (n + m))) ∧ Measurable Z ∧
      ∀ᵐ ω ∂P, Tendsto (Y · ω) atTop (𝓝 (Z ω)) := by
  sorry

/-! ## Layer 2: utilities -/

/-- 2.1 A utility of an e-value: a nondecreasing, continuous, concave function on `[0, ∞]` with
values in `[-∞, ∞]`, finite and `C¹` on `(0, ∞)`. -/
structure EVarUtility where
  /-- The underlying function. -/
  toFun : ℝ≥0∞ → EReal
  finite' : ∀ x, x ≠ 0 → x ≠ ∞ → toFun x ≠ ⊥ ∧ toFun x ≠ ⊤
  monotone' : Monotone toFun
  continuous' : Continuous toFun
  concave' : ConcaveOn ℝ≥0 univ toFun
  contDiffOn' : ContDiffOn ℝ 1 (fun x ↦ (toFun (ENNReal.ofReal x)).toReal) (Ioi 0)

namespace EVarUtility

instance : CoeFun EVarUtility fun _ ↦ ℝ≥0∞ → EReal := ⟨toFun⟩

/-- 2.1 The real function of a utility. -/
def real (U : EVarUtility) (x : ℝ) : ℝ := (U (ENNReal.ofReal x)).toReal

/-- 2.1 The derivative of a utility, extended to `0` and `∞` by its limits. -/
def deriv (U : EVarUtility) (x : ℝ≥0∞) : EReal :=
  if x = 0 then limsup (fun y ↦ ((_root_.deriv U.real y : ℝ) : EReal)) (𝓝[>] 0)
  else if x = ∞ then limsup (fun y ↦ ((_root_.deriv U.real y : ℝ) : EReal)) atTop
  else ((_root_.deriv U.real x.toReal : ℝ) : EReal)

/-- 2.2 The logarithm. -/
def log : EVarUtility where
  toFun := ENNReal.log
  finite' x hx0 hx := by simp [hx0, hx]
  monotone' := ENNReal.log_monotone
  continuous' := by sorry
  concave' := by sorry
  contDiffOn' := by sorry

/-- 2.2 The bounded logarithm: the logarithm of the harmonic truncation `x N / (x + N)`. -/
def boundedLog (N : ℝ) (hN : 0 < N) : EVarUtility where
  toFun x := ENNReal.log (x⁻¹ + (ENNReal.ofReal N)⁻¹)⁻¹
  finite' := by sorry
  monotone' := by sorry
  continuous' := by sorry
  concave' := by sorry
  contDiffOn' := by sorry

end EVarUtility

/-- 2.3 The maximal expected utility, under `P`, of an e-variable for `S`. -/
def maxEVarUtility (P : Measure 𝓧) (S : Set (Measure 𝓧)) (U : EVarUtility) : EReal :=
  ⨆ (X : 𝓧 → ℝ≥0∞) (_ : IsEVar X S), erealIntegral P (fun ω ↦ U (X ω))

/-- 2.3 The maximal expected utility, under `P`, of a randomized e-variable for `S`. -/
def maxRandEVarUtility (P : Measure 𝓧) (S : Set (Measure 𝓧)) (U : EVarUtility) : EReal :=
  ⨆ (κ : Kernel 𝓧 ℝ≥0∞) (_ : IsRandEVar κ S), erealIntegral (κ ∘ₘ P) U

/-- 2.3 Randomization does not increase the maximal expected utility. -/
theorem maxRandEVarUtility_eq_maxEVarUtility (P : Measure 𝓧) (S : Set (Measure 𝓧))
    (U : EVarUtility) :
    maxRandEVarUtility P S U = maxEVarUtility P S U := by
  sorry

/-- 2.3 Data processing for the maximal expected utility. -/
theorem maxEVarUtility_comp_le (P : Measure 𝓧) (S : Set (Measure 𝓧)) (U : EVarUtility)
    (κ : Kernel 𝓧 𝓨) [IsMarkovKernel κ] :
    maxEVarUtility (κ ∘ₘ P) ((fun μ ↦ κ ∘ₘ μ) '' S) U ≤ maxEVarUtility P S U := by
  sorry

/-! ## Layer 3: numeraires -/

/-- 3.1 A numeraire of a set `𝓔` of functions, for the utility `U` and the measure `P`: an element
of `𝓔` which satisfies the first-order condition of optimality. The integral must not be `-∞`, which
is also the value of the extended integral of a function whose two parts have infinite integrals. -/
structure IsNumeraireFor (U : EVarUtility) (X : 𝓧 → ℝ≥0∞) (𝓔 : Set (𝓧 → ℝ≥0∞)) (P : Measure 𝓧) :
    Prop where
  mem : X ∈ 𝓔
  integral_ne_bot ⦃Y : 𝓧 → ℝ≥0∞⦄ (hY : Y ∈ 𝓔) :
    erealIntegral P (fun ω ↦ U.deriv (X ω) * ((Y ω : EReal) - X ω)) ≠ ⊥
  integral_le ⦃Y : 𝓧 → ℝ≥0∞⦄ (hY : Y ∈ 𝓔) :
    erealIntegral P (fun ω ↦ U.deriv (X ω) * ((Y ω : EReal) - X ω)) ≤ 0

/-- 3.1 A numeraire of the e-variables for `S`, for the logarithm. -/
def IsNumeraire (X : 𝓧 → ℝ≥0∞) (S : Set (Measure 𝓧)) (P : Measure 𝓧) : Prop :=
  IsNumeraireFor EVarUtility.log X {Y | IsEVar Y S} P

/-- 3.1 A numeraire maximizes the expected utility. -/
theorem IsNumeraireFor.maxEVarUtility_eq {U : EVarUtility} {X : 𝓧 → ℝ≥0∞} {S : Set (Measure 𝓧)}
    {P : Measure 𝓧} (hX : IsNumeraireFor U X {Y | IsEVar Y S} P) :
    maxEVarUtility P S U = erealIntegral P (fun ω ↦ U (X ω)) := by
  sorry

/-- 3.1 Two numeraires for a utility with strictly decreasing derivative are equal almost
everywhere. -/
theorem IsNumeraireFor.ae_unique {U : EVarUtility} {X Y : 𝓧 → ℝ≥0∞} {𝓔 : Set (𝓧 → ℝ≥0∞)}
    {P : Measure 𝓧} (hX : IsNumeraireFor U X 𝓔 P) (hY : IsNumeraireFor U Y 𝓔 P)
    (hU : StrictAntiOn U.deriv (Iio ∞)) (hX_meas : AEMeasurable X P) (hY_meas : AEMeasurable Y P) :
    X =ᵐ[P] Y := by
  sorry

/-- 3.1 The numeraires for the logarithm, by the integrals of ratios. -/
theorem isNumeraire_iff {X : 𝓧 → ℝ≥0∞} {S : Set (Measure 𝓧)} {P : Measure 𝓧} [IsFiniteMeasure P] :
    IsNumeraire X S P ↔
      IsEVar X S ∧ ∀ ⦃Y⦄, IsEVar Y S → ∫⁻ ω, Y ω / X ω ∂P ≤ P {ω | X ω ≠ 0 ∧ X ω ≠ ∞} := by
  sorry

/-- 3.2 Existence of a numeraire for a bounded utility. -/
theorem IsEVarClass.exists_isNumeraireFor {𝓔 : Set (𝓧 → ℝ≥0∞)} (h𝓔 : IsEVarClass 𝓔)
    {U : EVarUtility} {b : ℝ} (hU : ∀ x, U x ≤ b) (P : Measure 𝓧) [IsFiniteMeasure P] :
    ∃ X, IsNumeraireFor U X 𝓔 P := by
  sorry

/-- 3.2 Existence of a numeraire for the logarithm. -/
theorem IsEVarClass.exists_isNumeraireFor_log {𝓔 : Set (𝓧 → ℝ≥0∞)} (h𝓔 : IsEVarClass 𝓔)
    (P : Measure 𝓧) [IsFiniteMeasure P] :
    ∃ X, IsNumeraireFor EVarUtility.log X 𝓔 P := by
  sorry

open Classical in
/-- 3.2 A numeraire of the e-variables for `S`, and `1` if there is none. -/
def numeraire (P : Measure 𝓧) (S : Set (Measure 𝓧)) : 𝓧 → ℝ≥0∞ :=
  if h : ∃ X, IsNumeraire X S P then h.choose else 1

/-- 3.2 The function `numeraire P S` is a numeraire (Larsson–Ramdas–Ruf). -/
theorem isNumeraire_numeraire (P : Measure 𝓧) [IsFiniteMeasure P] {S : Set (Measure 𝓧)}
    (hS : ∀ μ ∈ S, μ univ ≤ 1) :
    IsNumeraire (numeraire P S) S P := by
  sorry

/-! ## Layer 4: the reverse information projection -/

/-- 4.1 The reverse information projection of `P` on `S`. -/
def ripr (P : Measure 𝓧) (S : Set (Measure 𝓧)) : Measure 𝓧 :=
  P.withDensity fun ω ↦ (numeraire P S ω)⁻¹

/-- 4.1 The effective null: the measures under which every e-variable for `S` has integral at most
`1`. -/
def effectiveSet (S : Set (Measure 𝓧)) : Set (Measure 𝓧) :=
  {μ | ∀ X, IsEVar X S → ∫⁻ ω, X ω ∂μ ≤ 1}

/-- 4.1 The integral of the log-likelihood ratio, and `⊤` if it is not defined. Unlike `klDiv`, it
has no correction for the difference of the masses. -/
def klIntegral (μ ν : Measure 𝓧) : EReal :=
  open Classical in if μ ≪ ν ∧ Integrable (llr μ ν) μ then ((∫ x, llr μ ν x ∂μ : ℝ) : EReal) else ⊤

/-- 4.1 The reverse information projection is in the effective null. -/
theorem ripr_mem_effectiveSet (P : Measure 𝓧) [IsProbabilityMeasure P] {S : Set (Measure 𝓧)}
    (hS : ∀ μ ∈ S, μ univ ≤ 1) :
    ripr P S ∈ effectiveSet S := by
  sorry

/-- 4.2 The maximal expected logarithm is attained by the reverse information projection. -/
theorem maxEVarUtility_eq_klIntegral_ripr (P : Measure 𝓧) [IsFiniteMeasure P]
    {S : Set (Measure 𝓧)} (hS : ∀ μ ∈ S, μ univ ≤ 1) :
    maxEVarUtility P S EVarUtility.log = klIntegral P (ripr P S) := by
  sorry

/-- 4.2 Strong duality (Larsson–Ramdas–Ruf). -/
theorem maxEVarUtility_eq_iInf_klIntegral_effectiveSet (P : Measure 𝓧) [IsProbabilityMeasure P]
    {S : Set (Measure 𝓧)} (hS : ∀ μ ∈ S, μ univ ≤ 1) :
    maxEVarUtility P S EVarUtility.log = ⨅ μ ∈ effectiveSet S, klIntegral P μ := by
  sorry

/-- 4.2 For a null with one law, the maximal expected logarithm is the Kullback–Leibler
divergence. -/
theorem maxEVarUtility_singleton_eq_klDiv (P Q : Measure 𝓧) [IsProbabilityMeasure P]
    [IsProbabilityMeasure Q] :
    maxEVarUtility P {Q} EVarUtility.log = klDiv P Q := by
  sorry

/-! ## Layer 5: products and divergences between hypotheses -/

/-- 5.1 The numeraire of a product is the product of the numeraires. -/
theorem isNumeraire_prod_numeraire (P : Measure 𝓧) [IsFiniteMeasure P] (Q : Measure 𝓨)
    [IsFiniteMeasure Q] {S : Set (Measure 𝓧)} {T : Set (Measure 𝓨)} (hS : ∀ μ ∈ S, μ univ ≤ 1)
    (hT : ∀ μ ∈ T, μ univ ≤ 1) :
    IsNumeraire (fun x : 𝓧 × 𝓨 ↦ numeraire P S x.1 * numeraire Q T x.2)
      (image2 Measure.prod S T) (P.prod Q) := by
  sorry

/-- 5.1 The maximal expected logarithm is additive over products. -/
theorem maxEVarUtility_prod_eq_add (P : Measure 𝓧) [IsProbabilityMeasure P] (Q : Measure 𝓨)
    [IsProbabilityMeasure Q] {S : Set (Measure 𝓧)} {T : Set (Measure 𝓨)}
    (hS : ∀ μ ∈ S, μ univ ≤ 1) (hT : ∀ μ ∈ T, μ univ ≤ 1) :
    maxEVarUtility (P.prod Q) (image2 Measure.prod S T) EVarUtility.log
      = maxEVarUtility P S EVarUtility.log + maxEVarUtility Q T EVarUtility.log := by
  sorry

/-- 5.2 The e-Rényi divergence of order `α` between two sets of measures. -/
def erenyiDiv (α : ℝ≥0∞) (S T : Set (Measure 𝓧)) : ℝ≥0∞ :=
  (1 - α)⁻¹ * ⨅ (R : Measure 𝓧) (_ : IsProbabilityMeasure R),
    α * (maxEVarUtility R S EVarUtility.log).toENNReal
      + (1 - α) * (maxEVarUtility R T EVarUtility.log).toENNReal

/-- 5.2 The e-Chernoff divergence between two sets of measures. -/
def echernoffDiv (S T : Set (Measure 𝓧)) : ℝ≥0∞ :=
  ⨅ (R : Measure 𝓧) (_ : IsProbabilityMeasure R),
    max (maxEVarUtility R S EVarUtility.log).toENNReal
      (maxEVarUtility R T EVarUtility.log).toENNReal

/-- 5.2 Between two laws, the e-Rényi divergence is the Rényi divergence. -/
theorem erenyiDiv_singleton (P Q : Measure 𝓧) [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    {α : ℝ≥0∞} (hα0 : 0 < α) (hα1 : α < 1) :
    erenyiDiv α {P} {Q} = renyiDiv α.toReal P Q := by
  sorry

/-- 5.2 Between two laws, the e-Chernoff divergence is Chernoff's divergence. -/
theorem echernoffDiv_singleton (P Q : Measure 𝓧) [IsProbabilityMeasure P]
    [IsProbabilityMeasure Q] :
    echernoffDiv {P} {Q} = chernoffDiv 1 P Q := by
  sorry

/-- 5.3 The maximal expected logarithm for the null of the Bernoulli laws with parameter at most
`δ`. -/
theorem maxEVarUtility_bernoulli {δ p : I} (hδ_pos : 0 < δ) (hδ_lt : δ < 1) (hδp : δ ≤ p) :
    maxEVarUtility (bernoulliMeasure true false p)
        {μ | ∃ q : I, q ≤ δ ∧ μ = bernoulliMeasure true false q} EVarUtility.log
      = ((TauCeti.klBin p δ : ℝ) : EReal) := by
  sorry

/-- 5.4 Two sets of laws which are separated by the mean of a statistic with values in `[0, 1]` are
at least as far apart as two Bernoulli laws. -/
theorem le_echernoffDiv_of_separated {S T : Set (Measure 𝓧)} {f : 𝓧 → I} (hf : Measurable f)
    (hS : ∀ μ ∈ S, IsProbabilityMeasure μ) (hT : ∀ μ ∈ T, IsProbabilityMeasure μ) {δ η : I}
    (hδ_pos : 0 < δ) (hδη : δ < η) (hη : η < 1) (hSf : ∀ μ ∈ S, ∫ ω, (f ω : ℝ) ∂μ ≤ δ)
    (hTf : ∀ ν ∈ T, (η : ℝ) ≤ ∫ ω, (f ω : ℝ) ∂ν) :
    chernoffDiv 1 (bernoulliMeasure true false δ) (bernoulliMeasure true false η)
      ≤ echernoffDiv S T := by
  sorry

end TauCetiRoadmap.EValues
