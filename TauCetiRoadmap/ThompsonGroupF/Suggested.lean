module

import Mathlib

/-!
# ThompsonGroupF: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definition and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions. The subgroup axioms of `ThompsonF` are proved,
by the private lemmas before it.

The generators are not constructed here: each theorem about them quantifies over elements `x₀`,
`x₁` with the values of the generators on `[0, 1]`, and writes `xₙ` as `thompsonSeq x₀ x₁ n`.

Stated here: the group (§1.1); the relations of the generators (§1.2); generation by `x₀` and
`x₁` (§2.3); the infinite presentation and the normal form (§3.1); the two-relator presentation
and finite presentability (§3.2); the abelianization (§4.1); torsion, abelian subgroups and the
wreath product (§4.3); normal subgroups and free subgroups (§4.4); exponential growth, and that
`F` is not hyperbolic (§4.5).

Among the headline statements, not stated here:
* tree pairs (Layer 2) and the shift (§4.2), which need the constructions `ofTreePair` and
  `shift`, themselves targets of the roadmap;
* the infinite asymptotic dimension of §4.5: asymptotic dimension is a target of
  AsymptoticDimension (§§1.1 and 4.1), and neither Mathlib nor Tau Ceti has it at the pins.
-/

namespace TauCetiRoadmap.ThompsonGroupF

/-! ## Layer 1: the group -/

/-- A real number of the form `a / 2 ^ n`. -/
def IsDyadic (t : ℝ) : Prop :=
  ∃ (a : ℤ) (n : ℕ), t = a / 2 ^ n

/-- Dyadic numbers are closed under addition. -/
private theorem IsDyadic.add {s t : ℝ} (hs : IsDyadic s) (ht : IsDyadic t) :
    IsDyadic (s + t) := by
  obtain ⟨a, m, rfl⟩ := hs
  obtain ⟨b, n, rfl⟩ := ht
  exact ⟨a * 2 ^ n + b * 2 ^ m, m + n, by push_cast; field_simp; ring⟩

/-- Dyadic numbers are closed under subtraction. -/
private theorem IsDyadic.sub {s t : ℝ} (hs : IsDyadic s) (ht : IsDyadic t) :
    IsDyadic (s - t) := by
  obtain ⟨a, m, rfl⟩ := hs
  obtain ⟨b, n, rfl⟩ := ht
  exact ⟨a * 2 ^ n - b * 2 ^ m, m + n, by push_cast; field_simp; ring⟩

/-- Dyadic numbers are closed under multiplication by integer powers of `2`. -/
private theorem IsDyadic.zpow_mul {t : ℝ} (ht : IsDyadic t) (k : ℤ) :
    IsDyadic ((2 : ℝ) ^ k * t) := by
  obtain ⟨a, n, rfl⟩ := ht
  obtain ⟨m, rfl | rfl⟩ := k.eq_nat_or_neg
  · exact ⟨a * 2 ^ m, n, by push_cast; rw [zpow_natCast]; ring⟩
  · exact ⟨a, m + n, by rw [zpow_neg, zpow_natCast, pow_add]; field_simp⟩

/-- A point of `[p 0, p (Fin.last n))` lies in a half-open interval of the partition `p`. -/
private theorem exists_castSucc_le_lt_succ {n : ℕ} (p : Fin (n + 1) → ℝ) {a : ℝ}
    (h0 : p 0 ≤ a) (h1 : a < p (Fin.last n)) :
    ∃ i : Fin n, p i.castSucc ≤ a ∧ a < p i.succ := by
  by_contra! h
  have key : ∀ i : Fin (n + 1), p i ≤ a := by
    intro i
    induction i using Fin.induction with
    | zero => exact h0
    | succ i ih => exact h i ih
  exact (key (Fin.last n)).not_gt h1

/-- A map with slopes powers of `2` on a partition is affine on a breakpoint-free interval. -/
private theorem exists_zpow_affine {f : ℝ ≃o ℝ} {n : ℕ} {p : Fin (n + 1) → ℝ}
    (hs : ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
      f t = f (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc))
    {a b : ℝ} (h0 : p 0 ≤ a) (hab : a < b) (h1 : b ≤ p (Fin.last n))
    (hp : ∀ i, p i ≤ a ∨ b ≤ p i) :
    ∃ k : ℤ, ∀ t ∈ Set.Icc a b, f t = f a + (2 : ℝ) ^ k * (t - a) := by
  obtain ⟨i, hi, hi'⟩ := exists_castSucc_le_lt_succ p h0 (hab.trans_le h1)
  have hb : b ≤ p i.succ := (hp i.succ).resolve_left (not_le.mpr hi')
  obtain ⟨k, hk⟩ := hs i
  refine ⟨k, fun t ht ↦ ?_⟩
  rw [hk t ⟨hi.trans ht.1, ht.2.trans hb⟩, hk a ⟨hi, hab.le.trans hb⟩]
  ring

/-- An order automorphism fixing the complement of `[0, 1]` maps `[0, 1]` into itself. -/
private theorem apply_mem_Icc {f : ℝ ≃o ℝ} (hf : ∀ t ∉ Set.Icc (0 : ℝ) 1, f t = t) {t : ℝ}
    (ht : t ∈ Set.Icc (0 : ℝ) 1) : f t ∈ Set.Icc (0 : ℝ) 1 := by
  by_contra h
  rw [f.injective (hf _ h)] at h
  exact h ht

/-- The inverse of an order automorphism fixing the complement of `[0, 1]` fixes it too. -/
private theorem symm_apply_eq_self {f : ℝ ≃o ℝ} (hf : ∀ t ∉ Set.Icc (0 : ℝ) 1, f t = t) :
    ∀ t ∉ Set.Icc (0 : ℝ) 1, f.symm t = t :=
  fun t ht ↦ by rw [f.symm_apply_eq, hf t ht]

/-- An order automorphism fixing the complement of `[0, 1]` fixes `0` and `1`. -/
private theorem apply_zero_and_apply_one {f : ℝ ≃o ℝ}
    (hf : ∀ t ∉ Set.Icc (0 : ℝ) 1, f t = t) : f 0 = 0 ∧ f 1 = 1 := by
  have h0 : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h1 : (1 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  refine ⟨le_antisymm ?_ (apply_mem_Icc hf h0).1, le_antisymm (apply_mem_Icc hf h1).2 ?_⟩
  · simpa using f.monotone (apply_mem_Icc (symm_apply_eq_self hf) h0).1
  · simpa using f.monotone (apply_mem_Icc (symm_apply_eq_self hf) h1).2

/-- An element of the carrier of `ThompsonF` has dyadic values at its breakpoints. -/
private theorem isDyadic_apply_breakpoint {f : ℝ ≃o ℝ}
    (hf : ∀ t ∉ Set.Icc (0 : ℝ) 1, f t = t) {n : ℕ} {p : Fin (n + 1) → ℝ}
    (hp : StrictMono p) (hp0 : p 0 = 0) (hd : ∀ i, IsDyadic (p i))
    (hs : ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
      f t = f (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc))
    (i : Fin (n + 1)) : IsDyadic (f (p i)) := by
  induction i using Fin.induction with
  | zero =>
    rw [hp0, (apply_zero_and_apply_one hf).1]
    exact ⟨0, 0, by simp⟩
  | succ i ih =>
    obtain ⟨k, hk⟩ := hs i
    rw [hk _ ⟨(hp Fin.castSucc_lt_succ).le, le_rfl⟩]
    exact ih.add (((hd _).sub (hd _)).zpow_mul k)

/-- An element of the carrier of `ThompsonF` maps dyadic numbers to dyadic numbers. -/
private theorem isDyadic_apply {f : ℝ ≃o ℝ}
    (hf : (∀ t ∉ Set.Icc (0 : ℝ) 1, f t = t) ∧
      ∃ (n : ℕ) (p : Fin (n + 1) → ℝ), StrictMono p ∧ p 0 = 0 ∧ p (Fin.last n) = 1 ∧
        (∀ i, IsDyadic (p i)) ∧
        ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
          f t = f (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc))
    {t : ℝ} (ht : IsDyadic t) : IsDyadic (f t) := by
  obtain ⟨hfix, n, p, hp, hp0, hp1, hd, hs⟩ := hf
  by_cases h : t ∈ Set.Icc (0 : ℝ) 1
  · rcases h.2.eq_or_lt with rfl | h1
    · rwa [(apply_zero_and_apply_one hfix).2]
    · obtain ⟨i, hi, hi'⟩ := exists_castSucc_le_lt_succ p (hp0.le.trans h.1) (h1.trans_eq hp1.symm)
      obtain ⟨k, hk⟩ := hs i
      rw [hk t ⟨hi, hi'.le⟩]
      exact (isDyadic_apply_breakpoint hfix hp hp0 hd hs _).add ((ht.sub (hd _)).zpow_mul k)
  · rwa [hfix t h]

/-- The carrier of `ThompsonF` is closed under inverses. -/
private theorem symm_mem_carrier {f : ℝ ≃o ℝ}
    (hf : (∀ t ∉ Set.Icc (0 : ℝ) 1, f t = t) ∧
      ∃ (n : ℕ) (p : Fin (n + 1) → ℝ), StrictMono p ∧ p 0 = 0 ∧ p (Fin.last n) = 1 ∧
        (∀ i, IsDyadic (p i)) ∧
        ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
          f t = f (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc)) :
    (∀ t ∉ Set.Icc (0 : ℝ) 1, f.symm t = t) ∧
      ∃ (n : ℕ) (p : Fin (n + 1) → ℝ), StrictMono p ∧ p 0 = 0 ∧ p (Fin.last n) = 1 ∧
        (∀ i, IsDyadic (p i)) ∧
        ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
          f.symm t = f.symm (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc) := by
  obtain ⟨hfix, n, p, hp, hp0, hp1, hd, hs⟩ := hf
  obtain ⟨h0, h1⟩ := apply_zero_and_apply_one hfix
  refine ⟨symm_apply_eq_self hfix, n, fun i ↦ f (p i), f.strictMono.comp hp,
    (congrArg f hp0).trans h0, (congrArg f hp1).trans h1,
    isDyadic_apply_breakpoint hfix hp hp0 hd hs, fun i ↦ ?_⟩
  obtain ⟨k, hk⟩ := hs i
  refine ⟨-k, fun t ht ↦ ?_⟩
  obtain ⟨s, rfl⟩ := f.surjective t
  have h2 : (2 : ℝ) ^ k ≠ 0 := zpow_ne_zero k two_ne_zero
  rw [f.symm_apply_apply, f.symm_apply_apply,
    hk s ⟨f.le_iff_le.mp ht.1, f.le_iff_le.mp ht.2⟩, zpow_neg]
  field_simp
  ring

/-- The carrier of `ThompsonF` is closed under composition. -/
private theorem mul_mem_carrier {f g : ℝ ≃o ℝ}
    (hf : (∀ t ∉ Set.Icc (0 : ℝ) 1, f t = t) ∧
      ∃ (n : ℕ) (p : Fin (n + 1) → ℝ), StrictMono p ∧ p 0 = 0 ∧ p (Fin.last n) = 1 ∧
        (∀ i, IsDyadic (p i)) ∧
        ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
          f t = f (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc))
    (hg : (∀ t ∉ Set.Icc (0 : ℝ) 1, g t = t) ∧
      ∃ (n : ℕ) (p : Fin (n + 1) → ℝ), StrictMono p ∧ p 0 = 0 ∧ p (Fin.last n) = 1 ∧
        (∀ i, IsDyadic (p i)) ∧
        ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
          g t = g (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc)) :
    (∀ t ∉ Set.Icc (0 : ℝ) 1, (f * g) t = t) ∧
      ∃ (n : ℕ) (p : Fin (n + 1) → ℝ), StrictMono p ∧ p 0 = 0 ∧ p (Fin.last n) = 1 ∧
        (∀ i, IsDyadic (p i)) ∧
        ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
          (f * g) t = (f * g) (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc) := by
  have hgi := symm_mem_carrier hg
  obtain ⟨hf0, n, p, hp, hp0, hp1, hpd, hfs⟩ := hf
  obtain ⟨hg0, m, q, hq, hq0, hq1, hqd, hgs⟩ := hg
  refine ⟨fun t ht ↦ by rw [RelIso.mul_apply, hg0 t ht, hf0 t ht], ?_⟩
  -- The breakpoints of `f * g`: those of `g`, and the preimages under `g` of those of `f`.
  obtain ⟨S, hS⟩ : ∃ S : Finset ℝ, ∀ x, x ∈ S ↔ (∃ j, q j = x) ∨ ∃ i, g.symm (p i) = x :=
    ⟨Finset.univ.image q ∪ Finset.univ.image (fun i ↦ g.symm (p i)), fun x ↦ by simp⟩
  have hq01 : ∀ j, q j ∈ Set.Icc (0 : ℝ) 1 := fun j ↦
    ⟨hq0.ge.trans (hq.monotone (Fin.zero_le j)), (hq.monotone (Fin.le_last j)).trans hq1.le⟩
  have hp01 : ∀ i, p i ∈ Set.Icc (0 : ℝ) 1 := fun i ↦
    ⟨hp0.ge.trans (hp.monotone (Fin.zero_le i)), (hp.monotone (Fin.le_last i)).trans hp1.le⟩
  have hS01 : ∀ x ∈ S, x ∈ Set.Icc (0 : ℝ) 1 := by
    intro x hx
    obtain ⟨j, rfl⟩ | ⟨i, rfl⟩ := (hS x).mp hx
    · exact hq01 j
    · exact apply_mem_Icc (symm_apply_eq_self hg0) (hp01 i)
  have hSd : ∀ x ∈ S, IsDyadic x := by
    intro x hx
    obtain ⟨j, rfl⟩ | ⟨i, rfl⟩ := (hS x).mp hx
    · exact hqd j
    · exact isDyadic_apply hgi (hpd i)
  have h0S : (0 : ℝ) ∈ S := (hS 0).mpr (Or.inl ⟨0, hq0⟩)
  have h1S : (1 : ℝ) ∈ S := (hS 1).mpr (Or.inl ⟨Fin.last m, hq1⟩)
  obtain ⟨N, hN⟩ : ∃ N, S.card = N + 1 :=
    Nat.exists_eq_succ_of_ne_zero (Finset.card_ne_zero.mpr ⟨0, h0S⟩)
  obtain ⟨r, hr, hrS⟩ : ∃ r : Fin (N + 1) → ℝ, StrictMono r ∧ ∀ x, x ∈ S ↔ ∃ j, r j = x :=
    ⟨S.orderEmbOfFin hN, (S.orderEmbOfFin hN).strictMono, fun x ↦ by
      rw [← Finset.mem_coe, ← S.range_orderEmbOfFin hN, Set.mem_range]⟩
  have hrS' : ∀ j, r j ∈ S := fun j ↦ (hrS _).mpr ⟨j, rfl⟩
  refine ⟨N, r, hr, ?_, ?_, fun i ↦ hSd _ (hrS' i), fun i ↦ ?_⟩
  · obtain ⟨j, hj⟩ := (hrS 0).mp h0S
    exact le_antisymm ((hr.monotone (Fin.zero_le j)).trans hj.le) (hS01 _ (hrS' 0)).1
  · obtain ⟨j, hj⟩ := (hrS 1).mp h1S
    exact le_antisymm (hS01 _ (hrS' _)).2 (hj.ge.trans (hr.monotone (Fin.le_last j)))
  · have hab : r i.castSucc < r i.succ := hr Fin.castSucc_lt_succ
    have ha := hS01 _ (hrS' i.castSucc)
    have hb := hS01 _ (hrS' i.succ)
    have gap : ∀ x ∈ S, x ≤ r i.castSucc ∨ r i.succ ≤ x := by
      intro x hx
      obtain ⟨j, rfl⟩ := (hrS x).mp hx
      rcases le_or_gt j i.castSucc with h | h
      · exact Or.inl (hr.monotone h)
      · exact Or.inr (hr.monotone (Fin.castSucc_lt_iff_succ_le.mp h))
    obtain ⟨k', hk'⟩ := exists_zpow_affine hgs (hq0.le.trans ha.1) hab (hb.2.trans hq1.ge)
      fun j ↦ gap _ ((hS _).mpr (Or.inl ⟨j, rfl⟩))
    obtain ⟨k, hk⟩ := exists_zpow_affine hfs (hp0.le.trans (apply_mem_Icc hg0 ha).1)
      (g.strictMono hab) ((apply_mem_Icc hg0 hb).2.trans hp1.ge)
      fun j ↦ (gap _ ((hS _).mpr (Or.inr ⟨j, rfl⟩))).imp g.symm_apply_le.mp g.le_symm_apply.mp
    refine ⟨k + k', fun t ht ↦ ?_⟩
    rw [RelIso.mul_apply, RelIso.mul_apply, hk (g t) ⟨g.monotone ht.1, g.monotone ht.2⟩,
      hk' t ht, zpow_add₀ two_ne_zero]
    ring

/-- Thompson's group `F`: the order automorphisms of the line that are the identity outside
`[0, 1]` and piecewise linear on it, with dyadic breakpoints and slopes powers of `2` (§1.1). -/
def ThompsonF : Subgroup (ℝ ≃o ℝ) where
  carrier := {f | (∀ t ∉ Set.Icc (0 : ℝ) 1, f t = t) ∧
    ∃ (n : ℕ) (p : Fin (n + 1) → ℝ), StrictMono p ∧ p 0 = 0 ∧ p (Fin.last n) = 1 ∧
      (∀ i, IsDyadic (p i)) ∧
      ∀ i : Fin n, ∃ k : ℤ, ∀ t ∈ Set.Icc (p i.castSucc) (p i.succ),
        f t = f (p i.castSucc) + (2 : ℝ) ^ k * (t - p i.castSucc)}
  mul_mem' := mul_mem_carrier
  one_mem' := ⟨fun _ _ ↦ rfl, 1, fun i ↦ (i : ℕ), Nat.strictMono_cast.comp Fin.val_strictMono,
    by simp, by simp, fun i ↦ ⟨(i : ℕ), 0, by simp⟩, fun _ ↦ ⟨0, fun _ _ ↦ by simp⟩⟩
  inv_mem' := symm_mem_carrier

/-- The values of `x₀` on `[0, 1]` (conventions). -/
noncomputable def x0Fun (t : ℝ) : ℝ :=
  if t ≤ 1 / 2 then t / 2 else if t ≤ 3 / 4 then t - 1 / 4 else 2 * t - 1

/-- The values of `x₁` on `[0, 1]`: the copy of `x₀` on `[1/2, 1]` (conventions). -/
noncomputable def x1Fun (t : ℝ) : ℝ :=
  if t ≤ 1 / 2 then t else (1 + x0Fun (2 * t - 1)) / 2

/-- The sequence `a, b, a⁻¹ b a, a⁻² b a², …` in a group: for the generators `x₀`, `x₁` of `F` its
terms are the generators `xₙ`, by the first formula of §1.2. -/
def thompsonSeq {G : Type*} [Group G] (a b : G) : ℕ → G
  | 0 => a
  | n + 1 => a⁻¹ ^ n * b * a ^ n

/-- The relations `xₖ⁻¹ xₙ xₖ = xₙ₊₁` for `k < n` (§1.2). -/
theorem exists_inv_mul_mul_eq :
    ∃ x₀ x₁ : ThompsonF, (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₀ : ℝ ≃o ℝ) t = x0Fun t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₁ : ℝ ≃o ℝ) t = x1Fun t) ∧
      ∀ k n : ℕ, k < n → (thompsonSeq x₀ x₁ k)⁻¹ * thompsonSeq x₀ x₁ n * thompsonSeq x₀ x₁ k =
        thompsonSeq x₀ x₁ (n + 1) := by
  sorry

/-! ## Layer 2: tree pairs -/

/-- `F` is generated by `x₀` and `x₁` (§2.3). -/
theorem exists_closure_eq_top :
    ∃ x₀ x₁ : ThompsonF, (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₀ : ℝ ≃o ℝ) t = x0Fun t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₁ : ℝ ≃o ℝ) t = x1Fun t) ∧
      Subgroup.closure {x₀, x₁} = ⊤ := by
  sorry

/-! ## Layer 3: presentations and the normal form -/

/-- The relators `yₖ⁻¹ yₙ yₖ yₙ₊₁⁻¹`, `k < n`, on the generators `yₙ = of n` (§3.1). -/
def infiniteRelators : Set (FreeGroup ℕ) :=
  {r | ∃ k n : ℕ, k < n ∧
    r = (FreeGroup.of k)⁻¹ * FreeGroup.of n * FreeGroup.of k * (FreeGroup.of (n + 1))⁻¹}

/-- `F` is presented by the generators `xₙ` and the relations of §1.2 (§3.1). -/
theorem exists_presentedGroup_infiniteRelators_mulEquiv :
    ∃ x₀ x₁ : ThompsonF, (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₀ : ℝ ≃o ℝ) t = x0Fun t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₁ : ℝ ≃o ℝ) t = x1Fun t) ∧
      ∃ e : PresentedGroup infiniteRelators ≃* ThompsonF,
        ∀ n, e (PresentedGroup.of n) = thompsonSeq x₀ x₁ n := by
  sorry

/-- The normal form (§3.1): every element `g ≠ 1` of `F` is
`x₀ ^ b₀ ⋯ xₙ ^ bₙ * xₙ⁻¹ ^ aₙ ⋯ x₀⁻¹ ^ a₀` for exactly one `n` and exponents `a`, `b` such that
exactly one of `aₙ`, `bₙ` is nonzero and, whenever `aᵢ` and `bᵢ` are both nonzero, `aᵢ₊₁` or
`bᵢ₊₁` is nonzero. -/
theorem exists_normalForm_unique :
    ∃ x₀ x₁ : ThompsonF, (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₀ : ℝ ≃o ℝ) t = x0Fun t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₁ : ℝ ≃o ℝ) t = x1Fun t) ∧
      ∀ g : ThompsonF, g ≠ 1 →
        ∃! nab : Σ n : ℕ, (Fin (n + 1) → ℕ) × (Fin (n + 1) → ℕ),
          ((nab.2.1 (Fin.last nab.1) = 0) ≠ (nab.2.2 (Fin.last nab.1) = 0)) ∧
          (∀ i : Fin nab.1, nab.2.1 i.castSucc ≠ 0 → nab.2.2 i.castSucc ≠ 0 →
            nab.2.1 i.succ ≠ 0 ∨ nab.2.2 i.succ ≠ 0) ∧
          g = (List.ofFn fun i : Fin (nab.1 + 1) ↦ thompsonSeq x₀ x₁ i ^ nab.2.2 i).prod *
            (List.ofFn fun i : Fin (nab.1 + 1) ↦
              (thompsonSeq x₀ x₁ i.rev)⁻¹ ^ nab.2.1 i.rev).prod := by
  sorry

open scoped commutatorElement in
/-- The two relators `⁅u v⁻¹, u⁻¹ v u⁆` and `⁅u v⁻¹, u⁻² v u²⁆` on `u = of 0`, `v = of 1`
(§3.2). -/
def twoRelators : Set (FreeGroup (Fin 2)) :=
  let u : FreeGroup (Fin 2) := FreeGroup.of 0
  let v : FreeGroup (Fin 2) := FreeGroup.of 1
  {⁅u * v⁻¹, u⁻¹ * v * u⁆, ⁅u * v⁻¹, u⁻¹ ^ 2 * v * u ^ 2⁆}

/-- `F` is presented by `x₀`, `x₁` and the two relators of §3.2 (cannonFloydParry96,
Theorem 3.4). -/
theorem exists_presentedGroup_twoRelators_mulEquiv :
    ∃ x₀ x₁ : ThompsonF, (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₀ : ℝ ≃o ℝ) t = x0Fun t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₁ : ℝ ≃o ℝ) t = x1Fun t) ∧
      ∃ e : PresentedGroup twoRelators ≃* ThompsonF,
        e (PresentedGroup.of 0) = x₀ ∧ e (PresentedGroup.of 1) = x₁ := by
  sorry

/-- `F` is finitely presented (§3.2). -/
theorem isFinitelyPresented : Group.IsFinitelyPresented ThompsonF := by
  sorry

/-! ## Layer 4: structure -/

/-- The abelianization of `F` is `ℤ × ℤ` (§4.1). -/
theorem nonempty_abelianization_mulEquiv :
    Nonempty (Group.Abelianization ThompsonF ≃* Multiplicative (ℤ × ℤ)) := by
  sorry

/-- `F` is torsion-free (§4.3). -/
theorem isTorsionFree : IsMulTorsionFree ThompsonF := by
  sorry

/-- `F` contains free abelian groups of every finite rank (§4.3). -/
theorem exists_injective_hom_pi_int (n : ℕ) :
    ∃ φ : Multiplicative (Fin n → ℤ) →* ThompsonF, Function.Injective φ := by
  sorry

/-- The restricted wreath product of `ℤ` by `ℤ`: the subgroup of Mathlib's regular wreath
product `Multiplicative ℤ ≀ᵣ Multiplicative ℤ` generated by the lamp at `0` (the element whose
`left` is `ofAdd 1` at `1 = ofAdd 0` and `1` elsewhere, and whose `right` is `1`) and the shift
`inl (ofAdd 1)`. Its elements are those whose `left` has finite support (§4.3). -/
def restrictedWreathIntInt : Subgroup (Multiplicative ℤ ≀ᵣ Multiplicative ℤ) :=
  Subgroup.closure {⟨Pi.mulSingle 1 (Multiplicative.ofAdd 1), 1⟩,
    RegularWreathProduct.inl (Multiplicative.ofAdd 1)}

/-- `F` contains the restricted wreath product of `ℤ` by `ℤ` (§4.3). -/
theorem exists_injective_hom_restrictedWreathIntInt :
    ∃ φ : restrictedWreathIntInt →* ThompsonF, Function.Injective φ := by
  sorry

/-- Every nontrivial normal subgroup of `F` contains the commutator subgroup (§4.4). -/
theorem commutator_le_of_normal (N : Subgroup ThompsonF) [N.Normal] (hN : N ≠ ⊥) :
    commutator ThompsonF ≤ N := by
  sorry

/-- The commutator subgroup of `F` is simple (§4.4). -/
theorem isSimpleGroup_commutator : IsSimpleGroup (commutator ThompsonF) := by
  sorry

/-- `F` has no free subgroup of rank two (§4.4). -/
theorem not_injective_freeGroup_hom (φ : FreeGroup (Fin 2) →* ThompsonF) :
    ¬Function.Injective φ := by
  sorry

open scoped Pointwise in
/-- `F` has exponential growth: for some `c > 1` and every `n`, at least `c ^ n` elements of `F`
are products of `n` factors from `1`, `x₀`, `x₀⁻¹`, `x₁`, `x₁⁻¹` (§4.5). -/
theorem exists_one_lt_pow_le_ncard :
    ∃ x₀ x₁ : ThompsonF, (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₀ : ℝ ≃o ℝ) t = x0Fun t) ∧
      (∀ t ∈ Set.Icc (0 : ℝ) 1, (x₁ : ℝ ≃o ℝ) t = x1Fun t) ∧
      ∃ c : ℝ, 1 < c ∧
        ∀ n : ℕ, c ^ n ≤ ((({1, x₀, x₀⁻¹, x₁, x₁⁻¹} : Set ThompsonF) ^ n).ncard : ℝ) := by
  sorry

/-- A group is hyperbolic when, for some finite generating family `P` and some `δ`, the word
metric `d g h = P.wordLength (g⁻¹ * h)` satisfies Gromov's four-point condition
`d x z + d w y ≤ max (d x y + d w z) (d y z + d w x) + 2 δ`
(CoarseGeometryOfGroupsDictionary §4.1). -/
def IsHyperbolicGroup (G : Type*) [Group G] : Prop :=
  ∃ (n : ℕ) (P : Group.Generators G (Fin n)) (δ : ℝ), ∀ w x y z : G,
    ((P.wordLength (x⁻¹ * z) + P.wordLength (w⁻¹ * y) : ℕ) : ℝ) ≤
      max ((P.wordLength (x⁻¹ * y) + P.wordLength (w⁻¹ * z) : ℕ) : ℝ)
        ((P.wordLength (y⁻¹ * z) + P.wordLength (w⁻¹ * x) : ℕ) : ℝ) + 2 * δ

/-- `F` is not hyperbolic (§4.5). -/
theorem not_isHyperbolicGroup : ¬IsHyperbolicGroup ThompsonF := by
  sorry

end TauCetiRoadmap.ThompsonGroupF
