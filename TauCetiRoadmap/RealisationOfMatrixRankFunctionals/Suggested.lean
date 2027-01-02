module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Topology.Order.Real

/-!
# Labelled matrices, column spans and lattice words: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the few definitions they need, and
the label-increasing inclusion of column spans with the column span over a field. Section numbers
refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* normal forms (2.3): `SubspaceWord.exists_normalForm` and `LatticeWord.exists_normalForm`;
* the rank formula (3.1): `SubspaceWord.rank_wordValue_eq`;
* Lipschitz bounds for the relative size (3.3): `SubspaceWord.rel_wordValue_le` and
  `LatticeWord.rel_wordValue_le`;
* dense generation under morphisms that preserve relative sizes (3.4): `GeneratesDensely.map`.

Conventions of the formal statements:

* Submodule systems, measured systems and finite-mass systems are those of
  ContinuousRankLatticesAndFiltrations 9.1 and 10.1; `matrixAct`, `IsSubmoduleSystem`,
  `IsMeasuredSystem` and `IsFiniteMassSystem` restate the definitions of that roadmap's companion
  file with the same bodies, and `IsSystemMorphism` states its morphisms (9.3). A system is a
  family `D ι` indexed by every `ι : Type`, and its axioms speak only of finite `ι`.
* A one-coordinate subspace is a submodule `V` of `W`; it is distinguished when its power
  `Submodule.pi Set.univ (fun _ : Unit => V)` lies in `D Unit`.
* The coordinates of a word are a type of the lowest universe, finite for every word. The normal
  form data list `N` symbols, with `none` standing for the symbol `∗`, and have `m` conditions.
* The rank-distance form of 3.3 is the sum of the two bounds for the relative size, by
  ContinuousRankLatticesAndFiltrations 10.3, and is not restated.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open Filter Topology
open scoped ENNReal

universe u v w w'

namespace TauCetiRoadmap.RealisationOfMatrixRankFunctionals

/-! ## Conventions: submodule systems and measured systems -/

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

/-- ContinuousRankLatticesAndFiltrations 9.3: a morphism from the submodule system `D` on `W` to
the submodule system `D'` on `W'` is a family of maps `φ ι` sending distinguished subspaces of
`W^ι` to distinguished subspaces of `W'^ι`, which are bounded-lattice homomorphisms on them and
commute with images and preimages under every matrix. No map of modules is part of it. -/
structure IsSystemMorphism {R : Type u} [CommRing R] {W : Type v} [AddCommGroup W] [Module R W]
    {W' : Type w} [AddCommGroup W'] [Module R W'] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (D' : (ι : Type) → Set (Submodule R (ι → W')))
    (φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop where
  mapsTo : ∀ (ι : Type) [Finite ι], Set.MapsTo (φ ι) (D ι) (D' ι)
  map_inf : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → φ ι (A ⊓ B) = φ ι A ⊓ φ ι B
  map_sup : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → φ ι (A ⊔ B) = φ ι A ⊔ φ ι B
  map_bot : ∀ (ι : Type) [Finite ι], φ ι ⊥ = ⊥
  map_top : ∀ (ι : Type) [Finite ι], φ ι ⊤ = ⊤
  map_image : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A}, A ∈ D ι →
    φ κ (A.map (matrixAct t)) = (φ ι A).map (matrixAct t)
  map_preimage : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B}, B ∈ D κ →
    φ ι (B.comap (matrixAct t)) = (φ κ B).comap (matrixAct t)

/-! ## Layer 1: Labelled matrices and column spans -/

/-- README 1.1: a `κ × ι` matrix `t` is label-increasing from the labelling `a` of its columns to
the labelling `b` of its rows if `t_(k i) ≠ 0` implies `a i ≤ b k`. -/
def IsLabelIncreasing {T : Type*} [Preorder T] {R : Type*} [Zero R] {ι κ : Type*} (a : ι → T)
    (b : κ → T) (t : Matrix κ ι R) : Prop :=
  ∀ k i, t k i ≠ 0 → a i ≤ b k

/-- README 1.3: the column span `v[U] = Σ_i v_i · U_i ⊆ W^κ` of a family `U` of submodules of `W`
under a `κ × ι` matrix `v`, where `v_i · U_i = {(v_(k i) • w)_k : w ∈ U_i}` is the column image of
`U_i` under the `i`-th column of `v`. -/
def colSpan {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (U : ι → Submodule R W) (v : Matrix κ ι R) : Submodule R (κ → W) :=
  ⨆ i, (U i).map (LinearMap.pi fun k => v k i • LinearMap.id)

/-- README 1.3, label-increasing inclusion: for a monotone family `U` of submodules indexed by
labels and a matrix `q` that is label-increasing from `a'` to `a`, the column span of `v * q` over
`U ∘ a'` lies in the column span of `v` over `U ∘ a`. -/
theorem colSpan_mul_le_colSpan {T : Type*} [Preorder T] {R W : Type*} [CommRing R]
    [AddCommGroup W] [Module R W] {ι κ ρ : Type*} [Fintype κ] {U : T → Submodule R W}
    (hU : Monotone U) {a' : ι → T} {a : κ → T} {q : Matrix κ ι R}
    (hq : IsLabelIncreasing a' a q) (v : Matrix ρ κ R) :
    colSpan (U ∘ a') (v * q) ≤ colSpan (U ∘ a) v := by
  sorry

/-- README 1.3, field systems: over a field `K`, the column span of the constant family `K` under
`v` is the column space of `v`, and its dimension is the rank of `v`. -/
theorem finrank_colSpan_top {K : Type*} [Field K] {ι κ : Type*} (v : Matrix κ ι K) :
    Module.finrank K (colSpan (fun _ : ι => (⊤ : Submodule K K)) v) = v.rank := by
  sorry

/-! ## Layer 2: Words and their normal forms -/

/-- README 2.1: subspace words over a set `Λ` of generators, with matrices over `R`. A word comes
with a finite type of coordinates: each generator is a word in one coordinate, `0_ι` is a word in
`ι` coordinates, and words are closed under intersection, sum, and images and preimages under
matrices. -/
inductive SubspaceWord (R : Type u) (Λ : Type v) : Type → Type (max u v 1) where
  | atom (g : Λ) : SubspaceWord R Λ Unit
  | zeroWord (ι : Type) [Finite ι] : SubspaceWord R Λ ι
  | meet {ι : Type} : SubspaceWord R Λ ι → SubspaceWord R Λ ι → SubspaceWord R Λ ι
  | join {ι : Type} : SubspaceWord R Λ ι → SubspaceWord R Λ ι → SubspaceWord R Λ ι
  | imageBy {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) :
      SubspaceWord R Λ ι → SubspaceWord R Λ κ
  | preimageBy {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) :
      SubspaceWord R Λ κ → SubspaceWord R Λ ι

/-- README 2.1: the value `w(U) ⊆ W^ι` of a subspace word at a family `U` of one-coordinate
subspaces, by induction on the word. -/
def SubspaceWord.wordValue {R : Type u} {Λ : Type v} {W : Type w} [CommRing R] [AddCommGroup W]
    [Module R W] (U : Λ → Submodule R W) : {ι : Type} → SubspaceWord R Λ ι → Submodule R (ι → W)
  | _, .atom g => Submodule.pi Set.univ fun _ => U g
  | _, @SubspaceWord.zeroWord _ _ _ _ => ⊥
  | _, .meet w w' => SubspaceWord.wordValue U w ⊓ SubspaceWord.wordValue U w'
  | _, .join w w' => SubspaceWord.wordValue U w ⊔ SubspaceWord.wordValue U w'
  | _, @SubspaceWord.imageBy _ _ _ _ _ _ t w => (SubspaceWord.wordValue U w).map (matrixAct t)
  | _, @SubspaceWord.preimageBy _ _ _ _ _ _ t w =>
      (SubspaceWord.wordValue U w).comap (matrixAct t)

/-- README 2.1: the list of occurrences of generators in a subspace word, with repetitions. -/
def SubspaceWord.generators {R : Type u} {Λ : Type v} : {ι : Type} → SubspaceWord R Λ ι → List Λ
  | _, .atom g => [g]
  | _, @SubspaceWord.zeroWord _ _ _ _ => []
  | _, .meet w w' => w.generators ++ w'.generators
  | _, .join w w' => w.generators ++ w'.generators
  | _, @SubspaceWord.imageBy _ _ _ _ _ _ _ w => w.generators
  | _, @SubspaceWord.preimageBy _ _ _ _ _ _ _ w => w.generators

/-- README 2.1: lattice words over a set `Λ` of generators, with matrices over `R`: each generator
is a word in one coordinate; `e ⊕ e'` is a word in `ι ⊕ κ` coordinates; `t · e` is a word for
every right-invertible matrix `t`; and `e ∩ t⁻¹ e'` is a word for every matrix `t`. -/
inductive LatticeWord (R : Type u) [CommRing R] (Λ : Type v) : Type → Type (max u v 1) where
  | atom (g : Λ) : LatticeWord R Λ Unit
  | directSum {ι κ : Type} : LatticeWord R Λ ι → LatticeWord R Λ κ → LatticeWord R Λ (ι ⊕ κ)
  | imageBy {ι κ : Type} [Fintype ι] [Finite κ] [DecidableEq κ] (t : Matrix κ ι R)
      (ht : ∃ s : Matrix ι κ R, t * s = 1) : LatticeWord R Λ ι → LatticeWord R Λ κ
  | meetPreimage {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) :
      LatticeWord R Λ ι → LatticeWord R Λ κ → LatticeWord R Λ ι

/-- README 2.1: the value `e(U) ⊆ W^ι` of a lattice word at a family `U` of one-coordinate
subspaces; the direct sum `A ⊕ B ⊆ W^(ι ⊕ κ)` is the intersection of the preimages of `A` and `B`
under the two restrictions. -/
def LatticeWord.wordValue {R : Type u} [CommRing R] {Λ : Type v} {W : Type w} [AddCommGroup W]
    [Module R W] (U : Λ → Submodule R W) : {ι : Type} → LatticeWord R Λ ι → Submodule R (ι → W)
  | _, .atom g => Submodule.pi Set.univ fun _ => U g
  | _, .directSum e e' =>
      (LatticeWord.wordValue U e).comap (LinearMap.funLeft R W Sum.inl) ⊓
        (LatticeWord.wordValue U e').comap (LinearMap.funLeft R W Sum.inr)
  | _, @LatticeWord.imageBy _ _ _ _ _ _ _ _ t _ e => (LatticeWord.wordValue U e).map (matrixAct t)
  | _, @LatticeWord.meetPreimage _ _ _ _ _ _ _ t e e' =>
      LatticeWord.wordValue U e ⊓ (LatticeWord.wordValue U e').comap (matrixAct t)

/-- README 2.1: the list of occurrences of generators in a lattice word, with repetitions. -/
def LatticeWord.generators {R : Type u} [CommRing R] {Λ : Type v} :
    {ι : Type} → LatticeWord R Λ ι → List Λ
  | _, .atom g => [g]
  | _, .directSum e e' => e.generators ++ e'.generators
  | _, @LatticeWord.imageBy _ _ _ _ _ _ _ _ _ _ e => e.generators
  | _, @LatticeWord.meetPreimage _ _ _ _ _ _ _ _ e e' => e.generators ++ e'.generators

/-- README 2.3, subspace words: every subspace word `w` in `ι` coordinates has data depending only
on `w`, namely symbols `g_1, …, g_N` in `Λ ∪ {∗}` (with `none` for `∗`), an `m × N` matrix `k` and
an `ι × N` matrix `p`, such that `w(U) = p(1[U ∘ g] ∩ ker k)` for every module `W` and every family
`U` of submodules of `W`, where `U_∗ = W`. -/
theorem SubspaceWord.exists_normalForm {R : Type u} [CommRing R] {Λ : Type v} {ι : Type}
    (w : SubspaceWord R Λ ι) :
    ∃ (N m : ℕ) (g : Fin N → Option Λ) (k : Matrix (Fin m) (Fin N) R) (p : Matrix ι (Fin N) R),
      ∀ (W : Type w) [AddCommGroup W] [Module R W] (U : Λ → Submodule R W),
        w.wordValue U = (colSpan (fun j => (g j).elim ⊤ U) (1 : Matrix (Fin N) (Fin N) R) ⊓
          LinearMap.ker (matrixAct (W := W) k)).map (matrixAct p) := by
  sorry

/-- README 2.3, lattice words: every lattice word `e` in `ι` coordinates has data depending only
on `e`, namely generators `g_1, …, g_N` in `Λ`, an `m × N` matrix `k` and an `ι × N` matrix `p`
whose stacked matrix `[k; p]` is right-invertible, such that `e(U) = p(1[U ∘ g] ∩ ker k)` for every
module `W` and every family `U` of submodules of `W`. -/
theorem LatticeWord.exists_normalForm {R : Type u} [CommRing R] {Λ : Type v} {ι : Type}
    [DecidableEq ι] (e : LatticeWord R Λ ι) :
    ∃ (N m : ℕ) (g : Fin N → Λ) (k : Matrix (Fin m) (Fin N) R) (p : Matrix ι (Fin N) R),
      (∃ s : Matrix (Fin N) (Fin m ⊕ ι) R, Matrix.fromRows k p * s = 1) ∧
      ∀ (W : Type w) [AddCommGroup W] [Module R W] (U : Λ → Submodule R W),
        e.wordValue U = (colSpan (U ∘ g) (1 : Matrix (Fin N) (Fin N) R) ⊓
          LinearMap.ker (matrixAct (W := W) k)).map (matrixAct p) := by
  sorry

/-! ## Layer 3: Ranks, distances and dense generation of words -/

/-- README 3.1, the rank formula: let `(g; k; p)` be normal-form data of a subspace word `w`, that
is, `w(U) = p(1[U ∘ g] ∩ ker k)` for every module and every family. Then in every finite-mass
system and for every family `U` of distinguished one-coordinate subspaces,
`rank(w(U)) = rank([k; p][U ∘ g]) − rank(k[U ∘ g])`, where `rank(A) = rel(A, 0)`. -/
theorem SubspaceWord.rank_wordValue_eq {R : Type u} [CommRing R] {Λ : Type v} {ι : Type}
    (w : SubspaceWord R Λ ι) {N m : ℕ} (g : Fin N → Option Λ) (k : Matrix (Fin m) (Fin N) R)
    (p : Matrix ι (Fin N) R)
    (hw : ∀ (W' : Type w) [AddCommGroup W'] [Module R W'] (U' : Λ → Submodule R W'),
      w.wordValue U' = (colSpan (fun j => (g j).elim ⊤ U') (1 : Matrix (Fin N) (Fin N) R) ⊓
        LinearMap.ker (matrixAct (W := W') k)).map (matrixAct p))
    {W : Type w} [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) {U : Λ → Submodule R W}
    (hU : ∀ a, Submodule.pi Set.univ (fun _ : Unit => U a) ∈ D Unit) :
    rel ι (w.wordValue U) ⊥ =
      rel (Fin m ⊕ ι) (colSpan (fun j => (g j).elim ⊤ U) (Matrix.fromRows k p)) ⊥ -
        rel (Fin m) (colSpan (fun j => (g j).elim ⊤ U) k) ⊥ := by
  sorry

/-- README 3.3, subspace words: in every measured system and for all families `U` and `V` of
distinguished one-coordinate subspaces, `rel(w(U), w(V)) ≤ Σ_j rel(U_(g_j), V_(g_j))`, where
`g_1, …, g_r` list the occurrences of generators in `w` with repetitions. -/
theorem SubspaceWord.rel_wordValue_le {R : Type u} [CommRing R] {Λ : Type v} {W : Type w}
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsMeasuredSystem D rel) {U V : Λ → Submodule R W}
    (hU : ∀ a, Submodule.pi Set.univ (fun _ : Unit => U a) ∈ D Unit)
    (hV : ∀ a, Submodule.pi Set.univ (fun _ : Unit => V a) ∈ D Unit) {ι : Type}
    (w : SubspaceWord R Λ ι) :
    rel ι (w.wordValue U) (w.wordValue V) ≤
      (w.generators.map fun a => rel Unit (Submodule.pi Set.univ fun _ => U a)
        (Submodule.pi Set.univ fun _ => V a)).sum := by
  sorry

/-- README 3.3, lattice words: in every measured system and for all families `U` and `V` of
distinguished one-coordinate subspaces, `rel(e(U), e(V)) ≤ Σ_j rel(U_(g_j), V_(g_j))`, where
`g_1, …, g_r` list the occurrences of generators in `e` with repetitions. -/
theorem LatticeWord.rel_wordValue_le {R : Type u} [CommRing R] {Λ : Type v} {W : Type w}
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsMeasuredSystem D rel) {U V : Λ → Submodule R W}
    (hU : ∀ a, Submodule.pi Set.univ (fun _ : Unit => U a) ∈ D Unit)
    (hV : ∀ a, Submodule.pi Set.univ (fun _ : Unit => V a) ∈ D Unit) {ι : Type}
    (e : LatticeWord R Λ ι) :
    rel ι (e.wordValue U) (e.wordValue V) ≤
      (e.generators.map fun a => rel Unit (Submodule.pi Set.univ fun _ => U a)
        (Submodule.pi Set.univ fun _ => V a)).sum := by
  sorry

/-- README 3.4: a family `U` of one-coordinate subspaces generates the family `L` densely, for the
relative size `rel`, if every `U_g` lies in `L` in one coordinate and every member `S` of `L` in
`ι` coordinates is approximated by values of lattice words: for every `ε > 0` there is a lattice
word `e` in `ι` coordinates with `rel(S, e(U)) + rel(e(U), S) < ε`. -/
def GeneratesDensely {R : Type u} [CommRing R] {Λ : Type v} {W : Type w} [AddCommGroup W]
    [Module R W] (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (L : (ι : Type) → Set (Submodule R (ι → W))) (U : Λ → Submodule R W) : Prop :=
  (∀ a, Submodule.pi Set.univ (fun _ : Unit => U a) ∈ L Unit) ∧
    ∀ (ι : Type) [Finite ι], ∀ S ∈ L ι, ∀ ε : ℝ≥0∞, 0 < ε →
      ∃ e : LatticeWord R Λ ι, rel ι S (e.wordValue U) + rel ι (e.wordValue U) S < ε

/-- README 3.4, dense generation under morphisms: let `φ` be a morphism of measured systems with
`rel'(φA, φB) = rel(A, B)` for all distinguished `A` and `B`. If `U` generates a family `L` of
distinguished subspaces densely, then the family `V` with `V_g^1 = φ(U_g^1)` generates the image
family `φ(L)` densely. -/
theorem GeneratesDensely.map {R : Type u} [CommRing R] {Λ : Type v} {W : Type w}
    [AddCommGroup W] [Module R W] {W' : Type w'} [AddCommGroup W'] [Module R W']
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {D' : (ι : Type) → Set (Submodule R (ι → W'))}
    {rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞}
    (hM : IsMeasuredSystem D rel) (hM' : IsMeasuredSystem D' rel')
    {φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')}
    (hφ : IsSystemMorphism D D' φ)
    (hφrel : ∀ (ι : Type) [Finite ι], ∀ A ∈ D ι, ∀ B ∈ D ι, rel' ι (φ ι A) (φ ι B) = rel ι A B)
    {L : (ι : Type) → Set (Submodule R (ι → W))} (hL : ∀ (ι : Type) [Finite ι], L ι ⊆ D ι)
    {U : Λ → Submodule R W} (hU : GeneratesDensely rel L U) {V : Λ → Submodule R W'}
    (hV : ∀ a, Submodule.pi Set.univ (fun _ : Unit => V a) =
      φ Unit (Submodule.pi Set.univ fun _ => U a)) :
    GeneratesDensely rel' (fun ι => φ ι '' L ι) V := by
  sorry

end TauCetiRoadmap.RealisationOfMatrixRankFunctionals
