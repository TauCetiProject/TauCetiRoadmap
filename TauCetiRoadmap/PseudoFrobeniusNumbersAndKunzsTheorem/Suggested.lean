import Mathlib
import TauCeti.RingTheory.IwanagaGorenstein
import TauCeti.RingTheory.SimpleModule.Socle

/-!
# Pseudo-Frobenius numbers and Kunz's theorem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. Every headline theorem of the README is
statable at the pins and is stated here. The README's routes and Checks are not restated.

Numerical semigroups are additive submonoids `S` of `ℕ` with finite complement. The eight
definitions of the first block are copies of the Tau Ceti definitions of the same names in
`TauCeti/NumberTheory/NumericalSemigroup/{Basic,Apery,Symmetric}.lean` (main branch, commit
`75c8aed5fea6`), which implement ClassicalArithmeticCompletion §§4.14, 4.30 and 4.32; the Tau Ceti
commit pinned by this repository does not contain those files. The copies are declared in this
roadmap's namespace, not in the library's namespace `AddSubmonoid`, so their bodies write the
library's dot notation `S.f` as the application `f S`; otherwise they are verbatim.

The second block holds the four new definitions: the pseudo-Frobenius set, the type, and the
pseudo-symmetric and irreducible predicates. The semigroup ring is Mathlib's
`AddMonoidAlgebra k S`; Gorenstein is Tau Ceti's `TauCeti.IsIwanagaGorenstein`, finite
self-injective dimension; the socle is Tau Ceti's `TauCeti.socle`.
-/

namespace TauCetiRoadmap.PseudoFrobeniusNumbersAndKunzsTheorem

section CopiedBasic

variable (S : AddSubmonoid ℕ)

/-- 1.1 (copied from Tau Ceti `NumericalSemigroup/Basic.lean`, ClassicalArithmeticCompletion
§4.14): an additive submonoid of `ℕ` is a numerical semigroup if its complement is finite. -/
def IsNumericalSemigroup : Prop := (S : Set ℕ)ᶜ.Finite

/-- 1.1 (copied from Tau Ceti `NumericalSemigroup/Basic.lean`): the gaps are the natural numbers
outside the submonoid. -/
def numericalGaps : Set ℕ := (S : Set ℕ)ᶜ

/-- 1.1 (copied from Tau Ceti `NumericalSemigroup/Basic.lean`): the genus counts the gaps. Its
value is zero for an infinite complement. -/
noncomputable def numericalGenus : ℕ := (numericalGaps S).ncard

/-- 1.1 (copied from Tau Ceti `NumericalSemigroup/Basic.lean`): the least `c` such that every
natural number `n ≥ c` belongs to `S`. It is zero if there is no such `c`. -/
noncomputable def numericalConductor : ℕ := sInf {c : ℕ | ∀ n ≥ c, n ∈ S}

/-- 1.1 (copied from Tau Ceti `NumericalSemigroup/Basic.lean`): the Frobenius number, with value
`-1` for the full semigroup (and for submonoids that are not numerical semigroups). -/
noncomputable def numericalFrobenius : ℤ := (numericalConductor S : ℤ) - 1

/-- 1.1 (copied from Tau Ceti `NumericalSemigroup/Basic.lean`): the least positive element of the
submonoid, or zero if there is none. -/
noncomputable def numericalMultiplicity : ℕ := sInf {n : ℕ | n ∈ S ∧ 0 < n}

end CopiedBasic

/-- 1.1 (copied from Tau Ceti `NumericalSemigroup/Apery.lean`, ClassicalArithmeticCompletion
§4.30): the **Apéry set** of `S` with respect to `n`: the elements `s ∈ S` that are not `n` more
than an element of `S`, i.e. those for which `s - n`, computed in `ℤ`, does not belong to `S`. -/
def aperySet (S : AddSubmonoid ℕ) (n : ℕ) : Set ℕ :=
  {s | s ∈ S ∧ ∀ t ∈ S, t + n ≠ s}

/-- 2.1 (copied from Tau Ceti `NumericalSemigroup/Symmetric.lean`, ClassicalArithmeticCompletion
§4.32): a numerical semigroup `S` with conductor `C` is **symmetric** if `C - 1 - x ∈ S` for every
gap `x`. Since `C - 1` is the Frobenius number `F`, this says that exactly one of `x` and `F - x`
lies in `S` whenever `0 ≤ x ≤ F`. -/
def IsSymmetricNumericalSemigroup (S : AddSubmonoid ℕ) : Prop :=
  IsNumericalSemigroup S ∧ ∀ x ∉ S, numericalConductor S - 1 - x ∈ S

section New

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
  IsNumericalSemigroup S ∧ Even (numericalFrobenius S) ∧
    ∀ x ∉ S, 2 * x = numericalConductor S - 1 ∨ numericalConductor S - 1 - x ∈ S

/-- 3.1: a numerical semigroup is **irreducible** if it is not the intersection of two submonoids
of `ℕ` that both contain it properly. -/
def IsIrreducibleNumericalSemigroup : Prop :=
  IsNumericalSemigroup S ∧ ∀ T U : AddSubmonoid ℕ, S < T → S < U → T ⊓ U ≠ S

end New

/-! ## Layer 1: pseudo-Frobenius numbers and the type -/

/-- 1.1 (Assi–García-Sánchez, Proposition 22): for `0 ≠ n ∈ S` the pseudo-Frobenius numbers are
the numbers `w - n` with `w` maximal in the Apéry set `Ap(S, n)` for the order `a ≤_S b ⇔
b - a ∈ S`. No finiteness of the complement is needed. -/
theorem pseudoFrobeniusSet_eq_image_maximal_aperySet {S : AddSubmonoid ℕ} {n : ℕ}
    (hn : n ∈ S) (hpos : n ≠ 0) :
    pseudoFrobeniusSet S = (fun w : ℕ => (w : ℤ) - n) ''
      {w | w ∈ aperySet S n ∧ ∀ s ∈ S, w + s ∈ aperySet S n → s = 0} := by
  sorry

/-- 1.2 (Assi–García-Sánchez, §1 after the definition of `PF(S)`, and Corollary 24): the
pseudo-Frobenius set of a numerical semigroup is finite with greatest element the Frobenius
number, and for `S ≠ ℕ` the type is at most the multiplicity minus one. -/
theorem pseudoFrobeniusSet_finite_isGreatest_numericalType_le {S : AddSubmonoid ℕ}
    (h : IsNumericalSemigroup S) :
    (pseudoFrobeniusSet S).Finite ∧ IsGreatest (pseudoFrobeniusSet S) (numericalFrobenius S) ∧
      (S ≠ ⊤ → numericalType S ≤ numericalMultiplicity S - 1) := by
  sorry

/-- 1.3 (Assi–García-Sánchez, Proposition 26): `g(S) ≤ t(S) · n(S)`, where `n(S)` counts the
elements of `S` below the conductor. -/
theorem numericalGenus_le_numericalType_mul {S : AddSubmonoid ℕ} (h : IsNumericalSemigroup S) :
    numericalGenus S ≤
      numericalType S * ((S : Set ℕ) ∩ Set.Iio (numericalConductor S)).ncard := by
  sorry

/-- 1.4 (Nari, Proposition 2.2): `F(S) + t(S) ≤ 2 g(S)`. -/
theorem numericalFrobenius_add_numericalType_le {S : AddSubmonoid ℕ}
    (h : IsNumericalSemigroup S) :
    numericalFrobenius S + numericalType S ≤ 2 * (numericalGenus S : ℤ) := by
  sorry

/-! ## Layer 2: symmetric, pseudo-symmetric and almost symmetric semigroups -/

/-- 2.1 (Assi–García-Sánchez, Corollary 48): a numerical semigroup is symmetric exactly when its
only pseudo-Frobenius number is the Frobenius number, exactly when its type is one. -/
theorem isSymmetric_iff_pseudoFrobeniusSet_eq_and_numericalType_eq_one {S : AddSubmonoid ℕ}
    (h : IsNumericalSemigroup S) :
    (IsSymmetricNumericalSemigroup S ↔ pseudoFrobeniusSet S = {numericalFrobenius S}) ∧
      (IsSymmetricNumericalSemigroup S ↔ numericalType S = 1) := by
  sorry

/-- 2.2 (Assi–García-Sánchez, Corollaries 44(ii) and 51): a numerical semigroup is
pseudo-symmetric exactly when `F` is even and `PF(S) = {F, F/2}`, exactly when `2g = F + 2`. -/
theorem isPseudoSymmetric_iff {S : AddSubmonoid ℕ} (h : IsNumericalSemigroup S) :
    (IsPseudoSymmetricNumericalSemigroup S ↔
        Even (numericalFrobenius S) ∧
          pseudoFrobeniusSet S = {numericalFrobenius S, numericalFrobenius S / 2}) ∧
      (IsPseudoSymmetricNumericalSemigroup S ↔
        2 * (numericalGenus S : ℤ) = numericalFrobenius S + 2) := by
  sorry

/-- 2.3 (Nari, Proposition-Definition 2.3 and Theorem 2.4): equality `2g = F + t` holds exactly
when every integer `x ∉ S` has `F - x ∈ S` or is pseudo-Frobenius, exactly when `F - f` is
pseudo-Frobenius for every pseudo-Frobenius `f ≠ F`. -/
theorem two_mul_numericalGenus_eq_iff {S : AddSubmonoid ℕ} (h : IsNumericalSemigroup S) :
    (2 * (numericalGenus S : ℤ) = numericalFrobenius S + numericalType S ↔
        ∀ x : ℤ, x ∉ ((↑) : ℕ → ℤ) '' S →
          numericalFrobenius S - x ∈ ((↑) : ℕ → ℤ) '' S ∨ x ∈ pseudoFrobeniusSet S) ∧
      (2 * (numericalGenus S : ℤ) = numericalFrobenius S + numericalType S ↔
        ∀ f ∈ pseudoFrobeniusSet S, f ≠ numericalFrobenius S →
          numericalFrobenius S - f ∈ pseudoFrobeniusSet S) := by
  sorry

/-! ## Layer 3: irreducible numerical semigroups -/

/-- 3.1 (Assi–García-Sánchez, Theorem 40 and Proposition 43): a numerical semigroup is
irreducible exactly when it is symmetric or pseudo-symmetric. -/
theorem isIrreducible_iff_isSymmetric_or_isPseudoSymmetric {S : AddSubmonoid ℕ}
    (h : IsNumericalSemigroup S) :
    IsIrreducibleNumericalSemigroup S ↔
      IsSymmetricNumericalSemigroup S ∨ IsPseudoSymmetricNumericalSemigroup S := by
  sorry

/-- 3.2 (Assi–García-Sánchez, Theorem 54): every numerical semigroup is the intersection of a
finite set of irreducible numerical semigroups. -/
theorem exists_finset_isIrreducible_inf_eq {S : AddSubmonoid ℕ} (h : IsNumericalSemigroup S) :
    ∃ T : Finset (AddSubmonoid ℕ),
      (∀ U ∈ T, IsIrreducibleNumericalSemigroup U) ∧ T.inf id = S := by
  sorry

/-! ## Layer 4: the semigroup ring and Kunz's theorem -/

/-- 4.1 (Proved here): for a field `k` and `0 ≠ n ∈ S`, the socle of `k[S]/(tⁿ)` has
`k`-dimension the type of `S`. -/
theorem finrank_socle_quotient_eq_numericalType (k : Type*) [Field k] {S : AddSubmonoid ℕ}
    (h : IsNumericalSemigroup S) {n : ℕ} (hn : n ∈ S) (hpos : n ≠ 0)
    (I : Ideal (AddMonoidAlgebra k S))
    (hI : I = Ideal.span {AddMonoidAlgebra.single (⟨n, hn⟩ : S) (1 : k)}) :
    Module.finrank k (TauCeti.socle (AddMonoidAlgebra k S ⧸ I) (AddMonoidAlgebra k S ⧸ I)) =
      numericalType S := by
  sorry

/-- 4.2 (Proved here): for a field `k` and `0 ≠ n ∈ S`, the ring `k[S]/(tⁿ)` is self-injective
exactly when `S` is symmetric. -/
theorem injective_quotient_iff_isSymmetric (k : Type*) [Field k] {S : AddSubmonoid ℕ}
    (h : IsNumericalSemigroup S) {n : ℕ} (hn : n ∈ S) (hpos : n ≠ 0)
    (I : Ideal (AddMonoidAlgebra k S))
    (hI : I = Ideal.span {AddMonoidAlgebra.single (⟨n, hn⟩ : S) (1 : k)}) :
    Module.Injective (AddMonoidAlgebra k S ⧸ I) (AddMonoidAlgebra k S ⧸ I) ↔
      IsSymmetricNumericalSemigroup S := by
  sorry

/-- 4.3 (Kunz's theorem, in the form proved here): for a field `k` and a numerical semigroup `S`,
the semigroup ring `k[S]` has finite self-injective dimension, that is, is Gorenstein, exactly
when `S` is symmetric. -/
theorem isIwanagaGorenstein_iff_isSymmetric (k : Type*) [Field k] {S : AddSubmonoid ℕ}
    (h : IsNumericalSemigroup S) :
    TauCeti.IsIwanagaGorenstein (AddMonoidAlgebra k S) ↔ IsSymmetricNumericalSemigroup S := by
  sorry

end TauCetiRoadmap.PseudoFrobeniusNumbersAndKunzsTheorem
