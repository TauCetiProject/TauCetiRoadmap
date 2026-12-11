import Mathlib

/-!
# TensorGroupActionsAndEquivariantization: target signatures

The headline inverse 2-equivalences (2.2/3.2) need a coherent tensor group action, central regular-algebra right-module category, and braided G-crossed carrier. Underlying equivariant objects are supplied by SheafTheoreticSmithTheory 7.3; the tensor/G-crossed refinements are the constructions of Layers 0–3 here. Neither library pin has these complete structures. CategoryTheory.Functor.Monoidal and CategoryTheory.NatTrans.IsMonoidal are the native tensor-functor structures to extend. The FP formula in 1.1 additionally needs general finite/projective-weighted FP theory from FiniteTensorAndExactModuleCategories 0.5. No duplicate equivariant-object category or dummy theorem is introduced.

Sections 0.3–0.4 additionally construct the local right-module carrier, its braided relative tensor product in a semisimple abelian braided ambient category with simple unit, without rigidity or finitely many simples, with balancing and rigid/ribbon refinements separately and the equivalence (C_A^loc)^G ≃ (C^G)_(A,a)^loc. The pure tensor endpoint does not assume a VOA extension. The conditional HKL interface in Layer 4 requires the named vertex tensor, analytic and simplicity hypotheses; no complete native local-module/ribbon/action carrier is presumed at these pins.

The definitive targets and hypotheses are in README.md. This file records
which headline interfaces lack carriers; it contains no admitted mathematical
proof.
-/

namespace TauCetiRoadmap.TensorGroupActionsAndEquivariantization

end TauCetiRoadmap.TensorGroupActionsAndEquivariantization
