module

public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.NumberField.Discriminant.Defs
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.RingTheory.RamificationInertia.Ramification
public import TauCeti.Data.Nat.Tower
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic
public import TauCeti.NumberTheory.NumberField.PlacesOver.Relative
public import TauCeti.RingTheory.Valuation.Discrete.Order

/-!
# Effective counts of number fields and class-group torsion: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the hypothesis `𝒮` and the
roadmap's two headline theorems against the pinned Mathlib and Tau Ceti, the theorems each with
`sorry`, together with the few definitions their statements need: places with the step
normalisation, sizes and relations of size `g`, tangent spaces to relations, relations of bounded
degree and height, the log tangent norm, short vectors and short families, the short-tangent
statement `𝒮`, slow log tangent vectors and rigid points, and growth scales.

In README order:

* the hypothesis: the short-tangent statement `𝒮` (README 3.1), a definition, the proposition
  `ShortTangentStatement`; the roadmap plans no proof of it, and the count of rigid points assumes
  it;
* the headline theorem that small hypersurfaces cover no large grid (README 4.1);
* the headline theorem that rigid points are few, under `𝒮` (README 6.3).

Every headline is statable at the pins.
-/

@[expose] public section

noncomputable section

open NumberField IsDedekindDomain MvPolynomial

namespace TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsion

/-! ## Layer 2: Places, sizes, tangent spaces to relations, the log tangent norm, rigid points and
growth scales -/

/-- README 2.1: the order `ord_w(x)` of `x` at a place `w` of a number field: at a nonzero prime
`v` of `𝓞_F` it is Tau Ceti's order `Valuation.ord` of Mathlib's `v`-adic valuation, the integer
`n` with valuation of `x` equal to `exp (-n)`, and `0` at `x = 0`; at an infinite place it is
`0`. -/
def placeOrd {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → F → ℤ
  | Sum.inl v, x => Valuation.ord (v.valuation F) x
  | Sum.inr _, _ => 0

/-- README 2.1: the step `step_w`: `(log p) / e(v | p)` at a nonzero prime `v` of `𝓞_F` above the
prime number `p` (the characteristic of the residue field), and `0` at an infinite place. -/
def placeStep {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → ℝ
  | Sum.inl v => Real.log (ringChar (𝓞 F ⧸ v.asIdeal)) / (v.asIdeal.ramificationIdx ℤ : ℝ)
  | Sum.inr _ => 0

/-- README 2.1: the absolute value `|x|_w` with the step normalisation: at a nonzero prime `v`,
Tau Ceti's local-degree root over `ℚ` of Mathlib's finite place of `v`,
`x ↦ (FinitePlace.mk v x) ^ (1 / (e(v | p) f(v | p)))`, which is
`exp (-ord_v(x) · step_v) = p ^ (-ord_v(x) / e(v | p))` for `x ≠ 0` and restricts on `ℚ` to the
usual `p`-adic absolute value; `|x|_w = w(x)` for an infinite place `w` (no square at a complex
place). -/
def placeAbs {F : Type*} [Field F] [NumberField F] :
    TauCeti.GlobalNumberFields.Place F → F → ℝ
  | Sum.inl v, x => (FinitePlace.mk v).relativeAbsValue ℚ x
  | Sum.inr w, x => w x

/-- README 2.2: an element `a` of a commutative ring `R` has size `g` over `S ⊆ R` if it is the
value at members of `S` of an integer polynomial of total degree at most `g` whose coefficients
have absolute values adding up to at most `2 ^ g`. -/
def HasSizeOver {R : Type*} [CommRing R] (g : ℕ) (S : Set R) (a : R) : Prop :=
  ∃ P : MvPolynomial S ℤ, P.totalDegree ≤ g ∧ ∑ m ∈ P.support, (P.coeff m).natAbs ≤ 2 ^ g ∧
    aeval (fun s : S => (s : R)) P = a

/-- README 2.2: `P ∈ F[X_l : l ∈ ι]` is a relation of size `g` over `S ⊆ F` of the point `y`: it
has size `g` over the constants of `S` and the variables, and vanishes at `y`. -/
def IsRelationOfSize {F ι : Type*} [Field F] [NumberField F] (g : ℕ) (S : Set F) (y : ι → F)
    (P : MvPolynomial ι F) : Prop :=
  HasSizeOver g (C '' S ∪ Set.range X) P ∧ eval y P = 0

/-- README 2.3: the tangent space `𝒯_g(y; S)` to the relations of size `g` over `S` of `y`: the
vectors `u` with `Σ_l u_l · (∂P/∂X_l)(y) = 0` for every such relation `P`. -/
def tangentSpaceOfRelations {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (g : ℕ)
    (y : ι → F) (S : Set F) : Submodule F (ι → F) :=
  ⨅ (P : MvPolynomial ι F) (_ : IsRelationOfSize g S y P),
    LinearMap.ker (∑ l, eval y (pderiv l P) • LinearMap.proj l)

/-- README 2.4: the point `t ∈ F^τ` has a relation of degree `κ` and height `H`: `t` is a zero of
a nonzero polynomial over `F` of total degree `≤ κ` with every coefficient of absolute logarithmic
height `≤ H`. -/
def HasRelationOfDegreeHeight {F τ : Type*} [Field F] [NumberField F] (κ : ℕ) (H : ℝ)
    (t : τ → F) : Prop :=
  ∃ P : MvPolynomial τ F, eval t P = 0 ∧ P ≠ 0 ∧ P.totalDegree ≤ κ ∧
    ∀ m ∈ P.support, absLogHeight₁ (P.coeff m) ≤ H

open Classical in
/-- README 2.5: the log tangent norm `N_(x,w)(ξ)` at the place `w`: the largest of the numbers
`exp (-s_l) · |ξ_l|_w`, where `s_l = step_w` if `|o_l|_w = 1` and `s_l = 0` otherwise, and
`|o_m · ξ_l - o_l · ξ_m|_w`, with `o_l = ord_w(x_l)` read in `F`; it is `0` for an empty index
set. -/
def logTangentNorm {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (x : ι → F)
    (w : TauCeti.GlobalNumberFields.Place F) (ξ : ι → F) : ℝ :=
  (⨆ l, Real.exp (-(if placeAbs w (placeOrd w (x l) : F) = 1 then placeStep w else 0)) *
      placeAbs w (ξ l)) ⊔
    ⨆ lm : ι × ι,
      placeAbs w ((placeOrd w (x lm.2) : F) * ξ lm.1 - (placeOrd w (x lm.1) : F) * ξ lm.2)

/-- README 2.6: `u` is short of log length `t` at `x`: the log tangent norm of the quotient `u / x`
(taken coordinatewise, `0` where `x_l = 0`) is bounded by `1` at the primes and by `exp t` at the
infinite places. -/
def IsShortAt {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (x : ι → F) (t : ℝ)
    (u : ι → F) : Prop :=
  (∀ v : HeightOneSpectrum (𝓞 F), logTangentNorm x (Sum.inl v) (u / x) ≤ 1) ∧
    ∀ w : InfinitePlace F, logTangentNorm x (Sum.inr w) (u / x) ≤ Real.exp t

/-- README 2.6: the subspace `T` has a short family at `x` indexed by `τ` of total length `ℓ`:
vectors `u_t ∈ T`, short of log lengths `ℓ_t` at `x`, with linearly independent quotients
`u_t / x` and `Σ_t ℓ_t ≤ ℓ`. -/
def HasShortFamily {F ι : Type*} [Field F] [NumberField F] [Fintype ι] (τ : Type*) [Fintype τ]
    (x : ι → F) (T : Submodule F (ι → F)) (ℓ : ℝ) : Prop :=
  ∃ (u : τ → ι → F) (len : τ → ℝ), LinearIndependent F (fun t ↦ u t / x) ∧
    (∀ t, u t ∈ T ∧ IsShortAt x (len t) (u t)) ∧ ∑ t, len t ≤ ℓ

/-- README 2.7: `v ∈ ℚ^ι` is a slow log tangent vector for `(g, C, η)` at `y`: it lies in
`𝒯_g(y; C)`, its quotient `v / y` lies in the lattice of the log
tangent norm (norm at most `1` at every prime), and `|v_l| ≤ exp (-η_l) · |y_l|` for every `l`. -/
def IsSlowVector {ι : Type*} [Fintype ι] (g : ℕ) (C : Set ℚ) (η : ι → ℝ) (y v : ι → ℚ) :
    Prop :=
  v ∈ tangentSpaceOfRelations g y C ∧
    (∀ p : HeightOneSpectrum (𝓞 ℚ), logTangentNorm y (Sum.inl p) (v / y) ≤ 1) ∧
    ∀ l, |(v l : ℝ)| ≤ Real.exp (-η l) * |(y l : ℝ)|

/-- README 2.7: the rigid points `R(g, C, η, H)`: the `y ∈ ℚ^ι` with coordinates of height
`≤ H`, at which `0` is the only slow log tangent vector for `(g, C, η)`, and among whose
coordinates every member of `C` occurs. -/
def rigidPoints {ι : Type*} [Fintype ι] (g : ℕ) (C : Set ℚ) (η : ι → ℝ) (H : ℝ) :
    Set (ι → ℚ) :=
  {y | (∀ l, absLogHeight₁ (y l) ≤ H) ∧ (∀ v, IsSlowVector g C η y v → v = 0) ∧
    C ⊆ Set.range y}

/-- README 2.9: a growth scale: sequences of naturals `dimension` (the README's `dim`) and `size`
(the README's `σ`) with `2 ≤ dimension s ≤ size s`, `2 · dimension s ≤ dimension (s + 1)` and
`size s ^ dimension s ≤ size (s + 1)` for every level `s`. -/
structure GrowthScale where
  /-- The dimension bound at the level `s`. -/
  dimension : ℕ → ℕ
  /-- The size `σ(s)` at the level `s`. -/
  size : ℕ → ℕ
  two_le_dimension (s : ℕ) : 2 ≤ dimension s
  dimension_le_size (s : ℕ) : dimension s ≤ size s
  two_mul_dimension_le (s : ℕ) : 2 * dimension s ≤ dimension (s + 1)
  size_pow_dimension_le (s : ℕ) : size s ^ dimension s ≤ size (s + 1)

/-! ## Layer 3: The short-tangent statement -/

/-- README 3.1: the short-tangent statement `𝒮`. For every number field `F`, finite types `ι`
and `τ`, point `x ∈ F^ι`, injection `j : τ → ι`, naturals `g, r, B, Q, κ`, reals `Λ ≥ 0` (the
README's `λ`) and `ℓ`, and set `C` of algebraic integers of `F` of house at most `exp Λ`: if
`#ι ≤ B`, every `h(x_l) ≤ B ℓ`, `0 < g ≤ 2 ^ 2 ^ r`, `κ ≥ 2 ^ 2 ^ ((8B) ^ 20 (r + 1))`, `Q ≥ 2`
and `Q ^ κ (Λ + (1 + log [F:ℚ]) ^ κ + log |disc F| / [F:ℚ]) ≤ B ℓ`, then the chosen coordinates
`x ∘ j` have a relation of degree `κ` and height `ℓ / Q`, or `𝒯_g(x; C)` has a short family at
`x` indexed by `τ` of total length `ℓ`.

The source development (LSABC26, New/Vojta/TangentVectors/Main.lean,
`LogTangent.hasBoundedHeightRelation_or_hasShortFamily`) proves it; this roadmap states it and
plans no proof. Number fields and finite index sets are taken in `Type`, which loses nothing:
every number field and every finite set is isomorphic to one there. -/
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

/-! ## Layer 4: Points on small hypersurfaces and classes of nearly equal numbers -/

/-- README 4.1: **small hypersurfaces cover no large grid.** Let `k` and `κ` be naturals,
`H ≥ 1` and `U ⊆ ℚ`, and suppose that each `k`-tuple of members of `U` is a zero of a nonzero
polynomial of degree `≤ κ` whose coefficients have height `≤ H`. Then `U` is a finite set of at
most `exp (49 (κ + 1) ^ k H)` rationals. For `k = 0` the hypothesis fails at the empty tuple. -/
theorem finite_and_ncard_le_of_small_hypersurfaces {k κ : ℕ} {H : ℝ}
    (hH : 1 ≤ H) {U : Set ℚ}
    (hU : ∀ t : Fin k → ℚ, (∀ i, t i ∈ U) → HasRelationOfDegreeHeight κ H t) :
    U.Finite ∧ (U.ncard : ℝ) ≤ Real.exp (49 * (κ + 1) ^ k * H) := by
  sorry

/-! ## Layer 6: Rigid points are few -/

/-- README 6.3: **rigid points are few.** Assume `𝒮`. Let `σ` be a growth scale and `s` a level
with `#ι ≤ σ(s)` and `g ≤ σ(s)`, let `C ⊆ ℚ`, `η ∈ ℝ^ι` with every `η_l ≥ 0`, and `H ≥ 0`. Then
`R(g, C, η, H)` is finite with at most `T₄(σ(s + 26)) · exp (H / σ(s)) · exp (Σ_l η_l)` elements,
`T₄` being the tower of height `4`. -/
theorem finite_and_ncard_rigidPoints_le (hS : ShortTangentStatement) (σ : GrowthScale)
    (s g : ℕ) {ι : Type*} [Fintype ι] (hι : Fintype.card ι ≤ σ.size s) (hg : g ≤ σ.size s)
    (C : Set ℚ) (η : ι → ℝ) (hη : ∀ l, 0 ≤ η l) {H : ℝ} (hH : 0 ≤ H) :
    (rigidPoints g C η H).Finite ∧
      ((rigidPoints g C η H).ncard : ℝ) ≤
        Nat.tower 4 (σ.size (s + 26)) * Real.exp (H / σ.size s) * Real.exp (∑ l, η l) := by
  sorry

end TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsion
