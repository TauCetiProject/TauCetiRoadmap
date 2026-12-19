module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Order.Real

/-!
# Realisation of matrix rank functionals: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline of the README is statable at the pins and is stated here:

* one-sided functionals (6.3, 6.6): ranks of column spans in a measured system of finite mass are
  one-sided labelled functionals, `isOneSidedFunctional_rank_colSpan`; on a preorder with a
  greatest element every one-sided functional is of this form in a finite-mass system,
  `IsOneSidedFunctional.exists_rank_colSpan_eq`;
* one label over a field (6.4(b)): `IsOneSidedFunctional.eq_mul_rank`;
* two-sided functionals (8.2, 8.3): realisation with finite mass for finite label sets,
  `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq`; realisation for arbitrary label sets,
  `IsTwoSidedFunctional.exists_rel_colSpan_eq`; and the converse,
  `isTwoSidedFunctional_rel_colSpan`;
* shift-preorder functionals (9.4): realisation at every level at once,
  `IsShiftPreorderFunctional.exists_rel_colSpan_eq`.

Conventions of the formal statements:

* Submodule systems and measured systems are those of ContinuousRankLatticesAndFiltrations 9.1
  and 10.1; `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem` restate the definitions of
  that roadmap's companion file with the same bodies. `IsStrictCompleteSystem` adds its
  completeness and strictness conditions, and a finite-mass system is a strict complete system
  with `rel Unit ⊤ ⊥ < ∞`.
* A one-coordinate subspace is a submodule `V` of `W`; it is distinguished when its power
  `Submodule.pi Set.univ (fun _ : Unit => V)` lies in `D Unit`.
* Index types of matrices and labellings are finite types of the lowest universe. Every finite
  type is in bijection with some `Fin n`, and the functionals are invariant under bijective
  reindexing (README 6.2, 7.2, 9.2), so nothing is lost. Functionals are total functions on all
  such types, and their axioms are required for finite ones.
* Each realising system has its module in the largest of the universes of `R` and the preorders,
  as README 5.4 shows.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open Filter Topology
open scoped ENNReal NNReal

universe u v w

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

/-! ## Layer 6: One-sided labelled functionals -/

/-- README 6.1: a one-sided labelled functional on a preorder `T` over `R` assigns a real number
`N a t` to every labelling `a : ι → T` of the columns of a `κ × ι` matrix `t`, subject to (zero)
`N(a, 0) = 0`; (row) `N(a, st) ≤ N(a, t)`; (col) `N(a, st) ≤ N(b, s)` when `t` is
label-increasing from `a` to `b`; (diag) subadditivity on block-diagonal matrices; and (tri)
superadditivity on block upper-triangular matrices. -/
structure IsOneSidedFunctional {R : Type u} [CommRing R] {T : Type v} [Preorder T]
    (N : ∀ {ι κ : Type}, (ι → T) → Matrix κ ι R → ℝ) : Prop where
  apply_zero : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (a : ι → T), N a (0 : Matrix κ ι R) = 0
  mul_left_le : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] (a : ι → T) (s : Matrix μ κ R)
    (t : Matrix κ ι R), N a (s * t) ≤ N a t
  mul_right_le : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] (a : ι → T) (b : κ → T)
    (s : Matrix μ κ R) (t : Matrix κ ι R), IsLabelIncreasing a b t → N a (s * t) ≤ N b s
  blockDiagonal_le : ∀ {ι ι' κ κ' : Type} [Fintype ι] [Fintype ι'] [Fintype κ] [Fintype κ']
    (a : ι → T) (a' : ι' → T) (t : Matrix κ ι R) (t' : Matrix κ' ι' R),
    N (Sum.elim a a') (Matrix.fromBlocks t 0 0 t') ≤ N a t + N a' t'
  le_blockTriangular : ∀ {ι ι' κ κ' : Type} [Fintype ι] [Fintype ι'] [Fintype κ] [Fintype κ']
    (a : ι → T) (a' : ι' → T) (t : Matrix κ ι R) (w : Matrix κ ι' R) (t' : Matrix κ' ι' R),
    N a t + N a' t' ≤ N (Sum.elim a a') (Matrix.fromBlocks t w 0 t')

/-- README 6.3: in a measured system of finite mass, for a monotone family `U` of distinguished
one-coordinate subspaces, `(a, t) ↦ rank(t[U ∘ a])` is a one-sided labelled functional. No
greatest element of `T` is needed, and completeness and strictness are not used. -/
theorem isOneSidedFunctional_rank_colSpan {R : Type u} [CommRing R] {T : Type v} [Preorder T]
    {W : Type w} [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsMeasuredSystem D rel) (hmass : rel Unit ⊤ ⊥ < ∞) {U : T → Submodule R W}
    (hU : Monotone U) (hUD : ∀ x, Submodule.pi Set.univ (fun _ : Unit => U x) ∈ D Unit) :
    IsOneSidedFunctional (R := R) fun {_ κ} a t => (rel κ (colSpan (U ∘ a) t) ⊥).toReal := by
  sorry

/-- README 6.4(b): over a field `K`, every one-sided functional with one label is
`N((1)) · rank`. -/
theorem IsOneSidedFunctional.eq_mul_rank {K : Type u} [Field K]
    {N : ∀ {ι κ : Type}, (ι → Unit) → Matrix κ ι K → ℝ} (hN : IsOneSidedFunctional N)
    {ι κ : Type} [Fintype ι] [Fintype κ] (t : Matrix κ ι K) :
    N (fun _ => ()) t = N (fun _ : Unit => ()) (1 : Matrix Unit Unit K) * t.rank := by
  sorry

/-- README 6.6: on a preorder `T` with a greatest element, every one-sided labelled functional
`N` is realised by a finite-mass system `M` whose module lies in the larger of the universes of
`R` and `T`, and a monotone family `U` of distinguished one-coordinate subspaces with `U ⊤ = W`:
`rank(t[U ∘ a]) = N(a, t)` for all labellings `a` and matrices `t`. -/
theorem IsOneSidedFunctional.exists_rank_colSpan_eq {R : Type u} [CommRing R] {T : Type v}
    [Preorder T] [OrderTop T] {N : ∀ {ι κ : Type}, (ι → T) → Matrix κ ι R → ℝ}
    (hN : IsOneSidedFunctional N) :
    ∃ (W : Type (max u v)) (_ : AddCommGroup W) (_ : Module R W)
      (D : (ι : Type) → Set (Submodule R (ι → W)))
      (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
      (U : T → Submodule R W),
      IsStrictCompleteSystem D rel ∧ rel Unit ⊤ ⊥ < ∞ ∧ Monotone U ∧
        (∀ x, Submodule.pi Set.univ (fun _ : Unit => U x) ∈ D Unit) ∧ U ⊤ = ⊤ ∧
        ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (a : ι → T) (t : Matrix κ ι R),
          (rel κ (colSpan (U ∘ a) t) ⊥).toReal = N a t := by
  sorry

/-! ## Layer 7: Two-sided functionals and tags -/

/-- README 7.1: a two-sided functional on preorders `(P, Q)` over `R` assigns `N b a m ∈ [0, ∞)`
to every `κ × ι` matrix `m` with labellings `b : κ → Q` of its rows and `a : ι → P` of its
columns, subject to (zero); (col) `N(b, a', tq) ≤ N(b, a, t)` for `q` label-increasing from `a'`
to `a`; (row) `N(b', a, pt) ≤ N(b, a, t)` for `p` label-increasing from `b` to `b'`; and (block)
additivity on block-diagonal and superadditivity on block upper-triangular matrices. -/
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

/-! ## Layer 8: Realisation of two-sided functionals -/

/-- README 8.2: a two-sided functional on finite preorders `(P, Q)` is realised in a finite-mass
system, of mass `N(id_Q, id_P, J)` with `J` the `Q × P` matrix of ones, by monotone families `U`
and `K` of distinguished one-coordinate subspaces: `rel(q[U ∘ a], p⁻¹(1[K ∘ b])) = N(b, a, pq)`.
The labellings `id_Q` and `id_P` are taken through bijections with `Fin n`, which change no value
of `N`. -/
theorem IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq {R : Type u} [CommRing R]
    {P : Type v} {Q : Type w} [Preorder P] [Preorder Q] [Finite P] [Finite Q]
    {N : ∀ {ι κ : Type}, (κ → Q) → (ι → P) → Matrix κ ι R → ℝ≥0}
    (hN : IsTwoSidedFunctional N) :
    ∃ (W : Type (max u v w)) (_ : AddCommGroup W) (_ : Module R W)
      (D : (ι : Type) → Set (Submodule R (ι → W)))
      (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
      (U : P → Submodule R W) (K : Q → Submodule R W),
      IsStrictCompleteSystem D rel ∧
        rel Unit ⊤ ⊥ = N (fun j : Fin (Nat.card Q) => (Finite.equivFin Q).symm j)
          (fun i : Fin (Nat.card P) => (Finite.equivFin P).symm i) (Matrix.of fun _ _ => 1) ∧
        Monotone U ∧ Monotone K ∧
        (∀ c, Submodule.pi Set.univ (fun _ : Unit => U c) ∈ D Unit) ∧
        (∀ d, Submodule.pi Set.univ (fun _ : Unit => K d) ∈ D Unit) ∧
        ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] (a : ι → P) (b : κ → Q)
          (p : Matrix κ μ R) (q : Matrix μ ι R),
          rel μ (colSpan (U ∘ a) q) ((Submodule.pi Set.univ (K ∘ b)).comap (matrixAct p)) =
            N b a (p * q) := by
  sorry

/-- README 8.3: every two-sided functional on preorders `(P, Q)` is realised in a strict complete
measured system, whose module lies in the largest of the universes of `R`, `P` and `Q`, by
monotone families `U` and `K` of distinguished one-coordinate subspaces:
`rel(q[U ∘ a], p⁻¹(1[K ∘ b])) = N(b, a, pq)` for all labellings and matrices. -/
theorem IsTwoSidedFunctional.exists_rel_colSpan_eq {R : Type u} [CommRing R]
    {P : Type v} {Q : Type w} [Preorder P] [Preorder Q]
    {N : ∀ {ι κ : Type}, (κ → Q) → (ι → P) → Matrix κ ι R → ℝ≥0}
    (hN : IsTwoSidedFunctional N) :
    ∃ (W : Type (max u v w)) (_ : AddCommGroup W) (_ : Module R W)
      (D : (ι : Type) → Set (Submodule R (ι → W)))
      (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
      (U : P → Submodule R W) (K : Q → Submodule R W),
      IsStrictCompleteSystem D rel ∧ Monotone U ∧ Monotone K ∧
        (∀ c, Submodule.pi Set.univ (fun _ : Unit => U c) ∈ D Unit) ∧
        (∀ d, Submodule.pi Set.univ (fun _ : Unit => K d) ∈ D Unit) ∧
        ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] (a : ι → P) (b : κ → Q)
          (p : Matrix κ μ R) (q : Matrix μ ι R),
          rel μ (colSpan (U ∘ a) q) ((Submodule.pi Set.univ (K ∘ b)).comap (matrixAct p)) =
            N b a (p * q) := by
  sorry

/-- README 8.3, converse: in a measured system, for monotone families `U` and `K` of
distinguished one-coordinate subspaces with `rel(U(c), K(d)) < ∞` for all `c` and `d`, the
relative sizes `rel(m[U ∘ a], 1[K ∘ b])` are finite and form a two-sided functional. -/
theorem isTwoSidedFunctional_rel_colSpan {R : Type u} [CommRing R] {P : Type v} {Q : Type w}
    [Preorder P] [Preorder Q] {W : Type*} [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    (hM : IsMeasuredSystem D rel) {U : P → Submodule R W} {K : Q → Submodule R W}
    (hU : Monotone U) (hK : Monotone K)
    (hUD : ∀ c, Submodule.pi Set.univ (fun _ : Unit => U c) ∈ D Unit)
    (hKD : ∀ d, Submodule.pi Set.univ (fun _ : Unit => K d) ∈ D Unit)
    (hfin : ∀ c d, rel Unit (Submodule.pi Set.univ fun _ => U c)
      (Submodule.pi Set.univ fun _ => K d) < ∞) :
    (∀ {ι κ : Type} [Fintype ι] [Fintype κ] (b : κ → Q) (a : ι → P) (m : Matrix κ ι R),
      rel κ (colSpan (U ∘ a) m) (Submodule.pi Set.univ (K ∘ b)) < ∞) ∧
      IsTwoSidedFunctional (R := R) fun {_ κ} b a m =>
        (rel κ (colSpan (U ∘ a) m) (Submodule.pi Set.univ (K ∘ b))).toNNReal := by
  sorry

/-! ## Layer 9: Shift-preorder functionals -/

/-- README 9.1: a shift-preorder functional on a preorder `T` over `R` is a base tag `o`, maps
`sh θ : T → T` and real numbers `r φ v l` for `ρ × κ` matrices `v` and labellings `l : κ → T`,
subject to (s1)–(s4) on the shifts and (r1)–(r8) on the numbers, where `o_φ = sh (-φ) o`. -/
structure IsShiftPreorderFunctional {R : Type u} [CommRing R] {T : Type v} [Preorder T] (o : T)
    (sh : ℝ → T → T) (r : ℝ → ∀ {κ ρ : Type}, Matrix ρ κ R → (κ → T) → ℝ) : Prop where
  monotone_sh : ∀ θ, Monotone (sh θ)
  sh_sh_le : ∀ θ σ x, sh σ (sh θ x) ≤ sh (θ + σ) x
  sh_add_le : ∀ θ σ x, sh (θ + σ) x ≤ sh σ (sh θ x)
  sh_zero_le : ∀ x, sh 0 x ≤ x
  le_sh : ∀ θ, 0 ≤ θ → ∀ x, x ≤ sh θ x
  apply_of_isEmpty : ∀ (φ : ℝ) {κ ρ : Type} [Fintype κ] [Fintype ρ] [IsEmpty κ] (v : Matrix ρ κ R)
    (l : κ → T), r φ v l = 0
  apply_fromCols_one : ∀ (φ φ' : ℝ) {κ ρ : Type} [Fintype κ] [Fintype ρ] [DecidableEq ρ]
    (v : Matrix ρ κ R) (l : κ → T), φ ≤ φ' →
    r φ' (Matrix.fromCols v 1) (Sum.elim l fun _ : ρ => sh (-φ) o) =
      r φ v l + Fintype.card ρ * (φ' - φ)
  comp_sh : ∀ (φ θ : ℝ) {κ ρ : Type} [Fintype κ] [Fintype ρ] (v : Matrix ρ κ R) (l : κ → T),
    r (φ - θ) v (sh θ ∘ l) = r φ v l
  blockDiagonal_eq : ∀ (φ : ℝ) {κ κ' ρ ρ' : Type} [Fintype κ] [Fintype κ'] [Fintype ρ] [Fintype ρ']
    (v : Matrix ρ κ R) (v' : Matrix ρ' κ' R) (l : κ → T) (l' : κ' → T),
    r φ (Matrix.fromBlocks v 0 0 v') (Sum.elim l l') = r φ v l + r φ v' l'
  mul_right_le : ∀ (φ : ℝ) {κ κ' ρ : Type} [Fintype κ] [Fintype κ'] [Fintype ρ] (v : Matrix ρ κ R)
    (q : Matrix κ κ' R) (l : κ → T) (l' : κ' → T), IsLabelIncreasing l' l q →
    r φ (v * q) l' ≤ r φ v l
  mul_left_le : ∀ (φ : ℝ) {κ ρ ρ' : Type} [Fintype κ] [Fintype ρ] [Fintype ρ'] (p : Matrix ρ' ρ R)
    (v : Matrix ρ κ R) (l : κ → T), r φ (p * v) l ≤ r φ v l
  le_blockTriangular : ∀ (φ : ℝ) {κ κ' ρ ρ' : Type} [Fintype κ] [Fintype κ'] [Fintype ρ]
    [Fintype ρ'] (v : Matrix ρ κ R) (w : Matrix ρ κ' R) (v' : Matrix ρ' κ' R) (l : κ → T)
    (l' : κ' → T),
    r φ v l + r φ v' l' ≤ r φ (Matrix.fromBlocks v w 0 v') (Sum.elim l l')
  tendsto_atBot : ∀ x : T,
    Tendsto (fun φ => r φ (1 : Matrix Unit Unit R) fun _ => x) atBot (𝓝 0)

/-- README 9.4: a shift-preorder functional `(o, sh, r)` on `T` is realised at every level at
once: there are a strict complete measured system, whose module lies in the larger of the
universes of `R` and `T`, and a monotone family `U` of distinguished one-coordinate subspaces with
`rel(v[U ∘ l], U(o_φ)^ρ) = r_φ(v, l)` for all `φ`, `v` and `l`. -/
theorem IsShiftPreorderFunctional.exists_rel_colSpan_eq {R : Type u} [CommRing R] {T : Type v}
    [Preorder T] {o : T} {sh : ℝ → T → T} {r : ℝ → ∀ {κ ρ : Type}, Matrix ρ κ R → (κ → T) → ℝ}
    (hr : IsShiftPreorderFunctional o sh r) :
    ∃ (W : Type (max u v)) (_ : AddCommGroup W) (_ : Module R W)
      (D : (ι : Type) → Set (Submodule R (ι → W)))
      (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
      (U : T → Submodule R W),
      IsStrictCompleteSystem D rel ∧ Monotone U ∧
        (∀ x, Submodule.pi Set.univ (fun _ : Unit => U x) ∈ D Unit) ∧
        ∀ (φ : ℝ) {κ ρ : Type} [Fintype κ] [Fintype ρ] (v : Matrix ρ κ R) (l : κ → T),
          rel ρ (colSpan (U ∘ l) v) (Submodule.pi Set.univ fun _ : ρ => U (sh (-φ) o)) =
            ENNReal.ofReal (r φ v l) := by
  sorry

end TauCetiRoadmap.RealisationOfMatrixRankFunctionals
