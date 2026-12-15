import Mathlib
import TauCeti.ConsumerTheoryDuality.Marshallian
import TauCeti.Analysis.Convex.StdSimplex.ProbabilitySimplex
import TauCeti.Analysis.Convex.KakutaniFixedPoint
import TauCeti.Topology.Semicontinuity.Hemicontinuity

/-!
# General equilibrium theory: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, together with the few definitions they
need; every definition has a real body. Every headline theorem of the README is statable at the
pins and is stated here. Four are targets, with `sorry`: 3.1, 4.3, 5.3 and 5.4. The others
are proved here: 2.1 from Tau Ceti's Kakutani theorem, 3.2 from 3.1, 4.1 from Tau Ceti's consumer
theory, and 4.2 and 5.2 from the definitions. The README's routes, Checks and
worked examples are not restated.

An exchange economy has a finite type `ι` of consumers and `ℓ` goods. A bundle is
`x : Fin ℓ → ℝ` with the pointwise order, and the consumption set is the orthant `0 ≤ x`.
Consumer `i` has a utility `u i : (Fin ℓ → ℝ) → ℝ`, of which only the values on the orthant
enter, and an endowment `ω i`; prices are vectors `p : Fin ℓ → ℝ`, and the income of `i` at `p`
is `p ⬝ᵥ ω i`. The budget set `budgetSet`, local nonsatiation `LocallyNonsatiated` and the
Marshallian demand `marshallianDemand` are Tau Ceti's, in the namespace
`TauCeti.ConsumerTheoryDuality`, and prices are normalized to Tau Ceti's probability simplex
`TauCeti.simplex (Fin ℓ)`.
-/

noncomputable section

open Matrix Set Filter Topology TauCeti TauCeti.ConsumerTheoryDuality

namespace TauCetiRoadmap.GeneralEquilibriumTheory

variable {ℓ : ℕ}

/-! ## Layer 1: exchange economies and equilibrium notions -/

/-- 1.1 Strict quasiconcavity on the orthant: the utility of a proper convex combination of two
distinct nonnegative bundles exceeds the smaller of their utilities. -/
def IsStrictlyQuasiconcave (u : (Fin ℓ → ℝ) → ℝ) : Prop :=
  ∀ x, 0 ≤ x → ∀ y, 0 ≤ y → x ≠ y → ∀ a b : ℝ, 0 < a → 0 < b → a + b = 1 →
    min (u x) (u y) < u (a • x + b • y)

section Economy

variable {ι : Type*} [Fintype ι]

/-- 1.2 An allocation of the endowments `ω`: nonnegative bundles whose sum is the total
endowment. -/
def IsAllocation (ω x : ι → Fin ℓ → ℝ) : Prop :=
  (∀ i, 0 ≤ x i) ∧ ∑ i, x i = ∑ i, ω i

/-- 1.2 Pareto optimality: `x` is an allocation, and no allocation gives every consumer at least
her utility at `x` and some consumer more. -/
def IsParetoOptimal (u : ι → (Fin ℓ → ℝ) → ℝ) (ω x : ι → Fin ℓ → ℝ) : Prop :=
  IsAllocation ω x ∧
    ¬∃ y, IsAllocation ω y ∧ (∀ i, u i (x i) ≤ u i (y i)) ∧ ∃ i, u i (x i) < u i (y i)

/-- 1.3 A Walrasian equilibrium `(p, x)`: every consumer's bundle is in her Marshallian demand at
the prices `p` and the income `p ⬝ᵥ ω i`, and the markets clear exactly. -/
def IsWalrasianEquilibrium (u : ι → (Fin ℓ → ℝ) → ℝ) (ω : ι → Fin ℓ → ℝ) (p : Fin ℓ → ℝ)
    (x : ι → Fin ℓ → ℝ) : Prop :=
  (∀ i, x i ∈ marshallianDemand (u i) p (p ⬝ᵥ ω i)) ∧ ∑ i, x i = ∑ i, ω i

/-- 1.3 A free-disposal equilibrium `(p, x)`: every bundle is demanded, and total demand is at
most the total endowment. -/
def IsFreeDisposalEquilibrium (u : ι → (Fin ℓ → ℝ) → ℝ) (ω : ι → Fin ℓ → ℝ) (p : Fin ℓ → ℝ)
    (x : ι → Fin ℓ → ℝ) : Prop :=
  (∀ i, x i ∈ marshallianDemand (u i) p (p ⬝ᵥ ω i)) ∧ ∑ i, x i ≤ ∑ i, ω i

/-- 1.3 A quasi-equilibrium `(p, x)`: `p ≠ 0`, `x` is an allocation, every bundle is affordable,
and every bundle at least as good as `x i` costs at least as much as `x i`. -/
def IsQuasiEquilibrium (u : ι → (Fin ℓ → ℝ) → ℝ) (ω : ι → Fin ℓ → ℝ) (p : Fin ℓ → ℝ)
    (x : ι → Fin ℓ → ℝ) : Prop :=
  p ≠ 0 ∧ IsAllocation ω x ∧
    ∀ i, x i ∈ budgetSet p (p ⬝ᵥ ω i) ∧ ∀ y, 0 ≤ y → u i (x i) ≤ u i y → p ⬝ᵥ x i ≤ p ⬝ᵥ y

/-! ## Layer 2: the Gale–Nikaido–Debreu lemma -/

