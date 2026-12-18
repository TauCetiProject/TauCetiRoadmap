module

public import Mathlib

/-!
# Motivic Steenrod operations: target signatures

The roadmap is `README.md`; this file is not the roadmap. Motivic cohomology, motivic spaces and
the category of motives are not declarations of the pinned libraries, so the theorems of the
roadmap about the operations `P^i`, about Margolis homology and about symmetric powers of motives
cannot be stated here. This file states the parts of the roadmap that are pure algebra, against
Mathlib alone: admissible sequences and the Adem relations for an odd prime (README 2.4, 3.1), the
presentation of the dual motivic Steenrod algebra at the prime `2` (README 3.2), the recursion for
the Milnor elements (README 3.3), the algebra behind the exactness of Margolis sequences
(README 4.4), even and odd objects (README 5.5), and scalar weight (README 6.2). Statements whose
proofs are not short are left as `sorry`. Every other target, with its API and its Checks, is
specified in `README.md` only.
-/

@[expose] public section

namespace TauCetiRoadmap.MotivicSteenrodOperations

/-! ## Layers 2 and 3: admissible sequences and Adem relations -/

/-- The tail `(s₁, ε₁), …, (s_k, ε_k)` of a sequence `(ε₀, s₁, ε₁, …, s_k, ε_k)` is admissible for
the prime `ℓ` when every `s_j` is positive and `s_j ≥ ℓ s_{j+1} + ε_j` (README 3.1). The leading
exponent `ε₀` is unconstrained. -/
def IsAdmissible (ℓ : ℕ) : List (ℕ × Bool) → Prop
  | [] => True
  | [(s, _)] => 1 ≤ s
  | (s, e) :: (s', e') :: t =>
      1 ≤ s ∧ ℓ * s' + (if e then 1 else 0) ≤ s ∧ IsAdmissible ℓ ((s', e') :: t)

/-- The monomial `P^{s₁} β^{ε₁} ⋯ P^{s_k} β^{ε_k}` of a sequence, in a ring with chosen elements
`β` and `P i` (README 3.1). -/
def monomial {A : Type*} [Monoid A] (β : A) (P : ℕ → A) : List (ℕ × Bool) → A
  | [] => 1
  | (s, e) :: t => P s * (if e then β else 1) * monomial β P t

/-- The degree and the weight of the operation `P^{s₁} β^{ε₁} ⋯ P^{s_k} β^{ε_k}`: `P^s` has
bidegree `(2 s (ℓ - 1), s (ℓ - 1))` and `β` has bidegree `(1, 0)` (README 2.1). -/
def bidegree (ℓ : ℕ) : List (ℕ × Bool) → ℕ × ℕ
  | [] => (0, 0)
  | (s, e) :: t =>
      (2 * s * (ℓ - 1) + (if e then 1 else 0) + (bidegree ℓ t).1, s * (ℓ - 1) + (bidegree ℓ t).2)

/-- `P¹ P¹` is not admissible for any prime. -/
theorem not_isAdmissible_one_one {ℓ : ℕ} (hℓ : 2 ≤ ℓ) :
    ¬ IsAdmissible ℓ [(1, false), (1, false)] := by
  simp only [IsAdmissible, Bool.false_eq_true, ite_false]
  omega

/-- The Adem relations for the reduced powers at an odd prime `ℓ` (README 2.4), for a family
`P : ℕ → A` in an algebra over `ZMod ℓ`: for `a < ℓ b`,
`P^a P^b = Σ_t (-1)^{a+t} C((ℓ-1)(b-t) - 1, a - ℓ t) P^{a+b-t} P^t`, the sum over `0 ≤ t ≤ a/ℓ`.
In this range `t < b` and `ℓ t ≤ a`, so the truncated subtractions are exact. -/
def SatisfiesAdem (ℓ : ℕ) {A : Type*} [Ring A] [Algebra (ZMod ℓ) A] (P : ℕ → A) : Prop :=
  ∀ a b : ℕ, a < ℓ * b →
    P a * P b = ∑ t ∈ Finset.range (a / ℓ + 1),
      ((-1 : ZMod ℓ) ^ (a + t) * (((ℓ - 1) * (b - t) - 1).choose (a - ℓ * t) : ZMod ℓ)) •
        (P (a + b - t) * P t)

/-- The first Adem relation at the prime `3`: `P¹ P¹ = 2 P²` (README 2.4, Checks). -/
theorem adem_three_one_one {A : Type*} [Ring A] [Algebra (ZMod 3) A] (P : ℕ → A)
    (h : SatisfiesAdem 3 P) (h0 : P 0 = 1) : P 1 * P 1 = (2 : ZMod 3) • P 2 := by
  have := h 1 1 (by norm_num)
  simpa [h0, show (-1 : ZMod 3) = 2 from by decide] using this

/-! ## Layer 3: the dual algebra at the prime 2 and the Milnor elements -/

section Dual

open MvPolynomial

variable (H : Type*) [CommRing H] (τ ρ : H)

/-- The defining relation `τ_i² = τ ξ_{i+1} + ρ τ_{i+1} + ρ τ₀ ξ_{i+1}` of the dual motivic
Steenrod algebra at the prime `2` (README 3.2), as a polynomial over the coefficient ring `H`.
The variable `Sum.inl i` is `τ_i` and the variable `Sum.inr i` is `ξ_{i+1}`. -/
noncomputable def dualRelation (i : ℕ) : MvPolynomial (ℕ ⊕ ℕ) H :=
  X (Sum.inl i) ^ 2 -
    (C τ * X (Sum.inr i) + C ρ * X (Sum.inl (i + 1)) + C ρ * X (Sum.inl 0) * X (Sum.inr i))

/-- The commutative `H`-algebra presented by generators `τ_i` (`i ≥ 0`) and `ξ_i` (`i ≥ 1`) and
the relations `dualRelation`. For `H = H^{*,*}(k, ℤ/2)` and `τ`, `ρ` the classes of `-1`, this is
the dual motivic Steenrod algebra (README 3.2); the gradings are not recorded here. -/
abbrev DualSteenrodTwo : Type _ :=
  MvPolynomial (ℕ ⊕ ℕ) H ⧸ Ideal.span (Set.range (dualRelation H τ ρ))

/-- The exponent vectors `τ₀^{ε₀} ξ₁^{r₁} τ₁^{ε₁} ⋯` with every `ε_j ≤ 1`. -/
def milnorExponents : Set ((ℕ ⊕ ℕ) →₀ ℕ) := {m | ∀ i, m (Sum.inl i) ≤ 1}

/-- The class of the monomial with a given exponent vector. -/
noncomputable def dualMonomial (m : milnorExponents) : DualSteenrodTwo H τ ρ :=
  Ideal.Quotient.mk _ (MvPolynomial.monomial (m : (ℕ ⊕ ℕ) →₀ ℕ) 1)

/-- The monomials with all exponents of the `τ_i` at most one are linearly independent in the
dual algebra (README 3.2). -/
theorem linearIndependent_dualMonomial : LinearIndependent H (dualMonomial H τ ρ) := sorry

/-- The monomials with all exponents of the `τ_i` at most one span the dual algebra
(README 3.2). -/
theorem span_range_dualMonomial : Submodule.span H (Set.range (dualMonomial H τ ρ)) = ⊤ := sorry

end Dual

/-- The Milnor elements of a ring with chosen elements `β` and `P i`: `Q₀ = β` and
`Q_{i+1} = P^{ℓ^i} Q_i - Q_i P^{ℓ^i}`. In the motivic Steenrod algebra at an odd prime `ℓ` these
are the Milnor operations (README 3.3); at the prime `2` the recursion holds only up to terms
divisible by `ρ`. -/
def milnorQ {A : Type*} [Ring A] (ℓ : ℕ) (β : A) (P : ℕ → A) : ℕ → A
  | 0 => β
  | i + 1 => P (ℓ ^ i) * milnorQ ℓ β P i - milnorQ ℓ β P i * P (ℓ ^ i)

theorem milnorQ_one {A : Type*} [Ring A] (ℓ : ℕ) (β : A) (P : ℕ → A) :
    milnorQ ℓ β P 1 = P 1 * β - β * P 1 := by
  simp [milnorQ]

/-! ## Layer 4: the algebra behind the exactness of Margolis sequences -/

/-- If `Q² = 0` and `Q Φ - Φ Q` is multiplication by a unit, then the kernel of `Q` is its image
(README 4.4). -/
theorem ker_eq_range_of_comp_sub_comp_eq_smul {R M : Type*} [CommRing R] [AddCommGroup M]
    [Module R M] (Q Φ : M →ₗ[R] M) (c : R) (hc : IsUnit c) (hQ : Q ∘ₗ Q = 0)
    (h : Q ∘ₗ Φ - Φ ∘ₗ Q = c • LinearMap.id) : LinearMap.ker Q = LinearMap.range Q := by
  apply le_antisymm
  · intro x hx
    obtain ⟨u, rfl⟩ := hc
    have hx' : Q x = 0 := hx
    have h1 := LinearMap.congr_fun h x
    simp only [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply,
      LinearMap.id_apply, hx', map_zero, sub_zero] at h1
    refine ⟨(↑u⁻¹ : R) • Φ x, ?_⟩
    rw [map_smul, h1, smul_smul, Units.inv_mul, one_smul]
  · rintro _ ⟨y, rfl⟩
    exact LinearMap.congr_fun hQ y

/-! ## Layer 5: even and odd objects -/

section Parity

open CategoryTheory MonoidalCategory

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- An object is even when the exchange automorphism of `X ⊗ X` is the identity (README 5.5). -/
def IsEvenObject (X : C) : Prop := (β_ X X).hom = 𝟙 (X ⊗ X)

/-- An object of a preadditive braided category is odd when the exchange automorphism of
`X ⊗ X` is `-1` (README 5.5). -/
def IsOddObject [Preadditive C] (X : C) : Prop := (β_ X X).hom = -𝟙 (X ⊗ X)

/-- The unit object is even. -/
theorem isEvenObject_unit : IsEvenObject (𝟙_ C) := sorry

end Parity

/-! ## Layer 6: scalar weight -/

/-- Scalar weight of a map between abelian groups, relative to a prime `ℓ` (README 6.2): weight
`0` means `φ (ℓ x) = 0` and `φ (m x) = φ x` for `m` prime to `ℓ`; weight `s ≥ 1` means
`φ (m x) = m ^ s • φ x` for all integers `m`. A cohomology operation has scalar weight `s` when
each of its components does. -/
def HasScalarWeight {M N : Type*} [AddCommGroup M] [AddCommGroup N] (ℓ s : ℕ) (φ : M → N) : Prop :=
  if s = 0 then
    (∀ x, φ ((ℓ : ℤ) • x) = 0) ∧ ∀ m : ℤ, IsCoprime m (ℓ : ℤ) → ∀ x, φ (m • x) = φ x
  else ∀ (m : ℤ) (x : M), φ (m • x) = m ^ s • φ x

/-- An additive map has scalar weight one. -/
theorem hasScalarWeight_one_of_addMonoidHom {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (ℓ : ℕ) (φ : M →+ N) : HasScalarWeight ℓ 1 φ := by
  simp [HasScalarWeight, map_zsmul]

/-- A pointwise product of maps of scalar weights `s` and `t`, both positive, has scalar weight
`s + t` (README 6.2). -/
theorem HasScalarWeight.mul {M N : Type*} [AddCommGroup M] [CommRing N] {ℓ s t : ℕ}
    (hs : s ≠ 0) (ht : t ≠ 0) {φ ψ : M → N} (hφ : HasScalarWeight ℓ s φ)
    (hψ : HasScalarWeight ℓ t ψ) : HasScalarWeight ℓ (s + t) (fun x => φ x * ψ x) := sorry

/-- With values in a group killed by the prime `ℓ`, scalar weight `ℓ - 1` implies scalar weight
`0` (README 6.2). -/
theorem HasScalarWeight.zero_of_pred {M N : Type*} [AddCommGroup M] [AddCommGroup N] {ℓ : ℕ}
    (hℓ : ℓ.Prime) (hN : ∀ y : N, (ℓ : ℤ) • y = 0) {φ : M → N}
    (hφ : HasScalarWeight ℓ (ℓ - 1) φ) : HasScalarWeight ℓ 0 φ := sorry

end TauCetiRoadmap.MotivicSteenrodOperations
