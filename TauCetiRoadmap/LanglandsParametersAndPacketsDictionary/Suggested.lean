module

import Mathlib.RepresentationTheory.Homological.ContCohomology.Basic
import TauCeti.NumberTheory.ClassFieldTheory.WeilGroup.Basic
import TauCeti.Topology.Algebra.Group.Profinite.ZHat.Basic

/-!
# Langlands parameters and packets, a dictionary: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti APIs, and no headline theorem of this roadmap is statable
at these pins.

The headline theorems, for a connected reductive group G over a local field F, are:

* the Weil–Deligne form (README §3.2): for F nonarchimedean, `φ ↦ (ρ, N)` with
  `ρ(w) = φ(w, d(w))` and `N = dφ(e)` is a bijection from the `Ĝ(ℂ)`-classes of L-parameters
  `W_F × SL₂(ℂ) → ᴸG`, algebraic on `SL₂(ℂ)`, onto the classes of Weil–Deligne parameters `(ρ, N)`
  with ρ semisimple and `Ad(ρ(w)) N = ‖w‖ N`;
* the cohomology of Kaletha's group u (README §1.6): for F of characteristic 0, `H¹(Γ, u) = 0`
  and `H²(Γ, u)` is `ℤ̂` for F nonarchimedean, `ℤ/2` for `F = ℝ` and `0` for `F = ℂ`;
* essential temperedness (README §4.2): a continuous homomorphism of `W_F` into `ᴸG` over `W_F`
  has relatively compact image in `Ĝ_ad(ℂ)` exactly when its twist by some continuous 1-cocycle of
  `W_F` in `Z(Ĝ)(ℂ)` has relatively compact `Ĝ(ℂ)`-coordinate.
* for tame regular semisimple elliptic parameters (README §§8.5–8.6), uniqueness from inertia
  and the connected central character, and the bijection of enhancements with DeBacker–Reeder
  packet members on each pure inner form. Both statements require the dual group with its pinned
  Frobenius action. The predicate in README §8.1 only expresses the Frobenius relation.

The pins provide the Weil groups of local fields with the degree map and the arithmetic Artin map
(`TauCeti.ClassFieldTheory.WeilGroup`, `TauCeti.ClassFieldTheory.weilDegree`,
`TauCeti.ClassFieldTheory.weilArtinMap`, `TauCeti.ClassFieldTheory.WeilGroupReal`), boundedness of
a representation of the Weil group in `GLₙ(ℂ)` (`TauCeti.ClassFieldTheory.IsBoundedParameter`),
Weil–Deligne parameters on `ℂⁿ`, continuous group cohomology (`continuousCohomology`) and the
profinite integers (`TauCeti.zHat`). What each headline lacks:

* the Weil–Deligne form and essential temperedness are stated about the L-group `ᴸG = Ĝ ⋊ W_F`
  of a reductive group over F, which needs the dual group Ĝ over `ℂ` with its pinned Galois action
  of finite image, its Lie algebra, its centre `Z(Ĝ)` and adjoint quotient `Ĝ_ad`, and the
  algebraic homomorphisms `SL₂ → Ĝ` (ReductiveGroupsPartII §§RG2.5.1–RG2.5.2); for `GLₙ` alone the
  first headline is the comparison of Tau Ceti's Weil–Deligne parameters with representations of
  `W_F × SL₂(ℂ)`, a special case that would stand in for the general one;
* the cohomology of u needs u itself: the inverse system of the finite Galois modules
  `u_{E/F,n} = Res_{E/F} μ_n / μ_n`, over finite Galois `E/F` and `n ≥ 1`, with Kaletha's
  norm-and-power transition maps, and its limit as a topological Γ-module. The pins have the points
  `μ_n(E ⊗ R) / μ_n(R)` of one level as an abstract group (`TauCeti.NormTorus.diagonalRootsOfUnity`)
  and the norm of `E ⊗ R` down to R only; the Γ-action on the `F^sep`-points, the relative norms
  `E' ⊗ R → E ⊗ R` of the transition maps and the limit are the construction of README §1.6
  itself.

A statement on the pinned carriers alone would be a stand-in, so nothing is stated in their place.
-/

namespace TauCetiRoadmap.LanglandsParametersAndPacketsDictionary

end TauCetiRoadmap.LanglandsParametersAndPacketsDictionary
