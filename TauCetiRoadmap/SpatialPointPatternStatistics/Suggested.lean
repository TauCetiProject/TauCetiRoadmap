module

public import Mathlib

/-!
# Spatial point pattern statistics: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). A point process is a measurable map `N : Ω → PointMeasure G`
into the point measures of SpatialPointProcessFoundations §1.1 on a locally compact Polish space
`G`; the stationary theory is on `E d`, and the space–time theory on `E 2 × ℝ`. A marked point
process is a random measure `Ω → Measure (E d × M)`. Sums over ordered pairs of distinct
occurrences are `pairSum`, the iterated integral against `μ` and `μ - δₓ`, which agrees with the
second factorial power `factorialMeasure μ 2` of SpatialPointProcessFoundations §4.1. Moments,
second-order measures and estimators are in `ℝ≥0∞` and integrals of nonnegative quantities are
lower Lebesgue integrals. The convention `a/0 = 0` of the sources is made explicit by
`pairWeight`, `translationWeight` and `ripleyWeight`. Real-valued summary functions (`F`, `G`,
`J`, the intensity estimator, the contrast) carry the hypotheses that make them finite where a
statement depends on their value.

Local copies. `IsIntegerValued` and `IsPoissonRandomMeasure` are verbatim copies of the
definitions of SpatialPointProcessFoundations §§1.1 and 5.1; the pinned Tau Ceti does not contain
them. `LocallyFiniteMeasure`, `PointMeasure` with its coercions, `PointMeasure.toLocallyFinite`, the
vague topology and Borel structures, `PointMeasure.count`, `intensity`, `factorialMeasure`,
`factorialMomentMeasure`, `IsProductDensity`, `IsPoissonPointProcess`, `E`, `unitCube`, the
translation action on `PointMeasure` with its supporting lemma, `IsStationary`,
`intensityDensity`, `reducedSecondFactorialMomentMeasure` and `palmProbability` are verbatim
copies from the same roadmap, §§1.1, 1.2, 2.1, 4.1, 4.2, 5.1, 7.1, 7.2, 7.3 and 8.1.
`IsCoxOnWindows` is a verbatim copy from SpatialCoxAndClusterProcesses §1.1, and
`IsSecondOrderField`, `IsSecondOrderStationary` and `stationaryCov` are verbatim copies from
SecondOrderRandomFields §§1.1 and 1.3. Each carries a docstring naming its owner and section. All
copies sit in this roadmap's namespace.

Bold headlines of the README not stated here, each for the reason given: invariance under
independent thinning (1.4), a composition of SpatialPointProcessFoundations §6.3 with the definition
of `reducedSecondMoment`; the Palm form of `G` (3.1) and the empty space of a Poisson process (3.2),
one-step consequences of the definition of `palmProbability` (SpatialPointProcessFoundations §8.1)
and of the void probabilities of §5.2 there; the reweighted and log-Gaussian Cox processes (2.4),
compositions of SpatialCoxAndClusterProcesses §§2.1 and 3.2 with Layer 2; the unbiased estimator of
`λ²` (4.1), the almost-everywhere overlap condition (4.2), ratio-unbiasedness (4.3) and the
conditional mean of Ripley's estimator for a Poisson process (4.4), compositions of the Lean-named
estimator statements with SpatialPointProcessFoundations §§5.3 and 5.4; the Palm form of
`K_w` (5.1), which in Campbell form is the definition of `b_w` at one test function; independent
labelling and cross-type `K`-functions (5.2), compositions of `lintegral_markTranslationEstimator`
with a computation of the density `b_w`; separable space–time covariances (6.2), Fubini applied to
`spaceTimeK_of_isCoxOnWindows`; strong consistency, the Thomas and log-Gaussian models and the
profile form of the Thomas contrast (7.2, 7.3), compositions of 4.5, 2.5 and
`tendsto_minimumContrast`.

The proof fields of the copied translation action and its copied supporting lemma
`map_sub_add_eq_map_map_sub` are proved.

The implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology Function Metric
open scoped ENNReal NNReal CompactlySupported Pointwise

attribute [local instance] Classical.propDecidable

namespace TauCetiRoadmap.SpatialPointPatternStatistics

/-! ## Local copies of SpatialPointProcessFoundations -/

section TauCetiCopies

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §1.1: a measure
is integer-valued if every measurable set of finite mass has natural-number mass. Sets of
infinite mass are allowed, and multiplicities need not be at most one. -/
def IsIntegerValued (μ : Measure X) : Prop :=
  ∀ ⦃A : Set X⦄, MeasurableSet A → μ A < ∞ → ∃ n : ℕ, μ A = n

/-- Local copy of SpatialPointProcessFoundations §5.1: a
measurable random measure with independent Poisson counts on disjoint measurable sets of finite
intensity and almost surely infinite counts on measurable sets of infinite intensity. No topology
or simplicity assumption is imposed. -/
def IsPoissonRandomMeasure (P : Measure Ω) (N : Ω → Measure X) (Λ : Measure X) : Prop :=
  Measurable N ∧
    (∀ (n : ℕ) (A : Fin n → Set X), (∀ i, MeasurableSet (A i) ∧ Λ (A i) < ∞) →
      Pairwise (Disjoint on A) →
        iIndepFun (fun i ω => N ω (A i)) P ∧
          ∀ i, HasLaw (fun ω => N ω (A i))
            ((poissonMeasure (Λ (A i)).toNNReal).map (Nat.cast : ℕ → ℝ≥0∞)) P)
    ∧ ∀ A, MeasurableSet A → Λ A = ∞ → ∀ᵐ ω ∂P, N ω A = ∞

end TauCetiCopies

section Carriers

/-- Local copy of SpatialPointProcessFoundations §1.1: locally finite measures, finite on compact
sets. -/
def LocallyFiniteMeasure (S : Type*) [TopologicalSpace S] [MeasurableSpace S] :=
  {μ : Measure S // IsFiniteMeasureOnCompacts μ}

/-- Local copy of SpatialPointProcessFoundations §1.1: point measures, the locally finite
integer-valued measures. Multiplicities are allowed. -/
def PointMeasure (S : Type*) [TopologicalSpace S] [MeasurableSpace S] :=
  {μ : Measure S // IsFiniteMeasureOnCompacts μ ∧ IsIntegerValued μ}

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- Local copy of SpatialPointProcessFoundations §1.1. -/
instance : CoeOut (LocallyFiniteMeasure S) (Measure S) := ⟨Subtype.val⟩
/-- Local copy of SpatialPointProcessFoundations §1.1. -/
instance : CoeOut (PointMeasure S) (Measure S) := ⟨Subtype.val⟩

/-- Local copy of SpatialPointProcessFoundations §1.1: a point measure as a locally finite
measure. -/
def PointMeasure.toLocallyFinite (ξ : PointMeasure S) : LocallyFiniteMeasure S := ⟨ξ.1, ξ.2.1⟩

/-- Local copy of SpatialPointProcessFoundations §1.1. -/
instance : Coe (PointMeasure S) (LocallyFiniteMeasure S) := ⟨PointMeasure.toLocallyFinite⟩

/-- Local copy of SpatialPointProcessFoundations §1.2: the vague topology, the coarsest one
making `μ ↦ ∫ f dμ` continuous for every compactly supported continuous `f`. -/
instance : TopologicalSpace (LocallyFiniteMeasure S) :=
  ⨅ f : C_c(S, ℝ), TopologicalSpace.induced
    (fun μ : LocallyFiniteMeasure S => ∫ x, f x ∂(μ : Measure S)) inferInstance

/-- Local copy of SpatialPointProcessFoundations §1.2: the Borel structure on locally finite
measures. -/
instance : MeasurableSpace (LocallyFiniteMeasure S) := borel _
instance : BorelSpace (LocallyFiniteMeasure S) := ⟨rfl⟩

/-- Local copy of SpatialPointProcessFoundations §1.2: point measures carry the subspace
topology. -/
instance : TopologicalSpace (PointMeasure S) :=
  TopologicalSpace.induced PointMeasure.toLocallyFinite inferInstance

/-- Local copy of SpatialPointProcessFoundations §1.2: the Borel structure on point measures. -/
instance : MeasurableSpace (PointMeasure S) := borel _
instance : BorelSpace (PointMeasure S) := ⟨rfl⟩

/-- Local copy of SpatialPointProcessFoundations §1.1: the count of a point measure on a set, in
`ℕ∞`. -/
def PointMeasure.count (ξ : PointMeasure S) (A : Set S) : ℕ∞ :=
  if (ξ : Measure S) A = ∞ then ⊤ else (⌊((ξ : Measure S) A).toNNReal⌋₊ : ℕ∞)

end Carriers

section Laws

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §2.1: the intensity measure of a random
measure, `B ↦ 𝔼 N(B)`, as a mixture. -/
def intensity (P : Measure Ω) (N : Ω → Measure X) : Measure X :=
  P.bind N

/-- Local copy of SpatialPointProcessFoundations §4.1: the factorial powers of a measure, by the
recursion `μ⁽ⁿ⁺¹⁾ = (μ⁽ⁿ⁾ ⊗ μ) ∘ snoc⁻¹ - ∑ⱼ μ⁽ⁿ⁾ ∘ (x ↦ snoc x xⱼ)⁻¹`, starting from the point
mass on the empty tuple. For a point measure `∑ᵢ δ_{xᵢ}` it is the sum of
`δ_{(x_{i₁}, …, x_{iₙ})}` over tuples of distinct indices. -/
def factorialMeasure (μ : Measure X) : (n : ℕ) → Measure (Fin n → X)
  | 0 => Measure.dirac finZeroElim
  | n + 1 =>
      ((factorialMeasure μ n).prod μ).map (fun p => Fin.snoc (α := fun _ => X) p.1 p.2) -
        ∑ j : Fin n, (factorialMeasure μ n).map (fun x => Fin.snoc (α := fun _ => X) x (x j))

/-- Local copy of SpatialPointProcessFoundations §4.2: the `n`th factorial moment measure
`B ↦ 𝔼 N⁽ⁿ⁾(B)`. -/
def factorialMomentMeasure (P : Measure Ω) (N : Ω → Measure X) (n : ℕ) : Measure (Fin n → X) :=
  P.bind fun ω => factorialMeasure (N ω) n

/-- Local copy of SpatialPointProcessFoundations §4.2: `ρ` is an `n`th product density
(correlation function) of `N` with respect to `μ`. -/
def IsProductDensity (P : Measure Ω) (N : Ω → Measure X) (μ : Measure X) (n : ℕ)
    (ρ : (Fin n → X) → ℝ≥0∞) : Prop :=
  Measurable ρ ∧ factorialMomentMeasure P N n = (Measure.pi fun _ : Fin n => μ).withDensity ρ

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- Local copy of SpatialPointProcessFoundations §5.1: the Poisson property of a point process,
on the point-measure carrier. -/
abbrev IsPoissonPointProcess (P : Measure Ω) (N : Ω → PointMeasure S) (Λ : Measure S) : Prop :=
  IsPoissonRandomMeasure P (fun ω => (N ω : Measure S)) Λ

end Laws

/-- Local copy of SpatialPointProcessFoundations §7.1: Euclidean space, the carrier of the
stationarity theory. -/
abbrev E (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Local copy of SpatialPointProcessFoundations §7.1: the unit cube `[0,1)^d`. -/
def unitCube (d : ℕ) : Set (E d) := {x | ∀ i, x i ∈ Set.Ico (0 : ℝ) 1}

section Stationary

variable {Ω : Type*} [MeasurableSpace Ω]
variable {G : Type*} [MetricSpace G] [PolishSpace G] [LocallyCompactSpace G] [MeasurableSpace G]
  [BorelSpace G] [AddGroup G] [IsTopologicalAddGroup G]

omit [PolishSpace G] [LocallyCompactSpace G] in
/-- Local copy of the supporting step of SpatialPointProcessFoundations §7.1: translating by
`x + y` is translating by `y`, then by `x`. -/
theorem map_sub_add_eq_map_map_sub (μ : Measure G) (x y : G) :
    μ.map (· - (x + y)) = (μ.map (· - y)).map (· - x) := by
  rw [Measure.map_map (continuous_sub_right x).measurable (continuous_sub_right y).measurable]
  congr 1
  funext z
  simp [Function.comp, sub_eq_add_neg, neg_add_rev, add_assoc]

/-- Local copy of SpatialPointProcessFoundations §7.1: the translation action
`(x +ᵥ ξ) B = ξ (B + x)`, moving a point at `x` to the origin. -/
instance : AddAction G (PointMeasure G) where
  vadd x ξ := ⟨(ξ : Measure G).map (· - x),
    by
      have : IsFiniteMeasureOnCompacts (ξ : Measure G) := ξ.2.1
      exact Measure.IsFiniteMeasureOnCompacts.map (ξ : Measure G) (Homeomorph.subRight x),
    fun A hA hfin => by
      rw [Measure.map_apply (continuous_sub_right x).measurable hA] at hfin ⊢
      exact ξ.2.2 ((continuous_sub_right x).measurable hA) hfin⟩
  zero_vadd ξ := Subtype.ext (show (ξ : Measure G).map (· - 0) = ξ by simp)
  add_vadd x y ξ := Subtype.ext (map_sub_add_eq_map_map_sub (ξ : Measure G) x y)

/-- Local copy of SpatialPointProcessFoundations §7.1: a point process is stationary when its
law is invariant under all translations. -/
def IsStationary (P : Measure Ω) (N : Ω → PointMeasure G) : Prop :=
  VAddInvariantMeasure G (PointMeasure G) (P.map N)

/-- Local copy of SpatialPointProcessFoundations §7.2: the intensity density, the mean mass of a
chosen unit set. -/
def intensityDensity (P : Measure Ω) (Λ : Ω → LocallyFiniteMeasure G) (U : Set G) : ℝ≥0∞ :=
  intensity P (fun ω => (Λ ω : Measure G)) U

end Stationary

section StationaryEuclidean

variable {Ω : Type*} [MeasurableSpace Ω] {d : ℕ}

/-- Local copy of SpatialPointProcessFoundations §7.3: the reduced second factorial moment
measure, `α₂^!(B) = ∫ 1{x ∈ [0,1)^d, y - x ∈ B} α₂(d(x, y))`. -/
def reducedSecondFactorialMomentMeasure (P : Measure Ω) (N : Ω → PointMeasure (E d)) :
    Measure (E d) :=
  ((factorialMomentMeasure P (fun ω => (N ω : Measure (E d))) 2).restrict
    {x | x 0 ∈ unitCube d}).map fun x => x 1 - x 0

/-- Local copy of SpatialPointProcessFoundations §8.1: the stationary Palm probability,
normalized on the unit cube: `P⁰(A) = γ⁻¹ 𝔼 ∫_{[0,1)^d} 1{x +ᵥ N ∈ A} N(dx)`. -/
def palmProbability (P : Measure Ω) (N : Ω → PointMeasure (E d)) :
    Measure (PointMeasure (E d)) :=
  (intensityDensity P (fun ω => (N ω : LocallyFiniteMeasure (E d))) (unitCube d))⁻¹ •
    P.bind fun ω => ((N ω : Measure (E d)).restrict (unitCube d)).map fun x => x +ᵥ N ω

end StationaryEuclidean

/-! ## Local copies from SpatialCoxAndClusterProcesses and SecondOrderRandomFields -/

section SiblingCopies

variable {Ω : Type*} [MeasurableSpace Ω]
variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- Local copy of SpatialCoxAndClusterProcesses §1.1: `N` is a **Cox process directed by** `Λ`,
in finite-window form: jointly with any event `{Λ ∈ C}`, the counts of `N` on pairwise disjoint
bounded windows are independent Poisson variables with means `Λ(Aᵢ)`. -/
def IsCoxOnWindows (P : Measure Ω) (Λ : Ω → LocallyFiniteMeasure S) (N : Ω → PointMeasure S) :
    Prop :=
  Measurable Λ ∧ Measurable N ∧
    ∀ (n : ℕ) (A : Fin n → Set S) (k : Fin n → ℕ) (C : Set (LocallyFiniteMeasure S)),
      (∀ i, MeasurableSet (A i) ∧ IsCompact (closure (A i))) → Pairwise (Disjoint on A) →
        MeasurableSet C →
          P {ω | Λ ω ∈ C ∧ ∀ i, (N ω).count (A i) = (k i : ℕ∞)} =
            ∫⁻ ω in Λ ⁻¹' C,
              ∏ i, poissonMeasure ((Λ ω : Measure S) (A i)).toNNReal {k i} ∂P

variable {T : Type*}

/-- Local copy of SecondOrderRandomFields §1.1: a **second-order field**, every `Z t` square
integrable. -/
def IsSecondOrderField (Z : T → Ω → ℝ) (P : Measure Ω) : Prop :=
  ∀ t, MemLp (Z t) 2 P

variable {G : Type*} [AddCommGroup G]

/-- Local copy of SecondOrderRandomFields §1.3: a **second-order stationary field**: second
order, with constant mean and covariance invariant under translation of both arguments. -/
def IsSecondOrderStationary (Z : G → Ω → ℝ) (P : Measure Ω) : Prop :=
  IsSecondOrderField Z P ∧ (∀ s t, P[Z s] = P[Z t]) ∧
    ∀ s t h, cov[Z (s + h), Z (t + h); P] = cov[Z s, Z t; P]

/-- Local copy of SecondOrderRandomFields §1.3: the **stationary covariance**
`C(h) = Cov(Z(h), Z(0))`. -/
def stationaryCov (Z : G → Ω → ℝ) (P : Measure Ω) (h : G) : ℝ :=
  cov[Z h, Z 0; P]

end SiblingCopies

/-! ## Layer 1: pair sums and the reduced second moment measure -/

section Layer1

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-! ### 1.1 Pair sums -/

section PairSum

variable {X : Type*} [MeasurableSpace X]

/-- 1.1. The **pair sum** `∑^{≠}_{x, y ∈ μ} f(x, y)` over ordered pairs of distinct occurrences
of `μ`: the iterated integral of `f` against `μ` and the measure `μ - δₓ` with one occurrence at
`x` erased. -/
def pairSum (μ : Measure X) (f : X → X → ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ x, ∫⁻ y, f x y ∂(μ - Measure.dirac x) ∂μ

end PairSum

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- 1.1. **Pair sums over rectangles**: for measurable `A`, `B` with `ξ(A ∩ B)` finite,
`∑^{≠} 1_A(x) 1_B(y) = ξ(A) ξ(B) - ξ(A ∩ B)`. -/
theorem pairSum_indicator_mul (ξ : PointMeasure S) {A B : Set S} (hA : MeasurableSet A)
    (hB : MeasurableSet B) (hAB : (ξ : Measure S) (A ∩ B) < ∞) :
    pairSum (ξ : Measure S) (fun x y => A.indicator 1 x * B.indicator 1 y) =
      (ξ : Measure S) A * (ξ : Measure S) B - (ξ : Measure S) (A ∩ B) := by
  sorry

/-- 1.1. **Agreement with the second factorial power**: for a point measure `ξ`, the pair sum is
the integral against the second factorial power `ξ⁽²⁾` of SpatialPointProcessFoundations §4.1. -/
theorem pairSum_eq_lintegral_factorialMeasure (ξ : PointMeasure S) {f : S → S → ℝ≥0∞}
    (hf : Measurable (uncurry f)) :
    pairSum (ξ : Measure S) f = ∫⁻ x, f (x 0) (x 1) ∂factorialMeasure (ξ : Measure S) 2 := by
  sorry

/-! ### 1.2 The second-order Campbell formula -/

/-- 1.2. **Second-order Campbell formula**: if `N` has a second product density `ρ₂`, then
`𝔼 ∑^{≠} f(x, y) = ∫ f(x, y) ρ₂(x, y) d(x, y)` for every measurable `f ≥ 0`. -/
theorem lintegral_pairSum_of_isProductDensity {N : Ω → PointMeasure S} (hN : Measurable N)
    {μ : Measure S} {ρ₂ : (Fin 2 → S) → ℝ≥0∞}
    (h : IsProductDensity P (fun ω => (N ω : Measure S)) μ 2 ρ₂)
    {f : S → S → ℝ≥0∞} (hf : Measurable (uncurry f)) :
    ∫⁻ ω, pairSum (N ω : Measure S) f ∂P =
      ∫⁻ z, f (z 0) (z 1) * ρ₂ z ∂(Measure.pi fun _ : Fin 2 => μ) := by
  sorry

/-! ### 1.3 The reduced second moment measure -/

section Reduced

variable {G : Type*} [MetricSpace G] [PolishSpace G] [LocallyCompactSpace G] [MeasurableSpace G]
  [BorelSpace G] [AddCommGroup G] [IsTopologicalAddGroup G]

/-- 1.3. The weight `1/(ρ(x)ρ(y))` with the convention `a/0 = 0`. -/
def pairWeight (ρ : G → ℝ≥0) (x y : G) : ℝ≥0∞ :=
  if ρ x * ρ y = 0 then 0 else (((ρ x * ρ y : ℝ≥0)) : ℝ≥0∞)⁻¹

/-- 1.3. The functional `𝒦_A(B) = |A|⁻¹ 𝔼 ∑^{≠} 1[x ∈ A, y - x ∈ B]/(ρ(x)ρ(y))` with respect to
a reference measure `μ` (Lebesgue measure in every statement). -/
def reducedSecondMoment (P : Measure Ω) (N : Ω → PointMeasure G) (μ : Measure G) (ρ : G → ℝ≥0)
    (A B : Set G) : ℝ≥0∞ :=
  (μ A)⁻¹ * ∫⁻ ω, pairSum (N ω : Measure G)
    (fun x y => A.indicator 1 x * B.indicator 1 (y - x) * pairWeight ρ x y) ∂P

/-- 1.3. **Second-order intensity-reweighted stationarity**: `𝒦_A` is one σ-finite measure `𝒦`
for every measurable `A` with `0 < μ A < ∞`. -/
def IsReweightedStationary (P : Measure Ω) (N : Ω → PointMeasure G) (μ : Measure G)
    (ρ : G → ℝ≥0) : Prop :=
  ∃ 𝒦 : Measure G, SigmaFinite 𝒦 ∧ ∀ A, MeasurableSet A → 0 < μ A → μ A < ∞ →
    ∀ B, MeasurableSet B → reducedSecondMoment P N μ ρ A B = 𝒦 B

/-- 1.3. **Translation-invariant pair correlation**: if `ρ > 0` and the second product density
is `ρ(x) ρ(y) g(y - x)`, integrable on `W × W` for every bounded window `W`, then `N` is
second-order intensity-reweighted stationary and `𝒦(B) = ∫_B g`. -/
theorem isReweightedStationary_of_isProductDensity {μ : Measure G} [SigmaFinite μ]
    [μ.IsAddLeftInvariant] {N : Ω → PointMeasure G} (hN : Measurable N) {ρ : G → ℝ≥0}
    (hρ : Measurable ρ) (hρ0 : ∀ x, 0 < ρ x) {g : G → ℝ≥0∞} (hg : Measurable g)
    (h : IsProductDensity P (fun ω => (N ω : Measure G)) μ 2
      fun z => (ρ (z 0) : ℝ≥0∞) * ρ (z 1) * g (z 1 - z 0))
    (hloc : ∀ W : Set G, MeasurableSet W → IsCompact (closure W) →
      ∫⁻ z in Set.univ.pi (fun _ => W), (ρ (z 0) : ℝ≥0∞) * ρ (z 1) * g (z 1 - z 0)
        ∂(Measure.pi fun _ : Fin 2 => μ) < ∞) :
    IsReweightedStationary P N μ ρ ∧
      ∀ A, MeasurableSet A → 0 < μ A → μ A < ∞ → ∀ B, MeasurableSet B →
        reducedSecondMoment P N μ ρ A B = ∫⁻ h in B, g h ∂μ := by
  sorry

end Reduced

/-- 1.3. **Agreement with the reduced second factorial moment measure**: for `λ > 0`,
`λ² 𝒦_{[0,1)^d}` with `ρ ≡ λ` is the measure `α₂^!` of SpatialPointProcessFoundations §7.3. -/
theorem sq_mul_reducedSecondMoment_unitCube {d : ℕ} {N : Ω → PointMeasure (E d)}
    (hN : Measurable N) {lam : ℝ≥0} (hlam : 0 < lam) {B : Set (E d)} (hB : MeasurableSet B) :
    (lam : ℝ≥0∞) ^ 2 * reducedSecondMoment P N volume (fun _ => lam) (unitCube d) B =
      reducedSecondFactorialMomentMeasure P N B := by
  sorry

/-- 1.3. **Stationary processes are reweighted stationary**: a stationary point process on `E d`
with square-integrable counts on compact sets is second-order intensity-reweighted stationary
with `ρ ≡ λ` for every constant `λ ≥ 0`, in particular for its intensity. -/
theorem isReweightedStationary_of_isStationary {d : ℕ} [IsProbabilityMeasure P]
    {N : Ω → PointMeasure (E d)} (hN : Measurable N) (hst : IsStationary P N)
    (hsq : ∀ K : Set (E d), IsCompact K → ∫⁻ ω, (N ω : Measure (E d)) K ^ 2 ∂P < ∞)
    (lam : ℝ≥0) :
    IsReweightedStationary P N volume fun _ => lam := by
  sorry

end Layer1

/-! ## Layer 2: the `K`-, `L`- and pair correlation functions -/

section Layer2

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 2.1. **Ripley's `K`-function** `K(r) = 𝒦(B(0, r))`, read off with the unit cube as `A`. -/
def kFunction (P : Measure Ω) {d : ℕ} (N : Ω → PointMeasure (E d)) (ρ : E d → ℝ≥0) (r : ℝ) :
    ℝ≥0∞ :=
  reducedSecondMoment P N volume ρ (unitCube d) (closedBall 0 r)

/-- 2.1. The **`L`-function** `L(r) = (K(r)/ω_d)^{1/d}`, with `ω_d` the volume of the unit ball. -/
def lFunction (P : Measure Ω) {d : ℕ} (N : Ω → PointMeasure (E d)) (ρ : E d → ℝ≥0) (r : ℝ) :
    ℝ≥0∞ :=
  (kFunction P N ρ r / volume (closedBall (0 : E d) 1)) ^ (1 / (d : ℝ))

/-- 2.1. **Palm interpretation of `K`**: if the mean count of the unit cube is `λ > 0`, then
`λ K(r)` is the Palm mean of `(ξ - δ₀)(B(0, r))`, the number of further occurrences within
distance `r` of the typical point. -/
theorem mul_kFunction_eq_lintegral_palmProbability {d : ℕ} {N : Ω → PointMeasure (E d)}
    (hN : Measurable N) {lam : ℝ≥0} (hlam : 0 < lam)
    (hγ : intensityDensity P (fun ω => (N ω : LocallyFiniteMeasure (E d))) (unitCube d) = lam)
    (r : ℝ) :
    (lam : ℝ≥0∞) * kFunction P N (fun _ => lam) r =
      ∫⁻ ξ, ((ξ : Measure (E d)) - Measure.dirac (0 : E d)) (closedBall 0 r)
        ∂palmProbability P N := by
  sorry

/-- 2.2. **The isotropic `K`-function**: for `d ≥ 1`, if `ρ > 0` and the second product density
is `ρ(x) ρ(y) g(‖y - x‖)`, then `K(r) = d ω_d ∫₀^r t^{d-1} g(t) dt`. -/
theorem kFunction_eq_of_isotropic {d : ℕ} (hd : 1 ≤ d) {N : Ω → PointMeasure (E d)}
    (hN : Measurable N) {ρ : E d → ℝ≥0} (hρ : Measurable ρ) (hρ0 : ∀ x, 0 < ρ x)
    {g : ℝ → ℝ≥0∞} (hg : Measurable g)
    (h : IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 2
      fun z => (ρ (z 0) : ℝ≥0∞) * ρ (z 1) * g ‖z 1 - z 0‖)
    (r : ℝ) :
    kFunction P N ρ r =
      d * volume (ball (0 : E d) 1) * ∫⁻ t in Ioc 0 r, ENNReal.ofReal (t ^ (d - 1)) * g t := by
  sorry

/-- 2.3. **Poisson processes**: a Poisson process with a positive measurable intensity function
`ρ` is second-order intensity-reweighted stationary with `𝒦 = Lebesgue`, so `K(r) = ω_d r^d`
and, for `d ≥ 1`, `L(r) = max r 0`. -/
theorem isReweightedStationary_of_isPoissonPointProcess {d : ℕ}
    {N : Ω → PointMeasure (E d)} {ρ : E d → ℝ≥0} (hρ : Measurable ρ) (hρ0 : ∀ x, 0 < ρ x)
    (h : IsPoissonPointProcess P N (volume.withDensity fun x => (ρ x : ℝ≥0∞))) :
    IsReweightedStationary P N volume ρ ∧
      (∀ A, MeasurableSet A → 0 < volume A → volume A < ∞ → ∀ B, MeasurableSet B →
        reducedSecondMoment P N volume ρ A B = volume B) ∧
      (∀ r, kFunction P N ρ r = volume (closedBall (0 : E d) r)) ∧
      (1 ≤ d → ∀ r, lFunction P N ρ r = ENNReal.ofReal r) := by
  sorry

/-- 2.5. Ripley's `K`-function of the planar **Thomas process**,
`K(r) = π r² + (1 - exp(-r²/(4σ²)))/κ`. -/
def thomasK (κ σ r : ℝ) : ℝ :=
  Real.pi * r ^ 2 + (1 - Real.exp (-r ^ 2 / (4 * σ ^ 2))) / κ

/-- 2.5. **The `K`-function of the Thomas process**: a planar point process with the second
product density of the Thomas process with parameters `κ, α > 0` and `σ`
(SpatialCoxAndClusterProcesses §5.3 at `d = 2`) has `K = thomasK κ σ` on `[0, ∞)`, read off with
the intensity `ακ`. -/
theorem kFunction_thomas {N : Ω → PointMeasure (E 2)} (hN : Measurable N) {κ α : ℝ≥0}
    (hκ : 0 < κ) (hα : 0 < α) {σ : ℝ}
    (h : IsProductDensity P (fun ω => (N ω : Measure (E 2))) volume 2
      fun x => ENNReal.ofReal (((α : ℝ) * κ) ^ 2 *
      (1 + Real.exp (-‖x 0 - x 1‖ ^ 2 / (4 * σ ^ 2)) /
        ((κ : ℝ) * (4 * Real.pi * σ ^ 2) ^ (((2 : ℕ) : ℝ) / 2))))) {r : ℝ} (hr : 0 ≤ r) :
    kFunction P N (fun _ => α * κ) r = ENNReal.ofReal (thomasK κ σ r) := by
  sorry

/-- 2.5. **Identifiability of the Thomas `K`-function**: on any interval `[t₀, t₁]` with
`t₀ < t₁`, `thomasK κ σ` determines `κ > 0` and `σ² > 0`. -/
theorem thomasK_injOn {κ κ' σ σ' t₀ t₁ : ℝ} (hκ : 0 < κ) (hκ' : 0 < κ') (hσ : 0 < σ)
    (hσ' : 0 < σ') (ht : t₀ < t₁) (heq : ∀ r ∈ Icc t₀ t₁, thomasK κ σ r = thomasK κ' σ' r) :
    κ = κ' ∧ σ ^ 2 = σ' ^ 2 := by
  sorry

end Layer2

/-! ## Layer 3: the empty-space, nearest-neighbour and `J`-functions -/

section Layer3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {d : ℕ}

/-- 3.1. The **empty-space function** `F(r) = P(N(B(0, r)) ≠ 0)`, with the closed ball. -/
def emptySpaceFunction (P : Measure Ω) (N : Ω → PointMeasure (E d)) (r : ℝ) : ℝ :=
  (P {ω | (N ω).count (closedBall 0 r) ≠ 0}).toReal

/-- 3.1. The **nearest-neighbour function** in Campbell form:
`G(r) = 𝔼 ∑_{x ∈ N ∩ [0,1)^d} 1[N(B(x, r)) ≥ 2] / 𝔼 N([0,1)^d)`, the proportion of the points
in the unit cube with a further occurrence within distance `r`. -/
def nearestNeighbourFunction (P : Measure Ω) (N : Ω → PointMeasure (E d)) (r : ℝ) : ℝ :=
  ((∫⁻ ω, ∫⁻ x in unitCube d, {x | 2 ≤ (N ω).count (closedBall x r)}.indicator 1 x
      ∂(N ω : Measure (E d)) ∂P) /
    intensity P (fun ω => (N ω : Measure (E d))) (unitCube d)).toReal

/-- 3.1. The **`J`-function** `J(r) = (1 - G(r))/(1 - F(r))`, used where `F(r) < 1`. -/
def jFunction (P : Measure Ω) (N : Ω → PointMeasure (E d)) (r : ℝ) : ℝ :=
  (1 - nearestNeighbourFunction P N r) / (1 - emptySpaceFunction P N r)

/-- 3.2. **Nearest neighbours of a Poisson process**: `G = F` and `J ≡ 1`. At `λ = 0` both `G`
and `F` vanish, `G` by the convention `0/0 = 0` of `ℝ≥0∞`. -/
theorem nearestNeighbourFunction_of_isPoissonPointProcess
    {N : Ω → PointMeasure (E d)} {lam : ℝ≥0}
    (h : IsPoissonPointProcess P N ((lam : ℝ≥0∞) • volume)) :
    (∀ r, nearestNeighbourFunction P N r = emptySpaceFunction P N r) ∧
      ∀ r, jFunction P N r = 1 := by
  sorry

end Layer3

/-! ## Layer 4: estimators on a window -/

section Layer4

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {d : ℕ}

/-! ### 4.1 The intensity -/

/-- 4.1. The **intensity estimator** `λ̂ = N(W)/|W|`. -/
def intensityEstimator (W : Set (E d)) (ξ : PointMeasure (E d)) : ℝ :=
  ((ξ.count W).toNat : ℝ) / (volume W).toReal

/-- 4.1. **Mean and variance of the intensity estimator**: for constant intensity `λ`, a window
`W` of finite positive volume and second product density `λ² g`, with `g ≥ 0` integrable on
`W × W`, `λ̂` is unbiased and `Var λ̂ = λ/|W| + λ²/|W|² ∫∫_{W×W} (g - 1)`. -/
theorem intensityEstimator_mean_variance [IsProbabilityMeasure P] {N : Ω → PointMeasure (E d)}
    (hN : Measurable N) {lam : ℝ} (hlam : 0 ≤ lam)
    (hint : intensity P (fun ω => (N ω : Measure (E d))) = ENNReal.ofReal lam • volume)
    {g : E d → E d → ℝ} (hg0 : ∀ x y, 0 ≤ g x y)
    (h₂ : IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 2
      fun z => ENNReal.ofReal (lam ^ 2 * g (z 0) (z 1)))
    {W : Set (E d)} (hW : MeasurableSet W) (hW0 : 0 < volume W) (hWf : volume W < ∞)
    (hg : IntegrableOn (fun z : E d × E d => g z.1 z.2) (W ×ˢ W)) :
    ∫ ω, intensityEstimator W (N ω) ∂P = lam ∧
      Var[fun ω => intensityEstimator W (N ω); P] =
        lam / (volume W).toReal +
          lam ^ 2 / (volume W).toReal ^ 2 * ∫ z in W ×ˢ W, (g z.1 z.2 - 1) := by
  sorry

/-- 4.1. The **edge-corrected kernel estimator** of the intensity function,
`ρ̂(x) = ∑_{y ∈ ν ∩ W} k(x - y)/c_W(y)` with `c_W(y) = ∫_W k(z - y) dz`. -/
def kernelIntensityEstimator (W : Set (E d)) (k : E d → ℝ≥0∞) (ν : Measure (E d)) (x : E d) :
    ℝ≥0∞ :=
  ∫⁻ y in W, k (x - y) / (∫⁻ z in W, k (z - y)) ∂ν

/-- 4.1. **The kernel estimator is unbiased on the window**: `𝔼 ∫_W ρ̂ = ∫_W ρ` when the edge
correction `c_W(y)` is positive and finite on `W`. -/
theorem lintegral_kernelIntensityEstimator {N : Ω → PointMeasure (E d)} (hN : Measurable N)
    {ρ : E d → ℝ≥0∞} (hint : intensity P (fun ω => (N ω : Measure (E d))) = volume.withDensity ρ)
    {W : Set (E d)} (hW : MeasurableSet W) {k : E d → ℝ≥0∞} (hk : Measurable k)
    (hc : ∀ y ∈ W, 0 < ∫⁻ z in W, k (z - y) ∧ ∫⁻ z in W, k (z - y) < ∞) :
    ∫⁻ ω, (∫⁻ x in W, kernelIntensityEstimator W k (N ω : Measure (E d)) x) ∂P =
      ∫⁻ x in W, ρ x := by
  sorry

/-! ### 4.2 The translation-corrected estimator -/

section Translation

variable {G : Type*} [MetricSpace G] [PolishSpace G] [LocallyCompactSpace G] [MeasurableSpace G]
  [BorelSpace G] [AddCommGroup G] [IsTopologicalAddGroup G]

/-- 4.2. The **translation edge correction** `1/|W ∩ (W + h)|`, read as `0` where the overlap
vanishes. -/
def translationWeight (W : Set G) (μ : Measure G) (h : G) : ℝ≥0∞ :=
  if μ (W ∩ (· + h) '' W) = 0 then 0 else (μ (W ∩ (· + h) '' W))⁻¹

/-- 4.2. The **translation-corrected estimator**
`𝒦̂(B) = ∑^{≠}_{x, y ∈ ν ∩ W} 1[y - x ∈ B] / (ρ(x) ρ(y) |W ∩ (W + y - x)|)`. -/
def translationEstimator (W : Set G) (μ : Measure G) (ρ : G → ℝ≥0) (B : Set G)
    (ν : Measure G) : ℝ≥0∞ :=
  pairSum ν fun x y => W.indicator 1 x * W.indicator 1 y * B.indicator 1 (y - x) *
    pairWeight ρ x y * translationWeight W μ (y - x)

/-- 4.2. **Unbiasedness of the translation-corrected estimator**: for a second-order
intensity-reweighted stationary process and a window `W` of finite measure with
`|W ∩ (W + h)| > 0` for every `h ∈ B`, `𝔼 𝒦̂(B) = 𝒦(B)`. -/
theorem lintegral_translationEstimator {μ : Measure G} [SigmaFinite μ] [μ.IsAddLeftInvariant]
    {N : Ω → PointMeasure G} (hN : Measurable N) {ρ : G → ℝ≥0} (hρ : Measurable ρ)
    (hrs : IsReweightedStationary P N μ ρ) {W B : Set G} (hW : MeasurableSet W) (hWf : μ W < ∞)
    (hB : MeasurableSet B) (hWB : ∀ h ∈ B, 0 < μ (W ∩ (· + h) '' W)) {A : Set G}
    (hA : MeasurableSet A) (hA0 : 0 < μ A) (hAf : μ A < ∞) :
    ∫⁻ ω, translationEstimator W μ ρ B (N ω : Measure G) ∂P = reducedSecondMoment P N μ ρ A B := by
  sorry

end Translation

/-! ### 4.4 Ripley's isotropic correction -/

/-- 4.4. The fraction of the circle of radius `r` about `x` that lies in `W ⊆ ℝ²`. -/
def circleFraction (W : Set (E 2)) (x : E 2) (r : ℝ) : ℝ≥0∞ :=
  volume {θ ∈ Ico 0 (2 * Real.pi) |
      x + WithLp.toLp 2 ![r * Real.cos θ, r * Real.sin θ] ∈ W} / ENNReal.ofReal (2 * Real.pi)

/-- 4.4. **Ripley's weight**, the reciprocal of the circle fraction at radius `‖y - x‖`, read as
`0` where the fraction vanishes. -/
def ripleyWeight (W : Set (E 2)) (x y : E 2) : ℝ≥0∞ :=
  if circleFraction W x (dist x y) = 0 then 0 else (circleFraction W x (dist x y))⁻¹

/-- 4.4. Ripley's weighted pair count `∑^{≠}_{x, y ∈ ν ∩ W, 0 < ‖y - x‖ < t} k(x, y)`. -/
def ripleyPairSum (W : Set (E 2)) (t : ℝ) (ν : Measure (E 2)) : ℝ≥0∞ :=
  pairSum ν fun x y => W.indicator 1 x * W.indicator 1 y *
    {y | 0 < dist x y ∧ dist x y < t}.indicator 1 y * ripleyWeight W x y

/-- 4.4. **Ripley's ratio estimator** `K̂(t) = |W| ν(W)⁻² ∑ k(x, y)`. -/
def ripleyEstimator (W : Set (E 2)) (t : ℝ) (ν : Measure (E 2)) : ℝ≥0∞ :=
  volume W / ν W ^ 2 * ripleyPairSum W t ν

/-- 4.4. **Unbiasedness of Ripley's estimator of `λ² K`**: for a planar process with constant
reweighting `λ > 0`, reweighted stationary with a rotation-invariant `𝒦`, and `t` such that every
circle of radius `r ∈ (0, t)` about a point of `W` meets `W` in positive length,
`𝔼 ∑ k(x, y) = λ² |W| 𝒦(B(0, t) ∖ {0})`. -/
theorem lintegral_ripleyPairSum {N : Ω → PointMeasure (E 2)} (hN : Measurable N) {lam : ℝ≥0}
    (hlam : 0 < lam) (hrs : IsReweightedStationary P N volume fun _ => lam)
    (hiso : ∀ (R : E 2 ≃ₗᵢ[ℝ] E 2) (B : Set (E 2)), MeasurableSet B →
      reducedSecondMoment P N volume (fun _ => lam) (unitCube 2) (R '' B) =
        reducedSecondMoment P N volume (fun _ => lam) (unitCube 2) B)
    {W : Set (E 2)} (hW : MeasurableSet W) (hW0 : 0 < volume W) (hWf : volume W < ∞)
    {t : ℝ} (ht : 0 < t) (hcorr : ∀ x ∈ W, ∀ r ∈ Ioo 0 t, 0 < circleFraction W x r) :
    ∫⁻ ω, ripleyPairSum W t (N ω : Measure (E 2)) ∂P =
      (lam : ℝ≥0∞) ^ 2 * volume W *
        reducedSecondMoment P N volume (fun _ => lam) (unitCube 2) (ball 0 t \ {0}) := by
  sorry

/-- 4.4. **Ripley's conditional mean**: for `n` independent uniform points in `W ⊆ ℝ²` and `t`
as in `lintegral_ripleyPairSum`, the mean of Ripley's ratio estimator is `π t² (n - 1)/n`. At
`n = 0` both sides are `0`. -/
theorem lintegral_ripleyEstimator_uniform {W : Set (E 2)} (hW : MeasurableSet W)
    (hW0 : 0 < volume W) (hWf : volume W < ∞) {t : ℝ} (ht : 0 < t)
    (hcorr : ∀ x ∈ W, ∀ r ∈ Ioo 0 t, 0 < circleFraction W x r) (n : ℕ) :
    ∫⁻ u, ripleyEstimator W t (∑ i, Measure.dirac (u i))
        ∂(Measure.pi fun _ : Fin n => (volume W)⁻¹ • volume.restrict W) =
      ENNReal.ofReal (Real.pi * t ^ 2 * ((n : ℝ) - 1) / n) := by
  sorry

/-- 4.4. The closed unit square `[0, 1]²`. -/
def unitSquare : Set (E 2) := {x | ∀ i, x i ∈ Icc (0 : ℝ) 1}

/-- 4.4. **Ripley's threshold for the unit square is `√2/2`**: circles of radius
`r ∈ (0, √2/2)` about points of the square meet it in positive length, and every circle of radius
`r > √2/2` about its centre misses it. -/
theorem circleFraction_unitSquare :
    (∀ x ∈ unitSquare, ∀ r ∈ Ioo 0 (Real.sqrt 2 / 2), 0 < circleFraction unitSquare x r) ∧
      ∀ r, Real.sqrt 2 / 2 < r →
        circleFraction unitSquare (WithLp.toLp 2 ![1 / 2, 1 / 2]) r = 0 := by
  sorry

/-! ### 4.5 Consistency -/

/-- 4.5. The **ratio translation-corrected estimator** of `K(r)`,
`K̂(r) = (|W|/N(W))² ∑^{≠}_{x, y ∈ ν ∩ W} 1[‖y - x‖ ≤ r]/|W ∩ (W + y - x)|`. -/
def ratioTranslationK (W : Set (E d)) (ν : Measure (E d)) (r : ℝ) : ℝ≥0∞ :=
  (volume W / ν W) ^ 2 * translationEstimator W volume (fun _ => 1) (closedBall 0 r) ν

/-- 4.5. **Consistency of the ratio translation-corrected estimator** (Heinrich), reduced to
spatial ergodic limits: let `W₀` be compact and convex with `0` in its interior. If along the
dilates `a n • W₀` of every increasing sequence `a n → ∞` the counts per unit volume tend to
`λ > 0` and the uncorrected pair counts per unit volume tend to `λ² 𝒦` on closed and open balls,
almost surely, then along such dilates the estimator converges to `K` almost surely, uniformly on
`[0, r₀]` whenever `K(r₀) < ∞`. -/
theorem ae_tendstoUniformlyOn_ratioTranslationK {N : Ω → PointMeasure (E d)} {lam : ℝ≥0}
    (hlam : 0 < lam) {r₀ : ℝ} (hK : kFunction P N (fun _ => lam) r₀ < ∞) {W₀ : Set (E d)}
    (hW₀ : IsCompact W₀) (hW₀c : Convex ℝ W₀) (hW₀i : (0 : E d) ∈ interior W₀)
    (herg : ∀ a : ℕ → ℝ, Monotone a → Tendsto a atTop atTop → ∀ r, ∀ᵐ ω ∂P,
      Tendsto (fun n => (N ω : Measure (E d)) (a n • W₀) / volume (a n • W₀)) atTop (𝓝 lam) ∧
      Tendsto (fun n => pairSum (N ω : Measure (E d))
          (fun x y => (a n • W₀).indicator 1 x * (closedBall 0 r).indicator 1 (y - x)) /
            volume (a n • W₀)) atTop
        (𝓝 ((lam : ℝ≥0∞) ^ 2 * kFunction P N (fun _ => lam) r)) ∧
      Tendsto (fun n => pairSum (N ω : Measure (E d))
          (fun x y => (a n • W₀).indicator 1 x * (ball 0 r).indicator 1 (y - x)) /
            volume (a n • W₀)) atTop
        (𝓝 ((lam : ℝ≥0∞) ^ 2 *
          reducedSecondMoment P N volume (fun _ => lam) (unitCube d) (ball 0 r))))
    {a : ℕ → ℝ} (ha : Monotone a) (hatop : Tendsto a atTop atTop) :
    ∀ᵐ ω ∂P, TendstoUniformlyOn
      (fun n r => (ratioTranslationK (a n • W₀) (N ω : Measure (E d)) r).toReal)
      (fun r => (kFunction P N (fun _ => lam) r).toReal) atTop (Icc 0 r₀) := by
  sorry

/-- 4.5. **The ergodic case of the consistency theorem**: for `d ≥ 1`, a point process on `E d`
under a probability measure whose law is ergodic under translations (which includes
stationarity), with intensity `λ > 0` on the unit cube and `K(r₀) < ∞`, has, along the dilates
`a n • W₀` of every increasing sequence `a n → ∞`, a ratio estimator converging to `K` almost
surely, uniformly on `[0, r₀]`. -/
theorem ae_tendstoUniformlyOn_ratioTranslationK_of_ergodic [IsProbabilityMeasure P] (hd : 1 ≤ d)
    {N : Ω → PointMeasure (E d)} (hN : Measurable N)
    (herg : ErgodicVAdd (E d) (PointMeasure (E d)) (P.map N)) {lam : ℝ≥0} (hlam : 0 < lam)
    (hint : intensityDensity P (fun ω => (N ω : LocallyFiniteMeasure (E d))) (unitCube d) = lam)
    {r₀ : ℝ} (hK : kFunction P N (fun _ => lam) r₀ < ∞) {W₀ : Set (E d)}
    (hW₀ : IsCompact W₀) (hW₀c : Convex ℝ W₀) (hW₀i : (0 : E d) ∈ interior W₀)
    {a : ℕ → ℝ} (ha : Monotone a) (hatop : Tendsto a atTop atTop) :
    ∀ᵐ ω ∂P, TendstoUniformlyOn
      (fun n r => (ratioTranslationK (a n • W₀) (N ω : Measure (E d)) r).toReal)
      (fun r => (kFunction P N (fun _ => lam) r).toReal) atTop (Icc 0 r₀) := by
  sorry

end Layer4

/-! ## Layer 5: mark-weighted `K`-functions -/

section Layer5

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {d : ℕ} {M : Type*} [MeasurableSpace M]

/-- 5.1. The **typical mark distribution** `ζ(L) = 𝔼 N([0,1)^d × L)/𝔼 N([0,1)^d × M)`. -/
def typicalMarkLaw (P : Measure Ω) (N : Ω → Measure (E d × M)) : Measure M :=
  (intensity P N (unitCube d ×ˢ univ))⁻¹ •
    ((intensity P N).restrict (unitCube d ×ˢ univ)).map Prod.snd

/-- 5.1. The **mean weight of two independent marks** `c_w = ∫∫ w(m, n) ζ(dm) ζ(dn)`. -/
def markPairMean (ζ : Measure M) (w : M → M → ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ m, ∫⁻ n, w m n ∂ζ ∂ζ

/-- 5.1. The **mark-weighted `K`-function** `K_w(r) = (λ² c_w)⁻¹ ∫_{B(0, r)} b_w`, from the
density `b_w` of the `w`-weighted second factorial measure. -/
def markWeightedK (lam : ℝ≥0) (cw : ℝ≥0∞) (bw : E d → ℝ≥0∞) (r : ℝ) : ℝ≥0∞ :=
  ((lam : ℝ≥0∞) ^ 2 * cw)⁻¹ * ∫⁻ h in closedBall 0 r, bw h

/-- 5.3. The **translation-corrected mark-weighted pair sum**
`∑^{≠}_{x, y ∈ ν ∩ W} w(m_x, m_y) 1[‖y - x‖ ≤ r]/|W ∩ (W + y - x)|`. -/
def markTranslationEstimator (W : Set (E d)) (w : M → M → ℝ≥0∞) (r : ℝ)
    (ν : Measure (E d × M)) : ℝ≥0∞ :=
  pairSum ν fun p q => W.indicator 1 p.1 * W.indicator 1 q.1 *
    (closedBall 0 r).indicator 1 (q.1 - p.1) * w p.2 q.2 * translationWeight W volume (q.1 - p.1)

/-- 5.3. **Unbiasedness of the mark-weighted translation estimator**: if the `w`-weighted second
factorial measure has the translation-invariant density `b_w(y - x)`, `W` has finite volume and
`|W ∩ (W + h)| > 0` for almost every `h ∈ B(0, r)`, then the estimator has mean
`λ² c_w K_w(r)`, with `λ > 0` the ground intensity on the unit cube and `c_w ∈ (0, ∞)` the mean
weight of two independent marks from the typical mark law. -/
theorem lintegral_markTranslationEstimator {N : Ω → Measure (E d × M)} (hN : Measurable N)
    {w : M → M → ℝ≥0∞} (hw : Measurable (uncurry w)) {bw : E d → ℝ≥0∞} (hbw : Measurable bw)
    (hdens : ∀ f : E d → E d → ℝ≥0∞, Measurable (uncurry f) →
      ∫⁻ ω, pairSum (N ω) (fun p q => f p.1 q.1 * w p.2 q.2) ∂P =
        ∫⁻ x, ∫⁻ y, f x y * bw (y - x))
    {lam : ℝ≥0} (hlam0 : 0 < lam) (hlam : intensity P N (unitCube d ×ˢ univ) = lam)
    (hcw0 : 0 < markPairMean (typicalMarkLaw P N) w)
    (hcw : markPairMean (typicalMarkLaw P N) w < ∞)
    {W : Set (E d)} (hW : MeasurableSet W) (hWf : volume W < ∞) {r : ℝ}
    (hWr : ∀ᵐ h ∂(volume.restrict (closedBall (0 : E d) r)), 0 < volume (W ∩ (· + h) '' W)) :
    ∫⁻ ω, markTranslationEstimator W w r (N ω) ∂P =
      (lam : ℝ≥0∞) ^ 2 * markPairMean (typicalMarkLaw P N) w *
        markWeightedK lam (markPairMean (typicalMarkLaw P N) w) bw r := by
  sorry

end Layer5

/-! ## Layer 6: space–time `K`-functions -/

section Layer6

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 6.1. The **space–time `K`-function** `K(r, v) = 𝒦(B(0, r) × (0, v])` on `ℝ² × ℝ`, read off
with the unit cube `[0,1)² × [0,1)` as `A`. -/
def spaceTimeK (P : Measure Ω) (N : Ω → PointMeasure (E 2 × ℝ)) (ρ : E 2 × ℝ → ℝ≥0)
    (r v : ℝ) : ℝ≥0∞ :=
  reducedSecondMoment P N volume ρ (unitCube 2 ×ˢ Ico 0 1) (closedBall 0 r ×ˢ Ioc 0 v)

/-- 6.2. **The space–time `K`-function of a reweighted Cox process**: a Cox process on
`ℝ² × ℝ` directed by `ρ(x, t) R(x, t)`, with `ρ > 0` measurable and `R ≥ 0` second-order
stationary with mean `1` and covariance `C(‖h‖, u)`, is reweighted stationary and
`K(r, v) = π r² v + 2π ∫₀^v ∫₀^r C(s, u) s ds du`. -/
theorem spaceTimeK_of_isCoxOnWindows [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E 2 × ℝ)} {N : Ω → PointMeasure (E 2 × ℝ)}
    (h : IsCoxOnWindows P Λ N) {ρ : E 2 × ℝ → ℝ≥0} (hρ : Measurable ρ) (hρ0 : ∀ x, 0 < ρ x)
    {R : E 2 × ℝ → Ω → ℝ} (hRm : Measurable (uncurry R)) (hR0 : ∀ x ω, 0 ≤ R x ω)
    (hR : IsSecondOrderStationary R P) (hR1 : ∀ x, P[R x] = 1)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E 2 × ℝ)) =
      volume.withDensity fun x => (ρ x : ℝ≥0∞) * ENNReal.ofReal (R x ω))
    {C : ℝ → ℝ → ℝ} (hC : Measurable (uncurry C))
    (hCiso : ∀ (h : E 2) (u : ℝ), stationaryCov R P (h, u) = C ‖h‖ u) :
    IsReweightedStationary P N volume ρ ∧
      ∀ r v, 0 ≤ r → 0 ≤ v →
        spaceTimeK P N ρ r v = ENNReal.ofReal (Real.pi * r ^ 2 * v +
          2 * Real.pi * ∫ u in (0 : ℝ)..v, ∫ s in (0 : ℝ)..r, C s u * s) := by
  sorry

end Layer6

/-! ## Layer 7: minimum contrast estimation -/

section Layer7

variable {Θ : Type*}

/-- 7.1. The **contrast** `D(θ) = ∫_{t₀}^{t₁} (Ŝ(r)^c - S(r; θ)^c)² dr` between a summary function
estimate `Ŝ` and a parametric family `S`. -/
def contrast (Ŝ : ℝ → ℝ) (S : Θ → ℝ → ℝ) (c t₀ t₁ : ℝ) (θ : Θ) : ℝ :=
  ∫ r in t₀..t₁, (Ŝ r ^ c - S θ r ^ c) ^ 2

/-- 7.1. **Existence of a minimum contrast estimate** on a nonempty compact parameter space, for
a family jointly continuous on `Θ × [t₀, t₁]`, a power `c > 0` and a bounded measurable
estimate. -/
theorem exists_isMinOn_contrast [TopologicalSpace Θ] [CompactSpace Θ] [Nonempty Θ]
    {S : Θ → ℝ → ℝ} {c t₀ t₁ : ℝ} (ht : t₀ ≤ t₁) (hc : 0 < c)
    (hS : ContinuousOn (uncurry S) (univ ×ˢ Icc t₀ t₁)) {Ŝ : ℝ → ℝ} (hŜm : Measurable Ŝ)
    (hŜb : ∃ B, ∀ r ∈ Icc t₀ t₁, |Ŝ r| ≤ B) :
    ∃ θ, IsMinOn (contrast Ŝ S c t₀ t₁) univ θ := by
  sorry

/-- 7.2. **Consistency of minimum contrast estimates**: on a compact metric parameter space, for
a family that is jointly continuous and nonnegative on `Θ × [t₀, t₁]` and identifiable on
`[t₀, t₁]`, every sequence of minimisers of the contrasts of measurable estimates converging
uniformly on `[t₀, t₁]` to `S(·; θ₀)` converges to `θ₀`. -/
theorem tendsto_minimumContrast [MetricSpace Θ] [CompactSpace Θ] {S : Θ → ℝ → ℝ}
    {c t₀ t₁ : ℝ} (ht : t₀ < t₁) (hc : 0 < c)
    (hS : ContinuousOn (uncurry S) (univ ×ˢ Icc t₀ t₁)) (hS0 : ∀ θ, ∀ r ∈ Icc t₀ t₁, 0 ≤ S θ r)
    {θ₀ : Θ} (hident : ∀ θ, (∀ r ∈ Icc t₀ t₁, S θ r = S θ₀ r) → θ = θ₀) {Ŝ : ℕ → ℝ → ℝ}
    (hŜm : ∀ n, Measurable (Ŝ n)) (hunif : TendstoUniformlyOn Ŝ (S θ₀) atTop (Icc t₀ t₁))
    {θhat : ℕ → Θ}
    (hmin : ∀ n θ, contrast (Ŝ n) S c t₀ t₁ (θhat n) ≤ contrast (Ŝ n) S c t₀ t₁ θ) :
    Tendsto θhat atTop (𝓝 θ₀) := by
  sorry

end Layer7

-- Library declarations that the README names in code font as proof-route tools; each is pinned
-- here so that a rename at a later pin fails in this file.

#check @MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd
#check @MeasureTheory.integral_fun_norm_addHaar
#check @EuclideanSpace.volume_closedBall
#check @IsCompact.exists_isMinOn
#check @ProbabilityTheory.variance
#check @ErgodicVAdd

end TauCetiRoadmap.SpatialPointPatternStatistics
