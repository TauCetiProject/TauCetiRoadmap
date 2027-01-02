module

import Mathlib

/-!
# HigherGroupoidClassifyingSpaces: target signatures

These signatures are suggested forms, not an exhaustive checklist. The README is the definitive
specification.

The headline theorems are not statable at the pinned Mathlib and Tau Ceti, so this file declares
nothing:

* the geometric nerve of a bicategorical group is a 4-coskeletal one-vertex Kan complex whose
  realization has π₁, π₂, π₃ as in §1.3 and no higher homotopy groups (§§1.1–1.3);
* based homotopy classes of maps from the classifying space of a discrete group into it correspond
  to coherent group-labelled data (§2.1);
* lifts along its Postnikov stages over a fixed lower map are absent or a torsor under twisted
  cohomology (§2.2);
* precomposition with the Hopf class is quadratic with polarization the Whitehead bracket, and equals
  the self-braiding of autoequivalences of the unit (§2.3).

The missing carriers are a weak monoidal structure on a `CategoryTheory.Bicategory` (pseudonatural
associator and unitors with pentagonator and unit modifications) and the geometric nerve of a
monoidal bicategory; Layer 0 and §1.1 construct them. The ordinary categorical-group case is already
expressible with Mathlib's `CategoryTheory.MonoidalCategory` on a groupoid, but it states none of the
headlines above.
-/

namespace TauCetiRoadmap.HigherGroupoidClassifyingSpaces

end TauCetiRoadmap.HigherGroupoidClassifyingSpaces
