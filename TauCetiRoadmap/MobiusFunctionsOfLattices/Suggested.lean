import Mathlib

/-!
# Möbius functions of lattices: target signatures

The roadmap is `README.md`; this file is not the roadmap, and it is not an exhaustive checklist. It
gives suggested Lean forms of the roadmap's theorems against the pinned Mathlib and Tau Ceti, each
with `sorry`. The headline theorems are Rota's sign theorem for upper semimodular lattices
(`mu_sign`), the Möbius functions of the lattice of subspaces of a vector space over a finite field
(`mu_Icc_submodule`), of the lattice of set partitions (`mu_setoid`) and of a distributive lattice
(`mu_distribLattice`), the theorem on R-labelings (`flagH_eq_numChainsWithDescents`) with its count
of chains with strictly decreasing labels (`neg_one_pow_mul_mu_eq_numChainsWithDescents`), and the
flag h-vector of the lattice of lower sets of a finite poset (`flagH_lowerSet`). Möbius functions
are Mathlib's `IncidenceAlgebra.mu` with integer values.
-/

namespace TauCetiRoadmap.MobiusFunctionsOfLattices

open Finset IncidenceAlgebra

section Intervals

variable {α β : Type*} [PartialOrder α] [PartialOrder β] [LocallyFiniteOrder α]
  [LocallyFiniteOrder β] [DecidableEq α] [DecidableEq β]

/-- 1.1 Order-isomorphic intervals have the same Möbius value: an order isomorphism
`[a, b] ≃o [c, d]` gives `μ(a, b) = μ(c, d)`. -/
theorem mu_eq_of_orderIso_Icc {a b : α} {c d : β} (e : Set.Icc a b ≃o Set.Icc c d) :
    mu ℤ a b = mu ℤ c d := by
  sorry

end Intervals

/-- 1.2 The Möbius function of a finite product of locally finite posets is the product of the
Möbius functions of the factors. -/
theorem mu_pi {ι : Type*} [Fintype ι] [DecidableEq ι] {P : ι → Type*}
    [∀ i, PartialOrder (P i)] [∀ i, LocallyFiniteOrder (P i)] [∀ i, DecidableEq (P i)]
    (x y : ∀ i, P i) :
    mu ℤ x y = ∏ i, mu ℤ (x i) (y i) := by
  sorry

/-- 2.1 A locally finite lattice in which `a ⊔ b` covers `a` and `b` whenever `a` and `b` both
cover `a ⊓ b` is upper semimodular in Mathlib's sense: `a ⊓ b ⋖ a` implies `b ⋖ a ⊔ b`. -/
theorem isUpperModularLattice_of_locallyFinite (L : Type*) [Lattice L] [LocallyFiniteOrder L]
    [IsWeakUpperModularLattice L] : IsUpperModularLattice L := by
  sorry

section Semimodular

variable {L : Type*} [Lattice L] [IsUpperModularLattice L] [LocallyFiniteOrder L]
  [DecidableEq L]

open Classical in
/-- 2.2 The coatom recurrence: if `s ⋖ a ≤ u` in an upper semimodular lattice, then
`μ(s, u) = -∑ μ(s, t)` over the `t ∈ [s, u]` with `t ⋖ u` and `a ≰ t`. -/
theorem mu_eq_neg_sum_coatoms {s a u : L} (hsa : s ⋖ a) (hau : a ≤ u) :
    mu ℤ s u = -∑ t ∈ Icc s u with t ⋖ u ∧ ¬a ≤ t, mu ℤ s t := by
  sorry

/-- 2.3 Rota's sign theorem: in a graded upper semimodular lattice,
`(-1)^(ρ(t) - ρ(s)) μ(s, t) ≥ 0` for all `s ≤ t`. -/
theorem mu_sign [GradeOrder ℕ L] {s t : L} (hst : s ≤ t) :
    0 ≤ (-1) ^ (grade ℕ t - grade ℕ s) * mu ℤ s t := by
  sorry

end Semimodular

/-- 3.1 An interval `[W, W']` of subspaces of a vector space over a finite field with `q`
elements, with `W' / W` of finite dimension `m`, is a poset in its own right, and its Möbius
function from its least to its greatest element is `(-1)^m q^(m choose 2)`. -/
theorem mu_Icc_submodule {K V : Type*} [Field K] [Finite K] [AddCommGroup V] [Module K V]
    {W W' : Submodule K V} (h : W ≤ W') [FiniteDimensional K (W' ⧸ W.submoduleOf W')]
    [LocallyFiniteOrder (Set.Icc W W')] [DecidableEq (Set.Icc W W')] :
    mu ℤ (⟨W, le_rfl, h⟩ : Set.Icc W W') ⟨W', h, le_rfl⟩ =
      (-1) ^ Module.finrank K (W' ⧸ W.submoduleOf W') *
        (Nat.card K : ℤ) ^ (Module.finrank K (W' ⧸ W.submoduleOf W')).choose 2 := by
  sorry

/-- 4.1 The Möbius function of the lattice of set partitions (equivalence relations, finer below
coarser): for `σ ≤ π`, `μ(σ, π)` is the product over the blocks `B` of `π` of
`(-1)^(k - 1) (k - 1)!`, where `k` is the number of blocks of `σ` contained in `B`. -/
theorem mu_setoid {α : Type*} [Finite α] [LocallyFiniteOrder (Setoid α)]
    [DecidableEq (Setoid α)] {σ π : Setoid α} (h : σ ≤ π) :
    mu ℤ σ π = ∏ᶠ B ∈ π.classes,
      (-1) ^ ({C ∈ σ.classes | C ⊆ B}.ncard - 1) *
        (({C ∈ σ.classes | C ⊆ B}.ncard - 1).factorial : ℤ) := by
  sorry

section Atoms

variable {L : Type*} [Lattice L] [LocallyFiniteOrder L] [DecidableEq L]

/-- 5.1 If some `u` with `s ≤ u < t` lies above every atom of the interval `[s, t]` (that is, `t`
is not the join of the atoms of `[s, t]`), then `μ(s, t) = 0`. -/
theorem mu_eq_zero_of_forall_covBy_le {s u t : L} (hsu : s ≤ u) (hut : u < t)
    (hu : ∀ a, s ⋖ a → a ≤ t → a ≤ u) : mu ℤ s t = 0 := by
  sorry

end Atoms

open Classical in
/-- 5.2 The Möbius function of a distributive lattice: for `s ≤ t`, `μ(s, t) = (-1)^k` if `t` is
the join of the `k` atoms of `[s, t]` (every `u ∈ [s, t]` above all of them is `t`), and
`μ(s, t) = 0` otherwise. -/
theorem mu_distribLattice {L : Type*} [DistribLattice L] [LocallyFiniteOrder L] [DecidableEq L]
    {s t : L} (hst : s ≤ t) :
    mu ℤ s t = if ∀ u ∈ Icc s t, (∀ a, s ⋖ a → a ≤ t → a ≤ u) → u = t
      then (-1) ^ #{a ∈ Icc s t | s ⋖ a} else 0 := by
  sorry

/-- 6.1 The descent set of a word `w = w₁ ⋯ wₙ`, given as `w : Fin n → ℤ` with `wᵢ = w (i - 1)`:
the positions `i ∈ {1, …, n - 1}` with `wᵢ > wᵢ₊₁`. -/
def descentSet {n : ℕ} (w : Fin n → ℤ) : Finset ℕ :=
  (univ.filter fun k : Fin n => ∃ j : Fin n, j.val + 1 = k.val ∧ w k < w j).image Fin.val

section FlagVectors

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]
  [BoundedOrder P] [GradeMinOrder ℕ P]

