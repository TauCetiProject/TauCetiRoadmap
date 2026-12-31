/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import TauCeti.RepresentationTheory.KLR.CrossingDegree
import TauCeti.RepresentationTheory.KLR.Parameters.Homogeneous
import TauCeti.RepresentationTheory.KLR.Presentation

/-!
# Lusztig's perverse sheaves and the geometric realization of KLR algebras: target signatures

This file is not the roadmap: the roadmap is `README.md`, which is definitive. This file states
the roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti, each
with `sorry`, on Tau Ceti's quiver Hecke algebras `TauCeti.KLR.QuiverHeckeAlgebra P n` (the
algebra `R_n = ⊕_(|ν| = n) R(ν)` for a finite vertex set) and parameters `TauCeti.KLR.Parameters`.

A quiver without loops is recorded by its arrow counts `hᵢⱼ` (`LooplessQuiver`); its symmetric
Cartan datum is `quiverCartan`, and the geometric parameters of the README Conventions are
`geometricParameters`, with `Qᵢⱼ(u, v) = (−1)^(hᵢⱼ)(u − v)^(hᵢⱼ+hⱼᵢ)` (`geometricParameters_Q`).
The pinned Tau Ceti has the grading of `QuiverHeckeAlgebra`, in
`TauCeti/RepresentationTheory/KLR/Grading.lean`: `TauCeti.KLR.QuiverHeckeAlgebra.generatorDegree`,
`TauCeti.KLR.QuiverHeckeAlgebra.coloredGenerator` and `TauCeti.KLR.QuiverHeckeAlgebra.gradedPiece`,
the span of words in coloured generators of total degree `d`; for homogeneous parameters the pieces
grade the algebra (`TauCeti.KLR.QuiverHeckeAlgebra.isInternal_gradedPiece`), a `GradedAlgebra`
under `Fact P.IsHomogeneous`. This file states `isMixedGrading_quiverHeckeGrading` on its own
`generatorDegree` and `quiverHeckeGrading`, the span of the products of coloured generators of each
degree, as in KLRAlgebras §1.2. These are the library's `generatorDegree` and `gradedPiece` under
local names, with the same degrees and the same spans; the local `generatorDegree A g i` takes the
generator and the colour sequence as two arguments, with `n` implicit, where the library's
`generatorDegree A n (g, i)` takes them as a pair, with `n` explicit.

The headline theorems of the README summary:

* *Mixedness.* Stated: over a field of characteristic `0` with the geometric parameters, `R_n` is
  mixed (`isMixedGrading_quiverHeckeGrading`, README §5.3). `IsMixedGrading` is the elementary form
  of "graded Morita equivalent to a non-negatively graded algebra with semisimple degree-zero
  part" for an algebra with a complete family of orthogonal degree-zero idempotents.
* *Lusztig's theorem and the comparison with Kashiwara.* Not stated. Lusztig's algebra `𝐟` is at
  the pins (`TauCeti.Half`), but its integral form `_𝒜𝐟`, Kashiwara's global basis
  (KacMoodyPartII §5.3), and on the geometric side perverse sheaves, the categories `𝒬_V` and the
  decomposition theorem (EtaleDualityAndPerverseSheaves §§2.10, 5.6) are not.
* *The Varagnolo–Vasserot theorem and its cyclotomic form.* Not stated: they lack `_𝒜𝐟`, the
  Grothendieck group `K₀(R)` of graded projective `R(ν)`-modules with the map
  `γ : _𝒜𝐟 → K₀(R)` (KLRAlgebras §5.1), the duality `#` (KLRAlgebras §4.3) and the cyclotomic
  quotients' map `V_𝒜(Λ) ≅ K₀(R^Λ)` (KLRAlgebras §6.2).
* *Geometric realization.* Not stated: it lacks the equivariant Borel–Moore homology with its
  convolution product and the equivariant Ext algebras of README Layer 0 (Tau Ceti has the
  Borel–Moore homology of a space through locally finite singular chains, with no equivariant
  version and no convolution).
* *Weighted KLR algebras.* Not stated: the presentation by wKLR diagrams with ghosts (README §7.1)
  is not at the pins.
-/

noncomputable section

namespace TauCetiRoadmap.GeometricKLRAlgebras

open TauCeti TauCeti.KLR MvPolynomial

/-- A quiver without loops on the vertex type `ι`, recorded by the number `h i j` of arrows
`i → j` (README Conventions). -/
structure LooplessQuiver (ι : Type*) where
  h : ι → ι → ℕ
  h_self (i : ι) : h i i = 0

variable {ι : Type*} [DecidableEq ι]

/-- The symmetric generalized Cartan matrix `aᵢⱼ = 2δᵢⱼ − hᵢⱼ − hⱼᵢ` of a quiver without loops,
with all symmetrizers `1` (README Conventions). -/
def quiverCartan (Γ : LooplessQuiver ι) : SymmetrizableDatum ι where
  cartan i j := if i = j then 2 else -((Γ.h i j + Γ.h j i : ℕ) : ℤ)
  isGeneralizedCartan :=
    { diag i := by simp
      offDiag_nonpos i j hij := by simp [hij]
      zero_comm i j := by
        by_cases hij : i = j
        · subst hij; rfl
        · simp [hij, Ne.symm hij, add_comm] }
  symmetrizer _ := 1
  symmetrizer_pos _ := Nat.one_pos
  symmetrizes i j := by
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij, add_comm]

/-- The geometric KLR parameters of a quiver without loops (README Conventions):
`tᵢⱼ = (−1)^(hᵢⱼ)` and `sᵢⱼ^(pq) = (−1)^(hᵢⱼ + q) binom(hᵢⱼ + hⱼᵢ, p)` for `p + q = hᵢⱼ + hⱼᵢ`
(both exponents then positive, since `p, q < hᵢⱼ + hⱼᵢ`), the others zero. -/
def geometricParameters (Γ : LooplessQuiver ι) (k : Type*) [CommRing k] :
    Parameters (quiverCartan Γ) k where
  t i j _ := (-1 : kˣ) ^ Γ.h i j
  t_symm i j hij h0 := by
    have h0' : Γ.h i j + Γ.h j i = 0 := by
      simp only [quiverCartan, hij, ite_false] at h0
      omega
    have h1 : Γ.h i j = 0 := by omega
    have h2 : Γ.h j i = 0 := by omega
    simp [h1, h2]
  s i j _ p q :=
    if (p : ℕ) + q = Γ.h i j + Γ.h j i then
      (-1 : k) ^ (Γ.h i j + q) * ((Γ.h i j + Γ.h j i).choose p : k)
    else 0
  s_symm i j hij p q := by
    by_cases hc : (p : ℕ) + q = Γ.h i j + Γ.h j i
    · have hc' : (q : ℕ) + p = Γ.h j i + Γ.h i j := by omega
      simp only [hc, hc', ite_true]
      rw [add_comm (Γ.h j i) (Γ.h i j),
        ← Nat.choose_symm_of_eq_add (by omega : Γ.h i j + Γ.h j i = q + p)]
      congr 1
      rw [neg_one_pow_eq_pow_mod_two, neg_one_pow_eq_pow_mod_two (n := Γ.h j i + (p : ℕ))]
      congr 1
      omega
    · have hc' : ¬ (q : ℕ) + p = Γ.h j i + Γ.h i j := by omega
      simp only [hc, hc', ite_false]

/-- The geometric parameters are homogeneous (README Conventions). -/
theorem geometricParameters_isHomogeneous (Γ : LooplessQuiver ι) (k : Type*) [CommRing k] :
    (geometricParameters Γ k).IsHomogeneous := by
  intro i j hij p q hw
  have hn : edgeDegree (quiverCartan Γ) i j = Γ.h i j + Γ.h j i := by
    simp [edgeDegree, quiverCartan, hij]
    omega
  have hc : ¬ (p : ℕ) + q = Γ.h i j + Γ.h j i := by
    intro hc
    apply hw
    show (p : ℕ) * 1 + q * 1 = 1 * edgeDegree (quiverCartan Γ) i j
    omega
  simp [geometricParameters, hc]

/-- `Qᵢⱼ(u, v) = (−1)^(hᵢⱼ)(u − v)^(hᵢⱼ+hⱼᵢ)` for `i ≠ j` (README Conventions;
Varagnolo–Vasserot §3.3(c)). -/
theorem geometricParameters_Q (Γ : LooplessQuiver ι) (k : Type*) [CommRing k] {i j : ι}
    (hij : i ≠ j) :
    (geometricParameters Γ k).Q i j =
      C ((-1 : k) ^ Γ.h i j) * (X 0 - X 1) ^ (Γ.h i j + Γ.h j i) := by
  have hc : (quiverCartan Γ).cartan i j = -((Γ.h i j + Γ.h j i : ℕ) : ℤ) := by
    simp [quiverCartan, hij]
  have hc' : (quiverCartan Γ).cartan j i = -((Γ.h i j + Γ.h j i : ℕ) : ℤ) := by
    simp [quiverCartan, Ne.symm hij, add_comm]
  have he : edgeDegree (quiverCartan Γ) i j = Γ.h i j + Γ.h j i := by
    simp only [edgeDegree, hc, neg_neg, Int.toNat_natCast]
  have he' : edgeDegree (quiverCartan Γ) j i = Γ.h i j + Γ.h j i := by
    simp only [edgeDegree, hc', neg_neg, Int.toNat_natCast]
  have ht (a b : ι) (h : a ≠ b) :
      ((geometricParameters Γ k).t a b h : k) = (-1 : k) ^ Γ.h a b := by
    simp [geometricParameters]
  by_cases h0 : Γ.h i j + Γ.h j i = 0
  · have hz : (quiverCartan Γ).cartan i j = 0 := by simp [hc, h0]
    rw [Parameters.Q_of_cartan_eq_zero _ hij hz, ht, h0, pow_zero, mul_one]
  have hz : (quiverCartan Γ).cartan i j ≠ 0 := by rw [hc]; omega
  rw [Parameters.Q_of_cartan_ne_zero _ hij hz, ht, ht]
  simp only [geometricParameters, Finset.sum_fin_eq_sum_range, dite_eq_ite]
  obtain ⟨M, hM⟩ : ∃ M, Γ.h i j + Γ.h j i = M + 1 := ⟨_, (Nat.succ_pred_eq_of_ne_zero h0).symm⟩
  have hji : (-1 : k) ^ Γ.h j i = (-1) ^ Γ.h i j * (-1) ^ (M + 1) := by
    rw [← hM, ← pow_add, neg_one_pow_eq_pow_mod_two, neg_one_pow_eq_pow_mod_two (n := _ + _)]
    congr 1
    omega
  rw [he, he', hM, hji]
  have hS : ∀ x ∈ Finset.range (M + 1),
      (if x < M + 1 then ∑ y ∈ Finset.range (M + 1), (if y < M + 1 then
        C (if x + y = M + 1 then (-1 : k) ^ (Γ.h i j + y) * ((M + 1).choose x : k) else 0) *
          (X 0 : MvPolynomial (Fin 2) k) ^ x * X 1 ^ y else 0) else 0) =
      if x = 0 then 0 else
        C ((-1 : k) ^ (Γ.h i j + (M + 1 - x)) * ((M + 1).choose x : k)) *
          X 0 ^ x * X 1 ^ (M + 1 - x) := by
    intro x hx
    have hx' := Finset.mem_range.1 hx
    rw [ite_eq_left hx']
    split_ifs with h0x
    · refine Finset.sum_eq_zero fun y hy => ?_
      have := Finset.mem_range.1 hy
      simp [h0x]
      omega
    · rw [Finset.sum_eq_single (M + 1 - x)]
      · rw [ite_eq_left (by omega), ite_eq_left (by omega)]
      · intro y _ hy
        split_ifs <;> first | rfl | (exfalso; omega) | simp
      · intro hy
        exact absurd (Finset.mem_range.2 (by omega)) hy
  rw [Finset.sum_congr rfl hS, Finset.sum_range_succ', sub_eq_add_neg, add_pow,
    Finset.sum_range_succ, Finset.sum_range_succ']
  simp only [Nat.succ_ne_zero, ite_false, ite_true, add_zero, mul_add, Finset.mul_sum]
  rw [Finset.sum_congr rfl fun x _ => show
      C ((-1 : k) ^ (Γ.h i j + (M + 1 - (x + 1))) * ((M + 1).choose (x + 1) : k)) *
          (X 0 : MvPolynomial (Fin 2) k) ^ (x + 1) * X 1 ^ (M + 1 - (x + 1)) =
        C ((-1) ^ Γ.h i j) *
          (X 0 ^ (x + 1) * (-X 1) ^ (M + 1 - (x + 1)) *
            ((M + 1).choose (x + 1) : MvPolynomial (Fin 2) k)) by
    simp only [neg_pow (X 1 : MvPolynomial (Fin 2) k), pow_add (-1 : k), map_mul, map_pow,
      map_neg, map_one, map_natCast]
    ring]
  simp only [Nat.choose_zero_right, Nat.choose_self, Nat.cast_one, Nat.sub_self, Nat.sub_zero,
    pow_zero, one_mul, mul_one, neg_pow (X 1 : MvPolynomial (Fin 2) k), map_mul,
    map_pow, map_neg, map_one]
  ring

/-- The degree of the coloured generator `g e(𝐢)` of `R_n` (README Conventions; KLRAlgebras §1.2):
`e(𝐢)` has degree `0`, `y_r e(𝐢)` degree `2 d_(i_r)` and `ψ_r e(𝐢)` degree `−d_(i_r) a_(i_r i_(r+1))`.
It is `TauCeti.KLR.QuiverHeckeAlgebra.generatorDegree` of the pinned Tau Ceti under a local name,
taking the generator and the colour sequence as two arguments, with `n` implicit, not as a pair. -/
def generatorDegree (A : SymmetrizableDatum ι) {n : ℕ} :
    QuiverHeckeAlgebra.Generator ι n → (Fin n → ι) → ℤ
  | .idempotent _, _ => 0
  | .dot r, i => 2 * A.symmetrizer (i r)
  | .crossing r, i =>
      A.crossingDegree (i ⟨r, by have := r.isLt; omega⟩) (i ⟨r + 1, by have := r.isLt; omega⟩)

/-- The degree-`d` part of `R_n`: the span of the products of coloured generators `g e(𝐢)` whose
degrees sum to `d`. For homogeneous parameters this is a grading (KLRAlgebras §1.2). It is the
same span as `TauCeti.KLR.QuiverHeckeAlgebra.gradedPiece P n d` of the pinned Tau Ceti, under a
local name. -/
def quiverHeckeGrading [Fintype ι] {A : SymmetrizableDatum ι} {k : Type*} [CommRing k]
    (P : Parameters A k) (n : ℕ) (d : ℤ) : Submodule k (QuiverHeckeAlgebra P n) :=
  Submodule.span k {x | ∃ l : List (QuiverHeckeAlgebra.Generator ι n × (Fin n → ι)),
    (l.map fun g => generatorDegree A g.1 g.2).sum = d ∧
      x = (l.map fun g => QuiverHeckeAlgebra.mkAlgHom (P := P) (FreeAlgebra.ι k g.1) *
        QuiverHeckeAlgebra.e (P := P) g.2).prod}

/-- A `ℤ`-graded `K`-algebra (given by its degree submodules) is *mixed* if it has a complete
family of nonzero orthogonal degree-zero idempotents `e a` with shifts `m a` such that
`e a · A_d · e c = 0` for `d < m c − m a`, and every nonzero element of `e a · A_(m c − m a) · e c`
has a right inverse in `e c · A_(m a − m c) · e a`. The `e a` are then primitive, and `A` is graded
Morita equivalent to the non-negatively graded algebra `End(⊕ A e a⟨−m a⟩)`, whose degree-zero
part is semisimple (README §4.5; Webster, *Canonical bases*, Def. 1.11). -/
def IsMixedGrading {K A : Type*} [Field K] [Ring A] [Algebra K A] (𝒜 : ℤ → Submodule K A) :
    Prop :=
  ∃ (n : ℕ) (e : Fin n → A) (m : Fin n → ℤ),
    (∀ a, e a ∈ 𝒜 0) ∧ (∀ a, IsIdempotentElem (e a)) ∧ (∀ a, e a ≠ 0) ∧
    (∀ a c, a ≠ c → e a * e c = 0) ∧ ∑ a, e a = 1 ∧
    (∀ a c d, d < m c - m a → ∀ x ∈ 𝒜 d, e a * x * e c = 0) ∧
    (∀ a c, ∀ x ∈ 𝒜 (m c - m a), e a * x * e c ≠ 0 →
      ∃ y ∈ 𝒜 (m a - m c), e a * x * e c * (e c * y * e a) = e a)

/-- Over a field of characteristic `0`, the quiver Hecke algebra `R_n = ⊕_(|ν| = n) R(ν)` of a
quiver without loops on a finite vertex set, with the geometric parameters, is mixed (README
§§4.5, 5.3; Varagnolo–Vasserot Lemma 4.8 and §4.7). -/
theorem isMixedGrading_quiverHeckeGrading [Fintype ι] (Γ : LooplessQuiver ι) (K : Type*) [Field K]
    [CharZero K] (n : ℕ) :
    IsMixedGrading (quiverHeckeGrading (geometricParameters Γ K) n) :=
  sorry

end TauCetiRoadmap.GeometricKLRAlgebras
