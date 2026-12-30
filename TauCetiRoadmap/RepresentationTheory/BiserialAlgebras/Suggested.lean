module

import Mathlib
import TauCeti.Algebra.Category.FGModuleCat.Basic
import TauCeti.Algebra.Category.ModuleCat.RepresentationFinite
import TauCeti.CategoryTheory.AlmostSplit.Sequence
import TauCeti.CategoryTheory.Preadditive.Radical.IrreducibleMorphismQuiver.Valued
import TauCeti.RepresentationTheory.Quiver.AdmissibleIdeal.Basic
import TauCeti.RingTheory.Semisimple.BasicAlgebra
import TauCeti.RingTheory.SimpleModule.Socle

/-!
# Serial and biserial algebras: target signatures

The definitive roadmap is `README.md`. This file is not exhaustive. Its definitions have
mathematical content; `sorry` marks theorem targets, not implemented proofs.

The prototypes cover the intrinsic serial-ring theorem and representation-finiteness (Layer 1),
elementary admissible presentations (Layer 0), the Nakayama quiver criterion (Layer 1), the
special-biserial and gentle conditions (Layer 2), the bisected-presentation characterization
(Layer 5), and special-biserial tameness (Layer 6). The matrix formulation of
tameness in Layer 0 is an explicit carrier for the usual bimodule-family definition; its
comparison with the module-category formulation is part of that layer.

In §1.2, `LinearKupisch m` has m + 1 entries in source-to-sink order. The
prototype states the boundary bijection with Mathlib's Dyck words at the pin.
Its prefix counts specify the area sequence used by `TauCeti.DyckArea`.

In §1.4, `serialMesh` gives both maps in finitely generated modules. The six criteria
and the elementary comparison use the endpoints of actual almost-split sequences.
The valuation matrix uses the two residue division rings. The ℤ-linear structure
only supplies the additive morphism groups, with no finiteness assumption over ℤ.

In Layer 4.4, `TreeOverlap.componentCoordinates` isolates propagation along matched arrows.
The full Hom comparison requires the tree push-down, component projections and the comparison
of the arrow equations with the submodule below. Layers 4.5–4.12 also require the word-indexed
cover matrices, kernel words, parameter functors, exceptional branch maps, and the extension
and overlap bases. Use `CategoryTheory.ShortComplex.IsAlmostSplit` for the resulting sequences
and `TauCeti.irreducibleMorphismSpace` for the mesh calculation.

The following headline constructions are targets of the README and are not present at the pins:
signed words with their reversal/rotation equivalences and string/band bimodules (Layers 3–4),
admissible overlap triples and the linear equivalence describing string/band Hom spaces
(Layer 4.2),
the word-indexed filtration and reconstruction functors (Layer 3), Brauer half-edge data with
successor-cycle relations and the reconstruction from a symmetric special-biserial algebra
(Layer 7), the maximal-path graph and admissible-cut maps (Layer 8), the four clannish word
types and their parameter rings (Layer 9), the Brauer tree construction for cyclic-defect blocks
and the explicit dihedral-type bound-quiver algebra presentations (Layer 10),
and graded homotopy words with their projective complexes and rational families
(Layer 11). Consequently their classification bijections are specified in the README, rather
than encoded by uninterpreted predicates here. General homotopy categories and complexes are
already available; the missing derived carriers are the specialized combinatorial constructions.

The dihedral group-algebra presentation in Layer 10 is left in the README as a worked example.
Its carriers `DihedralGroup`, `MonoidAlgebra`, `FreeAlgebra` and `RingQuot` are available in the
pinned Mathlib.

`IsElementary` is deliberately stronger than `TauCeti.IsBasic` over a nonclosed field.
All ordinary modules are left modules. Right-module conditions use the opposite ring.
-/

namespace TauCetiRoadmap.RepresentationTheory.BiserialAlgebras

open CategoryTheory
open TauCeti.PathAlgebra

universe u

/-! ## Layers 0–1: elementary algebras and Artinian serial rings -/

/-- A module is uniserial when its submodule lattice is totally ordered. Zero is allowed. -/
def IsUniserial (R M : Type u) [Ring R] [AddCommGroup M] [Module R M] : Prop :=
  ∀ U V : Submodule R M, U ≤ V ∨ V ≤ U

-- Sanity check: a submodule of a uniserial module is uniserial.
example {R M : Type u} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsUniserial R M) (U : Submodule R M) : IsUniserial R U := by
  intro V W
  simpa only [Submodule.map_le_map_iff_of_injective U.subtype_injective] using
    hM (V.map U.subtype) (W.map U.subtype)

/-- Every finitely generated indecomposable projective left module is uniserial. -/
def IsLeftSerial (R : Type u) [Ring R] : Prop :=
  ∀ P : ModuleCat.{u} R, Module.Finite R P → Module.Projective R P →
    Indecomposable P → IsUniserial R P

/-- The two-sided serial condition; the Artinian hypothesis belongs to the theorems. -/
def IsNakayama (R : Type u) [Ring R] : Prop :=
  IsLeftSerial R ∧ IsLeftSerial Rᵐᵒᵖ

/-- Radical powers of a module, using the native module Jacobson radical. -/
noncomputable def radicalPower (R M : Type u) [Ring R] [AddCommGroup M] [Module R M] :
    ℕ → Submodule R M
  | 0 => ⊤
  | n + 1 => (Module.jacobson R (radicalPower R M n)).map
      (radicalPower R M n).subtype

/-- Nakayama's classification over an Artinian serial ring: each finite indecomposable
is a radical quotient of an indecomposable projective. -/
theorem exists_projective_radical_quotient (R : Type u) [Ring R]
    [IsArtinianRing R] [IsArtinianRing Rᵐᵒᵖ] (hR : IsNakayama R)
    (M : ModuleCat.{u} R) [Module.Finite R M] (hM : Indecomposable M) :
    ∃ (P : ModuleCat.{u} R) (n : ℕ), Module.Finite R P ∧ Module.Projective R P ∧
      Indecomposable P ∧ 0 < n ∧ (n : ℕ∞) ≤ Module.length R P ∧
      Nonempty (M ≅ ModuleCat.of R (P ⧸ radicalPower R P n)) := sorry

/-- Artinian serial rings are representation-finite, in the existing Tau Ceti sense. -/
theorem isRepresentationFinite_of_isNakayama (R : Type u) [Ring R]
    [IsArtinianRing R] [IsArtinianRing Rᵐᵒᵖ] (hR : IsNakayama R) :
    TauCeti.IsRepresentationFinite.{u} R := sorry

/-- Eisenbud–Griffith's stronger form: every module over an Artinian serial ring
is an internal direct sum of finitely generated uniserial submodules. -/
theorem exists_uniserial_internalSum (R : Type u) [Ring R]
    [IsArtinianRing R] [IsArtinianRing Rᵐᵒᵖ] (hR : IsNakayama R)
    (M : ModuleCat.{u} R) :
    ∃ (ι : Type u) (_ : DecidableEq ι) (S : ι → Submodule R M),
      (∀ i, Module.Finite R (S i) ∧ IsUniserial R (S i)) ∧ DirectSum.IsInternal S := sorry

/-- Elementary means that the semisimple quotient is a finite product of the base field. -/
def IsElementary (k A : Type u) [Field k] [Ring A] [Algebra k A] : Prop :=
  ∃ n : ℕ, Nonempty ((A ⧸ Ring.jacobson A) ≃ₐ[k] (Fin n → k))

/-- Elementary finite-dimensional algebras have admissible presentations over any field.
This removes algebraic closure from the existing basic-algebra presentation theorem by
supplying the split semisimple quotient directly. -/
theorem exists_elementary_presentation (k A : Type u) [Field k] [Ring A]
    [Algebra k A] [FiniteDimensional k A] (hA : IsElementary k A) :
    ∃ (Q : Type u) (_ : Quiver Q) (_ : Fintype Q)
      (_ : ∀ i j : Q, Fintype (i ⟶ j)) (f : TauCeti.pathAlgebra k Q →ₐ[k] A),
      Function.Surjective f ∧ TauCeti.IsAdmissibleIdeal (RingHom.ker f) := sorry

/-! ## §1.2: linear Kupisch series and Dyck words -/

/-- Projective lengths along the connected line with m arrows, including the sink. -/
abbrev LinearKupisch (m : ℕ) :=
  {c : Fin (m + 1) → ℕ // c (Fin.last m) = 1 ∧
    ∀ i : Fin m, 2 ≤ c i.castSucc ∧ c i.castSucc ≤ m + 1 - i.val ∧
      c i.castSucc ≤ c i.succ + 1}

/-- Read U as north and D as east. Before north step j (numbered from zero),
the height above the diagonal is the corresponding projective length minus two. -/
theorem exists_linearKupisch_equiv_dyckWord (m : ℕ) :
    ∃ e : LinearKupisch m ≃ {p : DyckWord // p.semilength = m},
      ∀ (c : LinearKupisch m) (j : Fin m), ∃ l r : List DyckStep,
        (e c).val.toList = l ++ DyckStep.U :: r ∧ l.count DyckStep.U = j.val ∧
          l.count DyckStep.D + c.val j.rev.castSucc = j.val + 2 := sorry

/-- Count the series by the number of arrows, including the empty word for one vertex. -/
theorem card_linearKupisch (m : ℕ) :
    Nat.card (LinearKupisch m) = catalan m := by
  obtain ⟨e, _⟩ := exists_linearKupisch_equiv_dyckWord m
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, DyckWord.card_dyckWord_semilength_eq_catalan]

/-! ## §1.4: almost-split sequences over Artinian serial rings -/

section SerialMeshes

/-- The radical inclusion and socle quotient square, with a minus sign on the
second component of the row. The shorter summand is the image of the radical. -/
noncomputable def serialMesh {R : Type u} [Ring R] (U : FGModuleCat.{u} R)
    [Module.Finite R (Module.jacobson R U)] : ShortComplex (FGModuleCat.{u} R) :=
  let i := (Module.jacobson R U).subtype
  let q := (TauCeti.socle R U).mkQ
  let p := q.comp i
  ShortComplex.mk (FGModuleCat.ofHom (i.prod p.rangeRestrict))
    (FGModuleCat.ofHom (q.coprod (-p.range.subtype))) (by
      apply FGModuleCat.hom_ext
      apply LinearMap.ext
      intro x
      exact add_neg_cancel (q (i x)))

/-- The almost-split sequence ending in the quotient of U by its socle. -/
theorem isAlmostSplit_serialMesh {R : Type u} [Ring R] [IsArtinianRing R]
    [IsArtinianRing Rᵐᵒᵖ] (hR : IsNakayama R) (U : FGModuleCat.{u} R)
    (hU : Indecomposable U) (h : 2 ≤ Module.length R U) :
    (serialMesh U).IsAlmostSplit := sorry

/-- Seriality, preservation of simplicity or length in either direction, and
the almost-split property of every nonsplit extension of two simples. -/
theorem isNakayama_tfae (R : Type u) [Ring R] [IsArtinianRing R] [IsArtinianRing Rᵐᵒᵖ] :
    List.TFAE [
      IsNakayama R,
      ∀ X : FGModuleCat.{u} R, IsSimpleModule R X → ¬ Projective X →
        ∃ S : ShortComplex (FGModuleCat.{u} R), S.IsAlmostSplit ∧
          Nonempty (S.X₃ ≅ X) ∧ IsSimpleModule R S.X₁,
      ∀ X : FGModuleCat.{u} R, IsSimpleModule R X → ¬ Injective X →
        ∃ S : ShortComplex (FGModuleCat.{u} R), S.IsAlmostSplit ∧
          Nonempty (S.X₁ ≅ X) ∧ IsSimpleModule R S.X₃,
      ∀ X : FGModuleCat.{u} R, Indecomposable X → ¬ Projective X →
        ∃ S : ShortComplex (FGModuleCat.{u} R), S.IsAlmostSplit ∧
          Nonempty (S.X₃ ≅ X) ∧ Module.length R S.X₁ = Module.length R X,
      ∀ X : FGModuleCat.{u} R, Indecomposable X → ¬ Injective X →
        ∃ S : ShortComplex (FGModuleCat.{u} R), S.IsAlmostSplit ∧
          Nonempty (S.X₁ ≅ X) ∧ Module.length R S.X₃ = Module.length R X,
      ∀ S : ShortComplex (FGModuleCat.{u} R), S.ShortExact → ¬ IsSplitEpi S.g →
        IsSimpleModule R S.X₁ → IsSimpleModule R S.X₃ → S.IsAlmostSplit] := sorry

universe v

open TauCeti.IrreducibleMorphismQuiver in
/-- An elementary Nakayama model over any field, matching lengths, boundary
vertices, the valuation matrix and the graph of the partial translation. -/
theorem exists_elementary_valued_quiver (R : Type u) [Ring R] [IsArtinianRing R]
    [IsArtinianRing Rᵐᵒᵖ] (hR : IsNakayama R) (k : Type v) [Field k] :
    ∃ (A : Type v) (_ : Ring A) (_ : Algebra k A) (_ : FiniteDimensional k A),
      IsElementary k A ∧ IsNakayama A ∧
      ∃ e : TauCeti.IrreducibleMorphismQuiver ℤ (⊤ : ObjectProperty (FGModuleCat.{u} R)) ≃
          TauCeti.IrreducibleMorphismQuiver ℤ (⊤ : ObjectProperty (FGModuleCat.{v} A)),
        (∀ x, Module.length R x.representative = Module.length A (e x).representative ∧
          (Projective x.representative ↔ Projective (e x).representative) ∧
          (Injective x.representative ↔ Injective (e x).representative)) ∧
        (∀ x y, valuationMatrix ℤ ⊤ x y = valuationMatrix ℤ ⊤ (e x) (e y)) ∧
        (∀ x y, (∃ S : ShortComplex (FGModuleCat.{u} R), S.IsAlmostSplit ∧
          Nonempty (S.X₃ ≅ x.representative) ∧ Nonempty (S.X₁ ≅ y.representative)) ↔
          ∃ T : ShortComplex (FGModuleCat.{v} A), T.IsAlmostSplit ∧
            Nonempty (T.X₃ ≅ (e x).representative) ∧ Nonempty (T.X₁ ≅ (e y).representative)) := sorry

end SerialMeshes

/-! ## Layer 2: conditions on an actual bound-quiver presentation -/

section BoundQuiver

variable {k Q : Type u} [Field k] [Quiver Q] [Fintype Q]
  [∀ i j : Q, Fintype (i ⟶ j)]

/-- At most two arrows leave and at most two arrows enter each vertex. -/
def HasTwoBranches (Q : Type u) [Quiver Q] [Fintype Q]
    [∀ i j : Q, Fintype (i ⟶ j)] : Prop :=
  ∀ i : Q, Fintype.card (Σ j : Q, i ⟶ j) ≤ 2 ∧
    Fintype.card (Σ j : Q, j ⟶ i) ≤ 2

/-- At most one predecessor and successor of each arrow survives modulo the ideal. -/
def HasUniqueContinuation (I : Ideal (TauCeti.pathAlgebra k Q)) : Prop :=
  ∀ {i j : Q} (a : i ⟶ j),
    Subsingleton {b : Σ l : Q, j ⟶ l |
      (ofArrow b.2 : TauCeti.pathAlgebra k Q) * ofArrow a ∉ I} ∧
    Subsingleton {b : Σ l : Q, l ⟶ i |
      (ofArrow a : TauCeti.pathAlgebra k Q) * ofArrow b.2 ∉ I}

/-- Special biseriality of a presentation includes admissibility. -/
def IsSpecialBiserialPresentation (I : Ideal (TauCeti.pathAlgebra k Q))
    [I.IsTwoSided] : Prop :=
  TauCeti.IsAdmissibleIdeal I ∧ HasTwoBranches Q ∧ HasUniqueContinuation I

/-- Monomiality as support closure in the native path basis. -/
def IsMonomialIdeal (I : Ideal (TauCeti.pathAlgebra k Q)) : Prop :=
  ∀ x ∈ I, ∀ p : TauCeti.Quiver.TotalPath Q,
    (TauCeti.pathAlgebraBasis k Q).repr x p ≠ 0 →
      (ofPath p : TauCeti.pathAlgebra k Q) ∈ I

/-- A string presentation is a monomial special-biserial presentation. -/
def IsStringPresentation (I : Ideal (TauCeti.pathAlgebra k Q)) [I.IsTwoSided] : Prop :=
  IsSpecialBiserialPresentation I ∧ IsMonomialIdeal I

/-- An ideal is generated, as a two-sided ideal, by its paths of length two. -/
def IsQuadraticMonomial (I : Ideal (TauCeti.pathAlgebra k Q)) : Prop :=
  ∀ x, x ∈ I ↔ x ∈ TwoSidedIdeal.span
    {y | ∃ p : TauCeti.Quiver.TotalPath Q, p.2.2.length = 2 ∧
      y = (ofPath p : TauCeti.pathAlgebra k Q) ∧ y ∈ I}

/-- In a gentle presentation there is also at most one forbidden continuation on each side. -/
def IsGentlePresentation (I : Ideal (TauCeti.pathAlgebra k Q)) [I.IsTwoSided] : Prop :=
  IsSpecialBiserialPresentation I ∧ IsQuadraticMonomial I ∧
    ∀ {i j : Q} (a : i ⟶ j),
      Subsingleton {b : Σ l : Q, j ⟶ l |
        (ofArrow b.2 : TauCeti.pathAlgebra k Q) * ofArrow a ∈ I} ∧
      Subsingleton {b : Σ l : Q, l ⟶ i |
        (ofArrow a : TauCeti.pathAlgebra k Q) * ofArrow b.2 ∈ I}

/-- The Nakayama quiver criterion, without connectedness or algebraic closure. -/
theorem isNakayama_quotient_iff (I : Ideal (TauCeti.pathAlgebra k Q)) [I.IsTwoSided]
    (hI : TauCeti.IsAdmissibleIdeal I) :
    IsNakayama (TauCeti.pathAlgebra k Q ⧸ I) ↔
      ∀ i : Q, Fintype.card (Σ j : Q, i ⟶ j) ≤ 1 ∧
        Fintype.card (Σ j : Q, j ⟶ i) ≤ 1 := sorry

/-- The gentle conditions imply the string conditions. -/
theorem isStringPresentation_of_isGentle (I : Ideal (TauCeti.pathAlgebra k Q))
    [I.IsTwoSided] (hI : IsGentlePresentation I) : IsStringPresentation I := sorry

end BoundQuiver

/-! ## Layer 5: intrinsic biseriality and bisected presentations -/

/-- A module has a biserial radical if that radical is the sum of two uniserial
submodules with intersection zero or simple. The zero submodule is permitted. -/
def HasBiserialRadical (R M : Type u) [Ring R] [AddCommGroup M] [Module R M] : Prop :=
  ∃ U V : Submodule R M, IsUniserial R U ∧ IsUniserial R V ∧
    U ⊔ V = Module.jacobson R M ∧
      (U ⊓ V = ⊥ ∨ IsSimpleModule R ↥(U ⊓ V : Submodule R M))

/-- The left-projective clause of biseriality. -/
def IsLeftBiserial (R : Type u) [Ring R] : Prop :=
  ∀ P : ModuleCat.{u} R, Module.Finite R P → Module.Projective R P →
    Indecomposable P → HasBiserialRadical R P

/-- Biseriality is a condition on indecomposable projectives on both sides. -/
def IsBiserial (R : Type u) [Ring R] : Prop :=
  IsLeftBiserial R ∧ IsLeftBiserial Rᵐᵒᵖ

/-- Two sign functions distinguish arrows with the same source, respectively target. -/
structure Bisection (Q : Type u) [Quiver Q] where
  /-- Source signs. -/
  sourceSign : ∀ {i j : Q}, (i ⟶ j) → Bool
  /-- Target signs. -/
  targetSign : ∀ {i j : Q}, (i ⟶ j) → Bool
  /-- Arrows leaving a fixed vertex have different signs. -/
  source_injective : ∀ i : Q, Function.Injective
    (fun a : Σ j : Q, i ⟶ j => sourceSign a.2)
  /-- Arrows entering a fixed vertex have different signs. -/
  target_injective : ∀ i : Q, Function.Injective
    (fun a : Σ j : Q, j ⟶ i => targetSign a.2)

/-- A bisected presentation has two systems of arrow lifts; it is not one
presentation with all bad products set to zero. -/
structure BisectedPresentation (k A Q : Type u) [Field k] [Ring A] [Algebra k A]
    [Quiver Q] [Fintype Q] extends Bisection Q where
  /-- First system of lifts. -/
  p : TauCeti.pathAlgebra k Q →ₐ[k] A
  /-- Second system of lifts. -/
  q : TauCeti.pathAlgebra k Q →ₐ[k] A
  /-- The first map is onto. -/
  p_surjective : Function.Surjective p
  /-- The second map is onto. -/
  q_surjective : Function.Surjective q
  /-- The first map induces the ordinary quiver. -/
  p_admissible : TauCeti.IsAdmissibleIdeal (RingHom.ker p)
  /-- The second map induces the same ordinary quiver. -/
  q_admissible : TauCeti.IsAdmissibleIdeal (RingHom.ker q)
  /-- The systems share vertex idempotents. -/
  vertices_equal : ∀ i : Q, p (vertexIdempotent k i) = q (vertexIdempotent k i)
  /-- Mixed products vanish on bad length-two paths. -/
  bad_zero : ∀ {i j l : Q} (a : i ⟶ j) (b : j ⟶ l),
    sourceSign b ≠ targetSign a → q (ofArrow b) * p (ofArrow a) = 0

/-- Crawley-Boevey–Vila Freyer: basic biserial algebras are exactly those with
bisected presentations. Algebraic closure is retained for this structural theorem. -/
theorem isBiserial_iff_bisected (k A : Type u) [Field k] [IsAlgClosed k] [Ring A]
    [Algebra k A] [FiniteDimensional k A] (hA : TauCeti.IsBasic A) :
    IsBiserial A ↔ ∃ (Q : Type u) (_ : Quiver Q) (_ : Fintype Q)
      (_ : ∀ i j : Q, Fintype (i ⟶ j)), Nonempty (BisectedPresentation k A Q) := sorry

/-- Every elementary special-biserial presentation gives an intrinsically biserial algebra. -/
theorem isBiserial_of_special (k Q : Type u) [Field k] [Quiver Q] [Fintype Q]
    [∀ i j : Q, Fintype (i ⟶ j)] (I : Ideal (TauCeti.pathAlgebra k Q)) [I.IsTwoSided]
    (hI : IsSpecialBiserialPresentation I) :
    IsBiserial (TauCeti.pathAlgebra k Q ⧸ I) := sorry

/-! ## Layers 0 and 6: genuine one-parameter families -/

section Tameness

variable (k A : Type u) [Field k] [Ring A] [Algebra k A]

/-- A matrix representation is indecomposable exactly when its commutant has no
nontrivial idempotent and its dimension is positive. -/
def MatrixRepresentationIndecomposable {d : ℕ}
    (ρ : A →ₐ[k] Matrix (Fin d) (Fin d) k) : Prop :=
  0 < d ∧ ∀ e : Matrix (Fin d) (Fin d) k,
    e * e = e → (∀ a, e * ρ a = ρ a * e) → e = 0 ∨ e = 1

/-- Change-of-basis equivalence, expressed without choosing an inverse matrix. -/
def MatrixRepresentationIso {d : ℕ}
    (ρ σ : A →ₐ[k] Matrix (Fin d) (Fin d) k) : Prop :=
  ∃ g : (Matrix (Fin d) (Fin d) k)ˣ, ∀ a, ρ a * g = g * σ a

/-- The usual tame condition in a matrix-family carrier. Each dimension admits finitely
many polynomial families and finitely many exceptional isomorphism classes. Empty families
allow representation-finite algebras. The classical theorem assumes an algebraically closed
field, but the quantified predicate itself makes sense over every field. -/
def IsTame : Prop :=
  ∀ d : ℕ, ∃ (r s : ℕ)
    (F : Fin r → A →ₐ[k] Matrix (Fin d) (Fin d) (Polynomial k))
    (E : Fin s → A →ₐ[k] Matrix (Fin d) (Fin d) k),
    ∀ ρ : A →ₐ[k] Matrix (Fin d) (Fin d) k,
      MatrixRepresentationIndecomposable k A ρ →
      (∃ j, MatrixRepresentationIso k A ρ (E j)) ∨
      ∃ i, ∃ (t : k) (g : (Matrix (Fin d) (Fin d) k)ˣ),
        ∀ a, ρ a * g = g * (F i a).map (Polynomial.eval t)

/-- Layer 6.1: construct tame families directly from the string/band classification,
including the finite list of exceptional projective-injectives. -/
theorem isTame_of_special [IsAlgClosed k] (Q : Type u) [Quiver Q] [Fintype Q]
    [∀ i j : Q, Fintype (i ⟶ j)] (I : Ideal (TauCeti.pathAlgebra k Q)) [I.IsTwoSided]
    (hI : IsSpecialBiserialPresentation I) :
    IsTame k (TauCeti.pathAlgebra k Q ⧸ I) := sorry

end Tameness

namespace TreeOverlap

variable {ι : Type u} (s : Setoid ι) (bad : Set ι)

/-- Matched vertex pairs modulo propagation, excluding forced zeros. -/
abbrev Allowed := {c : Quotient s // ∀ i ∈ bad, Quotient.mk s i ≠ c}

/-- Matrices indexed by equal-label pairs, with the arrow equations imposed. -/
noncomputable def compatible (R : Type u) [CommRing R] : Submodule R (ι → R) where
  carrier := {x | (∀ i j, Quotient.mk s i = Quotient.mk s j → x i = x j) ∧ ∀ i ∈ bad, x i = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    exact ⟨fun i j h => congrArg₂ (fun a b : R => a + b) (hx.1 i j h) (hy.1 i j h),
      fun i hi => by simp [hx.2 i hi, hy.2 i hi]⟩
  smul_mem' := by
    intro a x hx
    exact ⟨fun i j h => congrArg (fun b : R => a • b) (hx.1 i j h),
      fun i hi => by simp [hx.2 i hi]⟩

/-- Auxiliary coordinate step for §4.4. Read a class value on any representative.
The tree application separately identifies these classes with overlap components. -/
theorem componentCoordinates (R : Type u) [CommRing R] :
    ∃ e : compatible s bad R ≃ₗ[R] (Allowed s bad → R),
      ∀ (x : compatible s bad R) (c : Allowed s bad) (i : ι),
        Quotient.mk s i = c.val → e x c = x.val i := by
  sorry

end TreeOverlap

end TauCetiRoadmap.RepresentationTheory.BiserialAlgebras
