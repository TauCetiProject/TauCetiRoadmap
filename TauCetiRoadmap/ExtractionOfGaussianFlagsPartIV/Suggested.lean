module

public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Order.Ring.Defs
public import Mathlib.Order.Hom.Lattice
public import Mathlib.Order.ModularLattice

/-!
# Extraction of Gaussian flags, part IV: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states, against the pinned
Mathlib and Tau Ceti and each with `sorry`, the roadmap's headline theorems that are statable at
the pins, together with the two small definitions they need.

The headline theorems of the roadmap are these.

* *Producing located cubes* (README 5.19(b)): if `ledgerD ≤ G`, an object `V` has the gossip
  property and `V` has no port, then every type `U` small at `locTier` with a menu of
  `locTier`-moderate size carries a located cube on a stack of `V`, with rows of size at most
  `rowCap`.
* *The first half of the extraction theorem* (README 6.20): an object equipped for a recipient
  and without a port has the fields `Produces`, `Writes` and `Carries`.
* *The quotient of a lattice by an isotone valuation modulo a convex subgroup* (README 0.21): for
  a lattice `L`, a linearly ordered abelian group `Λ`, a convex subgroup `N` and a function
  `val : L → Λ` with the modular law and monotonicity, identifying `a` and `b` when
  `val a - val (a ⊓ b)` and `val b - val (b ⊓ a)` both lie in `N` gives a modular lattice, the
  quotient map is a surjective lattice homomorphism, and `val` descends to a strictly increasing
  map to `Λ ⧸ N`. Stated below as `exists_valuationQuotient`.
* *The stop lemma over a linearly ordered field* (README 0.22): in a modular lattice with `⊥`
  satisfying the Fano inequality, an antitone family `Φ(w, t)` indexed by the forms `w` on three
  bits that satisfies the xor bound and the independence condition vanishes at the form
  `e₁ ⊕ e₂ ⊕ e₃` and the threshold `8/10`. Stated below as `stop_of_fano`.
* *The lattice form of Fano's theorem* (README 4.11): its general form, for lattices of subgroups
  of an abelian group closed under halving, is ProjectiveConfigurationTheorems §1.4, whose
  companion file carries its signature; it is not restated here.

Not statable at the pins: 5.19(b) and 6.20, and with them every statement of Layers 1–6 of the
README (the cases 4.12(a) and 4.13(b) of 0.21 and 0.22 included). Their carriers are those of the
HyperfiniteLengthCategories family: internal types, transfer, testable types and legal families;
scales, the residue field `R_G` of a scale and its residue averages; length categories at a scale,
with the lattice of subobjects of an object and its `R_G`-valued dimension; flags, their distance,
excess and pairing; sectors, slicings and bins; tapes, packets and menus. Neither Mathlib nor Tau
Ceti has these at the pins (Mathlib's `Hyperreal` is an ultrapower of `ℝ` with no internal types,
scales, residue fields at a scale, length categories or flags), and stacks, recipients, equipment,
having no port, located cubes, `Produces`, `Writes`, `Carries` and `Fields` are defined from them
in ExtractionOfGaussianFlags.
-/

@[expose] public section

namespace TauCetiRoadmap.ExtractionOfGaussianFlagsPartIV

universe u v

/-! ## Layer 0: Valuation quotients of lattices and a stop lemma over an ordered field -/

