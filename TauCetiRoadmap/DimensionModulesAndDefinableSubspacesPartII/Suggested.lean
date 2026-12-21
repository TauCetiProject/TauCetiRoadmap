module

public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.RingTheory.Ideal.Quotient.Defs
public import Mathlib.RingTheory.Localization.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Defs

/-!
# Dimension modules and definable subspaces, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README, whose layers continue the numbering of
DimensionModulesAndDefinableSubspaces.

Every headline theorem of the README is stated here:

* the extension theorem (9.2): `CalculusData.IsStrict.existsUnique_isReduction_of_dense`;
* the completion (10.2), in existence form, and its universal property (10.5):
  `CalculusData.IsSubmoduleCalculus.exists_isCompletion` and
  `CalculusData.IsCompletion.existsUnique_isReduction`;
* reductions from values on generators over a localisation (11.1):
  `CalculusData.IsStrict.existsUnique_isReduction_of_generators`;
* the members of a subquotient form a strict calculus over `S` (12.3(a)), and a dimension module
  when the subquotient is complete (12.4): `CalculusData.IsSubquotient.isStrict_subquotientCalculus`
  and `CalculusData.IsSubquotient.isDimensionModule_subquotientCalculus`;
* the realisation of a log-volume function (13.4) with the action of its symmetries (13.5), in
  existence form: `LogVolumeFunction.exists_realisation`.

The uniqueness clause of 13.5 speaks of the canonical map from the labelled formulas to the
completion of their calculus (13.3, 13.4). That calculus is a construction: its two operations
are the formulas `tw + w′` and `w ∩ t⁻¹w′` of DimensionModulesAndDefinableSubspaces, whose
surjectivity condition is a theorem of that roadmap. The realisation is therefore stated in
existence form, with the existence of the action, and the uniqueness clause is not stated.

Conventions of the formal statements:

* The definitions of DimensionModulesAndDefinableSubspaces that the statements use are restated
  with identical bodies in this roadmap's namespace: `CalculusData`,
  `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`,
  `CalculusData.IsStrict`, `CalculusData.IsLeastObject`, `CalculusData.IsGreatestObject`,
  `CalculusData.IsDimensionModule`, `LabelledFormula`, `CalculusData.IsBox`,
  `CalculusData.IsFormulaValue` and `CalculusData.IsDefinableSubspace`. Its reductions along a
  ring map and its exact maps (README 7.2 and 7.3 there) are predicates here:
  `CalculusData.IsReduction` and `CalculusData.IsExactMap`. The definition `IsLabelIncreasing`
  of RealisationOfMatrixRankFunctionals is restated with its body.
* A family of maps between calculi is indexed by the finite arities:
  `(ι : Type) → [Fintype ι] → M.Object ι → N.Object ι`.
* Density and completeness are stated for the distance `d` of a calculus: a set of objects of
  arity `ι` is dense when every object is within every `ε > 0` of a member, and completeness is
  the convergence of every Cauchy sequence.
* The change of scalars of a subquotient (README 12.3) acts through a lift `S → R` of the ring map
  `ℓ : S → R/𝔞`, given as an argument; README 12.2 shows that nothing depends on the lift. The
  least members and the annihilator are given with the hypotheses that identify them.
-/

@[expose] public section

noncomputable section

open Filter Topology

universe u v w w' u₁

namespace TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII

/-! ## Definitions of DimensionModulesAndDefinableSubspaces -/

/-- DimensionModulesAndDefinableSubspaces 1.1: the data of a submodule calculus over `R`. For
every arity `ι` a type `Object ι` of objects; for objects `A` of arity `ι` and `B` of arity `κ`, a
set `homSet A B` of `κ × ι` matrices, read as the matrices that map `A` into `B`; the relative
image `relImage t A B`, written `tA + B`, and the relative preimage `relPreimage A t B`, written
`A ∩ t⁻¹B`; and a real value `value A` of every object. Restated with its body. -/
structure CalculusData (R : Type u) [CommRing R] where
  /-- The objects of arity `ι`. -/
  Object : Type → Type w
  /-- hom(A, B): the `κ × ι` matrices that map `A` into `B`. -/
  homSet : {ι κ : Type} → [Fintype ι] → [Fintype κ] → Object ι → Object κ → Set (Matrix κ ι R)
  /-- The relative image `tA + B`. -/
  relImage : {ι κ : Type} → [Fintype ι] → [Fintype κ] → Matrix κ ι R → Object ι → Object κ →
    Object κ
  /-- The relative preimage `A ∩ t⁻¹B`. -/
  relPreimage : {ι κ : Type} → [Fintype ι] → [Fintype κ] → Object ι → Matrix κ ι R → Object κ →
    Object ι
  /-- The value of an object. -/
  value : {ι : Type} → Object ι → ℝ

namespace CalculusData

/-- DimensionModulesAndDefinableSubspaces 1.1: the axioms (P0)–(P6) of a submodule calculus, for
finite arities, with hom(A, B) a submodule of the matrices. Restated with its body. -/
structure IsSubmoduleCalculus {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop where
  /-- (P0): every arity has an object. -/
  object_nonempty : ∀ (ι : Type) [Fintype ι], Nonempty (C.Object ι)
  /-- hom(A, B) contains `0`. -/
  zero_mem_homSet : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : C.Object ι) (B : C.Object κ),
    (0 : Matrix κ ι R) ∈ C.homSet A B
  /-- hom(A, B) is closed under sums. -/
  add_mem_homSet : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] {A : C.Object ι} {B : C.Object κ}
    {s t : Matrix κ ι R}, s ∈ C.homSet A B → t ∈ C.homSet A B → s + t ∈ C.homSet A B
  /-- hom(A, B) is closed under scalar multiples. -/
  smul_mem_homSet : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] {A : C.Object ι} {B : C.Object κ}
    (c : R) {t : Matrix κ ι R}, t ∈ C.homSet A B → c • t ∈ C.homSet A B
  /-- (P1): the identity matrix maps every object into itself. -/
  one_mem_homSet : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] (A : C.Object ι),
    (1 : Matrix ι ι R) ∈ C.homSet A A
  /-- (P2): composition. -/
  mul_mem_homSet : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] {A : C.Object ι}
    {B : C.Object κ} {D : C.Object μ} {s : Matrix μ κ R} {t : Matrix κ ι R},
    s ∈ C.homSet B D → t ∈ C.homSet A B → s * t ∈ C.homSet A D
  /-- (P3): the universal property of the relative image. -/
  mem_homSet_relImage_iff : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ]
    (t : Matrix κ ι R) (A : C.Object ι) (B : C.Object κ) (Y : C.Object μ) (s : Matrix μ κ R),
    s ∈ C.homSet (C.relImage t A B) Y ↔ s * t ∈ C.homSet A Y ∧ s ∈ C.homSet B Y
  /-- (P4): the universal property of the relative preimage. -/
  mem_homSet_relPreimage_iff : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ]
    (A : C.Object ι) (t : Matrix κ ι R) (B : C.Object κ) (X : C.Object μ) (s : Matrix ι μ R),
    s ∈ C.homSet X (C.relPreimage A t B) ↔ s ∈ C.homSet X A ∧ t * s ∈ C.homSet X B
  /-- (P5): the value is monotone. -/
  value_le_of_one_mem_homSet : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] {A A' : C.Object ι},
    (1 : Matrix ι ι R) ∈ C.homSet A A' → C.value A ≤ C.value A'
  /-- (P6): the modular law of the two operations. -/
  value_relImage_add_value_relPreimage : ∀ {ι κ : Type} [Fintype ι] [Fintype κ]
    (t : Matrix κ ι R) (A : C.Object ι) (B : C.Object κ),
    C.value (C.relImage t A B) + C.value (C.relPreimage A t B) = C.value A + C.value B

/-- DimensionModulesAndDefinableSubspaces 1.2: the pseudometric
`d(A, A′) = 2·val(A + A′) − val A − val A′`, where `A + A′ = 1A + A′`. Restated with its body. -/
def objDist {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (A A' : C.Object ι) : ℝ :=
  2 * C.value (C.relImage 1 A A') - C.value A - C.value A'

/-- DimensionModulesAndDefinableSubspaces 1.2: a calculus is complete if, in every arity, every
Cauchy sequence for `d` converges for `d`. Restated with its body. -/
def IsComplete {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop :=
  ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A : ℕ → C.Object ι),
    (∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ m ≥ N, C.objDist (A n) (A m) < ε) →
      ∃ B, Tendsto (fun n => C.objDist (A n) B) atTop (𝓝 0)

/-- DimensionModulesAndDefinableSubspaces 2.1: a strict calculus is a submodule calculus in which
`1 ∈ hom(A, A′)` and `val A′ ≤ val A` force `A = A′`. Restated with its body. -/
structure IsStrict {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop
    extends C.IsSubmoduleCalculus where
  /-- Strictness. -/
  eq_of_one_mem_homSet : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] {A A' : C.Object ι},
    (1 : Matrix ι ι R) ∈ C.homSet A A' → C.value A' ≤ C.value A → A = A'

/-- DimensionModulesAndDefinableSubspaces 3.4: `A` is the least object of its arity:
`1 ∈ hom(A, A′)` for every `A′`. Restated with its body. -/
def IsLeastObject {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (A : C.Object ι) : Prop :=
  ∀ A' : C.Object ι, (1 : Matrix ι ι R) ∈ C.homSet A A'

/-- DimensionModulesAndDefinableSubspaces 3.4: `A` is the greatest object of its arity:
`1 ∈ hom(A′, A)` for every `A′`. Restated with its body. -/
def IsGreatestObject {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type}
    [Fintype ι] [DecidableEq ι] (A : C.Object ι) : Prop :=
  ∀ A' : C.Object ι, (1 : Matrix ι ι R) ∈ C.homSet A' A

/-- DimensionModulesAndDefinableSubspaces 6.1: a dimension module is a strict calculus with a
least subspace of value `0` and a greatest subspace of value `#ι` in every arity `ι` ((R1), (R3),
(R4)), complete for `d` ((R2)). Restated with its body. -/
structure IsDimensionModule {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop
    extends C.IsStrict where
  /-- (R1) and (R3). -/
  exists_isLeastObject : ∀ (ι : Type) [Fintype ι] [DecidableEq ι],
    ∃ A : C.Object ι, C.IsLeastObject A ∧ C.value A = 0
  /-- (R1) and (R4). -/
  exists_isGreatestObject : ∀ (ι : Type) [Fintype ι] [DecidableEq ι],
    ∃ A : C.Object ι, C.IsGreatestObject A ∧ C.value A = Fintype.card ι
  /-- (R2). -/
  isComplete : C.IsComplete

/-- DimensionModulesAndDefinableSubspaces 3.2: `P` is the box `∏_i U i` of subspaces `U i` of
arity one: the inclusion of each coordinate maps `U i` into `P`, and the projection to each
coordinate maps `P` into `U i`. Restated with its body. -/
def IsBox {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (U : ι → C.Object Unit) (P : C.Object ι) : Prop :=
  ∀ i, (Matrix.of fun (i' : ι) (_ : Unit) => if i' = i then (1 : R) else 0) ∈ C.homSet (U i) P ∧
    (Matrix.of fun (_ : Unit) (i' : ι) => if i' = i then (1 : R) else 0) ∈ C.homSet P (U i)

/-- DimensionModulesAndDefinableSubspaces 7.2: a reduction of `M` to `N` along a ring map
`σ : O → S`, for a calculus `M` over an `O`-algebra `R` and a calculus `N` over `S`. It is lax
along `σ` (a matrix `t` over `O` with `t ∈ hom(A, B)` in `M` has `σ(t) ∈ hom(rA, rB)` in `N`), and
it keeps differences of values in each arity. -/
def IsReduction {O : Type u₁} {R : Type u} {S : Type v} [CommRing O] [CommRing R] [CommRing S]
    [Algebra O R] (σ : O →+* S) (M : CalculusData.{u, w} R) (N : CalculusData.{v, w'} S)
    (r : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι) : Prop :=
  (∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι O) (A : M.Object ι) (B : M.Object κ),
    t.map (algebraMap O R) ∈ M.homSet A B → t.map σ ∈ N.homSet (r ι A) (r κ B)) ∧
  ∀ {ι : Type} [Fintype ι] (A B : M.Object ι),
    N.value (r ι A) - N.value (r ι B) = M.value A - M.value B

/-- DimensionModulesAndDefinableSubspaces 7.3: an exact map between calculi over the same ring
keeps differences of values in each arity and commutes with every relative preimage. -/
def IsExactMap {R : Type u} [CommRing R] (M : CalculusData.{u, w} R)
    (N : CalculusData.{u, w'} R) (φ : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι) :
    Prop :=
  (∀ {ι : Type} [Fintype ι] (A B : M.Object ι),
    N.value (φ ι A) - N.value (φ ι B) = M.value A - M.value B) ∧
  ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : M.Object ι) (t : Matrix κ ι R) (B : M.Object κ),
    φ ι (M.relPreimage A t B) = N.relPreimage (φ ι A) t (φ κ B)

end CalculusData

/-- DimensionModulesAndDefinableSubspaces 8.1: a labelled formula over `O` with labels in `T` and
free variables `ι`: finite types of variables and of equations, a label of each variable, an
equation matrix `k` and an output matrix `p`, such that the stacked matrix `[k; p]` is
surjective. Restated with its body. -/
structure LabelledFormula (O : Type*) [CommRing O] (T : Type*) (ι : Type) where
  /-- The variables. -/
  Var : Type
  [fintypeVar : Fintype Var]
  [decidableEqVar : DecidableEq Var]
  /-- The equations. -/
  Equation : Type
  [fintypeEquation : Fintype Equation]
  [decidableEqEquation : DecidableEq Equation]
  /-- The label of each variable. -/
  labelling : Var → T
  /-- The equation matrix `k`. -/
  equations : Matrix Equation Var O
  /-- The output matrix `p`. -/
  output : Matrix ι Var O
  /-- `[k; p]` is surjective. -/
  surjective_fromRows : Function.Surjective (Matrix.fromRows equations output).mulVec

attribute [instance] LabelledFormula.fintypeVar LabelledFormula.decidableEqVar
  LabelledFormula.fintypeEquation LabelledFormula.decidableEqEquation

namespace CalculusData

/-- DimensionModulesAndDefinableSubspaces 8.2: `A` is the value of the labelled formula `w` over
`O` at the family `U` of subspaces of arity one, along the ring map `σ : O → R`:
`A = σ(p)((∏_v U_(λ v)) ∩ ker σ(k))`, the image and the kernel being taken against least
subspaces. Restated with its body. -/
def IsFormulaValue {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {O : Type*}
    [CommRing O] (σ : O →+* R) {T : Type*} {ι : Type} [Fintype ι] [DecidableEq ι]
    (w : LabelledFormula O T ι) (U : T → C.Object Unit) (A : C.Object ι) : Prop :=
  ∃ (X : C.Object w.Var) (Z : C.Object w.Equation) (Z' : C.Object ι),
    C.IsBox (U ∘ w.labelling) X ∧ C.IsLeastObject Z ∧ C.IsLeastObject Z' ∧
      A = C.relImage (w.output.map σ) (C.relPreimage X (w.equations.map σ) Z) Z'

/-- DimensionModulesAndDefinableSubspaces 8.3: the subspaces definable from a set `𝒰` of
subspaces of arity one form the least family that contains `𝒰`, the least and the greatest
subspace of every arity, and the relative images and relative preimages of its members along
every matrix over `R`. Restated with its body. -/
inductive IsDefinableSubspace {R : Type u} [CommRing R] (C : CalculusData.{u, w} R)
    (𝒰 : Set (C.Object Unit)) : (ι : Type) → C.Object ι → Prop
  | mem {U : C.Object Unit} : U ∈ 𝒰 → IsDefinableSubspace C 𝒰 Unit U
  | least {ι : Type} [Fintype ι] [DecidableEq ι] {A : C.Object ι} :
      C.IsLeastObject A → IsDefinableSubspace C 𝒰 ι A
  | greatest {ι : Type} [Fintype ι] [DecidableEq ι] {A : C.Object ι} :
      C.IsGreatestObject A → IsDefinableSubspace C 𝒰 ι A
  | relImage {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι R) {A : C.Object ι}
      {B : C.Object κ} : IsDefinableSubspace C 𝒰 ι A → IsDefinableSubspace C 𝒰 κ B →
      IsDefinableSubspace C 𝒰 κ (C.relImage t A B)
  | relPreimage {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι R) {A : C.Object ι}
      {B : C.Object κ} : IsDefinableSubspace C 𝒰 ι A → IsDefinableSubspace C 𝒰 κ B →
      IsDefinableSubspace C 𝒰 ι (C.relPreimage A t B)

/-! ## Layer 9: Extension from dense families -/

/-- README 9.2, the extension theorem. Let `σ : O → S` be a ring map, `M` a strict calculus over
an `O`-algebra `R`, and `N` a strict calculus over `S`, complete in every arity. Let `D ι` be a set
of objects of arity `ι` of `M`, dense for `d` in every arity and stable under relative preimages
along matrices over `O`, and let `g` turn these relative preimages into relative preimages along
`σ(t)` and keep differences of values on each `D ι`. Then some reduction `r` of `M` to `N` along
`σ` agrees with `g` on every `D ι`, it commutes with every relative preimage along a matrix over
`O`, and every reduction along `σ` that agrees with `g` on every `D ι` is `r`. -/
theorem IsStrict.existsUnique_isReduction_of_dense {O : Type u₁} {R : Type u} {S : Type v}
    [CommRing O] [CommRing R] [CommRing S] [Algebra O R] (σ : O →+* S)
    {M : CalculusData.{u, w} R} {N : CalculusData.{v, w'} S} (hM : M.IsStrict) (hN : N.IsStrict)
    (hNc : N.IsComplete) (D : (ι : Type) → Set (M.Object ι))
    (hD : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι O) {A : M.Object ι}
      {B : M.Object κ}, A ∈ D ι → B ∈ D κ → M.relPreimage A (t.map (algebraMap O R)) B ∈ D ι)
    (hdense : ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (X : M.Object ι) (ε : ℝ), 0 < ε →
      ∃ A ∈ D ι, M.objDist A X < ε)
    (g : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι)
    (hg : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι O) {A : M.Object ι}
      {B : M.Object κ}, A ∈ D ι → B ∈ D κ →
      g ι (M.relPreimage A (t.map (algebraMap O R)) B) = N.relPreimage (g ι A) (t.map σ) (g κ B))
    (hval : ∀ {ι : Type} [Fintype ι] {A A' : M.Object ι}, A ∈ D ι → A' ∈ D ι →
      N.value (g ι A) - N.value (g ι A') = M.value A - M.value A') :
    ∃ r : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι,
      IsReduction σ M N r ∧ (∀ (ι : Type) [Fintype ι], ∀ A ∈ D ι, r ι A = g ι A) ∧
      (∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι O) (A : M.Object ι)
        (B : M.Object κ),
        r ι (M.relPreimage A (t.map (algebraMap O R)) B) =
          N.relPreimage (r ι A) (t.map σ) (r κ B)) ∧
      ∀ r' : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι, IsReduction σ M N r' →
        (∀ (ι : Type) [Fintype ι], ∀ A ∈ D ι, r' ι A = g ι A) → r' = r := by
  sorry

/-! ## Layer 10: The completion of a submodule calculus -/

/-- README 10.2: `Ĉ`, with the maps `j`, is a completion of the calculus `C`. `Ĉ` is a strict
calculus over the same ring, complete in every arity; in every arity the objects `j A` are dense
for `d`; and `j` commutes with relative images and relative preimages and keeps values. -/
structure IsCompletion {R : Type u} [CommRing R] (C Ĉ : CalculusData.{u, w} R)
    (j : (ι : Type) → [Fintype ι] → C.Object ι → Ĉ.Object ι) : Prop where
  /-- The completion is strict. -/
  isStrict : Ĉ.IsStrict
  /-- The completion is complete in every arity. -/
  isComplete : Ĉ.IsComplete
  /-- The objects `j A` are dense in every arity. -/
  dense : ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (X : Ĉ.Object ι) (ε : ℝ), 0 < ε →
    ∃ A : C.Object ι, Ĉ.objDist (j ι A) X < ε
  /-- `j` commutes with relative images. -/
  relImage_eq : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι R) (A : C.Object ι)
    (B : C.Object κ), j κ (C.relImage t A B) = Ĉ.relImage t (j ι A) (j κ B)
  /-- `j` commutes with relative preimages. -/
  relPreimage_eq : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : C.Object ι) (t : Matrix κ ι R)
    (B : C.Object κ), j ι (C.relPreimage A t B) = Ĉ.relPreimage (j ι A) t (j κ B)
  /-- `j` keeps values. -/
  value_eq : ∀ {ι : Type} [Fintype ι] (A : C.Object ι), Ĉ.value (j ι A) = C.value A

/-- README 10.2, in existence form: every submodule calculus has a completion, a strict calculus
complete in every arity, with maps of dense range that commute with both operations and keep
values. -/
theorem IsSubmoduleCalculus.exists_isCompletion {R : Type u} [CommRing R]
    {C : CalculusData.{u, w} R} (hC : C.IsSubmoduleCalculus) :
    ∃ (Ĉ : CalculusData.{u, w} R) (j : (ι : Type) → [Fintype ι] → C.Object ι → Ĉ.Object ι),
      C.IsCompletion Ĉ j := by
  sorry

/-- README 10.5, the universal property of the completion. Let `σ : O → S` be a ring map, `C` the
data of a calculus over an `O`-algebra `R`, not necessarily a submodule calculus (README 10.5(c)),
with a completion `(Ĉ, j)`, and `N` a strict calculus over `S`, complete in every arity. Let `f`
send the objects of `C` to objects of `N`, turning relative preimages along matrices `t` over `O`
into relative preimages along `σ(t)` and keeping differences of values. Then exactly one reduction
`r` of `Ĉ` to `N` along `σ` has `r (j A) = f A` for every object `A`, and it commutes with every
relative preimage along a matrix over `O`. -/
theorem IsCompletion.existsUnique_isReduction {O : Type u₁} {R : Type u} {S : Type v}
    [CommRing O] [CommRing R] [CommRing S] [Algebra O R] (σ : O →+* S)
    {C Ĉ : CalculusData.{u, w} R}
    {j : (ι : Type) → [Fintype ι] → C.Object ι → Ĉ.Object ι} (hj : C.IsCompletion Ĉ j)
    {N : CalculusData.{v, w'} S} (hN : N.IsStrict) (hNc : N.IsComplete)
    (f : (ι : Type) → [Fintype ι] → C.Object ι → N.Object ι)
    (hf : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι O) (A : C.Object ι)
      (B : C.Object κ),
      f ι (C.relPreimage A (t.map (algebraMap O R)) B) = N.relPreimage (f ι A) (t.map σ) (f κ B))
    (hval : ∀ {ι : Type} [Fintype ι] (A A' : C.Object ι),
      N.value (f ι A) - N.value (f ι A') = C.value A - C.value A') :
    ∃ r : (ι : Type) → [Fintype ι] → Ĉ.Object ι → N.Object ι,
      IsReduction σ Ĉ N r ∧ (∀ (ι : Type) [Fintype ι] (A : C.Object ι), r ι (j ι A) = f ι A) ∧
      (∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι O) (X : Ĉ.Object ι)
        (Y : Ĉ.Object κ),
        r ι (Ĉ.relPreimage X (t.map (algebraMap O R)) Y) =
          N.relPreimage (r ι X) (t.map σ) (r κ Y)) ∧
      ∀ r' : (ι : Type) → [Fintype ι] → Ĉ.Object ι → N.Object ι, IsReduction σ Ĉ N r' →
        (∀ (ι : Type) [Fintype ι] (A : C.Object ι), r' ι (j ι A) = f ι A) → r' = r := by
  sorry

/-! ## Layer 11: Reductions from values on generators -/

/-- README 11.1, reductions from generators. Let `R` be the localisation of `O` at a submonoid
`P`, `σ : O → S` a ring map, `M` a strict calculus over `R`, and `N` a strict calculus over `S`,
complete in every arity, whose arity one has a least subspace. Let `U` and `V` be families of
subspaces of arity one of `M` and of `N` indexed by `T`, and `𝒰` a set of subspaces of arity one
of `M`, such that (i) the subspaces of `M` definable from `𝒰` are dense in every arity, (ii) every
member of `𝒰`, and the least and the greatest subspace of arity one of `M`, are among the `U a`,
and (iii) `val₀ σ(v)(∏_i V_(a_i)) = val₀ v(∏_i U_(a_i))` for every matrix `v` over `O` and every
labelling `a`. Then exactly one reduction `r` of `M` to `N` along `σ` sends the value of every
labelled formula over `O` at `U` to its value at `V`; it sends `U a` to `V a` and commutes with
every relative preimage along a matrix over `O`. -/
theorem IsStrict.existsUnique_isReduction_of_generators {O : Type u₁} {R : Type u} {S : Type v}
    [CommRing O] [CommRing R] [CommRing S] [Algebra O R] (P : Submonoid O) [IsLocalization P R]
    (σ : O →+* S) {M : CalculusData.{u, w} R} {N : CalculusData.{v, w'} S} (hM : M.IsStrict)
    (hN : N.IsStrict) (hNc : N.IsComplete) (hNbot : ∃ Z : N.Object Unit, N.IsLeastObject Z)
    {T : Type*} (U : T → M.Object Unit) (V : T → N.Object Unit) (𝒰 : Set (M.Object Unit))
    (hdense : ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (X : M.Object ι) (ε : ℝ), 0 < ε →
      ∃ A, M.IsDefinableSubspace 𝒰 ι A ∧ M.objDist A X < ε)
    (h𝒰 : 𝒰 ⊆ Set.range U) (hbot : ∃ a, M.IsLeastObject (U a))
    (htop : ∃ a, M.IsGreatestObject (U a))
    (hval : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
      (v : Matrix κ ι O) (a : ι → T) (X : M.Object ι) (Z : M.Object κ) (X' : N.Object ι)
      (Z' : N.Object κ), M.IsBox (U ∘ a) X → M.IsLeastObject Z → N.IsBox (V ∘ a) X' →
      N.IsLeastObject Z' →
      N.value (N.relImage (v.map σ) X' Z') - N.value Z' =
        M.value (M.relImage (v.map (algebraMap O R)) X Z) - M.value Z) :
    ∃ r : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι,
      IsReduction σ M N r ∧
      (∀ {ι : Type} [Fintype ι] [DecidableEq ι] (w : LabelledFormula O T ι) (A : M.Object ι)
        (B : N.Object ι), M.IsFormulaValue (algebraMap O R) w U A → N.IsFormulaValue σ w V B →
        r ι A = B) ∧
      (∀ a, r Unit (U a) = V a) ∧
      (∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι O) (A : M.Object ι)
        (B : M.Object κ),
        r ι (M.relPreimage A (t.map (algebraMap O R)) B) =
          N.relPreimage (r ι A) (t.map σ) (r κ B)) ∧
      ∀ r' : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι, IsReduction σ M N r' →
        (∀ {ι : Type} [Fintype ι] [DecidableEq ι] (w : LabelledFormula O T ι) (A : M.Object ι)
          (B : N.Object ι), M.IsFormulaValue (algebraMap O R) w U A →
          N.IsFormulaValue σ w V B → r' ι A = B) → r' = r := by
  sorry

/-! ## Layer 12: Subquotients and change of scalars -/

/-- README 12.1: a subquotient of a calculus `N` over `R` is a family `𝒲 ι` of objects of each
arity, its members, nonempty in every finite arity and stable under relative images and relative
preimages along every matrix over `R`, whose arity one has a least and a greatest member. -/
structure IsSubquotient {R : Type u} [CommRing R] (N : CalculusData.{u, w} R)
    (𝒲 : (ι : Type) → Set (N.Object ι)) : Prop where
  /-- Every finite arity has a member. -/
  nonempty : ∀ (ι : Type) [Fintype ι], (𝒲 ι).Nonempty
  /-- Members are stable under relative images. -/
  relImage_mem : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι R) {A : N.Object ι}
    {B : N.Object κ}, A ∈ 𝒲 ι → B ∈ 𝒲 κ → N.relImage t A B ∈ 𝒲 κ
  /-- Members are stable under relative preimages. -/
  relPreimage_mem : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι R) {A : N.Object ι}
    {B : N.Object κ}, A ∈ 𝒲 ι → B ∈ 𝒲 κ → N.relPreimage A t B ∈ 𝒲 ι
  /-- Arity one has a least member. -/
  exists_least : ∃ A ∈ 𝒲 Unit, ∀ A' ∈ 𝒲 Unit, (1 : Matrix Unit Unit R) ∈ N.homSet A A'
  /-- Arity one has a greatest member. -/
  exists_greatest : ∃ A ∈ 𝒲 Unit, ∀ A' ∈ 𝒲 Unit, (1 : Matrix Unit Unit R) ∈ N.homSet A' A

/-- README 12.3: the calculus `𝒲_ℓ` over `S` of a subquotient `𝒲` of `N`, for a map
`lift : S → R` (a lift of a ring map `ℓ : S → R/𝔞`), objects `bot ι` (the least members) and a
real number `m` (the length). Its objects of arity `ι` are the members of `𝒲 ι`; a matrix `t` over
`S` acts as the lifted matrix over `R`; and the value of a member `A` is `(val A − val ⊥_ι)/m`. -/
def subquotientCalculus {R : Type u} [CommRing R] {N : CalculusData.{u, w} R}
    {𝒲 : (ι : Type) → Set (N.Object ι)} (hW : N.IsSubquotient 𝒲) (bot : (ι : Type) → N.Object ι)
    (m : ℝ) {S : Type v} [CommRing S] (lift : S → R) : CalculusData.{v, w} S where
  Object ι := {A : N.Object ι // A ∈ 𝒲 ι}
  homSet A B := {t | t.map lift ∈ N.homSet A.1 B.1}
  relImage t A B := ⟨N.relImage (t.map lift) A.1 B.1, hW.relImage_mem _ A.2 B.2⟩
  relPreimage A t B := ⟨N.relPreimage A.1 (t.map lift) B.1, hW.relPreimage_mem _ A.2 B.2⟩
  value {ι} A := (N.value A.1 - N.value (bot ι)) / m

/-- README 12.3(a): change of scalars gives a strict calculus. Let `N` be a strict calculus over
`R` and `𝒲` a subquotient of `N`, with least members `bot ι` in every arity and greatest member
`top` in arity one, of positive length `m = val top − val (bot 1)`. Let `𝔞` be its annihilator, the
ideal of the scalars `c` with `(c) ∈ hom(top, bot 1)`, `ℓ : S → R/𝔞` a ring map and `lift` a lift
of `ℓ` to `R`. Then the calculus `𝒲_ℓ` over `S`, whose matrices act through `lift` and whose value
is `(val A − val ⊥_ι)/m`, is a strict calculus; no completeness is assumed. -/
theorem IsSubquotient.isStrict_subquotientCalculus {R : Type u} [CommRing R]
    {N : CalculusData.{u, w} R} (hN : N.IsStrict) {𝒲 : (ι : Type) → Set (N.Object ι)}
    (hW : N.IsSubquotient 𝒲) (bot : (ι : Type) → N.Object ι)
    (hbot : ∀ (ι : Type) [Fintype ι] [DecidableEq ι],
      bot ι ∈ 𝒲 ι ∧ ∀ A ∈ 𝒲 ι, (1 : Matrix ι ι R) ∈ N.homSet (bot ι) A)
    (top : N.Object Unit)
    (htop : top ∈ 𝒲 Unit ∧ ∀ A ∈ 𝒲 Unit, (1 : Matrix Unit Unit R) ∈ N.homSet A top)
    (hm : N.value (bot Unit) < N.value top) (𝔞 : Ideal R)
    (h𝔞 : ∀ c : R, c ∈ 𝔞 ↔ Matrix.of (fun (_ _ : Unit) => c) ∈ N.homSet top (bot Unit))
    {S : Type v} [CommRing S] (ℓ : S →+* R ⧸ 𝔞) (lift : S → R)
    (hlift : ∀ s, Ideal.Quotient.mk 𝔞 (lift s) = ℓ s) :
    (subquotientCalculus hW bot (N.value top - N.value (bot Unit)) lift).IsStrict := by
  sorry

/-- README 12.4: complete subquotients are dimension modules. Let `N` be a strict calculus over
`R` and `𝒲` a subquotient of `N`, with least members `bot ι` in every arity and greatest member
`top` in arity one, of positive length `m = val top − val (bot 1)`. Let `𝔞` be its annihilator, the
ideal of the scalars `c` with `(c) ∈ hom(top, bot 1)`, `ℓ : S → R/𝔞` a ring map and `lift` a lift
of `ℓ` to `R`. If every `𝒲 ι` is complete for `d`, then the calculus `𝒲_ℓ` over `S` is a
dimension module. -/
theorem IsSubquotient.isDimensionModule_subquotientCalculus {R : Type u} [CommRing R]
    {N : CalculusData.{u, w} R} (hN : N.IsStrict) {𝒲 : (ι : Type) → Set (N.Object ι)}
    (hW : N.IsSubquotient 𝒲) (bot : (ι : Type) → N.Object ι)
    (hbot : ∀ (ι : Type) [Fintype ι] [DecidableEq ι],
      bot ι ∈ 𝒲 ι ∧ ∀ A ∈ 𝒲 ι, (1 : Matrix ι ι R) ∈ N.homSet (bot ι) A)
    (top : N.Object Unit)
    (htop : top ∈ 𝒲 Unit ∧ ∀ A ∈ 𝒲 Unit, (1 : Matrix Unit Unit R) ∈ N.homSet A top)
    (hm : N.value (bot Unit) < N.value top) (𝔞 : Ideal R)
    (h𝔞 : ∀ c : R, c ∈ 𝔞 ↔ Matrix.of (fun (_ _ : Unit) => c) ∈ N.homSet top (bot Unit))
    {S : Type v} [CommRing S] (ℓ : S →+* R ⧸ 𝔞) (lift : S → R)
    (hlift : ∀ s, Ideal.Quotient.mk 𝔞 (lift s) = ℓ s)
    (hcomplete : ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A : ℕ → N.Object ι),
      (∀ n, A n ∈ 𝒲 ι) → (∀ ε > 0, ∃ n₀, ∀ n ≥ n₀, ∀ k ≥ n₀, N.objDist (A n) (A k) < ε) →
        ∃ B ∈ 𝒲 ι, Tendsto (fun n => N.objDist (A n) B) atTop (𝓝 0)) :
    (subquotientCalculus hW bot (N.value top - N.value (bot Unit)) lift).IsDimensionModule := by
  sorry

end CalculusData

/-! ## Layer 13: Log-volume functions and their realisation -/

/-- RealisationOfMatrixRankFunctionals 1.1: a `κ × ι` matrix `t` is label-increasing from the
labelling `a` of its columns to the labelling `b` of its rows if `t_(k i) ≠ 0` implies
`a i ≤ b k`. Restated with its body. -/
def IsLabelIncreasing {T : Type*} [Preorder T] {R : Type*} [Zero R] {ι κ : Type*} (a : ι → T)
    (b : κ → T) (t : Matrix κ ι R) : Prop :=
  ∀ k i, t k i ≠ 0 → a i ≤ b k

/-- README 13.1: a log-volume function over `R` with labels in the preorder `T` assigns a real
number `vol v a` to every `κ × ι` matrix `v` with a labelling `a : ι → T` of its columns, such
that (V1) `vol (l * v * θ) a′ ≤ vol v a` when `v` and `l * v * θ` are surjective, `l` has as many
rows as columns and `θ` is label-increasing from `a′` to `a`; (V2)
`vol v a + vol v′ a′ ≤ vol [[v, u], [0, v′]] (a, a′)` for surjective `v` and `v′`; and (V3) `vol`
is additive on block-diagonal matrices. -/
structure LogVolumeFunction (R : Type u) [CommRing R] (T : Type v) [Preorder T] where
  /-- The log volume of a labelled matrix. -/
  vol : {ι κ : Type} → Matrix κ ι R → (ι → T) → ℝ
  /-- (V1). -/
  vol_mul_mul_le : ∀ {ι κ ι' κ' : Type} [Fintype ι] [Fintype κ] [Fintype ι'] [Fintype κ']
    (v : Matrix κ ι R) (a : ι → T) (l : Matrix κ' κ R) (θ : Matrix ι ι' R) (a' : ι' → T),
    Fintype.card κ' = Fintype.card κ → IsLabelIncreasing a' a θ →
    Function.Surjective v.mulVec → Function.Surjective (l * v * θ).mulVec →
    vol (l * v * θ) a' ≤ vol v a
  /-- (V2). -/
  add_le_vol_fromBlocks : ∀ {ι κ ι' κ' : Type} [Fintype ι] [Fintype κ] [Fintype ι'] [Fintype κ']
    (v : Matrix κ ι R) (a : ι → T) (v' : Matrix κ' ι' R) (a' : ι' → T) (u : Matrix κ ι' R),
    Function.Surjective v.mulVec → Function.Surjective v'.mulVec →
    vol v a + vol v' a' ≤ vol (Matrix.fromBlocks v u 0 v') (Sum.elim a a')
  /-- (V3). -/
  vol_fromBlocks_zero : ∀ {ι κ ι' κ' : Type} [Fintype ι] [Fintype κ] [Fintype ι'] [Fintype κ']
    (v : Matrix κ ι R) (a : ι → T) (v' : Matrix κ' ι' R) (a' : ι' → T),
    vol (Matrix.fromBlocks v 0 0 v') (Sum.elim a a') = vol v a + vol v' a'

/-- README 13.4 and 13.5, the realisation of a log-volume function, in existence form. Let `T` be
a nonempty preorder and `vol` a log-volume function over `R` with labels in `T`. There are a
strict calculus `C` over `R`, complete in every arity, and subspaces `U a` of arity one,
increasing in `a`, such that every matrix label-increasing from `a` to `b` maps the box
`∏_i U (a i)` into the box `∏_j U (b j)`, and
`val(v(∏_i U (a i)) + ∏_j U (b j)) = vol((v | 1), (a, b))` for every matrix `v` and all labellings
`a` and `b`. Moreover, for every monoid `G` acting on `T` and every `d : G → ℝ` with
`vol(v, g • a) = vol(v, a) + #κ · d g` for every surjective `κ × ι` matrix `v`, a monoid action
`c` of `G` on `C` by exact maps has `c g (U a) = U (g • a)` and shifts values of arity `ι` by
`#ι · d g`. -/
theorem LogVolumeFunction.exists_realisation {R : Type u} [CommRing R] {T : Type v} [Preorder T]
    [Nonempty T] (vol : LogVolumeFunction R T) :
    ∃ (C : CalculusData.{u, max u v 1} R) (U : T → C.Object Unit),
      C.IsStrict ∧ C.IsComplete ∧
      (∀ a a' : T, a ≤ a' → (1 : Matrix Unit Unit R) ∈ C.homSet (U a) (U a')) ∧
      (∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ] (a : ι → T)
        (b : κ → T) (t : Matrix κ ι R) (X : C.Object ι) (Y : C.Object κ),
        IsLabelIncreasing a b t → C.IsBox (U ∘ a) X → C.IsBox (U ∘ b) Y → t ∈ C.homSet X Y) ∧
      (∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
        (v : Matrix κ ι R) (a : ι → T) (b : κ → T) (X : C.Object ι) (Y : C.Object κ),
        C.IsBox (U ∘ a) X → C.IsBox (U ∘ b) Y →
        C.value (C.relImage v X Y) = vol.vol (Matrix.fromCols v 1) (Sum.elim a b)) ∧
      ∀ (G : Type w) [Monoid G] [MulAction G T] (d : G → ℝ),
        (∀ {ι κ : Type} [Fintype ι] [Fintype κ] (g : G) (v : Matrix κ ι R) (a : ι → T),
          Function.Surjective v.mulVec → vol.vol v (g • a) = vol.vol v a + Fintype.card κ * d g) →
        ∃ c : G → (ι : Type) → [Fintype ι] → C.Object ι → C.Object ι,
          (∀ (ι : Type) [Fintype ι] (X : C.Object ι), c 1 ι X = X) ∧
          (∀ (g h : G) (ι : Type) [Fintype ι] (X : C.Object ι), c (g * h) ι X = c g ι (c h ι X)) ∧
          (∀ g, C.IsExactMap C (c g)) ∧ (∀ g a, c g Unit (U a) = U (g • a)) ∧
          ∀ (g : G) (ι : Type) [Fintype ι] (X : C.Object ι),
            C.value (c g ι X) = C.value X + Fintype.card ι * d g := by
  sorry

end TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII
