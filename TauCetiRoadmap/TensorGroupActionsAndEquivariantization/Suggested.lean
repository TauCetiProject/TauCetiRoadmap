import Mathlib

/-!
# TensorGroupActionsAndEquivariantization: target signatures

The headline inverse 2-equivalences (2.2/3.2) need a coherent tensor group action, central regular-algebra right-module category, and braided G-crossed carrier. Underlying equivariant objects are supplied by SheafTheoreticSmithTheory 7.3; the tensor/G-crossed refinements are the constructions of Layers 0–3 here. Neither library pin has these complete structures. CategoryTheory.Functor.Monoidal and CategoryTheory.NatTrans.IsMonoidal are the native tensor-functor structures to extend. The FP formula in 1.1 additionally needs general finite/projective-weighted FP theory from FiniteTensorAndExactModuleCategories 0.5. No duplicate equivariant-object category or dummy theorem is introduced.

Sections 0.3–0.4 additionally construct the local right-module carrier, its braided relative tensor product in a semisimple abelian braided ambient category with simple unit, without rigidity or finitely many simples, with balancing and rigid/ribbon refinements separately and the equivalence (C_A^loc)^G ≃ (C^G)_(A,a)^loc. The pure tensor endpoint does not assume a VOA extension. The conditional HKL interface in Layer 4 requires the named vertex tensor, analytic and simplicity hypotheses; no complete native local-module/ribbon/action carrier is presumed at these pins.

The main results of Layer 5, the biequivalence of 5.3 between K-linear categories and L-linear categories with a semilinear Galois action, and the classification of forms in 5.4 (d), are not stated here: neither library pin has a coherent group action on a category with the semilinearity condition, or its category of equivariant objects.

The definitive targets and hypotheses are in README.md. This file records
which headline interfaces lack carriers. The three native covariance statements
below are sanity checks of the orientation in §1.1a. They specialize the pinned
smash-product compatibility and module dictionary, rather than supplying new
roadmap targets. The complete arbitrary-group monoidal refinement, Hopf
structure and tensor equivalence are the constructions of §§1.1–1.1a.
-/

namespace TauCetiRoadmap.TensorGroupActionsAndEquivariantization

noncomputable section

universe u v w z

variable {k : Type u} [Field k] {G : Type v} [Group G]
variable {H : Type w} [Ring H] [Algebra k H]
variable {V : Type z} [AddCommGroup V] [Module k V]

/-- The actual covariance for arbitrary G, roadmap 1.1a. -/
def CompatibleAction (φ : G →* (H ≃ₐ[k] H))
    (π : H →ₐ[k] Module.End k V) (ρ : Representation k G V) : Prop :=
  ∀ g h, ρ g * π h = π (φ g h) * ρ g

/-- The pure smash element h#g acts by π(h)ρ(g), not ρ(g)π(h). -/
def smashPureAction (π : H →ₐ[k] Module.End k V) (ρ : Representation k G V)
    (h : H) (g : G) : Module.End k V := π h * ρ g

/-- A sanity check of the covariance orientation in §1.1a: the action of pure
smash elements respects `(h#g)(a#l)=h φ_g(a)#gl`. It specializes the pinned
smash-product multiplication/module dictionary, rather than a new roadmap target. -/
theorem smashPureAction_mul (φ : G →* (H ≃ₐ[k] H))
    (π : H →ₐ[k] Module.End k V) (ρ : Representation k G V)
    (hcov : CompatibleAction φ π ρ) (h a : H) (g l : G) :
    smashPureAction π ρ h g * smashPureAction π ρ a l =
      smashPureAction π ρ (h * φ g a) (g * l) := by
  sorry

/-- A sanity check of the unit orientation in §1.1a: `1#1` acts as the identity.
This specializes the pinned smash-product unit and module dictionary. -/
theorem smashPureAction_one (π : H →ₐ[k] Module.End k V)
    (ρ : Representation k G V) : smashPureAction π ρ 1 1 = 1 := by
  sorry

/-- A sanity check of the covariance orientation in §1.1a: conjugating π(h)
by ρ(g) gives π(φ_g(h)), with φ_g rather than φ_(g⁻¹). This specializes
the pinned compatible-action dictionary. -/
theorem compatibleAction_conjugation (φ : G →* (H ≃ₐ[k] H))
    (π : H →ₐ[k] Module.End k V) (ρ : Representation k G V)
    (hcov : CompatibleAction φ π ρ) (g : G) (h : H) :
    π (φ g h) = ρ g * π h * ρ g⁻¹ := by
  sorry

end

end TauCetiRoadmap.TensorGroupActionsAndEquivariantization
