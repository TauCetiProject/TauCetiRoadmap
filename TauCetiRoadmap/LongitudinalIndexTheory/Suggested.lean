/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib

/-!
# Pseudodifferential operators on Lie groupoids and the longitudinal index theorem: signatures

The roadmap is `README.md`; this file is not the roadmap. It states, each with `sorry` unless a
proof is given, the parts of the roadmap that need no groupoid, distribution or K-theory carrier
at the pinned Mathlib and Tau Ceti: classical symbols on the dual of the trivial bundle
`ℝ^q × ℝ^p`, their principal symbols and their homogeneous model (Lo1.1); the pairing of the
conormal distribution of a symbol with a test function in the Fourier convention of the README,
with its normalization, its sign witness and its continuous kernels in low order (Lo1.2); the
algebra of Connes's index idempotent, which holds in every ring and is proved here (Lo3.3); and
the Hadamard lemma behind the smooth structure of the deformation to the normal cone (Lo4.1).

Headline theorems of the README that are not statable at the pins, and the carrier each lacks:

* Lo1.3: distributions on manifolds and their density bundles (ComplexKahlerGeometry K5a) are not
  at the pin.
* Lo2: there is no Lie groupoid carrier (LieGroupoidsPoisson §G0.2) and no half-density
  convolution algebra (FoliationCStarAlgebras Fo4.1).
* Lo3: there is no reduced groupoid C*-algebra (FoliationCStarAlgebras Fo4.2), no K-theory of
  C*-algebras (OperatorKTheory K1–K3), no compactly supported topological K-theory
  (TopologicalKTheory T3) and no reduced algebraic K₀ of a nonunital algebra
  (AlgebraicKTheory A3.4).
* Lo4: the deformation to the normal cone needs a manifold structure on `Y × ℝ* ⊔ N × {0}` glued
  by the charts of the README, and its groupoid structure needs LieGroupoidsPoisson §G0.2.
* Lo5–Lo6: these are statements about the holonomy groupoids of FoliationCStarAlgebras and the
  K-theory above.

Symbols here are scalar valued; the README's take values in a finite-dimensional space or bundle,
where every statement holds entrywise.
-/

@[expose] public section

noncomputable section

open MeasureTheory Real
open scoped FourierTransform ContDiff

namespace TauCetiRoadmap.LongitudinalIndexTheory

/-! ## Layer Lo1: symbols on vector bundles and conormal distributions -/

/-- Euclidean coordinates `ℝⁿ`, as in PseudodifferentialOperators. -/
abbrev CoordinateSpace (n : ℕ) := EuclideanSpace ℝ (Fin n)

/-- The iterated coordinate derivative along the list of coordinate directions `indices`, the
last entry of the list applied first. -/
def coordinateDeriv {n : ℕ} {A : Type*} [NormedAddCommGroup A] [NormedSpace ℝ A]
    (indices : List (Fin n)) (f : CoordinateSpace n → A) : CoordinateSpace n → A :=
  match indices with
  | [] => f
  | j :: js => fun x => fderiv ℝ (coordinateDeriv js f) x (EuclideanSpace.single j 1)

/-- The mixed derivative `∂_x^α ∂_ξ^β a(x, ξ)` of a function on `ℝ^q × ℝ^p`: the fibre
derivatives `β` first, then the base derivatives `α`. -/
def mixedDeriv {q p : ℕ} {A : Type*} [NormedAddCommGroup A] [NormedSpace ℝ A]
    (α : List (Fin q)) (β : List (Fin p)) (a : CoordinateSpace q × CoordinateSpace p → A)
    (x : CoordinateSpace q) (ξ : CoordinateSpace p) : A :=
  coordinateDeriv α (fun y => coordinateDeriv β (fun η => a (y, η)) ξ) x

/-- A symbol of order `m` on the dual of the trivial bundle `ℝ^q × ℝ^p` (README, Lo1.1): a smooth
function with `‖∂_x^α ∂_ξ^β a(x, ξ)‖ ≤ C ⟨ξ⟩^{m - |β|}` for `x` in each compact set. The base
dimension `q` and the fibre dimension `p` are independent. -/
structure BundleSymbol (q p : ℕ) (m : ℝ) where
  /-- The symbol as a function of the base point and the covector. -/
  toFun : CoordinateSpace q × CoordinateSpace p → ℂ
  smooth : ContDiff ℝ ∞ toFun
  derivative_bound : ∀ K : Set (CoordinateSpace q), IsCompact K →
    ∀ (α : List (Fin q)) (β : List (Fin p)), ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ K, ∀ ξ,
      ‖mixedDeriv α β toFun x ξ‖ ≤ C * (1 + ‖ξ‖ ^ 2) ^ ((m - β.length) / 2)

