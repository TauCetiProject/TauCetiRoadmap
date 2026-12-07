/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCeti.GroupTheory.Perm.Coxeter
import TauCeti.Algebra.Category.GradedModuleCat.CartanMap.Basic

/-!
# Tensor product algebras and knot homology: target signatures

This file is not the roadmap: the roadmap is `README.md`, which is definitive. This file is read
as suggested forms, never as an exhaustive checklist. It states some of the roadmap's targets
against the pinned Mathlib and Tau Ceti and local copies of KLRAlgebras' definitions, each with
`sorry`, on carriers the README builds. One thing is proved: the transposition of two adjacent
letters of a Stendhal word that are not both red is again a Stendhal word (`StendhalSeq.swap`, via
`swap_adj_of_lt`), so that the relation `σ_p e(w) = e(s_p w) σ_p` can be stated.

Stendhal words are positional (README, Conventions 5): a word for black content `ν` and `ℓ` red
strands is a function `Fin (height ν + ℓ) → ν.support ⊕ Fin ℓ` taking each black colour `i`
exactly `ν i` times and each red label exactly once, red labels increasing from left to right.
The extension of `Q` to red letters is `pairQ`, and `T̃^λ(ν)` is the quotient of the free algebra
by `StendhalRel`, which is KLRAlgebras' `Rel` for the extended `Q` together with the vanishing of
red dots and red-red crossings (README §1.1). `T^λ(ν)` is the further quotient by the violating
idempotents. Lean indices are `0`-based: README position `p` is `p − 1` here.

Stated: the basis theorem for `T̃^λ(ν)` over every commutative ring (`basis_theorem`, README §1.3);
the gradings (`directSumDecomposition_stendhalGrading`, README §1.2); the two degenerate cases
`ν = 0` and `ℓ = 0` (README §1.1, Checks); the cyclotomic comparison `T^{(Λ)}(ν) ≅ R^Λ(ν)` over every
commutative ring (`nonempty_cyclotomicEquiv`, README §1.4); finite-dimensionality over a field for
homogeneous parameters (`finite_tensorProductAlgebra`, README §4.2); and freeness of finite rank of the graded split
Grothendieck group over a field (`free_finite_laurentK0`, README Layer 3). Not stated: the
isomorphism `K₀(T^λ) ≅ V_𝒜(λ₁) ⊗ ⋯ ⊗ V_𝒜(λ_ℓ)`, which lacks the modules `V_𝒜(λ)` (KLRAlgebras §6.1,
not at the pins) and the functors of README Layer 2; the stratification and the tensor product
categorification, which lack StratifiedAlgebras' predicates (not at the pins) and the 2-category
`𝒰(𝔤)` of TwoKacMoodyAlgebras; and Layers 6–10, which lack derived tensor products of graded
bimodules, framed tangles and the ribbon category of quantum group modules.
-/

noncomputable section

namespace TauCetiRoadmap.TensorProductAlgebrasAndKnotHomology

open MvPolynomial

/-! ## Local copy: KLRAlgebras, Conventions and §1.1 -/

/-- Local copy of KLRAlgebras, Conventions: a generalized Cartan matrix with a symmetrizer. -/
structure SymmetrizedCartanMatrix (ι : Type*) where
  cartan : Matrix ι ι ℤ
  symmetrizer : ι → ℕ
  cartan_self (i : ι) : cartan i i = 2
  cartan_nonpos {i j : ι} : i ≠ j → cartan i j ≤ 0
  symmetrizer_pos (i : ι) : 0 < symmetrizer i
  symmetrizer_mul_cartan (i j : ι) :
    (symmetrizer i : ℤ) * cartan i j = symmetrizer j * cartan j i

section KLR

variable {ι : Type*} [DecidableEq ι]
/-- Local copy of KLRAlgebras §1.1: units `tᵢⱼ` (`tᵢⱼ = tⱼᵢ` if `aᵢⱼ = 0`), scalars `sᵢⱼ^(pq)`. -/
structure KLRParameters (D : SymmetrizedCartanMatrix ι) (k : Type*) [CommRing k] where
  t : ι → ι → kˣ
  s : ι → ι → ℕ → ℕ → k
  t_symm_of_cartan_eq_zero {i j : ι} : D.cartan i j = 0 → t i j = t j i
  s_symm (i j : ι) (p q : ℕ) : s i j p q = s j i q p

variable {D : SymmetrizedCartanMatrix ι} {k : Type*} [CommRing k]
/-- Local copy of KLRAlgebras §1.1: `sᵢⱼ^(pq) = 0` unless `p dᵢ + q dⱼ = −dᵢ aᵢⱼ`, where it enters `Q`. -/
def KLRParameters.IsHomogeneous (P : KLRParameters D k) : Prop :=
  ∀ i j (p q : ℕ), i ≠ j → (p : ℤ) < -D.cartan i j → (q : ℤ) < -D.cartan j i → P.s i j p q ≠ 0 →
    (p * D.symmetrizer i + q * D.symmetrizer j : ℤ) = -(D.symmetrizer i * D.cartan i j)

/-- Local copy of KLRAlgebras §1.1: `Qᵢⱼ(u, v)`, with `u = X 0` and `v = X 1`. -/
def KLRParameters.Q (P : KLRParameters D k) (i j : ι) : MvPolynomial (Fin 2) k :=
  if i = j then 0
  else if D.cartan i j = 0 then C (P.t i j : k)
  else C (P.t i j : k) * X 0 ^ (-D.cartan i j).toNat +
    (∑ p ∈ Finset.range (-D.cartan i j).toNat, ∑ q ∈ Finset.range (-D.cartan j i).toNat,
      C (P.s i j p q) * X 0 ^ p * X 1 ^ q) +
    C (P.t j i : k) * X 1 ^ (-D.cartan j i).toNat
/-- Local copy of KLRAlgebras §1.1: `(Q(x₂, x₁) − Q(x₀, x₁))/(x₂ − x₀)`, without division. -/
def braidDefect (Q : MvPolynomial (Fin 2) k) : MvPolynomial (Fin 3) k :=
  ∑ m ∈ Q.support, C (Q.coeff m) *
    (∑ a ∈ Finset.range (m 0), X 2 ^ a * X 0 ^ (m 0 - 1 - a)) * X 1 ^ (m 1)
/-- Local copy of KLRAlgebras §1.1: evaluation, monomials read left to right (commuting arguments). -/
def evalComm {n : ℕ} {A : Type*} [Semiring A] [Algebra k A] (P : MvPolynomial (Fin n) k)
    (a : Fin n → A) : A :=
  ∑ m ∈ P.support, algebraMap k A (P.coeff m) * ((List.finRange n).map fun x => a x ^ m x).prod
/-- Local copy of KLRAlgebras, Conventions: the height of `ν ∈ Q⁺`. -/
def height (ν : ι →₀ ℕ) : ℕ := ν.sum fun _ m => m
end KLR

/-! ## Layer 1: Stendhal words and the presentation -/

section Words

variable {ι : Type*} [DecidableEq ι]

/-- Positional Stendhal words for black content `ν` and `ℓ` red strands (README, Conventions 5):
each black colour `i` occurs `ν i` times, each red label once, and red labels increase from left
to right. -/
def StendhalSeq (ν : ι →₀ ℕ) (ℓ : ℕ) : Type _ :=
  {w : Fin (height ν + ℓ) → ν.support ⊕ Fin ℓ //
    (∀ j : ν.support, (Finset.univ.filter (w · = Sum.inl j)).card = ν j) ∧
    (∀ r : Fin ℓ, (Finset.univ.filter (w · = Sum.inr r)).card = 1) ∧
    (∀ a b : Fin (height ν + ℓ), ∀ r s : Fin ℓ,
      w a = Sum.inr r → w b = Sum.inr s → a ≤ b → r ≤ s)}

instance (ν : ι →₀ ℕ) (ℓ : ℕ) : Fintype (StendhalSeq ν ℓ) := by unfold StendhalSeq; infer_instance
instance (ν : ι →₀ ℕ) (ℓ : ℕ) : DecidableEq (StendhalSeq ν ℓ) := by
  unfold StendhalSeq; infer_instance

variable {ν : ι →₀ ℕ} {ℓ : ℕ}

/-- The letter at position `a`: a black colour (`Sum.inl`) or a red label (`Sum.inr`). -/
def StendhalSeq.letter (w : StendhalSeq ν ℓ) (a : Fin (height ν + ℓ)) : ι ⊕ Fin ℓ :=
  Sum.map Subtype.val id (w.1 a)

/-- Position `a` of `w` carries a red letter. -/
def StendhalSeq.IsRed (w : StendhalSeq ν ℓ) (a : Fin (height ν + ℓ)) : Prop :=
  (w.1 a).isRight = true

instance (w : StendhalSeq ν ℓ) (a : Fin (height ν + ℓ)) : Decidable (w.IsRed a) := by
  unfold StendhalSeq.IsRed; infer_instance

/-- A word is violating if its first letter is black (README §1.1). -/
def StendhalSeq.IsViolating (w : StendhalSeq ν ℓ) : Prop :=
  ∃ h : 0 < height ν + ℓ, ¬ w.IsRed ⟨0, h⟩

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
def StendhalSeq.swap (p : ℕ) (hp : p + 1 < height ν + ℓ) (w : StendhalSeq ν ℓ)
    (h : ¬ (w.IsRed ⟨p, by omega⟩ ∧ w.IsRed ⟨p + 1, hp⟩)) : StendhalSeq ν ℓ :=
  ⟨w.1 ∘ Equiv.swap ⟨p, by omega⟩ ⟨p + 1, hp⟩, by
    refine ⟨fun j => ?_, fun r => ?_, ?_⟩
    · refine Eq.trans ?_ (w.2.1 j)
      exact Finset.card_equiv (Equiv.swap ⟨p, by omega⟩ ⟨p + 1, hp⟩) (by simp)
    · refine Eq.trans ?_ (w.2.2.1 r)
      exact Finset.card_equiv (Equiv.swap ⟨p, by omega⟩ ⟨p + 1, hp⟩) (by simp)
    · intro a b r s ha hb hab
      simp only [Function.comp_apply] at ha hb
      rcases le_or_gt (Equiv.swap (⟨p, by omega⟩ : Fin (height ν + ℓ)) ⟨p + 1, hp⟩ a)
          (Equiv.swap (⟨p, by omega⟩ : Fin (height ν + ℓ)) ⟨p + 1, hp⟩ b) with hσ | hσ
      · exact w.2.2.2 _ _ r s ha hb hσ
      · exfalso
        obtain ⟨h₁, h₂⟩ := swap_adj_of_lt hp a b hab hσ
        rw [h₁] at ha
        rw [h₂] at hb
        exact h ⟨by simp [StendhalSeq.IsRed, hb], by simp [StendhalSeq.IsRed, ha]⟩⟩

end Words

section Presentation

variable {ι : Type*} [DecidableEq ι]
variable {D : SymmetrizedCartanMatrix ι} {k : Type*} [CommRing k] {ℓ : ℕ}

/-- `Q` extended to all letters (README §1.1): `Q_{i,r}(u, v) = u^{λ_r(i)}`,
`Q_{r,i}(u, v) = v^{λ_r(i)}` and `Q_{r,s} = 0` for a black colour `i` and red labels `r`, `s`. -/
def pairQ (P : KLRParameters D k) (lam : Fin ℓ → ι → ℕ) :
    ι ⊕ Fin ℓ → ι ⊕ Fin ℓ → MvPolynomial (Fin 2) k
  | .inl i, .inl j => P.Q i j
  | .inl i, .inr r => X 0 ^ lam r i
  | .inr r, .inl i => X 1 ^ lam r i
  | .inr _, .inr _ => 0

/-- Generators of `T̃^λ(ν)`: idempotents `e(w)`, dots `y_p` and crossings `σ_p`. -/
inductive StendhalGen (ν : ι →₀ ℕ) (ℓ : ℕ)
  | idem (w : StendhalSeq ν ℓ)
  | dot (p : Fin (height ν + ℓ))
  | cross (p : ℕ) (hp : p + 1 < height ν + ℓ)

variable (k) in
/-- `e(w)` in the free algebra. -/
def e (ν : ι →₀ ℕ) (ℓ : ℕ) (w : StendhalSeq ν ℓ) : FreeAlgebra k (StendhalGen ν ℓ) := FreeAlgebra.ι k (.idem w)
variable (k) in
/-- `y_p` in the free algebra. -/
def y (ν : ι →₀ ℕ) (ℓ : ℕ) (p : Fin (height ν + ℓ)) : FreeAlgebra k (StendhalGen ν ℓ) := FreeAlgebra.ι k (.dot p)
variable (k) in
/-- `σ_p` in the free algebra. -/
def σ (ν : ι →₀ ℕ) (ℓ : ℕ) (p : ℕ) (hp : p + 1 < height ν + ℓ) : FreeAlgebra k (StendhalGen ν ℓ) :=
  FreeAlgebra.ι k (.cross p hp)

/-- The relations of README §1.1: those of KLRAlgebras §1.1 for the colour sequence of each word,
with `Q` extended by `pairQ`, together with the vanishing of dots on red strands and of crossings
of two red strands. The cost relation is `cross_sq` on a red-black pair, the red triple
correction is `braid` on `(i, r, i)`, and the dumb triples are `braid` on the other triples with
one red letter, whose letters at positions `p` and `p + 2` differ. -/
inductive StendhalRel {ν : ι →₀ ℕ} (P : KLRParameters D k) (lam : Fin ℓ → ι → ℕ) :
    FreeAlgebra k (StendhalGen ν ℓ) → FreeAlgebra k (StendhalGen ν ℓ) → Prop
  | idem_mul (w w' : StendhalSeq ν ℓ) :
      StendhalRel P lam (e k ν ℓ w * e k ν ℓ w') (if w = w' then e k ν ℓ w else 0)
  | sum_idem : StendhalRel P lam (∑ w, e k ν ℓ w) 1
  | dot_idem (a : Fin (height ν + ℓ)) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam (y k ν ℓ a * e k ν ℓ w) (e k ν ℓ w * y k ν ℓ a)
  | red_dot (a : Fin (height ν + ℓ)) (w : StendhalSeq ν ℓ) (h : w.IsRed a) :
      StendhalRel P lam (y k ν ℓ a * e k ν ℓ w) 0
  | cross_idem (p : ℕ) (hp : p + 1 < height ν + ℓ) (w : StendhalSeq ν ℓ)
      (h : ¬ (w.IsRed ⟨p, by omega⟩ ∧ w.IsRed ⟨p + 1, hp⟩)) :
      StendhalRel P lam (σ k ν ℓ p hp * e k ν ℓ w) (e k ν ℓ (w.swap p hp h) * σ k ν ℓ p hp)
  | red_cross (p : ℕ) (hp : p + 1 < height ν + ℓ) (w : StendhalSeq ν ℓ)
      (h : w.IsRed ⟨p, by omega⟩ ∧ w.IsRed ⟨p + 1, hp⟩) :
      StendhalRel P lam (σ k ν ℓ p hp * e k ν ℓ w) 0
  | dot_dot (a b : Fin (height ν + ℓ)) :
      StendhalRel P lam (y k ν ℓ a * y k ν ℓ b) (y k ν ℓ b * y k ν ℓ a)
  | cross_dot (p : ℕ) (hp : p + 1 < height ν + ℓ) (a : Fin (height ν + ℓ))
      (ha : a.1 ≠ p ∧ a.1 ≠ p + 1) :
      StendhalRel P lam (σ k ν ℓ p hp * y k ν ℓ a) (y k ν ℓ a * σ k ν ℓ p hp)
  | cross_cross (p q : ℕ) (hp : p + 1 < height ν + ℓ) (hq : q + 1 < height ν + ℓ)
      (h : p + 1 < q) :
      StendhalRel P lam (σ k ν ℓ p hp * σ k ν ℓ q hq) (σ k ν ℓ q hq * σ k ν ℓ p hp)
  | cross_dot_succ (p : ℕ) (hp : p + 1 < height ν + ℓ) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam (σ k ν ℓ p hp * y k ν ℓ ⟨p + 1, hp⟩ * e k ν ℓ w)
        ((y k ν ℓ ⟨p, by omega⟩ * σ k ν ℓ p hp +
          if w.letter ⟨p, by omega⟩ = w.letter ⟨p + 1, hp⟩ then 1 else 0) * e k ν ℓ w)
  | dot_succ_cross (p : ℕ) (hp : p + 1 < height ν + ℓ) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam (y k ν ℓ ⟨p + 1, hp⟩ * σ k ν ℓ p hp * e k ν ℓ w)
        ((σ k ν ℓ p hp * y k ν ℓ ⟨p, by omega⟩ +
          if w.letter ⟨p, by omega⟩ = w.letter ⟨p + 1, hp⟩ then 1 else 0) * e k ν ℓ w)
  | cross_sq (p : ℕ) (hp : p + 1 < height ν + ℓ) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam (σ k ν ℓ p hp * σ k ν ℓ p hp * e k ν ℓ w)
        (evalComm (pairQ P lam (w.letter ⟨p, by omega⟩) (w.letter ⟨p + 1, hp⟩))
          ![y k ν ℓ ⟨p, by omega⟩, y k ν ℓ ⟨p + 1, hp⟩] * e k ν ℓ w)
  | braid (p : ℕ) (hp : p + 2 < height ν + ℓ) (w : StendhalSeq ν ℓ) :
      StendhalRel P lam
        ((σ k ν ℓ (p + 1) (by omega) * σ k ν ℓ p (by omega) * σ k ν ℓ (p + 1) (by omega) -
            σ k ν ℓ p (by omega) * σ k ν ℓ (p + 1) (by omega) * σ k ν ℓ p (by omega)) * e k ν ℓ w)
        ((if w.letter ⟨p, by omega⟩ = w.letter ⟨p + 2, hp⟩ then
            evalComm (braidDefect
                (pairQ P lam (w.letter ⟨p, by omega⟩) (w.letter ⟨p + 1, by omega⟩)))
              ![y k ν ℓ ⟨p, by omega⟩, y k ν ℓ ⟨p + 1, by omega⟩, y k ν ℓ ⟨p + 2, hp⟩]
          else 0) * e k ν ℓ w)

variable (P : KLRParameters D k) (lam : Fin ℓ → ι → ℕ) (ν : ι →₀ ℕ)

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
variable {D : SymmetrizedCartanMatrix ι} {k : Type*} [CommRing k] {ℓ : ℕ}
variable (P : KLRParameters D k) (lam : Fin ℓ → ι → ℕ) (ν : ι →₀ ℕ)

/-- `σ_ŵ` for a word in the simple transpositions of the positions. -/
def sigmaWord (ω : List (Fin (height ν + ℓ - 1))) : TildeTensorProductAlgebra P lam ν :=
  (ω.map fun r => tgen P lam ν (.cross r.1 (by have := r.2; omega))).prod

/-- `y^a = y₀^(a₀) ⋯ y_(N−1)^(a_(N−1))`. -/
def dotMonomial (a : Fin (height ν + ℓ) →₀ ℕ) : TildeTensorProductAlgebra P lam ν :=
  ((List.finRange (height ν + ℓ)).map fun p => tgen P lam ν (.dot p) ^ a p).prod

/-- The index set of the basis of README §1.3: a word `w`, a permutation `σ` admissible for `w`
(it preserves the relative order of the red positions of `w`), and dots on black positions. -/
def BasisIndex : Type _ :=
  {x : Equiv.Perm (Fin (height ν + ℓ)) × (Fin (height ν + ℓ) →₀ ℕ) × StendhalSeq ν ℓ //
    (∀ a b, x.2.2.IsRed a → x.2.2.IsRed b → a < b → x.1 a < x.1 b) ∧
    ∀ a, x.2.2.IsRed a → x.2.1 a = 0}

/-- The basis theorem for `T̃^λ(ν)` (Webster, *Knot invariants and higher representation
theory*, Prop. 4.16, over a field; README §1.3 for every commutative ring, by base change from the
universal parameter ring), for every choice of reduced words. -/
theorem basis_theorem
    (ŵ : Equiv.Perm (Fin (height ν + ℓ)) → List (Fin (height ν + ℓ - 1)))
    (hŵ : ∀ σ, (TauCeti.permCoxeterSystem (height ν + ℓ)).IsReduced (ŵ σ) ∧
      (TauCeti.permCoxeterSystem (height ν + ℓ)).wordProd (ŵ σ) = σ) :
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

/-- Local copy of KLRAlgebras §6.2 on `T̃^∅(ν)`, which is `R(ν)` (with no red letter, `StendhalRel`
is KLRAlgebras' `Rel`): the cyclotomic relation `y₁^(Λ(i₁)) e(𝐢) = 0`. -/
inductive CycRel (Λ : ι → ℕ) :
    TildeTensorProductAlgebra P ![] ν → TildeTensorProductAlgebra P ![] ν → Prop
  | cyc (h : 0 < height ν + 0) (w : StendhalSeq ν 0) (i : ι) (hi : w.letter ⟨0, h⟩ = .inl i) :
      CycRel Λ (tgen P ![] ν (.dot ⟨0, h⟩) ^ Λ i * tgen P ![] ν (.idem w)) 0

/-- Local copy of KLRAlgebras §6.2: the cyclotomic quotient `R^Λ(ν)`. -/
abbrev CyclotomicKLRAlgebra (Λ : ι → ℕ) : Type _ := RingQuot (CycRel P ν Λ)

/-- The cyclotomic case (Webster, *Knot invariants and higher representation theory*, Thm. 4.18;
README §1.4): with one red strand labelled `Λ`, `T^{(Λ)}(ν) ≅ R^Λ(ν)`, over every commutative ring
and for all parameters, by adding the red strand on the left of a KLR diagram. -/
theorem nonempty_cyclotomicEquiv (Λ : ι → ℕ) :
    Nonempty (TensorProductAlgebra P (fun _ : Fin 1 => Λ) ν ≃ₐ[k] CyclotomicKLRAlgebra P ν Λ) :=
  sorry

end Basis

/-! ## Layers 3–4: finiteness and the Grothendieck group over a field -/

section Field

universe u v

variable {ι : Type u} [DecidableEq ι] {D : SymmetrizedCartanMatrix ι} {K : Type v} [Field K]
  {ℓ : ℕ} (P : KLRParameters D K) (lam : Fin ℓ → ι → ℕ) (ν : ι →₀ ℕ)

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
