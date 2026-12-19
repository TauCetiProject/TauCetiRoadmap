module

public import Mathlib

/-!
# Higher local fields, foundations: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. This file states the roadmap's headline theorems against the pinned APIs; discharging
them finishes neither a layer nor the roadmap.

The file states Layer 0 on Mathlib's valuative relations: the predicate `IsHigherLocalField n F`,
the uniqueness of the valuative relation on the residue field, the comparison with
`IsNonarchimedeanLocalField` in dimension one, and the standard fields `LaurentField K`, a type
synonym of `K⸨X⸩` without topology instances, which raise the dimension by one.

Layers 1 and 2 are README targets and are not stated here. Milnor K-groups and their residues are
at the pins (`TauCeti.MilnorK`, `Valuation.milnorResidue`), but the degree map is the composite of
residues along the chain of residue fields `𝓀[F], 𝓀[𝓀[F]], …`, each with the valuative relation
chosen by `IsHigherLocalField`, which is data the predicate does not carry; Kato's norm
(K2SymbolsBrauer §10.24) and the norm residue isomorphism are not at the pins.
-/

@[expose] public section

open ValuativeRel
open scoped WithZero

namespace TauCetiRoadmap.HigherLocalClassFieldTheoryFoundations

/-- `F` is an **`n`-dimensional local field** for its valuative relation. Dimension `0` is a finite
field. In dimension `n + 1` the valuation is discrete and nontrivial of rank one, `F` is complete
for its valuation uniformity, and the residue field `𝓀[F]` is an `n`-dimensional local field for
some valuative relation, which is unique (`existsUnique_residue_valuativeRel`). The valuation
uniformity is not an instance on `F`: in dimension at least two the topology of `F` is the higher
topology, not the valuation topology. -/
def IsHigherLocalField : ℕ → (F : Type) → [Field F] → [ValuativeRel F] → Prop
  | 0, F, _, _ => Finite F
  | n + 1, F, _, _ =>
      IsDiscrete F ∧ IsNontrivial F ∧ IsRankLeOne F ∧
        @CompleteSpace F (Valued.mk' (valuation F)).toUniformSpace ∧
        ∃ _ : ValuativeRel 𝓀[F], IsHigherLocalField n 𝓀[F]

variable {F : Type} [Field F] [ValuativeRel F]

/-- The valuative relation on the residue field is unique (F. K. Schmidt). -/
theorem existsUnique_residue_valuativeRel {n : ℕ} (h : IsHigherLocalField (n + 1) F) :
    ∃! _ : ValuativeRel 𝓀[F], IsHigherLocalField n 𝓀[F] :=
  sorry

/-- **Dimension one** is a nonarchimedean local field. -/
theorem isHigherLocalField_one_iff [TopologicalSpace F] [IsValuativeTopology F] :
    IsHigherLocalField 1 F ↔ IsNonarchimedeanLocalField F :=
  sorry

/-- The **standard Laurent field** `K⸨X⸩` as a type synonym carrying no topology: Mathlib's
`LaurentSeries.valued` is a global instance on `K⸨X⸩`, which would clash with the higher
topology. -/
def LaurentField (K : Type) [Field K] : Type := LaurentSeries K

namespace LaurentField

variable (K : Type) [Field K]

noncomputable instance : Field (LaurentField K) := inferInstanceAs (Field (LaurentSeries K))

noncomputable instance : Algebra K (LaurentField K) :=
  inferInstanceAs (Algebra K (LaurentSeries K))

/-- The `X`-adic valuative relation. -/
noncomputable instance : ValuativeRel (LaurentField K) :=
  ValuativeRel.ofValuation (Valued.v : Valuation (LaurentSeries K) ℤᵐ⁰)

end LaurentField

/-- `K⸨X⸩` over an `n`-dimensional local field is `(n + 1)`-dimensional. -/
theorem isHigherLocalField_laurentField {K : Type} [Field K] [ValuativeRel K] {n : ℕ}
    (h : IsHigherLocalField n K) : IsHigherLocalField (n + 1) (LaurentField K) :=
  sorry

end TauCetiRoadmap.HigherLocalClassFieldTheoryFoundations
