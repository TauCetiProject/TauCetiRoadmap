import Mathlib.Algebra.Group.Basic

/-!
# Finite-group lattice anyons: suggested magnetic-label exchange

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.

The file fixes the positive magnetic exchange of README §4.2, source formula (58) of [K]:
`magneticBraid`, its two three-strand placements `braidLeft` and `braidRight`, and two
convention checks. The checks hold in every group by unfolding; they test the sign and order
of the exchange, not the lattice model, and they are the general form of the §4.2 Check.

The headline theorems of the README are not stated here, because the carriers they are about
are themselves construction targets of the roadmap and do not exist at the pins:

* §1.1, the orthonormal orbit basis of the ground space and
  `dim ker H = #(Hom(π₁Σ, G)/G)`: needs the finite cellulation carrier, its configuration
  Hilbert space and the projector Hamiltonian of §§0.1–0.2.
* §3.1, the two-site and `n`-site ribbon bases with Gram matrix `|G|⁻¹ δ δ`: needs the
  typed ribbon words and ribbon operators of §2.2 and the separated-site spaces `L(M)`.
* §3.2, the sector decomposition
  `L(d₁,…,dₙ) ≅ (⊗ᵢ U_dᵢ*) ⊗ Hom_D(1, ⊗ᵢ U_dᵢ)` with its commutant: needs the finite-group
  double and its unitary module model of §2.1, and the local algebras of §3.2.
* §4.2, ribbon interchange on `L(M)` equals the categorical exchange `c_K`: needs the
  ribbon interchange maps of §4.2 and the centre comparison of §4.1.
-/

namespace TauCetiRoadmap.FiniteGroupLatticeAnyons

variable {G : Type*} [Group G]

/-- README §4.2: the positive (counterclockwise) magnetic exchange `(a, b) ↦ (a b a⁻¹, a)` of
source formula (58). -/
def magneticBraid (p : G × G) : G × G := (p.1 * p.2 * p.1⁻¹, p.1)

/-- The exchange `magneticBraid` acting on the first two of three magnetic labels. -/
def braidLeft (p : G × G × G) : G × G × G :=
  (p.1 * p.2.1 * p.1⁻¹, p.1, p.2.2)

/-- The exchange `magneticBraid` acting on the last two of three magnetic labels. -/
def braidRight (p : G × G × G) : G × G × G :=
  (p.1, p.2.1 * p.2.2 * p.2.1⁻¹, p.2.1)

/-- Convention check for README §4.2: the positive exchange preserves the ordered product of
the two magnetic labels, the total flux. -/
theorem magneticBraid_preservesProduct (p : G × G) :
    (magneticBraid p).1 * (magneticBraid p).2 = p.1 * p.2 := by
  simp [magneticBraid]

/-- Convention check for README §4.2: the two placements of the positive exchange satisfy the
Yang–Baxter (braid) relation. -/
theorem magneticBraid_yangBaxter (p : G × G × G) :
    braidLeft (braidRight (braidLeft p)) =
      braidRight (braidLeft (braidRight p)) := by
  simp [braidLeft, braidRight, mul_assoc]

end TauCetiRoadmap.FiniteGroupLatticeAnyons
