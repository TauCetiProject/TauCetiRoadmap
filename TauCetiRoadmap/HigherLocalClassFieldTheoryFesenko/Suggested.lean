module

public import Mathlib

/-!
# Higher local class field theory, Fesenko's topological theory: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. No headline theorem of the roadmap is statable at the pins, for the reasons below,
so this file states only a dimension-one sanity case; discharging it finishes neither a layer nor
the roadmap.

The file states the dimension-one case of separation (README §2.4, first Check): for a
nonarchimedean local field `F`, the open subgroups of finite index of `Fˣ = K_1^top(F)` have
trivial intersection.

The headlines are README targets and are not stated here. Reciprocity, reciprocity at
finite level, the existence theorem, separation in higher dimension and injectivity are
statements about the topological Milnor K-group `K_n^top(F)` and the norm on it. Its carrier is
Milnor K-theory (`TauCeti.MilnorK` at the pins), but the norm is Kato's norm on Milnor K-groups,
K2SymbolsBrauer §10.24, which has no declaration at the pins, and the topology of `K_n^top(F)`
is built from the higher topology on `F` and the topology on `Fˣ` (Layer 1), which are
constructions through the standard fields of HigherLocalClassFieldTheoryFoundations, not
definitions on Mathlib carriers. Fesenko's theorem `Λ_n(F) = ⋂_{l ≥ 1} l K_n(F)` needs both.
-/

@[expose] public section

namespace TauCetiRoadmap.HigherLocalClassFieldTheoryFesenko

/-- **Separation in dimension one** (README §2.4, first Check). For a nonarchimedean local field
`F`, the intersection of the open subgroups of finite index of `Fˣ` is trivial. -/
theorem iInf_openSubgroup_finiteIndex_units_eq_bot (F : Type) [Field F] [ValuativeRel F]
    [TopologicalSpace F] [IsNonarchimedeanLocalField F] :
    ⨅ (U : OpenSubgroup Fˣ) (_ : U.toSubgroup.FiniteIndex), U.toSubgroup = ⊥ :=
  sorry

end TauCetiRoadmap.HigherLocalClassFieldTheoryFesenko
