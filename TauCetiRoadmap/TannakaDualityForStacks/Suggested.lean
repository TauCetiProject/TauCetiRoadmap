module

public import Mathlib
public import TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Basic
public import TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Basic
public import TauCeti.AlgebraicGeometry.AlgebraicSpace.Basic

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
  the discrete category `Y ⟶ X` to the category of such functors and monoidal transformations;

and Bhatt's algebraization theorems of §4.5 for a quasi-compact quasi-separated algebraic space,
a presheaf on schemes satisfying Tau Ceti's `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`:

* `bijective_points_pi` (§4.5): its points over a product of rings are the families of points
  over the factors;
* `algebraization_of_isAdicComplete` (§4.5): its points over an `I`-adically complete ring `A`
  are the compatible families of points over the `A ⧸ I ^ n`.

Quasi-compactness and quasi-separatedness of an algebraic space are stated by the two predicates
`HasAffineEtaleAtlas` and `HasQuasiCompactDiagonal`.

Colimit preservation is asked for diagrams indexed by `u`-small categories, the size of the hom
types of `QuasicoherentSheaf X`. A colimit-preserving functor between these preadditive
categories with finite biproducts preserves biproducts and is therefore additive, so additivity is
not a separate hypothesis.

The other headlines are not statable at the pins:

* The two extensions of the scheme theorem in §1.4. Brandenburg and Chirvasitu's Remark 3.4.4,
  for `Y` a locally ringed space and functors into all `O_Y`-modules, needs the pullback from
  quasi-coherent sheaves on a scheme to sheaves of modules on a locally ringed space as a strong
  symmetric monoidal functor, which the pins provide only along a morphism of schemes. Their
  Corollary 3.4.5, on right exact tensor functors between finitely presented quasi-coherent
  sheaves, needs the finitely presented quasi-coherent sheaves (Mathlib's
  `SheafOfModules.IsFinitePresentation`) as a symmetric monoidal full subcategory with the
  restricted pullback as a tensor functor, which is not at the pins.
* Every statement about algebraic stacks (Layers 0–3 beyond the scheme case, and the stack cases
  of Layer 4) needs the algebraic-stack predicate of SchemeAndStackFoundations §1.19 and the
  category of quasi-coherent sheaves of a stack of §1.22 with its tensor product (§1.33 there).
  Tau Ceti has stacks in groupoids (`TauCeti.AlgebraicGeometry.StackInGroupoids`), their inertia
  and representability by algebraic spaces, but neither the algebraic-stack predicate nor
  quasi-coherent sheaves on a stack.
* Lurie's theorem for ringed sites local for the étale topology (§2.3) needs, besides the above,
  the stackified groupoid of maps from a ringed site to a stack.
* The derived statements of Layer 4 (§§4.2–4.6, including Lurie's derived theorem of §4.3 and
  Bhatt's equivalences `Hom(S, X) ≃ Fun^{ex}_⊗(Perf(X), Perf(S)) ≃ Fun^L_⊗(D(X), D(S))` of §4.5)
  need the stable ∞-categories `D(X)` of quasi-coherent complexes with their symmetric monoidal
  structure, and the ∞-category of colimit-preserving symmetric monoidal functors between them,
  none of which is at the pins.
-/

@[expose] public section

open CategoryTheory Limits MonoidalCategory Opposite

universe u

namespace TauCetiRoadmap.TannakaDualityForStacks

open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

/-! ## Layer 1: tensor functors and the comparison functor -/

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

/-! ## Layer 4: derived Tannaka duality -/

/-- A presheaf on schemes has an étale atlas from an affine scheme. For an algebraic space this
is quasi-compactness (Stacks, Lemma 66.6.3 (03H6)). -/
def HasAffineEtaleAtlas (F : SchemePresheaf.{u}) : Prop :=
  ∃ (U : Scheme.{u}) (a : yoneda.obj U ⟶ F), IsAffine U ∧ Spaces.EtaleAtlas a

/-- The diagonal of a presheaf on schemes is representable by quasi-compact morphisms of
schemes. For an algebraic space this is quasi-separatedness (Stacks, Definition 66.3.1
(03BS)). -/
def HasQuasiCompactDiagonal (F : SchemePresheaf.{u}) : Prop :=
  MorphismProperty.presheaf @QuasiCompact (diag F)

/-- Bhatt, Theorem 1.3 (§4.5): for a quasi-compact quasi-separated algebraic space `F` and a
family of rings `A i` indexed by a set, the map `F(Spec ∏ A i) → ∏ F(Spec A i)` induced by the
projections `∏ A j → A i` is bijective. -/
theorem bijective_points_pi (F : SchemePresheaf.{u}) (hF : Spaces.IsAlgebraicSpace F)
    (hqc : HasAffineEtaleAtlas F) (hqs : HasQuasiCompactDiagonal F) {ι : Type u}
    (A : ι → Type u) [∀ i, CommRing (A i)] :
    Function.Bijective (fun (x : F.obj (op (Spec (CommRingCat.of (∀ i, A i))))) (i : ι) ↦
      F.map (Spec.map (CommRingCat.ofHom (Pi.evalRingHom A i))).op x) := by
  sorry

/-- Bhatt, Theorem 1.1 (§4.5): for a quasi-compact quasi-separated algebraic space `F` and a ring
`A` that is `I`-adically complete for an ideal `I`, not necessarily finitely generated, the
restrictions to the `Spec (A ⧸ I ^ n)` identify `F(Spec A)` with the compatible families: two
points with the same restrictions are equal, and every compatible family of points over the
`A ⧸ I ^ n` is the family of restrictions of a point over `A`. -/
theorem algebraization_of_isAdicComplete (F : SchemePresheaf.{u})
    (hF : Spaces.IsAlgebraicSpace F) (hqc : HasAffineEtaleAtlas F)
    (hqs : HasQuasiCompactDiagonal F) {A : Type u} [CommRing A] (I : Ideal A)
    [IsAdicComplete I A] :
    (∀ x y : F.obj (op (Spec (CommRingCat.of A))),
      (∀ n : ℕ, F.map (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (I ^ n)))).op x =
        F.map (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (I ^ n)))).op y) → x = y) ∧
    ∀ x : (n : ℕ) → F.obj (op (Spec (CommRingCat.of (A ⧸ I ^ n)))),
      (∀ n : ℕ, F.map (Spec.map (CommRingCat.ofHom
          (Ideal.Quotient.factor (Ideal.pow_le_pow_right (Nat.le_add_right n 1))))).op
          (x (n + 1)) = x n) →
      ∃ y : F.obj (op (Spec (CommRingCat.of A))), ∀ n : ℕ,
        F.map (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (I ^ n)))).op y = x n := by
  sorry

end TauCetiRoadmap.TannakaDualityForStacks
