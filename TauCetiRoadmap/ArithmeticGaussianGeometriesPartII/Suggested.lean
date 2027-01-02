module

public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
public import Mathlib.Data.Matrix.Block
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.FieldTheory.IntermediateField.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.UniformOn
public import Mathlib.RingTheory.Algebraic.Defs
public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
public import Mathlib.Topology.MetricSpace.Basic
public import TauCeti.InformationTheory.LabelEntropy

/-!
# Arithmetic Gaussian geometries, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* base change of finite-mass systems: Galois invariance of ranks (1.3(b)), extension of
  rank-preserving morphisms and of actions (1.4(a), (b)), uniqueness up to a unique isomorphism
  (1.4(c)) and existence along algebraic extensions (1.5):
  `IsSystemBaseChange.rel_map_algEquiv_eq`, `IsSystemBaseChange.existsUnique_comp_eq`,
  `IsSystemBaseChange.existsUnique_isRankPreservingAction`, `IsSystemBaseChange.existsUnique_bijOn`
  and `IsFiniteMassSystem.exists_isSystemBaseChange`;
* residue geometries: existence of residue data over every algebraic extension of `F_P` under
  (H1)–(H4) (4.3(b)), the rank identity (4.4(a)) and the pairing bound (4.6):
  `IsSaturatedRealisation.exists_isResidueData`, `Alphabet.IsResidueData.rank_map_eq_rel` and
  `Alphabet.IsResidueData.sqBusemann_le_pairing`;
* existence of arithmetic Gaussian geometries, with exact two-step joins and Galois-invariant
  residue ranks, from every power-invariant model (6.1(b)–(d)) and, through the existence chain,
  from every represented model, every seed model on the mixed alphabet and every binary seed model
  (6.2(a), (b), (c)): `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry`,
  `Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry`,
  `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed` and
  `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry`.

Conventions of the formal statements:

* Real-valued lattices, L² filtrations, the distance of filtrations, joint rank measures, the
  matrix action, submodule, measured and finite-mass systems, generated families, rank density,
  morphisms and actions by rank-preserving morphisms are those of
  ContinuousRankLatticesAndFiltrations (Conventions, 3.1, 4.2, 5.1, 9.1, 9.3, 9.4, 10.1, 12.1,
  12.5); lattice and closed systems, the points of `X` and their distance, purity, local rank, the
  scalar conditions and the least closed upper bound `n(y)` those of
  LatticeSystemsWithRealScalingAndPlaces (3.1, 3.4, 4.1, 4.2, 11.2); coordinate alphabets, paths,
  block copies, column functionals and their axioms, row allocations, seed, represented and
  power-invariant models and Gaussian geometries those of EntropyProfilesAndGaussianModels and
  EntropyProfilesAndGaussianModelsPartII (3.1, 5.1, 9.1, 11.4), Gaussian geometries on every
  coordinate alphabet as the README's Conventions read them; morphisms of closed systems those
  of RealisationOfMatrixRankFunctionalsPartII 3.1; saturated realisations those of
  ArithmeticGaussianGeometries 2.1. Their definitions are restated here, since this file cannot
  import another roadmap, with the same bodies as in the suppliers' companion files, except
  saturated realisations and the morphisms and isomorphisms of closed systems, which are written
  from the statements of ArithmeticGaussianGeometries 2.1 and
  RealisationOfMatrixRankFunctionalsPartII 3.1; only those that the statements below use are
  restated.
* A system over a field `K` read over a subring, as `M` over `ℚ` read over `ℤ`, is the same family
  of subspaces with the matrices over the subring acting through the inclusion: a saturated
  realisation (`IsSaturatedRealisation`) takes matrices over `ℤ` acting through `ℤ → ℚ`, and a
  base change (`IsSystemBaseChange`) matrices over `K` acting through `K → K'`.
* Maps of subspaces are families of total maps whose laws are required on distinguished
  subspaces; uniqueness is equality on distinguished subspaces.
* The image defect `ldef_r(t, S) = rel_T(r(tS), t · r S)` is written out where it is used.
* In (H4) of README 4.2 the column span `Σ_i v_i · r(U_i)` is written `v · r(∏_i U_i)`, which is
  the same subspace because `r` preserves products (README 3.1(a)).
* The residue field `F̄_P` of an arithmetic Gaussian geometry is an algebraic closure `k_P` of
  `F_P = ZMod P`: an algebraically closed field algebraic over `ZMod P`. The place at `ℓ` is
  determined by `T_ℓ` and `r_ℓ` (LatticeSystemsWithRealScalingAndPlaces 12.2(a)) and is not
  carried as data; in the pairing bound its ray and the point `ev z` are given by the least closed
  upper bounds that define them.
* The sum over all primes in the prime defect bound is the `[0, ∞]`-valued sum over
  `Nat.Primes`.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set
open scoped ENNReal NNReal

universe u u' v v' w

namespace TauCetiRoadmap.ArithmeticGaussianGeometriesPartII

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

/-- ContinuousRankLatticesAndFiltrations 4.2: `ν` is a joint rank measure of `x` and `y` if it is a
finite Borel measure on `ℝ²` with `ν([a, ∞) × [b, ∞)) = val (x a ⊓ y b)` for all `a, b`. -/
def IsJointRankMeasure {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L)
    (ν : Measure (ℝ × ℝ)) : Prop :=
  IsFiniteMeasure ν ∧ ∀ a b, ν (Ici a ×ˢ Ici b) = ENNReal.ofReal (val (x a ⊓ y b))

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

/-- LatticeSystemsWithRealScalingAndPlaces 11.2: `n` is the least closed upper bound `n(s)` of the
family `F_s = {scale_(−β)(r(s(β))) : β ∈ ℝ}`. -/
def IsFiltrationLattice {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    {𝔏 : Type*} (r : 𝔏 → Submodule R (Unit → W)) (s : ℝ → 𝔏)
    (n : Submodule R (Unit → W)) : Prop :=
  IsLeast {U | U ∈ C Unit ∧ ∀ β : ℝ, scale Unit (-β) (r (s β)) ≤ U} n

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

/-- EntropyProfilesAndGaussianModels 4.2: the path `zero`, equal to `⊥` for `t ≤ 0` and to `⊤`
for `t > 0`. -/
def zeroPath (A : Alphabet.{u}) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⊥ else ⊤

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

/-- EntropyProfilesAndGaussianModels 5.3: the profile distance
`d_I(x, x') = (∫_0^(H(I)) (q_x − q_x')² dh)^(1/2)`. -/
def profileDist (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : ℝ :=
  Real.sqrt (∫ h in Ioc 0 (A.fullEntropy I),
    (A.profileQuantile I x h - A.profileQuantile I x' h) ^ 2)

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

/-- EntropyProfilesAndGaussianModels, Conventions: an integer `ρ × κ` matrix has the unit-column
condition if every unit vector `e_j`, `j ∈ ρ`, is one of its columns. -/
def HasUnitColumns {ρ κ : Type*} [DecidableEq ρ] (v : Matrix ρ κ ℤ) : Prop :=
  ∀ j, ∃ i, (fun k => v k i) = Pi.single j 1

/-- EntropyProfilesAndGaussianModels 9.1: the integrated column rank
`icr(v, U, β) = ∫ (rank v[(U_i(b − β_i))_i] − card(ρ) · 1_(b < 0)) db` of an integer `ρ × κ`
matrix `v`, families `U_i` of one-coordinate subspaces indexed by the level, and shifts `β`; the
Bochner integral gives `0` when the integrand is not integrable. -/
def colRankIntegral {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) {ρ κ : Type}
    [Fintype ρ] (v : Matrix ρ κ ℤ) (U : κ → ℝ → Submodule R W) (β : κ → ℝ) : ℝ :=
  ∫ b, ((rel ρ (colSpan (fun i => U i (b - β i)) (v.map (Int.cast : ℤ → R))) ⊥).toReal -
    (Fintype.card ρ : ℝ) * (Iio (0 : ℝ)).indicator (fun _ => (1 : ℝ)) b)

/-- EntropyProfilesAndGaussianModels 8.4: `G(d, ϑ) = E max(dZ − ϑ, 0)` for a standard normal
variable `Z`. -/
def gaussianExcess (d ϑ : ℝ) : ℝ :=
  ∫ z, max (d * z - ϑ) 0 ∂(gaussianReal 0 1)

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

/-- EntropyProfilesAndGaussianModels 1.1: the binary alphabet, with coordinates `ℕ` and two letters
at every coordinate. -/
def binary : Alphabet.{0} where
  Coord := ℕ
  card _ := 2
  two_le_card _ := le_rfl

/-- EntropyProfilesAndGaussianModels 1.1: the mixed alphabet, with coordinates `ℕ × ℕ` and
`a + 2` letters at the coordinate `(a, b)`. -/
def mixed : Alphabet.{0} where
  Coord := ℕ × ℕ
  card n := n.1 + 2
  two_le_card n := by omega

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

/-- EntropyProfilesAndGaussianModels 4.1: a nonnegative filtration is a finitely supported path
with `x_t = ⊥` for all `t ≤ 0`. -/
def IsNonnegFiltration (A : Alphabet.{u}) (x : ℝ → Setoid A.Space) : Prop :=
  A.IsFinitelySupported x ∧ ∀ t ≤ 0, x t = ⊥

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

/-- EntropyProfilesAndGaussianModels 8.1: a column functional, a real function of column systems
`s = (v, x, β)` of every finite shape, here of shape `Fin m × Fin n`: an integer matrix `v`,
labels `x_i` and shifts `β_i`. -/
abbrev ColumnMap (A : Alphabet.{u}) : Type u :=
  ∀ m n : ℕ, Matrix (Fin m) (Fin n) ℤ → (Fin n → ℝ → Setoid A.Space) → (Fin n → ℝ) → ℝ

/-- EntropyProfilesAndGaussianModels 8.1: a column system is `Q`-admissible if its matrix has the
unit-column condition and all its labels satisfy `Q`. -/
def IsAdmissibleSystem (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop) {m n : ℕ}
    (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space) : Prop :=
  HasUnitColumns v ∧ ∀ i, Q (x i)

end Alphabet

/-- EntropyProfilesAndGaussianModels 8.1: the block matrix `[v u; 0 v']`, indexed by
`Fin (m + m') × Fin (n + n')`; `[v 0; 0 v']` is the matrix of `s ⊕ s'`. -/
def upperBlockMatrix {m n m' n' : ℕ} (v : Matrix (Fin m) (Fin n) ℤ)
    (u : Matrix (Fin m) (Fin n') ℤ) (v' : Matrix (Fin m') (Fin n') ℤ) :
    Matrix (Fin (m + m')) (Fin (n + n')) ℤ :=
  Matrix.reindex finSumFinEquiv finSumFinEquiv (Matrix.fromBlocks v u 0 v')

/-- EntropyProfilesAndGaussianModels 8.1: the matrix `v` with its column `i` multiplied by `q`. -/
def columnScaled {m n : ℕ} (v : Matrix (Fin m) (Fin n) ℤ) (i : Fin n) (q : ℤ) :
    Matrix (Fin m) (Fin n) ℤ :=
  fun k j => if j = i then q * v k j else v k j

/-- EntropyProfilesAndGaussianModels 8.3: the column axioms `CA(Q, f)`: additivity on `s ⊕ s'`,
the diagonal value `f(Id(x, β)) = Σ_j β_j`, monotonicity under `s' = p·s·q` with `p` invertible
over `ℤ` and `q` matching labels and lowering shifts, the triangular inequality
`f(s ⊕ s') ≤ f([s u; 0 s'])`, invariance under `𝒢`, invariance under adding a label on a disjoint
set, and the raise law `f(s with shifts β + c) = f(s) + card(ρ)·c`; the systems `s`, `s'` are
`Q`-admissible, and so is the block system of the triangular inequality. -/
structure Alphabet.SatisfiesColumnAxioms (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (f : A.ColumnMap) : Prop where
  add_upperBlock : ∀ {m n m' n' : ℕ} (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (v' : Matrix (Fin m') (Fin n') ℤ)
    (x' : Fin n' → ℝ → Setoid A.Space) (β' : Fin n' → ℝ),
    A.IsAdmissibleSystem Q v x → A.IsAdmissibleSystem Q v' x' →
      f (m + m') (n + n') (upperBlockMatrix v 0 v') (Fin.append x x') (Fin.append β β') =
        f m n v x β + f m' n' v' x' β'
  identity_eq_sum : ∀ (m : ℕ) (x : Fin m → ℝ → Setoid A.Space) (β : Fin m → ℝ),
    (∀ j, Q (x j)) → f m m 1 x β = ∑ j, β j
  le_of_eq_mul_mul : ∀ {m n m' n' : ℕ} (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (v' : Matrix (Fin m') (Fin n') ℤ)
    (x' : Fin n' → ℝ → Setoid A.Space) (β' : Fin n' → ℝ) (p : Matrix (Fin m') (Fin m) ℤ)
    (p' : Matrix (Fin m) (Fin m') ℤ) (q : Matrix (Fin n) (Fin n') ℤ),
    A.IsAdmissibleSystem Q v x → A.IsAdmissibleSystem Q v' x' → p * p' = 1 → p' * p = 1 →
    v' = p * v * q → (∀ i i', q i i' ≠ 0 → x i = x' i' ∧ β' i' ≤ β i) →
      f m' n' v' x' β' ≤ f m n v x β
  le_upperBlock : ∀ {m n m' n' : ℕ} (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (v' : Matrix (Fin m') (Fin n') ℤ)
    (x' : Fin n' → ℝ → Setoid A.Space) (β' : Fin n' → ℝ) (u : Matrix (Fin m) (Fin n') ℤ),
    A.IsAdmissibleSystem Q v x → A.IsAdmissibleSystem Q v' x' →
    HasUnitColumns (upperBlockMatrix v u v') →
      f (m + m') (n + n') (upperBlockMatrix v 0 v') (Fin.append x x') (Fin.append β β') ≤
        f (m + m') (n + n') (upperBlockMatrix v u v') (Fin.append x x') (Fin.append β β')
  transport_eq : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
    (β : Fin n → ℝ) (g : Equiv.Perm A.Space), A.IsFiniteRenaming g →
    A.IsAdmissibleSystem Q v x → f m n v (fun i => A.pathTransport g (x i)) β = f m n v x β
  pathSum_eq : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
    (β : Fin n → ℝ) (I I' : Finset A.Coord) (x' : ℝ → Setoid A.Space),
    A.IsAdmissibleSystem Q v x → (∀ i, A.IsPartitionFiltration I (x i)) → Q x' →
    A.IsPartitionFiltration I' x' → Disjoint I I' →
      f m n v (fun i => A.pathSum (x i) x') β = f m n v x β
  shift_add_const : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (c : ℝ), A.IsAdmissibleSystem Q v x →
      f m n v x (fun i => β i + c) = f m n v x β + m * c

/-- EntropyProfilesAndGaussianModels 8.4, the axiom pair: if `Q(x)`, `Q(x')` and `x, x'` are
filtrations on `I` on a common chain over `I`, then `J(T(x, x', ϑ)) = ϑ + G(d_I(x, x'), ϑ)`, where
`T(x, x', ϑ)` is the two-column test with matrix `(1 1)`, labels `x, x'` and shifts `0, ϑ`. -/
def Alphabet.SatisfiesPair (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) : Prop :=
  ∀ (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space), Q x → Q x' →
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I x' → A.IsOnCommonChain I x x' →
    ∀ ϑ : ℝ, J 1 2 !![1, 1] ![x, x'] ![0, ϑ] = ϑ + gaussianExcess (A.profileDist I x x') ϑ

/-- EntropyProfilesAndGaussianModels 8.4, the axiom scale: `J(D_ξ s) = ξ·J(s)` for `ξ > 0` and
`Q`-admissible `s`, where `D_ξ s` has its labels dilated and its shifts multiplied by `ξ`. -/
def Alphabet.SatisfiesScale (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) : Prop :=
  ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ)
    (ξ : ℝ), 0 < ξ → A.IsAdmissibleSystem Q v x →
      J m n v (fun i => A.pathDilation ξ (x i)) (fun i => ξ * β i) = ξ * J m n v x β

/-- EntropyProfilesAndGaussianModels 8.4, the axiom unit: `J` does not change when one column of a
`Q`-admissible system is multiplied by a nonzero integer and the result is `Q`-admissible. -/
def Alphabet.SatisfiesUnit (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) : Prop :=
  ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ)
    (i : Fin n) (q : ℤ), q ≠ 0 → A.IsAdmissibleSystem Q v x →
    A.IsAdmissibleSystem Q (columnScaled v i q) x → J m n (columnScaled v i q) x β = J m n v x β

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

/-- EntropyProfilesAndGaussianModels 8.4: the prime-defect axioms `PD(Q, J, Δ)`, required at every
prime `ℓ`: `CA(Q, Δ_ℓ)`; `Δ_ℓ` is unchanged when a column is multiplied by `ℓ` and its shift raised
by `1`; `Δ_ℓ ≤ J`; and the star axiom: for every `Q`-admissible `s`, finite set `P` of primes and
`ε > 0` there are a shift subgradient `sh` of `J` at `s` and a row allocation `w` of `(s.v, sh)`
with `Σ_(ℓ ∈ P) log ℓ · (J(s) − Δ_ℓ(s)) ≤ E(s.v, w) + ε`. -/
structure Alphabet.SatisfiesPrimeDefect (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) (Δ : ℕ → A.ColumnMap) : Prop where
  columnAxioms : ∀ ℓ : ℕ, ℓ.Prime → A.SatisfiesColumnAxioms Q (Δ ℓ)
  mul_prime_col : ∀ ℓ : ℕ, ℓ.Prime → ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (i : Fin n),
    A.IsAdmissibleSystem Q v x → A.IsAdmissibleSystem Q (columnScaled v i ℓ) x →
      Δ ℓ m n (columnScaled v i ℓ) x (Function.update β i (β i + 1)) = Δ ℓ m n v x β
  le_functional : ∀ ℓ : ℕ, ℓ.Prime → ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
      Δ ℓ m n v x β ≤ J m n v x β
  defect_le_entropy : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
    ∀ P : Finset ℕ, (∀ ℓ ∈ P, ℓ.Prime) → ∀ ε > 0, ∃ sh : Fin n → ℝ,
      (∀ β' : Fin n → ℝ, J m n v x β + ∑ i, sh i * (β' i - β i) ≤ J m n v x β') ∧
      ∃ w : Matrix (Fin m) (Fin n) ℝ, IsRowAllocationOf v sh w ∧
        ∑ ℓ ∈ P, Real.log ℓ * (J m n v x β - Δ ℓ m n v x β) ≤ allocationEntropy v w + ε

/-- EntropyProfilesAndGaussianModels 8.4: the Gaussian functional axioms `GF(Q, J, Δ)`:
`CA(Q, J)`, `PD(Q, J, Δ)`, unit, scale, convexity of `β ↦ J(s with shifts β)` on `Q`-admissible
systems, and pair. -/
structure Alphabet.SatisfiesGaussianAxioms (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) (Δ : ℕ → A.ColumnMap) : Prop where
  columnAxioms : A.SatisfiesColumnAxioms Q J
  primeDefect : A.SatisfiesPrimeDefect Q J Δ
  unit_invariant : A.SatisfiesUnit Q J
  scale_homogeneous : A.SatisfiesScale Q J
  convexOn_shifts : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space),
    A.IsAdmissibleSystem Q v x → ConvexOn ℝ univ (J m n v x)
  pair_formula : A.SatisfiesPair Q J

/-- EntropyProfilesAndGaussianModels 9.1: the integrated column rank `icr_F` of a map `F` from
paths to filtrations of `L ≃o Sub(1)`, as a column functional:
`icr_F(v, x, β) = icr(v, (F x_i)_i, β)`. -/
def Alphabet.colRankMap (A : Alphabet.{u}) {R : Type*} {W : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L) :
    A.ColumnMap :=
  fun _ _ v x β => colRankIntegral rel v (fun i b => e (F (x i) b)) β

/-- EntropyProfilesAndGaussianModels 10.2: two filtrations have Gaussian quadrant ranks if there
are reals `p, q, r` with `rank(y_a ⊓ y'_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for all `a, b`. -/
def HasGaussianQuadrants {L : Type*} [Lattice L] (val : L → ℝ) (y y' : ℝ → L) : Prop :=
  ∃ p q r : ℝ, ∀ a b, val (y a ⊓ y' b) =
    ((gaussianReal 0 1).prod (gaussianReal 0 1)).real {w | a ≤ p * w.1 ∧ b ≤ q * w.1 + r * w.2}

/-- EntropyProfilesAndGaussianModelsPartII 3.1 and Conventions: `(M, F)` represents the column
functional `J` for `Q`: `M` is a mass-one system over `ℚ` (a finite-mass system with
`rel(W, 0) = 1`), `F` maps every path to an L² filtration of `M`, `F(zero) = const_0`, and
`icr_F(s) = J(s)` for every `Q`-admissible `s`. -/
structure Alphabet.IsRepresentation (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) {W : Type v} [AddCommGroup W] [Module ℚ W]
    (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
    (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop where
  finiteMass : IsFiniteMassSystem D rel
  mass_eq_one : rel Unit ⊤ ⊥ = 1
  sqIntegrable : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x)
  apply_zeroPath : F A.zeroPath = constFiltration 0
  colRankMap_eq : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
    (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x → A.colRankMap rel e F m n v x β = J m n v x β

/-- EntropyProfilesAndGaussianModelsPartII, Conventions: the steps `(F x)_a`, `Q(x)`, `a ∈ ℝ`, of a
map `F` from paths to filtrations of `L ≃o Sub(1)`, as one-coordinate subspaces of `W`; the step
family of `(M, F, Q)` is the family they generate. -/
def Alphabet.stepSet (A : Alphabet.{u}) {R : Type*} {W : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))} {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (Q : (ℝ → Setoid A.Space) → Prop) : Set (Submodule R W) :=
  {U | ∃ x a, Q x ∧ U = e (F x a)}

/-- EntropyProfilesAndGaussianModelsPartII 3.1: a seed model `(M, F, Δ)` on a coordinate alphabet:
`M` is a mass-one system over `ℚ`, `F` maps paths to L² filtrations of `M`, `Δ = (Δ_ℓ)` is a family
of column functionals, and on nonnegative filtrations: (move) ranks of column spans of steps are
invariant under `𝒢`; (normal) `F` has the Gaussian chain law; (add) `F(x + x') = F x ∗ F x'` for `x`
on `I` and `x'` on `I'` disjoint from `I`; (prod) the steps of filtrations on disjoint sets are
independent; and (prime defect) `PD(nonnegative, icr_F, Δ)`. -/
structure Alphabet.IsSeedModel (A : Alphabet.{u}) {W : Type v} [AddCommGroup W] [Module ℚ W]
    (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
    (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (Δ : ℕ → A.ColumnMap) : Prop where
  finiteMass : IsFiniteMassSystem D rel
  mass_eq_one : rel Unit ⊤ ⊥ = 1
  sqIntegrable : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x)
  rank_colSpan_transport : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (a : Fin n → ℝ) (g : Equiv.Perm A.Space),
    A.IsFiniteRenaming g → (∀ i, A.IsNonnegFiltration (x i)) →
      rel (Fin m) (colSpan (fun i => (e (F (A.pathTransport g (x i)) (a i)) : Submodule ℚ W))
          (v.map (Int.cast : ℤ → ℚ))) ⊥ =
        rel (Fin m) (colSpan (fun i => (e (F (x i) (a i)) : Submodule ℚ W))
          (v.map (Int.cast : ℤ → ℚ))) ⊥
  gaussianOnChains : A.IsGaussianOnChains A.IsNonnegFiltration (fun S => oneCoordRank rel (e S)) F
  apply_pathSum : ∀ (I I' : Finset A.Coord) (x x' : ℝ → Setoid A.Space), Disjoint I I' →
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I' x' → A.IsNonnegFiltration x →
    A.IsNonnegFiltration x' → F (A.pathSum x x') = supConv (F x) (F x')
  independent_steps : ∀ I I' : Finset A.Coord, Disjoint I I' →
    AreIndependentClasses rel
      (generatedFamily
        (A.stepSet e F fun x => A.IsNonnegFiltration x ∧ A.IsPartitionFiltration I x))
      (generatedFamily
        (A.stepSet e F fun x => A.IsNonnegFiltration x ∧ A.IsPartitionFiltration I' x))
  primeDefect : A.SatisfiesPrimeDefect A.IsNonnegFiltration (A.colRankMap rel e F) Δ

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
states 5.1 on the mixed alphabet, and the README's Conventions read its clauses on every coordinate
alphabet. -/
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

/-- EntropyProfilesAndGaussianModelsPartII 9.1: a represented Gaussian model `(J, Δ, M, F)`: for the
finitely supported filtrations, `GF(finitely supported, J, Δ)` holds, `(M, F)` represents `J`, `M`
is generated by its steps up to closure, the steps of filtrations on disjoint sets are independent
(prod), and `F` satisfies (add), (lift) and (dist lift) as in 5.1. -/
structure Alphabet.IsRepresentedModel (A : Alphabet.{u}) (J : A.ColumnMap) (Δ : ℕ → A.ColumnMap)
    {W : Type v} [AddCommGroup W] [Module ℚ W] (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
    (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop where
  gaussianAxioms : A.SatisfiesGaussianAxioms A.IsFinitelySupported J Δ
  representation : A.IsRepresentation A.IsFinitelySupported J D rel e F
  rankDense : IsRankDense D rel (A.stepSet e F A.IsFinitelySupported)
  independent_steps : ∀ I I' : Finset A.Coord, Disjoint I I' →
    AreIndependentClasses rel (generatedFamily (A.stepSet e F (A.IsPartitionFiltration I)))
      (generatedFamily (A.stepSet e F (A.IsPartitionFiltration I')))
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

/-- EntropyProfilesAndGaussianModelsPartII 11.3: a column functional `f` is power invariant if
`f(v, (pow_c(x_i))_i, β) = f(v, (Σ_j x_ij)_i, β)` for every block-copy datum `c`, every integer
matrix `v` with the unit-column condition, all labels `x_ij` on the blocks `I_j` and all
shifts `β`. -/
def Alphabet.IsPowerInvariant (A : Alphabet.{u}) (f : A.ColumnMap) : Prop :=
  ∀ (c : A.BlockCopyDatum) (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ), HasUnitColumns v →
    ∀ x : Fin n → Fin c.numBlocks → ℝ → Setoid A.Space,
      (∀ i j, A.IsPartitionFiltration (c.blockSet j) (x i j)) → ∀ β : Fin n → ℝ,
        f m n v (fun i => c.blockPower (x i)) β = f m n v (fun i => A.pathFamilySum (x i)) β

/-- EntropyProfilesAndGaussianModelsPartII 11.4: a power-invariant Gaussian model: a represented
Gaussian model with Gaussian quadrant ranks for every pair of finitely supported filtrations, whose
`J` and `Δ_ℓ`, `ℓ` prime, are power invariant. -/
structure Alphabet.IsPowerInvariantModel (A : Alphabet.{u}) (J : A.ColumnMap)
    (Δ : ℕ → A.ColumnMap) {W : Type v} [AddCommGroup W] [Module ℚ W]
    (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
    (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop
    extends A.IsRepresentedModel J Δ D rel e F where
  gaussianQuadrants : ∀ x x' : ℝ → Setoid A.Space, A.IsFinitelySupported x →
    A.IsFinitelySupported x' → HasGaussianQuadrants (fun S => oneCoordRank rel (e S)) (F x) (F x')
  isPowerInvariant : A.IsPowerInvariant J
  isPowerInvariant_defect : ∀ ℓ : ℕ, ℓ.Prime → A.IsPowerInvariant (Δ ℓ)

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

/-! ## Layer 1: Base change of finite-mass systems -/

/-- README 1.1: a base change from a system `M` over a field `K` to a system `N` over an extension
field `K'`: maps `B ι` from the submodules of `V^ι` to those of `V'^ι` that, on distinguished
subspaces, (B1) preserve `∩` and `+` and send `0` to `0` and `V^ι` to `V'^ι`, (B2) preserve rank,
(B3) commute with images and preimages under matrices over `K`, acting on `N` through `K → K'`,
(B4) satisfy `card n · rank(t · B A) = rank(λ_b(t) · A^n)` for every intermediate field `E` of
`K'/K` with a finite `K`-basis `b = (b_m)_(m ∈ n)`, every matrix `t` over `E` and every
distinguished `A`, where `λ_b(t)` is the block matrix over `K` whose `(k, i)` block is the matrix of
multiplication by `t_(k i)` in the basis `b` (`Algebra.leftMulMatrix`) and `A^n ⊆ V^(ι × n)` is the
product of `n` copies of `A`, and (B5) make every distinguished subspace of `N` a rank-distance
limit of subspaces `t · B A` with `A` distinguished in finitely many coordinates and `t` a matrix
over `K'`. -/
structure IsSystemBaseChange {K : Type u} {K' : Type u'} [Field K] [Field K'] [Algebra K K']
    {V : Type v} [AddCommGroup V] [Module K V] {V' : Type v'} [AddCommGroup V'] [Module K' V']
    (DM : (ι : Type) → Set (Submodule K (ι → V)))
    (relM : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V) → ℝ≥0∞)
    (DN : (ι : Type) → Set (Submodule K' (ι → V')))
    (relN : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V') → ℝ≥0∞)
    (B : (ι : Type) → Submodule K (ι → V) → Submodule K' (ι → V')) : Prop where
  mapsTo : ∀ {ι : Type} [Finite ι] {A}, A ∈ DM ι → B ι A ∈ DN ι
  map_bot : ∀ (ι : Type) [Finite ι], B ι ⊥ = ⊥
  map_top : ∀ (ι : Type) [Finite ι], B ι ⊤ = ⊤
  map_inf : ∀ {ι : Type} [Finite ι] {A A'}, A ∈ DM ι → A' ∈ DM ι →
    B ι (A ⊓ A') = B ι A ⊓ B ι A'
  map_sup : ∀ {ι : Type} [Finite ι] {A A'}, A ∈ DM ι → A' ∈ DM ι →
    B ι (A ⊔ A') = B ι A ⊔ B ι A'
  rel_bot_eq : ∀ {ι : Type} [Finite ι] {A}, A ∈ DM ι → relN ι (B ι A) ⊥ = relM ι A ⊥
  map_image : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι K) {A}, A ∈ DM ι →
    B κ (A.map (matrixAct t)) = (B ι A).map (matrixAct (t.map (algebraMap K K')))
  map_preimage : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι K) {C}, C ∈ DM κ →
    B ι (C.comap (matrixAct t)) = (B κ C).comap (matrixAct (t.map (algebraMap K K')))
  card_mul_rel_eq : ∀ (E : IntermediateField K K') {n : Type} [Fintype n] [DecidableEq n]
    (b : Module.Basis n K E) {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι E) {A},
    A ∈ DM ι →
      (Fintype.card n : ℝ≥0∞) * relN κ ((B ι A).map (matrixAct (t.map (algebraMap E K')))) ⊥ =
        relM (κ × n) (Submodule.map
          (matrixAct (Matrix.of fun (p : κ × n) (q : ι × n) =>
            Algebra.leftMulMatrix b (t p.1 q.1) p.2 q.2))
          (⨅ m : n, A.comap (LinearMap.funLeft K V fun i : ι => (i, m)))) ⊥
  exists_rel_lt : ∀ (ι : Type) [Finite ι], ∀ C ∈ DN ι, ∀ ε : ℝ≥0∞, 0 < ε →
    ∃ (κ : Type) (_ : Fintype κ) (A : Submodule K (κ → V)) (t : Matrix ι κ K'), A ∈ DM κ ∧
      relN ι C ((B κ A).map (matrixAct t)) + relN ι ((B κ A).map (matrixAct t)) C < ε

/-- README 1.3(b), Galois invariance: let `K'/K` be an algebraic extension and `B` a base change
from a finite-mass system `M` over `K` to a finite-mass system `N` over `K'`. For every
`K`-automorphism `σ` of `K'`, every `κ' × κ` matrix `t` over `K'` and every distinguished `X` in
`κ` coordinates, `rank(σ(t) · B X) = rank(t · B X)`, where `σ(t)` applies `σ` to every entry. -/
theorem IsSystemBaseChange.rel_map_algEquiv_eq {K : Type u} {K' : Type u'} [Field K] [Field K']
    [Algebra K K'] [Algebra.IsAlgebraic K K'] {V : Type v} [AddCommGroup V] [Module K V]
    {V' : Type v'} [AddCommGroup V'] [Module K' V'] {DM : (ι : Type) → Set (Submodule K (ι → V))}
    {relM : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V) → ℝ≥0∞}
    {DN : (ι : Type) → Set (Submodule K' (ι → V'))}
    {relN : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V') → ℝ≥0∞}
    (hM : IsFiniteMassSystem DM relM) (hN : IsFiniteMassSystem DN relN)
    {B : (ι : Type) → Submodule K (ι → V) → Submodule K' (ι → V')}
    (hB : IsSystemBaseChange DM relM DN relN B) (σ : K' ≃ₐ[K] K') {κ κ' : Type} [Fintype κ]
    [Finite κ'] (t : Matrix κ' κ K') {X : Submodule K (κ → V)} (hX : X ∈ DM κ) :
    relN κ' ((B κ X).map (matrixAct (t.map σ))) ⊥ = relN κ' ((B κ X).map (matrixAct t)) ⊥ := by
  sorry

/-- README 1.4(a): let `K'/K` be algebraic, and `B : M → N`, `B' : M' → N'` base changes along
`K'/K` between finite-mass systems. Every rank-preserving morphism `ψ : M → M'` has exactly one
rank-preserving morphism `χ : N → N'` with `χ ∘ B = B' ∘ ψ`: one exists, and every other agrees
with it on distinguished subspaces. -/
theorem IsSystemBaseChange.existsUnique_comp_eq {K : Type u} {K' : Type u'} [Field K] [Field K']
    [Algebra K K'] [Algebra.IsAlgebraic K K'] {V : Type v} [AddCommGroup V] [Module K V]
    {V' : Type v'} [AddCommGroup V'] [Module K' V'] {V₂ : Type*} [AddCommGroup V₂] [Module K V₂]
    {V₂' : Type*} [AddCommGroup V₂'] [Module K' V₂']
    {DM : (ι : Type) → Set (Submodule K (ι → V))}
    {relM : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V) → ℝ≥0∞}
    {DN : (ι : Type) → Set (Submodule K' (ι → V'))}
    {relN : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V') → ℝ≥0∞}
    {DM' : (ι : Type) → Set (Submodule K (ι → V₂))}
    {relM' : (ι : Type) → Submodule K (ι → V₂) → Submodule K (ι → V₂) → ℝ≥0∞}
    {DN' : (ι : Type) → Set (Submodule K' (ι → V₂'))}
    {relN' : (ι : Type) → Submodule K' (ι → V₂') → Submodule K' (ι → V₂') → ℝ≥0∞}
    (hM : IsFiniteMassSystem DM relM) (hN : IsFiniteMassSystem DN relN)
    (hM' : IsFiniteMassSystem DM' relM') (hN' : IsFiniteMassSystem DN' relN')
    {B : (ι : Type) → Submodule K (ι → V) → Submodule K' (ι → V')}
    {B' : (ι : Type) → Submodule K (ι → V₂) → Submodule K' (ι → V₂')}
    (hB : IsSystemBaseChange DM relM DN relN B) (hB' : IsSystemBaseChange DM' relM' DN' relN' B')
    {ψ : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V₂)} (hψ : IsSystemHom DM DM' ψ)
    (hψrank : ∀ (ι : Type) [Finite ι], ∀ A ∈ DM ι, relM' ι (ψ ι A) ⊥ = relM ι A ⊥) :
    ∃ χ : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V₂'),
      (IsSystemHom DN DN' χ ∧
        (∀ (ι : Type) [Finite ι], ∀ C ∈ DN ι, relN' ι (χ ι C) ⊥ = relN ι C ⊥) ∧
        ∀ (ι : Type) [Finite ι], ∀ A ∈ DM ι, χ ι (B ι A) = B' ι (ψ ι A)) ∧
      ∀ χ' : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V₂'),
        IsSystemHom DN DN' χ' →
        (∀ (ι : Type) [Finite ι], ∀ C ∈ DN ι, relN' ι (χ' ι C) ⊥ = relN ι C ⊥) →
        (∀ (ι : Type) [Finite ι], ∀ A ∈ DM ι, χ' ι (B ι A) = B' ι (ψ ι A)) →
        ∀ (ι : Type) [Finite ι], ∀ C ∈ DN ι, χ' ι C = χ ι C := by
  sorry

/-- README 1.4(b): let `K'/K` be algebraic and `B : M → N` a base change along `K'/K` between
finite-mass systems. An action `g ↦ ψ_g` of a group (the elements `g` with `P g`) on `M` by
rank-preserving morphisms extends to an action `g ↦ χ_g` on `N` by rank-preserving morphisms with
`B(ψ_g A) = χ_g(B A)`, and every other such extension agrees with it on distinguished
subspaces. -/
theorem IsSystemBaseChange.existsUnique_isRankPreservingAction {K : Type u} {K' : Type u'}
    [Field K] [Field K'] [Algebra K K'] [Algebra.IsAlgebraic K K'] {V : Type v} [AddCommGroup V]
    [Module K V] {V' : Type v'} [AddCommGroup V'] [Module K' V']
    {DM : (ι : Type) → Set (Submodule K (ι → V))}
    {relM : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V) → ℝ≥0∞}
    {DN : (ι : Type) → Set (Submodule K' (ι → V'))}
    {relN : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V') → ℝ≥0∞}
    (hM : IsFiniteMassSystem DM relM) (hN : IsFiniteMassSystem DN relN)
    {B : (ι : Type) → Submodule K (ι → V) → Submodule K' (ι → V')}
    (hB : IsSystemBaseChange DM relM DN relN B) {G : Type*} [Group G] (P : G → Prop)
    {ψ : G → (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V)}
    (hψ : IsRankPreservingAction P DM relM ψ) :
    ∃ χ : G → (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V'),
      (IsRankPreservingAction P DN relN χ ∧
        ∀ g, P g → ∀ (ι : Type) [Finite ι], ∀ A ∈ DM ι, B ι (ψ g ι A) = χ g ι (B ι A)) ∧
      ∀ χ' : G → (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V'),
        IsRankPreservingAction P DN relN χ' →
        (∀ g, P g → ∀ (ι : Type) [Finite ι], ∀ A ∈ DM ι, B ι (ψ g ι A) = χ' g ι (B ι A)) →
        ∀ g, P g → ∀ (ι : Type) [Finite ι], ∀ C ∈ DN ι, χ' g ι C = χ g ι C := by
  sorry

/-- README 1.4(c), uniqueness of base change: let `K'/K` be algebraic and `B : M → N`,
`B' : M → N'` two base changes of one finite-mass system along `K'/K`. Exactly one
rank-preserving morphism `χ : N → N'` has `χ ∘ B = B'`, and it is an isomorphism: a bijection
between the distinguished subspaces in every number of coordinates. -/
theorem IsSystemBaseChange.existsUnique_bijOn {K : Type u} {K' : Type u'} [Field K] [Field K']
    [Algebra K K'] [Algebra.IsAlgebraic K K'] {V : Type v} [AddCommGroup V] [Module K V]
    {V' : Type v'} [AddCommGroup V'] [Module K' V'] {V₂' : Type*} [AddCommGroup V₂']
    [Module K' V₂'] {DM : (ι : Type) → Set (Submodule K (ι → V))}
    {relM : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V) → ℝ≥0∞}
    {DN : (ι : Type) → Set (Submodule K' (ι → V'))}
    {relN : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V') → ℝ≥0∞}
    {DN' : (ι : Type) → Set (Submodule K' (ι → V₂'))}
    {relN' : (ι : Type) → Submodule K' (ι → V₂') → Submodule K' (ι → V₂') → ℝ≥0∞}
    (hM : IsFiniteMassSystem DM relM) (hN : IsFiniteMassSystem DN relN)
    (hN' : IsFiniteMassSystem DN' relN')
    {B : (ι : Type) → Submodule K (ι → V) → Submodule K' (ι → V')}
    {B' : (ι : Type) → Submodule K (ι → V) → Submodule K' (ι → V₂')}
    (hB : IsSystemBaseChange DM relM DN relN B) (hB' : IsSystemBaseChange DM relM DN' relN' B') :
    ∃ χ : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V₂'),
      (IsSystemHom DN DN' χ ∧
        (∀ (ι : Type) [Finite ι], ∀ C ∈ DN ι, relN' ι (χ ι C) ⊥ = relN ι C ⊥) ∧
        (∀ (ι : Type) [Finite ι], Set.BijOn (χ ι) (DN ι) (DN' ι)) ∧
        ∀ (ι : Type) [Finite ι], ∀ A ∈ DM ι, χ ι (B ι A) = B' ι A) ∧
      ∀ χ' : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V₂'),
        IsSystemHom DN DN' χ' →
        (∀ (ι : Type) [Finite ι], ∀ C ∈ DN ι, relN' ι (χ' ι C) ⊥ = relN ι C ⊥) →
        (∀ (ι : Type) [Finite ι], ∀ A ∈ DM ι, χ' ι (B ι A) = B' ι A) →
        ∀ (ι : Type) [Finite ι], ∀ C ∈ DN ι, χ' ι C = χ ι C := by
  sorry

/-- README 1.5: along an algebraic extension `K'/K`, every finite-mass system `M` over `K` has a
base change `B : M → N` to a finite-mass system `N` over `K'`. -/
theorem IsFiniteMassSystem.exists_isSystemBaseChange {K : Type u} (K' : Type u') [Field K]
    [Field K'] [Algebra K K'] [Algebra.IsAlgebraic K K'] {V : Type v} [AddCommGroup V]
    [Module K V] {DM : (ι : Type) → Set (Submodule K (ι → V))}
    {relM : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V) → ℝ≥0∞}
    (hM : IsFiniteMassSystem DM relM) :
    ∃ (V' : Type (max u' v)) (_ : AddCommGroup V') (_ : Module K' V')
      (DN : (ι : Type) → Set (Submodule K' (ι → V')))
      (relN : (ι : Type) → Submodule K' (ι → V') → Submodule K' (ι → V') → ℝ≥0∞)
      (B : (ι : Type) → Submodule K (ι → V) → Submodule K' (ι → V')),
      IsFiniteMassSystem DN relN ∧ IsSystemBaseChange DM relM DN relN B := by
  sorry

/-! ## Layer 4: Residue data -/

/-- README 4.1: residue data `(N, Φ, φN; red)` over a field `k` of a Gaussian geometry
`(M, F, φ)` over `ℚ` and a saturated realisation `r` of `M`, read over `ℤ`, in a closed system `T`
over `ℤ` with relative size `rel`: a Gaussian geometry `(N, Φ, φN)` over `k` and maps `red ι`
from the submodules of `V^ι` to those of `V'^ι`, sending distinguished subspaces to distinguished
ones and monotone on them, such that for distinguished `S`, `S'`, finitely supported `x`, real `a`,
`g` in the renaming group and integer matrices `t` (acting through `ℤ → ℚ` on `M`, through
`ℤ → k` on `N`): (N1) `rank(red S) = rank S`; (N2) `red((F x)_a) = (Φ x)_a`; (N3)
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

/-- README 4.3(b), with 4.2: let `(M, F, φ)` be a Gaussian geometry over `ℚ`, `T` a closed system
over `ℤ` and `r` a saturated realisation of `M`, read over `ℤ`, in `T`, and let `P` be a prime
such that (H1) `T` satisfies the scalar condition at `P`; (H2) an action `a` of the renaming group
on `T` by automorphisms has `a_g(r S) = r(φ_g S)`; (H3) `r(U + U') = r U + r U'` for step subspaces
`U`, `U'`; and (H4) for every block-copy datum `c`, integer matrix `v`, labels `x_ij` on the blocks
and levels `a_i`, `rel_T(v · r(∏_i (F(pow_c x_i))_(a_i)), scale_1(o^m))` equals
`rel_T(v · r(∏_i (F(Σ_j x_ij))_(a_i)), scale_1(o^m))`. Then residue data exist over every algebraic
extension `k` of `F_P`. -/
theorem IsSaturatedRealisation.exists_isResidueData {A : Alphabet.{u}} {V : Type v}
    [AddCommGroup V] [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    (hM : A.IsGaussianGeometry DM relM e F φ) {W : Type w} [AddCommGroup W]
    {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    (hT : IsClosedSystem D rel o L shift C scale)
    {r : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W)}
    (hr : IsSaturatedRealisation DM relM C rel o scale r) {P : ℕ} [Fact P.Prime]
    (hscalar : IsScalarCondition C scale fun q => (padicValInt P q : ℝ))
    {act : Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    (hact : ∀ g, A.IsFiniteRenaming g → IsClosedSystemIso C rel o scale C rel o scale (act g))
    (hact_one : ∀ (ι : Type) [Finite ι], ∀ S ∈ C ι, act 1 ι S = S)
    (hact_mul : ∀ g h, A.IsFiniteRenaming g → A.IsFiniteRenaming h → ∀ (ι : Type) [Finite ι],
      ∀ S ∈ C ι, act (g * h) ι S = act g ι (act h ι S))
    (hact_r : ∀ g, A.IsFiniteRenaming g → ∀ (ι : Type) [Finite ι], ∀ S ∈ DM ι,
      act g ι (r ι S) = r ι (φ g ι S))
    (hsup : ∀ (x x' : ℝ → Setoid A.Space) (a a' : ℝ), A.IsFinitelySupported x →
      A.IsFinitelySupported x' →
        r Unit (coordPower ((e (F x a) : Submodule ℚ V) ⊔ (e (F x' a') : Submodule ℚ V)) Unit) =
          r Unit (coordPower (e (F x a) : Submodule ℚ V) Unit) ⊔
            r Unit (coordPower (e (F x' a') : Submodule ℚ V) Unit))
    (hpow : ∀ (c : A.BlockCopyDatum) (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
      (x : Fin n → Fin c.numBlocks → ℝ → Setoid A.Space),
      (∀ i j, A.IsPartitionFiltration (c.blockSet j) (x i j)) → ∀ a : Fin n → ℝ,
        rel (Fin m) ((r (Fin n) (Submodule.pi Set.univ fun i =>
            (e (F (c.blockPower (x i)) (a i)) : Submodule ℚ V))).map (matrixAct v))
          (scale (Fin m) 1 (coordPower o (Fin m))) =
        rel (Fin m) ((r (Fin n) (Submodule.pi Set.univ fun i =>
            (e (F (A.pathFamilySum (x i)) (a i)) : Submodule ℚ V))).map (matrixAct v))
          (scale (Fin m) 1 (coordPower o (Fin m))))
    (k : Type u') [Field k] [Algebra (ZMod P) k] [Algebra.IsAlgebraic (ZMod P) k] :
    ∃ (V' : Type (max u' w)) (_ : AddCommGroup V') (_ : Module k V')
      (DN : (ι : Type) → Set (Submodule k (ι → V')))
      (relN : (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V') → ℝ≥0∞)
      (𝔏' : Type (max u' w)) (_ : CompleteLattice 𝔏') (eN : 𝔏' ≃o DistOneCoord DN)
      (Φ : (ℝ → Setoid A.Space) → ℝ → 𝔏')
      (φN : Equiv.Perm A.Space → (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V'))
      (red : (ι : Type) → Submodule ℚ (ι → V) → Submodule k (ι → V')),
      A.IsResidueData DM relM e F φ rel r DN relN eN Φ φN red := by
  sorry

/-- README 4.4(a), the rank identity: in the setting of README 4.1, let `T` satisfy the scalar
condition at a prime `P` and let residue data be given over a field `k` of characteristic `P`.
Then for every distinguished `S` in `ι` coordinates and every integer `κ × ι` matrix `t`,
`rank(t̄ · red S) = rel_T(t · r S, scale_1(o^κ))`. -/
theorem Alphabet.IsResidueData.rank_map_eq_rel {A : Alphabet.{u}} {V : Type v}
    [AddCommGroup V] [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    (hM : A.IsGaussianGeometry DM relM e F φ) {W : Type w} [AddCommGroup W]
    {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    (hT : IsClosedSystem D rel o L shift C scale)
    {r : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W)}
    (hr : IsSaturatedRealisation DM relM C rel o scale r) {P : ℕ} (hP : P.Prime)
    (hscalar : IsScalarCondition C scale fun q => (padicValInt P q : ℝ)) {k : Type*} [Field k]
    [CharP k P] {V' : Type*} [AddCommGroup V'] [Module k V']
    {DN : (ι : Type) → Set (Submodule k (ι → V'))}
    {relN : (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V') → ℝ≥0∞} {𝔏' : Type*}
    [CompleteLattice 𝔏'] {eN : 𝔏' ≃o DistOneCoord DN} {Φ : (ℝ → Setoid A.Space) → ℝ → 𝔏'}
    {φN : Equiv.Perm A.Space → (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V')}
    {red : (ι : Type) → Submodule ℚ (ι → V) → Submodule k (ι → V')}
    (hred : A.IsResidueData DM relM e F φ rel r DN relN eN Φ φN red) {ι κ : Type} [Fintype ι]
    [Fintype κ] (t : Matrix κ ι ℤ) {S : Submodule ℚ (ι → V)} (hS : S ∈ DM ι) :
    relN κ ((red ι S).map (matrixAct (t.map (algebraMap ℤ k)))) ⊥ =
      rel κ ((r ι S).map (matrixAct t)) (scale κ 1 (coordPower o κ)) := by
  sorry

/-- README 4.6, the pairing bound: in the setting of README 4.4, take on the points `X` of `T` a
metric whose distance is `latticeDist`, and let `r₁ S = r(S^1)` be the realisation of the
one-coordinate distinguished subspaces. Let `y, z` be L² filtrations of them, `z` finite-step with
integer jumps (`z_a = z_⌈a⌉` for every real `a`), `ν` their joint rank measure, and `ν'` that of
the reduced filtrations `red ∘ y` and `red ∘ z`. Let `ray t = n(t·y°)` for `t > 0`, with
`ray 0 = o`, let `b_y` be its squared Busemann limit, and `ev z = n(z°)`. Then
`b_y(ev z) ≤ ⟨(red ∘ y)°, (red ∘ z)°⟩`, the mixed moment of `ν'` about its means. -/
theorem Alphabet.IsResidueData.sqBusemann_le_pairing {A : Alphabet.{u}} {V : Type v}
    [AddCommGroup V] [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    (hM : A.IsGaussianGeometry DM relM e F φ) {W : Type w} [AddCommGroup W]
    {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    (hT : IsClosedSystem D rel o L shift C scale)
    {r : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W)}
    (hr : IsSaturatedRealisation DM relM C rel o scale r) {P : ℕ} (hP : P.Prime)
    (hscalar : IsScalarCondition C scale fun q => (padicValInt P q : ℝ)) {k : Type*} [Field k]
    [CharP k P] {V' : Type*} [AddCommGroup V'] [Module k V']
    {DN : (ι : Type) → Set (Submodule k (ι → V'))}
    {relN : (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V') → ℝ≥0∞} {𝔏' : Type*}
    [CompleteLattice 𝔏'] {eN : 𝔏' ≃o DistOneCoord DN} {Φ : (ℝ → Setoid A.Space) → ℝ → 𝔏'}
    {φN : Equiv.Perm A.Space → (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V')}
    {red : (ι : Type) → Submodule ℚ (ι → V) → Submodule k (ι → V')}
    (hred : A.IsResidueData DM relM e F φ rel r DN relN eN Φ φN red)
    [MetricSpace {G // IsSquareIntegrableLattice L rel o shift G}]
    (hd : ∀ G G' : {G // IsSquareIntegrableLattice L rel o shift G},
      dist G G' = latticeDist rel shift G.1 G'.1)
    {y z : ℝ → 𝔏} (hy : IsSquareIntegrableFiltration (fun S => oneCoordRank relM (e S)) y)
    (hz : IsSquareIntegrableFiltration (fun S => oneCoordRank relM (e S)) z)
    (hzfin : (Set.range z).Finite) (hzint : ∀ a : ℝ, z a = z ((⌈a⌉ : ℤ) : ℝ))
    {ν : Measure (ℝ × ℝ)} (hν : IsJointRankMeasure (fun S => oneCoordRank relM (e S)) y z ν)
    {ν' : Measure (ℝ × ℝ)}
    (hν' : IsJointRankMeasure (fun S => (relN Unit S ⊥).toReal)
      (fun a => red Unit (coordPower (e (y a) : Submodule ℚ V) Unit))
      (fun a => red Unit (coordPower (e (z a) : Submodule ℚ V) Unit)) ν')
    {ray : ℝ → {G // IsSquareIntegrableLattice L rel o shift G}}
    (hray0 : (ray 0).1 = coordPower o Unit)
    (hray : ∀ t, 0 < t → IsFiltrationLattice C scale
      (fun S => r Unit (coordPower (e S : Submodule ℚ V) Unit))
      (fun a => y (a / t + ∫ p, p.1 ∂ν)) (ray t).1)
    {b : {G // IsSquareIntegrableLattice L rel o shift G} → ℝ}
    (hb : ∀ n, Tendsto (fun t => (dist (ray 0) (ray t) ^ 2 - dist n (ray t) ^ 2) / (2 * t)) atTop
      (𝓝 (b n)))
    {nz : {G // IsSquareIntegrableLattice L rel o shift G}}
    (hnz : IsFiltrationLattice C scale (fun S => r Unit (coordPower (e S : Submodule ℚ V) Unit))
      (fun a => z (a + ∫ p, p.2 ∂ν)) nz.1) :
    b nz ≤ ∫ p, (p.1 - ∫ q, q.1 ∂ν') * (p.2 - ∫ q, q.2 ∂ν') ∂ν' := by
  sorry

/-! ## Layer 5: Arithmetic Gaussian geometries -/

/-- README 5.1: an arithmetic Gaussian geometry: a Gaussian geometry `(M, F, φ)` over `ℚ` such
that (A1) the step families of finitely supported filtrations on disjoint finite sets of
coordinates are independent and (A2) the step family is dense for the rank distance; at every
prime `ℓ`, a closed system `T_ℓ` over `ℤ` (A3) with the scalar condition at `ℓ`, `v_ℓ` the
`ℓ`-adic valuation (A5), a saturated realisation `r_ℓ` of `M`, read over `ℤ`, in `T_ℓ`
((A6)–(A11)), and an action `a^ℓ` of the renaming group on `T_ℓ` by automorphisms ((A12)) with
`a^ℓ_g(r_ℓ S) = r_ℓ(φ_g S)` ((A13)); the prime defect bound (A14): for step subspaces
`U_j = (F x_j)_(b_j)`, an integer `m × n` matrix `v` and `S_0 = ∏_j U_j`,
`S_(i+1) = S_i + v_i·W` with `S_n = W^m`, some row allocation `w` of `[1 | v]` with column sums
`rank U_j` and `rank S_(i+1) − rank S_i` has
`Σ_ℓ log ℓ · Σ_i rel_ℓ(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E([1 | v], w)`; and at every prime `P`,
residue data of `(M, F, φ; T_P, r_P)` over an algebraic closure `k_P` of `F_P` ((A15)–(A21)).
The place at `ℓ` of README (A3), (A4), (A7) is the place of the one-coordinate part of `r_ℓ`
with `B = X` and `Λ = n` (LatticeSystemsWithRealScalingAndPlaces 12.2(a)); it is determined by
`T_ℓ` and `r_ℓ` and is not carried as data. The rank identity and the pairing bound apply at `P`
to the residue data `isResidueData P`: they ask for `CharP (k P) P`, which holds because `k P` is
a field and a `ZMod P`-algebra (`charP_of_injective_algebraMap`). -/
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

/-! ## Layer 6: Arithmetic Gaussian geometries from Gaussian models -/

/-- README 6.1(b)–(d): let `(J, Δ, M, F)` be a power-invariant Gaussian model on the mixed
alphabet and `φ` an action of the renaming group making `(M, F, φ)` a Gaussian geometry over `ℚ`.
Then, with the same `M`, `F` and `φ`, there are closed systems, saturated realisations and
actions at every prime `ℓ` and residue data over an algebraic closure of `F_P` at every prime `P`
forming an arithmetic Gaussian geometry, such that (c) every `r_ℓ` is additive on two step
subspaces, `r_ℓ(U + U') = r_ℓ U + r_ℓ U'`, and (d) the residue ranks are Galois invariant:
`rank(σ(t) · red_P S) = rank(t · red_P S)` for every `F_P`-automorphism `σ` of `k_P`, every matrix
`t` over `k_P` and every distinguished `S`. -/
theorem Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry
    {J : Alphabet.mixed.ColumnMap} {Δ : ℕ → Alphabet.mixed.ColumnMap} {V : Type v}
    [AddCommGroup V] [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏}
    (hZ : Alphabet.mixed.IsPowerInvariantModel J Δ DM relM e F)
    {φ : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℚ (ι → V) →
      Submodule ℚ (ι → V)}
    (hφ : Alphabet.mixed.IsGaussianGeometry DM relM e F φ) :
    ∃ (W : ℕ → Type v) (_ : ∀ ℓ, AddCommGroup (W ℓ))
      (D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
      (o : (ℓ : ℕ) → Submodule ℤ (W ℓ)) (L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
      (C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
      (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
      (act : (ℓ : ℕ) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
        Submodule ℤ (ι → W ℓ))
      (k : Nat.Primes → Type) (_ : ∀ P, Field (k P)) (_ : ∀ P : Nat.Primes, Algebra (ZMod P) (k P))
      (V' : Nat.Primes → Type v) (_ : ∀ P, AddCommGroup (V' P)) (_ : ∀ P, Module (k P) (V' P))
      (DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P)))
      (relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
        Submodule (k P) (ι → V' P) → ℝ≥0∞)
      (𝔏' : Nat.Primes → Type v) (_ : ∀ P, CompleteLattice (𝔏' P))
      (eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P))
      (Φ : (P : Nat.Primes) → (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏' P)
      (φN : (P : Nat.Primes) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) →
        Submodule (k P) (ι → V' P) → Submodule (k P) (ι → V' P))
      (red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)),
      Alphabet.mixed.IsArithmeticGaussianGeometry DM relM e F φ D rel o L shift C scale r act DN
          relN eN Φ φN red ∧
        (∀ ℓ : ℕ, ℓ.Prime → ∀ (x x' : ℝ → Setoid Alphabet.mixed.Space) (a a' : ℝ),
          Alphabet.mixed.IsFinitelySupported x → Alphabet.mixed.IsFinitelySupported x' →
            r ℓ Unit (coordPower ((e (F x a) : Submodule ℚ V) ⊔ (e (F x' a') : Submodule ℚ V))
                Unit) =
              r ℓ Unit (coordPower (e (F x a) : Submodule ℚ V) Unit) ⊔
                r ℓ Unit (coordPower (e (F x' a') : Submodule ℚ V) Unit)) ∧
        ∀ (P : Nat.Primes) (σ : k P ≃ₐ[ZMod P] k P) {κ κ' : Type} [Fintype κ] [Finite κ']
          (t : Matrix κ' κ (k P)) {S : Submodule ℚ (κ → V)}, S ∈ DM κ →
            relN P κ' ((red P κ S).map (matrixAct (t.map σ))) ⊥ =
              relN P κ' ((red P κ S).map (matrixAct t)) ⊥ := by
  sorry

/-- README 6.2(a): every represented Gaussian model on the mixed alphabet gives, through a
power-invariant model and its Gaussian geometry (EntropyProfilesAndGaussianModelsPartII 11.4, 11.5)
and 6.1, an arithmetic Gaussian geometry on the mixed alphabet in which every `r_ℓ` is additive on
two step subspaces and the residue ranks are invariant under every `F_P`-automorphism of `k_P`. -/
theorem Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry
    {J : Alphabet.mixed.ColumnMap} {Δ₀ : ℕ → Alphabet.mixed.ColumnMap} {W₀ : Type v}
    [AddCommGroup W₀] [Module ℚ W₀] {D₀ : (ι : Type) → Set (Submodule ℚ (ι → W₀))}
    {rel₀ : (ι : Type) → Submodule ℚ (ι → W₀) → Submodule ℚ (ι → W₀) → ℝ≥0∞} {𝔏₀ : Type*}
    [CompleteLattice 𝔏₀] {e₀ : 𝔏₀ ≃o DistOneCoord D₀}
    {F₀ : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏₀}
    (hP : Alphabet.mixed.IsRepresentedModel J Δ₀ D₀ rel₀ e₀ F₀) :
    ∃ (V : Type) (_ : AddCommGroup V) (_ : Module ℚ V)
      (DM : (ι : Type) → Set (Submodule ℚ (ι → V)))
      (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) (𝔏 : Type)
      (_ : CompleteLattice 𝔏) (e : 𝔏 ≃o DistOneCoord DM)
      (F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏)
      (φ : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℚ (ι → V) →
        Submodule ℚ (ι → V))
      (W : ℕ → Type) (_ : ∀ ℓ, AddCommGroup (W ℓ))
      (D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
      (o : (ℓ : ℕ) → Submodule ℤ (W ℓ)) (L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
      (C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
      (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
      (act : (ℓ : ℕ) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
        Submodule ℤ (ι → W ℓ))
      (k : Nat.Primes → Type) (_ : ∀ P, Field (k P)) (_ : ∀ P : Nat.Primes, Algebra (ZMod P) (k P))
      (V' : Nat.Primes → Type) (_ : ∀ P, AddCommGroup (V' P)) (_ : ∀ P, Module (k P) (V' P))
      (DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P)))
      (relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
        Submodule (k P) (ι → V' P) → ℝ≥0∞)
      (𝔏' : Nat.Primes → Type) (_ : ∀ P, CompleteLattice (𝔏' P))
      (eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P))
      (Φ : (P : Nat.Primes) → (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏' P)
      (φN : (P : Nat.Primes) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) →
        Submodule (k P) (ι → V' P) → Submodule (k P) (ι → V' P))
      (red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)),
      Alphabet.mixed.IsArithmeticGaussianGeometry DM relM e F φ D rel o L shift C scale r act DN
          relN eN Φ φN red ∧
        (∀ ℓ : ℕ, ℓ.Prime → ∀ (x x' : ℝ → Setoid Alphabet.mixed.Space) (a a' : ℝ),
          Alphabet.mixed.IsFinitelySupported x → Alphabet.mixed.IsFinitelySupported x' →
            r ℓ Unit (coordPower ((e (F x a) : Submodule ℚ V) ⊔ (e (F x' a') : Submodule ℚ V))
                Unit) =
              r ℓ Unit (coordPower (e (F x a) : Submodule ℚ V) Unit) ⊔
                r ℓ Unit (coordPower (e (F x' a') : Submodule ℚ V) Unit)) ∧
        ∀ (P : Nat.Primes) (σ : k P ≃ₐ[ZMod P] k P) {κ κ' : Type} [Fintype κ] [Finite κ']
          (t : Matrix κ' κ (k P)) {S : Submodule ℚ (κ → V)}, S ∈ DM κ →
            relN P κ' ((red P κ S).map (matrixAct (t.map σ))) ⊥ =
              relN P κ' ((red P κ S).map (matrixAct t)) ⊥ := by
  sorry

/-- README 6.2(b): every seed model on the mixed alphabet gives, through a represented model
(EntropyProfilesAndGaussianModelsPartII 9.5) and 6.2(a), an arithmetic Gaussian geometry on the
mixed alphabet in which every `r_ℓ` is additive on two step subspaces and the residue ranks are
invariant under every `F_P`-automorphism of `k_P`. -/
theorem Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed {W₀ : Type v}
    [AddCommGroup W₀] [Module ℚ W₀] {D₀ : (ι : Type) → Set (Submodule ℚ (ι → W₀))}
    {rel₀ : (ι : Type) → Submodule ℚ (ι → W₀) → Submodule ℚ (ι → W₀) → ℝ≥0∞} {𝔏₀ : Type*}
    [CompleteLattice 𝔏₀] {e₀ : 𝔏₀ ≃o DistOneCoord D₀}
    {F₀ : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏₀} {Δ₀ : ℕ → Alphabet.mixed.ColumnMap}
    (hm : Alphabet.mixed.IsSeedModel D₀ rel₀ e₀ F₀ Δ₀) :
    ∃ (V : Type) (_ : AddCommGroup V) (_ : Module ℚ V)
      (DM : (ι : Type) → Set (Submodule ℚ (ι → V)))
      (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) (𝔏 : Type)
      (_ : CompleteLattice 𝔏) (e : 𝔏 ≃o DistOneCoord DM)
      (F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏)
      (φ : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℚ (ι → V) →
        Submodule ℚ (ι → V))
      (W : ℕ → Type) (_ : ∀ ℓ, AddCommGroup (W ℓ))
      (D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
      (o : (ℓ : ℕ) → Submodule ℤ (W ℓ)) (L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
      (C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
      (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
      (act : (ℓ : ℕ) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
        Submodule ℤ (ι → W ℓ))
      (k : Nat.Primes → Type) (_ : ∀ P, Field (k P)) (_ : ∀ P : Nat.Primes, Algebra (ZMod P) (k P))
      (V' : Nat.Primes → Type) (_ : ∀ P, AddCommGroup (V' P)) (_ : ∀ P, Module (k P) (V' P))
      (DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P)))
      (relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
        Submodule (k P) (ι → V' P) → ℝ≥0∞)
      (𝔏' : Nat.Primes → Type) (_ : ∀ P, CompleteLattice (𝔏' P))
      (eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P))
      (Φ : (P : Nat.Primes) → (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏' P)
      (φN : (P : Nat.Primes) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) →
        Submodule (k P) (ι → V' P) → Submodule (k P) (ι → V' P))
      (red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)),
      Alphabet.mixed.IsArithmeticGaussianGeometry DM relM e F φ D rel o L shift C scale r act DN
          relN eN Φ φN red ∧
        (∀ ℓ : ℕ, ℓ.Prime → ∀ (x x' : ℝ → Setoid Alphabet.mixed.Space) (a a' : ℝ),
          Alphabet.mixed.IsFinitelySupported x → Alphabet.mixed.IsFinitelySupported x' →
            r ℓ Unit (coordPower ((e (F x a) : Submodule ℚ V) ⊔ (e (F x' a') : Submodule ℚ V))
                Unit) =
              r ℓ Unit (coordPower (e (F x a) : Submodule ℚ V) Unit) ⊔
                r ℓ Unit (coordPower (e (F x' a') : Submodule ℚ V) Unit)) ∧
        ∀ (P : Nat.Primes) (σ : k P ≃ₐ[ZMod P] k P) {κ κ' : Type} [Fintype κ] [Finite κ']
          (t : Matrix κ' κ (k P)) {S : Submodule ℚ (κ → V)}, S ∈ DM κ →
            relN P κ' ((red P κ S).map (matrixAct (t.map σ))) ⊥ =
              relN P κ' ((red P κ S).map (matrixAct t)) ⊥ := by
  sorry

/-- README 6.2(c), with (a) and (b): every binary seed model gives, through the seed model on the
mixed alphabet, a represented model and a power-invariant model, an arithmetic Gaussian geometry on
the mixed alphabet in which every `r_ℓ` is additive on two step subspaces and the residue ranks are
invariant under every `F_P`-automorphism of `k_P`. -/
theorem Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry {W₀ : Type v}
    [AddCommGroup W₀] [Module ℚ W₀] {D₀ : (ι : Type) → Set (Submodule ℚ (ι → W₀))}
    {rel₀ : (ι : Type) → Submodule ℚ (ι → W₀) → Submodule ℚ (ι → W₀) → ℝ≥0∞} {𝔏₀ : Type*}
    [CompleteLattice 𝔏₀] {e₀ : 𝔏₀ ≃o DistOneCoord D₀}
    {F₀ : (ℝ → Setoid Alphabet.binary.Space) → ℝ → 𝔏₀} {Δ₀ : ℕ → Alphabet.binary.ColumnMap}
    (hm : Alphabet.binary.IsSeedModel D₀ rel₀ e₀ F₀ Δ₀) :
    ∃ (V : Type) (_ : AddCommGroup V) (_ : Module ℚ V)
      (DM : (ι : Type) → Set (Submodule ℚ (ι → V)))
      (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) (𝔏 : Type)
      (_ : CompleteLattice 𝔏) (e : 𝔏 ≃o DistOneCoord DM)
      (F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏)
      (φ : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℚ (ι → V) →
        Submodule ℚ (ι → V))
      (W : ℕ → Type) (_ : ∀ ℓ, AddCommGroup (W ℓ))
      (D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
      (o : (ℓ : ℕ) → Submodule ℤ (W ℓ)) (L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
      (C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
      (scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
      (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
      (act : (ℓ : ℕ) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
        Submodule ℤ (ι → W ℓ))
      (k : Nat.Primes → Type) (_ : ∀ P, Field (k P)) (_ : ∀ P : Nat.Primes, Algebra (ZMod P) (k P))
      (V' : Nat.Primes → Type) (_ : ∀ P, AddCommGroup (V' P)) (_ : ∀ P, Module (k P) (V' P))
      (DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P)))
      (relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
        Submodule (k P) (ι → V' P) → ℝ≥0∞)
      (𝔏' : Nat.Primes → Type) (_ : ∀ P, CompleteLattice (𝔏' P))
      (eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P))
      (Φ : (P : Nat.Primes) → (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏' P)
      (φN : (P : Nat.Primes) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) →
        Submodule (k P) (ι → V' P) → Submodule (k P) (ι → V' P))
      (red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)),
      Alphabet.mixed.IsArithmeticGaussianGeometry DM relM e F φ D rel o L shift C scale r act DN
          relN eN Φ φN red ∧
        (∀ ℓ : ℕ, ℓ.Prime → ∀ (x x' : ℝ → Setoid Alphabet.mixed.Space) (a a' : ℝ),
          Alphabet.mixed.IsFinitelySupported x → Alphabet.mixed.IsFinitelySupported x' →
            r ℓ Unit (coordPower ((e (F x a) : Submodule ℚ V) ⊔ (e (F x' a') : Submodule ℚ V))
                Unit) =
              r ℓ Unit (coordPower (e (F x a) : Submodule ℚ V) Unit) ⊔
                r ℓ Unit (coordPower (e (F x' a') : Submodule ℚ V) Unit)) ∧
        ∀ (P : Nat.Primes) (σ : k P ≃ₐ[ZMod P] k P) {κ κ' : Type} [Fintype κ] [Finite κ']
          (t : Matrix κ' κ (k P)) {S : Submodule ℚ (κ → V)}, S ∈ DM κ →
            relN P κ' ((red P κ S).map (matrixAct (t.map σ))) ⊥ =
              relN P κ' ((red P κ S).map (matrixAct t)) ⊥ := by
  sorry

end TauCetiRoadmap.ArithmeticGaussianGeometriesPartII
