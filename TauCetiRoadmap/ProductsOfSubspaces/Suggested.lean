import Mathlib.Algebra.Algebra.Operations
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.FieldTheory.IntermediateField.Adjoin.Defs
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Products of subspaces in field extensions

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`. These signatures suggest Lean statements for three of its milestones.

The product `A * B` is the span of pairwise products. The submodule quotient `C / C`
consists of the scalars that carry `C` into itself.
-/

namespace TauCetiRoadmap.ProductsOfSubspaces

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

/-- §2.2. The linear Kneser inequality for an arbitrary field extension. -/
theorem kneser (A B : Submodule K L) [FiniteDimensional K A] [FiniteDimensional K B]
    (hA : A ≠ ⊥) (hB : B ≠ ⊥) :
    Module.finrank K A + Module.finrank K B ≤
      Module.finrank K (A * B) + Module.finrank K ((A * B) / (A * B)) := by
  sorry

/-- §3.1. If `d = [L : K]` is prime, then nonzero `K`-subspaces `A` and `B` satisfy
`min(d, dim A + dim B − 1) ≤ dim AB`. -/
theorem prime_degree [FiniteDimensional K L] (hd : (Module.finrank K L).Prime)
    (A B : Submodule K L) (hA : A ≠ ⊥) (hB : B ≠ ⊥) :
    min (Module.finrank K L) (Module.finrank K A + Module.finrank K B - 1) ≤
      Module.finrank K (A * B : Submodule K L) := by
  sorry

/-- §3.2. A generating factor containing one adds at least half its dimension, rounded up,
unless the product fills the extension. -/
theorem gain (A B : Submodule K L) [FiniteDimensional K A] [FiniteDimensional K B]
    (h1 : (1 : L) ∈ A) (hgen : IntermediateField.adjoin K (A : Set L) = ⊤)
    (hB : B ≠ ⊥) (hC : A * B ≠ ⊤) :
    Module.finrank K B + (Module.finrank K A + 1) / 2 ≤
      Module.finrank K (A * B : Submodule K L) := by
  sorry

end TauCetiRoadmap.ProductsOfSubspaces
