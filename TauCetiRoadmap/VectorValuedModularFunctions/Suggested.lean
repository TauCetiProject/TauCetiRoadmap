import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import TauCeti.NumberTheory.ModularForms.WeakForm
import TauCeti.NumberTheory.ModularForms.QExpansion.Laurent
import TauCeti.NumberTheory.ModularForms.SturmBound

/-!
# VectorValuedModularFunctions: target signatures

The roadmap is README.md; this file is not the roadmap and supplies its acceptance signatures.
The bounded unitary weight-zero statement uses native manifold and
isometric-representation carriers. The strict-width comparison starts from
an actual representation's scalar-slash automorphy law, component holomorphy
and all-cusp exponential growth. Independent kernel containment yields
native scalar weak forms on Γ(N); supplied all-cusp boundedness after Δ^m
clears their poles. Its Laurent cutoff is an integer B-mN, with B the native
finite-index Sturm bound and N the principal subgroup's strict width.
The hweight hypothesis is kept to match §4.1's nonnegative clearing-weight
convention; it is redundant for truth of the comparison theorem.

The general augmented principal-part headline is not statable because no native
fixed-gauge cusp-coefficient carrier exists at the pins. QSeriesPartitionsAndMockModularForms
§§8.1, 8.4a must supply the integral holomorphic space and semisimple shifted
expansions, including their coefficient vector at actual exponent zero in
the translation-fixed eigenspace. Ordinary scalar Laurent coefficient zero
already exists; the missing carrier is the general representation-dependent
actual-exponent-zero datum, not scalar constant coefficients. Central/value-
span and invariant-form transport are separate README adapters.
-/

namespace TauCetiRoadmap.VectorValuedModularFunctions

open Matrix UpperHalfPlane Filter
open scoped MatrixGroups Manifold

noncomputable section

/-- An everywhere cusp-bounded holomorphic unitary weight-zero form is an
invariant constant. Boundedness at every cusp is an input, not a sample test. -/
theorem bounded_unitary_weight_zero_is_invariant_constant
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] {Γ : Subgroup SL(2, ℤ)} [Γ.FiniteIndex]
    (ρ : Γ →* (V ≃ₗᵢ[ℂ] V)) (F : ℍ → V)
    (hol : MDifferentiable 𝓘(ℂ) 𝓘(ℂ, V) F)
    (haut : ∀ (γ : Γ) (τ : ℍ), F ((γ : SL(2, ℤ)) • τ) = ρ γ (F τ))
    (hbdd : ∀ g : SL(2, ℤ), ∃ C : ℝ, ∀ᶠ τ in atImInfty, ‖F (g • τ)‖ ≤ C) :
    ∃ v : V, (∀ τ, F τ = v) ∧ ∀ γ : Γ, ρ γ v = v := by
  sorry

open ModularForm CongruenceSubgroup Asymptotics
open scoped ModularForm

/-- Actual vector-valued forms agree if an independently proved congruence
kernel, all-cusp Δ^m pole clearing and the strict-width Laurent cutoff hold.
The component weak-form hypotheses are derived, not assumed redundantly. -/
theorem compare_via_scalar_sturm
    {d : ℕ} {Γ : Subgroup SL(2, ℤ)} {N : ℕ} [NeZero N]
    (k : ℤ) (m : ℕ) (hweight : 0 ≤ k + 12 * (m : ℤ))
    (ρ : Γ →* GL (Fin d) ℂ) (hΓ : Gamma N ≤ Γ)
    (hker : ∀ γ : Γ, (γ : SL(2, ℤ)) ∈ Gamma N → ρ γ = 1)
    (F G : ℍ → Fin d → ℂ)
    (hFhol : ∀ j, MDiff (fun τ ↦ F τ j))
    (hGhol : ∀ j, MDiff (fun τ ↦ G τ j))
    (hFaut : ∀ (γ : Γ) (τ : ℍ) (j : Fin d),
      (((fun z ↦ F z j) ∣[k] (γ : SL(2, ℤ))) τ) =
        ((ρ γ).val *ᵥ F τ) j)
    (hGaut : ∀ (γ : Γ) (τ : ℍ) (j : Fin d),
      (((fun z ↦ G z j) ∣[k] (γ : SL(2, ℤ))) τ) =
        ((ρ γ).val *ᵥ G τ) j)
    (hFgrowth : ∀ (j : Fin d) (g : SL(2, ℤ)), ∃ C : ℝ,
      ((fun τ ↦ F τ j) ∣[k] g) =O[atImInfty]
        (fun τ : ℍ ↦ Real.exp (C * τ.im)))
    (hGgrowth : ∀ (j : Fin d) (g : SL(2, ℤ)), ∃ C : ℝ,
      ((fun τ ↦ G τ j) ∣[k] g) =O[atImInfty]
        (fun τ : ℍ ↦ Real.exp (C * τ.im)))
    (hpole : ∀ (j : Fin d) (g : SL(2, ℤ)), IsBoundedAtImInfty
      ((((fun τ ↦ F τ j - G τ j) * discriminant ^ m)
        ∣[k + 12 * (m : ℤ)] g)))
    (hcoeff : ∀ (j : Fin d) (ell : ℤ),
      -(m : ℤ) * (N : ℤ) ≤ ell →
      ell ≤ ((((k + 12 * (m : ℤ)) * (Gamma N).index).toNat / 12 : ℕ) : ℤ)
        - (m : ℤ) * (N : ℤ) →
      (TauCeti.UpperHalfPlane.laurentQExpansion (N : ℝ)
        (fun τ ↦ F τ j)).coeff ell =
      (TauCeti.UpperHalfPlane.laurentQExpansion (N : ℝ)
        (fun τ ↦ G τ j)).coeff ell) :
    F = G := by
  sorry

end

end TauCetiRoadmap.VectorValuedModularFunctions