/-- 2.1 **The Gale–Nikaido–Debreu lemma.** Let `ℓ ≥ 1` and let `ζ` be upper hemicontinuous on
the price simplex with nonempty, convex and compact values there, satisfying Walras' law in the
weak form `p ⬝ᵥ z ≤ 0` for every `z ∈ ζ p`. Then some price `p` in the simplex has some `z ∈ ζ p`
with `z ≤ 0`. -/
theorem gale_nikaido_debreu (hℓ : 0 < ℓ) {ζ : (Fin ℓ → ℝ) → Set (Fin ℓ → ℝ)}
    (huhc : UpperHemicontinuousOn ζ (simplex (Fin ℓ)))
    (hne : ∀ p ∈ simplex (Fin ℓ), (ζ p).Nonempty) (hconv : ∀ p ∈ simplex (Fin ℓ), Convex ℝ (ζ p))
    (hcpt : ∀ p ∈ simplex (Fin ℓ), IsCompact (ζ p))
    (hwalras : ∀ p ∈ simplex (Fin ℓ), ∀ z ∈ ζ p, p ⬝ᵥ z ≤ 0) :
    ∃ p ∈ simplex (Fin ℓ), ∃ z ∈ ζ p, z ≤ 0 := by
  classical
  have : Nonempty (Fin ℓ) := ⟨⟨0, hℓ⟩⟩
  set Δ := simplex (Fin ℓ)
  have hΔ : IsCompact Δ := isCompact_simplex _
  obtain ⟨R, hR⟩ := (hΔ.biUnion_of_upperHemicontinuousOn huhc hcpt).isBounded.subset_closedBall 0
  obtain ⟨p₀, hp₀⟩ : Δ.Nonempty := simplex_nonempty _
  obtain ⟨z₀, hz₀⟩ := hne p₀ hp₀
  -- The set of price responses to `z`, and the graph of `ζ` over the simplex.
  set A : (Fin ℓ → ℝ) → Set (Fin ℓ → ℝ) := fun z => {q | q ∈ Δ ∧ ∀ q' ∈ Δ, q' ⬝ᵥ z ≤ q ⬝ᵥ z}
  set G : Set ((Fin ℓ → ℝ) × (Fin ℓ → ℝ)) := {a | a.1 ∈ Δ ∧ a.2 ∈ ζ a.1}
  have hG : IsClosed G := by
    refine isClosed_of_closure_subset fun a ha => ?_
    have key : ∀ ε > 0, ∃ b ∈ G, dist b.1 a.1 < ε ∧ dist b.2 a.2 < ε := fun ε hε => by
      obtain ⟨b, hb, hd⟩ := Metric.mem_closure_iff.1 ha ε hε
      rw [dist_comm, Prod.dist_eq, max_lt_iff] at hd
      exact ⟨b, hb, hd⟩
    have h1 : a.1 ∈ Δ := hΔ.isClosed.closure_subset_iff.2 subset_rfl <|
      Metric.mem_closure_iff.2 fun ε hε => by
        obtain ⟨b, hb, h, -⟩ := key ε hε
        exact ⟨b.1, hb.1, by rwa [dist_comm]⟩
    refine ⟨h1, (hcpt _ h1).isClosed.closure_subset <| Metric.mem_closure_iff.2 fun ε hε => ?_⟩
    obtain ⟨w, hw, hwd⟩ := (huhc.frequently a.1 h1 (Metric.closedBall a.2 (ε / 2))
      Metric.isClosed_closedBall (Filter.frequently_iff.2 fun {U} hU => by
        obtain ⟨δ, hδ, hδU⟩ := Metric.mem_nhdsWithin_iff.1 hU
        obtain ⟨b, hb, hb1, hb2⟩ := key (min δ (ε / 2)) (lt_min hδ (half_pos hε))
        exact ⟨b.1, hδU ⟨Metric.mem_ball.2 (hb1.trans_le (min_le_left _ _)), hb.1⟩,
          b.2, hb.2, Metric.mem_closedBall.2 (hb2.le.trans (min_le_right _ _))⟩))
    exact ⟨w, hw, by
      rw [dist_comm]
      exact (Metric.mem_closedBall.1 hwd).trans_lt (half_lt_self hε)⟩
  obtain ⟨⟨p, z⟩, ⟨hp, -⟩, ⟨hpA, hz⟩⟩ := kakutani_fixedPoint (K := Δ ×ˢ Metric.closedBall 0 R)
    (φ := fun a => A a.2 ×ˢ ζ a.1) (hΔ.prod (isCompact_closedBall 0 R))
    ((convex_simplex _).prod (convex_closedBall 0 R)) ⟨(p₀, z₀), hp₀, hR (mem_biUnion hp₀ hz₀)⟩
    (fun a ha => by
      obtain ⟨q, hq, hmax⟩ := hΔ.exists_isMaxOn (simplex_nonempty _)
        (continuous_id.dotProduct continuous_const).continuousOn (f := fun q => q ⬝ᵥ a.2)
      exact Set.Nonempty.prod ⟨q, hq, fun q' hq' => hmax hq'⟩ (hne _ ha.1))
    (fun a ha b hb => ⟨hb.1.1, hR (mem_biUnion ha.1 hb.2)⟩)
    (fun a ha => Convex.prod (fun q₁ h₁ q₂ h₂ s t hs ht hst =>
      ⟨convex_simplex _ h₁.1 h₂.1 hs ht hst, fun q' hq' => by
        have e : q' ⬝ᵥ a.2 = s * (q' ⬝ᵥ a.2) + t * (q' ⬝ᵥ a.2) := by rw [← add_mul, hst, one_mul]
        simp only [add_dotProduct, smul_dotProduct, smul_eq_mul]
        nlinarith [mul_le_mul_of_nonneg_left (h₁.2 q' hq') hs,
          mul_le_mul_of_nonneg_left (h₂.2 q' hq') ht]⟩) (hconv _ ha.1))
    (by
      have hAc : IsClosed
          ({b : ((Fin ℓ → ℝ) × (Fin ℓ → ℝ)) × ((Fin ℓ → ℝ) × (Fin ℓ → ℝ)) | b.2.1 ∈ Δ} ∩
            ⋂ q' ∈ Δ, {b : ((Fin ℓ → ℝ) × (Fin ℓ → ℝ)) × ((Fin ℓ → ℝ) × (Fin ℓ → ℝ)) |
              q' ⬝ᵥ b.1.2 ≤ b.2.1 ⬝ᵥ b.1.2}) :=
        (hΔ.isClosed.preimage (continuous_fst.comp continuous_snd)).inter
          (isClosed_biInter fun q' _ => isClosed_le
            (continuous_const.dotProduct (continuous_snd.comp continuous_fst))
            ((continuous_fst.comp continuous_snd).dotProduct (continuous_snd.comp continuous_fst)))
      have hGc := hG.preimage (by fun_prop : Continuous
        fun b : ((Fin ℓ → ℝ) × (Fin ℓ → ℝ)) × ((Fin ℓ → ℝ) × (Fin ℓ → ℝ)) => (b.1.1, b.2.2))
      convert (((hΔ.prod (isCompact_closedBall 0 R)).isClosed.preimage continuous_fst).inter
        hAc).inter hGc using 1
      ext b
      simp only [mem_ofPred_eq, mem_prod, mem_inter_iff, mem_preimage, mem_iInter, G, A]
      tauto)
  refine ⟨p, hp, z, hz, fun k => ?_⟩
  have := hpA.2 (Pi.single k 1) (single_mem_simplex k)
  rw [single_dotProduct, one_mul] at this
  exact this.trans (hwalras p hp z hz)

/-! ## Layer 3: existence of equilibrium -/

/-- 3.1 Existence of a free-disposal equilibrium. If there is at least one consumer and every
utility is continuous, quasiconcave and locally nonsatiated on the orthant, and every endowment
has positive coordinates, then a free-disposal equilibrium exists at a price in the simplex. -/
theorem exists_isFreeDisposalEquilibrium [Nonempty ι] {u : ι → (Fin ℓ → ℝ) → ℝ}
    {ω : ι → Fin ℓ → ℝ} (hc : ∀ i, ContinuousOn (u i) (Set.Ici 0))
    (hq : ∀ i, QuasiconcaveOn ℝ (Set.Ici 0) (u i)) (hlns : ∀ i, LocallyNonsatiated (u i))
    (hω : ∀ i k, 0 < ω i k) :
    ∃ p ∈ simplex (Fin ℓ), ∃ x, IsFreeDisposalEquilibrium u ω p x := by
  sorry

/-- 3.2 **Existence of Walrasian equilibrium.** If there is at least one consumer and every
utility is continuous, quasiconcave, monotone and locally nonsatiated on the orthant, and every
endowment has positive coordinates, then a Walrasian equilibrium with exact market clearing
exists at a price in the simplex. -/
theorem exists_isWalrasianEquilibrium [Nonempty ι] {u : ι → (Fin ℓ → ℝ) → ℝ}
    {ω : ι → Fin ℓ → ℝ} (hc : ∀ i, ContinuousOn (u i) (Set.Ici 0))
    (hq : ∀ i, QuasiconcaveOn ℝ (Set.Ici 0) (u i)) (hm : ∀ i, MonotoneOn (u i) (Set.Ici 0))
    (hlns : ∀ i, LocallyNonsatiated (u i)) (hω : ∀ i k, 0 < ω i k) :
    ∃ p ∈ simplex (Fin ℓ), ∃ x, IsWalrasianEquilibrium u ω p x := by
  classical
  obtain ⟨p, hp, x, hx, hle⟩ := exists_isFreeDisposalEquilibrium hc hq hlns hω
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  -- Give the surplus `s`, which has value zero by budget exhaustion, to consumer `i₀`.
  set s := ∑ i, ω i - ∑ i, x i
  have hs : 0 ≤ s := sub_nonneg.2 hle
  have hps : p ⬝ᵥ s = 0 := by
    simp only [s, dotProduct_sub, dotProduct_sum,
      fun i => dotProduct_eq_of_mem_marshallianDemand (hlns i) (hx i), sub_self]
  have ht : ∀ i, 0 ≤ (Pi.single i₀ s : ι → Fin ℓ → ℝ) i ∧
      p ⬝ᵥ (Pi.single i₀ s : ι → Fin ℓ → ℝ) i = 0 := fun i => by
    by_cases hi : i = i₀
    · subst hi
      simpa using ⟨hs, hps⟩
    · simp [hi]
  refine ⟨p, hp, x + Pi.single i₀ s, fun i => ?_, ?_⟩
  · have hx0 := (hx i).1.1
    refine ⟨⟨add_nonneg hx0 (ht i).1, ?_⟩, fun y hy => ((hx i).2 hy).trans
      (hm i hx0 (add_nonneg hx0 (ht i).1) (le_add_of_nonneg_right (ht i).1))⟩
    simpa [dotProduct_add, (ht i).2] using (hx i).1.2
  · simp only [Pi.add_apply, Finset.sum_add_distrib, Finset.sum_pi_single', Finset.mem_univ,
      ite_true, s, add_sub_cancel]

/-! ## Layer 4: the welfare theorems -/

/-- 4.1 **The first welfare theorem.** If every utility is locally nonsatiated, the allocation of
a Walrasian equilibrium, at any price vector, is Pareto optimal. -/
theorem isParetoOptimal_of_isWalrasianEquilibrium {u : ι → (Fin ℓ → ℝ) → ℝ}
    {ω : ι → Fin ℓ → ℝ} {p : Fin ℓ → ℝ} {x : ι → Fin ℓ → ℝ}
    (hlns : ∀ i, LocallyNonsatiated (u i)) (h : IsWalrasianEquilibrium u ω p x) :
    IsParetoOptimal u ω x := by
  refine ⟨⟨fun i => (h.1 i).1.1, h.2⟩, ?_⟩
  rintro ⟨y, ⟨hy0, hysum⟩, hweak, i₀, hi₀⟩
  -- A bundle at least as good as a demanded one costs at least the income.
  have hge : ∀ i ∈ Finset.univ, p ⬝ᵥ ω i ≤ p ⬝ᵥ y i := fun i _ => by
    by_contra hlt
    obtain ⟨z, hz, hyz⟩ := (hlns i).exists_mem_budgetSet_lt (hy0 i) (not_le.1 hlt)
    exact ((hweak i).trans_lt hyz).not_ge ((h.1 i).2 hz)
  -- A strictly better bundle costs more than the income.
  have hgt : p ⬝ᵥ ω i₀ < p ⬝ᵥ y i₀ := by
    by_contra hle
    exact hi₀.not_ge ((h.1 i₀).2 ⟨hy0 i₀, not_lt.1 hle⟩)
  have hlt := Finset.sum_lt_sum hge ⟨i₀, Finset.mem_univ _, hgt⟩
  rw [← dotProduct_sum, ← dotProduct_sum, hysum] at hlt
  exact lt_irrefl _ hlt

/-- 4.2 The cheaper-point lemma. If every utility is continuous on the orthant, `(p, x)` is a
quasi-equilibrium and every consumer can afford a nonnegative bundle costing strictly less than
her income `p ⬝ᵥ ω i`, then `(p, x)` is a Walrasian equilibrium. -/
theorem isWalrasianEquilibrium_of_isQuasiEquilibrium {u : ι → (Fin ℓ → ℝ) → ℝ}
    {ω : ι → Fin ℓ → ℝ} {p : Fin ℓ → ℝ} {x : ι → Fin ℓ → ℝ}
    (hc : ∀ i, ContinuousOn (u i) (Set.Ici 0)) (h : IsQuasiEquilibrium u ω p x)
    (hcheap : ∀ i, ∃ y, 0 ≤ y ∧ p ⬝ᵥ y < p ⬝ᵥ ω i) :
    IsWalrasianEquilibrium u ω p x := by
  obtain ⟨-, ⟨-, hxsum⟩, hq⟩ := h
  -- The budget inequalities add up to an equality, so each bundle costs its whole income.
  have hsum : ∑ i, p ⬝ᵥ x i = ∑ i, p ⬝ᵥ ω i := by
    rw [← dotProduct_sum, ← dotProduct_sum, hxsum]
  have heq : ∀ i, p ⬝ᵥ x i = p ⬝ᵥ ω i := fun i =>
    (Finset.sum_eq_sum_iff_of_le fun i _ => (hq i).1.2).1 hsum i (Finset.mem_univ i)
  refine ⟨fun i => ⟨(hq i).1, fun y hy => ?_⟩, hxsum⟩
  by_contra hlt
  obtain ⟨w, hw0, hw⟩ := hcheap i
  -- Move the better bundle `y` slightly towards the cheaper bundle `w`.
  set g : ℝ → Fin ℓ → ℝ := fun t => (1 - t) • y + t • w with hg
  have hgI : MapsTo g (Icc 0 1) (Ici 0) := fun t ht => by
    simp only [hg, mem_Ici]
    exact add_nonneg (smul_nonneg (sub_nonneg.2 ht.2) hy.1) (smul_nonneg ht.1 hw0)
  have hcont : ContinuousWithinAt (u i ∘ g) (Icc 0 1) 0 :=
    ((hc i).comp (by fun_prop : Continuous g).continuousOn hgI) 0 ⟨le_rfl, zero_le_one⟩
  have hg0 : g 0 = y := by simp [hg]
  obtain ⟨t, ht, ht0, ht1⟩ : ∃ t, u i (x i) < u i (g t) ∧ 0 < t ∧ t ≤ 1 := by
    have hev := hcont.eventually (lt_mem_nhds (by simpa [hg0] using not_le.1 hlt))
    have hev' : ∀ᶠ t in 𝓝[Ioc 0 1] 0, u i (x i) < u i (g t) :=
      nhdsWithin_mono _ Ioc_subset_Icc_self hev
    have := left_nhdsWithin_Ioc_neBot (zero_lt_one' ℝ)
    obtain ⟨t, ht, htI⟩ := (hev'.and self_mem_nhdsWithin).exists
    exact ⟨t, ht, htI.1, htI.2⟩
  have hcost := (hq i).2 (g t) (hgI ⟨ht0.le, ht1⟩) ht.le
  have hlow : p ⬝ᵥ g t < p ⬝ᵥ x i := by
    simp only [hg, dotProduct_add, dotProduct_smul, smul_eq_mul, heq i]
    nlinarith [hy.2]
  exact hcost.not_gt hlow

/-- 4.3 **The second welfare theorem.** If there is at least one consumer and every utility is
continuous, quasiconcave and locally nonsatiated on the orthant, then every Pareto optimal
allocation `x` is a quasi-equilibrium of the economy whose endowments are `x` itself: some
`p ≠ 0` makes every bundle at least as good as `x i` cost at least `p ⬝ᵥ x i`. -/
theorem exists_isQuasiEquilibrium_of_isParetoOptimal [Nonempty ι] {u : ι → (Fin ℓ → ℝ) → ℝ}
    {ω x : ι → Fin ℓ → ℝ} (hc : ∀ i, ContinuousOn (u i) (Set.Ici 0))
    (hq : ∀ i, QuasiconcaveOn ℝ (Set.Ici 0) (u i)) (hlns : ∀ i, LocallyNonsatiated (u i))
    (hx : IsParetoOptimal u ω x) :
    ∃ p, IsQuasiEquilibrium u x p x := by
  sorry

/-! ## Layer 5: the core and replica economies -/

/-- 5.1 The core: `x` is an allocation, and no nonempty coalition `S` can give each of its members
a nonnegative bundle she strictly prefers to `x a`, using only the endowments of its members. -/
def IsInCore (u : ι → (Fin ℓ → ℝ) → ℝ) (ω x : ι → Fin ℓ → ℝ) : Prop :=
  IsAllocation ω x ∧
    ¬∃ S : Finset ι, S.Nonempty ∧ ∃ y : ι → Fin ℓ → ℝ, (∀ a ∈ S, 0 ≤ y a) ∧
      ∑ a ∈ S, y a = ∑ a ∈ S, ω a ∧ ∀ a ∈ S, u a (x a) < u a (y a)

/-- 5.1 The `n`-th replica of data indexed by types: the agent `(i, j)` of `ι × Fin n` is the
`j`-th copy of type `i` and receives the datum of type `i`. -/
def replica {α : Type*} (f : ι → α) (n : ℕ) : ι × Fin n → α :=
  fun a => f a.1

/-- 5.2 Walrasian allocations are in the core: the allocation of a Walrasian equilibrium, at any
price vector, is in the core, with no hypothesis on the utilities. -/
theorem isInCore_of_isWalrasianEquilibrium {u : ι → (Fin ℓ → ℝ) → ℝ} {ω : ι → Fin ℓ → ℝ}
    {p : Fin ℓ → ℝ} {x : ι → Fin ℓ → ℝ} (h : IsWalrasianEquilibrium u ω p x) :
    IsInCore u ω x := by
  refine ⟨⟨fun i => (h.1 i).1.1, h.2⟩, ?_⟩
  rintro ⟨S, hS, y, hy0, hsum, hgain⟩
  -- A strictly better bundle than a demanded one is not affordable.
  have hcost : ∀ a ∈ S, p ⬝ᵥ ω a < p ⬝ᵥ y a := fun a ha => by
    by_contra hle
    exact (hgain a ha).not_ge ((h.1 a).2 ⟨hy0 a ha, not_lt.1 hle⟩)
  have hlt := Finset.sum_lt_sum_of_nonempty hS hcost
  rw [← dotProduct_sum, ← dotProduct_sum, hsum] at hlt
  exact lt_irrefl _ hlt

/-- 5.3 **Equal treatment in the core of a replica economy.** If every utility is continuous,
strictly monotone and strictly quasiconcave on the orthant, then in every core allocation of the
`n`-th replica economy any two consumers of the same type receive the same bundle. -/
theorem replica_equal_treatment {u : ι → (Fin ℓ → ℝ) → ℝ} {ω : ι → Fin ℓ → ℝ} {n : ℕ}
    {x : ι × Fin n → Fin ℓ → ℝ} (hc : ∀ i, ContinuousOn (u i) (Set.Ici 0))
    (hsm : ∀ i, StrictMonoOn (u i) (Set.Ici 0)) (hsq : ∀ i, IsStrictlyQuasiconcave (u i))
    (hx : IsInCore (replica u n) (replica ω n) x) (i : ι) (j k : Fin n) :
    x (i, j) = x (i, k) := by
  sorry

/-- 5.4 **The Debreu–Scarf theorem.** Let `ℓ ≥ 1`, let every utility be continuous and strictly
monotone on the orthant, and let every endowment have positive coordinates. An assignment `x` of
bundles to types, given to every copy of its type, lies in the core of the `n`-th replica economy
for every `n ≥ 1` if and only if `x` is the allocation of a Walrasian equilibrium at some price
in the simplex. -/
theorem forall_replica_isInCore_iff (hℓ : 0 < ℓ) {u : ι → (Fin ℓ → ℝ) → ℝ}
    {ω : ι → Fin ℓ → ℝ} (hc : ∀ i, ContinuousOn (u i) (Set.Ici 0))
    (hsm : ∀ i, StrictMonoOn (u i) (Set.Ici 0)) (hω : ∀ i k, 0 < ω i k) (x : ι → Fin ℓ → ℝ) :
    (∀ n : ℕ, 0 < n → IsInCore (replica u n) (replica ω n) (replica x n)) ↔
      ∃ p ∈ simplex (Fin ℓ), IsWalrasianEquilibrium u ω p x := by
  sorry

end Economy

end TauCetiRoadmap.GeneralEquilibriumTheory
