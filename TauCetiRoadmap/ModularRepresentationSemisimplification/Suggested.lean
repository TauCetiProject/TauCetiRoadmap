import Mathlib.RepresentationTheory.FDRep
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

The Layer 0 vertex, Sylow-vertex and Green statements below are explicit
unfinished theorem targets. Each has an admitted proof; none is a proved
classification result. Their field, indecomposability and vertex hypotheses
remain explicit. The existing `of_iso` proof is only a transport sanity check.

Later headlines require the following explicit carrier work:
* 1.1: identify the underlying linear map of an `FDRep` morphism and define
  negligibility by the trace pairing; then state the index restriction
  implication. This direct trace definition may be available at the pins;
  its declaration path and elaboration remain to be audited.
* 1.2: an actual negligible-quotient category of `FDRep`, its quotient tensor
  functor, and the descended `sylowNormalizerRestriction` with the commuting
  square. This file constructs none of these quotient carriers.
* 2.3: a symmetric tensor `Ver_p⁺` model, coherent action and cocycle data,
  the corresponding central extension with parity, and the Deligne product
  with `Rep_k(L̃,z)`, together with equivalence interfaces.
* 3.1: the symmetric-group restriction functor and its index-criterion
  descent, in addition to the product carriers of 2.3. A Sylow-normalizer
  restriction alone does not provide this functor.
* 4.1: the abelian Deligne envelope at integral parameter, the generated
  ultraproduct model and its negligible quotient, and the two-factor
  restriction functor; also the parity supergroup Deligne-product carrier.
These are missing from this acceptance file, not claims that the pinned
libraries cannot state them. These missing carriers remain part of the roadmap; elaborating the
Layer 0 statements does not construct them.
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

/-- Candidate Green decomposition, including the exclusion condition on every
indecomposable retract of the remainder. No claim of existence is made. -/
def GreenDecomposition [Finite G] {p : ℕ} (P : Sylow p G)
    (X : FDRep k G)
    (Y R : FDRep k (Subgroup.normalizer (P : Set G))) : Prop :=
  Indecomposable Y ∧
  IsVertex Y ((P : Subgroup G).subgroupOf _) ∧
  Nonempty ((sylowNormalizerRestriction P).obj X ≅ Y ⊞ R) ∧
  ∀ Z, Indecomposable Z → ∀ i : Z ⟶ R, Nonempty (SplitMono i) →
    ¬ IsVertex Z ((P : Subgroup G).subgroupOf _)

/-- Vertex existence, conjugacy and p-group structure; README §0.2,
EO Proposition 4.5. This is an unfinished theorem target. -/
theorem vertex_conjugacy [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    (M : FDRep k G) (hM : Indecomposable M) :
    (∃ P, IsVertex M P) ∧
    (∀ P Q, IsVertex M P → IsVertex M Q →
      ∃ g : G, Q = P.map (MulAut.conj g).toMonoidHom) ∧
    ∀ P, IsVertex M P → IsPGroup p P := by
  sorry

/-- Nonzero field-valued dimension forces a Sylow vertex; README §0.3,
EO Proposition 4.7. This is an unfinished theorem target. -/
theorem sylow_vertex [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (M : FDRep k G) (hM : Indecomposable M)
    (hd : (Module.finrank k M : k) ≠ 0) (P : Subgroup G) (hP : IsVertex M P) :
    ∃ Q : Sylow p G, (Q : Subgroup G) = P := by
  sorry

/-- Green decomposition and uniqueness of its correspondent up to isomorphism;
README §0.4, EO Theorem 4.8 restricted to the Sylow vertex P.
This is an unfinished theorem target. -/
theorem green_existence_unique [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (P : Sylow p G) (X : FDRep k G)
    (hX : Indecomposable X) (hv : IsVertex X (P : Subgroup G)) :
    ∃ Y R, GreenDecomposition P X Y R ∧
      ∀ Y' R', GreenDecomposition P X Y' R' → Nonempty (Y ≅ Y') := by
  sorry

/-- Injectivity on isomorphism classes of the Sylow-vertex Green correspondence;
README §0.4. This is an unfinished theorem target. -/
theorem green_injective [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (P : Sylow p G) (X X' : FDRep k G)
    (hX : Indecomposable X) (hX' : Indecomposable X')
    (hv : IsVertex X (P : Subgroup G)) (hv' : IsVertex X' (P : Subgroup G))
    (Y Y' R R' : FDRep k (Subgroup.normalizer (P : Set G)))
    (hY : GreenDecomposition P X Y R) (hY' : GreenDecomposition P X' Y' R')
    (e : Nonempty (Y ≅ Y')) : Nonempty (X ≅ X') := by
  sorry

/-- Surjectivity on isomorphism classes of the Sylow-vertex Green correspondence;
README §0.4. This is an unfinished theorem target. -/
theorem green_surjective [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p]
    [IsAlgClosed k] (P : Sylow p G)
    (Y : FDRep k (Subgroup.normalizer (P : Set G))) (hY : Indecomposable Y)
    (hv : IsVertex Y ((P : Subgroup G).subgroupOf _)) :
    ∃ X : FDRep k G, Indecomposable X ∧ IsVertex X (P : Subgroup G) ∧
      ∃ R, GreenDecomposition P X Y R := by
  sorry

end TauCetiRoadmap.ModularRepresentationSemisimplification
