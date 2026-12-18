module

public import Mathlib
public import TauCeti.GroupTheory.Coxeter.Artin
public import TauCeti.GroupTheory.SpecificGroups.Braid.Basic
public import TauCeti.KnotTheory.Burau.Basic

/-!
# Linearity of the braid groups and of the Artin groups of spherical type: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the two definitions that
those statements need: the predicate that a pair of units of a commutative ring has a positive
evaluation, and Krammer's matrices of the standard generators of the braid group. Every other
target, with its API and its Checks, is specified in `README.md` only.

Two headline theorems of `README.md` are not stated here.

* The Lawrence-Krammer representation of the Artin group of an arbitrary simply laced Coxeter
  matrix of spherical type and its faithfulness (README 2.2 and 4.4). Its matrices are given
  through the polynomials `T i β`, defined by a recursion on the height of a positive root whose
  independence of the choices made is a theorem of README 2.2, and its index type is the set of
  positive roots, which is finite by a theorem of README 2.1. Neither the polynomials nor a
  finite index type of positive roots is at the pins. In type `A` both are explicit, and the
  representation and its faithfulness are stated below through Krammer's matrices.
* The determination of the infimum and the supremum of a braid by the exponents of `t` (README
  5.1). The infimum and the supremum of the Garside structure of the braid group have no carrier
  at the pins: Tau Ceti has no Garside structure on the braid groups, and
  `TauCetiRoadmap.GarsideTheory` is a roadmap.
-/

@[expose] public section

namespace TauCetiRoadmap.LinearityOfBraidAndArtinGroups

open Matrix

/-! ## Layer 1: matrix groups and specialisation -/

/-- A positive evaluation of two units `q`, `t` of a commutative ring (README, Conventions and
1.2): a ring homomorphism from the subring they generate to `ℝ` sending `t` to `0` and `q` to a
number strictly between `0` and `1`. -/
def HasPositiveEvaluation {R : Type*} [CommRing R] (q t : Rˣ) : Prop :=
  ∃ ev : Subring.closure ({(q : R), (t : R)} : Set R) →+* ℝ,
    ev ⟨t, Subring.subset_closure (Set.mem_insert_of_mem _ rfl)⟩ = 0 ∧
      0 < ev ⟨q, Subring.subset_closure (Set.mem_insert _ _)⟩ ∧
      ev ⟨q, Subring.subset_closure (Set.mem_insert _ _)⟩ < 1

/-- Two real units, the first equal to `1 / 2` and the second transcendental, have a positive
evaluation: the instance of README 1.2 used in 5.2 and 5.3. -/
theorem hasPositiveEvaluation_real (q t : ℝˣ) (hq : (q : ℝ) = 1 / 2)
    (ht : Transcendental ℤ (t : ℝ)) : HasPositiveEvaluation q t := by
  sorry

/-! ## Layer 2: the Lawrence-Krammer representation -/

/-- Krammer's matrix of the standard generator `σ_(k+1)` of the braid group on `n` strands
(README 2.3; Krammer, §3). The index `⟨(i, j), _⟩` with `i < j` stands for the basis vector
`x_(i+1,j+1)`, and the column at an index is the image of that basis vector. -/
def krammerMatrix {R : Type*} [CommRing R] (n : ℕ) (q t : R) (k : Fin (n - 1)) :
    Matrix {p : Fin n × Fin n // p.1 < p.2} {p : Fin n × Fin n // p.1 < p.2} R := fun a b =>
  let k : ℕ := k
  let i : ℕ := b.1.1
  let j : ℕ := b.1.2
  let r : ℕ := a.1.1
  let s : ℕ := a.1.2
  if i = k ∧ j = k + 1 then
    if r = k ∧ s = k + 1 then t * q ^ 2 else 0
  else if j = k then
    if r = i ∧ s = k then 1 - q else if r = i ∧ s = k + 1 then q else 0
  else if j = k + 1 then
    if r = i ∧ s = k then 1 else if r = k ∧ s = k + 1 then t * q ^ (k - i + 1) * (q - 1) else 0
  else if i = k then
    if r = k ∧ s = k + 1 then t * q * (q - 1) else if r = k + 1 ∧ s = j then q else 0
  else if i = k + 1 then
    if r = k ∧ s = j then 1 else if r = k + 1 ∧ s = j then 1 - q else 0
  else if i < k ∧ k + 1 < j then
    if r = i ∧ s = j then 1 else if r = k ∧ s = k + 1 then t * q ^ (k - i) * (q - 1) ^ 2 else 0
  else
    if r = i ∧ s = j then 1 else 0

/-- **The Lawrence-Krammer representation of the braid group** (README 2.3): for units `q`, `t`
of a commutative ring, Krammer's matrices define a homomorphism from the braid group on `n`
strands to the invertible matrices indexed by the pairs `i < j`. -/
theorem exists_hom_eq_krammerMatrix (n : ℕ) {R : Type*} [CommRing R] (q t : Rˣ) :
    ∃ ρ : TauCeti.BraidGroup n →* GL {p : Fin n × Fin n // p.1 < p.2} R,
      ∀ k : Fin (n - 1),
        (ρ (TauCeti.BraidGroup.sigma k) : Matrix _ _ R) = krammerMatrix n (q : R) (t : R) k := by
  sorry

/-! ## Layer 3: the Burau representation -/

/-- The Burau representation over the Laurent polynomial ring is injective on at most three
strands (README 3.2). -/
theorem burau_injective_of_le_three {n : ℕ} (hn : n ≤ 3) (t : (LaurentPolynomial ℤ)ˣ)
    (ht : (t : LaurentPolynomial ℤ) = LaurentPolynomial.T 1) :
    Function.Injective (TauCeti.KnotTheory.burau n t) := by
  sorry

/-- The Burau representation on five or more strands is not injective, over every commutative ring
and for every unit (README 3.3). -/
theorem not_injective_burau {n : ℕ} (hn : 5 ≤ n) {R : Type*} [CommRing R] (t : Rˣ) :
    ¬ Function.Injective (TauCeti.KnotTheory.burau n t) := by
  sorry

/-! ## Layer 4: faithfulness of the Lawrence-Krammer representation -/

/-- **Faithfulness of the Lawrence-Krammer representation** (README 4.4; Krammer, Theorem 4.6):
if two units `q`, `t` of a commutative ring have a positive evaluation, every homomorphism from
the braid group on `n` strands that sends each standard generator to Krammer's matrix is
injective. -/
theorem injective_of_eq_krammerMatrix (n : ℕ) {R : Type*} [CommRing R] {q t : Rˣ}
    (h : HasPositiveEvaluation q t)
    (ρ : TauCeti.BraidGroup n →* GL {p : Fin n × Fin n // p.1 < p.2} R)
    (hρ : ∀ k : Fin (n - 1),
      (ρ (TauCeti.BraidGroup.sigma k) : Matrix _ _ R) = krammerMatrix n (q : R) (t : R) k) :
    Function.Injective ρ := by
  sorry

/-- Over a commutative ring with two units that have a positive evaluation, the braid group on
`n` strands has an injective representation of rank `n * (n - 1) / 2` (README 4.4). -/
theorem exists_injective_braidGroup_of_hasPositiveEvaluation (n : ℕ) {R : Type*} [CommRing R]
    (q t : Rˣ) (h : HasPositiveEvaluation q t) :
    ∃ f : TauCeti.BraidGroup n →* GL (Fin (n * (n - 1) / 2)) R, Function.Injective f := by
  sorry

/-! ## Layer 5: linearity -/

/-- Every Artin group of spherical type is linear over the real numbers (README 5.2). -/
theorem exists_injective_artinGroup_real {B : Type*} (M : CoxeterMatrix B) [Finite M.Group] :
    ∃ d : ℕ, ∃ f : TauCeti.ArtinGroup M →* GL (Fin d) ℝ, Function.Injective f := by
  sorry

/-- Every Artin group of spherical type is linear over the complex numbers (README 5.2). -/
theorem exists_injective_artinGroup_complex {B : Type*} (M : CoxeterMatrix B) [Finite M.Group] :
    ∃ d : ℕ, ∃ f : TauCeti.ArtinGroup M →* GL (Fin d) ℂ, Function.Injective f := by
  sorry

/-- The braid group on `n` strands has an injective representation of rank `n * (n - 1) / 2` over
the real numbers (README 5.3). -/
theorem exists_injective_braidGroup_real (n : ℕ) :
    ∃ f : TauCeti.BraidGroup n →* GL (Fin (n * (n - 1) / 2)) ℝ, Function.Injective f := by
  sorry

/-- **The braid groups are linear** (README 5.3): every braid group embeds in a general linear
group over the complex numbers. -/
theorem exists_injective_braidGroup_complex (n : ℕ) :
    ∃ d : ℕ, ∃ f : TauCeti.BraidGroup n →* Matrix.GeneralLinearGroup (Fin d) ℂ,
      Function.Injective f := by
  sorry

end TauCetiRoadmap.LinearityOfBraidAndArtinGroups
