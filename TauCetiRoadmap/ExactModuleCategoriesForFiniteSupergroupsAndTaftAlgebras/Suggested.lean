import Mathlib.LinearAlgebra.CliffordAlgebra.Grading
import Mathlib.RepresentationTheory.Basic

/-!
# Exact-module classification data for finite supergroups and Taft algebras

The README is the specification.  The assembled superrepresentation category,
its exact module categories and the Taft Hopf algebra are roadmap targets, so
this file does not replace them by unconstrained predicates.

It records two pieces of input data that already have honest Mathlib carriers:
the finite-supergroup parity datum and the divisor/scalar labels in the Taft
classification.  The projective factor set, Clifford module action, internal
End and exactness witnesses are deliberately left to the named suppliers and
roadmap layers.
-/

namespace TauCetiRoadmap.ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras

/-- Linear data for a finite supergroup `G ⋉ W` with parity element `u`.
Finiteness and the characteristic restriction are hypotheses of the roadmap's
classification theorems, not fields needed by this elementary carrier. -/
structure FiniteSupergroupDatum (k G W : Type*) [Field k] [Group G]
    [AddCommGroup W] [Module k W] where
  /-- The linear action of the finite group on the odd space. -/
  action : Representation k G W
  /-- The central element whose action is parity. -/
  parity : G
  parity_central : ∀ g : G, parity * g = g * parity
  parity_sq : parity ^ 2 = 1
  parity_action : ∀ w : W, action parity w = -w

namespace FiniteSupergroupDatum

variable {k G W : Type*} [Field k] [Group G] [AddCommGroup W] [Module k W]

/-- A subgroup and an invariant subspace, the first two entries of the
Etingof--Ostrik classifying tuple.  The quadratic form and factor set are added
only after the super/Clifford and projective-representation suppliers land. -/
structure StableSubdatum (D : FiniteSupergroupDatum k G W) where
  subgroup : Subgroup G
  subspace : Submodule k W
  stable : ∀ (h : subgroup) (y : subspace), D.action (h : G) (y : W) ∈ subspace

end FiniteSupergroupDatum

/-- A divisor label for the Taft classification.  Positivity excludes the
spurious rank-zero case. -/
structure TaftRank (ell : ℕ) where
  d : ℕ
  d_pos : 0 < d
  d_dvd : d ∣ ell

namespace TaftRank

/-- Every classification rank is bounded by the Taft order. -/
theorem d_le {ell : ℕ} (hEll : 0 < ell) (r : TaftRank ell) : r.d ≤ ell :=
  Nat.le_of_dvd hEll r.d_dvd

end TaftRank

/-- The semisimple family over a fixed divisor has one scalar parameter.
The nonsemisimple family uses only `TaftRank`. -/
structure TaftSemisimpleParameter (k : Type*) (ell : ℕ) extends TaftRank ell where
  parameter : k

end TauCetiRoadmap.ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras
