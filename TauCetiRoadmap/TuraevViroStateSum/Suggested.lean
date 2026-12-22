module

public import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Cylinder projector images

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

The declarations below are linear-algebra sanity checks for section 2.2.
They apply to any family of linear maps with the composition law, including
zero maps. The family must be supplied by geometric cylinder evaluation.

The invariance of `TV_C(M)` (section 1.2) and the boundary gluing identity
(section 2.1) require stratified skeletons in a realized 3-manifold and
cyclic multiplicity spaces. The symmetric monoidal functor and sphere
state-space calculation (section 2.3) require the geometric bordism
category. These headline targets are stated in the README on the carriers
that its earlier sections construct.
-/

public section

universe u v w

namespace TauCetiRoadmap.TuraevViroStateSum

/-- Linear-algebra data supplied by relative cylinder evaluation. -/
structure CylinderSystem (k : Type u) [Field k] (ι : Type v) (V : ι → Type w)
    [∀ i, AddCommGroup (V i)] [∀ i, Module k (V i)] where
  map : ∀ i j, V i →ₗ[k] V j
  comp : ∀ i j l, (map j l).comp (map i j) = map i l

namespace CylinderSystem

variable {k : Type u} [Field k] {ι : Type v} {V : ι → Type w}
  [∀ i, AddCommGroup (V i)] [∀ i, Module k (V i)]
  (s : CylinderSystem k ι V)

/-- Linear-algebra sanity check for section 2.2: the cylinder image. -/
@[expose]
def stateSpace (i : ι) : Submodule k (V i) := LinearMap.range (s.map i i)

/-- Linear-algebra sanity check: the composition law gives idempotence. -/
theorem cylinder_idempotent (i : ι) :
    ∀ x : V i, s.map i i (s.map i i x) = s.map i i x := by
  intro x
  exact LinearMap.congr_fun (s.comp i i i) x

/-- Linear-algebra sanity check: the cylinder fixes its image. -/
theorem cylinder_eq_self (i : ι) (x : s.stateSpace i) :
    s.map i i (x : V i) = (x : V i) := by
  obtain ⟨y, hy⟩ := x.property
  rw [← hy]
  exact s.cylinder_idempotent i y

/-- Restrict a cylinder map to the two projector images. -/
@[expose]
def imageMap (i j : ι) : s.stateSpace i →ₗ[k] s.stateSpace j where
  toFun x := ⟨s.map i j (x : V i), by
    exact ⟨s.map i j (x : V i), LinearMap.congr_fun (s.comp i j j) (x : V i)⟩⟩
  map_add' x y := Subtype.ext ((s.map i j).map_add (x : V i) (y : V i))
  map_smul' a x := Subtype.ext ((s.map i j).map_smul a (x : V i))

/-- Linear-algebra sanity check: cylinder maps identify the projector images. -/
@[expose]
def imageEquiv (i j : ι) : s.stateSpace i ≃ₗ[k] s.stateSpace j where
  toFun := s.imageMap i j
  invFun := s.imageMap j i
  left_inv x := by
    apply Subtype.ext
    change s.map j i (s.map i j (x : V i)) = (x : V i)
    exact (LinearMap.congr_fun (s.comp i j i) (x : V i)).trans (s.cylinder_eq_self i x)
  right_inv x := by
    apply Subtype.ext
    change s.map i j (s.map j i (x : V j)) = (x : V j)
    exact (LinearMap.congr_fun (s.comp j i j) (x : V j)).trans (s.cylinder_eq_self j x)
  map_add' := (s.imageMap i j).map_add
  map_smul' := (s.imageMap i j).map_smul

/-- Linear-algebra sanity check: the comparison applies the cylinder map. -/
theorem imageEquiv_apply (i j : ι) (x : s.stateSpace i) :
    (s.imageEquiv i j x : V j) = s.map i j (x : V i) := rfl

/-- Linear-algebra sanity check: the image comparisons are coherent. -/
theorem imageEquiv_trans (i j l : ι) :
    (s.imageEquiv i j).trans (s.imageEquiv j l) = s.imageEquiv i l := by
  apply LinearEquiv.ext
  intro x
  apply Subtype.ext
  change s.map j l (s.map i j (x : V i)) = s.map i l (x : V i)
  exact LinearMap.congr_fun (s.comp i j l) (x : V i)

end CylinderSystem

end TauCetiRoadmap.TuraevViroStateSum
