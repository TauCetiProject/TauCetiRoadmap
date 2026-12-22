module

public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.NumberField.Discriminant.Basic
public import Mathlib.NumberTheory.NumberField.House
public import TauCeti.Data.Nat.Tower
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic
public import TauCeti.NumberTheory.NumberField.PlacesOver.Relative
public import TauCeti.RingTheory.Valuation.Discrete.Order

/-!
# Effective counts of number fields and class-group torsion, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions their statements need. A roadmap's file imports no other roadmap's, so the
definitions of the base roadmap EffectiveCountsOfNumberFieldsAndClassGroupTorsion that the
statements use are repeated here with the same values (the order at a prime is Tau Ceti's
`Valuation.ord` and the absolute value at a prime Tau Ceti's
`NumberField.FinitePlace.relativeAbsValue` over `ℚ`): the short-tangent statement `𝒮`
with its vocabulary (places with the step normalisation, sizes and relations of size `g`, tangent
spaces to relations, relations of bounded degree and height, the log tangent norm, short vectors
and short families), and the counted objects (embedded fields, the sets `U(d, m)` of fields
unramified outside `m`, the discriminant of an embedded field, the index of an automorphism on
the embeddings and Malle's condition `Ind(a)`, the constant `A(d, n)`). Relative minima are this
roadmap's own definition.

The headline theorems, in README order: those of the README's Summary (README 9.1, 11.3, 12.3,
13.4 and 13.5) and two further end theorems (README 10.1 and 13.2).

* a relative minimum of small height generates a number field over any subfield that separates an
  infinite place from its conjugate (README 9.1);
* the root discriminant of an extension unramified outside a finite set of primes (README 10.1);
* given `𝒮`, at most `A(d, n) · m ^ (1 / n)` fields of degree at most `d` are unramified outside
  `m` (README 11.3);
* class-group torsion is bounded by a count of fields unramified outside `l · |disc K|`
  (README 12.3);
* given `𝒮`, the counts of fields of given discriminant (README 13.2), Malle's upper bound with
  an explicit constant (README 13.4) and the bound for class-group torsion (README 13.5).

Every headline is statable at the pins. README 13.2 follows from 11.3 in a few lines (a field
with `|disc K| = D` is unramified outside `D`) and is stated for itself, the number of fields
sharing one discriminant being a question of its own. The other statements of Layer 13 follow
from these in a line each (README 13.1 is 11.3 read through the primes dividing the
discriminant, 13.3 is 13.4 at `a = 1`, and 13.6 is 13.1–13.5 at an `n` with `1 / n < ε`), and
the results of Layers 7 and 8 (admissible sets of derivative minors, the rigidity of points of
derivative minors) are steps toward 11.3; they are stated in the README only.
-/

@[expose] public section

noncomputable section

open NumberField IsDedekindDomain MvPolynomial

namespace TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII

/-! ## Conventions: the short-tangent statement of the base roadmap and its vocabulary -/

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1: the order `ord_w(x)` of `x` at a place
`w` of a number field: at a nonzero prime `v` of `𝓞_F` it is Tau Ceti's order `Valuation.ord` of
Mathlib's `v`-adic valuation, the integer `n` with valuation of `x` equal to `exp (-n)`, and `0` at
`x = 0`; at an infinite place it is `0`. -/
def placeOrd {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → F → ℤ
  | Sum.inl v, x => Valuation.ord (v.valuation F) x
  | Sum.inr _, _ => 0

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1: the step `step_w`: `(log p) / e(v | p)`
at a nonzero prime `v` of `𝓞_F` above the prime number `p` (the characteristic of the residue
field), and `0` at an infinite place. -/
def placeStep {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → ℝ
  | Sum.inl v => Real.log (ringChar (𝓞 F ⧸ v.asIdeal)) / (v.asIdeal.ramificationIdx ℤ : ℝ)
  | Sum.inr _ => 0

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1: the absolute value `|x|_w` with the step
normalisation. At a nonzero prime `v` above `p` it is Tau Ceti's
`NumberField.FinitePlace.relativeAbsValue` over `ℚ` of the finite place of `v`, the root of
Mathlib's finite place of exponent the local degree `e(v | p) · f(v | p)`; so
`|x|_v = exp (-ord_v(x) · step_v) = p ^ (-ord_v(x) / e(v | p))` for `x ≠ 0`, `|0|_v = 0`, and on
`ℚ` it is the usual `p`-adic one. `|x|_w = w(x)` for an infinite place `w` (no square at a complex
place). -/
def placeAbs {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → F → ℝ
  | Sum.inl v, x => (FinitePlace.mk v).relativeAbsValue ℚ x
  | Sum.inr w, x => w x

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2: an element `a` of a commutative ring `R`
has size `g` over `S ⊆ R` if it is the value at members of `S` of an integer polynomial of total
degree at most `g` whose coefficients have absolute values adding up to at most `2 ^ g`. -/
def HasSizeOver {R : Type*} [CommRing R] (g : ℕ) (S : Set R) (a : R) : Prop :=
  ∃ P : MvPolynomial S ℤ, P.totalDegree ≤ g ∧ ∑ m ∈ P.support, (P.coeff m).natAbs ≤ 2 ^ g ∧
    aeval (fun s : S => (s : R)) P = a

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2: `P ∈ F[X_l : l ∈ ι]` is a relation of
size `g` over `S ⊆ F` of the point `y`: it has size `g` over the constants of `S` and the variables,
and vanishes at `y`. -/
def IsRelationOfSize {F ι : Type*} [Field F] [NumberField F] (g : ℕ) (S : Set F) (y : ι → F)
    (P : MvPolynomial ι F) : Prop :=
  HasSizeOver g (C '' S ∪ Set.range X) P ∧ eval y P = 0

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3: the tangent space `𝒯_g(y; S)` to the
relations of size `g` over `S` of `y`: the vectors `u` with `Σ_l u_l · (∂P/∂X_l)(y) = 0` for every
such relation `P`. -/
def tangentSpaceOfRelations {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (g : ℕ)
    (y : ι → F) (S : Set F) : Submodule F (ι → F) :=
  ⨅ (P : MvPolynomial ι F) (_ : IsRelationOfSize g S y P),
    LinearMap.ker (∑ l, eval y (pderiv l P) • LinearMap.proj l)

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.4: the point `t ∈ F^τ` has a relation of
degree `κ` and height `H`: `t` is a zero of a nonzero polynomial over `F` of total degree `≤ κ` with
every coefficient of absolute logarithmic height `≤ H`. -/
def HasRelationOfDegreeHeight {F τ : Type*} [Field F] [NumberField F] (κ : ℕ) (H : ℝ)
    (t : τ → F) : Prop :=
  ∃ P : MvPolynomial τ F, eval t P = 0 ∧ P ≠ 0 ∧ P.totalDegree ≤ κ ∧
    ∀ m ∈ P.support, absLogHeight₁ (P.coeff m) ≤ H

open Classical in
/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5: the log tangent norm `N_(x,w)(ξ)` at the
place `w`: the largest of the numbers `exp (-s_l) · |ξ_l|_w`, where `s_l = step_w` if `|o_l|_w = 1`
and `s_l = 0` otherwise, and `|o_m · ξ_l - o_l · ξ_m|_w`, with `o_l = ord_w(x_l)` read in `F`; it is
`0` for an empty index set. -/
def logTangentNorm {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (x : ι → F)
    (w : TauCeti.GlobalNumberFields.Place F) (ξ : ι → F) : ℝ :=
  (⨆ l, Real.exp (-(if placeAbs w (placeOrd w (x l) : F) = 1 then placeStep w else 0)) *
      placeAbs w (ξ l)) ⊔
    ⨆ lm : ι × ι,
      placeAbs w ((placeOrd w (x lm.2) : F) * ξ lm.1 - (placeOrd w (x lm.1) : F) * ξ lm.2)

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.6: `u` is short of log length `t` at `x`:
the log tangent norm of the quotient `u / x` (taken coordinatewise, `0` where `x_l = 0`) is bounded
by `1` at the primes and by `exp t` at the infinite places. -/
def IsShortAt {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (x : ι → F) (t : ℝ)
    (u : ι → F) : Prop :=
  (∀ v : HeightOneSpectrum (𝓞 F), logTangentNorm x (Sum.inl v) (u / x) ≤ 1) ∧
    ∀ w : InfinitePlace F, logTangentNorm x (Sum.inr w) (u / x) ≤ Real.exp t

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.6: the subspace `T` has a short family at
`x` indexed by `τ` of total length `ℓ`: vectors `u_t ∈ T`, short of log lengths `ℓ_t` at `x`, with
linearly independent quotients `u_t / x` and `Σ_t ℓ_t ≤ ℓ`. -/
def HasShortFamily {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (τ : Type*) [Fintype τ]
    (x : ι → F) (T : Submodule F (ι → F)) (ℓ : ℝ) : Prop :=
  ∃ (u : τ → ι → F) (len : τ → ℝ), LinearIndependent F (fun t ↦ u t / x) ∧
    (∀ t, u t ∈ T ∧ IsShortAt x (len t) (u t)) ∧ ∑ t, len t ≤ ℓ

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1: the short-tangent statement `𝒮`. For
every number field `F`, finite types `ι` and `τ`, point `x ∈ F^ι`, injection `j : τ → ι`, naturals
`g, r, B, Q, κ`, reals `Λ ≥ 0` (the base's `λ`) and `ℓ`, and set `C` of algebraic integers of `F` of
house at most `exp Λ`: if `#ι ≤ B`, every `h(x_l) ≤ B ℓ`, `0 < g ≤ 2 ^ 2 ^ r`,
`κ ≥ 2 ^ 2 ^ ((8B) ^ 20 (r + 1))`, `Q ≥ 2` and
`Q ^ κ (Λ + (1 + log [F:ℚ]) ^ κ + log |disc F| / [F:ℚ]) ≤ B ℓ`, then the chosen coordinates
`x ∘ j` have a relation of degree `κ` and height `ℓ / Q`, or `𝒯_g(x; C)` has a short family at `x`
indexed by `τ` of total length `ℓ`.

The source development (LSABC26, New/Vojta/TangentVectors/Main.lean,
`LogTangent.hasBoundedHeightRelation_or_hasShortFamily`) proves it; the base roadmap states it, and
neither it nor this roadmap plans a proof. Number fields and finite index sets are taken in `Type`,
which loses nothing: every number field and every finite set is isomorphic to one there. -/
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

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: the set `U(d, m)` of embedded fields `K
⊆ A` of degree at most `d` that are unramified outside `m`: for every prime number `p` not dividing
`m`, the ideal `(p)` of `ℤ` is unramified in `𝓞_K`. -/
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

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1: the index `ind(K, γ)` of an automorphism
`γ` of `A` on the embeddings of `K`: `[K:ℚ]` minus the number of orbits of the permutation `τ ↦ γ ∘
τ` of the set `Hom(K, A)` of `ℚ`-algebra embeddings of `K` in `A`. -/
def embeddingIndex {A : Type*} [Field A] [CharZero A] (K : IntermediateField ℚ A)
    (γ : A ≃ₐ[ℚ] A) : ℕ :=
  Module.finrank ℚ K - Nat.card (MulAction.orbitRel.Quotient
    (Subgroup.zpowers (AlgEquiv.arrowCongr AlgEquiv.refl γ : Equiv.Perm (K →ₐ[ℚ] A)))
    (K →ₐ[ℚ] A))

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1: Malle's index condition `Ind(a)`: every
automorphism `γ` of `A` over `ℚ` has `ind(K, γ) = 0` or `ind(K, γ) ≥ a`. -/
def SatisfiesIndexCondition {A : Type*} [Field A] [CharZero A] (K : IntermediateField ℚ A)
    (a : ℕ) : Prop :=
  ∀ γ : A ≃ₐ[ℚ] A, embeddingIndex K γ = 0 ∨ a ≤ embeddingIndex K γ

/-- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: the constant `A(d, n) = T₄((n + 1) ^ 2 ^
(d + 40) ^ 2)`, `T₄` being the tower of twos of height `4`; the torsion constant `B(d, l, n)` is
`A(d · l + 1, n)`. -/
def fieldCountConstant (d n : ℕ) : ℕ :=
  Nat.tower 4 ((n + 1) ^ 2 ^ (d + 40) ^ 2)

/-! ## Layer 8: Relative minima and the rigidity of their points of derivative minors -/

/-- README 8.1: `α` is a relative minimum of the number field `K`: a nonzero algebraic integer
such that the only algebraic integer `β` of `K` with `w(β) < w(α)` at every infinite place `w` of
`K` is `0`. -/
def IsRelativeMinimum {K : Type*} [Field K] [NumberField K] (α : K) : Prop :=
  IsIntegral ℤ α ∧ α ≠ 0 ∧
    ∀ β : K, IsIntegral ℤ β → (∀ w : InfinitePlace K, w β < w α) → β = 0

/-! ## Layer 9: Relative minima of small height that generate a field -/

/-- README 9.1: **a generating relative minimum.** Let `K` be a number field of degree `n`,
`φ : K → ℂ` an embedding defining the infinite place `w₀`, and `k` a subfield of `K` such that
`φ(k)` is not contained in `ℝ` unless `w₀` is real. Then `K = k(α)` for a relative minimum `α`
of `K` with `w(α) ≤ e⁻¹` at every infinite place `w ≠ w₀` and
`h(α) ≤ 1 + log |disc K| / (2n)`. -/
theorem exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le {K : Type*} [Field K]
    [NumberField K] (φ : K →+* ℂ) (k : IntermediateField ℚ K)
    (hk : ¬ (InfinitePlace.mk φ).IsReal → ∃ x ∈ k, (φ x).im ≠ 0) :
    ∃ α : K, IsRelativeMinimum α ∧ IntermediateField.adjoin k {α} = ⊤ ∧
      (∀ w : InfinitePlace K, w ≠ InfinitePlace.mk φ → w α ≤ Real.exp (-1)) ∧
      absLogHeight₁ α ≤ 1 + Real.log |(discr K : ℝ)| / (2 * Module.finrank ℚ K) := by
  sorry

/-! ## Layer 10: Discriminants under restricted ramification, extensions by an l-th root, and
intermediate fields -/

/-- README 10.1: **the root discriminant of an extension unramified outside a finite set.** Let
`L / K` be an extension of number fields of degree `n` and `S` a finite set of nonzero primes of
`𝓞_K` such that every prime of `𝓞_K` outside `S` is unramified in `𝓞_L`. Then
`log rd(L) ≤ log rd(K) + (Σ_(v ∈ S) log N(v)) / [K:ℚ] + log lcm(1, …, n)`. -/
theorem log_rootDiscr_le_of_isUnramifiedIn_of_not_mem {K L : Type*} [Field K] [NumberField K]
    [Field L] [NumberField L] [Algebra K L] (S : Finset (HeightOneSpectrum (𝓞 K)))
    (hS : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal) :
    Real.log (rootDiscr L) ≤ Real.log (rootDiscr K) +
      (∑ v ∈ S, Real.log (Ideal.absNorm v.asIdeal)) / Module.finrank ℚ K +
      Real.log (Nat.lcmUpto (Module.finrank K L)) := by
  sorry

/-! ## Layer 11: Counting fields unramified outside m -/

/-- README 11.3: **fields unramified outside `m`, with the constant written out.** Assume `𝒮`.
Let `A` be an algebraically closed field of characteristic `0`. For every `d` and all `n, m ≥ 1`,
the set `U(d, m)` of embedded fields of degree at most `d` unramified outside `m` is finite with
at most `A(d, n) · m ^ (1 / n)` elements. -/
theorem finite_and_ncard_fieldsUnramifiedOutside_le (hS : ShortTangentStatement)
    (A : Type*) [Field A] [IsAlgClosed A] [CharZero A] (d n m : ℕ) (hn : 1 ≤ n) (hm : 1 ≤ m) :
    (fieldsUnramifiedOutside A d m).Finite ∧
      ((fieldsUnramifiedOutside A d m).ncard : ℝ) ≤
        fieldCountConstant d n * (m : ℝ) ^ ((1 : ℝ) / n) := by
  sorry

/-! ## Layer 12: From fields unramified outside m to discriminants, the index condition
and class-group torsion -/

/-- README 12.3: **class-group torsion from fields unramified outside `m`.** Let `A` be an
algebraically closed field of characteristic `0`, `K` a number field and `l ≥ 1`. Then the
number of classes `c` of `K` with `c ^ l = 1` is at most `l ^ l` times the number of embedded
fields of degree at most `[K:ℚ] · l` in `A` that are unramified outside `l · |disc K|`. -/
theorem card_pow_eq_one_classGroup_le_pow_mul_ncard (A : Type*) [Field A] [IsAlgClosed A]
    [CharZero A] (K : Type*) [Field K] [NumberField K] {l : ℕ} (hl : 1 ≤ l) :
    Nat.card {c : ClassGroup (𝓞 K) // c ^ l = 1} ≤
      l ^ l *
        (fieldsUnramifiedOutside A (Module.finrank ℚ K * l) (l * (discr K).natAbs)).ncard := by
  sorry

/-! ## Layer 13: The ten counting and torsion statements -/

/-- README 13.2: **fields of given discriminant.** Assume `𝒮`. Let `A` be an algebraically closed
field of characteristic `0`. For every `d` and all `n, D ≥ 1`, the embedded fields of degree at
most `d` with `|disc K| = D` form a finite set with at most `A(d, n) · D ^ (1 / n)` elements. -/
theorem finite_and_ncard_embeddedFields_discr_eq_le (hS : ShortTangentStatement)
    (A : Type*) [Field A] [IsAlgClosed A] [CharZero A] (d n D : ℕ) (hn : 1 ≤ n) (hD : 1 ≤ D) :
    {K | K ∈ embeddedFields A d ∧ (embeddedDiscr K).natAbs = D}.Finite ∧
      ({K | K ∈ embeddedFields A d ∧ (embeddedDiscr K).natAbs = D}.ncard : ℝ) ≤
        fieldCountConstant d n * (D : ℝ) ^ ((1 : ℝ) / n) := by
  sorry

/-- README 13.4: **Malle's upper bound with an explicit constant.** Assume `𝒮`. Let `A` be an
algebraically closed field of characteristic `0`. For all `d` and `a, n ≥ 1` and every real
`X ≥ 1`, the embedded fields of degree at most `d` with `|disc K| ≤ X` that satisfy Malle's index
condition `Ind(a)` form a finite set with at most `A(d, n) · X ^ (1 / a + 1 / n)` elements. -/
theorem finite_and_ncard_satisfiesIndexCondition_le (hS : ShortTangentStatement)
    (A : Type*) [Field A] [IsAlgClosed A] [CharZero A] (d a n : ℕ) (ha : 1 ≤ a) (hn : 1 ≤ n)
    {X : ℝ} (hX : 1 ≤ X) :
    {K | K ∈ embeddedFields A d ∧ |(embeddedDiscr K : ℝ)| ≤ X ∧
        SatisfiesIndexCondition K a}.Finite ∧
      ({K | K ∈ embeddedFields A d ∧ |(embeddedDiscr K : ℝ)| ≤ X ∧
        SatisfiesIndexCondition K a}.ncard : ℝ) ≤
        fieldCountConstant d n * X ^ ((1 : ℝ) / a + 1 / n) := by
  sorry

/-- README 13.5: **class-group torsion.** Assume `𝒮`. For all `d` and `l, n ≥ 1` and every number
field `K` of degree at most `d`, the number of classes `c` of `K` with `c ^ l = 1` is at most
`B(d, l, n) · |disc K| ^ (1 / n)`, where `B(d, l, n) = A(d · l + 1, n)`. -/
theorem card_pow_eq_one_classGroup_le_fieldCountConstant (hS : ShortTangentStatement)
    (d l n : ℕ) (hl : 1 ≤ l) (hn : 1 ≤ n) (K : Type*) [Field K] [NumberField K]
    (hK : Module.finrank ℚ K ≤ d) :
    (Nat.card {c : ClassGroup (𝓞 K) // c ^ l = 1} : ℝ) ≤
      fieldCountConstant (d * l + 1) n * |(discr K : ℝ)| ^ ((1 : ℝ) / n) := by
  sorry

end TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII
