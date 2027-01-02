module

public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Order.Ring.Unbundled.Rat
public import Mathlib.Order.Fin.Basic

/-!
# Arithmetic tensor product formula, part IV: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, with the
few definitions they need.

Stated here:

* the cut of a balance certificate (README 2.2(i), `HasBalance.cut`), with z-closeness of
  rationals (README 2.1, `Close`) and balance certificates (README 2.2, `HasBalance`);
* the mirror network on `2 ^ h` positions, run on records compared through a key into a linear
  order, rearranges them and sorts the keys (README 4.1(i), `runLayers_mirrorLayers_sorts`), with
  its layers (`layerStep`) and the merge and the network as lists of layers (`mergeLayers`,
  `mirrorLayers`, run by `runLayers`).

Not statable at the pins:

* exact deployment (README 9.4): at every scale one taggable worker realises every task through
  a plan. Taggable workers, plans and tasks are defined through gate counts of maps between
  encoded types (README 3.1), that is, derivations over the binary Boolean basis
  (BooleanCircuitsAndBitArithmetic 1.5) of the pin bits of records encoded field by field.
  Neither Mathlib nor the pinned Tau Ceti has Boolean circuits or derivations, and a roadmap file
  cannot import another roadmap's; stating the theorem here would mean restating those circuits
  and a bit layout for each record of README 6.1, 6.2 and 9.1;
* the stamp class (README 10.3 and 10.4): its quotes range over the dual-test prices of
  ArithmeticTensorPricesPartII 8.4, which neither Mathlib nor the pinned Tau Ceti defines, and
  its forms carry the same gate counts.

The soundness of payments (README 5.2) and the four classes of the induction (README 8.1) are
statements of this roadmap proved in later parts of the family; they are not headline theorems
of this roadmap and are not stated here. The other targets of the README are not restated here.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV

open Finset

/-! ## Layer 2: two errors -/

/-- README 2.1(a): for `z : ℕ`, the rational `x` is `z`-close to `y` when
`|x − y − 2^z·d| ≤ 2^(−z)` for some integer `d`. -/
def Close (z : ℕ) (x y : ℚ) : Prop :=
  ∃ d : ℤ, |x - y - 2 ^ z * d| ≤ ((2 : ℚ) ^ z)⁻¹

/-- README 2.2(b): `f` has a balance certificate of rates `(L, H)` and mass `m` with counters
`lo`, `hi`. The low clause: for every `c : ℤ` and every test `t` with `|t l| ≤ 2^(c + L·l)`,
`|Σ_i f i · t (lo i)| ≤ 2^(c + m)`. The high clause: for every `c : ℤ` and every test `t` with
`t l u ∈ 2^(c − H·u)·ℤ`, `Σ_i f i · t (lo i) (hi i) ∈ 2^(c − L·m)·ℤ`. -/
def HasBalance {I : Type*} [Fintype I] (L H m : ℕ) (f : I → ℚ) (lo hi : I → ℕ) : Prop :=
  (∀ (c : ℤ) (t : ℕ → ℚ), (∀ l, |t l| ≤ (2 : ℚ) ^ (c + ((L * l : ℕ) : ℤ))) →
      |∑ i, f i * t (lo i)| ≤ (2 : ℚ) ^ (c + (m : ℤ))) ∧
    ∀ (c : ℤ) (t : ℕ → ℕ → ℚ),
      (∀ l u, ∃ k : ℤ, t l u = (2 : ℚ) ^ (c - ((H * u : ℕ) : ℤ)) * k) →
        ∃ k : ℤ, ∑ i, f i * t (lo i) (hi i) = (2 : ℚ) ^ (c - ((L * m : ℕ) : ℤ)) * k

/-- README 2.2(i), the cut: if `f` has a balance certificate of rates `(L, H)` and mass `m`,
`z + m ≤ L·(b + 1)` and `z + L·m ≤ H·(b + 1)`, then `Σ_i f i` is `z`-close to the sum of the
`f i` over the `i` with `lo i ≤ b` and `hi i ≤ b`. Locator: OAI26lib,
HeckeWeil/Flats/Balance.lean (Balance.cut). -/
theorem HasBalance.cut {I : Type*} [Fintype I] {L H m : ℕ} {f : I → ℚ} {lo hi : I → ℕ}
    (hf : HasBalance L H m f lo hi) {b z : ℕ} (hlow : z + m ≤ L * (b + 1))
    (hhigh : z + L * m ≤ H * (b + 1)) :
    Close z (∑ i, f i) (∑ i ∈ univ.filter (fun i ↦ lo i ≤ b ∧ hi i ≤ b), f i) :=
  sorry

/-! ## Layer 4: sorting and batched lookup -/

/-- README 4.1(a): the partner `i ⊕ m` (bitwise exclusive or) of a position `i < 2^h` in a
layer of mask `m < 2^h`; a mask `m ≥ 2^h`, which no layer of the network has, pairs nothing. -/
def partner (h m : ℕ) (i : Fin (2 ^ h)) : Fin (2 ^ h) :=
  if hm : m < 2 ^ h then ⟨i.val ^^^ m, Nat.xor_lt_two_pow i.isLt hm⟩ else i

/-- README 4.1(a): the layer of bit `b` and mask `m` (the pair `bm = (b, m)`) on records compared
by a relation `r`. The records at `i` and at its partner are exchanged unless the one at the
position whose bit `b` is `0` is `r`-below the other. -/
def layerStep {R : Type*} (r : R → R → Prop) [DecidableRel r] (h : ℕ) (bm : ℕ × ℕ)
    (x : Fin (2 ^ h) → R) : Fin (2 ^ h) → R := fun i ↦
  if i.val.testBit bm.1 then
    if r (x (partner h bm.2 i)) (x i) then x i else x (partner h bm.2 i)
  else
    if r (x i) (x (partner h bm.2 i)) then x i else x (partner h bm.2 i)

/-- README 4.1(a): the merge `M_j` as its list of layers `(bit, mask)`: `M_0` is empty and
`M_(j+1)` is the layer of bit `j` and mask `2^j` followed by `M_j`. -/
def mergeLayers : ℕ → List (ℕ × ℕ)
  | 0 => []
  | j + 1 => (j, 2 ^ j) :: mergeLayers j

/-- README 4.1(a): the mirror network `N_h` as its list of layers: `N_0` is empty and `N_(h+1)`
is `N_h`, then the layer of bit `h` and mask `2^(h+1) − 1`, then `M_h`. A layer of bit `b < h`
and mask `m < 2^h` acts on both halves of `2^(h+1)` positions at once. -/
def mirrorLayers : ℕ → List (ℕ × ℕ)
  | 0 => []
  | h + 1 => mirrorLayers h ++ (h, 2 ^ (h + 1) - 1) :: mergeLayers h

/-- README 4.1(a): run a list of layers on records, from the first. -/
def runLayers {R : Type*} (r : R → R → Prop) [DecidableRel r] (h : ℕ) (ls : List (ℕ × ℕ))
    (x : Fin (2 ^ h) → R) : Fin (2 ^ h) → R :=
  ls.foldl (fun y bm ↦ layerStep r h bm y) x

/-- README 4.1(i): for every map `κ` from records to a linear order, the mirror network on
`2 ^ h` positions, comparing records through `κ`, rearranges the records by a permutation of the
positions, and the values of `κ` on its output are nondecreasing. The monotonicity is the
sorting theorem of the mirror form, BooleanCircuitsAndBitArithmetic 8.4, read through `κ`; the
layers acting on records and the permutation of the records are this roadmap's. Locator:
OAI26lib, HeckeWeil/Flats/Sort/Pass.lean (network, sorted). -/
theorem runLayers_mirrorLayers_sorts {R β : Type*} [LinearOrder β] (κ : R → β) (h : ℕ)
    (x : Fin (2 ^ h) → R) :
    (∃ π : Equiv.Perm (Fin (2 ^ h)),
        runLayers (fun a b ↦ κ a ≤ κ b) h (mirrorLayers h) x = x ∘ π) ∧
      Monotone (κ ∘ runLayers (fun a b ↦ κ a ≤ κ b) h (mirrorLayers h) x) :=
  sorry

end TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV
