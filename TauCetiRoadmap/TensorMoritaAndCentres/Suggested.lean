import Mathlib

/-!
# Tensor Morita and centres: carrier audit

The module 2-equivalence of 2.2 requires finite exact module categories,
module functors with their transformations, dual categories and an explicit
reversed-composition action. The finite-category/FP foundation is constructed
by FiniteTensorAndExactModuleCategories 0.1–0.5; the relative category product
is constructed in 2.1 here. Mathlib Bimod is a bicategory of algebra objects
and bimodule objects, not this 2-category of finite module categories.

The general finite braided-centre criterion of 3.3 additionally requires
exact algebra objects, maximal two-sided ideal quotients and the canonical
central-algebra reconstruction built in 3.1/3.3. An ordinary unmarked
category equivalence or a dummy Prop field does not encode that result.
These complete carriers are absent at the pins, so the headlines cannot
be stated before those constructions. Finite fusion centre FP dimension is
separately statable in PivotalSpherical 11.6, which does not consume this
roadmap's general theorem. Source/API status is recorded in the ledger.
-/

namespace TauCetiRoadmap.TensorMoritaAndCentres

end TauCetiRoadmap.TensorMoritaAndCentres
