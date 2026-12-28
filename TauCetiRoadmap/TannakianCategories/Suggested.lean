module

public import Mathlib
public import TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.GroupFunctor
public import TauCeti.Algebra.AlgebraicGroup.Representation.Comodule.Equivalence
public import TauCeti.Algebra.AlgebraicGroup.Tangent.Basic
public import TauCeti.CategoryTheory.Sites.LocallyConstant.Tensor
public import TauCeti.CategoryTheory.Sites.LocallyConstant.Module

/-!
# Tannakian categories over general bases: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. This file states the roadmap's headlines that are statable against the pinned
Mathlib and Tau Ceti APIs; discharging them finishes neither a layer nor the roadmap.

The stated headlines are the following.

* `fgPointTensorIsoHom_bijective` (§1.2): reconstruction of the points of a flat affine group
  scheme over a Noetherian ring from the tensor automorphisms of scalar extension on its finitely
  generated comodules, packaged as the group isomorphism `pointsMulEquivTensorAut`. It extends Tau
  Ceti's `TauCeti.Tannaka.fgPointTensorIsoEquiv`, which is the case of a base field.
* `exists_tensorAutDualNumberKerMulEquivDerivation` (§1.4): the kernel of reduction from tensor
  automorphisms over `B[ε]` to tensor automorphisms over `B` is the module of derivations at the
  identity point, that is, the tangent space at the identity of the group scheme (Tau Ceti's
  `TauCeti.tangentKer`), now read off the fiber functor.
* `exists_faithfullyFlat_monoidalIso` (§2.3): two fiber functors on a tensor category over the
  same nonzero base ring become monoidally isomorphic after a faithfully flat extension.
* `stalk_faithful` (§6.3): a stalk on finite-dimensional local systems on a connected
  topological space is faithful, using the actual open-cover site and native sheaf inclusion.
* `tannakian_iff_dim_nat` (§4.4): Deligne's dimension criterion in characteristic zero, the
  equivalence of (i) and (ii).

Tensor categories over `k` and fiber functors are written with the standing hypotheses of the
Conventions (those of MotivesAndAlgebraicCycles' `neutralTannakian_recognition`), a fiber functor
over `R` being a braided, `k`-linear, exact functor to `ModuleCat R` with finite projective values;
over a nonzero `R`, the only case stated below, such a functor is faithful.

The other headlines are not statable at the pins:

* The torsor dictionary (§1.3) needs `G` as a sheaf of groups for the fpqc topology, contracted
  products, and the groupoid of exact symmetric monoidal functors on the comodules that are finite
  projective over the base ring. Tau Ceti has torsors under a sheaf of groups on a site
  (`CategoryTheory.Sheaf.Torsor`) and, for a general `G`, its points as a sheaf for the fppf
  topology only (`TauCeti.HopfAlgebra.pointsFppfSheaf`).
* Faithfully flat descent of representations (§4.2) needs base change as a functor between
  categories of comodules and the category of comodules with descent data. Tau Ceti has base change
  of a single comodule and of a single morphism (`TauCeti.Comodule.baseChange`,
  `TauCeti.Comodule.Hom.baseChange`).
* The stack `FIB(C)` (§0.3), Deligne's reconstruction theorem (§2.2), the fundamental group (§2.4),
  the gerbe of fiber functors and representations of gerbes (Layer 3), descent of Tannakian
  categories (§4.3) and the group-theoretic statements of Layer 5 need groupoid schemes acting on
  affine schemes with their representation categories, ind-objects of an abelian tensor category
  as affine schemes, and the gerbe of fiber functors. Mathlib has the fpqc topology
  (`AlgebraicGeometry.Scheme.fpqcTopology`) and pseudofunctor stacks, but no groupoid schemes, no
  representation category of a groupoid, and no gerbe predicate (the latter is owned by
  AlgebraicModuliForArithmeticGeometry §4.1). Deligne's theorem (§2.2) is derived from the coring
  and Hopf algebroid reconstruction over a base of NonsymmetricTannakaReconstruction §§1.0 and 2.0,
  whose vocabulary (corings and bialgebroids) is also absent from the pins.
* Condition (iii) of the dimension criterion and the other statements of §4.4 need the action of
  the symmetric group on tensor powers in a symmetric monoidal category, hence `Λⁿ` and Schur
  functors (Tau Ceti has the tensor powers `TauCeti.tensorPow`, but not this action), super
  modules over commutative super algebras, the Verlinde category `Ver_p` and the Frobenius
  functor, none of which is at the pins.
* The neutral reconstruction over a field with an abstract category is stated in
  MotivesAndAlgebraicCycles' `Suggested.lean` (`neutralTannakian_recognition`) and is not
  restated here.
-/

@[expose] public section

namespace TauCetiRoadmap.TannakianCategories

open CategoryTheory

universe u v

section KnownGroup

variable (R H : Type u) [CommRing R] [IsNoetherianRing R] [CommRing H] [HopfAlgebra R H]
  [Module.Flat R H]

/-- **Reconstruction of a flat affine group scheme over a Noetherian ring** (README §1.2).
For a Noetherian ring `R`, a flat commutative Hopf `R`-algebra `H` and a commutative
`R`-algebra `A`, the map sending an `A`-point of `Spec H` to its tensor automorphism of scalar
extension to `A` on finitely generated right `H`-comodules (Tau Ceti's
`TauCeti.Tannaka.fgPointTensorIsoHom`) is bijective. Over a field this is Tau Ceti's
`TauCeti.Tannaka.fgPointTensorIsoEquiv`. Route: Serre 1968, §1.5, Proposition 2 and its
Corollary (p.40), writes every comodule as the filtered union of its finitely generated
subcomodules; this applies to the regular comodule `H`, and the matrix-coefficient argument of the
field case then goes through. -/
theorem fgPointTensorIsoHom_bijective (A : Type u) [CommRing A] [Algebra R A] :
    Function.Bijective (TauCeti.Tannaka.fgPointTensorIsoHom R H A) :=
  sorry

/-- The equivalence of `fgPointTensorIsoHom_bijective`: the `A`-points of `Spec H` are the tensor
automorphisms of scalar extension to `A` on finitely generated `H`-comodules. -/
noncomputable def pointsMulEquivTensorAut (A : Type u) [CommRing A] [Algebra R A] :
    WithConv (H →ₐ[R] A) ≃*
      Aut (TauCeti.FGComoduleCat.scalarExtensionMonoidalFunctor R H A) :=
  MulEquiv.ofBijective (TauCeti.Tannaka.fgPointTensorIsoHom R H A)
    (fgPointTensorIsoHom_bijective R H A)

/-- **The tangent space at the identity from the fiber functor** (README §1.4). For a
commutative `R`-algebra `B`, the kernel of base change of tensor automorphisms along the
reduction `B[ε] → B` is isomorphic to the additive group of derivations of `H` at the identity
`B`-point (written multiplicatively), that is, to Tau Ceti's tangent kernel
`TauCeti.tangentKer R H B`, by an isomorphism sending a derivation `d` to the tensor automorphism
of the `B[ε]`-point `h ↦ ε(h) + d(h) ε`. Route: compose `pointsMulEquivTensorAut` at `B[ε]` and
at `B`, which commute with base change, with `TauCeti.derivationMulEquivTangentKer`. -/
theorem exists_tensorAutDualNumberKerMulEquivDerivation (B : Type u) [CommRing B]
    [Algebra R B] :
    ∃ e : (TauCeti.Tannaka.tensorAutMapValueHom R H (DualNumber B) B
        (TrivSqZeroExt.fstHom R B B)).ker ≃*
      Multiplicative (Derivation R H (TauCeti.Bialgebra.CounitAlgebra R H B)),
      ∀ (d : Multiplicative (Derivation R H (TauCeti.Bialgebra.CounitAlgebra R H B)))
        (g : WithConv (H →ₐ[R] DualNumber B)),
        (∀ h : H, TrivSqZeroExt.fst (g.ofConv h) = algebraMap R B (Coalgebra.counit h) ∧
          TrivSqZeroExt.snd (g.ofConv h) =
            TauCeti.Bialgebra.CounitAlgebra.algEquivSelf R H B (d.toAdd h)) →
        ((e.symm d : Aut (TauCeti.FGComoduleCat.scalarExtensionMonoidalFunctor R H
          (DualNumber B)))) = TauCeti.Tannaka.fgPointTensorIso R H (DualNumber B) g :=
  sorry

end KnownGroup

section TensorCategory

open Limits MonoidalCategory

variable (k : Type u) [Field k] (C : Type v) [Category.{u} C] [EssentiallySmall.{u} C]
  [Abelian C] [Linear k C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]
  [SymmetricCategory C] [RigidCategory C]

/-- **Fiber functors over the same base are fpqc locally isomorphic** (README §2.3). For a tensor
category `C` over `k` (the standing hypotheses of the Conventions, including bijectivity of
`k → End(𝟙)`) and two fiber functors `ω₁ ω₂` on `C` over the same nonzero `k`-algebra `R`, there is
a faithfully flat `R`-algebra `R'` over which `ω₁` and `ω₂` become isomorphic as monoidal functors.
Route: `R'` is the coordinate ring of `Isom^⊗_R(ω₁, ω₂)`, faithfully flat over `R` by §2.3, and the
isomorphism is its universal point. (Deligne 1990, 1.10 and 1.13(a), pp.115–116.) -/
theorem exists_faithfullyFlat_monoidalIso
    (hEnd : Function.Bijective (fun c : k => c • 𝟙 (𝟙_ C)))
    (R : Type u) [CommRing R] [Algebra k R] [Nontrivial R]
    (ω₁ ω₂ : C ⥤ ModuleCat.{u} R)
    [ω₁.Braided] [ω₁.Additive] [ω₁.Linear k]
    [PreservesFiniteLimits ω₁] [PreservesFiniteColimits ω₁]
    [ω₂.Braided] [ω₂.Additive] [ω₂.Linear k]
    [PreservesFiniteLimits ω₂] [PreservesFiniteColimits ω₂]
    (h₁ : ∀ X, Module.Finite R (ω₁.obj X) ∧ Module.Projective R (ω₁.obj X))
    (h₂ : ∀ X, Module.Finite R (ω₂.obj X) ∧ Module.Projective R (ω₂.obj X)) :
    ∃ (R' : Type u) (_ : CommRing R') (_ : Algebra R R') (_ : Module.FaithfullyFlat R R')
      (e : ω₁ ⋙ ModuleCat.extendScalars (algebraMap R R') ≅
        ω₂ ⋙ ModuleCat.extendScalars (algebraMap R R')),
      NatTrans.IsMonoidal e.hom :=
  sorry

/-- **Deligne's dimension criterion** (README §4.4, (i) ⇔ (ii)). In characteristic zero, a tensor
category `C` over `k` is Tannakian (it has a fiber functor over some nonzero commutative
`k`-algebra `R`: a braided, `k`-linear, exact functor to `R`-modules with finite projective
values) exactly when the dimension `ev ∘ β ∘ coev` of every object is a natural number.
Condition (iii) of the README (`Λⁿ X = 0` for some `n`) is not stated here: it needs the action of
the symmetric group on tensor powers in a symmetric monoidal category and the antisymmetrizer,
which are not at the pins (Tau Ceti has the tensor powers `TauCeti.tensorPow` only). (Deligne
1990, Théorème 7.1, p.165.) -/
theorem tannakian_iff_dim_nat [CharZero k]
    (hEnd : Function.Bijective (fun c : k => c • 𝟙 (𝟙_ C))) :
    (∃ (R : Type u) (_ : CommRing R) (_ : Algebra k R) (_ : Nontrivial R)
        (ω : C ⥤ ModuleCat.{u} R) (_ : ω.Braided) (_ : ω.Additive) (_ : ω.Linear k)
        (_ : PreservesFiniteLimits ω) (_ : PreservesFiniteColimits ω),
        ∀ X, Module.Finite R (ω.obj X) ∧ Module.Projective R (ω.obj X)) ↔
      ∀ X : C, ∃ n : ℕ, η_ X Xᘁ ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ = (n : k) • 𝟙 (𝟙_ C) :=
  sorry

end TensorCategory

/-- README §6.1: native natural actions on every algebra-valued point.
The point-action/comodule dictionary is supplied by Tau Ceti; §6.1 develops the
all-object monoidal extension and characteristic-zero additive-group exponential. -/
abbrev RationalRep (k H : Type u) [Field k] [CommRing H] [HopfAlgebra k H] :=
  TauCeti.PointRepresentationCat.{u, u, u} k H

/-- README §6.1: finite-dimensional natural point actions, whose native
comodule equivalence already supplies the finite monoidal and rigid comparison. -/
abbrev FiniteRationalRep (k H : Type u) [Field k] [CommRing H] [HopfAlgebra k H] :=
  TauCeti.FGPointRepresentationCat.{u, u, u} k H

/-- README 6.3: an actual finite-local-constancy property on native sheaves.
For §6.3 the site is `Opens X` with `Opens.grothendieckTopology X`.
Section §6.3 develops the topological-site instances and tensor/stalk comparisons. -/
def finiteLocalSystemProperty (C : Type u) [Category.{v} C]
    (J : GrothendieckTopology C) (k : Type u) [Field k]
    [HasWeakSheafify J (ModuleCat.{u} k)] :
    ObjectProperty (Sheaf J (ModuleCat.{u} k)) :=
  fun F => F.IsLocallyConstantIn J fun M : ModuleCat.{u} k => Module.Finite k M

/-- README 6.3: all sheaf morphisms between finite-dimensional local systems. -/
abbrev FiniteLocalSystems (C : Type u) [Category.{v} C]
    (J : GrothendieckTopology C) (k : Type u) [Field k]
    [HasWeakSheafify J (ModuleCat.{u} k)] :=
  (finiteLocalSystemProperty C J k).FullSubcategory

open TopologicalSpace in
/-- **Faithfulness of a stalk on a connected space** (README §6.3;
EGNO Example 5.1.4, p.91). The point `x` supplies nonemptiness. This is the
actual native-sheaf inclusion followed by the presheaf stalk functor;
it assumes no monodromy classification or local path-connectedness. -/
theorem stalk_faithful (X : TopCat.{u}) [ConnectedSpace X] (x : X)
    (k : Type u) [Field k] :
    ((finiteLocalSystemProperty (Opens X) (Opens.grothendieckTopology X) k).ι ⋙
      sheafToPresheaf _ _ ⋙ TopCat.Presheaf.stalkFunctor (ModuleCat.{u} k) x).Faithful :=
  sorry

end TauCetiRoadmap.TannakianCategories
