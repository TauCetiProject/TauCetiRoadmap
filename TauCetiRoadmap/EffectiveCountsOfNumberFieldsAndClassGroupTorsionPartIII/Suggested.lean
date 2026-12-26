module

public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.NumberField.House
public import TauCeti.Algebra.GroupAction.AlgHom
public import TauCeti.Data.Nat.Tower
public import TauCeti.NumberTheory.EffectiveBounds.HermiteCount.Basic
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic
public import TauCeti.NumberTheory.NumberField.PlacesOver.Relative
public import TauCeti.RingTheory.Valuation.Discrete.Order

/-!
# Effective counts of number fields and class-group torsion, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions their statements need. A roadmap's file imports no other roadmap's. The short-tangent
statement `𝒮` of EffectiveCountsOfNumberFieldsAndClassGroupTorsion and its vocabulary are repeated
here with the bodies they have in that roadmap's file. The counted objects of that roadmap's
§§1.1 and 1.2, which its README defines and its file does not declare, are defined here as that
README defines them: embedded fields, the sets `U(d, m)` of fields unramified outside `m`, the
discriminant of an embedded field, the index of an automorphism on the embeddings, Malle's
condition `Ind(a)` and the constant `A(d, n)`. So are the index of a permutation and of a
permutation group of ArithmeticStatisticsPartV §3.9, and the condition that a field have a given
Galois group, which that roadmap's file states as `HasGaloisType` for the embeddings into an
algebraic closure of `ℚ` and which is taken here in an arbitrary `A`. The bound `N_d(m)`, the
Galois group of an embedded field on its embeddings, the counts `Z(ℚ, G; x)`, the upper clause of
the weak Malle conjecture and the index-condition proposition `Malle(d, ε)` are this roadmap's
definitions.

The headline theorems, in README order:

* the sharp bound for the root discriminant of an extension unramified outside a finite set of
  primes, with the tame term `(n − 1)/(n · [K:ℚ])` and the floored wild term (README 14.1);
* the size of the explicit Hermite count: `0.32 L³ ≤ log₂ H(N) ≤ 2 (L + 3)³` with `L = log₂ N`
  (README 15.1);
* without `𝒮`, the fields of degree at most `d` unramified outside `m` number at most `H(N_d(m))`
  and at most `2 ^ (2 (d log₂ (rad(m) lcm(1, …, d)) + 3)³)` (README 15.2);
* the index condition read on the Galois group of the field on its embeddings: a field of degree
  at least `2` satisfies `Ind(a)` exactly when `a ≤ ind(G_K)` (README 16.2);
* given `𝒮`, Malle's upper bound `Z(ℚ, G; x) ≤ A(n, n′) x ^ (a(G) + 1/n′)` (README 17.2);
* the index-condition proposition in degrees at most `d` is equivalent to the upper clause of the
  weak Malle conjecture for the transitive groups of degree `2, …, d` (README 17.3);
* the number of cubic fields of a fundamental discriminant, and its bound (README 18.3).

Every headline is statable at the pins. The other statements are made in the README only: the
comparisons with the bounds of other roadmaps (README 14.2 and 15.3), the properties of the
Galois group on the embeddings (README 16.1), the propositions `Ram`, `Eq`, `Bdd` and `Tor`
(README 17.1) and the cases of README 18.1, 18.2 and 18.4–18.6; each follows from a headline or
from a supplier's statement in a few steps.
-/

@[expose] public section

noncomputable section

open NumberField IsDedekindDomain MvPolynomial

namespace TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII

/-! ## Conventions: the short-tangent statement of the base roadmap and its vocabulary -/

/-- Base §2.1: the order `ord_w(x)` of `x` at a place `w` of a number field: at a nonzero prime
`v` of `𝓞_F` it is Tau Ceti's order `Valuation.ord` of Mathlib's `v`-adic valuation, the integer
`n` with valuation of `x` equal to `exp (-n)`, and `0` at `x = 0`; at an infinite place it is
`0`. -/
def placeOrd {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → F → ℤ
  | Sum.inl v, x => Valuation.ord (v.valuation F) x
  | Sum.inr _, _ => 0

/-- Base §2.1: the step `step_w`: `(log p) / e(v | p)` at a nonzero prime `v` of `𝓞_F` above the
prime number `p` (the characteristic of the residue field), and `0` at an infinite place. -/
def placeStep {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → ℝ
  | Sum.inl v => Real.log (ringChar (𝓞 F ⧸ v.asIdeal)) / (v.asIdeal.ramificationIdx ℤ : ℝ)
  | Sum.inr _ => 0

/-- Base §2.1: the absolute value `|x|_w` with the step normalisation. At a nonzero prime `v` above
`p` it is Tau Ceti's `NumberField.FinitePlace.relativeAbsValue` over `ℚ` of the finite place of
`v`, the root of Mathlib's finite place of exponent the local degree `e(v | p) · f(v | p)`; so
`|x|_v = exp (-ord_v(x) · step_v) = p ^ (-ord_v(x) / e(v | p))` for `x ≠ 0`, `|0|_v = 0`, and on
`ℚ` it is the usual `p`-adic one. `|x|_w = w(x)` for an infinite place `w` (no square at a complex
place). -/
def placeAbs {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → F → ℝ
  | Sum.inl v, x => (FinitePlace.mk v).relativeAbsValue ℚ x
  | Sum.inr w, x => w x

/-- Base §2.2: an element `a` of a commutative ring `R` has size `g` over `S ⊆ R` if it is the
value at members of `S` of an integer polynomial of total degree at most `g` whose coefficients
have absolute values adding up to at most `2 ^ g`. -/
def HasSizeOver {R : Type*} [CommRing R] (g : ℕ) (S : Set R) (a : R) : Prop :=
  ∃ P : MvPolynomial S ℤ, P.totalDegree ≤ g ∧ ∑ m ∈ P.support, (P.coeff m).natAbs ≤ 2 ^ g ∧
    aeval (fun s : S => (s : R)) P = a

/-- Base §2.2: `P ∈ F[X_l : l ∈ ι]` is a relation of size `g` over `S ⊆ F` of the point `y`: it
has size `g` over the constants of `S` and the variables, and vanishes at `y`. -/
def IsRelationOfSize {F ι : Type*} [Field F] [NumberField F] (g : ℕ) (S : Set F) (y : ι → F)
    (P : MvPolynomial ι F) : Prop :=
  HasSizeOver g (C '' S ∪ Set.range X) P ∧ eval y P = 0

/-- Base §2.3: the tangent space `𝒯_g(y; S)` to the relations of size `g` over `S` of `y`: the
vectors `u` with `Σ_l u_l · (∂P/∂X_l)(y) = 0` for every such relation `P`. -/
def tangentSpaceOfRelations {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (g : ℕ)
    (y : ι → F) (S : Set F) : Submodule F (ι → F) :=
  ⨅ (P : MvPolynomial ι F) (_ : IsRelationOfSize g S y P),
    LinearMap.ker (∑ l, eval y (pderiv l P) • LinearMap.proj l)

/-- Base §2.4: the point `t ∈ F^τ` has a relation of degree `κ` and height `H`: `t` is a zero of
a nonzero polynomial over `F` of total degree `≤ κ` with every coefficient of absolute logarithmic
height `≤ H`. -/
def HasRelationOfDegreeHeight {F τ : Type*} [Field F] [NumberField F] (κ : ℕ) (H : ℝ)
    (t : τ → F) : Prop :=
  ∃ P : MvPolynomial τ F, eval t P = 0 ∧ P ≠ 0 ∧ P.totalDegree ≤ κ ∧
    ∀ m ∈ P.support, absLogHeight₁ (P.coeff m) ≤ H

open Classical in
/-- Base §2.5: the log tangent norm `N_(x,w)(ξ)` at the place `w`: the largest of the numbers
`exp (-s_l) · |ξ_l|_w`, where `s_l = step_w` if `|o_l|_w = 1` and `s_l = 0` otherwise, and
`|o_m · ξ_l - o_l · ξ_m|_w`, with `o_l = ord_w(x_l)` read in `F`; it is `0` for an empty index
set. -/
def logTangentNorm {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (x : ι → F)
    (w : TauCeti.GlobalNumberFields.Place F) (ξ : ι → F) : ℝ :=
  (⨆ l, Real.exp (-(if placeAbs w (placeOrd w (x l) : F) = 1 then placeStep w else 0)) *
      placeAbs w (ξ l)) ⊔
    ⨆ lm : ι × ι,
      placeAbs w ((placeOrd w (x lm.2) : F) * ξ lm.1 - (placeOrd w (x lm.1) : F) * ξ lm.2)

/-- Base §2.6: `u` is short of log length `t` at `x`: the log tangent norm of the quotient `u / x`
(taken coordinatewise, `0` where `x_l = 0`) is bounded by `1` at the primes and by `exp t` at the
infinite places. -/
def IsShortAt {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (x : ι → F) (t : ℝ)
    (u : ι → F) : Prop :=
  (∀ v : HeightOneSpectrum (𝓞 F), logTangentNorm x (Sum.inl v) (u / x) ≤ 1) ∧
    ∀ w : InfinitePlace F, logTangentNorm x (Sum.inr w) (u / x) ≤ Real.exp t

/-- Base §2.6: the subspace `T` has a short family at `x` indexed by `τ` of total length `ℓ`:
vectors `u_t ∈ T`, short of log lengths `ℓ_t` at `x`, with linearly independent quotients
`u_t / x` and `Σ_t ℓ_t ≤ ℓ`. -/
def HasShortFamily {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (τ : Type*) [Fintype τ]
    (x : ι → F) (T : Submodule F (ι → F)) (ℓ : ℝ) : Prop :=
  ∃ (u : τ → ι → F) (len : τ → ℝ), LinearIndependent F (fun t ↦ u t / x) ∧
    (∀ t, u t ∈ T ∧ IsShortAt x (len t) (u t)) ∧ ∑ t, len t ≤ ℓ

/-- Base §3.1: the short-tangent statement `𝒮`. For every number field `F`, finite types `ι`
and `τ`, point `x ∈ F^ι`, injection `j : τ → ι`, naturals `g, r, B, Q, κ`, reals `Λ ≥ 0` (the
base's `λ`) and `ℓ`, and set `C` of algebraic integers of `F` of house at most `exp Λ`: if
`#ι ≤ B`, every `h(x_l) ≤ B ℓ`, `0 < g ≤ 2 ^ 2 ^ r`, `κ ≥ 2 ^ 2 ^ ((8B) ^ 20 (r + 1))`, `Q ≥ 2`
and `Q ^ κ (Λ + (1 + log [F:ℚ]) ^ κ + log |disc F| / [F:ℚ]) ≤ B ℓ`, then the chosen coordinates
`x ∘ j` have a relation of degree `κ` and height `ℓ / Q`, or `𝒯_g(x; C)` has a short family at
`x` indexed by `τ` of total length `ℓ`.

The source development (LSABC26, New/Vojta/TangentVectors/Main.lean,
`LogTangent.hasBoundedHeightRelation_or_hasShortFamily`) proves it; the base roadmap states it,
and neither it nor this roadmap plans a proof. Number fields and finite index sets are taken in
`Type`, which loses nothing: every number field and every finite set is isomorphic to one there.
-/
def ShortTangentStatement : Prop :=
  ∀ (F : Type) [Field F] [NumberField F] (ι τ : Type) [Fintype ι] [Fintype τ] (x : ι → F)
    (j : τ → ι), Function.Injective j →
    ∀ (g r B Q κ : ℕ) (Λ ℓ : ℝ) (C : Set F), 0 ≤ Λ →
      (∀ c ∈ C, IsIntegral ℤ c ∧ house c ≤ Real.exp Λ) →
      Fintype.card ι ≤ B →
      (∀ l, absLogHeight₁ (x l) ≤ B * ℓ) →
      0 < g → g ≤ 2 ^ 2 ^ r →
      2 ^ 2 ^ ((8 * B) ^ 20 * (r + 1)) ≤ κ →
      2 ≤ Q →
      (Q : ℝ) ^ κ * (Λ + (1 + Real.log (Module.finrank ℚ F)) ^ κ +
          Real.log |(discr F : ℝ)| / Module.finrank ℚ F) ≤ B * ℓ →
      HasRelationOfDegreeHeight κ (ℓ / Q) (x ∘ j) ∨
        HasShortFamily τ x (tangentSpaceOfRelations g x C) ℓ

/-! ## Conventions: the counted objects of the base roadmap -/

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion, Conventions: the embedded fields of degree
at most `d` in a field `A` of characteristic `0`, that is the intermediate fields `ℚ ⊆ K ⊆ A` of
finite degree `[K:ℚ] ≤ d` (ArithmeticStatisticsPartI §0.7). -/
def embeddedFields (A : Type*) [Field A] [CharZero A] (d : ℕ) : Set (IntermediateField ℚ A) :=
  {K | FiniteDimensional ℚ K ∧ Module.finrank ℚ K ≤ d}

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: the set `U(d, m)` of embedded fields
`K ⊆ A` of degree at most `d` that are unramified outside `m`: for every prime number `p` not
dividing `m`, the ideal `(p)` of `ℤ` is unramified in `𝓞_K`. -/
def fieldsUnramifiedOutside (A : Type*) [Field A] [CharZero A] (d m : ℕ) :
    Set (IntermediateField ℚ A) :=
  {K | K ∈ embeddedFields A d ∧
    ∀ p : ℕ, p.Prime → ¬ p ∣ m → Algebra.IsUnramifiedIn (𝓞 K) (Ideal.span {(p : ℤ)})}

open Classical in
/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion, Conventions: the discriminant of an
embedded field `K ⊆ A`, Mathlib's `NumberField.discr` of `K` when `K` has finite degree over `ℚ`
(and `0` otherwise). -/
def embeddedDiscr {A : Type*} [Field A] [CharZero A] (K : IntermediateField ℚ A) : ℤ :=
  if h : FiniteDimensional ℚ K then @discr K _ (@NumberField.mk _ _ inferInstance h) else 0

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1: the index `ind(K, γ)` of an
automorphism `γ` of `A` on the embeddings of `K`: `[K:ℚ]` minus the number of orbits of the
permutation `τ ↦ γ ∘ τ` of the set `Hom(K, A)` of `ℚ`-algebra embeddings of `K` in `A`. -/
def embeddingIndex {A : Type*} [Field A] [CharZero A] (K : IntermediateField ℚ A)
    (γ : A ≃ₐ[ℚ] A) : ℕ :=
  Module.finrank ℚ K - Nat.card (MulAction.orbitRel.Quotient
    (Subgroup.zpowers (AlgEquiv.arrowCongr AlgEquiv.refl γ : Equiv.Perm (K →ₐ[ℚ] A)))
    (K →ₐ[ℚ] A))

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1: Malle's index condition `Ind(a)`:
every automorphism `γ` of `A` over `ℚ` has `ind(K, γ) = 0` or `ind(K, γ) ≥ a`. -/
def SatisfiesIndexCondition {A : Type*} [Field A] [CharZero A] (K : IntermediateField ℚ A)
    (a : ℕ) : Prop :=
  ∀ γ : A ≃ₐ[ℚ] A, embeddingIndex K γ = 0 ∨ a ≤ embeddingIndex K γ

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: the constant
`A(d, n) = T₄((n + 1) ^ 2 ^ (d + 40) ^ 2)`, `T₄` being the tower of twos of height `4`; the
torsion constant `B(d, l, n)` is `A(d · l + 1, n)`. -/
def fieldCountConstant (d n : ℕ) : ℕ :=
  Nat.tower 4 ((n + 1) ^ 2 ^ (d + 40) ^ 2)

/-! ## Conventions: Malle's invariants of ArithmeticStatisticsPartV -/

/-- ArithmeticStatisticsPartV §3.9: the index `ind(g)` of a permutation `g` of a finite set `α`:
the number of points minus the number of orbits of `g`, that is the sum over the cycles of `g` of
their lengths minus one. -/
def permIndex {α : Type*} (g : Equiv.Perm α) : ℕ :=
  Nat.card α - Nat.card (MulAction.orbitRel.Quotient (Subgroup.zpowers g) α)

/-- ArithmeticStatisticsPartV §3.9: the index `ind(G)` of a group `G` of permutations, the least
index of an element of `G` other than the identity; Malle's invariant is `a(G) = 1 / ind(G)`. -/
def malleIndex {α : Type*} (G : Subgroup (Equiv.Perm α)) : ℕ :=
  sInf (permIndex '' {g | g ∈ G ∧ g ≠ 1})

/-! ## Layer 14: The sharp root-discriminant bound under restricted ramification -/

/-- README 14.1: **the sharp root-discriminant bound.** Let `L / K` be an extension of number
fields of degree `n` and `S` a finite set of nonzero primes of `𝓞_K` such that every prime of
`𝓞_K` outside `S` is unramified in `𝓞_L`. Then
`log rd(L) ≤ log rd(K) + ((n − 1)/(n [K:ℚ])) Σ_(v ∈ S) log N(v) + Σ_p ⌊log_p n⌋ log p`, the last
sum over the rational primes `p` below `S`, which are the prime factors of `Π_(v ∈ S) N(v)`. -/
theorem log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log {K L : Type*} [Field K]
    [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (S : Finset (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal) :
    Real.log (rootDiscr L) ≤ Real.log (rootDiscr K) +
      ((Module.finrank K L : ℝ) - 1) / (Module.finrank K L * Module.finrank ℚ K) *
        ∑ v ∈ S, Real.log (Ideal.absNorm v.asIdeal) +
      ∑ p ∈ (∏ v ∈ S, Ideal.absNorm v.asIdeal).primeFactors,
        (Nat.log p (Module.finrank K L) : ℝ) * Real.log p := by
  sorry

/-! ## Layer 15: The explicit Hermite count -/

/-- README 15.1: **the size of the explicit Hermite count.** For every natural `N ≥ 1`, with
`L = log₂ N` and `H(N)` Tau Ceti's `NumberField.hermiteCountBound` at Mathlib's degree bound
`rankOfDiscrBdd N` and Tau Ceti's coefficient bound `coeffBoundOfDiscrBdd N`,
`0.32 L³ ≤ log₂ H(N) ≤ 2 (L + 3)³`. -/
theorem mul_logb_pow_three_le_logb_hermiteCountBound_and_le (N : ℕ) (hN : 1 ≤ N) :
    0.32 * Real.logb 2 N ^ 3 ≤
        Real.logb 2 (hermiteCountBound (hermiteTheorem.rankOfDiscrBdd N)
          (coeffBoundOfDiscrBdd N)) ∧
      Real.logb 2 (hermiteCountBound (hermiteTheorem.rankOfDiscrBdd N)
          (coeffBoundOfDiscrBdd N)) ≤ 2 * (Real.logb 2 N + 3) ^ 3 := by
  sorry

/-- README 15.2: the bound `N_d(m) = rad(m) ^ (d − 1) · Π_(p ∣ m) p ^ (d ⌊log_p d⌋)` for the
absolute discriminant of a field of degree at most `d` unramified outside `m`; `N_0(m) = 1`, the
exponent `d − 1` being natural subtraction. -/
def discrBoundUnramifiedOutside (d m : ℕ) : ℕ :=
  (∏ p ∈ m.primeFactors, p) ^ (d - 1) * ∏ p ∈ m.primeFactors, p ^ (d * Nat.log p d)

/-- README 15.2: **fields unramified outside `m` without `𝒮`.** Let `A` be a field of
characteristic `0`, `d` a natural number and `m ≥ 1`. The set `U(d, m)` of embedded fields of
degree at most `d` unramified outside `m` is finite, has at most `H(N_d(m))` elements, and at most
`2 ^ (2 (d log₂ (rad(m) lcm(1, …, d)) + 3)³)` elements. -/
theorem finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound (A : Type*) [Field A]
    [CharZero A] (d m : ℕ) (hm : 1 ≤ m) :
    (fieldsUnramifiedOutside A d m).Finite ∧
      (fieldsUnramifiedOutside A d m).ncard ≤
        hermiteCountBound (hermiteTheorem.rankOfDiscrBdd (discrBoundUnramifiedOutside d m))
          (coeffBoundOfDiscrBdd (discrBoundUnramifiedOutside d m)) ∧
      ((fieldsUnramifiedOutside A d m).ncard : ℝ) ≤
        2 ^ (2 * (d * Real.logb 2 ((∏ p ∈ m.primeFactors, p) * Nat.lcmUpto d) + 3) ^ 3) := by
  sorry

/-! ## Layer 16: The Galois group of an embedded field and the index condition -/

/-- README 16.1: the Galois group `G_K` of an embedded field `K ⊆ A`, the image of `Aut(A/ℚ)` in
the permutations of the set `Hom(K, A)` of embeddings, `γ` acting by `τ ↦ γ ∘ τ` (Tau Ceti's
`AlgEquiv.mulActionAlgHom`). -/
def galoisGroupOnEmbeddings {A : Type*} [Field A] [CharZero A] (K : IntermediateField ℚ A) :
    Subgroup (Equiv.Perm (K →ₐ[ℚ] A)) :=
  (MulAction.toPermHom (A ≃ₐ[ℚ] A) (K →ₐ[ℚ] A)).range

/-- README 16.1(iv): the embedded field `K` has Galois group `G ≤ S_n`: some numbering of
`Hom(K, A)` by `{0, …, n − 1}` carries `G_K` onto `G`. Two numberings differ by conjugation in
`S_n`, so this says that the subgroup `G_K` of `S_n` is conjugate to `G`. At `A` an algebraic
closure of `ℚ` it is the predicate `HasGaloisType` of ArithmeticStatisticsPartV's file (its §3.9),
with base field `ℚ` and point set `Fin n`. -/
def HasGaloisGroup {A : Type*} [Field A] [CharZero A] (K : IntermediateField ℚ A) {n : ℕ}
    (G : Subgroup (Equiv.Perm (Fin n))) : Prop :=
  ∃ e : (K →ₐ[ℚ] A) ≃ Fin n,
    (galoisGroupOnEmbeddings K).map e.permCongrHom.toMonoidHom = G

/-- README 16.2: **the index condition is a condition on the Galois group.** Let `A` be an
algebraically closed field of characteristic `0` and `K ⊆ A` an embedded field of degree at least
`2`. Then `K` satisfies Malle's index condition `Ind(a)` if and only if `a ≤ ind(G_K)`, the least
index of an element of its Galois group `G_K` on the embeddings other than the identity; `G_K` has
such an element because it acts transitively on at least two embeddings (README 16.1(i)). -/
theorem satisfiesIndexCondition_iff_le_malleIndex (A : Type*) [Field A] [IsAlgClosed A]
    [CharZero A] (K : IntermediateField ℚ A) (hK : 2 ≤ Module.finrank ℚ K) (a : ℕ) :
    SatisfiesIndexCondition K a ↔ a ≤ malleIndex (galoisGroupOnEmbeddings K) := by
  sorry

/-! ## Layer 17: The forms with an arbitrary exponent, and Malle's upper bound -/

/-- README 17.2: the count `Z(ℚ, G; x)` of ArithmeticStatisticsPartV §3.9, taken in `A`: the
number of embedded fields `K ⊆ A` of degree `n` with Galois group `G ≤ S_n` and
`|disc K| ≤ x`. -/
def malleCount (A : Type*) [Field A] [CharZero A] {n : ℕ} (G : Subgroup (Equiv.Perm (Fin n)))
    (x : ℝ) : ℕ :=
  {K : IntermediateField ℚ A | K ∈ embeddedFields A n ∧ HasGaloisGroup K G ∧
    |(embeddedDiscr K : ℝ)| ≤ x}.ncard

/-- README 17.2, after ArithmeticStatisticsPartV §3.9: the upper clause of the weak Malle
conjecture `MalleWeak(ℚ, G)`, counted in `A`: for every `ε > 0` there is `c` with
`Z(ℚ, G; x) ≤ c · x ^ (a(G) + ε)` for every real `x ≥ 1`. -/
def MalleWeakUpper (A : Type*) [Field A] [CharZero A] {n : ℕ}
    (G : Subgroup (Equiv.Perm (Fin n))) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ c : ℝ, ∀ x : ℝ, 1 ≤ x →
    (malleCount A G x : ℝ) ≤ c * x ^ (1 / (malleIndex G : ℝ) + ε)

/-- README 17.1: the proposition `Malle(d, ε)`: there is `C` such that for every `a ≥ 1` and every
real `X ≥ 1`, the embedded fields of degree at most `d` with `|disc K| ≤ X` that satisfy `Ind(a)`
number at most `C · X ^ (1/a + ε)`. -/
def MalleCountBound (A : Type*) [Field A] [CharZero A] (d : ℕ) (ε : ℝ) : Prop :=
  ∃ C : ℝ, ∀ a : ℕ, 1 ≤ a → ∀ X : ℝ, 1 ≤ X →
    {K | K ∈ embeddedFields A d ∧ |(embeddedDiscr K : ℝ)| ≤ X ∧
        SatisfiesIndexCondition K a}.Finite ∧
      ({K | K ∈ embeddedFields A d ∧ |(embeddedDiscr K : ℝ)| ≤ X ∧
        SatisfiesIndexCondition K a}.ncard : ℝ) ≤ C * X ^ ((1 : ℝ) / a + ε)

/-- README 17.2: **Malle's upper bound with an explicit constant.** Assume `𝒮`. Let `A` be an
algebraically closed field of characteristic `0`, `G ≠ 1` a transitive subgroup of `S_n`, `n′ ≥ 1`
and `x ≥ 1` real. Then `Z(ℚ, G; x) ≤ A(n, n′) · x ^ (a(G) + 1/n′)`, with `a(G) = 1 / ind(G)`. -/
theorem malleCount_le_fieldCountConstant_mul_rpow (hS : ShortTangentStatement) (A : Type*)
    [Field A] [IsAlgClosed A] [CharZero A] {n : ℕ} (G : Subgroup (Equiv.Perm (Fin n)))
    (hG : MulAction.IsPretransitive G (Fin n)) (hG₁ : G ≠ ⊥) {n' : ℕ} (hn' : 1 ≤ n') {x : ℝ}
    (hx : 1 ≤ x) :
    (malleCount A G x : ℝ) ≤
      fieldCountConstant n n' * x ^ (1 / (malleIndex G : ℝ) + 1 / n') := by
  sorry

/-- README 17.3: **the index-condition form is the upper half of the weak Malle conjecture.** Let
`A` be an algebraically closed field of characteristic `0` and `d` a natural number. Then
`Malle(d, ε)` holds for every `ε > 0` if and only if, for every `m` with `2 ≤ m ≤ d` and every
transitive subgroup `G ≠ 1` of `S_m`, the upper clause of `MalleWeak(ℚ, G)` holds. -/
theorem forall_malleCountBound_iff_forall_malleWeakUpper (A : Type*) [Field A] [IsAlgClosed A]
    [CharZero A] (d : ℕ) :
    (∀ ε : ℝ, 0 < ε → MalleCountBound A d ε) ↔
      ∀ m : ℕ, 2 ≤ m → m ≤ d → ∀ G : Subgroup (Equiv.Perm (Fin m)),
        MulAction.IsPretransitive G (Fin m) → G ≠ ⊥ → MalleWeakUpper A G := by
  sorry

/-! ## Layer 18: The cases that follow from the tree's counts without 𝒮 -/

/-- README 18.3: **cubic fields of a fundamental discriminant.** Let `A` be an algebraically
closed field of characteristic `0` and `F` a quadratic field, of discriminant `D′`, a fundamental
discriminant other than `1`. Exactly `3 (h₃ − 1) / 2` embedded cubic fields `K ⊆ A` have
`disc K = D′`, where `h₃` is the number of classes `c` of `F` with `c ^ 3 = 1`; and this number is
less than `3 |D′| ^ (1/2) log |D′|`. -/
theorem ncard_cubic_embeddedDiscr_eq_discr (A : Type*) [Field A] [IsAlgClosed A] [CharZero A]
    (F : Type*) [Field F] [NumberField F] (hF : Module.finrank ℚ F = 2) :
    {K : IntermediateField ℚ A | FiniteDimensional ℚ K ∧ Module.finrank ℚ K = 3 ∧
        embeddedDiscr K = discr F}.ncard =
        3 * (Nat.card {c : ClassGroup (𝓞 F) // c ^ 3 = 1} - 1) / 2 ∧
      ({K : IntermediateField ℚ A | FiniteDimensional ℚ K ∧ Module.finrank ℚ K = 3 ∧
        embeddedDiscr K = discr F}.ncard : ℝ) <
        3 * |(discr F : ℝ)| ^ (1 / 2 : ℝ) * Real.log |(discr F : ℝ)| := by
  sorry

end TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII
