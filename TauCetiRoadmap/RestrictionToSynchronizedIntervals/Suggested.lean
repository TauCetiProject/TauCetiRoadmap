module

public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Order.Ring.Defs

/-!
# Restriction to synchronized intervals: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the few definitions they need. Every definition has a real body.

Stated here (README Layer 0, for a pair-law cone over a linearly ordered field `K` with a
square-root map, finitely many inputs and weights `wᵢ ≥ 0` of total `1`):

* *best points of a tariff* (README 0.21(c)): if `(Y, c)` is best for a tariff, the inputs `X`
  and the weights `w`, then the gap inequality holds (`PairLawCone.IsBest.gap`); best points are
  unique (`PairLawCone.IsBest.unique`); the trace of a best point is the weighted mean of the
  traces of the inputs (`PairLawCone.IsBest.tr_eq`); best points for two families of inputs are
  at distance at most the weighted mean of the distances of the inputs
  (`PairLawCone.IsBest.dist_le`); and inputs ordered pointwise give ordered best points
  (`PairLawCone.IsBest.le_of_forall_le`);
* *stable updates* (README 0.22(a)): a choice of best points is a stable update
  (`PairLawCone.isStableUpdate_of_isBest`), and a stable update, for any `w`, moves shifts to the
  weighted mean shift (`PairLawCone.IsStableUpdate.shift_eq`) and does not increase the hinge
  functional `owe` beyond its weighted mean (`PairLawCone.IsStableUpdate.owe_le`).

The structures `JointLaw` and `PairLawCone` restate the definitions of
HyperfiniteLengthCategoriesPartVI §0.17, which owns them; the derived operations (`zero`, `tr`,
`shift`, `seg`, `dist`, `owe`) are those defined there. This file imports no roadmap's
file, and neither pinned library has pair-law cones.

Not statable at the pins:

* *the proximal point* (README 2.6(c)): for an arena at a scale `g` with box stock, a loss `L` on
  one of its objects, three weights and three inputs, a best point `prox_L(w, X)` exists, and
  `prox_L(w, ·)` is a stable update, legal in all its arguments;
* *box stock of views* (README 3.10(c)): if a length category at a scale `G` has full stock and
  `g < G` is a scale, the views of the category at `g` have box stock;
* *the rendering contract* (README 6.17), a hypothesis of the family's headlines: every ask of
  plates that are not plain, at a pocket scale, has an outcome whose factory, when its plates have
  the price page, has an anchorage.

Each of these is about internal types, transfer and legality (HyperfiniteLengthCategories),
scales and their residue fields `R_g` (HyperfiniteLengthCategoriesPartII), length categories
(HyperfiniteLengthCategoriesPartIII), flags on a grain (HyperfiniteLengthCategoriesPartIV), rich,
minted and penalty-like families (HyperfiniteLengthCategoriesPartV), arenas and views
(HyperfiniteLengthCategoriesPartVI), and, for the contract, station plates, pages, factories, grid
actions, good cuts and compiler pairings (RestrictionSpacesOfStations and its Parts II and III,
GlobalAndLocalRegisters); neither Mathlib nor Tau Ceti has these carriers at the pins.
-/

@[expose] public section

noncomputable section

open Finset

namespace TauCetiRoadmap.RestrictionToSynchronizedIntervals

/-! ## Layer 0: Best points in pair-law cones over an ordered field -/

/-- A *joint law* of `(m, c, π, X, Y)` (HyperfiniteLengthCategoriesPartVI §0.17): a relation
"`Z` is represented by `f`" between elements of `P` and functions `K × K → K`, a relation "`s` is
the integral of `f`" and an almost-everywhere property `AE` of predicates on `K × K`, such that
`X` and `Y` are represented by the two coordinates and the constants by constant functions,
meets, joins, sums and the truncated action are computed pointwise, the order of `P` is the
almost-everywhere order of representatives, the pairing is the integral of the product, the
weight `m` is the integral of `1`, and integrals are additive, homogeneous, monotone and strict. -/
structure JointLaw (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] {P : Type*}
    [Lattice P] [Add P] [SMul K P] (m : K) (c : K → P) (pair : P → P → K) (X Y : P) where
  /-- `Rep Z f`: the element `Z` is represented by the function `f`. -/
  Rep : P → (K × K → K) → Prop
  /-- `Integral s f`: the scalar `s` is the integral of the function `f`. -/
  Integral : K → (K × K → K) → Prop
  /-- The almost-everywhere property of predicates on `K × K`. -/
  AE : (K × K → Prop) → Prop
  /-- A predicate true everywhere holds almost everywhere. -/
  ae_of_forall : ∀ p : K × K → Prop, (∀ z, p z) → AE p
  /-- Modus ponens almost everywhere. -/
  ae_mp : ∀ p q : K × K → Prop, AE p → AE (fun z => p z → q z) → AE q
  /-- `X` is represented by the first coordinate. -/
  rep_left : Rep X Prod.fst
  /-- `Y` is represented by the second coordinate. -/
  rep_right : Rep Y Prod.snd
  /-- The constant `c t` is represented by the constant function `t`. -/
  rep_const : ∀ t : K, Rep (c t) fun _ => t
  /-- Meets are represented by pointwise minima. -/
  rep_inf : ∀ {Z U : P} {f k : K × K → K}, Rep Z f → Rep U k →
    Rep (Z ⊓ U) fun z => min (f z) (k z)
  /-- Joins are represented by pointwise maxima. -/
  rep_sup : ∀ {Z U : P} {f k : K × K → K}, Rep Z f → Rep U k →
    Rep (Z ⊔ U) fun z => max (f z) (k z)
  /-- Sums are represented by pointwise sums. -/
  rep_add : ∀ {Z U : P} {f k : K × K → K}, Rep Z f → Rep U k → Rep (Z + U) fun z => f z + k z
  /-- The action of `t` is represented by multiplication by `max(t, 0)`. -/
  rep_smul : ∀ (t : K) {Z : P} {f : K × K → K}, Rep Z f → Rep (t • Z) fun z => max t 0 * f z
  /-- The order of `P` is the almost-everywhere order of representatives. -/
  le_iff : ∀ {Z U : P} {f k : K × K → K}, Rep Z f → Rep U k → (Z ≤ U ↔ AE fun z => f z ≤ k z)
  /-- The pairing is the integral of the product of representatives. -/
  integral_pair : ∀ {Z U : P} {f k : K × K → K}, Rep Z f → Rep U k →
    Integral (pair Z U) fun z => f z * k z
  /-- The weight is the integral of `1`. -/
  integral_one : Integral m fun _ => 1
  /-- Integrals are additive. -/
  integral_add : ∀ {a b : K} {f k : K × K → K}, Integral a f → Integral b k →
    Integral (a + b) fun z => f z + k z
  /-- Integrals are homogeneous. -/
  integral_mul : ∀ (a' : K) {b : K} {k : K × K → K}, Integral b k →
    Integral (a' * b) fun z => a' * k z
  /-- Integrals are monotone. -/
  integral_mono : ∀ {a b : K} {f k : K × K → K}, Integral a f → Integral b k →
    (AE fun z => f z ≤ k z) → a ≤ b
  /-- Integrals are strict: `f ≤ k` almost everywhere with integrals `b ≤ a` gives `f = k`
  almost everywhere. -/
  ae_eq_of_le : ∀ {a b : K} {f k : K × K → K}, Integral a f → Integral b k →
    (AE fun z => f z ≤ k z) → b ≤ a → AE fun z => f z = k z

/-- A *pair-law cone* over a linearly ordered field `K` (HyperfiniteLengthCategoriesPartVI
§0.17): a lattice `P` with an addition and an action of `K`, a square-root map of `K`
(`√x ≥ 0` and `(√x)² = max(x, 0)`, which determine it), a weight `m`, constants `c` and a
pairing `π`, such that (J) any two elements have a joint law, (A) addition is monotone, (S) the
pairing is superadditive in its first argument and (O) the pairing increases under sorting. The
weighted models `K^A` (finite `A`, positive weights) with the truncated action
`t • f = max(t, 0)·f`, not Mathlib's pointwise action on `A → K`, and the points of every object
of an arena at a scale, are pair-law cones. -/
structure PairLawCone (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (P : Type*) [Lattice P] [Add P] [SMul K P] where
  /-- The square-root map of `K`. -/
  sqrt : K → K
  /-- Square roots are nonnegative. -/
  sqrt_nonneg : ∀ x : K, 0 ≤ sqrt x
  /-- The square of `√x` is `max(x, 0)`. -/
  sq_sqrt : ∀ x : K, sqrt x ^ 2 = max x 0
  /-- The weight `m`. -/
  mass : K
  /-- The constants `c(t)`. -/
  const : K → P
  /-- The pairing `π`. -/
  pair : P → P → K
  /-- (J) Any two elements have a joint law. -/
  joint : ∀ X Y : P, Nonempty (JointLaw K mass const pair X Y)
  /-- (A) Addition is monotone. -/
  add_le_add : ∀ {X Y Z U : P}, X ≤ Y → Z ≤ U → X + Z ≤ Y + U
  /-- (S) The pairing is superadditive. -/
  pair_add_le : ∀ X Y Z : P, pair X Z + pair Y Z ≤ pair (X + Y) Z
  /-- (O) The pairing increases under sorting. -/
  pair_le_pair_inf_add_pair_sup : ∀ X Y Z U : P,
    pair X Y + pair Z U ≤ pair (X ⊓ Z) (Y ⊓ U) + pair (X ⊔ Z) (Y ⊔ U)

/-- The point `seg(X, Y, t) = (1 − τ)•X + τ•Y` with `τ = min(max(t, 0), 1)`
(HyperfiniteLengthCategoriesPartVI §0.17). -/
def seg {K : Type*} [Field K] [LinearOrder K] {P : Type*} [Add P] [SMul K P] (X Y : P) (t : K) :
    P :=
  (1 - min (max t 0) 1) • X + min (max t 0) 1 • Y

/-- *Weights* on a finite type: `wᵢ ≥ 0` and `∑ᵢ wᵢ = 1` (README, Conventions). -/
def IsWeights {K : Type*} [Field K] [LinearOrder K] {ι : Type*} [Fintype ι] (w : ι → K) : Prop :=
  (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1

namespace PairLawCone

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
  {P : Type*} [Lattice P] [Add P] [SMul K P]

/-- The element `0 = c(0)`. -/
def zero (C : PairLawCone K P) : P := C.const 0

/-- The trace `tr X = π(X, c(1))`. -/
def tr (C : PairLawCone K P) (X : P) : K := C.pair X (C.const 1)

/-- The shift `shift(X, a) = X + c(a)`. -/
def shift (C : PairLawCone K P) (X : P) (a : K) : P := X + C.const a

/-- The distance `d(X, Y) = √(π(X, X) + π(Y, Y) − 2π(X, Y))`. -/
def dist (C : PairLawCone K P) (X Y : P) : K :=
  C.sqrt (C.pair X X + C.pair Y Y - 2 * C.pair X Y)

/-- The hinge functional `owe(X, Y, a) = tr(shift(X, a) ⊔ Y) − tr Y`. -/
def owe (C : PairLawCone K P) (X Y : P) (a : K) : K := C.tr (C.shift X a ⊔ Y) - C.tr Y

/-- README 0.21: the *fidelity* `fid(w, X, Y) = (∑ᵢ wᵢ d(Y, Xᵢ)²)/2`. -/
def fid (C : PairLawCone K P) {ι : Type*} [Fintype ι] (w : ι → K) (X : ι → P) (Y : P) : K :=
  (∑ i, w i * C.dist Y (X i) ^ 2) / 2

/-- README 0.21(b): a *tariff* is a relation `rate(X, c)` between points and prices such that
prices are `≥ 0`, `rate(0, 0)`, `rate` is invariant under shifts, a point of a segment has a
price at most the interpolated price, and a meet and a join have prices of sum at most the sum of
the prices. -/
structure IsTariff (C : PairLawCone K P) (rate : P → K → Prop) : Prop where
  /-- Prices are nonnegative. -/
  nonneg : ∀ {X : P} {c : K}, rate X c → 0 ≤ c
  /-- `0` has the price `0`. -/
  zero : rate C.zero 0
  /-- Shift invariance. -/
  shift : ∀ {X : P} {c : K} (a : K), rate X c → rate (C.shift X a) c
  /-- Convexity along segments. -/
  seg : ∀ {X Y : P} {c e t : K}, 0 ≤ t → t ≤ 1 → rate X c → rate Y e →
    ∃ z, z ≤ (1 - t) * c + t * e ∧ rate (seg X Y t) z
  /-- Submodularity. -/
  inf_sup : ∀ {X Y : P} {c e : K}, rate X c → rate Y e →
    ∃ z z', z + z' ≤ c + e ∧ rate (X ⊓ Y) z ∧ rate (X ⊔ Y) z'

/-- README 0.21(c): `(Y, c)` is *best* for the tariff `rate`, the weights `w` and the inputs `X`
if `rate(Y, c)` and `c + fid(w, X, Y) ≤ e + fid(w, X, Z)` whenever `rate(Z, e)`. -/
def IsBest (C : PairLawCone K P) (rate : P → K → Prop) {ι : Type*} [Fintype ι] (w : ι → K)
    (X : ι → P) (Y : P) (c : K) : Prop :=
  rate Y c ∧ ∀ (Z : P) (e : K), rate Z e → c + C.fid w X Y ≤ e + C.fid w X Z

/-- README 0.22: a *stable update* for the weights `w` is a map `U : (ι → P) → P` that sends
the family `0` to `0`, takes traces to weighted means, is monotone in each input and does not
increase distances beyond their weighted mean. -/
structure IsStableUpdate (C : PairLawCone K P) {ι : Type*} [Fintype ι] (w : ι → K)
    (U : (ι → P) → P) : Prop where
  /-- `U(i ↦ 0) = 0`. -/
  map_zero : U (fun _ => C.zero) = C.zero
  /-- `tr U(X) = ∑ᵢ wᵢ tr Xᵢ`. -/
  tr_eq : ∀ X : ι → P, C.tr (U X) = ∑ i, w i * C.tr (X i)
  /-- `U` is monotone pointwise. -/
  mono : ∀ {X X' : ι → P}, (∀ i, X i ≤ X' i) → U X ≤ U X'
  /-- `d(U(X), U(X′)) ≤ ∑ᵢ wᵢ d(Xᵢ, X′ᵢ)`. -/
  dist_le : ∀ X X' : ι → P, C.dist (U X) (U X') ≤ ∑ i, w i * C.dist (X i) (X' i)

/-- README 0.21(c), (gap): if `(Y, c)` is best, then
`c + fid(w, X, Y) + d(Y, Z)²/2 ≤ e + fid(w, X, Z)` whenever `rate(Z, e)`. -/
theorem IsBest.gap {C : PairLawCone K P} {rate : P → K → Prop} (hrate : C.IsTariff rate)
    {ι : Type*} [Fintype ι] {w : ι → K} (hw : IsWeights w) {X : ι → P} {Y : P} {c : K}
    (hY : C.IsBest rate w X Y c) {Z : P} {e : K} (hZ : rate Z e) :
    c + C.fid w X Y + C.dist Y Z ^ 2 / 2 ≤ e + C.fid w X Z := sorry

/-- README 0.21(c), (unique): two best points for the same tariff, weights and inputs are
equal, with equal prices. -/
theorem IsBest.unique {C : PairLawCone K P} {rate : P → K → Prop} (hrate : C.IsTariff rate)
    {ι : Type*} [Fintype ι] {w : ι → K} (hw : IsWeights w) {X : ι → P} {Y Z : P} {c e : K}
    (hY : C.IsBest rate w X Y c) (hZ : C.IsBest rate w X Z e) : Z = Y ∧ e = c := sorry

/-- README 0.21(c), (trace): the trace of a best point is the weighted mean of the traces of the
inputs. -/
theorem IsBest.tr_eq {C : PairLawCone K P} {rate : P → K → Prop} (hrate : C.IsTariff rate)
    {ι : Type*} [Fintype ι] {w : ι → K} (hw : IsWeights w) {X : ι → P} {Y : P} {c : K}
    (hY : C.IsBest rate w X Y c) : C.tr Y = ∑ i, w i * C.tr (X i) := sorry

/-- README 0.21(c), (contraction): best points `Y` for the inputs `X` and `Z` for the inputs
`X′` satisfy `d(Y, Z) ≤ ∑ᵢ wᵢ d(Xᵢ, X′ᵢ)`. -/
theorem IsBest.dist_le {C : PairLawCone K P} {rate : P → K → Prop} (hrate : C.IsTariff rate)
    {ι : Type*} [Fintype ι] {w : ι → K} (hw : IsWeights w) {X X' : ι → P} {Y Z : P} {c e : K}
    (hY : C.IsBest rate w X Y c) (hZ : C.IsBest rate w X' Z e) :
    C.dist Y Z ≤ ∑ i, w i * C.dist (X i) (X' i) := sorry

/-- README 0.21(c), (order): if `Xᵢ ≤ X′ᵢ` for every `i`, best points `Y` for `X` and `Z` for
`X′` satisfy `Y ≤ Z`. -/
theorem IsBest.le_of_forall_le {C : PairLawCone K P} {rate : P → K → Prop}
    (hrate : C.IsTariff rate) {ι : Type*} [Fintype ι] {w : ι → K} (hw : IsWeights w)
    {X X' : ι → P} {Y Z : P} {c e : K} (hY : C.IsBest rate w X Y c)
    (hZ : C.IsBest rate w X' Z e) (hle : ∀ i, X i ≤ X' i) : Y ≤ Z := sorry

/-- README 0.22(a): if every family of inputs `X` has a best point `(U(X), price(X))` for a
tariff, then `U` is a stable update. -/
theorem isStableUpdate_of_isBest {C : PairLawCone K P} {rate : P → K → Prop}
    (hrate : C.IsTariff rate) {ι : Type*} [Fintype ι] {w : ι → K} (hw : IsWeights w)
    {U : (ι → P) → P} {price : (ι → P) → K} (hU : ∀ X, C.IsBest rate w X (U X) (price X)) :
    C.IsStableUpdate w U := sorry

/-- README 0.22(a): for any `w : ι → K`, a stable update moves shifts to the weighted mean shift,
`U(i ↦ shift(Xᵢ, aᵢ)) = shift(U(X), ∑ᵢ wᵢ aᵢ)`. -/
theorem IsStableUpdate.shift_eq {C : PairLawCone K P} {ι : Type*} [Fintype ι] {w : ι → K}
    {U : (ι → P) → P} (hU : C.IsStableUpdate w U) (X : ι → P) (a : ι → K) :
    U (fun i => C.shift (X i) (a i)) = C.shift (U X) (∑ i, w i * a i) := sorry

/-- README 0.22(a): `owe(U(X), U(Y), ∑ᵢ wᵢ aᵢ) ≤ ∑ᵢ wᵢ owe(Xᵢ, Yᵢ, aᵢ)` for a stable
update `U`, for any `w : ι → K`. -/
theorem IsStableUpdate.owe_le {C : PairLawCone K P} {ι : Type*} [Fintype ι] {w : ι → K}
    {U : (ι → P) → P} (hU : C.IsStableUpdate w U) (X Y : ι → P) (a : ι → K) :
    C.owe (U X) (U Y) (∑ i, w i * a i) ≤ ∑ i, w i * C.owe (X i) (Y i) (a i) := sorry

end PairLawCone

end TauCetiRoadmap.RestrictionToSynchronizedIntervals
