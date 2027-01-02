module

public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
public import Mathlib.Data.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Distributions.Gaussian.Basic
public import Mathlib.Probability.Moments.CovarianceBilin
public import Mathlib.Probability.UniformOn
public import TauCeti.InformationTheory.LabelEntropy

/-!
# Entropy profiles and Gaussian models, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* the weighted central limit theorem (1.2): `tendsto_integral_weightedLaw`;
* the representation theorem (7.2): `Alphabet.exists_isRepresentation`;
* rigidity (8.3–8.5): `Alphabet.IsRepresentation.tendsto_rel_wordValue`,
  `Alphabet.IsRepresentation.rel_colSpan_eq` and `Alphabet.IsRepresentation.exists_action`;
* the existence chain (4.3, 9.5, 11.4, 11.5): `Alphabet.IsSeedModel.exists_of_countable`,
  `Alphabet.IsSeedModel.exists_isRepresentedModel`,
  `Alphabet.IsRepresentedModel.exists_isPowerInvariantModel` and
  `Alphabet.IsPowerInvariantModel.exists_isGaussianGeometry`.

Conventions of the formal statements:

* Coordinate alphabets, partitions, paths, filtrations and entropy profiles are restated from the
  companion file of EntropyProfilesAndGaussianModels with the same bodies, as are the definitions
  of ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII and
  RealisationOfMatrixRankFunctionals that the statements use, since this file cannot import
  another roadmap. `IsSystemHom` is restated from the companion file of
  ContinuousRankLatticesAndFiltrations. The notions that EntropyProfilesAndGaussianModels states
  in prose only have no companion definition and are formalised here from that prose: the binary
  and mixed alphabets (1.1), the renaming group 𝒢 (2.1), finitely supported and nonnegative
  filtrations (4.1), one-step paths, transport of paths, lifts and finite sums of paths (4.2),
  block-copy data and block powers (4.6), column functionals, Q-admissibility, block
  matrices and column scalings (8.1), row allocations and their entropy E(v, w) (8.2), the axiom
  packages CA, pair, scale, unit, PD and GF (8.3, 8.4), the integrated column rank of a map from
  paths to filtrations (9.1) and Gaussian quadrant ranks (10.2). Five notions that the other
  suppliers state in prose only have no companion definition either and are formalised here from
  that prose: `generatedFamily`, `IsRankDense` and `IsRankPreservingAction`
  (ContinuousRankLatticesAndFiltrations 9.4, 12.5, 12.1), and `SubspaceWord` with
  `SubspaceWord.wordValue` (RealisationOfMatrixRankFunctionals 2.1).
* The lattice Sub(1) of a finite-mass system is stated, as in that companion file, through a
  complete lattice `L` with an order isomorphism `e : L ≃o DistOneCoord D`; the rank on `L` is
  `S ↦ oneCoordRank rel (e S)`.
* A column system of shape `ρ × κ` is taken with `ρ = Fin m` and `κ = Fin n`, so a column
  functional is a function of `(m, n, v, x, β)`. Every finite shape is one of these up to a
  bijection, and the monotonicity axiom `Alphabet.SatisfiesColumnAxioms.le_of_eq_mul_mul` makes a
  column functional invariant under such bijections.
* The renaming group 𝒢 is the set of permutations that are renamings on some finite set of
  coordinates (`Alphabet.IsFiniteRenaming`); an action of 𝒢 is a map from permutations that is
  multiplicative on that set.
* Subspace words are the inductive type `SubspaceWord`; the symbol `∗` of the README, standing for
  `W`, is the word `preimageBy 0 (zeroWord Unit)` in one coordinate, so it is not a separate
  constructor.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set
open scoped ENNReal NNReal

universe u v w

namespace TauCetiRoadmap.EntropyProfilesAndGaussianModelsPartII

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

