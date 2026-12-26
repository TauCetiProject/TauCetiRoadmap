module

public import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
public import Mathlib.GroupTheory.Torsion
public import Mathlib.AlgebraicGeometry.Sites.AffineEtale
public import TauCeti.AlgebraicGeometry.Sites.Etale.MultiplicativeGroup
public import TauCeti.CategoryTheory.Sites.SheafCohomology.HigherDirectImage

/-!
# Divisor classes on surfaces over finite fields, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are
statable there, each with `sorry`, together with the few definitions they need.

Fix a smooth projective geometrically connected curve `B` over a finite field `k` of characteristic
`p`, with function field `K`. The headline theorems are:

* the `ℓ`-primary implication (README 4.2): for `f : X → B` proper and flat with `X` regular and
  generic fibre a smooth projective geometrically connected curve `C` with a `K`-point, and a
  commutative group scheme `A` of finite type over `K` whose étale sheaf maps to `R¹g_*𝔾_m`
  (`g : C → Spec K`) and back with composite `n ≥ 1`, finiteness of the `ℓ`-primary part of
  `H²(X, 𝔾_m)` implies finiteness of the `ℓ`-primary part of `Ш(A/K)` for every `ℓ ≥ 1` prime to `n`;
* finite `ℓ`-primary Brauer groups of surfaces from the strong property (README 5.1): for `Y`
  smooth projective of dimension at most two over a finite field `k` of characteristic `p` with
  `Y ×_k k̄` strong at a prime `ℓ ≠ p`, the `ℓ`-primary part of `H²(Y, 𝔾_m)` is finite;
* the minimal finiteness statement (README 5.2): given the strong property for all smooth projective
  schemes of dimension at most two over finite fields of characteristic `p`, every abelian variety
  `A` over `K` with a Jacobian witness `(C, A, n)` (README 3.5(b)), where `C` is a smooth projective
  geometrically connected curve over `K` with a `K`-point and `n ≠ 0`, has a finite `ℓ`-primary part
  of `Ш(A/K)` for some prime `ℓ ≠ p`,
  and given Jacobian retracts over the function fields of the bases, the minimal finiteness
  statement holds at `p`.

None of them is statable at the pins, so this file states no theorem:

* `Ш(A/K)` (README 1.2), which the first and third statements take as conclusion, is the intersection
  of the kernels of the restriction maps `H¹(Spec K, A_K) → H¹(Spec K_v, A_(K_v))` in étale
  cohomology (`CategoryTheory.Sheaf.H` on the small étale site). It needs two things the pins lack:
  the étale sheaf of abelian groups of a commutative group scheme (Tau Ceti has the sheaf of points of
  a group object as a sheaf of groups on a subcanonical site, commutative for a commutative group
  object, `CategoryTheory.GrothendieckTopology.isMulCommutative_uliftYonedaGrp_obj_obj`, but
  `AddCommGrpCat`-valued sheaves of points on `AlgebraicGeometry.Scheme.smallEtaleTopology` only for
  `𝔾_m`, `μ_n` and `𝔾_a`: `AlgebraicGeometry.Scheme.GmEtale`, `AlgebraicGeometry.Scheme.muEtale`
  and `AlgebraicGeometry.Scheme.GaEtale`); and the restriction maps, built from the pullback of
  cohomology along `Spec K_v → Spec K` (Tau Ceti's `CategoryTheory.Sheaf.H.pullback`) and the map
  of sheaves `A_K → A_(K_v)` over it. That is a construction with its own proof obligations, not a few
  simple definitions. The completions `K_v` themselves are definable at the pins: README 1.1(b) takes
  the fraction field of Mathlib's `AdicCompletion` of the local ring at its maximal ideal, and Tau
  Ceti has the completion at a place of a function field, `TauCeti.Place.Completion`. The other
  carriers of the first statement exist: `H²(X, 𝔾_m)` is
  `CategoryTheory.Sheaf.H` of `AlgebraicGeometry.Scheme.GmEtale X`, written
  `Sheaf.H.{w} (Scheme.GmEtale X) 2` under a binder
  `[HasExt.{w} (Sheaf (Scheme.smallEtaleTopology X) AddCommGrpCat.{u})]` as the pinned Tau Ceti
  states étale cohomology (the sheafification instance it needs comes with
  `Mathlib.AlgebraicGeometry.Sites.AffineEtale`, imported above), `R¹g_*𝔾_m` is
  `CategoryTheory.Functor.sheafHigherDirectImage` along the base change of étale schemes, and the
  primary part is Mathlib's `CommGroup.primaryComponent` in its additive form.
* The strong property of TwistedBundlesAndHermitianPencils §4.2, the hypothesis of the second
  statement and of Strong(p) in the third, needs the Frobenius germs of a scheme over an algebraic
  closure of `𝔽_p` (the automorphisms `ν_n` of a model over a finite subfield, up to agreement for all
  sufficiently divisible `n`) acting on the `ℓ`-adic Tate module of `H²(−, 𝔾_m)`, that is the
  pullback of `H²(−, 𝔾_m)` along a morphism of schemes, for which the pins lack the comparison
  `f⁻¹𝔾_(m,X) ⟶ 𝔾_(m,Y)`; the acceptance test of TwistedBundlesAndHermitianPencils records the
  strong property as not statable for that reason. The conclusion of the second statement alone is
  statable through `CategoryTheory.Sheaf.H` of `AlgebraicGeometry.Scheme.GmEtale Y`.
* Jacobian retracts, the hypothesis JR of the third statement, are statable at the pins (the
  pointed curve, the Picard groups of its base changes and the transport of points), but the
  conclusion is not, for the reasons of the first item.

No weakened substitute, bounded stand-in or data definition is stated in their place.
-/

namespace TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

end TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII
