import Mathlib
import TauCeti.RingTheory.PowerSeries.Coordinate.Basic
import TauCeti.RingTheory.PowerSeries.Log.Basic
import TauCeti.RingTheory.PowerSeries.Subst.Inv

/-!
# Bell polynomials and Riordan arrays: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the headlines of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are:
* Layer 1: the fundamental theorem `sum_riordanArray_mul_coeff`, the product
  `sum_riordanArray_mul_riordanArray` and Pascal's triangle `riordanArray_mk_one_X_mul_mk_one`;
* Layer 2: the faithfulness `RiordanGroup.toMatrix_injective` of the matrix representation;
* Layer 3: the `A`-sequence recurrence `riordanArray_succ_succ` with
  `RiordanGroup.h_eq_X_mul_subst_aSeries` and `RiordanGroup.aSeries_mul_h_inv`, Rogers' theorem
  `exists_toMatrix_eq_iff_exists_aSequence`, and the `Z`-sequence `existsUnique_zSequence` with
  `RiordanGroup.d_mul_one_sub_X_mul_subst`;
* Layer 4: the count `Finpartition.card_filter_map_card_parts_eq_bell`, the multinomial formula
  `MvPolynomial.partialBell_eq_sum_partition`, the number of maps with given fibre sizes
  `card_fibreSizes_eq_descFactorial_mul_bell`, the recurrence `MvPolynomial.partialBell_succ_succ`,
  the powers `PowerSeries.factorial_mul_coeff_pow` and the binomial convolution
  `MvPolynomial.eval_completeBell_add`;
* Layer 5: the Faà di Bruno formula `PowerSeries.factorial_mul_coeff_subst`, the Bell matrix of a
  composite `PowerSeries.eval_partialBell_subst` and the moment–cumulant equivalence
  `egf_eq_subst_exp_iff`;
* Layer 6: the fundamental theorem `sum_expRiordanArray_mul`, the product
  `sum_expRiordanArray_mul_expRiordanArray`, and the arrays `expRiordanArray_exp_X`,
  `expRiordanArray_one_exp_sub_one`, `expRiordanArray_one_logOf_mk_one` and
  `expRiordanArray_one_eq_eval_partialBell`.
The other statements with `sorry` are API of the definitions that is not one step from them:
`riordanArray_self`, `RiordanGroup.constantCoeff_aSeries`,
`MvPolynomial.sum_finpartition_prod_X_eq_partialBell`, `MvPolynomial.vars_partialBell` and
`RiordanGroup.toExpMatrix_injective`. These 30 statements are the targets of this file. The proof
of `egf_eq_subst_exp_iff` reduces it to the coefficients of `logOf (egf μ)` by Tau Ceti's
`PowerSeries.subst_exp_logOf` and `PowerSeries.logOf_subst_exp`; that remaining step carries the
`sorry`.

The lemmas the README calls proved API are proved here, each by `rfl`, a structure field or a few
lines from the definitions, and do not depend on `sorry`; they are sanity statements of the
definitions they accompany, not targets:
`riordanArray_eq_zero_of_lt` and `riordanArray_zero_right` (1.1); the components, product law,
identity, `h_inv` and `d_inv_mul_subst` of `RiordanGroup` (2.1); `RiordanGroup.toMatrix_one` (2.2);
the membership and component lemmas of the Appell and Lagrange subgroups,
`RiordanGroup.toMatrix_inl`, `RiordanGroup.lagrangeHom_injective` and
`RiordanGroup.range_lagrangeHom` (2.3); `MvPolynomial.partialBell_zero_zero`,
`MvPolynomial.partialBell_succ_zero`, `MvPolynomial.partialBell_eq_zero_of_lt`,
`MvPolynomial.partialBell_one_right`, `MvPolynomial.partialBell_self` and
`MvPolynomial.map_partialBell` (4.1); `MvPolynomial.isHomogeneous_partialBell`,
`MvPolynomial.isWeightedHomogeneous_partialBell` and `MvPolynomial.eval_partialBell_mul_pow` (4.3);
`MvPolynomial.eval_completeBell` (4.5); `factorial_mul_expRiordanArray` and
`factorial_smul_egf_expRiordanArray` (6.1); `RiordanGroup.toExpMatrix_one` (6.3).
Four statements are proved corollaries: `RiordanGroup.toMatrix_mul` and
`RiordanGroup.submatrix_toMatrix_mul` (2.2) have complete proofs from the product theorem
`sum_riordanArray_mul_riordanArray`, `RiordanGroup.eq_aSeries_of_h_eq` (3.1) from
`RiordanGroup.h_eq_X_mul_subst_aSeries` and Tau Ceti's
`PowerSeries.subst_eq_iff_eq_subst_substInvOfIsUnit`, and `RiordanGroup.toExpMatrix_mul` (6.3)
from `sum_expRiordanArray_mul_expRiordanArray`; they depend on `sorry` only through those
targets.

The README's other targets are stated there in prose, each because it is one step from a
Lean-named statement or from a supplier:
* 2.3: the normality of the Appell subgroup and its isomorphism with the units, and the
  factorization `(d, h) = (d, t)(1, h)`, from Mathlib's semidirect product API; the Bell subgroup,
  from the product law;
* 4.4: the column generating functions over a `ℚ`-algebra, from
  ExponentialFormulaAndLabelledStructures 1.1;
* 4.5: the exponential generating function of the complete Bell polynomials, from the same
  section with `eval_completeBell`, and their recurrence, the sum of `partialBell_succ_succ`
  (ExponentialFormulaAndLabelledStructures 1.2 is its multiplied form);
* 5.2: the inverse of a Bell matrix, from `eval_partialBell_subst` with the compositional inverse;
* 5.3: the forward formula `μ = Y(κ)`, which is ExponentialFormulaAndLabelledStructures 1.1; the
  Möbius form, from MobiusFunctionsOfLattices 4.1; and the additivity of cumulants, from
  `egf_eq_subst_exp_iff`;
* 5.4: the special values at `1`, at the factorials, at `(m - 1)!`, at `m` and at `mᵐ⁻¹`, each
  from a supplier's generating function with `factorial_mul_coeff_pow`;
* 6.2: the row generating functions, from `sum_expRiordanArray_mul` with `a k = yᵏ`;
* 6.3: the truncations of exponential matrices and the exponential `A`-sequence recurrence, by
  the factorial conjugation `factorial_mul_expRiordanArray`;
* 6.4: the signed Stirling array and the Lah array, from `factorial_smul_egf_expRiordanArray` and
  the column generating functions of StirlingLahAndBellNumbers 4.2 and 6.4.
Each layer ends with a `#check` of the supplier declarations that the README names in that layer
and that no statement of the file uses.

Conventions. Formal power series are Mathlib's `PowerSeries`, with `A.subst h` the substitution
`A(h)`, used only for `h` with constant coefficient `0`. Infinite matrices are functions
`Matrix ℕ ℕ R`, multiplied, when the left factor is lower triangular, by the finite sums
`∑ j ∈ range (n + 1)`. Riordan arrays, powers, Faà di Bruno and Bell matrices live over a
commutative ring `R`; exponential Riordan arrays, egf identities and cumulants over a commutative
`ℚ`-algebra `A`; Bell polynomials over a commutative semiring, in the variables `X m = xₘ` of
`MvPolynomial ℕ R` (the variable `X 0` does not occur). The exponential generating function `egf`
and the block-product sum `blockProductSum` are verbatim local copies of
ExponentialFormulaAndLabelledStructures 1.1. The definitions carry no `sorry`. In Tau Ceti the
definitions and theorems live in the namespace `TauCeti`; here they live in
`TauCetiRoadmap.BellPolynomialsAndRiordanArrays`.
-/

noncomputable section

open PowerSeries Finset TauCeti

namespace TauCetiRoadmap.BellPolynomialsAndRiordanArrays

/-! ## Local copies of definitions owned by other roadmaps -/

section ExponentialFormulaAndLabelledStructures

/-- Local copy of the exponential generating function of ExponentialFormulaAndLabelledStructures
1.1 (verbatim): `∑ aₙ Xⁿ / n!` for a sequence `a` with values in a `ℚ`-algebra. -/
noncomputable def egf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => algebraMap ℚ R (1 / (n.factorial : ℚ)) * a n

/-- Local copy of the block-product sum of ExponentialFormulaAndLabelledStructures 1.1
(verbatim): the sum, over all set partitions `P` of `Fin n`, of the product over the blocks `B` of
`P` of `c (#B)`. For `n = 0` the only partition is the empty one and the value is `1`. -/
def blockProductSum {R : Type*} [CommSemiring R] (c : ℕ → R) (n : ℕ) : R :=
  ∑ P : Finpartition (univ : Finset (Fin n)), ∏ B ∈ P.parts, c B.card

end ExponentialFormulaAndLabelledStructures

/-! ## Layer 1: Riordan arrays -/

section RiordanArray

variable {R : Type*} [CommRing R]

/-- 1.1: the Riordan array `(d, h)`, the infinite matrix with entries `[tⁿ] d hᵏ` (Shapiro et
al., Definition 3.1, p. 47). It is lower triangular when `h(0) = 0`. -/
def riordanArray (d h : R⟦X⟧) : Matrix ℕ ℕ R :=
  fun n k ↦ coeff n (d * h ^ k)

/-- 1.1: a Riordan array with `h(0) = 0` is lower triangular. -/
theorem riordanArray_eq_zero_of_lt (d : R⟦X⟧) {h : R⟦X⟧} (hh : constantCoeff h = 0)
    {n k : ℕ} (hnk : n < k) : riordanArray d h n k = 0 := by
  obtain ⟨g, rfl⟩ : X ∣ h := X_dvd_iff.mpr hh
  rw [riordanArray, mul_pow, mul_left_comm, coeff_X_pow_mul']
  split_ifs <;> first | omega | rfl

/-- 1.1: column `0` of `(d, h)` is the coefficient sequence of `d`. -/
theorem riordanArray_zero_right (d h : R⟦X⟧) (n : ℕ) : riordanArray d h n 0 = coeff n d := by
  simp [riordanArray]

/-- 1.1: the diagonal of `(d, h)` with `h(0) = 0` is `d(0) h'(0)ⁿ`. -/
theorem riordanArray_self (d : R⟦X⟧) {h : R⟦X⟧} (hh : constantCoeff h = 0) (n : ℕ) :
    riordanArray d h n n = constantCoeff d * coeff 1 h ^ n := by
  sorry

/-- 1.2: **the fundamental theorem of Riordan arrays** (Shapiro et al., Theorem 3.1, p. 50): if
`h(0) = 0`, then `∑ₖ d_{n,k} aₖ = [tⁿ] d A(h)` for every `A = ∑ aₖ tᵏ`. -/
theorem sum_riordanArray_mul_coeff (d A : R⟦X⟧) {h : R⟦X⟧} (hh : constantCoeff h = 0) (n : ℕ) :
    ∑ k ∈ range (n + 1), riordanArray d h n k * coeff k A = coeff n (d * A.subst h) := by
  sorry

/-- 1.2: **the product of Riordan arrays** (Shapiro et al., (3.1.2), p. 51): if `h(0) = 0`, the
matrix product of `(d, h)` and `(e, g)` is `(d · e(h), g(h))`. -/
theorem sum_riordanArray_mul_riordanArray (d e g : R⟦X⟧) {h : R⟦X⟧} (hh : constantCoeff h = 0)
    (n k : ℕ) :
    ∑ j ∈ range (n + 1), riordanArray d h n j * riordanArray e g j k =
      riordanArray (d * e.subst h) (g.subst h) n k := by
  sorry

/-- 1.3: **Pascal's triangle** (Shapiro et al., Example 3.2, p. 49): the Riordan array
`(1 / (1 - t), t / (1 - t))` has entries `(n choose k)`. -/
theorem riordanArray_mk_one_X_mul_mk_one (n k : ℕ) :
    riordanArray (PowerSeries.mk 1 : R⟦X⟧) (X * PowerSeries.mk 1) n k = (n.choose k : R) := by
  sorry

-- Supplier declarations that the README names in this layer and that no statement here uses.
#check @PowerSeries.coeff_mul
#check @PowerSeries.X_pow_dvd_iff
#check @PowerSeries.coeff_subst'
#check @PowerSeries.coeff_subst_finite'
#check @PowerSeries.subst_mul
#check @PowerSeries.subst_pow
#check @PowerSeries.HasSubst.of_constantCoeff_zero'
#check @PowerSeries.mk_one_pow_eq_mk_choose_add

end RiordanArray

/-! ## Layer 2: the Riordan group -/

section RiordanGroup

/-- 2.1: the action of the opposite of the group of formal coordinates on the units of `R⟦X⟧`
by substitution: `h` acts by `d ↦ d(h)`. -/
def riordanAction (R : Type*) [CommRing R] :
    (FormalCoordinate R)ᵐᵒᵖ →* MulAut R⟦X⟧ˣ where
  toFun h := Units.mapEquiv h.unop.substAlgEquiv.toMulEquiv
  map_one' := by
    ext u
    simp
  map_mul' h g := by
    ext u
    simp [FormalCoordinate.subst_subst]

/-- 2.1: the Riordan group over `R`, the semidirect product `R⟦X⟧ˣ ⋊ (FormalCoordinate R)ᵐᵒᵖ`
(Shapiro et al., §3.3, p. 63): pairs `(d, h)` with `d(0)` a unit, `h(0) = 0` and `h'(0)` a unit,
with the product `(d, h) (e, g) = (d · e(h), g(h))`. -/
abbrev RiordanGroup (R : Type*) [CommRing R] :=
  R⟦X⟧ˣ ⋊[riordanAction R] (FormalCoordinate R)ᵐᵒᵖ

namespace RiordanGroup

variable {R : Type*} [CommRing R]

/-- 2.1: the first component `d` of `(d, h)`. -/
def d (x : RiordanGroup R) : R⟦X⟧ :=
  x.left

/-- 2.1: the second component `h` of `(d, h)`. -/
def h (x : RiordanGroup R) : R⟦X⟧ :=
  x.right.unop.toPowerSeries

/-- 2.1: the element `(d, h)` of the Riordan group, for `d(0)` a unit, `h(0) = 0` and `h'(0)` a
unit. -/
def mk (d h : R⟦X⟧) (hd : IsUnit (constantCoeff d)) (hh₀ : constantCoeff h = 0)
    (hh₁ : IsUnit (coeff 1 h)) : RiordanGroup R :=
  ⟨(isUnit_iff_constantCoeff.mpr hd).unit, MulOpposite.op ⟨h, hh₀, hh₁⟩⟩

/-- 2.2: the matrix of `(d, h)`, the Riordan array `(d, h)`. -/
def toMatrix (x : RiordanGroup R) : Matrix ℕ ℕ R :=
  riordanArray x.d x.h

/-- 2.1: the components of `mk`. -/
theorem d_mk (d h : R⟦X⟧) (hd : IsUnit (constantCoeff d)) (hh₀ : constantCoeff h = 0)
    (hh₁ : IsUnit (coeff 1 h)) : (mk d h hd hh₀ hh₁).d = d := by
  rfl

/-- 2.1: the components of `mk`. -/
theorem h_mk (d h : R⟦X⟧) (hd : IsUnit (constantCoeff d)) (hh₀ : constantCoeff h = 0)
    (hh₁ : IsUnit (coeff 1 h)) : (mk d h hd hh₀ hh₁).h = h := by
  rfl

/-- 2.1: the conditions on the components. -/
theorem isUnit_constantCoeff_d (x : RiordanGroup R) : IsUnit (constantCoeff x.d) := by
  exact isUnit_iff_constantCoeff.mp x.left.isUnit

/-- 2.1: the conditions on the components. -/
theorem constantCoeff_h (x : RiordanGroup R) : constantCoeff x.h = 0 := by
  exact x.right.unop.constantCoeff_toPowerSeries

/-- 2.1: the conditions on the components. -/
theorem isUnit_coeff_one_h (x : RiordanGroup R) : IsUnit (coeff 1 x.h) := by
  exact x.right.unop.isUnit_coeff_one

/-- 2.1: an element is determined by its components. -/
theorem ext {x y : RiordanGroup R} (hd : x.d = y.d) (hh : x.h = y.h) : x = y := by
  rcases x with ⟨xl, xr⟩
  rcases y with ⟨yl, yr⟩
  simp only [d, h] at hd hh
  congr 1
  · exact Units.ext hd
  · exact MulOpposite.unop_injective (FormalCoordinate.ext hh)

/-- 2.1: **the product law** (Shapiro et al., (3.1.2), p. 51): `(d, h) (e, g) = (d · e(h), g(h))`,
first component. -/
theorem d_mul (x y : RiordanGroup R) : (x * y).d = x.d * y.d.subst x.h := by
  simp [d, h, riordanAction]

/-- 2.1: the product law, second component. -/
theorem h_mul (x y : RiordanGroup R) : (x * y).h = y.h.subst x.h := by
  rfl

/-- 2.1: the identity is `(1, t)`. -/
theorem d_one : (1 : RiordanGroup R).d = 1 := by
  rfl

/-- 2.1: the identity is `(1, t)`. -/
theorem h_one : (1 : RiordanGroup R).h = X := by
  rfl

/-- 2.1: **the inverse** (Shapiro et al., Theorem 3.8, p. 60):
`(d, h)⁻¹ = (1 / d(h̄), h̄)`, second component. -/
theorem h_inv (x : RiordanGroup R) :
    x⁻¹.h = x.h.substInvOfIsUnit x.isUnit_coeff_one_h := by
  rfl

/-- 2.1: the inverse, first component: `d' · d(h̄) = 1`. -/
theorem d_inv_mul_subst (x : RiordanGroup R) : x⁻¹.d * x.d.subst x⁻¹.h = 1 := by
  have := d_mul x⁻¹ x
  rw [inv_mul_cancel, d_one] at this
  exact this.symm

/-- 2.2: **the matrix of a product is the product of the matrices**. Proved corollary of
`sum_riordanArray_mul_riordanArray` (1.2). -/
theorem toMatrix_mul (x y : RiordanGroup R) (n k : ℕ) :
    (x * y).toMatrix n k = ∑ j ∈ range (n + 1), x.toMatrix n j * y.toMatrix j k := by
  simp only [toMatrix, d_mul, h_mul]
  exact (sum_riordanArray_mul_riordanArray _ _ _ x.constantCoeff_h n k).symm

/-- 2.2: the matrix of the identity is the identity matrix. -/
theorem toMatrix_one : (1 : RiordanGroup R).toMatrix = 1 := by
  ext n k
  simp only [toMatrix, riordanArray, d_one, h_one, one_mul, coeff_X_pow, Matrix.one_apply]

/-- 2.2: an element is determined by its matrix. -/
theorem toMatrix_injective : Function.Injective (toMatrix : RiordanGroup R → Matrix ℕ ℕ R) := by
  sorry

/-- 2.2: **truncation** (Shapiro et al., §3.3, pp. 63–64): the upper left `N × N` blocks multiply
as the elements of the group. Proved corollary of `sum_riordanArray_mul_riordanArray` (1.2), by
`toMatrix_mul` and lower triangularity. -/
theorem submatrix_toMatrix_mul (N : ℕ) (x y : RiordanGroup R) :
    (x * y).toMatrix.submatrix (Fin.val : Fin N → ℕ) (Fin.val : Fin N → ℕ) =
      x.toMatrix.submatrix (Fin.val : Fin N → ℕ) (Fin.val : Fin N → ℕ) *
        y.toMatrix.submatrix (Fin.val : Fin N → ℕ) (Fin.val : Fin N → ℕ) := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.submatrix_apply, toMatrix_mul]
  rw [Fin.sum_univ_eq_sum_range (fun l => x.toMatrix i l * y.toMatrix l j) N]
  refine Finset.sum_subset (fun l hl => ?_) fun l _ hl => ?_
  · have := i.isLt
    simp only [Finset.mem_range] at hl ⊢
    omega
  · rw [toMatrix, riordanArray_eq_zero_of_lt _ x.constantCoeff_h (by simpa using hl), zero_mul]

variable (R) in
/-- 2.3: the Appell subgroup, the elements `(d, t)`: the kernel of the projection to the second
factor. -/
def appellSubgroup : Subgroup (RiordanGroup R) :=
  SemidirectProduct.rightHom.ker

variable (R) in
/-- 2.3: the Lagrange subgroup, the elements `(1, h)`: the range of the second factor. -/
def lagrangeSubgroup : Subgroup (RiordanGroup R) :=
  SemidirectProduct.inr.range

variable (R) in
/-- 2.3: the homomorphism `h ↦ (1, h̄)` from the composition group of formal coordinates. -/
def lagrangeHom : FormalCoordinate R →* RiordanGroup R :=
  SemidirectProduct.inr.comp (MulEquiv.inv' (FormalCoordinate R)).toMonoidHom

/-- 2.3: **the Appell subgroup** (Shapiro et al., §3.2, p. 58) consists of the `(d, t)`. -/
theorem mem_appellSubgroup {x : RiordanGroup R} : x ∈ appellSubgroup R ↔ x.h = X := by
  rw [appellSubgroup, MonoidHom.mem_ker, SemidirectProduct.rightHom_eq_right]
  constructor
  · intro hx; simp [h, hx]
  · intro hx; exact MulOpposite.unop_injective (FormalCoordinate.ext hx)

/-- 2.3: **the Lagrange subgroup** (Shapiro et al., §3.2, p. 59) consists of the `(1, h)`. -/
theorem mem_lagrangeSubgroup {x : RiordanGroup R} : x ∈ lagrangeSubgroup R ↔ x.d = 1 := by
  constructor
  · rintro ⟨y, rfl⟩
    rfl
  · intro hx
    refine ⟨x.right, ?_⟩
    ext1
    · simp only [SemidirectProduct.left_inr]
      exact (Units.ext hx).symm
    · rfl

/-- 2.3: the Appell element of a unit `u` is `(u, t)`. -/
theorem d_inl (u : R⟦X⟧ˣ) : RiordanGroup.d (SemidirectProduct.inl u : RiordanGroup R) = u := by
  rfl

/-- 2.3: the Appell element of a unit `u` is `(u, t)`. -/
theorem h_inl (u : R⟦X⟧ˣ) : RiordanGroup.h (SemidirectProduct.inl u : RiordanGroup R) = X := by
  rfl

/-- 2.3: an Appell matrix is the Toeplitz matrix of `u` (Shapiro et al., p. 58). -/
theorem toMatrix_inl (u : R⟦X⟧ˣ) (n k : ℕ) :
    RiordanGroup.toMatrix (SemidirectProduct.inl u : RiordanGroup R) n k =
      if k ≤ n then coeff (n - k) (u : R⟦X⟧) else 0 := by
  simp only [toMatrix, riordanArray, d_inl, h_inl, coeff_mul_X_pow']

/-- 2.3: **the Lagrange isomorphism** (Shapiro et al., §3.2, p. 59): `h ↦ (1, h̄)`, first
component. -/
theorem d_lagrangeHom (φ : FormalCoordinate R) : (lagrangeHom R φ).d = 1 := by
  rfl

/-- 2.3: the Lagrange isomorphism, second component. -/
theorem h_lagrangeHom (φ : FormalCoordinate R) :
    (lagrangeHom R φ).h = φ.toPowerSeries.substInvOfIsUnit φ.isUnit_coeff_one := by
  rfl

/-- 2.3: the Lagrange isomorphism is injective. -/
theorem lagrangeHom_injective : Function.Injective (lagrangeHom R) := by
  exact SemidirectProduct.inr_injective.comp (MulEquiv.inv' _).injective

/-- 2.3: the Lagrange isomorphism has range the Lagrange subgroup. -/
theorem range_lagrangeHom : (lagrangeHom R).range = lagrangeSubgroup R := by
  rw [lagrangeHom, MonoidHom.range_comp]
  simp [lagrangeSubgroup, MonoidHom.range_eq_map]

end RiordanGroup

-- Supplier declarations that the README names in this layer and that no statement here uses.
#check @MonoidHom.normal_ker
#check @PowerSeries.subst_substInvOfIsUnit_left
#check @SemidirectProduct.inl_injective
#check @SemidirectProduct.inl_left_mul_inr_right
#check @SemidirectProduct.range_inl_eq_ker_rightHom
#check @TauCeti.FormalCoordinate.substAlgEquiv_mul
#check @TauCeti.FormalCoordinate.substAlgEquivHom
#check @TauCeti.FormalCoordinate.toPowerSeries_mul
#check @TauCeti.FormalCoordinate.toPowerSeries_inv

end RiordanGroup

/-! ## Layer 3: `A`- and `Z`-sequences -/

section Sequences

variable {R : Type*} [CommRing R]

/-- 3.1: **the `A`-sequence recurrence** (Shapiro et al., Theorem 4.1, p. 70): if `h = t A(h)`
(so that `h(0) = 0`), then `d_{n+1,k+1} = ∑ⱼ aⱼ d_{n,k+j}`. -/
theorem riordanArray_succ_succ (d A : R⟦X⟧) {h : R⟦X⟧} (hA : h = X * A.subst h) (n k : ℕ) :
    riordanArray d h (n + 1) (k + 1) =
      ∑ j ∈ range (n + 1), coeff j A * riordanArray d h n (k + j) := by
  sorry

namespace RiordanGroup

/-- 3.1: the generating function `A(t) = t / h̄(t)` of the `A`-sequence of `(d, h)`, defined as
`(h / t)(h̄)`. -/
def aSeries (x : RiordanGroup R) : R⟦X⟧ :=
  (PowerSeries.mk fun n ↦ coeff (n + 1) x.h).subst x⁻¹.h

/-- 3.1: **`h = t A(h)`** (Shapiro et al., (4.1.2), p. 71). -/
theorem h_eq_X_mul_subst_aSeries (x : RiordanGroup R) : x.h = X * x.aSeries.subst x.h := by
  sorry

/-- 3.1: **`A = t / h̄`** (Shapiro et al., Theorem 4.3, p. 72), in the form `A · h̄ = t`. -/
theorem aSeries_mul_h_inv (x : RiordanGroup R) : x.aSeries * x⁻¹.h = X := by
  sorry

/-- 3.1: `A(0) = h'(0)`. -/
theorem constantCoeff_aSeries (x : RiordanGroup R) : constantCoeff x.aSeries = coeff 1 x.h := by
  sorry

/-- 3.1: the `A`-sequence is determined by `h`. Proved corollary of
`h_eq_X_mul_subst_aSeries`. -/
theorem eq_aSeries_of_h_eq (x : RiordanGroup R) {A : R⟦X⟧} (hA : x.h = X * A.subst x.h) :
    A = x.aSeries := by
  have hG : A.subst x.h = x.aSeries.subst x.h :=
    X_mul_cancel (hA.symm.trans (h_eq_X_mul_subst_aSeries x))
  rw [(subst_eq_iff_eq_subst_substInvOfIsUnit x.constantCoeff_h x.isUnit_coeff_one_h).mp hG]
  exact ((subst_eq_iff_eq_subst_substInvOfIsUnit (f := x.aSeries) x.constantCoeff_h
    x.isUnit_coeff_one_h).mp rfl).symm

end RiordanGroup

/-- 3.2: **Rogers' theorem** (Shapiro et al., Theorem 4.1, p. 70): a lower triangular matrix with
unit diagonal is the matrix of an element of the Riordan group if and only if it has an
`A`-sequence. -/
theorem exists_toMatrix_eq_iff_exists_aSequence (M : Matrix ℕ ℕ R)
    (hM : ∀ n k, n < k → M n k = 0) (hdiag : ∀ n, IsUnit (M n n)) :
    (∃ x : RiordanGroup R, x.toMatrix = M) ↔
      ∃ a : ℕ → R, ∀ n k, M (n + 1) (k + 1) = ∑ j ∈ range (n + 1), a j * M n (k + j) := by
  sorry

/-- 3.3: **the `Z`-sequence** (Shapiro et al., Theorem 4.4, p. 74): a matrix with unit diagonal
has exactly one sequence `z` with `M_{n+1,0} = ∑ⱼ zⱼ M_{n,j}`. -/
theorem existsUnique_zSequence (M : Matrix ℕ ℕ R) (hdiag : ∀ n, IsUnit (M n n)) :
    ∃! z : ℕ → R, ∀ n, M (n + 1) 0 = ∑ j ∈ range (n + 1), z j * M n j := by
  sorry

/-- 3.3: **`d = d(0) / (1 - t Z(h))`** (Shapiro et al., Theorem 4.5, p. 75), in the form
`d (1 - t Z(h)) = d(0)`. -/
theorem RiordanGroup.d_mul_one_sub_X_mul_subst (x : RiordanGroup R) (z : ℕ → R)
    (hz : ∀ n, x.toMatrix (n + 1) 0 = ∑ j ∈ range (n + 1), z j * x.toMatrix n j) :
    x.d * (1 - X * (PowerSeries.mk z).subst x.h) = C (constantCoeff x.d) := by
  sorry

-- Supplier declarations that the README names in this layer and that no statement here uses.
#check @PowerSeries.subst_comp_subst_apply
#check @PowerSeries.subst_substInvOfIsUnit_right
#check @PowerSeries.coeff_one_substInvOfIsUnit

end Sequences

/-! ## Layer 4: partial and complete Bell polynomials -/

namespace MvPolynomial

open _root_.MvPolynomial

section Bell

variable (R : Type*) [CommSemiring R]

/-- 4.1: the partial Bell polynomial `B_{n,k}(x₁, x₂, …)`, the sum over the partitions of
`Fin n` into `k` blocks of the product of `x_{#B}` over the blocks (Pitman, (1.7), p. 16). -/
def partialBell (n k : ℕ) : MvPolynomial ℕ R :=
  ∑ P ∈ (univ : Finset (Finpartition (univ : Finset (Fin n)))).filter (fun P ↦ P.parts.card = k),
    ∏ B ∈ P.parts, X B.card

/-- 4.5: the complete Bell polynomial `Yₙ = ∑ₖ B_{n,k}` (Comtet, [3c], p. 134). -/
def completeBell (n : ℕ) : MvPolynomial ℕ R :=
  ∑ k ∈ range (n + 1), partialBell R n k

/-- 4.1: **relabelling**: for every finite set `s`, the sum over the partitions of `s` into `k`
blocks of `∏ x_{#B}` is `B_{#s,k}`. -/
theorem sum_finpartition_prod_X_eq_partialBell {α : Type*} [DecidableEq α] (s : Finset α)
    (k : ℕ) :
    ∑ P ∈ (univ : Finset (Finpartition s)).filter (fun P ↦ P.parts.card = k),
        ∏ B ∈ P.parts, (X B.card : MvPolynomial ℕ R) = partialBell R s.card k := by
  sorry

/-- 4.1: `B_{0,0} = 1`. Proved API. -/
theorem partialBell_zero_zero : partialBell R 0 0 = 1 := by
  have h : ∀ P : Finpartition (univ : Finset (Fin 0)), P.parts = ∅ := fun P =>
    Finpartition.parts_eq_empty_iff.mpr (by simp)
  rw [partialBell, Finset.sum_eq_single (⊥ : Finpartition (univ : Finset (Fin 0)))]
  · simp [h]
  · exact fun P _ hP => absurd (Finpartition.ext (by rw [h, h])) hP
  · simp [h]

/-- 4.1: `B_{n+1,0} = 0`. Proved API. -/
theorem partialBell_succ_zero (n : ℕ) : partialBell R (n + 1) 0 = 0 := by
  refine Finset.sum_eq_zero fun P hP => ?_
  have h2 := (Finset.mem_filter.mp hP).2
  rw [Finset.card_eq_zero, Finpartition.parts_eq_empty_iff] at h2
  exact absurd h2 Finset.univ_nonempty.ne_empty

/-- 4.1: `B_{n,k} = 0` for `n < k`. Proved API. -/
theorem partialBell_eq_zero_of_lt {n k : ℕ} (h : n < k) : partialBell R n k = 0 := by
  refine Finset.sum_eq_zero fun P hP => ?_
  have h1 := P.card_parts_le_card
  have h2 := (Finset.mem_filter.mp hP).2
  simp at h1
  omega

/-- 4.1: `B_{n,1} = xₙ` for `n ≥ 1` (Comtet, p. 135). Proved API. -/
theorem partialBell_one_right {n : ℕ} (hn : 1 ≤ n) : partialBell R n 1 = X n := by
  have hne : (univ : Finset (Fin n)) ≠ ⊥ :=
    (Finset.univ_nonempty_iff.mpr (Fin.pos_iff_nonempty.mp hn)).ne_empty
  have key : ∀ P : Finpartition (univ : Finset (Fin n)), P.parts.card = 1 → P.parts = {univ} := by
    intro P hP
    obtain ⟨a, ha⟩ := Finset.card_eq_one.mp hP
    have := P.sup_parts
    rw [ha, Finset.sup_singleton, id] at this
    rw [ha, this]
  rw [partialBell, Finset.sum_eq_single (Finpartition.indiscrete hne)]
  · simp [Finpartition.indiscrete]
  · intro P hP hne'
    exact absurd (Finpartition.ext (key P (Finset.mem_filter.mp hP).2)) hne'
  · intro h
    exact absurd (Finset.mem_filter.mpr ⟨Finset.mem_univ _, by simp [Finpartition.indiscrete]⟩) h

/-- 4.1: `B_{n,n} = x₁ⁿ` (Comtet, p. 135). Proved API. -/
theorem partialBell_self (n : ℕ) : partialBell R n n = X 1 ^ n := by
  have key : ∀ P : Finpartition (univ : Finset (Fin n)), P.parts.card = n →
      ∀ B ∈ P.parts, B.card = 1 := by
    intro P hP
    have hpos : ∀ B ∈ P.parts, 1 ≤ B.card := fun B hB =>
      Finset.card_pos.mpr (P.nonempty_of_mem_parts hB)
    have h1 : ∑ B ∈ P.parts, 1 = ∑ B ∈ P.parts, B.card := by
      rw [P.sum_card_parts]
      simp [hP]
    exact fun B hB => ((Finset.sum_eq_sum_iff_of_le hpos).mp h1 B hB).symm
  have hbot : (⊥ : Finpartition (univ : Finset (Fin n))).parts.card = n := by
    simp
  rw [partialBell, Finset.sum_eq_single (⊥ : Finpartition (univ : Finset (Fin n)))]
  · rw [Finset.prod_congr rfl fun B hB => by rw [key ⊥ hbot B hB], Finset.prod_const, hbot]
  · intro P hP hne
    refine absurd (le_antisymm ?_ bot_le) hne
    intro B hB
    obtain ⟨a, rfl⟩ := Finset.card_eq_one.mp (key P (Finset.mem_filter.mp hP).2 B hB)
    exact ⟨{a}, Finpartition.mem_bot_iff.mpr ⟨a, mem_univ a, rfl⟩, le_rfl⟩
  · exact fun h => (h (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hbot⟩)).elim

/-- 4.1: `B_{n,k}` involves only `x₁, …, x_{n-k+1}`. -/
theorem vars_partialBell (n k : ℕ) : (partialBell R n k).vars ⊆ Icc 1 (n + 1 - k) := by
  sorry

/-- 4.1: the Bell polynomials commute with changes of coefficients. Proved API. -/
theorem map_partialBell {S : Type*} [CommSemiring S] (f : R →+* S) (n k : ℕ) :
    map f (partialBell R n k) = partialBell S n k := by
  simp [partialBell]

end Bell

end MvPolynomial

/-- 4.2: **partitions with prescribed block sizes** (the counting interpretation of Mathlib's
`Multiset.bell`): if `0 ∉ m` and `m.sum = #s`, the partitions of `s` whose multiset of block
sizes is `m` number `m.bell`. -/
theorem Finpartition.card_filter_map_card_parts_eq_bell {α : Type*} [DecidableEq α]
    (s : Finset α) (m : Multiset ℕ) (hm : m.sum = s.card) (h0 : 0 ∉ m) :
    ((univ : Finset (Finpartition s)).filter (fun P ↦ P.parts.val.map Finset.card = m)).card =
      m.bell := by
  sorry

/-- 4.2: **maps with given fibre sizes**: if `0 ∉ μ` and `μ.sum = #N`, the maps `N → X` whose
multiset of nonempty fibre sizes is `μ` number `#X (#X - 1) ⋯ (#X - k + 1) · μ.bell`, `k` the number
of elements of `μ`. The fibre sizes are written out as in StirlingLahAndBellNumbers 3.5. -/
theorem card_fibreSizes_eq_descFactorial_mul_bell (N X : Type*) [Fintype N] [Fintype X]
    [DecidableEq X] (μ : Multiset ℕ) (hμ : μ.sum = Fintype.card N) (h0 : 0 ∉ μ) :
    Nat.card {f : N → X //
        ((univ : Finset X).val.map fun b ↦ #{a | f a = b}).filter (· ≠ 0) = μ} =
      (Fintype.card X).descFactorial (Multiset.card μ) * μ.bell := by
  sorry

namespace MvPolynomial

open _root_.MvPolynomial

section Bell

variable (R : Type*) [CommSemiring R]

/-- 4.2: **the multinomial formula** (Comtet, Theorem 3.3A, [3d]–[3e], p. 134; Charalambides,
Definition 11.2, (11.2), p. 412): `B_{n,k}` is the sum over the partitions `p` of `n` into `k`
parts of `bell p · ∏_{i ∈ p} xᵢ`. -/
theorem partialBell_eq_sum_partition (n k : ℕ) :
    partialBell R n k =
      ∑ p ∈ (univ : Finset n.Partition).filter (fun p ↦ p.parts.card = k),
        MvPolynomial.C (p.parts.bell : R) * (p.parts.map MvPolynomial.X).prod := by
  sorry

/-- 4.3: **homogeneity** (Comtet, Theorem 3.3A, p. 134): `B_{n,k}` is homogeneous of degree
`k`. Proved API. -/
theorem isHomogeneous_partialBell (n k : ℕ) : (partialBell R n k).IsHomogeneous k := by
  refine IsHomogeneous.sum _ _ _ fun P hP => ?_
  have := IsHomogeneous.prod P.parts (fun B => (X B.card : MvPolynomial ℕ R)) (fun _ => 1)
    (fun B _ => isHomogeneous_X R _)
  simpa [(Finset.mem_filter.mp hP).2] using this

/-- 4.3: **weight** (Comtet, Theorem 3.3A, p. 134): `B_{n,k}` is weighted homogeneous of weight
`n` when `xᵢ` has weight `i`. Proved API. -/
theorem isWeightedHomogeneous_partialBell (n k : ℕ) :
    (partialBell R n k).IsWeightedHomogeneous (fun i : ℕ ↦ i) n := by
  refine IsWeightedHomogeneous.sum _ _ _ fun P hP => ?_
  have := IsWeightedHomogeneous.prod P.parts (fun B => (X B.card : MvPolynomial ℕ R))
    (fun B => B.card) (w := fun i : ℕ => i) (fun B _ => isWeightedHomogeneous_X R _ _)
  simpa [P.sum_card_parts] using this

/-- 4.3: **scaling** (Comtet, p. 135):
`B_{n,k}(a b x₁, a b² x₂, …) = aᵏ bⁿ B_{n,k}(x₁, x₂, …)`. Proved API. -/
theorem eval_partialBell_mul_pow (a b : R) (x : ℕ → R) (n k : ℕ) :
    eval (fun i ↦ a * b ^ i * x i) (partialBell R n k) =
      a ^ k * b ^ n * eval x (partialBell R n k) := by
  simp only [partialBell, map_sum, map_prod, eval_X, Finset.mul_sum]
  refine Finset.sum_congr rfl fun P hP => ?_
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_const,
    Finset.prod_pow_eq_pow_sum, P.sum_card_parts, (Finset.mem_filter.mp hP).2]
  simp

/-- 4.4: **the recurrence** (Charalambides, Theorem 11.2(b), (11.11), pp. 414–415), by removing the
block of the last element: `B_{n+1,k+1} = ∑ᵣ (n choose r) x_{r+1} B_{n-r,k}`. -/
theorem partialBell_succ_succ (n k : ℕ) :
    partialBell R (n + 1) (k + 1) =
      ∑ r ∈ range (n + 1), MvPolynomial.C (n.choose r : R) * MvPolynomial.X (r + 1) *
        partialBell R (n - r) k := by
  sorry

/-- 4.5: the complete Bell polynomial evaluated at `c` is the block-product sum of
ExponentialFormulaAndLabelledStructures 1.1. Proved API. -/
theorem eval_completeBell (c : ℕ → R) (n : ℕ) :
    eval c (completeBell R n) = blockProductSum c n := by
  simp only [completeBell, partialBell, blockProductSum, map_sum, map_prod, eval_X]
  rw [← Finset.sum_fiberwise_of_maps_to
    (g := fun P : Finpartition (univ : Finset (Fin n)) => P.parts.card) (t := range (n + 1))]
  intro P _
  simpa [Nat.lt_succ_iff] using P.card_parts_le_card

/-- 4.5: **the binomial convolution**: `Yₙ(x + y) = ∑ₖ (n choose k) Yₖ(x) Y_{n-k}(y)`. -/
theorem eval_completeBell_add (x y : ℕ → R) (n : ℕ) :
    eval (x + y) (completeBell R n) =
      ∑ k ∈ range (n + 1), (n.choose k : R) * eval x (completeBell R k) *
        eval y (completeBell R (n - k)) := by
  sorry

end Bell

end MvPolynomial

section Powers

open _root_.MvPolynomial

variable {R : Type*} [CommRing R]

/-- 4.4: **powers** (Comtet, [3a'], p. 133; Pitman, (1.10), p. 17), over every commutative ring:
if `g(0) = 0`, then `n! [tⁿ] gᵏ = k! B_{n,k}(g₁, g₂, …)` with `gₘ = m! [tᵐ] g`. -/
theorem PowerSeries.factorial_mul_coeff_pow {g : R⟦X⟧} (hg : constantCoeff g = 0) (n k : ℕ) :
    (n.factorial : R) * coeff n (g ^ k) =
      (k.factorial : R) *
        eval (fun m ↦ (m.factorial : R) * coeff m g) (MvPolynomial.partialBell R n k) := by
  sorry

end Powers

-- Supplier declarations that the README names in this layer and that no statement here uses.
#check @Multiset.bell_eq
#check @MvPolynomial.map_injective
#check @Nat.bell

/-! ## Layer 5: Faà di Bruno, Bell matrices and cumulants -/

section FaaDiBruno

open _root_.MvPolynomial

section CommRing

variable {R : Type*} [CommRing R]

/-- 5.1: **the Faà di Bruno formula** (Comtet, Theorem 3.4A, [4c], p. 137; Charalambides,
Theorem 11.4, (11.18), p. 420), over every commutative ring: with `fₖ = k! [tᵏ] f` and
`gₘ = m! [tᵐ] g`, if `g(0) = 0`, then `hₙ = ∑ₖ fₖ B_{n,k}(g₁, g₂, …)` for `h = f(g)`. -/
theorem PowerSeries.factorial_mul_coeff_subst (f : R⟦X⟧) {g : R⟦X⟧} (hg : constantCoeff g = 0)
    (n : ℕ) :
    (n.factorial : R) * coeff n (f.subst g) =
      ∑ k ∈ range (n + 1), (k.factorial : R) * coeff k f *
        eval (fun m ↦ (m.factorial : R) * coeff m g) (MvPolynomial.partialBell R n k) := by
  sorry

/-- 5.2: **the Bell matrix of a composite** (Comtet, Theorem 3.7A, [7e], p. 145; Pitman,
Exercise 1.2.4, p. 19), over every commutative ring: if `g(0) = 0`, then
`B_{n,k}(h₁, h₂, …) = ∑ⱼ B_{n,j}(g₁, g₂, …) B_{j,k}(f₁, f₂, …)` for `h = f(g)`. -/
theorem PowerSeries.eval_partialBell_subst (f : R⟦X⟧) {g : R⟦X⟧} (hg : constantCoeff g = 0)
    (n k : ℕ) :
    eval (fun m ↦ (m.factorial : R) * coeff m (f.subst g)) (MvPolynomial.partialBell R n k) =
      ∑ j ∈ range (n + 1),
        eval (fun m ↦ (m.factorial : R) * coeff m g) (MvPolynomial.partialBell R n j) *
          eval (fun m ↦ (m.factorial : R) * coeff m f) (MvPolynomial.partialBell R j k) := by
  sorry

end CommRing

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 5.3: **moments and cumulants** (Pitman, Exercise 1.3.1, (1.30), p. 21; Charalambides,
Example 11.4, p. 426): for `μ₀ = 1` and `κ₀ = 0`, the moment sequence `μ` has exponential
generating function `exp K` with `K = ∑ κₘ tᵐ / m!` if and only if
`κₙ = ∑ₖ (-1)^(k-1) (k-1)! B_{n,k}(μ₁, μ₂, …)` for every `n ≥ 1`. -/
theorem egf_eq_subst_exp_iff (μ κ : ℕ → A) (hμ : μ 0 = 1) (hκ : κ 0 = 0) :
    egf μ = (exp A).subst (egf κ) ↔
      ∀ n, 1 ≤ n → κ n = ∑ k ∈ Icc 1 n,
        (-1) ^ (k - 1) * ((k - 1).factorial : A) * eval μ (MvPolynomial.partialBell A n k) := by
  have hμ1 : constantCoeff (egf μ) = 1 := by simp [egf, ← coeff_zero_eq_constantCoeff_apply, hμ]
  have hκ0 : constantCoeff (egf κ) = 0 := by simp [egf, ← coeff_zero_eq_constantCoeff_apply, hκ]
  -- The coefficients of `logOf (egf μ)`: 5.1 with `f = log(1 + t)` and `g = egf μ - 1`.
  have key : egf κ = logOf (egf μ) ↔ ∀ n, 1 ≤ n → κ n = ∑ k ∈ Icc 1 n,
      (-1) ^ (k - 1) * ((k - 1).factorial : A) * eval μ (MvPolynomial.partialBell A n k) := by
    sorry
  rw [← key]
  constructor
  · intro h
    rw [h, logOf_subst_exp hκ0]
  · intro h
    rw [h, subst_exp_logOf hμ1]

-- Supplier declarations that the README names in this layer and that no statement here uses.
#check @PowerSeries.map_subst
#check @PowerSeries.log
#check @PowerSeries.coeff_log
#check @PowerSeries.exp_pow_eq_rescale_exp

end FaaDiBruno

/-! ## Layer 6: exponential Riordan arrays -/

section Exponential

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 6.1: the exponential Riordan array `[g, f]`, with entries `n! [tⁿ] g fᵏ / k!` (Shapiro et
al., (6.1.1), p. 124). -/
def expRiordanArray (g f : A⟦X⟧) : Matrix ℕ ℕ A :=
  fun n k ↦ algebraMap ℚ A ((n.factorial : ℚ) / k.factorial) * coeff n (g * f ^ k)

/-- 6.1: **conjugation by factorials** (Shapiro et al., Theorem 6.6, p. 134, and (6.1.5),
p. 128): `k! [g, f]_{n,k} = n! (g, f)_{n,k}`. -/
theorem factorial_mul_expRiordanArray (g f : A⟦X⟧) (n k : ℕ) :
    (k.factorial : A) * expRiordanArray g f n k = n.factorial * riordanArray g f n k := by
  simp only [expRiordanArray, riordanArray, ← mul_assoc]
  congr 1
  rw [← map_natCast (algebraMap ℚ A), ← map_mul, ← map_natCast (algebraMap ℚ A) n.factorial]
  congr 1
  field_simp

/-- 6.1: column `k` of `[g, f]` has exponential generating function `g fᵏ / k!`. -/
theorem factorial_smul_egf_expRiordanArray (g f : A⟦X⟧) (k : ℕ) :
    (k.factorial : ℚ) • egf (fun n ↦ expRiordanArray g f n k) = g * f ^ k := by
  ext n
  simp only [egf, expRiordanArray, coeff_smul, coeff_mk, ← mul_assoc, ← map_mul]
  rw [Algebra.smul_def, ← mul_assoc, ← map_mul]
  have hn : (n.factorial : ℚ) ≠ 0 := by positivity
  have hk : (k.factorial : ℚ) ≠ 0 := by positivity
  rw [show (k.factorial : ℚ) * (1 / n.factorial * (n.factorial / k.factorial)) = 1 by
    field_simp]
  simp

/-- 6.2: **the fundamental theorem for exponential Riordan arrays** (Shapiro et al., (6.1.2),
p. 125): if `f(0) = 0`, then `∑ₖ [g, f]_{n,k} aₖ = n! [tⁿ] g A(f)` with `A = egf a`. -/
theorem sum_expRiordanArray_mul (g : A⟦X⟧) {f : A⟦X⟧} (hf : constantCoeff f = 0) (a : ℕ → A)
    (n : ℕ) :
    ∑ k ∈ range (n + 1), expRiordanArray g f n k * a k =
      n.factorial * coeff n (g * (egf a).subst f) := by
  sorry

/-- 6.2: **the product of exponential Riordan arrays** (Shapiro et al., p. 125): if `f(0) = 0`,
`[g, f] [e, l] = [g · e(f), l(f)]`. -/
theorem sum_expRiordanArray_mul_expRiordanArray (g e l : A⟦X⟧) {f : A⟦X⟧}
    (hf : constantCoeff f = 0) (n k : ℕ) :
    ∑ j ∈ range (n + 1), expRiordanArray g f n j * expRiordanArray e l j k =
      expRiordanArray (g * e.subst f) (l.subst f) n k := by
  sorry

namespace RiordanGroup

/-- 6.3: the exponential matrix `[d, h]` of `(d, h)`. -/
def toExpMatrix (x : RiordanGroup A) : Matrix ℕ ℕ A :=
  expRiordanArray x.d x.h

/-- 6.3: **the exponential Riordan group** (Shapiro et al., p. 125): the exponential matrix of a
product is the product of the exponential matrices. Proved corollary of
`sum_expRiordanArray_mul_expRiordanArray` (6.2). -/
theorem toExpMatrix_mul (x y : RiordanGroup A) (n k : ℕ) :
    (x * y).toExpMatrix n k = ∑ j ∈ range (n + 1), x.toExpMatrix n j * y.toExpMatrix j k := by
  simp only [toExpMatrix, d_mul, h_mul]
  exact (sum_expRiordanArray_mul_expRiordanArray _ _ _ x.constantCoeff_h n k).symm

/-- 6.3: the exponential matrix of the identity is the identity matrix. -/
theorem toExpMatrix_one : (1 : RiordanGroup A).toExpMatrix = 1 := by
  ext n k
  simp only [toExpMatrix, expRiordanArray, d_one, h_one, one_mul, coeff_X_pow, Matrix.one_apply]
  split_ifs with h
  · subst h
    rw [div_self (by positivity), map_one, mul_one]
  · simp

/-- 6.3: an element is determined by its exponential matrix. -/
theorem toExpMatrix_injective :
    Function.Injective (toExpMatrix : RiordanGroup A → Matrix ℕ ℕ A) := by
  sorry

end RiordanGroup

/-- 6.4: **Pascal's triangle** (Shapiro et al., Example 6.1, p. 125): `[eᵗ, t]` has entries
`(n choose k)`. -/
theorem expRiordanArray_exp_X (n k : ℕ) :
    expRiordanArray (exp A) X n k = (n.choose k : A) := by
  sorry

/-- 6.4: **the Stirling array of the second kind** (Shapiro et al., p. 154): `[1, eᵗ - 1]` has
entries `S(n, k)`. -/
theorem expRiordanArray_one_exp_sub_one (n k : ℕ) :
    expRiordanArray 1 (exp A - 1) n k = (Nat.stirlingSecond n k : A) := by
  sorry

/-- 6.4: **the Stirling array of the first kind**: `[1, log(1/(1 - t))]` has entries `[n k]`, the
unsigned form of the array `[1, log(1 + t)]` of Shapiro et al., pp. 153–154. Here
`log(1/(1 - t))` is `logOf (mk 1)`. -/
theorem expRiordanArray_one_logOf_mk_one (n k : ℕ) :
    expRiordanArray 1 (logOf (PowerSeries.mk 1 : A⟦X⟧)) n k = (Nat.stirlingFirst n k : A) := by
  sorry

/-- 6.4: **the Bell matrix**: if `g(0) = 0`, then `[1, g]` has entries `B_{n,k}(g₁, g₂, …)` with
`gₘ = m! [tᵐ] g`. -/
theorem expRiordanArray_one_eq_eval_partialBell {g : A⟦X⟧} (hg : constantCoeff g = 0) (n k : ℕ) :
    expRiordanArray 1 g n k =
      MvPolynomial.eval (fun m ↦ (m.factorial : A) * coeff m g)
        (MvPolynomial.partialBell A n k) := by
  sorry

-- Supplier declarations that the README names in this layer and that no statement here uses.
#check @PowerSeries.coeff_exp

end Exponential

end TauCetiRoadmap.BellPolynomialsAndRiordanArrays
