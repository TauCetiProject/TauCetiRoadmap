module

public import Mathlib
public import TauCeti.RingTheory.Derivation.TaylorExp

/-!
# Exponential maps and the Makar-Limanov invariant: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions that
those statements need: exponential maps, their rings of invariants, factorially closed subrings,
the Makar-Limanov invariant and rigidity. Every other target, with its API and its Checks, is
specified in `README.md` only.
-/

@[expose] public section

namespace TauCetiRoadmap.LocallyNilpotentDerivationsAndExponentialMaps

open Polynomial TensorProduct

/-! ## Layer 1: exponential maps -/

/-- An exponential map on `A` over `R` (README 1.1): an algebra homomorphism `φ : A → A[t]` with
constant term the identity and `φ_s ∘ φ_t = φ_{s+t}`. In `A[X][X]` the inner variable `C X` is `s`
and the outer variable `X` is `t`. -/
structure ExponentialMap (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] where
  /-- The underlying algebra homomorphism `A → A[t]`. -/
  toAlgHom : A →ₐ[R] A[X]
  coeff_zero' : ∀ a, (toAlgHom a).coeff 0 = a
  comp' : ∀ a, (toAlgHom a).map toAlgHom.toRingHom =
    (toAlgHom a).eval₂ ((C : A[X] →+* A[X][X]).comp C) (C X + X)

namespace ExponentialMap

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- The ring of invariants `A^φ = {a | φ a = C a}` (README 1.2). -/
noncomputable def invariants (φ : ExponentialMap R A) : Subalgebra R A :=
  AlgHom.equalizer φ.toAlgHom CAlgHom

/-- A locally nilpotent derivation of a `ℚ`-algebra is the first component of an exponential map,
its Taylor expansion, whose invariants are the kernel of the derivation (README 1.3). -/
theorem exists_toAlgHom_eq_taylorExpPolynomial [Algebra ℚ A] (D : Derivation R A A)
    (hD : ∀ a, ∃ n, D^[n] a = 0) :
    ∃ φ : ExponentialMap R A, φ.toAlgHom = D.taylorExpPolynomial hD ∧
      ∀ a, a ∈ φ.invariants ↔ D a = 0 := by
  sorry

end ExponentialMap

/-! ## Layer 2: factorial closedness and slices -/

/-- A subring `B` of `A` is factorially closed when a nonzero product lying in `B` has both
factors in `B` (README, Conventions). -/
def IsFactoriallyClosed {A : Type*} [CommRing A] (B : Subring A) : Prop :=
  ∀ a b : A, a * b ≠ 0 → a * b ∈ B → a ∈ B ∧ b ∈ B

section Slices

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- The ring of invariants of an exponential map on a domain is factorially closed
(README 2.1). -/
theorem ExponentialMap.isFactoriallyClosed_invariants [IsDomain A] (φ : ExponentialMap R A) :
    IsFactoriallyClosed φ.invariants.toSubring := by
  sorry

/-- **Slice theorem** (README 2.2): if `s` is not invariant, `φ s` is monic and of least degree
among the `φ a` with `a` not invariant, then `A` is a polynomial ring in `s` over `A^φ`. -/
theorem ExponentialMap.bijective_aeval_of_slice (φ : ExponentialMap R A) (s : A)
    (hs : s ∉ φ.invariants) (hmonic : (φ.toAlgHom s).Monic)
    (hmin : ∀ a, a ∉ φ.invariants → (φ.toAlgHom s).natDegree ≤ (φ.toAlgHom a).natDegree) :
    Function.Bijective (aeval s : φ.invariants[X] →ₐ[φ.invariants] A) := by
  sorry

end Slices

/-! ## Layer 3: transcendence degree one -/

/-- **Domains of transcendence degree one** (README 3.1): if `φ` is a nontrivial exponential map on
a domain `A` of transcendence degree one over a field `k`, then the ring of invariants is the
algebraic closure `L` of `k` in `A`, and `A` is a polynomial ring in one variable over `L`. -/
theorem ExponentialMap.invariants_eq_algebraicClosure_of_trdeg_one {k A : Type*} [Field k]
    [CommRing A] [IsDomain A] [Algebra k A] (h : Algebra.trdeg k A = 1) (φ : ExponentialMap k A)
    (hφ : φ.invariants ≠ ⊤) :
    φ.invariants = Subalgebra.algebraicClosure k A ∧
      ∃ s : A, Function.Bijective (aeval s : φ.invariants[X] →ₐ[φ.invariants] A) := by
  sorry

/-- An integrally closed subalgebra of transcendence degree one of a polynomial ring over a field
is a polynomial ring in one variable (README 3.2). -/
theorem nonempty_algEquiv_polynomial_of_isIntegrallyClosed {k σ : Type*} [Field k]
    (B : Subalgebra k (MvPolynomial σ k)) [IsIntegrallyClosed B] (h : Algebra.trdeg k B = 1) :
    Nonempty (B ≃ₐ[k] k[X]) := by
  sorry

/-! ## Layer 4: the Makar-Limanov invariant -/

/-- The Makar-Limanov invariant: the intersection of the rings of invariants of all exponential
maps (README 4.1). -/
noncomputable def makarLimanov (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] : Subalgebra R A :=
  ⨅ φ : ExponentialMap R A, φ.invariants

/-- `A` is rigid when every exponential map on `A` is trivial (README 4.1). -/
def IsRigid (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] : Prop :=
  ∀ φ : ExponentialMap R A, φ.invariants = ⊤

/-- **Rigidity theorem for one variable** (README 4.3): for a rigid finitely generated domain `A`
over a field, the Makar-Limanov invariant of `A[x]` is `A`. -/
theorem makarLimanov_polynomial_of_isRigid {k A : Type*} [Field k] [CommRing A] [IsDomain A]
    [Algebra k A] [Algebra.FiniteType k A] (h : IsRigid k A) :
    makarLimanov k A[X] = (CAlgHom : A →ₐ[k] A[X]).range := by
  sorry

/-- **Cancellation for curves** (README 4.4): over an algebraically closed field, finitely
generated domains of transcendence degree one with isomorphic polynomial rings are isomorphic. -/
theorem nonempty_algEquiv_of_mvPolynomial_algEquiv_of_trdeg_one {k A₁ A₂ : Type*} [Field k]
    [IsAlgClosed k] [CommRing A₁] [IsDomain A₁] [Algebra k A₁] [Algebra.FiniteType k A₁]
    [CommRing A₂] [IsDomain A₂] [Algebra k A₂] [Algebra.FiniteType k A₂]
    (h₁ : Algebra.trdeg k A₁ = 1) (h₂ : Algebra.trdeg k A₂ = 1) {n : ℕ}
    (e : MvPolynomial (Fin n) A₁ ≃ₐ[k] MvPolynomial (Fin n) A₂) : Nonempty (A₁ ≃ₐ[k] A₂) := by
  sorry

/-- **Danielewski surfaces** (README 4.5): over any field `k`, for `n ≥ 2` and `h ∈ k[X]` with
`h(0) ≠ 0`, the Makar-Limanov invariant of `k[x, y, z]/(xⁿ y − z² − h(x) z)` is `k[x]`
(Crachiola, *On automorphisms of Danielewski surfaces*, Theorem 3.1 and Corollary 3.2). -/
theorem makarLimanov_danielewski {k : Type*} [Field k] {n : ℕ} (hn : 2 ≤ n) (h : k[X])
    (h0 : h.eval 0 ≠ 0) :
    makarLimanov k (MvPolynomial (Fin 3) k ⧸ Ideal.span
      ({MvPolynomial.X 0 ^ n * MvPolynomial.X 1 - MvPolynomial.X 2 ^ 2 -
        aeval (MvPolynomial.X 0) h * MvPolynomial.X 2} : Set (MvPolynomial (Fin 3) k))) =
      Algebra.adjoin k {Ideal.Quotient.mk _ (MvPolynomial.X 0)} := by
  sorry

/-- **The Koras–Russell cubic** (README 4.6): over an algebraically closed field `k`, the
Makar-Limanov invariant of `k[x, y, z, w]/(x + x² y + z² + w³)` is `k[x]` (Crachiola 2006,
Theorem 3.1). -/
theorem makarLimanov_korasRussell {k : Type*} [Field k] [IsAlgClosed k] :
    makarLimanov k (MvPolynomial (Fin 4) k ⧸ Ideal.span
      ({MvPolynomial.X 0 + MvPolynomial.X 0 ^ 2 * MvPolynomial.X 1 + MvPolynomial.X 2 ^ 2 +
        MvPolynomial.X 3 ^ 3} : Set (MvPolynomial (Fin 4) k))) =
      Algebra.adjoin k {Ideal.Quotient.mk _ (MvPolynomial.X 0)} := by
  sorry

/-- **The Koras–Russell cubic is not affine three-space** (README 4.6): over every field `k`,
`k[x, y, z, w]/(x + x² y + z² + w³)` is not isomorphic to `k[x₁, x₂, x₃]` as a `k`-algebra
(Crachiola 2006, Corollary 3.2). -/
theorem isEmpty_algEquiv_korasRussell_mvPolynomial {k : Type*} [Field k] :
    IsEmpty ((MvPolynomial (Fin 4) k ⧸ Ideal.span
      ({MvPolynomial.X 0 + MvPolynomial.X 0 ^ 2 * MvPolynomial.X 1 + MvPolynomial.X 2 ^ 2 +
        MvPolynomial.X 3 ^ 3} : Set (MvPolynomial (Fin 4) k))) ≃ₐ[k] MvPolynomial (Fin 3) k) := by
  sorry

/-! ## Layer 5: surfaces, the plane and cancellation -/

/-- **Polynomial ring over the invariants** (README 5.2): a unique factorisation domain of
transcendence degree two over a field `k`, which stays a unique factorisation domain over the
algebraic closure, is a polynomial ring in one variable over the invariants of any nontrivial
exponential map. -/
theorem bijective_aeval_of_geometricallyFactorial {k A : Type*} [Field k] [CommRing A]
    [IsDomain A] [Algebra k A] [UniqueFactorizationMonoid A]
    [IsDomain (AlgebraicClosure k ⊗[k] A)]
    [UniqueFactorizationMonoid (AlgebraicClosure k ⊗[k] A)] (htr : Algebra.trdeg k A = 2)
    (φ : ExponentialMap k A) (hφ : φ.invariants ≠ ⊤) :
    ∃ s : A, Function.Bijective (aeval s : φ.invariants[X] →ₐ[φ.invariants] A) := by
  sorry

/-- **Exponential maps on the plane** (README 5.3): a nontrivial exponential map on `k[x, y]` has
invariants `k[f]` for a coordinate system `(f, g)`, and the higher components of `φ g` lie in
`k[f]`. -/
theorem exists_coordinates_of_exponentialMap {k : Type*} [Field k]
    (φ : ExponentialMap k (MvPolynomial (Fin 2) k)) (hφ : φ.invariants ≠ ⊤) :
    ∃ e : MvPolynomial (Fin 2) k ≃ₐ[k] MvPolynomial (Fin 2) k,
      φ.invariants = Algebra.adjoin k {e (MvPolynomial.X 0)} ∧
      ∀ n, (φ.toAlgHom (e (MvPolynomial.X 1))).coeff (n + 1) ∈
        Algebra.adjoin k {e (MvPolynomial.X 0)} := by
  sorry

/-- **Characterisation of the plane** (README 5.4). -/
theorem nonempty_algEquiv_mvPolynomial_iff_makarLimanov_eq_bot {k A : Type*} [Field k]
    [CommRing A] [IsDomain A] [Algebra k A] [Algebra.FiniteType k A]
    [UniqueFactorizationMonoid A] [IsDomain (AlgebraicClosure k ⊗[k] A)]
    [UniqueFactorizationMonoid (AlgebraicClosure k ⊗[k] A)] (htr : Algebra.trdeg k A = 2) :
    Nonempty (A ≃ₐ[k] MvPolynomial (Fin 2) k) ↔ makarLimanov k A = ⊥ := by
  sorry

/-- **Cancellation for the plane** (README 5.5): over any field `k`, a commutative `k`-algebra
`A` with `A[x] ≅ k[x₁, x₂, x₃]` is isomorphic to `k[x₁, x₂]`. -/
theorem nonempty_algEquiv_mvPolynomial_fin_two {k A : Type*} [Field k] [CommRing A]
    [Algebra k A] (e : A[X] ≃ₐ[k] MvPolynomial (Fin 3) k) :
    Nonempty (A ≃ₐ[k] MvPolynomial (Fin 2) k) := by
  sorry

/-- Cancellation for the plane with the variable adjoined as `MvPolynomial (Fin 1) A`. -/
theorem nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial {k A : Type*} [Field k]
    [CommRing A] [Algebra k A]
    (e : MvPolynomial (Fin 1) A ≃ₐ[k] MvPolynomial (Fin (1 + 2)) k) :
    Nonempty (A ≃ₐ[k] MvPolynomial (Fin 2) k) := by
  sorry

/-- **Cancellation for factorial surfaces** (README 5.5): over an algebraically closed field,
finitely generated unique factorisation domains `A`, `A'` of transcendence degree two with
`A[x] ≅ A'[x]` are isomorphic. -/
theorem nonempty_algEquiv_of_polynomial_algEquiv_of_ufd {k A A' : Type*} [Field k]
    [IsAlgClosed k] [CommRing A] [IsDomain A] [Algebra k A] [Algebra.FiniteType k A]
    [UniqueFactorizationMonoid A] [CommRing A'] [IsDomain A'] [Algebra k A']
    [Algebra.FiniteType k A'] [UniqueFactorizationMonoid A'] (h : Algebra.trdeg k A = 2)
    (h' : Algebra.trdeg k A' = 2) (e : A[X] ≃ₐ[k] A'[X]) : Nonempty (A ≃ₐ[k] A') := by
  sorry

end TauCetiRoadmap.LocallyNilpotentDerivationsAndExponentialMaps
