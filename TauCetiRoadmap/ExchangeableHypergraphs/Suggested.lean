module

public import Mathlib
public import TauCeti.Probability.Kernel.Randomization
public import TauCeti.Probability.Kernel.ConditionalRandomization
public import TauCeti.MeasureTheory.Constructions.ProdProjective
public import TauCeti.Algebra.GroupAction.FiniteSupportPerm
public import TauCeti.Combinatorics.DenseGraphLimits.ExchangeableGraphLaw.Compatibility

/-!
# Exchangeable arrays of finite arity: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

An array of arity `k` is indexed by the `k`-element subsets of `ℕ`. It is jointly exchangeable
when relabelling the vertices by a permutation of `ℕ` does not change its law. The
Hoover–Kallenberg representation codes such an array from independent uniform variables indexed by
the subsets of `ℕ` with at most `k` elements:

```text
X e = F (ξ a)_{a ⊆ e},
```

read through the increasing enumeration of `e`, with `F` symmetric under the permutations of the
`k` positions. For `k = 3` the variables are one global variable, one per vertex, one per pair and
one per triple; the pair variables, shared by the triples through a pair, are what arity three adds
to the two-dimensional theorem.

Stated here: `k`-sets and their relabelling, joint exchangeability, the subset noise, symmetric
codings and the coding array; the explicit arity-three coding; the representation theorem in general
arity and for arity three; graded and layered arrays, Austin's enrichment (extended to record every
grade through the reservoir) and local views; invariance under restriction to the even vertices;
exchangeability of the enrichment; relative independence (Proposition 3.12); locality of the
conditional laws; rank reduction (Proposition 3.13) as a joint law of the enrichment and the top
colours, in a sampled form, and in arity three; dissociation, and its agreement with ergodicity and
extremality; hypergraphons, their samples, the hypergraphon mixture (Austin, Theorem 4.1) and the
single hypergraphon of an exchangeable dissociated law; and, at arity two, the graph law, its
exchangeability, the graphon sample of a hypergraphon, and the Diaconis–Janson mixing measure
through a symmetric coding.

Proved here: codings by symmetric functions are jointly exchangeable; the explicit arity-three
coding is the general coding at `k = 3`, through `tripleViewEquiv`; the arity-three representation
from the general one; measurability of the enrichment; rank reduction as a joint law, from relative
independence and locality, through Tau Ceti's finite-family gluing
`iCondIndepFun.map_prod_pi_eq_of_map_prod_eq` and uniqueness from finite-dimensional marginals; the
sampled form of rank reduction from the joint-law form and invariance under restriction; the
measurable equivalence `localViewThreeEquiv`, which commutes with the local views
(`localToThree_view`); rank reduction in arity three from the general theorem; and exchangeability
of hypergraphon samples, from the easy direction. Three sanity checks hold by unfolding the
definitions: `unitIntervalCoding_perm`, `viewThree_pair_eq` and `toThree_enrich_embedThree`.

Admitted: the representation theorem in general arity, invariance under restriction, exchangeability
of the enrichment, relative independence and locality; the agreement of dissociation, ergodicity and
extremality; the hypergraphon mixture and the single hypergraphon of a dissociated law; and, at
arity two, exchangeability of the graph law, the graphon sample and the mixing measure.
-/

@[expose] public section

noncomputable section

open MeasureTheory unitInterval

namespace TauCetiRoadmap.ExchangeableHypergraphs

/-! ## `k`-sets, relabelling and joint exchangeability -/

/-- The `k`-element subsets of `ℕ`, the index set of an array of arity `k`. -/
abbrev KSet (k : ℕ) := {s : Finset ℕ // s.card = k}

/-- Relabel a `k`-set by a permutation of `ℕ`. -/
def KSet.relabel {k : ℕ} (τ : Equiv.Perm ℕ) (e : KSet k) : KSet k :=
  ⟨e.1.map τ.toEmbedding, by rw [Finset.card_map, e.2]⟩

/-- **Joint exchangeability** of an array of arity `k`: relabelling the vertices by any permutation
of `ℕ` does not change the law of the array. -/
def JointlyExchangeable {Ω α : Type*} [MeasurableSpace Ω] [MeasurableSpace α] {k : ℕ}
    (μ : Measure Ω) (X : KSet k → Ω → α) : Prop :=
  ∀ τ : Equiv.Perm ℕ, (μ.map fun ω e => X (e.relabel τ) ω) = μ.map fun ω e => X e ω

/-! ## Subset noise and codings -/

/-- The subsets of `ℕ` with at most `k` elements, which index the noise of an arity-`k` coding. -/
abbrev SubsetIndex (k : ℕ) := {s : Finset ℕ // s.card ≤ k}

/-- Independent uniform variables indexed by the subsets of `ℕ` with at most `k` elements. -/
def subsetNoise (k : ℕ) : Measure (SubsetIndex k → I) :=
  Measure.infinitePi fun _ => (volume : Measure I)

/-- The subset noise is a probability measure. -/
instance (k : ℕ) : IsProbabilityMeasure (subsetNoise k) := by
  unfold subsetNoise; infer_instance

/-- The increasing enumeration of a `k`-set. -/
def KSet.enum {k : ℕ} (e : KSet k) : Fin k ↪ ℕ :=
  (e.1.orderEmbOfFin e.2).toEmbedding

/-- The image of a set of positions under an embedding into `ℕ` has at most `k` elements. -/
theorem card_map_le {k : ℕ} (f : Fin k ↪ ℕ) (a : Finset (Fin k)) : (a.map f).card ≤ k := by
  rw [Finset.card_map]
  exact (Finset.card_le_univ a).trans_eq (Fintype.card_fin k)

/-- The noise of a `k`-set `e`, read through its increasing enumeration: the variable at a subset
`a` of the positions is the variable of the corresponding subset of `e`. -/
def localNoise {k : ℕ} (e : KSet k) (u : SubsetIndex k → I) : Finset (Fin k) → I :=
  fun a => u ⟨a.map e.enum, card_map_le e.enum a⟩

/-- A coding is symmetric when permuting the `k` positions does not change its value. -/
def IsSymmetric {k : ℕ} {α : Type*} (F : (Finset (Fin k) → I) → α) : Prop :=
  ∀ (π : Equiv.Perm (Fin k)) (v : Finset (Fin k) → I), F (fun a => v (a.map π.toEmbedding)) = F v

/-- The Hoover–Kallenberg coding of an array of arity `k`. -/
def setArray {k : ℕ} {α : Type*} (F : (Finset (Fin k) → I) → α) (e : KSet k)
    (u : SubsetIndex k → I) : α :=
  F (localNoise e u)

/-! ## The easy direction -/

/-- Two embeddings of `Fin k` with the same range differ by a permutation of `Fin k`. -/
theorem exists_perm_comp_eq {k : ℕ} {f g : Fin k ↪ ℕ} (h : Set.range f = Set.range g) :
    ∃ π : Equiv.Perm (Fin k), ∀ m, f (π m) = g m := by
  have hg (m : Fin k) : ∃ m', f m' = g m := (h.symm ▸ Set.mem_range_self m : g m ∈ Set.range f)
  choose φ hφ using hg
  have hinj : Function.Injective φ := fun a b hab => g.injective (by rw [← hφ, ← hφ, hab])
  exact ⟨Equiv.ofBijective φ (Finite.injective_iff_bijective.1 hinj), hφ⟩

/-- Relabelling the subset noise along a permutation of `ℕ`. -/
def SubsetIndex.relabel {k : ℕ} (τ : Equiv.Perm ℕ) : SubsetIndex k ≃ SubsetIndex k where
  toFun s := ⟨s.1.map τ.toEmbedding, by rw [Finset.card_map]; exact s.2⟩
  invFun s := ⟨s.1.map τ.symm.toEmbedding, by rw [Finset.card_map]; exact s.2⟩
  left_inv s := Subtype.ext (by simp [Finset.map_map])
  right_inv s := Subtype.ext (by simp [Finset.map_map])

/-- Pathwise equivariance: relabelling the index of a symmetric coding is relabelling its noise. -/
theorem setArray_relabel {k : ℕ} {α : Type*} {F : (Finset (Fin k) → I) → α} (hF : IsSymmetric F)
    (τ : Equiv.Perm ℕ) (e : KSet k) (u : SubsetIndex k → I) :
    setArray F (e.relabel τ) u = setArray F e (u ∘ SubsetIndex.relabel τ) := by
  -- the enumeration of the relabelled set is the relabelled enumeration, up to a permutation
  obtain ⟨π, hπ⟩ := exists_perm_comp_eq (f := (e.relabel τ).enum)
    (g := e.enum.trans τ.toEmbedding) (by
      ext n
      simp only [KSet.enum, Set.mem_range, Function.Embedding.trans_apply,
        Equiv.coe_toEmbedding, RelEmbedding.coe_toEmbedding]
      constructor
      · rintro ⟨m, hm⟩
        have hmem : n ∈ (e.relabel τ).1 := hm ▸ Finset.orderEmbOfFin_mem _ _ m
        obtain ⟨x, hx, rfl⟩ := Finset.mem_map.1 hmem
        obtain ⟨j, hj⟩ := (Finset.range_orderEmbOfFin e.1 e.2).symm ▸ (Finset.mem_coe.2 hx :
          x ∈ (e.1 : Set ℕ))
        exact ⟨j, by simp [hj]⟩
      · rintro ⟨m, rfl⟩
        have hmem : τ (e.1.orderEmbOfFin e.2 m) ∈ (e.relabel τ).1 :=
          Finset.mem_map_of_mem _ (Finset.orderEmbOfFin_mem _ _ m)
        have := (Finset.range_orderEmbOfFin _ (e.relabel τ).2).symm ▸
          (Finset.mem_coe.2 hmem : _ ∈ ((e.relabel τ).1 : Set ℕ))
        exact this)
  unfold setArray
  rw [← hF π]
  congr 1
  funext a
  simp only [localNoise, Function.comp_apply, SubsetIndex.relabel, Equiv.coe_fn_mk]
  congr 1
  apply Subtype.ext
  simp only [Finset.map_map]
  congr 1
  ext m
  simpa using hπ m

/-- Relabelling the noise preserves the law of the subset noise. -/
theorem map_comp_relabel_subsetNoise {k : ℕ} (τ : Equiv.Perm ℕ) :
    (subsetNoise k).map (fun u => u ∘ SubsetIndex.relabel τ) = subsetNoise k := by
  simp only [subsetNoise]
  have h := Measure.infinitePi_map_piCongrLeft (μ := fun _ : SubsetIndex k => (volume : Measure I))
    (X := fun _ => I) (SubsetIndex.relabel τ).symm
  convert h using 2
  funext u i
  simp [MeasurableEquiv.piCongrLeft, Equiv.piCongrLeft_apply_eq_cast]

/-- **Symmetric codings are jointly exchangeable.** -/
theorem jointlyExchangeable_setArray {k : ℕ} {α : Type*} [MeasurableSpace α]
    {F : (Finset (Fin k) → I) → α} (hFm : Measurable F) (hF : IsSymmetric F) :
    JointlyExchangeable (subsetNoise k) fun e u => setArray F e u := by
  intro τ
  have hmeas : Measurable fun u : SubsetIndex k → I => fun e : KSet k => setArray F e u :=
    Measurable.of_eval fun e => hFm.comp (Measurable.of_eval fun a => measurable_pi_apply _)
  have hrel : Measurable fun u : SubsetIndex k → I => u ∘ SubsetIndex.relabel τ :=
    Measurable.of_eval fun _ => measurable_pi_apply _
  calc (subsetNoise k).map (fun u e => setArray F (e.relabel τ) u)
      = (subsetNoise k).map ((fun u e => setArray F e u) ∘ fun u => u ∘ SubsetIndex.relabel τ) := by
        congr 1; funext u e; exact setArray_relabel hF τ e u
    _ = _ := by rw [← Measure.map_map hmeas hrel, map_comp_relabel_subsetNoise]

/-! ## The representation theorem -/

/-- **The Hoover–Kallenberg representation in arity `k`.** Every jointly exchangeable probability
law on arrays of arity `k` with values in a standard Borel space is the law of a symmetric
measurable coding under independent uniform subset noise. -/
theorem exists_setArray {k : ℕ} {α : Type*} [MeasurableSpace α] [StandardBorelSpace α]
    {ρ : Measure (KSet k → α)} [IsProbabilityMeasure ρ]
    (hρ : JointlyExchangeable ρ fun e x => x e) :
    ∃ F : (Finset (Fin k) → I) → α, Measurable F ∧ IsSymmetric F ∧
      (subsetNoise k).map (fun u e => setArray F e u) = ρ := by
  sorry

/-! ## Arity three -/

/-- The noise of a triple in explicit form: the global variable, the variables of the three
vertices, the variables of the three pairs (the pair opposite position `m` in slot `m`), and the
variable of the triple. -/
def tripleView (v : Finset (Fin 3) → I) : I × (Fin 3 → I) × (Fin 3 → I) × I :=
  (v ∅, fun m => v {m}, fun m => v (Finset.univ.erase m), v Finset.univ)

/-- An arity-three coding is symmetric when one permutation of the three positions, applied to the
vertex slots and to the opposite-pair slots alike, does not change its value. -/
def IsTripleSymmetric {α : Type*} (F : I × (Fin 3 → I) × (Fin 3 → I) × I → α) : Prop :=
  ∀ (π : Equiv.Perm (Fin 3)) g x y h, F (g, x ∘ π, y ∘ π, h) = F (g, x, y, h)

/-- The arity-three coding `X {a, b, c} = F (U, (U_a, U_b, U_c), (U_bc, U_ac, U_ab), U_abc)`,
for `a < b < c`. -/
def tripleArray {α : Type*} (F : I × (Fin 3 → I) × (Fin 3 → I) × I → α) (e : KSet 3)
    (u : SubsetIndex 3 → I) : α :=
  setArray (F ∘ tripleView) e u

/-- A symmetric arity-three coding is a symmetric coding. -/
theorem IsTripleSymmetric.isSymmetric {α : Type*} {F : I × (Fin 3 → I) × (Fin 3 → I) × I → α}
    (hF : IsTripleSymmetric F) : IsSymmetric (F ∘ tripleView) := by
  intro π v
  simp only [Function.comp_apply, tripleView, Finset.map_empty, Finset.map_singleton,
    Equiv.coe_toEmbedding, Finset.map_univ_equiv]
  have herase (m : Fin 3) : (Finset.univ.erase m).map π.toEmbedding = Finset.univ.erase (π m) := by
    rw [Finset.map_erase, Finset.map_univ_equiv]; rfl
  simp only [herase]
  exact hF π (v ∅) (fun m => v {m}) (fun m => v (Finset.univ.erase m)) (v Finset.univ)

/-- The inverse of `tripleView`: a subset of the three positions is empty, a singleton, the
complement of a singleton, or everything. -/
def ofTriple (t : I × (Fin 3 → I) × (Fin 3 → I) × I) (a : Finset (Fin 3)) : I :=
  if a = ∅ then t.1
  else if h : a.card = 1 then t.2.1 (a.min' (Finset.card_pos.1 (by omega)))
  else if h' : a.card = 2 then t.2.2.1 ((Finset.univ \ a).min' (by
      rw [← Finset.card_pos, Finset.card_sdiff_of_subset (Finset.subset_univ a)]; simp [h']))
  else t.2.2.2

/-- The explicit noise reads the global variable at the empty set. -/
@[simp] theorem ofTriple_empty (t : I × (Fin 3 → I) × (Fin 3 → I) × I) : ofTriple t ∅ = t.1 := by
  simp [ofTriple]

/-- The explicit noise reads the variable of vertex `m` at `{m}`. -/
@[simp] theorem ofTriple_singleton (t : I × (Fin 3 → I) × (Fin 3 → I) × I) (m : Fin 3) :
    ofTriple t {m} = t.2.1 m := by
  simp [ofTriple]

/-- The explicit noise reads the variable of the pair opposite `m` at the complement of `{m}`. -/
@[simp] theorem ofTriple_erase (t : I × (Fin 3 → I) × (Fin 3 → I) × I) (m : Fin 3) :
    ofTriple t (Finset.univ.erase m) = t.2.2.1 m := by
  have h2 : (Finset.univ.erase m).card = 2 := by simp
  have hne : Finset.univ.erase m ≠ ∅ := by
    intro h; rw [h] at h2; simp at h2
  have hc : Finset.univ \ Finset.univ.erase m = {m} := by ext; simp
  simp [ofTriple, hne, h2, hc]

/-- The explicit noise reads the triple variable at the whole triple. -/
@[simp] theorem ofTriple_univ (t : I × (Fin 3 → I) × (Fin 3 → I) × I) :
    ofTriple t Finset.univ = t.2.2.2 := by
  simp [ofTriple]

/-- The explicit view of the explicit noise is the original tuple. -/
theorem tripleView_ofTriple (t : I × (Fin 3 → I) × (Fin 3 → I) × I) : tripleView (ofTriple t) = t :=
  by simp [tripleView]

/-- The explicit noise of the explicit view is the original noise. -/
theorem ofTriple_tripleView (v : Finset (Fin 3) → I) : ofTriple (tripleView v) = v := by
  funext a
  fin_cases a <;> simp [tripleView, ofTriple] <;> rfl

/-- The explicit view of the noise of a triple is measurable. -/
theorem measurable_tripleView : Measurable tripleView :=
  (measurable_pi_apply _).prodMk ((Measurable.of_eval fun _ => measurable_pi_apply _).prodMk
    ((Measurable.of_eval fun _ => measurable_pi_apply _).prodMk (measurable_pi_apply _)))

/-- The noise of a triple built from its explicit view is measurable. -/
theorem measurable_ofTriple : Measurable ofTriple := by
  refine Measurable.of_eval fun a => ?_
  unfold ofTriple
  split_ifs
  · exact measurable_fst
  · exact (measurable_pi_apply _).comp (measurable_fst.comp measurable_snd)
  · exact (measurable_pi_apply _).comp (measurable_fst.comp (measurable_snd.comp measurable_snd))
  · exact measurable_snd.comp (measurable_snd.comp measurable_snd)

/-- The noise of a triple and its explicit form are measurably equivalent. -/
def tripleViewEquiv : (Finset (Fin 3) → I) ≃ᵐ I × (Fin 3 → I) × (Fin 3 → I) × I where
  toFun := tripleView
  invFun := ofTriple
  left_inv := ofTriple_tripleView
  right_inv := tripleView_ofTriple
  measurable_toFun := measurable_tripleView
  measurable_invFun := measurable_ofTriple

/-- A symmetric coding of arity three is a symmetric arity-three coding read through
`tripleView`. -/
theorem IsSymmetric.isTripleSymmetric {α : Type*} {F : (Finset (Fin 3) → I) → α}
    (hF : IsSymmetric F) : IsTripleSymmetric (F ∘ ofTriple) := by
  intro π g x y h
  have hw : ofTriple (g, x ∘ π, y ∘ π, h) =
      fun a => ofTriple (g, x, y, h) (a.map π.toEmbedding) := by
    rw [← ofTriple_tripleView (fun a => ofTriple (g, x, y, h) (a.map π.toEmbedding))]
    congr 1
    have herase (m : Fin 3) :
        (Finset.univ.erase m).map π.toEmbedding = Finset.univ.erase (π m) := by
      rw [Finset.map_erase, Finset.map_univ_equiv]; rfl
    simp [tripleView, herase, Function.comp_def]
  simp only [Function.comp_apply, hw]
  exact hF π _

/-- **The Hoover–Kallenberg representation in arity three**, derived from the general arity. -/
theorem exists_tripleArray {α : Type*} [MeasurableSpace α] [StandardBorelSpace α]
    {ρ : Measure (KSet 3 → α)} [IsProbabilityMeasure ρ]
    (hρ : JointlyExchangeable ρ fun e x => x e) :
    ∃ F : I × (Fin 3 → I) × (Fin 3 → I) × I → α, Measurable F ∧ IsTripleSymmetric F ∧
      (subsetNoise 3).map (fun u e => tripleArray F e u) = ρ := by
  obtain ⟨F, hFm, hF, hlaw⟩ := exists_setArray hρ
  refine ⟨F ∘ ofTriple, hFm.comp measurable_ofTriple, hF.isTripleSymmetric, ?_⟩
  have : (F ∘ ofTriple) ∘ tripleView = F := by
    funext v; simp [ofTriple_tripleView]
  simpa only [tripleArray, this] using hlaw

/-! ## Graded arrays and rank reduction (Austin, §3.3) -/

/-- Two applications of a function on a subtype agree when the underlying points agree. -/
theorem apply_subtype_mk {γ Z : Type*} {p : γ → Prop} (f : Subtype p → Z) {a b : γ} (ha : p a)
    (hb : p b) (h : a = b) : f ⟨a, ha⟩ = f ⟨b, hb⟩ := by
  subst h; rfl

/-- A graded array of rank `n`: for each level `i ≤ n`, an array of arity `i` with values in
`α i`. Level `0` is a single global value. -/
abbrev GradedArray (n : ℕ) (α : Fin (n + 1) → Type*) := (i : Fin (n + 1)) → KSet i → α i

/-- Relabelling the vertices of a graded array, at every level at once. -/
def GradedArray.relabel {n : ℕ} {α : Fin (n + 1) → Type*} (τ : Equiv.Perm ℕ)
    (x : GradedArray n α) : GradedArray n α :=
  fun i e => x i (e.relabel τ)

/-- Joint exchangeability of a graded law. -/
def GradedExchangeable {n : ℕ} {α : Fin (n + 1) → Type*} [∀ i, MeasurableSpace (α i)]
    (ρ : Measure (GradedArray n α)) : Prop :=
  ∀ τ : Equiv.Perm ℕ, ρ.map (GradedArray.relabel τ) = ρ

/-- A layered array of rank `n + 1`: a graded array of rank `n` below a top level of arity
`n + 1` with values in `β`. Splitting off the top level keeps its value space literally `β`, so
that the top colours can be sampled by `unitIntervalCoding β`. -/
abbrev Layered (n : ℕ) (α : Fin (n + 1) → Type*) (β : Type*) :=
  GradedArray n α × (KSet (n + 1) → β)

/-- Relabelling the vertices of a layered array. -/
def Layered.relabel {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} (τ : Equiv.Perm ℕ)
    (x : Layered n α β) : Layered n α β :=
  (x.1.relabel τ, fun e => x.2 (e.relabel τ))

/-- Joint exchangeability of a layered law. -/
def LayeredExchangeable {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*}
    [∀ i, MeasurableSpace (α i)] [MeasurableSpace β] (ρ : Measure (Layered n α β)) : Prop :=
  ∀ τ : Equiv.Perm ℕ, ρ.map (Layered.relabel τ) = ρ

/-- The even vertices, Austin's `S₁`. -/
def evenEmb : ℕ ↪ ℕ := ⟨fun m => 2 * m, fun a b h => by simpa using h⟩
/-- The odd vertices, Austin's reservoir `S₂`. -/
def oddEmb : ℕ ↪ ℕ := ⟨fun m => 2 * m + 1, fun a b h => by simpa using h⟩

/-- Sets of even vertices and sets of reservoir vertices are disjoint. -/
theorem disjoint_even_odd (a b : Finset ℕ) : Disjoint (a.map evenEmb) (b.map oddEmb) := by
  rw [Finset.disjoint_left]
  intro x hx hy
  obtain ⟨p, -, rfl⟩ := Finset.mem_map.1 hx
  obtain ⟨q, -, hq⟩ := Finset.mem_map.1 hy
  have h : 2 * q + 1 = 2 * p := hq
  omega

/-- The `i`-set on the even vertices with the given labels. -/
def KSet.even {i : ℕ} (a : KSet i) : KSet i := ⟨a.1.map evenEmb, by rw [Finset.card_map, a.2]⟩

/-- The union of an `i`-set on the even vertices and an `m`-set in the odd reservoir. -/
def KSet.join {i m j : ℕ} (a : KSet i) (c : KSet m) (h : i + m = j) : KSet j :=
  ⟨a.1.map evenEmb ∪ c.1.map oddEmb, by
    rw [Finset.card_union_of_disjoint (disjoint_even_odd _ _), Finset.card_map, Finset.card_map,
      a.2, c.2, h]⟩

/-- The enriched palette at level `i` (Austin, p. 106, extended to every grade). For an even
`i`-set `a` it records the colour of every `a ∪ c` with `c` in the odd reservoir: at each lower
grade `j ≥ i`, through the `(j - i)`-sets `c`, and at the top grade, through the `(n + 1 - i)`-sets
`c`. The case `c = ∅` is the original colour of `a`. -/
abbrev Enriched {n : ℕ} (α : Fin (n + 1) → Type*) (β : Type*) (i : Fin (n + 1)) : Type _ :=
  ((j : {j : Fin (n + 1) // i ≤ j}) → KSet (j.1 - i) → α j.1) × (KSet (n + 1 - i) → β)

/-- The original colour inside an enriched one: Austin's `κᵢ`. -/
def Enriched.orig {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} {i : Fin (n + 1)}
    (y : Enriched α β i) : α i :=
  y.1 ⟨i, le_rfl⟩ ⟨∅, by simp⟩

/-- The enrichment of a layered array: a graded array on the even vertices in which each set
carries the colours of all its unions with reservoir sets, at every grade up to the top. -/
def enrich {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} (x : Layered n α β) :
    GradedArray n (Enriched α β) :=
  fun i a =>
    (fun j c => x.1 j.1 (a.join c (by have := Fin.le_iff_val_le_val.1 j.2; omega)),
      fun c => x.2 (a.join c (by have := i.2; omega)))

/-- The top-level colours of a layered array on the even vertices. -/
def topEven {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} (x : Layered n α β)
    (e : KSet (n + 1)) : β :=
  x.2 e.even

/-- A layered array read on the even vertices. -/
def evenRestrict {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} (x : Layered n α β) :
    Layered n α β :=
  (fun i a => x.1 i a.even, fun e => x.2 e.even)

/-- The lower-level data of an `(n + 1)`-set, read through its increasing enumeration: at each
level `i ≤ n`, the value at the image of each `i`-subset of the positions. -/
abbrev LocalView (n : ℕ) (Z : Fin (n + 1) → Type*) :=
  (i : Fin (n + 1)) → {b : Finset (Fin (n + 1)) // b.card = i} → Z i

/-- The local view of an `(n + 1)`-set in a graded array of rank `n`. -/
def view {n : ℕ} {Z : Fin (n + 1) → Type*} (e : KSet (n + 1)) (x : GradedArray n Z) :
    LocalView n Z :=
  fun i b => x i ⟨b.1.map e.enum, by rw [Finset.card_map, b.2]⟩

/-- Permuting the positions of a local view. -/
def LocalView.perm {n : ℕ} {Z : Fin (n + 1) → Type*} (π : Equiv.Perm (Fin (n + 1)))
    (v : LocalView n Z) : LocalView n Z :=
  fun i b => v i ⟨b.1.map π.toEmbedding, by rw [Finset.card_map, b.2]⟩

/-- A kernel on local views is symmetric when permuting the positions does not change it. -/
def IsSymmetricKernel {n : ℕ} {Z : Fin (n + 1) → Type*} {β : Type*} [MeasurableSpace β]
    (P : LocalView n Z → ProbabilityMeasure β) : Prop :=
  ∀ (π : Equiv.Perm (Fin (n + 1))) v, P (v.perm π) = P v

/-- Sampling a symmetric kernel with Tau Ceti's coding map gives a pointwise symmetric
function. A sanity check that `sampleTop` and `IsSymmetricKernel` fit together: it holds by
rewriting with the symmetry. -/
theorem unitIntervalCoding_perm {n : ℕ} {Z : Fin (n + 1) → Type*} {β : Type*}
    [MeasurableSpace β] [StandardBorelSpace β] [Nonempty β]
    {P : LocalView n Z → ProbabilityMeasure β} (hP : IsSymmetricKernel P)
    (π : Equiv.Perm (Fin (n + 1))) (v : LocalView n Z) (t : I) :
    TauCeti.Probability.unitIntervalCoding β (P (v.perm π)) t =
      TauCeti.Probability.unitIntervalCoding β (P v) t := by
  rw [hP]

/-- The top level sampled from a kernel on local views, one uniform variable per top-level
set. -/
def sampleTop {n : ℕ} {Z : Fin (n + 1) → Type*} {β : Type*} [MeasurableSpace β]
    [StandardBorelSpace β] [Nonempty β] (P : LocalView n Z → ProbabilityMeasure β)
    (y : GradedArray n Z) (t : KSet (n + 1) → I) : KSet (n + 1) → β :=
  fun e => TauCeti.Probability.unitIntervalCoding β (P (view e y)) (t e)

/-- Assemble a layered array from an enriched graded array, keeping only the original colours,
and a top level. -/
def assemble {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} (y : GradedArray n (Enriched α β))
    (top : KSet (n + 1) → β) : Layered n α β :=
  (fun i a => (y i a).orig, top)

/-- The original colours of the enrichment, with the top colours on the even vertices, are the
array read on the even vertices. -/
theorem assemble_enrich {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} (x : Layered n α β) :
    assemble (enrich x) (topEven x) = evenRestrict x := by
  refine Prod.ext (funext fun i => funext fun a => ?_) rfl
  exact apply_subtype_mk (x.1 i) _ _ (by simp)

section Measurability

variable {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} [∀ i, MeasurableSpace (α i)]
  [MeasurableSpace β]

/-- The enrichment is measurable. -/
theorem measurable_enrich : Measurable (enrich (α := α) (β := β)) := by
  refine Measurable.of_eval fun i => Measurable.of_eval fun a => ?_
  refine (Measurable.of_eval fun j => Measurable.of_eval fun c => ?_).prodMk
    (Measurable.of_eval fun c => ?_)
  · exact (measurable_pi_apply _).comp ((measurable_pi_apply _).comp measurable_fst)
  · exact (measurable_pi_apply _).comp measurable_snd

/-- The top colours on the even vertices depend measurably on the array. -/
theorem measurable_topEven : Measurable (topEven (α := α) (β := β)) :=
  Measurable.of_eval fun _ => (measurable_pi_apply _).comp measurable_snd

/-- Relabelling a layered array is measurable. -/
theorem measurable_layered_relabel (τ : Equiv.Perm ℕ) :
    Measurable (Layered.relabel (α := α) (β := β) τ) :=
  (Measurable.of_eval fun i => Measurable.of_eval fun _ =>
    (measurable_pi_apply _).comp ((measurable_pi_apply i).comp measurable_fst)).prodMk
    (Measurable.of_eval fun _ => (measurable_pi_apply _).comp measurable_snd)

/-- Assembling an enriched graded array and a top level is measurable. -/
theorem measurable_assemble :
    Measurable fun q : GradedArray n (Enriched α β) × (KSet (n + 1) → β) => assemble q.1 q.2 :=
  (Measurable.of_eval fun i => Measurable.of_eval fun a =>
    (measurable_pi_apply _).comp ((measurable_pi_apply _).comp (measurable_fst.comp
      ((measurable_pi_apply a).comp ((measurable_pi_apply i).comp measurable_fst))))).prodMk
    measurable_snd

/-- The local view of a top-level set is measurable in the graded array. -/
theorem measurable_view {Z : Fin (n + 1) → Type*} [∀ i, MeasurableSpace (Z i)]
    (e : KSet (n + 1)) : Measurable (view (Z := Z) e) :=
  Measurable.of_eval fun i => Measurable.of_eval fun _ =>
    (measurable_pi_apply _).comp (measurable_pi_apply i)

/-- Sampling the top level from a measurable kernel is jointly measurable in the graded array and
the uniforms. -/
theorem measurable_sampleTop {Z : Fin (n + 1) → Type*} [∀ i, MeasurableSpace (Z i)]
    [StandardBorelSpace β] [Nonempty β] {P : LocalView n Z → ProbabilityMeasure β}
    (hP : Measurable P) :
    Measurable fun p : GradedArray n Z × (KSet (n + 1) → I) => sampleTop P p.1 p.2 :=
  Measurable.of_eval fun e =>
    (TauCeti.Probability.measurable_uncurry_unitIntervalCoding β).comp
      ((hP.comp ((measurable_view e).comp measurable_fst)).prodMk
        ((measurable_pi_apply e).comp measurable_snd))

end Measurability

section RankReduction

variable {n : ℕ} {α : Fin (n + 1) → Type*} {β : Type*} [∀ i, MeasurableSpace (α i)]
  [MeasurableSpace β] {ρ : Measure (Layered n α β)}

/-- An exchangeable layered law is unchanged by reading the array on the even vertices: its
finite-dimensional marginals are permutation invariant. -/
theorem LayeredExchangeable.map_evenRestrict [IsProbabilityMeasure ρ]
    (hρ : LayeredExchangeable ρ) : ρ.map evenRestrict = ρ := by
  sorry

/-- The enrichment of an exchangeable layered law is exchangeable: a relabelling of the even
vertices is a relabelling of `ℕ` fixing the reservoir. -/
theorem LayeredExchangeable.map_enrich (hρ : LayeredExchangeable ρ) :
    GradedExchangeable (ρ.map enrich) := by
  sorry

/-- **Relative independence** (Austin, Proposition 3.12, p. 107): under an exchangeable layered
law, the top-level colours on the even vertices are mutually conditionally independent given the
whole enrichment. The sampling step uses the mutual form; conditional independence of each pair
of colours would not give it. -/
theorem LayeredExchangeable.iCondIndepFun_topEven [∀ i, StandardBorelSpace (α i)]
    [StandardBorelSpace β] [IsProbabilityMeasure ρ] (hρ : LayeredExchangeable ρ) :
    ProbabilityTheory.iCondIndepFun (MeasurableSpace.comap enrich inferInstance)
      measurable_enrich.comap_le (fun e x => topEven x e) ρ := by
  sorry

/-- **Locality** (from the local form of Austin's Lemma 3.11, in the proof of his
Proposition 3.13): one symmetric kernel on local views gives, for every top-level set on the even
vertices, the joint law of the enrichment and that set's colour. So each conditional law depends
only on the set's local view. -/
theorem LayeredExchangeable.exists_localKernel [∀ i, StandardBorelSpace (α i)]
    [StandardBorelSpace β] [Nonempty β] [IsProbabilityMeasure ρ] (hρ : LayeredExchangeable ρ) :
    ∃ P : LocalView n (Enriched α β) → ProbabilityMeasure β,
      Measurable P ∧ IsSymmetricKernel P ∧
      ∀ e : KSet (n + 1), ((ρ.map enrich).prod (volume : Measure I)).map
        (fun p => (p.1, TauCeti.Probability.unitIntervalCoding β (P (view e p.1)) p.2)) =
        ρ.map fun x => (enrich x, topEven x e) := by
  sorry

/-- **Rank reduction** (Austin, Proposition 3.13, p. 108), as a joint law. Sampling the top
colours independently from a symmetric kernel on local views of the enrichment gives the joint
law of the enrichment and the true top colours on the even vertices. It combines relative
independence with locality. Keeping the enrichment in the conclusion rules out kernels that
reproduce the law of the array but predict wrongly from the reservoir. -/
theorem LayeredExchangeable.exists_rankReduction [∀ i, StandardBorelSpace (α i)]
    [StandardBorelSpace β] [Nonempty β] [IsProbabilityMeasure ρ] (hρ : LayeredExchangeable ρ) :
    ∃ P : LocalView n (Enriched α β) → ProbabilityMeasure β,
      Measurable P ∧ IsSymmetricKernel P ∧
      ((ρ.map enrich).prod (Measure.infinitePi fun _ : KSet (n + 1) => (volume : Measure I))).map
        (fun p => (p.1, sampleTop P p.1 p.2)) = ρ.map fun x => (enrich x, topEven x) := by
  obtain ⟨P, hPm, hPs, hP⟩ := hρ.exists_localKernel
  refine ⟨P, hPm, hPs, ?_⟩
  have hCI := hρ.iCondIndepFun_topEven
  have hS := measurable_sampleTop (Z := Enriched α β) hPm
  have hEm := measurable_enrich (α := α) (β := β)
  refine TauCeti.MeasureTheory.Measure.ext_prod_pi_of_forall_finset_map_restrict_eq fun F => ?_
  have hR : Measurable (Prod.map (id : GradedArray n (Enriched α β) → _)
      (F.restrict (π := fun _ : KSet (n + 1) => β))) :=
    measurable_id.prodMap F.measurable_restrict
  rw [Measure.map_map hR (measurable_fst.prodMk hS),
    Measure.map_map hR (hEm.prodMk measurable_topEven)]
  -- Restrict the noise to `F`.
  have hnoise : (ρ.map enrich).prod
      (Measure.pi fun _ : F => (volume : Measure I)) =
      ((ρ.map enrich).prod (Measure.infinitePi fun _ : KSet (n + 1) => (volume : Measure I))).map
        (Prod.map id F.restrict) := by
    rw [← Measure.map_prod_map _ _ measurable_id F.measurable_restrict, Measure.map_id,
      Measure.infinitePi_map_restrict]
  have hf : ∀ i : F, Measurable (Function.uncurry fun (y : GradedArray n (Enriched α β)) (t : I) =>
      TauCeti.Probability.unitIntervalCoding β (P (view i.1 y)) t) := fun i =>
    (TauCeti.Probability.measurable_uncurry_unitIntervalCoding β).comp
      ((hPm.comp ((measurable_view i.1).comp measurable_fst)).prodMk measurable_snd)
  have hX : ∀ i : F, Measurable fun x : Layered n α β => topEven x i.1 := fun i =>
    (measurable_pi_apply i.1).comp measurable_topEven
  have hglue := ProbabilityTheory.iCondIndepFun.map_prod_pi_eq_of_map_prod_eq (μ := ρ)
    (X := fun (i : F) x => topEven x i.1) hEm
    (ProbabilityTheory.Kernel.iIndepFun.precomp Subtype.val_injective hCI) hX
    (ρ := fun _ => (volume : Measure I)) hf (fun i => hP i.1)
  rw [hnoise, Measure.map_map (measurable_fst.prodMk
    (TauCeti.Probability.measurable_pi_uncurry_prod hf))
    (measurable_id.prodMap F.measurable_restrict)] at hglue
  exact hglue

/-- **Rank reduction, sampled form**: the law is recovered by sampling the top level and keeping
the original lower colours. This is the form the iteration uses. -/
theorem LayeredExchangeable.exists_rankReduction_assemble [∀ i, StandardBorelSpace (α i)]
    [StandardBorelSpace β] [Nonempty β] [IsProbabilityMeasure ρ] (hρ : LayeredExchangeable ρ) :
    ∃ P : LocalView n (Enriched α β) → ProbabilityMeasure β,
      Measurable P ∧ IsSymmetricKernel P ∧
      ((ρ.map enrich).prod (Measure.infinitePi fun _ : KSet (n + 1) => (volume : Measure I))).map
        (fun p => assemble p.1 (sampleTop P p.1 p.2)) = ρ := by
  obtain ⟨P, hPm, hPs, h⟩ := hρ.exists_rankReduction
  refine ⟨P, hPm, hPs, ?_⟩
  have h' := congrArg (Measure.map fun q => assemble q.1 q.2) h
  rw [Measure.map_map measurable_assemble (measurable_fst.prodMk (measurable_sampleTop hPm)),
    Measure.map_map measurable_assemble (measurable_enrich.prodMk measurable_topEven)] at h'
  have hcomp : ((fun q : GradedArray n (Enriched α β) × (KSet (n + 1) → β) => assemble q.1 q.2) ∘
      fun x => (enrich x, topEven x)) = evenRestrict := funext assemble_enrich
  rw [hcomp, hρ.map_evenRestrict] at h'
  exact h'

end RankReduction

/-! ## Rank reduction in arity three -/

variable {β : Type*}

/-- The enrichment of an array of arity three: the triples in the reservoir; for an even vertex,
the triples through it and a reservoir pair; for an even pair, the triples through it and a
reservoir vertex. -/
abbrev TripleEnrichment (β : Type*) := (KSet 3 → β) × (KSet 1 → KSet 2 → β) × (KSet 2 → KSet 1 → β)

/-- What the kernel sees for one triple: the reservoir triples, the three vertex entries, and the
three pair entries, each pair filed under the position it omits. -/
abbrev TripleView (β : Type*) := (KSet 3 → β) × (Fin 3 → KSet 2 → β) × (Fin 3 → KSet 1 → β)

/-- The enrichment of an array of arity three (Austin's `Y₀`, `Y₁`, `Y₂`). -/
def enrichThree (x : KSet 3 → β) : TripleEnrichment β :=
  (fun c => x (KSet.join (⟨∅, rfl⟩ : KSet 0) c rfl), fun a c => x (a.join c rfl),
    fun a c => x (a.join c rfl))

/-- The arity-three local view of a triple `e = {a < b < c}` of even vertices. -/
def viewThree (y : TripleEnrichment β) (e : KSet 3) : TripleView β :=
  (y.1, fun m => y.2.1 ⟨{e.enum m}, by simp⟩,
    fun m => y.2.2 ⟨e.1.erase (e.enum m), by
      rw [Finset.card_erase_of_mem (by simp [KSet.enum]), e.2]⟩)

/-- **The pair entry is shared.** Two triples through the same pair read literally the same
entry of the enrichment at that pair. A sanity check on the filing of `viewThree`: it holds by
congruence. -/
theorem viewThree_pair_eq (y : TripleEnrichment β) {e e' : KSet 3} {m m' : Fin 3}
    (h : e.1.erase (e.enum m) = e'.1.erase (e'.enum m')) :
    (viewThree y e).2.2 m = (viewThree y e').2.2 m' :=
  apply_subtype_mk y.2.2 _ _ h

/-- An array of arity three as a layered array with trivial lower levels. -/
def embedThree (x : KSet 3 → β) : Layered 2 (fun _ => Unit) β := (fun _ _ => (), x)

/-- The general enrichment, with trivial lower colours, read as the arity-three one. -/
def toThree (y : GradedArray 2 (Enriched (fun _ : Fin 3 => Unit) β)) : TripleEnrichment β :=
  ((y 0 ⟨∅, rfl⟩).2, fun a => (y 1 a).2, fun a => (y 2 a).2)

/-- The general enrichment of an array with trivial lower levels is the arity-three enrichment. A
sanity check on `toThree`: it holds by `rfl`. -/
theorem toThree_enrich_embedThree (x : KSet 3 → β) :
    toThree (enrich (embedThree x)) = enrichThree x :=
  rfl

/-- A general local view, with trivial lower colours, read as an arity-three one. -/
def localToThree (w : LocalView 2 (Enriched (fun _ : Fin 3 => Unit) β)) : TripleView β :=
  ((w 0 ⟨∅, rfl⟩).2, fun m => (w 1 ⟨{m}, rfl⟩).2,
    fun m => (w 2 ⟨Finset.univ.erase m, by
      rw [Finset.card_erase_of_mem (Finset.mem_univ m), Finset.card_univ, Fintype.card_fin]
      rfl⟩).2)

/-- The top part of the inverse of `localToThree`. -/
def localTop (v : TripleView β) :
    (i : Fin 3) → {b : Finset (Fin 3) // b.card = i} → KSet (2 + 1 - i) → β
  | ⟨0, _⟩, _ => v.1
  | ⟨1, _⟩, b => v.2.1 (b.1.min' (Finset.card_pos.1 (by simp [b.2])))
  | ⟨2, _⟩, b => v.2.2 (b.1ᶜ.min' (Finset.card_pos.1 (by simp [Finset.card_compl, b.2])))
  | ⟨k + 3, h⟩, _ => absurd h (by omega)

/-- The inverse of `localToThree`. -/
def localFromThree (v : TripleView β) : LocalView 2 (Enriched (fun _ : Fin 3 => Unit) β) :=
  fun i b => (fun _ _ => (), localTop v i b)

/-- **Acceptance check.** The arity-three view of the arity-three enrichment is the general view
of the general enrichment. -/
theorem localToThree_view (e : KSet 3) (y : GradedArray 2 (Enriched (fun _ : Fin 3 => Unit) β)) :
    localToThree (view e y) = viewThree (toThree y) e := by
  refine Prod.ext ?_ (Prod.ext (funext fun m => ?_) (funext fun m => ?_))
  · exact apply_subtype_mk (fun b => (y 0 b).2) _ _ (Finset.map_empty _)
  · exact apply_subtype_mk (fun b => (y 1 b).2) _ _ (Finset.map_singleton _ _)
  · refine apply_subtype_mk (fun b => (y 2 b).2) _ _ ?_
    rw [Finset.map_erase]
    congr 1
    apply Finset.coe_injective
    simp [KSet.enum]

/-- Permuting the positions of a general local view permutes the vertex and pair slots of the
arity-three view. -/
theorem localToThree_perm (π : Equiv.Perm (Fin 3))
    (w : LocalView 2 (Enriched (fun _ : Fin 3 => Unit) β)) :
    localToThree (w.perm π) =
      ((localToThree w).1, (localToThree w).2.1 ∘ π, (localToThree w).2.2 ∘ π) := by
  refine Prod.ext ?_ (Prod.ext (funext fun m => ?_) (funext fun m => ?_))
  · exact apply_subtype_mk (fun b => (w 0 b).2) _ _ (Finset.map_empty _)
  · exact apply_subtype_mk (fun b => (w 1 b).2) _ _ (Finset.map_singleton _ _)
  · exact apply_subtype_mk (fun b => (w 2 b).2) _ _
      (by rw [Finset.map_erase, Finset.map_univ_equiv]; rfl)

/-- Reading a general local view as an arity-three one and back recovers it. -/
theorem localFromThree_localToThree (w : LocalView 2 (Enriched (fun _ : Fin 3 => Unit) β)) :
    localFromThree (localToThree w) = w := by
  funext i b
  refine Prod.ext (funext fun _ => funext fun _ => rfl) ?_
  obtain ⟨b, hb⟩ := b
  match i, b, hb with
  | ⟨0, _⟩, b, hb => exact apply_subtype_mk (fun b => (w 0 b).2) _ _ (Finset.card_eq_zero.1 hb).symm
  | ⟨1, _⟩, b, hb =>
    obtain ⟨a, rfl⟩ := Finset.card_eq_one.1 hb
    exact apply_subtype_mk (fun b => (w 1 b).2) _ _ (by simp)
  | ⟨2, _⟩, b, hb =>
    have hc : bᶜ.card = 1 := by rw [Finset.card_compl, hb]; rfl
    obtain ⟨a, ha⟩ := Finset.card_eq_one.1 hc
    have hb' : b = Finset.univ.erase a := by rw [← Finset.compl_singleton, ← ha, compl_compl]
    exact apply_subtype_mk (fun b => (w 2 b).2) _ _
      (by simp only [hb', ← Finset.compl_singleton, compl_compl, Finset.min'_singleton])
  | ⟨k + 3, h⟩, _, _ => exact absurd h (by omega)

/-- Reading an arity-three view as a general one and back recovers it. -/
theorem localToThree_localFromThree (v : TripleView β) : localToThree (localFromThree v) = v := by
  obtain ⟨g, x, y⟩ := v
  refine Prod.ext rfl (Prod.ext (funext fun m => ?_) (funext fun m => ?_))
  · show x (({m} : Finset (Fin 3)).min' _) = x m
    simp
  · show y ((Finset.univ.erase m)ᶜ.min' _) = y m
    simp [← Finset.compl_singleton]

variable [MeasurableSpace β]

/-- The arity-three reading of a general local view is measurable. -/
theorem measurable_localToThree :
    Measurable (localToThree (β := β)) :=
  (measurable_snd.comp ((measurable_pi_apply _).comp (measurable_pi_apply 0))).prodMk
    ((Measurable.of_eval fun _ =>
        measurable_snd.comp ((measurable_pi_apply _).comp (measurable_pi_apply 1))).prodMk
      (Measurable.of_eval fun _ =>
        measurable_snd.comp ((measurable_pi_apply _).comp (measurable_pi_apply 2))))

/-- The general reading of an arity-three view is measurable. -/
theorem measurable_localFromThree :
    Measurable (localFromThree (β := β)) := by
  refine Measurable.of_eval fun i => Measurable.of_eval fun b => measurable_const.prodMk ?_
  match i, b with
  | ⟨0, _⟩, _ => exact measurable_fst
  | ⟨1, _⟩, _ => exact (measurable_pi_apply _).comp (measurable_fst.comp measurable_snd)
  | ⟨2, _⟩, _ => exact (measurable_pi_apply _).comp (measurable_snd.comp measurable_snd)
  | ⟨k + 3, h⟩, _ => exact absurd h (by omega)

/-- Local views with trivial lower colours are measurably the explicit arity-three views. -/
def localViewThreeEquiv :
    LocalView 2 (Enriched (fun _ : Fin 3 => Unit) β) ≃ᵐ TripleView β where
  toFun := localToThree
  invFun := localFromThree
  left_inv := localFromThree_localToThree
  right_inv := localToThree_localFromThree
  measurable_toFun := measurable_localToThree
  measurable_invFun := measurable_localFromThree

/-- The arity-three reading of a general enrichment is measurable. -/
theorem measurable_toThree : Measurable (toThree (β := β)) :=
  (measurable_snd.comp ((measurable_pi_apply _).comp (measurable_pi_apply 0))).prodMk
    ((Measurable.of_eval fun a =>
        measurable_snd.comp ((measurable_pi_apply a).comp (measurable_pi_apply 1))).prodMk
      (Measurable.of_eval fun a =>
        measurable_snd.comp ((measurable_pi_apply a).comp (measurable_pi_apply 2))))

/-- The embedding of arrays of arity three as layered arrays is measurable. -/
theorem measurable_embedThree : Measurable (embedThree (β := β)) :=
  measurable_const.prodMk measurable_id

/-- The arity-three local view of a triple is measurable in the enrichment. -/
theorem measurable_viewThree (e : KSet 3) :
    Measurable fun y : TripleEnrichment β => viewThree y e :=
  measurable_fst.prodMk ((Measurable.of_eval fun _ =>
      (measurable_pi_apply _).comp (measurable_fst.comp measurable_snd)).prodMk
    (Measurable.of_eval fun _ => (measurable_pi_apply _).comp (measurable_snd.comp measurable_snd)))

/-- An exchangeable law of arity three is exchangeable as a layered law with trivial lower
levels. -/
theorem layeredExchangeable_embedThree {ρ : Measure (KSet 3 → β)}
    (hρ : JointlyExchangeable ρ fun e x => x e) : LayeredExchangeable (ρ.map embedThree) := by
  intro τ
  have hrel : Measurable fun (x : KSet 3 → β) (e : KSet 3) => x (e.relabel τ) :=
    Measurable.of_eval fun _ => measurable_pi_apply _
  rw [Measure.map_map (measurable_layered_relabel τ) measurable_embedThree]
  have hcomm : Layered.relabel τ ∘ embedThree (β := β) =
      embedThree ∘ fun x e => x (e.relabel τ) := rfl
  rw [hcomm, ← Measure.map_map measurable_embedThree hrel, (hρ τ).trans Measure.map_id']

/-- **Rank reduction in arity three**, derived from the general theorem. For an exchangeable
array of arity three, a kernel symmetric under one permutation of the vertex and pair slots gives
the joint law of the enrichment and the triples on the even vertices. The pair slot of a triple
is the entry of the enrichment at that pair, shared by every triple through it
(`viewThree_pair_eq`). -/
theorem exists_rankReduction_three [StandardBorelSpace β] [Nonempty β]
    {ρ : Measure (KSet 3 → β)} [IsProbabilityMeasure ρ]
    (hρ : JointlyExchangeable ρ fun e x => x e) :
    ∃ P : TripleView β → ProbabilityMeasure β,
      Measurable P ∧
      (∀ (π : Equiv.Perm (Fin 3)) g x y, P (g, x ∘ π, y ∘ π) = P (g, x, y)) ∧
      ((ρ.map enrichThree).prod (Measure.infinitePi fun _ : KSet 3 => (volume : Measure I))).map
        (fun p => (p.1, fun e =>
          TauCeti.Probability.unitIntervalCoding β (P (viewThree p.1 e)) (p.2 e))) =
        ρ.map fun x => (enrichThree x, fun e => x e.even) := by
  have hG := layeredExchangeable_embedThree hρ
  obtain ⟨P, hPm, hPs, h⟩ := hG.exists_rankReduction
  refine ⟨P ∘ localFromThree, hPm.comp measurable_localFromThree, fun π g x y => ?_, ?_⟩
  · have hw : localFromThree (g, x ∘ π, y ∘ π) = (localFromThree (g, x, y)).perm π := by
      have := localToThree_perm π (localFromThree (g, x, y))
      rw [localToThree_localFromThree] at this
      rw [← this, localFromThree_localToThree]
    simp only [Function.comp_apply, hw]
    exact hPs _ _
  · set ν := Measure.infinitePi fun _ : KSet 3 => (volume : Measure I)
    have hEm := measurable_enrich (α := fun _ : Fin 3 => Unit) (β := β)
    have hT := measurable_toThree (β := β)
    have h3 : ρ.map enrichThree = ((ρ.map embedThree).map enrich).map toThree := by
      rw [Measure.map_map hEm measurable_embedThree,
        Measure.map_map hT (hEm.comp measurable_embedThree)]
      rfl
    have hprod : (ρ.map enrichThree).prod ν =
        (((ρ.map embedThree).map enrich).prod ν).map (Prod.map toThree id) := by
      rw [h3, ← Measure.map_prod_map _ _ hT measurable_id, Measure.map_id]
    have hF3 : Measurable fun p : TripleEnrichment β × (KSet 3 → I) => (p.1, fun e =>
        TauCeti.Probability.unitIntervalCoding β ((P ∘ localFromThree) (viewThree p.1 e))
          (p.2 e)) :=
      measurable_fst.prodMk (Measurable.of_eval fun e =>
        (TauCeti.Probability.measurable_uncurry_unitIntervalCoding β).comp
          (((hPm.comp measurable_localFromThree).comp
            ((measurable_viewThree e).comp measurable_fst)).prodMk
            ((measurable_pi_apply e).comp measurable_snd)))
    have hF : (fun p : TripleEnrichment β × (KSet 3 → I) => (p.1, fun e =>
        TauCeti.Probability.unitIntervalCoding β ((P ∘ localFromThree) (viewThree p.1 e))
          (p.2 e))) ∘ Prod.map toThree id =
        Prod.map toThree id ∘ fun p => (p.1, sampleTop P p.1 p.2) := by
      funext p
      refine Prod.ext rfl (funext fun e => ?_)
      show TauCeti.Probability.unitIntervalCoding β (P (localFromThree (viewThree (toThree p.1) e)))
        (p.2 e) = TauCeti.Probability.unitIntervalCoding β (P (view e p.1)) (p.2 e)
      rw [← localToThree_view, localFromThree_localToThree]
    calc _ = ((((ρ.map embedThree).map enrich).prod ν).map (Prod.map toThree id)).map _ := by
          rw [hprod]
      _ = (((ρ.map embedThree).map enrich).prod ν).map (Prod.map toThree id ∘
            fun p => (p.1, sampleTop P p.1 p.2)) := by
          rw [Measure.map_map hF3 (hT.prodMap measurable_id), hF]
      _ = ((((ρ.map embedThree).map enrich).prod ν).map
            fun p => (p.1, sampleTop P p.1 p.2)).map (Prod.map toThree id) :=
          (Measure.map_map (hT.prodMap measurable_id)
            (measurable_fst.prodMk (measurable_sampleTop hPm))).symm
      _ = ((ρ.map embedThree).map fun x => (enrich x, topEven x)).map (Prod.map toThree id) :=
          congrArg (Measure.map (Prod.map toThree id)) h
      _ = _ := by
          rw [Measure.map_map (hT.prodMap measurable_id) (hEm.prodMk measurable_topEven),
            Measure.map_map ((hT.prodMap measurable_id).comp (hEm.prodMk measurable_topEven))
              measurable_embedThree]
          rfl

/-! ## Dissociation, ergodicity and extremality -/

/-- Read a `k`-set along an embedding of `ℕ`. -/
def KSet.map {k : ℕ} (f : ℕ ↪ ℕ) (e : KSet k) : KSet k :=
  ⟨e.1.map f, by rw [Finset.card_map, e.2]⟩

/-- **Dissociation** of a law on arrays of arity `k`: the arrays read along two embeddings with
disjoint ranges are independent. This is Tau Ceti's `JointlyDissociated` with sets in place of
pairs. -/
def IsDissociated {k : ℕ} {α : Type*} [MeasurableSpace α] (ρ : Measure (KSet k → α)) : Prop :=
  ∀ f f' : ℕ ↪ ℕ, Disjoint (Set.range f) (Set.range f') →
    ProbabilityTheory.IndepFun (fun x (e : KSet k) => x (e.map f))
      (fun x (e : KSet k) => x (e.map f')) ρ

/-- Finitely supported permutations act on arrays of arity `k` by relabelling, through the
inverse permutation, as Tau Ceti's action on arrays on `ℕ × ℕ` does. -/
instance instSMulFinitaryPermKSet {k : ℕ} {α : Type*} :
    SMul TauCeti.FinitaryPerm (KSet k → α) :=
  ⟨fun g x e => x (e.relabel (TauCeti.FinitaryPerm.toPerm g)⁻¹)⟩

/-- The exchangeable probability laws on arrays of arity `k`. -/
def exchangeableLaws (k : ℕ) (α : Type*) [MeasurableSpace α] : Set (Measure (KSet k → α)) :=
  {ν | JointlyExchangeable ν (fun e x => x e) ∧ IsProbabilityMeasure ν}

/-- **Dissociated, ergodic and extreme agree** for an exchangeable law of arity `k`: it is
dissociated, if and only if it is ergodic for relabelling by finitely supported permutations, if
and only if it is an extreme point of the exchangeable probability laws. -/
theorem tfae_isDissociated {k : ℕ} {α : Type*} [MeasurableSpace α] [StandardBorelSpace α]
    {ρ : Measure (KSet k → α)} [IsProbabilityMeasure ρ]
    (hρ : JointlyExchangeable ρ fun e x => x e) :
    [IsDissociated ρ, ErgodicSMul TauCeti.FinitaryPerm (KSet k → α) ρ,
      ρ ∈ Set.extremePoints ENNReal (exchangeableLaws k α)].TFAE := by
  sorry

/-! ## Hypergraphons -/

/-- The nonempty proper subsets of the `k` positions, the faces a hypergraphon reads. -/
abbrev ProperFace (k : ℕ) := {a : Finset (Fin k) // 0 < a.card ∧ a.card < k}

/-- Permute the positions of a proper face. -/
def ProperFace.perm {k : ℕ} (π : Equiv.Perm (Fin k)) (a : ProperFace k) : ProperFace k :=
  ⟨a.1.map π.toEmbedding, by simpa [Finset.card_map] using a.2⟩

/-- A hypergraphon `W` of arity `k` is symmetric when permuting the positions of the faces does
not change its value. -/
def IsSymmetricHypergraphon {k : ℕ} (W : (ProperFace k → I) → I) : Prop :=
  ∀ (π : Equiv.Perm (Fin k)) v, W (v ∘ ProperFace.perm π) = W v

/-- The hypergraph sampled from a family of hypergraphons `W (t, ·)`: the `k`-set `e` is an edge
when its own uniform falls strictly below `W` at the global uniform and the uniforms of the proper
faces of `e`. -/
def sampleArray {k : ℕ} (W : I × (ProperFace k → I) → I) (e : KSet k) (u : SubsetIndex k → I) :
    Bool :=
  decide (localNoise e u Finset.univ < W (localNoise e u ∅, fun a => localNoise e u a.1))

/-- **Hypergraphon samples are exchangeable.** The sample of a measurable family of symmetric
hypergraphons is the array of a symmetric coding, so the easy direction applies. -/
theorem jointlyExchangeable_sampleArray {k : ℕ} {W : I × (ProperFace k → I) → I}
    (hW : Measurable W) (hWs : ∀ t, IsSymmetricHypergraphon fun v => W (t, v)) :
    JointlyExchangeable (subsetNoise k) fun e u => sampleArray W e u := by
  have hWm : Measurable fun v : Finset (Fin k) → I => W (v ∅, fun a : ProperFace k => v a.1) :=
    hW.comp ((measurable_pi_apply _).prodMk (Measurable.of_eval fun _ => measurable_pi_apply _))
  have hGm : Measurable fun v : Finset (Fin k) → I =>
      decide (v Finset.univ < W (v ∅, fun a : ProperFace k => v a.1)) := by
    refine measurable_to_countable' fun b => ?_
    cases b
    · simpa [Set.preimage, not_lt] using
        measurableSet_setOfPred.mp (measurableSet_le hWm (measurable_pi_apply Finset.univ))
    · simpa [Set.preimage] using
        measurableSet_setOfPred.mp (measurableSet_lt (measurable_pi_apply Finset.univ) hWm)
  have hGs : IsSymmetric fun v : Finset (Fin k) → I =>
      decide (v Finset.univ < W (v ∅, fun a : ProperFace k => v a.1)) := by
    intro π v
    have h : W (v ∅, (fun a : ProperFace k => v a.1) ∘ ProperFace.perm π) =
        W (v ∅, fun a => v a.1) := hWs (v ∅) π _
    simp only [Finset.map_empty, Finset.univ_map_equiv_to_embedding]
    rw [show (fun a : ProperFace k => v (a.1.map π.toEmbedding)) =
      (fun a : ProperFace k => v a.1) ∘ ProperFace.perm π from rfl, h]
  exact jointlyExchangeable_setArray hGm hGs

/-- **Hypergraphon mixtures** (Austin, Theorem 4.1, p. 126, in threshold form). For `1 ≤ k`, every
exchangeable law on `k`-uniform hypergraphs is the mixture, over a uniform global parameter `t`,
of the samples of symmetric hypergraphons `W (t, ·)`. -/
theorem exists_hypergraphon_mixture {k : ℕ} (hk : 1 ≤ k) {ρ : Measure (KSet k → Bool)}
    [IsProbabilityMeasure ρ] (hρ : JointlyExchangeable ρ fun e x => x e) :
    ∃ W : I × (ProperFace k → I) → I, Measurable W ∧
      (∀ t, IsSymmetricHypergraphon fun v => W (t, v)) ∧
      (subsetNoise k).map (fun u e => sampleArray W e u) = ρ := by
  sorry

/-- **Exchangeable dissociated laws are samples of one hypergraphon.** For `1 ≤ k`, an
exchangeable dissociated law on `k`-uniform hypergraphs is the sample of a single symmetric
hypergraphon, which ignores the global uniform. -/
theorem IsDissociated.exists_hypergraphon {k : ℕ} (hk : 1 ≤ k) {ρ : Measure (KSet k → Bool)}
    [IsProbabilityMeasure ρ] (hρ : JointlyExchangeable ρ fun e x => x e)
    (hd : IsDissociated ρ) :
    ∃ W : (ProperFace k → I) → I, Measurable W ∧ IsSymmetricHypergraphon W ∧
      (subsetNoise k).map (fun u e => sampleArray (fun p => W p.2) e u) = ρ := by
  sorry

/-! ## Graphs and graphon mixtures -/

/-- An array on pairs as an array on `ℕ × ℕ`: symmetric, and `false` on the diagonal. -/
def pairArray (x : KSet 2 → Bool) : ℕ × ℕ → Bool :=
  fun p => if h : p.1 ≠ p.2 then x ⟨{p.1, p.2}, Finset.card_pair h⟩ else false

/-- Reading an array on pairs as an array on `ℕ × ℕ` is measurable. -/
theorem measurable_pairArray : Measurable pairArray :=
  Measurable.of_eval fun p => by
    by_cases h : p.1 ≠ p.2
    · simpa [pairArray, h] using measurable_pi_apply _
    · simp [pairArray, h]

/-- The simple graph of an array on pairs: `i` and `j` are adjacent when they are distinct and
`{i, j}` is an edge. -/
def toSimpleGraph (x : KSet 2 → Bool) : SimpleGraph ℕ :=
  TauCeti.DenseGraphLimits.graphOfArray (pairArray x)

/-- The graph of an array on pairs depends measurably on the array. -/
theorem measurable_toSimpleGraph : Measurable toSimpleGraph :=
  TauCeti.DenseGraphLimits.measurable_graphOfArray.comp measurable_pairArray

/-- **The graph law of an exchangeable law on pairs is exchangeable.** -/
theorem map_comap_map_toSimpleGraph {ρ : Measure (KSet 2 → Bool)}
    (hρ : JointlyExchangeable ρ fun e x => x e) (τ : Equiv.Perm ℕ) :
    (ρ.map toSimpleGraph).map (SimpleGraph.comap τ) = ρ.map toSimpleGraph := by
  sorry

/-- The graph law of an exchangeable law on pairs, as an `InfiniteExchangeableGraphLaw`. -/
def graphLaw (ρ : Measure (KSet 2 → Bool)) [IsProbabilityMeasure ρ]
    (hρ : JointlyExchangeable ρ fun e x => x e) :
    TauCeti.DenseGraphLimits.InfiniteExchangeableGraphLaw where
  law := ρ.map toSimpleGraph
  prob := inferInstance
  exchangeable := map_comap_map_toSimpleGraph hρ

/-- The arity-two noise from a global, two vertex and one pair variable: the inverse of
`v ↦ (v ∅, v {0}, v {1}, v univ)`. -/
def ofPair (q : I × I × I × I) : Finset (Fin 2) → I :=
  fun a => if a = ∅ then q.1 else if a = {0} then q.2.1 else if a = {1} then q.2.2.1 else q.2.2.2

/-- The arity-two noise built from its four variables is measurable. -/
theorem measurable_ofPair : Measurable ofPair :=
  Measurable.of_eval fun a => by
    unfold ofPair
    split_ifs <;> fun_prop

/-- The faces of a pair `{x < y}` with vertex values `x` and `y`. -/
def pairFace (x y : I) : ProperFace 2 → I :=
  fun a => if a.1 = {0} then x else y

/-- **Integrating out the pair uniform.** The graph of the sample of a hypergraphon of arity two
is the infinite sample of the corresponding graphon. Measurability and symmetry of `W` follow
from those of `G`, since every face assignment is a `pairFace`. -/
theorem map_toSimpleGraph_sampleArray {W : (ProperFace 2 → I) → I}
    (G : TauCeti.DenseGraphLimits.Graphon I volume)
    (hG : ∀ x y, G x y = W (pairFace x y)) :
    ((subsetNoise 2).map fun u e => sampleArray (fun p => W p.2) e u).map toSimpleGraph =
      TauCeti.DenseGraphLimits.infiniteSampleLaw G := by
  sorry

/-- **The mixing measure of the graph law.** For an exchangeable law on pairs with a measurable
*symmetric* coding `F`, the Diaconis–Janson mixing measure of its graph law is the law of the
class of the coding graphon of `F` frozen at a uniform global variable. Symmetry is needed: the
coding graphon reads both orientations of a pair with the same pair uniform. -/
theorem graphonMixtureLawEquiv_symm_graphLaw {ρ : Measure (KSet 2 → Bool)}
    [IsProbabilityMeasure ρ] (hρ : JointlyExchangeable ρ fun e x => x e)
    {F : (Finset (Fin 2) → I) → Bool} (hFm : Measurable F) (hF : IsSymmetric F)
    (hρF : (subsetNoise 2).map (fun u e => setArray F e u) = ρ) :
    TauCeti.DenseGraphLimits.graphonMixtureLawEquiv.symm (graphLaw ρ hρ) =
      ProbabilityMeasure.map (⟨volume, inferInstance⟩ : ProbabilityMeasure I) fun t =>
        (SeparationQuotient.mk (TauCeti.DenseGraphLimits.codingGraphon
          (fun q => F (ofPair (t, q))) ((hFm.comp measurable_ofPair).comp measurable_prodMk_left)) :
          TauCeti.DenseGraphLimits.GraphonSpaceI) := by
  sorry

end TauCetiRoadmap.ExchangeableHypergraphs