/-- A function on `ℝ^q × (ℝ^p ∖ 0)` that is smooth and positively homogeneous of degree `m` in
the covector (README, Lo1.1); its value on the zero section is set to `0`. -/
structure HomogeneousBundleSymbol (q p : ℕ) (m : ℝ) where
  /-- The homogeneous function, extended by zero to the zero section. -/
  toFun : CoordinateSpace q × CoordinateSpace p → ℂ
  zero_section : ∀ x, toFun (x, 0) = 0
  smooth_away_zero : ContDiffOn ℝ ∞ toFun {z | z.2 ≠ 0}
  homogeneous : ∀ x ξ, ξ ≠ 0 → ∀ t : ℝ, 0 < t →
    toFun (x, t • ξ) = ((t ^ m : ℝ) : ℂ) * toFun (x, ξ)

/-- A frequency cutoff: smooth, `0` for `‖ξ‖ ≤ 1` and `1` for `‖ξ‖ ≥ 2`. -/
structure FrequencyCutoff (p : ℕ) where
  /-- The cutoff function. -/
  toFun : CoordinateSpace p → ℝ
  smooth : ContDiff ℝ ∞ toFun
  zero_near_origin : ∀ ξ, ‖ξ‖ ≤ 1 → toFun ξ = 0
  one_at_infinity : ∀ ξ, 2 ≤ ‖ξ‖ → toFun ξ = 1

/-- A classical symbol of order `m` (README, Lo1.1): homogeneous terms of degrees `m - j` whose
cut-off partial sums leave remainders of order `m - N`. -/
structure ClassicalBundleSymbol (q p : ℕ) (m : ℝ) where
  /-- The total symbol. -/
  symbol : BundleSymbol q p m
  /-- The cutoff used to extend the homogeneous terms across the zero section. -/
  cutoff : FrequencyCutoff p
  /-- The homogeneous term of degree `m - j`; `terms 0` is the principal symbol. -/
  terms : (j : ℕ) → HomogeneousBundleSymbol q p (m - j)
  /-- The remainder after `N` terms. -/
  remainder : (N : ℕ) → BundleSymbol q p (m - N)
  remainder_eq : ∀ (N : ℕ) x ξ, (remainder N).toFun (x, ξ) =
    symbol.toFun (x, ξ) - ∑ j ∈ Finset.range N, (cutoff.toFun ξ : ℂ) * (terms j).toFun (x, ξ)

/-- **The principal symbol is a limit along rays** (README, Lo1.1; Debord–Skandalis, p. 13):
`t^{-m} a(x, tξ) → a_m(x, ξ)` as `t → ∞`, for `ξ ≠ 0`. -/
theorem ClassicalBundleSymbol.tendsto_principal {q p : ℕ} {m : ℝ}
    (a : ClassicalBundleSymbol q p m) (x : CoordinateSpace q) {ξ : CoordinateSpace p}
    (hξ : ξ ≠ 0) :
    Filter.Tendsto (fun t : ℝ ↦ ((t ^ (-m) : ℝ) : ℂ) * a.symbol.toFun (x, t • ξ))
      Filter.atTop (nhds ((a.terms 0).toFun (x, ξ))) := by
  sorry

/-- The homogeneous model of a classical symbol (README, Lo1.1):
`b(x, ξ, t) = t^m a(x, ξ / t)` for `t > 0` and `b(x, ξ, 0) = a_m(x, ξ)`. -/
def ClassicalBundleSymbol.homogeneousModel {q p : ℕ} {m : ℝ} (a : ClassicalBundleSymbol q p m)
    (z : CoordinateSpace q × CoordinateSpace p × ℝ) : ℂ :=
  if 0 < z.2.2 then ((z.2.2 ^ m : ℝ) : ℂ) * a.symbol.toFun (z.1, z.2.2⁻¹ • z.2.1)
  else (a.terms 0).toFun (z.1, z.2.1)

/-- **The homogeneous model is smooth** up to `t = 0` away from `(ξ, t) = (0, 0)` (README, Lo1.1;
Debord–Skandalis, Remark 3.1, p. 13, with the exponent `t^m`). -/
theorem ClassicalBundleSymbol.contDiffOn_homogeneousModel {q p : ℕ} {m : ℝ}
    (a : ClassicalBundleSymbol q p m) :
    ContDiffOn ℝ ∞ a.homogeneousModel {z | 0 ≤ z.2.2 ∧ (z.2.1 ≠ 0 ∨ z.2.2 ≠ 0)} := by
  sorry

/-- The pairing of the conormal distribution of the symbol `a` with a test function `f`
(README, Conventions and Lo1.2):
`(2π)^{-p} ∫ ∫ ∫ e^{i⟨u, ξ⟩} a(x, ξ) f(x, u) du dξ dx`, written with Mathlib's inverse Fourier
transform `𝓕⁻ g ζ = ∫ e^{2πi⟨u, ζ⟩} g u du` and the change of frequency `ξ = 2πζ`. -/
def conormalPairing {q p : ℕ} (a : CoordinateSpace q × CoordinateSpace p → ℂ)
    (f : CoordinateSpace q × CoordinateSpace p → ℂ) : ℂ :=
  ∫ x, ∫ ζ, a (x, (2 * π) • ζ) * 𝓕⁻ (fun u ↦ f (x, u)) ζ

/-- **Normalization** (README, Lo1.2, Checks): the symbol `1` gives the delta distribution of the
zero section. -/
theorem conormalPairing_one {q p : ℕ} {f : CoordinateSpace q × CoordinateSpace p → ℂ}
    (hf : ContDiff ℝ ∞ f) (hc : HasCompactSupport f) :
    conormalPairing (fun _ ↦ 1) f = ∫ x, f (x, 0) := by
  sorry

/-- **The sign witness** (README, Conventions): for `p = 1` the symbol `iξ` gives the
distribution `f ↦ -∂_u f(x, 0)`, so that left convolution with it is `d/du`. The pairing of
Debord–Skandalis (p. 14) gives `+∂_u f(x, 0)`. -/
theorem conormalPairing_I_mul {q : ℕ} {f : CoordinateSpace q × CoordinateSpace 1 → ℂ}
    (hf : ContDiff ℝ ∞ f) (hc : HasCompactSupport f) :
    conormalPairing (fun z ↦ Complex.I * ((z.2 0 : ℝ) : ℂ)) f =
      -∫ x, fderiv ℝ (fun u ↦ f (x, u)) 0 (EuclideanSpace.single 0 1) := by
  sorry

/-- **Low order gives continuous kernels** (README, Lo1.2; Debord–Skandalis, proof of
Proposition 3.4, p. 16): for `m < -p` the conormal distribution of a symbol of order `m` is a
continuous function. -/
theorem exists_continuous_kernel {q p : ℕ} {m : ℝ} (a : BundleSymbol q p m) (hm : m < -p) :
    ∃ k : CoordinateSpace q × CoordinateSpace p → ℂ, Continuous k ∧
      ∀ f : CoordinateSpace q × CoordinateSpace p → ℂ, ContDiff ℝ ∞ f → HasCompactSupport f →
        conormalPairing a.toFun f = ∫ z, k z * f z := by
  sorry

/-- **A computed kernel** (README, Lo1.2, Checks): for `p = 1` the symbol `(1 + ξ²)⁻¹`, of order
`-2`, has the continuous kernel `e^{-|u|} / 2`, which is not differentiable at `u = 0`. -/
theorem conormalPairing_inv_one_add_sq {f : CoordinateSpace 0 × CoordinateSpace 1 → ℂ}
    (hf : ContDiff ℝ ∞ f) (hc : HasCompactSupport f) :
    conormalPairing (fun z ↦ (((1 + (z.2 0) ^ 2)⁻¹ : ℝ) : ℂ)) f =
      ∫ z, ((Real.exp (-|z.2 0|) / 2 : ℝ) : ℂ) * f z := by
  sorry

/-! ## Layer Lo3: the index idempotent -/

section IndexIdempotent

variable {R : Type*} [Ring R]

/-- Connes's index idempotent (README, Lo3.3; Connes 1994, Chapter II, §9.α, p. 136): for `D`
and a parametrix `Q`, with `S₀ = 1 - Q D` and `S₁ = 1 - D Q`,
`e = [[1 - S₁², (S₁ + S₁²) D], [S₀ Q, S₀²]]`. -/
def indexIdempotent (D Q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![1 - (1 - D * Q) ^ 2, ((1 - D * Q) + (1 - D * Q) ^ 2) * D;
    (1 - Q * D) * Q, (1 - Q * D) ^ 2]

/-- **The index idempotent is idempotent** in every ring, with no hypothesis on `D` and `Q`
(README, Lo3.3). -/
theorem isIdempotentElem_indexIdempotent (D Q : R) :
    IsIdempotentElem (indexIdempotent D Q) := by
  unfold IsIdempotentElem indexIdempotent
  rw [Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.isValue, Fin.mk_one,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.empty_val', Matrix.cons_val_fin_one] <;> noncomm_ring

/-- **The index idempotent is `diag(1, 0)` modulo the ideal of the remainders** (README, Lo3.3):
its difference with `diag(1, 0)` has entries in every two-sided ideal containing `1 - Q D` and
`1 - D Q`. -/
theorem indexIdempotent_sub_mem (D Q : R) (J : TwoSidedIdeal R) (h₀ : 1 - Q * D ∈ J)
    (h₁ : 1 - D * Q ∈ J) (i j : Fin 2) :
    (indexIdempotent D Q - (!![1, 0; 0, 0] : Matrix (Fin 2) (Fin 2) R)) i j ∈ J := by
  have hS₁ : (1 - D * Q) ^ 2 ∈ J := by rw [sq]; exact J.mul_mem_right _ _ h₁
  have hS₀ : (1 - Q * D) ^ 2 ∈ J := by rw [sq]; exact J.mul_mem_right _ _ h₀
  fin_cases i <;> fin_cases j <;> simp only [indexIdempotent, Matrix.sub_apply, Fin.zero_eta,
    Fin.isValue, Fin.mk_one, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one]
  · rw [show (1 : R) - (1 - D * Q) ^ 2 - 1 = -(1 - D * Q) ^ 2 by noncomm_ring]
    exact J.neg_mem hS₁
  · rw [sub_zero]; exact J.mul_mem_right _ _ (J.add_mem h₁ hS₁)
  · rw [sub_zero]; exact J.mul_mem_right _ _ h₀
  · rw [sub_zero]; exact hS₀

/-- **An invertible operator has index zero** (README, Lo3.3, Checks): if `Q` is a two-sided
inverse of `D`, the index idempotent is `diag(1, 0)`. -/
theorem indexIdempotent_of_inverse {D Q : R} (h₁ : Q * D = 1) (h₂ : D * Q = 1) :
    indexIdempotent D Q = !![1, 0; 0, 0] := by
  simp [indexIdempotent, h₁, h₂]

end IndexIdempotent

/-! ## Layer Lo4: the Hadamard lemma of the deformation to the normal cone -/

/-- The function `f^dnc` of the deformation to the normal cone of the zero section of
`ℝ^q × ℝ^p`, in the exponential chart of the README (Lo4.1; Debord–Skandalis, p. 9):
`(x, v, λ) ↦ f(x, λv) / λ` for `λ ≠ 0`, and the normal derivative `∂_v f(x, 0)` at `λ = 0`. -/
def dncLift {q p : ℕ} (f : CoordinateSpace q × CoordinateSpace p → ℝ)
    (z : CoordinateSpace q × CoordinateSpace p × ℝ) : ℝ :=
  if z.2.2 = 0 then fderiv ℝ (fun u ↦ f (z.1, u)) 0 z.2.1 else f (z.1, z.2.2 • z.2.1) / z.2.2

/-- **Hadamard's lemma for the deformation to the normal cone** (README, Lo4.1): if `f` is smooth
and vanishes on the zero section, `f^dnc` is smooth, so the two descriptions of the smooth
structure of `DNC(Y, Z)` agree. -/
theorem contDiff_dncLift {q p : ℕ} {f : CoordinateSpace q × CoordinateSpace p → ℝ}
    (hf : ContDiff ℝ ∞ f) (h0 : ∀ x, f (x, 0) = 0) : ContDiff ℝ ∞ (dncLift f) := by
  sorry

end TauCetiRoadmap.LongitudinalIndexTheory
