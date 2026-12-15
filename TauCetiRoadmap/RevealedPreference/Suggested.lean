import Mathlib
import TauCeti.ConsumerTheoryDuality.Marshallian
import TauCeti.ConsumerTheoryDuality.Slutsky

/-!
# Revealed preference: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems, Afriat's theorem (2.2) and Samuelson's theorem (3.2), against the pinned
Mathlib and Tau Ceti, each with `sorry`, together with the few definitions they need; every
definition has a real body. Every headline theorem of the README is statable at the pins and is
stated here. Richter's theorem (1.2) and Houthakker's theorem in Richter's form (1.3) are
consequences of Mathlib and not targets: they are proved here. The README's Checks and worked
examples are not restated.

A choice structure is a family of budgets `B : ι → Set α` with choices `c : ι → Set α`; budgets
may repeat and the family need not be closed under any operation. A preference is a relation
`R : α → α → Prop` that is total (`Std.Total R`) and transitive (`IsTrans α R`), as in
UtilityRepresentationTheorems. Commodity bundles and prices are vectors `Fin ℓ → ℝ`; budget
sets, local nonsatiation, Marshallian demand and the Slutsky matrix are Tau Ceti's
`TauCeti.ConsumerTheoryDuality.budgetSet`, `TauCeti.ConsumerTheoryDuality.LocallyNonsatiated`,
`TauCeti.ConsumerTheoryDuality.marshallianDemand` and `TauCeti.ConsumerTheoryDuality.slutskyMatrix`,
taken at the index type `Fin ℓ`. Derivatives are `fderiv`, which is `0` where the function is not
differentiable.
-/

noncomputable section

open Matrix TauCeti.ConsumerTheoryDuality

namespace TauCetiRoadmap.RevealedPreference

/-! ## Layer 1: choice structures and Richter's theorem -/

section Choice

variable {α ι : Type*}

/-- 1.1 Direct revealed preference: `x` is chosen from some budget that contains `y`. -/
def revealedPreferred (B c : ι → Set α) (x y : α) : Prop :=
  ∃ i, x ∈ c i ∧ y ∈ B i

/-- 1.1 Strict revealed preference: `x` is chosen from some budget that contains `y`, and `y` is
not chosen from it. -/
def strictlyRevealedPreferred (B c : ι → Set α) (x y : α) : Prop :=
  ∃ i, x ∈ c i ∧ y ∈ B i ∧ y ∉ c i

/-- 1.1 The relation `R` rationalizes the choice: each choice set is the set of `R`-greatest
elements of its budget. -/
def RationalizedBy (B c : ι → Set α) (R : α → α → Prop) : Prop :=
  ∀ i, c i = {x | x ∈ B i ∧ ∀ y ∈ B i, R x y}

/-- 1.1 Richter's congruence axiom: if `y` is chosen from a budget containing `x`, and `x` is
indirectly revealed preferred to `y`, then `x` is chosen from that budget too. -/
def SatisfiesCongruence (B c : ι → Set α) : Prop :=
  ∀ i, ∀ x ∈ B i, ∀ y ∈ c i, Relation.TransGen (revealedPreferred B c) x y → x ∈ c i

/-- 1.1 The strong axiom of revealed preference: the transitive closure of the strict revealed
preference is asymmetric. -/
def SatisfiesSARP (B c : ι → Set α) : Prop :=
  ∀ x y, Relation.TransGen (strictlyRevealedPreferred B c) x y →
    ¬Relation.TransGen (strictlyRevealedPreferred B c) y x

/-- 1.2 The alternatives with the order `a ≤ b` meaning that `b` is revealed preferred to `a`
through a chain of direct revelations of length zero or more. -/
private def RevealedOrder (_B _c : ι → Set α) : Type _ := α

/-- 1.2 The reflexive and transitive closure of the revealed preference, as a preorder. -/
private instance (B c : ι → Set α) : Preorder (RevealedOrder B c) where
  le x y := Relation.ReflTransGen (revealedPreferred B c) y x
  le_refl _ := Relation.ReflTransGen.refl
  le_trans _ _ _ h1 h2 := h2.trans h1

/-- 1.2 Richter's theorem. A choice with `c i ⊆ B i` and every choice set nonempty is
rationalized by a total preorder if and only if it satisfies the congruence axiom. -/
theorem exists_totalPreorder_rationalizedBy_iff_congruence {B c : ι → Set α}
    (hc : ∀ i, c i ⊆ B i) (hne : ∀ i, (c i).Nonempty) :
    (∃ R : α → α → Prop, Std.Total R ∧ IsTrans α R ∧ RationalizedBy B c R) ↔
      SatisfiesCongruence B c := by
  constructor
  · rintro ⟨R, -, hT, hR⟩ i x hx y hy hW
    have key : ∀ a b, Relation.TransGen (revealedPreferred B c) a b → R a b := by
      intro a b h
      induction h with
      | single h => obtain ⟨j, ha, hb⟩ := h; exact ((hR j).le ha).2 _ hb
      | tail _ h ih =>
        obtain ⟨j, ha, hb⟩ := h; exact hT.trans _ _ _ ih (((hR j).le ha).2 _ hb)
    rw [hR i] at hy ⊢
    exact ⟨hx, fun z hz => hT.trans _ _ _ (key _ _ hW) (hy.2 z hz)⟩
  · intro hC
    let f : RevealedOrder B c → LinearExtension (Antisymmetrization (RevealedOrder B c) (· ≤ ·)) :=
      fun a => toLinearExtension (toAntisymmetrization (· ≤ ·) a)
    have fmono : Monotone f := fun a b h =>
      toLinearExtension.monotone (toAntisymmetrization_le_toAntisymmetrization_iff.2 h)
    have fstrict : StrictMono f :=
      fun a b h => (toLinearExtension.monotone.strictMono_of_injective (fun _ _ h => h))
        (toAntisymmetrization_lt_toAntisymmetrization_iff.2 h)
    have rp_le : ∀ a b, revealedPreferred B c a b →
        (show RevealedOrder B c from b) ≤ (show RevealedOrder B c from a) :=
      fun a b h => Relation.ReflTransGen.single h
    refine ⟨fun x y => f (show RevealedOrder B c from y) ≤ f x, ⟨fun a b => le_total _ _⟩,
      ⟨fun a b d h1 h2 => h2.trans h1⟩, fun i => ?_⟩
    ext x
    refine ⟨fun hx => ⟨hc i hx, fun y hy => fmono (rp_le _ _ ⟨i, hx, hy⟩)⟩, ?_⟩
    rintro ⟨hxB, hbest⟩
    obtain ⟨y, hy⟩ := hne i
    have hyx : (show RevealedOrder B c from x) ≤ (show RevealedOrder B c from y) :=
      rp_le _ _ ⟨i, hy, hxB⟩
    by_cases hxy : (show RevealedOrder B c from y) ≤ (show RevealedOrder B c from x)
    · rcases Relation.ReflTransGen.cases_head hxy with h | ⟨z, h1, h2⟩
      · exact h ▸ hy
      · exact hC i x hxB y hy (Relation.TransGen.head' h1 h2)
    · exact absurd (hbest y (hc i hy)) (fstrict (lt_of_le_not_ge hyx hxy)).not_ge

/-- 1.3 For a choice whose choice sets are singletons, the congruence axiom is equivalent to the
strong axiom. -/
private theorem satisfiesCongruence_iff_sarp {B c : ι → Set α} (hsing : ∀ i, ∃ a, c i = {a}) :
    SatisfiesCongruence B c ↔ SatisfiesSARP B c := by
  have step : ∀ u v, revealedPreferred B c u v → u = v ∨ strictlyRevealedPreferred B c u v := by
    rintro u v ⟨i, hu, hv⟩
    obtain ⟨a, ha⟩ := hsing i
    by_cases hvc : v ∈ c i
    · left; rw [ha] at hu hvc; exact hu.trans hvc.symm
    · exact Or.inr ⟨i, hu, hv, hvc⟩
  have red : ∀ u v, Relation.TransGen (revealedPreferred B c) u v →
      Relation.ReflTransGen (strictlyRevealedPreferred B c) u v := by
    intro u v h
    induction h with
    | single h => rcases step _ _ h with rfl | h <;> [exact .refl; exact .single h]
    | tail _ h ih => rcases step _ _ h with rfl | h <;> [exact ih; exact ih.tail h]
  constructor
  · intro hC x y hxy hyx
    obtain ⟨u, ⟨i, hx, hu, hun⟩, hrest⟩ := Relation.TransGen.head'_iff.1 (hxy.trans hyx)
    rcases hrest.cases_head with rfl | ⟨z, h1, h2⟩
    · exact hun hx
    · exact hun (hC i _ hu x hx (Relation.TransGen.mono
        (fun a b (h : strictlyRevealedPreferred B c a b) => (h.imp fun j h => ⟨h.1, h.2.1⟩ :
          revealedPreferred B c a b)) _ _ (Relation.TransGen.head' h1 h2)))
  · intro hS i x hx y hy hW
    by_contra hxc
    rcases (red _ _ hW).cases_head with h | ⟨z, h1, h2⟩
    · exact hxc (h ▸ hy)
    · exact hS _ _ (Relation.TransGen.head' h1 h2) (.single ⟨i, hy, hx, hxc⟩)

/-- 1.3 Houthakker's theorem in Richter's form. A choice with `c i ⊆ B i` and every choice set a
singleton is rationalized by a total preorder if and only if it satisfies the strong axiom. -/
theorem exists_totalPreorder_rationalizedBy_iff_sarp {B c : ι → Set α}
    (hc : ∀ i, c i ⊆ B i) (hsing : ∀ i, ∃ a, c i = {a}) :
    (∃ R : α → α → Prop, Std.Total R ∧ IsTrans α R ∧ RationalizedBy B c R) ↔
      SatisfiesSARP B c := by
  rw [exists_totalPreorder_rationalizedBy_iff_congruence hc fun i => (hsing i).elim
    fun a ha => ⟨a, ha ▸ rfl⟩, satisfiesCongruence_iff_sarp hsing]

end Choice

/-! ## Layer 2: finite consumption data and Afriat's theorem -/

section Afriat

variable {ℓ : ℕ} {ι : Type*}

/-- 2.1 Observation `s` is directly revealed preferred to observation `t`: the bundle `x t` cost
at most `x s` at the prices `p s`. -/
def directlyRevealedPreferred (p x : ι → Fin ℓ → ℝ) (s t : ι) : Prop :=
  p s ⬝ᵥ x t ≤ p s ⬝ᵥ x s

/-- 2.1 The generalized axiom of revealed preference: if `s` is revealed preferred to `t`
through a chain of direct revelations, then `x s` is not strictly cheaper than `x t` at the
prices `p t`. -/
def SatisfiesGARP (p x : ι → Fin ℓ → ℝ) : Prop :=
  ∀ s t, Relation.TransGen (directlyRevealedPreferred p x) s t → p t ⬝ᵥ x t ≤ p t ⬝ᵥ x s

/-- 2.1 The numbers `φ` and `lam` solve the Afriat inequalities: every `lam t` is positive and
`φ t ≤ φ s + lam s * (p s ⬝ᵥ (x t - x s))` for all `s`, `t`. -/
def SatisfiesAfriatInequalities (p x : ι → Fin ℓ → ℝ) (φ lam : ι → ℝ) : Prop :=
  (∀ t, 0 < lam t) ∧ ∀ s t, φ t ≤ φ s + lam s * (p s ⬝ᵥ (x t - x s))

/-- 2.1 The utility `u` rationalizes the data: each `x t` maximizes `u` over the budget set at
the prices `p t` and the income `p t ⬝ᵥ x t`. -/
def Rationalizes (u : (Fin ℓ → ℝ) → ℝ) (p x : ι → Fin ℓ → ℝ) : Prop :=
  ∀ t, x t ∈ marshallianDemand u (p t) (p t ⬝ᵥ x t)

/-- 2.2 Afriat's theorem. For finitely many observations with prices with positive coordinates,
nonnegative bundles and at least one good, these are equivalent: the data are rationalized by a
locally nonsatiated utility; they satisfy GARP; the Afriat inequalities have a solution; they are
rationalized by a continuous, concave, strictly increasing utility. -/
theorem afriat_tfae [Finite ι] (hℓ : 0 < ℓ) {p x : ι → Fin ℓ → ℝ} (hp : ∀ t i, 0 < p t i)
    (hx : ∀ t, 0 ≤ x t) :
    List.TFAE
      [∃ u : (Fin ℓ → ℝ) → ℝ, LocallyNonsatiated u ∧ Rationalizes u p x,
        SatisfiesGARP p x,
        ∃ φ lam : ι → ℝ, SatisfiesAfriatInequalities p x φ lam,
        ∃ u : (Fin ℓ → ℝ) → ℝ, Continuous u ∧ ConcaveOn ℝ Set.univ u ∧ StrictMono u ∧
          Rationalizes u p x] := by
  sorry

end Afriat

/-! ## Layer 3: the weak axiom and the Slutsky matrix -/

section WARP

variable {ℓ : ℕ}

/-- 3.1 The weak axiom of revealed preference for a demand function on prices with positive
coordinates and positive incomes: if `x q n` differs from `x p m` and is affordable at
`(p, m)`, then `x p m` is not affordable at `(q, n)`. -/
def SatisfiesWARP (x : (Fin ℓ → ℝ) → ℝ → Fin ℓ → ℝ) : Prop :=
  ∀ p m q n, (∀ i, 0 < p i) → 0 < m → (∀ i, 0 < q i) → 0 < n →
    x q n ≠ x p m → p ⬝ᵥ x q n ≤ m → n < q ⬝ᵥ x p m

/-- 3.2 Samuelson's theorem. For a demand function that exhausts the budget and satisfies the
weak axiom, at prices with positive coordinates and positive income the Slutsky matrix is
negative semidefinite as a quadratic form, sends `p` to `0`, and has `p` as a left null vector.
No differentiability is assumed: where `x` is not differentiable the matrix is `0`. -/
theorem slutskyMatrix_negSemidef_of_warp {x : (Fin ℓ → ℝ) → ℝ → Fin ℓ → ℝ}
    (hW : SatisfiesWARP x) (hbe : ∀ q n, (∀ i, 0 < q i) → 0 < n → q ⬝ᵥ x q n = n)
    {p : Fin ℓ → ℝ} (hp : ∀ i, 0 < p i) {m : ℝ} (hm : 0 < m) :
    (∀ w, w ⬝ᵥ (slutskyMatrix x p m *ᵥ w) ≤ 0) ∧ slutskyMatrix x p m *ᵥ p = 0 ∧
      p ᵥ* slutskyMatrix x p m = 0 := by
  sorry

end WARP

end TauCetiRoadmap.RevealedPreference
