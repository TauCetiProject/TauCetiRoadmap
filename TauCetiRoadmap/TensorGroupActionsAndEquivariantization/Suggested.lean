import Mathlib

/-!
# TensorGroupActionsAndEquivariantization: carrier audit

The headline inverse 2-equivalences (2.2/3.2) need a coherent tensor group action, central regular-algebra right-module category, and braided G-crossed carrier. Underlying equivariant objects are supplied by SheafTheoreticSmithTheory 7.3; the tensor/G-crossed refinements are the constructions of Layers 0–3 here. Neither library pin has these complete structures. Functor.Monoidal and NatTrans.IsMonoidal are the native tensor-functor structures to extend. The FP formula in 1.1 additionally needs general finite/projective-weighted FP theory from FiniteTensorAndExactModuleCategories 0.5. No duplicate equivariant-object category or dummy theorem is introduced.

The definitive targets and hypotheses are in README.md. This file records
which headline interfaces lack carriers; it contains no admitted mathematical
proof. OD elaboration status is recorded separately in the submission ledger.
-/

namespace TauCetiRoadmap.TensorGroupActionsAndEquivariantization

end TauCetiRoadmap.TensorGroupActionsAndEquivariantization
