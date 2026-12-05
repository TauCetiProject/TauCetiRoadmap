import Mathlib

/-!
# Varieties of algebras and Mal'cev conditions: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
results against the pinned Mathlib, with the few definitions they need, every theorem with `sorry`
and every definition with a real body. Every headline theorem of the README is statable
at the pins and is stated here.

A signature is a first-order language `L : FirstOrder.Language.{u, v}`; its relation symbols
are ignored by identities and congruences, and the theorems that need their absence assume
`L.IsAlgebraic`. An algebra is a nonempty `L`-structure with carrier in `Type u`, bundled as a
model of the empty theory. Identities are pairs of terms in the variables `ℕ`. Congruences are
equivalence relations compatible with every function symbol, ordered, met and joined in the
lattice `Setoid A` of all equivalence relations.
-/

open FirstOrder FirstOrder.Language Structure

namespace TauCetiRoadmap.VarietiesOfAlgebrasAndMalcevConditions

universe u v

variable {L : FirstOrder.Language.{u, v}}

/-! ## Conventions -/

/-- Conventions. An algebra: a nonempty `L`-structure with carrier in `Type u`. -/
abbrev Alg (L : FirstOrder.Language.{u, v}) : Type (max (u + 1) v) :=
  (∅ : L.Theory).ModelType.{u, v, u}

/-- Conventions. The direct product of a family of `L`-structures: function symbols act
coordinatewise, and a relation holds of a tuple when it holds in every coordinate. -/
instance piStructure {ι : Type*} (M : ι → Type*) [∀ i, L.Structure (M i)] :
    L.Structure (∀ i, M i) where
  funMap f x i := funMap f fun j => x j i
  RelMap r x := ∀ i, RelMap r fun j => x j i

/-- Conventions. An identity is a pair of terms in the variables `ℕ`. -/
abbrev Identity (L : FirstOrder.Language.{u, v}) : Type u :=
  L.Term ℕ × L.Term ℕ

/-- Conventions. `H K`: the homomorphic images of members of `K`. -/
def homImages (K : Set (Alg L)) : Set (Alg L) :=
  {B | ∃ A ∈ K, ∃ f : A →[L] B, Function.Surjective f}

/-- Conventions. `S K`: the algebras that embed in a member of `K`. -/
def subalgebras (K : Set (Alg L)) : Set (Alg L) :=
  {B | ∃ A ∈ K, Nonempty (B ↪[L] A)}

/-- Conventions. `P K`: the algebras isomorphic to the direct product of a family of members of
`K` indexed by a type in `Type u` (the empty family included). -/
def products (K : Set (Alg L)) : Set (Alg L) :=
  {B | ∃ (ι : Type u) (A : ι → Alg L), (∀ i, A i ∈ K) ∧ Nonempty (B ≃[L] ∀ i, A i)}

/-- Conventions. The equational class `Mod E` of a set of identities. -/
def equationalClass (E : Set (Identity L)) : Set (Alg L) :=
  {A | ∀ e ∈ E, ∀ v : ℕ → A, e.1.realize v = e.2.realize v}

/-- Conventions. The identities `Id K` true in every member of a class `K`. -/
def identitiesOf (K : Set (Alg L)) : Set (Identity L) :=
  {e | ∀ A ∈ K, ∀ v : ℕ → A, e.1.realize v = e.2.realize v}

/-- Conventions. A congruence: an equivalence relation compatible with every function symbol. -/
def IsCongruence (L : FirstOrder.Language.{u, v}) {A : Type*} [L.Structure A] (s : Setoid A) :
    Prop :=
  ∀ {n} (f : L.Functions n) (x y : Fin n → A), (∀ i, s (x i) (y i)) → s (funMap f x) (funMap f y)

/-- Conventions. Any two congruences of `A` permute under relational composition. -/
def IsCongPermutable (L : FirstOrder.Language.{u, v}) (A : Type*) [L.Structure A] : Prop :=
  ∀ s t : Setoid A, IsCongruence L s → IsCongruence L t → Relation.Comp s t = Relation.Comp t s

/-- Conventions. The congruences of `A` satisfy the modular law. -/
def IsCongModular (L : FirstOrder.Language.{u, v}) (A : Type*) [L.Structure A] : Prop :=
  ∀ s t w : Setoid A, IsCongruence L s → IsCongruence L t → IsCongruence L w →
    s ≤ w → (s ⊔ t) ⊓ w = s ⊔ (t ⊓ w)

/-- Conventions. The congruences of `A` satisfy the distributive law. -/
def IsCongDistributive (L : FirstOrder.Language.{u, v}) (A : Type*) [L.Structure A] : Prop :=
  ∀ s t w : Setoid A, IsCongruence L s → IsCongruence L t → IsCongruence L w →
    s ⊓ (t ⊔ w) = (s ⊓ t) ⊔ (s ⊓ w)

/-- Conventions. Subdirect irreducibility: some pair of distinct elements is identified by
every congruence other than equality (so a subdirectly irreducible algebra is nontrivial). -/
def IsSubdirectlyIrreducible (L : FirstOrder.Language.{u, v}) (A : Type*) [L.Structure A] : Prop :=
  ∃ a b : A, a ≠ b ∧ ∀ s : Setoid A, IsCongruence L s → s ≠ ⊥ → s a b

/-! ## Layer 1: class operators -/

/-- 1.1. An equational class is closed under homomorphic images, subalgebras and products. -/
theorem equationalClass_closed (E : Set (Identity L)) :
    homImages (equationalClass E) ⊆ equationalClass E ∧
      subalgebras (equationalClass E) ⊆ equationalClass E ∧
      products (equationalClass E) ⊆ equationalClass E := by
  sorry

/-- 1.2. The operator inequalities `SH ≤ HS`, `PS ≤ SP` and `PH ≤ HP`. -/
theorem operator_inequalities (K : Set (Alg L)) :
    subalgebras (homImages K) ⊆ homImages (subalgebras K) ∧
      products (subalgebras K) ⊆ subalgebras (products K) ∧
      products (homImages K) ⊆ homImages (products K) := by
  sorry

/-- 1.3. Tarski: `HSP K` contains `K`, is closed under `H`, `S` and `P`, and lies in every class
containing `K` closed under the three operators. -/
theorem hsp_least_closed (K : Set (Alg L)) :
    K ⊆ homImages (subalgebras (products K)) ∧
      homImages (homImages (subalgebras (products K))) ⊆ homImages (subalgebras (products K)) ∧
      subalgebras (homImages (subalgebras (products K))) ⊆
        homImages (subalgebras (products K)) ∧
      products (homImages (subalgebras (products K))) ⊆ homImages (subalgebras (products K)) ∧
      ∀ K' : Set (Alg L), K ⊆ K' → homImages K' ⊆ K' → subalgebras K' ⊆ K' →
        products K' ⊆ K' → homImages (subalgebras (products K)) ⊆ K' := by
  sorry

/-! ## Layer 2: free algebras and Birkhoff's theorem -/

/-- 2.1. Birkhoff: the `K`-free algebra over `X` lies in `SP K`, is generated by the image of
`X`, and every map from `X` to a member of `K` extends uniquely to a homomorphism. -/
theorem exists_free_algebra [L.IsAlgebraic] (K : Set (Alg L)) (X : Type u)
    [Nonempty (L.Term X)] :
    ∃ (F : Alg L) (η : X → F), F ∈ subalgebras (products K) ∧
      Substructure.closure L (Set.range η) = ⊤ ∧
      ∀ A ∈ K, ∀ g : X → A, ∃! h : F →[L] A, h ∘ η = g := by
  sorry

/-- 2.2. A finite set of finite algebras generates a locally finite variety. -/
theorem locallyFinite_hsp (K : Set (Alg L)) (hK : K.Finite) (hfin : ∀ A ∈ K, Finite A) :
    ∀ B ∈ homImages (subalgebras (products K)), ∀ s : Set B, s.Finite →
      (Substructure.closure L s : Set B).Finite := by
  sorry

/-- 2.3. Birkhoff's HSP theorem: the models of the identities of `K` are `HSP K`; a class is
equational exactly when it is closed under `H`, `S` and `P`. -/
theorem birkhoff_hsp [L.IsAlgebraic] (K : Set (Alg L)) :
    equationalClass (identitiesOf K) = homImages (subalgebras (products K)) ∧
      ((∃ E : Set (Identity L), K = equationalClass E) ↔
        homImages K ⊆ K ∧ subalgebras K ⊆ K ∧ products K ⊆ K) := by
  sorry

/-! ## Layer 3: congruences and Mal'cev conditions -/

/-- 3.1. Birkhoff: an algebra with permuting congruences has a modular congruence lattice. -/
theorem isCongModular_of_isCongPermutable (A : Type*) [L.Structure A]
    (h : IsCongPermutable L A) : IsCongModular L A := by
  sorry

/-- 3.2. Birkhoff's subdirect representation: every algebra is a subdirect product of
subdirectly irreducible algebras. -/
theorem exists_subdirect_representation [L.IsAlgebraic] (A : Alg L) :
    ∃ (ι : Type u) (B : ι → Alg L) (e : A ↪[L] ∀ i, B i),
      (∀ i, IsSubdirectlyIrreducible L (B i)) ∧ ∀ i, Function.Surjective fun a : A => e a i := by
  sorry

/-- 3.3. Mal'cev: an equational class is congruence-permutable exactly when it has a term
`p(x, y, z)` with `p(x, x, y) = y` and `p(x, y, y) = x`. -/
theorem malcev (E : Set (Identity L)) :
    (∀ A ∈ equationalClass E, IsCongPermutable L A) ↔
      ∃ p : L.Term (Fin 3), ∀ A ∈ equationalClass E, ∀ a b : A,
        p.realize ![a, a, b] = b ∧ p.realize ![a, b, b] = a := by
  sorry

/-- 3.4. Jónsson: an equational class is congruence-distributive exactly when it has Jónsson
terms `p₀, …, pₙ`. -/
theorem jonsson (E : Set (Identity L)) :
    (∀ A ∈ equationalClass E, IsCongDistributive L A) ↔
      ∃ (n : ℕ) (p : Fin (n + 1) → L.Term (Fin 3)), ∀ A ∈ equationalClass E, ∀ a b c : A,
        (∀ i, (p i).realize ![a, b, a] = a) ∧
        (p 0).realize ![a, b, c] = a ∧ (p (Fin.last n)).realize ![a, b, c] = c ∧
        ∀ i : Fin n,
          (Even (i : ℕ) → (p i.castSucc).realize ![a, a, b] = (p i.succ).realize ![a, a, b]) ∧
          (Odd (i : ℕ) → (p i.castSucc).realize ![a, b, b] = (p i.succ).realize ![a, b, b]) := by
  sorry

/-- 3.5. Pixley: an equational class is congruence-permutable and congruence-distributive
exactly when it has a term `m(x, y, z)` with `m(x, y, x) = m(x, y, y) = m(y, y, x) = x`. -/
theorem pixley (E : Set (Identity L)) :
    (∀ A ∈ equationalClass E, IsCongPermutable L A ∧ IsCongDistributive L A) ↔
      ∃ m : L.Term (Fin 3), ∀ A ∈ equationalClass E, ∀ a b : A,
        m.realize ![a, b, a] = a ∧ m.realize ![a, b, b] = a ∧ m.realize ![b, b, a] = a := by
  sorry

end TauCetiRoadmap.VarietiesOfAlgebrasAndMalcevConditions
