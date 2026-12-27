module

import Mathlib
import TauCeti.Algebra.QuantumTorus.Basic
import TauCeti.QuantumGroups.QuantumInteger.Laurent.Basic

/-!
# Stability scattering diagrams

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These are proposed signatures with `sorry`. They isolate the algebra of the comparison before
completion. The integration comparison needs a categorical Hall algebra and a weight on stack
classes. The diagram comparison needs outgoing completion in addition to the existing wall
groups and path products. The family comparison needs the moduli groupoids of §6.2.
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

/-- Check the quotient-first Euler twist on one extension correspondence (§3.1a). -/
theorem integrated_extension (y : Rˣ) (χ : LinearMap.BilinForm ℤ L) (a b : L)
    (quotientMass subobjectMass flagMass : R)
    (hf : flagMass = ((y ^ (-2 * χ a b) : Rˣ) : R) * quotientMass * subobjectMass) :
    integrated y χ (a + b) flagMass =
      integrated y χ a quotientMass * integrated y χ b subobjectMass := by
  sorry

/-- Check the same twist on finite strata of an extension correspondence (§§3.1a, 3.4).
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

/-- Check invariance of the skew form under the chart transition (§4.5). -/
theorem shear_preserves (β : LinearMap.BilinForm ℤ L) (hβ : β.IsAlt) (e a b : L) :
    β (shear β e a) (shear β e b) = β a b := by
  sorry

/-- Check the commutator normalization without inverting y - y⁻¹ (§5.3). -/
theorem monomial_commutator (y : Rˣ) (β : LinearMap.BilinForm ℤ L) (hβ : β.IsAlt)
    (a b : L) :
    QuantumTorus.monomial y β a * QuantumTorus.monomial y β b -
      QuantumTorus.monomial y β b * QuantumTorus.monomial y β a =
    (((y : R) - (↑(y⁻¹) : R)) * TauCeti.laurentEval y (TauCeti.laurentQuantumInteger (β a b))) •
      QuantumTorus.monomial y β (a + b) := by
  sorry

end

end TauCetiRoadmap.StabilityScatteringDiagrams
