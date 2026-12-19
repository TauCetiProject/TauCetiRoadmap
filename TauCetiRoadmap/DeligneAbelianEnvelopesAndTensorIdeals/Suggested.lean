import Mathlib.CategoryTheory.Triangulated.TStructure.Heart

/-!
These are suggested forms, not an exhaustive checklist. README.md is definitive.
The headline targets are the ideal classification (README §2.2), the native
t-structure and pre-Tannakian heart (§§3.2–3.3), the exact extension (§4.1),
and the compatible internal-group dichotomy (§4.4). They require the carrier
D_d of DeligneInterpolationCategories §1.1, its diagram morphisms and Δ;
the dichotomy also requires the fundamental group of TannakianCategories
§2.4 and Deligne internal reconstruction from README §4.3. These assembled
carriers are not available at the dependency pins, so the headlines cannot
yet be stated here. HeartCarrier records only the native heart carrier
once a t-structure is supplied; Mathlib already proves its membership and
shift laws, cited in the README contracts.
-/

namespace TauCetiRoadmap.DeligneAbelianEnvelopesAndTensorIdeals

open CategoryTheory CategoryTheory.Limits CategoryTheory.Triangulated

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasZeroObject C]
  [HasShift C ℤ] [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

/-- The native carrier used for the abelian envelope in README §3.3. -/
abbrev HeartCarrier (t : TStructure C) := t.heart.FullSubcategory

end TauCetiRoadmap.DeligneAbelianEnvelopesAndTensorIdeals
