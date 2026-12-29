import Mathlib
import TauCeti.RingTheory.WordSeries.Basic
import TauCeti.RingTheory.WordSeries.Filtration
import TauCeti.RingTheory.WordSeries.PowerSeries

/-!
# Rational and algebraic series in noncommuting variables: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each target with `sorry`: units and the
geometric series of word series (§1.1); polynomials, support, characteristic series and the Hadamard
product (§1.2); the finite fibres of the content map and the abelianization (§1.3); rational series
(§1.4); linear representations, recognizable series, deterministic automata and the Hankel criterion
(§1.5); matrices of word series with a unit constant matrix and the rationality of the solutions of
their linear systems (§1.6); Schützenberger's theorem with its finite-alphabet hypothesis, the
infinite-alphabet counterexample, the characteristic series of regular languages and rational
supports over finite rings and over `ℚ` (§1.7); proper algebraic systems and algebraic series
(§§2.1–2.2); the grammar of a system over `ℕ`, change of coefficients and unambiguous languages
(§2.3); the free-group identity language (§2.4); the Jacobian criterion (§2.5); the abelianization
of algebraic series (§2.6) and rational ⊙ algebraic (§2.7); the specialization at `1` of an
algebraic series (§3.1), Laurent specialization (§3.2), noncommutative diagonals (§3.3), constant
terms of powers and the diagonal as a noncommutative diagonal (§3.4).

Not stated here: the subalgebra of algebraic series of §2.2 (its closure properties are stated); the
explicit system of §2.4 (its consequence is stated).

Copies: `MvIsRational` and `SequencesIsRational` are verbatim copies of
HadamardProductsAndDFiniteSeries §2.3 (`MvPowerSeries.IsRational`) and
ClassicalArithmeticCompletion §2.26 (`Sequences.IsRational`); `diagonalTwo` is the two-variable
case of `MvPowerSeries.diagonal` of HadamardProductsAndDFiniteSeries §1.2. Definitions carry no
`sorry`.
-/

noncomputable section

open scoped Polynomial PowerSeries LaurentSeries RatFunc

namespace TauCetiRoadmap.NoncommutativeRationalAndAlgebraicSeries

open Classical Matrix

/-! ## Layer 1: series in noncommuting variables -/

namespace WordSeries

open TauCeti TauCeti.WordSeries

variable {ι R : Type*}

/-- 1.1: a word series is a unit exactly when its constant coefficient is. -/
theorem isUnit_iff_isUnit_constantCoeff [Ring R] {f : TauCeti.WordSeries ι R} :
    IsUnit f ↔ IsUnit (constantCoeff f) := by
  sorry

/-- 1.1: the geometric series: `(1 - f)⁻¹ = ∑ fⁿ` for `f` without constant term. -/
theorem inverse_one_sub [Ring R] {f : TauCeti.WordSeries ι R} (hf : constantCoeff f = 0) :
    Ring.inverse (1 - f) =
      mk fun w => ∑ n ∈ Finset.range (w.toList.length + 1), coeff w (f ^ n) := by
  sorry

/-- 1.2: noncommutative polynomials as word series. -/
def ofFreeAlgebra (R ι : Type*) [CommSemiring R] :
    FreeAlgebra R ι →ₐ[R] TauCeti.WordSeries ι R :=
  FreeAlgebra.lift R TauCeti.WordSeries.X

/-- 1.2: the coefficients of a polynomial are its coordinates in the word basis. -/
theorem coeff_ofFreeAlgebra [CommSemiring R] (p : FreeAlgebra R ι) (w : FreeMonoid ι) :
    coeff w (ofFreeAlgebra R ι p) = (FreeAlgebra.basisFreeMonoid R ι).repr p w := by
  sorry

/-- 1.2: the polynomials are the word series of finite support. -/
theorem mem_range_ofFreeAlgebra_iff [CommSemiring R] {f : TauCeti.WordSeries ι R} :
    f ∈ (ofFreeAlgebra R ι).range ↔ (Function.support fun w => coeff w f).Finite := by
  sorry

/-- 1.2: the support, a language. -/
def support [Zero R] (f : TauCeti.WordSeries ι R) : Language ι :=
  ({l | coeff (FreeMonoid.ofList l) f ≠ 0} : Set (List ι))

/-- 1.2: the characteristic series of a language. -/
def ofLanguage (R : Type*) [Zero R] [One R] (L : Language ι) : TauCeti.WordSeries ι R :=
  mk fun w => if w.toList ∈ L then 1 else 0

/-- 1.2: over a nontrivial semiring, the support of a characteristic series is the language. -/
theorem support_ofLanguage [Semiring R] [Nontrivial R] (L : Language ι) :
    support (ofLanguage R L) = L := by
  sorry

/-- 1.2: the Hadamard product of word series. -/
def hadamard [Mul R] (f g : TauCeti.WordSeries ι R) : TauCeti.WordSeries ι R :=
  mk fun w => coeff w f * coeff w g

/-- 1.2: the Hadamard product of characteristic series is the characteristic series of the
intersection: a sanity check of the two definitions. -/
theorem hadamard_ofLanguage [Semiring R] (L M : Language ι) :
    hadamard (ofLanguage R L) (ofLanguage R M) = ofLanguage R (L ⊓ M) := by
  ext x
  simp only [hadamard, ofLanguage, Language.mem_inf, coeff_mk]
  split_ifs <;> simp_all

/-- 1.3: the content of a word: the number of occurrences of each letter. -/
def content (ι : Type*) : FreeMonoid ι →* Multiplicative (ι →₀ ℕ) :=
  FreeMonoid.lift fun i => Multiplicative.ofAdd (Finsupp.single i 1)

/-- 1.3: each fibre of the content map is finite, of multinomial size, over every alphabet. -/
theorem ncard_content_fibre (n : ι →₀ ℕ) :
    {w : FreeMonoid ι | content ι w = Multiplicative.ofAdd n}.Finite ∧
      {w : FreeMonoid ι | content ι w = Multiplicative.ofAdd n}.ncard = n.multinomial := by
  sorry

/-- 1.3: the abelianization: the coefficient of `xⁿ` is the sum of the coefficients of the words
of content `n`. -/
def abelianize [CommSemiring R] (f : TauCeti.WordSeries ι R) : MvPowerSeries ι R :=
  fun n => ∑ᶠ (w : FreeMonoid ι) (_ : content ι w = Multiplicative.ofAdd n), coeff w f

/-- 1.3: the abelianization is an `R`-algebra homomorphism sending each letter to its
variable. -/
theorem exists_algHom_abelianize [CommSemiring R] :
    ∃ φ : TauCeti.WordSeries ι R →ₐ[R] MvPowerSeries ι R,
      (∀ f, φ f = abelianize f) ∧ ∀ i, φ (TauCeti.WordSeries.X i) = MvPowerSeries.X i := by
  sorry

/-- 1.3: the abelianization of a polynomial is the commutative image of the polynomial. -/
theorem abelianize_ofFreeAlgebra [CommSemiring R] (p : FreeAlgebra R ι) :
    abelianize (ofFreeAlgebra R ι p) =
      ((FreeAlgebra.lift R (MvPolynomial.X : ι → MvPolynomial ι R) p : MvPolynomial ι R) :
        MvPowerSeries ι R) := by
  sorry

/-- 1.3: the abelianization commutes with inverses. -/
theorem abelianize_inverse [CommRing R] (f : TauCeti.WordSeries ι R) :
    abelianize (Ring.inverse f) = Ring.inverse (abelianize f) := by
  sorry

/-- 1.4: the rational series: the smallest subalgebra containing the polynomials and closed
under inverses (Mathlib's `Ring.inverse`, `0` off the units). -/
def rationalSubalgebra (R ι : Type*) [CommRing R] : Subalgebra R (TauCeti.WordSeries ι R) :=
  sInf {A | (ofFreeAlgebra R ι).range ≤ A ∧ ∀ f ∈ A, Ring.inverse f ∈ A}

/-- 1.4: rationality of a word series. -/
def IsRational [CommRing R] (f : TauCeti.WordSeries ι R) : Prop :=
  f ∈ rationalSubalgebra R ι

/-- 1.4: the rational series are generated by the letters under the algebra operations and
inverses. -/
theorem rationalSubalgebra_eq [CommRing R] :
    rationalSubalgebra R ι =
      sInf {A | (∀ i, TauCeti.WordSeries.X i ∈ A) ∧ ∀ f ∈ A, Ring.inverse f ∈ A} := by
  sorry

/-- 1.4: a rational series involves finitely many letters. -/
theorem IsRational.exists_finset [CommRing R] {f : TauCeti.WordSeries ι R} (hf : IsRational f) :
    ∃ s : Finset ι, ∀ w, coeff w f ≠ 0 → ∀ i ∈ w.toList, i ∈ s := by
  sorry

/-- Verbatim copy of `MvPowerSeries.IsRational` of HadamardProductsAndDFiniteSeries §2.3. -/
def MvIsRational {σ K : Type*} [Field K] (F : MvPowerSeries σ K) : Prop :=
  ∃ P Q : MvPolynomial σ K, Q ≠ 0 ∧ (Q : MvPowerSeries σ K) * F = P

/-- Verbatim copy of `Sequences.IsRational` of ClassicalArithmeticCompletion §2.26. -/
def SequencesIsRational {K : Type*} [Field K] (f : PowerSeries K) : Prop :=
  ∃ P Q : Polynomial K, Q.coeff 0 ≠ 0 ∧ f * (Q : PowerSeries K) = (P : PowerSeries K)

/-- 1.4: over a field, the abelianization of a rational series is rational. -/
theorem IsRational.abelianize {K : Type*} [Field K] {f : TauCeti.WordSeries ι K}
    (hf : IsRational f) : MvIsRational (abelianize f) := by
  sorry

/-- 1.4: over one letter, rationality is that of the power series. -/
theorem isRational_powerSeriesEquiv_iff {K : Type*} [Field K] [Unique ι] (g : PowerSeries K) :
    IsRational (powerSeriesEquiv (ι := ι) g) ↔ SequencesIsRational g := by
  sorry

/-- 1.5: a linear representation with a finite type of states. -/
structure LinearRepresentation (ι R σ : Type*) [Semiring R] [Fintype σ] [DecidableEq σ] where
  /-- the transition matrices -/
  μ : FreeMonoid ι →* Matrix σ σ R
  /-- the initial row vector -/
  row : σ → R
  /-- the final column vector -/
  col : σ → R

/-- 1.5: the series `∑_w (λ μ(w) γ) w` of a representation. -/
def LinearRepresentation.toSeries {σ : Type*} [CommSemiring R] [Fintype σ] [DecidableEq σ]
    (L : LinearRepresentation ι R σ) : TauCeti.WordSeries ι R :=
  TauCeti.WordSeries.mk fun w => L.row ⬝ᵥ (L.μ w *ᵥ L.col)

/-- 1.5: recognizable series: those of some linear representation. -/
def IsRecognizable [CommRing R] (f : TauCeti.WordSeries ι R) : Prop :=
  ∃ (σ : Type) (_ : Fintype σ) (_ : DecidableEq σ) (L : LinearRepresentation ι R σ),
    L.toSeries = f

/-- 1.5: a representation constraining only the nonempty words suffices. -/
theorem isRecognizable_iff_forall_ne_one [CommRing R] {f : TauCeti.WordSeries ι R} :
    IsRecognizable f ↔ ∃ (σ : Type) (_ : Fintype σ) (_ : DecidableEq σ)
      (L : LinearRepresentation ι R σ), ∀ w ≠ 1, coeff w L.toSeries = coeff w f := by
  sorry

/-- 1.5: products of recognizable series are recognizable. -/
theorem IsRecognizable.mul [CommRing R] {f g : TauCeti.WordSeries ι R} (hf : IsRecognizable f)
    (hg : IsRecognizable g) : IsRecognizable (f * g) := by
  sorry

/-- 1.5: inverses of recognizable series are recognizable. -/
theorem IsRecognizable.inverse [CommRing R] {f : TauCeti.WordSeries ι R} (hf : IsRecognizable f) :
    IsRecognizable (Ring.inverse f) := by
  sorry

/-- 1.5: Hadamard products of recognizable series are recognizable. -/
theorem IsRecognizable.hadamard [CommRing R] {f g : TauCeti.WordSeries ι R}
    (hf : IsRecognizable f) (hg : IsRecognizable g) : IsRecognizable (hadamard f g) := by
  sorry

/-- 1.5: the transition matrices of a deterministic automaton represent the characteristic
series of its language, over every alphabet. -/
theorem isRecognizable_ofLanguage_of_isRegular [CommRing R] {L : Language ι}
    (hL : L.IsRegular) : IsRecognizable (ofLanguage R L) := by
  sorry

/-- 1.5: the left quotient `u⁻¹ f`, with coefficients `v ↦ ⟨f, u v⟩`. -/
def leftQuotient [Zero R] (u : FreeMonoid ι) (f : TauCeti.WordSeries ι R) :
    TauCeti.WordSeries ι R :=
  mk fun v => coeff (u * v) f

/-- 1.5: over a field, recognizable means a finite-dimensional span of left quotients. -/
theorem isRecognizable_iff_finiteDimensional {K : Type*} [Field K]
    {f : TauCeti.WordSeries ι K} :
    IsRecognizable f ↔
      FiniteDimensional K (Submodule.span K (Set.range fun u => leftQuotient u f)) := by
  sorry

/-- 1.5: over a field, a recognizable series has a representation whose number of states is the
dimension of the span of its left quotients. -/
theorem exists_linearRepresentation_card_eq_finrank {K : Type*} [Field K]
    {f : TauCeti.WordSeries ι K} (hf : IsRecognizable f) :
    ∃ (σ : Type) (_ : Fintype σ) (_ : DecidableEq σ) (L : LinearRepresentation ι K σ),
      L.toSeries = f ∧
        Fintype.card σ = Module.finrank K (Submodule.span K (Set.range fun u => leftQuotient u f)) := by
  sorry

/-- 1.6: a square matrix of word series is a unit exactly when its matrix of constant
coefficients is. -/
theorem isUnit_iff_isUnit_map_constantCoeff [Ring R] {n : Type*} [Fintype n] [DecidableEq n]
    {M : Matrix n n (TauCeti.WordSeries ι R)} :
    IsUnit M ↔ IsUnit (M.map constantCoeff) := by
  sorry

/-- 1.6: the inverse of a matrix of rational series with a unit constant matrix has rational
entries. -/
theorem isRational_inverse_apply [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    {M : Matrix n n (TauCeti.WordSeries ι R)} (hM : ∀ i j, IsRational (M i j))
    (hM₀ : IsUnit (M.map constantCoeff)) (i j : n) : IsRational (Ring.inverse M i j) := by
  sorry

/-- 1.6: the solution `B` of `B M = d` is rational when `M` and `d` are and the constant matrix
of `M` is a unit. -/
theorem isRational_of_vecMul_eq [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    {M : Matrix n n (TauCeti.WordSeries ι R)} {B d : n → TauCeti.WordSeries ι R}
    (hM : ∀ i j, IsRational (M i j)) (hM₀ : IsUnit (M.map constantCoeff))
    (hd : ∀ j, IsRational (d j)) (hB : B ᵥ* M = d) (j : n) : IsRational (B j) := by
  sorry

/-- 1.7: rational series are recognizable, over every alphabet. -/
theorem IsRational.isRecognizable [CommRing R] {f : TauCeti.WordSeries ι R}
    (hf : IsRational f) : IsRecognizable f := by
  sorry

/-- 1.7, **Schützenberger's theorem** over a finite alphabet. -/
theorem isRational_iff_isRecognizable [CommRing R] [Finite ι] {f : TauCeti.WordSeries ι R} :
    IsRational f ↔ IsRecognizable f := by
  sorry

/-- 1.7: over an infinite alphabet, `∑_i xᵢ` is recognizable but not rational. -/
theorem isRecognizable_and_not_isRational_sum_X [CommRing R] [Nontrivial R] [Infinite ι] :
    IsRecognizable (mk fun w : FreeMonoid ι => if w.toList.length = 1 then (1 : R) else 0) ∧
      ¬IsRational (mk fun w : FreeMonoid ι => if w.toList.length = 1 then (1 : R) else 0) := by
  sorry

/-- 1.7: Hadamard products of rational series are rational. -/
theorem IsRational.hadamard [CommRing R] [Finite ι] {f g : TauCeti.WordSeries ι R}
    (hf : IsRational f) (hg : IsRational g) : IsRational (hadamard f g) := by
  sorry

/-- 1.7: the characteristic series of a regular language is rational. -/
theorem isRational_ofLanguage_of_isRegular [CommRing R] [Finite ι] {L : Language ι}
    (hL : L.IsRegular) : IsRational (ofLanguage R L) := by
  sorry

/-! ## Layer 2: algebraic series -/

/-- 2.1: the coefficient of a word in a noncommutative polynomial. -/
def polyCoeff [CommSemiring R] {α : Type*} (p : FreeAlgebra R α) (w : FreeMonoid α) : R :=
  (FreeAlgebra.basisFreeMonoid R α).repr p w

/-- 2.1: a proper algebraic system `zᵢ = pᵢ(x, z)`: no constant terms and no terms `c zⱼ`. -/
def IsProperSystem [CommSemiring R] {κ : Type*} (p : κ → FreeAlgebra R (ι ⊕ κ)) : Prop :=
  ∀ i, polyCoeff (p i) 1 = 0 ∧ ∀ j, polyCoeff (p i) (FreeMonoid.of (Sum.inr j)) = 0

/-- 2.1: substitution of series for the unknowns. -/
def substSystem [CommSemiring R] {κ : Type*} (r : κ → TauCeti.WordSeries ι R) :
    FreeAlgebra R (ι ⊕ κ) →ₐ[R] TauCeti.WordSeries ι R :=
  FreeAlgebra.lift R (Sum.elim TauCeti.WordSeries.X r)

/-- 2.1: a solution: components without constant term satisfying the system. -/
def IsSolution [CommSemiring R] {κ : Type*} (p : κ → FreeAlgebra R (ι ⊕ κ))
    (r : κ → TauCeti.WordSeries ι R) : Prop :=
  ∀ i, constantCoeff (r i) = 0 ∧ r i = substSystem r (p i)

/-- 2.1: a proper system has exactly one solution, for any type of unknowns. -/
theorem existsUnique_isSolution [CommSemiring R] {κ : Type*} {p : κ → FreeAlgebra R (ι ⊕ κ)}
    (hp : IsProperSystem p) : ∃! r, IsSolution p r := by
  sorry

/-- 2.2: algebraic series: `f` is its constant plus a component of the solution of a proper
system with finitely many unknowns. -/
def IsAlgebraicSeries [CommSemiring R] (f : TauCeti.WordSeries ι R) : Prop :=
  ∃ (κ : Type) (_ : Finite κ) (p : κ → FreeAlgebra R (ι ⊕ κ)) (r : κ → TauCeti.WordSeries ι R)
    (i : κ), IsProperSystem p ∧ IsSolution p r ∧ C (constantCoeff f) + r i = f

/-- 2.2: algebraic series are closed under sums. -/
theorem IsAlgebraicSeries.add [CommSemiring R] {f g : TauCeti.WordSeries ι R}
    (hf : IsAlgebraicSeries f) (hg : IsAlgebraicSeries g) : IsAlgebraicSeries (f + g) := by
  sorry

/-- 2.2: algebraic series are closed under products. -/
theorem IsAlgebraicSeries.mul [CommSemiring R] {f g : TauCeti.WordSeries ι R}
    (hf : IsAlgebraicSeries f) (hg : IsAlgebraicSeries g) : IsAlgebraicSeries (f * g) := by
  sorry

/-- 2.2: algebraic series are closed under inverses. -/
theorem IsAlgebraicSeries.inverse [CommRing R] {f : TauCeti.WordSeries ι R}
    (hf : IsAlgebraicSeries f) : IsAlgebraicSeries (Ring.inverse f) := by
  sorry

/-- 2.2: rational series are algebraic. -/
theorem IsRational.isAlgebraicSeries [CommRing R] {f : TauCeti.WordSeries ι R}
    (hf : IsRational f) : IsAlgebraicSeries f := by
  sorry

/-- 2.3: the context-free grammar of a system over `ℕ`: a rule `zⱼ → m` for each monomial `m`
of `pⱼ` with nonzero coefficient, letters read as terminals and unknowns as nonterminals. -/
def systemGrammar {κ : Type} [Fintype κ] (p : κ → FreeAlgebra ℕ (ι ⊕ κ)) (i : κ) :
    ContextFreeGrammar ι where
  NT := κ
  initial := i
  rules := Finset.univ.biUnion fun j =>
    ((FreeAlgebra.basisFreeMonoid ℕ (ι ⊕ κ)).repr (p j)).support.image fun m =>
      ⟨j, m.toList.map (Sum.elim Symbol.terminal Symbol.nonterminal)⟩

/-- 2.3: the support of a component of the solution over `ℕ` is the language of the grammar. -/
theorem support_eq_language_systemGrammar {κ : Type} [Fintype κ]
    {p : κ → FreeAlgebra ℕ (ι ⊕ κ)} (hp : IsProperSystem p) {r : κ → TauCeti.WordSeries ι ℕ}
    (hr : IsSolution p r) (i : κ) :
    support (r i) = (systemGrammar p i).language := by
  sorry

/-- 2.3: change of coefficients `ℕ → R`. -/
def natSystemMap (R : Type*) [CommSemiring R] {α : Type*} :
    FreeAlgebra ℕ α →ₐ[ℕ] FreeAlgebra R α :=
  FreeAlgebra.lift ℕ (FreeAlgebra.ι R)

/-- 2.3: the solution over `R` of the system with coefficients read in `R` is the image of the
solution over `ℕ`. -/
theorem isSolution_natSystemMap [CommSemiring R] {κ : Type*} {p : κ → FreeAlgebra ℕ (ι ⊕ κ)}
    {r : κ → TauCeti.WordSeries ι ℕ} (hr : IsSolution p r) :
    IsSolution (fun i => natSystemMap R (p i)) fun i =>
      mk fun w => (Nat.cast (TauCeti.WordSeries.coeff w (r i)) : R) := by
  sorry

/-- 2.3: an unambiguous component: its solution over `ℕ` has coefficients `0` and `1`. Then its
language has an algebraic characteristic series over every commutative semiring. -/
theorem isAlgebraicSeries_ofLanguage_of_unambiguous [CommSemiring R] {κ : Type} [Fintype κ]
    {p : κ → FreeAlgebra ℕ (ι ⊕ κ)} (hp : IsProperSystem p) {r : κ → TauCeti.WordSeries ι ℕ}
    (hr : IsSolution p r) (i : κ) (hu : ∀ w, coeff w (r i) ≤ 1) :
    IsAlgebraicSeries (ofLanguage R (systemGrammar p i).language) := by
  sorry

end WordSeries

/-- 1.7: Stanley's rational languages over `R`: supports of rational series. This is not
Mathlib's `Language.IsRegular`. -/
def Language.IsRationalSupport (R : Type*) [CommRing R] {ι : Type*} (L : Language ι) : Prop :=
  ∃ f : TauCeti.WordSeries ι R, WordSeries.IsRational f ∧ WordSeries.support f = L

/-- 1.7: over a finite alphabet, every regular language is a rational support. -/
theorem Language.isRationalSupport_of_isRegular (R : Type*) [CommRing R] [Nontrivial R]
    {ι : Type*} [Finite ι] {L : Language ι} (hL : L.IsRegular) :
    Language.IsRationalSupport R L := by
  sorry

/-- 1.7: over a finite nontrivial commutative ring and a finite alphabet, the rational supports
are exactly the regular languages. -/
theorem Language.isRationalSupport_iff_isRegular (R : Type*) [CommRing R] [Finite R]
    [Nontrivial R] {ι : Type*} [Finite ι] {L : Language ι} :
    Language.IsRationalSupport R L ↔ L.IsRegular := by
  sorry

/-- 2.2: Stanley's algebraic languages over `R`: supports of algebraic series. -/
def Language.IsAlgebraicSupport (R : Type*) [CommSemiring R] {ι : Type*} (L : Language ι) :
    Prop :=
  ∃ f : TauCeti.WordSeries ι R, WordSeries.IsAlgebraicSeries f ∧ WordSeries.support f = L

/-- 1.7: the words in `true`, `false` with unequal numbers of the two letters. -/
def unequalCounts : Language Bool :=
  ({l | l.count true ≠ l.count false} : Set (List Bool))

/-- 1.7: over `ℚ`, `{w : |w|ₐ ≠ |w|_b}` is a rational support but is not regular: the finiteness of
the ring in `Language.isRationalSupport_iff_isRegular` is needed. -/
theorem isRationalSupport_and_not_isRegular :
    Language.IsRationalSupport ℚ unequalCounts ∧ ¬unequalCounts.IsRegular := by
  sorry

/-- 2.4: `xₐ ↦ a`, `yₐ ↦ a⁻¹`. -/
def toFreeGroup (A : Type*) : FreeMonoid (A ⊕ A) →* FreeGroup A :=
  FreeMonoid.lift (Sum.elim FreeGroup.of fun a => (FreeGroup.of a)⁻¹)

/-- 2.4: the words reducing to the identity of the free group. -/
def freeGroupIdentityLanguage (A : Type*) : Language (A ⊕ A) :=
  ({l | toFreeGroup A (FreeMonoid.ofList l) = 1} : Set (List (A ⊕ A)))

/-- 2.4: the characteristic series of the identity language is algebraic. -/
theorem isAlgebraicSeries_ofLanguage_freeGroupIdentityLanguage (R : Type*) [CommSemiring R]
    (A : Type*) [Finite A] :
    WordSeries.IsAlgebraicSeries (WordSeries.ofLanguage R (freeGroupIdentityLanguage A)) := by
  sorry

/-- 2.5, **the Jacobian criterion**: a common zero of `n` polynomials in `n` variables with
nonzero Jacobian determinant has separable algebraic coordinates. -/
theorem isSeparable_of_aeval_eq_zero_of_det_ne_zero {F L : Type*} [Field F] [Field L]
    [Algebra F L] {n : Type*} [Fintype n] [DecidableEq n] (f : n → MvPolynomial n F)
    (a : n → L) (hf : ∀ i, MvPolynomial.aeval a (f i) = 0)
    (hdet : (Matrix.of fun i j => MvPolynomial.aeval a (MvPolynomial.pderiv j (f i))).det ≠ 0)
    (i : n) : IsSeparable F (a i) := by
  sorry

/-- 2.6: the abelianization of an algebraic series is algebraic. -/
theorem isAlgebraic_abelianize {K ι : Type*} [Field K] [Fintype ι]
    {f : TauCeti.WordSeries ι K} (hf : WordSeries.IsAlgebraicSeries f) :
    IsAlgebraic (MvPolynomial ι K) (WordSeries.abelianize f) := by
  sorry

/-- 2.7: rational ⊙ algebraic is algebraic. -/
theorem isAlgebraicSeries_hadamard {R ι : Type*} [CommRing R] {f g : TauCeti.WordSeries ι R}
    (hf : WordSeries.IsRational f) (hg : WordSeries.IsAlgebraicSeries g) :
    WordSeries.IsAlgebraicSeries (WordSeries.hadamard f g) := by
  sorry

/-! ## Layer 3: specialization and noncommutative diagonals -/

/-- 3.1: `y(1, …, 1)` is well defined and equals `z`: the coefficients of `y`, read in `K⸨X⸩`,
form a summable family with sum `z`. -/
def HasSumAtOne {σ K : Type*} [Field K] (y : MvPowerSeries σ (RatFunc K)) (z : K⸨X⸩) : Prop :=
  ∃ s : HahnSeries.SummableFamily ℤ K (σ →₀ ℕ),
    (∀ a, s a = ((MvPowerSeries.coeff a y : RatFunc K) : K⸨X⸩)) ∧ s.hsum = z

/-- 3.1: specializing an algebraic series at `1` gives an algebraic Laurent series. -/
theorem isAlgebraic_of_hasSumAtOne {σ K : Type*} [Field K] [Fintype σ]
    {y : MvPowerSeries σ (RatFunc K)} {z : K⸨X⸩}
    (hy : IsAlgebraic (MvPolynomial σ (RatFunc K)) y) (h : HasSumAtOne y z) :
    IsAlgebraic (RatFunc K) z := by
  sorry

/-- 3.2: the coefficient of the free-group element `u` in `S(X, X⁻¹)` is defined and equals
`z`. -/
def HasLaurentCoeff {A K : Type*} [Field K] (S : TauCeti.WordSeries (A ⊕ A) (RatFunc K))
    (u : FreeGroup A) (z : K⸨X⸩) : Prop :=
  ∃ s : HahnSeries.SummableFamily ℤ K {w : FreeMonoid (A ⊕ A) // toFreeGroup A w = u},
    (∀ w, s w = ((TauCeti.WordSeries.coeff w.1 S : RatFunc K) : K⸨X⸩)) ∧ s.hsum = z

/-- 3.2: polynomials always specialize. -/
theorem exists_hasLaurentCoeff_ofFreeAlgebra {A K : Type*} [Field K]
    (p : FreeAlgebra (RatFunc K) (A ⊕ A)) (u : FreeGroup A) :
    ∃ z, HasLaurentCoeff (WordSeries.ofFreeAlgebra (RatFunc K) (A ⊕ A) p) u z := by
  sorry

/-- 3.3: the Laurent coefficients of a rational series are algebraic. -/
theorem isAlgebraic_of_hasLaurentCoeff {A K : Type*} [Field K] [Finite A]
    {S : TauCeti.WordSeries (A ⊕ A) (RatFunc K)} {u : FreeGroup A} {z : K⸨X⸩}
    (hS : WordSeries.IsRational S) (h : HasLaurentCoeff S u z) : IsAlgebraic (RatFunc K) z := by
  sorry

/-- 3.4: `∑ₙ [u] Pⁿ tⁿ` is algebraic for a Laurent polynomial `P` in noncommuting variables. -/
theorem isAlgebraic_mk_pow_apply {A K : Type*} [Field K] [Finite A]
    (P : MonoidAlgebra K (FreeGroup A)) (u : FreeGroup A) :
    IsAlgebraic K[X] (PowerSeries.mk fun n => (P ^ n).coeff u) := by
  sorry

/-- The two-variable case of the diagonal `MvPowerSeries.diagonal` of
HadamardProductsAndDFiniteSeries §1.2. -/
def diagonalTwo {K : Type*} [CommSemiring K] (F : MvPowerSeries (Fin 2) K) : PowerSeries K :=
  PowerSeries.mk fun n => MvPowerSeries.coeff (Finsupp.single 0 n + Finsupp.single 1 n) F

/-- 3.4: `s̃ ↦ x`, `t̃ ↦ X · y`, from polynomials over `K` in two letters to polynomials over
`K(X)` in the letters `x = inl ()`, `y = inr ()`. -/
def diagonalLift (K : Type*) [Field K] :
    FreeAlgebra K (Fin 2) →ₐ[K] FreeAlgebra (RatFunc K) (Unit ⊕ Unit) :=
  FreeAlgebra.lift K fun i =>
    if i = 0 then FreeAlgebra.ι (RatFunc K) (Sum.inl ())
    else algebraMap (RatFunc K) _ RatFunc.X * FreeAlgebra.ι (RatFunc K) (Sum.inr ())

/-- 3.4: the diagonal of a bivariate rational series as a noncommutative diagonal. -/
theorem hasLaurentCoeff_one_diagonal {K : Type*} [Field K] (F : MvPowerSeries (Fin 2) K)
    (P Q : MvPolynomial (Fin 2) K) (hQ : MvPolynomial.constantCoeff Q ≠ 0)
    (hF : (Q : MvPowerSeries (Fin 2) K) * F = P) (P' Q' : FreeAlgebra K (Fin 2))
    (hP' : FreeAlgebra.lift K MvPolynomial.X P' = P) (hQ' : FreeAlgebra.lift K MvPolynomial.X Q' = Q) :
    WordSeries.IsRational
        (WordSeries.ofFreeAlgebra (RatFunc K) (Unit ⊕ Unit) (diagonalLift K P') *
          Ring.inverse (WordSeries.ofFreeAlgebra (RatFunc K) (Unit ⊕ Unit) (diagonalLift K Q'))) ∧
      HasLaurentCoeff
        (WordSeries.ofFreeAlgebra (RatFunc K) (Unit ⊕ Unit) (diagonalLift K P') *
          Ring.inverse (WordSeries.ofFreeAlgebra (RatFunc K) (Unit ⊕ Unit) (diagonalLift K Q')))
        1 ((diagonalTwo F : PowerSeries K) : K⸨X⸩) := by
  sorry

-- Names of the pinned Tau Ceti that the README cites.

#check @TauCeti.WordSeries
#check @TauCeti.WordSeries.coeff_mul
#check @TauCeti.WordSeries.constantCoeff
#check @TauCeti.WordSeries.filtration
#check @TauCeti.WordSeries.coeff_pow_eq_zero_of_length_lt
#check @TauCeti.WordSeries.powerSeriesEquiv
#check @FreeMonoid.instHasMulAntidiagonal

-- Names of the pinned Mathlib that the README cites.

#check @Finset.HasMulAntidiagonal.mulAntidiagonal
#check @FreeAlgebra.lift
#check @FreeAlgebra.basisFreeMonoid
#check @FreeMonoid.lift
#check @FreeMonoid.toList
#check @FreeMonoid.ofList
#check @FreeGroup
#check @FreeGroup.of
#check @MonoidAlgebra
#check @Language
#check @Language.IsRegular
#check @DFA
#check @NFA
#check @ContextFreeGrammar
#check @ContextFreeGrammar.language
#check @Symbol
#check @Ring.inverse
#check @Matrix.vecMul
#check @Matrix.map
#check @Matrix.fromBlocks
#check @Matrix.kroneckerMap
#check @Submodule.span
#check @FiniteDimensional
#check @Module.finrank
#check @Finsupp.multinomial
#check @MvPolynomial.pderiv
#check @IsSeparable
#check @Algebra.PreSubmersivePresentation
#check @Algebra.PreSubmersivePresentation.naive
#check @Algebra.PreSubmersivePresentation.jacobiMatrix_naive
#check @Algebra.PreSubmersivePresentation.localizationAway
#check @Algebra.PreSubmersivePresentation.comp
#check @Algebra.PreSubmersivePresentation.comp_jacobian_eq_jacobian_smul_jacobian
#check @Algebra.SubmersivePresentation.isStandardSmoothOfRelativeDimension
#check @Algebra.Etale
#check @Algebra.Etale.iff_exists_algEquiv_prod
#check @IsFractionRing.isAlgebraic_iff
#check @isAlgebraic_algHom_iff
#check @FractionRing
#check @HahnSeries.SummableFamily
#check @HahnSeries.SummableFamily.hsum
#check @RatFunc.coeToLaurentSeries
#check @RatFunc.liftAlgebra
#check @catalan
#check @DyckWord

end TauCetiRoadmap.NoncommutativeRationalAndAlgebraicSeries
