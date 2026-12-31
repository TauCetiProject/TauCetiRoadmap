import Mathlib
import TauCeti.Algebra.Polynomial.Sturm.Infinity
import TauCeti.Algebra.Polynomial.Sturm.OneSided
import TauCeti.Data.List.SignVariations.Basic
import TauCeti.Geometry.RealAlgebraic.SignDetermination.Defs

/-!
# Real root counting and isolation: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the theorems of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are the two characterizations of real closed fields
`isRealClosed_iff_forall_exists_isRoot_Ioo` and `isRealClosed_iff_isSemireal_and_maximal`;
Descartes' rule `exists_signVariations_eq_countP_pos_add_two_mul` with the parity criterion
`even_countP_pos_roots_iff` and the split case
`signVariations_eq_countP_pos_of_card_roots_eq_natDegree` and the matrix inertia formula
`inertia_eq_signVariations_charpoly`; the Budan–Fourier theorem
`budan_fourier` with the inequality over ordered fields `countP_roots_Ioc_add_signVariationsAt_le`;
Hermite's theorem `rank_hermiteMatrix` and `sigPos_sigNeg_hermiteMatrix` with the congruence
`bezout_derivative_mul_mod_eq`; the theorem of three circles
`intervalSignVariations_eq_zero_of_diameterDisc` and
`intervalSignVariations_eq_one_of_circumscribedDiscs` with the termination of bisection
`exists_forall_intervalSignVariations_le_one`; and Vincent's theorem `vincent`. The other
statements with `sorry` are the steps and variants these rest on: the parity of sign variations of
a list, the reflection bound, the values and one-sided variations of the Fourier sequence, the
half-line and exact forms of Budan–Fourier, the entries of Hermite's matrix as power sums, the
determinant of the Horner matrix, the semidefinite and definite criteria, the Bernstein basis and
the Bernstein coefficients, the roots of the interval transform, the change of ring, normal
polynomials and the sector, short intervals, and the isolation by convergents.

Five statements are proved here and are not targets: the API lemmas `fourierSequence_eq_cons`,
`eval_homographicTransform` and `bernsteinBasis_eq_comp`, and Descartes' bound on an interval
`countP_roots_Ioo_le_intervalSignVariations` with its parity
`exists_intervalSignVariations_eq_countP_add_two_mul`, which are derived from the admitted
`countP_pos_roots_homographicTransform`, Mathlib's
`Polynomial.roots_countP_pos_le_signVariations` and the admitted
`exists_signVariations_eq_countP_pos_add_two_mul`.

The README states further results in prose, each one or two steps from a Lean-named theorem or
from a supplier: the uniqueness of the ordering of a real closed field
(Mathlib's `IsRealClosed.nonneg_iff_isSquare`); the cases `Var(f) ∈ {0, 1}` of Descartes' rule; the
Budan–Fourier theorem on the whole line and the cases of a loss of `0` or `1` variations; the
exact Budan–Fourier counts on half-lines; the trace of `h(B)` as the sum of `h` over the
characteristic roots of a matrix `B` over an algebraically closed field, a step of the route of
`algebraMap_hermiteMatrix_apply` (from Tau Ceti's `Matrix.det_aeval_eq_prod_roots_charpoly` and
Mathlib's `Matrix.trace_eq_sum_roots_charpoly`); the Sylvester–Hermite theorem (the case `g = 1`
of `rank_hermiteMatrix` and `sigPos_sigNeg_hermiteMatrix`, with Tau Ceti's
`Polynomial.tarskiQuery_one_right`); and the isolation of the real roots by bisection: one root
in each open interval with `V = 1`, none where `V = 0`, the other roots at points of subdivision.

Conventions. Polynomials are Mathlib's `Polynomial`; degrees are `natDegree`, so that the zero
polynomial has degree `0`. Roots are `Polynomial.roots`, counted with multiplicity, and
`roots 0 = 0`; distinct roots are counted through `Multiset.toFinset`, and the multiplicity of the
root `0` is `Polynomial.natTrailingDegree`. An ordered field is
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`; a real closed field adds `[IsRealClosed R]`.
The complex roots of `f ∈ R[X]` are the roots of its image in
`R[i] = QuadraticAlgebra R (-1) 0`, with real and imaginary parts `QuadraticAlgebra.re` and
`QuadraticAlgebra.im`, which Tau Ceti proves algebraically closed
(`TauCeti.RealClosure.isAlgClosed_quadraticAlgebra`). Sign variations are Mathlib's
`List.signVariations` and `Polynomial.signVariations`, the variations of `Polynomial.coeffList`;
the variations of a list of polynomials at a point, at `±∞` and to either side of a point are Tau
Ceti's `TauCeti.Sturm.signVariationsAt`, `TauCeti.Sturm.signVariationsAtTop`,
`TauCeti.Sturm.signVariationsAtBot`, `TauCeti.Sturm.signVariationsRight` and
`TauCeti.Sturm.signVariationsLeft`. The signature of a symmetric matrix is `sigPos − sigNeg` of
its form `Matrix.toQuadraticForm'`, ranks are `Matrix.rank`, and the Tarski query is Tau Ceti's
`Polynomial.tarskiQuery`. Continued fractions are Mathlib's `SimpContFract` with the numerators
`GenContFract.nums`, the denominators `GenContFract.dens` and the convergents `GenContFract.convs`.
Definitions carry no `sorry`.

Mathlib and Tau Ceti declarations on whose exact form a route depends are pinned by `#check` after
the layer that uses them; the routes also name Mathlib's `Matrix.vandermonde`,
`AdjoinRoot.powerBasis`, `Algebra.leftMulMatrix`, `Polynomial.divX`, `Polynomial.homogenize` and
`GenContFract.of`. The routes of the README also use Tau Ceti lemmas of modules that no statement
here needs; they are named here and not imported:
`Polynomial.exists_root_Ioo_of_mul_neg` (the intermediate value theorem over a real closed field),
`Polynomial.sign_eval_eq_neg_sign_eval_iff_odd_rootMultiplicity`,
`Polynomial.natDegree_le_two_of_irreducible`, `TauCeti.RealClosure.exists_realClosure`,
`IsSemireal.exists_linearOrder`, `AdjoinRoot.exists_linearOrder`,
`TauCeti.RealClosure.OrderedIntermediateField.isRealClosed_of_isMax`,
`TauCeti.RealClosure.isRealClosed_iff_isAlgClosed_adjoinRoot`, `Polynomial.derivSignRight`,
`Polynomial.derivSignLeft`, `Matrix.det_aeval_eq_prod_roots_charpoly` (the determinant of `p(A)`
as the product of `p` over the characteristic roots), `Matrix.rank_map` (the rank under a
homomorphism of fields) and `Polynomial.coeff_iterate_divX`. The README names Tau Ceti's
`Polynomial.derivativeSign` as a neighbour of the Fourier sequence; no statement uses it.

The declarations live in the namespace `TauCetiRoadmap.RealRootCountingAndIsolation`; in Tau Ceti
they belong to the namespace `TauCeti`. The Bézout matrix `bezout` is a verbatim local copy of the
definition of HypergeometricMotives 3.8.
-/

noncomputable section

open Polynomial TauCeti.Sturm

namespace TauCetiRoadmap.RealRootCountingAndIsolation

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

/-! ## Layer 1: real closed fields -/

section RealClosedFields

/-- **1.1** An ordered field is real closed if and only if it has the intermediate value
property for polynomials: every `f` with `f(a) f(b) < 0` for some `a < b` has a root in the open
interval `(a, b)` (Basu–Pollack–Roy, Theorem 2.11, a ⇔ c, p. 34). -/
theorem isRealClosed_iff_forall_exists_isRoot_Ioo {R : Type*} [Field R] [LinearOrder R]
    [IsStrictOrderedRing R] :
    IsRealClosed R ↔
      ∀ (f : R[X]) (a b : R), a < b → f.eval a * f.eval b < 0 → ∃ c ∈ Set.Ioo a b, f.IsRoot c :=
  sorry

universe u

/-- **1.2** Real closed fields are the maximal real fields (Artin–Schreier): a field `R` is real
closed if and only if `-1` is not a sum of squares in `R` and every algebraic extension of `R` in
which `-1` is not a sum of squares is `R` itself (Basu–Pollack–Roy, Theorem 2.11, a ⇔ d, p. 34;
Bochnak–Coste–Roy, Definition 1.2.1 and Theorem 1.2.2, p. 9; Prestel–Delzell, Definition 1.2.8,
p. 14, and Theorem 1.2.10, pp. 14–15). The extensions range over the universe of `R`. -/
theorem isRealClosed_iff_isSemireal_and_maximal {R : Type u} [Field R] :
    IsRealClosed R ↔ IsSemireal R ∧
      ∀ (L : Type u) [Field L] [Algebra R L], Algebra.IsAlgebraic R L → IsSemireal L →
        Function.Surjective (algebraMap R L) := sorry

end RealClosedFields

-- Supplier declarations of Layer 1.
#check @IsRealClosed.of_linearOrderedField
#check @IsRealClosed.nonneg_iff_isSquare

/-! ## Layer 2: Descartes' rule of signs -/

namespace List

variable {α : Type*} [Zero α] [LinearOrder α]

/-- **2.1** The number of sign variations of a list is even exactly when its first and last
nonzero entries have the same sign (Tau Ceti's `List.firstSign` and `List.lastSign`; both are `0`
for a list without nonzero entries). -/
theorem even_signVariations_iff_firstSign_eq_lastSign (l : List α) :
    Even l.signVariations ↔ l.firstSign = l.lastSign := sorry

end List

namespace Polynomial

section OrderedDomain

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **2.2** `Var(f(x)) + Var(f(−x))` is at most `deg f` minus the multiplicity of the root `0`
(Mignotte, Chapter 5, §4, subsection 4, pp. 198–199, for `f(0) ≠ 0`). -/
theorem signVariations_add_signVariations_comp_neg_X_add_natTrailingDegree_le (f : R[X]) :
    f.signVariations + (f.comp (-X)).signVariations + f.natTrailingDegree ≤ f.natDegree :=
  sorry

/-- **2.2** Descartes' rule, exact case: if `f` has `deg f` roots in the ordered domain `R`,
counted with multiplicity, then `Var(f)` is the number of positive roots (Mignotte,
Proposition 5.7, p. 199, for real polynomials with real nonzero roots; Basu–Pollack–Roy,
Remark 2.38, p. 47, in Budan–Fourier form). -/
theorem signVariations_eq_countP_pos_of_card_roots_eq_natDegree (f : R[X])
    (hf : Multiset.card f.roots = f.natDegree) :
    f.signVariations = f.roots.countP (0 < ·) := sorry

end OrderedDomain

section RealClosed

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]

/-- **2.3** Over a real closed field the number of positive roots of `f ≠ 0`, counted with
multiplicity, is even exactly when the lowest nonzero coefficient and the leading coefficient of
`f` have the same sign. -/
theorem even_countP_pos_roots_iff {f : R[X]} (hf : f ≠ 0) :
    Even (f.roots.countP (0 < ·)) ↔
      SignType.sign (f.coeff f.natTrailingDegree) = SignType.sign f.leadingCoeff := sorry

/-- **2.3** **Descartes' rule of signs.** Over a real closed field, `Var(f)` is the number of
positive roots of `f`, counted with multiplicity, plus a nonnegative even number
(Basu–Pollack–Roy, Theorem 2.33, p. 44; Mignotte, Theorem 5.5, p. 197). -/
theorem exists_signVariations_eq_countP_pos_add_two_mul (f : R[X]) :
    ∃ k : ℕ, f.signVariations = f.roots.countP (0 < ·) + 2 * k := sorry

end RealClosed

end Polynomial

-- Supplier declarations of Layer 2.
#check @Polynomial.roots_countP_pos_le_signVariations
#check @Polynomial.signVariations_eq_eraseLead_add_ite
#check @List.signVariations_append

/-- **2.4** The inertia of a symmetric matrix over an ordered field is read from the
sign variations and trailing degree of its characteristic polynomial in any ordered
real closed extension. -/
theorem inertia_eq_signVariations_charpoly {K R : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]
    (ι : K →+* R) (hι : StrictMono ι) {N : ℕ} (H : Matrix (Fin N) (Fin N) K)
    (hH : H.IsSymm) :
    sigPos (H.map ι).toQuadraticForm' = H.charpoly.signVariations ∧
      sigNeg (H.map ι).toQuadraticForm' = (H.charpoly.comp (-X)).signVariations ∧
      Module.finrank R (LinearMap.ker (H.map ι).mulVecLin) = H.charpoly.natTrailingDegree := by
  sorry

/-! ## Layer 3: the Budan–Fourier theorem -/

namespace Polynomial

section Semiring

variable {R : Type*} [Semiring R]

/-- **3.1** The *Fourier sequence* `Der(f) = [f, f′, …, f⁽ⁿ⁾]`, `n = natDegree f`
(Basu–Pollack–Roy, Notation 2.34, p. 44). -/
def fourierSequence (f : R[X]) : List R[X] :=
  (List.range (f.natDegree + 1)).map fun i => derivative^[i] f

end Semiring

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **3.1** For `deg f ≥ 1`, `Der(f) = f :: Der(f′)`. Proved here: API of `fourierSequence`. -/
theorem fourierSequence_eq_cons {f : K[X]} (hf : f.natDegree ≠ 0) :
    fourierSequence f = f :: fourierSequence (derivative f) := by
  have hd : (derivative f).natDegree = f.natDegree - 1 :=
    natDegree_eq_of_degree_eq_some (degree_derivative hf)
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hf
  simp [fourierSequence, hd, hn, List.range_succ_eq_map, Function.comp_def]

/-- **3.1** The variations of `Der(f)` at `0` are those of the coefficients of `f`
(Basu–Pollack–Roy, proof of Theorem 2.33, p. 45). -/
theorem signVariationsAt_fourierSequence_zero (f : K[X]) :
    signVariationsAt (fourierSequence f) 0 = f.signVariations := sorry

/-- **3.1** `Der(f)` has no sign variation at `+∞` (Basu–Pollack–Roy, proof of Theorem 2.33,
p. 45). -/
theorem signVariationsAtTop_fourierSequence (f : K[X]) :
    signVariationsAtTop (fourierSequence f) = 0 := sorry

/-- **3.1** `Der(f)` has exactly `deg f` sign variations at `−∞`. -/
theorem signVariationsAtBot_fourierSequence (f : K[X]) :
    signVariationsAtBot (fourierSequence f) = f.natDegree := sorry

/-- **3.2** Immediately to the right of any point `c` the variations of `Der(f)` are those at
`c` (Basu–Pollack–Roy, Lemma 2.36 b), p. 45). -/
theorem signVariationsRight_fourierSequence (f : K[X]) (c : K) :
    signVariationsRight (fourierSequence f) c = signVariationsAt (fourierSequence f) c := sorry

/-- **3.2** Immediately to the left of `c` the variations of `Der(f)` exceed those at `c` by the
multiplicity of `c` as a root of `f` plus a nonnegative even number (Basu–Pollack–Roy,
Lemma 2.36 a), p. 45). -/
theorem exists_signVariationsLeft_fourierSequence (f : K[X]) (c : K) :
    ∃ k : ℕ, signVariationsLeft (fourierSequence f) c =
      signVariationsAt (fourierSequence f) c + f.rootMultiplicity c + 2 * k := sorry

/-- **3.4** **Budan–Fourier inequality.** Over an ordered field and for `a ≤ b`, the number of
roots of `f` in `(a, b]`, counted with multiplicity, is at most `Var(Der f; a) − Var(Der f; b)`
(Basu–Pollack–Roy, Theorem 2.35, p. 45, over a real closed field). -/
theorem countP_roots_Ioc_add_signVariationsAt_le (f : K[X]) {a b : K} (hab : a ≤ b) :
    f.roots.countP (fun x => a < x ∧ x ≤ b) + signVariationsAt (fourierSequence f) b ≤
      signVariationsAt (fourierSequence f) a := sorry

/-- **3.4** The Budan–Fourier inequality on `(a, +∞)`, where `Der(f)` has no variation at `+∞`
(`signVariationsAtTop_fourierSequence`). -/
theorem countP_roots_Ioi_le_signVariationsAt (f : K[X]) (a : K) :
    f.roots.countP (a < ·) ≤ signVariationsAt (fourierSequence f) a := sorry

/-- **3.4** The Budan–Fourier inequality on `(−∞, b]`. -/
theorem countP_roots_Iic_add_signVariationsAt_le (f : K[X]) (b : K) :
    f.roots.countP (· ≤ b) + signVariationsAt (fourierSequence f) b ≤
      signVariationsAtBot (fourierSequence f) := sorry

/-- **3.4** **Budan–Fourier, exact case.** If `f` has `deg f` roots in the ordered field `K`,
counted with multiplicity, and `a ≤ b`, then `Var(Der f; a) − Var(Der f; b)` is the number of
roots in `(a, b]` (Basu–Pollack–Roy, Remark 2.38, p. 47). -/
theorem signVariationsAt_fourierSequence_eq_of_card_roots_eq_natDegree (f : K[X])
    (hf : Multiset.card f.roots = f.natDegree) {a b : K} (hab : a ≤ b) :
    signVariationsAt (fourierSequence f) a =
      signVariationsAt (fourierSequence f) b + f.roots.countP (fun x => a < x ∧ x ≤ b) := sorry

end OrderedField

section RealClosed

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]

/-- **3.3** **Budan–Fourier theorem.** Over a real closed field, for `a ≤ b`,
`Var(Der f; a) − Var(Der f; b)` is the number of roots of `f` in `(a, b]`, counted with
multiplicity, plus a nonnegative even number (Basu–Pollack–Roy, Theorem 2.35, p. 45; Mignotte,
Theorem 5.4, p. 196, for `f(a) f(b) ≠ 0`). -/
theorem budan_fourier (f : R[X]) {a b : R} (hab : a ≤ b) :
    ∃ k : ℕ, signVariationsAt (fourierSequence f) a =
      signVariationsAt (fourierSequence f) b + f.roots.countP (fun x => a < x ∧ x ≤ b) +
        2 * k := sorry

/-- **3.3** The Budan–Fourier theorem on `(a, +∞)` (Basu–Pollack–Roy, Theorem 2.35, p. 45, with
`b = +∞`, where `Der(f)` has no variation by `signVariationsAtTop_fourierSequence`). -/
theorem budan_fourier_atTop (f : R[X]) (a : R) :
    ∃ k : ℕ, signVariationsAt (fourierSequence f) a = f.roots.countP (a < ·) + 2 * k := sorry

/-- **3.3** The Budan–Fourier theorem on `(−∞, b]` (Basu–Pollack–Roy, Theorem 2.35, p. 45, with
`a = −∞`). -/
theorem budan_fourier_atBot (f : R[X]) (b : R) :
    ∃ k : ℕ, signVariationsAtBot (fourierSequence f) =
      signVariationsAt (fourierSequence f) b + f.roots.countP (· ≤ b) + 2 * k := sorry

end RealClosed

end Polynomial

-- Supplier declarations of Layer 3.
#check @TauCeti.Sturm.signVariationsAt_const
#check @TauCeti.Sturm.exists_signVariationsRight
#check @TauCeti.Sturm.exists_signVariationsLeft

/-! ## Layer 4: Hermite's quadratic form -/

namespace Polynomial

section Field

variable {K : Type*} [Field K]

/-- **4.1** The *Hermite matrix* `Her(f, g)`: the `n × n` matrix, `n = natDegree f`, whose
`(j, k)` entry is the trace over `K` of multiplication by `g Xʲ⁺ᵏ` on `K[X]/(f)`
(Basu–Pollack–Roy, §4.3.2, p. 127, and Proposition 4.53, p. 128). -/
def hermiteMatrix (f g : K[X]) : Matrix (Fin f.natDegree) (Fin f.natDegree) K :=
  Matrix.of fun j k => Algebra.trace K (AdjoinRoot f) (AdjoinRoot.mk f (g * X ^ (j + k : ℕ)))

/-- **4.1** **Entries of Hermite's matrix as power sums.** In an algebraically closed extension
`L` of `K` the image of the `(j, k)` entry of `Her(f, g)` is `∑ g(α) αʲ⁺ᵏ`, the sum over the roots
`α` of `f` in `L` counted with multiplicity (Basu–Pollack–Roy, Propositions 4.53–4.55,
pp. 128–130). ZeroDimensionalIdeals 2.3 is the neighbouring statement in several variables, over
an algebraically closed base field and with point multiplicities. -/
theorem algebraMap_hermiteMatrix_apply {L : Type*} [Field L] [IsAlgClosed L] [Algebra K L]
    (f g : K[X]) (j k : Fin f.natDegree) :
    algebraMap K L (hermiteMatrix f g j k) =
      ((f.map (algebraMap K L)).roots.map fun α => aeval α g * α ^ (j + k : ℕ)).sum := sorry

/-- **4.2** **Hermite's theorem, rank.** If `char K = 0` or `deg f < char K`, the rank of
`Her(f, g)` is the number of distinct roots `α` of `f` in an algebraically closed extension `L`
with `g(α) ≠ 0` (Basu–Pollack–Roy, Theorem 4.57, p. 130, over a real closed field). -/
theorem rank_hermiteMatrix {L : Type*} [Field L] [IsAlgClosed L] [Algebra K L] [DecidableEq L]
    {f : K[X]} (hK : ringChar K = 0 ∨ f.natDegree < ringChar K) (g : K[X]) :
    (hermiteMatrix f g).rank =
      ((f.map (algebraMap K L)).roots.toFinset.filter fun α => aeval α g ≠ 0).card := sorry

/-- **4.1** The *Horner matrix* of `f`, the Hankel matrix `(f_{i+a+1})_{i,a < n}`: its column `a`
holds the coefficients of the Horner polynomial `Hor_{n−1−a}(f)` (Basu–Pollack–Roy, §9.2.1,
p. 334), which is `Polynomial.divX^[a + 1] f` in Mathlib's vocabulary. -/
def hornerMatrix (f : K[X]) : Matrix (Fin f.natDegree) (Fin f.natDegree) K :=
  Matrix.of fun i a => f.coeff (i + a + 1)

/-- **4.1** The Horner matrix vanishes below its antidiagonal, which carries the leading
coefficient: its determinant is `(−1)^(n(n−1)/2) lc(f)ⁿ`, `n = natDegree f`. -/
theorem det_hornerMatrix (f : K[X]) :
    (hornerMatrix f).det =
      (-1) ^ (f.natDegree * (f.natDegree - 1) / 2) * f.leadingCoeff ^ f.natDegree := sorry

/-- **4.4** **Hermite and Bézout.** The Bézout matrix of `f` and `f′ g % f` at size `deg f` is
`H Her(f, g) H` with `H = hornerMatrix f`: Hermite's form is the Bezoutian of `f` and
`f′ g % f` in the Horner basis (Basu–Pollack–Roy, Proposition 9.20, p. 337, and Remark 9.21,
p. 338). -/
theorem bezout_derivative_mul_mod_eq (f g : K[X]) :
    bezout f (derivative f * g % f) f.natDegree =
      hornerMatrix f * hermiteMatrix f g * hornerMatrix f := sorry

end Field

section RealClosed

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]

/-- **4.3** **Hermite's theorem, inertia and signature.** Over a real closed field,
`sigPos Her(f, g)` is the number of distinct real roots `x` of `f` with `g(x) > 0` plus the
number of distinct roots `β ∈ R[i]` with `Im β > 0` and `g(β) ≠ 0`, `sigNeg Her(f, g)` is the
same with `g(x) < 0`, and the signature is the Tarski query `TaQ(g, f) = ∑ sign g(x)` over the
distinct real roots of `f` (Basu–Pollack–Roy, Theorem 4.57 and its proof, pp. 130–131). -/
theorem sigPos_sigNeg_hermiteMatrix (f g : R[X]) :
    sigPos (hermiteMatrix f g).toQuadraticForm' =
        (f.roots.toFinset.filter fun x => 0 < g.eval x).card +
          ((f.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots.toFinset.filter
            fun β => 0 < β.im ∧ aeval β g ≠ 0).card ∧
      sigNeg (hermiteMatrix f g).toQuadraticForm' =
        (f.roots.toFinset.filter fun x => g.eval x < 0).card +
          ((f.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots.toFinset.filter
            fun β => 0 < β.im ∧ aeval β g ≠ 0).card ∧
      (sigPos (hermiteMatrix f g).toQuadraticForm' : ℤ) -
          sigNeg (hermiteMatrix f g).toQuadraticForm' = tarskiQuery f g := sorry

/-- **4.3** All roots of `f` lie in `R` if and only if the Hankel form of the Newton sums
`v ↦ vᵀ Her(f, 1) v` is positive semidefinite (Bochnak–Coste–Roy, Corollary 6.2.7, p. 109). -/
theorem nonneg_hermiteMatrix_one_iff (f : R[X]) :
    (∀ v, 0 ≤ (hermiteMatrix f 1).toQuadraticForm' v) ↔
      Multiset.card f.roots = f.natDegree := sorry

/-- **4.3** `f` has `deg f` distinct roots in `R` if and only if the Hankel form of the Newton
sums is positive definite (Bochnak–Coste–Roy, Remark 6.2.9, p. 110). -/
theorem posDef_hermiteMatrix_one_iff (f : R[X]) :
    (hermiteMatrix f 1).toQuadraticForm'.PosDef ↔ f.roots.toFinset.card = f.natDegree := sorry

end RealClosed

end Polynomial

-- Supplier declarations of Layer 4.
#check @Algebra.trace_eq_matrix_trace
#check @charpoly_leftMulMatrix
#check @AdjoinRoot.minpoly_root
#check @Matrix.trace_eq_sum_roots_charpoly
#check @Matrix.det_vandermonde_ne_zero_iff
#check @QuadraticForm.sigPos_add_sigNeg_add_radical
#check @QuadraticForm.sigPos_add_finrank_le_of_nonpos
#check @Polynomial.tarskiQuery_eq_sum
#check @Polynomial.tarskiQuery_one_right

/-! ## Layer 5: Möbius transforms and Bernstein coefficients -/

namespace Polynomial

section CommRing

variable {R : Type*} [CommRing R]

/-- **5.1** The transform of `f` by the Möbius map `y ↦ (αy + β)/(γy + δ)`: the polynomial
`∑ᵢ fᵢ (αy + β)ⁱ (γy + δ)ⁿ⁻ⁱ`, `n = natDegree f`, which is `(γy + δ)ⁿ f((αy + β)/(γy + δ))`
wherever `γy + δ` is invertible. The instance `homographicTransform p 1 1 1 (-1)` over `ℝ` is the
transform `∑ cₖ (X + 1)ᵏ (X − 1)ⁿ⁻ᵏ` of the roadmap RouthHurwitzAndStablePolynomials, 4.1. -/
def homographicTransform (f : R[X]) (α β γ δ : R) : R[X] :=
  ∑ i ∈ Finset.range (f.natDegree + 1),
    C (f.coeff i) * (C α * X + C β) ^ i * (C γ * X + C δ) ^ (f.natDegree - i)

/-- **5.1** The *Descartes bound* `V_{a,b}(f)`: the number of sign variations of the coefficients
of `(1 + y)ⁿ f((a + by)/(1 + y))` (Basu–Pollack–Roy, Proposition 10.27, p. 361). -/
def intervalSignVariations [LinearOrder R] (f : R[X]) (a b : R) : ℕ :=
  (homographicTransform f b a 1 1).signVariations

end CommRing

section Field

variable {K : Type*} [Field K]

/-- **5.1** Evaluation of the Möbius transform. Proved here: API of `homographicTransform`. -/
theorem eval_homographicTransform (f : K[X]) (α β γ δ x : K) (hx : γ * x + δ ≠ 0) :
    (homographicTransform f α β γ δ).eval x =
      (γ * x + δ) ^ f.natDegree * f.eval ((α * x + β) / (γ * x + δ)) := by
  simp only [homographicTransform, eval_finsetSum, eval_mul, eval_C, eval_pow, eval_add, eval_X]
  rw [eval_eq_sum_range (p := f), Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i ≤ f.natDegree := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  have h : (γ * x + δ) ^ f.natDegree = (γ * x + δ) ^ i * (γ * x + δ) ^ (f.natDegree - i) := by
    rw [← pow_add, Nat.add_sub_cancel' hi']
  have hx' : x * γ + δ ≠ 0 := by rwa [mul_comm] at hx
  rw [div_pow, h]
  field_simp

/-- **5.1** The *Bernstein basis* of degree `n` for `[a, b]`:
`C(n, i) (X − a)ⁱ (b − X)ⁿ⁻ⁱ / (b − a)ⁿ` (Basu–Pollack–Roy, Notation 10.25, p. 361). -/
def bernsteinBasis (n : ℕ) (a b : K) (i : ℕ) : K[X] :=
  C ((n.choose i : K) / (b - a) ^ n) * (X - C a) ^ i * (C b - X) ^ (n - i)

/-- **5.1** For `a ≠ b` the Bernstein basis for `[a, b]` is Mathlib's `bernsteinPolynomial`
composed with `(X − a)/(b − a)`. Proved here: API of `bernsteinBasis`. -/
theorem bernsteinBasis_eq_comp (n : ℕ) {a b : K} (hab : a ≠ b) (i : ℕ) :
    bernsteinBasis n a b i =
      (bernsteinPolynomial K n i).comp (C (b - a)⁻¹ * (X - C a)) := by
  have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
  rcases lt_or_ge n i with h | h
  · simp [bernsteinBasis, bernsteinPolynomial, Nat.choose_eq_zero_of_lt h]
  · have h0 : (C (b - a)⁻¹ : K[X]) * C (b - a) = 1 := by
      rw [← C_mul, inv_mul_cancel₀ hba, C_1]
    have h1 : (1 : K[X]) - C (b - a)⁻¹ * (X - C a) = C (b - a)⁻¹ * (C b - X) := by
      rw [← h0, C_sub]
      ring
    have h2 : (C ((n.choose i : K) / (b - a) ^ n) : K[X]) =
        (n.choose i : K[X]) * (C (b - a)⁻¹ ^ i * C (b - a)⁻¹ ^ (n - i)) := by
      rw [← pow_add, Nat.add_sub_cancel' h, ← C_pow, inv_pow, div_eq_mul_inv, C_mul, C_eq_natCast]
    simp only [bernsteinBasis, bernsteinPolynomial, mul_comp, pow_comp, sub_comp, X_comp,
      one_comp, natCast_comp, h1, h2, mul_pow]
    ring

end Field

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **5.1** Over an ordered field and for `a ≠ b`, the Bernstein polynomials of degree `n` for
`[a, b]` are a basis of the polynomials of degree at most `n`: every such polynomial has exactly
one family of Bernstein coefficients (Basu–Pollack–Roy, Corollary 10.29, p. 362). -/
theorem existsUnique_eq_sum_bernsteinBasis {a b : K} (hab : a ≠ b) (n : ℕ) {f : K[X]}
    (hf : f.natDegree ≤ n) :
    ∃! c : Fin (n + 1) → K, f = ∑ i : Fin (n + 1), C (c i) * bernsteinBasis n a b i := sorry

/-- **5.2** For `a ≠ b`, in either order, `V_{a,b}(f)` is the number of sign variations of the
coefficients of `f` in the Bernstein basis of `[a, b]` (Basu–Pollack–Roy, Proposition 10.27,
p. 361). -/
theorem intervalSignVariations_eq_signVariations_of_eq_sum (f : K[X]) {a b : K} (hab : a ≠ b)
    (c : ℕ → K)
    (hc : f = ∑ i ∈ Finset.range (f.natDegree + 1), C (c i) * bernsteinBasis f.natDegree a b i) :
    intervalSignVariations f a b = ((List.range (f.natDegree + 1)).map c).signVariations :=
  sorry

/-- **5.2** For `a ≤ b`, the positive roots of `(1 + y)ⁿ f((a + by)/(1 + y))`, counted with
multiplicity, correspond to the roots of `f` in `(a, b)` (Basu–Pollack–Roy, proof of
Proposition 10.32, p. 362). -/
theorem countP_pos_roots_homographicTransform (f : K[X]) {a b : K} (hab : a ≤ b) :
    (homographicTransform f b a 1 1).roots.countP (0 < ·) =
      f.roots.countP (fun x => a < x ∧ x < b) := sorry

/-- **5.2** **Descartes' bound on an interval.** Over an ordered field and for `a ≤ b`, the number
of roots of `f` in `(a, b)`, counted with multiplicity, is at most `V_{a,b}(f)`
(Basu–Pollack–Roy, Proposition 10.32, p. 362). Derived here from
`countP_pos_roots_homographicTransform` and Mathlib's Descartes inequality. -/
theorem countP_roots_Ioo_le_intervalSignVariations (f : K[X]) {a b : K} (hab : a ≤ b) :
    f.roots.countP (fun x => a < x ∧ x < b) ≤ intervalSignVariations f a b := by
  rw [← countP_pos_roots_homographicTransform f hab]
  exact roots_countP_pos_le_signVariations _

end OrderedField

section LinearOrderedCommRing

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- **5.2** A strictly monotone ring homomorphism of linearly ordered commutative rings preserves
`V_{a,b}(f)`. -/
theorem intervalSignVariations_map {S : Type*} [CommRing S] [LinearOrder S] {φ : R →+* S}
    (hφ : StrictMono φ) (f : R[X]) (a b : R) :
    intervalSignVariations (f.map φ) (φ a) (φ b) = intervalSignVariations f a b := sorry

end LinearOrderedCommRing

section RealClosed

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]

/-- **5.2** Over a real closed field and for `a ≤ b`, `V_{a,b}(f)` is the number of roots of `f` in
`(a, b)`, counted with multiplicity, plus a nonnegative even number (Basu–Pollack–Roy,
Proposition 10.32, p. 362). Derived here from `countP_pos_roots_homographicTransform` and
`exists_signVariations_eq_countP_pos_add_two_mul`. -/
theorem exists_intervalSignVariations_eq_countP_add_two_mul (f : R[X]) {a b : R} (hab : a ≤ b) :
    ∃ k : ℕ, intervalSignVariations f a b = f.roots.countP (fun x => a < x ∧ x < b) + 2 * k := by
  rw [← countP_pos_roots_homographicTransform f hab]
  exact exists_signVariations_eq_countP_pos_add_two_mul _

end RealClosed

end Polynomial

-- Supplier declarations of Layer 5.
#check @Polynomial.eval_homogenize
#check @bernsteinPolynomial

/-! ## Layer 6: the theorem of three circles -/

namespace Polynomial

section Normal

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- **6.1** A *normal* polynomial (Basu–Pollack–Roy, p. 47): positive leading coefficient,
nonnegative coefficients `aᵢ` with `aₖ aₖ₊₂ ≤ aₖ₊₁²`, and no zero coefficient between two nonzero
ones. -/
def IsNormal (p : R[X]) : Prop :=
  0 < p.leadingCoeff ∧ (∀ i, 0 ≤ p.coeff i) ∧
    (∀ k, p.coeff k * p.coeff (k + 2) ≤ p.coeff (k + 1) ^ 2) ∧
    ∀ i j h, i < j → j < h → p.coeff i ≠ 0 → p.coeff h ≠ 0 → p.coeff j ≠ 0

variable [IsStrictOrderedRing R]

/-- **6.1** The product of two normal polynomials is normal (Basu–Pollack–Roy, Lemma 2.43,
p. 48). -/
theorem IsNormal.mul {p q : R[X]} (hp : IsNormal p) (hq : IsNormal q) : IsNormal (p * q) :=
  sorry

/-- **6.1** If `A` is normal and `x > 0`, then `(X − x) A` has exactly one sign variation
(Basu–Pollack–Roy, Proposition 2.44, p. 49). -/
theorem IsNormal.signVariations_X_sub_C_mul {A : R[X]} (hA : IsNormal A) {x : R} (hx : 0 < x) :
    ((X - C x) * A).signVariations = 1 := sorry

end Normal

section RealClosed

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]

/-- **6.1** The closed sector `B = {z ∈ R[i] : Re z ≤ 0, (Im z)² ≤ 3 (Re z)²}` about the negative
real axis (Basu–Pollack–Roy, Proposition 2.40, p. 48). -/
def sector : Set (QuadraticAlgebra R (-1) 0) := {z | z.re ≤ 0 ∧ z.im ^ 2 ≤ 3 * z.re ^ 2}

/-- **6.1** If all roots of `T` in `R[i]` have nonpositive real part, `T` has no sign variation
(Basu–Pollack–Roy, Proposition 2.39, p. 47). -/
theorem signVariations_eq_zero_of_forall_re_nonpos {T : R[X]}
    (h : ∀ z ∈ (T.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots, z.re ≤ 0) :
    T.signVariations = 0 := sorry

/-- **6.1** A monic polynomial all of whose roots in `R[i]` lie in the sector `B` is normal
(Basu–Pollack–Roy, Proposition 2.40, p. 48). -/
theorem isNormal_of_forall_mem_sector {T : R[X]} (hT : T.Monic)
    (h : ∀ z ∈ (T.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots, z ∈ sector) :
    IsNormal T := sorry

open scoped Classical in
/-- **6.1** If all roots of `T` in `R[i]` except at most one, counted with multiplicity, lie in
the sector `B`, then `Var(T)` is the number of roots outside `B` (Basu–Pollack–Roy,
Propositions 2.40 and 2.44, pp. 48–49). -/
theorem signVariations_eq_countP_not_mem_sector {T : R[X]}
    (h : (T.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots.countP (· ∉ sector) ≤ 1) :
    T.signVariations =
      (T.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots.countP (· ∉ sector) := sorry

/-- **6.2** The closed disc in `R[i]` with diameter `[a, b]`. -/
def diameterDisc (a b : R) : Set (QuadraticAlgebra R (-1) 0) :=
  {z | (z.re - (a + b) / 2) ^ 2 + z.im ^ 2 ≤ ((b - a) / 2) ^ 2}

/-- **6.2** The union of the two closed discs of radius `(b − a)/√3` centred at
`(a + b)/2 ± (b − a)/(2√3) i`, whose boundary circles circumscribe the two equilateral triangles
on `[a, b]`; `√3` is the positive square root of `3` in `R`. -/
def circumscribedDiscs (a b : R) : Set (QuadraticAlgebra R (-1) 0) :=
  {z | ∃ s : R, 0 < s ∧ s ^ 2 = 3 ∧
    ((z.re - (a + b) / 2) ^ 2 + (z.im - (b - a) / (2 * s)) ^ 2 ≤ (b - a) ^ 2 / 3 ∨
      (z.re - (a + b) / 2) ^ 2 + (z.im + (b - a) / (2 * s)) ^ 2 ≤ (b - a) ^ 2 / 3)}

/-- **6.2** **Theorem of three circles, first part.** If `f` has no root in the closed disc of
`R[i]` with diameter `[a, b]`, then `V_{a,b}(f) = 0` (Basu–Pollack–Roy, Theorem 10.44, p. 371,
for `a < b`; the disc and `V_{a,b}` are symmetric in `a, b`). -/
theorem intervalSignVariations_eq_zero_of_diameterDisc {f : R[X]} {a b : R}
    (h : ∀ z ∈ (f.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots, z ∉ diameterDisc a b) :
    intervalSignVariations f a b = 0 := sorry

/-- **6.2** **Theorem of three circles, second part.** If `f` is squarefree, `f(a) f(b) ≠ 0` and
exactly one root of `f` in `R[i]` lies in the two circumscribed discs, then `V_{a,b}(f) = 1`
(Basu–Pollack–Roy, Theorem 10.44, p. 371, for `a < b`, where the condition on the endpoints is
missing). -/
theorem intervalSignVariations_eq_one_of_circumscribedDiscs {f : R[X]} (hf : Squarefree f)
    {a b : R} (ha : f.eval a ≠ 0) (hb : f.eval b ≠ 0)
    (h : ∃! z, z ∈ (f.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots ∧
      z ∈ circumscribedDiscs a b) :
    intervalSignVariations f a b = 1 := sorry

/-- **6.3** **Short intervals.** If `f` is squarefree, `a ≤ b`, and `2(b − a)` is smaller than
the distance between any two distinct roots of `f` in `R[i]`, then `V_{a,b}(f) ≤ 1` and
`V_{a,b}(f)` is the number of roots of `f` in `(a, b)` (Basu–Pollack–Roy, Remark 10.46,
p. 372). -/
theorem intervalSignVariations_eq_countP_of_separated {f : R[X]} (hf : Squarefree f)
    {a b : R} (hab : a ≤ b)
    (hsep : ∀ z ∈ (f.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots,
      ∀ w ∈ (f.map (algebraMap R (QuadraticAlgebra R (-1) 0))).roots, z ≠ w →
        4 * (b - a) ^ 2 < (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2) :
    intervalSignVariations f a b ≤ 1 ∧
      intervalSignVariations f a b = f.roots.countP (fun x => a < x ∧ x < b) := sorry

end RealClosed

/-- **6.4** **Termination of Descartes' method.** For a squarefree `f` over an archimedean ordered
field and `a < b`, there is `N` such that every interval
`[a + k(b − a)/2ᴺ, a + (k + 1)(b − a)/2ᴺ]`, `k < 2ᴺ`, has `V ≤ 1` (Basu–Pollack–Roy,
Remark 10.46, p. 372, and Algorithm 10.4 with its proof of correctness, pp. 373–374). -/
theorem exists_forall_intervalSignVariations_le_one {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [Archimedean K] {f : K[X]} (hf : Squarefree f) {a b : K}
    (hab : a < b) :
    ∃ N : ℕ, ∀ k : ℕ, k < 2 ^ N →
      intervalSignVariations f (a + k * (b - a) / 2 ^ N) (a + (k + 1) * (b - a) / 2 ^ N) ≤ 1 :=
  sorry

end Polynomial

-- Supplier declaration of Layer 6.
#check @ConditionallyCompleteLinearOrderedField.inducedOrderRingHom

/-! ## Layer 7: Vincent's theorem -/

namespace Polynomial

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K]

/-- **7.1** **Vincent's theorem.** Let `f` be squarefree over an archimedean ordered field and
let `c` be a simple continued fraction over `K` all of whose partial denominators are at least
`1`, with numerators `pₘ` and denominators `qₘ` of its convergents. For all large `m` the
transform `(qₘ₊₁y + qₘ)ⁿ f((pₘ₊₁y + pₘ)/(qₘ₊₁y + qₘ))` has at most one sign variation (Mignotte,
Theorem 5.6, pp. 202–204, and Akritas, Theorem 7.3.8, p. 366, for positive integers as partial
denominators). -/
theorem vincent {f : K[X]} (hf : Squarefree f) (c : SimpContFract K)
    (hc : ∀ n b, (c : GenContFract K).partDens.get? n = some b → 1 ≤ b) :
    ∃ M, ∀ m ≥ M,
      (homographicTransform f ((c : GenContFract K).nums (m + 1)) ((c : GenContFract K).nums m)
        ((c : GenContFract K).dens (m + 1)) ((c : GenContFract K).dens m)).signVariations ≤ 1 :=
  sorry

/-- **7.1** Under the hypotheses of `vincent`, for all large `m` the open interval between the
consecutive convergents `pₘ/qₘ` and `pₘ₊₁/qₘ₊₁` contains at most one root of `f`, counted with
multiplicity. -/
theorem countP_roots_between_convs_le_one {f : K[X]} (hf : Squarefree f) (c : SimpContFract K)
    (hc : ∀ n b, (c : GenContFract K).partDens.get? n = some b → 1 ≤ b) :
    ∃ M, ∀ m ≥ M, f.roots.countP (fun x =>
      min ((c : GenContFract K).convs m) ((c : GenContFract K).convs (m + 1)) < x ∧
        x < max ((c : GenContFract K).convs m) ((c : GenContFract K).convs (m + 1))) ≤ 1 :=
  sorry

end Polynomial

-- Supplier declarations of Layer 7.
#check @List.signVariations_reverse
#check @SimpContFract.determinant
#check @GenContFract.of_one_le_get?_partDen
#check @GenContFract.nums_stable_of_terminated
#check @GenContFract.dens_stable_of_terminated

end TauCetiRoadmap.RealRootCountingAndIsolation

end
