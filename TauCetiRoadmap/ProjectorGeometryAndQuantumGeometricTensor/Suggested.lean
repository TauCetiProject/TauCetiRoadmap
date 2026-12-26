/-
Proof fragments adapted from Jeromie Beasley's iqgt-grassmannian-lean.

MIT License

Copyright (c) 2026 Jeromie Beasley

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
-/
module

public import Mathlib.Algebra.Star.StarProjection
public import Mathlib.Analysis.Matrix.PosDef
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring

/-!
The README is the definitive roadmap specification. This file gives suggested
interfaces and checked prototypes for finite-dimensional targets.
-/

@[expose] public section

namespace TauCetiRoadmap.ProjectorGeometryAndQuantumGeometricTensor

open Matrix ComplexConjugate
open scoped ComplexOrder

section Ring
variable {R : Type*} [Ring R]

/-- The linearised projector constraint `V = ΠV + VΠ` (§2). -/
def TangentEquation (P V : R) : Prop := V = P * V + V * P

/-- §2, converse of (2.1): if both diagonal blocks vanish, `V` is tangent. -/
theorem tangent_of_blocks {P V : R} (h1 : P * V * P = 0) (h2 : (1 - P) * V * (1 - P) = 0) :
    TangentEquation P V := by
  have e : (1 - P) * V * (1 - P) = V - (P * V + V * P) + P * V * P := by noncomm_ring
  rw [e, h1, add_zero, sub_eq_zero] at h2
  exact h2

/-- §2: `-V` moves the complement `1 - Π`. -/
theorem tangent_compl {P V : R} (hV : TangentEquation P V) : TangentEquation (1 - P) (-V) := by
  unfold TangentEquation at *
  have e : (1 - P) * -V + -V * (1 - P) = -V - V + (P * V + V * P) := by noncomm_ring
  rw [e, ← hV]; abel

/-- The offDiagonalPartribution operator (§4.4). -/
def offDiagonalPart (Ω P : R) : R := (1 - P) * Ω * P + P * Ω * (1 - P)

theorem offDiagonalPart_double_bracket (Ω P : R) (hP : IsIdempotentElem P) :
    offDiagonalPart Ω P = (Ω * P - P * Ω) * P - P * (Ω * P - P * Ω) := by
  have h := hP.eq
  calc offDiagonalPart Ω P = Ω * P + P * Ω - P * Ω * P - P * Ω * P := by unfold offDiagonalPart; noncomm_ring
    _ = Ω * (P * P) + (P * P) * Ω - P * Ω * P - P * Ω * P := by rw [h]
    _ = (Ω * P - P * Ω) * P - P * (Ω * P - P * Ω) := by noncomm_ring

theorem proj_mul_compl {P : R} (hP : IsIdempotentElem P) : P * (1 - P) = 0 := by
  rw [mul_sub, mul_one, hP.eq, sub_self]

theorem compl_mul_proj {P : R} (hP : IsIdempotentElem P) : (1 - P) * P = 0 := by
  rw [sub_mul, one_mul, hP.eq, sub_self]

theorem proj_mul_offDiagonalPart (Ω P : R) (hP : IsIdempotentElem P) :
    P * offDiagonalPart Ω P = P * Ω * (1 - P) := by
  have a : P * offDiagonalPart Ω P = (P * (1 - P)) * Ω * P + (P * P) * Ω * (1 - P) := by
    unfold offDiagonalPart; noncomm_ring
  rw [a, proj_mul_compl hP, hP.eq, zero_mul, zero_mul, zero_add]

theorem offDiagonalPart_mul_proj (Ω P : R) (hP : IsIdempotentElem P) :
    offDiagonalPart Ω P * P = (1 - P) * Ω * P := by
  have b : offDiagonalPart Ω P * P = (1 - P) * Ω * (P * P) + P * Ω * ((1 - P) * P) := by
    unfold offDiagonalPart; noncomm_ring
  rw [b, compl_mul_proj hP, hP.eq, mul_zero, add_zero]

/-- §4.4: the offDiagonalPartribution operator is a tangent vector at `Π`. -/
theorem offDiagonalPart_tangent (Ω P : R) (hP : IsIdempotentElem P) : TangentEquation P (offDiagonalPart Ω P) := by
  unfold TangentEquation
  rw [proj_mul_offDiagonalPart Ω P hP, offDiagonalPart_mul_proj Ω P hP]
  unfold offDiagonalPart; exact add_comm _ _

