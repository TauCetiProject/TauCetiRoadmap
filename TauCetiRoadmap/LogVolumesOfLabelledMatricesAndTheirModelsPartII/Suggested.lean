module

public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Analysis.Convex.Function
public import Mathlib.Analysis.Normed.Group.AddTorsor
public import Mathlib.Analysis.Normed.Ring.Basic
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RingTheory.Ideal.Defs

/-!
# Log volumes of labelled matrices and their models, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

The headline theorems stated here:

* inclusions from convex values of joins and meets in a lattice with a positive valuation (9.2):
  `IsPositiveValuation.join_inclusion_of_convexOn` and
  `IsPositiveValuation.meet_inclusion_of_concaveOn`;
* every realisation is a lattice system at a place (10.2):
  `ConvexLogVolumeFunction.Realisation.isLatticeSystemAtPlace`;
* orders of scalars as inclusions (10.4(a)) and the ideals of elements of order at least `e`
  (10.4(b)): `ConvexLogVolumeFunction.Realisation.hasOrderAtLeast_iff_mem_homSet` and
  `ConvexLogVolumeFunction.exists_ideal_hasOrderAtLeast`;
* the inclusions along segments in one frame (11.1):
  `ConvexLogVolumeFunction.Realisation.frame_inclusions_of_mem_segment`;
* the step lattices: they exist and are the greatest lower bounds of the windows (12.1(a)), they
  lie between meet and join on cones in one frame (12.2), and they form a ray (12.3):
  `ConvexLogVolumeFunction.Realisation.exists_isWindowLimit`,
  `ConvexLogVolumeFunction.Realisation.IsWindowLimit.cone_inclusions` and
  `ConvexLogVolumeFunction.Realisation.IsWindowLimit.isRayOf`;
* the dimensions of steps (13.2(a), (b)):
  `ConvexLogVolumeFunction.Realisation.IsWindowLimit.value_eq_mul_and_tendsto_pairVol` and
  `ConvexLogVolumeFunction.Realisation.IsWindowLimit.one_le_add_of_neg`;
* the numbers of conditions on products of step lattices as limits of values of `f` (13.3(c)),
  and their linearity in the depth for a homogeneous `f` (13.4(b)):
  `ConvexLogVolumeFunction.Realisation.tendsto_vol_sub_vol_of_isWindowLimit` and
  `ConvexLogVolumeFunction.Realisation.cond_eq_mul_dim_of_isHomogeneous`.

Every headline theorem of the README is stated here. The steps as subspaces of the module of rays,
with its meet and join (13.1(d)), are not formalised: that module is a construction by limits
(LatticeSystemsAtAPlaceAndIntegralStructures 4.1) with no carrier at the pins, and 13.1(d) follows
from the depthwise inclusions of 12.2, stated here.

Conventions of the formal statements:

* The definitions of the supplier roadmaps that the statements use are restated with identical
  bodies in this roadmap's namespace: those of LogVolumesOfLabelledMatricesAndTheirModels and,
  through it, of EntropyProfilesAndGaussianModels, DimensionModulesAndDefinableSubspaces,
  DimensionModulesAndDefinableSubspacesPartII and RealisationOfMatrixRankFunctionals,
  `IsPositiveValuation` of ContinuousRankLatticesAndFiltrationsPartIII, and the predicate of
  lattice systems at a place of LatticeSystemsAtAPlaceAndIntegralStructures (its 1.1).
* A realisation (10.1) is a structure that bundles the calculus, the lattices of the labels and the
  action of `ℝ × S` with the clauses of the existence statement of the realisation (8.1 and 8.3
  of LogVolumesOfLabelledMatricesAndTheirModels), so that every statement is made for every
  realisation.
* The label `(zero, β)` is the frame value of the identity renaming at `(0, β)`, as frames send
  `(0, β)` to `(zero, β)` (LogVolumesOfLabelledMatricesAndTheirModels 4.2(a)). Every label is a
  frame value, so the statements about dilated labels `t·p` are made for `p = frame_g(a)`, where
  `t·frame_g(a) = frame_g(t·a)`.
* The balls, the windows, the depth shifts, the rays and the limit rays of
  LatticeSystemsAtAPlaceAndIntegralStructures (its 1.3, 2.1, 3.1 and 3.3) are written for the
  lattice system at a place of the realisation: they are that roadmap's companion definitions of
  windows, rays and limit rays at `π^(−s) = Φ(s, 1)` and at the balls of one arity at the depths
  `n ∈ ℕ`. The windows equal its windows after unfolding and the identity of casts
  `−((−s : ℤ) : ℝ) = s` for `s ∈ ℕ`, as its window applies `π` at the integer `−s`; the limit rays
  are then its limit rays, and the rays its rays with the equation of sequences read depth by
  depth. In an arity `ι` other than arity one, the balls are given as boxes of the balls of arity
  one.
* Step lattices are given by their convergence (`IsWindowLimit`), never by a chosen limit, and the
  image of a ray under a matrix in the module of rays by the convergence of the depth shifts that
  defines it (`IsLimitRayOf`).
* The monoid `ℝ × S`, with `ℝ` under addition, is `Multiplicative ℝ × S`.
-/

@[expose] public section

noncomputable section

open Filter Topology

universe u v w

namespace TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModelsPartII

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

/-- EntropyProfilesAndGaussianModels 1.1: the sample space `Ω = ∏_n Fin (card n)`. Restated with
its body. -/
abbrev Space (A : Alphabet.{u}) : Type u :=
  (n : A.Coord) → Fin (A.card n)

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
`g` of `Ω`, levelwise `g·Y = Setoid.comap g⁻¹ Y`. Restated with its body from
LogVolumesOfLabelledMatricesAndTheirModels. -/
def pathTransport (A : Alphabet.{u}) (g : Equiv.Perm A.Space) (x : ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => (x t).comap g.symm

/-- EntropyProfilesAndGaussianModels 4.7: the copy `C_e x` of a path along a size-preserving map
`e` of the coordinates. Restated with its body from LogVolumesOfLabelledMatricesAndTheirModels. -/
def copyPath (A : Alphabet.{u}) (e : A.Coord → A.Coord) (he : ∀ n, A.card (e n) = A.card n)
    (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t =>
    if t ≤ 0 then
      (x t).comap (fun ω n => Fin.cast (he n) (ω (e n))) ⊓
        Setoid.ker fun (ω : A.Space) (n : {n // n ∉ Set.range e}) => ω n
    else (x t).comap fun ω n => Fin.cast (he n) (ω (e n))

/-- LogVolumesOfLabelledMatricesAndTheirModels 1.3: a splitting of the alphabet. Restated with its
body. -/
structure Splitting (A : Alphabet.{u}) where
  /-- The injections `τ_0` and `τ_1`. -/
  half : Fin 2 → A.Coord → A.Coord
  card_half : ∀ a n, A.card (half a n) = A.card n
  injective_half : ∀ a, Function.Injective (half a)
  half_zero_ne_half_one : ∀ n m, half 0 n ≠ half 1 m
  exists_half_eq : ∀ n, ∃ a m, half a m = n

/-- LogVolumesOfLabelledMatricesAndTheirModels 3.1: the coefficient path `x_ξ`. Restated with its
body. -/
def coeffPath (A : Alphabet.{u}) (ξ : A.Coord →₀ ℝ) : ℝ → Setoid A.Space :=
  fun t => Setoid.ker fun (ω : A.Space) (n : {n // t ≤ ξ n}) => ω n

/-- LogVolumesOfLabelledMatricesAndTheirModels 3.1: coefficient paths, the transports `g·x_ξ` by
renamings. Restated with its body. -/
def IsCoeffPath (A : Alphabet.{u}) (x : ℝ → Setoid A.Space) : Prop :=
  ∃ (g : Equiv.Perm A.Space) (I : Finset A.Coord) (ξ : A.Coord →₀ ℝ),
    A.IsRenamingOn I g ∧ x = A.pathTransport g (A.coeffPath ξ)

/-- LogVolumesOfLabelledMatricesAndTheirModels 3.1: the dilation `c·x` by a real `c ≥ 0`.
Restated with its body. -/
def pathScale (A : Alphabet.{u}) (c : ℝ) (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  if c = 0 then A.zeroPath else A.pathDilation c x

end Alphabet

/-- LogVolumesOfLabelledMatricesAndTheirModels 3.3: a unit pair. Restated with its body. -/
def IsUnitPair (c : ℝ × ℝ) : Prop :=
  0 ≤ c.1 ∧ 0 ≤ c.2 ∧ c.1 ^ 2 + c.2 ^ 2 = 1

namespace Alphabet.Splitting

variable {A : Alphabet.{u}}

/-- LogVolumesOfLabelledMatricesAndTheirModels 3.3: the rotation `rot_c`. Restated with its
body. -/
def rotatePath (τ : A.Splitting) (c : ℝ × ℝ) (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  A.pathSum (A.pathScale c.1 (A.copyPath (τ.half 0) (τ.card_half 0) x))
    (A.pathScale c.2 (A.copyPath (τ.half 1) (τ.card_half 1) x))

/-- LogVolumesOfLabelledMatricesAndTheirModels 3.4: the monoid `S` of symmetries. Restated with
its body. -/
def symmetries (τ : A.Splitting) : Submonoid (Function.End (ℝ → Setoid A.Space)) :=
  Submonoid.closure
    ({φ | ∃ (g : Equiv.Perm A.Space) (I : Finset A.Coord), A.IsRenamingOn I g ∧
        φ = A.pathTransport g} ∪
      {φ | ∃ c, IsUnitPair c ∧ φ = τ.rotatePath c})

end Alphabet.Splitting

namespace Alphabet

/-- LogVolumesOfLabelledMatricesAndTheirModels 4.1: a label: a coefficient path with a real
shift. Restated with its body. -/
structure PathLabel (A : Alphabet.{u}) where
  /-- The coefficient path. -/
  path : ℝ → Setoid A.Space
  /-- The shift. -/
  shift : ℝ
  isCoeffPath : A.IsCoeffPath path

/-- LogVolumesOfLabelledMatricesAndTheirModels 4.1: the partial order of labels. Restated with its
body. -/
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

/-- LogVolumesOfLabelledMatricesAndTheirModels 4.2: the frame map of a renaming `g`:
`frame_g(ξ, β) = (g·x_ξ, β)`. Restated with its body. -/
def frameLabel (A : Alphabet.{u}) (g : Equiv.Perm A.Space) (I : Finset A.Coord)
    (hg : A.IsRenamingOn I g) (v : (A.Coord →₀ ℝ) × ℝ) : A.PathLabel :=
  ⟨A.pathTransport g (A.coeffPath v.1), v.2, g, I, v.1, hg, rfl⟩

/-- README, Conventions: the label `(zero, β)`, written as the frame value `frame_1(0, β)` of the
identity renaming (LogVolumesOfLabelledMatricesAndTheirModels 4.2(a): every frame sends `(0, β)`
to `(zero, β)`). -/
def zeroLabel (A : Alphabet.{u}) (β : ℝ) : A.PathLabel :=
  A.frameLabel (Equiv.refl A.Space) ∅
    ⟨fun _ _ _ => rfl, fun _ _ _ n hn => absurd hn (Finset.notMem_empty n)⟩ (0, β)

end Alphabet

/-- RealisationOfMatrixRankFunctionals 1.1: label-increasing matrices. Restated with its body. -/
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

/-- DimensionModulesAndDefinableSubspaces 1.1: the data of a submodule calculus over `R`.
Restated with its body. -/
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

/-- DimensionModulesAndDefinableSubspaces 1.1: the axioms (P0)–(P6) of a submodule calculus.
Restated with its body. -/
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
`d(A, A′) = 2·val(A + A′) − val A − val A′`. Restated with its body. -/
def objDist {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (A A' : C.Object ι) : ℝ :=
  2 * C.value (C.relImage 1 A A') - C.value A - C.value A'

/-- DimensionModulesAndDefinableSubspaces 1.2: completeness in every arity. Restated with its
body. -/
def IsComplete {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop :=
  ∀ (ι : Type) [Fintype ι] [DecidableEq ι] (A : ℕ → C.Object ι),
    (∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ m ≥ N, C.objDist (A n) (A m) < ε) →
      ∃ B, Tendsto (fun n => C.objDist (A n) B) atTop (𝓝 0)

/-- DimensionModulesAndDefinableSubspaces 2.1: a strict calculus. Restated with its body. -/
structure IsStrict {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) : Prop
    extends C.IsSubmoduleCalculus where
  /-- Strictness. -/
  eq_of_one_mem_homSet : ∀ {ι : Type} [Fintype ι] [DecidableEq ι] {A A' : C.Object ι},
    (1 : Matrix ι ι R) ∈ C.homSet A A' → C.value A' ≤ C.value A → A = A'

/-- DimensionModulesAndDefinableSubspaces 3.2: `P` is the box `∏_i U i` of subspaces `U i` of
arity one. Restated with its body. -/
def IsBox {R : Type u} [CommRing R] (C : CalculusData.{u, w} R) {ι : Type} [Fintype ι]
    [DecidableEq ι] (U : ι → C.Object Unit) (P : C.Object ι) : Prop :=
  ∀ i, (Matrix.of fun (i' : ι) (_ : Unit) => if i' = i then (1 : R) else 0) ∈ C.homSet (U i) P ∧
    (Matrix.of fun (_ : Unit) (i' : ι) => if i' = i then (1 : R) else 0) ∈ C.homSet P (U i)

/-- DimensionModulesAndDefinableSubspaces 7.3: an exact map keeps differences of values in each
arity and commutes with every relative preimage. Restated with its body from
DimensionModulesAndDefinableSubspacesPartII. -/
def IsExactMap {R : Type u} [CommRing R] (M : CalculusData.{u, w} R)
    (N : CalculusData.{u, w'} R) (φ : (ι : Type) → [Fintype ι] → M.Object ι → N.Object ι) :
    Prop :=
  (∀ {ι : Type} [Fintype ι] (A B : M.Object ι),
    N.value (φ ι A) - N.value (φ ι B) = M.value A - M.value B) ∧
  ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : M.Object ι) (t : Matrix κ ι R) (B : M.Object κ),
    φ ι (M.relPreimage A t B) = N.relPreimage (φ ι A) t (φ κ B)

/-- LatticeSystemsAtAPlaceAndIntegralStructures 1.1: a lattice system at a place over `R` is a
strict calculus `P` over `R` with a base lattice `o` of arity one and maps `π s`, for `s ∈ ℤ`, such
that (A1) `P` is complete in every arity; (A3) each `π s` is an exact map of `P` to itself, `π 0`
is the identity and `π (s + s′) = π s ∘ π s′`; (A4) `π¹o ≤ o`; and (A5) every box `(π^s o)^ι` has
value `−s·#ι`. Restated with its body. -/
structure IsLatticeSystemAtPlace {R : Type u} [CommRing R] (P : CalculusData.{u, w} R)
    (o : P.Object Unit) (π : ℤ → (ι : Type) → [Fintype ι] → P.Object ι → P.Object ι) : Prop
    extends P.IsStrict where
  /-- (A1): completeness in every arity. -/
  isComplete : P.IsComplete
  /-- (A3): every `π s` is exact. -/
  isExactMap_shift : ∀ s : ℤ, P.IsExactMap P (π s)
  /-- (A3): `π 0` is the identity. -/
  shift_zero_eq : ∀ (ι : Type) [Fintype ι] (X : P.Object ι), π 0 ι X = X
  /-- (A3): `π (s + s′) = π s ∘ π s′`. -/
  shift_add_eq : ∀ (s s' : ℤ) (ι : Type) [Fintype ι] (X : P.Object ι),
    π (s + s') ι X = π s ι (π s' ι X)
  /-- (A4): `π¹o ≤ o`. -/
  one_mem_homSet_shift_one : (1 : Matrix Unit Unit R) ∈ P.homSet (π 1 Unit o) o
  /-- (A5): the box `(π^s o)^ι` has value `−s·#ι`. -/
  value_eq_of_isBox : ∀ (s : ℤ) (ι : Type) [Fintype ι] [DecidableEq ι] (X : P.Object ι),
    P.IsBox (fun _ => π s Unit o) X → P.value X = -((s : ℝ) * Fintype.card ι)

end CalculusData

/-- LogVolumesOfLabelledMatricesAndTheirModels 6.1: a convex log volume over `O`, a log-volume
function with labels in the labels, with (C1)–(C3). Restated with its body. -/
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

/-- ContinuousRankLatticesAndFiltrationsPartIII 3.1: a positive valuation on a lattice, modular
and strictly monotone. Restated with its body. -/
structure IsPositiveValuation {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  strictMono : StrictMono val

/-! ## Layer 9: Inclusions from convexity of values in a metric lattice -/

namespace IsPositiveValuation

/-- README 9.2(a): let `val` be a positive valuation on a lattice `L`, `E` a real vector space and
`u : E → L` a map with `val ∘ u` affine. If the value of the join of four of the `u(a_i)` is a
convex function of `(a_0, a_1, a_2, a_3) ∈ E⁴`, then
`(u b ⊔ u p) ⊓ (u b ⊔ u q) ≤ u b ⊔ u r` for every `b` and every `r` on the segment from `p` to `q`.
-/
theorem join_inclusion_of_convexOn {L : Type*} [Lattice L] {val : L → ℝ}
    (hval : IsPositiveValuation val) {E : Type*} [AddCommGroup E] [Module ℝ E] (u : E → L)
    (haff : ∃ h : E →ᵃ[ℝ] ℝ, ∀ a, val (u a) = h a)
    (hconv : ConvexOn ℝ Set.univ fun a : Fin 4 → E => val (u (a 0) ⊔ u (a 1) ⊔ u (a 2) ⊔ u (a 3)))
    {p q r : E} (hr : r ∈ segment ℝ p q) (b : E) :
    (u b ⊔ u p) ⊓ (u b ⊔ u q) ≤ u b ⊔ u r := by
  sorry

/-- README 9.2(b): with `val ∘ u` affine, if the value of the meet of four of the `u(a_i)` is a
concave function of `(a_0, a_1, a_2, a_3) ∈ E⁴`, then `u b ⊓ u r ≤ (u b ⊓ u p) ⊔ (u b ⊓ u q)` for
every `b` and every `r` on the segment from `p` to `q`. -/
theorem meet_inclusion_of_concaveOn {L : Type*} [Lattice L] {val : L → ℝ}
    (hval : IsPositiveValuation val) {E : Type*} [AddCommGroup E] [Module ℝ E] (u : E → L)
    (haff : ∃ h : E →ᵃ[ℝ] ℝ, ∀ a, val (u a) = h a)
    (hconc : ConcaveOn ℝ Set.univ fun a : Fin 4 → E => val (u (a 0) ⊓ u (a 1) ⊓ u (a 2) ⊓ u (a 3)))
    {p q r : E} (hr : r ∈ segment ℝ p q) (b : E) :
    u b ⊓ u r ≤ (u b ⊓ u p) ⊔ (u b ⊓ u q) := by
  sorry

end IsPositiveValuation

/-! ## Layer 10: Realisations and their lattice systems at a place -/

namespace ConvexLogVolumeFunction

variable {O : Type v} [CommRing O] {A : Alphabet.{u}} {τ : A.Splitting}

/-- LogVolumesOfLabelledMatricesAndTheirModels 6.3: the pair value
`pair_f(p, r) = f((1 1), (p, (zero, r)))`. -/
def pairVol (f : ConvexLogVolumeFunction O τ) (p : A.PathLabel) (r : ℝ) : ℝ :=
  f.vol (Matrix.of fun (_ : Unit) (_ : Fin 2) => (1 : O)) ![p, A.zeroLabel r]

/-- LogVolumesOfLabelledMatricesAndTheirModels 6.3: `a ∈ O` has order at least `e` for `f`:
`f((a 1), ((zero, 0), (zero, −e))) = f((1), (zero, −e))`. -/
def HasOrderAtLeast (f : ConvexLogVolumeFunction O τ) (a : O) (e : ℝ) : Prop :=
  f.vol (Matrix.of fun (_ : Unit) (j : Fin 2) => ![a, 1] j) ![A.zeroLabel 0, A.zeroLabel (-e)] =
    f.vol (1 : Matrix Unit Unit O) fun _ => A.zeroLabel (-e)

/-- LogVolumesOfLabelledMatricesAndTheirModels 6.4, (H): `f(v, c·p) = c·f(v, p)` for every
surjective `v`, every real `c > 0` and all labels, where `c·(x, β) = (c·x, cβ)`. -/
def IsHomogeneous (f : ConvexLogVolumeFunction O τ) : Prop :=
  ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (v : Matrix κ ι O), Function.Surjective v.mulVec →
    ∀ c : ℝ, 0 < c → ∀ p p' : ι → A.PathLabel,
      (∀ i, (p' i).path = A.pathScale c (p i).path ∧ (p' i).shift = c * (p i).shift) →
      f.vol v p' = c * f.vol v p

/-- README 10.1: a realisation `(C, U, Φ)` of a convex log volume `f`: a strict calculus `C` over
`O`, complete in every arity; a lattice `U p` of arity one for every label, increasing in the
label, with the value formula `val(v(∏_i U(p_i)) + ∏_j U(q_j)) = f([v | 1], (p, q))` for every
box of the `U(p_i)` and of the `U(q_j)`; and an action `Φ` of `ℝ × S` by exact maps with
`Φ(c, φ) U(x, β) = U(φ x, β + c)` and `val Φ(c, φ) X = val X + #ι · c`. -/
structure Realisation (f : ConvexLogVolumeFunction O τ) where
  /-- The calculus. -/
  C : CalculusData.{v, w} O
  /-- The lattice of a label. -/
  U : A.PathLabel → C.Object Unit
  /-- The action of shifts and symmetries. -/
  Φ : Multiplicative ℝ × τ.symmetries → (ι : Type) → [Fintype ι] → C.Object ι → C.Object ι
  isStrict : C.IsStrict
  isComplete : C.IsComplete
  one_mem_homSet_of_le : ∀ p q : A.PathLabel, p ≤ q →
    (1 : Matrix Unit Unit O) ∈ C.homSet (U p) (U q)
  value_relImage_box : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (v : Matrix κ ι O) (p : ι → A.PathLabel) (q : κ → A.PathLabel) (X : C.Object ι)
    (Y : C.Object κ), C.IsBox (U ∘ p) X → C.IsBox (U ∘ q) Y →
    C.value (C.relImage v X Y) = f.vol (Matrix.fromCols v 1) (Sum.elim p q)
  map_one : ∀ (ι : Type) [Fintype ι] (X : C.Object ι), Φ 1 ι X = X
  map_mul : ∀ (g h : Multiplicative ℝ × τ.symmetries) (ι : Type) [Fintype ι] (X : C.Object ι),
    Φ (g * h) ι X = Φ g ι (Φ h ι X)
  isExactMap : ∀ g, C.IsExactMap C (Φ g)
  map_U : ∀ (c : ℝ) (φ : τ.symmetries) (p p' : A.PathLabel), p'.path = φ.1 p.path →
    p'.shift = p.shift + c → Φ (Multiplicative.ofAdd c, φ) Unit (U p) = U p'
  value_map : ∀ (g : Multiplicative ℝ × τ.symmetries) (ι : Type) [Fintype ι] (X : C.Object ι),
    C.value (Φ g ι X) = C.value X + Fintype.card ι * Multiplicative.toAdd g.1

namespace Realisation

variable {f : ConvexLogVolumeFunction O τ}

/-- README 10.2: in every realisation `(C, U, Φ)` of `f`, the calculus `C` with the base lattice
`o = U(zero, 0)` and the maps `π^s = Φ(−s, 1)` for `s ∈ ℤ` is a lattice system at a place over
`O`: `C` is strict and complete in every arity, each `π^s` is exact, `π⁰` is the identity,
`π^(s+s′) = π^s ∘ π^(s′)`, `π¹o ≤ o`, and every box `(π^s o)^ι` has value `−s·#ι`. -/
theorem isLatticeSystemAtPlace (R : Realisation.{u, v, w} f) :
    R.C.IsLatticeSystemAtPlace (R.U (A.zeroLabel 0))
      (fun (s : ℤ) (ι : Type) [Fintype ι] (X : R.C.Object ι) =>
        R.Φ (Multiplicative.ofAdd (-(s : ℝ)), 1) ι X) := by
  sorry

/-- README 10.2(b): the ball `B_n = U(zero, −n)` of arity one of the lattice system at a place of a
realisation; `B_0 = U(zero, 0)` is its base lattice `o`. -/
def depthBall (R : Realisation.{u, v, w} f) (n : ℕ) : R.C.Object Unit :=
  R.U (A.zeroLabel (-(n : ℝ)))

/-- LatticeSystemsAtAPlaceAndIntegralStructures 2.1, for the lattice system at a place of a
realisation (10.2), in an arity `ι` whose balls are the objects `B n`: the window
`win_(s,n)(X) = (B_0 ⊓ π^(−s) X) ⊔ B_n`, with `π^(−s) = Φ(s, 1)`. It is the window of the
companion file of LatticeSystemsAtAPlaceAndIntegralStructures at these `π` and `B` after
unfolding and the identity of casts `−((−s : ℤ) : ℝ) = s`, as that window applies `π` at the
integer `−s`. -/
def windowOf (R : Realisation.{u, v, w} f) {ι : Type} [Fintype ι] [DecidableEq ι]
    (B : ℕ → R.C.Object ι) (s n : ℕ) (X : R.C.Object ι) : R.C.Object ι :=
  R.C.relImage 1 (R.C.relPreimage (B 0) 1 (R.Φ (Multiplicative.ofAdd (s : ℝ), 1) ι X)) (B n)

/-- LatticeSystemsAtAPlaceAndIntegralStructures 3.1, for the lattice system at a place of a
realisation, in an arity whose balls are the objects `B n`: a ray is a sequence `X` fixed by every
depth shift, `win_(s,n)(X_(s+n+l)) = X_n` for all `s, l, n`, as in the companion file of that
roadmap with its equation of sequences read depth by depth. -/
def IsRayOf (R : Realisation.{u, v, w} f) {ι : Type} [Fintype ι] [DecidableEq ι]
    (B : ℕ → R.C.Object ι) (X : ℕ → R.C.Object ι) : Prop :=
  ∀ s l n : ℕ, R.windowOf B s n (X (s + n + l)) = X n

/-- LatticeSystemsAtAPlaceAndIntegralStructures 3.3, for the lattice system at a place of a
realisation, in an arity whose balls are the objects `B n`: `Y` is the limit ray of `X`, the limit
of the net `(k, l) ↦ D_(k,l) X` over `ℕ²`, depth by depth, as in the companion file of that
roadmap. -/
def IsLimitRayOf (R : Realisation.{u, v, w} f) {ι : Type} [Fintype ι] [DecidableEq ι]
    (B : ℕ → R.C.Object ι) (X Y : ℕ → R.C.Object ι) : Prop :=
  ∀ n, Tendsto (fun q : ℕ × ℕ => R.C.objDist (R.windowOf B q.1 n (X (q.1 + n + q.2))) (Y n))
    atTop (𝓝 0)

/-- README 11.2: the window of a label `p` at depth `n`, `win_n(p) = (o ⊓ U(p)) ⊔ B_n`. -/
def labelWindow (R : Realisation.{u, v, w} f) (n : ℕ) (p : A.PathLabel) : R.C.Object Unit :=
  R.C.relImage 1 (R.C.relPreimage (R.depthBall 0) 1 (R.U p)) (R.depthBall n)

/-- README 12.1: `S` is the sequence of step lattices of the label `frame_g(a)`: for each depth
`n`, the windows `win_n(frame_g(t·a))` converge to `S n` as the real `t ≥ 0` tends to `∞`. -/
def IsWindowLimit (R : Realisation.{u, v, w} f) (g : Equiv.Perm A.Space) (I : Finset A.Coord)
    (hg : A.IsRenamingOn I g) (a : (A.Coord →₀ ℝ) × ℝ) (S : ℕ → R.C.Object Unit) : Prop :=
  ∀ n, Tendsto (fun t : NNReal => R.C.objDist (R.labelWindow n (A.frameLabel g I hg ((t : ℝ) • a)))
    (S n)) atTop (𝓝 0)

/-- README 10.4(a): in every realisation, `a ∈ O` has order at least `e` for `f` if and only if
the `1 × 1` matrix `(a)` maps `o = U(zero, 0)` into `U(zero, −e)`, which is `π^e o` for an
integer `e`. -/
theorem hasOrderAtLeast_iff_mem_homSet (R : Realisation.{u, v, w} f) (a : O) (e : ℝ) :
    f.HasOrderAtLeast a e ↔
      (Matrix.of fun (_ : Unit) (_ : Unit) => a) ∈
        R.C.homSet (R.U (A.zeroLabel 0)) (R.U (A.zeroLabel (-e))) := by
  sorry

end Realisation

/-- README 10.4(b): for a convex log volume `f` over `O`, the elements of order at least `e` form
ideals `I_e` of `O`, with `I_e · I_(e′) ⊆ I_(e+e′)` for all reals `e` and `e′`. -/
theorem exists_ideal_hasOrderAtLeast (f : ConvexLogVolumeFunction O τ) :
    ∃ I : ℝ → Ideal O, (∀ e a, a ∈ I e ↔ f.HasOrderAtLeast a e) ∧
      ∀ e e', I e * I e' ≤ I (e + e') := by
  sorry

/-! ## Layer 11: Segments in one frame and windows of labels -/

namespace Realisation

variable {f : ConvexLogVolumeFunction O τ}

/-- README 11.1: in every realisation and one frame `g`, with `U[a] = U(frame_g(a))`, for
`b, p, q ∈ V` and every `r` on the segment from `p` to `q`:
(a) `(U[b] ⊔ U[p]) ⊓ (U[b] ⊔ U[q]) ≤ U[b] ⊔ U[r]` and
(b) `U[b] ⊓ U[r] ≤ (U[b] ⊓ U[p]) ⊔ (U[b] ⊓ U[q])`,
with `X ⊔ Y = 1X + Y` and `X ⊓ Y = X ∩ 1⁻¹Y`. -/
theorem frame_inclusions_of_mem_segment (R : Realisation.{u, v, w} f) (g : Equiv.Perm A.Space)
    (I : Finset A.Coord) (hg : A.IsRenamingOn I g) {b p q r : (A.Coord →₀ ℝ) × ℝ}
    (hr : r ∈ segment ℝ p q) :
    (1 : Matrix Unit Unit O) ∈ R.C.homSet
        (R.C.relPreimage
          (R.C.relImage 1 (R.U (A.frameLabel g I hg b)) (R.U (A.frameLabel g I hg p)))
          1 (R.C.relImage 1 (R.U (A.frameLabel g I hg b)) (R.U (A.frameLabel g I hg q))))
        (R.C.relImage 1 (R.U (A.frameLabel g I hg b)) (R.U (A.frameLabel g I hg r))) ∧
      (1 : Matrix Unit Unit O) ∈ R.C.homSet
        (R.C.relPreimage (R.U (A.frameLabel g I hg b)) 1 (R.U (A.frameLabel g I hg r)))
        (R.C.relImage 1
          (R.C.relPreimage (R.U (A.frameLabel g I hg b)) 1 (R.U (A.frameLabel g I hg p)))
          (R.C.relPreimage (R.U (A.frameLabel g I hg b)) 1 (R.U (A.frameLabel g I hg q)))) := by
  sorry

/-! ## Layer 12: Step lattices -/

/-- README 12.1(a): in every realisation, the windows of the dilations `t·p` of the label
`p = frame_g(a)` converge depth by depth as `t → ∞`; the limit `S n` lies in every window
`win_n(t·p)`, and every lattice of arity one that lies in all of them lies in `S n`. -/
theorem exists_isWindowLimit (R : Realisation.{u, v, w} f) (g : Equiv.Perm A.Space)
    (I : Finset A.Coord) (hg : A.IsRenamingOn I g) (a : (A.Coord →₀ ℝ) × ℝ) :
    ∃ S : ℕ → R.C.Object Unit, R.IsWindowLimit g I hg a S ∧
      ∀ n, (∀ t : NNReal, (1 : Matrix Unit Unit O) ∈
          R.C.homSet (S n) (R.labelWindow n (A.frameLabel g I hg ((t : ℝ) • a)))) ∧
        ∀ Y : R.C.Object Unit, (∀ t : NNReal, (1 : Matrix Unit Unit O) ∈
          R.C.homSet Y (R.labelWindow n (A.frameLabel g I hg ((t : ℝ) • a)))) →
            (1 : Matrix Unit Unit O) ∈ R.C.homSet Y (S n) := by
  sorry

namespace IsWindowLimit

/-- README 12.2: in every realisation and one frame `g`, for `a, b ∈ V` and `c = s·a + s′·b` with
reals `s, s′ ≥ 0` and `s + s′ > 0`, the step lattices satisfy
`Λ_n(frame_g a) ⊓ Λ_n(frame_g b) ≤ Λ_n(frame_g c) ≤ Λ_n(frame_g a) ⊔ Λ_n(frame_g b)` at every
depth `n`. -/
theorem cone_inclusions {R : Realisation.{u, v, w} f} {g : Equiv.Perm A.Space}
    {I : Finset A.Coord} {hg : A.IsRenamingOn I g} {a b : (A.Coord →₀ ℝ) × ℝ} {s s' : ℝ}
    (hs : 0 ≤ s) (hs' : 0 ≤ s') (hss' : 0 < s + s') {Sa Sb Sc : ℕ → R.C.Object Unit}
    (ha : R.IsWindowLimit g I hg a Sa) (hb : R.IsWindowLimit g I hg b Sb)
    (hc : R.IsWindowLimit g I hg (s • a + s' • b) Sc) (n : ℕ) :
    (1 : Matrix Unit Unit O) ∈ R.C.homSet (R.C.relPreimage (Sa n) 1 (Sb n)) (Sc n) ∧
      (1 : Matrix Unit Unit O) ∈ R.C.homSet (Sc n) (R.C.relImage 1 (Sa n) (Sb n)) := by
  sorry

/-- README 12.3: in every realisation, the step lattices of every label form a ray of its lattice
system at a place: `win_(s,n)(Λ_(s+n+l)(p)) = Λ_n(p)` for all `s, l, n`. -/
theorem isRayOf {R : Realisation.{u, v, w} f} {g : Equiv.Perm A.Space} {I : Finset A.Coord}
    {hg : A.IsRenamingOn I g} {a : (A.Coord →₀ ℝ) × ℝ} {S : ℕ → R.C.Object Unit}
    (hS : R.IsWindowLimit g I hg a S) :
    R.IsRayOf R.depthBall S := by
  sorry

/-! ## Layer 13: Steps of labels -/

/-- README 13.2(a): in every realisation, `val Λ_n(p) = n·(dim step(p) − 1)`, where
`dim step(p) = val Λ_1(p) + 1`, and
`val Λ_1(p) = lim_(t→∞) (pair_f(t·p, −1) − pair_f(t·p, 0))`; so the dimension of a step does not
depend on the realisation. -/
theorem value_eq_mul_and_tendsto_pairVol {R : Realisation.{u, v, w} f}
    {g : Equiv.Perm A.Space} {I : Finset A.Coord} {hg : A.IsRenamingOn I g}
    {a : (A.Coord →₀ ℝ) × ℝ} {S : ℕ → R.C.Object Unit} (hS : R.IsWindowLimit g I hg a S) :
    (∀ n : ℕ, R.C.value (S n) = n * R.C.value (S 1)) ∧
      Tendsto (fun t : NNReal => f.pairVol (A.frameLabel g I hg ((t : ℝ) • a)) (-1) -
        f.pairVol (A.frameLabel g I hg ((t : ℝ) • a)) 0) atTop (𝓝 (R.C.value (S 1))) := by
  sorry

/-- README 13.2(b): in every realisation and one frame `g`, for every `a ∈ V`,
`1 ≤ dim step(frame_g a) + dim step(frame_g(−a))`, with `dim step(p) = val Λ_1(p) + 1`. -/
theorem one_le_add_of_neg {R : Realisation.{u, v, w} f} {g : Equiv.Perm A.Space}
    {I : Finset A.Coord} {hg : A.IsRenamingOn I g} {a : (A.Coord →₀ ℝ) × ℝ}
    {S S' : ℕ → R.C.Object Unit} (hS : R.IsWindowLimit g I hg a S)
    (hS' : R.IsWindowLimit g I hg (-a) S') :
    1 ≤ (R.C.value (S 1) + 1) + (R.C.value (S' 1) + 1) := by
  sorry

end IsWindowLimit

/-- README 13.3(c): in every realisation, let `v` be a `ρ × κ` matrix over `O`,
`p_i = frame_(g_i)(a_i)` labels with step lattices `Λ(p_i)`, `X` the box of the `Λ_n(p_i)` (the
lattice `A_n` of the product `A` of the steps), and `D` the box of the lattices `U(q_j)` of labels
`q_j = (y_j, γ_j)` with `B_n ≤ U(q_j)`. Then the number of conditions
`cond(A_n; v, D) = val(vA_n + D) − val D` is
`lim_(t→∞) (f([[1; v] | 1], (0, (t·p, q))) − f([1 | 1], (0, t·p))) − Σ_j γ_j`, and so does not
depend on the realisation. -/
theorem tendsto_vol_sub_vol_of_isWindowLimit (R : Realisation.{u, v, w} f) {κ ρ : Type}
    [Fintype κ] [Fintype ρ] [DecidableEq κ] [DecidableEq ρ] (v : Matrix ρ κ O)
    (g : κ → Equiv.Perm A.Space) (I : κ → Finset A.Coord) (hg : ∀ i, A.IsRenamingOn (I i) (g i))
    (a : κ → (A.Coord →₀ ℝ) × ℝ) (S : κ → ℕ → R.C.Object Unit)
    (hS : ∀ i, R.IsWindowLimit (g i) (I i) (hg i) (a i) (S i)) (q : ρ → A.PathLabel) (n : ℕ)
    (hq : ∀ j, (1 : Matrix Unit Unit O) ∈ R.C.homSet (R.depthBall n) (R.U (q j)))
    (X : R.C.Object κ) (hX : R.C.IsBox (fun i => S i n) X) (D : R.C.Object ρ)
    (hD : R.C.IsBox (R.U ∘ q) D) :
    Tendsto (fun t : NNReal =>
        f.vol (Matrix.fromCols (Matrix.fromRows (1 : Matrix κ κ O) v) 1)
            (Sum.elim (fun _ => A.zeroLabel 0)
              (Sum.elim (fun i => A.frameLabel (g i) (I i) (hg i) ((t : ℝ) • a i)) q)) -
          f.vol (Matrix.fromCols (1 : Matrix κ κ O) 1)
            (Sum.elim (fun _ => A.zeroLabel 0)
              (fun i => A.frameLabel (g i) (I i) (hg i) ((t : ℝ) • a i))) -
          ∑ j, (q j).shift) atTop
      (𝓝 (R.C.value (R.C.relImage v X D) - R.C.value D)) := by
  sorry

/-- README 13.4(b): let `f` be homogeneous, `v` a `ρ × κ` matrix over `O` and `A` the product of
the steps of labels `p_i = frame_(g_i)(a_i)`, with `A_n` the box `X n` of the step lattices
`Λ_n(p_i)`. Let `B n` be the ball `B_n(ρ)`, the box of `#ρ` copies of `B_n`, and `Y` the image
`v·A` of `A` in the module of rays, the limit ray of `n ↦ vA_n + B_n(ρ)`. Then
`cond(A_n; v, B_n(ρ)) = n · dim(v·A)` for every `n`, where `dim(v·A) = val Y_1 + #ρ`. -/
theorem cond_eq_mul_dim_of_isHomogeneous (hf : f.IsHomogeneous) (R : Realisation.{u, v, w} f)
    {κ ρ : Type} [Fintype κ] [Fintype ρ] [DecidableEq κ] [DecidableEq ρ] (v : Matrix ρ κ O)
    (g : κ → Equiv.Perm A.Space) (I : κ → Finset A.Coord) (hg : ∀ i, A.IsRenamingOn (I i) (g i))
    (a : κ → (A.Coord →₀ ℝ) × ℝ) (S : κ → ℕ → R.C.Object Unit)
    (hS : ∀ i, R.IsWindowLimit (g i) (I i) (hg i) (a i) (S i)) (X : ℕ → R.C.Object κ)
    (hX : ∀ n, R.C.IsBox (fun i => S i n) (X n)) (B : ℕ → R.C.Object ρ)
    (hB : ∀ n, R.C.IsBox (fun _ => R.depthBall n) (B n)) (Y : ℕ → R.C.Object ρ)
    (hY : R.IsLimitRayOf B (fun n => R.C.relImage v (X n) (B n)) Y) (n : ℕ) :
    R.C.value (R.C.relImage v (X n) (B n)) - R.C.value (B n) =
      n * (R.C.value (Y 1) + Fintype.card ρ) := by
  sorry

end Realisation

end ConvexLogVolumeFunction

end TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModelsPartII
