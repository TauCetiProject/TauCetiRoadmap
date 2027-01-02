module

public import Mathlib

/-!
# C_i fields and Artin's conjecture for almost all primes: suggested signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification.

The file pins forms and their common nontrivial zeros, the properties `C_i(d)` and `C_i` for
systems, QuadraticFormInvariantsPartII's `IsCi` (restated, since another roadmap's module cannot be
imported), the headline theorems of Layer 0 (Chevalley–Warning, algebraic extensions and Tsen–Lang
for systems, norms), the theorems of Layer 1 (approximate zeros of forms, power series fields,
Lang's theorem for `W(k)`), and the theorems of Ax–Kochen in Layer 2 with Terjanian's form.

Greenberg's approximation theorem itself is GeometricMotivicIntegration §1.1 (its `greenberg` is
the case `k⟦t⟧`).

Declarations marked *corollary* follow in a few lines from the declarations they name; they are
kept for readability and are not separate targets.

Some sections are stated in `README.md` only:
- 2.1, the sentences `σ(d, n)`, need a coding of the general form as a ring formula;
- 2.4 needs PadicallyClosedFields' carriers.

Suggested homes: `TauCeti/FieldTheory/QuasiAlgebraicallyClosed.lean`,
`TauCeti/RingTheory/DiscreteValuationRing/ApproximateZeros.lean`,
`TauCeti/NumberTheory/Padics/ArtinConjecture.lean`.
-/

@[expose] public section

namespace TauCetiRoadmap.CiFieldsAndArtinsConjecture

open MvPolynomial

/-! ## Layer 0: C_i fields -/

section Layer0

/-- **0.1** Every family of forms over `K` of degrees `d j` in `n` variables has a common nontrivial
zero. The zero polynomial is a form of every degree. -/
def HasCommonZeros (K : Type*) [Field K] {r : ℕ} (d : Fin r → ℕ) (n : ℕ) : Prop :=
  ∀ f : Fin r → MvPolynomial (Fin n) K, (∀ j, (f j).IsHomogeneous (d j)) →
    ∃ x : Fin n → K, x ≠ 0 ∧ ∀ j, eval x (f j) = 0

/-- **0.1** QuadraticFormInvariantsPartII's `IsCi` (its §5.1), restated with the same argument
order so that the headlines here can be stated: every form of degree `d ≥ 1` in more than `d ^ i`
variables has a nontrivial zero. Its API (monotonicity, `C_0`, Lang–Nagata, algebraic extensions,
Tsen–Lang) is that roadmap's. -/
def IsCi (i : ℕ) (K : Type*) [Field K] : Prop :=
  ∀ (N d : ℕ) (f : MvPolynomial (Fin N) K), 0 < d → f.IsHomogeneous d → d ^ i < N →
    ∃ x : Fin N → K, x ≠ 0 ∧ eval x f = 0

/-- **0.1** Lang's `C_i(d)`: every form of degree `d` in more than `d ^ i` variables has a
nontrivial zero. -/
def IsCiOfDegree (i d : ℕ) (K : Type*) [Field K] : Prop :=
  ∀ n, d ^ i < n → HasCommonZeros K ![d] n

/-- **0.1** `K` is `C_i` for systems: forms of degrees `d j ≥ 1` in more than `∑ j, d j ^ i`
variables have a common nontrivial zero. -/
def IsCiForSystems (i : ℕ) (K : Type*) [Field K] : Prop :=
  ∀ (r : ℕ) (d : Fin r → ℕ), (∀ j, 0 < d j) → ∀ n, ∑ j, d j ^ i < n → HasCommonZeros K d n

variable {K : Type*} [Field K]

/-- **0.1** `C_i` is `C_i(d)` for every `d ≥ 1`. Corollary: unfolding the definitions. -/
theorem isCi_iff_forall_isCiOfDegree {i : ℕ} : IsCi i K ↔ ∀ d, 0 < d → IsCiOfDegree i d K :=
  sorry

/-- **0.1** The case of one form. Corollary: the case `r = 1` of the definition. -/
theorem IsCiForSystems.isCi {i : ℕ} (h : IsCiForSystems i K) : IsCi i K :=
  sorry

/-- **0.1** Algebraically closed fields are `C_0` for systems. Corollary: the projective dimension
theorem of QuadraticFormInvariantsPartII §5.2, since `∑ j, d j ^ 0 = r`. -/
theorem isCiForSystems_zero_of_isAlgClosed [IsAlgClosed K] : IsCiForSystems 0 K :=
  sorry

/-- **0.2** Chevalley–Warning: a finite field is `C_1` for systems (Fried–Jarden Prop. 21.2.4),
from Mathlib's `char_dvd_card_solutions_of_sum_lt`. -/
theorem isCiForSystems_one_of_finite [Finite K] : IsCiForSystems 1 K :=
  sorry

/-- **0.3** An algebraic extension of a field that is `C_i` for systems is `C_i` for systems
(Fried–Jarden Prop. 21.2.12, Part B). -/
theorem IsCiForSystems.of_isAlgebraic {L : Type*} [Field L] [Algebra K L]
    [Algebra.IsAlgebraic K L] {i : ℕ} (h : IsCiForSystems i K) : IsCiForSystems i L :=
  sorry

/-- **0.3** Over a `C_1` field, norms from finite extensions are onto (Serre II.3.2 Prop. 8(b)). -/
theorem IsCi.exists_norm_eq {L : Type*} [Field L] [Algebra K L] [FiniteDimensional K L]
    (h : IsCi 1 K) (a : K) (ha : a ≠ 0) : ∃ x : L, Algebra.norm K x = a :=
  sorry

/-- **0.4** The Tsen–Lang theorem for systems: an extension of transcendence degree `j` of a field
that is `C_i` for systems is `C_{i+j}` for systems. -/
theorem IsCiForSystems.of_isTranscendenceBasis {L : Type*} [Field L] [Algebra K L] {i j : ℕ}
    (h : IsCiForSystems i K) {x : Fin j → L} (hx : IsTranscendenceBasis K x) :
    IsCiForSystems (i + j) L :=
  sorry

end Layer0

/-! ## Layer 1: complete discretely valued fields -/

section Layer1

/-- **1.1** Over a complete discrete valuation ring with uniformizer `t`, polynomials with a common
zero modulo every `t ^ ν` that has a unit coordinate have a common zero with a unit coordinate
(from GeometricMotivicIntegration's Greenberg theorem, Greenberg Thm. 1). -/
theorem exists_isUnit_eval_eq_zero_of_forall_pow (R : Type*) [CommRing R] [IsDomain R]
    [IsDiscreteValuationRing R] [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    {t : R} (ht : Irreducible t) {r n : ℕ} (F : Fin r → MvPolynomial (Fin n) R)
    (h : ∀ ν, ∃ x : Fin n → R, (∀ j, eval x (F j) ∈ Ideal.span {t ^ ν}) ∧ ∃ m, IsUnit (x m)) :
    ∃ y : Fin n → R, (∀ j, eval y (F j) = 0) ∧ ∃ m, IsUnit (y m) :=
  sorry

/-- **1.2** Greenberg Thm. 2: if `k` is `C_i`, then `k((t))` is `C_{i+1}`. -/
theorem IsCi.laurentSeries {k : Type*} [Field k] {i : ℕ} (h : IsCi i k) :
    IsCi (i + 1) (LaurentSeries k) :=
  sorry

/-- **1.2** The same for systems. -/
theorem IsCiForSystems.laurentSeries {k : Type*} [Field k] {i : ℕ} (h : IsCiForSystems i k) :
    IsCiForSystems (i + 1) (LaurentSeries k) :=
  sorry

/-- **1.2** `𝔽_p((t))` is `C_2` for systems. Corollary: `isCiForSystems_one_of_finite` and
`IsCiForSystems.laurentSeries`. -/
theorem isCiForSystems_two_laurentSeries_zmod (p : ℕ) [Fact p.Prime] :
    IsCiForSystems 2 (LaurentSeries (ZMod p)) :=
  sorry

/-- **1.3** Lang's theorem: for `k` algebraically closed of characteristic `p`, the fraction field
of the Witt vectors `W(k)` is `C_1` (Serre II.3.3(c); Greenberg Note 1). -/
theorem isCi_one_fractionRing_wittVector (p : ℕ) [Fact p.Prime] (k : Type*) [Field k]
    [CharP k p] [IsAlgClosed k] : IsCi 1 (FractionRing (WittVector p k)) :=
  sorry

end Layer1

/-! ## Layer 2: Artin's conjecture for almost all primes -/

section Layer2

/-- **2.2** Ax–Kochen I, Thm. 5: for degrees `d j ≥ 1` there is a finite set of primes outside which
every system of forms over `ℚ_p` of these degrees in more than `∑ j, d j ^ 2` variables has a common
nontrivial zero. -/
theorem exists_finset_hasCommonZeros_padic {r : ℕ} (d : Fin r → ℕ) (hd : ∀ j, 0 < d j) :
    ∃ A : Finset ℕ, ∀ (p : ℕ) [Fact p.Prime], p ∉ A →
      ∀ n, ∑ j, d j ^ 2 < n → HasCommonZeros ℚ_[p] d n :=
  sorry

/-- **2.2** The case of one form: `ℚ_p` is `C_2(d)` for almost all `p`. Corollary:
`exists_finset_hasCommonZeros_padic` for `![d]`. -/
theorem exists_finset_isCiOfDegree_padic (d : ℕ) (hd : 0 < d) :
    ∃ A : Finset ℕ, ∀ (p : ℕ) [Fact p.Prime], p ∉ A → IsCiOfDegree 2 d ℚ_[p] :=
  sorry

/-- **2.2** Over a number field `k`, the completions of `k` at all but finitely many finite places
are `C_2` for systems of degrees `d` (LogicAndDefinabilityInNumberTheory §1.5(a)). -/
theorem exists_finset_hasCommonZeros_adicCompletion (k : Type*) [Field k] [NumberField k]
    {r : ℕ} (d : Fin r → ℕ) (hd : ∀ j, 0 < d j) :
    ∃ S : Finset (IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers k)),
      ∀ v ∉ S, ∀ n, ∑ j, d j ^ 2 < n → HasCommonZeros (v.adicCompletion k) d n :=
  sorry

/-- **2.3** Ax–Kochen I, Thm. 1: for polynomials over `ℤ`, at almost all primes every common zero
modulo `p` lifts to a common zero in `ℤ_p`. -/
theorem exists_finset_lift_zmod {r n : ℕ} (f : Fin r → MvPolynomial (Fin n) ℤ) :
    ∃ B : Finset ℕ, ∀ (p : ℕ) [Fact p.Prime], p ∉ B → ∀ ξ : Fin n → ZMod p,
      (∀ j, eval ξ (map (Int.castRingHom (ZMod p)) (f j)) = 0) →
      ∃ x : Fin n → ℤ_[p], (∀ j, eval x (map (Int.castRingHom ℤ_[p]) (f j)) = 0) ∧
        ∀ m, PadicInt.toZMod (x m) = ξ m :=
  sorry

/-- **2.3** Lang's conjecture (Ax–Kochen I, Cor. to Thm. 1): polynomials over `ℤ` without constant
term, of total degrees summing to less than the number of variables, have a common nontrivial zero
in `ℚ_p` for almost all `p`. -/
theorem exists_finset_exists_ne_zero_padic {r n : ℕ} (f : Fin r → MvPolynomial (Fin n) ℤ)
    (h0 : ∀ j, constantCoeff (f j) = 0) (hdeg : ∑ j, (f j).totalDegree < n) :
    ∃ B : Finset ℕ, ∀ (p : ℕ) [Fact p.Prime], p ∉ B →
      ∃ x : Fin n → ℚ_[p], x ≠ 0 ∧ ∀ j, eval x (map (Int.castRingHom ℚ_[p]) (f j)) = 0 :=
  sorry

/-- **2.5** Ax–Kochen III, Thm. 9: the exceptional primes of Artin's conjecture in degree `d` are
the prime divisors of `q d`, for a computable `q`. -/
theorem exists_computable_exceptional :
    ∃ q : ℕ → ℕ, Computable q ∧ ∀ d, 0 < d → 0 < q d ∧
      ∀ (p : ℕ) [Fact p.Prime], (¬ IsCiOfDegree 2 d ℚ_[p] ↔ p ∣ q d) :=
  sorry

/-- **2.5, Check** Terjanian's ternary quartic `G`. -/
noncomputable def terjanianG : MvPolynomial (Fin 3) ℤ :=
  X 0 ^ 4 + X 1 ^ 4 + X 2 ^ 4 - (X 0 ^ 2 * X 1 ^ 2 + X 0 ^ 2 * X 2 ^ 2 + X 1 ^ 2 * X 2 ^ 2) -
    X 0 * X 1 * X 2 * (X 0 + X 1 + X 2)

/-- **2.5, Check** Terjanian's form in `18` variables: `G` on three blocks, plus `4·G` on three
more. -/
noncomputable def terjanianForm : MvPolynomial (Fin 18) ℤ :=
  ∑ k : Fin 6, C (if k.val < 3 then 1 else 4) *
    rename (fun i : Fin 3 => (⟨3 * k.val + i.val, by omega⟩ : Fin 18)) terjanianG

/-- **2.5, Check** Terjanian's form is a quartic. -/
theorem terjanianForm_isHomogeneous : terjanianForm.IsHomogeneous 4 :=
  sorry

/-- **2.5, Check** Terjanian: the form has no nontrivial zero over `ℚ₂`, so `ℚ₂` is not `C_2(4)`. -/
theorem terjanianForm_eval_eq_zero (x : Fin 18 → ℚ_[2])
    (hx : eval x (map (Int.castRingHom ℚ_[2]) terjanianForm) = 0) : x = 0 :=
  sorry

/-- **2.5, Check** Hence the exceptional set in degree `4` contains `2`. Corollary:
`terjanianForm_isHomogeneous` and `terjanianForm_eval_eq_zero`. -/
theorem not_isCiOfDegree_padic_two_four : ¬ IsCiOfDegree 2 4 ℚ_[2] :=
  sorry

end Layer2

end TauCetiRoadmap.CiFieldsAndArtinsConjecture
