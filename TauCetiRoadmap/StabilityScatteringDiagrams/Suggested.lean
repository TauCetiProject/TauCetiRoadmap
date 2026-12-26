module

import Mathlib
import TauCeti.Algebra.QuantumTorus.Basic

/-!
# Stability scattering diagrams

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These are proposed signatures with `sorry`. They isolate the algebra of the comparison before
completion. The Hall correspondences, completed diagram and moduli groupoids needed to state
the full comparison are targets in the README.
-/

namespace TauCetiRoadmap.StabilityScatteringDiagrams

noncomputable section

open TauCeti

variable {L R : Type*} [AddCommGroup L] [CommRing R]

/-- The order of the arguments is fixed by quotient-first convolution (§1.3). -/
def skewEuler (χ : LinearMap.BilinForm ℤ L) : LinearMap.BilinForm ℤ L :=
  χ.flip - χ

/-- Integrated mass in a single homogeneous degree (§3.1a). -/
def integrated (y : Rˣ) (χ : LinearMap.BilinForm ℤ L) (a : L) (mass : R) :
    QuantumTorus R L y (skewEuler χ) :=
  (((y ^ χ a a : Rˣ) : R) * mass) • QuantumTorus.monomial y (skewEuler χ) a

/-- One correspondence suffices. No assertion about products outside this pair is needed. -/
theorem integrated_extension (y : Rˣ) (χ : LinearMap.BilinForm ℤ L) (a b : L)
    (quotientMass subobjectMass flagMass : R)
    (hf : flagMass = ((y ^ (-2 * χ a b) : Rˣ) : R) * quotientMass * subobjectMass) :
    integrated y χ (a + b) flagMass =
      integrated y χ a quotientMass * integrated y χ b subobjectMass := by
  sorry

/-- Finite strata of an extension correspondence (§§3.1a, 3.4).
The two mass functions include the automorphism weights of the ends. -/
theorem integrated_strata {I J : Type*} [Fintype I] [Fintype J]
    (y : Rˣ) (χ : LinearMap.BilinForm ℤ L) (a b : L)
    (f : I → R) (g : J → R) (flags : I → J → R)
    (hf : ∀ i j, flags i j = ((y ^ (-2 * χ a b) : Rˣ) : R) * f i * g j) :
    integrated y χ (a + b) (∑ i, ∑ j, flags i j) =
      integrated y χ a (∑ i, f i) * integrated y χ b (∑ j, g j) := by
  sorry

/-- The two linear substitutions at a mutation differ by a shear (§4.5). -/
def shear (β : LinearMap.BilinForm ℤ L) (e x : L) : L := x - β x e • e

theorem shear_preserves (β : LinearMap.BilinForm ℤ L) (hβ : β.IsAlt) (e a b : L) :
    β (shear β e a) (shear β e b) = β a b := by
  sorry

/-- Laurent form of the structure constant, defined even at y = 1 (§5.3). -/
def quantumInt (y : Rˣ) (n : ℤ) : R :=
  (n.sign : R) * ∑ i ∈ Finset.range n.natAbs, ((y ^ ((n.natAbs : ℤ) - 1 - 2 * (i : ℤ)) : Rˣ) : R)

theorem quantumInt_one (n : ℤ) : quantumInt (1 : Rˣ) n = (n : R) := by
  sorry

/-- The commutator has a regular normalized coefficient without inverting y - y⁻¹. -/
theorem monomial_commutator (y : Rˣ) (β : LinearMap.BilinForm ℤ L) (hβ : β.IsAlt)
    (a b : L) :
    QuantumTorus.monomial y β a * QuantumTorus.monomial y β b -
      QuantumTorus.monomial y β b * QuantumTorus.monomial y β a =
    (((y : R) - (↑(y⁻¹) : R)) * quantumInt y (β a b)) •
      QuantumTorus.monomial y β (a + b) := by
  sorry

end

end TauCetiRoadmap.StabilityScatteringDiagrams
