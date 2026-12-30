module

import Mathlib.MeasureTheory.Integral.Bochner.Basic
import TauCeti.Analysis.OperatorIdeal.Family.TraceClass.Positive
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Function.LpSpace.Basic
import TauCeti.Analysis.InnerProductSpace.StrongUnitary.Basic
import TauCeti.Analysis.OperatorIdeal.Family.Schatten.Scale
import TauCeti.Analysis.OperatorIdeal.Family.TraceClass.Trace
import TauCeti.RepresentationTheory.Continuous.Unitary.Schur.Orthogonality
import TauCeti.RepresentationTheory.ProjectiveRepresentation.Basic

/-!
# Quantum harmonic analysis — suggested signatures

README.md is the definitive specification. These are sample interfaces, not an exhaustive
checklist. The groups here use multiplicative notation, including the phase group.
The trace class and the compact endpoint use the pinned Tau Ceti operator gauges.
-/

open MeasureTheory TauCeti TauCeti.OperatorIdealFamily InnerProductSpace
open scoped NNReal ENNReal ComplexConjugate

namespace TauCetiRoadmap.QuantumHarmonicAnalysis

noncomputable section

variable {G X H : Type*} [Group G] [TopologicalSpace G]
  [CommGroup X] [TopologicalSpace X] [IsTopologicalGroup X]
  [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

local notation "B" => H →L[ℂ] H
local notation "S" => OperatorGauge.Carrier (operatorGauge (traceClass ℂ) H H)

/-- §1.1. Strong continuity uses the topology on strong unitaries. -/
structure Lift (G H : Type*) [Group G] [TopologicalSpace G]
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H] where
  U : G → StrongUnitary ℂ H
  m : G → G → ℂˣ
  unit : ∀ x y, ‖(m x y : ℂ)‖ = 1
  continuous_U : Continuous U
  continuous_m : Continuous (Function.uncurry m)
  projective : IsProjectiveRep
    (fun x => (StrongUnitary.linearIsometryEquiv (U x)).toLinearEquiv) m

def translate (D : Lift G H) (x : G) (A : B) : B :=
  (D.U x).toCLM ∘L A ∘L ((D.U x)⁻¹).toCLM

theorem translate_mul (D : Lift G H) (x y : G) (A : B) :
    translate D (x * y) A = translate D x (translate D y A) := sorry

/-- §1.1. A coefficient normalization, also usable with a supplied Haar measure. -/
def Moyal [MeasurableSpace G] (D : Lift G H) (μ : Measure G) : Prop :=
  ∀ u v : H, MemLp (fun x => inner ℂ (D.U x v) u) 2 μ ∧
    (∫ x, ‖inner ℂ (D.U x v) u‖ ^ 2 ∂μ) = ‖u‖ ^ 2 * ‖v‖ ^ 2

/-- §1.1. Invariance of closed subspaces is insensitive to a scalar phase. -/
def Lift.IsTopologicallyIrreducible (D : Lift G H) : Prop :=
  Nontrivial H ∧ ∀ V : Submodule ℂ H, IsClosed (V : Set H) →
    (∀ x : G, ∀ v ∈ V, D.U x v ∈ V) → V = ⊥ ∨ V = ⊤

/-- §1.2. Lift conjugation to the normed trace class. -/
theorem exists_traceAction (D : Lift G H) :
    ∃ α : G → S ≃ₗᵢ[ℂ] S, (∀ x T, (α x T).toContinuousLinearMap =
      translate D x T.toContinuousLinearMap) ∧ ∀ T, Continuous (fun x => α x T) := sorry

def correlation (D : Lift G H) (T : S) (A : B) (x : G) : ℂ :=
  (T.toContinuousLinearMap ∘L translate D x A).trace

theorem correlation_rankOne (D : Lift G H) (T : S) (u v : H)
    (hT : T.toContinuousLinearMap = rankOne ℂ u v) (A : B) (x : G) :
    correlation D T A x = inner ℂ v (translate D x A u) := sorry

/-- §1.3. The trace integral agrees with the weak matrix formula. -/
theorem exists_integrated_translate [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G] (μ : Measure G)
    [μ.IsHaarMeasure] (D : Lift G H) (f : Lp ℂ 1 μ) (T : S) :
    ∃ R : S, ‖R‖ ≤ ‖f‖ * ‖T‖ ∧ traceClassTraceCLM ℂ H R =
      (∫ x, f x ∂μ) * traceClassTraceCLM ℂ H T ∧
      ∀ u v : H, inner ℂ v (R.toContinuousLinearMap u) =
        ∫ x, f x * inner ℂ v (translate D x T.toContinuousLinearMap u) ∂μ := sorry

section FormalDegree

variable [MeasurableSpace G] (D : Lift G H) {μ : Measure G} {d : ℝ}

/-- §1.4. The same extended-integral convention as ContRepresentation.HasFormalDegree. -/
def HasProjectiveFormalDegree (D : Lift G H) (μ : Measure G) (d : ℝ) : Prop :=
  0 < d ∧ ∀ v u : H, (∫⁻ x, ‖inner ℂ (D.U x v) u‖ₑ ^ 2 ∂μ) =
    ENNReal.ofReal (‖v‖ ^ 2 * ‖u‖ ^ 2 / d)

theorem hasProjectiveFormalDegree_iff (π : ContRepresentation ℂ G H)
    (hπ : ∀ x v, π x v = D.U x v) :
    HasProjectiveFormalDegree D μ d ↔ π.HasFormalDegree μ d := sorry

theorem degree_smul_measure (hd : HasProjectiveFormalDegree D μ d) {c : ℝ} (hc : 0 < c) :
    HasProjectiveFormalDegree D (ENNReal.ofReal c • μ) (d / c) := sorry

variable [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
  [SecondCountableTopology G] [BorelSpace G] [μ.IsHaarMeasure] [μ.Regular]

/-- One nonzero pair suffices for unimodular groups. -/
theorem existsUnique_projectiveFormalDegree [μ.IsInvInvariant]
    (hirr : D.IsTopologicallyIrreducible) {u₀ v₀ : H} (hu : u₀ ≠ 0) (hv : v₀ ≠ 0)
    (hsq : MemLp (fun x => inner ℂ (D.U x v₀) u₀) 2 μ) :
    ∃! d : ℝ, HasProjectiveFormalDegree D μ d := sorry

theorem projective_orthogonality (hd : HasProjectiveFormalDegree D μ d) (u v a b : H) :
    MemLp (fun x => inner ℂ (D.U x v) u) 2 μ ∧
    (∫ x, inner ℂ (D.U x v) u * conj (inner ℂ (D.U x b) a) ∂μ) =
      inner ℂ a u * inner ℂ v b / (d : ℂ) := sorry

theorem moyal_of_projectiveFormalDegree (hd : HasProjectiveFormalDegree D μ d) :
    Moyal D (ENNReal.ofReal d • μ) := sorry

theorem compact_projectiveFormalDegree [CompactSpace G] [IsProbabilityMeasure μ]
    (hirr : D.IsTopologicallyIrreducible) :
    FiniteDimensional ℂ H ∧ HasProjectiveFormalDegree D μ (Module.finrank ℂ H) := sorry

end FormalDegree

variable [LocallyCompactSpace X] [T2Space X] [SecondCountableTopology X]
  [MeasurableSpace X] [BorelSpace X] [Nontrivial H]

/-- §1.5. The scalar commutator on an abelian phase group. -/
def commutator (D : Lift X H) (x ξ : X) : ℂ :=
  (D.m x ξ : ℂ) * conj (D.m ξ x : ℂ)

def Duality (D : Lift X H) : Prop :=
  ∃ e : X ≃ₜ* PontryaginDual X, ∀ ξ x, (e ξ x : ℂ) = commutator D x ξ

structure Parity (D : Lift X H) where
  P : StrongUnitary ℂ H
  square : P * P = 1
  reflect : ∀ x, P * D.U x * P = D.U x⁻¹

def reflect (P : StrongUnitary ℂ H) (A : B) : B := P.toCLM ∘L A ∘L P.toCLM

def starPair (D : Lift X H) (R : Parity D) (T A : S) : X → ℂ :=
  correlation D T (reflect R.P A.toContinuousLinearMap)

variable {μ : Measure X} [μ.IsHaarMeasure] (D : Lift X H)

/-- §2.1. No reflection or duality hypothesis is needed for the trace integral. -/
theorem correlation_integral (h : Moyal D μ) (T A : S) :
    Integrable (correlation D T A.toContinuousLinearMap) μ ∧
    (∫ x, ‖correlation D T A.toContinuousLinearMap x‖ ∂μ) ≤ ‖T‖ * ‖A‖ ∧
    (∫ x, correlation D T A.toContinuousLinearMap x ∂μ) =
      traceClassTraceCLM ℂ H T * traceClassTraceCLM ℂ H A := sorry

/-- §2.3. Both inputs and the output have finite Schatten or Lebesgue exponent. -/
theorem young_pair (h : Moyal D μ) (R : Parity D)
    (p q r : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ q)] [Fact (1 ≤ r)]
    (hp : p ≠ ∞) (hq : q ≠ ∞) (hr : r ≠ ∞) (he : p⁻¹ + q⁻¹ = 1 + r⁻¹)
    (A : SchattenClass ℂ p H H) (T : SchattenClass ℂ q H H) :
    let c := fun x => (A.toContinuousLinearMap ∘L
      translate D x (reflect R.P T.toContinuousLinearMap)).trace
    MemLp c r μ ∧ eLpNorm c r μ ≤ ‖A‖ₑ * ‖T‖ₑ := sorry

/-- §3.1. Fourier–Wigner transform in the chosen lift. -/
def fw (T : S) (ξ : X) : ℂ :=
  (T.toContinuousLinearMap ∘L ((D.U ξ)⁻¹).toCLM).trace

def symplectic (μ : Measure X) (f : X → ℂ) (ξ : X) : ℂ :=
  ∫ x, f x * commutator D x ξ ∂μ

theorem fw_rankOne (u v : H) (T : S) (hT : T.toContinuousLinearMap = rankOne ℂ u v)
    (ξ : X) : fw D T ξ = inner ℂ (D.U ξ v) u := sorry

theorem symplectic_starPair (h : Moyal D μ) (R : Parity D) (T A : S) (ξ : X) :
    symplectic D μ (starPair D R T A) ξ =
      (D.m ξ ξ⁻¹ : ℂ) * fw D T ξ * fw D A ξ := sorry

/-- §3.2. The unitary is specified on the full trace class via its actual coefficients. -/
theorem exists_fourierWigner (h : Moyal D μ) (hd : Duality D) :
    ∃ W : SchattenClass ℂ 2 H H ≃ₗᵢ[ℂ] Lp ℂ 2 μ, ∀ T : S,
      ∃ A : SchattenClass ℂ 2 H H, A.toContinuousLinearMap = T.toContinuousLinearMap ∧
        ⇑(W A) =ᵐ[μ] fw D T := sorry

/-- §3.3. Strong vectorwise inversion. -/
theorem inversion (h : Moyal D μ) (T : S) (hi : Integrable (fw D T) μ) (u : H) :
    (∫ ξ, fw D T ξ • D.U ξ u ∂μ) = T.toContinuousLinearMap u := sorry
/-- §4.1. Specify the quantization on bounded masks by all matrix coefficients. -/
def Quantizes (T : S) (Q : Lp ℂ ∞ μ →L[ℂ] (B)) : Prop :=
  ∀ f u v, inner ℂ v (Q f u) =
    ∫ x, f x * inner ℂ v (translate D x T.toContinuousLinearMap u) ∂μ

theorem exists_quantization (h : Moyal D μ) (T : S) :
    ∃ Q : Lp ℂ ∞ μ →L[ℂ] (B), Quantizes D T Q ∧ ‖Q‖ ≤ ‖T‖ := sorry

def berezin (T : S) (A : B) (x : X) : ℂ :=
  (A ∘L translate D x T.toContinuousLinearMap).trace

/-- §4.2. The seed is tested at zero and translated in the second slot. -/
theorem berezin_quantization (h : Moyal D μ) (T A : S) (Q : Lp ℂ ∞ μ →L[ℂ] (B))
    (hQ : Quantizes D A Q) (f : Lp ℂ ∞ μ) (x : X) :
    berezin D T (Q f) x =
      ∫ y, f y * correlation D A T.toContinuousLinearMap (y⁻¹ * x) ∂μ := sorry

