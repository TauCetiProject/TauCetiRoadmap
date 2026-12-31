module

public import Mathlib
public import TauCeti.NumberTheory.NumberField.AbsoluteGaloisGroup.Decomposition
public import TauCeti.NumberTheory.NumberField.RestrictedRamification.Basic

/-!
# Self-dual automorphic representations with prescribed ramification: suggested signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for headline milestones; discharging them finishes neither a
layer nor the roadmap.

The headline statements, against the pinned Mathlib and Tau Ceti, are the two of Layer 7:
* the full local Galois groups of `G_{ℚ,S}` for a set `S` of primes with two elements, possibly
  infinite (§7.5, Chenevier–Clozel Thm. 5.1);
* its consequence that `ℚ_S` has finite subextensions of degree divisible by every `m`
  (§7.5, Chenevier–Clozel Cor. 5.2).

Layer 1 gives the antidiagonal matrix `J`, the involution `θ(g) = J ᵗg⁻¹ J⁻¹` and the principal
element `γ₀ = diag(1_n, −1_n)` of §1.3. Its two theorems, `γ₀ θ(γ₀) = −1` and the description of
the twisted centralizer of `γ₀` as a symplectic group, are the first and third items of §1.3 for
explicit matrices: sanity checks of these three definitions, not milestones of the roadmap.

Not stated here: the automorphic statements of Layers 2–6. These need automorphic
representations of `GL_{2n}(𝔸_ℚ)`, twisted orbital integrals and the twisted trace formula, none
of which is declared at the Tau Ceti pin.

`ℚ_S` is Tau Ceti's `TauCeti.RestrictedRamification.maxUnramifiedOutside ℚ (AlgebraicClosure ℚ) S`.
It imposes no condition at the archimedean place. The decomposition group at a maximal ideal `Q`
of the integral closure of `𝓞 ℚ` in `ℚ̄` is `TauCeti.GaloisRep.decompositionGroup ℚ Q`.

Suggested home: `TauCeti/NumberTheory/NumberField/RestrictedRamification/FullLocalGroups.lean`
for Layer 7, and `TauCeti/RepresentationTheory/Automorphic/TwistedGL/` for Layer 1.
-/

@[expose] public section

open IsDedekindDomain NumberField
open scoped Matrix

namespace TauCetiRoadmap.SelfDualAutomorphicRepresentationsWithPrescribedRamification

/-! ## Layer 1: the involution `θ` and the principal element `γ₀` -/

section Layer1

variable (R : Type*) [CommRing R]

/-- The antidiagonal matrix `J` of size `m`, with entries `1` on the antidiagonal. -/
def antidiagJ (m : ℕ) : Matrix (Fin m) (Fin m) R :=
  Matrix.of fun i j => if (i : ℕ) + j + 1 = m then 1 else 0

/-- The involution `θ(g) = J ᵗg⁻¹ J⁻¹` of §1.1, on all square matrices through the matrix
inverse `Matrix.inv`; on invertible matrices it is the automorphism of `GL_m`. -/
noncomputable def theta (m : ℕ) (g : Matrix (Fin m) (Fin m) R) : Matrix (Fin m) (Fin m) R :=
  antidiagJ R m * (g⁻¹)ᵀ * (antidiagJ R m)⁻¹

/-- The principal element `γ₀ = diag(1_n, −1_n)` of §1.3, of size `2n`. -/
def gammaZero (n : ℕ) : Matrix (Fin (2 * n)) (Fin (2 * n)) R :=
  Matrix.diagonal fun i => if (i : ℕ) < n then 1 else -1

variable {R}

/-- **§1.3.** `γ₀ θ(γ₀) = −1`, so the norm of `γ₀` is trivial. -/
theorem gammaZero_mul_theta_gammaZero (n : ℕ) :
    gammaZero R n * theta R (2 * n) (gammaZero R n) = -1 :=
  sorry

/-- **§1.3, Chenevier–Clozel Lemma 3.16.** An invertible `g` lies in the twisted centralizer of
`γ₀`, `g⁻¹ γ₀ θ(g) = γ₀`, exactly when it preserves the alternating form `γ₀ J`:
`g (γ₀ J) ᵗg = γ₀ J`. So the twisted centralizer is the symplectic group of `γ₀ J`. -/
theorem twistedCentralizer_gammaZero_iff (n : ℕ) (g : Matrix (Fin (2 * n)) (Fin (2 * n)) R)
    (hg : IsUnit g.det) :
    g⁻¹ * gammaZero R n * theta R (2 * n) g = gammaZero R n ↔
      g * (gammaZero R n * antidiagJ R (2 * n)) * gᵀ = gammaZero R n * antidiagJ R (2 * n) :=
  sorry

end Layer1

/-! ## Layer 7: full local Galois groups of `G_{ℚ,S}` -/

section Layer7

open TauCeti TauCeti.RestrictedRamification

/-- **Full local Galois groups (§7.5), Chenevier–Clozel Thm. 5.1.** Let `S` be a set of primes of
`ℚ`, finite or not, containing two distinct primes `v` and `w`. At every maximal ideal `Q` above
`v`, the decomposition group `D_Q = G_{ℚ_v}` meets `Gal(ℚ̄/ℚ_S)` trivially. So
`Gal(ℚ̄_v/ℚ_v) → G_{ℚ,S}` is injective, and the closure of `ℚ_S` in `ℚ̄_v` is `ℚ̄_v`. -/
theorem decompositionGroup_inf_fixingSubgroup_maxUnramifiedOutside_eq_bot
    {S : Set (HeightOneSpectrum (𝓞 ℚ))} {v w : HeightOneSpectrum (𝓞 ℚ)}
    (hv : v ∈ S) (hw : w ∈ S) (hvw : v ≠ w)
    (Q : Ideal (integralClosure (𝓞 ℚ) (AlgebraicClosure ℚ))) [Q.IsMaximal]
    (hQ : Q.under (𝓞 ℚ) = v.asIdeal) :
    GaloisRep.decompositionGroup ℚ Q ⊓
      (maxUnramifiedOutside ℚ (AlgebraicClosure ℚ) S).fixingSubgroup = ⊥ :=
  sorry

/-- **§7.5, Chenevier–Clozel Cor. 5.2.** If `S` contains two distinct primes, then for every
`m ≥ 1` there is a number field inside `ℚ_S`, hence unramified outside `S`, of degree divisible by
`m`: the supernatural order of `G_{ℚ,S}` is that of `Ẑ`. -/
theorem exists_finiteDimensional_le_maxUnramifiedOutside_dvd_finrank
    {S : Set (HeightOneSpectrum (𝓞 ℚ))} {v w : HeightOneSpectrum (𝓞 ℚ)}
    (hv : v ∈ S) (hw : w ∈ S) (hvw : v ≠ w) (m : ℕ) (hm : 0 < m) :
    ∃ L : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ L ∧
      L ≤ maxUnramifiedOutside ℚ (AlgebraicClosure ℚ) S ∧ m ∣ Module.finrank ℚ L :=
  sorry

end Layer7

end TauCetiRoadmap.SelfDualAutomorphicRepresentationsWithPrescribedRamification
