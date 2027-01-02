module

public import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
public import Mathlib.RepresentationTheory.Homological.ContCohomology.Sha
public import TauCeti.AlgebraicGeometry.AbelianVariety.Basic
public import TauCeti.AlgebraicGeometry.LineBundle.Class
public import TauCeti.AlgebraicGeometry.Sites.Big.Kummer
public import TauCeti.AlgebraicGeometry.Sites.Etale.MultiplicativeGroup
public import TauCeti.FieldTheory.FunctionField.Place.Completion.Basic
public import TauCeti.LinearAlgebra.CoordTensor.Basic

/-!
# Divisor classes on surfaces over finite fields: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are
statable there, each with `sorry`, together with the few definitions they need.

Write SurfaceTate(p) for the statement that, for every smooth projective surface `S` over a finite
field of characteristic `p` and every prime `ℓ ≠ p`, the `ℚ_ℓ`-span of the Kummer classes of line
bundles is the part of `H²(S_k̄, ℚ_ℓ(1))` fixed by the geometric Frobenius. The headline theorems are:

* given SurfaceTate(p), divisor Tate in characteristic `p`: for every smooth proper variety over a
  field finitely generated over `𝔽_p`, line bundles span the Galois invariants of `H²(1)` with
  `ℚ_ℓ` coefficients, and over a finite field with `ℤ_ℓ` coefficients; one-cycles span the invariants
  of `H^(2e−2)(e − 1)` in pure dimension `e ≥ 2`; Frobenius is semisimple on the generalized
  eigenspaces of `H²(1)` for roots of unity (README §§3.3 and 3.4);
* for one smooth projective surface `Y` over `𝔽_q` satisfying the divisor statement at one `ℓ`:
  finiteness of `H²(Y, 𝔾_m)`, the pole order `−ord_(s=1) ζ(Y, s) = ρ(Y)` and the Artin–Tate formula
  (README §§2.1–2.3);
* given SurfaceTate(p), for every abelian variety `A` over a global function field of characteristic
  `p`: finiteness of `Ш(A/K)` over all places and the Birch–Swinnerton-Dyer formula with all Euler
  factors, `q^χ(B, Lie 𝒜)` and the Tamagawa numbers (README §§5.2 and 5.4);
* SurfaceTate(p) given the planar input `(P′)_p` and the joint statements J6, J7 and J8 at `p`
  (README §9.1);
* the two headlines of the manuscript's statement files, the divisor headline (README §10.3, given
  SurfaceTate(p) for every `p`, or given a geometric price over `𝔽̄_p` and J6–J8 for every `p`) and
  the function-field headline (README §10.5 given SurfaceTate(p) for every `p`, README §10.8 given
  `(P_L)`, (R) and the joints of README §10.7).

None of them is statable at the pins, so this file states no theorem:

* SurfaceTate(p), the predicates `(C_ℚ)` and `(C_ℤ)` of README §1.2, and with them every statement
  above that takes SurfaceTate(p) or the divisor statement on one variety as hypothesis or
  conclusion, need the Kummer first Chern class `Pic(X) → H²(X_ét, μ_(ℓⁿ))` in Mathlib's
  `CategoryTheory.Sheaf.H` on the small étale site. Tau Ceti has `μ_n` and `𝔾_m` on the small étale
  site (`AlgebraicGeometry.Scheme.muEtale`, `AlgebraicGeometry.Scheme.GmEtale`), with `μ_n` the kernel
  of the `n`-th power map, and the short exact Kummer sequence only on the big étale site
  (`AlgebraicGeometry.Scheme.kummerSequence`), whose sheaves are not given an abelian category with
  `Ext`; it has neither the epimorphism of the `n`-th power map on the small étale site nor an
  isomorphism of the line-bundle classes `TauCeti.AlgebraicGeometry.LineBundleClass X` with
  `H¹(X_ét, 𝔾_m)` in `Sheaf.H`, so the connecting map that defines the Kummer class is not available.
  The Frobenius action needs, besides, the comparison of the pullback of `μ_(ℓⁿ)` along
  `X_k̄ → X` with `μ_(ℓⁿ)` on `X_k̄`, which the pins lack.
* The Birch–Swinnerton-Dyer formula needs in addition the dual abelian variety with its Poincaré
  bundle, which Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety` does not have, the
  Néron–Tate pairing of `A` with its dual over a function field, and `L(A, s)` with all its Euler
  factors; on the pins the latter would have to be assembled from the geometric points of `A` over a
  separable closure as a Galois module, their `ℓ`-adic Tate module, an extension of each place
  `TauCeti.Place` to the separable closure with Mathlib's `ValuationSubring.decompositionSubgroup`
  and `ValuationSubring.inertiaSubgroup`, and a geometric Frobenius, a long encoding. Finiteness of
  `Ш(A/K)` alone is a conclusion whose hypothesis SurfaceTate(p) is not statable.
* The joint statements J7 and J8 (README §§8.4 and 8.5) need `μ_n`-gerbes over a scheme with twisted
  vector bundles of a given charge, their pointed restrictions, root stacks along a normal crossings
  divisor and the source bundles built from them; the pins have gerbes on a site
  (`CategoryTheory.Pseudofunctor.IsGerbe`) but not twisted vector bundles with charges on a gerbe over a
  scheme, nor root stacks. The planar input `(P′)_p` of README §6.1 is statable through
  `TauCeti.CoordTensor` and `TauCeti.asymptoticSpectrum`, but it is a named input, not a headline,
  and the conclusion SurfaceTate(p) of README §9.1 is not statable.
* The statement-file headlines of README §§10.3, 10.5 and 10.8 are statable only through the
  statement files' package structures (README §§10.1 and 10.4: atlases and lines, Picard packages,
  inverse-image, adic and Kummer packages with their cycle maps, and for the function-field
  headline bases, completions, degrees, duals, Néron–Tate functions, regulators, local polynomials,
  continuations, Néron models, volume and restriction data), several dozen declarations that encode
  the cohomology the pins lack; that is a long encoding rather than a few simple definitions, and
  their hypotheses are not statable either: SurfaceTate(p) for the reason above, a geometric price
  over `𝔽̄_p` (ArithmeticTensorPrices §8.5) is not a notion of the pins, and `(P_L)` needs placed
  tensors grouped at the points of `ℝ²` up to bijections of the index sets at each point, which
  `TauCeti.CoordTensor` on a fixed party set does not provide.

No weakened substitute, bounded stand-in or data definition is stated in their place.
-/

namespace TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

end TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields
