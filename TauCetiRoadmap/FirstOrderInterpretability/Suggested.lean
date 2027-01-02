module

public import Mathlib.ModelTheory.Satisfiability
public import Mathlib.Logic.Equiv.Fin.Basic
public import TauCeti.ModelTheory.SequentCalculus.Completeness

/-!
# Interpretations and interpretability of first-order theories

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification. A code reads the target language `K` in the host language `L`. The arguments
of `Interprets` are in host, target order.

All definitions have bodies. Theorems are targets. The signatures cover the uniform syntax,
projection equations, transfer to LK, composition, finite uniformization, local separation,
uniform comparison graphs, parameter-free bi-interpretability and its automorphism obstruction.
The comparison with `TauCeti.ModelTheory.Interpretation` in §§0.3, 1.3, 3.2 and 4.4 is specified
in the README. The Roadmap dependency pin lacks that type, so this file states the underlying
equations on a supplied map and the uniformization criteria on codes.
-/

@[expose] public section

noncomputable section

open FirstOrder Language

namespace TauCetiRoadmap.FirstOrderInterpretability

universe u v u' v' u'' v'' a b w w'

variable {L : Language.{u, v}} {K : Language.{u', v'}} {H : Language.{u'', v''}}
variable {k d l e : ℕ} {α : Type a} {β : Type b} {M : Type w} {N : Type w'}

/-! ## Formula data -/

/-- Parameter slots followed by one block per argument. -/
abbrev Slots (k d : ℕ) (α : Type*) := Fin k ⊕ α × Fin d

/-- Use this both to rename slots in syntax and to fill them in a structure. -/
def fill (p : Fin k → β) (x : α → Fin d → β) : Slots k d α → β :=
  Sum.elim p (Function.uncurry x)

/-- One domain, of positive finite dimension. `false` and `true` index the left and right
arguments of equality. The extra block of a function graph is its output. -/
structure Code (L K : Language) (d k : ℕ) where
  pos : 0 < d
  guard : L.Formula (Fin k)
  dom : L.Formula (Slots k d Unit)
  eqv : L.Formula (Slots k d Bool)
  rel : ∀ {n}, K.Relations n → L.Formula (Slots k d (Fin n))
  graph : ∀ {n}, K.Functions n → L.Formula (Slots k d (Fin n ⊕ Unit))

namespace Code

variable (I : Code L K d k)

section Semantics

variable [L.Structure M] (p : Fin k → M)

/-- Legal representatives at the indicated parameters. -/
def domain : Set (Fin d → M) := {x | I.dom.Realize (fill p fun _ => x)}

def kernel (x y : I.domain p) : Prop :=
  I.eqv.Realize (fill p fun i => cond i y.val x.val)

def holds {n} (R : K.Relations n) (x : Fin n → I.domain p) : Prop :=
  (I.rel R).Realize (fill p fun i => (x i).val)

def mapsTo {n} (f : K.Functions n) (x : Fin n → I.domain p) (y : I.domain p) : Prop :=
  (I.graph f).Realize (fill p (Sum.elim (fun i => (x i).val) fun _ => y.val))

/-- The guard is separate. These are the obligations for one parameter tuple. -/
structure ValidAt : Prop where
  inhabited : (I.domain p).Nonempty
  equivalence : Equivalence (I.kernel p)
  rel_congr : ∀ {n} (R : K.Relations n) (x y : Fin n → I.domain p),
    (∀ i, I.kernel p (x i) (y i)) → (I.holds p R x ↔ I.holds p R y)
  graph_congr : ∀ {n} (f : K.Functions n) (x x' : Fin n → I.domain p) (y y' : I.domain p),
    (∀ i, I.kernel p (x i) (x' i)) → I.kernel p y y' → (I.mapsTo p f x y ↔ I.mapsTo p f x' y')
  total : ∀ {n} (f : K.Functions n) (x : Fin n → I.domain p), ∃ y, I.mapsTo p f x y
  unique : ∀ {n} (f : K.Functions n) (x : Fin n → I.domain p) (y y' : I.domain p),
    I.mapsTo p f x y → I.mapsTo p f x y' → I.kernel p y y'

/-- Equations testing a supplied projection against this particular code. -/
structure Presents [K.Structure N] (π : I.domain p → N) : Prop where
  surj : Function.Surjective π
  eq_iff : ∀ x y, I.kernel p x y ↔ π x = π y
  rel_iff : ∀ {n} (R : K.Relations n) (x : Fin n → I.domain p),
    I.holds p R x ↔ Structure.RelMap R (π ∘ x)
  graph_iff : ∀ {n} (f : K.Functions n) (x : Fin n → I.domain p) (y : I.domain p),
    I.mapsTo p f x y ↔ Structure.funMap f (π ∘ x) = π y

/-- The quotient has a copy in the host universe. The copy must model the entire target. -/
def Gives (V : K.Theory) : Prop :=
  ∃ N : Theory.ModelType.{u', v', w} V, ∃ π : I.domain p → N, I.Presents p π

theorem validAt_iff : I.ValidAt p ↔ I.Gives p ∅ := by sorry

theorem unique_iso [K.Structure N] {N' : Type*} [K.Structure N']
    {π : I.domain p → N} {π' : I.domain p → N'}
    (h : I.Presents p π) (h' : I.Presents p π') :
    ∃! i : N ≃[K] N', ∀ x, i (π x) = π' x := by sorry

end Semantics

/-! ## Syntax on blocks of variables -/

/-- The output is required to be legal, including in the variable case. -/
def termAt {α : Type a} : K.Term α → ∀ {β : Type b}, (Fin k → β) →
    (α → Fin d → β) → (Fin d → β) → L.Formula β
  | .var i, _, p, x, y =>
    I.dom.relabel (fill p fun _ => y) ⊓ I.eqv.relabel (fill p fun s => cond s y (x i))
  | .func (l := n) f ts, _, p, x, y =>
    I.dom.relabel (fill p fun _ => y) ⊓ Formula.iExs (Fin n × Fin d)
      (Formula.iInf (fun i => termAt (ts i) (Sum.inl ∘ p) (fun a => Sum.inl ∘ x a)
          (fun j => Sum.inr (i, j))) ⊓
        (I.graph f).relabel (fill (Sum.inl ∘ p)
          (Sum.elim (fun i j => Sum.inr (i, j)) fun _ => Sum.inl ∘ y)))

/-- A bound variable, like a free one, occupies an entire block. -/
def boundedAt {α : Type a} : ∀ {n}, K.BoundedFormula α n → ∀ {β : Type b},
    (Fin k → β) → (α ⊕ Fin n → Fin d → β) → L.Formula β
  | _, .falsum, _, _, _ => ⊥
  | _, .equal s t, _, p, x =>
    Formula.iExs (Bool × Fin d)
      (I.termAt s (Sum.inl ∘ p) (fun a => Sum.inl ∘ x a) (fun j => Sum.inr (false, j)) ⊓
        I.termAt t (Sum.inl ∘ p) (fun a => Sum.inl ∘ x a) (fun j => Sum.inr (true, j)) ⊓
        I.eqv.relabel (fill (Sum.inl ∘ p) fun i j => Sum.inr (i, j)))
  | _, .rel (l := m) R ts, _, p, x =>
    Formula.iExs (Fin m × Fin d)
      (Formula.iInf (fun i => I.termAt (ts i) (Sum.inl ∘ p) (fun a => Sum.inl ∘ x a)
          (fun j => Sum.inr (i, j))) ⊓
        (I.rel R).relabel (fill (Sum.inl ∘ p) fun i j => Sum.inr (i, j)))
  | _, .imp φ ψ, _, p, x => (boundedAt φ p x).imp (boundedAt ψ p x)
  | _, .all φ, _, p, x =>
    Formula.iAlls (Fin d) ((I.dom.relabel (fill (Sum.inl ∘ p) fun _ => Sum.inr)).imp
      (boundedAt φ (Sum.inl ∘ p) (Sum.elim (fun i => Sum.inl ∘ x (.inl i))
        (Fin.lastCases Sum.inr fun i => Sum.inl ∘ x (.inr i)))))

def formulaAt (φ : K.Formula α) (p : Fin k → β) (x : α → Fin d → β) : L.Formula β :=
  I.boundedAt φ p (Sum.elim x Fin.elim0)

def translate (φ : K.Formula α) : L.Formula (Slots k d α) :=
  I.formulaAt φ Sum.inl fun i j => Sum.inr (i, j)

def sentence (σ : K.Sentence) : L.Formula (Fin k) := I.formulaAt σ id Empty.elim

/-- The universally guarded conclusion used for consequence transfer. -/
def close (φ : L.Formula (Fin k)) : L.Sentence :=
  Formula.iAlls (Fin k) ((I.guard.imp φ).relabel Sum.inr)

def conclusion (σ : K.Sentence) : L.Sentence := I.close (I.sentence σ)

def termGraph (t : K.Term α) : L.Formula (Slots k d (α ⊕ Unit)) :=
  I.termAt t Sum.inl (fun i j => Sum.inr (.inl i, j)) (fun j => Sum.inr (.inr (), j))

section Truth

variable [L.Structure M] [K.Structure N]
variable {p : Fin k → M} {π : I.domain p → N}

theorem realize_termGraph (h : I.Presents p π) (t : K.Term α) (x : α → I.domain p)
    (y : Fin d → M) :
    (I.termGraph t).Realize (fill p (Sum.elim (fun i => (x i).val) fun _ => y)) ↔
      ∃ hy : y ∈ I.domain p, t.realize (π ∘ x) = π ⟨y, hy⟩ := by sorry

theorem realize_boundedAt (h : I.Presents p π) {n} (φ : K.BoundedFormula α n)
    (x : α → I.domain p) (z : Fin n → I.domain p) :
    (I.boundedAt φ Sum.inl (fun i j => Sum.inr (i, j))).Realize
      (fill p fun i => (Sum.elim x z i).val) ↔
        φ.Realize (π ∘ x) (π ∘ z) := by sorry

theorem realize_translate (h : I.Presents p π) (φ : K.Formula α) (x : α → I.domain p) :
    (I.translate φ).Realize (fill p fun i => (x i).val) ↔ φ.Realize (π ∘ x) := by sorry

theorem realize_sentence (h : I.Presents p π) (σ : K.Sentence) :
    (I.sentence σ).Realize p ↔ N ⊨ σ := by sorry

end Truth

/-! ## Theory obligations -/

theorem gives_iff [L.Structure M] (p : Fin k → M) (V : K.Theory) :
    I.Gives p V ↔ I.ValidAt p ∧ ∀ σ ∈ V, (I.sentence σ).Realize p := by sorry

/-- One formula per validity requirement. Only the symbol-indexed families can be infinite. -/
theorem exists_conditions :
    ∃ C : Set (L.Formula (Fin k)), (Finite K.Symbols → C.Finite) ∧
      ∀ (A : Type w) [L.Structure A] [Nonempty A] (p : Fin k → A),
        I.ValidAt p ↔ ∀ φ ∈ C, φ.Realize p := by sorry

/-- Close every validity and axiom test separately, including for infinite languages. -/
def obligations (C : Set (L.Formula (Fin k))) (V : K.Theory) : L.Theory :=
  insert I.guard.exClosure ((I.close '' C) ∪ (I.conclusion '' V))

def Works (U : L.Theory) (V : K.Theory) : Prop :=
  ∀ M : Theory.ModelType.{u, v, max u v} U,
    (∃ p : Fin k → M, I.guard.Realize p) ∧
    ∀ p : Fin k → M, I.guard.Realize p → I.Gives p V

variable {U : L.Theory} {V : K.Theory} {W : H.Theory}

theorem works_iff_entails {C : Set (L.Formula (Fin k))}
    (hc : ∀ (A : Type (max u v)) [L.Structure A] [Nonempty A] (p : Fin k → A),
      I.ValidAt p ↔ ∀ φ ∈ C, φ.Realize p) :
    I.Works U V ↔ ∀ σ ∈ I.obligations C V, U ⊨ᵇ σ := by sorry

theorem works_iff : I.Works U V ↔ I.Works U ∅ ∧ ∀ σ ∈ V, U ⊨ᵇ I.conclusion σ := by sorry

theorem on_model (h : I.Works U V) (A : Type w) [L.Structure A] [Nonempty A] [A ⊨ U] :
    (∃ p : Fin k → A, I.guard.Realize p) ∧
    ∀ p : Fin k → A, I.guard.Realize p → I.Gives p V := by sorry

theorem transfer (h : I.Works U V) {σ : K.Sentence} (hσ : V ⊨ᵇ σ) :
    U ⊨ᵇ I.conclusion σ := by sorry

theorem mono {U' : L.Theory} {V' : K.Theory} (h : I.Works U V)
    (hu : ∀ σ ∈ U, U' ⊨ᵇ σ) (hv : ∀ σ ∈ V', V ⊨ᵇ σ) : I.Works U' V' := by sorry

open Classical TauCeti.SequentCalculus in
theorem works_iff_lk {C : Set (L.Formula (Fin k))}
    (hc : ∀ (A : Type (max u v)) [L.Structure A] [Nonempty A] (p : Fin k → A),
      I.ValidAt p ↔ ∀ φ ∈ C, φ.Realize p) :
    I.Works U V ↔ ∀ σ ∈ I.obligations C V,
      ∃ Δ : Finset L.Sentence, (Δ : L.Theory) ⊆ U ∧
        ∃ D : LKDerivation (Δ.image (Formula.relabel Empty.elim)) {σ.relabel Empty.elim},
          D.cutRank = 0 := by sorry

open Classical TauCeti.SequentCalculus in
theorem transfer_lk (h : I.Works U V) {σ : K.Sentence} (hσ : V ⊨ᵇ σ) :
    ∃ Δ : Finset L.Sentence, (Δ : L.Theory) ⊆ U ∧
      ∃ D : LKDerivation (Δ.image (Formula.relabel Empty.elim))
        {(I.conclusion σ).relabel Empty.elim}, D.cutRank = 0 := by sorry

theorem satisfiable (h : I.Works U V) (hU : U.IsSatisfiable) : V.IsSatisfiable := by sorry

/-- Direct means one-dimensional, unrelativized and identity preserving. -/
def Direct (U : L.Theory) : Prop :=
  d = 1 ∧ ∀ (A : Theory.ModelType.{u, v, max u v} U) (p : Fin k → A), I.guard.Realize p →
    (∀ x, x ∈ I.domain p) ∧ ∀ x y, I.kernel p x y ↔ x = y

/-! ## Identity and composition -/

def identity (L : Language) : Code L L 1 0 where
  pos := Nat.zero_lt_one
  guard := ⊤
  dom := ⊤
  eqv := Term.equal (var (.inr (false, 0))) (var (.inr (true, 0)))
  rel R := R.formula fun i => var (.inr (i, 0))
  graph f := Term.equal (func f fun i => var (.inr (.inl i, 0))) (var (.inr (.inr (), 0)))

theorem identity_works (U : L.Theory) : (identity L).Works U U ∧ (identity L).Direct U := by
  sorry

/-- Outer parameters followed by representative blocks for inner parameters. -/
def pack (p : Fin k → β) (q : Fin l → Fin d → β) : Fin (k + l * d) → β :=
  Fin.append p (Function.uncurry q ∘ finProdFinEquiv.symm)

def block (v : Fin (e * d) → β) (i : Fin e) (j : Fin d) := v (finProdFinEquiv (i, j))

def first (p : Fin (k + l * d) → β) (i : Fin k) := p (Fin.castAdd (l * d) i)

def rest (p : Fin (k + l * d) → β) (i : Fin l) (j : Fin d) :=
  p (Fin.natAdd k (finProdFinEquiv (i, j)))

/-- Relativize every component before invoking the translation of an inner field. -/
def pull {α : Type} [Finite α] (φ : K.Formula (Slots l e α)) :
    L.Formula (Slots (k + l * d) (e * d) α) :=
  let p : Fin (k + l * d) → Slots (k + l * d) (e * d) α := Sum.inl
  let x := fun i => block (d := d) (e := e) (fun j => Sum.inr (α := Fin (k + l * d)) (i, j))
  Formula.iInf (fun i : α × Fin e =>
    I.dom.relabel (fill (first p) fun _ => x i.1 i.2)) ⊓
    I.formulaAt φ (first p) (Sum.elim (rest p) fun i => x i.1 i.2)

variable (J : Code K H e l)

def comp : Code L H (e * d) (k + l * d) where
  pos := Nat.mul_pos J.pos I.pos
  guard := I.guard.relabel first_id ⊓
    Formula.iInf (fun i : Fin l => I.dom.relabel (fill first_id fun _ => rest_id i)) ⊓
    I.formulaAt J.guard first_id rest_id
  dom := I.pull J.dom
  eqv := I.pull J.eqv
  rel R := I.pull (J.rel R)
  graph f := I.pull (J.graph f)
where
  first_id : Fin k → Fin (k + l * d) := first (l := l) (d := d) id
  rest_id : Fin l → Fin d → Fin (k + l * d) := rest (k := k) id

section Composition

variable [L.Structure M] [K.Structure N]
variable (p : Fin k → M) (π : I.domain p → N)

theorem comp_guard (h : I.Presents p π) (q : Fin l → Fin d → M) :
    (I.comp J).guard.Realize (pack p q) ↔ I.guard.Realize p ∧
      ∃ hq : ∀ i, q i ∈ I.domain p, J.guard.Realize (fun i => π ⟨q i, hq i⟩) := by sorry

/-- Each inner coordinate is the image of its specified legal block. -/
def Projects (w : Fin (e * d) → M) (z : Fin e → N) : Prop :=
  ∀ i, ∃ h : block w i ∈ I.domain p, π ⟨block w i, h⟩ = z i

theorem comp_presents (h : I.Presents p π) (q : Fin l → I.domain p)
    {P : Type*} [H.Structure P] (ρ : J.domain (π ∘ q) → P)
    (hρ : J.Presents (π ∘ q) ρ) :
    let r := pack p fun i => (q i).val
    (∀ w, w ∈ (I.comp J).domain r ↔ ∃ z : J.domain (π ∘ q), I.Projects p π w z.val) ∧
    ∃ τ : (I.comp J).domain r → P, (I.comp J).Presents r τ ∧
      ∀ w z, I.Projects p π w.val z.val → τ w = ρ z := by sorry

end Composition

theorem comp_works (h : I.Works U V) (h' : J.Works V W) :
    (I.comp J).Works U W := by sorry

theorem comp_direct (h : I.Works U V) (hi : I.Direct U) (hj : J.Direct V) :
    (I.comp J).Direct U := by sorry

end Code

/-! ## Existence and mutual interpretability -/

/-- Data accessible to clients before passing to an existence statement. -/
structure Witness (U : L.Theory) (V : K.Theory) (k : ℕ) where
  dim : ℕ
  code : Code L K dim k
  works : code.Works U V

def Interprets (U : L.Theory) (V : K.Theory) : Prop := Nonempty (Witness U V 0)

def InterpretsWithParams (U : L.Theory) (V : K.Theory) : Prop := ∃ k, Nonempty (Witness U V k)

def MutuallyInterpretable (U : L.Theory) (V : K.Theory) : Prop :=
  Interprets U V ∧ Interprets V U

variable {U : L.Theory} {V : K.Theory} {W : H.Theory}

theorem Interprets.refl (U : L.Theory) : Interprets U U := by sorry

theorem Interprets.trans (h : Interprets U V) (g : Interprets V W) : Interprets U W := by sorry

theorem InterpretsWithParams.trans (h : InterpretsWithParams U V)
    (g : InterpretsWithParams V W) : InterpretsWithParams U W := by sorry

/-- Corollary of `Interprets.trans` applied in the two opposite directions. -/
theorem MutuallyInterpretable.trans (h : MutuallyInterpretable U V)
    (g : MutuallyInterpretable V W) : MutuallyInterpretable U W := by sorry

/-! ## Uniformity and compactness -/

theorem Code.works_iff_of_complete (I : Code L K d k) (hU : U.IsComplete)
    (A : Type w) [L.Structure A] [Nonempty A] [A ⊨ U] :
    I.Works U V ↔ (∃ p : Fin k → A, I.guard.Realize p) ∧
      ∀ p : Fin k → A, I.guard.Realize p → I.Gives p V := by sorry

theorem Code.exists_success [Finite K.Symbols] (I : Code L K d k) (hV : V.Finite) :
    ∃ χ : L.Formula (Fin k), ∀ (A : Type w) [L.Structure A] [Nonempty A] (p : Fin k → A),
      χ.Realize p ↔ I.guard.Realize p ∧ I.Gives p V := by sorry

theorem Code.finite_support [Finite K.Symbols] (I : Code L K d k) (hV : V.Finite)
    (h : I.Works U V) :
    ∃ Δ : Finset L.Sentence, (Δ : L.Theory) ⊆ U ∧ I.Works (Δ : L.Theory) V := by sorry

theorem finite_cover {ι : Type*} (U : L.Theory) (σ : ι → L.Sentence)
    (h : ∀ A : Theory.ModelType.{u, v, max u v} U, ∃ i, A ⊨ σ i) :
    ∃ s : Finset ι, ∀ A : Theory.ModelType.{u, v, max u v} U, ∃ i ∈ s, A ⊨ σ i := by sorry

/-- A finite family of interpretations over covering sentential cases. -/
theorem merge_cases {ι : Type*} [Finite ι] (s : ι → L.Sentence) (D P : ℕ) (hD : 0 < D)
    (ds ks : ι → ℕ) (C : ∀ i, Code L K (ds i) (ks i))
    (hd : ∀ i, ds i ≤ D) (hk : ∀ i, ks i ≤ P)
    (cover : ∀ A : Theory.ModelType.{u, v, max u v} U, ∃ i, A ⊨ s i)
    (branch : ∀ i, (C i).Works (insert (s i) U) V) :
    ∃ I : Code L K D P, I.Works U V := by sorry

/-- Dimensions may vary on the right. The resulting witness on the left has exactly `k` slots. -/
theorem uniform_fixed [Finite K.Symbols] (k : ℕ) (hV : V.Finite) :
    Nonempty (Witness U V k) ↔ ∀ A : Theory.ModelType.{u, v, max u v} U,
      ∃ (d : ℕ) (I : Code L K d k) (p : Fin k → A), I.guard.Realize p ∧ I.Gives p V := by
  sorry

theorem uniform_withParams [Finite K.Symbols] (hV : V.Finite) :
    InterpretsWithParams U V ↔ ∀ A : Theory.ModelType.{u, v, max u v} U,
      ∃ (k d : ℕ) (I : Code L K d k) (p : Fin k → A), I.guard.Realize p ∧ I.Gives p V := by
  sorry

/-! ## Local interpretability in the full target language -/

def LocallyInterprets (U : L.Theory) (V : K.Theory) : Prop :=
  ∀ Γ : Finset K.Sentence, (Γ : K.Theory) ⊆ V → Interprets U (Γ : K.Theory)

theorem locallyInterprets_iff_single :
    LocallyInterprets U V ↔ ∀ σ : K.Sentence, V ⊨ᵇ σ → Interprets U ({σ} : K.Theory) := by
  sorry

theorem locallyInterprets_iff_of_finite_basis {Γ : K.Theory} (hΓ : Γ.Finite)
    (he : ∀ σ : K.Sentence, (V ⊨ᵇ σ) ↔ (Γ ⊨ᵇ σ)) :
    LocallyInterprets U V ↔ Interprets U V := by sorry

theorem LocallyInterprets.trans [Finite H.Symbols] (h : LocallyInterprets U V)
    (g : LocallyInterprets V W) : LocallyInterprets U W := by sorry

theorem LocallyInterprets.satisfiable (h : LocallyInterprets U V) (hU : U.IsSatisfiable) :
    V.IsSatisfiable := by sorry

/-- A finite host cannot yield an infinite target even with parameters. -/
theorem no_infinite_target (A : Type w) [L.Structure A] [Nonempty A] [Finite A] [A ⊨ U] :
    ¬ InterpretsWithParams U K.infiniteTheory := by sorry

theorem mutual_not_direct :
    let T : Language.empty.Theory := {Sentence.cardGe Language.empty 2}
    let S : Language.empty.Theory := {Sentence.cardGe Language.empty 4}
    MutuallyInterpretable T S ∧
      ¬ ∃ (k d : ℕ) (I : Code Language.empty Language.empty d k), I.Works T S ∧ I.Direct T := by
  sorry

theorem local_not_global :
    let T : Language.empty.Theory := {Sentence.cardGe Language.empty 2}
    LocallyInterprets T Language.empty.infiniteTheory ∧
    ¬ InterpretsWithParams T Language.empty.infiniteTheory := by sorry

/-! ## Uniform comparison graphs -/

/-- One parameter-free graph, evaluated on representatives in every host model.
The parameter counts are propositionally zero since composition produces `0 + 0 * d`.
As for `Code.Works`, use the host language's standard test universe. -/
structure UniformIso (U : L.Theory) (V : K.Theory)
    (I : Code L K d k) (J : Code L K e l) where
  left_zero : k = 0
  right_zero : l = 0
  left_works : I.Works U V
  right_works : J.Works U V
  graph : L.Formula (Fin d ⊕ Fin e)
  represents :
    ∀ (A : Theory.ModelType.{u, v, max u v} U) (p : Fin k → A) (q : Fin l → A)
      (B C : Theory.ModelType.{u', v', max u v} V)
      (π : I.domain p → B) (ρ : J.domain q → C),
      I.Presents p π → J.Presents q ρ →
      ∃ f : B ≃[K] C, ∀ x y, graph.Realize (Sum.elim x.val y.val) ↔ f (π x) = ρ y

theorem UniformIso.on_model {I : Code L K d k} {J : Code L K e l}
    (h : UniformIso U V I J) (A : Type w) [L.Structure A] [Nonempty A] [A ⊨ U]
    (p : Fin k → A) (q : Fin l → A) {B : Type*} {C : Type*} [K.Structure B] [K.Structure C]
    {π : I.domain p → B} {ρ : J.domain q → C} (hπ : I.Presents p π) (hρ : J.Presents q ρ) :
    ∃ f : B ≃[K] C, ∀ x y, h.graph.Realize (Sum.elim x.val y.val) ↔ f (π x) = ρ y := by sorry

/-! ## Composition of comparisons -/

theorem UniformIso.refl (I : Code L K d 0) (h : I.Works U V) :
    Nonempty (UniformIso U V I I) := by sorry

theorem UniformIso.symm {I : Code L K d k} {J : Code L K e l}
    (h : UniformIso U V I J) : Nonempty (UniformIso U V J I) := by sorry

/-- Compose graphs by quantifying a representative in the intermediate domain. -/
def isoComposite {m : ℕ} (J : Code L K e 0)
    (F : L.Formula (Fin d ⊕ Fin e)) (G : L.Formula (Fin e ⊕ Fin m)) :
    L.Formula (Fin d ⊕ Fin m) :=
  Formula.iExs (Fin e)
    (J.dom.relabel (fill Fin.elim0 fun _ => Sum.inr) ⊓
      F.relabel (Sum.elim (Sum.inl ∘ Sum.inl) Sum.inr) ⊓
      G.relabel (Sum.elim Sum.inr (Sum.inl ∘ Sum.inr)))

theorem isoComposite_iff {m : ℕ} [L.Structure M] (J : Code L K e 0)
    (F : L.Formula (Fin d ⊕ Fin e)) (G : L.Formula (Fin e ⊕ Fin m))
    (x : Fin d → M) (z : Fin m → M) :
    (isoComposite J F G).Realize (Sum.elim x z) ↔
      ∃ y : J.domain (Fin.elim0 : Fin 0 → M),
        F.Realize (Sum.elim x y.val) ∧ G.Realize (Sum.elim y.val z) := by sorry

theorem UniformIso.trans {m n : ℕ} {I : Code L K d k} {J : Code L K e l}
    {R : Code L K m n} (f : UniformIso U V I J) (g : UniformIso U V J R) :
    Nonempty (UniformIso U V I R) := by sorry

theorem UniformIso.comp {m n z t : ℕ} {I : Code L K d k} {J : Code L K e l}
    {S : Code K H m z} {R : Code K H n t}
    (f : UniformIso U V I J) (g : UniformIso V W S R) :
    Nonempty (UniformIso U W (I.comp S) (J.comp R)) := by sorry

/-! ## Recovery and reflection of consequence -/

theorem UniformIso.to_identity {I : Code L L d k} (h : UniformIso U U I (Code.identity L))
    (A : Type w) [L.Structure A] [Nonempty A] [A ⊨ U] (p : Fin k → A) :
    ∃ π : I.domain p → A, I.Presents p π ∧ ∀ x a,
      h.graph.Realize (Sum.elim x.val (fun _ => a)) ↔ π x = a := by sorry

theorem Witness.entails_iff_of_recovery (I : Witness U V 0) (J : Witness V U 0)
    (h : UniformIso V V (J.code.comp I.code) (Code.identity K)) (σ : K.Sentence) :
    (V ⊨ᵇ σ) ↔ (U ⊨ᵇ I.code.conclusion σ) := by sorry

theorem mutual_nonfaithful :
    let T : ℕ → Language.empty.Theory := fun n => {Sentence.cardGe Language.empty n}
    let I := Code.identity Language.empty
    let σ := Sentence.cardGe Language.empty 4
    MutuallyInterpretable (T 4) (T 2) ∧ I.Works (T 4) (T 2) ∧
      (T 4 ⊨ᵇ I.conclusion σ) ∧ ¬ (T 2 ⊨ᵇ σ) := by sorry

/-! ## Bi-interpretability of theories -/

/-- The host of `I` is U. Its translation sends sentences of V to sentences of U. -/
structure BiWitness (U : L.Theory) (V : K.Theory) where
  forth : Witness U V 0
  back : Witness V U 0
  host : UniformIso U U (forth.code.comp back.code) (Code.identity L)
  target : UniformIso V V (back.code.comp forth.code) (Code.identity K)

def BiInterpretable (U : L.Theory) (V : K.Theory) : Prop := Nonempty (BiWitness U V)

def BiWitness.symm (h : BiWitness U V) : BiWitness V U :=
  ⟨h.back, h.forth, h.target, h.host⟩

/-- Corollary of `Witness.entails_iff_of_recovery` using the target-side comparison. -/
theorem BiWitness.entails_iff (b : BiWitness U V) (σ : K.Sentence) :
    (V ⊨ᵇ σ) ↔ (U ⊨ᵇ b.forth.code.conclusion σ) := by sorry

/-- Corollary obtained by retaining the two witnesses and forgetting the recovery graphs. -/
theorem BiInterpretable.mutual (h : BiInterpretable U V) : MutuallyInterpretable U V := by sorry

theorem BiInterpretable.refl (U : L.Theory) : BiInterpretable U U := by sorry

/-- Corollary of exchanging the two directions with `BiWitness.symm`. -/
theorem BiInterpretable.symm (h : BiInterpretable U V) : BiInterpretable V U := by sorry

theorem BiInterpretable.trans (h : BiInterpretable U V) (g : BiInterpretable V W) :
    BiInterpretable U W := by sorry

/-! ## Automorphisms and separation -/

/-- The action on representatives uses all coordinates and no parameter choices. -/
def Code.act (I : Code L K d 0) [L.Structure M] (p : Fin 0 → M)
    (s : M ≃[L] M) (x : I.domain p) : I.domain p :=
  ⟨s ∘ x.val, by
    have hh : fill p (fun _ : Unit => s ∘ x.val) = s ∘ fill p (fun _ : Unit => x.val) := by
      funext i
      rcases i with i | ⟨_, j⟩
      · exact Fin.elim0 i
      · rfl
    change I.dom.Realize _
    rw [hh]
    exact (StrongHomClass.realize_formula s I.dom).mpr x.property⟩

theorem Code.act_kernel (I : Code L K d 0) [L.Structure M] (p : Fin 0 → M)
    (s : M ≃[L] M) (x y : I.domain p) :
    I.kernel p (I.act p s x) (I.act p s y) ↔ I.kernel p x y := by sorry

theorem Witness.detects_aut (I : Witness U V 0) (J : Witness V U 0)
    (h : UniformIso U U (I.code.comp J.code) (Code.identity L))
    (A : Theory.ModelType.{u, v, max u v} U) (B : Theory.ModelType.{u', v', max u v} V)
    (p : Fin 0 → A) (π : I.code.domain p → B) (hπ : I.code.Presents p π)
    (s t : A ≃[L] A) (he : ∀ x, π (I.code.act p s x) = π (I.code.act p t x)) : s = t := by sorry

theorem mutual_not_bi :
    let T : Language.empty.Theory := {Sentence.cardGe Language.empty 2}
    let S : Language.empty.Theory := {Sentence.cardGe Language.empty 4}
    MutuallyInterpretable T S ∧ ¬ BiInterpretable T S := by sorry

end TauCetiRoadmap.FirstOrderInterpretability
