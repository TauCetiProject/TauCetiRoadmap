module

public import Mathlib.Algebra.DualNumber
public import Mathlib.RingTheory.Flat.Basic
public import TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.GroupFunctor
public import TauCeti.Algebra.AlgebraicGroup.Tangent.Basic

/-!
# Tannakian categories over general bases: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. This file states the roadmap's headlines that are statable against the pinned
Mathlib and Tau Ceti APIs; discharging them finishes neither a layer nor the roadmap.

The stated headlines are the two statements of Layer 1 about a known flat Hopf algebra over a
Noetherian base ring, with fiber functors valued in modules over an arbitrary commutative
algebra:

* `pointsMulEquivTensorAut` (§1.2): reconstruction of the points of a flat affine group scheme
  over a Noetherian ring from the tensor automorphisms of scalar extension on its finitely
  generated comodules. It extends Tau Ceti's `TauCeti.Tannaka.fgPointTensorIsoEquiv`, which is the
  case of a base field.
* `exists_tensorAutDualNumberKerMulEquivDerivation` (§1.4): the kernel of reduction from tensor
  automorphisms over `B[ε]` to tensor automorphisms over `B` is the module of derivations at the
  identity point, that is, the tangent space at the identity of the group scheme (Tau Ceti's
  `TauCeti.tangentKer`), now read off the fiber functor.

The other headlines are not statable at the pins:

* Layer 0 and Layers 2–5 need the stack of fiber functors over the fpqc site of affine
  `k`-schemes, groupoid schemes acting on affine schemes with their representation categories,
  ind-objects of an abelian tensor category, and the gerbe of fiber functors. Mathlib has the fpqc
  topology (`AlgebraicGeometry.Scheme.fpqcTopology`) and pseudofunctor stacks, but no groupoid
  schemes, no representation category of a groupoid, and no gerbe predicate (the latter is owned
  by AlgebraicModuliForArithmeticGeometry §4.1). Deligne's theorem (§2.2) is derived from the
  coring and Hopf algebroid reconstruction over a base of NonsymmetricTannakaReconstruction
  §§1.0 and 2.0, whose vocabulary (corings and bialgebroids) is also absent from the pins.
* The internal characterizations of §4.4 need super modules over commutative super algebras,
  Schur functors in a symmetric monoidal category, the Verlinde category `Ver_p` and the
  Frobenius functor, none of which is at the pins.
* The neutral reconstruction over a field with an abstract category is stated in
  MotivesAndAlgebraicCycles' `Suggested.lean` (`neutralTannakian_recognition`) and is not
  restated here.
-/

@[expose] public section

namespace TauCetiRoadmap.TannakianCategories

open CategoryTheory

universe u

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

end TauCetiRoadmap.TannakianCategories
