module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Matrix.Block
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.UniformOn
public import TauCeti.InformationTheory.LabelEntropy

/-!
# Gaussian models from planar prices, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Stated here:

* the Gaussian functionals (README 1.3(a), (b)): in every realisation of a Euclidean Gaussian
  functional on a real inner product space over a commutative ring, the step of the ray of `ξ` at
  level `b` exists and has relative size `P(‖ξ‖Z ≥ b)` over the base subspace, and the meet of the
  steps of two rays has the bivariate normal quadrant probability with the Gram matrix of the two
  directions: `IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq` and
  `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep`;
* the sandwich theorem for additive functionals (README 3.2):
  `exists_addMonoidHom_of_sandwich`;
* the existence of a binary model (README 11.3): `exists_isBinaryModel`.

Not statable at the pins:

* the realisation theorem (README 8.2), and with it the prime functionals of a realisation of a
  certificate's flat and the binary model of a certificate (README 11.1, 11.2), whose datum is a
  realisation of a flat. A realisation of a flat carries the clause (link) of README 8.1, whose left
  side is the weighted type-class value (GaussianModelsFromPlanarPrices 7.2) of the encoded tensor
  of a column system (README 7.3). That value is a supremum over the type classes of the Kronecker
  powers `T^⊗n`, which reads every letter of a power as a word of letters of `T` and counts the
  letters of the word. Tau Ceti's coordinate tensors `TauCeti.CoordTensor` merge the letters of a
  Kronecker product into one index, and neither Mathlib nor Tau Ceti splits the powers of a
  coordinate tensor into type classes. The encoded tensor is moreover indexed by the uniform dyadic
  samples of GaussianModelsFromPlanarPrices 9.1, which neither library has.
* the product-formula inequality (README 10.3). Its hypothesis, spreading (README 10.1), evaluates
  flats at the copies of `T` whose legs sit at the points `y_v + k_b`, and these points coincide
  for some shifts `k`. Evaluating a flat there needs the grouping of the legs at one point
  (SpectralPointsOfPlacedTensors 1.1), which neither Mathlib nor Tau Ceti has.

Conventions of the formal statements:

* Submodule systems, measured, strict complete and finite-mass systems, column spans,
  label-increasing matrices and two-sided functionals restate, with the same bodies, the companion
  files of ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals, and so do
  L² filtrations and convolution (ContinuousRankLatticesAndFiltrations 3.1, 7.1); coordinate
  alphabets, partitions, paths, filtrations on finite sets,
  common chains, renamings, profile pairings, distinguished one-coordinate subspaces, rectangle
  products, independent families, the unit-column condition, integrated column ranks and the
  Gaussian chain law restate the companion file of
  EntropyProfilesAndGaussianModels, since this file cannot import another roadmap.
* The notions that EntropyProfilesAndGaussianModels and ContinuousRankLatticesAndFiltrations state
  in prose only are formalised here from that prose: the binary alphabet (1.1 there), transport of
  paths and the renaming group (2.1), finitely supported and nonnegative filtrations (4.1), column
  functionals, admissibility, block matrices and column scalings (8.1), row allocations and their
  entropy (8.2), the column and prime-defect axioms (8.3, 8.4), the integrated column rank of a map
  from paths to filtrations (9.1), and generated families (ContinuousRankLatticesAndFiltrations
  9.4). EntropyProfilesAndGaussianModelsPartII, a later roadmap, writes them with the same bodies.
* As in the companion file of EntropyProfilesAndGaussianModels, the lattice Sub(1) of a finite-mass
  system is taken through a complete lattice `L` with an order isomorphism
  `e : L ≃o DistOneCoord D`; the rank on `L` is `S ↦ oneCoordRank rel (e S)`. A column system of
  shape `ρ × κ` is taken with `ρ = Fin m` and `κ = Fin n`.
* Tags are the structure `HeightTag`; a tag functional for `(C, D)` is a two-sided functional on
  `(HeightTag C, HeightTag D)`, its rows labelled by tags of `D` and its columns by tags of `C`.
  A realisation is the predicate `IsTwoSidedRealisation`, the conclusion of
  RealisationOfMatrixRankFunctionals 8.3 written as a property of `(M, U, K)`.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set
open scoped ENNReal NNReal

universe u v w

namespace TauCetiRoadmap.GaussianModelsFromPlanarPricesPartII

/-! ## Definitions of the supplier roadmaps -/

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

/-- ContinuousRankLatticesAndFiltrations 7.1: the sup-convolution
`(x ∗ y)_c = ⨅_(c' < c) ⨆_b (x_b ⊓ y_(c' − b))`. -/
def supConv {L : Type*} [CompleteLattice L] (x y : ℝ → L) : ℝ → L :=
  fun c => ⨅ c' ∈ Iio c, ⨆ b, x b ⊓ y (c' - b)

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

/-- ContinuousRankLatticesAndFiltrations 10.1: a measured system is complete if increasing
sequences of bounded relative size have a distinguished upper limit, and dually, and strict if
`rel(A, B) = 0` forces `A ⊆ B`. A finite-mass system is a strict complete system with
`rel(W, 0) < ∞` in one coordinate. -/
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

/-- RealisationOfMatrixRankFunctionals 1.1: a `κ × ι` matrix `t` is label-increasing from the
labelling `a` of its columns to the labelling `b` of its rows if `t_(k i) ≠ 0` implies
`a i ≤ b k`. -/
def IsLabelIncreasing {T : Type*} [Preorder T] {R : Type*} [Zero R] {ι κ : Type*} (a : ι → T)
    (b : κ → T) (t : Matrix κ ι R) : Prop :=
  ∀ k i, t k i ≠ 0 → a i ≤ b k

