module

public import Mathlib
public import TauCeti.Probability.Distributions.Gaussian.MixedMoments

/-!
# Spatial Cox and cluster processes: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). Point processes and random measures use the carriers of
SpatialPointProcessFoundations: a point process is a measurable map `N : Ω → PointMeasure S` and
a directing random measure a measurable map `Λ : Ω → LocallyFiniteMeasure S`, on a locally
compact Polish space `S`. A bounded window is a measurable set with compact closure.
`IsCoxOnWindows P Λ N` says that, jointly with the director, the counts of `N` on pairwise
disjoint bounded windows are independent Poisson variables with means `Λ(Aᵢ)`; it is the Cox
property of this roadmap, and `isCoxOnWindows_iff_map_eq_compProd` identifies it with the
joint-law form `P.map (Λ, N) = P.map Λ ⊗ₘ κ` for the Poisson kernel `κ` of
`exists_poissonPointKernel`. Product densities are those of SpatialPointProcessFoundations §4.2
(`IsProductDensity`: the factorial moment measure is `ρ · μⁿ`), and stationarity is that of its
§7.1 (`IsStationary`: the law is invariant under translation). `IsPoissonClusterProcess P N Λ K`
says that `N` superposes the clusters of a Poisson random measure on centres and clusters with
intensity `Λ ⊗ K`. Moments and densities are in `ℝ≥0∞` and integrals of nonnegative quantities
are lower Lebesgue integrals, so no statement depends on a junk value; a Bochner integral, a
variance or a covariance appears only where a hypothesis makes the integrand integrable (a
Gaussian, second-order or `{0, 1}`-valued field, or `MemLp` in 1.3).

Local copies. `IsIntegerValued`, `laplaceFunctional`, `IsPoissonRandomMeasure` and `expNeg` are
verbatim copies of the definitions of SpatialPointProcessFoundations §§1.1, 2.2, 5.1 and 5.2,
which copies them, with their bodies, from the Tau Ceti library at commit `d395922`; the pinned
Tau Ceti does not contain them. `LocallyFiniteMeasure`, `PointMeasure` with its coercions,
`PointMeasure.toLocallyFinite`, the vague topology and Borel structures, `PointMeasure.count`,
`intensity`, `factorialMeasure`, `factorialMomentMeasure`, `IsProductDensity`,
`IsPoissonPointProcess`, `E`, the translation actions with their supporting lemma and
`IsStationary` are verbatim copies from the same roadmap, §§1.1, 1.2, 2.1, 4.1, 4.2, 5.1 and 7.1.
`IsSecondOrderField`, `IsStrictlyStationary`, `IsSecondOrderStationary` and `stationaryCov` are
verbatim copies from SecondOrderRandomFields §§1.1 and 1.3. Each carries a docstring naming its
owner and section. All copies sit in this roadmap's namespace.

Bold headlines of the README not stated here, each for the reason given: the criterion for mixing of
point processes (1.5), the Lean-named criterion for random measures applied through
`PointMeasure.toLocallyFinite`; the pair correlation of a thinned process and the random-field
thinning of a Cox process (1.4), compositions of the thinning results of
SpatialPointProcessFoundations §6.3 with 1.2, whose markings are not copied; the Palm distributions
of a Cox process (1.5) and of a log-Gaussian Cox process (3.4), whose statement mixes the Poisson
kernel, defined on locally finite measures, over a Palm kernel of `Λ` into all of `Measure S`
(SpatialPointProcessFoundations §3.2), so needs a choice of extension of the kernel off the locally
finite measures that is better left to the implementation; the reweighting by a deterministic
function (2.1) and the pair correlation of a mixed Poisson process (2.4), one-line cases of
`isProductDensity_of_isCoxOnWindows`; the existence of log-Gaussian Cox processes (3.1), a
composition of `exists_isCoxOnWindows` with the measurability of the directing measure; the lower
bound for isotropic log-Gaussian pair correlations (3.2), the simplex bound of
SecondOrderRandomFields §3.2 composed with the monotone `Real.exp`; the bound `g ≥ 1` for shot-noise
Cox processes where `0 < ρ(x)ρ(y) < ∞` (4.2) and the Matérn cluster pair correlation for `ακ > 0`
(5.4), corollaries of the Lean-named product densities; the Neyman–Scott process as a Poisson
cluster process and the general Neyman–Scott pair correlation (5.2), corollaries of the Lean-named
cluster statements.

The one Tau Ceti import serves the `#check` of
`ProbabilityTheory.HasLaw.integral_mul_mul_mul_sub_multivariateGaussian`, the Isserlis step of 2.2
(StandardDistributions §5.3).

Two declarations are proved here: the copied supporting lemma `map_sub_add_eq_map_map_sub`, and
`logGaussianCox_parameters_injective`, a Check of 3.2 on the parametrisation rather than a target,
whose proof is four lines.

The implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology Function
open scoped ENNReal NNReal CompactlySupported

attribute [local instance] Classical.propDecidable

namespace TauCetiRoadmap.SpatialCoxAndClusterProcesses

/-! ## Local copies of SpatialPointProcessFoundations -/

section TauCetiCopies

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §5.2 (there a copy of `expNeg` of the Tau Ceti
library at commit `d395922`): the negative exponential, with value zero at infinity. -/
def expNeg (x : ℝ≥0∞) : ℝ≥0 := (EReal.exp (-x.toEReal)).toNNReal

/-- Local copy of SpatialPointProcessFoundations §1.1 (there a copy of
`MeasureTheory.Measure.IsIntegerValued` of the Tau Ceti library at commit `d395922`): a measure
is integer-valued if every measurable set of finite mass has natural-number mass. Sets of
infinite mass are allowed, and multiplicities need not be at most one. -/
def IsIntegerValued (μ : Measure X) : Prop :=
  ∀ ⦃A : Set X⦄, MeasurableSet A → μ A < ∞ → ∃ n : ℕ, μ A = n

/-- Local copy of SpatialPointProcessFoundations §2.2 (there a copy of
`MeasureTheory.Measure.laplaceFunctional` of the Tau Ceti library at commit `d395922`): the
Laplace functional of a random measure, with `exp (-∞) = 0`. -/
def laplaceFunctional (P : Measure Ω) (N : Ω → Measure X) (f : X → ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ ω, (expNeg (∫⁻ x, f x ∂N ω) : ℝ≥0∞) ∂P

/-- Local copy of SpatialPointProcessFoundations §5.1 (there a copy of
`TauCeti.Probability.IsPoissonRandomMeasure` of the Tau Ceti library at commit `d395922`): a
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

/-! ## Local copies of the carriers of SpatialPointProcessFoundations -/

/-- Local copy of SpatialPointProcessFoundations §1.1: locally finite measures, finite on compact
sets. -/
def LocallyFiniteMeasure (S : Type*) [TopologicalSpace S] [MeasurableSpace S] :=
  {μ : Measure S // IsFiniteMeasureOnCompacts μ}

/-- Local copy of SpatialPointProcessFoundations §1.1: point measures, the locally finite
integer-valued measures. Multiplicities are allowed. -/
def PointMeasure (S : Type*) [TopologicalSpace S] [MeasurableSpace S] :=
  {μ : Measure S // IsFiniteMeasureOnCompacts μ ∧ IsIntegerValued μ}

section Configuration

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- Local copy of SpatialPointProcessFoundations §1.1. -/
instance : CoeOut (LocallyFiniteMeasure S) (Measure S) := ⟨Subtype.val⟩
/-- Local copy of SpatialPointProcessFoundations §1.1. -/
instance : CoeOut (PointMeasure S) (Measure S) := ⟨Subtype.val⟩

/-- Supporting instance: a locally finite measure is finite on compact sets. -/
instance (μ : LocallyFiniteMeasure S) : IsFiniteMeasureOnCompacts (μ : Measure S) := μ.2
/-- Supporting instance: a point measure is finite on compact sets. -/
instance (ξ : PointMeasure S) : IsFiniteMeasureOnCompacts (ξ : Measure S) := ξ.2.1

/-- Local copy of SpatialPointProcessFoundations §1.1: a point measure as a locally finite
measure. -/
def PointMeasure.toLocallyFinite (ξ : PointMeasure S) : LocallyFiniteMeasure S := ⟨ξ.1, ξ.2.1⟩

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

end Configuration

section Laws

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §2.1: the intensity measure of a random measure,
`B ↦ 𝔼 N(B)`, as a mixture. -/
def intensity (P : Measure Ω) (N : Ω → Measure X) : Measure X :=
  P.bind N

/-- Local copy of SpatialPointProcessFoundations §4.1: the factorial powers of a measure, by the
Last–Penrose recursion, starting from the point mass on the empty tuple. -/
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
(correlation function) of `N` with respect to `μ`, that is, the `n`th factorial moment measure is
`ρ · μⁿ`. -/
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

/-- Local copy of SpatialPointProcessFoundations §7.1: the translation action on locally finite
measures, `(x +ᵥ μ) B = μ (B + x)`. -/
instance : AddAction G (LocallyFiniteMeasure G) where
  vadd x μ := ⟨(μ : Measure G).map (· - x),
    by
      have : IsFiniteMeasureOnCompacts (μ : Measure G) := μ.2
      exact Measure.IsFiniteMeasureOnCompacts.map (μ : Measure G) (Homeomorph.subRight x)⟩
  zero_vadd μ := Subtype.ext (show (μ : Measure G).map (· - 0) = μ by simp)
  add_vadd x y μ := Subtype.ext (map_sub_add_eq_map_map_sub (μ : Measure G) x y)

/-- Local copy of SpatialPointProcessFoundations §7.1: a point process is stationary when its law
is invariant under all translations. -/
def IsStationary (P : Measure Ω) (N : Ω → PointMeasure G) : Prop :=
  VAddInvariantMeasure G (PointMeasure G) (P.map N)

end Stationary

/-! ## Local copies from SecondOrderRandomFields -/

section SiblingCopies

variable {Ω T : Type*} [MeasurableSpace Ω]

/-- Local copy of SecondOrderRandomFields §1.1: a **second-order field**, every `Z t` square
integrable. -/
def IsSecondOrderField (Z : T → Ω → ℝ) (P : Measure Ω) : Prop :=
  ∀ t, MemLp (Z t) 2 P

variable {G : Type*} [AddCommGroup G]

/-- Local copy of SecondOrderRandomFields §1.3: a **strictly stationary** field, every
finite-dimensional law invariant under translation. -/
def IsStrictlyStationary (Z : G → Ω → ℝ) (P : Measure Ω) : Prop :=
  ∀ (I : Finset G) (h : G),
    P.map (fun ω (t : I) ↦ Z ((t : G) + h) ω) = P.map (fun ω (t : I) ↦ Z (t : G) ω)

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

/-! ## Layer 1: Cox processes on bounded windows -/

section Layer1

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-! ### 1.1 The Cox property on windows -/

/-- 1.1. `N` is a **Cox process directed by** `Λ`, in finite-window form: jointly with any event
`{Λ ∈ C}`, the counts of `N` on pairwise disjoint bounded windows are independent Poisson
variables with means `Λ(Aᵢ)`. -/
def IsCoxOnWindows (P : Measure Ω) (Λ : Ω → LocallyFiniteMeasure S) (N : Ω → PointMeasure S) :
    Prop :=
  Measurable Λ ∧ Measurable N ∧
    ∀ (n : ℕ) (A : Fin n → Set S) (k : Fin n → ℕ) (C : Set (LocallyFiniteMeasure S)),
      (∀ i, MeasurableSet (A i) ∧ IsCompact (closure (A i))) → Pairwise (Disjoint on A) →
        MeasurableSet C →
          P {ω | Λ ω ∈ C ∧ ∀ i, (N ω).count (A i) = (k i : ℕ∞)} =
            ∫⁻ ω in Λ ⁻¹' C,
              ∏ i, poissonMeasure ((Λ ω : Measure S) (A i)).toNNReal {k i} ∂P

/-- 1.1. **The Poisson kernel**: some kernel sends every locally finite measure `λ` to a Poisson
law on point measures with intensity `λ`, and it is the only such kernel. -/
theorem exists_poissonPointKernel :
    ∃ κ : Kernel (LocallyFiniteMeasure S) (PointMeasure S),
      (∀ l : LocallyFiniteMeasure S, IsPoissonPointProcess (κ l) id (l : Measure S)) ∧
        ∀ κ' : Kernel (LocallyFiniteMeasure S) (PointMeasure S),
          (∀ l : LocallyFiniteMeasure S, IsPoissonPointProcess (κ' l) id (l : Measure S)) →
            κ' = κ := by
  sorry

/-- 1.1. **The joint-law form**: for measurable `Λ` and `N`, the window form of the Cox property
is the identity `P.map (Λ, N) = P.map Λ ⊗ₘ κ` for the Poisson kernel `κ`. -/
theorem isCoxOnWindows_iff_map_eq_compProd [IsProbabilityMeasure P]
    {κ : Kernel (LocallyFiniteMeasure S) (PointMeasure S)}
    (hκ : ∀ l : LocallyFiniteMeasure S, IsPoissonPointProcess (κ l) id (l : Measure S))
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (hΛ : Measurable Λ)
    (hN : Measurable N) :
    IsCoxOnWindows P Λ N ↔ P.map (fun ω => (Λ ω, N ω)) = P.map Λ ⊗ₘ κ := by
  sorry

/-- 1.1. **Laplace functional of a Cox process**: `L_N(f) = L_Λ(1 - e^{-f})`, that is,
`𝔼 e^{-∫ f dN} = 𝔼 exp(-∫ (1 - e^{-f}) dΛ)`. -/
theorem laplaceFunctional_of_isCoxOnWindows [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {f : S → ℝ≥0∞} (hf : Measurable f) :
    laplaceFunctional P (fun ω => (N ω : Measure S)) f =
      laplaceFunctional P (fun ω => (Λ ω : Measure S))
        fun x => 1 - (expNeg (f x) : ℝ≥0∞) := by
  sorry

/-- 1.1. **Construction**: for every law `ν` of a locally finite random measure there is a Cox
pair whose director has law `ν`. -/
theorem exists_isCoxOnWindows (ν : Measure (LocallyFiniteMeasure S)) [IsProbabilityMeasure ν] :
    ∃ Q : Measure (LocallyFiniteMeasure S × PointMeasure S), IsProbabilityMeasure Q ∧
      Q.map Prod.fst = ν ∧ IsCoxOnWindows Q Prod.fst Prod.snd := by
  sorry

/-- 1.1. **Identifiability**: two Cox processes have the same law iff their directors do. -/
theorem map_eq_iff_of_isCoxOnWindows {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'}
    [IsProbabilityMeasure P] [IsProbabilityMeasure P'] {Λ : Ω → LocallyFiniteMeasure S}
    {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N) {Λ' : Ω' → LocallyFiniteMeasure S}
    {N' : Ω' → PointMeasure S} (h' : IsCoxOnWindows P' Λ' N') :
    P.map N = P'.map N' ↔ P.map Λ = P'.map Λ' := by
  sorry

/-- 1.1. **Void probabilities**: for every measurable `B`, bounded or not,
`P(N(B) = 0) = 𝔼 exp(-Λ(B))`, with `exp(-∞) = 0`. -/
theorem measure_count_eq_zero_of_isCoxOnWindows [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {B : Set S} (hB : MeasurableSet B) :
    P {ω | (N ω).count B = 0} = ∫⁻ ω, (expNeg ((Λ ω : Measure S) B) : ℝ≥0∞) ∂P := by
  sorry

/-! ### 1.2 Product densities -/

/-- 1.2. The **pair correlation function** of a first and a second product density, with the
convention `a/0 = 0`: `g(x, y) = ρ₂(x, y)/(ρ(x)ρ(y))` where `ρ(x)ρ(y) ≠ 0`, and `0` elsewhere.
Where `ρ(x)ρ(y) = ∞` the quotient is `0` in `ℝ≥0∞`, whatever `ρ₂(x, y)` is. -/
def pairCorrelationOf (ρ : (Fin 1 → S) → ℝ≥0∞) (ρ₂ : (Fin 2 → S) → ℝ≥0∞) (x y : S) : ℝ≥0∞ :=
  if ρ (fun _ => x) * ρ (fun _ => y) = 0 then 0 else ρ₂ ![x, y] / (ρ (fun _ => x) * ρ (fun _ => y))

/-- 1.2. **Product densities of a Cox process with a directing density**: if `Λ` has density
`Z(·, ω)` with respect to `μ` for almost every `ω`, then for every `n` the function
`x ↦ 𝔼 ∏ᵢ Z(xᵢ)` is an `n`th product density of `N`. -/
theorem isProductDensity_of_isCoxOnWindows [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {μ : Measure S} [SigmaFinite μ] {Z : S → Ω → ℝ≥0∞} (hZ : Measurable (uncurry Z))
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure S) = μ.withDensity fun x => Z x ω) (n : ℕ) :
    IsProductDensity P (fun ω => (N ω : Measure S)) μ n fun x => ∫⁻ ω, ∏ i, Z (x i) ω ∂P := by
  sorry

/-! ### 1.3 Second moments -/

/-- 1.3. **Mixed second moments of counts**: for measurable `A`, `B`,
`𝔼[N(A)N(B)] = ∫_{A∩B} 𝔼Z dμ + ∫_A ∫_B 𝔼[Z(x)Z(y)] dμ dμ`, an identity in `ℝ≥0∞`. -/
theorem lintegral_count_mul_count_of_isCoxOnWindows [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {μ : Measure S} [SigmaFinite μ] {Z : S → Ω → ℝ≥0∞} (hZ : Measurable (uncurry Z))
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure S) = μ.withDensity fun x => Z x ω)
    {A B : Set S} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    ∫⁻ ω, ((N ω).count A : ℝ≥0∞) * ((N ω).count B : ℝ≥0∞) ∂P =
      ∫⁻ x in A ∩ B, ∫⁻ ω, Z x ω ∂P ∂μ +
        ∫⁻ x in A, ∫⁻ y in B, ∫⁻ ω, Z x ω * Z y ω ∂P ∂μ ∂μ := by
  sorry

/-- 1.3. **Variance of a linear statistic** (Last–Penrose, Proposition 13.6): for `u` integrable
against the intensity `ν` of `Λ`, `η(u) = ∫ u dN` is square integrable iff `ξ(u) = ∫ u dΛ` is
and `u ∈ L²(ν)`; then `Var η(u) = ν(u²) + Var ξ(u)`. -/
theorem variance_integral_of_isCoxOnWindows [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {u : S → ℝ} (hu : Integrable u (intensity P fun ω => (Λ ω : Measure S))) :
    (MemLp (fun ω => ∫ x, u x ∂(N ω : Measure S)) 2 P ↔
        MemLp (fun ω => ∫ x, u x ∂(Λ ω : Measure S)) 2 P ∧
          MemLp u 2 (intensity P fun ω => (Λ ω : Measure S))) ∧
      (MemLp (fun ω => ∫ x, u x ∂(N ω : Measure S)) 2 P →
        Var[fun ω => ∫ x, u x ∂(N ω : Measure S); P] =
          ∫ x, u x ^ 2 ∂(intensity P fun ω => (Λ ω : Measure S)) +
            Var[fun ω => ∫ x, u x ∂(Λ ω : Measure S); P]) := by
  sorry

end Layer1

/-! ### 1.5 Stationarity and mixing of Cox processes -/

section CoxStationary

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {d : ℕ}

/-- 1.5. **Stationarity of a Cox process**: a Cox process on `E d` is stationary iff the law of
its director is invariant under translation. -/
theorem isStationary_iff_of_isCoxOnWindows [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N) :
    IsStationary P N ↔ VAddInvariantMeasure (E d) (LocallyFiniteMeasure (E d)) (P.map Λ) := by
  sorry

/-- 1.5. **Laplace-functional criterion for mixing**: a random measure `Λ` on `E d` whose law is
translation invariant is mixing iff `𝔼 exp(-∫ g₁ dΛ - ∫ g₂ d(x +ᵥ Λ)) → L[g₁] L[g₂]` as `x` leaves
compact sets, for all measurable bounded `g₁, g₂ ≥ 0` vanishing off a compact set. -/
theorem mixing_iff_tendsto_laplaceFunctional [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} (hΛ : Measurable Λ)
    (hst : VAddInvariantMeasure (E d) (LocallyFiniteMeasure (E d)) (P.map Λ)) :
    (∀ A B : Set (LocallyFiniteMeasure (E d)), MeasurableSet A → MeasurableSet B →
      Tendsto (fun x : E d => (P.map Λ).real (A ∩ (x +ᵥ ·) ⁻¹' B)) (cocompact (E d))
        (𝓝 ((P.map Λ).real A * (P.map Λ).real B))) ↔
      ∀ g₁ g₂ : E d → ℝ≥0∞, Measurable g₁ → Measurable g₂ →
        (∃ C : ℝ≥0, ∀ y, g₁ y ≤ C ∧ g₂ y ≤ C) →
        (∃ K : Set (E d), IsCompact K ∧ ∀ y ∉ K, g₁ y = 0 ∧ g₂ y = 0) →
        Tendsto (fun x : E d => ∫⁻ ω, (expNeg ((∫⁻ y, g₁ y ∂(Λ ω : Measure (E d))) +
            ∫⁻ y, g₂ y ∂((x +ᵥ Λ ω : LocallyFiniteMeasure (E d)) : Measure (E d))) : ℝ≥0∞) ∂P)
          (cocompact (E d))
          (𝓝 (laplaceFunctional P (fun ω => (Λ ω : Measure (E d))) g₁ *
            laplaceFunctional P (fun ω => (Λ ω : Measure (E d))) g₂)) := by
  sorry

/-- 1.5. **Mixing of a Cox process**: a stationary Cox process on `E d` is mixing iff the law of
its director is, both written as the limit
`P(N ∈ A, x +ᵥ N ∈ B) → P(N ∈ A) P(N ∈ B)` as `x` leaves compact sets. -/
theorem mixing_iff_of_isCoxOnWindows [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    (hst : IsStationary P N) :
    (∀ A B : Set (PointMeasure (E d)), MeasurableSet A → MeasurableSet B →
      Tendsto (fun x : E d => (P.map N).real (A ∩ (x +ᵥ ·) ⁻¹' B)) (cocompact (E d))
        (𝓝 ((P.map N).real A * (P.map N).real B))) ↔
      ∀ A B : Set (LocallyFiniteMeasure (E d)), MeasurableSet A → MeasurableSet B →
        Tendsto (fun x : E d => (P.map Λ).real (A ∩ (x +ᵥ ·) ⁻¹' B)) (cocompact (E d))
          (𝓝 ((P.map Λ).real A * (P.map Λ).real B)) := by
  sorry

end CoxStationary

/-! ## Layer 2: Cox processes directed by random fields -/

section Layer2

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- 2.1. **Reweighted stationary directing fields**: if `Λ` has density `ρ(x) R(x)` with `ρ`
deterministic and `R ≥ 0` second-order stationary with mean `1` and stationary covariance `C`,
then `ρ` is a first and `ρ(x)ρ(y)(1 + C(x - y))` a second product density, so
`g(x, y) = 1 + C(x - y)` where `ρ(x)ρ(y) > 0`. -/
theorem isProductDensity_two_of_isSecondOrderStationary {d : ℕ} [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {ρ : E d → ℝ≥0} (hρ : Measurable ρ) {R : E d → Ω → ℝ} (hRm : Measurable (uncurry R))
    (hR0 : ∀ x ω, 0 ≤ R x ω) (hR : IsSecondOrderStationary R P) (hR1 : ∀ x, P[R x] = 1)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) =
      volume.withDensity fun x => (ρ x : ℝ≥0∞) * ENNReal.ofReal (R x ω)) :
    IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 1 (fun x => (ρ (x 0) : ℝ≥0∞)) ∧
      IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 2 (fun x =>
        (ρ (x 0) : ℝ≥0∞) * ρ (x 1) * ENNReal.ofReal (1 + stationaryCov R P (x 0 - x 1))) ∧
      ∀ x y, (ρ x : ℝ≥0∞) * ρ y ≠ 0 →
        pairCorrelationOf (fun x => (ρ (x 0) : ℝ≥0∞)) (fun x =>
            (ρ (x 0) : ℝ≥0∞) * ρ (x 1) * ENNReal.ofReal (1 + stationaryCov R P (x 0 - x 1))) x y =
          ENNReal.ofReal (1 + stationaryCov R P (x - y)) := by
  sorry

/-- 2.2. **χ² Cox processes**: if `Λ` has density `∑ᵢ Yᵢ(x)²` for jointly Gaussian fields with
pairwise uncorrelated components, means `mᵢ` and covariances `cᵢ`, then
`ρ(x) = ∑ᵢ (mᵢ(x)² + cᵢ(x, x))` and
`ρ₂(x, y) = ρ(x)ρ(y) + ∑ᵢ (2 cᵢ(x, y)² + 4 mᵢ(x) mᵢ(y) cᵢ(x, y))`. -/
theorem isProductDensity_chiSquaredCox [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {μ : Measure S} [SigmaFinite μ] {k : ℕ} {Y : Fin k → S → Ω → ℝ}
    (hYm : ∀ i, Measurable (uncurry (Y i)))
    (hY : IsGaussianProcess (fun p : Fin k × S => Y p.1 p.2) P)
    (hunc : ∀ i j x y, i ≠ j → cov[Y i x, Y j y; P] = 0)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure S) =
      μ.withDensity fun x => ENNReal.ofReal (∑ i, Y i x ω ^ 2)) :
    IsProductDensity P (fun ω => (N ω : Measure S)) μ 1
        (fun x => ENNReal.ofReal (∑ i, (P[Y i (x 0)] ^ 2 + Var[Y i (x 0); P]))) ∧
      IsProductDensity P (fun ω => (N ω : Measure S)) μ 2 (fun x => ENNReal.ofReal
        ((∑ i, (P[Y i (x 0)] ^ 2 + Var[Y i (x 0); P])) *
            (∑ i, (P[Y i (x 1)] ^ 2 + Var[Y i (x 1); P])) +
          ∑ i, (2 * cov[Y i (x 0), Y i (x 1); P] ^ 2 +
            4 * P[Y i (x 0)] * P[Y i (x 1)] * cov[Y i (x 0), Y i (x 1); P]))) := by
  sorry

/-- 2.3. **Two-phase Cox processes**: if `Λ` has density `λ₁ I(x) + λ₂ (1 - I(x))` for a
`{0, 1}`-valued field `I` with `P(I(x) = 1) = p` and `P(I(x) = I(y) = 1) = C(x - y)`, then the
intensity is `p λ₁ + (1 - p) λ₂` and the second product density is
`C(x - y)(λ₁ - λ₂)² + 2p(λ₁ - λ₂)λ₂ + λ₂²`. -/
theorem isProductDensity_twoPhaseCox {d : ℕ} [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {I : E d → Ω → ℝ} (hIm : Measurable (uncurry I)) (hI01 : ∀ x ω, I x ω = 0 ∨ I x ω = 1)
    {p : ℝ} {C : E d → ℝ} (hp : ∀ x, P[I x] = p) (hC : ∀ x y, P[I x * I y] = C (x - y))
    {l₁ l₂ : ℝ} (hl₁ : 0 ≤ l₁) (hl₂ : 0 ≤ l₂)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) =
      volume.withDensity fun x => ENNReal.ofReal (l₁ * I x ω + l₂ * (1 - I x ω))) :
    IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 1
        (fun _ => ENNReal.ofReal (p * l₁ + (1 - p) * l₂)) ∧
      IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 2 (fun x => ENNReal.ofReal
        (C (x 0 - x 1) * (l₁ - l₂) ^ 2 + 2 * p * (l₁ - l₂) * l₂ + l₂ ^ 2)) := by
  sorry

end Layer2

/-! ## Layer 3: log-Gaussian Cox processes -/

section Layer3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- 3.1. **Product densities of a log-Gaussian Cox process**: for a jointly measurable Gaussian
field `Y` with `Λ = e^Y μ`, the `n`th product density is
`exp(∑ᵢ m(xᵢ) + ½ ∑ᵢ ∑ⱼ c(xᵢ, xⱼ))`. -/
theorem isProductDensity_logGaussianCox [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {μ : Measure S} [SigmaFinite μ] {Y : S → Ω → ℝ} (hYm : Measurable (uncurry Y))
    (hY : IsGaussianProcess Y P)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure S) =
      μ.withDensity fun x => ENNReal.ofReal (Real.exp (Y x ω))) (n : ℕ) :
    IsProductDensity P (fun ω => (N ω : Measure S)) μ n fun x => ENNReal.ofReal (Real.exp
      (∑ i, P[Y (x i)] + (1 / 2) * ∑ i, ∑ j, cov[Y (x i), Y (x j); P])) := by
  sorry

/-- 3.2. **The stationary form**: if `Y` is moreover second-order stationary with mean `m` and
stationary covariance `C`, the `n`th product density is `ρⁿ ∏_{i<j} g(xᵢ - xⱼ)` with
`ρ = exp(m + C(0)/2)` and `g = exp ∘ C`. -/
theorem isProductDensity_logGaussianCox_stationary {d : ℕ} [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {Y : E d → Ω → ℝ} (hYm : Measurable (uncurry Y)) (hY : IsGaussianProcess Y P)
    (hYs : IsSecondOrderStationary Y P)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) =
      volume.withDensity fun x => ENNReal.ofReal (Real.exp (Y x ω))) (n : ℕ) :
    IsProductDensity P (fun ω => (N ω : Measure (E d))) volume n fun x => ENNReal.ofReal
      (Real.exp (P[Y 0] + stationaryCov Y P 0 / 2) ^ n *
        ∏ i, ∏ j ∈ Finset.Ioi i, Real.exp (stationaryCov Y P (x i - x j))) := by
  sorry

/-- 3.2, a Check rather than a target: **the log-Gaussian parametrisation is injective**. The map
from the mean `μ`, variance `σ² > 0` and correlation `r` with `r 0 = 1` to
`(ρ, g) = (e^{μ + σ²/2}, e^{σ² r})` is injective. This is algebra on reals; the substance of
identifiability is `map_eq_of_logGaussianCox`. -/
theorem logGaussianCox_parameters_injective {d : ℕ} {μ μ' σsq σsq' : ℝ} {r r' : E d → ℝ}
    (hσ : 0 < σsq) (hr : r 0 = 1) (hr' : r' 0 = 1)
    (hρ : Real.exp (μ + σsq / 2) = Real.exp (μ' + σsq' / 2))
    (hg : ∀ h, Real.exp (σsq * r h) = Real.exp (σsq' * r' h)) :
    μ = μ' ∧ σsq = σsq' ∧ r = r' := by
  have h0 := Real.exp_injective (hg 0)
  rw [hr, hr', mul_one, mul_one] at h0
  subst h0
  refine ⟨by simpa using Real.exp_injective hρ, rfl, funext fun h => ?_⟩
  exact mul_left_cancel₀ hσ.ne' (Real.exp_injective (hg h))

/-- 3.2. **The law is determined by `(ρ, g)`**: two log-Gaussian Cox processes whose Gaussian
fields have the same `exp(m(x) + c(x, x)/2)` and `exp(c(x, y))` have the same law. -/
theorem map_eq_of_logGaussianCox {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'}
    [IsProbabilityMeasure P] [IsProbabilityMeasure P'] {μ : Measure S} [SigmaFinite μ]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {Λ' : Ω' → LocallyFiniteMeasure S} {N' : Ω' → PointMeasure S}
    (h' : IsCoxOnWindows P' Λ' N')
    {Y : S → Ω → ℝ} (hYm : Measurable (uncurry Y)) (hY : IsGaussianProcess Y P)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure S) =
      μ.withDensity fun x => ENNReal.ofReal (Real.exp (Y x ω)))
    {Y' : S → Ω' → ℝ} (hYm' : Measurable (uncurry Y')) (hY' : IsGaussianProcess Y' P')
    (hΛ' : ∀ᵐ ω ∂P', (Λ' ω : Measure S) =
      μ.withDensity fun x => ENNReal.ofReal (Real.exp (Y' x ω)))
    (hρ : ∀ x, Real.exp (P[Y x] + Var[Y x; P] / 2) = Real.exp (P'[Y' x] + Var[Y' x; P'] / 2))
    (hg : ∀ x y, Real.exp (cov[Y x, Y y; P]) = Real.exp (cov[Y' x, Y' y; P'])) :
    P.map N = P'.map N' := by
  sorry

/-- 3.3. **Stationary directing fields give stationary Cox processes**: if `Λ` has density
`Z(x) ≥ 0` for a jointly measurable strictly stationary field `Z`, then `N` is stationary. -/
theorem isStationary_of_isStrictlyStationary {d : ℕ} [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {Z : E d → Ω → ℝ} (hZm : Measurable (uncurry Z)) (hZ0 : ∀ x ω, 0 ≤ Z x ω)
    (hZ : IsStrictlyStationary Z P)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) = volume.withDensity fun x => ENNReal.ofReal (Z x ω)) :
    IsStationary P N := by
  sorry

/-- 3.3. **Stationarity of a log-Gaussian Cox process**: when `Y` has almost surely continuous
paths, `N` is stationary iff `Y` is second-order stationary. -/
theorem isStationary_logGaussianCox_iff {d : ℕ} [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {Y : E d → Ω → ℝ} (hYm : Measurable (uncurry Y)) (hY : IsGaussianProcess Y P)
    (hcont : ∀ᵐ ω ∂P, Continuous fun x => Y x ω)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) =
      volume.withDensity fun x => ENNReal.ofReal (Real.exp (Y x ω))) :
    IsStationary P N ↔ IsSecondOrderStationary Y P := by
  sorry

/-- 3.4. **Exponential tilting of a Gaussian field**: under `P` reweighted by
`e^{Y(x₀)}/𝔼 e^{Y(x₀)}`, the field `Y` is Gaussian with mean `m + c(·, x₀)` and covariance `c`. -/
theorem isGaussianProcess_withDensity_exp {T : Type*} [IsProbabilityMeasure P] {Y : T → Ω → ℝ}
    (hYm : ∀ t, Measurable (Y t)) (hY : IsGaussianProcess Y P) (t₀ : T) :
    let Q := P.withDensity fun ω =>
      ENNReal.ofReal (Real.exp (Y t₀ ω) / Real.exp (P[Y t₀] + Var[Y t₀; P] / 2))
    IsProbabilityMeasure Q ∧ IsGaussianProcess Y Q ∧
      (∀ t, Q[Y t] = P[Y t] + cov[Y t, Y t₀; P]) ∧
      ∀ s t, cov[Y s, Y t; Q] = cov[Y s, Y t; P] := by
  sorry

/-- 3.5. **Mixing of Gaussian fields** (Maruyama): a strictly stationary Gaussian field on `E d`
whose stationary covariance tends to `0` at infinity is mixing: for events `A`, `B` of the
product σ-algebra on paths, `P(Y ∈ A, Y(· + h) ∈ B) → P(Y ∈ A) P(Y ∈ B)` as `h` leaves compact
sets. For `d = 0` the filter `cocompact` is trivial and the statement holds trivially. -/
theorem mixing_of_isGaussianProcess {d : ℕ} [IsProbabilityMeasure P] {Y : E d → Ω → ℝ}
    (hYm : ∀ x, Measurable (Y x)) (hY : IsGaussianProcess Y P) (hYs : IsStrictlyStationary Y P)
    (hC : Tendsto (stationaryCov Y P) (cocompact (E d)) (𝓝 0))
    {A B : Set (E d → ℝ)} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    Tendsto (fun h : E d => P.real {ω | (fun t => Y t ω) ∈ A ∧ (fun t => Y (t + h) ω) ∈ B})
      (cocompact (E d))
      (𝓝 (P.real {ω | (fun t => Y t ω) ∈ A} * P.real {ω | (fun t => Y t ω) ∈ B})) := by
  sorry

/-- 3.5. **Ergodicity of log-Gaussian Cox processes**: for `d ≥ 1`, a log-Gaussian Cox process
whose field is second-order stationary with stationary covariance tending to `0` at infinity is
mixing, in the form of `mixing_iff_of_isCoxOnWindows`, and ergodic under translations. -/
theorem mixing_and_ergodic_of_logGaussianCox {d : ℕ} (hd : 1 ≤ d) [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {Y : E d → Ω → ℝ} (hYm : Measurable (uncurry Y)) (hY : IsGaussianProcess Y P)
    (hYs : IsSecondOrderStationary Y P)
    (hC : Tendsto (stationaryCov Y P) (cocompact (E d)) (𝓝 0))
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) =
      volume.withDensity fun x => ENNReal.ofReal (Real.exp (Y x ω))) :
    (∀ A B : Set (PointMeasure (E d)), MeasurableSet A → MeasurableSet B →
      Tendsto (fun x : E d => (P.map N).real (A ∩ (x +ᵥ ·) ⁻¹' B)) (cocompact (E d))
        (𝓝 ((P.map N).real A * (P.map N).real B))) ∧
      ErgodicVAdd (E d) (PointMeasure (E d)) (P.map N) := by
  sorry

end Layer3

/-! ## Layer 4: shot-noise Cox processes -/

section Layer4

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- 4.1. The **shot-noise field** `Z(x) = ∑_{(c, γ) ∈ Φ} γ k(c, x)` of a random measure `Φ` on
centres and weights, written as the integral `∫ γ k(c, x) Φ(d(c, γ))`. -/
def shotNoiseField (Φ : Ω → Measure (S × ℝ≥0)) (k : S → S → ℝ≥0∞) (x : S) (ω : Ω) : ℝ≥0∞ :=
  ∫⁻ p, (p.2 : ℝ≥0∞) * k p.1 x ∂(Φ ω)

/-- 4.1. **First moment** of the shot-noise field of a Poisson random measure with intensity `ζ`:
`𝔼 Z(x) = ∫ γ k(c, x) ζ(d(c, γ))`. -/
theorem lintegral_shotNoiseField [IsProbabilityMeasure P] {Φ : Ω → Measure (S × ℝ≥0)}
    {ζ : Measure (S × ℝ≥0)} (hΦ : IsPoissonRandomMeasure P Φ ζ)
    {k : S → S → ℝ≥0∞} (hk : Measurable (uncurry k)) (x : S) :
    ∫⁻ ω, shotNoiseField Φ k x ω ∂P = ∫⁻ p, (p.2 : ℝ≥0∞) * k p.1 x ∂ζ := by
  sorry

/-- 4.1. **Second moment** of the shot-noise field:
`𝔼[Z(x)Z(y)] = ρ(x)ρ(y) + ∫ γ² k(c, x) k(c, y) ζ(d(c, γ))`. -/
theorem lintegral_shotNoiseField_mul [IsProbabilityMeasure P] {Φ : Ω → Measure (S × ℝ≥0)}
    {ζ : Measure (S × ℝ≥0)} [SigmaFinite ζ] (hΦ : IsPoissonRandomMeasure P Φ ζ)
    {k : S → S → ℝ≥0∞} (hk : Measurable (uncurry k)) (x y : S) :
    ∫⁻ ω, shotNoiseField Φ k x ω * shotNoiseField Φ k y ω ∂P =
      (∫⁻ p, (p.2 : ℝ≥0∞) * k p.1 x ∂ζ) * (∫⁻ p, (p.2 : ℝ≥0∞) * k p.1 y ∂ζ) +
        ∫⁻ p, (p.2 : ℝ≥0∞) ^ 2 * k p.1 x * k p.1 y ∂ζ := by
  sorry

/-- 4.1. **Moments of every order**: `𝔼 ∏ᵢ Z(xᵢ)` is the sum over the partitions `π` of the
index set of `∏_{B ∈ π} ∫ γ^{|B|} ∏_{i ∈ B} k(c, xᵢ) ζ(d(c, γ))`. -/
theorem lintegral_prod_shotNoiseField [IsProbabilityMeasure P] {Φ : Ω → Measure (S × ℝ≥0)}
    {ζ : Measure (S × ℝ≥0)} [SigmaFinite ζ] (hΦ : IsPoissonRandomMeasure P Φ ζ)
    {k : S → S → ℝ≥0∞} (hk : Measurable (uncurry k)) {n : ℕ} (x : Fin n → S) :
    ∫⁻ ω, ∏ i, shotNoiseField Φ k (x i) ω ∂P =
      ∑ π : Finpartition (Finset.univ : Finset (Fin n)), ∏ B ∈ π.parts,
        ∫⁻ p, (p.2 : ℝ≥0∞) ^ B.card * ∏ i ∈ B, k p.1 (x i) ∂ζ := by
  sorry

/-- 4.1. **Local integrability**: if the intensity function `ρ(x) = ∫ γ k(c, x) ζ(d(c, γ))` has
finite integral over every bounded window, then almost surely the shot-noise field has finite
integral over every bounded window. -/
theorem ae_lintegral_shotNoiseField_lt_top [IsProbabilityMeasure P]
    {Φ : Ω → Measure (S × ℝ≥0)} {ζ : Measure (S × ℝ≥0)}
    (hΦ : IsPoissonRandomMeasure P Φ ζ) {k : S → S → ℝ≥0∞} (hk : Measurable (uncurry k))
    {μ : Measure S} [SigmaFinite μ]
    (hρ : ∀ W : Set S, MeasurableSet W → IsCompact (closure W) →
      ∫⁻ x in W, ∫⁻ p, (p.2 : ℝ≥0∞) * k p.1 x ∂ζ ∂μ < ∞) :
    ∀ᵐ ω ∂P, ∀ W : Set S, MeasurableSet W → IsCompact (closure W) →
      ∫⁻ x in W, shotNoiseField Φ k x ω ∂μ < ∞ := by
  sorry

/-- 4.2. **Product densities of a shot-noise Cox process**: the intensity is
`ρ(x) = ∫ γ k(c, x) dζ` and the second product density is `ρ(x)ρ(y) + β(x, y)` with
`β(x, y) = ∫ γ² k(c, x) k(c, y) dζ`. -/
theorem isProductDensity_shotNoiseCox [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {μ : Measure S} [SigmaFinite μ] {Φ : Ω → Measure (S × ℝ≥0)} {ζ : Measure (S × ℝ≥0)}
    [SigmaFinite ζ] (hΦ : IsPoissonRandomMeasure P Φ ζ) {k : S → S → ℝ≥0∞}
    (hk : Measurable (uncurry k))
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure S) = μ.withDensity fun x => shotNoiseField Φ k x ω) :
    IsProductDensity P (fun ω => (N ω : Measure S)) μ 1
        (fun x => ∫⁻ p, (p.2 : ℝ≥0∞) * k p.1 (x 0) ∂ζ) ∧
      IsProductDensity P (fun ω => (N ω : Measure S)) μ 2 (fun x =>
        (∫⁻ p, (p.2 : ℝ≥0∞) * k p.1 (x 0) ∂ζ) * (∫⁻ p, (p.2 : ℝ≥0∞) * k p.1 (x 1) ∂ζ) +
          ∫⁻ p, (p.2 : ℝ≥0∞) ^ 2 * k p.1 (x 0) * k p.1 (x 1) ∂ζ) := by
  sorry

/-- 4.2. **Laplace functional of a shot-noise Cox process**:
`L_N(f) = exp(-∫ (1 - exp(-γ ∫ (1 - e^{-f}) k(c, ·) dμ)) ζ(d(c, γ)))`. -/
theorem laplaceFunctional_shotNoiseCox [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure S} {N : Ω → PointMeasure S} (h : IsCoxOnWindows P Λ N)
    {μ : Measure S} [SigmaFinite μ] {Φ : Ω → Measure (S × ℝ≥0)} {ζ : Measure (S × ℝ≥0)}
    [SigmaFinite ζ] (hΦ : IsPoissonRandomMeasure P Φ ζ) {k : S → S → ℝ≥0∞}
    (hk : Measurable (uncurry k))
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure S) = μ.withDensity fun x => shotNoiseField Φ k x ω)
    {f : S → ℝ≥0∞} (hf : Measurable f) :
    laplaceFunctional P (fun ω => (N ω : Measure S)) f =
      (expNeg (∫⁻ p, (1 - (expNeg ((p.2 : ℝ≥0∞) *
        ∫⁻ x, (1 - (expNeg (f x) : ℝ≥0∞)) * k p.1 x ∂μ) : ℝ≥0∞)) ∂ζ) : ℝ≥0∞) := by
  sorry

/-- 4.3. **Stationary shot-noise Cox processes**: for `ζ = volume ⊗ χ` and `k(c, x) = k₀(x - c)`
with `∫ k₀ = 1`, the intensity is `∫ γ dχ` and the second product density is
`(∫ γ dχ)² + (∫ γ² dχ) ∫ k₀(z) k₀(z + x - y) dz`. -/
theorem isProductDensity_stationaryShotNoiseCox {d : ℕ} [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {Φ : Ω → Measure (E d × ℝ≥0)} {χ : Measure ℝ≥0} [SigmaFinite χ]
    (hΦ : IsPoissonRandomMeasure P Φ (volume.prod χ)) {k₀ : E d → ℝ≥0∞} (hk₀ : Measurable k₀)
    (hk₁ : ∫⁻ z, k₀ z = 1)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) =
      volume.withDensity fun x => shotNoiseField Φ (fun c y => k₀ (y - c)) x ω) :
    IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 1 (fun _ => ∫⁻ γ, (γ : ℝ≥0∞) ∂χ) ∧
      IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 2 (fun x =>
        (∫⁻ γ, (γ : ℝ≥0∞) ∂χ) ^ 2 +
          (∫⁻ γ, (γ : ℝ≥0∞) ^ 2 ∂χ) * ∫⁻ z, k₀ z * k₀ (z + (x 0 - x 1))) := by
  sorry

end Layer4

/-! ## Layer 5: Neyman–Scott, Thomas and Matérn cluster processes -/

section Layer5

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 5.1. **Neyman–Scott Cox processes**: parents form a Poisson process `Φ` of intensity
`κ · volume`, and `Λ` has density `α ∫ k(x - c) Φ(dc)` for a probability density `k`. The
intensity is `ακ` and the second product density is
`(ακ)² (1 + κ⁻¹ ∫ k(x - z) k(y - z) dz)`. -/
theorem isProductDensity_neymanScott {d : ℕ} [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {Φ : Ω → Measure (E d)} {κ α : ℝ≥0}
    (hΦ : IsPoissonRandomMeasure P Φ ((κ : ℝ≥0∞) • volume)) {k : E d → ℝ≥0∞} (hk : Measurable k)
    (hk₁ : ∫⁻ z, k z = 1)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) =
      volume.withDensity fun x => (α : ℝ≥0∞) * ∫⁻ c, k (x - c) ∂(Φ ω)) :
    IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 1 (fun _ => (α : ℝ≥0∞) * κ) ∧
      IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 2 (fun x => ((α : ℝ≥0∞) * κ) ^ 2 *
        (1 + (κ : ℝ≥0∞)⁻¹ * ∫⁻ z, k (x 0 - z) * k (x 1 - z))) := by
  sorry

end Layer5

/-! ### 5.2 Poisson cluster processes -/

section Cluster

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- 5.2. `N` is a **Poisson cluster process** with centre intensity `Λ` and cluster kernel `K`:
some Poisson random measure `M` on pairs (centre, cluster) with intensity `Λ ⊗ K` superposes its
clusters to `N`, that is, `N = ∑_{(c, ξ) ∈ M} ξ`. -/
def IsPoissonClusterProcess (P : Measure Ω) (N : Ω → PointMeasure S) (Λ : Measure S)
    (K : Kernel S (PointMeasure S)) : Prop :=
  ∃ M : Ω → Measure (S × PointMeasure S), IsPoissonRandomMeasure P M (Λ ⊗ₘ K) ∧
    ∀ ω, (N ω : Measure S) = (M ω).bind fun p => (p.2 : Measure S)

/-- 5.2. **Existence of Poisson cluster processes**: if the clusters reach every bounded window
`A` from a set of centres of finite `Λ`-mass, `∫ K(c, {ξ(A) > 0}) Λ(dc) < ∞`, then a Poisson
cluster process with centre intensity `Λ` and cluster kernel `K` exists. -/
theorem exists_isPoissonClusterProcess {Λ : Measure S} [SigmaFinite Λ]
    {K : Kernel S (PointMeasure S)} [IsMarkovKernel K]
    (hK : ∀ A : Set S, MeasurableSet A → IsCompact (closure A) →
      ∫⁻ c, K c {ξ | (ξ : Measure S) A ≠ 0} ∂Λ < ∞) :
    ∃ Q : Measure (Measure (S × PointMeasure S) × PointMeasure S), IsProbabilityMeasure Q ∧
      IsPoissonClusterProcess Q Prod.snd Λ K := by
  sorry

/-- 5.2. **Laplace functional of a Poisson cluster process**:
`L_N(f) = exp(-∫ (1 - ∫ e^{-∫ f dξ} K(c, dξ)) Λ(dc))`. -/
theorem laplaceFunctional_of_isPoissonClusterProcess {N : Ω → PointMeasure S} {Λ : Measure S}
    [SFinite Λ] {K : Kernel S (PointMeasure S)} [IsMarkovKernel K]
    (h : IsPoissonClusterProcess P N Λ K) {f : S → ℝ≥0∞} (hf : Measurable f) :
    laplaceFunctional P (fun ω => (N ω : Measure S)) f =
      (expNeg (∫⁻ c, (1 - ∫⁻ ξ, (expNeg (∫⁻ x, f x ∂(ξ : Measure S)) : ℝ≥0∞)
        ∂K c) ∂Λ) : ℝ≥0∞) := by
  sorry

/-- 5.2. **Second factorial moment measure of a Poisson cluster process**: the pairs within one
cluster contribute `∫ α₂(K(c)) Λ(dc)`, and the pairs from two clusters the square of the
intensity measure. -/
theorem factorialMomentMeasure_two_of_isPoissonClusterProcess {N : Ω → PointMeasure S}
    {Λ : Measure S} [SigmaFinite Λ] {K : Kernel S (PointMeasure S)} [IsMarkovKernel K]
    (h : IsPoissonClusterProcess P N Λ K)
    [SigmaFinite (intensity P fun ω => (N ω : Measure S))] :
    factorialMomentMeasure P (fun ω => (N ω : Measure S)) 2 =
      Λ.bind (fun c => factorialMomentMeasure (K c) (fun ξ => (ξ : Measure S)) 2) +
        Measure.pi fun _ : Fin 2 => intensity P fun ω => (N ω : Measure S) := by
  sorry

end Cluster

/-! ### 5.3 and 5.4 The Thomas and Matérn cluster kernels -/

section Layer5Kernels

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 5.3. The **Thomas kernel**, the density `(2πσ²)^{-d/2} exp(-‖x‖²/(2σ²))` of `N(0, σ² I_d)`. -/
def thomasKernel (d : ℕ) (σ : ℝ) (x : E d) : ℝ≥0∞ :=
  ENNReal.ofReal ((2 * Real.pi * σ ^ 2) ^ (-(d : ℝ) / 2) * Real.exp (-‖x‖ ^ 2 / (2 * σ ^ 2)))

/-- 5.3. **Convolution of Thomas kernels**: `∫ k(x - z) k(y - z) dz` is the density of
`N(0, 2σ² I_d)` at `x - y`. -/
theorem lintegral_thomasKernel_mul {d : ℕ} (σ : ℝ) (x y : E d) :
    ∫⁻ z, thomasKernel d σ (x - z) * thomasKernel d σ (y - z) =
      ENNReal.ofReal ((4 * Real.pi * σ ^ 2) ^ (-(d : ℝ) / 2) *
        Real.exp (-‖x - y‖ ^ 2 / (4 * σ ^ 2))) := by
  sorry

/-- 5.3. **The Thomas process**: the Neyman–Scott Cox process with the Thomas kernel has second
product density `(ακ)² (1 + exp(-‖x - y‖²/(4σ²))/(κ (4πσ²)^{d/2}))`. -/
theorem isProductDensity_two_thomas {d : ℕ} [IsProbabilityMeasure P]
    {Λ : Ω → LocallyFiniteMeasure (E d)} {N : Ω → PointMeasure (E d)} (h : IsCoxOnWindows P Λ N)
    {Φ : Ω → Measure (E d)} {κ α : ℝ≥0}
    (hΦ : IsPoissonRandomMeasure P Φ ((κ : ℝ≥0∞) • volume)) {σ : ℝ} (hσ : σ ≠ 0)
    (hΛ : ∀ᵐ ω ∂P, (Λ ω : Measure (E d)) =
      volume.withDensity fun x => (α : ℝ≥0∞) * ∫⁻ c, thomasKernel d σ (x - c) ∂(Φ ω)) :
    IsProductDensity P (fun ω => (N ω : Measure (E d))) volume 2 fun x =>
      ENNReal.ofReal (((α : ℝ) * κ) ^ 2 *
      (1 + Real.exp (-‖x 0 - x 1‖ ^ 2 / (4 * σ ^ 2)) /
        ((κ : ℝ) * (4 * Real.pi * σ ^ 2) ^ ((d : ℝ) / 2)))) := by
  sorry

/-- 5.4. The **Matérn cluster kernel**, the uniform density on the ball of radius `R`. -/
def maternClusterKernel (d : ℕ) (R : ℝ) (x : E d) : ℝ≥0∞ :=
  (volume (Metric.ball (0 : E d) R))⁻¹ * (Metric.ball (0 : E d) R).indicator 1 x

/-- 5.4. **Convolution of Matérn cluster kernels**: `∫ k(x - z) k(y - z) dz` is the volume of
the lens `B(x, R) ∩ B(y, R)` divided by `|B(0, R)|²`. -/
theorem lintegral_maternClusterKernel_mul {d : ℕ} (R : ℝ) (x y : E d) :
    ∫⁻ z, maternClusterKernel d R (x - z) * maternClusterKernel d R (y - z) =
      volume (Metric.ball x R ∩ Metric.ball y R) / volume (Metric.ball (0 : E d) R) ^ 2 := by
  sorry

/-- 5.4. **The planar lens**: for `‖x - y‖ = r < 2R` in the plane,
`|B(x, R) ∩ B(y, R)| = 2R² arccos(r/(2R)) - (r/2)√(4R² - r²)`, and the lens is empty for
`r ≥ 2R`. -/
theorem volume_ball_inter_ball_two (R : ℝ) (x y : E 2) :
    volume (Metric.ball x R ∩ Metric.ball y R) =
      if 2 * R ≤ ‖x - y‖ then 0 else
        ENNReal.ofReal (2 * R ^ 2 * Real.arccos (‖x - y‖ / (2 * R)) -
          ‖x - y‖ / 2 * Real.sqrt (4 * R ^ 2 - ‖x - y‖ ^ 2)) := by
  sorry

end Layer5Kernels

-- Each library declaration that the README names in code font is pinned here by `#check`, so
-- that a rename at a later pin fails in this file rather than leaving a stale name in the README.

#check @ProbabilityTheory.IsGaussianProcess
#check @ProbabilityTheory.poissonMeasure
#check @MeasureTheory.Measure.withDensity
#check @MeasureTheory.Measure.pi
#check @Finpartition
#check @Real.arccos
#check @MeasureTheory.Measure.bind
#check @MeasureTheory.Measure.compProd
#check @MeasureTheory.withDensity_eq_iff_of_sigmaFinite
#check @MeasureTheory.VAddInvariantMeasure
#check @Filter.cocompact
#check @ErgodicVAdd
#check @ProbabilityTheory.HasLaw.integral_mul_mul_mul_sub_multivariateGaussian

end TauCetiRoadmap.SpatialCoxAndClusterProcesses
