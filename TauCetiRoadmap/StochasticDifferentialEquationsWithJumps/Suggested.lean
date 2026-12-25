import Mathlib
import TauCeti.MeasureTheory.Measure.NNReal
import TauCeti.Probability.PointProcess.Poisson.Basic
import TauCeti.Probability.BrownianMotion.Filtered
import TauCeti.Probability.BrownianMotion.Vector.Basic
import TauCeti.Probability.BrownianMotion.Integral.Ito.Basic
import TauCeti.Probability.InfinitelyDivisible.Exponent

/-!
# Stochastic differential equations with jumps: target signatures

The README of this roadmap is the specification; this file is not, and it is not an exhaustive
checklist. It states the headline theorems of the roadmap against the pinned Mathlib and Tau Ceti
APIs, each with `sorry`, and the definitions they need.

Time is `ℝ≥0` with Lebesgue measure `TauCeti.nnvolume`. The noise is a filtered Poisson random
measure `N` on `ℝ≥0 × E` of intensity `nnvolume.prod ν` and `m` real Brownian motions relative
to the same filtration; the Brownian integrals are Tau Ceti's `IsItoIntegral`. The compensated
Poisson integral is defined here by approximation with elementary predictable integrands, in the
manner of `IsItoIntegral`. States live in `EuclideanSpace ℝ (Fin d)`.

Not statable at the pins, so not stated: §1.5 (the compensated integral as a purely discontinuous
martingale and the associativity of the semimartingale integral), whose objects are those of
SemimartingaleIntegration, absent from Mathlib and Tau Ceti; and both parts of §4.1, the
identification of `jumpGenerator` with the Lévy-type operator `levyTypeOperator` of
MarkovProcesses §7.1 and the law-level form of §3.3 (the law on path space solves the martingale
problem of MarkovProcesses §6.1), whose operator, path space and martingale problem are that
roadmap's definitions. §3.3 is stated for the process itself.

No definition is copied from another roadmap.
-/

namespace TauCetiRoadmap.StochasticDifferentialEquationsWithJumps

open MeasureTheory ProbabilityTheory Filter Set Topology TauCeti TauCeti.Probability
open scoped NNReal ENNReal InnerProductSpace Matrix

/-! ## Layer 1: Poisson stochastic integrals -/

section Poisson

variable {Ω E : Type*} {mΩ : MeasurableSpace Ω} [MeasurableSpace E]

/-- §1.1. `N` is a Poisson random measure on `ℝ≥0 × E` of intensity `nnvolume.prod ν` relative
to `ℱ`: its counts of measurable sets inside `[0, t] × E` are known at time `t`, and its counts
of measurable sets inside `(s, ∞) × E` are jointly independent of `ℱ s`. -/
structure IsFilteredPoissonRandomMeasure (ℱ : Filtration ℝ≥0 mΩ) (P : Measure Ω)
    (N : Ω → Measure (ℝ≥0 × E)) (ν : Measure E) : Prop where
  /-- The unfiltered Poisson property. -/
  isPoissonRandomMeasure : IsPoissonRandomMeasure P N (nnvolume.prod ν)
  /-- Counts of the past are adapted. -/
  measurable_count_past : ∀ (t : ℝ≥0) (A : Set (ℝ≥0 × E)), MeasurableSet A →
    Measurable[ℱ t] fun ω ↦ N ω (A ∩ Iic t ×ˢ univ)
  /-- Counts of the future are independent of the present. -/
  indep_count_future : ∀ s : ℝ≥0, Indep (ℱ s)
    (⨆ (A : Set (ℝ≥0 × E)) (_ : MeasurableSet A),
      MeasurableSpace.comap (fun ω ↦ N ω (A ∩ Ioi s ×ˢ univ)) inferInstance) P

/-- §1.1. Measurability of a random integrand `(s, ω, z) ↦ W s ω z` for the product of the
predictable σ-algebra of `ℱ` and the σ-algebra of `E`. -/
def IsPoissonPredictable (ℱ : Filtration ℝ≥0 mΩ) (W : ℝ≥0 → Ω → E → ℝ) : Prop :=
  Measurable[ℱ.predictable.prod inferInstance] fun p : (ℝ≥0 × Ω) × E ↦ W p.1.1 p.1.2 p.2

/-- §1.2. The energy `∫_{(0,t] × E} |W(s, ω, z)|² ds ν(dz)` of an integrand at `ω`. -/
noncomputable def poissonEnergy (ν : Measure E) (W : ℝ≥0 → Ω → E → ℝ) (t : ℝ≥0) (ω : Ω) :
    ℝ≥0∞ :=
  ∫⁻ p in Ioc 0 t ×ˢ univ, ‖W p.1 ω p.2‖ₑ ^ 2 ∂(nnvolume.prod ν)

/-- §1.2. An elementary predictable integrand `∑ⱼ ξⱼ 1_{(sⱼ, uⱼ]} 1_{Aⱼ}`, with `ξⱼ` bounded
and `ℱ sⱼ`-measurable and `ν Aⱼ < ∞`. -/
structure PoissonElementaryIntegrand (ℱ : Filtration ℝ≥0 mΩ) (ν : Measure E) where
  /-- Number of terms. -/
  n : ℕ
  /-- Left endpoints. -/
  left : Fin n → ℝ≥0
  /-- Right endpoints. -/
  right : Fin n → ℝ≥0
  /-- Mark sets. -/
  mark : Fin n → Set E
  /-- Heights. -/
  height : Fin n → Ω → ℝ
  /-- Each interval is ordered. -/
  left_le_right : ∀ j, left j ≤ right j
  /-- Mark sets are measurable. -/
  measurableSet_mark : ∀ j, MeasurableSet (mark j)
  /-- Mark sets have finite intensity. -/
  measure_mark_lt_top : ∀ j, ν (mark j) < ∞
  /-- Each height is known at its left endpoint. -/
  measurable_height : ∀ j, Measurable[ℱ (left j)] (height j)
  /-- Each height is bounded. -/
  bounded_height : ∀ j, ∃ C : ℝ, ∀ ω, |height j ω| ≤ C

namespace PoissonElementaryIntegrand

variable {ℱ : Filtration ℝ≥0 mΩ} {ν : Measure E}

/-- §1.2. The integrand as a function of `(s, ω, z)`. -/
noncomputable def toFun (K : PoissonElementaryIntegrand ℱ ν) (s : ℝ≥0) (ω : Ω) (z : E) : ℝ :=
  ∑ j, (Ioc (K.left j) (K.right j)).indicator (fun _ ↦ K.height j ω) s *
    (K.mark j).indicator (fun _ ↦ (1 : ℝ)) z

/-- §1.2. The compensated integral of an elementary integrand on `(0, t]`:
`∑ⱼ ξⱼ (N((sⱼ ∧ t, uⱼ ∧ t] × Aⱼ) − (uⱼ ∧ t − sⱼ ∧ t) ν(Aⱼ))`. -/
noncomputable def integral (K : PoissonElementaryIntegrand ℱ ν) (N : Ω → Measure (ℝ≥0 × E))
    (t : ℝ≥0) (ω : Ω) : ℝ :=
  ∑ j, K.height j ω *
    ((N ω (Ioc (min (K.left j) t) (min (K.right j) t) ×ˢ K.mark j)).toReal -
      ((min (K.right j) t - min (K.left j) t : ℝ≥0) : ℝ) * (ν (K.mark j)).toReal)

end PoissonElementaryIntegrand

/-- §1.2. `I` is a compensated Poisson integral of `W`: `W` is predictable, almost every path of
`I` is càdlàg, and at every time `t` some elementary integrands approach `W` on `(0, t] × E` in
energy, in probability, while their compensated integrals at `t` converge to `I t` in
probability. -/
structure IsCompensatedPoissonIntegral (ℱ : Filtration ℝ≥0 mΩ) (P : Measure Ω)
    (N : Ω → Measure (ℝ≥0 × E)) (ν : Measure E) (W : ℝ≥0 → Ω → E → ℝ) (I : ℝ≥0 → Ω → ℝ) :
    Prop where
  /-- The integrand is predictable. -/
  isPoissonPredictable : IsPoissonPredictable ℱ W
  /-- Almost every path of the integral is càdlàg. -/
  ae_isCadlag : ∀ᵐ ω ∂P, IsCadlag fun t ↦ I t ω
  /-- Approximation by elementary integrands at each time. -/
  exists_approx : ∀ t : ℝ≥0, ∃ K : ℕ → PoissonElementaryIntegrand ℱ ν,
    (∀ ε : ℝ≥0∞, 0 < ε → Tendsto (fun k ↦ P {ω | ε ≤
      poissonEnergy ν (fun s ω z ↦ (K k).toFun s ω z - W s ω z) t ω}) atTop (𝓝 0)) ∧
    TendstoInMeasure P (fun k ↦ (K k).integral N t) atTop (I t)

variable {ℱ : Filtration ℝ≥0 mΩ} {P : Measure Ω} {N : Ω → Measure (ℝ≥0 × E)} {ν : Measure E}


/-- §1.1, the compensation formula: for a nonnegative integrand measurable for the predictable
σ-algebra times that of `E`, the mean integral against `N` equals the mean integral against the
intensity. -/
theorem lintegral_lintegral_eq_of_measurable_predictable [SigmaFinite ν]
    (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) (H : ℝ≥0 → Ω → E → ℝ≥0∞)
    (hH : Measurable[ℱ.predictable.prod inferInstance]
      fun p : (ℝ≥0 × Ω) × E ↦ H p.1.1 p.1.2 p.2) :
    ∫⁻ ω, ∫⁻ p, H p.1 ω p.2 ∂(N ω) ∂P = ∫⁻ ω, ∫⁻ p, H p.1 ω p.2 ∂(nnvolume.prod ν) ∂P := by
  sorry

/-- §1.2. A predictable integrand of finite mean energy on every `(0, t] × E` has a compensated
integral which is a martingale, with the isometry `E I_t² = E ∫_{(0,t] × E} W² ds dν`. -/
theorem exists_isCompensatedPoissonIntegral_of_lintegral_lt_top
    [SigmaFinite ν] [ℱ.IsComplete P] (hN : IsFilteredPoissonRandomMeasure ℱ P N ν)
    {W : ℝ≥0 → Ω → E → ℝ} (hW : IsPoissonPredictable ℱ W)
    (hE : ∀ t, ∫⁻ ω, poissonEnergy ν W t ω ∂P < ∞) :
    ∃ I, IsCompensatedPoissonIntegral ℱ P N ν W I ∧ Martingale I ℱ P ∧
      ∀ t, ∫ ω, I t ω ^ 2 ∂P = (∫⁻ ω, poissonEnergy ν W t ω ∂P).toReal := by
  sorry

/-- §1.3. A predictable integrand whose energy on every `(0, t] × E` is almost surely finite has
a compensated integral, and it is a local martingale. -/
theorem exists_isCompensatedPoissonIntegral_of_ae_lt_top
    [SigmaFinite ν] [ℱ.IsComplete P] (hN : IsFilteredPoissonRandomMeasure ℱ P N ν)
    {W : ℝ≥0 → Ω → E → ℝ} (hW : IsPoissonPredictable ℱ W)
    (hE : ∀ t, ∀ᵐ ω ∂P, poissonEnergy ν W t ω < ∞) :
    ∃ I, IsCompensatedPoissonIntegral ℱ P N ν W I ∧ StronglyAdapted ℱ I ∧
      Locally (fun Y ↦ Martingale Y ℱ P) ℱ I P := by
  sorry

/-- §1.3. Two compensated integrals of the same integrand are indistinguishable. -/
theorem IsCompensatedPoissonIntegral.ae_eq_of_isCompensatedPoissonIntegral
    [SigmaFinite ν] (hN : IsFilteredPoissonRandomMeasure ℱ P N ν)
    {W : ℝ≥0 → Ω → E → ℝ} {I J : ℝ≥0 → Ω → ℝ}
    (hI : IsCompensatedPoissonIntegral ℱ P N ν W I)
    (hJ : IsCompensatedPoissonIntegral ℱ P N ν W J) :
    ∀ᵐ ω ∂P, ∀ t, I t ω = J t ω := by
  sorry

/-- §1.4. For a predictable integrand with `E ∫_{(0,t] × E} |W| ds dν < ∞` for every `t`, the
compensated sum `∫_{(0,t] × E} W dN − ∫_{(0,t] × E} W ds dν` is a martingale, and it is
indistinguishable from any compensated integral of `W`. -/
theorem martingale_compensatedSum_and_ae_eq [SigmaFinite ν]
    (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) {W : ℝ≥0 → Ω → E → ℝ}
    (hW : IsPoissonPredictable ℱ W)
    (hL1 : ∀ t, ∫⁻ ω, ∫⁻ p in Ioc 0 t ×ˢ univ, ‖W p.1 ω p.2‖ₑ ∂(nnvolume.prod ν) ∂P < ∞) :
    Martingale (fun t ω ↦ ∫ p in Ioc 0 t ×ˢ univ, W p.1 ω p.2 ∂(N ω) -
      ∫ p in Ioc 0 t ×ˢ univ, W p.1 ω p.2 ∂(nnvolume.prod ν)) ℱ P ∧
    ∀ I, IsCompensatedPoissonIntegral ℱ P N ν W I → ∀ᵐ ω ∂P, ∀ t,
      I t ω = ∫ p in Ioc 0 t ×ˢ univ, W p.1 ω p.2 ∂(N ω) -
        ∫ p in Ioc 0 t ×ˢ univ, W p.1 ω p.2 ∂(nnvolume.prod ν) := by
  sorry

end Poisson

section JumpProcesses

variable {Ω E : Type*} {mΩ : MeasurableSpace Ω} [MeasurableSpace E] {d m : ℕ}

local notation "V" => EuclideanSpace ℝ (Fin d)

/-- §1.6. `X` is a jump Itô process with drift `β`, diffusion `σ` against `W`, compensated jumps
`φ` on the mark set `U` and uncompensated jumps `γ` on `Uᶜ`: `X` is adapted with càdlàg paths and,
almost surely, for all `t`,
`X_t = X_0 + ∫_{(0,t]} β ds + ∑ⱼ ∫ σ_{·j} dWʲ + ∫_{(0,t] × U} φ dÑ + ∫_{(0,t] × Uᶜ} γ dN`,
where the Brownian and compensated integrals are integrals of the coordinates. -/
structure IsJumpItoProcess (ℱ : Filtration ℝ≥0 mΩ) (P : Measure Ω) (W : Fin m → ℝ≥0 → Ω → ℝ)
    (N : Ω → Measure (ℝ≥0 × E)) (ν : Measure E) (U : Set E) (X : ℝ≥0 → Ω → V)
    (β : ℝ≥0 → Ω → V) (σ : ℝ≥0 → Ω → Matrix (Fin d) (Fin m) ℝ) (φ γ : ℝ≥0 → Ω → E → V) :
    Prop where
  /-- The process is adapted. -/
  stronglyAdapted : StronglyAdapted ℱ X
  /-- Every path is càdlàg. -/
  isCadlag : ∀ ω, IsCadlag fun t ↦ X t ω
  /-- The drift is integrable on bounded intervals. -/
  ae_integrableOn_drift : ∀ᵐ ω ∂P, ∀ t, IntegrableOn (fun s ↦ β s ω) (Ioc 0 t) nnvolume
  /-- The integral equation, with its Brownian and compensated integrals. -/
  exists_integrals : ∃ (B : Fin d → Fin m → ℝ≥0 → Ω → ℝ) (J : Fin d → ℝ≥0 → Ω → ℝ),
    (∀ i j, IsItoIntegral ℱ P (W j) (fun s ω ↦ σ s ω i j) (B i j)) ∧
    (∀ i, IsCompensatedPoissonIntegral ℱ P N ν
      (fun s ω z ↦ U.indicator (fun z ↦ φ s ω z i) z) (J i)) ∧
    ∀ᵐ ω ∂P, ∀ t i, X t ω i = X 0 ω i + ∫ s in Ioc 0 t, β s ω i ∂nnvolume +
      ∑ j, B i j t ω + J i t ω + ∫ p in Ioc 0 t ×ˢ Uᶜ, γ p.1 ω p.2 i ∂(N ω)

variable {ℱ : Filtration ℝ≥0 mΩ} {P : Measure Ω} {W : Fin m → ℝ≥0 → Ω → ℝ}
  {N : Ω → Measure (ℝ≥0 × E)} {ν : Measure E}

/-- §1.6, Itô's formula for jump Itô processes: for `f` of class `C²`, almost surely, for all `t`,
`f(X_t) = f(X_0) + ∫_{(0,t]} (Df(X_s) β_s + ½ tr(D²f(X_s) σ_sσ_sᵀ)) ds + ∑ⱼ Mʲ_t + K_t
  + ∫_{(0,t] × U} (f(X₋ + φ) − f(X₋) − Df(X₋) φ) dN + ∫_{(0,t] × Uᶜ} (f(X₋ + γ) − f(X₋)) dN`,
with `Mʲ` an Itô integral of `∑ᵢ ∂ᵢf(X₋) σ_{ij}` against `Wʲ` and `K` a compensated integral of
`1_U Df(X₋) φ`. -/
theorem IsJumpItoProcess.ito_formula [SigmaFinite ν]
    [ℱ.IsComplete P] [ℱ.IsRightContinuous]
    (hW : ∀ j, IsFilteredPreBrownianReal ℱ (W j) P) (hWv : IsBrownianVector W P)
    (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) {U : Set E} (hU : MeasurableSet U)
    (hUc : ν Uᶜ < ∞) {X β : ℝ≥0 → Ω → V} {σ : ℝ≥0 → Ω → Matrix (Fin d) (Fin m) ℝ}
    {φ γ : ℝ≥0 → Ω → E → V} (hX : IsJumpItoProcess ℱ P W N ν U X β σ φ γ)
    (hγ : ∀ i, IsPoissonPredictable ℱ fun s ω z ↦ γ s ω z i)
    {f : V → ℝ} (hf : ContDiff ℝ 2 f) :
    ∃ (M : Fin m → ℝ≥0 → Ω → ℝ) (K : ℝ≥0 → Ω → ℝ),
      (∀ j, IsItoIntegral ℱ P (W j)
        (fun s ω ↦ ∑ i, fderiv ℝ f (Function.leftLim (X · ω) s) (EuclideanSpace.single i 1) *
          σ s ω i j) (M j)) ∧
      IsCompensatedPoissonIntegral ℱ P N ν
        (fun s ω z ↦ U.indicator (fun z ↦ fderiv ℝ f (Function.leftLim (X · ω) s) (φ s ω z)) z)
        K ∧
      ∀ᵐ ω ∂P, ∀ t, f (X t ω) = f (X 0 ω) +
        ∫ s in Ioc 0 t, (fderiv ℝ f (X s ω) (β s ω) + (1 / 2 : ℝ) * ∑ i, ∑ k,
          (σ s ω * (σ s ω)ᵀ) i k * fderiv ℝ (fderiv ℝ f) (X s ω)
            (EuclideanSpace.single i 1) (EuclideanSpace.single k 1)) ∂nnvolume +
        ∑ j, M j t ω + K t ω +
        ∫ p in Ioc 0 t ×ˢ U, (f (Function.leftLim (X · ω) p.1 + φ p.1 ω p.2) -
          f (Function.leftLim (X · ω) p.1) -
          fderiv ℝ f (Function.leftLim (X · ω) p.1) (φ p.1 ω p.2)) ∂(N ω) +
        ∫ p in Ioc 0 t ×ˢ Uᶜ, (f (Function.leftLim (X · ω) p.1 + γ p.1 ω p.2) -
          f (Function.leftLim (X · ω) p.1)) ∂(N ω) := by
  sorry

/-! ## Layer 2: strong solutions -/

/-- §2.1. `X` solves the stochastic differential equation with jumps
`dX = b(X₋) dt + σ(X₋) dW + ∫_U F(X₋, z) Ñ(dt, dz) + ∫_{Uᶜ} G(X₋, z) N(dt, dz)`:
it is the jump Itô process whose coefficients are those of the equation at the left limits of
`X`. -/
def IsJumpSDESolution (ℱ : Filtration ℝ≥0 mΩ) (P : Measure Ω) (W : Fin m → ℝ≥0 → Ω → ℝ)
    (N : Ω → Measure (ℝ≥0 × E)) (ν : Measure E) (U : Set E) (b : V → V)
    (σ : V → Matrix (Fin d) (Fin m) ℝ) (F G : V → E → V) (X : ℝ≥0 → Ω → V) : Prop :=
  IsJumpItoProcess ℱ P W N ν U X (fun s ω ↦ b (Function.leftLim (X · ω) s))
    (fun s ω ↦ σ (Function.leftLim (X · ω) s))
    (fun s ω z ↦ F (Function.leftLim (X · ω) s) z) (fun s ω z ↦ G (Function.leftLim (X · ω) s) z)

/-- §2.1. The Lipschitz condition with constant `K` on the mark set `U`:
`|b(x) − b(y)|² + ‖σ(x) − σ(y)‖² + ∫_U |F(x, z) − F(y, z)|² ν(dz) ≤ K |x − y|²`, with the
Hilbert–Schmidt norm on matrices. -/
def IsJumpLipschitz (ν : Measure E) (U : Set E) (b : V → V) (σ : V → Matrix (Fin d) (Fin m) ℝ)
    (F : V → E → V) (K : ℝ) : Prop :=
  ∀ x y : V, ENNReal.ofReal (‖b x - b y‖ ^ 2 + ∑ i, ∑ j, (σ x i j - σ y i j) ^ 2) +
    ∫⁻ z in U, ‖F x z - F y z‖ₑ ^ 2 ∂ν ≤ ENNReal.ofReal (K * ‖x - y‖ ^ 2)


/-- §2.1, existence for square-integrable initial values: under the Lipschitz condition on `E`
and `∫ |F(0, z)|² ν(dz) < ∞`, the equation without uncompensated jumps has a solution from every
square-integrable `ℱ 0`-measurable initial value. -/
theorem exists_isJumpSDESolution_of_memLp [SigmaFinite ν]
    [ℱ.IsComplete P] (hW : ∀ j, IsFilteredPreBrownianReal ℱ (W j) P)
    (hWc : ∀ j, ∀ᵐ ω ∂P, Continuous fun t ↦ W j t ω)
    (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) {b : V → V}
    {σ : V → Matrix (Fin d) (Fin m) ℝ} {F : V → E → V} {K : ℝ}
    (hLip : IsJumpLipschitz ν univ b σ F K) (hF : Measurable (Function.uncurry F))
    (hF0 : ∫⁻ z, ‖F 0 z‖ₑ ^ 2 ∂ν < ∞) {ξ : Ω → V} (hξm : Measurable[ℱ 0] ξ)
    (hξ : MemLp ξ 2 P) :
    ∃ X, IsJumpSDESolution ℱ P W N ν univ b σ F 0 X ∧ ∀ ω, X 0 ω = ξ ω := by
  sorry

/-- §2.2, stability: two solutions driven by the same noise whose initial values differ by a
square-integrable variable satisfy
`E sup_{s ≤ T} |X_s − Y_s|² ≤ 4 exp(4 (T + 4) K T) E |X_0 − Y_0|²`. -/
theorem lintegral_iSup_sq_sub_le [SigmaFinite ν]
    (hW : ∀ j, IsFilteredPreBrownianReal ℱ (W j) P) (hWv : IsBrownianVector W P)
    (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) {b : V → V}
    {σ : V → Matrix (Fin d) (Fin m) ℝ} {F : V → E → V} {K : ℝ}
    (hK : 0 ≤ K) (hLip : IsJumpLipschitz ν univ b σ F K) {X Y : ℝ≥0 → Ω → V}
    (hX : IsJumpSDESolution ℱ P W N ν univ b σ F 0 X)
    (hY : IsJumpSDESolution ℱ P W N ν univ b σ F 0 Y)
    (hXY : MemLp (fun ω ↦ X 0 ω - Y 0 ω) 2 P) (T : ℝ≥0) :
    ∫⁻ ω, ⨆ s ∈ Icc 0 T, ‖X s ω - Y s ω‖ₑ ^ 2 ∂P ≤
      ENNReal.ofReal (4 * Real.exp (4 * (T + 4) * K * T)) *
        ∫⁻ ω, ‖X 0 ω - Y 0 ω‖ₑ ^ 2 ∂P := by
  sorry

/-- §2.3, existence and pathwise uniqueness for arbitrary initial values: from every
`ℱ 0`-measurable initial value the equation without uncompensated jumps has a solution, and two
solutions with the same initial value are indistinguishable. -/
theorem existsUnique_isJumpSDESolution [SigmaFinite ν]
    [ℱ.IsComplete P] (hW : ∀ j, IsFilteredPreBrownianReal ℱ (W j) P)
    (hWc : ∀ j, ∀ᵐ ω ∂P, Continuous fun t ↦ W j t ω)
    (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) {b : V → V}
    {σ : V → Matrix (Fin d) (Fin m) ℝ} {F : V → E → V} {K : ℝ}
    (hLip : IsJumpLipschitz ν univ b σ F K) (hF : Measurable (Function.uncurry F))
    (hF0 : ∫⁻ z, ‖F 0 z‖ₑ ^ 2 ∂ν < ∞) {ξ : Ω → V} (hξm : Measurable[ℱ 0] ξ) :
    (∃ X, IsJumpSDESolution ℱ P W N ν univ b σ F 0 X ∧ ∀ ω, X 0 ω = ξ ω) ∧
    ∀ X Y, IsJumpSDESolution ℱ P W N ν univ b σ F 0 X →
      IsJumpSDESolution ℱ P W N ν univ b σ F 0 Y → (∀ ω, X 0 ω = ξ ω) → (∀ ω, Y 0 ω = ξ ω) →
      ∀ᵐ ω ∂P, ∀ t, X t ω = Y t ω := by
  sorry

/-! ## Layer 3: Markov theory -/

/-- §3.3. The generator of the equation without uncompensated jumps, applied to `f` at `x`:
`Df(x) b(x) + ½ tr(D²f(x) σσᵀ(x)) + ∫ (f(x + F(x, z)) − f(x) − Df(x) F(x, z)) ν(dz)`. -/
noncomputable def jumpGenerator (ν : Measure E) (b : V → V) (σ : V → Matrix (Fin d) (Fin m) ℝ)
    (F : V → E → V) (f : V → ℝ) (x : V) : ℝ :=
  fderiv ℝ f x (b x) +
    (1 / 2 : ℝ) * ∑ i, ∑ k, (σ x * (σ x)ᵀ) i k *
      fderiv ℝ (fderiv ℝ f) x (EuclideanSpace.single i 1) (EuclideanSpace.single k 1) +
    ∫ z, (f (x + F x z) - f x - fderiv ℝ f x (F x z)) ∂ν


/-- §3.1. The noise has independent future: for every `s`, the increments of the Brownian motions
after `s` and the counts of `N` inside `(s, ∞) × E` together generate a σ-algebra independent of
`ℱ s`. -/
def HasIndepFuture (ℱ : Filtration ℝ≥0 mΩ) (P : Measure Ω) (W : Fin m → ℝ≥0 → Ω → ℝ)
    (N : Ω → Measure (ℝ≥0 × E)) : Prop :=
  ∀ s : ℝ≥0, Indep (ℱ s)
    ((⨆ (j : Fin m) (u : ℝ≥0),
        MeasurableSpace.comap (fun ω ↦ W j (s + u) ω - W j s ω) inferInstance) ⊔
      ⨆ (A : Set (ℝ≥0 × E)) (_ : MeasurableSet A),
        MeasurableSpace.comap (fun ω ↦ N ω (A ∩ Ioi s ×ˢ univ)) inferInstance) P

/-- §3.1, the Markov property: there are Markov kernels `κ s u` (`s ≤ u`) with `κ s s` the
identity and the Chapman–Kolmogorov relation, mapping bounded continuous functions to continuous
functions, such that every solution `X` satisfies
`E[f(X_u) | ℱ_s] = ∫ f dκ s u (X_s, ·)` for bounded measurable `f`. -/
theorem exists_markovKernels [SigmaFinite ν] [ℱ.IsComplete P]
    (hW : ∀ j, IsFilteredPreBrownianReal ℱ (W j) P) (hWv : IsBrownianVector W P)
    (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) (hind : HasIndepFuture ℱ P W N)
    {b : V → V} {σ : V → Matrix (Fin d) (Fin m) ℝ} {F : V → E → V} {K : ℝ}
    (hLip : IsJumpLipschitz ν univ b σ F K) (hF : Measurable (Function.uncurry F))
    (hF0 : ∫⁻ z, ‖F 0 z‖ₑ ^ 2 ∂ν < ∞) :
    ∃ κ : ℝ≥0 → ℝ≥0 → ProbabilityTheory.Kernel V V,
      (∀ s u, IsMarkovKernel (κ s u)) ∧ (∀ s, κ s s = ProbabilityTheory.Kernel.id) ∧
      (∀ s r u, s ≤ r → r ≤ u → κ s u = (κ r u) ∘ₖ (κ s r)) ∧
      (∀ s u (f : V → ℝ), Continuous f → Bornology.IsBounded (range f) →
        Continuous fun x ↦ ∫ y, f y ∂(κ s u x)) ∧
      ∀ X, IsJumpSDESolution ℱ P W N ν univ b σ F 0 X → ∀ s u, s ≤ u →
        ∀ f : V → ℝ, Measurable f → Bornology.IsBounded (range f) →
          P[fun ω ↦ f (X u ω) | ℱ s] =ᵐ[P] fun ω ↦ ∫ y, f y ∂(κ s u (X s ω)) := by
  sorry

/-- §3.2, vanishing at infinity: if `b` and `σ` are bounded and `sup_x ∫ |F(x, z)|² ν(dz) < ∞`,
then for solutions `X x` started at the points `x`, every `u` and every continuous `f` vanishing
at infinity, `E f(X^x_u) → 0` as `x → ∞`. -/
theorem tendsto_cocompact_integral_comp_isJumpSDESolution [SigmaFinite ν]
    (hW : ∀ j, IsFilteredPreBrownianReal ℱ (W j) P)
    (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) {b : V → V}
    {σ : V → Matrix (Fin d) (Fin m) ℝ} {F : V → E → V} (hb : Bornology.IsBounded (range b))
    (hσ : ∃ c : ℝ, ∀ x i j, |σ x i j| ≤ c) {C : ℝ≥0∞} (hC : C < ∞)
    (hFb : ∀ x, ∫⁻ z, ‖F x z‖ₑ ^ 2 ∂ν ≤ C) {X : V → ℝ≥0 → Ω → V}
    (hX : ∀ x, IsJumpSDESolution ℱ P W N ν univ b σ F 0 (X x)) (hX0 : ∀ x ω, X x 0 ω = x)
    (u : ℝ≥0) {f : V → ℝ} (hfc : Continuous f) (hf : Tendsto f (cocompact V) (𝓝 0)) :
    Tendsto (fun x ↦ ∫ ω, f (X x u ω) ∂P) (cocompact V) (𝓝 0) := by
  sorry

/-- §3.3, the generator: for `f` of class `C²` with compact support, the process
`f(X_t) − f(X_0) − ∫_{(0,t]} Lf(X_s) ds` is a martingale, `L` being `jumpGenerator`. -/
theorem martingale_sub_integral_jumpGenerator [SigmaFinite ν]
    [ℱ.IsComplete P] [ℱ.IsRightContinuous] (hW : ∀ j, IsFilteredPreBrownianReal ℱ (W j) P)
    (hWv : IsBrownianVector W P) (hN : IsFilteredPoissonRandomMeasure ℱ P N ν) {b : V → V}
    {σ : V → Matrix (Fin d) (Fin m) ℝ} {F : V → E → V} {K : ℝ}
    (hLip : IsJumpLipschitz ν univ b σ F K) (hF : Measurable (Function.uncurry F))
    (hF0 : ∫⁻ z, ‖F 0 z‖ₑ ^ 2 ∂ν < ∞) {X : ℝ≥0 → Ω → V}
    (hX : IsJumpSDESolution ℱ P W N ν univ b σ F 0 X) {f : V → ℝ} (hf : ContDiff ℝ 2 f)
    (hfc : HasCompactSupport f) :
    Martingale (fun t ω ↦ f (X t ω) - f (X 0 ω) -
      ∫ s in Ioc 0 t, jumpGenerator ν b σ F f (X s ω) ∂nnvolume) ℱ P := by
  sorry

/-- §3.3: under the Lipschitz condition, with `F` jointly measurable and
`∫ |F(0, z)|² ν(dz) < ∞`, the image `Lf` of `f` of class `C²` with compact support is Borel and
bounded. -/
theorem measurable_and_isBounded_jumpGenerator [SigmaFinite ν] {b : V → V}
    {σ : V → Matrix (Fin d) (Fin m) ℝ} {F : V → E → V} {K : ℝ}
    (hLip : IsJumpLipschitz ν univ b σ F K) (hF : Measurable (Function.uncurry F))
    (hF0 : ∫⁻ z, ‖F 0 z‖ₑ ^ 2 ∂ν < ∞) {f : V → ℝ} (hf : ContDiff ℝ 2 f)
    (hfc : HasCompactSupport f) :
    Measurable (jumpGenerator ν b σ F f) ∧
      Bornology.IsBounded (range (jumpGenerator ν b σ F f)) := by
  sorry

/-- §3.4, the symbol of a Lévy-driven equation (Schilling–Schnurr, Theorem 3.1): let the noise be
the Lévy–Itô decomposition of a Lévy process with triplet `T` (one Brownian motion, `N` of
intensity `ds ⊗ ν(dr)` on `ℝ`), `Φ` continuous, and `X` a solution of `dX = Φ(X₋) dZ` from `x`.
Then, for `R > 0`, `(E exp(i⟨X_{t ∧ σ_R} − x, ξ⟩) − 1)/t → ψ(⟨Φ(x), ξ⟩)` as `t ↓ 0`, where `σ_R` is
the exit time `inf {t : |X_t − x| > R}` from the closed ball (Mathlib's `hittingAfter`, `⊤` when
the path never leaves it) and `ψ` the Lévy–Khintchine exponent of `T`. `Φ` need only be
continuous. -/
theorem tendsto_symbol_levySDE [ℱ.IsComplete P] [ℱ.IsRightContinuous]
    {W : Fin 1 → ℝ≥0 → Ω → ℝ} {N : Ω → Measure (ℝ≥0 × ℝ)} (T : LevyTriplet)
    (hW : IsFilteredPreBrownianReal ℱ (W 0) P) (hWc : ∀ᵐ ω ∂P, Continuous fun t ↦ W 0 t ω)
    (hN : IsFilteredPoissonRandomMeasure ℱ P N T.levyMeasure) {Φ : V → V}
    (hΦ : Continuous Φ) {x : V} {X : ℝ≥0 → Ω → V}
    (hX : IsJumpSDESolution ℱ P W N T.levyMeasure {r | |r| ≤ 1} (fun y ↦ T.drift • Φ y)
      (fun y i _ ↦ Real.sqrt T.gaussVar * Φ y i) (fun y r ↦ r • Φ y) (fun y r ↦ r • Φ y) X)
    (hX0 : ∀ ω, X 0 ω = x) {R : ℝ} (hR : 0 < R) (ξ : V) :
    Tendsto (fun t : ℝ≥0 ↦ ((∫ ω, Complex.exp (Complex.I *
        ⟪stoppedProcess X (hittingAfter X {y | R < ‖y - x‖} 0) t ω - x, ξ⟫_ℝ) ∂P) - 1) /
          ((t : ℝ) : ℂ))
      (𝓝[>] 0) (𝓝 (T.exponent ⟪Φ x, ξ⟫_ℝ)) := by
  sorry

end JumpProcesses

end TauCetiRoadmap.StochasticDifferentialEquationsWithJumps
