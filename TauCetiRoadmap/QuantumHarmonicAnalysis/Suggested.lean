module

import Mathlib.Analysis.InnerProductSpace.LinearPMap
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import TauCeti.Analysis.Fourier.STFT.Basic
import TauCeti.MeasureTheory.Function.Lp.MaximalMultiplication.Basic
import TauCeti.MeasureTheory.Group.AxB
import TauCeti.MeasureTheory.Group.ModularCharacter
import TauCeti.RepresentationTheory.Continuous.Unitary.AdmissibleWindows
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

README.md is the definitive specification. These are suggested forms of its statements, not an
exhaustive checklist. The groups here use multiplicative notation, including the phase group.
The trace class and the compact endpoint use the pinned Tau Ceti operator gauges.
In Layers 6–10 the measure parameter is left Haar and its inverse is right Haar.
The weighted trace is represented by a trace-class witness on the form domain.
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

/-- Sanity check on a genuine lift. -/
theorem hasProjectiveFormalDegree_iff (π : ContRepresentation ℂ G H)
    (hπ : ∀ x v, π x v = D.U x v) :
    HasProjectiveFormalDegree D μ d ↔ π.HasFormalDegree μ d := sorry

theorem degree_smul_measure (hd : HasProjectiveFormalDegree D μ d) {c : ℝ} (hc : 0 < c) :
    HasProjectiveFormalDegree D (ENNReal.ofReal c • μ) (d / c) := sorry

variable [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
  [SecondCountableTopology G] [BorelSpace G] [μ.IsHaarMeasure]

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

section Euclidean

/-- §1.6. The uncentered Euclidean model realizes all three inputs. -/
theorem exists_shift_model (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] :
    ∃ D : Lift (Multiplicative (E × E)) (Lp ℂ 2 (volume : Measure E)),
      (∀ z : E × E, ∀ f, D.U (Multiplicative.ofAdd z) f = TauCeti.TimeFrequencyAnalysis.shift z f) ∧
      Moyal D ((volume : Measure (E × E)).map Multiplicative.ofAdd) ∧
      Duality D ∧ Nonempty (Parity D) := sorry

end Euclidean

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

section RightHaar

variable [MeasurableSpace G] {ν : Measure G} {U : Lift G H} {C D₀ : H →ₗ.[ℂ] H}

/-- §6.1. The right-Haar coefficient `b_w u(x) = ⟪w, Uₓ u⟫`. -/
def rightCoeff (U : Lift G H) (w u : H) (x : G) : ℂ := inner ℂ w (U.U x u)

/-- §6.1. The unreflected correlation `P(T,A)(x) = tr(T Uₓ* A Uₓ)`, which is the correlation
of §1.2 evaluated at `x⁻¹`. -/
def overlap (U : Lift G H) (T : S) (A : B) (x : G) : ℂ :=
  correlation U T A x⁻¹

/-- Orthogonality data usable independently of their construction. -/
structure WindowData (U : Lift G H) (ν : Measure G) (C : H →ₗ.[ℂ] H) : Prop where
  selfAdjoint : IsSelfAdjoint C
  positive (w : C.domain) : 0 ≤ (inner ℂ (C w) (w : H)).re
  dense : Dense (C.domain : Set H)
  injective : Function.Injective C.toFun
  criterion (w u : H) (hu : u ≠ 0) : MemLp (rightCoeff U w u) 2 ν.inv ↔ w ∈ C.domain
  orthogonality (w v : C.domain) (u t : H) :
    (∫ x, rightCoeff U w u x * conj (rightCoeff U v t x) ∂ν.inv) =
      inner ℂ t u * inner ℂ (C w) (C v)

/-- Domain and value are specified in both directions. -/
def InverseGraph (C D₀ : H →ₗ.[ℂ] H) : Prop :=
  ∀ u v : H, (u, v) ∈ C.graph ↔ (v, u) ∈ D₀.graph

/-- §7.1. The form specifies the entire bounded extension, including the zero case. -/
def HasWeight (C : H →ₗ.[ℂ] H) (A : B) (R : S) : Prop :=
  ∀ u v : C.domain, inner ℂ (C u) (A (C v)) = inner ℂ (u : H) (R.toContinuousLinearMap v)

/-- §6.2. Reversing the graph of the injective window operator gives the graph of its inverse. -/
theorem inverseGraph_iff (hC : WindowData U ν C) :
    InverseGraph C D₀ ↔ D₀ = C.inverse := sorry

/-- §7.1. Self-adjointness turns the form identity into `A (ran C) ⊆ dom C` together with
`C (A (C v)) = R v` for every `v ∈ dom C`. -/
theorem hasWeight_iff_graph (hC : WindowData U ν C) (A : B) (R : S) :
    HasWeight C A R ↔ ∀ v : C.domain, (A (C v), R.toContinuousLinearMap v) ∈ C.graph := sorry

/-- §7.2. Both vectors of a nonzero rank-one seed must be admissible. -/
theorem rankOne_hasWeight_iff (hC : WindowData U ν C) {u v : H} (hu : u ≠ 0) (hv : v ≠ 0) :
    (∃ R : S, HasWeight C (rankOne ℂ u v) R) ↔ u ∈ C.domain ∧ v ∈ C.domain := sorry

variable [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
  [SecondCountableTopology G] [BorelSpace G] [ν.IsHaarMeasure]

/-- §6.3. The central extension is only needed in the construction. -/
theorem exists_windowData (hirr : U.IsTopologicallyIrreducible) {w u : H}
    (hw : w ≠ 0) (hu : u ≠ 0) (hsq : MemLp (rightCoeff U w u) 2 ν.inv) :
    ∃! C : H →ₗ.[ℂ] H, WindowData U ν C := sorry

/-- §6.2. Graph membership includes invariance of the domain. -/
theorem windowData_covariance (hC : WindowData U ν C) (x : G) (v : C.domain) :
    (U.U x v, (Real.sqrt (Measure.modularCharacter x) : ℂ) • U.U x (C v)) ∈ C.graph := sorry

/-- §6.4. Recover scalar normalization on the whole space. -/
theorem windowData_scalar (hC : WindowData U ν C) [ν.IsInvInvariant]
    {d : ℝ} (hd : HasProjectiveFormalDegree U ν d) :
    C.domain = ⊤ ∧ ∀ u : C.domain, C u = ((Real.sqrt d)⁻¹ : ℂ) • (u : H) := sorry

/-- §7.3. The test uses just one nonzero signal. -/
theorem positive_hasWeight_iff (hC : WindowData U ν C) {A : B} (ha : A.IsPositive)
    {u : H} (hu : u ≠ 0) :
    (∃ R : S, HasWeight C A R) ↔
      Integrable (fun x ↦ inner ℂ (U.U x u) (A (U.U x u))) ν.inv := sorry

/-- §8.1. The bounded seed need not have finite ordinary trace. -/
theorem overlap_integral (hC : WindowData U ν C) {A : B} {R : S}
    (hR : HasWeight C A R) (T : S) :
    Integrable (overlap U T A) ν.inv ∧
      (∫ x, ‖overlap U T A x‖ ∂ν.inv) ≤ ‖T‖ * ‖R‖ ∧
      (∫ x, overlap U T A x ∂ν.inv) = traceClassTraceCLM ℂ H T * traceClassTraceCLM ℂ H R := sorry

/-- §8.2. The averaging integral and the integral of the weight use opposite Haar measures. -/
theorem integrated_weight (hC : WindowData U ν C) {A : B} {R : S}
    (hR : HasWeight C A R) {f : G → ℂ} (hl : Integrable f ν) (hr : Integrable f ν.inv) :
    ∃ (M : B) (W : S), (∀ u, M u = ∫ x, f x • translate U x⁻¹ A u ∂ν.inv) ∧
      HasWeight C M W ∧
      (∀ u, W.toContinuousLinearMap u = ∫ x, f x • translate U x⁻¹ R.toContinuousLinearMap u ∂ν) ∧
      traceClassTraceCLM ℂ H W = (∫ x, f x ∂ν) * traceClassTraceCLM ℂ H R := sorry

/-- §8.2. For a nonzero positive seed, the left mass is necessary as well. -/
theorem average_hasWeight_iff (hC : WindowData U ν C) {A M : B} {R : S}
    (ha : A.IsPositive) (hne : A ≠ 0) (hR : HasWeight C A R)
    {f : G → ℝ} (hr : Integrable f ν.inv) (hp : ∀ᵐ x ∂ν.inv, 0 ≤ f x)
    (hM : ∀ u, M u = ∫ x, f x • translate U x⁻¹ A u ∂ν.inv) :
    (∃ W : S, HasWeight C M W) ↔ Integrable f ν := sorry

/-- §8.3. The two endpoint constants control the finite exponent estimate. -/
theorem overlap_memLp (hC : WindowData U ν C) {A R : S}
    (hR : HasWeight C A.toContinuousLinearMap R)
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : p ≠ ∞) (T : SchattenClass ℂ p H H) :
    let b := fun x ↦ (T.toContinuousLinearMap ∘L translate U x⁻¹ A.toContinuousLinearMap).trace
    MemLp b p ν.inv ∧ (eLpNorm b p ν.inv).toReal ≤
      ‖T‖ * ‖A‖ ^ (1 - p.toReal⁻¹) * ‖R‖ ^ p.toReal⁻¹ := sorry

/-- §8.3. The mask estimate `‖Q_A(f)‖_{Sᵖ} ≤ ‖A‖₁^(1/p) ‖W_C(A)‖₁^(1/q) ‖f‖_p` at finite `p`, with
`Q_A(f)` given by its matrix coefficients. Compared with `overlap_memLp` the two constants are
interchanged. At infinity the average lies in `B(H)`. There `Q_A = Γ_{W_C(A)}` by §9.1, and
`exists_formQuantization` gives the bound `‖W_C(A)‖₁`. -/
theorem mask_schatten_bound (hC : WindowData U ν C) {A R : S}
    (hR : HasWeight C A.toContinuousLinearMap R)
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : p ≠ ∞) (f : Lp ℂ p ν.inv) :
    ∃ M : SchattenClass ℂ p H H,
      (∀ u v : H,
        let a := fun x ↦ f x * inner ℂ v (translate U x⁻¹ A.toContinuousLinearMap u)
        Integrable a ν.inv ∧ inner ℂ v (M.toContinuousLinearMap u) = ∫ x, a x ∂ν.inv) ∧
      ‖M‖ ≤ ‖f‖ * ‖A‖ ^ p.toReal⁻¹ * ‖R‖ ^ (1 - p.toReal⁻¹) := sorry

/-- §8.4. The Hilbert–Schmidt extension agrees on the entire window domain. -/
theorem star_comp_hasWeight_iff (hC : WindowData U ν C) (A : B) :
    (∃ R : S, HasWeight C (A.adjoint ∘L A) R) ↔
      ∃ K : SchattenClass ℂ 2 H H, ∀ u : C.domain, A (C u) = K.toContinuousLinearMap u := sorry

/-- §9.1. This formula only applies the inverse to vectors on its domain.
The cancellation of the modular factor gives the left measure in the integral. -/
def FormQuantizes (U : Lift G H) (ν : Measure G) (D₀ : H →ₗ.[ℂ] H)
    (R : S) (Q : Lp ℂ ∞ ν.inv →L[ℂ] (B)) : Prop :=
  ∀ (f : Lp ℂ ∞ ν.inv) (u v : D₀.domain),
    let a := fun x ↦ f x * inner ℂ (U.U x (D₀ v)) (R.toContinuousLinearMap (U.U x (D₀ u)))
    Integrable a ν ∧ inner ℂ (v : H) (Q f u) = ∫ x, a x ∂ν

/-- §9.1. Every trace-class parameter `R`, positive or not, gives a bounded map with the form of
`FormQuantizes`. Its norm is at most `‖R‖₁` and it sends the constant mask one to `tr(R) I`. -/
theorem exists_formQuantization (hC : WindowData U ν C) (hi : InverseGraph C D₀) (R : S) :
    ∃ Q : Lp ℂ ∞ ν.inv →L[ℂ] (B), FormQuantizes U ν D₀ R Q ∧ ‖Q‖ ≤ ‖R‖ ∧
      ∀ f, (∀ᵐ x ∂ν.inv, f x = 1) → Q f = traceClassTraceCLM ℂ H R • (1 : B) := sorry

/-- §9.2. Each density operator gives a normal positive unital map that is covariant for the
right-translation action on masks. The converse is `unique_form_seed`. -/
theorem density_quantization (hC : WindowData U ν C) (hi : InverseGraph C D₀) {R : S}
    (hp : R.toContinuousLinearMap.IsPositive) (ht : traceClassTraceCLM ℂ H R = 1) :
    ∃ Q : Lp ℂ ∞ ν.inv →L[ℂ] (B), FormQuantizes U ν D₀ R Q ∧
      (∃ L : S →L[ℂ] Lp ℂ 1 ν.inv, ∀ T f,
        (T.toContinuousLinearMap ∘L Q f).trace = ∫ x, f x * L T x ∂ν.inv) ∧
      (∀ f, (∀ᵐ x ∂ν.inv, f x ∈ Set.range (fun t : ℝ≥0 => (t : ℂ))) → (Q f).IsPositive) ∧
      (∀ f, (∀ᵐ x ∂ν.inv, f x = 1) → Q f = 1) ∧
      ∀ x (f g : Lp ℂ ∞ ν.inv), (∀ᵐ y ∂ν.inv, g y = f (y * x⁻¹)) →
        Q g = translate U x⁻¹ (Q f) := sorry

/-- §9.2. The normal map uses the right-translation action on masks. -/
theorem unique_form_seed [TopologicalSpace.SeparableSpace H] (hC : WindowData U ν C)
    (hi : InverseGraph C D₀) (Q : Lp ℂ ∞ ν.inv →L[ℂ] (B))
    (hn : ∃ L : S →L[ℂ] Lp ℂ 1 ν.inv, ∀ T f,
      (T.toContinuousLinearMap ∘L Q f).trace = ∫ x, f x * L T x ∂ν.inv)
    (hp : ∀ f, (∀ᵐ x ∂ν.inv, f x ∈ Set.range (fun t : ℝ≥0 => (t : ℂ))) → (Q f).IsPositive)
    (hu : ∀ f, (∀ᵐ x ∂ν.inv, f x = 1) → Q f = 1)
    (hc : ∀ x (f g : Lp ℂ ∞ ν.inv), (∀ᵐ y ∂ν.inv, g y = f (y * x⁻¹)) →
      Q g = translate U x⁻¹ (Q f)) :
    ∃! R : S, R.toContinuousLinearMap.IsPositive ∧ traceClassTraceCLM ℂ H R = 1 ∧
      FormQuantizes U ν D₀ R Q := sorry

/-- §9.3. Right volume times ordinary trace gives the localization trace. -/
theorem exists_localization (hC : WindowData U ν C) {A R : S}
    (ha : A.toContinuousLinearMap.IsPositive) (hR : HasWeight C A.toContinuousLinearMap R)
    (hn : traceClassTraceCLM ℂ H R = 1) {Ω : Set G} (ho : MeasurableSet Ω)
    (hf : ν.inv Ω ≠ ∞) :
    ∃ E : S, (∀ u, E.toContinuousLinearMap u = ∫ x in Ω,
      translate U x⁻¹ A.toContinuousLinearMap u ∂ν.inv) ∧
      E.toContinuousLinearMap.IsPositive ∧ ‖E.toContinuousLinearMap‖ ≤ 1 ∧
      traceClassTraceCLM ℂ H E = (ν.inv Ω).toReal * traceClassTraceCLM ℂ H A := sorry

end RightHaar

section Affine

local notation "ρ" => Measure.restrict (volume : Measure ℝ) (Set.Ioi 0)
local notation "H₊" => Lp ℂ 2 ρ
local notation "C₊" => Lp.maximalMultiplication (E := ℂ) 2 ρ (fun ξ ↦ (Real.sqrt ξ : ℂ)⁻¹)

/-- §§10.1–10.2. The positive-frequency model uses Lebesgue measure on the half-line. -/
theorem exists_affine_model :
    ∃ U : Lift TauCeti.AxB H₊, U.IsTopologicallyIrreducible ∧ (∀ g h, U.m g h = 1) ∧
      (∀ g f, ∀ᵐ ξ ∂ρ, U.U g f ξ = (Real.sqrt g.a : ℂ) *
        (Real.fourierChar (-g.b * ξ) : ℂ) * f (g.a * ξ)) ∧
      WindowData U volume C₊ := sorry

/-- §10.3. The two traces for a finite mixture of admissible windows in the model of
`exists_affine_model`. The ordinary trace carries the right Haar mass of the region and the
weighted trace carries its left Haar mass. -/
theorem affine_localization_traces (U : Lift TauCeti.AxB H₊)
    (hU : ∀ g f, ∀ᵐ ξ ∂ρ, U.U g f ξ = (Real.sqrt g.a : ℂ) *
      (Real.fourierChar (-g.b * ξ) : ℂ) * f (g.a * ξ))
    {n : ℕ} (g : Fin n → (C₊).domain) (t : Fin n → ℝ) (ht : ∀ j, 0 ≤ t j)
    {Ω : Set TauCeti.AxB} (ho : MeasurableSet Ω)
    (hl : volume Ω ≠ ∞) (hr : (volume : Measure TauCeti.AxB).inv Ω ≠ ∞) :
    let A := ∑ j, (t j : ℂ) • rankOne ℂ (g j : H₊) (g j : H₊)
    ∃ E W : OperatorGauge.Carrier (operatorGauge (traceClass ℂ) H₊ H₊),
      (∀ u, E.toContinuousLinearMap u =
        ∫ x in Ω, translate U x⁻¹ A u ∂(volume : Measure TauCeti.AxB).inv) ∧
      HasWeight C₊ E.toContinuousLinearMap W ∧
      traceClassTraceCLM ℂ H₊ E =
        (((volume : Measure TauCeti.AxB).inv Ω).toReal * ∑ j, t j * ‖(g j : H₊)‖ ^ 2 : ℝ) ∧
      traceClassTraceCLM ℂ H₊ W =
        ((volume Ω).toReal * ∑ j, t j * ‖C₊ (g j)‖ ^ 2 : ℝ) := sorry

end Affine

end
end TauCetiRoadmap.QuantumHarmonicAnalysis
