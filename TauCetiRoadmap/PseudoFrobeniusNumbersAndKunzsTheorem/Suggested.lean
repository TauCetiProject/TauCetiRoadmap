import Mathlib
import TauCeti.NumberTheory.NumericalSemigroup.Symmetric
import TauCeti.RingTheory.IwanagaGorenstein
import TauCeti.RingTheory.SimpleModule.Socle

/-!
# Pseudo-Frobenius numbers and Kunz's theorem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, together with the definitions they
need; every definition has a real body. Every headline theorem of the README is statable at the
pins and is stated here. The targets 2.2, 2.3, 3.1, 4.1, 4.2 and 4.3 carry `sorry`. Sections
1.1–1.4, 2.1 and 3.2 are consequences of the Tau Ceti library and not targets: they are proved
here in full, with the step `exists_add_mem_pseudoFrobeniusSet` of 1.3. The README's routes and
Checks are not restated.

Numerical semigroups are additive submonoids `S` of `ℕ` with finite complement. The numerical
semigroup predicate, the genus, conductor, Frobenius number, multiplicity, Apéry sets and the
symmetry predicate are Tau Ceti's `AddSubmonoid.IsNumericalSemigroup`,
`AddSubmonoid.numericalGenus`, `AddSubmonoid.numericalConductor`,
`AddSubmonoid.numericalFrobenius`, `AddSubmonoid.numericalMultiplicity`,
`AddSubmonoid.aperySet` and `AddSubmonoid.IsSymmetricNumericalSemigroup`, from
`TauCeti/NumberTheory/NumericalSemigroup/{Basic,Apery,Symmetric}.lean`; they implement
ClassicalArithmeticCompletion §§4.14, 4.30 and 4.32.

This file adds four definitions: the pseudo-Frobenius set, the type, and the pseudo-symmetric
and irreducible predicates. The semigroup ring is Mathlib's
`AddMonoidAlgebra k S`; Gorenstein is Tau Ceti's `TauCeti.IsIwanagaGorenstein`, finite
self-injective dimension; the socle is Tau Ceti's `TauCeti.socle`.
-/

namespace TauCetiRoadmap.PseudoFrobeniusNumbersAndKunzsTheorem

section Definitions

variable (S : AddSubmonoid ℕ)

/-- 1.1: the **pseudo-Frobenius numbers** of `S`: the integers `x` outside `S` with `x + s ∈ S`
for every nonzero `s ∈ S`. Membership in `S` of an integer is membership in the image of `S`
under the cast `ℕ → ℤ`, so negative integers are never in `S`. -/
def pseudoFrobeniusSet : Set ℤ :=
  {x | x ∉ ((↑) : ℕ → ℤ) '' S ∧ ∀ s ∈ S, s ≠ 0 → x + s ∈ ((↑) : ℕ → ℤ) '' S}

/-- 1.1: the **type** of `S`: the number of its pseudo-Frobenius numbers. -/
noncomputable def numericalType : ℕ := (pseudoFrobeniusSet S).ncard

/-- 2.2: a numerical semigroup with conductor `C` is **pseudo-symmetric** if its Frobenius number
`F = C - 1` is even and `C - 1 - x ∈ S` for every gap `x` other than `F / 2`. -/
def IsPseudoSymmetricNumericalSemigroup : Prop :=
  S.IsNumericalSemigroup ∧ Even S.numericalFrobenius ∧
    ∀ x ∉ S, 2 * x = S.numericalConductor - 1 ∨ S.numericalConductor - 1 - x ∈ S

/-- 3.1: a numerical semigroup is **irreducible** if it is not the intersection of two submonoids
of `ℕ` that both contain it properly. -/
def IsIrreducibleNumericalSemigroup : Prop :=
  S.IsNumericalSemigroup ∧ ∀ T U : AddSubmonoid ℕ, S < T → S < U → T ⊓ U ≠ S

end Definitions

/-! ## Layer 1: pseudo-Frobenius numbers and the type -/

/-- 1.1 (Assi–García-Sánchez, Proposition 22; a consequence of Tau Ceti, proved in this file): for
`0 ≠ n ∈ S` the pseudo-Frobenius numbers are the numbers `w - n` with `w` maximal in the Apéry set
`Ap(S, n)` for the order `a ≤_S b ⇔ b - a ∈ S`. No finiteness of the complement is needed. -/
theorem pseudoFrobeniusSet_eq_image_maximal_aperySet {S : AddSubmonoid ℕ} {n : ℕ}
    (hn : n ∈ S) (hpos : n ≠ 0) :
    pseudoFrobeniusSet S = (fun w : ℕ => (w : ℤ) - n) ''
      {w | w ∈ S.aperySet n ∧ ∀ s ∈ S, w + s ∈ S.aperySet n → s = 0} := by
  ext x
  simp only [pseudoFrobeniusSet, Set.mem_ofPred_eq, Set.mem_image,
    AddSubmonoid.mem_aperySet_iff_sub_notMem]
  constructor
  · rintro ⟨hx, hs⟩
    obtain ⟨w, hw, hwx⟩ := hs n hn hpos
    refine ⟨w, ⟨⟨hw, fun hle hmem => hx ⟨w - n, hmem, by omega⟩⟩, fun s hsS hws => ?_⟩, by omega⟩
    by_contra h0
    obtain ⟨v, hv, hvx⟩ := hs s hsS h0
    exact hws.2 (by omega) (by rwa [show w + s - n = v by omega])
  · rintro ⟨w, ⟨⟨hw, hap⟩, hmax⟩, rfl⟩
    refine ⟨fun ⟨y, hy, hyx⟩ => hap (by omega) (by rwa [show w - n = y by omega]),
      fun s hsS h0 => ?_⟩
    by_contra hns
    have := hmax s hsS ⟨S.add_mem hw hsS, fun hle hmem => hns ⟨w + s - n, hmem, by omega⟩⟩
    exact h0 this

/-- 1.2 (Assi–García-Sánchez, §1 after the definition of `PF(S)`, and Corollary 24; a consequence
of Tau Ceti, proved here): the
pseudo-Frobenius set of a numerical semigroup is finite with greatest element the Frobenius
number, and for `S ≠ ℕ` the type is at most the multiplicity minus one. -/
theorem pseudoFrobeniusSet_finite_isGreatest_numericalType_le {S : AddSubmonoid ℕ}
    (h : S.IsNumericalSemigroup) :
    (pseudoFrobeniusSet S).Finite ∧ IsGreatest (pseudoFrobeniusSet S) S.numericalFrobenius ∧
      (S ≠ ⊤ → numericalType S ≤ S.numericalMultiplicity - 1) := by
  have hF := S.numericalFrobenius_add_one
  have hm := AddSubmonoid.numericalMultiplicity_mem h
  have hm0 := AddSubmonoid.numericalMultiplicity_pos h
  have hub : ∀ x ∈ pseudoFrobeniusSet S, x ≤ S.numericalFrobenius := by
    rintro x ⟨hx, -⟩
    by_contra hlt
    exact hx ⟨x.toNat, AddSubmonoid.mem_of_numericalConductor_le h (by omega), by omega⟩
  refine ⟨?_, ⟨⟨?_, fun s hs h0 => ⟨(S.numericalFrobenius + s).toNat,
    AddSubmonoid.mem_of_numericalConductor_le h (by omega), by omega⟩⟩, hub⟩, fun hS => ?_⟩
  · refine (Set.finite_Icc (-(S.numericalMultiplicity : ℤ)) S.numericalFrobenius).subset ?_
    intro x hx
    obtain ⟨y, -, hy⟩ := hx.2 _ hm hm0.ne'
    exact ⟨by omega, hub x hx⟩
  · rintro ⟨y, hy, hyF⟩
    exact AddSubmonoid.numericalConductor_sub_one_notMem (S := S) (by omega)
      (by rwa [show S.numericalConductor - 1 = y by omega])
  · have hcard := h.ncard_aperySet hm
    obtain ⟨w', hw', hw'0⟩ : ∃ w' ∈ S.aperySet S.numericalMultiplicity, w' ≠ 0 := by
      by_contra! hall
      have : S.aperySet S.numericalMultiplicity ⊆ {0} := fun w hw => hall w hw
      have h1 := Set.ncard_le_ncard this
      have h2 : S.numericalMultiplicity ≠ 1 := fun h1 => hS (eq_top_iff.mpr fun k _ => by
        simpa [h1] using S.nsmul_mem hm k)
      simp at h1; omega
    have hfin := (AddSubmonoid.finite_aperySet hm).sdiff (t := {0})
    have hsub : {w | w ∈ S.aperySet S.numericalMultiplicity ∧
        ∀ s ∈ S, w + s ∈ S.aperySet S.numericalMultiplicity → s = 0} ⊆
        S.aperySet S.numericalMultiplicity \ {0} := fun w ⟨hw, hmax⟩ => ⟨hw, fun hw0 =>
      hw'0 (hmax w' hw'.1 (by simpa [Set.mem_singleton_iff.mp hw0] using hw'))⟩
    rw [numericalType, pseudoFrobeniusSet_eq_image_maximal_aperySet hm hm0.ne']
    calc _ ≤ _ := Set.ncard_image_le (hfin.subset hsub)
      _ ≤ _ := Set.ncard_le_ncard hsub hfin
      _ = _ := by
        rw [Set.ncard_sdiff_singleton_of_mem (AddSubmonoid.zero_mem_aperySet hm0.ne'), hcard]

/-- 1.3 (proved in this file): every gap `x` of a numerical semigroup has some `s ∈ S` with `x + s`
pseudo-Frobenius: take `s ∈ S` largest with `x + s ∉ S`. -/
theorem exists_add_mem_pseudoFrobeniusSet {S : AddSubmonoid ℕ} (h : S.IsNumericalSemigroup)
    {x : ℕ} (hx : x ∉ S) : ∃ s ∈ S, ((x + s : ℕ) : ℤ) ∈ pseudoFrobeniusSet S := by
  classical
  have hP : ∃ k, ∀ s ∈ S, x + s ∉ S → s ≤ k :=
    ⟨S.numericalConductor, fun s _ hs =>
      (h.lt_numericalConductor_of_notMem hs).le.trans' (by omega)⟩
  have hex : ∃ s ∈ S, x + s ∉ S := ⟨0, S.zero_mem, by simpa using hx⟩
  obtain ⟨s, ⟨hs, hxs⟩, hmax⟩ : ∃ s, (s ∈ S ∧ x + s ∉ S) ∧ ∀ t, t ∈ S ∧ x + t ∉ S → t ≤ s := by
    obtain ⟨k, hk⟩ := hP
    obtain ⟨s₀, hs₀⟩ := hex
    exact ⟨Nat.findGreatest (fun s => s ∈ S ∧ x + s ∉ S) k,
      Nat.findGreatest_spec (P := fun s => s ∈ S ∧ x + s ∉ S) (hk _ hs₀.1 hs₀.2) hs₀,
      fun t ht => Nat.le_findGreatest (hk t ht.1 ht.2) ht⟩
  refine ⟨s, hs, fun ⟨y, hy, hyx⟩ => hxs (by rwa [show x + s = y by omega]), fun t ht ht0 => ?_⟩
  by_contra hn
  have := hmax (s + t) ⟨S.add_mem hs ht, fun hm => hn ⟨_, hm, by push_cast; ring⟩⟩
  omega

/-- 1.3 (Assi–García-Sánchez, Proposition 26; a consequence of Tau Ceti, proved in this file):
`g(S) ≤ t(S) · n(S)`, where `n(S)` counts the
elements of `S` below the conductor. -/
theorem numericalGenus_le_numericalType_mul {S : AddSubmonoid ℕ} (h : S.IsNumericalSemigroup) :
    S.numericalGenus ≤
      numericalType S * ((S : Set ℕ) ∩ Set.Iio S.numericalConductor).ncard := by
  unfold numericalType
  classical
  obtain ⟨hfin, ⟨-, hub⟩, -⟩ := pseudoFrobeniusSet_finite_isGreatest_numericalType_le h
  have hF := S.numericalFrobenius_add_one
  choose! c hc hcpf using fun x (hx : x ∈ S.numericalGaps) => exists_add_mem_pseudoFrobeniusSet h hx
  rw [← Set.ncard_prod, AddSubmonoid.numericalGenus]
  refine Set.ncard_le_ncard_of_injOn (fun x => (((x + c x : ℕ) : ℤ), c x)) (fun x hx => ⟨hcpf x hx,
    hc x hx, ?_⟩) (fun x hx y hy hxy => ?_) (hfin.prod ((Set.finite_Iio _).inter_of_right _))
  · have := hub (hcpf x hx); simp only [Set.mem_Iio]; omega
  · simp only [Prod.mk.injEq] at hxy; omega

/-- 1.4 (Nari, Proposition 2.2; a consequence of Tau Ceti, proved in this file):
`F(S) + t(S) ≤ 2 g(S)`. -/
theorem numericalFrobenius_add_numericalType_le {S : AddSubmonoid ℕ}
    (h : S.IsNumericalSemigroup) :
    S.numericalFrobenius + numericalType S ≤ 2 * (S.numericalGenus : ℤ) := by
  unfold numericalType
  obtain ⟨hfin, ⟨hFmem, hub⟩, -⟩ := pseudoFrobeniusSet_finite_isGreatest_numericalType_le h
  have hF := S.numericalFrobenius_add_one
  have hnC := S.ncard_inter_Iio_add_numericalGenus
  set N := (S : Set ℕ) ∩ Set.Iio S.numericalConductor
  have hNfin : N.Finite := (Set.finite_Iio _).inter_of_right _
  have hdisj : Disjoint (((↑) : ℕ → ℤ) '' N) (pseudoFrobeniusSet S \ {S.numericalFrobenius}) :=
    Set.disjoint_left.mpr fun z ⟨y, hy, hyz⟩ hz => hz.1.1 ⟨y, hy.1, hyz⟩
  have hcard := Set.ncard_union_eq hdisj (hNfin.image _) (hfin.sdiff)
  rw [Set.ncard_image_of_injective _ Nat.cast_injective,
    Set.ncard_sdiff_singleton_of_mem hFmem] at hcard
  have hle : (((↑) : ℕ → ℤ) '' N ∪ (pseudoFrobeniusSet S \ {S.numericalFrobenius})).ncard ≤
      S.numericalGenus := by
    refine Set.ncard_le_ncard_of_injOn (fun z => (S.numericalFrobenius - z).toNat) ?_
      (fun a ha b hb hab => ?_) h
    · rintro z (⟨y, ⟨hy, hyC⟩, rfl⟩ | ⟨hz, hzF⟩)
      · have := AddSubmonoid.numericalConductor_sub_one_sub_notMem hy hyC
        simp only [Set.mem_Iio] at hyC
        exact fun hm => this (by
          rwa [show S.numericalConductor - 1 - y = (S.numericalFrobenius - y).toNat by omega])
      · have hzle := hub hz
        refine fun hm => hFmem.1 ?_
        obtain ⟨w, hw, hwz⟩ := hz.2 _ hm (by simp at hzF; omega)
        exact ⟨w, hw, by omega⟩
    · have h1 : ∀ z ∈ (((↑) : ℕ → ℤ) '' N ∪ (pseudoFrobeniusSet S \ {S.numericalFrobenius})),
          z ≤ S.numericalFrobenius := by
        rintro z (⟨y, ⟨-, hyC⟩, rfl⟩ | ⟨hz, -⟩)
        · simp only [Set.mem_Iio] at hyC; omega
        · exact hub hz
      have := h1 a ha; have := h1 b hb; simp only at hab; omega
  have ht := (Set.ncard_pos hfin).mpr ⟨_, hFmem⟩
  omega

/-! ## Layer 2: symmetric, pseudo-symmetric and almost symmetric semigroups -/

/-- 2.1 (Assi–García-Sánchez, Corollary 48; a consequence of Tau Ceti, proved in this file): a
numerical semigroup is symmetric exactly when its only pseudo-Frobenius number is the Frobenius
number, exactly when its type is one. -/
theorem isSymmetric_iff_pseudoFrobeniusSet_eq_and_numericalType_eq_one {S : AddSubmonoid ℕ}
    (h : S.IsNumericalSemigroup) :
    (S.IsSymmetricNumericalSemigroup ↔ pseudoFrobeniusSet S = {S.numericalFrobenius}) ∧
      (S.IsSymmetricNumericalSemigroup ↔ numericalType S = 1) := by
  unfold numericalType
  obtain ⟨-, ⟨hFmem, -⟩, -⟩ := pseudoFrobeniusSet_finite_isGreatest_numericalType_le h
  have hF := S.numericalFrobenius_add_one
  have key : S.IsSymmetricNumericalSemigroup ↔ pseudoFrobeniusSet S = {S.numericalFrobenius} := by
    rw [AddSubmonoid.isSymmetricNumericalSemigroup_iff_forall_int]
    constructor
    · intro hsym
      refine Set.eq_singleton_iff_unique_mem.mpr ⟨hFmem, fun x hx => ?_⟩
      obtain ⟨y, hy, hyx⟩ := hsym x hx.1
      by_contra hne
      obtain ⟨z, hz, hzx⟩ := hx.2 y hy (by omega)
      exact hFmem.1 ⟨z, hz, by omega⟩
    · intro hPF x hx
      rcases lt_or_ge x 0 with hneg | hnn
      · exact ⟨(S.numericalFrobenius - x).toNat,
          AddSubmonoid.mem_of_numericalConductor_le h (by omega), by omega⟩
      · obtain ⟨s, hs, hpf⟩ :=
          exists_add_mem_pseudoFrobeniusSet h (x := x.toNat) fun hm => hx ⟨_, hm, by omega⟩
        rw [hPF, Set.mem_singleton_iff] at hpf
        exact ⟨s, hs, by push_cast at hpf; omega⟩
  refine ⟨key, key.trans ⟨fun h1 => by simp [h1], fun h1 => ?_⟩⟩
  obtain ⟨a, ha⟩ := Set.ncard_eq_one.mp h1
  rw [ha] at hFmem ⊢
  rw [Set.mem_singleton_iff.mp hFmem]

/-- 2.2 (Assi–García-Sánchez, Corollaries 44(ii) and 51): a numerical semigroup is
pseudo-symmetric exactly when `F` is even and `PF(S) = {F, F/2}`, exactly when `2g = F + 2`. -/
theorem isPseudoSymmetric_iff {S : AddSubmonoid ℕ} (h : S.IsNumericalSemigroup) :
    (IsPseudoSymmetricNumericalSemigroup S ↔
        Even S.numericalFrobenius ∧
          pseudoFrobeniusSet S = {S.numericalFrobenius, S.numericalFrobenius / 2}) ∧
      (IsPseudoSymmetricNumericalSemigroup S ↔
        2 * (S.numericalGenus : ℤ) = S.numericalFrobenius + 2) := by
  sorry

/-- 2.3 (Nari, Proposition-Definition 2.3 and Theorem 2.4): equality `2g = F + t` holds exactly
when every integer `x ∉ S` has `F - x ∈ S` or is pseudo-Frobenius, exactly when `F - f` is
pseudo-Frobenius for every pseudo-Frobenius `f ≠ F`. -/
theorem two_mul_numericalGenus_eq_iff {S : AddSubmonoid ℕ} (h : S.IsNumericalSemigroup) :
    (2 * (S.numericalGenus : ℤ) = S.numericalFrobenius + numericalType S ↔
        ∀ x : ℤ, x ∉ ((↑) : ℕ → ℤ) '' S →
          S.numericalFrobenius - x ∈ ((↑) : ℕ → ℤ) '' S ∨ x ∈ pseudoFrobeniusSet S) ∧
      (2 * (S.numericalGenus : ℤ) = S.numericalFrobenius + numericalType S ↔
        ∀ f ∈ pseudoFrobeniusSet S, f ≠ S.numericalFrobenius →
          S.numericalFrobenius - f ∈ pseudoFrobeniusSet S) := by
  sorry

/-! ## Layer 3: irreducible numerical semigroups -/

/-- 3.1 (Assi–García-Sánchez, Theorem 40 and Proposition 43): a numerical semigroup is
irreducible exactly when it is symmetric or pseudo-symmetric. -/
theorem isIrreducible_iff_isSymmetric_or_isPseudoSymmetric {S : AddSubmonoid ℕ}
    (h : S.IsNumericalSemigroup) :
    IsIrreducibleNumericalSemigroup S ↔
      S.IsSymmetricNumericalSemigroup ∨ IsPseudoSymmetricNumericalSemigroup S := by
  sorry

/-- 3.2 (Assi–García-Sánchez, Theorem 54; a consequence of Tau Ceti, proved in this file): every
numerical semigroup is the intersection of a finite set of irreducible numerical semigroups. -/
theorem exists_finset_isIrreducible_inf_eq {S : AddSubmonoid ℕ} (h : S.IsNumericalSemigroup) :
    ∃ T : Finset (AddSubmonoid ℕ),
      (∀ U ∈ T, IsIrreducibleNumericalSemigroup U) ∧ T.inf id = S := by
  classical
  induction hg : S.numericalGenus using Nat.strong_induction_on generalizing S with
  | _ g ih =>
  by_cases hirr : IsIrreducibleNumericalSemigroup S
  · exact ⟨{S}, by simpa using hirr, by simp⟩
  · simp only [IsIrreducibleNumericalSemigroup, h, true_and, not_forall, not_not] at hirr
    obtain ⟨T, U, hT, hU, hTU⟩ := hirr
    have hnum : ∀ V : AddSubmonoid ℕ, S < V → V.IsNumericalSemigroup ∧ V.numericalGenus < g :=
      fun V hV => ⟨h.subset (Set.compl_subset_compl.mpr hV.le), hg ▸ Set.ncard_lt_ncard
        (compl_lt_compl_iff_lt.mpr (SetLike.coe_ssubset_coe.mpr hV)) h⟩
    obtain ⟨A, hA, hAi⟩ := ih _ (hnum T hT).2 (hnum T hT).1 rfl
    obtain ⟨B, hB, hBi⟩ := ih _ (hnum U hU).2 (hnum U hU).1 rfl
    exact ⟨A ∪ B, fun V hV => (Finset.mem_union.mp hV).elim (hA V) (hB V),
      by rw [Finset.inf_union, hAi, hBi, hTU]⟩

/-! ## Layer 4: the semigroup ring and Kunz's theorem -/

/-- 4.1 (Proved here): for a field `k`, a submonoid `S` of `ℕ` and `0 ≠ n ∈ S`, the socle of
`k[S]/(tⁿ)` has `k`-dimension the type of `S`. Finiteness of the complement is not needed. -/
theorem finrank_socle_quotient_eq_numericalType (k : Type*) [Field k] {S : AddSubmonoid ℕ}
    {n : ℕ} (hn : n ∈ S) (hpos : n ≠ 0)
    (I : Ideal (AddMonoidAlgebra k S))
    (hI : I = Ideal.span {AddMonoidAlgebra.single (⟨n, hn⟩ : S) (1 : k)}) :
    Module.finrank k (TauCeti.socle (AddMonoidAlgebra k S ⧸ I) (AddMonoidAlgebra k S ⧸ I)) =
      numericalType S := by
  sorry

/-- 4.2 (Proved here): for a field `k`, a numerical semigroup `S` and `0 ≠ n ∈ S`, the ring
`k[S]/(tⁿ)` is self-injective exactly when `S` is symmetric. -/
theorem injective_quotient_iff_isSymmetric (k : Type*) [Field k] {S : AddSubmonoid ℕ}
    (h : S.IsNumericalSemigroup) {n : ℕ} (hn : n ∈ S) (hpos : n ≠ 0)
    (I : Ideal (AddMonoidAlgebra k S))
    (hI : I = Ideal.span {AddMonoidAlgebra.single (⟨n, hn⟩ : S) (1 : k)}) :
    Module.Injective (AddMonoidAlgebra k S ⧸ I) (AddMonoidAlgebra k S ⧸ I) ↔
      S.IsSymmetricNumericalSemigroup := by
  sorry

/-- 4.3 (Kunz's theorem, in the form proved here): for a field `k` and a numerical semigroup `S`,
the semigroup ring `k[S]` has finite self-injective dimension, that is, is Gorenstein, exactly
when `S` is symmetric. -/
theorem isIwanagaGorenstein_iff_isSymmetric (k : Type*) [Field k] {S : AddSubmonoid ℕ}
    (h : S.IsNumericalSemigroup) :
    TauCeti.IsIwanagaGorenstein (AddMonoidAlgebra k S) ↔ S.IsSymmetricNumericalSemigroup := by
  sorry

end TauCetiRoadmap.PseudoFrobeniusNumbersAndKunzsTheorem