/-- README 0.21. Let `L` be a lattice, `Λ` a linearly ordered abelian group, `N` a convex subgroup
of `Λ` (an additive subgroup whose carrier is order-connected; `N = ⊥` is allowed) and
`val : L → Λ` a function with the modular law `val (a ⊔ b) + val (a ⊓ b) = val a + val b` and
monotonicity. Write `rel a b = val a - val (a ⊓ b)`. Then there are a modular lattice `Q` and a
surjective lattice homomorphism `q : L → Q` such that `q a ≤ q b` exactly when `rel a b ∈ N`,
`q a = q b` exactly when `val (a ⊔ b) - val (a ⊓ b) ∈ N`, and `q a < q b` forces
`val b - val a` to be positive and outside `N`: the map `q a ↦ val a + N` into `Λ ⧸ N` is
strictly increasing. For `Λ = ℝ` and `N = ⊥` this is the quotient of
ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c), without its clauses on the metric and on
completeness. -/
theorem exists_valuationQuotient {L : Type u} {Λ : Type v} [Lattice L] [AddCommGroup Λ]
    [LinearOrder Λ] [IsOrderedAddMonoid Λ] (val : L → Λ)
    (hV1 : ∀ a b : L, val (a ⊔ b) + val (a ⊓ b) = val a + val b) (hV2 : Monotone val)
    (N : AddSubgroup Λ) (hN : (N : Set Λ).OrdConnected) :
    ∃ (Q : Type u) (_ : Lattice Q) (q : LatticeHom L Q),
      Function.Surjective q ∧
      (∀ a b : L, q a ≤ q b ↔ val a - val (a ⊓ b) ∈ N) ∧
      (∀ a b : L, q a = q b ↔ val (a ⊔ b) - val (a ⊓ b) ∈ N) ∧
      (∀ a b : L, q a < q b → 0 < val b - val a ∧ val b - val a ∉ N) ∧
      IsModularLattice Q := by
  sorry

/-- README 0.22: the cube `Bool³`, whose maps to `Bool` are the forms on three bits. -/
abbrev Trio : Type := Bool × Bool × Bool

/-- README 0.22: forms `x, y, z` on three bits are a basis when `p ↦ (x p, y p, z p)` is
injective on `Trio`, that is, a bijection of `Trio`. -/
def IsFormBasis (x y z : Trio → Bool) : Prop :=
  Function.Injective fun p : Trio => (x p, y p, z p)

/-- README 0.22, the stop lemma over a linearly ordered field. Let `K` be a linearly ordered field,
`L` a modular lattice with a least element in which the Fano inequality
`X ⊓ (A ⊔ B ⊔ D) ≤ (X ⊔ A) ⊓ (B ⊔ D) ⊔ (X ⊔ B) ⊓ (D ⊔ A) ⊔ (X ⊔ D) ⊓ (A ⊔ B)` holds for all
`X, A, B, D`, and `Φ w t ∈ L` (for forms `w` and `t ∈ K`) antitone in `t`. If
(xor) `Φ (x ⊕ y) t ≤ Φ x s ⊔ Φ y s` for every basis `(x, y, z)`, every `s ≥ 1/10` and every
`t ≥ 2s + 1/20`, and (ind) `Φ x (1/10) ⊓ (Φ y (1/10) ⊔ Φ z (1/10)) ≤ ⊥` for every basis
`(x, y, z)`, then `Φ (e₁ ⊕ e₂ ⊕ e₃) (8/10) ≤ ⊥`, where `e₁, e₂, e₃` are the coordinate forms. The
case `K = ℝˢ` is README 4.13(b) (OAI26lib, Reef/Trio.lean, `stop`). -/
theorem stop_of_fano {K : Type u} {L : Type v} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [Lattice L] [IsModularLattice L] [OrderBot L]
    (hfano : ∀ X A B D : L,
      X ⊓ (A ⊔ B ⊔ D) ≤ (X ⊔ A) ⊓ (B ⊔ D) ⊔ (X ⊔ B) ⊓ (D ⊔ A) ⊔ (X ⊔ D) ⊓ (A ⊔ B))
    (Φ : (Trio → Bool) → K → L) (hanti : ∀ w, Antitone (Φ w))
    (hxor : ∀ x y z : Trio → Bool, IsFormBasis x y z → ∀ s t : K, 1 / 10 ≤ s →
      2 * s + 1 / 20 ≤ t → Φ (fun p => xor (x p) (y p)) t ≤ Φ x s ⊔ Φ y s)
    (hind : ∀ x y z : Trio → Bool, IsFormBasis x y z →
      Φ x (1 / 10) ⊓ (Φ y (1 / 10) ⊔ Φ z (1 / 10)) ≤ ⊥) :
    Φ (fun p => xor (xor p.1 p.2.1) p.2.2) (8 / 10) ≤ ⊥ := by
  sorry

end TauCetiRoadmap.ExtractionOfGaussianFlagsPartIV
