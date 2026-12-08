import Mathlib

/-!
# GenericQuantumGroupTensorCategories: carrier audit

The algebra-model equivalence (0.1), coefficient decomposition (2.1), and braided comodule equivalence (2.2) need the quantum enveloping algebra of a full semisimple root datum and its finite type-1 representation carrier. TauCeti.UqSl2 is a rank-one algebra; it is not that missing carrier. TauCeti.FiniteHopfModuleCat and TauCeti.FGComoduleCat exist but do not supply U_q(G), O_q or the locally finite R operator. This roadmap constructs O_q inside the full convolution dual with its own coalgebra; it presumes no restricted dual of an infinite algebra. Quantum-group suppliers provide the missing representation carriers. No headline can be stated against the present pins without first constructing those carriers.

The definitive targets and hypotheses are in README.md. This file records
which headline interfaces lack carriers; it contains no admitted mathematical
proof. OD elaboration status is recorded separately in the submission ledger.
-/

namespace TauCetiRoadmap.GenericQuantumGroupTensorCategories

end TauCetiRoadmap.GenericQuantumGroupTensorCategories
