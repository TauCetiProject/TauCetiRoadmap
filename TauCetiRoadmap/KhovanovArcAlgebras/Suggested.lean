import Mathlib
import TauCeti.Combinatorics.PlanarMatching.Basic
import TauCeti.RingTheory.CyclicCohomology.Normalized.Chains
import TauCeti.RingTheory.GlobalDimension

/-!
# Khovanov's arc algebras: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib and
Tau Ceti, the headline theorems of the roadmap that are statable there, each with `sorry`, with the
definitions they need:

* the circle-count calculus of crossingless matchings (README §§1.1–1.2): `c(a,a) = n`, the bound
  `c(a,b) ≤ n` with equality exactly for `a = b`, the triangle inequality, the parity rule and a
  parity function, for the circle graph and circle count defined here;
* the homology of Tau Ceti's normalized Hochschild complex of the dual numbers over a field
  (README §6.3), in characteristic other than `2` and in characteristic `2`;
* the ungraded form of the weight-vanishing theorem (README §6.5): a finite-dimensional algebra of
  finite global dimension over an algebraically closed field has no Hochschild homology in positive
  degrees.

Not statable at the pins:

* the theorems on Khovanov's arc algebra `Hⁿ(A)` (README Layer 2: grading, symmetric form, graded
  projectives, infinite global dimension, the presentation of the centre): the pins have circle
  tensors but no algebra structure on `⨁_{a,b} 1_b Hⁿ 1_a`, whose multiplication is constructed in
  Layer 2;
* the theorems on the Brundan–Stroppel algebras `K_Λ` and `H_Λ` (Layers 3–4: cellular bases,
  quasi-heredity, `C = D Dᵀ`, the double centralizer property, Koszulity): the pins have no carrier
  for `K_Λ` and no notion of quasi-hereditary algebra;
* Khovanov's tangle bimodules and tangle invariant (Layer 5): they are bimodules over the arc
  algebras;
* the bigraded Hochschild homology and cohomology of `k[X]/(X²)` over an arbitrary commutative
  ring, and the arc-algebra computations in low internal degree (Layer 6): Tau Ceti's
  `normalizedHochschildChains` carries no internal grading, so `HH_{n,q}` has no carrier, and the
  arc algebras are missing as above; for the same reason the bigraded form of the weight-vanishing
  theorem and the diagonal vanishing for corners (README §6.5) are not statable;
* the comparisons with foams (Layer 7): the pins have neither the Bar-Natan and gl(2) foam
  categories nor the arc algebra.
-/

namespace TauCetiRoadmap.KhovanovArcAlgebras

universe u

open TauCeti

/-- The **circle graph** of two crossingless matchings `a b` of `2n` points: a point is adjacent
to its partner in `a` and to its partner in `b`. Its connected components are the circles of the
closed diagram `W(b)a` obtained by gluing the reflection of `b` on top of `a` (README §1.1). -/
def circleGraph {n : ℕ} (a b : PlanarMatching (2 * n)) : SimpleGraph (Fin (2 * n)) :=
  SimpleGraph.fromRel fun i j ↦ a.1.val i = j ∨ b.1.val i = j

/-- The **circle count** `c(a,b)`: the number of circles of `W(b)a` (README §1.1). -/
noncomputable def circleCount {n : ℕ} (a b : PlanarMatching (2 * n)) : ℕ :=
  Nat.card (circleGraph a b).ConnectedComponent

/-- `W(a)a` has `n` circles, one for each arc of `a` (README §1.1). -/
theorem circleCount_self {n : ℕ} (a : PlanarMatching (2 * n)) : circleCount a a = n := by
  sorry

/-- `c(a,b) ≤ n`: every circle passes through at least two of the `2n` points (README §1.1). -/
theorem circleCount_le {n : ℕ} (a b : PlanarMatching (2 * n)) : circleCount a b ≤ n := by
  sorry

/-- `c(a,b) = n` exactly when `a = b` (README §1.1). -/
theorem circleCount_eq_iff {n : ℕ} (a b : PlanarMatching (2 * n)) :
    circleCount a b = n ↔ a = b := by
  sorry

/-- The triangle inequality of the circle count (README §1.2). -/
theorem circleCount_add_circleCount_le {n : ℕ} (a b c : PlanarMatching (2 * n)) :
    circleCount a b + circleCount b c ≤ n + circleCount a c := by
  sorry

/-- The parity rule of the circle count (README §1.2): the number of splits
`(n + c(a,c) − c(a,b) − c(b,c)) / 2` in the multiplication cobordism is an integer. -/
theorem circleCount_add_circleCount_modEq {n : ℕ} (a b c : PlanarMatching (2 * n)) :
    circleCount a b + circleCount b c ≡ n + circleCount a c [MOD 2] := by
  sorry

/-- The parity function of README §1.2: `n − c(a,b) ≡ p(a) + p(b) (mod 2)`. It makes every
arc algebra summand `1_b Hⁿ 1_a` homogeneous of a single parity (README §2.4), which is the
vanishing of odd internal degrees in README §6.4. -/
theorem exists_parity (n : ℕ) :
    ∃ p : PlanarMatching (2 * n) → ZMod 2, ∀ a b,
      ((n : ZMod 2) - (circleCount a b : ZMod 2)) = p a + p b := by
  sorry

/-- At the pinned Mathlib, the `K`-module structure of `DualNumber K` found by instance search is
`TrivSqZeroExt`'s componentwise one, which is not reducibly equal to `Algebra.toModule`, so the
scalar-tower instances needed by `TauCeti.normalizedHochschildChains.chainComplex` are not found
automatically. They are supplied here from the algebra structure. -/
instance (K : Type*) [Field K] : IsScalarTower K (DualNumber K) (DualNumber K) :=
  @IsScalarTower.right K (DualNumber K) _ _ _

/-- The commuting-scalars instance of `DualNumber K` over `K`, from its algebra structure, for the
same reason as the scalar-tower instance above. -/
instance (K : Type*) [Field K] : SMulCommClass K (DualNumber K) (DualNumber K) :=
  @Algebra.to_smulCommClass K (DualNumber K) _ _ _

/-- **Hochschild homology of the dual numbers**, characteristic other than `2` (README §6.3):
the normalized Hochschild complex of `K[ε]` has homology of rank `2` in degree `0` (classes of
`1` and `ε`) and of rank `1` in every positive degree (the class of `1 ⊗ ε^{⊗n}` for odd `n`, of
`ε ⊗ ε^{⊗n}` for even `n`). -/
theorem finrank_homology_normalizedHochschildChains_dualNumber
    (K : Type*) [Field K] (hK : ringChar K ≠ 2) (n : ℕ) :
    Module.finrank K
        ((normalizedHochschildChains.chainComplex K (DualNumber K)).homology n) =
      if n = 0 then 2 else 1 := by
  sorry

/-- **Hochschild homology of the dual numbers**, characteristic `2` (README §6.3): every
Hochschild boundary of the normalized complex vanishes, and each homology group has rank `2`. -/
theorem finrank_homology_normalizedHochschildChains_dualNumber_of_ringChar_eq_two
    (K : Type*) [Field K] (hK : ringChar K = 2) (n : ℕ) :
    Module.finrank K
        ((normalizedHochschildChains.chainComplex K (DualNumber K)).homology n) = 2 := by
  sorry

/-- **Weight vanishing**, ungraded form (README §6.5; Keller, *Invariance and localization for
cyclic homology of DG algebras*, §2.5): over an algebraically closed field, a finite-dimensional
algebra of finite global dimension has normalized Hochschild homology `0` in every positive
degree, since the inclusion of a complement of the radical induces an isomorphism on Hochschild
homology. -/
theorem subsingleton_homology_normalizedHochschildChains_of_globalDimension_lt_top
    (K : Type*) [Field K] [IsAlgClosed K] {A : Type u} [Ring A] [Algebra K A]
    [FiniteDimensional K A] (hA : globalDimension.{u} A < ⊤) (n : ℕ) (hn : 0 < n) :
    Subsingleton ((normalizedHochschildChains.chainComplex K A).homology n) := by
  sorry

end TauCetiRoadmap.KhovanovArcAlgebras
