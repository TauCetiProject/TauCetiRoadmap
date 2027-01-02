module

public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Int.Bitwise
public import Mathlib.Data.Nat.Log
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# No patch rule by diagonalization, part IX: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the definitions they need. Tau Ceti
has none of these objects, so nothing is imported from it.

Stated here, for a reading `φ` that is dyadic or modulo an integer `m ≥ 2`:

* phase A (README 11.1, `phaseA_of_compressionProperty`): given the classes of sparse minors and
  of mesoscopic separators, the compression property implies phase A;
* graded arithmetic (README 1.3): (GA) holds at every cubic budget
  (`gradedArithmeticAt_of_isCubicBudget`);
* the mesoscopic separator (README 3.3, `msClass_of_gaClass`): given (GA), the class (MS) holds;
* the soup of a cut (README 5.4): for a regular loom, a separator scheme and an injective naming
  of the labels, the soup of the cut has the loom's value at every input in every reading
  (`Loom.value_soupOfCut`), and it is small of type A at the mesoscopic constants
  (`Loom.smallA_soupOfCut`).

The objects of NoPatchRuleByDiagonalization (readings, nearness, scales, the bit language, port
maps, panels and cuts, soups and hosts, sockets, kits, configurations, cost gates, bundle values,
slabs, compressions, the compression property, looms and phase A) and of
PlanarPricesInPositiveCharacteristic §2.2 (environments and tests, limited and sparse maps,
separator schemes, amounts and the classes (SR), (GA) and (MS)) that these statements use are
restated here as those roadmaps define them; a roadmap file cannot import another. A kit here has
no heat: every definition of a compression forgets it (NoPatchRuleByDiagonalization §3.3).

The other targets of the README are steps of the routes to these theorems and are stated in the
README only: the budget inequalities of Layer 0; the growth of the fuels and the rules of grades
(README 1.1, 1.2); the presentations and grades of the separator tests (README 2.1, 2.2); the
cheap separator and the mesoscopic budget (README 3.1, 3.2); socket charges (README Layer 4); the
count of values of a connected partition and the validity and general bounds of the soup of a cut
(README 5.2, 5.4(i) and (iv)); buses, deals and the value of the loom of a bus (README Layer 6);
weaving (README Layer 7); the host as a slab and the loom of a compression (README Layer 8); the
costs of the loom of a small bus and of the soup of a fast loom (README Layers 9 and 10); and the
Checks. Two headline statements of the README follow in one step from those stated here and are
not restated: the class (GA) itself (README 1.3), from `gradedArithmeticAt_of_isCubicBudget`, as
every budget is cubic; and phase A given sparse minors alone (README 11.2), from that class,
`msClass_of_gaClass` and `phaseA_of_compressionProperty`. Every headline theorem of the README is
statable at the pins.
-/

@[expose] public section

noncomputable section

open Classical

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIX

/-! ## Conventions: readings and scales -/

/-- A reading (NoPatchRuleByDiagonalization §1.1): the dyadic reading, or the reading modulo an
integer `m ≥ 2`. -/
inductive Reading
  /-- The dyadic reading: exponent weights `2 ^ e`, modulus `2`. -/
  | dyadic
  /-- The reading modulo `m`: exponent weights `[e = 0]`, modulus `m`. -/
  | modulo (m : ℕ) (hm : 2 ≤ m)

namespace Reading

/-- The exponent weight `ω_φ(e)`: `2 ^ e` in the dyadic reading and `[e = 0]` modulo `m`. -/
def weight : Reading → ℤ → ℝ
  | dyadic, e => (2 : ℝ) ^ e
  | modulo _ _, e => if e = 0 then 1 else 0

/-- The modulus `μ_φ`: `2` in the dyadic reading and `m` modulo `m`. -/
def modulus : Reading → ℕ
  | dyadic => 2
  | modulo m _ => m

/-- Nearness in a reading (NoPatchRuleByDiagonalization §1.2): `u` is `ε`-near `u'` when
`|u - u' - μ_φ z| ≤ ε` for some integer `z`. -/
def Near (φ : Reading) (ε u u' : ℝ) : Prop :=
  ∃ z : ℤ, |u - u' - (φ.modulus : ℝ) * z| ≤ ε

end Reading

/-- `err(n) = 2 ^ (-n)`. -/
def err (n : ℕ) : ℝ := (2 : ℝ) ^ (-(n : ℤ))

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

namespace Scale

variable (s : Scale)

/-- `B(i) = 2 ^ (i T)`. -/
def B (i : ℕ) : ℕ := 2 ^ (i * s.T)

/-- `L = B(10⁶)`, the length of a processor's word. -/
def L : ℕ := s.B (10 ^ 6)

/-- `N = 2 ^ L`, the number of processors. -/
def N : ℕ := 2 ^ s.L

/-- `n = B(10 ^ 1000)`, the number of bits on a cable. -/
def n : ℕ := s.B (10 ^ 1000)

/-- `D = N ^ 2`, the largest pin. -/
def D : ℕ := s.N ^ 2

/-- A processor: a word in `{0, 1} ^ L`. -/
abbrev Processor : Type := Fin s.L → Bool

/-- An input: a bit at every processor. -/
abbrev Input : Type := s.Processor → Bool

/-- The neighbour of `p` across the coordinate `j`: `p` with the bit at `j` changed. -/
def neighbour (p : s.Processor) (j : Fin s.L) : s.Processor :=
  Function.update p j (!p j)

/-- Cable contents of a processor: `n` bits on each of its `L` cables. -/
abbrev Cables : Type := Fin s.L → Fin s.n → Bool

/-- A wiring: the two ends of every cable read its bits in opposite orders. -/
def IsWiring (c : s.Processor → s.Cables) : Prop :=
  ∀ p j k, c p j k = c (s.neighbour p j) j k.rev

/-- The `L + 1` bits of a processor with its bit. -/
def inputBits : Set (s.Processor × Bool → Bool) :=
  Set.range (fun (j : Fin s.L) (pb : s.Processor × Bool) => pb.1 j) ∪ {fun pb => pb.2}

/-- The bits of the argument `(p, β, i, c)` of a host: the `L` bits of `p`, the bit `β`, the
binary digits of the pin `i` (`Nat.clog 2 (D + 1)` of them) and the `L · n` bits of `c`. -/
def argumentBits : Set (s.Processor × Bool × Fin (s.D + 1) × s.Cables → Bool) :=
  Set.range (fun (j : Fin s.L) a => a.1 j) ∪ {fun a => a.2.1} ∪
    Set.range (fun (i : Fin (Nat.clog 2 (s.D + 1))) a => (a.2.2.1 : ℕ).testBit i) ∪
    Set.range (fun (jk : Fin s.L × Fin s.n) a => a.2.2.2 jk.1 jk.2)

end Scale

/-! ## Conventions: the bit language -/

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

/-- An integer-valued function is derivable when each of its two's-complement digits is, each by
its own derivation. -/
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

variable {Y Z : Type*} (P : Presentation Y)

/-- The presentation bits: the `I` coordinates read as bits on `Y`. -/
def bitSet : Set (Y → Bool) :=
  Set.range fun i y => P.bits y i

/-- Fastness: length at most `k`, and the indicator of the image derivable from the coordinate bits
with width `w` and cost `k`. -/
def Fast (w k : ℕ) : Prop :=
  Fintype.card P.Index ≤ k ∧
    Derivable w (Set.range fun (i : P.Index) (u : P.Index → Bool) => u i) k
      {fun u => decide (u ∈ Set.range P.bits)}

/-- Easy functions: every presentation bit of `g` is derivable with width `w` and cost `k` from
`A`. -/
def Easy (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (g : X → Y) : Prop :=
  ∀ i : P.Index, Derivable w A k {fun x => P.bits (g x) i}

/-- Emission: `q` is a sum of at most `k` slots, each an easy destination and a derivable amount of
absolute value at most `2 ^ k`. -/
def Emits (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (q : X → Y → ℤ) : Prop :=
  ∃ (J : Type) (_ : Fintype J), Fintype.card J ≤ k ∧
    ∃ (dst : J → X → Y) (amount : J → X → ℤ),
      (∀ j, P.Easy w A k (dst j)) ∧ (∀ j, IntDerivable w A k (amount j)) ∧
        (∀ j x, |amount j x| ≤ 2 ^ k) ∧ ∀ x, q x = ∑ j, Pi.single (dst j x) (amount j x)

/-- The binary presentation of `{0, …, k - 1}` by its `Nat.clog 2 k` binary digits. -/
def fin (k : ℕ) : Presentation (Fin k) where
  Index := Fin (Nat.clog 2 k)
  bits y i := (y : ℕ).testBit i
  injective := by
    intro a b h
    apply Fin.ext
    apply Nat.eq_of_testBit_eq
    intro i
    by_cases hi : i < Nat.clog 2 k
    · exact congrFun h ⟨i, hi⟩
    · have hk : k ≤ 2 ^ Nat.clog 2 k := Nat.le_pow_clog (by norm_num) k
      have h2 : 2 ^ Nat.clog 2 k ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) (not_lt.mp hi)
      have ha := a.isLt
      have hb := b.isLt
      rw [Nat.testBit_eq_false_of_lt (by omega), Nat.testBit_eq_false_of_lt (by omega)]

/-- The product presentation: the two presentations juxtaposed. -/
def prod (Q : Presentation Z) : Presentation (Y × Z) where
  Index := P.Index ⊕ Q.Index
  bits yz := Sum.elim (P.bits yz.1) (Q.bits yz.2)
  injective := by
    rintro ⟨y, z⟩ ⟨y', z'⟩ h
    have h1 : P.bits y = P.bits y' := funext fun i => congrFun h (Sum.inl i)
    have h2 : Q.bits z = Q.bits z' := funext fun i => congrFun h (Sum.inr i)
    rw [P.injective h1, Q.injective h2]

/-- The presentation of the families indexed by a finite set: one copy for each index. -/
def pi (I : Type) [Fintype I] : Presentation (I → Y) where
  Index := I × P.Index
  bits g q := P.bits (g q.1) q.2
  injective := by
    intro g g' h
    funext i
    exact P.injective (funext fun j => congrFun h (i, j))

/-- The environment presentation (README 2.1): an environment over `Y`, an element of `Y` with, at
each of the four ports, an element of `Y` and a port, is presented by the code of its own element
followed, for each port, by the code of that element and the two binary digits of that port. -/
def env : Presentation (Y × (Fin 4 → Y × Fin 4)) :=
  P.prod ((P.prod (fin 4)).pi (Fin 4))

end Presentation

end BitLanguage

/-! ## Conventions: port maps, cuts, separator schemes and sparse minors -/

/-- A port map on `V` (NoPatchRuleByDiagonalization Layer 2): an involution of the darts
`V × {0, 1, 2, 3}`; a dart it fixes is a stub. -/
@[ext]
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  involutive : Function.Involutive partner

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- Connectedness: any two vertices are joined by a chain of vertices, each holding a dart whose
partner lies at the next (so the map on the empty set is connected). The count of values of a
connected partition (README 5.2) passes to Mathlib's simple graphs through
`SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one`. -/
def Connected : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a b => ∃ i, (G.partner (a, i)).1 = b) v v'

/-- A flow exposed on a list `b` of darts with values in `ℚ²`: the four values at every vertex
sum to `0`, and `u(d') = -u(d)` for every dart `d` not in `b` with partner `d'`. -/
def IsFlow (b : List (V × Fin 4)) (u : V × Fin 4 → ℚ × ℚ) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ b → u (G.partner d) = -u d

end PortMap

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁`. -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p) = Σ_{i < j} wedge(p_i, p_j)`, twice the signed area of the closed polygon with these
edge vectors when they sum to `0`. -/
def area : List (ℚ × ℚ) → ℚ
  | [] => 0
  | p :: l => (l.map (wedge p)).sum + area l

/-- The total area of an assignment of vectors to the darts of a finite set: the sum of the areas
at the vertices, each read in port order. -/
def totalArea {V : Type*} [Fintype V] (u : V × Fin 4 → ℚ × ℚ) : ℚ :=
  ∑ v, area [u (v, 0), u (v, 1), u (v, 2), u (v, 3)]

/-- A terminal mark is the terminal `0`. -/
def IsRootMark {b : ℕ} (t : Option (Fin b)) : Prop :=
  ∃ i : Fin b, (i : ℕ) = 0 ∧ t = some i

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- `G` is a disk along `b` (NoPatchRuleByDiagonalization §2.1): every flow exposed on `b` has
total area the area of its list of values along `b`. -/
def IsDisk [Fintype V] (b : List (V × Fin 4)) : Prop :=
  ∀ u, G.IsFlow b u → totalArea u = area (b.map u)

/-- A panel with `b` terminals (NoPatchRuleByDiagonalization §2.1): `G` is connected, each `i < b`
is the terminal of exactly one vertex `r i`, the dart `(r i, 0)` is a stub, and `G` is a disk
along `(r 0, 0), …, (r (b - 1), 0)`. -/
def IsPanel [Fintype V] {b : ℕ} (term : V → Option (Fin b)) : Prop :=
  G.Connected ∧ ∃ r : Fin b → V, (∀ i v, term v = some i ↔ v = r i) ∧
    (∀ i, G.partner (r i, 0) = (r i, 0)) ∧ G.IsDisk (List.ofFn fun i => (r i, 0))

/-- `G` is limited by `k` (PlanarPricesInPositiveCharacteristic §2.2): some `k` linear forms on the
functions from darts to `ℚ` have the property that every flow exposed on the empty list whose
first coordinate lies in their common kernel has total area `0`. -/
def LimitedBy [Fintype V] (k : ℕ) : Prop :=
  ∃ f : Fin k → ((V × Fin 4 → ℚ) →ₗ[ℚ] ℚ),
    ∀ u, G.IsFlow [] u → (∀ i, f i (fun d => (u d).1) = 0) → totalArea u = 0

/-- `π` is a partition into connected blocks: within each fibre any two vertices are joined by a
chain of vertices of that fibre, each holding a dart whose partner lies at the next. -/
def IsConnectedPartition {I : Type*} (π : V → I) : Prop :=
  ∀ v w, π v = π w →
    Relation.ReflTransGen (fun a c => π a = π v ∧ π c = π v ∧ ∃ i, (G.partner (a, i)).1 = c) v w

/-- `G` is sparse up to `k` (PlanarPricesInPositiveCharacteristic §2.2): every partition into
connected blocks has at most `200 (#s + k)` arcs on every finite set `s` of blocks. -/
def SparseUpTo (k : ℕ) : Prop :=
  ∀ (I : Type) (π : V → I), G.IsConnectedPartition π → ∀ s : Finset I,
    ((s ×ˢ s).filter fun p => p.1 ≠ p.2 ∧
        ∃ d : V × Fin 4, π d.1 = p.1 ∧ π (G.partner d).1 = p.2).card ≤ 200 * (s.card + k)

/-- A cut of shrink `a` and block size `K` for the names `ν` (NoPatchRuleByDiagonalization §2.3):
`κ` is a partition into connected blocks, every block contains a vertex whose name is its key,
every block has at most `K` vertices, and `a · cross(κ) ≤ #V + K k` whenever `G` is sparse up to
`k`, `cross(κ)` being the number of darts whose partner lies in another block. -/
def IsCut [Fintype V] {I : Type*} (a K : ℕ) (ν κ : V → I) : Prop :=
  G.IsConnectedPartition κ ∧ (∀ v, ∃ w, κ w = κ v ∧ ν w = κ v) ∧
    (∀ v, (Finset.univ.filter fun w => κ w = κ v).card ≤ K) ∧
    ∀ k, G.SparseUpTo k →
      a * (Finset.univ.filter fun d : V × Fin 4 => κ (G.partner d).1 ≠ κ d.1).card ≤
        Fintype.card V + K * k

/-- The environment at `v` of a labelling `c` (PlanarPricesInPositiveCharacteristic §2.2): `c v`
together with, at each port `i`, the label and the port of the partner of `(v, i)`. -/
def env {Λ : Type*} (c : V → Λ) (v : V) : Λ × (Fin 4 → Λ × Fin 4) :=
  (c v, fun i => (c (G.partner (v, i)).1, (G.partner (v, i)).2))

/-- A labelling passes a test when the environment of every vertex satisfies it. -/
def Passes {Λ : Type*} (test : Λ × (Fin 4 → Λ × Fin 4) → Prop) (c : V → Λ) : Prop :=
  ∀ v, test (G.env c v)

end PortMap

/-- A separator scheme for `(M, a, K)` (PlanarPricesInPositiveCharacteristic §2.2(e)): a finite
alphabet, a test on environments of pairs (name, letter) and a key of every letter, such that on
every finite map with distinct names exactly one labelling passes, and the keys of every passing
labelling form a cut of shrink `a` and block size `K` for the names. -/
structure SeparatorScheme (M a K : ℕ) where
  /-- The letters. -/
  Letter : Type
  [fintype : Fintype Letter]
  /-- The test. -/
  test : (Fin M × Letter) × (Fin 4 → (Fin M × Letter) × Fin 4) → Prop
  /-- The key of a letter. -/
  key : Letter → Fin M
  unique : ∀ (V : Type) [Fintype V] (G : PortMap V) (ν : V → Fin M), Function.Injective ν →
    ∃! c : V → Letter, G.Passes test fun v => (ν v, c v)
  cut : ∀ (V : Type) [Fintype V] (G : PortMap V) (ν : V → Fin M), Function.Injective ν →
    ∀ c : V → Letter, G.Passes test (fun v => (ν v, c v)) → G.IsCut a K ν fun v => key (c v)

attribute [instance] SeparatorScheme.fintype

/-- (SR) sparse minors (PlanarPricesInPositiveCharacteristic §2.2(b)): every port map on a finite
set limited by `k` is sparse up to `k`. -/
def SparseMinorClass : Prop :=
  ∀ (V : Type) [Fintype V] (G : PortMap V) (k : ℕ), G.LimitedBy k → G.SparseUpTo k

/-! ## Conventions: soups, hosts and phase A -/

/-- A soup at a scale (NoPatchRuleByDiagonalization §3.1, as in ArithmeticTensorPricesPartII
§8.1). -/
structure Soup (s : Scale) where
  /-- Rows. -/
  Row : Type
  /-- Coordinates. -/
  Coord : Type
  /-- Keys. -/
  Key : Type
  [rowFintype : Fintype Row]
  [coordFintype : Fintype Coord]
  [keyFintype : Fintype Key]
  /-- The charges of the rows. -/
  charge : Row → Coord → ℤ
  /-- The charges of the processors with their bits. -/
  extCharge : s.Processor → Bool → Coord → ℤ
  /-- The threshold, `0` or `1`, at each coordinate. -/
  threshold : Coord → Bool
  /-- The exponent of a row. -/
  exponent : Row → ℤ
  /-- The weight of a row, in `{-1, 0, 1}`. -/
  weight : Row → ℤ
  weight_mem : ∀ r, weight r ∈ ({-1, 0, 1} : Set ℤ)
  /-- The key of a row. -/
  key : Row → Key
  /-- The cap. -/
  cap : ℕ

attribute [instance] Soup.rowFintype Soup.coordFintype Soup.keyFintype

namespace Soup

variable {s : Scale} (S : Soup s)

/-- The exponent sum `e(μ)` of a multiset of rows. -/
def exponentSum (μ : Multiset S.Row) : ℤ := (μ.map S.exponent).sum

/-- Validity at an input `x`: at most `cap` rows, `-D ≤ e(μ) ≤ 0`, and at every coordinate the
charges of the rows and of the processors with their bits sum to at most the threshold. -/
def Valid (x : s.Input) (μ : Multiset S.Row) : Prop :=
  μ.card ≤ S.cap ∧ -(s.D : ℤ) ≤ S.exponentSum μ ∧ S.exponentSum μ ≤ 0 ∧
    ∀ c, (μ.map fun r => S.charge r c).sum + ∑ p, S.extCharge p (x p) c ≤
      ((S.threshold c).toNat : ℤ)

/-- The value `S_φ(x)`: the sum over the multisets `μ` valid at `x` of `ω_φ(e(μ))` times the
product of their weights. -/
def value (φ : Reading) (x : s.Input) : ℝ :=
  ∑ᶠ μ : {μ : Multiset S.Row // S.Valid x μ},
    φ.weight (S.exponentSum μ.1) * ((μ.1.map S.weight).prod : ℝ)

/-- Group sparsity: the number of keys occurring in `μ` plus, over these keys, the number of
coordinates at which the rows of `μ` with that key have nonzero total charge. -/
def groupSparsity (μ : Multiset S.Row) : ℕ :=
  ∑ k : S.Key, if ∃ r ∈ μ, S.key r = k then
    1 + (Finset.univ.filter fun c =>
      ((μ.filter fun r => S.key r = k).map fun r => S.charge r c).sum ≠ 0).card
    else 0

/-- Smallness of type A (ArithmeticTensorPricesPartII §8.1): `cap ≤ N · B(10^1000 + 10^20)`, and
every multiset valid at some input has group sparsity at most `N · B(10^1000 - 10^900)` and at most
`B(10^950)` rows with any one key. -/
def SmallA : Prop :=
  S.cap ≤ s.N * s.B (10 ^ 1000 + 10 ^ 20) ∧
    ∀ x μ, S.Valid x μ → S.groupSparsity μ ≤ s.N * s.B (10 ^ 1000 - 10 ^ 900) ∧
      ∀ k, (μ.filter fun r => S.key r = k).card ≤ s.B (10 ^ 950)

/-- Fastness with width `w` and cost `k` (ArithmeticTensorPricesPartII §8.1, its clauses on keys
and charges read in NoPatchRuleByDiagonalization §1.4). -/
def Fast (w k : ℕ) : Prop :=
  ∃ (R : Presentation S.Row) (K : Presentation S.Key) (C : Presentation S.Coord),
    R.Fast w k ∧ K.Fast w k ∧ C.Fast w k ∧
      K.Easy w R.bitSet k S.key ∧
      IntDerivable w R.bitSet k S.weight ∧
      IntDerivable w R.bitSet k S.exponent ∧ (∀ r, |S.exponent r| ≤ 2 ^ k) ∧
      Derivable w C.bitSet k {S.threshold} ∧
      C.Emits w R.bitSet k S.charge ∧
      C.Emits w s.inputBits k fun pb => S.extCharge pb.1 pb.2

/-- Fast of type A: width `B(1000)` and cost `B(10^200)`. -/
def FastA : Prop := S.Fast (s.B 1000) (s.B (10 ^ 200))

end Soup

/-- A host at a scale (NoPatchRuleByDiagonalization §3.1): an integer `F(p, β, i, c)` of a
processor, a bit, a pin `i ≤ D` and cable contents. -/
abbrev Host (s : Scale) : Type :=
  s.Processor → Bool → Fin (s.D + 1) → s.Cables → ℤ

namespace Host

variable {s : Scale} (F : Host s)

/-- The pin counts `C_i(x) = Σ_c Π_p F(p, x(p), i, c_p)` over the wirings `c`. -/
def pinCount (x : s.Input) (i : Fin (s.D + 1)) : ℤ :=
  ∑ᶠ c : {c : s.Processor → s.Cables // s.IsWiring c}, ∏ p, F p (x p) i (c.1 p)

/-- The value `F_φ(x) = Σ_i ω_φ(-i) C_i(x)`. -/
def value (φ : Reading) (x : s.Input) : ℝ :=
  ∑ i : Fin (s.D + 1), φ.weight (-(i : ℤ)) * (F.pinCount x i : ℝ)

/-- A fast host: `|F| ≤ 1`, and `F` derivable with width `B(50)` and cost `B(10^1200)` from the
bits of its argument. -/
def Fast : Prop :=
  (∀ p β i c, |F p β i c| ≤ 1) ∧
    IntDerivable (s.B 50) s.argumentBits (s.B (10 ^ 1200))
      fun a => F a.1 a.2.1 a.2.2.1 a.2.2.2

end Host

/-- Phase A in a reading (NoPatchRuleByDiagonalization §4.2): there is `T₀` such that at every
scale with `T ≥ T₀` every fast host `F` has a soup `A`, small and fast of type A, with `F_φ(x)`
`1/4`-near `A_φ(x)` at every input `x`. -/
def PhaseA (φ : Reading) : Prop :=
  ∃ T₀ : ℕ, ∀ s : Scale, T₀ ≤ s.T → ∀ F : Host s, F.Fast →
    ∃ A : Soup s, A.SmallA ∧ A.FastA ∧ ∀ x, φ.Near (1 / 4) (F.value φ x) (A.value φ x)

/-! ## Conventions: sockets, kits, slabs and compressions -/

section Sockets

variable {R κ V : Type*}

/-- The multiset of the sockets of a multiset of records (NoPatchRuleByDiagonalization §3.3), four
for each record. -/
def sockets (sock : R → Fin 4 → κ × κ) (μ : Multiset R) : Multiset (κ × κ) :=
  μ.bind fun r => (Finset.univ : Finset (Fin 4)).val.map (sock r)

/-- Balance: the multiset of all the sockets is unchanged by reversing every socket. -/
def Balanced (sock : R → Fin 4 → κ × κ) (μ : Multiset R) : Prop :=
  (sockets sock μ).map Prod.swap = sockets sock μ

/-- The records `r v` placed at the vertices are realised by `G` when the socket at the partner of
every dart is the reverse of the socket at the dart. -/
def PortMap.Realises (G : PortMap V) (sock : R → Fin 4 → κ × κ) (r : V → R) : Prop :=
  ∀ d : V × Fin 4, sock (r (G.partner d).1) (G.partner d).2 = (sock (r d.1) d.2).swap

/-- The assembly condition (NoPatchRuleByDiagonalization §3.3): whenever at least one record, and
at most one record at the terminal `0`, are placed at the vertices of a finite set and realised by
a port map, distinct darts carry distinct sockets and the map is a panel for the terminals of the
records. -/
def Assembles {b : ℕ} {R κ : Type} (terminal : R → Option (Fin b)) (sock : R → Fin 4 → κ × κ) :
    Prop :=
  ∀ (V : Type) [Fintype V] (f : V → R) (G : PortMap V), Nonempty V →
    (∀ v w, IsRootMark (terminal (f v)) → IsRootMark (terminal (f w)) → v = w) →
    G.Realises sock f →
      Function.Injective (fun d : V × Fin 4 => sock (f d.1) d.2) ∧
        G.IsPanel fun v => terminal (f v)

/-- A configuration at `x` (NoPatchRuleByDiagonalization §3.4): a balanced finite multiset of
records with exactly one record at the terminal `0` and the bit `x i` at every record at the
terminal `i`. -/
def IsConfiguration {b : ℕ} (terminal : R → Option (Fin b)) (bit : R → Bool)
    (sock : R → Fin 4 → κ × κ) (x : Fin b → Bool) (m : Multiset R) : Prop :=
  Balanced sock m ∧ (m.filter fun r => IsRootMark (terminal r)).card = 1 ∧
    ∀ r ∈ m, ∀ i, terminal r = some i → bit r = x i

end Sockets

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

/-- Smallness at width `w`: at most `2 ^ w` states, both numbers of every message below `2 ^ w`,
and every weight in `{-1, 0, 1}`. -/
def LocalRule.Small (ρ : LocalRule) (w : ℕ) : Prop :=
  Fintype.card ρ.State ≤ 2 ^ w ∧
    (∀ y i, (ρ.message y i).1 < 2 ^ w ∧ (ρ.message y i).2 < 2 ^ w) ∧
      ∀ y, ρ.weight y ∈ ({-1, 0, 1} : Set ℤ)

/-- A kit on `b` terminals over `Δ` (NoPatchRuleByDiagonalization §3.3), without its assembly
condition (`Kit.Assembles`): a set of keys and finitely many records, each with a terminal or
none, a bit, a weight in `{-1, 0, 1}`, charges in `ℤ ^ Δ` and a socket at each port. -/
structure Kit (b : ℕ) (Δ : Type) where
  /-- The keys. -/
  Key : Type
  /-- The records. -/
  Rec : Type
  [fintype : Fintype Rec]
  /-- The terminal of a record, if any. -/
  terminal : Rec → Option (Fin b)
  /-- The bit of a record. -/
  bit : Rec → Bool
  /-- The weight of a record. -/
  weight : Rec → ℤ
  weight_mem : ∀ r, weight r ∈ ({-1, 0, 1} : Set ℤ)
  /-- The charges of a record. -/
  charge : Rec → Δ → ℤ
  /-- The socket of a record at a port. -/
  sock : Rec → Fin 4 → Key × Key

attribute [instance] Kit.fintype

namespace Kit

variable {b : ℕ} {Δ : Type} (U : Kit b Δ)

/-- The assembly condition of a kit. -/
def Assembles : Prop := _root_.TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIX.Assembles
  U.terminal U.sock

/-- The configurations of a kit at `x`. -/
def IsConfig (x : Fin b → Bool) (m : Multiset U.Rec) : Prop :=
  IsConfiguration U.terminal U.bit U.sock x m

/-- The cost of a multiset of records: the sum of their charges. -/
def cost (m : Multiset U.Rec) : Δ → ℤ := (m.map U.charge).sum

/-- The weight of a multiset of records: the product of their weights. -/
def weightOf (m : Multiset U.Rec) : ℤ := (m.map U.weight).prod

end Kit

/-- A cost gate on `Δ` (NoPatchRuleByDiagonalization §3.4): slopes, limits and a coordinate `τ`. -/
structure CostGate (Δ : Type) where
  /-- The slopes `g`. -/
  slope : Δ → ℤ
  /-- The limits `l`. -/
  limit : Δ → ℤ
  /-- The exponent coordinate `τ`. -/
  τ : Δ

namespace CostGate

variable {Δ : Type} (Γ : CostGate Δ)

/-- The gate accepts `(j, c)` when `c δ + g δ · j ≤ l δ` for every `δ`. -/
def Accepts (j : ℤ) (c : Δ → ℤ) : Prop := ∀ δ, c δ + Γ.slope δ * j ≤ Γ.limit δ

/-- The coefficient `κ_φ(j, c)`: `ω_φ(j + c τ)` if the gate accepts `(j, c)`, and `0` otherwise. -/
def coeff (φ : Reading) (j : ℤ) (c : Δ → ℤ) : ℝ :=
  if Γ.Accepts j c then φ.weight (j + c Γ.τ) else 0

end CostGate

/-- The bundle value of kits `K i` at bits `x i` and `j` (NoPatchRuleByDiagonalization §3.4): the
sum, over the tuples of configurations `c i` of `K i` at `x i`, of
`κ_φ(j, Σ_i cost(c i)) · Π_i weight(c i)`. -/
def bundleValue (φ : Reading) {Δ I : Type} [Fintype I] {b : I → ℕ} (Γ : CostGate Δ)
    (K : ∀ i, Kit (b i) Δ) (x : ∀ i, Fin (b i) → Bool) (j : ℤ) : ℝ :=
  ∑ᶠ c : (∀ i, {m : Multiset (K i).Rec // (K i).IsConfig (x i) m}),
    Γ.coeff φ j (∑ i, (K i).cost (c i).1) * ((∏ i, (K i).weightOf (c i).1 : ℤ) : ℝ)

/-- A slab with `b` terminals (NoPatchRuleByDiagonalization §3.4): a panel with `b` terminals with a
local rule at each vertex and a bit for every state at every vertex. -/
structure Slab (b : ℕ) where
  /-- The vertices. -/
  V : Type
  [fintype : Fintype V]
  /-- The port map. -/
  map : PortMap V
  /-- The terminals. -/
  terminal : V → Option (Fin b)
  panel : map.IsPanel terminal
  /-- The local rules. -/
  rule : V → LocalRule
  /-- The bit of a state. -/
  bit : ∀ v, (rule v).State → Bool

attribute [instance] Slab.fintype

namespace Slab

variable {b : ℕ} (S : Slab b)

/-- The value `S(x)`: the closed partition function over the choices in which every terminal
vertex is in a state with the bit of `x` at its terminal. -/
def value (x : Fin b → Bool) : ℤ :=
  ∑ y : (∀ v, (S.rule v).State),
    if (∀ d : S.V × Fin 4,
          (S.rule (S.map.partner d).1).message (y (S.map.partner d).1) (S.map.partner d).2 =
            ((S.rule d.1).message (y d.1) d.2).swap) ∧
        ∀ v i, S.terminal v = some i → S.bit v (y v) = x i
    then ∏ v, (S.rule v).weight (y v) else 0

/-- The slab is within size `n` and width `w`: at most `n` vertices, every rule small at `w`. -/
def Within (n w : ℕ) : Prop := Fintype.card S.V ≤ n ∧ ∀ v, (S.rule v).Small w

end Slab

/-- A compression with parameters `z, t` in reading `φ` of a family of slabs
(NoPatchRuleByDiagonalization §3.4): a finite `Δ` with `#Δ ≤ B(1)`, a cost gate with `|g| ≤ 1` and
`|l| ≤ D`, and kits with at most `2 ^ B(t + 100)` records and keys and charges at most `2 ^ B(1)`,
such that for every finite family of indices with at most `N · B(z)` terminals in all, all bits and
every `j ≤ 0`, `ω_φ(j) · Π_i S(x_i)` is `err(N · B(z) · B(1))`-near the bundle value, and every
accepted tuple of configurations has at most `N · B(z) · B(1)` records and exponent in `[-D, 0]`. -/
def HasCompression (φ : Reading) (s : Scale) (z t : ℕ) {A : Type} {b : A → ℕ}
    (S : ∀ a, Slab (b a)) : Prop :=
  ∃ (Δ : Type) (_ : Fintype Δ) (Γ : CostGate Δ) (K : ∀ a, Kit (b a) Δ),
    Fintype.card Δ ≤ s.B 1 ∧ (∀ δ, |Γ.slope δ| ≤ 1 ∧ |Γ.limit δ| ≤ (s.D : ℤ)) ∧
    (∀ a, (K a).Assembles ∧ Fintype.card (K a).Rec ≤ 2 ^ s.B (t + 100) ∧
      Finite (K a).Key ∧ Nat.card (K a).Key ≤ 2 ^ s.B (t + 100) ∧
      ∀ r δ, |(K a).charge r δ| ≤ 2 ^ s.B 1) ∧
    ∀ (I : Type) [Fintype I] (a : I → A), ∑ i, b (a i) ≤ s.N * s.B z →
      ∀ (x : ∀ i, Fin (b (a i)) → Bool) (j : ℤ), j ≤ 0 →
        φ.Near (err (s.N * s.B z * s.B 1)) (φ.weight j * ∏ i, ((S (a i)).value (x i) : ℝ))
            (bundleValue φ Γ (fun i => K (a i)) x j) ∧
          ∀ c : (∀ i, {m : Multiset (K (a i)).Rec // (K (a i)).IsConfig (x i) m}),
            Γ.Accepts j (∑ i, (K (a i)).cost (c i).1) →
              ∑ i, Multiset.card (c i).1 ≤ s.N * s.B z * s.B 1 ∧
                -(s.D : ℤ) ≤ j + (∑ i, (K (a i)).cost (c i).1) Γ.τ ∧
                j + (∑ i, (K (a i)).cost (c i).1) Γ.τ ≤ 0

/-- The compression property `CP_φ` (NoPatchRuleByDiagonalization §3.4): for all `p, z` and
`t ≥ 100` there is `T₀` such that at every scale with `T ≥ T₀` every family of slabs, each with at
least one terminal, within size `B(p)` and width `B(t)`, has a compression. -/
def CompressionProperty (φ : Reading) : Prop :=
  ∀ p z t : ℕ, 100 ≤ t → ∃ T₀ : ℕ, ∀ s : Scale, T₀ ≤ s.T →
    ∀ (A : Type) (b : A → ℕ) (S : ∀ a, Slab (b a)), (∀ a, 1 ≤ b a) →
      (∀ a, (S a).Within (s.B p) (s.B t)) → HasCompression φ s z t S

/-! ## Layer 1: Graded arithmetic -/

/-- A budget (NoPatchRuleByDiagonalization §4.1): fuels `f 0, f 1, …` with `f n ≥ 4096` and
`f n ^ 32 ≤ f (n + 1)`; the width of a budget is a separate natural number. -/
def IsBudget (f : ℕ → ℕ) : Prop := ∀ n, 4096 ≤ f n ∧ f n ^ 32 ≤ f (n + 1)

/-- A cubic budget (README Conventions): fuels with `f n ≥ 4096` and `f n ^ 3 ≤ f (n + 1)`. -/
def IsCubicBudget (f : ℕ → ℕ) : Prop := ∀ n, 4096 ≤ f n ∧ f n ^ 3 ≤ f (n + 1)

/-- An amount with width `w` and cost `k` from `A` (PlanarPricesInPositiveCharacteristic §2.2): a
function to `ℕ` bounded by `2 ^ k` whose binary digits are derivable with width `w` and cost `k`,
each by its own derivation. At grade `n` of a budget the cost is the fuel `f n`. -/
def IsAmount {X : Type*} (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (x : X → ℕ) : Prop :=
  (∀ σ, x σ ≤ 2 ^ k) ∧ ∀ i : ℕ, Derivable w A k {fun σ => (x σ).testBit i}

/-- (GA) holds at the budget `(w, f)` (README 1.1): for every set `X` of situations and every set
`A` of bits on it, (1) for `k ≤ 2 ^ f 0` the binary presentation of `{0, …, k - 1}` is fast with
width `w` and cost `f 1`; (2) a map into `{0, …, k - 1}` with `⌈log₂ k⌉ ≤ f n`, easy with width `w`
and cost `f n`, has its value an amount at grade `n`; (3) the sum of two amounts at grade `n`, and
the product of an amount at grade `n` by a constant `c ≤ 2 ^ f 0`, are amounts at grade `n + 1`;
(4) for amounts `x, y` at grade `n` the predicates `x < y`, `x ≤ y` and `x = y` are derivable with
width `w` and cost `f (n + 1)`. -/
def GradedArithmeticAt (w : ℕ) (f : ℕ → ℕ) : Prop :=
  (∀ k : ℕ, k ≤ 2 ^ f 0 → (Presentation.fin k).Fast w (f 1)) ∧
    ∀ (X : Type) (A : Set (X → Bool)) (n : ℕ),
      (∀ (k : ℕ) (g : X → Fin k), Nat.clog 2 k ≤ f n → (Presentation.fin k).Easy w A (f n) g →
        IsAmount w A (f n) fun σ => (g σ : ℕ)) ∧
      (∀ x y : X → ℕ, IsAmount w A (f n) x → IsAmount w A (f n) y →
        IsAmount w A (f (n + 1)) (x + y)) ∧
      (∀ (c : ℕ) (x : X → ℕ), c ≤ 2 ^ f 0 → IsAmount w A (f n) x →
        IsAmount w A (f (n + 1)) fun σ => c * x σ) ∧
      (∀ x y : X → ℕ, IsAmount w A (f n) x → IsAmount w A (f n) y →
        Derivable w A (f (n + 1)) {fun σ => decide (x σ < y σ)} ∧
          Derivable w A (f (n + 1)) {fun σ => decide (x σ ≤ y σ)} ∧
          Derivable w A (f (n + 1)) {fun σ => decide (x σ = y σ)})

/-- The class (GA) of graded arithmetic (NoPatchRuleByDiagonalization §4.1,
PlanarPricesInPositiveCharacteristic §2.2(f)): (GA) holds at every budget. -/
def GAClass : Prop := ∀ (w : ℕ) (f : ℕ → ℕ), IsBudget f → GradedArithmeticAt w f

/-- **Graded arithmetic at every cubic budget** (README 1.3). For every width `w` and fuels with
`f n ≥ 4096` and `f n ^ 3 ≤ f (n + 1)`, (GA) holds at `(w, f)`. Every budget is cubic, so the
class `GAClass` follows from this in one step. -/
theorem gradedArithmeticAt_of_isCubicBudget (w : ℕ) (f : ℕ → ℕ) (hf : IsCubicBudget f) :
    GradedArithmeticAt w f := by
  sorry

/-! ## Layer 3: The mesoscopic separator -/

/-- The class (MS) of mesoscopic separators (NoPatchRuleByDiagonalization §4.1,
PlanarPricesInPositiveCharacteristic §2.2(g)): at every scale some separator scheme for
`(2 ^ B(10^20), B(2 · 10^900), B(10^950))` has a presentation of its letters fast with width
`B(1000)` and cost `B(10^100)`, its key easy from the bits of the letter, and its test derivable
from the bits of the environment presentation of the pairs (name in binary, letter), with that
width and cost. -/
def MSClass : Prop :=
  ∀ s : Scale, ∃ (S : SeparatorScheme (2 ^ s.B (10 ^ 20)) (s.B (2 * 10 ^ 900)) (s.B (10 ^ 950)))
    (c : Presentation S.Letter),
    c.Fast (s.B 1000) (s.B (10 ^ 100)) ∧
      (Presentation.fin _).Easy (s.B 1000) c.bitSet (s.B (10 ^ 100)) S.key ∧
      Derivable (s.B 1000) ((Presentation.fin _).prod c).env.bitSet (s.B (10 ^ 100))
        {fun e => decide (S.test e)}

/-- **The mesoscopic separator** (README 3.3). Given (GA), the class (MS) holds. -/
theorem msClass_of_gaClass (hGA : GAClass) : MSClass := by
  sorry

/-! ## Layer 5: Regular looms and the soup of a cut -/

/-- A loom at a scale (NoPatchRuleByDiagonalization §3.5): finitely many labels with a test on
environments, and for each label a mark, a processor with a bit, an exponent, a weight in
`{-1, 0, 1}` and charges in `ℤ ^ Δ`, `Δ` finite. -/
structure Loom (s : Scale) where
  /-- The labels. -/
  Label : Type
  [fintype : Fintype Label]
  /-- The coordinates `Δ` of the charges. -/
  Coord : Type
  [coordFintype : Fintype Coord]
  /-- The test on environments of labels. -/
  test : Label × (Fin 4 → Label × Fin 4) → Prop
  /-- The mark of a label. -/
  marked : Label → Bool
  /-- The processor and the bit of a label. -/
  site : Label → s.Processor × Bool
  /-- The exponent of a label. -/
  exponent : Label → ℤ
  /-- The weight of a label. -/
  weight : Label → ℤ
  weight_mem : ∀ r, weight r ∈ ({-1, 0, 1} : Set ℤ)
  /-- The charges of a label. -/
  charge : Label → Coord → ℤ

attribute [instance] Loom.fintype Loom.coordFintype

namespace Loom

variable {s : Scale} (ℒ : Loom s)

/-- A multiset of labels is weavable when it is the multiset of the labels of a labelling of some
port map on some finite set that passes the test (a woven labelling). -/
def Weavable (μ : Multiset ℒ.Label) : Prop :=
  ∃ (V : Type) (_ : Fintype V) (G : PortMap V) (f : V → ℒ.Label),
    G.Passes ℒ.test f ∧ (Finset.univ : Finset V).val.map f = μ

/-- The exponent sum of a multiset of labels. -/
def exponentSum (μ : Multiset ℒ.Label) : ℤ := (μ.map ℒ.exponent).sum

/-- Validity at `x`: weavable; the processors with bits of its marked labels are exactly the
`(p, x p)`, each once; total charge at most `0` at every coordinate; at most
`N · B(10^1000 + 10^20)` labels; exponent sum in `[-D, 0]`. -/
def Valid (x : s.Input) (μ : Multiset ℒ.Label) : Prop :=
  ℒ.Weavable μ ∧
    (μ.filter fun r => ℒ.marked r).map ℒ.site =
      (Finset.univ : Finset s.Processor).val.map (fun p => (p, x p)) ∧
    (∀ δ, (μ.map fun r => ℒ.charge r δ).sum ≤ 0) ∧
    μ.card ≤ s.N * s.B (10 ^ 1000 + 10 ^ 20) ∧
    -(s.D : ℤ) ≤ ℒ.exponentSum μ ∧ ℒ.exponentSum μ ≤ 0

/-- The value `ℒ_φ(x)`: the sum over the multisets `μ` valid at `x` of `ω_φ(e(μ))` times the
product of their weights. -/
def value (φ : Reading) (x : s.Input) : ℝ :=
  ∑ᶠ μ : {μ : Multiset ℒ.Label // ℒ.Valid x μ},
    φ.weight (ℒ.exponentSum μ.1) * ((μ.1.map ℒ.weight).prod : ℝ)

/-- A labelling `f` of a port map `G` on a finite set is neat (README 5.1): it is woven on `G`,
injective, woven on no other port map on the same set, `G` is connected and `G` is sparse up to
`N · L`. -/
def Neat {V : Type*} [Fintype V] (G : PortMap V) (f : V → ℒ.Label) : Prop :=
  G.Passes ℒ.test f ∧ Function.Injective f ∧ (∀ H : PortMap V, H.Passes ℒ.test f → H = G) ∧
    G.Connected ∧ G.SparseUpTo (s.N * s.L)

/-- A loom is regular (README 5.1) when every multiset valid at some input is the multiset of the
labels of a neat labelling of some port map on some finite set. -/
def Regular : Prop :=
  ∀ x μ, ℒ.Valid x μ → ∃ (V : Type) (_ : Fintype V) (G : PortMap V) (f : V → ℒ.Label),
    ℒ.Neat G f ∧ (Finset.univ : Finset V).val.map f = μ

/-- A receipt `(σ, p, β)` (README 5.3). -/
abbrev Receipt (s : Scale) : Type := Bool × s.Processor × Bool

/-- The ticket `ticket_y(p, β)`: `y` at the receipt `(1, p, β)` and `-y` at `(0, p, β)`. -/
def ticket (y : ℤ) (pb : s.Processor × Bool) (r : Receipt s) : ℤ :=
  if (r.2.1, r.2.2) = pb then (if r.1 then y else -y) else 0

/-- The money of a label: `ticket_1` of its processor and bit if it is marked, and `0`
otherwise. -/
def money (r : ℒ.Label) : Receipt s → ℤ :=
  if ℒ.marked r then ticket 1 (ℒ.site r) else 0

/-- The socket charge `χ_s(r)` (README 4.1) of a record with the sockets `sock`, at the socket
`t`: the sum over the ports of the pulses `e_κ - e_κ̄` of its sockets, read at `t`. -/
def socketCharge {κ : Type*} (sock : Fin 4 → κ × κ) (t : κ × κ) : ℤ :=
  ∑ j, ((if sock j = t then 1 else 0) - (if (sock j).swap = t then 1 else 0))

/-- A row of the soup of a cut (README 5.3): an environment of colours (label, letter) at which the
test of the loom holds with the letters forgotten and the test of the scheme holds with each label
replaced by its name. -/
def IsGoodRow {M a K : ℕ} (S : SeparatorScheme M a K) (ν : ℒ.Label → Fin M)
    (e : (ℒ.Label × S.Letter) × (Fin 4 → (ℒ.Label × S.Letter) × Fin 4)) : Prop :=
  ℒ.test (e.1.1, fun i => ((e.2 i).1.1, (e.2 i).2)) ∧
    S.test ((ν e.1.1, e.1.2), fun i => ((ν (e.2 i).1.1, (e.2 i).1.2), (e.2 i).2))

/-- The soup of a cut `S(𝒮, ν)` (README 5.3): its rows are the good environments of colours, its
keys the names, its coordinates the receipts, the coordinates of the loom and the sockets over the
keys (colour, port); a row is charged with the money of its base, the loom's charges of its base and
its socket charge, a processor `p` with bit `β` with `ticket_(-1)(p, β)`; every threshold is `0`;
exponent and weight are those of the base; the cap is `N · B(10^1000 + 10^20)`. -/
def soupOfCut {M a K : ℕ} (S : SeparatorScheme M a K) (ν : ℒ.Label → Fin M) : Soup s where
  Row := {e : (ℒ.Label × S.Letter) × (Fin 4 → (ℒ.Label × S.Letter) × Fin 4) //
    ℒ.IsGoodRow S ν e}
  Coord := Receipt s ⊕ ℒ.Coord ⊕
    (((ℒ.Label × S.Letter) × Fin 4) × ((ℒ.Label × S.Letter) × Fin 4))
  Key := Fin M
  charge e c := match c with
    | Sum.inl r => ℒ.money e.1.1.1 r
    | Sum.inr (Sum.inl δ) => ℒ.charge e.1.1.1 δ
    | Sum.inr (Sum.inr t) => socketCharge (fun j => ((e.1.1, j), e.1.2 j)) t
  extCharge p β c := match c with
    | Sum.inl r => ticket (-1) (p, β) r
    | Sum.inr _ => 0
  threshold _ := false
  exponent e := ℒ.exponent e.1.1.1
  weight e := ℒ.weight e.1.1.1
  weight_mem e := ℒ.weight_mem e.1.1.1
  key e := S.key e.1.1.2
  cap := s.N * s.B (10 ^ 1000 + 10 ^ 20)

/-- **The value of the soup of a cut** (README 5.4(ii)). For a regular loom, a separator scheme for
any `(M, a, K)` and an injective naming `ν` of the labels, the soup of the cut has the loom's value
at every input, in every reading. -/
theorem value_soupOfCut {M a K : ℕ} (S : SeparatorScheme M a K) (ν : ℒ.Label → Fin M)
    (hν : Function.Injective ν) (hℒ : ℒ.Regular) (φ : Reading) (x : s.Input) :
    (ℒ.soupOfCut S ν).value φ x = ℒ.value φ x := by
  sorry

/-- **The soup of a cut is small of type A** (README 5.4(iii)). For a regular loom with at most
`B(1)` coordinates, a separator scheme for `(2 ^ B(10^20), B(2 · 10^900), B(10^950))` and an
injective naming of the labels, the soup of the cut is small of type A. -/
theorem smallA_soupOfCut (hΔ : Fintype.card ℒ.Coord ≤ s.B 1)
    (S : SeparatorScheme (2 ^ s.B (10 ^ 20)) (s.B (2 * 10 ^ 900)) (s.B (10 ^ 950)))
    (ν : ℒ.Label → Fin (2 ^ s.B (10 ^ 20))) (hν : Function.Injective ν) (hℒ : ℒ.Regular) :
    (ℒ.soupOfCut S ν).SmallA := by
  sorry

end Loom

/-! ## Layer 11: Phase A -/

/-- **Compression implies phase A** (README 11.1), the input `(I3_φ)` of
NoPatchRuleByDiagonalization §4.3. Given sparse minors and mesoscopic separators, in every reading
the compression property implies phase A. -/
theorem phaseA_of_compressionProperty (φ : Reading) (hSR : SparseMinorClass) (hMS : MSClass) :
    CompressionProperty φ → PhaseA φ := by
  sorry

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIX
