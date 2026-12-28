module

import Mathlib

/-!
# Algebraic Gauss–Manin connections and Katz's `p`-curvature formula: target signatures

The roadmap is README.md; this file is not the roadmap. This acceptance file records
which headline theorems can be stated against the pinned Mathlib and Tau Ceti APIs.
No headline theorem of this roadmap is statable at these pins:

* The Cartier isomorphism (README §2.2(3)) lacks the relative Frobenius pushforward
  `F_{X/S,*}Ω^•_{X/S}` of the de Rham complex of a scheme morphism, with its exterior de Rham
  differential.
* The algebraic Gauss–Manin connection (§3.2) lacks the exterior de Rham differential on a
  scheme and the `π⁻¹𝒪_S`-linear hypercohomology `ℋ^m_{dR}(X/S)` of the relative de Rham
  complex.
* The Deligne–Katz nilpotence bound (§4.3(4)) lacks, in addition to these, the conjugate
  filtration on `ℋ^m_{dR}(X/S)` and the `p`-curvature of a connection on a sheaf of modules
  over a scheme.
* Katz's `p`-curvature formula (§5.2) lacks all of the above: the Gauss–Manin connection, its
  `p`-curvature, the Cartier isomorphism and the Kodaira–Spencer Higgs field.

The pinned Tau Ceti has the sheaf `Ω_{X/R}` of relative differentials over an affine base and its
cotangent sequence (`TauCeti/AlgebraicGeometry/Modules/Differentials/`); these do not supply the
carriers above, and Mathlib has none of them either. Hochschild's identity (§0.4(3)) is statable
with Mathlib's `Derivation`, but it is a supporting identity and stays in README.md.
-/

namespace TauCetiRoadmap.GaussManinAndKatzPCurvature

end TauCetiRoadmap.GaussManinAndKatzPCurvature
