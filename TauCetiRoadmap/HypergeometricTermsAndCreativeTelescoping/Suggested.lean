import Mathlib

/-!
# Hypergeometric terms and creative telescoping: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib, the headlines of the README that carry a Lean
name, each with every conclusion the README attaches to it, together with the definitions their
statements need. The headline theorems are Gosper's theorem
(`IsGosperForm.isGosperSummable_iff`, with the decision theorem
`IsGosperForm.isGosperSummable_iff_exists_natDegree_le`), Sister Celine's and Zeilberger's theorems
(`ProperHypergeometricTerm.exists_annihilator`,
`ProperHypergeometricTerm.exists_telescoper`) with the specialization theorem
`HasShiftQuotients.exists_telescoping`, and the Wilf–Zeilberger certification theorem
(`IsWZPair.hasSum_symmetricIcc_eq`, `IsWZPair.tsum_eq`, `tendsto_sum_range_sub_of_wz`) with the
companion identity `IsWZPair.tendsto_sum_Ico_companion`. The targets are stated with `sorry`.
Five API lemmas are proved: `RatFunc₂.polyShift_injective`, which makes `RatFunc₂.shift` well
defined, and four that hold by unfolding a definition, `gosperOp_apply`,
`isHypergeometricTerm_pow`, `isHypergeometricTerm_factorial` and
`isHypergeometricTerm_ascPochhammer_eval`. The README's other targets are of the same standing,
stated there in prose with their locators or proof routes, and are not stated here: the
defining iffs and evaluation lemmas of the definitions, the closure of
hypergeometric terms under scalars and quotients (one step from `mul` and `inv`), the invariance
under eventual equality (one step from `isHypergeometricTerm_iff_eventually`), the resultant
form of shift-coprimality (one step from Mathlib's `Polynomial.resultant_eq_zero_iff`), the sum
formula `∑_{k<n} t k = z n - z 0` (Mathlib's `Finset.sum_range_sub`), the WZ pair produced by a
rational certificate (the case `J = 1` of `HasShiftQuotients.exists_telescoping`), the
finitely supported case of the WZ certification (a case of `IsWZPair.tsum_eq`), the terms
`∏ (aᵢ)ₖ / ∏ (bⱼ)ₖ · zᵏ / k!` (products and quotients of the standard terms), every shift being
an automorphism (from `RatFunc₂.shift_shift`), the compatibility of `ρ(1, 0)`, `ρ(0, 1)` (from
`shiftRatio_add`), `ρ(j, 0)` as a product of shifts of `ρ(1, 0)` (induction on
`shiftRatio_add`), WZ pairs forming an additive group (the WZ equation is linear), and the
form `z = y t` at large `k` of a hypergeometric antidifference (division by `v` in
`IsHypergeometricTerm.exists_eval_mul_eq_eval_mul`).

Conventions of the README are used throughout. Sequences are functions `ℕ → K` over a field
`K`; a polynomial `p : K[X]` is evaluated at `k : ℕ` as `p.eval (k : K)`. The forward difference
is Mathlib's `fwdDiff 1`. The predicates `IsHypergeometricTerm`, `IsGosperSummable`,
`HasShiftQuotients` and `IsHypergeometricTerm₂` carry `[CharZero K]`: in characteristic `ℓ > 0`
the nonzero polynomial `X ^ ℓ - X` vanishes at every natural number and would make them hold for
every sequence; for the bivariate predicates the relatively prime pair `n ^ ℓ - n`, `k ^ ℓ - k`,
which vanishes at every point of `ℕ × ℤ`, does the same. Bivariate polynomials are
`MvPolynomial (Fin 2) K` with `n = X 0` and `k = X 1`, evaluated at `(n, k) : ℕ × ℤ` through
`![(n : K), (k : K)]`; rational functions of `n, k` are the fraction field `RatFunc₂ K`. Bivariate
functions are `ℕ → ℤ → K`. Lean's `x / 0 = 0` and `0⁻¹ = 0` are the only junk values used, and every
statement that divides carries the hypothesis that the divisor is nonzero where the value matters.
Definitions carry no `sorry`. The prototypes live in the namespace
`TauCetiRoadmap.HypergeometricTermsAndCreativeTelescoping`.
-/

noncomputable section

open Filter Finset Polynomial
open scoped Topology

namespace TauCetiRoadmap.HypergeometricTermsAndCreativeTelescoping

/-! ## Layer 1: hypergeometric terms -/

section Layer1

variable {K : Type*} [Field K]

/-- 1.1: a sequence `t : ℕ → K` is a *hypergeometric term* if `p(k) t(k + 1) = q(k) t(k)` for
all `k : ℕ`, for polynomials `p ≠ 0` and `q` (Petkovšek–Wilf–Zeilberger, p. 77). -/
def IsHypergeometricTerm [CharZero K] (t : ℕ → K) : Prop :=
  ∃ p q : K[X], p ≠ 0 ∧ ∀ k : ℕ, p.eval (k : K) * t (k + 1) = q.eval (k : K) * t k

/-- 1.1: the defining relation may be required for large `k` only. -/
theorem isHypergeometricTerm_iff_eventually [CharZero K] {t : ℕ → K} :
    IsHypergeometricTerm t ↔
      ∃ p q : K[X], p ≠ 0 ∧
        ∀ᶠ k : ℕ in atTop, p.eval (k : K) * t (k + 1) = q.eval (k : K) * t k := by
  sorry

/-- 1.1: a hypergeometric term is eventually zero or eventually nonzero. -/
theorem IsHypergeometricTerm.eventually_eq_zero_or_eventually_ne_zero [CharZero K]
    {t : ℕ → K} (ht : IsHypergeometricTerm t) :
    (∀ᶠ k : ℕ in atTop, t k = 0) ∨ ∀ᶠ k : ℕ in atTop, t k ≠ 0 := by
  sorry

/-- 1.1: uniqueness of the shift quotient `q / p` of a sequence with infinitely many nonzero
terms. -/
theorem mul_eq_mul_of_shift_relation [CharZero K] {t : ℕ → K} {p q p' q' : K[X]}
    (ht : ∃ᶠ k : ℕ in atTop, t k ≠ 0)
    (h : ∀ k : ℕ, p.eval (k : K) * t (k + 1) = q.eval (k : K) * t k)
    (h' : ∀ k : ℕ, p'.eval (k : K) * t (k + 1) = q'.eval (k : K) * t k) :
    p * q' = p' * q := by
  sorry

/-- 1.2: products of hypergeometric terms (Kauers–Paule, p. 92). -/
theorem IsHypergeometricTerm.mul [CharZero K] {s t : ℕ → K} (hs : IsHypergeometricTerm s)
    (ht : IsHypergeometricTerm t) : IsHypergeometricTerm (s * t) := by
  sorry

/-- 1.2: reciprocals, with Lean's `0⁻¹ = 0` (Kauers–Paule, p. 92). -/
theorem IsHypergeometricTerm.inv [CharZero K] {t : ℕ → K} (ht : IsHypergeometricTerm t) :
    IsHypergeometricTerm t⁻¹ := by
  sorry

/-- 1.2: dilations `k ↦ t (u k + v)` (Kauers–Paule, p. 92). -/
theorem IsHypergeometricTerm.comp_mul_add [CharZero K] {t : ℕ → K}
    (ht : IsHypergeometricTerm t) (u v : ℕ) : IsHypergeometricTerm fun k ↦ t (u * k + v) := by
  sorry

/-- 1.2: the sum of two eventually nonzero hypergeometric terms is hypergeometric if and only
if they are similar (Kauers–Paule, p. 93). -/
theorem IsHypergeometricTerm.isHypergeometricTerm_add_iff [CharZero K] {s t : ℕ → K}
    (hs : IsHypergeometricTerm s) (ht : IsHypergeometricTerm t)
    (hs₀ : ∀ᶠ k : ℕ in atTop, s k ≠ 0) (ht₀ : ∀ᶠ k : ℕ in atTop, t k ≠ 0) :
    IsHypergeometricTerm (s + t) ↔
      ∃ P Q : K[X], P ≠ 0 ∧ Q ≠ 0 ∧ ∀ k : ℕ, P.eval (k : K) * s k = Q.eval (k : K) * t k := by
  sorry

/-- 1.3: geometric sequences, with `(p, q) = (1, z)` (proved API). -/
theorem isHypergeometricTerm_pow [CharZero K] (z : K) : IsHypergeometricTerm fun k ↦ z ^ k :=
  ⟨1, C z, one_ne_zero, fun k ↦ by simp [pow_succ, mul_comm]⟩

/-- 1.3: values of a polynomial. -/
theorem isHypergeometricTerm_eval [CharZero K] (P : K[X]) :
    IsHypergeometricTerm fun k ↦ P.eval (k : K) := by
  sorry

/-- 1.3: factorials, with `(p, q) = (1, X + 1)` (proved API). -/
theorem isHypergeometricTerm_factorial [CharZero K] :
    IsHypergeometricTerm fun k ↦ (k.factorial : K) :=
  ⟨1, X + 1, one_ne_zero, fun k ↦ by simp [Nat.factorial_succ]⟩

/-- 1.3: rising factorials `(a)ₖ`, with `(p, q) = (1, X + a)` (proved API). -/
theorem isHypergeometricTerm_ascPochhammer_eval [CharZero K] (a : K) :
    IsHypergeometricTerm fun k ↦ (ascPochhammer K k).eval a :=
  ⟨1, X + C a, one_ne_zero, fun k ↦ by simp [ascPochhammer_succ_eval, mul_comm, add_comm]⟩

/-- 1.3: binomial coefficients `C(n, k)` as functions of `k`. -/
theorem isHypergeometricTerm_choose [CharZero K] (n : ℕ) :
    IsHypergeometricTerm fun k ↦ (n.choose k : K) := by
  sorry

/-- 1.4: the operator `t ↦ (p(k) t(k + 1) - q(k) t(k))ₖ` of a first-order recurrence. -/
def firstOrderRecurrenceMap (p q : K[X]) : (ℕ → K) →ₗ[K] (ℕ → K) :=
  LinearMap.pi fun k : ℕ ↦
    p.eval (k : K) • LinearMap.proj (R := K) (φ := fun _ : ℕ ↦ K) (k + 1) -
      q.eval (k : K) • LinearMap.proj (R := K) (φ := fun _ : ℕ ↦ K) k

/-- 1.4: the solutions of `p(k) t(k + 1) = q(k) t(k)`, `p ≠ 0`, form a space of dimension at
most `s + 1`, where `s` is the number of natural roots of `p` (adapted from Kauers–Paule,
p. 94, who impose the recurrence only where `p(k) ≠ 0`). -/
theorem finrank_ker_firstOrderRecurrenceMap_le [CharZero K] {p : K[X]} (hp : p ≠ 0) (q : K[X]) :
    FiniteDimensional K (LinearMap.ker (firstOrderRecurrenceMap p q)) ∧
      Module.finrank K (LinearMap.ker (firstOrderRecurrenceMap p q)) ≤
        Nat.card {n : ℕ // p.eval (n : K) = 0} + 1 := by
  sorry

/-- 1.4: the dimension is `s + 1` when `q` vanishes at every natural root of `p`; this is the
dimension of Kauers–Paule, p. 94. -/
theorem finrank_ker_firstOrderRecurrenceMap_eq [CharZero K] {p : K[X]} (hp : p ≠ 0) {q : K[X]}
    (hq : ∀ n : ℕ, p.eval (n : K) = 0 → q.eval (n : K) = 0) :
    Module.finrank K (LinearMap.ker (firstOrderRecurrenceMap p q)) =
      Nat.card {n : ℕ // p.eval (n : K) = 0} + 1 := by
  sorry

end Layer1

/-! ## Layer 2: Gosper–Petkovšek forms -/

section Layer2

variable {K : Type*} [Field K]

namespace Polynomial

/-- 2.1: the coefficient below the leading one (`nextCoeff`) of a shifted polynomial. -/
theorem nextCoeff_comp_X_add_C (f : K[X]) (r : K) :
    (f.comp (X + C r)).nextCoeff = f.nextCoeff + f.natDegree * r * f.leadingCoeff := by
  sorry

/-- 2.1: in characteristic zero, two nonzero polynomials have a common factor after only
finitely many shifts. -/
theorem finite_setOf_not_isCoprime_comp_X_add_C [CharZero K] {f g : K[X]} (hf : f ≠ 0)
    (hg : g ≠ 0) : {h : ℕ | ¬IsCoprime f (g.comp (X + C (h : K)))}.Finite := by
  sorry

end Polynomial

/-- 2.1: `(a, b, c)` is a *Gosper form* of the rational function `q / p`:
`q / p = (a / b) · (c(X + 1) / c)` with `c ≠ 0` and `gcd (a, b(X + h)) = 1` for all `h : ℕ`
(Petkovšek–Wilf–Zeilberger, (5.2.3)–(5.2.4), p. 77). -/
def IsGosperForm (p q a b c : K[X]) : Prop :=
  c ≠ 0 ∧ q * b * c = p * a * c.comp (X + 1) ∧ ∀ h : ℕ, IsCoprime a (b.comp (X + C (h : K)))

/-- 2.1: a *Gosper–Petkovšek form*: a Gosper form with `b`, `c` monic, `gcd (a, c) = 1` and
`gcd (b, c(X + 1)) = 1` (Petkovšek–Wilf–Zeilberger, Theorem 5.3.1, p. 84). -/
def IsGosperPetkovsekForm (p q a b c : K[X]) : Prop :=
  IsGosperForm p q a b c ∧ b.Monic ∧ c.Monic ∧ IsCoprime a c ∧ IsCoprime b (c.comp (X + 1))

/-- 2.2: existence of the Gosper–Petkovšek form (Petkovšek–Wilf–Zeilberger, Theorem 5.3.1,
p. 84), over any field. -/
theorem exists_isGosperPetkovsekForm {p : K[X]} (hp : p ≠ 0) (q : K[X]) :
    ∃ a b c : K[X], IsGosperPetkovsekForm p q a b c := by
  sorry

/-- 2.3: Petkovšek–Wilf–Zeilberger, Lemma 5.3.1, p. 84. -/
theorem dvd_of_mul_comp_eq [CharZero K] {a b c a₁ b₁ c₁ : K[X]} (hc : c ≠ 0)
    (hac : IsCoprime a c) (hbc : IsCoprime b (c.comp (X + 1)))
    (hab₁ : ∀ h : ℕ, IsCoprime a₁ (b₁.comp (X + C (h : K))))
    (h : a * c.comp (X + 1) * b₁ * c₁ = a₁ * c₁.comp (X + 1) * b * c) : c ∣ c₁ := by
  sorry

/-- 2.3: uniqueness of the Gosper–Petkovšek form (Petkovšek–Wilf–Zeilberger, Corollary 5.3.1,
p. 85). -/
theorem IsGosperPetkovsekForm.unique [CharZero K] {p q a b c a' b' c' : K[X]} (hp : p ≠ 0)
    (h : IsGosperPetkovsekForm p q a b c) (h' : IsGosperPetkovsekForm p q a' b' c') :
    a = a' ∧ b = b' ∧ c = c' := by
  sorry

/-- 2.3: the Gosper–Petkovšek form has the denominator of least degree among Gosper forms
(Petkovšek–Wilf–Zeilberger, Corollary 5.3.2, p. 85). -/
theorem IsGosperPetkovsekForm.dvd_of_isGosperForm [CharZero K] {p q a b c a₁ b₁ c₁ : K[X]}
    (hp : p ≠ 0) (h : IsGosperPetkovsekForm p q a b c) (h' : IsGosperForm p q a₁ b₁ c₁) :
    c ∣ c₁ := by
  sorry

end Layer2

/-! ## Layer 3: Gosper's algorithm -/

section Layer3

variable {K : Type*} [Field K]

/-- 3.1: `t` is *Gosper-summable* if `t = Δz` for a hypergeometric term `z`
(Petkovšek–Wilf–Zeilberger, (5.1.3), p. 76). -/
def IsGosperSummable [CharZero K] (t : ℕ → K) : Prop :=
  ∃ z : ℕ → K, IsHypergeometricTerm z ∧ fwdDiff 1 z = t

/-- 3.1: the telescoping equation may be required for large `k` only. -/
theorem isGosperSummable_iff_eventually [CharZero K] {t : ℕ → K} :
    IsGosperSummable t ↔
      ∃ z : ℕ → K, IsHypergeometricTerm z ∧ ∀ᶠ k : ℕ in atTop, z (k + 1) - z k = t k := by
  sorry

/-- 3.1: a Gosper-summable sequence is a hypergeometric term. -/
theorem IsGosperSummable.isHypergeometricTerm [CharZero K] {t : ℕ → K}
    (h : IsGosperSummable t) :
    IsHypergeometricTerm t := by
  sorry

/-- 3.2: a hypergeometric antidifference of a sequence with infinitely many nonzero terms is a
rational multiple of it (Petkovšek–Wilf–Zeilberger, (5.2.1), p. 77). -/
theorem IsHypergeometricTerm.exists_eval_mul_eq_eval_mul [CharZero K] {z t : ℕ → K}
    (hz : IsHypergeometricTerm z) (hzt : fwdDiff 1 z = t) (ht : ∃ᶠ k : ℕ in atTop, t k ≠ 0) :
    ∃ u v : K[X], v ≠ 0 ∧ ∀ k : ℕ, v.eval (k : K) * z k = u.eval (k : K) * t k := by
  sorry

/-- 3.3: the operator `x ↦ a · x(X + 1) - b(X - 1) · x` of Gosper's equation
(Petkovšek–Wilf–Zeilberger, (5.2.6), p. 78). -/
def gosperOp (a b : K[X]) : K[X] →ₗ[K] K[X] :=
  LinearMap.mulLeft K a ∘ₗ taylor 1 - LinearMap.mulLeft K (b.comp (X - 1))

/-- 3.3: the defining equation of `gosperOp` (proved API). -/
theorem gosperOp_apply (a b x : K[X]) :
    gosperOp a b x = a * x.comp (X + 1) - b.comp (X - 1) * x := by
  simp [gosperOp, taylor_apply]

/-- 3.3: rational solutions of Gosper's equation are polynomials
(Petkovšek–Wilf–Zeilberger, Theorem 5.2.1, p. 78). -/
theorem natDegree_eq_zero_of_gosper_eq [CharZero K] {a b c f g : K[X]}
    (hab : ∀ h : ℕ, IsCoprime a (b.comp (X + C (h : K)))) (hfg : IsCoprime f g) (hg : g ≠ 0)
    (h : a * f.comp (X + 1) * g - b.comp (X - 1) * f * g.comp (X + 1) =
      c * g * g.comp (X + 1)) :
    g.natDegree = 0 := by
  sorry

/-- 3.4: soundness: a polynomial solution of Gosper's equation gives the antidifference
`z(k) = b(k - 1) x(k) t(k) / c(k)` at every `k` with `p(k) c(k) c(k + 1) ≠ 0`
(Petkovšek–Wilf–Zeilberger, p. 79). -/
theorem IsGosperForm.sub_eq {p q a b c x : K[X]} {t : ℕ → K}
    (hG : IsGosperForm p q a b c)
    (ht : ∀ k : ℕ, p.eval (k : K) * t (k + 1) = q.eval (k : K) * t k)
    (hx : gosperOp a b x = c) {k : ℕ} (hpk : p.eval (k : K) ≠ 0) (hck : c.eval (k : K) ≠ 0)
    (hck' : c.eval ((k : K) + 1) ≠ 0) :
    b.eval ((k : K)) * x.eval ((k : K) + 1) * t (k + 1) / c.eval ((k : K) + 1) -
        b.eval ((k : K) - 1) * x.eval (k : K) * t k / c.eval (k : K) = t k := by
  sorry

/-- 3.4: Gosper's theorem: a hypergeometric term with infinitely many nonzero terms is
Gosper-summable if and only if Gosper's equation has a polynomial solution
(Petkovšek–Wilf–Zeilberger, Section 5.2, pp. 77–79; Kauers–Paule, Section 5.4, pp. 99–101). -/
theorem IsGosperForm.isGosperSummable_iff [CharZero K] {p q a b c : K[X]} {t : ℕ → K}
    (hp : p ≠ 0) (hG : IsGosperForm p q a b c)
    (ht : ∀ k : ℕ, p.eval (k : K) * t (k + 1) = q.eval (k : K) * t k)
    (ht₀ : ∃ᶠ k : ℕ in atTop, t k ≠ 0) :
    IsGosperSummable t ↔ ∃ x : K[X], gosperOp a b x = c := by
  sorry

/-- 3.5: the degree of a nonzero polynomial solution when the leading terms do not cancel
(Petkovšek–Wilf–Zeilberger, Section 5.4, Case 1, p. 87). -/
theorem natDegree_add_max_of_gosperOp_eq {a b c x : K[X]} (hx₀ : x ≠ 0)
    (hab : a.natDegree ≠ b.natDegree ∨ a.leadingCoeff ≠ b.leadingCoeff)
    (hx : gosperOp a b x = c) :
    x.natDegree + max a.natDegree b.natDegree = c.natDegree ∧ c ≠ 0 := by
  sorry

/-- 3.5: the degree of a nonzero polynomial solution when the leading terms cancel
(Petkovšek–Wilf–Zeilberger, Section 5.4, Case 2, p. 87). -/
theorem natDegree_cases_of_gosperOp_eq {a b c x : K[X]} (hx₀ : x ≠ 0)
    (hdeg : a.natDegree = b.natDegree) (hlc : a.leadingCoeff = b.leadingCoeff)
    (hx : gosperOp a b x = c) :
    (x.natDegree + a.natDegree = c.natDegree + 1 ∧ c ≠ 0) ∨
      (x.natDegree : K) * a.leadingCoeff = (b.comp (X - 1)).nextCoeff - a.nextCoeff := by
  sorry

open Classical in
/-- 3.5: the degree bound `max (deg c + 1) d₀`, where `d₀` is the natural number with
`d₀ · lc a = B - A`, with `A = nextCoeff a` and `B = nextCoeff (b(X - 1))`, when there is one
and `0` otherwise (a coarsening of the candidate degrees of Gosper's algorithm, Step 3.1,
Petkovšek–Wilf–Zeilberger, p. 88). -/
def gosperDegreeBound (a b c : K[X]) : ℕ :=
  max (c.natDegree + 1)
    (if h : ∃ d : ℕ, (d : K) * a.leadingCoeff = (b.comp (X - 1)).nextCoeff - a.nextCoeff
      then Nat.find h else 0)

/-- 3.5: every polynomial solution of Gosper's equation has degree at most the bound. -/
theorem natDegree_le_gosperDegreeBound [CharZero K] {a b c x : K[X]} (ha : a ≠ 0)
    (hx : gosperOp a b x = c) : x.natDegree ≤ gosperDegreeBound a b c := by
  sorry

/-- 3.5: the decision theorem: Gosper-summability is the existence of a solution of Gosper's
equation of degree at most `gosperDegreeBound a b c`. -/
theorem IsGosperForm.isGosperSummable_iff_exists_natDegree_le [CharZero K] {p q a b c : K[X]}
    {t : ℕ → K} (hp : p ≠ 0) (hG : IsGosperForm p q a b c)
    (ht : ∀ k : ℕ, p.eval (k : K) * t (k + 1) = q.eval (k : K) * t k)
    (ht₀ : ∃ᶠ k : ℕ in atTop, t k ≠ 0) :
    IsGosperSummable t ↔
      ∃ x : K[X], x.natDegree ≤ gosperDegreeBound a b c ∧ gosperOp a b x = c := by
  sorry

/-- 3.5: Gosper's homogeneous equation has at most a line of polynomial solutions. -/
theorem finrank_ker_gosperOp_le_one [CharZero K] {a : K[X]} (ha : a ≠ 0) (b : K[X]) :
    FiniteDimensional K (LinearMap.ker (gosperOp a b)) ∧
      Module.finrank K (LinearMap.ker (gosperOp a b)) ≤ 1 := by
  sorry

end Layer3

/-! ## Layer 4: rational functions of two variables and bivariate hypergeometric terms -/

section Layer4

/-- 4.1: the field of rational functions in `n = X 0` and `k = X 1`. -/
abbrev RatFunc₂ (K : Type*) [Field K] : Type _ := FractionRing (MvPolynomial (Fin 2) K)

variable {K : Type*} [Field K]

namespace RatFunc₂

/-- 4.1: the shift `P(n, k) ↦ P(n + s, k + t)` of bivariate polynomials. -/
def polyShift (s t : ℤ) : MvPolynomial (Fin 2) K →ₐ[K] MvPolynomial (Fin 2) K :=
  MvPolynomial.aeval ![MvPolynomial.X 0 + MvPolynomial.C (s : K),
    MvPolynomial.X 1 + MvPolynomial.C (t : K)]

/-- 4.1: the shift of polynomials followed by the embedding into rational functions is
injective; it makes `shift` well defined. -/
theorem polyShift_injective (s t : ℤ) :
    Function.Injective ((IsScalarTower.toAlgHom K (MvPolynomial (Fin 2) K) (RatFunc₂ K)).comp
      (polyShift s t)) := by
  have h : ∀ P, polyShift (K := K) (-s) (-t) (polyShift s t P) = P := by
    intro P
    induction P using MvPolynomial.induction_on with
    | C a => simp [polyShift]
    | add P Q hP hQ => rw [map_add, map_add, hP, hQ]
    | mul_X P i hP =>
      rw [map_mul, map_mul, hP]
      congr 1
      fin_cases i <;> simp [polyShift]
  intro P Q hPQ
  have h₂ : polyShift s t P = polyShift s t Q :=
    IsFractionRing.injective (MvPolynomial (Fin 2) K) (RatFunc₂ K) hPQ
  have := congrArg (polyShift (K := K) (-s) (-t)) h₂
  rwa [h, h] at this

/-- 4.1: the shift `R(n, k) ↦ R(n + s, k + t)` of rational functions. -/
def shift (s t : ℤ) : RatFunc₂ K →ₐ[K] RatFunc₂ K :=
  IsFractionRing.liftAlgHom (polyShift_injective s t)

/-- 4.1: a polynomial `p(n)` in `n` alone, as a rational function of `n, k`. -/
def polyN : K[X] →ₐ[K] RatFunc₂ K :=
  (IsScalarTower.toAlgHom K (MvPolynomial (Fin 2) K) (RatFunc₂ K)).comp
    (Polynomial.aeval (MvPolynomial.X 0))

/-- 4.1: shifts compose additively. -/
theorem shift_shift (s t s' t' : ℤ) (x : RatFunc₂ K) :
    shift s t (shift s' t' x) = shift (s + s') (t + t') x := by
  sorry

/-- 4.1: the shift `(0, 0)` is the identity. -/
theorem shift_zero_zero (x : RatFunc₂ K) : shift 0 0 x = x := by
  sorry

/-- 4.1: a rational function invariant under `k ↦ k + 1` is a quotient of polynomials in `n`
alone. -/
theorem exists_eq_polyN_div_of_shift_eq [CharZero K] {r : RatFunc₂ K} (hr : shift 0 1 r = r) :
    ∃ p q : K[X], q ≠ 0 ∧ r = polyN p / polyN q := by
  sorry

end RatFunc₂

/-- 4.1: the value `P(n, k)` of a bivariate polynomial at `(n, k) : ℕ × ℤ`. -/
abbrev evalNK (n : ℕ) (k : ℤ) (P : MvPolynomial (Fin 2) K) : K :=
  MvPolynomial.eval ![(n : K), (k : K)] P

/-- 4.2: `F(n + 1, k) = u(n, k) F(n, k)` and `F(n, k + 1) = v(n, k) F(n, k)` with the
denominators of reduced representations `u = P₁ / Q₁`, `v = P₂ / Q₂` cleared, at every
`(n, k) : ℕ × ℤ` (adapted from Kauers–Paule, p. 93: cleared, reduced, and with `k ∈ ℤ`).
In characteristic `0`, reducedness (`IsRelPrime`) makes the relations constrain `F` at every
point but the finitely many common zeros of `P₁, Q₁` and of `P₂, Q₂`. -/
def HasShiftQuotients [CharZero K] (F : ℕ → ℤ → K) (u v : RatFunc₂ K) : Prop :=
  ∃ P₁ Q₁ P₂ Q₂ : MvPolynomial (Fin 2) K, Q₁ ≠ 0 ∧ Q₂ ≠ 0 ∧ IsRelPrime P₁ Q₁ ∧ IsRelPrime P₂ Q₂ ∧
    algebraMap _ (RatFunc₂ K) P₁ / algebraMap _ _ Q₁ = u ∧
    algebraMap _ (RatFunc₂ K) P₂ / algebraMap _ _ Q₂ = v ∧
    ∀ (n : ℕ) (k : ℤ), evalNK n k Q₁ * F (n + 1) k = evalNK n k P₁ * F n k ∧
      evalNK n k Q₂ * F n (k + 1) = evalNK n k P₂ * F n k

/-- 4.2: `F` is a *bivariate hypergeometric term* (Kauers–Paule, p. 93). -/
def IsHypergeometricTerm₂ [CharZero K] (F : ℕ → ℤ → K) : Prop :=
  ∃ u v : RatFunc₂ K, HasShiftQuotients F u v

/-- 4.2: the compatibility of the shift quotients (Kauers–Paule, p. 93), when the nonzero
values of `F` lie on no algebraic curve. -/
theorem HasShiftQuotients.compat [CharZero K] {F : ℕ → ℤ → K} {u v : RatFunc₂ K}
    (h : HasShiftQuotients F u v)
    (hF : ∀ D : MvPolynomial (Fin 2) K, D ≠ 0 → ∃ (n : ℕ) (k : ℤ), F n k ≠ 0 ∧ evalNK n k D ≠ 0) :
    RatFunc₂.shift 0 1 u * v = RatFunc₂.shift 1 0 v * u := by
  sorry

/-- 4.3: the data of a *proper hypergeometric term*
`F(n, k) = P(n, k) ∏ᵢ (aᵢ n + bᵢ k + cᵢ)! / ∏ᵢ (uᵢ n + vᵢ k + wᵢ)! · z^k`
(Petkovšek–Wilf–Zeilberger, (4.4.1), p. 64). -/
structure ProperHypergeometricTerm (K : Type*) [Field K] where
  /-- The polynomial factor `P(n, k)`. -/
  poly : MvPolynomial (Fin 2) K
  /-- The arguments `(aᵢ, bᵢ, cᵢ)` of the factorials in the numerator. -/
  num : List (ℤ × ℤ × K)
  /-- The arguments `(uᵢ, vᵢ, wᵢ)` of the factorials in the denominator. -/
  den : List (ℤ × ℤ × K)
  /-- The base `z`. -/
  base : K

/-- 4.3: the factorial ratio `(ℓ + d)! / ℓ!`: `(ℓ + 1)_d` for `d ≥ 0` and
`1 / (ℓ + d + 1)_{-d}` for `d < 0`. -/
def factorialRatio {L : Type*} [Field L] (ℓ : L) (d : ℤ) : L :=
  if 0 ≤ d then (ascPochhammer L d.toNat).eval (ℓ + 1)
  else ((ascPochhammer L (-d).toNat).eval (ℓ + d + 1))⁻¹

/-- 4.3: the cocycle identity of factorial ratios, when `ℓ` is no integer. -/
theorem factorialRatio_add {L : Type*} [Field L] (ℓ : L) (hℓ : ∀ m : ℤ, ℓ + m ≠ 0) (d e : ℤ) :
    factorialRatio ℓ (d + e) = factorialRatio ℓ d * factorialRatio (ℓ + d) e := by
  sorry

/-- 4.3: factorial ratios at a non-integer `ℓ` do not vanish. -/
theorem factorialRatio_ne_zero {L : Type*} [Field L] (ℓ : L) (hℓ : ∀ m : ℤ, ℓ + m ≠ 0) (d : ℤ) :
    factorialRatio ℓ d ≠ 0 := by
  sorry

namespace ProperHypergeometricTerm

/-- 4.3: the affine form `a n + b k + c`. -/
def linearForm (abc : ℤ × ℤ × K) : MvPolynomial (Fin 2) K :=
  abc.1 • MvPolynomial.X 0 + abc.2.1 • MvPolynomial.X 1 + MvPolynomial.C abc.2.2

/-- 4.3: the shift ratio `F(n + s, k + t) / F(n, k)` of a proper hypergeometric term, a rational
function of `n, k`. -/
def shiftRatio (F : ProperHypergeometricTerm K) (s t : ℕ) : RatFunc₂ K :=
  algebraMap _ (RatFunc₂ K) (RatFunc₂.polyShift s t F.poly) / algebraMap _ _ F.poly *
    (F.num.map fun abc ↦ factorialRatio (algebraMap _ (RatFunc₂ K) (linearForm abc))
      (abc.1 * s + abc.2.1 * t)).prod /
    (F.den.map fun abc ↦ factorialRatio (algebraMap _ (RatFunc₂ K) (linearForm abc))
      (abc.1 * s + abc.2.1 * t)).prod *
    algebraMap K (RatFunc₂ K) F.base ^ t

/-- 4.3: the shift ratios form a cocycle. -/
theorem shiftRatio_add [CharZero K] (F : ProperHypergeometricTerm K) (s t s' t' : ℕ) :
    F.shiftRatio (s + s') (t + t') =
      RatFunc₂.shift s t (F.shiftRatio s' t') * F.shiftRatio s t := by
  sorry

/-- 4.3: the shift ratios of a term with `P ≠ 0` do not vanish, provided `z ≠ 0` or `t = 0`, and
the ratio at `(0, 0)` is `1`. -/
theorem shiftRatio_ne_zero [CharZero K] (F : ProperHypergeometricTerm K) (hF : F.poly ≠ 0)
    (s t : ℕ) (hz : F.base ≠ 0 ∨ t = 0) : F.shiftRatio s t ≠ 0 ∧ F.shiftRatio 0 0 = 1 := by
  sorry

/-- 5.1: the sum `α` of the absolute values of the coefficients of `n` in the factorials. -/
def nWeight (F : ProperHypergeometricTerm K) : ℕ :=
  (F.num.map fun abc ↦ abc.1.natAbs).sum + (F.den.map fun abc ↦ abc.1.natAbs).sum

/-- 5.1: the sum `β` of the absolute values of the coefficients of `k` in the factorials. -/
def kWeight (F : ProperHypergeometricTerm K) : ℕ :=
  (F.num.map fun abc ↦ abc.2.1.natAbs).sum + (F.den.map fun abc ↦ abc.2.1.natAbs).sum

end ProperHypergeometricTerm

end Layer4

/-! ## Layer 5: Sister Celine's theorem and Zeilberger's theorem -/

section Layer5

variable {K : Type*} [Field K]

namespace ProperHypergeometricTerm

/-- 5.1: Sister Celine's theorem: a nonzero `k`-free operator annihilates a proper
hypergeometric term, with `I = 2α + 1` shifts in `k` and `J = deg_k P + 2β(2α + 1)` shifts in
`n` (Petkovšek–Wilf–Zeilberger, Theorem 4.4.1, p. 65). -/
theorem exists_annihilator [CharZero K] (F : ProperHypergeometricTerm K) :
    ∃ c : ℕ → ℕ → K[X],
      (∃ i ≤ 2 * F.nWeight + 1, ∃ j ≤ F.poly.degreeOf 1 + 2 * F.kWeight * (2 * F.nWeight + 1),
        c i j ≠ 0) ∧
      ∑ i ∈ range (2 * F.nWeight + 2),
        ∑ j ∈ range (F.poly.degreeOf 1 + 2 * F.kWeight * (2 * F.nWeight + 1) + 1),
          RatFunc₂.polyN (c i j) * F.shiftRatio j i = 0 := by
  sorry

/-- 5.2: a nonzero annihilating operator yields a telescoper
(Petkovšek–Wilf–Zeilberger, proof of Theorem 6.2.1, pp. 107–108). -/
theorem exists_telescoper_of_annihilator [CharZero K] (F : ProperHypergeometricTerm K)
    (I J : ℕ) (c : ℕ → ℕ → K[X]) (hc : ∃ i ≤ I, ∃ j ≤ J, c i j ≠ 0)
    (hL : ∑ i ∈ range (I + 1), ∑ j ∈ range (J + 1),
      RatFunc₂.polyN (c i j) * F.shiftRatio j i = 0) :
    ∃ (J' : ℕ) (a : Fin (J' + 1) → K[X]), (∃ j, a j ≠ 0) ∧ ∃ R : RatFunc₂ K,
      ∑ j, RatFunc₂.polyN (a j) * F.shiftRatio j 0 =
        RatFunc₂.shift 0 1 R * F.shiftRatio 0 1 - R := by
  sorry

/-- 5.3: Zeilberger's theorem: every proper hypergeometric term has a telescoper
(Petkovšek–Wilf–Zeilberger, Theorem 6.2.1, p. 107; Kauers–Paule, Theorem 5.1, p. 107). -/
theorem exists_telescoper [CharZero K] (F : ProperHypergeometricTerm K) :
    ∃ (J : ℕ) (a : Fin (J + 1) → K[X]), (∃ j, a j ≠ 0) ∧ ∃ R : RatFunc₂ K,
      ∑ j, RatFunc₂.polyN (a j) * F.shiftRatio j 0 =
        RatFunc₂.shift 0 1 R * F.shiftRatio 0 1 - R := by
  sorry

end ProperHypergeometricTerm

/-- 5.4: a telescoping identity of rational functions holds for the values of `F` off a proper
algebraic curve, with `G(n, k) = U(n, k) F(n, k) / V(n, k)`. -/
theorem HasShiftQuotients.exists_telescoping [CharZero K] {F : ℕ → ℤ → K} {u v : RatFunc₂ K}
    (hF : HasShiftQuotients F u v) {J : ℕ} (a : Fin (J + 1) → K[X])
    {U V : MvPolynomial (Fin 2) K} (hV : V ≠ 0)
    (h : ∑ j : Fin (J + 1), RatFunc₂.polyN (a j) * ∏ i ∈ range j, RatFunc₂.shift i 0 u =
      RatFunc₂.shift 0 1 (algebraMap _ _ U / algebraMap _ _ V) * v -
        algebraMap _ _ U / algebraMap _ _ V) :
    ∃ D : MvPolynomial (Fin 2) K, D ≠ 0 ∧ ∀ (n : ℕ) (k : ℤ), evalNK n k D ≠ 0 →
      ∑ j : Fin (J + 1), (a j).eval (n : K) * F (n + j) k =
        evalNK n (k + 1) U / evalNK n (k + 1) V * F n (k + 1) -
          evalNK n k U / evalNK n k V * F n k := by
  sorry

/-- 5.5: the recurrence for a definite sum from a telescoping relation with finitely supported
terms (Petkovšek–Wilf–Zeilberger, (6.1.3)–(6.1.4), pp. 104–105). -/
theorem sum_mul_finsum_eq_zero_of_telescoping {R : Type*} [CommRing R] {J : ℕ}
    (a : Fin (J + 1) → R[X]) {F G : ℕ → ℤ → R} {n : ℕ}
    (h : ∀ k : ℤ, ∑ j : Fin (J + 1), (a j).eval (n : R) * F (n + j) k = G n (k + 1) - G n k)
    (hF : ∀ j ≤ J, (F (n + j)).HasFiniteSupport) (hG : (G n).HasFiniteSupport) :
    ∑ j : Fin (J + 1), (a j).eval (n : R) * ∑ᶠ k, F (n + j) k = 0 := by
  sorry

end Layer5

/-! ## Layer 6: Wilf–Zeilberger pairs -/

section Layer6

variable {E : Type*} [AddCommGroup E]

/-- 6.1: `(F, G)` is a *WZ pair* if `F(n + 1, k) - F(n, k) = G(n, k + 1) - G(n, k)`
(Petkovšek–Wilf–Zeilberger, (7.1.2), p. 124). -/
def IsWZPair (F G : ℕ → ℤ → E) : Prop :=
  ∀ (n : ℕ) (k : ℤ), F (n + 1) k - F n k = G n (k + 1) - G n k

variable [TopologicalSpace E] [IsTopologicalAddGroup E] [T2Space E]

/-- 6.2: WZ certification with symmetric partial sums (Petkovšek–Wilf–Zeilberger,
Theorem 7.1.1, (7.1.7), p. 127). -/
theorem IsWZPair.hasSum_symmetricIcc_eq {F G : ℕ → ℤ → E} (h : IsWZPair F G)
    (hG_top : ∀ n, Tendsto (G n) atTop (𝓝 0)) (hG_bot : ∀ n, Tendsto (G n) atBot (𝓝 0))
    {S : ℕ → E} (hS : ∀ n, HasSum (F n) (S n) (SummationFilter.symmetricIcc ℤ)) (n : ℕ) :
    S n = S 0 := by
  sorry

/-- 6.2: WZ certification for unconditionally summable `F(n, ·)`. -/
theorem IsWZPair.tsum_eq {F G : ℕ → ℤ → E} (h : IsWZPair F G)
    (hG_top : ∀ n, Tendsto (G n) atTop (𝓝 0)) (hG_bot : ∀ n, Tendsto (G n) atBot (𝓝 0))
    (hF : ∀ n, Summable (F n)) (n : ℕ) :
    ∑' k, F n k = ∑' k, F 0 k := by
  sorry

/-- 6.2: the one-sided form: for `k` ranging over `ℕ`, `S(n + 1) - S(n) = -G(n, 0)`. -/
theorem tendsto_sum_range_sub_of_wz {F G : ℕ → ℕ → E}
    (h : ∀ n k : ℕ, F (n + 1) k - F n k = G n (k + 1) - G n k)
    (hG : ∀ n, Tendsto (G n) atTop (𝓝 0)) {S : ℕ → E}
    (hS : ∀ n, Tendsto (fun N ↦ ∑ k ∈ range N, F n k) atTop (𝓝 (S n))) (n : ℕ) :
    S (n + 1) - S n = -G n 0 := by
  sorry

/-- 6.3: the companion identity `∑_{n ≥ 0} G(n, k) = ∑_{j ≤ k - 1} (f_j - F(0, j))`
(Petkovšek–Wilf–Zeilberger, Theorem 7.1.1, (7.1.8), p. 127). -/
theorem IsWZPair.tendsto_sum_Ico_companion {F G : ℕ → ℤ → E} (h : IsWZPair F G) {f g : ℤ → E}
    (hF₁ : ∀ k, Tendsto (fun n ↦ F n k) atTop (𝓝 (f k)))
    (hg : ∀ k, Tendsto (fun N ↦ ∑ n ∈ range N, G n k) atTop (𝓝 (g k)))
    (hG₂ : Tendsto g atBot (𝓝 0)) (k : ℤ) :
    Tendsto (fun L : ℕ ↦ ∑ j ∈ Ico (-(L : ℤ)) k, (f j - F 0 j)) atTop (𝓝 (g k)) := by
  sorry

-- The Mathlib names that the README gives in code font.

#check @Polynomial.eq_zero_of_infinite_isRoot
#check @Polynomial.resultant_eq_zero_iff
#check @Polynomial.isCoprime_iff_aeval_ne_zero
#check @Polynomial.nextCoeff
#check @Polynomial.natDegree_comp
#check @Polynomial.leadingCoeff_comp
#check @Polynomial.taylor_apply
#check @Polynomial.degreeLT
#check @Nat.choose_succ_right_eq
#check @ascPochhammer_succ_eval
#check @fwdDiff
#check @Finset.sum_range_sub
#check @Finset.sum_Ico_eq_sub
#check @IsFractionRing.liftAlgHom
#check @IsFractionRing.div_surjective
#check @IsRelPrime
#check @MvPolynomial.degreeOf
#check @LinearMap.pi
#check @Function.HasFiniteSupport
#check @finsum_sum_comm
#check @finsum_comp_equiv
#check @SummationFilter.symmetricIcc
#check @SummationFilter.hasSum_symmetricIcc_iff
#check @tendsto_nhds_unique

end Layer6

end TauCetiRoadmap.HypergeometricTermsAndCreativeTelescoping
