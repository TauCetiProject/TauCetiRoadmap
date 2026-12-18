/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCetiRoadmap.KLRAlgebras.Suggested

/-!
# Lusztig's perverse sheaves and the geometric realization of KLR algebras: target signatures

This file is not the roadmap: the roadmap is `README.md`, which is definitive. This file is read
as suggested forms, never as an exhaustive checklist. It states some of the roadmap's targets
against the pinned Mathlib and Tau Ceti, each with `sorry`, on carriers the README builds, and on
KLRAlgebras' suggested carriers `SymmetrizedCartanMatrix`, `KLRParameters`, `KLRAlgebra` and
`klrGrading`.

A quiver without loops is recorded by its arrow counts `hᵢⱼ` (`LooplessQuiver`); its symmetric
Cartan matrix is `quiverCartan`, and the geometric parameters of the README Conventions are
`geometricParameters`, with `Qᵢⱼ(u, v) = (−1)^(hᵢⱼ)(u − v)^(hᵢⱼ+hⱼᵢ)`
(`geometricParameters_Q`). The representation space `E_V` of README §1.1, as a vector space, is
`RepSpace`, with the dimension count `finrank_repSpace`.

The headline theorems of the README summary:

* *Lusztig's theorem, the comparison with Kashiwara, the Varagnolo–Vasserot theorem and its
  cyclotomic form.* Not stated. They lack Lusztig's algebra `𝐟` and its integral form
  (QuantumEnvelopingAlgebras §1.0), Kashiwara's global basis (KacMoodyPartII §5.3), the map
  `γ : _𝒜𝐟 → K₀(R)` (KLRAlgebras §5.1), the duality `#` (KLRAlgebras §4.3), and on the geometric
  side perverse sheaves and the decomposition theorem (EtaleDualityAndPerverseSheaves §§2.10, 5.6),
  none of which is at the pins.
* *Geometric realization.* Not stated: it lacks Borel–Moore homology and the equivariant Ext
  algebras of README Layer 0.
* *Mixedness.* Stated: over a field of characteristic `0` with the geometric parameters, `R(ν)` is
  mixed (`isMixedGrading_klrGrading`, README §§4.5, 5.3). `IsMixedGrading` is the elementary form
  of "graded Morita equivalent to a non-negatively graded algebra with semisimple degree-zero
  part" for an algebra with a complete family of orthogonal degree-zero idempotents.
* *Weighted KLR algebras.* Not stated: the presentation by wKLR diagrams with ghosts (README §7.1)
  is not at the pins.
-/

noncomputable section

namespace TauCetiRoadmap.GeometricKLRAlgebras

open TauCetiRoadmap.KLRAlgebras MvPolynomial

/-- A quiver without loops on the vertex type `ι`, recorded by the number `h i j` of arrows
`i → j` (README Conventions). -/
structure LooplessQuiver (ι : Type*) where
  h : ι → ι → ℕ
  h_self (i : ι) : h i i = 0

variable {ι : Type*} [DecidableEq ι]

/-- The symmetric generalized Cartan matrix `aᵢⱼ = 2δᵢⱼ − hᵢⱼ − hⱼᵢ` of a quiver without loops,
with all symmetrizers `1` (README Conventions). -/
def quiverCartan (Γ : LooplessQuiver ι) : SymmetrizedCartanMatrix ι where
  cartan i j := if i = j then 2 else -((Γ.h i j + Γ.h j i : ℕ) : ℤ)
  symmetrizer _ := 1
  cartan_self i := by simp
  cartan_nonpos {i j} hij := by simp [hij]
  symmetrizer_pos _ := Nat.one_pos
  symmetrizer_mul_cartan i j := by
    by_cases hij : i = j
    · subst hij; rfl
    · simp [hij, Ne.symm hij, add_comm]

/-- The geometric KLR parameters of a quiver without loops (README Conventions):
`tᵢⱼ = (−1)^(hᵢⱼ)` and `sᵢⱼ^(pq) = (−1)^(hᵢⱼ + q) binom(hᵢⱼ + hⱼᵢ, p)` for `p, q > 0` with
`p + q = hᵢⱼ + hⱼᵢ`, the others zero. -/
def geometricParameters (Γ : LooplessQuiver ι) (k : Type*) [CommRing k] :
    KLRParameters (quiverCartan Γ) k where
  t i j := (-1 : kˣ) ^ Γ.h i j
  s i j p q :=
    if i ≠ j ∧ 0 < p ∧ 0 < q ∧ p + q = Γ.h i j + Γ.h j i then
      (-1 : k) ^ (Γ.h i j + q) * ((Γ.h i j + Γ.h j i).choose p : k)
    else 0
  t_symm_of_cartan_eq_zero {i j} hij := by
    by_cases h : i = j
    · subst h; rfl
    · have h0 : Γ.h i j + Γ.h j i = 0 := by
        simp only [quiverCartan, h, if_false] at hij
        omega
      have h1 : Γ.h i j = 0 := by omega
      have h2 : Γ.h j i = 0 := by omega
      simp [h1, h2]
  s_symm i j p q := by
    by_cases hc : i ≠ j ∧ 0 < p ∧ 0 < q ∧ p + q = Γ.h i j + Γ.h j i
    · obtain ⟨hij, hp, hq, hpq⟩ := hc
      have hc' : j ≠ i ∧ 0 < q ∧ 0 < p ∧ q + p = Γ.h j i + Γ.h i j :=
        ⟨Ne.symm hij, hq, hp, by omega⟩
      rw [if_pos ⟨hij, hp, hq, hpq⟩, if_pos hc', add_comm (Γ.h j i) (Γ.h i j),
        ← Nat.choose_symm_of_eq_add (by omega : Γ.h i j + Γ.h j i = q + p)]
      congr 1
      rw [neg_one_pow_eq_pow_mod_two, neg_one_pow_eq_pow_mod_two (n := Γ.h j i + p)]
      congr 1
      omega
    · have hc' : ¬ (j ≠ i ∧ 0 < q ∧ 0 < p ∧ q + p = Γ.h j i + Γ.h i j) := by
        rintro ⟨hij, hq, hp, hpq⟩
        exact hc ⟨Ne.symm hij, hp, hq, by omega⟩
      rw [if_neg hc, if_neg hc']

/-- The geometric parameters are homogeneous (README Conventions). -/
theorem geometricParameters_isHomogeneous (Γ : LooplessQuiver ι) (k : Type*) [CommRing k] :
    (geometricParameters Γ k).IsHomogeneous := by
  intro i j p q _ hs
  simp only [geometricParameters] at hs
  split_ifs at hs with hc
  · obtain ⟨hij, -, -, hpq⟩ := hc
    simp [quiverCartan, hij]
    exact_mod_cast hpq
  · exact absurd rfl hs

/-- `Qᵢⱼ(u, v) = (−1)^(hᵢⱼ)(u − v)^(hᵢⱼ+hⱼᵢ)` for `i ≠ j` (README Conventions;
Varagnolo–Vasserot §3.3). -/
theorem geometricParameters_Q (Γ : LooplessQuiver ι) (k : Type*) [CommRing k] {i j : ι}
    (hij : i ≠ j) :
    (geometricParameters Γ k).Q i j =
      C ((-1 : k) ^ Γ.h i j) * (X 0 - X 1) ^ (Γ.h i j + Γ.h j i) :=
  sorry

/-- The representation space `E_V = ⊕_(h : i → j) Hom(Vᵢ, Vⱼ)` of README §1.1, as a `K`-vector
space, for an `ι`-graded vector space `V`. -/
abbrev RepSpace (Γ : LooplessQuiver ι) (K : Type*) [Field K] (V : ι → Type*)
    [∀ i, AddCommGroup (V i)] [∀ i, Module K (V i)] : Type _ :=
  ∀ i j : ι, Fin (Γ.h i j) → (V i →ₗ[K] V j)

/-- `dim E_V = Σ_(i,j) hᵢⱼ νᵢ νⱼ`, so `dim E_V − dim G_V = −⟨ν, ν⟩` (README §1.1). -/
theorem finrank_repSpace [Fintype ι] (Γ : LooplessQuiver ι) (K : Type*) [Field K]
    (V : ι → Type*) [∀ i, AddCommGroup (V i)] [∀ i, Module K (V i)]
    [∀ i, FiniteDimensional K (V i)] :
    Module.finrank K (RepSpace Γ K V) =
      ∑ i, ∑ j, Γ.h i j * (Module.finrank K (V i) * Module.finrank K (V j)) :=
  sorry

/-- A `ℤ`-graded `K`-algebra (given by its degree submodules) is *mixed* if it has a complete
family of nonzero orthogonal degree-zero idempotents `e a` with shifts `m a` such that
`e a · A_d · e c = 0` for `d < m c − m a`, and every nonzero element of `e a · A_(m c − m a) · e c`
has a right inverse in `e c · A_(m a − m c) · e a`. The `e a` are then primitive, and `A` is graded
Morita equivalent to the non-negatively graded algebra `End(⊕ A e a⟨m a⟩)`, whose degree-zero part
is semisimple (README §4.5; Webster, *Canonical bases*, Def. 1.11). -/
def IsMixedGrading {K A : Type*} [Field K] [Ring A] [Algebra K A] (𝒜 : ℤ → Submodule K A) :
    Prop :=
  ∃ (n : ℕ) (e : Fin n → A) (m : Fin n → ℤ),
    (∀ a, e a ∈ 𝒜 0) ∧ (∀ a, IsIdempotentElem (e a)) ∧ (∀ a, e a ≠ 0) ∧
    (∀ a c, a ≠ c → e a * e c = 0) ∧ ∑ a, e a = 1 ∧
    (∀ a c d, d < m c - m a → ∀ x ∈ 𝒜 d, e a * x * e c = 0) ∧
    (∀ a c, ∀ x ∈ 𝒜 (m c - m a), e a * x * e c ≠ 0 →
      ∃ y ∈ 𝒜 (m a - m c), e a * x * e c * (e c * y * e a) = e a)

/-- Over a field of characteristic `0`, the KLR algebra with the geometric parameters is mixed
(README §§4.5, 5.3; Varagnolo–Vasserot Lemma 4.8 and §4.7). -/
theorem isMixedGrading_klrGrading (Γ : LooplessQuiver ι) (K : Type*) [Field K] [CharZero K]
    (ν : ι →₀ ℕ) :
    IsMixedGrading (klrGrading (geometricParameters Γ K) ν) :=
  sorry

end TauCetiRoadmap.GeometricKLRAlgebras
