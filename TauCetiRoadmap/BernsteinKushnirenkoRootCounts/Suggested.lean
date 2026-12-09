import Mathlib

/-!
# Bernstein–Kushnirenko root counts

Mixed volumes of convex polytopes in `Fin n → ℝ`, normalized so that `mixedVolume` of `n` copies
of `P` is `n! · vol P`, and the count of common zeros on the torus `(kˣ)ⁿ` of `n` Laurent
polynomials over an algebraically closed field of any characteristic. The headlines are
Bernstein's bound `isolatedTorusRootCount_le_mixedVolume`, the generic count
`exists_generic_torusRootCount_eq_mixedVolume`, Bernstein's non-degeneracy criterion
`isolatedTorusRootCount_eq_mixedVolume_iff` and Kushnirenko's theorem
`isolatedTorusRootCount_le_kushnirenko`, `isolatedTorusRootCount_eq_kushnirenko_iff`.
-/

open MeasureTheory
open scoped Pointwise ENNReal

namespace TauCetiRoadmap.BernsteinKushnirenkoRootCounts

/-! ## Layer 1: mixed volumes of polytopes -/

/-- 1.0 A nonempty convex polytope in `Fin n → ℝ`: the convex hull of a nonempty finite set. -/
def IsNonemptyPolytope {n : ℕ} (P : Set (Fin n → ℝ)) : Prop :=
  ∃ s : Finset (Fin n → ℝ), s.Nonempty ∧ P = convexHull ℝ (s : Set (Fin n → ℝ))

/-- 1.0 The mixed volume of `n` subsets of `Fin n → ℝ`, by inclusion–exclusion over the Minkowski
sums of subfamilies: `∑_I (-1)^(n + |I|) vol(∑_{i ∈ I} P i)`, the empty sum being `{0}`. With
this normalization the mixed volume of `n` copies of a polytope `P` is `n! · vol P`. -/
noncomputable def mixedVolume {n : ℕ} (P : Fin n → Set (Fin n → ℝ)) : ℝ :=
  ∑ I ∈ (Finset.univ : Finset (Fin n)).powerset,
    (-1 : ℝ) ^ (n + I.card) * (volume (∑ i ∈ I, P i)).toReal

/-- 1.1 Polarization: a symmetric function of `n` arguments in a commutative additive monoid that
is additive in each argument is determined by its values on the diagonal. -/
theorem factorial_mul_eq_sum_powerset {n : ℕ} {K : Type*} [AddCommMonoid K]
    (ρ : (Fin n → K) → ℝ) (hsymm : ∀ (σ : Equiv.Perm (Fin n)) (h : Fin n → K), ρ (h ∘ σ) = ρ h)
    (hadd : ∀ (h : Fin n → K) (j : Fin n) (f g : K),
      ρ (Function.update h j (f + g)) = ρ (Function.update h j f) + ρ (Function.update h j g))
    (h : Fin n → K) :
    (n.factorial : ℝ) * ρ h =
      ∑ I ∈ (Finset.univ : Finset (Fin n)).powerset,
        (-1 : ℝ) ^ (n + I.card) * ρ (fun _ ↦ ∑ i ∈ I, h i) := by
  sorry

/-- 1.2 Minkowski's theorem on the volume of a Minkowski combination: for nonempty polytopes
`P 0, …, P (s-1)` and nonnegative reals `c`, `n! · vol(∑ cᵢ Pᵢ)` is the homogeneous polynomial
of degree `n` in `c` whose coefficients are mixed volumes. -/
theorem factorial_mul_volume_sum_smul {n s : ℕ} (P : Fin s → Set (Fin n → ℝ))
    (hP : ∀ i, IsNonemptyPolytope (P i)) (c : Fin s → ℝ) (hc : ∀ i, 0 ≤ c i) :
    (n.factorial : ℝ) * (volume (∑ i, c i • P i)).toReal =
      ∑ w : Fin n → Fin s, (∏ k, c (w k)) * mixedVolume (P ∘ w) := by
  sorry

/-- 1.3 The mixed volume of `n` copies of a nonempty polytope is `n!` times its volume. -/
theorem mixedVolume_const {n : ℕ} {P : Set (Fin n → ℝ)} (hP : IsNonemptyPolytope P) :
    mixedVolume (fun _ : Fin n ↦ P) = (n.factorial : ℝ) * (volume P).toReal := by
  sorry

/-- 1.3 The mixed volume is symmetric in its arguments. -/
theorem mixedVolume_comp_perm {n : ℕ} (P : Fin n → Set (Fin n → ℝ)) (σ : Equiv.Perm (Fin n)) :
    mixedVolume (P ∘ σ) = mixedVolume P := by
  sorry

/-- 1.3 The mixed volume of nonempty polytopes is additive and positively homogeneous in each
argument under Minkowski combinations with nonnegative coefficients. -/
theorem mixedVolume_update_add_smul {n : ℕ} (P : Fin n → Set (Fin n → ℝ)) (j : Fin n)
    (hP : ∀ i, i ≠ j → IsNonemptyPolytope (P i)) {Q R : Set (Fin n → ℝ)}
    (hQ : IsNonemptyPolytope Q) (hR : IsNonemptyPolytope R) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    mixedVolume (Function.update P j (a • Q + b • R)) =
      a * mixedVolume (Function.update P j Q) + b * mixedVolume (Function.update P j R) := by
  sorry

/-- 1.3 The mixed volume of nonempty polytopes is nonnegative. -/
theorem mixedVolume_nonneg {n : ℕ} (P : Fin n → Set (Fin n → ℝ))
    (hP : ∀ i, IsNonemptyPolytope (P i)) : 0 ≤ mixedVolume P := by
  sorry

/-! ## Layer 2: Laurent systems on the torus -/

/-! The Newton polytope of a Laurent polynomial, copied verbatim from the roadmap
IrreducibilityCriteriaAndPrimeDivisors (its 1.4, `AddMonoidAlgebra.newtonPolytope`); the copy is to
be replaced by that declaration. It is empty for the zero polynomial. -/

noncomputable section

namespace AddMonoidAlgebra

variable {R σ : Type*} [CommSemiring R]

/-- The Newton polytope of a Laurent polynomial in several variables, an element of
`R[σ →₀ ℤ]`: the convex hull of the exponent vectors of its terms. The origin is not adjoined. -/
def newtonPolytope (f : AddMonoidAlgebra R (σ →₀ ℤ)) : Set (σ → ℝ) :=
  convexHull ℝ ((fun d : σ →₀ ℤ ↦ fun i ↦ (d i : ℝ)) '' (f.coeff.support : Set (σ →₀ ℤ)))

end AddMonoidAlgebra

end

section Torus

variable {k : Type*} [Field k] {n : ℕ}

/-- 2.0 The point `(α i)ᵢ` of `Fin n → ℝ` of an exponent `α ∈ ℤⁿ`. -/
def latticePoint (α : Fin n →₀ ℤ) : Fin n → ℝ := fun i ↦ (α i : ℝ)

/-- 2.0 The lattice polytope of a finite set of exponents: the convex hull of its points. -/
noncomputable def latticePolytope (A : Finset (Fin n →₀ ℤ)) : Set (Fin n → ℝ) :=
  convexHull ℝ (latticePoint '' (A : Set (Fin n →₀ ℤ)))

/-- 2.0 Evaluation of Laurent polynomials at a point `x` of the torus `(kˣ)ⁿ`: the algebra map
sending the monomial with exponent `α` to `∏ᵢ (x i) ^ (α i)`. -/
noncomputable def torusEval (x : Fin n → kˣ) : AddMonoidAlgebra k (Fin n →₀ ℤ) →ₐ[k] k :=
  AddMonoidAlgebra.lift (R := k) (M := Fin n →₀ ℤ) (A := k)
    ((Units.coeHom k).comp (AddMonoidHom.toMultiplicativeLeft
      (Finsupp.liftAddHom fun i ↦ zmultiplesHom (Additive kˣ) (Additive.ofMul (x i)))))

/-- 2.0 The maximal ideal of the point `x` of the torus: the kernel of evaluation at `x`. -/
noncomputable def torusIdeal (x : Fin n → kˣ) : Ideal (AddMonoidAlgebra k (Fin n →₀ ℤ)) :=
  RingHom.ker (torusEval x)

/-- 2.0 The ideal of a point of the torus is prime. -/
instance (x : Fin n → kˣ) : (torusIdeal x).IsPrime :=
  RingHom.ker_isPrime _

/-- 2.0 The intersection multiplicity of `f 0, …, f (m-1)` at a point `x` of the torus: the
length of the local ring at `x` modulo the ideal they generate. It is `0` off the common zeros,
finite and positive at isolated common zeros, and `⊤` at the other common zeros. -/
noncomputable def torusMultiplicity {m : ℕ} (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (x : Fin n → kˣ) : ℕ∞ :=
  Module.length (Localization.AtPrime (torusIdeal x))
    (Localization.AtPrime (torusIdeal x) ⧸
      (Ideal.span (Set.range f)).map (algebraMap _ (Localization.AtPrime (torusIdeal x))))

/-- 2.0 The number of common zeros on the torus counted with multiplicity: the supremum of the
finite partial sums of `torusMultiplicity`. It is `⊤` as soon as one common zero is not
isolated. -/
noncomputable def torusRootCount {m : ℕ} (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)) : ℕ∞ :=
  ⨆ s : Finset (Fin n → kˣ), ∑ x ∈ s, torusMultiplicity f x

/-- 2.0 The number of isolated common zeros on the torus counted with multiplicity: the points
of infinite multiplicity are left out. -/
noncomputable def isolatedTorusRootCount {m : ℕ}
    (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)) : ℕ∞ :=
  ⨆ s : Finset (Fin n → kˣ), ∑ x ∈ s,
    if torusMultiplicity f x = ⊤ then 0 else torusMultiplicity f x

/-- 2.0 The weight `⟨ν, α⟩ = ∑ᵢ νᵢ αᵢ` of an exponent `α` for the integer weight vector `ν`. -/
def weightOf (ν : Fin n → ℤ) (α : Fin n →₀ ℤ) : ℤ := ∑ i, ν i * α i

/-- 2.0 The initial form of `f` for the weight `ν`: the terms of `f` of least weight. -/
noncomputable def initialForm (ν : Fin n → ℤ) (f : AddMonoidAlgebra k (Fin n →₀ ℤ)) :
    AddMonoidAlgebra k (Fin n →₀ ℤ) :=
  letI := Classical.decPred fun α : Fin n →₀ ℤ ↦
    ∀ β ∈ f.coeff.support, weightOf ν α ≤ weightOf ν β
  AddMonoidAlgebra.ofCoeff
    (f.coeff.filter fun α ↦ ∀ β ∈ f.coeff.support, weightOf ν α ≤ weightOf ν β)

/-- 2.0 Bernstein's non-degeneracy condition: for no nonzero weight `ν` do the initial forms
`initialForm ν (f j)` have a common zero on the torus. -/
def IsBKKNondegenerate {m : ℕ} (f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)) : Prop :=
  ∀ ν : Fin n → ℤ, ν ≠ 0 → ¬ ∃ x : Fin n → kˣ, ∀ j, torusEval x (initialForm ν (f j)) = 0

/-- 2.0 The system with supports `A j` and coefficient vector `c`: `f j = ∑_{α ∈ A j} c_{j,α} x^α`.
-/
noncomputable def sparseSystem {m : ℕ} (A : Fin m → Finset (Fin n →₀ ℤ))
    (c : (Σ j, A j) → k) : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ) :=
  fun j ↦ ∑ α : A j, AddMonoidAlgebra.single (α : Fin n →₀ ℤ) (c ⟨j, α⟩)

/-- 2.1 Finiteness: a non-degenerate system has finitely many common zeros on the torus. -/
theorem finite_setOf_torusEval_eq_zero [IsAlgClosed k] {m : ℕ}
    {f : Fin m → AddMonoidAlgebra k (Fin n →₀ ℤ)} (hf : IsBKKNondegenerate f) :
    {x : Fin n → kˣ | ∀ j, torusEval x (f j) = 0}.Finite := by
  sorry

/-- 2.2 Non-degeneracy is generic: if `m ≥ n` or the sum of the lattice polytopes has dimension
less than `m`, then outside the zero set of a nonzero polynomial in the coefficients the system
has the prescribed Newton polytopes and is non-degenerate. -/
theorem exists_generic_isBKKNondegenerate [IsAlgClosed k] {m : ℕ}
    (A : Fin m → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty)
    (hm : n ≤ m ∨
      Module.finrank ℝ (vectorSpan ℝ (∑ j, latticePolytope (A j))) < m) :
    ∃ D : MvPolynomial (Σ j, A j) k, D ≠ 0 ∧ ∀ c : (Σ j, A j) → k, MvPolynomial.eval c D ≠ 0 →
      (∀ j, AddMonoidAlgebra.newtonPolytope (sparseSystem A c j) = latticePolytope (A j)) ∧
        IsBKKNondegenerate (sparseSystem A c) := by
  sorry

/-- 2.3 Bernstein's bound: `n` Laurent polynomials supported in `A 0, …, A (n-1)` have at most
the mixed volume of the lattice polytopes of the `A j` isolated common zeros on the torus,
counted with multiplicity. -/
theorem isolatedTorusRootCount_le_mixedVolume [IsAlgClosed k]
    (A : Fin n → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty)
    (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hf : ∀ j, (f j).coeff.support ⊆ A j) :
    (isolatedTorusRootCount f : ℝ≥0∞) ≤
      ENNReal.ofReal (mixedVolume fun j ↦ latticePolytope (A j)) := by
  sorry

/-- 2.4 Bernstein's non-degeneracy criterion: if the mixed volume of the Newton polytopes of
nonzero Laurent polynomials `f j` is nonzero, the bound is attained exactly when the system is
non-degenerate. -/
theorem isolatedTorusRootCount_eq_mixedVolume_iff [IsAlgClosed k]
    (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ)) (hf : ∀ j, f j ≠ 0)
    (hmv : mixedVolume (fun j ↦ AddMonoidAlgebra.newtonPolytope (f j)) ≠ 0) :
    (isolatedTorusRootCount f : ℝ≥0∞) =
        ENNReal.ofReal (mixedVolume fun j ↦ AddMonoidAlgebra.newtonPolytope (f j)) ↔
      IsBKKNondegenerate f := by
  sorry

/-- 2.5 Bernstein's theorem: for coefficients outside the zero set of a nonzero polynomial, a
system with supports `A j` has only isolated common zeros on the torus, and their number with
multiplicity is the mixed volume of the lattice polytopes of the `A j`. -/
theorem exists_generic_torusRootCount_eq_mixedVolume [IsAlgClosed k]
    (A : Fin n → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty) :
    ∃ D : MvPolynomial (Σ j, A j) k, D ≠ 0 ∧ ∀ c : (Σ j, A j) → k, MvPolynomial.eval c D ≠ 0 →
      torusRootCount (sparseSystem A c) = isolatedTorusRootCount (sparseSystem A c) ∧
        (torusRootCount (sparseSystem A c) : ℝ≥0∞) =
          ENNReal.ofReal (mixedVolume fun j ↦ latticePolytope (A j)) := by
  sorry

/-- 2.6 Kushnirenko's bound: `n` Laurent polynomials supported in one set `A` have at most
`n! · vol(conv A)` isolated common zeros on the torus. -/
theorem isolatedTorusRootCount_le_kushnirenko [IsAlgClosed k] (A : Finset (Fin n →₀ ℤ))
    (hA : A.Nonempty) (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hf : ∀ j, (f j).coeff.support ⊆ A) :
    (isolatedTorusRootCount f : ℝ≥0∞) ≤
      (n.factorial : ℝ≥0∞) * volume (latticePolytope A) := by
  sorry

/-- 2.6 Kushnirenko's criterion: if every `f j` has the full-dimensional Newton polytope `P`, the
bound `n! · vol P` is attained exactly when the system is non-degenerate. -/
theorem isolatedTorusRootCount_eq_kushnirenko_iff [IsAlgClosed k] {P : Set (Fin n → ℝ)}
    (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ))
    (hf : ∀ j, AddMonoidAlgebra.newtonPolytope (f j) = P)
    (hP : volume P ≠ 0) :
    (isolatedTorusRootCount f : ℝ≥0∞) = (n.factorial : ℝ≥0∞) * volume P ↔
      IsBKKNondegenerate f := by
  sorry

/-- 2.7 A common zero of infinite multiplicity, that is, on a positive-dimensional component of
the common zero set, forces a strict inequality in Bernstein's bound when the mixed volume is
nonzero. -/
theorem isolatedTorusRootCount_lt_of_torusMultiplicity_eq_top [IsAlgClosed k]
    (A : Fin n → Finset (Fin n →₀ ℤ)) (hA : ∀ j, (A j).Nonempty)
    (f : Fin n → AddMonoidAlgebra k (Fin n →₀ ℤ)) (hf : ∀ j, (f j).coeff.support ⊆ A j)
    (hmv : mixedVolume (fun j ↦ latticePolytope (A j)) ≠ 0)
    {x : Fin n → kˣ} (hx : torusMultiplicity f x = ⊤) :
    (isolatedTorusRootCount f : ℝ≥0∞) <
      ENNReal.ofReal (mixedVolume fun j ↦ latticePolytope (A j)) := by
  sorry

end Torus

end TauCetiRoadmap.BernsteinKushnirenkoRootCounts
