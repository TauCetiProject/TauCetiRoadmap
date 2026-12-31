import Mathlib
import TauCeti.RingTheory.WeilRestriction.Basic

/-!
# Jet schemes and arc spaces: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements give suggested Lean forms for headline results; proving them does not discharge
all the library development specified by the roadmap. They are stated against the pinned Mathlib
and Tau Ceti, with the few definitions they need, each with a real body.

Conventions (README, Conventions): `R` is the base ring, `A` an `R`-algebra, `T` a test algebra
and `m` the jet order; jets of order `m` take values in `T[u]/(u ^ (m + 1))`, written
`AdjoinRoot (X ^ (m + 1) : T[X])`. The jet algebra `jetAlgebra R A m` is Vojta's algebra of
Hasse–Schmidt derivations of order `m`, a quotient of the polynomial ring on symbols `X (a, k)`;
the arc algebra `arcAlgebra R A` is the quotient by all Hasse–Schmidt relations.

Stated below: the universal properties of the jet and arc algebras (1.1, 1.5); the comparison of
the jet algebra of a finitely presented algebra with Tau Ceti's Weil restriction (1.1); first-order
jets as the symmetric algebra of Kähler differentials (2.1); jets of a polynomial ring and the
triangular form of jet coordinates (2.2, 3.1); standard smoothness of the jet algebras of a
standard smooth algebra and the triviality of their truncations (3.3); the
regular-sequence property of the jets of functions with independent differentials (6.1); and the
complete-intersection criterion for the jets of a family of polynomials (6.2).

Not statable at the pins:
* the scheme-level statements of Layer 4 (the jet scheme `J_m(X/S)` of a non-affine scheme,
  smoothness of `J_m(X/S) → S` and of the truncations for smooth `X → S`): neither Mathlib nor
  Tau Ceti has a jet scheme of a non-affine scheme, and its construction (by gluing, 4.1) is the
  roadmap's work;
* the group-scheme statements of Layer 5 (the jet group scheme `J_m G` and its truncation
  kernels) for an arbitrary group scheme `G`: they need the same missing jet scheme of a non-affine
  group scheme. For affine `G = Spec H` with `H` finitely presented they are statements about Tau
  Ceti's Hopf algebra `WeilRestriction.instHopfAlgebra` and its points, which Tau Ceti already
  provides, transported along `jetAlgebra.exists_algEquiv_weilRestriction`;
* the statements of Layer 7: the contact-locus formulas for minimal log discrepancies and log
  canonical thresholds of pairs `(X, 𝔞^c)` (7.5), Mather–Jacobian discrepancies, inversion of
  adjunction and the jet formula for `mld_MJ` of an arbitrary variety (7.4, 7.6), and Mustaţă's
  theorem as its lci case (7.7): they need divisors over a variety, discrepancies, log
  resolutions and minimal log discrepancies, which have no carrier at the pins, and the jet scheme
  of a non-affine variety.
-/

universe u v

open Polynomial TensorProduct

noncomputable section

namespace TauCetiRoadmap.JetSchemesAndArcSpaces

/-! ## Layer 0: truncated polynomial rings and Hasse–Schmidt derivations -/

/-- `R[u]/(u ^ N)` is finite over `R`: it has the basis `1, u, …, u ^ (N - 1)` (README 0.1). -/
instance finite_X_pow (R : Type u) [CommRing R] (N : ℕ) :
    Module.Finite R (AdjoinRoot (X ^ N : R[X])) :=
  (Polynomial.monic_X_pow N).finite_adjoinRoot

/-- `R[u]/(u ^ N)` is projective, indeed free, over `R` (README 0.1). -/
instance projective_X_pow (R : Type u) [CommRing R] (N : ℕ) :
    Module.Projective R (AdjoinRoot (X ^ N : R[X])) :=
  haveI : Module.Free R (AdjoinRoot (X ^ N : R[X])) := (Polynomial.monic_X_pow N).free_adjoinRoot
  Module.Projective.of_free

/-! ## Layer 1: jet algebras and arc algebras -/

section JetAlgebra

variable (R : Type u) (A : Type v) [CommRing R] [CommRing A] [Algebra R A]

/-- The **Hasse–Schmidt relations of order `n`** (README 1.1, 1.5; Vojta, Definition 1.3) on the
symbols `X (a, k)`, standing for the `k`-th Hasse–Schmidt component of `a`: additivity in `a`,
`X (r, 0) = r` and `X (r, k) = 0` for `k > 0` and `r` in the image of `R`, and the Leibniz rule
`X (a * b, k) = ∑_{i + j = k} X (a, i) * X (b, j)` for `k ≤ n`. The value `n = ⊤` imposes the
Leibniz rule in every degree. -/
def hasseSchmidtRelations (n : ℕ∞) : Set (MvPolynomial (A × ℕ) R) :=
  {p | (∃ a b : A, ∃ k : ℕ,
      p = MvPolynomial.X (a + b, k) - MvPolynomial.X (a, k) - MvPolynomial.X (b, k)) ∨
    (∃ r : R, p = MvPolynomial.X (algebraMap R A r, 0) - MvPolynomial.C r) ∨
    (∃ r : R, ∃ k : ℕ, 0 < k ∧ p = MvPolynomial.X (algebraMap R A r, k)) ∨
    (∃ a b : A, ∃ k : ℕ, (k : ℕ∞) ≤ n ∧ p = MvPolynomial.X (a * b, k) -
      ∑ q ∈ Finset.HasAntidiagonal.antidiagonal k, MvPolynomial.X (a, q.1) * MvPolynomial.X (b, q.2))}

/-- **The jet algebra of order `m`** (README 1.1; Vojta, Definition 1.3): the coordinate ring of
`J_m(Spec A / Spec R)`, the quotient of the polynomial ring on the symbols `X (a, k)` by the
Hasse–Schmidt relations of order `m` and by `X (a, k) = 0` for `k > m`. -/
abbrev jetAlgebra (m : ℕ) : Type _ :=
  MvPolynomial (A × ℕ) R ⧸ Ideal.span (hasseSchmidtRelations R A m ∪
    {p | ∃ a : A, ∃ k : ℕ, m < k ∧ p = MvPolynomial.X (a, k)})

/-- **The arc algebra** (README 1.5; Vojta, Definition 1.3 with `m = ∞`): the quotient of the
polynomial ring on the symbols `X (a, k)` by all Hasse–Schmidt relations. -/
abbrev arcAlgebra : Type _ :=
  MvPolynomial (A × ℕ) R ⧸ Ideal.span (hasseSchmidtRelations R A ⊤)

variable {A}

/-- The jet coordinate `a⁽ᵏ⁾` of `a : A` in the jet algebra of order `m` (README 1.1), the class of
`X (a, k)`; it vanishes for `k > m`. -/
def jetCoord (m : ℕ) (a : A) (k : ℕ) : jetAlgebra R A m :=
  Ideal.Quotient.mk _ (MvPolynomial.X (a, k))

variable (A)

/-- **The universal property of the jet algebra** (README 1.1; Vojta, Corollary 1.8): `R`-algebra
maps `jetAlgebra R A m → T` are the `T[u]/(u ^ (m + 1))`-points of `Spec A`, the map `g` giving the
point `a ↦ ∑_{k ≤ m} g (a⁽ᵏ⁾) uᵏ`. -/
theorem jetAlgebra.exists_homEquiv (m : ℕ) (T : Type*) [CommRing T] [Algebra R T] :
    ∃ e : (jetAlgebra R A m →ₐ[R] T) ≃ (A →ₐ[R] AdjoinRoot (X ^ (m + 1) : T[X])),
      ∀ (g : jetAlgebra R A m →ₐ[R] T) (a : A),
        e g a = ∑ k ∈ Finset.range (m + 1),
          algebraMap T (AdjoinRoot (X ^ (m + 1) : T[X])) (g (jetCoord R m a k)) *
            AdjoinRoot.root (X ^ (m + 1) : T[X]) ^ k :=
  sorry

/-- **The universal property of the arc algebra** (README 1.5; Vojta, Corollary 1.8 with
`m = ∞`): `R`-algebra maps `arcAlgebra R A → T` are the `T⟦u⟧`-points of `Spec A`, the map `g`
giving the point whose `k`-th coefficient at `a` is `g` of the class of `X (a, k)`. -/
theorem arcAlgebra.exists_homEquiv (T : Type*) [CommRing T] [Algebra R T] :
    ∃ e : (arcAlgebra R A →ₐ[R] T) ≃ (A →ₐ[R] PowerSeries T),
      ∀ (g : arcAlgebra R A →ₐ[R] T) (a : A) (k : ℕ),
        PowerSeries.coeff k (e g a) = g (Ideal.Quotient.mk _ (MvPolynomial.X (a, k))) :=
  sorry

/-- **The jet algebra is the Weil restriction** (README 1.1): for `A` of finite presentation over
`R`, the jet algebra of order `m` is isomorphic to Tau Ceti's Weil restriction of
`R[u]/(u ^ (m + 1)) ⊗[R] A` along `R[u]/(u ^ (m + 1))`, the jet coordinate `a⁽ᵏ⁾` going to the
coefficient of `uᵏ` of the universal point at `1 ⊗ a`. -/
theorem jetAlgebra.exists_algEquiv_weilRestriction [Algebra.FinitePresentation R A] (m : ℕ) :
    ∃ e : jetAlgebra R A m ≃ₐ[R] TauCeti.Algebra.WeilRestriction R
        (AdjoinRoot (X ^ (m + 1) : R[X])) (AdjoinRoot (X ^ (m + 1) : R[X]) ⊗[R] A),
      ∀ (a : A) (k : ℕ), e (jetCoord R m a k) =
        TauCeti.Algebra.WeilRestriction.universalCoefficient
          ((Polynomial.lcoeff R k).comp
            (AdjoinRoot.modByMonicHom (Polynomial.monic_X_pow (m + 1) : (X ^ (m + 1) : R[X]).Monic)))
          ((1 : AdjoinRoot (X ^ (m + 1) : R[X])) ⊗ₜ[R] a) :=
  sorry

end JetAlgebra

section PolyJet

variable {R : Type u} [CommRing R] {σ : Type*}

/-- The jet `f⁽ᵏ⁾` of a polynomial `f` in the polynomial ring `J_m(𝔸^σ)` (README 1.3, 2.2): the
coefficient of `uᵏ` in `f(∑_{j ≤ m} xᵢ⁽ʲ⁾ uʲ)`, where `xᵢ⁽ʲ⁾` is the variable `X (i, j)`. -/
def polyJet (f : MvPolynomial σ R) (m k : ℕ) : MvPolynomial (σ × Fin (m + 1)) R :=
  (MvPolynomial.aeval (fun i : σ ↦ ∑ j : Fin (m + 1),
    Polynomial.monomial (j : ℕ) (MvPolynomial.X (i, j) : MvPolynomial (σ × Fin (m + 1)) R)) f).coeff k

end PolyJet

/-! ## Layer 2: differentials and jet coordinates -/

section Differentials

variable (R : Type u) (A : Type v) [CommRing R] [CommRing A] [Algebra R A]

/-- **First-order jets are tangent vectors** (README 2.1; Vojta, (1.4)):
`J_1(Spec A) = Spec Sym_A Ω_{A/R}`, by an isomorphism sending `f⁽⁰⁾` to `f` and `f⁽¹⁾` to `df`. -/
theorem jetAlgebra_one_equiv_symmetricAlgebra :
    ∃ e : jetAlgebra R A 1 ≃ₐ[R] SymmetricAlgebra A (Ω[A⁄R]),
      ∀ f : A, e (jetCoord R 1 f 0) = algebraMap A _ f ∧
        e (jetCoord R 1 f 1) = SymmetricAlgebra.ι A _ (KaehlerDifferential.D R A f) :=
  sorry

variable {R} {σ : Type*}

/-- **Triangular form of jet coordinates** (README 2.2): for `1 ≤ k ≤ m` the jet `f⁽ᵏ⁾` of a
polynomial `f` in finitely many variables is `∑ᵢ (∂f/∂xᵢ)(x⁽⁰⁾) · xᵢ⁽ᵏ⁾` plus a polynomial in the
jet coordinates of order `< k`. -/
theorem polyJet_sub_jacobian_mem_adjoin [Fintype σ] (m k : ℕ) (hk : 0 < k) (hkm : k < m + 1)
    (f : MvPolynomial σ R) :
    polyJet f m k -
        ∑ i, MvPolynomial.rename (fun j ↦ (j, (0 : Fin (m + 1)))) (MvPolynomial.pderiv i f) *
          MvPolynomial.X (i, ⟨k, hkm⟩) ∈
      Algebra.adjoin R {p | ∃ i : σ, ∃ j : Fin (m + 1), (j : ℕ) < k ∧ p = MvPolynomial.X (i, j)} :=
  sorry

end Differentials

/-! ## Layer 3: smoothness -/

section AffineSpace

variable (R : Type u) [CommRing R] (σ : Type*)

/-- **Jets of a polynomial ring** (README 3.1; Vojta, Proposition 5.1): `J_m(𝔸^σ) = 𝔸^(σ × {0, …, m})`,
by an isomorphism sending the jet coordinate `f⁽ᵏ⁾` of a polynomial `f` to `polyJet f m k`, in
particular `xᵢ⁽ᵏ⁾` to the variable `X (i, k)`. -/
theorem jetAlgebra.exists_algEquiv_mvPolynomial (m : ℕ) :
    ∃ e : jetAlgebra R (MvPolynomial σ R) m ≃ₐ[R] MvPolynomial (σ × Fin (m + 1)) R,
      ∀ (f : MvPolynomial σ R) (k : ℕ), k ≤ m → e (jetCoord R m f k) = polyJet f m k :=
  sorry

end AffineSpace

section Smooth

variable (R : Type u) (A : Type u) [CommRing R] [CommRing A] [Algebra R A]

/-- **Jets of a standard smooth algebra** (README 3.3): if `A` is standard smooth of relative
dimension `d` over `R`, then its jet algebra of order `m` is standard smooth of relative dimension
`d * (m + 1)`. -/
theorem jetAlgebra.isStandardSmoothOfRelativeDimension (d m : ℕ)
    [Algebra.IsStandardSmoothOfRelativeDimension d R A] :
    Algebra.IsStandardSmoothOfRelativeDimension (d * (m + 1)) R (jetAlgebra R A m) :=
  sorry

/-- **The truncation of a standard smooth algebra is a trivial affine-space bundle** (README 3.3): if `A` is standard smooth of relative dimension `d`, the jet algebra of
order `m + 1` is a polynomial algebra in `d` variables over the jet algebra of order `m`, the
structure map being the truncation `a⁽ᵏ⁾ ↦ a⁽ᵏ⁾`; so `J_(m+1)(Spec A) ≅ J_m(Spec A) × 𝔸^d` over
`J_m(Spec A)`. -/
theorem jetAlgebra.truncation_trivial (d m : ℕ)
    [Algebra.IsStandardSmoothOfRelativeDimension d R A] :
    ∃ e : MvPolynomial (Fin d) (jetAlgebra R A m) ≃ₐ[R] jetAlgebra R A (m + 1),
      ∀ (a : A) (k : ℕ), k ≤ m →
        e (MvPolynomial.C (jetCoord R m a k)) = jetCoord R (m + 1) a k :=
  sorry

end Smooth

/-! ## Layer 6: regular sequences, complete intersections and Koszul criteria -/

section CompleteIntersection

variable (K : Type u) [Field K] {σ : Type u} [Fintype σ] {r : ℕ}

/-- The jets `f_j⁽ᵏ⁾`, `j < r`, `k ≤ m`, of a family of polynomials, listed by order and then by
index, in the polynomial ring `J_m(𝔸^σ)` (README 6.2). -/
def jetList (f : Fin r → MvPolynomial σ K) (m : ℕ) : List (MvPolynomial (σ × Fin (m + 1)) K) :=
  (List.finRange (m + 1)).flatMap fun k ↦ (List.finRange r).map fun j ↦ polyJet (f j) m k

/-- **The complete-intersection criterion** (README 6.2): if `X = V(f₁, …, f_r) ⊂ 𝔸^σ` has dimension
`|σ| - r`, then the jets of order `≤ m` of the `f_j` form a regular sequence in the local ring of
`J_m(𝔸^σ)` at every point of `J_m(X)` if and only if `J_m(X)` has the expected dimension
`(m + 1)(|σ| - r)`. -/
theorem jetList_isRegular_localization_iff (f : Fin r → MvPolynomial σ K)
    (hr : r ≤ Fintype.card σ)
    (hdim : ringKrullDim (MvPolynomial σ K ⧸ Ideal.span (Set.range f)) =
      ((Fintype.card σ - r : ℕ) : WithBot ℕ∞))
    (m : ℕ) :
    (∀ (p : Ideal (MvPolynomial (σ × Fin (m + 1)) K)) [p.IsPrime],
      Ideal.ofList (jetList K f m) ≤ p →
        RingTheory.Sequence.IsRegular (Localization.AtPrime p)
          ((jetList K f m).map (algebraMap _ (Localization.AtPrime p)))) ↔
      ringKrullDim (MvPolynomial (σ × Fin (m + 1)) K ⧸ Ideal.ofList (jetList K f m)) =
        (((m + 1) * (Fintype.card σ - r) : ℕ) : WithBot ℕ∞) :=
  sorry

/-- **Jets of independent functions form a regular sequence** (README 6.1, Summary (4)): if some
`r × r` minor of the Jacobian matrix of `f` does not lie in the prime `p` (the differentials
`df_j` are independent at the point `p` of `𝔸^σ`), then at every point `q` of `J_m(V(f))` lying over
`p` the jets of order `≤ m` of the `f_j` form a regular sequence in the local ring of `J_m(𝔸^σ)`. -/
theorem jetList_isRegular_localization_of_det_pderiv_notMem (f : Fin r → MvPolynomial σ K)
    (p : Ideal (MvPolynomial σ K)) [p.IsPrime]
    (hp : ∃ e : Fin r ↪ σ,
      (Matrix.of fun j i : Fin r ↦ MvPolynomial.pderiv (e i) (f j)).det ∉ p)
    (m : ℕ) (q : Ideal (MvPolynomial (σ × Fin (m + 1)) K)) [q.IsPrime]
    (hq : Ideal.ofList (jetList K f m) ≤ q)
    (hqp : q.comap (MvPolynomial.rename fun i : σ ↦ (i, (0 : Fin (m + 1)))).toRingHom = p) :
    RingTheory.Sequence.IsRegular (Localization.AtPrime q)
      ((jetList K f m).map (algebraMap _ (Localization.AtPrime q))) :=
  sorry

end CompleteIntersection

end TauCetiRoadmap.JetSchemesAndArcSpaces

end
