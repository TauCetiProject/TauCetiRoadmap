module

import Mathlib.AlgebraicGeometry.Sites.Etale
import TauCeti.CategoryTheory.Sites.SheafCohomology.Relative

/-!
# Twisted bundles and hermitian pencils, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is meant to state the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`. None of them is
statable against the pinned interfaces, so no theorem is stated here, and no weakened substitute
takes the place of one.

The pins have schemes with the morphism properties used, étale cohomology on the small étale site
(`CategoryTheory.Sheaf.H` on `AlgebraicGeometry.Scheme.smallEtaleTopology`), extension by zero
along an étale morphism (`AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZero`), so that the
relative groups `H^i(X, Z; ℤ/n) = H^i(X, j_! j^* ℤ/n)` of a pair can be formed, the relative
cohomology of a morphism of a site (`CategoryTheory.Sheaf.relativeH'`, which gives cohomology with
supports in a closed set), invertible sheaves and their total spaces. What each headline theorem
lacks:

* README 18.1 and 18.2, the descent of curve-zero classes along a finite map of pairs
  `f : (P, ∂P) → (Q, ∂Q)`: the conclusion `v = f^* u` needs the pullback of relative classes along
  a map of pairs, `H^i(Q, ∂Q; ℤ/n) → H^i(P, ∂P; ℤ/n)`. It needs the comparison
  `f^{-1} j_! ≅ j'_! f'^{-1}` of extension by zero with pullback along a morphism of schemes, which
  the pins do not have; a few definitions on the available carriers do not supply it.
* README 19.1 and 19.2, the extension of the classes of a marked fibre over a cover of a curve:
  the conclusion is the surjectivity of restriction `H²(X_W, Z_W; ℤ/n) → H²(X_m, Z_m; ℤ/n)`, the
  same pullback of relative classes, along the inclusion of a fibre.
* README 22.4, the depth statement: its conclusion, that the dilated divisor echoes the dilatation
  along the bad fibres (README 22.1), is the bijectivity of restriction
  `H^q_S(Y; ℤ/n) → H^q_{S ∩ E}(E; ℤ/n)` along a closed immersion `E → Y`. The pins give cohomology
  with supports on each small étale site (`CategoryTheory.Sheaf.relativeH'` for the open immersion
  of the complement), but no map between the supported cohomology of `Y` and of a closed subscheme.
  The dilatations themselves (README 21.1, SchemeAndStackFoundations §5.14) would be statable on
  invertible sheaves and total spaces; their existence is a statement of SchemeAndStackFoundations,
  not a headline here.
* README 23.3 and 23.4, the travel statement: it needs the flags, split flags and panels of
  RankGapsOnThickCrosses §§1.1 and 1.2, which are not at the pins, and the pullback of relative
  classes along the fibre map of an evaluation.
* README 25.1, the geometric deformation statement: it needs panels, the deformation data of
  README 24.1 built on them, the Kummer class `c₁` of TwistedBundlesAndHermitianPencils §1.1 (for
  the lattice clause of README 24.2, which the pins lack: TwistedBundlesAndHermitianPencils
  Conventions (vi)), and the pullback of relative classes (for the transport clause of 24.2).
-/

namespace TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIII

end TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIII
