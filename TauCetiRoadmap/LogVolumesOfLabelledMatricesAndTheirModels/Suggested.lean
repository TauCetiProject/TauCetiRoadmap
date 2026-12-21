module

public import Mathlib.Analysis.Convex.Function
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Independence.Basic
public import Mathlib.Probability.ProductMeasure
public import Mathlib.Probability.UniformOn
public import Mathlib.RingTheory.DedekindDomain.AdicValuation.Valuation
public import Mathlib.RingTheory.Ideal.Norm.AbsNorm
public import TauCeti.RingTheory.Valuation.Discrete.Order

/-!
# Log volumes of labelled matrices and their models: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

The headline theorems of the README's Summary stated here:

* counting and measure (2.6): `Alphabet.isCountingUniform_iff` and, for independence,
  `Alphabet.IsCountingIndependent.indepFun` and `Alphabet.isCountingIndependent_iff_indepFun`;
* the product inequality in the weights and orders at the primes, with its bound by the house
  (5.4(b)): `sum_primeWeight_mul_primeOrder_le`. Its first inequality and its equality are the
  product inequality and the product formula of ArithmeticTensorPrices 2.1, read through the
  dictionary 5.4(a) between the weights and orders at the primes and the weighted absolute values
  of the places; the bound by the house is this roadmap's;
* raising the shifts (6.2(b)): `ConvexLogVolumeFunction.vol_addShift`;
* the realisation of a convex log volume by its lattices (8.1) with the action of shifts and
  symmetries by exact maps (8.3), in existence form: `ConvexLogVolumeFunction.exists_realisation`.
  This is the realisation of a log-volume function of DimensionModulesAndDefinableSubspacesPartII
  (13.4 and 13.5) for the labels of 4.1 and the monoid `ℝ × S`; its hypothesis is 3.4(b), 6.2(b)
  and (C2).

Further results the roadmap is built to reach, stated here:

* fresh independent copies by a renaming (2.3(b)):
  `Alphabet.exists_isRenamingOn_isCountingIndependent`;
* uniform variables with values in an abelian group (2.4(b)):
  `Alphabet.exists_isCountingUniform_quotient`;
* rotations of coefficient paths (3.3(c)): `Alphabet.Splitting.rotatePath_coeffPath`.

Not statable at the pins: the uniqueness clause of 8.3. It asks that the action move the image of
every labelled formula in the completed calculus of `f` to the image of the relabelled formula.
These images come from the calculus of formulas of a log-volume function and its completion
(DimensionModulesAndDefinableSubspacesPartII 13.3 and 13.4), a construction that the pins lack.
They are not the values of formulas taken against least subspaces
(DimensionModulesAndDefinableSubspaces 8.2), which the completed calculus of a convex log volume
does not have: the values of its subspaces `U(zero, β)` are the unbounded `β`. So the realisation
and the action are stated in existence form, without the uniqueness clause.

Conventions of the formal statements:

* The definitions of EntropyProfilesAndGaussianModels that the statements use are restated with
  identical bodies in this roadmap's namespace (`Alphabet`, `Alphabet.Space`, `Alphabet.Block`,
  `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation`, `Alphabet.pathSum`), and
  the transport and copies of paths of its README (2.1, 4.2, 4.7) are written out as
  `Alphabet.pathTransport` and `Alphabet.copyPath`.
* So are the definitions of DimensionModulesAndDefinableSubspaces and
  DimensionModulesAndDefinableSubspacesPartII (`CalculusData`, `CalculusData.IsSubmoduleCalculus`,
  `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsBox`,
  `CalculusData.IsExactMap`, `LogVolumeFunction`) and `IsLabelIncreasing` of
  RealisationOfMatrixRankFunctionals.
* The symmetries act on all paths; on coefficient paths they are the symmetries of the README. A
  symmetry `φ` moves labels through the relation "`p′` has the path `φ` of the path of `p` and the
  same shift", so that no statement needs a symmetry to map coefficient paths to coefficient paths
  as part of a definition.
