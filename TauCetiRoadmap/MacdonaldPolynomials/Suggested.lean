import Mathlib
import TauCeti.Combinatorics.Enumerative.Partition.Dominance

/-!
# Finite-variable Macdonald difference operators and eigenpolynomials

The README is the roadmap. This file gives native finite-variable targets;
`sorry` marks unproved specifications. The stable P, Q, Cauchy and Jack
constructions belong to this roadmap, but their statements require the stable
ring Lambda from SchurWeyl §7.5, which is absent at the pinned libraries.
The finite existence and uniqueness target is stated below without that ring.
-/
universe u
namespace TauCetiRoadmap.MacdonaldPolynomials
noncomputable section
variable {k : Type u} [Field k] {N : ℕ}

/-- Polynomials in N variables over the coefficient field. -/
abbrev PolynomialSpace (k : Type u) [Field k] (N : ℕ) := MvPolynomial (Fin N) k

/-- The rational-function field of the native polynomial ring. -/
abbrev RatFun (k : Type u) [Field k] (N : ℕ) := FractionRing (PolynomialSpace k N)

/-- A polynomial coordinate viewed in the rational-function field. -/
def coordinate (i : Fin N) : RatFun k N :=
  algebraMap (PolynomialSpace k N) (RatFun k N) (MvPolynomial.X i)

/-- Simultaneous q-shift of the coordinates selected by I. -/
def shift (q : k) (I : Finset (Fin N)) (f : PolynomialSpace k N) : RatFun k N :=
  MvPolynomial.eval₂ (algebraMap k (RatFun k N))
    (fun i => if i ∈ I then algebraMap k (RatFun k N) q * coordinate i else coordinate i) f

/-- The cross-subset coefficient; the t-power prefactor is in `difference`. -/
def coefficient (t : k) (I : Finset (Fin N)) : RatFun k N :=
  ∏ i ∈ I, ∏ j ∈ Finset.univ \ I,
    (algebraMap k (RatFun k N) t * coordinate i - coordinate j) / (coordinate i - coordinate j)

/-- The r-th finite Macdonald difference operator, Macdonald VI.3 (3.4)r–(3.5)r. -/
def difference (q t : k) (r : ℕ) (f : PolynomialSpace k N) : RatFun k N :=
  algebraMap k (RatFun k N) (t ^ (r * (r - 1) / 2)) *
    ∑ I ∈ (Finset.univ : Finset (Fin N)).powersetCard r,
      coefficient t I * shift q I f

/-- Pole cancellation and symmetry, Macdonald VI.3 (3.5)r–(3.9), pp316–317.
No generic-parameter hypothesis is needed for this polynomial statement. -/
theorem difference_preserves (q t : k) (r : ℕ) (f : PolynomialSpace k N)
    (hf : f.IsSymmetric) :
    ∃ g : PolynomialSpace k N, g.IsSymmetric ∧
      algebraMap (PolynomialSpace k N) (RatFun k N) g = difference q t r f := by
  sorry

/-- Generic commutation is Macdonald VI.4 (4.15)–(4.16), pp324–325;
polynomial coefficient identities extend it to every field and q,t specialization.
The injective fraction-field map makes the two polynomial lifts unique. -/
theorem difference_commutes (q t : k) (r s : ℕ) (f g h : PolynomialSpace k N)
    (hf : f.IsSymmetric)
    (hg : algebraMap (PolynomialSpace k N) (RatFun k N) g = difference q t r f)
    (hh : algebraMap (PolynomialSpace k N) (RatFun k N) h = difference q t s f) :
    difference q t s g = difference q t r h := by
  sorry

/-- A unique monic dominance-triangular joint eigenpolynomial for a partition
of length at most N; stable-ring construction is not an input to this target.
Macdonald VI.4 (4.7), p322, and (4.15), pp324–325. -/
theorem exists_unique_macdonald [Algebra ℚ k] (q t : k)
    (hqt : AlgebraicIndependent ℚ ![q, t]) {n : ℕ} (μ : n.Partition)
    (hμ : μ.parts.card ≤ N) :
    ∃! P : PolynomialSpace k N,
      (∃ c : n.Partition → k, c μ = 1 ∧ (∀ ν, c ν ≠ 0 → μ.Dominates ν) ∧
        P = ∑ ν, c ν • MvPolynomial.msymm (Fin N) k ν) ∧
      ∀ r, ∃ e : k, difference q t r P =
        algebraMap k (RatFun k N) e * algebraMap (PolynomialSpace k N) (RatFun k N) P := by
  sorry
end
end TauCetiRoadmap.MacdonaldPolynomials
