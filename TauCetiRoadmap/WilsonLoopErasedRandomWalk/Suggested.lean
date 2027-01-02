module

public import Mathlib
public import TauCeti.Probability.Process.Occupation.Measure
public import TauCeti.Probability.Process.PathLaw.Filtration
public import TauCeti.MeasureTheory.MeasurableSpace.List
public import TauCeti.Combinatorics.ElectricalNetwork.AldousBroder
public import TauCeti.Probability.MarkovChain.Cylinder
public import TauCeti.Probability.MarkovChain.MeanHittingTime.LinearSystem

/-!
# Wilson's algorithm and loop-erased random walk

**This file is not the roadmap.** The README is the definitive specification.
Statements with `sorry` are proposed targets. The small examples check the actual
definitions. The law comparisons use the proposed Wilson and branch theorems.

The random input has one independent trajectory per vertex. A deterministic
permutation uses each trajectory once, stopping at time zero for a vertex
already in the tree. The output has the very type of the edge sets under
`TauCeti.ElectricalNetwork.ust`.
-/

public section

open MeasureTheory ProbabilityTheory SimpleGraph TauCeti TauCeti.Probability

namespace TauCetiRoadmap.WilsonLoopErasedRandomWalk

noncomputable section

variable {V : Type*} [DecidableEq V]

/-- §1.1. Extend the current simple path, or delete everything after the repeated vertex. -/
def push (l : List V) (x : V) : List V :=
  if x ∈ l then l.take (l.idxOf x + 1) else l ++ [x]

/-- §1.1. Chronological loop erasure scans the vertices from left to right. -/
def eraseLoops (w : List V) : List V := w.foldl push []

/-- Push truncates a simple prefix ending at the new vertex. -/
private theorem push_end (u v : List V) (x : V) (h : x ∉ u) :
    push (u ++ x :: v) x = u ++ [x] := by
  simp [push, List.idxOf_append_of_notMem h, List.take_append]

/-- §1.1. Translate the scan to Mathlib walks, with both reversals. -/
theorem chronological {G : SimpleGraph V} {x y : V} (p : G.Walk x y) :
    eraseLoops p.support = p.reverse.bypass.reverse.support := by
  suffices h : ∀ {a b : V} (q : G.Walk a b),
      eraseLoops q.support.reverse = q.bypass.support.reverse by
    simpa using h p.reverse
  intro a b q
  induction q with
  | nil => rfl
  | @cons a b c e q ih =>
    rw [Walk.support_cons, List.reverse_cons, eraseLoops, List.foldl_append,
      List.foldl_cons, List.foldl_nil, ← eraseLoops, ih, Walk.bypass]
    dsimp only
    split_ifs with ha
    · obtain ⟨v, hv⟩ := q.bypass.support_dropUntil_suffix_support ha
      let w := (q.bypass.dropUntil a ha).reverse
      have hw : w.support.Nodup := (q.bypass_isPath.dropUntil ha).reverse.support_nodup
      rw [← hv, List.reverse_append, ← Walk.support_reverse]
      change push (w.support ++ v.reverse) a = w.support
      rw [← w.dropLast_support_concat] at hw ⊢
      rw [List.append_assoc, List.singleton_append]
      exact push_end _ _ _ fun hx => by
        simpa using (List.nodup_append.mp hw).2.2 a hx
    · simp [push, ha]

/-- Reading a vertex twice has the same effect as reading it once. -/
private theorem push_twice (l : List V) (x : V) : push (push l x) x = push l x := by
  have step (a : V) (t : List V) (h : x ≠ a) : push (a :: t) x = a :: push t x := by
    by_cases hm : x ∈ t <;> simp [push, h, h.symm, hm]
  induction l with
  | nil => simp [push]
  | cons a t ih =>
    by_cases h : x = a
    · subst a
      simp [push]
    · rw [step a t h, step a _ h, ih]

/-- §1.1. Waiting steps may be suppressed before the scan. -/
theorem erase_stays (w : List V) :
    eraseLoops (w.destutter (· ≠ ·)) = eraseLoops w := by
  suffices h : ∀ (t l : List V),
      (t.destutter (· ≠ ·)).foldl push l = t.foldl push l from h w []
  intro t
  induction t with
  | nil => intro l; rfl
  | cons a t ih =>
    intro l
    cases t with
    | nil => rfl
    | cons b t =>
      rw [List.destutter_cons_cons]
      by_cases h : a = b
      · subst b
        simpa [List.destutter_cons', push_twice] using ih l
      · simpa [h, List.destutter_cons'] using ih (push l a)

/-- A walk in the complete graph whose two erasure orders disagree. -/
def sample : (⊤ : SimpleGraph (Fin 5)).Walk 0 4 :=
  .cons (v := 1) (by decide) <| .cons (v := 2) (by decide) <|
  .cons (v := 0) (by decide) <| .cons (v := 3) (by decide) <|
  .cons (v := 1) (by decide) <| .cons (v := 4) (by decide) .nil

/-- §1.1. Sanity check for the order of erasure on a walk in the complete graph. -/
theorem order_matters :
    sample.support = [0, 1, 2, 0, 3, 1, 4] ∧
    sample.bypass.support = [0, 1, 4] ∧
    sample.reverse.bypass.reverse.support = [0, 3, 1, 4] ∧
    eraseLoops sample.support = [0, 3, 1, 4] := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- §1.2. Include the first hit. Use the empty word on paths which never hit. -/
def stopped (S : Finset V) (ω : ℕ → V) : List V :=
  let t := Function.hittingAfter ω (S : Set V) 0
  if t = ⊤ then [] else (List.range (t.untopD 0 + 1)).map ω

/-- §1.2. Loop erasure of the stopped walk. -/
def lerw (S : Finset V) (ω : ℕ → V) : List V := eraseLoops (stopped S ω)

/-- §3.1. The undirected edge set of a vertex list. -/
def links (w : List V) : Finset (Sym2 V) :=
  ((w.zip w.tail).map fun e => s(e.1, e.2)).toFinset

/-- §3.1. The vertices and edges after processing an arbitrary initial list of starts. -/
def grow (r : V) (l : List V) (W : V → ℕ → V) : Finset V × Finset (Sym2 V) :=
  l.foldl (fun t x =>
    let w := lerw t.1 (W x)
    (t.1 ∪ w.toFinset, t.2 ∪ links w)) ({r}, ∅)

/-- §3.1. Wilson's algorithm returns just the edges. -/
def wilson (r : V) (l : List V) (W : V → ℕ → V) : Finset (Sym2 V) :=
  (grow r l W).2

/-- §3.1. Every vertex, including the root, occurs exactly once. -/
def Schedule (l : List V) : Prop := l.Nodup ∧ ∀ x, x ∈ l

open Classical in
/-- §4.1. The unique simple path in a tree, with a default on other graphs. -/
def branch (x y : V) (T : Finset (Sym2 V)) : List V :=
  if h : (fromEdgeSet (T : Set (Sym2 V))).IsTree then
    (h.existsUnique_path x y).exists.choose.support
  else []

omit [DecidableEq V] in
/-- §4.1. Reversing the path in the tree interchanges its ends. -/
theorem branch_reverse (x y : V) (T : Finset (Sym2 V)) :
    (branch x y T).reverse = branch y x T := by
  unfold branch
  split_ifs with h
  · rw [← Walk.support_reverse]
    exact congrArg Walk.support <| (h.existsUnique_path y x).unique
      (h.existsUnique_path x y).exists.choose_spec.reverse
      (h.existsUnique_path y x).exists.choose_spec
  · rfl

/-- §3.1. A schedule exists starting at any prescribed vertex. -/
theorem schedule_first [Fintype V] (x : V) :
    Schedule (x :: (Finset.univ.erase x).toList) := by
  constructor
  · simp [Finset.nodup_toList]
  · intro y
    by_cases h : y = x <;> simp [h]

variable [Fintype V] [MeasurableSpace V] [MeasurableSingletonClass V]

/-- §1.2. The erasure is measurable on all inputs, even for an empty target. -/
theorem measurable_lerw (S : Finset V) : Measurable (lerw S) := by
  let f : (ℕ → V) × WithTop ℕ → List V := fun p =>
    if p.2 = ⊤ then [] else (List.range (p.2.untopD 0 + 1)).map p.1
  have hf : Measurable f := by
    refine measurable_from_prod_countable_left fun t => ?_
    by_cases h : t = ⊤
    · simp [f, h]
    · simpa only [f, ite_eq_right h] using
        (measurable_list_map (α := V) (List.range (t.untopD 0 + 1)))
  have ht := measurable_hittingAfter_coord (S.measurableSet) 0
  exact (Measurable.of_discrete (f := eraseLoops (V := V))).comp
    (hf.comp (measurable_id.prodMk ht))

/-- §3.1. Measurability is independent of the graph and of the choice of starts. -/
theorem measurable_wilson (r : V) (l : List V) : Measurable (wilson r l) := by
  suffices h : Measurable (grow r l) from measurable_snd.comp h
  induction l using List.reverseRecOn with
  | nil => exact measurable_const
  | append_singleton l x ih =>
    let f : (ℕ → V) × (Finset V × Finset (Sym2 V)) → Finset V × Finset (Sym2 V) :=
      fun p =>
        let w := lerw p.2.1 p.1
        (p.2.1 ∪ w.toFinset, p.2.2 ∪ links w)
    have hf : Measurable f := by
      refine measurable_from_prod_countable_left fun t => ?_
      let g : List V → Finset V × Finset (Sym2 V) :=
        fun w => (t.1 ∪ w.toFinset, t.2 ∪ links w)
      exact (Measurable.of_discrete (f := g)).comp (measurable_lerw t.1)
    have he : grow r (l ++ [x]) = fun W => f (W x, grow r l W) := by
      funext W
      simp only [grow, List.foldl_append, List.foldl_cons, List.foldl_nil, f]
    rw [he]
    exact hf.comp ((measurable_pi_apply x).prodMk ih)

variable (N : ElectricalNetwork V)

/-- §1.2. One network trajectory started at the given vertex. -/
def trajectory (x : V) : Measure (ℕ → V) := markovChainLaw (Measure.dirac x) N.walk

/-- §1.2. A stopped branch is almost surely a simple path with only its last vertex in the target. -/
theorem lerw_path (hN : N.graph.Connected) {S : Finset V} (hS : S.Nonempty) (x : V) :
    ∀ᵐ ω ∂trajectory N x, ∃ y ∈ S, ∃ p : N.graph.Walk x y,
      p.IsPath ∧ (∀ z ∈ p.support.dropLast, z ∉ S) ∧ lerw S ω = p.support := by
  sorry

/-- §2.1. Real mass at y of the occupation measure strictly before the first hit of S. -/
def green (S : Finset V) (x y : V) : ℝ :=
  ((trajectory N x).occupationMeasure (fun n ω => ω n)
    (fun ω => Function.hittingAfter ω (S : Set V) 0)).real {y}

omit [DecidableEq V] in
/-- §2.1. At time n the surviving words avoid S through n, including the last letter. -/
theorem green_eq_tsum (S : Finset V) (x y : V) :
    green N S x y = ∑' n : ℕ, (trajectory N x).real {ω | ω n = y ∧ ∀ j ≤ n, ω j ∉ S} := by
  have : IsProbabilityMeasure (trajectory N x) := by unfold trajectory; infer_instance
  rw [green, measureReal_def, Measure.occupationMeasure_apply_singleton
    (fun n => (measurable_pi_apply n).aemeasurable),
    ENNReal.tsum_toReal_eq (fun _ => measure_ne_top _ _)]
  refine tsum_congr fun n => ?_
  have avoid (ω : ℕ → V) :
      (n : WithTop ℕ) < Function.hittingAfter ω (S : Set V) 0 ↔ ∀ j ≤ n, ω j ∉ S := by
    rw [← not_le, Nat.cast_withTop, Function.hittingAfter_le_iff]
    simp
  simp only [avoid, measureReal_def]

/-- §2.1. Summability of the visit probabilities on a connected network. -/
theorem green_summable (hN : N.graph.Connected) {S : Finset V} (hS : S.Nonempty) (x y : V) :
    Summable (fun n : ℕ => (trajectory N x).real {ω | ω n = y ∧ ∀ j ≤ n, ω j ∉ S}) := by
  sorry

/-- §2.1. Kill each listed vertex after taking its diagonal factor. -/
def factors (S : Finset V) : List V → ℝ
  | [] => 1
  | x :: xs => green N S x x * factors (insert x S) xs

/-- §2.1. The diagonal product is invariant under permutations, even with repeated vertices. -/
theorem factors_perm (hN : N.graph.Connected) {S : Finset V} (hS : S.Nonempty)
    {l l' : List V} (hp : l.Perm l') :
    factors N S l = factors N S l' := by
  sorry

/-- §2.2. Product of transition probabilities along the given word. -/
def transitions (w : List V) : ℝ :=
  ((w.zip w.tail).map fun e => (N.walk e.1).real {e.2}).prod

/-- §2.2. A prescribed branch probability, including the trivial branch when x belongs to S. -/
theorem lerw_mass (hN : N.graph.Connected) {S : Finset V} {x y : V}
    (hy : y ∈ S) {p : N.graph.Walk x y} (hp : p.IsPath)
    (hd : ∀ z ∈ p.support.dropLast, z ∉ S) :
    (trajectory N x).real {ω | lerw S ω = p.support} =
      factors N S p.support.dropLast * transitions N p.support := by
  sorry

/-- §3.1. Use independent network walks indexed by the starting vertex. -/
def input : Measure (V → ℕ → V) := Measure.pi (trajectory N)

omit [DecidableEq V] in
/-- §3.1. Sanity check that the product is a probability law even without connectedness. -/
theorem input_probability : IsProbabilityMeasure (input N) := by
  unfold input trajectory
  infer_instance

/-- §3.1. Every step terminates and the tree spans almost surely. -/
theorem termination [DecidableRel N.graph.Adj] (hN : N.graph.Connected)
    (r : V) {l : List V} (hl : Schedule l) :
    ∀ᵐ W ∂input N, (∀ a x b, l = a ++ x :: b →
      Function.hittingAfter (W x) ((grow r a W).1 : Set V) 0 ≠ ⊤) ∧
      (grow r l W).1 = Finset.univ ∧ wilson r l W ∈ N.graph.spanningTrees := by
  sorry

/-- §3.2. Unnormalized formula from the successive probabilities of the forced branches. -/
theorem tree_mass [DecidableRel N.graph.Adj] (hN : N.graph.Connected)
    (r : V) {l : List V} (hl : Schedule l)
    {T : Finset (Sym2 V)} (hT : T ∈ N.graph.spanningTrees) :
    (input N).real {W | wilson r l W = T} =
      factors N {r} (l.erase r) * (∏ e ∈ T, N.edgeCond e) /
        (∏ x ∈ Finset.univ.erase r, N.weight x) := by
  sorry

/-- §3.2. Wilson's algorithm samples the existing weighted spanning-tree measure. -/
theorem wilson_law (hN : N.graph.Connected) (r : V) {l : List V} (hl : Schedule l) :
    (input N).map (wilson r l) = N.ust := by
  sorry

/-- §3.2. Root and order independence in law, using the proposed Wilson theorem twice. -/
theorem independent_of_order (hN : N.graph.Connected) (r r' : V)
    {l l' : List V} (hl : Schedule l) (hl' : Schedule l') :
    (input N).map (wilson r l) = (input N).map (wilson r' l') := by
  rw [wilson_law N hN r hl, wilson_law N hN r' hl']

/-- §3.2. Compare the output law to Aldous–Broder via the proposed Wilson theorem. -/
theorem same_as_first_entrance (hN : N.graph.Connected) (r x : V)
    {l : List V} (hl : Schedule l) :
    (input N).map (wilson r l) = (trajectory N x).map firstEntranceTree := by
  rw [wilson_law N hN r hl, trajectory, N.map_firstEntranceTree hN.preconnected]

/-- §4.1. Identify the path between any two vertices in a random tree. -/
theorem branch_law (hN : N.graph.Connected) (x y : V) :
    N.ust.map (branch x y) = (trajectory N x).map (lerw {y}) := by
  sorry

/-- §4.1. Reversibility follows from the proposed branch law, even at equal endpoints. -/
theorem reversible (hN : N.graph.Connected) (x y : V) :
    (trajectory N x).map (fun ω => (lerw {y} ω).reverse) =
      (trajectory N y).map (lerw {x}) := by
  have hm : Measurable (List.reverse : List V → List V) := .of_discrete
  have hb : Measurable (branch x y) := .of_discrete
  have hl := measurable_lerw ({y} : Finset V)
  rw [← Function.comp_def, ← Measure.map_map hm hl, ← branch_law N hN x y,
    Measure.map_map hm hb, ← branch_law N hN y x]
  simp only [Function.comp_def, branch_reverse]

end

end TauCetiRoadmap.WilsonLoopErasedRandomWalk
