/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCeti.GroupTheory.Perm.Coxeter
import TauCeti.Algebra.Category.GradedModuleCat.CartanMap.Basic
import TauCeti.RepresentationTheory.KLR.Cyclotomic.Basic
import TauCeti.RepresentationTheory.KLR.Parameters.Homogeneous
import TauCeti.RepresentationTheory.KLR.Parameters.Restrict
import TauCeti.RingTheory.Idempotents.Corner.Basic
import TauCeti.RingTheory.MvPolynomial.DividedDifference
import TauCeti.RingTheory.MvPolynomial.OrderedEval

/-!
# Tensor product algebras and knot homology: target signatures

This file is not the roadmap: the roadmap is `README.md`, which is definitive. This file is read as
suggested forms, never as an exhaustive checklist. It states some of the roadmap's targets against
the pinned Mathlib and Tau Ceti, each with `sorry`, on carriers the README builds. The KLR data are
Tau Ceti's: the Cartan datum `TauCeti.SymmetrizableDatum`, the parameters `TauCeti.KLR.Parameters`
with their polynomials `Parameters.Q` and homogeneity `Parameters.IsHomogeneous`, the braid defect
`MvPolynomial.firstDividedDifference`, the ordered evaluation `TauCeti.orderedProdEval` and the
cyclotomic quotient `TauCeti.KLR.CyclotomicQuiverHeckeAlgebra`; the height of `ν` is Mathlib's
`Finsupp.degree ν`. Two things are proved: the transposition of two adjacent letters of a Stendhal
word that are not both red is again a Stendhal word (`StendhalSeq.swap`, via `swap_adj_of_lt`), so
that the relation `σ_p e(w) = e(s_p w) σ_p` can be stated; and the block idempotent of `ν` in Tau
Ceti's cyclotomic quotient is idempotent (`isIdempotentElem_cyclotomicBlockIdempotent`), so that
`R^Λ(ν)` can be named as its corner.

Stendhal words are positional (README, Conventions 5): a word for black content `ν` and `ℓ` red
strands is a function `Fin (Finsupp.degree ν + ℓ) → ν.support ⊕ Fin ℓ` taking each black colour `i`
exactly `ν i` times and each red label exactly once, red labels increasing from left to right. The
extension of `Q` to red letters is `pairQ`, and `T̃^λ(ν)` is the quotient of the free algebra by
`StendhalRel`, which is Tau Ceti's `TauCeti.KLR.QuiverHeckeAlgebra.Rel` for the extended `Q`, on
Stendhal words rather than all colour sequences, together with the vanishing of red dots and red-red
crossings (README §1.1). The extended `Q` is not a parameter family (`Q_{r,s} = 0` on two red
letters), so the presentation is written out here rather than obtained from Tau Ceti's. `T^λ(ν)` is
the further quotient by the violating idempotents. Lean indices are `0`-based: README position `p`
is `p − 1` here.

Stated: the basis theorem for `T̃^λ(ν)` over every commutative ring (`basis_theorem`, README §1.3);
the gradings (`directSumDecomposition_stendhalGrading`, README §1.2); the two degenerate cases
`ν = 0` and `ℓ = 0` (README §1.1, Checks); the cyclotomic comparison `T^{(Λ)}(ν) ≅ R^Λ(ν)` over
every commutative ring (`nonempty_cyclotomicEquiv`, README §1.4); finite-dimensionality over a field
for homogeneous parameters (`finite_tensorProductAlgebra`, README §4.2); and freeness of finite rank
of the graded split Grothendieck group over a field (`free_finite_laurentK0`, README Layer 3). Not
stated: the isomorphism `K₀(T^λ) ≅ V_𝒜(λ₁) ⊗ ⋯ ⊗ V_𝒜(λ_ℓ)`, which lacks the modules `V_𝒜(λ)`
(KLRAlgebras §6.1, not at the pins) and the functors of README Layer 2; the stratification and the
tensor product categorification, which lack StratifiedAlgebras' predicates (not at the pins) and the
2-category `𝒰(𝔤)` of TwoKacMoodyAlgebras; and Layers 6–10, which lack derived tensor products of
graded bimodules, framed tangles and the ribbon category of quantum group modules.
-/

noncomputable section

namespace TauCetiRoadmap.TensorProductAlgebrasAndKnotHomology

open MvPolynomial

open TauCeti (SymmetrizableDatum orderedProdEval)
open TauCeti.KLR (Parameters QuiverHeckeAlgebra CyclotomicQuiverHeckeAlgebra)


/-! ## Layer 1: Stendhal words and the presentation -/

section Words

variable {ι : Type*} [DecidableEq ι]

/-- Positional Stendhal words for black content `ν` and `ℓ` red strands (README, Conventions 5):
each black colour `i` occurs `ν i` times, each red label once, and red labels increase from left
to right. -/
def StendhalSeq (ν : ι →₀ ℕ) (ℓ : ℕ) : Type _ :=
  {w : Fin (Finsupp.degree ν + ℓ) → ν.support ⊕ Fin ℓ //
    (∀ j : ν.support, (Finset.univ.filter (w · = Sum.inl j)).card = ν j) ∧
    (∀ r : Fin ℓ, (Finset.univ.filter (w · = Sum.inr r)).card = 1) ∧
    (∀ a b : Fin (Finsupp.degree ν + ℓ), ∀ r s : Fin ℓ,
      w a = Sum.inr r → w b = Sum.inr s → a ≤ b → r ≤ s)}

instance (ν : ι →₀ ℕ) (ℓ : ℕ) : Fintype (StendhalSeq ν ℓ) := by unfold StendhalSeq; infer_instance
instance (ν : ι →₀ ℕ) (ℓ : ℕ) : DecidableEq (StendhalSeq ν ℓ) := by
  unfold StendhalSeq; infer_instance

variable {ν : ι →₀ ℕ} {ℓ : ℕ}

/-- The letter at position `a`: a black colour (`Sum.inl`) or a red label (`Sum.inr`). -/
def StendhalSeq.letter (w : StendhalSeq ν ℓ) (a : Fin (Finsupp.degree ν + ℓ)) : ι ⊕ Fin ℓ :=
  Sum.map Subtype.val id (w.1 a)

/-- Position `a` of `w` carries a red letter. -/
def StendhalSeq.IsRed (w : StendhalSeq ν ℓ) (a : Fin (Finsupp.degree ν + ℓ)) : Prop :=
  (w.1 a).isRight = true

instance (w : StendhalSeq ν ℓ) (a : Fin (Finsupp.degree ν + ℓ)) : Decidable (w.IsRed a) := by
  unfold StendhalSeq.IsRed; infer_instance

/-- A word is violating if its first letter is black (README §1.1). -/
def StendhalSeq.IsViolating (w : StendhalSeq ν ℓ) : Prop :=
  ∃ h : 0 < Finsupp.degree ν + ℓ, ¬ w.IsRed ⟨0, h⟩

instance (w : StendhalSeq ν ℓ) : Decidable w.IsViolating := by
  unfold StendhalSeq.IsViolating; infer_instance

/-- Transposing two adjacent positions inverts the order of `a ≤ b` only for `a = p`,
`b = p + 1`. -/
theorem swap_adj_of_lt {N p : ℕ} (hp : p + 1 < N) (a b : Fin N) (hab : a ≤ b)
    (h : Equiv.swap (⟨p, by omega⟩ : Fin N) ⟨p + 1, hp⟩ b <
      Equiv.swap (⟨p, by omega⟩ : Fin N) ⟨p + 1, hp⟩ a) :
    Equiv.swap (⟨p, by omega⟩ : Fin N) ⟨p + 1, hp⟩ a = ⟨p + 1, hp⟩ ∧
      Equiv.swap (⟨p, by omega⟩ : Fin N) ⟨p + 1, hp⟩ b = ⟨p, by omega⟩ := by
  obtain ⟨a, ha⟩ := a
  obtain ⟨b, hb⟩ := b
  rw [Fin.mk_le_mk] at hab
  simp only [Equiv.swap_apply_def, Fin.mk.injEq] at h ⊢
  split_ifs at h ⊢ <;> rw [Fin.mk_lt_mk] at h <;> omega

/-- `s_p w`, exchanging the letters at positions `p` and `p + 1`, when they are not both red. -/
def StendhalSeq.swap (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) (w : StendhalSeq ν ℓ)
    (h : ¬ (w.IsRed ⟨p, by omega⟩ ∧ w.IsRed ⟨p + 1, hp⟩)) : StendhalSeq ν ℓ :=
  ⟨w.1 ∘ Equiv.swap ⟨p, by omega⟩ ⟨p + 1, hp⟩, by
    refine ⟨fun j => ?_, fun r => ?_, ?_⟩
    · refine Eq.trans ?_ (w.2.1 j)
      exact Finset.card_equiv (Equiv.swap ⟨p, by omega⟩ ⟨p + 1, hp⟩) (by simp)
    · refine Eq.trans ?_ (w.2.2.1 r)
      exact Finset.card_equiv (Equiv.swap ⟨p, by omega⟩ ⟨p + 1, hp⟩) (by simp)
    · intro a b r s ha hb hab
      simp only [Function.comp_apply] at ha hb
      rcases le_or_gt (Equiv.swap (⟨p, by omega⟩ : Fin (Finsupp.degree ν + ℓ)) ⟨p + 1, hp⟩ a)
          (Equiv.swap (⟨p, by omega⟩ : Fin (Finsupp.degree ν + ℓ)) ⟨p + 1, hp⟩ b) with hσ | hσ
      · exact w.2.2.2 _ _ r s ha hb hσ
      · exfalso
        obtain ⟨h₁, h₂⟩ := swap_adj_of_lt hp a b hab hσ
        rw [h₁] at ha
        rw [h₂] at hb
        exact h ⟨by simp [StendhalSeq.IsRed, hb], by simp [StendhalSeq.IsRed, ha]⟩⟩

end Words

section Presentation

variable {ι : Type*} [DecidableEq ι]
variable {D : SymmetrizableDatum ι} {k : Type*} [CommRing k] {ℓ : ℕ}

/-- `Q` extended to all letters (README §1.1): `Q_{i,r}(u, v) = u^{λ_r(i)}`,
`Q_{r,i}(u, v) = v^{λ_r(i)}` and `Q_{r,s} = 0` for a black colour `i` and red labels `r`, `s`. -/
def pairQ (P : Parameters D k) (lam : Fin ℓ → ι → ℕ) :
    ι ⊕ Fin ℓ → ι ⊕ Fin ℓ → MvPolynomial (Fin 2) k
  | .inl i, .inl j => P.Q i j
  | .inl i, .inr r => X 0 ^ lam r i
  | .inr r, .inl i => X 1 ^ lam r i
  | .inr _, .inr _ => 0

/-- Generators of `T̃^λ(ν)`: idempotents `e(w)`, dots `y_p` and crossings `σ_p`. -/
inductive StendhalGen (ν : ι →₀ ℕ) (ℓ : ℕ)
  | idem (w : StendhalSeq ν ℓ)
  | dot (p : Fin (Finsupp.degree ν + ℓ))
  | cross (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ)

variable (k) in
/-- `e(w)` in the free algebra. -/
def e (ν : ι →₀ ℕ) (ℓ : ℕ) (w : StendhalSeq ν ℓ) : FreeAlgebra k (StendhalGen ν ℓ) :=
  FreeAlgebra.ι k (.idem w)
variable (k) in
/-- `y_p` in the free algebra. -/
def y (ν : ι →₀ ℕ) (ℓ : ℕ) (p : Fin (Finsupp.degree ν + ℓ)) : FreeAlgebra k (StendhalGen ν ℓ) :=
  FreeAlgebra.ι k (.dot p)
variable (k) in
/-- `σ_p` in the free algebra. -/
def σ (ν : ι →₀ ℕ) (ℓ : ℕ) (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) :
    FreeAlgebra k (StendhalGen ν ℓ) :=
  FreeAlgebra.ι k (.cross p hp)

/-- The relations of README §1.1: those of KLRAlgebras §1.1 (Tau Ceti's
`TauCeti.KLR.QuiverHeckeAlgebra.Rel`) for the colour sequence of each word, with `Q` extended by
`pairQ`, together with the vanishing of dots on red strands and of crossings
of two red strands. The cost relation is `cross_sq` on a red-black pair, the red triple
correction is `braid` on `(i, r, i)`, and the dumb triples are `braid` on the other triples with
one red letter, whose letters at positions `p` and `p + 2` differ. -/
inductive StendhalRel {ν : ι →₀ ℕ} (P : Parameters D k) (lam : Fin ℓ → ι → ℕ) :
    FreeAlgebra k (StendhalGen ν ℓ) → FreeAlgebra k (StendhalGen ν ℓ) → Prop
  | idem_mul (w w' : StendhalSeq ν ℓ) :
      StendhalRel P lam (e k ν ℓ w * e k ν ℓ w') (if w = w' then e k ν ℓ w else 0)
  | sum_idem : StendhalRel P lam (∑ w, e k ν ℓ w) 1
  | dot_idem (a : Fin (Finsupp.degree ν + ℓ)) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam (y k ν ℓ a * e k ν ℓ w) (e k ν ℓ w * y k ν ℓ a)
  | red_dot (a : Fin (Finsupp.degree ν + ℓ)) (w : StendhalSeq ν ℓ) (h : w.IsRed a) :
      StendhalRel P lam (y k ν ℓ a * e k ν ℓ w) 0
  | cross_idem (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) (w : StendhalSeq ν ℓ)
      (h : ¬ (w.IsRed ⟨p, by omega⟩ ∧ w.IsRed ⟨p + 1, hp⟩)) :
      StendhalRel P lam (σ k ν ℓ p hp * e k ν ℓ w) (e k ν ℓ (w.swap p hp h) * σ k ν ℓ p hp)
  | red_cross (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) (w : StendhalSeq ν ℓ)
      (h : w.IsRed ⟨p, by omega⟩ ∧ w.IsRed ⟨p + 1, hp⟩) :
      StendhalRel P lam (σ k ν ℓ p hp * e k ν ℓ w) 0
  | dot_dot (a b : Fin (Finsupp.degree ν + ℓ)) :
      StendhalRel P lam (y k ν ℓ a * y k ν ℓ b) (y k ν ℓ b * y k ν ℓ a)
  | cross_dot (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) (a : Fin (Finsupp.degree ν + ℓ))
      (ha : a.1 ≠ p ∧ a.1 ≠ p + 1) :
      StendhalRel P lam (σ k ν ℓ p hp * y k ν ℓ a) (y k ν ℓ a * σ k ν ℓ p hp)
  | cross_cross (p q : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) (hq : q + 1 < Finsupp.degree ν + ℓ)
      (h : p + 1 < q) :
      StendhalRel P lam (σ k ν ℓ p hp * σ k ν ℓ q hq) (σ k ν ℓ q hq * σ k ν ℓ p hp)
  | cross_dot_succ (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam (σ k ν ℓ p hp * y k ν ℓ ⟨p + 1, hp⟩ * e k ν ℓ w)
        ((y k ν ℓ ⟨p, by omega⟩ * σ k ν ℓ p hp +
          if w.letter ⟨p, by omega⟩ = w.letter ⟨p + 1, hp⟩ then 1 else 0) * e k ν ℓ w)
  | dot_succ_cross (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam (y k ν ℓ ⟨p + 1, hp⟩ * σ k ν ℓ p hp * e k ν ℓ w)
        ((σ k ν ℓ p hp * y k ν ℓ ⟨p, by omega⟩ +
          if w.letter ⟨p, by omega⟩ = w.letter ⟨p + 1, hp⟩ then 1 else 0) * e k ν ℓ w)
  | cross_sq (p : ℕ) (hp : p + 1 < Finsupp.degree ν + ℓ) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam (σ k ν ℓ p hp * σ k ν ℓ p hp * e k ν ℓ w)
        (orderedProdEval ![y k ν ℓ ⟨p, by omega⟩, y k ν ℓ ⟨p + 1, hp⟩]
          (pairQ P lam (w.letter ⟨p, by omega⟩) (w.letter ⟨p + 1, hp⟩)) * e k ν ℓ w)
  | braid (p : ℕ) (hp : p + 2 < Finsupp.degree ν + ℓ) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam
        ((σ k ν ℓ (p + 1) (by omega) * σ k ν ℓ p (by omega) * σ k ν ℓ (p + 1) (by omega) -
            σ k ν ℓ p (by omega) * σ k ν ℓ (p + 1) (by omega) * σ k ν ℓ p (by omega)) * e k ν ℓ w)
        ((if w.letter ⟨p, by omega⟩ = w.letter ⟨p + 2, hp⟩ then
            orderedProdEval
                ![y k ν ℓ ⟨p, by omega⟩, y k ν ℓ ⟨p + 2, hp⟩, y k ν ℓ ⟨p + 1, by omega⟩]
              (firstDividedDifference
                (pairQ P lam (w.letter ⟨p, by omega⟩) (w.letter ⟨p + 1, by omega⟩)))
          else 0) * e k ν ℓ w)

variable (P : Parameters D k) (lam : Fin ℓ → ι → ℕ) (ν : ι →₀ ℕ)

/-- The unreduced tensor product algebra `T̃^λ(ν)` over `k` (README §1.1), for the sequence of
dominant weights `lam r : ι → ℕ`, `r : Fin ℓ`. -/
abbrev TildeTensorProductAlgebra : Type _ := RingQuot (StendhalRel (ν := ν) P lam)

/-- The image of a generator in `T̃^λ(ν)`. -/
def tgen (g : StendhalGen ν ℓ) : TildeTensorProductAlgebra P lam ν :=
  RingQuot.mkAlgHom k (StendhalRel P lam) (FreeAlgebra.ι k g)

/-- The relations of `T^λ(ν)`: those of `T̃^λ(ν)` and `e(w) = 0` when the first letter of `w` is
black (README §1.1). -/
inductive TensorRel : FreeAlgebra k (StendhalGen ν ℓ) → FreeAlgebra k (StendhalGen ν ℓ) → Prop
  | stendhal {a b : FreeAlgebra k (StendhalGen ν ℓ)} (h : StendhalRel P lam a b) : TensorRel a b
  | viol (w : StendhalSeq ν ℓ) (h : w.IsViolating) : TensorRel (e k ν ℓ w) 0

/-- Webster's tensor product algebra `T^λ(ν)` (README §1.1), the quotient of `T̃^λ(ν)` by the
ideal generated by the violating idempotents. -/
abbrev TensorProductAlgebra : Type _ := RingQuot (TensorRel P lam ν)

/-- The image of a generator in `T^λ(ν)`. -/
def gen (g : StendhalGen ν ℓ) : TensorProductAlgebra P lam ν :=
  RingQuot.mkAlgHom k (TensorRel P lam ν) (FreeAlgebra.ι k g)

end Presentation

/-! ## Layer 1: grading, basis and the cyclotomic case -/

section Basis

variable {ι : Type*} [DecidableEq ι]
variable {D : SymmetrizableDatum ι} {k : Type*} [CommRing k] {ℓ : ℕ}
variable (P : Parameters D k) (lam : Fin ℓ → ι → ℕ) (ν : ι →₀ ℕ)

/-- `σ_ŵ` for a word in the simple transpositions of the positions. -/
def sigmaWord (ω : List (Fin (Finsupp.degree ν + ℓ - 1))) : TildeTensorProductAlgebra P lam ν :=
  (ω.map fun r => tgen P lam ν (.cross r.1 (by have := r.2; omega))).prod

/-- `y^a = y₀^(a₀) ⋯ y_(N−1)^(a_(N−1))`. -/
def dotMonomial (a : Fin (Finsupp.degree ν + ℓ) →₀ ℕ) : TildeTensorProductAlgebra P lam ν :=
  ((List.finRange (Finsupp.degree ν + ℓ)).map fun p => tgen P lam ν (.dot p) ^ a p).prod

/-- The index set of the basis of README §1.3: a word `w`, a permutation `σ` admissible for `w`
(it preserves the relative order of the red positions of `w`), and dots on black positions. -/
def BasisIndex : Type _ :=
  {x : Equiv.Perm (Fin (Finsupp.degree ν + ℓ)) × (Fin (Finsupp.degree ν + ℓ) →₀ ℕ) ×
      StendhalSeq ν ℓ //
    (∀ a b, x.2.2.IsRed a → x.2.2.IsRed b → a < b → x.1 a < x.1 b) ∧
    ∀ a, x.2.2.IsRed a → x.2.1 a = 0}

/-- The basis theorem for `T̃^λ(ν)` (Webster, *Knot invariants and higher representation
theory*, Prop. 4.16, over a field; README §1.3 for every commutative ring, by base change from the
universal parameter ring), for every choice of reduced words. -/
theorem basis_theorem
    (ŵ : Equiv.Perm (Fin (Finsupp.degree ν + ℓ)) → List (Fin (Finsupp.degree ν + ℓ - 1)))
    (hŵ : ∀ σ, (TauCeti.permCoxeterSystem (Finsupp.degree ν + ℓ)).IsReduced (ŵ σ) ∧
      (TauCeti.permCoxeterSystem (Finsupp.degree ν + ℓ)).wordProd (ŵ σ) = σ) :
    LinearIndependent k (fun x : BasisIndex ν =>
        sigmaWord P lam ν (ŵ x.1.1) * dotMonomial P lam ν x.1.2.1 *
          tgen P lam ν (.idem x.1.2.2)) ∧
      Submodule.span k (Set.range (fun x : BasisIndex ν =>
        sigmaWord P lam ν (ŵ x.1.1) * dotMonomial P lam ν x.1.2.1 *
          tgen P lam ν (.idem x.1.2.2))) = ⊤ :=
  sorry

/-- The degree of a generator placed on the idempotent `e(w)` (README §1.2, Webster Def. 4.4): a
dot on a black `i`-strand has degree `2dᵢ`, a crossing of black strands `i`, `j` has degree
`−dᵢaᵢⱼ`, and a crossing of a black `i`-strand with the red strand `r` has degree `dᵢλ_r(i)`. -/
def genDegree : StendhalGen ν ℓ → StendhalSeq ν ℓ → ℤ
  | .idem _, _ => 0
  | .dot a, w =>
      match w.letter a with
      | .inl i => 2 * D.symmetrizer i
      | .inr _ => 0
  | .cross p hp, w =>
      match w.letter ⟨p, by omega⟩, w.letter ⟨p + 1, hp⟩ with
      | .inl i, .inl j => -(D.symmetrizer i * D.cartan i j)
      | .inl i, .inr r => D.symmetrizer i * lam r i
      | .inr r, .inl i => D.symmetrizer i * lam r i
      | .inr _, .inr _ => 0

/-- The degree-`d` part of `T̃^λ(ν)`: the span of products of generators placed on idempotents
whose degrees sum to `d`. -/
def stendhalGrading (d : ℤ) : Submodule k (TildeTensorProductAlgebra P lam ν) :=
  Submodule.span k {x | ∃ l : List (StendhalGen ν ℓ × StendhalSeq ν ℓ),
    (l.map fun g => genDegree (D := D) lam ν g.1 g.2).sum = d ∧
      x = (l.map fun g => tgen P lam ν g.1 * tgen P lam ν (.idem g.2)).prod}

/-- The degree-`d` part of `T^λ(ν)`, defined in the same way. -/
def tensorGrading (d : ℤ) : Submodule k (TensorProductAlgebra P lam ν) :=
  Submodule.span k {x | ∃ l : List (StendhalGen ν ℓ × StendhalSeq ν ℓ),
    (l.map fun g => genDegree (D := D) lam ν g.1 g.2).sum = d ∧
      x = (l.map fun g => gen P lam ν g.1 * gen P lam ν (.idem g.2)).prod}

/-- For homogeneous parameters, `T̃^λ(ν)` is graded by `stendhalGrading` (README §1.2). -/
theorem directSumDecomposition_stendhalGrading (hP : P.IsHomogeneous) :
    Nonempty (DirectSum.Decomposition (stendhalGrading P lam ν)) :=
  sorry

/-- For homogeneous parameters, `T^λ(ν)` is graded by `tensorGrading` (README §1.2). -/
theorem directSumDecomposition_tensorGrading (hP : P.IsHomogeneous) :
    Nonempty (DirectSum.Decomposition (tensorGrading P lam ν)) :=
  sorry

/-- With no black strands, `T^λ(0) = k`: the only word is the sequence of red letters (README
§1.1, Checks). A sanity check on the presentation, not a target in its own right. -/
theorem nonempty_algEquiv_zero : Nonempty (TensorProductAlgebra P lam 0 ≃ₐ[k] k) :=
  sorry

/-- With no red strands and `ν ≠ 0`, every word is violating and `T^∅(ν) = 0` (README §1.1,
Checks). A sanity check on the presentation, not a target in its own right. -/
theorem subsingleton_of_isEmpty (lam₀ : Fin 0 → ι → ℕ) (hν : ν ≠ 0) :
    Subsingleton (TensorProductAlgebra P lam₀ ν) :=
  sorry

/-- The colours of `supp ν`, embedded in `ι`. The algebras of block `ν` only see these colours. -/
abbrev supportEmb : ν.support ↪ ι := Function.Embedding.subtype (· ∈ ν.support)

/-- The block idempotent `e(ν) = Σ e(𝐢)`, over the sequences `𝐢` of black content `ν`, in Tau Ceti's
cyclotomic quiver Hecke algebra `R^Λ_n` (`n` the height of `ν`) on the colours of `supp ν`. -/
def cyclotomicBlockIdempotent (Λ : ι → ℕ) :
    CyclotomicQuiverHeckeAlgebra (P.restrict (supportEmb ν)) (Finsupp.degree ν)
      (Λ ∘ supportEmb ν) :=
  ∑ i ∈ Finset.univ.filter (fun i : Fin (Finsupp.degree ν) → ν.support =>
      ∀ j, (Finset.univ.filter (i · = j)).card = ν j),
    CyclotomicQuiverHeckeAlgebra.mkAlgHom (QuiverHeckeAlgebra.e i)

/-- The block idempotent `e(ν)` is idempotent, so that its corner `R^Λ(ν) = e(ν) R^Λ_n e(ν)` is
defined (README §1.4). -/
theorem isIdempotentElem_cyclotomicBlockIdempotent (Λ : ι → ℕ) :
    IsIdempotentElem (cyclotomicBlockIdempotent P ν Λ) := by
  unfold IsIdempotentElem cyclotomicBlockIdempotent
  rw [Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  simp_rw [← map_mul, QuiverHeckeAlgebra.e_mul_e, apply_ite, map_zero]
  rw [Finset.sum_ite_eq_of_mem _ _ _ hi]

/-- The cyclotomic case (Webster, *Knot invariants and higher representation theory*, Thm. 4.18;
README §1.4): with one red strand labelled `Λ`, `T^{(Λ)}(ν) ≅ R^Λ(ν)`, over every commutative ring
and for all parameters, by adding the red strand on the left of a KLR diagram. Here `R^Λ(ν)` is
the corner `e(ν) R^Λ_n e(ν)` of Tau Ceti's `CyclotomicQuiverHeckeAlgebra`. -/
theorem nonempty_cyclotomicEquiv (Λ : ι → ℕ) :
    Nonempty (TensorProductAlgebra P (fun _ : Fin 1 => Λ) ν ≃ₐ[k]
      (isIdempotentElem_cyclotomicBlockIdempotent P ν Λ).Corner) :=
  sorry

end Basis

/-! ## Layers 3–4: finiteness and the Grothendieck group over a field -/

section Field

universe u v

variable {ι : Type u} [DecidableEq ι] {D : SymmetrizableDatum ι} {K : Type v} [Field K]
  {ℓ : ℕ} (P : Parameters D K) (lam : Fin ℓ → ι → ℕ) (ν : ι →₀ ℕ)

/-- Over a field and for homogeneous parameters, `T^λ(ν)` is finite-dimensional (README §4.2:
Webster, Lemma 5.25 and Prop. 5.31, with the finiteness of `R^{|λ|}` from KLRAlgebras §6.2; Webster
assumes homogeneous parameters throughout). -/
theorem finite_tensorProductAlgebra (hP : P.IsHomogeneous) :
    Module.Finite K (TensorProductAlgebra P lam ν) :=
  sorry

/-- Over a field and for homogeneous parameters, the graded split Grothendieck group of finitely
generated graded projective `T^λ(ν)`-modules is free of finite rank over `ℤ[q, q⁻¹]` (README
Layer 3; its rank is the dimension of the weight `|λ| − ν` space of `V(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)`). This
follows from `finite_tensorProductAlgebra` by graded Krull–Schmidt, as for every finite-dimensional
graded algebra over a field; it does not test the comparison `K₀(T^λ) ≅ V_𝒜(λ)` of README
Layer 3, which is not stated here. -/
theorem free_finite_laurentK0 (hP : P.IsHomogeneous) :
    Module.Free (LaurentPolynomial ℤ)
        (TauCeti.LaurentK0.{max u v}
          (TauCeti.gradedFiniteProjectiveModulesExactStructure (tensorGrading P lam ν))) ∧
      Module.Finite (LaurentPolynomial ℤ)
        (TauCeti.LaurentK0.{max u v}
          (TauCeti.gradedFiniteProjectiveModulesExactStructure (tensorGrading P lam ν))) :=
  sorry

end Field

end TauCetiRoadmap.TensorProductAlgebrasAndKnotHomology