/-- §4.4: `F(Ω, Π) = 0` exactly when `Ω` commutes with `Π`. -/
theorem offDiagonalPart_eq_zero_iff (Ω P : R) (hP : IsIdempotentElem P) :
    offDiagonalPart Ω P = 0 ↔ Ω * P = P * Ω := by
  constructor
  · intro hF
    have a := proj_mul_offDiagonalPart Ω P hP
    have b := offDiagonalPart_mul_proj Ω P hP
    rw [hF, mul_zero, mul_sub, mul_one] at a
    rw [hF, zero_mul, sub_mul, one_mul, sub_mul] at b
    have e1 : P * Ω = P * Ω * P := sub_eq_zero.mp a.symm
    have e2 : Ω * P = P * Ω * P := sub_eq_zero.mp b.symm
    rw [e2, ← e1]
  · intro hc
    rw [offDiagonalPart_double_bracket Ω P hP, hc, sub_self, zero_mul, mul_zero, sub_self]

theorem tangent_blocks_zero {P V : R} (hP : IsIdempotentElem P)
    (hV : TangentEquation P V) : P * V * P = 0 ∧ (1 - P) * V * (1 - P) = 0 := by
  have hPP := hP.eq
  have hpvp : P * V * P = 0 := by
    have h : P * V * P = P * V * P + P * V * P := calc
      _ = P * (P * V + V * P) * P := by rw [← hV]
      _ = _ := by
        simp only [mul_add, add_mul, ← mul_assoc, hPP]
        rw [mul_assoc (P * V) P P, hPP]
    have hcancel := congrArg (fun x => x - P * V * P) h
    simpa only [sub_self, add_sub_cancel_right] using hcancel.symm
  refine ⟨hpvp, ?_⟩
  have h : (1 - P) * V * (1 - P) = V - (P * V + V * P) + P * V * P := by noncomm_ring
  rw [h, ← hV, hpvp, sub_self, add_zero]

theorem tangent_split {P V : R} (hP : IsIdempotentElem P) (hV : TangentEquation P V) :
    V = P * V * (1 - P) + (1 - P) * V * P := by
  have hz := (tangent_blocks_zero hP hV).1
  have h : P * V * (1 - P) + (1 - P) * V * P =
      P * V + V * P - (P * V * P + P * V * P) := by noncomm_ring
  rw [h, hz, add_zero, sub_zero]
  exact hV

end Ring

section ComplexMatrices

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The intrinsic tensor `Q_Π(V, W) = Tr(ΠVW)`. -/
def Q (P V W : Matrix n n ℂ) : ℂ := trace (P * V * W)

omit [DecidableEq n] in
/-- `Q(V, W) = Tr((VΠ)†(WΠ))` for self-adjoint `V` and an orthogonal projector `Π`. -/
theorem Q_eq (P V W : Matrix n n ℂ) (hP : Pᴴ = P) (hPP : P * P = P) (hV : Vᴴ = V) :
    Q P V W = trace ((V * P)ᴴ * (W * P)) := by
  unfold Q
  rw [conjTranspose_mul, hV, hP, ← mul_assoc, trace_mul_comm (P * V * W) P, ← mul_assoc,
    ← mul_assoc, hPP]

omit [DecidableEq n] in
/-- The Frobenius pairing is Hermitian: `Tr(B†A) = conj Tr(A†B)`. -/
theorem frob_herm (A B : Matrix n n ℂ) : trace (Bᴴ * A) = conj (trace (Aᴴ * B)) := by
  rw [← Complex.star_def, ← trace_conjTranspose, conjTranspose_mul, conjTranspose_conjTranspose]

omit [DecidableEq n] in
/-- The Frobenius pairing as a sum of entries. -/
theorem frob_sum (A B : Matrix n n ℂ) :
    ∑ p : n × n, conj (A p.1 p.2) * B p.1 p.2 = trace (Aᴴ * B) := by
  simp only [trace, diag, Fintype.sum_prod_type]
  exact Finset.sum_comm

/-- The two tangent vectors `VΠ`, `WΠ` as the columns of one matrix. -/
def cols (A B : Matrix n n ℂ) : Matrix (n × n) (Fin 2) ℂ := of fun p a => ![A, B] a p.1 p.2

omit [DecidableEq n] in
theorem gram_entries (A B : Matrix n n ℂ) :
    ((cols A B)ᴴ * cols A B) 0 0 = trace (Aᴴ * A) ∧ ((cols A B)ᴴ * cols A B) 0 1 = trace (Aᴴ * B) ∧
      ((cols A B)ᴴ * cols A B) 1 0 = trace (Bᴴ * A) ∧
        ((cols A B)ᴴ * cols A B) 1 1 = trace (Bᴴ * B) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [Matrix.mul_apply] <;> simp [Matrix.conjTranspose_apply, cols, frob_sum]

omit [DecidableEq n] in
/-- **The Gram determinant is nonnegative** (positive semidefiniteness of `Q`):
`Q(V,V) Q(W,W) − Q(V,W) Q(W,V)` has nonnegative real part. -/
theorem gram_det_nonneg (A B : Matrix n n ℂ) :
    0 ≤ trace (Aᴴ * A) * trace (Bᴴ * B) - trace (Aᴴ * B) * trace (Bᴴ * A) := by
  have h := (posSemidef_conjTranspose_mul_self (cols A B)).det_nonneg
  rw [det_fin_two] at h
  obtain ⟨h00, h01, h10, h11⟩ := gram_entries A B
  rwa [h00, h01, h10, h11] at h

omit [DecidableEq n] in
/-- **Theorem 6.1 (Metric control of Berry curvature).** With `g = Re Q` and `Ω = 2 Im Q`,
`(Im Q(V,W))² ≤ g(V,V) g(W,W) − g(V,W)²`, i.e. `|Ω| ≤ 2√(g(V,V)g(W,W) − g(V,W)²)`. -/
theorem metric_control (P V W : Matrix n n ℂ) (hP : Pᴴ = P) (hPP : P * P = P) (hV : Vᴴ = V)
    (hW : Wᴴ = W) :
    (Q P V W).im ^ 2 ≤ (Q P V V).re * (Q P W W).re - (Q P V W).re ^ 2 := by
  set A := V * P
  set B := W * P
  have eVV : Q P V V = trace (Aᴴ * A) := Q_eq P V V hP hPP hV
  have eWW : Q P W W = trace (Bᴴ * B) := Q_eq P W W hP hPP hW
  have eVW : Q P V W = trace (Aᴴ * B) := Q_eq P V W hP hPP hV
  have hBA : trace (Bᴴ * A) = conj (trace (Aᴴ * B)) := frob_herm A B
  have hAA : (trace (Aᴴ * A)).im = 0 := by
    have := frob_herm A A
    exact Complex.conj_eq_iff_im.mp this.symm
  have hBB : (trace (Bᴴ * B)).im = 0 := by
    have := frob_herm B B
    exact Complex.conj_eq_iff_im.mp this.symm
  have hd := gram_det_nonneg A B
  rw [hBA] at hd
  have hre := (Complex.nonneg_iff.mp hd).1
  rw [eVV, eWW, eVW]
  simp only [Complex.sub_re, Complex.mul_re, Complex.conj_re, Complex.conj_im, hAA, hBB,
    mul_zero, sub_zero] at hre
  nlinarith [hre]

omit [DecidableEq n] in
/-- **Corollary 6.1.** Metric rigidity `g(V,V) = 0` forces `Ω(V,W) = 0`. -/
theorem rigidity_kills_curvature (P V W : Matrix n n ℂ) (hP : Pᴴ = P) (hPP : P * P = P)
    (hV : Vᴴ = V) (hW : Wᴴ = W) (h0 : (Q P V V).re = 0) : (Q P V W).im = 0 := by
  have h := metric_control P V W hP hPP hV hW
  rw [h0, zero_mul, zero_sub] at h
  nlinarith [sq_nonneg (Q P V W).re, sq_nonneg (Q P V W).im]

/-- Multiplication by the inverse of the real normalization constant. -/
noncomputable def scaledMatrix (k : ℝ) (P : Matrix n n ℂ) : Matrix n n ℂ :=
  ((k : ℂ)⁻¹) • P

/-- Twice the variation solves the anticommutator equation for a normalized projector. -/
theorem sld_projector (P V : Matrix n n ℂ) (k : ℝ) (hV : TangentEquation P V) :
    (V + V) * scaledMatrix k P + scaledMatrix k P * (V + V) =
      scaledMatrix k V + scaledMatrix k V := by
  unfold scaledMatrix
  rw [Matrix.mul_smul, Matrix.smul_mul, ← smul_add, ← smul_add]
  congr 1
  rw [add_mul, mul_add]
  calc
    V * P + V * P + (P * V + P * V) = (P * V + V * P) + (P * V + V * P) := by abel
    _ = V + V := by rw [← hV]

omit [DecidableEq n] in
/-- The trace-square of the chosen SLD is four times the scaled metric. -/
theorem fisher_projector (P V : Matrix n n ℂ) (k : ℝ) :
    (Matrix.trace (scaledMatrix k P * (V + V) * (V + V))).re =
      (4 / k) * (Q P V V).re := by
  unfold scaledMatrix Q
  rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.trace_smul]
  have h : P * (V + V) * (V + V) = (4 : ℂ) • (P * V * V) := by
    have htwo : V + V = (2 : ℂ) • V := by simp [two_smul]
    rw [htwo]
    simp only [Matrix.mul_smul, Matrix.smul_mul, smul_smul]
    norm_num
  rw [h, Matrix.trace_smul]
  change (((k : ℂ)⁻¹) * ((4 : ℂ) * (P * V * V).trace)).re = _
  calc
    (((k : ℂ)⁻¹) * ((4 : ℂ) * (P * V * V).trace)).re =
        k⁻¹ * (4 * (P * V * V).trace.re) := by
      rw [← Complex.ofReal_inv, Complex.mul_re, Complex.mul_re]
      simp
    _ = _ := by ring

omit [DecidableEq n] in
theorem metric_control_of_isStarProjection (P V W : Matrix n n ℂ) (hP : IsStarProjection P)
    (hV : Vᴴ = V) (hW : Wᴴ = W) :
    (Q P V W).im ^ 2 ≤ (Q P V V).re * (Q P W W).re - (Q P V W).re ^ 2 :=
  metric_control P V W hP.isSelfAdjoint.star_eq hP.isIdempotentElem.eq hV hW

end ComplexMatrices

section Checks

private def p2 : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, 0]
private def v2 : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]
private def w2 : Matrix (Fin 2) (Fin 2) ℂ := !![0, -Complex.I; Complex.I, 0]
private def otherCorner : Matrix (Fin 2) (Fin 2) ℂ := !![0, 0; 0, 1]

example : p2 * otherCorner * p2 = 0 ∧ ¬ TangentEquation p2 otherCorner := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [p2, otherCorner, Matrix.mul_apply, Fin.sum_univ_two]
  · intro h
    have hentry := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℂ => M 1 1) h
    norm_num [p2, otherCorner, Matrix.add_apply, Matrix.mul_apply, Fin.sum_univ_two] at hentry

example : Q p2 v2 v2 = 1 ∧ Q p2 w2 w2 = 1 ∧ Q p2 v2 w2 = Complex.I := by
  norm_num [Q, p2, v2, w2, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two,
    Complex.I_mul_I]

private def p3 : Matrix (Fin 3) (Fin 3) ℂ := !![1, 0, 0; 0, 0, 0; 0, 0, 0]
private def v3 : Matrix (Fin 3) (Fin 3) ℂ := !![0, 1, 0; 1, 0, 0; 0, 0, 0]
private def w3 : Matrix (Fin 3) (Fin 3) ℂ := !![0, 0, 1; 0, 0, 0; 1, 0, 0]

example : Q p3 v3 v3 = 1 ∧ Q p3 w3 w3 = 1 ∧ Q p3 v3 w3 = 0 := by
  norm_num [Q, p3, v3, w3, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_succ]

private def rankTwo : Matrix (Fin 3) (Fin 3) ℂ := !![1, 0, 0; 0, 1, 0; 0, 0, 0]

example : (Matrix.trace (scaledMatrix 2 rankTwo * (w3 + w3) * (w3 + w3))).re = 2 := by
  rw [fisher_projector]
  norm_num [Q, rankTwo, w3, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_succ]

end Checks

end TauCetiRoadmap.ProjectorGeometryAndQuantumGeometricTensor
