/-!
# Principal diagonal Hopf liftings

These are suggested forms, not an exhaustive checklist. README.md is definitive.

The headline signatures need carriers constructed by the README and its suppliers:

* Exhaustion (README §3.3): every finite-dimensional lifting is some `u(λ)`.
  This needs the Nichols algebra `B(V)`, a principal object of the left-left
  Yetter–Drinfeld category of `H`, its bosonization, the coradical filtration and
  the actual lifting/parameter construction. Those interfaces are not available
  together in the pinned Mathlib/Tau Ceti environment, so this signature is omitted.
* Cocycle deformation (README §3.2 and §3.3): `u(λ)` is a Hopf cocycle deformation
  of `B(V)#H`. This needs the Nichols/Yetter–Drinfeld/bosonization carriers, the
  cleft and bicleft construction and its actual Schauenburg left Hopf algebra;
  a scalar parameter predicate cannot supply them. The signature is omitted.
* Isomorphism classification (README §§4.1–4.2): compatible Hopf maps on `H`,
  permutations and repeated-weight linear changes classify the actual liftings.
  This needs principal Yetter–Drinfeld weights, the normalized relation family,
  its parameter action and the constructed lifting Hopf algebras. The signature
  is omitted until these carriers exist.
* Tensor equivalence (README §4.3): finite comodules of `u(λ)` and `B(V)#H` are
  monoidally equivalent, with the finite-dimensional Yetter–Drinfeld comparison.
  This needs the actual two Hopf algebras, their bicleft object, cotensor functors,
  finite comodule categories and the braided Yetter–Drinfeld/center comparison.
  The signature is omitted until these interfaces can be used together.

The normalized-parameter sanity Check is stated in the README. Its three
consequences by unfolding are not headline theorem targets. No substitute carrier
or proposition-valued stand-in is declared here.
-/

namespace TauCetiRoadmap.PrincipalDiagonalHopfLiftings

end TauCetiRoadmap.PrincipalDiagonalHopfLiftings
