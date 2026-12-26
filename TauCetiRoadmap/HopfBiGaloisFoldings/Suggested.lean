import Mathlib

/-!
These are suggested forms, not an exhaustive checklist. README.md is definitive.

The headline theorems are not statable at the pins, because their carriers are missing:

* the Hopf algebra of a coherent system (§§1.1–1.3), its central exact sequence (§1.4) and its
  faithfully graded representation category (§§2.1–2.3) need bi-Galois objects and the cotensor
  product of bicomodule algebras (Tau Ceti has right comodule algebras only), and a Hopf algebra
  structure on the function algebra `K → k`;
* the inverse reconstruction (§2.4) needs the same carriers and the central quotient of
  HopfCentralQuotients §0.1;
* the comparison `A ≅ B(M̃) # kG` (§3.3) needs, in addition, Nichols algebras of Yetter–Drinfeld
  modules (CoalgebraFiltrationsAndChevalley §3.1) over the nonabelian group `G`.

Each becomes statable once its carriers exist. What can be stated now is the Fourier idempotent
algebra of §0.3 over the coefficient field, with the eigenvalue convention used in Layer 3.
-/

namespace TauCetiRoadmap.HopfBiGaloisFoldings

/-- A central block in the function algebra; multiplication is pointwise. -/
def blockIdempotent {K k : Type*} [DecidableEq K] [Zero k] [One k]
    (t : K) : K → k := fun u ↦ if u = t then 1 else 0

/-- Sanity check, not a target: distinct algebra blocks multiply to zero, rather than to a block
indexed by a group product. -/
theorem blockIdempotent_mul_of_ne {K k : Type*} [DecidableEq K] [Semiring k]
    (t u : K) (h : t ≠ u) :
    blockIdempotent (k := k) t * blockIdempotent u = 0 := by
  funext v
  by_cases hv : v = t
  · subst hv
    simp [blockIdempotent, h]
  · simp [blockIdempotent, hv]

/-- The normalized Fourier idempotent `e_t = |Σ|⁻¹ ∑_p t(p)⁻¹ p` of §0.3 over a field `k`. -/
noncomputable def fourierIdempotent {k SigmaGroup : Type*} [Field k] [CommGroup SigmaGroup]
    [Fintype SigmaGroup] (t : SigmaGroup →* kˣ) : MonoidAlgebra k SigmaGroup :=
  (Fintype.card SigmaGroup : k)⁻¹ •
    ∑ p : SigmaGroup, MonoidAlgebra.single p (((t p)⁻¹ : kˣ) : k)

/-- Multiplication by `p` acts on `e_t` by the eigenvalue `t(p)`. -/
theorem single_mul_fourierIdempotent {k SigmaGroup : Type*} [Field k] [CommGroup SigmaGroup]
    [Fintype SigmaGroup] (t : SigmaGroup →* kˣ) (p : SigmaGroup) :
    MonoidAlgebra.single p (1 : k) * fourierIdempotent t = ((t p : kˣ) : k) • fourierIdempotent t := by
  sorry

/-- The inverse character and cardinality normalization give an idempotent. -/
theorem fourierIdempotent_mul_self {k SigmaGroup : Type*} [Field k] [CharZero k]
    [CommGroup SigmaGroup] [Fintype SigmaGroup] (t : SigmaGroup →* kˣ) :
    fourierIdempotent t * fourierIdempotent t = fourierIdempotent t := by
  sorry

/-- Fourier idempotents of distinct characters are orthogonal. -/
theorem fourierIdempotent_mul_of_ne {k SigmaGroup : Type*} [Field k] [CharZero k]
    [CommGroup SigmaGroup] [Fintype SigmaGroup] {t u : SigmaGroup →* kˣ} (h : t ≠ u) :
    fourierIdempotent t * fourierIdempotent u = 0 := by
  sorry

end TauCetiRoadmap.HopfBiGaloisFoldings
