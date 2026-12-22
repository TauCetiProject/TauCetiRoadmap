module

public import Mathlib.Algebra.Module.Pi
public import Mathlib.Logic.Equiv.Fin.Rotate
public import TauCeti.GroupTheory.Perm.OrbitCount.Basic

/-!
# No patch rule by diagonalization, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Stated here:

* the disc criterion in counts (README 2.3): a connected port map on a finite set is a disk along
  distinct stubs `t₀, …, t_(b-1)`, `b ≥ 1`, iff `#V - E + F₀ = 1` and the `tᵢ` are met in this
  cyclic order along the face permutation (`PortMap.isDisk_iff_counts`);
* the same criterion for every connected map with stubs, of any rotation (README 2.6(b),
  `MapWithStubs.isDisk_iff_counts`);
* the routing theorem (README 3.2(a), `PortMap.exists_routing`);
* sparse minors of limited maps with the constant of the route: a port map on a finite set limited
  by `k` has at most `109 #S + 54 k` arcs on every set `S` of blocks of every partition into
  connected blocks (README 4.3, `PortMap.card_arcs_le_of_limited`);
* every port map on a finite set is limited by twice its total genus, a natural number
  (README 4.4(b) and (c), `PortMap.exists_limited_twice_totalGenus`);
* cable assemblies of panels over the hypercube `{0, 1}^L` are limited by one test for each cable,
  `2^L · L / 2` in all (README 5.1(c), `limited_of_isCableAssembly`);
* rectangular grids are panels (README 5.2, `grid_isPanel`).

Every headline theorem of the README is statable at the pins. The classes (OL) and (SR) are the
statements (a) and (b) of PlanarPricesInPositiveCharacteristic §2.2, which owns them; they follow
from README 3.2(a) with README 3.1 and from README 4.3, and are not restated. A roadmap file
imports no other, so port maps, flows, areas, total areas, disks, limited maps, partitions into
connected blocks, arcs and panels are restated here as NoPatchRuleByDiagonalization §2.1 and
PlanarPricesInPositiveCharacteristic §2.2 define them (flows with values in any additive group, as
README 1.2 takes them), and maps with stubs as PlanarMaps §1.8 defines them. The identification of
README 2.6(c), with the discs with a boundary of PlanarMaps §1.8, is 2.6(b) read through the Euler
characteristic of that section, and is not restated. The other targets of the README (the area
calculus, joins, the spaces of the criterion, run structures and labels, routings' assembly,
substitution in panels, contraction, the slot bound and the Checks) stay in the README.
-/

@[expose] public section

noncomputable section

open Classical Equiv

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

/-! ## Layer 1: Signed areas, flows and joins -/

/-- A port map on `V` (README, Conventions): an involution `partner` of the darts
`V × {0, 1, 2, 3}`, `(v, p)` being the dart at the port `p` of `v`; a dart it fixes is a stub. -/
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  /-- The partner of the partner of a dart is the dart. -/
  involutive : Function.Involutive partner

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁`. -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p₁, …, p_m) = Σ_{i < j} wedge(pᵢ, pⱼ)`, twice the signed area of the closed polygon with
these edge vectors when they sum to `0` (README 1.1). -/
def area : List (ℚ × ℚ) → ℚ
  | [] => 0
  | p :: l => (l.map (wedge p)).sum + area l

/-- The total area of an assignment of vectors to the darts of a finite set: the sum over the
vertices of the areas of the four values read in port order. -/
def totalArea {V : Type*} [Fintype V] (u : V × Fin 4 → ℚ × ℚ) : ℚ :=
  ∑ v, area [u (v, 0), u (v, 1), u (v, 2), u (v, 3)]

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- Connectedness: any two vertices are joined by a chain of vertices, each holding a dart whose
partner lies at the next; the map on the empty set is connected. -/
def Connected : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a c => ∃ i, (G.partner (a, i)).1 = c) v v'

/-- A flow with boundary the list `l` of darts, with values in an additive group `A` (README 1.2):
the four values at every vertex sum to `0`, and `u(partner d) = -u(d)` for every dart `d` not in
`l`. A dart may occur in `l` more than once and need not be a stub. -/
def IsFlow {A : Type*} [AddCommGroup A] (l : List (V × Fin 4)) (u : V × Fin 4 → A) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ l → u (G.partner d) = -u d

/-- `G` is a disk along `l`: every flow with boundary `l` with values in `ℚ²` has total area the
area of its list of values along `l`. -/
def IsDisk [Fintype V] (l : List (V × Fin 4)) : Prop :=
  ∀ u : V × Fin 4 → ℚ × ℚ, G.IsFlow l u → totalArea u = area (l.map u)

/-- `G` is limited by `k`: some `ℚ`-linear test `τ` with `k` coordinates is such that every closed
flow with values in `ℚ²` whose first coordinate `τ` sends to `0` has total area `0`. -/
def Limited [Fintype V] (k : ℕ) : Prop :=
  ∃ τ : (V × Fin 4 → ℚ) →ₗ[ℚ] (Fin k → ℚ), ∀ u : V × Fin 4 → ℚ × ℚ,
    G.IsFlow [] u → τ (fun d => (u d).1) = 0 → totalArea u = 0

/-- `p : V → I` is a partition into connected blocks: every fibre induces a connected map, that is,
any two vertices of a block are joined by a chain inside the block, each vertex holding a dart whose
partner lies at the next. -/
def IsConnectedPartition {I : Type*} (p : V → I) : Prop :=
  ∀ v v' : V, p v = p v' →
    Relation.ReflTransGen (fun a c => p a = p v ∧ p c = p v ∧ ∃ i, (G.partner (a, i)).1 = c) v v'

/-- The arcs on a finite set `S` of blocks: the ordered pairs of distinct blocks of `S` such that
some dart lies in the first and its partner in the second. -/
def arcs {I : Type*} (p : V → I) (S : Finset I) : Finset (I × I) :=
  (S ×ˢ S).filter fun z => z.1 ≠ z.2 ∧ ∃ d : V × Fin 4, p d.1 = z.1 ∧ p (G.partner d).1 = z.2

/-- `(G, terminal)` is a panel with `b` terminals: `G` is connected, each `i < b` is the terminal of
exactly one vertex `rᵢ`, the dart `(rᵢ, 0)` is a stub, and `G` is a disk along
`(r₀, 0), …, (r_(b-1), 0)`. -/
def IsPanel [Fintype V] {b : ℕ} (terminal : V → Option (Fin b)) : Prop :=
  G.Connected ∧ (∀ i, ∃! v, terminal v = some i) ∧
    (∀ v, terminal v ≠ none → G.partner (v, 0) = (v, 0)) ∧
    ∀ r : Fin b → V, (∀ i, terminal (r i) = some i) → G.IsDisk (List.ofFn fun i => (r i, 0))

/-! ## Layer 2: The disc criterion -/

/-- The rotation `rot(v, p) = (v, p + 1)` of the darts. -/
def rot : Perm (V × Fin 4) := Equiv.prodCongr (Equiv.refl V) (finRotate 4)

/-- The face permutation `φ = rot ∘ partner`, `φ(d) = rot(partner d)`. -/
def facePerm : Perm (V × Fin 4) := rot * Function.Involutive.toPerm G.partner G.involutive

/-- `E(G)`, the number of two-element orbits of the partner involution: the edges. -/
def edgeCount [Fintype V] : ℕ :=
  (Finset.univ.filter fun d : V × Fin 4 => G.partner d ≠ d).card / 2

end PortMap

/-- The number of cycles of a permutation `φ`, fixed points included, that contain no `tᵢ`. -/
def cyclesAvoiding {X : Type*} (φ : Perm X) {b : ℕ} (t : Fin b → X) : ℕ :=
  Nat.card {c : Quotient (Perm.SameCycle.setoid φ) // ∀ i, Quotient.mk _ (t i) ≠ c}

/-- The `tᵢ` are met in this cyclic order along `φ`: for each `i`, the first `tⱼ` among
`φ(tᵢ), φ²(tᵢ), …` is `t_(i+1)`, indices read modulo `b`. -/
def FollowsInOrder {X : Type*} (φ : Perm X) {b : ℕ} [NeZero b] (t : Fin b → X) : Prop :=
  ∀ i : Fin b, ∃ k : ℕ, 0 < k ∧ (φ ^ k) (t i) = t (i + 1) ∧
    ∀ j : ℕ, 0 < j → j < k → (φ ^ j) (t i) ∉ Set.range t

/-- **The disc criterion in counts** (README 2.3(c)). A connected port map on a finite set `V` with
pairwise distinct stubs `t₀, …, t_(b-1)`, `b ≥ 1`, is a disk along them if and only if
`#V - E + F₀ = 1`, `F₀` being the number of cycles of the face permutation that contain no `tᵢ`,
and the `tᵢ` are met in this cyclic order along the face permutation. -/
theorem PortMap.isDisk_iff_counts {V : Type*} [Fintype V] (G : PortMap V) (hG : G.Connected)
    {b : ℕ} [NeZero b] (t : Fin b → V × Fin 4) (ht : Function.Injective t)
    (hstub : ∀ i, G.partner (t i) = t i) :
    G.IsDisk (List.ofFn t) ↔
      (Fintype.card V : ℤ) - G.edgeCount + cyclesAvoiding G.facePerm t = 1 ∧
        FollowsInOrder G.facePerm t :=
  sorry

/-- A map with stubs on a finite set `D` of darts (README, Conventions; PlanarMaps §1.8): a
permutation `σ`, whose cycles are the vertices, and an involution `α`, whose fixed points are the
stubs. -/
structure MapWithStubs (D : Type*) [Fintype D] [DecidableEq D] where
  /-- The rotation around the vertices. -/
  σ : Perm D
  /-- The edge involution; its fixed points are the stubs. -/
  α : Perm D
  /-- `α` is an involution. -/
  α_involutive : Function.Involutive α

namespace MapWithStubs

variable {D : Type*} [Fintype D] [DecidableEq D] (M : MapWithStubs D)

/-- The face permutation `φ = σ α`. -/
def facePerm : Perm D := M.σ * M.α

/-- Connected: `D` is nonempty and the group generated by `σ` and `α` is transitive on `D`. -/
def Connected : Prop :=
  Nonempty D ∧ ∀ x y : D, ∃ g ∈ Subgroup.closure ({M.σ, M.α} : Set (Perm D)), g x = y

/-- The number of edges: the two-element cycles of `α`. -/
def edgeCount : ℕ := (Finset.univ.filter fun d : D => M.α d ≠ d).card / 2

/-- A flow with boundary the list `l` of darts, with values in an additive group (README 2.6): its
values sum to `0` over every cycle of `σ`, and `u(α d) = -u(d)` for every dart `d` not in `l`. -/
def IsFlow {A : Type*} [AddCommGroup A] (l : List D) (u : D → A) : Prop :=
  (∀ d, ∑ k ∈ Finset.range (Function.minimalPeriod M.σ d), u ((M.σ ^ k) d) = 0) ∧
    ∀ d, d ∉ l → u (M.α d) = -u d

/-- The values of `u` along the cycle of `σ` through `d`, read from `d`. -/
def cycleList (u : D → ℚ × ℚ) (d : D) : List (ℚ × ℚ) :=
  (List.range (Function.minimalPeriod M.σ d)).map fun k => u ((M.σ ^ k) d)

/-- The total area: the sum over the cycles of `σ` of the area of the values along the cycle, read
from a dart of it. -/
def totalArea (u : D → ℚ × ℚ) : ℚ :=
  ∑ c : Quotient (Perm.SameCycle.setoid M.σ), area (M.cycleList u c.out)

/-- `M` is a disk along `l`: every flow with boundary `l` with values in `ℚ²` has total area the
area of its list of values along `l`. -/
def IsDisk (l : List D) : Prop :=
  ∀ u : D → ℚ × ℚ, M.IsFlow l u → M.totalArea u = area (l.map u)

/-- **The disc criterion for maps with stubs of any rotation** (README 2.6(b)). A connected map with
stubs with pairwise distinct stubs `t₀, …, t_(b-1)`, `b ≥ 1`, is a disk along them if and only if
`V - E + F₀ = 1`, with `V`, `E` and `F₀` the numbers of cycles of `σ`, of two-element cycles of `α`
and of cycles of `φ = σ α` containing no `tᵢ`, and the `tᵢ` are met in this cyclic order along
`φ`. -/
theorem isDisk_iff_counts (hM : M.Connected) {b : ℕ} [NeZero b] (t : Fin b → D)
    (ht : Function.Injective t) (hstub : ∀ i, M.α (t i) = t i) :
    M.IsDisk (List.ofFn t) ↔
      (TauCeti.orbitCount M.σ : ℤ) - M.edgeCount + cyclesAvoiding M.facePerm t = 1 ∧
        FollowsInOrder M.facePerm t :=
  sorry

end MapWithStubs

/-! ## Layer 3: Routing and substitution -/

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- `R` is a routing of `G` for the list `l` (README 3.1): a `ℚ`-linear map of the functions on
darts, equal to its input on the members of `l`, such that for all `x`, `y` whose sums over `l`
vanish, `R x` is a flow with boundary `l` and the total area of `(R x, R y)` is the area of the
list `(x(d), y(d))` along `l`. -/
def IsRouting [Fintype V] (l : List (V × Fin 4)) (R : (V × Fin 4 → ℚ) →ₗ[ℚ] (V × Fin 4 → ℚ)) :
    Prop :=
  (∀ x, ∀ d ∈ l, R x d = x d) ∧
    ∀ x y : V × Fin 4 → ℚ, (l.map x).sum = 0 → (l.map y).sum = 0 →
      G.IsFlow l (R x) ∧ totalArea (fun d => (R x d, R y d)) = area (l.map fun d => (x d, y d))

/-- **The routing theorem** (README 3.2(a)). A connected port map on a finite set has, for every
set `S` of its stubs, a routing for some duplicate-free list whose members are exactly the elements
of `S`. -/
theorem exists_routing [Fintype V] (hG : G.Connected) (S : Set (V × Fin 4))
    (hS : ∀ d ∈ S, G.partner d = d) :
    ∃ l : List (V × Fin 4), l.Nodup ∧ (∀ d, d ∈ l ↔ d ∈ S) ∧ ∃ R, G.IsRouting l R :=
  sorry

/-! ## Layer 4: Sparse minors -/

/-- **Sparse minors of limited maps** (README 4.3). Let `G` be a port map on a finite set limited
by `k`. For every partition `p` into connected blocks with a finite set of blocks and every set `S`
of blocks, there are at most `109 #S + 54 k` arcs on `S`. As `109 #S + 54 k ≤ 200 (#S + k)`, this
gives the class (SR), the statement (b) of PlanarPricesInPositiveCharacteristic §2.2. -/
theorem card_arcs_le_of_limited [Fintype V] {k : ℕ} (h : G.Limited k) {I : Type*} [Fintype I]
    (p : V → I) (hp : G.IsConnectedPartition p) (S : Finset I) :
    (G.arcs p S).card ≤ 109 * S.card + 54 * k :=
  sorry

/-- The number of connected components of `G`: the classes of the equivalence relation generated by
"some dart at `a` has its partner at `c`". -/
def componentCount : ℕ := Nat.card (Quot fun a c : V => ∃ i : Fin 4, (G.partner (a, i)).1 = c)

/-- **Limitation by twice the total genus** (README 4.4(b) and (c)). For a port map on a finite set
with `c` components, `#V` vertices, `E` edges and `F` cycles of the face permutation, `2c - χ`,
`χ = #V - E + F`, is twice a natural number `g`, the total genus, and the map is limited by
`2g`. -/
theorem exists_limited_twice_totalGenus [Fintype V] :
    ∃ g : ℕ, (2 * g : ℤ) = 2 * G.componentCount -
        ((Fintype.card V : ℤ) - G.edgeCount + TauCeti.orbitCount G.facePerm) ∧
      G.Limited (2 * g) :=
  sorry

end PortMap

/-! ## Layer 5: Cable assemblies and grids -/

/-- The neighbour of the processor `p ∈ {0, 1}^L` across the coordinate `i`: it differs from `p`
exactly at `i`. -/
def neighbour {L : ℕ} (p : Fin L → Bool) (i : Fin L) : Fin L → Bool :=
  Function.update p i (!p i)

/-- The terminal `a + i n + j` of a panel with `a + L n` terminals: the slot `j` of the cable `i`. -/
def cableTerminal (a : ℕ) {L n : ℕ} (i : Fin L) (j : Fin n) : Fin (a + L * n) :=
  ⟨a + (i * n + j), by
    have h1 : (i : ℕ) * n + j < (i + 1) * n := by rw [Nat.succ_mul]; omega
    have h2 : ((i : ℕ) + 1) * n ≤ L * n := Nat.mul_le_mul_right n i.isLt
    omega⟩

/-- `G` is the cable assembly of the port maps `Gp p` with terminals `terminal p`, `p ∈ {0, 1}^L`
(README 5.1): a port map on their disjoint union whose partner sends the cable stub, the dart at
port `0` of the vertex of `p` with terminal `a + i n + j`, to the cable stub of `neighbour p i` with
terminal `a + i n + (n - 1 - j)`, and agrees with the partner of `Gp p` on every other dart of `Gp p`.
When every `(Gp p, terminal p)` is a panel, it determines `G`, and the join of README 1.3 along the
cable stubs satisfies it; without that hypothesis it need not determine `G` (README 5.1, Checks). -/
def IsCableAssembly {L n a : ℕ} {V : (Fin L → Bool) → Type*} (Gp : ∀ p, PortMap (V p))
    (terminal : ∀ p, V p → Option (Fin (a + L * n))) (G : PortMap (Σ p, V p)) : Prop :=
  (∀ (p : Fin L → Bool) (i : Fin L) (j : Fin n) (v : V p) (w : V (neighbour p i)),
      terminal p v = some (cableTerminal a i j) →
      terminal (neighbour p i) w = some (cableTerminal a i j.rev) →
        G.partner (⟨p, v⟩, 0) = (⟨neighbour p i, w⟩, 0)) ∧
    ∀ (p : Fin L → Bool) (v : V p) (q : Fin 4),
      (q ≠ 0 ∨ ∀ (i : Fin L) (j : Fin n), terminal p v ≠ some (cableTerminal a i j)) →
        G.partner (⟨p, v⟩, q) = (⟨p, ((Gp p).partner (v, q)).1⟩, ((Gp p).partner (v, q)).2)

/-- **Cable assemblies are limited** (README 5.1(c)). If every `(Gp p, terminal p)`,
`p ∈ {0, 1}^L`, is a panel with `a + L n` terminals on a finite set, their cable assembly is limited
by `2^L · L / 2`, with one test for each cable, the sum of the first coordinate over the cable
stubs at one end. This is `2^(L-1) · L` for `L ≥ 1` and `0` for `L = 0`, and it gives limitation by
`2^L · L`, with one test for each end of each cable. -/
theorem limited_of_isCableAssembly {L n a : ℕ} {V : (Fin L → Bool) → Type*}
    [∀ p, Fintype (V p)] (Gp : ∀ p, PortMap (V p))
    (terminal : ∀ p, V p → Option (Fin (a + L * n))) (hp : ∀ p, (Gp p).IsPanel (terminal p))
    (G : PortMap (Σ p, V p)) (hG : IsCableAssembly Gp terminal G) :
    G.Limited (2 ^ L * L / 2) :=
  sorry

/-- The partner of a dart of the grid `G(n, m)` on the vertices `(i, j)`, `i ≤ n`, `j ≤ m`, with the
ports `0` up, `1` right, `2` down and `3` left (README 5.2); a port pointing out of the rectangle is
a stub. -/
def gridPartner (n m : ℕ) :
    (Fin (n + 1) × Fin (m + 1)) × Fin 4 → (Fin (n + 1) × Fin (m + 1)) × Fin 4
  | ((i, j), ⟨0, _⟩) =>
    if h : 0 < i.val then ((⟨i.val - 1, by omega⟩, j), 2) else ((i, j), 0)
  | ((i, j), ⟨1, _⟩) =>
    if h : j.val < m then ((i, ⟨j.val + 1, by omega⟩), 3) else ((i, j), 1)
  | ((i, j), ⟨2, _⟩) =>
    if h : i.val < n then ((⟨i.val + 1, by omega⟩, j), 0) else ((i, j), 2)
  | ((i, j), ⟨3, _⟩) =>
    if h : 0 < j.val then ((i, ⟨j.val - 1, by omega⟩), 1) else ((i, j), 3)

/-- The grid `G(n, m)` as a port map. -/
def grid (n m : ℕ) : PortMap (Fin (n + 1) × Fin (m + 1)) where
  partner := gridPartner n m
  involutive := by
    rintro ⟨⟨⟨i, hi⟩, ⟨j, hj⟩⟩, ⟨q, hq⟩⟩
    match q, hq with
    | 0, _ =>
      by_cases h : 0 < i
      · have h' : i - 1 < n := by omega
        simp [gridPartner, h, h', Nat.sub_add_cancel h]
      · simp [gridPartner, h]
    | 1, _ =>
      by_cases h : j < m
      · simp [gridPartner, h]
      · simp [gridPartner, h]
    | 2, _ =>
      by_cases h : i < n
      · simp [gridPartner, h]
      · simp [gridPartner, h]
    | 3, _ =>
      by_cases h : 0 < j
      · have h' : j - 1 < m := by omega
        simp [gridPartner, h, h', Nat.sub_add_cancel h]
      · simp [gridPartner, h]

/-- The terminals of the grid with `b` terminals: the vertex `(0, j)` carries the terminal `j` for
`j < b`, and no other vertex carries one. -/
def gridTerminal (n m b : ℕ) (x : Fin (n + 1) × Fin (m + 1)) : Option (Fin b) :=
  if h : x.1.val = 0 ∧ x.2.val < b then some ⟨x.2.val, h.2⟩ else none

/-- **Grids are panels** (README 5.2). For `b ≤ m + 1`, the grid `G(n, m)` with the terminals
`0, …, b - 1` at `(0, 0), …, (0, b - 1)` is a panel with `b` terminals: it is connected, and a disk
along `((0, 0), 0), …, ((0, b - 1), 0)`. -/
theorem grid_isPanel (n m b : ℕ) (hb : b ≤ m + 1) : (grid n m).IsPanel (gridTerminal n m b) :=
  sorry

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII
