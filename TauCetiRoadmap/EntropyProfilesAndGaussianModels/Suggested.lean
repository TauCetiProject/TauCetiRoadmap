module

public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.UniformOn
public import TauCeti.InformationTheory.LabelEntropy

/-!
# Entropy profiles and Gaussian models: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* the Gram formula (5.6): `profilePairing_eq_sum`;
* associativity of convolution along a chain (6.2): `supConv_assoc_of_comparable` and
  `supConv_filtrationDilation_add`;
* the box inequality (9.5): `colRankIntegral_supConv_le`, its equality case
  `colRankIntegral_supConv_eq_of_independent` and the decrease along dilations
  `antitone_colRankIntegral_supConv_filtrationDilation`;
* the consequences of the Gaussian chain law (10.3): `IsGaussianOnChains.apply_zeroPath`,
  `IsGaussianOnChains.single` and `IsGaussianOnChains.pair`.

Conventions of the formal statements:

* A coordinate alphabet is the structure `Alphabet`; its sample space `Ω` is `Alphabet.Space`,
  partitions are Mathlib's `Setoid` with its complete lattice, and a path is a map
  `ℝ → Setoid A.Space`. The entropy `H_I` is Tau Ceti's `TauCeti.labelEntropy` under Mathlib's
  `ProbabilityTheory.uniformOn`.
* The filtration strand restates, with the same bodies, the definitions of
  ContinuousRankLatticesAndFiltrations it needs (`IsRealValuedLattice`,
  `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`,
  `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`,
  `IsMeasuredSystem`, `IsFiniteMassSystem`), those of ContinuousRankLatticesAndFiltrationsPartII
  (`constFiltration`, `filtrationDilation`) and the column span `colSpan` of
  RealisationOfMatrixRankFunctionals, since this file cannot import another roadmap. As there, a
  continuous rank lattice carries its complete-lattice structure.
* The L² filtrations of a finite-mass system are those of its lattice of distinguished
  one-coordinate subspaces with its complete-lattice structure (ContinuousRankLatticesAndFiltrations
  1.3(d), 10.3). Its joins are not joins of submodules, so a statement takes a complete lattice `L`
  with an order isomorphism `e : L ≃o DistOneCoord D` onto the distinguished one-coordinate
  subspaces; such a pair exists, and the order fixes the complete-lattice structure of `L`. The rank
  on `L` is `S ↦ oneCoordRank rel (e S)`.
* Integer matrices act through `ℤ → R` (`Matrix.map` with `Int.cast`); index types of matrices are
  finite types of the lowest universe, as for submodule systems.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set
open scoped ENNReal NNReal

universe u v

namespace TauCetiRoadmap.EntropyProfilesAndGaussianModels

/-! ## Definitions of the supplier roadmaps -/

/-- ContinuousRankLatticesAndFiltrations 1.1: a real-valued lattice is a lattice with a function
`val : L → ℝ` that is modular, strictly monotone, and has limits along monotone sequences on which
it is bounded: an increasing sequence with `val` bounded above has an upper bound `b` with
`val (u n) → val b`, and dually. -/
structure IsRealValuedLattice {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  strictMono : StrictMono val
  upper_limit : ∀ u : ℕ → L, Monotone u → BddAbove (range (val ∘ u)) →
    ∃ b, (∀ n, u n ≤ b) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))
  lower_limit : ∀ u : ℕ → L, Antitone u → BddBelow (range (val ∘ u)) →
    ∃ b, (∀ n, b ≤ u n) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))

/-- ContinuousRankLatticesAndFiltrations 1.1: a continuous rank lattice is a bounded real-valued
lattice with `val ⊥ = 0`. -/
structure IsContinuousRankLattice {L : Type*} [Lattice L] [BoundedOrder L] (val : L → ℝ) : Prop
    extends IsRealValuedLattice val where
  val_bot : val ⊥ = 0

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

/-- ContinuousRankLatticesAndFiltrations 4.2: `ν` is a joint rank measure of `x` and `y` if it is
a finite Borel measure on `ℝ²` with `ν([a, ∞) × [b, ∞)) = val (x a ⊓ y b)` for all `a, b`. -/
def IsJointRankMeasure {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L)
    (ν : Measure (ℝ × ℝ)) : Prop :=
  IsFiniteMeasure ν ∧ ∀ a b, ν (Ici a ×ˢ Ici b) = ENNReal.ofReal (val (x a ⊓ y b))

/-- ContinuousRankLatticesAndFiltrations 5.1: the L² distance
`d(x, y) = (2 ∫_0^∞ [I(x, y, r) + I(y, x, r)] dr)^(1/2)`, where
`I(x, y, r) = ∫ rel(x_a, y_(a − r)) da`. -/
def filtrationDist {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((∫ a, relRank val (x a) (y (a - r))) + ∫ a, relRank val (y a) (x (a - r))))

/-- ContinuousRankLatticesAndFiltrations 7.1: the sup-convolution
`(x ∗ y)_c = ⨅_(c' < c) ⨆_b (x_b ⊓ y_(c' − b))`. -/
def supConv {L : Type*} [CompleteLattice L] (x y : ℝ → L) : ℝ → L :=
  fun c => ⨅ c' ∈ Iio c, ⨆ b, x b ⊓ y (c' - b)

/-- ContinuousRankLatticesAndFiltrations, Layer 8: the integrated degree
`ID_deg(z) = ∫_(a > 0) deg(z_a) da + ∫_(a ≤ 0) (deg(z_a) − deg(⊤)) da`; for `deg = val` it is the
first moment `m(z)` (ContinuousRankLatticesAndFiltrations 8.1(b)). -/
def degreeIntegral {L : Type*} [CompleteLattice L] (deg : L → ℝ) (z : ℝ → L) : ℝ :=
  (∫ a in Ioi 0, deg (z a)) + ∫ a in Iic 0, (deg (z a) - deg ⊤)

/-- ContinuousRankLatticesAndFiltrations 3.2: the constant filtration `const_c`, which is `⊤` for
`a ≤ c` and `⊥` for `a > c`. -/
def constFiltration {L : Type*} [Lattice L] [BoundedOrder L] (c : ℝ) : ℝ → L :=
  fun a => if a ≤ c then ⊤ else ⊥

/-- ContinuousRankLatticesAndFiltrations 3.3(b): the dilation `t·x`, with `(t·x)_a = x_(a/t)` for
`t > 0` and `0·x = const_0`. -/
def filtrationDilation {L : Type*} [Lattice L] [BoundedOrder L] (t : ℝ≥0) (x : ℝ → L) : ℝ → L :=
  fun a => if t = 0 then constFiltration 0 a else x (a / t)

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

/-- ContinuousRankLatticesAndFiltrations 10.1: a relative size `rel` on a submodule system `D`,
with values in `[0, ∞]`, makes it a measured system if `rel(A, B) = 0` for `A ⊆ B`,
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

/-- RealisationOfMatrixRankFunctionals 1.3: the column span `v[U] = Σ_i v_i · U_i ⊆ W^κ` of a
family `U` of submodules of `W` under a `κ × ι` matrix `v`, where
`v_i · U_i = {(v_(k i) • w)_k : w ∈ U_i}` is the column image of `U_i` under the `i`-th column of
`v`. -/
def colSpan {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (U : ι → Submodule R W) (v : Matrix κ ι R) : Submodule R (κ → W) :=
  ⨆ i, (U i).map (LinearMap.pi fun k => v k i • LinearMap.id)

/-! ## Conventions: index types and matrices -/

/-- README, Conventions: an integer `ρ × κ` matrix has the unit-column condition if every unit
vector `e_j`, `j ∈ ρ`, is one of its columns. -/
def HasUnitColumns {ρ κ : Type*} [DecidableEq ρ] (v : Matrix ρ κ ℤ) : Prop :=
  ∀ j, ∃ i, (fun k => v k i) = Pi.single j 1

/-! ## Layer 1: The sample space of a coordinate alphabet -/

/-- README 1.1: a coordinate alphabet: a type of coordinates with an alphabet `Fin (card n)` of at
least two letters at each coordinate `n`. -/
structure Alphabet where
  /-- The coordinates. -/
  Coord : Type u
  /-- The number of letters at each coordinate. -/
  card : Coord → ℕ
  two_le_card : ∀ n, 2 ≤ card n

namespace Alphabet

/-- README 1.1: every coordinate has the letter `0`. -/
instance (A : Alphabet.{u}) (n : A.Coord) : NeZero (A.card n) :=
  ⟨by have := A.two_le_card n; omega⟩

/-- README 1.1: the sample space `Ω = ∏_n Fin (card n)`. -/
abbrev Space (A : Alphabet.{u}) : Type u :=
  (n : A.Coord) → Fin (A.card n)

/-- README 1.1: the finite product `Ω_I = ∏_(n ∈ I) Fin (card n)`. -/
abbrev Block (A : Alphabet.{u}) (I : Finset A.Coord) : Type u :=
  (n : I) → Fin (A.card n)

/-- README 1.1: the extension by zero `ext : Ω_I → Ω`, equal to `a` on `I` and to `0` off `I`. -/
def zeroExtend (A : Alphabet.{u}) (I : Finset A.Coord) (a : A.Block I) : A.Space := by
  classical
  exact fun n => if h : n ∈ I then a ⟨n, h⟩ else 0

/-- README 1.2: the coordinate partition `π_I`: two points are related when they agree on `I`. -/
def agreeOn (A : Alphabet.{u}) (I : Finset A.Coord) : Setoid A.Space :=
  Setoid.ker fun (ω : A.Space) (n : I) => ω n

/-- README 1.2: the partition `π^I`: two points are related when they agree off `I`. -/
def agreeOff (A : Alphabet.{u}) (I : Finset A.Coord) : Setoid A.Space :=
  Setoid.ker fun (ω : A.Space) (n : {n // n ∉ I}) => ω n

/-! ## Layer 2: The renaming group -/

/-- README 2.1: a renaming on `I`: a permutation of `Ω` that fixes the coordinates off `I` and
maps points that agree on `I` to points that agree on `I`. -/
def IsRenamingOn (A : Alphabet.{u}) (I : Finset A.Coord) (g : Equiv.Perm A.Space) : Prop :=
  (∀ ω n, n ∉ I → g ω n = ω n) ∧ ∀ ω ω', (∀ n ∈ I, ω n = ω' n) → ∀ n ∈ I, g ω n = g ω' n

/-! ## Layer 3: Entropy of partitions -/

/-- README 3.1: `H(I) = Σ_(n ∈ I) log card(n)`, in nats. -/
def fullEntropy (A : Alphabet.{u}) (I : Finset A.Coord) : ℝ :=
  ∑ n ∈ I, Real.log (A.card n)

/-- README 3.1: the entropy `H_I(Y)` of a partition on `I`: the entropy, under the uniform law of
`Ω_I`, of the label sending `a` to its class in the trace of `Y` on the slice, the partition of
`Ω_I` pulled back along the extension by zero. -/
def traceEntropy (A : Alphabet.{u}) (I : Finset A.Coord) (Y : Setoid A.Space) : ℝ := by
  classical
  exact TauCeti.labelEntropy (uniformOn (Set.univ : Set (A.Block I)))
    (fun a => Quotient.mk (Y.comap (A.zeroExtend I)) a)

/-! ## Layer 4: Partition filtrations on finite sets of coordinates -/

/-- README 4.1: a path `x : ℝ → Setoid Ω` is a filtration on `I` if it is increasing, has finitely
many values, is constant on an interval `(t − ε, t]` to the left of every `t`, takes the values
`⊥` and `⊤`, is supported on `I` at positive times, and at times `t ≤ 0` equals its restriction
`x_t ⊔ π_I` met with `π^I`. -/
structure IsPartitionFiltration (A : Alphabet.{u}) (I : Finset A.Coord)
    (x : ℝ → Setoid A.Space) : Prop where
  monotone : Monotone x
  finite_range : (range x).Finite
  locally_const_left : ∀ t, ∃ ε > 0, ∀ s ∈ Ioc (t - ε) t, x s = x t
  exists_eq_bot : ∃ t, x t = ⊥
  exists_eq_top : ∃ t, x t = ⊤
  agreeOn_le : ∀ t, 0 < t → A.agreeOn I ≤ x t
  eq_inf_agreeOff : ∀ t, t ≤ 0 → x t = (x t ⊔ A.agreeOn I) ⊓ A.agreeOff I

/-- README 4.1: two paths are on a common chain over `I` if every restricted level `x_s ⊔ π_I` is
comparable with every restricted level `x'_t ⊔ π_I`. -/
def IsOnCommonChain (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : Prop :=
  ∀ s t, x s ⊔ A.agreeOn I ≤ x' t ⊔ A.agreeOn I ∨ x' t ⊔ A.agreeOn I ≤ x s ⊔ A.agreeOn I

/-- README 4.2: the path `zero`, equal to `⊥` for `t ≤ 0` and to `⊤` for `t > 0`. -/
def zeroPath (A : Alphabet.{u}) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⊥ else ⊤

/-- README 4.2: the dilation `D_ξ x : t ↦ x_(t/ξ)`. -/
def pathDilation (A : Alphabet.{u}) (ξ : ℝ) (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => x (t / ξ)

/-- README 4.2: the sum of two paths: their join at times `t ≤ 0` and their meet at times
`t > 0`. -/
def pathSum (A : Alphabet.{u}) (x x' : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then x t ⊔ x' t else x t ⊓ x' t

/-! ## Layer 5: Entropy profiles -/

/-- README 5.1: the entropy quantile `q_x(h) = sup {t : H_I(x_t ⊔ π_I) ≥ h}`. -/
def profileQuantile (A : Alphabet.{u}) (I : Finset A.Coord) (x : ℝ → Setoid A.Space) (h : ℝ) :
    ℝ :=
  sSup {t | h ≤ A.traceEntropy I (x t ⊔ A.agreeOn I)}

/-- README 5.3: the profile pairing `⟨x, x'⟩_I = ∫_0^(H(I)) q_x q_x' dh`. -/
def profilePairing (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : ℝ :=
  ∫ h in Ioc 0 (A.fullEntropy I), A.profileQuantile I x h * A.profileQuantile I x' h

/-- README 5.3: the profile distance `d_I(x, x') = (∫_0^(H(I)) (q_x − q_x')² dh)^(1/2)`. -/
def profileDist (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : ℝ :=
  Real.sqrt (∫ h in Ioc 0 (A.fullEntropy I),
    (A.profileQuantile I x h - A.profileQuantile I x' h) ^ 2)

/-- README 5.6, the Gram formula: let `x, x'` be filtrations on `I` and
`π_I = Y_0 < Y_1 < ⋯ < Y_r = ⊤` a strict chain of partitions containing every restricted level of
`x` and of `x'`. With `ξ_i = sup {t : x_t ⊔ π_I ≤ Y_i}` and `ξ'_i` likewise,
`⟨x, x'⟩_I = Σ_(i < r) ξ_i ξ'_i (H_I(Y_i) − H_I(Y_(i+1)))`. -/
theorem profilePairing_eq_sum (A : Alphabet.{u}) (I : Finset A.Coord)
    {x x' : ℝ → Setoid A.Space} (hx : A.IsPartitionFiltration I x)
    (hx' : A.IsPartitionFiltration I x') {r : ℕ} (Y : Fin (r + 1) → Setoid A.Space)
    (hY : StrictMono Y) (hY₀ : Y 0 = A.agreeOn I) (hYr : Y (Fin.last r) = ⊤)
    (hxY : ∀ t, x t ⊔ A.agreeOn I ∈ range Y) (hx'Y : ∀ t, x' t ⊔ A.agreeOn I ∈ range Y) :
    A.profilePairing I x x' = ∑ i : Fin r,
      sSup {t | x t ⊔ A.agreeOn I ≤ Y i.castSucc} * sSup {t | x' t ⊔ A.agreeOn I ≤ Y i.castSucc} *
        (A.traceEntropy I (Y i.castSucc) - A.traceEntropy I (Y i.succ)) := by
  sorry

end Alphabet

/-! ## Layer 6: Convolution along a chain -/

/-- README 6.2(a): in a continuous rank lattice, if every value of `x` is comparable with every
value of `y`, then `(x ∗ y) ∗ z = x ∗ (y ∗ z)` for every L² filtration `z`. -/
theorem supConv_assoc_of_comparable {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y z : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hy : IsSquareIntegrableFiltration val y) (hz : IsSquareIntegrableFiltration val z)
    (hxy : ∀ a b, x a ≤ y b ∨ y b ≤ x a) :
    supConv (supConv x y) z = supConv x (supConv y z) := by
  sorry

/-- README 6.2(b): in a continuous rank lattice, `((a + b)·z) ∗ y = (a·z) ∗ ((b·z) ∗ y)` for all
L² filtrations `y, z` and all `a, b ≥ 0`. -/
theorem supConv_filtrationDilation_add {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {y z : ℝ → L} (hy : IsSquareIntegrableFiltration val y)
    (hz : IsSquareIntegrableFiltration val z) (a b : ℝ≥0) :
    supConv (filtrationDilation (a + b) z) y =
      supConv (filtrationDilation a z) (supConv (filtrationDilation b z) y) := by
  sorry

/-! ## Layer 7: Independent closed classes -/

/-- README 7.1 (with ContinuousRankLatticesAndFiltrations 9.2): the rectangle product
`S ⊠ T ⊆ W^(ι × κ)` of `S ⊆ W^ι` and `T ⊆ W^κ`, the arrays all of whose columns lie in `S` and all
of whose rows lie in `T`. -/
def rectangleProduct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (S : Submodule R (ι → W)) (T : Submodule R (κ → W)) : Submodule R (ι × κ → W) :=
  (⨅ k, S.comap (LinearMap.pi fun i => LinearMap.proj (R := R) (φ := fun _ : ι × κ => W) (i, k))) ⊓
    ⨅ i, T.comap (LinearMap.pi fun k => LinearMap.proj (R := R) (φ := fun _ : ι × κ => W) (i, k))

/-- README 7.1: a closed class of a submodule system `D` is a family `𝒲` of distinguished
subspaces that contains `0` and is closed under intersections, sums, images and preimages. -/
def IsClosedClass {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D 𝒲 : (ι : Type) → Set (Submodule R (ι → W))) : Prop :=
  IsSubmoduleSystem 𝒲 ∧ ∀ (ι : Type) [Finite ι], 𝒲 ι ⊆ D ι

/-- README 7.1: two families are independent if `rank(S ⊠ T) = rank(S) · rank(T)` for all finite
`ι, κ`, all `S ∈ 𝒲(ι)` and all `T ∈ 𝒲'(κ)`. -/
def AreIndependentClasses {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (𝒲 𝒲' : (ι : Type) → Set (Submodule R (ι → W))) : Prop :=
  ∀ (ι κ : Type) [Finite ι] [Finite κ], ∀ S ∈ 𝒲 ι, ∀ T ∈ 𝒲' κ,
    rel (ι × κ) (rectangleProduct S T) ⊥ = rel ι S ⊥ * rel κ T ⊥

/-! ## Layer 8: Column systems and the axiom packages -/

/-- README 8.4: `G(d, ϑ) = E max(dZ − ϑ, 0)` for a standard normal variable `Z`. -/
def gaussianExcess (d ϑ : ℝ) : ℝ :=
  ∫ z, max (d * z - ϑ) 0 ∂(gaussianReal 0 1)

/-- README 8.5: the closure conditions on a predicate `Q` on paths: `Q(x)` implies that `x` is
finitely supported; `Q` is stable under dilations `D_ξ` for `ξ > 0` and under transport by
renamings; `Q(zero)`; and `Q(x)`, `Q(x')` for filtrations on disjoint sets imply `Q(x + x')`. -/
structure Alphabet.IsStablePathPredicate (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop) :
    Prop where
  exists_filtration : ∀ x, Q x → ∃ I, A.IsPartitionFiltration I x
  dilation : ∀ x (ξ : ℝ), 0 < ξ → Q x → Q (A.pathDilation ξ x)
  transport : ∀ x (I : Finset A.Coord) (g : Equiv.Perm A.Space), A.IsRenamingOn I g → Q x →
    Q fun t => (x t).comap g.symm
  zeroPath : Q A.zeroPath
  sum : ∀ x x' (I I' : Finset A.Coord), Disjoint I I' → A.IsPartitionFiltration I x →
    A.IsPartitionFiltration I' x' → Q x → Q x' → Q (A.pathSum x x')

/-! ## Layer 9: Integrated column rank -/

/-- README, Conventions: the distinguished one-coordinate subspaces of a submodule system, the
submodules `V` of `W` whose power `V^1` is distinguished, ordered by inclusion. -/
abbrev DistOneCoord {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Type v :=
  {V : Submodule R W // Submodule.pi Set.univ (fun _ : Unit => V) ∈ D Unit}

/-- README, Conventions: the rank `rel(V^1, 0)` of a one-coordinate subspace `V`, as a real
number. -/
def oneCoordRank {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) (V : Submodule R W) :
    ℝ :=
  (rel Unit (Submodule.pi Set.univ fun _ : Unit => V) ⊥).toReal

/-- README 9.1: the integrated column rank
`icr(v, U, β) = ∫ (rank v[(U_i(b − β_i))_i] − card(ρ) · 1_(b < 0)) db` of an integer `ρ × κ`
matrix `v`, families `U_i` of one-coordinate subspaces indexed by the level, and shifts `β`; the
Bochner integral gives `0` when the integrand is not integrable. -/
def colRankIntegral {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) {ρ κ : Type}
    [Fintype ρ] (v : Matrix ρ κ ℤ) (U : κ → ℝ → Submodule R W) (β : κ → ℝ) : ℝ :=
  ∫ b, ((rel ρ (colSpan (fun i => U i (b - β i)) (v.map (Int.cast : ℤ → R))) ⊥).toReal -
    (Fintype.card ρ : ℝ) * (Iio (0 : ℝ)).indicator (fun _ => (1 : ℝ)) b)

/-- README 9.5, the box inequality: in a mass-one system over a commutative ring, for an integer
matrix `v` with the unit-column condition, an L² filtration `z` and L² filtrations `y_i`,
`icr(v, (z ∗ y_i)_i, β) ≤ icr(v, y, β) + card(ρ) · m(z)`. -/
theorem colRankIntegral_supConv_le {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) (hmass : rel Unit ⊤ ⊥ = 1) {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) {ρ κ : Type} [Fintype ρ] [DecidableEq ρ] [Fintype κ]
    (v : Matrix ρ κ ℤ) (hv : HasUnitColumns v) {z : ℝ → L}
    (hz : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) z) {y : κ → ℝ → L}
    (hy : ∀ i, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (y i))
    (β : κ → ℝ) :
    colRankIntegral rel v (fun i b => e (supConv z (y i) b)) β ≤
      colRankIntegral rel v (fun i b => e (y i b)) β +
        Fintype.card ρ * degreeIntegral (fun S => oneCoordRank rel (e S)) z := by
  sorry

/-- README 9.5, the equality case: if the steps of all `y_i` lie in a closed class `𝒲` and those
of `z` in a closed class `𝒲'` independent of `𝒲`, then
`icr(v, (z ∗ y_i)_i, β) = icr(v, y, β) + card(ρ) · m(z)`. -/
theorem colRankIntegral_supConv_eq_of_independent {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) (hmass : rel Unit ⊤ ⊥ = 1) {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) {ρ κ : Type} [Fintype ρ] [DecidableEq ρ] [Fintype κ]
    (v : Matrix ρ κ ℤ) (hv : HasUnitColumns v) {z : ℝ → L}
    (hz : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) z) {y : κ → ℝ → L}
    (hy : ∀ i, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (y i))
    {𝒲 𝒲' : (ι : Type) → Set (Submodule R (ι → W))} (h𝒲 : IsClosedClass D 𝒲)
    (h𝒲' : IsClosedClass D 𝒲') (hind : AreIndependentClasses rel 𝒲 𝒲')
    (hyW : ∀ i a, Submodule.pi Set.univ (fun _ : Unit => (e (y i a) : Submodule R W)) ∈ 𝒲 Unit)
    (hzW : ∀ a, Submodule.pi Set.univ (fun _ : Unit => (e (z a) : Submodule R W)) ∈ 𝒲' Unit)
    (β : κ → ℝ) :
    colRankIntegral rel v (fun i b => e (supConv z (y i) b)) β =
      colRankIntegral rel v (fun i b => e (y i b)) β +
        Fintype.card ρ * degreeIntegral (fun S => oneCoordRank rel (e S)) z := by
  sorry

/-- README 9.5, the decrease: if `m(z) = 0`, then `ϱ ↦ icr(v, (ϱ·z ∗ y_i)_i, β)` is decreasing
on `[0, ∞)`. -/
theorem antitone_colRankIntegral_supConv_filtrationDilation {R : Type u} {W : Type v}
    [CommRing R] [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) (hmass : rel Unit ⊤ ⊥ = 1) {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) {ρ κ : Type} [Fintype ρ] [DecidableEq ρ] [Fintype κ]
    (v : Matrix ρ κ ℤ) (hv : HasUnitColumns v) {z : ℝ → L}
    (hz : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) z)
    (hz₀ : degreeIntegral (fun S => oneCoordRank rel (e S)) z = 0) {y : κ → ℝ → L}
    (hy : ∀ i, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (y i))
    (β : κ → ℝ) :
    Antitone fun ϱ : ℝ≥0 =>
      colRankIntegral rel v (fun i b => e (supConv (filtrationDilation ϱ z) (y i) b)) β := by
  sorry

/-! ## Layer 10: The Gaussian chain law -/

/-- README 10.1: a map `F` from paths to filtrations of a lattice with rank `val` has the Gaussian
chain law for `Q` if, for all `x, x'` with `Q(x)`, `Q(x')` that are filtrations on `I` on a common
chain over `I`, and all reals `p, q, r` with `p² = ⟨x, x⟩_I`, `pq = ⟨x, x'⟩_I` and
`q² + r² = ⟨x', x'⟩_I`, the joint step ranks are the Gaussian quadrant probabilities
`rank((F x)_a ⊓ (F x')_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for independent standard normal `Z₁, Z₂`. -/
def Alphabet.IsGaussianOnChains (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    {L : Type*} [Lattice L] (val : L → ℝ) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop :=
  ∀ (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space), Q x → Q x' →
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I x' → A.IsOnCommonChain I x x' →
    ∀ p q r : ℝ, p ^ 2 = A.profilePairing I x x → p * q = A.profilePairing I x x' →
      q ^ 2 + r ^ 2 = A.profilePairing I x' x' → ∀ a b,
        val (F x a ⊓ F x' b) =
          ((gaussianReal 0 1).prod (gaussianReal 0 1)).real
            {w | a ≤ p * w.1 ∧ b ≤ q * w.1 + r * w.2}

/-- README 10.3: in a mass-one system, if `Q` satisfies the closure conditions and a map `F` from
paths to L² filtrations has the Gaussian chain law for `Q`, then `F(zero) = const_0`. -/
theorem Alphabet.IsGaussianOnChains.apply_zeroPath {A : Alphabet.{u}}
    {Q : (ℝ → Setoid A.Space) → Prop} (hQ : A.IsStablePathPredicate Q) {R W : Type*} [CommRing R]
    [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) (hmass : rel Unit ⊤ ⊥ = 1) {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) {F : (ℝ → Setoid A.Space) → ℝ → L}
    (hF : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x))
    (hG : A.IsGaussianOnChains Q (fun S => oneCoordRank rel (e S)) F) :
    F A.zeroPath = constFiltration 0 := by
  sorry

/-- README 10.3, one filtration: under the hypotheses of `IsGaussianOnChains.apply_zeroPath`, for
`Q(x)` with `x` a filtration on `I` and `‖x‖ = ⟨x, x⟩_I^(1/2)`: `m(F x) = 0`, `‖F x‖ = ‖x‖`,
`rank((F x)_b) = P(‖x‖Z ≥ b)` for every `b`, and `F(D_ξ x) = ξ·F x` for `ξ > 0`. -/
theorem Alphabet.IsGaussianOnChains.single {A : Alphabet.{u}}
    {Q : (ℝ → Setoid A.Space) → Prop} (hQ : A.IsStablePathPredicate Q) {R W : Type*} [CommRing R]
    [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) (hmass : rel Unit ⊤ ⊥ = 1) {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) {F : (ℝ → Setoid A.Space) → ℝ → L}
    (hF : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x))
    (hG : A.IsGaussianOnChains Q (fun S => oneCoordRank rel (e S)) F)
    {I : Finset A.Coord} {x : ℝ → Setoid A.Space} (hQx : Q x) (hx : A.IsPartitionFiltration I x) :
    degreeIntegral (fun S => oneCoordRank rel (e S)) (F x) = 0 ∧
      filtrationDist (fun S => oneCoordRank rel (e S)) (F x) (constFiltration 0) =
        Real.sqrt (A.profilePairing I x x) ∧
      (∀ b, oneCoordRank rel (e (F x b)) =
        (gaussianReal 0 1).real {w | b ≤ Real.sqrt (A.profilePairing I x x) * w}) ∧
      ∀ ξ : ℝ≥0, 0 < ξ → F (A.pathDilation ξ x) = filtrationDilation ξ (F x) := by
  sorry

/-- README 10.3, pairs: under the hypotheses of `IsGaussianOnChains.apply_zeroPath` other than the
closure conditions, for `Q(x)`, `Q(x')` with `x, x'` filtrations on `I` on a common chain over `I`:
the mixed moment `∫ st dν_(F x, F x')` is `⟨x, x'⟩_I`, `d(F x, F x') = d_I(x, x')`, and the
integrated column rank of the two-column test is
`icr((1 1), (F x, F x'), (0, ϑ)) = ϑ + G(d_I(x, x'), ϑ)`. -/
theorem Alphabet.IsGaussianOnChains.pair {A : Alphabet.{u}}
    {Q : (ℝ → Setoid A.Space) → Prop} {R W : Type*} [CommRing R]
    [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) (hmass : rel Unit ⊤ ⊥ = 1) {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) {F : (ℝ → Setoid A.Space) → ℝ → L}
    (hF : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x))
    (hG : A.IsGaussianOnChains Q (fun S => oneCoordRank rel (e S)) F)
    {I : Finset A.Coord} {x x' : ℝ → Setoid A.Space} (hQx : Q x) (hQx' : Q x')
    (hx : A.IsPartitionFiltration I x) (hx' : A.IsPartitionFiltration I x')
    (hc : A.IsOnCommonChain I x x') :
    (∀ ν, IsJointRankMeasure (fun S => oneCoordRank rel (e S)) (F x) (F x') ν →
      ∫ w, w.1 * w.2 ∂ν = A.profilePairing I x x') ∧
      filtrationDist (fun S => oneCoordRank rel (e S)) (F x) (F x') = A.profileDist I x x' ∧
      ∀ ϑ : ℝ, colRankIntegral rel !![(1 : ℤ), 1] ![fun b => e (F x b), fun b => e (F x' b)]
        ![0, ϑ] = ϑ + gaussianExcess (A.profileDist I x x') ϑ := by
  sorry

end TauCetiRoadmap.EntropyProfilesAndGaussianModels
