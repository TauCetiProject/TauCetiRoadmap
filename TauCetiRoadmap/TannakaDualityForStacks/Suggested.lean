module

public import Mathlib
public import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Basic
public import TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Basic

/-!
# Tannaka duality for algebraic stacks: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. This file states the roadmap's headlines that are statable against the pinned
Mathlib and Tau Ceti APIs; discharging them finishes neither a layer nor the roadmap.

The stated headlines are the scheme case of §1.4, Brandenburg and Chirvasitu's theorem, on Tau
Ceti's symmetric monoidal category `TauCeti.AlgebraicGeometry.QuasicoherentSheaf X` of
quasi-coherent sheaves and its strong symmetric monoidal pullback
`TauCeti.AlgebraicGeometry.QuasicoherentSheaf.pullback`:

* `exists_monoidalIso_pullback` (§1.4): for `X` quasi-compact and quasi-separated and `Y` any
  scheme, every colimit-preserving symmetric monoidal functor
  `QuasicoherentSheaf X ⥤ QuasicoherentSheaf Y` is monoidally isomorphic to the pullback along a
  morphism `Y ⟶ X`;
* `eq_of_isMonoidal` and `eq_id_of_isMonoidal` (§1.4): for `X` quasi-separated, a monoidal
  natural transformation between two pullbacks forces the two morphisms to agree and is then the
  identity. Together with the first item this says that `f ↦ pullback f` is an equivalence from
  the discrete category `Y ⟶ X` to the category of such functors and monoidal transformations.

Colimit preservation is asked for diagrams indexed by `u`-small categories, the size of the hom
types of `QuasicoherentSheaf X`. A colimit-preserving functor between these preadditive
categories with finite biproducts preserves biproducts and is therefore additive, so additivity is
not a separate hypothesis.

The other headlines are not statable at the pins:

* Every statement about algebraic stacks (Layers 0–3 beyond the scheme case, and the stack cases
  of Layer 4) needs the algebraic-stack predicate of SchemeAndStackFoundations §1.19 and the
  category of quasi-coherent sheaves of a stack of §1.22 with its tensor product (§0.1 here). Tau
  Ceti has stacks in groupoids (`TauCeti.AlgebraicGeometry.StackInGroupoids`), their inertia and
  representability by algebraic spaces, but neither the algebraic-stack predicate nor
  quasi-coherent sheaves on a stack.
* Lurie's theorem for ringed sites local for the étale topology (§2.3) needs, besides the above,
  the stackified groupoid of maps from a ringed site to a stack.
* The derived statements of Layer 4 need the stable ∞-categories `D(X)` of quasi-coherent
  complexes with their symmetric monoidal structure, and the ∞-category of colimit-preserving
  symmetric monoidal functors between them, none of which is at the pins.
-/

@[expose] public section

open CategoryTheory Limits MonoidalCategory

universe u

namespace TauCetiRoadmap.TannakaDualityForStacks

open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

/-- Brandenburg–Chirvasitu, essential surjectivity (§1.4): for a quasi-compact quasi-separated
scheme `X` and an arbitrary scheme `Y`, every colimit-preserving symmetric monoidal functor
between the categories of quasi-coherent sheaves is monoidally isomorphic to the pullback along a
morphism `Y ⟶ X`. -/
theorem exists_monoidalIso_pullback {X Y : Scheme.{u}} [CompactSpace X]
    [QuasiSeparatedSpace X] (F : QuasicoherentSheaf X ⥤ QuasicoherentSheaf Y) [F.Braided]
    [PreservesColimitsOfSize.{u, u} F] :
    ∃ (f : Y ⟶ X) (e : F ≅ QuasicoherentSheaf.pullback f), NatTrans.IsMonoidal e.hom := by
  sorry

/-- Brandenburg–Chirvasitu, faithfulness on objects (§1.4): for a quasi-separated scheme `X`,
a monoidal natural transformation between the pullbacks along two morphisms `Y ⟶ X` forces the
morphisms to be equal. -/
theorem eq_of_isMonoidal {X Y : Scheme.{u}} [QuasiSeparatedSpace X] {f g : Y ⟶ X}
    (α : QuasicoherentSheaf.pullback f ⟶ QuasicoherentSheaf.pullback g)
    [NatTrans.IsMonoidal α] : f = g := by
  sorry

/-- Brandenburg–Chirvasitu, fullness (§1.4): for a quasi-separated scheme `X`, the only monoidal
natural endomorphism of the pullback along a morphism `Y ⟶ X` is the identity. -/
theorem eq_id_of_isMonoidal {X Y : Scheme.{u}} [QuasiSeparatedSpace X] {f : Y ⟶ X}
    (α : QuasicoherentSheaf.pullback f ⟶ QuasicoherentSheaf.pullback f)
    [NatTrans.IsMonoidal α] : α = 𝟙 _ := by
  sorry

end TauCetiRoadmap.TannakaDualityForStacks
