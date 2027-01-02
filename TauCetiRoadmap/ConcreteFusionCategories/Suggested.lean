module

import Mathlib.GroupTheory.FiniteAbelian.Duality
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed

/-!
# ConcreteFusionCategories: target signatures

The pointed module classification (1.2) needs VecTwisted and finite right module categories. PivotalSpherical 8.1 supplies the former as a roadmap construction; it is absent at the library pin. The TY classification (3.2) needs the TY category and its fusion-rule predicate built in 3.1, which are absent at both pins. The group-theoretical characterization (4.1) needs finite categorical Morita witnesses from TensorMoritaAndCentres 2.2. The abelian-cocycle coordinate theorem (2.1) could be stated after introducing its full pentagon and two hexagon predicates; this file does not substitute a quadratic-form axiom for those laws. Those algebraic definitions remain an explicit part of 2.1.

The module coordinates (2.3) and the braided pointed centre comparison (2.4)
need the braided C(A,q) carrier from 2.1, its finite module categories and
the braided equivalence to the category built from the centre's quadratic form.

The definitive targets and hypotheses are in README.md. This file records
which headline interfaces lack carriers; it contains no admitted mathematical
proof.
-/

namespace TauCetiRoadmap.ConcreteFusionCategories

end TauCetiRoadmap.ConcreteFusionCategories
