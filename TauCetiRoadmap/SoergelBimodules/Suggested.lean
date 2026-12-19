/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCeti.GroupTheory.Coxeter.Hecke.Basis
import TauCeti.LinearAlgebra.SymmetricAlgebra.Functoriality

/-!
# Soergel bimodules: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here give Lean forms for the targets that are statable against the pinned Mathlib
and Tau Ceti; discharging them finishes neither a layer nor the roadmap.

The statements cover realizations of a Coxeter matrix over a commutative ring and Demazure
surjectivity (README §§0.1, 0.3), the regularity of the roots and the free rank-two decomposition
of `Sym_k(X)` over the invariants of a simple reflection (§0.4), the polynomiality of the
two-colored quantum binomials (Conventions 3), two-colored Temperley–Lieb algebras with the
uniqueness of two-colored Jones–Wenzl projectors and Hazi's existence theorem (§0.5), and
Elias–Williamson's positivity theorems for every Coxeter system: the coefficients of the
Kazhdan–Lusztig basis in the standard basis and the structure constants of the Kazhdan–Lusztig
basis have nonnegative coefficients (§4.3), and so, up to the sign `(−1)^{ℓ(x)−ℓ(z)}`, do the
coefficients of the standard basis in the Kazhdan–Lusztig basis (§4.4). The bar involution and
the Kazhdan–Lusztig basis elements enter these statements as hypotheses, through their
characterizations (§1.1); the coefficients of `b_x` determine the Kazhdan–Lusztig polynomials by
`h_{y,x} = v^{ℓ(x)−ℓ(y)} P_{y,x}(v⁻²)` (Conventions 5).

Carriers: Mathlib's `CoxeterMatrix`, `CoxeterMatrix.IsLiftable`, `SymmetricAlgebra`, `FreeAlgebra`,
`RingQuot`, `MvPolynomial`, `FractionRing` and `LaurentPolynomial` with
`LaurentPolynomial.invert`; Tau Ceti's `SymmetricAlgebra.map`, `CoxeterMatrix.HeckeAlgebra`,
`CoxeterMatrix.HeckeAlgebra.T`, `CoxeterMatrix.HeckeAlgebra.Tw` and
`CoxeterMatrix.HeckeAlgebra.basisTw`.

Not statable at the pins:

* Gradings (Conventions 4): the `ℤ`-grading of `Sym_k(X)` with `X` in degree `2` is a regrading of
  `TauCeti.SymmetricAlgebra.gradedAlgebra` that the pins do not provide, and the graded
  Bott–Samelson bimodule `B_s = R ⊗_{R^s} R(1)` as an object of `TauCeti.GradedBimoduleCat` is a
  construction of §1.2 (a graded tensor product over the graded invariant subring), not a
  definition available at the pins; so the categories `BSBim` and `SBim`, characters, the Hom
  formula, Soergel's classification and categorification theorems (§§1.2–1.4) and Soergel's
  conjecture (§§4.2, 4.5) lack their carrier.
* The diagrammatic Hecke category `𝒟` (Layer 2), and with it the `p`-canonical basis (§5.1), needs
  presented graded linear monoidal categories (TwoKacMoodyAlgebras §§0.2–0.3).
* The Rouquier complexes (§3.2), their braid relations and the Khovanov–Seidel relations they
  satisfy in type `A` (§3.3), Rouquier's formula (§3.4), Hodge theory (Layer 4) and faithfulness
  (§5.2) need the graded `B_s`; the monoidal homotopy category of §3.1 is not in Mathlib.
* Triply graded homology and the expression of its Euler characteristic through the Ocneanu trace
  (Layer 6) need the graded Hochschild cohomology of §6.1 (the Koszul resolution of
  HochschildHomologyAndHKR §8.2 with its internal grading) and the Rouquier complexes.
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

/-! ## Layer 1: the Hecke algebra and the Kazhdan–Lusztig basis -/

section KazhdanLusztig

variable {B W : Type*} [Group W] {M : CoxeterMatrix B}

/-- The parameter `v⁻¹ − v` of the Hecke algebra `H = CoxeterMatrix.HeckeAlgebra M (v⁻¹ − v)`
over `𝒜 = ℤ[v, v⁻¹]`, with `v = LaurentPolynomial.T 1` (README Conventions 5): in `H`,
`H_s² = (v⁻¹ − v) H_s + 1`. -/
abbrev heckeParam : LaurentPolynomial ℤ := LaurentPolynomial.T (-1) - LaurentPolynomial.T 1

/-- `bar` is the **bar involution** of `H` (README Conventions 5, §1.1): it is `v ↦ v⁻¹` on `𝒜`
and sends each `H_s` to `H_s⁻¹`. These two conditions determine `bar`, since `𝒜` and the `H_s`
generate `H` and each `H_s` is a unit; the bar involution satisfies them. -/
def IsBarInvolution (bar : M.HeckeAlgebra heckeParam →+* M.HeckeAlgebra heckeParam) : Prop :=
  (∀ a : LaurentPolynomial ℤ,
      bar (algebraMap _ _ a) = algebraMap _ _ (LaurentPolynomial.invert a)) ∧
    ∀ s : B, bar (CoxeterMatrix.HeckeAlgebra.T M heckeParam s) *
      CoxeterMatrix.HeckeAlgebra.T M heckeParam s = 1

/-- `b` is the **Kazhdan–Lusztig basis element** `b_x` (README Conventions 5, §1.1;
Elias–Williamson, Soergel calculus, Theorem 2.3): `b` is fixed by the bar involution `bar`, its
coefficient on `H_x` in the standard basis is `1`, and its coefficient on every other `H_y` lies
in `v ℤ[v]`. For each `x` exactly one such element exists. -/
def IsKazhdanLusztigElement (cs : CoxeterSystem M W)
    (bar : M.HeckeAlgebra heckeParam →+* M.HeckeAlgebra heckeParam) (x : W)
    (b : M.HeckeAlgebra heckeParam) : Prop :=
  bar b = b ∧ (CoxeterMatrix.HeckeAlgebra.basisTw heckeParam cs).repr b x = 1 ∧
    ∀ y ≠ x, ∃ p : Polynomial ℤ, (CoxeterMatrix.HeckeAlgebra.basisTw heckeParam cs).repr b y =
      LaurentPolynomial.T 1 * Polynomial.toLaurent p

/-! ## Layer 4: Kazhdan–Lusztig positivity -/

/-- **Positivity of Kazhdan–Lusztig polynomials** (README §4.3; Elias–Williamson, Hodge theory,
Corollary 1.2 (1)): for every Coxeter system, every coefficient of `h_{y,x}`, the coefficient of
`H_y` in `b_x`, is nonnegative. Since `h_{y,x} = v^{ℓ(x)−ℓ(y)} P_{y,x}(v⁻²)`, so is every
coefficient of every Kazhdan–Lusztig polynomial. -/
theorem IsKazhdanLusztigElement.coeff_nonneg (cs : CoxeterSystem M W)
    {bar : M.HeckeAlgebra heckeParam →+* M.HeckeAlgebra heckeParam} (hbar : IsBarInvolution bar)
    {x : W} {b : M.HeckeAlgebra heckeParam} (hb : IsKazhdanLusztigElement cs bar x b)
    (y : W) (n : ℤ) :
    0 ≤ ((CoxeterMatrix.HeckeAlgebra.basisTw heckeParam cs).repr b y).coeff n := by
  sorry

/-- **Positivity of the structure constants** (README §4.3; Elias–Williamson, Hodge theory,
Corollary 1.2 (2)): if `b z` is the Kazhdan–Lusztig basis element of `z` for every `z`, then
`b x * b y = Σ_z μ_z b z` with every coefficient of every `μ_z ∈ 𝒜` nonnegative. The `b z` form an
`𝒜`-basis of `H` (README §1.1), so the `μ_z` are the structure constants. -/
theorem exists_structureConstants_nonneg (cs : CoxeterSystem M W)
    {bar : M.HeckeAlgebra heckeParam →+* M.HeckeAlgebra heckeParam} (hbar : IsBarInvolution bar)
    {b : W → M.HeckeAlgebra heckeParam} (hb : ∀ z, IsKazhdanLusztigElement cs bar z (b z))
    (x y : W) :
    ∃ μ : W →₀ LaurentPolynomial ℤ,
      b x * b y = Finsupp.linearCombination (LaurentPolynomial ℤ) b μ ∧
        ∀ z n, 0 ≤ (μ z).coeff n := by
  sorry

/-- **Inverse Kazhdan–Lusztig positivity** (README §4.4; Elias–Williamson, Hodge theory,
Remark 6.10): if `b z` is the Kazhdan–Lusztig basis element of `z` for every `z`, then
`H_x = Σ_z g_z b z` with `(−1)^{ℓ(x)−ℓ(z)} g_z ∈ ℤ_{≥0}[v]`: no negative power of `v` occurs in
`g_z`, and the coefficients of `(−1)^{ℓ(x)−ℓ(z)} g_z` are nonnegative (the sign is written with
`ℓ(x) + ℓ(z)`, of the same parity). -/
theorem exists_inverseKazhdanLusztig_nonneg (cs : CoxeterSystem M W)
    {bar : M.HeckeAlgebra heckeParam →+* M.HeckeAlgebra heckeParam} (hbar : IsBarInvolution bar)
    {b : W → M.HeckeAlgebra heckeParam} (hb : ∀ z, IsKazhdanLusztigElement cs bar z (b z))
    (x : W) :
    ∃ g : W →₀ LaurentPolynomial ℤ,
      CoxeterMatrix.HeckeAlgebra.Tw heckeParam cs x =
          Finsupp.linearCombination (LaurentPolynomial ℤ) b g ∧
        ∀ z n, 0 ≤ (-1) ^ (cs.length x + cs.length z) * (g z).coeff n ∧
          (n < 0 → (g z).coeff n = 0) := by
  sorry

end KazhdanLusztig

end TauCetiRoadmap.SoergelBimodules
