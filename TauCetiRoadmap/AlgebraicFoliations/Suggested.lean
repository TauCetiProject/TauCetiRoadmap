module

import Mathlib
import TauCeti.RingTheory.FittingIdeal.Basic

/-!
# Algebraic foliations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the roadmap that are statable there,
with the three simple definitions they need.

A higher (Hasse–Schmidt) derivation `δ = (δ_i)` of a ring `A` is used throughout in the form of its
ring homomorphism `τ_δ : A → A⟦t⟧`, `a ↦ Σ δ_i(a) tⁱ`, whose constant coefficient is the identity
(README, Conventions); its components are the coefficients of `τ_δ`. No structure is introduced for
it: the statements take `τ` and the hypothesis on its constant coefficient as arguments.

Stated here:
* the stable primary decomposition theorem of Brown–Kuan (README §1.4);
* Seidenberg's theorem that a derivation preserving a domain containing `ℚ` preserves its complete
  integral closure (README §2.1), and its form for higher derivations in every characteristic
  (README §2.3);
* the splitting of a local ring, separated and complete for its maximal ideal, along a parameter
  moved by a higher derivation (README §3.1) and Zariski's lemma (README §3.2);
* the formal Jordan decomposition of a derivation of a complete local algebra (README §4.4) and the
  Poincaré–Dulac normal form on a formal power series ring (README §5.2);
* the stability of the Fitting ideals of the module of differentials under every derivation, in
  every characteristic (README §9.3);
* Saito's criterion for the freeness of the module of logarithmic vector fields (README §10.2).

Not statable at the pins:
* the birational description of foliations (README §7.3): the foliations on an integral scheme
  `X` locally of finite type over a field `k` correspond to the Lie–Rinehart subalgebras of
  `Der_k(K)`, `K = k(X)`. It lacks the carrier of a foliation: a saturated quasi-coherent
  submodule of the tangent sheaf `SheafOfModules.dual (Scheme.relativeDifferentials k X)` closed
  under the bracket of local vector fields. Mathlib has the submodules of a sheaf of modules
  (`SheafOfModules.Submodule`) and quasi-coherence (`SheafOfModules.IsQuasicoherent`), and the
  pinned Tau Ceti has the tangent sheaf and the correspondence between morphisms out of the sheaf
  of differentials and derivations (`Scheme.relativeDifferentialsHomEquiv`); neither library has
  the saturation of a submodule (README §6.1), the bracket of local vector fields on the sections
  of the tangent sheaf, or the identification of its generic stalk with `Der_k(K)` (README §7.1);
* the integrability criterion (README §8.1): a subspace of `Ω_{K/k}` with basis `ω_1, …, ω_q` has
  annihilator closed under the bracket iff `dω_i ∧ ω_1 ∧ ⋯ ∧ ω_q = 0`. It lacks the de Rham
  differential `Ωᵖ_{K/k} → Ωᵖ⁺¹_{K/k}` on the exterior powers of the Kähler differentials, which
  neither pinned library has (it is DiophantineApproximationAndTranscendence §5.6);
* the correspondence between foliations of codimension `q` and integrable subspaces of `Ω_{K/k}`,
  and between foliations and twisted `q`-forms (README §§8.2–8.3): they lack both carriers above;
* the discrepancies of foliated pairs and their crepant pullback (README §§11.1–11.3): they lack
  foliations, their canonical divisor and transform along proper birational morphisms, and the
  pullback of `ℚ`-Cartier Weil divisors (MultiplierIdealsOfPairsAndPointSeparation §9.10a).
-/

open PowerSeries IsLocalRing

namespace TauCetiRoadmap.AlgebraicFoliations

/-! ## Layer 1: Ideals stable under higher derivations -/

/-- An ideal `I` of `A` is stable under the higher derivation with ring homomorphism
`τ : A → A⟦t⟧` when every component maps `I` into `I`, that is `τ(I) ⊆ I⟦t⟧`, where `I⟦t⟧` is the
ideal of power series with all coefficients in `I` (README, Conventions and §1.1). -/
def IsHigherDerivationStable {A : Type*} [CommRing A] (τ : A →+* A⟦X⟧) (I : Ideal A) : Prop :=
  ∀ a ∈ I, ∀ n, coeff n (τ a) ∈ I

/-- **Stable primary decomposition** (README §1.4; Brown–Kuan 1972, Theorem 1). Let `A` be a
Noetherian ring, `τ : A → A⟦t⟧` the ring homomorphism of a higher derivation of `A` and `I` an ideal
stable under it. Then every associated prime of `I`, embedded ones included, is stable, and `I` has
a minimal primary decomposition all of whose components are stable. This holds in every
characteristic; for a derivation of a ring containing `ℚ` it is Seidenberg's theorem, through the
exponential higher derivation. -/
theorem stable_associatedPrimes_and_primaryDecomposition {A : Type*} [CommRing A]
    [IsNoetherianRing A] (τ : A →+* A⟦X⟧) (hτ : ∀ a, constantCoeff (τ a) = a) (I : Ideal A)
    (hI : IsHigherDerivationStable τ I) :
    (∀ P ∈ Submodule.associatedPrimes I, IsHigherDerivationStable τ P) ∧
      ∃ t : Finset (Ideal A), Submodule.IsMinimalPrimaryDecomposition I t ∧
        ∀ q ∈ t, IsHigherDerivationStable τ q := by
  sorry

/-! ## Layer 2: Derivations and integral closure -/

/-- **Seidenberg's theorem** (README §2.1; Seidenberg 1966, §3, the Theorem). Let `A` be a domain
containing `ℚ` with fraction field `K`, and `D` a derivation of `K` with `D(A) ⊆ A`. Then `D` maps
the complete integral closure of `A` in `K` (the elements almost integral over `A`) into itself.
For Noetherian `A` the complete integral closure is the integral closure
(`completeIntegralClosure_eq_integralClosure`), so `D` preserves the integral closure. -/
theorem derivation_mem_completeIntegralClosure {A K : Type*} [CommRing A] [IsDomain A]
    [Algebra ℚ A] [Field K] [Algebra A K] [IsFractionRing A K] (D : Derivation ℤ K K)
    (hD : ∀ a : A, D (algebraMap A K a) ∈ (algebraMap A K).range) :
    ∀ x ∈ completeIntegralClosure A K, D x ∈ completeIntegralClosure A K := by
  sorry

/-- **Seidenberg's theorem for higher derivations** (README §2.3; Seidenberg 1966, §5). Let `A` be
a domain with fraction field `K`, of any characteristic, and `τ : K → K⟦t⟧` the ring homomorphism
of a higher derivation of `K` whose components map `A` into `A`. Then every component maps the
complete integral closure of `A` in `K` into itself. -/
theorem higherDerivation_mem_completeIntegralClosure {A K : Type*} [CommRing A] [IsDomain A]
    [Field K] [Algebra A K] [IsFractionRing A K] (τ : K →+* K⟦X⟧)
    (hτ : ∀ x, constantCoeff (τ x) = x)
    (hA : ∀ a : A, ∀ n, coeff n (τ (algebraMap A K a)) ∈ (algebraMap A K).range) :
    ∀ x ∈ completeIntegralClosure A K, ∀ n, coeff n (τ x) ∈ completeIntegralClosure A K := by
  sorry

/-! ## Layer 3: Splitting a complete local ring along a parameter -/

/-- **Splitting along a parameter** (README §3.1; Brown–Kuan 1972, §II, Theorem 6). Let `O` be a
local ring, separated and complete for its maximal ideal `m` (not necessarily Noetherian), `x ∈ m`
and `τ : O → O⟦t⟧` the ring homomorphism of a higher derivation `δ` of `O` with `δ_1(x)` a unit and
`δ_i(x) = 0` for `i ≥ 2`. Then there is a subring `O₁` of `O` such that `O₁⟦X⟧ → O`, restricting
to the inclusion on `O₁` and sending `X` to `x`, is an isomorphism: `x` is analytically independent
over `O₁` and `O = O₁⟦x⟧`. -/
theorem exists_powerSeries_equiv_of_higherDerivation {O : Type*} [CommRing O] [IsLocalRing O]
    [IsAdicComplete (maximalIdeal O) O] (τ : O →+* O⟦X⟧)
    (hτ : ∀ a, constantCoeff (τ a) = a) {x : O} (hx : x ∈ maximalIdeal O)
    (h₁ : IsUnit (coeff 1 (τ x))) (h₂ : ∀ i, 2 ≤ i → coeff i (τ x) = 0) :
    ∃ (O₁ : Subring O) (φ : O₁⟦X⟧ ≃+* O), (∀ a : O₁, φ (C a) = a) ∧ φ X = x := by
  sorry

/-- **Zariski's lemma** (README §3.2; Zariski 1965, Lemma 4; Brown–Kuan 1972, §II, Corollary 1 of
Theorem 6). Let `O` be a local ring containing `ℚ`, separated and complete for its maximal ideal
(not necessarily Noetherian), `D` a derivation of `O` and `x` in the maximal ideal with `D(x)` a
unit. Then the kernel `O₁` of `D` is a subring of `O` such that `O₁⟦X⟧ → O`, restricting to the
inclusion on `O₁` and sending `X` to `x`, is an isomorphism. -/
theorem exists_powerSeries_equiv_ker_derivation {O : Type*} [CommRing O] [IsLocalRing O]
    [IsAdicComplete (maximalIdeal O) O] [Algebra ℚ O]
    (D : Derivation ℤ O O) {x : O} (hx : x ∈ maximalIdeal O) (hDx : IsUnit (D x)) :
    ∃ (O₁ : Subring O) (φ : O₁⟦X⟧ ≃+* O), (O₁ : Set O) = {a | D a = 0} ∧
      (∀ a : O₁, φ (C a) = a) ∧ φ X = x := by
  sorry

/-! ## Layer 4: Derivations of complete local algebras and the formal Jordan decomposition -/

/-- **The formal Jordan decomposition** (README §4.4; Martinet 1981, §1.1, over `ℂ⟦x⟧`; McQuillan
2008, Reminder I.2.3). Let `k` be a perfect field, `O` a complete Noetherian local `k`-algebra with
residue field `k` and maximal ideal `m`, and `D` a `k`-derivation of `O` with `D(m) ⊆ m`. Then there
is exactly one pair `(D_S, D_N)` of `k`-derivations of `O` with `D = D_S + D_N` and
`[D_S, D_N] = 0`, both mapping every `mʲ` into itself, such that for every `j` the endomorphisms of
the finite-dimensional `k`-vector space `O/mʲ` they induce are semisimple and nilpotent
respectively. -/
theorem existsUnique_formalJordanDecomposition {k O : Type*} [Field k] [PerfectField k]
    [CommRing O] [Algebra k O] [IsLocalRing O] [IsNoetherianRing O]
    [IsAdicComplete (maximalIdeal O) O]
    (hres : Function.Bijective (algebraMap k (ResidueField O)))
    (D : Derivation k O O) (hD : ∀ a ∈ maximalIdeal O, D a ∈ maximalIdeal O) :
    ∃! p : Derivation k O O × Derivation k O O,
      p.1 + p.2 = D ∧ ⁅p.1, p.2⁆ = 0 ∧
        ∃ (h₁ : ∀ j : ℕ, ((maximalIdeal O) ^ j).restrictScalars k ≤
            (((maximalIdeal O) ^ j).restrictScalars k).comap (p.1 : O →ₗ[k] O))
          (h₂ : ∀ j : ℕ, ((maximalIdeal O) ^ j).restrictScalars k ≤
            (((maximalIdeal O) ^ j).restrictScalars k).comap (p.2 : O →ₗ[k] O)),
          ∀ j, Module.End.IsSemisimple (Submodule.mapQ _ _ _ (h₁ j)) ∧
            IsNilpotent (Submodule.mapQ _ _ _ (h₂ j)) := by
  sorry

/-- The **coefficient Jacobian** of a `k`-derivation `D` of `k⟦x_1, …, x_n⟧`: the matrix whose
`(i, j)` entry is the coefficient of `x_j` in `D(x_i)`, that is `(∂a_i/∂x_j)(0)` for
`a_i = D(x_i)` (README §4.2). When `D(m) ⊆ m`, its transpose is the matrix of the linear part of
`D` on `m/m²` in the basis of the classes of the `x_i`. -/
noncomputable def coefficientJacobian {k : Type*} [Field k] {n : ℕ}
    (D : Derivation k (MvPowerSeries (Fin n) k) (MvPowerSeries (Fin n) k)) :
    Matrix (Fin n) (Fin n) k :=
  Matrix.of fun i j => MvPowerSeries.coeff (Finsupp.single j 1) (D (MvPowerSeries.X i))

/-! ## Layer 5: Formal normal forms -/

/-- **The Poincaré–Dulac normal form** (README §5.2; Martinet 1981, §1.2, the definition of normal
form and the remark after it; McQuillan 2008, Reminder I.2.3). Let `k` be a perfect field and `D` a
`k`-derivation of `R = k⟦x_1, …, x_n⟧` with `D(m) ⊆ m` whose linear part has all its eigenvalues in
`k`. Then there are formal coordinates, given by a `k`-algebra automorphism `φ` of `R`, scalars
`μ_1, …, μ_n` and a derivation `N` such that, in these coordinates, `D = Σ μ_i x_i ∂/∂x_i + N`,
every monomial `x^P` occurring in some `N(x_i)` is resonant (`⟨P, μ⟩ = μ_i` in `k`), and the linear
part of `N` is nilpotent. Then `Σ μ_i x_i ∂/∂x_i` and `N` are the semisimple and nilpotent parts of
the formal Jordan decomposition of `D` in these coordinates. -/
theorem exists_formalCoordinates_poincareDulac {k : Type*} [Field k] [PerfectField k] {n : ℕ}
    (D : Derivation k (MvPowerSeries (Fin n) k) (MvPowerSeries (Fin n) k))
    (hD : ∀ i, MvPowerSeries.constantCoeff (D (MvPowerSeries.X i)) = 0)
    (hsplit : (coefficientJacobian D).charpoly.Splits) :
    ∃ (φ : MvPowerSeries (Fin n) k ≃ₐ[k] MvPowerSeries (Fin n) k) (μ : Fin n → k)
      (N : Derivation k (MvPowerSeries (Fin n) k) (MvPowerSeries (Fin n) k)),
      (∀ f, φ.symm (D (φ f)) =
          ∑ i, MvPowerSeries.C (μ i) * MvPowerSeries.X i * MvPowerSeries.pderiv i f + N f) ∧
      (∀ i (P : Fin n →₀ ℕ), MvPowerSeries.coeff P (N (MvPowerSeries.X i)) ≠ 0 →
          ∑ j, (P j : k) * μ j = μ i) ∧
      IsNilpotent (coefficientJacobian N) := by
  sorry

/-! ## Layer 9: Invariant subschemes and singular loci -/

/-- **Fitting ideals of the differentials are stable** (README §9.3). Let `k` be a field, `A` a
finitely generated `k`-algebra and `D` a `k`-derivation of `A`. Then every Fitting ideal of the
module of Kähler differentials `Ω_{A/k}` is `D`-stable, in every characteristic. In characteristic
zero, for `A` reduced and equidimensional of dimension `d`, the `d`-th Fitting ideal cuts out the
non-smooth locus, so this is the invariance of the singular locus under vector fields (Seidenberg
1967, Theorem 5; Brown–Kuan 1972, Corollary of Theorem 5). -/
theorem fittingIdeal_kaehlerDifferential_stable {k A : Type*} [Field k] [CommRing A] [Algebra k A]
    [Algebra.FiniteType k A] (D : Derivation k A A) (j : ℕ) :
    ∀ a ∈ TauCeti.fittingIdeal A Ω[A⁄k] j, D a ∈ TauCeti.fittingIdeal A Ω[A⁄k] j := by
  sorry

/-! ## Layer 10: Vector fields and differential forms along a divisor -/

/-- The module of **logarithmic derivations** along `h`: the `k`-derivations `∂` of `O` with
`∂(h) ∈ (h)`, an `O`-submodule of `Der_k(O)` (README §10.1). For a local equation `h` of a reduced
divisor `D` at a point of a smooth `k`-scheme it is the stalk of `T_X(−log D)`. -/
def logDerivations {k O : Type*} [CommRing k] [CommRing O] [Algebra k O] (h : O) :
    Submodule O (Derivation k O O) where
  carrier := {v | v h ∈ Ideal.span {h}}
  add_mem' {v w} hv hw := by simpa using add_mem hv hw
  zero_mem' := by simp
  smul_mem' a v hv := by simpa using Ideal.mul_mem_left _ a hv

/-- **Saito's criterion** (README §10.2; Saito 1980, (1.8) ii, for complex manifolds). Let `k` be a
perfect field, `O` a local `k`-algebra essentially of finite type and formally smooth
over `k` (for instance the local ring of a smooth `k`-scheme at a point), `∂_1, …, ∂_n` a basis of
`Der_k(O)`, and `h ≠ 0` with `(h)` a radical ideal. Then the logarithmic derivations along `h` form
a free `O`-module iff there are `n` logarithmic derivations whose coefficient matrix in the basis
`∂_1, …, ∂_n` has determinant a unit times `h`; and any `n` logarithmic derivations with such a
determinant span the logarithmic derivations, hence form a basis of them (they are linearly
independent, their determinant being nonzero in the domain `O`). Characteristic zero is not needed:
the route uses only that the components of `V(h)` are generically smooth over `k`, which holds over
a perfect field. Over the imperfect `𝔽_p(s)`, with `h = x^p − s` in `k[x]_{(h)}`, every derivation
is logarithmic, so `d/dx` is a logarithmic basis and `h·d/dx`, of determinant `h`, is logarithmic
but spans only `h` times the logarithmic derivations: the second statement needs `k` perfect. -/
theorem free_logDerivations_iff {k O : Type*} [Field k] [PerfectField k] [CommRing O] [Algebra k O]
    [IsLocalRing O] [Algebra.EssFiniteType k O] [Algebra.FormallySmooth k O] {n : ℕ}
    (b : Module.Basis (Fin n) O (Derivation k O O)) (h : O) (hh : h ≠ 0)
    (hrad : (Ideal.span {h}).IsRadical) :
    (Module.Free O (logDerivations (k := k) h) ↔
      ∃ v : Fin n → Derivation k O O, (∀ i, v i ∈ logDerivations h) ∧
        Associated (Matrix.of fun i j => b.repr (v i) j).det h) ∧
    ∀ v : Fin n → Derivation k O O, (∀ i, v i ∈ logDerivations h) →
      Associated (Matrix.of fun i j => b.repr (v i) j).det h →
        Submodule.span O (Set.range v) = logDerivations (k := k) h := by
  sorry

end TauCetiRoadmap.AlgebraicFoliations