/-- RealisationOfMatrixRankFunctionals 1.3: the column span `v[U] = Σ_i v_i · U_i ⊆ W^κ` of a
family `U` of submodules of `W` under a `κ × ι` matrix `v`, where
`v_i · U_i = {(v_(k i) • w)_k : w ∈ U_i}` is the column image of `U_i` under the `i`-th column of
`v`. -/
def colSpan {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (U : ι → Submodule R W) (v : Matrix κ ι R) : Submodule R (κ → W) :=
  ⨆ i, (U i).map (LinearMap.pi fun k => v k i • LinearMap.id)

/-- RealisationOfMatrixRankFunctionals 7.1: a two-sided functional on preorders `(P, Q)` over `R`
assigns `N b a m ∈ [0, ∞)` to every `κ × ι` matrix `m` with labellings `b : κ → Q` of its rows
and `a : ι → P` of its columns, subject to (zero); (col) `N(b, a', tq) ≤ N(b, a, t)` for `q`
label-increasing from `a'` to `a`; (row) `N(b', a, pt) ≤ N(b, a, t)` for `p` label-increasing
from `b` to `b'`; and (block) additivity on block-diagonal and superadditivity on block
upper-triangular matrices. -/
structure IsTwoSidedFunctional {R : Type u} [CommRing R] {P : Type v} {Q : Type w} [Preorder P]
    [Preorder Q] (N : ∀ {ι κ : Type}, (κ → Q) → (ι → P) → Matrix κ ι R → ℝ≥0) : Prop where
  apply_zero : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (b : κ → Q) (a : ι → P),
    N b a (0 : Matrix κ ι R) = 0
  mul_right_le : ∀ {ι ι' κ : Type} [Fintype ι] [Fintype ι'] [Fintype κ] (b : κ → Q) (a : ι → P)
    (a' : ι' → P) (t : Matrix κ ι R) (q : Matrix ι ι' R), IsLabelIncreasing a' a q →
    N b a' (t * q) ≤ N b a t
  mul_left_le : ∀ {ι κ κ' : Type} [Fintype ι] [Fintype κ] [Fintype κ'] (b : κ → Q) (b' : κ' → Q)
    (a : ι → P) (p : Matrix κ' κ R) (t : Matrix κ ι R), IsLabelIncreasing b b' p →
    N b' a (p * t) ≤ N b a t
  blockDiagonal_eq : ∀ {ι ι' κ κ' : Type} [Fintype ι] [Fintype ι'] [Fintype κ] [Fintype κ']
    (b : κ → Q) (b' : κ' → Q) (a : ι → P) (a' : ι' → P) (t : Matrix κ ι R) (t' : Matrix κ' ι' R),
    N (Sum.elim b b') (Sum.elim a a') (Matrix.fromBlocks t 0 0 t') = N b a t + N b' a' t'
  le_blockTriangular : ∀ {ι ι' κ κ' : Type} [Fintype ι] [Fintype ι'] [Fintype κ] [Fintype κ']
    (b : κ → Q) (b' : κ' → Q) (a : ι → P) (a' : ι' → P) (t : Matrix κ ι R) (w : Matrix κ ι' R)
    (t' : Matrix κ' ι' R),
    N b a t + N b' a' t' ≤ N (Sum.elim b b') (Sum.elim a a') (Matrix.fromBlocks t w 0 t')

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

/-- README 5.2, (prod): the steps `(F x)_a` (`Q(x)`, `a ∈ ℝ`) of a map `F` from paths to
filtrations of `L ≃o Sub(1)`, as one-coordinate subspaces of `W`. -/
def Alphabet.stepSet (A : Alphabet.{u}) {R : Type*} {W : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))} {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (Q : (ℝ → Setoid A.Space) → Prop) : Set (Submodule R W) :=
  {U | ∃ x a, Q x ∧ U = e (F x a)}

/-! ## Layer 1: Euclidean Gaussian functionals and Gaussian charts -/

/-- README, Conventions: a tag `(c, h)` of a set `C`, with label `c ∈ C` and height `h ∈ ℝ`.
Tags are ordered by `(c, h) ≤ (c', h')` when `c = c'` and `h ≤ h'`. -/
structure HeightTag (C : Type u) where
  /-- The label of the tag. -/
  label : C
  /-- The height of the tag. -/
  height : ℝ

/-- README, Conventions: `(c, h) ≤ (c', h')` when `c = c'` and `h ≤ h'`. -/
instance (C : Type u) : Preorder (HeightTag C) where
  le t t' := t.label = t'.label ∧ t.height ≤ t'.height
  le_refl _ := ⟨rfl, le_rfl⟩
  le_trans _ _ _ h h' := ⟨h.1.trans h'.1, h.2.trans h'.2⟩

/-- RealisationOfMatrixRankFunctionals 8.3, as a property: `(M, U, K)` realises the two-sided
functional `N` on `(P, Q)`. Here `M = (D, rel)` is a strict complete measured system, `U` and `K`
are monotone families of distinguished one-coordinate subspaces, and
`rel(q[U ∘ a], p⁻¹(1[K ∘ b])) = N(b, a, pq)` for all labellings and matrices. -/
structure IsTwoSidedRealisation {R : Type u} [CommRing R] {P : Type v} {Q : Type w} [Preorder P]
    [Preorder Q] (N : ∀ {ι κ : Type}, (κ → Q) → (ι → P) → Matrix κ ι R → ℝ≥0)
    {W : Type*} [AddCommGroup W] [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (U : P → Submodule R W) (K : Q → Submodule R W) : Prop where
  strictComplete : IsStrictCompleteSystem D rel
  monotone_left : Monotone U
  monotone_right : Monotone K
  mem_left : ∀ c, Submodule.pi Set.univ (fun _ : Unit => U c) ∈ D Unit
  mem_right : ∀ d, Submodule.pi Set.univ (fun _ : Unit => K d) ∈ D Unit
  rel_colSpan_eq : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] (a : ι → P) (b : κ → Q)
    (p : Matrix κ μ R) (q : Matrix μ ι R),
    rel μ (colSpan (U ∘ a) q) ((Submodule.pi Set.univ (K ∘ b)).comap (matrixAct p)) =
      N b a (p * q)

/-- README 1.2: a Euclidean Gaussian functional on a real inner product space `E`, over a
commutative ring `R`: a two-sided functional `N` on the tags of `E`, for rows and for columns,
with the exponential shift law (raising every column height by `u` multiplies `N` by `e^u`,
raising every row height by `u` multiplies it by `e^(-u)`), log-convex in the tag of one extra
column and in the tag of one extra row, and with the Gaussian pair value
`N(((ζ, 0)), ((ξ, 0)), (1)) = exp(‖ξ − ζ‖² / 2)`. -/
structure IsEuclideanGaussianFunctional {R : Type u} [CommRing R] {E : Type v}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (N : ∀ {ι κ : Type}, (κ → HeightTag E) → (ι → HeightTag E) → Matrix κ ι R → ℝ≥0) : Prop
    extends IsTwoSidedFunctional N where
  /-- Raising every column height by `u` multiplies the value by `e^u`. -/
  shift_col : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (b : κ → HeightTag E)
    (a : ι → HeightTag E) (m : Matrix κ ι R) (u : ℝ),
    (N b (fun i => ⟨(a i).label, (a i).height + u⟩) m : ℝ) = Real.exp u * N b a m
  /-- Raising every row height by `u` multiplies the value by `e^(-u)`. -/
  shift_row : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (b : κ → HeightTag E)
    (a : ι → HeightTag E) (m : Matrix κ ι R) (u : ℝ),
    (N (fun k => ⟨(b k).label, (b k).height + u⟩) a m : ℝ) = Real.exp (-u) * N b a m
  /-- Log-convexity in the tag of one extra column. -/
  logConvex_col : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (b : κ → HeightTag E)
    (a : ι → HeightTag E) (m : Matrix κ (Option ι) R) (ξ ξ' : E) (β β' θ : ℝ), 0 ≤ θ → θ ≤ 1 →
    (N b (fun i => i.elim ⟨(1 - θ) • ξ + θ • ξ', (1 - θ) * β + θ * β'⟩ a) m : ℝ) ≤
      (N b (fun i => i.elim ⟨ξ, β⟩ a) m : ℝ) ^ (1 - θ) *
        (N b (fun i => i.elim ⟨ξ', β'⟩ a) m : ℝ) ^ θ
  /-- Log-convexity in the tag of one extra row. -/
  logConvex_row : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (b : κ → HeightTag E)
    (a : ι → HeightTag E) (m : Matrix (Option κ) ι R) (ζ ζ' : E) (β β' θ : ℝ), 0 ≤ θ → θ ≤ 1 →
    (N (fun k => k.elim ⟨(1 - θ) • ζ + θ • ζ', (1 - θ) * β + θ * β'⟩ b) a m : ℝ) ≤
      (N (fun k => k.elim ⟨ζ, β⟩ b) a m : ℝ) ^ (1 - θ) *
        (N (fun k => k.elim ⟨ζ', β'⟩ b) a m : ℝ) ^ θ
  /-- The Gaussian pair value. -/
  pair_value : ∀ ξ ζ : E,
    (N (fun _ : Unit => ⟨ζ, 0⟩) (fun _ : Unit => ⟨ξ, 0⟩) (1 : Matrix Unit Unit R) : ℝ) =
      Real.exp (‖ξ - ζ‖ ^ 2 / 2)

/-- README, Conventions: the Gaussian tail `tail(σ, b) = P(σZ ≥ b)` for a standard normal
variable `Z`; `tail(0, b)` is `1` for `b ≤ 0` and `0` for `b > 0`. -/
def gaussianTail (σ b : ℝ) : ℝ :=
  (gaussianReal 0 1).real {z | b ≤ σ * z}

/-- README 1.1, for the ray `y ↦ y·ξ` of `E` at height `0`, with base row label `0`: given
families `U`, `K` of one-coordinate subspaces indexed by the tags of `E`, `S` is the step of the
ray of `ξ` at level `b` when it is the greatest lower bound, among the distinguished
one-coordinate subspaces, of the subspaces `U(y·ξ, −y·b) + K(0, 0)` for `y ≥ 0`. -/
def IsRayStep {R : Type u} [CommRing R] {E : Type v} [AddCommGroup E] [Module ℝ E] {W : Type w}
    [AddCommGroup W] [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (U K : HeightTag E → Submodule R W) (ξ : E) (b : ℝ) (S : Submodule R W) : Prop :=
  Submodule.pi Set.univ (fun _ : Unit => S) ∈ D Unit ∧
    (∀ y : ℝ, 0 ≤ y → S ≤ U ⟨y • ξ, -(y * b)⟩ ⊔ K ⟨0, 0⟩) ∧
    ∀ Z : Submodule R W, Submodule.pi Set.univ (fun _ : Unit => Z) ∈ D Unit →
      (∀ y : ℝ, 0 ≤ y → Z ≤ U ⟨y • ξ, -(y * b)⟩ ⊔ K ⟨0, 0⟩) → Z ≤ S

/-- README 1.3(a), the tail law: let `N` be a Euclidean Gaussian functional on a real inner
product space `E` over a commutative ring `R`, and `(M, U, K)` a realisation of `N`, with base
subspace `B = K(0, 0)`. For every `ξ ∈ E` and every level `b`, the step of the ray of `ξ` at level
`b` exists, and its relative size over `B` is `tail(‖ξ‖, b) = P(‖ξ‖Z ≥ b)`. -/
theorem IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq {R : Type u} [CommRing R]
    {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {N : ∀ {ι κ : Type}, (κ → HeightTag E) → (ι → HeightTag E) → Matrix κ ι R → ℝ≥0}
    (hN : IsEuclideanGaussianFunctional N) {W : Type w} [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {U K : HeightTag E → Submodule R W} (hreal : IsTwoSidedRealisation N D rel U K)
    (ξ : E) (b : ℝ) :
    ∃ S : Submodule R W, IsRayStep D U K ξ b S ∧
      rel Unit (Submodule.pi Set.univ fun _ => S) (Submodule.pi Set.univ fun _ => K ⟨0, 0⟩) =
        ENNReal.ofReal (gaussianTail ‖ξ‖ b) := by
  sorry

/-- README 1.3(b), the two-step law: let `N` be a Euclidean Gaussian functional on a real inner
product space `E` over a commutative ring `R`, and `(M, U, K)` a realisation of `N`, with base
subspace `B = K(0, 0)`. Let `ξ, η ∈ E`, let `a, b` be levels, and let `p, q, r` be real numbers with
`p² = ‖ξ‖²`, `pq = ⟨ξ, η⟩` and `q² + r² = ‖η‖²`. If `S` is the step of the ray of `ξ` at level `a`
and `S'` that of the ray of `η` at level `b`, then the relative size of `S ∩ S'` over `B` is
`P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for independent standard normal `Z₁, Z₂`. -/
theorem IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep {R : Type u} [CommRing R]
    {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {N : ∀ {ι κ : Type}, (κ → HeightTag E) → (ι → HeightTag E) → Matrix κ ι R → ℝ≥0}
    (hN : IsEuclideanGaussianFunctional N) {W : Type w} [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {U K : HeightTag E → Submodule R W} (hreal : IsTwoSidedRealisation N D rel U K)
    {ξ η : E} {a b : ℝ}
    {S S' : Submodule R W} (hS : IsRayStep D U K ξ a S) (hS' : IsRayStep D U K η b S')
    {p q r : ℝ} (hp : p ^ 2 = ‖ξ‖ ^ 2) (hpq : p * q = inner ℝ ξ η)
    (hqr : q ^ 2 + r ^ 2 = ‖η‖ ^ 2) :
    rel Unit (Submodule.pi Set.univ fun _ => S ⊓ S') (Submodule.pi Set.univ fun _ => K ⟨0, 0⟩) =
      ENNReal.ofReal (((gaussianReal 0 1).prod (gaussianReal 0 1)).real
        {z | a ≤ p * z.1 ∧ b ≤ q * z.1 + r * z.2}) := by
  sorry

/-! ## Layer 3: A sandwich theorem for additive functionals -/

/-- README 3.1: a real function `q` on a commutative monoid is subadditive doubling when
`q(a + b) ≤ q(a) + q(b)` and `q(a + a) = 2·q(a)` for all `a`, `b`. -/
def IsSubadditiveDoubling {M : Type u} [AddCommMonoid M] (q : M → ℝ) : Prop :=
  (∀ a b, q (a + b) ≤ q a + q b) ∧ ∀ a, q (a + a) = 2 * q a

/-- README 3.1: the comparison relation `a ≤_(q, c) b` of a real function `q` on a commutative
monoid: `q(a + u) ≤ q(b + u) + c` for every `u`. -/
def LeWithin {M : Type u} [AddCommMonoid M] (q : M → ℝ) (c : ℝ) (a b : M) : Prop :=
  ∀ u, q (a + u) ≤ q (b + u) + c

/-- README 3.2, the sandwich theorem: let `M` be a commutative monoid, `L` a finite set, `w_ℓ > 0`
and `q_ℓ` subadditive doubling functions on `M` (`ℓ ∈ L`), and `B` a submonoid of `M × ℝ` such
that (H1) `t ≤ Σ_ℓ w_ℓ·q_ℓ(x)` for every `(x, t) ∈ B`, and (H2) every `a ∈ M` has some `d ∈ M` and
`r ∈ ℝ` with `(d, (Σ_ℓ w_ℓ)·r) ∈ B`, `q_ℓ(d) ≤ r` and `d ≤_(q_ℓ, 0) a` for every `ℓ`. Then there
are additive `Δ_ℓ : M → ℝ` with `Δ_ℓ(a) ≤ Δ_ℓ(b) + c` whenever `a ≤_(q_ℓ, c) b`, and with
`t ≤ Σ_ℓ w_ℓ·Δ_ℓ(x)` for every `(x, t) ∈ B`. -/
theorem exists_addMonoidHom_of_sandwich {M : Type u} [AddCommMonoid M] {L : Type v} [Fintype L]
    (w : L → ℝ) (hw : ∀ ℓ, 0 < w ℓ) (q : L → M → ℝ) (hq : ∀ ℓ, IsSubadditiveDoubling (q ℓ))
    (B : AddSubmonoid (M × ℝ)) (hB : ∀ x ∈ B, x.2 ≤ ∑ ℓ, w ℓ * q ℓ x.1)
    (hcover : ∀ a : M, ∃ (d : M) (r : ℝ), (d, (∑ ℓ, w ℓ) * r) ∈ B ∧ (∀ ℓ, q ℓ d ≤ r) ∧
      ∀ ℓ, LeWithin (q ℓ) 0 d a) :
    ∃ Δ : L → M →+ ℝ, (∀ ℓ a b c, LeWithin (q ℓ) c a b → Δ ℓ a ≤ Δ ℓ b + c) ∧
      ∀ x ∈ B, x.2 ≤ ∑ ℓ, w ℓ * Δ ℓ x.1 := by
  sorry

/-! ## Layer 5: Reading filtrations off a realisation -/

/-- README 5.2: the model clauses for a mass-one system `M = (D, rel)` over a commutative ring `R`
and a map `F` from paths of the binary alphabet to L² filtrations of `M`, each asked for
nonnegative filtrations only:
(move) the ranks of column spans of steps are invariant under the renaming group; (normal) `F` has
the Gaussian chain law; (add) `F(x + x') = F x ∗ F x'` for `x` on `I` and `x'` on `I'` disjoint
from `I`; (prod) for disjoint finite `I` and `I'`, the families generated by the steps of the
nonnegative filtrations on `I` and on `I'` are independent. -/
structure SatisfiesModelClauses {R : Type u} [CommRing R] {W : Type v} [AddCommGroup W]
    [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D)
    (F : (ℝ → Setoid Alphabet.binary.Space) → ℝ → L) : Prop where
  finiteMass : IsFiniteMassSystem D rel
  mass_eq_one : rel Unit ⊤ ⊥ = 1
  sqIntegrable : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x)
  rank_colSpan_transport : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid Alphabet.binary.Space) (a : Fin n → ℝ)
    (g : Equiv.Perm Alphabet.binary.Space),
    Alphabet.binary.IsFiniteRenaming g → (∀ i, Alphabet.binary.IsNonnegFiltration (x i)) →
      rel (Fin m) (colSpan
          (fun i => (e (F (Alphabet.binary.pathTransport g (x i)) (a i)) : Submodule R W))
          (v.map (Int.cast : ℤ → R))) ⊥ =
        rel (Fin m) (colSpan (fun i => (e (F (x i) (a i)) : Submodule R W))
          (v.map (Int.cast : ℤ → R))) ⊥
  gaussianOnChains : Alphabet.binary.IsGaussianOnChains Alphabet.binary.IsNonnegFiltration
    (fun S => oneCoordRank rel (e S)) F
  apply_pathSum : ∀ (I I' : Finset Alphabet.binary.Coord) (x x' : ℝ → Setoid Alphabet.binary.Space),
    Disjoint I I' → Alphabet.binary.IsPartitionFiltration I x →
    Alphabet.binary.IsPartitionFiltration I' x' → Alphabet.binary.IsNonnegFiltration x →
    Alphabet.binary.IsNonnegFiltration x' → F (Alphabet.binary.pathSum x x') = supConv (F x) (F x')
  independent_steps : ∀ I I' : Finset Alphabet.binary.Coord, Disjoint I I' →
    AreIndependentClasses rel
      (generatedFamily (Alphabet.binary.stepSet e F fun x =>
        Alphabet.binary.IsNonnegFiltration x ∧ Alphabet.binary.IsPartitionFiltration I x))
      (generatedFamily (Alphabet.binary.stepSet e F fun x =>
        Alphabet.binary.IsNonnegFiltration x ∧ Alphabet.binary.IsPartitionFiltration I' x))

/-! ## Layer 11: Prime functionals and the binary Gaussian model -/

/-- README 11.2: a binary model `(M, F, Δ)`: a mass-one system `M = (D, rel)` over `ℚ`, a map `F`
from paths of the binary alphabet to L² filtrations of `M` with the model clauses (move),
(normal), (add) and (prod) of README 5.2, and a family `Δ = (Δ_ℓ)_(ℓ ∈ ℕ)` of column functionals
with the prime-defect axioms `PD(nonnegative filtrations, icr_F, Δ)` of
EntropyProfilesAndGaussianModels 8.4, which constrain `Δ_ℓ` at primes `ℓ` only. -/
structure IsBinaryModel {W : Type v} [AddCommGroup W] [Module ℚ W]
    (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
    (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D)
    (F : (ℝ → Setoid Alphabet.binary.Space) → ℝ → L) (Δ : ℕ → Alphabet.binary.ColumnMap) : Prop
    extends SatisfiesModelClauses D rel e F where
  primeDefect : Alphabet.binary.SatisfiesPrimeDefect Alphabet.binary.IsNonnegFiltration
    (Alphabet.binary.colRankMap rel e F) Δ

/-- README 11.3: a binary model exists: there are a mass-one system `M` over `ℚ`, a map `F` from
paths of the binary alphabet to L² filtrations of `M` and a family `Δ` of column functionals that
form a binary model. -/
theorem exists_isBinaryModel :
    ∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℚ W)
      (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
      (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞)
      (L : Type) (_ : CompleteLattice L) (e : L ≃o DistOneCoord D)
      (F : (ℝ → Setoid Alphabet.binary.Space) → ℝ → L) (Δ : ℕ → Alphabet.binary.ColumnMap),
      IsBinaryModel D rel e F Δ := by
  sorry

end TauCetiRoadmap.GaussianModelsFromPlanarPricesPartII
