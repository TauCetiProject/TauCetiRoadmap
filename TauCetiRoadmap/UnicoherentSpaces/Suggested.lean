module

public import Mathlib

/-!
# UnicoherentSpaces: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's definition and its theorems against the pinned Mathlib, each theorem with
`sorry`; the forms are suggestions.

Every named target of the README has a signature here, in the README's order of layers and
sections; each docstring gives its section.

This file imports Mathlib only.
-/

@[expose] public section

namespace TauCetiRoadmap.UnicoherentSpaces

open Set

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {s t : Set X}

/-! ## Layer 0: the definition -/

/-- A space is unicoherent if it is connected and two closed preconnected sets that cover it
have a preconnected intersection (§0.1). -/
class UnicoherentSpace (X : Type*) [TopologicalSpace X] : Prop extends ConnectedSpace X where
  /-- Two closed preconnected sets that cover the space have a preconnected intersection. -/
  isPreconnected_inter : ∀ ⦃s t : Set X⦄, IsClosed s → IsClosed t → IsPreconnected s →
    IsPreconnected t → s ∪ t = univ → IsPreconnected (s ∩ t)

/-- The defining property, in dot notation (§0.1). This is the class field with its arguments
reordered, so it asks for no new proof. -/
theorem _root_.IsPreconnected.inter_of_union_eq_univ [UnicoherentSpace X]
    (hs : IsPreconnected s) (ht : IsPreconnected t) (hsc : IsClosed s) (htc : IsClosed t)
    (h : s ∪ t = univ) : IsPreconnected (s ∩ t) := by
  sorry

/-- The same with connected sets: the intersection is then nonempty as well (§0.2). -/
theorem _root_.IsConnected.inter_of_union_eq_univ [UnicoherentSpace X]
    (hs : IsConnected s) (ht : IsConnected t) (hsc : IsClosed s) (htc : IsClosed t)
    (h : s ∪ t = univ) : IsConnected (s ∩ t) := by
  sorry

/-- Unicoherence in terms of connected sets (§0.2). -/
theorem unicoherentSpace_iff_isConnected_inter :
    UnicoherentSpace X ↔ ConnectedSpace X ∧ ∀ s t : Set X, IsClosed s → IsClosed t →
      IsConnected s → IsConnected t → s ∪ t = univ → IsConnected (s ∩ t) := by
  sorry

/-- Unicoherence is invariant under homeomorphisms (§0.3). -/
theorem _root_.Homeomorph.unicoherentSpace [UnicoherentSpace X] (e : X ≃ₜ Y) :
    UnicoherentSpace Y := by
  sorry

/-- Unicoherence is invariant under homeomorphisms, as an equivalence (§0.3). -/
theorem _root_.Homeomorph.unicoherentSpace_iff (e : X ≃ₜ Y) :
    UnicoherentSpace X ↔ UnicoherentSpace Y := by
  sorry

/-- A closed set is preconnected if and only if it is not the union of two disjoint nonempty
closed sets (§0.4). -/
theorem _root_.IsClosed.isPreconnected_iff_forall_disjoint (hs : IsClosed s) :
    IsPreconnected s ↔ ∀ c d : Set X, IsClosed c → IsClosed d → Disjoint c d → c ∪ d = s →
      c.Nonempty → d.Nonempty → False := by
  sorry

/-- A connected space is unicoherent if the intersection of two closed preconnected sets covering
it is never the union of two disjoint nonempty closed sets (§0.4). -/
theorem UnicoherentSpace.of_forall_not_disjoint [ConnectedSpace X]
    (H : ∀ s t c d : Set X, IsClosed s → IsClosed t → IsPreconnected s → IsPreconnected t →
      s ∪ t = univ → IsClosed c → IsClosed d → Disjoint c d → c ∪ d = s ∩ t → c.Nonempty →
      d.Nonempty → False) : UnicoherentSpace X := by
  sorry

/-! ## Layer 1: criteria and examples -/

/-- The cocycle criterion (§1.1): a connected space in which every `ZMod 2`-valued cocycle of
a cover by two open sets is a coboundary is unicoherent. -/
theorem UnicoherentSpace.of_forall_exists_continuousOn_eq_add [ConnectedSpace X]
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → U ∪ V = univ → ∀ g : X → ZMod 2,
      ContinuousOn g (U ∩ V) → ∃ a b : X → ZMod 2, ContinuousOn a U ∧ ContinuousOn b V ∧
        ∀ x ∈ U ∩ V, b x = a x + g x) :
    UnicoherentSpace X := by
  sorry

/-- On a simply connected, locally path-connected space every two-set `ZMod 2` cocycle is a
coboundary (§1.2). -/
theorem exists_continuousOn_eq_add_of_simplyConnectedSpace [SimplyConnectedSpace X]
    [LocallyPathConnectedSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {g : X → ZMod 2} (hg : ContinuousOn g (U ∩ V)) :
    ∃ a b : X → ZMod 2, ContinuousOn a U ∧ ContinuousOn b V ∧ ∀ x ∈ U ∩ V, b x = a x + g x := by
  sorry

/-- A simply connected, locally path-connected space is unicoherent (§1.2). -/
instance (priority := 100) _root_.SimplyConnectedSpace.unicoherentSpace [SimplyConnectedSpace X]
    [LocallyPathConnectedSpace X] : UnicoherentSpace X := by
  sorry

/-- A nonempty convex set in a locally convex real topological vector space is unicoherent
(§1.3). -/
theorem _root_.Convex.unicoherentSpace {E : Type*} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [LocallyConvexSpace ℝ E]
    {s : Set E} (hs : Convex ℝ s) (hne : s.Nonempty) : UnicoherentSpace s := by
  sorry

/-- The complex plane is unicoherent (§1.3). A check that instance search finds the instance of
§1.2, not a target. -/
example : UnicoherentSpace ℂ := inferInstance

/-- The real line is unicoherent (§1.3). A check that instance search finds the instance of
§1.2, not a target. -/
example : UnicoherentSpace ℝ := inferInstance

/-- The circle is not unicoherent (§1.4). -/
theorem not_unicoherentSpace_circle : ¬ UnicoherentSpace Circle := by
  sorry

/-- Eilenberg's criterion (§1.5): a connected normal space in which every continuous map to the
circle has a continuous real logarithm is unicoherent. -/
theorem UnicoherentSpace.of_forall_exists_exp_eq [ConnectedSpace X] [NormalSpace X]
    (H : ∀ f : C(X, Circle), ∃ g : C(X, ℝ), ∀ x, Circle.exp (g x) = f x) :
    UnicoherentSpace X := by
  sorry

/-! ## Layer 2: frontiers -/

/-- If `c` is preconnected and `cᶜ` is the union of two separated sets `a`, `b`, then `c ∪ b` is
preconnected (§2.1). -/
theorem _root_.IsPreconnected.union_of_compl_eq_union [PreconnectedSpace X] {a b c : Set X}
    (hc : IsPreconnected c) (hab : cᶜ = a ∪ b) (ha : Disjoint (closure a) b)
    (hb : Disjoint a (closure b)) : IsPreconnected (c ∪ b) := by
  sorry

/-- In a preconnected space, the complement of a component of the complement of a preconnected
set is preconnected (§2.1). -/
theorem _root_.IsPreconnected.compl_connectedComponentIn_compl [PreconnectedSpace X]
    (hs : IsPreconnected s) (x : X) : IsPreconnected (connectedComponentIn sᶜ x)ᶜ := by
  sorry

/-- In a unicoherent space, a preconnected set with preconnected complement has a preconnected
frontier (§2.2). -/
theorem _root_.IsPreconnected.frontier_of_compl [UnicoherentSpace X] (hs : IsPreconnected s)
    (hsc : IsPreconnected sᶜ) : IsPreconnected (frontier s) := by
  sorry

/-- In a unicoherent space, every component of the complement of a preconnected set has a
preconnected frontier (§2.3). -/
theorem _root_.IsPreconnected.frontier_connectedComponentIn_compl [UnicoherentSpace X]
    (hs : IsPreconnected s) (x : X) :
    IsPreconnected (frontier (connectedComponentIn sᶜ x)) := by
  sorry

/-- The frontier is connected when `s` is nonempty and `x ∉ s` (§2.3). -/
theorem _root_.IsConnected.frontier_connectedComponentIn_compl [UnicoherentSpace X]
    (hs : IsConnected s) {x : X} (hx : x ∉ s) :
    IsConnected (frontier (connectedComponentIn sᶜ x)) := by
  sorry

/-- The two sides of a closed set (§2.4). -/
theorem exists_isClosed_sides [ConnectedSpace X] [LocallyConnectedSpace X] {s h k : Set X}
    (hs : IsClosed s) (hh : IsClosed h) (hk : IsClosed k) (hhs : h ⊆ s) (hks : k ⊆ s)
    (hhk : Disjoint h k)
    (H : ∀ x ∉ s, frontier (connectedComponentIn sᶜ x) ⊆ h ∨
      frontier (connectedComponentIn sᶜ x) ⊆ k) :
    ∃ a b : Set X, IsClosed a ∧ IsClosed b ∧ Disjoint a b ∧ sᶜ ⊆ a ∪ b ∧ a ∩ s = h ∧
      b ∩ s = k := by
  sorry

/-- A decomposition of `s ∩ t` gives a component of `sᶜ` whose frontier is not preconnected
(§2.5). -/
theorem exists_not_isPreconnected_frontier_connectedComponentIn_compl [ConnectedSpace X]
    [LocallyConnectedSpace X] {h k : Set X} (hs : IsClosed s) (htc : IsClosed t)
    (ht : IsPreconnected t) (hst : s ∪ t = univ) (hh : IsClosed h) (hk : IsClosed k)
    (hhk : Disjoint h k) (hu : h ∪ k = s ∩ t) (hhne : h.Nonempty) (hkne : k.Nonempty) :
    ∃ x ∉ s, ¬ IsPreconnected (frontier (connectedComponentIn sᶜ x)) := by
  sorry

/-- The frontier theorem and its converse (§2.5). -/
theorem unicoherentSpace_iff_forall_isPreconnected_frontier [ConnectedSpace X]
    [LocallyConnectedSpace X] :
    UnicoherentSpace X ↔ ∀ s : Set X, IsClosed s → IsPreconnected s → ∀ x,
      IsPreconnected (frontier (connectedComponentIn sᶜ x)) := by
  sorry

/-- The converse of the frontier theorem (§2.5). -/
theorem UnicoherentSpace.of_forall_isPreconnected_frontier [ConnectedSpace X]
    [LocallyConnectedSpace X]
    (H : ∀ s : Set X, IsClosed s → IsPreconnected s → ∀ x,
      IsPreconnected (frontier (connectedComponentIn sᶜ x))) : UnicoherentSpace X := by
  sorry

/-- Complements of open sets (§2.6). -/
theorem exists_not_isPreconnected_compl_connectedComponentIn [UnicoherentSpace X]
    [LocallyConnectedSpace X] (hs : IsClosed s) (hns : ¬ IsPreconnected s) :
    ∃ x ∉ s, ¬ IsPreconnected (connectedComponentIn sᶜ x)ᶜ := by
  sorry

/-! ## Layer 3: separation -/

/-- The Phragmén–Brouwer property (§3.1). -/
theorem mem_connectedComponentIn_compl_union [UnicoherentSpace X] [LocallyConnectedSpace X]
    {a b : Set X} (ha : IsClosed a) (hb : IsClosed b) (hab : Disjoint a b) {x y : X}
    (hxa : y ∈ connectedComponentIn aᶜ x) (hxb : y ∈ connectedComponentIn bᶜ x) :
    y ∈ connectedComponentIn (a ∪ b)ᶜ x := by
  sorry

/-- Two disjoint closed sets with preconnected complements have a union with preconnected
complement (§3.2). -/
theorem _root_.IsPreconnected.compl_union [UnicoherentSpace X] [LocallyConnectedSpace X]
    {a b : Set X} (hac : IsPreconnected aᶜ) (hbc : IsPreconnected bᶜ) (ha : IsClosed a)
    (hb : IsClosed b) (hab : Disjoint a b) : IsPreconnected (a ∪ b)ᶜ := by
  sorry

/-- Two open preconnected sets covering the space have a preconnected intersection (§3.3). -/
theorem _root_.IsPreconnected.inter_of_isOpen_of_union_eq_univ [UnicoherentSpace X]
    [LocallyConnectedSpace X] (hs : IsPreconnected s) (ht : IsPreconnected t) (hso : IsOpen s)
    (hto : IsOpen t) (h : s ∪ t = univ) : IsPreconnected (s ∩ t) := by
  sorry

/-- Disjoint preconnected sets with `frontier s ⊆ frontier t` (§3.4). -/
theorem _root_.IsPreconnected.frontier_of_frontier_subset [UnicoherentSpace X]
    [LocallyConnectedSpace X] (hs : IsPreconnected s) (ht : IsPreconnected t)
    (hst : Disjoint s t) (hfr : frontier s ⊆ frontier t) : IsPreconnected (frontier s) := by
  sorry

/-- The converse of the Phragmén–Brouwer property for normal spaces (§3.5). -/
theorem UnicoherentSpace.of_forall_mem_connectedComponentIn_compl_union [ConnectedSpace X]
    [NormalSpace X]
    (H : ∀ a b : Set X, IsClosed a → IsClosed b → Disjoint a b → ∀ x y : X,
      y ∈ connectedComponentIn aᶜ x → y ∈ connectedComponentIn bᶜ x →
      y ∈ connectedComponentIn (a ∪ b)ᶜ x) : UnicoherentSpace X := by
  sorry

/-- The Phragmén–Brouwer property characterises unicoherence (§3.5). -/
theorem unicoherentSpace_iff_forall_mem_connectedComponentIn_compl_union [ConnectedSpace X]
    [LocallyConnectedSpace X] :
    UnicoherentSpace X ↔ ∀ a b : Set X, IsClosed a → IsClosed b → Disjoint a b → ∀ x y : X,
      y ∈ connectedComponentIn aᶜ x → y ∈ connectedComponentIn bᶜ x →
      y ∈ connectedComponentIn (a ∪ b)ᶜ x := by
  sorry

/-- The converse of the Phragmén–Brouwer property for locally connected spaces (§3.5). -/
theorem UnicoherentSpace.of_forall_mem_connectedComponentIn_compl_union_of_locallyConnectedSpace
    [ConnectedSpace X] [LocallyConnectedSpace X]
    (H : ∀ a b : Set X, IsClosed a → IsClosed b → Disjoint a b → ∀ x y : X,
      y ∈ connectedComponentIn aᶜ x → y ∈ connectedComponentIn bᶜ x →
      y ∈ connectedComponentIn (a ∪ b)ᶜ x) : UnicoherentSpace X := by
  sorry

/-- A closed set separating two points contains a closed preconnected set separating them
(§3.6). -/
theorem exists_isPreconnected_notMem_connectedComponentIn_compl [UnicoherentSpace X]
    [LocallyConnectedSpace X] (hs : IsClosed s) {x y : X}
    (hxy : y ∉ connectedComponentIn sᶜ x) :
    ∃ k ⊆ s, IsClosed k ∧ IsPreconnected k ∧ y ∉ connectedComponentIn kᶜ x := by
  sorry

/-- A closed set separating two points has a connected component separating them (§3.6). -/
theorem exists_notMem_connectedComponentIn_compl_connectedComponentIn [UnicoherentSpace X]
    [LocallyConnectedSpace X] (hs : IsClosed s) {x y : X}
    (hxy : y ∉ connectedComponentIn sᶜ x) :
    ∃ z ∈ s, y ∉ connectedComponentIn (connectedComponentIn s z)ᶜ x := by
  sorry

/-- A closed set which is minimal among the closed sets separating two points is preconnected
(§3.7). -/
theorem isPreconnected_of_minimal_notMem_connectedComponentIn_compl [UnicoherentSpace X]
    [LocallyConnectedSpace X] {x y : X}
    (hs : Minimal (fun k : Set X ↦ IsClosed k ∧ y ∉ connectedComponentIn kᶜ x) s) :
    IsPreconnected s := by
  sorry

/-- Two open preconnected sets with disjoint frontiers have a preconnected intersection (§3.8). -/
theorem _root_.IsPreconnected.inter_of_isOpen_of_disjoint_frontier [UnicoherentSpace X]
    [LocallyConnectedSpace X] (hs : IsPreconnected s) (ht : IsPreconnected t) (hso : IsOpen s)
    (hto : IsOpen t) (hd : Disjoint (frontier s) (frontier t)) : IsPreconnected (s ∩ t) := by
  sorry

/-- The union of a preconnected set and a component of its complement is preconnected (§3.9). -/
theorem _root_.IsPreconnected.union_connectedComponentIn_compl [PreconnectedSpace X]
    [LocallyConnectedSpace X] (hs : IsPreconnected s) (x : X) :
    IsPreconnected (s ∪ connectedComponentIn sᶜ x) := by
  sorry

/-- A connected, locally connected space in which two open preconnected sets covering the space
have a preconnected intersection is unicoherent (§3.9). -/
theorem UnicoherentSpace.of_forall_isPreconnected_inter_of_isOpen [ConnectedSpace X]
    [LocallyConnectedSpace X]
    (H : ∀ U V : Set X, IsOpen U → IsOpen V → IsPreconnected U → IsPreconnected V →
      U ∪ V = univ → IsPreconnected (U ∩ V)) : UnicoherentSpace X := by
  sorry

/-- Unicoherence in terms of open sets (§3.9). -/
theorem unicoherentSpace_iff_forall_isPreconnected_inter_of_isOpen [ConnectedSpace X]
    [LocallyConnectedSpace X] :
    UnicoherentSpace X ↔ ∀ U V : Set X, IsOpen U → IsOpen V → IsPreconnected U →
      IsPreconnected V → U ∪ V = univ → IsPreconnected (U ∩ V) := by
  sorry

/-! ## Layer 4: maps -/

/-- The image of a unicoherent space under a continuous closed surjection with connected fibres
is unicoherent (§4.1). -/
theorem UnicoherentSpace.of_isClosedMap [UnicoherentSpace X] {f : X → Y} (hf : Continuous f)
    (hcl : IsClosedMap f) (hsurj : Function.Surjective f)
    (hfib : ∀ y, IsPreconnected (f ⁻¹' {y})) : UnicoherentSpace Y := by
  sorry

/-! ## Layer 5: cocycles and continuous logarithms -/

/-- The sides of a component of `(p ∪ q)ᶜ` (§5.1). -/
theorem exists_isClosed_sides_connectedComponentIn_compl_union [UnicoherentSpace X]
    [LocallyConnectedSpace X] {p q : Set X} (hp : IsClosed p) (hq : IsClosed q)
    (hpq : Disjoint p q) (x : X) :
    ∃ a b : Set X, IsClosed a ∧ IsClosed b ∧ Disjoint a b ∧
      a ∪ b = (connectedComponentIn (p ∪ q)ᶜ x)ᶜ ∧
      closure (connectedComponentIn (p ∪ q)ᶜ x) ∩ a ⊆ p ∧
      closure (connectedComponentIn (p ∪ q)ᶜ x) ∩ b ⊆ q := by
  sorry

/-- The cocycle criterion is an equivalence (§5.2). -/
theorem unicoherentSpace_iff_forall_exists_continuousOn_eq_add [ConnectedSpace X]
    [LocallyConnectedSpace X] :
    UnicoherentSpace X ↔ ∀ U V : Set X, IsOpen U → IsOpen V → U ∪ V = univ → ∀ g : X → ZMod 2,
      ContinuousOn g (U ∩ V) → ∃ a b : X → ZMod 2, ContinuousOn a U ∧ ContinuousOn b V ∧
        ∀ x ∈ U ∩ V, b x = a x + g x := by
  sorry

/-- The cocycle theorem (§5.2). -/
theorem UnicoherentSpace.exists_continuousOn_eq_add [UnicoherentSpace X]
    [LocallyConnectedSpace X] {G : Type*} [AddCommGroup G] [TopologicalSpace G]
    [DiscreteTopology G] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    {g : X → G} (hg : ContinuousOn g (U ∩ V)) :
    ∃ a b : X → G, ContinuousOn a U ∧ ContinuousOn b V ∧ ∀ x ∈ U ∩ V, b x = a x + g x := by
  sorry

/-- The circle minus a point has a continuous logarithm (§5.3). -/
theorem _root_.Circle.exists_continuousOn_exp_eq (w₀ : Circle) :
    ∃ l : Circle → ℝ, ContinuousOn l {w₀}ᶜ ∧ ∀ w, w ≠ w₀ → Circle.exp (l w) = w := by
  sorry

/-- Eilenberg's criterion is an equivalence (§5.3). -/
theorem unicoherentSpace_iff_forall_exists_exp_eq [ConnectedSpace X] [LocallyConnectedSpace X]
    [NormalSpace X] :
    UnicoherentSpace X ↔ ∀ f : C(X, Circle), ∃ g : C(X, ℝ), ∀ x, Circle.exp (g x) = f x := by
  sorry

/-- The gluing theorem (§5.3). -/
theorem exists_continuous_forall_exists_intCast [UnicoherentSpace X] [LocallyConnectedSpace X]
    {p q : Set X} {u v : X → ℝ} (hp : IsClosed p) (hq : IsClosed q) (hpq : Disjoint p q)
    (hu : ContinuousOn u pᶜ) (hv : ContinuousOn v qᶜ)
    (huv : ∀ x, x ∉ p → x ∉ q → ∃ n : ℤ, v x - u x = n) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, x ∉ p → ∃ n : ℤ, g x - u x = n) ∧
      ∀ x, x ∉ q → ∃ n : ℤ, g x - v x = n := by
  sorry

/-- Continuous logarithms on unicoherent, locally connected spaces (§5.3). -/
theorem UnicoherentSpace.exists_exp_eq [UnicoherentSpace X] [LocallyConnectedSpace X]
    (f : C(X, Circle)) : ∃ g : C(X, ℝ), ∀ x, Circle.exp (g x) = f x := by
  sorry

/-- Retracts (§5.4). -/
theorem UnicoherentSpace.of_retraction [UnicoherentSpace X] [LocallyConnectedSpace X]
    (r : C(X, Y)) (i : C(Y, X)) (h : ∀ y, r (i y) = y) : UnicoherentSpace Y := by
  sorry

/-- Cocycles on a product (§5.5). -/
theorem exists_continuousOn_eq_add_prod [PreconnectedSpace Y] [LocallyConnectedSpace Y]
    {G : Type*} [AddCommGroup G] [TopologicalSpace G] [DiscreteTopology G]
    (hX : ∀ U V : Set X, IsOpen U → IsOpen V → U ∪ V = univ → ∀ g : X → G,
      ContinuousOn g (U ∩ V) → ∃ a b : X → G, ContinuousOn a U ∧ ContinuousOn b V ∧
        ∀ x ∈ U ∩ V, b x = a x + g x)
    (hY : ∀ U V : Set Y, IsOpen U → IsOpen V → U ∪ V = univ → ∀ g : Y → G,
      ContinuousOn g (U ∩ V) → ∃ a b : Y → G, ContinuousOn a U ∧ ContinuousOn b V ∧
        ∀ y ∈ U ∩ V, b y = a y + g y)
    {U V : Set (X × Y)} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ) {g : X × Y → G}
    (hg : ContinuousOn g (U ∩ V)) :
    ∃ a b : X × Y → G, ContinuousOn a U ∧ ContinuousOn b V ∧ ∀ z ∈ U ∩ V, b z = a z + g z := by
  sorry

/-- Products (§5.5). -/
instance UnicoherentSpace.prod [UnicoherentSpace X] [UnicoherentSpace Y]
    [LocallyConnectedSpace X] [LocallyConnectedSpace Y] : UnicoherentSpace (X × Y) := by
  sorry

/-- Spheres of dimension at least two (§5.6). -/
theorem unicoherentSpace_sphere_euclideanSpace {n : ℕ} (hn : 2 ≤ n) :
    UnicoherentSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) := by
  sorry

/-- Two solutions of the same cocycle problem on a preconnected set differ by a constant
(§5.7). -/
theorem _root_.IsPreconnected.exists_eq_add_of_eq_add {G : Type*} [AddCommGroup G]
    [TopologicalSpace G] [DiscreteTopology G] {C U V : Set X} (hC : IsPreconnected C)
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ) {g a b a' b' : X → G}
    (ha : ContinuousOn a (C ∩ U)) (hb : ContinuousOn b (C ∩ V)) (ha' : ContinuousOn a' (C ∩ U))
    (hb' : ContinuousOn b' (C ∩ V)) (hab : ∀ x ∈ C, x ∈ U → x ∈ V → b x = a x + g x)
    (hab' : ∀ x ∈ C, x ∈ U → x ∈ V → b' x = a' x + g x) :
    ∃ κ : G, (∀ x ∈ C, x ∈ U → a x = a' x + κ) ∧ ∀ x ∈ C, x ∈ V → b x = b' x + κ := by
  sorry

/-- The union of two closed, unicoherent, locally connected subspaces with a connected
intersection is unicoherent (§5.7). -/
theorem UnicoherentSpace.of_isClosed_union {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    [UnicoherentSpace A] [UnicoherentSpace B] [LocallyConnectedSpace A] [LocallyConnectedSpace B]
    (hAB : A ∪ B = univ) (hC : IsConnected (A ∩ B)) : UnicoherentSpace X := by
  sorry

/-- A locally connected space which is the union of two open unicoherent subspaces with a
connected intersection is unicoherent (§5.7). -/
theorem UnicoherentSpace.of_isOpen_union [LocallyConnectedSpace X] {A B : Set X} (hA : IsOpen A)
    (hB : IsOpen B) [UnicoherentSpace A] [UnicoherentSpace B] (hAB : A ∪ B = univ)
    (hC : IsConnected (A ∩ B)) : UnicoherentSpace X := by
  sorry

/-- A locally connected space which is the union of a directed family of open unicoherent
subspaces is unicoherent (§5.8). -/
theorem UnicoherentSpace.of_directed_iUnion [LocallyConnectedSpace X] {ι : Sort*} [Nonempty ι]
    {u : ι → Set X} (hu : ∀ i, IsOpen (u i)) (hdir : Directed (· ⊆ ·) u)
    (hcover : ⋃ i, u i = univ) [∀ i, UnicoherentSpace (u i)] : UnicoherentSpace X := by
  sorry

end TauCetiRoadmap.UnicoherentSpaces
