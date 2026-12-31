module

import Mathlib
import TauCeti.RingTheory.UniversallyCatenary

/-!
# Integral closure of ideals and reductions, Part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti APIs, each with `sorry`, together with the few
definitions they need:

* the valuative criterion for the integral closure of an ideal, over every ring and, for a
  Noetherian ring, with Noetherian valuation rings, and the criterion `r ∈ (I^c)‾ ↔ v̄_I(r) ≥ c`
  for the asymptotic Samuel function (Layer 7);
* the bounds `ht I ≤ ℓ(I) ≤ dim R` for the analytic spread (Layer 9);
* the Mori–Nagata theorem (Layer 10);
* Rees's characterization of analytically unramified local domains by finitely generated
  birational algebras (Layer 11);
* the existence and uniqueness of Rees valuations, the asymptotic Samuel function through them and
  its rationality, the asymptotic primes, Ratliff's theorems on parameter ideals and on the
  dimension formula, and the theorems of Burch and McAdam (Layer 12);
* the multiplicity theorems of Rees and Böger (Layer 13).

Every headline theorem of the roadmap is statable at the pins. Rees valuations are recorded as
Mathlib valuations `R → ℤᵐ⁰`, which are multiplicative: `v x ≤ 1` says that the additive value of
`x` is nonnegative. Their uniqueness is up to `Valuation.IsEquiv`.

The definitions `IsIntegralOverIdeal`, `idealIntegralClosure`, `fibreCone`, `analyticSpread`,
`hilbertSamuelFunction` and `multiplicityCoefficient` repeat, with the same bodies, those of
IntegralClosureOfIdealsAndReductions (whose last two repeat DeformationAndDerivedPatchingAlgebra
§§3.11–3.12), so that the statements below can be made without importing another roadmap.
-/

noncomputable section

open Polynomial IsLocalRing
open scoped WithZero ENNReal

namespace TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII

universe u v

/-! ## Conventions -/

section Conventions

variable {R : Type*} [CommRing R]

/-- An element `x` is integral over the ideal `I` when it is a root of a monic polynomial whose
coefficient of `X ^ i` lies in `I ^ (deg - i)` (IntegralClosureOfIdealsAndReductions, Conventions;
Huneke–Swanson, Definition 1.1.1). -/
def IsIntegralOverIdeal (I : Ideal R) (x : R) : Prop :=
  ∃ p : R[X], p.Monic ∧
    (∀ i, p.coeff i ∈ I ^ (p.natDegree - i)) ∧ p.eval x = 0

/-- The integral closure `Ī` of an ideal, the ideal spanned by the elements integral over it
(IntegralClosureOfIdealsAndReductions, Conventions and §1.1, where these elements are shown to
form an ideal). -/
def idealIntegralClosure (I : Ideal R) : Ideal R :=
  Ideal.span {x | IsIntegralOverIdeal I x}

/-- The fibre cone `R[It] / m R[It] = ⊕ Iⁿ / m Iⁿ` of an ideal of a local ring
(IntegralClosureOfIdealsAndReductions, §2.1). -/
abbrev fibreCone [IsLocalRing R] (I : Ideal R) : Type _ :=
  reesAlgebra I ⧸ (maximalIdeal R).map (algebraMap R (reesAlgebra I))

/-- The analytic spread `ℓ(I)`, the Krull dimension of the fibre cone
(IntegralClosureOfIdealsAndReductions, §2.1). -/
def analyticSpread [IsLocalRing R] (I : Ideal R) : WithBot ℕ∞ :=
  ringKrullDim (fibreCone I)

end Conventions

section Multiplicity

variable (A : Type u) [CommRing A]
variable (M : Type v) [AddCommGroup M] [Module A M]

/-- The cumulative Hilbert–Samuel function `n ↦ length (M / I^(n+1) M)`
(IntegralClosureOfIdealsAndReductions, Conventions, repeating
DeformationAndDerivedPatchingAlgebra §3.11). -/
def hilbertSamuelFunction (I : Ideal A) (n : ℕ) : ℕ∞ :=
  Module.length A (M ⧸ (I ^ (n + 1) • (⊤ : Submodule A M)))

/-- `d!` times the coefficient of `X ^ d` (IntegralClosureOfIdealsAndReductions, Conventions,
repeating DeformationAndDerivedPatchingAlgebra §3.12). On the Hilbert–Samuel polynomial at
`d = dim Supp M` it is the multiplicity `e(I; M)`. -/
def multiplicityCoefficient (d : ℕ) (P : Polynomial ℚ) : ℚ :=
  (Nat.factorial d : ℚ) * P.coeff d

/-- `P` is the Hilbert–Samuel polynomial of `I` on `M`: it agrees with the cumulative
Hilbert–Samuel function for all large arguments (README, Conventions). -/
def IsHilbertSamuelPolynomial (I : Ideal A) (P : ℚ[X]) : Prop :=
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    ∃ t : ℕ, hilbertSamuelFunction A M I n = t ∧ P.eval (n : ℚ) = (t : ℚ)

end Multiplicity

/-! ## Layer 7: valuations and the valuative criterion -/

section Valuative

variable {R : Type*} [CommRing R]

/-- The order `ord_I(x) = sup {k : x ∈ I ^ k} ∈ ℕ ∪ {∞}` of `x` with respect to `I` (README,
Conventions; Huneke–Swanson, Definition 6.7.7). -/
def idealOrder (I : Ideal R) (x : R) : ℕ∞ :=
  ⨆ (k : ℕ) (_ : x ∈ I ^ k), (k : ℕ∞)

/-- The asymptotic Samuel function `v̄_I(x)`, the supremum over `n ≥ 1` of `ord_I(xⁿ) / n`; the
sequence converges to it (README §7.6; Lejeune-Jalabert–Teissier, Définition 0.2.3;
Huneke–Swanson, Definition 6.9.3). -/
def asymptoticSamuelFunction (I : Ideal R) (x : R) : ℝ≥0∞ :=
  ⨆ n : ℕ, (idealOrder I (x ^ (n + 1)) : ℝ≥0∞) / ((n + 1 : ℕ) : ℝ≥0∞)

/-- **Valuative criterion.** For every ring `R`, ideal `I` and `r ∈ R`, `r ∈ Ī` exactly when
`φ(r) ∈ φ(I)V` for every ring map `φ` from `R` to a valuation ring `V` (README §7.3 (b);
Huneke–Swanson, Theorem 6.8.3). -/
theorem mem_idealIntegralClosure_iff_forall_valuationRing {R : Type u} [CommRing R]
    (I : Ideal R) (r : R) :
    r ∈ idealIntegralClosure I ↔
      ∀ (V : Type u) [CommRing V] [IsDomain V] [ValuationRing V] (φ : R →+* V),
        φ r ∈ I.map φ := by
  sorry

/-- **Valuative criterion, Noetherian form.** Over a Noetherian ring it suffices to test the
Noetherian valuation rings, that is the fields and the discrete valuation rings (README §7.3 (c);
Huneke–Swanson, Theorem 6.8.3 (3), with the fields `κ(P)` included). -/
theorem mem_idealIntegralClosure_iff_forall_isNoetherianRing_valuationRing {R : Type u}
    [CommRing R] [IsNoetherianRing R] (I : Ideal R) (r : R) :
    r ∈ idealIntegralClosure I ↔
      ∀ (V : Type u) [CommRing V] [IsDomain V] [ValuationRing V] [IsNoetherianRing V]
        (φ : R →+* V), φ r ∈ I.map φ := by
  sorry

/-- For a Noetherian ring, `r ∈ (I^c)‾` exactly when `v̄_I(r) ≥ c` (README §7.6;
Huneke–Swanson, Corollary 6.9.1 and Lemma 6.9.2). -/
theorem natCast_le_asymptoticSamuelFunction_iff [IsNoetherianRing R] (I : Ideal R) (r : R)
    (c : ℕ) :
    (c : ℝ≥0∞) ≤ asymptoticSamuelFunction I r ↔ r ∈ idealIntegralClosure (I ^ c) := by
  sorry

end Valuative

/-! ## Layer 8: heights, the dimension formula and dimensions of Rees algebras -/

/-- A domain satisfies the dimension formula when for every finitely generated extension domain
`S` and every prime `Q` of `S`, `ht Q + trdeg_{κ(Q ∩ R)} κ(Q) = ht (Q ∩ R) + trdeg_R S`, the
residue fields related by `Ideal.ResidueField.map` (README §8.1 (c); Huneke–Swanson,
Definition B.3.3). -/
def SatisfiesDimensionFormula (R : Type u) [CommRing R] [IsDomain R] : Prop :=
  ∀ (S : Type u) [CommRing S] [IsDomain S] [Algebra R S] [Algebra.FiniteType R S],
    Function.Injective (algebraMap R S) →
    ∀ (Q : Ideal S) [Q.IsPrime],
      letI := (Ideal.ResidueField.map (Q.under R) Q (algebraMap R S) rfl).toAlgebra
      (Q.height : Cardinal) + Algebra.trdeg (Q.under R).ResidueField Q.ResidueField =
        ((Q.under R).height : Cardinal) + Algebra.trdeg R S

/-! ## Layer 9: reductions, superficial elements and the analytic spread -/

/-- For a proper ideal `I` of a Noetherian local ring, `ht I ≤ ℓ(I) ≤ dim R` (README §9.6;
Huneke–Swanson, Corollaries 8.3.9 and 8.4.3). -/
theorem height_le_analyticSpread_and_analyticSpread_le_ringKrullDim {R : Type*} [CommRing R]
    [IsLocalRing R] [IsNoetherianRing R] {I : Ideal R} (hI : I ≠ ⊤) :
    (I.height : WithBot ℕ∞) ≤ analyticSpread I ∧ analyticSpread I ≤ ringKrullDim R := by
  sorry

/-! ## Layer 10: Krull domains and formally equidimensional local rings -/

/-- A Krull domain (README §10.2; Huneke–Swanson, Definition 4.10.1): its localization at every
height-one prime is a Noetherian integrally closed domain, it is the intersection of these
localizations inside its fraction field (an element of the fraction field that is a fraction with
denominator outside `P`, for every height-one prime `P`, lies in the ring), and every nonzero
element lies in only finitely many height-one primes. -/
def IsKrullDomain (A : Type*) [CommRing A] [IsDomain A] : Prop :=
  (∀ (P : Ideal A) [P.IsPrime], P.height = 1 →
      IsNoetherianRing (Localization.AtPrime P) ∧ IsIntegrallyClosed (Localization.AtPrime P)) ∧
    (∀ x : FractionRing A,
      (∀ (P : Ideal A) [P.IsPrime], P.height = 1 →
        ∃ a : A, ∃ s ∈ P.primeCompl,
          x * algebraMap A (FractionRing A) s = algebraMap A (FractionRing A) a) →
      x ∈ (algebraMap A (FractionRing A)).range) ∧
    ∀ a : A, a ≠ 0 → {P : Ideal A | P.IsPrime ∧ P.height = 1 ∧ a ∈ P}.Finite

/-- **Mori–Nagata.** The integral closure of a Noetherian domain in its fraction field is a Krull
domain (README §10.2 (e); Huneke–Swanson, Theorem 4.10.5, with the errata's proof). -/
theorem isKrullDomain_integralClosure {R : Type*} [CommRing R] [IsDomain R]
    [IsNoetherianRing R] :
    IsKrullDomain (integralClosure R (FractionRing R)) := by
  sorry

/-- A local ring is formally equidimensional (quasi-unmixed) when its completion is
equidimensional: every minimal prime `q` of the completion `R̂` has `dim R̂/q = dim R̂` (README
§10.3; Huneke–Swanson, Definition B.4.1). The Noetherian hypothesis is carried by the statements
that use it. -/
def IsFormallyEquidimensional (R : Type*) [CommRing R] [IsLocalRing R] : Prop :=
  ∀ q ∈ minimalPrimes (AdicCompletion (maximalIdeal R) R),
    ringKrullDim (AdicCompletion (maximalIdeal R) R ⧸ q) =
      ringKrullDim (AdicCompletion (maximalIdeal R) R)

/-- A ring is locally formally equidimensional when its localization at every prime is formally
equidimensional (README §10.3; the hypothesis of Huneke–Swanson, Theorem 5.4.1 and Lemma B.4.7). -/
def IsLocallyFormallyEquidimensional (R : Type*) [CommRing R] : Prop :=
  ∀ (P : Ideal R) [P.IsPrime], IsFormallyEquidimensional (Localization.AtPrime P)

/-! ## Layer 11: analytically unramified rings and finiteness -/

/-- **Rees.** A Noetherian local domain is analytically unramified exactly when every finitely
generated algebra between it and its fraction field has module-finite integral closure in the
fraction field (README §11.3; Huneke–Swanson, Theorem 9.2.2). -/
theorem isReduced_adicCompletion_iff_forall_fg_finite_integralClosure {R : Type*} [CommRing R]
    [IsDomain R] [IsLocalRing R] [IsNoetherianRing R] :
    IsReduced (AdicCompletion (maximalIdeal R) R) ↔
      ∀ S : Subalgebra R (FractionRing R), S.FG →
        Module.Finite S (integralClosure S (FractionRing R)) := by
  sorry

/-! ## Layer 12: Rees valuations, asymptotic primes and Ratliff's theorems -/

section ReesValuations

variable {R : Type*} [CommRing R]

/-- A set of Rees valuations of `I` (README §12.1; Huneke–Swanson, Definition 10.1.1): a finite
set of valuations `v : R → ℤᵐ⁰`, each nonnegative on `R` (`v x ≤ 1`), with support a minimal
prime and not trivial on the quotient by it (so that its valuation ring in `κ(supp v)` is a
discrete valuation ring), such that for every `n` the closure `(Iⁿ)‾` is the set of `x` with
`v(x) ≥ v(Iⁿ)` additively for every `v` in the set, that is with `v x ≤ v a` for some `a ∈ Iⁿ`,
and such that no member can be omitted. -/
def IsReesValuationSet (I : Ideal R) (S : Set (Valuation R ℤᵐ⁰)) : Prop :=
  S.Finite ∧
    (∀ v ∈ S, (∀ x, v x ≤ 1) ∧ v.supp ∈ minimalPrimes R ∧ ∃ x, v x ≠ 0 ∧ v x ≠ 1) ∧
    (∀ (n : ℕ) (x : R), x ∈ idealIntegralClosure (I ^ n) ↔ ∀ v ∈ S, ∃ a ∈ I ^ n, v x ≤ v a) ∧
    ∀ v ∈ S, ¬ ∀ (n : ℕ) (x : R),
      x ∈ idealIntegralClosure (I ^ n) ↔ ∀ w ∈ S \ {v}, ∃ a ∈ I ^ n, w x ≤ w a

/-- Uniqueness of Rees valuations: for an ideal in no minimal prime, any two sets of Rees
valuations agree up to equivalence of valuations (README §12.1 (c); Huneke–Swanson,
Theorem 10.1.6, with no Noetherian hypothesis). -/
theorem IsReesValuationSet.exists_isEquiv {I : Ideal R} (hI : ∀ P ∈ minimalPrimes R, ¬ I ≤ P)
    {S T : Set (Valuation R ℤᵐ⁰)} (hS : IsReesValuationSet I S) (hT : IsReesValuationSet I T) :
    ∀ w ∈ T, ∃ v ∈ S, v.IsEquiv w := by
  sorry

/-- **Existence of Rees valuations.** An ideal of a Noetherian ring that lies in no prime that is
both minimal and maximal has a set of Rees valuations (README §12.2 (a); Huneke–Swanson,
Theorem 10.2.2 (1), whose printed form omits the hypothesis, needed for the zero ideal of a
field). -/
theorem exists_isReesValuationSet [IsNoetherianRing R] (I : Ideal R)
    (hI : ∀ P ∈ minimalPrimes R, P.IsMaximal → ¬ I ≤ P) :
    ∃ S, IsReesValuationSet I S := by
  sorry

/-- The asymptotic Samuel function through Rees valuations: for naturals `p` and `q ≥ 1`,
`v̄_I(x) ≥ p / q` exactly when `vᵢ(x^q) ≥ vᵢ(I^p)` for every Rees valuation; when `I` lies in no
minimal prime this is `v̄_I = minᵢ vᵢ / vᵢ(I)` (README §12.3; Huneke–Swanson, Lemma 10.1.5). -/
theorem IsReesValuationSet.div_le_asymptoticSamuelFunction_iff [IsNoetherianRing R]
    {I : Ideal R} {S : Set (Valuation R ℤᵐ⁰)} (hS : IsReesValuationSet I S) (x : R) (p q : ℕ)
    (hq : 0 < q) :
    (p : ℝ≥0∞) / q ≤ asymptoticSamuelFunction I x ↔ ∀ v ∈ S, ∃ a ∈ I ^ p, v x ^ q ≤ v a := by
  sorry

/-- **Rees.** For every ideal of a Noetherian ring, the asymptotic Samuel function takes only
nonnegative rational values and `∞`: modulo each minimal prime it is computed by Rees valuations
or is `0` or `∞` (README §12.3; Huneke–Swanson, after Definition 6.9.3, and Lemma 10.1.5). -/
theorem asymptoticSamuelFunction_eq_top_or_exists_div [IsNoetherianRing R] (I : Ideal R) (x : R) :
    asymptoticSamuelFunction I x = ⊤ ∨
      ∃ p q : ℕ, 0 < q ∧ asymptoticSamuelFunction I x = (p : ℝ≥0∞) / q := by
  sorry

/-- **Ratliff.** For an ideal of a Noetherian ring in no minimal prime, the primes associated to
some `(Iⁿ)‾` are exactly the centres `{x | v x < 1}` of its Rees valuations (README §12.4;
Huneke–Swanson, Corollary 10.2.4). -/
theorem IsReesValuationSet.setOf_mem_associatedPrimes_eq [IsNoetherianRing R] {I : Ideal R}
    (hI : ∀ P ∈ minimalPrimes R, ¬ I ≤ P) {S : Set (Valuation R ℤᵐ⁰)}
    (hS : IsReesValuationSet I S) :
    {P : Ideal R | ∃ n : ℕ, P ∈ associatedPrimes R (R ⧸ idealIntegralClosure (I ^ n))} =
      {P : Ideal R | ∃ v ∈ S, ∀ x : R, x ∈ P ↔ v x < 1} := by
  sorry

end ReesValuations

section Ratliff

variable {R : Type*} [CommRing R]

/-- **Ratliff.** In a locally formally equidimensional Noetherian ring, if `x₀, …, xₙ` generate an
ideal of height at least `n + 1`, then `xₙ` is a nonzerodivisor modulo the closure of every power
of `(x₀, …, x_{n-1})` (README §12.5 (a); Huneke–Swanson, Theorem 5.4.1). -/
theorem mem_idealIntegralClosure_of_mul_mem_of_le_height [IsNoetherianRing R]
    (hR : IsLocallyFormallyEquidimensional R) {n : ℕ} (x : Fin (n + 1) → R)
    (hx : ((n + 1 : ℕ) : ℕ∞) ≤ (Ideal.span (Set.range x)).height) (m : ℕ) (r : R)
    (hr : r * x (Fin.last n) ∈
      idealIntegralClosure (Ideal.span (Set.range (x ∘ Fin.castSucc)) ^ m)) :
    r ∈ idealIntegralClosure (Ideal.span (Set.range (x ∘ Fin.castSucc)) ^ m) := by
  sorry

/-- **Ratliff.** In a locally formally equidimensional Noetherian ring, if `n` elements generate an
ideal `J` of height at least `n`, every prime associated to `(J^m)‾` has height `n` (README §12.5
(a); Huneke–Swanson, Corollary 5.4.2). -/
theorem height_eq_of_mem_associatedPrimes_idealIntegralClosure [IsNoetherianRing R]
    (hR : IsLocallyFormallyEquidimensional R) {n : ℕ} (x : Fin n → R)
    (hx : (n : ℕ∞) ≤ (Ideal.span (Set.range x)).height) (m : ℕ) {P : Ideal R}
    (hP : P ∈ associatedPrimes R (R ⧸ idealIntegralClosure (Ideal.span (Set.range x) ^ m))) :
    P.height = n := by
  sorry

/-- **Ratliff's dimension formula theorem.** For a Noetherian domain, being universally catenary,
satisfying the dimension formula and being locally formally equidimensional are equivalent
(README §12.5 (c); Huneke–Swanson, Theorem B.5.1). -/
theorem tfae_isUniversallyCatenary_satisfiesDimensionFormula {R : Type u} [CommRing R]
    [IsDomain R] [IsNoetherianRing R] :
    List.TFAE [TauCeti.Excellence.IsUniversallyCatenary R, SatisfiesDimensionFormula R,
      IsLocallyFormallyEquidimensional R] := by
  sorry

end Ratliff

section Spread

variable {R : Type*} [CommRing R] [IsLocalRing R]

/-- **McAdam.** For a proper ideal `I` of a formally equidimensional Noetherian local ring, the
maximal ideal is associated to some `(Iⁿ)‾` exactly when `ℓ(I) = dim R` (README §12.6 (c);
Huneke–Swanson, Theorem 5.4.6). -/
theorem exists_maximalIdeal_mem_associatedPrimes_iff_analyticSpread_eq [IsNoetherianRing R]
    (hR : IsFormallyEquidimensional R) {I : Ideal R} (hI : I ≠ ⊤) :
    (∃ n : ℕ, maximalIdeal R ∈ associatedPrimes R (R ⧸ idealIntegralClosure (I ^ n))) ↔
      analyticSpread I = ringKrullDim R := by
  sorry

/-- **Burch.** For a proper ideal `I` of a Noetherian local ring with `ℓ(I) = dim R`, the maximal
ideal is associated to `(Iⁿ)‾` for all large `n` (README §12.6 (d); Huneke–Swanson,
Proposition 5.4.7). -/
theorem exists_forall_maximalIdeal_mem_associatedPrimes_of_analyticSpread_eq
    [IsNoetherianRing R] {I : Ideal R} (hI : I ≠ ⊤) (h : analyticSpread I = ringKrullDim R) :
    ∃ N : ℕ, ∀ n ≥ N,
      maximalIdeal R ∈ associatedPrimes R (R ⧸ idealIntegralClosure (I ^ n)) := by
  sorry

end Spread

/-! ## Layer 13: the multiplicity theorems of Rees and Böger -/

section MultiplicityTheorems

variable {A : Type u} [CommRing A]

/-- **Rees's multiplicity theorem.** In a formally equidimensional Noetherian local ring of
dimension `d`, for `m`-primary ideals `I ⊆ J`, `J ⊆ Ī` exactly when `e(I) = e(J)` (README §13.2;
Huneke–Swanson, Theorem 11.3.1). -/
theorem le_idealIntegralClosure_iff_multiplicityCoefficient_eq [IsLocalRing A]
    [IsNoetherianRing A] (hA : IsFormallyEquidimensional A) {I J : Ideal A} (hIJ : I ≤ J)
    (hJ : J ≤ maximalIdeal A) (hI : I.radical = maximalIdeal A) (d : ℕ)
    (hd : ringKrullDim A = d) {P Q : ℚ[X]} (hP : IsHilbertSamuelPolynomial A A I P)
    (hQ : IsHilbertSamuelPolynomial A A J Q) :
    J ≤ idealIntegralClosure I ↔ multiplicityCoefficient d P = multiplicityCoefficient d Q := by
  sorry

/-- **Böger.** In a formally equidimensional Noetherian local ring, for ideals `I ⊆ J ⊆ √I` with
`ℓ(I) = ht I`, `J ⊆ Ī` exactly when `e(I_P) = e(J_P)` at every prime `P` minimal over `I`
(README §13.3; Huneke–Swanson, Corollary 11.3.2, with `J ⊆ √I` made explicit). -/
theorem le_idealIntegralClosure_iff_forall_mem_minimalPrimes_multiplicityCoefficient_eq
    [IsLocalRing A] [IsNoetherianRing A] (hA : IsFormallyEquidimensional A) {I J : Ideal A}
    (hIJ : I ≤ J) (hJ : J ≤ I.radical) (hℓ : analyticSpread I = I.height) :
    J ≤ idealIntegralClosure I ↔
      ∀ (P : Ideal A) [P.IsPrime], P ∈ I.minimalPrimes →
        ∀ d : ℕ, ringKrullDim (Localization.AtPrime P) = d → ∀ p q : ℚ[X],
          IsHilbertSamuelPolynomial (Localization.AtPrime P) (Localization.AtPrime P)
              (I.map (algebraMap A (Localization.AtPrime P))) p →
          IsHilbertSamuelPolynomial (Localization.AtPrime P) (Localization.AtPrime P)
              (J.map (algebraMap A (Localization.AtPrime P))) q →
          multiplicityCoefficient d p = multiplicityCoefficient d q := by
  sorry

end MultiplicityTheorems

end TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII

end
