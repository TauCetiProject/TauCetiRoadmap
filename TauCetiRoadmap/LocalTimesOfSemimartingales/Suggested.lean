import Mathlib

/-!
# Local times of semimartingales: target signatures

The roadmap is `README.md`; this file is not the roadmap, nor an exhaustive checklist. It would
state the roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`.

Not statable at the pins, so not stated: every target of the roadmap, §§1.2–1.6, 2.1–2.4 and
3.1–3.6. Each is a statement about the stochastic integral `semimartIntegral` of
SemimartingaleIntegration §5.3 (the integrals `∫ g(X₋) dX`, through the local time itself, which
Tanaka's formula defines from such an integral), and §§1.5, 3.3 and 3.6 also about the measure
`d[X]ᶜ` of the continuous part of the quadratic variation `semimartQuadVariation` of
SemimartingaleIntegration §8.2. Neither carrier is in Mathlib or Tau Ceti at the pins; §1.1 of the
README lists the properties of them that the routes use. The convex-analysis notions of
the README's conventions (the left derivative `f′₋`, the second-derivative measure `f″(da)`, the
jump sum `J^f`) are statable, but they enter only these statements, so they are not declared here.

No definition is copied from another roadmap.
-/

namespace TauCetiRoadmap.LocalTimesOfSemimartingales
end TauCetiRoadmap.LocalTimesOfSemimartingales
