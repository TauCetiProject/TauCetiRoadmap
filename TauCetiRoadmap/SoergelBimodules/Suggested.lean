/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCeti.GroupTheory.Coxeter.Hecke.Basic
import TauCeti.LinearAlgebra.SymmetricAlgebra.DividedDifference
import TauCeti.Algebra.TemperleyLieb.Basic

/-!
# Soergel bimodules: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here give Lean forms for the targets that are statable against the pinned Mathlib
and Tau Ceti; discharging them finishes neither a layer nor the roadmap.

The statements cover realizations of a Coxeter matrix over a commutative ring (README §0.1),
two-colored quantum numbers and binomials with the Abe condition and Demazure surjectivity
(Conventions 3, §0.3), regularity of the roots and the Demazure operators (§0.4), two-colored
Temperley–Lieb algebras, two-colored Jones–Wenzl projectors and Hazi's existence theorem (§0.5), the
Hecke algebra in Soergel's normalization with its quadratic relation (Conventions 5, §1.1), the
Bott–Samelson bimodule `R ⊗_{R^s} R` as an ungraded bimodule with its freeness (§1.2), and the
stabilization constants of the Euler characteristic of triply graded homology (§6.4).

Carriers: Mathlib's `CoxeterMatrix`, `CoxeterMatrix.IsLiftable`, `SymmetricAlgebra`, `FreeAlgebra`,
`RingQuot`, `MvPolynomial`, `FractionRing`, `LaurentPolynomial` and `LaurentSeries`; Tau Ceti's
`CoxeterMatrix.HeckeAlgebra`, `SymmetricAlgebra.dividedDifference` and `SymmetricAlgebra.map`.

Not statable at the pins:

* Gradings (Conventions 4): the `ℤ`-grading of `Sym_k(X)` with `X` in degree `2` is a regrading of
  `TauCeti.SymmetricAlgebra.gradedAlgebra` that the pins do not provide, so the graded bimodules
  `B_s` in `TauCeti.GradedBimoduleCat`, the categories `BSBim` and `SBim`, characters, the Hom
  formula, Soergel's classification and categorification theorems (§§1.2–1.4) and Soergel's
  conjecture (§§4.2, 4.5) lack their carrier.
* The Kazhdan–Lusztig basis `klBasis` and the bar involution of §1.1 need the Kazhdan–Lusztig
  polynomials of the KazhdanLusztigCombinatorics roadmap, which are not in the library; hence also
  Kazhdan–Lusztig positivity (`klPolynomial_coeff_nonneg`, §4.3) and inverse positivity (§4.4).
* The diagrammatic Hecke category `𝒟` (Layer 2) needs presented graded linear monoidal categories
  (TwoKacMoodyAlgebras §§0.2–0.3).
* Rouquier complexes (`rouquierComplex`, §3.2), the braid relations and
  `khovanovSeidelRelations_rouquier` (§3.3), Rouquier's formula (§3.4), Hodge theory (Layer 4) and
  faithfulness (§5.2) need the graded `B_s`; the monoidal homotopy category of §3.1 is not in
  Mathlib.
* Triply graded homology and `eulerChar_eq_ocneanuTrace` (Layer 6) need graded Hochschild cohomology
  (HochschildHomologyAndHKR, KhovanovArcAlgebras) and the Rouquier complexes.
-/

noncomputable section

open scoped TensorProduct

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

theorem reflection_apply (s : B) (x : X) :
    P.reflection s x = x - P.coroot s x • P.root s := by
  simp [reflection]

/-- The reflection is an involution (README §0.1). -/
theorem reflection_involutive (s : B) : Function.Involutive (P.reflection s) := by
  sorry

/-- `x − s(x)` is a multiple of the root, the hypothesis of the Demazure operator. -/
theorem sub_reflection_mem_span (s : B) (x : X) :
    x - P.reflection s x ∈ k ∙ P.root s := by
  rw [reflection_apply, sub_sub_cancel]
  exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)

/-- The Cartan matrix `a_st = α_s^∨(α_t)` (README Conventions 2). -/
def cartan (s t : B) : k := P.coroot s (P.root t)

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

/-- The **Demazure operator** `∂_s` on `Sym_k(X)` (README §0.4), given the regularity of the root:
`α_s ∂_s(f) = f − s(f)`. -/
def demazure (s : B) (hreg : IsLeftRegular (SymmetricAlgebra.ι k X (P.root s))) :
    SymmetricAlgebra k X →ₗ[k] SymmetricAlgebra k X :=
  SymmetricAlgebra.dividedDifference (P.reflection s) (P.root s)
    (P.sub_reflection_mem_span s) hreg

/-- The fixed subalgebra `R^s` of the algebra automorphism induced by `s` (README §0.4). -/
def invariants (s : B) : Subalgebra k (SymmetricAlgebra k X) :=
  AlgHom.equalizer (SymmetricAlgebra.map k (P.reflection s)) (AlgHom.id k _)

/-- `R^s` is the kernel of `∂_s` (README §0.4). -/
theorem mem_invariants_iff_demazure_eq_zero (s : B)
    (hreg : IsLeftRegular (SymmetricAlgebra.ι k X (P.root s))) (f : SymmetricAlgebra k X) :
    f ∈ P.invariants s ↔ P.demazure s hreg f = 0 := by
  sorry

/-- Elias–Williamson's Claim 3.9 (README §0.4): under Demazure surjectivity, with `δ_s` a vector
on which `α_s^∨` is `1`, every `f` is uniquely `g δ_s + h` with `g, h ∈ R^s`. -/
theorem existsUnique_decomposition [Module.Free k X] [Module.Finite k X]
    (h : P.DemazureSurjective) (s : B) (δ : X) (hδ : P.coroot s δ = 1)
    (f : SymmetricAlgebra k X) :
    ∃! gh : P.invariants s × P.invariants s,
      f = (gh.1 : SymmetricAlgebra k X) * SymmetricAlgebra.ι k X δ + gh.2 := by
  sorry

/-- The **Bott–Samelson bimodule** `R ⊗_{R^s} R`, ungraded (README §1.2; the grading and the shift
`(1)` are not available at the pins). -/
abbrev bottSamelson (s : B) : Type _ :=
  SymmetricAlgebra k X ⊗[P.invariants s] SymmetricAlgebra k X

/-- `R` is free of rank two over `R^s` under Demazure surjectivity (README §0.4), so `R ⊗_{R^s} R`
is free of rank two over each factor (README §1.2). -/
theorem free_finrank_invariants [Module.Free k X] [Module.Finite k X] [Nontrivial k]
    (h : P.DemazureSurjective) (s : B) :
    Module.Free (P.invariants s) (SymmetricAlgebra k X) ∧
      Module.finrank (P.invariants s) (SymmetricAlgebra k X) = 2 := by
  sorry

end Realization

end Realization

/-! ## Two-colored quantum numbers and the Abe condition -/

section QuantumNumbers

variable {R : Type*} [CommRing R]

/-- The pair `([n]_s, [n]_t)` of two-colored quantum numbers with `[2]_s = x`, `[2]_t = y`
(README Conventions 3; Hazi (2.1)): `[0] = 0`, `[1] = 1`, `[n+1]_s = [2]_s [n]_t − [n−1]_s` and
`[n+1]_t = [2]_t [n]_s − [n−1]_t`. -/
def twoColoredQuantumNumber (x y : R) : ℕ → R × R
  | 0 => (0, 0)
  | 1 => (1, 1)
  | n + 2 =>
    (x * (twoColoredQuantumNumber x y (n + 1)).2 - (twoColoredQuantumNumber x y n).1,
      y * (twoColoredQuantumNumber x y (n + 1)).1 - (twoColoredQuantumNumber x y n).2)

/-- `[3]_s = [2]_s [2]_t − 1` (README §0.1 Check). -/
theorem twoColoredQuantumNumber_three (x y : R) :
    (twoColoredQuantumNumber x y 3).1 = x * y - 1 := by
  sorry

/-- The universal ring `ℤ[x_s, x_t]` of the two-colored quantum numbers. -/
abbrev UnivRing : Type := MvPolynomial (Fin 2) ℤ

/-- The two-colored binomial `[n choose j]_s` in the fraction field of the universal ring, as the
quotient `[n]_s [n−1]_s ⋯ [n−j+1]_s / ([j]_s ⋯ [1]_s)` (README Conventions 3; Hazi §1). -/
def twoColoredBinomialFrac (n j : ℕ) : FractionRing UnivRing :=
  (∏ i ∈ Finset.range j, algebraMap UnivRing (FractionRing UnivRing)
      (twoColoredQuantumNumber (MvPolynomial.X 0) (MvPolynomial.X 1) (n - i)).1) /
    ∏ i ∈ Finset.range j, algebraMap UnivRing (FractionRing UnivRing)
      (twoColoredQuantumNumber (MvPolynomial.X 0) (MvPolynomial.X 1) (i + 1)).1

/-- The two-colored binomials are polynomials (Hazi §2). -/
theorem exists_twoColoredBinomial (n j : ℕ) (hj : j ≤ n) :
    ∃ p : UnivRing, algebraMap UnivRing (FractionRing UnivRing) p = twoColoredBinomialFrac n j := by
  sorry

/-- The value of `[n choose j]_s` at `([2]_s, [2]_t) = (x, y)`: the specialization of any
polynomial representing it (README Conventions 3). -/
def BinomialValue (n j : ℕ) (x y c : R) : Prop :=
  ∃ p : UnivRing, algebraMap UnivRing (FractionRing UnivRing) p = twoColoredBinomialFrac n j ∧
    MvPolynomial.eval₂ (Int.castRingHom R) ![x, y] p = c

variable {B k X : Type*} {M : CoxeterMatrix B} [CommRing k] [AddCommGroup X] [Module k X]

/-- The **Abe condition** (README Conventions 3; Hazi Definition 5.1 (iii)): for distinct `s, t`
with `m_st` finite, `[m_st choose j]_s = [m_st choose j]_t = 0` for `1 ≤ j ≤ m_st − 1`, where
`[2]_s = a_st` and `[2]_t = a_ts`; the `t`-colored binomial is the `s`-colored one with the colors
exchanged. -/
def Realization.AbeCondition (P : Realization M k X) : Prop :=
  ∀ s t, s ≠ t → M s t ≠ 0 → ∀ j, 1 ≤ j → j + 1 ≤ M s t →
    BinomialValue (M s t) j (P.cartan s t) (P.cartan t s) 0 ∧
      BinomialValue (M s t) j (P.cartan t s) (P.cartan s t) 0

end QuantumNumbers

/-! ## Two-colored Temperley–Lieb algebras -/

section TwoColoredTL

variable (R : Type*) [CommRing R] (x y : R) (n : ℕ)

/-- The loop value `−[2]` at the generator with zero-based index `i`: `−[2]_s` for `i` even
(prose index `i + 1` odd) and `−[2]_t` for `i` odd (README §0.5; Hazi (1.1)–(1.2)). -/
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

/-! ## Layer 1: the Hecke algebra in Soergel's normalization -/

section Hecke

open LaurentPolynomial

variable {B : Type*} (M : CoxeterMatrix B)

/-- The quadratic parameter `v⁻¹ − v` (README Conventions 5). -/
abbrev heckeParam : LaurentPolynomial ℤ := T (-1) - T 1

/-- The Hecke algebra in Soergel's normalization, `H_s² = (v⁻¹ − v) H_s + 1` (README Conventions 5),
Tau Ceti's Iwahori–Hecke algebra at the parameter `v⁻¹ − v`. -/
abbrev Hecke : Type _ := M.HeckeAlgebra heckeParam

/-- `(H_s − v⁻¹)(H_s + v) = 0` (README §1.1). -/
theorem hecke_quadratic (s : B) :
    (CoxeterMatrix.HeckeAlgebra.T M heckeParam s - algebraMap (LaurentPolynomial ℤ) (Hecke M) (T (-1))) *
      (CoxeterMatrix.HeckeAlgebra.T M heckeParam s + algebraMap (LaurentPolynomial ℤ) (Hecke M) (T 1)) = 0 := by
  sorry

/-- `b_s = H_s + v` satisfies `b_s² = (v + v⁻¹) b_s` (README §1.1). -/
theorem klBasis_simple_sq (s : B) :
    (CoxeterMatrix.HeckeAlgebra.T M heckeParam s + algebraMap (LaurentPolynomial ℤ) (Hecke M) (T 1)) ^ 2 =
      (T 1 + T (-1) : LaurentPolynomial ℤ) •
        (CoxeterMatrix.HeckeAlgebra.T M heckeParam s + algebraMap (LaurentPolynomial ℤ) (Hecke M) (T 1)) := by
  sorry

end Hecke

/-! ## Layer 6: the stabilization constants of the Euler characteristic -/

section EulerCharacteristic

/-- The coefficient ring `ℤ[a, a⁻¹]((q))` of Euler characteristics (README Conventions 8, §6.4). -/
abbrev EulerRing : Type := LaurentSeries (LaurentPolynomial ℤ)

/-- The variable `a` (Hochschild degree). -/
def varA : EulerRing := HahnSeries.C (LaurentPolynomial.T 1)

/-- The variable `q` (internal degree). -/
def varQ : EulerRing := HahnSeries.single 1 1

/-- The inverse `q⁻¹`. -/
def varQInv : EulerRing := HahnSeries.single (-1) 1

/-- The unknot value `U = (1 + q⁻²a)/(1 − q²)` (README §6.1). -/
def unknot : EulerRing := (1 + varQInv ^ 2 * varA) * Ring.inverse (1 - varQ ^ 2)

/-- The Markov parameter `z = −q⁻¹(1 − q²)/(1 + q⁻²a)` (README §6.4). -/
def markovParam : EulerRing :=
  -varQInv * (1 - varQ ^ 2) * Ring.inverse (1 + varQInv ^ 2 * varA)

/-- `U z = −q⁻¹`, so positive stabilization multiplies the Euler characteristic by
`(−q) U z = 1` (README §6.4). -/
theorem unknot_mul_markovParam : unknot * markovParam = -varQInv := by
  sorry

/-- `U (z − (q − q⁻¹)) = q⁻³a`, so negative stabilization multiplies the Euler characteristic by
`(−q)⁻¹ U (z − (q − q⁻¹)) = −q⁻⁴a` (README §6.4). -/
theorem unknot_mul_markovParam_sub :
    unknot * (markovParam - (varQ - varQInv)) = varQInv ^ 3 * varA := by
  sorry

end EulerCharacteristic

end TauCetiRoadmap.SoergelBimodules
