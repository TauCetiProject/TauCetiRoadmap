module

public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Algebra.Basic
public import Mathlib.Algebra.DualNumber
public import Mathlib.Combinatorics.Enumerative.Catalan.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.ZMod.Defs
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import TauCeti.Combinatorics.PlanarMatching.DyckWord
public import TauCeti.RingTheory.CyclicCohomology.Normalized.Chains

/-!
# Khovanov's arc algebras: suggested statements

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for particular milestones, so that contributors and
reviewers converge on names and signatures; discharging all of them finishes neither a layer nor
the roadmap.

Stated below:

* the circle graph and circle count `c(a,b)` of two crossingless matchings (README §1.1), with
  the circle-count calculus of §1.2 (symmetry, `c(a,a) = n`, the characterization of equality,
  the triangle inequality, the parity rule and the parity function);
* the rank `∑_{a,b} 2^{c(a,b)}` of Khovanov's arc algebra over any commutative ring, with its
  values for `n ≤ 4` (README §2.3, Checks);
* the Hochschild homology ranks of the dual numbers (README §6.3), stated for Tau Ceti's
  normalized Hochschild complex, in characteristic other than `2` and in characteristic `2`.

The arc algebra itself, the Brundan–Stroppel algebras, the tangle bimodules and the foam
comparisons need the carriers that Layers 2–7 construct, and are not stated here.
-/

@[expose] public section

namespace TauCetiRoadmap.KhovanovArcAlgebras

open TauCeti

/-- The **circle graph** of two crossingless matchings `a b` of `2n` points: a point is adjacent
to its partner in `a` and to its partner in `b`. Its connected components are the circles of the
closed diagram `W(b)a` obtained by gluing the reflection of `b` on top of `a` (README §1.1). -/
def circleGraph {n : ℕ} (a b : PlanarMatching (2 * n)) : SimpleGraph (Fin (2 * n)) :=
  SimpleGraph.fromRel fun i j ↦ a.1.val i = j ∨ b.1.val i = j

/-- The **circle count** `c(a,b)`: the number of circles of `W(b)a` (README §1.1). -/
noncomputable def circleCount {n : ℕ} (a b : PlanarMatching (2 * n)) : ℕ :=
  Nat.card (circleGraph a b).ConnectedComponent

theorem circleCount_comm {n : ℕ} (a b : PlanarMatching (2 * n)) :
    circleCount a b = circleCount b a := by
  sorry

/-- `W(a)a` has `n` circles, one for each arc of `a` (README §1.1). -/
theorem circleCount_self {n : ℕ} (a : PlanarMatching (2 * n)) : circleCount a a = n := by
  sorry

/-- `c(a,b) ≤ n`, with equality exactly when `a = b` (README §1.1). -/
theorem circleCount_le {n : ℕ} (a b : PlanarMatching (2 * n)) : circleCount a b ≤ n := by
  sorry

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

/-- The rank over any commutative ring of Khovanov's arc algebra `Hⁿ`, which is free on the
labellings by `1` and `X` of the circles of the diagrams `W(b)a` (README §2.3). -/
noncomputable def arcAlgebraRank (n : ℕ) : ℕ :=
  ∑ᶠ (a : PlanarMatching (2 * n)) (b : PlanarMatching (2 * n)), 2 ^ circleCount a b

/-- The Checks of README §2.3. -/
theorem arcAlgebraRank_values :
    arcAlgebraRank 0 = 1 ∧ arcAlgebraRank 1 = 2 ∧ arcAlgebraRank 2 = 12 ∧
      arcAlgebraRank 3 = 104 ∧ arcAlgebraRank 4 = 1092 := by
  sorry

/-- The degree-zero part of `Hⁿ` is spanned by the idempotents `1_a`, so its rank is the number
of crossingless matchings (README §2.4). This is Tau Ceti's Catalan count. -/
theorem card_planarMatching (n : ℕ) : Nat.card (PlanarMatching (2 * n)) = catalan n :=
  PlanarMatching.card_planarMatching n

/-- At the pinned Mathlib, the `K`-module structure of `DualNumber K` found by instance search is
`TrivSqZeroExt`'s componentwise one, which is not reducibly equal to `Algebra.toModule`, so the
scalar-tower instances needed by `TauCeti.normalizedHochschildChains.chainComplex` are not found
automatically. They are supplied here from the algebra structure. -/
instance (K : Type*) [Field K] : IsScalarTower K (DualNumber K) (DualNumber K) :=
  @IsScalarTower.right K (DualNumber K) _ _ _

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

end TauCetiRoadmap.KhovanovArcAlgebras

end
