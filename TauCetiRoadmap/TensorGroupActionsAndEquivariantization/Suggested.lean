import Mathlib

/-!
# TensorGroupActionsAndEquivariantization: target signatures

The headline inverse 2-equivalences (2.2/3.2) need a coherent tensor group action, central regular-algebra right-module category, and braided G-crossed carrier. Underlying equivariant objects are supplied by SheafTheoreticSmithTheory 7.3; the tensor/G-crossed refinements are the constructions of Layers 0–3 here. Neither library pin has these complete structures. CategoryTheory.Functor.Monoidal and CategoryTheory.NatTrans.IsMonoidal are the native tensor-functor structures to extend. The FP formula in 1.1 additionally needs general finite/projective-weighted FP theory from FiniteTensorAndExactModuleCategories 0.5. No duplicate equivariant-object category or dummy theorem is introduced.

Sections 0.3–0.4 additionally construct the local right-module carrier, its braided relative tensor product in a semisimple abelian braided ambient category with simple unit, without rigidity or finitely many simples, with balancing and rigid/ribbon refinements separately and the equivalence (C_A^loc)^G ≃ (C^G)_(A,a)^loc. The pure tensor endpoint does not assume a VOA extension. The conditional HKL interface in Layer 4 requires the named vertex tensor, analytic and simplicity hypotheses; no complete native local-module/ribbon/action carrier is presumed at these pins.

The definitive targets and hypotheses are in README.md. This file records
which headline interfaces lack carriers. The three admitted native covariance
signatures below specify the arbitrary-group algebra floor of 1.1a; they are
not completed proofs, a Hopf-structure stand-in or the full tensor equivalence.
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

theorem smashPureAction_mul (φ : G →* (H ≃ₐ[k] H))
    (π : H →ₐ[k] Module.End k V) (ρ : Representation k G V)
    (hcov : CompatibleAction φ π ρ) (h a : H) (g l : G) :
    smashPureAction π ρ h g * smashPureAction π ρ a l =
      smashPureAction π ρ (h * φ g a) (g * l) := by
  sorry

theorem smashPureAction_one (π : H →ₐ[k] Module.End k V)
    (ρ : Representation k G V) : smashPureAction π ρ 1 1 = 1 := by
  sorry

theorem compatibleAction_conjugation (φ : G →* (H ≃ₐ[k] H))
    (π : H →ₐ[k] Module.End k V) (ρ : Representation k G V)
    (hcov : CompatibleAction φ π ρ) (g : G) (h : H) :
    π (φ g h) = ρ g * π h * ρ g⁻¹ := by
  sorry

end

end TauCetiRoadmap.TensorGroupActionsAndEquivariantization
