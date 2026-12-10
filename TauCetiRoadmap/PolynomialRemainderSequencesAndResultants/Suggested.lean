import Mathlib
import TauCeti.Algebra.Polynomial.Sturm.CauchyIndex.Basic

/-!
# Polynomial remainder sequences and resultants: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the targets
of the README that carry a Lean name, each with every conclusion the README attaches to it,
together with the definitions their statements need. Eight statements are proved here, as API and
not as targets: `natDegree_xgcdRemainder_lt`, `IsXgcdLength.unique`, `squarefreeFactor_eq_one`,
the bridge to Mathlib's extended Euclidean algorithm `IsXgcdLength.xgcdAux_eq` with its
projections `IsXgcdLength.gcdA_eq` and `IsXgcdLength.gcdB_eq`, and two statements derived from
admitted targets: `dvd_pseudoRem` (from `C_leadingCoeff_pow_mul_eq`) and
`IsXgcdLength.xgcdRemainder_eq` (from `gcd_xgcdRemainder`).

The headline theorems are Newton's form `interpolate_Ico_eq_sum_C_coeff_mul_nodal`, the
pseudo-division identity `C_leadingCoeff_pow_mul_eq` with its uniqueness `eq_pseudoQuo_of_eq`,
the cofactor degrees `IsXgcdLength.degree_xgcdCofactorLeft` and
`IsXgcdLength.degree_xgcdCofactorRight`, the identification `IsXgcdLength.sturmSeq_eq` of
Mathlib's signed remainder sequence, the squarefree decomposition
`C_leadingCoeff_mul_prod_squarefreeFactor_pow` with its uniqueness
`squarefreeFactor_eq_of_C_mul_prod_pow_eq`, the correctness of Yun's algorithm
`yunFactor_eq_squarefreeFactor`, `mason_stothers`, `davenport`, `rank_bezout`,
`signature_bezout_eq_cauchyIndex`, `map_resultant_eq_zero_iff`,
`resultant_X_pow_sub_C_X_pow_sub_C` and Swan's formula `discr_X_pow_add_C_mul_X_pow_add_C`. The
other statements with `sorry` are the recurrences, invariants, degree statements and Euclidean
steps on which these rest.

The README's other targets are stated there in prose, each because it is one or two steps from a
Lean-named target or from a supplier lemma:
- the explicit formula for the Newton coefficients with Mathlib's nodal weights (Mathlib's
  `Lagrange.coeff_eq_sum` applied to the interpolant);
- the Newton coefficients of a polynomial of degree at most `k` (Mathlib's uniqueness of the
  interpolant);
- the agreement of the Newton coefficients with the real divided difference of
  SplinesAndMultiresolution 1.1 on distinct nodes (1.2 of that roadmap);
- pseudo-division by a monic divisor and, for a nonzero divisor, over a field (from
  `eq_pseudoQuo_of_eq`);
- the identities `f = ±(tᵢ₊₁ rᵢ − tᵢ rᵢ₊₁)`, `g = ∓(sᵢ₊₁ rᵢ − sᵢ rᵢ₊₁)` (from
  `xgcdCofactor_det` and the Bézout invariant);
- degree-bounded Bézout coefficients for the gcd (from the cofactor degrees at `ℓ`);
- the Euclidean-domain gcd of `g, f` as the last remainder (from `IsXgcdLength.xgcdAux_eq` and
  Mathlib's `EuclideanDomain.xgcdAux_fst`);
- the pseudo-remainder sequence over a domain (from `map_pseudoQuo_pseudoRem` and
  `IsXgcdLength.exists_pseudoRemSeq_eq` over the fraction field);
- the squarefree part as the radical (from `div_gcd_derivative_eq` and
  `prod_squarefreeFactor_eq_radical`);
- the gcd with the derivative over every field, where an irreducible factor of multiplicity `e`
  keeps the exponent `e` if `e = 0` in `F` or the factor is inseparable, and its consequences
  for the gcd formula and for Yun's algorithm when every irreducible factor is separable and no
  multiplicity is divisible by the characteristic, respectively every multiplicity is below it
  (the route of `gcd_derivative_eq_prod_squarefreeFactor_pow` and of `yun_invariants`);
- Davenport's inequality in characteristic `0` without coprimality (from `mason_stothers`
  applied after division by `gcd(f³, g²)`);
- Fermat's equation for polynomials with zero entries allowed (from Mathlib's `Polynomial.flt`
  and the cases with a zero entry), and the equality case of Davenport's inequality (a
  computation, kept as a Check);
- the Bézout determinant at formal degrees (from the determinant identity of
  HypergeometricMotives 3.8 and Mathlib's `Polynomial.resultant_add_mul_right`);
- the Tarski query and the number of real roots as signatures of Bézout matrices (from
  `signature_bezout_eq_cauchyIndex` with `Polynomial.cauchyIndex_derivative_mul_univ` or
  `Polynomial.cauchyIndex_derivative`);
- elimination and extension for two multivariate polynomials, one of them of positive degree in
  the eliminated variable (from Mathlib's
  `Polynomial.exists_mul_add_mul_eq_C_resultant` and `map_resultant_eq_zero_iff` through
  `MvPolynomial.finSuccEquiv`);
- the discriminant of `Xⁿ + aX + b` (the case `k = 1` of `discr_X_pow_add_C_mul_X_pow_add_C`).
The Neville–Aitken recurrence is not a target: it is Mathlib's
`Lagrange.interpolate_eq_add_interpolate_erase`. This file defines no divided difference: Layer 1
is stated for the coefficients of Mathlib's `Lagrange.interpolate`. The supplier declarations
named in the README are listed at the end by `#check`; those of Tau Ceti modules that no statement
of this file needs are named in the docstrings of the targets whose routes use them.

Conventions. Polynomials are Mathlib's `Polynomial`; degrees are `natDegree`, so that the zero
polynomial has degree `0` and every hypothesis that excludes it says so. `R` is a commutative
ring, `F` and `K` are fields. Division `/` and `%` in `F[X]` are Mathlib's Euclidean division,
and `gcd` is the normalized (monic) gcd of `F[X]`. The resultant `resultant f g m n` is Mathlib's,
at the formal degrees `m`, `n` (the actual degrees by default). Definitions carry no `sorry`.

The declarations live in the namespace `TauCetiRoadmap.PolynomialRemainderSequencesAndResultants`;
in Tau Ceti they belong to the namespace `TauCeti`. The Bézout matrix `bezout` is a verbatim local
copy of the definition of HypergeometricMotives 3.8.
-/

noncomputable section

open Polynomial

namespace TauCetiRoadmap.PolynomialRemainderSequencesAndResultants

/-! ## Local copies of definitions owned by other roadmaps -/

section HypergeometricMotives

variable {R : Type*} [CommRing R]

/-- Verbatim copy of HypergeometricMotives 3.8: the Bézout matrix of `f, g` at size `d`,
`b_{ij} = ∑_{k ≤ min(i,j)} (f_{i+j+1-k} g_k - f_k g_{i+j+1-k})`, the coefficients of
`(f(X) g(Y) - f(Y) g(X)) / (X - Y)`. -/
def bezout (f g : R[X]) (d : ℕ) : Matrix (Fin d) (Fin d) R :=
  Matrix.of fun i j =>
    ∑ k ∈ Finset.range (min (i : ℕ) j + 1),
      (f.coeff (i + j + 1 - k) * g.coeff k - f.coeff k * g.coeff (i + j + 1 - k))

end HypergeometricMotives

/-! ## Layer 1: Newton's form of the interpolating polynomial -/

namespace Lagrange

variable {F : Type*} [Field F]

/-- **1.1** The recurrence of the Newton coefficients: on distinct nodes `aᵢ, …, aᵢ₊ₖ₊₁`, the
coefficient of `Xᵏ⁺¹` of the interpolant is the coefficient of `Xᵏ` of the interpolant on
`aᵢ₊₁, …, aᵢ₊ₖ₊₁` minus that of the interpolant on `aᵢ, …, aᵢ₊ₖ`, divided by `aᵢ₊ₖ₊₁ - aᵢ`. -/
theorem coeff_interpolate_Ico_succ (a b : ℕ → F) (i k : ℕ)
    (ha : Set.InjOn a (Finset.Ico i (i + k + 2))) :
    (_root_.Lagrange.interpolate (Finset.Ico i (i + k + 2)) a b).coeff (k + 1) =
      ((_root_.Lagrange.interpolate (Finset.Ico (i + 1) (i + k + 2)) a b).coeff k -
        (_root_.Lagrange.interpolate (Finset.Ico i (i + k + 1)) a b).coeff k) /
          (a (i + k + 1) - a i) := sorry

/-- **1.1** Adding a node: on distinct nodes `aᵢ, …, aᵢ₊ₙ₊₁`, the interpolant on all of them
minus `c (X - aᵢ) ⋯ (X - aᵢ₊ₙ)`, with `c` its coefficient of `Xⁿ⁺¹`, is the interpolant on
`aᵢ, …, aᵢ₊ₙ`. -/
theorem interpolate_Ico_sub_C_coeff_mul_nodal (a b : ℕ → F) (i n : ℕ)
    (ha : Set.InjOn a (Finset.Ico i (i + n + 2))) :
    _root_.Lagrange.interpolate (Finset.Ico i (i + n + 2)) a b -
        C ((_root_.Lagrange.interpolate (Finset.Ico i (i + n + 2)) a b).coeff (n + 1)) *
          _root_.Lagrange.nodal (Finset.Ico i (i + n + 1)) a =
      _root_.Lagrange.interpolate (Finset.Ico i (i + n + 1)) a b := sorry

/-- **1.1** Newton's interpolation formula: on distinct nodes `aᵢ, …, aᵢ₊ₙ`, the interpolant is
`∑_{k ≤ n} cₖ (X - aᵢ) ⋯ (X - aᵢ₊ₖ₋₁)`, with `cₖ` the coefficient of `Xᵏ` of the interpolant on
`aᵢ, …, aᵢ₊ₖ`. -/
theorem interpolate_Ico_eq_sum_C_coeff_mul_nodal (a b : ℕ → F) (i n : ℕ)
    (ha : Set.InjOn a (Finset.Ico i (i + n + 1))) :
    _root_.Lagrange.interpolate (Finset.Ico i (i + n + 1)) a b =
      ∑ k ∈ Finset.range (n + 1),
        C ((_root_.Lagrange.interpolate (Finset.Ico i (i + k + 1)) a b).coeff k) *
          _root_.Lagrange.nodal (Finset.Ico i (i + k)) a := sorry

end Lagrange

/-! ## Layer 2: pseudo-division -/

namespace Polynomial

section PseudoDivision

variable {R : Type*} [CommRing R]

/-- **2.1** The pseudo-division loop: starting from `(0, f)`, step `k + 1` treats the index
`j = δ - (k + 1)`, where `δ = natDegree f + 1 - natDegree g`, and replaces `(q, r)` by
`(lc(g) q + c Xʲ, lc(g) r - c Xʲ g)` with `c` the coefficient of `X^(natDegree g + j)` in `r`. -/
def pseudoDivModAux (f g : R[X]) : ℕ → R[X] × R[X]
  | 0 => (0, f)
  | k + 1 =>
    let j := f.natDegree + 1 - g.natDegree - (k + 1)
    let qr := pseudoDivModAux f g k
    let c := qr.2.coeff (g.natDegree + j)
    (C g.leadingCoeff * qr.1 + C c * X ^ j, C g.leadingCoeff * qr.2 - C c * X ^ j * g)

/-- **2.1** The pseudo-quotient of `f` by `g`. -/
def pseudoQuo (f g : R[X]) : R[X] :=
  (pseudoDivModAux f g (f.natDegree + 1 - g.natDegree)).1

/-- **2.1** The pseudo-remainder of `f` by `g`. -/
def pseudoRem (f g : R[X]) : R[X] :=
  (pseudoDivModAux f g (f.natDegree + 1 - g.natDegree)).2

/-- **2.1** The pseudo-division identity `lc(g)^δ f = q g + r`, `δ = natDegree f + 1 - natDegree g`,
over every commutative ring. -/
theorem C_leadingCoeff_pow_mul_eq (f g : R[X]) :
    C g.leadingCoeff ^ (f.natDegree + 1 - g.natDegree) * f = pseudoQuo f g * g + pseudoRem f g :=
  sorry

/-- **2.1** For `g ≠ 0` the pseudo-remainder has degree less than `g`. -/
theorem degree_pseudoRem_lt (f : R[X]) {g : R[X]} (hg : g ≠ 0) :
    (pseudoRem f g).degree < g.degree := sorry

/-- **2.1** Uniqueness: if `lc(g)` is not a zero divisor and `lc(g)^δ f = q g + r` with
`deg r < deg g`, then `q` and `r` are the pseudo-quotient and the pseudo-remainder. -/
theorem eq_pseudoQuo_of_eq {f g q r : R[X]} (hb : g.leadingCoeff ∈ nonZeroDivisors R)
    (h : C g.leadingCoeff ^ (f.natDegree + 1 - g.natDegree) * f = q * g + r)
    (hr : r.degree < g.degree) :
    q = pseudoQuo f g ∧ r = pseudoRem f g := sorry

/-- **2.1** Every common divisor of `f` and `g` divides the pseudo-remainder, over every
commutative ring: proved API, derived from the admitted `C_leadingCoeff_pow_mul_eq`. -/
theorem dvd_pseudoRem {d f g : R[X]} (hf : d ∣ f) (hg : d ∣ g) : d ∣ pseudoRem f g :=
  (dvd_add_right (hg.mul_left _)).mp (C_leadingCoeff_pow_mul_eq f g ▸ hf.mul_left _)

/-- **2.2** Pseudo-division commutes with a ring homomorphism that preserves the degrees of `f`
and of `g`. -/
theorem map_pseudoQuo_pseudoRem {S : Type*} [CommRing S] (φ : R →+* S) {f g : R[X]}
    (hf : (f.map φ).natDegree = f.natDegree) (hg : (g.map φ).natDegree = g.natDegree) :
    (pseudoQuo f g).map φ = pseudoQuo (f.map φ) (g.map φ) ∧
      (pseudoRem f g).map φ = pseudoRem (f.map φ) (g.map φ) := sorry

end PseudoDivision

/-! ## Layer 3: the Euclidean algorithm and remainder sequences -/

section Euclid

variable {F : Type*} [Field F]

/-- **3.1** The remainders of the Euclidean algorithm: `r₀ = f`, `r₁ = g`,
`rᵢ₊₂ = rᵢ % rᵢ₊₁`. After the first zero remainder `r_{ℓ+1} = 0` the values are junk
(`r_{ℓ+2} = r_ℓ % 0 = r_ℓ`) and no theorem uses them. -/
def xgcdRemainder (f g : F[X]) : ℕ → F[X]
  | 0 => f
  | 1 => g
  | i + 2 => xgcdRemainder f g i % xgcdRemainder f g (i + 1)

/-- **3.1** The cofactors of `f`: `s₀ = 1`, `s₁ = 0`, `sᵢ₊₂ = sᵢ - qᵢ₊₁ sᵢ₊₁` with
`qᵢ₊₁ = rᵢ / rᵢ₊₁`. -/
def xgcdCofactorLeft (f g : F[X]) : ℕ → F[X]
  | 0 => 1
  | 1 => 0
  | i + 2 => xgcdCofactorLeft f g i -
      xgcdRemainder f g i / xgcdRemainder f g (i + 1) * xgcdCofactorLeft f g (i + 1)

/-- **3.1** The cofactors of `g`: `t₀ = 0`, `t₁ = 1`, `tᵢ₊₂ = tᵢ - qᵢ₊₁ tᵢ₊₁`. -/
def xgcdCofactorRight (f g : F[X]) : ℕ → F[X]
  | 0 => 0
  | 1 => 1
  | i + 2 => xgcdCofactorRight f g i -
      xgcdRemainder f g i / xgcdRemainder f g (i + 1) * xgcdCofactorRight f g (i + 1)

/-- **3.1** `ℓ` is the length of the remainder sequence: `r₀, …, r_ℓ` are nonzero and
`r_{ℓ+1} = 0`. -/
def IsXgcdLength (f g : F[X]) (ℓ : ℕ) : Prop :=
  (∀ i ≤ ℓ, xgcdRemainder f g i ≠ 0) ∧ xgcdRemainder f g (ℓ + 1) = 0

/-- **3.1** `sᵢ f + tᵢ g = rᵢ` for every `i`. -/
theorem xgcdCofactorLeft_mul_add_xgcdCofactorRight_mul (f g : F[X]) (i : ℕ) :
    xgcdCofactorLeft f g i * f + xgcdCofactorRight f g i * g = xgcdRemainder f g i := sorry

/-- **3.1** `sᵢ tᵢ₊₁ - tᵢ sᵢ₊₁ = (-1)ⁱ` for every `i`. -/
theorem xgcdCofactor_det (f g : F[X]) (i : ℕ) :
    xgcdCofactorLeft f g i * xgcdCofactorRight f g (i + 1) -
      xgcdCofactorRight f g i * xgcdCofactorLeft f g (i + 1) = (-1) ^ i := sorry

/-- **3.1** `gcd(rᵢ, rᵢ₊₁) = gcd(f, g)` for every `i`. -/
theorem gcd_xgcdRemainder [DecidableEq F] (f g : F[X]) (i : ℕ) :
    gcd (xgcdRemainder f g i) (xgcdRemainder f g (i + 1)) = gcd f g := sorry

/-- **3.1** `gcd(rᵢ, tᵢ) = gcd(f, tᵢ)` for every `i`. -/
theorem gcd_xgcdRemainder_xgcdCofactorRight [DecidableEq F] (f g : F[X]) (i : ℕ) :
    gcd (xgcdRemainder f g i) (xgcdCofactorRight f g i) = gcd f (xgcdCofactorRight f g i) :=
  sorry

/-- **3.2** For `i ≥ 1`, if `rᵢ` and `rᵢ₊₁` are nonzero then `deg rᵢ₊₁ < deg rᵢ`: proved API,
Mathlib's `Polynomial.degree_mod_lt` at one index. -/
theorem natDegree_xgcdRemainder_lt (f g : F[X]) {i : ℕ} (hi : 1 ≤ i)
    (h : xgcdRemainder f g i ≠ 0) (h' : xgcdRemainder f g (i + 1) ≠ 0) :
    (xgcdRemainder f g (i + 1)).natDegree < (xgcdRemainder f g i).natDegree := by
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  exact natDegree_lt_natDegree h' (degree_mod_lt _ h)

/-- **3.2** For `f ≠ 0` the remainder sequence has a length. -/
theorem exists_isXgcdLength {f : F[X]} (hf : f ≠ 0) (g : F[X]) : ∃ ℓ, IsXgcdLength f g ℓ :=
  sorry

/-- **3.2** The length is unique: proved API. -/
theorem IsXgcdLength.unique {f g : F[X]} {ℓ ℓ' : ℕ} (h : IsXgcdLength f g ℓ)
    (h' : IsXgcdLength f g ℓ') : ℓ = ℓ' := by
  rcases lt_trichotomy ℓ ℓ' with hlt | heq | hlt
  · exact absurd h.2 (h'.1 (ℓ + 1) hlt)
  · exact heq
  · exact absurd h'.2 (h.1 (ℓ' + 1) hlt)

/-- **3.2** `ℓ ≤ deg g + 1`. -/
theorem IsXgcdLength.le {f g : F[X]} {ℓ : ℕ} (h : IsXgcdLength f g ℓ) :
    ℓ ≤ g.natDegree + 1 := sorry

/-- **3.2** The last nonzero remainder is `lc(r_ℓ)` times the monic gcd: proved API, the case
`i = ℓ` of `gcd_xgcdRemainder`. -/
theorem IsXgcdLength.xgcdRemainder_eq [DecidableEq F] {f g : F[X]} {ℓ : ℕ}
    (h : IsXgcdLength f g ℓ) :
    xgcdRemainder f g ℓ = C (xgcdRemainder f g ℓ).leadingCoeff * gcd f g := by
  have h1 := gcd_xgcdRemainder f g ℓ
  rw [h.2, gcd_zero_right] at h1
  have h0 : (xgcdRemainder f g ℓ).leadingCoeff ≠ 0 :=
    leadingCoeff_ne_zero.mpr (h.1 ℓ le_rfl)
  rw [← h1, normalize_apply, coe_normUnit, CommGroupWithZero.coe_normUnit _ h0, mul_left_comm,
    ← C_mul, mul_inv_cancel₀ h0, C_1, mul_one]

/-- **3.2** Bridge to Mathlib's extended Euclidean algorithm: for the remainder sequence of
`f, g` of length `ℓ`, `EuclideanDomain.xgcdAux g 1 0 f 0 1 = (r_ℓ, t_ℓ, s_ℓ)`. -/
theorem IsXgcdLength.xgcdAux_eq [DecidableEq F] {f g : F[X]} {ℓ : ℕ} (h : IsXgcdLength f g ℓ) :
    EuclideanDomain.xgcdAux g 1 0 f 0 1 =
      (xgcdRemainder f g ℓ, xgcdCofactorRight f g ℓ, xgcdCofactorLeft f g ℓ) := by
  have key : ∀ k ≤ ℓ, EuclideanDomain.xgcdAux g 1 0 f 0 1 =
      EuclideanDomain.xgcdAux (xgcdRemainder f g (k + 1)) (xgcdCofactorRight f g (k + 1))
        (xgcdCofactorLeft f g (k + 1)) (xgcdRemainder f g k) (xgcdCofactorRight f g k)
        (xgcdCofactorLeft f g k) := by
    intro k
    induction k with
    | zero => intro _; rfl
    | succ k ih =>
      intro hk
      rw [ih (Nat.le_of_succ_le hk), EuclideanDomain.xgcdAux_rec (h.1 (k + 1) hk)]
      rfl
  rw [key ℓ le_rfl, h.2, EuclideanDomain.xgcd_zero_left]

/-- **3.2** Mathlib's Bézout coefficient `EuclideanDomain.gcdA g f` is the cofactor `t_ℓ`: proved
API, a projection of `IsXgcdLength.xgcdAux_eq`. -/
theorem IsXgcdLength.gcdA_eq [DecidableEq F] {f g : F[X]} {ℓ : ℕ} (h : IsXgcdLength f g ℓ) :
    EuclideanDomain.gcdA g f = xgcdCofactorRight f g ℓ := by
  rw [EuclideanDomain.gcdA, EuclideanDomain.xgcd, h.xgcdAux_eq]

/-- **3.2** Mathlib's Bézout coefficient `EuclideanDomain.gcdB g f` is the cofactor `s_ℓ`: proved
API, a projection of `IsXgcdLength.xgcdAux_eq`. -/
theorem IsXgcdLength.gcdB_eq [DecidableEq F] {f g : F[X]} {ℓ : ℕ} (h : IsXgcdLength f g ℓ) :
    EuclideanDomain.gcdB g f = xgcdCofactorLeft f g ℓ := by
  rw [EuclideanDomain.gcdB, EuclideanDomain.xgcd, h.xgcdAux_eq]

/-- **3.2** `deg sᵢ = deg g - deg rᵢ₋₁` for `2 ≤ i ≤ ℓ + 1`. -/
theorem IsXgcdLength.degree_xgcdCofactorLeft {f g : F[X]} {ℓ : ℕ} (h : IsXgcdLength f g ℓ)
    {i : ℕ} (hi : 2 ≤ i) (hiℓ : i ≤ ℓ + 1) :
    (xgcdCofactorLeft f g i).degree =
      ((g.natDegree - (xgcdRemainder f g (i - 1)).natDegree : ℕ) : WithBot ℕ) := sorry

/-- **3.2** If `deg g ≤ deg f`, then `deg tᵢ = deg f - deg rᵢ₋₁` for `1 ≤ i ≤ ℓ + 1`. -/
theorem IsXgcdLength.degree_xgcdCofactorRight {f g : F[X]} {ℓ : ℕ} (h : IsXgcdLength f g ℓ)
    (hfg : g.natDegree ≤ f.natDegree) {i : ℕ} (hi : 1 ≤ i) (hiℓ : i ≤ ℓ + 1) :
    (xgcdCofactorRight f g i).degree =
      ((f.natDegree - (xgcdRemainder f g (i - 1)).natDegree : ℕ) : WithBot ℕ) := sorry

/-- **3.2** If `deg g ≤ deg f`, the quotients `qᵢ = rᵢ₋₁ / rᵢ`, `1 ≤ i ≤ ℓ`, satisfy
`∑ (deg qᵢ + 1) = deg f - deg r_ℓ + ℓ ≤ deg f + deg g + 1`. -/
theorem IsXgcdLength.sum_natDegree_div_add_one {f g : F[X]} {ℓ : ℕ} (h : IsXgcdLength f g ℓ)
    (hfg : g.natDegree ≤ f.natDegree) :
    ∑ i ∈ Finset.Icc 1 ℓ,
        ((xgcdRemainder f g (i - 1) / xgcdRemainder f g i).natDegree + 1) =
        f.natDegree - (xgcdRemainder f g ℓ).natDegree + ℓ ∧
      f.natDegree - (xgcdRemainder f g ℓ).natDegree + ℓ ≤ f.natDegree + g.natDegree + 1 :=
  sorry

/-- **3.3** Mathlib's signed remainder sequence `sturmSeq f g = [f, g, -(f % g), …]` is the
Euclidean remainder sequence with the signs `+, +, -, -, +, +, …`. With it, Tau Ceti's
`getLast?_sturmSeq_associated_gcd` (`TauCeti/Algebra/Polynomial/Sturm/GCD.lean`) is
`IsXgcdLength.xgcdRemainder_eq` up to a nonzero scalar. -/
theorem IsXgcdLength.sturmSeq_eq [DecidableEq F] {f g : F[X]} {ℓ : ℕ}
    (h : IsXgcdLength f g ℓ) :
    sturmSeq f g = (List.range (ℓ + 1)).map fun i => (-1) ^ (i / 2) * xgcdRemainder f g i :=
  sorry

end Euclid

section PseudoRemSeq

variable {R : Type*} [CommRing R]

/-- **3.3** The pseudo-remainder sequence: `p₀ = f`, `p₁ = g`, `pᵢ₊₂ = prem(pᵢ, pᵢ₊₁)`. -/
def pseudoRemSeq (f g : R[X]) : ℕ → R[X]
  | 0 => f
  | 1 => g
  | i + 2 => pseudoRem (pseudoRemSeq f g i) (pseudoRemSeq f g (i + 1))

/-- **3.3** Over a field, up to the first zero the pseudo-remainder sequence is the Euclidean
remainder sequence up to nonzero scalars. -/
theorem IsXgcdLength.exists_pseudoRemSeq_eq {F : Type*} [Field F] {f g : F[X]} {ℓ : ℕ}
    (h : IsXgcdLength f g ℓ) {i : ℕ} (hi : i ≤ ℓ + 1) :
    ∃ c : F, c ≠ 0 ∧ pseudoRemSeq f g i = C c * xgcdRemainder f g i := sorry

end PseudoRemSeq

/-! ## Layer 4: squarefree decomposition and Yun's algorithm -/

section Squarefree

variable {F : Type*} [Field F] [DecidableEq F]

/-- **4.1** The `i`-th squarefree factor of `f`: the product of the distinct monic irreducible
factors of `f` of multiplicity exactly `i`. -/
def squarefreeFactor (f : F[X]) (i : ℕ) : F[X] :=
  ∏ p ∈ (UniqueFactorizationMonoid.normalizedFactors f).toFinset with
    (UniqueFactorizationMonoid.normalizedFactors f).count p = i, p

/-- **4.1** Each squarefree factor is monic. -/
theorem monic_squarefreeFactor (f : F[X]) (i : ℕ) : (squarefreeFactor f i).Monic := sorry

/-- **4.1** Each squarefree factor is squarefree. -/
theorem squarefree_squarefreeFactor (f : F[X]) (i : ℕ) : Squarefree (squarefreeFactor f i) :=
  sorry

/-- **4.1** Squarefree factors of distinct indices are coprime. -/
theorem isCoprime_squarefreeFactor (f : F[X]) {i j : ℕ} (hij : i ≠ j) :
    IsCoprime (squarefreeFactor f i) (squarefreeFactor f j) := sorry

open UniqueFactorizationMonoid in
/-- **4.1** The squarefree factors of index `0` or larger than `deg f` are `1`: proved API (a
factor has positive multiplicity, and the number of normalized factors is at most `deg f`). -/
theorem squarefreeFactor_eq_one {f : F[X]} {i : ℕ} (hi : i = 0 ∨ f.natDegree < i) :
    squarefreeFactor f i = 1 := by
  refine Finset.prod_eq_one fun p hp => absurd (Finset.mem_filter.mp hp).2 ?_
  have hp' : p ∈ normalizedFactors f := Multiset.mem_toFinset.mp (Finset.mem_filter.mp hp).1
  rcases hi with rfl | hi
  · exact (Multiset.count_pos.mpr hp').ne'
  · have hf : f ≠ 0 := by rintro rfl; simp at hp'
    have h0 : (0 : F[X]) ∉ normalizedFactors f := fun h =>
      (irreducible_of_normalized_factor 0 h).ne_zero rfl
    have hdeg : (normalizedFactors f).prod.natDegree = f.natDegree :=
      natDegree_eq_of_degree_eq (degree_eq_degree_of_associated (prod_normalizedFactors hf))
    have hcard : (normalizedFactors f).card ≤ f.natDegree := by
      rw [← hdeg, natDegree_multiset_prod _ h0]
      simpa using Multiset.card_nsmul_le_sum (s := (normalizedFactors f).map natDegree) (a := 1)
        (by
          intro n hn
          obtain ⟨q, hq, rfl⟩ := Multiset.mem_map.mp hn
          exact (irreducible_of_normalized_factor q hq).natDegree_pos)
    exact ((Multiset.count_le_card p _).trans hcard |>.trans_lt hi).ne

/-- **4.1** The product of the squarefree factors is the radical. -/
theorem prod_squarefreeFactor_eq_radical (f : F[X]) :
    ∏ i ∈ Finset.Icc 1 f.natDegree, squarefreeFactor f i = UniqueFactorizationMonoid.radical f :=
  sorry

/-- **4.1** Existence: `f = lc(f) ∏_{1 ≤ i ≤ deg f} gᵢⁱ` for `f ≠ 0`. -/
theorem C_leadingCoeff_mul_prod_squarefreeFactor_pow {f : F[X]} (hf : f ≠ 0) :
    C f.leadingCoeff * ∏ i ∈ Finset.Icc 1 f.natDegree, squarefreeFactor f i ^ i = f := sorry

/-- **4.1** Uniqueness: if `f = c ∏_{1 ≤ i ≤ m} gᵢⁱ` with `c ≠ 0` and `g₁, …, gₘ` monic,
squarefree and pairwise coprime, then `gᵢ` is the `i`-th squarefree factor of `f` for
`1 ≤ i ≤ m`, and the squarefree factors of index `i > m` are `1`. -/
theorem squarefreeFactor_eq_of_C_mul_prod_pow_eq {f : F[X]} {c : F} {m : ℕ} {g : ℕ → F[X]}
    (hc : c ≠ 0) (hmonic : ∀ i ∈ Finset.Icc 1 m, (g i).Monic)
    (hsq : ∀ i ∈ Finset.Icc 1 m, Squarefree (g i))
    (hcop : ∀ i ∈ Finset.Icc 1 m, ∀ j ∈ Finset.Icc 1 m, i ≠ j → IsCoprime (g i) (g j))
    (hf : C c * ∏ i ∈ Finset.Icc 1 m, g i ^ i = f) {i : ℕ} (hi : 1 ≤ i) :
    squarefreeFactor f i = if i ≤ m then g i else 1 := sorry

/-- **4.2** If `ringChar F = 0` or `deg f < ringChar F`, each squarefree factor is separable. -/
theorem separable_squarefreeFactor {f : F[X]}
    (hchar : ringChar F = 0 ∨ f.natDegree < ringChar F) (i : ℕ) :
    (squarefreeFactor f i).Separable := sorry

/-- **4.2** If `f ≠ 0` and `ringChar F = 0` or `deg f < ringChar F`, then
`gcd(f, f') = ∏_{1 ≤ i ≤ deg f} gᵢ^(i-1)`. The hypothesis on the characteristic is a sufficient
condition: the README states in prose the form over every field. -/
theorem gcd_derivative_eq_prod_squarefreeFactor_pow {f : F[X]} (hf : f ≠ 0)
    (hchar : ringChar F = 0 ∨ f.natDegree < ringChar F) :
    gcd f (derivative f) = ∏ i ∈ Finset.Icc 1 f.natDegree, squarefreeFactor f i ^ (i - 1) := sorry

/-- **4.2** If `ringChar F = 0` or `deg f < ringChar F`, then
`f / gcd(f, f') = lc(f) ∏_{1 ≤ i ≤ deg f} gᵢ`. -/
theorem div_gcd_derivative_eq {f : F[X]} (hchar : ringChar F = 0 ∨ f.natDegree < ringChar F) :
    f / gcd f (derivative f) =
      C f.leadingCoeff * ∏ i ∈ Finset.Icc 1 f.natDegree, squarefreeFactor f i := sorry

mutual

/-- **4.3** The polynomials `vᵢ` of Yun's algorithm: `v₁ = f / gcd(f, f')` and
`vᵢ₊₁ = vᵢ / gcd(vᵢ, wᵢ - vᵢ')`; the value at `0` is a junk `0`. -/
def yunV (f : F[X]) : ℕ → F[X]
  | 0 => 0
  | 1 => f / gcd f (derivative f)
  | i + 2 => yunV f (i + 1) / gcd (yunV f (i + 1)) (yunW f (i + 1) - derivative (yunV f (i + 1)))

/-- **4.3** The polynomials `wᵢ` of Yun's algorithm: `w₁ = f' / gcd(f, f')` and
`wᵢ₊₁ = (wᵢ - vᵢ') / gcd(vᵢ, wᵢ - vᵢ')`; the value at `0` is a junk `0`. -/
def yunW (f : F[X]) : ℕ → F[X]
  | 0 => 0
  | 1 => derivative f / gcd f (derivative f)
  | i + 2 => (yunW f (i + 1) - derivative (yunV f (i + 1))) /
      gcd (yunV f (i + 1)) (yunW f (i + 1) - derivative (yunV f (i + 1)))

end

/-- **4.3** The factor `hᵢ = gcd(vᵢ, wᵢ - vᵢ')` computed by Yun's algorithm. -/
def yunFactor (f : F[X]) (i : ℕ) : F[X] :=
  gcd (yunV f i) (yunW f i - derivative (yunV f i))

/-- **4.3** Yun's invariants: if `ringChar F = 0` or `deg f < ringChar F`, then for `i ≥ 1`,
`vᵢ = lc(f) ∏_{i ≤ j ≤ deg f} gⱼ` and
`wᵢ - vᵢ' = lc(f) ∑_{i ≤ j ≤ deg f} (j - i) gⱼ' ∏_{i ≤ k ≤ deg f, k ≠ j} gₖ`. The hypothesis on
the characteristic is a sufficient condition: the README states in prose the form for separable
irreducible factors of multiplicity below the characteristic. -/
theorem yun_invariants {f : F[X]}
    (hchar : ringChar F = 0 ∨ f.natDegree < ringChar F) {i : ℕ} (hi : 1 ≤ i) :
    yunV f i = C f.leadingCoeff * ∏ j ∈ Finset.Icc i f.natDegree, squarefreeFactor f j ∧
      yunW f i - derivative (yunV f i) =
        C f.leadingCoeff * ∑ j ∈ Finset.Icc i f.natDegree, ((j - i : ℕ) : F[X]) *
          derivative (squarefreeFactor f j) *
            ∏ k ∈ (Finset.Icc i f.natDegree).erase j, squarefreeFactor f k := sorry

/-- **4.3** Correctness of Yun's algorithm: if `f ≠ 0` and `ringChar F = 0` or
`deg f < ringChar F`, then `hᵢ = gᵢ` for every `i ≥ 1`. -/
theorem yunFactor_eq_squarefreeFactor {f : F[X]} (hf : f ≠ 0)
    (hchar : ringChar F = 0 ∨ f.natDegree < ringChar F) {i : ℕ} (hi : 1 ≤ i) :
    yunFactor f i = squarefreeFactor f i := sorry

end Squarefree

/-! ## Layer 5: the Mason–Stothers theorem -/

section MasonStothers

variable {F : Type*} [Field F]

/-- **5.1** Mason–Stothers over an arbitrary field: if `a + b + c = 0`, `a` and `b` are coprime
and `a', b', c'` are not all `0`, then `max(deg a, deg b, deg c) + 1 ≤ n₀(abc)`, the number of
distinct roots of `abc` in an algebraically closed field `K` containing `F`. -/
theorem mason_stothers (K : Type*) [Field K] [IsAlgClosed K] [Algebra F K] {a b c : F[X]}
    (hab : IsCoprime a b) (habc : a + b + c = 0)
    (hder : derivative a ≠ 0 ∨ derivative b ≠ 0 ∨ derivative c ≠ 0) :
    max a.natDegree (max b.natDegree c.natDegree) + 1 ≤ ((a * b * c).rootSet K).ncard := sorry

/-- **5.2** Davenport's inequality: if `2 ≠ 0` and `3 ≠ 0` in `F` and `f, g` are coprime and
not both constant, then `deg f + 2 ≤ 2 deg(f³ - g²)`. -/
theorem davenport (h2 : (2 : F) ≠ 0) (h3 : (3 : F) ≠ 0) {f g : F[X]} (hfg : IsCoprime f g)
    (hdeg : 0 < f.natDegree ∨ 0 < g.natDegree) :
    f.natDegree + 2 ≤ 2 * (f ^ 3 - g ^ 2).natDegree := sorry

end MasonStothers

/-! ## Layer 6: the Bézoutian -/

section Bezoutian

variable {K : Type*} [Field K]

/-- **6.1** The rank of the Bézout matrix: if `deg g ≤ deg f`, then
`rank (bezout f g (deg f)) = deg f - deg gcd(f, g)`. -/
theorem rank_bezout [DecidableEq K] {f g : K[X]} (hg : g.natDegree ≤ f.natDegree) :
    (bezout f g f.natDegree).rank = f.natDegree - (gcd f g).natDegree := sorry

/-- **6.1** One Euclidean step: if `g ≠ 0` and `deg g ≤ deg f`, then
`rank (bezout f g (deg f)) = (deg f - deg g) + rank (bezout g (-(f % g)) (deg g))`. -/
theorem rank_bezout_eq_add_rank_bezout_neg_mod {f g : K[X]} (hg : g ≠ 0)
    (hfg : g.natDegree ≤ f.natDegree) :
    (bezout f g f.natDegree).rank =
      (f.natDegree - g.natDegree) + (bezout g (-(f % g)) g.natDegree).rank := sorry

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **6.2** One Euclidean step for the signature: if `g ≠ 0` and `deg g ≤ deg f`, the signature
of `bezout f g (deg f)` is that of `bezout g (-(f % g)) (deg g)` plus
`sign(lc f) sign(lc g)` when `deg f + deg g` is odd. -/
theorem signature_bezout_eq_add {f g : K[X]} (hg : g ≠ 0) (hfg : g.natDegree ≤ f.natDegree) :
    (sigPos (bezout f g f.natDegree).toQuadraticForm' : ℤ) -
        sigNeg (bezout f g f.natDegree).toQuadraticForm' =
      (if Odd (f.natDegree + g.natDegree) then
          (SignType.sign f.leadingCoeff : ℤ) * SignType.sign g.leadingCoeff else 0) +
        ((sigPos (bezout g (-(f % g)) g.natDegree).toQuadraticForm' : ℤ) -
          sigNeg (bezout g (-(f % g)) g.natDegree).toQuadraticForm') := sorry

/-- **6.2** Over a real closed field, if `deg g ≤ deg f`, the signature of the Bézout matrix
`bezout f g (deg f)` is the Cauchy index of `g / f` on the whole line. Route: the step
`signature_bezout_eq_add` and Tau Ceti's recurrence
`Polynomial.cauchyIndex_univ_eq_add_cauchyIndex_neg_mod`
(`TauCeti/Algebra/Polynomial/Sturm/CauchyIndex/Sequence.lean`). -/
theorem signature_bezout_eq_cauchyIndex [IsRealClosed K] {f g : K[X]}
    (hg : g.natDegree ≤ f.natDegree) :
    (sigPos (bezout f g f.natDegree).toQuadraticForm' : ℤ) -
        sigNeg (bezout f g f.natDegree).toQuadraticForm' =
      cauchyIndex f g Set.univ := sorry

end Bezoutian

/-! ## Layer 7: resultants under specialization, binomials and trinomials -/

section Specialization

/-- **7.1** Specialization into an algebraically closed field: for `f, g` over a commutative ring
`A`, formal degrees `m ≥ deg f` and `n ≥ deg g`, not both `0`, and `φ : A →+* K`,
`φ(Res_{m,n}(f, g)) = 0` if and only if the coefficients of `f` at `m` and of `g` at `n` both
vanish under `φ` or the specialized polynomials have a common root in `K`. At `m = deg f` and
`n = deg g` these coefficients are the leading coefficients. -/
theorem map_resultant_eq_zero_iff {A K : Type*} [CommRing A] [Field K] [IsAlgClosed K]
    (φ : A →+* K) {f g : A[X]} {m n : ℕ} (hf : f.natDegree ≤ m) (hg : g.natDegree ≤ n)
    (hmn : 0 < m ∨ 0 < n) :
    φ (resultant f g m n) = 0 ↔
      (φ (f.coeff m) = 0 ∧ φ (g.coeff n) = 0) ∨
        ∃ a : K, (f.map φ).eval a = 0 ∧ (g.map φ).eval a = 0 := sorry

end Specialization

section Binomials

variable {R : Type*} [CommRing R]

/-- **7.2** The resultant of two binomials: with `d = gcd(r, s)`,
`Res_{r,s}(Xʳ - a, Xˢ - b) = (-1)^((r+1)s) (a^(s/d) - b^(r/d))^d`. -/
theorem resultant_X_pow_sub_C_X_pow_sub_C (a b : R) (r s : ℕ) :
    resultant (X ^ r - C a) (X ^ s - C b) r s =
      (-1) ^ ((r + 1) * s) * (a ^ (s / r.gcd s) - b ^ (r / r.gcd s)) ^ r.gcd s := sorry

/-- **7.2** Swan's formula: for `0 < k < n`, `d = gcd(n, k)`, `n₁ = n / d`, `k₁ = k / d` and
`a, b` in any commutative ring, `Disc(Xⁿ + a Xᵏ + b) =
(-1)^(n(n-1)/2) b^(k-1) [n^n₁ b^(n₁-k₁) + (-1)^(n₁+1) (n-k)^(n₁-k₁) k^k₁ a^n₁]^d`. Route:
`resultant_X_pow_sub_C_X_pow_sub_C` with Tau Ceti's `Polynomial.discr_map_of_natDegree_eq` and
`Polynomial.Monic.prod_roots_eval_derivative`; at `a = 0` the formula is Tau Ceti's
`Polynomial.discr_X_pow_sub_C`, at `(n, k) = (5, 1)` it is
`TauCeti.discr_X_pow_five_add_C_mul_X_add_C`, and at `(n, k) = (4, 1)` it is
`TauCeti.discr_depressedQuartic` without its quadratic term (all five in
`TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean`). -/
theorem discr_X_pow_add_C_mul_X_pow_add_C {n k : ℕ} (hk : 0 < k) (hkn : k < n) (a b : R) :
    discr (X ^ n + C a * X ^ k + C b) =
      (-1) ^ (n * (n - 1) / 2) * b ^ (k - 1) *
        ((n : R) ^ (n / n.gcd k) * b ^ (n / n.gcd k - k / n.gcd k) +
          (-1) ^ (n / n.gcd k + 1) * ((n - k : ℕ) : R) ^ (n / n.gcd k - k / n.gcd k) *
            (k : R) ^ (k / n.gcd k) * a ^ (n / n.gcd k)) ^ n.gcd k := sorry

end Binomials

end Polynomial

end TauCetiRoadmap.PolynomialRemainderSequencesAndResultants

-- Supplier declarations named in the README.

#check @Lagrange.nodalWeight
#check @Lagrange.interpolate_eq_add_interpolate_erase
#check @Lagrange.coeff_eq_sum
#check @Lagrange.eval_interpolate_at_node
#check @Lagrange.degree_interpolate_lt
#check @Lagrange.eq_interpolate_of_eval_eq
#check @Polynomial.modByMonic_add_div
#check @EuclideanDomain.mod_eq_sub_mul_div
#check @Polynomial.degree_mod_lt
#check @EuclideanDomain.xgcdAux_fst
#check @EuclideanDomain.gcd_eq_gcd_ab
#check @Polynomial.sturmSeq
#check @Polynomial.sturmSeq_cons
#check @Polynomial.neg_mod
#check @Polynomial.Separable
#check @EuclideanDomain.divRadical
#check @divRadical_dvd_derivative
#check @Polynomial.abc
#check @Polynomial.flt
#check @Polynomial.rootSet
#check @IsCoprime.map
#check @Polynomial.derivative_map
#check @Polynomial.expand_contract
#check @Polynomial.resultant
#check @Polynomial.resultant_add_mul_right
#check @Polynomial.resultant_comm
#check @Polynomial.resultant_eq_zero_of_lt_lt
#check @Polynomial.resultant_map_map
#check @Polynomial.resultant_eq_zero_iff
#check @Polynomial.resultant_add_right_deg
#check @Polynomial.resultant_zero_right
#check @Polynomial.exists_mul_add_mul_eq_C_resultant
#check @Polynomial.discr
#check @MvPolynomial.finSuccEquiv
#check @Matrix.toQuadraticForm'
#check @Matrix.rank
#check @Matrix.rank_mul_eq_left_of_isUnit_det
#check @Matrix.rank_mul_eq_right_of_isUnit_det
#check @sigPos
#check @sigNeg
#check @QuadraticForm.equivalent_weightedSumSquares
#check @QuadraticForm.sigPos_of_equiv_weightedSumSquares
#check @QuadraticForm.sigNeg_of_equiv_weightedSumSquares
#check @QuadraticMap.Equivalent.sigPos_eq
#check @QuadraticMap.Equivalent.sigNeg_eq
#check @Polynomial.cauchyIndex
#check @Polynomial.cauchyIndex_mod
#check @Polynomial.cauchyIndex_derivative
#check @Polynomial.cauchyIndex_derivative_mul_univ
#check @Polynomial.tarskiQuery
