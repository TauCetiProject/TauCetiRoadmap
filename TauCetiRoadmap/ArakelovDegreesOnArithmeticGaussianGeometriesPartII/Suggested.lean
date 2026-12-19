module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.Finset
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Module.Equiv.Basic
public import Mathlib.Analysis.Convex.Basic
public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.ModularLattice
public import Mathlib.Order.Sublattice
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.UniformOn
public import Mathlib.RingTheory.Algebraic.Defs
public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
public import Mathlib.Topology.MetricSpace.Basic
public import TauCeti.InformationTheory.LabelEntropy

/-!
# Arakelov degrees on arithmetic Gaussian geometries, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Headline theorems stated here:

* the grid lemma, the lattice core of the box-sum inequality, for every function on a modular
  lattice that is supermodular up to a constant (1.1): `sum_sub_le_sum_gridConvolution`;
* the Gaussian step estimate `D(T) ≤ κ·‖x‖ + δ·log 2` for the discretised and truncated Gaussian
  filtration `T` of a finitely supported filtration `x` (5.2(a), (b)):
  `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.filtrationHeight_trunc_disc_le`;
* the box-sum inequality `D(y ∗ z) + Σ_ℓ log ℓ·sci_ℓ(y, z) ≤ D(y) + D(z) + C·R·log(2R/δ)` for
  finitely step-generated filtrations on a grid and every `C ≥ 24·log 24` (6.3):
  `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.filtrationHeight_supConv_add_le`;
* the invariance estimate
  `−D_ν(y) ≤ 3·B^(3/4)·a·‖y°‖ + C·B^(3/2)·R·log(2 + R·B·a)` on rich alphabets with constant
  invariant filtrations, for every `C ≥ 18·24·log 24 + 33` (7.4):
  `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.neg_changedFiltrationHeight_le`.

Not statable at the pins: the asymptotic place (8.2). Its statement asserts the existence of a
place `(T, r, B, Λ)` for a continuous rank lattice of total rank 1
(LatticeSystemsWithRealScalingAndPlaces 12.2), with the map `cls` into its L² filtrations and the
limits of the word functional of 8.1; neither the pinned Mathlib and Tau Ceti nor the companion
files of the supplier roadmaps have a carrier for places (the closed convex set `B ⊆ X` with its map
`Λ` and their axioms), and the six properties also need the rational degree defects and the row
towers of Layer 2, whose limits along an ultrafilter define the word functional. Stating it would
need a long ad hoc encoding of places, which this file does not attempt.

The statements need these definitions of this roadmap: the filtration height `filtrationHeight`
(3.1), the changed filtration height `changedFiltrationHeight` (3.3), the box defect `boxDefect`
(6.1), the coordinate subgroups `Alphabet.fixingRenamings` (7.1), rich alphabets
`Alphabet.IsRich` and constant invariant filtrations `Alphabet.HasConstantInvariantFiltrations`
(Layer 7), and, from the Conventions, finitely step-generated filtrations
`IsFinitelyStepGenerated`, grids `IsOnGrid`, truncation `filtrationTrunc`, discretisation
`filtrationDisc` and the constant `gaussianStepConstant`.

Conventions of the formal statements:

* The definitions of the supplier roadmaps are restated, since this file cannot import another
  roadmap: those of the companion file of ArakelovDegreesOnArithmeticGaussianGeometries (image
  defects, global image defects and Arakelov degrees), with the carriers it restates from the
  companion file of ArithmeticGaussianGeometriesPartII, and the square-integrable lattices, their
  distance and log index from the companion files of LatticeSystemsWithRealScalingAndPlaces and
  ArithmeticGaussianGeometriesPartII, all with the bodies they have there. The least closed upper
  bound `filtrationLattice`, the pairing `placePairing`, the first moment `firstMoment` and the
  centred norm `centredNorm` are written from the statements of
  LatticeSystemsWithRealScalingAndPlaces 11.2, 12.2, 12.3 and ContinuousRankLatticesAndFiltrations
  4.3, 7.2. Each names the section it comes from.
* `Sub(1)` is carried by the complete lattice `𝔏` with the order isomorphism `e` onto the
  distinguished one-coordinate subspaces; a value `S` of a filtration is read in `V^1` as
  `coordPower (e S) Unit`, and the degree of `S` is `deg Unit` there.
* The ranks are `rank(S) = rel(S^1, 0)`, so `Sub(1)` has total rank 1; the norm `‖x‖` of a
  filtration `x` on `I` is `⟨x, x⟩_I^(1/2)`.
* A change of integral structure is given by its support, a finite set of primes, and by its points
  `n ℓ`, one-coordinate square-integrable lattices of log index `0` at the primes of the support;
  the points off the support play no part.
* The sum over all primes is the `[0, ∞]`-valued sum over `Nat.Primes`; the box-sum inequality
  states that it is finite and reads it as a real number.
* Integer steps within `R ∈ ℕ` is being on the grid `(1, R)`.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set
open scoped ENNReal NNReal

universe u u' v v' w

namespace TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometriesPartII

/-! ## Definitions of the supplier roadmaps -/

/-- ContinuousRankLatticesAndFiltrations, Conventions: the relative rank
`rel(a, b) = val(a) − val(a ⊓ b)`. -/
def relRank {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val a - val (a ⊓ b)

/-- ContinuousRankLatticesAndFiltrations 3.1: an L² filtration of a continuous rank lattice `L`,
taken with its complete-lattice structure, is a decreasing, left-continuous map `x : ℝ → L` with
join `⊤` and meet `⊥` such that `a ↦ a · val (x a)` is integrable on `(0, ∞)` and
`a ↦ a · (val ⊤ − val (x a))` on `(−∞, 0)`. -/
structure IsSquareIntegrableFiltration {L : Type*} [CompleteLattice L] (val : L → ℝ)
    (x : ℝ → L) : Prop where
  antitone : Antitone x
  eq_iInf_lt : ∀ a, x a = ⨅ b ∈ Iio a, x b
  iSup_eq_top : ⨆ a, x a = ⊤
  iInf_eq_bot : ⨅ a, x a = ⊥
  integrableOn_Ioi : IntegrableOn (fun a => a * val (x a)) (Ioi 0)
  integrableOn_Iio : IntegrableOn (fun a => a * (val ⊤ - val (x a))) (Iio 0)

/-- ContinuousRankLatticesAndFiltrations 5.1: the L² distance
`d(x, y) = (2 ∫_0^∞ [I(x, y, r) + I(y, x, r)] dr)^(1/2)`, where
`I(x, y, r) = ∫ rel(x_a, y_(a − r)) da`. -/
def filtrationDist {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((∫ a, relRank val (x a) (y (a - r))) + ∫ a, relRank val (y a) (x (a - r))))

/-- ContinuousRankLatticesAndFiltrations, Conventions: a `κ × ι` matrix `t` over `R` acts on
`W^ι` by `(t · x)_k = Σ_i t_(k i) • x_i`. -/
def matrixAct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    [Fintype ι] (t : Matrix κ ι R) : (ι → W) →ₗ[R] (κ → W) :=
  LinearMap.pi fun k => ∑ i, t k i • LinearMap.proj i

/-- ContinuousRankLatticesAndFiltrations 9.1: a family `D ι` of submodules of `W^ι`, one for each
finite type `ι`, is a submodule system if it contains `0` and is closed under intersections, sums,
and images and preimages under matrices over `R`. -/
structure IsSubmoduleSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Prop where
  zero_mem : ∀ (ι : Type) [Finite ι], ⊥ ∈ D ι
  inf_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊓ B ∈ D ι
  sup_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊔ B ∈ D ι
  image_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → A.map (matrixAct t) ∈ D κ
  preimage_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → B.comap (matrixAct t) ∈ D ι

/-- ContinuousRankLatticesAndFiltrations 10.1: a relative size `rel` on a submodule system `D`, with
values in `[0, ∞]`, makes it a measured system if `rel(A, B) = 0` for `A ⊆ B`,
`rel(A, A ∩ B) = rel(A, B)`, `rel(A, C) = rel(A, B) + rel(B, C)` for `C ⊆ B ⊆ A`, and
`rel(tA + E, E) = rel(A, t⁻¹E)` for every matrix `t`. -/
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

/-- ContinuousRankLatticesAndFiltrations 10.1: a finite-mass system is a measured system that is
complete (increasing sequences of bounded relative size have a distinguished upper limit, and
dually), strict (`rel(A, B) = 0` forces `A ⊆ B`), and of finite mass (`rel(W, 0) < ∞` in one
coordinate). -/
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

/-- ContinuousRankLatticesAndFiltrations 10.1: a measured system is complete (increasing sequences
of bounded relative size have a distinguished upper limit, and dually) and strict
(`rel(A, B) = 0` forces `A ⊆ B`); its mass may be infinite. -/
structure IsStrictCompleteSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsMeasuredSystem D rel where
  complete_up : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Monotone A → (⨆ n, rel ι (A n) (A 0)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι (A n) B = 0) ∧ Tendsto (fun n => rel ι B (A n)) atTop (𝓝 0)
  complete_down : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Antitone A → (⨆ n, rel ι (A 0) (A n)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι B (A n) = 0) ∧ Tendsto (fun n => rel ι (A n) B) atTop (𝓝 0)
  strict : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A B = 0 → A ≤ B

/-- ContinuousRankLatticesAndFiltrations 7.1: the sup-convolution
`(x ∗ y)_c = ⨅_(c' < c) ⨆_b (x_b ⊓ y_(c' − b))`. -/
def supConv {L : Type*} [CompleteLattice L] (x y : ℝ → L) : ℝ → L :=
  fun c => ⨅ c' ∈ Iio c, ⨆ b, x b ⊓ y (c' - b)

/-- ContinuousRankLatticesAndFiltrations 3.2: the constant filtration `const_c`, which is `⊤` for
`a ≤ c` and `⊥` for `a > c`. -/
def constFiltration {L : Type*} [Lattice L] [BoundedOrder L] (c : ℝ) : ℝ → L :=
  fun a => if a ≤ c then ⊤ else ⊥

/-- ContinuousRankLatticesAndFiltrations 3.3(b): the dilation `t·x`, with `(t·x)_a = x_(a/t)` for
`t > 0` and `0·x = const_0`. -/
def filtrationDilation {L : Type*} [Lattice L] [BoundedOrder L] (t : ℝ≥0) (x : ℝ → L) : ℝ → L :=
  fun a => if t = 0 then constFiltration 0 a else x (a / t)

/-- RealisationOfMatrixRankFunctionals 1.3: the column span `v[U] = Σ_i v_i · U_i ⊆ W^κ` of a
family `U` of submodules of `W` under a `κ × ι` matrix `v`, where
`v_i · U_i = {(v_(k i) • w)_k : w ∈ U_i}` is the column image of `U_i` under the `i`-th column of
`v`. -/
def colSpan {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (U : ι → Submodule R W) (v : Matrix κ ι R) : Submodule R (κ → W) :=
  ⨆ i, (U i).map (LinearMap.pi fun k => v k i • LinearMap.id)

/-- ContinuousRankLatticesAndFiltrations 9.4: the family generated by a set `𝒰` of
one-coordinate subspaces: the least family that contains `U^1` for every `U ∈ 𝒰` and `0`, and is
closed under intersections, sums, images and preimages. -/
def generatedFamily {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (𝒰 : Set (Submodule R W)) (ι : Type) : Set (Submodule R (ι → W)) :=
  {S | ∀ 𝒲 : (κ : Type) → Set (Submodule R (κ → W)), IsSubmoduleSystem 𝒲 →
    (∀ U ∈ 𝒰, Submodule.pi Set.univ (fun _ : Unit => U) ∈ 𝒲 Unit) → S ∈ 𝒲 ι}

/-- ContinuousRankLatticesAndFiltrations 12.5: the family generated by `𝒰` is dense in the system
for the rank distance `rel(S, T) + rel(T, S)`: every distinguished subspace of every `W^ι` is a
rank-distance limit of members of the family. -/
def IsRankDense {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (𝒰 : Set (Submodule R W)) : Prop :=
  ∀ (ι : Type) [Finite ι], ∀ S ∈ D ι, ∀ ε : ℝ≥0∞, 0 < ε →
    ∃ T ∈ generatedFamily 𝒰 ι, rel ι S T + rel ι T S < ε

/-- ContinuousRankLatticesAndFiltrations 9.3: a family of maps `φ ι` from submodules of `W^ι` to
submodules of `W'^ι` is a morphism of the submodule systems `D → D'` if it maps distinguished
subspaces to distinguished subspaces, is a bounded-lattice homomorphism on them, and commutes with
images and preimages under matrices. -/
structure IsSystemHom {R : Type u} {W : Type v} {W' : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] [AddCommGroup W'] [Module R W'] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (D' : (ι : Type) → Set (Submodule R (ι → W')))
    (φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop where
  mapsTo : ∀ {ι : Type} [Finite ι] {A}, A ∈ D ι → φ ι A ∈ D' ι
  map_bot : ∀ (ι : Type) [Finite ι], φ ι ⊥ = ⊥
  map_top : ∀ (ι : Type) [Finite ι], φ ι ⊤ = ⊤
  map_inf : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → φ ι (A ⊓ B) = φ ι A ⊓ φ ι B
  map_sup : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → φ ι (A ⊔ B) = φ ι A ⊔ φ ι B
  map_image : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → φ κ (A.map (matrixAct t)) = (φ ι A).map (matrixAct t)
  map_preimage : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → φ ι (B.comap (matrixAct t)) = (φ κ B).comap (matrixAct t)

/-- ContinuousRankLatticesAndFiltrations 12.1: an action of the group `{g | P g}` on a finite-mass
system by rank-preserving morphisms: each `φ g` is a morphism of the system to itself that
preserves rank, `φ 1` is the identity and `φ (g h) = φ g ∘ φ h` on distinguished subspaces. -/
structure IsRankPreservingAction {G : Type*} [Group G] (P : G → Prop) {R : Type u} {W : Type v}
    [CommRing R] [AddCommGroup W] [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (φ : G → (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W)) : Prop where
  isSystemHom : ∀ g, P g → IsSystemHom D D (φ g)
  rel_bot_eq : ∀ g, P g → ∀ (ι : Type) [Finite ι], ∀ S ∈ D ι, rel ι (φ g ι S) ⊥ = rel ι S ⊥
  map_one : ∀ (ι : Type) [Finite ι], ∀ S ∈ D ι, φ 1 ι S = S
  map_mul : ∀ g h, P g → P h → ∀ (ι : Type) [Finite ι], ∀ S ∈ D ι,
    φ (g * h) ι S = φ g ι (φ h ι S)

/-- LatticeSystemsWithRealScalingAndPlaces Conventions and ContinuousRankLatticesAndFiltrations 9.2:
the power `o^ι = {x ∈ W^ι : x_i ∈ o for every i}` of a submodule `o` of `W`. -/
def coordPower {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (o : Submodule R W) (ι : Type) : Submodule R (ι → W) :=
  Submodule.pi Set.univ fun _ => o

/-- LatticeSystemsWithRealScalingAndPlaces Conventions and ContinuousRankLatticesAndFiltrations 9.2:
the direct sum `A ⊕ B ⊆ W^(ι ⊕ κ)` of `A ⊆ W^ι` and `B ⊆ W^κ`. -/
def coordSum {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type}
    (A : Submodule R (ι → W)) (B : Submodule R (κ → W)) : Submodule R (ι ⊕ κ → W) :=
  A.comap (LinearMap.funLeft R W Sum.inl) ⊓ B.comap (LinearMap.funLeft R W Sum.inr)

/-- LatticeSystemsWithRealScalingAndPlaces 3.1: a lattice system over `R` is a complete strict
measured submodule system with the unit lattice `o` (axiom (L1): `o^1` is a lattice, hence
distinguished), sublattices `L ι` of lattices containing `o^ι` at finite relative size from it (L2),
closed under the operations of (L3) and under limits (L4), and a flow `shift` of order automorphisms
of each `L ι` preserving `rel` (L5), with `o^ι ⊆ shift_s(o^ι)` of relative size `s · card ι` for
`s ≥ 0` (L6), commuting with the operations (L7). -/
structure IsLatticeSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) : Prop
    extends IsStrictCompleteSystem D rel where
  lattices_subset : ∀ (ι : Type) [Finite ι], L ι ⊆ D ι
  coordPower_mem : ∀ (ι : Type) [Finite ι], coordPower o ι ∈ L ι
  inf_mem_lattices : ∀ {ι : Type} [Finite ι] {A B}, A ∈ L ι → B ∈ L ι → A ⊓ B ∈ L ι
  sup_mem_lattices : ∀ {ι : Type} [Finite ι] {A B}, A ∈ L ι → B ∈ L ι → A ⊔ B ∈ L ι
  rel_coordPower_lt_top : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → rel ι A (coordPower o ι) < ∞
  rel_coordPower_lt_top' : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → rel ι (coordPower o ι) A < ∞
  inf_comap_mem_lattices : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ L ι →
    B ∈ L κ → A ⊓ B.comap (matrixAct t) ∈ L ι
  map_sup_mem_lattices : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ L ι →
    B ∈ L κ → A.map (matrixAct t) ⊔ B ∈ L κ
  coordSum_mem : ∀ {ι κ : Type} [Finite ι] [Finite κ] {A B}, A ∈ L ι → B ∈ L κ →
    coordSum A B ∈ L (ι ⊕ κ)
  map_mem_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ {A}, A ∈ L ι →
      A.map (matrixAct t) ∈ L κ
  comap_mem_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ {A}, A ∈ L ι →
      A.comap (matrixAct s) ∈ L κ
  mem_of_tendsto : ∀ {ι : Type} [Finite ι] {B} (A : ℕ → Submodule R (ι → W)), B ∈ D ι →
    (∀ n, A n ∈ L ι) → Tendsto (fun n => rel ι (A n) B + rel ι B (A n)) atTop (𝓝 0) → B ∈ L ι
  shift_mem : ∀ {ι : Type} [Finite ι] (s : ℝ) {A}, A ∈ L ι → shift ι s A ∈ L ι
  shift_zero : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → shift ι 0 A = A
  shift_add_apply : ∀ {ι : Type} [Finite ι] (s t : ℝ) {A}, A ∈ L ι →
    shift ι (s + t) A = shift ι s (shift ι t A)
  shift_le_shift_iff : ∀ {ι : Type} [Finite ι] (s : ℝ) {A B}, A ∈ L ι → B ∈ L ι →
    (shift ι s A ≤ shift ι s B ↔ A ≤ B)
  rel_shift : ∀ {ι : Type} [Finite ι] (s : ℝ) {A B}, A ∈ L ι → B ∈ L ι →
    rel ι (shift ι s A) (shift ι s B) = rel ι A B
  coordPower_le_shift : ∀ (ι : Type) [Finite ι] {s : ℝ}, 0 ≤ s →
    coordPower o ι ≤ shift ι s (coordPower o ι)
  rel_shift_coordPower : ∀ (ι : Type) [Finite ι] {s : ℝ}, 0 ≤ s →
    rel ι (shift ι s (coordPower o ι)) (coordPower o ι) = ENNReal.ofReal (s * Nat.card ι)
  shift_map_sup_eq : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) (u : ℝ) {A B},
    A ∈ L ι → B ∈ L κ →
      shift κ u (A.map (matrixAct t) ⊔ B) = (shift ι u A).map (matrixAct t) ⊔ shift κ u B
  shift_inf_comap_eq : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) (u : ℝ) {A B},
    A ∈ L ι → B ∈ L κ →
      shift ι u (A ⊓ B.comap (matrixAct t)) = shift ι u A ⊓ (shift κ u B).comap (matrixAct t)
  shift_map_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ (u : ℝ) {A}, A ∈ L ι →
      shift κ u (A.map (matrixAct t)) = (shift ι u A).map (matrixAct t)
  shift_comap_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ (u : ℝ) {A}, A ∈ L ι →
      shift κ u (A.comap (matrixAct s)) = (shift ι u A).comap (matrixAct s)
  shift_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] (u : ℝ) {A B}, A ∈ L ι → B ∈ L κ →
    shift (ι ⊕ κ) u (coordSum A B) = coordSum (shift ι u A) (shift κ u B)

/-- LatticeSystemsWithRealScalingAndPlaces 4.1: a closed system over `R` is a lattice system with
sublattices `C ι` of closed subspaces containing the lattices and `0`, closed under images, under
`S ∩ t⁻¹B` for closed `B` and under direct sums (C1), and a scaling flow `scale` preserving closed
subspaces, equal to `shift (−t)` on lattices and shrinking closed subspaces for `t ≥ 0` (C2), with
the identities of (C3), lattice truncations (C4), relative sizes computed by truncations (C5),
gluing of compatible truncations (C6) and the convergence of lattices to `o^ι` under the flow (C7).
-/
structure IsClosedSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) : Prop
    extends IsLatticeSystem D rel o L shift where
  closed_subset : ∀ (ι : Type) [Finite ι], C ι ⊆ D ι
  lattices_subset_closed : ∀ (ι : Type) [Finite ι], L ι ⊆ C ι
  bot_mem_closed : ∀ (ι : Type) [Finite ι], ⊥ ∈ C ι
  closed_inf_mem : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι → S ⊓ S' ∈ C ι
  closed_sup_mem : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι → S ⊔ S' ∈ C ι
  closed_map_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S}, S ∈ C ι →
    S.map (matrixAct t) ∈ C κ
  closed_inf_comap_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S B},
    S ∈ C ι → B ∈ C κ → S ⊓ B.comap (matrixAct t) ∈ C ι
  closed_coordSum_mem : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S B}, S ∈ C ι → B ∈ C κ →
    coordSum S B ∈ C (ι ⊕ κ)
  scale_mem : ∀ {ι : Type} [Finite ι] (t : ℝ) {S}, S ∈ C ι → scale ι t S ∈ C ι
  scale_eq_shift : ∀ {ι : Type} [Finite ι] (t : ℝ) {A}, A ∈ L ι → scale ι t A = shift ι (-t) A
  scale_le_self : ∀ {ι : Type} [Finite ι] {t : ℝ} {S}, 0 ≤ t → S ∈ C ι → scale ι t S ≤ S
  scale_sup_scale_coordPower : ∀ {ι : Type} [Finite ι] (t φ : ℝ) {S}, S ∈ C ι →
    scale ι t S ⊔ scale ι φ (coordPower o ι) = scale ι t (S ⊔ scale ι (φ - t) (coordPower o ι))
  trunc_mem : ∀ {ι : Type} [Finite ι] (φ : ℝ) {S}, S ∈ C ι →
    S ⊔ scale ι φ (coordPower o ι) ∈ L ι
  rel_eq_iSup : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    rel ι S S' = ⨆ n : ℕ, rel ι (S ⊔ S' ⊔ scale ι n (coordPower o ι))
      (S' ⊔ scale ι n (coordPower o ι))
  exists_trunc_eq : ∀ {ι : Type} [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ L ι) →
    (∀ n : ℕ, A n = A (n + 1) ⊔ scale ι n (coordPower o ι)) →
      ∃ S ∈ C ι, ∀ n : ℕ, S ⊔ scale ι n (coordPower o ι) = A n
  tendsto_rel_scale : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι →
    Tendsto (fun φ : ℝ => rel ι A (scale ι (-φ) (coordPower o ι)) +
      rel ι (scale ι φ (coordPower o ι)) A) atTop (𝓝 0)

/-- LatticeSystemsWithRealScalingAndPlaces 4.2: `S` is pure if it is closed, `S ⊆ o^ι`, and
`S ∩ scale_t(o^ι) = scale_t(S)` for every `t ≥ 0`. -/
def IsPureSubspace {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W))) (o : Submodule R W)
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (ι : Type)
    (S : Submodule R (ι → W)) : Prop :=
  S ∈ C ι ∧ S ≤ coordPower o ι ∧ ∀ t : ℝ, 0 ≤ t → S ⊓ scale ι t (coordPower o ι) = scale ι t S

/-- LatticeSystemsWithRealScalingAndPlaces 4.2: the local rank `lr(S) = rel(S, scale_1(o^ι))` of a
closed `S ⊆ o^ι`. -/
def closedLocalRank {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (ι : Type) (S : Submodule R (ι → W)) : ℝ :=
  (rel ι S (scale ι 1 (coordPower o ι))).toReal

/-- LatticeSystemsWithRealScalingAndPlaces 4.2: the `v`-scalar condition: `v` is additive on nonzero
integers, and `q · S = scale_(v(q))(S)` for every closed `S` and every integer `q ≠ 0`, acting
through `ℤ → R`. -/
def IsScalarCondition {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (v : ℤ → ℝ) : Prop :=
  (∀ q q' : ℤ, q ≠ 0 → q' ≠ 0 → v (q * q') = v q + v q') ∧
    ∀ (ι : Type) [Finite ι] (q : ℤ), q ≠ 0 → ∀ S ∈ C ι,
      S.map ((q : R) • (LinearMap.id : (ι → W) →ₗ[R] (ι → W))) = scale ι (v q) S

/-- EntropyProfilesAndGaussianModels 1.1: a coordinate alphabet: a type of coordinates with an
alphabet `Fin (card n)` of at least two letters at each coordinate `n`. -/
structure Alphabet where
  /-- The coordinates. -/
  Coord : Type u
  /-- The number of letters at each coordinate. -/
  card : Coord → ℕ
  two_le_card : ∀ n, 2 ≤ card n

namespace Alphabet

/-- EntropyProfilesAndGaussianModels 1.1: every coordinate has the letter `0`. -/
instance (A : Alphabet.{u}) (n : A.Coord) : NeZero (A.card n) :=
  ⟨by have := A.two_le_card n; omega⟩

/-- EntropyProfilesAndGaussianModels 1.1: the sample space `Ω = ∏_n Fin (card n)`. -/
abbrev Space (A : Alphabet.{u}) : Type u :=
  (n : A.Coord) → Fin (A.card n)

/-- EntropyProfilesAndGaussianModels 1.1: the finite product `Ω_I = ∏_(n ∈ I) Fin (card n)`. -/
abbrev Block (A : Alphabet.{u}) (I : Finset A.Coord) : Type u :=
  (n : I) → Fin (A.card n)

/-- EntropyProfilesAndGaussianModels 1.1: the extension by zero `ext : Ω_I → Ω`, equal to `a` on
`I` and to `0` off `I`. -/
def zeroExtend (A : Alphabet.{u}) (I : Finset A.Coord) (a : A.Block I) : A.Space := by
  classical
  exact fun n => if h : n ∈ I then a ⟨n, h⟩ else 0

/-- EntropyProfilesAndGaussianModels 1.2: the coordinate partition `π_I`: two points are related
when they agree on `I`. -/
def agreeOn (A : Alphabet.{u}) (I : Finset A.Coord) : Setoid A.Space :=
  Setoid.ker fun (ω : A.Space) (n : I) => ω n

/-- EntropyProfilesAndGaussianModels 1.2: the partition `π^I`: two points are related when they
agree off `I`. -/
def agreeOff (A : Alphabet.{u}) (I : Finset A.Coord) : Setoid A.Space :=
  Setoid.ker fun (ω : A.Space) (n : {n // n ∉ I}) => ω n

/-- EntropyProfilesAndGaussianModels 3.1: `H(I) = Σ_(n ∈ I) log card(n)`, in nats. -/
def fullEntropy (A : Alphabet.{u}) (I : Finset A.Coord) : ℝ :=
  ∑ n ∈ I, Real.log (A.card n)

/-- EntropyProfilesAndGaussianModels 3.1: the entropy `H_I(Y)` of a partition on `I`: the entropy,
under the uniform law of `Ω_I`, of the label sending `a` to its class in the trace of `Y` on the
slice, the partition of `Ω_I` pulled back along the extension by zero. -/
def traceEntropy (A : Alphabet.{u}) (I : Finset A.Coord) (Y : Setoid A.Space) : ℝ := by
  classical
  exact TauCeti.labelEntropy (uniformOn (Set.univ : Set (A.Block I)))
    (fun a => Quotient.mk (Y.comap (A.zeroExtend I)) a)

/-- EntropyProfilesAndGaussianModels 4.1: a path `x : ℝ → Setoid Ω` is a filtration on `I` if it
is increasing, has finitely many values, is constant on an interval `(t − ε, t]` to the left of
every `t`, takes the values `⊥` and `⊤`, is supported on `I` at positive times, and at times
`t ≤ 0` equals its restriction `x_t ⊔ π_I` met with `π^I`. -/
structure IsPartitionFiltration (A : Alphabet.{u}) (I : Finset A.Coord)
    (x : ℝ → Setoid A.Space) : Prop where
  monotone : Monotone x
  finite_range : (range x).Finite
  locally_const_left : ∀ t, ∃ ε > 0, ∀ s ∈ Ioc (t - ε) t, x s = x t
  exists_eq_bot : ∃ t, x t = ⊥
  exists_eq_top : ∃ t, x t = ⊤
  agreeOn_le : ∀ t, 0 < t → A.agreeOn I ≤ x t
  eq_inf_agreeOff : ∀ t, t ≤ 0 → x t = (x t ⊔ A.agreeOn I) ⊓ A.agreeOff I

/-- EntropyProfilesAndGaussianModels 4.1: two paths are on a common chain over `I` if every
restricted level `x_s ⊔ π_I` is comparable with every restricted level `x'_t ⊔ π_I`. -/
def IsOnCommonChain (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : Prop :=
  ∀ s t, x s ⊔ A.agreeOn I ≤ x' t ⊔ A.agreeOn I ∨ x' t ⊔ A.agreeOn I ≤ x s ⊔ A.agreeOn I

/-- EntropyProfilesAndGaussianModels 4.2: the dilation `D_ξ x : t ↦ x_(t/ξ)`. -/
def pathDilation (A : Alphabet.{u}) (ξ : ℝ) (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => x (t / ξ)

/-- EntropyProfilesAndGaussianModels 4.2: the sum of two paths: their join at times `t ≤ 0` and
their meet at times `t > 0`. -/
def pathSum (A : Alphabet.{u}) (x x' : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then x t ⊔ x' t else x t ⊓ x' t

/-- EntropyProfilesAndGaussianModels 2.1: a renaming on `I`: a permutation of `Ω` that fixes the
coordinates off `I` and maps points that agree on `I` to points that agree on `I`. -/
def IsRenamingOn (A : Alphabet.{u}) (I : Finset A.Coord) (g : Equiv.Perm A.Space) : Prop :=
  (∀ ω n, n ∉ I → g ω n = ω n) ∧ ∀ ω ω', (∀ n ∈ I, ω n = ω' n) → ∀ n ∈ I, g ω n = g ω' n

/-- EntropyProfilesAndGaussianModels 5.1: the entropy quantile
`q_x(h) = sup {t : H_I(x_t ⊔ π_I) ≥ h}`. -/
def profileQuantile (A : Alphabet.{u}) (I : Finset A.Coord) (x : ℝ → Setoid A.Space) (h : ℝ) :
    ℝ :=
  sSup {t | h ≤ A.traceEntropy I (x t ⊔ A.agreeOn I)}

/-- EntropyProfilesAndGaussianModels 5.3: the profile pairing
`⟨x, x'⟩_I = ∫_0^(H(I)) q_x q_x' dh`. -/
def profilePairing (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : ℝ :=
  ∫ h in Ioc 0 (A.fullEntropy I), A.profileQuantile I x h * A.profileQuantile I x' h

end Alphabet

/-- EntropyProfilesAndGaussianModels, Conventions: the distinguished one-coordinate subspaces of a
submodule system, the submodules `V` of `W` whose power `V^1` is distinguished, ordered by
inclusion. -/
abbrev DistOneCoord {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Type v :=
  {V : Submodule R W // Submodule.pi Set.univ (fun _ : Unit => V) ∈ D Unit}

/-- EntropyProfilesAndGaussianModels, Conventions: the rank `rel(V^1, 0)` of a one-coordinate
subspace `V`, as a real number. -/
def oneCoordRank {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) (V : Submodule R W) :
    ℝ :=
  (rel Unit (Submodule.pi Set.univ fun _ : Unit => V) ⊥).toReal

/-- EntropyProfilesAndGaussianModels 7.1 (with ContinuousRankLatticesAndFiltrations 9.2): the
rectangle product `S ⊠ T ⊆ W^(ι × κ)` of `S ⊆ W^ι` and `T ⊆ W^κ`, the arrays all of whose columns
lie in `S` and all of whose rows lie in `T`. -/
def rectangleProduct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (S : Submodule R (ι → W)) (T : Submodule R (κ → W)) : Submodule R (ι × κ → W) :=
  (⨅ k, S.comap (LinearMap.pi fun i => LinearMap.proj (R := R) (φ := fun _ : ι × κ => W) (i, k))) ⊓
    ⨅ i, T.comap (LinearMap.pi fun k => LinearMap.proj (R := R) (φ := fun _ : ι × κ => W) (i, k))

/-- EntropyProfilesAndGaussianModels 7.1: two families are independent if
`rank(S ⊠ T) = rank(S) · rank(T)` for all finite `ι, κ`, all `S ∈ 𝒲(ι)` and all `T ∈ 𝒲'(κ)`. -/
def AreIndependentClasses {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (𝒲 𝒲' : (ι : Type) → Set (Submodule R (ι → W))) : Prop :=
  ∀ (ι κ : Type) [Finite ι] [Finite κ], ∀ S ∈ 𝒲 ι, ∀ T ∈ 𝒲' κ,
    rel (ι × κ) (rectangleProduct S T) ⊥ = rel ι S ⊥ * rel κ T ⊥

/-- EntropyProfilesAndGaussianModels 10.1: a map `F` from paths to filtrations of a lattice with
rank `val` has the Gaussian chain law for `Q` if, for all `x, x'` with `Q(x)`, `Q(x')` that are
filtrations on `I` on a common chain over `I`, and all reals `p, q, r` with `p² = ⟨x, x⟩_I`,
`pq = ⟨x, x'⟩_I` and `q² + r² = ⟨x', x'⟩_I`, the joint step ranks are the Gaussian quadrant
probabilities `rank((F x)_a ⊓ (F x')_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for independent standard
normal `Z₁, Z₂`. -/
def Alphabet.IsGaussianOnChains (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    {L : Type*} [Lattice L] (val : L → ℝ) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop :=
  ∀ (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space), Q x → Q x' →
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I x' → A.IsOnCommonChain I x x' →
    ∀ p q r : ℝ, p ^ 2 = A.profilePairing I x x → p * q = A.profilePairing I x x' →
      q ^ 2 + r ^ 2 = A.profilePairing I x' x' → ∀ a b,
        val (F x a ⊓ F x' b) =
          ((gaussianReal 0 1).prod (gaussianReal 0 1)).real
            {w | a ≤ p * w.1 ∧ b ≤ q * w.1 + r * w.2}

namespace Alphabet

/-- EntropyProfilesAndGaussianModels 2.1 and 4.2: the transport `g·x` of a path by a permutation
`g` of `Ω`, levelwise `g·Y = Y.comap g⁻¹`. -/
def pathTransport (A : Alphabet.{u}) (g : Equiv.Perm A.Space) (x : ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => (x t).comap g.symm

/-- EntropyProfilesAndGaussianModels 2.1: membership in the renaming group `𝒢`, the permutations
of `Ω` that are renamings on some finite set of coordinates. -/
def IsFiniteRenaming (A : Alphabet.{u}) (g : Equiv.Perm A.Space) : Prop :=
  ∃ I, A.IsRenamingOn I g

/-- EntropyProfilesAndGaussianModels 4.1: a path is finitely supported if it is a filtration on
some finite set of coordinates. -/
def IsFinitelySupported (A : Alphabet.{u}) (x : ℝ → Setoid A.Space) : Prop :=
  ∃ I, A.IsPartitionFiltration I x

/-- EntropyProfilesAndGaussianModels 4.2: the one-step path `F(Y)`, equal to `⊥` for `t ≤ 0`, to
`Y` for `0 < t ≤ 1` and to `⊤` for `t > 1`. -/
def oneStepPath (A : Alphabet.{u}) (Y : Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⊥ else if t ≤ 1 then Y else ⊤

/-- EntropyProfilesAndGaussianModels 4.2: the lift `L^I_ϱ x`, equal to `x^I_(t−ϱ) ⊓ π^I` for
`t ≤ 0` and to `x^I_(t−ϱ)` for `t > 0`, where `x^I_s = x_s ⊔ π_I`. -/
def pathLift (A : Alphabet.{u}) (I : Finset A.Coord) (ϱ : ℝ) (x : ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then (x (t - ϱ) ⊔ A.agreeOn I) ⊓ A.agreeOff I else x (t - ϱ) ⊔ A.agreeOn I

/-- EntropyProfilesAndGaussianModels 4.2: the sum `Σ_j x_j` of a family of paths: the join of the
`x_j(t)` for `t ≤ 0` and their meet for `t > 0`; for the empty family it is `zero`. -/
def pathFamilySum (A : Alphabet.{u}) {ι : Type*} (x : ι → ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⨆ j, x j t else ⨅ j, x j t

/-- EntropyProfilesAndGaussianModels 4.6: a block-copy datum with `numBlocks = m` blocks: pairwise
disjoint finite sets `I_0, …, I_(m−1)`, integers `q_j ≥ 1`, and for each `j` and `k < q_j` an
element `g_jk ∈ 𝒢` and a finite set `I'_jk` with `g_jk·π_(I_j) = π_(I'_jk)` and
`g_jk·π^(I_j) = π^(I'_jk)`, the `I'_jk` pairwise disjoint over all pairs `(j, k)`. -/
structure BlockCopyDatum (A : Alphabet.{u}) where
  /-- The number `m` of blocks. -/
  numBlocks : ℕ
  /-- The blocks `I_j`. -/
  blockSet : Fin numBlocks → Finset A.Coord
  pairwiseDisjoint_blockSet : Pairwise fun j j' => Disjoint (blockSet j) (blockSet j')
  /-- The multiplicities `q_j`. -/
  blockMult : Fin numBlocks → ℕ
  one_le_blockMult : ∀ j, 1 ≤ blockMult j
  /-- The transports `g_jk`. -/
  transportPerm : (j : Fin numBlocks) → Fin (blockMult j) → Equiv.Perm A.Space
  isFiniteRenaming : ∀ j k, A.IsFiniteRenaming (transportPerm j k)
  /-- The copies `I'_jk`. -/
  copySet : (j : Fin numBlocks) → Fin (blockMult j) → Finset A.Coord
  transport_agreeOn : ∀ j k, (A.agreeOn (blockSet j)).comap (transportPerm j k).symm =
    A.agreeOn (copySet j k)
  transport_agreeOff : ∀ j k, (A.agreeOff (blockSet j)).comap (transportPerm j k).symm =
    A.agreeOff (copySet j k)
  pairwiseDisjoint_copySet : Pairwise fun p p' : (Σ j, Fin (blockMult j)) =>
    Disjoint (copySet p.1 p.2) (copySet p'.1 p'.2)

/-- EntropyProfilesAndGaussianModels 4.6: the block power
`pow_c(x) = Σ_j D_(1/√q_j)(Σ_k g_jk·x_j)` of paths `x_0, …, x_(m−1)`. -/
def BlockCopyDatum.blockPower {A : Alphabet.{u}} (c : A.BlockCopyDatum)
    (x : Fin c.numBlocks → ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  A.pathFamilySum fun j => A.pathDilation (1 / Real.sqrt (c.blockMult j))
    (A.pathFamilySum fun k : Fin (c.blockMult j) => A.pathTransport (c.transportPerm j k) (x j))

end Alphabet

/-- EntropyProfilesAndGaussianModels 8.2: a row allocation of `(v, sh)`: a real matrix `w ≥ 0`
vanishing where `v` does, with all row sums `1` and column sums `sh_i`. -/
def IsRowAllocationOf {m n : ℕ} (v : Matrix (Fin m) (Fin n) ℤ) (sh : Fin n → ℝ)
    (w : Matrix (Fin m) (Fin n) ℝ) : Prop :=
  (∀ j i, 0 ≤ w j i) ∧ (∀ j i, v j i = 0 → w j i = 0) ∧ (∀ j, ∑ i, w j i = 1) ∧
    ∀ i, ∑ j, w j i = sh i

/-- EntropyProfilesAndGaussianModels 8.2: `E(v, w) = Σ_(j,i) (w_ji log abs(v_ji) + negMulLog(w_ji))`
over the entries with `v_ji ≠ 0`. -/
def allocationEntropy {m n : ℕ} (v : Matrix (Fin m) (Fin n) ℤ) (w : Matrix (Fin m) (Fin n) ℝ) :
    ℝ :=
  ∑ j, ∑ i, if v j i = 0 then 0 else w j i * Real.log |(v j i : ℝ)| + Real.negMulLog (w j i)

/-- EntropyProfilesAndGaussianModels 10.2: two filtrations have Gaussian quadrant ranks if there
are reals `p, q, r` with `rank(y_a ⊓ y'_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for all `a, b`. -/
def HasGaussianQuadrants {L : Type*} [Lattice L] (val : L → ℝ) (y y' : ℝ → L) : Prop :=
  ∃ p q r : ℝ, ∀ a b, val (y a ⊓ y' b) =
    ((gaussianReal 0 1).prod (gaussianReal 0 1)).real {w | a ≤ p * w.1 ∧ b ≤ q * w.1 + r * w.2}

/-- EntropyProfilesAndGaussianModelsPartII, Conventions: the steps `(F x)_a`, `Q(x)`, `a ∈ ℝ`, of a
map `F` from paths to filtrations of `L ≃o Sub(1)`, as one-coordinate subspaces of `W`; the step
family of `(M, F, Q)` is the family they generate. -/
def Alphabet.stepSet (A : Alphabet.{u}) {R : Type*} {W : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))} {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (Q : (ℝ → Setoid A.Space) → Prop) : Set (Submodule R W) :=
  {U | ∃ x a, Q x ∧ U = e (F x a)}

/-- EntropyProfilesAndGaussianModelsPartII 5.1: a Gaussian geometry over a commutative ring `R`: a
finite-mass system `M` over `R` of mass `1`, a map `F` from paths to L² filtrations of `M`, and an
action `g ↦ φ_g` of `𝒢` on `M` by rank-preserving morphisms, such that for finitely supported
filtrations: (equivariance) `φ_g((F x)_a) = (F(g·x))_a`; (chain) the Gaussian chain law; (normal)
Gaussian quadrant ranks for every pair; (scale) `F(D_ξ x) = ξ·F x` for `ξ > 0`; (add)
`F(x + x') = F x ∗ F x'` on disjoint sets; (lift) `F(L^I_ϱ x) = ϱ·F(F(π_I)) ∗ F x` and (dist lift)
`d(F(L^I_ϱ x), F(L^I_ϱ x')) = d(F x, F x')` for `ϱ ≥ 0` and `x, x'` on `I`; and (power)
`rank Σ_i v_i·(F(pow_c(x_i)))_(a_i) = rank Σ_i v_i·(F(Σ_j x_ij))_(a_i)` for every block-copy datum
`c`, every matrix `v` over `R`, labels `x_ij` on the blocks and levels `a_i`. It is stated, as in
that companion file, on every coordinate alphabet `A`: EntropyProfilesAndGaussianModelsPartII
states 5.1 on the mixed alphabet, and ArithmeticGaussianGeometriesPartII (Conventions) reads its
clauses on every coordinate alphabet. -/
structure Alphabet.IsGaussianGeometry (A : Alphabet.{u}) {R : Type w} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W)) :
    Prop where
  finiteMass : IsFiniteMassSystem D rel
  mass_eq_one : rel Unit ⊤ ⊥ = 1
  sqIntegrable : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x)
  rankPreservingAction : IsRankPreservingAction A.IsFiniteRenaming D rel φ
  equivariant : ∀ (g : Equiv.Perm A.Space) (x : ℝ → Setoid A.Space) (a : ℝ),
    A.IsFiniteRenaming g → A.IsFinitelySupported x →
      φ g Unit (Submodule.pi Set.univ fun _ : Unit => (e (F x a) : Submodule R W)) =
        Submodule.pi Set.univ fun _ : Unit => (e (F (A.pathTransport g x) a) : Submodule R W)
  gaussianOnChains :
    A.IsGaussianOnChains A.IsFinitelySupported (fun S => oneCoordRank rel (e S)) F
  gaussianQuadrants : ∀ x x' : ℝ → Setoid A.Space, A.IsFinitelySupported x →
    A.IsFinitelySupported x' → HasGaussianQuadrants (fun S => oneCoordRank rel (e S)) (F x) (F x')
  apply_pathDilation : ∀ (x : ℝ → Setoid A.Space) (ξ : ℝ≥0), 0 < ξ → A.IsFinitelySupported x →
    F (A.pathDilation ξ x) = filtrationDilation ξ (F x)
  apply_pathSum : ∀ (I I' : Finset A.Coord) (x x' : ℝ → Setoid A.Space), Disjoint I I' →
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I' x' →
      F (A.pathSum x x') = supConv (F x) (F x')
  apply_pathLift : ∀ (I : Finset A.Coord) (x : ℝ → Setoid A.Space) (ϱ : ℝ≥0),
    A.IsPartitionFiltration I x →
      F (A.pathLift I ϱ x) = supConv (filtrationDilation ϱ (F (A.oneStepPath (A.agreeOn I)))) (F x)
  dist_pathLift : ∀ (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) (ϱ : ℝ≥0),
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I x' →
      filtrationDist (fun S => oneCoordRank rel (e S)) (F (A.pathLift I ϱ x))
          (F (A.pathLift I ϱ x')) =
        filtrationDist (fun S => oneCoordRank rel (e S)) (F x) (F x')
  rank_colSpan_blockPower : ∀ (c : A.BlockCopyDatum) (m n : ℕ) (v : Matrix (Fin m) (Fin n) R)
    (x : Fin n → Fin c.numBlocks → ℝ → Setoid A.Space),
    (∀ i j, A.IsPartitionFiltration (c.blockSet j) (x i j)) → ∀ a : Fin n → ℝ,
      rel (Fin m) (colSpan (fun i => (e (F (c.blockPower (x i)) (a i)) : Submodule R W)) v) ⊥ =
        rel (Fin m) (colSpan (fun i => (e (F (A.pathFamilySum (x i)) (a i)) : Submodule R W)) v) ⊥

/-- RealisationOfMatrixRankFunctionalsPartII 3.1: a morphism `Φ : C → C'` of closed systems over
`R`: maps `Φ ι` that send closed subspaces to closed subspaces, preserve `rel` and send `o^ι` to
`o'^ι`, and commute with `+`, with images `S ↦ tS` under matrices over `R`, with
`(S, B) ↦ S ∩ t⁻¹B`, with direct sums and with every `scale_t`, all on closed subspaces. -/
structure IsClosedSystemHom {R : Type u} [CommRing R] {W : Type v} {W' : Type w}
    [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C' : (ι : Type) → Set (Submodule R (ι → W')))
    (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
    (o' : Submodule R W')
    (scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W'))
    (Φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop where
  mapsTo : ∀ (ι : Type) [Finite ι], Set.MapsTo (Φ ι) (C ι) (C' ι)
  rel_apply : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    rel' ι (Φ ι S) (Φ ι S') = rel ι S S'
  apply_coordPower : ∀ (ι : Type) [Finite ι], Φ ι (coordPower o ι) = coordPower o' ι
  apply_sup : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    Φ ι (S ⊔ S') = Φ ι S ⊔ Φ ι S'
  apply_map : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S}, S ∈ C ι →
    Φ κ (S.map (matrixAct t)) = (Φ ι S).map (matrixAct t)
  apply_inf_comap : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S B}, S ∈ C ι →
    B ∈ C κ → Φ ι (S ⊓ B.comap (matrixAct t)) = Φ ι S ⊓ (Φ κ B).comap (matrixAct t)
  apply_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S B}, S ∈ C ι → B ∈ C κ →
    Φ (ι ⊕ κ) (coordSum S B) = coordSum (Φ ι S) (Φ κ B)
  apply_scale : ∀ {ι : Type} [Finite ι] (t : ℝ) {S}, S ∈ C ι →
    Φ ι (scale ι t S) = scale' ι t (Φ ι S)

/-- RealisationOfMatrixRankFunctionalsPartII 3.1: an isomorphism of closed systems: a morphism that
is a bijection from the closed subspaces of `C` onto those of `C'` in every finite set of
coordinates. -/
def IsClosedSystemIso {R : Type u} [CommRing R] {W : Type v} {W' : Type w}
    [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C' : (ι : Type) → Set (Submodule R (ι → W')))
    (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
    (o' : Submodule R W')
    (scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W'))
    (Φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop :=
  IsClosedSystemHom C rel o scale C' rel' o' scale' Φ ∧
    ∀ (ι : Type) [Finite ι], Set.BijOn (Φ ι) (C ι) (C' ι)

/-- ArithmeticGaussianGeometries 2.1: a saturated realisation of a finite-mass system `M` over a
commutative `A`-algebra `K`, read over `A`, in a closed system `T` over `A`: maps `r ι` from the
submodules of `V^ι` to those of `W^ι` that are monotone on distinguished subspaces and satisfy, for
distinguished `S`, `S'`, `S''` and every matrix `t` over `A` (acting on `M` through `A → K`): (R1)
`r S` is pure with `lr(r S) = rank S`; (R2) `r (S ⊕ S') = r S ⊕ r S'`; (R3)
`r (S ∩ t⁻¹S'') = r S ∩ t⁻¹(r S'')`; (R4) `t · r S ⊆ r (t S)`. For `K = A` this is a saturated
realisation of `M` in `T`. -/
structure IsSaturatedRealisation {A : Type u} {K : Type w} [CommRing A] [CommRing K]
    [Algebra A K] {V : Type*} [AddCommGroup V] [Module K V] {W : Type v} [AddCommGroup W]
    [Module A W] (DM : (ι : Type) → Set (Submodule K (ι → V)))
    (relM : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V) → ℝ≥0∞)
    (C : (ι : Type) → Set (Submodule A (ι → W)))
    (rel : (ι : Type) → Submodule A (ι → W) → Submodule A (ι → W) → ℝ≥0∞)
    (o : Submodule A W) (scale : (ι : Type) → ℝ → Submodule A (ι → W) → Submodule A (ι → W))
    (r : (ι : Type) → Submodule K (ι → V) → Submodule A (ι → W)) : Prop where
  apply_mono : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ DM ι → S' ∈ DM ι → S ≤ S' → r ι S ≤ r ι S'
  isPure : ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι → IsPureSubspace C o scale ι (r ι S)
  closedLocalRank_eq : ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι →
    closedLocalRank rel o scale ι (r ι S) = (relM ι S ⊥).toReal
  apply_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S S'}, S ∈ DM ι → S' ∈ DM κ →
    r (ι ⊕ κ) (coordSum S S') = coordSum (r ι S) (r κ S')
  apply_inf_comap : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι A) {S S''},
    S ∈ DM ι → S'' ∈ DM κ →
      r ι (S ⊓ S''.comap (matrixAct (t.map (algebraMap A K)))) =
        r ι S ⊓ (r κ S'').comap (matrixAct t)
  map_le_apply_map : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι A) {S}, S ∈ DM ι →
    (r ι S).map (matrixAct t) ≤ r κ (S.map (matrixAct (t.map (algebraMap A K))))

/-- ArithmeticGaussianGeometriesPartII 4.1: residue data `(N, Φ, φN; red)` over a field `k` of a
Gaussian geometry `(M, F, φ)` over `ℚ` and a saturated realisation `r` of `M`, read over `ℤ`, in a
closed system `T` over `ℤ` with relative size `rel`: a Gaussian geometry `(N, Φ, φN)` over `k` and
maps `red ι` from the submodules of `V^ι` to those of `V'^ι`, sending distinguished subspaces to
distinguished ones and monotone on them, such that for distinguished `S`, `S'`, finitely supported
`x`, real `a`, `g` in the renaming group and integer matrices `t` (acting through `ℤ → ℚ` on `M`,
through `ℤ → k` on `N`): (N1) `rank(red S) = rank S`; (N2) `red((F x)_a) = (Φ x)_a`; (N3)
`red(φ_g S) = φN_g(red S)`; (N4) `red(S ⊕ S') = red S ⊕ red S'`; (N5) `t̄ · red S ⊆ red(t S)` and
`rel_N(red(t S), t̄ · red S) ≤ rel_T(r(t S), t · r S)`, the image defect of `r` at `(t, S)`. -/
structure Alphabet.IsResidueData (A : Alphabet.{u}) {V : Type v} [AddCommGroup V] [Module ℚ V]
    (DM : (ι : Type) → Set (Submodule ℚ (ι → V)))
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V))
    {W : Type w} [AddCommGroup W]
    (rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞)
    (r : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W)) {k : Type*} [Field k]
    {V' : Type*} [AddCommGroup V'] [Module k V'] (DN : (ι : Type) → Set (Submodule k (ι → V')))
    (relN : (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V') → ℝ≥0∞) {𝔏' : Type*}
    [CompleteLattice 𝔏'] (eN : 𝔏' ≃o DistOneCoord DN) (Φ : (ℝ → Setoid A.Space) → ℝ → 𝔏')
    (φN : Equiv.Perm A.Space → (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V'))
    (red : (ι : Type) → Submodule ℚ (ι → V) → Submodule k (ι → V')) : Prop where
  isGaussianGeometry : A.IsGaussianGeometry DN relN eN Φ φN
  mapsTo : ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι → red ι S ∈ DN ι
  apply_mono : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ DM ι → S' ∈ DM ι → S ≤ S' →
    red ι S ≤ red ι S'
  rel_bot_eq : ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι → relN ι (red ι S) ⊥ = relM ι S ⊥
  apply_step : ∀ (x : ℝ → Setoid A.Space) (a : ℝ), A.IsFinitelySupported x →
    red Unit (coordPower (e (F x a) : Submodule ℚ V) Unit) =
      coordPower (eN (Φ x a) : Submodule k V') Unit
  apply_act : ∀ g, A.IsFiniteRenaming g → ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι →
    red ι (φ g ι S) = φN g ι (red ι S)
  apply_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S S'}, S ∈ DM ι → S' ∈ DM κ →
    red (ι ⊕ κ) (coordSum S S') = coordSum (red ι S) (red κ S')
  map_le_apply_map : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι ℤ) {S}, S ∈ DM ι →
    (red ι S).map (matrixAct (t.map (algebraMap ℤ k))) ≤
      red κ (S.map (matrixAct (t.map (algebraMap ℤ ℚ))))
  rel_apply_map_le : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι ℤ) {S}, S ∈ DM ι →
    relN κ (red κ (S.map (matrixAct (t.map (algebraMap ℤ ℚ)))))
        ((red ι S).map (matrixAct (t.map (algebraMap ℤ k)))) ≤
      rel κ (r κ (S.map (matrixAct (t.map (algebraMap ℤ ℚ))))) ((r ι S).map (matrixAct t))

/-- ArithmeticGaussianGeometriesPartII 5.1: an arithmetic Gaussian geometry: a Gaussian geometry
`(M, F, φ)` over `ℚ` such that (A1) the step families of finitely supported filtrations on disjoint
finite sets of coordinates are independent and (A2) the step family is dense for the rank distance;
at every prime `ℓ`, a closed system `T_ℓ` over `ℤ` (A3) with the scalar condition at `ℓ`, `v_ℓ` the
`ℓ`-adic valuation (A5), a saturated realisation `r_ℓ` of `M`, read over `ℤ`, in `T_ℓ` ((A6)–(A11)),
and an action `a^ℓ` of the renaming group on `T_ℓ` by automorphisms ((A12)) with
`a^ℓ_g(r_ℓ S) = r_ℓ(φ_g S)` ((A13)); the prime defect bound (A14): for step subspaces
`U_j = (F x_j)_(b_j)`, an integer `m × n` matrix `v` and `S_0 = ∏_j U_j`, `S_(i+1) = S_i + v_i·W`
with `S_n = W^m`, some row allocation `w` of `[1 | v]` with column sums `rank U_j` and
`rank S_(i+1) − rank S_i` has
`Σ_ℓ log ℓ · Σ_i rel_ℓ(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E([1 | v], w)`; and at every prime `P`,
residue data of `(M, F, φ; T_P, r_P)` over an algebraic closure `k_P` of `F_P` ((A15)–(A21)). The
place at `ℓ` of (A3), (A4), (A7) is the place of the one-coordinate part of `r_ℓ` with `B = X` and
`Λ = n` (LatticeSystemsWithRealScalingAndPlaces 12.2(a)); it is determined by `T_ℓ` and `r_ℓ` and is
not carried as data. The rank identity and the pairing bound apply at `P` to the residue data
`isResidueData P`: they ask for `CharP (k P) P`, which holds because `k P` is a field and a
`ZMod P`-algebra (`charP_of_injective_algebraMap`). -/
structure Alphabet.IsArithmeticGaussianGeometry (A : Alphabet.{u}) {V : Type v}
    [AddCommGroup V] [Module ℚ V] (DM : (ι : Type) → Set (Submodule ℚ (ι → V)))
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V))
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    (D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
    (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
    (o : (ℓ : ℕ) → Submodule ℤ (W ℓ)) (L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
    (shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
    (C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
    (scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
    (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
    (act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ))
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    (DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P)))
    (relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞)
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    (eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P))
    (Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P)
    (φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P))
    (red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)) :
    Prop where
  isGaussianGeometry : A.IsGaussianGeometry DM relM e F φ
  independent_steps : ∀ I I' : Finset A.Coord, Disjoint I I' →
    AreIndependentClasses relM (generatedFamily (A.stepSet e F (A.IsPartitionFiltration I)))
      (generatedFamily (A.stepSet e F (A.IsPartitionFiltration I')))
  rankDense : IsRankDense DM relM (A.stepSet e F A.IsFinitelySupported)
  isClosedSystem : ∀ ℓ : ℕ, ℓ.Prime →
    IsClosedSystem (D ℓ) (rel ℓ) (o ℓ) (L ℓ) (shift ℓ) (C ℓ) (scale ℓ)
  isScalarCondition : ∀ ℓ : ℕ, ℓ.Prime →
    IsScalarCondition (C ℓ) (scale ℓ) fun q => (padicValInt ℓ q : ℝ)
  isSaturatedRealisation : ∀ ℓ : ℕ, ℓ.Prime →
    IsSaturatedRealisation DM relM (C ℓ) (rel ℓ) (o ℓ) (scale ℓ) (r ℓ)
  isClosedSystemIso_act : ∀ ℓ : ℕ, ℓ.Prime → ∀ g, A.IsFiniteRenaming g →
    IsClosedSystemIso (C ℓ) (rel ℓ) (o ℓ) (scale ℓ) (C ℓ) (rel ℓ) (o ℓ) (scale ℓ) (act ℓ g)
  act_one : ∀ ℓ : ℕ, ℓ.Prime → ∀ (ι : Type) [Finite ι], ∀ S ∈ C ℓ ι, act ℓ 1 ι S = S
  act_mul : ∀ ℓ : ℕ, ℓ.Prime → ∀ g h, A.IsFiniteRenaming g → A.IsFiniteRenaming h →
    ∀ (ι : Type) [Finite ι], ∀ S ∈ C ℓ ι, act ℓ (g * h) ι S = act ℓ g ι (act ℓ h ι S)
  act_realisation : ∀ ℓ : ℕ, ℓ.Prime → ∀ g, A.IsFiniteRenaming g → ∀ (ι : Type) [Finite ι],
    ∀ S ∈ DM ι, act ℓ g ι (r ℓ ι S) = r ℓ ι (φ g ι S)
  primeDefect : ∀ (m n : ℕ) (x : Fin m → ℝ → Setoid A.Space),
    (∀ j, A.IsFinitelySupported (x j)) → ∀ (b : Fin m → ℝ) (v : Matrix (Fin m) (Fin n) ℤ)
    (S : Fin (n + 1) → Submodule ℚ (Fin m → V)),
    S 0 = Submodule.pi Set.univ (fun j => (e (F (x j) (b j)) : Submodule ℚ V)) →
    (∀ i : Fin n, S i.succ = S i.castSucc ⊔
      colSpan (fun _ : Unit => (⊤ : Submodule ℚ V)) (Matrix.of fun q (_ : Unit) => (v q i : ℚ))) →
    S (Fin.last n) = ⊤ →
    ∃ w : Matrix (Fin m) (Fin (m + n)) ℝ,
      IsRowAllocationOf
        ((Matrix.fromCols (1 : Matrix (Fin m) (Fin m) ℤ) v).reindex (Equiv.refl _)
          finSumFinEquiv)
        (Fin.append (fun j => oneCoordRank relM (e (F (x j) (b j)))) fun i =>
          (relM (Fin m) (S i.succ) ⊥).toReal - (relM (Fin m) (S i.castSucc) ⊥).toReal) w ∧
      ∑' ℓ : Nat.Primes, ENNReal.ofReal (Real.log ((ℓ : ℕ) : ℝ)) *
          ∑ i : Fin n, rel ℓ (Fin m) (r ℓ (Fin m) (S i.succ))
            (r ℓ (Fin m) (S i.castSucc) ⊔
              colSpan (fun _ : Unit => o ℓ) (Matrix.of fun q (_ : Unit) => v q i)) ≤
        ENNReal.ofReal (allocationEntropy
          ((Matrix.fromCols (1 : Matrix (Fin m) (Fin m) ℤ) v).reindex (Equiv.refl _)
            finSumFinEquiv) w)
  isAlgClosed : ∀ P, IsAlgClosed (k P)
  isAlgebraic : ∀ P : Nat.Primes, Algebra.IsAlgebraic (ZMod P) (k P)
  isResidueData : ∀ P : Nat.Primes,
    A.IsResidueData DM relM e F φ (rel P) (r P) (DN P) (relN P) (eN P) (Φ P) (φN P) (red P)

/-! ## Definitions of ArakelovDegreesOnArithmeticGaussianGeometries -/

/-- ArakelovDegreesOnArithmeticGaussianGeometries Layer 1 (ArithmeticGaussianGeometriesPartII
Layer 3): the image defect `ldef_r(t, S) = rel_T(r(tS), t · r S)` of a `κ × ι` matrix `t` over a
commutative ring `R` on a subspace `S` of `V^ι`, for maps `r` from the subspaces of `V^ι`, over an
`R`-algebra `K`, to those of `W^ι`, over `R`, and the relative size `rel` of the target; `t` acts on
`V^ι` through `R → K`. -/
def imageDefect {R : Type u} {K : Type w} [CommRing R] [CommRing K] [Algebra R K] {V : Type*}
    [AddCommGroup V] [Module K V] {W : Type v} [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (r : (ι : Type) → Submodule K (ι → V) → Submodule R (ι → W)) {ι κ : Type} [Fintype ι]
    (t : Matrix κ ι R) (S : Submodule K (ι → V)) : ℝ≥0∞ :=
  rel κ (r κ (S.map (matrixAct (t.map (algebraMap R K))))) ((r ι S).map (matrixAct t))

/-- ArithmeticGaussianGeometriesPartII 5.1: the global image defect
`gdef(t, S) = Σ_ℓ log ℓ · ldef_ℓ(t, S)` of an integer matrix `t` on a subspace `S` of `V^ι`, the
sum over all primes `ℓ`, taken in `[0, ∞]`, of the image defects of the realisations `r ℓ` in the
systems with relative sizes `rel ℓ`; `t` acts on `V^ι` through `ℤ → ℚ`. -/
def totalImageDefect {V : Type v} [AddCommGroup V] [Module ℚ V] {W : ℕ → Type w}
    [∀ ℓ, AddCommGroup (W ℓ)]
    (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
    (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)) {ι κ : Type}
    [Fintype ι] (t : Matrix κ ι ℤ) (S : Submodule ℚ (ι → V)) : ℝ≥0∞ :=
  ∑' ℓ : Nat.Primes, ENNReal.ofReal (Real.log ((ℓ : ℕ) : ℝ)) * imageDefect (rel ℓ) (r ℓ) t S

/-- ArakelovDegreesOnArithmeticGaussianGeometries 2.1: an Arakelov degree on the data of an
arithmetic Gaussian geometry: a family `deg ι` of real functions on the subspaces of `V^ι` such
that, for all finite `ι`, `κ`, all step-generated `S ⊆ V^ι` and `S' ⊆ V^κ` (members of the family
generated by the steps `(F x)_a`, `x` finitely supported) and every step subspace `U`:
(D1) `gdef(t, S) < ∞` for every integer matrix `t` with `ι` columns; (D2) `deg S ≤ 0`;
(D3) `deg(S ⊕ S') = deg S + deg S'`; (D4) `deg(e · S) = deg S` for every bijection `e : ι ≃ κ`,
where `e · S = {y | y ∘ e ∈ S}`; (D5) `deg(g · S) = deg S` for `g` in the renaming group;
(D6) `deg U ≥ −h(rank U)`, `h` the binary entropy; (D7) for an integer `κ × ι` matrix `g`
injective on integer vectors,
`deg(gS) ≥ deg S + gdef(g, S) − rank S · log max(g) − cost(g)`, with `max(g)` the largest absolute
entry and `cost(g) = Σ_k log(1 + n_k(g))`, `n_k(g)` the number of nonzero entries of row `k`; (D8)
for step-generated `S ⊆ V^(ι ⊕ κ)`,
`deg(pr S) + deg(flat S) ≥ deg S + gdef(pr, S) − card(ι ⊕ κ) · log 2`, where `pr` is the projection
onto the `ι` coordinates and `flat S = {y | (0, y) ∈ S}`. Nothing is asked off the step-generated
subspaces. -/
structure Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree (A : Alphabet.{u})
    {V : Type v} [AddCommGroup V] [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V))
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
    (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
    (deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ) : Prop where
  totalImageDefect_ne_top : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι ℤ) {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι → totalImageDefect rel r t S ≠ ⊤
  deg_nonpos : ∀ {ι : Type} [Finite ι] {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι → deg ι S ≤ 0
  deg_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S S'},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι →
    S' ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) κ →
      deg (ι ⊕ κ) (coordSum S S') = deg ι S + deg κ S'
  deg_relabel : ∀ {ι κ : Type} [Finite ι] [Finite κ] (σ : ι ≃ κ) {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι →
      deg κ (S.comap (LinearMap.funLeft ℚ V σ)) = deg ι S
  deg_act : ∀ g, A.IsFiniteRenaming g → ∀ {ι : Type} [Finite ι] {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι → deg ι (φ g ι S) = deg ι S
  neg_binEntropy_le_deg : ∀ (x : ℝ → Setoid A.Space) (a : ℝ), A.IsFinitelySupported x →
    -Real.binEntropy (oneCoordRank relM (e (F x a))) ≤
      deg Unit (coordPower (e (F x a) : Submodule ℚ V) Unit)
  deg_map_ge : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (g : Matrix κ ι ℤ),
    Function.Injective g.mulVec → ∀ {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι →
      deg ι S + (totalImageDefect rel r g S).toReal -
          (relM ι S ⊥).toReal *
            Real.log ((Finset.univ.sup fun p : κ × ι => (g p.1 p.2).natAbs : ℕ) : ℝ) -
          ∑ k, Real.log (1 + ((Finset.univ.filter fun i => g k i ≠ 0).card : ℝ)) ≤
        deg κ (S.map (matrixAct (g.map (algebraMap ℤ ℚ))))
  deg_cut : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    {S : Submodule ℚ (ι ⊕ κ → V)},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) (ι ⊕ κ) →
      deg (ι ⊕ κ) S + (totalImageDefect rel r (Matrix.fromCols (1 : Matrix ι ι ℤ) 0) S).toReal -
          (Fintype.card (ι ⊕ κ) : ℝ) * Real.log 2 ≤
        deg ι (S.map (matrixAct (Matrix.fromCols (1 : Matrix ι ι ℚ) 0))) +
          deg κ (S.comap (matrixAct (Matrix.fromRows (0 : Matrix ι κ ℚ) 1)))

/-! ## Definitions of LatticeSystemsWithRealScalingAndPlaces used by the invariance estimate -/

/-- LatticeSystemsWithRealScalingAndPlaces 3.1: the log index
`ind(A) = rel(A, o^ι) − rel(o^ι, A)`. -/
def latticeLogIndex {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (ι : Type) (A : Submodule R (ι → W)) : ℝ :=
  (rel ι A (coordPower o ι)).toReal - (rel ι (coordPower o ι) A).toReal

/-- LatticeSystemsWithRealScalingAndPlaces 3.4: `F` is a point of `X`: a one-coordinate lattice with
`F ⊆ shift_s(F)` for `s ≥ 0` such that `r ↦ rel(F, shift_r o)` and `r ↦ rel(o, shift_r F)` are
integrable on `(0, ∞)`. -/
structure IsSquareIntegrableLattice {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] (L : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (F : Submodule R (Unit → W)) : Prop where
  mem_lattices : F ∈ L Unit
  le_shift : ∀ s : ℝ, 0 ≤ s → F ≤ shift Unit s F
  integrableOn_rel_shift_unit :
    IntegrableOn (fun r => (rel Unit F (shift Unit r (coordPower o Unit))).toReal) (Ioi 0)
  integrableOn_rel_unit_shift :
    IntegrableOn (fun r => (rel Unit (coordPower o Unit) (shift Unit r F)).toReal) (Ioi 0)

/-- LatticeSystemsWithRealScalingAndPlaces 3.4 and 1.4: the distance of `X`,
`d(F, G) = (2 ∫_0^∞ (rel(F, shift_r G) + rel(G, shift_r F)) dr)^(1/2)`. -/
def latticeDist {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (F G : Submodule R (Unit → W)) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((rel Unit F (shift Unit r G)).toReal + (rel Unit G (shift Unit r F)).toReal))

/-- LatticeSystemsWithRealScalingAndPlaces 11.2: the least closed upper bound `n(s)` of the family
`{scale_(−β)(r(s(β))) : β ∈ ℝ}` of one-coordinate closed subspaces, as the infimum of the closed
upper bounds; for an L² filtration of a continuous rank lattice of total rank 1 and a realisation
`r`, that roadmap's 11.2(b) shows that it is closed, so that it is the least closed upper bound. -/
def filtrationLattice {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    {𝔏 : Type*} (r : 𝔏 → Submodule R (Unit → W)) (s : ℝ → 𝔏) : Submodule R (Unit → W) :=
  sInf {U | U ∈ C Unit ∧ ∀ β : ℝ, scale Unit (-β) (r (s β)) ≤ U}

/-- ContinuousRankLatticesAndFiltrations 4.3: the first moment
`m(y) = ∫_(a>0) val(y_a) da − ∫_(a≤0) (val(⊤) − val(y_a)) da` of a filtration `y` of a
lattice with rank `val`, the mean of its rank measure. -/
def firstMoment {𝔏 : Type*} [CompleteLattice 𝔏] (val : 𝔏 → ℝ) (y : ℝ → 𝔏) : ℝ :=
  (∫ a in Ioi 0, val (y a)) - ∫ a in Iic 0, (val ⊤ - val (y a))

/-- ContinuousRankLatticesAndFiltrations 7.2(d): the centred norm `‖y°‖ = d(y°, const_0)` of a
filtration `y`, where `y° = shift_(−m(y))(y)` has value `y_(a + m(y))` at `a`. -/
def centredNorm {𝔏 : Type*} [CompleteLattice 𝔏] (val : 𝔏 → ℝ) (y : ℝ → 𝔏) : ℝ :=
  filtrationDist val (fun a => y (a + firstMoment val y)) (constFiltration 0)

/-- LatticeSystemsWithRealScalingAndPlaces 12.2 and 12.3: the pairing `b_y(n)` of the place of a
realisation `r` with `B = X`: the squared Busemann limit at `n` of the ray `t ↦ n(t·y°)`, which
starts at `o` (`d(o, n(t·y°))² − d(n, n(t·y°))²` divided by `2t`, as `t → ∞`); the limit exists for
every L² filtration `y` and every point `n` of `X` (that roadmap's 12.1). -/
def placePairing {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    {𝔏 : Type*} [CompleteLattice 𝔏] (val : 𝔏 → ℝ) (r : 𝔏 → Submodule R (Unit → W))
    (y : ℝ → 𝔏) (n : Submodule R (Unit → W)) : ℝ :=
  limUnder atTop fun t : ℝ =>
    (latticeDist rel shift (coordPower o Unit)
          (filtrationLattice C scale r fun a => y (a / t + firstMoment val y)) ^ 2 -
        latticeDist rel shift n
          (filtrationLattice C scale r fun a => y (a / t + firstMoment val y)) ^ 2) / (2 * t)

/-! ## Conventions -/

/-- README Conventions, fsg filtrations (ArithmeticGaussianGeometriesPartII 5.1): an L² filtration
`y` of `Sub(1)`, carried by `𝔏 ≃o Sub(1)`, is finitely step-generated if it has finitely many
values and every value is step-generated, that is, its power `(y_a)^1` lies in the family generated
by the steps `(F x)_b` of finitely supported `x`. -/
def IsFinitelyStepGenerated (A : Alphabet.{u}) {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (y : ℝ → 𝔏) : Prop :=
  IsSquareIntegrableFiltration (fun S => oneCoordRank relM (e S)) y ∧ (range y).Finite ∧
    ∀ a, coordPower (e (y a) : Submodule ℚ V) Unit ∈
      generatedFamily (A.stepSet e F A.IsFinitelySupported) Unit

/-- README Conventions, grids: a filtration `y` is on the grid `(δ, R)` if `y_a = y_(δ⌈a/δ⌉)` for
every `a`, `y_(−R) = ⊤` and `y_a = ⊥` for every `a > R`. For `R ∈ ℕ`, being on the grid `(1, R)`
is having integer steps within `R`. -/
def IsOnGrid {𝔏 : Type*} [CompleteLattice 𝔏] (δ R : ℝ) (y : ℝ → 𝔏) : Prop :=
  (∀ a, y a = y (δ * ⌈a / δ⌉)) ∧ y (-R) = ⊤ ∧ ∀ a, R < a → y a = ⊥

/-- ContinuousRankLatticesAndFiltrations 3.3(b): the truncation `trunc_τ(y)` at `τ ≥ 0`, equal to
`⊤` for `a ≤ −τ`, to `y_a` for `−τ < a ≤ τ` and to `⊥` for `a > τ`. -/
def filtrationTrunc {𝔏 : Type*} [CompleteLattice 𝔏] (τ : ℝ) (y : ℝ → 𝔏) : ℝ → 𝔏 :=
  fun a => if a ≤ -τ then ⊤ else if a ≤ τ then y a else ⊥

/-- ContinuousRankLatticesAndFiltrations 3.3(b): the discretisation `disc_(δ,θ)(y)` with mesh
`δ > 0` and offset `θ`, with value `y_(θ + δ⌈(a − θ)/δ⌉)` at `a`. -/
def filtrationDisc {𝔏 : Type*} (δ θ : ℝ) (y : ℝ → 𝔏) : ℝ → 𝔏 :=
  fun a => y (θ + δ * ⌈(a - θ) / δ⌉)

/-- README Conventions, Gaussian law: the constant `κ = ∫_ℝ h(P(Z ≥ u)) du`, where `Z` is a
standard Gaussian variable and `h` the binary entropy; numerically `κ ≈ 1.806`. -/
def gaussianStepConstant : ℝ :=
  ∫ u, Real.binEntropy ((gaussianReal 0 1).real (Ici u))

/-! ## Layer 1: Lattice and metric lemmas -/

/-- README 1.1, the grid lemma: let `L` be a modular lattice with least element, `P` a sublattice
containing `⊥`, and `χ : L → ℝ` with `χ(⊥) = 0` supermodular up to `e` on `P`. Let `Y, Z : ℤ → P`
be decreasing, with `Y_(−r) = Z_(−r)`, every `Y_j ≤ Y_(−r)` and `Z_j ≤ Z_(−r)`, and
`Y_j = Z_j = ⊥` for `j > r`. Then for every `q` with `2r ≤ 2^q` the sum of `χ(Y_i) + χ(Z_i)` over
`−r < i ≤ r`, less `2^q (q + 1) e`, is at most the sum of `χ` at the grid convolution
`(Y ⋆ Z)_i = ⨆_(−r≤j≤r) (Y_j ⊓ Z_(i−j))` over `−2r < i ≤ 2r`. -/
theorem sum_sub_le_sum_gridConvolution {L : Type*} [Lattice L] [OrderBot L] [IsModularLattice L]
    (P : Sublattice L) (hP : ⊥ ∈ P) (χ : L → ℝ) (hχ : χ ⊥ = 0) (e : ℝ)
    (hsup : ∀ a ∈ P, ∀ b ∈ P, χ a + χ b - e ≤ χ (a ⊔ b) + χ (a ⊓ b))
    (r : ℕ) (Y Z : ℤ → L) (hY : Antitone Y) (hZ : Antitone Z) (hYP : ∀ j, Y j ∈ P)
    (hZP : ∀ j, Z j ∈ P) (hYZ : Y (-r) = Z (-r)) (hYle : ∀ j, Y j ≤ Y (-r))
    (hZle : ∀ j, Z j ≤ Z (-r)) (hYbot : ∀ j : ℤ, (r : ℤ) < j → Y j = ⊥)
    (hZbot : ∀ j : ℤ, (r : ℤ) < j → Z j = ⊥) (q : ℕ) (hq : 2 * r ≤ 2 ^ q) :
    ∑ i ∈ Finset.Ioc (-(r : ℤ)) r, (χ (Y i) + χ (Z i)) - 2 ^ q * (q + 1) * e ≤
      ∑ i ∈ Finset.Ioc (-(2 * r : ℤ)) (2 * r),
        χ ((Finset.Icc (-(r : ℤ)) r).sup fun j => Y j ⊓ Z (i - j)) := by
  sorry

/-! ## Layer 3: Filtration heights and changes of integral structure -/

/-- README 3.1: the filtration height `D(y) = −∫ deg(y_a) da` of a filtration `y` of `Sub(1)`,
carried by `𝔏 ≃o Sub(1)`, for a degree `deg` on the subspaces of `V^1`. -/
def filtrationHeight {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))} (deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ)
    {𝔏 : Type*} [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (y : ℝ → 𝔏) : ℝ :=
  -∫ a, deg Unit (coordPower (e (y a) : Submodule ℚ V) Unit)

/-- README 3.3: the changed filtration height
`D_ν(y) = D(y) − Σ_(ℓ ∈ supp ν) log ℓ · b^ℓ_y(n_ℓ)` of a change of integral structure `ν`, given by
its support `supp` and its points `n ℓ`, where `b^ℓ` is the pairing of the place at `ℓ`: the place
of the one-coordinate part of `r_ℓ`, with the rank `rank(V^1)` on `Sub(1)`. -/
def changedFiltrationHeight {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞)
    (deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ) {𝔏 : Type*} [CompleteLattice 𝔏]
    (e : 𝔏 ≃o DistOneCoord DM) {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
    (o : (ℓ : ℕ) → Submodule ℤ (W ℓ))
    (shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
    (C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
    (scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
    (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
    (supp : Finset Nat.Primes) (n : (ℓ : ℕ) → Submodule ℤ (Unit → W ℓ)) (y : ℝ → 𝔏) : ℝ :=
  filtrationHeight deg e y - ∑ ℓ ∈ supp, Real.log ((ℓ : ℕ) : ℝ) *
    placePairing (C ℓ) (rel ℓ) (o ℓ) (shift ℓ) (scale ℓ) (fun S => oneCoordRank relM (e S))
      (fun S => r ℓ Unit (coordPower (e S : Submodule ℚ V) Unit)) y (n ℓ)

/-! ## Layer 5: The Gaussian step estimate -/

/-- README 5.2(a), (b), the Gaussian step estimate: let `deg` be an Arakelov degree on an
arithmetic Gaussian geometry, `x` a filtration on a finite set `I` of coordinates, of norm
`‖x‖ = ⟨x, x⟩_I^(1/2)`, `δ > 0`, `θ ∈ ℝ` and `τ ≥ 0`. The discretised and truncated Gaussian
filtration `T = trunc_τ(disc_(δ,θ)(F x))` is finitely step-generated, and
`D(T) ≤ κ·‖x‖ + δ·log 2`. -/
theorem Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.filtrationHeight_trunc_disc_le
    {A : Alphabet.{u}} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    {D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞}
    {o : (ℓ : ℕ) → Submodule ℤ (W ℓ)} {L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)}
    {act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ)}
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    {DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P))}
    {relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞}
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    {eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P)}
    {Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P}
    {φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P)}
    {red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)}
    (h : A.IsArithmeticGaussianGeometry DM relM e F φ D rel o L shift C scale r act DN relN eN Φ
      φN red)
    {deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ}
    (hdeg : Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree A relM e F φ rel r deg)
    {x : ℝ → Setoid A.Space} {I : Finset A.Coord} (hx : A.IsPartitionFiltration I x)
    {δ : ℝ} (hδ : 0 < δ) (θ : ℝ) {τ : ℝ} (hτ : 0 ≤ τ) :
    IsFinitelyStepGenerated A relM e F (filtrationTrunc τ (filtrationDisc δ θ (F x))) ∧
      filtrationHeight deg e (filtrationTrunc τ (filtrationDisc δ θ (F x))) ≤
        gaussianStepConstant * Real.sqrt (A.profilePairing I x x) + δ * Real.log 2 := by
  sorry

/-! ## Layer 6: The box-sum inequality -/

/-- README 6.1: the box defect `sci_r(y, z) = ∫ ι(c) dc ∈ [0, ∞]` of filtrations `y, z` of
`Sub(1)`, carried by `𝔏 ≃o Sub(1)`, at a realisation `r` with relative size `rel`, where
`ι(c)` is the infimum over finite sets `s ⊆ ℝ` of
`rel(r((y ∗ z)_c), ⨆_(a ∈ s) r(y_a ⊓ z_(c−a)))`, the empty join being `0`. -/
def boxDefect {K : Type*} [CommRing K] {V : Type v} [AddCommGroup V] [Module K V]
    {DM : (ι : Type) → Set (Submodule K (ι → V))} {R : Type*} [CommRing R] {W : Type w}
    [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (r : (ι : Type) → Submodule K (ι → V) → Submodule R (ι → W)) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (y z : ℝ → 𝔏) : ℝ≥0∞ :=
  ∫⁻ c, ⨅ s : Finset ℝ, rel Unit (r Unit (coordPower (e (supConv y z c) : Submodule K V) Unit))
    (s.sup fun a => r Unit (coordPower (e (y a ⊓ z (c - a)) : Submodule K V) Unit))

/-- README 6.3, the box-sum inequality: let `deg` be an Arakelov degree on an arithmetic Gaussian
geometry, `0 < δ ≤ R`, and `y, z` finitely step-generated filtrations on the grid `(δ, R)`. Then
`Σ_ℓ log ℓ · sci_ℓ(y, z)` is finite, and for every `C' ≥ 24·log 24`,
`D(y ∗ z) + Σ_ℓ log ℓ · sci_ℓ(y, z) ≤ D(y) + D(z) + C'·R·log(2R/δ)`. -/
theorem Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.filtrationHeight_supConv_add_le
    {A : Alphabet.{u}} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    {D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞}
    {o : (ℓ : ℕ) → Submodule ℤ (W ℓ)} {L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)}
    {act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ)}
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    {DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P))}
    {relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞}
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    {eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P)}
    {Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P}
    {φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P)}
    {red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)}
    (h : A.IsArithmeticGaussianGeometry DM relM e F φ D rel o L shift C scale r act DN relN eN Φ
      φN red)
    {deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ}
    (hdeg : Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree A relM e F φ rel r deg)
    {y z : ℝ → 𝔏} (hy : IsFinitelyStepGenerated A relM e F y)
    (hz : IsFinitelyStepGenerated A relM e F z) {δ R : ℝ} (hδ : 0 < δ) (hδR : δ ≤ R)
    (hyR : IsOnGrid δ R y) (hzR : IsOnGrid δ R z) {C' : ℝ} (hC' : 24 * Real.log 24 ≤ C') :
    (∑' ℓ : Nat.Primes, ENNReal.ofReal (Real.log ((ℓ : ℕ) : ℝ)) *
        boxDefect (rel ℓ) (r ℓ) e y z) ≠ ∞ ∧
      filtrationHeight deg e (supConv y z) +
          (∑' ℓ : Nat.Primes, ENNReal.ofReal (Real.log ((ℓ : ℕ) : ℝ)) *
            boxDefect (rel ℓ) (r ℓ) e y z).toReal ≤
        filtrationHeight deg e y + filtrationHeight deg e z + C' * R * Real.log (2 * R / δ) := by
  sorry

/-! ## Layer 7: The invariance estimate -/

/-- README Layer 7: a coordinate alphabet is rich if every size that occurs at some coordinate
occurs at infinitely many. -/
def Alphabet.IsRich (A : Alphabet.{u}) : Prop :=
  ∀ m : A.Coord, {m' | A.card m' = A.card m}.Infinite

/-- README Layer 7 (ArithmeticGaussianGeometriesPartII 5.2(b)): a Gaussian geometry has constant
invariant filtrations if every L² filtration `y` of `Sub(1)` that every renaming `g ∈ 𝒢` fixes
levelwise is the constant filtration `const_(m(y))`. -/
def Alphabet.HasConstantInvariantFiltrations (A : Alphabet.{u}) {V : Type v} [AddCommGroup V]
    [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)) : Prop :=
  ∀ y : ℝ → 𝔏, IsSquareIntegrableFiltration (fun S => oneCoordRank relM (e S)) y →
    (∀ g, A.IsFiniteRenaming g → ∀ a,
      φ g Unit (coordPower (e (y a) : Submodule ℚ V) Unit) =
        coordPower (e (y a) : Submodule ℚ V) Unit) →
    y = constFiltration (firstMoment (fun S => oneCoordRank relM (e S)) y)

/-- README 7.1: the coordinate subgroup `Fix(I)` of a finite set `I` of coordinates: the renamings
`h ∈ 𝒢` such that `h(ω)` agrees with `ω` on `I` for every point `ω` of the sample space. -/
def Alphabet.fixingRenamings (A : Alphabet.{u}) (I : Finset A.Coord) : Set (Equiv.Perm A.Space) :=
  {h | A.IsFiniteRenaming h ∧ ∀ ω, ∀ i ∈ I, h ω i = ω i}

/-- README 7.4, the invariance estimate: let `deg` be an Arakelov degree on an arithmetic Gaussian
geometry on a rich alphabet with constant invariant filtrations. Let `I_0, …, I_(B−1)` be pairwise
disjoint finite sets of coordinates, `g ∈ 𝒢`, `ν` a change of integral structure (points `n_ℓ` of
`X_ℓ` of index `0` at the primes of its support), `c` a map from the primes to `{0, …, B − 1}` and
`a` real, with (i) `(g h g⁻¹)·n_ℓ = n_ℓ` for `ℓ ∈ supp ν` and `h ∈ Fix(I_(c(ℓ)))`, and (ii)
`Σ_(ℓ ∈ supp ν, c(ℓ) = i) d(n_ℓ, o_ℓ)·log ℓ ≤ a` for every `i < B`. Then for every
`C' ≥ 18·24·log 24 + 33`, every `R ∈ ℕ` and every finitely step-generated `y` with integer steps
within `R`, `−D_ν(y) ≤ 3·B^(3/4)·a·‖y°‖ + C'·B^(3/2)·R·log(2 + R·B·a)`. -/
theorem Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.neg_changedFiltrationHeight_le
    {A : Alphabet.{u}} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    {D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞}
    {o : (ℓ : ℕ) → Submodule ℤ (W ℓ)} {L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)}
    {act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ)}
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    {DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P))}
    {relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞}
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    {eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P)}
    {Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P}
    {φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P)}
    {red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)}
    (h : A.IsArithmeticGaussianGeometry DM relM e F φ D rel o L shift C scale r act DN relN eN Φ
      φN red)
    {deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ}
    (hdeg : Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree A relM e F φ rel r deg)
    (hA : A.IsRich) (hinv : A.HasConstantInvariantFiltrations relM e φ) {B : ℕ}
    {I : Fin B → Finset A.Coord} (hI : Pairwise fun i j => Disjoint (I i) (I j))
    {g : Equiv.Perm A.Space} (hg : A.IsFiniteRenaming g) {supp : Finset Nat.Primes}
    {n : (ℓ : ℕ) → Submodule ℤ (Unit → W ℓ)}
    (hn : ∀ ℓ ∈ supp, IsSquareIntegrableLattice (L ℓ) (rel ℓ) (o ℓ) (shift ℓ) (n ℓ) ∧
      latticeLogIndex (rel ℓ) (o ℓ) Unit (n ℓ) = 0)
    {c : Nat.Primes → Fin B} {a : ℝ}
    (hfix : ∀ ℓ ∈ supp, ∀ h ∈ A.fixingRenamings (I (c ℓ)), act ℓ (g * h * g⁻¹) Unit (n ℓ) = n ℓ)
    (hsize : ∀ i, ∑ ℓ ∈ supp.filter (fun ℓ => c ℓ = i),
      latticeDist (rel ℓ) (shift ℓ) (n ℓ) (coordPower (o ℓ) Unit) * Real.log ((ℓ : ℕ) : ℝ) ≤ a)
    {C' : ℝ} (hC' : 18 * (24 * Real.log 24) + 33 ≤ C') (R : ℕ) {y : ℝ → 𝔏}
    (hy : IsFinitelyStepGenerated A relM e F y) (hyR : IsOnGrid 1 R y) :
    -changedFiltrationHeight relM deg e rel o shift C scale r supp n y ≤
      3 * (B : ℝ) ^ ((3 : ℝ) / 4) * a * centredNorm (fun S => oneCoordRank relM (e S)) y +
        C' * (B : ℝ) ^ ((3 : ℝ) / 2) * R * Real.log (2 + R * B * a) := by
  sorry

end TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometriesPartII
