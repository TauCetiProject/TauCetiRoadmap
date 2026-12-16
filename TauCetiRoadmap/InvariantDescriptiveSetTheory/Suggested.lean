module

public import Mathlib
public import TauCeti.MeasureTheory.Constructions.Polish.Analytic
public import TauCeti.SetTheory.Descriptive.Antichain
public import TauCeti.SetTheory.Descriptive.CantorScheme
public import TauCeti.SetTheory.Descriptive.Silver
public import TauCeti.SetTheory.Descriptive.Tree
public import TauCeti.SetTheory.Descriptive.BorelReducibility
public import TauCeti.SetTheory.Descriptive.EZero
public import TauCeti.Topology.MetricSpace.Polish.Pi
public import TauCeti.ModelTheory.RelationalConfiguration.Topology
public import TauCeti.ModelTheory.RelationalConfiguration.Isomorphism
public import TauCeti.ModelTheory.RelationalConfiguration.WellOrder
public import TauCeti.ModelTheory.RelationalConfiguration.OrderClass
public import TauCeti.ModelTheory.RelationalConfiguration.Universal

/-!
# Invariant descriptive set theory: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

Definitions:
* `graph E`, the graph of a setoid (§0.1), and `IsLarge E B`: `B` meets more than `ℵ₁` classes
  of `E` (§1.3);
* `burgessExample`, the sharpness example on codes of `Language.order`-structures on `ℕ` (§1.6);
* `IsCBER`, `IsAperiodic`, the shift relation `shiftRel` and `IsUniversalCBER` (Layer 2); for
  the free group on two generators `a`, `b`, the height `FreeTwo.height` (`a ↦ 1`, `b ↦ 0`), its
  kernel `FreeTwo.H`, the generators `FreeTwo.kerGen n = a ^ n * b * a ^ (-n)` and the coding
  `FreeTwo.code` (§2.4); `IsHyperfinite` (§3.1);
* `localOrbit`, `IsTurbulentPoint`, `IsTurbulent` and `IsClassifiableByCountableStructures`
  (§§5.1–5.2), `ecSetoid` and `IsGenericallyEcErgodic` (§5.3), and the translation action of
  `c₀` on `ℝ^ℕ` (§5.6).

Proved here:
* `exists_measurableSet_comp_subset`: one approximation step, from two applications of Lusin
  separation (§1.2);
* `exists_measurableSet_setoid_between`: a Borel equivalence relation between an analytic
  equivalence relation and a Borel superset of its graph (§1.2);
* `exists_iInf_measurableSet_setoid`: an analytic equivalence relation is the intersection of at
  most `ℵ₁` Borel equivalence relations, from the constituent decomposition (§1.2);
* `IsLarge.mono`, `IsLarge.nonempty`, `not_isLarge_iUnion`, `not_isLarge_iUnion_nat`,
  `not_isLarge_union`: largeness and the cardinal arithmetic `ℵ₁ · ℵ₁ = ℵ₁` (§1.3);
* `exists_isLarge_split`: the splitting lemma (§1.3);
* `hasCantorAntichainOn_of_fusion`: a Cantor antichain from the fusion scheme, through Tau Ceti's
  `CantorScheme.VanishingDiam.exists_antichain_map` (§1.4);
* `burgess`, `burgess_trichotomy`: Burgess's theorem from the constituent decomposition and the
  fusion scheme, with Tau Ceti's `silver_dichotomy` (§1.5);
* `burgessExample` is an equivalence relation, `analyticSet_graph_burgessExample` and
  `not_hasCantorAntichainOn_burgessExample`: the example is analytic with no Cantor antichain
  (§1.6);
* `burgess_orbitRel`: Burgess's theorem for orbit relations (§4.1);
* `FreeTwo.shiftRel_code_iff`, `FreeTwo.borelReducible_shiftRel_H`: the coding reduces the
  `(ℕ → Bool)`-valued shift of the height kernel `H` to the `Bool`-valued shift of the free group
  on two generators; `borelReducible_shiftRel_of_mulEquiv`: shifts of isomorphic groups; and
  `isUniversalCBER_shiftRel_freeGroup_two`: the `Bool`-valued shift of the free group on two
  generators is universal, from these, `H ≅ F_∞` and the universality of the shift of `F_∞`
  (§2.4);
* `not_isClassifiable_of_isTurbulent`: Hjorth's theorem, from generic `E_c`-ergodicity of
  turbulent actions and its transfer to isomorphism (§5.5);
* `shiftRel` is an equivalence relation, and translation by `c₀` is an action.

Admitted, with `sorry`: every other theorem below.
-/

@[expose] public section

open Cardinal Set MeasureTheory Topology

universe u

namespace TauCetiRoadmap.InvariantDescriptiveSetTheory

/-! ### §0.1: graphs of equivalence relations -/

/-- The graph of a setoid, as a subset of the square. -/
def graph {X : Type u} (E : Setoid X) : Set (X × X) := {p | E p.1 p.2}

@[simp] theorem mem_graph {X : Type u} {E : Setoid X} {p : X × X} : p ∈ graph E ↔ E p.1 p.2 :=
  Iff.rfl

/-! ### §§1.1–1.2: constituents and Borel approximations -/

/-- §1.1 (**coanalytic constituents**): the complement of an analytic subset of a Polish space is
the union of at most `ℵ₁` Borel sets. Route: write a nonempty analytic `s` as the range of a
continuous `f : (ℕ → ℕ) → Y`, attach to `y` the tree `T_y = {u | y ∈ closure (f '' cylinder u)}`
with closed node sets, so `y ∈ s` iff `T_y` has a branch; for `ξ < ω₁` the set `A_ξ` of `y` with
`T_y` well-founded of Tau Ceti rank `≤ ξ` is Borel by the uniform recursion
`B_ξ(u) = {y | u ∉ T_y} ∪ ⋃_{η<ξ} ⋂_a B_η(u⌢a)`, and
`Descriptive.Tree.IsWellFounded.rank_lt_omega_one` makes the `A_ξ` exhaust `sᶜ`. An empty `s`,
in particular any `s` in an empty space, has no such parametrization and is the case
`ι = PUnit`, `A _ = univ`. -/
theorem exists_iUnion_measurableSet_eq_compl {Y : Type u} [TopologicalSpace Y] [PolishSpace Y]
    [MeasurableSpace Y] [BorelSpace Y] {s : Set Y} (hs : AnalyticSet s) :
    ∃ (ι : Type u) (A : ι → Set Y), #ι ≤ ℵ₁ ∧ (∀ i, MeasurableSet (A i)) ∧ sᶜ = ⋃ i, A i := by
  sorry

variable {X : Type u} [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X] [BorelSpace X]

/-- §1.2 (**one approximation step**): if `E` has analytic graph and `R` is a Borel superset of
it, some Borel symmetric `S` with `graph E ⊆ S ⊆ R` satisfies `S ∘ S ⊆ R`. Separate `graph E`
from `{(x, y) | ∃ z, E y z ∧ (x, z) ∉ R}` by a Borel `B`, then from
`{(y, z) | ∃ x, (x, y) ∈ B ∧ (x, z) ∉ R}` by a Borel `C`, and symmetrize `B ∩ C ∩ R`. -/
theorem exists_measurableSet_comp_subset (E : Setoid X) (hE : AnalyticSet (graph E))
    {R : Set (X × X)} (hR : MeasurableSet R) (hER : graph E ⊆ R) :
    ∃ S : Set (X × X), MeasurableSet S ∧ graph E ⊆ S ∧ S ⊆ R ∧
      (∀ x y, (x, y) ∈ S → (y, x) ∈ S) ∧
      ∀ x y z, (x, y) ∈ S → (y, z) ∈ S → (x, z) ∈ R := by
  -- the first analytic set, `P`, as a projection of a triple set
  let P : Set (X × X) := (fun t : X × X × X => (t.1, t.2.1)) ''
    ({t | (t.2.1, t.2.2) ∈ graph E} ∩ {t | (t.1, t.2.2) ∉ R})
  have hP : AnalyticSet P := by
    refine AnalyticSet.image_of_continuous ?_ (by fun_prop)
    refine AnalyticSet.inter_measurableSet (hE.preimage (by fun_prop)) ?_
    exact (hR.preimage
      (by fun_prop : Continuous fun t : X × X × X => (t.1, t.2.2)).measurable).compl
  have hPE : Disjoint (graph E) P := by
    rw [Set.disjoint_left]
    rintro ⟨x, y⟩ hxy ⟨⟨x', y', z⟩, ⟨hyz, hxz⟩, h⟩
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact hxz (hER (E.trans hxy hyz))
  obtain ⟨B, hEB, hPB, hB⟩ := hE.measurablySeparable hP hPE
  have hBR : ∀ x y z, (x, y) ∈ B → E y z → (x, z) ∈ R := fun x y z hxy hyz => by
    by_contra hxz
    exact Set.disjoint_left.1 hPB ⟨(x, y, z), ⟨hyz, hxz⟩, rfl⟩ hxy
  -- the second analytic set, `Q`, as the projection of a Borel triple set
  let Q : Set (X × X) := (fun t : X × X × X => (t.2.1, t.2.2)) ''
    ({t | (t.1, t.2.1) ∈ B} ∩ {t | (t.1, t.2.2) ∉ R})
  have hQ : AnalyticSet Q := by
    refine AnalyticSet.image_of_continuous (MeasurableSet.analyticSet ?_) (by fun_prop)
    exact (hB.preimage
      (by fun_prop : Continuous fun t : X × X × X => (t.1, t.2.1)).measurable).inter
      (hR.preimage (by fun_prop : Continuous fun t : X × X × X => (t.1, t.2.2)).measurable).compl
  have hQE : Disjoint (graph E) Q := by
    rw [Set.disjoint_left]
    rintro ⟨y, z⟩ hyz ⟨⟨x, y', z'⟩, ⟨hxy, hxz⟩, h⟩
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact hxz (hBR _ _ _ hxy hyz)
  obtain ⟨C, hEC, hQC, hC⟩ := hE.measurablySeparable hQ hQE
  have hBCR : ∀ x y z, (x, y) ∈ B → (y, z) ∈ C → (x, z) ∈ R := fun x y z hxy hyz => by
    by_contra hxz
    exact Set.disjoint_left.1 hQC ⟨(x, y, z), ⟨hxy, hxz⟩, rfl⟩ hyz
  -- symmetrize
  let S₀ : Set (X × X) := B ∩ C ∩ R
  refine ⟨S₀ ∩ Prod.swap ⁻¹' S₀, ?_, ?_, ?_, ?_, ?_⟩
  · exact (hB.inter hC |>.inter hR).inter (measurable_swap (hB.inter hC |>.inter hR))
  · rintro ⟨x, y⟩ h
    have h' : E y x := E.symm h
    exact ⟨⟨⟨hEB h, hEC h⟩, hER h⟩, ⟨⟨hEB h', hEC h'⟩, hER h'⟩⟩
  · exact fun p hp => hp.1.2
  · rintro x y ⟨h₁, h₂⟩
    exact ⟨h₂, h₁⟩
  · rintro x y z ⟨⟨⟨hxy, -⟩, -⟩, -⟩ ⟨⟨⟨-, hyz⟩, -⟩, -⟩
    exact hBCR x y z hxy hyz

/-- §1.2 (**Borel approximation**): between an equivalence relation with analytic graph and any
Borel superset `R` of its graph lies a Borel equivalence relation. Iterate
`exists_measurableSet_comp_subset` along `R₀ = R`, `R_{n+1} ∘ R_{n+1} ⊆ R_n`, and intersect. -/
theorem exists_measurableSet_setoid_between (E : Setoid X) (hE : AnalyticSet (graph E))
    {R : Set (X × X)} (hR : MeasurableSet R) (hER : graph E ⊆ R) :
    ∃ F : Setoid X, MeasurableSet (graph F) ∧ E ≤ F ∧ graph F ⊆ R := by
  classical
  -- one step, as a function on Borel supersets of `graph E`
  let Sup : Type u := {R : Set (X × X) // MeasurableSet R ∧ graph E ⊆ R}
  have step : ∀ R : Sup, ∃ S : Sup, S.1 ⊆ R.1 ∧ (∀ x y, (x, y) ∈ S.1 → (y, x) ∈ S.1) ∧
      ∀ x y z, (x, y) ∈ S.1 → (y, z) ∈ S.1 → (x, z) ∈ R.1 := fun R => by
    obtain ⟨S, hS, hES, hSR, hsymm, htrans⟩ :=
      exists_measurableSet_comp_subset E hE R.2.1 R.2.2
    exact ⟨⟨S, hS, hES⟩, hSR, hsymm, htrans⟩
  choose next hnext_sub hnext_symm hnext_trans using step
  let Rs : ℕ → Sup := fun n => Nat.rec ⟨R, hR, hER⟩ (fun _ r => next r) n
  have hRs_succ : ∀ n, Rs (n + 1) = next (Rs n) := fun n => rfl
  let G : Set (X × X) := ⋂ n, (Rs n).1
  have hGsymm : ∀ x y, (x, y) ∈ G → (y, x) ∈ G := by
    intro x y h
    have hsucc : ∀ n, (y, x) ∈ (Rs (n + 1)).1 := fun n => by
      rw [hRs_succ]
      exact hnext_symm _ x y (by simpa [hRs_succ] using Set.mem_iInter.1 h (n + 1))
    refine Set.mem_iInter.2 fun n => ?_
    exact (hRs_succ n ▸ hnext_sub (Rs n)) (hsucc n)
  have hGtrans : ∀ x y z, (x, y) ∈ G → (y, z) ∈ G → (x, z) ∈ G := by
    intro x y z h₁ h₂
    refine Set.mem_iInter.2 fun n => ?_
    have a := Set.mem_iInter.1 h₁ (n + 1)
    have b := Set.mem_iInter.1 h₂ (n + 1)
    rw [hRs_succ] at a b
    exact hnext_trans _ x y z a b
  have hEG : graph E ⊆ G := fun p hp => Set.mem_iInter.2 fun n => (Rs n).2.2 hp
  let F : Setoid X :=
    { r := fun x y => (x, y) ∈ G
      iseqv := ⟨fun x => hEG (E.refl x), fun h => hGsymm _ _ h, fun h₁ h₂ => hGtrans _ _ _ h₁ h₂⟩ }
  refine ⟨F, MeasurableSet.iInter fun n => (Rs n).2.1, fun x y h => hEG h, ?_⟩
  exact fun p hp => Set.mem_iInter.1 hp 0

/-- §1.2 (**the decomposition**): an equivalence relation with analytic graph is the intersection
of at most `ℵ₁` Borel equivalence relations. -/
theorem exists_iInf_measurableSet_setoid (E : Setoid X) (hE : AnalyticSet (graph E)) :
    ∃ (ι : Type u) (F : ι → Setoid X), #ι ≤ ℵ₁ ∧ (∀ i, MeasurableSet (graph (F i))) ∧
      ∀ x y, E x y ↔ ∀ i, F i x y := by
  obtain ⟨ι, A, hι, hA, hcompl⟩ := exists_iUnion_measurableSet_eq_compl hE
  have hEA : ∀ i, graph E ⊆ (A i)ᶜ := fun i p hp hpA =>
    (hcompl.symm ▸ Set.mem_iUnion.2 ⟨i, hpA⟩ : p ∈ (graph E)ᶜ) hp
  choose F hF hEF hFA using fun i => exists_measurableSet_setoid_between E hE (hA i).compl (hEA i)
  refine ⟨ι, F, hι, hF, fun x y => ⟨fun h i => hEF i h, fun h => ?_⟩⟩
  by_contra hxy
  have : (x, y) ∈ ⋃ i, A i := hcompl ▸ hxy
  obtain ⟨i, hi⟩ := Set.mem_iUnion.1 this
  exact hFA i (h i) hi

/-! ### §1.3: large sets and the splitting lemma -/

section Splitting

variable {Y : Type u} {E : Setoid Y} {A B : Set Y}

/-- `B` is **large** for `E` when it meets more than `ℵ₁` classes of `E`. -/
def IsLarge (E : Setoid Y) (B : Set Y) : Prop := ℵ₁ < #(Quotient.mk E '' B)

theorem IsLarge.mono (h : IsLarge E A) (hAB : A ⊆ B) : IsLarge E B :=
  h.trans_le (mk_le_mk_of_subset (image_mono hAB))

theorem IsLarge.nonempty (h : IsLarge E B) : B.Nonempty := by
  by_contra hB
  rw [not_nonempty_iff_eq_empty] at hB
  subst hB
  simp [IsLarge] at h

/-- A union of at most `ℵ₁` sets that are not large is not large: `ℵ₁ · ℵ₁ = ℵ₁`. -/
theorem not_isLarge_iUnion {ι : Type u} (hι : #ι ≤ ℵ₁) {A : ι → Set Y}
    (hA : ∀ i, ¬ IsLarge E (A i)) : ¬ IsLarge E (⋃ i, A i) := by
  simp only [IsLarge, not_lt] at hA ⊢
  rw [image_iUnion]
  calc #(⋃ i, Quotient.mk E '' A i) ≤ #ι * ⨆ i, #(Quotient.mk E '' A i) := mk_iUnion_le _
    _ ≤ ℵ₁ * ℵ₁ := mul_le_mul' hι (ciSup_le' hA)
    _ = ℵ₁ := mul_eq_self (aleph0_le_aleph 1)

theorem not_isLarge_iUnion_nat {A : ℕ → Set Y} (hA : ∀ n, ¬ IsLarge E (A n)) :
    ¬ IsLarge E (⋃ n, A n) := by
  have h := not_isLarge_iUnion (E := E) (ι := ULift.{u} ℕ)
    (mk_le_aleph0.trans aleph0_lt_aleph_one.le) (A := fun i => A i.down) fun i => hA i.down
  have hU : (⋃ i : ULift.{u} ℕ, A i.down) = ⋃ n, A n := by
    ext x
    simp only [mem_iUnion]
    exact ⟨fun ⟨i, h⟩ => ⟨i.down, h⟩, fun ⟨n, h⟩ => ⟨⟨n⟩, h⟩⟩
  rwa [hU] at h

theorem not_isLarge_union (hA : ¬ IsLarge E A) (hB : ¬ IsLarge E B) : ¬ IsLarge E (A ∪ B) := by
  simp only [IsLarge, not_lt] at hA hB ⊢
  rw [image_union]
  exact (mk_union_le _ _).trans ((add_le_add hA hB).trans (add_eq_self (aleph0_le_aleph 1)).le)

/-- §1.3 (**the splitting lemma**): let `E` be the intersection of at most `ℵ₁` equivalence
relations `F i`, each with countably many classes. A large set `B` contains two large pieces lying
in distinct classes of a single `F i`. Otherwise, for each `i` the pieces of `B` in the classes of
`F i` that are not large form a set that is not large (countably many classes), and so does the
union `D` of these sets over all `i`; any two points of `B \ D` lie in the unique large class of
each `F i`, so they are `E`-equivalent, and `B ⊆ D ∪ (B \ D)` is not large. -/
theorem exists_isLarge_split {ι : Type u} (hι : #ι ≤ ℵ₁) {F : ι → Setoid Y}
    (hF : ∀ i, Countable (Quotient (F i))) (hEF : ∀ x y, E x y ↔ ∀ i, F i x y)
    (hB : IsLarge E B) :
    ∃ i, ∃ a b : Quotient (F i), a ≠ b ∧ IsLarge E (B ∩ {x | Quotient.mk (F i) x = a}) ∧
      IsLarge E (B ∩ {x | Quotient.mk (F i) x = b}) := by
  by_contra h
  simp only [not_exists, not_and] at h
  let cls : (i : ι) → Quotient (F i) → Set Y := fun i a => B ∩ {x | Quotient.mk (F i) x = a}
  let C : ι → Set Y := fun i => ⋃ a : {a : Quotient (F i) // ¬ IsLarge E (cls i a)}, cls i a
  have hC : ∀ i, ¬ IsLarge E (C i) := fun i =>
    not_isLarge_iUnion (mk_le_aleph0.trans aleph0_lt_aleph_one.le) fun a => a.2
  have hD : ¬ IsLarge E (⋃ i, C i) := not_isLarge_iUnion hι hC
  have hlarge : ∀ z ∈ B, z ∉ ⋃ i, C i → ∀ i, IsLarge E (cls i (Quotient.mk (F i) z)) := by
    intro z hzB hz i
    by_contra hnl
    exact hz (mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨⟨_, hnl⟩, hzB, rfl⟩⟩)
  have hrest : ¬ IsLarge E (B \ ⋃ i, C i) := by
    have hsub : (Quotient.mk E '' (B \ ⋃ i, C i)).Subsingleton := by
      rintro _ ⟨x, ⟨hxB, hx⟩, rfl⟩ _ ⟨y, ⟨hyB, hy⟩, rfl⟩
      refine Quotient.sound ((hEF x y).2 fun i => Quotient.exact ?_)
      by_contra hne
      exact h i _ _ hne (hlarge x hxB hx i) (hlarge y hyB hy i)
    simp only [IsLarge, not_lt]
    exact (mk_le_one_iff_set_subsingleton.2 hsub).trans
      (one_le_aleph0.trans aleph0_lt_aleph_one.le)
  refine not_isLarge_union hD hrest (hB.mono fun x hx => ?_)
  by_cases hxD : x ∈ ⋃ i, C i
  · exact Or.inl hxD
  · exact Or.inr ⟨hx, hxD⟩

end Splitting

/-! ### §1.4: fusion -/

/-- §1.4 (**fusion**): let `good` be a family of Borel sets of a complete separable metric space
containing `univ`, whose members are nonempty, such that a good set covered by countably many
Borel sets meets one of them in a good set, and every good set contains two good sets with no
`E`-equivalent points between them. Then there is a `Bool`-scheme meeting exactly the hypotheses
of Tau Ceti's `CantorScheme.VanishingDiam.exists_antichain_map`. No analyticity of `E` is used.
Route: at stage `n` split each good piece, refine the topology so the new pieces are clopen
(`MeasurableSet.isClopenable`), with complete compatible metric `d_(n+1) = max d_n d'`, and cover
by countably many closed `d_(n+1)`-balls of radius `2^-(n+2)`, so of diameter at most `2^-(n+1)`,
keeping a good intersection; the pieces are closed for the `n`-th topology, the points
chosen along a branch are `d_k`-Cauchy for every `k`, and their limits for the different `d_k`
agree because every topology refines the original Hausdorff one. -/
theorem exists_cantorScheme_of_fusion {Z : Type u} [MetricSpace Z] [CompleteSpace Z]
    [SecondCountableTopology Z] [MeasurableSpace Z] [BorelSpace Z] (E : Setoid Z)
    (good : Set Z → Prop) (huniv : good univ) (hmeas : ∀ P, good P → MeasurableSet P)
    (hne : ∀ P, good P → P.Nonempty)
    (hcover : ∀ P, good P → ∀ Q : ℕ → Set Z, (∀ n, MeasurableSet (Q n)) → P ⊆ ⋃ n, Q n →
      ∃ n, good (P ∩ Q n))
    (hsplit : ∀ P, good P → ∃ P₀ P₁, good P₀ ∧ good P₁ ∧ P₀ ⊆ P ∧ P₁ ⊆ P ∧
      ∀ x ∈ P₀, ∀ y ∈ P₁, ¬ E x y) :
    ∃ A : List Bool → Set Z, CantorScheme.VanishingDiam A ∧
      (∀ x : ℕ → Bool, (⋂ n, A (PiNat.res x n)).Nonempty) ∧
      ∀ l : List Bool, ∀ x ∈ A (false :: l), ∀ y ∈ A (true :: l), ¬ E x y := by
  sorry

/-- §1.4: the fusion hypotheses give a Cantor antichain, through Tau Ceti's
`CantorScheme.VanishingDiam.exists_antichain_map`. -/
theorem hasCantorAntichainOn_of_fusion {Z : Type u} [MetricSpace Z] [CompleteSpace Z]
    [SecondCountableTopology Z] [MeasurableSpace Z] [BorelSpace Z] (E : Setoid Z)
    (good : Set Z → Prop) (huniv : good univ) (hmeas : ∀ P, good P → MeasurableSet P)
    (hne : ∀ P, good P → P.Nonempty)
    (hcover : ∀ P, good P → ∀ Q : ℕ → Set Z, (∀ n, MeasurableSet (Q n)) → P ⊆ ⋃ n, Q n →
      ∃ n, good (P ∩ Q n))
    (hsplit : ∀ P, good P → ∃ P₀ P₁, good P₀ ∧ good P₁ ∧ P₀ ⊆ P ∧ P₁ ⊆ P ∧
      ∀ x ∈ P₀, ∀ y ∈ P₁, ¬ E x y) :
    E.HasCantorAntichainOn univ := by
  obtain ⟨A, hdiam, hlim, hcross⟩ :=
    exists_cantorScheme_of_fusion E good huniv hmeas hne hcover hsplit
  obtain ⟨f, hf, -, -, hE⟩ := hdiam.exists_antichain_map E hlim hcross
  exact Setoid.hasCantorAntichainOn_iff.2 ⟨f, hf, fun _ => mem_univ _, hE⟩

/-! ### §1.5: Burgess's theorem -/

/-- §1.5 (**Burgess's theorem**): an equivalence relation with analytic graph on a Polish space
has at most `ℵ₁` classes or a Cantor antichain. Decompose `E` as the intersection of at most
`ℵ₁` Borel equivalence relations `F i` (§1.2). If some `F i` has uncountably many classes, Silver's
theorem gives a Cantor antichain for `F i`, which is one for the finer `E`. Otherwise, if `E` has
more than `ℵ₁` classes, the large Borel sets satisfy the fusion hypotheses, the split coming from
the splitting lemma; the classes of each `F i` are Borel sections of its graph. -/
theorem burgess (E : Setoid X) (hE : AnalyticSet (graph E)) :
    #(Quotient E) ≤ ℵ₁ ∨ E.HasCantorAntichainOn univ := by
  obtain ⟨ι, F, hι, hF, hEF⟩ := exists_iInf_measurableSet_setoid E hE
  by_cases hc : ∀ i, Countable (Quotient (F i))
  · by_cases hl : IsLarge E univ
    · right
      let := TopologicalSpace.upgradeIsCompletelyMetrizable X
      refine hasCantorAntichainOn_of_fusion E (fun P => MeasurableSet P ∧ IsLarge E P)
        ⟨MeasurableSet.univ, hl⟩ (fun P h => h.1) (fun P h => h.2.nonempty) ?_ ?_
      · rintro P ⟨hP, hPl⟩ Q hQ hPQ
        by_contra hno
        have hn : ∀ n, ¬ IsLarge E (P ∩ Q n) := fun n hl => hno ⟨n, hP.inter (hQ n), hl⟩
        refine not_isLarge_iUnion_nat hn (hPl.mono fun x hx => ?_)
        obtain ⟨n, hn⟩ := mem_iUnion.1 (hPQ hx)
        exact mem_iUnion.2 ⟨n, hx, hn⟩
      · rintro P ⟨hP, hPl⟩
        obtain ⟨i, a, b, hab, ha, hb⟩ := exists_isLarge_split hι hc hEF hPl
        have hcls : ∀ c : Quotient (F i), MeasurableSet {x | Quotient.mk (F i) x = c} := by
          intro c
          induction c using Quotient.inductionOn with
          | h z =>
            have : {x | Quotient.mk (F i) x = Quotient.mk (F i) z} =
                (fun x => (x, z)) ⁻¹' graph (F i) := by
              ext x
              exact ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩
            rw [this]
            exact measurable_prodMk_right (hF i)
        refine ⟨_, _, ⟨hP.inter (hcls a), ha⟩, ⟨hP.inter (hcls b), hb⟩, inter_subset_left,
          inter_subset_left, ?_⟩
        rintro x ⟨-, hx⟩ y ⟨-, hy⟩ hxy
        have hx' : Quotient.mk (F i) x = a := hx
        have hy' : Quotient.mk (F i) y = b := hy
        exact hab (hx'.symm.trans ((Quotient.sound ((hEF x y).1 hxy i)).trans hy'))
    · left
      simp only [IsLarge, not_lt, image_univ] at hl
      rwa [Quotient.mk_surjective.range_eq, mk_univ] at hl
  · right
    obtain ⟨i, hi⟩ := not_forall.1 hc
    exact ((Setoid.silver_dichotomy (F i) (hF i)).resolve_left hi).mono_relation
      fun x y h => (hEF x y).1 h i

/-- §1.5 (**the trichotomy**): countably many classes, exactly `ℵ₁` classes, or a Cantor
antichain. -/
theorem burgess_trichotomy (E : Setoid X) (hE : AnalyticSet (graph E)) :
    #(Quotient E) ≤ ℵ₀ ∨ #(Quotient E) = ℵ₁ ∨ E.HasCantorAntichainOn univ := by
  rcases burgess E hE with h | h
  · rw [← succ_aleph0, Order.le_succ_iff_eq_or_le] at h
    rcases h with h | h
    · exact Or.inr (Or.inl (h.trans succ_aleph0))
    · exact Or.inl h
  · exact Or.inr (Or.inr h)

/-! ### §1.6: sharpness -/

section Sharpness

open FirstOrder FirstOrder.Language TauCeti TauCeti.RelationalConfiguration

/-- The coded strict well-orders of `ℕ`, for the single binary symbol of `Language.order`. -/
abbrev WO : Set (RelationalConfiguration Language.order ℕ) := wellOrderClass leSymb

/-- §1.6 (**the sharpness example**): on codes of `Language.order`-structures on `ℕ`, identify
isomorphic codes, and identify all codes that are not strict well-orders. -/
def burgessExample : Setoid (RelationalConfiguration Language.order ℕ) where
  r c d := isoSetoid Language.order ℕ c d ∨ (c ∉ WO ∧ d ∉ WO)
  iseqv :=
    { refl := fun c => Or.inl ((isoSetoid Language.order ℕ).refl c)
      symm := fun h => h.elim (fun h => Or.inl ((isoSetoid Language.order ℕ).symm h))
        fun h => Or.inr ⟨h.2, h.1⟩
      trans := by
        have inv : ∀ ⦃c d⦄, isoSetoid Language.order ℕ c d → c ∈ WO → d ∈ WO :=
          isomorphismInvariant_iff.1 (isomorphismInvariant_wellOrderClass _)
        rintro c d e (h₁ | ⟨hc, hd⟩) (h₂ | ⟨hd', he⟩)
        · exact Or.inl ((isoSetoid Language.order ℕ).trans h₁ h₂)
        · exact Or.inr ⟨fun hc => hd' (inv h₁ hc), he⟩
        · exact Or.inr ⟨hc, fun he => hd (inv ((isoSetoid Language.order ℕ).symm h₂) he)⟩
        · exact Or.inr ⟨hc, he⟩ }

/-- The graph of `burgessExample` is analytic: it is isomorphism together with the square of the
analytic set of non-well-orders. -/
theorem analyticSet_graph_burgessExample : AnalyticSet (graph burgessExample) := by
  have h : graph burgessExample =
      {p | isoSetoid Language.order ℕ p.1 p.2} ∪ (WOᶜ ×ˢ WOᶜ) := rfl
  rw [h]
  exact analyticSet_setOf_isoSetoid.union
    ((analyticSet_compl_wellOrderClass _).prod (analyticSet_compl_wellOrderClass _))

/-- §1.6: `burgessExample` has exactly `ℵ₁` classes: one for the non-well-orders, and one for
each order type `β` with `ω ≤ β < ω₁` (`isoSetoid_iff_type_eq`,
`exists_mem_wellOrderClass_type_eq`). -/
theorem mk_quotient_burgessExample : #(Quotient burgessExample) = ℵ₁ := by
  sorry

/-- §1.6: `burgessExample` has no Cantor antichain. A Cantor antichain `f` sends at most one
point outside `WO`, so the set `S` of points sent into `WO` is open, and `f '' S` is analytic as
the continuous image of an open subset of Cantor space. Its points have pairwise distinct order
types (`isoSetoid_iff_type_eq`), bounded below `ω₁` by `exists_type_lt_omega_one_of_analyticSet`,
so `S` is countable, while Cantor space is not. Compactness of the range is not used. -/
theorem not_hasCantorAntichainOn_burgessExample :
    ¬ burgessExample.HasCantorAntichainOn univ := by
  intro h
  obtain ⟨f, hf, -, hE⟩ := Setoid.hasCantorAntichainOn_iff.1 h
  let S : Set (ℕ → Bool) := f ⁻¹' WO
  -- at most one point of Cantor space is sent outside `WO`
  have hSc : Sᶜ.Subsingleton := fun a ha b hb => by
    by_contra hab
    exact hE a b hab (Or.inr ⟨ha, hb⟩)
  have hSopen : IsOpen S := by
    have := hSc.finite.isClosed.isOpen_compl
    rwa [compl_compl] at this
  have hA : AnalyticSet (f '' S) := hSopen.measurableSet.analyticSet.image_of_continuous hf
  obtain ⟨β, hβ, hb⟩ := exists_type_lt_omega_one_of_analyticSet hA (image_preimage_subset f _)
  -- distinct points of `S` have distinct order types
  let g : S → Iio β := fun a =>
    ⟨@Ordinal.type ℕ (codeRel leSymb (f a)) (mem_wellOrderClass.1 a.2),
      hb (f a) (mem_image_of_mem f a.2)⟩
  have hg : Function.Injective g := by
    rintro ⟨a, ha⟩ ⟨b, hb'⟩ hab
    by_contra hne
    refine hE a b (fun h => hne (Subtype.ext h)) (Or.inl ?_)
    exact (isoSetoid_iff_type_eq ha hb').2 (congrArg Subtype.val hab)
  have : Countable (Iio β) := (countable_Iio_of_lt_omega_one hβ).to_subtype
  have hS : S.Countable := countable_coe_iff.1 hg.countable
  have huniv : (univ : Set (ℕ → Bool)).Countable := by
    rw [← union_compl_self S]
    exact hS.union hSc.finite.countable
  have hcount : Countable (ℕ → Bool) := countable_univ_iff.1 huniv
  rw [← mk_le_aleph0_iff, ← power_def, mk_bool, mk_nat] at hcount
  exact (cantor ℵ₀).not_ge hcount

end Sharpness

/-! ### Layer 2: countable Borel equivalence relations -/

section CBER

variable {W : Type} [MeasurableSpace W] [StandardBorelSpace W]

/-- A **countable Borel equivalence relation**: Borel graph and countable classes. -/
def IsCBER (E : Setoid W) : Prop := MeasurableSet (graph E) ∧ ∀ x, {y | E x y}.Countable

/-- `E` is **aperiodic** when every class is infinite. -/
def IsAperiodic (E : Setoid W) : Prop := ∀ x, {y | E x y}.Infinite

/-- §2.1: the orbit relation of a Borel action of a countable group, every `x ↦ g • x`
measurable, is a countable Borel equivalence relation. For a countable group with the σ-algebra of
all subsets this hypothesis is `MeasurableSMul₂`, the README's notion of a Borel action. -/
theorem isCBER_orbitRel {Γ : Type} [Group Γ] [Countable Γ] [MulAction Γ W]
    (hΓ : ∀ g : Γ, Measurable fun x : W => g • x) : IsCBER (MulAction.orbitRel Γ W) := by
  sorry

/-- §2.2 (**Feldman–Moore**): every countable Borel equivalence relation is the orbit relation
of a Borel action of a countable group. -/
theorem feldman_moore {E : Setoid W} (hE : IsCBER E) :
    ∃ (Γ : Type) (_ : Group Γ) (_ : Countable Γ) (_ : MulAction Γ W),
      (∀ g : Γ, Measurable fun x : W => g • x) ∧ E = MulAction.orbitRel Γ W := by
  sorry

/-- §2.3 (**the marker lemma**): an aperiodic countable Borel equivalence relation has a
decreasing sequence of Borel complete sections with empty intersection. -/
theorem exists_vanishing_markers {E : Setoid W} (hE : IsCBER E) (hap : IsAperiodic E) :
    ∃ A : ℕ → Set W, (∀ n, MeasurableSet (A n)) ∧ Antitone A ∧
      (∀ n x, ∃ y ∈ A n, E x y) ∧ ⋂ n, A n = ∅ := by
  sorry

/-- §2.3 (**disjoint markers**): an aperiodic countable Borel equivalence relation has a sequence
of pairwise disjoint Borel complete sections. Route: re-index the depths of vanishing markers class
by class. -/
theorem exists_disjoint_markers {E : Setoid W} (hE : IsCBER E) (hap : IsAperiodic E) :
    ∃ B : ℕ → Set W, (∀ n, MeasurableSet (B n)) ∧ (∀ m n, m ≠ n → Disjoint (B m) (B n)) ∧
      ∀ n x, ∃ y ∈ B n, E x y := by
  sorry

/-- The **shift relation** of a group `Γ` on `Γ → α`: `p` and `q` are related when
`q = p (g⁻¹ * ·)` for some `g`. -/
def shiftRel (Γ α : Type) [Group Γ] : Setoid (Γ → α) where
  r p q := ∃ g : Γ, ∀ h, q h = p (g⁻¹ * h)
  iseqv :=
    { refl := fun p => ⟨1, fun h => by simp⟩
      symm := fun ⟨g, hg⟩ => ⟨g⁻¹, fun h => by rw [hg]; simp⟩
      trans := fun ⟨g, hg⟩ ⟨k, hk⟩ => ⟨k * g, fun h => by rw [hk, hg]; simp [mul_assoc]⟩ }

/-- A countable Borel equivalence relation is **universal** when every countable Borel
equivalence relation on a standard Borel space is Borel reducible to it. -/
def IsUniversalCBER (E : Setoid W) : Prop :=
  IsCBER E ∧ ∀ (V : Type) [MeasurableSpace V] [StandardBorelSpace V] (F : Setoid V),
    IsCBER F → F.BorelReducible E

/-- §2.4: the shift relation of a countable group with values in a standard Borel space is a
countable Borel equivalence relation. -/
theorem isCBER_shiftRel (Γ α : Type) [Group Γ] [Countable Γ] [MeasurableSpace α]
    [StandardBorelSpace α] : IsCBER (shiftRel Γ α) := by
  sorry

/-- §2.4 (**`E∞`**): the shift of the free group on countably many generators on
`(ℕ → Bool)`-valued functions is universal (CBER, p. 63, with Feldman–Moore). -/
theorem isUniversalCBER_shiftRel_freeGroup_nat :
    IsUniversalCBER (shiftRel (FreeGroup ℕ) (ℕ → Bool)) := by
  sorry

/-- §2.4: the shift relation is invariant under isomorphism of the acting group: `p ↦ p ∘ e.symm`
reduces the shift of `Γ` to that of `Δ`. -/
theorem borelReducible_shiftRel_of_mulEquiv {Γ Δ α : Type} [Group Γ] [Group Δ] [MeasurableSpace α]
    (e : Γ ≃* Δ) : (shiftRel Γ α).BorelReducible (shiftRel Δ α) := by
  refine Setoid.borelReducible_iff.2 ⟨fun p => p ∘ e.symm,
    measurable_pi_iff.2 fun _ => measurable_pi_apply _, fun p q => ⟨?_, ?_⟩⟩
  · rintro ⟨g, hg⟩
    exact ⟨e g, fun d => by simp [hg]⟩
  · rintro ⟨d, hd⟩
    exact ⟨e.symm d, fun h => by simpa using hd (e h)⟩

/-! #### §2.4: the free group on two generators -/

namespace FreeTwo

/-- The generator `a` of the free group on two generators. -/
abbrev a : FreeGroup (Fin 2) := FreeGroup.of 0

/-- The generator `b` of the free group on two generators. -/
abbrev b : FreeGroup (Fin 2) := FreeGroup.of 1

/-- The height homomorphism `π : F₂ → ℤ`, `a ↦ 1`, `b ↦ 0`. -/
def heightHom : FreeGroup (Fin 2) →* Multiplicative ℤ :=
  FreeGroup.lift fun i => if i = 0 then Multiplicative.ofAdd 1 else 1

/-- The height `π g` as an integer. -/
def height (g : FreeGroup (Fin 2)) : ℤ := Multiplicative.toAdd (heightHom g)

/-- The kernel `H` of the height. -/
abbrev H : Subgroup (FreeGroup (Fin 2)) := heightHom.ker

theorem height_mul (g k : FreeGroup (Fin 2)) : height (g * k) = height g + height k := by
  simp [height]

theorem height_inv (g : FreeGroup (Fin 2)) : height g⁻¹ = -height g := by
  simp [height]

theorem height_a : height a = 1 := by
  simp [height, heightHom]

theorem height_b : height b = 0 := by
  simp [height, heightHom]

theorem height_a_zpow (n : ℤ) : height (a ^ n) = n := by
  simp [height, heightHom]

theorem height_eq_zero_iff {g : FreeGroup (Fin 2)} : height g = 0 ↔ g ∈ H := by
  simp [height, MonoidHom.mem_ker]

/-- The `H`-component `g * a ^ (-π g)` of `g`, so that `g = kerPart g * a ^ π g`. -/
def kerPart (g : FreeGroup (Fin 2)) : H :=
  ⟨g * a ^ (-height g), height_eq_zero_iff.1 (by rw [height_mul, height_a_zpow]; ring)⟩

theorem kerPart_mul (k : H) (g : FreeGroup (Fin 2)) : kerPart (k * g) = k * kerPart g := by
  have hk : height k = 0 := height_eq_zero_iff.2 k.2
  ext
  simp [kerPart, height_mul, hk, mul_assoc]

theorem kerPart_mul_zpow (h : H) (n : ℤ) : kerPart (h * a ^ n) = h := by
  have hh : height h = 0 := height_eq_zero_iff.2 h.2
  ext
  simp [kerPart, height_mul, hh, height_a_zpow, mul_assoc]

/-- The generators `a ^ n * b * a ^ (-n)` of `H`, for `n : ℤ`. -/
def kerGen (n : ℤ) : H :=
  ⟨a ^ n * b * a ^ (-n), height_eq_zero_iff.1 (by
    rw [height_mul, height_mul, height_a_zpow, height_b, height_a_zpow]; ring)⟩

/-- §2.4: `H` is free on the elements `a ^ n * b * a ^ (-n)`. Route: a reduced word in these
generators maps to a reduced word of `F₂` with the same number of letters `b^{±1}`, and an element
of `H`, written as a reduced word in `a` and `b`, is the product of `a ^ n * b^{±1} * a ^ (-n)` over
its letters `b^{±1}`, with `n` the height of the prefix before each. -/
theorem bijective_lift_kerGen : Function.Bijective (FreeGroup.lift kerGen) := by
  sorry

/-- `H` is isomorphic to the free group on countably many generators. -/
noncomputable def freeGroupNatEquiv : FreeGroup ℕ ≃* H :=
  (FreeGroup.freeGroupCongr Equiv.intEquivNat.symm).trans
    (MulEquiv.ofBijective _ bijective_lift_kerGen)

/-- The coding of §2.4: `code p (h * a ^ n)` is `p h n` for `n ≥ 0`, `true` for `n = -1` and
`false` for `n < -1`. -/
def code (p : H → ℕ → Bool) (g : FreeGroup (Fin 2)) : Bool :=
  if 0 ≤ height g then p (kerPart g) (height g).toNat else decide (height g = -1)

theorem measurable_code : Measurable code := by
  refine measurable_pi_iff.2 fun g => ?_
  simp only [code]
  split_ifs
  · exact (measurable_pi_apply _).comp (measurable_pi_apply _)
  · exact measurable_const

/-- No height below `-1` carries the value `true`. -/
theorem neg_one_le_height_of_code (p : H → ℕ → Bool) {g : FreeGroup (Fin 2)}
    (h : code p g = true) : -1 ≤ height g := by
  unfold code at h
  split_ifs at h with h0
  · omega
  · simp at h; omega

theorem code_a_inv (p : H → ℕ → Bool) : code p a⁻¹ = true := by
  simp [code, height_inv, height_a]

theorem code_mul_zpow (p : H → ℕ → Bool) (h : H) (n : ℕ) : code p (h * a ^ (n : ℤ)) = p h n := by
  have hh : height h = 0 := height_eq_zero_iff.2 h.2
  unfold code
  rw [kerPart_mul_zpow, height_mul, hh, height_a_zpow, zero_add]
  simp

/-- The coding is `H`-equivariant. -/
theorem code_shift (p : H → ℕ → Bool) (k : H) (g : FreeGroup (Fin 2)) :
    code (fun h => p (k⁻¹ * h)) g = code p ((k : FreeGroup (Fin 2))⁻¹ * g) := by
  have hk : height (k : FreeGroup (Fin 2))⁻¹ = 0 := by
    rw [height_inv, height_eq_zero_iff.2 k.2, neg_zero]
  have e := kerPart_mul k⁻¹ g
  simp only [Subgroup.coe_inv] at e
  simp [code, height_mul, hk, e]

/-- §2.4: the coding is a reduction. A translation by `g` shifts heights by `π g`; the least
height carrying `true` is `-1` in every code, so a translation between codes lies in `H`, and the
nonnegative heights recover `p`. -/
theorem shiftRel_code_iff (p p' : H → ℕ → Bool) :
    shiftRel H (ℕ → Bool) p p' ↔ shiftRel (FreeGroup (Fin 2)) Bool (code p) (code p') := by
  constructor
  · rintro ⟨k, hk⟩
    have hp' : p' = fun h => p (k⁻¹ * h) := funext hk
    exact ⟨k, fun g => by rw [hp', code_shift]⟩
  · rintro ⟨g, hg⟩
    have h1 : 0 ≤ height g := by
      have := hg (g * a⁻¹)
      rw [inv_mul_cancel_left, code_a_inv] at this
      have := neg_one_le_height_of_code p' this
      rw [height_mul, height_inv, height_a] at this
      omega
    have h2 : height g ≤ 0 := by
      have := hg a⁻¹
      rw [code_a_inv] at this
      have := neg_one_le_height_of_code p this.symm
      rw [height_mul, height_inv, height_inv, height_a] at this
      omega
    have hgH : g ∈ H := height_eq_zero_iff.1 (by omega)
    refine ⟨⟨g, hgH⟩, fun h => funext fun n => ?_⟩
    have := hg (h * a ^ (n : ℤ))
    rw [code_mul_zpow, ← mul_assoc] at this
    have e : g⁻¹ * (h : FreeGroup (Fin 2)) = ((⟨g, hgH⟩⁻¹ * h : H) : FreeGroup (Fin 2)) := by
      simp
    rw [e, code_mul_zpow] at this
    exact this

/-- §2.4: the `(ℕ → Bool)`-valued shift of `H` reduces to the `Bool`-valued shift of `F₂`. -/
theorem borelReducible_shiftRel_H :
    (shiftRel H (ℕ → Bool)).BorelReducible (shiftRel (FreeGroup (Fin 2)) Bool) :=
  Setoid.borelReducible_iff.2 ⟨code, measurable_code, shiftRel_code_iff⟩

end FreeTwo

/-- §2.4 (**Dougherty–Jackson–Kechris**): the `Bool`-valued shift of the free group on two
generators is universal (CBER, Proposition 6.9), by the derived route through `H ≅ F_∞`. -/
theorem isUniversalCBER_shiftRel_freeGroup_two :
    IsUniversalCBER (shiftRel (FreeGroup (Fin 2)) Bool) :=
  ⟨isCBER_shiftRel _ _, fun V _ _ F hF =>
    ((isUniversalCBER_shiftRel_freeGroup_nat.2 V F hF).trans
      (borelReducible_shiftRel_of_mulEquiv FreeTwo.freeGroupNatEquiv)).trans
      FreeTwo.borelReducible_shiftRel_H⟩

end CBER

/-! ### Layer 3: hyperfiniteness -/

section Hyperfinite

variable {W : Type} [MeasurableSpace W] [StandardBorelSpace W]

/-- `E` is **hyperfinite**: the increasing union of Borel equivalence relations with finite
classes. -/
def IsHyperfinite (E : Setoid W) : Prop :=
  ∃ F : ℕ → Setoid W, Monotone F ∧
    (∀ n, MeasurableSet (graph (F n)) ∧ ∀ x, {y | F n x y}.Finite) ∧
    ∀ x y, E x y ↔ ∃ n, F n x y

/-- §3.1: a smooth countable Borel equivalence relation has a Borel transversal (CBER,
Proposition 3.12). Route: Lusin–Novikov (VonNeumannAlgebras V4.0.Decomposition) for
`{(f x, x)}`, `f` a reduction to equality. -/
theorem exists_measurableSet_transversal_of_isSmooth {E : Setoid W} (hE : IsCBER E)
    (hs : E.IsSmooth) : ∃ T : Set W, MeasurableSet T ∧ ∀ x, ∃! y, y ∈ T ∧ E x y := by
  sorry

/-- §3.2 (**Slaman–Steel, Weiss**): a countable Borel equivalence relation is hyperfinite iff it
is generated by a single Borel automorphism. -/
theorem isHyperfinite_iff_exists_automorphism {E : Setoid W} (hE : IsCBER E) :
    IsHyperfinite E ↔ ∃ T : W ≃ᵐ W, ∀ x y, E x y ↔ ∃ n : ℕ, (⇑T)^[n] x = y ∨ (⇑T)^[n] y = x := by
  sorry

/-- §3.3 (**Dougherty–Jackson–Kechris**): an increasing union of smooth countable Borel
equivalence relations is hyperfinite (CBER, Theorem 8.2 (iii)⇒(i); DJK 5.1, unverified). Route,
with `F 0` equality: Borel labels `ℓ n`, constant on `F n`-classes and distinct on the `F n`-classes
inside one `F (n + 1)`-class; `x E_m y` iff `x F k y` for some `k ≤ m` with `ℓ j x, ℓ j y ≤ m` for
all `j < k`. -/
theorem isHyperfinite_of_iUnion_isSmooth {E : Setoid W} (F : ℕ → Setoid W) (hmono : Monotone F)
    (hF : ∀ n, IsCBER (F n) ∧ (F n).IsSmooth) (hEF : ∀ x y, E x y ↔ ∃ n, F n x y) :
    IsHyperfinite E := by
  sorry

/-- §3.3 (**Dougherty–Jackson–Kechris**): a countable Borel equivalence relation is hyperfinite
iff it is Borel reducible to `E₀`. -/
theorem isHyperfinite_iff_borelReducible_eZero {E : Setoid W} (hE : IsCBER E) :
    IsHyperfinite E ↔ E.BorelReducible TauCeti.eZero := by
  sorry

/-- §3.3 (**Dougherty–Jackson–Kechris**, by Hjorth's proof as written by Tserunyan): a hyperfinite
relation has a Borel embedding into `E₀`, an injective Borel reduction (CBER, Theorem 8.2
(i)⇒(vi)). Route: the codes `σ_x n` of the `F n`-class of `x`, restricted to `n` coordinates, with
the positions of the `F (n - 1)`-class in it, reduce `E` injectively to eventual agreement on
`ℕ → ℕ`, which embeds into `E₀`. -/
theorem exists_borelEmbedding_eZero_of_isHyperfinite {E : Setoid W} (hh : IsHyperfinite E) :
    ∃ f : W → ℕ → Bool, Measurable f ∧ Function.Injective f ∧
      ∀ x y, E x y ↔ TauCeti.eZero (f x) (f y) := by
  sorry

/-- §3.4 (**the classification up to bireducibility**): a non-smooth hyperfinite relation is Borel
bireducible with `E₀`. -/
theorem borelBireducible_eZero_of_isHyperfinite {E : Setoid W} (hE : IsCBER E)
    (hh : IsHyperfinite E) (hs : ¬ E.IsSmooth) : E.BorelBireducible TauCeti.eZero := by
  sorry

/-- §3.3: a countable Borel equivalence relation Borel reducible to a hyperfinite one is
hyperfinite. -/
theorem IsHyperfinite.of_borelReducible {V : Type} [MeasurableSpace V] [StandardBorelSpace V]
    {E : Setoid W} {F : Setoid V} (hE : IsCBER E) (hF : IsCBER F) (hh : IsHyperfinite F)
    (hEF : E.BorelReducible F) : IsHyperfinite E := by
  sorry

end Hyperfinite

/-! ### Layer 4: Polish group actions -/

section PolishActions

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
  {P : Type} [TopologicalSpace P] [PolishSpace P] [MulAction G P] [ContinuousSMul G P]

omit [IsTopologicalGroup G] in
/-- §4.1: Burgess's theorem for orbit relations: a Polish group action on a Polish space has at
most `ℵ₁` orbits or a Cantor set of pairwise inequivalent points. -/
theorem burgess_orbitRel [MeasurableSpace P] [BorelSpace P] :
    #(Quotient (MulAction.orbitRel G P)) ≤ ℵ₁ ∨
      (MulAction.orbitRel G P).HasCantorAntichainOn univ :=
  burgess _ analyticSet_setOf_orbitRel

/-- §4.2 (**Effros**, one direction): if an orbit is `G_δ`, the orbit map is open onto it. Route:
the orbit is Polish; for open `W ∋ 1`, `W • z` is analytic and not meagre in it, so by the Baire
property of analytic sets (HigherRecursionTheory §8.3) `W⁻¹ W • z` is comeagre near `z`, for every
`z`; two such sets near `x` and near `y` meet, which puts `y` in `(W⁻¹ W)(W⁻¹ W) • x`. -/
theorem isOpenMap_of_isGδ_orbit (x : P) (h : IsGδ (MulAction.orbit G x)) :
    IsOpenMap fun g : G => (⟨g • x, MulAction.mem_orbit x g⟩ : MulAction.orbit G x) := by
  sorry

/-- §4.3: a Borel orbit relation whose orbits are all `G_δ` is smooth. A continuous embedding of
`E₀` (GlimmEffros §4.1) would pull an orbit back to a countable dense `G_δ` subset of Cantor
space. -/
theorem isSmooth_orbitRel_of_isGδ [MeasurableSpace P] [BorelSpace P]
    (hE : MeasurableSet (graph (MulAction.orbitRel G P)))
    (hG : ∀ x : P, IsGδ (MulAction.orbit G x)) : (MulAction.orbitRel G P).IsSmooth := by
  sorry

/-- §4.3: an action with a dense orbit and meagre orbits has a non-smooth orbit relation. -/
theorem not_isSmooth_orbitRel_of_dense [MeasurableSpace P] [BorelSpace P] [Nonempty P]
    (hd : ∃ x : P, Dense (MulAction.orbit G x)) (hm : ∀ x : P, IsMeagre (MulAction.orbit G x)) :
    ¬ (MulAction.orbitRel G P).IsSmooth := by
  sorry

/-- §4.4 (**universal `G`-spaces**, Becker–Kechris): every Borel `G`-space embeds equivariantly,
by a Borel injection, into a single Polish `G`-space. Universal means this embedding, which is in
particular a Borel reduction of the orbit relations. -/
theorem exists_universal_polishGSpace [MeasurableSpace G] [BorelSpace G] :
    ∃ (U : Type) (_ : TopologicalSpace U) (_ : PolishSpace U) (_ : MulAction G U)
      (_ : ContinuousSMul G U),
      ∀ (V : Type) [MeasurableSpace V] [StandardBorelSpace V] [MulAction G V]
        [MeasurableSMul₂ G V], ∃ f : V → U, @Measurable V U _ (borel U) f ∧
          Function.Injective f ∧ ∀ (g : G) (v : V), f (g • v) = g • f v := by
  sorry

end PolishActions

/-! ### Layer 5: turbulence -/

section Turbulence

open Pointwise TauCeti.RelationalConfiguration

variable (G : Type) [Group G] [TopologicalSpace G] {P : Type} [TopologicalSpace P]
  [MulAction G P]

/-- §5.2: the `(U, V)`-**local orbit** of `x`: the points reached from `x` by finitely many steps
`a ↦ g • a` with `g ∈ V`, every point along the way in `U`. -/
def localOrbit (x : P) (U : Set P) (V : Set G) : Set P :=
  {y | Relation.ReflTransGen (fun a b => a ∈ U ∧ b ∈ U ∧ ∃ g ∈ V, g • a = b) x y}

/-- `x` is a **turbulent point**: the closure of every local orbit of `x` has nonempty interior
(KTD, Definition 2.11). Without the closure no action on a Baire space with meagre orbits would
have a turbulent point, a local orbit lying in its orbit. -/
def IsTurbulentPoint (x : P) : Prop :=
  ∀ U : Set P, IsOpen U → x ∈ U → ∀ V : Set G, IsOpen V → (1 : G) ∈ V → V⁻¹ = V →
    (interior (closure (localOrbit G x U V))).Nonempty

/-- The action is **turbulent**: every orbit is meagre and some dense orbit is turbulent. -/
def IsTurbulent (P : Type) [TopologicalSpace P] [MulAction G P] : Prop :=
  (∀ x : P, IsMeagre (MulAction.orbit G x)) ∧
    ∃ x : P, Dense (MulAction.orbit G x) ∧ IsTurbulentPoint G x

/-- §5.1: `E` is **classifiable by countable structures**: Borel reducible to isomorphism of
codes of the universal language on `ℕ`, equivalently to the orbit relation of a Borel `S∞`-space
(CountableStructureSpacesPartII §4.2). -/
def IsClassifiableByCountableStructures {Y : Type} [MeasurableSpace Y] (E : Setoid Y) : Prop :=
  E.BorelReducible (isoSetoid universalLanguage ℕ)

variable {G}

/-- `E_c`: sequences of points of Cantor space with the same set of entries. -/
def ecSetoid : Setoid (ℕ → ℕ → Bool) := Setoid.ker Set.range

/-- §5.3: `E` is **generically `E_c`-ergodic**: every Borel homomorphism from `E` to `E_c` sends a
comeagre set into one class. -/
def IsGenericallyEcErgodic [MeasurableSpace P] (E : Setoid P) : Prop :=
  ∀ f : P → ℕ → ℕ → Bool, Measurable f → (∀ x y, E x y → ecSetoid (f x) (f y)) →
    ∃ c, ∀ᶠ x in residual P, ecSetoid (f x) c

/-- §5.3 (**Hjorth**, KTD Theorem 2.19): a turbulent action is generically `E_c`-ergodic. -/
theorem isGenericallyEcErgodic_of_isTurbulent [IsTopologicalGroup G] [PolishSpace G]
    [PolishSpace P] [ContinuousSMul G P] [MeasurableSpace P] [BorelSpace P] (h : IsTurbulent G P) :
    IsGenericallyEcErgodic (MulAction.orbitRel G P) := by
  sorry

/-- §5.4 (**transfer to isomorphism**, KTD Theorem 2.18): for a generically `E_c`-ergodic `E`, every
Borel homomorphism to isomorphism of codes sends a comeagre set into one isomorphism class. Route: a
Scott-height bound on a comeagre set, from the Baire property of the coanalytic sets
(HigherRecursionTheory §8.3) where forced back-and-forth trees are well-founded and the boundedness
theorem, on the dense `G_δ` set where `f` is continuous; then constancy of back-and-forth types at
each countable level by `E_c`-ergodicity, applied to codings defined on invariant comeagre Borel
sets and extended by a fixed value on the complement (intersecting the earlier sets at limits). -/
theorem exists_residual_isoSetoid_of_isGenericallyEcErgodic [PolishSpace P] [MeasurableSpace P]
    [BorelSpace P] {E : Setoid P} (hE : IsGenericallyEcErgodic E)
    {f : P → TauCeti.RelationalConfiguration universalLanguage ℕ} (hf : Measurable f)
    (hhom : ∀ x y, E x y → isoSetoid universalLanguage ℕ (f x) (f y)) :
    ∃ c, ∀ᶠ x in residual P, isoSetoid universalLanguage ℕ (f x) c := by
  sorry

/-- §5.5 (**Hjorth**): the orbit relation of a turbulent Polish group action on a Polish space is
not classifiable by countable structures. A reduction sends a comeagre set into one isomorphism
class (§§5.3–5.4), so that set lies in one orbit, which is meagre. -/
theorem not_isClassifiable_of_isTurbulent [IsTopologicalGroup G] [PolishSpace G] [PolishSpace P]
    [ContinuousSMul G P] [MeasurableSpace P] [BorelSpace P] (h : IsTurbulent G P) :
    ¬ IsClassifiableByCountableStructures (MulAction.orbitRel G P) := by
  intro hcl
  obtain ⟨f, hf, hred⟩ := Setoid.borelReducible_iff.1 hcl
  obtain ⟨c, hc⟩ := exists_residual_isoSetoid_of_isGenericallyEcErgodic
    (isGenericallyEcErgodic_of_isTurbulent h) hf fun x y hxy => (hred x y).1 hxy
  obtain ⟨x₀, -, -⟩ := h.2
  have : Nonempty P := ⟨x₀⟩
  obtain ⟨x₁, hx₁⟩ := (dense_of_mem_residual hc).nonempty
  have horb : MulAction.orbit G x₁ ∈ residual P := by
    refine Filter.mem_of_superset hc fun x hx => ?_
    have hxx : MulAction.orbitRel G P x x₁ :=
      (hred x x₁).2 ((isoSetoid universalLanguage ℕ).trans hx
        ((isoSetoid universalLanguage ℕ).symm hx₁))
    exact MulAction.orbitRel_apply.1 hxx
  have hm : (MulAction.orbit G x₁)ᶜ ∈ residual P := h.1 x₁
  have hempty : (∅ : Set P) ∈ residual P := by
    simpa using Filter.inter_mem horb hm
  obtain ⟨_, hy⟩ := (dense_of_mem_residual hempty).nonempty
  exact hy

/-- The Banach space `c₀` of real sequences tending to `0`, with the sup norm. -/
abbrev CZero := ZeroAtInftyContinuousMap ℕ ℝ

/-- `c₀` acts on `ℝ^ℕ` by translation. -/
instance : MulAction (Multiplicative CZero) (ℕ → ℝ) where
  smul v x n := (Multiplicative.toAdd v : CZero) n + x n
  one_smul x := funext fun n =>
    show (Multiplicative.toAdd (1 : Multiplicative CZero) : CZero) n + x n = x n by simp
  mul_smul v w x := funext fun n =>
    show (Multiplicative.toAdd (v * w) : CZero) n + x n =
      (Multiplicative.toAdd v : CZero) n + ((Multiplicative.toAdd w : CZero) n + x n) by
    simp [add_assoc]

/-- §5.6 (**the example**): translation by `c₀` on `ℝ^ℕ` is turbulent. -/
theorem isTurbulent_cZero : IsTurbulent (Multiplicative CZero) (ℕ → ℝ) := by
  sorry

/-- §5.6: the relation `x - y ∈ c₀` on `ℝ^ℕ` is not classifiable by countable structures. -/
theorem not_isClassifiable_cZero :
    ¬ IsClassifiableByCountableStructures (MulAction.orbitRel (Multiplicative CZero) (ℕ → ℝ)) := by
  sorry

end Turbulence

end TauCetiRoadmap.InvariantDescriptiveSetTheory
