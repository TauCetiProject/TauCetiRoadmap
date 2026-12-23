/-
Copyright (c) 2026 Rémy Degenne. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.Basic
public import TauCetiRoadmap.GeneralTheoryOfProcesses.Suggested

/-!
# Stochastic integration against semimartingales: suggested signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
roadmap.

The file follows the sections of the README, from the martingale transforms of Layer 1 to Itô's
formula of Layer 9. It builds on `TauCetiRoadmap.GeneralTheoryOfProcesses.Suggested` and uses its
declarations without restating them, in particular the simple processes and the elementary integral
of GeneralTheoryOfProcesses §1.12 (notations `V ●[B] X`, `V ●L X` and `V ● X`, scoped in
`SimpleProcess`), the jump `Δ` (scoped in `Function`), local and square-integrable martingales, the
Doléans measure, the Stieltjes integral process, compensators, `singleJump` and `jumpAt`.
Definitions have real bodies, with `sorry` only in their proof fields; theorems are stated with
`sorry`. The Radon–Nikodym property is Tau Ceti's `TauCeti.HasRNP`, an explicit hypothesis of the
theorems; the norm of `ℳ²` (§2.1) is an instance, so there it is the instance argument
`[Fact (TauCeti.HasRNP E)]`, provided in Hilbert spaces by `fact_hasRNP_of_innerProductSpace`.
The `Approximable 𝓕 P` hypotheses of the brownian-motion statements are dropped, as in
GeneralTheoryOfProcesses: on an index of the conventions they hold by a theorem of its §0.1.

**Existing Lean code.** Almost all of this roadmap is formalized in brownian-motion
(https://github.com/RemyDegenne/brownian-motion), commit `3d15729500be9c7306cd6afa050b24e05d0d98f5`,
Apache 2.0. The definitions below are that project's. Contributors are encouraged to copy and adapt,
without asking, the files written by Rémy Degenne alone, and must credit them in a `## Provenance`
section of the module docstring; the README's section 'Implementation provenance: brownian-motion'
lists which files may be copied and gives the attribution to use. Prove the results of the other
files from the mathematics in the README.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal RealInnerProductSpace Function
open TauCetiRoadmap.GeneralTheoryOfProcesses
open scoped TauCetiRoadmap.GeneralTheoryOfProcesses.SimpleProcess

namespace TauCetiRoadmap.SemimartingaleIntegration

/-! ## Layer 1: Martingale transforms and density -/

/-! ### §1.1 Martingale transforms and jumps -/

section MartingaleTransform

variable {ι Ω E F G : Type*} [LinearOrder ι] [OrderBot ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]
  {𝓕 : Filtration ι mΩ} {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F}

/-- The elementary integral of a martingale is a martingale. -/
theorem SimpleProcess.martingale_integral [SigmaFiniteFiltration P 𝓕] (V : SimpleProcess E 𝓕)
    (hX : Martingale X 𝓕 P) :
    Martingale (V ●[B] X) 𝓕 P := by
  sorry

/-- The elementary integral of a nonnegative simple process against a real submartingale is a
submartingale. -/
theorem SimpleProcess.submartingale_integral [SigmaFiniteFiltration P 𝓕] {Y : ι → Ω → ℝ}
    (V : SimpleProcess ℝ 𝓕) (hV : ∀ p ω, 0 ≤ V.value p ω) (hY : Submartingale Y 𝓕 P) :
    Submartingale (V ● Y) 𝓕 P := by
  sorry

/-- An adapted integrable real process is a martingale iff all its elementary integrals are
centered. -/
theorem martingale_iff_integral_integral_eq_zero [SigmaFiniteFiltration P 𝓕] {Y : ι → Ω → ℝ}
    (hY : StronglyAdapted 𝓕 Y) (hY_int : ∀ t, Integrable (Y t) P) :
    Martingale Y 𝓕 P ↔ ∀ (V : SimpleProcess ℝ 𝓕) (t : ι), ∫ ω, (V ● Y) t ω ∂P = 0 := by
  sorry

end MartingaleTransform

section Jump

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] {mΩ : MeasurableSpace Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]
  {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F}

/-- The jump of the elementary integral: `Δ (V ●[B] X) t = B (V t) (Δ X t)`. -/
theorem SimpleProcess.jump_integral (V : SimpleProcess E 𝓕) {ω : Ω} {t : ι}
    (hX : ∃ l, Tendsto (X · ω) (𝓝[<] t) (𝓝 l)) :
    Δ (fun s ↦ (V ●[B] X) s ω) t = B (V t ω) (Δ (X · ω) t) := by
  sorry

end Jump

section Stieltjes

variable {ι Ω E F G : Type*} [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [CompactIccSpace ι] [MeasurableSpace ι] [BorelSpace ι]
  {mΩ : MeasurableSpace Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]
  {B : E →L[ℝ] F →L[ℝ] G} {A : ι → Ω → F}

/-- The Stieltjes integral of a simple process against a process with finite variation is the
elementary integral. -/
theorem stieltjesIntegralProcess_simpleProcess (hA : HasFiniteVariation A)
    (V : SimpleProcess E 𝓕) :
    stieltjesIntegralProcess B V A = SimpleProcess.integral B V A := by
  sorry

end Stieltjes

/-! ### §1.2 Density of simple processes -/

section Density

variable {ι Ω E : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderBot ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [NormedAddCommGroup E]
  {mΩ : MeasurableSpace Ω} {𝓕 : Filtration ι mΩ} {ν : Measure (ι × Ω)} {V : ι → Ω → E}

-- Definition from brownian-motion, file `StochasticIntegral/L2M.lean`, by Rémy Degenne.
/-- `L²` space of predictable processes with values in `E`, for a measure `ν` on `ι × Ω`. -/
abbrev L2Predictable (E : Type*) [NormedAddCommGroup E] (𝓕 : Filtration ι mΩ)
    (ν : Measure (ι × Ω)) : Type _ :=
  Lp E 2 (ν.trim 𝓕.predictable_le_prod)

theorem IsStronglyPredictable.memLp_trim (hV : IsStronglyPredictable 𝓕 V)
    (hV_mem : MemLp (Function.uncurry V) 2 ν) :
    MemLp (Function.uncurry V) 2 (ν.trim 𝓕.predictable_le_prod) := by
  sorry

-- Definition from brownian-motion, file `StochasticIntegral/L2M.lean`, by Rémy Degenne.
/-- The class in `L2Predictable E 𝓕 ν` of a predictable process square integrable for `ν`. -/
noncomputable def IsStronglyPredictable.toL2Predictable (hV : IsStronglyPredictable 𝓕 V)
    (hV_mem : MemLp (Function.uncurry V) 2 ν) : L2Predictable E 𝓕 ν :=
  (IsStronglyPredictable.memLp_trim hV hV_mem).toLp (Function.uncurry V)

variable [NormedSpace ℝ E]

theorem SimpleProcess.memLp_two (W : SimpleProcess E 𝓕) (ν : Measure (ι × Ω))
    [IsFiniteMeasure ν] :
    MemLp (Function.uncurry ⇑W) 2 ν := by
  sorry

variable (E 𝓕 ν) in
-- Definition from brownian-motion, file `SquareIntegrable/Density.lean`, by Rémy Degenne.
/-- The linear map sending a simple process to its class in `L2Predictable E 𝓕 ν`. -/
noncomputable def SimpleProcess.toL2Predictable [IsFiniteMeasure ν] :
    SimpleProcess E 𝓕 →ₗ[ℝ] L2Predictable E 𝓕 ν where
  toFun W := IsStronglyPredictable.toL2Predictable W.isStronglyPredictable
    (SimpleProcess.memLp_two W ν)
  map_add' := sorry
  map_smul' := sorry

/-- **Density of simple processes** in `L2Predictable E 𝓕 ν` for a finite measure `ν`. -/
theorem SimpleProcess.denseRange_toL2Predictable [IsFiniteMeasure ν]
    [(atTop : Filter ι).IsCountablyGenerated] :
    DenseRange (SimpleProcess.toL2Predictable E 𝓕 ν) := by
  sorry

end Density

/-! ## Layer 2: Square-integrable martingales -/

/-! ### §2.1 The Hilbert space of square-integrable martingales -/

section AEEqProcess

variable {ι Ω : Type*} [Preorder ι] {mΩ : MeasurableSpace Ω}

-- Definition from brownian-motion, file `Auxiliary/Adapted.lean`,
-- by Yongxi Lin, Etienne Marion, Rémy Degenne.
/-- A process is a.e. strongly adapted if it is indistinguishable from a strongly adapted
process. -/
def AEStronglyAdapted {E : Type*} [TopologicalSpace E] (X : ι → Ω → E)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop :=
  ∃ Y, StronglyAdapted 𝓕 Y ∧ X ≡ᵐ[P] Y

-- Definition from brownian-motion, file `Auxiliary/AEEq.lean`, by Etienne Marion.
/-- Indistinguishability, as an equivalence relation on a.e. strongly adapted processes. -/
def aeEqSetoid' (E : Type*) [TopologicalSpace E] (𝓕 : Filtration ι mΩ) (P : Measure Ω) :
    Setoid { X : ι → Ω → E // AEStronglyAdapted X 𝓕 P } :=
  ⟨fun f g ↦ f.val ≡ᵐ[P] g.val,
    ⟨fun _ ↦ .rfl, fun h ↦ h.symm, fun h₁ h₂ ↦ h₁.trans h₂⟩⟩

-- Definition from brownian-motion, file `Auxiliary/AEEq.lean`, by Etienne Marion.
/-- The space of a.e. strongly adapted processes modulo indistinguishability. -/
def AEEqProcess (Ω : Type*) {mΩ : MeasurableSpace Ω} (E : Type*) [TopologicalSpace E]
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Type _ :=
  Quotient (aeEqSetoid' E 𝓕 P)

@[inherit_doc]
scoped notation:25 Ω " →ₚ[" P ", " 𝓕 "] " E => AEEqProcess Ω E 𝓕 P

variable {E : Type*} [TopologicalSpace E] {𝓕 : Filtration ι mΩ} {P : Measure Ω}

namespace AEEqProcess

-- Definition from brownian-motion, file `Auxiliary/AEEq.lean`, by Etienne Marion.
/-- The class of an a.e. strongly adapted process. -/
def mk (X : ι → Ω → E) (hX : AEStronglyAdapted X 𝓕 P) : Ω →ₚ[P, 𝓕] E :=
  Quotient.mk'' ⟨X, hX⟩

-- Definition from brownian-motion, file `Auxiliary/AEEq.lean`, by Etienne Marion.
open scoped Classical in
/-- A strongly adapted representative of a class (constant if the class has a constant
representative). -/
noncomputable def cast (X : Ω →ₚ[P, 𝓕] E) : ι → Ω → E :=
  if h : ∃ c : E, X = mk (fun _ _ ↦ c) ⟨fun _ _ ↦ c, stronglyAdapted_const 𝓕 c, .rfl⟩
  then fun _ _ ↦ h.choose
  else (Quotient.out X).property.choose

noncomputable instance instCoeFun : CoeFun (Ω →ₚ[P, 𝓕] E) fun _ ↦ ι → Ω → E := ⟨cast⟩

/-! The vector space structure acts on representatives (`[X] + [Y] = [X + Y]`,
`c • [X] = [c • X]`); the data fields are those of the project, the proof fields are left to the
implementation. -/

instance instZero [Zero E] : Zero (Ω →ₚ[P, 𝓕] E) :=
  ⟨mk (fun _ _ ↦ 0) ⟨fun _ _ ↦ 0, stronglyAdapted_const 𝓕 0, .rfl⟩⟩

instance instAdd [Add E] [ContinuousAdd E] : Add (Ω →ₚ[P, 𝓕] E) :=
  ⟨Quotient.map₂ (fun X Y ↦ ⟨X.1 + Y.1, sorry⟩) sorry⟩

instance instNeg [Neg E] [ContinuousNeg E] : Neg (Ω →ₚ[P, 𝓕] E) :=
  ⟨Quotient.map (fun X ↦ ⟨-X.1, sorry⟩) sorry⟩

instance instSub [Sub E] [ContinuousSub E] : Sub (Ω →ₚ[P, 𝓕] E) :=
  ⟨Quotient.map₂ (fun X Y ↦ ⟨X.1 - Y.1, sorry⟩) sorry⟩

instance instSMul [SMul ℝ E] [ContinuousConstSMul ℝ E] : SMul ℝ (Ω →ₚ[P, 𝓕] E) :=
  ⟨fun c ↦ Quotient.map (fun X ↦ ⟨c • X.1, sorry⟩) sorry⟩

instance instAddCommGroup [AddCommGroup E] [IsTopologicalAddGroup E] :
    AddCommGroup (Ω →ₚ[P, 𝓕] E) where
  sub_eq_add_neg := sorry
  add_assoc := sorry
  add_comm := sorry
  zero_add := sorry
  add_zero := sorry
  neg_add_cancel := sorry
  nsmul := nsmulRec
  zsmul := zsmulRec

instance instModule [AddCommGroup E] [IsTopologicalAddGroup E] [Module ℝ E]
    [ContinuousConstSMul ℝ E] : Module ℝ (Ω →ₚ[P, 𝓕] E) where
  zero_smul := sorry
  smul_zero := sorry
  add_smul := sorry
  smul_add := sorry
  one_smul := sorry
  mul_smul := sorry

end AEEqProcess

end AEEqProcess

section SquareIntegrable

variable {ι Ω E : Type*} [LinearOrder ι] [TopologicalSpace ι] [NormedAddCommGroup E]
  [NormedSpace ℝ E] {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}

-- Definition from brownian-motion, file `StochasticIntegral/SquareIntegrable.lean`, by
-- Rémy Degenne.
/-- A process indistinguishable from a square-integrable martingale. -/
def IsAESquareIntegrable (X : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop :=
  ∃ Y : ι → Ω → E, IsSquareIntegrable Y 𝓕 P ∧ X ≡ᵐ[P] Y

/-- Helper statement for the definitions next to it, not a target of the README. -/
theorem IsSquareIntegrable.isAESquareIntegrable {X : ι → Ω → E}
    (hX : IsSquareIntegrable X 𝓕 P) : IsAESquareIntegrable X 𝓕 P :=
  ⟨X, hX, .rfl⟩

variable [CompleteSpace E] [IsFiniteMeasure P]

variable (E P 𝓕) in
-- Definition from brownian-motion, file `StochasticIntegral/SquareIntegrable.lean`, by
-- Rémy Degenne.
/-- Square-integrable martingales, as a submodule of classes of indistinguishable processes. -/
def squareIntegrableSubmodule : Submodule ℝ (Ω →ₚ[P, 𝓕] E) where
  carrier := {X | IsAESquareIntegrable X 𝓕 P}
  add_mem' := sorry
  zero_mem' := sorry
  smul_mem' := sorry

variable (E P 𝓕) in
-- Definition from brownian-motion, file `StochasticIntegral/SquareIntegrable.lean`, by
-- Rémy Degenne.
/-- The space `ℳ²(E)` of square-integrable martingales up to indistinguishability. -/
def SquareIntegrable : Type _ := squareIntegrableSubmodule E P 𝓕

instance : AddCommGroup (SquareIntegrable E P 𝓕) :=
  AddSubgroupClass.toAddCommGroup (squareIntegrableSubmodule E P 𝓕)

instance : Module ℝ (SquareIntegrable E P 𝓕) :=
  Submodule.module (squareIntegrableSubmodule E P 𝓕)

-- Definition from brownian-motion, file `StochasticIntegral/SquareIntegrable.lean`, by
-- Rémy Degenne.
/-- A representative of an element of `ℳ²` that satisfies `IsSquareIntegrable`. -/
@[coe]
noncomputable def SquareIntegrable.out (X : SquareIntegrable E P 𝓕) : ι → Ω → E :=
  X.property.choose

noncomputable instance : CoeFun (SquareIntegrable E P 𝓕) (fun _ ↦ ι → Ω → E) where
  coe := SquareIntegrable.out

theorem SquareIntegrable.isSquareIntegrable_coe (X : SquareIntegrable E P 𝓕) :
    IsSquareIntegrable X 𝓕 P := by
  sorry

-- Definition from brownian-motion, file `StochasticIntegral/SquareIntegrable.lean`, by
-- Rémy Degenne.
/-- The class in `ℳ²` of an a.e. square-integrable process. -/
noncomputable def SquareIntegrable.mk (X : ι → Ω → E) (hX : IsAESquareIntegrable X 𝓕 P) :
    SquareIntegrable E P 𝓕 :=
  ⟨AEEqProcess.mk X sorry, sorry⟩

/-- A Hilbert space has the Radon–Nikodym property (`InnerProductSpace.hasRNP`), as an instance
argument for the norm of `ℳ²`. -/
instance fact_hasRNP_of_innerProductSpace {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] [CompleteSpace H] : Fact (TauCeti.HasRNP H) :=
  ⟨InnerProductSpace.hasRNP (𝕜 := ℝ)⟩

variable [Nonempty ι] [SecondCountableTopology ι] [OrderTopology ι] [Fact (TauCeti.HasRNP E)]

theorem SquareIntegrable.memLp_limitProcess (X : SquareIntegrable E P 𝓕) :
    MemLp (𝓕.limitProcess X P) 2 P := by
  sorry

variable (E P 𝓕) in
-- Definition from brownian-motion, file `StochasticIntegral/SquareIntegrable.lean`, by
-- Rémy Degenne.
/-- The injection `X ↦ X_∞` of square-integrable martingales into `L²`. -/
noncomputable def SquareIntegrable.toL2 : SquareIntegrable E P 𝓕 →ₗ[ℝ] Lp E 2 P where
  toFun X := MemLp.toLp _ (SquareIntegrable.memLp_limitProcess X)
  map_add' := sorry
  map_smul' := sorry

theorem SquareIntegrable.injective_toL2 : Function.Injective (SquareIntegrable.toL2 E P 𝓕) := by
  sorry

noncomputable instance : NormedAddCommGroup (SquareIntegrable E P 𝓕) :=
  NormedAddCommGroup.induced _ _ (SquareIntegrable.toL2 E P 𝓕) SquareIntegrable.injective_toL2

end SquareIntegrable

section Hilbert

variable {ι Ω E : Type*} [LinearOrder ι] [TopologicalSpace ι] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [CompleteSpace E] [Nonempty ι] [SecondCountableTopology ι]
  [OrderTopology ι] {mΩ : MeasurableSpace Ω} {P : Measure Ω}
  [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}

noncomputable instance : InnerProductSpace ℝ (SquareIntegrable E P 𝓕) :=
  InnerProductSpace.induced (SquareIntegrable.toL2 E P 𝓕)

theorem SquareIntegrable.inner_def {X Y : SquareIntegrable E P 𝓕} :
    ⟪X, Y⟫ = P[fun ω ↦ ⟪𝓕.limitProcess X P ω, 𝓕.limitProcess Y P ω⟫] := by
  sorry

variable [OrderBot ι] [𝓕.IsRightContinuous] [𝓕.IsComplete P]

-- Definition from brownian-motion, file `StochasticIntegral/SquareIntegrable.lean`, by
-- Rémy Degenne.
/-- `ℳ²(E)` is isometric to `L²(⨆ t, 𝓕 t)` through `X ↦ X_∞`, with inverse the càdlàg version of
`t ↦ E[ξ | 𝓕 t]`. -/
noncomputable def SquareIntegrable.toL2Isom :
    SquareIntegrable E P 𝓕 ≃ₗᵢ[ℝ] lpMeas E ℝ (⨆ t, 𝓕 t) 2 P where
  toFun X := ⟨SquareIntegrable.toL2 E P 𝓕 X, sorry⟩
  invFun ξ := SquareIntegrable.mk
    (cadlagModif (fun t ↦ P[((ξ : Lp E 2 P) : Ω → E) | 𝓕 t])) sorry
  map_add' := sorry
  map_smul' := sorry
  left_inv := sorry
  right_inv := sorry
  norm_map' := sorry

/-- **`ℳ²` is a Hilbert space.** -/
instance instCompleteSpaceSquareIntegrable : CompleteSpace (SquareIntegrable E P 𝓕) := by
  sorry

end Hilbert

/-! ### §2.2 The predictable quadratic variation -/

section PredQuadVariation

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]
  {X Y : ι → Ω → E}

open scoped Classical in
-- Definition from brownian-motion, file `StochasticIntegral/QuadraticVariation.lean`, by
-- Rémy Degenne.
/-- The predictable quadratic variation `⟨X⟩`: the predictable part of the local Doob–Meyer
decomposition of `‖X‖²`, for `X` locally square integrable with càdlàg paths; `0` otherwise. -/
noncomputable def predQuadVariation (X : ι → Ω → E) (P : Measure Ω) [IsFiniteMeasure P]
    (𝓕 : Filtration ι mΩ) [𝓕.IsRightContinuous] [𝓕.IsComplete P] :
    ι → Ω → ℝ :=
  if hX : IsLocallySquareIntegrable X 𝓕 P ∧ ∀ ω, IsCadlag (X · ω) then
    hX.1.isLocalSubmartingale_sq_norm.predictablePart (fun t ω ↦ ‖X t ω‖ ^ 2)
      (fun ω ↦ (hX.2 ω).norm_sq)
  else fun _ _ ↦ 0

@[inherit_doc predQuadVariation]
scoped notation "⟨" X "; " P ", " 𝓕 "⟩ₘ" => predQuadVariation X P 𝓕

-- Definition from brownian-motion, file `StochasticIntegral/QuadraticVariation.lean`, by
-- Rémy Degenne.
/-- The predictable quadratic covariation, by polarization. -/
noncomputable def predQuadCovariation (X Y : ι → Ω → E) (P : Measure Ω) [IsFiniteMeasure P]
    (𝓕 : Filtration ι mΩ) [𝓕.IsRightContinuous] [𝓕.IsComplete P] :
    ι → Ω → ℝ :=
  (⟨X + Y; P, 𝓕⟩ₘ - ⟨X; P, 𝓕⟩ₘ - ⟨Y; P, 𝓕⟩ₘ) / 2

@[inherit_doc predQuadCovariation]
scoped notation "⟨" X ", " Y "; " P ", " 𝓕 "⟩ₘ" => predQuadCovariation X Y P 𝓕

-- Definition from brownian-motion, file `StochasticIntegral/L2M.lean`, by Rémy Degenne.
/-- The Doléans measure of `⟨X⟩`: `C ↦ E ∫ 1_C(t, ω) d⟨X⟩_t(ω)`. -/
noncomputable def predQuadVariationMeasure (X : ι → Ω → E) (P : Measure Ω) [IsFiniteMeasure P]
    (𝓕 : Filtration ι mΩ) [𝓕.IsRightContinuous] [𝓕.IsComplete P] :
    Measure (ι × Ω) :=
  doleansMeasureOfMono P ⟨X; P, 𝓕⟩ₘ

/-- `‖X‖² - ⟨X⟩` is a local martingale. -/
theorem isLocalMartingale_sq_norm_sub_predQuadVariation (hX : IsLocallySquareIntegrable X 𝓕 P)
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsLocalMartingale (fun t ω ↦ ‖X t ω‖ ^ 2 - ⟨X; P, 𝓕⟩ₘ t ω) 𝓕 P := by
  sorry

/-- **Characterization of `⟨X⟩`** as the predictable compensator of `‖X‖²`. -/
theorem predQuadVariation_eq_of_isLocalMartingale (hX : IsLocallySquareIntegrable X 𝓕 P)
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) {A : ι → Ω → ℝ}
    (hXA : IsLocalMartingale (fun t ω ↦ ‖X t ω‖ ^ 2 - A t ω) 𝓕 P)
    (hA : IsStronglyPredictable 𝓕 A) (hA_rc : ∀ ω, IsRightContinuous (A · ω))
    (hA_mono : ∀ ω, Monotone (A · ω)) (hA_int : HasLocallyIntegrableSup A 𝓕 P)
    (hA_bot : A ⊥ =ᵐ[P] 0) :
    ∀ᵐ ω ∂P, ∀ t, ⟨X; P, 𝓕⟩ₘ t ω = A t ω := by
  sorry

/-- For a square-integrable martingale `X`, `‖X‖² - ⟨X⟩` is a martingale. -/
theorem IsSquareIntegrable.martingale_sq_norm_sub_predQuadVariation
    (hX : IsSquareIntegrable X 𝓕 P) :
    Martingale (fun t ω ↦ ‖X t ω‖ ^ 2 - ⟨X; P, 𝓕⟩ₘ t ω) 𝓕 P := by
  sorry

/-- Stopping: `⟨X^τ⟩ = ⟨X⟩^τ`. -/
theorem predQuadVariation_stoppedProcess (hX : IsLocallySquareIntegrable X 𝓕 P)
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) (hX_adapt : StronglyAdapted 𝓕 X)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    ∀ᵐ ω ∂P, ∀ t, ⟨stoppedProcess X τ; P, 𝓕⟩ₘ t ω = stoppedProcess ⟨X; P, 𝓕⟩ₘ τ t ω := by
  sorry

end PredQuadVariation

section PredQuadVariationHilbert

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]
  {X M N : ι → Ω → F}

/-- `E[‖X_t - X_s‖² | 𝓕_s] = E[⟨X⟩_t - ⟨X⟩_s | 𝓕_s]`. -/
theorem IsSquareIntegrable.condExp_norm_sub_sq (hX : IsSquareIntegrable X 𝓕 P) {s t : ι}
    (hst : s ≤ t) :
    P[fun ω ↦ ‖X t ω - X s ω‖ ^ 2 | 𝓕 s]
      =ᵐ[P] P[fun ω ↦ ⟨X; P, 𝓕⟩ₘ t ω - ⟨X; P, 𝓕⟩ₘ s ω | 𝓕 s] := by
  sorry

/-- `⟪X, Y⟫ - ⟨X, Y⟩` is a local martingale. -/
theorem isLocalMartingale_inner_sub_predQuadCovariation (hM : IsLocallySquareIntegrable M 𝓕 P)
    (hN : IsLocallySquareIntegrable N 𝓕 P) (hM_cadlag : ∀ ω, IsCadlag (M · ω))
    (hN_cadlag : ∀ ω, IsCadlag (N · ω)) :
    IsLocalMartingale (fun t ω ↦ ⟪M t ω, N t ω⟫ - ⟨M, N; P, 𝓕⟩ₘ t ω) 𝓕 P := by
  sorry

/-- **Kunita–Watanabe inequality for increments.** -/
theorem predQuadCovariation_sub_sq_le (hM : IsLocallySquareIntegrable M 𝓕 P)
    (hN : IsLocallySquareIntegrable N 𝓕 P) (hM_cadlag : ∀ ω, IsCadlag (M · ω))
    (hN_cadlag : ∀ ω, IsCadlag (N · ω)) :
    ∀ᵐ ω ∂P, ∀ s t, s ≤ t → (⟨M, N; P, 𝓕⟩ₘ t ω - ⟨M, N; P, 𝓕⟩ₘ s ω) ^ 2
      ≤ (⟨M; P, 𝓕⟩ₘ t ω - ⟨M; P, 𝓕⟩ₘ s ω) * (⟨N; P, 𝓕⟩ₘ t ω - ⟨N; P, 𝓕⟩ₘ s ω) := by
  sorry

end PredQuadVariationHilbert

/-! ### §2.3 The isometric integral -/

section IsometricIntegral

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]
  {B : E →L[ℝ] F →L[ℝ] G} {M : ι → Ω → F}

-- Definition from brownian-motion, file `StochasticIntegral/L2M.lean`, by Rémy Degenne.
/-- `L²(⟨M⟩)`: predictable processes square integrable for the Doléans measure of `⟨M⟩`. -/
abbrev L2M (E : Type*) [NormedAddCommGroup E] (M : ι → Ω → F) (P : Measure Ω)
    [IsFiniteMeasure P] (𝓕 : Filtration ι mΩ) [𝓕.IsRightContinuous] [𝓕.IsComplete P] :
    Type _ :=
  L2Predictable E 𝓕 (predQuadVariationMeasure M P 𝓕)

/-- **Isometry inequality** for the elementary integral. -/
theorem SimpleProcess.lintegral_enorm_integral_sq_le (hM : IsSquareIntegrable M 𝓕 P)
    (V : SimpleProcess E 𝓕) (t : ι) :
    ∫⁻ ω, ‖(V ●[B] M) t ω‖ₑ ^ 2 ∂P
      ≤ ‖B‖ₑ ^ 2 * ∫⁻ q in Set.Iic t ×ˢ Set.univ, ‖V q.1 q.2‖ₑ ^ 2
        ∂(predQuadVariationMeasure M P 𝓕) := by
  sorry

/-- The elementary integral against `M ∈ ℳ²` is in `ℳ²`. -/
theorem SimpleProcess.isSquareIntegrable_integral (hM : IsSquareIntegrable M 𝓕 P)
    (V : SimpleProcess E 𝓕) :
    IsSquareIntegrable (V ●[B] M) 𝓕 P := by
  sorry

theorem SimpleProcess.isAESquareIntegrable_integral (hM : IsSquareIntegrable M 𝓕 P)
    (V : SimpleProcess E 𝓕) :
    IsAESquareIntegrable (V ●[B] M) 𝓕 P :=
  ⟨_, SimpleProcess.isSquareIntegrable_integral hM V, .rfl⟩

variable (B) in
-- Definition from brownian-motion, file `SquareIntegrable/IsometricIntegral.lean`, by Rémy Degenne.
/-- The elementary integral against `M`, as a linear map into `ℳ²(G)`. -/
noncomputable def SimpleProcess.integralL2ₗ (hM : IsSquareIntegrable M 𝓕 P) :
    SimpleProcess E 𝓕 →ₗ[ℝ] SquareIntegrable G P 𝓕 where
  toFun V := SquareIntegrable.mk (V ●[B] M) (SimpleProcess.isAESquareIntegrable_integral hM V)
  map_add' := sorry
  map_smul' := sorry

theorem IsSquareIntegrable.isFiniteMeasure_predQuadVariationMeasure
    (hM : IsSquareIntegrable M 𝓕 P) :
    IsFiniteMeasure (predQuadVariationMeasure M P 𝓕) := by
  sorry

variable (B) in
-- Definition from brownian-motion, file `SquareIntegrable/IsometricIntegral.lean`, by Rémy Degenne.
/-- The **isometric stochastic integral** `L²(⟨M⟩) → ℳ²(G)`, extending the elementary integral. -/
noncomputable def stochasticIntegralL2 (hM : IsSquareIntegrable M 𝓕 P) :
    L2M E M P 𝓕 →L[ℝ] SquareIntegrable G P 𝓕 :=
  haveI := IsSquareIntegrable.isFiniteMeasure_predQuadVariationMeasure hM
  LinearMap.extendOfNorm (𝕜 := ℝ) (𝕜₂ := ℝ) (σ₁₂ := RingHom.id ℝ)
    (SimpleProcess.integralL2ₗ B hM)
    (SimpleProcess.toL2Predictable E 𝓕 (predQuadVariationMeasure M P 𝓕))

/-- The stochastic integral has operator norm at most `‖B‖`. -/
theorem norm_stochasticIntegralL2_le (hM : IsSquareIntegrable M 𝓕 P) :
    ‖stochasticIntegralL2 B hM‖ ≤ ‖B‖ := by
  sorry

/-- **Itô isometry.** -/
theorem norm_stochasticIntegralL2_apply (hB : ∀ v x, ‖B v x‖ = ‖v‖ * ‖x‖)
    (hM : IsSquareIntegrable M 𝓕 P) (X : L2M E M P 𝓕) :
    ‖stochasticIntegralL2 B hM X‖ = ‖X‖ := by
  sorry

end IsometricIntegral

/-! ### §2.4 Continuous and purely discontinuous martingales -/

section ContinuousSquareIntegrable

variable {ι Ω E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  [ConditionallyCompleteLinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  {𝓕 : Filtration ι mΩ}

variable (E P 𝓕) in
-- Definition from brownian-motion, file `StochasticIntegral/ContinuousSquareIntegrable.lean`, by
-- Etienne Marion.
/-- `ℳ²_c`: the classes of square-integrable martingales without jumps (`Δ = 0` for every `ω`). -/
noncomputable def continuousSquareIntegrable : Submodule ℝ (SquareIntegrable E P 𝓕) where
  carrier :=
    {X | ∃ Y : ι → Ω → E, (∀ ω t, Δ (Y · ω) t = 0) ∧ IsSquareIntegrable Y 𝓕 P ∧ X ≡ᵐ[P] Y}
  add_mem' := sorry
  zero_mem' := sorry
  smul_mem' := sorry

end ContinuousSquareIntegrable

section ContinuousPart

variable {ι Ω E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  [ConditionallyCompleteLinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  {𝓕 : Filtration ι mΩ}

-- Definition from brownian-motion, file `StochasticIntegral/ContinuousSquareIntegrable.lean`, by
-- Etienne Marion.
/-- A purely discontinuous square-integrable martingale: orthogonal to every square-integrable
martingale without jumps. -/
def IsPurelyDiscontinuous (X : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop :=
  IsAESquareIntegrable X 𝓕 P ∧
  ∀ Y, IsAESquareIntegrable Y 𝓕 P → (∀ᵐ ω ∂P, ∀ t, Δ (Y · ω) t = 0) →
    P[fun ω ↦ ⟪𝓕.limitProcess X P ω, 𝓕.limitProcess Y P ω⟫] = 0

-- Definition from brownian-motion, file `MartingaleStructure/Orthogonality.lean`, by Rémy Degenne.
/-- `M` and `N` are strongly orthogonal if `⟪M, N⟫` is a martingale. -/
def IsStronglyOrthogonal (M N : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop :=
  Martingale (fun t ω ↦ ⟪M t ω, N t ω⟫) 𝓕 P

variable [OrderBot ι] [SecondCountableTopology ι]

/-- `ℳ²_c` is closed (an instance, so that the orthogonal projection on it exists). -/
instance isClosed_continuousSquareIntegrable [𝓕.IsComplete P] :
    IsClosed (continuousSquareIntegrable E P 𝓕 : Set (SquareIntegrable E P 𝓕)) := by
  sorry

open scoped Classical in
-- Definition from brownian-motion, file `StochasticIntegral/ContinuousSquareIntegrable.lean`, by
-- Etienne Marion.
/-- The continuous part `Xᶜ`: the orthogonal projection of `X` on `ℳ²_c`; `0` if `X` is not
a.e. square integrable. -/
noncomputable def continuousPart (X : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    [IsFiniteMeasure P] [𝓕.IsComplete P] [𝓕.IsRightContinuous] : ι → Ω → E :=
  if hX : IsAESquareIntegrable X 𝓕 P
    then (continuousSquareIntegrable E P 𝓕).starProjection (SquareIntegrable.mk X hX)
    else 0

-- Definition from brownian-motion, file `StochasticIntegral/ContinuousSquareIntegrable.lean`, by
-- Etienne Marion.
/-- The purely discontinuous part `Xᵈ = X - Xᶜ`. -/
noncomputable def discontinuousPart (X : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    [IsFiniteMeasure P] [𝓕.IsComplete P] [𝓕.IsRightContinuous] : ι → Ω → E :=
  X - continuousPart X 𝓕 P

variable [𝓕.IsComplete P] [𝓕.IsRightContinuous]

/-- The purely discontinuous part of an a.e. square-integrable martingale is a.e.
square-integrable. -/
theorem IsAESquareIntegrable.discontinuousPart {X : ι → Ω → E}
    (hX : IsAESquareIntegrable X 𝓕 P) :
    IsAESquareIntegrable (discontinuousPart X 𝓕 P) 𝓕 P := by
  sorry

/-- Uniqueness of the decomposition `Z = Zᶜ + Zᵈ`. -/
theorem indist_continuousPart {X Y Z : ι → Ω → E} (hX1 : IsAESquareIntegrable X 𝓕 P)
    (hX2 : ∀ᵐ ω ∂P, ∀ t, Δ (X · ω) t = 0) (hY : IsPurelyDiscontinuous Y 𝓕 P)
    (hZ1 : IsAESquareIntegrable Z 𝓕 P) (hZ2 : Z ≡ᵐ[P] X + Y) :
    X ≡ᵐ[P] continuousPart Z 𝓕 P := by
  sorry

end ContinuousPart

section StrongOrthogonality

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [𝓕.IsRightContinuous] [𝓕.IsComplete P] {M N : ι → Ω → F}

/-- Strong orthogonality is the vanishing of `⟨M, N⟩` (Métivier 17.4). -/
theorem isStronglyOrthogonal_iff_predQuadCovariation (hM : IsSquareIntegrable M 𝓕 P)
    (hN : IsSquareIntegrable N 𝓕 P) :
    IsStronglyOrthogonal M N 𝓕 P ↔ ∀ᵐ ω ∂P, ∀ t, ⟨M, N; P, 𝓕⟩ₘ t ω = 0 := by
  sorry

/-- Continuous and purely discontinuous martingales are strongly orthogonal (Métivier 17.5). -/
theorem isStronglyOrthogonal_of_isPurelyDiscontinuous (hM : IsSquareIntegrable M 𝓕 P)
    (hM_jump : ∀ᵐ ω ∂P, ∀ t, Δ (M · ω) t = 0) (hN : IsSquareIntegrable N 𝓕 P)
    (hN_pd : IsPurelyDiscontinuous N 𝓕 P) :
    IsStronglyOrthogonal M N 𝓕 P := by
  sorry

/-- `⟨M⟩ = ⟨Mᶜ⟩ + ⟨Mᵈ⟩`. -/
theorem predQuadVariation_eq_continuousPart_add_discontinuousPart
    (hM : IsSquareIntegrable M 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, ⟨M; P, 𝓕⟩ₘ t ω
      = ⟨continuousPart M 𝓕 P; P, 𝓕⟩ₘ t ω + ⟨discontinuousPart M 𝓕 P; P, 𝓕⟩ₘ t ω := by
  sorry

end StrongOrthogonality

/-! ### §2.5 Jumps at predictable times -/

section PredictableJumpBanach

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} {S : Ω → WithTop ι} {ξ : Ω → F}

-- Definition from brownian-motion, file `MartingaleStructure/PredictableJumpPart.lean`, by
-- Rémy Degenne.
/-- `ξ` is a **centered jump** at the stopping time `S`. -/
structure IsCenteredJump (S : Ω → WithTop ι) (ξ : Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω) :
    Prop where
  isStoppingTime : IsStoppingTime 𝓕 S
  stronglyMeasurable : StronglyMeasurable[isStoppingTime.measurableSpace] ξ
  memLp : MemLp ξ 2 P
  setIntegral_eq_zero : ∀ B, MeasurableSet[leftMeasurableSpace 𝓕 S] B →
    ∫ ω in B, {ω | S ω ≠ ⊤}.indicator ξ ω ∂P = 0

/-- **A centered single jump is a square-integrable martingale** (Métivier 16.2). -/
theorem isSquareIntegrable_singleJump (hS : IsStoppingTime 𝓕 S)
    (hξ_meas : StronglyMeasurable[hS.measurableSpace] ξ) (hξ_int : MemLp ξ 2 P)
    (hξ : ∀ B, MeasurableSet[leftMeasurableSpace 𝓕 S] B →
      ∫ ω in B, {ω | S ω ≠ ⊤}.indicator ξ ω ∂P = 0) :
    IsSquareIntegrable (singleJump S ξ) 𝓕 P := by
  sorry

end PredictableJumpBanach

section PredictableJump

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} {L M : ι → Ω → F} {S : Ω → WithTop ι} {ξ : Ω → F}

variable [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **Jumps of `⟨M⟩` at predictable times** (Métivier 15.7). -/
theorem IsSquareIntegrable.setIntegral_jumpAt_predQuadVariation (hM : IsSquareIntegrable L 𝓕 P)
    (hS : IsPredictableTime 𝓕 S) {B : Set Ω} (hB : MeasurableSet[leftMeasurableSpace 𝓕 S] B) :
    ∫ ω in B, jumpAt ⟨L; P, 𝓕⟩ₘ S ω ∂P = ∫ ω in B, ‖jumpAt L S ω‖ ^ 2 ∂P := by
  sorry

/-- `⟨M⟩` has no jumps if `M` does not jump at predictable times. -/
theorem IsSquareIntegrable.ae_jump_predQuadVariation_eq_zero (hM : IsSquareIntegrable L 𝓕 P)
    (h : ∀ S : Ω → WithTop ι, IsPredictableTime 𝓕 S → jumpAt L S =ᵐ[P] 0) :
    ∀ᵐ ω ∂P, ∀ t, Δ (⟨L; P, 𝓕⟩ₘ · ω) t = 0 := by
  sorry

/-- **The pure jump-martingale part at predictable times** (Métivier 19.3). -/
theorem IsSquareIntegrable.exists_predictableJumpPart (hM : IsSquareIntegrable M 𝓕 P) :
    ∃ Mp : ι → Ω → F, IsSquareIntegrable Mp 𝓕 P ∧
      (∀ R, IsPredictableTime 𝓕 R → jumpAt (fun t ω ↦ M t ω - Mp t ω) R =ᵐ[P] 0) ∧
      IsStronglyOrthogonal (fun t ω ↦ M t ω - Mp t ω) Mp 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, Δ (Mp · ω) t = 0 ∨ Δ (Mp · ω) t = Δ (M · ω) t := by
  sorry

end PredictableJump

/-! ### §2.6 Maximal inequalities and sums of squared jumps -/

section Partition

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [NormedAddCommGroup F]

-- Definition from brownian-motion, file `MartingaleStructure/QuadraticVariation.lean`, by
-- Rémy Degenne.
/-- The sum `Σ_{s ≤ t} ‖ΔX_s‖²` of the squared jumps of the path of `X` up to time `t`. -/
noncomputable def jumpSqSum (X : ι → Ω → F) (t : ι) (ω : Ω) : ℝ≥0∞ :=
  ∑' s : Set.Iic t, ‖Δ (X · ω) s‖ₑ ^ 2

-- Definition from brownian-motion, file `MartingaleStructure/QuadraticVariation.lean`, by
-- Rémy Degenne.
/-- The sum of the squared increments of `f` along a finite set `D`, with the convention that the
increment at the least element of `D` is taken with respect to `⊥`. -/
noncomputable def sumSqIncrement (f : ι → F) (D : Finset ι) : ℝ≥0∞ :=
  ∑ d ∈ D, ‖f d - f (leftStep D d)‖ₑ ^ 2

variable [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]

-- Definition from brownian-motion, file `MartingaleStructure/QuadraticVariation.lean`, by
-- Rémy Degenne.
/-- The finite partition `{⊥, t} ∪ (Dₙ ∩ [⊥, t])` of `[⊥, t]`, where `Dₙ` is the set of the first
`n` elements of an enumeration of `denseSet ι`. -/
noncomputable def partitionIic (n : ℕ) (t : ι) : Finset ι :=
  insert ⊥ (insert t ((denseFinset ι n).filter (· ≤ t)))

end Partition

section MaximalInequality

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]
  {M Y Y' : ι → Ω → F}

/-- **Maximal inequality strictly before a stopping time** (Métivier 19.4, 20.6, 23.4). -/
theorem IsLocallySquareIntegrable.lintegral_iSup_lt_le (hM : IsLocallySquareIntegrable M 𝓕 P)
    (hM_cadlag : ∀ ω, IsCadlag (M · ω)) (hM0 : M ⊥ =ᵐ[P] 0) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime 𝓕 τ) :
    ∫⁻ ω, ⨆ (t : ι) (_ : (t : WithTop ι) < τ ω), ‖M t ω‖ₑ ^ 2 ∂P
      ≤ 4 * ∫⁻ ω, ((⨆ (t : ι) (_ : (t : WithTop ι) < τ ω), ENNReal.ofReal (⟨M; P, 𝓕⟩ₘ t ω))
        + ∑' s : {s : ι // (s : WithTop ι) < τ ω}, ‖Δ (M · ω) s‖ₑ ^ 2) ∂P := by
  sorry

/-- **Bessel's inequality for the jumps of a martingale** (He–Wang–Yan 6.22). -/
theorem Martingale.lintegral_jumpSqSum_le (hM : Martingale M 𝓕 P)
    (hM2 : ∀ t, MemLp (M t) 2 P) (hM_cadlag : ∀ ω, IsCadlag (M · ω)) (t : ι) :
    ∫⁻ ω, jumpSqSum M t ω ∂P ≤ ∫⁻ ω, ‖M t ω - M ⊥ ω‖ₑ ^ 2 ∂P := by
  sorry

-- Definition from brownian-motion, file `MartingaleStructure/LocalQuadVariation.lean`, by
-- Rémy Degenne.
/-- `Y` is a **continuous martingale part** of `M`. -/
structure IsLocalContinuousPart (M Y : ι → Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    [IsFiniteMeasure P] [𝓕.IsComplete P] [𝓕.IsRightContinuous] : Prop where
  stronglyAdapted : StronglyAdapted 𝓕 Y
  isCadlag : ∀ ω, IsCadlag (Y · ω)
  stopIndicator_eq : ∀ τ, IsStoppingTime 𝓕 τ →
    IsSquareIntegrable (stopIndicator τ (M - fun _ ↦ M ⊥)) 𝓕 P →
    stopIndicator τ Y
      ≡ᵐ[P] stopIndicator τ (continuousPart (stopIndicator τ (M - fun _ ↦ M ⊥)) 𝓕 P)

open scoped Classical in
-- Definition from brownian-motion, file `MartingaleStructure/LocalQuadVariation.lean`, by
-- Rémy Degenne.
/-- The continuous martingale part `Mᶜ` of a locally square-integrable martingale. -/
noncomputable def localContinuousPart (M : ι → Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    [IsFiniteMeasure P] [𝓕.IsComplete P] [𝓕.IsRightContinuous] : ι → Ω → F :=
  if h : ∃ Y, IsLocalContinuousPart M Y 𝓕 P then h.choose else 0

/-- **Existence of the continuous martingale part** (Métivier 23.3). -/
theorem IsLocallySquareIntegrable.exists_isLocalContinuousPart
    (hM : IsLocallySquareIntegrable M 𝓕 P) (hM_adapted : StronglyAdapted 𝓕 M) :
    ∃ Y, IsLocalContinuousPart M Y 𝓕 P := by
  sorry

/-- **Uniqueness of the continuous martingale part.** -/
theorem IsLocalContinuousPart.indistinguishable (hY : IsLocalContinuousPart M Y 𝓕 P)
    (hY' : IsLocalContinuousPart M Y' 𝓕 P) (hM : IsLocallySquareIntegrable M 𝓕 P)
    (hM_adapted : StronglyAdapted 𝓕 M) :
    Y ≡ᵐ[P] Y' := by
  sorry

end MaximalInequality

/-! ## Layer 3: Semimartingales -/

/-! ### §3.1 Semimartingales and their stability -/

section Semimartingale

variable {ι Ω F : Type*} [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup F] [NormedSpace ℝ F]

-- Definition from brownian-motion, file `Semimartingale/Basic.lean`, by Rémy Degenne.
/-- `X = X ⊥ + M + A` is a **semimartingale decomposition** of `X`. -/
structure IsSemimartingaleDecomposition (X M A : ι → Ω → F) (𝓕 : Filtration ι mΩ)
    (P : Measure Ω := by volume_tac) : Prop where
  isLocalMartingale : IsLocalMartingale M 𝓕 P
  stronglyAdapted : StronglyAdapted 𝓕 A
  hasFiniteVariation : HasFiniteVariation A
  localMartingale_bot : M ⊥ = 0
  finiteVariation_bot : A ⊥ = 0
  eq_add (t : ι) (ω : Ω) : X t ω = X ⊥ ω + M t ω + A t ω

-- Definition from brownian-motion, file `Semimartingale/Basic.lean`, by Rémy Degenne.
/-- A **semimartingale**: an adapted càdlàg process with a semimartingale decomposition. -/
structure IsSemimartingale (X : ι → Ω → F) (𝓕 : Filtration ι mΩ)
    (P : Measure Ω := by volume_tac) : Prop where
  stronglyAdapted : StronglyAdapted 𝓕 X
  isCadlag : ∀ ω, IsCadlag (X · ω)
  exists_isSemimartingaleDecomposition : ∃ M A, IsSemimartingaleDecomposition X M A 𝓕 P

/-- On a locally finite index (such as `ℕ`), every adapted process is a semimartingale. -/
theorem isSemimartingale_of_locallyFiniteOrder [LocallyFiniteOrder ι] {X : ι → Ω → F}
    (hX : StronglyAdapted 𝓕 X) :
    IsSemimartingale X 𝓕 P := by
  sorry

end Semimartingale

section SemimartingaleStability

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [SecondCountableTopology ι] [TopologicalSpace.PseudoMetrizableSpace ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  {X Y : ι → Ω → F}

theorem IsSemimartingale.add (hX : IsSemimartingale X 𝓕 P) (hY : IsSemimartingale Y 𝓕 P) :
    IsSemimartingale (X + Y) 𝓕 P := by
  sorry

theorem IsSemimartingale.stoppedProcess (hX : IsSemimartingale X 𝓕 P) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime 𝓕 τ) :
    IsSemimartingale (stoppedProcess X τ) 𝓕 P := by
  sorry

/-- **Semimartingales are a local class.** -/
theorem isSemimartingale_of_locally [𝓕.IsRightContinuous] [𝓕.IsComplete P]
    (hX : StronglyAdapted 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω))
    (h : Locally (IsSemimartingale · 𝓕 P) 𝓕 X P) :
    IsSemimartingale X 𝓕 P := by
  sorry

end SemimartingaleStability

section Metivier

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsComplete P]
  [𝓕.IsRightContinuous] [NormedAddCommGroup E] [NormedSpace ℝ E] {X : ι → Ω → E}

/-- **Equivalence with Métivier's definition of semimartingales.** -/
theorem isSemimartingale_iff_exists_isLocallySquareIntegrable (hE : TauCeti.HasRNP E) :
    IsSemimartingale X 𝓕 P ↔ StronglyAdapted 𝓕 X ∧ (∀ ω, IsCadlag (X · ω)) ∧
      ∃ N A, IsLocallySquareIntegrable N 𝓕 P ∧ StronglyAdapted 𝓕 A ∧ HasFiniteVariation A ∧
        ∀ᵐ ω ∂P, ∀ t, X t ω = X ⊥ ω + N t ω + A t ω := by
  sorry

end Metivier

/-! ### §3.2 Special semimartingales -/

section Special

variable {ι Ω F : Type*} [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup F] [NormedSpace ℝ F]

-- Definition from brownian-motion, file `Semimartingale/Special.lean`, by Rémy Degenne.
/-- A **special semimartingale**: a decomposition with a finite-variation part of locally
integrable variation exists. -/
structure IsSpecialSemimartingale (X : ι → Ω → F) (𝓕 : Filtration ι mΩ)
    (P : Measure Ω := by volume_tac) : Prop where
  stronglyAdapted : StronglyAdapted 𝓕 X
  isCadlag : ∀ ω, IsCadlag (X · ω)
  exists_hasLocallyIntegrableVariation :
    ∃ M A, IsSemimartingaleDecomposition X M A 𝓕 P ∧ HasLocallyIntegrableVariation A 𝓕 P

end Special

section SpecialTheorems

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous]
  [𝓕.IsComplete P] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {X M A N B : ι → Ω → F}

/-- **Uniqueness of the canonical decomposition.** -/
theorem IsSemimartingaleDecomposition.ae_eq_finiteVariation_of_isStronglyPredictable
    (h : IsSemimartingaleDecomposition X M A 𝓕 P) (hA : IsStronglyPredictable 𝓕 A)
    (h' : IsSemimartingaleDecomposition X N B 𝓕 P) (hB : IsStronglyPredictable 𝓕 B) :
    ∀ᵐ ω ∂P, ∀ t, A t ω = B t ω := by
  sorry

/-- **Characterization of special semimartingales** (He–Wang–Yan 8.6). -/
theorem IsSemimartingale.isSpecialSemimartingale_iff (hX : IsSemimartingale X 𝓕 P) :
    IsSpecialSemimartingale X 𝓕 P ↔ HasLocallyIntegrableSup (X - fun _ ↦ X ⊥) 𝓕 P := by
  sorry

/-- **Canonical decomposition of a special semimartingale** (He–Wang–Yan 8.2). -/
theorem IsSpecialSemimartingale.exists_isStronglyPredictable (hF : TauCeti.HasRNP F)
    (hX : IsSpecialSemimartingale X 𝓕 P) :
    ∃ M A, IsSemimartingaleDecomposition X M A 𝓕 P ∧ IsStronglyPredictable 𝓕 A ∧
      HasLocallyIntegrableVariation A 𝓕 P := by
  sorry

/-- **A càdlàg real local submartingale is a special semimartingale.** -/
theorem IsLocalSubmartingale.isSpecialSemimartingale {Y : ι → Ω → ℝ}
    (hY : IsLocalSubmartingale Y 𝓕 P) (hY_cadlag : ∀ ω, IsCadlag (Y · ω)) :
    IsSpecialSemimartingale Y 𝓕 P := by
  sorry

end SpecialTheorems

/-! ### §3.3 Stopping strictly before a time -/

section StoppedBefore

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] {mΩ : MeasurableSpace Ω} [NormedAddCommGroup F]
  {X : ι → Ω → F} {τ : Ω → WithTop ι} {ω : Ω}

-- Definition from brownian-motion, file `SemimartingaleIntegral/StoppedProcessBefore.lean`, by
-- Rémy Degenne.
/-- The process stopped strictly before `τ`: `X^{τ-} = X^τ - ΔX_τ 1_{[[τ, ∞[[}`. -/
noncomputable def stoppedProcessBefore (X : ι → Ω → F) (τ : Ω → WithTop ι) : ι → Ω → F :=
  stoppedProcess X τ - singleJump τ (jumpAt X τ)

theorem isCadlag_stoppedProcessBefore (hX : IsCadlag (X · ω)) :
    IsCadlag (stoppedProcessBefore X τ · ω) := by
  sorry

/-- The process stopped strictly before `τ` is bounded by any bound of `X` on `[[⊥, τ[[`. -/
theorem norm_stoppedProcessBefore_le (hX : IsCadlag (X · ω)) (hX_bot : X ⊥ ω = 0) {c : ℝ}
    (hc0 : 0 ≤ c) (hc : ∀ s : ι, (s : WithTop ι) < τ ω → ‖X s ω‖ ≤ c) (t : ι) :
    ‖stoppedProcessBefore X τ t ω‖ ≤ c := by
  sorry

end StoppedBefore

/-! ## Layer 4: Control processes and the integral of locally bounded processes -/

section ControlProcesses

open Set

/-! ### §4.1 Control processes -/

section LeftValue

variable {ι Ω : Type*} [Preorder ι]

/-- The left value `A_{τ-} = sup_{t < τ} A_t` of a process `A` at a random time `τ`, as an extended
nonnegative real: the supremum of `ENNReal.ofReal (A t ω)` over the times `t < τ ω`. It is `0` if
there is no such time. -/
noncomputable def leftValue (A : ι → Ω → ℝ) (τ : Ω → WithTop ι) (ω : Ω) : ℝ≥0∞ :=
  ⨆ (t : ι) (_ : (t : WithTop ι) < τ ω), ENNReal.ofReal (A t ω)

end LeftValue

variable {ι Ω E F G : Type*} [LinearOrder ι] [OrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
  [CompactIccSpace ι] [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- A **control process** for `X` (Métivier, 23.9 and 23.13): an adapted process `A` with
nonnegative, monotone and right-continuous paths such that for every simple process `V` and every
stopping time `τ`,
`E[sup_{t < τ} ‖(V ●[B] X)_t‖²] ≤ E[A_{τ-} ∫_{(⊥, τ)} ‖V_s‖² dA_s]`,
where `dA` is the Stieltjes measure of the paths of `A` and `A_{τ-} = sup_{t < τ} A_t`. -/
structure IsControlProcess (B : E →L[ℝ] F →L[ℝ] G) (X : ι → Ω → F) (A : ι → Ω → ℝ)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop where
  adapted : Adapted 𝓕 A
  nonneg : ∀ t ω, 0 ≤ A t ω
  monotone : ∀ ω, Monotone (A · ω)
  isRightContinuous : ∀ ω, IsRightContinuous (A · ω)
  lintegral_iSup_le (V : SimpleProcess E 𝓕) {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    ∫⁻ ω, ⨆ (t : ι) (_ : (t : WithTop ι) < τ ω), ‖SimpleProcess.integral B V X t ω‖ₑ ^ 2 ∂P ≤
      ∫⁻ ω, leftValue A τ ω * ∫⁻ s in {s | ⊥ < s ∧ (s : WithTop ι) < τ ω}, ‖V s ω‖ₑ ^ 2
        ∂(stieltjesMeasureOfMono (A · ω)) ∂P

/-- The squared control seminorm `E[A_{τ-} ∫_{(⊥, τ)} ‖V‖² dA]` of a process `V`. -/
noncomputable def controlNormSq (P : Measure Ω) (A : ι → Ω → ℝ) (τ : Ω → WithTop ι)
    (V : ι → Ω → E) : ℝ≥0∞ :=
  ∫⁻ ω, leftValue A τ ω * ∫⁻ s in {s | ⊥ < s ∧ (s : WithTop ι) < τ ω}, ‖V s ω‖ₑ ^ 2
    ∂(stieltjesMeasureOfMono (A · ω)) ∂P

namespace IsControlProcess

variable {B : E →L[ℝ] F →L[ℝ] G} {X X₁ X₂ : ι → Ω → F} {A A₁ A₂ : ι → Ω → ℝ}

/-- If `A₁` controls `X₁` and `A₂` controls `X₂`, then `2 (A₁ + A₂)` controls `X₁ + X₂`. -/
theorem add (hX₁_rc : ∀ ω, IsRightContinuous (X₁ · ω))
    (hX₁ : ∀ t, StronglyMeasurable (X₁ t)) (hA₁ : IsControlProcess B X₁ A₁ 𝓕 P)
    (hA₂ : IsControlProcess B X₂ A₂ 𝓕 P) :
    IsControlProcess B (X₁ + X₂) (fun t ω ↦ 2 * (A₁ t ω + A₂ t ω)) 𝓕 P := sorry

end IsControlProcess

/-- A control process of `X` controls `1_{τ > ⊥} X^τ`, for every random time `τ`. -/
theorem IsControlProcess.stopIndicator {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F}
    {A : ι → Ω → ℝ} (hA : IsControlProcess B X A 𝓕 P) (τ : Ω → WithTop ι) :
    IsControlProcess B (stopIndicator τ X) A 𝓕 P := sorry

/-- **Control process of a process with finite variation** (Métivier, proof of 23.9). -/
theorem HasFiniteVariation.isControlProcess_one_add [CompleteSpace F] [CompleteSpace G]
    {X : ι → Ω → F} (hX_adapt : StronglyAdapted 𝓕 X) (hX : HasFiniteVariation X)
    (B : E →L[ℝ] F →L[ℝ] G) (P : Measure Ω) :
    IsControlProcess B X (fun t ω ↦ ‖B‖ * (1 + variationProcess X ⊥ t ω)) 𝓕 P := sorry

end ControlProcesses

section ControlMeasure

variable {ι Ω : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [PolishSpace ι] [MeasurableSpace ι] [BorelSpace ι] {mΩ : MeasurableSpace Ω}

/-- The measure `ν_τ(S) = E[A_{τ-} ∫_{(⊥, τ)} 1_S dA]` on `ι × Ω`: the Doléans measure
`(P ⊗ dA).map Prod.swap` of `A` with density `A_{τ-} 1_{(⊥, τ)}`. -/
noncomputable def controlMeasure (P : Measure Ω) (A : ι → Ω → ℝ) (τ : Ω → WithTop ι) :
    Measure (ι × Ω) :=
  (doleansMeasureOfMono P A).withDensity
    fun p ↦ leftValue A τ p.2 * {p : ι × Ω | ⊥ < p.1 ∧ (p.1 : WithTop ι) < τ p.2}.indicator 1 p

end ControlMeasure

section LocalizingTimes

open Set

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ} [NormedAddCommGroup E]

/-- The process `t ↦ A_t ∨ ∫_{(⊥, t]} ‖V‖² dA`, with values in `ℝ≥0∞`. -/
noncomputable def controlBound (A : ι → Ω → ℝ) (V : ι → Ω → E) (t : ι) (ω : Ω) : ℝ≥0∞ :=
  ENNReal.ofReal (A t ω) ⊔ ∫⁻ s in Ioc ⊥ t, ‖V s ω‖ₑ ^ 2 ∂(stieltjesMeasureOfMono (A · ω))

/-- The localizing time `τ_k = inf {t | k ≤ A_t ∨ ∫_{(⊥, t]} ‖V‖² dA}` (Métivier, 24.1, Lemma 2). -/
noncomputable def controlTime (A : ι → Ω → ℝ) (V : ι → Ω → E) (k : ℕ) (ω : Ω) : WithTop ι :=
  hittingAfter (fun t ω ↦ controlBound A V t ω) (Ici (k : ℝ≥0∞)) ⊥ ω

/-- The localizing times are stopping times. -/
theorem isStoppingTime_controlTime {A : ι → Ω → ℝ} {V : ι → Ω → E} (hA : Adapted 𝓕 A)
    (hA_mono : ∀ ω, Monotone (A · ω)) (hA_rc : ∀ ω, IsRightContinuous (A · ω))
    (hV_prog : IsStronglyProgressive 𝓕 V)
    (hV : ∀ ω t, ∫⁻ s in Ioc ⊥ t, ‖V s ω‖ₑ ^ 2 ∂(stieltjesMeasureOfMono (A · ω)) ≠ ∞) (k : ℕ) :
    IsStoppingTime 𝓕 (controlTime A V k) := sorry

/-- `A_{τ_k-} ≤ k`. -/
theorem leftValue_controlTime_le {A : ι → Ω → ℝ} {V : ι → Ω → E} {k : ℕ} (ω : Ω) :
    leftValue A (controlTime A V k) ω ≤ k := sorry

end LocalizingTimes

/-! ### §4.2 Controls of martingales and semimartingales -/

section MartingaleControl

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [NormedAddCommGroup F]

open scoped Classical in
/-- The sum of the squared jumps `Σ_{s ≤ t} ‖ΔM_s‖²` of the path of `M` up to time `t`, as a real
process. It is set to `0` on the paths for which one of these sums is infinite. -/
noncomputable def jumpSqSumReal (M : ι → Ω → F) (t : ι) (ω : Ω) : ℝ :=
  if ∀ s, jumpSqSum M s ω ≠ ∞ then (jumpSqSum M t ω).toReal else 0

end MartingaleControl

section SemimartingaleControl

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]
  {B : E →L[ℝ] F →L[ℝ] G} {X M A : ι → Ω → F}

variable (B) in
/-- The control process `1 + 4 ‖B‖² (⟨M⟩ + Σ_{s ≤ ·} ‖ΔM_s‖²)` of a locally square-integrable
martingale `M`. -/
noncomputable def martingaleControl (M : ι → Ω → F) (P : Measure Ω) [IsFiniteMeasure P]
    (𝓕 : Filtration ι mΩ) [𝓕.IsRightContinuous] [𝓕.IsComplete P] :
    ι → Ω → ℝ :=
  fun t ω ↦ 1 + 4 * ‖B‖ ^ 2 * (predQuadVariation M P 𝓕 t ω + jumpSqSumReal M t ω)

variable (B) in
/-- The control process `2 (C_M + ‖B‖ (1 + |A|))` of `X = X_⊥ + M + A`. -/
noncomputable def semimartingaleControl (M A : ι → Ω → F) (P : Measure Ω) [IsFiniteMeasure P]
    (𝓕 : Filtration ι mΩ) [𝓕.IsRightContinuous] [𝓕.IsComplete P] :
    ι → Ω → ℝ :=
  fun t ω ↦ 2 * (martingaleControl B M P 𝓕 t ω + ‖B‖ * (1 + variationProcess A ⊥ t ω))

/-- **Control process of a locally square-integrable martingale** (Métivier, proof of 23.9, with
corrected constants). -/
theorem IsLocallySquareIntegrable.isControlProcess (hM : IsLocallySquareIntegrable M 𝓕 P)
    (hM_adapted : StronglyAdapted 𝓕 M) (hM_cadlag : ∀ ω, IsCadlag (M · ω))
    (B : E →L[ℝ] F →L[ℝ] G) :
    IsControlProcess B M (martingaleControl B M P 𝓕) 𝓕 P := sorry

/-- **Control process of a semimartingale** (Métivier, 23.9 and 23.14, with corrected
constants). -/
theorem isControlProcess_semimartingaleControl (hM : IsLocallySquareIntegrable M 𝓕 P)
    (hM_adapted : StronglyAdapted 𝓕 M) (hM_cadlag : ∀ ω, IsCadlag (M · ω))
    (hA_adapted : StronglyAdapted 𝓕 A) (hA : HasFiniteVariation A)
    (hXMA : ∀ᵐ ω ∂P, ∀ t, X t ω = X ⊥ ω + M t ω + A t ω) :
    IsControlProcess B X (semimartingaleControl B M A P 𝓕) 𝓕 P := sorry

/-- **Existence of control processes** for Hilbert-valued semimartingales. -/
theorem IsSemimartingale.exists_isControlProcess (hX : IsSemimartingale X 𝓕 P)
    (B : E →L[ℝ] F →L[ℝ] G) :
    ∃ C : ι → Ω → ℝ, IsControlProcess B X C 𝓕 P := sorry

end SemimartingaleControl

/-! ### §4.3 Construction of the integral -/

section Construction

open Set

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]
  {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F} {A : ι → Ω → ℝ} {V : ι → Ω → E}

variable (𝓕) in
/-- A process `V` is integrable with respect to a process `A` with monotone paths if it is
predictable and `∫_{(⊥, t]} ‖V‖² dA < ∞` for all `t` and `ω`. -/
structure IsControlIntegrable (A : ι → Ω → ℝ) (V : ι → Ω → E) : Prop where
  isStronglyPredictable : IsStronglyPredictable 𝓕 V
  lintegral_ne_top (ω : Ω) (t : ι) :
    ∫⁻ s in Ioc ⊥ t, ‖V s ω‖ₑ ^ 2 ∂(stieltjesMeasureOfMono (A · ω)) ≠ ∞

/-- An **approximating sequence** for `V` with respect to the control process `A` of `X`: for
every `k`, `E[A_{τ_k-} ∫_{(⊥, τ_k)} ‖Wₙ - V‖² dA] ≤ C_k 4⁻ⁿ` with `C_k < ∞`. -/
structure IsApproxSeq (B : E →L[ℝ] F →L[ℝ] G) (X : ι → Ω → F) (A : ι → Ω → ℝ) (V : ι → Ω → E)
    {𝓕 : Filtration ι mΩ} (W : ℕ → SimpleProcess E 𝓕) (P : Measure Ω) : Prop
    extends IsControlIntegrable 𝓕 A V where
  isControlProcess : IsControlProcess B X A 𝓕 P
  exists_controlNormSq_le (k : ℕ) : ∃ C : ℝ≥0∞, C ≠ ∞ ∧ ∀ n,
    controlNormSq P A (controlTime A V k) (fun t ω ↦ W n t ω - V t ω) ≤ C * 4⁻¹ ^ n

/-- A process `V` is **`X`-integrable** if it is integrable with respect to some control process
of `X`. -/
def IsStochIntegrable (B : E →L[ℝ] F →L[ℝ] G) (V : ι → Ω → E) (X : ι → Ω → F)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop :=
  ∃ A : ι → Ω → ℝ, IsControlProcess B X A 𝓕 P ∧ IsControlIntegrable 𝓕 A V

open scoped Classical in
/-- The **stochastic integral** `t ↦ ∫_{(⊥, t]} B (V_s, dX_s)` with respect to control processes
(Métivier, 24.1 and 26.1): the pointwise limit of the elementary integrals along an approximating
sequence chosen once and for all, and `0` if there is none. -/
noncomputable def stochIntegral (B : E →L[ℝ] F →L[ℝ] G) (V : ι → Ω → E) (X : ι → Ω → F)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) : ι → Ω → G :=
  if h : ∃ (A : ι → Ω → ℝ) (W : ℕ → SimpleProcess E 𝓕), IsApproxSeq B X A V W P then
    fun t ω ↦ limUnder atTop fun n ↦ SimpleProcess.integral B (h.choose_spec.choose n) X t ω
  else 0

/-- **Existence of approximating sequences** (Métivier, 24.1, Lemma 1). -/
theorem exists_isApproxSeq [IsFiniteMeasure P] (hA : IsControlProcess B X A 𝓕 P)
    (hV : IsControlIntegrable 𝓕 A V) :
    ∃ W : ℕ → SimpleProcess E 𝓕, IsApproxSeq B X A V W P := sorry

variable [CompleteSpace G]

/-- **Characterization of the stochastic integral**: for every control process of `X` and every
approximating sequence, the elementary integrals converge almost surely to the integral. -/
theorem IsApproxSeq.ae_tendsto_stochIntegral [IsFiniteMeasure P]
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX : ∀ t, StronglyMeasurable (X t))
    {W : ℕ → SimpleProcess E 𝓕} (h : IsApproxSeq B X A V W P) :
    ∀ᵐ ω ∂P, ∀ t, Tendsto (fun n ↦ SimpleProcess.integral B (W n) X t ω) atTop
      (𝓝 (stochIntegral B V X 𝓕 P t ω)) := sorry

/-- **The control inequality extends to the stochastic integral** (Métivier, 24.4). -/
theorem lintegral_iSup_stochIntegral_le [IsFiniteMeasure P]
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX : ∀ t, StronglyMeasurable (X t))
    (hA : IsControlProcess B X A 𝓕 P) (hV : IsControlIntegrable 𝓕 A V)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    ∫⁻ ω, ⨆ (t : ι) (_ : (t : WithTop ι) < τ ω), ‖stochIntegral B V X 𝓕 P t ω‖ₑ ^ 2 ∂P ≤
      controlNormSq P A τ V := sorry

/-- **Dominated convergence theorem** (Métivier, 24.2 and 26.3). -/
theorem exists_subseq_tendstoUniformlyOn_stochIntegral [IsFiniteMeasure P]
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX : ∀ t, StronglyMeasurable (X t))
    (hA : IsControlProcess B X A 𝓕 P) {V' : ℕ → ι → Ω → E}
    (hV' : ∀ n, IsStronglyPredictable 𝓕 (V' n)) {Φ : ι → Ω → ℝ}
    (hΦ : IsControlIntegrable 𝓕 A Φ) (h_le : ∀ n t ω, ‖V' n t ω‖ ≤ Φ t ω)
    (h_lim : ∀ t ω, Tendsto (fun n ↦ V' n t ω) atTop (𝓝 (V t ω))) :
    IsControlIntegrable 𝓕 A V ∧ (∀ n, IsControlIntegrable 𝓕 A (V' n)) ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ ω ∂P, ∀ T : ι,
        TendstoUniformlyOn (fun n t ↦ stochIntegral B (V' (φ n)) X 𝓕 P t ω)
          (stochIntegral B V X 𝓕 P · ω) atTop (Iic T) := sorry

/-! ### §4.4 Jumps, stopping, linearity and associativity -/

/-- **Jumps of the stochastic integral** (Métivier, 24.3 (1°)). -/
theorem ae_jump_stochIntegral [IsFiniteMeasure P] (hX_cadlag : ∀ ω, IsCadlag (X · ω))
    (hX : ∀ t, StronglyMeasurable (X t)) (hV : IsStochIntegrable B V X 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, Function.jump (stochIntegral B V X 𝓕 P · ω) t
      = B (V t ω) (Function.jump (X · ω) t) := sorry

/-- **Stopping the stochastic integral** (Métivier, 24.3). -/
theorem ae_stoppedProcess_stochIntegral [IsFiniteMeasure P]
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) (hX : ∀ t, StronglyMeasurable (X t))
    (hA : IsControlProcess B X A 𝓕 P) (hV : IsControlIntegrable 𝓕 A V)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    ∀ᵐ ω ∂P, ∀ t, stoppedProcess (stochIntegral B V X 𝓕 P) τ t ω =
      stochIntegral B (fun (t : ι) ω ↦ if (t : WithTop ι) ≤ τ ω then V t ω else 0) X 𝓕 P t ω :=
  sorry

/-- The real process `t ↦ ∫_{(⊥, t]} ‖V‖² dA` (Métivier's `λ^A_t (V)`). It is `0` where the
integral is infinite. -/
noncomputable def sqNormIntegral (A : ι → Ω → ℝ) (V : ι → Ω → E) (t : ι) (ω : Ω) : ℝ :=
  (∫⁻ s in Ioc ⊥ t, ‖V s ω‖ₑ ^ 2 ∂(stieltjesMeasureOfMono (A · ω))).toReal

section Associativity

variable {E' I J : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E']
  [NormedAddCommGroup I] [NormedSpace ℝ I] [CompleteSpace I]
  [NormedAddCommGroup J] [NormedSpace ℝ J]
  {B₁ : E' →L[ℝ] G →L[ℝ] I} {B₃ : E' →L[ℝ] E →L[ℝ] J} {B₄ : J →L[ℝ] F →L[ℝ] I}

/-- **Associativity of the stochastic integral** (Métivier, 24.4 (2°)). -/
theorem ae_stochIntegral_stochIntegral [IsFiniteMeasure P]
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX : ∀ t, StronglyMeasurable (X t))
    (hA : IsControlProcess B X A 𝓕 P) (hA₄ : IsControlProcess B₄ X A 𝓕 P)
    (hB : ∀ x y z, B₁ x (B y z) = B₄ (B₃ x y) z) (hV : IsControlIntegrable 𝓕 A V)
    {S : ι → Ω → G} (hS_rc : ∀ ω, IsRightContinuous (S · ω))
    (hS_meas : ∀ t, StronglyMeasurable (S t))
    (hS : ∀ᵐ ω ∂P, ∀ t, S t ω = stochIntegral B V X 𝓕 P t ω) {W : ι → Ω → E'}
    (hW : IsControlIntegrable 𝓕 (fun t ω ↦ ‖B₃‖ * (A t ω + sqNormIntegral A V t ω)) W) :
    IsControlIntegrable 𝓕 A (fun t ω ↦ B₃ (W t ω) (V t ω)) ∧
      ∀ᵐ ω ∂P, ∀ t, stochIntegral B₁ W S 𝓕 P t ω =
        stochIntegral B₄ (fun s ω ↦ B₃ (W s ω) (V s ω)) X 𝓕 P t ω := sorry

end Associativity

/-- **The stochastic integral against a process with finite variation is the pathwise Stieltjes
integral** (Métivier, 24.4 (3°)). -/
theorem HasFiniteVariation.stochIntegral_ae_eq_stieltjesIntegralProcess [CompleteSpace F]
    [IsFiniteMeasure P] (hX_adapt : StronglyAdapted 𝓕 X) (hX : HasFiniteVariation X)
    (hV : IsStronglyPredictable 𝓕 V)
    (hV_int : ∀ ω t, ∫⁻ s in Ioc ⊥ t, ‖V s ω‖ₑ ^ 2
      ∂(stieltjesMeasureOfMono (variationProcess X ⊥ · ω)) ≠ ∞) :
    ∀ᵐ ω ∂P, ∀ t, stochIntegral B V X 𝓕 P t ω = stieltjesIntegralProcess B V X t ω := sorry

end Construction

/-! ### §4.5 Lenglart's inequality and convergence in probability -/

section Ucp

variable {ι Ω G : Type*} [Preorder ι] {mΩ : MeasurableSpace Ω} [NormedAddCommGroup G]

/-- The processes `Y n` converge to `Y'` **uniformly on compacts in probability** (ucp): for every
`T` and `ε > 0`, `P(sup_{t ≤ T} ‖Y n t - Y' t‖ ≥ ε) → 0`. -/
def TendstoUcp (P : Measure Ω) (Y : ℕ → ι → Ω → G) (Y' : ι → Ω → G) : Prop :=
  ∀ (T : ι) (ε : ℝ≥0∞), 0 < ε →
    Tendsto (fun n ↦ P {ω | ε ≤ ⨆ (t : ι) (_ : t ≤ T), ‖Y n t ω - Y' t ω‖ₑ}) atTop (𝓝 0)

/-- Limits in ucp are unique, up to indistinguishability. -/
theorem TendstoUcp.ae_eq [IsDirectedOrder ι] [Nonempty ι] [(atTop : Filter ι).IsCountablyGenerated]
    {P : Measure Ω} {Y : ℕ → ι → Ω → G} {Z Z' : ι → Ω → G} (h : TendstoUcp P Y Z)
    (h' : TendstoUcp P Y Z') :
    ∀ᵐ ω ∂P, ∀ t, Z t ω = Z' t ω := sorry

end Ucp

section Lenglart

open Set

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]
  {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F} {A : ι → Ω → ℝ} {V : ι → Ω → E}

/-- **An inequality of Lenglart type for the stochastic integral**:
`P(sup_{t ≤ T} ‖(∫ B (V, dX))_t‖ ≥ ε) ≤ η P(Ω) / ε² + P(A_T ∫_{(⊥, T]} ‖V‖² dA ≥ η)`. -/
theorem measure_le_iSup_stochIntegral_le [IsFiniteMeasure P]
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX : ∀ t, StronglyMeasurable (X t))
    (hA : IsControlProcess B X A 𝓕 P) (hV : IsControlIntegrable 𝓕 A V) (T : ι) {ε : ℝ≥0∞}
    (hε : ε ≠ 0) (hε_top : ε ≠ ∞) (η : ℝ≥0∞) :
    P {ω | ε ≤ ⨆ (t : ι) (_ : t ≤ T), ‖stochIntegral B V X 𝓕 P t ω‖ₑ} ≤
      η * P univ / ε ^ 2 + P {ω | η ≤ ENNReal.ofReal (A T ω) *
        ∫⁻ s in Ioc ⊥ T, ‖V s ω‖ₑ ^ 2 ∂(stieltjesMeasureOfMono (A · ω))} := sorry

/-- **Dominated convergence theorem in ucp**. -/
theorem tendstoUcp_stochIntegral [IsFiniteMeasure P]
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX : ∀ t, StronglyMeasurable (X t))
    (hA : IsControlProcess B X A 𝓕 P) {V' : ℕ → ι → Ω → E}
    (hV' : ∀ n, IsStronglyPredictable 𝓕 (V' n)) {Φ : ι → Ω → ℝ}
    (hΦ : IsControlIntegrable 𝓕 A Φ) (h_le : ∀ n t ω, ‖V' n t ω‖ ≤ Φ t ω)
    (h_lim : ∀ t ω, Tendsto (fun n ↦ V' n t ω) atTop (𝓝 (V t ω))) :
    TendstoUcp P (fun n ↦ stochIntegral B (V' n) X 𝓕 P) (stochIntegral B V X 𝓕 P) := sorry

end Lenglart

section LenglartDomination

variable {ι Ω : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **Lenglart's inequality** (Lenglart 1977, Jacod–Shiryaev I.3.30). -/
theorem measure_exists_le_le_add_div_of_dominated {X A : ι → Ω → ℝ}
    (hX : StronglyAdapted 𝓕 X)
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hA : StronglyAdapted 𝓕 A)
    (hA_mono : ∀ ω, Monotone (A · ω)) (hA_rc : ∀ ω, IsRightContinuous (A · ω))
    (hA_bot : ∀ ω, A ⊥ ω = 0) (T : ι)
    (h_dom : ∀ τ : Ω → WithTop ι, IsStoppingTime 𝓕 τ → (∀ ω, τ ω ≤ T) →
      ∫⁻ ω, ENNReal.ofReal (stoppedValue X τ ω) ∂P
        ≤ ∫⁻ ω, ENNReal.ofReal (stoppedValue A τ ω) ∂P)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    P {ω | ∃ t ≤ T, ε ≤ X t ω}
      ≤ (ENNReal.ofReal η * P Set.univ + ∫⁻ ω, ⨆ t ≤ T, ENNReal.ofReal (Function.jump (A · ω) t) ∂P)
          / ENNReal.ofReal ε + P {ω | η ≤ A T ω} := sorry

/-- **Lenglart's inequality for a predictable dominating process**. -/
theorem measure_exists_le_le_add_div_of_dominated_of_isStronglyPredictable {X A : ι → Ω → ℝ}
    (hX : StronglyAdapted 𝓕 X) (hX_rc : ∀ ω, IsRightContinuous (X · ω))
    (hA : IsStronglyPredictable 𝓕 A) (hA_mono : ∀ ω, Monotone (A · ω))
    (hA_rc : ∀ ω, IsRightContinuous (A · ω)) (hA_bot : ∀ ω, A ⊥ ω = 0) (T : ι)
    (h_dom : ∀ τ : Ω → WithTop ι, IsStoppingTime 𝓕 τ → (∀ ω, τ ω ≤ T) →
      ∫⁻ ω, ENNReal.ofReal (stoppedValue X τ ω) ∂P
        ≤ ∫⁻ ω, ENNReal.ofReal (stoppedValue A τ ω) ∂P)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    P {ω | ∃ t ≤ T, ε ≤ X t ω}
      ≤ ENNReal.ofReal η * P Set.univ / ENNReal.ofReal ε + P {ω | η ≤ A T ω} := sorry

end LenglartDomination

/-! ### §4.6 Uniqueness among extensions of the elementary integral -/

section Characterization

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]
  {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F} {A : ι → Ω → ℝ} {V : ι → Ω → E}

/-- An integral `I`, defined on a set `S` of processes, is an **extension of the elementary
integral** against `X`: it agrees with the elementary integral on simple processes, `S` is a vector
space on which `I` is linear, `I` respects indistinguishability, and `I` satisfies the dominated
convergence theorem in ucp. -/
structure IsElementaryIntegralExtension (B : E →L[ℝ] F →L[ℝ] G) (X : ι → Ω → F)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) (I : (ι → Ω → E) → ι → Ω → G)
    (S : Set (ι → Ω → E)) : Prop where
  mem_simple (W : SimpleProcess E 𝓕) : ⇑W ∈ S
  simple (W : SimpleProcess E 𝓕) : ∀ᵐ ω ∂P, ∀ t, I W t ω = SimpleProcess.integral B W X t ω
  add_mem {V₁ V₂ : ι → Ω → E} : V₁ ∈ S → V₂ ∈ S → V₁ + V₂ ∈ S
  add {V₁ V₂ : ι → Ω → E} : V₁ ∈ S → V₂ ∈ S →
    ∀ᵐ ω ∂P, ∀ t, I (V₁ + V₂) t ω = I V₁ t ω + I V₂ t ω
  smul_mem {V : ι → Ω → E} (c : ℝ) : V ∈ S → c • V ∈ S
  smul {V : ι → Ω → E} (c : ℝ) : V ∈ S → ∀ᵐ ω ∂P, ∀ t, I (c • V) t ω = c • I V t ω
  congr {V₁ V₂ : ι → Ω → E} : V₁ ∈ S → V₂ ∈ S → (∀ᵐ ω ∂P, ∀ t, V₁ t ω = V₂ t ω) →
    ∀ᵐ ω ∂P, ∀ t, I V₁ t ω = I V₂ t ω
  mem_of_tendsto {V' : ℕ → ι → Ω → E} {V Φ : ι → Ω → E} : (∀ n, V' n ∈ S) → Φ ∈ S →
    (∀ n t ω, ‖V' n t ω‖ ≤ ‖Φ t ω‖) → (∀ t ω, Tendsto (fun n ↦ V' n t ω) atTop (𝓝 (V t ω))) →
    V ∈ S
  tendstoUcp {V' : ℕ → ι → Ω → E} {V Φ : ι → Ω → E} : (∀ n, V' n ∈ S) → Φ ∈ S →
    (∀ n t ω, ‖V' n t ω‖ ≤ ‖Φ t ω‖) → (∀ t ω, Tendsto (fun n ↦ V' n t ω) atTop (𝓝 (V t ω))) →
    TendstoUcp P (fun n ↦ I (V' n)) (I V)

/-- **Uniqueness of the extension of the elementary integral**. -/
theorem IsElementaryIntegralExtension.ae_eq_stochIntegral [IsFiniteMeasure P]
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) (hX : ∀ t, StronglyMeasurable (X t))
    (hA : IsControlProcess B X A 𝓕 P) {I : (ι → Ω → E) → ι → Ω → G} {S : Set (ι → Ω → E)}
    (hI : IsElementaryIntegralExtension B X 𝓕 P I S)
    (hS : ∀ V, IsControlIntegrable 𝓕 A V → V ∈ S) (hV : IsControlIntegrable 𝓕 A V) :
    ∀ᵐ ω ∂P, ∀ t, I V t ω = stochIntegral B V X 𝓕 P t ω := sorry

end Characterization

/-! ### §4.7 The integral against square-integrable martingales and semimartingales -/

section Semimartingale

open Set

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]
  {B : E →L[ℝ] F →L[ℝ] G} {X M : ι → Ω → F} {V : ι → Ω → E}

/-- **Agreement of the stochastic integrals** (Métivier, 24.4 (5°)). -/
theorem IsSquareIntegrable.ae_stochIntegral_eq_stochasticIntegralL2
    (hM : IsSquareIntegrable M 𝓕 P) (hV : IsStronglyPredictable 𝓕 V) {C : ℝ}
    (h_le : ∀ t ω, ‖V t ω‖ ≤ C) (hV_mem : MemLp (Function.uncurry V) 2
      (predQuadVariationMeasure M P 𝓕)) :
    ∀ᵐ ω ∂P, ∀ t, stochIntegral B V M 𝓕 P t ω
      = stochasticIntegralL2 B hM (IsStronglyPredictable.toL2Predictable hV hV_mem) t ω := sorry

/-- **The stochastic integral against a locally square-integrable martingale** (Métivier,
24.4 (4°)). -/
theorem IsLocallySquareIntegrable.exists_isLocallySquareIntegrable_stochIntegral
    (hM : IsLocallySquareIntegrable M 𝓕 P) (hM_adapted : StronglyAdapted 𝓕 M)
    (hM_cadlag : ∀ ω, IsCadlag (M · ω)) (hV : IsStronglyPredictable 𝓕 V) {C : ℝ}
    (h_le : ∀ t ω, ‖V t ω‖ ≤ C) :
    ∃ Y : ι → Ω → G, IsLocallySquareIntegrable Y 𝓕 P ∧ StronglyAdapted 𝓕 Y ∧
      (∀ ω, IsCadlag (Y · ω)) ∧ Y ⊥ = 0 ∧
      ∀ᵐ ω ∂P, ∀ t, Y t ω = stochIntegral B V M 𝓕 P t ω := sorry

/-- **The stochastic integral against a semimartingale is a semimartingale** (Métivier, 24.4). -/
theorem IsSemimartingale.exists_isSemimartingale_stochIntegral (hX : IsSemimartingale X 𝓕 P)
    (hV : IsStronglyPredictable 𝓕 V) {C : ℝ} (h_le : ∀ t ω, ‖V t ω‖ ≤ C) :
    ∃ Y : ι → Ω → G, IsSemimartingale Y 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, Y t ω = stochIntegral B V X 𝓕 P t ω := sorry

/-- **Locally bounded predictable processes are integrable** against a semimartingale. -/
theorem IsSemimartingale.isStochIntegrable_of_bddAbove (hX : IsSemimartingale X 𝓕 P)
    (hV : IsStronglyPredictable 𝓕 V) (h_bdd : ∀ ω t, BddAbove ((fun s ↦ ‖V s ω‖) '' Iic t)) :
    IsStochIntegrable B V X 𝓕 P := sorry

end Semimartingale

/-! ## Layer 5: The Émery topology and the integral on `L(X)` -/

/-! ### §5.1 The Émery topology -/

section Emery

variable {ι Ω G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]
  [NormedAddCommGroup G] [NormedSpace ℝ G] {mΩ : MeasurableSpace Ω}

/-- The processes `Y n` converge to `Y'` in the **Émery topology**: `Y n ⊥ → Y' ⊥` in probability
and, for every `T` and `ε > 0`, `sup_K P(sup_{t ≤ T} ‖(∫ K d(Y n - Y'))_t‖ ≥ ε) → 0`, the
supremum running over the predictable real processes `K` with `|K| ≤ 1`. -/
def TendstoEmery (𝓕 : Filtration ι mΩ) (P : Measure Ω) (Y : ℕ → ι → Ω → G) (Y' : ι → Ω → G) :
    Prop :=
  TendstoInMeasure P (fun n ↦ Y n ⊥) atTop (Y' ⊥) ∧
  ∀ (T : ι) (ε : ℝ≥0∞), 0 < ε →
    Tendsto (fun n ↦ ⨆ (K : ι → Ω → ℝ) (_ : IsStronglyPredictable 𝓕 K) (_ : ∀ t ω, |K t ω| ≤ 1),
      P {ω | ε ≤ ⨆ (t : ι) (_ : t ≤ T),
        ‖stochIntegral (ContinuousLinearMap.lsmul ℝ ℝ) K (fun t ω ↦ Y n t ω - Y' t ω) 𝓕 P t ω‖ₑ})
      atTop (𝓝 0)

/-- The processes `Y n` form a **Cauchy sequence in the Émery topology**. -/
def CauchyEmery (𝓕 : Filtration ι mΩ) (P : Measure Ω) (Y : ℕ → ι → Ω → G) : Prop :=
  (∀ ε : ℝ≥0∞, 0 < ε →
    Tendsto (fun p : ℕ × ℕ ↦ P {ω | ε ≤ edist (Y p.1 ⊥ ω) (Y p.2 ⊥ ω)}) atTop (𝓝 0)) ∧
  ∀ (T : ι) (ε : ℝ≥0∞), 0 < ε →
    Tendsto (fun p : ℕ × ℕ ↦ ⨆ (K : ι → Ω → ℝ) (_ : IsStronglyPredictable 𝓕 K)
      (_ : ∀ t ω, |K t ω| ≤ 1), P {ω | ε ≤ ⨆ (t : ι) (_ : t ≤ T),
        ‖stochIntegral (ContinuousLinearMap.lsmul ℝ ℝ) K
          (fun t ω ↦ Y p.1 t ω - Y p.2 t ω) 𝓕 P t ω‖ₑ}) atTop (𝓝 0)

end Emery

section EmeryDominated

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}

/-- **Dominated convergence theorem in the Émery topology** for the integral with respect to a
control process. -/
theorem tendstoEmery_stochIntegral {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F} {A : ι → Ω → ℝ}
    {V : ι → Ω → E} (hX_rc : ∀ ω, IsRightContinuous (X · ω))
    (hX : ∀ t, StronglyMeasurable (X t))
    (hA : IsControlProcess B X A 𝓕 P) {V' : ℕ → ι → Ω → E}
    (hV' : ∀ n, IsStronglyPredictable 𝓕 (V' n)) {Φ : ι → Ω → ℝ}
    (hΦ : IsControlIntegrable 𝓕 A Φ) (h_le : ∀ n t ω, ‖V' n t ω‖ ≤ Φ t ω)
    (h_lim : ∀ t ω, Tendsto (fun n ↦ V' n t ω) atTop (𝓝 (V t ω)))
    {Y : ℕ → ι → Ω → G} (hY_rc : ∀ n ω, IsRightContinuous (Y n · ω))
    (hY_meas : ∀ n t, StronglyMeasurable (Y n t))
    (hY_eq : ∀ n, ∀ᵐ ω ∂P, ∀ t, Y n t ω = stochIntegral B (V' n) X 𝓕 P t ω)
    {Z : ι → Ω → G} (hZ_rc : ∀ ω, IsRightContinuous (Z · ω))
    (hZ_meas : ∀ t, StronglyMeasurable (Z t))
    (hZ_eq : ∀ᵐ ω ∂P, ∀ t, Z t ω = stochIntegral B V X 𝓕 P t ω) :
    TendstoEmery 𝓕 P Y Z := sorry

end EmeryDominated

section EmeryHilbert

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **Convergence in the Émery topology implies convergence in ucp**, for semimartingales. -/
theorem TendstoEmery.tendstoUcp {Y : ℕ → ι → Ω → G} {Y' : ι → Ω → G}
    (h : TendstoEmery 𝓕 P Y Y') (hY : ∀ n, IsSemimartingale (Y n) 𝓕 P)
    (hY' : IsSemimartingale Y' 𝓕 P) :
    TendstoUcp P Y Y' := sorry

/-! ### §5.2 The decomposition class -/

variable {B : E →L[ℝ] F →L[ℝ] G} {X N A : ι → Ω → F} {V : ι → Ω → E}

/-- A predictable process `V` is **integrable for a decomposition of the semimartingale `X`**
(He–Wang–Yan, 9.13): `X = X_⊥ + N + A` up to indistinguishability, with `N` an adapted locally
square-integrable martingale with càdlàg paths and `A` an adapted process of finite variation, such
that almost surely `∫ ‖V‖² d⟨N⟩ < ∞` on every interval `(⊥, t]`, and `V` is integrable against `dA`
along every path. -/
def IsDecompositionIntegrable (V : ι → Ω → E) (X : ι → Ω → F)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) [IsFiniteMeasure P] [𝓕.IsRightContinuous]
    [𝓕.IsComplete P] : Prop :=
  ∃ N A : ι → Ω → F, IsLocallySquareIntegrable N 𝓕 P ∧ StronglyAdapted 𝓕 N ∧
    (∀ ω, IsCadlag (N · ω)) ∧ StronglyAdapted 𝓕 A ∧ HasFiniteVariation A ∧
    (∀ᵐ ω ∂P, ∀ t, X t ω = X ⊥ ω + N t ω + A t ω) ∧ IsStronglyPredictable 𝓕 V ∧
    (∀ᵐ ω ∂P, ∀ t, ∫⁻ s in Set.Ioc ⊥ t, ‖V s ω‖ₑ ^ 2
      ∂(stieltjesMeasureOfMono (predQuadVariation N P 𝓕 · ω)) ≠ ∞) ∧
    StieltjesIntegrable V A

open Classical in
/-- The integral `∫ B (V, dN) + ∫ B (V, dA)` of a process `V` integrable for a decomposition
`X = X_⊥ + N + A` chosen once and for all, the second integral being a Stieltjes integral; `0` if
`V` is not integrable. -/
noncomputable def decompositionIntegral (B : E →L[ℝ] F →L[ℝ] G) (V : ι → Ω → E) (X : ι → Ω → F)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) [IsFiniteMeasure P] [𝓕.IsRightContinuous]
    [𝓕.IsComplete P] : ι → Ω → G :=
  if h : IsDecompositionIntegrable V X 𝓕 P then
    stochIntegral B V h.choose 𝓕 P + stieltjesIntegralProcess B V h.choose_spec.choose
  else 0

/-- Notation for `decompositionIntegral B V X 𝓕 P`. -/
scoped notation:25 V " ●ᵈ[" B "; " 𝓕 ", " P "] " X => decompositionIntegral B V X 𝓕 P

/-- **Weighted Bessel inequality for the jumps**: `E ∑_{s ≤ t} ‖V_s‖² ‖ΔM_s‖² ≤ ∫ ‖V‖² dμ_M`. -/
theorem IsSquareIntegrable.lintegral_tsum_enorm_sq_mul_enorm_jump_sq_le {M : ι → Ω → F}
    (hM : IsSquareIntegrable M 𝓕 P) (hV : IsStronglyPredictable 𝓕 V) (t : ι) :
    ∫⁻ ω, ∑' s : Set.Iic t, ‖V s ω‖ₑ ^ 2 * ‖Function.jump (M · ω) s‖ₑ ^ 2 ∂P
      ≤ ∫⁻ p, ‖V p.1 p.2‖ₑ ^ 2 ∂(predQuadVariationMeasure M P 𝓕) := sorry

/-- **The integral does not depend on the decomposition.** -/
theorem IsSemimartingale.decompositionIntegral_indistinguishable (hX : IsSemimartingale X 𝓕 P)
    (hN : IsLocallySquareIntegrable N 𝓕 P) (hN_ad : StronglyAdapted 𝓕 N)
    (hN_cadlag : ∀ ω, IsCadlag (N · ω)) (hA_ad : StronglyAdapted 𝓕 A) (hA : HasFiniteVariation A)
    (hXNA : ∀ᵐ ω ∂P, ∀ t, X t ω = X ⊥ ω + N t ω + A t ω) (hV : IsStronglyPredictable 𝓕 V)
    (hVN : ∀ᵐ ω ∂P, ∀ t, ∫⁻ s in Set.Ioc ⊥ t, ‖V s ω‖ₑ ^ 2
      ∂(stieltjesMeasureOfMono (predQuadVariation N P 𝓕 · ω)) ≠ ∞)
    (hVA : StieltjesIntegrable V A) :
    ∀ᵐ ω ∂P, ∀ t, (V ●ᵈ[B; 𝓕, P] X) t ω
      = stochIntegral B V N 𝓕 P t ω + stieltjesIntegralProcess B V A t ω := sorry

/-- **The class of integrands is stable under addition.** -/
theorem IsSemimartingale.isDecompositionIntegrable_add (hX : IsSemimartingale X 𝓕 P)
    {V₁ V₂ : ι → Ω → E} (hV₁ : IsDecompositionIntegrable V₁ X 𝓕 P)
    (hV₂ : IsDecompositionIntegrable V₂ X 𝓕 P) :
    IsDecompositionIntegrable (V₁ + V₂) X 𝓕 P := sorry

end EmeryHilbert

/-! ### §5.3 The class `L(X)` and the integral -/

section SemimartIntegral

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F} {V V₁ V₂ : ι → Ω → E}

/-- A predictable process `V` is **integrable with respect to `X`** for the bilinear map `B`,
`V ∈ L(X)`, if versions of the integrals `∫ B (V 1_{‖V‖ ≤ n}, dX)` of its truncations, which are
bounded, converge in the Émery topology to a semimartingale. -/
def IsSemimartIntegrable (B : E →L[ℝ] F →L[ℝ] G) (V : ι → Ω → E) (X : ι → Ω → F)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop :=
  IsStronglyPredictable 𝓕 V ∧ ∃ Z : ι → Ω → G, IsSemimartingale Z 𝓕 P ∧
    ∃ Y : ℕ → ι → Ω → G, (∀ n, IsSemimartingale (Y n) 𝓕 P) ∧
      (∀ n : ℕ, ∀ᵐ ω ∂P, ∀ t, Y n t ω
        = stochIntegral B (fun t ω ↦ if ‖V t ω‖ ≤ n then V t ω else 0) X 𝓕 P t ω) ∧
      TendstoEmery 𝓕 P Y Z

open Classical in
/-- The **stochastic integral** `∫ B (V, dX)` of `V ∈ L(X)`: the limit in the Émery topology of
the integrals of the truncations `V 1_{‖V‖ ≤ n}`, normalized to vanish at `⊥`; `0` if `V ∉ L(X)`. -/
noncomputable def semimartIntegral (B : E →L[ℝ] F →L[ℝ] G) (V : ι → Ω → E) (X : ι → Ω → F)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) : ι → Ω → G :=
  if h : IsSemimartIntegrable B V X 𝓕 P then fun t ω ↦ h.2.choose t ω - h.2.choose ⊥ ω else 0

/-- Notation for `semimartIntegral B V X 𝓕 P`. -/
scoped notation:25 V " ●[" B "; " 𝓕 ", " P "] " X => semimartIntegral B V X 𝓕 P

/-- Notation for `semimartIntegral B V X 𝓕 P` with `B` the scalar multiplication. -/
scoped notation:25 V " ●[" 𝓕 ", " P "] " X =>
  semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P

/-- **The integral is a semimartingale**, with no hypothesis on the filtration or on `V`. -/
theorem isSemimartingale_semimartIntegral [IsFiniteMeasure P] :
    IsSemimartingale (V ●[B; 𝓕, P] X) 𝓕 P := sorry

variable [IsFiniteMeasure P] [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **The integrals of the truncations converge to the integral** in the Émery topology. -/
theorem IsSemimartIntegrable.tendstoEmery (hV : IsSemimartIntegrable B V X 𝓕 P)
    {Y : ℕ → ι → Ω → G} (hY : ∀ n, IsSemimartingale (Y n) 𝓕 P)
    (hY_eq : ∀ n : ℕ, ∀ᵐ ω ∂P, ∀ t, Y n t ω
      = stochIntegral B (fun t ω ↦ if ‖V t ω‖ ≤ n then V t ω else 0) X 𝓕 P t ω) :
    TendstoEmery 𝓕 P Y (V ●[B; 𝓕, P] X) := sorry

/-- **The processes integrable for a decomposition are integrable**, with the same integral. -/
theorem IsSemimartingale.isSemimartIntegrable_of_isDecompositionIntegrable
    (hX : IsSemimartingale X 𝓕 P) (hV : IsDecompositionIntegrable V X 𝓕 P) :
    IsSemimartIntegrable B V X 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, (V ●[B; 𝓕, P] X) t ω = (V ●ᵈ[B; 𝓕, P] X) t ω := sorry

/-- **`L(X)` is closed under addition and the integral is additive.** -/
theorem IsSemimartIntegrable.add (hX : IsSemimartingale X 𝓕 P)
    (hV₁ : IsSemimartIntegrable B V₁ X 𝓕 P) (hV₂ : IsSemimartIntegrable B V₂ X 𝓕 P) :
    IsSemimartIntegrable B (V₁ + V₂) X 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, ((V₁ + V₂) ●[B; 𝓕, P] X) t ω = (V₁ ●[B; 𝓕, P] X) t ω
        + (V₂ ●[B; 𝓕, P] X) t ω := sorry

/-- **Uniqueness of the integral** among the extensions of the elementary integral. -/
theorem IsElementaryIntegralExtension.ae_eq_semimartIntegral (hX : IsSemimartingale X 𝓕 P)
    {I : (ι → Ω → E) → ι → Ω → G} {S : Set (ι → Ω → E)}
    (hI : IsElementaryIntegralExtension B X 𝓕 P I S)
    (hS : ∀ V, IsSemimartIntegrable B V X 𝓕 P → V ∈ S) (hV : IsSemimartIntegrable B V X 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, I V t ω = (V ●[B; 𝓕, P] X) t ω := sorry

/-! ### §5.4 Properties of the integral -/

/-- **Jumps of the integral**. -/
theorem IsSemimartIntegrable.ae_jump_semimartIntegral (hX : IsSemimartingale X 𝓕 P)
    (hV : IsSemimartIntegrable B V X 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, Function.jump ((V ●[B; 𝓕, P] X) · ω) t
      = B (V t ω) (Function.jump (X · ω) t) := sorry

/-- **Stopping the integrator**. -/
theorem IsSemimartIntegrable.stoppedProcess (hX : IsSemimartingale X 𝓕 P)
    (hV : IsSemimartIntegrable B V X 𝓕 P) {τ : Ω → WithTop ι} (hτ : IsStoppingTime 𝓕 τ) :
    IsSemimartIntegrable B V (MeasureTheory.stoppedProcess X τ) 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, (V ●[B; 𝓕, P] MeasureTheory.stoppedProcess X τ) t ω
        = MeasureTheory.stoppedProcess (V ●[B; 𝓕, P] X) τ t ω := sorry

section Associativity

variable {E' J I : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup J]
  [NormedSpace ℝ J] [NormedAddCommGroup I] [InnerProductSpace ℝ I] [CompleteSpace I]
  {B₁ : E' →L[ℝ] G →L[ℝ] I} {B₃ : E' →L[ℝ] E →L[ℝ] J} {B₄ : J →L[ℝ] F →L[ℝ] I}
  {W : ι → Ω → E'}

/-- **Associativity of the integral for bilinear maps**. -/
theorem IsSemimartIntegrable.isSemimartIntegrable_semimartIntegral_iff_bilin
    (hX : IsSemimartingale X 𝓕 P) (hV : IsSemimartIntegrable B V X 𝓕 P)
    (hB : ∀ x y z, B₁ x (B y z) = B₄ (B₃ x y) z) (hW : IsStronglyPredictable 𝓕 W) :
    (IsSemimartIntegrable B₁ W (V ●[B; 𝓕, P] X) 𝓕 P ↔
      IsSemimartIntegrable B₄ (fun t ω ↦ B₃ (W t ω) (V t ω)) X 𝓕 P) ∧
    (IsSemimartIntegrable B₁ W (V ●[B; 𝓕, P] X) 𝓕 P →
      ∀ᵐ ω ∂P, ∀ t, (W ●[B₁; 𝓕, P] (V ●[B; 𝓕, P] X)) t ω
        = ((fun t ω ↦ B₃ (W t ω) (V t ω)) ●[B₄; 𝓕, P] X) t ω) := sorry

end Associativity

/-! ### §5.5 Real integrands: Mémin's theorem -/

/-- **The integrable real processes** (Mémin): for real integrands, `L(X)` is the decomposition
class. -/
theorem IsSemimartingale.isSemimartIntegrable_iff_isDecompositionIntegrable
    (hX : IsSemimartingale X 𝓕 P) {V : ι → Ω → ℝ} :
    IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P ↔
      IsDecompositionIntegrable V X 𝓕 P := sorry

end SemimartIntegral

/-! ### §5.6 Local martingales and σ-martingales -/

section SigmaMartingale

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}

/-- A process `X` is a **σ-martingale** if it is a semimartingale and `∫ H dX` is a local
martingale for some predictable real process `H > 0` in `L(X)`. -/
def IsSigmaMartingale (X : ι → Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω) : Prop :=
  IsSemimartingale X 𝓕 P ∧ ∃ H : ι → Ω → ℝ, (∀ t ω, 0 < H t ω) ∧
    IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) H X 𝓕 P ∧
    IsLocalMartingale (H ●[𝓕, P] X) 𝓕 P

variable [IsFiniteMeasure P] [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **The integral against a local martingale is a σ-martingale.** -/
theorem IsLocalMartingale.isSigmaMartingale_semimartIntegral {M : ι → Ω → F}
    (hM : IsLocalMartingale M 𝓕 P) (hM_ad : StronglyAdapted 𝓕 M)
    (hM_cadlag : ∀ ω, IsCadlag (M · ω)) {B : E →L[ℝ] F →L[ℝ] G} {V : ι → Ω → E}
    (hV : IsSemimartIntegrable B V M 𝓕 P) :
    IsSigmaMartingale (V ●[B; 𝓕, P] M) 𝓕 P := sorry

/-- **σ-martingales are the integrals against local martingales** (Émery). -/
theorem isSigmaMartingale_iff_exists_isLocalMartingale {X : ι → Ω → F} :
    IsSigmaMartingale X 𝓕 P ↔ IsSemimartingale X 𝓕 P ∧
      ∃ (M : ι → Ω → F) (V : ι → Ω → ℝ), IsLocalMartingale M 𝓕 P ∧ StronglyAdapted 𝓕 M ∧
        (∀ ω, IsCadlag (M · ω)) ∧ IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) V M 𝓕 P ∧
        ∀ᵐ ω ∂P, ∀ t, X t ω - X ⊥ ω = (V ●[𝓕, P] M) t ω := sorry

end SigmaMartingale

/-! ## Layer 6: Quasimartingales and the Bichteler–Dellacherie theorem -/

/-! ### §6.1 Good integrators -/

section GoodIntegrator

variable {ι Ω E F G : Type*} [LinearOrder ι] [OrderBot ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- A process `X` is a **good integrator** for the bilinear map `B` if, at every time `t`, the
elementary integrals `(V ●[B] X)_t` of the simple processes `V` bounded by `1` are bounded in
probability. -/
def IsGoodIntegrator (B : E →L[ℝ] F →L[ℝ] G) (X : ι → Ω → F) (𝓕 : Filtration ι mΩ)
    (P : Measure Ω) : Prop :=
  ∀ t, ∀ ε : ℝ≥0∞, 0 < ε → ∃ C : ℝ, ∀ V : SimpleProcess E 𝓕, (∀ s ω, ‖V s ω‖ ≤ 1) →
    P {ω | C ≤ ‖SimpleProcess.integral B V X t ω‖} ≤ ε

/-- A simple process for a filtration `𝓖` is a simple process for every larger filtration. -/
def SimpleProcess.ofLE {𝓕 𝓖 : Filtration ι mΩ} (h : 𝓖 ≤ 𝓕) (V : SimpleProcess E 𝓖) :
    SimpleProcess E 𝓕 where
  valueBot := V.valueBot
  value := V.value
  le_of_mem_support_value := V.le_of_mem_support_value
  stronglyMeasurable_valueBot := V.stronglyMeasurable_valueBot.mono (h ⊥)
  stronglyMeasurable_value' p hp := (V.stronglyMeasurable_value' p hp).mono (h p.1)
  bounded_valueBot := V.bounded_valueBot
  bounded_value := V.bounded_value

variable {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F} {𝓕 𝓖 : Filtration ι mΩ} {P Q : Measure Ω}

/-- A good integrator for `B` is a good integrator for `B ∘ L`, for `L` of norm at most `1`. -/
theorem IsGoodIntegrator.comp_left {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E']
    (hX : IsGoodIntegrator B X 𝓕 P) (L : E' →L[ℝ] E) (hL : ‖L‖ ≤ 1) :
    IsGoodIntegrator (B.comp L) X 𝓕 P := sorry

/-- A good integrator for a filtration is a good integrator for every smaller filtration. -/
theorem IsGoodIntegrator.of_le (h : 𝓖 ≤ 𝓕) (hX : IsGoodIntegrator B X 𝓕 P) :
    IsGoodIntegrator B X 𝓖 P := sorry

/-- **Uniform absolute continuity** of finite measures. -/
theorem Measure.AbsolutelyContinuous.exists_pos_measure_lt [IsFiniteMeasure P]
    [IsFiniteMeasure Q] (hQP : Q ≪ P) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ δ > 0, ∀ s, P s < δ → Q s < ε := sorry

/-- A good integrator under `P` is a good integrator under every finite measure `Q ≪ P`. -/
theorem IsGoodIntegrator.of_absolutelyContinuous [IsFiniteMeasure P] [IsFiniteMeasure Q]
    (hQP : Q ≪ P) (hX : IsGoodIntegrator B X 𝓕 P) : IsGoodIntegrator B X 𝓕 Q := sorry

end GoodIntegrator

section ControlGood

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [SecondCountableTopology ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G] {mΩ : MeasurableSpace Ω} {P : Measure Ω}
  {𝓕 : Filtration ι mΩ}

/-- **A process with a control process is a good integrator.** -/
theorem IsControlProcess.isGoodIntegrator [IsFiniteMeasure P] {B : E →L[ℝ] F →L[ℝ] G}
    {X : ι → Ω → F} {A : ι → Ω → ℝ} (hA : IsControlProcess B X A 𝓕 P)
    (hX : ∀ t, StronglyMeasurable (X t)) :
    IsGoodIntegrator B X 𝓕 P := sorry

end ControlGood

section SemimartingaleGood

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [CompleteSpace F] [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [𝓕.IsRightContinuous] [𝓕.IsComplete P] {X : ι → Ω → F}

/-- **Semimartingales are good integrators**, for every bilinear map. -/
theorem IsSemimartingale.isGoodIntegrator (hX : IsSemimartingale X 𝓕 P)
    (B : E →L[ℝ] F →L[ℝ] G) : IsGoodIntegrator B X 𝓕 P := sorry

end SemimartingaleGood

/-! ### §6.2 Mean variation along grids -/

section Grid

variable {ι : Type*} [LinearOrder ι]

open Finset in
/-- The successor of `s` in the finite set `G`: the least element of `G` larger than `s`, or `s`
itself if there is none. -/
noncomputable def gridNext (G : Finset ι) (s : ι) : ι :=
  if h : {u ∈ G | s < u}.Nonempty then {u ∈ G | s < u}.min' h else s

/-- Helper statement for the definitions next to it, not a target of the README. -/
theorem le_gridNext {G : Finset ι} {s : ι} : s ≤ gridNext G s := sorry

/-- **Telescoping along a finite grid.** -/
theorem sum_gridNext_sub {G : Finset ι} {M : Type*} [AddCommGroup M] (f : ι → M) {a b : ι}
    (ha : a ∈ G) (hb : b ∈ G) (hab : a ≤ b) :
    ∑ s ∈ G with a ≤ s ∧ s < b, (f (gridNext G s) - f s) = f b - f a := sorry

end Grid

section GridSimple

variable {ι Ω E F G' κ : Type*} [LinearOrder ι] [OrderBot ι] {mΩ : MeasurableSpace Ω}
  {𝓕 : Filtration ι mΩ} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [NormedAddCommGroup G'] [NormedSpace ℝ G'] {B : E →L[ℝ] F →L[ℝ] G'}

/-- The simple process `∑_{i ∈ I} c i 1_{(a i, b i]}`, for `𝓕 (a i)`-measurable bounded `c i`. -/
noncomputable def SimpleProcess.ofFamily (I : Finset κ) (a b : κ → ι)
    (hab : ∀ i ∈ I, a i ≤ b i) (c : κ → Ω → E) (hc : ∀ i ∈ I, StronglyMeasurable[𝓕 (a i)] (c i))
    (hc_bdd : ∃ C, ∀ i ∈ I, ∀ ω, ‖c i ω‖ ≤ C) : SimpleProcess E 𝓕 where
  valueBot := 0
  value := ∑ i ∈ I, Finsupp.single (a i, b i) (c i)
  le_of_mem_support_value p hp := by
    classical
    obtain ⟨i, hi, hp⟩ := Finset.mem_biUnion.1 (Finsupp.support_finsetSum hp)
    rw [Finset.mem_singleton.1 (Finsupp.support_single_subset hp)]
    exact hab i hi
  stronglyMeasurable_valueBot := stronglyMeasurable_const
  stronglyMeasurable_value' p _ := by
    rw [Finsupp.finsetSum_apply]
    refine Finset.stronglyMeasurable_sum _ fun i hi ↦ ?_
    rw [Finsupp.single_apply]
    split_ifs with h
    · exact h ▸ hc i hi
    · exact stronglyMeasurable_const
  bounded_valueBot := ⟨0, fun _ ↦ by simp⟩
  bounded_value := by
    obtain ⟨C, hC⟩ := hc_bdd
    refine ⟨∑ _i ∈ I, max C 0, fun p _ ω ↦ ?_⟩
    rw [Finsupp.finsetSum_apply, Finset.sum_apply]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i hi ↦ ?_)
    rw [Finsupp.single_apply]
    split_ifs
    · exact (hC i hi ω).trans (le_max_left _ _)
    · simp

/-- On a finite grid `G`, the simple process equal to `c s` on `(s, gridNext G s]` for `s ∈ G`. -/
noncomputable def SimpleProcess.ofGrid (G : Finset ι) (c : ι → Ω → E)
    (hc : ∀ s ∈ G, StronglyMeasurable[𝓕 s] (c s)) (hc_bdd : ∃ C, ∀ s ∈ G, ∀ ω, ‖c s ω‖ ≤ C) :
    SimpleProcess E 𝓕 :=
  SimpleProcess.ofFamily G id (gridNext G) (fun _ _ ↦ le_gridNext) c hc hc_bdd

/-- **The elementary integral on a grid.** -/
theorem SimpleProcess.integral_apply_eq_sum_gridNext {G : Finset ι} (V : SimpleProcess E 𝓕)
    (hG : ∀ p ∈ V.value.support, p.1 ∈ G ∧ p.2 ∈ G) (X : ι → Ω → F) (t : ι) (ω : Ω) :
    SimpleProcess.integral B V X t ω = ∑ s ∈ G,
      B (V (gridNext G s) ω) (X (min (gridNext G s) t) ω - X (min s t) ω) := sorry

/-- **Maximal inequality on a grid.** -/
theorem measure_exists_le_norm_integral_le {P : Measure Ω} {X : ι → Ω → F} {T : ι}
    {G : Finset ι} (hX : StronglyAdapted 𝓕 X) {C : ℝ} {ε : ℝ≥0∞}
    (hX_good : ∀ V : SimpleProcess E 𝓕, (∀ s ω, ‖V s ω‖ ≤ 1) →
      P {ω | C ≤ ‖SimpleProcess.integral B V X T ω‖} ≤ ε)
    (V : SimpleProcess E 𝓕) (hV : ∀ s ω, ‖V s ω‖ ≤ 1)
    (hG : ∀ p ∈ V.value.support, p.1 ∈ G ∧ p.2 ∈ G) :
    P {ω | ∃ u ∈ G, u ≤ T ∧ C ≤ ‖SimpleProcess.integral B V X u ω‖} ≤ ε := sorry

end GridSimple

section GoodIntegratorBefore

variable {ι Ω E F G' : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] {mΩ : MeasurableSpace Ω} {P : Measure Ω} {𝓕 : Filtration ι mΩ}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G'] [NormedSpace ℝ G'] {B : E →L[ℝ] F →L[ℝ] G'} {X : ι → Ω → F}

/-- A good integrator `X` stopped strictly before a random time `τ`, such that the stopped process
is bounded by `c`, is a good integrator. -/
theorem isGoodIntegrator_stoppedProcessBefore (hX : StronglyAdapted 𝓕 X)
    (hX_good : IsGoodIntegrator B X 𝓕 P) {τ : Ω → WithTop ι} {c : ℝ}
    (hY_bdd : ∀ t ω, ‖stoppedProcessBefore X τ t ω‖ ≤ c) :
    IsGoodIntegrator B (stoppedProcessBefore X τ) 𝓕 P := sorry

end GoodIntegratorBefore

section MeanVariation

variable {ι Ω E : Type*} [LinearOrder ι] {mΩ : MeasurableSpace Ω} {P : Measure Ω}
  {𝓕 : Filtration ι mΩ} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The mean variation of `Y` along the finite grid `G` before the random time `ρ`:
`∑_{s ∈ G} E[1_{s < ρ} ‖E[Y_{s⁺} - Y_s | 𝓕_s]‖]`, where `s⁺ = gridNext G s`. -/
noncomputable def stoppedMeanVariation (Y : ι → Ω → E) (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    (G : Finset ι) (ρ : Ω → WithTop ι) : ℝ :=
  ∑ s ∈ G, ∫ ω, {ω | (s : WithTop ι) < ρ ω}.indicator
    (fun ω ↦ ‖P[Y (gridNext G s) - Y s | 𝓕 s] ω‖) ω ∂P

/-- **The mean variation bound** (Beiglböck–Siorpaes, Lemma 3.2). -/
theorem integral_integral_stoppedProcess_le [OrderBot ι] [IsFiniteMeasure P] {Y : ι → Ω → E}
    {K : ℝ} {G : Finset ι} {ρ : Ω → WithTop ι} {T : ι} (hY : StronglyAdapted 𝓕 Y)
    (hY_bdd : ∀ t ω, ‖Y t ω‖ ≤ K) (hρ : IsStoppingTime 𝓕 ρ) (V : SimpleProcess (E →L[ℝ] ℝ) 𝓕)
    (hG : ∀ p ∈ V.value.support, p.1 ∈ G ∧ p.2 ∈ G) (hV : ∀ t ω, ‖V t ω‖ ≤ 1)
    (hGT : ∀ s ∈ G, s ≤ T) :
    ∫ ω, SimpleProcess.integralEval V (stoppedProcess Y ρ) T ω ∂P
      ≤ stoppedMeanVariation Y 𝓕 P G ρ + 2 * K * P.real Set.univ := sorry

end MeanVariation

section Direction

variable {ι Ω H : Type*} [LinearOrder ι] {mΩ : MeasurableSpace Ω} {P : Measure Ω}
  {𝓕 : Filtration ι mΩ} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
  {Y : ι → Ω → H} {G : Finset ι}

/-- The functional `⟪u, ·⟫`, for `u` the direction of the conditional increment
`E[Y_{s⁺} - Y_s | 𝓕_s]` (and `u = 0` if the conditional increment vanishes). -/
noncomputable def condIncrDir (Y : ι → Ω → H) (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    (G : Finset ι) (s : ι) (ω : Ω) : H →L[ℝ] ℝ :=
  innerSL ℝ (‖P[Y (gridNext G s) - Y s | 𝓕 s] ω‖⁻¹ • P[Y (gridNext G s) - Y s | 𝓕 s] ω)

theorem stronglyMeasurable_condIncrDir {s : ι} :
    StronglyMeasurable[𝓕 s] (condIncrDir Y 𝓕 P G s) := sorry

theorem norm_condIncrDir_le {s : ι} (ω : Ω) : ‖condIncrDir Y 𝓕 P G s ω‖ ≤ 1 := sorry

/-- Helper statement for the definitions next to it, not a target of the README. -/
theorem norm_indicator_one_smul_le {Ω' F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {A : Set Ω'} {x : F} (hx : ‖x‖ ≤ 1) (ω : Ω') : ‖A.indicator (1 : Ω' → ℝ) ω • x‖ ≤ 1 := sorry

theorem stronglyMeasurable_indicator_one_smul {Ω' F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] {m : MeasurableSpace Ω'} {A : Set Ω'} (hA : MeasurableSet[m] A)
    {f : Ω' → F} (hf : StronglyMeasurable[m] f) :
    StronglyMeasurable[m] (fun ω ↦ A.indicator (1 : Ω' → ℝ) ω • f ω) := sorry

variable [OrderBot ι] {ρ : Ω → WithTop ι}

/-- The simple process equal to `1_{s < ρ}` times the direction functional of
`E[Y_{s⁺} - Y_s | 𝓕_s]` on `(s, s⁺]`, for `s ∈ G`. -/
noncomputable def condIncrDirProcess (Y : ι → Ω → H) (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    (G : Finset ι) (hρ : IsStoppingTime 𝓕 ρ) : SimpleProcess (H →L[ℝ] ℝ) 𝓕 :=
  SimpleProcess.ofGrid G
    (fun s ω ↦ {ω | (s : WithTop ι) < ρ ω}.indicator (1 : Ω → ℝ) ω • condIncrDir Y 𝓕 P G s ω)
    (fun _ _ ↦ stronglyMeasurable_indicator_one_smul (hρ.measurableSet_gt _)
      stronglyMeasurable_condIncrDir)
    ⟨1, fun _ _ ω ↦ norm_indicator_one_smul_le (norm_condIncrDir_le ω) ω⟩

/-- **The direction process attains the stopped mean variation.** -/
theorem integral_integral_condIncrDirProcess [IsFiniteMeasure P] {T : ι}
    (hY_int : ∀ t, Integrable (Y t) P) (hρ : IsStoppingTime 𝓕 ρ) (hGT : ∀ s ∈ G, s ≤ T) :
    ∫ ω, SimpleProcess.integralEval (condIncrDirProcess Y 𝓕 P G hρ) Y T ω ∂P
      = stoppedMeanVariation Y 𝓕 P G ρ := sorry

/-- **Lemma 4.1 of Beiglböck–Siorpaes.** -/
theorem exists_isStoppingTime_stoppedMeanVariation_le [IsFiniteMeasure P] {K : ℝ} {T : ι}
    (hY : StronglyAdapted 𝓕 Y) (hY_bdd : ∀ t ω, ‖Y t ω‖ ≤ K) {C₀ : ℝ} (hC₀ : 0 ≤ C₀)
    {ε : ℝ≥0∞}
    (hY_good : ∀ V : SimpleProcess (H →L[ℝ] ℝ) 𝓕, (∀ s ω, ‖V s ω‖ ≤ 1) →
      P {ω | C₀ ≤ ‖SimpleProcess.integralEval V Y T ω‖} ≤ ε)
    (hGT : ∀ s ∈ G, s ≤ T) (hTG : T ∈ G) :
    ∃ ρ : Ω → WithTop ι, IsStoppingTime 𝓕 ρ ∧ P {ω | ρ ω ≠ ⊤} ≤ ε ∧
      stoppedMeanVariation Y 𝓕 P G ρ ≤ (C₀ + 2 * K) * P.real Set.univ := sorry

end Direction

section ConvexCombination

open Convexity

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {A : ℕ → Set Ω} {ε : ℝ≥0∞}

/-- The convex combination `∑_k w_k 1_{A k}` of indicators. -/
noncomputable def convexIndicator (w : StdSimplex ℝ ℕ) (A : ℕ → Set Ω) (ω : Ω) : ℝ :=
  w.weights.sum fun k c ↦ c * (A k).indicator 1 ω

/-- **Lemma 4.2 of Beiglböck–Siorpaes, measure-theoretic part.** -/
theorem exists_convexWeights_forall_gt_half [IsFiniteMeasure P] (hA : ∀ n, MeasurableSet (A n))
    (hε : 0 < ε) (hAε : ∀ n, P (A n)ᶜ ≤ ε) :
    ∃ μ : ℕ → StdSimplex ℝ ℕ, (∀ n k, k < n → (μ n).weights k = 0) ∧
      ∃ B : Set Ω, P Bᶜ ≤ 6 * ε ∧ ∀ ω ∈ B, ∀ n, 1 / 2 < convexIndicator (μ n) A ω := sorry

/-- **Lemma 4.2 of Beiglböck–Siorpaes.** -/
theorem exists_isStoppingTime_one_le_two_mul_convexIndicator {ι : Type*}
    [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι] [OrderTopology ι]
    [FirstCountableTopology ι] {𝓕 : Filtration ι mΩ} [IsFiniteMeasure P] [𝓕.IsRightContinuous]
    {ρs : ℕ → Ω → WithTop ι} (hρs : ∀ n, IsStoppingTime 𝓕 (ρs n))
    {T : ι} (hε : 0 < ε) (hP : ∀ n, P {ω | ρs n ω ≤ T} ≤ ε) (D : ℕ → Finset ι)
    (hDT : ∀ n, ∀ s ∈ D n, s ≤ T) :
    ∃ μ : ℕ → StdSimplex ℝ ℕ, (∀ n k, k < n → (μ n).weights k = 0) ∧
      ∃ ρ : Ω → WithTop ι, IsStoppingTime 𝓕 ρ ∧ P {ω | ρ ω ≤ T} ≤ 6 * ε ∧
        ∀ n, ∀ s ∈ D n, ∀ ω, (s : WithTop ι) < ρ ω →
          1 ≤ 2 * convexIndicator (μ n) (fun k ↦ {ω | (s : WithTop ι) < ρs k ω}) ω := sorry

end ConvexCombination

section Approximation

variable {ι Ω E : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [NormedAddCommGroup E]
  [NormedSpace ℝ E]

/-- Finite grids in `Iic T` containing `T`, increasing, whose ceilings converge. -/
theorem exists_grids (T : ι) :
    ∃ D : ℕ → Finset ι, Monotone D ∧ (∀ n, ∀ s ∈ D n, s ≤ T) ∧ (∀ n, T ∈ D n) ∧
      ∀ t ≤ T, Tendsto (fun n ↦ ((D n).ceil t).untopA) atTop (𝓝 t) := sorry

/-- **Approximation of simple processes by simple processes on grids.** -/
theorem integral_integral_le_of_forall_grid {Z : ι → Ω → E} {K C : ℝ} {D : ℕ → Finset ι}
    {T : ι} (hZ_meas : ∀ t, StronglyMeasurable (Z t))
    (hZ_bdd : ∀ t ω, ‖Z t ω‖ ≤ K) (hZ_rc : ∀ ω, IsRightContinuous (Z · ω))
    (hTD : ∀ n, T ∈ D n)
    (hD : ∀ t ≤ T, Tendsto (fun n ↦ ((D n).ceil t).untopA) atTop (𝓝 t))
    (h : ∀ n, ∀ V : SimpleProcess (E →L[ℝ] ℝ) 𝓕,
      (∀ p ∈ V.value.support, p.1 ∈ D n ∧ p.2 ∈ D n) → (∀ t ω, ‖V t ω‖ ≤ 1) →
        ∫ ω, SimpleProcess.integralEval V Z T ω ∂P ≤ C)
    (V : SimpleProcess (E →L[ℝ] ℝ) 𝓕) (hV : ∀ t ω, ‖V t ω‖ ≤ 1) :
    ∫ ω, SimpleProcess.integralEval V Z T ω ∂P ≤ C := sorry

end Approximation

/-! ### §6.3 Quasimartingales are semimartingales -/

section Rao

variable {ι Ω F : Type*} [LinearOrder ι] [OrderBot ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup F] [NormedSpace ℝ F] {𝓕 : Filtration ι mΩ} {P : Measure Ω}
  [IsFiniteMeasure P]

/-- **The dominating supermartingale of a quasimartingale.** -/
theorem IsQuasimartingale.exists_supermartingale_add {X : ι → Ω → F}
    (hX : IsQuasimartingale 𝓕 X P) (T : ι) :
    ∃ U : ι → Ω → ℝ, (∀ t ω, 0 ≤ U t ω) ∧ Supermartingale U 𝓕 P ∧
      ∀ φ : F →L[ℝ] ℝ, ‖φ‖ ≤ 1 →
        Supermartingale (fun t ω ↦ U t ω + φ (X (min t T) ω)) 𝓕 P := sorry

/-- **Rao's decomposition** of a real quasimartingale (He–Wang–Yan 8.13). -/
theorem IsQuasimartingale.exists_supermartingale_sub {X : ι → Ω → ℝ}
    (hX : IsQuasimartingale 𝓕 X P) (T : ι) :
    ∃ Y Z : ι → Ω → ℝ, Supermartingale Y 𝓕 P ∧ Supermartingale Z 𝓕 P ∧
      (∀ t, 0 ≤ᵐ[P] Y t) ∧ (∀ t, 0 ≤ᵐ[P] Z t) ∧ ∀ t, X (min t T) =ᵐ[P] Y t - Z t := sorry

end Rao

section RightLimits

variable {ι Ω : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [OrderBot ι] {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
  [IsFiniteMeasure μ] {𝓕 : Filtration ι mΩ} {X : ι → Ω → ℝ}

-- Definition from brownian-motion, file
-- `StochasticIntegral/Quasimartingale/CadlagModification.lean`, by Kexing Ying, Rohit Manokaran,
-- Rémy Degenne.
/-- The right limits of a real process along `regularityTimes ι`, on the regularity sets of its
paths. -/
noncomputable def rightContModifReal (X : ι → Ω → ℝ) : ι → Ω → ℝ :=
  rightContModifOf (regularitySet (regularityTimes ι) X) X

/-- The right limits of a submartingale along `regularityTimes ι` form a submartingale, for a
right-continuous filtration. -/
theorem Submartingale.submartingale_rightContModifReal [𝓕.IsRightContinuous]
    (hX : Submartingale X 𝓕 μ) :
    Submartingale (rightContModifReal X) 𝓕 μ := sorry

end RightLimits

section QuasimartingaleHilbert

variable {ι Ω : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous]
  [𝓕.IsComplete P]

/-- **Domination of the drifts of a quasimartingale.** -/
theorem IsQuasimartingale.exists_dominating {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {X : ι → Ω → F} (hX : IsQuasimartingale 𝓕 X P) (hX_cadlag : ∀ ω, IsCadlag (X · ω))
    (T : ι) :
    ∃ B : ι → Ω → ℝ, IsStronglyPredictable 𝓕 B ∧ (∀ ω, Monotone (B · ω)) ∧
      (∀ ω, IsRightContinuous (B · ω)) ∧ HasLocallyIntegrableVariation B 𝓕 P ∧ B ⊥ = 0 ∧
      ∀ φ : F →L[ℝ] ℝ, ‖φ‖ ≤ 1 →
        (∃ C, IsPredictableCompensator (fun t ω ↦ φ (X (min t T) ω)) C 𝓕 P) ∧
        ∀ C, IsPredictableCompensator (fun t ω ↦ φ (X (min t T) ω)) C 𝓕 P →
          ∀ᵐ ω ∂P, ∀ s t, s ≤ t → |C t ω - C s ω| ≤ B t ω - B s ω := sorry

/-- The values of a right-continuous Hilbert-valued quasimartingale at the bounded stopping times
are integrable. -/
theorem IsQuasimartingale.integrable_stoppedValue {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] {X : ι → Ω → H} (hX : IsQuasimartingale 𝓕 X P)
    (hX_rc : ∀ ω, IsRightContinuous (X · ω)) {T : ι} {ρ : Ω → WithTop ι}
    (hρ : IsStoppingTime 𝓕 ρ) (hρT : ∀ ω, ρ ω ≤ T) :
    Integrable (stoppedValue X ρ) P := sorry

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
  [TopologicalSpace.SeparableSpace H]

/-- **Hilbert-valued quasimartingales are semimartingales** (Métivier, §10). -/
theorem IsQuasimartingale.isSemimartingale {X : ι → Ω → H} (hX : IsQuasimartingale 𝓕 X P)
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSemimartingale X 𝓕 P := sorry

/-- **Quasimartingales are special semimartingales.** -/
theorem IsQuasimartingale.isSpecialSemimartingale {X : ι → Ω → H}
    (hX : IsQuasimartingale 𝓕 X P) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSpecialSemimartingale X 𝓕 P := sorry

end QuasimartingaleHilbert

/-! ### §6.4 The Bichteler–Dellacherie theorem -/

section BichtelerDellacherie

variable {ι Ω : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}

/-- **Bounded good integrators are locally quasimartingales** (Beiglböck–Siorpaes, Theorem 2.1). -/
theorem exists_isStoppingTime_isQuasimartingale [𝓕.IsRightContinuous] {H : Type*}
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H] {Y : ι → Ω → H} {K : ℝ}
    (hY : StronglyAdapted 𝓕 Y) (hY_bdd : ∀ t ω, ‖Y t ω‖ ≤ K)
    (hY_rc : ∀ ω, IsRightContinuous (Y · ω))
    (hY_good : IsGoodIntegrator (.id ℝ (H →L[ℝ] ℝ)) Y 𝓕 P) (T : ι) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ ρ : Ω → WithTop ι, IsStoppingTime 𝓕 ρ ∧ P {ω | ρ ω ≤ T} ≤ 6 * ε ∧
      IsQuasimartingale 𝓕 (fun t ω ↦ stoppedProcess Y ρ (min t T) ω) P := sorry

variable [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **The Bichteler–Dellacherie theorem** in a separable Hilbert space. -/
theorem isSemimartingale_iff_isGoodIntegrator_eval {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] [CompleteSpace H] [TopologicalSpace.SeparableSpace H]
    {X : ι → Ω → H} (hX : StronglyAdapted 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSemimartingale X 𝓕 P ↔ IsGoodIntegrator (.id ℝ (H →L[ℝ] ℝ)) X 𝓕 P := sorry

/-- **The Bichteler–Dellacherie theorem** for real processes. -/
theorem isSemimartingale_iff_isGoodIntegrator {X : ι → Ω → ℝ} (hX : StronglyAdapted 𝓕 X)
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSemimartingale X 𝓕 P ↔ IsGoodIntegrator (ContinuousLinearMap.mul ℝ ℝ) X 𝓕 P := sorry

/-- **The Bichteler–Dellacherie theorem in finite dimension.** -/
theorem isSemimartingale_iff_forall_isGoodIntegrator {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] [FiniteDimensional ℝ F] {X : ι → Ω → F} (hX : StronglyAdapted 𝓕 X)
    (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSemimartingale X 𝓕 P ↔
      ∀ φ : F →L[ℝ] ℝ, IsGoodIntegrator (ContinuousLinearMap.mul ℝ ℝ) (fun t ω ↦ φ (X t ω)) 𝓕 P :=
  sorry

/-! ### §6.5 Smaller filtrations and absolutely continuous measures -/

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
  [TopologicalSpace.SeparableSpace H]

/-- **Stricker's theorem.** -/
theorem IsSemimartingale.of_le {X : ι → Ω → H} {𝓖 : Filtration ι mΩ}
    [𝓖.IsRightContinuous] [𝓖.IsComplete P] (h : 𝓖 ≤ 𝓕) (hX : IsSemimartingale X 𝓕 P)
    (hX𝓖 : StronglyAdapted 𝓖 X) :
    IsSemimartingale X 𝓖 P := sorry

/-- **Semimartingales are invariant under absolutely continuous changes of measure.** -/
theorem IsSemimartingale.of_absolutelyContinuous {X : ι → Ω → H} {Q : Measure Ω}
    [IsFiniteMeasure Q] [𝓕.IsComplete Q] (hQP : Q ≪ P) (hX : IsSemimartingale X 𝓕 P) :
    IsSemimartingale X 𝓕 Q := sorry

/-! ### §6.6 Control processes characterize semimartingales -/

/-- **Characterization of Hilbert-valued semimartingales by control processes** (Métivier,
23.14). -/
theorem isSemimartingale_iff_exists_isControlProcess_eval {X : ι → Ω → H}
    (hX : StronglyAdapted 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSemimartingale X 𝓕 P ↔ ∃ A, IsControlProcess (.id ℝ (H →L[ℝ] ℝ)) X A 𝓕 P := sorry

/-- **Characterization of real semimartingales by control processes** (Métivier, 23.11). -/
theorem isSemimartingale_iff_exists_isControlProcess {X : ι → Ω → ℝ}
    (hX : StronglyAdapted 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSemimartingale X 𝓕 P ↔ ∃ A, IsControlProcess (ContinuousLinearMap.mul ℝ ℝ) X A 𝓕 P :=
  sorry

/-! ### §6.7 No extension beyond semimartingales -/

/-- **An extension of the elementary integral makes `X` a good integrator.** No topology on `ι`
and no hypothesis on `P` or `𝓕`. -/
theorem IsElementaryIntegralExtension.isGoodIntegrator {ι' Ω' E F G : Type*}
    [ConditionallyCompleteLinearOrderBot ι'] {mΩ' : MeasurableSpace Ω'} {P' : Measure Ω'}
    {𝓕' : Filtration ι' mΩ'} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G]
    [NormedSpace ℝ G] {B : E →L[ℝ] F →L[ℝ] G} {X : ι' → Ω' → F}
    {I : (ι' → Ω' → E) → ι' → Ω' → G} {S : Set (ι' → Ω' → E)}
    (hI : IsElementaryIntegralExtension B X 𝓕' P' I S) {Φ : ι' → Ω' → E} (hΦ : Φ ∈ S)
    (hΦ_ge : ∀ t ω (e : E), ‖e‖ ≤ 1 → ‖e‖ ≤ ‖Φ t ω‖) :
    IsGoodIntegrator B X 𝓕' P' := sorry

/-- **No extension of the elementary integral for non-semimartingales.** -/
theorem isSemimartingale_iff_exists_isElementaryIntegralExtension {X : ι → Ω → ℝ}
    (hX : StronglyAdapted 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSemimartingale X 𝓕 P ↔ ∃ (I : (ι → Ω → ℝ) → ι → Ω → ℝ) (S : Set (ι → Ω → ℝ)),
      IsElementaryIntegralExtension (ContinuousLinearMap.mul ℝ ℝ) X 𝓕 P I S ∧
        (fun _ _ ↦ (1 : ℝ)) ∈ S := sorry

/-- **No extension of the elementary integral for non-semimartingales**, in a separable Hilbert
space. -/
theorem isSemimartingale_iff_exists_isElementaryIntegralExtension_eval {X : ι → Ω → H}
    (hX : StronglyAdapted 𝓕 X) (hX_cadlag : ∀ ω, IsCadlag (X · ω)) :
    IsSemimartingale X 𝓕 P ↔
      ∃ (I : (ι → Ω → H →L[ℝ] ℝ) → ι → Ω → ℝ) (S : Set (ι → Ω → H →L[ℝ] ℝ)),
        IsElementaryIntegralExtension (.id ℝ (H →L[ℝ] ℝ)) X 𝓕 P I S ∧
          ∀ φ : H →L[ℝ] ℝ, (fun _ _ ↦ φ) ∈ S := sorry

end BichtelerDellacherie

section Counterexample

/-- **A control for real integrands does not make a Hilbert-valued process a semimartingale**
(Métivier, 23.15 and exercise E.10). -/
theorem exists_isControlProcess_lsmul_and_not_isSemimartingale {Ω : Type*}
    {mΩ : MeasurableSpace Ω} (P : Measure Ω) [IsProbabilityMeasure P] (𝓕 : Filtration ℝ≥0 mΩ)
    [𝓕.IsRightContinuous] [𝓕.IsComplete P] :
    ∃ X : ℝ≥0 → Ω → lp (fun _ : ℕ ↦ ℝ) 2, StronglyAdapted 𝓕 X ∧ (∀ ω, IsCadlag (X · ω)) ∧
      (∃ A, IsControlProcess (ContinuousLinearMap.lsmul ℝ ℝ) X A 𝓕 P) ∧
        ¬ IsSemimartingale X 𝓕 P := sorry

end Counterexample

/-! ## Layer 7: Maximality of `L(X)` -/

/-! ### §7.1 Changes of filtration and of measure -/

section ChangeOfFiltration

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓖 𝓕 : Filtration ι mΩ} [𝓖.IsRightContinuous]
  [𝓖.IsComplete P] [𝓕.IsRightContinuous] [𝓕.IsComplete P] {B : E →L[ℝ] F →L[ℝ] G}
  {X : ι → Ω → F} {V : ι → Ω → E}

/-- **The convergence in the Émery topology for `𝓕` implies the convergence for `𝓖 ≤ 𝓕`.** -/
theorem TendstoEmery.of_le (h : 𝓖 ≤ 𝓕) {Y : ℕ → ι → Ω → G} {Z : ι → Ω → G}
    (hT : TendstoEmery 𝓕 P Y Z) (hY𝓖 : ∀ n, IsSemimartingale (Y n) 𝓖 P)
    (hZ𝓖 : IsSemimartingale Z 𝓖 P) (hY𝓕 : ∀ n, IsSemimartingale (Y n) 𝓕 P)
    (hZ𝓕 : IsSemimartingale Z 𝓕 P) :
    TendstoEmery 𝓖 P Y Z := sorry

/-- **The integral does not depend on the filtration** (Jacod). -/
theorem IsSemimartIntegrable.of_le [TopologicalSpace.SeparableSpace F]
    [TopologicalSpace.SeparableSpace G] (h : 𝓖 ≤ 𝓕) (hX : IsSemimartingale X 𝓕 P)
    (hX𝓖 : StronglyAdapted 𝓖 X) (hV : IsSemimartIntegrable B V X 𝓕 P)
    (hV𝓖 : IsStronglyPredictable 𝓖 V) :
    IsSemimartIntegrable B V X 𝓖 P ∧
      ∀ᵐ ω ∂P, ∀ t, semimartIntegral B V X 𝓖 P t ω = semimartIntegral B V X 𝓕 P t ω := sorry

end ChangeOfFiltration

section ChangeOfMeasure

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G] {mΩ : MeasurableSpace Ω}
  {P Q : Measure Ω} [IsFiniteMeasure P] [IsFiniteMeasure Q] {𝓕 : Filtration ι mΩ}
  [𝓕.IsRightContinuous] [𝓕.IsComplete P] [𝓕.IsComplete Q] {B : E →L[ℝ] F →L[ℝ] G}
  {X : ι → Ω → F} {V : ι → Ω → E}

/-- **The integral does not depend on the measure.** -/
theorem IsSemimartIntegrable.of_absolutelyContinuous [TopologicalSpace.SeparableSpace F]
    [TopologicalSpace.SeparableSpace G] (hQP : Q ≪ P) (hX : IsSemimartingale X 𝓕 P)
    (hV : IsSemimartIntegrable B V X 𝓕 P) :
    IsSemimartIntegrable B V X 𝓕 Q ∧
      ∀ᵐ ω ∂Q, ∀ t, semimartIntegral B V X 𝓕 Q t ω = semimartIntegral B V X 𝓕 P t ω := sorry

end ChangeOfMeasure

/-! ### §7.2 Completeness of the Émery topology -/

section Completeness

variable {ι Ω G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} {𝓕 : Filtration ι mΩ}

/-- **Completeness for the convergence uniformly on compacts in probability.** -/
theorem exists_tendstoUcp_of_cauchy [NormedAddCommGroup G] [CompleteSpace G]
    [SecondCountableTopology G] [𝓕.IsComplete P]
    {Y : ℕ → ι → Ω → G} (hY_cadlag : ∀ n ω, IsCadlag (Y n · ω))
    (hY_ad : ∀ n, StronglyAdapted 𝓕 (Y n))
    (h : ∀ (T : ι) (ε : ℝ≥0∞), 0 < ε → Tendsto (fun p : ℕ × ℕ ↦
      P {ω | ε ≤ ⨆ (t : ι) (_ : t ≤ T), ‖Y p.1 t ω - Y p.2 t ω‖ₑ}) atTop (𝓝 0)) :
    ∃ Z : ι → Ω → G, StronglyAdapted 𝓕 Z ∧ (∀ ω, IsCadlag (Z · ω)) ∧ TendstoUcp P Y Z := sorry

variable [IsFiniteMeasure P] [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **From the convergence uniformly on compacts in probability to the Émery topology.** -/
theorem CauchyEmery.tendstoEmery_of_tendstoUcp [NormedAddCommGroup G] [InnerProductSpace ℝ G]
    [CompleteSpace G] {Y : ℕ → ι → Ω → G} {Z : ι → Ω → G} (h : CauchyEmery 𝓕 P Y)
    (hY : ∀ n, IsSemimartingale (Y n) 𝓕 P) (hZ : IsSemimartingale Z 𝓕 P)
    (h_ucp : TendstoUcp P Y Z) : TendstoEmery 𝓕 P Y Z := sorry

/-- **Completeness of the real semimartingales in the Émery topology** (Émery, Mémin). -/
theorem CauchyEmery.exists_tendstoEmery {Y : ℕ → ι → Ω → ℝ} (h : CauchyEmery 𝓕 P Y)
    (hY : ∀ n, IsSemimartingale (Y n) 𝓕 P) :
    ∃ Z : ι → Ω → ℝ, IsSemimartingale Z 𝓕 P ∧ TendstoEmery 𝓕 P Y Z := sorry

/-- **Completeness of the finite-dimensional semimartingales in the Émery topology.** -/
theorem CauchyEmery.exists_tendstoEmery_of_finiteDimensional [NormedAddCommGroup G]
    [InnerProductSpace ℝ G] [FiniteDimensional ℝ G] {Y : ℕ → ι → Ω → G}
    (h : CauchyEmery 𝓕 P Y) (hY : ∀ n, IsSemimartingale (Y n) 𝓕 P) :
    ∃ Z : ι → Ω → G, IsSemimartingale Z 𝓕 P ∧ TendstoEmery 𝓕 P Y Z := sorry

/-- **Completeness in a separable Hilbert space, with dual integrands.** -/
theorem CauchyEmery.exists_tendstoEmery_of_dual [NormedAddCommGroup G] [InnerProductSpace ℝ G]
    [CompleteSpace G] [TopologicalSpace.SeparableSpace G] {Y : ℕ → ι → Ω → G}
    (h : CauchyEmery 𝓕 P Y) (hY : ∀ n, IsSemimartingale (Y n) 𝓕 P)
    (h_dual : ∀ (T : ι) (ε : ℝ≥0∞), 0 < ε → Tendsto (fun p : ℕ × ℕ ↦
      ⨆ (K : ι → Ω → (G →L[ℝ] ℝ)) (_ : IsStronglyPredictable 𝓕 K) (_ : ∀ t ω, ‖K t ω‖ ≤ 1),
        P {ω | ε ≤ ⨆ (t : ι) (_ : t ≤ T), ‖stochIntegral (ContinuousLinearMap.id ℝ (G →L[ℝ] ℝ))
          K (fun t ω ↦ Y p.1 t ω - Y p.2 t ω) 𝓕 P t ω‖ₑ}) atTop (𝓝 0)) :
    ∃ Z : ι → Ω → G, IsSemimartingale Z 𝓕 P ∧ TendstoEmery 𝓕 P Y Z := sorry

/-- **Maximality of the class of integrands** (Mémin): Mémin's criterion for real integrands and
real semimartingales. -/
theorem IsSemimartingale.isDecompositionIntegrable_iff_cauchyEmery {X V : ι → Ω → ℝ}
    (hX : IsSemimartingale X 𝓕 P) (hV : IsStronglyPredictable 𝓕 V)
    {Y : ℕ → ι → Ω → ℝ} (hY : ∀ n, IsSemimartingale (Y n) 𝓕 P)
    (hY_eq : ∀ n, ∀ᵐ ω ∂P, ∀ t, Y n t ω = stochIntegral (ContinuousLinearMap.lsmul ℝ ℝ)
      (fun t ω ↦ if |V t ω| ≤ n then V t ω else 0) X 𝓕 P t ω) :
    IsDecompositionIntegrable V X 𝓕 P ↔ CauchyEmery 𝓕 P Y := sorry

/-- **Mémin's criterion for vector integrands**, for an integral with values in a
finite-dimensional space. -/
theorem isSemimartIntegrable_iff_cauchyEmery {E F : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
    [NormedAddCommGroup G] [InnerProductSpace ℝ G] [FiniteDimensional ℝ G]
    {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F} {V : ι → Ω → E} (hV : IsStronglyPredictable 𝓕 V)
    {Y : ℕ → ι → Ω → G} (hY : ∀ n, IsSemimartingale (Y n) 𝓕 P)
    (hY_eq : ∀ n : ℕ, ∀ᵐ ω ∂P, ∀ t, Y n t ω
      = stochIntegral B (fun t ω ↦ if ‖V t ω‖ ≤ n then V t ω else 0) X 𝓕 P t ω) :
    IsSemimartIntegrable B V X 𝓕 P ↔ CauchyEmery 𝓕 P Y := sorry

end Completeness

/-! ### §7.3 Control-integrable processes and vector integrands -/

section ControlClass

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] [NormedAddCommGroup F]
  [InnerProductSpace ℝ F] [CompleteSpace F] {mΩ : MeasurableSpace Ω} {P : Measure Ω}
  [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P]
  {A : ι → Ω → ℝ} {V : ι → Ω → ℝ}

/-- **The integrands of control processes belong to `L(X)`, in infinite dimension.** -/
theorem IsSemimartingale.isSemimartIntegrable_of_isControlIntegrable
    [TopologicalSpace.SeparableSpace F] {X : ι → Ω → F} (hX : IsSemimartingale X 𝓕 P)
    (hA : IsControlProcess (ContinuousLinearMap.lsmul ℝ ℝ : ℝ →L[ℝ] F →L[ℝ] F) X A 𝓕 P)
    (hA' : IsControlProcess (.id ℝ (F →L[ℝ] ℝ)) X A 𝓕 P) (hV : IsControlIntegrable 𝓕 A V) :
    IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P t ω
        = stochIntegral (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P t ω := sorry

/-- **The integrands of control processes are integrable**, in finite dimension. -/
theorem IsSemimartingale.isSemimartIntegrable_of_isStochIntegrable [FiniteDimensional ℝ F]
    {X : ι → Ω → F} (hX : IsSemimartingale X 𝓕 P)
    (hV : IsStochIntegrable (ContinuousLinearMap.lsmul ℝ ℝ : ℝ →L[ℝ] F →L[ℝ] F) V X 𝓕 P) :
    IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P t ω
        = stochIntegral (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P t ω := sorry

end ControlClass

section Normalize

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous]
  [𝓕.IsComplete P] {B : E →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F} {V : ι → Ω → E}

/-- **Description of `L(X)` for vector integrands.** -/
theorem IsSemimartingale.isSemimartIntegrable_iff_isDecompositionIntegrable_normalize
    (hX : IsSemimartingale X 𝓕 P) (hV : IsStronglyPredictable 𝓕 V) :
    IsSemimartIntegrable B V X 𝓕 P ↔ IsDecompositionIntegrable (fun t ω ↦ 1 + ‖V t ω‖)
      (semimartIntegral B (fun t ω ↦ (1 + ‖V t ω‖)⁻¹ • V t ω) X 𝓕 P) 𝓕 P := sorry

/-- **The integral of a vector integrand through its normalization.** -/
theorem IsSemimartIntegrable.ae_semimartIntegral_eq_normalize (hX : IsSemimartingale X 𝓕 P)
    (hV : IsSemimartIntegrable B V X 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, semimartIntegral B V X 𝓕 P t ω
      = semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) (fun t ω ↦ 1 + ‖V t ω‖)
          (semimartIntegral B (fun t ω ↦ (1 + ‖V t ω‖)⁻¹ • V t ω) X 𝓕 P) 𝓕 P t ω := sorry

/-! ### §7.4 Decompositions of the integrator -/

/-- **The integral against a decomposition.** -/
theorem IsSemimartingaleDecomposition.isSemimartIntegrable_of_isSemimartIntegrable
    {M A : ι → Ω → F} (h : IsSemimartingaleDecomposition X M A 𝓕 P)
    (hX : IsSemimartingale X 𝓕 P) (hVM : IsSemimartIntegrable B V M 𝓕 P)
    (hVA : IsSemimartIntegrable B V A 𝓕 P) :
    IsSemimartIntegrable B V X 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, semimartIntegral B V X 𝓕 P t ω
        = semimartIntegral B V M 𝓕 P t ω + semimartIntegral B V A 𝓕 P t ω := sorry

/-- **`L(X)` through decompositions, for vector integrands and a general bilinear map**
(Cherny–Shiryaev). -/
theorem IsSemimartingale.isSemimartIntegrable_iff_exists_isSemimartingaleDecomposition
    (hX : IsSemimartingale X 𝓕 P) :
    IsSemimartIntegrable B V X 𝓕 P ↔ IsStronglyPredictable 𝓕 V ∧
      ∃ N A : ι → Ω → F, IsSemimartingaleDecomposition X N A 𝓕 P ∧
        IsLocallySquareIntegrable N 𝓕 P ∧
        (∀ᵐ ω ∂P, ∀ t, ⨆ n : ℕ, ENNReal.ofReal (predQuadVariation
          (semimartIntegral B (fun t ω ↦ if ‖V t ω‖ ≤ n then V t ω else 0) N 𝓕 P) P 𝓕 t ω)
            ≠ ∞) ∧
        ∀ᵐ ω ∂P, ∀ t, ⨆ n : ℕ, eVariationOn (fun s ↦ stieltjesIntegralProcess B
          (fun t ω ↦ if ‖V t ω‖ ≤ n then V t ω else 0) A s ω) (Set.Iic t) ≠ ∞ := sorry

/-- **The canonical decomposition of an integral against a special semimartingale** (Jacod). -/
theorem IsSemimartIntegrable.isSpecialSemimartingale_semimartIntegral_iff {M : ι → Ω → F}
    (hX : IsSemimartingale X 𝓕 P) {C : ι → Ω → F} (hXd : IsSemimartingaleDecomposition X M C 𝓕 P)
    (hC : IsStronglyPredictable 𝓕 C) (hV : IsSemimartIntegrable B V X 𝓕 P) :
    IsSpecialSemimartingale (semimartIntegral B V X 𝓕 P) 𝓕 P ↔
      IsSemimartIntegrable B V M 𝓕 P ∧ IsSemimartIntegrable B V C 𝓕 P ∧
        IsLocalMartingale (semimartIntegral B V M 𝓕 P) 𝓕 P ∧
        ∃ A' : ι → Ω → G, IsStronglyPredictable 𝓕 A' ∧ HasFiniteVariation A' ∧ A' ⊥ = 0 ∧
          ∀ᵐ ω ∂P, ∀ t, semimartIntegral B V C 𝓕 P t ω = A' t ω := sorry

/-! ### §7.5 Characterization of the integral and maximality of `L(X)` -/

/-- `I` **extends the integral of the bounded predictable processes against `X` to the set `S`,
with semimartingale values, and is associative for the bounded real multipliers**. -/
structure IsSemimartIntegralExtension (B : E →L[ℝ] F →L[ℝ] G) (X : ι → Ω → F)
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) (I : (ι → Ω → E) → ι → Ω → G)
    (S : Set (ι → Ω → E)) : Prop where
  /-- The processes of the domain are predictable. -/
  isStronglyPredictable {V : ι → Ω → E} : V ∈ S → IsStronglyPredictable 𝓕 V
  /-- The domain contains the bounded predictable processes. -/
  mem_of_norm_le {V : ι → Ω → E} {C : ℝ} : IsStronglyPredictable 𝓕 V →
    (∀ t ω, ‖V t ω‖ ≤ C) → V ∈ S
  /-- On the bounded predictable processes, `I` is the integral with respect to control
  processes. -/
  ae_eq_of_norm_le {V : ι → Ω → E} {C : ℝ} : IsStronglyPredictable 𝓕 V →
    (∀ t ω, ‖V t ω‖ ≤ C) → ∀ᵐ ω ∂P, ∀ t, I V t ω = stochIntegral B V X 𝓕 P t ω
  /-- The values are semimartingales. -/
  isSemimartingale {V : ι → Ω → E} : V ∈ S → IsSemimartingale (I V) 𝓕 P
  /-- The domain is stable under the bounded real multipliers. -/
  smul_mem {V : ι → Ω → E} {K : ι → Ω → ℝ} : V ∈ S → IsStronglyPredictable 𝓕 K →
    (∀ t ω, |K t ω| ≤ 1) → (fun t ω ↦ K t ω • V t ω) ∈ S
  /-- **Associativity** for the bounded real multipliers: `I (K V) = ∫ K d(I V)`. -/
  smul {V : ι → Ω → E} {K : ι → Ω → ℝ} : V ∈ S → IsStronglyPredictable 𝓕 K →
    (∀ t ω, |K t ω| ≤ 1) →
    ∀ᵐ ω ∂P, ∀ t, I (fun t ω ↦ K t ω • V t ω) t ω
      = semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) K (I V) 𝓕 P t ω

/-- **Maximality and uniqueness of the integral.** -/
theorem IsSemimartIntegralExtension.isSemimartIntegrable {I : (ι → Ω → E) → ι → Ω → G}
    {S : Set (ι → Ω → E)} (hI : IsSemimartIntegralExtension B X 𝓕 P I S) (hV : V ∈ S) :
    IsSemimartIntegrable B V X 𝓕 P ∧ ∀ᵐ ω ∂P, ∀ t, I V t ω = semimartIntegral B V X 𝓕 P t ω :=
  sorry

/-- **The integral on `L(X)` extends the integral of the bounded predictable processes**, with
semimartingale values, and is associative for the bounded real multipliers. -/
theorem IsSemimartingale.isSemimartIntegralExtension_semimartIntegral
    (hX : IsSemimartingale X 𝓕 P) :
    IsSemimartIntegralExtension B X 𝓕 P (fun V ↦ semimartIntegral B V X 𝓕 P)
      {V | IsSemimartIntegrable B V X 𝓕 P} := sorry

/-- **`L(X)` is the largest domain of an associative extension of the integral.** -/
theorem IsSemimartingale.isSemimartIntegrable_iff_exists_isSemimartIntegralExtension
    (hX : IsSemimartingale X 𝓕 P) :
    IsSemimartIntegrable B V X 𝓕 P ↔ ∃ (I : (ι → Ω → E) → ι → Ω → G) (S : Set (ι → Ω → E)),
      IsSemimartIntegralExtension B X 𝓕 P I S ∧ V ∈ S := sorry

/-- **For real integrands, the integral on `L(X)` is an extension of the elementary integral.** -/
theorem IsSemimartingale.isElementaryIntegralExtension_semimartIntegral
    (hX : IsSemimartingale X 𝓕 P) :
    IsElementaryIntegralExtension (ContinuousLinearMap.lsmul ℝ ℝ) X 𝓕 P
      (fun V ↦ semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P)
      {V | IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P} := sorry

end Normalize

/-! ### §7.6 Closedness of the space of integrals -/

section Closedness

variable {ι Ω : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous]
  [𝓕.IsComplete P]

/-- **Integrals converging in the Émery topology along a pointwise convergent sequence.** -/
theorem IsSemimartingale.isSemimartIntegrable_of_tendsto_of_tendstoEmery {F : Type*}
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F] {X : ι → Ω → F}
    (hX : IsSemimartingale X 𝓕 P) {V : ℕ → ι → Ω → ℝ} (hV : ∀ n, IsStronglyPredictable 𝓕 (V n))
    {c : ℕ → ℝ} (hV_le : ∀ n t ω, |V n t ω| ≤ c n) {G : ι → Ω → ℝ}
    (hG : IsStronglyPredictable 𝓕 G) (hVG : ∀ n t ω, |V n t ω| ≤ G t ω) {W : ι → Ω → ℝ}
    (hW : ∀ t ω, Tendsto (fun n ↦ V n t ω) atTop (𝓝 (W t ω))) {Z : ℕ → ι → Ω → F}
    (hZ : ∀ n, IsSemimartingale (Z n) 𝓕 P)
    (hZ_eq : ∀ n, ∀ᵐ ω ∂P, ∀ t,
      Z n t ω = stochIntegral (ContinuousLinearMap.lsmul ℝ ℝ) (V n) X 𝓕 P t ω)
    {Y : ι → Ω → F} (hY : IsSemimartingale Y 𝓕 P) (h : TendstoEmery 𝓕 P Z Y) :
    IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) W X 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) W X 𝓕 P t ω
        = Y t ω - Y ⊥ ω := sorry

/-- **Closedness of the space of stochastic integrals against a Hilbert-valued integrator**
(Mémin). -/
theorem IsSemimartingale.exists_isSemimartIntegrable_of_tendstoEmery_hilbert {F : Type*}
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
    [TopologicalSpace.SeparableSpace F] {X : ι → Ω → F} (hX : IsSemimartingale X 𝓕 P)
    {V : ℕ → ι → Ω → ℝ}
    (hV : ∀ n, IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) (V n) X 𝓕 P)
    {Y : ι → Ω → F} (hY : IsSemimartingale Y 𝓕 P)
    (h : TendstoEmery 𝓕 P (fun n ↦ semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) (V n) X 𝓕 P)
      Y) :
    ∃ W : ι → Ω → ℝ, IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) W X 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) W X 𝓕 P t ω
        = Y t ω - Y ⊥ ω := sorry

/-- **Closedness of the space of stochastic integrals** (Mémin), for a real semimartingale. -/
theorem IsSemimartingale.exists_isSemimartIntegrable_of_tendstoEmery {X : ι → Ω → ℝ}
    (hX : IsSemimartingale X 𝓕 P) {V : ℕ → ι → Ω → ℝ}
    (hV : ∀ n, IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) (V n) X 𝓕 P)
    {Y : ι → Ω → ℝ} (hY : IsSemimartingale Y 𝓕 P)
    (h : TendstoEmery 𝓕 P (fun n ↦ semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) (V n) X 𝓕 P)
      Y) :
    ∃ W : ι → Ω → ℝ, IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) W X 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) W X 𝓕 P t ω
        = Y t ω - Y ⊥ ω := sorry

end Closedness

/-! ## Layer 8: Brackets -/

/-! ### §8.1 Pathwise sums and Riemann sums -/

section PathwiseSums

variable {ι E G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [SecondCountableTopology ι] [NormedAddCommGroup E] [CompleteSpace E]
  [NormedAddCommGroup G] [CompleteSpace G]

/-- **Pathwise convergence of the sums of a remainder** (Métivier, 27.1): for a càdlàg `f` and a
continuous `r` with `r a b = o(‖b - a‖²)` uniformly on compact sets, along any sequence of
partitions along which the sums of the squared increments of `f` stay bounded, the sums
`∑_{d} r (f d⁻) (f d)` converge to the sum of `r` over the jumps of `f` in `[⊥, t]`. -/
theorem IsCadlag.tendsto_sum_partitionIic_of_isLittleO {f : ι → E} (hf : IsCadlag f) (t : ι)
    {r : E → E → G} (hr_cont : Continuous (Function.uncurry r))
    (hr : ∀ K : Set E, IsCompact K → ∀ ε > 0, ∃ δ > 0, ∀ a ∈ K, ∀ b ∈ K, ‖b - a‖ ≤ δ →
      ‖r a b‖ ≤ ε * ‖b - a‖ ^ 2)
    {l : Filter ℕ} (hl : l ≤ atTop) {B : ℝ}
    (hB : ∀ᶠ n in l, ∑ d ∈ partitionIic n t, ‖f d - f (leftStep (partitionIic n t) d)‖ ^ 2 ≤ B) :
    Tendsto (fun n ↦ ∑ d ∈ partitionIic n t, r (f (leftStep (partitionIic n t) d)) (f d)) l
      (𝓝 (∑' s : Set.Iic t, r (f s - Δ f s) (f s))) := by
  sorry

end PathwiseSums

section RiemannSums

variable {ι Ω E F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P]
  {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous] [𝓕.IsComplete P] {X : ι → Ω → F}

/-- **Riemann sums converge in probability to the stochastic integral**: for a semimartingale `X`
and an adapted process `Y` with càdlàg paths,
`∑_{d} B (Y_{d⁻}, X_d - X_{d⁻}) → ∫_{(⊥, t]} B (Y₋, dX)` along the partitions `partitionIic n t`.
-/
theorem IsSemimartingale.tendstoInMeasure_sum_partitionIic (hX : IsSemimartingale X 𝓕 P)
    {Y : ι → Ω → E} (hY : StronglyAdapted 𝓕 Y) (hY_cadlag : ∀ ω, IsCadlag (Y · ω))
    (B : E →L[ℝ] F →L[ℝ] G) (t : ι) :
    TendstoInMeasure P (fun n ω ↦ ∑ d ∈ partitionIic n t,
        B (Y (leftStep (partitionIic n t) d) ω) (X d ω - X (leftStep (partitionIic n t) d) ω))
      atTop (stochIntegral B (leftLimProcess Y) X 𝓕 P t) := by
  sorry

/-- **The integral is the limit of Riemann sums, uniformly on compacts in probability**: `Y₋ ∈ L(X)`
and the integrals of the step processes `Y (leftStep Dₙ ·)` converge to `∫ B (Y₋, dX)`. -/
theorem IsSemimartingale.tendstoUcp_semimartIntegral_comp_leftStep (hX : IsSemimartingale X 𝓕 P)
    {B : E →L[ℝ] F →L[ℝ] G} {Y : ι → Ω → E} (hY : StronglyAdapted 𝓕 Y)
    (hY_cadlag : ∀ ω, IsCadlag (Y · ω)) :
    IsSemimartIntegrable B (leftLimProcess Y) X 𝓕 P ∧
      TendstoUcp P
        (fun n ↦ semimartIntegral B (fun s ω ↦ Y (leftStep (denseFinset ι n) s) ω) X 𝓕 P)
        (semimartIntegral B (leftLimProcess Y) X 𝓕 P) := by
  sorry

/-- **The integral of a left-limit process is a semimartingale**, up to indistinguishability. -/
theorem IsSemimartingale.exists_isSemimartingale_stochIntegral_leftLimProcess
    (hX : IsSemimartingale X 𝓕 P) {Y : ι → Ω → E} (hY : StronglyAdapted 𝓕 Y)
    (hY_cadlag : ∀ ω, IsCadlag (Y · ω)) (B : E →L[ℝ] F →L[ℝ] G) :
    ∃ Z : ι → Ω → G, IsSemimartingale Z 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, Z t ω = stochIntegral B (leftLimProcess Y) X 𝓕 P t ω := by
  sorry

/-- An adapted càdlàg process whose paths almost surely have locally bounded variation is a
semimartingale (the filtration is complete). -/
theorem isSemimartingale_of_ae_locallyBoundedVariationOn {A : ι → Ω → F}
    (hA : StronglyAdapted 𝓕 A) (hA_cadlag : ∀ ω, IsCadlag (A · ω))
    (hA_bv : ∀ᵐ ω ∂P, LocallyBoundedVariationOn (A · ω) Set.univ) :
    IsSemimartingale A 𝓕 P := by
  sorry

end RiemannSums

/-! ### §8.2 Quadratic variation and covariation -/

section QuadVariation

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- The **quadratic variation** `[X]_t = ‖X_t‖² - ‖X_⊥‖² - 2 ∫_{(⊥, t]} ⟪X₋, dX⟫` of a process with
values in a Hilbert space (Métivier, 25.2 and 26.5). It is meaningful for a semimartingale `X`. -/
noncomputable def semimartQuadVariation (X : ι → Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω) :
    ι → Ω → ℝ :=
  fun t ω ↦ ‖X t ω‖ ^ 2 - ‖X ⊥ ω‖ ^ 2
    - 2 * stochIntegral (innerSL ℝ) (leftLimProcess X) X 𝓕 P t ω

/-- The **covariation** `[X, Y]` of two processes with values in a Hilbert space, defined by the
integration by parts formula
`[X, Y]_t = ⟪X_t, Y_t⟫ - ⟪X_⊥, Y_⊥⟫ - ∫_{(⊥, t]} ⟪X₋, dY⟫ - ∫_{(⊥, t]} ⟪Y₋, dX⟫`. -/
noncomputable def semimartCovariation (X Y : ι → Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω) :
    ι → Ω → ℝ :=
  fun t ω ↦ ⟪X t ω, Y t ω⟫ - ⟪X ⊥ ω, Y ⊥ ω⟫
    - stochIntegral (innerSL ℝ) (leftLimProcess X) Y 𝓕 P t ω
    - stochIntegral (innerSL ℝ) (leftLimProcess Y) X 𝓕 P t ω

variable [CompleteSpace F] {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [𝓕.IsRightContinuous] [𝓕.IsComplete P] {X Y Z : ι → Ω → F}

/-- **The quadratic variation is the limit of the sums of squared increments** (Métivier, 25.1),
almost surely along a subsequence of the partitions. -/
theorem IsSemimartingale.exists_subseq_tendsto_sumSqIncrement (hX : IsSemimartingale X 𝓕 P) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ t, ∀ᵐ ω ∂P,
      Tendsto (fun n ↦ (sumSqIncrement (X · ω) (partitionIic (φ n) t)).toReal) atTop
        (𝓝 (semimartQuadVariation X 𝓕 P t ω)) := by
  sorry

/-- **The quadratic variation is increasing** (Métivier, 25.1). -/
theorem IsSemimartingale.ae_monotone_semimartQuadVariation (hX : IsSemimartingale X 𝓕 P) :
    ∀ᵐ ω ∂P, Monotone (semimartQuadVariation X 𝓕 P · ω) := by
  sorry

/-- **Jumps of the quadratic variation**: `Δ[X] = ‖ΔX‖²`. -/
theorem IsSemimartingale.ae_jump_semimartQuadVariation (hX : IsSemimartingale X 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, Δ (semimartQuadVariation X 𝓕 P · ω) t = ‖Δ (X · ω) t‖ ^ 2 := by
  sorry

/-- **Riemann sums against the covariation** (Métivier, 25.4). -/
theorem IsSemimartingale.tendstoInMeasure_sum_mul_inner (hX : IsSemimartingale X 𝓕 P)
    (hY : IsSemimartingale Y 𝓕 P) {W : ι → Ω → ℝ} (hW : StronglyAdapted 𝓕 W)
    (hW_cadlag : ∀ ω, IsCadlag (W · ω)) (t : ι) :
    TendstoInMeasure P (fun n ω ↦ ∑ d ∈ partitionIic n t, W (leftStep (partitionIic n t) d) ω
        * ⟪X d ω - X (leftStep (partitionIic n t) d) ω,
          Y d ω - Y (leftStep (partitionIic n t) d) ω⟫) atTop
      (fun ω ↦ stieltjesIntegral (ContinuousLinearMap.mul ℝ ℝ) (fun s ↦ W s ω - Δ (W · ω) s)
        (semimartCovariation X Y 𝓕 P · ω) t) := by
  sorry

/-- **Kunita–Watanabe inequality for increments**. -/
theorem IsSemimartingale.ae_semimartCovariation_sub_sq_le (hY : IsSemimartingale Y 𝓕 P)
    (hZ : IsSemimartingale Z 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ s t, s ≤ t →
      (semimartCovariation Y Z 𝓕 P t ω - semimartCovariation Y Z 𝓕 P s ω) ^ 2
        ≤ (semimartQuadVariation Y 𝓕 P t ω - semimartQuadVariation Y 𝓕 P s ω)
          * (semimartQuadVariation Z 𝓕 P t ω - semimartQuadVariation Z 𝓕 P s ω) := by
  sorry

end QuadVariation

/-! ### §8.3 The continuous martingale part -/

section ContinuousPart

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]

open Classical in
/-- The **continuous martingale part** `Xᶜ` of a semimartingale `X` with values in a Hilbert space
(Métivier, 23.7 (3°)): the continuous martingale part of `N`, for a decomposition
`X = X_⊥ + N + A` with `N` a locally square-integrable martingale and `A` an adapted process of
finite variation, and `0` if there is no such decomposition. -/
noncomputable def semimartContinuousPart (X : ι → Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω)
    [IsFiniteMeasure P] [𝓕.IsRightContinuous] [𝓕.IsComplete P] : ι → Ω → F :=
  if h : ∃ N A : ι → Ω → F, IsLocallySquareIntegrable N 𝓕 P ∧ StronglyAdapted 𝓕 N ∧
      (∀ ω, IsCadlag (N · ω)) ∧ StronglyAdapted 𝓕 A ∧ HasFiniteVariation A ∧
      ∀ᵐ ω ∂P, ∀ t, X t ω = X ⊥ ω + N t ω + A t ω
    then localContinuousPart h.choose 𝓕 P else 0

variable {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous]
  [𝓕.IsComplete P] {X M N A : ι → Ω → F}

/-- **The continuous martingale part does not depend on the decomposition** (Métivier, 23.7 (3°),
exercise E.13). -/
theorem IsSemimartingale.isLocalContinuousPart_semimartContinuousPart
    (hN : IsLocallySquareIntegrable N 𝓕 P) (hN_adapted : StronglyAdapted 𝓕 N)
    (hN_cadlag : ∀ ω, IsCadlag (N · ω)) (hA : StronglyAdapted 𝓕 A) (hA_fv : HasFiniteVariation A)
    (hXNA : ∀ᵐ ω ∂P, ∀ t, X t ω = X ⊥ ω + N t ω + A t ω) :
    IsLocalContinuousPart N (semimartContinuousPart X 𝓕 P) 𝓕 P := by
  sorry

/-- **`[X] = ⟨Xᶜ⟩ + ∑ ‖ΔX‖²`** (Métivier, 26.5). -/
theorem IsSemimartingale.ae_semimartQuadVariation_eq (hX : IsSemimartingale X 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, semimartQuadVariation X 𝓕 P t ω
      = predQuadVariation (semimartContinuousPart X 𝓕 P) P 𝓕 t ω
        + (jumpSqSum X t ω).toReal := by
  sorry

/-- **`‖M‖² - [M]` is a martingale** for a square-integrable martingale (Métivier, 18.6). -/
theorem IsSquareIntegrable.martingale_sq_norm_sub_semimartQuadVariation
    (hM : IsSquareIntegrable M 𝓕 P) :
    Martingale (fun t ω ↦ ‖M t ω‖ ^ 2 - semimartQuadVariation M 𝓕 P t ω) 𝓕 P := by
  sorry

/-- **`[M] - ⟨M⟩` is a martingale** for a square-integrable martingale (Métivier, 18.6). -/
theorem IsSquareIntegrable.martingale_semimartQuadVariation_sub_predQuadVariation
    (hM : IsSquareIntegrable M 𝓕 P) :
    Martingale (fun t ω ↦ semimartQuadVariation M 𝓕 P t ω - predQuadVariation M P 𝓕 t ω) 𝓕 P := by
  sorry

/-- **Decomposition of the purely discontinuous part**: the sum in `ℳ²` of the single jumps at
predictable times `S n` and of the compensated jumps at totally inaccessible times `T n`. -/
theorem IsSquareIntegrable.exists_hasSum_discontinuousPart (hM : IsSquareIntegrable M 𝓕 P) :
    ∃ (S T : ℕ → Ω → WithTop ι) (J C : ℕ → SquareIntegrable F P 𝓕),
      (∀ n, IsPredictableTime 𝓕 (S n)) ∧ (∀ n, IsTotallyInaccessibleTime 𝓕 (T n) P) ∧
      (∀ n, ∀ᵐ ω ∂P, ∀ t, (J n : ι → Ω → F) t ω = singleJump (S n) (jumpAt M (S n)) t ω) ∧
      (∀ n, IsPurelyDiscontinuous (C n) 𝓕 P ∧
        ∀ᵐ ω ∂P, ∀ t, Δ (C n · ω) t = if T n ω = t then Δ (M · ω) t else 0) ∧
      HasSum (fun n ↦ J n + C n) (SquareIntegrable.mk (discontinuousPart M 𝓕 P)
        (IsAESquareIntegrable.discontinuousPart (IsSquareIntegrable.isAESquareIntegrable hM))) := by
  sorry

end ContinuousPart

/-! ### §8.4 The tensor quadratic variation -/

section BilinFormSpace

variable (F F' : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup F']
  [NormedSpace ℝ F']

/-- The Banach space of continuous bilinear forms on `F × F'`. It is a type synonym for
`F →L[ℝ] F' →L[ℝ] ℝ`, so that instance search finds the normed structure of its continuous dual,
which it does not for `(F →L[ℝ] F' →L[ℝ] ℝ) →L[ℝ] ℝ`. -/
def BilinFormSpace₂ : Type _ := F →L[ℝ] F' →L[ℝ] ℝ

noncomputable instance : NormedAddCommGroup (BilinFormSpace₂ F F') :=
  inferInstanceAs (NormedAddCommGroup (F →L[ℝ] F' →L[ℝ] ℝ))

noncomputable instance : NormedSpace ℝ (BilinFormSpace₂ F F') :=
  inferInstanceAs (NormedSpace ℝ (F →L[ℝ] F' →L[ℝ] ℝ))

instance : CompleteSpace (BilinFormSpace₂ F F') :=
  inferInstanceAs (CompleteSpace (F →L[ℝ] F' →L[ℝ] ℝ))

/-- A continuous bilinear form on `F × F'` as an element of `BilinFormSpace₂ F F'`. -/
noncomputable def BilinFormSpace₂.of : (F →L[ℝ] F' →L[ℝ] ℝ) ≃ₗᵢ[ℝ] BilinFormSpace₂ F F' :=
  LinearIsometryEquiv.refl ℝ _

/-- The Banach space of continuous bilinear forms on `F`. -/
abbrev BilinFormSpace : Type _ := BilinFormSpace₂ F F

/-- A continuous bilinear form on `F` as an element of `BilinFormSpace F`. -/
noncomputable abbrev BilinFormSpace.of : (F →L[ℝ] F →L[ℝ] ℝ) ≃ₗᵢ[ℝ] BilinFormSpace F :=
  BilinFormSpace₂.of F F

variable {F}

/-- The evaluation of a continuous bilinear form at a pair of vectors. -/
noncomputable def BilinFormSpace.evalL (u v : F) : BilinFormSpace F →L[ℝ] ℝ :=
  ((ContinuousLinearMap.apply ℝ ℝ v).comp (ContinuousLinearMap.apply ℝ (F →L[ℝ] ℝ) u)).comp
    (BilinFormSpace.of F).symm.toLinearIsometry.toContinuousLinearMap

end BilinFormSpace

section TensorQuadVariation

variable {ι Ω F : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- The tensor quadratic variation of `X` compressed to a finite-dimensional subspace `V`:
`B ↦ ∑_{i,j} B (e_i, e_j) [⟪e_i, X⟫, ⟪e_j, X⟫]` for the standard orthonormal basis `(e_i)` of
`V`. -/
noncomputable def semimartTensorQuadVariationOn (V : Submodule ℝ F) [FiniteDimensional ℝ V]
    (X : ι → Ω → F) (𝓕 : Filtration ι mΩ) (P : Measure Ω) :
    ι → Ω → BilinFormSpace F →L[ℝ] ℝ :=
  fun t ω ↦ ∑ i, ∑ j,
    semimartCovariation (fun s ω ↦ ⟪(stdOrthonormalBasis ℝ V i : F), X s ω⟫)
      (fun s ω ↦ ⟪(stdOrthonormalBasis ℝ V j : F), X s ω⟫) 𝓕 P t ω •
    BilinFormSpace.evalL (stdOrthonormalBasis ℝ V i : F) (stdOrthonormalBasis ℝ V j : F)

open Classical in
/-- An increasing sequence of finite-dimensional subspaces of `F` whose distances to all the values
and all the left values of `X` tend to `0`, if there is one, and `⊥` otherwise. -/
noncomputable def approxSubspaces (X : ι → Ω → F) (N : ℕ) : Submodule ℝ F :=
  if h : ∃ V : ℕ → Submodule ℝ F, Monotone V ∧ (∀ N, FiniteDimensional ℝ (V N)) ∧
      (∀ t ω, Tendsto (fun N ↦ Metric.infDist (X t ω) (V N)) atTop (𝓝 0)) ∧
      ∀ t ω, Tendsto (fun N ↦ Metric.infDist (leftLimProcess X t ω) (V N)) atTop (𝓝 0)
    then h.choose N else ⊥

instance (X : ι → Ω → F) (N : ℕ) : FiniteDimensional ℝ (approxSubspaces X N) := by
  by_cases h : ∃ V : ℕ → Submodule ℝ F, Monotone V ∧ (∀ N, FiniteDimensional ℝ (V N)) ∧
      (∀ t ω, Tendsto (fun N ↦ Metric.infDist (X t ω) (V N)) atTop (𝓝 0)) ∧
      ∀ t ω, Tendsto (fun N ↦ Metric.infDist (leftLimProcess X t ω) (V N)) atTop (𝓝 0)
  · rw [approxSubspaces, dite_eq_left h]
    exact h.choose_spec.2.1 N
  · rw [approxSubspaces, dite_eq_right h]
    infer_instance

/-- **The tensor quadratic variation** `[[X]]`: the pointwise limit of the compressions
`semimartTensorQuadVariationOn (approxSubspaces X N) X`, a process with values in the continuous
linear forms on the continuous bilinear forms on `F`. -/
noncomputable def semimartTraceQuadVariation (X : ι → Ω → F) (𝓕 : Filtration ι mΩ)
    (P : Measure Ω) : ι → Ω → BilinFormSpace F →L[ℝ] ℝ :=
  fun t ω ↦ limUnder atTop fun N ↦
    semimartTensorQuadVariationOn (approxSubspaces X N) X 𝓕 P t ω

variable [CompleteSpace F] {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [𝓕.IsRightContinuous] [𝓕.IsComplete P] {X : ι → Ω → F}

/-- **Construction of the tensor quadratic variation** (Métivier, 26.11): almost surely the
compressions converge to `[[X]]` at every time and in variation on every `Iic t`, and
`‖[[X]]_t - [[X]]_s‖ ≤ [X]_t - [X]_s`. -/
theorem IsSemimartingale.ae_tendsto_semimartTraceQuadVariation (hX : IsSemimartingale X 𝓕 P) :
    ∀ᵐ ω ∂P, (∀ t, Tendsto (fun N ↦ semimartTensorQuadVariationOn (approxSubspaces X N) X 𝓕 P t ω)
        atTop (𝓝 (semimartTraceQuadVariation X 𝓕 P t ω))) ∧
      (∀ s t, s ≤ t → ‖semimartTraceQuadVariation X 𝓕 P t ω
          - semimartTraceQuadVariation X 𝓕 P s ω‖
        ≤ semimartQuadVariation X 𝓕 P t ω - semimartQuadVariation X 𝓕 P s ω) ∧
      ∀ t, Tendsto (fun N ↦ eVariationOn (fun u ↦ semimartTraceQuadVariation X 𝓕 P u ω
        - semimartTensorQuadVariationOn (approxSubspaces X N) X 𝓕 P u ω) (Set.Iic t))
        atTop (𝓝 0) := by
  sorry

/-- **Riemann sums against the tensor quadratic variation** (Métivier, 26.12). -/
theorem IsSemimartingale.tendstoInMeasure_sum_apply_semimartTraceQuadVariation
    (hX : IsSemimartingale X 𝓕 P) {Y : ι → Ω → BilinFormSpace F} (hY : StronglyAdapted 𝓕 Y)
    (hY_cadlag : ∀ ω, IsCadlag (Y · ω)) (t : ι) :
    TendstoInMeasure P (fun n ω ↦ ∑ d ∈ partitionIic n t,
        (BilinFormSpace.of F).symm (Y (leftStep (partitionIic n t) d) ω)
          (X d ω - X (leftStep (partitionIic n t) d) ω)
          (X d ω - X (leftStep (partitionIic n t) d) ω))
      atTop (fun ω ↦ stieltjesIntegral (ContinuousLinearMap.apply ℝ ℝ)
        (fun s ↦ Y s ω - Δ (Y · ω) s) (semimartTraceQuadVariation X 𝓕 P · ω) t) := by
  sorry

end TensorQuadVariation

section CrossCovariation

section CrossBilinForm

variable (F F' : Type*) [NormedAddCommGroup F] [InnerProductSpace ℝ F] [NormedAddCommGroup F']
  [InnerProductSpace ℝ F']

/-- The continuous linear map sending a continuous bilinear form `β` on `F × F'` to the bilinear
form `(z, z') ↦ β (fst z) (snd z')` on the Hilbert product `WithLp 2 (F × F')`. -/
noncomputable def crossBilinFormL :
    BilinFormSpace₂ F F' →L[ℝ] BilinFormSpace (WithLp 2 (F × F')) :=
  LinearMap.mkContinuous
    { toFun β := BilinFormSpace.of _ (((BilinFormSpace₂.of F F').symm β).bilinearComp
        (WithLp.fstL 2 ℝ F F') (WithLp.sndL 2 ℝ F F'))
      map_add' _ _ := rfl
      map_smul' _ _ := rfl }
    1 fun β ↦ by
      change ‖BilinFormSpace.of _ (((BilinFormSpace₂.of F F').symm β).bilinearComp
        (WithLp.fstL 2 ℝ F F') (WithLp.sndL 2 ℝ F F'))‖ ≤ 1 * ‖β‖
      rw [LinearIsometryEquiv.norm_map, one_mul, ← (BilinFormSpace₂.of F F').symm.norm_map β]
      refine ContinuousLinearMap.opNorm_le_bound₂ _ (by positivity) fun z z' ↦ ?_
      calc ‖(BilinFormSpace₂.of F F').symm β z.fst z'.snd‖
          ≤ ‖(BilinFormSpace₂.of F F').symm β‖ * ‖z.fst‖ * ‖z'.snd‖ :=
            ((BilinFormSpace₂.of F F').symm β).le_opNorm₂ _ _
        _ ≤ ‖(BilinFormSpace₂.of F F').symm β‖ * ‖z‖ * ‖z'‖ := by
            gcongr
            exacts [WithLp.norm_fst_le _ z, WithLp.norm_snd_le _ z']

end CrossBilinForm

variable {ι Ω F F' : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [NormedAddCommGroup F']
  [InnerProductSpace ℝ F']

/-- **The cross covariation** `[[X, Y]]`: the tensor quadratic variation of the pair `(X, Y)`, with
values in the Hilbert product `WithLp 2 (F × F')`, paired with the bilinear forms
`(z, z') ↦ β (fst z) (snd z')`. -/
noncomputable def semimartTraceCovariation (X : ι → Ω → F) (Y : ι → Ω → F')
    (𝓕 : Filtration ι mΩ) (P : Measure Ω) : ι → Ω → BilinFormSpace₂ F F' →L[ℝ] ℝ :=
  fun t ω ↦ (semimartTraceQuadVariation (fun s ω ↦ WithLp.toLp 2 (X s ω, Y s ω)) 𝓕 P t ω).comp
    (crossBilinFormL F F')

variable [CompleteSpace F] {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [𝓕.IsRightContinuous] [𝓕.IsComplete P]

/-- **The cross covariation paired with the inner product is the covariation**. -/
theorem IsSemimartingale.ae_semimartTraceCovariation_innerSL {X Y : ι → Ω → F}
    (hX : IsSemimartingale X 𝓕 P) (hY : IsSemimartingale Y 𝓕 P) :
    ∀ᵐ ω ∂P, ∀ t, semimartTraceCovariation X Y 𝓕 P t ω (BilinFormSpace₂.of F F (innerSL ℝ))
      = semimartCovariation X Y 𝓕 P t ω := by
  sorry

end CrossCovariation

/-! ### §8.5 Brackets of integrals -/

section BracketIntegral

variable {ι Ω E E' F G : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ}
  [𝓕.IsRightContinuous] [𝓕.IsComplete P]
  {B : E →L[ℝ] F →L[ℝ] G} {B' : E' →L[ℝ] F →L[ℝ] G} {X : ι → Ω → F}

/-- **The covariation of two integrals** (Métivier, 26.11): for locally bounded predictable `V`,
`V'`, `[∫ B (V, dX), ∫ B' (V', dX)]_t = ∫_{(⊥, t]} ⟨β(V, V'), d[[X]]⟩` with
`β(v, v') = (x, y) ↦ ⟪B v x, B' v' y⟫`. -/
theorem IsSemimartingale.ae_semimartCovariation_semimartIntegral
    (hX : IsSemimartingale X 𝓕 P) {V : ι → Ω → E} (hV : IsStronglyPredictable 𝓕 V)
    (hV_bdd : ∀ ω t, BddAbove ((fun s ↦ ‖V s ω‖) '' Set.Iic t)) {V' : ι → Ω → E'}
    (hV' : IsStronglyPredictable 𝓕 V')
    (hV'_bdd : ∀ ω t, BddAbove ((fun s ↦ ‖V' s ω‖) '' Set.Iic t)) (t : ι) :
    ∀ᵐ ω ∂P, semimartCovariation (semimartIntegral B V X 𝓕 P) (semimartIntegral B' V' X 𝓕 P)
        𝓕 P t ω
      = stieltjesIntegral (ContinuousLinearMap.apply ℝ ℝ) (fun s ↦ BilinFormSpace.of F
          ((innerSL ℝ : G →L[ℝ] G →L[ℝ] ℝ).bilinearComp (B (V s ω)) (B' (V' s ω))))
          (semimartTraceQuadVariation X 𝓕 P · ω) t := by
  sorry

/-- **The covariation of the integrals of two real processes** (Protter, II.29): for real
`V ∈ L(X)` and `W ∈ L(Y)`, `V W` is integrable against `|d[X, Y]|` and
`[∫ V dX, ∫ W dY]_t = ∫_{(⊥, t]} V W d[X, Y]`. -/
theorem IsSemimartingale.ae_semimartCovariation_semimartIntegral_semimartIntegral
    (hX : IsSemimartingale X 𝓕 P) {Y : ι → Ω → F} (hY : IsSemimartingale Y 𝓕 P)
    {V W : ι → Ω → ℝ} (hV : IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P)
    (hW : IsSemimartIntegrable (ContinuousLinearMap.lsmul ℝ ℝ) W Y 𝓕 P) (t : ι) :
    ∀ᵐ ω ∂P, (stieltjesMeasureIic (semimartCovariation X Y 𝓕 P · ω) t).Integrable
        (fun s ↦ V s ω * W s ω) ∧
      semimartCovariation (semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) V X 𝓕 P)
          (semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ) W Y 𝓕 P) 𝓕 P t ω
        = stieltjesIntegral (ContinuousLinearMap.mul ℝ ℝ) (fun s ↦ V s ω * W s ω)
            (semimartCovariation X Y 𝓕 P · ω) t := by
  sorry

/-- **The covariation of the integrals of two vector integrands in `L(X)`**, through the bounded
normalizations `Z = ∫ B ((1 + ‖V‖)⁻¹ V, dX)` and `Z' = ∫ B' ((1 + ‖V'‖)⁻¹ V', dX)`. -/
theorem IsSemimartIntegrable.ae_semimartCovariation_semimartIntegral_normalize
    (hX : IsSemimartingale X 𝓕 P) {V : ι → Ω → E} {V' : ι → Ω → E'}
    (hV : IsSemimartIntegrable B V X 𝓕 P) (hV' : IsSemimartIntegrable B' V' X 𝓕 P) (t : ι) :
    ∀ᵐ ω ∂P, (stieltjesMeasureIic (semimartCovariation
        (semimartIntegral B (fun t ω ↦ (1 + ‖V t ω‖)⁻¹ • V t ω) X 𝓕 P)
        (semimartIntegral B' (fun t ω ↦ (1 + ‖V' t ω‖)⁻¹ • V' t ω) X 𝓕 P) 𝓕 P · ω) t).Integrable
          (fun s ↦ (1 + ‖V s ω‖) * (1 + ‖V' s ω‖)) ∧
      semimartCovariation (semimartIntegral B V X 𝓕 P) (semimartIntegral B' V' X 𝓕 P) 𝓕 P t ω
        = stieltjesIntegral (ContinuousLinearMap.mul ℝ ℝ)
          (fun s ↦ (1 + ‖V s ω‖) * (1 + ‖V' s ω‖)) (semimartCovariation
            (semimartIntegral B (fun t ω ↦ (1 + ‖V t ω‖)⁻¹ • V t ω) X 𝓕 P)
            (semimartIntegral B' (fun t ω ↦ (1 + ‖V' t ω‖)⁻¹ • V' t ω) X 𝓕 P) 𝓕 P · ω) t := by
  sorry

/-- **Predictable quadratic variation of the integral on `L²_loc(N)`**: for `‖B v x‖ = ‖v‖ ‖x‖`,
`⟨∫ B (V, dN)⟩_t = ∫_{(⊥, t]} ‖V‖² d⟨N⟩`. -/
theorem IsLocallySquareIntegrable.ae_ofReal_predQuadVariation_semimartIntegral
    (hB : ∀ v x, ‖B v x‖ = ‖v‖ * ‖x‖) {N : ι → Ω → F} (hN : IsLocallySquareIntegrable N 𝓕 P)
    (hN_ad : StronglyAdapted 𝓕 N) (hN_cadlag : ∀ ω, IsCadlag (N · ω)) {V : ι → Ω → E}
    (hV : IsStronglyPredictable 𝓕 V)
    (hVN : ∀ᵐ ω ∂P, ∀ t, ∫⁻ s in Set.Ioc ⊥ t, ‖V s ω‖ₑ ^ 2
      ∂(stieltjesMeasureOfMono (predQuadVariation N P 𝓕 · ω)) ≠ ∞) :
    ∀ᵐ ω ∂P, ∀ t, ENNReal.ofReal (predQuadVariation (semimartIntegral B V N 𝓕 P) P 𝓕 t ω)
      = ∫⁻ s in Set.Ioc ⊥ t, ‖V s ω‖ₑ ^ 2
          ∂(stieltjesMeasureOfMono (predQuadVariation N P 𝓕 · ω)) := by
  sorry

/-- **The continuous martingale part of a stochastic integral** (Jacod–Shiryaev, I.4.52): for
`V ∈ L(X)`, `V ∈ L(Xᶜ)` and `(∫ B (V, dX))ᶜ = ∫ B (V, dXᶜ)`. -/
theorem IsSemimartIntegrable.semimartContinuousPart_semimartIntegral_bilin
    (hX : IsSemimartingale X 𝓕 P) {V : ι → Ω → E} (hV : IsSemimartIntegrable B V X 𝓕 P) :
    IsSemimartIntegrable B V (semimartContinuousPart X 𝓕 P) 𝓕 P ∧
      ∀ᵐ ω ∂P, ∀ t, semimartContinuousPart (semimartIntegral B V X 𝓕 P) 𝓕 P t ω
        = semimartIntegral B V (semimartContinuousPart X 𝓕 P) 𝓕 P t ω := by
  sorry

end BracketIntegral

/-! ## Layer 9: Itô's formula -/

section Ito

variable {ι Ω : Type*} [ConditionallyCompleteLinearOrderBot ι] [TopologicalSpace ι]
  [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] {mΩ : MeasurableSpace Ω}
  {P : Measure Ω} [IsFiniteMeasure P] {𝓕 : Filtration ι mΩ} [𝓕.IsRightContinuous]
  [𝓕.IsComplete P]

/-! ### §9.1 Real semimartingales -/

section TaylorExpansion

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  {X : ι → Ω → F}

/-- **Taylor expansion along partitions**: the second-order sums converge in probability to
twice `f (X_t) - f (X_⊥) - ∫_{(⊥, t]} Df (X₋) dX - ∑_{s ≤ t} r_f (X_{s-}, X_s)`. -/
theorem IsSemimartingale.tendstoInMeasure_sum_fderiv_fderiv (hX : IsSemimartingale X 𝓕 P)
    {f : F → ℝ} (hf : ContDiff ℝ 2 f) (t : ι) :
    TendstoInMeasure P (fun n ω ↦ ∑ d ∈ partitionIic n t,
        fderiv ℝ (fderiv ℝ f) (X (leftStep (partitionIic n t) d) ω)
          (X d ω - X (leftStep (partitionIic n t) d) ω)
          (X d ω - X (leftStep (partitionIic n t) d) ω))
      atTop (fun ω ↦ 2 * (f (X t ω) - f (X ⊥ ω)
        - semimartIntegral (ContinuousLinearMap.apply ℝ ℝ).flip
            (fun s ω ↦ fderiv ℝ f (leftLimProcess X s ω)) X 𝓕 P t ω
        - ∑' s : Set.Iic t, (f (X s ω) - f (leftLimProcess X s ω)
          - fderiv ℝ f (leftLimProcess X s ω) (Δ (X · ω) s)
          - fderiv ℝ (fderiv ℝ f) (leftLimProcess X s ω) (Δ (X · ω) s) (Δ (X · ω) s) / 2))) := by
  sorry

end TaylorExpansion

/-- **Itô's formula for real semimartingales, for all times at once** (Métivier, 27.1). -/
theorem IsSemimartingale.ae_itoFormula_forall {X : ι → Ω → ℝ} (hX : IsSemimartingale X 𝓕 P)
    {f : ℝ → ℝ} (hf : ContDiff ℝ 2 f) :
    ∀ᵐ ω ∂P, ∀ t, f (X t ω) = f (X ⊥ ω)
      + semimartIntegral (ContinuousLinearMap.lsmul ℝ ℝ)
          (fun s ω ↦ deriv f (leftLimProcess X s ω)) X 𝓕 P t ω
      + (∫ s in Set.Ioc ⊥ t, deriv (deriv f) (leftLimProcess X s ω)
          ∂(stieltjesMeasureOfMono (semimartQuadVariation X 𝓕 P · ω))) / 2
      + ∑' s : Set.Iic t, (f (X s ω) - f (leftLimProcess X s ω)
          - deriv f (leftLimProcess X s ω) * Δ (X · ω) s
          - deriv (deriv f) (leftLimProcess X s ω) / 2 * Δ (X · ω) s ^ 2) := by
  sorry

section Hilbert

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  {X : ι → Ω → F}

/-! ### §9.2 Finite dimension -/

/-- **Itô's formula in finite dimension, for all times at once** (Métivier, 27.1), in an
orthonormal basis `b`, with `X^i = ⟪b i, X⟫`. -/
theorem IsSemimartingale.ae_itoFormula_of_orthonormalBasis_forall {κ : Type*} [Fintype κ]
    (hX : IsSemimartingale X 𝓕 P) (b : OrthonormalBasis κ ℝ F) {f : F → ℝ}
    (hf : ContDiff ℝ 2 f) :
    ∀ᵐ ω ∂P, ∀ t, f (X t ω) = f (X ⊥ ω)
      + semimartIntegral (ContinuousLinearMap.apply ℝ ℝ).flip
          (fun s ω ↦ fderiv ℝ f (leftLimProcess X s ω)) X 𝓕 P t ω
      + (∑ i, ∑ j, stieltjesIntegral (ContinuousLinearMap.mul ℝ ℝ)
          (fun s ↦ fderiv ℝ (fderiv ℝ f) (leftLimProcess X s ω) (b i) (b j))
          (semimartCovariation (fun s ω ↦ ⟪b i, X s ω⟫) (fun s ω ↦ ⟪b j, X s ω⟫) 𝓕 P · ω) t) / 2
      + ∑' s : Set.Iic t, (f (X s ω) - f (leftLimProcess X s ω)
          - fderiv ℝ f (leftLimProcess X s ω) (Δ (X · ω) s)
          - fderiv ℝ (fderiv ℝ f) (leftLimProcess X s ω) (Δ (X · ω) s) (Δ (X · ω) s) / 2) := by
  sorry

/-! ### §9.3 Hilbert spaces -/

/-- **Itô's formula in a Hilbert space, for all times at once** (Métivier, 27.2). -/
theorem IsSemimartingale.ae_itoFormula_hilbert_forall (hX : IsSemimartingale X 𝓕 P)
    {f : F → ℝ} (hf : ContDiff ℝ 2 f) :
    ∀ᵐ ω ∂P, ∀ t, f (X t ω) = f (X ⊥ ω)
      + semimartIntegral (ContinuousLinearMap.apply ℝ ℝ).flip
          (fun s ω ↦ fderiv ℝ f (leftLimProcess X s ω)) X 𝓕 P t ω
      + stieltjesIntegral (ContinuousLinearMap.apply ℝ ℝ)
          (fun s ↦ BilinFormSpace.of F (fderiv ℝ (fderiv ℝ f) (leftLimProcess X s ω)))
          (semimartTraceQuadVariation X 𝓕 P · ω) t / 2
      + ∑' s : Set.Iic t, (f (X s ω) - f (leftLimProcess X s ω)
          - fderiv ℝ f (leftLimProcess X s ω) (Δ (X · ω) s)
          - fderiv ℝ (fderiv ℝ f) (leftLimProcess X s ω) (Δ (X · ω) s) (Δ (X · ω) s) / 2) := by
  sorry

/-! ### §9.4 Functions of class C² of semimartingales -/

/-- **A function of class `C²` of a semimartingale is a semimartingale**. -/
theorem IsSemimartingale.isSemimartingale_comp (hX : IsSemimartingale X 𝓕 P) {f : F → ℝ}
    (hf : ContDiff ℝ 2 f) :
    IsSemimartingale (fun t ω ↦ f (X t ω)) 𝓕 P := by
  sorry

end Hilbert

end Ito

end TauCetiRoadmap.SemimartingaleIntegration
