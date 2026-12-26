import Mathlib.RepresentationTheory.FDRep
import Mathlib.LinearAlgebra.Trace
import Mathlib.CategoryTheory.Limits.Shapes.BinaryBiproducts
import Mathlib.CategoryTheory.EpiMono
import Mathlib.GroupTheory.Sylow
import TauCeti.RepresentationTheory.Induction.FiniteDimensional.Basic

/-!
# Modular representation semisimplification: native acceptance carriers

The definitive specification is `README.md`.  The pinned libraries already
provide finite-dimensional induction and restriction.  This file records the
literal retract-of-an-induced-module definition of relative projectivity, its
minimal-subgroup vertex predicate, and restriction to a Sylow normalizer.

The Layer 0 vertex, Sylow-vertex and Green theorems below are explicit
statements. Their field, indecomposability and vertex hypotheses
remain explicit. The existing `of_iso` proof is only a transport sanity check.

Section 1.1 is stated below using the ordinary linear trace of FDRep morphisms.
Later headlines use additional category constructions:
* 1.2: the ideal of trace-negligible FDRep morphisms, the quotient tensor
  functor and descended restriction with its commuting square. The trace
  predicate below alone does not construct the ideal or its tensor quotient.
* 2.3: the Verlinde model, coherent action, comparison of the supplied
  factor-set and central-extension APIs with parity representations, and
  the symmetric tensor product.
* 3.1: symmetric-group restriction and its index descent, with the product
  carriers of 2.3; for p=2,3 the subgroup is already the Sylow normalizer.
* 4.1: the abelian Deligne envelope, generated ultraproduct model and trace
  quotient, the two-factor restriction, and products allowing infinitely
  many simple classes. The finite-category product does not cover this case.
The README units supply the missing categorical constructions and specify
their interfaces; the generic factor-set and extension APIs come from Tau Ceti.
-/

namespace TauCetiRoadmap.ModularRepresentationSemisimplification

open CategoryTheory

universe u v

variable {k : Type u} {G : Type v} [Field k] [Group G]

/-- A finite-dimensional `G`-representation is relatively `S`-projective
when it is a retract of a representation induced from `S`.  This is the
native categorical form of Etingof--Ostrik Definition 4.4. -/
def IsRelativelyProjective (S : Subgroup G) [S.FiniteIndex]
    (M : FDRep k G) : Prop :=
  ∃ V : FDRep k S, ∃ i : M ⟶ TauCeti.indFDRep V, Nonempty (SplitMono i)

/-- Sanity check: the retract definition is stable under isomorphism. -/
theorem IsRelativelyProjective.of_iso {S : Subgroup G} [S.FiniteIndex]
    {M M' : FDRep k G} (hM : IsRelativelyProjective S M) (e : M' ≅ M) :
    IsRelativelyProjective S M' := by
  obtain ⟨V, i, ⟨s⟩⟩ := hM
  refine ⟨V, e.hom ≫ i, ⟨{ retraction := s.retraction ≫ e.inv, id := ?_ }⟩⟩
  simp

/-- A vertex is an inclusion-minimal subgroup relative to which the module
is projective.  Conjugacy and the theorem that vertices are p-groups are
mathematical targets, not fields of this definition. -/
def IsVertex [Finite G] (M : FDRep k G) (P : Subgroup G) : Prop :=
  IsRelativelyProjective P M ∧
    ∀ Q : Subgroup G, IsRelativelyProjective Q M → Q ≤ P → P ≤ Q

/-- The native restriction functor from `G` to the normalizer of a chosen
Sylow subgroup.  The assertion that it descends to, and is an equivalence on,
semisimplifications is Etingof--Ostrik Proposition 4.1 and Theorem 4.2. -/
noncomputable def sylowNormalizerRestriction {p : ℕ} (P : Sylow p G) :
    FDRep k G ⥤ FDRep k (Subgroup.normalizer (P : Set G)) :=
  Action.res (FGModuleCat k) (Subgroup.normalizer (P : Set G)).subtype

/-- A morphism is negligible when its trace pairing with every reverse morphism
vanishes; EO Proposition 4.1. -/
def IsNegligible {X Y : FDRep k G} (f : X ⟶ Y) : Prop :=
  ∀ g : Y ⟶ X, LinearMap.trace k X (g.hom.hom.hom ∘ₗ f.hom.hom.hom) = 0

/-- Restriction to a Sylow normalizer preserves trace-negligible morphisms;
README §1.1, EO Proposition 4.1 and Corollary 3.23. The algebraically closed
binder is a scope choice matching the later applications. -/
theorem res_negligible [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (P : Sylow p G) {X Y : FDRep k G}
    (f : X ⟶ Y) (hf : IsNegligible f) :
    IsNegligible ((sylowNormalizerRestriction (k := k) P).map f) := by
  sorry

/-- Green decomposition, including the exclusion condition on every
indecomposable retract of the remainder. -/
def GreenDecomposition [Finite G] {p : ℕ} (P : Sylow p G)
    (X : FDRep k G)
    (Y R : FDRep k (Subgroup.normalizer (P : Set G))) : Prop :=
  Indecomposable Y ∧
  IsVertex Y ((P : Subgroup G).subgroupOf _) ∧
  Nonempty ((sylowNormalizerRestriction P).obj X ≅ Y ⊞ R) ∧
  ∀ Z, Indecomposable Z → ∀ i : Z ⟶ R, Nonempty (SplitMono i) →
    ¬ IsVertex Z ((P : Subgroup G).subgroupOf _)

/-- Vertex existence, conjugacy and p-group structure; README §0.2,
EO Proposition 4.5.  -/
theorem vertex_conjugacy [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    (M : FDRep k G) (hM : Indecomposable M) :
    (∃ P, IsVertex M P) ∧
    (∀ P Q, IsVertex M P → IsVertex M Q →
      ∃ g : G, Q = P.map (MulAut.conj g).toMonoidHom) ∧
    ∀ P, IsVertex M P → IsPGroup p P := by
  sorry

/-- Nonzero field-valued dimension forces a Sylow vertex; README §0.3,
EO Proposition 4.7.  -/
theorem sylow_vertex [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (M : FDRep k G) (hM : Indecomposable M)
    (hd : (Module.finrank k M : k) ≠ 0) (P : Subgroup G) (hP : IsVertex M P) :
    ∃ Q : Sylow p G, (Q : Subgroup G) = P := by
  sorry

/-- Green decomposition and uniqueness of its correspondent up to isomorphism;
README §0.4, EO Theorem 4.8 restricted to the Sylow vertex P.
 -/
theorem green_existence_unique [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (P : Sylow p G) (X : FDRep k G)
    (hX : Indecomposable X) (hv : IsVertex X (P : Subgroup G)) :
    ∃ Y R, GreenDecomposition P X Y R ∧
      ∀ Y' R', GreenDecomposition P X Y' R' → Nonempty (Y ≅ Y') := by
  sorry

/-- Injectivity on isomorphism classes of the Sylow-vertex Green correspondence;
README §0.4.  -/
theorem green_injective [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (P : Sylow p G) (X X' : FDRep k G)
    (hX : Indecomposable X) (hX' : Indecomposable X')
    (hv : IsVertex X (P : Subgroup G)) (hv' : IsVertex X' (P : Subgroup G))
    (Y Y' R R' : FDRep k (Subgroup.normalizer (P : Set G)))
    (hY : GreenDecomposition P X Y R) (hY' : GreenDecomposition P X' Y' R')
    (e : Nonempty (Y ≅ Y')) : Nonempty (X ≅ X') := by
  sorry

/-- Surjectivity on isomorphism classes of the Sylow-vertex Green correspondence;
README §0.4.  -/
theorem green_surjective [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (P : Sylow p G)
    (Y : FDRep k (Subgroup.normalizer (P : Set G))) (hY : Indecomposable Y)
    (hv : IsVertex Y ((P : Subgroup G).subgroupOf _)) :
    ∃ X : FDRep k G, Indecomposable X ∧ IsVertex X (P : Subgroup G) ∧
      ∃ R, GreenDecomposition P X Y R := by
  sorry

end TauCetiRoadmap.ModularRepresentationSemisimplification