/-- §4.3. Normality is existence of a preadjoint for the bilinear trace pairing. -/
def HasPreadjoint (Q : Lp ℂ ∞ μ →L[ℂ] (B)) : Prop :=
  ∃ L : S →L[ℂ] Lp ℂ 1 μ, ∀ T f,
    (T.toContinuousLinearMap ∘L Q f).trace = ∫ x, f x * L T x ∂μ

theorem existsUnique_seed [TopologicalSpace.SeparableSpace H] (h : Moyal D μ)
    (Q : Lp ℂ ∞ μ →L[ℂ] (B)) (hn : HasPreadjoint Q)
    (hp : ∀ f, (∀ᵐ x ∂μ, f x ∈ Set.range (fun t : ℝ≥0 => (t : ℂ))) → (Q f).IsPositive)
    (hu : ∀ f, (∀ᵐ x ∂μ, f x = 1) → Q f = 1)
    (hc : ∀ x (f g : Lp ℂ ∞ μ), (∀ᵐ y ∂μ, g y = f (x⁻¹ * y)) →
      Q g = translate D x (Q f)) :
    ∃! T : S, T.toContinuousLinearMap.IsPositive ∧ traceClassTraceCLM ℂ H T = 1 ∧
      Quantizes D T Q := sorry

/-- §5.1. A Fourier local unit with prescribed support. -/
theorem exists_fourier_localUnit (K O : Set (PontryaginDual X))
    (hK : IsCompact K) (hO : IsOpen O) (h : K ⊆ O) :
    ∃ f : Lp ℂ 1 μ,
      let F := fun ξ : PontryaginDual X => ∫ x, f x * (ξ x : ℂ) ∂μ
      Set.EqOn F (fun _ => 1) K ∧ tsupport F ⊆ O := sorry

/-- §5.1. The scalar closed span uses all translates of every member of a family. -/
theorem wiener_scalar (F : Set (Lp ℂ 1 μ)) :
    Dense (Submodule.span ℂ {g : Lp ℂ 1 μ | ∃ f ∈ F, ∃ x : X,
      ∀ᵐ y ∂μ, g y = f (x⁻¹ * y)} : Set (Lp ℂ 1 μ)) ↔
      ∀ ξ : PontryaginDual X, ∃ f ∈ F, (∫ x, f x * (ξ x : ℂ) ∂μ) ≠ 0 := sorry

/-- §5.2. Density in trace norm, including families with no individually regular member. -/
theorem wiener_traceClass (h : Moyal D μ) (hd : Duality D) (R : Parity D) (F : Set S) :
    Dense (Submodule.span ℂ {A : S | ∃ T ∈ F, ∃ x, A.toContinuousLinearMap =
      translate D x T.toContinuousLinearMap} : Set S) ↔
      ∀ ξ, ∃ T ∈ F, fw D T ξ ≠ 0 := sorry

/-- §5.3. The Hilbert–Schmidt criterion measures the zero set. -/
theorem regular_two_iff (h : Moyal D μ) (hd : Duality D) (T : S) :
    Dense (Submodule.span ℂ {A : SchattenClass ℂ 2 H H | ∃ x, A.toContinuousLinearMap =
      translate D x T.toContinuousLinearMap} : Set (SchattenClass ℂ 2 H H)) ↔
      μ {ξ | fw D T ξ = 0} = 0 := sorry

/-- §5.3. A single seed separates trace-class inputs exactly at the dense-set endpoint. -/
theorem berezin_injective_iff (h : Moyal D μ) (hd : Duality D) (T : S) :
    Function.Injective (fun A : S => berezin D T A.toContinuousLinearMap) ↔
      Dense {ξ | fw D T ξ ≠ 0} := sorry

/-- §5.4. The compactness test requires a norm-continuous orbit. -/
theorem compact_iff_berezin (h : Moyal D μ) (hd : Duality D) (R : Parity D)
    (T : S) (ht : ∀ ξ, fw D T ξ ≠ 0) (A : B) (ha : Continuous (fun x => translate D x A)) :
    IsCompactOperator A ↔ Filter.Tendsto (berezin D T A) (Filter.cocompact X) (nhds 0) := sorry

end
end TauCetiRoadmap.QuantumHarmonicAnalysis
