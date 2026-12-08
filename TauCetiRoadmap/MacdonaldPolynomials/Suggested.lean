import Mathlib

/-! Actual finite-variable difference operators on native polynomial/fraction
carriers. The stable P,Q and Jack carriers are supplied by the roadmap's
dependencies and are not invented here. `sorry` marks unproved roadmap goals. -/
universe u
namespace TauCetiRoadmap.MacdonaldPolynomials
noncomputable section
variable {k : Type u} [Field k] {N : ℕ}
abbrev Poly (k : Type u) [Field k] (N : ℕ) := MvPolynomial (Fin N) k
abbrev Rat (k : Type u) [Field k] (N : ℕ) := FractionRing (Poly k N)
def x (i : Fin N) : Rat k N := algebraMap (Poly k N) (Rat k N) (MvPolynomial.X i)
def shift (q : k) (I : Finset (Fin N)) (f : Poly k N) : Rat k N :=
  MvPolynomial.eval₂ (algebraMap k (Rat k N))
    (fun i => if i ∈ I then algebraMap k (Rat k N) q * x i else x i) f
def coefficient (t : k) (I : Finset (Fin N)) : Rat k N :=
  ∏ i ∈ I, ∏ j ∈ Finset.univ \ I,
    (algebraMap k (Rat k N) t * x i - x j) / (x i - x j)
def difference (q t : k) (r : ℕ) (f : Poly k N) : Rat k N :=
  algebraMap k (Rat k N) (t ^ (r * (r - 1) / 2)) *
    ∑ I ∈ (Finset.univ : Finset (Fin N)).powersetCard r,
      coefficient t I * shift q I f

/-- Pole cancellation and symmetry, Macdonald VI.3 (3.5)–(3.6).
No generic-parameter hypothesis is required for this polynomial statement. -/
theorem difference_preserves (q t : k) (r : ℕ) (f : Poly k N)
    (hf : f.IsSymmetric) :
    ∃ g : Poly k N, g.IsSymmetric ∧
      algebraMap (Poly k N) (Rat k N) g = difference q t r f := by
  sorry

/-- The commuting operator statement explicitly retains both polynomial lifts.
It is independent of arbitrary choices because the fraction-field map is injective. -/
theorem difference_commutes (q t : k) (r s : ℕ) (f g h : Poly k N)
    (hf : f.IsSymmetric)
    (hg : algebraMap (Poly k N) (Rat k N) g = difference q t r f)
    (hh : algebraMap (Poly k N) (Rat k N) h = difference q t s f) :
    difference q t s g = difference q t r h := by
  sorry
end
end TauCetiRoadmap.MacdonaldPolynomials
