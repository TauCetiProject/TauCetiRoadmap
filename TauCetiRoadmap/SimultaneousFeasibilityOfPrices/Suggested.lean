module

public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Ring.Pi
public import Mathlib.Data.ZMod.Defs
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# Simultaneous feasibility of prices: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the README that are statable at the
pins, with the few definitions they need.

Stated here: the counting of slots by colour, for shapes over `ZMod m` (README 1.1(b),
`Shape.card_cell_le_of_injective`) and for a finite alphabet with a zero and at least two elements
for each colour (README 1.1(f), `card_colour_le_of_injective`), with the shapes and colour
projections these statements need (`Shape`, `colourProj`).

Not statable at the pins. Every other headline theorem of the README is a statement about tables:
real functions on queries, whose fourth entry is a test in the sense of
PressureLawsAndTaggedPackets §1.6 (a finite multiset of reads at real depths, with the relation
"can read" and the order on tests). Neither Mathlib nor Tau Ceti has these tests at the pins, and
the palettes, catalogs of tokens, blocks, bundles, the inventory contract, wallets and books are
built on them through a long chain of definitions; writing that chain here would be a long
encoding, not a simple definition.

* *Reduction to books* (README 4.14(d)): for every palette and every extra, if every book is
  solved, the contract holds. It lacks tests and queries, tables with the laws Invariant and Local
  (README 1.1(d), 1.3), tokens over a catalog of shapes (README 1.2), palettes (README 1.6), the
  contract with its tickets (README 1.7) and books with Quoted and Solved (README 4.14).
* *The threat of an unsolved book* (README 4.17(d)): a book that is not solved has a play whose
  earnings beat its height debts by at least its bulk divided by `G²` for every quoted table and
  every capped height function. Besides books it lacks the payoffs of trades, built on the prices
  of bundles (README 1.4, 1.7(e)), and baskets, plays and threats (README 4.17(c)).
* *Discrepancy through an execution* (README 5.20(d)): for wallets `w`, `w'`, `alt` and a stamp
  `s` with `Execution(w, a, b, k, i, w', alt, s)`, the discrepancy of the minted port against
  `k ⊔ i` at `w'` is bounded by that of `a` against `b` at `w`, the risk, twice the projection
  price at `alt` and the errors. It lacks wallets, whose table is a table on the wallet catalog
  (README 3.11), the prices `diff`, `minusK`, `proj` and the wires of a wallet, and Execution
  (README 3.12(c)).

The separation from the open negative orthant (README 4.16) is the first headline of
ConvexAnalysisAndDuality §1.5, alternatives for convex sets, and is stated among that roadmap's
signatures (`exists_simplex_dotProduct_nonneg` there).
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.SimultaneousFeasibilityOfPrices

/-! ## Layer 1: shapes, tokens, tables and the inventory contract -/

/-- README 1.1(a): a *shape* over the colours `C` and the modulus `m`. It has a finite type of
slots, each with a colour `cell s`, and an abelian group of signals with an action of the ring
`C → ℤ`, identified additively with the functions from the slots to `ZMod m` by `coord`, so that
`r : C → ℤ` acts at the slot `s` by multiplication by `r (cell s)`. Homomorphisms of shapes are
the `(C → ℤ)`-linear maps of signals. -/
structure Shape (C : Type*) (m : ℕ) where
  /-- The slots of the shape. -/
  Slot : Type*
  /-- The slots are finite. -/
  [fintypeSlot : Fintype Slot]
  /-- The colour of a slot. -/
  cell : Slot → C
  /-- The signals of the shape. -/
  Sig : Type*
  /-- The signals form an abelian group. -/
  [addCommGroupSig : AddCommGroup Sig]
  /-- The integer functions of the colour act on the signals. -/
  [moduleSig : Module (C → ℤ) Sig]
  /-- The coordinates of a signal, an additive bijection onto the functions from the slots to
  `ZMod m`. -/
  coord : Sig ≃+ (Slot → ZMod m)
  /-- An integer function of the colour acts slot by slot through the colour of the slot. -/
  coord_smul : ∀ (r : C → ℤ) (x : Sig) (s : Slot),
    coord (r • x) s = (r (cell s) : ZMod m) * coord x s

attribute [instance] Shape.fintypeSlot Shape.addCommGroupSig Shape.moduleSig

/-- README 1.1(b), counting: for a modulus `m > 1`, an injective homomorphism of shapes
`f : α → β` has, for every colour `c`, at most as many slots of colour `c` in `α` as in `β`.
OAI26lib, EllipticRank/Gems/Shape.lean (`Shape.card_le`). -/
theorem Shape.card_cell_le_of_injective {C : Type*} {m : ℕ} (hm : 1 < m) {α β : Shape C m}
    (f : α.Sig →ₗ[C → ℤ] β.Sig) (hf : Function.Injective f) (c : C) :
    Nat.card {s : α.Slot // α.cell s = c} ≤ Nat.card {s : β.Slot // β.cell s = c} := by
  sorry

/-- README 1.1(f): the colour projection `e_c` on the signals `(s : S) → A (col s)` of a finite
coloured set `S` with the alphabet `A c` for the colour `c`; it keeps the coordinates of colour
`c` and sets the others to zero. -/
def colourProj {C S : Type*} [DecidableEq C] (col : S → C) (A : C → Type*) [∀ c, Zero (A c)]
    (c : C) (x : (s : S) → A (col s)) : (s : S) → A (col s) :=
  fun s => if col s = c then x s else 0

/-- README 1.1(f), counting with a finite alphabet for each colour: let `A c` be a finite type
with a zero and at least two elements for every colour `c` (a finite abelian group with at least
two elements, for instance; only the zero is used), and `S`, `S'` finite coloured sets. If a map
`F` from the signals of `S` to those of `S'` is injective and commutes with every colour
projection (`F` is any map), then for every colour `c`, `S` has at most as many elements of
colour `c` as `S'`. -/
theorem card_colour_le_of_injective {C S S' : Type*} [DecidableEq C] [Finite S] [Finite S']
    (col : S → C) (col' : S' → C) (A : C → Type*) [∀ c, Zero (A c)] [∀ c, Finite (A c)]
    [∀ c, Nontrivial (A c)] (F : ((s : S) → A (col s)) → ((s' : S') → A (col' s')))
    (hF : Function.Injective F)
    (hcomm : ∀ c x, F (colourProj col A c x) = colourProj col' A c (F x)) (c : C) :
    Nat.card {s : S // col s = c} ≤ Nat.card {s' : S' // col' s' = c} := by
  sorry

end TauCetiRoadmap.SimultaneousFeasibilityOfPrices
