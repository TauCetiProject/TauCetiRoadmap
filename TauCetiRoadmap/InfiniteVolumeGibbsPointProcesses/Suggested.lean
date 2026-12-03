module

public import Mathlib
public import TauCeti.InformationTheory.KullbackLeibler.ChainRule
public import TauCeti.InformationTheory.KullbackLeibler.Variational

/-!
# Infinite-volume Gibbs point processes: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). A configuration is a `PointMeasure (E d)` of
SpatialPointProcessFoundations, and a law of a point process on `ℝ^d` is a measure on that
carrier. Translation is the action `x +ᵥ γ = γ.map (· - x)` of SpatialPointProcessFoundations
§7.1, stationarity of a law is Mathlib's `VAddInvariantMeasure` (the foundations' `IsStationary`
of the identity process) and ergodicity Mathlib's `ErgodicVAdd`. Test functions of the DLR and
Georgii–Nguyen–Zessin equations are measurable functions of the underlying `Measure (E d)`, with
Mathlib's σ-algebra on measures. Finite configurations are finite sets, with the σ-algebra
`configMeasurableSpace` (a scoped instance, not Mathlib's `Finset.instMeasurableSpace`), the
Poisson reference law and the Gibbs weight of FiniteGibbsPointProcesses; `localConfig μ Δ` is the
finite set of atoms of `μ` in `Δ`. Energies take values in `WithTop ℝ`; the local energy uses
`∞ - ∞ = 0`; the Gibbs weight at `β = 0` is `1` everywhere. The cubes are `cube d n = [-n, n]^d`.
Every statement that rests on the Georgii–Nguyen–Zessin equation assumes `1 ≤ d`: on `E 0`
Lebesgue measure is a unit point mass, and the Poisson reference law of finite sets forgets
multiplicities there.

Local copies. `expNeg`, `IsIntegerValued`, `IsPoissonRandomMeasure`, `LocallyFiniteMeasure`,
`PointMeasure` with its coercions, the vague topology and its Borel σ-algebra,
`PointMeasure.IsSimple`, `PointMeasure.restrict`, `IsPoissonPointProcess`, `intensity`, `E`,
`unitCube`, the translation action with its supporting lemma, `intensityDensity` and
`palmProbability` are verbatim copies of the definitions of SpatialPointProcessFoundations
(§§1.1–1.3, 2.1, 5.1–5.2, 7.1–7.2 and 8.1), at
their short names in this roadmap's namespace. `toConfig`, `configMeasurableSpace`,
`poissonConfigLaw`, `configLaw`, `PointMeasure.toFinset`, `PointMeasure.ofFinset`,
`areaInteractionDensity`, the four energy predicates, `gibbsWeight`, `gibbsLaw`, `gibbsIntensity`
and `dlrWeight` are verbatim copies of FiniteGibbsPointProcesses (§§1.1–1.2, 4.3 and 5.1–5.3), in
the same section contexts.

The README's headlines without a Lean name, stated there in prose: existence of an
infinite-volume Gibbs measure (3.3); positivity and finiteness of the percolation threshold (4.2);
domination of a Poisson process (5.1); uniqueness of the Widom–Rowlinson model at low activity,
the boundary-condition measures, the two-type and random-cluster representations and the
intensity gap (5.3); and the critical points of the pseudolikelihood (6.3).

Two supporting steps are proved here, not targets: the copied `map_sub_add_eq_map_map_sub`, with
the proof fields of the copied translation action, `PointMeasure.restrict` and
`PointMeasure.ofFinset`, and `measurableSet_cube`, which `cubeEntropy` needs.

The implementation namespace of the README is `TauCeti`; the prototypes live in
`TauCetiRoadmap.InfiniteVolumeGibbsPointProcesses`.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Function InformationTheory
open scoped ENNReal NNReal CompactlySupported Pointwise

attribute [local instance] Classical.propDecidable

namespace TauCetiRoadmap.InfiniteVolumeGibbsPointProcesses

/-! ## Local copies from SpatialPointProcessFoundations -/

section Copies

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §5.2: the negative exponential, with value zero
at infinity. -/
def expNeg (x : ℝ≥0∞) : ℝ≥0 := (EReal.exp (-x.toEReal)).toNNReal

/-- Local copy of SpatialPointProcessFoundations §1.1: a measure is integer-valued if every
measurable set of finite mass has natural-number mass. -/
def IsIntegerValued (μ : Measure X) : Prop :=
  ∀ ⦃A : Set X⦄, MeasurableSet A → μ A < ∞ → ∃ n : ℕ, μ A = n

/-- Local copy of SpatialPointProcessFoundations §5.1: a measurable random measure with independent
Poisson counts on disjoint measurable sets of finite intensity and almost surely infinite counts
on measurable sets of infinite intensity. -/
def IsPoissonRandomMeasure (P : Measure Ω) (N : Ω → Measure X) (Λ : Measure X) : Prop :=
  Measurable N ∧
    (∀ (n : ℕ) (A : Fin n → Set X), (∀ i, MeasurableSet (A i) ∧ Λ (A i) < ∞) →
      Pairwise (Disjoint on A) →
        iIndepFun (fun i ω => N ω (A i)) P ∧
          ∀ i, HasLaw (fun ω => N ω (A i))
            ((poissonMeasure (Λ (A i)).toNNReal).map (Nat.cast : ℕ → ℝ≥0∞)) P)
    ∧ ∀ A, MeasurableSet A → Λ A = ∞ → ∀ᵐ ω ∂P, N ω A = ∞

end Copies

section LocalCopies

/-- Local copy of SpatialPointProcessFoundations §1.1: locally finite measures, finite on compact
sets. -/
def LocallyFiniteMeasure (S : Type*) [TopologicalSpace S] [MeasurableSpace S] :=
  {μ : Measure S // IsFiniteMeasureOnCompacts μ}

/-- Local copy of SpatialPointProcessFoundations §1.1: point measures, the locally finite
integer-valued measures. -/
def PointMeasure (S : Type*) [TopologicalSpace S] [MeasurableSpace S] :=
  {μ : Measure S // IsFiniteMeasureOnCompacts μ ∧ IsIntegerValued μ}

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

instance : CoeOut (LocallyFiniteMeasure S) (Measure S) := ⟨Subtype.val⟩
instance : CoeOut (PointMeasure S) (Measure S) := ⟨Subtype.val⟩

/-- Local copy of SpatialPointProcessFoundations §1.1: a point measure as a locally finite
measure. -/
def PointMeasure.toLocallyFinite (ξ : PointMeasure S) : LocallyFiniteMeasure S := ⟨ξ.1, ξ.2.1⟩

instance : Coe (PointMeasure S) (LocallyFiniteMeasure S) := ⟨PointMeasure.toLocallyFinite⟩

/-- Local copy of SpatialPointProcessFoundations §1.2: the vague topology, the coarsest one
making `μ ↦ ∫ f dμ` continuous for every compactly supported continuous `f`. -/
instance : TopologicalSpace (LocallyFiniteMeasure S) :=
  ⨅ f : C_c(S, ℝ), TopologicalSpace.induced
    (fun μ : LocallyFiniteMeasure S => ∫ x, f x ∂(μ : Measure S)) inferInstance

instance : MeasurableSpace (LocallyFiniteMeasure S) := borel _
instance : BorelSpace (LocallyFiniteMeasure S) := ⟨rfl⟩

/-- Local copy of SpatialPointProcessFoundations §1.2: point measures carry the subspace
topology. -/
instance : TopologicalSpace (PointMeasure S) :=
  TopologicalSpace.induced PointMeasure.toLocallyFinite inferInstance

instance : MeasurableSpace (PointMeasure S) := borel _
instance : BorelSpace (PointMeasure S) := ⟨rfl⟩

/-- Local copy of SpatialPointProcessFoundations §1.1: a point measure is simple when no point
has multiplicity larger than one. -/
def PointMeasure.IsSimple (ξ : PointMeasure S) : Prop := ∀ x, (ξ : Measure S) {x} ≤ 1

/-- Local copy of SpatialPointProcessFoundations §1.3: the restriction of a point measure to a
measurable set. -/
def PointMeasure.restrict (ξ : PointMeasure S) {A : Set S} (hA : MeasurableSet A) :
    PointMeasure S :=
  ⟨(ξ : Measure S).restrict A,
    by
      have : IsFiniteMeasureOnCompacts (ξ : Measure S) := ξ.2.1
      infer_instance,
    fun B hB hfin => by
      rw [Measure.restrict_apply hB] at hfin ⊢
      exact ξ.2.2 (hB.inter hA) hfin⟩

variable {Ω : Type*} [MeasurableSpace Ω]

/-- Local copy of SpatialPointProcessFoundations §5.1: the Poisson property of a point process,
on the point-measure carrier. -/
abbrev IsPoissonPointProcess (P : Measure Ω) (N : Ω → PointMeasure S) (Λ : Measure S) : Prop :=
  IsPoissonRandomMeasure P (fun ω => (N ω : Measure S)) Λ

end LocalCopies

section Laws

variable {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]

/-- Local copy of SpatialPointProcessFoundations §2.1: the intensity measure of a random measure,
`B ↦ 𝔼 N(B)`, as a mixture. -/
def intensity (P : Measure Ω) (N : Ω → Measure X) : Measure X :=
  P.bind N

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
/-- Local copy of SpatialPointProcessFoundations §7.1, a supporting step proved there: translating
by `x + y` is translating by `y`, then by `x`. -/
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

/-- Local copy of SpatialPointProcessFoundations §7.2: the intensity density, the mean mass of a
chosen unit set. -/
def intensityDensity (P : Measure Ω) (Λ : Ω → LocallyFiniteMeasure G) (U : Set G) : ℝ≥0∞ :=
  intensity P (fun ω => (Λ ω : Measure G)) U

end Stationary

section StationaryPalm

variable {Ω : Type*} [MeasurableSpace Ω] {d : ℕ}

/-- Local copy of SpatialPointProcessFoundations §8.1: the stationary Palm probability,
normalized on the unit cube: `P⁰(A) = γ⁻¹ 𝔼 ∫_{[0,1)^d} 1{x +ᵥ N ∈ A} N(dx)`. -/
def palmProbability (P : Measure Ω) (N : Ω → PointMeasure (E d)) :
    Measure (PointMeasure (E d)) :=
  (intensityDensity P (fun ω => (N ω : LocallyFiniteMeasure (E d))) (unitCube d))⁻¹ •
    P.bind fun ω => ((N ω : Measure (E d)).restrict (unitCube d)).map fun x => x +ᵥ N ω

end StationaryPalm

/-! ## Local copies from FiniteGibbsPointProcesses, §§1.1–1.2, 4.3 and 5.1–5.3 -/

section Configurations

variable {S : Type*} [MeasurableSpace S]

/-- Local copy of FiniteGibbsPointProcesses §1.1: the configuration `{x₀, …, x_{n-1}}` of a
tuple. -/
def toConfig {n : ℕ} (x : Fin n → S) : Finset S := Finset.univ.image x

/-- Local copy of FiniteGibbsPointProcesses §1.1: the σ-algebra of finite configurations, final
for every `toConfig`. A scoped instance: Mathlib's global `Finset.instMeasurableSpace` is a
different, coarser σ-algebra (FiniteGibbsPointProcesses, Conventions). -/
scoped instance configMeasurableSpace : MeasurableSpace (Finset S) :=
  ⨅ n : ℕ, MeasurableSpace.map (toConfig (S := S) (n := n)) inferInstance

/-- Local copy of FiniteGibbsPointProcesses §1.2: the Poisson process with intensity `μ|W`, as a
law on configurations. -/
def poissonConfigLaw (μ : Measure S) (W : Set S) : Measure (Finset S) :=
  Measure.sum fun n : ℕ => ((expNeg (μ W) : ℝ≥0∞) / n.factorial) •
    (Measure.pi fun _ : Fin n => μ.restrict W).map toConfig

/-- Local copy of FiniteGibbsPointProcesses §1.2: the law with unnormalised density `h` against
`poissonConfigLaw μ W`, normalised. -/
def configLaw (μ : Measure S) (W : Set S) (h : Finset S → ℝ≥0) : Measure (Finset S) :=
  (poissonConfigLaw μ W).withDensity fun x => (h x : ℝ≥0∞) / ∫⁻ y, h y ∂poissonConfigLaw μ W

end Configurations

section ReferenceLaw

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- Local copy of FiniteGibbsPointProcesses §1.1: the finite set of atoms of a point measure,
empty when it is infinite. -/
def PointMeasure.toFinset (ξ : PointMeasure S) : Finset S :=
  if h : {x : S | 0 < (ξ : Measure S) {x}}.Finite then h.toFinset else ∅

/-- Local copy of FiniteGibbsPointProcesses §1.1: a finite configuration as a point measure, the
sum of the Dirac masses at its points. -/
def PointMeasure.ofFinset (x : Finset S) : PointMeasure S :=
  ⟨∑ ξ ∈ x, Measure.dirac ξ,
    ⟨fun K _ => by
      rw [_root_.sum_apply]
      exact ENNReal.sum_lt_top.2 fun _ _ => measure_lt_top _ _⟩,
    fun A hA _ => ⟨(x.filter (· ∈ A)).card, by
      rw [_root_.sum_apply]
      simp [Measure.dirac_apply' _ hA, Set.indicator_apply]⟩⟩

end ReferenceLaw

section Models

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- Local copy of FiniteGibbsPointProcesses §4.3: the area-interaction function
`β^{n(x)} γ^{-μ(⋃_{ξ ∈ x} B(ξ, R))}`. -/
def areaInteractionDensity (μ : Measure S) (β γ : ℝ≥0) (R : ℝ) (x : Finset S) : ℝ≥0 :=
  β ^ x.card * γ ^ (-(μ (⋃ ξ ∈ x, Metric.closedBall ξ R)).toReal)

end Models

section Gibbs

variable {S : Type*} [MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S]
  [BorelSpace S]

/-- Local copy of FiniteGibbsPointProcesses §5.1: the energy is non-degenerate: `H ∅ < ∞`. -/
def IsNonDegenerate (H : Finset S → WithTop ℝ) : Prop := H ∅ ≠ ⊤

/-- Local copy of FiniteGibbsPointProcesses §5.1: the energy is hereditary: `H x < ∞` gives
`H (x ∖ {ξ}) < ∞`. -/
def IsHereditaryEnergy (H : Finset S → WithTop ℝ) : Prop :=
  ∀ x ξ, H x ≠ ⊤ → H (x.erase ξ) ≠ ⊤

/-- Local copy of FiniteGibbsPointProcesses §5.1: the energy is stable: `H x ≥ A n(x)` for a
constant `A`. -/
def IsStableEnergy (H : Finset S → WithTop ℝ) : Prop :=
  ∃ A : ℝ, ∀ x, ((A * x.card : ℝ) : WithTop ℝ) ≤ H x

/-- Local copy of FiniteGibbsPointProcesses §5.1: the energy is measurable: its finite part and
the set where it is infinite. -/
def IsEnergyMeasurable (H : Finset S → WithTop ℝ) : Prop :=
  Measurable (fun x => (H x).untopD 0) ∧ MeasurableSet {x | H x = ⊤}

/-- Local copy of FiniteGibbsPointProcesses §5.1: the Boltzmann weight `e^{-β H x}`; where
`H x = ⊤` it is `0` for `β ≠ 0` and `1` for `β = 0`. -/
def gibbsWeight (β : ℝ) (H : Finset S → WithTop ℝ) (x : Finset S) : ℝ≥0 :=
  if h : H x = ⊤ then (if β = 0 then 1 else 0) else Real.toNNReal (Real.exp (-β * (H x).untop h))

/-- Local copy of FiniteGibbsPointProcesses §5.1: the finite-volume Gibbs measure
`P^{z,β}_Λ`. -/
def gibbsLaw (μ : Measure S) (Λ : Set S) (z : ℝ≥0) (β : ℝ) (H : Finset S → WithTop ℝ) :
    Measure (Finset S) :=
  configLaw μ Λ fun x => z ^ x.card * gibbsWeight β H x

/-- Local copy of FiniteGibbsPointProcesses §5.2: the Gibbs conditional intensity
`z e^{-β (H (x ∪ {ξ}) - H x)}`, with `∞ - ∞ = 0`. -/
def gibbsIntensity (z : ℝ≥0) (β : ℝ) (H : Finset S → WithTop ℝ) (x : Finset S) (ξ : S) : ℝ≥0 :=
  if H x = ⊤ then z else z * (gibbsWeight β H (insert ξ x) / gibbsWeight β H x)

/-- Local copy of FiniteGibbsPointProcesses §5.3: the DLR weight
`z^{n(y)} e^{-β H_Δ(y ∪ x_{Δᶜ})}` of an inner configuration `y` given the outer configuration of
`x`. -/
def dlrWeight (z : ℝ≥0) (β : ℝ) (H : Finset S → WithTop ℝ) (Δ : Set S) (y x : Finset S) : ℝ≥0 :=
  z ^ y.card * (gibbsWeight β H (y ∪ x.filter (· ∉ Δ)) / gibbsWeight β H (x.filter (· ∉ Δ)))

end Gibbs

/-! ## Layer 1: configurations, the topology of local convergence and specific entropy -/

section LocalTopology

variable {d : ℕ}

/-- 1.1: the finite configuration of the atoms of `μ` in `Δ`; empty when there are infinitely
many. -/
def localConfig (μ : Measure (E d)) (Δ : Set (E d)) : Finset (E d) :=
  if h : {x | x ∈ Δ ∧ 0 < μ {x}}.Finite then h.toFinset else ∅

/-- 1.1: the cube `[-n, n]^d`. -/
def cube (d : ℕ) (n : ℕ) : Set (E d) := {x | ∀ i, x i ∈ Set.Icc (-(n : ℝ)) n}

/-- Supporting step, proved here: the cube is measurable, being closed. -/
theorem measurableSet_cube (d n : ℕ) : MeasurableSet (cube d n) := by
  have : cube d n = ⋂ i : Fin d, (fun x : E d => x i) ⁻¹' Set.Icc (-(n : ℝ)) n := by
    ext x; simp [cube]
  rw [this]
  exact MeasurableSet.iInter fun i =>
    measurableSet_Icc.preimage ((EuclideanSpace.proj i).continuous.measurable)

/-- 1.1: the intensity `E γ([0,1)^d)` of a law of a point process. -/
def lawIntensity (P : Measure (PointMeasure (E d))) : ℝ≥0∞ :=
  ∫⁻ (γ : PointMeasure (E d)), (γ : Measure (E d)) (unitCube d) ∂P

/-- 1.1: the configuration in a measurable window is a measurable function of the point
measure. -/
theorem measurable_localConfig {Δ : Set (E d)} (hΔ : MeasurableSet Δ) :
    Measurable (fun γ : PointMeasure (E d) => localConfig (γ : Measure (E d)) Δ) := by
  sorry

/-- 1.2: a bounded measurable function that depends only on the configuration in some bounded
measurable set. -/
def IsLocalBounded (F : PointMeasure (E d) → ℝ) : Prop :=
  Measurable F ∧ (∃ C : ℝ, ∀ γ, |F γ| ≤ C) ∧
    ∃ Δ : Set (E d), Bornology.IsBounded Δ ∧ MeasurableSet Δ ∧
      ∀ γ γ' : PointMeasure (E d),
        (γ : Measure (E d)).restrict Δ = (γ' : Measure (E d)).restrict Δ → F γ = F γ'

/-- 1.2: the topology of local convergence on laws of point processes, the coarsest topology
making `P ↦ ∫ F dP` continuous for every bounded local `F`. It is not an instance. -/
@[instance_reducible] def lawLocalConvergence (d : ℕ) :
    TopologicalSpace (Measure (PointMeasure (E d))) :=
  ⨅ (F : PointMeasure (E d) → ℝ) (_ : IsLocalBounded F),
    TopologicalSpace.induced (fun P : Measure (PointMeasure (E d)) => ∫ γ, F γ ∂P) inferInstance

/-- 1.3: the relative entropy `I(P_{Λ_n} | π^ζ_{Λ_n})` of the restriction of `P` to the cube
`Λ_n = [-n, n]^d` with respect to the Poisson process of intensity `ζ` on `Λ_n`, both laws on
point measures; the reference law is carried by simple point measures. -/
def cubeEntropy (ζ : ℝ≥0) (P : Measure (PointMeasure (E d))) (n : ℕ) : ℝ≥0∞ :=
  klDiv (P.map fun γ : PointMeasure (E d) => γ.restrict (measurableSet_cube d n))
    ((poissonConfigLaw ((ζ : ℝ≥0∞) • volume) (cube d n)).map PointMeasure.ofFinset)

/-- 1.3: the specific relative entropy of `P` with respect to the Poisson process of intensity
`ζ`, the upper limit of `I(P_{Λ_n} | π^ζ_{Λ_n}) / |Λ_n|` along the cubes `Λ_n = [-n, n]^d`. -/
def specificEntropy (ζ : ℝ≥0) (P : Measure (PointMeasure (E d))) : ℝ≥0∞ :=
  limsup (fun n : ℕ => cubeEntropy ζ P n / volume (cube d n)) atTop

/-- 1.3: on a set of probability measures with bounded cube entropies, the mean number of points
in a bounded set is continuous for the topology of local convergence. -/
theorem continuousOn_lintegral_count (ζ : ℝ≥0) {c : ℕ → ℝ≥0∞} (hc : ∀ k, c k < ∞)
    {Δ : Set (E d)} (hΔ : MeasurableSet Δ) (hΔb : Bornology.IsBounded Δ) :
    @ContinuousOn _ _ (lawLocalConvergence d) _
      (fun P : Measure (PointMeasure (E d)) =>
        ∫⁻ (γ : PointMeasure (E d)), (γ : Measure (E d)) Δ ∂P)
      {P | IsProbabilityMeasure P ∧ ∀ k, cubeEntropy ζ P k ≤ c k} := by
  sorry

/-- 1.3: for a stationary law the limit defining the specific entropy exists and is the
supremum over the cubes. -/
theorem tendsto_specificEntropy (ζ : ℝ≥0) {P : Measure (PointMeasure (E d))}
    [IsProbabilityMeasure P] [VAddInvariantMeasure (E d) (PointMeasure (E d)) P] :
    Tendsto (fun n : ℕ => cubeEntropy ζ P n / volume (cube d n)) atTop
        (𝓝 (specificEntropy ζ P)) ∧
      specificEntropy ζ P = ⨆ n : ℕ, cubeEntropy ζ P (n + 1) / volume (cube d (n + 1)) := by
  sorry

/-- 1.3: the probability measures whose cube entropies are bounded by finite constants form a
compact set for the topology of local convergence. -/
theorem isCompact_setOf_cubeEntropy_le (ζ : ℝ≥0) {c : ℕ → ℝ≥0∞} (hc : ∀ k, c k < ∞) :
    @IsCompact _ (lawLocalConvergence d)
      {P : Measure (PointMeasure (E d)) |
        IsProbabilityMeasure P ∧ ∀ k, cubeEntropy ζ P k ≤ c k} := by
  sorry

/-- 1.3: the level sets of the specific entropy among stationary laws are compact for the
topology of local convergence. -/
theorem isCompact_specificEntropy_le (ζ : ℝ≥0) {c : ℝ≥0∞} (hc : c < ∞) :
    @IsCompact _ (lawLocalConvergence d)
      {P : Measure (PointMeasure (E d)) | IsProbabilityMeasure P ∧
        VAddInvariantMeasure (E d) (PointMeasure (E d)) P ∧ specificEntropy ζ P ≤ c} := by
  sorry

end LocalTopology

/-! ## Layer 2: ergodic theorems for stationary point processes -/

section Ergodic

variable {d : ℕ}

/-- 2.1: the σ-algebra of translation-invariant events. -/
@[instance_reducible] def translationInvariants (d : ℕ) : MeasurableSpace (PointMeasure (E d)) :=
  ⨅ x : E d, MeasurableSpace.invariants (fun γ : PointMeasure (E d) => x +ᵥ γ)

/-- 2.1: for a stationary point process of finite intensity, `γ([-n, n]^d) / (2n)^d` converges
almost surely and in `L¹` to the conditional expectation of `γ([0,1)^d)` given the invariant
σ-algebra. -/
theorem tendsto_count_div_volume_cube {P : Measure (PointMeasure (E d))} [IsProbabilityMeasure P]
    [VAddInvariantMeasure (E d) (PointMeasure (E d)) P] (hfin : lawIntensity P < ∞) :
    (∀ᵐ (γ : PointMeasure (E d)) ∂P, Tendsto (fun n : ℕ =>
        ((γ : Measure (E d)) (cube d n)).toReal / (volume (cube d n)).toReal) atTop
        (𝓝 (condExp (translationInvariants d) P
          (fun γ : PointMeasure (E d) => ((γ : Measure (E d)) (unitCube d)).toReal) γ))) ∧
      Tendsto (fun n : ℕ => eLpNorm (fun γ : PointMeasure (E d) =>
        ((γ : Measure (E d)) (cube d n)).toReal / (volume (cube d n)).toReal -
          condExp (translationInvariants d) P
            (fun γ : PointMeasure (E d) => ((γ : Measure (E d)) (unitCube d)).toReal) γ) 1 P)
        atTop (𝓝 0) := by
  sorry

/-- 2.2: in the ergodic case the limit is the intensity. -/
theorem tendsto_count_div_volume_of_ergodic {P : Measure (PointMeasure (E d))}
    [IsProbabilityMeasure P] [VAddInvariantMeasure (E d) (PointMeasure (E d)) P]
    (herg : ErgodicVAdd (E d) (PointMeasure (E d)) P) (hfin : lawIntensity P < ∞) :
    (∀ᵐ (γ : PointMeasure (E d)) ∂P, Tendsto (fun n : ℕ =>
        ((γ : Measure (E d)) (cube d n)).toReal / (volume (cube d n)).toReal) atTop
        (𝓝 (lawIntensity P).toReal)) ∧
      Tendsto (fun n : ℕ => eLpNorm (fun γ : PointMeasure (E d) =>
        ((γ : Measure (E d)) (cube d n)).toReal / (volume (cube d n)).toReal -
          (lawIntensity P).toReal) 1 P) atTop (𝓝 0) := by
  sorry

/-- 2.3: for a compact convex window `W` with nonempty interior and scales `a n → ∞`, the window
averages `γ(a_n W) / |a_n W|` converge in `L¹` to the conditional intensity. -/
theorem tendsto_count_div_volume {P : Measure (PointMeasure (E d))} [IsProbabilityMeasure P]
    [VAddInvariantMeasure (E d) (PointMeasure (E d)) P] (hfin : lawIntensity P < ∞)
    {W : Set (E d)} (hWc : Convex ℝ W) (hWk : IsCompact W) (hWi : (interior W).Nonempty)
    {a : ℕ → ℝ} (ha : Tendsto a atTop atTop) :
    Tendsto (fun n : ℕ => eLpNorm (fun γ : PointMeasure (E d) =>
        ((γ : Measure (E d)) (a n • W)).toReal / (volume (a n • W)).toReal -
          condExp (translationInvariants d) P
            (fun γ : PointMeasure (E d) => ((γ : Measure (E d)) (unitCube d)).toReal) γ) 1 P)
      atTop (𝓝 0) := by
  sorry

/-- 2.3: for increasing scales and a window with the origin in its interior the window averages
also converge almost surely. -/
theorem ae_tendsto_count_smul_div {P : Measure (PointMeasure (E d))} [IsProbabilityMeasure P]
    [VAddInvariantMeasure (E d) (PointMeasure (E d)) P] (hfin : lawIntensity P < ∞)
    {W : Set (E d)} (hWc : Convex ℝ W) (hWk : IsCompact W) (hW0 : (0 : E d) ∈ interior W)
    {a : ℕ → ℝ} (ham : Monotone a) (ha : Tendsto a atTop atTop) :
    ∀ᵐ (γ : PointMeasure (E d)) ∂P, Tendsto (fun n : ℕ =>
        ((γ : Measure (E d)) (a n • W)).toReal / (volume (a n • W)).toReal) atTop
        (𝓝 (condExp (translationInvariants d) P
          (fun γ : PointMeasure (E d) => ((γ : Measure (E d)) (unitCube d)).toReal) γ)) := by
  sorry

/-- 2.4: Palm sums of an ergodic point process of finite intensity:
`|Λ_n|⁻¹ ∫_{Λ_n} g(x +ᵥ γ) γ(dx)` converges almost surely to the intensity times the Palm mean
of `g`. -/
theorem tendsto_palmSum_div_volume {P : Measure (PointMeasure (E d))} [IsProbabilityMeasure P]
    [VAddInvariantMeasure (E d) (PointMeasure (E d)) P]
    (herg : ErgodicVAdd (E d) (PointMeasure (E d)) P) (hfin : lawIntensity P < ∞)
    {g : Measure (E d) → ℝ≥0∞} (hg : Measurable g) :
    ∀ᵐ (γ : PointMeasure (E d)) ∂P, Tendsto (fun n : ℕ =>
        (∫⁻ x in cube d n, g ((γ : Measure (E d)).map (· - x)) ∂(γ : Measure (E d))) /
          volume (cube d n)) atTop
        (𝓝 (lawIntensity P * ∫⁻ η, g (η : Measure (E d)) ∂palmProbability P id)) := by
  sorry

end Ergodic

/-! ## Layer 3: infinite-volume Gibbs measures -/

section InfiniteGibbs

variable {d : ℕ}

/-- 3.1: the local energy `H(x ∪ {ξ}) - H(x)` of a point `ξ` in a finite configuration `x`,
with `∞ - ∞ = 0`. The configuration comes first. -/
def localEnergy (H : Finset (E d) → WithTop ℝ) (x : Finset (E d)) (ξ : E d) : WithTop ℝ :=
  if H x = ⊤ then 0 else if h : H (insert ξ x) = ⊤ then ⊤ else
    (((H (insert ξ x)).untop h - (H x).untopD 0 : ℝ) : WithTop ℝ)

/-- 3.1: the Boltzmann factor `e^{-β e}`, with `e^{-β ∞} = 0` for `β ≠ 0` and `1` for
`β = 0`. -/
def boltzmann (β : ℝ) (e : WithTop ℝ) : ℝ :=
  if h : e = ⊤ then (if β = 0 then 1 else 0) else Real.exp (-β * e.untop h)

/-- 3.1: the local energy `h(ξ, μ)` of a point in an infinite configuration, computed from the
atoms of `μ` within distance `R` of `ξ`. -/
def infLocalEnergy (H : Finset (E d) → WithTop ℝ) (R : ℝ) (μ : Measure (E d)) (ξ : E d) :
    WithTop ℝ :=
  localEnergy H (localConfig μ (Metric.closedBall ξ R)) ξ

/-- 3.1: `H` has finite range `R`: at every configuration of finite energy, the local energy of a
point depends only on the points within distance `R` of it. -/
def IsFiniteRange (H : Finset (E d) → WithTop ℝ) (R : ℝ) : Prop :=
  ∀ x ξ, ξ ∉ x → H x ≠ ⊤ → localEnergy H x ξ = localEnergy H (x.filter fun η => dist ξ η ≤ R) ξ

/-- 3.1: `H` is translation invariant. -/
def IsTranslationInvariant (H : Finset (E d) → WithTop ℝ) : Prop :=
  ∀ x v, H (x.image (· + v)) = H x

/-- 3.1: for a hereditary energy of finite range `R`, the DLR weight on `Δ` depends on the outer
configuration only through its points in the closed `R`-thickening of `Δ`. -/
theorem dlrWeight_filter_cthickening {H : Finset (E d) → WithTop ℝ} {R : ℝ}
    (hher : IsHereditaryEnergy H) (hfr : IsFiniteRange H R) (z : ℝ≥0) (β : ℝ)
    {Δ : Set (E d)} {y x : Finset (E d)} (hy : ∀ ξ ∈ y, ξ ∈ Δ)
    (hx : H (x.filter (· ∉ Δ)) ≠ ⊤) :
    dlrWeight z β H Δ y x = dlrWeight z β H Δ y (x.filter (· ∈ Metric.cthickening R Δ)) := by
  sorry

/-- 3.2: `P` is an infinite-volume Gibbs measure with activity `z`, inverse temperature `β`,
range `R` and energy `H`: a stationary probability measure satisfying the DLR equation on every
bounded measurable set of positive volume, in integrated form. -/
def IsInfiniteGibbs (P : Measure (PointMeasure (E d))) (z : ℝ≥0) (β R : ℝ)
    (H : Finset (E d) → WithTop ℝ) : Prop :=
  IsProbabilityMeasure P ∧ VAddInvariantMeasure (E d) (PointMeasure (E d)) P ∧
    ∀ Δ : Set (E d), MeasurableSet Δ → Bornology.IsBounded Δ → 0 < volume Δ →
      ∀ F : Measure (E d) → ℝ≥0∞, Measurable F →
        ∫⁻ (γ : PointMeasure (E d)), F (γ : Measure (E d)) ∂P = ∫⁻ γ,
          (∫⁻ y, F ((∑ ξ ∈ y, Measure.dirac ξ) + (γ : Measure (E d)).restrict Δᶜ) *
              (dlrWeight z β H Δ y (localConfig (γ : Measure (E d)) (Metric.cthickening R Δ)) :
                ℝ≥0∞) ∂poissonConfigLaw volume Δ) /
            ∫⁻ y, (dlrWeight z β H Δ y
              (localConfig (γ : Measure (E d)) (Metric.cthickening R Δ)) : ℝ≥0∞)
              ∂poissonConfigLaw volume Δ ∂P

/-- 3.2: an infinite-volume Gibbs measure is carried by simple configurations. -/
theorem ae_isSimple_of_isInfiniteGibbs {P : Measure (PointMeasure (E d))} {z : ℝ≥0} {β R : ℝ}
    {H : Finset (E d) → WithTop ℝ} (hP : IsInfiniteGibbs P z β R H) :
    ∀ᵐ (γ : PointMeasure (E d)) ∂P, PointMeasure.IsSimple γ := by
  sorry

/-- 3.3: the stationarised finite-volume Gibbs measure on `[-n, n]^d`, the finite-volume Gibbs
configuration shifted by a uniform point of the cube. -/
def stationarisedGibbs (z : ℝ≥0) (β : ℝ) (H : Finset (E d) → WithTop ℝ) (n : ℕ) :
    Measure (PointMeasure (E d)) :=
  (volume (cube d n))⁻¹ • (volume.restrict (cube d n)).bind fun u =>
    (gibbsLaw volume (cube d n) z β H).map fun x => u +ᵥ PointMeasure.ofFinset x

/-- 3.3: the entropy bound `I(P^{z,β}_Λ | π^ζ_Λ) ≤ ζ |Λ| + β H(∅)` with `ζ = z e^{-β A}` for a
stability constant `A`. -/
theorem klDiv_gibbsLaw_le {H : Finset (E d) → WithTop ℝ} (hnd : IsNonDegenerate H) {A : ℝ}
    (hA : ∀ x, ((A * x.card : ℝ) : WithTop ℝ) ≤ H x) (hHm : IsEnergyMeasurable H) {z : ℝ≥0}
    (hz : 0 < z) {β : ℝ} (hβ : 0 ≤ β) {Λ : Set (E d)} (hΛm : MeasurableSet Λ)
    (hΛ : volume Λ ≠ ∞) :
    klDiv (gibbsLaw volume Λ z β H)
        (poissonConfigLaw ((Real.toNNReal (z * Real.exp (-β * A)) : ℝ≥0∞) • volume) Λ) ≤
      (Real.toNNReal (z * Real.exp (-β * A)) : ℝ≥0∞) * volume Λ +
        ENNReal.ofReal (β * (H ∅).untopD 0) := by
  sorry

/-- 3.3: the stationarised Gibbs measures have a cluster point for the topology of local
convergence. -/
theorem exists_mapClusterPt_stationarisedGibbs {H : Finset (E d) → WithTop ℝ}
    (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H) (hst : IsStableEnergy H)
    (hHm : IsEnergyMeasurable H) (z : ℝ≥0) {β : ℝ} (hβ : 0 ≤ β) :
    ∃ P : Measure (PointMeasure (E d)),
      @MapClusterPt _ (lawLocalConvergence d) _ P atTop (stationarisedGibbs z β H) := by
  sorry

/-- 3.3: every cluster point of the stationarised Gibbs measures is an infinite-volume Gibbs
measure. -/
theorem isInfiniteGibbs_of_mapClusterPt {H : Finset (E d) → WithTop ℝ} {R : ℝ} (hR : 0 < R)
    (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H) (hst : IsStableEnergy H)
    (hHm : IsEnergyMeasurable H) (hti : IsTranslationInvariant H) (hfr : IsFiniteRange H R)
    (z : ℝ≥0) {β : ℝ} (hβ : 0 ≤ β) {P : Measure (PointMeasure (E d))}
    (hP : @MapClusterPt _ (lawLocalConvergence d) _ P atTop (stationarisedGibbs z β H)) :
    IsInfiniteGibbs P z β R H := by
  sorry

/-- 3.4: for `d ≥ 1`, every infinite-volume Gibbs measure satisfies the Georgii–Nguyen–Zessin
equation `E ∑_{ξ ∈ γ} f(ξ, γ - δ_ξ) = z E ∫ f(ξ, γ) e^{-β h(ξ, γ)} dξ`; no stability is
needed. -/
theorem gnz_of_isInfiniteGibbs (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R : ℝ} (hR : 0 < R)
    (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H) (hHm : IsEnergyMeasurable H)
    (hfr : IsFiniteRange H R) {z : ℝ≥0} {β : ℝ} (hβ : 0 ≤ β)
    {P : Measure (PointMeasure (E d))} (hP : IsInfiniteGibbs P z β R H)
    (f : E d → Measure (E d) → ℝ≥0∞) (hf : Measurable (uncurry f)) :
    ∫⁻ (γ : PointMeasure (E d)),
        ∫⁻ ξ, f ξ ((γ : Measure (E d)) - Measure.dirac ξ) ∂(γ : Measure (E d)) ∂P =
      (z : ℝ≥0∞) * ∫⁻ (γ : PointMeasure (E d)), ∫⁻ ξ, f ξ (γ : Measure (E d)) *
        ENNReal.ofReal (boltzmann β (infLocalEnergy H R (γ : Measure (E d)) ξ)) ∂volume ∂P := by
  sorry

/-- 3.4: for `d ≥ 1` and a stable energy, a stationary probability measure is an infinite-volume
Gibbs measure if and only if it satisfies the Georgii–Nguyen–Zessin equation
`E ∑_{ξ ∈ γ} f(ξ, γ - δ_ξ) = z E ∫ f(ξ, γ) e^{-β h(ξ, γ)} dξ`. -/
theorem isInfiniteGibbs_iff_gnz (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R : ℝ} (hR : 0 < R)
    (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H) (hst : IsStableEnergy H)
    (hHm : IsEnergyMeasurable H) (hfr : IsFiniteRange H R) (z : ℝ≥0) {β : ℝ} (hβ : 0 ≤ β)
    {P : Measure (PointMeasure (E d))} [IsProbabilityMeasure P]
    [VAddInvariantMeasure (E d) (PointMeasure (E d)) P] :
    IsInfiniteGibbs P z β R H ↔
      ∀ f : E d → Measure (E d) → ℝ≥0∞, Measurable (uncurry f) →
        ∫⁻ (γ : PointMeasure (E d)),
            ∫⁻ ξ, f ξ ((γ : Measure (E d)) - Measure.dirac ξ) ∂(γ : Measure (E d)) ∂P =
          (z : ℝ≥0∞) * ∫⁻ (γ : PointMeasure (E d)), ∫⁻ ξ, f ξ (γ : Measure (E d)) *
            ENNReal.ofReal (boltzmann β (infLocalEnergy H R (γ : Measure (E d)) ξ)) ∂volume ∂P := by
  sorry

/-- 3.4: for `d ≥ 1`, a lower bound `C` on the local energy bounds the intensity by
`z e^{-β C}`. -/
theorem lawIntensity_le_of_localEnergy_ge (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R C : ℝ}
    (hR : 0 < R) (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H)
    (hHm : IsEnergyMeasurable H) (hfr : IsFiniteRange H R)
    (hC : ∀ x ξ, ξ ∉ x → H x ≠ ⊤ → (C : WithTop ℝ) ≤ localEnergy H x ξ)
    {z : ℝ≥0} {β : ℝ} (hβ : 0 ≤ β) {P : Measure (PointMeasure (E d))}
    (hP : IsInfiniteGibbs P z β R H) :
    lawIntensity P ≤ (z : ℝ≥0∞) * ENNReal.ofReal (Real.exp (-(β * C))) := by
  sorry

/-- 3.4: the hard-core energy, `0` when all distinct points are more than `R` apart and `∞`
otherwise. -/
def hardCoreEnergy (R : ℝ) (x : Finset (E d)) : WithTop ℝ :=
  if ∀ ξ ∈ x, ∀ η ∈ x, ξ ≠ η → R < dist ξ η then 0 else ⊤

/-- 3.4: the hard-core Gibbs process for `d ≥ 1`: its intensity is `z` times the probability of
no point in `B(0, R)`, and `z / (1 + z |B(0, R)|) ≤ ρ ≤ z`. -/
theorem hardCore_intensity (hd : 1 ≤ d) {R : ℝ} (hR : 0 < R) {z : ℝ≥0} {β : ℝ} (hβ : 0 < β)
    {P : Measure (PointMeasure (E d))} (hP : IsInfiniteGibbs P z β R (hardCoreEnergy R)) :
    lawIntensity P =
        z * P {γ : PointMeasure (E d) | (γ : Measure (E d)) (Metric.closedBall 0 R) = 0} ∧
      (z : ℝ≥0∞) / (1 + z * volume (Metric.closedBall (0 : E d) R)) ≤ lawIntensity P ∧
        lawIntensity P ≤ z := by
  sorry

/-- 3.5: the `J`-function identity of a stationary Gibbs process in product form, for `d ≥ 1`
and a translation-invariant energy: `ρ P⁰(γ(B(0, r)) = 1) = E[λ*(γ, 0); γ(B(0, r)) = 0]`. -/
theorem jFunction_gibbs (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R : ℝ} (hR : 0 < R)
    (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H) (hHm : IsEnergyMeasurable H)
    (hti : IsTranslationInvariant H) (hfr : IsFiniteRange H R) {z : ℝ≥0} {β : ℝ} (hβ : 0 ≤ β)
    {P : Measure (PointMeasure (E d))} (hP : IsInfiniteGibbs P z β R H)
    (hρ0 : 0 < lawIntensity P) (hρ : lawIntensity P < ∞) {r : ℝ} (hr : 0 ≤ r) :
    lawIntensity P *
        palmProbability P id
          {γ : PointMeasure (E d) | (γ : Measure (E d)) (Metric.closedBall 0 r) = 1} =
      ∫⁻ γ in {γ : PointMeasure (E d) | (γ : Measure (E d)) (Metric.closedBall 0 r) = 0},
        (z : ℝ≥0∞) * ENNReal.ofReal (boltzmann β (infLocalEnergy H R (γ : Measure (E d)) 0))
        ∂P := by
  sorry

/-- 3.5: beyond the range, `J` is constant: for `r ≥ R`,
`ρ P⁰(γ(B(0, r)) = 1) = λ*(∅, 0) P(γ(B(0, r)) = 0)`. -/
theorem jFunction_gibbs_of_range_le (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R : ℝ}
    (hR : 0 < R) (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H)
    (hHm : IsEnergyMeasurable H) (hti : IsTranslationInvariant H) (hfr : IsFiniteRange H R)
    {z : ℝ≥0} {β : ℝ} (hβ : 0 ≤ β) {P : Measure (PointMeasure (E d))}
    (hP : IsInfiniteGibbs P z β R H) (hρ0 : 0 < lawIntensity P) (hρ : lawIntensity P < ∞)
    {r : ℝ} (hr : R ≤ r) :
    lawIntensity P *
        palmProbability P id
          {γ : PointMeasure (E d) | (γ : Measure (E d)) (Metric.closedBall 0 r) = 1} =
      (gibbsIntensity z β H ∅ 0 : ℝ≥0∞) *
        P {γ : PointMeasure (E d) | (γ : Measure (E d)) (Metric.closedBall 0 r) = 0} := by
  sorry

end InfiniteGibbs

/-! ## Layer 4: percolation of the Poisson Boolean model -/

section Percolation

variable {d : ℕ}

/-- 4.1: the union of closed balls of radius `r` around the points of `γ` has an unbounded
connected component, in the form of an infinite chain of distinct atoms with consecutive
distances at most `2r`. -/
def Percolates (r : ℝ) (γ : PointMeasure (E d)) : Prop :=
  ∃ s : ℕ → E d, Injective s ∧ (∀ n, (γ : Measure (E d)) {s n} ≠ 0) ∧
    ∀ n, dist (s n) (s (n + 1)) ≤ 2 * r

/-- 4.1: the percolation threshold of the Poisson Boolean model with radius `r`, the infimum of
the intensities at which the Poisson process percolates with positive probability. -/
def criticalIntensityAt (d : ℕ) (r : ℝ) : ℝ≥0∞ :=
  sInf (((↑) : ℝ≥0 → ℝ≥0∞) '' {z : ℝ≥0 | ∃ Q : Measure (PointMeasure (E d)),
    IsPoissonPointProcess Q id ((z : ℝ≥0∞) • volume) ∧
      0 < Q {γ : PointMeasure (E d) | Percolates r γ}})

/-- 4.1: the percolation threshold `z_d` for radius `1/2`. -/
def criticalIntensity (d : ℕ) : ℝ≥0∞ := criticalIntensityAt d (1 / 2)

/-- 4.1: percolation is a measurable event. -/
theorem measurableSet_percolates (r : ℝ) :
    MeasurableSet {γ : PointMeasure (E d) | Percolates r γ} := by
  sorry

/-- 4.1: the zero-one law and the two phases: a Poisson process of intensity `z` percolates
with probability `0` or `1`; with probability `0` below `z_d` and `1` above. -/
theorem poisson_percolates_zero_one {z : ℝ≥0} {Q : Measure (PointMeasure (E d))}
    (hQ : IsPoissonPointProcess Q id ((z : ℝ≥0∞) • volume)) :
    (Q {γ : PointMeasure (E d) | Percolates (1 / 2) γ} = 0 ∨
        Q {γ : PointMeasure (E d) | Percolates (1 / 2) γ} = 1) ∧
      ((z : ℝ≥0∞) < criticalIntensity d → Q {γ : PointMeasure (E d) | Percolates (1 / 2) γ} = 0) ∧
        (criticalIntensity d < z → Q {γ : PointMeasure (E d) | Percolates (1 / 2) γ} = 1) := by
  sorry

/-- 4.1: scaling: the threshold for radius `r` is `z_d / (2r)^d`. -/
theorem criticalIntensityAt_eq {r : ℝ} (hr : 0 < r) :
    criticalIntensityAt d r = criticalIntensity d / ENNReal.ofReal ((2 * r) ^ d) := by
  sorry

/-- 4.2: the branching bound `z_d ≥ 1 / |B(0, 1)|`. -/
theorem inv_volume_ball_le_criticalIntensity :
    (volume (Metric.closedBall (0 : E d) 1))⁻¹ ≤ criticalIntensity d := by
  sorry

/-- 4.2: on the line the Boolean model never percolates. -/
theorem criticalIntensity_one : criticalIntensity 1 = ∞ := by
  sorry

/-- 4.2: comparison with bond percolation on a planar square lattice:
`z_d ≤ log 3 · max(4, 2√d)^d` for `d ≥ 2`. -/
theorem criticalIntensity_le (hd : 2 ≤ d) :
    criticalIntensity d ≤ ENNReal.ofReal (Real.log 3 * max 4 (2 * Real.sqrt d) ^ d) := by
  sorry

end Percolation

/-! ## Layer 5: uniqueness and the Widom–Rowlinson phase transition -/

section Uniqueness

variable {d : ℕ}

/-- 5.1: stochastic domination by a Poisson process, for `d ≥ 1`: when the local energy is
bounded below by `C`, the DLR law on `Δ` with outer configuration `c` is the first marginal of a
coupling with the Poisson law of intensity `z e^{-β C}` that is carried by pairs `x ⊆ y`. -/
theorem exists_coupling_subset_poisson (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ}
    (hher : IsHereditaryEnergy H) (hHm : IsEnergyMeasurable H) {C : ℝ}
    (hC : ∀ x ξ, ξ ∉ x → H x ≠ ⊤ → (C : WithTop ℝ) ≤ localEnergy H x ξ) (z : ℝ≥0) {β : ℝ}
    (hβ : 0 ≤ β) {Δ : Set (E d)} (hΔ : MeasurableSet Δ) (hΔb : Bornology.IsBounded Δ)
    {c : Finset (E d)} (hc : H c ≠ ⊤) (hcΔ : ∀ ξ ∈ c, ξ ∉ Δ) :
    ∃ π : Measure (Finset (E d) × Finset (E d)),
      π.map Prod.fst = configLaw volume Δ (fun y => dlrWeight z β H Δ y c) ∧
        π.map Prod.snd =
          poissonConfigLaw (((z : ℝ≥0∞) * ENNReal.ofReal (Real.exp (-(β * C)))) • volume) Δ ∧
          ∀ᵐ p ∂π, p.1 ⊆ p.2 := by
  sorry

/-- 5.2: uniqueness by disagreement percolation: for an energy of finite range `R` with local
energy bounded below by `C`, there is at most one infinite-volume Gibbs measure when
`z < z_d e^{C β} / R^d`. -/
theorem isInfiniteGibbs_unique {H : Finset (E d) → WithTop ℝ} {R C : ℝ} (hR : 0 < R)
    (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H) (hHm : IsEnergyMeasurable H)
    (hfr : IsFiniteRange H R)
    (hC : ∀ x ξ, ξ ∉ x → H x ≠ ⊤ → (C : WithTop ℝ) ≤ localEnergy H x ξ) {z : ℝ≥0}
    {β : ℝ} (hβ : 0 ≤ β)
    (hsmall : (z : ℝ≥0∞) < criticalIntensity d * ENNReal.ofReal (Real.exp (C * β) / R ^ d))
    {P P' : Measure (PointMeasure (E d))} (hP : IsInfiniteGibbs P z β R H)
    (hP' : IsInfiniteGibbs P' z β R H) : P = P' := by
  sorry

/-- 5.3: the Widom–Rowlinson (area) energy `H(x) = |⋃_{ξ ∈ x} B(ξ, R)|`. -/
def widomRowlinsonEnergy (R : ℝ) (x : Finset (E d)) : WithTop ℝ :=
  ((volume (⋃ ξ ∈ x, Metric.closedBall ξ R)).toReal : WithTop ℝ)

/-- 5.3: the Widom–Rowlinson energy is a non-degenerate, hereditary, stable, measurable,
translation-invariant energy of range `2R` with non-negative local energy, and its Gibbs weight
at `β = z` is the area-interaction density with parameters `z` and `e^z`. -/
theorem widomRowlinson_properties {R : ℝ} (hR : 0 < R) :
    IsNonDegenerate (widomRowlinsonEnergy (d := d) R) ∧
      IsHereditaryEnergy (widomRowlinsonEnergy (d := d) R) ∧
      IsStableEnergy (widomRowlinsonEnergy (d := d) R) ∧
      IsEnergyMeasurable (widomRowlinsonEnergy (d := d) R) ∧
      IsTranslationInvariant (widomRowlinsonEnergy (d := d) R) ∧
      IsFiniteRange (widomRowlinsonEnergy (d := d) R) (2 * R) ∧
      (∀ (x : Finset (E d)) ξ, 0 ≤ localEnergy (widomRowlinsonEnergy R) x ξ) ∧
      ∀ (z : ℝ≥0) (x : Finset (E d)),
        z ^ x.card * gibbsWeight z (widomRowlinsonEnergy R) x =
          areaInteractionDensity volume z (Real.toNNReal (Real.exp z)) R x := by
  sorry

/-- 5.3: the Widom–Rowlinson phase transition: for `d ≥ 2` and `z = β` large there are two
infinite-volume Gibbs measures with different intensities. -/
theorem widomRowlinson_phase_transition (hd : 2 ≤ d) {R : ℝ} (hR : 0 < R) :
    ∃ z₀ : ℝ≥0, ∀ z : ℝ≥0, z₀ ≤ z → ∃ P P' : Measure (PointMeasure (E d)),
      IsInfiniteGibbs P z z (2 * R) (widomRowlinsonEnergy R) ∧
        IsInfiniteGibbs P' z z (2 * R) (widomRowlinsonEnergy R) ∧
          lawIntensity P ≠ lawIntensity P' := by
  sorry

end Uniqueness

/-! ## Layer 6: Takacs–Fiksel and pseudolikelihood estimation -/

section Estimation

variable {d : ℕ}

/-- 6.1: the Takacs–Fiksel contrast of a test function `f` of the configuration seen from a
point: `C_Λ(f, γ) = ∑_{ξ ∈ γ ∩ Λ} f(τ_ξ(γ - δ_ξ)) - z ∫_Λ e^{-β h(ξ, γ)} f(τ_ξ γ) dξ`. -/
def takacsFiksel (z β R : ℝ) (H : Finset (E d) → WithTop ℝ) (Λ : Set (E d))
    (f : Measure (E d) → ℝ) (γ : PointMeasure (E d)) : ℝ :=
  ∑ ξ ∈ localConfig (γ : Measure (E d)) Λ,
      f (((γ : Measure (E d)) - Measure.dirac ξ).map (· - ξ)) -
    z * ∫ ξ in Λ, boltzmann β (infLocalEnergy H R (γ : Measure (E d)) ξ) *
      f ((γ : Measure (E d)).map (· - ξ))

/-- 6.1: for `d ≥ 1`, at the true parameters the Takacs–Fiksel contrast has mean zero. -/
theorem integral_takacsFiksel (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R : ℝ} (hR : 0 < R)
    (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H) (hHm : IsEnergyMeasurable H)
    (hfr : IsFiniteRange H R) {z : ℝ≥0} {β : ℝ} (hβ : 0 ≤ β)
    {P : Measure (PointMeasure (E d))} (hP : IsInfiniteGibbs P z β R H) {Λ : Set (E d)}
    (hΛm : MeasurableSet Λ) (hΛ : Bornology.IsBounded Λ) {f : Measure (E d) → ℝ}
    (hf : Measurable f)
    (hfi : ∫⁻ (γ : PointMeasure (E d)), ∫⁻ ξ in Λ, ‖f ((γ : Measure (E d)).map (· - ξ))‖ₑ *
      ENNReal.ofReal (boltzmann β (infLocalEnergy H R (γ : Measure (E d)) ξ)) ∂volume ∂P < ∞) :
    ∫ (γ : PointMeasure (E d)), takacsFiksel z β R H Λ f γ ∂P = 0 := by
  sorry

/-- 6.1: ergodic limit of the contrast for `d ≥ 1` and a compact `D` containing the true
parameters `(z*, β*)`: almost surely, for every `θ ∈ D`,
`C_{Λ_n}(f, γ) / |Λ_n| → z* E[f(γ) e^{-β* h(0, γ)}] - z E[f(γ) e^{-β h(0, γ)}]`. -/
theorem tendsto_takacsFiksel_div_volume (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R : ℝ}
    (hR : 0 < R) (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H)
    (hHm : IsEnergyMeasurable H) (hti : IsTranslationInvariant H) (hfr : IsFiniteRange H R)
    {zs : ℝ≥0} {βs : ℝ} (hβs : 0 ≤ βs) {P : Measure (PointMeasure (E d))}
    (hP : IsInfiniteGibbs P zs βs R H) (herg : ErgodicVAdd (E d) (PointMeasure (E d)) P)
    {D : Set (ℝ × ℝ)} (hDc : IsCompact D) (hDsub : D ⊆ Set.Ici 0 ×ˢ Set.Ici 0)
    (hθs : ((zs : ℝ), βs) ∈ D) {f : Measure (E d) → ℝ} (hf : Measurable f)
    (hfin : ∀ᵐ (γ : PointMeasure (E d)) ∂P, infLocalEnergy H R (γ : Measure (E d)) 0 ≠ ⊤)
    (hint : ∫⁻ (γ : PointMeasure (E d)), ‖f γ‖ₑ *
      (1 + ‖(infLocalEnergy H R (γ : Measure (E d)) 0).untopD 0‖ₑ) *
      ⨆ θ ∈ D, ENNReal.ofReal (boltzmann θ.2 (infLocalEnergy H R (γ : Measure (E d)) 0))
        ∂P < ∞) :
    ∀ᵐ (γ : PointMeasure (E d)) ∂P, ∀ θ ∈ D, Tendsto (fun n : ℕ =>
      takacsFiksel θ.1 θ.2 R H (cube d n) f γ / (volume (cube d n)).toReal) atTop
      (𝓝 (∫ (γ' : PointMeasure (E d)), f γ' *
        (zs * boltzmann βs (infLocalEnergy H R (γ' : Measure (E d)) 0) -
        θ.1 * boltzmann θ.2 (infLocalEnergy H R (γ' : Measure (E d)) 0)) ∂P)) := by
  sorry

/-- 6.2: strong consistency of the Takacs–Fiksel estimator for `d ≥ 1`: every minimiser over a
compact `D ⊆ (0, ∞) × [0, ∞)` of `∑_k C_{Λ_n}(f_k, γ)²`, for each `n` at almost every `γ`,
converges almost surely to the true parameters. -/
theorem takacsFiksel_consistent (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R : ℝ} (hR : 0 < R)
    (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H) (hHm : IsEnergyMeasurable H)
    (hti : IsTranslationInvariant H) (hfr : IsFiniteRange H R)
    {D : Set (ℝ × ℝ)} (hDc : IsCompact D) (hDsub : D ⊆ Set.Ioi 0 ×ˢ Set.Ici 0) {θs : ℝ × ℝ}
    (hθs : θs ∈ D) {P : Measure (PointMeasure (E d))}
    (hP : IsInfiniteGibbs P (Real.toNNReal θs.1) θs.2 R H)
    (herg : ErgodicVAdd (E d) (PointMeasure (E d)) P) {K : ℕ}
    (f : Fin K → Measure (E d) → ℝ) (hf : ∀ k, Measurable (f k))
    (hfin : ∀ᵐ (γ : PointMeasure (E d)) ∂P, infLocalEnergy H R (γ : Measure (E d)) 0 ≠ ⊤)
    (hint : ∀ k, ∫⁻ (γ : PointMeasure (E d)), ‖f k γ‖ₑ *
      (1 + ‖(infLocalEnergy H R (γ : Measure (E d)) 0).untopD 0‖ₑ) *
      ⨆ θ ∈ D, ENNReal.ofReal (boltzmann θ.2 (infLocalEnergy H R (γ : Measure (E d)) 0))
        ∂P < ∞)
    (hident : ∀ θ ∈ D, ∑ k, (∫ (γ : PointMeasure (E d)), f k γ *
      (θ.1 * boltzmann θ.2 (infLocalEnergy H R (γ : Measure (E d)) 0) -
        θs.1 * boltzmann θs.2 (infLocalEnergy H R (γ : Measure (E d)) 0)) ∂P) ^ 2 = 0 →
      θ = θs)
    (θhat : ℕ → PointMeasure (E d) → ℝ × ℝ)
    (hmin : ∀ n, ∀ᵐ (γ : PointMeasure (E d)) ∂P, θhat n γ ∈ D ∧ ∀ θ ∈ D,
      ∑ k, takacsFiksel (θhat n γ).1 (θhat n γ).2 R H (cube d n) (f k) γ ^ 2 ≤
        ∑ k, takacsFiksel θ.1 θ.2 R H (cube d n) (f k) γ ^ 2) :
    ∀ᵐ (γ : PointMeasure (E d)) ∂P, Tendsto (fun n => θhat n γ) atTop (𝓝 θs) := by
  sorry

/-- 6.3: strong consistency of the maximum pseudolikelihood estimator for `d ≥ 1`, the
Takacs–Fiksel estimator with `f₁ = 1` and `f₂ = h(0, ·)`, under
`E[(1 + h(0, γ)²) sup_D e^{-β h(0, γ)}] < ∞` and `P(h(0, γ) = h(0, ∅)) < 1`. -/
theorem pseudolikelihood_consistent (hd : 1 ≤ d) {H : Finset (E d) → WithTop ℝ} {R : ℝ}
    (hR : 0 < R) (hnd : IsNonDegenerate H) (hher : IsHereditaryEnergy H)
    (hHm : IsEnergyMeasurable H) (hti : IsTranslationInvariant H) (hfr : IsFiniteRange H R)
    {D : Set (ℝ × ℝ)} (hDc : IsCompact D) (hDsub : D ⊆ Set.Ioi 0 ×ˢ Set.Ici 0) {θs : ℝ × ℝ}
    (hθs : θs ∈ D) {P : Measure (PointMeasure (E d))}
    (hP : IsInfiniteGibbs P (Real.toNNReal θs.1) θs.2 R H)
    (herg : ErgodicVAdd (E d) (PointMeasure (E d)) P)
    (hfin : ∀ᵐ (γ : PointMeasure (E d)) ∂P, infLocalEnergy H R (γ : Measure (E d)) 0 ≠ ⊤)
    (hint : ∫⁻ (γ : PointMeasure (E d)),
      (1 + ‖(infLocalEnergy H R (γ : Measure (E d)) 0).untopD 0‖ₑ ^ 2) *
      ⨆ θ ∈ D, ENNReal.ofReal (boltzmann θ.2 (infLocalEnergy H R (γ : Measure (E d)) 0))
        ∂P < ∞)
    (hnondeg :
      P {γ : PointMeasure (E d) | infLocalEnergy H R (γ : Measure (E d)) 0 = localEnergy H ∅ 0} < 1)
    (θhat : ℕ → PointMeasure (E d) → ℝ × ℝ)
    (hmin : ∀ n, ∀ᵐ (γ : PointMeasure (E d)) ∂P, θhat n γ ∈ D ∧ ∀ θ ∈ D,
      ∑ k : Fin 2, takacsFiksel (θhat n γ).1 (θhat n γ).2 R H (cube d n)
          (![fun _ => 1, fun μ => (infLocalEnergy H R μ 0).untopD 0] k) γ ^ 2 ≤
        ∑ k : Fin 2, takacsFiksel θ.1 θ.2 R H (cube d n)
          (![fun _ => 1, fun μ => (infLocalEnergy H R μ 0).untopD 0] k) γ ^ 2) :
    ∀ᵐ (γ : PointMeasure (E d)) ∂P, Tendsto (fun n => θhat n γ) atTop (𝓝 θs) := by
  sorry

end Estimation

/- Supplier names cited in the README.

This block declares nothing. It pins every Tau Ceti and Mathlib name that the README writes in
code font as a route tool to the pinned libraries, so that a renamed or removed supplier breaks the
build here instead of leaving a stale name in the README. -/

#check @TauCeti.klDiv_eq_klDiv_fst_add_lintegral_condKernel
#check @TauCeti.ofReal_integral_sub_log_integral_exp_le_klDiv
#check @TauCeti.klDiv_eq_iSup_integral_sub_log_integral_exp
#check @InformationTheory.klDiv_map_le
#check @VAddInvariantMeasure
#check @ErgodicVAdd
#check @MapClusterPt
#check @IsCompact.exists_mapClusterPt
#check @IsCompact.of_isClosed_subset
#check @MeasureTheory.condExp
#check @MeasurableSpace.invariants
#check @Metric.cthickening
#check @Measure.bind_apply
#check @Finset.instMeasurableSpace

end TauCetiRoadmap.InfiniteVolumeGibbsPointProcesses
