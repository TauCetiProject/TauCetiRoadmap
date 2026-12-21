module

public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RingTheory.Localization.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Order.Real

/-!
# Dimension modules and definable subspaces: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

The headline theorems stated here:

* the representation theorem (2.4), in existence form:
  `CalculusData.IsStrict.exists_isRepresentation`;
* the codimension count (4.3), for the points of every representation:
  `CalculusData.IsStrict.relValue_le_sum_of_wellFounded`;
* dimension modules and finite-mass systems of mass one (6.2(a) and 6.2(b)):
  `CalculusData.IsDimensionModule.exists_isFiniteMassSystem` and
  `IsFiniteMassSystem.isDimensionModule_systemCalculus`;
* clearing denominators (8.5):
  `CalculusData.IsStrict.exists_isFormulaValue_of_isDefinableSubspace`.

One headline theorem is not statable at the pins: the comparison 6.2(c), from a finite-mass
system through the module of points of its calculus of README 5.3 with the value rank. Its
statement speaks of the module of points of README 2.3 (compatible families over the chains of the
calculus, modulo the null ones), which neither Mathlib nor Tau Ceti has at the pins and which is a
construction of the roadmap, not a simple definition; it is not stated here.

Conventions of the formal statements:

* The data of a calculus (`CalculusData`) and its axioms (`CalculusData.IsSubmoduleCalculus`) are
  separate, so that the calculus of a submodule system (README 5.3) is a definition with a real
  body (`systemCalculus`) and its axioms are a theorem. The objects are indexed by every
  `ι : Type`, and the axioms speak only of finite `ι`, as the submodule systems of
  ContinuousRankLatticesAndFiltrations do. hom(A, B) is a set of matrices, which the axioms make a
  submodule.
* The module of points (README 2.3) is a construction, not a definition of this file. The
  representation theorem and 6.2(a) are stated in existence form, and the codimension count for
  the points of every representation, as README 4.3 states it.
* Completeness is stated for sequences: every Cauchy sequence for the distance d converges for d.
  Arity one is `Unit`.
* The definitions of ContinuousRankLatticesAndFiltrations that the statements use are restated
  with identical bodies: `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and
  `IsFiniteMassSystem`.
-/

@[expose] public section

noncomputable section

open Filter Topology
open scoped ENNReal

universe u v w

namespace TauCetiRoadmap.DimensionModulesAndDefinableSubspaces

/-! ## Layer 1: Submodule calculi -/

/-- README Conventions: a `κ × ι` matrix `t` over `R` acts on `W^ι` by
`(t · x)_k = Σ_i t_(k i) • x_i`. The body is that of ContinuousRankLatticesAndFiltrations. -/
def matrixAct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    [Fintype ι] (t : Matrix κ ι R) : (ι → W) →ₗ[R] (κ → W) :=
  LinearMap.pi fun k => ∑ i, t k i • LinearMap.proj i

/-- README 1.1: the data of a submodule calculus over `R`. For every arity `ι` a type `Object ι` of
objects; for objects `A` of arity `ι` and `B` of arity `κ`, a set `homSet A B` of `κ × ι`
matrices, read as the matrices that map `A` into `B`; the relative image `relImage t A B`, written
`tA + B`, and the relative preimage `relPreimage A t B`, written `A ∩ t⁻¹B`; and a real value
`value A` of every object. The axioms are `CalculusData.IsSubmoduleCalculus`. -/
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

/-- README 1.1: the axioms (P0)–(P6) of a submodule calculus, for finite arities, with hom(A, B) a
submodule of the matrices. -/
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

/-- README 1.2: the pseudometric `d(A, A′) = 2·val(A + A′) − val A − val A′`, where
`A + A′ = 1A + A′`. -/
def objDist {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (A A' : C.Object ι) : ℝ :=
  2 * C.value (C.relImage 1 A A') - C.value A - C.value A'

/-- README 1.2: a calculus is complete if, in every arity, every Cauchy sequence for `d`
converges for `d`. -/
def IsComplete {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop :=
  ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A : ℕ → C.Object ι),
    (∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ m ≥ N, C.objDist (A n) (A m) < ε) →
      ∃ B, Tendsto (fun n => C.objDist (A n) B) atTop (𝓝 0)

/-! ## Layer 2: Strict calculi and the module of points -/

/-- README 2.1: a strict calculus is a submodule calculus in which `1 ∈ hom(A, A′)` and
`val A′ ≤ val A` force `A = A′`. -/
structure IsStrict {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop
    extends C.IsSubmoduleCalculus where
  /-- Strictness. -/
  eq_of_one_mem_homSet : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] {A A' : C.Object ι},
    (1 : Matrix ι ι R) ∈ C.homSet A A' → C.value A' ≤ C.value A → A = A'

/-- README 2.4: a representation of a calculus on an `R`-module `W` is a family of maps `pts`
from the objects of each finite arity `ι` to the submodules of `W^ι` that is injective, under
which `t ∈ hom(A, B)` exactly when `t` maps the points of `A` into those of `B`, and which takes
`A ∩ t⁻¹B` to `pts A ∩ t⁻¹(pts B)` and `tA + B` to `t(pts A) + pts B`. -/
structure IsRepresentation {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {W : Type v}
    [AddCommGroup W] [Module R W] (pts : (ι : Type) → C.Object ι → Submodule R (ι → W)) :
    Prop where
  /-- 2.4(c): points determine the object. -/
  injective : ∀ (ι : Type) [Fintype ι], Function.Injective (pts ι)
  /-- 2.4(b): the hom criterion. -/
  mem_homSet_iff : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι R) (A : C.Object ι)
    (B : C.Object κ), t ∈ C.homSet A B ↔ (pts ι A).map (matrixAct t) ≤ pts κ B
  /-- 2.4(d): relative preimages. -/
  relPreimage_eq : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : C.Object ι) (t : Matrix κ ι R)
    (B : C.Object κ), pts ι (C.relPreimage A t B) = pts ι A ⊓ (pts κ B).comap (matrixAct t)
  /-- 2.4(e): relative images. -/
  relImage_eq : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι R) (A : C.Object ι)
    (B : C.Object κ), pts κ (C.relImage t A B) = (pts ι A).map (matrixAct t) ⊔ pts κ B

/-- README 2.4, the representation theorem in existence form: every strict calculus has a
representation on some `R`-module (its module of points, README 2.3). -/
theorem IsStrict.exists_isRepresentation {R : Type u} [CommRing R] {C : CalculusData.{u, w} R}
    (hC : C.IsStrict) :
    ∃ (W : Type (max u w 1)) (_ : AddCommGroup W) (_ : Module R W)
      (pts : (ι : Type) → C.Object ι → Submodule R (ι → W)), C.IsRepresentation pts := by
  sorry

/-! ## Layer 3: Subspaces and the rules of calculation -/

/-- README 3.2: `P` is the box `∏_i U i` of subspaces `U i` of arity one: the inclusion of each
coordinate maps `U i` into `P`, and the projection to each coordinate maps `P` into `U i`. -/
def IsBox {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (U : ι → C.Object Unit) (P : C.Object ι) : Prop :=
  ∀ i, (Matrix.of fun (i' : ι) (_ : Unit) => if i' = i then (1 : R) else 0) ∈ C.homSet (U i) P ∧
    (Matrix.of fun (_ : Unit) (i' : ι) => if i' = i then (1 : R) else 0) ∈ C.homSet P (U i)

/-- README 3.4: `A` is the least object of its arity: `1 ∈ hom(A, A′)` for every `A′`. -/
def IsLeastObject {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (A : C.Object ι) : Prop :=
  ∀ A' : C.Object ι, (1 : Matrix ι ι R) ∈ C.homSet A A'

/-- README 3.4: `A` is the greatest object of its arity: `1 ∈ hom(A′, A)` for every `A′`. -/
def IsGreatestObject {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type}
    [Fintype ι] [DecidableEq ι] (A : C.Object ι) : Prop :=
  ∀ A' : C.Object ι, (1 : Matrix ι ι R) ∈ C.homSet A' A

/-! ## Layer 4: Relative values and codimension counts -/

/-- README Conventions: the relative value `rel(A, B) = val A − val(A ⊓ B)`, with
`A ⊓ B = A ∩ 1⁻¹B`. -/
def relValue {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (A B : C.Object ι) : ℝ :=
  C.value A - C.value (C.relPreimage A 1 B)

/-- README 4.3, the codimension count. In a strict calculus with a representation `pts`, let `X`
and `Y` be objects of arity `ι`, `s` a finite set of indices with a well-founded relation `r`,
and for `j ∈ s` let `t j` be a `μ j × ι` matrix and `B j`, `D j` objects of arity `μ j` (the `C_j`
of the README). If every point `x` of `X` with `t k x ∈ B k` for all `k ∈ s` with `r k j` has
`t j x ∈ D j`, and every point `x` of `X` with `t j x ∈ B j` for all `j ∈ s` is a point of `Y`, then
`rel(X, Y) ≤ Σ_(j ∈ s) rel(D j, B j)`. -/
theorem IsStrict.relValue_le_sum_of_wellFounded {R : Type u} [CommRing R]
    {C : CalculusData.{u, w} R} (hC : C.IsStrict) {W : Type v} [AddCommGroup W] [Module R W]
    {pts : (ι : Type) → C.Object ι → Submodule R (ι → W)} (hpts : C.IsRepresentation pts)
    {ι : Type} [Fintype ι] [DecidableEq ι] {J : Type*} {μ : J → Type} [∀ j, Fintype (μ j)]
    [∀ j, DecidableEq (μ j)] (X Y : C.Object ι) (s : Finset J) {r : J → J → Prop}
    (hr : WellFounded r) (t : (j : J) → Matrix (μ j) ι R) (B D : (j : J) → C.Object (μ j))
    (hstep : ∀ x ∈ pts ι X, ∀ j ∈ s, (∀ k ∈ s, r k j → matrixAct (t k) x ∈ pts (μ k) (B k)) →
      matrixAct (t j) x ∈ pts (μ j) (D j))
    (hlast : ∀ x ∈ pts ι X, (∀ j ∈ s, matrixAct (t j) x ∈ pts (μ j) (B j)) → x ∈ pts ι Y) :
    C.relValue X Y ≤ ∑ j ∈ s, C.relValue (D j) (B j) := by
  sorry

end CalculusData

/-! ## Layer 5: Strict calculi with least and greatest subspaces as measured systems -/

/-- README 9.1 of ContinuousRankLatticesAndFiltrations: a family `D ι` of submodules of `W^ι`, one
for each finite type `ι`, is a submodule system if it contains `0` and is closed under
intersections, sums, and images and preimages under matrices over `R`. The body is that of
ContinuousRankLatticesAndFiltrations. -/
structure IsSubmoduleSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Prop where
  zero_mem : ∀ (ι : Type) [Finite ι], ⊥ ∈ D ι
  inf_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊓ B ∈ D ι
  sup_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊔ B ∈ D ι
  image_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → A.map (matrixAct t) ∈ D κ
  preimage_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → B.comap (matrixAct t) ∈ D ι

/-- README 10.1 of ContinuousRankLatticesAndFiltrations: a relative size `rel` on a submodule
system `D`, with values in `[0, ∞]`, makes it a measured system if `rel(A, B) = 0` for `A ⊆ B`,
`rel(A, A ∩ B) = rel(A, B)`, `rel(A, C) = rel(A, B) + rel(B, C)` for `C ⊆ B ⊆ A`, and
`rel(tA + E, E) = rel(A, t⁻¹E)` for every matrix `t`. The body is that of
ContinuousRankLatticesAndFiltrations. -/
structure IsMeasuredSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsSubmoduleSystem D where
  rel_of_le : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ≤ B → rel ι A B = 0
  rel_inf_right : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A (A ⊓ B) = rel ι A B
  rel_chain : ∀ {ι : Type} [Finite ι] {A B C}, A ∈ D ι → B ∈ D ι → C ∈ D ι → C ≤ B → B ≤ A →
    rel ι A C = rel ι A B + rel ι B C
  rel_image_sup : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A E}, A ∈ D ι →
    E ∈ D κ → rel κ (A.map (matrixAct t) ⊔ E) E = rel ι A (E.comap (matrixAct t))

/-- README 10.1 of ContinuousRankLatticesAndFiltrations: a finite-mass system is a measured system
that is complete (increasing sequences of bounded relative size have a distinguished upper limit,
and dually), strict (`rel(A, B) = 0` forces `A ⊆ B`), and of finite mass (`rel(W, 0) < ∞` in one
coordinate). The body is that of ContinuousRankLatticesAndFiltrations. -/
structure IsFiniteMassSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsMeasuredSystem D rel where
  complete_up : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Monotone A → (⨆ n, rel ι (A n) (A 0)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι (A n) B = 0) ∧ Tendsto (fun n => rel ι B (A n)) atTop (𝓝 0)
  complete_down : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Antitone A → (⨆ n, rel ι (A 0) (A n)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι B (A n) = 0) ∧ Tendsto (fun n => rel ι (A n) B) atTop (𝓝 0)
  strict : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A B = 0 → A ≤ B
  mass_lt_top : rel Unit ⊤ ⊥ < ∞

/-- README 5.3: the calculus of a submodule system `D` with a size function. Its objects of arity
`ι` are the distinguished subspaces of `W^ι`, hom(A, B) is the set of matrices mapping `A` into
`B`, the two operations are `tA + B` and `A ∩ t⁻¹B` of submodules, and the value is `size`. -/
def systemCalculus {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))} (hD : IsSubmoduleSystem D)
    (size : (ι : Type) → Submodule R (ι → W) → ℝ) : CalculusData.{u, v} R where
  Object ι := {A : Submodule R (ι → W) // A ∈ D ι}
  homSet A B := {t | A.1.map (matrixAct t) ≤ B.1}
  relImage t A B := ⟨A.1.map (matrixAct t) ⊔ B.1, hD.sup_closed (hD.image_mem t A.2) B.2⟩
  relPreimage A t B := ⟨A.1 ⊓ B.1.comap (matrixAct t), hD.inf_closed A.2 (hD.preimage_mem t B.2)⟩
  value {ι} A := size ι A.1

/-! ## Layer 6: Dimension modules -/

namespace CalculusData

/-- README 6.1: a dimension module is a strict calculus with a least subspace of value `0` and a
greatest subspace of value `#ι` in every arity `ι` ((R1), (R3), (R4)), complete for `d` ((R2)). -/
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

end CalculusData

/-- README 6.2(a), in existence form: a dimension module has a representation on some `R`-module
`W` (its module of points) whose families of points form a finite-mass system of mass one, with
relative size `rel(A, B) = val A − val(A ⊓ B)` and rank the dimension. -/
theorem CalculusData.IsDimensionModule.exists_isFiniteMassSystem {R : Type u} [CommRing R]
    {C : CalculusData.{u, w} R} (hC : C.IsDimensionModule) :
    ∃ (W : Type (max u w 1)) (_ : AddCommGroup W) (_ : Module R W)
      (pts : (ι : Type) → C.Object ι → Submodule R (ι → W)), C.IsRepresentation pts ∧
      ∃ rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞,
        IsFiniteMassSystem (fun ι => Set.range (pts ι)) rel ∧ rel Unit ⊤ ⊥ = 1 ∧
        ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A B : C.Object ι),
          rel ι (pts ι A) (pts ι B) = ENNReal.ofReal (C.relValue A B) ∧
            rel ι (pts ι A) ⊥ = ENNReal.ofReal (C.value A) := by
  sorry

/-- README 6.2(b): a finite-mass system `(D, rel)` of positive mass `m`, with the value
`rank/m`, where `rank(A) = rel(A, 0)`, is a dimension module whose subspaces of arity `ι` are the
distinguished subspaces `D ι`. -/
theorem IsFiniteMassSystem.isDimensionModule_systemCalculus {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) (hm : rel Unit ⊤ ⊥ ≠ 0) :
    (systemCalculus hM.toIsSubmoduleSystem
      fun ι A => (rel ι A ⊥).toReal / (rel Unit ⊤ ⊥).toReal).IsDimensionModule := by
  sorry

/-! ## Layer 8: Labelled formulas and definable subspaces -/

/-- README 8.1: a labelled formula over `O` with labels in `T` and free variables `ι`: finite types
of variables and of equations, a label of each variable, an equation matrix `k` and an output
matrix `p`, such that the stacked matrix `[k; p]` is surjective. -/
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

/-- README 8.2: `A` is the value of the labelled formula `w` over `O` at the family `U` of
subspaces of arity one, along the ring map `σ : O → R`: `A = σ(p)((∏_v U_(λ v)) ∩ ker σ(k))`, the
image and the kernel being taken against least subspaces (README 3.4). -/
def IsFormulaValue {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {O : Type*}
    [CommRing O] (σ : O →+* R) {T : Type*} {ι : Type} [Fintype ι] [DecidableEq ι]
    (w : LabelledFormula O T ι) (U : T → C.Object Unit) (A : C.Object ι) : Prop :=
  ∃ (X : C.Object w.Var) (Z : C.Object w.Equation) (Z' : C.Object ι),
    C.IsBox (U ∘ w.labelling) X ∧ C.IsLeastObject Z ∧ C.IsLeastObject Z' ∧
      A = C.relImage (w.output.map σ) (C.relPreimage X (w.equations.map σ) Z) Z'

/-- README 8.3: the subspaces definable from a set `𝒰` of subspaces of arity one form the least
family that contains `𝒰`, the least and the greatest subspace of every arity, and the relative
images and relative preimages of its members along every matrix over `R`. -/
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

/-- README 8.5, clearing denominators. Let `R` be the localisation of `O` at a submonoid `M`, `C`
a strict calculus over `R`, and `U` a family of subspaces of arity one, indexed by `T`, among which
are the least and the greatest subspace of arity one and every member of `𝒰`. Then every subspace
definable from `𝒰` is the value at `U` of a labelled formula over `O`, along `O → R`. -/
theorem IsStrict.exists_isFormulaValue_of_isDefinableSubspace {R : Type u} [CommRing R]
    {O : Type*} [CommRing O] [Algebra O R] (M : Submonoid O) [IsLocalization M R]
    {C : CalculusData.{u, w} R} (hC : C.IsStrict) {T : Type*} (U : T → C.Object Unit)
    {𝒰 : Set (C.Object Unit)} (h𝒰 : 𝒰 ⊆ Set.range U) (hbot : ∃ a, C.IsLeastObject (U a))
    (htop : ∃ a, C.IsGreatestObject (U a)) {ι : Type} [Fintype ι] [DecidableEq ι]
    {A : C.Object ι} (hA : C.IsDefinableSubspace 𝒰 ι A) :
    ∃ w : LabelledFormula O T ι, C.IsFormulaValue (algebraMap O R) w U A := by
  sorry

end CalculusData

end TauCetiRoadmap.DimensionModulesAndDefinableSubspaces