/-- 6.1 (copied verbatim from EulerianPosetsAndCdIndex 1.2) The flag f-vector: `α(S)` is the
number of chains of `P` whose set of ranks is `S`. -/
noncomputable def flagF (S : Finset ℕ) : ℕ :=
  Nat.card {C : Finset P // IsChain (· ≤ ·) (C : Set P) ∧ C.image (grade ℕ) = S}

/-- 6.1 (copied verbatim from EulerianPosetsAndCdIndex 1.2) The flag h-vector
`β(S) = ∑_{T ⊆ S} (-1)^(#(S \ T)) α(T)`. -/
noncomputable def flagH (S : Finset ℕ) : ℤ :=
  ∑ T ∈ S.powerset, (-1) ^ (S \ T).card * (flagF P T : ℤ)

/-- 6.1 An R-labeling: a labeling `lab` of the covering pairs by integers such that every interval
`[s, t]` has exactly one saturated chain `s = c₀ ⋖ c₁ ⋖ ⋯ ⋖ c_ℓ = t` whose labels
`lab(c₀, c₁), …, lab(c_(ℓ-1), c_ℓ)` weakly increase. -/
def IsRLabeling (lab : P → P → ℤ) : Prop :=
  ∀ s t : P, s ≤ t → ∃! c : Fin (grade ℕ t - grade ℕ s + 1) → P,
    c 0 = s ∧ c (Fin.last _) = t ∧
      (∀ i : Fin (grade ℕ t - grade ℕ s), c i.castSucc ⋖ c i.succ) ∧
      Monotone fun i : Fin (grade ℕ t - grade ℕ s) => lab (c i.castSucc) (c i.succ)

/-- 6.1 The number of maximal chains `⊥ = c₀ ⋖ c₁ ⋖ ⋯ ⋖ cₙ = ⊤` whose label word
`lab(c₀, c₁) ⋯ lab(c_(n-1), cₙ)` has descent set `S`. -/
noncomputable def numChainsWithDescents (lab : P → P → ℤ) (S : Finset ℕ) : ℕ :=
  Nat.card {c : Fin (grade ℕ (⊤ : P) + 1) → P // c 0 = ⊥ ∧ c (Fin.last _) = ⊤ ∧
    (∀ i : Fin (grade ℕ (⊤ : P)), c i.castSucc ⋖ c i.succ) ∧
    descentSet (fun i : Fin (grade ℕ (⊤ : P)) => lab (c i.castSucc) (c i.succ)) = S}

variable {P}

/-- 6.1 The R-labeling theorem: for an R-labeling and `S ⊆ [n - 1]`, the flag h-vector `β(S)` is the
number of maximal chains whose label word has descent set `S`. -/
theorem flagH_eq_numChainsWithDescents {lab : P → P → ℤ} (hlab : IsRLabeling P lab)
    {S : Finset ℕ} (hS : S ⊆ Ioo 0 (grade ℕ (⊤ : P))) :
    flagH P S = numChainsWithDescents P lab S := by
  sorry

/-- 6.2 For an R-labeling of a poset of rank `n`, `(-1)^n μ(⊥, ⊤)` is the number of maximal
chains with strictly decreasing labels (descent set `[n - 1]`). -/
theorem neg_one_pow_mul_mu_eq_numChainsWithDescents {lab : P → P → ℤ}
    (hlab : IsRLabeling P lab) :
    (-1) ^ grade ℕ (⊤ : P) * mu ℤ (⊥ : P) ⊤ =
      numChainsWithDescents P lab (Ioo 0 (grade ℕ (⊤ : P))) := by
  sorry

end FlagVectors

/-- 6.3 The lattice of lower sets of a finite poset, graded by cardinality: a cover adds one
element, minimal in the complement. -/
noncomputable instance instGradeMinOrderLowerSet {Q : Type*} [PartialOrder Q] [Finite Q] :
    GradeMinOrder ℕ (LowerSet Q) where
  grade I := (I : Set Q).ncard
  grade_strictMono I J h := Set.ncard_lt_ncard (LowerSet.coe_ssubset_coe.2 h) (Set.toFinite _)
  covBy_grade {I J} h := by
    obtain ⟨p, hp⟩ := (Set.toFinite ((J : Set Q) \ I)).exists_minimal
      (Set.sdiff_nonempty.2 fun hJI => h.lt.not_ge (LowerSet.coe_subset_coe.1 hJI))
    have hpJ : p ∈ (J : Set Q) := hp.prop.1
    have hpI : p ∉ (I : Set Q) := hp.prop.2
    have hK : I ⊔ LowerSet.Iic p = J := by
      refine eq_of_le_of_not_lt (sup_le h.le ?_) fun hlt => h.2 ?_ hlt
      · intro x hx
        exact J.lower hx hpJ
      · refine lt_of_le_of_ne le_sup_left fun he => hpI ?_
        have : p ∈ ((I ⊔ LowerSet.Iic p : LowerSet Q) : Set Q) := Or.inr (le_refl p)
        rwa [← he] at this
    have hJ : (J : Set Q) = insert p (I : Set Q) := by
      ext x
      constructor
      · intro hx
        rw [← hK] at hx
        rcases hx with hx | hx
        · exact Or.inr hx
        · by_cases hxI : x ∈ (I : Set Q)
          · exact Or.inr hxI
          · exact Or.inl (le_antisymm hx (hp.2 ⟨J.lower hx hpJ, hxI⟩ hx))
      · rintro (rfl | hx)
        · exact hpJ
        · exact h.le hx
    rw [Nat.covBy_iff_add_one_eq, hJ, Set.ncard_insert_of_notMem hpI (Set.toFinite _)]
  isMin_grade {I} h := by
    have : I = ⊥ := le_bot_iff.1 (h bot_le)
    subst this
    simp

/-- 6.3 Let `ω` be a natural labeling of a finite poset `Q` by `1, …, n` (here
`0, …, n - 1`). For `S ⊆ [n - 1]`, the flag h-vector of the lattice of lower sets of `Q` is the
number of linear extensions `f` of `Q` (listings `f 0, …, f (n - 1)` of `Q` in which smaller
elements come first) whose word `ω(f 0) ⋯ ω(f (n - 1))` has descent set `S`. -/
theorem flagH_lowerSet {Q : Type*} [PartialOrder Q] [Fintype Q] [Fintype (LowerSet Q)]
    [DecidableEq (LowerSet Q)] [LocallyFiniteOrder (LowerSet Q)]
    (ω : Q ≃ Fin (Fintype.card Q)) (hω : ∀ x y, x < y → ω x < ω y) {S : Finset ℕ}
    (hS : S ⊆ Ioo 0 (Fintype.card Q)) :
    flagH (LowerSet Q) S = Nat.card {f : Fin (Fintype.card Q) ≃ Q //
      (∀ x y, x < y → f.symm x < f.symm y) ∧ descentSet (fun i => ((ω (f i) : ℕ) : ℤ)) = S} := by
  sorry

end TauCetiRoadmap.MobiusFunctionsOfLattices
