import Mathlib

/-!
# Tensor Morita and centres

The roadmap and source/API contracts are in `README.md`.

The double-dual theorem of 1.2 and the module 2-equivalence of 2.2
require finite exact module categories,
module functors with their transformations, dual categories and an explicit
reversed-composition action. The finite-category/FP foundation is constructed
by FiniteTensorAndExactModuleCategories 0.1–0.5; the relative category product
is constructed in 2.1 here. Mathlib Bimod is a bicategory of algebra objects
and bimodule objects, not this 2-category of finite module categories.

The general finite braided-centre criterion of 3.3 additionally requires
exact algebra objects, maximal two-sided ideal quotients and the canonical
central-algebra reconstruction built in 3.1/3.3. An ordinary unmarked
category equivalence or a dummy Prop field does not encode that result.
The induction functors of §1.3 require the monoidal category of module
endofunctors; the exchange theorem of §§2.3–2.4 additionally requires its
restriction and dual tensor functor; §3.4 requires nonsemisimple finite-tensor
FP dimension. The pinned LeftLinear functors and their transformations do
not supply those carriers.
These complete carriers are absent at the pins, so the headlines cannot
be stated before those constructions.
-/

namespace TauCetiRoadmap.TensorMoritaAndCentres

end TauCetiRoadmap.TensorMoritaAndCentres
