module

public import Mathlib

/-!
# BeilinsonFlach: target signatures

The roadmap is README.md; this file is not the roadmap. It is the roadmap's acceptance test:
it states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap
that are statable there. None is currently statable, so this file states no theorem.

* The geometric Rankin–Eisenstein regulator formula (README §2.2) needs the actual modular
  coefficient systems, Eisenstein symbols, diagonal Gysin and Abel–Jacobi maps, syntomic
  cohomology and Bloch–Kato logarithm, together with the independently constructed
  improved (p-stabilized Eisenstein) Rankin value and its depletion comparison. The tensor and polynomial algebra at the pins does
  not supply these geometric objects.
* The ordinary explicit reciprocity law (§5.1) needs Hida coefficient families, their
  Beilinson–Flach classes, differential classes, fractional congruence ideals and the
  independently constructed Rankin–Selberg p-adic L-function.
* The ordinary Bloch–Kato vanishing and elliptic–Artin finiteness theorems (§§6.3–6.4) need
  the Rankin tensor Galois representations, their ordinary filtrations and Selmer comparisons.
  The pins already have the elliptic m-Selmer group and untwisted L(E,s); §6.4 additionally
  needs the Artin-twisted L(E₀,ρ,s) continued to s=1 and the ρ-isotypic p-infinity Selmer
  group over the splitting field, local comparison maps, the classical complex Rankin–Selberg L-function of §2.1 with its finite Euler corrections, and Euler-system descent with Greenberg local conditions.
* Coleman-family interpolation and reciprocity (§§7.1–7.2) need the distribution-valued
  classes, noble-family cohomology, trianguline regulator and analytic Eisenstein projection.

No abstract Prop fields or arbitrary cohomology/L-function carriers stand in for these
missing constructions. Geometric specializations and critical specializations have the
separate ranges fixed in the README.
-/
