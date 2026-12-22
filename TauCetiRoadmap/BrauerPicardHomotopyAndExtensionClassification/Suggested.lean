module

import Mathlib

/-!
# BrauerPicardHomotopyAndExtensionClassification: target signatures

These signatures are suggested forms, not an exhaustive checklist. The README is the definitive
specification.

The headline theorems are not statable at the pinned Mathlib and Tau Ceti, so this file declares
nothing:

* π₁, π₂, π₃ of the classifying space of the Brauer–Picard categorical 2-group are BrPic(C),
  Inv(Z(C)) and kˣ, with no higher homotopy groups (§1.1);
* its Whitehead half-square is the self-braiding of invertible central objects (§1.3);
* marked G-extensions correspond to based homotopy classes of maps from BG (§2.2);
* the pullback of the first k-invariant is O₃ and the pullback of the second along a fixed lower lift
  is O₄ (§§2.3–2.4).

They need carriers that neither library has: invertible bimodule categories and the Brauer–Picard
categorical 2-group (FusionExtensionsAndBrauerPicard §§0.1–0.2), a weak monoidal structure on a
`CategoryTheory.Bicategory` and the geometric nerve of a bicategorical group
(HigherGroupoidClassifyingSpaces Layers 0–1), and the Whitehead product on π₂ (FourManifolds §2.2).

The scalar cochain algebra used for Vec_G^ω in §3.4 is already in Tau Ceti:
`TauCeti.groupCohomology.IsMulCocycle₃`, `TauCeti.groupCohomology.IsMulCoboundary₃.isMulCocycle₃`,
`TauCeti.GradedObject.TwistingCocycle` and
`TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`.
-/

namespace TauCetiRoadmap.BrauerPicardHomotopyAndExtensionClassification

end TauCetiRoadmap.BrauerPicardHomotopyAndExtensionClassification
