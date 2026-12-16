import Mathlib
import TauCeti.LinearAlgebra.QuadraticForm.Witt.Pfister.Basic
import TauCeti.Algebra.Order.Ring.Ordering.Basic
import TauCeti.Algebra.Order.Ring.Ordering.Semireal

/-!
# The Positivstellensatz and Hilbert's seventeenth problem: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the statements of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are the formal Positivstellensatz
`exists_add_sq_add_eq_zero_iff` with the theorem on prime cones behind it
(`isOrdering_iff_exists_ringHom`); the Positivstellensatz
of Krivine and Stengle `exists_add_sq_add_eq_zero_iff_forall_eval` and its three forms
`exists_mul_eq_one_add_iff`, `exists_mul_eq_pow_add_iff`, `exists_neg_pow_mem_iff`; the real
Nullstellensatz `vanishingIdeal_zeroLocus_eq_realRadical`; Artin's theorem
`isSumSq_algebraMap_fractionRing_iff` with its subfield and Archimedean forms
(`exists_sum_pos_mul_sq_of_nonneg`, `exists_sum_pos_mul_sq_of_nonneg_of_archimedean`); the theorem
of Pfister `exists_sum_pfisterForm_mul_sq_eq_of_isSumSq`; Cassels' lemma
`exists_X_sq_add_C_eq_sum_sq_iff` with the lower bounds `not_exists_one_add_sum_sq_eq_sum_sq` and
`pythagorasNumber_add_le`; Wörmann's theorem `isArchimedeanCone_preorderingClosure_iff` and
Schmüdgen's Positivstellensatz `mem_preorderingClosure_of_isCompact`; Hilbert's theorem on ternary
quartics `exists_eq_sum_three_sq_of_isHomogeneous` with its three steps
(`Polynomial.exists_quartic_decomposition`, `exists_eq_sum_three_sq_of_eval_eq_zero`,
`exists_sum_mul_eq_of_isHomogeneous`); Hilbert's classification `forall_isSumSq_of_nonneg_iff`;
and Pólya's theorem over Archimedean real closed fields `coeff_pos_of_forall_pos`. The other
statements with `sorry` are the finite formula for `T(g)` (`mem_preorderingClosure_iff`), the
membership criterion for the real radical (`Ideal.mem_realRadical_iff`) and the two statements on
polynomials in one variable.

Fourteen statements are proved here, without `sorry`, from the pinned libraries. Ten are targets
whose proofs are given, to be moved to Tau Ceti as they stand; the routes use them:
`map_preorderingClosure_le`, `map_preorderingClosure`, `exists_le_isOrdering_of_isPreordering`,
`Ideal.isReal_iff_isFormallyReal_quotient`, `Ideal.IsReal.isRadical`,
`Ideal.IsReal.of_mem_minimalPrimes`, `Ideal.isReal_iff_isSemireal_fractionRing`,
`Ideal.realRadical_eq_sInf`, `pythagorasNumber_le_iff` and `pfisterForm_neg_one`. Four hold by
unfolding a definition and are sanity checks of the definitions, moved with them:
`preorderingClosure_le_iff`, `isPreordering_preorderingClosure_iff`, `Ideal.isReal_realRadical`
and `Ideal.realRadical_le_iff`. One statement is derived here from an admitted one, and its
derivation is given as well: Pfister's bound `exists_eq_sum_sq_of_isSumSq_of_trdeg_le`, from
`exists_sum_pfisterForm_mul_sq_eq_of_isSumSq`.

The README's other targets are stated there in prose, each because it is a short step from a
Lean-named statement: the preordering of an empty family and the adjunction of one generator in
1.1 (the empty case of `mem_preorderingClosure_iff`, and `preorderingClosure_le_iff` with Tau
Ceti's `Subsemiring.IsPreordering.adjoin_le_iff`); the existence of an ordering on a semireal ring
in 1.2 (`exists_le_isOrdering_of_isPreordering` applied to the sums of squares, a preordering by
Tau Ceti's `Subsemiring.IsPreordering.sumSq`); the emptiness
criterion in 2.2 (the case `f = -1` of `exists_mul_eq_one_add_iff`); the inclusion of the radical
in the real radical and the fixed points of the real radical in 3.2 (`Ideal.IsReal.isRadical`,
`Ideal.isReal_realRadical` and `Ideal.realRadical_le_iff`); the characterization of the ideals
with `I = 𝓘(𝓩(I))` in 3.3 (`vanishingIdeal_zeroLocus_eq_realRadical` with the same two facts);
rational functions and the control of denominators in 4.1 (`isSumSq_algebraMap_fractionRing_iff`
applied to `p q`, and `exists_mul_eq_pow_add_iff` with the empty family); the rational
numbers in 4.3 (`exists_sum_pos_mul_sq_of_nonneg_of_archimedean` and Lagrange's four squares);
the Pythagoras numbers of real closed fields and of `ℚ` in 5.1 (`pythagorasNumber_le_iff`);
the product of two sums of `2ᵐ` squares in 5.2 (roundness of the form `⟨1, …, 1⟩`);
Pfister's bound for nonnegative polynomials and the bounds `n + 1 ≤ p(R(x₁, …, xₙ)) ≤ 2ⁿ` in 5.3
(`exists_eq_sum_sq_of_isSumSq_of_trdeg_le` with `isSumSq_algebraMap_fractionRing_iff`, and
`pythagorasNumber_add_le`); the approximate form of Schmüdgen's theorem in 6.2
(`mem_preorderingClosure_of_isCompact` applied to `f + ε`); and the dehomogenized ternary quartic
in 7.5 (`exists_eq_sum_three_sq_of_isHomogeneous` after homogenization).

Conventions. An ordered real closed field is `[Field R] [LinearOrder R] [IsStrictOrderedRing R]
[IsRealClosed R]`. Cones are subsemirings: Mathlib's `Subsemiring.IsPreordering` (contains the
squares and not `-1`) and `Subsemiring.IsOrdering` (the prime cones of Bochnak–Coste–Roy), with
support `P.support` (`AddSubmonoid.support`); the sums of squares form `Subsemiring.sumSq`. Sums
of squares are Mathlib's `IsSumSq`; `IsSemireal` and `IsFormallyReal` are Mathlib's. Polynomials
are `MvPolynomial σ R`, points are functions `σ → R`, and the field of rational functions is
`FractionRing (MvPolynomial σ R)`; the index type `σ` is finite in 3.3 and in Layer 6 and
arbitrary elsewhere. Forms are `MvPolynomial.IsHomogeneous`; zero sets and vanishing ideals are
`MvPolynomial.zeroLocus` and `MvPolynomial.vanishingIdeal`. Pfister forms are Tau Ceti's
`TauCeti.pfisterForm`, with `⟨⟨a⟩⟩ = ⟨1, -a⟩`. The definitions carry no `sorry`.

Supplier lemmas of Mathlib that a route uses are checked by `#check` next to the statements that
use them. Supplier lemmas of Tau Ceti that occur in no statement are named, with their files, in
the docstrings of the statements that use them.

Locators cite the books of the README's References and, beside them, three open-access accounts
in their own numbering: Schweighofer's lecture notes (arXiv:2205.04211v1), Scheiderer's survey
(the author's preprint) and Benoist's survey (EMS Newsletter 105, 2017).

The declarations live in the namespace `TauCetiRoadmap.PositivstellensatzAndHilbertSeventeenth`;
in Tau Ceti they belong to the namespace `TauCeti` or to the namespaces of the objects they are
about. `IsArchimedeanCone` is a verbatim local copy of a definition owned by the roadmap
MultivariateMomentProblemsAndPositivstellensatze (its §1.1).
-/

noncomputable section

open MvPolynomial

namespace TauCetiRoadmap.PositivstellensatzAndHilbertSeventeenth

universe u

/-! ## Local copy of a definition owned by another roadmap -/

section LocalCopy

variable {A : Type*} [CommRing A] [Algebra ℝ A]

/-- Verbatim copy of §1.1 of MultivariateMomentProblemsAndPositivstellensatze: a subset `Q` is
Archimedean when every element is bounded above by a scalar: `c - a ∈ Q` for some real `c`
(Schmüdgen 2017, Definition 12.5). -/
def IsArchimedeanCone (Q : Set A) : Prop :=
  ∀ a : A, ∃ c : ℝ, algebraMap ℝ A c - a ∈ Q

end LocalCopy

/-! ## Layer 1: Preorderings, prime cones and the formal Positivstellensatz -/

section Preordering

variable {A B : Type*} [CommRing A] [CommRing B] {ι κ ν : Type*}

/-- 1.1 The cone `T(g)` generated by a family `g`: the least subsemiring containing every square
and every `g i` (Bochnak–Coste–Roy, Example 4.2.2 d), p. 86; Marshall, §2.1, p. 24). It is a
preordering in Mathlib's sense exactly when it does not contain `-1`. -/
def preorderingClosure (g : ι → A) : Subsemiring A :=
  Subsemiring.closure ({x | IsSquare x} ∪ Set.range g)

/-- 1.1 `T(g)` is the least subsemiring containing the squares and the `g i`: the universal
property of `Subsemiring.closure`. Proved here by unfolding; a sanity check of the definition. -/
theorem preorderingClosure_le_iff {g : ι → A} {S : Subsemiring A} :
    preorderingClosure g ≤ S ↔ (∀ x : A, IsSquare x → x ∈ S) ∧ ∀ i, g i ∈ S := by
  simp [preorderingClosure, Subsemiring.closure_le, Set.subset_def, or_imp, forall_and]

/-- 1.1 For a finite family, `T(g)` consists of the sums `∑_{e ⊆ ι} sₑ ∏_{i ∈ e} gᵢ` with sums of
squares `sₑ` (Prestel–Delzell, Notation 4.2.9, p. 90; Marshall, §2.1, p. 24). -/
theorem mem_preorderingClosure_iff [Fintype ι] {g : ι → A} {p : A} :
    p ∈ preorderingClosure g ↔ ∃ s : Finset ι → A, (∀ e, IsSumSq (s e)) ∧
      p = ∑ e ∈ Finset.univ.powerset, s e * ∏ i ∈ e, g i := by
  sorry

/-- 1.1 `T(g)` is a preordering exactly when it does not contain `-1`. Proved here by unfolding;
a sanity check of the definition. -/
theorem isPreordering_preorderingClosure_iff (g : ι → A) :
    (preorderingClosure g).IsPreordering ↔ -1 ∉ preorderingClosure g :=
  ⟨fun h => h.neg_one_notMem, fun h => ⟨fun hx => Subsemiring.subset_closure (Or.inl hx), h⟩⟩

/-- 1.1 A ring homomorphism maps `T(g)` into `T(f ∘ g)`. Proved here; API of the definition. -/
theorem map_preorderingClosure_le (f : A →+* B) (g : ι → A) :
    (preorderingClosure g).map f ≤ preorderingClosure (f ∘ g) := by
  rw [preorderingClosure, RingHom.map_closureS, Subsemiring.closure_le]
  rintro _ ⟨x, hx | ⟨i, rfl⟩, rfl⟩
  · exact Subsemiring.subset_closure (Or.inl (hx.map f))
  · exact Subsemiring.subset_closure (Or.inr ⟨i, rfl⟩)

/-- 1.1 A surjective ring homomorphism maps `T(g)` onto `T(f ∘ g)`. Proved here; API of the
definition. -/
theorem map_preorderingClosure (f : A →+* B) (hf : Function.Surjective f) (g : ι → A) :
    (preorderingClosure g).map f = preorderingClosure (f ∘ g) := by
  refine le_antisymm (map_preorderingClosure_le f g) (preorderingClosure_le_iff.2 ⟨?_, fun i =>
    Subsemiring.mem_map.2 ⟨g i, Subsemiring.subset_closure (Or.inr ⟨i, rfl⟩), rfl⟩⟩)
  rintro _ ⟨y, rfl⟩
  obtain ⟨x, rfl⟩ := hf y
  exact Subsemiring.mem_map.2
    ⟨x * x, Subsemiring.subset_closure (Or.inl ⟨x, rfl⟩), map_mul f x x⟩

-- Route tool of 1.2: the support of an ordering is a prime ideal.
#check @Subsemiring.IsOrdering.isPrime_supportIdeal

/-- 1.2 Every preordering of a commutative ring lies in an ordering (Bochnak–Coste–Roy, Theorem
4.3.7, (i) ⇒ (ii), p. 89; Schweighofer, Theorem 3.2.2 and Corollary 3.2.3, p. 64). The case of a
field is Tau Ceti's `Subsemiring.IsPreordering.exists_le_isOrdering`. Proved here, by Zorn's lemma
with `Subsemiring.IsPreordering.iSup` and the criterion `Subsemiring.IsPreordering.isOrdering_iff`
applied to `Subsemiring.IsPreordering.adjoin`. -/
theorem exists_le_isOrdering_of_isPreordering {P : Subsemiring A} (hP : P.IsPreordering) :
    ∃ Q : Subsemiring A, P ≤ Q ∧ Q.IsOrdering := by
  obtain ⟨Q, hPQ, hQ, hmax⟩ := zorn_le_nonempty₀ {Q : Subsemiring A | Q.IsPreordering}
    (fun c hpre hc y hy => by
      let : Nonempty c := ⟨⟨y, hy⟩⟩
      refine ⟨⨆ P : c, P.val, ?_, fun z hz => le_iSup (fun P : c => P.val) ⟨z, hz⟩⟩
      exact Subsemiring.IsPreordering.iSup (fun P : c => hpre P.property) hc.directed) P hP
  have key : ∀ a : A, a ∉ Q → (-1 : A) ∈ hQ.adjoin a := fun a ha => by
    by_contra h
    exact ha (hmax ⟨fun hx => hQ.le_adjoin a (hQ.mem_of_isSquare hx), h⟩ (hQ.le_adjoin a)
      (hQ.self_mem_adjoin a))
  refine ⟨Q, hPQ, hQ.isOrdering_iff.2 fun a b hab => ?_⟩
  by_contra hc
  obtain ⟨ha, hb⟩ := not_or.1 hc
  obtain ⟨p₁, hp₁, q₁, hq₁, e₁⟩ := (hQ.mem_adjoin a _).1 (key a ha)
  obtain ⟨p₂, hp₂, q₂, hq₂, e₂⟩ := (hQ.mem_adjoin b _).1 (key b hb)
  refine hQ.neg_one_notMem ?_
  have : (-1 : A) = p₁ + p₂ + p₁ * p₂ + q₁ * q₂ * (-(a * b)) := by
    linear_combination (-(b * q₂)) * e₁ + (1 + p₁) * e₂
  rw [this]
  exact Q.add_mem (Q.add_mem (Q.add_mem hp₁ hp₂) (Q.mul_mem hp₁ hp₂))
    (Q.mul_mem (Q.mul_mem hq₁ hq₂) hab)

/-- 1.2 Prime cones are the pullbacks of nonnegative cones (Bochnak–Coste–Roy, Proposition 4.3.4,
p. 89, and Theorem 4.3.7, (ii) ⇒ (iii), p. 90; Schweighofer, Lemma 3.1.12 and Propositions 3.1.13
and 3.1.16, pp. 62–63): a subsemiring of `A` is an ordering exactly when it is `{a | 0 ≤ φ a}` for a
homomorphism `φ` into an ordered real closed field. The route takes a real closure from Tau Ceti's
`TauCeti.RealClosure.exists_realClosure`, and the converse is Tau Ceti's
`Subsemiring.IsOrdering.comap` (TauCeti/Algebra/Order/Ring/Ordering/Map.lean). -/
theorem isOrdering_iff_exists_ringHom {A : Type u} [CommRing A] (P : Subsemiring A) :
    P.IsOrdering ↔ ∃ (F : Type u) (_ : Field F) (_ : LinearOrder F)
      (_ : IsStrictOrderedRing F) (_ : IsRealClosed F) (φ : A →+* F), ∀ a, a ∈ P ↔ 0 ≤ φ a := by
  sorry

/-- 1.3 The formal Positivstellensatz for arbitrary families (Bochnak–Coste–Roy, Proposition 4.4.1,
p. 91; Schweighofer, Theorem 3.4.2, p. 66): `p + b² + c = 0` with `p ∈ T(f)`, `b` in the monoid
generated by `g` and `c` in the ideal generated by `h` exactly when no ordering contains every
`f j`, has every `h l` in its support and no `g k` in it. -/
theorem exists_add_sq_add_eq_zero_iff (f : ι → A) (g : κ → A) (h : ν → A) :
    (∃ p ∈ preorderingClosure f, ∃ b ∈ Submonoid.closure (Set.range g),
        ∃ c ∈ Ideal.span (Set.range h), p + b ^ 2 + c = 0) ↔
      ¬ ∃ P : Subsemiring A, P.IsOrdering ∧ (∀ j, f j ∈ P) ∧ (∀ k, g k ∉ P.support) ∧
        ∀ l, h l ∈ P.support := by
  sorry

end Preordering

/-! ## Layer 2: The Positivstellensatz over a real closed field -/

section Positivstellensatz

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]
  {σ ι κ ν : Type*}

/-- 2.1 The Positivstellensatz of Krivine and Stengle in general form (Bochnak–Coste–Roy, Theorem
4.4.2, p. 92; Schweighofer, Theorem 3.7.5, p. 73): for finite families of polynomials over an
ordered real closed field, the set `{x | f j x ≥ 0, g k x ≠ 0, h l x = 0}` is empty exactly when
`p + b² + c = 0` for some `p ∈ T(f)`, `b` in the monoid generated by `g` and `c` in the ideal
generated by `h`. The route uses Tau Ceti's `RingHom.strictMono_of_isRealClosed`
(TauCeti/FieldTheory/RealClosure/Hom.lean) for the residue homomorphism. -/
theorem exists_add_sq_add_eq_zero_iff_forall_eval [Finite ι] [Finite κ] [Finite ν]
    (f : ι → MvPolynomial σ R) (g : κ → MvPolynomial σ R) (h : ν → MvPolynomial σ R) :
    (∃ p ∈ preorderingClosure f, ∃ b ∈ Submonoid.closure (Set.range g),
        ∃ c ∈ Ideal.span (Set.range h), p + b ^ 2 + c = 0) ↔
      ∀ x : σ → R,
        ¬ ((∀ j, 0 ≤ eval x (f j)) ∧ (∀ k, eval x (g k) ≠ 0) ∧ ∀ l, eval x (h l) = 0) := by
  sorry

variable [Finite ι]

/-- 2.2 Strict positivity on `K(g) = {x | g i x ≥ 0}` (Bochnak–Coste–Roy, Corollary 4.4.3 (ii),
p. 92; Marshall, Positivstellensatz 2.2.1 (1), p. 25; Prestel–Delzell, Positivstellensatz 4.2.10,
p. 90; Schweighofer, Corollary 3.7.6, p. 74; Scheiderer, Proposition 1.2.4 (a), p. 4). -/
theorem exists_mul_eq_one_add_iff (g : ι → MvPolynomial σ R) (f : MvPolynomial σ R) :
    (∃ p ∈ preorderingClosure g, ∃ q ∈ preorderingClosure g, p * f = 1 + q) ↔
      ∀ x : σ → R, (∀ i, 0 ≤ eval x (g i)) → 0 < eval x f := by
  sorry

/-- 2.2 Nonnegativity on `K(g)` (Bochnak–Coste–Roy, Corollary 4.4.3 (i), p. 92; Marshall,
Positivstellensatz 2.2.1 (2), p. 25; Prestel–Delzell, Theorem 4.2.11, p. 90; Schweighofer,
Corollary 3.7.7, p. 74; Scheiderer, Proposition 1.2.4 (b), p. 4). -/
theorem exists_mul_eq_pow_add_iff (g : ι → MvPolynomial σ R) (f : MvPolynomial σ R) :
    (∃ m : ℕ, ∃ p ∈ preorderingClosure g, ∃ q ∈ preorderingClosure g,
        p * f = f ^ (2 * m) + q) ↔
      ∀ x : σ → R, (∀ i, 0 ≤ eval x (g i)) → 0 ≤ eval x f := by
  sorry

/-- 2.2 Vanishing on `K(g)` (Bochnak–Coste–Roy, Corollary 4.4.3 (iii), p. 92; Marshall,
Positivstellensatz 2.2.1 (3), p. 25). -/
theorem exists_neg_pow_mem_iff (g : ι → MvPolynomial σ R) (f : MvPolynomial σ R) :
    (∃ m : ℕ, -f ^ (2 * m) ∈ preorderingClosure g) ↔
      ∀ x : σ → R, (∀ i, 0 ≤ eval x (g i)) → eval x f = 0 := by
  sorry

end Positivstellensatz

/-! ## Layer 3: Real ideals and the real Nullstellensatz -/

section RealIdeal

variable {A : Type*} [CommRing A]

/-- 3.1 An ideal is real when a sum of squares lies in it only if each term does
(Bochnak–Coste–Roy, Definition 4.1.3, p. 84). -/
def Ideal.IsReal (I : Ideal A) : Prop :=
  ∀ (n : ℕ) (a : Fin n → A), ∑ i, a i ^ 2 ∈ I → ∀ i, a i ∈ I

/-- 3.2 The real radical: the intersection of the real ideals containing `I` (Bochnak–Coste–Roy,
Proposition 4.1.7, p. 85). The whole ring is real, so the intersection is over a nonempty
family. -/
def Ideal.realRadical (I : Ideal A) : Ideal A :=
  sInf {J : _root_.Ideal A | I ≤ J ∧ IsReal J}

/-- 3.1 `I` is real exactly when the quotient is formally real. Proved here. -/
theorem Ideal.isReal_iff_isFormallyReal_quotient (I : Ideal A) :
    IsReal I ↔ IsFormallyReal (A ⧸ I) := by
  constructor
  · intro hI
    have lift : ∀ s : A ⧸ I, IsSumSq s →
        ∃ (n : ℕ) (a : Fin n → A), s = Ideal.Quotient.mk I (∑ i, a i ^ 2) := by
      intro s hs
      induction hs with
      | zero => exact ⟨0, Fin.elim0, by simp⟩
      | sq_add b hs ih =>
        obtain ⟨n, a, rfl⟩ := ih
        obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective b
        exact ⟨n + 1, Fin.cons x a, by simp [Fin.sum_univ_succ, pow_two]⟩
    refine IsFormallyReal.of_eq_zero_of_mul_self_add fun {s b} hs h => ?_
    obtain ⟨n, a, rfl⟩ := lift s hs
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective b
    refine Ideal.Quotient.eq_zero_iff_mem.2 (hI (n + 1) (Fin.cons x a) ?_ 0)
    rw [← Ideal.Quotient.eq_zero_iff_mem, ← h]
    simp [Fin.sum_univ_succ, pow_two]
  · intro hF n a h i
    rw [← Ideal.Quotient.eq_zero_iff_mem] at h ⊢
    have h1 : Ideal.Quotient.mk I (a i) * Ideal.Quotient.mk I (a i) +
        ∑ j ∈ Finset.univ.erase i, Ideal.Quotient.mk I (a j) * Ideal.Quotient.mk I (a j) = 0 := by
      rw [Finset.add_sum_erase _ (fun j => Ideal.Quotient.mk I (a j) * Ideal.Quotient.mk I (a j))
        (Finset.mem_univ i), ← h]
      simp [pow_two]
    have h2 := IsFormallyReal.eq_zero_of_add_right (IsSumSq.mul_self _)
      (IsSumSq.sum_mul_self _ _) h1
    exact IsNilpotent.eq_zero ⟨2, by rw [pow_two]; exact h2⟩

/-- 3.1 A real ideal is radical (Bochnak–Coste–Roy, Lemma 4.1.5, p. 84). Proved here. -/
theorem Ideal.IsReal.isRadical {I : Ideal A} (hI : IsReal I) : I.IsRadical := by
  rintro a ⟨n, hn⟩
  have key : ∀ b : A, b ^ 2 ∈ I → b ∈ I := fun b hb =>
    hI 1 (fun _ => b) (by simpa using hb) 0
  have h : ∀ k : ℕ, a ^ 2 ^ k ∈ I → a ∈ I := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => intro h; exact ih (key _ (by rwa [← pow_mul, ← pow_succ]))
  exact h n (I.pow_mem_of_pow_mem hn (Nat.lt_two_pow_self).le)

/-- 3.1 The minimal primes over a real ideal, Mathlib's `Ideal.minimalPrimes`, are real
(Bochnak–Coste–Roy, Lemma 4.1.5, p. 84, stated there for noetherian rings). Proved here, with
`IsLocalization.AtPrime.radical_map_of_mem_minimalPrimes`. -/
theorem Ideal.IsReal.of_mem_minimalPrimes {I P : Ideal A} (hI : IsReal I)
    (hP : P ∈ I.minimalPrimes) : IsReal P := by
  have := hP.1.1
  intro n a h i
  have hmem : algebraMap A (Localization.AtPrime P) (∑ i, a i ^ 2) ∈
      (I.map (algebraMap A (Localization.AtPrime P))).radical := by
    rw [IsLocalization.AtPrime.radical_map_of_mem_minimalPrimes (Localization.AtPrime P) P I hP]
    exact Ideal.mem_map_of_mem _ h
  obtain ⟨m, hm⟩ := hmem
  rw [IsLocalization.mem_map_algebraMap_iff (M := P.primeCompl)] at hm
  obtain ⟨⟨c, b⟩, hm⟩ := hm
  rw [← map_pow, ← map_mul, IsLocalization.eq_iff_exists P.primeCompl] at hm
  obtain ⟨t, ht⟩ := hm
  have hs : (t : A) * b ∉ P := (t * b).2
  have h1 : (t * b : A) * ∑ i, a i ^ 2 ∈ I := hI.isRadical ⟨m + 1, by
    have : ((t * b : A) * ∑ i, a i ^ 2) ^ (m + 1) =
        ((t : A) ^ m * (b : A) ^ m * (∑ i, a i ^ 2)) * (t * ((∑ i, a i ^ 2) ^ m * b)) := by ring
    rw [this, ht]
    exact I.mul_mem_left _ (I.mul_mem_left _ c.2)⟩
  have h2 : ∑ i, ((t * b : A) * a i) ^ 2 ∈ I := by
    have : ∑ i, ((t * b : A) * a i) ^ 2 = (t * b : A) * ((t * b : A) * ∑ i, a i ^ 2) := by
      rw [Finset.mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
    rw [this]; exact I.mul_mem_left _ h1
  exact (hP.1.1.mem_or_mem (hP.1.2 (hI n _ h2 i))).resolve_left hs

/-- 3.1 A prime ideal is real exactly when the fraction field of the quotient is real
(Bochnak–Coste–Roy, Lemma 4.1.6, p. 84; Schweighofer, Proposition 3.5.4, p. 68). Proved here; a
semireal field is formally real by Tau Ceti's `IsSemireal.exists_linearOrder`. -/
theorem Ideal.isReal_iff_isSemireal_fractionRing (P : Ideal A) [P.IsPrime] :
    IsReal P ↔ IsSemireal (FractionRing (A ⧸ P)) := by
  rw [Ideal.isReal_iff_isFormallyReal_quotient]
  have hinj := IsFractionRing.injective (A ⧸ P) (FractionRing (A ⧸ P))
  constructor
  · intro hF
    have clear : ∀ s : FractionRing (A ⧸ P), IsSumSq s → ∃ d t : A ⧸ P, d ≠ 0 ∧ IsSumSq t ∧
        s * algebraMap _ _ d ^ 2 = algebraMap _ (FractionRing (A ⧸ P)) t := by
      intro s hs
      induction hs with
      | zero => exact ⟨1, 0, one_ne_zero, IsSumSq.zero, by simp⟩
      | sq_add b hs ih =>
        obtain ⟨d, t, hd, ht, e⟩ := ih
        obtain ⟨x, y, hy, rfl⟩ := IsFractionRing.div_surjective (A := A ⧸ P) b
        have hy0 : y ≠ 0 := nonZeroDivisors.ne_zero hy
        have hy' : algebraMap (A ⧸ P) (FractionRing (A ⧸ P)) y ≠ 0 := fun h =>
          hy0 (hinj (h.trans (map_zero _).symm))
        refine ⟨y * d, (x * d) * (x * d) + t * (y * y), mul_ne_zero hy0 hd,
          (IsSumSq.mul_self _).add (ht.mul (IsSumSq.mul_self y)), ?_⟩
        simp only [map_mul, map_add, ← e]
        field_simp
    refine ⟨fun {s} hs h => ?_⟩
    obtain ⟨d, t, hd, ht, e⟩ := clear s hs
    have h1 : d * d + t = 0 := hinj (by
      rw [map_add, map_mul, ← e, map_zero]; linear_combination algebraMap _ _ d ^ 2 * h)
    exact hd (IsNilpotent.eq_zero ⟨2, by
      rw [pow_two]; exact IsFormallyReal.eq_zero_of_add_right (IsSumSq.mul_self d) ht h1⟩)
  · intro hS
    obtain ⟨o, ho⟩ := IsSemireal.exists_linearOrder (K := FractionRing (A ⧸ P))
    have hmap : ∀ s : A ⧸ P, IsSumSq s →
        IsSumSq (algebraMap (A ⧸ P) (FractionRing (A ⧸ P)) s) := by
      intro s hs
      induction hs with
      | zero => rw [map_zero]; exact IsSumSq.zero
      | sq_add c _ ih => rw [map_add, map_mul]; exact IsSumSq.sq_add _ ih
    refine IsFormallyReal.of_eq_zero_of_mul_self_add fun {s b} hs h => ?_
    have h1 := congrArg (algebraMap (A ⧸ P) (FractionRing (A ⧸ P))) h
    rw [map_add, map_mul, map_zero] at h1
    have h2 := IsFormallyReal.eq_zero_of_add_right (IsSumSq.mul_self _) (hmap s hs) h1
    exact hinj ((mul_self_eq_zero.1 h2).trans (map_zero _).symm)

/-- 3.2 The real radical is `{a | a^{2m} + s ∈ I}` with `s` a sum of squares
(Bochnak–Coste–Roy, Proposition 4.1.7, p. 85; Schweighofer, Theorem 3.5.7, p. 69; Scheiderer,
Proposition 1.3.5, p. 6). -/
theorem Ideal.mem_realRadical_iff {I : Ideal A} {a : A} :
    a ∈ realRadical I ↔ ∃ m : ℕ, ∃ s : A, IsSumSq s ∧ a ^ (2 * m) + s ∈ I := by
  sorry

/-- 3.2 The real radical is real: an intersection of real ideals is real. Proved here by
unfolding; a sanity check of the definition. -/
theorem Ideal.isReal_realRadical (I : Ideal A) : IsReal (realRadical I) :=
  fun n a h i => Ideal.mem_sInf.2 fun {_} hJ => hJ.2 n a (Ideal.mem_sInf.1 h hJ) i

/-- 3.2 The real radical is the least real ideal containing `I`. Proved here by unfolding; a
sanity check of the definition. -/
theorem Ideal.realRadical_le_iff {I J : Ideal A} (hJ : IsReal J) : realRadical I ≤ J ↔ I ≤ J :=
  ⟨fun h => (le_sInf fun K (hK : I ≤ K ∧ Ideal.IsReal K) => hK.1).trans h,
    fun h => sInf_le ⟨h, hJ⟩⟩

/-- 3.2 The real radical is the intersection of the real prime ideals containing `I`
(Bochnak–Coste–Roy, Proposition 4.1.7, p. 85). Proved here: the real radical is real, hence
radical, hence the intersection of its minimal primes, which are real. -/
theorem Ideal.realRadical_eq_sInf (I : Ideal A) :
    realRadical I = sInf {P : _root_.Ideal A | I ≤ P ∧ P.IsPrime ∧ IsReal P} := by
  refine le_antisymm (le_sInf fun P hP => (Ideal.realRadical_le_iff hP.2.2).2 hP.1) ?_
  have hle : I ≤ realRadical I := le_sInf fun K (hK : I ≤ K ∧ Ideal.IsReal K) => hK.1
  calc sInf {P : _root_.Ideal A | I ≤ P ∧ P.IsPrime ∧ IsReal P}
      ≤ sInf (realRadical I).minimalPrimes := sInf_le_sInf fun P hP =>
        ⟨hle.trans hP.1.2, hP.1.1, (Ideal.isReal_realRadical I).of_mem_minimalPrimes hP⟩
    _ = (realRadical I).radical := Ideal.sInf_minimalPrimes
    _ = realRadical I := (Ideal.isReal_realRadical I).isRadical.radical

end RealIdeal

section Nullstellensatz

variable {R : Type*} [Field R] [IsRealClosed R] {σ : Type*} [Finite σ]

-- Route tool of 3.3: Hilbert's basis theorem.
#check @MvPolynomial.isNoetherianRing

/-- 3.3 The real Nullstellensatz (Bochnak–Coste–Roy, Corollary 4.1.8, p. 86; Prestel–Delzell,
Real Nullstellensatz 4.2.12, p. 90; Marshall, Notes 2.2.2 (vi), p. 26; Schweighofer, Corollary
3.7.9, p. 74; Scheiderer, Proposition 1.2.2, p. 3): over a real closed field,
the polynomials vanishing on the zero set of `I` form the real radical of `I`. -/
theorem vanishingIdeal_zeroLocus_eq_realRadical (I : Ideal (MvPolynomial σ R)) :
    vanishingIdeal R (zeroLocus R I) = Ideal.realRadical I := by
  sorry

end Nullstellensatz

/-! ## Layer 4: Hilbert's seventeenth problem -/

section Artin

variable {σ : Type*}

-- Route tool of 4.1: a polynomial that vanishes on a product of infinite sets is zero.
#check @MvPolynomial.funext_set

/-- 4.1 Artin's theorem (Bochnak–Coste–Roy, Theorem 6.1.1, p. 103; Scheiderer, Theorem 1.1.1,
p. 2; Benoist, Theorem 1.1, p. 8, over `ℝ`): over an ordered real closed
field a polynomial is a sum of squares of rational functions exactly when it is nonnegative. The
route uses Tau Ceti's `Subsemiring.IsPreordering.exists_le_isOrdering_mem`
(TauCeti/Algebra/Order/Ring/Ordering/Extension.lean). -/
theorem isSumSq_algebraMap_fractionRing_iff {R : Type*} [Field R] [LinearOrder R]
    [IsStrictOrderedRing R] [IsRealClosed R] (f : MvPolynomial σ R) :
    IsSumSq (algebraMap (MvPolynomial σ R) (FractionRing (MvPolynomial σ R)) f) ↔
      ∀ x : σ → R, 0 ≤ eval x f := by
  sorry

/-- 4.2 Artin's theorem with coefficients in a subfield (Bochnak–Coste–Roy, Theorem 6.1.3,
p. 104; Prestel–Delzell, Theorem 4.2.11, p. 90; Schweighofer, Theorem 2.5.2, p. 54): if `K` is a
subfield of an ordered real closed field `R` and `f ∈ K[x]` is nonnegative on `Rⁿ`, then
`f = ∑ cᵢ rᵢ²` with `cᵢ > 0` in `K` and `rᵢ ∈ K(x)`, that is, `f` lies in Tau Ceti's
`TauCeti.RealClosure.extensionCone` of the inclusion `K → K(x)`. The route uses Tau Ceti's
`TauCeti.RealClosure.extensionCone.mul_self_mem`
(TauCeti/FieldTheory/RealClosure/OrderExtension.lean),
`Subsemiring.IsPreordering.exists_le_isOrdering_mem`,
`TauCeti.OrderingSpace.exists_isRealClosure` and
`TauCeti.OrderingSpace.isRealClosure_algebraicClosure`
(TauCeti/Algebra/Order/Ring/Ordering/RealClosure.lean), `algebraicClosure.isRealClosed`
(TauCeti/FieldTheory/RealClosure/Relative.lean) for `algebraicClosure K R`, and
`RingHom.strictMono_of_isRealClosed` (TauCeti/FieldTheory/RealClosure/Hom.lean). -/
theorem exists_sum_pos_mul_sq_of_nonneg {R : Type*} [Field R] [LinearOrder R]
    [IsStrictOrderedRing R] [IsRealClosed R] (K : Subfield R) {f : MvPolynomial σ K}
    (hf : ∀ x : σ → R, 0 ≤ eval₂ K.subtype x f) :
    ∃ (n : ℕ) (c : Fin n → K) (r : Fin n → FractionRing (MvPolynomial σ K)), (∀ i, 0 < c i) ∧
      algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K)) f =
        ∑ i, algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K)) (C (c i)) *
          r i ^ 2 := by
  sorry

-- Route tools of 4.3: the embedding of an Archimedean ordered field in `ℝ`, and Lagrange's
-- theorem for the corollary over `ℚ`.
#check @ConditionallyCompleteLinearOrderedField.inducedOrderRingHom
#check @Nat.sum_four_squares

/-- 4.3 The Archimedean form (Bochnak–Coste–Roy, Corollary 6.1.6, p. 104, for subfields of `ℝ`):
over an Archimedean ordered field `K` it suffices that `f` be nonnegative on `Kⁿ`. -/
theorem exists_sum_pos_mul_sq_of_nonneg_of_archimedean {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [Archimedean K] {f : MvPolynomial σ K}
    (hf : ∀ x : σ → K, 0 ≤ eval x f) :
    ∃ (n : ℕ) (c : Fin n → K) (r : Fin n → FractionRing (MvPolynomial σ K)), (∀ i, 0 < c i) ∧
      algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K)) f =
        ∑ i, algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K)) (C (c i)) *
          r i ^ 2 := by
  sorry

end Artin

/-! ## Layer 5: Pfister's bound and the Pythagoras number -/

section Pythagoras

/-- 5.1 The Pythagoras number: the least `n` such that every sum of squares is a sum of `n`
squares, and `⊤` if there is none (Bochnak–Coste–Roy, Definition 6.4.1, p. 114). -/
def pythagorasNumber (F : Type*) [CommRing F] : ℕ∞ :=
  ⨅ (n : ℕ) (_ : ∀ x : F, IsSumSq x → ∃ v : Fin n → F, x = ∑ i, v i ^ 2), (n : ℕ∞)

/-- 5.1 `p(F) ≤ n` exactly when every sum of squares is a sum of `n` squares. Proved here; API
of the definition. -/
theorem pythagorasNumber_le_iff {F : Type*} [CommRing F] {n : ℕ} :
    pythagorasNumber F ≤ n ↔ ∀ x : F, IsSumSq x → ∃ v : Fin n → F, x = ∑ i, v i ^ 2 := by
  refine ⟨fun h x hx => ?_, fun h => iInf₂_le (f := fun (m : ℕ) _ => (m : ℕ∞)) n h⟩
  have hex : ∃ m : ℕ, m ≤ n ∧ ∀ x : F, IsSumSq x → ∃ v : Fin m → F, x = ∑ i, v i ^ 2 := by
    by_contra hc
    push Not at hc
    have : ((n : ℕ∞) + 1) ≤ pythagorasNumber F := by
      refine le_iInf₂ fun m hm => ?_
      by_contra hlt
      obtain ⟨y, hy, hy'⟩ :=
        hc m (by exact_mod_cast Nat.lt_succ_iff.1 (by exact_mod_cast not_le.1 hlt))
      exact (hm y hy).elim fun v hv => hy' v hv
    exact absurd (this.trans h) (by simp [ENat.add_one_le_iff])
  obtain ⟨m, hmn, hm⟩ := hex
  obtain ⟨v, rfl⟩ := hm x hx
  let w : ℕ → F := fun i => if h : i < m then v ⟨i, h⟩ else 0
  refine ⟨fun i => w i, ?_⟩
  rw [Fin.sum_univ_eq_sum_range (fun i => w i ^ 2) n,
    ← Finset.sum_subset (Finset.range_subset_range.2 hmn) (fun i _ hi => by
      simp [w, Finset.mem_range.not.1 hi]),
    ← Fin.sum_univ_eq_sum_range (fun i => w i ^ 2) m]
  exact Finset.sum_congr rfl fun i _ => by simp [w]

variable {R : Type*} [Field R] [IsRealClosed R] {F : Type*} [Field F] [Algebra R F] {n : ℕ}

/-- 5.2 Pfister's theorem on Pfister forms (Bochnak–Coste–Roy, Theorem 6.4.17, p. 120; Prasolov,
Theorem 7.3.4, p. 275, for `F = R(x₁, …, xₙ)`): over a field of transcendence degree at most `n`
(Mathlib's `Algebra.trdeg`) over a real closed field, every `n`-fold Pfister form represents every
sum of squares. The route uses Tau Ceti's
`TauCeti.RealClosure.isAlgClosed_of_isQuadraticExtension`
(TauCeti/FieldTheory/RealClosure/QuadraticExtension.lean) for `R(i)`. -/
theorem exists_sum_pfisterForm_mul_sq_eq_of_isSumSq (hF : Algebra.trdeg R F ≤ n)
    (a : Fin n → Fˣ) {b : F} (hb : IsSumSq b) :
    ∃ v : Fin (2 ^ n) → F, ∑ i, (TauCeti.pfisterForm a i : F) * v i ^ 2 = b := by
  sorry

/-- 5.2 The weights of the Pfister form `⟨⟨-1, …, -1⟩⟩` are all `1`: it is the sum of `2ⁿ`
squares. Proved here. -/
theorem pfisterForm_neg_one {F : Type*} [Field F] :
    ∀ (n : ℕ) (i : Fin (2 ^ n)), TauCeti.pfisterForm (fun _ : Fin n => (-1 : Fˣ)) i = 1
  | 0, _ => rfl
  | n + 1, i => by
    change TauCeti.pfisterForm (fun _ : Fin n => (-1 : Fˣ)) _ * ![1, -(-1 : Fˣ)] _ = 1
    rw [pfisterForm_neg_one n, one_mul, neg_neg]
    exact (by intro j; fin_cases j <;> rfl : ∀ j : Fin 2, (![1, 1] : Fin 2 → Fˣ) j = 1) _

/-- 5.2 Pfister's bound: every sum of squares is a sum of `2ⁿ` squares (Bochnak–Coste–Roy, Theorem
6.4.17, p. 120, with `a₁ = ⋯ = aₙ = -1` in the sign convention of `TauCeti.pfisterForm`; Scheiderer,
§4.3, p. 31; Benoist, Theorem 1.2, p. 8, for `ℝ(x₁, …, xₙ)`). Derived here from the admitted
`exists_sum_pfisterForm_mul_sq_eq_of_isSumSq`; the derivation moves with that theorem. -/
theorem exists_eq_sum_sq_of_isSumSq_of_trdeg_le (hF : Algebra.trdeg R F ≤ n) {b : F}
    (hb : IsSumSq b) : ∃ v : Fin (2 ^ n) → F, b = ∑ i, v i ^ 2 := by
  obtain ⟨v, hv⟩ := exists_sum_pfisterForm_mul_sq_eq_of_isSumSq hF (fun _ => -1) hb
  exact ⟨v, by simpa [pfisterForm_neg_one] using hv.symm⟩

/-- 5.3 Cassels' lemma (Bochnak–Coste–Roy, Proposition 6.4.7, pp. 116–117, for the form
`⟨1, …, 1⟩`): in characteristic not `2`, `X² + a` is a sum of `m + 1` squares in `F(X)` exactly
when `a` or `-1` is a sum of `m` squares in `F`. -/
theorem exists_X_sq_add_C_eq_sum_sq_iff {F : Type*} [Field F] (hF : (2 : F) ≠ 0) (a : F)
    (m : ℕ) :
    (∃ v : Fin (m + 1) → FractionRing (Polynomial F),
        algebraMap (Polynomial F) (FractionRing (Polynomial F))
          (Polynomial.X ^ 2 + Polynomial.C a) = ∑ i, v i ^ 2) ↔
      (∃ w : Fin m → F, a = ∑ i, w i ^ 2) ∨ ∃ w : Fin m → F, -1 = ∑ i, w i ^ 2 := by
  sorry

/-- 5.3 The Cassels–Pfister lower bound (Bochnak–Coste–Roy, Corollary 6.4.8 (i), p. 117;
Prasolov, Theorem 7.1.6, p. 251, over `ℝ`): over a real field `F`, `1 + x₁² + ⋯ + xₙ²` is not a
sum of `n` squares in `F(x₁, …, xₙ)`. -/
theorem not_exists_one_add_sum_sq_eq_sum_sq (F : Type*) [Field F] [IsSemireal F] (n : ℕ) :
    ¬ ∃ v : Fin n → FractionRing (MvPolynomial (Fin n) F),
      algebraMap (MvPolynomial (Fin n) F) (FractionRing (MvPolynomial (Fin n) F))
          (1 + ∑ i, X i ^ 2) = ∑ i, v i ^ 2 := by
  sorry

/-- 5.3 `p(F) + n ≤ p(F(x₁, …, xₙ))` for a real field `F` (Bochnak–Coste–Roy, Corollary 6.4.8
(ii), p. 117). -/
theorem pythagorasNumber_add_le (F : Type*) [Field F] [IsSemireal F] (n : ℕ) :
    pythagorasNumber F + n ≤ pythagorasNumber (FractionRing (MvPolynomial (Fin n) F)) := by
  sorry

end Pythagoras

/-! ## Layer 6: Schmüdgen's Positivstellensatz -/

section Schmuedgen

variable {σ ι : Type*} [Finite σ] [Finite ι]

/-- 6.1 Wörmann's theorem (Marshall, Theorem 6.1.1, p. 87; Schweighofer, Theorem 4.3.5, p. 80): the
cone `T(g)` of `ℝ[x]` is Archimedean exactly when `K(g) = {x | g i x ≥ 0}` is compact. -/
theorem isArchimedeanCone_preorderingClosure_iff (g : ι → MvPolynomial σ ℝ) :
    IsArchimedeanCone (preorderingClosure g : Set (MvPolynomial σ ℝ)) ↔
      IsCompact {x : σ → ℝ | ∀ i, 0 ≤ eval x (g i)} := by
  sorry

/-- 6.2 Schmüdgen's Positivstellensatz (Marshall, Corollary 6.1.2, p. 88; Scheiderer, Theorem
2.1.1, p. 14; Schweighofer, Corollary 4.3.6, p. 81): if `K(g)` is compact, every polynomial
positive on `K(g)` lies in `T(g)`. -/
theorem mem_preorderingClosure_of_isCompact (g : ι → MvPolynomial σ ℝ)
    (hK : IsCompact {x : σ → ℝ | ∀ i, 0 ≤ eval x (g i)}) {f : MvPolynomial σ ℝ}
    (hf : ∀ x : σ → ℝ, (∀ i, 0 ≤ eval x (g i)) → 0 < eval x f) :
    f ∈ preorderingClosure g := by
  sorry

end Schmuedgen

/-! ## Layer 7: One variable and ternary quartics -/

section Quartic

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]

/-- 7.1 One variable over an ordered real closed field: a polynomial is nonnegative exactly when
it is a sum of two squares (Prasolov, §7.1.1, p. 243, over `ℝ`; Bochnak–Coste–Roy, Example 6.4.2,
p. 114; Schweighofer, Theorem 2.1.1, p. 43). The route uses Tau Ceti's
`Polynomial.natDegree_le_two_of_irreducible` (TauCeti/FieldTheory/RealClosure/AlgebraicClosed.lean)
and `Polynomial.even_rootMultiplicity_of_forall_eval_nonneg`
(TauCeti/Algebra/Polynomial/Eval/OneSided.lean). Over `ℝ`, the implication from nonnegativity is
Tau Ceti's `Polynomial.exists_eq_sq_add_sq_of_nonneg`
(TauCeti/Analysis/Polynomial/SumTwoSquares.lean). -/
theorem Polynomial.forall_nonneg_iff_exists_eq_sq_add_sq (f : Polynomial R) :
    (∀ a : R, 0 ≤ f.eval a) ↔ ∃ g h : Polynomial R, f = g ^ 2 + h ^ 2 := by
  sorry

/-- 7.1 One variable: a polynomial is nonnegative exactly when it is zero, or its leading
coefficient is positive and every root has even multiplicity. The route uses Tau Ceti's
`Polynomial.even_rootMultiplicity_of_forall_eval_nonneg`
(TauCeti/Algebra/Polynomial/Eval/OneSided.lean). -/
theorem Polynomial.forall_nonneg_iff_even_rootMultiplicity (f : Polynomial R) :
    (∀ a : R, 0 ≤ f.eval a) ↔
      f = 0 ∨ (0 < f.leadingCoeff ∧ ∀ a : R, Even (f.rootMultiplicity a)) := by
  sorry

/-- 7.2 The univariate core of the three-squares construction (Pfister–Scheiderer, *An elementary
proof of Hilbert's theorem on ternary quartics*, arXiv:1009.3144v1, §§2.1–2.3, pp. 6–7, for binary
forms of degrees 2, 3, 4 over `ℝ`); the route written in the README is over every ordered real
closed field and for all degrees of `p₃`, `p₄`. If
`deg p₂ ≤ 2`, `p₂ ≥ 0`, `p₄ ≥ 0` and `p₃² ≤ 4 p₂ p₄` pointwise, then
`p₂ z² + p₃ z + p₄ = ξ² + (h₁ + l₁ z)² + (h₂ + l₂ z)²` for polynomials `l₁, l₂, h₁, h₂, ξ`. -/
theorem Polynomial.exists_quartic_decomposition {p₂ p₃ p₄ : Polynomial R}
    (hdeg : p₂.natDegree ≤ 2) (hp₂ : ∀ t, 0 ≤ p₂.eval t) (hp₄ : ∀ t, 0 ≤ p₄.eval t)
    (hD : ∀ t, p₃.eval t ^ 2 ≤ 4 * p₂.eval t * p₄.eval t) :
    ∃ l₁ l₂ h₁ h₂ ξ : Polynomial R, l₁ ^ 2 + l₂ ^ 2 = p₂ ∧ 2 * (h₁ * l₁ + h₂ * l₂) = p₃ ∧
      ξ ^ 2 + h₁ ^ 2 + h₂ ^ 2 = p₄ := by
  sorry

/-- 7.3 A nonnegative ternary quartic form with a nontrivial zero is a sum of three squares of
quadratic forms (Pfister–Scheiderer, arXiv:1009.3144v1, Proposition 2.4, p. 7, over `ℝ`); the
route over every ordered real closed field, through 7.2, is written in the README. -/
theorem exists_eq_sum_three_sq_of_eval_eq_zero {f : MvPolynomial (Fin 3) R}
    (hf : f.IsHomogeneous 4) (hnn : ∀ x : Fin 3 → R, 0 ≤ eval x f) {v : Fin 3 → R} (hv : v ≠ 0)
    (h0 : eval v f = 0) :
    ∃ q : Fin 3 → MvPolynomial (Fin 3) R, (∀ i, (q i).IsHomogeneous 2) ∧ f = ∑ i, q i ^ 2 := by
  sorry

end Quartic

section QuadricNet

-- Route tool of 7.4: Hilbert's Nullstellensatz.
#check @MvPolynomial.vanishingIdeal_zeroLocus_eq_radical

/-- 7.4 The linear step of Hilbert's argument (Prasolov, proof of Lemma 7.1.10, pp. 256–258): if
three ternary quadratic forms over `k` have no common nonzero zero over an algebraically closed
extension `K`, every ternary quartic form over `k` is `∑ qᵢ pᵢ` with quadratic forms `pᵢ`. -/
theorem exists_sum_mul_eq_of_isHomogeneous {k K : Type*} [Field k] [Field K] [IsAlgClosed K]
    [Algebra k K] {q : Fin 3 → MvPolynomial (Fin 3) k} (hq : ∀ i, (q i).IsHomogeneous 2)
    (h0 : ∀ z : Fin 3 → K, (∀ i, aeval z (q i) = 0) → z = 0) {f : MvPolynomial (Fin 3) k}
    (hf : f.IsHomogeneous 4) :
    ∃ p : Fin 3 → MvPolynomial (Fin 3) k, (∀ i, (p i).IsHomogeneous 2) ∧ f = ∑ i, q i * p i := by
  sorry

end QuadricNet

section HilbertTernary

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]

-- Route tools of 7.5: openness of a map at a point with surjective strict derivative, the
-- Hausdorff dimension of a differentiable image, and density of complements of small sets.
#check @HasStrictFDerivAt.map_nhds_eq_of_surj
#check @Differentiable.dimH_range_le
#check @dense_compl_of_dimH_lt_finrank

/-- 7.5 Hilbert's theorem on ternary quartics (Prasolov, Theorem 7.1.8, p. 253, over `ℝ`;
Bochnak–Coste–Roy, Proposition 6.3.4, p. 112, for sums of squares; Schweighofer, Theorem 7.5.9,
p. 141, for sums of squares of quadratic forms): over an ordered real closed field every
nonnegative ternary quartic form is a sum of three squares of quadratic forms. The Motzkin
sextic shows that degree `4` is needed: Tau Ceti's `TauCeti.not_isSumSq_motzkin`
(TauCeti/Algebra/MvPolynomial/Motzkin.lean). -/
theorem exists_eq_sum_three_sq_of_isHomogeneous {f : MvPolynomial (Fin 3) R}
    (hf : f.IsHomogeneous 4) (hnn : ∀ x : Fin 3 → R, 0 ≤ eval x f) :
    ∃ q : Fin 3 → MvPolynomial (Fin 3) R, (∀ i, (q i).IsHomogeneous 2) ∧ f = ∑ i, q i ^ 2 := by
  sorry

end HilbertTernary

/-! ## Layer 8: Nonnegative polynomials over a real closed field -/

section Transfer

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]

/-- 8.1 Hilbert's 1888 theorem over an ordered real closed field (Bochnak–Coste–Roy, Theorem
6.3.7, p. 114): for even `d ≥ 2`, every nonnegative form of degree `d` in `n` variables is a sum
of squares exactly when `n ≤ 2`, `d = 2` or `(n, d) = (3, 4)`. -/
theorem forall_isSumSq_of_nonneg_iff {n d : ℕ} (hd : 2 ≤ d) (he : Even d) :
    (∀ f : MvPolynomial (Fin n) R, f.IsHomogeneous d → (∀ x : Fin n → R, 0 ≤ eval x f) →
        IsSumSq f) ↔
      n ≤ 2 ∨ d = 2 ∨ (n = 3 ∧ d = 4) := by
  sorry

/-- 8.2 Pólya's theorem over an Archimedean real closed field: if a form `f` of degree `d` is
positive on the standard simplex, then for some `N` every monomial of degree `N + d` has a
positive coefficient in `(x₁ + ⋯ + xₙ)ᴺ f`. Over `ℝ` this follows from the theorem with the bound
of Powers and Reznick, NonnegativePolynomialsAndSumsOfSquares §4.1; over `ℝ` it is Pólya's theorem
(Scheiderer, Theorem 2.2.1, p. 16; Schweighofer, Example 8.2.15, p. 150). -/
theorem coeff_pos_of_forall_pos [Archimedean R] {n d : ℕ} {f : MvPolynomial (Fin n) R}
    (hf : f.IsHomogeneous d)
    (hpos : ∀ x : Fin n → R, (∀ i, 0 ≤ x i) → ∑ i, x i = 1 → 0 < eval x f) :
    ∃ N : ℕ, ∀ β : Fin n →₀ ℕ, β.degree = N + d → 0 < ((∑ i, X i) ^ N * f).coeff β := by
  sorry

end Transfer

end TauCetiRoadmap.PositivstellensatzAndHilbertSeventeenth
