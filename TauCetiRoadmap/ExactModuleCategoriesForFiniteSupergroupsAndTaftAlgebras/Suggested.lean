import Mathlib
import Mathlib.LinearAlgebra.CliffordAlgebra.Grading
import Mathlib.RepresentationTheory.Basic

/-!
# Exact-module classification data for finite supergroups and Taft algebras

The README is the specification. Theorem 4.5 (README 2.2) still needs the actual finite
superrepresentation category, its algebra objects and exact right-module categories.
Theorem 4.10 (README 3.3) needs the supplied Taft algebra and its exact module-category carrier.
Those classification theorems are not replaced by predicates about divisor labels.

FiniteSupergroupDatum, StableSubdatum and StableQuadraticSubdatum specify input data.
SupergroupModuleAlgebraData and its stable-right-ideal predicate specify the concrete
algebra-action dictionary of 0.3 and 2.1; odd_parity is its signed covariance target.
TaftRank and TaftSemisimpleParameter retain the divisor/scalar labels for 3.2–3.3.
None of these records asserts the false parity-only decomposition of the raw M₀ category.
All new signatures require exact-environment elaboration; sorry denotes an unproved target.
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
by StableQuadraticSubdatum and the projective-representation comparison. -/
structure StableSubdatum (D : FiniteSupergroupDatum k G W) where
  subgroup : Subgroup G
  subspace : Submodule k W
  stable : ∀ (h : subgroup) (y : subspace), D.action (h : G) (y : W) ∈ subspace

/-- An invariant quadratic form on the stable subspace; no decomposition rule is bundled. -/
structure StableQuadraticSubdatum (D : FiniteSupergroupDatum k G W)
    extends StableSubdatum D where
  form : QuadraticForm k subspace
  invariant : ∀ (h : subgroup) (y : subspace),
    form ⟨D.action (h : G) (y : W), stable h y⟩ = form y

end FiniteSupergroupDatum

/-- Concrete algebra action in a finite-supergroup representation category. The odd
Leibniz law uses the actual parity automorphism, not an ungraded derivation. -/
structure SupergroupModuleAlgebraData {k G W : Type*} [Field k] [Group G]
    [AddCommGroup W] [Module k W] (D : FiniteSupergroupDatum k G W)
    (A : Type*) [Ring A] [Algebra k A] where
  action : G →* (A ≃ₐ[k] A)
  odd : W →ₗ[k] Module.End k A
  odd_leibniz : ∀ v a b, odd v (a * b) =
    odd v a * b + action D.parity a * odd v b
  odd_sq_zero : ∀ v a, odd v (odd v a) = 0
  odd_anticommute : ∀ v w a, odd v (odd w a) = -(odd w (odd v a))
  odd_covariance : ∀ g v a, action g (odd v a) = odd (D.action g v) (action g a)

namespace SupergroupModuleAlgebraData

variable {k G W : Type*} [Field k] [Group G] [AddCommGroup W] [Module k W]
  {D : FiniteSupergroupDatum k G W} {A : Type*} [Ring A] [Algebra k A]
  (S : SupergroupModuleAlgebraData D A)

/-- Right multiplication, group stability and odd-derivation stability are all required. -/
def IsStableRightIdeal (I : Submodule k A) : Prop :=
  (∀ a ∈ I, ∀ b : A, a * b ∈ I) ∧
  (∀ g : G, ∀ a ∈ I, S.action g a ∈ I) ∧
  (∀ v : W, ∀ a ∈ I, S.odd v a ∈ I)

/-- Nonzero algebra with no nonzero proper stable right ideal. This is not ordinary simplicity. -/
def IsRightSimple : Prop := Nontrivial A ∧
  ∀ I : Submodule k A, S.IsStableRightIdeal I → I = ⊥ ∨ I = ⊤

/-- Parity anticommutes with every odd operator, using u|W = −1 and full covariance. -/
theorem odd_parity (v : W) (a : A) :
    S.action D.parity (S.odd v a) = -(S.odd v (S.action D.parity a)) := sorry

end SupergroupModuleAlgebraData

/-- A divisor label for the Taft classification.  Positivity excludes the
spurious rank-zero case. -/
structure TaftRank (ell : ℕ) where
  d : ℕ
  d_pos : 0 < d
  d_dvd : d ∣ ell

namespace TaftRank

/-- Sanity check on the divisor label, not a classification theorem or implementation target. -/
theorem d_le {ell : ℕ} (hEll : 0 < ell) (r : TaftRank ell) : r.d ≤ ell :=
  Nat.le_of_dvd hEll r.d_dvd

end TaftRank

/-- The semisimple family over a fixed divisor has one scalar parameter.
The nonsemisimple family uses only `TaftRank`. -/
structure TaftSemisimpleParameter (k : Type*) (ell : ℕ) extends TaftRank ell where
  parameter : k

end TauCetiRoadmap.ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras
