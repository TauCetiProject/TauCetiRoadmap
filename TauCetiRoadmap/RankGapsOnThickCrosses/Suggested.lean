module

import Mathlib.AlgebraicGeometry.Sites.EtalePoint
import TauCeti.Topology.Sheaves.Godement.Basic

/-!
# Rank gaps on thick crosses, part I: target signatures

The roadmap is README.md; this file is not the roadmap. It is the roadmap's acceptance test: it
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti. It states no
declaration, because none of the headline theorems is statable at the pins, for the reasons below.

* *The bridge* (README §2.7): the twisted lines of curvature `g` with `n`-th power 1 form a
  `μ_n`-banded gerbe whose class is `[g] ∈ H²(X, μ_n)`; twisted bundles of charge `g^a` are
  equivalent to the locally free twisted modules of weight `a mod n` on it; and `g` is a curvature
  at the generic point of an integral `X` exactly when its Brauer class vanishes there. Its
  carriers are the rings of unit cochains `Γ(X, G^{i+1}(𝒪_X))` of the Godement resolution of the
  structure sheaf on the small étale site, built over all geometric points with algebraically
  closed fields (README §2.1, SchemeAndStackFoundations §2.27), which neither library constructs
  (Tau Ceti's Godement resolution lives on topological spaces), and twisted modules of a weight on
  a banded gerbe (HeightsRationalPointsAndObstructions §2.6a), which neither library has.
* *The rank-one threshold* (README §5.1) and the barrier (README §5.2): their statements are
  about twisted bundles of opposite charges `g`, `g⁻¹`, that is invertible matrices over the
  Godement cochain ring `C¹(X)` above, and about generic lines of `g`, and need that ring.
* *Regular alphabets* (README §4.2): its statement needs boards (README §§1.2–1.3, with the
  morphism `[y : w]` from the curve to the projective line and tilts carrying specified
  isomorphisms of line bundles), levels of the Godement cochain model (README §2.8), and batches
  of twisted classes (README §2.9), none of which has a carrier at the pins.

Regularity for an ample line bundle with constants that do not depend on the bundle or its rank,
which the bounds of README Layers 2–7 use, is stated in AlgebraicModuliForArithmeticGeometry §1.8,
whose acceptance test states it.

The imports are the pinned pieces nearest to the missing cochain rings: Mathlib's points of the
small étale site, over which the rings are products, and Tau Ceti's Godement resolution of a sheaf
on a topological space.
-/

namespace TauCetiRoadmap.RankGapsOnThickCrosses

end TauCetiRoadmap.RankGapsOnThickCrosses
