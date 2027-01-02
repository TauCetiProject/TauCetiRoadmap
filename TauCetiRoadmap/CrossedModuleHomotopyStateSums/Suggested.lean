import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.Algebra.Module.Submodule.Defs

/-!
# Suggested forms for CrossedModuleHomotopyStateSums

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

Section 0.1 has a direct native linear-category interface. The decomposition
and uniqueness laws below specify an actual internal direct sum, not a
family of unrelated submodules or empty Prop-valued placeholders. Layer 0
works over a commutative ring, so `k` is a `CommRing`.

`degree_unique` is a sanity check of the definition of `HomGrading`: it is
the first consequence of the `direct` field, not a headline of the roadmap.

The three headlines cannot yet be stated on native carriers:

* the closed invariant of section 1.2 ([SV] Theorem 7.1) needs the realized
  χ-skeletons and full labelings of sections 0.3 and 1.2, the classifying
  space `Bχ` of section 0.3 and the graph tensors of section 1.1;
* the HQFT of section 2.2 ([SV] Theorem 9.5) needs in addition the filtered
  geometric bordism category of section 2.1;
* the transfer formula of section 3.1 ([SV] Theorem 7.2) needs the closed
  invariant, the induced map `Bφ` and pointed mapping spaces into `Bχ`.

These are targets of the README, not assumptions encoded as unspecified
propositions here. The cylinder-image interface is supplied by
TuraevViroStateSum 2.2; it is not redeclared by this prototype.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

open CategoryTheory

universe u v w z

namespace TauCetiRoadmap.CrossedModuleHomotopyStateSums

/-- Section 0.1: the Hom grading of [SV] section 3.2. -/
structure HomGrading (k : Type u) [CommRing k] (E : Type v) [Group E]
    (C : Type w) [Category.{z} C] [Preadditive C] [Linear k C] where
  piece : ∀ X Y : C, E → Submodule k (X ⟶ Y)
  decomposition : ∀ {X Y : C} (f : X ⟶ Y),
    ∃ a : E →₀ (X ⟶ Y), (∀ e, a e ∈ piece X Y e) ∧
      a.sum (fun _ g => g) = f
  direct : ∀ {X Y : C} (a : E →₀ (X ⟶ Y)),
    (∀ e, a e ∈ piece X Y e) → a.sum (fun _ g => g) = 0 → a = 0
  id_mem : ∀ X : C, 𝟙 X ∈ piece X X 1
  comp_mem : ∀ {X Y Z : C} {e d : E} {f : X ⟶ Y} {g : Y ⟶ Z},
    f ∈ piece X Y e → g ∈ piece Y Z d → (f ≫ g) ∈ piece X Z (d * e)

/-- Section 0.1, sanity check of `HomGrading`: a nonzero homogeneous morphism has a
unique degree. -/
theorem degree_unique {k : Type u} [CommRing k] {E : Type v} [Group E]
    {C : Type w} [Category.{z} C] [Preadditive C] [Linear k C]
    (s : HomGrading k E C) {X Y : C} {e d : E} {f : X ⟶ Y}
    (he : f ∈ s.piece X Y e) (hd : f ∈ s.piece X Y d) (hf : f ≠ 0) :
    e = d := by
  sorry

end TauCetiRoadmap.CrossedModuleHomotopyStateSums
