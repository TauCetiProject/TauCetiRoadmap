module

import Mathlib
import TauCeti.Algebra.Category.FGModuleCat.Basic
import TauCeti.Algebra.Category.ModuleCat.RepresentationFinite
import TauCeti.Algebra.Module.Injective.Envelope.Basic
import TauCeti.Algebra.Module.ProjectiveCover.Basic
import TauCeti.CategoryTheory.AlmostSplit.Sequence
import TauCeti.CategoryTheory.Preadditive.Radical.Basic
import TauCeti.CategoryTheory.Preadditive.Radical.IrreducibleMorphismQuiver.Valued
import TauCeti.RepresentationTheory.Quiver.AdmissibleIdeal.Basic
import TauCeti.RingTheory.GlobalDimension.Semiprimary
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
boundary bijection uses Mathlib's Dyck words. The prefix counts specify the
area sequence of MacdonaldParkingFunctions §1.1.
The cyclic count uses all rotations in `Cycle`, including words of smaller period.

In §1.4, `serialMesh` gives both maps in finitely generated modules. The six criteria
and the elementary comparison use the endpoints of actual almost-split sequences.
The valuation matrix uses the two residue division rings. The ℤ-linear structure
only supplies the additive morphism groups, with no finiteness assumption over ℤ.
The same matching records the minimal resolution steps and dimensions of §1.5.

In Layer 4.4, `TreeOverlap.componentCoordinates` isolates propagation along matched arrows.
The full Hom comparison requires the tree push-down, component projections and the comparison
of the arrow equations with the submodule below. Layers 4.5–4.12 also require the word-indexed
cover matrices, kernel words, parameter functors, exceptional branch maps, and the extension
and overlap bases. Use `CategoryTheory.ShortComplex.IsAlmostSplit` for the resulting sequences
and `TauCeti.irreducibleMorphismSpace` for the mesh calculation.
Section 4.9 uses the powers of the ambient `TauCeti.jacobsonRadicalIdeal`.
The coefficient bound below applies before the band carrier is built. Section 6.3
uses the general transfer lemma with quotient inflation and identifies the extra
sequences by the same radical and socle square as §1.4. The incidence matrix
calculation in §7.3 precedes the comparison with the algebra's Cartan matrix.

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
      Function.Surjective f ∧ TauCeti.IsAdmissibleIdeal (RingHom.ker f.toRingHom) := sorry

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

/-- Cyclic projective lengths modulo rotation, with prescribed minimum h. -/
abbrev CyclicKupisch (n h : ℕ) :=
  {w : Cycle ℕ // 2 ≤ h ∧ ∃ c : Fin n → ℕ, w = ↑(List.ofFn c) ∧
    (∃ i, c i = h) ∧ ∀ i, h ≤ c i ∧ c i ≤ c (finRotate n i) + 1}

/-- Encode each successive difference plus one as a run after a marked bead. -/
theorem cyclicKupisch_necklaces (n h : ℕ) (hn : 0 < n) (hh : 2 ≤ h) :
    ∃ e : CyclicKupisch n h ≃ {w : Cycle Bool // ∃ l : List Bool,
        w = ↑l ∧ l.count true = n ∧ l.count false = n},
      ∀ (w : CyclicKupisch n h) (c : Fin n → ℕ), w.val = ↑(List.ofFn c) →
        (e w).val = ↑(List.ofFn fun i : Fin n =>
          true :: List.replicate (1 + c (finRotate n i) - c i) false).flatten := sorry

/-- Burnside count at fixed minimum, with the denominator cleared. -/
theorem card_cyclicKupisch (n h : ℕ) (hn : 0 < n) (hh : 2 ≤ h) :
    2 * n * Nat.card (CyclicKupisch n h) =
      ∑ d ∈ n.divisors, d.totient * (2 * (n / d)).choose (n / d) := sorry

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

/-- The lift used at a nonzero layer of the Hom filtration, with Y the radical tail. -/
theorem serial_hom_lift {R : Type u} [Ring R] [IsArtinianRing R] [IsArtinianRing Rᵐᵒᵖ]
    (hR : IsNakayama R) (X Y : FGModuleCat.{u} R) (hX : Indecomposable X)
    (hY : Indecomposable Y) (h : Module.length R Y ≤ Module.length R X)
    (f : X →ₗ[R] Y ⧸ Module.jacobson R Y) :
    ∃ g : X →ₗ[R] Y, (Module.jacobson R Y).mkQ.comp g = f := sorry

/-- Y is the kernel of a projective cover of X. -/
def IsCoverKernel {R : Type u} [Ring R] (X Y : FGModuleCat.{u} R) : Prop :=
  ∃ (P : FGModuleCat.{u} R) (p : P →ₗ[R] X), TauCeti.IsProjectiveCover p ∧
    Nonempty (Y ≃ₗ[R] LinearMap.ker p)

/-- Y is the cokernel of an injective envelope of X. -/
def IsEnvelopeQuotient {R : Type u} [Ring R] (X Y : FGModuleCat.{u} R) : Prop :=
  ∃ (I : FGModuleCat.{u} R) (i : X →ₗ[R] I), TauCeti.IsInjectiveEnvelope i ∧
    Nonempty (Y ≃ₗ[R] I ⧸ LinearMap.range i)

universe v

open TauCeti.IrreducibleMorphismQuiver in
/-- One matching for the valued translation quiver of §1.4 and both minimal
resolution steps and homological dimensions of §1.5. -/
theorem exists_elementary_valued_quiver (R : Type u) [Ring R] [IsArtinianRing R]
    [IsArtinianRing Rᵐᵒᵖ] (hR : IsNakayama R) (k : Type v) [Field k] :
    ∃ (A : Type v) (_ : Ring A) (_ : Algebra k A) (_ : FiniteDimensional k A),
      IsElementary k A ∧ IsNakayama A ∧
      TauCeti.globalDimension.{u} R = TauCeti.globalDimension.{v} A ∧
      ∃ e : TauCeti.IrreducibleMorphismQuiver ℤ (⊤ : ObjectProperty (FGModuleCat.{u} R)) ≃
          TauCeti.IrreducibleMorphismQuiver ℤ (⊤ : ObjectProperty (FGModuleCat.{v} A)),
        (∀ x, Module.length R x.representative = Module.length A (e x).representative ∧
          (Projective x.representative ↔ Projective (e x).representative) ∧
          (Injective x.representative ↔ Injective (e x).representative) ∧
          projectiveDimension (ModuleCat.of R x.representative) =
            projectiveDimension (ModuleCat.of A (e x).representative) ∧
          injectiveDimension (ModuleCat.of R x.representative) =
            injectiveDimension (ModuleCat.of A (e x).representative)) ∧
        (∀ x y, IsCoverKernel x.representative y.representative ↔
          IsCoverKernel (e x).representative (e y).representative) ∧
        (∀ x y, IsEnvelopeQuotient x.representative y.representative ↔
          IsEnvelopeQuotient (e x).representative (e y).representative) ∧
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
  p_admissible : TauCeti.IsAdmissibleIdeal (RingHom.ker p.toRingHom)
  /-- The second map induces the same ordinary quiver. -/
  q_admissible : TauCeti.IsAdmissibleIdeal (RingHom.ker q.toRingHom)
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

/-! ## §4.9: radical products in a primary family -/

/-- Auxiliary polynomial estimate for §4.9. Assuming the divisibility bounds for each
step, the product contains at least as many factors of f as the final exponent. -/
theorem primary_radical_bound {k : Type u} [Field k] (f : Polynomial k)
    (n : ℕ) (t : ℕ → ℕ) (p : ℕ → Polynomial k)
    (h : t 0 + t n ≤ n + 1)
    (hp : ∀ i < n, f ^ (if t i = t (i + 1) then 1 else t (i + 1) - t i) ∣ p i) :
    f ^ t n ∣ ∏ i ∈ Finset.range n, p i := by
  let w (i : ℕ) := if t i = t (i + 1) then 1 else t (i + 1) - t i
  have bound (j : ℕ) : t j + j ≤ t 0 + 2 * ∑ i ∈ Finset.range j, w i := by
    induction j with
    | zero => simp
    | succ j ih =>
      have step : t (j + 1) + 1 ≤ t j + 2 * w j := by
        unfold w
        split <;> omega
      rw [Finset.sum_range_succ]
      omega
  have ht : t n ≤ ∑ i ∈ Finset.range n, w i := by
    have := bound n
    omega
  refine dvd_trans (pow_dvd_pow f ht) ?_
  rw [← Finset.prod_pow_eq_pow_sum]
  exact Finset.prod_dvd_prod_of_dvd _ _ fun i hi => hp i (Finset.mem_range.mp hi)

/-! ## §6.3: transfer through the socle quotient -/

/-- Inflation preserves an almost-split sequence when its image is exact and
the other indecomposables are projective-injective. -/
theorem isAlmostSplit_map_of_projective_injective {A B : Type u} [Ring A] [Ring B]
    [IsArtinianRing A] (F : FGModuleCat.{u} B ⥤ FGModuleCat.{u} A)
    [F.Full] [F.Faithful] [F.Additive]
    (hF : ∀ X : FGModuleCat.{u} A, Indecomposable X →
      (∃ Y, Nonempty (F.obj Y ≅ X)) ∨ (Projective X ∧ Injective X))
    (S : ShortComplex (FGModuleCat.{u} B)) (h : S.IsAlmostSplit)
    (hex : (S.map F).ShortExact) : (S.map F).IsAlmostSplit := sorry

/-- The missing mesh at a nonsimple indecomposable projective-injective.
The heart is allowed to be zero. -/
theorem isAlmostSplit_projectiveInjectiveMesh {A : Type u} [Ring A] [IsArtinianRing A]
    (P : FGModuleCat.{u} A) (hi : Indecomposable P) (hp : Projective P)
    (hj : Injective P) (hl : 2 ≤ Module.length A P) : (serialMesh P).IsAlmostSplit := sorry

/-! ## §7.3: integral Cartan matrix from half-edge counts -/

section Incidence

variable {V E : Type u} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

/-- N counts incidences, so a loop contributes two in a single row. -/
def weightedIncidenceGram (N : Matrix V E ℤ) (m : V → ℕ) : Matrix E E ℤ :=
  N.transpose * Matrix.diagonal (fun v => (m v : ℤ)) * N

/-- Auxiliary matrix lemma for §7.3. A positive weighting preserves the kernel of
the incidence matrix over the rationals when forming its weighted Gram matrix. -/
theorem incidenceGram_ker (N : Matrix V E ℤ) (m : V → ℕ) (hm : ∀ v, 0 < m v)
    (x : E → ℚ) :
    ((weightedIncidenceGram N m).map (fun z => (z : ℚ))).mulVec x = 0 ↔
      (N.map (fun z => (z : ℚ))).mulVec x = 0 := sorry

/-- Auxiliary Cauchy–Binet step for §7.3. Compute the determinant with one distinguished
weight assuming all row-deleted minors are unimodular. For a tree, §7.3 separately
requires a proof of this hypothesis by leaf removal. -/
theorem incidenceGram_det_tree (N : Matrix V E ℤ) (v₀ : V) (m : ℕ)
    (e : ∀ v : V, E ≃ {w : V // w ≠ v})
    (h : ∀ v, |(N.submatrix (fun i => (e v i).val) id).det| = 1) :
    (weightedIncidenceGram N (fun v => if v = v₀ then m else 1)).det =
      (m : ℤ) * Fintype.card E + 1 := sorry

end Incidence

end TauCetiRoadmap.RepresentationTheory.BiserialAlgebras
