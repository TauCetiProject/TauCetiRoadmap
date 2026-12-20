module

public import Mathlib
public import TauCeti.RingTheory.MilnorK.Basic

/-!
# Higher local fields, foundations: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. This file states the roadmap's headline theorems that are statable against the
pinned APIs; discharging them finishes neither a layer nor the roadmap.

The file states Layer 0 on Mathlib's valuative relations: the predicate `IsHigherLocalField n F`,
the uniqueness of the valuative relation on the residue field, the comparison with
`IsNonarchimedeanLocalField` in dimension one, the standard fields `LaurentField K`, a type
synonym of `K⸨X⸩` without topology instances, which raise the dimension by one, and the first half
of 0.5, that a finite extension of an `n`-dimensional local field is one. From Layer 2 it states
2.2, `K_{n+1}(F)/p ≠ 0` in mixed characteristic with `μ_p ⊂ F`, on the pinned Milnor K-groups
(`TauCeti.MilnorK.degree`).

The other headlines are README targets and are not stated here, because the predicate does not
carry what they are about. The degree formula `[L : F] = f ∏ e_i` of 0.5 and `Gal(F^pur/F) ≅ Ẑ`
of 0.6 need the chain `K_i` and its last field `K_0 = 𝔽_q`; the degree map of Layer 1 is the
composite of residues (`Valuation.milnorResidue`) along that chain, each with the valuative
relation chosen by `IsHigherLocalField`, which is data the predicate does not carry, and its norm
formula needs Kato's norm (K2SymbolsBrauer §10.24), not at the pins; the graded quotients of 2.1
and 2.3 need the filtration `U^m` and the symbol maps on the chosen residue field.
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

/-- **Finite extensions** (README §0.5, first half). A finite extension `L` of an `n`-dimensional
local field `F`, separable or not, carries a valuative relation extending that of `F` for which it
is an `n`-dimensional local field. -/
theorem exists_valuativeRel_isHigherLocalField_of_finiteDimensional {n : ℕ}
    (h : IsHigherLocalField n F) (L : Type) [Field L] [Algebra F L] [FiniteDimensional F L] :
    ∃ _ : ValuativeRel L, ValuativeExtension F L ∧ IsHigherLocalField n L :=
  sorry

/-- **The top symbol is nonzero** (README §2.2). For an `n`-dimensional local field `F` of
characteristic zero whose residue field `𝓀[F]` has characteristic `p` and which contains a
primitive `p`-th root of unity, `K_{n+1}(F)/p ≠ 0`: some element of `K_{n+1}(F)` is not `p` times
an element of `K_{n+1}(F)`. -/
theorem exists_mem_degree_forall_ne_nsmul {n : ℕ} (p : ℕ) [Fact p.Prime]
    (h : IsHigherLocalField n F) [CharZero F] [CharP 𝓀[F] p] (ζ : F) (hζ : IsPrimitiveRoot ζ p) :
    ∃ x ∈ TauCeti.MilnorK.degree F (n + 1),
      ∀ y ∈ TauCeti.MilnorK.degree F (n + 1), x ≠ p • y :=
  sorry

end TauCetiRoadmap.HigherLocalClassFieldTheoryFoundations
