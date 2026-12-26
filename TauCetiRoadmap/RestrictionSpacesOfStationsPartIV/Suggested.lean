module

import Mathlib.Algebra.Algebra.Operations
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.MonoidLocalization.Away
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.RingTheory.Ideal.Quotient.Defs
import Mathlib.RingTheory.Ideal.Span
import Mathlib.RingTheory.OreLocalization.Ring

/-!
# Restriction spaces of stations, part IV: target signatures

**This file is not the roadmap.** The definitive document is `README.md`; this file states the
roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with
`sorry`, together with the two definitions they need.

Stated here:

* **Relaxed lattices** (README 2.8(e), the general form of 2.8(b)):
  `relIndex_canonicalLattice_mul`. For a commutative ring `A`, an element `s` and `x, y ∈ A` such
  that `(s, x)` and `(s, y)` are bi-regular pairs (`IsBiregularPair`) and the images of `x` and `y`
  generate the unit ideal of `A[1/s]`, the canonical lattice of `xy` (`canonicalLattice`) has index
  `#A/(x, y)` in the intersection of the canonical lattices of `x` and `y`; both sides are `0`
  when infinite.

Not statable at the pins. Each of the following lacks the Witt prisms at `(v, J)` of
PressureLawsAndTaggedPacketsPartIII §3.7 (a local domain with a map to `A_inf`, branch elements in
its tensor product with `O_K`, overlap numbers and their conditions), which are not in Mathlib or
Tau Ceti; that roadmap's file declares them, and this file imports no roadmap's file:

* **the exact gap of separation** (README 3.13(c), (d), (e′)): for every prism, shift `j` and
  `m ∈ ℕ`, `p^(2m·cl)·sep(j, m) ⊆ lat(X_j^m)`, the two lattices are commensurable, and the gap of
  `lat(X_j^m)` over `sep(j, m)` is `m²·n_K·p^(−j)·diffLog(K, p)/2`; it lacks also the branch
  powers, the separated lattice and the lengths built on the prism (README 1.1, 3.10, 3.12);
* **interpolation at nodes** (README 3.11(c′)): finitely many values of `K`, integral at distinct
  nodes and equal at overlapping ones, are matched by one element of `T` modulo given powers of the
  branch elements;
* **prisms live over Galois fields** (README 1.3(g)): a number field carrying a prism at `(v, J)`
  is Galois over `ℚ`.
-/

noncomputable section

namespace TauCetiRoadmap.RestrictionSpacesOfStationsPartIV

/-! ## Layer 1: relative indices, counts and the localised ring -/

/-- README 1.2: `x, y` form a *bi-regular pair* in a commutative ring `A` if both are
nonzerodivisors and `x ∣ y * z` implies `x ∣ z` for every `z`, that is, `y` is a nonzerodivisor
modulo `x`. -/
def IsBiregularPair {A : Type*} [CommRing A] (x y : A) : Prop :=
  x ∈ nonZeroDivisors A ∧ y ∈ nonZeroDivisors A ∧ ∀ z : A, x ∣ y * z → x ∣ z

/-! ## Layer 2: canonical, cut and relaxed lattices -/

/-- README 2.8(e): for a commutative ring `A` and `s, x ∈ A`, the *canonical lattice* of `x` at
`s` is the `A`-submodule `ι(A) + ι(x)·A[1/s]` of `A[1/s] = Localization.Away s`, where
`ι : A → A[1/s]` is the localisation map. For `A = T` and `s = πU` it is the lattice `lat(x)` of
README 2.6. -/
def canonicalLattice {A : Type*} [CommRing A] (s x : A) : Submodule A (Localization.Away s) :=
  LinearMap.range (Algebra.linearMap A (Localization.Away s)) ⊔
    (Ideal.span {algebraMap A (Localization.Away s) x}).restrictScalars A

/-- **Relaxed lattices** (README 2.8(e), general form of 2.8(b); OAI26lib
`Rectangle/Local/Double.lean`, `rix_double`, there for a prism and `s = πU`). Let `A` be a
commutative ring and `s, x, y ∈ A` with `(s, x)` and `(s, y)` bi-regular and the images of `x`
and `y` coprime in `A[1/s]`. Then the canonical lattice of `xy` has index `#A/(x, y)` in the
intersection of the canonical lattices of `x` and `y`: in Mathlib's notation the relative index of
`lat(xy)` in `lat(x) ∩ lat(y)`, which is `0` when infinite, is `Nat.card (A ⧸ (x, y))`. -/
theorem relIndex_canonicalLattice_mul {A : Type*} [CommRing A] {s x y : A}
    (hx : IsBiregularPair s x) (hy : IsBiregularPair s y)
    (hxy : IsCoprime (algebraMap A (Localization.Away s) x)
      (algebraMap A (Localization.Away s) y)) :
    (canonicalLattice s (x * y)).toAddSubgroup.relIndex
        (canonicalLattice s x ⊓ canonicalLattice s y).toAddSubgroup =
      Nat.card (A ⧸ Ideal.span {x, y}) :=
  sorry

end TauCetiRoadmap.RestrictionSpacesOfStationsPartIV