/-- EntropyProfilesAndGaussianModels 8.5: the closure conditions on a predicate `Q` on paths:
`Q(x)` implies that `x` is finitely supported; `Q` is stable under dilations `D_ξ` for `ξ > 0`
and under transport by renamings; `Q(zero)`; and `Q(x)`, `Q(x')` for filtrations on disjoint sets
imply `Q(x + x')`. -/
structure IsStablePathPredicate (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop) : Prop where
  exists_filtration : ∀ x, Q x → ∃ I, A.IsPartitionFiltration I x
  dilation : ∀ x (ξ : ℝ), 0 < ξ → Q x → Q (A.pathDilation ξ x)
  transport : ∀ x (I : Finset A.Coord) (g : Equiv.Perm A.Space), A.IsRenamingOn I g → Q x →
    Q fun t => (x t).comap g.symm
  zeroPath : Q A.zeroPath
  sum : ∀ x x' (I I' : Finset A.Coord), Disjoint I I' → A.IsPartitionFiltration I x →
    A.IsPartitionFiltration I' x' → Q x → Q x' → Q (A.pathSum x x')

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

/-- EntropyProfilesAndGaussianModels 10.2: two filtrations have Gaussian quadrant ranks if there
are reals `p, q, r` with `rank(y_a ⊓ y'_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for all `a, b`. -/
def HasGaussianQuadrants {L : Type*} [Lattice L] (val : L → ℝ) (y y' : ℝ → L) : Prop :=
  ∃ p q r : ℝ, ∀ a b, val (y a ⊓ y' b) =
    ((gaussianReal 0 1).prod (gaussianReal 0 1)).real {w | a ≤ p * w.1 ∧ b ≤ q * w.1 + r * w.2}

/-- RealisationOfMatrixRankFunctionals 2.1: subspace words over a set `Λ` of generators, with
matrices over `R`. A word comes with a finite type of coordinates: each generator is a word in one
coordinate, `0_ι` is a word in `ι` coordinates, and words are closed under intersection, sum, and
images and preimages under matrices. -/
inductive SubspaceWord (R : Type u) (Λ : Type v) : Type → Type (max u v 1) where
  | atom (g : Λ) : SubspaceWord R Λ Unit
  | zeroWord (ι : Type) [Finite ι] : SubspaceWord R Λ ι
  | meet {ι : Type} : SubspaceWord R Λ ι → SubspaceWord R Λ ι → SubspaceWord R Λ ι
  | join {ι : Type} : SubspaceWord R Λ ι → SubspaceWord R Λ ι → SubspaceWord R Λ ι
  | imageBy {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) :
      SubspaceWord R Λ ι → SubspaceWord R Λ κ
  | preimageBy {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) :
      SubspaceWord R Λ κ → SubspaceWord R Λ ι

/-- RealisationOfMatrixRankFunctionals 2.1: the value `w(U) ⊆ W^ι` of a subspace word at a family
`U` of one-coordinate subspaces, by induction on the word. -/
def SubspaceWord.wordValue {R : Type u} {Λ : Type v} {W : Type w} [CommRing R] [AddCommGroup W]
    [Module R W] (U : Λ → Submodule R W) : {ι : Type} → SubspaceWord R Λ ι → Submodule R (ι → W)
  | _, .atom g => Submodule.pi Set.univ fun _ => U g
  | _, @SubspaceWord.zeroWord _ _ _ _ => ⊥
  | _, .meet w w' => SubspaceWord.wordValue U w ⊓ SubspaceWord.wordValue U w'
  | _, .join w w' => SubspaceWord.wordValue U w ⊔ SubspaceWord.wordValue U w'
  | _, @SubspaceWord.imageBy _ _ _ _ _ _ t w => (SubspaceWord.wordValue U w).map (matrixAct t)
  | _, @SubspaceWord.preimageBy _ _ _ _ _ _ t w => (SubspaceWord.wordValue U w).comap (matrixAct t)

/-! ## Layer 1: A weighted central limit theorem -/

/-- README 1.1: the weighted law `μ_w` of a finite family of weights `w = (w_c)_(c ∈ S)`: the image
of the product measure `μ^(⊗S)` under `(ξ_c)_c ↦ Σ_c w_c ξ_c`. -/
def weightedLaw {E : Type*} [AddCommMonoid E] [Module ℝ E] [MeasurableSpace E] (μ : Measure E)
    [SigmaFinite μ] {S : Type*} [Fintype S] (w : S → ℝ) : Measure E :=
  (Measure.pi fun _ : S => μ).map fun ξ => ∑ c, w c • ξ c

/-- README 1.2, the weighted central limit theorem: let `E` be a finite-dimensional real inner
product space, `μ` a centred Borel probability measure on `E` with finite second moment, and `γ`
the centred Gaussian measure with the covariance of `μ`. Let `w_i = (w_(i,c))_(c ∈ S_i)` be finite
families of positive weights with `Σ_c w_(i,c)² = 1` whose largest weight tends to `0`. Then
`∫ f dμ_(w_i) → ∫ f dγ` for every continuous `f : E → ℝ` with `abs(f(z)) ≤ C(1 + ‖z‖²)`. The case
of bounded `f` is the weak convergence `μ_(w_i) → γ`. -/
theorem tendsto_integral_weightedLaw {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] {μ : Measure E}
    [IsProbabilityMeasure μ] (hμ : MemLp id 2 μ) (hμ₀ : ∫ z, z ∂μ = 0) {γ : Measure E}
    [IsGaussian γ] (hγ₀ : ∫ z, z ∂γ = 0) (hγ : covarianceBilin γ = covarianceBilin μ)
    {S : ℕ → Type*} [∀ i, Fintype (S i)] (w : (i : ℕ) → S i → ℝ) (hw : ∀ i c, 0 < w i c)
    (hw₁ : ∀ i, ∑ c, w i c ^ 2 = 1) (hvan : ∀ ε > 0, ∀ᶠ i in atTop, ∀ c, w i c ≤ ε)
    {f : E → ℝ} (hf : Continuous f) (hfC : ∃ C, ∀ z, |f z| ≤ C * (1 + ‖z‖ ^ 2)) :
    Tendsto (fun i => ∫ z, f z ∂weightedLaw μ (w i)) atTop (𝓝 (∫ z, f z ∂γ)) := by
  sorry


/-! ## Layer 3: Seed models -/

/-- README 3.1 and Conventions: `(M, F)` represents the column functional `J` for `Q`: `M` is a
mass-one system over `ℚ` (a finite-mass system with `rel(W, 0) = 1`), `F` maps every path to an L²
filtration of `M`, `F(zero) = const_0`, and `icr_F(s) = J(s)` for every `Q`-admissible `s`. -/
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

/-- README, Conventions: the steps `(F x)_a`, `Q(x)`, `a ∈ ℝ`, of a map `F` from paths to
filtrations of `L ≃o Sub(1)`, as one-coordinate subspaces of `W`; the step family of `(M, F, Q)`
is the family they generate. -/
def Alphabet.stepSet (A : Alphabet.{u}) {R : Type*} {W : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))} {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (Q : (ℝ → Setoid A.Space) → Prop) : Set (Submodule R W) :=
  {U | ∃ x a, Q x ∧ U = e (F x a)}

/-- README 3.1: a seed model `(M, F, Δ)` on a coordinate alphabet: `M` is a mass-one system over
`ℚ`, `F` maps paths to L² filtrations of `M`, `Δ = (Δ_ℓ)` is a family of column functionals, and
on nonnegative filtrations: (move) ranks of column spans of steps are invariant under `𝒢`;
(normal) `F` has the Gaussian chain law; (add) `F(x + x') = F x ∗ F x'` for `x` on `I` and `x'` on
`I'` disjoint from `I`; (prod) the steps of filtrations on disjoint sets are independent; and
(prime defect) `PD(nonnegative, icr_F, Δ)`. -/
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

/-! ## Layer 4: From the binary alphabet to other alphabets -/

/-- README 4.3, with 4.1 and 4.2: a binary seed model `(M, F, Δ)` yields a seed model
`(M, F∞, Δ∞)`, on the same system, on every coordinate alphabet with countably many
coordinates. -/
theorem Alphabet.IsSeedModel.exists_of_countable {W : Type v} [AddCommGroup W] [Module ℚ W]
    {D : (ι : Type) → Set (Submodule ℚ (ι → W))}
    {rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞} {L : Type*}
    [CompleteLattice L] {e : L ≃o DistOneCoord D}
    {F : (ℝ → Setoid Alphabet.binary.Space) → ℝ → L} {Δ : ℕ → Alphabet.binary.ColumnMap}
    (hm : Alphabet.binary.IsSeedModel D rel e F Δ) (A : Alphabet.{u}) [Countable A.Coord] :
    ∃ (F' : (ℝ → Setoid A.Space) → ℝ → L) (Δ' : ℕ → A.ColumnMap), A.IsSeedModel D rel e F' Δ' := by
  sorry

/-! ## Layer 5: Gaussian geometries -/

/-- README 5.1: a Gaussian geometry over a commutative ring `R`: a finite-mass system `M` over `R`
of mass `1`, a map `F` from paths to L² filtrations of `M`, and an action `g ↦ φ_g` of `𝒢` on `M`
by rank-preserving morphisms, such that for finitely supported filtrations: (equivariance)
`φ_g((F x)_a) = (F(g·x))_a`; (chain) the Gaussian chain law; (normal) Gaussian quadrant ranks for
every pair; (scale) `F(D_ξ x) = ξ·F x` for `ξ > 0`; (add) `F(x + x') = F x ∗ F x'` on disjoint
sets; (lift) `F(L^I_ϱ x) = ϱ·F(F(π_I)) ∗ F x` and (dist lift)
`d(F(L^I_ϱ x), F(L^I_ϱ x')) = d(F x, F x')` for `ϱ ≥ 0` and `x, x'` on `I`; and (power)
`rank Σ_i v_i·(F(pow_c(x_i)))_(a_i) = rank Σ_i v_i·(F(Σ_j x_ij))_(a_i)` for every block-copy datum
`c`, every matrix `v` over `R`, labels `x_ij` on the blocks and levels `a_i`. -/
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

/-! ## Layer 7: The representation theorem -/

/-- README 7.2, the representation theorem: let `Q` satisfy the closure conditions and `J` satisfy
`CA(Q, J)`, pair, scale and unit for `Q`. Then some mass-one system `M` over `ℚ` with a map `F`
represents `J` for `Q`, and `M` is generated by its steps up to closure. -/
theorem Alphabet.exists_isRepresentation (A : Alphabet.{u}) {Q : (ℝ → Setoid A.Space) → Prop}
    (hQ : A.IsStablePathPredicate Q) {J : A.ColumnMap} (hJ : A.SatisfiesColumnAxioms Q J)
    (hpair : A.SatisfiesPair Q J) (hscale : A.SatisfiesScale Q J) (hunit : A.SatisfiesUnit Q J) :
    ∃ (W : Type u) (_ : AddCommGroup W) (_ : Module ℚ W)
      (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
      (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) (L : Type u)
      (_ : CompleteLattice L) (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L),
      A.IsRepresentation Q J D rel e F ∧ IsRankDense D rel (A.stepSet e F Q) := by
  sorry

/-! ## Layer 8: Consequences of representation -/

/-- README 8.3, rigidity of ranks of words: let `Q` satisfy the closure conditions, `J` satisfy
`CA(Q, J)` and pair, and `(M, F)` represent `J` for `Q`. Let `Q' ⊆ Q` contain `zero`, and along a
filter let `(M_i, F_i)` be mass-one systems over `ℚ` with maps from paths to L² filtrations,
`F_i(zero) = const_0` and `icr_(F_i)(s) → J(s)` for every `Q'`-admissible `s`. Then for every
subspace word `w` in generators `(x, a)` with `Q'(x)`, the rank of `w` at the steps
`(F_i x)_a` tends to its rank at the steps `(F x)_a`. -/
theorem Alphabet.IsRepresentation.tendsto_rel_wordValue {A : Alphabet.{u}}
    {Q Q' : (ℝ → Setoid A.Space) → Prop} (hQ : A.IsStablePathPredicate Q) {J : A.ColumnMap}
    (hJ : A.SatisfiesColumnAxioms Q J) (hpair : A.SatisfiesPair Q J) {W : Type v}
    [AddCommGroup W] [Module ℚ W] {D : (ι : Type) → Set (Submodule ℚ (ι → W))}
    {rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞} {L : Type*}
    [CompleteLattice L] {e : L ≃o DistOneCoord D} {F : (ℝ → Setoid A.Space) → ℝ → L}
    (hrep : A.IsRepresentation Q J D rel e F) (hQ'Q : ∀ x, Q' x → Q x) (hQ'₀ : Q' A.zeroPath)
    {α : Type*} {l : Filter α} {W' : α → Type w} [∀ i, AddCommGroup (W' i)]
    [∀ i, Module ℚ (W' i)] {D' : (i : α) → (ι : Type) → Set (Submodule ℚ (ι → W' i))}
    {rel' : (i : α) → (ι : Type) → Submodule ℚ (ι → W' i) → Submodule ℚ (ι → W' i) → ℝ≥0∞}
    {L' : α → Type*} [∀ i, CompleteLattice (L' i)] {e' : (i : α) → L' i ≃o DistOneCoord (D' i)}
    {F' : (i : α) → (ℝ → Setoid A.Space) → ℝ → L' i}
    (hM' : ∀ i, IsFiniteMassSystem (D' i) (rel' i)) (hmass' : ∀ i, rel' i Unit ⊤ ⊥ = 1)
    (hF' : ∀ i x, IsSquareIntegrableFiltration (fun S => oneCoordRank (rel' i) (e' i S)) (F' i x))
    (hF'₀ : ∀ i, F' i A.zeroPath = constFiltration 0)
    (hconv : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
      (β : Fin n → ℝ), A.IsAdmissibleSystem Q' v x →
        Tendsto (fun i => A.colRankMap (rel' i) (e' i) (F' i) m n v x β) l (𝓝 (J m n v x β)))
    {ι : Type} [Finite ι] (word : SubspaceWord ℚ ({x // Q' x} × ℝ) ι) :
    Tendsto (fun i => (rel' i ι (word.wordValue fun g =>
        (e' i (F' i g.1.1 g.2) : Submodule ℚ (W' i))) ⊥).toReal) l
      (𝓝 (rel ι (word.wordValue fun g => (e (F g.1.1 g.2) : Submodule ℚ W)) ⊥).toReal) := by
  sorry

/-- README 8.4, equal functionals give equal ranks: in the setting of 8.3, let `(x_a)` and
`(x'_a)`, `a ∈ α`, be families of paths satisfying `Q`, with `x_a = zero` iff `x'_a = zero` and
`x_(a₀) = zero` for some `a₀`, such that `J` takes equal values at the systems with matrix `v`
(with the unit-column condition), labels `x_(a_i)` and `x'_(a_i)` and equal shifts. Then
`rank Σ_i v_i·(F x'_(a_i))_(b_i) = rank Σ_i v_i·(F x_(a_i))_(b_i)` for every rational matrix `v`,
all indices `a_i` and all levels `b_i`. -/
theorem Alphabet.IsRepresentation.rel_colSpan_eq {A : Alphabet.{u}}
    {Q : (ℝ → Setoid A.Space) → Prop} (hQ : A.IsStablePathPredicate Q) {J : A.ColumnMap}
    (hJ : A.SatisfiesColumnAxioms Q J) (hpair : A.SatisfiesPair Q J) {W : Type v}
    [AddCommGroup W] [Module ℚ W] {D : (ι : Type) → Set (Submodule ℚ (ι → W))}
    {rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞} {L : Type*}
    [CompleteLattice L] {e : L ≃o DistOneCoord D} {F : (ℝ → Setoid A.Space) → ℝ → L}
    (hrep : A.IsRepresentation Q J D rel e F) {α : Type*} (x x' : α → ℝ → Setoid A.Space)
    (hx : ∀ a, Q (x a)) (hx' : ∀ a, Q (x' a)) (hzero : ∀ a, x a = A.zeroPath ↔ x' a = A.zeroPath)
    (ha₀ : ∃ a₀, x a₀ = A.zeroPath)
    (hJx : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ), HasUnitColumns v →
      ∀ (a : Fin n → α) (β : Fin n → ℝ),
        J m n v (fun i => x (a i)) β = J m n v (fun i => x' (a i)) β)
    {m n : ℕ} (v : Matrix (Fin m) (Fin n) ℚ) (a : Fin n → α) (b : Fin n → ℝ) :
    rel (Fin m) (colSpan (fun i => (e (F (x' (a i)) (b i)) : Submodule ℚ W)) v) ⊥ =
      rel (Fin m) (colSpan (fun i => (e (F (x (a i)) (b i)) : Submodule ℚ W)) v) ⊥ := by
  sorry

/-- README 8.5: in the setting of 8.3, if `M` is generated by its steps up to closure, then `𝒢`
acts on `M` by rank-preserving morphisms with `φ_g((F x)_b) = (F(g·x))_b` whenever `Q(x)`. -/
theorem Alphabet.IsRepresentation.exists_action {A : Alphabet.{u}}
    {Q : (ℝ → Setoid A.Space) → Prop} (hQ : A.IsStablePathPredicate Q) {J : A.ColumnMap}
    (hJ : A.SatisfiesColumnAxioms Q J) (hpair : A.SatisfiesPair Q J) {W : Type v}
    [AddCommGroup W] [Module ℚ W] {D : (ι : Type) → Set (Submodule ℚ (ι → W))}
    {rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞} {L : Type*}
    [CompleteLattice L] {e : L ≃o DistOneCoord D} {F : (ℝ → Setoid A.Space) → ℝ → L}
    (hrep : A.IsRepresentation Q J D rel e F) (hdense : IsRankDense D rel (A.stepSet e F Q)) :
    ∃ φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W),
      IsRankPreservingAction A.IsFiniteRenaming D rel φ ∧
      ∀ (g : Equiv.Perm A.Space) (x : ℝ → Setoid A.Space) (b : ℝ), A.IsFiniteRenaming g → Q x →
        φ g Unit (Submodule.pi Set.univ fun _ : Unit => (e (F x b) : Submodule ℚ W)) =
          Submodule.pi Set.univ fun _ : Unit =>
            (e (F (A.pathTransport g x) b) : Submodule ℚ W) := by
  sorry

/-! ## Layer 9: Represented Gaussian models and the lift limit -/

/-- README 9.1: a represented Gaussian model `(J, Δ, M, F)`: for the finitely supported
filtrations, `GF(finitely supported, J, Δ)` holds, `(M, F)` represents `J`, `M` is generated by its
steps up to closure, the steps of filtrations on disjoint sets are independent (prod), and `F`
satisfies (add), (lift) and (dist lift) as in 5.1. -/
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

/-- README 9.5, with 9.2–9.4 and 7.2: every seed model on the mixed alphabet yields a represented
Gaussian model. -/
theorem Alphabet.IsSeedModel.exists_isRepresentedModel {W : Type v} [AddCommGroup W]
    [Module ℚ W] {D : (ι : Type) → Set (Submodule ℚ (ι → W))}
    {rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞} {L : Type*}
    [CompleteLattice L] {e : L ≃o DistOneCoord D}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → L} {Δ : ℕ → Alphabet.mixed.ColumnMap}
    (hm : Alphabet.mixed.IsSeedModel D rel e F Δ) :
    ∃ (J : Alphabet.mixed.ColumnMap) (Δ' : ℕ → Alphabet.mixed.ColumnMap) (W' : Type)
      (_ : AddCommGroup W') (_ : Module ℚ W') (D' : (ι : Type) → Set (Submodule ℚ (ι → W')))
      (rel' : (ι : Type) → Submodule ℚ (ι → W') → Submodule ℚ (ι → W') → ℝ≥0∞) (L' : Type)
      (_ : CompleteLattice L') (e' : L' ≃o DistOneCoord D')
      (F' : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → L'),
      Alphabet.mixed.IsRepresentedModel J Δ' D' rel' e' F' := by
  sorry

/-! ## Layer 11: Power invariance -/

/-- README 11.3: a column functional `f` is power invariant if
`f(v, (pow_c(x_i))_i, β) = f(v, (Σ_j x_ij)_i, β)` for every block-copy datum `c`, every integer
matrix `v` with the unit-column condition, all labels `x_ij` on the blocks `I_j` and all
shifts `β`. -/
def Alphabet.IsPowerInvariant (A : Alphabet.{u}) (f : A.ColumnMap) : Prop :=
  ∀ (c : A.BlockCopyDatum) (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ), HasUnitColumns v →
    ∀ x : Fin n → Fin c.numBlocks → ℝ → Setoid A.Space,
      (∀ i j, A.IsPartitionFiltration (c.blockSet j) (x i j)) → ∀ β : Fin n → ℝ,
        f m n v (fun i => c.blockPower (x i)) β = f m n v (fun i => A.pathFamilySum (x i)) β

/-- README 11.4: a power-invariant Gaussian model: a represented Gaussian model with Gaussian
quadrant ranks for every pair of finitely supported filtrations, whose `J` and `Δ_ℓ`, `ℓ` prime,
are power invariant. -/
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

/-- README 11.4, with 10.2, 10.3, 11.2 and 11.3: every represented Gaussian model yields a
power-invariant Gaussian model. -/
theorem Alphabet.IsRepresentedModel.exists_isPowerInvariantModel {J : Alphabet.mixed.ColumnMap}
    {Δ : ℕ → Alphabet.mixed.ColumnMap} {W : Type v} [AddCommGroup W] [Module ℚ W]
    {D : (ι : Type) → Set (Submodule ℚ (ι → W))}
    {rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞} {L : Type*}
    [CompleteLattice L] {e : L ≃o DistOneCoord D}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → L}
    (hP : Alphabet.mixed.IsRepresentedModel J Δ D rel e F) :
    ∃ (J' : Alphabet.mixed.ColumnMap) (Δ' : ℕ → Alphabet.mixed.ColumnMap) (W' : Type)
      (_ : AddCommGroup W') (_ : Module ℚ W') (D' : (ι : Type) → Set (Submodule ℚ (ι → W')))
      (rel' : (ι : Type) → Submodule ℚ (ι → W') → Submodule ℚ (ι → W') → ℝ≥0∞) (L' : Type)
      (_ : CompleteLattice L') (e' : L' ≃o DistOneCoord D')
      (F' : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → L'),
      Alphabet.mixed.IsPowerInvariantModel J' Δ' D' rel' e' F' := by
  sorry

/-- README 11.5: every power-invariant Gaussian model `(J, Δ, M, F)` is, with an action of `𝒢` by
rank-preserving morphisms carrying the steps of `F x` to those of `F(g·x)`, a Gaussian geometry
over `ℚ`. -/
theorem Alphabet.IsPowerInvariantModel.exists_isGaussianGeometry {J : Alphabet.mixed.ColumnMap}
    {Δ : ℕ → Alphabet.mixed.ColumnMap} {W : Type v} [AddCommGroup W] [Module ℚ W]
    {D : (ι : Type) → Set (Submodule ℚ (ι → W))}
    {rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞} {L : Type*}
    [CompleteLattice L] {e : L ≃o DistOneCoord D}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → L}
    (hZ : Alphabet.mixed.IsPowerInvariantModel J Δ D rel e F) :
    ∃ φ : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℚ (ι → W) →
        Submodule ℚ (ι → W),
      Alphabet.mixed.IsGaussianGeometry D rel e F φ := by
  sorry

end TauCetiRoadmap.EntropyProfilesAndGaussianModelsPartII
