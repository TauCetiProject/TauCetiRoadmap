/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCeti.LinearAlgebra.SymmetricAlgebra.Functoriality

/-!
# Soergel bimodules: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here give Lean forms for the targets that are statable against the pinned Mathlib
and Tau Ceti; discharging them finishes neither a layer nor the roadmap.

The statements cover realizations of a Coxeter matrix over a commutative ring and Demazure
surjectivity (README §§0.1, 0.3), the regularity of the roots and the free rank-two decomposition
of `Sym_k(X)` over the invariants of a simple reflection (§0.4), the polynomiality of the
two-colored quantum binomials (Conventions 3), and two-colored Temperley–Lieb algebras with the
uniqueness of two-colored Jones–Wenzl projectors and Hazi's existence theorem (§0.5).

Carriers: Mathlib's `CoxeterMatrix`, `CoxeterMatrix.IsLiftable`, `SymmetricAlgebra`, `FreeAlgebra`,
`RingQuot`, `MvPolynomial` and `FractionRing`; Tau Ceti's `SymmetricAlgebra.map`.

Not statable at the pins:

* Gradings (Conventions 4): the `ℤ`-grading of `Sym_k(X)` with `X` in degree `2` is a regrading of
  `TauCeti.SymmetricAlgebra.gradedAlgebra` that the pins do not provide, and the graded
  Bott–Samelson bimodule `B_s = R ⊗_{R^s} R(1)` as an object of `TauCeti.GradedBimoduleCat` is a
  construction of §1.2 (a graded tensor product over the graded invariant subring), not a
  definition available at the pins; so the categories `BSBim` and `SBim`, characters, the Hom
  formula, Soergel's classification and categorification theorems (§§1.2–1.4) and Soergel's
  conjecture (§§4.2, 4.5) lack their carrier.
* The Kazhdan–Lusztig basis and the bar involution of §1.1 need the Kazhdan–Lusztig polynomials of
  the KazhdanLusztigCombinatorics roadmap, which are not in the library; hence also the
  nonnegativity of the coefficients of Kazhdan–Lusztig polynomials (§4.3) and inverse
  Kazhdan–Lusztig positivity (§4.4).
* The diagrammatic Hecke category `𝒟` (Layer 2) needs presented graded linear monoidal categories
  (TwoKacMoodyAlgebras §§0.2–0.3).
* The Rouquier complexes (§3.2), their braid relations and the Khovanov–Seidel relations they
  satisfy in type `A` (§3.3), Rouquier's formula (§3.4), Hodge theory (Layer 4) and faithfulness
  (§5.2) need the graded `B_s`; the monoidal homotopy category of §3.1 is not in Mathlib.
* Triply graded homology and the expression of its Euler characteristic through the Ocneanu trace
  (Layer 6) need graded Hochschild cohomology (HochschildHomologyAndHKR, KhovanovArcAlgebras) and
  the Rouquier complexes.
-/

noncomputable section

namespace TauCetiRoadmap.SoergelBimodules

/-! ## Layer 0: realizations -/

section Realization

variable {B : Type*} (M : CoxeterMatrix B) (k : Type*) [CommRing k] (X : Type*) [AddCommGroup X]
  [Module k X]

/-- A **realization** of the Coxeter matrix `M` over `k` on the module `X` (README Conventions 2,
§0.1; Hazi Definition 5.1 (i)–(ii), Elias–Williamson's Definition 3.1 (1)–(2) with `X = 𝔥*`):
roots `α_s ∈ X` and coroots `α_s^∨ ∈ X*` with `α_s^∨(α_s) = 2`, such that the reflections
`x ↦ x − α_s^∨(x) α_s` satisfy the relations of `M`. Freeness and finiteness of `X` are separate
hypotheses. -/
structure Realization where
  /-- The root `α_s`. -/
  root : B → X
  /-- The coroot `α_s^∨`. -/
  coroot : B → Module.Dual k X
  coroot_root (s : B) : coroot s (root s) = 2
  isLiftable : M.IsLiftable fun s => (LinearMap.id - (coroot s).smulRight (root s) : Module.End k X)

variable {M k X}

namespace Realization

variable (P : Realization M k X)

/-- The reflection `s(x) = x − α_s^∨(x) α_s` (README §0.1). -/
def reflection (s : B) : Module.End k X :=
  LinearMap.id - (P.coroot s).smulRight (P.root s)

/-- **Demazure surjectivity** (README §0.3; Elias–Williamson, Soergel calculus, Assumption 3.7):
for every `s`, both `f ↦ f(α_s)` on `X*` and `α_s^∨` on `X` are surjective. -/
def DemazureSurjective : Prop :=
  ∀ s, (∃ f : Module.Dual k X, f (P.root s) = 1) ∧ ∃ x : X, P.coroot s x = 1

/-- Demazure surjectivity holds when `2` is a unit (README §0.3). -/
theorem demazureSurjective_of_isUnit_two (h : IsUnit (2 : k)) [Module.Free k X]
    [Module.Finite k X] : P.DemazureSurjective := by
  sorry

/-- The roots are nonzerodivisors in `Sym_k(X)` under Demazure surjectivity (README §0.4), by
splitting `X = k α_s ⊕ ker f`. -/
theorem isLeftRegular_root_of_demazureSurjective [Module.Free k X] [Module.Finite k X]
    (h : P.DemazureSurjective) (s : B) :
    IsLeftRegular (SymmetricAlgebra.ι k X (P.root s)) := by
  sorry

/-- The fixed subalgebra `R^s` of the algebra automorphism induced by `s` (README §0.4). -/
def invariants (s : B) : Subalgebra k (SymmetricAlgebra k X) :=
  AlgHom.equalizer (SymmetricAlgebra.map k (P.reflection s)) (AlgHom.id k _)

/-- Elias–Williamson's Claim 3.9 (README §0.4): under Demazure surjectivity, with `δ_s` a vector
on which `α_s^∨` is `1`, every `f` is uniquely `g δ_s + h` with `g, h ∈ R^s`. -/
theorem existsUnique_decomposition [Module.Free k X] [Module.Finite k X]
    (h : P.DemazureSurjective) (s : B) (δ : X) (hδ : P.coroot s δ = 1)
    (f : SymmetricAlgebra k X) :
    ∃! gh : P.invariants s × P.invariants s,
      f = (gh.1 : SymmetricAlgebra k X) * SymmetricAlgebra.ι k X δ + gh.2 := by
  sorry

/-- `R` is free of rank two over `R^s` under Demazure surjectivity (README §0.4), so
`R ⊗_{R^s} R` is free of rank two over each factor (README §1.2). -/
theorem free_finrank_invariants [Module.Free k X] [Module.Finite k X] [Nontrivial k]
    (h : P.DemazureSurjective) (s : B) :
    Module.Free (P.invariants s) (SymmetricAlgebra k X) ∧
      Module.finrank (P.invariants s) (SymmetricAlgebra k X) = 2 := by
  sorry

end Realization

end Realization

/-! ## Two-colored quantum numbers and binomials -/

section QuantumNumbers

variable {R : Type*} [CommRing R]

/-- The pair `([n]_s, [n]_t)` of two-colored quantum numbers with `[2]_s = x`, `[2]_t = y`
(README Conventions 3; Hazi (5)): `[0] = 0`, `[1] = 1`, `[n+1]_s = [2]_s [n]_t − [n−1]_s` and
`[n+1]_t = [2]_t [n]_s − [n−1]_t`. -/
def twoColoredQuantumNumber (x y : R) : ℕ → R × R
  | 0 => (0, 0)
  | 1 => (1, 1)
  | n + 2 =>
    (x * (twoColoredQuantumNumber x y (n + 1)).2 - (twoColoredQuantumNumber x y n).1,
      y * (twoColoredQuantumNumber x y (n + 1)).1 - (twoColoredQuantumNumber x y n).2)

/-- The universal ring `ℤ[x_s, x_t]` of the two-colored quantum numbers. -/
abbrev UnivRing : Type := MvPolynomial (Fin 2) ℤ

/-- The two-colored binomial `[n choose j]_s` in the fraction field of the universal ring, as the
quotient `[n]_s [n−1]_s ⋯ [n−j+1]_s / ([j]_s ⋯ [1]_s)` (README Conventions 3; Hazi §1). -/
def twoColoredBinomialFrac (n j : ℕ) : FractionRing UnivRing :=
  (∏ i ∈ Finset.range j, algebraMap UnivRing (FractionRing UnivRing)
      (twoColoredQuantumNumber (MvPolynomial.X 0) (MvPolynomial.X 1) (n - i)).1) /
    ∏ i ∈ Finset.range j, algebraMap UnivRing (FractionRing UnivRing)
      (twoColoredQuantumNumber (MvPolynomial.X 0) (MvPolynomial.X 1) (i + 1)).1

/-- The two-colored binomials are polynomials (README Conventions 3; Hazi §1). -/
theorem exists_twoColoredBinomial (n j : ℕ) (hj : j ≤ n) :
    ∃ p : UnivRing, algebraMap UnivRing (FractionRing UnivRing) p = twoColoredBinomialFrac n j := by
  sorry

/-- The value of `[n choose j]_s` at `([2]_s, [2]_t) = (x, y)`: the specialization of any
polynomial representing it (README Conventions 3). -/
def BinomialValue (n j : ℕ) (x y c : R) : Prop :=
  ∃ p : UnivRing, algebraMap UnivRing (FractionRing UnivRing) p = twoColoredBinomialFrac n j ∧
    MvPolynomial.eval₂ (Int.castRingHom R) ![x, y] p = c

end QuantumNumbers

/-! ## Two-colored Temperley–Lieb algebras -/

section TwoColoredTL

variable (R : Type*) [CommRing R] (x y : R) (n : ℕ)

/-- The loop value `−[2]` at the generator with zero-based index `i`: `−[2]_s` for `i` even
(prose index `i + 1` odd) and `−[2]_t` for `i` odd (README §0.5; Hazi (1)–(2)). -/
def loopValue (i : ℕ) : R := if i % 2 = 0 then -x else -y

/-- The relations of the two-colored Temperley–Lieb algebra `2TL_R(ₛn)` (README §0.5). -/
inductive TwoColoredTLRel : FreeAlgebra R (Fin (n - 1)) → FreeAlgebra R (Fin (n - 1)) → Prop
  | sq (i : Fin (n - 1)) :
      TwoColoredTLRel (FreeAlgebra.ι R i * FreeAlgebra.ι R i)
        (loopValue R x y i • FreeAlgebra.ι R i)
  | comm (i j : Fin (n - 1)) (h : (i : ℕ) + 1 < j) :
      TwoColoredTLRel (FreeAlgebra.ι R i * FreeAlgebra.ι R j) (FreeAlgebra.ι R j * FreeAlgebra.ι R i)
  | braid₁ (i j : Fin (n - 1)) (h : (j : ℕ) = i + 1) :
      TwoColoredTLRel (FreeAlgebra.ι R i * FreeAlgebra.ι R j * FreeAlgebra.ι R i) (FreeAlgebra.ι R i)
  | braid₂ (i j : Fin (n - 1)) (h : (j : ℕ) = i + 1) :
      TwoColoredTLRel (FreeAlgebra.ι R j * FreeAlgebra.ι R i * FreeAlgebra.ι R j) (FreeAlgebra.ι R j)

/-- The **two-colored Temperley–Lieb algebra** `2TL_R(ₛn)` with `[2]_s = x`, `[2]_t = y` (README
§0.5; Hazi §1). -/
def TwoColoredTemperleyLieb : Type _ := RingQuot (TwoColoredTLRel R x y n)

instance : Ring (TwoColoredTemperleyLieb R x y n) :=
  inferInstanceAs (Ring (RingQuot (TwoColoredTLRel R x y n)))

instance : Algebra R (TwoColoredTemperleyLieb R x y n) :=
  inferInstanceAs (Algebra R (RingQuot (TwoColoredTLRel R x y n)))

namespace TwoColoredTemperleyLieb

/-- The generator `e_i` (zero-based). -/
def e (i : Fin (n - 1)) : TwoColoredTemperleyLieb R x y n :=
  RingQuot.mkAlgHom R (TwoColoredTLRel R x y n) (FreeAlgebra.ι R i)

/-- The augmentation, killing every generator: the coefficient of the identity diagram. -/
def aug : TwoColoredTemperleyLieb R x y n →ₐ[R] R :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R fun _ => (0 : R), by
    intro a b h
    cases h <;> simp⟩

/-- A **two-colored Jones–Wenzl projector** (README §0.5; Hazi §1): a nonzero idempotent killed by
every generator on both sides, with coefficient `1` on the identity. -/
def IsJonesWenzl (f : TwoColoredTemperleyLieb R x y n) : Prop :=
  f ≠ 0 ∧ f * f = f ∧ (∀ i, e R x y n i * f = 0 ∧ f * e R x y n i = 0) ∧ aug R x y n f = 1

/-- At most one two-colored Jones–Wenzl projector exists (Hazi §1). -/
theorem isJonesWenzl_unique {f g : TwoColoredTemperleyLieb R x y n} (hf : IsJonesWenzl R x y n f)
    (hg : IsJonesWenzl R x y n g) : f = g := by
  sorry

/-- **Hazi's Theorem A** (README §0.5): `JW(ₛn)` exists if and only if every `[n choose j]_s`,
`0 ≤ j ≤ n`, is a unit. -/
theorem exists_isJonesWenzl_iff [Nontrivial R] :
    (∃ f, IsJonesWenzl R x y n f) ↔ ∀ j ≤ n, ∃ c : R, BinomialValue n j x y c ∧ IsUnit c := by
  sorry

end TwoColoredTemperleyLieb

end TwoColoredTL

end TauCetiRoadmap.SoergelBimodules