* The monoid `ℝ × S` of 8.3, with `ℝ` under addition, is `Multiplicative ℝ × S`.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology NumberField

universe u v w

namespace TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModels

/-! ## Definitions of the supplier roadmaps -/

/-- EntropyProfilesAndGaussianModels 1.1: a coordinate alphabet: a type of coordinates with an
alphabet `Fin (card n)` of at least two letters at each coordinate `n`. Restated with its body. -/
structure Alphabet where
  /-- The coordinates. -/
  Coord : Type u
  /-- The number of letters at each coordinate. -/
  card : Coord → ℕ
  two_le_card : ∀ n, 2 ≤ card n

namespace Alphabet

/-- EntropyProfilesAndGaussianModels 1.1: every coordinate has the letter `0`. Restated with its
body. -/
instance (A : Alphabet.{u}) (n : A.Coord) : NeZero (A.card n) :=
  ⟨by have := A.two_le_card n; omega⟩

/-- EntropyProfilesAndGaussianModels 1.1: the sample space `Ω = ∏_n Fin (card n)`. Restated with
its body. -/
abbrev Space (A : Alphabet.{u}) : Type u :=
  (n : A.Coord) → Fin (A.card n)

/-- EntropyProfilesAndGaussianModels 1.1: the finite product `Ω_I = ∏_(n ∈ I) Fin (card n)`.
Restated with its body. -/
abbrev Block (A : Alphabet.{u}) (I : Finset A.Coord) : Type u :=
  (n : I) → Fin (A.card n)

/-- EntropyProfilesAndGaussianModels 2.1: a renaming on `I`: a permutation of `Ω` that fixes the
coordinates off `I` and maps points that agree on `I` to points that agree on `I`. Restated with
its body. -/
def IsRenamingOn (A : Alphabet.{u}) (I : Finset A.Coord) (g : Equiv.Perm A.Space) : Prop :=
  (∀ ω n, n ∉ I → g ω n = ω n) ∧ ∀ ω ω', (∀ n ∈ I, ω n = ω' n) → ∀ n ∈ I, g ω n = g ω' n

/-- EntropyProfilesAndGaussianModels 4.2: the path `zero`, equal to `⊥` for `t ≤ 0` and to `⊤`
for `t > 0`. Restated with its body. -/
def zeroPath (A : Alphabet.{u}) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⊥ else ⊤

/-- EntropyProfilesAndGaussianModels 4.2: the dilation `D_ξ x : t ↦ x_(t/ξ)`. Restated with its
body. -/
def pathDilation (A : Alphabet.{u}) (ξ : ℝ) (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => x (t / ξ)

/-- EntropyProfilesAndGaussianModels 4.2: the sum of two paths: their join at times `t ≤ 0` and
their meet at times `t > 0`. Restated with its body. -/
def pathSum (A : Alphabet.{u}) (x x' : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then x t ⊔ x' t else x t ⊓ x' t

/-- EntropyProfilesAndGaussianModels 2.1 and 4.2: the transport `g·x` of a path by a permutation
`g` of `Ω`, levelwise `g·Y = Setoid.comap g⁻¹ Y`, so that `ω ~ ω′` in `g·Y` iff `g⁻¹ω ~ g⁻¹ω′` in
`Y`. -/
def pathTransport (A : Alphabet.{u}) (g : Equiv.Perm A.Space) (x : ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => (x t).comap g.symm

/-- EntropyProfilesAndGaussianModels 4.7: the copy `C_e x` of a path along a size-preserving map
`e` of the coordinates. At `t > 0` it is the preimage of `x_t` under `ω ↦ ω ∘ e` (read through
`Fin (card (e n)) = Fin (card n)`); at `t ≤ 0` that preimage met with "agree outside the range of
`e`". -/
def copyPath (A : Alphabet.{u}) (e : A.Coord → A.Coord) (he : ∀ n, A.card (e n) = A.card n)
    (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t =>
    if t ≤ 0 then
      (x t).comap (fun ω n => Fin.cast (he n) (ω (e n))) ⊓
        Setoid.ker fun (ω : A.Space) (n : {n // n ∉ Set.range e}) => ω n
    else (x t).comap fun ω n => Fin.cast (he n) (ω (e n))

end Alphabet

/-- RealisationOfMatrixRankFunctionals 1.1: a `κ × ι` matrix `t` is label-increasing from the
labelling `a` of its columns to the labelling `b` of its rows if `t_(k i) ≠ 0` implies
`a i ≤ b k`. Restated with its body. -/
def IsLabelIncreasing {T : Type*} [Preorder T] {R : Type*} [Zero R] {ι κ : Type*} (a : ι → T)
    (b : κ → T) (t : Matrix κ ι R) : Prop :=
  ∀ k i, t k i ≠ 0 → a i ≤ b k

/-- DimensionModulesAndDefinableSubspacesPartII 13.1: a log-volume function over `R` with labels in
the preorder `T`, with the laws (V1)–(V3). Restated with its body. -/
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

/-- DimensionModulesAndDefinableSubspaces 3.2: `P` is the box `∏_i U i` of subspaces `U i` of
arity one: the inclusion of each coordinate maps `U i` into `P`, and the projection to each
coordinate maps `P` into `U i`. Restated with its body. -/
def IsBox {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (U : ι → C.Object Unit) (P : C.Object ι) : Prop :=
  ∀ i, (Matrix.of fun (i' : ι) (_ : Unit) => if i' = i then (1 : R) else 0) ∈ C.homSet (U i) P ∧
    (Matrix.of fun (_ : Unit) (i' : ι) => if i' = i then (1 : R) else 0) ∈ C.homSet P (U i)

/-- DimensionModulesAndDefinableSubspaces 7.3: an exact map between calculi over the same ring
keeps differences of values in each arity and commutes with every relative preimage. Restated with
its body from DimensionModulesAndDefinableSubspacesPartII. -/
def IsExactMap {R : Type u} [CommRing R] (M : CalculusData.{u, w} R)
    (N : CalculusData.{u, w'} R) (φ : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι) :
    Prop :=
  (∀ {ι : Type} [Fintype ι] (A B : M.Object ι),
    N.value (φ ι A) - N.value (φ ι B) = M.value A - M.value B) ∧
  ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : M.Object ι) (t : Matrix κ ι R) (B : M.Object κ),
    φ ι (M.relPreimage A t B) = N.relPreimage (φ ι A) t (φ κ B)

end CalculusData

/-! ## Layer 1: Balanced maps, variables and splittings of the sample space -/

/-- README 1.1: a map `f : α → β` is balanced if for some type `γ` and some map `r : α → γ` the map
`a ↦ (f a, r a)` is a bijection `α → β × γ`. -/
def IsEquifibred {α : Type u} {β : Type v} (f : α → β) : Prop :=
  ∃ (γ : Type u) (r : α → γ), Function.Bijective fun a => (f a, r a)

namespace Alphabet

/-- README 1.2: a variable `X : Ω → α` depends on finitely many coordinates if it is a function of
the restriction `ω ↦ ω|_I` to a finite set `I` of coordinates. -/
def DependsOnFinitelyMany (A : Alphabet.{u}) {α : Type v} (X : A.Space → α) : Prop :=
  ∃ (I : Finset A.Coord) (h : A.Block I → α), X = h ∘ fun ω (n : I) => ω n

/-- README, Conventions: an alphabet has infinite size classes if every size that occurs occurs at
infinitely many coordinates. -/
def HasInfiniteSizeClasses (A : Alphabet.{u}) : Prop :=
  ∀ n : A.Coord, {m | A.card m = A.card n}.Infinite

/-- README 1.3: a splitting of the alphabet: two size-preserving injections `τ_0, τ_1` of the
coordinates whose images are disjoint and cover the coordinates. -/
structure Splitting (A : Alphabet.{u}) where
  /-- The injections `τ_0` and `τ_1`. -/
  half : Fin 2 → A.Coord → A.Coord
  card_half : ∀ a n, A.card (half a n) = A.card n
  injective_half : ∀ a, Function.Injective (half a)
  half_zero_ne_half_one : ∀ n m, half 0 n ≠ half 1 m
  exists_half_eq : ∀ n, ∃ a m, half a m = n

/-! ## Layer 2: Uniform and independent variables by counting -/

/-- README 2.1: a variable `E : Ω → α` is uniform if `E = π ∘ (·)|_I` for a finite set `I` of
coordinates and a balanced map `π : Ω_I → α`. -/
def IsCountingUniform (A : Alphabet.{u}) {α : Type v} (E : A.Space → α) : Prop :=
  ∃ (I : Finset A.Coord) (π : A.Block I → α), IsEquifibred π ∧ E = π ∘ fun ω (n : I) => ω n

/-- README 2.2: variables `Z` and `Z′` are independent if `Z = f ∘ E` and `Z′ = f′ ∘ E′` for
variables `E`, `E′` whose pair `(E, E′)` is uniform. -/
def IsCountingIndependent (A : Alphabet.{u}) {α : Type v} {β : Type w} (Z : A.Space → α)
    (Z' : A.Space → β) : Prop :=
  ∃ (γ δ : Type u) (E : A.Space → γ) (E' : A.Space → δ) (f : γ → α) (f' : δ → β),
    A.IsCountingUniform (fun ω => (E ω, E' ω)) ∧ Z = f ∘ E ∧ Z' = f' ∘ E'

/-- README 2.3(b): on an alphabet with infinite size classes, every variable `Z` that depends on
finitely many coordinates has a renaming `g` with `g·Z = Z ∘ g⁻¹` independent of `Z` and
`g·(g·Z) = Z`. -/
theorem exists_isRenamingOn_isCountingIndependent (A : Alphabet.{u})
    (hA : A.HasInfiniteSizeClasses) {α : Type v} {Z : A.Space → α}
    (hZ : A.DependsOnFinitelyMany Z) :
    ∃ (g : Equiv.Perm A.Space) (I : Finset A.Coord), A.IsRenamingOn I g ∧
      A.IsCountingIndependent (Z ∘ g.symm) Z ∧ Z ∘ g.symm ∘ g.symm = Z := by
  sorry

/-- README 2.4(b): let `Λ`, `Λ′` be subgroups of an abelian group `G` and `Z : Ω → G` a variable
with `Z mod (Λ ∩ Λ′)` uniform. Then some variable `U` has `(U, Z mod Λ′)` uniform, and
`(Z mod (Λ + Λ′), U)` has the level sets of `Z mod Λ`. -/
theorem exists_isCountingUniform_quotient (A : Alphabet.{u}) {G : Type v} [AddCommGroup G]
    (Λ Λ' : AddSubgroup G) (Z : A.Space → G)
    (hZ : A.IsCountingUniform fun ω => (Z ω : G ⧸ (Λ ⊓ Λ'))) :
    ∃ (υ : Type v) (U : A.Space → υ),
      A.IsCountingUniform (fun ω => (U ω, (Z ω : G ⧸ Λ'))) ∧
      Setoid.ker (fun ω => ((Z ω : G ⧸ (Λ ⊔ Λ')), U ω)) = Setoid.ker fun ω => (Z ω : G ⧸ Λ) := by
  sorry

/-- README 2.6: the product `μ` of the uniform laws of the letters of each coordinate, a
probability measure on `Ω`. -/
def productLaw (A : Alphabet.{u}) : Measure A.Space :=
  Measure.infinitePi fun n => uniformOn (Set.univ : Set (Fin (A.card n)))

/-- README 2.6(a): a variable `E : Ω → α`, with `α` discrete, is uniform if and only if `α` is
finite, `E` depends on finitely many coordinates, and the law of `E` under `μ` is the uniform law
of `α`. The conjunct `Finite α` follows from the other two: a variable that depends on finitely
many coordinates is measurable, so its law is a probability measure, while `uniformOn Set.univ` is
the zero measure on an infinite discrete type. -/
theorem isCountingUniform_iff (A : Alphabet.{u}) {α : Type v} [MeasurableSpace α]
    [DiscreteMeasurableSpace α] (E : A.Space → α) :
    A.IsCountingUniform E ↔
      Finite α ∧ A.DependsOnFinitelyMany E ∧ A.productLaw.map E = uniformOn Set.univ := by
  sorry

/-- README 2.6(b), forward: independent variables, with discrete values, depend on finitely many
coordinates and are independent under `μ`. -/
theorem IsCountingIndependent.indepFun {A : Alphabet.{u}} {α : Type v} {β : Type w}
    [MeasurableSpace α] [DiscreteMeasurableSpace α] [MeasurableSpace β]
    [DiscreteMeasurableSpace β] {Z : A.Space → α} {Z' : A.Space → β}
    (h : A.IsCountingIndependent Z Z') :
    A.DependsOnFinitelyMany Z ∧ A.DependsOnFinitelyMany Z' ∧ IndepFun Z Z' A.productLaw := by
  sorry

/-- README 2.6(b): on an alphabet with infinite size classes, variables with discrete values are
independent if and only if they depend on finitely many coordinates and are independent under
`μ`. -/
theorem isCountingIndependent_iff_indepFun (A : Alphabet.{u}) (hA : A.HasInfiniteSizeClasses)
    {α : Type v} {β : Type w} [MeasurableSpace α] [DiscreteMeasurableSpace α]
    [MeasurableSpace β] [DiscreteMeasurableSpace β] (Z : A.Space → α) (Z' : A.Space → β) :
    A.IsCountingIndependent Z Z' ↔
      A.DependsOnFinitelyMany Z ∧ A.DependsOnFinitelyMany Z' ∧ IndepFun Z Z' A.productLaw := by
  sorry

/-! ## Layer 3: Coefficient paths, rotations and symmetries -/

/-- README 3.1: the coefficient path `x_ξ` of finitely supported coefficients `ξ`: its level at
`t` relates `ω` and `ω′` when `ω n = ω′ n` for every coordinate `n` with `t ≤ ξ n`. -/
def coeffPath (A : Alphabet.{u}) (ξ : A.Coord →₀ ℝ) : ℝ → Setoid A.Space :=
  fun t => Setoid.ker fun (ω : A.Space) (n : {n // t ≤ ξ n}) => ω n

/-- README 3.1: a path is a coefficient path if it is the transport `g·x_ξ` of the coefficient
path of some `ξ` by a renaming `g`. -/
def IsCoeffPath (A : Alphabet.{u}) (x : ℝ → Setoid A.Space) : Prop :=
  ∃ (g : Equiv.Perm A.Space) (I : Finset A.Coord) (ξ : A.Coord →₀ ℝ),
    A.IsRenamingOn I g ∧ x = A.pathTransport g (A.coeffPath ξ)

/-- README 3.1: the dilation `c·x` of a path by a real `c ≥ 0`: `D_c x` for `c > 0` and `zero`
for `c = 0`. -/
def pathScale (A : Alphabet.{u}) (c : ℝ) (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  if c = 0 then A.zeroPath else A.pathDilation c x

/-- README 3.2: the variance `var(ξ) = Σ_n ξ_n² · log (card n)`. -/
def coeffVariance (A : Alphabet.{u}) (ξ : A.Coord →₀ ℝ) : ℝ :=
  ξ.sum fun n a => a ^ 2 * Real.log (A.card n)

end Alphabet

/-- README 3.3: a unit pair `c = (c_0, c_1)`: `c_0, c_1 ≥ 0` and `c_0² + c_1² = 1`. -/
def IsUnitPair (c : ℝ × ℝ) : Prop :=
  0 ≤ c.1 ∧ 0 ≤ c.2 ∧ c.1 ^ 2 + c.2 ^ 2 = 1

namespace Alphabet.Splitting

variable {A : Alphabet.{u}}

/-- README 3.3: the rotation `rot_c x = c_0·C_(τ_0) x + c_1·C_(τ_1) x` by a pair `c` of
nonnegative reals. -/
def rotatePath (τ : A.Splitting) (c : ℝ × ℝ) (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  A.pathSum (A.pathScale c.1 (A.copyPath (τ.half 0) (τ.card_half 0) x))
    (A.pathScale c.2 (A.copyPath (τ.half 1) (τ.card_half 1) x))

/-- README 3.3: the rotated coefficients `R_c ξ`, which give the coordinate `τ_a n` the
coefficient `c_a · ξ n`. -/
def rotatedCoeffs (τ : A.Splitting) (c : ℝ × ℝ) (ξ : A.Coord →₀ ℝ) : A.Coord →₀ ℝ :=
  c.1 • ξ.mapDomain (τ.half 0) + c.2 • ξ.mapDomain (τ.half 1)

/-- README 3.3(c): for a unit pair `c`, the rotation of a coefficient path is the coefficient path
of the rotated coefficients, `rot_c x_ξ = x_(R_c ξ)`, and `var(R_c ξ) = var(ξ)`. -/
theorem rotatePath_coeffPath (τ : A.Splitting) {c : ℝ × ℝ} (hc : IsUnitPair c)
    (ξ : A.Coord →₀ ℝ) :
    τ.rotatePath c (A.coeffPath ξ) = A.coeffPath (τ.rotatedCoeffs c ξ) ∧
      A.coeffVariance (τ.rotatedCoeffs c ξ) = A.coeffVariance ξ := by
  sorry

/-- README 3.4: the monoid `S` of symmetries: the submonoid, under composition, of the maps of
paths generated by the transports by renamings and the rotations by unit pairs. -/
def symmetries (τ : A.Splitting) : Submonoid (Function.End (ℝ → Setoid A.Space)) :=
  Submonoid.closure
    ({φ | ∃ (g : Equiv.Perm A.Space) (I : Finset A.Coord), A.IsRenamingOn I g ∧
        φ = A.pathTransport g} ∪
      {φ | ∃ c, IsUnitPair c ∧ φ = τ.rotatePath c})

end Alphabet.Splitting

/-! ## Layer 4: Labels, frames and the exponential value -/

namespace Alphabet

/-- README 4.1: a label: a coefficient path with a real shift. -/
structure PathLabel (A : Alphabet.{u}) where
  /-- The coefficient path. -/
  path : ℝ → Setoid A.Space
  /-- The shift. -/
  shift : ℝ
  isCoeffPath : A.IsCoeffPath path

/-- README 4.1: labels are ordered by `(x, β) ≤ (x′, β′)` iff `x = x′` and `β ≤ β′`. -/
instance (A : Alphabet.{u}) : PartialOrder A.PathLabel where
  le p q := p.path = q.path ∧ p.shift ≤ q.shift
  le_refl p := ⟨rfl, le_rfl⟩
  le_trans p q r hpq hqr := ⟨hpq.1.trans hqr.1, hpq.2.trans hqr.2⟩
  le_antisymm p q hpq hqp := by
    obtain ⟨x, β, hx⟩ := p
    obtain ⟨x', β', hx'⟩ := q
    obtain ⟨rfl, h⟩ := hpq
    obtain ⟨-, h'⟩ := hqp
    obtain rfl := le_antisymm h h'
    rfl

/-- README 4.1: raising a label by a real `c`: `(x, β) + c = (x, β + c)`. -/
def PathLabel.addShift {A : Alphabet.{u}} (p : A.PathLabel) (c : ℝ) : A.PathLabel :=
  ⟨p.path, p.shift + c, p.isCoeffPath⟩

/-- README 4.2: the frame map of a renaming `g`: `frame_g(ξ, β) = (g·x_ξ, β)`. -/
def frameLabel (A : Alphabet.{u}) (g : Equiv.Perm A.Space) (I : Finset A.Coord)
    (hg : A.IsRenamingOn I g) (v : (A.Coord →₀ ℝ) × ℝ) : A.PathLabel :=
  ⟨A.pathTransport g (A.coeffPath v.1), v.2, g, I, v.1, hg, rfl⟩

end Alphabet

/-! ## Layer 5: Row masses, Hadamard sizes and the product inequality -/

/-- README 5.3: the weight `w_𝔭 = log N𝔭 / [K : ℚ]` of a nonzero prime `𝔭` of `𝓞_K`. -/
def primeWeight (K : Type*) [Field K] [NumberField K]
    (𝔭 : IsDedekindDomain.HeightOneSpectrum (𝓞 K)) : ℝ :=
  Real.log (Ideal.absNorm 𝔭.asIdeal) / Module.finrank ℚ K

/-- README 5.3: the order `ord_𝔭 : K → ℤ`, Tau Ceti's order `Valuation.ord` of the `𝔭`-adic
valuation: minus the logarithm of the valuation, with `ord_𝔭 0 = 0`. -/
def primeOrder (K : Type*) [Field K] [NumberField K]
    (𝔭 : IsDedekindDomain.HeightOneSpectrum (𝓞 K)) (z : K) : ℤ :=
  (𝔭.valuation K).ord z

/-- README 5.4(b), the product inequality in the weights and orders at the primes: for a nonzero
algebraic integer `z` of a number field `K` of degree `d` and every finite set `P` of nonzero
primes, `Σ_(𝔭 ∈ P) w_𝔭 · ord_𝔭 z ≤ log |N z| / d ≤ log house z`, with equality on the left when
`P` contains every prime of positive order. The first inequality and the equality are those of
ArithmeticTensorPrices 2.1, stated there with `log₂` and the weights of the places, read through
the dictionary of README 5.4(a); the second inequality, the bound by the house, is this
roadmap's. -/
theorem sum_primeWeight_mul_primeOrder_le (K : Type*) [Field K] [NumberField K] {z : 𝓞 K}
    (hz : z ≠ 0) (P : Finset (IsDedekindDomain.HeightOneSpectrum (𝓞 K))) :
    ∑ 𝔭 ∈ P, primeWeight K 𝔭 * primeOrder K 𝔭 (z : K) ≤
        Real.log |(Algebra.norm ℚ (z : K) : ℝ)| / Module.finrank ℚ K ∧
      Real.log |(Algebra.norm ℚ (z : K) : ℝ)| / Module.finrank ℚ K ≤ Real.log (house (z : K)) ∧
      ((∀ 𝔭, 0 < primeOrder K 𝔭 (z : K) → 𝔭 ∈ P) →
        ∑ 𝔭 ∈ P, primeWeight K 𝔭 * primeOrder K 𝔭 (z : K) =
          Real.log |(Algebra.norm ℚ (z : K) : ℝ)| / Module.finrank ℚ K) := by
  sorry

/-! ## Layer 6: Convex log volumes -/

/-- README 6.1: a convex log volume over a commutative ring `O`, for a splitting `τ` of a
coordinate alphabet: a log-volume function with labels in the labels of 4.1 such that (C1) its
value at an identity matrix is the sum of the shifts; (C2) it is invariant under every symmetry at
every surjective matrix; and (C3) at every surjective matrix it is convex in the labels, read
through the frames of any family of renamings. -/
structure ConvexLogVolumeFunction (O : Type v) [CommRing O] {A : Alphabet.{u}}
    (τ : A.Splitting) extends LogVolumeFunction O A.PathLabel where
  /-- (C1). -/
  vol_one : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] (p : ι → A.PathLabel),
    vol (1 : Matrix ι ι O) p = ∑ i, (p i).shift
  /-- (C2). -/
  vol_eq_of_mem_symmetries : ∀ φ ∈ τ.symmetries, ∀ {ι κ : Type} [Fintype ι] [Fintype κ]
    (v : Matrix κ ι O) (p p' : ι → A.PathLabel), Function.Surjective v.mulVec →
    (∀ i, (p' i).path = φ (p i).path ∧ (p' i).shift = (p i).shift) → vol v p' = vol v p
  /-- (C3). -/
  convexOn_vol_frameLabel : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (v : Matrix κ ι O),
    Function.Surjective v.mulVec → ∀ (g : ι → Equiv.Perm A.Space) (I : ι → Finset A.Coord)
    (hg : ∀ i, A.IsRenamingOn (I i) (g i)),
    ConvexOn ℝ Set.univ fun w : ι → (A.Coord →₀ ℝ) × ℝ =>
      vol v fun i => A.frameLabel (g i) (I i) (hg i) (w i)

namespace ConvexLogVolumeFunction

variable {O : Type v} [CommRing O] {A : Alphabet.{u}} {τ : A.Splitting}

/-- README 6.2(b), raising: for a convex log volume `f`, a surjective `ρ × κ` matrix `v`, labels
`p` of its columns and a real `c`, `f(v, p + c) = f(v, p) + #ρ · c`. -/
theorem vol_addShift (f : ConvexLogVolumeFunction O τ) {κ ρ : Type} [Fintype κ] [Fintype ρ]
    (v : Matrix ρ κ O) (hv : Function.Surjective v.mulVec) (p : κ → A.PathLabel) (c : ℝ) :
    f.vol v (fun i => (p i).addShift c) = f.vol v p + Fintype.card ρ * c := by
  sorry

/-! ## Layer 8: Realisation by lattices -/

/-- README 8.1 and 8.3, in existence form: a convex log volume `f` over `O` has a strict calculus
`C` over `O`, complete in every arity, with subspaces `U p` of arity one, increasing in the label
`p`, such that `val(v(∏_i U(p_i)) + ∏_j U(q_j)) = f([v | 1], (p, q))` for every matrix `v` and all
labellings `p`, `q`. The monoid `ℝ × S`, with `ℝ` under addition, acts on `C` by exact maps `Φ`,
with `Φ(c, φ) U(x, β) = U(φ x, β + c)` and `val Φ(c, φ) X = val X + #ι · c` for every subspace `X`
of arity `ι`. This is the realisation of DimensionModulesAndDefinableSubspacesPartII 13.4 and 13.5
for the labels of 4.1 and the monoid `ℝ × S` with `d(c, φ) = c`; its hypothesis, that `(c, φ)`
moves the value at a surjective `κ × ι` matrix by `#κ · c`, is 3.4(b), 6.2(b) and (C2). -/
theorem exists_realisation (f : ConvexLogVolumeFunction O τ) :
    ∃ (C : CalculusData.{v, max v u 1} O) (U : A.PathLabel → C.Object Unit),
      C.IsStrict ∧ C.IsComplete ∧
      (∀ p q : A.PathLabel, p ≤ q → (1 : Matrix Unit Unit O) ∈ C.homSet (U p) (U q)) ∧
      (∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
        (v : Matrix κ ι O) (p : ι → A.PathLabel) (q : κ → A.PathLabel) (X : C.Object ι)
        (Y : C.Object κ), C.IsBox (U ∘ p) X → C.IsBox (U ∘ q) Y →
        C.value (C.relImage v X Y) = f.vol (Matrix.fromCols v 1) (Sum.elim p q)) ∧
      ∃ Φ : Multiplicative ℝ × τ.symmetries → (ι : Type) → [Fintype ι] → C.Object ι → C.Object ι,
        (∀ (ι : Type) [Fintype ι] (X : C.Object ι), Φ 1 ι X = X) ∧
        (∀ (g h : Multiplicative ℝ × τ.symmetries) (ι : Type) [Fintype ι] (X : C.Object ι),
          Φ (g * h) ι X = Φ g ι (Φ h ι X)) ∧
        (∀ g, C.IsExactMap C (Φ g)) ∧
        (∀ (c : ℝ) (φ : τ.symmetries) (p p' : A.PathLabel), p'.path = φ.1 p.path →
          p'.shift = p.shift + c → Φ (Multiplicative.ofAdd c, φ) Unit (U p) = U p') ∧
        ∀ (g : Multiplicative ℝ × τ.symmetries) (ι : Type) [Fintype ι] (X : C.Object ι),
          C.value (Φ g ι X) = C.value X + Fintype.card ι * Multiplicative.toAdd g.1 := by
  sorry

end ConvexLogVolumeFunction

end TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModels
