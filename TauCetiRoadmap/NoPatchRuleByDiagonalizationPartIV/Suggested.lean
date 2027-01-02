module

public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Order.Group.Unbundled.Abs
public import Mathlib.Algebra.Ring.Rat
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Int.Bitwise
public import Mathlib.Data.Nat.Log

/-!
# No patch rule by diagonalization, Part IV: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the simple definitions they need.
Tau Ceti has none of these objects, so nothing is imported from it.

Stated here:

* derivations are equations: bits derived in `k` steps are the value of a system of `k` equations
  with exactly one solution at every input (README 5.2, `EquationSystem.exists_of_derivable`);
* the slab theorem: a fast weighted enumeration with weights in `{-1, 0, 1}` is the value of a
  slab within size `(b + k + 6) ^ 4` and width `w + 10` (README 6.4, `exists_slab`);
* pairwise lifting: with helper words, agreement in every pair of columns with the accepted rows
  forces acceptance (README 7.2, `Presentation.exists_helpers_agreesPairwise_iff`), and one table
  of permissions read at short addresses decides it (README 7.3,
  `Presentation.exists_permissions`);
* the order of monomials, in a tower (README 8.1(a), `Grade.value_lt_value`) and at every scale
  (README 8.1(b), `Grade.scaleValue_lt_scaleValue`).

Every headline theorem of the README is statable at the pins and is stated here. The objects of
NoPatchRuleByDiagonalization that these statements use (scales, derivability, integer functions
read through their digits, presentations and their fastness, port maps, flows, areas, disks,
panels, local rules and their smallness, slabs and their values) are restated here as that
roadmap defines them in its §§1.3, 1.4, 2.1, 3.2 and 3.4; a roadmap file imports no other.

Not restated: the rules of derivation with their costs (README Layers 1–4), the equation systems
of fast presentations (README 5.3), grid realisations and their installation (README 6.1–6.3),
image tests and padding (README 7.4), grade arithmetic (README 8.2) and the Checks.
They are the README's targets on the way to the statements above.
-/

@[expose] public section

noncomputable section

open Classical

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIV

/-! ## Conventions: the objects of NoPatchRuleByDiagonalization -/

section BitLanguage

variable {X : Type*}

/-- Derivability with width `w` and cost `k` (NoPatchRuleByDiagonalization §1.4): at most `k`
steps, each adding a Boolean function of at most `max 4 w` bits at hand (those of `A`, the two
constant bits and the bits added before), bring every bit of `E` to hand. -/
def Derivable (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (E : Set (X → Bool)) : Prop :=
  ∃ g : List (X → Bool), g.length ≤ k ∧
    (∀ i : Fin g.length, ∃ (a : ℕ) (_ : a ≤ max 4 w) (arg : Fin a → X → Bool)
        (f : (Fin a → Bool) → Bool),
        (∀ j, arg j ∈ A ∨ (∃ b : Bool, arg j = fun _ => b) ∨ arg j ∈ g.take i) ∧
          g.get i = fun x => f fun j => arg j x) ∧
    ∀ e ∈ E, e ∈ A ∨ (∃ b : Bool, e = fun _ => b) ∨ e ∈ g

/-- An integer-valued function is derivable when each of its two's-complement digits
`⌊z / 2 ^ i⌋ mod 2` is, each by its own derivation (NoPatchRuleByDiagonalization §1.4). -/
def IntDerivable (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (z : X → ℤ) : Prop :=
  ∀ i : ℕ, Derivable w A k {fun x => (z x).testBit i}

/-- A presentation of a set `Y` (NoPatchRuleByDiagonalization §1.4): an injective map
`Y → {0, 1} ^ I` with `I` finite. -/
structure Presentation (Y : Type*) where
  /-- The finite index set `I`. -/
  Index : Type
  [fintype : Fintype Index]
  /-- The map `Y → {0, 1} ^ I`. -/
  bits : Y → Index → Bool
  injective : Function.Injective bits

attribute [instance] Presentation.fintype

namespace Presentation

variable {Y : Type*} (c : Presentation Y)

/-- The code bits of `c`: the coordinates `y ↦ c(y)_i`, read as bits on `Y`. -/
def bitSet : Set (Y → Bool) :=
  Set.range fun i y => c.bits y i

/-- Fastness with width `w` and cost `k` (NoPatchRuleByDiagonalization §1.4): length at most `k`,
and the indicator of the image of `c` (its test) derivable from the coordinate bits of the words
with width `w` and cost `k`. -/
def Fast (w k : ℕ) : Prop :=
  Fintype.card c.Index ≤ k ∧
    Derivable w (Set.range fun (i : c.Index) (u : c.Index → Bool) => u i) k
      {fun u => decide (u ∈ Set.range c.bits)}

end Presentation

end BitLanguage

/-! ## Layer 5: Derivations as equation systems -/

namespace EquationSystem

/-- A reference of an equation system with inputs `I` and `k` unknowns (README 5.1): a constant,
an input or an unknown. -/
abbrev Ref (I : Type*) (k : ℕ) : Type _ := Bool ⊕ I ⊕ Fin k

/-- The value of a reference at the inputs `u` and the unknowns `t`. -/
def read {I : Type*} {k : ℕ} (u : I → Bool) (t : Fin k → Bool) : Ref I k → Bool :=
  Sum.elim id (Sum.elim u t)

end EquationSystem

/-- An equation system with inputs `I`, outputs `J`, width `w` and `k` unknowns (README 5.1): for
each unknown a Boolean function of `max 4 w` arguments and its `max 4 w` argument references, an
output reference for each output, and a map `τ` such that at every input `u` the unknowns `t`
solve the equations `t_j = op_j(arguments read at (u, t))` exactly when `t = τ(u)`. -/
structure EquationSystem (I J : Type*) (w k : ℕ) where
  /-- The argument references of each unknown. -/
  arg : Fin k → Fin (max 4 w) → EquationSystem.Ref I k
  /-- The Boolean function of each unknown. -/
  op : Fin k → (Fin (max 4 w) → Bool) → Bool
  /-- The reference of each output. -/
  out : J → EquationSystem.Ref I k
  /-- The solution `τ(u)`. -/
  solution : (I → Bool) → Fin k → Bool
  /-- At every input the equations have exactly one solution, `τ(u)`. -/
  solution_iff : ∀ u t, t = solution u ↔
    ∀ j, t j = op j fun a => EquationSystem.read u t (arg j a)

/-- The value of an equation system at the input `u`: its outputs read at `(u, τ(u))`. -/
def EquationSystem.value {I J : Type*} {w k : ℕ} (S : EquationSystem I J w k) (u : I → Bool)
    (j : J) : Bool :=
  EquationSystem.read u (S.solution u) (S.out j)

/-- **Derivations are equations** (README 5.2). Let `x : X → {0, 1} ^ I` be such that every bit of
`A` is a coordinate `σ ↦ x(σ)_i`, and let `y : X → {0, 1} ^ J` have every coordinate in `E`, where
`E` is derivable from `A` with width `w` and cost `k`. Then some equation system with inputs `I`,
outputs `J`, width `w` and `k` unknowns has value `y(σ)` at `x(σ)` for every `σ`. -/
theorem EquationSystem.exists_of_derivable {X I J : Type*} {w k : ℕ} {A E : Set (X → Bool)}
    (h : Derivable w A k E) (x : X → I → Bool) (hx : A ⊆ Set.range fun i σ => x σ i)
    (y : X → J → Bool) (hy : ∀ j, (fun σ => y σ j) ∈ E) :
    ∃ S : EquationSystem I J w k, ∀ σ, S.value (x σ) = y σ := by
  sorry

/-! ## Layer 6: Grid realisations and the slab theorem -/

/-- A port map on `V` (NoPatchRuleByDiagonalization Layer 2): an involution of the darts
`V × {0, 1, 2, 3}`; a dart it fixes is a stub. -/
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  involutive : Function.Involutive partner

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- Connectedness: any two vertices are joined by a chain of vertices, each holding a dart whose
partner lies at the next. -/
def Connected : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a b => ∃ i, (G.partner (a, i)).1 = b) v v'

/-- A flow exposed on a list `b` of darts, with values in `ℚ²` (NoPatchRuleByDiagonalization
§2.1): the four values at every vertex sum to `0`, and `u(d') = -u(d)` for every dart `d` not in
`b` with partner `d'`. -/
def IsFlow (b : List (V × Fin 4)) (u : V × Fin 4 → ℚ × ℚ) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ b → u (G.partner d) = -u d

end PortMap

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁`. -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p) = Σ_{i < j} wedge(p_i, p_j)` (NoPatchRuleByDiagonalization, Conventions). -/
def area : List (ℚ × ℚ) → ℚ
  | [] => 0
  | p :: l => (l.map (wedge p)).sum + area l

/-- The total area of an assignment of vectors to the darts of a finite set: the sum over the
vertices of the areas of their four values in port order. -/
def totalArea {V : Type*} [Fintype V] (u : V × Fin 4 → ℚ × ℚ) : ℚ :=
  ∑ v, area [u (v, 0), u (v, 1), u (v, 2), u (v, 3)]

namespace PortMap

variable {V : Type*} [Fintype V] (G : PortMap V)

/-- `G` is a disk along `b` (NoPatchRuleByDiagonalization §2.1): every flow exposed on `b` has
total area the area of its list of values along `b`. -/
def IsDisk (b : List (V × Fin 4)) : Prop :=
  ∀ u, G.IsFlow b u → totalArea u = area (b.map u)

/-- `(G, terminal)` is a panel with `b` terminals (NoPatchRuleByDiagonalization §2.1): `G` is
connected, each `i < b` is the terminal of exactly one vertex `r_i`, the dart at the port `0` of
every vertex with a terminal is a stub, and `G` is a disk along `(r_0, 0), …, (r_(b-1), 0)`. -/
def IsPanel {b : ℕ} (terminal : V → Option (Fin b)) : Prop :=
  G.Connected ∧ (∀ i, ∃! v, terminal v = some i) ∧
    (∀ v, terminal v ≠ none → G.partner (v, 0) = (v, 0)) ∧
    ∀ r : Fin b → V, (∀ i, terminal (r i) = some i) → G.IsDisk (List.ofFn fun i => (r i, 0))

end PortMap

/-- A local rule (NoPatchRuleByDiagonalization §3.2): finitely many states, a message (a pair of
natural numbers) for every state and port, and an integer weight for every state. -/
structure LocalRule where
  /-- The states. -/
  State : Type
  [fintype : Fintype State]
  /-- The message of a state at a port. -/
  message : State → Fin 4 → ℕ × ℕ
  /-- The weight of a state. -/
  weight : State → ℤ

attribute [instance] LocalRule.fintype

/-- Smallness at width `w` (NoPatchRuleByDiagonalization §3.2): at most `2 ^ w` states, both
numbers of every message below `2 ^ w`, and every weight in `{-1, 0, 1}`. -/
def LocalRule.Small (ρ : LocalRule) (w : ℕ) : Prop :=
  Fintype.card ρ.State ≤ 2 ^ w ∧
    (∀ y i, (ρ.message y i).1 < 2 ^ w ∧ (ρ.message y i).2 < 2 ^ w) ∧
      ∀ y, ρ.weight y ∈ ({-1, 0, 1} : Set ℤ)

/-- A slab with `b` terminals (NoPatchRuleByDiagonalization §3.4): a panel with `b` terminals with
a local rule at each vertex and a bit for every state at every vertex. -/
structure Slab (b : ℕ) where
  /-- The vertices. -/
  V : Type
  [fintype : Fintype V]
  /-- The port map. -/
  map : PortMap V
  /-- The terminal of each vertex, if any. -/
  terminal : V → Option (Fin b)
  isPanel : map.IsPanel terminal
  /-- The local rules. -/
  rule : V → LocalRule
  /-- The bit of each state at each vertex. -/
  bit : ∀ v, (rule v).State → Bool

attribute [instance] Slab.fintype

namespace Slab

variable {b : ℕ} (S : Slab b)

/-- The value of a slab at `x ∈ {0, 1} ^ b` (NoPatchRuleByDiagonalization §3.4): the sum of the
products of the weights over the choices of a state at every vertex such that the message at the
partner of every dart is the swap of the message at the dart and every terminal vertex `r_i` is in
a state with bit `x_i`. -/
def value (x : Fin b → Bool) : ℤ :=
  ∑ y : (∀ v, (S.rule v).State),
    if (∀ d : S.V × Fin 4,
          (S.rule (S.map.partner d).1).message (y (S.map.partner d).1) (S.map.partner d).2 =
            ((S.rule d.1).message (y d.1) d.2).swap) ∧
        ∀ v i, S.terminal v = some i → S.bit v (y v) = x i
    then ∏ v, (S.rule v).weight (y v) else 0

/-- A slab is within size `n` and width `w` when it has at most `n` vertices and all its rules are
small at width `w` (NoPatchRuleByDiagonalization §3.4). -/
def Within (n w : ℕ) : Prop :=
  Fintype.card S.V ≤ n ∧ ∀ v, (S.rule v).Small w

end Slab

/-- **The slab theorem** (README 6.4). Let `c` present `α` and be fast with width `w` and cost `k`,
let every bit of `lab : α → {0, 1} ^ b` be derivable with width `w` and cost `k` from the code bits
of `c`, and let `γ : α → ℤ` be derivable with width `w` and cost `k` from them, with `|γ| ≤ 1`.
Then some slab with `b` terminals, within size `(b + k + 6) ^ 4` and width `w + 10`, has value
`Σ_{a : lab a = x} γ a` at every `x ∈ {0, 1} ^ b`. -/
theorem exists_slab {α : Type*} (c : Presentation α) {w k b : ℕ} (hc : c.Fast w k)
    (lab : α → Fin b → Bool) (hlab : ∀ j, Derivable w c.bitSet k {fun a => lab a j})
    (γ : α → ℤ) (hγ : IntDerivable w c.bitSet k γ) (hγ1 : ∀ a, |γ a| ≤ 1) :
    ∃ S : Slab b, S.Within ((b + k + 6) ^ 4) (w + 10) ∧
      ∀ x, S.value x = ∑ᶠ (a : α) (_ : lab a = x), γ a := by
  sorry

/-! ## Layer 7: Pairwise lifting and permissions -/

/-- Pairwise agreement (README 7.1): the row `x` agrees pairwise with `R` for the table
`t ↦ table t` when for all columns `i, j` (`i = j` allowed) some `t` with `R t` has
`table t i = x i` and `table t j = x j`. -/
def AgreesPairwise {Ξ K A : Type*} (R : Ξ → Prop) (table : Ξ → K → A) (x : K → A) : Prop :=
  ∀ i j, ∃ t, R t ∧ table t i = x i ∧ table t j = x j

namespace Presentation

variable {Ξ : Type*} (c : Presentation Ξ)

/-- The row `V(x, y)` of README 7.2: the bit `c(x)_i` repeated `q` times at the column `i` of the
index set of `c`, and the helper word `y_l` at the column `l < k`. -/
def row {k q : ℕ} (x : Ξ) (y : Fin k → Fin q → Bool) : c.Index ⊕ Fin k → Fin q → Bool :=
  Sum.elim (fun i _ => c.bits x i) y

/-- **Pairwise lifting** (README 7.2). Let `R` on `Ξ` be derivable with width `w` and cost `k`
from the code bits of `c`, let `max 4 w ≤ q`, and let the set of columns `I ⊔ {0, …, k - 1}` be
nonempty. Then there are helper words `H : Ξ → ({0, 1} ^ q) ^ k` such that, for the table
`t ↦ V(t, H t)`, the row `V(x, y)` agrees pairwise with `R` if and only if `R x` and `H x = y`. -/
theorem exists_helpers_agreesPairwise_iff {w k q : ℕ} {R : Ξ → Prop}
    (hR : Derivable w c.bitSet k {fun x => decide (R x)}) (hq : max 4 w ≤ q)
    (hK : Nonempty (c.Index ⊕ Fin k)) :
    ∃ H : Ξ → Fin k → Fin q → Bool, ∀ x y,
      AgreesPairwise R (fun t => c.row t (H t)) (c.row x y) ↔ R x ∧ H x = y := by
  sorry

/-- The request at the address `i` (README 7.3): the word of length `n` holding, at the positions
`pos`, the binary digits of `i` and the two words of `V(x, y)` at the pair of columns numbered `i`
by `pair`, and `0` elsewhere. -/
def request {k q n : ℕ}
    (pair : Fin ((Fintype.card c.Index + k) ^ 2) ≃ (c.Index ⊕ Fin k) × (c.Index ⊕ Fin k))
    (pos : Fin (Nat.clog 2 ((Fintype.card c.Index + k) ^ 2)) ⊕ Fin q ⊕ Fin q ↪ Fin n)
    (x : Ξ) (y : Fin k → Fin q → Bool) (i : Fin ((Fintype.card c.Index + k) ^ 2)) :
    Fin n → Bool :=
  Function.extend pos
    (Sum.elim (fun j => (i : ℕ).testBit j) (Sum.elim (c.row x y (pair i).1) (c.row x y (pair i).2)))
    fun _ => false

/-- **Permissions at short addresses** (README 7.3). In the setting of
`exists_helpers_agreesPairwise_iff`, let moreover `k ≥ 1`, number the `(len c + k) ^ 2` ordered
pairs of columns by `pair`, and place the `⌈log₂ ((len c + k) ^ 2)⌉ + 2 q` bits of a request at any
distinct positions `pos` among `n`. Then there are a table of permissions `P : {0, 1} ^ n → {0, 1}`
and helper words `H` such that `P` accepts every request of `(x, y)` if and only if `R x` and
`H x = y`. -/
theorem exists_permissions {w k q n : ℕ} {R : Ξ → Prop}
    (hR : Derivable w c.bitSet k {fun x => decide (R x)}) (hq : max 4 w ≤ q) (hk : 0 < k)
    (pair : Fin ((Fintype.card c.Index + k) ^ 2) ≃ (c.Index ⊕ Fin k) × (c.Index ⊕ Fin k))
    (pos : Fin (Nat.clog 2 ((Fintype.card c.Index + k) ^ 2)) ⊕ Fin q ⊕ Fin q ↪ Fin n) :
    ∃ (P : (Fin n → Bool) → Bool) (H : Ξ → Fin k → Fin q → Bool), ∀ x y,
      (∀ i, P (c.request pair pos x y i) = true) ↔ R x ∧ H x = y := by
  sorry

end Presentation

/-! ## Layer 8: Grades and the order of monomials -/

/-- A grade `(n, b, t, e) ∈ ℕ⁴` (README 8.1), naming the monomial `e · T ^ t · B ^ b · N ^ n`. -/
structure Grade where
  /-- The exponent of `N`. -/
  n : ℕ
  /-- The exponent of `B`. -/
  b : ℕ
  /-- The exponent of `T`. -/
  t : ℕ
  /-- The coefficient. -/
  e : ℕ

namespace Grade

/-- The value `e · T ^ t · B ^ b · N ^ n` of a grade at natural numbers `T`, `B`, `N`
(README 8.1). -/
def value (g : Grade) (T B N : ℕ) : ℕ := g.e * T ^ g.t * B ^ g.b * N ^ g.n

/-- The grade `g` precedes `g'` below `h` (README 8.1): `e' ≥ 1`, and `e = 0`; or `n < n'` with
`b < h`, `t < h` and `e ≤ h`; or `n = n'` and `b < b'` with `t < h` and `e ≤ h`; or `n = n'`,
`b = b'` and `t < t'` with `e ≤ h`; or `n = n'`, `b = b'`, `t = t'` and `e < e'`. -/
def Precedes (h : ℕ) (g g' : Grade) : Prop :=
  1 ≤ g'.e ∧
    (g.e = 0 ∨ (g.n < g'.n ∧ g.b < h ∧ g.t < h ∧ g.e ≤ h) ∨
      (g.n = g'.n ∧ g.b < g'.b ∧ g.t < h ∧ g.e ≤ h) ∨
      (g.n = g'.n ∧ g.b = g'.b ∧ g.t < g'.t ∧ g.e ≤ h) ∨
      (g.n = g'.n ∧ g.b = g'.b ∧ g.t = g'.t ∧ g.e < g'.e))

/-- **The order of monomials in a tower** (README 8.1(a)). If `h < T`, `T ^ h ≤ B` and
`B ^ h ≤ N`, and `g` precedes `g'` below `h`, then the value of `g` is smaller than that of
`g'`. -/
theorem value_lt_value {h T B N : ℕ} (hT : h < T) (hB : T ^ h ≤ B) (hN : B ^ h ≤ N)
    {g g' : Grade} (hg : g.Precedes h g') : g.value T B N < g'.value T B N := by
  sorry

end Grade

/-- A scale (NoPatchRuleByDiagonalization §1.3): natural numbers `f` and `T` with
`10 ^ 5000 ≤ f < T` and `T ^ f < 2 ^ T`. -/
structure Scale where
  /-- The auxiliary parameter `f`. -/
  f : ℕ
  /-- The number of rounds `T`. -/
  T : ℕ
  le_f : 10 ^ 5000 ≤ f
  f_lt_T : f < T
  pow_lt : T ^ f < 2 ^ T

/-- `B(i) = 2 ^ (i T)`. -/
def Scale.B (s : Scale) (i : ℕ) : ℕ := 2 ^ (i * s.T)

/-- `N = 2 ^ B(10⁶)`. -/
def Scale.N (s : Scale) : ℕ := 2 ^ s.B (10 ^ 6)

/-- The value `e · T ^ t · B(b) · N ^ n` of a grade at a scale (README 8.1). -/
def Grade.scaleValue (g : Grade) (s : Scale) : ℕ := g.e * s.T ^ g.t * s.B g.b * s.N ^ g.n

/-- **The order of monomials at a scale** (README 8.1(b)). If `g` precedes `g'` below
`h = 10 ^ 5000`, then at every scale the value of `g` is smaller than that of `g'`. -/
theorem Grade.scaleValue_lt_scaleValue (s : Scale) {g g' : Grade}
    (hg : g.Precedes (10 ^ 5000) g') : g.scaleValue s < g'.scaleValue s := by
  sorry

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIV

