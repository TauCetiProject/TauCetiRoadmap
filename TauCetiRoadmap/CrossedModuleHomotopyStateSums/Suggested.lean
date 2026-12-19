import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.Algebra.Module.Submodule.Defs

/-!
# Suggested forms for CrossedModuleHomotopyStateSums

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

Section 0.1 has a direct native linear-category interface. The decomposition
and uniqueness laws below specify an actual internal direct sum, not a
family of unrelated subspaces or empty Prop-valued placeholders.

The full HQFT of section 2.2 cannot yet be stated on native carriers:
section 0.2 constructs the Hom-graded fusion/pivotal support, section 0.3
the filtered target and labeled realization, section 1.1 its graph tensors,
and section 2.1 its geometric bordism category. These are targets of the
README, not assumptions encoded as unspecified propositions here.
The cylinder-image interface is supplied by TuraevViroStateSum 2.2;
it is not redeclared by this prototype.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

open CategoryTheory

universe u v w z

namespace CrossedModuleHomotopyStateSums

/-- Section 0.1: the Hom grading of [SV] section 3.2. -/
structure HomGrading (k : Type u) [Field k] (E : Type v) [Group E]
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

/-- Section 0.1: only a nonzero homogeneous morphism has unique degree. -/
theorem degree_unique {k : Type u} [Field k] {E : Type v} [Group E]
    {C : Type w} [Category.{z} C] [Preadditive C] [Linear k C]
    (s : HomGrading k E C) {X Y : C} {e d : E} {f : X ⟶ Y}
    (he : f ∈ s.piece X Y e) (hd : f ∈ s.piece X Y d) (hf : f ≠ 0) :
    e = d := by
  sorry

end CrossedModuleHomotopyStateSums
