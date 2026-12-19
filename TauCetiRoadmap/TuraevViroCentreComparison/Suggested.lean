import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Suggested forms for TuraevViroCentreComparison

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

Section 1.2's range transport is statable on native linear-algebra carriers.
The map is the specified weighted intertwiner, rather than an arbitrary
equivalence of equidimensional state spaces. In the geometric application
T is κt, p is the cylinder projector, and q is the centre Hom projector.

The full comparison in section 3.1 needs the actual graph-bordism category
and the centre surgery functor of section 0.2, section 1.1's decorated
state-sum functor, and section 0.1's finite centre coend. Those carriers
are explicit construction targets, not unspecified Prop assumptions.
TuraevViroStateSum supplies the undecorated bordism and cylinder interfaces.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

universe u v w

namespace TuraevViroCentreComparison

variable {k : Type u} [Field k] {V : Type v} {W : Type w}
  [AddCommGroup V] [Module k V] [AddCommGroup W] [Module k W]

/-- Section 1.2: range transport by the specified projector intertwiner. -/
def imageEquiv (T : V ≃ₗ[k] W) (p : V →ₗ[k] V) (q : W →ₗ[k] W)
    (h : T.toLinearMap.comp p = q.comp T.toLinearMap) :
    LinearMap.range p ≃ₗ[k] LinearMap.range q := by
  sorry

/-- Section 1.2: the transported state is exactly the weighted cone map. -/
theorem imageEquiv_apply (T : V ≃ₗ[k] W) (p : V →ₗ[k] V) (q : W →ₗ[k] W)
    (h : T.toLinearMap.comp p = q.comp T.toLinearMap) (x : LinearMap.range p) :
    (imageEquiv T p q h x : W) = T (x : V) := by
  sorry

end TuraevViroCentreComparison
