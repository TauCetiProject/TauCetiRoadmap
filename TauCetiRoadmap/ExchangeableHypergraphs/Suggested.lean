module

public import Mathlib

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
codings and the coding array; the explicit arity-three coding; the representation theorem in
general arity and for arity three.

Proved here: codings by symmetric functions are jointly exchangeable; the explicit arity-three
coding is the general coding at `k = 3`, with `tripleView` and `ofTriple` inverse measurable
bijections that match the two symmetry conditions; and the arity-three representation, from the
general one. Admitted: the representation theorem in general arity.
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

instance (k : ℕ) : IsProbabilityMeasure (subsetNoise k) := by
  unfold subsetNoise; infer_instance

/-- The increasing enumeration of a `k`-set. -/
def KSet.enum {k : ℕ} (e : KSet k) : Fin k ↪ ℕ :=
  (e.1.orderEmbOfFin e.2).toEmbedding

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

@[simp] theorem ofTriple_empty (t : I × (Fin 3 → I) × (Fin 3 → I) × I) : ofTriple t ∅ = t.1 := by
  simp [ofTriple]

@[simp] theorem ofTriple_singleton (t : I × (Fin 3 → I) × (Fin 3 → I) × I) (m : Fin 3) :
    ofTriple t {m} = t.2.1 m := by
  simp [ofTriple]

@[simp] theorem ofTriple_erase (t : I × (Fin 3 → I) × (Fin 3 → I) × I) (m : Fin 3) :
    ofTriple t (Finset.univ.erase m) = t.2.2.1 m := by
  have h2 : (Finset.univ.erase m).card = 2 := by simp
  have hne : Finset.univ.erase m ≠ ∅ := by
    intro h; rw [h] at h2; simp at h2
  have hc : Finset.univ \ Finset.univ.erase m = {m} := by ext; simp
  simp [ofTriple, hne, h2, hc]

@[simp] theorem ofTriple_univ (t : I × (Fin 3 → I) × (Fin 3 → I) × I) :
    ofTriple t Finset.univ = t.2.2.2 := by
  simp [ofTriple]

theorem tripleView_ofTriple (t : I × (Fin 3 → I) × (Fin 3 → I) × I) : tripleView (ofTriple t) = t :=
  by simp [tripleView]

theorem ofTriple_tripleView (v : Finset (Fin 3) → I) : ofTriple (tripleView v) = v := by
  funext a
  fin_cases a <;> simp [tripleView, ofTriple] <;> rfl

theorem measurable_ofTriple : Measurable ofTriple := by
  refine Measurable.of_eval fun a => ?_
  unfold ofTriple
  split_ifs
  · exact measurable_fst
  · exact (measurable_pi_apply _).comp (measurable_fst.comp measurable_snd)
  · exact (measurable_pi_apply _).comp (measurable_fst.comp (measurable_snd.comp measurable_snd))
  · exact measurable_snd.comp (measurable_snd.comp measurable_snd)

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

end TauCetiRoadmap.ExchangeableHypergraphs

end
