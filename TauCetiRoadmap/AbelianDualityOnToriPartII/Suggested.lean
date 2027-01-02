module

public import Mathlib.Algebra.Polynomial.Laurent
public import Mathlib.RingTheory.LaurentSeries
public import Mathlib.Data.ZMod.Basic
public import TauCeti.RingTheory.LaurentSeries.LaurentPolynomial
public import TauCeti.RingTheory.LaurentSeries.Ramified

/-!
# Abelian duality on tori, part II: target signatures

The roadmap is README.md; this file is not the roadmap. It states, against the pinned Mathlib and
Tau Ceti, the headline theorems of the roadmap that those libraries can carry, each with `sorry`.

Stated here: residue duality on the torus (README §0.11). For every commutative ring `R`, the
sequence `diff a (i) = a₀[i] − a_∞[−i]` identifies the quotient of `R((T)) × R((T))` by the
Laurent polynomials, embedded at the two ends `0` and `∞`, with all sequences `ℤ → R`; the residue
pairing with the form `dT/T` at the two ends identifies the same quotient with the full `R`-linear
dual of `R[T, T⁻¹]`; and over `𝔽_p` the Cartier map `π − 1`, applied at both ends, is the transpose
of `z ↦ z^p − z`, its image modulo the Laurent polynomials being the classes with
`diff a (0) = 0`. The end maps are Tau Ceti's `LaurentPolynomial.toLaurentSeries` and its composite
with Mathlib's `LaurentPolynomial.invert`; the operator `π` is Tau Ceti's
`LaurentSeries.contract` of modulus `p` at residue `0`.

Not statable at the pins:

* The residue character and the duality of `HC¹(𝔾_aᵐ)` with `𝔽_p[T, T⁻¹]ᵐ` (README §1.2 (d), (e)):
  they need the cohomology with supports `HCⁱ` of a commutative group over the torus, the cohomology
  of the compact complex of its pocket, built from Godement complexes on the small étale sites of
  the torus and of its two Laurent ends, and traces on `HC³(𝔾_m)`; neither library has pockets,
  their compact complexes or the sheaf of points of a group scheme over a morphism with its stalks,
  so neither the boundaries of the logarithmic Cartier sequence nor the character can be formed.
* The test at `p` (README §3.12 (a)) and the two watches (§3.8): they need biextensions of
  commutative group schemes by `𝔾_m` with their row extensions and the pairing `cap` through
  extension boundaries on `HC²`, dual pairs given by the class of a biextension, universal vector
  extensions of abelian schemes, and the Verschiebung of a smooth commutative group scheme over a
  base of characteristic `p`; the pinned libraries have none of these (Tau Ceti has a Verschiebung
  for elliptic curves only).
* The duality theorem (README §§3.9 and 3.12 (b)): besides the carriers above it needs traces
  calibrated on the cup products of good frames and the pairings compatible with them, which are
  not in the libraries.
-/

@[expose] public section

open scoped LaurentPolynomial LaurentSeries

namespace TauCetiRoadmap.AbelianDualityOnToriPartII

/-! ## Layer 0: Residue duality on the torus -/

section Ring

variable (R : Type*) [CommRing R]

/-- The two ends of a Laurent polynomial: `ι(z) = (ι₀ z, ι_∞ z)` with `ι₀` the inclusion of
Laurent polynomials into Laurent series and `ι_∞` its composite with `T ↦ T⁻¹`, so that the
variable of the second factor stands for `S = T⁻¹` (NeronModelsAndHeights §1.1 (a)). -/
noncomputable def torusEnds (z : R[T;T⁻¹]) : R⸨X⸩ × R⸨X⸩ :=
  (LaurentPolynomial.toLaurentSeries z,
    LaurentPolynomial.toLaurentSeries (LaurentPolynomial.invert z))

/-- The difference sequence `diff a (i) = a₀[i] − a_∞[−i]`: the coefficient of `T^i` at the end
`0` minus the coefficient of `S^(−i)` at the end `∞`. -/
def residueDiff (a : R⸨X⸩ × R⸨X⸩) (i : ℤ) : R :=
  a.1.coeff i - a.2.coeff (-i)

/-- The residue pairing of a pair of Laurent series with a Laurent polynomial:
`⟨a, z⟩ = Res₀(ι₀(z)·a₀ dT/T) + Res_∞(ι_∞(z)·a_∞ dT/T)`, where `Res₀(b dT/T) = b[0]` and, as
`dT/T = −dS/S`, `Res_∞(b dT/T) = −b[0]`. -/
noncomputable def torusResiduePairing (a : R⸨X⸩ × R⸨X⸩) (z : R[T;T⁻¹]) : R :=
  ((torusEnds R z).1 * a.1).coeff 0 - ((torusEnds R z).2 * a.2).coeff 0

/-- Residue duality on the torus, the quotient (README §0.11 (a)): every sequence `ℤ → R` is the
difference sequence of a pair of Laurent series. -/
theorem residueDiff_surjective : Function.Surjective (residueDiff R) := by
  sorry

/-- Residue duality on the torus, the quotient (README §0.11 (a)): the difference sequence of a
pair of Laurent series vanishes exactly when the pair comes from a Laurent polynomial at the two
ends. -/
theorem residueDiff_eq_zero_iff (a : R⸨X⸩ × R⸨X⸩) :
    residueDiff R a = 0 ↔ ∃ w : R[T;T⁻¹], torusEnds R w = a := by
  sorry

/-- Residue duality on the torus (README §0.11 (b)): every `R`-linear form on `R[T, T⁻¹]` is the
residue pairing with some pair of Laurent series. -/
theorem exists_torusResiduePairing_eq (φ : Module.Dual R R[T;T⁻¹]) :
    ∃ a : R⸨X⸩ × R⸨X⸩, ∀ z, torusResiduePairing R a z = φ z := by
  sorry

/-- Residue duality on the torus (README §0.11 (b)): a pair of Laurent series pairs to zero with
every Laurent polynomial exactly when it comes from a Laurent polynomial at the two ends, so the
residue pairing identifies the quotient by the Laurent polynomials with the full dual. -/
theorem torusResiduePairing_eq_zero_iff (a : R⸨X⸩ × R⸨X⸩) :
    (∀ z, torusResiduePairing R a z = 0) ↔ ∃ w : R[T;T⁻¹], torusEnds R w = a := by
  sorry

end Ring

section Prime

variable (p : ℕ) [hp : Fact p.Prime]

/-- The Cartier map `C₁ = π − 1` at both ends over `𝔽_p`, where `π` keeps the coefficients of
exponent divisible by `p` and divides the exponents by `p`: `(πb)[j] = b[pj]`
(CrystalsAndSyntomicWindowsPartII §1.2, the Laurent examples). -/
noncomputable def wildEnds (a : (ZMod p)⸨X⸩ × (ZMod p)⸨X⸩) : (ZMod p)⸨X⸩ × (ZMod p)⸨X⸩ :=
  (LaurentSeries.contract (p.toPNat hp.out.pos) a.1 0 - a.1,
    LaurentSeries.contract (p.toPNat hp.out.pos) a.2 0 - a.2)

/-- Transposition over `𝔽_p` (README §0.11 (d)): the Cartier map at both ends is the transpose of
`z ↦ z^p − z` for the residue pairing. -/
theorem torusResiduePairing_wildEnds (a : (ZMod p)⸨X⸩ × (ZMod p)⸨X⸩) (z : (ZMod p)[T;T⁻¹]) :
    torusResiduePairing (ZMod p) (wildEnds p a) z = torusResiduePairing (ZMod p) a (z ^ p - z) := by
  sorry

/-- The image of the Cartier map over `𝔽_p` (README §0.11 (d)): the class of a pair of Laurent
series modulo the Laurent polynomials lies in the image of `π − 1` exactly when its difference
sequence vanishes at `0`, that is, when its residue pairing with the constant `1` is `0`. -/
theorem exists_wildEnds_eq_add_torusEnds_iff (a : (ZMod p)⸨X⸩ × (ZMod p)⸨X⸩) :
    (∃ (b : (ZMod p)⸨X⸩ × (ZMod p)⸨X⸩) (w : (ZMod p)[T;T⁻¹]),
        wildEnds p b = a + torusEnds (ZMod p) w) ↔
      residueDiff (ZMod p) a 0 = 0 := by
  sorry

end Prime

end TauCetiRoadmap.AbelianDualityOnToriPartII
