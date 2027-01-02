module

public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.RingTheory.SimpleRing.Principal
public import TauCeti.Algebra.Polynomial.CriticalValues
public import TauCeti.NumberTheory.AbcConjecture

/-!
# Truncated counting and the abc conjecture: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the four
definitions they need, each with a real body. It is not an exhaustive checklist: the README's
routes, remarks and Checks are not restated.

The abc conjecture is Tau Ceti's `TauCeti.AbcConjecture`. No statement here asserts it: it is a
hypothesis or one side of an equivalence. Binary forms are elements of `MvPolynomial (Fin 2) ℤ`,
with `X 0` and `X 1` for `X` and `Y`, evaluated at `![s, t]`; a form is squarefree over `ℚ` when
its image in `MvPolynomial (Fin 2) ℚ` is squarefree. The height of a coprime pair `(s, t)` is
`Real.log (max |s| |t|)`, written with `Int.natAbs`, and radicals are Mathlib's
`UniqueFactorizationMonoid.radical` on `ℕ`, with junk value `radical 0 = 1`. Critical values of a
polynomial are Tau Ceti's `Polynomial.criticalValues`. An algebraic closure of `ℚ_p` is
Mathlib's `PadicAlgCl p`; a prime is indexed by `p : Nat.Primes`, and the instance
`Fact p.1.Prime` is passed explicitly as `⟨p.2⟩`.

Every numbered theorem of the README is stated. No definition is copied from another roadmap.
-/

@[expose] public noncomputable section

open UniqueFactorizationMonoid

namespace TauCetiRoadmap.TruncatedCountingAndTheAbcConjecture

/-! ## Layer 1: Belyi polynomials and their integral triples -/

/-- **1.1.** A polynomial of degree `d ≥ 1` over a field of characteristic `0` whose critical
values in an algebraic closure lie in `{0, 1}` has `q (q - 1)` with exactly `d + 1` distinct
roots: the radical of `q (q - 1)` has degree `d + 1`. -/
theorem natDegree_radical_mul_sub_one {K : Type*} [Field K] [DecidableEq K] [CharZero K]
    {q : Polynomial K} (hq : 0 < q.natDegree)
    (hcrit : q.criticalValues (AlgebraicClosure K) ⊆ {0, 1}) :
    (radical (q * (q - 1))).natDegree = q.natDegree + 1 := by
  sorry

/-- **1.2.** The Belyi triple of a form `F` of degree `r`, squarefree over `ℚ`: forms `A`, `B`
of degree `d ≥ 1` with `A + B = D Y ^ d`, `D ≠ 0`, `A (1, 0) ≠ 0`, and a nonzero form `G` of
degree `d + 2 - r ≥ 0` such that `rad (A (s, t) B (s, t) D t)` divides `F (s, t) G (s, t)` for all
integers `s`, `t`. -/
theorem exists_belyiTriple {r : ℕ} {F : MvPolynomial (Fin 2) ℤ} (hF : F.IsHomogeneous r)
    (hsq : Squarefree (MvPolynomial.map (Int.castRingHom ℚ) F)) :
    ∃ (d : ℕ) (A B G : MvPolynomial (Fin 2) ℤ) (D : ℤ),
      0 < d ∧ D ≠ 0 ∧ A.IsHomogeneous d ∧ B.IsHomogeneous d ∧
      A + B = MvPolynomial.C D * MvPolynomial.X 1 ^ d ∧
      MvPolynomial.eval ![1, 0] A ≠ 0 ∧ r ≤ d + 2 ∧ G ≠ 0 ∧ G.IsHomogeneous (d + 2 - r) ∧
      ∀ s t : ℤ,
        ((radical (MvPolynomial.eval ![s, t] A * MvPolynomial.eval ![s, t] B * (D * t)).natAbs :
            ℕ) : ℤ) ∣ MvPolynomial.eval ![s, t] F * MvPolynomial.eval ![s, t] G := by
  sorry

/-! ## Layer 2: truncated counting functions of binary forms -/

/-- **2.1.** The truncated counting function `N_F (s, t) = log rad F (s, t)` of a binary form:
each prime dividing `F (s, t)` contributes `log p` once. Its value is `0` when `F (s, t) = 0`. -/
def truncatedCounting (F : MvPolynomial (Fin 2) ℤ) (s t : ℤ) : ℝ :=
  Real.log ((radical (MvPolynomial.eval ![s, t] F).natAbs : ℕ) : ℝ)

/-- **2.1.** The Form-abc inequality for a form `F` of degree `r`: for every `ε > 0` there is `C`
with `(r - 2 - ε) h (s, t) ≤ N_F (s, t) + C` at all coprime `(s, t)` with `F (s, t) ≠ 0`. -/
def FormAbcInequality (F : MvPolynomial (Fin 2) ℤ) (r : ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ s t : ℤ, IsCoprime s t → MvPolynomial.eval ![s, t] F ≠ 0 →
    ((r : ℝ) - 2 - ε) * Real.log ((max s.natAbs t.natAbs : ℕ) : ℝ) ≤ truncatedCounting F s t + C

/-- **2.2.** The abc conjecture is the Form-abc inequality for `X Y (X + Y)`, the truncated
inequality for the three points `0`, `-1`, `∞` of the projective line. -/
theorem abcConjecture_iff_formAbcInequality_three :
    TauCeti.AbcConjecture ↔
      FormAbcInequality
        (MvPolynomial.X 0 * MvPolynomial.X 1 * (MvPolynomial.X 0 + MvPolynomial.X 1)) 3 := by
  sorry

/-- **2.3. Langevin's theorem.** The abc conjecture holds if and only if every form of degree
`r` that is squarefree over `ℚ` satisfies the Form-abc inequality. -/
theorem abcConjecture_iff_forall_formAbcInequality :
    TauCeti.AbcConjecture ↔ ∀ (r : ℕ) (F : MvPolynomial (Fin 2) ℤ), F.IsHomogeneous r →
      Squarefree (MvPolynomial.map (Int.castRingHom ℚ) F) → FormAbcInequality F r := by
  sorry

/-- **2.4. The Brownawell–Masser example.** For `n ≥ 2` and `ε < 1 - 1 / n`, the truncated
inequality for the `n + 2` hyperplanes `y_i = 0` and `y_0 + ⋯ + y_n = 0` of projective `n`-space,
with `(1 - ε)` times the height and any constant `C`, fails at a primitive integer point off any
given finite set of hyperplanes `ℓ · a = 0`, `ℓ ≠ 0`. -/
theorem exists_truncatedHyperplaneInequality_fails {n : ℕ} (hn : 2 ≤ n) {ε : ℝ}
    (hε : ε < 1 - 1 / (n : ℝ)) (C : ℝ) (H : Finset (Fin (n + 1) → ℤ)) (hH : ∀ ℓ ∈ H, ℓ ≠ 0) :
    ∃ a : Fin (n + 1) → ℤ, Finset.univ.gcd a = 1 ∧ (∀ ℓ ∈ H, ∑ i, ℓ i * a i ≠ 0) ∧
      (∏ i, a i) * (∑ i, a i) ≠ 0 ∧
      Real.log ((radical ((∏ i, a i) * ∑ i, a i).natAbs : ℕ) : ℝ) <
        (1 - ε) * Real.log (((Finset.univ.sup fun i => (a i).natAbs) ⊔ (∑ i, a i).natAbs : ℕ) : ℝ)
          - C := by
  sorry

/-! ## Layer 3: error functions and the type of an algebraic number -/

/-- **3.1.** The abc conjecture with error function `ψ`: every coprime triple of nonzero
integers `a + b = c` has `H ≤ log rad (a b c) + ψ H`, where `H = log max (|a|, |b|, |c|)`. -/
def AbcConjectureWithError (ψ : ℝ → ℝ) : Prop :=
  ∀ a b c : ℤ, IsCoprime a b → a + b = c → a ≠ 0 → b ≠ 0 → c ≠ 0 →
    Real.log ((max (max a.natAbs b.natAbs) c.natAbs : ℕ) : ℝ) ≤
      Real.log ((radical (a * b * c).natAbs : ℕ) : ℝ) +
        ψ (Real.log ((max (max a.natAbs b.natAbs) c.natAbs : ℕ) : ℝ))

/-- **3.1.** The abc conjecture holds if and only if it holds with some nondecreasing error
function `ψ` with `ψ h / h → 0`. -/
theorem abcConjecture_iff_exists_abcConjectureWithError :
    TauCeti.AbcConjecture ↔ ∃ ψ : ℝ → ℝ, Monotone ψ ∧
      Filter.Tendsto (fun h => ψ h / h) Filter.atTop (nhds 0) ∧ AbcConjectureWithError ψ := by
  sorry

/-- **3.2.** If `m ∈ ℤ[x]` is nonzero with `m α = 0`, then the value `t ^ e m (s / t)` of its
homogenization satisfies `log |t ^ e m (s / t)| ≤ e h (s, t) - λ_∞ (s / t, α) + K` for `t ≠ 0`,
with `λ_∞ (x, α) = max (0, -log |x - α|)`. -/
theorem exists_log_norm_homogenized_le {α : ℂ} {m : Polynomial ℤ} (hm : m ≠ 0)
    (hα : Polynomial.aeval α m = 0) :
    ∃ K : ℝ, ∀ s t : ℤ, t ≠ 0 →
      Real.log ‖(t : ℂ) ^ m.natDegree * Polynomial.aeval ((s : ℂ) / t) m‖ ≤
        m.natDegree * Real.log ((max s.natAbs t.natAbs : ℕ) : ℝ) -
          max 0 (-Real.log ‖(s : ℂ) / t - α‖) + K := by
  sorry

/-- **3.2.** The `p`-adic closeness `λ_p (x, α) = max (0, -log |x - α|_p)` of a rational `x`
to a point `α` of an algebraic closure of `ℚ_p`, whose norm extends the `p`-adic norm. Its value
at `x = α` is `0`. -/
def padicCloseness (p : Nat.Primes) (x : ℚ) (α : @PadicAlgCl p.1 ⟨p.2⟩) : ℝ :=
  max 0 (-Real.log ‖(x : @PadicAlgCl p.1 ⟨p.2⟩) - α‖)

/-- **3.2.** If `m ∈ ℤ[x]` is nonzero and vanishes at a point `α` of an algebraic closure of
`ℚ_p`, then the value `t ^ e m (s / t)` of its homogenization satisfies
`log |t ^ e m (s / t)|_p ≤ -λ_p (s / t, α) + K` for `t ≠ 0`. -/
theorem exists_log_norm_homogenized_le_padic {p : Nat.Primes} {α : @PadicAlgCl p.1 ⟨p.2⟩}
    {m : Polynomial ℤ} (hm : m ≠ 0) (hα : Polynomial.aeval α m = 0) :
    ∃ K : ℝ, ∀ s t : ℤ, t ≠ 0 →
      Real.log ‖(t : @PadicAlgCl p.1 ⟨p.2⟩) ^ m.natDegree *
          Polynomial.aeval ((s : @PadicAlgCl p.1 ⟨p.2⟩) / t) m‖ ≤
        -padicCloseness p (s / t : ℚ) α + K := by
  sorry

/-- **3.3. Roth's inequality with a type.** If the abc conjecture holds with a nondecreasing
error function `ψ`, then for an algebraic `β ∈ ℂ`, a finite set `S` of primes and points `α p`
of algebraic closures of `ℚ_p`, algebraic over `ℚ`, there are constants `d`, `K` with
`λ_∞ (s / t, β) + ∑ p ∈ S, λ_p (s / t, α p) ≤ 2 h (s, t) + ψ (d h (s, t)) + K` at every reduced
fraction `s / t` other than `β` and the `α p`, `p ∈ S`. -/
theorem exists_type_of_abcConjectureWithError {ψ : ℝ → ℝ} (hψ : Monotone ψ)
    (habc : AbcConjectureWithError ψ) (S : Finset Nat.Primes) {β : ℂ} (hβ : IsAlgebraic ℚ β)
    (α : ∀ p : Nat.Primes, @PadicAlgCl p.1 ⟨p.2⟩) (hα : ∀ p ∈ S, IsAlgebraic ℚ (α p)) :
    ∃ (d : ℕ) (K : ℝ), ∀ s t : ℤ, 0 < t → IsCoprime s t → (s : ℂ) / t ≠ β →
      (∀ p ∈ S, ((s / t : ℚ) : @PadicAlgCl p.1 ⟨p.2⟩) ≠ α p) →
      max 0 (-Real.log ‖(s : ℂ) / t - β‖) + ∑ p ∈ S, padicCloseness p (s / t : ℚ) (α p) ≤
        2 * Real.log ((max s.natAbs t.natAbs : ℕ) : ℝ) +
          ψ (d * Real.log ((max s.natAbs t.natAbs : ℕ) : ℝ)) + K := by
  sorry

end TauCetiRoadmap.TruncatedCountingAndTheAbcConjecture
